// Test runner. Every test body runs with the heap sealed and a violation handler that fails
// the test, so the whole suite doubles as proof that uc_base does not allocate.
//
//   uc_base_tests            run everything
//   uc_base_tests <substr>   run tests whose name contains <substr>
//   uc_base_tests --list     print test names
#include <thread>

#include "base/heap_guard.h"
#include "base/os.h"
#include "test.h"

#if defined(_MSC_VER)
#  include <crtdbg.h>
#  include <cstdlib>
#endif
#if !defined(_WIN32)
#  include <sys/resource.h>
#endif

namespace uct {

static TestCase* g_tests = nullptr;
static u32 g_failures = 0;
static u32 g_heap_violations = 0;
static thread_local bool t_expecting_fatal = false;
std::jmp_buf g_fatal_jump;

bool register_test(TestCase* test_case) {
    // Append, so tests run in definition order within a file.
    TestCase** tail = &g_tests;
    while (*tail) tail = &(*tail)->next;
    *tail = test_case;
    return true;
}

static void print(const char* s) { os_write(1, s, std::strlen(s)); }
static void print_u64(u64 v) {
    char digits[24];
    os_write(1, digits, format_u64(digits, v));
}

void fail(const char* file, int line, const char* text) {
    u32 n = atomic_add(&g_failures, 1) + 1;
    if (n > 25) return;  // keep a runaway loop readable
    print("  FAIL ");
    print(file);
    print(":");
    print_u64(static_cast<u64>(line));
    print(": ");
    print(text);
    print("\n");
}

void fail_eq(const char* file, int line, const char* a_text, const char* b_text, u64 a, u64 b) {
    u32 n = atomic_add(&g_failures, 1) + 1;
    if (n > 25) return;
    print("  FAIL ");
    print(file);
    print(":");
    print_u64(static_cast<u64>(line));
    print(": CHECK_EQ(");
    print(a_text);
    print(", ");
    print(b_text);
    print("): ");
    print_u64(a);
    print(" != ");
    print_u64(b);
    print("\n");
}

u32 failure_count() { return atomic_load(&g_failures); }

void expect_fatal_begin() { t_expecting_fatal = true; }

void expect_fatal_end(bool fatal_happened, const char* file, int line, const char* text) {
    t_expecting_fatal = false;
    if (!fatal_happened) {
        fail(file, line, "expected a fatal error from:");
        fail(file, line, text);
    }
}

static void fatal_handler(const char*, int, const char*) {
    if (t_expecting_fatal) std::longjmp(g_fatal_jump, 1);
    // Unexpected: fall through to the default print-and-abort.
}

static void violation_handler(u64 size) {
    atomic_add(&g_heap_violations, 1);
    char digits[24];
    u32 n = format_u64(digits, size);
    print("  FAIL heap allocation while sealed, bytes: ");
    os_write(1, digits, n);
    print("\n");
}

void run_threads(u32 count, void (*fn)(u32 thread_index, void* user), void* user) {
    constexpr u32 kMaxThreads = 64;
    UC_CHECK(count <= kMaxThreads);
    std::thread threads[kMaxThreads];
    u32 started = 0;
    u32 go = 0;
    u32 done = 0;
    u32 may_exit = 0;

    // Starting and ending a thread allocates inside the C++ runtime (and inside sanitizer
    // runtimes), on the new thread as well as this one. That is startup and shutdown cost, so
    // the heap is unsealed for exactly those two windows. The bodies run sealed.
    bool was_sealed = heap_sealed();
    heap_unseal();
    for (u32 i = 0; i < count; ++i) {
        threads[i] = std::thread([&, i] {
            atomic_add(&started, 1);
            while (atomic_load(&go) == 0) std::this_thread::yield();
            fn(i, user);
            atomic_add(&done, 1);
            while (atomic_load(&may_exit) == 0) std::this_thread::yield();
        });
    }
    while (atomic_load(&started) != count) std::this_thread::yield();
    if (was_sealed) heap_seal();
    atomic_store(&go, 1);

    while (atomic_load(&done) != count) std::this_thread::yield();
    heap_unseal();
    atomic_store(&may_exit, 1);
    for (u32 i = 0; i < count; ++i) threads[i].join();
    if (was_sealed) heap_seal();
}

static bool contains(const char* haystack, const char* needle) {
    return std::strstr(haystack, needle) != nullptr;
}

}  // namespace uct

int main(int argc, char** argv) {
    using namespace uct;

#if defined(_MSC_VER)
    // Never block CI on a dialog box.
    _set_abort_behavior(0, _WRITE_ABORT_MSG | _CALL_REPORTFAULT);
    _CrtSetReportMode(_CRT_ASSERT, _CRTDBG_MODE_FILE);
    _CrtSetReportFile(_CRT_ASSERT, _CRTDBG_FILE_STDERR);
    _CrtSetReportMode(_CRT_ERROR, _CRTDBG_MODE_FILE);
    _CrtSetReportFile(_CRT_ERROR, _CRTDBG_FILE_STDERR);
#endif

#if !defined(_WIN32)
    // (As much stack as build.py's BIG_STACK has the Windows linker give the compiler, as jcc_frontend.cpp has it.)
    constexpr rlim_t kStack = rlim_t{UC_ASAN ? 600 : 160} << 20;
    struct rlimit stack = {};
    if (getrlimit(RLIMIT_STACK, &stack) == 0 && stack.rlim_cur < kStack) {
        stack.rlim_cur = stack.rlim_max < kStack ? stack.rlim_max : kStack;
        setrlimit(RLIMIT_STACK, &stack);
    }
#endif

    const char* filter = nullptr;
    if (argc > 1) {
        if (std::strcmp(argv[1], "--list") == 0) {
            for (TestCase* t = g_tests; t; t = t->next) {
                print(t->name);
                print("\n");
            }
            return 0;
        }
        filter = argv[1];
    }

    bool covers_new = heap_guard_covers_new();
    bool covers_malloc = heap_guard_covers_malloc();
    print("heap guard: operator new ");
    print(covers_new ? "observed" : "NOT observed");
    print(", malloc ");
    print(covers_malloc ? "observed\n" : "NOT observed (expected on Windows release builds)\n");

    set_fatal_handler(fatal_handler);
    heap_set_violation_handler(violation_handler);

    u32 ran = 0;
    u32 failed = 0;
    for (TestCase* t = g_tests; t; t = t->next) {
        if (filter && !contains(t->name, filter)) continue;
        u32 failures_before = atomic_load(&g_failures);
        u32 violations_before = atomic_load(&g_heap_violations);

        heap_seal();
        t->fn();
        heap_unseal();

        bool ok = atomic_load(&g_failures) == failures_before && atomic_load(&g_heap_violations) == violations_before;
        print(ok ? "[ ok ] " : "[FAIL] ");
        print(t->name);
        print("\n");
        ++ran;
        if (!ok) ++failed;
    }

    print_u64(ran);
    print(" tests, ");
    print_u64(failed);
    print(" failed\n");
    if (!covers_new) {
        print("FAIL: operator new is not observed, so the no-heap checks prove nothing\n");
        return 1;
    }
    if (ran == 0) {
        print("FAIL: no tests matched\n");
        return 1;
    }
    return failed == 0 ? 0 : 1;
}
