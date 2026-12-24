// POSIX platform layer. Test-only: it lets the server and shim run end to end on Linux CI.
#ifndef _WIN32

#include "base/atomic.h"
#include "base/heap_guard.h"
#include "server/os.h"

#include <cerrno>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fcntl.h>
#include <initializer_list>
#include <poll.h>
#include <pthread.h>
#include <signal.h>
#include <spawn.h>
#include <sys/file.h>
#include <sys/resource.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/un.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

extern char** environ;

namespace uc::ucc {

// ---------------------------------------------------------------- common

u64 os_now_ns() {
    timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return static_cast<u64>(ts.tv_sec) * 1000000000ull + static_cast<u64>(ts.tv_nsec);
}

u32 os_cpu_count() {
    long n = sysconf(_SC_NPROCESSORS_ONLN);
    return n > 0 ? static_cast<u32>(n) : 1;
}

u32 os_pid() { return static_cast<u32>(getpid()); }

void os_sleep_ms(u32 ms) {
    timespec ts = {static_cast<time_t>(ms / 1000), static_cast<long>(ms % 1000) * 1000000l};
    nanosleep(&ts, nullptr);
}

void os_exit(i32 code) { _exit(code); }

OsStr os_from_utf8(Arena* arena, Bytes utf8) {
    char* out = push_array<char>(arena, utf8.size + 1);
    if (utf8.size) memcpy(out, utf8.data, utf8.size);
    out[utf8.size] = 0;
    return {out, static_cast<u32>(utf8.size)};
}

OsStr os_from_cstr(Arena* arena, const char* text) {
    return os_from_utf8(arena, {reinterpret_cast<const u8*>(text), strlen(text)});
}

const char* os_to_utf8(Arena*, OsStr text) { return text.ptr ? text.ptr : ""; }

OsStr os_getenv(Arena* arena, const char* name) {
    const char* value = getenv(name);
    return value ? os_from_cstr(arena, value) : OsStr{};
}

OsStr os_default_endpoint(Arena* arena) {
    char* out = push_array<char>(arena, 64);
    int n = snprintf(out, 64, "/tmp/ucc-v%u-%u.sock", static_cast<unsigned>(kProtocolVersion),
                     static_cast<unsigned>(getuid()));
    return {out, static_cast<u32>(n)};
}

OsStr os_exe_dir(Arena* arena) {
    char* out = push_array<char>(arena, 4096);
    ssize_t n = readlink("/proc/self/exe", out, 4095);
    if (n <= 0) return {};
    while (n > 0 && out[n - 1] != '/') --n;
    if (n > 1) --n;
    out[n] = 0;
    return {out, static_cast<u32>(n)};
}

OsStr os_path_join(Arena* arena, OsStr dir, const char* leaf) {
    u64 leaf_len = strlen(leaf);
    char* out = push_array<char>(arena, dir.len + 1 + leaf_len + 1);
    memcpy(out, dir.ptr, dir.len);
    out[dir.len] = '/';
    memcpy(out + dir.len + 1, leaf, leaf_len + 1);
    return {out, static_cast<u32>(dir.len + 1 + leaf_len)};
}

bool os_read_file(Arena* arena, OsStr path, Bytes* out, u64 limit) {
    if (limit == 0) limit = 1 << 20;
    int fd = open(path.ptr, O_RDONLY | O_CLOEXEC);
    if (fd < 0) return false;
    struct stat st;
    if (fstat(fd, &st) != 0 || st.st_size < 0 || static_cast<u64>(st.st_size) > limit) {
        close(fd);
        return false;
    }
    u64 size = static_cast<u64>(st.st_size);
    u8* data = push_array<u8>(arena, size + 1);
    u64 got = 0;
    while (got < size) {
        ssize_t n = read(fd, data + got, size - got);
        if (n <= 0) break;
        got += static_cast<u64>(n);
    }
    close(fd);
    *out = {data, got};
    return got == size;
}

static void write_fd(int fd, Bytes text) {
    while (text.size) {
        ssize_t n = write(fd, text.data, text.size);
        if (n <= 0) return;
        text.data += n;
        text.size -= static_cast<u64>(n);
    }
}

void os_write_stdout(Bytes text) { write_fd(1, text); }
void os_write_stderr(Bytes text) { write_fd(2, text); }

bool os_read_stdin(void* buffer, u64 size) {
    u8* at = static_cast<u8*>(buffer);
    while (size) {
        ssize_t n = read(0, at, size);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) return false;
        at += n;
        size -= static_cast<u64>(n);
    }
    return true;
}

u64 os_cpu_ns() {
    u64 total = 0;
    for (int who : {RUSAGE_SELF, RUSAGE_CHILDREN}) {
        rusage usage = {};
        if (getrusage(who, &usage) != 0) continue;
        for (const timeval& t : {usage.ru_utime, usage.ru_stime}) total += static_cast<u64>(t.tv_sec) * 1000000000ull + static_cast<u64>(t.tv_usec) * 1000ull;
    }
    return total;
}

struct ThreadStart {
    void (*entry)(void*);
    void* arg;
    u32 running;  // atomic: the new thread has reached its own code
};
static ThreadStart g_thread_starts[1024];
static u32 g_thread_start_count;

static void* thread_thunk(void* p) {
    ThreadStart* start = static_cast<ThreadStart*>(p);
    atomic_store(&start->running, 1u);
    atomic_notify_all(&start->running);
    start->entry(start->arg);
    return nullptr;
}

bool os_thread_start(OsThread* thread, void (*entry)(void*), void* arg) {
    if (g_thread_start_count == 1024) return false;
    ThreadStart* start = &g_thread_starts[g_thread_start_count++];  // only called from main at startup
    *start = {entry, arg};
    pthread_t t;
    if (pthread_create(&t, nullptr, thread_thunk, start) != 0) return false;
    // A thread's start-up in the runtime (a sanitizer's bookkeeping, the C runtime's per-thread
    // data) may allocate. Waiting it out here lets a caller seal the heap as soon as this returns.
    while (atomic_load(&start->running) == 0) atomic_wait(&start->running, 0u);
    thread->id = static_cast<u64>(t);
    thread->handle = thread;
    return true;
}

void os_thread_join(OsThread* thread) {
    if (thread->handle) pthread_join(static_cast<pthread_t>(thread->id), nullptr);
    thread->handle = nullptr;
}

// ---------------------------------------------------------------- shim side

static bool make_address(const char* path, sockaddr_un* addr) {
    memset(addr, 0, sizeof(*addr));
    addr->sun_family = AF_UNIX;
    if (strlen(path) >= sizeof(addr->sun_path)) return false;
    strcpy(addr->sun_path, path);
    return true;
}

Connect os_connect(OsStr endpoint, u32, ClientConn* out) {
    out->fd = -1;
    sockaddr_un addr;
    if (!make_address(endpoint.ptr, &addr)) return Connect::Failed;
    int fd = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
    if (fd < 0) return Connect::Failed;
    if (connect(fd, reinterpret_cast<sockaddr*>(&addr), sizeof(addr)) != 0) {
        int e = errno;
        close(fd);
        return (e == ENOENT || e == ECONNREFUSED) ? Connect::NoServer : Connect::Failed;
    }
    out->fd = fd;
    return Connect::Ok;
}

bool os_client_write(ClientConn* conn, Bytes bytes, bool attach_stdio) {
    bool first = true;
    while (bytes.size) {
        iovec iov = {const_cast<u8*>(bytes.data), bytes.size};
        msghdr msg = {};
        msg.msg_iov = &iov;
        msg.msg_iovlen = 1;
        alignas(cmsghdr) char control[CMSG_SPACE(sizeof(int) * 2)];
        if (first && attach_stdio) {
            memset(control, 0, sizeof(control));
            msg.msg_control = control;
            msg.msg_controllen = sizeof(control);
            cmsghdr* c = CMSG_FIRSTHDR(&msg);
            c->cmsg_level = SOL_SOCKET;
            c->cmsg_type = SCM_RIGHTS;
            c->cmsg_len = CMSG_LEN(sizeof(int) * 2);
            int fds[2] = {1, 2};
            memcpy(CMSG_DATA(c), fds, sizeof(fds));
        }
        ssize_t n = sendmsg(conn->fd, &msg, MSG_NOSIGNAL);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) return false;
        first = false;
        bytes.data += n;
        bytes.size -= static_cast<u64>(n);
    }
    return true;
}

bool os_client_read(ClientConn* conn, void* buffer, u64 size) {
    u8* at = static_cast<u8*>(buffer);
    while (size) {
        ssize_t n = read(conn->fd, at, size);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) return false;
        at += n;
        size -= static_cast<u64>(n);
    }
    return true;
}

void os_client_close(ClientConn* conn) {
    if (conn->fd >= 0) close(conn->fd);
    conn->fd = -1;
}

static Bytes join_nul_separated(Arena* arena, char** list, int count) {
    u64 total = 0;
    for (int i = 0; i < count; ++i) total += strlen(list[i]) + 1;
    char* out = push_array<char>(arena, total + 1);
    char* at = out;
    for (int i = 0; i < count; ++i) {
        u64 n = strlen(list[i]) + 1;
        memcpy(at, list[i], n);
        at += n;
    }
    return {reinterpret_cast<const u8*>(out), total};
}

void os_client_capture(Arena* arena, int argc, char** argv, ClientInfo* out, StdioRelay*) {
    char* cwd = push_array<char>(arena, 4096);
    if (!getcwd(cwd, 4096)) cwd[0] = 0;
    out->cwd = {cwd, static_cast<u32>(strlen(cwd))};
    out->args = join_nul_separated(arena, argv + 1, argc > 1 ? argc - 1 : 0);
    int env_count = 0;
    while (environ[env_count]) ++env_count;
    out->env = join_nul_separated(arena, environ, env_count);
}

void os_stdio_relay_finish(StdioRelay*) {}

bool os_start_server(Arena*, OsStr server_exe, OsStr endpoint) {
    // The child inherits the allowance. A sanitizer runtime allocates in a forked child.
    heap_allow_begin("fork: the runtime may allocate in the child before exec");
    pid_t pid = fork();
    if (pid != 0) heap_allow_end();  // the parent; the child keeps it until exec or _exit
    if (pid < 0) return false;
    if (pid == 0) {
        // Detach fully: new session, no inherited stdio, reparented to init by the second fork.
        setsid();
        if (fork() != 0) _exit(0);
        int devnull = open("/dev/null", O_RDWR);
        if (devnull >= 0) {
            dup2(devnull, 0);
            dup2(devnull, 1);
            dup2(devnull, 2);
        }
        for (int fd = 3; fd < 256; ++fd) close(fd);
        execl(server_exe.ptr, server_exe.ptr, "--endpoint", endpoint.ptr, static_cast<char*>(nullptr));
        _exit(127);
    }
    int status = 0;
    waitpid(pid, &status, 0);
    return true;
}

// Splits a NUL-separated list into a NULL-terminated pointer array, with `lead` first if given.
static char** split_nul_separated(Arena* arena, Bytes list, const char* lead) {
    u64 count = 0;
    for (u64 i = 0; i < list.size; ++i)
        if (list.data[i] == 0) ++count;
    char** out = push_array<char*>(arena, count + 2);
    u64 n = 0;
    if (lead) out[n++] = const_cast<char*>(lead);
    const char* at = reinterpret_cast<const char*>(list.data);
    const char* end = at + list.size;
    while (at < end) {
        out[n++] = const_cast<char*>(at);
        at += strlen(at) + 1;
    }
    out[n] = nullptr;
    return out;
}

static i32 exit_code_from_status(int status) {
    if (WIFEXITED(status)) return WEXITSTATUS(status);
    if (WIFSIGNALED(status)) return 128 + WTERMSIG(status);
    return -1;
}

i32 os_run_direct(Arena* arena, OsStr compiler, Bytes args, u32* os_error) {
    char** argv = split_nul_separated(arena, args, compiler.ptr);
    pid_t pid = 0;
    int rc = posix_spawn(&pid, compiler.ptr, nullptr, nullptr, argv, environ);
    if (rc != 0) {
        *os_error = static_cast<u32>(rc);
        return -1;
    }
    int status = 0;
    while (waitpid(pid, &status, 0) < 0 && errno == EINTR) {}
    return exit_code_from_status(status);
}

// ---------------------------------------------------------------- the frontend route

OsStr os_exe_path(Arena* arena) {
    char* out = push_array<char>(arena, 4096);
    ssize_t n = readlink("/proc/self/exe", out, 4095);
    if (n <= 0) return {};
    out[n] = 0;
    return {out, static_cast<u32>(n)};
}

OsStr os_cwd(Arena* arena) {
    char* cwd = push_array<char>(arena, 4096);
    if (!getcwd(cwd, 4096)) cwd[0] = 0;
    return {cwd, static_cast<u32>(strlen(cwd))};
}

bool os_set_cwd(OsStr dir) { return chdir(dir.ptr) == 0; }

Bytes os_args(Arena* arena, int argc, char** argv) { return join_nul_separated(arena, argv + 1, argc > 1 ? argc - 1 : 0); }

Bytes os_args_prepend(Arena* arena, Bytes args, const char* first) {
    u64 first_size = strlen(first) + 1;
    u8* out = push_array<u8>(arena, first_size + args.size + 1);
    memcpy(out, first, first_size);
    if (args.size) memcpy(out + first_size, args.data, args.size);
    return {out, first_size + args.size};
}

Bytes os_args_drop_first(Arena*, Bytes args) {
    const void* end = memchr(args.data, 0, args.size);
    if (end == nullptr) return {};
    u64 skip = static_cast<u64>(static_cast<const u8*>(end) - args.data) + 1;
    return {args.data + skip, args.size - skip};
}

Bytes os_args_from_list(Arena* arena, Slice<Str> args) {
    u64 total = 0;
    for (Str a : args) total += a.len + 1;
    u8* out = push_array<u8>(arena, total + 1);
    u64 n = 0;
    for (Str a : args) {
        if (a.len) memcpy(out + n, a.data, a.len);
        n += a.len;
        out[n++] = 0;
    }
    return {out, total};
}

bool os_file_exists(OsStr path) { return access(path.ptr, F_OK) == 0; }

static bool write_all(int fd, Bytes bytes) {
    while (bytes.size) {
        ssize_t n = write(fd, bytes.data, bytes.size);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) return false;
        bytes.data += n;
        bytes.size -= static_cast<u64>(n);
    }
    return true;
}

static bool write_with(OsStr path, Bytes bytes, int flags) {
    int fd = open(path.ptr, flags | O_WRONLY | O_CREAT | O_CLOEXEC, 0644);
    if (fd < 0) return false;
    bool ok = write_all(fd, bytes);
    return close(fd) == 0 && ok;
}

bool os_write_file(OsStr path, Bytes bytes) { return write_with(path, bytes, O_TRUNC); }
bool os_append_file(OsStr path, Bytes bytes) { return write_with(path, bytes, O_APPEND); }
bool os_replace_file(OsStr from, OsStr to) { return rename(from.ptr, to.ptr) == 0; }
void os_delete_file(OsStr path) { unlink(path.ptr); }
void os_make_dir(OsStr path) { mkdir(path.ptr, 0755); }

u64 os_lock_file(OsStr path) {
    int fd = open(path.ptr, O_RDWR | O_CREAT | O_CLOEXEC, 0644);
    if (fd < 0) return 0;
    int r = 0;
    do r = flock(fd, LOCK_EX);
    while (r != 0 && errno == EINTR);
    if (r != 0) {
        close(fd);
        return 0;
    }
    return static_cast<u64>(fd) + 1;
}

void os_unlock_file(u64 lock) {
    if (lock != 0) close(static_cast<int>(lock - 1));
}
OsStr os_null_device(Arena* arena) { return os_from_cstr(arena, "/dev/null"); }
// The product runs under UBA on Windows only (UCC_UBA=1 stands in for it in tests).
bool os_uba_detours_loaded() { return false; }

// (localtime_r and gmtime_r read the time zone files, which allocates.)
OsTime os_local_time() { return os_time_from_epoch(static_cast<u64>(time(nullptr))); }

RunResult os_run(Arena* arena, OsStr program, Bytes args, const RunOptions& options) {
    RunResult result = {};
    result.exit_code = -1;
    char** argv = split_nul_separated(arena, args, program.ptr);
    // fork and exec rather than posix_spawn, whose file actions allocate.
    heap_allow_begin("fork: the runtime may allocate in the child before exec");
    pid_t pid = fork();
    if (pid != 0) heap_allow_end();  // the parent; the child keeps it until exec or _exit
    if (pid < 0) {
        result.os_error = static_cast<u32>(errno);
        return result;
    }
    if (pid == 0) {
        setpgid(0, 0);  // a group of its own, so that a timeout stops what it started too
        int out = -1;
        if (options.stdout_path.len) {
            out = open(options.stdout_path.ptr, O_WRONLY | O_CREAT | O_TRUNC, 0644);
            if (out < 0) _exit(127);
            dup2(out, 1);
        }
        if (options.stderr_path.len) {
            bool same = options.stdout_path.len && strcmp(options.stdout_path.ptr, options.stderr_path.ptr) == 0;
            int err = same ? out : open(options.stderr_path.ptr, O_WRONLY | O_CREAT | O_TRUNC, 0644);
            if (err < 0) _exit(127);
            dup2(err, 2);
        }
        execv(program.ptr, argv);
        _exit(127);
    }
    result.spawned = true;
    u64 deadline = options.timeout_ms ? os_now_ns() + static_cast<u64>(options.timeout_ms) * 1000000ull : 0;
    int status = 0;
    for (;;) {
        pid_t done = waitpid(pid, &status, deadline ? WNOHANG : 0);
        if (done == pid) break;
        if (done < 0 && errno != EINTR) return result;
        if (deadline && os_now_ns() >= deadline) {
            kill(-pid, SIGKILL);
            kill(pid, SIGKILL);
            while (waitpid(pid, &status, 0) < 0 && errno == EINTR) {}
            result.timed_out = true;
            return result;
        }
        if (deadline) os_sleep_ms(5);
    }
    result.exit_code = exit_code_from_status(status);
    return result;
}

// ---------------------------------------------------------------- server side

Claim os_endpoint_open(Endpoint* endpoint, OsStr name) {
    signal(SIGPIPE, SIG_IGN);
    endpoint->name = name;
    endpoint->listen_fd = -1;
    endpoint->wake_fds[0] = -1;
    endpoint->wake_fds[1] = -1;
    sockaddr_un addr;
    if (!make_address(name.ptr, &addr)) return Claim::Failed;

    // A leftover socket file from a dead server refuses connections; a live one accepts.
    ClientConn probe = {};
    Connect state = os_connect(name, 0, &probe);
    if (state == Connect::Ok) {
        os_client_close(&probe);
        return Claim::AlreadyRunning;
    }
    unlink(name.ptr);

    int fd = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
    if (fd < 0) return Claim::Failed;
    if (bind(fd, reinterpret_cast<sockaddr*>(&addr), sizeof(addr)) != 0) {
        int e = errno;
        close(fd);
        return e == EADDRINUSE ? Claim::AlreadyRunning : Claim::Failed;
    }
    chmod(name.ptr, 0600);
    if (listen(fd, 512) != 0 || pipe2(endpoint->wake_fds, O_CLOEXEC) != 0) {
        close(fd);
        return Claim::Failed;
    }
    endpoint->listen_fd = fd;
    return Claim::Ok;
}

void os_endpoint_shutdown(Endpoint* endpoint) {
    // One byte is enough: nobody reads it, so every poll() on the read end stays readable.
    char byte = 1;
    ssize_t ignored = write(endpoint->wake_fds[1], &byte, 1);
    (void)ignored;
}

void os_endpoint_close(Endpoint* endpoint) {
    if (endpoint->listen_fd >= 0) {
        close(endpoint->listen_fd);
        unlink(endpoint->name.ptr);
    }
    endpoint->listen_fd = -1;
}

bool os_worker_init(WorkerIo* io, Endpoint* endpoint, u32) {
    io->endpoint = endpoint;
    io->fd = -1;
    io->stdio_fds[0] = -1;
    io->stdio_fds[1] = -1;
    return true;
}

Accept os_accept(WorkerIo* io) {
    for (;;) {
        pollfd fds[2] = {{io->endpoint->wake_fds[0], POLLIN, 0}, {io->endpoint->listen_fd, POLLIN, 0}};
        int rc = poll(fds, 2, -1);
        if (rc < 0) {
            if (errno == EINTR) continue;
            return Accept::Failed;
        }
        if (fds[0].revents) return Accept::Shutdown;
        int fd = accept4(io->endpoint->listen_fd, nullptr, nullptr, SOCK_CLOEXEC | SOCK_NONBLOCK);
        if (fd < 0) {
            if (errno == EAGAIN || errno == EINTR || errno == ECONNABORTED) continue;  // another worker won
            return Accept::Failed;
        }
        fcntl(fd, F_SETFL, fcntl(fd, F_GETFL) & ~O_NONBLOCK);
        io->fd = fd;
        return Accept::Client;
    }
}

bool os_read(WorkerIo* io, void* buffer, u64 size) {
    u8* at = static_cast<u8*>(buffer);
    while (size) {
        iovec iov = {at, size};
        msghdr msg = {};
        msg.msg_iov = &iov;
        msg.msg_iovlen = 1;
        alignas(cmsghdr) char control[CMSG_SPACE(sizeof(int) * 2)];
        msg.msg_control = control;
        msg.msg_controllen = sizeof(control);
        ssize_t n = recvmsg(io->fd, &msg, MSG_CMSG_CLOEXEC);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) return false;
        for (cmsghdr* c = CMSG_FIRSTHDR(&msg); c; c = CMSG_NXTHDR(&msg, c)) {
            if (c->cmsg_level != SOL_SOCKET || c->cmsg_type != SCM_RIGHTS) continue;
            u64 count = (c->cmsg_len - CMSG_LEN(0)) / sizeof(int);
            int fds[2] = {-1, -1};
            memcpy(fds, CMSG_DATA(c), sizeof(int) * (count < 2 ? count : 2));
            for (int i = 0; i < 2; ++i) {
                if (io->stdio_fds[i] >= 0) close(io->stdio_fds[i]);
                io->stdio_fds[i] = fds[i];
            }
        }
        at += n;
        size -= static_cast<u64>(n);
    }
    return true;
}

bool os_write(WorkerIo* io, Bytes bytes) {
    while (bytes.size) {
        ssize_t n = send(io->fd, bytes.data, bytes.size, MSG_NOSIGNAL);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) return false;
        bytes.data += n;
        bytes.size -= static_cast<u64>(n);
    }
    return true;
}

static void close_stdio(WorkerIo* io) {
    for (int i = 0; i < 2; ++i) {
        if (io->stdio_fds[i] >= 0) close(io->stdio_fds[i]);
        io->stdio_fds[i] = -1;
    }
}

void os_disconnect(WorkerIo* io) {
    close_stdio(io);
    if (io->fd >= 0) close(io->fd);
    io->fd = -1;
}

ChildResult os_run_child(WorkerIo* io, Arena* arena, const Request& request) {
    ChildResult result = {};
    result.exit_code = -1;
    const char* compiler = reinterpret_cast<const char*>(request.compiler.data);
    const char* cwd = reinterpret_cast<const char*>(request.cwd.data);
    char** argv = split_nul_separated(arena, request.args, compiler);
    char** envp = split_nul_separated(arena, request.env, nullptr);

    int devnull = open("/dev/null", O_RDWR | O_CLOEXEC);
    int out = io->stdio_fds[0] >= 0 ? io->stdio_fds[0] : devnull;
    int err = io->stdio_fds[1] >= 0 ? io->stdio_fds[1] : devnull;

    pid_t pid = 0;
    int rc;
    u64 started = os_now_ns();
    {
        heap_allow_begin("posix_spawn file actions allocate in glibc");
        posix_spawn_file_actions_t actions;
        posix_spawn_file_actions_init(&actions);
        posix_spawn_file_actions_adddup2(&actions, devnull, 0);
        posix_spawn_file_actions_adddup2(&actions, out, 1);
        posix_spawn_file_actions_adddup2(&actions, err, 2);
        posix_spawn_file_actions_addchdir_np(&actions, cwd);
        rc = posix_spawn(&pid, compiler, &actions, nullptr, argv, envp);
        posix_spawn_file_actions_destroy(&actions);
        heap_allow_end();
    }
    if (devnull >= 0) close(devnull);
    close_stdio(io);  // the child holds its own copies; ours must not keep the client's pipes open
    if (rc != 0) {
        result.os_error = static_cast<u32>(rc);
        return result;
    }
    result.spawned = true;

    // Wait for the child, or for the client to hang up.
    int pidfd = static_cast<int>(syscall(SYS_pidfd_open, pid, 0));
    for (;;) {
        pollfd fds[2] = {{pidfd, POLLIN, 0}, {io->fd, POLLIN | POLLRDHUP, 0}};
        int n = poll(fds, pidfd >= 0 ? 2 : 0, pidfd >= 0 ? -1 : 0);
        if (n < 0 && errno == EINTR) continue;
        if (pidfd >= 0 && !fds[0].revents && fds[1].revents) {
            result.cancelled = true;
            kill(pid, SIGKILL);
        }
        break;
    }
    if (pidfd >= 0) close(pidfd);
    int status = 0;
    rusage usage = {};
    while (wait4(pid, &status, 0, &usage) < 0 && errno == EINTR) {}
    result.child_ns = os_now_ns() - started;
    result.child_cpu_ns = (static_cast<u64>(usage.ru_utime.tv_sec) + static_cast<u64>(usage.ru_stime.tv_sec)) *
                              1000000000ull +
                          (static_cast<u64>(usage.ru_utime.tv_usec) + static_cast<u64>(usage.ru_stime.tv_usec)) * 1000ull;
    result.exit_code = exit_code_from_status(status);
    return result;
}

}  // namespace uc::ucc

#endif  // !_WIN32
