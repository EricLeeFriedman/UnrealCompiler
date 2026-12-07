// The only place the compiler talks to the OS about memory. Win64 is the product target
// (VirtualAlloc); the POSIX path (mmap) exists so the same code is tested on Linux CI.
#pragma once

#include "base/core.h"

namespace uc {

// Size of a page, the unit of commit. 4 KiB on x64 Windows and Linux.
u64 os_page_size();

// Reserves `size` bytes of address space with no backing memory. Returns null on failure.
// `size` must be a non-zero multiple of os_page_size().
void* os_reserve(u64 size);

// As os_reserve, at exactly `address` (a multiple of 64 KiB). Returns null if that range is
// not free.
void* os_reserve_at(u64 address, u64 size);

// Backs [p, p+size) with zeroed, readable and writable memory. Both must be page multiples
// inside one reservation. Returns false if the OS is out of memory (commit limit).
bool os_commit(void* p, u64 size);

// Gives the memory behind [p, p+size) back to the OS; the range stays reserved and must be
// committed again before use (it then reads as zero).
void os_decommit(void* p, u64 size);

// Releases a whole reservation made by os_reserve. `size` is the size passed to os_reserve.
void os_release(void* p, u64 size);

// Process-wide call counters. Tests use these to prove that steady-state work makes no
// memory system calls.
struct OsMemStats {
    u64 reserve_calls;
    u64 commit_calls;
    u64 decommit_calls;
    u64 release_calls;
};
OsMemStats os_mem_stats();

// Unbuffered write to stdout (fd 1) or stderr (fd 2). Never allocates.
void os_write(int fd, const char* data, u64 len);

[[noreturn]] void os_abort();

}  // namespace uc
