#include "exec/run.h"

#include "base/atomic.h"
#include "base/heap_guard.h"
#include "exec/text.h"
#include "exec/cmdline.h"
#include "server/os.h"
#include "server/worker.h"

#include <cstring>

namespace uc::exec {

static const u64 kWorkerArenaReserve = gigabytes(1);  // one action's captured output

struct Runner;

struct Worker {
    Runner* runner;
    Arena arena;
    jcc::OsThread thread;
    bool remote;  // sends actions to agents (RemoteRunner) instead of running them here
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
    u32* ready;         // a heap of action indices, the most urgent first: those that run here
    u32 ready_count;
    u32* ready_remote;  // the same, for actions an agent could run (RemoteRunner); either may run them here
    u32 ready_remote_count;
    // Actions that are ready but over their pool's depth (Graph::pool_depths): a heap per pool, whose places in
    // `pool_waiting` start at its pool_first.
    u32* pool_waiting;
    u32* pool_first;
    u32* pool_waiting_count;
    u32* pool_running;  // actions of the pool that are in the ready heaps or running
    u8* local_only;     // per action: an agent gave it back, so it runs here
    ActionResult* results;
    u32 total;
    u32 finished;       // succeeded, failed or skipped
    u32 shown;          // actions a line was printed for, of `shown_total`: neither counts Route::Group,
    u32 shown_total;    // nor actions that turned out to be up to date
    bool console_busy;  // a Route::Console action runs, so what others print waits in `held`
    Text held;
    u32 started;
    u32 running;
    u32 running_local;  // of `running`, those on this machine (the memory brake counts these)
    bool stopping;
    bool go;  // every worker has started and the heap is sealed
    bool holding;         // the memory brake is on
    u32 memory_limit;     // percent; 100 = no brake
    u32 (*memory_load)();
    // The adaptive job count (kDefaultCpuTargetPercent): local actions start while fewer than
    // `allowed` run, which moves between summary.jobs and summary.max_jobs.
    u32 allowed;
    u32 cpu_target;           // percent
    u64 adapt_interval_ns;
    bool (*cpu_times)(CpuTimes*);
    CpuTimes cpu_last;        // the last reading; total 0 = none yet
    u32 cpu_busy;             // percent, smoothed
    u32 cpu_samples;
    u64 last_sample_ns;
    u64 last_raise_ns;
    u64 physical_bytes;       // 0 = not known: no action is held back for its expected size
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

static void heap_push(const Graph& graph, u32* heap, u32* count, u32 action) {
    u32 at = (*count)++;
    while (at != 0) {
        u32 parent = (at - 1) / 2;
        if (!more_urgent(graph, action, heap[parent])) break;
        heap[at] = heap[parent];
        at = parent;
    }
    heap[at] = action;
}

static u32 heap_pop(const Graph& graph, u32* heap, u32* count) {
    u32 top = heap[0];
    u32 moved = heap[--*count];
    u32 at = 0;
    for (;;) {
        u32 child = at * 2 + 1;
        if (child >= *count) break;
        if (child + 1 < *count && more_urgent(graph, heap[child + 1], heap[child])) ++child;
        if (!more_urgent(graph, heap[child], moved)) break;
        heap[at] = heap[child];
        at = child;
    }
    if (*count != 0) heap[at] = moved;
    return top;
}

// Whether an agent could run the action (RemoteRunner).
static bool remote_capable(const Runner* r, u32 action) {
    if (r->options.remote.slots == 0 || r->local_only[action]) return false;
    const Action& a = r->graph->actions[action];
    return (a.flags & kActionRemote) && (a.flags & kActionInUba) && a.kind != ActionKind::Link;
}

static void remote_demand(Runner* r) {
    if (r->options.remote.demand) r->options.remote.demand(r->options.remote.context, r->ready_remote_count);
}

// Puts an action that may start into a ready heap.
static void queue_ready(Runner* r, Arena* scratch, u32 action) {
    r->results[action].state = ActionState::Ready;
    // (IR's size is known only now that what writes it has run.)
    Action* a = &r->graph->actions[action];
    if ((a->flags & kActionReadsIr) && !(a->flags & kActionTimed)) graph_estimate_from_inputs(r->graph, scratch, action);
    if (remote_capable(r, action)) {
        heap_push(*r->graph, r->ready_remote, &r->ready_remote_count, action);
        remote_demand(r);
    } else {
        heap_push(*r->graph, r->ready, &r->ready_count, action);
    }
}

// An action whose prerequisites are done: it may start, unless its pool is full.
static void ready_push(Runner* r, Arena* scratch, u32 action) {
    const u32 pool = r->graph->actions[action].pool;
    if (r->graph->pool_depths[pool] != 0) {
        if (r->pool_running[pool] == r->graph->pool_depths[pool]) {
            r->results[action].state = ActionState::Ready;
            heap_push(*r->graph, r->pool_waiting + r->pool_first[pool], &r->pool_waiting_count[pool], action);
            return;
        }
        ++r->pool_running[pool];
    }
    queue_ready(r, scratch, action);
}

// An action of `pool` has ended: the most urgent one that waits for its place may start.
static void pool_release(Runner* r, Arena* scratch, u32 pool) {
    if (r->graph->pool_depths[pool] == 0) return;
    if (r->pool_waiting_count[pool] == 0) {
        --r->pool_running[pool];
        return;
    }
    queue_ready(r, scratch, heap_pop(*r->graph, r->pool_waiting + r->pool_first[pool], &r->pool_waiting_count[pool]));
}

// The most urgent ready action of either heap, for a local job slot.
static u32 ready_pop(Runner* r) {
    if (r->ready_count != 0 && (r->ready_remote_count == 0 || more_urgent(*r->graph, r->ready[0], r->ready_remote[0])))
        return heap_pop(*r->graph, r->ready, &r->ready_count);
    u32 action = heap_pop(*r->graph, r->ready_remote, &r->ready_remote_count);
    remote_demand(r);
    return action;
}

// The action ready_pop would take, without taking it.
static u32 ready_peek(const Runner* r) {
    if (r->ready_count != 0 && (r->ready_remote_count == 0 || more_urgent(*r->graph, r->ready[0], r->ready_remote[0])))
        return r->ready[0];
    return r->ready_remote[0];
}

// ---------------------------------------------------------------- the adaptive job count

// Reads the CPU and memory, at most once an interval, and moves `allowed`. Called under the lock
// by a worker that has an action to start but no slot for it, so every slot is busy. A slot opens
// while the CPU is less busy than the target and memory is well short of the brake, at most one
// per two intervals so that an action just started shows in the reading first; one closes each
// interval memory is past that.
static void adapt(Runner* r) {
    u64 now = jcc::os_now_ns();
    if (r->last_sample_ns != 0 && now - r->last_sample_ns < r->adapt_interval_ns) return;
    r->last_sample_ns = now;
    CpuTimes times = {};
    if (!r->cpu_times(&times)) return;
    CpuTimes last = r->cpu_last;
    r->cpu_last = times;
    if (last.total == 0 || times.total <= last.total || times.busy < last.busy) return;
    u64 busy = min_of<u64>(100, (times.busy - last.busy) * 100 / (times.total - last.total));
    // Half the old reading and half the new: over about a second, steady enough not to flap.
    r->cpu_busy = r->cpu_samples++ == 0 ? static_cast<u32>(busy) : (r->cpu_busy + static_cast<u32>(busy)) / 2;

    if (r->memory_limit < 100 && r->memory_load() + kAdaptiveMemoryMarginPercent >= r->memory_limit) {
        if (r->allowed > r->summary.jobs) {
            --r->allowed;
            ++r->summary.lowers;
        }
        return;
    }
    if (r->cpu_busy < r->cpu_target && r->allowed < r->summary.max_jobs && now - r->last_raise_ns >= 2 * r->adapt_interval_ns) {
        ++r->allowed;
        ++r->summary.raises;
        r->summary.peak_jobs = max_of(r->summary.peak_jobs, r->allowed);
        r->last_raise_ns = now;
    }
}

// Whether `action` may start in a slot above the floor: an action that peaked at more memory in
// an earlier build than is free now, short of the margin, waits for a slot within it instead.
static bool fits_above_floor(const Runner* r, u32 action) {
    u32 peak_mb = r->graph->actions[action].peak_mb;
    if (peak_mb == 0 || r->physical_bytes == 0) return true;
    u32 load = r->memory_load() + kAdaptiveMemoryMarginPercent;
    if (load >= 100) return false;
    return (u64{peak_mb} << 20) <= r->physical_bytes / 100 * (100 - load);
}

// ---------------------------------------------------------------- running one action

// Route::Stamp: the action's outputs are there already. One that is not fails the action.
static SpawnResult stamp_outputs(Arena* arena, const Graph& graph, const Action& action) {
    SpawnResult result = {};
    result.started = true;
    Text missing = {};
    text_init(&missing, arena);
    for (u32 f = action.outputs.first, f_end = f + action.outputs.count; f < f_end; ++f) {
        Str file = graph_str(&graph, graph.files[f]);
        if (file_touch(arena, file)) continue;
        put(&missing, "jcc-build: ");
        put(&missing, file);
        put(&missing, " was not written (--no-ispc-once runs ISPC's commands as UBT wrote them)\n");
        result.exit_code = 1;
    }
    result.output = text_str(&missing);
    return result;
}

// Has a worker do the compile. False if none did: the action's command is to run.
static bool worker_action(ActionRunner* runner, Arena* arena, const Graph& graph, const Action& action, SpawnResult* result) {
    CompileWorkers* workers = runner->workers;
    lock_acquire(&workers->lock);
    bool have = !workers->off && (workers->idle_count != 0 || workers->count < kMaxJobs);
    u32 index = !have ? 0 : workers->idle_count != 0 ? workers->idle[--workers->idle_count] : workers->count++;
    lock_release(&workers->lock);
    if (!have) return false;
    WorkerProcess* worker = &workers->processes[index];
    bool started = false;
    if (!worker->running) {
        SpawnDesc desc = {};
        desc.command_path = workers->program;
        desc.arguments = str_from_cstr(jcc::kWorkerFlag);
        desc.below_normal_priority = true;
        started = worker_start(&runner->spawner, arena, desc, worker);
    }
    bool ran = false;
    if (worker->running) {
        Text text = {};
        text_init(&text, arena);
        Str cwd = graph_str(&graph, action.working_dir);
        jcc::WorkerRequest request = {};
        text.chars.push_n(sizeof(request));
        put(&text, cwd);
        ArgCursor cursor = args_begin(graph_str(&graph, action.command_args));
        Array<Str> args = {};
        args.init(arena);
        Str arg = {};
        while (args_next(&cursor, arena, &arg)) args.push(arg);
        for (Str a : args) {
            put(&text, a);
            put_char(&text, '\0');
        }
        request.magic = jcc::kWorkerRequestMagic;
        request.cwd_size = static_cast<u32>(cwd.len);
        request.args_size = static_cast<u32>(text.chars.count - sizeof(request) - cwd.len);
        std::memcpy(text.chars.data, &request, sizeof(request));
        ran = worker_run(worker, arena, {reinterpret_cast<const u8*>(text.chars.data), text.chars.count}, result);
    }
    lock_acquire(&workers->lock);
    if (started) ++workers->starts;
    else if (!worker->running && !ran && workers->starts == 0) workers->off = true;
    ran ? ++workers->ran : ++workers->given_back;
    workers->idle[workers->idle_count++] = index;
    lock_release(&workers->lock);
    return ran;
}

void compile_workers_stop(CompileWorkers* workers) {
    for (u32 i = 0; i < workers->count; ++i) {
        if (workers->processes[i].running) worker_stop(&workers->processes[i]);
    }
}

bool write_response_file(Arena* arena, const Graph& graph, const Action& action, SpawnResult* result) {
    if (action.response_file.value == 0) return true;
    const Str path = graph_str(&graph, action.response_file);
    Temp temp = temp_begin(arena);
    Text text = {};
    text_init(&text, arena);
    for (u32 k = action.rsp.first, end = k + action.rsp.count; k < end; ++k) {
        put_arg(&text, graph_str(&graph, graph.rsp_args[k]));
        put_char(&text, '\n');
    }
    const bool written = file_write(arena, path, text_str(&text));
    temp_end(temp);
    if (written) return true;
    text_init(&text, arena);
    put(&text, "jcc-build: cannot write ");
    put(&text, path);
    put_char(&text, '\n');
    result->started = true;
    result->exit_code = 1;
    result->output = text_str(&text);
    return false;
}

SpawnResult run_action(void* context, Arena* arena, const Graph& graph, u32 index) {
    ActionRunner* runner = static_cast<ActionRunner*>(context);
    const Action& action = graph.actions[index];
    if (action.route == Route::Group) {
        SpawnResult result = {};
        result.started = true;
        return result;
    }
    if (action.route == Route::Stamp) return stamp_outputs(arena, graph, action);
    SpawnResult unwritten = {};
    if (!write_response_file(arena, graph, action, &unwritten)) return unwritten;
    if (action.route == Route::Worker && runner->workers) {
        SpawnResult result = {};
        if (worker_action(runner, arena, graph, action, &result)) return result;
    }
    // Every other action is the command as the build system wrote it.
    SpawnDesc desc = {};
    Array<SpawnVar> vars = {};
    vars.init(arena);
    for (u32 v = graph.env_sets[action.environment].first, end = v + graph.env_sets[action.environment].count; v < end; ++v)
        vars.push({graph_str(&graph, graph.env_set_vars[v].name), graph_str(&graph, graph.env_set_vars[v].value)});
    desc.environment = vars.slice();
    desc.command_path = graph_str(&graph, action.command_path);
    desc.arguments = graph_str(&graph, action.command_args);
    desc.working_dir = graph_str(&graph, action.working_dir);
    desc.below_normal_priority = true;  // as UBT's executors do, so a build leaves the machine usable
    desc.inherit_stdio = action.route == Route::Console;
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

// The lines printed for a finished action, as UBT's ActionLogger prints them: "[3/120] Compile
// [x64] Actor.cpp" for every action, then its output. An action whose tool names its input
// itself, as cl does (bShouldOutputStatusDescription false), has that first line of its output
// in place of its status, and the rest after. One an agent ran ends " (remote)".
static void put_status(Text* text, const Runner* r, u32 sequence, const Action& action, Str status) {
    put_char(text, '[');
    put_u64(text, sequence);
    put_char(text, '/');
    put_u64(text, r->shown_total);
    put(text, "] ");
    Str description = graph_str(r->graph, action.description);
    put(text, description);
    if (description.len != 0) put_char(text, ' ');
    put(text, status);
}

static Str report_text(Runner* r, Arena* arena, u32 index, const SpawnResult& spawn, u32 sequence, bool remote) {
    const Graph& graph = *r->graph;
    const Action& action = graph.actions[index];
    const char* program = r->options.program ? r->options.program : "jcc-build";
    bool failed = !spawn.started || spawn.exit_code != 0;
    // (A console action's line was printed when it started.)
    bool show_status = (failed || !r->options.quiet) && action.route != Route::Console;
    bool show_log = failed || (!r->options.quiet && (action.flags & kActionShowLog));
    Str status = graph_str(&graph, action.status);
    Str log = spawn.output;
    if (!(action.flags & kActionShowStatus) && log.len != 0) {
        u64 end = 0;
        while (end < log.len && log.data[end] != '\n') ++end;
        u64 next = end < log.len ? end + 1 : end;
        if (end != 0 && log.data[end - 1] == '\r') --end;
        if (end != 0) status = Str{log.data, end};
        log = Str{log.data + next, log.len - next};
    }
    Text text = {};
    text_init(&text, arena);
    if (show_status) {
        put_status(&text, r, sequence, action, status);
        if (remote) put(&text, " (remote)");
        put_char(&text, '\n');
    }
    if (show_log && log.len != 0) {
        put(&text, log);
        if (log.data[log.len - 1] != '\n') put_char(&text, '\n');
    }
    if (!spawn.started) {
        put(&text, program);
        put(&text, ": could not start ");
        put(&text, graph_str(&graph, action.command_path));
        put(&text, " (system error ");
        put_u64(&text, spawn.os_error);
        put(&text, ")\n");
    } else if (failed) {
        put(&text, program);
        put(&text, ": ");
        put(&text, graph_str(&graph, action.status));
        put(&text, " failed with exit code ");
        put_i64(&text, spawn.exit_code);
        put_char(&text, '\n');
    }
    return text_str(&text);
}

// Prints, or keeps for later while an action has the console. Holds the lock.
static void print_text(Runner* r, Str text) {
    if (r->console_busy) put(&r->held, text);
    else if (text.len) jcc::os_write_stdout({reinterpret_cast<const u8*>(text.data), text.len});
}

// Starts the bookkeeping for `index`, which the caller has taken off a heap. Holds the lock.
static void begin_action(Runner* r, Arena* arena, u32 index, bool remote) {
    ActionResult* result = &r->results[index];
    result->state = ActionState::Running;
    result->remote = remote;
    if (result->sequence == 0) result->sequence = ++r->started;
    result->start_ns = jcc::os_now_ns() - r->started_ns;
    r->summary.peak_running = max_of(r->summary.peak_running, ++r->running);
    if (!remote) ++r->running_local;
    const Action& action = r->graph->actions[index];
    if (action.route != Route::Console) return;
    // Its pool holds one action, so nobody else has the console.
    ++r->shown;
    if (!r->options.quiet) {
        Text text = {};
        text_init(&text, arena);
        put_status(&text, r, r->shown, action, graph_str(r->graph, action.status));
        put_char(&text, '\n');
        print_text(r, text_str(&text));
    }
    r->console_busy = true;
}

// Records how `index` ended and readies what waited on it. Takes and releases the lock.
static void end_action(Runner* r, Arena* arena, u32 index, const SpawnResult& spawn, bool remote) {
    Graph* graph = r->graph;
    bool ok = spawn.started && spawn.exit_code == 0;
    const Action& action = graph->actions[index];
    if (!ok && (action.flags & kActionDeleteOutputsOnError)) {
        // A failed compiler can leave a truncated object file that looks up to date.
        for (u32 f = action.outputs.first; f < action.outputs.first + action.outputs.count; ++f)
            file_delete(arena, graph_str(graph, graph->files[f]));
    }

    lock_acquire(&r->lock);
    ActionResult* result = &r->results[index];
    result->exit_code = spawn.exit_code;
    result->os_error = spawn.os_error;
    result->wall_ns = spawn.wall_ns;
    result->cpu_ns = spawn.cpu_ns;
    result->peak_bytes = spawn.peak_bytes;
    result->state = ok ? ActionState::Succeeded : ActionState::Failed;
    r->summary.cpu_ns += spawn.cpu_ns;
    r->summary.busy_ns += spawn.wall_ns;
    if (remote) ++r->summary.remote;
    --r->running;
    if (!remote) --r->running_local;
    ++r->finished;
    // Numbered in the order actions finish, so the numbers on screen count up.
    const bool silent = ok && (spawn.up_to_date || action.route == Route::Group);
    Str text = {};
    if (!silent) {
        if (action.route != Route::Console) ++r->shown;
        text = report_text(r, arena, index, spawn, r->shown, remote);
    } else if (action.route != Route::Group) {
        --r->shown_total;
        ++r->summary.up_to_date;
    }
    pool_release(r, arena, action.pool);
    if (ok) {
        r->summary.succeeded += !silent;
        for (u32 e = action.dependents.first, e_end = e + action.dependents.count; e < e_end; ++e) {
            u32 after = graph->reverse_edges[e];
            // An action skipped because the run is stopping no longer waits on anything.
            if (--r->missing[after] == 0 && r->results[after].state == ActionState::Waiting) ready_push(r, arena, after);
        }
    } else {
        ++r->summary.failed;
        skip_dependents(r, arena, index);
        if (r->options.stop_on_error && !r->stopping && r->summary.failed > r->options.failures_allowed) {
            r->stopping = true;
            for (u32 i = 0; i < r->total; ++i) {
                ActionState state = r->results[i].state;
                if (state == ActionState::Waiting || state == ActionState::Ready) skip(r, i);
            }
            r->ready_count = 0;
            r->ready_remote_count = 0;
            for (u32 pool = 0; pool < graph->pool_depths.count; ++pool) r->pool_waiting_count[pool] = 0;
            remote_demand(r);
        }
    }
    // Printed under the lock so the lines of two actions never interleave.
    if (action.route == Route::Console) {
        r->console_busy = false;
        print_text(r, text_str(&r->held));
        r->held.chars.clear();
    }
    print_text(r, text);
    cond_wake_all(&r->changed);
    lock_release(&r->lock);
}

static void wait_for_go(Runner* r) {
    while (!r->go) cond_wait(&r->changed, &r->lock);
}

// A job slot on this machine.
static void local_worker(Worker* worker) {
    Runner* r = worker->runner;
    Arena* arena = &worker->arena;

    lock_acquire(&r->lock);
    wait_for_go(r);
    for (;;) {
        while (r->ready_count == 0 && r->ready_remote_count == 0 && r->finished != r->total) cond_wait(&r->changed, &r->lock);
        if (r->ready_count == 0 && r->ready_remote_count == 0) break;  // everything has finished

        // The memory brake. One action always runs, or a machine that is simply full would
        // never build anything. Nothing wakes a held worker when memory frees up, so it looks
        // again a few times a second. Actions on agents use no memory here.
        if (r->running_local != 0 && r->memory_limit < 100 && r->memory_load() >= r->memory_limit) {
            if (!r->holding) ++r->summary.memory_holds;
            r->holding = true;
            cond_wait_ms(&r->changed, &r->lock, 250);
            continue;
        }
        r->holding = false;

        // Above the floor, a slot is taken only once the controller has opened it. A worker
        // without one looks again each interval, and on any change.
        if (r->running_local >= r->summary.jobs) {
            adapt(r);
            if (r->running_local >= r->allowed || !fits_above_floor(r, ready_peek(r))) {
                cond_wait_ms(&r->changed, &r->lock, static_cast<u32>(r->adapt_interval_ns / 1000000));
                continue;
            }
        }

        u32 index = ready_pop(r);
        begin_action(r, arena, index, false);
        lock_release(&r->lock);

        SpawnResult spawn = r->run_action(r->context, arena, *r->graph, index);
        end_action(r, arena, index, spawn, false);
        arena_reset(arena);
        lock_acquire(&r->lock);
    }
    lock_release(&r->lock);
    cond_wake_all(&r->changed);
}

// A slot on the agents: sends the most urgent action no local slot has taken, once an agent
// wants work. take_slot waits for that without the lock, so the heap is looked at again after.
static void remote_worker(Worker* worker) {
    Runner* r = worker->runner;
    Arena* arena = &worker->arena;
    const RemoteRunner& remote = r->options.remote;
    bool have_slot = false;

    lock_acquire(&r->lock);
    wait_for_go(r);
    for (;;) {
        while (r->ready_remote_count == 0 && r->finished != r->total) cond_wait(&r->changed, &r->lock);
        if (r->ready_remote_count == 0) break;  // everything has finished
        if (!have_slot) {
            lock_release(&r->lock);
            have_slot = remote.take_slot(remote.context, 100);
            lock_acquire(&r->lock);
            continue;
        }
        have_slot = false;
        u32 index = heap_pop(*r->graph, r->ready_remote, &r->ready_remote_count);
        remote_demand(r);
        begin_action(r, arena, index, true);
        lock_release(&r->lock);

        SpawnResult spawn = remote.run(remote.context, arena, *r->graph, index);
        if (spawn.returned) {
            // Given back (the agent went away): it runs here, after what is ready already.
            lock_acquire(&r->lock);
            --r->running;
            ++r->summary.returned;
            r->local_only[index] = 1;
            r->results[index].remote = false;
            queue_ready(r, arena, index);  // (it has its place in its pool still)
            cond_wake_all(&r->changed);
        } else {
            end_action(r, arena, index, spawn, true);
            lock_acquire(&r->lock);
        }
        arena_reset(arena);
    }
    lock_release(&r->lock);
    cond_wake_all(&r->changed);
}

static void worker_main(void* param) {
    Worker* worker = static_cast<Worker*>(param);
    if (worker->remote) {
        remote_worker(worker);
    } else {
        local_worker(worker);
    }
}

u32 run_job_count(const RunOptions& options, u32 actions) {
    u32 jobs = options.jobs ? options.jobs : default_job_count();
    return max_of<u32>(1, min_of(jobs, min_of(actions, kMaxJobs)));
}

u32 run_max_job_count(const RunOptions& options, u32 actions) {
    u32 ceiling = options.max_jobs ? options.max_jobs : options.jobs ? options.jobs : default_max_job_count();
    return max_of(run_job_count(options, actions), min_of(ceiling, min_of(actions, kMaxJobs)));
}

bool run_graph(Graph* graph, const RunOptions& options, RunActionFn run_action, void* context,
               Slice<ActionResult>* results, RunSummary* summary) {
    u32 n = graph->actions.count;
    Runner* r = push_struct_zero<Runner>(&graph->arena);
    r->graph = graph;
    r->options = options;
    r->memory_limit = options.memory_limit_percent ? options.memory_limit_percent : kDefaultMemoryLimitPercent;
    r->memory_load = options.memory_load ? options.memory_load : memory_load_percent;
    u32 remote_slots = options.remote.take_slot && options.remote.run ? min_of(options.remote.slots, kMaxRemoteJobs) : 0;
    r->options.remote.slots = remote_slots;
    r->run_action = run_action;
    r->context = context;
    r->total = n;
    r->results = push_array_zero<ActionResult>(&graph->arena, n);  // zero is ActionState::Waiting
    r->missing = push_array<u32>(&graph->arena, u64{n} + 1);
    r->ready = push_array<u32>(&graph->arena, u64{n} + 1);
    r->ready_remote = push_array<u32>(&graph->arena, u64{n} + 1);
    r->local_only = push_array_zero<u8>(&graph->arena, u64{n} + 1);
    const u32 pools = graph->pool_depths.count;
    r->pool_waiting = push_array<u32>(&graph->arena, u64{n} + 1);
    r->pool_first = push_array_zero<u32>(&graph->arena, u64{pools} + 1);
    r->pool_waiting_count = push_array_zero<u32>(&graph->arena, pools);
    r->pool_running = push_array_zero<u32>(&graph->arena, pools);
    text_init(&r->held, &graph->arena);
    lock_init(&r->lock);
    cond_init(&r->changed);
    for (u32 i = 0; i < n; ++i) {
        ++r->pool_first[graph->actions[i].pool + 1];
        r->shown_total += graph->actions[i].route != Route::Group;
    }
    for (u32 pool = 0; pool < pools; ++pool) r->pool_first[pool + 1] += r->pool_first[pool];
    for (u32 i = 0; i < n; ++i) r->missing[i] = graph->actions[i].prereqs.count;
    for (u32 i = 0; i < n; ++i) {
        if (r->missing[i] == 0) ready_push(r, &graph->scratch, i);
    }

    u32 jobs = run_job_count(options, n);
    r->summary.jobs = jobs;
    r->summary.max_jobs = run_max_job_count(options, n);
    r->summary.peak_jobs = jobs;
    r->allowed = jobs;
    r->cpu_target = options.cpu_target_percent ? options.cpu_target_percent : kDefaultCpuTargetPercent;
    r->adapt_interval_ns = u64{options.adapt_interval_ms ? options.adapt_interval_ms : kDefaultAdaptIntervalMs} * 1000000;
    r->cpu_times = options.cpu_times ? options.cpu_times : cpu_times;
    if (r->summary.max_jobs > jobs && r->memory_limit < 100) r->physical_bytes = physical_memory_bytes();
    u32 local_slots = r->summary.max_jobs;
    r->started_ns = jcc::os_now_ns();

    Worker* workers = push_array_zero<Worker>(&graph->arena, u64{local_slots} + remote_slots);
    u32 running_workers = 0;
    for (u32 i = 0; i < local_slots + remote_slots && n != 0; ++i) {
        Worker* worker = &workers[i];
        worker->runner = r;
        worker->remote = i >= local_slots;
        if (!arena_init(&worker->arena, {.reserve_size = kWorkerArenaReserve, .name = "scheduler worker"})) break;
        if (!jcc::os_thread_start(&worker->thread, worker_main, worker)) {
            arena_destroy(&worker->arena);
            break;
        }
        ++running_workers;
    }
    // From here until the workers are done, nothing may use the heap. os_thread_start returns
    // once a thread is past the runtime's start-up, which may allocate; the workers hold off until
    // the heap is sealed, so all their work is checked.
    lock_acquire(&r->lock);
    heap_seal();
    r->go = true;
    cond_wake_all(&r->changed);
    lock_release(&r->lock);
    for (u32 i = 0; i < running_workers; ++i) jcc::os_thread_join(&workers[i].thread);
    heap_unseal();
    for (u32 i = 0; i < running_workers; ++i) arena_destroy(&workers[i].arena);

    r->summary.wall_ns = jcc::os_now_ns() - r->started_ns;
    *results = Slice<ActionResult>{r->results, n};
    *summary = r->summary;
    // With no worker at all (thread creation failed) nothing ran, which is not success.
    return r->finished == n && r->summary.failed == 0 && r->summary.skipped == 0;
}

}  // namespace uc::exec
