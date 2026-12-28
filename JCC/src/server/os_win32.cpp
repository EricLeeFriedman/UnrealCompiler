// Windows platform layer.
#ifdef _WIN32

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>

#include "base/atomic.h"
#include "server/cc_args.h"
#include "server/os.h"

#include <cstring>

namespace uc::jcc {

// ---------------------------------------------------------------- common

u64 os_now_ns() {
    static LARGE_INTEGER frequency;
    if (frequency.QuadPart == 0) QueryPerformanceFrequency(&frequency);
    LARGE_INTEGER counter;
    QueryPerformanceCounter(&counter);
    u64 f = static_cast<u64>(frequency.QuadPart);
    u64 c = static_cast<u64>(counter.QuadPart);
    return (c / f) * 1000000000ull + (c % f) * 1000000000ull / f;
}

u32 os_cpu_count() {
    DWORD n = GetActiveProcessorCount(ALL_PROCESSOR_GROUPS);
    return n ? static_cast<u32>(n) : 1;
}

u32 os_pid() { return static_cast<u32>(GetCurrentProcessId()); }

void os_sleep_ms(u32 ms) { Sleep(ms); }

void os_exit(i32 code) { ExitProcess(static_cast<UINT>(code)); }

static u32 wide_length(const wchar_t* text) {
    u32 n = 0;
    while (text[n]) ++n;
    return n;
}

OsStr os_from_utf8(Arena* arena, Bytes utf8) {
    // UTF-16 never needs more code units than UTF-8 needs bytes.
    wchar_t* out = push_array<wchar_t>(arena, utf8.size + 1);
    int n = 0;
    if (utf8.size)
        n = MultiByteToWideChar(CP_UTF8, 0, reinterpret_cast<const char*>(utf8.data), static_cast<int>(utf8.size),
                                out, static_cast<int>(utf8.size));
    out[n] = 0;
    return {out, static_cast<u32>(n)};
}

OsStr os_from_cstr(Arena* arena, const char* text) {
    return os_from_utf8(arena, {reinterpret_cast<const u8*>(text), strlen(text)});
}

const char* os_to_utf8(Arena* arena, OsStr text) {
    int capacity = static_cast<int>(text.len) * 3 + 1;
    char* out = push_array<char>(arena, static_cast<u64>(capacity));
    int n = 0;
    if (text.len)
        n = WideCharToMultiByte(CP_UTF8, 0, text.ptr, static_cast<int>(text.len), out, capacity - 1, nullptr, nullptr);
    out[n] = 0;
    return out;
}

OsStr os_getenv(Arena* arena, const char* name) {
    char old[64];
    wchar_t wide_name[64];
    u32 i = 0;
    for (; name[i] && i < 63; ++i) wide_name[i] = static_cast<wchar_t>(name[i]);
    wide_name[i] = 0;
    DWORD needed = GetEnvironmentVariableW(wide_name, nullptr, 0);  // includes the terminator
    if (needed == 0) return os_old_env_name(name, old) ? os_getenv(arena, old) : OsStr{};
    wchar_t* out = push_array<wchar_t>(arena, needed);
    DWORD n = GetEnvironmentVariableW(wide_name, out, needed);
    if (n == 0 || n >= needed) return {};
    return {out, static_cast<u32>(n)};
}

OsStr os_exe_dir(Arena* arena) {
    const DWORD capacity = 32768;
    wchar_t* out = push_array<wchar_t>(arena, capacity);
    DWORD n = GetModuleFileNameW(nullptr, out, capacity);
    if (n == 0 || n >= capacity) return {};
    while (n > 0 && out[n - 1] != L'\\' && out[n - 1] != L'/') --n;
    if (n > 0) --n;
    out[n] = 0;
    return {out, static_cast<u32>(n)};
}

OsStr os_path_join(Arena* arena, OsStr dir, const char* leaf) {
    u32 leaf_len = static_cast<u32>(strlen(leaf));
    wchar_t* out = push_array<wchar_t>(arena, static_cast<u64>(dir.len) + 1 + leaf_len + 1);
    memcpy(out, dir.ptr, dir.len * sizeof(wchar_t));
    out[dir.len] = L'\\';
    for (u32 i = 0; i <= leaf_len; ++i) out[dir.len + 1 + i] = static_cast<wchar_t>(leaf[i]);
    return {out, dir.len + 1 + leaf_len};
}

bool os_read_file(Arena* arena, OsStr path, Bytes* out, u64 limit) {
    if (limit == 0) limit = 1 << 20;
    HANDLE file = CreateFileW(path.ptr, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr,
                              OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) return false;
    LARGE_INTEGER size;
    if (!GetFileSizeEx(file, &size) || size.QuadPart < 0 || static_cast<u64>(size.QuadPart) > limit) {
        CloseHandle(file);
        return false;
    }
    u64 want = static_cast<u64>(size.QuadPart);
    u8* data = push_array<u8>(arena, want + 1);
    u64 got = 0;
    while (got < want) {
        DWORD n = 0;
        DWORD chunk = want - got > (1u << 30) ? (1u << 30) : static_cast<DWORD>(want - got);
        if (!ReadFile(file, data + got, chunk, &n, nullptr) || n == 0) break;
        got += n;
    }
    CloseHandle(file);
    *out = {data, got};
    return got == want;
}

static void write_std(DWORD which, Bytes text) {
    HANDLE handle = GetStdHandle(which);
    if (handle == nullptr || handle == INVALID_HANDLE_VALUE) return;
    while (text.size) {
        DWORD n = 0;
        DWORD chunk = text.size > 0x10000 ? 0x10000 : static_cast<DWORD>(text.size);
        if (!WriteFile(handle, text.data, chunk, &n, nullptr) || n == 0) return;
        text.data += n;
        text.size -= n;
    }
}

void os_write_stdout(Bytes text) { write_std(STD_OUTPUT_HANDLE, text); }
void os_write_stderr(Bytes text) { write_std(STD_ERROR_HANDLE, text); }

bool os_read_stdin(void* buffer, u64 size) {
    HANDLE handle = GetStdHandle(STD_INPUT_HANDLE);
    u8* at = static_cast<u8*>(buffer);
    while (size) {
        DWORD n = 0;
        DWORD chunk = size > 0x10000 ? 0x10000 : static_cast<DWORD>(size);
        if (!ReadFile(handle, at, chunk, &n, nullptr) || n == 0) return false;
        at += n;
        size -= n;
    }
    return true;
}

u64 os_cpu_ns() {
    FILETIME created = {}, exited = {}, kernel = {}, user = {};
    if (!GetProcessTimes(GetCurrentProcess(), &created, &exited, &kernel, &user)) return 0;
    u64 ticks = ((static_cast<u64>(kernel.dwHighDateTime) << 32) | kernel.dwLowDateTime) + ((static_cast<u64>(user.dwHighDateTime) << 32) | user.dwLowDateTime);
    return ticks * 100;
}

struct ThreadStart {
    void (*entry)(void*);
    void* arg;
    u32 running;  // atomic: the new thread has reached its own code
};
static ThreadStart g_thread_starts[1024];
static u32 g_thread_start_count;

static DWORD WINAPI thread_thunk(LPVOID p) {
    ThreadStart* start = static_cast<ThreadStart*>(p);
    atomic_store(&start->running, 1u);
    atomic_notify_all(&start->running);
    start->entry(start->arg);
    return 0;
}

bool os_thread_start(OsThread* thread, void (*entry)(void*), void* arg) {
    if (g_thread_start_count == 1024) return false;
    ThreadStart* start = &g_thread_starts[g_thread_start_count++];  // only called from main at startup
    *start = {entry, arg};
    DWORD id = 0;
    HANDLE handle = CreateThread(nullptr, 256 * 1024, thread_thunk, start, 0, &id);
    if (!handle) return false;
    // A thread's start-up in the runtime (a sanitizer's bookkeeping, the C runtime's per-thread
    // data) may allocate. Waiting it out here lets a caller seal the heap as soon as this returns.
    while (atomic_load(&start->running) == 0) atomic_wait(&start->running, 0u);
    thread->handle = handle;
    thread->id = id;
    return true;
}

void os_thread_join(OsThread* thread) {
    if (!thread->handle) return;
    WaitForSingleObject(thread->handle, INFINITE);
    CloseHandle(thread->handle);
    thread->handle = nullptr;
}

// Builds `"<program>"<tail>` as a writable buffer, which is what CreateProcessW wants.
static wchar_t* make_command_line(Arena* arena, const wchar_t* program, u32 program_len, const wchar_t* tail,
                                  u32 tail_len) {
    wchar_t* out = push_array<wchar_t>(arena, static_cast<u64>(program_len) + tail_len + 3);
    wchar_t* at = out;
    *at++ = L'"';
    memcpy(at, program, program_len * sizeof(wchar_t));
    at += program_len;
    *at++ = L'"';
    if (tail_len) memcpy(at, tail, tail_len * sizeof(wchar_t));
    at += tail_len;
    *at = 0;
    return out;
}

// ---------------------------------------------------------------- the driver shim

// The command line after the program name, exactly as the parent wrote it.
static const wchar_t* command_line_tail() {
    const wchar_t* at = GetCommandLineW();
    if (*at == L'"') {
        ++at;
        while (*at && *at != L'"') ++at;
        if (*at) ++at;
    } else {
        while (*at && *at != L' ' && *at != L'\t') ++at;
    }
    return at;
}

i32 os_run_direct(Arena* arena, OsStr compiler, Bytes args, u32* os_error) {
    const wchar_t* tail = reinterpret_cast<const wchar_t*>(args.data);
    u32 tail_len = args.size ? static_cast<u32>(args.size / sizeof(wchar_t)) - 1 : 0;
    wchar_t* command = make_command_line(arena, compiler.ptr, compiler.len, tail, tail_len);

    STARTUPINFOW startup = {};
    startup.cb = sizeof(startup);
    PROCESS_INFORMATION process = {};
    if (!CreateProcessW(compiler.ptr, command, nullptr, nullptr, TRUE, 0, nullptr, nullptr, &startup, &process)) {
        *os_error = GetLastError();
        return -1;
    }
    CloseHandle(process.hThread);
    WaitForSingleObject(process.hProcess, INFINITE);
    DWORD code = 0;
    GetExitCodeProcess(process.hProcess, &code);
    CloseHandle(process.hProcess);
    return static_cast<i32>(code);
}

// ---------------------------------------------------------------- the frontend route

OsStr os_exe_path(Arena* arena) {
    const DWORD capacity = 32768;
    wchar_t* out = push_array<wchar_t>(arena, capacity);
    DWORD n = GetModuleFileNameW(nullptr, out, capacity);
    if (n == 0 || n >= capacity) return {};
    out[n] = 0;
    return {out, static_cast<u32>(n)};
}

OsStr os_cwd(Arena* arena) {
    DWORD capacity = GetCurrentDirectoryW(0, nullptr);  // includes the terminator
    wchar_t* cwd = push_array<wchar_t>(arena, static_cast<u64>(capacity) + 1);
    DWORD len = GetCurrentDirectoryW(capacity, cwd);
    if (len >= capacity) len = 0;
    cwd[len] = 0;
    return {cwd, static_cast<u32>(len)};
}

bool os_set_cwd(OsStr dir) { return SetCurrentDirectoryW(dir.ptr) != 0; }

Bytes os_args(Arena* arena, int, char**) {
    const wchar_t* tail = command_line_tail();
    u32 tail_len = wide_length(tail);
    wchar_t* args = push_array<wchar_t>(arena, static_cast<u64>(tail_len) + 1);
    memcpy(args, tail, (static_cast<u64>(tail_len) + 1) * sizeof(wchar_t));
    return {reinterpret_cast<const u8*>(args), (static_cast<u64>(tail_len) + 1) * sizeof(wchar_t)};
}

Bytes os_args_prepend(Arena* arena, Bytes args, const char* first) {
    u64 old_chars = args.size ? args.size / sizeof(wchar_t) - 1 : 0;  // less the terminator
    u64 first_len = strlen(first);
    wchar_t* out = push_array<wchar_t>(arena, first_len + old_chars + 3);
    u64 n = 0;
    out[n++] = L' ';
    for (u64 i = 0; i < first_len; ++i) out[n++] = static_cast<wchar_t>(first[i]);
    out[n++] = L' ';
    if (old_chars) memcpy(out + n, args.data, old_chars * sizeof(wchar_t));
    n += old_chars;
    out[n++] = 0;
    return {reinterpret_cast<const u8*>(out), n * sizeof(wchar_t)};
}

Bytes os_args_drop_first(Arena* arena, Bytes args) {
    const wchar_t* text = reinterpret_cast<const wchar_t*>(args.data);
    u64 chars = args.size ? args.size / sizeof(wchar_t) - 1 : 0;  // less the terminator
    u64 at = 0;
    while (at < chars && (text[at] == L' ' || text[at] == L'\t')) ++at;
    while (at < chars && text[at] != L' ' && text[at] != L'\t') ++at;
    wchar_t* out = push_array<wchar_t>(arena, chars - at + 1);
    if (chars > at) memcpy(out, text + at, (chars - at) * sizeof(wchar_t));
    out[chars - at] = 0;
    return {reinterpret_cast<const u8*>(out), (chars - at + 1) * sizeof(wchar_t)};
}

Bytes os_args_from_list(Arena* arena, Slice<Str> args) {
    Str line = cc_join(arena, args);
    OsStr wide = os_from_utf8(arena, {reinterpret_cast<const u8*>(line.data), line.len});
    wchar_t* out = push_array<wchar_t>(arena, static_cast<u64>(wide.len) + 2);
    out[0] = L' ';
    memcpy(out + 1, wide.ptr, (static_cast<u64>(wide.len) + 1) * sizeof(wchar_t));
    return {reinterpret_cast<const u8*>(out), (static_cast<u64>(wide.len) + 2) * sizeof(wchar_t)};
}

bool os_file_exists(OsStr path) { return GetFileAttributesW(path.ptr) != INVALID_FILE_ATTRIBUTES; }

static bool write_all(HANDLE file, Bytes bytes) {
    while (bytes.size) {
        DWORD n = 0;
        DWORD chunk = bytes.size > (1u << 30) ? (1u << 30) : static_cast<DWORD>(bytes.size);
        if (!WriteFile(file, bytes.data, chunk, &n, nullptr) || n == 0) return false;
        bytes.data += n;
        bytes.size -= n;
    }
    return true;
}

bool os_write_file(OsStr path, Bytes bytes) {
    HANDLE file = CreateFileW(path.ptr, GENERIC_WRITE, FILE_SHARE_READ, nullptr, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) return false;
    bool ok = write_all(file, bytes);
    return CloseHandle(file) && ok;
}

bool os_append_file(OsStr path, Bytes bytes) {
    HANDLE file = CreateFileW(path.ptr, FILE_APPEND_DATA, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr, OPEN_ALWAYS,
                              FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) return false;
    bool ok = write_all(file, bytes);
    return CloseHandle(file) && ok;
}

bool os_replace_file(OsStr from, OsStr to) { return MoveFileExW(from.ptr, to.ptr, MOVEFILE_REPLACE_EXISTING) != 0; }

void os_delete_file(OsStr path) { DeleteFileW(path.ptr); }

void os_make_dir(OsStr path) { CreateDirectoryW(path.ptr, nullptr); }

u64 os_lock_file(OsStr path) {
    HANDLE file = CreateFileW(path.ptr, GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr, OPEN_ALWAYS,
                              FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) return 0;
    OVERLAPPED at = {};
    if (!LockFileEx(file, LOCKFILE_EXCLUSIVE_LOCK, 0, 1, 0, &at)) {
        CloseHandle(file);
        return 0;
    }
    return reinterpret_cast<u64>(file);
}

void os_unlock_file(u64 lock) {
    if (lock != 0) CloseHandle(reinterpret_cast<HANDLE>(lock));
}

OsStr os_null_device(Arena* arena) { return os_from_cstr(arena, "NUL"); }

// UBA starts every process it runs, and every process those start, with UbaDetours.dll injected.
bool os_uba_detours_loaded() { return GetModuleHandleW(L"UbaDetours.dll") != nullptr; }

OsTime os_local_time() {
    SYSTEMTIME t = {};
    GetLocalTime(&t);
    return {t.wYear, t.wMonth, t.wDay, t.wHour, t.wMinute, t.wSecond};
}

static HANDLE open_output(OsStr path) {
    SECURITY_ATTRIBUTES inherit = {sizeof(inherit), nullptr, TRUE};
    return CreateFileW(path.ptr, GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, &inherit, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
}

static bool same_path(OsStr a, OsStr b) { return a.len == b.len && a.len && memcmp(a.ptr, b.ptr, a.len * sizeof(wchar_t)) == 0; }

RunResult os_run(Arena* arena, OsStr program, Bytes args, const RunOptions& options) {
    RunResult result = {};
    result.exit_code = -1;
    const wchar_t* tail = reinterpret_cast<const wchar_t*>(args.data);
    u32 tail_len = args.size ? static_cast<u32>(args.size / sizeof(wchar_t)) - 1 : 0;
    wchar_t* command = make_command_line(arena, program.ptr, program.len, tail, tail_len);

    STARTUPINFOW startup = {};
    startup.cb = sizeof(startup);
    HANDLE out = nullptr;
    HANDLE err = nullptr;
    if (options.stdout_path.len || options.stderr_path.len) {
        startup.dwFlags = STARTF_USESTDHANDLES;
        startup.hStdInput = GetStdHandle(STD_INPUT_HANDLE);
        if (options.stdout_path.len) out = open_output(options.stdout_path);
        if (options.stderr_path.len) err = same_path(options.stdout_path, options.stderr_path) ? out : open_output(options.stderr_path);
        if (out == INVALID_HANDLE_VALUE || err == INVALID_HANDLE_VALUE) {
            result.os_error = GetLastError();
            if (out && out != INVALID_HANDLE_VALUE) CloseHandle(out);
            if (err && err != out && err != INVALID_HANDLE_VALUE) CloseHandle(err);
            return result;
        }
        startup.hStdOutput = out ? out : GetStdHandle(STD_OUTPUT_HANDLE);
        startup.hStdError = err ? err : GetStdHandle(STD_ERROR_HANDLE);
    }
    // In a job of its own, so that a timeout stops what it started too. Without one (the job
    // cannot be made, or the process cannot join it) a timeout stops only the program.
    HANDLE job = options.timeout_ms ? CreateJobObjectW(nullptr, nullptr) : nullptr;
    if (job) {
        JOBOBJECT_EXTENDED_LIMIT_INFORMATION limits = {};
        limits.BasicLimitInformation.LimitFlags = JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE;
        SetInformationJobObject(job, JobObjectExtendedLimitInformation, &limits, sizeof(limits));
    }
    PROCESS_INFORMATION process = {};
    BOOL started = CreateProcessW(program.ptr, command, nullptr, nullptr, TRUE, job ? CREATE_SUSPENDED : 0, nullptr, nullptr, &startup, &process);
    if (out) CloseHandle(out);
    if (err && err != out) CloseHandle(err);
    if (!started) {
        result.os_error = GetLastError();
        if (job) CloseHandle(job);
        return result;
    }
    result.spawned = true;
    if (job) {
        AssignProcessToJobObject(job, process.hProcess);
        ResumeThread(process.hThread);
    }
    CloseHandle(process.hThread);
    bool out_of_time = false;
    if (job && options.timeout_ms && options.timeout_cpu) {
        // (Every second: the processor time of the job, the program and what it started,
        // those that ended included.)
        u64 wall_deadline = os_now_ns() + 4ull * options.timeout_ms * 1000000ull;
        while (WaitForSingleObject(process.hProcess, 1000) == WAIT_TIMEOUT) {
            JOBOBJECT_BASIC_ACCOUNTING_INFORMATION used = {};
            bool known = QueryInformationJobObject(job, JobObjectBasicAccountingInformation, &used, sizeof(used), nullptr) != 0;
            u64 cpu_ms = known ? static_cast<u64>(used.TotalUserTime.QuadPart + used.TotalKernelTime.QuadPart) / 10000 : 0;
            if (cpu_ms >= options.timeout_ms || os_now_ns() >= wall_deadline) {
                out_of_time = true;
                break;
            }
        }
    } else {
        out_of_time = WaitForSingleObject(process.hProcess, options.timeout_ms ? options.timeout_ms : INFINITE) == WAIT_TIMEOUT;
    }
    if (out_of_time) {
        result.timed_out = true;
        if (job) TerminateJobObject(job, 1);
        TerminateProcess(process.hProcess, 1);
        WaitForSingleObject(process.hProcess, INFINITE);
    } else {
        DWORD code = 0;
        GetExitCodeProcess(process.hProcess, &code);
        result.exit_code = static_cast<i32>(code);
    }
    CloseHandle(process.hProcess);
    if (job) CloseHandle(job);
    return result;
}

}  // namespace uc::jcc

#endif  // _WIN32
