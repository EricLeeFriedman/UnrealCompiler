// Per-thread scratch arenas.
//
// Every thread that runs compiler code calls thread_arenas_init() once when it starts (that
// is the only point where it makes system calls) and thread_arenas_shutdown() before it
// exits. After that, any function can get temporary memory without a lock and without being
// handed an arena:
//
//   Str join(Arena* out, Str a, Str b) {
//       ScratchScope scratch(out);          // `out` is where the result goes: must not be reused
//       char* tmp = push_array<char>(scratch.arena(), a.len + b.len);
//       ...
//       return push_str(out, Str{tmp, a.len + b.len});
//   }                                       // scratch memory is released here
//
// There are two scratch arenas per thread. The "conflict" argument exists because a caller may
// itself pass a scratch arena as `out`; taking the other one keeps the callee's temporaries from
// landing on top of the caller's result. Pass every arena the function allocates results into.
#pragma once

#include "base/arena.h"

namespace uc {

struct ThreadArenasDesc {
    u64 scratch_reserve_size = gigabytes(1);  // per scratch arena, address space only
    u64 scratch_commit_chunk = 0;             // 0 = Arena default
};

inline constexpr u32 kScratchArenaCount = 2;

// Creates this thread's scratch arenas. Returns false if the OS refuses the reservations.
bool thread_arenas_init(const ThreadArenasDesc& desc = {});

// Releases them. Every scratch scope on this thread must have ended.
void thread_arenas_shutdown();

bool thread_arenas_ready();

// Direct access, for stats and tests. `index` < kScratchArenaCount.
Arena* thread_scratch_arena(u32 index);

struct Scratch {
    Arena* arena = nullptr;
    u64 pos = 0;
};

// Returns one of this thread's scratch arenas that is not in `conflicts`, with its position
// saved. Fatal if thread_arenas_init was not called on this thread or if every scratch arena
// conflicts.
Scratch scratch_begin(const Arena* const* conflicts, u32 conflict_count);

inline Scratch scratch_begin(const Arena* conflict = nullptr) {
    return scratch_begin(&conflict, conflict ? 1u : 0u);
}

inline void scratch_end(Scratch scratch) { arena_reset_to(scratch.arena, scratch.pos); }

struct ScratchScope {
    Scratch scratch;
    explicit ScratchScope(const Arena* conflict = nullptr) : scratch(scratch_begin(conflict)) {}
    ScratchScope(const Arena* const* conflicts, u32 count) : scratch(scratch_begin(conflicts, count)) {}
    ~ScratchScope() { scratch_end(scratch); }
    ScratchScope(const ScratchScope&) = delete;
    ScratchScope& operator=(const ScratchScope&) = delete;
    Arena* arena() const { return scratch.arena; }
};

}  // namespace uc
