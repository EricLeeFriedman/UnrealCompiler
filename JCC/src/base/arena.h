// Arena: the only allocator in the compiler.
//
// An arena reserves a large range of address space once, then commits pages as the bump
// position moves up. Allocation is a pointer bump; freeing is moving the position back.
// Nothing is ever freed one object at a time.
//
//   uc::Arena tu = {};
//   uc::arena_init(&tu, {.reserve_size = uc::gigabytes(8), .name = "tu"});
//   Token* tokens = uc::push_array<Token>(&tu, n);
//   ...
//   uc::arena_reset(&tu);     // O(1); pages stay committed, so the next TU makes no syscalls
//
// Contracts:
//   - Memory never moves. A pointer into an arena is valid until the arena is reset below it.
//   - Pushed memory is uninitialised (debug builds fill it with 0xCD). Use the *_zero forms
//     when you need zeroes.
//   - An arena is single-threaded. Give each thread its own (see base/thread_arenas.h).
//   - Commit grows in `commit_chunk` steps and is never given back by reset; call arena_trim
//     to return memory to the OS.
//   - Running out of the reservation is fatal in arena_push and returns null in
//     arena_try_push. The reservation size is therefore the hard limit for whatever lives in
//     the arena.
#pragma once

#include "base/core.h"

#if UC_ASAN
extern "C" void __asan_poison_memory_region(void const volatile* addr, std::size_t size);
extern "C" void __asan_unpoison_memory_region(void const volatile* addr, std::size_t size);
#  define UC_ASAN_POISON(addr, size) __asan_poison_memory_region((addr), (size))
#  define UC_ASAN_UNPOISON(addr, size) __asan_unpoison_memory_region((addr), (size))
#else
#  define UC_ASAN_POISON(addr, size) ((void)(addr), (void)(size))
#  define UC_ASAN_UNPOISON(addr, size) ((void)(addr), (void)(size))
#endif

namespace uc {

struct ArenaDesc {
    // Address space to reserve; the arena can never hold more than this. Rounded up to a
    // multiple of commit_chunk. Required.
    u64 reserve_size;
    // Commit step. Rounded up to a page multiple. 0 picks the default (64 KiB).
    u64 commit_chunk;
    // For error messages. Must outlive the arena (use a string literal).
    const char* name;
};
UC_ASSERT_PLAIN_DATA(ArenaDesc);

// All-zero is "not initialised". The struct owns its reservation, so there must be exactly one
// live copy: pass Arena* around, and never copy an initialised Arena by value.
struct Arena {
    u8* base;
    u64 pos;           // bytes in use: [base, base+pos)
    u64 committed;     // bytes backed by memory: [base, base+committed)
    u64 reserved;      // bytes of address space
    u64 commit_chunk;
    u64 peak;          // high-water mark of pos, updated on reset (see arena_peak)
    const char* name;
};
UC_ASSERT_PLAIN_DATA(Arena);

// Reserves the address range. Returns false if the OS refuses the reservation. The arena must
// be all-zero (`Arena a = {};`, zeroed memory, or after arena_destroy). Call once at startup:
// this is a system call.
bool arena_init(Arena* arena, const ArenaDesc& desc);

// Releases the whole range and returns the struct to all-zero.
void arena_destroy(Arena* arena);

// Placement, for an image of memory another process can read back at the same addresses (the
// frontend's precompiled headers: see tests/sema/jcc_frontend.cpp). Between arena_place_begin and
// arena_place_end each arena_init reserves its range at the next fixed address from `address`,
// in the order of the calls, and is listed; a process that makes the same calls in the same
// order gets the same addresses. False from arena_place_end if a range was not free (those
// arenas were reserved where the OS chose, and are not listed).
void arena_place_begin(u64 address);
bool arena_place_end();
// Placement is for one thread, while no other is making arenas. A placed arena is listed until
// it is destroyed. The arenas placed, in order:
u32 arena_placed_count();
Arena* arena_placed(u32 index);
// Takes every arena off the list without touching it: for when their memory has been given back
// whole (a precompiled header's, src/parse/pch.h), structs and all.
void arena_place_forget();

// What the process exits with when an arena cannot have what it needs. (server/cc_compile.h's codes end before it.)
constexpr int kNoMemoryExitCode = 78;

namespace detail {
void* arena_push_slow(Arena* arena, u64 size, u64 align);
[[noreturn]] void arena_fatal_exhausted(const Arena* arena, u64 size, u64 align);
void arena_debug_fill(void* p, u64 size, u8 byte);
}  // namespace detail

// Returns `size` bytes aligned to `align` (a power of two), or null if the reservation is
// exhausted or the OS cannot commit more memory. size 0 is allowed and returns a valid
// aligned address.
inline void* arena_try_push(Arena* arena, u64 size, u64 align) {
    UC_ASSERT(arena->base != nullptr);
    UC_ASSERT(is_pow2(align));
    u64 start = (arena->pos + (align - 1)) & ~(align - 1);
    u64 end = start + size;
    if (start < arena->pos || end < start || end > arena->committed) [[unlikely]] {
        return detail::arena_push_slow(arena, size, align);
    }
    arena->pos = end;
    void* p = arena->base + start;
    UC_ASAN_UNPOISON(p, size);
#if UC_DEBUG
    detail::arena_debug_fill(p, size, 0xCD);
#endif
    return p;
}

// As arena_try_push, but exhaustion is fatal. Never returns null.
inline void* arena_push(Arena* arena, u64 size, u64 align) {
    void* p = arena_try_push(arena, size, align);
    if (p == nullptr) [[unlikely]] detail::arena_fatal_exhausted(arena, size, align);
    return p;
}

// The largest position the arena has reached since init.
inline u64 arena_peak(const Arena* arena) { return max_of(arena->peak, arena->pos); }

// Only what was in use before is written: memory above the arena's peak is still zero from the OS, and
// a large table that is mostly not read then costs no page of memory where it is not.
inline void* arena_push_zero(Arena* arena, u64 size, u64 align) {
    const u64 used = UC_DEBUG ? ~u64{0} : arena_peak(arena);  // (debug builds have just filled it)
    u8* p = static_cast<u8*>(arena_push(arena, size, align));
    const u64 start = static_cast<u64>(p - arena->base);
    if (start < used) std::memset(p, 0, min_of(size, used - start));
    return p;
}

// Typed forms. T must be trivially destructible: nothing in an arena ever has a destructor run.
template <class T>
inline T* push_array(Arena* arena, u64 count) {
    static_assert(std::is_trivially_destructible_v<T>);
    if (count > ~u64{0} / sizeof(T)) [[unlikely]] detail::arena_fatal_exhausted(arena, ~u64{0}, 1);
    return static_cast<T*>(arena_push(arena, count * sizeof(T), alignof(T)));
}

template <class T>
inline T* push_array_zero(Arena* arena, u64 count) {
    static_assert(std::is_trivially_destructible_v<T>);
    // (A size past 64 bits is past any reservation too.)
    const u64 size = count > ~u64{0} / sizeof(T) ? ~u64{0} : count * sizeof(T);
    return static_cast<T*>(arena_push_zero(arena, size, alignof(T)));
}

template <class T> inline T* push_struct(Arena* arena) { return push_array<T>(arena, 1); }
template <class T> inline T* push_struct_zero(Arena* arena) { return push_array_zero<T>(arena, 1); }

// Copies `s` into the arena and appends a NUL (not counted in the returned length).
Str push_str(Arena* arena, Str s);

// The current position. Pass it to arena_reset_to later to free everything pushed since.
inline u64 arena_pos(const Arena* arena) { return arena->pos; }

// Frees everything above `pos`, which must be a value arena_pos returned earlier and not
// above the current position. Pages stay committed.
void arena_reset_to(Arena* arena, u64 pos);

inline void arena_reset(Arena* arena) { arena_reset_to(arena, 0); }

// Decommits pages above max(pos, keep_committed), rounded up to commit_chunk. Use after an
// unusually large job so one outlier does not pin memory for the life of the process.
void arena_trim(Arena* arena, u64 keep_committed = 0);

// ---- temporary scopes ------------------------------------------------------------------------

// A saved position. temp_end frees everything pushed since temp_begin. Pairs on one arena
// must end in reverse order of beginning, and every exit from the function must pass temp_end:
// there is no destructor to do it.
//
//   Temp temp = temp_begin(arena);
//   ...
//   temp_end(temp);
struct Temp {
    Arena* arena;
    u64 pos;
};
UC_ASSERT_PLAIN_DATA(Temp);

inline Temp temp_begin(Arena* arena) { return Temp{arena, arena->pos}; }
inline void temp_end(Temp temp) { arena_reset_to(temp.arena, temp.pos); }

}  // namespace uc
