#include "exec/run.h"

#include "base/atomic.h"
#include "base/heap_guard.h"
#include "exec/text.h"
#include "server/os.h"

namespace uc::exec {

static const u32 kMaxWorkers = 256;
static const u64 kWorkerArenaReserve = gigabytes(1);  // one action's captured output

struct Runner;

struct Worker {
    Runner* runner;
    Arena arena;
    ucc::OsThread thread;
};

// Everything below `lock` is shared by the workers and only touched while holding it.
struct Runner {
    Graph* graph;
    RunOptions options;
    RunActionFn run_action;
    void* context;
    u64 started_ns;

    Lock lock;
    Cond changed;       // an action became ready, or the run finished
    u32* missing;       // per action: prerequisites that have not succeeded yet
    u32* ready;         // a heap of action indices, the most urgent first
    u32 ready_count;
    ActionResult* results;
    u32 total;
    u32 finished;       // succeeded, failed or skipped
    u32 started;
    u32 running;
    bool stopping;
    u32 workers_waiting;  // worker threads that have started and wait for `go`
    bool go;              // every worker has started and the heap is sealed
    bool holding;         // the memory brake is on
    u32 memory_limit;     // percent; 100 = no brake
    u32 (*memory_load)();
    RunSummary summary;
};
UC_ASSERT_PLAIN_DATA(Worker);
UC_ASSERT_PLAIN_DATA(Runner);

// ---------------------------------------------------------------- the ready heap

// True if `a` should start before `b`: the longer chain of work behind it first, then the one
// more actions wait on directly, then file order so that runs are repeatable.
static bool more_urgent(const Graph& graph, u32 a, u32 b) {
    const Action& x = graph.actions[a];
    const Action& y = graph.actions[b];
    if (x.priority != y.priority) return x.priority > y.priority;
    if (x.dependents.count != y.dependents.count) return x.dependents.count > y.dependents.count;
    return a < b;
}

static void ready_push(Runner* r, Arena* scratch, u32 action) {
    r->results[action].state = ActionState::Ready;
    // (IR's size is known only now that what writes it has run.)
    Action* a = &r->graph->actions[action];
    if ((a->flags & kActionReadsIr) && !(a->flags & kActionTimed)) graph_estimate_from_inputs(r->graph, scratch, action);
    u32 at = r->ready_count++;
    while (at != 0) {
        u32 parent = (at - 1) / 2;
        if (!more_urgent(*r->graph, action, r->ready[parent])) break;
        r->ready[at] = r->ready[parent];
        at = parent;
    }
    r->ready[at] = action;
}

static u32 ready_pop(Runner* r) {
    u32 top = r->ready[0];
    u32 moved = r->ready[--r->ready_count];
    u32 at = 0;
    for (;;) {
        u32 child = at * 2 + 1;
        if (child >= r->ready_count) break;
        if (child + 1 < r->ready_count && more_urgent(*r->graph, r->ready[child + 1], r->ready[child])) ++child;
        if (!more_urgent(*r->graph, r->ready[child], moved)) break;
        r->ready[at] = r->ready[child];
        at = child;
    }
    if (r->ready_count != 0) r->ready[at] = moved;
    return top;
}

// ---------------------------------------------------------------- running one action

SpawnResult run_action(void* context, Arena* arena, const Graph& graph, u32 index) {
    ActionRunner* runner = static_cast<ActionRunner*>(context);
    const Action& action = graph.actions[index];
    // Route::Frontend is where a compile will go to our own compiler. Nothing chooses it yet, so
    // every action is the command UBT wrote, run as UBT would run it, here or in the server.
    SpawnDesc desc = {};
    desc.command_path = graph_str(&graph, action.command_path);
    desc.arguments = graph_str(&graph, action.command_args);
    desc.working_dir = graph_str(&graph, action.working_dir);
    desc.below_normal_priority = true;  // as UBT's executors do, so a build leaves the machine usable
    if (action.route == Route::Server && runner->server) {
        bool ran = false;
        SpawnResult result = compile_server_run(runner->server, arena, desc, &ran);
        if (ran) return result;
        atomic_add(&runner->server->fallbacks, 1u);
    }
    return spawn_and_wait(&runner->spawner, arena, desc);
}

static void skip(Runner* r, u32 action) {
    r->results[action].state = ActionState::Skipped;
    ++r->summary.skipped;
    ++r->finished;
}

// Skips everything that waits, directly or not, on `failed`. `arena` holds the work list.
static void skip_dependents(Runner* r, Arena* arena, u32 failed) {
    const Graph& graph = *r->graph;
    Temp temp = temp_begin(arena);
    Array<u32> stack = {};
    stack.init(arena);
    stack.push(failed);
    while (stack.count != 0) {
        const Action& from = graph.actions[stack.pop()];
        for (u32 e = from.dependents.first, e_end = e + from.dependents.count; e < e_end; ++e) {
            u32 after = graph.reverse_edges[e];
            if (r->results[after].state != ActionState::Waiting) continue;
            skip(r, after);
            stack.push(after);
        }
    }
    temp_end(temp);
}

// The lines printed for a finished action: "[3/120] Compile [x64] Actor.cpp", then its output.
static Str report_text(Runner* r, Arena* arena, u32 index, const SpawnResult& spawn, u32 sequence) {
    const Graph& graph = *r->graph;
    const Action& action = graph.actions[index];
    bool failed = !spawn.started || spawn.exit_code != 0;
    bool show_status = failed || (!r->options.quiet && (action.flags & kActionShowStatus));
    bool show_log = failed || (!r->options.quiet && (action.flags & kActionShowLog));
    Text text = {};
    text_init(&text, arena);
    if (show_status) {
        put_char(&text, '[');
        put_u64(&text, sequence);
        put_char(&text, '/');
        put_u64(&text, r->total);
        put(&text, "] ");
        put(&text, graph_str(&graph, action.description));
        put_char(&text, ' ');
        put(&text, graph_str(&graph, action.status));
        put_char(&text, '\n');
    }
    if (show_log && spawn.output.len != 0) {
        put(&text, spawn.output);
        if (spawn.output.data[spawn.output.len - 1] != '\n') put_char(&text, '\n');
    }
    if (!spawn.started) {
        put(&text, "ucc-build: could not start ");
        put(&text, graph_str(&graph, action.command_path));
        put(&text, " (system error ");
        put_u64(&text, spawn.os_error);
        put(&text, ")\n");
    } else if (failed) {
        put(&text, "ucc-build: ");
        put(&text, graph_str(&graph, action.status));
        put(&text, " failed with exit code ");
        put_i64(&text, spawn.exit_code);
        put_char(&text, '\n');
    }
    return text_str(&text);
}

static void worker_main(void* param) {
    Worker* worker = static_cast<Worker*>(param);
    Runner* r = worker->runner;
    Graph* graph = r->graph;
    Arena* arena = &worker->arena;

    lock_acquire(&r->lock);
    ++r->workers_waiting;
    cond_wake_all(&r->changed);
    while (!r->go) cond_wait(&r->changed, &r->lock);
    for (;;) {
        while (r->ready_count == 0 && r->finished != r->total) cond_wait(&r->changed, &r->lock);
        if (r->ready_count == 0) break;  // everything has finished

        // The memory brake. One action always runs, or a machine that is simply full would
        // never build anything. Nothing wakes a held worker when memory frees up, so it looks
        // again a few times a second.
        if (r->running != 0 && r->memory_limit < 100 && r->memory_load() >= r->memory_limit) {
            if (!r->holding) ++r->summary.memory_holds;
            r->holding = true;
            cond_wait_ms(&r->changed, &r->lock, 250);
            continue;
        }
        r->holding = false;

        u32 index = ready_pop(r);
        ActionResult* result = &r->results[index];
        result->state = ActionState::Running;
        result->sequence = ++r->started;
        result->start_ns = ucc::os_now_ns() - r->started_ns;
        r->summary.peak_running = max_of(r->summary.peak_running, ++r->running);
        lock_release(&r->lock);

        SpawnResult spawn = r->run_action(r->context, arena, *graph, index);
        bool ok = spawn.started && spawn.exit_code == 0;
        const Action& action = graph->actions[index];
        if (!ok && (action.flags & kActionDeleteOutputsOnError)) {
            // A failed compiler can leave a truncated object file that looks up to date.
            for (u32 f = action.outputs.first; f < action.outputs.first + action.outputs.count; ++f)
                file_delete(arena, graph_str(graph, graph->files[f]));
        }

        lock_acquire(&r->lock);
        result->exit_code = spawn.exit_code;
        result->os_error = spawn.os_error;
        result->wall_ns = spawn.wall_ns;
        result->cpu_ns = spawn.cpu_ns;
        result->state = ok ? ActionState::Succeeded : ActionState::Failed;
        r->summary.cpu_ns += spawn.cpu_ns;
        --r->running;
        ++r->finished;
        // Numbered in the order actions finish, so the numbers on screen count up.
        Str text = report_text(r, arena, index, spawn, r->finished);
        if (ok) {
            ++r->summary.succeeded;
            for (u32 e = action.dependents.first, e_end = e + action.dependents.count; e < e_end; ++e) {
                u32 after = graph->reverse_edges[e];
                // An action skipped because the run is stopping no longer waits on anything.
                if (--r->missing[after] == 0 && r->results[after].state == ActionState::Waiting) ready_push(r, arena, after);
            }
        } else {
            ++r->summary.failed;
            skip_dependents(r, arena, index);
            if (r->options.stop_on_error && !r->stopping) {
                r->stopping = true;
                for (u32 i = 0; i < r->total; ++i) {
                    ActionState state = r->results[i].state;
                    if (state == ActionState::Waiting || state == ActionState::Ready) skip(r, i);
                }
                r->ready_count = 0;
            }
        }
        // Printed under the lock so the lines of two actions never interleave.
        if (text.len) ucc::os_write_stdout({reinterpret_cast<const u8*>(text.data), text.len});
        cond_wake_all(&r->changed);
        arena_reset(arena);
    }
    lock_release(&r->lock);
    cond_wake_all(&r->changed);
}

bool run_graph(Graph* graph, const RunOptions& options, RunActionFn run_action, void* context,
               Slice<ActionResult>* results, RunSummary* summary) {
    u32 n = graph->actions.count;
    Runner* r = push_struct_zero<Runner>(&graph->arena);
    r->graph = graph;
    r->options = options;
    r->memory_limit = options.memory_limit_percent ? options.memory_limit_percent : kDefaultMemoryLimitPercent;
    r->memory_load = options.memory_load ? options.memory_load : memory_load_percent;
    r->run_action = run_action;
    r->context = context;
    r->total = n;
    r->results = push_array_zero<ActionResult>(&graph->arena, n);  // zero is ActionState::Waiting
    r->missing = push_array<u32>(&graph->arena, u64{n} + 1);
    r->ready = push_array<u32>(&graph->arena, u64{n} + 1);
    lock_init(&r->lock);
    cond_init(&r->changed);
    for (u32 i = 0; i < n; ++i) r->missing[i] = graph->actions[i].prereqs.count;
    for (u32 i = 0; i < n; ++i) {
        if (r->missing[i] == 0) ready_push(r, &graph->scratch, i);
    }

    u32 jobs = options.jobs ? options.jobs : default_job_count();
    jobs = max_of<u32>(1, min_of(jobs, min_of(n, kMaxWorkers)));
    r->summary.jobs = jobs;
    r->started_ns = ucc::os_now_ns();

    Worker* workers = push_array_zero<Worker>(&graph->arena, jobs);
    u32 running_workers = 0;
    for (u32 i = 0; i < jobs && n != 0; ++i) {
        Worker* worker = &workers[i];
        worker->runner = r;
        if (!arena_init(&worker->arena, {.reserve_size = kWorkerArenaReserve, .name = "scheduler worker"})) break;
        if (!ucc::os_thread_start(&worker->thread, worker_main, worker)) {
            arena_destroy(&worker->arena);
            break;
        }
        ++running_workers;
    }
    // From here until the workers are done, nothing may use the heap. Starting a thread may
    // (the runtime allocates for it, and a sanitizer's start-up does), so the workers hold off
    // until every one of them is running.
    lock_acquire(&r->lock);
    while (r->workers_waiting != running_workers) cond_wait(&r->changed, &r->lock);
    heap_seal();
    r->go = true;
    cond_wake_all(&r->changed);
    lock_release(&r->lock);
    for (u32 i = 0; i < running_workers; ++i) ucc::os_thread_join(&workers[i].thread);
    heap_unseal();
    for (u32 i = 0; i < running_workers; ++i) arena_destroy(&workers[i].arena);

    r->summary.wall_ns = ucc::os_now_ns() - r->started_ns;
    *results = Slice<ActionResult>{r->results, n};
    *summary = r->summary;
    // With no worker at all (thread creation failed) nothing ran, which is not success.
    return r->summary.succeeded == n;
}

}  // namespace uc::exec
