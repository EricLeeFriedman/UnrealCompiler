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
#  include <cerrno>
#  include <cstdlib>
#  include <fcntl.h>
#  include <sys/mman.h>
#  include <sys/stat.h>
#  include <time.h>
#  include <unistd.h>
#endif

namespace uc {

static u64 g_reserve_calls;
static u64 g_commit_calls;
static u64 g_decommit_calls;
static u64 g_release_calls;
static u32 g_memory_wait_ms;  // what is left of it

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

// Whether the call before failed for want of memory, not for what it was asked.
static bool memory_was_short() {
    DWORD error = GetLastError();
    return error == ERROR_COMMITMENT_LIMIT || error == ERROR_NOT_ENOUGH_MEMORY || error == ERROR_NO_SYSTEM_RESOURCES;
}

static void sleep_ms(u32 ms) { Sleep(ms); }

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

void os_release_mapped(u64 address, u64 mapped, u64 reserved) {
    atomic_add(&g_release_calls, 1);
    void* at = reinterpret_cast<void*>(address);
    if (mapped == 0) {
        UC_CHECK(VirtualFree(at, 0, MEM_RELEASE) != 0);
        return;
    }
    UC_CHECK(UnmapViewOfFile(at) != 0);
    if (mapped < reserved) UC_CHECK(VirtualFree(reinterpret_cast<void*>(address + mapped), 0, MEM_RELEASE) != 0);
}

bool os_write_file_parts(const char* path, const OsPart* parts, u32 count) {
    HANDLE file = CreateFileA(path, GENERIC_WRITE, FILE_SHARE_READ, nullptr, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) return false;
    bool ok = true;
    for (u32 i = 0; i < count && ok; ++i) {
        const u8* data = static_cast<const u8*>(parts[i].data);
        u64 left = parts[i].size;
        while (left > 0 && ok) {
            DWORD chunk = left > 0x40000000u ? 0x40000000u : static_cast<DWORD>(left);
            DWORD written = 0;
            ok = WriteFile(file, data, chunk, &written, nullptr) && written != 0;
            data += written;
            left -= written;
        }
    }
    return CloseHandle(file) && ok;
}

u64 os_read_file_head(const char* path, void* buffer, u64 size) {
    HANDLE file = CreateFileA(path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr, OPEN_EXISTING,
                              FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) return 0;
    u8* out = static_cast<u8*>(buffer);
    u64 got = 0;
    while (got < size) {
        u64 left = size - got;
        DWORD n = 0;
        if (!ReadFile(file, out + got, left > 0x40000000u ? 0x40000000u : static_cast<DWORD>(left), &n, nullptr) || n == 0) break;
        got += n;
    }
    CloseHandle(file);
    return got;
}

u64 os_program_stamp() {
    // From the loaded program's own headers, not its file's: a remote build agent (Unreal Build
    // Accelerator) runs the program from a copy whose last-write time is its own, and an image
    // made on one machine must be taken on the other. The linker's time stamp (a hash of the
    // contents under /Brepro), the size in memory and the checksum tell two builds apart.
    const u8* base = reinterpret_cast<const u8*>(GetModuleHandleW(nullptr));
    if (!base) return 0;
    const IMAGE_DOS_HEADER* dos = reinterpret_cast<const IMAGE_DOS_HEADER*>(base);
    const IMAGE_NT_HEADERS* nt = reinterpret_cast<const IMAGE_NT_HEADERS*>(base + dos->e_lfanew);
    u64 stamp = nt->FileHeader.TimeDateStamp;
    u64 size = nt->OptionalHeader.SizeOfImage;
    u64 checksum = nt->OptionalHeader.CheckSum;
    return ((size * 0x9E3779B97F4A7C15ull) ^ stamp) * 0x100000001B3ull ^ checksum;
}

void os_abort() {
    if (IsDebuggerPresent()) DebugBreak();
    TerminateProcess(GetCurrentProcess(), 3);
    for (;;) {}
}

void os_end(int exit_code) {
    TerminateProcess(GetCurrentProcess(), static_cast<UINT>(exit_code));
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

static bool memory_was_short() { return errno == ENOMEM; }

static void sleep_ms(u32 ms) {
    timespec time = {0, static_cast<long>(ms) * 1000000};
    nanosleep(&time, nullptr);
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

void os_release_mapped(u64 address, u64 mapped, u64 reserved) {
    (void)mapped;  // (one munmap takes the view and the rest of the reservation)
    atomic_add(&g_release_calls, 1);
    int rc = munmap(reinterpret_cast<void*>(address), reserved);
    UC_CHECK(rc == 0);
}

bool os_write_file_parts(const char* path, const OsPart* parts, u32 count) {
    int fd = open(path, O_WRONLY | O_CREAT | O_TRUNC, 0644);
    if (fd < 0) return false;
    bool ok = true;
    for (u32 i = 0; i < count && ok; ++i) {
        const u8* data = static_cast<const u8*>(parts[i].data);
        u64 left = parts[i].size;
        while (left > 0 && ok) {
            ssize_t written = write(fd, data, left);
            ok = written > 0;
            if (ok) {
                data += written;
                left -= static_cast<u64>(written);
            }
        }
    }
    return close(fd) == 0 && ok;
}

u64 os_read_file_head(const char* path, void* buffer, u64 size) {
    int fd = open(path, O_RDONLY);
    if (fd < 0) return 0;
    u8* out = static_cast<u8*>(buffer);
    u64 got = 0;
    while (got < size) {
        ssize_t n = read(fd, out + got, size - got);
        if (n <= 0) break;
        got += static_cast<u64>(n);
    }
    close(fd);
    return got;
}

u64 os_program_stamp() {
    struct stat s = {};
    if (stat("/proc/self/exe", &s) != 0) return 0;
    u64 time = static_cast<u64>(s.st_mtim.tv_sec) * 1000000000ull + static_cast<u64>(s.st_mtim.tv_nsec);
    return (static_cast<u64>(s.st_size) * 0x9E3779B97F4A7C15ull) ^ time;
}

void os_abort() { std::abort(); }

void os_end(int exit_code) { _exit(exit_code); }

#endif

void os_wait_for_memory(u32 ms) { atomic_store(&g_memory_wait_ms, ms); }

bool os_commit_waiting(void* p, u64 size) {
    constexpr u32 kBetween = 50;
    while (!os_commit(p, size)) {
        if (!memory_was_short()) return false;
        const u32 left = atomic_load(&g_memory_wait_ms);
        if (left == 0) return false;
        atomic_store(&g_memory_wait_ms, left > kBetween ? left - kBetween : 0);
        sleep_ms(kBetween);
    }
    return true;
}

}  // namespace uc
