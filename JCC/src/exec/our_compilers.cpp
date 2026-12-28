#include "exec/our_compilers.h"

#include "exec/cmdline.h"
#include "server/config.h"
#include "server/os.h"

#include <cstring>

namespace uc::exec {

static bool file_exists(Arena* arena, Str path) {
    return jcc::os_file_exists(jcc::os_from_utf8(arena, {reinterpret_cast<const u8*>(path.data), path.len}));
}

Str config_beside(Arena* arena, Str compiler) {
    // ucc.cfg: the name before the rename (docs/packaging.md#the-old-names).
    const char* const names[] = {"jcc.cfg", "ucc.cfg"};
    for (const char* name : names) {
        Text cfg = {};
        text_init(&cfg, arena);
        put(&cfg, Str{compiler.data, compiler.len - path_leaf(compiler).len});
        put(&cfg, name);
        if (file_exists(arena, text_str(&cfg))) return text_str(&cfg);
    }
    return {};
}

Slice<StrId> our_compilers(Arena* arena, Graph* graph, Str frontend_shim) {
    Array<StrId> found = {};
    found.init(arena, 4);
    Array<StrId> others = {};
    others.init(arena, 4);
    if (frontend_shim.len != 0) found.push(strtab_intern(&graph->strings, frontend_shim));
    for (u32 i = 0; i < graph->actions.count; ++i) {
        const Action& a = graph->actions[i];
        if (a.kind != ActionKind::Compile) continue;
        bool known = false;
        for (StrId id : found) known |= id == a.command_path;
        for (StrId id : others) known |= id == a.command_path;
        if (known) continue;
        others.push(a.command_path);
        Str command = graph_str(graph, a.command_path);
        if (command.len != path_leaf(command).len && config_beside(arena, command).len != 0)
            found.push(a.command_path);
    }
    return {found.data, found.count};
}

// Whether our own backend makes objects in this build: JCC_BACKEND says so, else `backend` in the first compiler's jcc.cfg
// (as the compiler itself reads them, cc_compile.h).
static bool uses_our_backend(Arena* arena, const Graph* graph, Slice<StrId> compilers) {
    const char* backend = jcc::os_to_utf8(arena, jcc::os_getenv(arena, "JCC_BACKEND"));
    if (*backend == 0 && compilers.count != 0) {
        const Str path = config_beside(arena, graph_str(graph, compilers.data[0]));
        jcc::Bytes text = {};
        if (!jcc::os_read_file(arena, jcc::os_from_utf8(arena, {reinterpret_cast<const u8*>(path.data), path.len}), &text)) return false;
        backend = jcc::os_to_utf8(arena, jcc::os_from_utf8(arena, jcc::parse_config(text).backend));
    }
    return std::strcmp(backend, "auto") == 0 || std::strcmp(backend, "ours") == 0 || std::strcmp(backend, "ours-only") == 0;
}

CompileWorkers* compile_workers_begin(Arena* arena, Graph* graph, Str frontend_shim) {
    const Slice<StrId> compilers = our_compilers(arena, graph, frontend_shim);
    StrId program = {};
    if (!uses_our_backend(arena, graph, compilers) || graph_route_to_workers(graph, compilers, kWorkerMinCompiles, &program) == 0) return nullptr;
    CompileWorkers* workers = push_struct_zero<CompileWorkers>(arena);
    lock_init(&workers->lock);
    workers->program = graph_str(graph, program);
    return workers;
}

void put_workers_summary(Text* text, const CompileWorkers& workers) {
    put_u64(text, workers.ran);
    put(text, " compiles in ");
    put_u64(text, workers.starts);
    put(text, " processes that stayed for the next");
    if (workers.given_back != 0) {
        put(text, "; ");
        put_u64(text, workers.given_back);
        put(text, " ran on their own after all");
    }
    put_char(text, '\n');
}

}  // namespace uc::exec
