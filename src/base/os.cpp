#include "base/os.h"

#include <atomic>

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
#  include <sys/mman.h>
#  include <unistd.h>
#endif

namespace uc {

static std::atomic<u64> g_reserve_calls{0};
static std::atomic<u64> g_commit_calls{0};
static std::atomic<u64> g_decommit_calls{0};
static std::atomic<u64> g_release_calls{0};

OsMemStats os_mem_stats() {
    OsMemStats s;
    s.reserve_calls = g_reserve_calls.load(std::memory_order_relaxed);
    s.commit_calls = g_commit_calls.load(std::memory_order_relaxed);
    s.decommit_calls = g_decommit_calls.load(std::memory_order_relaxed);
    s.release_calls = g_release_calls.load(std::memory_order_relaxed);
    return s;
}

#if defined(_WIN32)

u64 os_page_size() {
    static std::atomic<u64> cached{0};
    u64 size = cached.load(std::memory_order_relaxed);
    if (size == 0) {
        SYSTEM_INFO info;
        GetSystemInfo(&info);
        size = info.dwPageSize;
        cached.store(size, std::memory_order_relaxed);
    }
    return size;
}

void* os_reserve(u64 size) {
    g_reserve_calls.fetch_add(1, std::memory_order_relaxed);
    return VirtualAlloc(nullptr, static_cast<SIZE_T>(size), MEM_RESERVE, PAGE_NOACCESS);
}

bool os_commit(void* p, u64 size) {
    g_commit_calls.fetch_add(1, std::memory_order_relaxed);
    return VirtualAlloc(p, static_cast<SIZE_T>(size), MEM_COMMIT, PAGE_READWRITE) != nullptr;
}

void os_decommit(void* p, u64 size) {
    g_decommit_calls.fetch_add(1, std::memory_order_relaxed);
    BOOL ok = VirtualFree(p, static_cast<SIZE_T>(size), MEM_DECOMMIT);
    UC_CHECK(ok);
}

void os_release(void* p, u64 size) {
    (void)size;
    g_release_calls.fetch_add(1, std::memory_order_relaxed);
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

void os_abort() {
    if (IsDebuggerPresent()) DebugBreak();
    TerminateProcess(GetCurrentProcess(), 3);
    for (;;) {}
}

#else  // POSIX

u64 os_page_size() {
    static std::atomic<u64> cached{0};
    u64 size = cached.load(std::memory_order_relaxed);
    if (size == 0) {
        size = static_cast<u64>(sysconf(_SC_PAGESIZE));
        cached.store(size, std::memory_order_relaxed);
    }
    return size;
}

void* os_reserve(u64 size) {
    g_reserve_calls.fetch_add(1, std::memory_order_relaxed);
    void* p = mmap(nullptr, size, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
    return p == MAP_FAILED ? nullptr : p;
}

bool os_commit(void* p, u64 size) {
    g_commit_calls.fetch_add(1, std::memory_order_relaxed);
    return mprotect(p, size, PROT_READ | PROT_WRITE) == 0;
}

void os_decommit(void* p, u64 size) {
    g_decommit_calls.fetch_add(1, std::memory_order_relaxed);
    // Remapping drops the pages and makes the range inaccessible again in one call.
    void* r = mmap(p, size, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE | MAP_FIXED, -1, 0);
    UC_CHECK(r == p);
}

void os_release(void* p, u64 size) {
    g_release_calls.fetch_add(1, std::memory_order_relaxed);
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

void os_abort() { std::abort(); }

#endif

}  // namespace uc
