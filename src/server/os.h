// Platform layer for the compile server and the driver shim.
//
// Windows is the product: named pipes, CreateProcessW, handle duplication. The POSIX version
// (Unix sockets, posix_spawn, SCM_RIGHTS) exists so the same server and shim logic runs end to end
// in tests on Linux. Nothing here allocates from the heap; variable-size results go in an Arena.
#pragma once

#include "server/protocol.h"

namespace uc::ucc {

#ifdef _WIN32
using os_char = wchar_t;
#else
using os_char = char;
#endif
constexpr u32 kOsCharSize = sizeof(os_char);

// A NUL-terminated native string. `len` counts characters and excludes the terminator.
struct OsStr {
    const os_char* ptr;
    u32 len;
    bool empty() const { return len == 0; }
    Bytes bytes_with_nul() const {
        return {reinterpret_cast<const u8*>(ptr), (static_cast<u64>(len) + 1) * kOsCharSize};
    }
};

// ---------------------------------------------------------------- common

u64 os_now_ns();
u32 os_cpu_count();
u32 os_pid();
OsStr os_from_utf8(Arena* arena, Bytes utf8);
OsStr os_from_cstr(Arena* arena, const char* text);
const char* os_to_utf8(Arena* arena, OsStr text);  // for messages
OsStr os_getenv(Arena* arena, const char* name);   // empty when unset
OsStr os_default_endpoint(Arena* arena);           // per-user, includes the protocol version
OsStr os_exe_dir(Arena* arena);                    // directory of the running executable
OsStr os_path_join(Arena* arena, OsStr dir, const char* leaf);
// The whole file. False if it cannot be read, or is larger than `limit` bytes (0: 1 MiB, for
// response files and configuration; the share step's modules pass their own).
bool os_read_file(Arena* arena, OsStr path, Bytes* out, u64 limit = 0);
void os_sleep_ms(u32 ms);
[[noreturn]] void os_exit(i32 code);
void os_write_stdout(Bytes text);
void os_write_stderr(Bytes text);
bool os_read_stdin(void* buffer, u64 size);  // exactly `size` bytes; false at the end of the input
u64 os_cpu_ns();  // processor time this process has used; POSIX: with the processes it waited for

struct OsThread {
    void* handle;
    u64 id;
};
bool os_thread_start(OsThread* thread, void (*entry)(void*), void* arg);
void os_thread_join(OsThread* thread);

// ---------------------------------------------------------------- shim side

// Pass all-zero to os_connect; only meaningful after it returns Connect::Ok.
struct ClientConn {
    void* pipe;  // Windows
    int fd;      // POSIX
};

enum class Connect { Ok, NoServer, Failed };

// Waits up to `busy_timeout_ms` when a server exists but every worker is busy. On Connect::Ok the
// caller owns `out` and must pass it to os_client_close.
Connect os_connect(OsStr endpoint, u32 busy_timeout_ms, ClientConn* out);
// `attach_stdio` sends this process's stdout and stderr along (POSIX; Windows sends handle values
// in the header instead).
bool os_client_write(ClientConn* conn, Bytes bytes, bool attach_stdio);
bool os_client_read(ClientConn* conn, void* buffer, u64 size);
void os_client_close(ClientConn* conn);

// Windows consoles cannot be written to by a process the server starts, so a console stdout or
// stderr is replaced by a pipe that a small thread in the shim copies to the console.
struct StdioRelay {
    struct Pump {
        void* read;
        void* write;
        void* dest;
        void* thread;
    } pumps[2];
    u32 count;
};

struct ClientInfo {
    OsStr cwd;
    Bytes args;  // see RequestFields::args
    Bytes env;
    u64 stdout_handle;
    u64 stderr_handle;
    u32 priority_class;
};

// Captures what the compiler needs to run as if UBT had started it: working directory, arguments,
// environment, output handles and priority.
void os_client_capture(Arena* arena, int argc, char** argv, ClientInfo* out, StdioRelay* relay);
// Call once no more output can arrive (response received, or before compiling directly).
void os_stdio_relay_finish(StdioRelay* relay);

// Starts the server detached from this process, its console and (where allowed) its job object.
bool os_start_server(Arena* arena, OsStr server_exe, OsStr endpoint);

// Runs the compiler as a plain child that inherits this process's handles. Returns its exit code,
// or -1 with `os_error` set when it could not be started.
i32 os_run_direct(Arena* arena, OsStr compiler, Bytes args, u32* os_error);

// ---------------------------------------------------------------- the frontend route (cc_compile.h)

OsStr os_exe_path(Arena* arena);  // the running executable
OsStr os_cwd(Arena* arena);
bool os_set_cwd(OsStr dir);
// The arguments after the program name, in the form of ClientInfo::args.
Bytes os_args(Arena* arena, int argc, char** argv);
// `args` (ClientInfo::args form) with `first` before them. `first` is ASCII and needs no quoting.
Bytes os_args_prepend(Arena* arena, Bytes args, const char* first);
// The arguments without the first, which must be a plain word (no quotes or spaces), such as a
// flag os_args_prepend added.
Bytes os_args_drop_first(Arena* arena, Bytes args);
// ClientInfo::args form from UTF-8 arguments: on Windows each is quoted as CommandLineToArgvW
// and clang-cl split them (cc_join), on POSIX a NUL-separated list.
Bytes os_args_from_list(Arena* arena, Slice<Str> args);

bool os_file_exists(OsStr path);
bool os_write_file(OsStr path, Bytes bytes);    // creates or truncates
bool os_append_file(OsStr path, Bytes bytes);   // one write at the end, shared with other writers
bool os_replace_file(OsStr from, OsStr to);     // a rename that replaces `to`
void os_delete_file(OsStr path);
void os_make_dir(OsStr path);                   // one level; an existing directory is fine
// An exclusive lock on the file at `path`, created if missing, shared with other processes:
// waits until no other holds it. Held until os_unlock_file, or until the process ends however it
// ends. 0 if the file cannot be opened or locked.
u64 os_lock_file(OsStr path);
void os_unlock_file(u64 lock);
OsStr os_null_device(Arena* arena);
// Whether Unreal Build Accelerator's detours are loaded in this process: UBA runs it, on this
// machine or on a remote agent (docs/distributed-builds.md).
bool os_uba_detours_loaded();

struct OsTime {
    u32 year, month, day, hour, minute, second;  // month 1 to 12
};
OsTime os_local_time();  // POSIX: UTC (test-only platform)

// Seconds since 1970-01-01 UTC as a date and time (H. Hinnant's civil_from_days).
inline OsTime os_time_from_epoch(u64 epoch) {
    u64 secs = epoch % 86400;
    i64 z = static_cast<i64>(epoch / 86400) + 719468;
    i64 era = z / 146097;
    i64 doe = z - era * 146097;
    i64 yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365;
    i64 doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    i64 mp = (5 * doy + 2) / 153;
    i64 day = doy - (153 * mp + 2) / 5 + 1;
    i64 month = mp < 10 ? mp + 3 : mp - 9;
    i64 year = yoe + era * 400 + (month <= 2 ? 1 : 0);
    return {static_cast<u32>(year), static_cast<u32>(month), static_cast<u32>(day), static_cast<u32>(secs / 3600), static_cast<u32>(secs / 60 % 60),
            static_cast<u32>(secs % 60)};
}

// How os_run starts a program. Zero is the default: it inherits this process's stdout and
// stderr and runs until it exits.
struct RunOptions {
    OsStr stdout_path;  // created or truncated; os_null_device() to discard
    OsStr stderr_path;  // the same, or the same path as stdout_path to share the file
    u32 timeout_ms;     // then the program, and what it started, is stopped
    // With timeout_ms: count the processor time of the program and what it started, not the
    // time on the clock, so that a machine running more than it has cores for does not stop a
    // program that is only waiting its turn. The clock still stops it at 4 times timeout_ms, for
    // a program that hangs without working. (Windows; elsewhere the clock, as without it.)
    bool timeout_cpu;
};

struct RunResult {
    bool spawned;
    bool timed_out;
    i32 exit_code;  // -1 unless it ran to an exit
    u32 os_error;   // when not spawned
};

RunResult os_run(Arena* arena, OsStr program, Bytes args, const RunOptions& options);

UC_ASSERT_PLAIN_DATA(OsTime);
UC_ASSERT_PLAIN_DATA(RunOptions);
UC_ASSERT_PLAIN_DATA(RunResult);

// ---------------------------------------------------------------- server side

// Pass all-zero to os_endpoint_open, which fills it in (the POSIX descriptors use -1 for "none",
// so zero is not their empty value). Nothing else may be called on an unopened endpoint.
struct Endpoint {
    OsStr name;
    void* shutdown_event;  // Windows: manual-reset event
    void* job;             // Windows: kill-on-close job that holds every compiler process
    void* first_pipe;      // Windows: the instance that claimed the name
    int listen_fd;         // POSIX
    int wake_fds[2];       // POSIX: closed write end wakes every accept
};

enum class Claim { Ok, AlreadyRunning, Failed };

// Takes ownership of the endpoint name; AlreadyRunning means another server has it. Only after
// Claim::Ok may the endpoint be used, and it must then be passed to os_endpoint_close.
Claim os_endpoint_open(Endpoint* endpoint, OsStr name);
void os_endpoint_shutdown(Endpoint* endpoint);  // thread-safe; wakes every os_accept
void os_endpoint_close(Endpoint* endpoint);

// Pass all-zero to os_worker_init, which fills it in (-1 for the POSIX descriptors). Nothing else
// may be called on it before that.
struct WorkerIo {
    Endpoint* endpoint;
    void* pipe;           // Windows: this worker's pipe instance
    void* io_event;       // Windows: event for reads, writes and connects
    void* monitor_event;  // Windows: event for the disconnect watch during a compile
    void* nul;            // Windows: inheritable handle to NUL for the child's stdin
    int fd;               // POSIX: current connection, -1 when none
    int stdio_fds[2];     // POSIX: the client's stdout and stderr, received with the header; -1 when none
};

bool os_worker_init(WorkerIo* io, Endpoint* endpoint, u32 index);

enum class Accept { Client, Shutdown, Failed };
Accept os_accept(WorkerIo* io);
bool os_read(WorkerIo* io, void* buffer, u64 size);
bool os_write(WorkerIo* io, Bytes bytes);
void os_disconnect(WorkerIo* io);  // makes sure the client got the response, then drops it

struct ChildResult {
    bool spawned;
    bool cancelled;  // the client went away, so the compiler was killed
    i32 exit_code;   // -1 unless the compiler ran to an exit
    u32 os_error;
    u64 child_ns;
    u64 child_cpu_ns;  // user + kernel time of the compiler process; 0 if unknown
};

UC_ASSERT_PLAIN_DATA(OsStr);
UC_ASSERT_PLAIN_DATA(OsThread);
UC_ASSERT_PLAIN_DATA(ClientConn);
UC_ASSERT_PLAIN_DATA(StdioRelay);
UC_ASSERT_PLAIN_DATA(ClientInfo);
UC_ASSERT_PLAIN_DATA(Endpoint);
UC_ASSERT_PLAIN_DATA(WorkerIo);
UC_ASSERT_PLAIN_DATA(ChildResult);

// Runs the request's compiler with the client's working directory, environment, priority and
// stdout/stderr, and waits for it. If the client disconnects first, the compiler is terminated.
ChildResult os_run_child(WorkerIo* io, Arena* arena, const Request& request);

}  // namespace uc::ucc
