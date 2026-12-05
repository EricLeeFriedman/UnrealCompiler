// Windows side of exec/sys.h.
#ifdef _WIN32

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>

#include "base/atomic.h"
#include "exec/cmdline.h"
#include "exec/sys.h"
#include "server/os.h"

namespace uc::exec {

using ucc::OsStr;

static OsStr wide(Arena* arena, Str text) {
    return ucc::os_from_utf8(arena, {reinterpret_cast<const u8*>(text.data), text.len});
}

static Str narrow(Arena* arena, const wchar_t* text, u32 len) {
    const char* utf8 = ucc::os_to_utf8(arena, OsStr{text, len});
    return str_from_cstr(utf8);
}

// ---------------------------------------------------------------- files and environment

bool file_read(Arena* arena, Str path, Str* out) {
    Temp temp = temp_begin(arena);
    OsStr wide_path = wide(arena, path);
    HANDLE file = CreateFileW(wide_path.ptr, GENERIC_READ, FILE_SHARE_READ, nullptr, OPEN_EXISTING,
                              FILE_FLAG_SEQUENTIAL_SCAN, nullptr);
    temp_end(temp);
    if (file == INVALID_HANDLE_VALUE) return false;
    LARGE_INTEGER size = {};
    if (!GetFileSizeEx(file, &size) || size.QuadPart < 0) {
        CloseHandle(file);
        return false;
    }
    u64 want = static_cast<u64>(size.QuadPart);
    char* data = push_array<char>(arena, want + 1);
    u64 got = 0;
    while (got < want) {
        DWORD chunk = static_cast<DWORD>(min_of<u64>(want - got, 64u << 20));
        DWORD n = 0;
        if (!ReadFile(file, data + got, chunk, &n, nullptr) || n == 0) break;
        got += n;
    }
    CloseHandle(file);
    data[got] = '\0';
    *out = Str{data, got};
    return got == want;
}

bool file_write(Arena* scratch, Str path, Str data) {
    Temp temp = temp_begin(scratch);
    OsStr wide_path = wide(scratch, path);
    HANDLE file = CreateFileW(wide_path.ptr, GENERIC_WRITE, 0, nullptr, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    temp_end(temp);
    if (file == INVALID_HANDLE_VALUE) return false;
    u64 done = 0;
    while (done < data.len) {
        DWORD chunk = static_cast<DWORD>(min_of<u64>(data.len - done, 64u << 20));
        DWORD n = 0;
        if (!WriteFile(file, data.data + done, chunk, &n, nullptr) || n == 0) break;
        done += n;
    }
    CloseHandle(file);
    return done == data.len;
}

bool file_delete(Arena* scratch, Str path) {
    Temp temp = temp_begin(scratch);
    OsStr wide_path = wide(scratch, path);
    bool gone = DeleteFileW(wide_path.ptr) != 0;
    if (!gone) {
        DWORD error = GetLastError();
        gone = error == ERROR_FILE_NOT_FOUND || error == ERROR_PATH_NOT_FOUND;
    }
    temp_end(temp);
    return gone;
}

// Creates one directory whose parent exists. `*no_parent` reports that the parent does not.
static bool make_dir(Arena* scratch, Str path, bool* no_parent) {
    Temp temp = temp_begin(scratch);
    OsStr wide_path = wide(scratch, path);
    bool there = CreateDirectoryW(wide_path.ptr, nullptr) != 0;
    DWORD error = there ? 0 : GetLastError();
    temp_end(temp);
    *no_parent = error == ERROR_PATH_NOT_FOUND;
    return there || error == ERROR_ALREADY_EXISTS;
}

bool dir_create(Arena* scratch, Str path) {
    bool no_parent = false;
    if (make_dir(scratch, path, &no_parent)) return true;
    if (!no_parent) return false;
    // Each parent in turn, outermost first. The ones that exist, and "D:", fail harmlessly.
    for (u64 i = 1; i < path.len; ++i) {
        if (path.data[i] == '\\' || path.data[i] == '/') make_dir(scratch, Str{path.data, i}, &no_parent);
    }
    return make_dir(scratch, path, &no_parent);
}

void keep_system_awake() { SetThreadExecutionState(ES_CONTINUOUS | ES_SYSTEM_REQUIRED); }

bool env_set(Arena* scratch, Str name, Str value) {
    Temp temp = temp_begin(scratch);
    OsStr wide_name = wide(scratch, name);
    OsStr wide_value = wide(scratch, value);
    bool ok = SetEnvironmentVariableW(wide_name.ptr, wide_value.ptr) != 0;
    temp_end(temp);
    return ok;
}

Str temp_dir(Arena* arena) {
    wchar_t buffer[MAX_PATH + 2];
    DWORD n = GetTempPathW(MAX_PATH + 1, buffer);
    if (n == 0 || n > MAX_PATH) return str_lit(".");
    while (n > 0 && (buffer[n - 1] == L'\\' || buffer[n - 1] == L'/')) --n;
    return narrow(arena, buffer, n);
}

Slice<Str> program_args(Arena* arena, int argc, char** argv) {
    (void)argv;
    const wchar_t* line = GetCommandLineW();
    u32 len = 0;
    while (line[len]) ++len;
    Str utf8 = narrow(arena, line, len);
    u64 capacity = argc > 0 ? static_cast<u64>(argc) : 1;
    Str* args = push_array<Str>(arena, capacity);
    u64 count = 0;
    ArgCursor cursor = args_begin(utf8);
    Str arg = {};
    bool program = true;
    while (args_next(&cursor, arena, &arg)) {
        if (program) {
            program = false;
            continue;
        }
        if (count == capacity) break;  // cannot happen: argv was split by the same rules
        args[count++] = arg;
    }
    return Slice<Str>{args, count};
}

u32 default_job_count() {
    // One per physical core. Each core is one variable-size record.
    alignas(8) static u8 buffer[64 * 1024];
    DWORD size = sizeof(buffer);
    u32 cores = 0;
    if (GetLogicalProcessorInformationEx(RelationProcessorCore,
                                         reinterpret_cast<PSYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX>(buffer), &size)) {
        for (DWORD at = 0; at < size;) {
            auto* info = reinterpret_cast<PSYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX>(buffer + at);
            if (info->Size == 0) break;
            ++cores;
            at += info->Size;
        }
    }
    return cores ? cores : ucc::os_cpu_count();
}

// ---------------------------------------------------------------- locking

static_assert(sizeof(SRWLOCK) <= sizeof(Lock) && sizeof(CONDITION_VARIABLE) <= sizeof(Cond));
static SRWLOCK* native(Lock* lock) { return reinterpret_cast<SRWLOCK*>(lock->storage); }
static CONDITION_VARIABLE* native(Cond* cond) { return reinterpret_cast<CONDITION_VARIABLE*>(cond->storage); }

void lock_init(Lock* lock) { InitializeSRWLock(native(lock)); }
void lock_acquire(Lock* lock) { AcquireSRWLockExclusive(native(lock)); }
void lock_release(Lock* lock) { ReleaseSRWLockExclusive(native(lock)); }
void cond_init(Cond* cond) { InitializeConditionVariable(native(cond)); }
void cond_wait(Cond* cond, Lock* lock) { SleepConditionVariableSRW(native(cond), native(lock), INFINITE, 0); }
void cond_wait_ms(Cond* cond, Lock* lock, u32 ms) { SleepConditionVariableSRW(native(cond), native(lock), ms, 0); }
void cond_wake_all(Cond* cond) { WakeAllConditionVariable(native(cond)); }

u32 memory_load_percent() {
    MEMORYSTATUSEX status = {};
    status.dwLength = sizeof(status);
    return GlobalMemoryStatusEx(&status) ? status.dwMemoryLoad : 0;
}

// ---------------------------------------------------------------- child processes

static const DWORD kPipeBufferBytes = 64 * 1024;
// After the process has exited, how long a read that found the pipe empty is given before it is
// taken to mean "nothing more is coming". Everything the process wrote is already in the pipe
// by then, so this only matters when something it started still holds the other end.
static const DWORD kDrainGraceMs = 20;

static u32 g_pipe_serial;  // atomic

bool spawner_init(Spawner* spawner) {
    spawner->job = CreateJobObjectW(nullptr, nullptr);
    if (spawner->job) {
        JOBOBJECT_EXTENDED_LIMIT_INFORMATION limits = {};
        limits.BasicLimitInformation.LimitFlags = JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE;
        SetInformationJobObject(spawner->job, JobObjectExtendedLimitInformation, &limits, sizeof(limits));
    }
    SECURITY_ATTRIBUTES inheritable = {};
    inheritable.nLength = sizeof(inheritable);
    inheritable.bInheritHandle = TRUE;
    HANDLE nul = CreateFileW(L"NUL", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, &inheritable,
                             OPEN_EXISTING, 0, nullptr);
    spawner->nul = nul == INVALID_HANDLE_VALUE ? nullptr : nul;
    return spawner->nul != nullptr;
}

static wchar_t* put_ascii(wchar_t* at, const char* text) {
    while (*text) *at++ = static_cast<wchar_t>(*text++);
    return at;
}

static wchar_t* put_number(wchar_t* at, u64 value) {
    char digits[20];
    u32 count = format_u64(digits, value);
    for (u32 i = 0; i < count; ++i) *at++ = static_cast<wchar_t>(digits[i]);
    return at;
}

// A pipe whose read end can be read with a timeout (anonymous pipes cannot) and whose write end
// is an ordinary inheritable handle for the child.
static bool make_output_pipe(HANDLE* read_end, HANDLE* write_end) {
    wchar_t name[96];
    wchar_t* at = put_ascii(name, "\\\\.\\pipe\\ucc-build-");
    at = put_number(at, GetCurrentProcessId());
    *at++ = L'-';
    at = put_number(at, atomic_add(&g_pipe_serial, 1));
    *at = 0;
    HANDLE reader = CreateNamedPipeW(name, PIPE_ACCESS_INBOUND | FILE_FLAG_OVERLAPPED | FILE_FLAG_FIRST_PIPE_INSTANCE,
                                     PIPE_TYPE_BYTE | PIPE_WAIT | PIPE_REJECT_REMOTE_CLIENTS, 1, 0, kPipeBufferBytes,
                                     0, nullptr);
    if (reader == INVALID_HANDLE_VALUE) return false;
    SECURITY_ATTRIBUTES inheritable = {};
    inheritable.nLength = sizeof(inheritable);
    inheritable.bInheritHandle = TRUE;
    HANDLE writer = CreateFileW(name, GENERIC_WRITE | FILE_READ_ATTRIBUTES, 0, &inheritable, OPEN_EXISTING, 0, nullptr);
    if (writer == INVALID_HANDLE_VALUE) {
        CloseHandle(reader);
        return false;
    }
    *read_end = reader;
    *write_end = writer;
    return true;
}

// Reads the child's output into `arena` until every writer has closed the pipe, or until the
// process has exited and the pipe has run dry. Returns the bytes read; they are contiguous.
static Str read_output(Arena* arena, HANDLE pipe, HANDLE process) {
    HANDLE event = CreateEventW(nullptr, TRUE, FALSE, nullptr);
    char* text = static_cast<char*>(arena_push(arena, 0, 1));
    u64 len = 0;
    bool exited = false;
    while (event) {
        u64 before = arena_pos(arena);
        char* chunk = push_array<char>(arena, kPipeBufferBytes);
        OVERLAPPED overlapped = {};
        overlapped.hEvent = event;
        ResetEvent(event);
        DWORD got = 0;
        bool ok = ReadFile(pipe, chunk, kPipeBufferBytes, nullptr, &overlapped) != 0;
        if (!ok && GetLastError() == ERROR_IO_PENDING) {
            if (!exited) {
                HANDLE handles[2] = {event, process};
                exited = WaitForMultipleObjects(2, handles, FALSE, INFINITE) == WAIT_OBJECT_0 + 1;
            }
            if (exited && WaitForSingleObject(event, kDrainGraceMs) != WAIT_OBJECT_0) CancelIoEx(pipe, &overlapped);
            ok = GetOverlappedResult(pipe, &overlapped, &got, TRUE) != 0;  // also waits out a cancel
        } else if (ok) {
            ok = GetOverlappedResult(pipe, &overlapped, &got, FALSE) != 0;
        }
        if (!ok) got = 0;
        // Keep exactly what was read, so the next chunk starts where this one's data ends.
        arena_reset_to(arena, before + got);
        if (got == 0) break;
        len += got;
    }
    if (event) CloseHandle(event);
    return Str{text, len};
}

SpawnResult spawn_and_wait(Spawner* spawner, Arena* arena, const SpawnDesc& desc) {
    SpawnResult result = {};
    result.exit_code = -1;
    Temp temp = temp_begin(arena);

    OsStr program = wide(arena, desc.command_path);
    OsStr tail = wide(arena, desc.arguments);
    // "program" tail
    wchar_t* command = push_array<wchar_t>(arena, u64{program.len} + tail.len + 4);
    u32 at = 0;
    command[at++] = L'"';
    std::memcpy(command + at, program.ptr, program.len * sizeof(wchar_t));
    at += program.len;
    command[at++] = L'"';
    if (tail.len) {
        command[at++] = L' ';
        std::memcpy(command + at, tail.ptr, tail.len * sizeof(wchar_t));
        at += tail.len;
    }
    command[at] = 0;
    const wchar_t* cwd = desc.working_dir.len ? wide(arena, desc.working_dir).ptr : nullptr;
    DWORD priority = desc.below_normal_priority ? BELOW_NORMAL_PRIORITY_CLASS : 0;

    PROCESS_INFORMATION process = {};
    HANDLE accounting = nullptr;
    HANDLE read_end = nullptr;
    u64 started = ucc::os_now_ns();
    if (desc.inherit_stdio) {
        STARTUPINFOW startup = {};
        startup.cb = sizeof(startup);
        if (!CreateProcessW(program.ptr, command, nullptr, nullptr, TRUE, priority, nullptr, cwd, &startup, &process)) {
            result.os_error = GetLastError();
            temp_end(temp);
            return result;
        }
    } else {
        HANDLE write_end = nullptr;
        if (!make_output_pipe(&read_end, &write_end)) {
            result.os_error = GetLastError();
            temp_end(temp);
            return result;
        }
        // Inherit exactly these handles. Other threads are creating processes at the same time,
        // and a plain inheritable handle would leak into their children and keep pipes open.
        HANDLE inherit[2] = {spawner->nul, write_end};
        SIZE_T attribute_bytes = 0;
        InitializeProcThreadAttributeList(nullptr, 1, 0, &attribute_bytes);
        LPPROC_THREAD_ATTRIBUTE_LIST attributes =
            static_cast<LPPROC_THREAD_ATTRIBUTE_LIST>(arena_push(arena, attribute_bytes, 16));
        bool have_attributes = InitializeProcThreadAttributeList(attributes, 1, 0, &attribute_bytes) != 0;
        bool created = false;
        if (have_attributes && UpdateProcThreadAttribute(attributes, 0, PROC_THREAD_ATTRIBUTE_HANDLE_LIST, inherit,
                                                         sizeof(inherit), nullptr, nullptr)) {
            STARTUPINFOEXW startup = {};
            startup.StartupInfo.cb = sizeof(startup);
            startup.StartupInfo.dwFlags = STARTF_USESTDHANDLES;
            startup.StartupInfo.hStdInput = spawner->nul;
            startup.StartupInfo.hStdOutput = write_end;
            startup.StartupInfo.hStdError = write_end;
            startup.lpAttributeList = attributes;
            // Suspended so it is in the job before it runs. No window: a console program started
            // from a process without a console would otherwise open one.
            DWORD flags = CREATE_SUSPENDED | EXTENDED_STARTUPINFO_PRESENT | CREATE_NO_WINDOW | priority;
            created = CreateProcessW(program.ptr, command, nullptr, nullptr, TRUE, flags, nullptr, cwd,
                                     &startup.StartupInfo, &process) != 0;
        }
        DWORD error = created ? 0 : GetLastError();
        if (have_attributes) DeleteProcThreadAttributeList(attributes);
        CloseHandle(write_end);  // the child has its own; ours would keep the pipe from ever ending
        if (!created) {
            CloseHandle(read_end);
            result.os_error = error;
            temp_end(temp);
            return result;
        }
        if (spawner->job) AssignProcessToJobObject(spawner->job, process.hProcess);
        // A job of its own, nested in the spawner's, only to add up CPU time: clang-cl and cl
        // do much of their work in processes they start, which the process's own times miss.
        accounting = CreateJobObjectW(nullptr, nullptr);
        if (accounting && !AssignProcessToJobObject(accounting, process.hProcess)) {
            CloseHandle(accounting);
            accounting = nullptr;
        }
        ResumeThread(process.hThread);
    }
    CloseHandle(process.hThread);
    result.started = true;

    // Everything pushed for the call is dropped first, so the output is all the arena keeps.
    temp_end(temp);
    if (read_end) {
        result.output = read_output(arena, read_end, process.hProcess);
        CloseHandle(read_end);
    }
    WaitForSingleObject(process.hProcess, INFINITE);
    DWORD exit_code = 0;
    GetExitCodeProcess(process.hProcess, &exit_code);
    result.exit_code = static_cast<i32>(exit_code);
    result.wall_ns = ucc::os_now_ns() - started;
    JOBOBJECT_BASIC_ACCOUNTING_INFORMATION totals = {};
    FILETIME created_at = {}, exited_at = {}, kernel = {}, user = {};
    if (accounting && QueryInformationJobObject(accounting, JobObjectBasicAccountingInformation, &totals,
                                                sizeof(totals), nullptr)) {
        // Both count 100 ns ticks.
        result.cpu_ns = static_cast<u64>(totals.TotalUserTime.QuadPart + totals.TotalKernelTime.QuadPart) * 100;
    } else if (GetProcessTimes(process.hProcess, &created_at, &exited_at, &kernel, &user)) {
        u64 ticks = ((static_cast<u64>(kernel.dwHighDateTime) << 32) | kernel.dwLowDateTime) +
                    ((static_cast<u64>(user.dwHighDateTime) << 32) | user.dwLowDateTime);
        result.cpu_ns = ticks * 100;  // FILETIME counts 100 ns
    }
    if (accounting) CloseHandle(accounting);
    CloseHandle(process.hProcess);
    return result;
}

}  // namespace uc::exec

#endif  // _WIN32
