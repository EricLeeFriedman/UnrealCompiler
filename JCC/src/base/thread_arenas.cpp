#include "base/thread_arenas.h"

namespace uc {

namespace {
struct ThreadArenas {
    Arena scratch[kScratchArenaCount];
    bool ready;
};
UC_ASSERT_PLAIN_DATA(ThreadArenas);
// Zero-initialised plain data, so the runtime needs no lazy TLS setup and no thread-exit call.
constinit thread_local ThreadArenas t_arenas = {};
}  // namespace

bool thread_arenas_init(const ThreadArenasDesc& desc) {
    UC_CHECK(!t_arenas.ready);
    for (u32 i = 0; i < kScratchArenaCount; ++i) {
        ArenaDesc arena_desc = {};
        arena_desc.reserve_size = desc.scratch_reserve_size != 0 ? desc.scratch_reserve_size : gigabytes(1);
        arena_desc.commit_chunk = desc.scratch_commit_chunk;
        arena_desc.name = "scratch";
        if (!arena_init(&t_arenas.scratch[i], arena_desc)) {
            for (u32 j = 0; j < i; ++j) arena_destroy(&t_arenas.scratch[j]);
            return false;
        }
    }
    t_arenas.ready = true;
    return true;
}

void thread_arenas_shutdown() {
    if (!t_arenas.ready) return;
    for (u32 i = 0; i < kScratchArenaCount; ++i) {
        UC_CHECK(t_arenas.scratch[i].pos == 0);  // a scratch scope is still open
        arena_destroy(&t_arenas.scratch[i]);
    }
    t_arenas.ready = false;
}

bool thread_arenas_ready() { return t_arenas.ready; }

Arena* thread_scratch_arena(u32 index) {
    UC_CHECK(t_arenas.ready);
    UC_CHECK(index < kScratchArenaCount);
    return &t_arenas.scratch[index];
}

Scratch scratch_begin(const Arena* const* conflicts, u32 conflict_count) {
    if (!t_arenas.ready) [[unlikely]] {
        UC_FATAL("scratch_begin: thread_arenas_init was not called on this thread");
    }
    for (u32 i = 0; i < kScratchArenaCount; ++i) {
        Arena* candidate = &t_arenas.scratch[i];
        bool conflict = false;
        for (u32 c = 0; c < conflict_count; ++c) {
            if (conflicts[c] == candidate) {
                conflict = true;
                break;
            }
        }
        if (!conflict) return Scratch{candidate, candidate->pos};
    }
    UC_FATAL("scratch_begin: every scratch arena is in the conflict list");
}

}  // namespace uc
