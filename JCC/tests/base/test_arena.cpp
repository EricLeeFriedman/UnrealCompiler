#include "base/arena.h"
#include "base/os.h"
#include "test.h"

using namespace uct;

namespace {

// The byte written at arena offset `offset` by allocation number `tag`. Position dependent, so
// overlapping or misplaced allocations are detected.
u8 pattern_byte(u64 offset, u64 tag) {
    u64 x = offset * 0x9E3779B97F4A7C15ull + tag * 0xC2B2AE3D27D4EB4Full;
    return static_cast<u8>(x >> 56);
}

void fill(const Arena* arena, void* p, u64 size, u64 tag) {
    u8* bytes = static_cast<u8*>(p);
    u64 offset = static_cast<u64>(bytes - arena->base);
    for (u64 i = 0; i < size; ++i) bytes[i] = pattern_byte(offset + i, tag);
}

bool verify(const Arena* arena, const void* p, u64 size, u64 tag) {
    const u8* bytes = static_cast<const u8*>(p);
    u64 offset = static_cast<u64>(bytes - arena->base);
    for (u64 i = 0; i < size; ++i) {
        if (bytes[i] != pattern_byte(offset + i, tag)) return false;
    }
    return true;
}

// Structural invariants that must hold after every operation.
void check_invariants(const Arena* arena) {
    CHECK(arena->pos <= arena->committed);
    CHECK(arena->committed <= arena->reserved);
    CHECK_EQ(arena->committed % arena->commit_chunk, 0);
    CHECK_EQ(arena->reserved % arena->commit_chunk, 0);
    CHECK_EQ(arena->commit_chunk % os_page_size(), 0);
    CHECK(arena_peak(arena) >= arena->pos);
}

}  // namespace

TEST(arena_init_rounds_sizes_and_starts_empty) {
    Arena arena = {};
    OsMemStats before = os_mem_stats();
    REQUIRE(arena_init(&arena, {.reserve_size = 100000, .commit_chunk = 5000, .name = "t"}));
    OsMemStats after = os_mem_stats();

    CHECK(arena.base != nullptr);
    CHECK_EQ(arena.pos, 0);
    CHECK_EQ(arena.committed, 0);
    CHECK_EQ(arena.commit_chunk, align_up(5000, os_page_size()));
    CHECK(arena.reserved >= 100000);
    CHECK(arena.reserved < 100000 + arena.commit_chunk);
    CHECK_EQ(reinterpret_cast<u64>(arena.base) % os_page_size(), 0);
    CHECK_EQ(after.reserve_calls - before.reserve_calls, 1);
    CHECK_EQ(after.commit_calls - before.commit_calls, 0);  // init reserves, never commits
    check_invariants(&arena);

    arena_destroy(&arena);
    CHECK(arena.base == nullptr);
    CHECK_EQ(arena.reserved, 0);
    CHECK_EQ(os_mem_stats().release_calls - before.release_calls, 1);

    // A destroyed arena can be initialised again, and destroying twice is harmless.
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(1)}));
    CHECK_EQ(arena.commit_chunk, kilobytes(64));  // the documented default
    arena_destroy(&arena);
    arena_destroy(&arena);
}

TEST(arena_init_fails_cleanly_when_reservation_is_impossible) {
    Arena arena = {};
    // More address space than x64 has (2^47 user bytes); the OS must refuse.
    CHECK(!arena_init(&arena, {.reserve_size = 1ull << 60}));
    CHECK(arena.base == nullptr);
    CHECK(!arena_init(&arena, {.reserve_size = ~0ull - 5}));  // rounding would overflow
    CHECK(!arena_init(&arena, {.reserve_size = ~0ull - 5, .commit_chunk = megabytes(1)}));
    CHECK(arena.base == nullptr);
    CHECK_FATAL(arena_init(&arena, {.reserve_size = 0}));
}

TEST(arena_placement_reserves_at_fixed_addresses_in_order) {
    // Far from the frontend's own base, and from anything the OS places. (Sanitizers keep their
    // shadow memory at some addresses: ThreadSanitizer's covers the first, so there the second.)
    const u64 bases[] = {0x0000300000000000ull, 0x0000004000000000ull};
    u32 listed = arena_placed_count();
    Arena a = {};
    Arena b = {};
    Arena c = {};
    u64 base = 0;
    for (u64 candidate : bases) {
        arena_place_begin(candidate);
        REQUIRE(arena_init(&a, {.reserve_size = kilobytes(100)}));  // rounded to 128 KiB
        if (arena_place_end()) {
            base = candidate;
            break;
        }
        arena_destroy(&a);  // (reserved elsewhere)
    }
    REQUIRE(base != 0);
    arena_place_begin(base + kilobytes(128));
    REQUIRE(arena_init(&b, {.reserve_size = megabytes(1)}));
    CHECK(arena_place_end());
    CHECK_EQ(reinterpret_cast<u64>(a.base), base);
    CHECK_EQ(reinterpret_cast<u64>(b.base), base + kilobytes(128));
    CHECK_EQ(arena_placed_count(), listed + 2);
    CHECK(arena_placed(listed) == &a);
    CHECK(arena_placed(listed + 1) == &b);
    CHECK(arena_placed(listed + 2) == nullptr);
    // Outside a placement, arenas go where the OS puts them, unlisted.
    REQUIRE(arena_init(&c, {.reserve_size = megabytes(1)}));
    CHECK_EQ(arena_placed_count(), listed + 2);
    arena_destroy(&c);

    // A range that is taken (b's) is a failed placement: the arena is reserved elsewhere,
    // unlisted, and arena_place_end says so.
    arena_place_begin(base + kilobytes(128));
    REQUIRE(arena_init(&c, {.reserve_size = megabytes(1)}));
    CHECK(!arena_place_end());
    CHECK(reinterpret_cast<u64>(c.base) != base + kilobytes(128));
    CHECK_EQ(arena_placed_count(), listed + 2);
    arena_destroy(&c);
    // Destroyed, an arena leaves the list.
    arena_destroy(&a);
    CHECK_EQ(arena_placed_count(), listed + 1);
    CHECK(arena_placed(listed) == &b);
    arena_destroy(&b);
    CHECK_EQ(arena_placed_count(), listed);
}

TEST(arena_push_respects_every_alignment) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(64)}));
    Rng rng = {1};
    for (u32 round = 0; round < 2000; ++round) {
        u64 align = 1ull << rng.below(13);  // 1 .. 4096
        u64 size = rng.below(300);
        u64 pos_before = arena.pos;
        u8* p = static_cast<u8*>(arena_push(&arena, size, align));
        REQUIRE(p != nullptr);
        CHECK_EQ(reinterpret_cast<u64>(p) % align, 0);
        // Placed at the first aligned offset at or after the old position, with no extra gap.
        CHECK_EQ(static_cast<u64>(p - arena.base), align_up(pos_before, align));
        CHECK_EQ(arena.pos, align_up(pos_before, align) + size);
    }
    check_invariants(&arena);
    arena_destroy(&arena);
}

TEST(arena_allocations_never_overlap) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(256), .commit_chunk = kilobytes(16)}));

    constexpr u32 kCount = 20000;
    struct Block {
        u8* p;
        u32 size;
    };
    // The bookkeeping lives in a second arena so it cannot mask a bug in the first.
    Arena meta = {};
    REQUIRE(arena_init(&meta, {.reserve_size = megabytes(16)}));
    Block* blocks = push_array<Block>(&meta, kCount);

    Rng rng = {2};
    for (u32 i = 0; i < kCount; ++i) {
        u32 size = static_cast<u32>(rng.below(64) == 0 ? rng.below(100000) : rng.below(256));
        u64 align = 1ull << rng.below(7);
        blocks[i].p = static_cast<u8*>(arena_push(&arena, size, align));
        blocks[i].size = size;
        fill(&arena, blocks[i].p, size, i);
        if (i > 0) CHECK(blocks[i].p >= blocks[i - 1].p + blocks[i - 1].size);
    }
    // Every block still holds exactly what was written to it.
    u32 corrupt = 0;
    for (u32 i = 0; i < kCount; ++i) {
        if (!verify(&arena, blocks[i].p, blocks[i].size, i)) ++corrupt;
    }
    CHECK_EQ(corrupt, 0);
    check_invariants(&arena);

    arena_destroy(&meta);
    arena_destroy(&arena);
}

TEST(arena_commits_lazily_in_chunks) {
    Arena arena = {};
    u64 chunk = os_page_size() * 4;
    REQUIRE(arena_init(&arena, {.reserve_size = chunk * 16, .commit_chunk = chunk}));

    OsMemStats s0 = os_mem_stats();
    arena_push(&arena, 1, 1);
    CHECK_EQ(arena.committed, chunk);
    CHECK_EQ(os_mem_stats().commit_calls - s0.commit_calls, 1);

    // Filling the rest of the chunk commits nothing more.
    arena_push(&arena, chunk - 1, 1);
    CHECK_EQ(arena.committed, chunk);
    CHECK_EQ(os_mem_stats().commit_calls - s0.commit_calls, 1);

    // One byte over commits exactly one more chunk.
    arena_push(&arena, 1, 1);
    CHECK_EQ(arena.committed, chunk * 2);
    CHECK_EQ(os_mem_stats().commit_calls - s0.commit_calls, 2);

    // A large push commits everything it needs in a single call.
    arena_push(&arena, chunk * 5 + 1, 1);
    CHECK_EQ(arena.committed, chunk * 7);  // pos is now 6 chunks + 2 bytes
    CHECK_EQ(os_mem_stats().commit_calls - s0.commit_calls, 3);
    check_invariants(&arena);
    arena_destroy(&arena);
}

TEST(arena_exhaustion_is_exact_and_leaves_state_intact) {
    Arena arena = {};
    u64 chunk = os_page_size();
    REQUIRE(arena_init(&arena, {.reserve_size = chunk * 3, .commit_chunk = chunk, .name = "tiny"}));
    REQUIRE(arena.reserved == chunk * 3);

    // Fill to the last byte.
    void* all = arena_try_push(&arena, chunk * 3, 1);
    REQUIRE(all != nullptr);
    CHECK_EQ(arena.pos, arena.reserved);
    std::memset(all, 0x5A, chunk * 3);  // every reserved byte is usable

    // Nothing more fits; a failed push changes nothing.
    CHECK(arena_try_push(&arena, 1, 1) == nullptr);
    CHECK(arena_try_push(&arena, 0, 1) != nullptr);  // zero bytes still fit
    CHECK_EQ(arena.pos, arena.reserved);
    CHECK_FATAL(arena_push(&arena, 1, 1));
    CHECK_FATAL(push_array<u64>(&arena, 1));
    CHECK_EQ(arena.pos, arena.reserved);

    // Alignment padding alone can exhaust the arena.
    arena_reset_to(&arena, arena.reserved - 1);
    CHECK(arena_try_push(&arena, 0, 16) != nullptr);
    arena_reset_to(&arena, arena.reserved - 1);
    CHECK(arena_try_push(&arena, 1, 16) == nullptr);
    CHECK_EQ(arena.pos, arena.reserved - 1);

    // After a reset the arena is fully usable again.
    arena_reset(&arena);
    CHECK(arena_try_push(&arena, chunk * 3, 1) != nullptr);
    check_invariants(&arena);
    arena_destroy(&arena);
}

TEST(arena_rejects_sizes_that_overflow) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(1)}));
    arena_push(&arena, 100, 1);
    u64 pos = arena.pos;
    CHECK(arena_try_push(&arena, ~0ull, 1) == nullptr);
    CHECK(arena_try_push(&arena, ~0ull - 50, 64) == nullptr);
    CHECK(arena_try_push(&arena, ~0ull - pos + 1, 1) == nullptr);  // pos + size wraps to 0
    CHECK(arena_try_push(&arena, 1ull << 63, 4096) == nullptr);
    CHECK_EQ(arena.pos, pos);
    CHECK_FATAL(push_array<u64>(&arena, (~0ull / 8) + 1));  // count * sizeof(T) overflows
    CHECK_FATAL(push_array<u64>(&arena, ~0ull));
    CHECK_EQ(arena.pos, pos);
    arena_destroy(&arena);
}

TEST(arena_zero_forms_return_zeroed_memory_after_reuse) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(4)}));
    u8* dirty = static_cast<u8*>(arena_push(&arena, 100000, 1));
    std::memset(dirty, 0xEE, 100000);
    arena_reset(&arena);

    u8* z = static_cast<u8*>(arena_push_zero(&arena, 50000, 8));
    u64 nonzero = 0;
    for (u32 i = 0; i < 50000; ++i) nonzero += z[i] != 0;
    CHECK_EQ(nonzero, 0);

    struct Pod {
        u64 a;
        u32 b;
        u8 c;
    };
    Pod* pods = push_array_zero<Pod>(&arena, 1000);
    CHECK_EQ(reinterpret_cast<u64>(pods) % alignof(Pod), 0);
    for (u32 i = 0; i < 1000; ++i) nonzero += pods[i].a | pods[i].b | pods[i].c;
    CHECK_EQ(nonzero, 0);
    Pod* one = push_struct_zero<Pod>(&arena);
    CHECK_EQ(one->a | one->b | one->c, 0);
    Pod* raw = push_struct<Pod>(&arena);
    CHECK(reinterpret_cast<u8*>(raw) == reinterpret_cast<u8*>(one) + sizeof(Pod));

    // Across the end of what was in use before: what is past it was never written.
    arena_reset(&arena);
    dirty = static_cast<u8*>(arena_push(&arena, 200000, 1));
    std::memset(dirty, 0xEE, 200000);
    arena_reset_to(&arena, 1000);
    u32* wide = push_array_zero<u32>(&arena, 100000);
    for (u32 i = 0; i < 100000; ++i) nonzero += wide[i] != 0;
    CHECK_EQ(nonzero, 0);
    arena_destroy(&arena);
}

#if UC_DEBUG && !UC_ASAN
TEST(arena_debug_builds_poison_fresh_and_freed_memory) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(1)}));
    u8* p = static_cast<u8*>(arena_push(&arena, 64, 1));
    for (u32 i = 0; i < 64; ++i) CHECK_EQ(p[i], 0xCD);
    std::memset(p, 1, 64);
    arena_reset(&arena);
    for (u32 i = 0; i < 64; ++i) CHECK_EQ(p[i], 0xDD);
    arena_destroy(&arena);
}
#endif

TEST(arena_reset_to_keeps_data_below_the_mark) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(8)}));
    void* a = arena_push(&arena, 1000, 8);
    fill(&arena, a, 1000, 1);
    u64 mark = arena_pos(&arena);
    void* b = arena_push(&arena, 5000, 8);
    fill(&arena, b, 5000, 2);

    arena_reset_to(&arena, mark);
    CHECK_EQ(arena.pos, mark);
    CHECK(verify(&arena, a, 1000, 1));

    // The next push reuses the freed range.
    void* c = arena_push(&arena, 5000, 8);
    CHECK(c == b);
    fill(&arena, c, 5000, 3);
    CHECK(verify(&arena, a, 1000, 1));

    // Resetting to the current position is a no-op; resetting upwards is a bug.
    arena_reset_to(&arena, arena.pos);
    CHECK_FATAL(arena_reset_to(&arena, arena.pos + 1));
    arena_destroy(&arena);
}

TEST(arena_temps_nest) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(8)}));
    void* base = arena_push(&arena, 64, 8);
    fill(&arena, base, 64, 7);
    u64 p0 = arena.pos;
    {
        Temp outer = temp_begin(&arena);
        arena_push(&arena, 1000, 1);
        u64 p1 = arena.pos;
        {
            Temp inner = temp_begin(&arena);
            arena_push(&arena, 100000, 1);
            CHECK(arena.pos > p1);
            temp_end(inner);
        }
        CHECK_EQ(arena.pos, p1);
        Temp manual = temp_begin(&arena);
        arena_push(&arena, 10, 1);
        temp_end(manual);
        CHECK_EQ(arena.pos, p1);
        temp_end(outer);
    }
    CHECK_EQ(arena.pos, p0);
    CHECK(verify(&arena, base, 64, 7));
    arena_destroy(&arena);
}

TEST(arena_reset_reuses_committed_memory_without_syscalls) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(64)}));
    // Warm up: the first pass commits.
    for (u32 i = 0; i < 1000; ++i) arena_push(&arena, 4096, 16);
    u64 committed = arena.committed;
    u64 peak_pos = arena.pos;
    arena_reset(&arena);
    CHECK_EQ(arena_peak(&arena), peak_pos);

    OsMemStats before = os_mem_stats();
    for (u32 pass = 0; pass < 50; ++pass) {
        for (u32 i = 0; i < 1000; ++i) arena_push(&arena, 4096, 16);
        arena_reset(&arena);
    }
    OsMemStats after = os_mem_stats();
    CHECK_EQ(after.commit_calls, before.commit_calls);
    CHECK_EQ(after.decommit_calls, before.decommit_calls);
    CHECK_EQ(after.reserve_calls, before.reserve_calls);
    CHECK_EQ(arena.committed, committed);
    CHECK_EQ(arena_peak(&arena), peak_pos);
    arena_destroy(&arena);
}

TEST(arena_trim_returns_memory_and_arena_stays_usable) {
    Arena arena = {};
    u64 chunk = kilobytes(64);
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(64), .commit_chunk = chunk}));
    void* keep = arena_push(&arena, 1000, 1);
    fill(&arena, keep, 1000, 9);
    arena_push(&arena, megabytes(8), 1);
    CHECK(arena.committed >= megabytes(8));
    arena_reset_to(&arena, 1000);

    // Trim never drops below what is in use, nor below what the caller asks to keep.
    OsMemStats before = os_mem_stats();
    arena_trim(&arena, megabytes(1));
    CHECK_EQ(arena.committed, megabytes(1));
    CHECK_EQ(os_mem_stats().decommit_calls - before.decommit_calls, 1);
    arena_trim(&arena, megabytes(1));  // already there: no syscall
    CHECK_EQ(os_mem_stats().decommit_calls - before.decommit_calls, 1);
    arena_trim(&arena, megabytes(32));  // more than committed: nothing to do
    CHECK_EQ(arena.committed, megabytes(1));
    arena_trim(&arena);
    CHECK_EQ(arena.committed, chunk);  // pos is 1000, so one chunk stays
    CHECK(verify(&arena, keep, 1000, 9));
    check_invariants(&arena);

    // Memory committed again after a trim is usable and zero-filled by the OS.
    u8* again = static_cast<u8*>(arena_push_zero(&arena, megabytes(2), 1));
    fill(&arena, again, megabytes(2), 10);
    CHECK(verify(&arena, again, megabytes(2), 10));
    CHECK(verify(&arena, keep, 1000, 9));

    arena_reset(&arena);
    arena_trim(&arena);
    CHECK_EQ(arena.committed, 0);
    arena_push(&arena, 1, 1);
    CHECK_EQ(arena.committed, chunk);
    arena_destroy(&arena);
}

TEST(arena_push_str_copies_and_terminates) {
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(1)}));
    char source[] = "hello";
    Str copy = push_str(&arena, str_from_cstr(source));
    source[0] = 'j';
    CHECK(str_eq(copy, str_lit("hello")));
    CHECK_EQ(copy.data[copy.len], 0);
    Str empty = push_str(&arena, Str{});
    CHECK_EQ(empty.len, 0);
    CHECK_EQ(empty.data[0], 0);
    Str binary = push_str(&arena, str_lit("a\0b"));
    CHECK_EQ(binary.len, 3);
    CHECK(std::memcmp(binary.data, "a\0b", 4) == 0);
    arena_destroy(&arena);
}

// Random operations against a model: a stack of live blocks with known contents. Every block
// that the model says is live must still hold its bytes after any sequence of pushes, resets
// to earlier marks and trims.
TEST(arena_model_based_random_operations) {
    constexpr u32 kMaxLive = 4096;
    struct Block {
        u8* p;
        u32 size;
        u32 tag;
        u64 pos_before;  // arena position before this block was pushed
    };
    Arena meta = {};
    REQUIRE(arena_init(&meta, {.reserve_size = megabytes(4)}));
    Block* live = push_array<Block>(&meta, kMaxLive);

    for (u64 seed = 1; seed <= 6; ++seed) {
        Arena arena = {};
        u64 chunk = os_page_size() << (seed % 3);
        REQUIRE(arena_init(&arena, {.reserve_size = megabytes(32), .commit_chunk = chunk}));
        Rng rng = {seed * 7919};
        u32 live_count = 0;
        u32 next_tag = 1;
        u64 max_pos = 0;

        for (u32 step = 0; step < 30000; ++step) {
            u64 op = rng.below(100);
            if (op < 70 && live_count < kMaxLive) {
                u32 size = static_cast<u32>(rng.below(50) == 0 ? rng.below(200000) : rng.below(512));
                u64 align = 1ull << rng.below(8);
                u64 pos_before = arena.pos;
                u8* p = static_cast<u8*>(arena_try_push(&arena, size, align));
                if (p == nullptr) {
                    // Only allowed when it really does not fit.
                    CHECK(align_up(pos_before, align) + size > arena.reserved);
                    CHECK_EQ(arena.pos, pos_before);
                    continue;
                }
                CHECK_EQ(reinterpret_cast<u64>(p) % align, 0);
                fill(&arena, p, size, next_tag);
                live[live_count++] = Block{p, size, next_tag++, pos_before};
            } else if (op < 90 && live_count > 0) {
                // Pop a random number of blocks by resetting to an earlier mark.
                u32 keep = static_cast<u32>(rng.below(live_count + 1));
                if (keep < live_count) {
                    arena_reset_to(&arena, live[keep].pos_before);
                    live_count = keep;
                }
            } else if (op < 93) {
                arena_trim(&arena, rng.below(megabytes(2)));
            } else if (op < 94) {
                arena_reset(&arena);
                live_count = 0;
            } else if (live_count > 0) {
                // Spot-check a random live block.
                const Block& b = live[rng.below(live_count)];
                CHECK(verify(&arena, b.p, b.size, b.tag));
            }
            if (arena.pos > max_pos) max_pos = arena.pos;
            if ((step & 1023) == 0) {
                check_invariants(&arena);
                u32 corrupt = 0;
                for (u32 i = 0; i < live_count; ++i) {
                    if (!verify(&arena, live[i].p, live[i].size, live[i].tag)) ++corrupt;
                }
                CHECK_EQ(corrupt, 0);
            }
            if (failure_count() > 20) break;
        }
        CHECK_EQ(arena_peak(&arena), max_pos);
        arena_destroy(&arena);
    }
    arena_destroy(&meta);
}
