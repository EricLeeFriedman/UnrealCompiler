// Tests of the guard itself. Every other test relies on it, so these check that it really
// sees allocations, on every thread, and that the escape hatch ends where it is told to.
#include <cstdlib>
#include <new>
#include <thread>

#include "base/heap_guard.h"
#include "test.h"

using namespace uct;

namespace {

u32 g_seen = 0;
u64 g_last_size = 0;

void counting_handler(u64 size) {
    atomic_add(&g_seen, 1);
    atomic_store(&g_last_size, size);
}

// count_begin swaps in a handler that counts violations instead of failing the test; count_end
// puts the runner's handler back and must be reached on every path out of the test.
HeapViolationHandler count_begin() {
    atomic_store(&g_seen, 0);
    return heap_set_violation_handler(counting_handler);
}
void count_end(HeapViolationHandler previous) { heap_set_violation_handler(previous); }
u32 seen() { return atomic_load(&g_seen); }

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
    HeapViolationHandler previous = count_begin();
    u64 allocations_before = heap_stats().allocations;
    u64 violations_before = heap_stats().violations;

    void* a = v_new(24);
    CHECK_EQ(seen(), 1);
    CHECK_EQ(atomic_load(&g_last_size), 24);
    void* b = v_new_array(40);
    CHECK_EQ(seen(), 2);
    CHECK_EQ(atomic_load(&g_last_size), 40);
    void* c = v_new_nothrow(56);
    CHECK_EQ(seen(), 3);
    void* d = v_new_aligned(128);
    CHECK_EQ(seen(), 4);
    CHECK_EQ(atomic_load(&g_last_size), 128);
    CHECK_EQ(reinterpret_cast<u64>(d) % 64, 0);

    // The memory is real and usable.
    CHECK(a && b && c && d);
    if (a) std::memset(a, 1, 24);
    if (b) std::memset(b, 2, 40);
    if (c) std::memset(c, 3, 56);
    if (d) std::memset(d, 4, 128);

    // Frees are not violations.
    v_delete(a);
    v_delete_array(b);
    v_delete(c);
    v_delete_aligned(d);
    CHECK_EQ(seen(), 4);

    // Each operator new is counted once, even though it is implemented with malloc.
    CHECK_EQ(heap_stats().allocations - allocations_before, 4);
    CHECK_EQ(heap_stats().violations - violations_before, 4);
    count_end(previous);
}

TEST(heap_guard_reports_malloc_family_where_observable) {
    if (!heap_guard_covers_malloc()) {
        // Windows release builds: only operator new is observable. Documented in heap_guard.h.
#if !defined(_WIN32) || defined(_DEBUG)
        CHECK(!"malloc must be observable on this platform and build type");
#endif
        return;
    }
    HeapViolationHandler previous = count_begin();
    void* a = v_malloc(100);
    CHECK_EQ(seen(), 1);
    CHECK_EQ(atomic_load(&g_last_size), 100);
    void* b = v_calloc(10, 30);
    CHECK_EQ(seen(), 2);
    a = v_realloc(a, 5000);
    CHECK_EQ(seen(), 3);
    CHECK(a && b);
    if (a) std::memset(a, 1, 5000);
    u64 sum = 0;
    for (u32 i = 0; b && i < 300; ++i) sum += static_cast<u8*>(b)[i];
    CHECK_EQ(sum, 0);  // calloc still zeroes
    v_free(a);
    v_free(b);
    CHECK_EQ(seen(), 3);
    count_end(previous);
}

TEST(heap_guard_allow_pairs_nest_and_end) {
    HeapViolationHandler previous = count_begin();
    u64 allocations_before = heap_stats().allocations;
    heap_allow_begin("test");
    v_delete(v_new(8));
    heap_allow_begin("test");
    v_delete(v_new(8));
    heap_allow_end();
    v_delete(v_new(8));  // still inside the outer pair
    heap_allow_end();
    CHECK_EQ(seen(), 0);
    CHECK_EQ(heap_stats().allocations - allocations_before, 3);  // counted, but not violations
    v_delete(v_new(8));
    CHECK_EQ(seen(), 1);
    count_end(previous);
}

TEST(heap_guard_unsealed_heap_is_quiet) {
    HeapViolationHandler previous = count_begin();
    heap_unseal();
    CHECK(!heap_sealed());
    v_delete(v_new(8));
    heap_seal();
    CHECK(heap_sealed());
    CHECK_EQ(seen(), 0);
    v_delete(v_new(8));
    CHECK_EQ(seen(), 1);
    count_end(previous);
}

namespace {
struct ThreadCase {
    u32 stage;
    u32 seen_inside_other_threads_allow;
    u32 seen_plain;
};

void allocating_thread(u32, void* user) {
    ThreadCase* tc = static_cast<ThreadCase*>(user);
    // Stage 1: the main thread is inside heap_allow_begin/end. That must not cover this thread.
    while (atomic_load(&tc->stage) != 1) std::this_thread::yield();
    u32 before = atomic_load(&g_seen);
    v_delete(v_new(16));
    atomic_store(&tc->seen_inside_other_threads_allow, atomic_load(&g_seen) - before);
    atomic_store(&tc->stage, 2);
    // Stage 3: nobody allows anything.
    while (atomic_load(&tc->stage) != 3) std::this_thread::yield();
    before = atomic_load(&g_seen);
    v_delete(v_new(16));
    atomic_store(&tc->seen_plain, atomic_load(&g_seen) - before);
}
}  // namespace

TEST(heap_guard_seal_is_process_wide_and_allow_is_per_thread) {
    HeapViolationHandler previous = count_begin();
    static ThreadCase tc;
    atomic_store(&tc.stage, 0);

    // Thread 0 allocates; thread 1 is the one inside heap_allow_begin/end during stage 1.
    struct Driver {
        static void body(u32 index, void* user) {
            ThreadCase* c = static_cast<ThreadCase*>(user);
            if (index == 0) {
                allocating_thread(index, user);
                return;
            }
            heap_allow_begin("only this thread");
            atomic_store(&c->stage, 1);
            while (atomic_load(&c->stage) != 2) std::this_thread::yield();
            heap_allow_end();
            atomic_store(&c->stage, 3);
        }
    };
    run_threads(2, Driver::body, &tc);
    CHECK_EQ(atomic_load(&tc.seen_inside_other_threads_allow), 1);
    CHECK_EQ(atomic_load(&tc.seen_plain), 1);
    CHECK_EQ(seen(), 2);
    count_end(previous);
}

TEST(heap_guard_handler_can_be_restored) {
    HeapViolationHandler mine = heap_set_violation_handler(counting_handler);
    CHECK(mine != nullptr);  // the runner installed one
    CHECK(heap_set_violation_handler(mine) == counting_handler);
}
