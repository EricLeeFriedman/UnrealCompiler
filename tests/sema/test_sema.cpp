// Unit tests for semantic analysis.
//
// Most of it is the generated table sema_cases.inc: small translation units, each with the
// record layouts clang 20 (clang-cl, C++20, /Zp8) printed for it. tools/sema/gen_unit_cases.py
// makes the table from cases.txt, and tools/sema/compare_layouts.py checks the same on whole
// Unreal translation units. A case's text is held in memory, so nothing here reads the disk.
//
// The hand-written tests after it cover what clang's dump does not show: records that are not
// laid out and why, and a Sema used for one translation unit after another.
#include <cstdio>

#include "base/arena.h"
#include "pp/pp.h"
#include "sema/sema.h"
#include "test.h"

using namespace uct;

namespace {

struct Case {
    const char* name;
    const char* text;
    const char* expected;  // clang's layouts, sorted, with unnamed classes as "(anon main.cpp:<line>)"
};

#include "sema_cases.inc"

#ifdef _WIN32
const char kRoot[] = "C:\\uct";
#else
const char kRoot[] = "/uct";
#endif

struct Fixture {
    Arena arena;
    Arena out_arena;  // sema_dump_layouts wants an arena nothing else pushes on while it runs
    PpSession session;
    Pp pp;
    KeywordTable keywords;
    Parser parser;
    Sema sema;
    u32 next_folder;
    PpOptions options;
};

Str to_str(const char* text) { return Str{text, strlen(text)}; }

Str join_path(Fixture* f, Str a, Str b) {
    char* out = push_array<char>(&f->arena, a.len + b.len + 2);
    memcpy(out, a.data, a.len);
    out[a.len] = '/';
    memcpy(out + a.len + 1, b.data, b.len);
    out[a.len + 1 + b.len] = 0;
    return Str{out, a.len + 1 + b.len};
}

void fixture_begin(Fixture* f) {
    REQUIRE(arena_init(&f->arena, {.reserve_size = megabytes(256), .name = "sema test"}));
    REQUIRE(arena_init(&f->out_arena, {.reserve_size = megabytes(64), .name = "sema test output"}));
    REQUIRE(pp_session_init(&f->session));
    REQUIRE(pp_init(&f->pp, &f->session));
    keyword_table_init(&f->keywords, &f->session, &f->arena);
    REQUIRE(parser_init(&f->parser, &f->keywords));
    REQUIRE(sema_init(&f->sema));
}

void fixture_end(Fixture* f) {
    sema_destroy(&f->sema);
    parser_destroy(&f->parser);
    pp_destroy(&f->pp);
    pp_session_destroy(&f->session);
    arena_destroy(&f->out_arena);
    arena_destroy(&f->arena);
}

// Parses and analyses `text` as a translation unit in a folder of its own, with /Zp8.
bool analyse(Fixture* f, const char* text) {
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
    bool ok = parse_translation_unit(&f->parser, &f->pp) && f->pp.error_count == 0;
    SemaOptions options = {};
    options.default_pack = 8;
    sema_begin(&f->sema, &f->parser, options);
    return ok;
}

struct Line {
    const char* data;
    u32 len;
};

// "(unnamed at main.cpp:3)", "(anonymous union at C:/x/main.cpp:3:5)": "(anon main.cpp:3)", as
// compare_layouts.py writes them.
void put_normalized(Arena* out, const char* line, u32 len) {
    for (u32 i = 0; i < len;) {
        bool unnamed = i + 9 <= len && memcmp(line + i, "(unnamed ", 9) == 0;
        bool anonymous = i + 11 <= len && memcmp(line + i, "(anonymous ", 11) == 0;
        if (unnamed || anonymous) {
            u32 at = i;
            while (at + 4 <= len && memcmp(line + at, " at ", 4) != 0) ++at;
            u32 close = at;
            while (close < len && line[close] != ')') ++close;
            if (at + 4 <= len && close < len) {
                // path:line or path:line:column
                u32 colons[2] = {0, 0};
                u32 found = 0;
                for (u32 k = close; k > at + 4 && found < 2; --k) {
                    if (line[k - 1] == ':') colons[found++] = k - 1;
                }
                u32 line_start = colons[0] + 1;
                u32 line_end = close;
                if (found == 2) {
                    bool column = true;
                    for (u32 k = colons[0] + 1; k < close; ++k) column = column && line[k] >= '0' && line[k] <= '9';
                    bool number = true;
                    for (u32 k = colons[1] + 1; k < colons[0]; ++k) number = number && line[k] >= '0' && line[k] <= '9';
                    if (column && number) {
                        line_start = colons[1] + 1;
                        line_end = colons[0];
                    }
                }
                u32 path_end = line_start - 1;
                u32 base = at + 4;
                for (u32 k = at + 4; k < path_end; ++k) {
                    if (line[k] == '/' || line[k] == '\\') base = k + 1;
                }
                char* dst = static_cast<char*>(arena_push(out, 6 + (path_end - base) + 1 + (line_end - line_start) + 1, 1));
                memcpy(dst, "(anon ", 6);
                dst += 6;
                for (u32 k = base; k < path_end; ++k) {
                    char c = line[k];
                    *dst++ = c >= 'A' && c <= 'Z' ? static_cast<char>(c - 'A' + 'a') : c;
                }
                *dst++ = ':';
                memcpy(dst, line + line_start, line_end - line_start);
                dst += line_end - line_start;
                *dst = ')';
                i = close + 1;
                continue;
            }
        }
        *static_cast<char*>(arena_push(out, 1, 1)) = line[i];
        ++i;
    }
}

// Our layouts in the form of the expected text: each record's lines, unnamed classes renamed,
// records sorted, each followed by an empty line. The "Not laid out" lines are left out.
Str layouts(Fixture* f) {
    arena_reset(&f->out_arena);
    Str dump = sema_dump_layouts(&f->sema, &f->out_arena);
    // Split into records.
    Line* records = push_array<Line>(&f->arena, 4096);
    u32 count = 0;
    Str marker = str_lit("*** Dumping AST Record Layout\n");
    for (u64 i = 0; i < dump.len;) {
        if (dump.len - i >= marker.len && memcmp(dump.data + i, marker.data, marker.len) == 0) {
            u64 start = i + marker.len;
            u64 end = start;
            while (end < dump.len && !(dump.data[end] == '\n' && (end + 1 == dump.len || dump.data[end + 1] == '\n' || dump.data[end + 1] == '*'))) ++end;
            if (end < dump.len) ++end;
            Arena* out = &f->arena;
            char* text = static_cast<char*>(arena_push(out, 0, 1));
            u64 before = out->pos;
            for (u64 at = start; at < end;) {
                u64 nl = at;
                while (nl < end && dump.data[nl] != '\n') ++nl;
                put_normalized(out, dump.data + at, static_cast<u32>(nl - at));
                *static_cast<char*>(arena_push(out, 1, 1)) = '\n';
                at = nl + 1;
            }
            if (count < 4096) records[count++] = Line{text, static_cast<u32>(out->pos - before)};
            i = end;
            continue;
        }
        while (i < dump.len && dump.data[i] != '\n') ++i;
        ++i;
    }
    // Sorted as Python sorts strings: by bytes.
    for (u32 i = 1; i < count; ++i) {
        Line x = records[i];
        u32 j = i;
        while (j > 0) {
            const Line& y = records[j - 1];
            u32 n = x.len < y.len ? x.len : y.len;
            int c = memcmp(y.data, x.data, n);
            if (c < 0 || (c == 0 && y.len <= x.len)) break;
            records[j] = records[j - 1];
            --j;
        }
        records[j] = x;
    }
    u64 total = 1;
    for (u32 i = 0; i < count; ++i) total += records[i].len + 1;
    char* out = push_array<char>(&f->arena, total);
    u64 len = 0;
    for (u32 i = 0; i < count; ++i) {
        memcpy(out + len, records[i].data, records[i].len);
        len += records[i].len;
        out[len++] = '\n';
    }
    out[len] = 0;
    return Str{out, len};
}

// The "*** Not laid out" line of the record named `name`, or null.
bool not_laid_out(Fixture* f, const char* why, const char* name) {
    arena_reset(&f->out_arena);
    Str dump = sema_dump_layouts(&f->sema, &f->out_arena);
    char wanted[256];
    snprintf(wanted, sizeof(wanted), "*** Not laid out %s %s\n", why, name);
    Str w = to_str(wanted);
    for (u64 i = 0; i + w.len <= dump.len; ++i) {
        if (memcmp(dump.data + i, w.data, w.len) == 0) return true;
    }
    return false;
}

}  // namespace

TEST(sema_layouts_match_clang_on_every_case) {
    Fixture f = {};
    fixture_begin(&f);
    for (const Case& c : kCases) {
        bool ok = analyse(&f, c.text);
        Str actual = layouts(&f);
        if (!ok || !str_eq(actual, to_str(c.expected))) {
            fail(__FILE__, __LINE__, c.name);
            fail(__FILE__, __LINE__, c.expected);
            fail(__FILE__, __LINE__, actual.data);
        }
    }
    fixture_end(&f);
}

TEST(sema_says_why_a_record_is_not_laid_out) {
    Fixture f = {};
    fixture_begin(&f);

    // A field of a template specialization's type: templates are not instantiated yet.
    CHECK(analyse(&f, "template <class T> struct Box { T value; };\nstruct HasBox { Box<int> b; };\nstruct Fine { int x; };\n"));
    CHECK(not_laid_out(&f, "template", "struct HasBox"));
    CHECK_EQ(f.sema.stats.laid_out, 1u);  // counted by the dump not_laid_out made

    // A member of a class template, named through it.
    CHECK(analyse(&f, "template <class T> struct Outer { struct Inner { int i; }; };\nstruct Uses { Outer<int>::Inner i; };\n"));
    CHECK(not_laid_out(&f, "template", "struct Uses"));

    // An array bound this stage cannot evaluate.
    CHECK(analyse(&f, "constexpr int count() { return 3; }\nstruct Calls { int a[count()]; };\n"));
    CHECK(not_laid_out(&f, "constant", "struct Calls"));

    // A class inside a function template: laid out once for each instantiation, by clang.
    CHECK(analyse(&f, "template <class T> void f() { struct Local { T t; }; }\n"));
    CHECK(not_laid_out(&f, "in-template", "struct Local"));

    // A function that may or may not override a virtual one: their parameters are written
    // differently and name templates, so whether they are the same type is not known.
    CHECK(analyse(&f,
                  "template <class T> struct Box { T value; };\ntemplate <class T> using Alias = Box<T>;\n"
                  "struct Base { virtual void f(Box<int>&); };\nstruct Maybe : Base { void f(Alias<int>&); int m; };\n"));
    CHECK(not_laid_out(&f, "override", "struct Maybe"));
    // Spelled the same way, it does override.
    CHECK(analyse(&f, "template <class T> struct Box { T value; };\nstruct Base { virtual void f(Box<int>&); };\nstruct Same : Base { void f(Box<int>&); int m; };\n"));
    layouts(&f);
    CHECK_EQ(f.sema.stats.laid_out, 2u);

    fixture_end(&f);
}

TEST(sema_starts_each_unit_empty) {
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "struct A { double d; };\nstruct B { A a; char c; };\n"));
    layouts(&f);
    CHECK_EQ(f.sema.stats.laid_out, 2u);
    // A is a different class now: nothing from the first unit is left.
    CHECK(analyse(&f, "struct A { char c; };\nstruct C { A a; };\n"));
    Str text = layouts(&f);
    CHECK(str_eq(text, str_lit("         0 | struct A\n         0 |   char c\n           | [sizeof=1, align=1,\n           |  nvsize=1, nvalign=1]\n\n"
                               "         0 | struct C\n         0 |   struct A a\n         0 |     char c\n           | [sizeof=1, align=1,\n"
                               "           |  nvsize=1, nvalign=1]\n\n")));
    fixture_end(&f);
}
