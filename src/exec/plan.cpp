#include "exec/plan.h"

#include "base/hash_map.h"
#include "exec/cmdline.h"
#include "exec/json.h"
#include "exec/sys.h"
#include "server/cc_args.h"

namespace uc::exec {

// What an action costs until a build has measured it (history_apply).
static const u32 kUnknownCostMs = 1000;

// The names an action uses, which can be defined further down in the file. One per action.
struct PlanNames {
    StrId pool;
    StrId environment;
};
UC_ASSERT_PLAIN_DATA(PlanNames);

struct Plan {
    Graph* graph;
    JsonReader reader;
    StrId directory;
    Array<PlanNames> names;  // parallel to Graph::actions
    Array<StrId> pools;      // the names of Graph::pool_depths
    Array<StrId> sets;       // the names of Graph::env_sets
};
UC_ASSERT_PLAIN_DATA(Plan);

static bool key_is(Str key, const char* name) { return str_eq(key, str_from_cstr(name)); }

static bool fail(Plan* p, const char* message) {
    if (!p->reader.error) p->reader.error = message;
    return false;
}

bool plan_is(Arena* scratch, Str json) {
    JsonReader r = {};
    json_begin(&r, json);
    json_object_begin(&r);
    Temp temp = temp_begin(scratch);
    Str key = {};
    bool ours = false;
    while (json_object_next(&r, scratch, &key) && !key_is(key, "Actions")) {
        ours = key_is(key, "actions") || key_is(key, "version");
        if (ours) break;
        json_skip(&r);
    }
    temp_end(temp);
    return ours;
}

// ---------------------------------------------------------------- reading

static bool read_string(Plan* p, StrId* out) {
    Temp temp = temp_begin(&p->graph->scratch);
    Str text = {};
    const bool ok = json_string(&p->reader, &p->graph->scratch, &text);
    if (ok) *out = strtab_intern(&p->graph->strings, text);
    temp_end(temp);
    return ok;
}

static bool read_strings(Plan* p, Array<StrId>* into, Range* out) {
    out->first = into->count;
    if (!json_array_begin(&p->reader)) return false;
    while (json_array_next(&p->reader)) {
        StrId text = {};
        if (!read_string(p, &text)) return false;
        into->push(text);
    }
    out->count = into->count - out->first;
    return !p->reader.error;
}

static bool read_whole_number(Plan* p, u32* out) {
    double value = 0;
    if (!json_number(&p->reader, &value)) return false;
    if (value < 0 || value >= 4294967295.0 || value != static_cast<double>(static_cast<u32>(value))) return fail(p, "expected a whole number, 0 or more");
    *out = static_cast<u32>(value);
    return true;
}

// {"NAME": "value", ...}
static bool read_variables(Plan* p, Array<EnvVar>* into, Range* out) {
    Graph* graph = p->graph;
    out->first = into->count;
    if (!json_object_begin(&p->reader)) return false;
    for (;;) {
        Temp temp = temp_begin(&graph->scratch);
        Str key = {};
        const bool more = json_object_next(&p->reader, &graph->scratch, &key);
        EnvVar var = {};
        if (more) var.name = strtab_intern(&graph->strings, key);
        temp_end(temp);
        if (!more || !read_string(p, &var.value)) break;
        into->push(var);
    }
    out->count = into->count - out->first;
    return !p->reader.error;
}

// {"name": <value>, ...}: `read` reads each value.
template <typename Read>
static bool read_named(Plan* p, Array<StrId>* names, Read read) {
    if (!json_object_begin(&p->reader)) return false;
    for (;;) {
        Temp temp = temp_begin(&p->graph->scratch);
        Str key = {};
        const bool more = json_object_next(&p->reader, &p->graph->scratch, &key);
        const StrId name = more ? strtab_intern(&p->graph->strings, key) : StrId{};
        temp_end(temp);
        if (!more || !read()) break;
        names->push(name);
    }
    return !p->reader.error;
}

// "arguments": a list, which is quoted here, or one string, which is the command line as it is.
static bool read_arguments(Plan* p, Action* action, bool* as_list) {
    Graph* graph = p->graph;
    *as_list = !json_is_string(&p->reader);
    if (*as_list) return read_strings(p, &graph->rsp_args, &action->rsp);
    if (!read_string(p, &action->command_args)) return false;
    action->rsp.first = graph->rsp_args.count;
    Temp temp = temp_begin(&graph->scratch);
    ArgCursor cursor = args_begin(graph_str(graph, action->command_args));
    Str arg = {};
    while (args_next(&cursor, &graph->scratch, &arg)) graph->rsp_args.push(strtab_intern(&graph->strings, arg));
    temp_end(temp);
    action->rsp.count = graph->rsp_args.count - action->rsp.first;
    return true;
}

static bool read_action(Plan* p) {
    Graph* graph = p->graph;
    JsonReader* r = &p->reader;
    Action action = {};
    action.id = graph->actions.count;
    action.cost_ms = kUnknownCostMs;
    action.flags = kActionShowStatus | kActionShowLog | kActionDeleteOutputsOnError;
    PlanNames names = {};
    bool as_list = true;
    if (!json_object_begin(r)) return false;
    for (;;) {
        Temp temp = temp_begin(&graph->scratch);
        Str key = {};
        if (!json_object_next(r, &graph->scratch, &key)) {
            temp_end(temp);
            break;
        }
        bool ok = true;
        bool set = false;
        if (key_is(key, "id")) {
            ok = read_whole_number(p, &action.id);
        } else if (key_is(key, "kind")) {
            ok = read_string(p, &action.type);
            const Str kind = graph_str(graph, action.type);
            if (ok && key_is(kind, "compile")) action.kind = ActionKind::Compile;
            else if (ok && key_is(kind, "link")) action.kind = ActionKind::Link;
            else if (ok && !key_is(kind, "other")) ok = fail(p, "a kind is \"compile\", \"link\" or \"other\", not this");
        } else if (key_is(key, "description")) {
            ok = read_string(p, &action.status);
        } else if (key_is(key, "program")) {
            ok = read_string(p, &action.command_path);
        } else if (key_is(key, "arguments")) {
            ok = read_arguments(p, &action, &as_list);
        } else if (key_is(key, "response_file")) {
            ok = read_string(p, &action.response_file);
        } else if (key_is(key, "directory")) {
            ok = read_string(p, &action.working_dir);
        } else if (key_is(key, "environment")) {
            ok = read_string(p, &names.environment);
        } else if (key_is(key, "after")) {
            action.prereqs.first = graph->edges.count;
            ok = json_array_begin(r);
            while (ok && json_array_next(r)) {
                u32 id = 0;
                ok = read_whole_number(p, &id);
                graph->edges.push(id);
            }
            action.prereqs.count = graph->edges.count - action.prereqs.first;
        } else if (key_is(key, "outputs")) {
            ok = read_strings(p, &graph->files, &action.outputs);
        } else if (key_is(key, "keep_outputs_on_error")) {
            ok = json_bool(r, &set);
            if (set) action.flags &= static_cast<u8>(~kActionDeleteOutputsOnError);
        } else if (key_is(key, "pool")) {
            ok = read_string(p, &names.pool);
        } else if (key_is(key, "remote")) {
            ok = json_bool(r, &set);
            if (set) action.flags |= kActionRemote | kActionInUba;
        } else {
            ok = fail(p, "an action has no such key");
        }
        temp_end(temp);
        if (!ok) break;
    }
    if (r->error) return false;
    if (action.command_path.value == 0) return fail(p, "this action has no \"program\"");
    if (!as_list && action.response_file.value != 0) return fail(p, "a \"response_file\" needs \"arguments\" that are a list");
    graph->actions.push(action);
    p->names.push(names);
    return true;
}

// ---------------------------------------------------------------- once all of it is read

// `path` as a full path: joined to `directory` if it is relative.
static StrId full_path(Graph* graph, StrId directory, StrId path) {
    const Str text = graph_str(graph, path);
    if (path_is_absolute(text)) return path;
    if (text.len == 0) return directory;
    const Str dir = graph_str(graph, directory);
    Temp temp = temp_begin(&graph->scratch);
    Text full = {};
    text_init(&full, &graph->scratch);
    put(&full, dir);
    if (dir.len != 0 && dir.data[dir.len - 1] != '/' && dir.data[dir.len - 1] != '\\') put_char(&full, '/');
    put(&full, text);
    const StrId id = strtab_intern(&graph->strings, text_str(&full));
    temp_end(temp);
    return id;
}

// The program to start: found in the PATH if it is a name alone, else a full path.
static StrId full_program(Graph* graph, StrId directory, StrId program) {
    Temp temp = temp_begin(&graph->scratch);
    const Str text = graph_str(graph, program);
    const Str found = path_leaf(text).len == text.len ? program_find(&graph->scratch, text) : graph_str(graph, full_path(graph, directory, program));
    char* native = push_array<char>(&graph->scratch, found.len);
    for (u64 i = 0; i < found.len; ++i) {
#ifdef _WIN32
        native[i] = found.data[i] == '/' ? '\\' : found.data[i];  // (cmd.exe among others wants its own name so)
#else
        native[i] = found.data[i];
#endif
    }
    const StrId id = strtab_intern(&graph->strings, Str{native, found.len});
    temp_end(temp);
    return id;
}

// The index of `name` in `names`, or 0, which is no name's.
static u32 find_name(const Array<StrId>& names, StrId name) {
    for (u32 i = 1; i < names.count; ++i) {
        if (names[i] == name) return i;
    }
    return 0;
}

static bool finish_action(Plan* p, u32 index, HashMap<u32, u32>* made_by, GraphError* error) {
    Graph* graph = p->graph;
    Action* action = &graph->actions[index];
    const PlanNames names = p->names[index];
    action->pool = find_name(p->pools, names.pool);
    action->environment = find_name(p->sets, names.environment);
    if (names.pool.value != 0 && action->pool == 0) {
        *error = {"an action names a pool that \"pools\" does not have", 0, action->id};
        return false;
    }
    if (names.environment.value != 0 && action->environment == 0) {
        *error = {"an action names an environment that \"environments\" does not have", 0, action->id};
        return false;
    }
    // (An agent starts processes with the build's environment.)
    if (action->environment != 0) action->flags &= static_cast<u8>(~(kActionRemote | kActionInUba));

    action->working_dir = full_path(graph, p->directory, action->working_dir);
    action->command_path = full_program(graph, action->working_dir, action->command_path);
    for (u32 f = action->outputs.first, end = f + action->outputs.count; f < end; ++f) {
        graph->files[f] = full_path(graph, action->working_dir, graph->files[f]);
        bool added = false;
        made_by->find_or_add(graph->files[f].value, index, &added);
        if (!added) {
            *error = {"an action has an output that is listed already", 0, action->id};
            return false;
        }
    }
    if (action->status.value == 0) {
        const StrId named = action->outputs.count != 0 ? graph->files[action->outputs.first] : action->command_path;
        action->status = strtab_intern(&graph->strings, path_leaf(graph_str(graph, named)));
    }
    if (action->response_file.value == 0 && action->command_args.value != 0) return true;  // one string, taken as it is
    Temp temp = temp_begin(&graph->scratch);
    Text line = {};
    text_init(&line, &graph->scratch);
    if (action->response_file.value != 0) {
        action->response_file = full_path(graph, action->working_dir, action->response_file);
        put(&line, "@\"");
        put(&line, graph_str(graph, action->response_file));
        put_char(&line, '"');
    } else {
        for (u32 k = action->rsp.first, end = k + action->rsp.count; k < end; ++k) put_arg(&line, graph_str(graph, graph->rsp_args[k]));
    }
    action->command_args = strtab_intern(&graph->strings, text_str(&line));
    temp_end(temp);
    return true;
}

bool plan_load(Graph* graph, Str json, Str cwd, GraphError* error) {
    Plan plan = {};
    Plan* p = &plan;
    JsonReader* r = &p->reader;
    p->graph = graph;
    p->names.init(&graph->arena);
    p->pools.init(&graph->arena);
    p->sets.init(&graph->arena);
    p->pools.push({});
    p->sets.push({});
    u32 version = 0;
    bool has_actions = false;
    json_begin(r, json);
    json_object_begin(r);
    for (;;) {
        Temp temp = temp_begin(&graph->scratch);
        Str key = {};
        if (!json_object_next(r, &graph->scratch, &key)) {
            temp_end(temp);
            break;
        }
        bool ok = true;
        if (key_is(key, "version")) {
            ok = read_whole_number(p, &version);
            if (ok && version != kPlanVersion) ok = fail(p, "this ucc-build reads version 1 of the format");
        } else if (key_is(key, "directory")) {
            ok = read_string(p, &p->directory);
        } else if (key_is(key, "environment")) {
            Range all = {};
            ok = read_variables(p, &graph->env, &all);
        } else if (key_is(key, "environments")) {
            ok = read_named(p, &p->sets, [&] {
                Range vars = {};
                const bool read = read_variables(p, &graph->env_set_vars, &vars);
                graph->env_sets.push(vars);
                return read;
            });
        } else if (key_is(key, "pools")) {
            ok = read_named(p, &p->pools, [&] {
                u32 depth = 0;
                const bool read = read_whole_number(p, &depth) && (depth != 0 || fail(p, "a pool runs at least 1 action at once"));
                graph->pool_depths.push(depth);
                return read;
            });
        } else if (key_is(key, "actions")) {
            has_actions = true;
            ok = json_array_begin(r);
            while (ok && json_array_next(r)) ok = read_action(p);
        } else {
            ok = fail(p, "a plan has no such key");
        }
        temp_end(temp);
        if (!ok) break;
    }
    if (!r->error && version == 0) fail(p, "a plan needs \"version\": 1");
    if (!r->error && !has_actions) fail(p, "a plan needs \"actions\"");
    if (r->error) {
        error->message = r->error;
        error->in_text = true;
        error->offset = json_offset(r);
        return false;
    }

    p->directory = full_path(graph, strtab_intern(&graph->strings, cwd), p->directory);
    HashMap<u32, u32> made_by = {};
    made_by.init(&graph->arena, graph->files.count);
    for (u32 i = 0; i < graph->actions.count; ++i) {
        if (!finish_action(p, i, &made_by, error)) return false;
    }
    return true;
}

// ---------------------------------------------------------------- looking for mistakes

static const u32 kShownMistakes = 20;

// Whether `action` waits for `before`, directly or not. `seen` has a mark per action, and `mark` is one not used yet.
static bool waits_for(const Graph* graph, u32 action, u32 before, u32* seen, u32 mark, Array<u32>* stack) {
    stack->clear();
    stack->push(action);
    while (stack->count != 0) {
        const Action& a = graph->actions[stack->pop()];
        for (u32 e = a.prereqs.first, end = e + a.prereqs.count; e < end; ++e) {
            const u32 next = graph->edges[e];
            if (next == before) return true;
            if (seen[next] == mark) continue;
            seen[next] = mark;
            stack->push(next);
        }
    }
    return false;
}

static void put_action(Text* text, const Graph* graph, u32 index) {
    put(text, "action ");
    put_u64(text, graph->actions[index].id);
    put(text, " (");
    put(text, graph_str(graph, graph->actions[index].status));
    put_char(text, ')');
}

// Why our frontend leaves the compile to clang-cl; null if it takes it.
static const char* left_to_clang(Graph* graph, const Action& action) {
    Arena* arena = &graph->scratch;
    Array<Str> args = {};
    args.init(arena, action.rsp.count);
    for (u32 k = action.rsp.first, end = k + action.rsp.count; k < end; ++k) args.push(graph_str(graph, graph->rsp_args[k]));
    for (Str arg : args) {
        if (arg.len != 0 && arg.data[0] == '@') return nullptr;  // (what is in that file is not known here)
    }
    return ucc::cc_read(arena, args.slice()).not_ours;
}

// A form our frontend leaves alone, and how many compiles have it.
struct Left {
    const char* why;
    u32 count;
    u32 first;
};
UC_ASSERT_PLAIN_DATA(Left);

u32 plan_check(Graph* graph, Slice<StrId> compilers, Text* text) {
    const u32 n = graph->actions.count;
    Arena* scratch = &graph->scratch;
    Temp temp = temp_begin(scratch);
    HashMap<u32, u32> made_by = {};  // a file's normal path: the action that makes it
    made_by.init(scratch, graph->files.count);
    for (u32 i = 0; i < n; ++i) {
        const Action& action = graph->actions[i];
        for (u32 f = action.outputs.first, end = f + action.outputs.count; f < end; ++f) {
            Temp one = temp_begin(scratch);
            const StrId path = strtab_intern(&graph->strings, path_normalize(scratch, graph_str(graph, action.working_dir), graph_str(graph, graph->files[f])));
            temp_end(one);
            made_by.put(path.value, i);
        }
    }

    u32* seen = push_array_zero<u32>(scratch, u64{n} + 1);
    Array<u32> stack = {};
    stack.init(scratch, 256);
    u32 mark = 0;
    u32 found = 0;
    auto check = [&](u32 action, u32 before, Str file) {
        if (before == action || waits_for(graph, action, before, seen, ++mark, &stack)) return;
        if (++found > kShownMistakes) return;
        put(text, "ucc-build: ");
        put_action(text, graph, action);
        put(text, " uses ");
        put(text, file);
        put(text, " and does not wait for what makes it, ");
        put_action(text, graph, before);
        put_char(text, '\n');
    };
    for (u32 i = 0; i < n; ++i) {
        const Action& action = graph->actions[i];
        for (u32 k = action.rsp.first, end = k + action.rsp.count; k < end; ++k) {
            const Str arg = graph_str(graph, graph->rsp_args[k]);
            Temp one = temp_begin(scratch);
            StrId path = {};
            const bool known = arg.len != 0 && strtab_find(&graph->strings, path_normalize(scratch, graph_str(graph, action.working_dir), arg), &path);
            temp_end(one);
            const u32* before = known ? made_by.find(path.value) : nullptr;
            if (before) check(i, *before, arg);
        }
        const u32 pch = graph->compiles[i].pch_action;
        if (pch != 0) check(i, pch - 1, str_lit("a precompiled header"));
    }
    if (found > kShownMistakes) {
        put(text, "ucc-build: and ");
        put_u64(text, found - kShownMistakes);
        put(text, " more like these\n");
    }

    Left left[16] = {};
    u32 kinds = 0;
    u32 compiles = 0;
    for (u32 i = 0; i < n; ++i) {
        const Action& action = graph->actions[i];
        bool ours = false;
        for (StrId compiler : compilers) ours |= action.command_path == compiler;
        if (!ours || action.kind != ActionKind::Compile) continue;
        ++compiles;
        Temp one = temp_begin(scratch);
        const char* why = left_to_clang(graph, action);
        temp_end(one);
        if (!why) continue;
        u32 at = 0;
        while (at < kinds && left[at].why != why) ++at;
        if (at == 16) continue;
        if (at == kinds) left[kinds++] = {why, 0, i};
        ++left[at].count;
    }
    for (u32 k = 0; k < kinds; ++k) {
        put(text, "ucc-build: ");
        put_u64(text, left[k].count);
        put(text, " of ");
        put_u64(text, compiles);
        put(text, " compiles by our compiler go to clang-cl because of their arguments (\"");
        put(text, left[k].why);
        put(text, "\"), the first of them ");
        put_action(text, graph, left[k].first);
        put_char(text, '\n');
    }
    temp_end(temp);
    return found;
}

}  // namespace uc::exec
