#include "exec/pch_images.h"

#include "base/atomic.h"
#include "exec/cmdline.h"
#include "server/cc_compile.h"

#include <cstring>

namespace uc::exec {

namespace {

// One PCH to check: the compiler that checks it, the folder its compiles run in, and its path as
// they name it.
struct PchCheck {
    StrId compiler;
    StrId working_dir;
    Str pch;
};
UC_ASSERT_PLAIN_DATA(PchCheck);

struct Checker {
    Spawner* spawner;
    const Graph* graph;
    const PchCheck* checks;
    u32 count;
    u32 next;  // atomic: the next check to take
    PchImages* images;
};
UC_ASSERT_PLAIN_DATA(Checker);

struct CheckWorker {
    Checker* checker;
    Arena arena;
    ucc::OsThread thread;
};
UC_ASSERT_PLAIN_DATA(CheckWorker);

bool starts_with(Str s, const char* prefix) {
    Str p = str_from_cstr(prefix);
    return s.len >= p.len && std::memcmp(s.data, p.data, p.len) == 0;
}

bool is_absolute(Str path) {
    return (path.len != 0 && (path.data[0] == '/' || path.data[0] == '\\')) || (path.len > 1 && path.data[1] == ':');
}

// The file `path` names when opened from `dir`.
Str file_in(Arena* arena, Str dir, Str path) {
    if (is_absolute(path) || dir.len == 0) return path;
    Text text = {};
    text_init(&text, arena);
    put(&text, dir);
    put_char(&text, '/');
    put(&text, path);
    return text_str(&text);
}

// The argument of a compile's response file that names its first forced include (/FI<path>, or
// /FI and then <path>): its index in Graph::rsp_args, and the number of characters before the
// path. False if it has none.
bool first_forced_include(const Graph& graph, const Action& action, u32* arg, u32* skip) {
    for (u32 k = 0; k < action.rsp.count; ++k) {
        Str a = graph_str(&graph, graph.rsp_args[action.rsp.first + k]);
        if (!starts_with(a, "/FI") && !starts_with(a, "-FI")) continue;
        *arg = action.rsp.first + k + (a.len == 3 ? 1 : 0);
        *skip = a.len == 3 ? 0 : 3;
        return a.len > 3 || k + 1 < action.rsp.count;
    }
    return false;
}

void check_main(void* arg) {
    CheckWorker* w = static_cast<CheckWorker*>(arg);
    Checker* c = w->checker;
    for (;;) {
        u32 i = atomic_add(&c->next, 1u);
        if (i >= c->count) return;
        const PchCheck& check = c->checks[i];
        Temp temp = temp_begin(&w->arena);
        Text args = {};
        text_init(&args, &w->arena);
        put(&args, "--ucc-pch-image");
        put_arg(&args, check.pch);
        SpawnDesc desc = {};
        desc.command_path = graph_str(c->graph, check.compiler);
        desc.arguments = text_str(&args);
        desc.working_dir = graph_str(c->graph, check.working_dir);
        SpawnResult r = spawn_and_wait(c->spawner, &w->arena, desc);
        i32 code = r.started ? r.exit_code : -1;
        u32* count = &c->images->errors;
        if (code == ucc::kCcImageNone) count = nullptr;
        else if (code == ucc::kCcImageCurrent) count = &c->images->current;
        else if (code == ucc::kCcImageRemade) count = &c->images->remade;
        else if (code == ucc::kCcImageStale) count = &c->images->kept;
        else if (code == ucc::kCcImageFailed) count = &c->images->failed;
        if (count) atomic_add(count, 1u);
        temp_end(temp);
    }
}

}  // namespace

PchImages pch_images_refresh(Arena* arena, Spawner* spawner, const Graph& graph, Slice<StrId> compilers, u32 jobs) {
    PchImages images = {};
    u64 started = ucc::os_now_ns();
    Array<PchCheck> checks = {};
    checks.init(arena, 16);
    // (Compiles with the same settings name the same forced include with the same string.)
    Array<StrId> seen = {};
    seen.init(arena, 128);
    for (u32 i = 0; i < graph.actions.count; ++i) {
        const Action& action = graph.actions[i];
        if (action.kind != ActionKind::Compile || graph.compiles[i].creates_pch || graph.compiles[i].pch_action != 0) continue;
        bool ours = false;
        for (StrId c : compilers) ours |= c == action.command_path;
        u32 arg = 0;
        u32 skip = 0;
        if (!ours || !first_forced_include(graph, action, &arg, &skip)) continue;
        bool known = false;
        for (u32 s = 0; s + 1 < seen.count && !known; s += 2) known = seen[s] == action.working_dir && seen[s + 1] == graph.rsp_args[arg];
        if (known) continue;
        seen.push(action.working_dir);
        seen.push(graph.rsp_args[arg]);
        Str header = graph_str(&graph, graph.rsp_args[arg]);
        Text pch = {};
        text_init(&pch, arena);
        put(&pch, Str{header.data + skip, header.len - skip});
        put(&pch, ".pch");
        u64 size = 0;
        Temp probe = temp_begin(arena);
        bool exists = file_size(arena, file_in(arena, graph_str(&graph, action.working_dir), text_str(&pch)), &size);
        temp_end(probe);
        if (exists) checks.push({action.command_path, action.working_dir, text_str(&pch)});
    }
    if (checks.count == 0) return images;

    Checker checker = {spawner, &graph, checks.data, checks.count, 0, &images};
    u32 count = jobs < checks.count ? jobs : checks.count;
    if (count == 0) count = 1;
    CheckWorker* workers = push_array_zero<CheckWorker>(arena, count);
    u32 running = 0;
    for (u32 i = 0; i < count; ++i) {
        workers[i].checker = &checker;
        if (!arena_init(&workers[i].arena, {.reserve_size = gigabytes(1), .name = "pch image check"})) break;
        if (!ucc::os_thread_start(&workers[i].thread, check_main, &workers[i])) {
            arena_destroy(&workers[i].arena);
            break;
        }
        ++running;
    }
    for (u32 i = 0; i < running; ++i) ucc::os_thread_join(&workers[i].thread);
    for (u32 i = 0; i < running; ++i) arena_destroy(&workers[i].arena);
    // (With no thread at all, nothing was checked.)
    if (running == 0) images.errors = checks.count;
    images.wall_ns = ucc::os_now_ns() - started;
    return images;
}

void put_pch_images_summary(Text* text, const PchImages& images) {
    if (images.remade + images.failed + images.kept + images.errors == 0) return;
    put(text, "ucc-build: precompiled header images: ");
    bool first = true;
    auto part = [&](u32 n, const char* what) {
        if (n == 0) return;
        if (!first) put(text, "; ");
        first = false;
        put_u64(text, n);
        put(text, what);
    };
    part(images.remade, " made by another build of ucc and made again");
    part(images.failed, " made by another build of ucc could not be made again, so their compiles read the header");
    part(images.kept, " made by another build of ucc were left (under UBA), so their compiles read the header");
    part(images.errors, " could not be checked");
    put(text, " (");
    put_seconds(text, images.wall_ns);
    put(text, " s)\n");
}

}  // namespace uc::exec
