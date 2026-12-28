// Helper for the death tests in build.py (base.abort.*): each mode must end the process with a
// message on stderr, using the default (unreplaced) handlers.
//
//   uc_abort_test heap    allocate while the heap is sealed
//   uc_abort_test arena   exhaust an arena through arena_push
//   uc_abort_test memory  push to an arena with room when the system has no memory to give (not on Windows)
//   uc_abort_test check   fail a UC_CHECK
#include <new>

#include "base/arena.h"
#include "base/heap_guard.h"
#include "base/os.h"

#if !defined(_WIN32)
#  include <sys/resource.h>
#endif

int main(int argc, char** argv) {
    using namespace uc;
    if (argc != 2) return 2;
    if (std::strcmp(argv[1], "heap") == 0) {
        heap_seal();
        void* (*volatile allocate)(std::size_t) = [](std::size_t n) { return ::operator new(n); };
        allocate(48);
    } else if (std::strcmp(argv[1], "arena") == 0) {
        Arena arena = {};
        if (!arena_init(&arena, {.reserve_size = kilobytes(64), .name = "death-test-arena"})) return 2;
        arena_push(&arena, megabytes(1), 1);
#if !defined(_WIN32)
    } else if (std::strcmp(argv[1], "memory") == 0) {
        Arena arena = {};
        if (!arena_init(&arena, {.reserve_size = megabytes(64), .name = "death-test-arena"})) return 2;
        arena_push(&arena, megabytes(3), 1);
        struct rlimit none = {};
        if (setrlimit(RLIMIT_DATA, &none) != 0) return 2;
        arena_push(&arena, megabytes(1), 1);
#endif
    } else if (std::strcmp(argv[1], "check") == 0) {
        volatile int zero = 0;
        UC_CHECK(zero == 1);
    }
    // Reaching this line means the process survived: report it as exit code 0 so the test
    // (which demands a non-zero exit and the message) fails.
    os_write(2, "survived\n", 9);
    return 0;
}
