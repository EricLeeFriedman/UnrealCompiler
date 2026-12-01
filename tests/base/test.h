// A minimal test harness that itself never touches the heap, so every test can run with the
// heap sealed (see test_main.cpp). No iostream, no std::string, no printf.
#pragma once

#include <csetjmp>

#include "base/atomic.h"
#include "base/core.h"

#if defined(_MSC_VER) && !defined(__clang__)
// setjmp is used on purpose (CHECK_FATAL); nothing here has a destructor for it to skip.
#  pragma warning(disable : 4611)
#endif

namespace uct {

using namespace uc;

struct TestCase {
    const char* name;
    void (*fn)();
    TestCase* next;
};

// Appends to the run list. Returns a value so TEST can call it from a static initializer,
// which is how a test adds itself without anything in main naming it.
bool register_test(TestCase* test_case);

// Records a failure and prints "file:line: text".
void fail(const char* file, int line, const char* text);
void fail_eq(const char* file, int line, const char* a_text, const char* b_text, u64 a, u64 b);
// Total failures recorded so far in this run (used to stop noisy loops early).
u32 failure_count();

// Fatal-error expectations: UC_CHECK failures and arena exhaustion jump back to the test.
extern std::jmp_buf g_fatal_jump;
void expect_fatal_begin();
void expect_fatal_end(bool fatal_happened, const char* file, int line, const char* text);

// Deterministic PRNG (splitmix64).
struct Rng {
    u64 state;  // the seed: `Rng rng = {seed};`
    u64 next() {
        u64 z = (state += 0x9E3779B97F4A7C15ull);
        z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ull;
        z = (z ^ (z >> 27)) * 0x94D049BB133111EBull;
        return z ^ (z >> 31);
    }
    // Uniform in [0, bound). bound > 0.
    u64 below(u64 bound) { return next() % bound; }
    // Uniform in [lo, hi].
    u64 range(u64 lo, u64 hi) { return lo + below(hi - lo + 1); }
};

// Runs fn(thread_index, user) on `count` new threads and joins them. All bodies start together
// once every thread exists, and run with the heap sealed like any test; only thread creation
// and teardown happen unsealed.
void run_threads(u32 count, void (*fn)(u32 thread_index, void* user), void* user);

}  // namespace uct

#define UCT_CONCAT2(a, b) a##b
#define UCT_CONCAT(a, b) UCT_CONCAT2(a, b)

#define TEST(name)                                                              \
    static void UCT_CONCAT(uct_test_, name)();                                  \
    static ::uct::TestCase UCT_CONCAT(uct_case_, name) = {#name, UCT_CONCAT(uct_test_, name), nullptr}; \
    [[maybe_unused]] static const bool UCT_CONCAT(uct_registered_, name) =      \
        ::uct::register_test(&UCT_CONCAT(uct_case_, name));                     \
    static void UCT_CONCAT(uct_test_, name)()

#define CHECK(cond)                                                             \
    do {                                                                        \
        if (!(cond)) ::uct::fail(__FILE__, __LINE__, "CHECK(" #cond ")");       \
    } while (0)

// Compares as u64 and prints both values on failure.
#define CHECK_EQ(a, b)                                                          \
    do {                                                                        \
        ::uc::u64 uct_a = static_cast<::uc::u64>(a);                            \
        ::uc::u64 uct_b = static_cast<::uc::u64>(b);                            \
        if (uct_a != uct_b) ::uct::fail_eq(__FILE__, __LINE__, #a, #b, uct_a, uct_b); \
    } while (0)

// Like CHECK, but leaves the test when the condition is false.
#define REQUIRE(cond)                                                           \
    do {                                                                        \
        if (!(cond)) {                                                          \
            ::uct::fail(__FILE__, __LINE__, "REQUIRE(" #cond ")");              \
            return;                                                             \
        }                                                                       \
    } while (0)

// Passes only if `statement` ends in uc::fatal (a failed UC_CHECK, arena exhaustion, ...).
#define CHECK_FATAL(statement)                                                  \
    do {                                                                        \
        ::uct::expect_fatal_begin();                                            \
        if (setjmp(::uct::g_fatal_jump) == 0) {                                 \
            statement;                                                          \
            ::uct::expect_fatal_end(false, __FILE__, __LINE__, #statement);     \
        } else {                                                                \
            ::uct::expect_fatal_end(true, __FILE__, __LINE__, #statement);      \
        }                                                                       \
    } while (0)
