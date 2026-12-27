// jcc-build: the build scheduler.
//
// A build system decides what a build has to do; this program does it. The build system writes a
// build plan (docs/build-systems.md), or, for Unreal Build Tool, the file its -WriteOutdatedActions
// makes. jcc-build reads that, so it knows the whole build before the first process starts: every compile
// with its settings, every dependency between actions. It groups the translation units that are
// compiled with identical settings, finds each one's precompiled header, and runs the actions
// in one process, the ones the most work is waiting on first.
//
// Every action is run as the command the build system wrote, which is the fallback compiler (clang-cl or
// cl) for compiles. With --frontend, clang-cl compiles go to jcc-shim instead, which compiles
// each C++ file with our frontend and hands the rest to that clang-cl (docs/packaging.md).
#include "base/arena.h"
#include "exec/cmdline.h"
#include "exec/graph.h"
#include "exec/history.h"
#include "exec/our_compilers.h"
#include "exec/pch_images.h"
#include "exec/plan.h"
#include "exec/report.h"
#include "exec/run.h"
#include "exec/sys.h"
#include "exec/text.h"
#include "exec/uba.h"
#include "server/errf.h"
#include "server/os.h"

#include <cstring>

namespace uc::exec {

using jcc::errf;

static const char kUsage[] =
    "jcc-build: runs the commands of a build, planned by any build system\n"
    "\n"
    "  jcc-build run [options] <plan.json>\n"
    "      Run the actions in a build plan (docs/build-systems.md), or in a file written by\n"
    "      Unreal Build Tool's -WriteOutdatedActions=<file>.\n"
    "  jcc-build analyze [options] <plan.json>\n"
    "      Describe the actions without running them. For a build plan, also look for mistakes in it,\n"
    "      such as a missing dependency, and exit with 1 if there are any.\n"
    "  jcc-build ubt [options] -- <UnrealBuildTool> <its arguments>\n"
    "      Run Unreal Build Tool to plan the build, then run the actions it planned.\n"
    "\n"
    "options:\n"
    "  --jobs <n>         actions to run at once (default: one per physical core, and more while\n"
    "                     the CPU has idle time; a number here fixes the count unless --max-jobs)\n"
    "  --max-jobs <n>     start more actions while the CPU has idle time, up to n (default: two per\n"
    "                     logical core; no more than --jobs turns this off)\n"
    "  --cpu-target <p>   start more while the CPU is less than p% busy (default 100)\n"
    "  --memory-limit <p> start nothing new while p% of memory is in use (default 90, 100 = never hold)\n"
    "  --stop-on-error    start nothing new after the first failure\n"
    "  --no-pch-debug-info  run PCH compiles exactly as planned\n"
    "  --no-ispc-once     run ISPC's commands exactly as planned: twice for each file\n"
    "  --share-inline     compile each inline function once per DLL: our frontend's compiles of a\n"
    "                     link run in two halves with a share step between them (not with --uba)\n"
    "  --no-workers       start our compiler for every file; without, a large build that uses our\n"
    "                     backend (jcc.cfg, JCC_BACKEND) keeps one process per job for all of its compiles\n"
    "  --frontend <shim>  clang-cl compiles go to this jcc-shim, which compiles C++ files with our\n"
    "                     frontend and passes the rest to the build's clang-cl\n"
    "  --report <file>    write groups, PCHs and per-action timings as JSON\n"
    "  --profile          with --report: our frontend's compiles record where their time went\n"
    "                     (preprocess, parse, sema and IR, LLVM, ...) in the report (docs/profiling.md)\n"
    "  --history <file>   schedule by the action times in this file, and add this run's to it\n"
    "  --parent <pid>     end the build when this process ends, however it does\n"
    "  --quiet            print only failures and the summary\n"
    "  --uba <dir>        run as an Unreal Build Accelerator host with the UbaHost.dll in <dir>\n"
    "                     (Engine/Binaries/Win64/UnrealBuildAccelerator/x64), so agents on other\n"
    "                     machines take compiles this machine has no slot for\n"
    "  --uba-horde        get agents from Horde (needs UbaCoordinatorHorde.dll in the --uba folder)\n"
    "  --uba-agents <list>  connect to these machines running UbaAgent -listen (host[:port],...)\n"
    "  --uba-remote <n>   compiles on agents at once (default 576)\n"
    "  --uba-port <n>     the port agents connect to (default 1345)\n"
    "  --uba-root <dir>   UBA's storage (default %ProgramData%\\Epic\\UnrealBuildAccelerator)\n"
    "  --uba-crypto <key> encrypt agents' connections with this 32-hex-digit key\n"
    "  --uba-control      take agents from standard input (\"agent <host> <port> [<crypto>]\" lines) and\n"
    "                     report waiting remote work as \"@ucc-uba demand <n>\" lines (UBT's executor)\n"
    "  --keep-actions     ubt: do not delete the action file afterwards\n"
    "  --actions <file>   ubt: where UBT writes the action file (default: a temporary file)\n";

struct Options {
    Str command;
    Str refused;  // the argument parse_options could not take, if it was one
    Str actions_path;
    Str report_path;
    Str history_path;
    Str frontend_shim;
    RunOptions run;
    UbaOptions uba;
    bool keep_actions;
    u32 parent;  // process id; 0: none
    bool no_pch_debug_info;
    bool no_ispc_once;
    bool no_workers;
    bool share_inline;
    bool profile;
    Slice<Str> ubt;  // the UBT executable and its arguments
};

static void print(Str text) { jcc::os_write_stdout({reinterpret_cast<const u8*>(text.data), text.len}); }

static bool parse_u32(Str text, u32* out) {
    if (text.len == 0 || text.len > 9) return false;
    u32 value = 0;
    for (u64 i = 0; i < text.len; ++i) {
        if (text.data[i] < '0' || text.data[i] > '9') return false;
        value = value * 10 + static_cast<u32>(text.data[i] - '0');
    }
    *out = value;
    return true;
}

static bool parse_options(Slice<Str> args, Options* options) {
    if (args.count == 0) return false;
    options->command = args[0];
    bool is_ubt = str_eq(options->command, str_lit("ubt"));
    if (!is_ubt && !str_eq(options->command, str_lit("run")) && !str_eq(options->command, str_lit("analyze")))
        return false;
    for (u64 i = 1; i < args.count; ++i) {
        Str arg = args[i];
        bool has_value = i + 1 < args.count;
        options->refused = arg;
        if (str_eq(arg, str_lit("--"))) {
            if (!is_ubt) return false;
            options->ubt = Slice<Str>{args.data + i + 1, args.count - i - 1};
            break;
        } else if (str_eq(arg, str_lit("--jobs")) && has_value) {
            if (!parse_u32(args[++i], &options->run.jobs)) return false;
        } else if (str_eq(arg, str_lit("--max-jobs")) && has_value) {
            if (!parse_u32(args[++i], &options->run.max_jobs) || options->run.max_jobs == 0) return false;
        } else if (str_eq(arg, str_lit("--cpu-target")) && has_value) {
            u32* target = &options->run.cpu_target_percent;
            if (!parse_u32(args[++i], target) || *target == 0 || *target > 100) return false;
        } else if (str_eq(arg, str_lit("--memory-limit")) && has_value) {
            if (!parse_u32(args[++i], &options->run.memory_limit_percent) || options->run.memory_limit_percent == 0)
                return false;
        } else if (str_eq(arg, str_lit("--report")) && has_value) {
            options->report_path = args[++i];
        } else if (str_eq(arg, str_lit("--frontend")) && has_value) {
            options->frontend_shim = args[++i];
        } else if (str_eq(arg, str_lit("--history")) && has_value) {
            options->history_path = args[++i];
        } else if (str_eq(arg, str_lit("--actions")) && has_value && is_ubt) {
            options->actions_path = args[++i];
        } else if (str_eq(arg, str_lit("--uba")) && has_value) {
            options->uba.binaries_dir = args[++i];
        } else if (str_eq(arg, str_lit("--uba-horde"))) {
            options->uba.horde = true;
        } else if (str_eq(arg, str_lit("--uba-agents")) && has_value) {
            options->uba.agents = args[++i];
        } else if (str_eq(arg, str_lit("--uba-remote")) && has_value) {
            if (!parse_u32(args[++i], &options->uba.max_remote) || options->uba.max_remote == 0) return false;
        } else if (str_eq(arg, str_lit("--uba-port")) && has_value) {
            if (!parse_u32(args[++i], &options->uba.port) || options->uba.port == 0 || options->uba.port > 65535) return false;
        } else if (str_eq(arg, str_lit("--uba-root")) && has_value) {
            options->uba.root_dir = args[++i];
        } else if (str_eq(arg, str_lit("--uba-crypto")) && has_value) {
            options->uba.crypto = args[++i];
        } else if (str_eq(arg, str_lit("--uba-control"))) {
            options->uba.control = true;
        } else if (str_eq(arg, str_lit("--stop-on-error"))) {
            options->run.stop_on_error = true;
        } else if (str_eq(arg, str_lit("--no-pch-debug-info"))) {
            options->no_pch_debug_info = true;
        } else if (str_eq(arg, str_lit("--no-ispc-once"))) {
            options->no_ispc_once = true;
        } else if (str_eq(arg, str_lit("--no-workers"))) {
            options->no_workers = true;
        } else if (str_eq(arg, str_lit("--profile"))) {
            options->profile = true;
        } else if (str_eq(arg, str_lit("--share-inline"))) {
            options->share_inline = true;
        } else if (str_eq(arg, str_lit("--parent")) && has_value) {
            if (!parse_u32(args[++i], &options->parent) || options->parent == 0) return false;
        } else if (str_eq(arg, str_lit("--quiet"))) {
            options->run.quiet = true;
        } else if (str_eq(arg, str_lit("--keep-actions"))) {
            options->keep_actions = true;
        } else if (!is_ubt && arg.len != 0 && arg.data[0] != '-' && options->actions_path.len == 0) {
            options->actions_path = arg;
        } else {
            return false;
        }
    }
    options->refused = {};
    // The UBA options other than --uba mean nothing without it.
    bool uba_settings = options->uba.horde || options->uba.agents.len || options->uba.max_remote || options->uba.port ||
                        options->uba.root_dir.len || options->uba.crypto.len || options->uba.control;
    if (uba_settings && options->uba.binaries_dir.len == 0) return false;
    if (options->profile && options->report_path.len == 0) return false;  // the records go into the report
    return is_ubt ? options->ubt.count != 0 : options->actions_path.len != 0;
}

// A link needs this many of our compiles for sharing to pay: every shared function keeps two
// owners (jcc::kCcShareOwners), so with three modules one copy in three is saved.
static const u32 kShareMinCompiles = 3;

// Reads the file at `path`, a build plan or UBT's actions, into `graph`. False, and said why, if that cannot be done.
static bool load(Arena* arena, Graph* graph, Str path, bool* is_plan) {
    Str json = {};
    if (!file_read(arena, path, &json)) {
        errf("jcc-build: cannot read %s\n", push_str(arena, path).data);
        return false;
    }
    GraphError error = {};
    *is_plan = plan_is(arena, json);
    const Str cwd = str_from_cstr(jcc::os_to_utf8(arena, jcc::os_cwd(arena)));
    if (*is_plan ? plan_load(graph, json, cwd, &error) : graph_load(graph, json, &error)) {
        if (graph_link(graph, &error)) return true;
    }
    if (!error.in_text) {
        errf("jcc-build: %s: %s (action %u)\n", push_str(arena, path).data, error.message, error.action);
        return false;
    }
    u32 line = 1;
    u64 start = 0;
    for (u64 i = 0; i < error.offset; ++i) {
        if (json.data[i] != '\n') continue;
        ++line;
        start = i + 1;
    }
    errf("jcc-build: %s is not a %s: %s at line %u, column %llu\n", push_str(arena, path).data, *is_plan ? "build plan" : "UBT action file",
         error.message, line, static_cast<unsigned long long>(error.offset - start + 1));
    return false;
}

// Loads, analyses and (unless only analysing) runs the actions in `path`. Returns the exit code.
static int build(Arena* arena, const Options& options, Str path) {
    Graph* graph = push_struct_zero<Graph>(arena);
    if (!graph_init(graph)) {
        errf("jcc-build: could not reserve memory for the dependency graph\n");
        return 2;
    }
    bool is_plan = false;
    Temp temp = temp_begin(arena);
    const bool loaded = load(arena, graph, path, &is_plan);
    temp_end(temp);  // the text is not needed again: everything kept is in the graph
    if (!loaded) return 2;
    graph_analyze(graph);
    u32 pch_debug_info = options.no_pch_debug_info ? 0 : graph_share_pch_debug_info(graph);
    // (Agents take the compiles this machine has no slot for, so with them nothing is gained by
    // having the C++ code wait for the objects.)
    IspcOnce ispc = {};
    if (!options.no_ispc_once) ispc = graph_ispc_once(graph, options.uba.binaries_dir.len == 0 && graph->actions.count >= kIspcMergeMinActions);
    Str clang_cl = {};
    bool clang_cl_is_shim = false;
    u32 frontend = 0;
    if (options.frontend_shim.len != 0) {
        clang_cl = push_str(arena, graph_clang_cl(graph));
        // A build whose clang-cl is already our shim (the LLVM_CUSTOM_PATH toolchain of
        // tools/ubt/install-toolchain.ps1, which keeps jcc.cfg beside it) has our frontend
        // through it; routing it again would make the shim its own real compiler.
        if (clang_cl.len != 0) {
            Str dir = Str{clang_cl.data, clang_cl.len - path_leaf(clang_cl).len};
            Text cfg = {};
            text_init(&cfg, arena);
            put(&cfg, dir);
            put(&cfg, "jcc.cfg");
            Str cfg_path = text_str(&cfg);
            clang_cl_is_shim = jcc::os_file_exists(jcc::os_from_utf8(arena, {reinterpret_cast<const u8*>(cfg_path.data), cfg_path.len}));
        }
        if (clang_cl.len != 0 && !clang_cl_is_shim) {
            frontend = graph_route_to_frontend(graph, clang_cl, options.frontend_shim);
            env_set(arena, str_lit("JCC_REAL_COMPILER"), clang_cl);
        }
    }
    // A history file that does not exist yet is the first run with one.
    Str history = {};
    if (options.history_path.len != 0 && file_read(arena, options.history_path, &history))
        history_apply(graph, history);

    Text text = {};
    text_init(&text, arena);
    bool run = !str_eq(options.command, str_lit("analyze"));
    if (!options.run.quiet || !run) {
        put_analysis_summary(&text, *graph);
        put_timing_summary(&text, *graph);
        if (ispc.merged != 0) {
            put(&text, "jcc-build: ");
            put_u64(&text, ispc.merged);
            put(&text, " ISPC files are compiled once for their header and their objects\n");
        }
        if (pch_debug_info != 0) {
            put(&text, "jcc-build: ");
            put_u64(&text, pch_debug_info);
            put(&text, " precompiled headers will hold the debug info of their types\n");
        }
        if (options.frontend_shim.len != 0) {
            u32 compiles = 0;
            for (u32 i = 0; i < graph->actions.count; ++i) compiles += graph->actions[i].kind == ActionKind::Compile;
            put(&text, "jcc-build: our frontend: ");
            if (frontend != 0) {
                put_u64(&text, frontend);
                put(&text, " of ");
                put_u64(&text, compiles);
                put(&text, " compiles go to it, with ");
                put(&text, clang_cl);
                put(&text, " for what it cannot compile\n");
            } else if (clang_cl_is_shim) {
                put(&text, "the build's clang-cl is already our shim\n");
            } else if (compiles != 0) {
                put(&text, "not used, this build does not compile with clang-cl (use -Compiler=Clang)\n");
            } else {
                put(&text, "no compiles\n");
            }
        }
    }
    u32 mistakes = 0;
    if (is_plan && !run) mistakes = plan_check(graph, our_compilers(arena, graph, options.frontend_shim), &text);
    print(text_str(&text));
    text.chars.clear();

    Slice<ActionResult> results = {};
    RunSummary summary = {};
    Slice<Str> records = {};
    bool ok = true;
    if (run && graph->actions.count != 0) {
        // The build's own environment changes (PATH for the toolchain, among others) reach the tools
        // by being set here and inherited.
        for (u32 i = 0; i < graph->env.count; ++i)
            env_set(arena, graph_str(graph, graph->env[i].name), graph_str(graph, graph->env[i].value));
        // The directories the outputs go to. UBT makes them before it writes the file, but the
        // file may be run again after they were cleaned away. Outputs of one module are listed
        // together, so comparing with the previous directory skips nearly every repeat.
        Str previous = {};
        for (u32 f = 0; f < graph->files.count; ++f) {
            Str file = graph_str(graph, graph->files[f]);
            u64 leaf = path_leaf(file).len;
            if (leaf + 1 >= file.len) continue;  // no directory part
            Str dir = Str{file.data, file.len - leaf - 1};
            if (str_eq(dir, previous)) continue;
            previous = dir;
            dir_create(arena, dir);
        }
        // Response files are written as their actions start, but for agents, which look at a file system the
        // build's start fixes, they are written now.
        for (u32 i = 0; i < graph->actions.count; ++i) {
            const Action& action = graph->actions[i];
            if (action.response_file.value == 0) continue;
            const Str file = graph_str(graph, action.response_file);
            dir_create(arena, Str{file.data, file.len - path_leaf(file).len - 1});
            SpawnResult unwritten = {};
            if (options.uba.binaries_dir.len != 0 && !write_response_file(arena, *graph, action, &unwritten)) {
                errf("%s", push_str(arena, unwritten.output).data);
                return 1;
            }
        }
        if (options.share_inline && options.uba.binaries_dir.len == 0) {
            u32 split = graph_split_for_sharing(graph, our_compilers(arena, graph, options.frontend_shim), kShareMinCompiles);
            put(&text, "jcc-build: share-inline: ");
            put_u64(&text, split);
            put(&text, " links compile each inline function once\n");
            print(text_str(&text));
            text.chars.clear();
        }
        if (options.profile) {
            // Inherited by every compile.
            env_set(arena, str_lit("JCC_PROFILE"), str_lit("1"));
            profile_forget(arena, *graph);
        }
        keep_system_awake();
        if (options.parent != 0) end_with_process(options.parent);
        ActionRunner runner = {};
        if (!spawner_init(&runner.spawner)) {
            errf("jcc-build: could not prepare to start processes\n");
            return 2;
        }
        // Images of the PCHs this build uses that another build of jcc made: made again first,
        // and said, since UBT kept those PCHs (exec/pch_images.h).
        PchImages images = pch_images_refresh(arena, &runner.spawner, *graph, our_compilers(arena, graph, options.frontend_shim),
                                              run_job_count(options.run, graph->actions.count));
        put_pch_images_summary(&text, images);
        print(text_str(&text));
        text.chars.clear();
        // Not with agents, which take compiles as processes. (With LLVM, a clang.exe runs for every file anyway.)
        if (!options.no_workers && options.uba.binaries_dir.len == 0) runner.workers = compile_workers_begin(arena, graph, options.frontend_shim);
        // Opened after the environment is set: the agents' processes see this one's.
        Uba* uba = nullptr;
        UbaLocalRunner uba_local = {};
        RunOptions run_options = options.run;
        if (options.uba.binaries_dir.len != 0) {
            uba = uba_start(arena, options.uba, graph->actions.count);
            if (uba) {
                run_options.remote = uba_remote_runner(uba);
                uba_local.runner = &runner;
                uba_local.uba = uba;
            } else {
                errf("jcc-build: building on this machine only\n");
            }
        }
        if (!options.run.quiet) {
            put_parallelism(&text, run_options, graph->actions.count);
            print(text_str(&text));
            text.chars.clear();
        }
        if (uba) {
            ok = run_graph(graph, run_options, uba_run_local, &uba_local, &results, &summary);
        } else {
            ok = run_graph(graph, run_options, run_action, &runner, &results, &summary);
        }
        put_run_summary(&text, summary);
        put_pch_images_summary(&text, images);
        if (runner.workers) {
            compile_workers_stop(runner.workers);
            put(&text, "jcc-build: ");
            put_workers_summary(&text, *runner.workers);
        }
        if (uba) {
            UbaStats stats = uba_stop(uba, !options.run.quiet);
            put(&text, "jcc-build: Unreal Build Accelerator: ");
            put_u64(&text, stats.agents);
            put(&text, " agents asked for, ");
            put_u64(&text, stats.ran);
            put(&text, " actions ran on them");
            if (stats.given_back != 0) {
                put(&text, ", ");
                put_u64(&text, stats.given_back);
                put(&text, " given back unfinished and run here");
                if (stats.memory_kills != 0) {
                    put(&text, " (");
                    put_u64(&text, stats.memory_kills);
                    put(&text, " killed for memory; compiles were last sent with ");
                    put_u64(&text, stats.mb_per_weight);
                    put(&text, " MB per agent core)");
                }
            }
            if (stats.failed != 0) {
                put(&text, ", ");
                put_u64(&text, stats.failed);
                put(&text, " failed there and run here");
            }
            put_char(&text, '\n');
        }
        if (options.profile) {
            u32 recorded = profile_gather(arena, *graph, &records);
            put(&text, "jcc-build: profile: phase records of ");
            put_u64(&text, recorded);
            put(&text, " compiles in ");
            put(&text, options.report_path);
            put(&text, " (tools/profile/profile_build.py report turns it into a ranked report)\n");
        }
        print(text_str(&text));
        text.chars.clear();
        if (options.history_path.len != 0) {
            put_history(&text, graph, results, history);
            if (!file_write(arena, options.history_path, text_str(&text)))
                errf("jcc-build: cannot write %s\n", push_str(arena, options.history_path).data);
            text.chars.clear();
        }
    }

    if (options.report_path.len != 0) {
        bool ran = results.count != 0;
        put_report_json(&text, *graph, ran ? &results : nullptr, ran ? &summary : nullptr, records.count ? &records : nullptr);
        if (!file_write(arena, options.report_path, text_str(&text)))
            errf("jcc-build: cannot write %s\n", push_str(arena, options.report_path).data);
    }
    return ok && mistakes == 0 ? 0 : 1;
}

// Runs UBT with -WriteOutdatedActions, then the actions it wrote.
static int build_with_ubt(Arena* arena, const Options& options) {
    Str actions_path = options.actions_path;
    if (actions_path.len == 0) {
        Text name = {};
        text_init(&name, arena);
        put(&name, temp_dir(arena));
        put(&name, "/jcc-build-actions-");
        put_u64(&name, jcc::os_pid());
        put(&name, ".json");
        actions_path = push_str(arena, text_str(&name));
    }
    file_delete(arena, actions_path);  // a file left by an earlier run must not be taken for this one's

    Text option = {};
    text_init(&option, arena);
    put(&option, "-WriteOutdatedActions=");
    put(&option, actions_path);
    Str option_text = push_str(arena, text_str(&option));

    Text line = {};
    text_init(&line, arena);
    for (u64 i = 1; i < options.ubt.count; ++i) put_arg(&line, options.ubt[i]);
    put_arg(&line, option_text);

    SpawnDesc desc = {};
    desc.command_path = options.ubt[0];
    desc.arguments = text_str(&line);
    desc.inherit_stdio = true;
    Spawner spawner = {};  // not used when stdio is inherited
    SpawnResult planned = spawn_and_wait(&spawner, arena, desc);
    if (!planned.started) {
        errf("jcc-build: could not start %s (system error %u)\n", push_str(arena, options.ubt[0]).data,
             planned.os_error);
        return 2;
    }
    if (planned.exit_code != 0) return planned.exit_code;

    int code = build(arena, options, actions_path);
    if (!options.keep_actions) file_delete(arena, actions_path);
    return code;
}

static int run_main(int argc, char** argv) {
    Arena arena = {};
    if (!arena_init(&arena, {.reserve_size = gigabytes(8), .name = "jcc-build"})) return 2;
    Options options = {};
    if (!parse_options(program_args(&arena, argc, argv), &options)) {
        if (options.refused.len != 0) {
            errf("jcc-build: cannot use %s, or the value after it. jcc-build without arguments lists the options.\n",
                 push_str(&arena, options.refused).data);
        } else {
            errf("%s", kUsage);
        }
        return 2;
    }
    if (str_eq(options.command, str_lit("ubt"))) return build_with_ubt(&arena, options);
    return build(&arena, options, options.actions_path);
}

}  // namespace uc::exec

int main(int argc, char** argv) { return uc::exec::run_main(argc, argv); }
