#include "base/arena.h"

#include "base/os.h"

namespace uc {

static constexpr u64 kDefaultCommitChunk = kilobytes(64);

// The open placement (arena_place_begin): the next address to reserve at, 0 when none is open;
// whether every range was free; and the arenas placed.
static u64 g_place_next;
static bool g_place_failed;
static Arena* g_placed[64];
static u32 g_placed_count;

void arena_place_begin(u64 address) {
    g_place_next = address;
    g_place_failed = false;
}

bool arena_place_end() {
    g_place_next = 0;
    return !g_place_failed;
}

u32 arena_placed_count() { return g_placed_count; }

Arena* arena_placed(u32 index) { return index < g_placed_count ? g_placed[index] : nullptr; }

void arena_place_forget() { g_placed_count = 0; }

bool arena_init(Arena* arena, const ArenaDesc& desc) {
    UC_CHECK(arena->base == nullptr);
    UC_CHECK(desc.reserve_size != 0);

    u64 page = os_page_size();
    u64 chunk = desc.commit_chunk != 0 ? desc.commit_chunk : kDefaultCommitChunk;
    UC_CHECK(chunk <= gigabytes(64));
    chunk = align_up(chunk, page);

    // Round the reservation up to whole chunks so commit never has a partial tail.
    u64 reserved = desc.reserve_size + (chunk - 1);
    if (reserved < desc.reserve_size) return false;  // overflow
    reserved -= reserved % chunk;

    void* base = nullptr;
    if (g_place_next != 0 && !g_place_failed && g_placed_count < 64) {
        // (Each placed range starts on a 64 KiB boundary, the granularity of reservations.)
        base = os_reserve_at(g_place_next, reserved);
        if (base != nullptr) {
            g_place_next = align_up(g_place_next + reserved, kilobytes(64));
            g_placed[g_placed_count++] = arena;
        } else {
            g_place_failed = true;
        }
    }
    if (base == nullptr) base = os_reserve(reserved);
    if (base == nullptr) return false;

    arena->base = static_cast<u8*>(base);
    arena->pos = 0;
    arena->committed = 0;
    arena->reserved = reserved;
    arena->commit_chunk = chunk;
    arena->peak = 0;
    arena->name = desc.name;
    return true;
}

void arena_destroy(Arena* arena) {
    if (arena->base != nullptr) {
        // Shadow memory outlives the mapping; clear it so a later mapping at this address
        // does not start out poisoned.
        UC_ASAN_UNPOISON(arena->base, arena->committed);
        os_release(arena->base, arena->reserved);
        // (A placed arena leaves the list, the later ones moving up.)
        for (u32 i = 0; i < g_placed_count; ++i) {
            if (g_placed[i] != arena) continue;
            for (u32 j = i + 1; j < g_placed_count; ++j) g_placed[j - 1] = g_placed[j];
            --g_placed_count;
            break;
        }
    }
    arena->base = nullptr;
    arena->pos = 0;
    arena->committed = 0;
    arena->reserved = 0;
    arena->commit_chunk = 0;
    arena->peak = 0;
    arena->name = nullptr;
}

namespace detail {

void arena_debug_fill(void* p, u64 size, u8 byte) {
    if (size != 0) std::memset(p, byte, size);
}

void* arena_push_slow(Arena* arena, u64 size, u64 align) {
    UC_CHECK(arena->base != nullptr);
    UC_CHECK(is_pow2(align));

    u64 start = align_up(arena->pos, align);
    if (start < arena->pos) return nullptr;  // overflow
    u64 end = start + size;
    if (end < start) return nullptr;         // overflow
    if (end > arena->reserved) return nullptr;

    if (end > arena->committed) {
        // reserved is a multiple of commit_chunk, so this never passes the reservation.
        u64 target = end + (arena->commit_chunk - 1);
        target -= target % arena->commit_chunk;
        u64 grow = target - arena->committed;
        if (!os_commit_waiting(arena->base + arena->committed, grow)) return nullptr;
        UC_ASAN_POISON(arena->base + arena->committed, grow);
        arena->committed = target;
    }

    arena->pos = end;
    void* p = arena->base + start;
    UC_ASAN_UNPOISON(p, size);
#if UC_DEBUG
    arena_debug_fill(p, size, 0xCD);
#endif
    return p;
}

void arena_fatal_exhausted(const Arena* arena, u64 size, u64 align) {
    // (Composed without allocating.)
    char message[256];
    usize n = 0;
    auto put = [&](const char* s) {
        for (; *s && n + 1 < sizeof(message); ++s) message[n++] = *s;
    };
    auto put_mb = [&](u64 bytes) {
        char digits[24];
        digits[format_u64(digits, bytes >> 20)] = 0;
        put(digits);
        put(" MB");
    };
    const u64 start = align_up(arena->pos, align);
    const bool fits = start >= arena->pos && start <= arena->reserved && size <= arena->reserved - start;
    put(fits ? "out of memory (the system has none left to give): " : "arena exhausted (raise its reserve_size, or the input hit a hard limit): ");
    put(arena->name ? arena->name : "<unnamed>");
    put(", which holds ");
    put_mb(arena->pos);
    if (!fits) {
        put(" of ");
        put_mb(arena->reserved);
    }
    message[n] = 0;
    fatal(__FILE__, __LINE__, message, kNoMemoryExitCode);
}

}  // namespace detail

Str push_str(Arena* arena, Str s) {
    UC_CHECK(s.len < ~u64{0});
    char* dst = static_cast<char*>(arena_push(arena, s.len + 1, 1));
    if (s.len != 0) std::memcpy(dst, s.data, s.len);
    dst[s.len] = 0;
    return Str{dst, s.len};
}

void arena_reset_to(Arena* arena, u64 pos) {
    UC_CHECK(pos <= arena->pos);
    if (arena->pos > arena->peak) arena->peak = arena->pos;
    u64 freed = arena->pos - pos;
    if (freed != 0) {
#if UC_DEBUG
        // Make use-after-reset show up as garbage instead of plausible stale data.
        UC_ASAN_UNPOISON(arena->base + pos, freed);
        detail::arena_debug_fill(arena->base + pos, freed, 0xDD);
#endif
        UC_ASAN_POISON(arena->base + pos, freed);
    }
    arena->pos = pos;
}

void arena_trim(Arena* arena, u64 keep_committed) {
    if (arena->base == nullptr) return;
    u64 keep = max_of(arena->pos, min_of(keep_committed, arena->committed));
    u64 target = keep + (arena->commit_chunk - 1);
    target -= target % arena->commit_chunk;
    if (target >= arena->committed) return;
    UC_ASAN_UNPOISON(arena->base + target, arena->committed - target);
    os_decommit(arena->base + target, arena->committed - target);
    arena->committed = target;
}

}  // namespace uc
