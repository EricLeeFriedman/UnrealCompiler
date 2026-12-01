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
    const os_char* ptr = nullptr;
    u32 len = 0;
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
    void* handle = nullptr;
    u64 id = 0;
};
bool os_thread_start(OsThread* thread, void (*entry)(void*), void* arg);
void os_thread_join(OsThread* thread);

// ---------------------------------------------------------------- shim side

struct ClientConn {
    void* pipe = nullptr;
    int fd = -1;
};

enum class Connect { Ok, NoServer, Failed };

// Waits up to `busy_timeout_ms` when a server exists but every worker is busy.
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
        void* read = nullptr;
        void* write = nullptr;
        void* dest = nullptr;
        void* thread = nullptr;
    } pumps[2];
    u32 count = 0;
};

struct ClientInfo {
    OsStr cwd;
    Bytes args;  // see RequestFields::args
    Bytes env;
    u64 stdout_handle = 0;
    u64 stderr_handle = 0;
    u32 priority_class = 0;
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

struct Endpoint {
    OsStr name;
    void* shutdown_event = nullptr;  // Windows: manual-reset event
    void* job = nullptr;             // Windows: kill-on-close job that holds every compiler process
    void* first_pipe = nullptr;      // Windows: the instance that claimed the name
    int listen_fd = -1;              // POSIX
    int wake_fds[2] = {-1, -1};      // POSIX: closed write end wakes every accept
};

enum class Claim { Ok, AlreadyRunning, Failed };

// Takes ownership of the endpoint name; AlreadyRunning means another server has it.
Claim os_endpoint_open(Endpoint* endpoint, OsStr name);
void os_endpoint_shutdown(Endpoint* endpoint);  // thread-safe; wakes every os_accept
void os_endpoint_close(Endpoint* endpoint);

struct WorkerIo {
    Endpoint* endpoint = nullptr;
    void* pipe = nullptr;           // Windows: this worker's pipe instance
    void* io_event = nullptr;       // Windows: event for reads, writes and connects
    void* monitor_event = nullptr;  // Windows: event for the disconnect watch during a compile
    void* nul = nullptr;            // Windows: inheritable handle to NUL for the child's stdin
    int fd = -1;                    // POSIX: current connection
    int stdio_fds[2] = {-1, -1};    // POSIX: the client's stdout and stderr, received with the header
};

bool os_worker_init(WorkerIo* io, Endpoint* endpoint, u32 index);

enum class Accept { Client, Shutdown, Failed };
Accept os_accept(WorkerIo* io);
bool os_read(WorkerIo* io, void* buffer, u64 size);
bool os_write(WorkerIo* io, Bytes bytes);
void os_disconnect(WorkerIo* io);  // makes sure the client got the response, then drops it

struct ChildResult {
    bool spawned = false;
    bool cancelled = false;  // the client went away, so the compiler was killed
    i32 exit_code = -1;
    u32 os_error = 0;
    u64 child_ns = 0;
};

// Runs the request's compiler with the client's working directory, environment, priority and
// stdout/stderr, and waits for it. If the client disconnects first, the compiler is terminated.
ChildResult os_run_child(WorkerIo* io, Arena* arena, const Request& request);

}  // namespace uc::ucc
