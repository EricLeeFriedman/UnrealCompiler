#include "exec/report.h"

#include "exec/cmdline.h"
#include "exec/sys.h"

namespace uc::exec {

static const u32 kTopGroups = 8;

// The PCH file an action builds, or empty.
static Str pch_file(const Graph& graph, u32 action) {
    for (u32 f = graph.actions[action].outputs.first, f_end = f + graph.actions[action].outputs.count; f < f_end; ++f) {
        Str file = graph_str(&graph, graph.files[f]);
        if (path_ends_with(file, str_lit(".pch"))) return file;
    }
    return Str{};
}

void put_analysis_summary(Text* text, const Graph& graph) {
    u32 n = graph.actions.count;
    u32 compiles = 0;
    u32 links = 0;
    for (u32 i = 0; i < n; ++i) {
        compiles += graph.actions[i].kind == ActionKind::Compile;
        links += graph.actions[i].kind == ActionKind::Link;
    }
    put(text, "ucc-build: ");
    put_u64(text, n);
    put(text, " actions (");
    put_u64(text, compiles);
    put(text, " compile, ");
    put_u64(text, links);
    put(text, " link, ");
    put_u64(text, n - compiles - links);
    put(text, " other), longest chain ");
    put_u64(text, graph.longest_chain);
    put_char(text, '\n');
    if (graph.compile_count == 0) return;

    u32 group_count = graph.groups.count - 1;
    u32 alone = 0;
    for (u32 g = 1; g < graph.groups.count; ++g) alone += graph.groups[g].count == 1;
    put(text, "ucc-build: ");
    put_u64(text, graph.compile_count);
    put(text, " translation units in ");
    put_u64(text, group_count);
    put(text, " groups with identical settings (");
    put_u64(text, alone);
    put(text, " alone in theirs)\n");

    // The largest groups, found by repeated selection: there are only a few to print.
    u32 previous_count = 0xFFFFFFFFu;
    u32 previous_index = 0;
    for (u32 shown = 0; shown < kTopGroups && shown < group_count; ++shown) {
        u32 best = 0;
        for (u32 g = 1; g < graph.groups.count; ++g) {
            const Group& group = graph.groups[g];
            // Next in the order (count descending, index ascending) after the one just shown.
            bool after_previous = group.count < previous_count || (group.count == previous_count && g > previous_index);
            if (!after_previous) continue;
            if (best == 0 || group.count > graph.groups[best].count) best = g;
        }
        if (best == 0) break;
        const Group& group = graph.groups[best];
        put(text, "ucc-build:   ");
        put_u64(text, group.count);
        put_char(text, ' ');
        put(text, graph_str(&graph, group.label));
        if (group.pch_action) {
            put(text, " (");
            put(text, path_leaf(pch_file(graph, group.pch_action - 1)));
            put_char(text, ')');
        }
        put_char(text, '\n');
        previous_count = group.count;
        previous_index = best;
    }

    if (graph.pch_count == 0) return;
    u32 most = 0;
    u32 with_pch = 0;
    for (u32 i = 0; i < n; ++i) {
        with_pch += graph.compiles[i].pch_action != 0;
        if (graph.compiles[i].creates_pch && (most == 0 || graph.compiles[i].pch_users > graph.compiles[most - 1].pch_users))
            most = i + 1;
    }
    put(text, "ucc-build: ");
    put_u64(text, graph.pch_count);
    put(text, " precompiled headers, included by ");
    put_u64(text, with_pch);
    put(text, " translation units; ");
    put(text, path_leaf(pch_file(graph, most - 1)));
    put(text, " by ");
    put_u64(text, graph.compiles[most - 1].pch_users);
    put_char(text, '\n');
}

void put_timing_summary(Text* text, const Graph& graph) {
    if (graph.timed_count == 0) return;
    put(text, "ucc-build: times from earlier runs for ");
    put_u64(text, graph.timed_count);
    put(text, " actions, ");
    put_u64(text, graph.estimated_count);
    put(text, " more estimated from their group; ");
    put_seconds(text, graph.total_cost_ms * 1000000);
    put(text, " s of work, critical path ");
    put_seconds(text, u64{graph.critical_path_ms} * 1000000);
    put(text, " s\n");
}

// `value` tenths as a number with one decimal: 317 -> "31.7".
static void put_tenths(Text* text, u64 value) {
    put_u64(text, value / 10);
    put_char(text, '.');
    put_char(text, static_cast<char>('0' + value % 10));
}

void put_parallelism(Text* text, const RunOptions& options, u32 actions) {
    CpuCores cores = cpu_cores();
    put(text, "ucc-build: CPU ");
    if (cores.physical != 0) {
        put_u64(text, cores.physical);
        put(text, " physical cores, ");
    }
    put_u64(text, cores.logical);
    put(text, " logical cores");
    u64 memory = physical_memory_bytes();
    if (memory != 0) {
        put(text, ", memory ");
        put_tenths(text, (memory * 10 + gigabytes(1) / 2) / gigabytes(1));
        put(text, " GB");
    }
    put_char(text, '\n');

    u32 jobs = run_job_count(options, actions);
    u32 asked = options.jobs ? options.jobs : default_job_count();
    const char* why = options.jobs ? "as --jobs asks" : cores.physical != 0 ? "one per physical core" : "one per logical core";
    put(text, "ucc-build: running up to ");
    put_u64(text, jobs);
    put(text, jobs == 1 ? " action at once, " : " actions at once, ");
    if (jobs == asked) {
        put(text, why);
    } else {
        put(text, jobs == actions ? "one per action of this build (" : "the most it runs (");
        put_u64(text, asked);
        put(text, " otherwise, ");
        put(text, why);
        put_char(text, ')');
    }
    u32 max_jobs = run_max_job_count(options, actions);
    if (max_jobs > jobs) {
        put(text, ", and up to ");
        put_u64(text, max_jobs);
        put(text, " while the CPU is less than ");
        put_u64(text, options.cpu_target_percent ? options.cpu_target_percent : kDefaultCpuTargetPercent);
        put(text, "% busy");
    }
    if (options.remote.take_slot && options.remote.run && options.remote.slots != 0) {
        put(text, ", and up to ");
        put_u64(text, min_of(options.remote.slots, kMaxRemoteJobs));
        put(text, " more on Unreal Build Accelerator agents");
    }
    u32 memory_limit = options.memory_limit_percent ? options.memory_limit_percent : kDefaultMemoryLimitPercent;
    if (memory_limit < 100) {
        put(text, "; no new action starts while ");
        put_u64(text, memory_limit);
        put(text, "% or more of memory is in use");
    }
    put_char(text, '\n');
}

void put_run_summary(Text* text, const RunSummary& summary) {
    put(text, "ucc-build: ");
    put_u64(text, summary.succeeded);
    put(text, " succeeded, ");
    put_u64(text, summary.failed);
    put(text, " failed, ");
    put_u64(text, summary.skipped);
    put(text, " skipped in ");
    put_seconds(text, summary.wall_ns);
    put(text, " s (");
    put_seconds(text, summary.cpu_ns);
    put(text, " CPU s, ");
    put_u64(text, summary.jobs);
    put(text, " jobs");
    if (summary.peak_jobs > summary.jobs) {
        put(text, ", raised to ");
        put_u64(text, summary.peak_jobs);
    }
    if (summary.wall_ns != 0 && summary.peak_running != 0) {
        put(text, ", ");
        put_tenths(text, (summary.busy_ns * 10 + summary.wall_ns / 2) / summary.wall_ns);
        put(text, " running on average, ");
        put_u64(text, summary.peak_running);
        put(text, " at most");
    }
    put(text, ")\n");
    if (summary.memory_holds != 0) {
        put(text, "ucc-build: held actions back ");
        put_u64(text, summary.memory_holds);
        put(text, " times because memory was nearly full\n");
    }
}

static void put_key(Text* text, const char* name) {
    put_char(text, '"');
    put(text, name);
    put(text, "\":");
}

static void put_hex(Text* text, u64 value) {
    static const char kHex[] = "0123456789abcdef";
    put_char(text, '"');
    for (u32 shift = 64; shift != 0;) {
        shift -= 4;
        put_char(text, kHex[(value >> shift) & 15]);
    }
    put_char(text, '"');
}

static const char* state_name(ActionState state) {
    switch (state) {
        case ActionState::Succeeded: return "ok";
        case ActionState::Failed: return "failed";
        case ActionState::Skipped: return "skipped";
        default: return "not-run";
    }
}

// <file>.ucc.prof (ucc::kCcProfileSuffix), NUL-terminated, in `arena`.
static Str profile_path(Arena* arena, Str file) {
    Text path = {};
    text_init(&path, arena);
    put(&path, file);
    put(&path, ".ucc.prof");
    put_char(&path, '\0');
    return Str{path.chars.data, path.chars.count - 1};
}

void profile_forget(Arena* scratch, const Graph& graph) {
    for (u32 i = 0; i < graph.actions.count; ++i) {
        const Action& a = graph.actions[i];
        if (a.kind != ActionKind::Compile) continue;
        for (u32 f = a.outputs.first, end = f + a.outputs.count; f < end; ++f) {
            Temp temp = temp_begin(scratch);
            file_delete(scratch, profile_path(scratch, graph_str(&graph, graph.files[f])));
            temp_end(temp);
        }
    }
}

// Whether `line` can go into the report as it is: one JSON object on one line, of printable
// characters, its strings closed. (A record cut short by a crash is dropped, not repaired.)
static bool record_line_ok(Str line) {
    if (line.len < 2 || line.data[0] != '{' || line.data[line.len - 1] != '}') return false;
    bool in_string = false;
    for (u64 i = 0; i < line.len; ++i) {
        char c = line.data[i];
        if (static_cast<u8>(c) < 0x20) return false;
        if (in_string && c == '\\') {
            ++i;
        } else if (c == '"') {
            in_string = !in_string;
        }
    }
    return !in_string;
}

u32 profile_gather(Arena* arena, const Graph& graph, Slice<Str>* records) {
    u32 n = graph.actions.count;
    Str* out = push_array<Str>(arena, n);
    u32 found = 0;
    for (u32 i = 0; i < n; ++i) {
        out[i] = Str{};
        const Action& a = graph.actions[i];
        if (a.kind != ActionKind::Compile) continue;
        for (u32 f = a.outputs.first, end = f + a.outputs.count; f < end; ++f) {
            Str path = profile_path(arena, graph_str(&graph, graph.files[f]));
            Str raw = {};
            if (!file_read(arena, path, &raw)) continue;
            file_delete(arena, path);
            // The lines that are whole records, each followed by a comma but the last.
            Text kept = {};
            text_init(&kept, arena);
            for (u64 at = 0; at < raw.len;) {
                u64 end_of_line = at;
                while (end_of_line < raw.len && raw.data[end_of_line] != '\n') ++end_of_line;
                Str line = Str{raw.data + at, end_of_line - at};
                if (line.len != 0 && line.data[line.len - 1] == '\r') --line.len;
                if (record_line_ok(line)) {
                    if (kept.chars.count != 0) put_char(&kept, ',');
                    put(&kept, line);
                }
                at = end_of_line + 1;
            }
            if (kept.chars.count != 0) {
                out[i] = text_str(&kept);
                ++found;
                break;
            }
        }
    }
    *records = Slice<Str>{out, n};
    return found;
}

void put_report_json(Text* text, const Graph& graph, const Slice<ActionResult>* results, const RunSummary* summary,
                     const Slice<Str>* records) {
    u32 n = graph.actions.count;
    put(text, "{\n");
    put_key(text, "version");
    put_u64(text, 1);
    put(text, ",\n");
    put_key(text, "actions");
    put_u64(text, n);
    put(text, ",\n");
    put_key(text, "translation_units");
    put_u64(text, graph.compile_count);
    put(text, ",\n");
    put_key(text, "longest_chain");
    put_u64(text, graph.longest_chain);
    put(text, ",\n");

    if (summary) {
        put_key(text, "run");
        put(text, "{");
        put_key(text, "jobs");
        put_u64(text, summary->jobs);
        put(text, ",");
        put_key(text, "succeeded");
        put_u64(text, summary->succeeded);
        put(text, ",");
        put_key(text, "failed");
        put_u64(text, summary->failed);
        put(text, ",");
        put_key(text, "skipped");
        put_u64(text, summary->skipped);
        put(text, ",");
        put_key(text, "peak_running");
        put_u64(text, summary->peak_running);
        put(text, ",");
        put_key(text, "memory_holds");
        put_u64(text, summary->memory_holds);
        put(text, ",");
        put_key(text, "max_jobs");
        put_u64(text, summary->max_jobs);
        put(text, ",");
        put_key(text, "peak_jobs");
        put_u64(text, summary->peak_jobs);
        put(text, ",");
        put_key(text, "job_raises");
        put_u64(text, summary->raises);
        put(text, ",");
        put_key(text, "job_lowers");
        put_u64(text, summary->lowers);
        put(text, ",");
        put_key(text, "wall_ms");
        put_u64(text, summary->wall_ns / 1000000);
        put(text, ",");
        put_key(text, "cpu_ms");
        put_u64(text, summary->cpu_ns / 1000000);
        put(text, "},\n");
    }

    // Precompiled headers, each with the number of translation units that start from it.
    put_key(text, "pchs");
    put(text, "[");
    bool first = true;
    for (u32 i = 0; i < n; ++i) {
        if (!graph.compiles[i].creates_pch) continue;
        put(text, first ? "\n " : ",\n ");
        first = false;
        put(text, "{");
        put_key(text, "action");
        put_u64(text, graph.actions[i].id);
        put(text, ",");
        put_key(text, "file");
        put_json(text, pch_file(graph, i));
        put(text, ",");
        put_key(text, "users");
        put_u64(text, graph.compiles[i].pch_users);
        put(text, "}");
    }
    put(text, "\n],\n");

    // Settings groups: the batches of translation units that can share one parse of their
    // headers, and that could go to one build agent together.
    put_key(text, "groups");
    put(text, "[");
    for (u32 g = 1; g < graph.groups.count; ++g) {
        const Group& group = graph.groups[g];
        put(text, g == 1 ? "\n " : ",\n ");
        put(text, "{");
        put_key(text, "index");
        put_u64(text, g);
        put(text, ",");
        put_key(text, "label");
        put_json(text, graph_str(&graph, group.label));
        put(text, ",");
        put_key(text, "key");
        put_hex(text, group.key);
        put(text, ",");
        put_key(text, "count");
        put_u64(text, group.count);
        put(text, ",");
        if (group.pch_action) {
            put_key(text, "pch_action");
            put_u64(text, graph.actions[group.pch_action - 1].id);
            put(text, ",");
        }
        u64 wall_ns = 0;
        u64 cpu_ns = 0;
        put_key(text, "actions");
        put(text, "[");
        for (u32 member = group.first; member != 0; member = graph.compiles[member - 1].next_in_group) {
            if (member != group.first) put(text, ",");
            put_u64(text, graph.actions[member - 1].id);
            if (results) {
                wall_ns += (*results)[member - 1].wall_ns;
                cpu_ns += (*results)[member - 1].cpu_ns;
            }
        }
        put(text, "]");
        if (results) {
            put(text, ",");
            put_key(text, "wall_ms");
            put_u64(text, wall_ns / 1000000);
            put(text, ",");
            put_key(text, "cpu_ms");
            put_u64(text, cpu_ns / 1000000);
        }
        put(text, "}");
    }
    put(text, "\n],\n");

    put_key(text, "action_list");
    put(text, "[");
    for (u32 i = 0; i < n; ++i) {
        const Action& action = graph.actions[i];
        const Compile& compile = graph.compiles[i];
        put(text, i == 0 ? "\n " : ",\n ");
        put(text, "{");
        put_key(text, "id");
        put_u64(text, action.id);
        put(text, ",");
        put_key(text, "type");
        put_json(text, graph_str(&graph, action.type));
        put(text, ",");
        put_key(text, "status");
        put_json(text, graph_str(&graph, action.status));
        put(text, ",");
        put_key(text, "cost_ms");
        put_u64(text, action.cost_ms);
        put(text, ",");
        put_key(text, "priority");
        put_u64(text, action.priority);
        put(text, ",");
        put_key(text, "dependents");
        put_u64(text, action.dependents.count);
        if (compile.source) {
            put(text, ",");
            put_key(text, "source");
            put_json(text, graph_str(&graph, compile.source));
            put(text, ",");
            put_key(text, "group");
            put_u64(text, compile.group);
        }
        if (results) {
            const ActionResult& result = (*results)[i];
            put(text, ",");
            put_key(text, "state");
            put_json(text, str_from_cstr(state_name(result.state)));
            if (result.sequence) {
                put(text, ",");
                put_key(text, "sequence");
                put_u64(text, result.sequence);
                put(text, ",");
                put_key(text, "exit_code");
                put_i64(text, result.exit_code);
                put(text, ",");
                put_key(text, "start_ms");
                put_u64(text, result.start_ns / 1000000);
                put(text, ",");
                put_key(text, "wall_ms");
                put_u64(text, result.wall_ns / 1000000);
                put(text, ",");
                put_key(text, "cpu_ms");
                put_u64(text, result.cpu_ns / 1000000);
            }
        }
        if (records && (*records)[i].len != 0) {
            // The compile's phase records as it wrote them (docs/profiling.md), and the object
            // they are of: the action's first output.
            put(text, ",");
            put_key(text, "object");
            put_json(text, action.outputs.count ? graph_str(&graph, graph.files[action.outputs.first]) : Str{});
            put(text, ",");
            put_key(text, "profile");
            put(text, "[");
            put(text, (*records)[i]);
            put(text, "]");
        }
        put(text, "}");
    }
    put(text, "\n]\n}\n");
}

}  // namespace uc::exec
