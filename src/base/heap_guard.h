// heap_guard: proves at runtime that steady-state code does not touch the general-purpose heap.
//
// Link the `uc_heap_guard` object library into an executable and every operator new, and
// malloc/calloc/realloc where the platform lets us see them, is counted. After heap_seal(),
// any such allocation on any thread is a violation: by default the process prints the size
// and stops on the spot. Run it under a debugger and the stop lands in the offending call.
//
//   int main() {
//       start_threads_and_reserve_arenas();   // startup may allocate
//       uc::heap_seal();                      // from here on: arenas only
//       serve();
//   }
//
// Code that must call something that allocates (a third-party library, process spawning,
// the temporary LLVM stage) wraps the call in a HeapAllowScope. Allowing is per thread and
// should be rare enough to grep for.
//
// What is covered:
//   - operator new / new[] in every form: all platforms, all build types. (Under
//     ThreadSanitizer the runtime's own operator new is kept and observed through its hook.)
//   - malloc family: Linux (glibc) always; Windows in Debug builds (CRT allocation hook).
//     Windows Release builds see only operator new. heap_guard_covers_malloc() reports it.
//   - Not covered: direct OS calls (VirtualAlloc, HeapAlloc, mmap). Arena commits are counted
//     separately by os_mem_stats().
//
// These functions live in uc_base and work without the hooks linked; they just never see an
// allocation then (heap_guard_covers_new() returns false).
#pragma once

#include "base/core.h"

namespace uc {

// Starts/stops treating heap allocations as violations, process-wide.
void heap_seal();
void heap_unseal();
bool heap_sealed();

// Permits heap allocation on the current thread while in scope. Nests.
struct HeapAllowScope {
    // `reason` documents the exception at the call site; it is not stored.
    explicit HeapAllowScope(const char* reason);
    ~HeapAllowScope();
    HeapAllowScope(const HeapAllowScope&) = delete;
    HeapAllowScope& operator=(const HeapAllowScope&) = delete;
};

struct HeapStats {
    u64 allocations;  // every allocation seen since process start, allowed or not
    u64 violations;   // allocations made while sealed and outside a HeapAllowScope
};
HeapStats heap_stats();

// Replaces what happens on a violation. The handler gets the requested size; if it returns,
// the allocation proceeds. Pass null to restore the default (print and abort). Returns the
// previous handler. Allocations made by the handler itself are not reported.
using HeapViolationHandler = void (*)(u64 size);
HeapViolationHandler heap_set_violation_handler(HeapViolationHandler handler);

// True if this executable's operator new / malloc are observed. They perform one small
// allocation to find out, so call them before heap_seal().
bool heap_guard_covers_new();
bool heap_guard_covers_malloc();

// Called by the hooks for every allocation. Not for general use.
void heap_guard_note_allocation(u64 size);

}  // namespace uc
