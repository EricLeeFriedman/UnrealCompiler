#include "exec/ninja_plan.h"

#include "base/hash.h"
#include "exec/cmdline.h"
#include "exec/ninja_deps.h"
#include "exec/sys.h"

#include <cstring>

namespace uc::exec {

bool ninja_plan_init(NinjaPlan* plan) {
    if (!arena_init(&plan->arena, {.reserve_size = gigabytes(8), .name = "ninja plan"})) return false;
    plan->times.init(&plan->arena);
    plan->states.init(&plan->arena);
    plan->deps.init(&plan->arena);
    plan->order.init(&plan->arena);
    plan->action_edges.init(&plan->arena);
    plan->after_only.init(&plan->arena);
    return true;
}

void ninja_plan_destroy(NinjaPlan* plan) {
    arena_destroy(&plan->arena);
    *plan = {};
}

// ---------------------------------------------------------------- the files' times

// Looking at a file costs some tens of microseconds, and a large build has tens of thousands: they are
// shared out to a few threads.
static const u32 kFilesPerThread = 512;
static const u32 kMaxTimeThreads = 16;

struct TimeJob {
    const NinjaFile* file;
    const u32* nodes;
    u32 count;
    u64* times;  // per node
    Arena* scratch;
    Arena own;  // what `scratch` is for a thread
    ucc::OsThread thread;
    bool started;
};
UC_ASSERT_PLAIN_DATA(TimeJob);

static void time_files(void* param) {
    TimeJob* job = static_cast<TimeJob*>(param);
    for (u32 i = 0; i < job->count; ++i)
        job->times[job->nodes[i]] = file_time(job->scratch, ninja_node_text(job->file, job->nodes[i]));
}

static void read_times(NinjaPlan* plan, NinjaFile* file, Slice<u32> nodes) {
    const u32 count = static_cast<u32>(nodes.count);
    const u32 threads = min_of(min_of(ucc::os_cpu_count(), kMaxTimeThreads), count / kFilesPerThread + 1);
    TimeJob jobs[kMaxTimeThreads] = {};
    u32 first = 0;
    for (u32 t = 0; t < threads; ++t) {
        TimeJob* job = &jobs[t];
        const u32 end = static_cast<u32>(u64{count} * (t + 1) / threads);
        job->file = file;
        job->nodes = nodes.data + first;
        job->count = end - first;
        job->times = plan->times.data;
        first = end;
        job->scratch = &file->scratch;
        // (The last share is this thread's.)
        if (t + 1 < threads && arena_init(&job->own, {.reserve_size = megabytes(64), .name = "file times"})) {
            job->scratch = &job->own;
            job->started = ucc::os_thread_start(&job->thread, time_files, job);
        }
        if (!job->started) time_files(job);
    }
    for (u32 t = 0; t < threads; ++t) {
        if (jobs[t].started) ucc::os_thread_join(&jobs[t].thread);
        if (jobs[t].own.base) arena_destroy(&jobs[t].own);
    }
}

// ---------------------------------------------------------------- what is out of date

enum Visit : u8 { kUnseen, kOpen, kDone };

// The nodes an edge's compiler said it read, from the log or from the file it wrote. False, with a reason to
// run it, if that is not known.
static bool find_deps(NinjaPlan* plan, NinjaFile* file, const NinjaLog* log, u32 edge) {
    NinjaEdgeState* state = &plan->states[edge];
    const NinjaEdge& e = file->edges[edge];
    const u32 output = file->paths[e.outputs.first].node;
    state->deps.first = plan->deps.count;
    Arena* arena = &file->arena;  // (ninja_node uses the scratch)
    if (ninja_edge_var(file, arena, edge, "deps").len != 0) {
        const NinjaRecord* record = ninja_log_find(log, output);
        if (!record || !record->has_deps) {
            state->reason = "has no list of the files it was made from";
            state->reason_node = output;
            return false;
        }
        plan->deps.append(log->deps.data + record->deps.first, record->deps.count);
        state->deps.count = record->deps.count;
        return true;
    }
    const Str depfile = ninja_edge_var(file, arena, edge, "depfile");
    if (depfile.len == 0) return true;
    Str text = {};
    if (!file_read(arena, depfile, &text)) {
        state->reason = "has no depfile";
        state->reason_node = output;
        return false;
    }
    Array<Str> paths = {};
    paths.init(arena);
    depfile_read(arena, text, &paths);
    for (Str path : paths) plan->deps.push(ninja_node(file, path));
    state->deps.count = plan->deps.count - state->deps.first;
    return true;
}

static void set_dirty(NinjaEdgeState* state, bool must_run, const char* reason, u32 node) {
    if (!state->dirty || (must_run && !state->must_run)) {
        state->reason = reason;
        state->reason_node = node;
    }
    state->dirty = true;
    state->must_run |= must_run;
}

static u64 command_hash(const NinjaFile* file, Arena* arena, u32 edge) {
    Temp temp = temp_begin(arena);
    const Str command = ninja_edge_var(file, arena, edge, "command", true);
    const Str rsp = ninja_edge_var(file, arena, edge, "rspfile_content", true);
    const u64 hash = hash_str(rsp, hash_str(command));
    temp_end(temp);
    return hash;
}

static bool edge_flag(const NinjaFile* file, Arena* arena, u32 edge, const char* name) {
    Temp temp = temp_begin(arena);
    const bool set = ninja_edge_var(file, arena, edge, name).len != 0;
    temp_end(temp);
    return set;
}

// One edge, once those before it are done.
static void decide(NinjaPlan* plan, const NinjaFile* file, const NinjaLog* log, u32 edge) {
    NinjaEdgeState* state = &plan->states[edge];
    const NinjaEdge& e = file->edges[edge];
    u64* times = plan->times.data;
    u64 newest = 0;
    u32 newest_node = 0;
    if (state->reason) set_dirty(state, true, state->reason, state->reason_node);  // from find_deps
    auto read = [&](u32 node, bool after_only) {
        const u32 producer = file->producer[node];
        if (producer == edge + 1) return;
        if (producer != 0) state->waits |= plan->states[producer - 1].waits;
        if (after_only) return;
        if (producer != 0 && plan->states[producer - 1].dirty) set_dirty(state, false, "is made again", node);
        if (times[node] == 0 && producer == 0) set_dirty(state, true, "is gone", node);
        if (times[node] > newest) {
            newest = times[node];
            newest_node = node;
        }
    };
    for (u32 i = 0; i < e.inputs.count; ++i) read(file->paths[e.inputs.first + i].node, i >= e.inputs.count - e.order_only);
    for (u32 i = 0; i < state->deps.count; ++i) read(plan->deps[state->deps.first + i], false);

    if (ninja_is_phony(e)) {
        // A phony output is as new as the newest file behind it, unless there is a file of its name. One with
        // nothing behind it, and no such file, is always out of date.
        for (u32 i = 0; i < e.outputs.count; ++i) {
            const u32 node = file->paths[e.outputs.first + i].node;
            if (times[node] != 0) continue;
            if (e.inputs.count == 0) set_dirty(state, true, "has no file and nothing makes it", node);
            times[node] = newest;
        }
        state->waits |= state->dirty;
        return;
    }

    state->command = command_hash(file, &plan->arena, edge);
    const bool restat = edge_flag(file, &plan->arena, edge, "restat");
    const bool generator = edge_flag(file, &plan->arena, edge, "generator");
    const bool has_log_deps = edge_flag(file, &plan->arena, edge, "deps");
    for (u32 i = 0; i < e.outputs.count; ++i) {
        const u32 node = file->paths[e.outputs.first + i].node;
        const NinjaRecord* record = ninja_log_find(log, node);
        if (times[node] == 0) set_dirty(state, true, "is missing", node);
        // (A command that leaves an unchanged output alone leaves it older than what it read.)
        else if (!(restat && record) && newest > times[node]) set_dirty(state, true, "is newer", newest_node);
        if (!record) {
            if (!generator) set_dirty(state, true, "was not made by this build", node);
            continue;
        }
        if (!generator && record->command != state->command) set_dirty(state, true, "was made by another command", node);
        // The output may be newer than what it was made from even so: a command that failed can have written it.
        if (newest > record->started) set_dirty(state, true, "changed since", newest_node);
        if (i == 0 && has_log_deps && times[node] > record->output_time) set_dirty(state, true, "was written by something else", node);
    }
    state->waits |= state->dirty;
    plan->dirty_count += state->dirty;
}

struct Step {
    u32 edge;
    u32 next;  // of its inputs, then its deps, then its validations
};
UC_ASSERT_PLAIN_DATA(Step);

bool ninja_plan_make(NinjaPlan* plan, NinjaFile* file, const NinjaLog* log, Slice<u32> targets, NinjaError* error) {
    Arena* arena = &plan->arena;
    plan->states.init_zero(arena, file->edges.count);
    Array<u32> roots = {};  // the targets, and the validations of the edges they need
    roots.init(arena);
    roots.append(targets.data, static_cast<u32>(targets.count));
    Array<Step> stack = {};
    stack.init(arena);

    // The edges behind the targets, each after those it reads from. What a compiler said it read counts: a header
    // another edge makes is made first.
    for (u32 r = 0; r < roots.count; ++r) {
        const u32 producer = file->producer[roots[r]];
        if (producer == 0 || plan->states[producer - 1].visit != kUnseen) continue;
        stack.push({producer - 1, 0});
        while (stack.count != 0) {
            Step* step = &stack.last();
            const u32 edge = step->edge;
            const NinjaEdge& e = file->edges[edge];
            NinjaEdgeState* state = &plan->states[edge];
            if (state->visit == kUnseen) {
                state->visit = kOpen;
                find_deps(plan, file, log, edge);
                for (u32 v = 0; v < e.validations.count; ++v) roots.push(file->paths[e.validations.first + v].node);
            }
            const u32 next = step->next++;
            if (next >= e.inputs.count + state->deps.count) {
                state->visit = kDone;
                plan->order.push(edge);
                stack.pop();
                continue;
            }
            const u32 node = next < e.inputs.count ? file->paths[e.inputs.first + next].node : plan->deps[state->deps.first + next - e.inputs.count];
            const u32 before = file->producer[node];
            // (A list of files read can name the file it made, a precompiled header's for one.)
            if (before == 0 || before == edge + 1 || plan->states[before - 1].visit == kDone) continue;
            if (plan->states[before - 1].visit == kOpen) {
                *error = {"files depend on each other in a circle, through", ninja_node_text(file, node), {}, 0};
                return false;
            }
            stack.push({before - 1, 0});
        }
    }

    // The files all of that is about, looked at together.
    const u32 node_count = ninja_node_count(file);
    plan->times.init_zero(arena, node_count);
    u8* seen = push_array_zero<u8>(arena, node_count);
    seen[0] = 1;
    Array<u32> nodes = {};
    nodes.init(arena);
    auto add = [&](u32 node) {
        if (!seen[node]) nodes.push(node);
        seen[node] = 1;
    };
    for (u32 node : roots) add(node);
    for (u32 edge : plan->order) {
        const NinjaEdge& e = file->edges[edge];
        for (u32 i = 0; i < e.outputs.count; ++i) add(file->paths[e.outputs.first + i].node);
        for (u32 i = 0; i < e.inputs.count; ++i) add(file->paths[e.inputs.first + i].node);
        for (u32 i = 0; i < plan->states[edge].deps.count; ++i) add(plan->deps[plan->states[edge].deps.first + i]);
    }
    read_times(plan, file, nodes.slice());

    for (u32 node : roots) {
        if (file->producer[node] == 0 && plan->times[node] == 0) {
            *error = {"a target is missing, and nothing makes it:", ninja_node_text(file, node), {}, 0};
            return false;
        }
    }
    for (u32 edge : plan->order) {
        const NinjaEdge& e = file->edges[edge];
        for (u32 i = 0; i < e.inputs.count; ++i) {
            const u32 node = file->paths[e.inputs.first + i].node;
            if (file->producer[node] == 0 && plan->times[node] == 0) {
                *error = {"a file is missing, and nothing makes it:", ninja_node_text(file, node), {}, 0};
                return false;
            }
        }
        decide(plan, file, log, edge);
    }
    return true;
}

// ---------------------------------------------------------------- the graph

#ifndef _WIN32
// A command a shell would only split at its spaces, and whose program is named by its path.
static bool is_plain(Str command) {
    if (command.len == 0 || command.data[0] != '/') return false;
    for (u64 i = 0; i < command.len; ++i) {
        const char c = command.data[i];
        const bool plain = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || std::strchr("_./+,:=@%- ", c);
        if (!plain || c == 0) return false;
    }
    return true;
}
#endif

// A command as the scheduler starts it. On Windows a command is a program and its arguments, as Ninja has it;
// elsewhere it is for the shell.
static void set_command(Graph* graph, Action* action, Str command) {
    Arena* arena = &graph->scratch;
    while (command.len != 0 && command.data[0] == ' ') command = Str{command.data + 1, command.len - 1};
#ifndef _WIN32
    if (!is_plain(command)) {
        Text args = {};
        text_init(&args, arena);
        put_arg(&args, str_lit("-c"));
        put_arg(&args, command);
        action->command_path = strtab_intern(&graph->strings, str_lit("/bin/sh"));
        action->command_args = strtab_intern(&graph->strings, text_str(&args));
        return;
    }
#endif
    const bool quoted = command.len != 0 && command.data[0] == '"';
    u64 end = quoted ? 1 : 0;
    while (end < command.len && command.data[end] != (quoted ? '"' : ' ')) ++end;
    const Str program = {command.data + quoted, end - quoted};
    end += quoted && end < command.len;
    while (end < command.len && command.data[end] == ' ') ++end;
    action->command_path = strtab_intern(&graph->strings, program_find(arena, program));
    action->command_args = strtab_intern(&graph->strings, Str{command.data + end, command.len - end});
}

static bool contains(Str text, Str word) {
    for (u64 i = 0; i + word.len <= text.len; ++i) {
        if (std::memcmp(text.data + i, word.data, word.len) == 0) return true;
    }
    return false;
}

static const u32 kUnknownCostMs = 1000;

bool ninja_plan_graph(NinjaPlan* plan, const NinjaFile* file, const NinjaLog* log, bool verbose, Graph* graph, GraphError* error) {
    Arena* arena = &graph->scratch;
    Temp temp = temp_begin(arena);
    u32* actions = push_array_zero<u32>(arena, u64{file->edges.count} + 1);  // per edge: its action + 1
    u32* last_reader = push_array_zero<u32>(arena, u64{file->edges.count} + 1);  // per edge: the action + 1 that last waited on it
    const StrId cwd = strtab_intern(&graph->strings, str_from_cstr(ucc::os_to_utf8(arena, ucc::os_cwd(arena))));
    for (u32 i = 1; i < file->pools.count; ++i) graph->pool_depths.push(file->pools[i].depth);

    for (u32 edge : plan->order) {
        const NinjaEdgeState& state = plan->states[edge];
        if (!state.waits) continue;
        const NinjaEdge& e = file->edges[edge];
        Action action = {};
        action.id = graph->actions.count;
        action.working_dir = cwd;

        // Everything it waits on, once each: first what it reads, then what only comes before it.
        action.prereqs.first = graph->edges.count;
        auto wait = [&](u32 node, bool after_only) {
            const u32 producer = file->producer[node];
            if (producer == 0 || producer == edge + 1 || !plan->states[producer - 1].waits || last_reader[producer] == action.id + 1) return;
            last_reader[producer] = action.id + 1;
            graph->edges.push(actions[producer - 1] - 1);
            plan->after_only.push(after_only);
        };
        const u32 reads = e.inputs.count - e.order_only;
        for (u32 i = 0; i < reads; ++i) wait(file->paths[e.inputs.first + i].node, false);
        for (u32 i = 0; i < state.deps.count; ++i) wait(plan->deps[state.deps.first + i], false);
        for (u32 i = reads; i < e.inputs.count; ++i) wait(file->paths[e.inputs.first + i].node, true);
        action.prereqs.count = graph->edges.count - action.prereqs.first;

        action.outputs.first = graph->files.count;
        if (state.dirty && !ninja_is_phony(e)) {
            Temp one = temp_begin(arena);
            const Str command = ninja_edge_var(file, arena, edge, "command", true);
            const Str description = ninja_edge_var(file, arena, edge, "description");
            const Str rule = ninja_str(file, file->rules[e.rule].name);
            set_command(graph, &action, command);
            action.status = strtab_intern(&graph->strings, verbose || description.len == 0 ? command : description);
            action.flags = kActionShowStatus | kActionShowLog;
            action.pool = e.pool;
            if (e.pool == kNinjaConsolePool) action.route = Route::Console;
            // (CMake's names for its rules: CXX_COMPILER__target, CXX_EXECUTABLE_LINKER__target.)
            if (ninja_edge_var(file, arena, edge, "deps").len != 0) action.kind = ActionKind::Compile;
            else if (contains(rule, str_lit("_LINKER"))) action.kind = ActionKind::Link;
            temp_end(one);
            for (u32 i = 0; i < e.outputs.count; ++i) graph->files.push(strtab_intern(&graph->strings, ninja_str(file, file->paths[e.outputs.first + i].text)));
            action.outputs.count = e.outputs.count;
            const NinjaRecord* record = ninja_log_find(log, file->paths[e.outputs.first].node);
            action.cost_ms = kUnknownCostMs;
            if (record) {
                action.cost_ms = max_of<u32>(record->wall_ms, 1);
                action.peak_mb = record->peak_mb;
                action.flags |= kActionTimed;
                ++graph->timed_count;
            }
        } else {
            action.route = Route::Group;
        }
        graph->actions.push(action);
        plan->action_edges.push(edge);
        actions[edge] = graph->actions.count;
    }
    temp_end(temp);
    return graph_link(graph, error);
}

}  // namespace uc::exec
