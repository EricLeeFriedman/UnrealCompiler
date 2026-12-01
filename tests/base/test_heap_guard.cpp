// Tests of the guard itself. Every other test relies on it, so these check that it really
// sees allocations, on every thread, and that the escape hatch is scoped correctly.
#include <cstdlib>
#include <new>
#include <thread>

#include "base/heap_guard.h"
#include "test.h"

using namespace uct;

namespace {

std::atomic<u32> g_seen{0};
std::atomic<u64> g_last_size{0};

void counting_handler(u64 size) {
    g_seen.fetch_add(1);
    g_last_size.store(size);
}

// Swaps in a handler that counts violations instead of failing the test.
struct CountViolations {
    HeapViolationHandler previous;
    CountViolations() : previous(heap_set_violation_handler(counting_handler)) { g_seen.store(0); }
    ~CountViolations() { heap_set_violation_handler(previous); }
    u32 seen() const { return g_seen.load(); }
};

// Allocation calls go through volatile pointers so the optimiser cannot remove them.
void* (*volatile v_new)(std::size_t) = [](std::size_t n) { return ::operator new(n); };
void (*volatile v_delete)(void*) = [](void* p) { ::operator delete(p); };
void* (*volatile v_new_array)(std::size_t) = [](std::size_t n) { return ::operator new[](n); };
void (*volatile v_delete_array)(void*) = [](void* p) { ::operator delete[](p); };
void* (*volatile v_new_nothrow)(std::size_t) = [](std::size_t n) { return ::operator new(n, std::nothrow); };
void* (*volatile v_new_aligned)(std::size_t) = [](std::size_t n) {
    return ::operator new(n, std::align_val_t{64});
};
void (*volatile v_delete_aligned)(void*) = [](void* p) { ::operator delete(p, std::align_val_t{64}); };
void* (*volatile v_malloc)(std::size_t) = std::malloc;
void* (*volatile v_calloc)(std::size_t, std::size_t) = std::calloc;
void* (*volatile v_realloc)(void*, std::size_t) = std::realloc;
void (*volatile v_free)(void*) = std::free;

}  // namespace

TEST(heap_guard_tests_run_sealed) {
    // The runner seals the heap around every test; if this fails, no test proves anything.
    CHECK(heap_sealed());
}

TEST(heap_guard_reports_every_form_of_operator_new) {
    CountViolations count;
    u64 allocations_before = heap_stats().allocations;
    u64 violations_before = heap_stats().violations;

    void* a = v_new(24);
    CHECK_EQ(count.seen(), 1);
    CHECK_EQ(g_last_size.load(), 24);
    void* b = v_new_array(40);
    CHECK_EQ(count.seen(), 2);
    CHECK_EQ(g_last_size.load(), 40);
    void* c = v_new_nothrow(56);
    CHECK_EQ(count.seen(), 3);
    void* d = v_new_aligned(128);
    CHECK_EQ(count.seen(), 4);
    CHECK_EQ(g_last_size.load(), 128);
    CHECK_EQ(reinterpret_cast<u64>(d) % 64, 0);

    // The memory is real and usable.
    REQUIRE(a && b && c && d);
    std::memset(a, 1, 24);
    std::memset(b, 2, 40);
    std::memset(c, 3, 56);
    std::memset(d, 4, 128);

    // Frees are not violations.
    v_delete(a);
    v_delete_array(b);
    v_delete(c);
    v_delete_aligned(d);
    CHECK_EQ(count.seen(), 4);

    // Each operator new is counted once, even though it is implemented with malloc.
    CHECK_EQ(heap_stats().allocations - allocations_before, 4);
    CHECK_EQ(heap_stats().violations - violations_before, 4);
}

TEST(heap_guard_reports_malloc_family_where_observable) {
    if (!heap_guard_covers_malloc()) {
        // Windows release builds: only operator new is observable. Documented in heap_guard.h.
#if !defined(_WIN32) || defined(_DEBUG)
        CHECK(!"malloc must be observable on this platform and build type");
#endif
        return;
    }
    CountViolations count;
    void* a = v_malloc(100);
    CHECK_EQ(count.seen(), 1);
    CHECK_EQ(g_last_size.load(), 100);
    void* b = v_calloc(10, 30);
    CHECK_EQ(count.seen(), 2);
    a = v_realloc(a, 5000);
    CHECK_EQ(count.seen(), 3);
    REQUIRE(a && b);
    std::memset(a, 1, 5000);
    u64 sum = 0;
    for (u32 i = 0; i < 300; ++i) sum += static_cast<u8*>(b)[i];
    CHECK_EQ(sum, 0);  // calloc still zeroes
    v_free(a);
    v_free(b);
    CHECK_EQ(count.seen(), 3);
}

TEST(heap_guard_allow_scope_is_nested_and_scoped) {
    CountViolations count;
    u64 allocations_before = heap_stats().allocations;
    {
        HeapAllowScope outer("test");
        v_delete(v_new(8));
        {
            HeapAllowScope inner("test");
            v_delete(v_new(8));
        }
        v_delete(v_new(8));  // still inside the outer scope
    }
    CHECK_EQ(count.seen(), 0);
    CHECK_EQ(heap_stats().allocations - allocations_before, 3);  // counted, but not violations
    v_delete(v_new(8));
    CHECK_EQ(count.seen(), 1);
}

TEST(heap_guard_unsealed_heap_is_quiet) {
    CountViolations count;
    heap_unseal();
    CHECK(!heap_sealed());
    v_delete(v_new(8));
    heap_seal();
    CHECK(heap_sealed());
    CHECK_EQ(count.seen(), 0);
    v_delete(v_new(8));
    CHECK_EQ(count.seen(), 1);
}

namespace {
struct ThreadCase {
    std::atomic<u32> stage{0};
    std::atomic<u32> seen_inside_other_threads_allow{0};
    std::atomic<u32> seen_plain{0};
};

void allocating_thread(u32, void* user) {
    ThreadCase* tc = static_cast<ThreadCase*>(user);
    // Stage 1: the main thread holds a HeapAllowScope. That must not cover this thread.
    while (tc->stage.load() != 1) std::this_thread::yield();
    u32 before = g_seen.load();
    v_delete(v_new(16));
    tc->seen_inside_other_threads_allow.store(g_seen.load() - before);
    tc->stage.store(2);
    // Stage 3: nobody allows anything.
    while (tc->stage.load() != 3) std::this_thread::yield();
    before = g_seen.load();
    v_delete(v_new(16));
    tc->seen_plain.store(g_seen.load() - before);
}
}  // namespace

TEST(heap_guard_seal_is_process_wide_and_allow_is_per_thread) {
    CountViolations count;
    static ThreadCase tc;
    tc.stage.store(0);

    // Thread 0 allocates; thread 1 is the one holding a HeapAllowScope during stage 1.
    struct Driver {
        static void body(u32 index, void* user) {
            ThreadCase* c = static_cast<ThreadCase*>(user);
            if (index == 0) {
                allocating_thread(index, user);
                return;
            }
            {
                HeapAllowScope allow("only this thread");
                c->stage.store(1);
                while (c->stage.load() != 2) std::this_thread::yield();
            }
            c->stage.store(3);
        }
    };
    run_threads(2, Driver::body, &tc);
    CHECK_EQ(tc.seen_inside_other_threads_allow.load(), 1);
    CHECK_EQ(tc.seen_plain.load(), 1);
    CHECK_EQ(count.seen(), 2);
}

TEST(heap_guard_handler_can_be_restored) {
    HeapViolationHandler mine = heap_set_violation_handler(counting_handler);
    CHECK(mine != nullptr);  // the runner installed one
    CHECK(heap_set_violation_handler(mine) == counting_handler);
}
