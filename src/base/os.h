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

// Puts a private, copy-on-write view of `size` bytes of the file at `path`, from `offset`, at
// the start of the reservation [address, address + reserved) that os_reserve_at made: those
// bytes then read as the file's, and writing them changes only this process's copy. The rest of
// the range stays reserved. `offset` and `size` are multiples of 64 KiB, and size <= reserved.
// Returns false if the file cannot be mapped there; the range may then be neither (*torn).
// A range with a view in it is not released (os_release) but goes with the process.
bool os_map_file_at(const char* path, u64 offset, u64 size, u64 address, u64 reserved, bool* torn);

// Gives back the range [address, address + reserved) that os_map_file_at put `mapped` bytes of a
// file at the start of (0: none), view and reservation alike.
void os_release_mapped(u64 address, u64 mapped, u64 reserved);

// One piece of a file os_write_file_parts writes.
struct OsPart {
    const void* data;
    u64 size;
};
UC_ASSERT_PLAIN_DATA(OsPart);

// Creates or truncates the file at `path` and writes `parts` to it, in order. False if any step
// fails (the file may then hold part of it).
bool os_write_file_parts(const char* path, const OsPart* parts, u32 count);

// Reads up to `size` bytes from the start of the file at `path` into `buffer`. Returns how many
// it read: 0 if the file cannot be read.
u64 os_read_file_head(const char* path, void* buffer, u64 size);

// The running program, as one number: on Windows from its loaded headers (the linker's time
// stamp, its size and checksum), the same wherever a copy of the file runs; elsewhere its file's
// size and last-write time. 0 if they cannot be read. Two builds of the program are told apart
// by it.
u64 os_program_stamp();

// Backs [p, p+size) with zeroed, readable and writable memory. Both must be page multiples
// inside one reservation. Returns false if the OS is out of memory (commit limit).
bool os_commit(void* p, u64 size);

// As os_commit, but where the system has no memory to give it asks again until it has, for as long as is left of
// the time os_wait_for_memory allowed: beside other compiles, memory is there again as soon as one of them ends.
bool os_commit_waiting(void* p, u64 size);

// How long the process may wait for memory, all its waits together. 0, as at the start: not at all.
void os_wait_for_memory(u32 ms);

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

// Ends the process at once, with nothing run or written on the way.
[[noreturn]] void os_end(int exit_code);

}  // namespace uc
