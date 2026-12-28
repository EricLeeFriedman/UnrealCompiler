#include "server/cc_compile.h"

#include "backend/compile.h"
#include "base/array.h"
#include "base/hash.h"
#include "base/os.h"
#include "base/thread_arenas.h"
#include "ir/ir.h"
#include "parse/parse.h"
#include "parse/pch.h"
#include "pp/os_files.h"
#include "pp/pp.h"
#include "sema/sema.h"
#include "sema/sema_messages.h"
#include "sema/warnings.h"
#include "server/cc_share.h"
#include "server/errf.h"

#include <cstdio>
#include <cstring>

namespace uc::jcc {

const char* const kCcBackendFlags[8] = {"--target=x86_64-pc-windows-msvc", "-msse4.2", "-mcx16", "-w", "-O2", "-ffunction-sections", "-fdata-sections",
                                        "-mno-incremental-linker-compatible"};

const char* cc_exit_reason(i32 code) {
    switch (code) {
        case 0: return "compiled";
        case kCcNotOurs: return "not a compile the frontend takes";
        case kCcSetupFailed: return "a response file, the cache folder or memory could not be had";
        case kCcNoPredefines: return "clang-cl could not list the predefined macros";
        case kCcErrors: return "our frontend reported errors";
        case kCcIncomplete: return "our module is incomplete";
        case kCcLlvmFailed: return "LLVM did not make the object";
        case kCcWriteFailed: return "the module or the dependency file could not be written";
        case kCcBackendRefused: return "our backend does not compile the module";
        case kNoMemoryExitCode: return "the compile ran out of memory";
        default: return "the frontend crashed";
    }
}

bool cc_exit_crashed(i32 code) { return code != 0 && (code < kCcNotOurs || code > kCcBackendRefused); }

static Bytes bytes_of(Str s) { return {reinterpret_cast<const u8*>(s.data), s.len}; }
static Str str_of(Bytes b) { return {reinterpret_cast<const char*>(b.data), b.size}; }
static OsStr os_of(Arena* arena, Str s) { return os_from_utf8(arena, bytes_of(s)); }
static Str utf8_of(Arena* arena, OsStr s) { return str_from_cstr(os_to_utf8(arena, s)); }

static Str concat(Arena* arena, Str a, Str b) {
    char* out = push_array<char>(arena, a.len + b.len + 1);
    if (a.len) memcpy(out, a.data, a.len);
    if (b.len) memcpy(out + a.len, b.data, b.len);
    out[a.len + b.len] = 0;
    return {out, a.len + b.len};
}

static Slice<Str> copies(Arena* arena, Slice<Str> list) {
    Str* out = push_array<Str>(arena, list.count);
    for (u64 i = 0; i < list.count; ++i) out[i] = push_str(arena, list[i]);
    return {out, list.count};
}

// "predefines_<16 hex digits><suffix>" in the cache folder.
static OsStr cache_file(Arena* arena, OsStr dir, u64 key, const char* suffix) {
    char name[96] = {};
    const char* prefix = "predefines_";
    u32 n = 0;
    while (prefix[n]) {
        name[n] = prefix[n];
        ++n;
    }
    for (int shift = 60; shift >= 0; shift -= 4) name[n++] = "0123456789abcdef"[(key >> shift) & 15];
    for (u32 i = 0; suffix[i] && n < sizeof(name) - 1; ++i) name[n++] = suffix[i];
    return os_path_join(arena, dir, name);
}

static void append_decimal(char* out, u32* n, u64 value) {
    char digits[20];
    u32 count = 0;
    do {
        digits[count++] = static_cast<char>('0' + value % 10);
        value /= 10;
    } while (value);
    while (count) out[(*n)++] = digits[--count];
}

// A predefines listing as clang-cl writes it: not empty, and ending with its last line's line
// break. An empty or cut-short file in the cache (an earlier run whose listing went astray) is
// made again rather than used.
static bool whole_listing(Bytes text) { return text.size != 0 && text.data[text.size - 1] == '\n'; }

// The predefined macros clang-cl has for the compile's flags (compile_suite.py write_job): kept in the
// cache folder, one file per set of flags, made by the first compile that needs it. Concurrent
// compiles may each make it; each writes its own file and renames it into place.
// (Of C, from an empty .c file: C has its own, and not C++'s.)
static bool predefines(Arena* arena, const CcSettings& settings, Str cwd, Slice<Str> rest, bool lang_c, Str* out) {
    u64 key = hash_str(utf8_of(arena, settings.real_compiler));
    key = hash_str(cwd, key);
    for (Str a : rest) key = hash_str(a, key + 1);
    if (lang_c) key = hash_str(str_lit("C"), key + 1);
    OsStr path = cache_file(arena, settings.cache_dir, key, ".h");
    Bytes text = {};
    if (os_read_file(arena, path, &text) && whole_listing(text)) {
        *out = str_of(text);
        return true;
    }
    os_make_dir(settings.cache_dir);
    OsStr empty = os_path_join(arena, settings.cache_dir, lang_c ? "empty.c" : "empty.cpp");
    if (!os_file_exists(empty)) os_write_file(empty, {});
    char suffix[48] = {};
    u32 n = 0;
    suffix[n++] = '.';
    append_decimal(suffix, &n, os_pid());
    memcpy(suffix + n, ".rsp", 5);
    OsStr rsp = cache_file(arena, settings.cache_dir, key, suffix);
    memcpy(suffix + n, ".tmp", 5);
    OsStr tmp = cache_file(arena, settings.cache_dir, key, suffix);

    Array<Str> args = {};
    args.init(arena, static_cast<u32>(rest.count) + 5);
    args.push(utf8_of(arena, empty));
    for (Str a : rest) args.push(a);
    // To a file (/P /Fi), not to standard output: under UBA a child's redirected standard output
    // can end up in the build's own output instead of the file.
    args.push(str_lit("/P"));
    args.push(concat(arena, str_lit("/Fi"), utf8_of(arena, tmp)));
    args.push(str_lit("-Xclang"));
    args.push(str_lit("-dM"));
    if (!os_write_file(rsp, bytes_of(cc_join(arena, {args.data, args.count})))) return false;
    Str at_rsp = concat(arena, str_lit("@"), utf8_of(arena, rsp));
    RunOptions run = {};
    run.stdout_path = os_null_device(arena);
    run.stderr_path = run.stdout_path;
    RunResult r = os_run(arena, settings.real_compiler, os_args_from_list(arena, {&at_rsp, 1}), run);
    os_delete_file(rsp);
    if (!r.spawned || r.exit_code != 0 || !os_read_file(arena, tmp, &text) || !whole_listing(text)) {
        os_delete_file(tmp);
        return false;
    }
    // (As full_build.py writes it: "\n" line ends.)
    u8* lf = push_array<u8>(arena, text.size + 1);
    u64 m = 0;
    for (u64 i = 0; i < text.size; ++i)
        if (!(text.data[i] == '\r' && i + 1 < text.size && text.data[i + 1] == '\n')) lf[m++] = text.data[i];
    lf[m] = 0;
    text = {lf, m};
    if (!os_write_file(tmp, text) || !os_replace_file(tmp, path)) os_delete_file(tmp);  // (another compile's is there)
    *out = str_of(text);
    return true;
}

static Str path_join(Arena* arena, Str dir, Str leaf) {
#ifdef _WIN32
    return concat(arena, concat(arena, dir, str_lit("\\")), leaf);
#else
    return concat(arena, concat(arena, dir, str_lit("/")), leaf);
#endif
}

// clang's own headers (stddef.h, the intrinsics) beside the real clang-cl: <llvm>\lib\clang\<major>\include,
// the major version from the predefined macros. Empty when that folder has no stddef.h.
static Str clang_include_dir(Arena* arena, const CcSettings& settings, Str predefined) {
    if (!settings.resource_dir.empty()) return path_join(arena, utf8_of(arena, settings.resource_dir), str_lit("include"));
    const char* key = "#define __clang_major__ ";
    u64 key_len = strlen(key);
    Str major = {};
    for (u64 i = 0; i + key_len <= predefined.len; ++i) {
        if ((i != 0 && predefined.data[i - 1] != '\n') || memcmp(predefined.data + i, key, key_len) != 0) continue;
        u64 end = i + key_len;
        while (end < predefined.len && predefined.data[end] >= '0' && predefined.data[end] <= '9') ++end;
        major = {predefined.data + i + key_len, end - i - key_len};
        break;
    }
    if (major.len == 0) return {};
    Str path = utf8_of(arena, settings.real_compiler);
    for (u32 up = 0; up < 2; ++up) {  // <llvm>\bin\clang-cl.exe to <llvm>
        while (path.len && path.data[path.len - 1] != '\\' && path.data[path.len - 1] != '/') --path.len;
        if (path.len) --path.len;
    }
    if (path.len == 0) return {};
    Str dir = path_join(arena, path_join(arena, path_join(arena, path_join(arena, path, str_lit("lib")), str_lit("clang")), major), str_lit("include"));
    Str probe = path_join(arena, dir, str_lit("stddef.h"));
    return os_file_exists(os_of(arena, probe)) ? dir : Str{};
}

// __DATE__ and __TIME__ as clang gives them: now, or SOURCE_DATE_EPOCH (UTC) when it is set.
static void date_and_time(Arena* arena, Str* date, Str* time) {
    OsTime t = os_local_time();
    Str epoch_text = utf8_of(arena, os_getenv(arena, "SOURCE_DATE_EPOCH"));
    if (epoch_text.len) {
        u64 epoch = 0;
        for (u64 i = 0; i < epoch_text.len && epoch_text.data[i] >= '0' && epoch_text.data[i] <= '9'; ++i) epoch = epoch * 10 + (epoch_text.data[i] - '0');
        t = os_time_from_epoch(epoch);
    }
    static const char kMonths[] = "JanFebMarAprMayJunJulAugSepOctNovDec";
    char* d = push_array<char>(arena, 12);
    u32 month = t.month >= 1 && t.month <= 12 ? t.month - 1 : 0;
    memcpy(d, kMonths + 3 * month, 3);
    d[3] = ' ';
    d[4] = t.day >= 10 ? static_cast<char>('0' + t.day / 10) : ' ';
    d[5] = static_cast<char>('0' + t.day % 10);
    d[6] = ' ';
    for (u32 i = 0, y = t.year; i < 4; ++i, y /= 10) d[10 - i] = static_cast<char>('0' + y % 10);
    d[11] = 0;
    char* h = push_array<char>(arena, 9);
    u32 parts[3] = {t.hour, t.minute, t.second};
    for (u32 i = 0; i < 3; ++i) {
        h[3 * i] = static_cast<char>('0' + parts[i] / 10 % 10);
        h[3 * i + 1] = static_cast<char>('0' + parts[i] % 10);
        if (i < 2) h[3 * i + 2] = ':';
    }
    h[8] = 0;
    *date = {d, 11};
    *time = {h, 8};
}

static bool has_line_starting(Str text, const char* prefix) {
    u64 n = strlen(prefix);
    for (u64 at = 0; at + n <= text.len;) {
        if (memcmp(text.data + at, prefix, n) == 0) return true;
        const void* nl = memchr(text.data + at, '\n', text.len - at);
        if (!nl) break;
        at = static_cast<u64>(static_cast<const char*>(nl) - text.data) + 1;
    }
    return false;
}

// A Makefile rule, as clang's -MD writes it and UBT reads it (CppDependencyCache): the object,
// then every file the compile read, a space in a path written "\ ".
static Str dependency_rule(Arena* arena, Str object, const FileTree* tree) {
    Array<Str> paths = {};
    paths.init(arena);
    u64 size = 2 * object.len + 4;
    for (u32 node = FileTree::kRoot + 1; node < tree->nodes.count; ++node) {
        const FsNode& n = tree->nodes.data[node];
        if (n.file == 0 || (n.flags & (kFsVirtual | kFsDirectory))) continue;
        Str path = file_tree_path(tree, arena, node);
        paths.push(path);
        size += 2 * path.len + 6;
    }
    char* out = push_array<char>(arena, size + 1);
    u64 used = 0;
    auto put = [&](Str s) {
        for (u64 i = 0; i < s.len; ++i) {
            if (s.data[i] == ' ') out[used++] = '\\';
            out[used++] = s.data[i];
        }
    };
    put(object);
    out[used++] = ':';
    for (Str p : paths) {
        memcpy(out + used, " \\\n  ", 5);
        used += 5;
        put(p);
    }
    out[used++] = '\n';
    return {out, used};
}

// /showIncludes: a line for every file the compile read besides its source, as clang-cl and MSVC write them. Ninja and
// CMake take a compile's dependencies from these lines. (The spaces after the colon are the include's depth there, which
// neither looks at: here every file is at the first.)
static Str included_files(Arena* arena, FileTree* tree, Str cwd, Str source) {
    u32 main_node = file_tree_lookup(tree, file_tree_lookup(tree, FileTree::kRoot, cwd), source);
    Str note = str_lit("Note: including file: ");
    Array<Str> paths = {};
    paths.init(arena);
    u64 size = 0;
    for (u32 node = FileTree::kRoot + 1; node < tree->nodes.count; ++node) {
        const FsNode& n = tree->nodes.data[node];
        if (n.file == 0 || node == main_node || (n.flags & (kFsVirtual | kFsDirectory))) continue;
        Str path = file_tree_path(tree, arena, node);
        paths.push(path);
        size += note.len + path.len + 1;
    }
    char* out = push_array<char>(arena, size + 1);
    u64 used = 0;
    for (Str p : paths) {
        memcpy(out + used, note.data, note.len);
        memcpy(out + used + note.len, p.data, p.len);
        used += note.len + p.len;
        out[used++] = '\n';
    }
    return {out, used};
}

// The frontend's preprocessor and parser: their structs in `roots`, and with `place` every arena
// they make at the fixed addresses of a precompiled header's image (src/parse/pch.h), so that
// one can be written from it or read into it.
struct Frontend {
    Arena* roots;
    PpSession* session;
    Pp* pp;
    Parser* parser;
    KeywordTable* keywords;
    Arena* keyword_arena;
    bool placed;      // at the image's addresses
    bool from_image;  // pch_read put an image there: given back with pch_release
};
UC_ASSERT_PLAIN_DATA(Frontend);

static bool frontend_init(Arena* arena, Frontend* f, bool place) {
    f->roots = push_struct_zero<Arena>(arena);
    if (place) arena_place_begin(kPchBase);
    bool ok = arena_init(f->roots, {.reserve_size = megabytes(64), .name = "jcc roots"});
    if (ok) {
        f->session = push_struct_zero<PpSession>(f->roots);
        f->pp = push_struct_zero<Pp>(f->roots);
        f->parser = push_struct_zero<Parser>(f->roots);
        f->keywords = push_struct_zero<KeywordTable>(f->roots);
        f->keyword_arena = push_struct_zero<Arena>(f->roots);
        ok = pp_session_init(f->session) && pp_init(f->pp, f->session) &&
             arena_init(f->keyword_arena, {.reserve_size = megabytes(64), .name = "jcc keywords"});
        if (ok) {
            keyword_table_init(f->keywords, f->session, f->keyword_arena);
            ok = parser_init(f->parser, f->keywords);
        }
    }
    if (place) f->placed = arena_place_end() && ok;
    return ok;
}

static void frontend_destroy(Frontend* f) {
    if (f->from_image) {
        pch_release();
    } else if (f->roots != nullptr && f->roots->base != nullptr) {
        parser_destroy(f->parser);
        pp_destroy(f->pp);
        pp_session_destroy(f->session);
        if (f->keyword_arena->base != nullptr) arena_destroy(f->keyword_arena);
        arena_destroy(f->roots);
    }
    *f = {};
}

// Deletes what the LLVM step read, once the object is made.
static void forget_module(Arena* arena, const CcSettings& settings, const CcCompile& cc, Str ll) {
    if (settings.keep_ir) return;
    os_delete_file(os_of(arena, ll));
    os_delete_file(os_of(arena, concat(arena, cc.object, str_lit(".jcc.share"))));
}

// The LLVM step: clang compiles the module `ll` to the compile's object. True if it made it.
static bool run_llvm(Arena* arena, const CcSettings& settings, const CcCompile& cc, Str ll) {
    Array<Str> backend = {};
    backend.init(arena, 16);
    // One LLVM binary serves as clang-cl and clang: named clang-cl, it takes the gcc driver's
    // arguments after --driver-mode=gcc (the package ships it once, docs/packaging.md).
    Str clang_name = utf8_of(arena, settings.clang);
    u64 leaf = clang_name.len;
    while (leaf > 0 && clang_name.data[leaf - 1] != '\\' && clang_name.data[leaf - 1] != '/') --leaf;
    Str clang_leaf = {clang_name.data + leaf, clang_name.len - leaf};
    if (clang_leaf.len >= 8 && memcmp(clang_leaf.data, "clang-cl", 8) == 0) backend.push(str_lit("--driver-mode=gcc"));
    for (const char* flag : kCcBackendFlags) backend.push(str_from_cstr(flag));
    // The instruction sets the compile asks for, which clang-cl's own code generation would use:
    // UBT's -mwaitpkg (WindowsPlatformMisc.cpp's _tpause, whose instruction is not selected
    // without it), and /arch, as the processor clang-cl takes it to mean.
    for (Str a : cc.rest) {
        if (a.len > 2 && a.data[0] == '-' && a.data[1] == 'm' && !str_eq(a, str_lit("-mllvm"))) backend.push(a);
        if (a.len > 6 && (a.data[0] == '/' || a.data[0] == '-') && memcmp(a.data + 1, "arch:", 5) == 0) {
            Str level = {a.data + 6, a.len - 6};
            if (str_eq(level, str_lit("AVX"))) backend.push(str_lit("-march=sandybridge"));
            else if (str_eq(level, str_lit("AVX2"))) backend.push(str_lit("-march=haswell"));
            else if (str_eq(level, str_lit("AVX512"))) backend.push(str_lit("-march=skylake-avx512"));
        }
    }
    backend.push(str_lit("-c"));
    backend.push(str_lit("-x"));
    backend.push(str_lit("ir"));
    backend.push(ll);
    backend.push(str_lit("-o"));
    backend.push(cc.object);
    RunOptions quiet = {};
    if (!settings.verbose) {
        quiet.stdout_path = os_null_device(arena);
        quiet.stderr_path = quiet.stdout_path;
    }
    RunResult llvm = os_run(arena, settings.clang, os_args_from_list(arena, {backend.data, backend.count}), quiet);
    forget_module(arena, settings, cc, ll);
    return llvm.spawned && llvm.exit_code == 0 && os_file_exists(os_of(arena, cc.object));
}

// Where one compile's time went, for its phase record (CcSettings::profile). Each phase is the
// wall time of this single-threaded process between two points, so it is its CPU time too, give
// or take what the disk makes it wait for. The LLVM step is the clang process's wall time.
struct CcProfile {
    Str object;  // empty until the arguments are read: no record without it
    u64 started_ns;
    u64 predefines_ns;   // the arguments, the response files and the predefined macros
    u64 pch_image_ns;    // a compile that creates a PCH: writing our image of it
    u64 init_ns;         // the frontend's memory, and mapping an image
    u64 preprocess_ns;
    u64 parse_ns;
    u64 sema_ir_ns;      // semantic analysis and the module's text, which drive each other
    u64 write_ns;        // the module, the share index and the dependency file
    u64 share_apply_ns;  // the second half of a split compile: the share step's decisions
    u64 llvm_ns;
    u64 backend_read_ns, backend_codegen_ns, backend_object_ns;  // our backend (CcSettings::backend)
    u64 object_bytes;                                            // which it wrote; 0 when LLVM did
    u64 module_bytes;
    u32 functions;
    u32 generated;
    bool from_image;
};
UC_ASSERT_PLAIN_DATA(CcProfile);

static u64 since(u64* mark) {
    u64 now = os_now_ns();
    u64 took = now - *mark;
    *mark = now;
    return took;
}

// What the compile allows the processor besides what every build does, as run_llvm says it to clang.
static u32 more_features(const CcCompile& cc) {
    u32 features = 0;
    for (Str a : cc.rest) {
        // (AVX, or AVX2 and what came after it.)
        if (a.len >= 9 && (a.data[0] == '/' || a.data[0] == '-') && memcmp(a.data + 1, "arch:AVX", 8) == 0) features |= a.len > 9 ? be::FA_AVX | be::FA_F16C : be::FA_AVX;
        if (a.len >= 5 && memcmp(a.data, "-mavx", 5) == 0) features |= be::FA_AVX;
        if (str_eq(a, str_lit("-mf16c"))) features |= be::FA_F16C;
    }
    return features;
}

// Our own backend in place of the LLVM step: the module's text to the compile's object, in this
// process. `text` is followed by 16 zero bytes. Returns 0 when it made the object; kCcBackendRefused,
// with the reason in `report` and nothing written, when it does not compile the module; or
// kCcWriteFailed. The object replaces an older one only once it is whole, as clang does it.
static i32 run_ours(Arena* arena, const CcSettings& settings, const CcCompile& cc, Str text, CcProfile* prof, CcBackendReport* report) {
    u64 mark = os_now_ns();
    report->asked = true;
    be::Backend* backend = push_struct_zero<be::Backend>(arena);
    be::BackendError error = {};
    bool ok = (thread_arenas_ready() || thread_arenas_init()) && be::backend_init(backend);
    if (!ok) snprintf(error.message, sizeof(error.message), "no memory for it");
    if (!cc.no_optimize) backend->opt = settings.optimizer;
    backend->more_features = more_features(cc);
    backend->sections.function_sections = cc.function_sections;
    backend->sections.data_sections = cc.data_sections;
    ok = ok && be::backend_read(backend, text, &error);
    prof->backend_read_ns = since(&mark);
    if (ok) {
        ok = be::backend_generate(backend, &error);
        prof->backend_codegen_ns = since(&mark);
    }
    Str object = ok ? be::backend_object(backend, &error) : Str{};
    i32 code = 0;
    if (object.data != nullptr) {
        Str tmp = concat(arena, cc.object, str_lit(".jcc.tmp"));
        if (!os_write_file(os_of(arena, tmp), bytes_of(object)) || !os_replace_file(os_of(arena, tmp), os_of(arena, cc.object))) {
            os_delete_file(os_of(arena, tmp));
            code = kCcWriteFailed;
        }
        prof->object_bytes = object.len;
        report->ours = code == 0;
    } else {
        code = kCcBackendRefused;
        static_assert(sizeof(report->why) == sizeof(error.message));
        memcpy(report->why, error.message, sizeof(report->why));
        u64 n = error.function.len < sizeof(report->function) - 1 ? error.function.len : sizeof(report->function) - 1;
        if (n) memcpy(report->function, error.function.data, n);
        report->function[n] = 0;
        if (settings.verbose || settings.backend == kCcBackendOursOnly)
            errf("jcc: %s: our backend does not compile the module%s: %s%s%s\n", cc.source.data,
                 settings.backend == kCcBackendOursOnly ? ", and JCC_BACKEND=ours-only does not let LLVM" : "; LLVM does", report->why,
                 n ? ", in " : "", report->function);
    }
    prof->backend_object_ns = since(&mark);
    // (LLVM is the next process to want memory, if ours did not do. Else this process is about to end, unless it is a worker.)
    if (code == kCcBackendRefused || settings.worker) be::backend_destroy(backend);
    return code;
}

// Appends the compile's phase record to <object>.jcc.prof: one line of JSON, the format
// docs/profiling.md describes. A split compile's two halves each add a line.
static void write_profile(Arena* arena, const CcSettings& settings, const CcProfile& p, i32 code) {
    static const char* const kStages[] = {"whole", "ir", "llvm"};
    auto us = [](u64 ns) { return static_cast<unsigned long long>(ns / 1000); };
    // (Only a compile our backend was asked for has its fields.)
    char ours[256] = {};
    if (settings.backend != kCcBackendLlvm)
        snprintf(ours, sizeof(ours), "\"backend\":\"%s\",\"backend_us\":%llu,\"backend_read_us\":%llu,\"backend_codegen_us\":%llu,\"backend_object_us\":%llu,\"object_bytes\":%llu,",
                 p.object_bytes ? "ours" : "llvm", us(p.backend_read_ns + p.backend_codegen_ns + p.backend_object_ns), us(p.backend_read_ns), us(p.backend_codegen_ns),
                 us(p.backend_object_ns), static_cast<unsigned long long>(p.object_bytes));
    char line[1024];  // plain-data-ok: snprintf fills it
    int n = snprintf(line, sizeof(line),
                     "{\"v\":1,\"stage\":\"%s\",\"exit\":%d,\"total_us\":%llu,\"predefines_us\":%llu,\"pch_image_us\":%llu,"
                     "\"init_us\":%llu,\"preprocess_us\":%llu,\"parse_us\":%llu,\"sema_ir_us\":%llu,\"write_us\":%llu,"
                     "\"share_apply_us\":%llu,\"llvm_us\":%llu,%s\"module_bytes\":%llu,\"functions\":%u,\"generated\":%u,"
                     "\"from_image\":%d}\n",
                     kStages[settings.stage <= kCcStageLlvm ? settings.stage : 0], code, us(os_now_ns() - p.started_ns),
                     us(p.predefines_ns), us(p.pch_image_ns), us(p.init_ns), us(p.preprocess_ns), us(p.parse_ns), us(p.sema_ir_ns),
                     us(p.write_ns), us(p.share_apply_ns), us(p.llvm_ns), ours, static_cast<unsigned long long>(p.module_bytes), p.functions,
                     p.generated, p.from_image ? 1 : 0);
    if (n <= 0 || n >= static_cast<int>(sizeof(line))) return;
    os_append_file(os_of(arena, concat(arena, p.object, str_from_cstr(kCcProfileSuffix))), {reinterpret_cast<const u8*>(line), static_cast<u64>(n)});
}

// The preprocessor's options for the compile `cc`, as tools/jcc-frontend sets them for one job.
// False if clang-cl could not list the predefined macros.
static bool compile_options(Arena* arena, const CcSettings& settings, const CcCompile& cc, PpOptions* options) {
    Str cwd = utf8_of(arena, os_cwd(arena));
    options->cwd = cwd;
    options->main_file = push_str(arena, cc.source);
    options->include_dirs = copies(arena, cc.include_dirs);
    options->forced_includes = copies(arena, cc.forced_includes);
    if (!predefines(arena, settings, cwd, cc.rest, cc.lang_c, &options->predefines)) return false;
    Str resource_include = clang_include_dir(arena, settings, options->predefines);
    options->system_dirs = copies(arena, cc_system_dirs(arena, cc, resource_include, utf8_of(arena, os_getenv(arena, "INCLUDE")),
                                                        utf8_of(arena, os_getenv(arena, "EXTERNAL_INCLUDE"))));
    options->lang_c = cc.lang_c;
    options->warnings = sema_pp_warnings(cc.warnings, cc.warnings_more);
    date_and_time(arena, &options->date, &options->time);
    return true;
}

// The header a .pch is of, as the compiles that use it name it: its path without ".pch". Empty
// if it does not end so.
static Str pch_header(Arena* arena, Str pch) {
    Str suffix = str_lit(".pch");
    if (pch.len <= suffix.len || memcmp(pch.data + pch.len - suffix.len, suffix.data, suffix.len) != 0) return {};
    return push_str(arena, Str{pch.data, pch.len - suffix.len});
}

// True if the .pch that `cc` creates lies beside its header, with the header's name before ".pch".
static bool pch_beside_header(Arena* arena, const CcCompile& cc) {
    Str beside = pch_header(arena, cc.pch);
    return beside.len != 0 && os_file_exists(os_of(arena, beside));
}

// The header the image of `cc`'s .pch is of, for a compile that creates one. Where the .pch is beside the header,
// as for UBT, the header's path; otherwise, as for Visual Studio's projects, the name that /Yc gives.
static Str image_header_of(Arena* arena, const CcCompile& cc) {
    if (pch_beside_header(arena, cc)) return pch_header(arena, cc.pch);
    return cc.pch_header.len != 0 ? push_str(arena, cc.pch_header) : Str{};
}

static bool same_nocase(Str a, Str b) {
    if (a.len != b.len) return false;
    for (u64 i = 0; i < a.len; ++i) {
        char x = a.data[i] >= 'A' && a.data[i] <= 'Z' ? static_cast<char>(a.data[i] - 'A' + 'a') : a.data[i];
        char y = b.data[i] >= 'A' && b.data[i] <= 'Z' ? static_cast<char>(b.data[i] - 'A' + 'a') : b.data[i];
        if (x != y) return false;
    }
    return true;
}

// True if the first directive of the file at `path` includes `header`: the form in which a source uses a precompiled
// header without /FI. Only white space and comments may come before it.
static bool starts_with_include(Arena* arena, Str path, Str header) {
    Temp temp = temp_begin(arena);
    char* head = push_array<char>(arena, 16384);
    u64 n = os_read_file_head(push_str(arena, path).data, head, 16384);
    u64 at = n >= 3 && memcmp(head, "\xEF\xBB\xBF", 3) == 0 ? 3 : 0;
    auto blank = [](char c) { return c == ' ' || c == '\t'; };
    bool found = false;
    while (at < n) {
        if (blank(head[at]) || head[at] == '\r' || head[at] == '\n') {
            ++at;
        } else if (at + 1 < n && head[at] == '/' && head[at + 1] == '/') {
            while (at < n && head[at] != '\n') ++at;
        } else if (at + 1 < n && head[at] == '/' && head[at + 1] == '*') {
            at += 2;
            while (at + 1 < n && !(head[at] == '*' && head[at + 1] == '/')) ++at;
            at += 2;
        } else {
            if (head[at] != '#') break;
            ++at;
            while (at < n && blank(head[at])) ++at;
            if (n - at < 7 || memcmp(head + at, "include", 7) != 0) break;
            at += 7;
            while (at < n && blank(head[at])) ++at;
            // (Only the quoted form: /FI looks a name up as that does.)
            if (n - at < header.len + 2 || head[at] != '"' || head[at + 1 + header.len] != '"') break;
            found = same_nocase(Str{head + at + 1, header.len}, header);
            break;
        }
    }
    temp_end(temp);
    return found;
}

// Before a prefix's image is written: lists what its declarations give a module, so that the
// compiles that start from the image do not each go over all of them (ir_look_over_prefix).
static bool look_over_prefix(Arena* arena, const CcCompile& cc, Parser* parser) {
    Sema* sema = push_struct_zero<Sema>(arena);
    Arena* out = push_struct_zero<Arena>(arena);
    Arena* scratch = push_struct_zero<Arena>(arena);
    bool ok = arena_init(out, {.reserve_size = gigabytes(4), .name = "jcc prefix module"}) &&
              arena_init(scratch, {.reserve_size = gigabytes(4), .name = "jcc prefix scratch"}) && sema_init(sema);
    if (ok) {
        SemaOptions options = {};
        options.default_pack = cc.pack;
        options.vtordisp = cc.vtordisp;
        options.mark_defaulted_values = 1;
        sema_begin(sema, parser, options);
        ir_look_over_prefix(parser, sema, out, scratch);
    }
    sema_destroy(sema);
    arena_destroy(scratch);
    arena_destroy(out);
    return ok;
}

// The image of the compile `cc`, which creates a PCH, with `options`: its predefines and `header`
// as a forced include, alone, in a frontend of its own, written to `path` with `stamp`. Done
// before the process sets up any other frontend. False, with nothing left at `path`, if not.
static bool write_image(Arena* arena, const CcSettings& settings, const CcCompile& cc, const PpOptions& options, Str header, Str path, u64 stamp) {
    Frontend image = {};
    bool made = frontend_init(arena, &image, true);
    bool written = false;
    // (Where a sanitizer keeps its own memory at the image's addresses there is no image.)
    if (made && !image.placed && settings.verbose) errf("jcc: %s: the image's addresses are taken\n", cc.source.data);
    if (made && image.placed) {
        PpOptions prefix = options;
        prefix.forced_includes = {&header, 1};
        prefix.prefix_only = true;
        prefix.prefix_includes = 1;
        if (pp_begin(image.pp, prefix)) {
            pp_run(image.pp);
            parser_begin(image.parser, image.pp);
            bool ok = parse_translation_unit_tokens(image.parser) && image.pp->error_count == 0 && image.parser->error_count == 0 &&
                      image.parser->pack_depth == 0;
            if (ok) ok = look_over_prefix(arena, cc, image.parser);
            written = ok && pch_write(push_str(arena, path).data, image.pp, prefix, cc.pack, stamp);
            if (!written) os_delete_file(os_of(arena, path));
        }
    }
    frontend_destroy(&image);
    return written;
}

// The leaf of a path, after its last slash of either kind.
static Str path_leaf(Str path) {
    u64 at = path.len;
    while (at > 0 && path.data[at - 1] != '\\' && path.data[at - 1] != '/') --at;
    return {path.data + at, path.len - at};
}

// Makes the image of the .pch at `pch` again, at `image` with `stamp`, by the compile that wrote
// the .pch (cc_pch_creator_args), from the headers as they are now: the PCH is up to date, or UBT
// would have compiled it again, so they are what it was made from.
static bool remake_image(Arena* arena, const CcSettings& settings, Str pch, Str image, u64 stamp) {
    Slice<Str> raw = cc_pch_creator_args(arena, pch);
    Slice<Str> args = {};
    Str unreadable = {};
    if (raw.count == 0 || !cc_expand(arena, raw, &args, &unreadable)) return false;
    CcCompile cc = cc_read(arena, args);
    // (A response file found beside the .pch must be the compile that wrote it.)
    if (cc.not_ours || cc.lang_c || cc.pch.len == 0 || !same_nocase(path_leaf(cc.pch), path_leaf(pch))) return false;
    Str header = image_header_of(arena, cc);
    PpOptions options = {};
    if (header.len == 0 || !compile_options(arena, settings, cc, &options)) return false;
    // (Written beside it and renamed into place, so that no compile maps half of it.)
    char suffix[32];  // plain-data-ok: snprintf fills it
    snprintf(suffix, sizeof(suffix), ".%u.tmp", os_pid());
    Str tmp = concat(arena, image, str_from_cstr(suffix));
    if (!write_image(arena, settings, cc, options, header, tmp, stamp)) return false;
    if (os_replace_file(os_of(arena, tmp), os_of(arena, image))) return true;
    os_delete_file(os_of(arena, tmp));
    return false;
}

static CcImageState refresh_image(Arena* arena, const CcSettings& settings, Str pch, Str image, u64 stamp) {
    const char* path = push_str(arena, image).data;
    if (!pch_from_other_program(path)) return os_file_exists(os_of(arena, image)) ? kCcImageCurrent : kCcImageNone;
    // (Not where UBA runs the compile: what it writes goes back to the machine that started the
    // build, and an agent's own program may not be that machine's.)
    if (os_uba_detours_loaded()) return kCcImageStale;
    Temp temp = temp_begin(arena);
    // One process makes it; the others wait for it, as they would read the header otherwise.
    u64 lock = os_lock_file(os_of(arena, concat(arena, image, str_lit(".lock"))));
    CcImageState state = kCcImageStale;
    if (lock != 0 && !pch_from_other_program(path)) {
        state = os_file_exists(os_of(arena, image)) ? kCcImageCurrent : kCcImageNone;
    } else if (lock != 0) {
        state = remake_image(arena, settings, pch, image, stamp) ? kCcImageRemade : kCcImageFailed;
        // (One that cannot be made again is no use to any compile: the others read the header,
        // without each trying again.)
        if (state == kCcImageFailed) os_delete_file(os_of(arena, image));
    }
    os_unlock_file(lock);
    temp_end(temp);
    return state;
}

CcImageState cc_refresh_pch_image(Arena* arena, const CcSettings& settings, Str pch) {
    u64 stamp = cc_pch_image_stamp(arena, pch);
    if (stamp == 0) return kCcImageNone;
    return refresh_image(arena, settings, pch, concat(arena, pch, str_from_cstr(kCcPchImageSuffix)), stamp);
}

// The last line of a split compile's module when its first half found that LLVM is to make the object (kCcBackendAuto).
static const char kLlvmLine[] = "; jcc-backend: llvm\n";

// What a compile's report says of an object that LLVM is to make.
static void leave_to_llvm(CcBackendReport* report) {
    report->asked = true;
    snprintf(report->why, sizeof(report->why), "a Shipping or Test build");
}

static MessageOptions message_options(const CcCompile& cc, Str cwd) {
    MessageOptions messages = {};
    messages.as_errors = cc.as_errors;
    messages.cwd = cwd;
    messages.absolute_paths = cc.absolute_paths;
    messages.no_source = cc.no_source_line;
    messages.no_column = cc.no_column;
    messages.no_flag = cc.no_flag_names;
    messages.color = cc.color;
    return messages;
}

// Ends a compile with errors: they are left beside the object for the shim (kCcMessagesSuffix). `sema` is null for a file
// whose syntax is wrong. (A worker leaves none: the command is run again by itself.)
static i32 leave_errors(Arena* arena, const CcSettings& settings, const CcCompile& cc, Str cwd, const Parser* parser, Sema* sema) {
    if (settings.worker) return kCcErrors;
    const Str text = sema_write_messages(parser, sema, arena, message_options(cc, cwd));
    os_write_file(os_of(arena, concat(arena, cc.object, str_from_cstr(kCcMessagesSuffix))), bytes_of(text));
    return kCcErrors;
}

static i32 compile(Arena* arena, const CcSettings& settings, Slice<Str> raw, CcProfile* prof, CcBackendReport* report) {
    u64 started = prof->started_ns;
    u64 mark = started;
    Slice<Str> args = {};
    Str unreadable = {};
    if (!cc_expand(arena, raw, &args, &unreadable)) return kCcSetupFailed;
    CcCompile cc = cc_read(arena, args);
    // (A worker's standard output is its replies'.)
    if (cc.not_ours || (cc.show_includes && settings.worker)) return kCcNotOurs;
    prof->object = cc.object;
    if (settings.stage == kCcStageLlvm) {
        // The second half: the module the first half left beside the object, with the share
        // step's decisions applied. None means clang-cl made the object in the first half.
        Str ll = concat(arena, cc.object, str_lit(".jcc.ll"));
        if (!os_file_exists(os_of(arena, ll))) return os_file_exists(os_of(arena, cc.object)) ? 0 : kCcLlvmFailed;
        since(&mark);
        CcShareApplied shared = cc_share_apply(cc.object, ll);
        prof->share_apply_ns = since(&mark);
        if (shared.status != kCcShareApplied && (settings.verbose || shared.owned != 0)) {
            static const char* const kWhy[] = {"", "no memory to read it into", "its index is gone or incomplete",
                                               "they do not fit its index or module", "its module cannot be read",
                                               "the patched module cannot be written"};
            // An owner left unshared may drop functions other modules of the link now call: say so
            // whether verbose or not, so an undefined symbol at the link has its cause beside it.
            errf("jcc: %s: the share step's decisions were not applied (%s); compiled unshared%s\n", cc.source.data, kWhy[shared.status],
                 shared.owned != 0 ? ", so the link may miss functions this module was to keep for it" : "");
        }
        if (settings.backend != kCcBackendLlvm) {
            Arena* module = push_struct_zero<Arena>(arena);
            Bytes read = {};
            if (!arena_init(module, {.reserve_size = gigabytes(4), .name = "jcc module"}) || !os_read_file(module, os_of(arena, ll), &read, gigabytes(3)))
                return kCcSetupFailed;
            // (os_read_file leaves one byte after the text, which our backend wants 16 zeros after.)
            memset(const_cast<u8*>(read.data) + read.size, 0, 1);
            push_array_zero<u8>(module, 16);
            constexpr u64 line = sizeof(kLlvmLine) - 1;
            const bool ours = settings.backend != kCcBackendAuto || read.size < line || memcmp(read.data + read.size - line, kLlvmLine, line) != 0;
            if (!ours) leave_to_llvm(report);
            i32 code = ours ? run_ours(arena, settings, cc, str_of(read), prof, report) : i32{kCcBackendRefused};
            arena_destroy(module);
            mark = os_now_ns();
            if (code == 0) {
                forget_module(arena, settings, cc, ll);
                if (settings.verbose) errf("jcc: %s by our frontend: our backend %.1f ms\n", cc.source.data, (mark - started) / 1e6);
                return 0;
            }
            if (code != kCcBackendRefused || settings.backend == kCcBackendOursOnly) return code;
        }
        bool made = run_llvm(arena, settings, cc, ll);
        prof->llvm_ns = since(&mark);
        if (!made) return kCcLlvmFailed;
        if (settings.verbose) errf("jcc: %s by our frontend: LLVM %.1f ms\n", cc.source.data, (os_now_ns() - started) / 1e6);
        return 0;
    }
    PpOptions options = {};
    if (!compile_options(arena, settings, cc, &options)) return kCcNoPredefines;
    // A compile that uses a precompiled header whose object describes its types (pch_types): its
    // first forced include is the header, as clang's driver finds the PCH (the include with
    // ".pch" after it) and as UBT orders them. That header and what it reads are parsed first,
    // apart, so that the module can tell the classes they define and declare them only.
    // A compile that creates one (/Yc) is the header alone (UBT's PCH.<header>.cpp includes it
    // and nothing else), so its whole translation unit is the prefix, and its object is that
    // prefix's, as clang-cl's /Yc object is (IrOptions::pch_object).
    bool creates_pch = cc.pch.len != 0;
    bool pch_prefix = false;
    if (!creates_pch && !cc.lang_c && settings.debug_info && settings.pch_types && cc.forced_includes.count != 0) {
        pch_prefix = os_file_exists(os_of(arena, concat(arena, cc.forced_includes.data[0], str_lit(".pch"))));
    }

    // A compile that uses a precompiled header of ours starts from its image, when it has one
    // for this compile (src/parse/pch.h); one that creates it writes the image first.
    // The image is beside the .pch, which names it by its stamp (cc_args.h).
    Str image_header = {};  // the header the image is of, as the compiles that use it name it
    Str image_path = {};
    u64 image_stamp = 0;
    Str pch = {};                 // the .pch this compile uses
    bool through_source = false;  // and its header is no forced include: the source starts with it
    if (!cc.lang_c && !settings.no_pch_image) {
        if (creates_pch) {
            image_header = image_header_of(arena, cc);
            if (image_header.len != 0) {
                image_path = concat(arena, cc.pch, str_from_cstr(kCcPchImageSuffix));
                // (Any number that this compile's image alone has: the time, to the nanosecond.)
                image_stamp = os_file_clock() * 0x9E3779B97F4A7C15ull ^ os_now_ns();
                image_stamp += image_stamp == 0;
            }
        } else if (cc.forced_includes.count != 0) {
            pch = concat(arena, cc.forced_includes.data[0], str_lit(".pch"));
            // (Or where /Fp says, when the first forced include is the header /Yu names.)
            if (cc.pch_used.len != 0 && str_eq(cc.forced_includes.data[0], cc.pch_header) && !os_file_exists(os_of(arena, pch))) pch = cc.pch_used;
        } else if (cc.pch_used.len != 0 && cc.pch_header.len != 0 && starts_with_include(arena, cc.source, cc.pch_header)) {
            // The source includes the header itself, first. Reading the header as a forced include comes to the same:
            // the include then finds it read. (One without a guard is read twice, whose errors send the file to
            // clang-cl.)
            pch = cc.pch_used;
            through_source = true;
        }
        if (pch.len != 0) {
            image_stamp = cc_pch_image_stamp(arena, pch);
            if (image_stamp != 0) {
                image_path = concat(arena, pch, str_from_cstr(kCcPchImageSuffix));
                // An image another build of jcc made (the package was upgraded, and UBT, which
                // does not know of the image, kept the PCH) is made again by the first compile
                // that finds it, once, rather than every compile reading the header itself.
                CcImageState state = refresh_image(arena, settings, pch, image_path, image_stamp);
                if (state == kCcImageRemade || state == kCcImageFailed)
                    errf("jcc: %s was made by another build of jcc; %s\n", image_path.data,
                         state == kCcImageRemade ? "made it again for this one" : "it could not be made again, so compiles read the header");
            }
        }
    }
    bool image_written = false;
    prof->predefines_ns = since(&mark);
    if (creates_pch && image_path.len != 0) {
        // The image: this compile's predefines and the header as a forced include, alone, in a
        // frontend of its own that goes before the one that makes the object (which reads the
        // header from the source file, as clang-cl's /Yc does).
        image_written = write_image(arena, settings, cc, options, image_header, image_path, image_stamp);
    }
    u64 predefined = os_now_ns();
    prof->pch_image_ns = since(&mark);

    // The frontend, set up as tools/jcc-frontend sets it up for one job, at the image's addresses
    // when it is to read one.
    Frontend front = {};
    bool use_image = !creates_pch && image_path.len != 0;
    if (use_image && through_source) options.forced_includes = copies(arena, {&cc.pch_header, 1});
    if (!frontend_init(arena, &front, use_image)) return kCcSetupFailed;
    Arena* out_arena = push_struct_zero<Arena>(arena);
    Arena* scratch = push_struct_zero<Arena>(arena);
    Sema* sema = push_struct_zero<Sema>(arena);
    if (!arena_init(out_arena, {.reserve_size = gigabytes(4), .name = "jcc module"}) ||
        !arena_init(scratch, {.reserve_size = gigabytes(4), .name = "jcc scratch"}) || !sema_init(sema))
        return kCcSetupFailed;
    PpSession* session = front.session;
    Pp* pp = front.pp;
    Parser* parser = front.parser;
    bool parsed = false;
    u32 prefix_decls = 0;
    if (use_image && !front.placed && settings.verbose) errf("jcc: %s: the image's addresses are taken\n", cc.source.data);
    if (use_image && front.placed) {
        PpOptions prefix = options;
        prefix.prefix_only = true;
        prefix.prefix_includes = 1;
        bool torn = false;
        front.from_image = pch_read(push_str(arena, image_path).data, prefix, cc.pack, image_stamp, &torn);
        prof->from_image = front.from_image;
        if (torn) {
            // (The mapping failed half way, and the placed arenas with it: a frontend of its own,
            // anywhere, reads the header itself. The lost ranges stay with the process.)
            if (settings.verbose) errf("jcc: %s: %s could not be mapped\n", cc.source.data, image_path.data);
            front = {};
            if (!frontend_init(arena, &front, false)) return kCcSetupFailed;
            session = front.session;
            pp = front.pp;
            parser = front.parser;
        }
        else if (settings.verbose && !front.from_image) errf("jcc: %s: %s is not an image for this compile\n", cc.source.data, image_path.data);
        if (front.from_image) {
            // (Then the rest, as tools/jcc-frontend goes on from a precompiled prefix. The image's
            // directory listings are from when the PCH was made, before the actions between it
            // and this compile wrote their headers.)
            file_tree_forget_listings(&session->tree);
            // (The compile that made the header told the warnings in it.)
            pp->warnings.clear();
            pp->warning_count = 0;
            pp->warnings_as_errors = 0;
            prefix_decls = parser->decls.count;
            prof->init_ns += since(&mark);
            if (!pp_enter_main(pp, options)) return kCcErrors;
            pp_run(pp);
            prof->preprocess_ns += since(&mark);
            parser_append(parser);
            parsed = parse_translation_unit_tokens(parser);
            prof->parse_ns += since(&mark);
        }
    }
    if (!front.from_image) {
        if (use_image && through_source) options.forced_includes = {};
        options.prefix_only = pch_prefix;
        options.prefix_includes = pch_prefix ? 1 : 0;
        prof->init_ns += since(&mark);
        if (!pp_begin(pp, options)) return kCcErrors;
        pp_run(pp);
        prof->preprocess_ns += since(&mark);
        parser_begin(parser, pp);
        parsed = parse_translation_unit_tokens(parser);
        prof->parse_ns += since(&mark);
        if (pch_prefix && parsed && pp->error_count == 0 && parser->error_count == 0) {
            // (Then the rest, as tools/jcc-frontend goes on from a precompiled prefix.)
            prefix_decls = parser->decls.count;
            options.prefix_only = false;
            if (!pp_enter_main(pp, options)) return kCcErrors;
            pp_run(pp);
            prof->preprocess_ns += since(&mark);
            parser_append(parser);
            parsed = parse_translation_unit_tokens(parser);
            prof->parse_ns += since(&mark);
        }
    }
    if (!parsed || pp->error_count != 0 || parser->error_count != 0) {
        if (settings.verbose) errf("jcc: %s: %u errors in our frontend\n", cc.source.data, pp->error_count + parser->error_count);
        for (u32 i = 0; settings.verbose && i < pp->diags.count && i < 20; ++i) {
            Str file = {};
            u32 line = 0;
            pp_presumed(pp, pp->diags.data[i].loc, &file, &line);
            errf("jcc:   %.*s(%u): %.*s\n", static_cast<int>(file.len), file.data, line, static_cast<int>(pp->diags.data[i].message.len), pp->diags.data[i].message.data);
        }
        for (u32 i = 0; settings.verbose && i < parser->diags.count && i < 20; ++i) {
            Str file = {};
            u32 line = 0;
            parse_token_place(parser, parser->diags.data[i].tok, &file, &line);
            errf("jcc:   %.*s(%u): %s\n", static_cast<int>(file.len), file.data, line, parser->diags.data[i].message);
        }
        return leave_errors(arena, settings, cc, options.cwd, parser, nullptr);
    }
    u64 parsed_at = mark;
    SemaOptions sema_options = {};
    sema_options.default_pack = cc.pack;
    sema_options.vtordisp = cc.vtordisp;
    sema_options.warnings = cc.warnings;
    sema_options.warnings_more = cc.warnings_more;
    // JCC_CHECK: which code is checked after it is generated; unset, what source files have.
    const Str check = utf8_of(arena, os_getenv(arena, "JCC_CHECK"));
    sema_options.source_files_only = str_eq(check, str_lit("all")) ? 0u : 1u;
    sema_options.main_file = cc.source;
    sema_options.mark_defaulted_values = 1;
    sema_begin(sema, parser, sema_options);
    IrOptions ir_options = {};
    ir_options.no_debug_info = !settings.debug_info;
    ir_options.prefix_types = pch_prefix ? prefix_decls : 0;
    // (Where the .pch is not beside its header the object is that of any compile: the source may have code of its own
    // after the header, and the compiles that use the header describe its types themselves, as a static library's
    // program need not link this object.)
    if (creates_pch && pch_beside_header(arena, cc)) {
        ir_options.prefix_decls = parser->decls.count;
        ir_options.pch_object = true;
    }
    ir_options.default_libs = cc.default_libs;
    // The first half of a split compile indexes its inline functions for the share step.
    Arena* share_index = nullptr;
    if (settings.stage == kCcStageIr && !creates_pch) {
        share_index = push_struct_zero<Arena>(arena);
        if (!arena_init(share_index, {.reserve_size = gigabytes(1), .name = "jcc share index"})) return kCcSetupFailed;
        ir_options.share_index = share_index;
    }
    IrStats stats = {};
    Str module = ir_emit_module(sema, out_arena, scratch, &stats, ir_options);
    prof->sema_ir_ns = since(&mark);
    prof->module_bytes = module.len;
    prof->functions = stats.functions;
    prof->generated = stats.generated;
    if (has_line_starting(module, "; not generated")) {
        if (settings.verbose) {
            errf("jcc: %s: %u of %u functions generated\n", cc.source.data, stats.generated, stats.functions);
            // (Each one left out, and why: the module's "; not generated" lines.)
            const char* prefix = "; not generated";
            u64 n = strlen(prefix);
            for (u64 at = 0; at < module.len;) {
                const void* nl = memchr(module.data + at, '\n', module.len - at);
                u64 end = nl ? static_cast<u64>(static_cast<const char*>(nl) - module.data) : module.len;
                if (end - at >= n && memcmp(module.data + at, prefix, n) == 0) errf("jcc:   %.*s\n", static_cast<int>(end - at), module.data + at);
                at = end + 1;
            }
        }
        // (With keep_ir, the module is left for a look at what is missing.)
        if (settings.keep_ir) os_write_file(os_of(arena, concat(arena, cc.object, str_lit(".jcc.ll"))), bytes_of(module));
        // (What was left out may be wrong code: then the errors are what the user is told.)
        if (!str_eq(check, str_lit("off"))) {
            sema_check(sema, scratch);
            if (sema->error_count != 0) return leave_errors(arena, settings, cc, options.cwd, parser, sema);
        }
        return kCcIncomplete;
    }
    // Sema's checks, which generating code does not run. A file with an error goes to clang-cl, which gives it in
    // its own words; where we are wrong, it still builds. So does one with a warning that -Werror makes an error. Other
    // warnings are written here, once the object is.
    // (After the module: the checks fill in tables of their own, and the module is what a build without them gets.)
    Str warnings_text = {};
    if (!str_eq(check, str_lit("off"))) {
        sema_check(sema, scratch);
        const u64 checked_ns = since(&mark);
        if (settings.verbose) errf("jcc: %s: checked in %.1f ms, %u to report\n", cc.source.data, checked_ns / 1e6, sema->diags.count);
        // (What each is: clang-cl says it in its own words, or nothing where we are wrong.)
        for (u32 i = 0; settings.verbose && i < sema->diags.count && i < 20; ++i) {
            const SemaDiag& diag = sema->diags.data[i];
            Str file = {};
            u32 line = 0;
            // (What a macro writes is reported at the macro's use, as clang does.)
            if (diag.severity == static_cast<u8>(DiagSeverity::Error)) parse_token_error_place(parser, diag.tok, &file, &line);
            else parse_token_use(parser, diag.tok, &file, &line);
            errf("jcc:   %.*s(%u): %s\n", static_cast<int>(file.len), file.data, line, sema_diag_text(static_cast<DiagCode>(diag.code)));
        }
        prof->sema_ir_ns += checked_ns;
        if (sema->error_count != 0 || sema_warnings_as_errors(sema, cc.as_errors) != 0) return leave_errors(arena, settings, cc, options.cwd, parser, sema);
        warnings_text = sema_write_warnings(sema, arena, message_options(cc, options.cwd));
    }
    u64 emitted = mark;

    // Beside the object. Not in the temporary folder, even under UBA, which keeps a process's
    // temporary files to itself: the LLVM step, another process, would not find it there.
    Str ll = concat(arena, cc.object, str_lit(".jcc.ll"));
    OsStr ll_path = os_of(arena, ll);
    // (Our own backend reads the module in memory: a file only if LLVM needs one after all.)
    const bool to_llvm = settings.backend == kCcBackendAuto && (pp_macro_is_on(pp, "UE_BUILD_SHIPPING") || pp_macro_is_on(pp, "UE_BUILD_TEST"));
    const bool ours = settings.backend != kCcBackendLlvm && !to_llvm && share_index == nullptr;
    if (to_llvm && share_index == nullptr) leave_to_llvm(report);
    if (to_llvm && share_index != nullptr) {
        constexpr u64 line = sizeof(kLlvmLine) - 1;
        memcpy(push_array<char>(out_arena, line), kLlvmLine, line);  // (The module is the last thing in its arena.)
        module.len += line;
    }
    if ((!ours || settings.keep_ir) && !os_write_file(ll_path, bytes_of(module))) return kCcWriteFailed;
    Str depfile_text = cc.depfile.len ? dependency_rule(arena, cc.object, &session->tree) : Str{};
    Str includes_text = cc.show_includes ? included_files(arena, &session->tree, options.cwd, cc.source) : Str{};
    if (share_index != nullptr) {
        // The first half ends here: the module and its index, for the share step and the second.
        Str index = {reinterpret_cast<const char*>(share_index->base), arena_pos(share_index)};
        bool written = os_write_file(os_of(arena, concat(arena, cc.object, str_lit(".jcc.share"))), bytes_of(index));
        if (!written || (cc.depfile.len && !os_write_file(os_of(arena, cc.depfile), bytes_of(depfile_text)))) return kCcWriteFailed;
        os_write_stdout(bytes_of(includes_text));
        os_write_stderr(bytes_of(warnings_text));
        prof->write_ns = since(&mark);
        if (settings.verbose)
            errf("jcc: %s by our frontend, to its module: predefines %.1f ms, preprocess and parse%s %.1f ms, sema and IR %.1f ms\n", cc.source.data,
                 (predefined - started) / 1e6, front.from_image ? " from the image" : "", (parsed_at - predefined) / 1e6, (emitted - parsed_at) / 1e6);
        return 0;
    }
    // The LLVM step is another process, as large as this one again on a big file: give back what
    // the frontend holds first, so the two never need their memory at the same time. (A UBA agent
    // takes back the newest compile when the machine's committed memory passes 90%.)
    bool from_image = front.from_image;
    sema_destroy(sema);
    frontend_destroy(&front);
    arena_destroy(scratch);
    bool made = false;
    if (ours) {
        // (The module is the last thing in its arena: the zeros its reader wants go after it.)
        const char* zeros = push_array_zero<char>(out_arena, 16);
        UC_CHECK(zeros == module.data + module.len);
        prof->write_ns = since(&mark);
        i32 code = run_ours(arena, settings, cc, module, prof, report);
        mark = os_now_ns();
        made = code == 0;
        if (!made && (code != kCcBackendRefused || settings.backend == kCcBackendOursOnly)) return code;
        if (!made && !settings.keep_ir && !os_write_file(ll_path, bytes_of(module))) return kCcWriteFailed;
    }
    arena_destroy(out_arena);
    if (!made) {
        prof->write_ns += since(&mark);
        made = run_llvm(arena, settings, cc, ll);
        prof->llvm_ns = since(&mark);
    }
    if (!made) return kCcLlvmFailed;
    u64 done = mark;

    if (cc.depfile.len && !os_write_file(os_of(arena, cc.depfile), bytes_of(depfile_text))) return kCcWriteFailed;
    // (Only now: a compile that goes to clang-cl after all has clang-cl's list.)
    os_write_stdout(bytes_of(includes_text));
    os_write_stderr(bytes_of(warnings_text));
    // The .pch last: it says the object describes the header's classes (cc_args.h).
    if (creates_pch) {
        Str text = concat(arena, concat(arena, str_from_cstr(kCcPchMagic), cc.source), str_lit("\n"));
        if (image_written) {
            char line[40];  // plain-data-ok: snprintf fills it
            int n = snprintf(line, sizeof(line), "%s%016llx\n", kCcPchImageLine, static_cast<unsigned long long>(image_stamp));
            text = concat(arena, text, Str{line, static_cast<u64>(n)});
            // (Its arguments, for making the image again: cc_refresh_pch_image.)
            // (Visual Studio's projects have it in a response file that is gone after the compile, so what was in it.)
            for (Str a : pch_beside_header(arena, cc) ? raw : args) text = concat(arena, text, concat(arena, concat(arena, str_from_cstr(kCcPchArgLine), a), str_lit("\n")));
        }
        if (!os_write_file(os_of(arena, cc.pch), bytes_of(text))) return kCcWriteFailed;
    }
    if (settings.verbose)
        errf("jcc: %s by our frontend: predefines%s %.1f ms, preprocess and parse%s %.1f ms, sema and IR %.1f ms, %s %.1f ms\n", cc.source.data,
             image_written ? " and image" : "", (predefined - started) / 1e6, from_image ? " from the image" : "", (parsed_at - predefined) / 1e6,
             (emitted - parsed_at) / 1e6, prof->object_bytes ? "our backend" : "LLVM", (done - emitted) / 1e6);
    return 0;
}

i32 cc_compile(Arena* arena, const CcSettings& settings, Slice<Str> raw, CcBackendReport* report) {
    CcProfile prof = {};
    prof.started_ns = os_now_ns();
    i32 code = compile(arena, settings, raw, &prof, report);
    if (settings.profile && prof.object.len != 0) write_profile(arena, settings, prof, code);
    return code;
}

}  // namespace uc::jcc
