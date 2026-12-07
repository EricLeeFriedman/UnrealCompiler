#include "base/os.h"

#include "base/atomic.h"

#if defined(_WIN32)
#  if !defined(WIN32_LEAN_AND_MEAN)
#    define WIN32_LEAN_AND_MEAN
#  endif
#  if !defined(NOMINMAX)
#    define NOMINMAX
#  endif
#  include <windows.h>
#else
#  include <cstdlib>
#  include <fcntl.h>
#  include <sys/mman.h>
#  include <unistd.h>
#endif

namespace uc {

static u64 g_reserve_calls;
static u64 g_commit_calls;
static u64 g_decommit_calls;
static u64 g_release_calls;

OsMemStats os_mem_stats() {
    OsMemStats s = {};
    s.reserve_calls = atomic_load(&g_reserve_calls);
    s.commit_calls = atomic_load(&g_commit_calls);
    s.decommit_calls = atomic_load(&g_decommit_calls);
    s.release_calls = atomic_load(&g_release_calls);
    return s;
}

#if defined(_WIN32)

u64 os_page_size() {
    static u64 cached;
    u64 size = atomic_load(&cached);
    if (size == 0) {
        SYSTEM_INFO info = {};
        GetSystemInfo(&info);
        size = info.dwPageSize;
        atomic_store(&cached, size);
    }
    return size;
}

void* os_reserve(u64 size) {
    atomic_add(&g_reserve_calls, 1);
    return VirtualAlloc(nullptr, static_cast<SIZE_T>(size), MEM_RESERVE, PAGE_NOACCESS);
}

void* os_reserve_at(u64 address, u64 size) {
    atomic_add(&g_reserve_calls, 1);
    return VirtualAlloc(reinterpret_cast<void*>(address), static_cast<SIZE_T>(size), MEM_RESERVE, PAGE_NOACCESS);
}

bool os_commit(void* p, u64 size) {
    atomic_add(&g_commit_calls, 1);
    return VirtualAlloc(p, static_cast<SIZE_T>(size), MEM_COMMIT, PAGE_READWRITE) != nullptr;
}

void os_decommit(void* p, u64 size) {
    atomic_add(&g_decommit_calls, 1);
    BOOL ok = VirtualFree(p, static_cast<SIZE_T>(size), MEM_DECOMMIT);
    UC_CHECK(ok);
}

void os_release(void* p, u64 size) {
    (void)size;
    atomic_add(&g_release_calls, 1);
    BOOL ok = VirtualFree(p, 0, MEM_RELEASE);
    UC_CHECK(ok);
}

void os_write(int fd, const char* data, u64 len) {
    HANDLE handle = GetStdHandle(fd == 2 ? STD_ERROR_HANDLE : STD_OUTPUT_HANDLE);
    if (handle == nullptr || handle == INVALID_HANDLE_VALUE) return;
    while (len > 0) {
        DWORD chunk = len > 0x40000000u ? 0x40000000u : static_cast<DWORD>(len);
        DWORD written = 0;
        if (!WriteFile(handle, data, chunk, &written, nullptr) || written == 0) return;
        data += written;
        len -= written;
    }
}

bool os_map_file_at(const char* path, u64 offset, u64 size, u64 address, u64 reserved, bool* torn) {
    *torn = false;
    HANDLE file = CreateFileA(path, GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) return false;
    HANDLE mapping = CreateFileMappingA(file, nullptr, PAGE_WRITECOPY, 0, 0, nullptr);
    CloseHandle(file);
    if (mapping == nullptr) return false;
    // A view cannot go inside a reservation: the reservation gives way to the view and what is
    // left of it.
    void* at = reinterpret_cast<void*>(address);
    *torn = true;
    bool ok = VirtualFree(at, 0, MEM_RELEASE) != 0 &&
              MapViewOfFileEx(mapping, FILE_MAP_COPY, static_cast<DWORD>(offset >> 32), static_cast<DWORD>(offset), static_cast<SIZE_T>(size), at) == at;
    CloseHandle(mapping);
    if (ok && size < reserved) {
        void* rest = reinterpret_cast<void*>(address + size);
        ok = VirtualAlloc(rest, static_cast<SIZE_T>(reserved - size), MEM_RESERVE, PAGE_NOACCESS) == rest;
    }
    if (ok) *torn = false;
    return ok;
}

void os_abort() {
    if (IsDebuggerPresent()) DebugBreak();
    TerminateProcess(GetCurrentProcess(), 3);
    for (;;) {}
}

#else  // POSIX

u64 os_page_size() {
    static u64 cached;
    u64 size = atomic_load(&cached);
    if (size == 0) {
        size = static_cast<u64>(sysconf(_SC_PAGESIZE));
        atomic_store(&cached, size);
    }
    return size;
}

void* os_reserve(u64 size) {
    atomic_add(&g_reserve_calls, 1);
    void* p = mmap(nullptr, size, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
    return p == MAP_FAILED ? nullptr : p;
}

void* os_reserve_at(u64 address, u64 size) {
    atomic_add(&g_reserve_calls, 1);
    // (A hint, not MAP_FIXED, which would replace what is there: elsewhere is a refusal.)
    void* want = reinterpret_cast<void*>(address);
    void* p = mmap(want, size, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
    if (p == MAP_FAILED) return nullptr;
    if (p != want) {
        munmap(p, size);
        return nullptr;
    }
    return p;
}

bool os_commit(void* p, u64 size) {
    atomic_add(&g_commit_calls, 1);
    return mprotect(p, size, PROT_READ | PROT_WRITE) == 0;
}

void os_decommit(void* p, u64 size) {
    atomic_add(&g_decommit_calls, 1);
    // Remapping drops the pages and makes the range inaccessible again in one call.
    void* r = mmap(p, size, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE | MAP_FIXED, -1, 0);
    UC_CHECK(r == p);
}

void os_release(void* p, u64 size) {
    atomic_add(&g_release_calls, 1);
    int rc = munmap(p, size);
    UC_CHECK(rc == 0);
}

void os_write(int fd, const char* data, u64 len) {
    while (len > 0) {
        ssize_t written = write(fd, data, len);
        if (written <= 0) return;
        data += written;
        len -= static_cast<u64>(written);
    }
}

bool os_map_file_at(const char* path, u64 offset, u64 size, u64 address, u64 reserved, bool* torn) {
    (void)reserved;  // (MAP_FIXED replaces the start of the reservation and leaves the rest)
    *torn = false;
    int fd = open(path, O_RDONLY);
    if (fd < 0) return false;
    void* at = reinterpret_cast<void*>(address);
    void* p = mmap(at, size, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_FIXED, fd, static_cast<off_t>(offset));
    close(fd);
    return p == at;  // (a MAP_FIXED that fails leaves the reservation as it was)
}

void os_abort() { std::abort(); }

#endif

}  // namespace uc
