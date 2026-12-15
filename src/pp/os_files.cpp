#include "pp/os_files.h"

#if defined(_WIN32)
#  include <windows.h>
#else
#  include <dirent.h>
#  include <fcntl.h>
#  include <sys/stat.h>
#  include <time.h>
#  include <unistd.h>
#endif

namespace uc {

#if defined(_WIN32)

namespace {

constexpr u32 kMaxPath = 4096;

// UTF-8 to a zero-terminated UTF-16 path with backslashes. Long absolute paths get the
// "\\?\" prefix, which lifts the 260 character limit. `suffix` is appended as is. Returns false if the
// result does not fit.
bool wide_path(Str path, const wchar_t* suffix, wchar_t* out) {
    u32 at = 0;
    bool drive_absolute = path.len >= 3 && path.data[1] == ':' && (path.data[2] == '/' || path.data[2] == '\\');
    if (drive_absolute && path.len >= 240) {
        std::memcpy(out, L"\\\\?\\", 4 * sizeof(wchar_t));
        at = 4;
    }
    if (path.len > kMaxPath / 2) return false;
    int n = path.len == 0 ? 0
                          : MultiByteToWideChar(CP_UTF8, 0, path.data, static_cast<int>(path.len), out + at,
                                                static_cast<int>(kMaxPath - at - 8));
    if (path.len != 0 && n <= 0) return false;
    for (int i = 0; i < n; ++i) {
        if (out[at + i] == L'/') out[at + i] = L'\\';
    }
    at += static_cast<u32>(n);
    for (; *suffix; ++suffix) out[at++] = *suffix;
    out[at] = 0;
    return true;
}

}  // namespace

bool os_file_read(Arena* arena, Str path, Str* out) {
    wchar_t wide[kMaxPath];
    if (!wide_path(path, L"", wide)) return false;
    HANDLE file = CreateFileW(wide, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr,
                              OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL | FILE_FLAG_SEQUENTIAL_SCAN, nullptr);
    if (file == INVALID_HANDLE_VALUE) return false;
    LARGE_INTEGER size = {};
    if (!GetFileSizeEx(file, &size) || size.QuadPart >= 0xFFFFFFFFll) {
        CloseHandle(file);
        return false;
    }
    u64 mark = arena_pos(arena);
    u64 want = static_cast<u64>(size.QuadPart);
    char* data = push_array<char>(arena, want + 1);
    u64 got = 0;
    while (got < want) {
        DWORD n = 0;
        if (!ReadFile(file, data + got, static_cast<DWORD>(min_of<u64>(want - got, 1u << 30)), &n, nullptr) || n == 0) break;
        got += n;
    }
    CloseHandle(file);
    if (got != want) {
        arena_reset_to(arena, mark);
        return false;
    }
    data[want] = 0;
    *out = {data, want};
    return true;
}

u64 os_file_clock() {
    FILETIME t = {};
    GetSystemTimeAsFileTime(&t);
    return (u64{t.dwHighDateTime} << 32) | t.dwLowDateTime;
}

u64 os_path_changed(Str path) {
    wchar_t wide[kMaxPath];
    if (!wide_path(path, L"", wide)) return 0;
    WIN32_FILE_ATTRIBUTE_DATA data = {};
    if (!GetFileAttributesExW(wide, GetFileExInfoStandard, &data)) return 0;
    return (u64{data.ftLastWriteTime.dwHighDateTime} << 32) | data.ftLastWriteTime.dwLowDateTime;
}

bool os_dir_list(Str path, OsDirVisitor visit, void* user) {
    wchar_t wide[kMaxPath];
    bool ends_in_separator = path.len != 0 && (path.data[path.len - 1] == '/' || path.data[path.len - 1] == '\\');
    if (!wide_path(path, ends_in_separator ? L"*" : L"\\*", wide)) return false;
    WIN32_FIND_DATAW entry;  // plain-data-ok: FindFirstFileExW fills it
    HANDLE find = FindFirstFileExW(wide, FindExInfoBasic, &entry, FindExSearchNameMatch, nullptr, FIND_FIRST_EX_LARGE_FETCH);
    if (find == INVALID_HANDLE_VALUE) return false;
    do {
        const wchar_t* name = entry.cFileName;
        if (name[0] == L'.' && (name[1] == 0 || (name[1] == L'.' && name[2] == 0))) continue;
        char utf8[1024];
        int n = WideCharToMultiByte(CP_UTF8, 0, name, -1, utf8, sizeof(utf8), nullptr, nullptr);
        if (n <= 1) continue;  // a name that does not convert cannot be named by an #include either
        visit(user, Str{utf8, static_cast<u64>(n - 1)}, (entry.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0);
    } while (FindNextFileW(find, &entry));
    FindClose(find);
    return true;
}

#else  // POSIX

namespace {

constexpr u32 kMaxPath = 4096;

bool c_path(Str path, char* out) {
    if (path.len >= kMaxPath) return false;
    if (path.len != 0) std::memcpy(out, path.data, path.len);
    out[path.len] = 0;
    return true;
}

}  // namespace

bool os_file_read(Arena* arena, Str path, Str* out) {
    char buffer[kMaxPath];
    if (!c_path(path, buffer)) return false;
    int fd = open(buffer, O_RDONLY | O_CLOEXEC);
    if (fd < 0) return false;
    struct stat info;  // plain-data-ok: fstat fills it
    if (fstat(fd, &info) != 0 || !S_ISREG(info.st_mode) || static_cast<u64>(info.st_size) >= 0xFFFFFFFFull) {
        close(fd);
        return false;
    }
    u64 mark = arena_pos(arena);
    u64 want = static_cast<u64>(info.st_size);
    char* data = push_array<char>(arena, want + 1);
    u64 got = 0;
    while (got < want) {
        ssize_t n = read(fd, data + got, want - got);
        if (n <= 0) break;
        got += static_cast<u64>(n);
    }
    close(fd);
    if (got != want) {
        arena_reset_to(arena, mark);
        return false;
    }
    data[want] = 0;
    *out = {data, want};
    return true;
}

u64 os_file_clock() {
    struct timespec t = {};
    clock_gettime(CLOCK_REALTIME, &t);
    return static_cast<u64>(t.tv_sec) * 1000000000ull + static_cast<u64>(t.tv_nsec);
}

u64 os_path_changed(Str path) {
    char buffer[kMaxPath];
    if (!c_path(path, buffer)) return 0;
    struct stat info = {};
    if (stat(buffer, &info) != 0) return 0;
    return static_cast<u64>(info.st_mtim.tv_sec) * 1000000000ull + static_cast<u64>(info.st_mtim.tv_nsec);
}

bool os_dir_list(Str path, OsDirVisitor visit, void* user) {
    char buffer[kMaxPath];
    if (!c_path(path, buffer)) return false;
    DIR* dir = opendir(buffer);  // heap-ok: libc allocates the stream; closed below
    if (dir == nullptr) return false;
    int dir_fd = dirfd(dir);
    while (struct dirent* entry = readdir(dir)) {
        const char* name = entry->d_name;
        if (name[0] == '.' && (name[1] == 0 || (name[1] == '.' && name[2] == 0))) continue;
        bool is_directory = entry->d_type == DT_DIR;
        if (entry->d_type == DT_UNKNOWN || entry->d_type == DT_LNK) {
            struct stat info;  // plain-data-ok: fstatat fills it
            is_directory = fstatat(dir_fd, name, &info, 0) == 0 && S_ISDIR(info.st_mode);
        }
        visit(user, str_from_cstr(name), is_directory);
    }
    closedir(dir);
    return true;
}

#endif

}  // namespace uc
