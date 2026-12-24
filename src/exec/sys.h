// What ucc-build needs from the operating system beyond the compile server's layer
// (server/os.h): whole files, a lock, and child processes whose output is captured.
//
// Paths and command lines are UTF-8 here and converted at the call. Windows is the product; the
// POSIX versions exist so the same scheduler runs in tests on Linux.
#pragma once

#include "base/arena.h"
#include "server/os.h"

namespace uc::exec {

// ---------------------------------------------------------------- files and environment

// Reads a whole file into `arena`, of any size the arena can hold. A NUL follows the data.
bool file_read(Arena* arena, Str path, Str* out);
// Creates or replaces a file.
bool file_write(Arena* scratch, Str path, Str data);
// The size of a file in bytes. False if it cannot be found.
bool file_size(Arena* scratch, Str path, u64* size);
// Deletes a file. True if it is gone afterwards, including when it was never there.
bool file_delete(Arena* scratch, Str path);
// Makes a file's last write time now. False if the file is not there.
bool file_touch(Arena* scratch, Str path);
// A file's last write time, or a directory's, for comparing with others and with file_clock. 0 if it
// is not there.
u64 file_time(Arena* scratch, Str path);
// The time now, in the same units and by the most precise clock: no file written before has a later time. (A
// file system may stamp files by a clock that runs a few milliseconds behind it.)
u64 file_clock();
// The program a command names, as the system looks for it: where the name says if it has a slash, else
// in the PATH, with ".exe" added on Windows. `name` as it is if it is not found.
Str program_find(Arena* arena, Str name);

// Creates a directory and any parents it lacks. True if it exists afterwards.
bool dir_create(Arena* scratch, Str path);

// Keeps the machine from idle-sleeping until the calling thread ends. A build left to run on
// its own otherwise stops when a laptop decides nobody is there.
void keep_system_awake();
// Ends this process, and with it what it started (Spawner::job), once process `pid` has ended.
void end_with_process(u32 pid);

// Sets a variable in this process's environment, which the processes it starts inherit.
bool env_set(Arena* scratch, Str name, Str value);
// A directory for short-lived files, without a trailing slash.
Str temp_dir(Arena* arena);

// The program's arguments as UTF-8, without the program name. On Windows they come from the
// wide command line, because `argv` has already been converted to the ANSI code page.
Slice<Str> program_args(Arena* arena, int argc, char** argv);

// The processor's cores, across all processor groups: `physical` counts each core once however
// many hardware threads it has (0 where the system does not say), `logical` counts the hardware
// threads.
struct CpuCores {
    u32 physical;
    u32 logical;
};
UC_ASSERT_PLAIN_DATA(CpuCores);

CpuCores cpu_cores();

// How many actions to run at once when not told: one per physical core, as UBT does; one per
// logical core where the physical cores are not known.
inline u32 default_job_count() {
    CpuCores cores = cpu_cores();
    return cores.physical ? cores.physical : cores.logical;
}

// The default ceiling of the adaptive job count: two per logical core. The controller only
// climbs while the CPU has idle time, so this is reached only when actions spend much of their
// time waiting.
inline u32 default_max_job_count() { return cpu_cores().logical * 2; }

// Physical memory, in bytes. 0 where it is not measured.
u64 physical_memory_bytes();

// Reads what is available on this process's standard input, waiting for some: the byte count,
// 0 at the end of input, -1 on an error.
i64 stdin_read(void* buffer, u32 size);

// A shared library (a DLL on Windows), loaded for the life of the process: never unloaded.
// Null if it cannot be loaded. On Windows the libraries it needs are looked for in its own
// folder first, as the Unreal Build Accelerator's DLLs expect.
void* library_load(Arena* scratch, Str path);
// A function the library exports, or null.
void* library_symbol(void* library, const char* name);
// The program data folder for all users (Windows: %ProgramData%), without a trailing slash.
// Empty where there is none.
Str program_data_dir(Arena* arena);

// ---------------------------------------------------------------- locking

// A mutex and a condition variable. All-zero is not usable: call the init function first. They
// are never destroyed; ucc-build's live as long as the process.
struct Lock {
    u64 storage[8];
};
struct Cond {
    u64 storage[8];
};
UC_ASSERT_PLAIN_DATA(Lock);
UC_ASSERT_PLAIN_DATA(Cond);

void lock_init(Lock* lock);
void lock_acquire(Lock* lock);
void lock_release(Lock* lock);
void cond_init(Cond* cond);
// Releases `lock`, waits to be woken, and takes the lock again. May wake for no reason.
void cond_wait(Cond* cond, Lock* lock);
// The same, but gives up waiting after `ms` milliseconds.
void cond_wait_ms(Cond* cond, Lock* lock, u32 ms);
void cond_wake_all(Cond* cond);

// How much of physical memory is in use, 0 to 100. 0 where it is not measured.
u32 memory_load_percent();

// Processor time of the whole machine, every process and every logical core, since it started:
// `busy` is the part spent running anything, `total` adds the idle time. Two readings apart give
// how busy the CPU was in between. Both in the system's own units.
struct CpuTimes {
    u64 busy;
    u64 total;
};
UC_ASSERT_PLAIN_DATA(CpuTimes);

// False where it is not measured.
bool cpu_times(CpuTimes* times);

// ---------------------------------------------------------------- child processes

// Shared by every spawn. All-zero before spawner_init.
struct Spawner {
    void* job;  // Windows: a job that kills every child if this process dies
    void* nul;  // Windows: an inheritable handle to NUL, the children's stdin
    int null_fd;  // POSIX: /dev/null
    bool console;  // Windows: this process has a console, which its children share
};
UC_ASSERT_PLAIN_DATA(Spawner);

bool spawner_init(Spawner* spawner);

struct SpawnDesc {
    Str command_path;  // the executable, as a full path
    Str arguments;     // a command line without the program name, quoted the Windows way
    Str working_dir;   // empty: this process's
    // False: stdout and stderr are captured, merged in the order written, and stdin is empty.
    // True: the child shares this process's stdin, stdout and stderr, and nothing is captured.
    bool inherit_stdio;
    bool below_normal_priority;
};

struct SpawnResult {
    bool started;
    i32 exit_code;  // -1 unless the process ran to an exit
    u32 os_error;   // why it could not be started
    u64 wall_ns;
    u64 cpu_ns;     // user and kernel time of the process and, on Windows, those it started; 0 if unknown
    Str output;     // in the arena passed to spawn_and_wait
    bool up_to_date;  // nothing was started: the action's outputs are good as they are (exec/ninja_run.h)
    bool returned;  // a remote run that its agent gave back unfinished (exec/uba.h): run it here
    u64 peak_bytes; // the most memory it used, where known (a remote run's, from its agent); 0 if not
};
UC_ASSERT_PLAIN_DATA(SpawnDesc);
UC_ASSERT_PLAIN_DATA(SpawnResult);

// Starts a process and waits for it to exit. Safe to call from many threads at once, each with
// its own arena. Captured output is complete once the process itself has exited: a process it
// left running that still holds the pipe does not keep the call waiting.
SpawnResult spawn_and_wait(Spawner* spawner, Arena* arena, const SpawnDesc& desc);

// ---------------------------------------------------------------- workers

// A worker process (server/worker.h): our compiler, started once for many compiles. All-zero is none.
struct WorkerProcess {
    void* process;    // Windows, as the next three
    void* job;        // adds up the CPU time of the process and those it starts; may be null
    void* requests;   // our end of its stdin
    void* output;     // our end of its stdout and stderr
    int pid;          // POSIX, as the next two
    int request_fd;
    int output_fd;
    u32 timeout_s;    // the processor time a compile may take
    bool running;
};
UC_ASSERT_PLAIN_DATA(WorkerProcess);

// How long a worker that was just started gets to say it is ready.
constexpr u32 kWorkerStartTimeoutMs = 60 * 1000;

// Starts `desc`'s command as a worker and waits until it takes requests. False if it does not.
bool worker_start(Spawner* spawner, Arena* arena, const SpawnDesc& desc, WorkerProcess* worker);
// Has a running worker compile, and waits. True if it compiled the file: `*result` is then as spawn_and_wait
// gives it. When false, `*result` is empty, and the worker may have ended (`running`).
bool worker_run(WorkerProcess* worker, Arena* arena, ucc::Bytes request, SpawnResult* result);
// Ends the worker, which has no compile, and waits for it.
void worker_stop(WorkerProcess* worker);

// ---------------------------------------------------------------- the compile server

// The compile server (docs/compile-server.md) as ucc-build uses it: actions with Route::Server
// are sent to it instead of being started here. All-zero is "no server".
struct CompileServer {
    ucc::OsStr endpoint;    // the pipe; the same one the driver shim uses
    ucc::OsStr server_exe;  // started when nothing listens on `endpoint`; empty: never start one
    u32 start_attempted;    // atomic: only one worker starts it
    u32 unavailable;        // atomic: it could not be reached, so stop trying
    u32 routed;             // atomic: actions the server ran
    u32 fallbacks;          // atomic: actions run here because the server could not take them
};
UC_ASSERT_PLAIN_DATA(CompileServer);

// Runs the command in `desc` through the server and waits, capturing its output as
// spawn_and_wait does, with the CPU time the server measured. When the server cannot take it, `*ran` is
// false and the result is empty: start the command directly instead. Windows only; elsewhere
// `*ran` is always false.
SpawnResult compile_server_run(CompileServer* server, Arena* arena, const SpawnDesc& desc, bool* ran);

}  // namespace uc::exec
