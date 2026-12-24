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
#include "server/protocol.h"
#include "server/worker.h"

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

bool file_size(Arena* scratch, Str path, u64* size) {
    Temp temp = temp_begin(scratch);
    WIN32_FILE_ATTRIBUTE_DATA info = {};
    bool ok = GetFileAttributesExW(wide(scratch, path).ptr, GetFileExInfoStandard, &info) != 0;
    temp_end(temp);
    if (ok) *size = (u64{info.nFileSizeHigh} << 32) | info.nFileSizeLow;
    return ok;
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

bool file_touch(Arena* scratch, Str path) {
    Temp temp = temp_begin(scratch);
    HANDLE file = CreateFileW(wide(scratch, path).ptr, FILE_WRITE_ATTRIBUTES, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr,
                              OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    temp_end(temp);
    if (file == INVALID_HANDLE_VALUE) return false;
    FILETIME now = {};
    GetSystemTimeAsFileTime(&now);
    bool ok = SetFileTime(file, nullptr, nullptr, &now) != 0;
    CloseHandle(file);
    return ok;
}

u64 file_time(Arena* scratch, Str path) {
    Temp temp = temp_begin(scratch);
    WIN32_FILE_ATTRIBUTE_DATA info = {};
    bool ok = GetFileAttributesExW(wide(scratch, path).ptr, GetFileExInfoStandard, &info) != 0;
    temp_end(temp);
    if (!ok) return 0;
    return static_cast<u64>(info.ftLastWriteTime.dwHighDateTime) << 32 | info.ftLastWriteTime.dwLowDateTime;
}

u64 file_clock() {
    FILETIME now = {};
    GetSystemTimePreciseAsFileTime(&now);
    return static_cast<u64>(now.dwHighDateTime) << 32 | now.dwLowDateTime;
}

Str program_find(Arena* arena, Str name) {
    const DWORD kRoom = 32768;
    Temp temp = temp_begin(arena);
    // (A name with a slash is looked for where it says, others in the PATH.)
    wchar_t* full = push_array<wchar_t>(arena, kRoom);
    DWORD len = SearchPathW(nullptr, wide(arena, name).ptr, L".exe", kRoom, full, nullptr);
    if (len == 0 || len >= kRoom) {
        temp_end(temp);
        return name;
    }
    return narrow(arena, full, len);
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

static void watch_parent(void* process) {
    WaitForSingleObject(process, INFINITE);
    ExitProcess(1);
}

void end_with_process(u32 pid) {
    HANDLE process = OpenProcess(SYNCHRONIZE, FALSE, pid);
    if (!process) {
        if (GetLastError() == ERROR_INVALID_PARAMETER) ExitProcess(1);  // there is no such process: it ended already
        return;
    }
    ucc::OsThread thread = {};
    ucc::os_thread_start(&thread, watch_parent, process);
}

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

i64 stdin_read(void* buffer, u32 size) {
    DWORD got = 0;
    if (!ReadFile(GetStdHandle(STD_INPUT_HANDLE), buffer, size, &got, nullptr))
        return GetLastError() == ERROR_BROKEN_PIPE ? 0 : -1;
    return got;
}

void* library_load(Arena* scratch, Str path) {
    Temp temp = temp_begin(scratch);
    HMODULE module = LoadLibraryExW(wide(scratch, path).ptr, nullptr, LOAD_WITH_ALTERED_SEARCH_PATH);
    temp_end(temp);
    return module;
}

void* library_symbol(void* library, const char* name) {
    return reinterpret_cast<void*>(GetProcAddress(static_cast<HMODULE>(library), name));
}

Str program_data_dir(Arena* arena) {
    wchar_t buffer[MAX_PATH + 1];
    DWORD n = GetEnvironmentVariableW(L"ProgramData", buffer, MAX_PATH + 1);
    if (n == 0 || n > MAX_PATH) return {};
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

CpuCores cpu_cores() {
    // One variable-size record per physical core.
    alignas(8) static u8 buffer[64 * 1024];
    DWORD size = sizeof(buffer);
    CpuCores cores = {};
    if (GetLogicalProcessorInformationEx(RelationProcessorCore,
                                         reinterpret_cast<PSYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX>(buffer), &size)) {
        for (DWORD at = 0; at < size;) {
            auto* info = reinterpret_cast<PSYSTEM_LOGICAL_PROCESSOR_INFORMATION_EX>(buffer + at);
            if (info->Size == 0) break;
            ++cores.physical;
            at += info->Size;
        }
    }
    cores.logical = ucc::os_cpu_count();
    return cores;
}

u64 physical_memory_bytes() {
    MEMORYSTATUSEX status = {};
    status.dwLength = sizeof(status);
    return GlobalMemoryStatusEx(&status) ? status.ullTotalPhys : 0;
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

static u64 filetime_u64(const FILETIME& t) { return (static_cast<u64>(t.dwHighDateTime) << 32) | t.dwLowDateTime; }

bool cpu_times(CpuTimes* times) {
    FILETIME idle = {}, kernel = {}, user = {};
    if (!GetSystemTimes(&idle, &kernel, &user)) return false;
    // Kernel time includes the idle time.
    times->total = filetime_u64(kernel) + filetime_u64(user);
    times->busy = times->total - filetime_u64(idle);
    return true;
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
    spawner->console = GetConsoleCP() != 0;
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

// "program" tail
static wchar_t* spawn_command_line(Arena* arena, const SpawnDesc& desc, OsStr* program) {
    *program = wide(arena, desc.command_path);
    OsStr tail = wide(arena, desc.arguments);
    wchar_t* command = push_array<wchar_t>(arena, u64{program->len} + tail.len + 4);
    u32 at = 0;
    command[at++] = L'"';
    std::memcpy(command + at, program->ptr, program->len * sizeof(wchar_t));
    at += program->len;
    command[at++] = L'"';
    if (tail.len) {
        command[at++] = L' ';
        std::memcpy(command + at, tail.ptr, tail.len * sizeof(wchar_t));
        at += tail.len;
    }
    command[at] = 0;
    return command;
}

// Starts the command, suspended, with `input` as its stdin and `output` as its stdout and stderr, both
// inheritable. 0, or why not. `arena` holds temporaries.
static DWORD start_captured(Spawner* spawner, Arena* arena, const SpawnDesc& desc, HANDLE input, HANDLE output, PROCESS_INFORMATION* process) {
    OsStr program = {};
    wchar_t* command = spawn_command_line(arena, desc, &program);
    const wchar_t* cwd = desc.working_dir.len ? wide(arena, desc.working_dir).ptr : nullptr;
    // Inherit exactly these handles. Other threads are creating processes at the same time,
    // and a plain inheritable handle would leak into their children and keep pipes open.
    HANDLE inherit[2] = {input, output};
    SIZE_T attribute_bytes = 0;
    InitializeProcThreadAttributeList(nullptr, 2, 0, &attribute_bytes);
    LPPROC_THREAD_ATTRIBUTE_LIST attributes =
        static_cast<LPPROC_THREAD_ATTRIBUTE_LIST>(arena_push(arena, attribute_bytes, 16));
    bool have_attributes = InitializeProcThreadAttributeList(attributes, 2, 0, &attribute_bytes) != 0;
    bool created = false;
    if (have_attributes && UpdateProcThreadAttribute(attributes, 0, PROC_THREAD_ATTRIBUTE_HANDLE_LIST, inherit,
                                                     sizeof(inherit), nullptr, nullptr)) {
        // In the job from the start: one put there afterwards would be left behind, suspended, if this
        // process were ended in between. (Before Windows 10 it is: join_jobs does it then.)
        HANDLE job = spawner->job;
        if (job) UpdateProcThreadAttribute(attributes, 0, PROC_THREAD_ATTRIBUTE_JOB_LIST, &job, sizeof(job), nullptr, nullptr);
        STARTUPINFOEXW startup = {};
        startup.StartupInfo.cb = sizeof(startup);
        startup.StartupInfo.dwFlags = STARTF_USESTDHANDLES;
        startup.StartupInfo.hStdInput = input;
        startup.StartupInfo.hStdOutput = output;
        startup.StartupInfo.hStdError = output;
        startup.lpAttributeList = attributes;
        // Suspended so it is in its jobs before it runs. A console program started from a process
        // without a console would open a window without CREATE_NO_WINDOW; from one with, it would
        // get a console of its own with it, which is another process (conhost.exe) for each.
        DWORD flags = CREATE_SUSPENDED | EXTENDED_STARTUPINFO_PRESENT | (spawner->console ? 0 : CREATE_NO_WINDOW) |
                      (desc.below_normal_priority ? BELOW_NORMAL_PRIORITY_CLASS : 0);
        created = CreateProcessW(program.ptr, command, nullptr, nullptr, TRUE, flags, nullptr, cwd,
                                 &startup.StartupInfo, process) != 0;
    }
    DWORD error = created ? 0 : GetLastError();
    if (have_attributes) DeleteProcThreadAttributeList(attributes);
    return error;
}

// Puts a suspended process in the spawner's job, and in one of its own, nested in that, only to add up
// CPU time: clang-cl and cl do much of their work in processes they start, which the process's own
// times miss. Returns the second; null if it cannot be had.
static HANDLE join_jobs(Spawner* spawner, const PROCESS_INFORMATION& process) {
    BOOL joined = FALSE;
    if (spawner->job && (!IsProcessInJob(process.hProcess, spawner->job, &joined) || !joined)) AssignProcessToJobObject(spawner->job, process.hProcess);
    HANDLE accounting = CreateJobObjectW(nullptr, nullptr);
    if (accounting && !AssignProcessToJobObject(accounting, process.hProcess)) {
        CloseHandle(accounting);
        accounting = nullptr;
    }
    return accounting;
}

SpawnResult spawn_and_wait(Spawner* spawner, Arena* arena, const SpawnDesc& desc) {
    SpawnResult result = {};
    result.exit_code = -1;
    Temp temp = temp_begin(arena);

    PROCESS_INFORMATION process = {};
    HANDLE accounting = nullptr;
    HANDLE read_end = nullptr;
    u64 started = ucc::os_now_ns();
    if (desc.inherit_stdio) {
        OsStr program = {};
        wchar_t* command = spawn_command_line(arena, desc, &program);
        const wchar_t* cwd = desc.working_dir.len ? wide(arena, desc.working_dir).ptr : nullptr;
        DWORD priority = desc.below_normal_priority ? BELOW_NORMAL_PRIORITY_CLASS : 0;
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
        DWORD error = start_captured(spawner, arena, desc, spawner->nul, write_end, &process);
        CloseHandle(write_end);  // the child has its own; ours would keep the pipe from ever ending
        if (error != 0) {
            CloseHandle(read_end);
            result.os_error = error;
            temp_end(temp);
            return result;
        }
        accounting = join_jobs(spawner, process);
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
        // Committed memory at its most, of the process and those it started; the scheduler
        // keeps it in the history to tell whether the action fits next time.
        JOBOBJECT_EXTENDED_LIMIT_INFORMATION limits = {};
        if (QueryInformationJobObject(accounting, JobObjectExtendedLimitInformation, &limits, sizeof(limits), nullptr))
            result.peak_bytes = limits.PeakJobMemoryUsed;
    } else if (GetProcessTimes(process.hProcess, &created_at, &exited_at, &kernel, &user)) {
        u64 ticks = ((static_cast<u64>(kernel.dwHighDateTime) << 32) | kernel.dwLowDateTime) +
                    ((static_cast<u64>(user.dwHighDateTime) << 32) | user.dwLowDateTime);
        result.cpu_ns = ticks * 100;  // FILETIME counts 100 ns
    }
    if (accounting) CloseHandle(accounting);
    CloseHandle(process.hProcess);
    return result;
}

// ---------------------------------------------------------------- workers

// The processor time, in 100 ns ticks, of the worker and the processes it started; 0 if unknown.
static u64 worker_cpu_ticks(const WorkerProcess* worker) {
    JOBOBJECT_BASIC_ACCOUNTING_INFORMATION totals = {};
    if (!worker->job || !QueryInformationJobObject(worker->job, JobObjectBasicAccountingInformation, &totals, sizeof(totals), nullptr)) return 0;
    return static_cast<u64>(totals.TotalUserTime.QuadPart + totals.TotalKernelTime.QuadPart);
}

static void worker_close(WorkerProcess* worker, bool kill_it) {
    CloseHandle(worker->requests);  // the end of its input ends it
    if (kill_it) {
        if (worker->job) TerminateJobObject(worker->job, 1);
        TerminateProcess(worker->process, 1);
    }
    CloseHandle(worker->output);
    WaitForSingleObject(worker->process, INFINITE);
    if (worker->job) CloseHandle(worker->job);
    CloseHandle(worker->process);
    *worker = {};
}

// Reads what the worker prints, into `arena`, up to its reply. False if it ended without one, or if
// it used `cpu_ms` more processor time or `wall_ms` went by.
static bool worker_read(WorkerProcess* worker, Arena* arena, u64 cpu_ms, u64 wall_ms, Str* text, ucc::WorkerReply* reply) {
    HANDLE event = CreateEventW(nullptr, TRUE, FALSE, nullptr);
    if (!event) return false;
    char* start = static_cast<char*>(arena_push(arena, 0, 1));
    u64 len = 0;
    u64 cpu_limit = worker_cpu_ticks(worker) + cpu_ms * 10000;
    u64 deadline = ucc::os_now_ns() + wall_ms * 1000000;
    bool replied = false;
    while (!replied) {
        u64 before = arena_pos(arena);
        char* chunk = push_array<char>(arena, kPipeBufferBytes);
        OVERLAPPED overlapped = {};
        overlapped.hEvent = event;
        ResetEvent(event);
        DWORD got = 0;
        bool ok = ReadFile(worker->output, chunk, kPipeBufferBytes, nullptr, &overlapped) != 0;
        if (ok || GetLastError() == ERROR_IO_PENDING) {
            // (The pipe breaks when the worker ends. The process is waited for too, in case one it started holds the pipe.)
            HANDLE handles[2] = {event, worker->process};
            DWORD waited = WAIT_TIMEOUT;
            bool late = false;
            while (!late && waited == WAIT_TIMEOUT) {
                waited = WaitForMultipleObjects(2, handles, FALSE, 1000);
                late = waited == WAIT_TIMEOUT && (ucc::os_now_ns() >= deadline || (cpu_ms != 0 && worker_cpu_ticks(worker) >= cpu_limit));
            }
            if (late || (waited != WAIT_OBJECT_0 && WaitForSingleObject(event, kDrainGraceMs) != WAIT_OBJECT_0)) CancelIoEx(worker->output, &overlapped);
            ok = GetOverlappedResult(worker->output, &overlapped, &got, TRUE) != 0;  // also waits out a cancel
        }
        if (!ok) got = 0;
        arena_reset_to(arena, before + got);
        if (got == 0) break;
        len += got;
        if (len < sizeof(*reply)) continue;
        std::memcpy(reply, start + len - sizeof(*reply), sizeof(*reply));
        replied = reply->magic == ucc::kWorkerReplyMagic;
    }
    CloseHandle(event);
    if (replied) *text = {start, len - sizeof(*reply)};
    return replied;
}

bool worker_start(Spawner* spawner, Arena* arena, const SpawnDesc& desc, WorkerProcess* worker) {
    HANDLE read_end = nullptr, write_end = nullptr;  // its output
    HANDLE request_read = nullptr, request_write = nullptr;
    SECURITY_ATTRIBUTES inheritable = {};
    inheritable.nLength = sizeof(inheritable);
    inheritable.bInheritHandle = TRUE;
    if (!CreatePipe(&request_read, &request_write, &inheritable, kPipeBufferBytes)) return false;
    // (Our end is not for the children: one that held it would keep the worker from ending.)
    SetHandleInformation(request_write, HANDLE_FLAG_INHERIT, 0);
    if (!make_output_pipe(&read_end, &write_end)) {
        CloseHandle(request_read);
        CloseHandle(request_write);
        return false;
    }
    Temp temp = temp_begin(arena);
    PROCESS_INFORMATION process = {};
    DWORD error = start_captured(spawner, arena, desc, request_read, write_end, &process);
    temp_end(temp);
    CloseHandle(request_read);
    CloseHandle(write_end);
    if (error != 0) {
        CloseHandle(request_write);
        CloseHandle(read_end);
        return false;
    }
    worker->process = process.hProcess;
    worker->job = join_jobs(spawner, process);
    worker->requests = request_write;
    worker->output = read_end;
    ResumeThread(process.hThread);
    CloseHandle(process.hThread);
    temp = temp_begin(arena);
    Str text = {};
    ucc::WorkerReply hello = {};
    bool ok = worker_read(worker, arena, 0, kWorkerStartTimeoutMs, &text, &hello);
    temp_end(temp);
    if (!ok) {
        worker_close(worker, true);
        return false;
    }
    worker->timeout_s = static_cast<u32>(hello.code);
    worker->running = true;
    return true;
}

bool worker_run(WorkerProcess* worker, Arena* arena, ucc::Bytes request, SpawnResult* result) {
    *result = {};
    u64 started = ucc::os_now_ns();
    u64 mark = arena_pos(arena);
    u64 cpu = worker_cpu_ticks(worker);
    bool sent = true;
    while (request.size != 0 && sent) {
        DWORD n = 0;
        sent = WriteFile(worker->requests, request.data, static_cast<DWORD>(min_of<u64>(request.size, kPipeBufferBytes)), &n, nullptr) && n != 0;
        request.data += n;
        request.size -= n;
    }
    // (The limits the driver gives a compile's process: the processor time, and 4 times that by the clock.)
    Str text = {};
    ucc::WorkerReply reply = {};
    u64 limit_ms = u64{worker->timeout_s} * 1000;
    bool replied = sent && worker_read(worker, arena, limit_ms, 4 * limit_ms, &text, &reply);
    if (replied && reply.code == 0) {
        u64 used = worker_cpu_ticks(worker) - cpu;
        result->started = true;
        result->output = text;
        result->wall_ns = ucc::os_now_ns() - started;
        result->cpu_ns = used != 0 ? used * 100 : reply.cpu_ns;
        return true;
    }
    if (!replied || reply.code != ucc::kWorkerNotOurs) worker_close(worker, !replied);
    arena_reset_to(arena, mark);
    return false;
}

void worker_stop(WorkerProcess* worker) { worker_close(worker, false); }

// ---------------------------------------------------------------- the compile server

// How long to wait when every server worker is busy: it is real work, as in the shim.
static const u32 kServerBusyTimeoutMs = 10 * 60 * 1000;
// How long a server that was just started gets to open its pipe.
static const u32 kServerStartTimeoutMs = 10 * 1000;

// One request on its way to the server. A thread of its own sends it and waits for the answer,
// while the worker reads the compiler's output from the pipe.
struct ServerCall {
    ucc::ClientConn conn;
    ucc::Bytes request;
    HANDLE output_write;  // our end of the output pipe, duplicated by the server for the compiler
    bool replied;
    ucc::ResponseHeader header;  // plain-data-ok: a member, and ServerCall is created all-zero
};

static DWORD WINAPI server_call_thread(LPVOID context) {
    ServerCall* call = static_cast<ServerCall*>(context);
    ucc::ResponseHeader header;  // plain-data-ok: read only after os_client_read has filled all of it
    if (ucc::os_client_write(&call->conn, call->request, false) &&
        ucc::os_client_read(&call->conn, &header, sizeof(header)) && ucc::validate_response_header(header)) {
        // Any text is the server's own message, for a request it could not carry out; the
        // command is run again directly then, and says for itself what is wrong.
        u8 sink[512];
        u64 left = header.total_size - sizeof(header);
        bool ok = true;
        while (left != 0 && ok) {
            u64 n = left < sizeof(sink) ? left : sizeof(sink);
            ok = ucc::os_client_read(&call->conn, sink, n);
            left -= n;
        }
        if (ok) {
            call->header = header;
            call->replied = true;
        }
    }
    ucc::os_client_close(&call->conn);
    CloseHandle(call->output_write);  // the server is done with it: the output can end
    return 0;
}

static ucc::Connect connect_to_server(CompileServer* server, Arena* arena, ucc::ClientConn* conn) {
    if (atomic_load(&server->unavailable)) return ucc::Connect::Failed;
    ucc::Connect connected = ucc::os_connect(server->endpoint, kServerBusyTimeoutMs, conn);
    if (connected == ucc::Connect::NoServer && server->server_exe.len != 0) {
        if (atomic_exchange(&server->start_attempted, 1u) == 0)
            ucc::os_start_server(arena, server->server_exe, server->endpoint);
        u64 deadline = ucc::os_now_ns() + u64{kServerStartTimeoutMs} * 1000000;
        do {
            Sleep(5);
            connected = ucc::os_connect(server->endpoint, kServerBusyTimeoutMs, conn);
        } while (connected == ucc::Connect::NoServer && ucc::os_now_ns() < deadline);
    }
    if (connected != ucc::Connect::Ok) atomic_store(&server->unavailable, 1u);
    return connected;
}

SpawnResult compile_server_run(CompileServer* server, Arena* arena, const SpawnDesc& desc, bool* ran) {
    SpawnResult result = {};
    result.exit_code = -1;
    *ran = false;
    u64 mark = arena_pos(arena);
    char* kept = static_cast<char*>(arena_push(arena, 0, 1));  // where the output ends up

    ucc::ClientConn conn = {};
    if (connect_to_server(server, arena, &conn) != ucc::Connect::Ok) {
        arena_reset_to(arena, mark);
        return result;
    }
    HANDLE read_end = nullptr;
    HANDLE write_end = nullptr;
    if (!make_output_pipe(&read_end, &write_end)) {
        ucc::os_client_close(&conn);
        arena_reset_to(arena, mark);
        return result;
    }

    // The server puts the program in quotes and appends the arguments as given, so they start
    // with a space, as the tail of a command line does.
    OsStr program = wide(arena, desc.command_path);
    OsStr arguments = wide(arena, desc.arguments);
    wchar_t* tail = push_array<wchar_t>(arena, u64{arguments.len} + 2);
    tail[0] = L' ';
    std::memcpy(tail + 1, arguments.ptr, (u64{arguments.len} + 1) * sizeof(wchar_t));
    OsStr cwd = {};
    if (desc.working_dir.len != 0) {
        cwd = wide(arena, desc.working_dir);
    } else {
        DWORD capacity = GetCurrentDirectoryW(0, nullptr);
        wchar_t* here = push_array<wchar_t>(arena, u64{capacity} + 1);
        DWORD len = GetCurrentDirectoryW(capacity, here);
        if (len >= capacity) len = 0;
        here[len] = 0;
        cwd = OsStr{here, len};
    }
    // This process's environment, which holds what UBT set for its tools.
    ucc::Bytes env = {};
    wchar_t* block = GetEnvironmentStringsW();
    if (block) {
        u64 chars = 0;
        while (block[chars] || block[chars + 1]) ++chars;
        chars += 2;
        wchar_t* copy = push_array<wchar_t>(arena, chars);
        std::memcpy(copy, block, chars * sizeof(wchar_t));
        FreeEnvironmentStringsW(block);
        env = {reinterpret_cast<const u8*>(copy), chars * sizeof(wchar_t)};
    }

    ucc::RequestFields fields = {};
    fields.kind = ucc::RequestKind::Compile;
    fields.char_size = ucc::kOsCharSize;
    fields.compiler = program.bytes_with_nul();
    fields.cwd = cwd.bytes_with_nul();
    fields.args = {reinterpret_cast<const u8*>(tail), (u64{arguments.len} + 2) * sizeof(wchar_t)};
    fields.env = env;
    fields.stdout_handle = reinterpret_cast<u64>(write_end);
    fields.stderr_handle = reinterpret_cast<u64>(write_end);
    fields.client_pid = GetCurrentProcessId();
    fields.priority_class = desc.below_normal_priority ? BELOW_NORMAL_PRIORITY_CLASS : NORMAL_PRIORITY_CLASS;

    ServerCall call = {};
    call.conn = conn;
    call.request = ucc::encode_request(arena, fields);
    call.output_write = write_end;
    u64 started = ucc::os_now_ns();
    HANDLE thread = CreateThread(nullptr, 64 * 1024, server_call_thread, &call, 0, nullptr);
    if (!thread) {
        ucc::os_client_close(&call.conn);
        CloseHandle(write_end);
        CloseHandle(read_end);
        arena_reset_to(arena, mark);
        return result;
    }
    // The request stays where it is until the thread is done with it; the output follows it.
    Str output = read_output(arena, read_end, thread);
    CloseHandle(read_end);
    WaitForSingleObject(thread, INFINITE);
    CloseHandle(thread);
    if (!call.replied || call.header.status != static_cast<u16>(ucc::Status::Ok)) {
        arena_reset_to(arena, mark);
        return result;
    }
    std::memmove(kept, output.data, output.len);
    arena_reset_to(arena, mark + output.len);
    result.started = true;
    result.exit_code = call.header.exit_code;
    result.wall_ns = ucc::os_now_ns() - started;
    result.cpu_ns = call.header.child_cpu_ns;
    result.output = Str{kept, output.len};
    atomic_add(&server->routed, 1u);
    *ran = true;
    return result;
}

}  // namespace uc::exec

#endif  // _WIN32
