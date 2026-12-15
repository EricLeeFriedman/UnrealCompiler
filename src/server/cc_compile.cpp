#include "server/cc_compile.h"

#include "base/array.h"
#include "base/hash.h"
#include "ir/ir.h"
#include "parse/parse.h"
#include "pp/pp.h"
#include "sema/sema.h"
#include "server/client.h"

#include <cstring>

namespace uc::ucc {

const char* const kCcBackendFlags[7] = {"--target=x86_64-pc-windows-msvc", "-msse4.2", "-w", "-O2", "-ffunction-sections", "-fdata-sections",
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
        default: return "the frontend crashed";
    }
}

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
static Str clang_include_dir(Arena* arena, OsStr real_compiler, Str predefined) {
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
    Str path = utf8_of(arena, real_compiler);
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

i32 cc_compile(Arena* arena, const CcSettings& settings, Slice<Str> raw) {
    u64 started = os_now_ns();
    Slice<Str> args = {};
    Str unreadable = {};
    if (!cc_expand(arena, raw, &args, &unreadable)) return kCcSetupFailed;
    CcCompile cc = cc_read(arena, args);
    if (cc.not_ours) return kCcNotOurs;
    Str cwd = utf8_of(arena, os_cwd(arena));

    PpOptions options = {};
    options.cwd = cwd;
    options.main_file = push_str(arena, cc.source);
    options.include_dirs = copies(arena, cc.include_dirs);
    options.forced_includes = copies(arena, cc.forced_includes);
    if (!predefines(arena, settings, cwd, cc.rest, cc.lang_c, &options.predefines)) return kCcNoPredefines;
    Str resource_include = clang_include_dir(arena, settings.real_compiler, options.predefines);
    options.system_dirs = copies(arena, cc_system_dirs(arena, cc, resource_include, utf8_of(arena, os_getenv(arena, "INCLUDE")),
                                                       utf8_of(arena, os_getenv(arena, "EXTERNAL_INCLUDE"))));
    options.lang_c = cc.lang_c;
    date_and_time(arena, &options.date, &options.time);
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
    options.prefix_only = pch_prefix;
    options.prefix_includes = pch_prefix ? 1 : 0;
    u64 predefined = os_now_ns();

    // The frontend, set up as tools/ucc-frontend sets it up for one job.
    Arena* keyword_arena = push_struct_zero<Arena>(arena);
    Arena* out_arena = push_struct_zero<Arena>(arena);
    Arena* scratch = push_struct_zero<Arena>(arena);
    PpSession* session = push_struct_zero<PpSession>(arena);
    Pp* pp = push_struct_zero<Pp>(arena);
    Parser* parser = push_struct_zero<Parser>(arena);
    KeywordTable* keywords = push_struct_zero<KeywordTable>(arena);
    Sema* sema = push_struct_zero<Sema>(arena);
    if (!pp_session_init(session) || !pp_init(pp, session) || !arena_init(keyword_arena, {.reserve_size = megabytes(64), .name = "ucc keywords"}) ||
        !arena_init(out_arena, {.reserve_size = gigabytes(4), .name = "ucc module"}) ||
        !arena_init(scratch, {.reserve_size = gigabytes(4), .name = "ucc scratch"}))
        return kCcSetupFailed;
    keyword_table_init(keywords, session, keyword_arena);
    if (!parser_init(parser, keywords) || !sema_init(sema)) return kCcSetupFailed;
    if (!pp_begin(pp, options)) return kCcErrors;
    pp_run(pp);
    parser_begin(parser, pp);
    bool parsed = parse_translation_unit_tokens(parser);
    u32 prefix_decls = 0;
    if (pch_prefix && parsed && pp->error_count == 0 && parser->error_count == 0) {
        // (Then the rest, as tools/ucc-frontend goes on from a precompiled prefix.)
        prefix_decls = parser->decls.count;
        options.prefix_only = false;
        if (!pp_enter_main(pp, options)) return kCcErrors;
        pp_run(pp);
        parser_append(parser);
        parsed = parse_translation_unit_tokens(parser);
    }
    if (!parsed || pp->error_count != 0 || parser->error_count != 0) {
        if (settings.verbose) errf("ucc: %s: %u errors in our frontend\n", cc.source.data, pp->error_count + parser->error_count);
        return kCcErrors;
    }
    u64 parsed_at = os_now_ns();
    SemaOptions sema_options = {};
    sema_options.default_pack = cc.pack;
    sema_options.mark_defaulted_values = 1;
    sema_begin(sema, parser, sema_options);
    IrOptions ir_options = {};
    ir_options.no_debug_info = !settings.debug_info;
    ir_options.prefix_types = prefix_decls;
    if (creates_pch) {
        ir_options.prefix_decls = parser->decls.count;
        ir_options.pch_object = true;
    }
    ir_options.default_libs = cc.default_libs;
    IrStats stats = {};
    Str module = ir_emit_module(sema, out_arena, scratch, &stats, ir_options);
    if (has_line_starting(module, "; not generated")) {
        if (settings.verbose) {
            errf("ucc: %s: %u of %u functions generated\n", cc.source.data, stats.generated, stats.functions);
            // (Each one left out, and why: the module's "; not generated" lines.)
            const char* prefix = "; not generated";
            u64 n = strlen(prefix);
            for (u64 at = 0; at < module.len;) {
                const void* nl = memchr(module.data + at, '\n', module.len - at);
                u64 end = nl ? static_cast<u64>(static_cast<const char*>(nl) - module.data) : module.len;
                if (end - at >= n && memcmp(module.data + at, prefix, n) == 0) errf("ucc:   %.*s\n", static_cast<int>(end - at), module.data + at);
                at = end + 1;
            }
        }
        // (With keep_ir, the module is left for a look at what is missing.)
        if (settings.keep_ir) os_write_file(os_of(arena, concat(arena, cc.object, str_lit(".ucc.ll"))), bytes_of(module));
        return kCcIncomplete;
    }
    u64 emitted = os_now_ns();

    // Beside the object. Not in the temporary folder, even under UBA, which keeps a process's
    // temporary files to itself: the LLVM step, another process, would not find it there.
    Str ll = concat(arena, cc.object, str_lit(".ucc.ll"));
    OsStr ll_path = os_of(arena, ll);
    if (!os_write_file(ll_path, bytes_of(module))) return kCcWriteFailed;
    Str depfile_text = cc.depfile.len ? dependency_rule(arena, cc.object, &session->tree) : Str{};
    // The LLVM step is another process, as large as this one again on a big file: give back what
    // the frontend holds first, so the two never need their memory at the same time. (A UBA agent
    // takes back the newest compile when the machine's committed memory passes 90%.)
    sema_destroy(sema);
    parser_destroy(parser);
    pp_destroy(pp);
    pp_session_destroy(session);
    arena_destroy(scratch);
    arena_destroy(out_arena);
    arena_destroy(keyword_arena);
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
    if (!settings.keep_ir) os_delete_file(ll_path);
    if (!llvm.spawned || llvm.exit_code != 0 || !os_file_exists(os_of(arena, cc.object))) return kCcLlvmFailed;
    u64 done = os_now_ns();

    if (cc.depfile.len && !os_write_file(os_of(arena, cc.depfile), bytes_of(depfile_text))) return kCcWriteFailed;
    // The .pch last: it says the object describes the header's classes (cc_args.h).
    if (creates_pch) {
        Str text = concat(arena, concat(arena, str_from_cstr(kCcPchMagic), cc.source), str_lit("\n"));
        if (!os_write_file(os_of(arena, cc.pch), bytes_of(text))) return kCcWriteFailed;
    }
    if (settings.verbose)
        errf("ucc: %s by our frontend: predefines %.1f ms, preprocess and parse %.1f ms, sema and IR %.1f ms, LLVM %.1f ms\n", cc.source.data,
             (predefined - started) / 1e6, (parsed_at - predefined) / 1e6, (emitted - parsed_at) / 1e6, (done - emitted) / 1e6);
    return 0;
}

}  // namespace uc::ucc
