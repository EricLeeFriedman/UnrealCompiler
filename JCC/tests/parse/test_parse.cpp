// Unit tests for the parser.
//
// Most of it is the generated table parse_cases.inc: small translation units, each with the
// list of declarations clang 20 (clang-cl, C++20) makes of it and a line for each function body
// in it, made from clang's tree. tools/parse/gen_unit_cases.py makes the table from cases.txt,
// and tools/parse/compare_with_clang.py and compare_bodies.py check the same things on whole
// Unreal translation units. A case's text is held in memory, so nothing here reads
// the disk and the tests run with the heap sealed like any other.
//
// The hand-written tests after it cover what clang's list does not show: syntax errors, the
// decisions the parser has to guess, and a parser used for one translation unit after another.
#include "base/arena.h"
#include "parse/parse.h"
#include "pp/pp.h"
#include "test.h"

using namespace uct;

namespace {

struct Case {
    const char* name;
    const char* text;
    const char* expected;  // clang's declarations, one per line
    const char* bodies;    // clang's function bodies, one per line, as parse_print_bodies writes them
};

#include "parse_cases.inc"

#ifdef _WIN32
const char kRoot[] = "C:\\uct";
#else
const char kRoot[] = "/uct";
#endif

struct Fixture {
    Arena arena;
    Arena body_arena;  // parse_print_bodies wants an arena nothing else pushes on
    PpSession session;
    Pp pp;
    KeywordTable keywords;
    Parser parser;
    u32 next_folder;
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
    REQUIRE(arena_init(&f->arena, {.reserve_size = megabytes(64), .name = "parse test"}));
    REQUIRE(arena_init(&f->body_arena, {.reserve_size = megabytes(64), .name = "parse test bodies"}));
    REQUIRE(pp_session_init(&f->session));
    REQUIRE(pp_init(&f->pp, &f->session));
    keyword_table_init(&f->keywords, &f->session, &f->arena);
    REQUIRE(parser_init(&f->parser, &f->keywords));
}

void fixture_end(Fixture* f) {
    parser_destroy(&f->parser);
    pp_destroy(&f->pp);
    pp_session_destroy(&f->session);
    arena_destroy(&f->body_arena);
    arena_destroy(&f->arena);
}

// Parses `text` as a translation unit in a folder of its own. Returns whether it parsed
// without errors.
bool parse_text(Fixture* f, const char* text) {
    u32 n = f->next_folder++;
    char name[5] = {'u', static_cast<char>('0' + n / 100 % 10), static_cast<char>('0' + n / 10 % 10),
                    static_cast<char>('0' + n % 10), 0};
    Str folder = join_path(f, to_str(kRoot), to_str(name));
    pp_session_add_file(&f->session, join_path(f, folder, str_lit("main.cpp")), to_str(text));
    f->options = {};
    f->options.cwd = folder;
    f->options.main_file = str_lit("main.cpp");
    f->options.date = str_lit("Jan  1 2026");
    f->options.time = str_lit("00:00:00");
    if (!pp_begin(&f->pp, f->options)) return false;
    return parse_translation_unit(&f->parser, &f->pp) && f->pp.error_count == 0;
}

// The declarations of the unit just parsed, as parse_print_declarations writes them.
Str declarations(Fixture* f) {
    Str text = parse_print_declarations(&f->parser, &f->arena, false);
    char* out = push_array<char>(&f->arena, text.len + 1);
    if (text.len != 0) memcpy(out, text.data, text.len);
    out[text.len] = 0;
    return Str{out, text.len};
}

bool has_error(const Parser& parser, const char* text) {
    Str wanted = to_str(text);
    for (const ParseDiag& diag : parser.diags) {
        Str message = to_str(diag.message);
        for (u64 i = 0; i + wanted.len <= message.len; ++i) {
            if (memcmp(message.data + i, wanted.data, wanted.len) == 0) return true;
        }
    }
    return false;
}

void check_list(const char* file, int line, Fixture* f, const char* text, const char* expected) {
    bool ok = parse_text(f, text);
    Str actual = declarations(f);
    if (ok && str_eq(actual, to_str(expected))) return;
    fail(file, line, text);
    fail(file, line, actual.data);
    for (const ParseDiag& diag : f->parser.diags) fail(file, line, diag.message);
}

#define CHECK_LIST(f, text, expected) check_list(__FILE__, __LINE__, f, text, expected)

}  // namespace

TEST(parse_matches_clang_on_every_case) {
    Fixture f = {};
    fixture_begin(&f);
    for (const Case& c : kCases) {
        bool ok = parse_text(&f, c.text);
        Str actual = declarations(&f);
        if (!ok || !str_eq(actual, to_str(c.expected))) {
            fail(__FILE__, __LINE__, c.name);
            fail(__FILE__, __LINE__, c.expected);
            fail(__FILE__, __LINE__, actual.data);
            for (const ParseDiag& diag : f.parser.diags) fail(__FILE__, __LINE__, diag.message);
        }
        arena_reset(&f.body_arena);
        Str bodies = parse_print_bodies(&f.parser, &f.body_arena);
        if (ok && !str_eq(bodies, to_str(c.bodies))) {
            fail(__FILE__, __LINE__, c.name);
            fail(__FILE__, __LINE__, c.bodies);
            char* text = push_array<char>(&f.arena, bodies.len + 1);
            if (bodies.len != 0) memcpy(text, bodies.data, bodies.len);
            text[bodies.len] = 0;
            fail(__FILE__, __LINE__, text);
        }
        // None of the cases needs a guess: everything in them is declared before it is used.
        CHECK_EQ(f.parser.stats.guessed_templates, 0u);
        CHECK_EQ(f.parser.stats.guessed_types, 0u);
    }
    fixture_end(&f);
}

TEST(parse_reports_syntax_errors) {
    Fixture f = {};
    fixture_begin(&f);

    CHECK(!parse_text(&f, "int x\nint y;\n"));
    CHECK(f.parser.error_count != 0);

    CHECK(!parse_text(&f, "struct S { int a;\n"));
    CHECK(has_error(f.parser, "'}'"));

    CHECK(!parse_text(&f, "void f() { return 1 +; }\n"));
    CHECK(f.parser.error_count != 0);

    CHECK(!parse_text(&f, "namespace { int x;\n"));
    CHECK(f.parser.error_count != 0);

    CHECK(!parse_text(&f, "template <class T struct S {};\n"));
    CHECK(f.parser.error_count != 0);

    // An operand that did not parse leaves no node to add (each of these once looped).
    CHECK(!parse_text(&f, "int a = 1 ? {} : 0;\n"));
    CHECK(f.parser.error_count != 0);
    CHECK(!parse_text(&f, "int b = 1 ? 0 : {};\n"));
    CHECK(f.parser.error_count != 0);
    CHECK(!parse_text(&f, "int k;\nvoid g() { void (k = ... = 1); }\n"));
    CHECK(f.parser.error_count != 0);

    // An attribute given the wrong number of arguments.
    CHECK(!parse_text(&f, "[[clang::always_inline(0)]] void a();\n"));
    CHECK(!parse_text(&f, "void *m() __attribute__((malloc(free, 1)));\n"));  // (clang has none of GCC's arguments for it)
    CHECK(!parse_text(&f, "void b() __attribute__((cleanup(1, 2)));\n"));
    CHECK(!parse_text(&f, "void c() __attribute__((annotate));\n"));
    CHECK(!parse_text(&f, "struct [[maybe_unused(\"x\")]] S {};\n"));
    CHECK(!parse_text(&f, "[[deprecated(\"a\", \"b\")]] void h();\n"));
    CHECK(!parse_text(&f, "struct __declspec(empty_bases(1)) E {};\n"));
    // ... and the right number, in every spelling, none.
    CHECK_LIST(&f, "[[gnu::always_inline]] void d();\nvoid e() __attribute__((__noreturn__, annotate(\"x\", 1), alloc_size(1, 2)));\nvoid g() { [[clang::suppress]] for (;;) {} }\nvoid *m() __attribute__((malloc));\n", "d\ne\ng\nm\n");
    CHECK_EQ(f.parser.error_count, 0u);

    // And the parser is as good as new for the next unit.
    CHECK_LIST(&f, "int fine;\n", "fine\n");
    CHECK_EQ(f.parser.error_count, 0u);

    fixture_end(&f);
}

TEST(parse_starts_each_unit_empty) {
    Fixture f = {};
    fixture_begin(&f);

    CHECK_LIST(&f, "struct A { int x; };\ntemplate <class T> struct B {};\nint v;\n", "A\nA::x\nB\nB::T\nB\nv\n");
    // A, B and v are gone: A is a variable now, B<v> a comparison, v a type.
    CHECK_LIST(&f, "int A, B;\nstruct v {};\nint r = A < B;\nv w;\n", "A\nB\nv\nr\nw\n");
    CHECK_LIST(&f, "", "");
    CHECK_LIST(&f, "namespace n { int x; }\n", "n\nn::x\n");

    fixture_end(&f);
}

TEST(parse_tells_types_from_values) {
    Fixture f = {};
    fixture_begin(&f);

    // "a * b;" declares b only where a is a type.
    CHECK_LIST(&f, "struct a {};\nvoid f() { a * b; }\n", "a\nf\nb\n");
    CHECK_LIST(&f, "int a, b;\nvoid f() { a * b; }\n", "a\nb\nf\n");
    // "a(b);" likewise.
    CHECK_LIST(&f, "struct a {};\nvoid f() { a(b); }\n", "a\nf\nb\n");
    CHECK_LIST(&f, "void a(int);\nint b;\nvoid f() { a(b); }\n", "a\n\nb\nf\n");
    // "x < y > z" names a template only where x is one.
    CHECK_LIST(&f, "template <class T> struct x {};\nstruct y {};\nx<y> z;\n", "x\nx::T\nx\ny\nz\n");
    CHECK_LIST(&f, "int x, y, z;\nbool b = x < y > z;\n", "x\ny\nz\nb\n");
    // A name hidden by a local of another kind.
    CHECK_LIST(&f, "struct t {};\nvoid f() { int t = 0; int u = t * 2; }\nt* p;\n", "t\nf\nt\nu\np\n");
    // A member found through a base class, and a dependent base that could hold anything.
    CHECK_LIST(&f, "struct B { typedef int type; };\nstruct D : B { void f() { type * p; } };\n", "B\nB::type\nD\nD::f\np\n");
    CHECK_LIST(&f, "template <class T> struct D : T { void f() { typename T::type * p; } };\n", "D\nD::T\nD\nD::f\np\n");

    fixture_end(&f);
}

TEST(parse_counts_its_guesses) {
    Fixture f = {};
    fixture_begin(&f);

    // Declared: nothing to guess.
    CHECK(parse_text(&f, "template <class T> T make(int);\nint v = make<int>(1);\n"));
    CHECK_EQ(f.parser.stats.guessed_templates, 0u);
    CHECK_EQ(f.parser.stats.guessed_member_templates, 0u);

    // A member of an object whose type depends on T: "p.get<int>(1)" could be two comparisons,
    // and is taken as a call because some template is named get.
    CHECK(parse_text(&f, "struct A { template <class T> T get(int); };\ntemplate <class T> int f(T p) { return p.get<int>(1); }\n"));
    CHECK_EQ(f.parser.stats.guessed_member_templates, 1u);

    // A member template used in the class before the class declares it, in a place the
    // parser does not put off until the end of the class (a default argument).
    CHECK(parse_text(&f, "struct S { void f(bool b = later<int>(1)); template <class T> static bool later(int); };\n"));
    CHECK_EQ(f.parser.stats.guessed_templates, 1u);

    // A "noexcept(condition)" in a class is put off, like a body: nothing to guess.
    CHECK(parse_text(&f, "struct S { void f() noexcept(later<int>(1)); template <class T> static bool later(int); };\n"));
    CHECK_EQ(f.parser.stats.guessed_templates, 0u);

    fixture_end(&f);
}

TEST(parse_defers_member_function_bodies) {
    Fixture f = {};
    fixture_begin(&f);

    // The body of f sees members declared after it: `later` is a type there, so "later * p"
    // declares p, and `count` a value.
    CHECK_LIST(&f,
               "struct S {\n"
               "    void f() { later * p; int q = count * 2; }\n"
               "    struct later {};\n"
               "    int count;\n"
               "};\n",
               "S\nS::f\np\nq\nS::later\nS::count\n");
    CHECK(f.parser.stats.deferred_bodies != 0);

    // A default argument and a default member initializer wait as well.
    CHECK_LIST(&f, "struct S { int f(int a = N); int m = N; static const int N = 1; };\n", "S\nS::f\na\nS::m\nS::N\n");

    fixture_end(&f);
}
