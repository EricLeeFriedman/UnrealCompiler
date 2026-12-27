#include "exec/ninja_run.h"

#include "exec/ninja_deps.h"
#include "exec/text.h"

namespace uc::exec {

SpawnResult ninja_run_action(void* context, Arena* arena, const Graph& graph, u32 index) {
    NinjaRun* run = static_cast<NinjaRun*>(context);
    const NinjaPlan& plan = *run->plan;
    const Action& action = graph.actions[index];
    const u32 edge_index = plan.action_edges[index];
    const NinjaEdge& edge = run->file->edges[edge_index];
    const NinjaEdgeState& state = plan.states[edge_index];
    SpawnResult result = {};
    result.started = true;

    bool needed = state.must_run;
    for (u32 e = action.prereqs.first, end = e + action.prereqs.count; e < end && !needed; ++e)
        needed = !plan.after_only[e] && run->changed[graph.edges[e]];
    if (action.route == Route::Group || !needed) {
        run->changed[index] = needed && ninja_is_phony(edge);
        result.up_to_date = true;
        return result;
    }
    run->changed[index] = 1;
    if (run->dry_run) return result;

    // (Looked up under the lock: other threads add the names of headers to the same tables.)
    lock_acquire(&run->lock);
    const Str rspfile = ninja_edge_var(run->file, arena, edge_index, "rspfile");
    const Str rsp = rspfile.len == 0 ? Str{} : ninja_edge_var(run->file, arena, edge_index, "rspfile_content", true);
    const Str deps_kind = ninja_edge_var(run->file, arena, edge_index, "deps");
    const Str depfile = ninja_edge_var(run->file, arena, edge_index, "depfile");
    const Str prefix = ninja_edge_var(run->file, arena, edge_index, "msvc_deps_prefix");
    const bool restat = ninja_edge_var(run->file, arena, edge_index, "restat").len != 0;
    const bool generator = ninja_edge_var(run->file, arena, edge_index, "generator").len != 0;
    lock_release(&run->lock);

    if (rspfile.len != 0 && !file_write(arena, rspfile, rsp)) {
        Text text = {};
        text_init(&text, arena);
        put(&text, "cannot write ");
        put(&text, rspfile);
        put_char(&text, '\n');
        result.exit_code = 1;
        result.output = text_str(&text);
        return result;
    }
    const u64 started = file_clock();
    result = run_action(&run->runner, arena, graph, index);

    Array<Str> paths = {};
    paths.init(arena);
    const bool shows_includes = str_eq(deps_kind, str_lit("msvc"));
    if (shows_includes) result.output = show_includes_take(arena, result.output, prefix.len ? prefix : str_from_cstr(kIncludePrefix), &paths);

    u32* nodes = push_array<u32>(arena, edge.outputs.count);
    u64* times = push_array<u64>(arena, edge.outputs.count);
    bool written = false;
    const bool ok = result.started && result.exit_code == 0;
    for (u32 i = 0; i < edge.outputs.count; ++i) {
        const Str output = graph_str(&graph, graph.files[action.outputs.first + i]);
        nodes[i] = run->file->paths[edge.outputs.first + i].node;
        times[i] = file_time(arena, output);
        const bool is_written = times[i] != plan.times[nodes[i]];
        written |= is_written;
        // What a command that failed wrote would look up to date if the output was missing before.
        if (!ok && is_written && !generator) file_delete(arena, output);
    }
    if (!ok) {
        Text text = {};
        text_init(&text, arena);
        put(&text, "FAILED:");
        for (u32 i = 0; i < edge.outputs.count; ++i) {
            put_char(&text, ' ');
            put(&text, graph_str(&graph, graph.files[action.outputs.first + i]));
        }
        put_char(&text, '\n');
        lock_acquire(&run->lock);
        const Str command = ninja_edge_var(run->file, arena, edge_index, "command", true);
        lock_release(&run->lock);
        put(&text, command);
        put_char(&text, '\n');
        put(&text, result.output);
        result.output = text_str(&text);
        return result;
    }
    if (restat && !written) run->changed[index] = 0;

    if (deps_kind.len != 0 && !shows_includes && depfile.len != 0) {
        Str text = {};
        if (file_read(arena, depfile, &text)) depfile_read(arena, text, &paths);
        if (!run->keep_depfile) file_delete(arena, depfile);
    }
    if (rspfile.len != 0 && !run->keep_rsp) file_delete(arena, rspfile);

    NinjaRecord record = {};
    record.command = state.command;
    record.started = started;
    record.wall_ms = static_cast<u32>(min_of<u64>(result.wall_ns / 1000000, 0xFFFFFFFFull));
    record.peak_mb = static_cast<u32>(result.peak_bytes >> 20);
    record.has_deps = deps_kind.len != 0;
    u32* deps = push_array<u32>(arena, paths.count);
    lock_acquire(&run->lock);
    for (u32 i = 0; i < paths.count; ++i) deps[i] = ninja_node(run->file, paths[i]);
    if (!ninja_log_add(run->log, run->file, arena, {nodes, edge.outputs.count}, {times, edge.outputs.count}, record, {deps, paths.count}))
        run->log_failed = true;
    lock_release(&run->lock);
    return result;
}

}  // namespace uc::exec
