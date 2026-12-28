// Runs a dependency graph of actions: every action after its prerequisites, as many at once as
// there are job slots, and among the actions that are ready always the one the most remaining
// work hangs on.
#pragma once

#include "exec/graph.h"
#include "exec/sys.h"

namespace uc::exec {

// Unity translation units of the editor take 2 to 3 GB each in clang, so a full set of jobs can
// ask for more memory than the machine has left. Past this point the next compile would push
// the others into the page file, which costs far more than waiting for one to finish.
constexpr u32 kDefaultMemoryLimitPercent = 90;

// Adaptive job count. A fixed one per physical core left a 24-thread machine's CPU about 65%
// busy, because actions wait on files and processes start and end. Above that floor, one more
// action may start each time the CPU, smoothed over about a second, is less busy than this,
// every slot is taken and memory has room; up to the ceiling (RunOptions::max_jobs).
constexpr u32 kDefaultCpuTargetPercent = 100;
// The controller raises the count only this far below the memory brake, and lowers it again
// (only for starting further actions: a running one is never stopped) past it.
constexpr u32 kAdaptiveMemoryMarginPercent = 10;
constexpr u32 kDefaultAdaptIntervalMs = 500;  // how often the CPU is read

// Carries out one action and waits for it. Called from worker threads, each with its own arena,
// which holds the returned output until the action has been reported. The default starts the
// action's command; tests substitute their own.
using RunActionFn = SpawnResult (*)(void* context, Arena* arena, const Graph& graph, u32 action);

// Running actions on other machines: Unreal Build Accelerator's agents, found through Horde
// (exec/uba.h, docs/distributed-builds.md). All-zero: everything runs here.
//
// The local job slots always take the most urgent ready action, so the critical path stays on
// this machine. Up to `slots` more workers send what is left to agents: an action UBT lets run
// remotely (kActionRemote and kActionInUba, not a link), each time `take_slot` says an agent
// wants work. An action an agent gives back (SpawnResult::returned) runs here instead.
struct RemoteRunner {
    u32 slots;  // remote actions at once
    // Waits up to `wait_ms` for an agent that wants work. True: one does, and the next action this
    // worker sends is its. Called without the scheduler's lock.
    bool (*take_slot)(void* context, u32 wait_ms);
    RunActionFn run;                           // runs the action on an agent and waits
    void (*demand)(void* context, u32 ready);  // how many remote-capable actions wait; may be null
    void* context;
};
UC_ASSERT_PLAIN_DATA(RemoteRunner);

struct RunOptions {
    u32 jobs;            // actions at once; 0 = default_job_count()
    // The ceiling of the adaptive job count. 0 = default_max_job_count() when `jobs` is 0, and
    // `jobs` (no adapting) when it is not. No higher than `jobs` turns adapting off.
    u32 max_jobs;
    u32 cpu_target_percent;     // start more while the CPU is less busy than this; 0 = kDefaultCpuTargetPercent
    u32 adapt_interval_ms;      // 0 = kDefaultAdaptIntervalMs
    bool (*cpu_times)(CpuTimes*);  // null = cpu_times. For tests.
    bool stop_on_error;  // after a failure start nothing new (running actions finish)
    u32 failures_allowed;  // with stop_on_error: this many failures do not stop the run yet
    bool quiet;          // print only failures
    // The memory brake: while this much of physical memory is in use, in percent, no further
    // action starts unless none is running. 0 = kDefaultMemoryLimitPercent; 100 = no brake.
    u32 memory_limit_percent;
    u32 (*memory_load)();  // reads the percentage; null = memory_load_percent. For tests.
    RemoteRunner remote;   // all-zero: no remote execution
    const char* program;   // the name messages start with; null = "jcc-build"
};
UC_ASSERT_PLAIN_DATA(RunOptions);

enum class ActionState : u8 {
    Waiting,  // on prerequisites
    Ready,
    Running,
    Succeeded,
    Failed,   // exit code other than 0, or could not be started
    Skipped,  // a prerequisite failed, or the run was stopping
};

struct ActionResult {
    ActionState state;
    i32 exit_code;
    u32 os_error;
    u32 sequence;  // 1 for the first action started, 2 for the second, ...; 0 if never started
    bool remote;   // ran on an agent
    u64 start_ns;  // since the run began
    u64 wall_ns;
    u64 cpu_ns;
    u64 peak_bytes;  // SpawnResult::peak_bytes
};
UC_ASSERT_PLAIN_DATA(ActionResult);

struct RunSummary {
    u32 jobs;
    u32 succeeded;
    u32 failed;
    u32 skipped;
    u32 up_to_date;    // actions whose command turned out not to be needed (SpawnResult::up_to_date)
    u32 peak_running;  // actions running at once, here and on agents, at the most
    u32 memory_holds;  // times the memory brake began holding actions back
    u32 max_jobs;      // the adaptive ceiling; equal to `jobs` when not adapting
    u32 peak_jobs;     // the most job slots the controller opened (at least `jobs`)
    u32 raises;        // times it opened another
    u32 lowers;        // times memory made it close one
    u32 remote;        // actions that ran on agents
    u32 returned;      // actions agents gave back, which then ran here
    u64 wall_ns;
    u64 cpu_ns;   // of the processes that were run
    u64 busy_ns;  // the actions' wall times added up: over wall_ns, how many ran at once on average
};
UC_ASSERT_PLAIN_DATA(RunSummary);

// How many job slots run_graph gives `actions` actions: options.jobs, or default_job_count(),
// but no more than there are actions or than it can run, and at least 1.
u32 run_job_count(const RunOptions& options, u32 actions);
// The adaptive ceiling for the same: at least run_job_count's answer.
u32 run_max_job_count(const RunOptions& options, u32 actions);
// The most job slots run_graph runs, whatever options.jobs asks for, and the most remote slots.
constexpr u32 kMaxJobs = 256;
constexpr u32 kMaxRemoteJobs = 1024;

// The worker processes of a build, one for each job slot that has needed one (Route::Worker).
struct CompileWorkers {
    Lock lock;  // what is below
    WorkerProcess processes[kMaxJobs];
    u32 idle[kMaxJobs];  // processes with no compile, the last used at the end; one may have ended
    u32 idle_count;
    u32 count;       // of `processes`
    u32 starts;      // processes started
    u32 ran;         // compiles they did
    u32 given_back;  // compiles that ran as UBT wrote them after all
    bool off;        // one did not start: no more are tried
    Str program;     // the compiler
};
UC_ASSERT_PLAIN_DATA(CompileWorkers);

// Ends the processes. Call when no action runs.
void compile_workers_stop(CompileWorkers* workers);

// What the default RunActionFn needs.
struct ActionRunner {
    Spawner spawner;
    CompileWorkers* workers;  // for Route::Worker; null: start every action
};
UC_ASSERT_PLAIN_DATA(ActionRunner);

// Writes the action's response file (Action::response_file), if it is ours to write. False, with what is wrong in
// `*result`, if it cannot.
bool write_response_file(Arena* arena, const Graph& graph, const Action& action, SpawnResult* result);

// The default RunActionFn. `context` is an ActionRunner*. An action with Route::Worker goes to a
// worker, and is started if the worker did not compile it.
SpawnResult run_action(void* context, Arena* arena, const Graph& graph, u32 action);

// Runs every action of a linked graph. `results` gets one entry per action, allocated in the
// graph's arena. Returns true if every action succeeded. The heap is sealed while actions run.
bool run_graph(Graph* graph, const RunOptions& options, RunActionFn run_action, void* context,
               Slice<ActionResult>* results, RunSummary* summary);

}  // namespace uc::exec
