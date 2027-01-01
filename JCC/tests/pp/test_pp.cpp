// Unit tests for the preprocessor.
//
// Most of it is the generated table pp_cases.inc: small translation units, each with the
// tokens clang 20 (clang-cl, C++20) produces for it. tools/pp/gen_unit_cases.py makes the
// table from cases.txt, and tools/pp/compare_with_clang.py checks the same thing on whole
// Unreal translation units. The files of a case are held in memory, so nothing here reads the
// disk and the tests run with the heap sealed like any other.
//
// The hand-written tests after it cover what clang's output does not show: diagnostics,
// locations, and what a session keeps between translation units.
#include "base/arena.h"
#include "pp/pp.h"
#include "test.h"

using namespace uct;

namespace {

struct CaseFile {
    const char* path;
    const char* text;
};

struct Case {
    const char* name;
    const char* forced;  // a forced include, or ""
    u32 first_file;      // in kCaseFiles; the first is main.cpp
    u32 file_count;
    const char* expected;  // clang's tokens, joined by single spaces
};

#include "pp_cases.inc"

#ifdef _WIN32
const char kRoot[] = "C:\\uct";
#else
const char kRoot[] = "/uct";
#endif

struct Fixture {
    Arena arena;
    PpSession session;
    Pp pp;
    u32 next_folder;
    Str folder;  // of the translation unit being set up
    Str includes[1];
    Str systems[1];
    Str forced[1];
    PpOptions options;
};

Str to_str(const char* text) { return Str{text, strlen(text)}; }

// "<a>/<b>", in the fixture's arena.
Str join_path(Fixture* f, Str a, Str b) {
    char* out = push_array<char>(&f->arena, a.len + b.len + 2);
    memcpy(out, a.data, a.len);
    out[a.len] = '/';
    memcpy(out + a.len + 1, b.data, b.len);
    out[a.len + 1 + b.len] = 0;
    return Str{out, a.len + 1 + b.len};
}

void fixture_begin(Fixture* f) {
    REQUIRE(arena_init(&f->arena, {.reserve_size = megabytes(64), .name = "pp test"}));
    REQUIRE(pp_session_init(&f->session));
    REQUIRE(pp_init(&f->pp, &f->session));
}

void fixture_end(Fixture* f) {
    pp_destroy(&f->pp);
    pp_session_destroy(&f->session);
    arena_destroy(&f->arena);
}

// Starts a translation unit in a folder of its own, so that two may name their files alike.
void unit_begin(Fixture* f) {
    u32 n = f->next_folder++;
    char name[5] = {'u', static_cast<char>('0' + n / 100 % 10), static_cast<char>('0' + n / 10 % 10),
                    static_cast<char>('0' + n % 10), 0};
    f->folder = join_path(f, to_str(kRoot), to_str(name));
    f->includes[0] = join_path(f, f->folder, str_lit("inc"));
    f->systems[0] = join_path(f, f->folder, str_lit("sys"));
    file_tree_add(&f->session.tree, f->includes[0], true);
    file_tree_add(&f->session.tree, f->systems[0], true);
    f->options = {};
    f->options.cwd = f->folder;
    f->options.main_file = str_lit("main.cpp");
    f->options.include_dirs = {f->includes, 1};
    f->options.system_dirs = {f->systems, 1};
    f->options.date = str_lit("Jan  1 2026");
    f->options.time = str_lit("00:00:00");
}

void unit_file(Fixture* f, const char* path, const char* text) {
    pp_session_add_file(&f->session, join_path(f, f->folder, to_str(path)), to_str(text));
}

void unit_forced(Fixture* f, const char* path) {
    f->forced[0] = to_str(path);
    f->options.forced_includes = {f->forced, 1};
}

// Preprocesses the unit and returns its tokens' spellings joined by single spaces, a pragma
// written as "# pragma" and its tokens: what lexing clang's -E output gives.
Str unit_run(Fixture* f) {
    if (pp_begin(&f->pp, f->options)) pp_run(&f->pp);
    u64 capacity = 16;
    for (const PpToken& token : f->pp.out) capacity += u64{token.length} + 16;
    char* out = push_array<char>(&f->arena, capacity);
    u64 at = 0;
    for (const PpToken& token : f->pp.out) {
        if (token.kind == Tok::PragmaEnd || token.kind == Tok::Eof) continue;
        if (at != 0) out[at++] = ' ';
        if (token.kind == Tok::PragmaBegin) {
            memcpy(out + at, "# pragma", 8);
            at += 8;
            continue;
        }
        Str spelling = pp_spelling(&f->pp, &f->arena, token);
        memcpy(out + at, spelling.data, spelling.len);
        at += spelling.len;
    }
    out[at] = 0;
    return Str{out, at};
}

// One translation unit of a single file.
Str run_text(Fixture* f, const char* text) {
    unit_begin(f);
    unit_file(f, "main.cpp", text);
    return unit_run(f);
}

bool has_error(const Pp& pp, const char* text) {
    Str wanted = to_str(text);
    for (const PpDiag& diag : pp.diags) {
        for (u64 i = 0; i + wanted.len <= diag.message.len; ++i) {
            if (memcmp(diag.message.data + i, wanted.data, wanted.len) == 0) return true;
        }
    }
    return false;
}

void check_tokens(const char* file, int line, Str actual, const char* expected) {
    if (str_eq(actual, to_str(expected))) return;
    fail(file, line, expected);
    fail(file, line, actual.data);
}

#define CHECK_TOKENS(actual, expected) check_tokens(__FILE__, __LINE__, actual, expected)

}  // namespace

TEST(pp_matches_clang_on_every_case) {
    Fixture f = {};
    fixture_begin(&f);
    for (const Case& c : kCases) {
        unit_begin(&f);
        for (u32 i = 0; i < c.file_count; ++i) {
            const CaseFile& file = kCaseFiles[c.first_file + i];
            unit_file(&f, file.path, file.text);
        }
        if (c.forced[0]) unit_forced(&f, c.forced);
        f.options.warnings |= kPpNoPasteError;  // (Some of the cases paste what makes no token, to see what is left.)
        Str actual = unit_run(&f);
        if (!str_eq(actual, to_str(c.expected)) || f.pp.error_count != 0) {
            fail(__FILE__, __LINE__, c.name);
            fail(__FILE__, __LINE__, c.expected);
            fail(__FILE__, __LINE__, actual.data);
            for (const PpDiag& diag : f.pp.diags) fail(__FILE__, __LINE__, diag.message.data);
        }
    }
    fixture_end(&f);
}

TEST(pp_reports_errors_and_carries_on) {
    Fixture f = {};
    fixture_begin(&f);

    CHECK_TOKENS(run_text(&f, "a\n#error stop here\nb\n"), "a b");
    CHECK_EQ(f.pp.error_count, 1);
    CHECK(has_error(f.pp, "stop here"));

    CHECK_TOKENS(run_text(&f, "#define CAT(a, b) a##b\nCAT(+, x) CAT(y, 1)\n"), "+ x y1");
    CHECK_EQ(f.pp.error_count, 1);
    CHECK(has_error(f.pp, "does not make a token"));

    CHECK_TOKENS(run_text(&f, "#include \"missing.h\"\nafter\n"), "after");
    CHECK_EQ(f.pp.error_count, 1);
    CHECK(has_error(f.pp, "missing.h"));

    CHECK_TOKENS(run_text(&f, "#if 1\nx\n"), "x");
    CHECK(f.pp.error_count != 0);

    run_text(&f, "#define F(a, b) a b\nF(1)\nend\n");
    CHECK(has_error(f.pp, "too few arguments"));

    run_text(&f, "#define F(a) a\nF(1, 2)\nend\n");
    CHECK(has_error(f.pp, "too many arguments"));

    run_text(&f, "#define F(a) a\nF(1\n");
    CHECK(has_error(f.pp, "unterminated"));

    run_text(&f, "#if 1 +\n#endif\n#if 1 / 0\n#endif\n");
    CHECK(f.pp.error_count >= 2);

    run_text(&f, "#else\n#endif\n#elif 1\n");
    CHECK(f.pp.error_count >= 3);

    // The next unit starts clean.
    CHECK_TOKENS(run_text(&f, "fine\n"), "fine");
    CHECK_EQ(f.pp.error_count, 0);
    fixture_end(&f);
}

TEST(pp_warnings_are_told_unless_they_are_off) {
    Fixture f = {};
    fixture_begin(&f);
    unit_begin(&f);
    f.options.warnings = kPpWarnDirective | kPpWarnMacroRedefined;
    unit_file(&f, "main.cpp",
              "#warning not finished\n"
              "#pragma clang diagnostic push\n#pragma clang diagnostic ignored \"-W#warnings\"\n#warning quiet\n#pragma clang diagnostic pop\n"
              "#define M 1\n#define M 2\n"
              "#pragma warning(push)\n#pragma warning(disable : 4996 4005)\n#define M 3\n#pragma warning(pop)\n#define M 4\n");
    unit_run(&f);
    CHECK_EQ(f.pp.error_count, 0);
    REQUIRE(f.pp.warnings.count == 3);
    CHECK(str_eq(f.pp.warnings[0].message, str_lit("not finished")) && f.pp.warnings[0].warning == kPpWarnDirective && f.pp.warnings[0].length == 7);
    CHECK(str_eq(f.pp.warnings[1].message, str_lit("'M' macro redefined")) && f.pp.warnings[1].note + 12 == f.pp.warnings[1].loc);
    CHECK(f.pp.warnings[2].warning == kPpWarnMacroRedefined && f.pp.warnings[2].note != 0);
    fixture_end(&f);
}

TEST(pp_embed_gives_a_resources_bytes) {
    Fixture f = {};
    fixture_begin(&f);
    unit_begin(&f);
    unit_file(&f, "main.cpp",
              "#define N 2\n"
              "{\n#embed \"abc.txt\"\n}\n"
              "#embed <abc.txt> limit(N) prefix(p,) suffix(,s) if_empty(e)\n"
              "#embed \"abc.txt\" clang::offset(1) limit(1)\n"
              "#embed \"abc.txt\" __limit__(0) prefix(p) if_empty(empty)\n"
              "#if __has_embed(\"abc.txt\") == 1 && __has_embed(\"abc.txt\" limit(0)) == 2 && "
              "__has_embed(\"none.txt\") == 0 && __has_embed(\"abc.txt\" vendor::other(1)) == 0\n"
              "queries\n#endif\n");
    unit_file(&f, "abc.txt", "AB\n");
    unit_file(&f, "inc/abc.txt", "xyz");
    f.options.embed_dirs = {f.includes, 1};
    CHECK_TOKENS(unit_run(&f), "{ 65 , 66 , 10 } p , 120 , 121 , s 66 empty queries");
    CHECK_EQ(f.pp.error_count, 0);

    unit_begin(&f);
    unit_file(&f, "main.cpp",
              "#embed \"main.cpp\" unknown(1)\n#embed \"main.cpp\" limit(defined(X))\n"
              "#embed \"main.cpp\" prefix((]) limit\n#embed\nend\n");
    CHECK_TOKENS(unit_run(&f), "end");
    CHECK_EQ(f.pp.error_count, 4);
    CHECK(has_error(f.pp, "unknown #embed parameter"));
    CHECK(has_error(f.pp, "'defined'"));
    CHECK(has_error(f.pp, "unbalanced"));
    fixture_end(&f);
}

TEST(pp_missing_main_file_fails_to_begin) {
    Fixture f = {};
    fixture_begin(&f);
    unit_begin(&f);
    CHECK(!pp_begin(&f.pp, f.options));
    CHECK_EQ(f.pp.error_count, 1);
    fixture_end(&f);
}

TEST(pp_unknown_feature_names_are_recorded) {
    Fixture f = {};
    fixture_begin(&f);
    CHECK_TOKENS(run_text(&f, "#if __has_feature(uc_no_such_feature)\nyes\n#else\nno\n#endif\n"), "no");
    CHECK_EQ(f.pp.error_count, 0);
    REQUIRE(f.pp.unknown_queries.count == 1);
    CHECK(str_eq(f.pp.unknown_queries[0].name, str_lit("uc_no_such_feature")));
    fixture_end(&f);
}

TEST(pp_features_of_cxx_and_of_c) {
    // Whatever is a feature is an extension too; C has those of C11, and none of C++'s.
    const char* text = "__has_feature(cxx_alias_templates) __has_extension(cxx_alias_templates) __has_extension(__cxx_lambdas__) __has_feature(c_static_assert) "
                       "__has_extension(c_static_assert) __has_feature(is_literal) __has_extension(cxx_fixed_enum) __has_extension(uc_no_such_feature)\n";
    Fixture f = {};
    fixture_begin(&f);
    CHECK_TOKENS(run_text(&f, text), "1 1 1 0 1 1 1 0");
    unit_begin(&f);
    unit_file(&f, "main.cpp", text);
    f.options.lang_c = true;
    CHECK_TOKENS(unit_run(&f), "0 0 0 1 1 0 1 0");
    fixture_end(&f);
}

TEST(pp_warnings_clang_has) {
    // Every one of clang's, not only those the engine asks about.
    Fixture f = {};
    fixture_begin(&f);
    CHECK_TOKENS(run_text(&f, "__has_warning(\"-Wfloat-conversion\") __has_warning(\"-Wall\") __has_warning(\"-Wc++98-compat\") __has_warning(\"-W#warnings\") __has_warning(\"-Wuc-no-such\")\n"),
                 "1 1 1 1 0");
    fixture_end(&f);
}

TEST(pp_predefines_and_command_line_macros) {
    Fixture f = {};
    fixture_begin(&f);
    unit_begin(&f);
    unit_file(&f, "main.cpp", "A B(2) __FILE__ __LINE__\n#ifdef A\nyes\n#endif\n");
    f.options.predefines = str_lit("#define A 1\n#define B(x) [x]\n");
    CHECK_TOKENS(unit_run(&f), "1 [ 2 ] \"main.cpp\" 1 yes");
    CHECK_EQ(f.pp.error_count, 0);
    fixture_end(&f);
}

TEST(pp_true_in_a_condition_is_1_in_cxx_and_c23) {
    Fixture f = {};
    fixture_begin(&f);
    const char* text = "#if true\nyes\n#else\nno\n#endif\n";
    CHECK(str_eq(run_text(&f, text), str_lit("yes")));
    const Str predefines[2] = {str_lit("#define __STDC_VERSION__ 201710L\n"), str_lit("#define __STDC_VERSION__ 202311L\n")};
    for (u32 i = 0; i < 2; ++i) {
        unit_begin(&f);
        unit_file(&f, "main.cpp", text);
        f.options.lang_c = true;
        f.options.predefines = predefines[i];
        CHECK(str_eq(unit_run(&f), i == 0 ? str_lit("no") : str_lit("yes")));
    }
    fixture_end(&f);
}

TEST(pp_locations_name_file_and_line) {
    Fixture f = {};
    fixture_begin(&f);
    unit_begin(&f);
    unit_file(&f, "main.cpp", "first\n#include \"inc/h.h\"\n#define M third\n\nM\n#line 70 \"other.cpp\"\nfourth\n");
    unit_file(&f, "inc/h.h", "\n\nsecond\n");
    CHECK_TOKENS(unit_run(&f), "first second third fourth");
    REQUIRE(f.pp.out.count >= 4);
    const char* files[] = {"main.cpp", "inc/h.h", "main.cpp", "other.cpp"};
    u32 lines[] = {1, 3, 3, 70};
    for (u32 i = 0; i < 4; ++i) {
        Str file = {};
        u32 line = 0;
        CHECK(pp_presumed(&f.pp, f.pp.out[i].loc, &file, &line));
        CHECK_EQ(line, lines[i]);
        // The header's name carries the directory it was found through; its end is what matters.
        Str wanted = to_str(files[i]);
        CHECK(file.len >= wanted.len && memcmp(file.data + file.len - wanted.len, wanted.data, wanted.len) == 0);
    }
    fixture_end(&f);
}

TEST(pp_knows_which_tokens_are_in_system_headers) {
    Fixture f = {};
    fixture_begin(&f);
    unit_begin(&f);
    unit_file(&f, "main.cpp", "own\n#include <p.h>\n#include <s.h>\nlast\n");
    unit_file(&f, "inc/p.h", "project\n");
    unit_file(&f, "sys/s.h", "system\n#include \"t.h\"\n");
    unit_file(&f, "sys/t.h", "nested\n");
    CHECK_TOKENS(unit_run(&f), "own project system nested last");
    REQUIRE(f.pp.out.count >= 5);
    // main.cpp and a header of an ordinary include directory are the project's; a system directory's
    // headers, and what they include by a relative name, are not.
    bool want[] = {false, false, true, true, false};
    for (u32 i = 0; i < 5; ++i) CHECK_EQ(pp_in_system_header(&f.pp, f.pp.out[i].loc), want[i]);
    fixture_end(&f);
}

TEST(pp_session_reads_a_shared_header_once) {
    Fixture f = {};
    fixture_begin(&f);
    Str shared = join_path(&f, to_str(kRoot), str_lit("shared"));
    pp_session_add_file(&f.session, join_path(&f, shared, str_lit("common.h")),
                        str_lit("#pragma once\n#ifdef LOUD\n#define SAY loud\n#else\n#define SAY quiet\n#endif\n"));
    u32 files_before = f.session.files.count;
    for (u32 round = 0; round < 3; ++round) {
        unit_begin(&f);
        f.includes[0] = shared;
        unit_file(&f, "main.cpp", round == 1 ? "#define LOUD\n#include <common.h>\n#include <common.h>\nSAY\n"
                                             : "#include <common.h>\nSAY\n");
        CHECK_TOKENS(unit_run(&f), round == 1 ? "loud" : "quiet");
        CHECK_EQ(f.pp.error_count, 0);
    }
    // Three main files joined the session; the header was already in it.
    CHECK_EQ(f.session.files.count, files_before + 3);
    fixture_end(&f);
}

TEST(pp_next_keeps_returning_eof) {
    Fixture f = {};
    fixture_begin(&f);
    unit_begin(&f);
    unit_file(&f, "main.cpp", "only\n");
    REQUIRE(pp_begin(&f.pp, f.options));
    PpToken token = {};
    pp_next(&f.pp, &token);
    CHECK(token.kind == Tok::Identifier);
    for (u32 i = 0; i < 3; ++i) {
        pp_next(&f.pp, &token);
        CHECK(token.kind == Tok::Eof);
    }
    fixture_end(&f);
}

TEST(pp_include_of_itself_is_an_error_not_a_crash) {
    Fixture f = {};
    fixture_begin(&f);
    unit_begin(&f);
    unit_file(&f, "main.cpp", "#include \"main.cpp\"\nx\n");
    unit_run(&f);
    CHECK(f.pp.error_count != 0);
    fixture_end(&f);
}

TEST(file_tree_windows_root_reads_windows_paths_on_any_host) {
    // What a Linux machine needs to read compiles recorded on Windows: drive letters, either
    // separator, names in any case, and drive X: at <root>/X.
    FileTree tree = {};
    REQUIRE(file_tree_init(&tree));
    REQUIRE(file_tree_set_windows_root(&tree, str_lit("/suite/root/")));
    u32 header = file_tree_add(&tree, str_lit("D:/Proj/Inc/Foo.h"), false);
    CHECK(path_is_absolute(&tree, str_lit("D:\\Proj")));
    CHECK_EQ(file_tree_lookup(&tree, FileTree::kRoot, str_lit("d:\\proj\\INC\\foo.H")), header);
    u32 proj = file_tree_lookup(&tree, FileTree::kRoot, str_lit("D:/Proj/Inc/.."));
    CHECK_EQ(file_tree_lookup(&tree, proj, str_lit("inc/../Inc\\FOO.h")), header);
    Arena arena = {};
    REQUIRE(arena_init(&arena, {.reserve_size = megabytes(1), .name = "test"}));
#ifdef _WIN32
    CHECK(str_eq(file_tree_path(&tree, &arena, header), str_lit("D:/Proj/Inc/Foo.h")));  // Windows reads its own drives
#else
    CHECK(str_eq(file_tree_path(&tree, &arena, header), str_lit("/suite/root/D/Proj/Inc/Foo.h")));
#endif
    arena_destroy(&arena);
    file_tree_destroy(&tree);
}
