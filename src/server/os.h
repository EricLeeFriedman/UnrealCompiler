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
bool os_read_file(Arena* arena, OsStr path, Bytes* out);
void os_sleep_ms(u32 ms);
[[noreturn]] void os_exit(i32 code);
void os_write_stdout(Bytes text);
void os_write_stderr(Bytes text);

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
