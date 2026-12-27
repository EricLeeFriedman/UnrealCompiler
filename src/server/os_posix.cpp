// POSIX platform layer. Test-only: it lets the shim run end to end on Linux CI.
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
#include <pthread.h>
#include <signal.h>
#include <spawn.h>
#include <sys/file.h>
#include <sys/resource.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

extern char** environ;

namespace uc::jcc {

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
    char old[64];
    if (!value && os_old_env_name(name, old)) value = getenv(old);
    return value ? os_from_cstr(arena, value) : OsStr{};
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

// ---------------------------------------------------------------- the driver shim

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

// Splits a NUL-separated list into a NULL-terminated pointer array, with `lead` first.
static char** split_nul_separated(Arena* arena, Bytes list, const char* lead) {
    u64 count = 0;
    for (u64 i = 0; i < list.size; ++i)
        if (list.data[i] == 0) ++count;
    char** out = push_array<char*>(arena, count + 2);
    u64 n = 0;
    out[n++] = const_cast<char*>(lead);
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
// The product runs under UBA on Windows only (JCC_UBA=1 stands in for it in tests).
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

}  // namespace uc::jcc

#endif  // !_WIN32
