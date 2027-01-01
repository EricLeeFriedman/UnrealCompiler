// Unit tests for the config parser and the argument reader. Any platform.
#include "sema/warnings.h"
#include "base/arena.h"
#include "server/args.h"
#include "server/cc_args.h"
#include "server/config.h"

#include <cstdio>
#include <cstring>
#include <initializer_list>

using namespace uc;
using namespace uc::jcc;

static int g_failures;
#define CHECK(x)                                                    \
    do {                                                            \
        if (!(x)) {                                                 \
            printf("FAILED %s:%d: %s\n", __FILE__, __LINE__, #x); \
            ++g_failures;                                           \
        }                                                           \
    } while (0)

static Bytes raw(const char* s) { return {reinterpret_cast<const u8*>(s), strlen(s)}; }
static bool same(Bytes a, Bytes b) { return a.size == b.size && (a.size == 0 || !memcmp(a.data, b.data, a.size)); }
static bool same(Bytes a, const char* text) { return same(a, raw(text)); }

static void test_config() {
    Config c = parse_config(raw("\xEF\xBB\xBF# comment\r\n"
                                "real_compiler = C:\\Program Files\\LLVM\\bin\\clang-cl.exe\r\n"
                                "\r\n"
                                "  cache_dir=D:\\x\\a=b  \n"
                                "pch_debug_info = 1\n"
                                "future_key = ignored\n"));
    CHECK(c.error_line == 0);
    CHECK(same(c.real_compiler, "C:\\Program Files\\LLVM\\bin\\clang-cl.exe"));
    CHECK(same(c.cache_dir, "D:\\x\\a=b"));  // only the first '=' splits
    CHECK(c.pch_debug_info == 1);

    c = parse_config(raw(""));
    CHECK(c.error_line == 0 && c.real_compiler.size == 0 && c.pch_debug_info == 0);

    c = parse_config(raw("pch_debug_info = yes\n"));
    CHECK(c.error_line == 1 && c.pch_debug_info == 0);

    c = parse_config(raw("real_compiler = a\nthis line has no equals sign\nclang = b"));
    CHECK(c.error_line == 2);
    CHECK(same(c.real_compiler, "a") && same(c.clang, "b"));  // no trailing newline needed

    c = parse_config(raw("= value\n"));
    CHECK(c.error_line == 1);

    c = parse_config(raw("frontend = 1\nclang = C:\\LLVM\\bin\\clang.exe\ncache_dir = D:\\c\nfrontend_log = D:\\f.log\n"
                         "frontend_timeout_s = 30\nfrontend_debug_info = 1\n"));
    CHECK(c.error_line == 0 && c.frontend == 1 && c.frontend_timeout_s == 30 && c.frontend_debug_info == 1);
    CHECK(same(c.clang, "C:\\LLVM\\bin\\clang.exe") && same(c.cache_dir, "D:\\c") && same(c.frontend_log, "D:\\f.log"));
    c = parse_config(raw("frontend = on\n"));
    CHECK(c.error_line == 1 && c.frontend == 0);
}

// Arguments in the form the shim captures them on this platform.
static Bytes make_args(Arena* arena, std::initializer_list<const char*> list) {
    u64 total = 0;
    for (const char* s : list) total += strlen(s) + 1;
    os_char* out = push_array<os_char>(arena, total + 1);
    os_char* at = out;
    for (const char* s : list) {
#ifdef _WIN32
        if (at != out) *at++ = L' ';
#endif
        for (; *s; ++s) *at++ = static_cast<os_char>(*s);
#ifndef _WIN32
        *at++ = 0;
#endif
    }
#ifdef _WIN32
    *at++ = 0;
#endif
    return {reinterpret_cast<const u8*>(out), static_cast<u64>(at - out) * kOsCharSize};
}

static void write_file(const char* path, const char* text) {
    FILE* f = fopen(path, "wb");
    CHECK(f != nullptr);
    if (!f) return;
    fwrite(text, 1, strlen(text), f);
    fclose(f);
}

static void test_args(Arena* arena) {
    CHECK(!args_create_pch(arena, {}));
    CHECK(!args_create_pch(arena, make_args(arena, {})));
    CHECK(!args_create_pch(arena, make_args(arena, {"/c", "a.cpp", "/Yupch.h", "/DX=/Yc", "/Y-"})));
    CHECK(args_create_pch(arena, make_args(arena, {"/c", "a.cpp", "/Ycpch.h"})));
    CHECK(args_create_pch(arena, make_args(arena, {"-Ycpch.h", "/c"})));
    CHECK(args_create_pch(arena, make_args(arena, {"/Yc"})));
#ifdef _WIN32
    CHECK(args_create_pch(arena, make_args(arena, {"/c", "\"/Ycdir with space/pch.h\""})));
    CHECK(!args_create_pch(arena, make_args(arena, {"/c", "\"/DTEXT=a /Ycb\""})));
#endif

    // Response files the way UBT writes them: one argument per line, paths in quotes.
    write_file("jcc_args_test_plain.rsp",
               "\"Private/a.cpp\"\r\n@\"jcc_args_test_pch.rsp\"\r\n/Yu\"pch.h\"\r\n/D\"X=/Yc\"\r\n");
    write_file("jcc_args_test_pch.rsp", "\xEF\xBB\xBF\"Private/pch.cpp\"\n/Yc\"pch.h\"\n/Fp\"pch.h.pch\"\n");
    write_file("jcc_args_test space.rsp", "/c -Ycpch.h");
    CHECK(!args_create_pch(arena, make_args(arena, {"@jcc_args_test_plain.rsp", "/nologo"})));  // nested files are not read
    CHECK(args_create_pch(arena, make_args(arena, {"/nologo", "@jcc_args_test_pch.rsp"})));
    CHECK(!args_create_pch(arena, make_args(arena, {"@jcc_args_test_missing.rsp"})));
#ifdef _WIN32
    CHECK(args_create_pch(arena, make_args(arena, {"@\"jcc_args_test_pch.rsp\"", "/nologo"})));
    CHECK(args_create_pch(arena, make_args(arena, {"@\"jcc_args_test space.rsp\""})));
#else
    CHECK(args_create_pch(arena, make_args(arena, {"@jcc_args_test space.rsp"})));
#endif
    remove("jcc_args_test_plain.rsp");
    remove("jcc_args_test_pch.rsp");
    remove("jcc_args_test space.rsp");

    Bytes one = args_append(arena, make_args(arena, {"/c", "a.cpp"}), "/extra");
    CHECK(same(one, make_args(arena, {"/c", "a.cpp", "/extra"})));
#ifndef _WIN32
    CHECK(same(args_append(arena, {}, "/extra"), make_args(arena, {"/extra"})));
#endif
    CHECK(args_create_pch(arena, args_append(arena, make_args(arena, {"/c"}), "/Ycpch.h")));
}

static bool same_list(Slice<Str> got, std::initializer_list<const char*> want) {
    if (got.count != want.size()) return false;
    u64 i = 0;
    for (const char* w : want)
        if (!str_eq(got[i++], str_from_cstr(w))) return false;
    return true;
}

// The frontend route's reading of clang-cl arguments (cc_args.h), checked against what
// tools/pp/clang_args.py and tools/sema/compile_suite.py write_job make of the same arguments.
static void test_cc_args(Arena* arena) {
    // clang_args.split_command_line.
    CHECK(same_list(cc_split(arena, str_lit("  /c  \"a b.cpp\"\t/DX=\"1 2\"\r\n/I\"inc\"")), {"/c", "a b.cpp", "/DX=1 2", "/Iinc"}));
    CHECK(same_list(cc_split(arena, str_lit("a\\\\b \"c\\\"d\" e\\\\\\\\\"f g\" \"\"")), {"a\\\\b", "c\"d", "e\\\\f g", ""}));
    CHECK(same_list(cc_split(arena, str_lit("")), {}));

    // cc_join quotes so that cc_split gives the same arguments back.
    const char* awkward[] = {"plain", "with space", "", "quote\"in", "trail\\", "trail space\\", "D:\\dir\\", "\\\\\"x"};
    Str list[8] = {};
    for (u32 i = 0; i < 8; ++i) list[i] = str_from_cstr(awkward[i]);
    Slice<Str> back = cc_split(arena, cc_join(arena, {list, 8}));
    CHECK(back.count == 8);
    for (u32 i = 0; i < 8 && i < back.count; ++i) CHECK(str_eq(back[i], list[i]));

    // A UBT compile: response file, then the outputs UBT adds outside it.
    write_file("jcc_cc_test.rsp", "\xEF\xBB\xBF\"Private/a.cpp\"\r\n/I \"Public\"\r\n/I\"Classes\"\r\n/imsvc \"C:/VS/include\"\r\n"
                                  "/FI\"SharedPCH.h\"\r\n/Yu\"SharedPCH.h\"\r\n/Fp\"SharedPCH.h.pch\"\r\n/DWITH_X=1\r\n/Zp8\r\n/MD\r\n"
                                  "-Xclang -fno-pch-timestamp\r\n-Xclang -ffp-contract=off\r\n-resource-dir=C:/LLVM/lib/clang/20\r\n");
    Slice<Str> expanded = {};
    Str bad = {};
    Str raw[] = {str_lit("@jcc_cc_test.rsp"), str_lit("/c"), str_lit("/Foout/a.cpp.obj"), str_lit("/clang:-MD"), str_lit("/clang:-MFout/a.cpp.d")};
    CHECK(cc_expand(arena, {raw, 5}, &expanded, &bad));
    CcCompile cc = cc_read(arena, expanded);
    CHECK(cc.not_ours == nullptr);
    CHECK(str_eq(cc.source, str_lit("Private/a.cpp")));
    CHECK(str_eq(cc.object, str_lit("out/a.cpp.obj")));
    CHECK(str_eq(cc.depfile, str_lit("out/a.cpp.d")));
    CHECK(same_list(cc.include_dirs, {"Public", "Classes"}));
#ifdef _WIN32
    CHECK(same_list(cc.system_dirs, {"C:/LLVM/lib/clang/20\\include", "C:/VS/include"}));
#else
    CHECK(same_list(cc.system_dirs, {"C:/LLVM/lib/clang/20/include", "C:/VS/include"}));
#endif
    CHECK(same_list(cc.forced_includes, {"SharedPCH.h"}));
    CHECK(same_list(cc.rest, {"/DWITH_X=1", "/Zp8", "/MD", "-Xclang", "-ffp-contract=off", "-resource-dir=C:/LLVM/lib/clang/20"}));
    CHECK(cc.pack == 8);
    CHECK(same_list(cc.default_libs, {"msvcrt", "oldnames"}));

    Str missing[] = {str_lit("@jcc_cc_test_missing.rsp")};
    CHECK(!cc_expand(arena, {missing, 1}, &expanded, &bad) && str_eq(bad, str_lit("jcc_cc_test_missing.rsp")));
    // MSBuild's are UTF-16: "a\u00e9\u4e2d\U0001F600.cpp" /c, and a surrogate alone.
    const u16 wide[] = {0xFEFF, '"', 'a', 0xE9, 0x4E2D, 0xD83D, 0xDE00, '.', 'c', 'p', 'p', '"', ' ', '/', 'c', ' ', 0xD83D};
    FILE* f = fopen("jcc_cc_test.rsp", "wb");
    CHECK(f != nullptr && fwrite(wide, 1, sizeof(wide), f) == sizeof(wide));
    if (f) fclose(f);
    CHECK(cc_expand(arena, {raw, 1}, &expanded, &bad));
    CHECK(same_list(expanded, {"a\xC3\xA9\xE4\xB8\xAD\xF0\x9F\x98\x80.cpp", "/c", "\xEF\xBF\xBD"}));
    remove("jcc_cc_test.rsp");

    // What goes to clang-cl, and the defaults.
    auto make_list = [&](std::initializer_list<const char*> args) {
        Str* list_of = push_array<Str>(arena, args.size());
        u64 n = 0;
        for (const char* a : args) list_of[n++] = str_from_cstr(a);
        return Slice<Str>{list_of, n};
    };
    auto read = [&](std::initializer_list<const char*> args) { return cc_read(arena, make_list(args)); };
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/analyze-"}).not_ours == nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/analyze"}).not_ours != nullptr);
    cc = read({"/c", "a.cpp", "/Foa.obj", "/std:c++23"});
    CHECK(cc.not_ours == nullptr && same_list(cc.rest, {"/std:c++23preview"}));
    Slice<Str> for_clang = {};
    CHECK(cc_for_clang_cl(arena, make_list({"/c", "-std:c++23", "/FIa.h", "--", "a.cpp"}), &for_clang));
    CHECK(same_list(for_clang, {"/c", "/std:c++23preview", "/FIa.h", "--", "a.cpp"}));
    CHECK(!cc_for_clang_cl(arena, make_list({"/c", "/std:c++20", "a.cpp"}), &for_clang));
    cc = read({"/c", "a.cpp", "/Foa.obj", "/Zp", "/Zl"});
    CHECK(cc.not_ours == nullptr && cc.pack == 1 && cc.default_libs.count == 0);
    cc = read({"/c", "a.cpp", "/Foa.obj"});
    CHECK(cc.pack == 0 && cc.vtordisp == 0 && same_list(cc.default_libs, {"libcmt", "oldnames"}));
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/vd2"}).vtordisp == 3);
    // An output folder, as MSBuild gives it, and a name without an extension.
    CHECK(str_eq(read({"/c", "/Foout\\", "src\\a.b.cpp"}).object, str_lit("out\\a.b.obj")));
    CHECK(str_eq(read({"/c", "/Foout/", "a.cpp"}).object, str_lit("out/a.obj")) && read({"/c", "/Foout/", "a.cpp"}).not_ours == nullptr);
    CHECK(str_eq(read({"/c", "/Foout.d/a", "a.cpp"}).object, str_lit("out.d/a.obj")));
    // Macros whose names are arguments of their own, and a precompiled header's names.
    cc = read({"/c", "/D", "A", "/D", "B=1", "/U", "C", "a.cpp", "/Foa.obj", "/Yupch.h", "/Fpobj/a.pch"});
    CHECK(cc.not_ours == nullptr && cc.rest.count == 3 && str_eq(cc.rest[0], str_lit("/DA")) && str_eq(cc.rest[1], str_lit("/DB=1")) && str_eq(cc.rest[2], str_lit("/UC")));
    CHECK(str_eq(cc.source, str_lit("a.cpp")) && str_eq(cc.pch_header, str_lit("pch.h")) && str_eq(cc.pch_used, str_lit("obj/a.pch")) && cc.pch.len == 0);
    cc = read({"/c", "pch.cpp", "/Fopch.obj", "/Ycpch.h", "/Fpobj/a.pch"});
    CHECK(str_eq(cc.pch, str_lit("obj/a.pch")) && str_eq(cc.pch_header, str_lit("pch.h")) && cc.pch_used.len == 0);
    CHECK(read({"/c", "/Foout/", "a.cpp", "b.cpp"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp"}).not_ours != nullptr);
    CHECK(read({"/c", "/Foa.o", "a.cpp"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "-vd0"}).vtordisp == 1);
    CHECK(read({"/c", "pch.cpp", "/Ycpch.h", "/Fopch.obj"}).not_ours != nullptr);
    CHECK(read({"/c", "a.c", "/Foa.obj", "/W0", "-Wshadow"}).warnings.words[0] == 0 && read({"/c", "a.cpp", "/Foa.obj", "-w", "/W4"}).warnings.words[0] == 0);
    cc = read({"/c", "a.cpp", "/Foa.obj", "/W4", "/wd4100", "-wd4018", "/wd4244"});
    CHECK((cc.warnings.words[0] & (kWarnUnusedParameter | kWarnSignCompare)) == 0 && (cc.warnings.words[0] & kWarnUnusedVariable) != 0);
    // Which warnings are errors, and how messages are written: the last of each kind counts.
    cc = read({"/c", "a.cpp", "/Foa.obj", "/WX", "-Werror=shadow", "-Wno-error=format", "/FC", "/diagnostics:classic", "-fno-diagnostics-show-option", "-fcolor-diagnostics"});
    CHECK(cc.as_errors.all && cc.as_errors.errors.words[0] == kWarnShadow && (cc.as_errors.kept.words[0] & kWarnFormat) != 0 && (cc.warnings.words[0] & kWarnShadow) != 0);
    CHECK(cc.absolute_paths && cc.no_source_line && cc.no_column && cc.no_flag_names && cc.color);
    cc = read({"/c", "a.cpp", "/Foa.obj", "-Werror", "/WX-", "/diagnostics:classic", "/diagnostics:caret", "-fcolor-diagnostics", "-fno-color-diagnostics"});
    CHECK(!cc.as_errors.all && !cc.no_source_line && !cc.no_column && !cc.color);
    // Sections of their own for functions (/Gy, which /O1 and /O2 turn on) and for variables (/Gw): the last one counts.
    cc = read({"/c", "a.cpp", "/Foa.obj", "/Ox"});
    CHECK(!cc.function_sections && !cc.data_sections);
    cc = read({"/c", "a.cpp", "/Foa.obj", "/Ox", "/Gy", "/Gw"});
    CHECK(cc.function_sections && cc.data_sections);
    cc = read({"/c", "a.cpp", "/Foa.obj", "/O2", "-Gw", "/Gw-"});
    CHECK(cc.function_sections && !cc.data_sections);
    CHECK(!read({"/c", "a.cpp", "/Foa.obj", "/O2", "/Gy-"}).function_sections);
    // C: a .c file, or /TC; /TP makes a .c file C++, and the last of the two counts.
    cc = read({"/c", "a.c", "/Foa.obj"});
    CHECK(cc.not_ours == nullptr && cc.lang_c);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/TC"}).lang_c);
    CHECK(!read({"/c", "a.c", "/Foa.obj", "/TP"}).lang_c);
    CHECK(read({"/c", "a.c", "/Foa.obj", "/TP", "/TC"}).lang_c);
    CHECK(!read({"/c", "a.cpp", "/Foa.obj"}).lang_c);
    // When the body of a template is read: the last flag that says so.
    CHECK(read({"/c", "a.cpp", "/Foa.obj"}).templates == kTemplatesAsOfLanguage);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/permissive-"}).templates == kTemplatesAtOnce);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/permissive-", "/Zc:twoPhase-"}).templates == kTemplatesAtEnd);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/permissive", "-Zc:twoPhase"}).templates == kTemplatesAtOnce);
    CHECK(read({"/c", "a.c", "/Yca.h", "/Fpa.pch", "/Foa.obj"}).not_ours != nullptr);  // (a C precompiled header)
    CHECK(read({"/c", "/Tca.c", "/Foa.obj"}).not_ours != nullptr);
    CHECK(read({"/c", "a.m", "/Foa.obj"}).not_ours != nullptr);
    // C++ by any extension clang-cl reads as C++, or any file with /TP or /TC.
    for (const char* name : {"a.cc", "a.CXX", "a.cp", "a.c++"}) {
        cc = read({"/c", name, "/Foa.obj"});
        CHECK(cc.not_ours == nullptr && !cc.lang_c);
    }
    cc = read({"/c", "a.inl", "/TP", "/Foa.obj"});
    CHECK(cc.not_ours == nullptr && !cc.lang_c);
    cc = read({"/c", "a.inl", "/TC", "/Foa.obj"});
    CHECK(cc.not_ours == nullptr && cc.lang_c);
    CHECK(read({"/c", "a.cpp", "b.cpp", "/Foa.obj"}).not_ours != nullptr);
    CHECK(read({"a.cpp", "/Foa.obj"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.o"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/P"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/FAs", "/Faa.asm"}).not_ours != nullptr);
    CHECK(read({"/c", "a.cpp", "/Foa.obj", "/showIncludes:user"}).not_ours != nullptr);
    // As CMake writes a compile for Ninja.
    cc = read({"/nologo", "-TP", "/DX=1", "/showIncludes", "/Fodir\\a.cpp.obj", "/Fddir\\", "-c", "--", "-a.cpp"});
    CHECK(cc.not_ours == nullptr && cc.show_includes && str_eq(cc.source, str_lit("-a.cpp")) && same_list(cc.rest, {"-TP", "/DX=1"}));
    // (CMake 4.3 and later: clang's dependency file. What is left names no output, as the list of predefined macros is kept by it.)
    cc = read({"-TP", "-clang:-MD", "-clang:-MTdir\\a.cpp.obj", "-clang:-MFdir\\a.cpp.obj.d", "/Fodir\\a.cpp.obj", "-c", "--", "a.cpp"});
    CHECK(cc.not_ours == nullptr && str_eq(cc.depfile, str_lit("dir\\a.cpp.obj.d")) && same_list(cc.rest, {"-TP"}));
    CHECK(read({"/c", "/Foa.obj", "--", "a.cpp", "b.cpp"}).not_ours != nullptr);
    CHECK(!read({"/c", "a.cpp", "/Foa.obj"}).show_includes);
    CHECK(read({"/c", "A.CPP", "/FoA.OBJ", "/TP"}).not_ours == nullptr);

    // The system directories: clang's own first unless -resource-dir names them, then the command
    // line's, then INCLUDE's and EXTERNAL_INCLUDE's unless /X; none repeated.
    Str res = str_lit("C:/LLVM/lib/clang/20/include");
    Str inc = str_lit("C:\\VS\\include;C:/SDK/ucrt;;");
    Str ext = str_lit("c:/vs/include;C:/SDK/um");
    cc = read({"/c", "a.cpp", "/Foa.obj", "/imsvc", "C:/VS/include"});
    CHECK(same_list(cc_system_dirs(arena, cc, res, inc, ext), {"C:/LLVM/lib/clang/20/include", "C:/VS/include", "C:/SDK/ucrt", "C:/SDK/um"}));
    cc = read({"/c", "a.cpp", "/Foa.obj", "/X", "/imsvc", "C:/VS/include"});
    CHECK(same_list(cc_system_dirs(arena, cc, res, inc, ext), {"C:/LLVM/lib/clang/20/include", "C:/VS/include"}));
    cc = read({"/c", "a.cpp", "/Foa.obj", "-resource-dir=C:/Other"});
    CHECK(cc_system_dirs(arena, cc, res, {}, {}).count == 1);  // (C:/Other\include, from cc_read)
    cc = read({"/c", "a.cpp", "/Foa.obj"});
    CHECK(cc_system_dirs(arena, cc, {}, {}, {}).count == 0);

    // os_args_from_list and os_args_prepend give the shim's own argument form back.
    Str two[] = {str_lit("/c"), str_lit("a b.cpp")};
    Bytes native = os_args_from_list(arena, {two, 2});
    CHECK(same_list(cc_args_from_native(arena, native), {"/c", "a b.cpp"}));
    CHECK(same_list(cc_args_from_native(arena, os_args_prepend(arena, native, "--first")), {"--first", "/c", "a b.cpp"}));
}

int main() {
    Arena arena = {};
    ArenaDesc desc = {16ull << 20, 64 * 1024, "args test"};
    if (!arena_init(&arena, desc)) return 2;
    test_config();
    test_args(&arena);
    test_cc_args(&arena);
    if (g_failures) {
        printf("%d check(s) failed\n", g_failures);
        return 1;
    }
    printf("ok\n");
    return 0;
}
