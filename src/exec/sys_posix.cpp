// POSIX side of exec/sys.h. Linux is where CI runs ucc-build's tests; it is not a product
// target.
#ifndef _WIN32

#ifndef _GNU_SOURCE
#define _GNU_SOURCE  // pipe2, posix_spawn_file_actions_addchdir_np, wait4
#endif

#include "base/heap_guard.h"
#include "exec/cmdline.h"
#include "exec/sys.h"
#include "server/os.h"
#include "server/worker.h"

#include <cerrno>
#include <dlfcn.h>
#include <cstdlib>
#include <cstring>
#include <fcntl.h>
#include <poll.h>
#include <pthread.h>
#include <signal.h>
#include <spawn.h>
#include <sys/resource.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <sys/wait.h>
#include <unistd.h>

extern char** environ;

namespace uc::exec {

// ---------------------------------------------------------------- files and environment

bool file_read(Arena* arena, Str path, Str* out) {
    Temp temp = temp_begin(arena);
    int fd = open(push_str(arena, path).data, O_RDONLY | O_CLOEXEC);
    temp_end(temp);
    if (fd < 0) return false;
    struct stat info = {};
    if (fstat(fd, &info) != 0 || info.st_size < 0) {
        close(fd);
        return false;
    }
    u64 want = static_cast<u64>(info.st_size);
    char* data = push_array<char>(arena, want + 1);
    u64 got = 0;
    while (got < want) {
        ssize_t n = read(fd, data + got, want - got);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) break;
        got += static_cast<u64>(n);
    }
    close(fd);
    data[got] = '\0';
    *out = Str{data, got};
    return got == want;
}

bool file_size(Arena* scratch, Str path, u64* size) {
    Temp temp = temp_begin(scratch);
    struct stat info = {};
    bool ok = stat(push_str(scratch, path).data, &info) == 0 && info.st_size >= 0;
    temp_end(temp);
    if (ok) *size = static_cast<u64>(info.st_size);
    return ok;
}

bool file_write(Arena* scratch, Str path, Str data) {
    Temp temp = temp_begin(scratch);
    int fd = open(push_str(scratch, path).data, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0644);
    temp_end(temp);
    if (fd < 0) return false;
    u64 done = 0;
    while (done < data.len) {
        ssize_t n = write(fd, data.data + done, data.len - done);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) break;
        done += static_cast<u64>(n);
    }
    close(fd);
    return done == data.len;
}

bool file_delete(Arena* scratch, Str path) {
    Temp temp = temp_begin(scratch);
    bool gone = unlink(push_str(scratch, path).data) == 0 || errno == ENOENT;
    temp_end(temp);
    return gone;
}

bool file_touch(Arena* scratch, Str path) {
    Temp temp = temp_begin(scratch);
    bool ok = utimes(push_str(scratch, path).data, nullptr) == 0;
    temp_end(temp);
    return ok;
}

u64 file_time(Arena* scratch, Str path) {
    Temp temp = temp_begin(scratch);
    struct stat info = {};
    bool ok = stat(push_str(scratch, path).data, &info) == 0;
    temp_end(temp);
    return ok ? static_cast<u64>(info.st_mtim.tv_sec) * 1000000000 + static_cast<u64>(info.st_mtim.tv_nsec) : 0;
}

u64 file_clock() {
    timespec now = {};
    clock_gettime(CLOCK_REALTIME, &now);
    return static_cast<u64>(now.tv_sec) * 1000000000 + static_cast<u64>(now.tv_nsec);
}

Str program_find(Arena* arena, Str name) {
    for (u64 i = 0; i < name.len; ++i) {
        if (name.data[i] == '/') return name;
    }
    const char* path = getenv("PATH");
    while (path && *path) {
        const char* end = strchrnul(path, ':');
        u64 len = static_cast<u64>(end - path);
        char* full = push_array<char>(arena, len + name.len + 2);
        std::memcpy(full, path, len);
        full[len] = '/';
        std::memcpy(full + len + 1, name.data, name.len);
        full[len + 1 + name.len] = 0;
        if (access(full, X_OK) == 0) return Str{full, len + 1 + name.len};
        path = *end ? end + 1 : end;
    }
    return name;
}

// Creates one directory whose parent exists. `*no_parent` reports that the parent does not.
static bool make_dir(Arena* scratch, Str path, bool* no_parent) {
    Temp temp = temp_begin(scratch);
    bool there = mkdir(push_str(scratch, path).data, 0777) == 0;
    int error = there ? 0 : errno;
    temp_end(temp);
    *no_parent = error == ENOENT;
    return there || error == EEXIST;
}

bool dir_create(Arena* scratch, Str path) {
    bool no_parent = false;
    if (make_dir(scratch, path, &no_parent)) return true;
    if (!no_parent) return false;
    // Each parent in turn, outermost first. The ones that exist fail harmlessly.
    for (u64 i = 1; i < path.len; ++i) {
        if (path.data[i] == '/') make_dir(scratch, Str{path.data, i}, &no_parent);
    }
    return make_dir(scratch, path, &no_parent);
}

void keep_system_awake() {}  // Windows only: the product's builds run there

static u32 g_parent;

static void watch_parent(void*) {
    while (kill(static_cast<pid_t>(g_parent), 0) == 0 || errno != ESRCH) ucc::os_sleep_ms(100);
    ucc::os_exit(1);
}

void end_with_process(u32 pid) {
    g_parent = pid;
    ucc::OsThread thread = {};
    ucc::os_thread_start(&thread, watch_parent, nullptr);
}

bool env_set(Arena* scratch, Str name, Str value) {
    Temp temp = temp_begin(scratch);
    heap_allow_begin("setenv copies the variable; startup only");
    bool ok = setenv(push_str(scratch, name).data, push_str(scratch, value).data, 1) == 0;
    heap_allow_end();
    temp_end(temp);
    return ok;
}

Str temp_dir(Arena* arena) {
    const char* dir = getenv("TMPDIR");
    Str text = str_from_cstr(dir && dir[0] ? dir : "/tmp");
    while (text.len > 1 && text.data[text.len - 1] == '/') --text.len;
    return push_str(arena, text);
}

i64 stdin_read(void* buffer, u32 size) {
    for (;;) {
        ssize_t got = read(0, buffer, size);
        if (got >= 0 || errno != EINTR) return got;
    }
}

void* library_load(Arena* scratch, Str path) {
    Temp temp = temp_begin(scratch);
    heap_allow_begin("dlopen allocates");
    void* library = dlopen(push_str(scratch, path).data, RTLD_NOW | RTLD_LOCAL);
    heap_allow_end();
    temp_end(temp);
    return library;
}

void* library_symbol(void* library, const char* name) { return dlsym(library, name); }

Str program_data_dir(Arena*) { return {}; }

Slice<Str> program_args(Arena* arena, int argc, char** argv) {
    u64 count = argc > 1 ? static_cast<u64>(argc - 1) : 0;
    Str* args = push_array<Str>(arena, count ? count : 1);
    for (u64 i = 0; i < count; ++i) args[i] = str_from_cstr(argv[i + 1]);
    return Slice<Str>{args, count};
}

// Physical cores are left unknown here: these platforms are for development
// (docs/developing-on-linux.md),
// and one job per logical core is what ucc-build has always run on them.
CpuCores cpu_cores() { return CpuCores{0, ucc::os_cpu_count()}; }

u64 physical_memory_bytes() {
    long pages = sysconf(_SC_PHYS_PAGES);
    long page_size = sysconf(_SC_PAGE_SIZE);
    return pages > 0 && page_size > 0 ? static_cast<u64>(pages) * static_cast<u64>(page_size) : 0;
}

// ---------------------------------------------------------------- locking

static_assert(sizeof(pthread_mutex_t) <= sizeof(Lock) && sizeof(pthread_cond_t) <= sizeof(Cond));
static pthread_mutex_t* native(Lock* lock) { return reinterpret_cast<pthread_mutex_t*>(lock->storage); }
static pthread_cond_t* native(Cond* cond) { return reinterpret_cast<pthread_cond_t*>(cond->storage); }

void lock_init(Lock* lock) { pthread_mutex_init(native(lock), nullptr); }
void lock_acquire(Lock* lock) { pthread_mutex_lock(native(lock)); }
void lock_release(Lock* lock) { pthread_mutex_unlock(native(lock)); }
void cond_init(Cond* cond) { pthread_cond_init(native(cond), nullptr); }
void cond_wait(Cond* cond, Lock* lock) { pthread_cond_wait(native(cond), native(lock)); }
void cond_wait_ms(Cond* cond, Lock* lock, u32 ms) {
    timespec until = {};
    clock_gettime(CLOCK_REALTIME, &until);
    until.tv_sec += ms / 1000;
    until.tv_nsec += static_cast<long>(ms % 1000) * 1000000;
    if (until.tv_nsec >= 1000000000) {
        until.tv_nsec -= 1000000000;
        ++until.tv_sec;
    }
    pthread_cond_timedwait(native(cond), native(lock), &until);
}
void cond_wake_all(Cond* cond) { pthread_cond_broadcast(native(cond)); }

u32 memory_load_percent() { return 0; }  // not measured here: the brake is for Windows builds

// From the first line of /proc/stat: "cpu  user nice system idle iowait irq softirq steal ...",
// in clock ticks. Idle and iowait are the idle time.
bool cpu_times(CpuTimes* times) {
    int fd = open("/proc/stat", O_RDONLY | O_CLOEXEC);
    if (fd < 0) return false;
    char line[512];
    ssize_t n = read(fd, line, sizeof(line) - 1);
    close(fd);
    if (n < 5 || line[0] != 'c' || line[1] != 'p' || line[2] != 'u' || line[3] != ' ') return false;
    line[n] = 0;
    u64 fields[8] = {};
    u32 count = 0;
    for (const char* at = line + 4; *at && *at != '\n' && count < 8;) {
        while (*at == ' ') ++at;
        if (*at < '0' || *at > '9') break;
        u64 value = 0;
        while (*at >= '0' && *at <= '9') value = value * 10 + static_cast<u64>(*at++ - '0');
        fields[count++] = value;
    }
    if (count < 4) return false;
    times->total = 0;
    for (u32 i = 0; i < count; ++i) times->total += fields[i];
    times->busy = times->total - fields[3] - fields[4];
    return true;
}

// ---------------------------------------------------------------- child processes

bool spawner_init(Spawner* spawner) {
    spawner->null_fd = open("/dev/null", O_RDWR | O_CLOEXEC);
    return spawner->null_fd >= 0;
}

static u64 timeval_ns(const timeval& t) {
    return static_cast<u64>(t.tv_sec) * 1000000000ull + static_cast<u64>(t.tv_usec) * 1000ull;
}

// argv: the program, then the command line split by the rules it was quoted with.
static char** make_argv(Arena* arena, const SpawnDesc& desc) {
    u32 argc = 1;
    {
        Temp count_temp = temp_begin(arena);
        ArgCursor cursor = args_begin(desc.arguments);
        Str arg = {};
        while (args_next(&cursor, arena, &arg)) ++argc;
        temp_end(count_temp);
    }
    char** argv = push_array<char*>(arena, u64{argc} + 1);
    argv[0] = const_cast<char*>(push_str(arena, desc.command_path).data);
    {
        ArgCursor cursor = args_begin(desc.arguments);
        Str arg = {};
        for (u32 i = 1; args_next(&cursor, arena, &arg); ++i) argv[i] = const_cast<char*>(arg.data);
    }
    argv[argc] = nullptr;
    return argv;
}

// This process's environment with `vars` over it; the environment itself if there are none.
static char** make_environment(Arena* arena, Slice<SpawnVar> vars) {
    if (vars.count == 0) return environ;
    u64 have = 0;
    while (environ[have]) ++have;
    char** out = push_array<char*>(arena, have + vars.count + 1);
    u64 count = 0;
    for (u64 i = 0; i < have; ++i) {
        bool replaced = false;
        for (SpawnVar v : vars) replaced |= std::strncmp(environ[i], v.name.data, v.name.len) == 0 && environ[i][v.name.len] == '=';
        if (!replaced) out[count++] = environ[i];
    }
    for (SpawnVar v : vars) {
        char* text = push_array<char>(arena, v.name.len + v.value.len + 2);
        std::memcpy(text, v.name.data, v.name.len);
        text[v.name.len] = '=';
        if (v.value.len != 0) std::memcpy(text + v.name.len + 1, v.value.data, v.value.len);
        text[v.name.len + 1 + v.value.len] = 0;
        out[count++] = text;
    }
    out[count] = nullptr;
    return out;
}

SpawnResult spawn_and_wait(Spawner* spawner, Arena* arena, const SpawnDesc& desc) {
    SpawnResult result = {};
    result.exit_code = -1;
    Temp temp = temp_begin(arena);

    char** argv = make_argv(arena, desc);
    char** environment = make_environment(arena, desc.environment);
    const char* cwd = desc.working_dir.len ? push_str(arena, desc.working_dir).data : nullptr;

    int fds[2] = {-1, -1};
    if (!desc.inherit_stdio && pipe2(fds, O_CLOEXEC) != 0) {
        result.os_error = static_cast<u32>(errno);
        temp_end(temp);
        return result;
    }

    u64 started = ucc::os_now_ns();
    pid_t pid = 0;
    heap_allow_begin("posix_spawn file actions allocate in glibc");
    posix_spawn_file_actions_t actions;  // plain-data-ok: initialised by the call on the next line
    posix_spawn_file_actions_init(&actions);
    if (!desc.inherit_stdio) {
        posix_spawn_file_actions_adddup2(&actions, spawner->null_fd, 0);
        posix_spawn_file_actions_adddup2(&actions, fds[1], 1);
        posix_spawn_file_actions_adddup2(&actions, fds[1], 2);
    }
    if (cwd) posix_spawn_file_actions_addchdir_np(&actions, cwd);
    int rc = posix_spawn(&pid, argv[0], &actions, nullptr, argv, environment);
    posix_spawn_file_actions_destroy(&actions);
    heap_allow_end();
    if (fds[1] >= 0) close(fds[1]);
    temp_end(temp);
    if (rc != 0) {
        if (fds[0] >= 0) close(fds[0]);
        result.os_error = static_cast<u32>(rc);
        return result;
    }
    result.started = true;

    int status = 0;
    rusage usage = {};
    bool reaped = false;
    if (fds[0] >= 0) {
        char* text = static_cast<char*>(arena_push(arena, 0, 1));
        u64 len = 0;
        const u64 kChunk = 64 * 1024;
        for (;;) {
            // Wake now and then to see whether the process has gone while something it started
            // still holds the pipe open.
            pollfd waiting = {fds[0], POLLIN, 0};
            int ready = poll(&waiting, 1, reaped ? 0 : 100);
            if (ready < 0 && errno == EINTR) continue;
            if (ready == 0) {
                if (reaped) break;  // exited, and the pipe has run dry
                pid_t done = wait4(pid, &status, WNOHANG, &usage);
                reaped = done == pid;
                continue;
            }
            u64 before = arena_pos(arena);
            char* chunk = push_array<char>(arena, kChunk);
            ssize_t n = read(fds[0], chunk, kChunk);
            if (n < 0 && errno == EINTR) n = -2;
            // Keep exactly what was read, so the next chunk starts where this one's data ends.
            arena_reset_to(arena, before + (n > 0 ? static_cast<u64>(n) : 0));
            if (n == -2) continue;
            if (n <= 0) break;
            len += static_cast<u64>(n);
        }
        close(fds[0]);
        result.output = Str{text, len};
    }
    if (!reaped) {
        while (wait4(pid, &status, 0, &usage) < 0 && errno == EINTR) {}
    }
    // desc.below_normal_priority is not applied here: the product is Windows.
    result.exit_code = WIFEXITED(status) ? WEXITSTATUS(status) : 128 + WTERMSIG(status);
    result.wall_ns = ucc::os_now_ns() - started;
    result.cpu_ns = timeval_ns(usage.ru_utime) + timeval_ns(usage.ru_stime);
    return result;
}

// ---------------------------------------------------------------- workers

static void worker_close(WorkerProcess* worker, bool kill_it) {
    close(worker->request_fd);  // the end of its input ends it
    if (kill_it) kill(worker->pid, SIGKILL);
    close(worker->output_fd);
    while (waitpid(worker->pid, nullptr, 0) < 0 && errno == EINTR) {}
    *worker = {};
}

// Reads what the worker prints, into `arena`, up to its reply. False if it ended without one, or if
// `timeout_ms` (0: none) went by.
static bool worker_read(WorkerProcess* worker, Arena* arena, u64 timeout_ms, Str* text, ucc::WorkerReply* reply) {
    char* start = static_cast<char*>(arena_push(arena, 0, 1));
    u64 len = 0;
    u64 deadline = ucc::os_now_ns() + timeout_ms * 1000000;
    const u64 kChunk = 64 * 1024;
    for (;;) {
        u64 now = ucc::os_now_ns();
        if (timeout_ms != 0 && now >= deadline) return false;
        pollfd waiting = {worker->output_fd, POLLIN, 0};
        int ready = poll(&waiting, 1, timeout_ms != 0 ? static_cast<int>(min_of<u64>((deadline - now) / 1000000 + 1, 1000000)) : -1);
        if (ready == 0 || (ready < 0 && errno == EINTR)) continue;
        u64 before = arena_pos(arena);
        char* chunk = push_array<char>(arena, kChunk);
        ssize_t n = read(worker->output_fd, chunk, kChunk);
        if (n < 0 && errno == EINTR) n = -2;
        arena_reset_to(arena, before + (n > 0 ? static_cast<u64>(n) : 0));
        if (n == -2) continue;
        if (n <= 0) return false;
        len += static_cast<u64>(n);
        if (len < sizeof(*reply)) continue;
        std::memcpy(reply, start + len - sizeof(*reply), sizeof(*reply));
        if (reply->magic != ucc::kWorkerReplyMagic) continue;
        *text = {start, len - sizeof(*reply)};
        return true;
    }
}

bool worker_start(Spawner*, Arena* arena, const SpawnDesc& desc, WorkerProcess* worker) {
    signal(SIGPIPE, SIG_IGN);  // (a write to a worker that died fails instead)
    int in[2] = {-1, -1};
    int out[2] = {-1, -1};
    if (pipe2(in, O_CLOEXEC) != 0) return false;
    if (pipe2(out, O_CLOEXEC) != 0) {
        close(in[0]);
        close(in[1]);
        return false;
    }
    Temp temp = temp_begin(arena);
    char** argv = make_argv(arena, desc);
    pid_t pid = 0;
    heap_allow_begin("posix_spawn file actions allocate in glibc");
    posix_spawn_file_actions_t actions;  // plain-data-ok: initialised by the call on the next line
    posix_spawn_file_actions_init(&actions);
    posix_spawn_file_actions_adddup2(&actions, in[0], 0);
    posix_spawn_file_actions_adddup2(&actions, out[1], 1);
    posix_spawn_file_actions_adddup2(&actions, out[1], 2);
    int rc = posix_spawn(&pid, argv[0], &actions, nullptr, argv, environ);
    posix_spawn_file_actions_destroy(&actions);
    heap_allow_end();
    close(in[0]);
    close(out[1]);
    if (rc != 0) {
        close(in[1]);
        close(out[0]);
        temp_end(temp);
        return false;
    }
    worker->pid = pid;
    worker->request_fd = in[1];
    worker->output_fd = out[0];
    Str text = {};
    ucc::WorkerReply hello = {};
    bool ok = worker_read(worker, arena, kWorkerStartTimeoutMs, &text, &hello);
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
    ucc::WorkerReply reply = {};
    bool sent = true;
    for (u64 done = 0; done < request.size && sent;) {
        ssize_t n = write(worker->request_fd, request.data + done, request.size - done);
        if (n < 0 && errno == EINTR) continue;
        sent = n > 0;
        if (sent) done += static_cast<u64>(n);
    }
    Str text = {};
    bool replied = sent && worker_read(worker, arena, u64{worker->timeout_s} * 1000, &text, &reply);
    if (!replied || (reply.code != 0 && reply.code != ucc::kWorkerNotOurs)) worker_close(worker, !replied);
    if (!replied || reply.code != 0) {
        arena_reset_to(arena, mark);
        return false;
    }
    result->started = true;
    result->output = text;
    result->wall_ns = ucc::os_now_ns() - started;
    result->cpu_ns = reply.cpu_ns;
    return true;
}

void worker_stop(WorkerProcess* worker) { worker_close(worker, false); }

}  // namespace uc::exec

#endif  // !_WIN32
