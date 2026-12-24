#include "exec/graph.h"

#include "base/hash.h"
#include "base/hash_map.h"
#include "exec/cmdline.h"
#include "exec/json.h"
#include "exec/sys.h"
#include "exec/text.h"
#include "server/args.h"

namespace uc::exec {

static const u32 kDefaultCostMs = 1000;

bool graph_init(Graph* graph) {
    if (!arena_init(&graph->arena, {.reserve_size = gigabytes(8), .name = "dependency graph"})) return false;
    if (!arena_init(&graph->scratch, {.reserve_size = gigabytes(4), .name = "dependency graph scratch"})) return false;
    if (!strtab_init(&graph->strings)) return false;
    graph->env.init(&graph->arena);
    graph->actions.init(&graph->arena);
    graph->edges.init(&graph->arena);
    graph->reverse_edges.init(&graph->arena);
    graph->files.init(&graph->arena);
    graph->rsp_args.init(&graph->arena);
    graph->pool_depths.init(&graph->arena);
    graph->pool_depths.push(0);
    graph->order.init(&graph->arena);
    graph->compiles.init(&graph->arena);
    graph->groups.init(&graph->arena);
    return true;
}

void graph_destroy(Graph* graph) {
    strtab_destroy(&graph->strings);
    arena_destroy(&graph->scratch);
    arena_destroy(&graph->arena);
    *graph = {};
}

// ---------------------------------------------------------------- loading

// A string value, interned. JSON null gives the empty string.
static bool read_string(Graph* graph, JsonReader* r, StrId* out) {
    if (json_null(r)) {
        *out = {};
        return true;
    }
    Temp temp = temp_begin(&graph->scratch);
    Str text = {};
    bool ok = json_string(r, &graph->scratch, &text);
    if (ok) *out = strtab_intern(&graph->strings, text);
    temp_end(temp);
    return ok;
}

static bool read_flag(JsonReader* r, u8* flags, u8 bit) {
    bool value = false;
    if (!json_bool(r, &value)) return false;
    if (value) *flags |= bit;
    return true;
}

static bool read_ids(Graph* graph, JsonReader* r, Range* out) {
    out->first = graph->edges.count;
    if (!json_array_begin(r)) return false;
    while (json_array_next(r)) {
        double id = 0;
        if (!json_number(r, &id)) return false;
        graph->edges.push(static_cast<u32>(id));
    }
    out->count = graph->edges.count - out->first;
    return !r->error;
}

static bool read_files(Graph* graph, JsonReader* r, Range* out) {
    out->first = graph->files.count;
    if (!json_array_begin(r)) return false;
    while (json_array_next(r)) {
        StrId file = {};
        if (!read_string(graph, r, &file)) return false;
        graph->files.push(file);
    }
    out->count = graph->files.count - out->first;
    return !r->error;
}

// UBT gives the response file as its lines. Each line holds one or more arguments, quoted as
// they are in the file; they are stored unquoted, one entry per argument.
static bool read_response_file(Graph* graph, JsonReader* r, Range* out) {
    out->first = graph->rsp_args.count;
    if (json_null(r)) return true;
    if (!json_array_begin(r)) return false;
    while (json_array_next(r)) {
        Temp temp = temp_begin(&graph->scratch);
        Str line = {};
        bool ok = json_string(r, &graph->scratch, &line);
        if (ok) {
            ArgCursor cursor = args_begin(line);
            Str arg = {};
            while (args_next(&cursor, &graph->scratch, &arg)) graph->rsp_args.push(strtab_intern(&graph->strings, arg));
        }
        temp_end(temp);
        if (!ok) return false;
    }
    out->count = graph->rsp_args.count - out->first;
    return !r->error;
}

static bool key_is(Str key, const char* name) { return str_eq(key, str_from_cstr(name)); }

static bool read_action(Graph* graph, JsonReader* r) {
    Action action = {};
    action.id = graph->actions.count;  // UBT numbers them in order; an explicit Id overrides this
    action.cost_ms = kDefaultCostMs;
    if (!json_object_begin(r)) return false;
    for (;;) {
        Temp temp = temp_begin(&graph->scratch);
        Str key = {};
        bool more = json_object_next(r, &graph->scratch, &key);
        bool ok = true;
        if (!more) {
            // The end of the object, or an error.
        } else if (key_is(key, "Id")) {
            double id = 0;
            ok = json_number(r, &id);
            action.id = static_cast<u32>(id);
        } else if (key_is(key, "Type")) {
            ok = read_string(graph, r, &action.type);
            Str type = graph_str(graph, action.type);
            if (str_eq(type, str_lit("Compile"))) action.kind = ActionKind::Compile;
            else if (str_eq(type, str_lit("Link"))) action.kind = ActionKind::Link;
        } else if (key_is(key, "WorkingDirectory")) {
            ok = read_string(graph, r, &action.working_dir);
        } else if (key_is(key, "CommandPath")) {
            ok = read_string(graph, r, &action.command_path);
        } else if (key_is(key, "CommandArguments")) {
            ok = read_string(graph, r, &action.command_args);
        } else if (key_is(key, "CommandDescription")) {
            ok = read_string(graph, r, &action.description);
        } else if (key_is(key, "StatusDescription")) {
            ok = read_string(graph, r, &action.status);
        } else if (key_is(key, "DependencyListFile")) {
            ok = read_string(graph, r, &action.dependency_list);
        } else if (key_is(key, "bDeleteProducedItemsOnError")) {
            ok = read_flag(r, &action.flags, kActionDeleteOutputsOnError);
        } else if (key_is(key, "bShouldOutputStatusDescription")) {
            ok = read_flag(r, &action.flags, kActionShowStatus);
        } else if (key_is(key, "bShouldOutputLog")) {
            ok = read_flag(r, &action.flags, kActionShowLog);
        } else if (key_is(key, "bCanExecuteRemotely")) {
            ok = read_flag(r, &action.flags, kActionRemote);
        } else if (key_is(key, "bCanExecuteInUBA")) {
            ok = read_flag(r, &action.flags, kActionInUba);
        } else if (key_is(key, "PrerequisiteActions")) {
            ok = read_ids(graph, r, &action.prereqs);
        } else if (key_is(key, "ProducedItems")) {
            ok = read_files(graph, r, &action.outputs);
        } else if (key_is(key, "ResponseFileContents")) {
            ok = read_response_file(graph, r, &action.rsp);
        } else {
            ok = json_skip(r);
        }
        temp_end(temp);
        if (!more || !ok) break;
    }
    if (r->error) return false;
    graph->actions.push(action);
    return true;
}

static bool read_environment(Graph* graph, JsonReader* r) {
    if (!json_object_begin(r)) return false;
    for (;;) {
        Temp temp = temp_begin(&graph->scratch);
        Str key = {};
        bool more = json_object_next(r, &graph->scratch, &key);
        EnvVar var = {};
        bool ok = more;
        if (more) {
            var.name = strtab_intern(&graph->strings, key);
            ok = read_string(graph, r, &var.value);
        }
        temp_end(temp);
        if (!ok) break;
        graph->env.push(var);
    }
    return !r->error;
}

bool graph_load(Graph* graph, Str json, GraphError* error) {
    JsonReader reader = {};
    JsonReader* r = &reader;
    json_begin(r, json);
    json_object_begin(r);
    for (;;) {
        Temp temp = temp_begin(&graph->scratch);
        Str key = {};
        bool more = json_object_next(r, &graph->scratch, &key);
        bool ok = true;
        if (!more) {
            // The end of the object, or an error.
        } else if (key_is(key, "Environment")) {
            ok = read_environment(graph, r);
        } else if (key_is(key, "Actions")) {
            ok = json_array_begin(r);
            while (ok && json_array_next(r)) ok = read_action(graph, r);
        } else {
            ok = json_skip(r);
        }
        temp_end(temp);
        if (!more || !ok) break;
    }
    if (r->error) {
        error->message = r->error;
        error->offset = json_offset(r);
        return false;
    }
    return true;
}

// ---------------------------------------------------------------- linking

bool graph_link(Graph* graph, GraphError* error) {
    u32 n = graph->actions.count;
    Action* actions = graph->actions.data;
    Temp temp = temp_begin(&graph->scratch);
    bool ok = true;

    HashMap<u32, u32> by_id = {};
    by_id.init(&graph->scratch, n);
    for (u32 i = 0; i < n && ok; ++i) {
        bool added = false;
        // The all-ones id is the one key the map cannot hold; UBT counts up from zero.
        if (actions[i].id != 0xFFFFFFFFu) by_id.find_or_add(actions[i].id, i, &added);
        if (!added) {
            *error = {"two actions have the same Id", 0, actions[i].id};
            ok = false;
        }
    }

    // Prerequisite ids become indices, and each action learns how many wait on it.
    u32* waiting = push_array_zero<u32>(&graph->scratch, u64{n} + 1);
    for (u32 i = 0; i < n && ok; ++i) {
        for (u32 e = actions[i].prereqs.first, e_end = e + actions[i].prereqs.count; e < e_end; ++e) {
            u32* index = by_id.find(graph->edges[e]);
            if (!index) {
                *error = {"an action names a prerequisite that is not in the file", 0, actions[i].id};
                ok = false;
                break;
            }
            graph->edges[e] = *index;
            ++waiting[*index];
        }
    }

    if (ok) {
        graph->reverse_edges.clear();
        u32* filled = graph->reverse_edges.push_n(graph->edges.count);
        u32 first = 0;
        for (u32 i = 0; i < n; ++i) {
            actions[i].dependents = {first, 0};
            first += waiting[i];
        }
        for (u32 i = 0; i < n; ++i) {
            for (u32 e = actions[i].prereqs.first, e_end = e + actions[i].prereqs.count; e < e_end; ++e) {
                Action* before = &actions[graph->edges[e]];
                filled[before->dependents.first + before->dependents.count++] = i;
            }
        }

        // Order: an action goes in once all its prerequisites are in.
        u32* missing = waiting;  // reused: now the number of prerequisites not yet ordered
        for (u32 i = 0; i < n; ++i) missing[i] = actions[i].prereqs.count;
        graph->order.clear();
        graph->order.reserve(n);
        for (u32 i = 0; i < n; ++i) {
            if (missing[i] == 0) graph->order.push(i);
        }
        for (u32 head = 0; head < graph->order.count; ++head) {
            const Action& done = actions[graph->order[head]];
            for (u32 e = done.dependents.first, e_end = e + done.dependents.count; e < e_end; ++e) {
                u32 after = graph->reverse_edges[e];
                if (--missing[after] == 0) graph->order.push(after);
            }
        }
        if (graph->order.count != n) {
            u32 stuck = 0;
            while (missing[stuck] == 0) ++stuck;
            *error = {"the actions depend on each other in a cycle", 0, actions[stuck].id};
            ok = false;
        }
    }

    temp_end(temp);
    if (!ok) return false;

    // An action that compiles IR an earlier action writes costs about what a typical module's
    // -O2 does, not the default: what writes the IR then ranks above most of what compiles it,
    // so the frontends run first and the IR they write is compiled largest first
    // (graph_estimate_from_inputs), instead of in file order.
    for (u32 i = 0; i < n; ++i) {
        for (u32 e = actions[i].prereqs.first, e_end = e + actions[i].prereqs.count; e < e_end && !(actions[i].flags & kActionReadsIr); ++e) {
            const Action& before = actions[graph->edges[e]];
            for (u32 f = before.outputs.first, f_end = f + before.outputs.count; f < f_end; ++f) {
                Str file = graph_str(graph, graph->files[f]);
                if (path_ends_with(file, str_lit(".ll")) || path_ends_with(file, str_lit(".bc"))) actions[i].flags |= kActionReadsIr;
            }
        }
        if ((actions[i].flags & kActionReadsIr) && actions[i].cost_ms == kDefaultCostMs) actions[i].cost_ms = kIrDefaultCostMs;
    }
    graph_prioritize(graph);
    return true;
}

void graph_estimate_from_inputs(Graph* graph, Arena* scratch, u32 action) {
    Action* a = &graph->actions[action];
    u64 bytes = 0;
    for (u32 e = a->prereqs.first, e_end = e + a->prereqs.count; e < e_end; ++e) {
        const Action& before = graph->actions[graph->edges[e]];
        Str cwd = graph_str(graph, before.working_dir);
        for (u32 f = before.outputs.first, f_end = f + before.outputs.count; f < f_end; ++f) {
            Str file = graph_str(graph, graph->files[f]);
            if (!path_ends_with(file, str_lit(".ll")) && !path_ends_with(file, str_lit(".bc"))) continue;
            Temp temp = temp_begin(scratch);
            u64 size = 0;
            if (file_size(scratch, path_normalize(scratch, cwd, file), &size)) bytes += size;
            temp_end(temp);
        }
    }
    if (bytes == 0) return;  // not written, or not found: the estimate stands
    u32 cost = static_cast<u32>(min_of<u64>(max_of<u64>(bytes / kIrBytesPerMs, 1), 0xFFFFFFFFull));
    u64 rest = a->priority - a->cost_ms;  // the chain after it
    a->priority = static_cast<u32>(min_of<u64>(rest + cost, 0xFFFFFFFFull));
    a->cost_ms = cost;
}

void graph_prioritize(Graph* graph) {
    u32 n = graph->actions.count;
    Action* actions = graph->actions.data;
    Temp temp = temp_begin(&graph->scratch);
    // Priority: the cost of the longest chain that starts at the action. Whatever is at the
    // head of the longest chain bounds how soon the build can end, so it should start first.
    u32* chain = push_array<u32>(&graph->scratch, u64{n} + 1);
    graph->longest_chain = 0;
    graph->critical_path_ms = 0;
    graph->total_cost_ms = 0;
    for (u32 k = n; k-- > 0;) {
        u32 i = graph->order[k];
        u32 priority = 0;
        u32 length = 0;
        for (u32 e = actions[i].dependents.first, e_end = e + actions[i].dependents.count; e < e_end; ++e) {
            u32 after = graph->reverse_edges[e];
            priority = max_of(priority, actions[after].priority);
            length = max_of(length, chain[after]);
        }
        u64 total = u64{priority} + actions[i].cost_ms;
        actions[i].priority = static_cast<u32>(min_of<u64>(total, 0xFFFFFFFFull));
        chain[i] = length + 1;
        graph->longest_chain = max_of(graph->longest_chain, chain[i]);
        graph->critical_path_ms = max_of(graph->critical_path_ms, actions[i].priority);
        graph->total_cost_ms += actions[i].cost_ms;
    }
    temp_end(temp);
}

// ---------------------------------------------------------------- analysis

static bool starts_with(Str s, Str prefix) {
    return s.len >= prefix.len && std::memcmp(s.data, prefix.data, prefix.len) == 0;
}

// True if `arg` names `file`: it ends with the file's name, as a whole path component. This is
// how an argument such as /Fo"../Intermediate/x/Actor.cpp.obj" is matched to the output
// D:\engine\Engine\Intermediate\x\Actor.cpp.obj without resolving the path.
static bool names_file(Str arg, Str file) {
    Str leaf = path_leaf(file);
    if (leaf.len == 0 || !path_ends_with(arg, leaf)) return false;
    if (arg.len == leaf.len) return true;
    char before = arg.data[arg.len - leaf.len - 1];
    return before == '/' || before == '\\';
}

// The action that builds the PCH named by an argument's path, or 0. `path` may name the .pch
// itself (cl: /Fp"x.h.pch") or the header it was made from (clang-cl: /FI"x.h" with x.h.pch
// beside it).
static u32 find_pch(Graph* graph, const HashMap<u32, u32>& pch_by_path, Str cwd, Str path) {
    Temp temp = temp_begin(&graph->scratch);
    Str normal = path_normalize(&graph->scratch, cwd, path);
    char* with_suffix = push_array<char>(&graph->scratch, normal.len + 4);
    std::memcpy(with_suffix, normal.data, normal.len);
    std::memcpy(with_suffix + normal.len, ".pch", 4);
    u32 found = 0;
    Str candidates[2] = {normal, Str{with_suffix, normal.len + 4}};
    for (u32 c = 0; c < 2 && found == 0; ++c) {
        StrId id = {};
        if (!strtab_find(&graph->strings, candidates[c], &id)) continue;
        u32* action = pch_by_path.find(id.value);
        if (action) found = *action + 1;
    }
    temp_end(temp);
    return found;
}

void graph_analyze(Graph* graph) {
    u32 n = graph->actions.count;
    Action* actions = graph->actions.data;
    graph->compiles.clear();
    if (n != 0) std::memset(static_cast<void*>(graph->compiles.push_n(n)), 0, u64{n} * sizeof(Compile));
    graph->groups.clear();
    graph->groups.push(Group{});  // index 0 means "no group"
    graph->compile_count = 0;
    graph->pch_count = 0;

    Temp temp = temp_begin(&graph->scratch);

    // Every PCH some action builds, by normalised path.
    HashMap<u32, u32> pch_by_path = {};
    pch_by_path.init(&graph->scratch);
    for (u32 i = 0; i < n; ++i) {
        if (actions[i].kind != ActionKind::Compile) continue;
        Str cwd = graph_str(graph, actions[i].working_dir);
        for (u32 f = actions[i].outputs.first, f_end = f + actions[i].outputs.count; f < f_end; ++f) {
            Str file = graph_str(graph, graph->files[f]);
            if (!path_ends_with(file, str_lit(".pch"))) continue;
            Temp inner = temp_begin(&graph->scratch);
            StrId id = strtab_intern(&graph->strings, path_normalize(&graph->scratch, cwd, file));
            temp_end(inner);
            pch_by_path.put(id.value, i);
            if (!graph->compiles[i].creates_pch) ++graph->pch_count;
            graph->compiles[i].creates_pch = true;
        }
    }

    HashMap<u64, u32> group_by_key = {};
    group_by_key.init(&graph->scratch);
    for (u32 i = 0; i < n; ++i) {
        const Action& action = actions[i];
        if (action.kind != ActionKind::Compile || action.rsp.count == 0) continue;
        Compile* compile = &graph->compiles[i];
        Str cwd = graph_str(graph, action.working_dir);

        // The source file is the first argument that is not an option or a nested response file.
        u32 source_arg = action.rsp.count;
        for (u32 k = 0; k < action.rsp.count; ++k) {
            Str arg = graph_str(graph, graph->rsp_args[action.rsp.first + k]);
            if (arg.len != 0 && arg.data[0] != '/' && arg.data[0] != '-' && arg.data[0] != '@') {
                source_arg = k;
                break;
            }
        }
        if (source_arg == action.rsp.count) continue;
        {
            Temp inner = temp_begin(&graph->scratch);
            Str source = graph_str(graph, graph->rsp_args[action.rsp.first + source_arg]);
            compile->source = strtab_intern(&graph->strings, path_normalize(&graph->scratch, cwd, source));
            temp_end(inner);
        }

        // The settings key covers everything a compile is told except which file to read and
        // which files to write.
        u64 key = hash_str(graph_str(graph, action.command_path));
        key = hash_str(cwd, key);
        for (u32 k = 0; k < action.rsp.count; ++k) {
            if (k == source_arg) continue;
            Str arg = graph_str(graph, graph->rsp_args[action.rsp.first + k]);
            bool own_output = false;
            for (u32 f = action.outputs.first; f < action.outputs.first + action.outputs.count && !own_output; ++f)
                own_output = names_file(arg, graph_str(graph, graph->files[f]));
            if (own_output) continue;
            key = hash_str(arg, key);

            if (compile->pch_action == 0 && (starts_with(arg, str_lit("/FI")) || starts_with(arg, str_lit("/Fp")))) {
                u32 pch = find_pch(graph, pch_by_path, cwd, Str{arg.data + 3, arg.len - 3});
                if (pch != i + 1) compile->pch_action = pch;
            }
        }
        if (key == ~0ull) key = 0;  // the one value the map cannot hold

        bool added = false;
        u32* slot = group_by_key.find_or_add(key, graph->groups.count, &added);
        u32 index = *slot;
        if (added) {
            Group group = {};
            group.key = key;
            group.pch_action = compile->pch_action;
            if (action.outputs.count != 0) {
                Str parent = path_parent_leaf(graph_str(graph, graph->files[action.outputs.first]));
                group.label = strtab_intern(&graph->strings, parent);
            }
            graph->groups.push(group);
        }
        Group* group = &graph->groups[index];
        if (group->last) graph->compiles[group->last - 1].next_in_group = i + 1;
        else group->first = i + 1;
        group->last = i + 1;
        ++group->count;
        compile->group = index;
        ++graph->compile_count;
    }
    for (u32 i = 0; i < n; ++i) {
        u32 pch = graph->compiles[i].pch_action;
        if (pch) ++graph->compiles[pch - 1].pch_users;
    }
    temp_end(temp);
}

u32 graph_route_to_server(Graph* graph) {
    u32 routed = 0;
    for (u32 i = 0; i < graph->actions.count; ++i) {
        if (graph->actions[i].kind != ActionKind::Compile) continue;
        graph->actions[i].route = Route::Server;
        ++routed;
    }
    return routed;
}

u32 graph_route_to_workers(Graph* graph, Slice<StrId> compilers, u32 min_compiles, StrId* program) {
    // (A half of a split compile, or a share step, is the driver's own: its first argument says so.)
    auto takes = [&](const Action& a, StrId compiler) {
        return a.kind == ActionKind::Compile && a.route == Route::Spawn && a.command_path == compiler &&
               !starts_with(graph_str(graph, a.command_args), str_lit("--ucc-"));
    };
    u32 most = 0;
    for (StrId compiler : compilers) {
        u32 count = 0;
        for (const Action& a : graph->actions) count += takes(a, compiler);
        if (count <= most) continue;
        most = count;
        *program = compiler;
    }
    if (most == 0 || most < min_compiles) return 0;
    for (Action& a : graph->actions) {
        if (takes(a, *program)) a.route = Route::Worker;
    }
    return most;
}

static bool is_clang_cl(Str command) {
    return path_ends_with(command, str_lit("clang-cl.exe")) || path_ends_with(command, str_lit("clang-cl"));
}

Str graph_clang_cl(const Graph* graph) {
    for (u32 i = 0; i < graph->actions.count; ++i) {
        const Action& action = graph->actions[i];
        if (action.kind != ActionKind::Compile) continue;
        Str command = graph_str(graph, action.command_path);
        if (is_clang_cl(command)) return command;
    }
    return {};
}

u32 graph_route_to_frontend(Graph* graph, Str clang_cl, Str shim) {
    if (clang_cl.len == 0) return 0;
    StrId real = strtab_intern(&graph->strings, clang_cl);
    StrId ours = strtab_intern(&graph->strings, shim);
    u32 routed = 0;
    for (u32 i = 0; i < graph->actions.count; ++i) {
        Action* action = &graph->actions[i];
        if (action->kind != ActionKind::Compile || action->command_path != real) continue;
        action->command_path = ours;
        action->route = Route::Spawn;
        ++routed;
    }
    return routed;
}

// `args`, a space and `suffix`, interned.
static StrId with_suffix(Graph* graph, StrId args, Str suffix) {
    Temp temp = temp_begin(&graph->scratch);
    Str a = graph_str(graph, args);
    char* text = push_array<char>(&graph->scratch, a.len + 1 + suffix.len);
    if (a.len != 0) std::memcpy(text, a.data, a.len);
    text[a.len] = ' ';
    std::memcpy(text + a.len + 1, suffix.data, suffix.len);
    StrId id = strtab_intern(&graph->strings, Str{text, a.len + 1 + suffix.len});
    temp_end(temp);
    return id;
}

u32 graph_share_pch_debug_info(Graph* graph) {
    const Str extra = str_lit(ucc::kPchDebugInfoArg);
    u32 changed = 0;
    for (u32 i = 0; i < graph->actions.count; ++i) {
        if (!graph->compiles[i].creates_pch) continue;
        Action* action = &graph->actions[i];
        Str command = graph_str(graph, action->command_path);
        if (!is_clang_cl(command)) continue;
        // Only where clang-cl is asked to make the PCH the way UBT asks (/Yc).
        bool creates = false;
        for (u32 k = action->rsp.first, k_end = k + action->rsp.count; k < k_end; ++k) {
            Str arg = graph_str(graph, graph->rsp_args[k]);
            creates |= arg.len > 3 && (arg.data[0] == '/' || arg.data[0] == '-') && arg.data[1] == 'Y' && arg.data[2] == 'c';
        }
        if (!creates) continue;
        ++changed;
        Str args = graph_str(graph, action->command_args);
        if (args.len >= extra.len && str_eq(Str{args.data + args.len - extra.len, extra.len}, extra)) continue;
        action->command_args = with_suffix(graph, action->command_args, extra);
    }
    return changed;
}

static Str rsp_arg(const Graph* graph, const Action& action, u32 k) { return graph_str(graph, graph->rsp_args[action.rsp.first + k]); }

// Whether `object` compiles what `header` does, with objects as its output, and can run as soon as
// `header` can: the same tool and directory, the header command's arguments, in order, all among the object
// command's, and no other prerequisite. Not counted are the header command's two outputs, and include
// folders only it has (UBT gives it the PCH module's): the object command compiles the file without
// them, so it includes nothing that only they have.
static bool ispc_pair(const Graph* graph, u32 header_index, const Action& object) {
    const Action& header = graph->actions[header_index];
    if (object.command_path != header.command_path || object.working_dir != header.working_dir) return false;
    // Arguments go after the command's, so it has to be the response file and nothing else.
    Str command = graph_str(graph, object.command_args);
    if (command.len == 0 || command.data[0] != '@' || command.data[command.len - 1] != '"') return false;
    for (u32 e = object.prereqs.first, e_end = e + object.prereqs.count; e < e_end; ++e) {
        bool known = graph->edges[e] == header_index;
        for (u32 h = header.prereqs.first, h_end = h + header.prereqs.count; h < h_end; ++h) known |= graph->edges[h] == graph->edges[e];
        if (!known) return false;
    }
    bool writes_object = false;
    for (u32 k = 0; k < object.rsp.count; ++k) {
        Str arg = rsp_arg(graph, object, k);
        if (str_eq(arg, str_lit("-h")) || str_eq(arg, str_lit("-MMM"))) return false;
        writes_object |= str_eq(arg, str_lit("-o"));
    }
    u32 at = 0;  // the object command's arguments before this are matched, or passed over
    for (u32 h = 0; h < header.rsp.count; ++h) {
        Str arg = rsp_arg(graph, header, h);
        if (str_eq(arg, str_lit("-h")) || str_eq(arg, str_lit("-MMM"))) {
            ++h;
            continue;
        }
        u32 k = at;
        while (k < object.rsp.count && !str_eq(rsp_arg(graph, object, k), arg)) ++k;
        if (k < object.rsp.count) at = k + 1;
        else if (!starts_with(arg, str_lit("-I"))) return false;
    }
    return writes_object;
}

IspcOnce graph_ispc_once(Graph* graph, bool merge) {
    IspcOnce done = {};
    for (u32 i = 0; i < graph->actions.count; ++i) {
        Action* header = &graph->actions[i];
        Str command = graph_str(graph, header->command_path);
        if (!path_ends_with(command, str_lit("ispc.exe")) && !path_ends_with(command, str_lit("ispc"))) continue;
        // Only a command that writes a header and no code. One that says how to optimise keeps that.
        Temp temp = temp_begin(&graph->scratch);
        Text outputs = {};  // its arguments that name the header and the dependency list
        text_init(&outputs, &graph->scratch);
        bool writes_header = false;
        bool other = false;
        for (u32 k = 0; k < header->rsp.count; ++k) {
            Str arg = rsp_arg(graph, *header, k);
            if (arg.len < 2 || arg.data[0] != '-') continue;
            other |= arg.data[1] == 'o' || arg.data[1] == 'O' || str_eq(arg, str_lit("-g"));
            bool is_header = str_eq(arg, str_lit("-h"));
            if (!is_header && !str_eq(arg, str_lit("-MMM"))) continue;
            writes_header |= is_header;
            if (++k == header->rsp.count) {
                other = true;
                break;
            }
            put(&outputs, outputs.chars.count == 0 ? "" : " ");
            put(&outputs, arg);
            put(&outputs, " \"");
            put(&outputs, rsp_arg(graph, *header, k));
            put(&outputs, "\"");
        }
        if (writes_header && !other) {
            Action* object = nullptr;
            for (u32 e = header->dependents.first, e_end = e + header->dependents.count; merge && !object && e < e_end; ++e) {
                Action* after = &graph->actions[graph->reverse_edges[e]];
                if (after->route != Route::Stamp && ispc_pair(graph, i, *after)) object = after;
            }
            if (object) {
                header->command_args = with_suffix(graph, object->command_args, text_str(&outputs));
                object->route = Route::Stamp;
                object->flags &= static_cast<u8>(~(kActionRemote | kActionInUba));
                ++done.merged;
            } else {
                header->command_args = with_suffix(graph, header->command_args, str_lit("-O0"));
                ++done.headers;
            }
        }
        temp_end(temp);
    }
    return done;
}

// `prefix` and a space before `args`, interned.
static StrId with_prefix(Graph* graph, const char* prefix, StrId args) {
    Temp temp = temp_begin(&graph->scratch);
    Str a = graph_str(graph, args);
    u64 n = std::strlen(prefix);
    char* text = push_array<char>(&graph->scratch, n + 1 + a.len);
    std::memcpy(text, prefix, n);
    text[n] = ' ';
    if (a.len != 0) std::memcpy(text + n + 1, a.data, a.len);
    StrId id = strtab_intern(&graph->strings, Str{text, n + 1 + a.len});
    temp_end(temp);
    return id;
}

// The action's object: its first output ending in .obj or .o; empty if none.
static Str object_output(const Graph* graph, const Action& a) {
    for (u32 f = a.outputs.first, f_end = f + a.outputs.count; f < f_end; ++f) {
        Str file = graph_str(graph, graph->files[f]);
        if (path_ends_with(file, str_lit(".obj")) || path_ends_with(file, str_lit(".o"))) return file;
    }
    return {};
}

// The one link among the compile's dependents that makes a DLL or an executable, if every other
// dependent makes only a .lib or .exp (an import library); otherwise ~0u. An import library is made from the
// same objects, but which module defines an inline function does not change what it exports.
static u32 the_image_link(const Graph* graph, const Action& compile) {
    u32 found = ~0u;
    for (u32 e = compile.dependents.first, e_end = e + compile.dependents.count; e < e_end; ++e) {
        u32 d = graph->reverse_edges[e];
        const Action& after = graph->actions[d];
        bool library = after.outputs.count != 0;
        for (u32 f = after.outputs.first, f_end = f + after.outputs.count; f < f_end; ++f)
            library &= path_ends_with(graph_str(graph, graph->files[f]), str_lit(".lib")) || path_ends_with(graph_str(graph, graph->files[f]), str_lit(".exp"));
        if (library) continue;
        if (after.kind != ActionKind::Link || found != ~0u) return ~0u;
        found = d;
    }
    return found;
}

u32 graph_split_for_sharing(Graph* graph, Slice<StrId> shims, u32 min_compiles) {
    u32 n = graph->actions.count;
    Temp temp = temp_begin(&graph->scratch);
    // Which compiles each link takes: those that are ours, make an object, create no PCH and
    // have this link as their one image link (the_image_link): on Windows a module's objects
    // also feed the action that makes its import library, which waits on the objects as the
    // link does. (`chosen` holds each link's, one after another; `first` where each starts.)
    u32* first = push_array_zero<u32>(&graph->scratch, u64{n} + 1);
    u32* chosen = push_array<u32>(&graph->scratch, u64{n} + 1);
    u32 chosen_count = 0;
    u32* links = push_array<u32>(&graph->scratch, u64{n} + 1);
    u32 link_count = 0;
    for (u32 l = 0; l < n; ++l) {
        const Action& link = graph->actions[l];
        if (link.kind != ActionKind::Link) continue;
        u32 start = chosen_count;
        for (u32 e = link.prereqs.first, e_end = e + link.prereqs.count; e < e_end; ++e) {
            u32 c = graph->edges[e];
            const Action& compile = graph->actions[c];
            bool ours = false;
            for (StrId shim : shims) ours |= compile.command_path == shim;
            if (!ours || compile.kind != ActionKind::Compile || graph->compiles[c].creates_pch || the_image_link(graph, compile) != l ||
                object_output(graph, compile).len == 0)
                continue;
            chosen[chosen_count++] = c;
        }
        if (chosen_count - start < min_compiles) {
            chosen_count = start;
            continue;
        }
        first[link_count] = start;
        links[link_count++] = l;
    }
    first[link_count] = chosen_count;
    if (link_count == 0) {
        temp_end(temp);
        return 0;
    }
    // Each link's list of objects for the share step.
    StrId* lists = push_array<StrId>(&graph->scratch, link_count);
    for (u32 k = 0; k < link_count; ++k) {
        const Action& link = graph->actions[links[k]];
        Str name = link.outputs.count != 0 ? path_leaf(graph_str(graph, graph->files[link.outputs.first])) : Str{};
        char number[16] = {};
        if (name.len == 0) {
            u32 len = 0;
            for (u32 v = link.id; len == 0 || v != 0; v /= 10) number[len++] = static_cast<char>('0' + v % 10);
            for (u32 i = 0; i < len / 2; ++i) {
                char t = number[i];
                number[i] = number[len - 1 - i];
                number[len - 1 - i] = t;
            }
            name = {number, len};
        }
        Text path = {};
        text_init(&path, &graph->scratch);
        Str object = object_output(graph, graph->actions[chosen[first[k]]]);
        put(&path, Str{object.data, object.len - path_leaf(object).len});
        put(&path, name);
        put(&path, ".ucc-share.rsp");
        Str list_path = text_str(&path);
        Text list = {};
        text_init(&list, &graph->scratch);
        for (u32 i = first[k]; i < first[k + 1]; ++i) {
            put(&list, "\"");
            put(&list, object_output(graph, graph->actions[chosen[i]]));
            put(&list, "\"\n");
        }
        if (!file_write(&graph->scratch, list_path, text_str(&list))) {
            temp_end(temp);
            return 0;
        }
        lists[k] = strtab_intern(&graph->strings, list_path);
    }

    // The new actions: one share step per link, one LLVM half per compile, numbered after UBT's.
    u32 next_id = 0;
    for (u32 i = 0; i < n; ++i) next_id = max_of(next_id, graph->actions[i].id + 1);
    u32* llvm_of = push_array_zero<u32>(&graph->scratch, u64{n} + 1);  // action index + 1
    u32* share_of = push_array<u32>(&graph->scratch, link_count);
    for (u32 k = 0; k < link_count; ++k) {
        const Action& c0 = graph->actions[chosen[first[k]]];
        Action share = {};
        share.id = next_id++;
        share.kind = ActionKind::Other;
        share.route = Route::Spawn;
        share.type = c0.type;
        share.working_dir = c0.working_dir;
        share.command_path = c0.command_path;
        Text args = {};
        text_init(&args, &graph->scratch);
        put(&args, "--ucc-share @\"");
        put(&args, graph_str(graph, lists[k]));
        put(&args, "\"");
        share.command_args = strtab_intern(&graph->strings, text_str(&args));
        share.description = strtab_intern(&graph->strings, str_lit("Share inline functions"));
        share.status = lists[k];
        share.cost_ms = 200;
        share_of[k] = graph->actions.count;
        graph->actions.push(share);
        for (u32 i = first[k]; i < first[k + 1]; ++i) {
            u32 c = chosen[i];
            Action llvm = graph->actions[c];
            llvm.id = next_id++;
            llvm.command_args = with_prefix(graph, "--ucc-stage=llvm", graph->actions[c].command_args);
            llvm.dependency_list = {};
            llvm.flags &= static_cast<u8>(~(kActionRemote | kActionInUba));
            // (Most of a compile's time is LLVM's.)
            llvm.cost_ms = graph->actions[c].cost_ms - graph->actions[c].cost_ms / 5;
            llvm_of[c] = graph->actions.count + 1;
            graph->actions.push(llvm);
            Action* ir = &graph->actions[c];
            ir->command_args = with_prefix(graph, "--ucc-stage=ir", ir->command_args);
            ir->cost_ms = ir->cost_ms / 5;
            ir->flags &= static_cast<u8>(~(kActionRemote | kActionInUba));
            ir->outputs = {};  // the LLVM half makes the object (and is what the history times by it)
        }
    }
    // Every action's prerequisites again, as ids, for graph_link: the links (and import
    // libraries) wait on the LLVM halves instead of the compiles, each LLVM half on its share step, the share step on the
    // compiles.
    u32 total = graph->actions.count;
    u32 old_edges = graph->edges.count;
    Range* prereqs = push_array<Range>(&graph->scratch, total);
    u32* ids = push_array<u32>(&graph->scratch, u64{old_edges} + chosen_count * 2 + 1);
    u32 at = 0;
    for (u32 i = 0; i < n; ++i) {
        const Action& a = graph->actions[i];
        prereqs[i].first = at;
        for (u32 e = a.prereqs.first, e_end = e + a.prereqs.count; e < e_end; ++e) {
            u32 before = graph->edges[e];
            ids[at++] = llvm_of[before] != 0 ? graph->actions[llvm_of[before] - 1].id : graph->actions[before].id;
        }
        prereqs[i].count = at - prereqs[i].first;
    }
    for (u32 k = 0; k < link_count; ++k) {
        u32 s = share_of[k];
        prereqs[s].first = at;
        for (u32 i = first[k]; i < first[k + 1]; ++i) ids[at++] = graph->actions[chosen[i]].id;
        prereqs[s].count = at - prereqs[s].first;
        for (u32 i = first[k]; i < first[k + 1]; ++i) {
            u32 llvm = llvm_of[chosen[i]] - 1;
            prereqs[llvm] = {at, 1};
            ids[at++] = graph->actions[s].id;
        }
    }
    graph->edges.clear();
    u32* edges = graph->edges.push_n(at);
    std::memcpy(edges, ids, u64{at} * sizeof(u32));
    for (u32 i = 0; i < total; ++i) graph->actions[i].prereqs = prereqs[i];
    temp_end(temp);
    for (u32 i = n; i < total; ++i) graph->compiles.push({});
    GraphError error = {};
    bool linked = graph_link(graph, &error);
    UC_CHECK(linked);  // (The same graph, with each link's compiles in a chain of three.)
    return link_count;
}

}  // namespace uc::exec

