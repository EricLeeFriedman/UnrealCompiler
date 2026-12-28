// jcc-shim: the driver UBT runs in place of the compiler (installed as clang-cl.exe).
//
// It runs the real compiler with the command line it was given and exits with its exit code. The
// compiler inherits the working directory, environment and output handles.
//
// The command line is passed on as UBT wrote it, with two exceptions: when jcc.cfg sets
// pch_debug_info, a compile that creates a precompiled header gets kPchDebugInfoArg (args.h)
// added; and when a forced include has a .pch our frontend wrote beside it, which clang cannot
// read, the forced includes are passed to clang itself (cc_for_clang_cl).
//
// With `frontend = 1` in jcc.cfg, a compile of a .cpp file to an object (or to a precompiled
// header and its object) is compiled by our frontend and LLVM instead (cc_compile.h), in a
// second process of this program started as `clang-cl.exe --jcc-frontend <the same arguments>`.
// When that does not end in an object, the compile goes on as above, so clang-cl compiles it.
// `clang-cl.exe --jcc-pch-image <pch>` makes the image of a .pch of ours again when another build
// of jcc made it (cc_refresh_pch_image), as jcc-build asks before a build.
//
// Settings come from jcc.cfg next to this executable (see config.h). Environment switches:
//   JCC_VERBOSE=1         print one line per compile on stderr
//   JCC_FRONTEND=0        no frontend route, whatever jcc.cfg says
//   JCC_BACKEND=ours      the frontend route makes the object with our own backend instead of LLVM,
//                         and with LLVM where ours does not compile the module (cc_compile.h);
//                         ours-only: that is an error instead. auto: ours, optimized, but LLVM for a
//                         Shipping or Test build of Unreal. 0 or llvm: LLVM. Unset: as `backend`
//                         in jcc.cfg says, and LLVM if that is not there either
//   JCC_BACKEND_OPT=1     our own backend optimizes what is not compiled with /Od; or the optimizer's
//                         flags, to find a pass that breaks something (docs/backend/optimizer.md)
//   JCC_PROFILE=1         the frontend route appends each compile's phase times to
//                         <object>.jcc.prof (docs/profiling.md; jcc-build --profile sets it)
//   JCC_KEEP_IR=1         the frontend route leaves its module beside the object (<object>.jcc.ll)
//   JCC_REAL_COMPILER=X   the compiler to pass through to, in place of jcc.cfg's real_compiler
//                         (jcc-build sets it to the clang-cl UBT chose, see docs/packaging.md)
//   JCC_CLANG=X           in place of jcc.cfg's clang, the LLVM step
//   JCC_CACHE_DIR=X       in place of jcc.cfg's cache_dir
//   JCC_FRONTEND_LOG=X    in place of jcc.cfg's frontend_log
//   JCC_UBA=1 or 0        behave as under Unreal Build Accelerator, or not, whatever the process
//                         looks like (tests; see "Under UBA" below)
//
// Under UBA. Unreal Build Accelerator runs UBT's actions, on this machine or on remote agents
// (Horde), with its detours in every process: it sees each file a compile reads and writes, sends
// the reads from the machine that started the build and the writes back to it
// (docs/distributed-builds.md). There the shim:
//   - keeps the files it hands to its children (the module our frontend gives LLVM, the
//     predefines' and clang-cl's response files) out of the temporary folder: UBA keeps each
//     process's temporary files to itself, so a child would not find them there;
//   - writes its frontend log line to a file of the compile's own, in a frontend-uba folder beside
//     frontend_log, named after the object, as appending to one shared file from remote agents
//     would send the whole log to and from every agent, and concurrent compiles would lose lines.
#include "base/arena.h"
#include "base/hash.h"
#include "base/array.h"
#include "base/heap_guard.h"
#include "server/args.h"
#include "server/cc_compile.h"
#include "server/cc_share.h"
#include "server/config.h"
#include "server/errf.h"
#include "server/merge_messages.h"
#include "server/os.h"
#include "server/worker.h"

#include <cstring>

namespace uc::jcc {

static const i32 kShimFailure = 125;  // our own failures, distinct from compiler exit codes

static bool env_flag(Arena* arena, const char* name) {
    OsStr value = os_getenv(arena, name);
    return !value.empty() && !(value.len == 1 && value.ptr[0] == '0');
}

static bool env_off(Arena* arena, const char* name) {
    OsStr value = os_getenv(arena, name);
    return value.len == 1 && value.ptr[0] == '0';
}

// JCC_BACKEND, else `backend` in jcc.cfg. False for a value that means nothing: a misspelt one must not quietly be LLVM.
static bool backend_setting(Arena* arena, const Config& config, u32* out) {
    OsStr value = os_getenv(arena, "JCC_BACKEND");
    *out = kCcBackendLlvm;
    if (value.empty()) value = os_from_utf8(arena, config.backend);
    if (value.empty()) return true;
    const char* text = os_to_utf8(arena, value);
    if (strcmp(text, "ours") == 0) *out = kCcBackendOurs;
    else if (strcmp(text, "ours-only") == 0) *out = kCcBackendOursOnly;
    else if (strcmp(text, "auto") == 0) *out = kCcBackendAuto;
    else return strcmp(text, "llvm") == 0 || strcmp(text, "0") == 0;
    return true;
}

// JCC_BACKEND_OPT: 1, or the flags `jcc-backend compile` takes for its optimizer, a space between. False for anything else.
// Unset, only kCcBackendAuto optimizes.
static bool optimizer_setting(Arena* arena, u32 backend, be::OptSettings* out) {
    OsStr value = os_getenv(arena, "JCC_BACKEND_OPT");
    if (value.empty() && backend == kCcBackendAuto) out->optimize = 1;
    if (value.empty() || env_off(arena, "JCC_BACKEND_OPT")) return true;
    out->optimize = 1;
    if (value.len == 1 && value.ptr[0] == '1') return true;
    for (Str flag : cc_split(arena, str_from_cstr(os_to_utf8(arena, value)))) {
        char* text = push_array_zero<char>(arena, flag.len + 1);
        memcpy(text, flag.data, flag.len);
        if (!be::backend_opt_argument(out, text)) return false;
    }
    return true;
}

static const char kFrontendFlag[] = "--jcc-frontend";
static const char kStageIrFlag[] = "--jcc-stage=ir";
static const char kStageLlvmFlag[] = "--jcc-stage=llvm";
static const char kShareFlag[] = "--jcc-share";
static const char kPchImageFlag[] = "--jcc-pch-image";

struct Shim {
    Arena* arena;
    Config config;
    OsStr compiler;
    OsStr frontend_log;  // empty: no log
    OsStr clang_rsp;     // the response file args_for_clang_cl wrote, deleted at exit; empty if none
    Str found_source;    // when our frontend found errors, which clang-cl has to confirm: the source, the object, and
    Str found_object;    //   how long it took. Empty when it did not
    u64 found_ns;
    bool verbose;
    bool profile;  // JCC_PROFILE: phase records beside the objects (docs/profiling.md)
    bool uba;  // under Unreal Build Accelerator (see above)
    u32 backend;  // JCC_BACKEND, or jcc.cfg: kCcBackend*
    be::OptSettings optimizer;  // JCC_BACKEND_OPT
    u32 stage;  // 0, or the half of a split compile this is (kCcStageIr, kCcStageLlvm)
    Bytes args;  // the compile's command line (os_args), without the stage flag
    u64 started_ns;
};

// A path from jcc.cfg: %NAME% replaced by the environment variable, and a relative path taken from
// the shim's own folder, so that a toolchain folder can be moved as a whole (docs/packaging.md).
static OsStr resolve_config_path(Arena* arena, Bytes value) {
    char* out = push_array<char>(arena, 32768);
    u64 n = 0;
    const char* text = reinterpret_cast<const char*>(value.data);
    for (u64 i = 0; i < value.size && n < 32000; ++i) {
        if (text[i] == '%') {
            u64 end = i + 1;
            while (end < value.size && text[end] != '%') ++end;
            if (end < value.size && end > i + 1) {
                char name[256] = {};
                u64 len = end - i - 1 < sizeof(name) - 1 ? end - i - 1 : sizeof(name) - 1;
                memcpy(name, text + i + 1, len);
                const char* expanded = os_to_utf8(arena, os_getenv(arena, name));
                for (u64 k = 0; expanded[k] && n < 32000; ++k) out[n++] = expanded[k];
                i = end;
                continue;
            }
        }
        out[n++] = text[i];
    }
    out[n] = 0;
    bool absolute = n > 0 && (out[0] == '/' || out[0] == '\\' || (n > 1 && out[1] == ':'));
    if (absolute || n == 0) return os_from_utf8(arena, {reinterpret_cast<const u8*>(out), n});
    const char* dir = os_to_utf8(arena, os_exe_dir(arena));
    u64 dir_len = strlen(dir);
    char* joined = push_array<char>(arena, dir_len + 1 + n + 1);
    memcpy(joined, dir, dir_len);
#ifdef _WIN32
    joined[dir_len] = '\\';
#else
    joined[dir_len] = '/';
#endif
    memcpy(joined + dir_len + 1, out, n + 1);
    return os_from_utf8(arena, {reinterpret_cast<const u8*>(joined), dir_len + 1 + n});
}

// Creates `path` and every folder above it that is missing. With `parent_only`, stops at the
// folder that holds it (for a file). Paths from jcc.cfg may name folders that do not exist yet,
// such as one under %LOCALAPPDATA%.
static void make_dirs(Arena* arena, OsStr path, bool parent_only) {
    u32 end = path.len;
    if (parent_only) {
        while (end > 0 && path.ptr[end - 1] != '\\' && path.ptr[end - 1] != '/') --end;
        if (end > 0) --end;
    }
    os_char* copy = push_array<os_char>(arena, static_cast<u64>(end) + 1);
    for (u32 i = 0; i < end; ++i) copy[i] = path.ptr[i];
    copy[end] = 0;
    for (u32 i = 1; i <= end; ++i) {
        if (i < end && copy[i] != '\\' && copy[i] != '/') continue;
        if (i < end && i > 0 && copy[i - 1] == ':') continue;  // "C:\"
        os_char saved = copy[i];
        copy[i] = 0;
        os_make_dir({copy, i});
        copy[i] = saved;
    }
}

// ---------------------------------------------------------------- the frontend route

// The cache folder (CcSettings::cache_dir), made if it is missing.
static OsStr cache_dir(Shim* shim) {
    Arena* arena = shim->arena;
    OsStr dir = os_getenv(arena, "JCC_CACHE_DIR");
    if (dir.empty()) dir = shim->config.cache_dir.size ? resolve_config_path(arena, shim->config.cache_dir) : os_path_join(arena, os_exe_dir(arena), "jcc-cache");
    make_dirs(arena, dir, false);
    return dir;
}

static CcSettings frontend_settings(Shim* shim) {
    Arena* arena = shim->arena;
    CcSettings s = {};
    s.real_compiler = shim->compiler;
    OsStr clang = os_getenv(arena, "JCC_CLANG");
    if (!clang.empty()) {
        s.clang = clang;
    } else if (shim->config.clang.size) {
        s.clang = resolve_config_path(arena, shim->config.clang);
    } else {
        // clang beside clang-cl: the folder of real_compiler, without its last separator.
        u32 sep = shim->compiler.len;
        while (sep > 0 && shim->compiler.ptr[sep - 1] != '\\' && shim->compiler.ptr[sep - 1] != '/') --sep;
        u32 dir = sep ? sep - 1 : 0;
        os_char* path = push_array<os_char>(arena, static_cast<u64>(dir) + 1);
        for (u32 i = 0; i < dir; ++i) path[i] = shim->compiler.ptr[i];
        path[dir] = 0;
#ifdef _WIN32
        s.clang = sep ? os_path_join(arena, {path, dir}, "clang.exe") : os_from_cstr(arena, "clang.exe");
#else
        s.clang = sep ? os_path_join(arena, {path, dir}, "clang") : os_from_cstr(arena, "clang");
#endif
    }
    if (shim->config.resource_dir.size) s.resource_dir = resolve_config_path(arena, shim->config.resource_dir);
    s.cache_dir = cache_dir(shim);
    s.debug_info = shim->config.frontend_debug_info != 0;
    s.pch_types = shim->config.pch_debug_info != 0;
    s.keep_ir = env_flag(arena, "JCC_KEEP_IR");
    s.no_pch_image = shim->config.no_pch_image != 0 || env_flag(arena, "JCC_NO_PCH_IMAGE");
    s.verbose = shim->verbose;
    s.profile = shim->profile;
    s.stage = shim->stage;
    s.backend = shim->backend;
    s.optimizer = shim->optimizer;
    return s;
}

// One line in the frontend log: who compiled it ("ours", "clang-cl", or "error" when nobody did:
// JCC_BACKEND=ours-only), how long our try took, the source, and why clang-cl compiled it when it
// did, with an error of ours that it does not have (confirm_errors). With JCC_BACKEND set, `why` says who made the object of a compile of ours (log_backend). The writes of concurrent compiles do not interleave.
static void frontend_log(Shim* shim, const char* who, u64 ns, Str source, Str object, const char* why) {
    if (shim->frontend_log.empty()) return;
    char line[4096];
    u64 n = 0;
    auto put = [&](const char* text, u64 len) {
        for (u64 i = 0; i < len && n < sizeof(line) - 1; ++i) line[n++] = text[i];
    };
    put(who, strlen(who));
    put("\t", 1);
    char ms[24];
    u32 digits = 0;
    u64 value = ns / 1000000;
    do {
        ms[digits++] = static_cast<char>('0' + value % 10);
        value /= 10;
    } while (value);
    while (digits) put(&ms[--digits], 1);
    put("\t", 1);
    put(source.len ? source.data : "-", source.len ? source.len : 1);
    put("\t", 1);
    put(why, strlen(why));
    put("\n", 1);
    Bytes text = {reinterpret_cast<const u8*>(line), n};
    if (!shim->uba) {
        os_append_file(shim->frontend_log, text);
        return;
    }
    // <folder of frontend_log>\frontend-uba\<hash of the object's path>.log: a compile run again
    // replaces its line.
    Arena* arena = shim->arena;
    OsStr log = shim->frontend_log;
    u32 dir = log.len;
    while (dir > 0 && log.ptr[dir - 1] != '\\' && log.ptr[dir - 1] != '/') --dir;
    os_char* folder = push_array<os_char>(arena, dir + 1);
    for (u32 i = 0; i + 1 < dir; ++i) folder[i] = log.ptr[i];
    OsStr uba_dir = dir ? os_path_join(arena, {folder, dir - 1}, "frontend-uba") : os_from_cstr(arena, "frontend-uba");
    os_make_dir(uba_dir);
    char leaf[24] = {};
    u64 key = hash_str(object.len ? object : source);
    for (int shift = 60, k = 0; shift >= 0; shift -= 4, ++k) leaf[k] = "0123456789abcdef"[(key >> shift) & 15];
    memcpy(leaf + 16, ".log", 5);
    os_write_file(os_path_join(arena, uba_dir, leaf), text);
}

static Str concat_cstr(Arena* arena, Str a, const char* b);

// With JCC_PROFILE: the route's line in the compile's phase record, <object>.jcc.prof
// (docs/profiling.md): who compiled it, why clang-cl did, and how long our try took.
static void profile_route(Shim* shim, Str object, bool ours, const char* why, u64 ns, i32 exit_code) {
    if (!shim->profile || object.len == 0) return;
    char line[1024];  // plain-data-ok: filled below
    u64 n = 0;
    // (A reason is plain text: what would need escaping in JSON is left out of it.)
    auto put_text = [&](const char* text, bool reason) {
        for (; *text && n < sizeof(line) - 2; ++text) {
            if (reason && (*text == '"' || *text == '\\' || static_cast<u8>(*text) < 0x20)) continue;
            line[n++] = *text;
        }
    };
    auto put = [&](const char* text) { put_text(text, false); };
    auto put_number = [&](u64 value) {
        char digits[24];  // plain-data-ok: filled below
        u32 count = 0;
        do {
            digits[count++] = static_cast<char>('0' + value % 10);
            value /= 10;
        } while (value);
        while (count && n < sizeof(line) - 2) line[n++] = digits[--count];
    };
    put("{\"v\":1,\"stage\":\"route\",\"route\":\"");
    put(ours ? "ours" : "clang-cl");
    put("\",\"why\":\"");
    put_text(why ? why : "", true);
    put("\",\"exit\":");
    if (exit_code < 0) put("-");
    put_number(exit_code < 0 ? 0 - static_cast<u64>(static_cast<i64>(exit_code)) : static_cast<u64>(exit_code));
    put(",\"frontend_us\":");
    put_number(ns / 1000);
    put("}");
    line[n++] = '\n';
    Str path = concat_cstr(shim->arena, object, kCcProfileSuffix);
    os_append_file(os_from_utf8(shim->arena, {reinterpret_cast<const u8*>(path.data), path.len}), {reinterpret_cast<const u8*>(line), n});
}

// The stage flag at argv[at], if there is one: kCcStageIr, kCcStageLlvm or 0.
static u32 stage_flag(int argc, char** argv, int at) {
    if (argc <= at) return 0;
    if (strcmp(argv[at], kStageIrFlag) == 0) return kCcStageIr;
    if (strcmp(argv[at], kStageLlvmFlag) == 0) return kCcStageLlvm;
    return 0;
}

// The log line of a compile of ours with JCC_BACKEND set, written by the frontend's process, which
// knows who made the object: "backend: ours", or "backend: LLVM: <reason>" and, after a tab, the
// function it is about. Nothing in a split compile's first half, which makes none. The tools that read it are build.py and tests/conformance/conformance.py.
static void log_backend(Shim* shim, Slice<Str> args, const CcBackendReport& report, i32 code, u64 ns) {
    Slice<Str> expanded = {};
    Str unreadable = {};
    if (!cc_expand(shim->arena, args, &expanded, &unreadable)) return;
    CcCompile cc = cc_read(shim->arena, expanded);
    Str why = report.asked ? str_lit("backend: ours") : str_lit("");
    if (report.asked && !report.ours) {
        why = concat_cstr(shim->arena, code == 0 ? str_lit("backend: LLVM: ") : str_lit("backend: "), report.why);
        why = concat_cstr(shim->arena, concat_cstr(shim->arena, why, "\t"), report.function);
    }
    frontend_log(shim, code == 0 ? "ours" : "error", ns, cc.source, cc.object, why.data);
}

// The process started with kFrontendFlag (and the stage flag of a split compile, if any):
// compiles in this process and exits with 0 or a reason.
static int frontend_child(Shim* shim, int argc, char** argv) {
    Slice<Str> args = cc_args_from_native(shim->arena, os_args(shim->arena, argc, argv));
    shim->stage = stage_flag(argc, argv, 2);
    u64 skip = shim->stage != 0 ? 2 : 1;
    if (args.count < skip) return kCcNotOurs;
#ifndef _WIN32
    // The preprocessor lists directories with opendir there, and the C library allocates the DIR.
    heap_allow_begin("opendir in the frontend's directory listing (POSIX)");
#endif
    args = {args.data + skip, args.count - skip};
    CcBackendReport* report = push_struct_zero<CcBackendReport>(shim->arena);
    i32 code = cc_compile(shim->arena, frontend_settings(shim), args, report);
    if (shim->backend != kCcBackendLlvm && (code == 0 || code == kCcBackendRefused)) log_backend(shim, args, *report, code, os_now_ns() - shim->started_ns);
#ifndef _WIN32
    heap_allow_end();
#endif
    return code;
}

// One compile in a worker, with the log and profile lines the two processes of a compile write.
static i32 worker_compile(Shim* shim, const CcSettings& settings, Slice<Str> args) {
    u64 started = os_now_ns();
    CcBackendReport* report = push_struct_zero<CcBackendReport>(shim->arena);
    i32 code = cc_compile(shim->arena, settings, args, report);
    if (code != 0) return code;  // (the command, run as UBT wrote it, logs)
    u64 took = os_now_ns() - started;
    Slice<Str> expanded = {};
    Str unreadable = {};
    if (!cc_expand(shim->arena, args, &expanded, &unreadable)) return code;
    CcCompile cc = cc_read(shim->arena, expanded);
    if (shim->backend == kCcBackendLlvm) frontend_log(shim, "ours", took, cc.source, cc.object, "");
    else log_backend(shim, args, *report, code, took);
    profile_route(shim, cc.object, true, "", took, 0);
    return code;
}

static void worker_reply(i32 code, u64 cpu_ns) {
    WorkerReply reply = {};
    reply.magic = kWorkerReplyMagic;
    reply.code = code;
    reply.cpu_ns = cpu_ns;
    os_write_stdout({reinterpret_cast<const u8*>(&reply), sizeof(reply)});
}

// `jcc.exe --jcc-worker` (server/worker.h).
static int worker_main(Shim* shim) {
    Arena* arena = shim->arena;
    if (!shim->config.frontend || env_off(arena, "JCC_FRONTEND") || shim->uba) return kShimFailure;
    CcSettings settings = frontend_settings(shim);
    settings.worker = true;
#ifndef _WIN32
    heap_allow_begin("opendir in the frontend's directory listing (POSIX)");
#endif
    worker_reply(static_cast<i32>(shim->config.frontend_timeout_s ? shim->config.frontend_timeout_s : kDefaultFrontendTimeoutS), 0);
    for (;;) {
        WorkerRequest request = {};
        if (!os_read_stdin(&request, sizeof(request))) return 0;
        if (request.magic != kWorkerRequestMagic) return kShimFailure;
        Temp temp = temp_begin(arena);
        u8* text = push_array<u8>(arena, u64{request.cwd_size} + request.args_size + 1);
        if (!os_read_stdin(text, u64{request.cwd_size} + request.args_size)) return kShimFailure;
        u64 cpu = os_cpu_ns();
        const char* at = reinterpret_cast<const char*>(text) + request.cwd_size;
        const char* end = at + request.args_size;
        Array<Str> args = {};
        args.init(arena);
        while (at < end) {
            u64 n = strlen(at);
            args.push({at, n});
            at += n + 1;
        }
        i32 code = os_set_cwd(os_from_utf8(arena, {text, request.cwd_size})) ? worker_compile(shim, settings, {args.data, args.count}) : kCcSetupFailed;
        worker_reply(code, os_cpu_ns() - cpu);
        static_assert(kCcNotOurs == kWorkerNotOurs);
        if (code != 0 && code != kCcNotOurs) return 0;
        temp_end(temp);
    }
}

// `a` and then `b`, NUL-terminated.
static Str concat_cstr(Arena* arena, Str a, const char* b) {
    u64 n = strlen(b);
    char* out = push_array<char>(arena, a.len + n + 1);
    if (a.len != 0) memcpy(out, a.data, a.len);
    memcpy(out + a.len, b, n + 1);
    return {out, a.len + n};
}

// Deletes what the first half of a split compile leaves beside `object` for the second.
static void forget_module(Arena* arena, Str object) {
    if (object.len == 0) return;
    static const char* const kSuffixes[] = {".jcc.ll", ".jcc.share", ".jcc.shared"};
    for (const char* suffix : kSuffixes) {
        Str path = concat_cstr(arena, object, suffix);
        os_delete_file(os_from_utf8(arena, {reinterpret_cast<const u8*>(path.data), path.len}));
    }
}

// The object the compile writes (/Fo), or empty.
static Str object_of(Shim* shim) {
    Slice<Str> expanded = {};
    Str unreadable = {};
    if (!cc_expand(shim->arena, cc_args_from_native(shim->arena, shim->args), &expanded, &unreadable)) return {};
    return cc_read(shim->arena, expanded).object;
}

// The share step (cc_share.h), started as `clang-cl.exe --jcc-share <object>...` or with a
// response file: one line per object.
static int share_main(Shim* shim, int argc, char** argv) {
    Arena* arena = shim->arena;
    Slice<Str> args = cc_args_from_native(arena, os_args(arena, argc, argv));
    Slice<Str> objects = {};
    Str unreadable = {};
    if (!cc_expand(arena, {args.data + 1, args.count - 1}, &objects, &unreadable)) {
        errf("jcc: the share step cannot read %.*s\n", static_cast<int>(unreadable.len), unreadable.data);
        return kShimFailure;
    }
    CcShareStats stats = {};
    u64 started = os_now_ns();
    bool ok = cc_share(objects, &stats);
    if (shim->verbose || !ok)
        errf("jcc: share step over %u modules (%u left out): %llu functions shared, %llu copies owned, %llu made available_externally, %.1f ms%s\n",
             stats.modules, stats.left_out, static_cast<unsigned long long>(stats.functions), static_cast<unsigned long long>(stats.owned),
             static_cast<unsigned long long>(stats.available), (os_now_ns() - started) / 1e6, ok ? "" : "; a decision file could not be written");
    // (A module without its decisions is compiled unshared, which is always right.)
    return 0;
}

// `clang-cl.exe --jcc-pch-image <pch>`: makes the image of a .pch of ours again if another build
// of jcc made it (cc_refresh_pch_image), and exits with what became of it (CcImageState).
static int pch_image_main(Shim* shim, int argc, char** argv) {
    Slice<Str> args = cc_args_from_native(shim->arena, os_args(shim->arena, argc, argv));
    if (args.count != 2) {
        errf("jcc: %s takes one .pch\n", kPchImageFlag);
        return kShimFailure;
    }
#ifndef _WIN32
    heap_allow_begin("opendir in the frontend's directory listing (POSIX)");
#endif
    CcImageState state = cc_refresh_pch_image(shim->arena, frontend_settings(shim), args[1]);
#ifndef _WIN32
    heap_allow_end();
#endif
    return state;
}

// Exits when our frontend made the object; returns when clang-cl has to compile it.
static void try_frontend(Shim* shim) {
    Arena* arena = shim->arena;
    Bytes native = shim->args;
    Slice<Str> expanded = {};
    Str unreadable = {};
    Str source = {};
    Str object = {};
    const char* why = nullptr;
    if (!cc_expand(arena, cc_args_from_native(arena, native), &expanded, &unreadable)) {
        why = "a response file cannot be read";
    } else {
        CcCompile cc = cc_read(arena, expanded);
        source = cc.source;
        object = cc.object;
        why = cc.not_ours;
    }
    if (why) {
        frontend_log(shim, "clang-cl", 0, source, object, why);
        profile_route(shim, object, false, why, 0, 0);
        return;
    }
    u64 started = os_now_ns();
    RunOptions run = {};
    run.timeout_ms = (shim->config.frontend_timeout_s ? shim->config.frontend_timeout_s : kDefaultFrontendTimeoutS) * 1000;
    run.timeout_cpu = true;  // (A machine running more than it has cores for is no reason to give up.)
    Bytes child = native;
    if (shim->stage != 0) child = os_args_prepend(arena, child, shim->stage == kCcStageIr ? kStageIrFlag : kStageLlvmFlag);
    RunResult r = os_run(arena, os_exe_path(arena), os_args_prepend(arena, child, kFrontendFlag), run);
    u64 took = os_now_ns() - started;
    if (r.spawned && !r.timed_out && r.exit_code == 0) {
        // (With JCC_BACKEND set, the frontend's process wrote the line: log_backend.)
        if (shim->backend == kCcBackendLlvm) frontend_log(shim, "ours", took, source, object, "");
        profile_route(shim, object, true, "", took, 0);
        if (shim->verbose) errf("jcc: %s compiled by our frontend in %.1f ms\n", source.data, took / 1e6);
        os_exit(0);
    }
    // (clang-cl makes the object now, in the first half of a split compile too: the second must
    // not find a module of an earlier build to compile over it.)
    if (shim->stage == kCcStageIr) forget_module(arena, object);
    // An error of the file's, as any other: another compiler is not asked.
    if (r.spawned && !r.timed_out && r.exit_code == kNoMemoryExitCode) {
        why = cc_exit_reason(r.exit_code);
        frontend_log(shim, "error", took, source, object, why);
        profile_route(shim, object, false, why, took, r.exit_code);
        errf("%s: error: %s (the line above says of what kind, and how much it had)\n", source.data, why);
        os_exit(1);
    }
    if (shim->backend == kCcBackendOursOnly && r.spawned && (r.timed_out || r.exit_code == kCcBackendRefused || cc_exit_crashed(r.exit_code))) {
        if (r.timed_out || r.exit_code != kCcBackendRefused) {
            why = r.timed_out ? "the frontend ran out of time" : cc_exit_reason(r.exit_code);
            frontend_log(shim, "error", took, source, object, why);
            errf("jcc: %s: %s (exit code %d), and JCC_BACKEND=ours-only does not let clang-cl compile it\n", source.data, why, r.exit_code);
        }
        os_exit(1);
    }
    why = !r.spawned ? "the frontend could not be started" : r.timed_out ? "the frontend ran out of time" : cc_exit_reason(r.exit_code);
    if (r.spawned && !r.timed_out && r.exit_code == kCcErrors) {
        shim->found_source = source;
        shim->found_object = object;
        shim->found_ns = took;
    } else {
        frontend_log(shim, "clang-cl", took, source, object, why);
    }
    profile_route(shim, object, false, why, took, r.exit_code);
    // (A crash is always said, with its file: what the frontend wrote of it, if anything, does not name one.)
    if (shim->verbose || (r.spawned && !r.timed_out && cc_exit_crashed(r.exit_code)))
        errf("jcc: %s: %s (exit code %d); clang-cl compiles it\n", source.data, why, r.exit_code);
}

// The arguments clang-cl is given: as they came, unless a forced include has a .pch of our
// frontend's beside it, which clang would try to read, or /std has a value clang-cl does not know
// (cc_for_clang_cl). Then they are
// rewritten into a response file in the cache folder (under UBA, the temporary folder), as `@file`.
static Bytes args_for_clang_cl(Shim* shim, Bytes native) {
    Arena* arena = shim->arena;
    Slice<Str> expanded = {}, rewritten = {};
    Str unreadable = {};
    if (!cc_expand(arena, cc_args_from_native(arena, native), &expanded, &unreadable) || !cc_for_clang_cl(arena, expanded, &rewritten)) return native;
    char name[48] = {};
    memcpy(name, "clang_", 6);
    u32 n = 6;
    char digits[12];
    u32 count = 0;
    for (u32 pid = os_pid(); count == 0 || pid; pid /= 10) digits[count++] = static_cast<char>('0' + pid % 10);
    while (count) name[n++] = digits[--count];
    memcpy(name + n, ".rsp", 5);
    OsStr rsp = os_path_join(arena, cache_dir(shim), name);
    Str text = cc_join(arena, rewritten);
    if (!os_write_file(rsp, {reinterpret_cast<const u8*>(text.data), text.len})) return native;
    shim->clang_rsp = rsp;
    const char* path = os_to_utf8(arena, rsp);
    u64 len = strlen(path);
    char* at = push_array<char>(arena, len + 2);
    at[0] = '@';
    memcpy(at + 1, path, len + 1);
    Str arg = {at, len + 1};
    if (shim->verbose) errf("jcc: a forced include has a .pch of ours, or clang-cl does not know the /std; it is given %s\n", path);
    return os_args_from_list(arena, {&arg, 1});
}

static OsStr beside(Arena* arena, Str object, const char* suffix) {
    const Str path = concat_cstr(arena, object, suffix);
    return os_from_utf8(arena, {reinterpret_cast<const u8*>(path.data), path.len});
}

// Runs clang-cl on a file in which our frontend found errors, and tells what both say in our words (merge_messages.h). The log
// says whether clang-cl has the errors too: where it does not, we are wrong. False if clang-cl did not run.
static bool confirm_errors(Shim* shim, Bytes args, i32* code) {
    Arena* arena = shim->arena;
    const OsStr ours_path = beside(arena, shim->found_object, kCcMessagesSuffix);
    const OsStr clangs_path = beside(arena, shim->found_object, ".jcc.err");
    constexpr u64 kLimit = megabytes(8);
    Bytes ours = {};
    const bool have_ours = os_read_file(arena, ours_path, &ours, kLimit);
    os_delete_file(ours_path);
    RunOptions run = {};
    run.stderr_path = clangs_path;
    const RunResult r = have_ours ? os_run(arena, shim->compiler, args, run) : RunResult{};
    if (!r.spawned) {
        frontend_log(shim, "clang-cl", shim->found_ns, shim->found_source, shim->found_object, cc_exit_reason(kCcErrors));
        return false;
    }
    *code = r.exit_code;
    Bytes clangs = {};
    if (!os_read_file(arena, clangs_path, &clangs, kLimit)) {
        errf("jcc: clang-cl's messages cannot be read: they are in %s\n", os_to_utf8(arena, clangs_path));
        frontend_log(shim, "clang-cl", shim->found_ns, shim->found_source, shim->found_object, cc_exit_reason(kCcErrors));
        return true;
    }
    os_delete_file(clangs_path);
    const MergedMessages merged = merge_messages(arena, {reinterpret_cast<const char*>(ours.data), ours.size}, {reinterpret_cast<const char*>(clangs.data), clangs.size});
    os_write_stderr({reinterpret_cast<const u8*>(merged.text.data), merged.text.len});
    Str why = str_from_cstr(cc_exit_reason(kCcErrors));
    if (merged.only_ours != 0) {
        why = concat_cstr(arena, why, r.exit_code == 0 ? ", and clang-cl none: " : ", and clang-cl others: ");
        why = concat_cstr(arena, why, merged.first_only_ours.data);
    }
    frontend_log(shim, "clang-cl", shim->found_ns, shim->found_source, shim->found_object, why.data);
    if (shim->verbose)
        errf("jcc: %s: clang-cl has %u of our errors too, and not %u; %u are only its own\n", shim->found_source.data, merged.confirmed, merged.only_ours, merged.only_clangs);
    return true;
}

// Runs the real compiler on `args` and exits with its exit code.
[[noreturn]] static void run_real_compiler(Shim* shim, Bytes args) {
    u64 started = os_now_ns();
    u32 os_error = 0;
    i32 code = 0;
    if (shim->found_object.len == 0 || !confirm_errors(shim, args, &code)) code = os_run_direct(shim->arena, shim->compiler, args, &os_error);
    if (!shim->clang_rsp.empty()) os_delete_file(shim->clang_rsp);
    if (code == -1 && os_error) {
        errf("jcc: cannot run %s (error %u)\n", os_to_utf8(shim->arena, shim->compiler), os_error);
        os_exit(kShimFailure);
    }
    if (shim->verbose) errf("jcc: %s exited with %d after %.1f ms\n", os_to_utf8(shim->arena, shim->compiler), code, (os_now_ns() - started) / 1e6);
    os_exit(code);
}

static int shim_main(int argc, char** argv) {
    Arena arena = {};
    ArenaDesc desc = {64ull << 20, 64 * 1024, "jcc shim"};
    if (!arena_init(&arena, desc)) return kShimFailure;
    heap_seal();

    Shim shim = {};
    shim.arena = &arena;
    shim.started_ns = os_now_ns();
    shim.verbose = env_flag(&arena, "JCC_VERBOSE");
    shim.profile = env_flag(&arena, "JCC_PROFILE");
    shim.uba = env_flag(&arena, "JCC_UBA") || (!env_off(&arena, "JCC_UBA") && os_uba_detours_loaded());

    OsStr dir = os_exe_dir(&arena);
    OsStr config_path = os_path_join(&arena, dir, "jcc.cfg");
    Bytes config_text = {};
    // A toolchain folder made before the rename has the file under its old name.
    if (!os_file_exists(config_path)) {
        const OsStr old_path = os_path_join(&arena, dir, "ucc.cfg");
        if (os_file_exists(old_path)) config_path = old_path;
    }
    if (!os_read_file(&arena, config_path, &config_text)) {
        errf("jcc: cannot read %s\n", os_to_utf8(&arena, config_path));
        return kShimFailure;
    }
    shim.config = parse_config(config_text);
    if (shim.config.error_line) {
        errf("jcc: %s line %u is not 'key = value'\n", os_to_utf8(&arena, config_path), shim.config.error_line);
        return kShimFailure;
    }
    if (!backend_setting(&arena, shim.config, &shim.backend)) {
        const OsStr value = os_getenv(&arena, "JCC_BACKEND");
        errf("jcc: %s is '%s': it can be auto, llvm, ours or ours-only\n", value.empty() ? "backend in jcc.cfg" : "JCC_BACKEND",
             os_to_utf8(&arena, value.empty() ? os_from_utf8(&arena, shim.config.backend) : value));
        return kShimFailure;
    }
    if (!optimizer_setting(&arena, shim.backend, &shim.optimizer)) {
        errf("jcc: JCC_BACKEND_OPT is '%s': it can be 0, 1 or the optimizer's flags (--opt --no-pass=<letters> --opt-limit=<n> --opt-check)\n",
             os_to_utf8(&arena, os_getenv(&arena, "JCC_BACKEND_OPT")));
        return kShimFailure;
    }
    shim.compiler = os_getenv(&arena, "JCC_REAL_COMPILER");
    if (shim.compiler.empty()) {
        if (shim.config.real_compiler.size == 0) {
            errf("jcc: %s does not set real_compiler, and JCC_REAL_COMPILER is not set\n", os_to_utf8(&arena, config_path));
            return kShimFailure;
        }
        shim.compiler = resolve_config_path(&arena, shim.config.real_compiler);
    }
    shim.frontend_log = os_getenv(&arena, "JCC_FRONTEND_LOG");
    if (shim.frontend_log.empty() && shim.config.frontend_log.size) shim.frontend_log = resolve_config_path(&arena, shim.config.frontend_log);
    if (!shim.frontend_log.empty()) make_dirs(&arena, shim.frontend_log, true);

    if (argc > 1 && strcmp(argv[1], kFrontendFlag) == 0) return frontend_child(&shim, argc, argv);
    if (argc > 1 && strcmp(argv[1], kWorkerFlag) == 0) return worker_main(&shim);
    if (argc > 1 && strcmp(argv[1], kShareFlag) == 0) return share_main(&shim, argc, argv);
    if (argc > 1 && strcmp(argv[1], kPchImageFlag) == 0) return pch_image_main(&shim, argc, argv);
    // A half of a split compile: the rest is the compile's own command line.
    shim.stage = stage_flag(argc, argv, 1);
    shim.args = os_args(&arena, argc, argv);
    if (shim.stage != 0) shim.args = os_args_drop_first(&arena, shim.args);
    // The second half has nothing to do where the first left no module: clang-cl made the object
    // there (our frontend gave up, or the compile is not one it takes).
    if (shim.stage == kCcStageLlvm) {
        Str object = object_of(&shim);
        Str ll = concat_cstr(&arena, object, ".jcc.ll");
        if (object.len != 0 && !os_file_exists(os_from_utf8(&arena, {reinterpret_cast<const u8*>(ll.data), ll.len})) &&
            os_file_exists(os_from_utf8(&arena, {reinterpret_cast<const u8*>(object.data), object.len}))) {
            if (shim.verbose) errf("jcc: %s was made in the compile's first half\n", object.data);
            return 0;
        }
    }
    // (The second half is ours whatever jcc.cfg says: the first half wrote the module, or made
    // the object, and clang-cl compiles only what LLVM could not.)
    if (shim.stage == kCcStageLlvm || (shim.config.frontend && !env_off(&arena, "JCC_FRONTEND"))) try_frontend(&shim);
    else if (shim.stage == kCcStageIr) forget_module(&arena, object_of(&shim));

    Bytes args = args_for_clang_cl(&shim, shim.args);
    if (shim.config.resource_dir.size) {
        // (First, so that one the command line names wins.)
        Str resource = concat_cstr(&arena, str_lit("-resource-dir="), os_to_utf8(&arena, resolve_config_path(&arena, shim.config.resource_dir)));
#ifdef _WIN32
        resource = cc_join(&arena, {&resource, 1});
#endif
        args = os_args_prepend(&arena, args, resource.data);
    }
    if (shim.config.pch_debug_info && args_create_pch(&arena, args)) args = args_append(&arena, args, kPchDebugInfoArg);
    run_real_compiler(&shim, args);
}

}  // namespace uc::jcc

int main(int argc, char** argv) { return uc::jcc::shim_main(argc, argv); }
