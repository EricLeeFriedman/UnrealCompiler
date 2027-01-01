#include "server/cc_args.h"
#include "sema/warnings.h"

#include "base/array.h"
#include "base/os.h"
#include "pp/pp.h"

#include <cstring>

namespace uc::jcc {

static bool is_space(char c) { return c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == '\v' || c == '\f'; }

static bool starts_with(Str s, const char* prefix) {
    u64 n = strlen(prefix);
    return s.len >= n && memcmp(s.data, prefix, n) == 0;
}

static bool is(Str s, const char* text) { return str_eq(s, str_from_cstr(text)); }

static Str after(Str s, u64 n) { return {s.data + n, s.len - n}; }

static char lower(char c) { return c >= 'A' && c <= 'Z' ? static_cast<char>(c - 'A' + 'a') : c; }

static bool ends_with_nocase(Str s, const char* suffix) {
    u64 n = strlen(suffix);
    if (s.len < n) return false;
    for (u64 i = 0; i < n; ++i)
        if (lower(s.data[s.len - n + i]) != lower(suffix[i])) return false;
    return true;
}

static bool starts_with_nocase(Str s, const char* prefix) {
    u64 n = strlen(prefix);
    if (s.len < n) return false;
    for (u64 i = 0; i < n; ++i)
        if (lower(s.data[i]) != lower(prefix[i])) return false;
    return true;
}

static Slice<Str> to_slice(const Array<Str>& a) { return {a.data, a.count}; }

Slice<Str> cc_split(Arena* arena, Str text) {
    // Each argument is written once into `out`, with a NUL after it; none is longer than its text.
    char* out = push_array<char>(arena, 2 * text.len + 2);
    u64 used = 0;
    u64 start = 0;
    Array<Str> args = {};
    args.init(arena);
    bool quoted = false;
    bool started = false;
    for (u64 i = 0; i < text.len;) {
        char c = text.data[i];
        if (c == '\\') {
            u64 j = i;
            while (j < text.len && text.data[j] == '\\') ++j;
            u64 count = j - i;
            if (j < text.len && text.data[j] == '"') {
                for (u64 k = 0; k < count / 2; ++k) out[used++] = '\\';
                if (count % 2) {
                    out[used++] = '"';
                    ++j;
                }
            } else {
                for (u64 k = 0; k < count; ++k) out[used++] = '\\';
            }
            i = j;
            started = true;
            continue;
        }
        if (c == '"') {
            quoted = !quoted;
            started = true;
        } else if (is_space(c) && !quoted) {
            if (started) {
                args.push({out + start, used - start});
                out[used++] = 0;
                start = used;
            }
            started = false;
        } else {
            out[used++] = c;
            started = true;
        }
        ++i;
    }
    if (started) {
        args.push({out + start, used - start});
        out[used++] = 0;
    }
    return to_slice(args);
}

Str cc_join(Arena* arena, Slice<Str> args) {
    u64 size = 1;
    for (Str a : args) size += 2 * a.len + 3;  // every character doubled at worst, quotes and a space
    char* out = push_array<char>(arena, size);
    u64 n = 0;
    for (Str a : args) {
        if (n) out[n++] = ' ';
        bool plain = a.len > 0;
        for (u64 i = 0; i < a.len && plain; ++i)
            if (is_space(a.data[i]) || a.data[i] == '"') plain = false;
        if (plain) {
            memcpy(out + n, a.data, a.len);
            n += a.len;
            continue;
        }
        out[n++] = '"';
        for (u64 i = 0;; ++i) {
            u64 slashes = 0;
            while (i < a.len && a.data[i] == '\\') {
                ++slashes;
                ++i;
            }
            if (i == a.len) {
                for (u64 k = 0; k < 2 * slashes; ++k) out[n++] = '\\';  // the closing quote must not be escaped
                break;
            }
            u64 count = a.data[i] == '"' ? 2 * slashes + 1 : slashes;
            for (u64 k = 0; k < count; ++k) out[n++] = '\\';
            out[n++] = a.data[i];
        }
        out[n++] = '"';
    }
    out[n] = 0;
    return {out, n};
}

Slice<Str> cc_args_from_native(Arena* arena, Bytes args) {
#ifdef _WIN32
    u32 chars = args.size ? static_cast<u32>(args.size / sizeof(wchar_t)) - 1 : 0;  // less the terminator
    const char* utf8 = os_to_utf8(arena, {reinterpret_cast<const wchar_t*>(args.data), chars});
    return cc_split(arena, str_from_cstr(utf8));
#else
    Array<Str> out = {};
    out.init(arena);
    const char* at = reinterpret_cast<const char*>(args.data);
    const char* end = at + args.size;
    while (at < end) {
        u64 len = strlen(at);
        out.push({at, len});
        at += len + 1;
    }
    return to_slice(out);
#endif
}

// A response file's text as UTF-8 without a byte order mark: MSBuild writes them in UTF-16 with one. A surrogate
// without its other half becomes U+FFFD.
static Str response_text(Arena* arena, Bytes bytes) {
    Str text = {reinterpret_cast<const char*>(bytes.data), bytes.size};
    if (text.len >= 3 && memcmp(text.data, "\xEF\xBB\xBF", 3) == 0) return after(text, 3);
    if (text.len < 2 || memcmp(text.data, "\xFF\xFE", 2) != 0) return text;
    const u64 units = bytes.size / 2;
    char* out = push_array<char>(arena, units * 3);
    u64 n = 0;
    auto unit = [&](u64 i) { return static_cast<u32>(bytes.data[2 * i] | bytes.data[2 * i + 1] << 8); };
    for (u64 i = 1; i < units; ++i) {
        u32 c = unit(i);
        if (c >= 0xD800 && c < 0xDC00 && i + 1 < units && unit(i + 1) >= 0xDC00 && unit(i + 1) < 0xE000) {
            c = 0x10000 + ((c - 0xD800) << 10) + (unit(i + 1) - 0xDC00);
            ++i;
        } else if (c >= 0xD800 && c < 0xE000) {
            c = 0xFFFD;
        }
        if (c < 0x80) {
            out[n++] = static_cast<char>(c);
        } else if (c < 0x800) {
            out[n++] = static_cast<char>(0xC0 | c >> 6);
            out[n++] = static_cast<char>(0x80 | (c & 0x3F));
        } else if (c < 0x10000) {
            out[n++] = static_cast<char>(0xE0 | c >> 12);
            out[n++] = static_cast<char>(0x80 | (c >> 6 & 0x3F));
            out[n++] = static_cast<char>(0x80 | (c & 0x3F));
        } else {
            out[n++] = static_cast<char>(0xF0 | c >> 18);
            out[n++] = static_cast<char>(0x80 | (c >> 12 & 0x3F));
            out[n++] = static_cast<char>(0x80 | (c >> 6 & 0x3F));
            out[n++] = static_cast<char>(0x80 | (c & 0x3F));
        }
    }
    return {out, n};
}

static bool expand_into(Arena* arena, Slice<Str> args, Array<Str>* out, Str* unreadable, u32 depth) {
    for (Str arg : args) {
        if (arg.len < 2 || arg.data[0] != '@') {
            out->push(arg);
            continue;
        }
        Str path = after(arg, 1);
        Bytes bytes = {};
        if (depth > 16 || !os_read_file(arena, os_from_utf8(arena, {reinterpret_cast<const u8*>(path.data), path.len}), &bytes)) {
            *unreadable = path;
            return false;
        }
        if (!expand_into(arena, cc_split(arena, response_text(arena, bytes)), out, unreadable, depth + 1)) return false;
    }
    return true;
}

bool cc_expand(Arena* arena, Slice<Str> args, Slice<Str>* out, Str* unreadable) {
    Array<Str> list = {};
    list.init(arena, static_cast<u32>(args.count) + 64);
    bool ok = expand_into(arena, args, &list, unreadable, 0);
    *out = to_slice(list);
    return ok;
}

// clang_args.preprocess_only: what belongs to code generation, outputs and precompiled headers.
static bool dropped(Slice<Str> args, u64* i) {
    Str a = args[*i];
    if (is(a, "/c") || is(a, "-c") || is(a, "/Brepro") || is(a, "/nologo") || is(a, "/showIncludes") || is(a, "-showIncludes")) return true;
    static const char* const kPrefixes[] = {"/Fo", "-Fo", "/Fp", "-Fp", "/Yu", "-Yu", "/Yc", "-Yc", "/Yl", "-Yl", "/Fd", "-Fd", "/clang:-MF", "-clang:-MF", "/clang:-MT", "-clang:-MT"};
    for (const char* p : kPrefixes)
        if (starts_with(a, p)) return true;
    if (is(a, "/clang:-MD") || is(a, "-clang:-MD") || is(a, "/clang:-MMD") || is(a, "-clang:-MMD") || is(a, "/clang:-fpch-debuginfo") ||
        is(a, "-clang:-fpch-debuginfo"))
        return true;
    if (is(a, "-Xclang") && *i + 1 < args.count) {
        Str next = args[*i + 1];
        if (is(next, "-fno-pch-timestamp") || is(next, "-fvalidate-ast-input-files-content") || is(next, "-gcodeview-ghash")) {
            ++*i;
            return true;
        }
    }
    return starts_with_nocase(a, "/sourcedependencies");
}

static Str trim(Str s) {
    while (s.len && is_space(s.data[0])) s = after(s, 1);
    while (s.len && is_space(s.data[s.len - 1])) --s.len;
    return s;
}

static Str join(Arena* arena, Str a, const char* b) {
    u64 n = strlen(b);
    char* out = push_array<char>(arena, a.len + n + 1);
    memcpy(out, a.data, a.len);
    memcpy(out + a.len, b, n + 1);
    return {out, a.len + n};
}

static void cc_warning_flag(CcCompile* cc, Str given) {
    char buffer[80];  // plain-data-ok: sema_apply_error_flag fills what it uses
    const Str flag = sema_apply_error_flag(&cc->as_errors, given, buffer);
    sema_apply_warning_flag(&cc->warnings, flag);
}

// The options about how messages are written; the last of each kind counts.
static void cc_message_flag(CcCompile* cc, Str a) {
    if (a.len < 3 || (a.data[0] != '/' && a.data[0] != '-')) return;
    const Str flag = after(a, 1);
    if (is(flag, "WX")) cc->as_errors.all = true;
    else if (is(flag, "WX-")) cc->as_errors.all = false;
    else if (is(flag, "FC") || is(flag, "fdiagnostics-absolute-paths")) cc->absolute_paths = true;
    else if (is(flag, "fcaret-diagnostics")) cc->no_source_line = false;
    else if (is(flag, "fno-caret-diagnostics")) cc->no_source_line = true;
    else if (is(flag, "fshow-column")) cc->no_column = false;
    else if (is(flag, "fno-show-column")) cc->no_column = true;
    else if (is(flag, "fdiagnostics-show-option")) cc->no_flag_names = false;
    else if (is(flag, "fno-diagnostics-show-option")) cc->no_flag_names = true;
    else if (is(flag, "fcolor-diagnostics") || is(flag, "fdiagnostics-color") || is(flag, "fdiagnostics-color=always")) cc->color = true;
    else if (is(flag, "fno-color-diagnostics") || is(flag, "fno-diagnostics-color") || is(flag, "fdiagnostics-color=never")) cc->color = false;
    else if (starts_with(flag, "diagnostics:")) {
        cc->no_source_line = !is(flag, "diagnostics:caret");
        cc->no_column = is(flag, "diagnostics:classic");
    }
}

// The object that /Fo<value> names for `source`, as clang-cl reads it: a value that ends in a separator is a
// folder, where the object has the source's name; a name without an extension gets .obj.
static Str object_path(Arena* arena, Str value, Str source) {
    if (value.len == 0) return value;
    u8 last = static_cast<u8>(value.data[value.len - 1]);
    if (last == '/' || last == '\\') {
        u64 name = source.len;
        while (name && source.data[name - 1] != '/' && source.data[name - 1] != '\\' && source.data[name - 1] != ':') --name;
        u64 end = source.len;
        for (u64 i = source.len; i > name + 1; --i) {
            if (source.data[i - 1] != '.') continue;
            end = i - 1;
            break;
        }
        Str stem = {source.data + name, end - name};
        char* out = push_array<char>(arena, value.len + stem.len + 5);
        memcpy(out, value.data, value.len);
        memcpy(out + value.len, stem.data, stem.len);
        memcpy(out + value.len + stem.len, ".obj", 5);
        return {out, value.len + stem.len + 4};
    }
    for (u64 i = value.len; i && value.data[i - 1] != '/' && value.data[i - 1] != '\\'; --i)
        if (value.data[i - 1] == '.') return value;
    return join(arena, value, ".obj");
}

// /std:c++23, which newer MSBuild writes, is no name clang-cl knows: it warns and compiles as C++14.
static Str known_std(Str arg) {
    return is(arg, "/std:c++23") || is(arg, "-std:c++23") ? str_lit("/std:c++23preview") : arg;
}

CcCompile cc_read(Arena* arena, Slice<Str> args) {
    CcCompile cc = {};
    cc.warnings = sema_default_warnings();
    bool compile_only = false;
    bool creates_pch = false;
    bool uses_pch = false;
    Str pch = {};
    bool as_c = false;    // /TC: every source is C
    bool as_cpp = false;  // /TP: every source is C++
    bool small_or_fast = false;  // /O1 or /O2, which have /Gy in them
    i32 function_sections = -1;  // /Gy or /Gy-, if there is one
    const char* other = nullptr;  // something besides compiling to an object
    for (Str a : args) {
        if (is(a, "/c") || is(a, "-c")) compile_only = true;
        else if (is(a, "/Od") || is(a, "-Od")) {
            cc.no_optimize = true;
            small_or_fast = false;
        }
        else if (starts_with(a, "/O") || starts_with(a, "-O")) {
            cc.no_optimize = false;
            if (is(after(a, 2), "1") || is(after(a, 2), "2")) small_or_fast = true;
        } else if (is(a, "/Gy") || is(a, "-Gy")) function_sections = 1;
        else if (is(a, "/Gy-") || is(a, "-Gy-")) function_sections = 0;
        else if (is(a, "/Gw") || is(a, "-Gw")) cc.data_sections = true;
        else if (is(a, "/Gw-") || is(a, "-Gw-")) cc.data_sections = false;
        else if (starts_with(a, "/Fo") || starts_with(a, "-Fo")) cc.object = after(a, 3);
        else if (starts_with(a, "/Yc") || starts_with(a, "-Yc")) {
            creates_pch = true;
            cc.pch_header = after(a, 3);
        } else if (starts_with(a, "/Yu") || starts_with(a, "-Yu")) {
            uses_pch = true;
            if (!creates_pch) cc.pch_header = after(a, 3);
        } else if (starts_with(a, "/Fp") || starts_with(a, "-Fp")) pch = after(a, 3);
        else if (starts_with(a, "/clang:-MF") || starts_with(a, "-clang:-MF")) cc.depfile = after(a, strlen("/clang:-MF"));
        else if (is(a, "/showIncludes") || is(a, "-showIncludes")) cc.show_includes = true;
        else if (is(a, "/E") || is(a, "-E") || is(a, "/EP") || is(a, "-EP") || is(a, "/P") || is(a, "-P") || is(a, "/Zs") ||
                 is(a, "-fsyntax-only"))
            other = "preprocesses or checks only";
        else if (starts_with(a, "/FA") || starts_with(a, "-FA") || starts_with(a, "/Fa") || starts_with(a, "-Fa") || starts_with(a, "/Fi") ||
                 starts_with(a, "-Fi") || starts_with_nocase(a, "/showIncludes") || starts_with_nocase(a, "-showIncludes"))
            other = "writes a listing";
        else if (is(a, "/TC") || is(a, "-TC")) as_c = true;
        else if (is(a, "/TP") || is(a, "-TP")) as_cpp = true;
        else if (a.len >= 3 && (a.data[0] == '/' || a.data[0] == '-') && a.data[1] == 'T' && (a.data[2] == 'c' || a.data[2] == 'p'))
            other = "names its source with /Tc or /Tp";
        else if (is(a, "/analyze-") || is(a, "-analyze-")) continue;
        else if (starts_with(a, "/analyze") || starts_with(a, "-analyze") || starts_with(a, "--analyze"))
            other = "analyses";
    }

    // compare_with_clang.split_job on the arguments preprocess_only keeps.
    Array<Str> includes = {}, systems = {}, forced = {}, rest = {}, flat = {};
    includes.init(arena);
    systems.init(arena);
    forced.init(arena);
    rest.init(arena);
    flat.init(arena, static_cast<u32>(args.count));
    for (u64 i = 0; i < args.count; ++i)
        if (!dropped(args, &i)) flat.push(known_std(args[i]));
    u32 sources = 0;
    bool only_sources = false;  // after "--", which CMake puts before the source
    struct Prefix {
        const char* text;
        Array<Str>* target;
    };
    const Prefix prefixes[] = {{"/imsvc", &systems}, {"-imsvc", &systems}, {"/external:I", &systems}, {"-isystem", &systems},
                               {"/FI", &forced},     {"-FI", &forced},     {"/I", &includes},          {"-I", &includes}};
    for (u32 i = 0; i < flat.count; ++i) {
        Str a = flat[i];
        if (only_sources || is(a, "--")) {
            if (only_sources && sources++ == 0) cc.source = a;
            only_sources = true;
            continue;
        }
        bool taken = false;
        for (const Prefix& p : prefixes) {
            if (!starts_with(a, p.text)) continue;
            Str value = after(a, strlen(p.text));
            if (value.len == 0 && i + 1 < flat.count) value = flat[++i];
            p.target->push(trim(value));
            taken = true;
            break;
        }
        if (taken) continue;
        // (The name of a macro may be an argument of its own, as MSBuild writes it.)
        if ((is(a, "/D") || is(a, "-D") || is(a, "/U") || is(a, "-U")) && i + 1 < flat.count) {
            rest.push(join(arena, a, push_str(arena, flat[++i]).data));
            continue;
        }
        if ((is(a, "-Xclang") || is(a, "-vctoolsdir") || is(a, "-resource-dir")) && i + 1 < flat.count) {
            rest.push(a);
            rest.push(flat[++i]);
        } else if (a.len && a.data[0] != '/' && a.data[0] != '-' && cc.source.len == 0) {
            cc.source = a;
            ++sources;
        } else {
            if (a.len && a.data[0] != '/' && a.data[0] != '-') ++sources;
            rest.push(a);
        }
    }
    // clang searches its own headers (stddef.h, the intrinsics) before the system directories.
    for (Str a : rest) {
        if (!starts_with(a, "-resource-dir=")) continue;
#ifdef _WIN32
        Str dir = join(arena, after(a, strlen("-resource-dir=")), "\\include");
#else
        Str dir = join(arena, after(a, strlen("-resource-dir=")), "/include");
#endif
        systems.push(dir);
        for (u32 k = systems.count - 1; k > 0; --k) systems[k] = systems[k - 1];
        systems[0] = dir;
    }
    // write_job's /Zp, and runtime_libraries.
    const char* runtime = "libcmt";
    bool no_default_libs = false;
    bool quiet = false;  // (clang: "/W0" and "-w" silence every warning, wherever they stand)
    for (Str a : flat) {
        if (starts_with(a, "/Zp") || starts_with(a, "-Zp")) {
            Str digits = after(a, 3);
            u32 n = 0;
            bool number = digits.len > 0;
            for (u64 k = 0; k < digits.len; ++k) {
                if (digits.data[k] < '0' || digits.data[k] > '9') number = false;
                else n = n * 10 + static_cast<u32>(digits.data[k] - '0');
            }
            cc.pack = number ? n : 1;
        }
        if (a.len > 2 && a.data[0] == '-' && a.data[1] == 'W') cc_warning_flag(&cc, a);
        // (clang-cl's levels: /W1 to /W3 are -Wall, /W4 adds -Wextra, /Wall is -Weverything.)
        if (is(a, "/W1") || is(a, "-W1") || is(a, "/W2") || is(a, "-W2") || is(a, "/W3") || is(a, "-W3")) cc_warning_flag(&cc, str_lit("-Wall"));
        // (The last of them counts.)
        if (is(a, "/permissive-") || is(a, "-permissive-") || is(a, "/Zc:twoPhase") || is(a, "-Zc:twoPhase") ||
            is(a, "-fno-delayed-template-parsing"))
            cc.templates = kTemplatesAtOnce;
        if (is(a, "/permissive") || is(a, "-permissive") || is(a, "/Zc:twoPhase-") || is(a, "-Zc:twoPhase-") || is(a, "-fdelayed-template-parsing"))
            cc.templates = kTemplatesAtEnd;
        if (is(a, "/W4") || is(a, "-W4")) {
            cc_warning_flag(&cc, str_lit("-Wall"));
            cc_warning_flag(&cc, str_lit("-Wextra"));
        }
        if (starts_with(a, "/wd") || starts_with(a, "-wd")) {
            const Str name = sema_msvc_warning(after(a, 3));
            if (name.len != 0) cc_warning_flag(&cc, join(arena, str_lit("-Wno-"), name.data));
        }
        if (is(a, "/Wall")) cc_warning_flag(&cc, str_lit("-Weverything"));
        cc_message_flag(&cc, a);
        quiet = quiet || is(a, "/W0") || is(a, "-W0") || is(a, "/w") || is(a, "-w");
        if (a.len < 2 || (a.data[0] != '/' && a.data[0] != '-')) continue;
        Str flag = after(a, 1);
        if (is(flag, "Zl")) no_default_libs = true;
        else if (is(flag, "MD")) runtime = "msvcrt";
        else if (is(flag, "MDd")) runtime = "msvcrtd";
        else if (is(flag, "MT")) runtime = "libcmt";
        else if (is(flag, "MTd")) runtime = "libcmtd";
        else if (is(flag, "vd0") || is(flag, "vd1") || is(flag, "vd2")) cc.vtordisp = static_cast<u32>(flag.data[2] - '0') + 1;
    }
    if (quiet) {
        cc.warnings = WarningSet{};
    }
    if (!no_default_libs) {
        Str* libs = push_array<Str>(arena, 2);
        libs[0] = str_from_cstr(runtime);
        libs[1] = str_lit("oldnames");
        cc.default_libs = {libs, 2};
    }
    cc.include_dirs = to_slice(includes);
    cc.system_dirs = to_slice(systems);
    cc.forced_includes = to_slice(forced);
    cc.rest = to_slice(rest);

    // ("-w" silences C's errors that are warnings turned into errors, too.)
    if (quiet && (as_c || ends_with_nocase(cc.source, ".c"))) cc.warnings.words[1] = kMoreErrorsOff;

    if (sources == 1) cc.object = object_path(arena, cc.object, cc.source);

    // (The last of /TC and /TP counts, as for clang-cl; with neither, the file's extension.)
    bool c_file = ends_with_nocase(cc.source, ".c");
    cc.lang_c = as_c || (c_file && !as_cpp);
    if (as_c && as_cpp) {
        for (Str a : args) {
            if (is(a, "/TC") || is(a, "-TC")) cc.lang_c = true;
            else if (is(a, "/TP") || is(a, "-TP")) cc.lang_c = false;
        }
    }
    // (A file is C++ by its extension as clang-cl reads it, ".cpp", ".cc", ".cxx", ".cp" or
    // ".c++"; or whatever its extension, with /TP or /TC.)
    bool cpp_file = ends_with_nocase(cc.source, ".cpp") || ends_with_nocase(cc.source, ".cc") || ends_with_nocase(cc.source, ".cxx") ||
                    ends_with_nocase(cc.source, ".cp") || ends_with_nocase(cc.source, ".c++");
    if (sources != 1) cc.not_ours = "does not name one source file";
    else if (!cpp_file && !c_file && !as_c && !as_cpp) cc.not_ours = "is not a C++ or C file";
    else if (creates_pch && cc.lang_c) cc.not_ours = "creates a precompiled header of C";
    else if (creates_pch && pch.len == 0) cc.not_ours = "creates a precompiled header that /Fp does not name";
    else if (!compile_only) cc.not_ours = "does not stop at an object (/c)";
    else if (!ends_with_nocase(cc.object, ".obj")) cc.not_ours = "names no .obj file with /Fo";
    else if (other) cc.not_ours = other;
    if (creates_pch) cc.pch = pch;
    else if (uses_pch) cc.pch_used = pch;
    cc.function_sections = function_sections >= 0 ? function_sections != 0 : small_or_fast;
    return cc;
}

static bool same_dir(Str a, Str b) {
    if (a.len != b.len) return false;
    for (u64 i = 0; i < a.len; ++i) {
        char x = a.data[i] == '\\' ? '/' : lower(a.data[i]);
        char y = b.data[i] == '\\' ? '/' : lower(b.data[i]);
        if (x != y) return false;
    }
    return true;
}

static void push_new_dir(Array<Str>* dirs, Str dir) {
    dir = trim(dir);
    if (dir.len == 0) return;
    for (Str d : *dirs)
        if (same_dir(d, dir)) return;
    dirs->push(dir);
}

Slice<Str> cc_system_dirs(Arena* arena, const CcCompile& cc, Str resource_include, Str env_include, Str env_external) {
    bool named_resource = false;
    bool no_env = false;
    for (Str a : cc.rest) {
        if (starts_with(a, "-resource-dir")) named_resource = true;
        else if (is(a, "/X") || is(a, "-X")) no_env = true;
    }
    Array<Str> dirs = {};
    dirs.init(arena, static_cast<u32>(cc.system_dirs.count) + 16);
    if (!named_resource) push_new_dir(&dirs, resource_include);
    for (Str d : cc.system_dirs) dirs.push(d);
    if (!no_env) {
        const Str lists[] = {env_include, env_external};
        for (Str list : lists) {
            u64 start = 0;
            for (u64 i = 0; i <= list.len; ++i) {
                if (i < list.len && list.data[i] != ';') continue;
                push_new_dir(&dirs, {list.data + start, i - start});
                start = i + 1;
            }
        }
    }
    return to_slice(dirs);
}

static Str with_pch_suffix(Arena* arena, Str path) { return join(arena, path, ".pch"); }

bool cc_pch_is_ours(Arena* arena, Str path) {
    Temp temp = temp_begin(arena);
    // (Only its start: a clang PCH is hundreds of megabytes.)
    char head[sizeof(kCcPchMagic) - 1] = {};
    bool ours = os_read_file_head(push_str(arena, path).data, head, sizeof(head)) == sizeof(head) && memcmp(head, kCcPchMagic, sizeof(head)) == 0;
    temp_end(temp);
    return ours;
}

u64 cc_pch_image_stamp(Arena* arena, Str path) {
    Temp temp = temp_begin(arena);
    char head[4096];  // plain-data-ok: only the bytes read are looked at
    u64 got = os_read_file_head(push_str(arena, path).data, head, sizeof(head));
    temp_end(temp);
    u64 magic = sizeof(kCcPchMagic) - 1;
    if (got < magic || memcmp(head, kCcPchMagic, magic) != 0) return 0;
    // (After the header's line.)
    u64 at = magic;
    while (at < got && head[at] != '\n') ++at;
    u64 line = sizeof(kCcPchImageLine) - 1;
    if (got < at + 1 + line + 16 || memcmp(head + at + 1, kCcPchImageLine, line) != 0) return 0;
    u64 stamp = 0;
    for (u64 i = at + 1 + line, end = i + 16; i < end; ++i) {
        char c = head[i];
        u64 digit = c >= '0' && c <= '9' ? u64(c - '0') : c >= 'a' && c <= 'f' ? u64(c - 'a' + 10) : 16;
        if (digit == 16) return 0;
        stamp = stamp << 4 | digit;
    }
    return stamp;
}

Slice<Str> cc_pch_creator_args(Arena* arena, Str path) {
    Bytes bytes = {};
    if (!os_read_file(arena, os_from_utf8(arena, {reinterpret_cast<const u8*>(path.data), path.len}), &bytes)) return {};
    Str text = {reinterpret_cast<const char*>(bytes.data), bytes.size};
    u64 magic = sizeof(kCcPchMagic) - 1;
    if (text.len < magic || memcmp(text.data, kCcPchMagic, magic) != 0) return {};
    Array<Str> args = {};
    args.init(arena, 4);
    for (u64 at = magic; at < text.len;) {
        u64 end = at;
        while (end < text.len && text.data[end] != '\n') ++end;
        Str line = {text.data + at, end - at};
        if (starts_with(line, kCcPchArgLine)) args.push(push_str(arena, after(line, sizeof(kCcPchArgLine) - 1)));
        at = end + 1;
    }
    if (args.count != 0) return to_slice(args);
    Str pch = str_lit(".pch");
    if (path.len <= pch.len || !ends_with_nocase(path, ".pch")) return {};
    Str rsp = join(arena, Str{path.data, path.len - pch.len}, ".obj.rsp");
    if (!os_file_exists(os_from_utf8(arena, {reinterpret_cast<const u8*>(rsp.data), rsp.len}))) return {};
    args.push(join(arena, str_lit("@"), rsp.data));
    return to_slice(args);
}

// The value of a forced include at args[*i] (/FI<x>, -FI<x>, or /FI <x>), stepping past a
// separate value; false if it is not one.
static bool forced_include(Slice<Str> args, u64* i, Str* value) {
    Str a = args[*i];
    if (!starts_with(a, "/FI") && !starts_with(a, "-FI")) return false;
    *value = after(a, 3);
    if (value->len == 0 && *i + 1 < args.count) *value = args[++*i];
    *value = trim(*value);
    return true;
}

bool cc_for_clang_cl(Arena* arena, Slice<Str> args, Slice<Str>* out) {
    bool any = false;         // a .pch of ours
    bool renames_std = false;
    bool creates_pch = false;
    Str pch = {};
    for (u64 i = 0; i < args.count; ++i) {
        Str value = {};
        renames_std |= known_std(args[i]).data != args[i].data;
        if (starts_with(args[i], "/Yc") || starts_with(args[i], "-Yc")) creates_pch = true;
        else if (starts_with(args[i], "/Fp") || starts_with(args[i], "-Fp")) pch = after(args[i], 3);
        else if (forced_include(args, &i, &value) && !any) any = cc_pch_is_ours(arena, with_pch_suffix(arena, value));
    }
    any |= !creates_pch && pch.len != 0 && cc_pch_is_ours(arena, pch);
    if (!any && !renames_std) return false;
    Array<Str> list = {};
    list.init(arena, static_cast<u32>(args.count) + 16);
    for (u64 i = 0; i < args.count; ++i) {
        Str a = known_std(args[i]);
        Str value = {};
        if (!any) {
            list.push(a);
        } else if (forced_include(args, &i, &value)) {
            list.push(str_lit("-Xclang"));
            list.push(str_lit("-include"));
            list.push(str_lit("-Xclang"));
            list.push(value);
        } else if (!creates_pch && (starts_with(a, "/Yu") || starts_with(a, "-Yu") || starts_with(a, "/Fp") || starts_with(a, "-Fp"))) {
            continue;
        } else {
            list.push(a);
        }
    }
    *out = to_slice(list);
    return true;
}

}  // namespace uc::jcc
