#include "base/heap_guard.h"

#include <atomic>
#include <cstdlib>
#include <new>

#include "base/os.h"

namespace uc {

namespace {
std::atomic<bool> g_sealed{false};
std::atomic<u64> g_allocations{0};
std::atomic<u64> g_violations{0};
std::atomic<HeapViolationHandler> g_handler{nullptr};

// Volatile: see t_inside_new in heap_hooks.cpp. The compiler must not fold an allow scope away
// around a call it believes cannot observe this variable.
constinit thread_local volatile u32 t_allow_depth = 0;
constinit thread_local bool t_in_handler = false;

void default_violation_handler(u64 size) {
    char digits[24];
    u32 n = format_u64(digits, size);
    const char prefix[] = "heap_guard: heap allocation of ";
    const char suffix[] = " bytes while the heap is sealed\n";
    os_write(2, prefix, sizeof(prefix) - 1);
    os_write(2, digits, n);
    os_write(2, suffix, sizeof(suffix) - 1);
    os_abort();
}
}  // namespace

void heap_seal() { g_sealed.store(true); }
void heap_unseal() { g_sealed.store(false); }
bool heap_sealed() { return g_sealed.load(std::memory_order_relaxed); }

HeapAllowScope::HeapAllowScope(const char* reason) {
    (void)reason;
    t_allow_depth = t_allow_depth + 1;
}

HeapAllowScope::~HeapAllowScope() {
    UC_CHECK(t_allow_depth != 0);
    t_allow_depth = t_allow_depth - 1;
}

HeapStats heap_stats() {
    HeapStats s;
    s.allocations = g_allocations.load(std::memory_order_relaxed);
    s.violations = g_violations.load(std::memory_order_relaxed);
    return s;
}

HeapViolationHandler heap_set_violation_handler(HeapViolationHandler handler) {
    return g_handler.exchange(handler);
}

void heap_guard_note_allocation(u64 size) {
    g_allocations.fetch_add(1, std::memory_order_relaxed);
    if (!g_sealed.load(std::memory_order_relaxed)) return;
    if (t_allow_depth != 0 || t_in_handler) return;
    g_violations.fetch_add(1, std::memory_order_relaxed);
    t_in_handler = true;
    HeapViolationHandler handler = g_handler.load();
    if (handler) {
        handler(size);
    } else {
        default_violation_handler(size);
    }
    t_in_handler = false;
}

// The probes call through volatile pointers so the compiler cannot elide the allocation.
bool heap_guard_covers_new() {
    HeapAllowScope allow("heap_guard probe");
    void* (*volatile allocate)(std::size_t) = [](std::size_t n) { return ::operator new(n); };
    void (*volatile release)(void*) = [](void* p) { ::operator delete(p); };
    u64 before = g_allocations.load();
    void* p = allocate(8);
    u64 after = g_allocations.load();
    release(p);
    return after != before;
}

bool heap_guard_covers_malloc() {
    HeapAllowScope allow("heap_guard probe");
    void* (*volatile allocate)(std::size_t) = std::malloc;
    void (*volatile release)(void*) = std::free;
    u64 before = g_allocations.load();
    void* p = allocate(8);
    u64 after = g_allocations.load();
    release(p);
    return after != before;
}

}  // namespace uc
