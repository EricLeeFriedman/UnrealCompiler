// Unit tests for semantic analysis.
//
// Most of it is the generated table sema_cases.inc: small translation units, each with the
// record layouts clang 20 (clang-cl, C++20, /Zp8) printed for it. tools/sema/gen_unit_cases.py
// makes the table from cases.txt, and tools/sema/compare_layouts.py checks the same on whole
// Unreal translation units. A case's text is held in memory, so nothing here reads the disk.
//
// The hand-written tests after it cover what clang's dump does not show: records that are not
// laid out and why, when a template is instantiated, how a defaulted argument is printed, and a
// Sema used for one translation unit after another.
//
// sema_type_cases.inc is the same for the types of expressions: tools/sema/gen_type_cases.py
// makes it from type_cases.txt, and tools/sema/compare_types.py checks whole translation units.
#include <cstdio>

#include "base/arena.h"
#include "ir/ir.h"
#include "pp/os_files.h"
#include "pp/pp.h"
#include "sema/sema.h"
#include "sema/sema_messages.h"
#include "test.h"

using namespace uct;

namespace {

struct Case {
    const char* name;
    const char* text;
    const char* expected;  // clang's layouts, sorted, with unnamed classes as "(anon main.cpp:<line>)"
};

#include "sema_cases.inc"

struct TypeCase {
    const char* name;
    const char* text;
    const char* expected;  // sema_print_expression_types' lines, checked against clang's -ast-dump when generated
};

#include "sema_type_cases.inc"

// The same shape: `expected` is sema_print_mangled's lines, checked against clang's names when generated.
#include "sema_mangle_cases.inc"
#include "sema_vtable_cases.inc"

#ifdef _WIN32
const char kRoot[] = "C:\\uct";
#else
const char kRoot[] = "/uct";
#endif

struct Fixture {
    Arena arena;
    Arena out_arena;  // sema_print_layouts wants an arena nothing else pushes on while it runs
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
// `text` as main.cpp, or as main.c and C where `lang_c` says so, with `predefines`.
bool analyse_as(Fixture* f, const char* text, bool lang_c, Str predefines) {
    u32 n = f->next_folder++;
    char name[5] = {'u', static_cast<char>('0' + n / 100 % 10), static_cast<char>('0' + n / 10 % 10),
                    static_cast<char>('0' + n % 10), 0};
    Str folder = join_path(f, to_str(kRoot), to_str(name));
    Str main_file = lang_c ? str_lit("main.c") : str_lit("main.cpp");
    pp_session_add_file(&f->session, join_path(f, folder, main_file), to_str(text));
    f->options = {};
    f->options.cwd = folder;
    f->options.main_file = main_file;
    f->options.lang_c = lang_c;
    f->options.predefines = predefines;
    f->options.date = str_lit("Jan  1 2026");
    f->options.time = str_lit("00:00:00");
    if (!pp_begin(&f->pp, f->options)) return false;
    bool ok = parse_translation_unit(&f->parser, &f->pp) && f->pp.error_count == 0;
    SemaOptions options = {};
    options.default_pack = 8;
    sema_begin(&f->sema, &f->parser, options);
    return ok;
}

bool analyse(Fixture* f, const char* text) { return analyse_as(f, text, false, Str{}); }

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
    Str dump = sema_print_layouts(&f->sema, &f->out_arena);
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
    Str dump = sema_print_layouts(&f->sema, &f->out_arena);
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

TEST(sema_mangled_names_match_clang_on_every_case) {
    Fixture f = {};
    fixture_begin(&f);
    for (const TypeCase& c : kMangleCases) {
        bool ok = analyse(&f, c.text);
        arena_reset(&f.out_arena);
        Str actual = sema_print_mangled(&f.sema, &f.out_arena);
        if (!ok || !str_eq(actual, to_str(c.expected))) {
            fail(__FILE__, __LINE__, c.name);
            fail(__FILE__, __LINE__, c.expected);
            fail(__FILE__, __LINE__, push_str(&f.arena, actual).data);
        }
    }
    fixture_end(&f);
}

TEST(sema_vtables_match_clang_on_every_case) {
    Fixture f = {};
    fixture_begin(&f);
    for (const TypeCase& c : kVtableCases) {
        bool ok = analyse(&f, c.text);
        arena_reset(&f.out_arena);
        Str actual = sema_print_vtables(&f.sema, &f.out_arena);
        if (!ok || !str_eq(actual, to_str(c.expected))) {
            fail(__FILE__, __LINE__, c.name);
            fail(__FILE__, __LINE__, c.expected);
            fail(__FILE__, __LINE__, push_str(&f.arena, actual).data);
        }
    }
    fixture_end(&f);
}

// Each module is the one tools/ir/gen_ir_cases.py recorded, after running it against clang's
// own compile of the case.
// tests/ir/cases/<name>.case, gathered by build.py (ir_case_names.inc).
const char* const kIrCaseNames[] = {
#include "ir_case_names.inc"
};

TEST(ir_modules_are_the_ones_that_ran_as_clangs_do) {
    // tests/ir/cases: <name>.case, and the module tools/ir/gen_ir_cases.py recorded for it,
    // <name>.ll. A file each, so that changes adding cases do not touch the same file.
    Fixture f = {};
    fixture_begin(&f);
    Arena files = {};
    REQUIRE(arena_init(&files, {.reserve_size = gigabytes(1), .name = "ir case files"}));
    CHECK(sizeof(kIrCaseNames) / sizeof(kIrCaseNames[0]) >= 300);
    for (const char* name : kIrCaseNames) {
        char path[1024];
        int length = snprintf(path, sizeof(path), "%s/%s.case", UC_IR_CASES_DIR, name);
        Str text = {};
        Str expected = {};
        bool read = os_file_read(&files, Str{path, static_cast<u64>(length)}, &text);
        std::memcpy(path + length - 4, "ll", 3);  // "<name>.case" -> "<name>.ll"
        read = read && os_file_read(&files, Str{path, static_cast<u64>(length - 2)}, &expected);
        if (!read) {
            fail(__FILE__, __LINE__, path);
            continue;
        }
        // (A case whose name ends in "_in_c" is C, one in "_in_cpp17" is C++17, and one in "_in_cpp23" is C++23.)
        u64 name_len = std::strlen(name);
        bool in_c = name_len > 5 && std::memcmp(name + name_len - 5, "_in_c", 5) == 0;
        bool in_cpp17 = name_len > 9 && std::memcmp(name + name_len - 9, "_in_cpp17", 9) == 0;
        bool in_cpp23 = name_len > 9 && std::memcmp(name + name_len - 9, "_in_cpp23", 9) == 0;
        bool ok = analyse_as(&f, text.data, in_c, in_cpp17 ? str_lit("#define _MSVC_LANG 201703L\n") : in_cpp23 ? str_lit("#define _MSVC_LANG 202302L\n") : Str{});
        arena_reset(&f.out_arena);
        IrStats stats = {};
        IrOptions options = {};
        options.no_debug_info = true;  // (recorded without: debug information names the folder the case was in)
        Str actual = ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options);
        if (!ok || !str_eq(actual, expected)) {
            fail(__FILE__, __LINE__, name);
            fail(__FILE__, __LINE__, push_str(&f.arena, actual).data);
        }
    }
    arena_destroy(&files);
    fixture_end(&f);
}

TEST(ir_imports_function_template_instances_an_extern_template_imports) {
    // "extern template ENGINE_API bool FTraceFilter::IsObjectTraceable<true>(const UObject*);"
    // outside Engine: the instance is called through its import, as clang-cl has it; one no
    // such declaration names is this module's to find elsewhere.
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "struct F {\n"
                      "  template <bool B = true> static bool Is(const int* p);\n"
                      "  template <bool B = true> static void Mark(const int* p);\n"
                      "};\n"
                      "extern template __declspec(dllimport) bool F::Is<true>(const int* p);\n"
                      "int use() { F::Mark(nullptr); return F::Is(nullptr) ? 1 : 0; }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "declare dllimport zeroext i1 @\"??$Is@$00@F@@SA_NPEBH@Z\"(ptr)") != nullptr);
    CHECK(std::strstr(text, "declare dso_local void @\"??$Mark@$00@F@@SAXPEBH@Z\"(ptr)") != nullptr);
    fixture_end(&f);
}

TEST(ir_imports_many_function_template_instances) {
    // More instances than the table of them starts with room for: one of Chaos's files names enough,
    // and the table, grown where a name was being made, was written over (the compile went on without end).
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "template <int N> int f(int x);\n"
                      "extern template __declspec(dllimport) int f<0>(int); extern template __declspec(dllimport) int f<1>(int); extern template __declspec(dllimport) int f<2>(int); extern template __declspec(dllimport) int f<3>(int);\n"
                      "extern template __declspec(dllimport) int f<4>(int); extern template __declspec(dllimport) int f<5>(int); extern template __declspec(dllimport) int f<6>(int); extern template __declspec(dllimport) int f<7>(int);\n"
                      "extern template __declspec(dllimport) int f<8>(int); extern template __declspec(dllimport) int f<9>(int); extern template __declspec(dllimport) int f<10>(int); extern template __declspec(dllimport) int f<11>(int);\n"
                      "extern template __declspec(dllimport) int f<12>(int); extern template __declspec(dllimport) int f<13>(int); extern template __declspec(dllimport) int f<14>(int); extern template __declspec(dllimport) int f<15>(int);\n"
                      "extern template __declspec(dllimport) int f<16>(int); extern template __declspec(dllimport) int f<17>(int); extern template __declspec(dllimport) int f<18>(int); extern template __declspec(dllimport) int f<19>(int);\n"
                      "extern template __declspec(dllimport) int f<20>(int); extern template __declspec(dllimport) int f<21>(int); extern template __declspec(dllimport) int f<22>(int); extern template __declspec(dllimport) int f<23>(int);\n"
                      "extern template __declspec(dllimport) int f<24>(int); extern template __declspec(dllimport) int f<25>(int); extern template __declspec(dllimport) int f<26>(int); extern template __declspec(dllimport) int f<27>(int);\n"
                      "extern template __declspec(dllimport) int f<28>(int); extern template __declspec(dllimport) int f<29>(int); extern template __declspec(dllimport) int f<30>(int); extern template __declspec(dllimport) int f<31>(int);\n"
                      "extern template __declspec(dllimport) int f<32>(int); extern template __declspec(dllimport) int f<33>(int); extern template __declspec(dllimport) int f<34>(int); extern template __declspec(dllimport) int f<35>(int);\n"
                      "extern template __declspec(dllimport) int f<36>(int); extern template __declspec(dllimport) int f<37>(int); extern template __declspec(dllimport) int f<38>(int); extern template __declspec(dllimport) int f<39>(int);\n"
                      "int use(int x) { return f<0>(x) + f<1>(x) + f<2>(x) + f<3>(x) + f<4>(x) + f<5>(x) + f<6>(x) + f<7>(x) + f<8>(x) + f<9>(x) +\n"
                      "  f<10>(x) + f<11>(x) + f<12>(x) + f<13>(x) + f<14>(x) + f<15>(x) + f<16>(x) + f<17>(x) + f<18>(x) + f<19>(x) +\n"
                      "  f<20>(x) + f<21>(x) + f<22>(x) + f<23>(x) + f<24>(x) + f<25>(x) + f<26>(x) + f<27>(x) + f<28>(x) + f<29>(x) +\n"
                      "  f<30>(x) + f<31>(x) + f<32>(x) + f<33>(x) + f<34>(x) + f<35>(x) + f<36>(x) + f<37>(x) + f<38>(x) + f<39>(x); }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    u32 imported = 0;
    for (const char* at = text; (at = std::strstr(at, "declare dllimport i32 @\"??$f@")) != nullptr; ++at) ++imported;
    CHECK(imported == 40);
    fixture_end(&f);
}

TEST(ir_imports_class_template_members_an_extern_template_imports) {
    // "extern template CORE_API void TSizedHeapAllocator<32, FMemory>::ForAnyElementType::
    // ResizeAllocation(...);" outside Core: that instance's member is called through its import
    // and defined nowhere here, as clang-cl has it, though it is defined in the class (at -O0 a
    // copy here clashes with Core's import library at link). Its other members, and the same
    // member of an instance no such declaration names, are this module's own.
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "struct Mem { static void* Realloc(void* p, unsigned long long n); };\n"
                      "template <int N, class M = Mem> struct Base {\n"
                      "  struct Any {\n"
                      "    void* Data;\n"
                      "    void Resize(int n, int size) { Data = M::Realloc(Data, (unsigned long long)n * size); }\n"
                      "  };\n"
                      "};\n"
                      "template <int N, class M = Mem> struct Heap : Base<N, M> {\n"
                      "  using Super = Base<N, M>;\n"
                      "  struct Any : Super::Any {\n"
                      "    void Resize(int n, int size) { Super::Any::Resize(n, size); }\n"
                      "    void Other() { Resize(1, 1); }\n"
                      "  };\n"
                      "};\n"
                      "extern template __declspec(dllimport) void Heap<32, Mem>::Any::Resize(int n, int size);\n"
                      "void use(Heap<32>::Any& a) { a.Resize(4, 8); a.Other(); }\n"
                      "void use64(Heap<64>::Any& a) { a.Resize(4, 8); }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "declare dllimport void @\"?Resize@Any@?$Heap@$0CA@UMem@@@@QEAAXHH@Z\"(ptr, i32, i32)") != nullptr);
    CHECK(std::strstr(text, "define linkonce_odr dso_local void @\"?Resize@Any@?$Heap@$0CA@UMem@@@@QEAAXHH@Z\"") == nullptr);
    CHECK(std::strstr(text, "?Resize@Any@?$Base@$0CA@UMem@@@@QEAAXHH@Z") == nullptr);
    CHECK(std::strstr(text, "define linkonce_odr dso_local void @\"?Other@Any@?$Heap@$0CA@UMem@@@@QEAAXXZ\"") != nullptr);
    CHECK(std::strstr(text, "define linkonce_odr dso_local void @\"?Resize@Any@?$Heap@$0EA@UMem@@@@QEAAXHH@Z\"") != nullptr);
    CHECK(std::strstr(text, "define linkonce_odr dso_local void @\"?Resize@Any@?$Base@$0EA@UMem@@@@QEAAXHH@Z\"") != nullptr);
    fixture_end(&f);
}

TEST(ir_calls_what_another_dll_exports_through_its_import) {
    // What a class declared "__declspec(dllimport)" has, as clang-cl has it: its functions, even
    // inline ones, are declared dllimport and generated nowhere here (a copy of Inl would need
    // Hidden, which that DLL need not export), and so is its static member. A member template's
    // instance and a friend defined in the class are this module's own.
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "struct __declspec(dllimport) A {\n"
                      "  int Inl() { return Hidden() + 1; }\n"
                      "  template <class T> int Tm(T t) { return (int)t; }\n"
                      "  friend int Fr(A&) { return 4; }\n"
                      "  int Hidden();\n"
                      "  static int Count;\n"
                      "};\n"
                      "template <class T> struct __declspec(dllimport) TT { int f() { return Hid(); } int Hid(); };\n"
                      "template <class T> struct Info;\n"
                      "template <> struct Info<int> { static __declspec(dllimport) int Id(); };\n"
                      "struct B { template <class T> __declspec(dllimport) static int Parse(T); };\n"
                      "int use(A& a) { return a.Inl() + a.Tm(1.0) + Fr(a) + A::Count; }\n"
                      "int use2(TT<int>& t) { return t.f() + Info<int>::Id() + B::Parse(1); }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "declare dllimport i32 @\"?Inl@A@@QEAAHXZ\"(ptr)") != nullptr);
    CHECK(std::strstr(text, "@\"?Inl@A@@QEAAHXZ\"(ptr %this)") == nullptr);
    CHECK(std::strstr(text, "?Hidden@A@@") == nullptr);
    CHECK(std::strstr(text, "@\"?Count@A@@2HA\" = external dllimport global") != nullptr);
    CHECK(std::strstr(text, "define linkonce_odr dso_local i32 @\"??$Tm@N@A@@QEAAHN@Z\"") != nullptr);
    CHECK(std::strstr(text, "define linkonce_odr dso_local i32 @\"?Fr@@YAHAEAUA@@@Z\"") != nullptr);
    // An imported class template's instance is imported too, and so is a template's instance or
    // an explicit specialization's member that says so itself.
    CHECK(std::strstr(text, "declare dllimport i32 @\"?f@?$TT@H@@QEAAHXZ\"(ptr)") != nullptr);
    CHECK(std::strstr(text, "?Hid@?$TT@H@@") == nullptr);
    CHECK(std::strstr(text, "declare dllimport i32 @\"?Id@?$Info@H@@SAHXZ\"()") != nullptr);
    CHECK(std::strstr(text, "declare dllimport i32 @\"??$Parse@H@B@@SAHH@Z\"(i32)") != nullptr);
    fixture_end(&f);
}

TEST(ir_has_the_functions_msvc_knows_and_clang_does_not) {
    // The division of 128 bits by 64, and AMD's MONITORX: called with no declaration of them, as RPCS3 and wolfSSL do after MSVC's own
    // <immintrin.h>. (Not an IR case: clang has nothing to compare with.)
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "unsigned long long u(unsigned long long h, unsigned long long l, unsigned long long d, unsigned long long* r) { return _udiv128(h, l, d, r); }\n"
                      "long long s(long long h, long long l, long long d, long long* r) { return _div128(h, l, d, r); }\n"
                      "void wait(void* p) { _mm_monitorx(p, 0, 0); _mm_mwaitx(2, 0xf0, 1000); }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "asm sideeffect \"divq $4\", \"={ax},={dx},{dx},{ax},r,~{flags}\"") != nullptr);
    CHECK(std::strstr(text, "asm sideeffect \"idivq $4\"") != nullptr);
    CHECK(std::strstr(text, "asm sideeffect \".byte 0x0f, 0x01, 0xfa\", \"{ax},{cx},{dx},") != nullptr);
    CHECK(std::strstr(text, "asm sideeffect \".byte 0x0f, 0x01, 0xfb\", \"{cx},{ax},{bx},") != nullptr);
    CHECK(std::strstr(text, "(i32 2, i32 240, i32 1000)") != nullptr);
    fixture_end(&f);
}

TEST(a_union_named_as_the_vector_of_the_processors_header) {
    // "union __m128i;" where the name is a typedef of a vector already, as RPCS3's types.hpp has it for MSVC, whose own __m128i is a union: the
    // vector still. (Not an IR case: clang refuses it.)
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "typedef long long __m128i __attribute__((__vector_size__(16), __aligned__(16)));\n"
                      "typedef double __m128d __attribute__((__vector_size__(16), __aligned__(16)));\n"
                      "extern \"C\" { union __m128i; struct __m128d; union __m128; }\n"
                      "typedef float __m128 __attribute__((__vector_size__(16), __aligned__(16)));\n"
                      "__m128i sum(__m128i a, __m128i b) { __m128i c = a + b; __m128d d = {1, 2}; __m128 e = {1}; return d[0] < e[0] ? a : c; }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "not generated") == nullptr);
    CHECK(std::strstr(text, "add <2 x i64>") != nullptr);
    fixture_end(&f);
}

TEST(ir_has_the_array_members_of_microsofts_vectors) {
    // "x.m128i_u64[1]" of a vector, a union in MSVC's headers (RPCS3's aesni.cpp). (Not an IR case: clang refuses it.)
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "typedef long long __m128i __attribute__((__vector_size__(16), __aligned__(16)));\n"
                      "typedef float __m128 __attribute__((__vector_size__(16), __aligned__(16)));\n"
                      "static_assert(sizeof(__m128i().m128i_u16) == 16 && sizeof(__m128().m128_f32[0]) == 4);\n"
                      "unsigned long long both(unsigned long long a, const __m128i* p) { __m128i x; x.m128i_u64[1] = a; return x.m128i_u64[1] + p->m128i_u8[3]; }\n"
                      "__m128i give();\n"
                      "int one() { return give().m128i_i32[1]; }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "not generated") == nullptr);
    CHECK(std::strstr(text, "store i64 %") != nullptr);
    fixture_end(&f);
}

TEST(ir_does_not_force_a_function_that_needs_avx_into_one_without_it) {
    // RPCS3's cmp_rdata asks the processor, and calls a __forceinline function that tests 32 bytes at once, with no /arch: LLVM stops where that
    // is put into a function without AVX. (Not an IR case: clang refuses the call.)
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "typedef long long wide __attribute__((__vector_size__(32), __aligned__(32)));\n"
                      "static __forceinline bool same_wide(const wide* a, const wide* b) { wide x = *a ^ *b; return __builtin_ia32_ptestz256(x, x) != 0; }\n"
                      "static __forceinline bool same_long(long long a, long long b) { return a == b; }\n"
                      "bool same(bool has_avx, const wide* a, const wide* b) { return has_avx ? same_wide(a, b) : same_long((*a)[0], (*b)[0]); }\n"
                      "static __inline__ unsigned char __attribute__((__always_inline__, __target__(\"waitpkg\"))) _tpause(unsigned c, unsigned long long n) {\n"
                      "    return __builtin_ia32_tpause(c, (unsigned)(n >> 32), (unsigned)n); }\n"
                      "void wait(unsigned c) { _tpause(1, c); }\n"
                      "static __inline__ wide __attribute__((__always_inline__, __target__(\"avx2\"))) _and_wide(wide a, wide b) { return a & b; }\n"
                      "static __inline__ void __attribute__((__always_inline__, __target__(\"avx\"))) _zero_upper() { __builtin_ia32_vzeroupper(); }\n"
                      "void both(wide* a, const wide* b) { *a = _and_wide(*a, *b); }\n"
                      "void leave(bool has_avx) { if (has_avx) _zero_upper(); }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "same_wide@@YA_NPEBT__m256i@@0@Z\"(ptr %a0, ptr %a1) inlinehint   \"target-features\"=") != nullptr);
    CHECK(std::strstr(text, "same_long@@YA_N_J0@Z\"(i64 %a0, i64 %a1) alwaysinline") != nullptr);
    CHECK(std::strstr(text, "wait@@YAXI@Z\"(i32 %a0) \"target-features\"=") != nullptr);  // (what "_tpause" needs, which goes into it)
    // (What takes vectors of 32 bytes has the header function's sets; what may run without them only calls it.)
    const char* both = std::strstr(text, "@\"?both@@");
    CHECK(both != nullptr && std::strstr(both, ",+avx2\" {") != nullptr && std::strstr(both, ",+avx2\" {") < std::strchr(both, '\n'));
    const char* leave = std::strstr(text, "leave@@YAX_N@Z\"(i1 zeroext %a0) {");
    CHECK(leave != nullptr && std::strstr(leave, "_zero_upper@@YAXXZ\"() noinline\n") != nullptr);
    fixture_end(&f);
}

TEST(ir_has_the_processors_functions_for_fields_fixes_and_dot_products) {
    // GFNI, VPDP* and VFIXUPIMM*, which RPCS3's recompilers use. (Not an IR case: clang wants the target's attributes on each.)
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "typedef char b16 __attribute__((__vector_size__(16)));\ntypedef int d4 __attribute__((__vector_size__(16)));\n"
                      "typedef int d16 __attribute__((__vector_size__(64)));\ntypedef float f4 __attribute__((__vector_size__(16)));\n"
                      "b16 field(b16 a, b16 b) { return __builtin_ia32_vgf2p8affineqb_v16qi(a, __builtin_ia32_vgf2p8mulb_v16qi(a, b), 7); }\n"
                      "d4 dot(d4 a, d4 b, d4 c) { return __builtin_ia32_vpdpbusd128(a, __builtin_ia32_vpdpbusd128(c, b, a), c); }\n"
                      "d16 dots(d16 a, d16 b, d16 c) { return __builtin_ia32_vpdpwssds512(a, b, c); }\n"
                      "f4 fix(f4 a, f4 b, d4 c, unsigned char k) { return __builtin_ia32_fixupimmps128_mask(a, b, c, 5, k); }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "not generated") == nullptr);
    CHECK(std::strstr(text, "@llvm.x86.vgf2p8affineqb.128(<16 x i8>") != nullptr);
    // (One of 16 bytes is a function of its own, with the set: a program may ask the processor first in the function that uses it. One of 64
    // bytes gives the function its sets.)
    CHECK(std::strstr(text, "define internal <16 x i8> @\"x86.vgf2p8affineqb_v16qi.7\"(<16 x i8> %a0, <16 x i8> %a1) noinline \"target-features\"=") != nullptr);
    CHECK(std::strstr(text, "call <4 x i32> @\"x86.vpdpbusd128\"(<4 x i32>") != nullptr);
    const char* dots = std::strstr(text, "@\"?dots@@");
    CHECK(dots != nullptr && std::strstr(dots, ",+avx512f,+avx512vnni\" {") != nullptr && std::strstr(dots, ",+avx512f,+avx512vnni\" {") < std::strchr(dots, '\n'));
    CHECK(std::strstr(text, "@llvm.x86.vgf2p8mulb.128(<16 x i8>") != nullptr);
    CHECK(std::strstr(text, "@llvm.x86.avx512.vpdpbusd.128(<4 x i32>") != nullptr);
    CHECK(std::strstr(text, "@llvm.x86.avx512.vpdpwssds.512(<16 x i32>") != nullptr);
    CHECK(std::strstr(text, "@llvm.x86.avx512.mask.fixupimm.ps.128(<4 x float>") != nullptr);
    fixture_end(&f);
}

TEST(ir_exchanges_pointers_in_c_with_no_declaration) {
    // SDL's SDL_atomic.c: the compiler's own function, not C's "int f()" of a name not declared. (Not an IR case: clang declares it only for Windows.)
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse_as(&f, "int cas(void** a, void* o, void* n) { return _InterlockedCompareExchangePointer(a, n, o) == o; }\n"
                         "void* set(void** a, void* v) { return _InterlockedExchangePointer(a, v); }\n", true, Str{}));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "not generated") == nullptr);
    CHECK(std::strstr(text, "cmpxchg") != nullptr && std::strstr(text, "atomicrmw xchg") != nullptr);
    fixture_end(&f);
}

TEST(ir_makes_an_inline_thread_local_variable_once_per_thread) {
    // "inline thread_local L ti(4);" in a header: the function that makes it for each thread has
    // its own ".CRT$XDU" entry in the variable's comdat, as clang-cl has it, so the program keeps
    // one; not a call from this object file's __tls_init, which every object file defining it has
    // (each thread would make it, and register its destructor, once for each). One that is not
    // inline stays in __tls_init. (Not an IR case: a test without the Windows runtime cannot
    // make a thread_local variable when a thread starts.)
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "struct L { int v; L(int x) : v(x) {} ~L(); };\n"
                      "thread_local L t1(2);\n"
                      "inline thread_local L ti(4);\n"
                      "int use() { return t1.v + ti.v; }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    CHECK(std::strstr(text, "@\"??__Eti@@3UL@@A@@YAXXZ$initializer$\" = internal constant ptr @\"??__Eti@@3UL@@A@@YAXXZ\", section \".CRT$XDU\", comdat($\"?ti@@3UL@@A\")") != nullptr);
    CHECK(std::strstr(text, "  call void @\"??__Eti@@3UL@@A@@YAXXZ\"()") == nullptr);
    CHECK(std::strstr(text, "  call void @\"tls.init.0\"()") != nullptr);
    CHECK(std::strstr(text, "@llvm.used = appending global [2 x ptr] [ptr @\"??__Eti@@3UL@@A@@YAXXZ$initializer$\", ptr @\"__tls_init$initializer$\"]") != nullptr);
    fixture_end(&f);
}

TEST(ir_asks_for_a_threads_objects_where_clang_cl_does) {
    // A thread that was running before a DLL was loaded has not made the DLL's thread_local
    // objects; MSVC's runtime makes them when such a variable is first used, through the
    // __tls_guard check clang-cl puts before each use. It does so where the variable's value may
    // be made by code: one only declared here ("extern thread_local int X;", or a static member
    // declared in its class, "static thread_local T* OverriddenProperties;"), and an object
    // defined here whose constructor is trivial or not constant. Not one with a constant
    // initializer, nor a number defined here with none (zero).
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "thread_local int ci = 5;\n"
                      "extern thread_local int ext;\n"
                      "thread_local int noinit;\n"
                      "struct P { static thread_local int* sp; static thread_local int* sp2; };\n"
                      "thread_local int* P::sp2 = nullptr;\n"
                      "struct Z { int a; };\n"
                      "thread_local Z zz;\n"
                      "struct C { constexpr C() : a(1) {} int a; };\n"
                      "thread_local C cc;\n"
                      "int a() { return ci; }\n"
                      "int b() { return ext; }\n"
                      "int c() { return noinit; }\n"
                      "int d() { return *P::sp; }\n"
                      "int e() { return *P::sp2; }\n"
                      "int g() { return zz.a; }\n"
                      "int h() { return cc.a; }\n"));
    arena_reset(&f.out_arena);
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    const char* text = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    const char* names[] = {"a", "b", "c", "d", "e", "g", "h"};
    const bool asks[] = {false, true, false, true, false, true, false};
    for (u32 i = 0; i < 7; ++i) {
        char head[64];
        std::snprintf(head, sizeof(head), "@\"?%s@@YAHXZ\"()", names[i]);
        const char* at = std::strstr(text, head);
        CHECK(at != nullptr);
        if (at == nullptr) continue;
        const char* end = std::strstr(at, "\n}\n");
        const char* call = std::strstr(at, "call void @__dyn_tls_on_demand_init()");
        bool asked = call != nullptr && end != nullptr && call < end;
        if (asked != asks[i]) fail(__FILE__, __LINE__, names[i]);
    }
    fixture_end(&f);
}

TEST(ir_share_index_pads_inline_functions_and_lists_them) {
    // With IrOptions::share_index (tools/bench/share_inline.py): each inline function defined in
    // its COMDAT gets a linkage field as wide as "available_externally", and a line of the index
    // with where that field and its " comdat" are, its body's lines and its name. A dynamic
    // initializer is not listed, nor is a function not inline. Without the option the module is
    // as before.
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "inline int Twice(int x) { int y = x * 2; return y; }\n"
                      "int Seed();\n"
                      "inline int Global = Seed();\n"
                      "int use() { return Twice(3) + Global; }\n"));
    IrStats stats = {};
    IrOptions options = {};
    options.no_debug_info = true;
    arena_reset(&f.out_arena);
    const char* plain = push_str(&f.arena, ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options)).data;
    Arena index = {};
    REQUIRE(arena_init(&index, {.reserve_size = megabytes(1), .name = "share index"}));
    options.share_index = &index;
    arena_reset(&f.out_arena);
    Str shared = ir_emit_module(&f.sema, &f.out_arena, &f.arena, &stats, options);
    const char* text = push_str(&f.arena, shared).data;
    const char* list = push_str(&f.arena, Str{reinterpret_cast<const char*>(index.base), arena_pos(&index)}).data;
    CHECK(std::strstr(plain, "define linkonce_odr dso_local i32 @\"?Twice@@YAHH@Z\"(i32 %a0) comdat {") != nullptr);
    const char* define = std::strstr(text, "define linkonce_odr         dso_local i32 @\"?Twice@@YAHH@Z\"(i32 %a0) comdat {");
    REQUIRE(define != nullptr);
    CHECK(std::strstr(text, "define linkonce_odr dso_local void @\"??__EGlobal@@3HA@@YAXXZ\"() comdat {") != nullptr);
    CHECK(std::strlen(text) == std::strlen(plain) + 8);
    // "complete 1", then one line: the field's offset, the " comdat" one, the body's lines, the name.
    unsigned long long field = 0, comdat = 0, lines = 0;
    char name[64] = {};
    CHECK(std::strncmp(list, "complete 1\n", 11) == 0);
    REQUIRE(std::sscanf(list + 11, "%llu %llu %llu %63s", &field, &comdat, &lines, name) == 4);
    CHECK(std::strcmp(name, "?Twice@@YAHH@Z") == 0);
    CHECK(field == static_cast<unsigned long long>(define - text) + 7);
    CHECK(std::strncmp(text + field, "linkonce_odr         dso_local", 30) == 0);
    CHECK(std::strncmp(text + comdat, " comdat {", 9) == 0);
    CHECK(lines >= 3);
    CHECK(std::strchr(list + 11, '\n') == list + std::strlen(list) - 1);  // (one function)
    arena_destroy(&index);
    fixture_end(&f);
}

TEST(sema_expression_types_match_clang_on_every_case) {
    Fixture f = {};
    fixture_begin(&f);
    for (const TypeCase& c : kTypeCases) {
        bool ok = analyse(&f, c.text);
        arena_reset(&f.out_arena);
        Str actual = sema_print_expression_types(&f.sema, &f.out_arena);
        if (!ok || !str_eq(actual, to_str(c.expected))) {
            fail(__FILE__, __LINE__, c.name);
            fail(__FILE__, __LINE__, c.expected);
            fail(__FILE__, __LINE__, push_str(&f.arena, actual).data);
        }
    }
    fixture_end(&f);
}

TEST(sema_gives_an_array_its_bound_from_its_initializer) {
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "const char text[] = \"abcd\";\nint numbers[] = {1, 2, 3};\nconst wchar_t wide[] = L\"ab\";\nextern int open[];\n"
                      "void f() { sizeof(text); sizeof(numbers); sizeof(wide); }\n"));
    arena_reset(&f.out_arena);
    Str actual = sema_print_expression_types(&f.sema, &f.out_arena);
    CHECK(str_eq(actual, str_lit("f\tCompound Sizeof@unsigned~long~long Sizeof@unsigned~long~long Sizeof@unsigned~long~long\n")));
    // The declared types themselves.
    u32 found = 0;
    for (u32 decl = 1; decl < f.parser.decls.count; ++decl) {
        if (f.parser.decls.data[decl].kind != DeclKind::Var) continue;
        QualType type = sema_decl_type(&f.sema, decl);
        const Type& array = type_of(&f.sema, type_of(&f.sema, type).canonical);
        CHECK(array.kind == TypeKind::Array);
        u64 want[] = {5, 3, 3, 0};
        CHECK_EQ(array.b, want[found]);
        CHECK_EQ((array.flags & kTypeIncomplete) != 0, found == 3);
        ++found;
    }
    CHECK_EQ(found, 4u);
    fixture_end(&f);
}

TEST(sema_says_why_a_record_is_not_laid_out) {
    Fixture f = {};
    fixture_begin(&f);

    // A type this stage works out: decltype of an expression, outside any template.
    CHECK(analyse(&f, "struct HasDecltype { decltype(1 + 2) x; };\nstruct Fine { int x; };\n"));
    Str both = layouts(&f);
    CHECK(std::strstr(push_str(&f.arena, both).data, "struct HasDecltype") != nullptr);

    // A constexpr function that throws, which has no value.
    CHECK(analyse(&f, "constexpr int count() { throw 3; return 4; }\nstruct Calls { int a[count()]; };\n"));
    CHECK(not_laid_out(&f, "call", "struct Calls"));

    // A type trait that needs more than overload resolution (whether the constructor chosen can
    // throw, where its noexcept has a condition the evaluator does not follow). The
    // specialization that asks is named with its arguments, and so is not laid out either.
    CHECK(analyse(&f, "constexpr bool quiet() { throw 3; return false; }\n"
                      "struct A { A(int) noexcept(quiet()); };\ntemplate <class T> struct Asks { char c[__is_nothrow_constructible(T, int) ? 1 : 2]; };\n"
                      "struct Uses { Asks<A> a; };\n"));
    CHECK(not_laid_out(&f, "trait", "struct Uses"));
    CHECK(not_laid_out(&f, "trait", "struct Asks<struct A>"));
    CHECK_EQ(f.sema.stats.instance_records, 1u);
    CHECK_EQ(f.sema.stats.instance_laid_out, 0u);

    // A class template that is declared and never defined.
    CHECK(analyse(&f, "template <class T> struct Declared;\nstruct Holds { Declared<int>* p; };\nstruct Needs { Declared<int> d; };\n"));
    CHECK(not_laid_out(&f, "incomplete", "struct Needs"));
    Str text = layouts(&f);
    CHECK(str_eq(text, str_lit("         0 | struct Holds\n         0 |   Declared<int> * p\n           | [sizeof=8, align=8,\n"
                               "           |  nvsize=8, nvalign=8]\n\n")));

    // A class inside a function template: laid out once for each instantiation, by clang.
    CHECK(analyse(&f, "template <class T> void f() { struct Local { T t; }; }\n"));
    CHECK(not_laid_out(&f, "in-template", "struct Local"));

    // Through an alias template the two parameters are one type: it does override.
    CHECK(analyse(&f,
                  "template <class T> struct Box { T value; };\ntemplate <class T> using Alias = Box<T>;\n"
                  "struct Base { virtual void f(Box<int>&); };\nstruct Same : Base { void f(Alias<int>&); int m; };\n"));
    layouts(&f);
    CHECK_EQ(f.sema.stats.laid_out, 2u);

    // An alignas that cannot be evaluated is not taken for no alignas.
    CHECK(analyse(&f, "constexpr int big() { throw 3; return 8; }\nstruct alignas(big()) Wide { char c; };\n"
                      "struct HasWide { Wide w; };\nstruct Field { alignas(big()) char c; };\n"));
    CHECK(not_laid_out(&f, "call", "struct Wide"));
    CHECK(not_laid_out(&f, "call", "struct HasWide"));
    CHECK(not_laid_out(&f, "call", "struct Field"));

    fixture_end(&f);
}

// A specialization is made once, whatever names it, and instantiated only where something
// needs its definition.
TEST(sema_instantiates_a_template_once_and_on_demand) {
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, "template <class T> struct Box { T value; };\ntypedef int Int;\n"
                      "struct A { Box<int> a; Box<Int> b; Box<const Int>* c; Box<long>* d; };\nstruct B { Box<int> e; };\n"));
    Str text = layouts(&f);
    // Box<int> once, though three fields have it; Box<const int> and Box<long> are only
    // pointed to, so they are named and never instantiated.
    CHECK_EQ(f.sema.stats.instance_records, 1u);
    CHECK_EQ(f.sema.stats.instance_laid_out, 1u);
    CHECK_EQ(f.sema.stats.laid_out, 2u);
    const char* box = "         0 | struct Box<int>\n         0 |   int value\n           | [sizeof=4, align=4,\n           |  nvsize=4, nvalign=4]\n\n";
    u64 found = 0;
    Str want = to_str(box);
    for (u64 i = 0; i + want.len <= text.len; ++i) found += memcmp(text.data + i, want.data, want.len) == 0 ? 1 : 0;
    CHECK_EQ(found, 1u);

    // An explicit specialization is a class like any other: laid out because it is defined.
    CHECK(analyse(&f, "template <class T> struct Box { T value; };\ntemplate <> struct Box<bool> { char bits; };\n"));
    text = layouts(&f);
    CHECK(str_eq(text, str_lit("         0 | struct Box<_Bool>\n         0 |   char bits\n           | [sizeof=1, align=1,\n"
                               "           |  nvsize=1, nvalign=1]\n\n")));
    fixture_end(&f);
}

// clang prints a value argument that equals its parameter's default, or leaves it out, by
// whether the first mention of the specialization wrote it.
TEST(sema_prints_a_defaulted_value_argument_as_first_written) {
    Fixture f = {};
    fixture_begin(&f);
    const char* source = "template <class T, int N = 4> struct Arr { T items[N]; };\n";
    char text[512];

    snprintf(text, sizeof(text), "%sstruct Uses { Arr<char> a; Arr<char, 4> b; };\n", source);
    CHECK(analyse(&f, text));
    Str dump = layouts(&f);
    CHECK(memcmp(dump.data, "         0 | struct Arr<char>\n", 30) == 0);

    snprintf(text, sizeof(text), "%sstruct Uses { Arr<char, 4> a; Arr<char> b; };\n", source);
    CHECK(analyse(&f, text));
    dump = layouts(&f);
    CHECK(memcmp(dump.data, "         0 | struct Arr<char, 4>\n", 33) == 0);

    // For a comparison that accepts either, the argument is marked.
    CHECK(analyse(&f, text));
    f.sema.options.mark_defaulted_values = 1;
    dump = layouts(&f);
    CHECK(memcmp(dump.data, "         0 | struct Arr<char`[, 4]`>\n", 37) == 0);

    // A default that is a type is always left out.
    CHECK(analyse(&f, "template <class T, class U = int> struct Two { T t; U u; };\nstruct Uses { Two<char, int> a; };\n"));
    dump = layouts(&f);
    CHECK(memcmp(dump.data, "         0 | struct Two<char>\n", 30) == 0);
    fixture_end(&f);
}

// With SemaOptions::trace, a record that is not laid out says which member stopped it.
TEST(sema_traces_what_stops_a_layout) {
    Fixture f = {};
    fixture_begin(&f);
    Arena trace = {};
    REQUIRE(arena_init(&trace, {.reserve_size = megabytes(1), .name = "sema test trace"}));
    CHECK(analyse(&f, "template <class T> struct Box { T value; decltype(not_declared(1 + 2)) second; };\nstruct Uses {\n    int first;\n    Box<int> boxed;\n};\n"));
    f.sema.options.trace = &trace;
    layouts(&f);
    Str text = Str{reinterpret_cast<const char*>(trace.base), trace.pos};
    Str want = str_lit("substitution: struct Box<int> member second at main.cpp:1\nsubstitution: struct Uses member boxed at main.cpp:4\n");
    CHECK(str_eq(text, want));
    f.sema.options.trace = nullptr;
    arena_destroy(&trace);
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

// How many of what `text` is told are of `code`, with `warnings` on.
u32 told(const char* text, u64 warnings, DiagCode code) {
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f, text));
    f.sema.options.warnings.words[0] = warnings;
    sema_print_expression_types(&f.sema, &f.out_arena);
    u32 count = 0;
    for (u32 i = 0; i < f.sema.diags.count; ++i) count += f.sema.diags.data[i].code == static_cast<u16>(code) ? 1u : 0u;
    fixture_end(&f);
    return count;
}

TEST(sema_warns_of_a_thrown_away_result_that_must_be_used) {
    const char* text =
        "struct [[nodiscard]] Must { int v; };\n"
        "Must make(); Must& ref(); void none();\n"
        "[[nodiscard]] int number(); [[nodiscard]] int number(int); int number(char);\n"
        "struct C { C(); [[nodiscard]] C(int); __attribute__((warn_unused_result)) C(long); };\n"
        "[[maybe_unused]] int quiet(int nodiscard); int by_parameter(int a [[nodiscard]]);\n"
        "void f() {\n"
        "    quiet(1); by_parameter(1); Must(make());\n"  // (the argument's own result is used: nothing)
        "    make(); number(); number(1); C(1);\n"  // four
        "    ref(); none(); number('a'); C(); C(2L); (void)make(); (void)number(); int a = number();\n"
        "}\n";
    CHECK_EQ(told(text, kWarnUnusedResult, DiagCode::UnusedResult), 4u);
    CHECK_EQ(told(text, 0u, DiagCode::UnusedResult), 0u);
}

TEST(sema_warns_of_a_deprecated_member_and_not_of_its_neighbours) {
    const char* text =
        "struct S { [[deprecated]] int old; int fresh; [[deprecated]] void over(int); void over(double);\n"
        "    struct { [[deprecated]] int inner; int other; } nested; };\n"
        "enum E { A [[deprecated]], B };\n"
        "int param(int a [[deprecated]]); int after(int) __attribute__((deprecated));\n"
        "void f(S s) {\n"
        "    s.old = 1; s.over(1); E e = A; after(1); param(1);\n"  // four
        "    s.fresh = 1; s.over(1.0); s.nested.other = 1; e = B;\n"
        "}\n";
    CHECK_EQ(told(text, kWarnDeprecatedDeclarations, DiagCode::DeprecatedDeclaration), 4u);
}

TEST(sema_warns_of_a_variable_that_is_only_written) {
    const char* text =
        "struct S { int v; };\n"
        "void f(int p, int q, int& r) {\n"
        "    int a; a = 1; int b = 0; b += 2; int c = 0; c++; q = 3;\n"  // a, b, c and q
        "    int d = 0; d = 1; int e = d; int g; g = (e = 2); volatile int h = 0; h++; r = 1;\n"  // g
        "    S s; s = S(); __attribute__((unused)) int i; i = 0; int j = 0; (void)j; p = p + 1;\n"
        "}\n";
    CHECK_EQ(told(text, kWarnUnusedButSetVariable, DiagCode::UnusedButSetVariable), 4u);
    CHECK_EQ(told(text, kWarnUnusedButSetParameter, DiagCode::UnusedButSetParameter), 1u);
}

TEST(sema_says_nothing_of_a_variable_that_may_be_read) {
    const char* text =
        "int g(); void f([[maybe_unused]] int p, [[maybe_unused, gnu::unused]] int q) {\n"
        "    p = 1; q = 1; [[maybe_unused]] int a, b; a = 1; b = 1; [[gnu::unused]] int c; c = 1; [[maybe_unused]] int u;\n"
        "    int d; d = 1; auto l = [d] {}; if (int e = g()) e = 1; while (int w = g()) w = 0;\n"
        "    int h; g(), h = 1; int i; ((i = 2)); int j = 0; for (;; j++, g()) {} int arr[2] = {}; for (int x : arr) x = 1;\n"
        "}\n";
    CHECK_EQ(told(text, kWarnUnusedButSetVariable, DiagCode::UnusedButSetVariable), 0u);
    CHECK_EQ(told(text, kWarnUnusedButSetParameter, DiagCode::UnusedButSetParameter), 0u);
    CHECK_EQ(told(text, kWarnUnusedVariable, DiagCode::UnusedVariable), 1u);  // (as clang: "l")
    CHECK_EQ(told("void f(int a, int b) { a == b, a; }\n", kWarnUnusedComparison, DiagCode::UnusedComparison), 0u);
}

TEST(sema_warns_of_unused_locals_in_members_lambdas_and_local_classes) {
    const char* text =
        "int g();\n"
        "struct S { void f() { int a; int b; b = 1; } struct T { void h() { int c = 0; } }; };\n"  // a, c; b
        "void f() {\n"
        "    auto l = [](int p) { int d; int e; e = 1; p = 2; [] { int deep; }(); };\n"  // l, d, deep; e and p
        "    struct L { void m() { static int once = g(); } };\n"  // once
        "}\n";
    CHECK_EQ(told(text, kWarnUnusedVariable, DiagCode::UnusedVariable), 6u);
    CHECK_EQ(told(text, kWarnUnusedButSetVariable, DiagCode::UnusedButSetVariable), 2u);
    CHECK_EQ(told(text, kWarnUnusedButSetParameter, DiagCode::UnusedButSetParameter), 1u);
}

TEST(sema_warns_of_locals_in_templates_and_of_a_condition_variable) {
    const char* text =
        "int* g();\n"
        "template <class T> struct B { void f() { int x; auto l = [] { int y; }; } };\n"
        "template <class T> void t() { auto l = [] { int y; int z; z = 1; }; struct Z { void m() { int w; } }; }\n"
        "struct M { void m() { int z; int y; y = 1;\n#pragma unused(z, y)\n} };\n"
        "struct S { void f() { if (int* p = g()) {} else if (int* q = g()) {} while (int* r = g()) {} } };\n";
    // (As clang: a template's local whose type no parameter is in, x, w and the two lambdas' y. The pragma below is another function's.
    // Each condition's variable that nothing names is "set but not used" to clang 20, though clang 18 says nothing: p, q and r.)
    CHECK_EQ(told(text, kWarnUnusedVariable, DiagCode::UnusedVariable), 4u);
    CHECK_EQ(told(text, kWarnUnusedButSetVariable, DiagCode::UnusedButSetVariable), 3u);
}

TEST(sema_says_nothing_of_a_handler_a_captured_or_an_if_exists_variable) {
    const char* text =
        "struct M { void f() { int k = 1; auto l = [k] {}; auto r = [&k] {}; try {} catch (int e) {} } };\n"
        "void c() { int n = 1; auto l = [&] { n = 2; }; int m = 1; auto r = [&, n] { m = 2; }; }\n"
        "void p() { int x; int y; __if_exists(M::f) { y = x; } __if_not_exists(M::zz) { (void)x; } }\n";
    // (As clang: nothing of k, n or e, but the two "l" and the two "r" are never used.)
    CHECK_EQ(told(text, kWarnUnusedVariable, DiagCode::UnusedVariable), 4u);
    CHECK_EQ(told(text, kWarnUnusedButSetVariable, DiagCode::UnusedButSetVariable), 0u);
}

TEST(sema_warns_of_unused_arrays_references_and_deduced_variables) {
    const char* text =
        "struct P { int x; }; int gi; int f();\n"
        "void a() { int& r = gi; int b[4] = {1}; int c[2]; auto n = f(); auto* p = &gi; const auto& q = gi; int P::* m = &P::x; auto x = 1.0; }\n"  // eight
        "struct D { ~D(); }; D make(); void b() { D d[2]; const D& t = make(); auto v = make(); [[maybe_unused]] int u[2]; }\n";
    CHECK_EQ(told(text, kWarnUnusedVariable, DiagCode::UnusedVariable), 8u);
}

TEST(sema_warns_of_a_delete_that_does_not_reach_the_derived_destructor) {
    const char* text =
        "struct A { virtual void f(); }; struct B { virtual void f() = 0; }; struct C { virtual ~C(); virtual void f(); };\n"
        "struct D final { virtual void f(); }; struct E : A { }; struct F : C { }; struct P { int x; }; template <class T> struct U { void f(T* p) { delete p; } };\n"
        "void g(A* a, B* b, C* c, D* d, E* e, F* f, P* p, A* many) { delete a; delete b; delete c; delete d; delete e; delete f; delete p; delete[] many; }\n";
    CHECK_EQ(told(text, kWarnDeleteNonVirtualDtor, DiagCode::DeleteNonVirtualDtor), 2u);  // a, e
    CHECK_EQ(told(text, kWarnDeleteAbstractNonVirtualDtor, DiagCode::DeleteAbstractNonVirtualDtor), 1u);  // b
    CHECK_EQ(told(text, 0u, DiagCode::DeleteNonVirtualDtor), 0u);
}

TEST(sema_warns_of_a_declaration_that_hides_another) {
    const char* text =
        "int g; namespace M { int nv; }\n"
        "struct S { int m; static int sm; void f(int m) {} static void st() { int m; int sm; } void h() { int g; } };\n"  // m, sm, g
        "void a(int p) { int x; { int x; int p; } if (int q = 1) { { int q; } } }\n"  // x, p, q
        "namespace M { void c() { int nv; } }\n"  // nv
        "struct P { int x, y; }; P get(); struct Q { int a; void f() { auto [a, b] = get(); } };\n";  // a
    CHECK_EQ(told(text, kWarnShadow, DiagCode::ShadowedMember), 3u);
    CHECK_EQ(told(text, kWarnShadow, DiagCode::ShadowedLocal), 3u);
    CHECK_EQ(told(text, kWarnShadow, DiagCode::ShadowedGlobal), 2u);
    CHECK_EQ(told(text, kWarnAll, DiagCode::ShadowedLocal), 0u);
}

TEST(sema_says_nothing_of_what_clang_does_not_call_hidden) {
    const char* text =
        "int g; struct E { int k; E(int k) : k(k) {} };\n"
        "void b() { int y = 0; auto l = [] { int y; int g; }; auto k = [](int y) {}; struct L { void m() { int y; } }; }\n"
        "namespace N { void c() { int g; } }\n"
        "void d(int later); void e() { int later; } int later; void h() { try {} catch (int g) {} int w; }\n"
        "template <class T> void t(T g) {}\n";
    CHECK_EQ(told(text, kWarnShadow, DiagCode::ShadowedMember), 0u);
    CHECK_EQ(told(text, kWarnShadow, DiagCode::ShadowedLocal), 0u);
    // (The parameter "g" of the template is said to hide the global one, as clang 20 says with nothing instantiated.)
    CHECK_EQ(told(text, kWarnShadow, DiagCode::ShadowedGlobal), 1u);
}

TEST(sema_warns_of_a_comparison_whose_result_is_thrown_away) {
    const char* text =
        "struct A { bool operator==(const A&); void operator!=(int); };\n"
        "#define EQ(x, y) (x) == (y)\n"
        "void f(int x, A a) {\n"
        "    x == 1; x < 2; a == a;\n"  // three
        "    (void)(x == 1); bool b = x != 1; a != 1; EQ(x, 5); x = x >= 1;\n"
        "}\n";
    CHECK_EQ(told(text, kWarnUnusedComparison, DiagCode::UnusedComparison), 3u);
}

TEST(format_warnings_of_printf_calls) {
    Fixture f = {};
    fixture_begin(&f);
    CHECK(analyse(&f,
                  "int printf(const char*, ...);\nenum class E { a };\nvoid f(int i, double d, const char* s) {\n"
                  "    printf(\"%y\", i);\n    printf(\"%\", i);\n    printf(\"%#d\", i);\n    printf(\"%*d\", d, i);\n"
                  "    printf(\"%d\\0x\", i);\n    printf(\"%Lf\", d);\n    printf(\"%d\", E::a);\n"
                  "    printf(\"%hs %lf %I64d %-05.2f %+i\", s, d, 1LL, d, i);\n}\n"));
    f.sema.options.warnings.words[0] = kWarnFormat;
    f.sema.options.warnings.words[1] = kMoreFormatPedantic;  // (a scoped enumeration is said under it alone)
    sema_print_expression_types(&f.sema, &f.out_arena);
    const DiagCode wanted[] = {DiagCode::FormatInvalidSpecifier, DiagCode::FormatIncompleteSpecifier, DiagCode::FormatMeaninglessModifier, DiagCode::FormatStarNotInt,
                               DiagCode::FormatEmbeddedNul, DiagCode::FormatArgumentType, DiagCode::FormatArgumentType};
    CHECK_EQ(f.sema.diags.count, 7u);
    for (u32 i = 0; i < 7 && i < f.sema.diags.count; ++i) CHECK_EQ(f.sema.diags.data[i].code, static_cast<u16>(wanted[i]));
    fixture_end(&f);
}

TEST(warning_flags_turn_warnings_on_and_off_in_order) {
    u64 w = 0;
    CHECK_EQ(sema_apply_warning_flag(w, str_lit("/W4")), 0u);
    CHECK_EQ(sema_apply_warning_flag(w, str_lit("-Wno-such-warning")), 0u);
    w = sema_apply_warning_flag(w, str_lit("-Wall"));
    CHECK((w & kWarnUnusedVariable) != 0);
    w = sema_apply_warning_flag(w, str_lit("-Wno-unused-variable"));
    CHECK((w & kWarnUnusedVariable) == 0);
    w = sema_apply_warning_flag(w, str_lit("-Wno-format"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-unused-label"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-tautological-compare"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-inaccessible-base"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-unused-result"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-unused-comparison"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-delete-non-virtual-dtor"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-unused-but-set-variable"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-reorder"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-parentheses"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-infinite-recursion"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-move"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-char-subscripts"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-bool-operation"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-bitwise-op-parentheses"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-self-assign"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-range-loop-construct"));
    w = sema_apply_warning_flag(w, str_lit("-Wno-overloaded-virtual"));
    CHECK_EQ(w & kWarnAll, 0u);
    CHECK((w & kWarnReturnType) != 0);
    w = sema_apply_warning_flag(w | kWarnDangling, str_lit("-Wno-all"));
    CHECK_EQ(w, u64{kWarnDangling});
    w = 0;
    w = sema_apply_warning_flag(w, str_lit("-Wunused"));
    CHECK((w & kWarnUnusedVariable) != 0);
    CHECK((w & kWarnDeprecatedDeclarations) == 0);
    w = sema_apply_warning_flag(w, str_lit("-Wdeprecated"));
    CHECK((w & kWarnDeprecatedDeclarations) != 0);
    w = sema_apply_warning_flag(w, str_lit("-Wno-deprecated-declarations"));
    CHECK((w & kWarnDeprecatedDeclarations) == 0);
    // Of what "-Wall" is, "-Wno-all" leaves on what is no part of clang's group.
    CHECK_EQ(sema_apply_more_warning_flag(kMoreClangDefault | kMoreMissingBraces, str_lit("-Wno-all")) & (kMoreMissingBraces | kMoreWarningDirective), u64{kMoreWarningDirective});
}

TEST(every_warning_a_flag_turns_off_has_that_flags_name) {
    // What "[-W<name>]" after its text says (sema_messages.cpp, sema_warning_name): the way to turn it off.
    for (u32 i = 1; i < 2048; ++i) {
        const DiagCode code = static_cast<DiagCode>(i);
        if ((sema_warning_bit(code) | sema_more_warning_bit(code) | sema_third_warning_bit(code)) == 0) continue;
        if (sema_warning_name(code).len == 0) std::printf("DiagCode %u has no name: %s\n", i, sema_diag_text(code));
        CHECK(sema_warning_name(code).len != 0);
    }
}

TEST(warnings_are_errors_as_the_flags_say) {
    WarningsAsErrors as = {};
    char buffer[80] = {};
    CHECK(!sema_warning_is_error(as, WarningSet{{kWarnShadow, 0}}));
    // "-Werror=x" turns x on too, and holds whatever "-Wno-error" says of all.
    CHECK(str_eq(sema_apply_error_flag(&as, str_lit("-Werror=shadow"), buffer), str_lit("-Wshadow")));
    sema_apply_error_flag(&as, str_lit("-Wno-error"), buffer);
    CHECK(sema_warning_is_error(as, WarningSet{{kWarnShadow, 0}}) && !sema_warning_is_error(as, WarningSet{{kWarnFormat, 0}}));
    sema_apply_error_flag(&as, str_lit("-Wno-error=missing-braces"), buffer);
    sema_apply_error_flag(&as, str_lit("-Werror"), buffer);
    CHECK(sema_warning_is_error(as, WarningSet{{kWarnFormat, 0}}) && sema_warning_is_error(as, WarningSet{{0, kMoreWarningDirective}}));
    CHECK(!sema_warning_is_error(as, WarningSet{{0, kMoreMissingBraces}}) && !sema_warning_is_error(as, WarningSet{{0, kMorePragmaMessage}}));
    sema_apply_error_flag(&as, str_lit("-Wno-error=shadow"), buffer);
    CHECK(!sema_warning_is_error(as, WarningSet{{kWarnShadow, 0}}));
}
