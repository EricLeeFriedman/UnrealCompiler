// ucc-ninja: runs a build.ninja with our scheduler (docs/ninja.md).
//
// It takes Ninja's command line, so a program that runs Ninja runs this instead: CMake with
// -DCMAKE_MAKE_PROGRAM=<path>/ucc-ninja. Like ucc-build, it has the whole build before the first command
// starts. It runs our compiler's compiles in processes that stay for the build (exec/our_compilers.h).
#include "base/arena.h"
#include "exec/cmdline.h"
#include "exec/ninja_file.h"
#include "exec/ninja_log.h"
#include "exec/ninja_plan.h"
#include "exec/ninja_run.h"
#include "exec/our_compilers.h"
#include "exec/report.h"
#include "exec/sys.h"
#include "server/client.h"
#include "server/os.h"

namespace uc::exec {

using ucc::errf;

// The version of Ninja whose build files and options this takes. CMake asks for it. 1.11 is the first with which it
// writes dyndep files for C++20 modules, which ninja_file.h does not read.
static const char kNinjaVersion[] = "1.10.2\n";

static const char kUsage[] =
    "ucc-ninja: runs a build.ninja; takes Ninja's command line\n"
    "\n"
    "  ucc-ninja [options] [targets...]\n"
    "\n"
    "options:\n"
    "  -C <dir>     change to this directory first\n"
    "  -f <file>    the build file (default build.ninja)\n"
    "  -j <n>       commands to run at once (default: one per physical core, and more while the CPU has idle\n"
    "               time; 0 is the same)\n"
    "  -k <n>       keep going until n commands have failed (default 1; 0 is until nothing more can run)\n"
    "  -l <n>       taken, and does nothing: the default count adapts to the machine's load\n"
    "  -n           say what would run, and run nothing\n"
    "  -v           show whole commands\n"
    "  --quiet      print only failures\n"
    "  -d <mode>    explain (why each command runs), keeprsp, keepdepfile\n"
    "  -t <tool>    clean, cleandead, recompact, restat, targets, commands, deps\n"
    "  -w <flag>    taken, and does nothing\n"
    "  --report <file>  write the timings of the commands as JSON\n"
    "  --version    the version of Ninja this stands in for\n";

static const char kLogName[] = ".ucc_ninja_log";
// CMake may change what CMake depends on, but not for ever.
static const u32 kMaxRegenerations = 100;

struct Options {
    Str dir;
    Str build_file;
    Str tool;
    Str report_path;
    RunOptions run;
    bool verbose;
    bool dry_run;
    bool explain;
    bool keep_rsp;
    bool keep_depfile;
    Slice<Str> targets;  // or the tool's arguments
};
UC_ASSERT_PLAIN_DATA(Options);

struct Session {
    Arena arena;  // of the program, not of the session
    NinjaFile file;
    NinjaLog log;
};
UC_ASSERT_PLAIN_DATA(Session);

static void print(Str text) { ucc::os_write_stdout({reinterpret_cast<const u8*>(text.data), text.len}); }

static bool parse_count(Str text, u32* out) {
    if (text.len == 0 || text.len > 9) return false;
    u32 value = 0;
    for (u64 i = 0; i < text.len; ++i) {
        if (text.data[i] < '0' || text.data[i] > '9') return false;
        value = value * 10 + static_cast<u32>(text.data[i] - '0');
    }
    *out = value;
    return true;
}

enum class Parsed { Run, Usage, Help, Version };

static Parsed parse_options(Arena* arena, Slice<Str> args, Options* options) {
    options->build_file = str_lit("build.ninja");
    options->run.stop_on_error = true;
    options->run.program = "ucc-ninja";
    Array<Str> targets = {};
    targets.init(arena);
    for (u64 i = 0; i < args.count; ++i) {
        const Str arg = args[i];
        if (arg.len < 2 || arg.data[0] != '-') {
            targets.push(arg);
            continue;
        }
        if (str_eq(arg, str_lit("--version"))) return Parsed::Version;
        if (str_eq(arg, str_lit("--help"))) return Parsed::Help;
        if (str_eq(arg, str_lit("--verbose"))) {
            options->verbose = true;
            continue;
        }
        if (str_eq(arg, str_lit("--quiet"))) {
            options->run.quiet = true;
            continue;
        }
        if (str_eq(arg, str_lit("--report")) && i + 1 < args.count) {
            options->report_path = args[++i];
            continue;
        }
        const char letter = arg.data[1];
        if (letter == 'v' || letter == 'n') {
            if (arg.len != 2) return Parsed::Usage;
            (letter == 'v' ? options->verbose : options->dry_run) = true;
            continue;
        }
        if (letter == 'h') return Parsed::Help;
        // The others have a value, in the same argument or the next.
        Str value = {arg.data + 2, arg.len - 2};
        if (value.len == 0) {
            if (i + 1 == args.count) return Parsed::Usage;
            value = args[++i];
        }
        if (letter == 'C') {
            options->dir = value;
        } else if (letter == 'f') {
            options->build_file = value;
        } else if (letter == 'j') {
            if (!parse_count(value, &options->run.jobs)) return Parsed::Usage;
        } else if (letter == 'k') {
            u32 failures = 0;
            // (Ninja takes a negative number for 0 too.)
            if (value.data[0] != '-' && !parse_count(value, &failures)) return Parsed::Usage;
            options->run.stop_on_error = failures != 0;
            options->run.failures_allowed = failures != 0 ? failures - 1 : 0;
        } else if (letter == 'd') {
            if (str_eq(value, str_lit("explain"))) options->explain = true;
            else if (str_eq(value, str_lit("keeprsp"))) options->keep_rsp = true;
            else if (str_eq(value, str_lit("keepdepfile"))) options->keep_depfile = true;
            else if (!str_eq(value, str_lit("stats")) && !str_eq(value, str_lit("nostatcache"))) return Parsed::Usage;
        } else if (letter == 't') {
            options->tool = value;  // and the rest is the tool's
            options->targets = {args.data + i + 1, args.count - i - 1};
            return Parsed::Run;
        } else if (letter != 'l' && letter != 'w') {
            return Parsed::Usage;
        }
    }
    options->targets = {targets.data, targets.count};
    return Parsed::Run;
}

static void print_error(Arena* arena, const NinjaError& error) {
    Text text = {};
    text_init(&text, arena);
    put(&text, "ucc-ninja: error: ");
    if (error.file.len != 0) {
        put(&text, error.file);
        put_char(&text, ':');
        put_u64(&text, error.line);
        put(&text, ": ");
    }
    put(&text, error.message);
    if (error.detail.len != 0) {
        put(&text, " '");
        put(&text, error.detail);
        put_char(&text, '\'');
    }
    put_char(&text, '\n');
    ucc::os_write_stderr({reinterpret_cast<const u8*>(text.chars.data), text.chars.count});
}

// Reads the build file, if the caller needs one, and the log beside it.
static bool session_open(Session* session, const Options& options, bool with_build_file) {
    Arena* arena = &session->arena;
    if (!ninja_init(&session->file, str_from_cstr(ucc::os_to_utf8(arena, ucc::os_cwd(arena))))) {
        errf("ucc-ninja: could not reserve memory\n");
        return false;
    }
    NinjaError error = {};
    if (with_build_file && !ninja_load(&session->file, options.build_file, &error)) {
        print_error(arena, error);
        return false;
    }
    Text path = {};
    text_init(&path, arena);
    StrId name = {};
    if (with_build_file && strtab_find(&session->file.strings, str_lit("builddir"), &name)) {
        const StrId* dir = session->file.scopes[0].vars.find(name);
        if (dir && *dir) {
            put(&path, ninja_str(&session->file, *dir));
            dir_create(arena, text_str(&path));
            put_char(&path, '/');
        }
    }
    put(&path, kLogName);
    if (!ninja_log_init(&session->log, text_str(&path))) {
        errf("ucc-ninja: could not reserve memory\n");
        return false;
    }
    ninja_log_load(&session->log, &session->file);
    return true;
}

static void session_close(Session* session) {
    ninja_log_destroy(&session->log);
    ninja_destroy(&session->file);
}

// The nodes to build: those named, or the file's defaults, or everything nothing else reads.
static bool find_targets(Session* session, Slice<Str> names, Array<u32>* targets) {
    NinjaFile* file = &session->file;
    for (Str name : names) {
        const bool first_made = name.len > 1 && name.data[name.len - 1] == '^';  // "x^": what is made from x first
        const u32 node = ninja_find_node(file, first_made ? Str{name.data, name.len - 1} : name);
        u32 target = first_made ? 0 : node;
        for (u32 e = 0; e < file->edges.count && first_made && node != 0 && target == 0; ++e) {
            const NinjaEdge& edge = file->edges[e];
            for (u32 i = 0; i < edge.inputs.count && target == 0; ++i) {
                if (file->paths[edge.inputs.first + i].node == node) target = file->paths[edge.outputs.first].node;
            }
        }
        if (target == 0) {
            print_error(&session->arena, {"unknown target", name, {}, 0});
            return false;
        }
        targets->push(target);
    }
    if (names.count != 0) return true;
    for (const NinjaPath& path : file->defaults) targets->push(path.node);
    if (targets->count != 0) return true;
    u8* read = push_array_zero<u8>(&session->arena, ninja_node_count(file));
    for (const NinjaEdge& edge : file->edges) {
        for (u32 i = 0; i < edge.inputs.count; ++i) read[file->paths[edge.inputs.first + i].node] = 1;
    }
    for (const NinjaEdge& edge : file->edges) {
        for (u32 i = 0; i < edge.outputs.count; ++i) {
            const u32 node = file->paths[edge.outputs.first + i].node;
            if (!read[node]) targets->push(node);
        }
    }
    if (targets->count == 0 && file->edges.count != 0) {
        print_error(&session->arena, {"every file is read by another: they depend on each other in a circle", {}, {}, 0});
        return false;
    }
    return true;
}

static void put_reasons(Text* text, const NinjaFile* file, const NinjaPlan& plan) {
    for (u32 edge : plan.order) {
        const NinjaEdgeState& state = plan.states[edge];
        if (!state.dirty || ninja_is_phony(file->edges[edge])) continue;
        put(text, "ucc-ninja: ");
        put(text, ninja_str(file, file->paths[file->edges[edge].outputs.first].text));
        put(text, state.must_run ? " is made: " : " may be made: ");
        put(text, ninja_node_text(file, state.reason_node));
        put_char(text, ' ');
        put(text, state.reason);
        put_char(text, '\n');
    }
}

static void put_summary(Text* text, const RunSummary& summary) {
    put(text, "ucc-ninja: ");
    put_u64(text, summary.succeeded);
    put(text, " commands ran");
    if (summary.failed != 0) {
        put(text, ", ");
        put_u64(text, summary.failed);
        put(text, " failed");
    }
    put(text, " in ");
    put_seconds(text, summary.wall_ns);
    put(text, " s (");
    put_seconds(text, summary.cpu_ns);
    put(text, " CPU s, up to ");
    put_u64(text, summary.peak_running);
    put(text, " at once)\n");
}

// Brings the targets up to date. `*ran` says whether anything had to run. Returns the exit code.
static int build(Session* session, const Options& options, Slice<u32> targets, bool* ran) {
    Arena* arena = &session->arena;
    *ran = false;
    NinjaPlan plan = {};
    NinjaError error = {};
    if (!ninja_plan_init(&plan)) {
        errf("ucc-ninja: could not reserve memory\n");
        return 1;
    }
    if (!ninja_plan_make(&plan, &session->file, &session->log, targets, &error)) {
        print_error(arena, error);
        ninja_plan_destroy(&plan);
        return 1;
    }
    Text text = {};
    text_init(&text, arena);
    if (options.explain) put_reasons(&text, &session->file, plan);
    print(text_str(&text));
    text.chars.clear();
    if (plan.dirty_count == 0) {
        ninja_plan_destroy(&plan);
        return 0;
    }
    *ran = true;

    Graph graph = {};
    GraphError graph_error = {};
    NinjaRun run = {};
    if (!graph_init(&graph) || !spawner_init(&run.runner.spawner)) {
        errf("ucc-ninja: could not prepare to start processes\n");
        return 1;
    }
    if (!ninja_plan_graph(&plan, &session->file, &session->log, options.verbose, &graph, &graph_error)) {
        errf("ucc-ninja: %s\n", graph_error.message);
        return 1;
    }
    run.file = &session->file;
    run.log = &session->log;
    run.plan = &plan;
    run.changed = push_array_zero<u8>(arena, graph.actions.count);
    run.dry_run = options.dry_run;
    run.keep_rsp = options.keep_rsp;
    run.keep_depfile = options.keep_depfile;
    lock_init(&run.lock);
    if (!options.dry_run) {
        // The directories of what is made. Outputs of one target are listed together, so comparing with the
        // previous directory skips nearly every repeat.
        Str previous = {};
        for (StrId id : graph.files) {
            const Str path = graph_str(&graph, id);
            const u64 leaf = path_leaf(path).len;
            if (leaf + 1 >= path.len) continue;  // no directory part
            const Str dir = {path.data, path.len - leaf - 1};
            if (!str_eq(dir, previous)) dir_create(arena, dir);
            previous = dir;
        }
        run.runner.workers = compile_workers_begin(arena, &graph, {});
        keep_system_awake();
    }

    Slice<ActionResult> results = {};
    RunSummary summary = {};
    const bool ok = run_graph(&graph, options.run, ninja_run_action, &run, &results, &summary);
    if (!options.run.quiet && !options.dry_run && summary.succeeded + summary.failed > 1) put_summary(&text, summary);
    if (run.runner.workers) {
        compile_workers_stop(run.runner.workers);
        put(&text, "ucc-ninja: ");
        put_workers_summary(&text, *run.runner.workers);
    }
    if (run.log_failed) put(&text, "ucc-ninja: the log of this build could not be written, so the next one will do its work again\n");
    if (!ok) put(&text, "ucc-ninja: the build stopped: a command failed\n");
    print(text_str(&text));
    text.chars.clear();
    if (options.report_path.len != 0) {
        graph_analyze(&graph);
        put_report_json(&text, graph, &results, &summary);
        if (!file_write(arena, options.report_path, text_str(&text))) errf("ucc-ninja: cannot write %s\n", push_str(arena, options.report_path).data);
    }
    graph_destroy(&graph);
    ninja_plan_destroy(&plan);
    return ok ? 0 : 1;
}

static int run_build(Session* session, const Options& options) {
    bool ran = false;
    for (u32 round = 0;; ++round) {
        if (!session_open(session, options, true)) return 1;
        // The build file itself first: CMake writes it again when what it was made from has changed.
        u32 self = ninja_find_node(&session->file, options.build_file);
        if (options.dry_run || self == 0 || session->file.producer[self] == 0) break;
        Options quiet = options;
        quiet.report_path = {};
        const int code = build(session, quiet, {&self, 1}, &ran);
        if (code != 0) return code;
        if (!ran) break;
        if (round == kMaxRegenerations) {
            errf("ucc-ninja: the build file is still out of date after making it %u times (is a clock wrong?)\n", round);
            return 1;
        }
        session_close(session);
    }
    Array<u32> targets = {};
    targets.init(&session->arena);
    if (!find_targets(session, options.targets, &targets)) return 1;
    const int code = build(session, options, targets.slice(), &ran);
    if (!ran && code == 0 && !options.run.quiet) print(str_lit("ucc-ninja: no work to do.\n"));
    return code;
}

// ---------------------------------------------------------------- tools

// Deletes a file and counts it if it was there.
static void clean_file(Session* session, Str path, u32* count) {
    if (path.len == 0 || file_time(&session->arena, path) == 0) return;
    *count += file_delete(&session->arena, path);
}

static void print_count(Session* session, const char* what, u32 count) {
    Text text = {};
    text_init(&text, &session->arena);
    put(&text, what);
    put_u64(&text, count);
    put(&text, " files.\n");
    print(text_str(&text));
}

// `-t clean [-g] [targets]`: deletes what the edges behind the targets make, or every edge without any. What a
// generator made, such as build.ninja, stays unless -g is given.
static int tool_clean(Session* session, Slice<Str> args) {
    NinjaFile* file = &session->file;
    Arena* arena = &session->arena;
    bool generated = false;
    while (args.count != 0 && str_eq(args[0], str_lit("-g"))) {
        generated = true;
        args = {args.data + 1, args.count - 1};
    }
    u8* wanted = push_array_zero<u8>(arena, u64{file->edges.count} + 1);
    Array<u32> work = {};
    work.init(arena);
    if (args.count != 0) {
        if (!find_targets(session, args, &work)) return 1;
        while (work.count != 0) {
            const u32 producer = file->producer[work.pop()];
            if (producer == 0 || wanted[producer - 1]) continue;
            wanted[producer - 1] = 1;
            const NinjaEdge& edge = file->edges[producer - 1];
            for (u32 i = 0; i < edge.inputs.count; ++i) work.push(file->paths[edge.inputs.first + i].node);
        }
    }
    u32 count = 0;
    for (u32 e = 0; e < file->edges.count; ++e) {
        const NinjaEdge& edge = file->edges[e];
        if (ninja_is_phony(edge) || (args.count != 0 && !wanted[e])) continue;
        if (!generated && ninja_edge_var(file, arena, e, "generator").len != 0) continue;
        for (u32 i = 0; i < edge.outputs.count; ++i) clean_file(session, ninja_str(file, file->paths[edge.outputs.first + i].text), &count);
        clean_file(session, ninja_edge_var(file, arena, e, "depfile"), &count);
        clean_file(session, ninja_edge_var(file, arena, e, "rspfile"), &count);
    }
    print_count(session, "Cleaned ", count);
    return 0;
}

// `-t cleandead`: deletes what an earlier build file made and this one no longer knows.
static int tool_cleandead(Session* session) {
    NinjaFile* file = &session->file;
    u8* known = push_array_zero<u8>(&session->arena, ninja_node_count(file));
    for (const NinjaPath& path : file->paths) known[path.node] = 1;
    u32 count = 0;
    bool forgot = false;
    for (u32 node = 1; node < session->log.by_node.count; ++node) {
        if (!ninja_log_find(&session->log, node) || known[node]) continue;
        clean_file(session, ninja_node_text(file, node), &count);
        session->log.by_node[node] = 0;
        forgot = true;
    }
    if (forgot) ninja_log_rewrite(&session->log, file, &session->arena);
    if (count != 0) print_count(session, "Cleaned ", count);
    return 0;
}

// `-t restat [outputs]`: takes the outputs as they are now for up to date. CMake does this for the files it wrote.
static int tool_restat(Session* session, Slice<Str> args) {
    NinjaLog* log = &session->log;
    u8* wanted = push_array_zero<u8>(&session->arena, ninja_node_count(&session->file));
    for (Str arg : args) wanted[ninja_find_node(&session->file, arg)] = 1;
    for (u32 node = 1; node < log->by_node.count; ++node) {
        if (log->by_node[node] == 0 || (args.count != 0 && !wanted[node])) continue;
        NinjaRecord* record = &log->records[log->by_node[node]];
        record->started = file_time(&session->arena, ninja_node_text(&session->file, node));
        record->output_time = record->started;
    }
    return log->records.count == 1 || ninja_log_rewrite(log, &session->file, &session->arena) ? 0 : 1;
}

// `-t targets`: every output with its rule. (Ninja's `all`; its other listings show parts of this one.)
static int tool_targets(Session* session) {
    const NinjaFile* file = &session->file;
    Text text = {};
    text_init(&text, &session->arena);
    for (const NinjaEdge& edge : file->edges) {
        for (u32 i = 0; i < edge.outputs.count; ++i) {
            put(&text, ninja_str(file, file->paths[edge.outputs.first + i].text));
            put(&text, ": ");
            put(&text, ninja_str(file, file->rules[edge.rule].name));
            put_char(&text, '\n');
        }
    }
    print(text_str(&text));
    return 0;
}

// `-t commands [targets]`: the commands that make the targets, in an order they can run in.
static int tool_commands(Session* session, Slice<Str> args) {
    Array<u32> targets = {};
    targets.init(&session->arena);
    NinjaPlan plan = {};
    NinjaError error = {};
    if (!find_targets(session, args, &targets) || !ninja_plan_init(&plan)) return 1;
    if (!ninja_plan_make(&plan, &session->file, &session->log, targets.slice(), &error)) {
        print_error(&session->arena, error);
        return 1;
    }
    Text text = {};
    text_init(&text, &session->arena);
    for (u32 edge : plan.order) {
        if (ninja_is_phony(session->file.edges[edge])) continue;
        put(&text, ninja_edge_var(&session->file, &plan.arena, edge, "command", true));
        put_char(&text, '\n');
    }
    print(text_str(&text));
    return 0;
}

// `-t deps [outputs]`: the files the log says the outputs were made from.
static int tool_deps(Session* session, Slice<Str> args) {
    const NinjaLog* log = &session->log;
    u8* wanted = push_array_zero<u8>(&session->arena, ninja_node_count(&session->file));
    for (Str arg : args) wanted[ninja_find_node(&session->file, arg)] = 1;
    Text text = {};
    text_init(&text, &session->arena);
    for (u32 node = 1; node < log->by_node.count; ++node) {
        const NinjaRecord* record = ninja_log_find(log, node);
        if (!record || !record->has_deps || (args.count != 0 && !wanted[node])) continue;
        put(&text, ninja_node_text(&session->file, node));
        put(&text, ": #deps ");
        put_u64(&text, record->deps.count);
        put_char(&text, '\n');
        for (u32 i = 0; i < record->deps.count; ++i) {
            put(&text, "    ");
            put(&text, ninja_node_text(&session->file, log->deps[record->deps.first + i]));
            put_char(&text, '\n');
        }
        put_char(&text, '\n');
    }
    print(text_str(&text));
    return 0;
}

static int run_tool(Session* session, const Options& options) {
    const Str tool = options.tool;
    // (CMake runs these two after every configure.)
    const bool log_only = str_eq(tool, str_lit("recompact")) || str_eq(tool, str_lit("restat"));
    if (!session_open(session, options, !log_only)) return 1;
    if (str_eq(tool, str_lit("recompact")))
        return session->log.records.count == 1 || ninja_log_rewrite(&session->log, &session->file, &session->arena) ? 0 : 1;
    if (str_eq(tool, str_lit("restat"))) return tool_restat(session, options.targets);
    if (str_eq(tool, str_lit("clean"))) return tool_clean(session, options.targets);
    if (str_eq(tool, str_lit("cleandead"))) return tool_cleandead(session);
    if (str_eq(tool, str_lit("targets"))) return tool_targets(session);
    if (str_eq(tool, str_lit("commands"))) return tool_commands(session, options.targets);
    if (str_eq(tool, str_lit("deps"))) return tool_deps(session, options.targets);
    print_error(&session->arena, {"unknown tool", tool, {}, 0});
    return 1;
}

static int run_main(int argc, char** argv) {
    static Session session;
    if (!arena_init(&session.arena, {.reserve_size = gigabytes(4), .name = "ucc-ninja"})) return 1;
    Arena* arena = &session.arena;
    Options options = {};
    const Parsed parsed = parse_options(arena, program_args(arena, argc, argv), &options);
    if (parsed == Parsed::Version || parsed == Parsed::Help) {
        print(str_from_cstr(parsed == Parsed::Version ? kNinjaVersion : kUsage));
        return 0;
    }
    if (parsed == Parsed::Usage) {
        errf("%s", kUsage);
        return 1;
    }
    if (options.dir.len != 0) {
        // (Editors look for this line, with Ninja's name in it, to find the files that errors name.)
        if (options.tool.len == 0 && !options.run.quiet) {
            Text text = {};
            text_init(&text, arena);
            put(&text, "ninja: Entering directory `");
            put(&text, options.dir);
            put(&text, "'\n");
            print(text_str(&text));
        }
        if (!ucc::os_set_cwd(ucc::os_from_utf8(arena, {reinterpret_cast<const u8*>(options.dir.data), options.dir.len}))) {
            print_error(arena, {"cannot change to", options.dir, {}, 0});
            return 1;
        }
    }
    return options.tool.len != 0 ? run_tool(&session, options) : run_build(&session, options);
}

}  // namespace uc::exec

int main(int argc, char** argv) { return uc::exec::run_main(argc, argv); }
