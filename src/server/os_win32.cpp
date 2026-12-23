// Windows platform layer: named pipes, CreateProcessW and handle duplication.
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

namespace uc::ucc {

static const DWORD kPipeBufferBytes = 64 * 1024;
static const DWORD kIoTimeoutMs = 30 * 1000;  // a local client that stalls this long is abandoned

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
    wchar_t wide_name[64];
    u32 i = 0;
    for (; name[i] && i < 63; ++i) wide_name[i] = static_cast<wchar_t>(name[i]);
    wide_name[i] = 0;
    DWORD needed = GetEnvironmentVariableW(wide_name, nullptr, 0);  // includes the terminator
    if (needed == 0) return {};
    wchar_t* out = push_array<wchar_t>(arena, needed);
    DWORD n = GetEnvironmentVariableW(wide_name, out, needed);
    if (n == 0 || n >= needed) return {};
    return {out, static_cast<u32>(n)};
}

OsStr os_default_endpoint(Arena* arena) {
    // \\.\pipe\ucc-v<protocol>-<user>. The pipe's default security already limits it to this user;
    // the name only keeps two users on one machine from colliding.
    wchar_t user[64];
    DWORD n = GetEnvironmentVariableW(L"USERNAME", user, 64);
    if (n == 0 || n >= 64) {
        memcpy(user, L"user", 5 * sizeof(wchar_t));
        n = 4;
    }
    for (DWORD i = 0; i < n; ++i) {
        wchar_t c = user[i];
        bool keep = (c >= L'a' && c <= L'z') || (c >= L'A' && c <= L'Z') || (c >= L'0' && c <= L'9') || c == L'-';
        if (!keep) user[i] = L'_';
    }
    static const wchar_t kPrefix[] = L"\\\\.\\pipe\\ucc-v";
    const u32 prefix_len = static_cast<u32>(sizeof(kPrefix) / sizeof(wchar_t)) - 1;
    wchar_t* out = push_array<wchar_t>(arena, prefix_len + 8 + n + 2);
    u32 len = 0;
    for (u32 i = 0; i < prefix_len; ++i) out[len++] = kPrefix[i];
    wchar_t digits[8];
    u32 digit_count = 0;
    for (u32 v = kProtocolVersion; v || digit_count == 0; v /= 10)
        digits[digit_count++] = static_cast<wchar_t>(L'0' + v % 10);
    while (digit_count) out[len++] = digits[--digit_count];
    out[len++] = L'-';
    for (DWORD i = 0; i < n; ++i) out[len++] = user[i];
    out[len] = 0;
    return {out, len};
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

// ---------------------------------------------------------------- shim side

Connect os_connect(OsStr endpoint, u32 busy_timeout_ms, ClientConn* out) {
    u64 deadline = os_now_ns() + static_cast<u64>(busy_timeout_ms) * 1000000ull;
    for (;;) {
        HANDLE pipe = CreateFileW(endpoint.ptr, GENERIC_READ | GENERIC_WRITE, 0, nullptr, OPEN_EXISTING,
                                  SECURITY_SQOS_PRESENT | SECURITY_IDENTIFICATION, nullptr);
        if (pipe != INVALID_HANDLE_VALUE) {
            out->pipe = pipe;
            return Connect::Ok;
        }
        DWORD error = GetLastError();
        if (error == ERROR_FILE_NOT_FOUND) return Connect::NoServer;
        if (error != ERROR_PIPE_BUSY) return Connect::Failed;
        u64 now = os_now_ns();
        if (now >= deadline) return Connect::Failed;
        u64 remaining_ms = (deadline - now) / 1000000ull + 1;
        // Returns when an instance frees up, on timeout, or when the last instance goes away; the
        // loop's CreateFileW tells those apart.
        WaitNamedPipeW(endpoint.ptr, remaining_ms > 1000 ? 1000 : static_cast<DWORD>(remaining_ms));
    }
}

bool os_client_write(ClientConn* conn, Bytes bytes, bool) {
    while (bytes.size) {
        DWORD n = 0;
        DWORD chunk = bytes.size > 0x100000 ? 0x100000 : static_cast<DWORD>(bytes.size);
        if (!WriteFile(conn->pipe, bytes.data, chunk, &n, nullptr) || n == 0) return false;
        bytes.data += n;
        bytes.size -= n;
    }
    return true;
}

bool os_client_read(ClientConn* conn, void* buffer, u64 size) {
    u8* at = static_cast<u8*>(buffer);
    while (size) {
        DWORD n = 0;
        DWORD chunk = size > 0x100000 ? 0x100000 : static_cast<DWORD>(size);
        if (!ReadFile(conn->pipe, at, chunk, &n, nullptr) || n == 0) return false;
        at += n;
        size -= n;
    }
    return true;
}

void os_client_close(ClientConn* conn) {
    if (conn->pipe) CloseHandle(conn->pipe);
    conn->pipe = nullptr;
}

static DWORD WINAPI pump_thread(LPVOID p) {
    StdioRelay::Pump* pump = static_cast<StdioRelay::Pump*>(p);
    char buffer[4096];
    for (;;) {
        DWORD got = 0;
        if (!ReadFile(pump->read, buffer, sizeof(buffer), &got, nullptr) || got == 0) break;
        DWORD done = 0;
        while (done < got) {
            DWORD n = 0;
            if (!WriteFile(pump->dest, buffer + done, got - done, &n, nullptr) || n == 0) return 0;
            done += n;
        }
    }
    return 0;
}

// Returns the handle value the server should duplicate for one of our standard streams.
static u64 capture_std_handle(DWORD which, StdioRelay* relay) {
    HANDLE handle = GetStdHandle(which);
    if (handle == nullptr || handle == INVALID_HANDLE_VALUE) return 0;
    DWORD mode = 0;
    if (!GetConsoleMode(handle, &mode)) return reinterpret_cast<u64>(handle);  // pipe, file or NUL

    // A console: give the server a pipe and copy from it to the console here.
    StdioRelay::Pump* pump = &relay->pumps[relay->count];
    HANDLE read = nullptr, write = nullptr;
    if (!CreatePipe(&read, &write, nullptr, 0)) return 0;
    pump->read = read;
    pump->write = write;
    pump->dest = handle;
    pump->thread = CreateThread(nullptr, 64 * 1024, pump_thread, pump, 0, nullptr);
    if (!pump->thread) {
        CloseHandle(read);
        CloseHandle(write);
        *pump = {};
        return 0;
    }
    ++relay->count;
    return reinterpret_cast<u64>(write);
}

void os_stdio_relay_finish(StdioRelay* relay) {
    // Closing our write ends leaves the compiler's copies (already closed, since it has exited) as
    // the only writers, so each pump drains what is left and stops.
    for (u32 i = 0; i < relay->count; ++i) CloseHandle(relay->pumps[i].write);
    for (u32 i = 0; i < relay->count; ++i) {
        WaitForSingleObject(relay->pumps[i].thread, INFINITE);
        CloseHandle(relay->pumps[i].thread);
        CloseHandle(relay->pumps[i].read);
    }
    relay->count = 0;
}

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

void os_client_capture(Arena* arena, int, char**, ClientInfo* out, StdioRelay* relay) {
    DWORD cwd_capacity = GetCurrentDirectoryW(0, nullptr);  // includes the terminator
    wchar_t* cwd = push_array<wchar_t>(arena, static_cast<u64>(cwd_capacity) + 1);
    DWORD cwd_len = GetCurrentDirectoryW(cwd_capacity, cwd);
    if (cwd_len >= cwd_capacity) cwd_len = 0;
    cwd[cwd_len] = 0;
    out->cwd = {cwd, static_cast<u32>(cwd_len)};

    const wchar_t* tail = command_line_tail();
    u32 tail_len = wide_length(tail);
    wchar_t* args = push_array<wchar_t>(arena, static_cast<u64>(tail_len) + 1);
    memcpy(args, tail, (static_cast<u64>(tail_len) + 1) * sizeof(wchar_t));
    out->args = {reinterpret_cast<const u8*>(args), (static_cast<u64>(tail_len) + 1) * sizeof(wchar_t)};

    // The environment block is a run of NUL-terminated strings ending with an empty one.
    wchar_t* block = GetEnvironmentStringsW();
    if (block) {
        u64 chars = 0;
        while (block[chars] || block[chars + 1]) ++chars;
        chars += 2;
        wchar_t* env = push_array<wchar_t>(arena, chars);
        memcpy(env, block, chars * sizeof(wchar_t));
        FreeEnvironmentStringsW(block);
        out->env = {reinterpret_cast<const u8*>(env), chars * sizeof(wchar_t)};
    }

    out->stdout_handle = capture_std_handle(STD_OUTPUT_HANDLE, relay);
    out->stderr_handle = capture_std_handle(STD_ERROR_HANDLE, relay);
    out->priority_class = GetPriorityClass(GetCurrentProcess());
}

bool os_start_server(Arena* arena, OsStr server_exe, OsStr endpoint) {
    static const wchar_t kFlag[] = L" --endpoint ";
    const u32 flag_len = static_cast<u32>(sizeof(kFlag) / sizeof(wchar_t)) - 1;
    wchar_t* tail = push_array<wchar_t>(arena, static_cast<u64>(flag_len) + endpoint.len + 3);
    wchar_t* at = tail;
    memcpy(at, kFlag, flag_len * sizeof(wchar_t));
    at += flag_len;
    *at++ = L'"';
    memcpy(at, endpoint.ptr, endpoint.len * sizeof(wchar_t));
    at += endpoint.len;
    *at++ = L'"';
    *at = 0;
    wchar_t* command = make_command_line(arena, server_exe.ptr, server_exe.len, tail, static_cast<u32>(at - tail));

    // Run from the server's own folder so it does not hold the build's working directory open.
    wchar_t* dir = push_array<wchar_t>(arena, static_cast<u64>(server_exe.len) + 1);
    memcpy(dir, server_exe.ptr, (static_cast<u64>(server_exe.len) + 1) * sizeof(wchar_t));
    u32 dir_len = server_exe.len;
    while (dir_len > 0 && dir[dir_len - 1] != L'\\' && dir[dir_len - 1] != L'/') --dir_len;
    if (dir_len > 0) dir[dir_len - 1] = 0;

    STARTUPINFOW startup = {};
    startup.cb = sizeof(startup);
    PROCESS_INFORMATION process = {};
    // No handle inheritance, no console, and outside UBT's job object so the server outlives the build.
    DWORD flags = DETACHED_PROCESS | CREATE_NEW_PROCESS_GROUP | NORMAL_PRIORITY_CLASS;
    const wchar_t* cwd = dir_len > 0 ? dir : nullptr;
    BOOL ok = CreateProcessW(server_exe.ptr, command, nullptr, nullptr, FALSE, flags | CREATE_BREAKAWAY_FROM_JOB,
                             nullptr, cwd, &startup, &process);
    if (!ok && GetLastError() == ERROR_ACCESS_DENIED)  // the job forbids breakaway; stay inside it
        ok = CreateProcessW(server_exe.ptr, command, nullptr, nullptr, FALSE, flags, nullptr, cwd, &startup, &process);
    if (!ok) return false;
    CloseHandle(process.hThread);
    CloseHandle(process.hProcess);
    return true;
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

// ---------------------------------------------------------------- server side

static HANDLE create_pipe_instance(const wchar_t* name, bool first) {
    DWORD open_mode = PIPE_ACCESS_DUPLEX | FILE_FLAG_OVERLAPPED | (first ? FILE_FLAG_FIRST_PIPE_INSTANCE : 0);
    DWORD pipe_mode = PIPE_TYPE_BYTE | PIPE_READMODE_BYTE | PIPE_WAIT | PIPE_REJECT_REMOTE_CLIENTS;
    return CreateNamedPipeW(name, open_mode, pipe_mode, PIPE_UNLIMITED_INSTANCES, kPipeBufferBytes, kPipeBufferBytes,
                            0, nullptr);
}

Claim os_endpoint_open(Endpoint* endpoint, OsStr name) {
    endpoint->name = name;
    // FILE_FLAG_FIRST_PIPE_INSTANCE fails if any instance of the name exists, so exactly one
    // server can own it.
    HANDLE pipe = create_pipe_instance(name.ptr, true);
    if (pipe == INVALID_HANDLE_VALUE) {
        DWORD error = GetLastError();
        return (error == ERROR_ACCESS_DENIED || error == ERROR_PIPE_BUSY) ? Claim::AlreadyRunning : Claim::Failed;
    }
    endpoint->first_pipe = pipe;
    endpoint->shutdown_event = CreateEventW(nullptr, TRUE, FALSE, nullptr);
    if (!endpoint->shutdown_event) return Claim::Failed;

    // Compilers go in a job that dies with the server, so none is left running if it is killed.
    endpoint->job = CreateJobObjectW(nullptr, nullptr);
    if (endpoint->job) {
        JOBOBJECT_EXTENDED_LIMIT_INFORMATION limits = {};
        limits.BasicLimitInformation.LimitFlags = JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE;
        SetInformationJobObject(endpoint->job, JobObjectExtendedLimitInformation, &limits, sizeof(limits));
    }
    return Claim::Ok;
}

void os_endpoint_shutdown(Endpoint* endpoint) { SetEvent(endpoint->shutdown_event); }

void os_endpoint_close(Endpoint* endpoint) {
    if (endpoint->job) CloseHandle(endpoint->job);
    if (endpoint->shutdown_event) CloseHandle(endpoint->shutdown_event);
    endpoint->job = nullptr;
    endpoint->shutdown_event = nullptr;
}

bool os_worker_init(WorkerIo* io, Endpoint* endpoint, u32 index) {
    io->endpoint = endpoint;
    HANDLE pipe = index == 0 ? endpoint->first_pipe : create_pipe_instance(endpoint->name.ptr, false);
    if (pipe == nullptr || pipe == INVALID_HANDLE_VALUE) return false;
    io->pipe = pipe;
    io->io_event = CreateEventW(nullptr, TRUE, FALSE, nullptr);
    io->monitor_event = CreateEventW(nullptr, TRUE, FALSE, nullptr);
    SECURITY_ATTRIBUTES inheritable = {};
    inheritable.nLength = sizeof(inheritable);
    inheritable.bInheritHandle = TRUE;
    HANDLE nul = CreateFileW(L"NUL", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, &inheritable,
                             OPEN_EXISTING, 0, nullptr);
    io->nul = nul == INVALID_HANDLE_VALUE ? nullptr : nul;
    return io->io_event && io->monitor_event && io->nul;
}

Accept os_accept(WorkerIo* io) {
    Endpoint* endpoint = io->endpoint;
    if (WaitForSingleObject(endpoint->shutdown_event, 0) == WAIT_OBJECT_0) return Accept::Shutdown;

    OVERLAPPED overlapped = {};
    overlapped.hEvent = io->io_event;
    ResetEvent(io->io_event);
    if (ConnectNamedPipe(io->pipe, &overlapped)) return Accept::Client;
    DWORD error = GetLastError();
    if (error == ERROR_PIPE_CONNECTED) return Accept::Client;  // the client beat us to it
    if (error != ERROR_IO_PENDING) return Accept::Failed;      // e.g. the client already left

    HANDLE handles[2] = {io->io_event, endpoint->shutdown_event};
    DWORD which = WaitForMultipleObjects(2, handles, FALSE, INFINITE);
    DWORD ignored = 0;
    if (which == WAIT_OBJECT_0)
        return GetOverlappedResult(io->pipe, &overlapped, &ignored, FALSE) ? Accept::Client : Accept::Failed;
    CancelIoEx(io->pipe, &overlapped);
    GetOverlappedResult(io->pipe, &overlapped, &ignored, TRUE);  // wait for the cancel to land
    return Accept::Shutdown;
}

static bool pipe_transfer(WorkerIo* io, bool writing, u8* at, u64 size) {
    while (size) {
        OVERLAPPED overlapped = {};
        overlapped.hEvent = io->io_event;
        ResetEvent(io->io_event);
        DWORD chunk = size > 0x100000 ? 0x100000 : static_cast<DWORD>(size);
        BOOL ok = writing ? WriteFile(io->pipe, at, chunk, nullptr, &overlapped)
                          : ReadFile(io->pipe, at, chunk, nullptr, &overlapped);
        DWORD done = 0;
        if (!ok) {
            if (GetLastError() != ERROR_IO_PENDING) return false;
            if (WaitForSingleObject(io->io_event, kIoTimeoutMs) != WAIT_OBJECT_0) {
                CancelIoEx(io->pipe, &overlapped);
                GetOverlappedResult(io->pipe, &overlapped, &done, TRUE);
                return false;
            }
        }
        if (!GetOverlappedResult(io->pipe, &overlapped, &done, FALSE) || done == 0) return false;
        at += done;
        size -= done;
    }
    return true;
}

bool os_read(WorkerIo* io, void* buffer, u64 size) { return pipe_transfer(io, false, static_cast<u8*>(buffer), size); }

bool os_write(WorkerIo* io, Bytes bytes) { return pipe_transfer(io, true, const_cast<u8*>(bytes.data), bytes.size); }

void os_disconnect(WorkerIo* io) {
    FlushFileBuffers(io->pipe);  // returns once the client has read the response, or has gone
    DisconnectNamedPipe(io->pipe);
}

static DWORD checked_priority_class(u32 value) {
    switch (value) {
        case IDLE_PRIORITY_CLASS:
        case BELOW_NORMAL_PRIORITY_CLASS:
        case NORMAL_PRIORITY_CLASS:
        case ABOVE_NORMAL_PRIORITY_CLASS:
        case HIGH_PRIORITY_CLASS:
            return value;
        default:
            return 0;
    }
}

// Duplicates one of the client's handles into this process as an inheritable handle.
static bool adopt_client_handle(HANDLE client, u64 value, HANDLE* out) {
    return DuplicateHandle(client, reinterpret_cast<HANDLE>(static_cast<uintptr_t>(value)), GetCurrentProcess(), out,
                           0, TRUE, DUPLICATE_SAME_ACCESS) != 0;
}

ChildResult os_run_child(WorkerIo* io, Arena* arena, const Request& request) {
    ChildResult result = {};
    result.exit_code = -1;
    const RequestHeader& header = request.header;

    // The environment block must end with an empty string, or CreateProcessW reads past it.
    if (request.env.size) {
        const wchar_t* env = reinterpret_cast<const wchar_t*>(request.env.data);
        u64 chars = request.env.size / sizeof(wchar_t);
        if (chars < 2 || env[chars - 1] != 0 || env[chars - 2] != 0) {
            result.os_error = ERROR_INVALID_PARAMETER;
            return result;
        }
    }

    // The child writes straight into the client's stdout and stderr: nothing is copied through
    // the server, and the bytes and their order are exactly what a direct run would produce.
    HANDLE out = io->nul;
    HANDLE err = io->nul;
    if (header.stdout_handle || header.stderr_handle) {
        ULONG client_pid = 0;
        HANDLE client = nullptr;
        if (GetNamedPipeClientProcessId(io->pipe, &client_pid))
            client = OpenProcess(PROCESS_DUP_HANDLE, FALSE, client_pid);
        bool ok = client != nullptr;
        if (ok && header.stdout_handle) ok = adopt_client_handle(client, header.stdout_handle, &out);
        if (ok && header.stderr_handle) {
            if (header.stderr_handle == header.stdout_handle) err = out;
            else ok = adopt_client_handle(client, header.stderr_handle, &err);
        }
        DWORD error = ok ? 0 : GetLastError();
        if (client) CloseHandle(client);
        if (!ok) {
            if (out != io->nul) CloseHandle(out);
            result.os_error = error;
            return result;
        }
    }

    // Inherit exactly these handles. Other workers are creating processes at the same time, and a
    // plain inheritable handle would leak into their children and keep pipes open.
    HANDLE inherit[3];
    DWORD inherit_count = 0;
    inherit[inherit_count++] = io->nul;
    if (out != io->nul) inherit[inherit_count++] = out;
    if (err != io->nul && err != out) inherit[inherit_count++] = err;

    SIZE_T attribute_bytes = 0;
    InitializeProcThreadAttributeList(nullptr, 1, 0, &attribute_bytes);
    LPPROC_THREAD_ATTRIBUTE_LIST attributes =
        static_cast<LPPROC_THREAD_ATTRIBUTE_LIST>(arena_push(arena, attribute_bytes, 16));
    bool have_attributes = InitializeProcThreadAttributeList(attributes, 1, 0, &attribute_bytes) != 0;
    bool attributes_ok = have_attributes &&
                         UpdateProcThreadAttribute(attributes, 0, PROC_THREAD_ATTRIBUTE_HANDLE_LIST, inherit,
                                                   inherit_count * sizeof(HANDLE), nullptr, nullptr) != 0;

    PROCESS_INFORMATION process = {};
    BOOL created = FALSE;
    DWORD create_error = 0;
    u64 started = 0;  // child time includes process creation, which a direct run pays as well
    if (attributes_ok) {
        STARTUPINFOEXW startup = {};
        startup.StartupInfo.cb = sizeof(startup);
        startup.StartupInfo.dwFlags = STARTF_USESTDHANDLES;
        startup.StartupInfo.hStdInput = io->nul;
        startup.StartupInfo.hStdOutput = out;
        startup.StartupInfo.hStdError = err;
        startup.lpAttributeList = attributes;

        const wchar_t* compiler = reinterpret_cast<const wchar_t*>(request.compiler.data);
        u32 compiler_len = static_cast<u32>(request.compiler.size / sizeof(wchar_t)) - 1;
        const wchar_t* tail = reinterpret_cast<const wchar_t*>(request.args.data);
        u32 tail_len = request.args.size ? static_cast<u32>(request.args.size / sizeof(wchar_t)) - 1 : 0;
        wchar_t* command = make_command_line(arena, compiler, compiler_len, tail, tail_len);

        // Suspended so it is in the job before it runs. No window: the server has no console, and
        // a console program started without this flag would open one.
        DWORD flags = CREATE_SUSPENDED | CREATE_UNICODE_ENVIRONMENT | EXTENDED_STARTUPINFO_PRESENT | CREATE_NO_WINDOW |
                      checked_priority_class(header.priority_class);
        void* env = request.env.size ? const_cast<u8*>(request.env.data) : nullptr;
        started = os_now_ns();
        created = CreateProcessW(compiler, command, nullptr, nullptr, TRUE, flags, env,
                                 reinterpret_cast<const wchar_t*>(request.cwd.data), &startup.StartupInfo, &process);
        create_error = created ? 0 : GetLastError();
    } else {
        create_error = GetLastError();
    }
    if (have_attributes) DeleteProcThreadAttributeList(attributes);

    // The child has its own copies now. Ours must go, or the client's pipes never see end of file.
    if (err != io->nul && err != out) CloseHandle(err);
    if (out != io->nul) CloseHandle(out);

    if (!created) {
        result.os_error = create_error;
        return result;
    }
    if (io->endpoint->job) AssignProcessToJobObject(io->endpoint->job, process.hProcess);
    ResumeThread(process.hThread);
    CloseHandle(process.hThread);
    result.spawned = true;

    // The client sends nothing after its request, so a read on the pipe completes only when the
    // client goes away (UBT cancelled the build). Then the compiler is killed too.
    OVERLAPPED monitor = {};
    monitor.hEvent = io->monitor_event;
    ResetEvent(io->monitor_event);
    u8 unexpected = 0;
    bool watching = false;
    bool client_gone = false;
    if (ReadFile(io->pipe, &unexpected, 1, nullptr, &monitor)) client_gone = true;
    else if (GetLastError() == ERROR_IO_PENDING) watching = true;
    else client_gone = true;

    if (!client_gone) {
        HANDLE handles[2] = {process.hProcess, io->monitor_event};
        DWORD which = WaitForMultipleObjects(2, handles, FALSE, INFINITE);
        if (which == WAIT_OBJECT_0 + 1) {
            client_gone = true;
            watching = false;  // the read completed
        }
    }
    if (client_gone) {
        result.cancelled = true;
        TerminateProcess(process.hProcess, 1);
        WaitForSingleObject(process.hProcess, INFINITE);
    }
    if (watching) {
        DWORD ignored = 0;
        CancelIoEx(io->pipe, &monitor);
        GetOverlappedResult(io->pipe, &monitor, &ignored, TRUE);  // the OVERLAPPED is on this stack frame
    }

    DWORD exit_code = 0;
    GetExitCodeProcess(process.hProcess, &exit_code);
    result.child_ns = os_now_ns() - started;
    FILETIME created_at = {}, exited_at = {}, kernel = {}, user = {};
    if (GetProcessTimes(process.hProcess, &created_at, &exited_at, &kernel, &user)) {
        u64 ticks = ((static_cast<u64>(kernel.dwHighDateTime) << 32) | kernel.dwLowDateTime) +
                    ((static_cast<u64>(user.dwHighDateTime) << 32) | user.dwLowDateTime);
        result.child_cpu_ns = ticks * 100;  // FILETIME counts 100 ns
    }
    result.exit_code = static_cast<i32>(exit_code);
    CloseHandle(process.hProcess);
    return result;
}

}  // namespace uc::ucc

#endif  // _WIN32
