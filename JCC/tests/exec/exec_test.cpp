// Unit tests for the build scheduler: the JSON reader, command-line text, the dependency graph and
// its analysis, and the scheduler (with a stand-in for running processes). Any platform.
#include "base/arena.h"
#include "base/atomic.h"
#include "exec/cmdline.h"
#include "exec/graph.h"
#include "exec/history.h"
#include "exec/json.h"
#include "exec/plan.h"
#include "exec/report.h"
#include "exec/run.h"
#include "exec/text.h"
#include "exec/uba.h"
#include "server/os.h"

#include <cstdio>
#include <cstring>
#include <initializer_list>
#ifndef _WIN32
#include <sys/stat.h>
#include <sys/time.h>
#endif

using namespace uc;
using namespace uc::exec;

static int g_failures;
#define CHECK(x)                                                    \
    do {                                                            \
        if (!(x)) {                                                 \
            printf("FAILED %s:%d: %s\n", __FILE__, __LINE__, #x); \
            ++g_failures;                                           \
        }                                                           \
    } while (0)

static Str s(const char* text) { return str_from_cstr(text); }
static bool same(Str a, const char* b) { return str_eq(a, s(b)); }

// ---------------------------------------------------------------- JSON

static void test_json_values(Arena* arena) {
    JsonReader r = {};
    json_begin(&r, s("\xEF\xBB\xBF{ \"a\": 1, \"b\": -2.5e1, \"c\": \"x\\\\y\\n\\u00e9\\ud83d\\ude00\", \"d\": true,"
                     " \"e\": [1, [2, {\"k\": null}], \"s\"], \"f\": false, \"g\": null, \"h\": [] , \"i\": {} }"));
    CHECK(json_object_begin(&r));
    Str key = {};
    double number = 0;
    bool flag = false;
    Str text = {};

    CHECK(json_object_next(&r, arena, &key) && same(key, "a"));
    CHECK(json_number(&r, &number) && number == 1);
    CHECK(json_object_next(&r, arena, &key) && same(key, "b"));
    CHECK(json_number(&r, &number) && number == -25);
    CHECK(json_object_next(&r, arena, &key) && same(key, "c"));
    CHECK(json_string(&r, arena, &text) && same(text, "x\\y\n\xC3\xA9\xF0\x9F\x98\x80"));
    CHECK(json_object_next(&r, arena, &key) && same(key, "d"));
    CHECK(json_bool(&r, &flag) && flag);
    CHECK(json_object_next(&r, arena, &key) && same(key, "e"));
    CHECK(json_skip(&r));
    CHECK(json_object_next(&r, arena, &key) && same(key, "f"));
    CHECK(json_bool(&r, &flag) && !flag);
    CHECK(json_object_next(&r, arena, &key) && same(key, "g"));
    CHECK(json_null(&r));
    CHECK(json_object_next(&r, arena, &key) && same(key, "h"));
    CHECK(json_array_begin(&r) && !json_array_next(&r));
    CHECK(json_object_next(&r, arena, &key) && same(key, "i"));
    CHECK(json_object_begin(&r) && !json_object_next(&r, arena, &key));
    CHECK(!json_object_next(&r, arena, &key));
    CHECK(r.error == nullptr);
}

static void test_json_arrays(Arena* arena) {
    JsonReader r = {};
    json_begin(&r, s("[[1,2],[],[3]]"));
    u32 outer = 0;
    double sum = 0;
    CHECK(json_array_begin(&r));
    while (json_array_next(&r)) {
        ++outer;
        CHECK(json_array_begin(&r));
        while (json_array_next(&r)) {
            double value = 0;
            CHECK(json_number(&r, &value));
            sum += value;
        }
    }
    CHECK(outer == 3 && sum == 6 && r.error == nullptr);
    (void)arena;
}

static bool json_fails(Arena* arena, const char* text) {
    JsonReader r = {};
    json_begin(&r, s(text));
    Str key = {};
    Str value = {};
    json_object_begin(&r);
    while (json_object_next(&r, arena, &key)) json_string(&r, arena, &value);
    return r.error != nullptr;
}

static void test_json_errors(Arena* arena) {
    CHECK(json_fails(arena, ""));
    CHECK(json_fails(arena, "[]"));
    CHECK(json_fails(arena, "{\"a\": \"b\""));
    CHECK(json_fails(arena, "{\"a\": \"b\" \"c\": \"d\"}"));
    CHECK(json_fails(arena, "{\"a\" \"b\"}"));
    CHECK(json_fails(arena, "{\"a\": \"unterminated}"));
    CHECK(json_fails(arena, "{\"a\": \"bad \\q escape\"}"));
    CHECK(json_fails(arena, "{\"a\": \"bad \\u12 escape\"}"));
    CHECK(json_fails(arena, "{\"a\": 5}"));
    CHECK(!json_fails(arena, "{\"a\": \"b\", \"c\": \"d\"}"));

    // After an error nothing more is read.
    JsonReader r = {};
    json_begin(&r, s("{\"a\": tru}"));
    Str key = {};
    bool flag = false;
    json_object_begin(&r);
    json_object_next(&r, arena, &key);
    CHECK(!json_bool(&r, &flag));
    const char* at = r.at;
    CHECK(!json_skip(&r) && !json_object_next(&r, arena, &key) && r.at == at);
}

// ---------------------------------------------------------------- command lines and paths

static void check_args(Arena* arena, const char* line, std::initializer_list<const char*> expected) {
    ArgCursor cursor = args_begin(s(line));
    Str arg = {};
    for (const char* want : expected) {
        bool got = args_next(&cursor, arena, &arg);
        CHECK(got);
        if (!got) return;
        if (!same(arg, want)) printf("  args of [%s]: got [%s], want [%s]\n", line, arg.data, want);
        CHECK(same(arg, want));
        CHECK(arg.data[arg.len] == '\0');
    }
    CHECK(!args_next(&cursor, arena, &arg));
}

static void test_args(Arena* arena) {
    check_args(arena, "", {});
    check_args(arena, "  \t\r\n ", {});
    check_args(arena, "a b\tc\r\nd", {"a", "b", "c", "d"});
    check_args(arena, "/I \"Runtime/Core/Public\"", {"/I", "Runtime/Core/Public"});
    check_args(arena, "/Fo\"../a b/x.obj\" /DNAME=\"quoted value\"", {"/Fo../a b/x.obj", "/DNAME=quoted value"});
    check_args(arena, "\"C:\\dir\\\\\" next", {"C:\\dir\\", "next"});
    check_args(arena, "a\\\\b \"c\\\"d\" \"e\\\\\\\"f\"", {"a\\\\b", "c\"d", "e\\\"f"});
    check_args(arena, "/DX=\\\"str\\\"", {"/DX=\"str\""});
    check_args(arena, "\"\" x", {"", "x"});
    check_args(arena, "/C \"copy /Y \"a\" \"b\" 1>nul\"", {"/C", "copy /Y a b 1>nul"});
}

static void test_put_arg(Arena* arena) {
    const char* cases[] = {"plain", "", "two words", "quote\"inside", "trailing\\", "space and trailing\\",
                           "back\\\\slashes\\\"mixed here", "C:\\Program Files\\x\\", "tab\there"};
    Text line = {};
    text_init(&line, arena);
    for (const char* text : cases) put_arg(&line, s(text));
    ArgCursor cursor = args_begin(text_str(&line));
    Str arg = {};
    for (const char* text : cases) {
        CHECK(args_next(&cursor, arena, &arg));
        if (!same(arg, text)) printf("  put_arg round trip: got [%s], want [%s]\n", arg.data, text);
        CHECK(same(arg, text));
    }
    CHECK(!args_next(&cursor, arena, &arg));
}

static void test_paths(Arena* arena) {
    CHECK(same(path_normalize(arena, s("D:\\Engine\\Source"), s("../Intermediate/X/A.cpp.obj")),
               "d:/engine/intermediate/x/a.cpp.obj"));
    CHECK(same(path_normalize(arena, s("D:\\Engine\\Source"), s("Runtime\\.\\Core//Public/")),
               "d:/engine/source/runtime/core/public"));
    CHECK(same(path_normalize(arena, s("D:\\Engine\\Source"), s("C:/Other/File.H")), "c:/other/file.h"));
    CHECK(same(path_normalize(arena, s("D:\\A"), s("..\\..\\..\\x")), "d:/x"));
    CHECK(same(path_normalize(arena, s("/work/src"), s("../out/a.o")), "/work/out/a.o"));
    CHECK(same(path_normalize(arena, s("/work/src"), s("/abs/b.o")), "/abs/b.o"));
    CHECK(same(path_normalize(arena, s(""), s("rel/x")), "/rel/x"));
    CHECK(same(path_leaf(s("a/b\\c.obj")), "c.obj") && same(path_leaf(s("c.obj")), "c.obj"));
    CHECK(same(path_parent_leaf(s("a/b\\c.obj")), "b") && same(path_parent_leaf(s("c.obj")), ""));
    CHECK(path_ends_with(s("x/Dir\\File.PCH"), s("dir/file.pch")) && !path_ends_with(s("a.pch"), s("b.pch")));
    CHECK(!path_ends_with(s("ch"), s(".pch")));
}

// ---------------------------------------------------------------- the dependency graph

// A small build in the shape UBT exports: a PCH, three translation units that use it (two with
// the same settings, one with an extra define), one without it, a link and a copy step.
static const char kBuild[] = R"json({
  "Environment": { "JCC_TEST_VAR": "value with \"quotes\"", "PATH": "C:\\tools" },
  "Actions": [
    { "Id": 0, "Type": "Compile", "WorkingDirectory": "D:\\Engine\\Source",
      "CommandPath": "C:\\LLVM\\bin\\clang-cl.exe", "CommandArguments": "@\"../Int/Core/PCH.Core.h.obj.rsp\" ",
      "ResponseFileContents": [ "\"../Int/Core/PCH.Core.cpp\"", "/I \"Runtime/Core/Public\"", "/Yc\"PCH.Core.h\"",
        "/Fp\"../Int/Core/PCH.Core.h.pch\"", "/Fo\"../Int/Core/PCH.Core.h.obj\"",
        "/clang:-MD /clang:-MF\"../Int/Core/PCH.Core.h.d\"" ],
      "CommandDescription": "Compile [x64]", "StatusDescription": "PCH.Core.cpp",
      "bDeleteProducedItemsOnError": true, "bShouldOutputStatusDescription": true, "bShouldOutputLog": true,
      "Weight": 1, "PrerequisiteActions": [],
      "ProducedItems": [ "D:\\Engine\\Int\\Core\\PCH.Core.h.obj", "D:\\Engine\\Int\\Core\\PCH.Core.h.d",
        "D:\\Engine\\Int\\Core\\PCH.Core.h.pch" ],
      "DeleteItems": [], "RootPaths": { "bUseVfs": false, "Nested": [1, {"x": "}"}] },
      "DependencyListFile": "D:\\Engine\\Int\\Core\\PCH.Core.h.d" },
    { "Id": 1, "Type": "Compile", "WorkingDirectory": "D:\\Engine\\Source",
      "CommandPath": "C:\\LLVM\\bin\\clang-cl.exe", "CommandArguments": "@\"../Int/Core/A.cpp.obj.rsp\" ",
      "ResponseFileContents": [ "\"Runtime/Core/Private/A.cpp\"", "@\"../Int/Core/Core.Shared.rsp\"",
        "/FI\"../Int/Core/PCH.Core.h\"", "/FI\"../Int/Core/Definitions.Core.h\"", "/Fo\"../Int/Core/A.cpp.obj\"",
        "/clang:-MD /clang:-MF\"../Int/Core/A.cpp.d\"" ],
      "CommandDescription": "Compile [x64]", "StatusDescription": "A.cpp", "bShouldOutputStatusDescription": true,
      "PrerequisiteActions": [ 0 ],
      "ProducedItems": [ "D:\\Engine\\Int\\Core\\A.cpp.obj", "D:\\Engine\\Int\\Core\\A.cpp.d" ] },
    { "Id": 2, "Type": "Compile", "WorkingDirectory": "D:\\Engine\\Source",
      "CommandPath": "C:\\LLVM\\bin\\clang-cl.exe", "CommandArguments": "@\"../Int/Core/B.cpp.obj.rsp\" ",
      "ResponseFileContents": [ "\"Runtime/Core/Private/B.cpp\"", "@\"../Int/Core/Core.Shared.rsp\"",
        "/FI\"../Int/Core/PCH.Core.h\"", "/FI\"../Int/Core/Definitions.Core.h\"", "/Fo\"../Int/Core/B.cpp.obj\"",
        "/clang:-MD /clang:-MF\"../Int/Core/B.cpp.d\"" ],
      "CommandDescription": "Compile [x64]", "StatusDescription": "B.cpp", "bShouldOutputStatusDescription": true,
      "PrerequisiteActions": [ 0 ],
      "ProducedItems": [ "D:\\Engine\\Int\\Core\\B.cpp.obj", "D:\\Engine\\Int\\Core\\B.cpp.d" ] },
    { "Id": 3, "Type": "Compile", "WorkingDirectory": "D:\\Engine\\Source",
      "CommandPath": "C:\\LLVM\\bin\\clang-cl.exe", "CommandArguments": "@\"../Int/Core/C.cpp.obj.rsp\" ",
      "ResponseFileContents": [ "\"Runtime/Core/Private/C.cpp\"", "@\"../Int/Core/Core.Shared.rsp\"",
        "/FI\"../Int/Core/PCH.Core.h\"", "/FI\"../Int/Core/Definitions.Core.h\"", "/DEXTRA=1",
        "/Fo\"../Int/Core/C.cpp.obj\"", "/clang:-MD /clang:-MF\"../Int/Core/C.cpp.d\"" ],
      "CommandDescription": "Compile [x64]", "StatusDescription": "C.cpp", "bShouldOutputStatusDescription": true,
      "PrerequisiteActions": [ 0 ],
      "ProducedItems": [ "D:\\Engine\\Int\\Core\\C.cpp.obj", "D:\\Engine\\Int\\Core\\C.cpp.d" ] },
    { "Id": 4, "Type": "Compile", "WorkingDirectory": "D:\\Engine\\Source",
      "CommandPath": "C:\\LLVM\\bin\\clang-cl.exe", "CommandArguments": "@\"../Int/Zlib/z.c.obj.rsp\" ",
      "ResponseFileContents": [ "\"ThirdParty/zlib/z.c\"", "/I \"ThirdParty/zlib\"", "/Fo\"../Int/Zlib/z.c.obj\"" ],
      "CommandDescription": "Compile [x64]", "StatusDescription": "z.c", "bShouldOutputStatusDescription": true,
      "PrerequisiteActions": [],
      "ProducedItems": [ "D:\\Engine\\Int\\Zlib\\z.c.obj" ] },
    { "Id": 5, "Type": "Link", "WorkingDirectory": "D:\\Engine\\Source",
      "CommandPath": "C:\\LLVM\\bin\\lld-link.exe", "CommandArguments": "@\"../Int/Core/Core.dll.rsp\"",
      "ResponseFileContents": [ "/NOLOGO", "\"../Int/Core/A.cpp.obj\"", "\"../Int/Core/B.cpp.obj\"" ],
      "CommandDescription": "Link [x64]", "StatusDescription": "Core.dll", "bShouldOutputStatusDescription": true,
      "PrerequisiteActions": [ 0, 1, 2, 3, 4 ],
      "ProducedItems": [ "D:\\Engine\\Binaries\\Core.dll" ] },
    { "Id": 6, "Type": "BuildProject", "WorkingDirectory": "D:\\Engine\\Source",
      "CommandPath": "C:\\WINDOWS\\system32\\cmd.exe", "CommandArguments": "/C \"copy /Y \"a\" \"b\" 1>nul\"",
      "ResponseFileContents": [], "CommandDescription": "Copy", "StatusDescription": null,
      "PrerequisiteActions": [ 5 ], "ProducedItems": [ "D:\\Engine\\Binaries\\b" ] }
  ]
})json";

static Graph* load(Arena* arena, const char* json) {
    Graph* graph = push_struct_zero<Graph>(arena);
    CHECK(graph_init(graph));
    GraphError error = {};
    bool ok = graph_load(graph, s(json), &error) && graph_link(graph, &error);
    if (!ok) printf("  load failed: %s (offset %llu, action %u)\n", error.message,
                    static_cast<unsigned long long>(error.offset), error.action);
    CHECK(ok);
    graph_analyze(graph);
    return graph;
}

static void test_graph_load(Arena* arena) {
    Graph* g = load(arena, kBuild);
    CHECK(g->actions.count == 7);
    CHECK(g->env.count == 2);
    CHECK(same(graph_str(g, g->env[0].name), "JCC_TEST_VAR"));
    CHECK(same(graph_str(g, g->env[0].value), "value with \"quotes\""));

    const Action& pch = g->actions[0];
    CHECK(pch.kind == ActionKind::Compile && pch.route == Route::Spawn);
    CHECK(same(graph_str(g, pch.working_dir), "D:\\Engine\\Source"));
    CHECK(same(graph_str(g, pch.command_path), "C:\\LLVM\\bin\\clang-cl.exe"));
    CHECK(same(graph_str(g, pch.command_args), "@\"../Int/Core/PCH.Core.h.obj.rsp\" "));
    CHECK(same(graph_str(g, pch.description), "Compile [x64]") && same(graph_str(g, pch.status), "PCH.Core.cpp"));
    CHECK(same(graph_str(g, pch.dependency_list), "D:\\Engine\\Int\\Core\\PCH.Core.h.d"));
    CHECK(pch.flags == (kActionDeleteOutputsOnError | kActionShowStatus | kActionShowLog));
    CHECK(pch.outputs.count == 3 && pch.prereqs.count == 0 && pch.dependents.count == 4);
    // Eight arguments: the two lines that hold two each were split.
    CHECK(pch.rsp.count == 8);
    CHECK(same(graph_str(g, g->rsp_args[pch.rsp.first]), "../Int/Core/PCH.Core.cpp"));
    CHECK(same(graph_str(g, g->rsp_args[pch.rsp.first + 1]), "/I"));
    CHECK(same(graph_str(g, g->rsp_args[pch.rsp.first + 7]), "/clang:-MF../Int/Core/PCH.Core.h.d"));

    const Action& copy = g->actions[6];
    CHECK(copy.kind == ActionKind::Other && copy.flags == 0 && copy.status.value == 0);
    CHECK(same(graph_str(g, copy.command_args), "/C \"copy /Y \"a\" \"b\" 1>nul\""));
    CHECK(g->actions[5].kind == ActionKind::Link && g->actions[5].prereqs.count == 5);

    // Order: every action after its prerequisites.
    CHECK(g->order.count == 7);
    u32 position[7] = {};
    for (u32 k = 0; k < 7; ++k) position[g->order[k]] = k;
    for (u32 i = 0; i < 7; ++i) {
        for (u32 e = g->actions[i].prereqs.first, e_end = e + g->actions[i].prereqs.count; e < e_end; ++e) CHECK(position[g->edges[e]] < position[i]);
    }
    // PCH -> translation unit -> link -> copy.
    CHECK(g->longest_chain == 4);
    CHECK(g->actions[0].priority == 4000 && g->actions[1].priority == 3000 && g->actions[4].priority == 3000);
    CHECK(g->actions[5].priority == 2000 && g->actions[6].priority == 1000);
    graph_destroy(g);
}

static void test_graph_analysis(Arena* arena) {
    Graph* g = load(arena, kBuild);
    CHECK(g->compiles.count == 7);
    CHECK(g->compile_count == 5 && g->pch_count == 1);
    CHECK(g->groups.count == 1 + 4);  // the PCH, {A, B}, {C}, {z}

    const Compile* c = g->compiles.data;
    CHECK(c[0].creates_pch && c[0].pch_users == 3 && c[0].pch_action == 0);
    CHECK(same(graph_str(g, c[0].source), "d:/engine/int/core/pch.core.cpp"));
    CHECK(same(graph_str(g, c[1].source), "d:/engine/source/runtime/core/private/a.cpp"));
    CHECK(c[1].pch_action == 1 && c[2].pch_action == 1 && c[3].pch_action == 1 && c[4].pch_action == 0);
    CHECK(c[1].group != 0 && c[1].group == c[2].group);
    CHECK(c[3].group != 0 && c[3].group != c[1].group);
    CHECK(c[4].group != 0 && c[4].group != c[1].group && c[4].group != c[3].group);
    CHECK(c[0].group != c[1].group);
    CHECK(c[5].group == 0 && c[5].source.value == 0 && c[6].group == 0);

    const Group& ab = g->groups[c[1].group];
    CHECK(ab.count == 2 && ab.first == 2 && ab.last == 3 && ab.pch_action == 1);
    CHECK(c[1].next_in_group == 3 && c[2].next_in_group == 0);
    CHECK(same(graph_str(g, ab.label), "Core"));
    CHECK(same(graph_str(g, g->groups[c[4].group].label), "Zlib"));
    CHECK(g->groups[c[4].group].pch_action == 0);

    // Only the clang-cl compile that creates the PCH gets the debug info argument, and only once.
    CHECK(graph_share_pch_debug_info(g) == 1);
    CHECK(same(graph_str(g, g->actions[0].command_args), "@\"../Int/Core/PCH.Core.h.obj.rsp\"  /clang:-fpch-debuginfo"));
    CHECK(same(graph_str(g, g->actions[1].command_args), "@\"../Int/Core/A.cpp.obj.rsp\" "));
    CHECK(graph_share_pch_debug_info(g) == 1);
    CHECK(same(graph_str(g, g->actions[0].command_args), "@\"../Int/Core/PCH.Core.h.obj.rsp\"  /clang:-fpch-debuginfo"));

    Text text = {};
    text_init(&text, arena);
    put_analysis_summary(&text, *g);
    put_char(&text, '\0');
    CHECK(strstr(text.chars.data, "7 actions (5 compile, 1 link, 1 other), longest chain 4") != nullptr);
    CHECK(strstr(text.chars.data, "5 translation units in 4 groups with identical settings (3 alone") != nullptr);
    CHECK(strstr(text.chars.data, "  2 Core (PCH.Core.h.pch)") != nullptr);
    CHECK(strstr(text.chars.data, "1 precompiled headers, included by 3 translation units; PCH.Core.h.pch by 3") != nullptr);
    graph_destroy(g);
}

// The cl form: /Yu names the header and /Fp the PCH file; outputs follow /sourceDependencies.
static void test_graph_msvc(Arena* arena) {
    static const char kMsvc[] = R"json({ "Environment": {}, "Actions": [
      { "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "C:\\VS\\cl.exe",
        "CommandArguments": "@x.rsp", "ResponseFileContents": [ "\"../Int/PCH.cpp\"", "/Yc\"PCH.h\"",
          "/Fp\"../Int/PCH.h.pch\"", "/Fo\"../Int/PCH.h.obj\"", "/sourceDependencies \"../Int/PCH.h.dep.json\"" ],
        "PrerequisiteActions": [],
        "ProducedItems": [ "D:\\E\\Int\\PCH.h.obj", "D:\\E\\Int\\PCH.h.dep.json", "D:\\E\\Int\\PCH.h.pch" ] },
      { "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "C:\\VS\\cl.exe",
        "CommandArguments": "@a.rsp", "ResponseFileContents": [ "\"A.cpp\"", "/Yu\"PCH.h\"",
          "/Fp\"../Int/PCH.h.pch\"", "/Fo\"../Int/A.cpp.obj\"", "/sourceDependencies \"../Int/A.cpp.dep.json\"" ],
        "PrerequisiteActions": [ 0 ],
        "ProducedItems": [ "D:\\E\\Int\\A.cpp.obj", "D:\\E\\Int\\A.cpp.dep.json" ] },
      { "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "C:\\VS\\cl.exe",
        "CommandArguments": "@b.rsp", "ResponseFileContents": [ "\"B.cpp\"", "/Yu\"PCH.h\"",
          "/Fp\"../Int/PCH.h.pch\"", "/Fo\"../Int/B.cpp.obj\"", "/sourceDependencies \"../Int/B.cpp.dep.json\"" ],
        "PrerequisiteActions": [ 0 ],
        "ProducedItems": [ "D:\\E\\Int\\B.cpp.obj", "D:\\E\\Int\\B.cpp.dep.json" ] } ] })json";
    Graph* g = load(arena, kMsvc);
    CHECK(g->actions.count == 3 && g->actions[2].id == 2);  // ids default to the position
    CHECK(g->compiles[0].creates_pch && g->compiles[0].pch_users == 2);
    CHECK(g->compiles[1].pch_action == 1 && g->compiles[2].pch_action == 1);
    CHECK(g->compiles[1].group == g->compiles[2].group && g->groups[g->compiles[1].group].count == 2);
    CHECK(g->groups.count == 1 + 2);
    graph_destroy(g);
}

// UBT's two ISPC commands for a file, in one build: A is the usual pair, the header's with an include folder more. B's object command has other
// definitions, C's waits on something its header's does not, D's has more than a response file. E's
// header command also makes an object, F's says how to optimise, and G is not ISPC.
static void test_graph_ispc(Arena* arena) {
    static const char kIspc[] = R"json({ "Environment": {}, "Actions": [
      { "Id": 0, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"Ah.rsp\"", "ResponseFileContents": [ "\"A.ispc\"", "-h \"../My Int/A.h\"", "-MMM \"../My Int/A.txt\"",
          "--target=avx2-i32x8", "-I\"../My Int/Slate\"", "-I\"Runtime/Core\"", "-DO=1" ],
        "PrerequisiteActions": [ 13 ], "bCanExecuteRemotely": true, "ProducedItems": [ "D:\\E\\My Int\\A.h", "D:\\E\\My Int\\A.txt" ] },
      { "Id": 1, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"A.rsp\"", "ResponseFileContents": [ "\"A.ispc\"", "-o \"../My Int/A.obj\"",
          "--target=avx2-i32x8", "-O3", "-I\"Runtime/Core\"", "-DO=1" ],
        "PrerequisiteActions": [ 0, 13 ], "bCanExecuteRemotely": true, "ProducedItems": [ "D:\\E\\My Int\\A.obj" ] },
      { "Id": 2, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"Bh.rsp\"", "ResponseFileContents": [ "\"B.ispc\"", "-h \"../Int/B.h\"", "-DX=1" ],
        "PrerequisiteActions": [], "ProducedItems": [ "D:\\E\\Int\\B.h" ] },
      { "Id": 3, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"B.rsp\"", "ResponseFileContents": [ "\"B.ispc\"", "-o \"../Int/B.obj\"", "-DX=2" ],
        "PrerequisiteActions": [ 2 ], "ProducedItems": [ "D:\\E\\Int\\B.obj" ] },
      { "Id": 4, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"Ch.rsp\"", "ResponseFileContents": [ "\"C.ispc\"", "-h \"../Int/C.h\"" ],
        "PrerequisiteActions": [], "ProducedItems": [ "D:\\E\\Int\\C.h" ] },
      { "Id": 5, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"C.rsp\"", "ResponseFileContents": [ "\"C.ispc\"", "-o \"../Int/C.obj\"" ],
        "PrerequisiteActions": [ 4, 13 ], "ProducedItems": [ "D:\\E\\Int\\C.obj" ] },
      { "Id": 6, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"Dh.rsp\"", "ResponseFileContents": [ "\"D.ispc\"", "-h \"../Int/D.h\"" ],
        "PrerequisiteActions": [], "ProducedItems": [ "D:\\E\\Int\\D.h" ] },
      { "Id": 7, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"D.rsp\" /EXTRACTEXPORTS", "ResponseFileContents": [ "\"D.ispc\"", "-o \"../Int/D.obj\"" ],
        "PrerequisiteActions": [ 6 ], "ProducedItems": [ "D:\\E\\Int\\D.obj" ] },
      { "Id": 8, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"E.rsp\"", "ResponseFileContents": [ "\"E.ispc\"", "-h \"../Int/E.h\"", "-o \"../Int/E.obj\"" ],
        "PrerequisiteActions": [], "ProducedItems": [ "D:\\E\\Int\\E.h", "D:\\E\\Int\\E.obj" ] },
      { "Id": 9, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\ispc.exe",
        "CommandArguments": "@\"F.rsp\"", "ResponseFileContents": [ "\"F.ispc\"", "-h \"../Int/F.h\"", "-O1" ],
        "PrerequisiteActions": [], "ProducedItems": [ "D:\\E\\Int\\F.h" ] },
      { "Id": 10, "Type": "Compile", "WorkingDirectory": "D:\\E\\Source", "CommandPath": "D:\\E\\other.exe",
        "CommandArguments": "@\"G.rsp\"", "ResponseFileContents": [ "-h \"../Int/G.h\"" ],
        "PrerequisiteActions": [], "ProducedItems": [ "D:\\E\\Int\\G.h" ] },
      { "Id": 13, "Type": "Other", "CommandPath": "gen.exe", "CommandArguments": "", "PrerequisiteActions": [],
        "ProducedItems": [ "D:\\E\\Source\\A.ispc" ] } ] })json";
    const char* const as_written[11] = {"@\"Ah.rsp\"", "@\"A.rsp\"", "@\"Bh.rsp\"", "@\"B.rsp\"", "@\"Ch.rsp\"", "@\"C.rsp\"",
                                        "@\"Dh.rsp\"", "@\"D.rsp\" /EXTRACTEXPORTS", "@\"E.rsp\"", "@\"F.rsp\"", "@\"G.rsp\""};
    for (u32 merge = 0; merge < 2; ++merge) {
        Graph* g = load(arena, kIspc);
        IspcOnce once = graph_ispc_once(g, merge != 0);
        CHECK(once.merged == merge && once.headers == 4 - merge);
        for (u32 i = 0; i < 11; ++i) {
            Text want = {};
            text_init(&want, arena);
            if (i == 0 && merge) put(&want, "@\"A.rsp\" -h \"../My Int/A.h\" -MMM \"../My Int/A.txt\"");
            else put(&want, as_written[i]);
            if ((i == 0 && !merge) || i == 2 || i == 4 || i == 6) put(&want, " -O0");
            CHECK(str_eq(graph_str(g, g->actions[i].command_args), text_str(&want)));
            bool stamp = i == 1 && merge;
            CHECK(g->actions[i].route == (stamp ? Route::Stamp : Route::Spawn));
        }
        CHECK((g->actions[0].flags & kActionRemote) != 0 && ((g->actions[1].flags & kActionRemote) == 0) == (merge != 0));
        graph_destroy(g);
    }
}

// A stamped action starts nothing: its outputs get the time of now, and one that is missing fails it.
static void test_run_stamp(Arena* arena) {
    Graph* g = load(arena, R"json({"Actions":[ {"Id":0,"Type":"Compile","CommandPath":"no-such-program","CommandArguments":"",
        "PrerequisiteActions":[],"ProducedItems":["exec_test_stamp_a.tmp","exec_test_stamp_b.tmp"]} ]})json");
    g->actions[0].route = Route::Stamp;
    Str a = graph_str(g, g->files[g->actions[0].outputs.first]);
    Str b = graph_str(g, g->files[g->actions[0].outputs.first + 1]);
    CHECK(file_write(arena, a, str_lit("a")) && file_delete(arena, b));
    ActionRunner runner = {};
    SpawnResult result = run_action(&runner, arena, *g, 0);
    CHECK(result.started && result.exit_code == 1);
    CHECK(strstr(push_str(arena, result.output).data, "exec_test_stamp_b.tmp was not written") != nullptr);
    CHECK(strstr(push_str(arena, result.output).data, "exec_test_stamp_a.tmp") == nullptr);
    CHECK(file_write(arena, b, str_lit("b")));
#ifndef _WIN32
    timeval old[2] = {{1000, 0}, {1000, 0}};
    CHECK(utimes(push_str(arena, a).data, old) == 0);
#endif
    result = run_action(&runner, arena, *g, 0);
    CHECK(result.started && result.exit_code == 0 && result.output.len == 0);
#ifndef _WIN32
    struct stat info = {};
    CHECK(stat(push_str(arena, a).data, &info) == 0 && info.st_mtime > 1000);
#endif
    u64 size = 0;
    CHECK(file_size(arena, a, &size) && size == 1);  // the contents stay
    CHECK(file_delete(arena, a) && file_delete(arena, b));
    graph_destroy(g);
}

static const char* link_error(Arena* arena, const char* json) {
    Graph* graph = push_struct_zero<Graph>(arena);
    CHECK(graph_init(graph));
    GraphError error = {};
    CHECK(graph_load(graph, s(json), &error));
    bool ok = graph_link(graph, &error);
    graph_destroy(graph);
    return ok ? nullptr : error.message;
}

static void test_graph_errors(Arena* arena) {
    const char* unknown = link_error(arena, R"({"Actions":[{"Id":1,"PrerequisiteActions":[7]}]})");
    CHECK(unknown && strstr(unknown, "prerequisite"));
    const char* cycle = link_error(arena, R"({"Actions":[{"Id":1,"PrerequisiteActions":[2]},{"Id":2,"PrerequisiteActions":[1]},{"Id":3,"PrerequisiteActions":[]}]})");
    CHECK(cycle && strstr(cycle, "cycle"));
    const char* twice = link_error(arena, R"({"Actions":[{"Id":1},{"Id":1}]})");
    CHECK(twice && strstr(twice, "same Id"));
    CHECK(link_error(arena, R"({"Actions":[]})") == nullptr);
    CHECK(link_error(arena, R"({"Environment":{},"Other":[1,2,{"a":[]}],"Actions":[{"Id":5},{"Id":9,"PrerequisiteActions":[5,5]}]})") == nullptr);

    Graph* graph = push_struct_zero<Graph>(arena);
    CHECK(graph_init(graph));
    GraphError error = {};
    CHECK(!graph_load(graph, s("{\"Actions\":[{\"Id\":1,\"Type\":5}]}"), &error));
    CHECK(error.message != nullptr && error.offset == 27);
    graph_destroy(graph);
}

// ---------------------------------------------------------------- the build plan

static Graph* plan(Arena* arena, const char* json, GraphError* error) {
    Graph* graph = push_struct_zero<Graph>(arena);
    CHECK(graph_init(graph));
    bool ok = plan_load(graph, s(json), s("D:\\start"), error) && graph_link(graph, error);
    CHECK(ok == (error->message == nullptr));
    return graph;
}

static void test_plan(Arena* arena) {
    CHECK(plan_is(arena, s(R"({"version":1,"actions":[]})")));
    CHECK(plan_is(arena, s(R"({"directory":"C:/x","actions":[]})")));
    CHECK(!plan_is(arena, s(kBuild)));

    GraphError error = {};
    Graph* g = plan(arena, R"({"version": 1, "directory": "C:/game", "environments": {"x64": {"LIB": "C:/lib"}},
        "actions": [
            {"id": 7, "kind": "link", "program": "bin/lld-link.exe", "arguments": ["/out:my game.exe"], "outputs": ["out\\my game.exe"],
             "after": [3], "environment": "x64"},
            {"id": 3, "kind": "compile", "program": "uc-no-such.exe", "arguments": "/c  \"a b.cpp\"", "outputs": ["D:/obj/a.obj"]}
        ]})", &error);
    CHECK(error.message == nullptr);
    CHECK(g->actions.count == 2);
    const Action& link = g->actions[0];
    const Action& compile = g->actions[1];
    CHECK(link.kind == ActionKind::Link && compile.kind == ActionKind::Compile);
    CHECK(same(graph_str(g, link.working_dir), "C:/game"));
    CHECK(same(graph_str(g, compile.command_path), "uc-no-such.exe"));  // a name alone is left if PATH does not have it
    CHECK(same(graph_str(g, compile.command_args), "/c  \"a b.cpp\""));
    CHECK(same(graph_str(g, link.command_args), "\"/out:my game.exe\""));
    CHECK(link.prereqs.count == 1 && g->edges[link.prereqs.first] == 1);
    CHECK(link.environment != 0 && compile.environment == 0);
    graph_destroy(g);

    g = plan(arena, R"({"version": 1, "actions": []})", &error);
    CHECK(error.message == nullptr && g->actions.count == 0);
    graph_destroy(g);
    g = plan(arena, R"({"version": 2, "actions": []})", &error);
    CHECK(error.message != nullptr);
    graph_destroy(g);
    error = {};
    g = plan(arena, R"({"version": 1, "actions": [{"program": "a", "output": ["b"]}]})", &error);
    CHECK(error.message != nullptr && error.in_text);
    graph_destroy(g);
}

// ---------------------------------------------------------------- the scheduler

// Stands in for running a process: records the order actions start in, fails the ones named.
struct FakeRun {
    u32 started[64];
    u32 count;        // atomic
    u32 running;      // atomic
    u32 peak;         // atomic
    u64 fail_mask;    // bit i: action i exits with code 3
    u64 no_start_mask;
    u32 sleep_ms;     // how long each action takes
};

static SpawnResult fake_run(void* context, Arena* arena, const Graph& graph, u32 action) {
    FakeRun* fake = static_cast<FakeRun*>(context);
    fake->started[atomic_add(&fake->count, 1u)] = action;
    atomic_max(&fake->peak, atomic_add(&fake->running, 1u) + 1);
    SpawnResult result = {};
    result.started = !((fake->no_start_mask >> action) & 1);
    result.exit_code = result.started ? (((fake->fail_mask >> action) & 1) ? 3 : 0) : -1;
    result.os_error = result.started ? 0 : 2;
    if (fake->sleep_ms) jcc::os_sleep_ms(fake->sleep_ms);
    result.wall_ns = 1000;
    result.cpu_ns = 500;
    Str status = graph_str(&graph, graph.actions[action].status);
    char* text = push_array<char>(arena, status.len + 1);
    if (status.len) memcpy(text, status.data, status.len);
    text[status.len] = '\n';
    result.output = Str{text, status.len + 1};
    atomic_sub(&fake->running, 1u);
    return result;
}

static u32 position_of(const FakeRun& fake, u32 action) {
    for (u32 i = 0; i < fake.count; ++i) {
        if (fake.started[i] == action) return i;
    }
    return 0xFFFFFFFFu;
}

static void test_run_order(Arena* arena) {
    Graph* g = load(arena, kBuild);
    FakeRun fake = {};
    RunOptions options = {};
    options.jobs = 1;
    options.quiet = true;
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(run_graph(g, options, fake_run, &fake, &results, &summary));
    CHECK(fake.count == 7 && fake.peak == 1);
    // With one job the order is fully determined: the PCH heads the longest chain, then the
    // actions the link waits on in file order, then the link and the copy.
    const u32 expected[7] = {0, 1, 2, 3, 4, 5, 6};
    for (u32 i = 0; i < 7; ++i) CHECK(fake.started[i] == expected[i]);
    CHECK(summary.succeeded == 7 && summary.failed == 0 && summary.skipped == 0 && summary.jobs == 1);
    CHECK(summary.cpu_ns == 7 * 500);
    for (u32 i = 0; i < 7; ++i) {
        CHECK(results[i].state == ActionState::Succeeded && results[i].sequence == i + 1 && results[i].wall_ns == 1000);
    }

    Text text = {};
    text_init(&text, arena);
    put_report_json(&text, *g, &results, &summary);
    put_char(&text, '\0');
    CHECK(strstr(text.chars.data, "\"succeeded\":7") != nullptr);
    CHECK(strstr(text.chars.data, "\"source\":\"d:/engine/source/runtime/core/private/a.cpp\"") != nullptr);
    CHECK(strstr(text.chars.data, "\"label\":\"Core\"") != nullptr && strstr(text.chars.data, "\"actions\":[1,2]") != nullptr);
    CHECK(strstr(text.chars.data, "\"users\":3") != nullptr && strstr(text.chars.data, "\"state\":\"ok\"") != nullptr);
    graph_destroy(g);
}

// The action with the longer chain behind it starts first, whatever its place in the file.
static void test_run_priority(Arena* arena) {
    Graph* g = load(arena, R"({"Actions":[
        {"Id":0,"StatusDescription":"leaf"},
        {"Id":1,"StatusDescription":"two-after"},
        {"Id":2,"StatusDescription":"head-of-chain"},
        {"Id":3,"PrerequisiteActions":[2]},
        {"Id":4,"PrerequisiteActions":[3]},
        {"Id":5,"PrerequisiteActions":[4]},
        {"Id":6,"PrerequisiteActions":[1]},
        {"Id":7,"PrerequisiteActions":[1]}]})");
    FakeRun fake = {};
    RunOptions options = {};
    options.jobs = 1;
    options.quiet = true;
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(run_graph(g, options, fake_run, &fake, &results, &summary));
    CHECK(fake.count == 8);
    CHECK(fake.started[0] == 2);  // chain of four
    CHECK(fake.started[1] == 3);  // three still to go
    // Then 1 and 4 both have two actions' worth behind them; 1 has more waiting on it directly.
    CHECK(fake.started[2] == 1 && fake.started[3] == 4);
    CHECK(position_of(fake, 0) > position_of(fake, 4));
    graph_destroy(g);
}

static void test_run_parallel(Arena* arena) {
    Graph* g = load(arena, kBuild);
    FakeRun fake = {};
    RunOptions options = {};
    options.jobs = 4;
    options.quiet = true;
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(run_graph(g, options, fake_run, &fake, &results, &summary));
    CHECK(fake.count == 7 && fake.peak <= 4 && summary.peak_running <= 4 && summary.jobs == 4);
    for (u32 i = 0; i < 7; ++i) {
        for (u32 e = g->actions[i].prereqs.first, e_end = e + g->actions[i].prereqs.count; e < e_end; ++e)
            CHECK(position_of(fake, g->edges[e]) < position_of(fake, i));
    }
    graph_destroy(g);
}

static void test_run_failure(Arena* arena) {
    // B.cpp fails: the link and the copy are skipped, everything else still runs.
    Graph* g = load(arena, kBuild);
    FakeRun fake = {};
    fake.fail_mask = 1u << 2;
    RunOptions options = {};
    options.jobs = 1;
    options.quiet = true;
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(!run_graph(g, options, fake_run, &fake, &results, &summary));
    CHECK(fake.count == 5);
    CHECK(summary.succeeded == 4 && summary.failed == 1 && summary.skipped == 2);
    CHECK(results[2].state == ActionState::Failed && results[2].exit_code == 3);
    CHECK(results[5].state == ActionState::Skipped && results[6].state == ActionState::Skipped);
    CHECK(results[5].sequence == 0 && results[3].state == ActionState::Succeeded);
    graph_destroy(g);

    // With stop_on_error nothing starts after the failure.
    g = load(arena, kBuild);
    fake = {};
    fake.fail_mask = 1u << 1;
    options.stop_on_error = true;
    CHECK(!run_graph(g, options, fake_run, &fake, &results, &summary));
    CHECK(fake.count == 2);
    CHECK(summary.succeeded == 1 && summary.failed == 1 && summary.skipped == 5);
    CHECK(results[4].state == ActionState::Skipped);
    graph_destroy(g);

    // A command that cannot be started is a failure too.
    g = load(arena, kBuild);
    fake = {};
    fake.no_start_mask = 1u << 0;
    options.stop_on_error = false;
    options.jobs = 3;
    CHECK(!run_graph(g, options, fake_run, &fake, &results, &summary));
    CHECK(summary.succeeded == 1 && summary.failed == 1 && summary.skipped == 5);
    CHECK(results[0].state == ActionState::Failed && results[0].os_error == 2);
    CHECK(results[4].state == ActionState::Succeeded);
    graph_destroy(g);
}

static void test_run_empty(Arena* arena) {
    Graph* g = load(arena, R"({"Actions":[]})");
    FakeRun fake = {};
    RunOptions options = {};
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(run_graph(g, options, fake_run, &fake, &results, &summary));
    CHECK(fake.count == 0 && results.count == 0 && summary.succeeded == 0);
    graph_destroy(g);
}

static u32 memory_full() { return 97; }

static void test_memory_load() {
    const u64 gb = u64{1} << 30;
    CHECK(memory_load(60, 100 * gb, 30 * gb) == 60);   // plenty left: physical memory counts
    CHECK(memory_load(60, 100 * gb, 12 * gb) == 60);
    CHECK(memory_load(60, 100 * gb, 5 * gb) >= 90);    // nearly all promised, though physical memory looks free
    CHECK(memory_load(60, 100 * gb, 0) == 100);
    CHECK(memory_load(97, 100 * gb, 5 * gb) == 97);    // the higher of the two
    CHECK(memory_load(60, 0, 0) == 60);                // not known
}

// With memory reported full, actions run one at a time however many jobs there are, and all
// of them still run.
static void test_run_memory_brake(Arena* arena) {
    Graph* g = load(arena, kBuild);
    FakeRun fake = {};
    RunOptions options = {};
    options.jobs = 4;
    options.quiet = true;
    options.memory_load = memory_full;
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(run_graph(g, options, fake_run, &fake, &results, &summary));
    CHECK(fake.count == 7 && fake.peak == 1 && summary.peak_running == 1 && summary.succeeded == 7);
    graph_destroy(g);

    // A limit of 100 turns the brake off.
    g = load(arena, kBuild);
    FakeRun open_fake = {};
    options.memory_limit_percent = 100;
    CHECK(run_graph(g, options, fake_run, &open_fake, &results, &summary));
    CHECK(open_fake.count == 7 && summary.memory_holds == 0);
    graph_destroy(g);
}

// The adaptive job count, with the CPU reading made up: each reading adds 100 ticks, of which
// g_cpu_busy_percent were busy.
static u32 g_cpu_busy_percent;  // atomic
static u64 g_cpu_ticks;         // atomic

static bool fake_cpu_times(CpuTimes* times) {
    u64 total = atomic_add(&g_cpu_ticks, u64{100}) + 100;
    times->total = total;
    times->busy = total / 100 * atomic_load(&g_cpu_busy_percent);
    return true;
}

static u32 memory_quiet() { return 10; }
static u32 memory_high() { return 85; }

static void test_run_adaptive(Arena* arena) {
    // 40 actions that do not wait on each other, 10 ms each.
    Text json = {};
    text_init(&json, arena);
    put(&json, "{\"Actions\":[");
    for (u32 i = 0; i < 40; ++i) {
        if (i) put_char(&json, ',');
        put(&json, "{\"Id\":");
        put_u64(&json, i);
        put_char(&json, '}');
    }
    put(&json, "]}");
    put_char(&json, '\0');

    RunOptions options = {};
    options.jobs = 2;
    options.max_jobs = 6;
    options.quiet = true;
    options.adapt_interval_ms = 1;
    options.cpu_times = fake_cpu_times;
    options.memory_load = memory_quiet;
    Slice<ActionResult> results = {};
    RunSummary summary = {};

    // An idle CPU: more slots open, never past the ceiling.
    atomic_store(&g_cpu_busy_percent, 20u);
    Graph* g = load(arena, json.chars.data);
    FakeRun idle = {};
    idle.sleep_ms = 10;
    CHECK(run_graph(g, options, fake_run, &idle, &results, &summary));
    CHECK(summary.succeeded == 40 && summary.jobs == 2 && summary.max_jobs == 6);
    CHECK(summary.peak_jobs > 2 && summary.peak_jobs <= 6 && summary.raises != 0);
    CHECK(idle.peak > 2 && idle.peak <= 6 && summary.peak_running <= 6);
    graph_destroy(g);

    // A busy CPU: the floor only.
    atomic_store(&g_cpu_busy_percent, 100u);
    g = load(arena, json.chars.data);
    FakeRun busy = {};
    busy.sleep_ms = 10;
    CHECK(run_graph(g, options, fake_run, &busy, &results, &summary));
    CHECK(summary.succeeded == 40 && summary.peak_jobs == 2 && summary.raises == 0 && busy.peak <= 2);
    graph_destroy(g);

    // Memory close to the brake: no more slots, however idle the CPU.
    atomic_store(&g_cpu_busy_percent, 20u);
    options.memory_load = memory_high;
    g = load(arena, json.chars.data);
    FakeRun full = {};
    full.sleep_ms = 10;
    CHECK(run_graph(g, options, fake_run, &full, &results, &summary));
    CHECK(summary.succeeded == 40 && summary.peak_jobs == 2 && full.peak <= 2);
    graph_destroy(g);

    // Actions known to need more memory than is free start only within the floor.
    options.memory_load = memory_quiet;
    g = load(arena, json.chars.data);
    for (u32 i = 0; i < 40; ++i) g->actions[i].peak_mb = 0xFFFFFFFFu;
    FakeRun large = {};
    large.sleep_ms = 10;
    CHECK(run_graph(g, options, fake_run, &large, &results, &summary));
    CHECK(summary.succeeded == 40 && large.peak <= 2);
    graph_destroy(g);

    // --jobs alone fixes the count.
    options.max_jobs = 0;
    g = load(arena, json.chars.data);
    FakeRun fixed = {};
    fixed.sleep_ms = 1;
    CHECK(run_graph(g, options, fake_run, &fixed, &results, &summary));
    CHECK(summary.max_jobs == 2 && summary.peak_jobs == 2 && fixed.peak <= 2);
    CHECK(run_max_job_count(options, 40) == 2);
    options.jobs = 0;
    CHECK(run_max_job_count(options, 1) == 1 && run_max_job_count(options, 1000) >= run_job_count(options, 1000));
    graph_destroy(g);
}

// ---------------------------------------------------------------- history

static void put_history_line(Text* text, u64 key, u32 ms) {
    char line[64];
    int n = snprintf(line, sizeof(line), "%016llx %u\n", static_cast<unsigned long long>(key), ms);
    put(text, Str{line, static_cast<u64>(n)});
}

static void test_history(Arena* arena) {
    Graph* g = load(arena, kBuild);
    CHECK(g->timed_count == 0 && g->critical_path_ms == 4000 && g->total_cost_ms == 7000);
    for (u32 i = 0; i < 7; ++i) {
        CHECK(history_key(*g, i) != ~0ull);
        for (u32 j = 0; j < i; ++j) CHECK(history_key(*g, i) != history_key(*g, j));
    }

    // Times for A.cpp, z.c and the link; B.cpp shares A's group, C.cpp is alone in its own.
    Text old = {};
    text_init(&old, arena);
    put(&old, "jcc-build history 1\n");
    put_history_line(&old, history_key(*g, 1), 4000);
    put(&old, "not an entry\n0123456789abcdef x\n\n");
    put_history_line(&old, history_key(*g, 4), 9000);
    put_history_line(&old, 0x1234, 77);  // an action that is not part of this build
    put(&old, "\r\n");
    put_history_line(&old, history_key(*g, 5), 2000);
    put(&old, "00000000000000aa 5 6 7\n00000000000000ab 5 \n");  // not entries
    {
        // The memory an agent measured, after the time.
        char line[64];
        int n = snprintf(line, sizeof(line), "%016llx 1000 5120\n", static_cast<unsigned long long>(history_key(*g, 0)));
        put(&old, Str{line, static_cast<u64>(n)});
    }
    history_apply(g, text_str(&old));

    const Action* a = g->actions.data;
    CHECK(a[0].peak_mb == 5120 && a[1].peak_mb == 0);
    CHECK(g->timed_count == 4 && g->estimated_count == 1);
    CHECK(a[0].cost_ms == 1000 && a[1].cost_ms == 4000 && a[2].cost_ms == 4000 && a[3].cost_ms == 1000);
    CHECK(a[4].cost_ms == 9000 && a[5].cost_ms == 2000 && a[6].cost_ms == 1000);
    CHECK(a[6].priority == 1000 && a[5].priority == 3000 && a[1].priority == 7000 && a[2].priority == 7000);
    CHECK(a[3].priority == 4000 && a[4].priority == 12000 && a[0].priority == 8000);
    CHECK(g->critical_path_ms == 12000 && g->total_cost_ms == 22000 && g->longest_chain == 4);

    Text summary_text = {};
    text_init(&summary_text, arena);
    put_timing_summary(&summary_text, *g);
    put_char(&summary_text, '\0');
    CHECK(strstr(summary_text.chars.data, "for 4 actions, 1 more estimated from their group; 22.000 s of work, "
                                          "critical path 12.000 s") != nullptr);

    // The slow file with nothing before it now starts ahead of the PCH.
    FakeRun fake = {};
    RunOptions options = {};
    options.jobs = 1;
    options.quiet = true;
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(run_graph(g, options, fake_run, &fake, &results, &summary));
    const u32 expected[7] = {4, 0, 1, 2, 3, 5, 6};
    for (u32 i = 0; i < 7; ++i) CHECK(fake.started[i] == expected[i]);

    // Every action ran, so every one gets a new time; the entry of the absent action is kept.
    results[3].state = ActionState::Failed;
    results[2].peak_bytes = 3000ull << 20;  // as an agent measured it
    results[2].remote = true;
    results[0].peak_bytes = 100ull << 20;  // here, maybe in a worker: does not lower it
    Text fresh = {};
    text_init(&fresh, arena);
    put_history(&fresh, g, results, text_str(&old));
    put_char(&fresh, '\0');
    CHECK(strncmp(fresh.chars.data, "jcc-build history 1\n", 20) == 0);
    CHECK(strstr(fresh.chars.data, "0000000000001234 77\n") != nullptr);
    CHECK(strstr(fresh.chars.data, "not an entry") == nullptr);
    u32 lines = 0;
    for (u32 i = 0; i < fresh.chars.count; ++i) lines += fresh.chars[i] == '\n';
    CHECK(lines == 1 + 6 + 1);
    graph_destroy(g);

    Graph* again = load(arena, kBuild);
    history_apply(again, Str{fresh.chars.data, fresh.chars.count - 1});
    CHECK(again->timed_count == 6 && again->estimated_count == 0);
    CHECK(again->actions[1].cost_ms == 1 && again->actions[3].cost_ms == 1000);
    // The peak measured this time, or else the one kept from before.
    CHECK(again->actions[2].peak_mb == 3000 && again->actions[0].peak_mb == 5120 && again->actions[1].peak_mb == 0);
    graph_destroy(again);

    // A new file in a module expects the memory its module's other files peaked at; that estimate
    // is not written back as its own.
    Graph* grouped = load(arena, kBuild);
    Text peaks = {};
    text_init(&peaks, arena);
    put(&peaks, "jcc-build history 1\n");
    {
        char line[64];
        int n = snprintf(line, sizeof(line), "%016llx 4000 2500\n", static_cast<unsigned long long>(history_key(*grouped, 1)));
        put(&peaks, Str{line, static_cast<u64>(n)});
    }
    history_apply(grouped, text_str(&peaks));
    CHECK(grouped->actions[2].peak_mb == 2500 && (grouped->actions[2].flags & kActionPeakEstimated));
    CHECK(grouped->actions[1].peak_mb == 2500 && !(grouped->actions[1].flags & kActionPeakEstimated));
    Slice<ActionResult> grouped_results = {};
    grouped_results.data = push_array_zero<ActionResult>(arena, grouped->actions.count);
    grouped_results.count = grouped->actions.count;
    grouped_results[2].state = ActionState::Succeeded;
    grouped_results[2].wall_ns = 5000000;
    grouped_results[2].peak_bytes = 900ull << 20;
    Text grouped_out = {};
    text_init(&grouped_out, arena);
    put_history(&grouped_out, grouped, grouped_results, Str{});
    put_char(&grouped_out, '\0');
    {
        char line[64];
        snprintf(line, sizeof(line), "%016llx 5 900\n", static_cast<unsigned long long>(history_key(*grouped, 2)));
        CHECK(strstr(grouped_out.chars.data, line) != nullptr);
    }
    graph_destroy(grouped);

    // An empty history changes nothing.
    Graph* plain = load(arena, kBuild);
    history_apply(plain, Str{});
    CHECK(plain->timed_count == 0 && plain->critical_path_ms == 4000);
    graph_destroy(plain);
}


// Without history, what writes LLVM IR runs before what compiles it, and the IR is then compiled
// largest first, by the size each module turned out to have; with history, by its times.
static void test_run_ir_by_size(Arena* arena) {
    Str dir = temp_dir(arena);
    const u64 sizes[3] = {10000, 60000, 30000};
    Text json = {};
    text_init(&json, arena);
    put(&json, "{\"Actions\":[");
    for (u32 m = 0; m < 3; ++m) {
        // The IR is already there: the stand-in runner writes nothing.
        Text path = {};
        text_init(&path, arena);
        put(&path, dir);
        put(&path, "/uc_exec_test_ir");
        put_u64(&path, m);
        put(&path, ".ll");
        Str ll = text_str(&path);
        char* bytes = push_array_zero<char>(arena, sizes[m]);
        CHECK(file_write(arena, ll, Str{bytes, sizes[m]}));
        char line[512];
        int n = snprintf(line, sizeof(line), "%s{\"Id\":%u,\"StatusDescription\":\"front %u\",\"ProducedItems\":[\"", m ? "," : "", m, m);
        put(&json, Str{line, static_cast<u64>(n)});
        for (u64 i = 0; i < ll.len; ++i) {
            if (ll.data[i] == '\\') put_char(&json, '\\');
            put_char(&json, ll.data[i]);
        }
        n = snprintf(line, sizeof(line), "\"]},{\"Id\":%u,\"StatusDescription\":\"llvm %u\",\"PrerequisiteActions\":[%u],\"ProducedItems\":[\"m%u.obj\"]}",
                     m + 3, m, m, m);
        put(&json, Str{line, static_cast<u64>(n)});
    }
    put(&json, ",{\"Id\":6,\"StatusDescription\":\"link\",\"PrerequisiteActions\":[3,4,5]}]}");
    put_char(&json, '\0');

    Graph* g = load(arena, json.chars.data);
    // (In file order: each frontend, then its LLVM step; the link last.)
    for (u32 m = 0; m < 3; ++m) {
        CHECK(!(g->actions[2 * m].flags & kActionReadsIr) && (g->actions[2 * m + 1].flags & kActionReadsIr));
        CHECK(g->actions[2 * m + 1].cost_ms == kIrDefaultCostMs && g->actions[2 * m].priority == 1000 + kIrDefaultCostMs + 1000);
    }
    FakeRun fake = {};
    RunOptions options = {};
    options.jobs = 1;
    options.quiet = true;
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(run_graph(g, options, fake_run, &fake, &results, &summary));
    const u32 expected[7] = {0, 2, 4, 3, 5, 1, 6};
    for (u32 i = 0; i < 7; ++i) CHECK(fake.started[i] == expected[i]);
    CHECK(g->actions[3].cost_ms == 60000 / kIrBytesPerMs && g->actions[3].priority == 60000 / kIrBytesPerMs + 1000);
    graph_destroy(g);

    // Measured times win over sizes: here the smallest module was the slowest.
    Graph* timed = load(arena, json.chars.data);
    Text history = {};
    text_init(&history, arena);
    put(&history, "jcc-build history 1\n");
    const u32 ms[3] = {9000, 2000, 3000};
    for (u32 m = 0; m < 3; ++m) put_history_line(&history, history_key(*timed, 2 * m + 1), ms[m]);
    history_apply(timed, text_str(&history));
    FakeRun again = {};
    CHECK(run_graph(timed, options, fake_run, &again, &results, &summary));
    // (Frontend 0 heads the costliest chain; 1 and 2's LLVM steps tie, and file order decides.)
    const u32 by_time[7] = {0, 1, 4, 2, 5, 3, 6};
    for (u32 i = 0; i < 7; ++i) CHECK(again.started[i] == by_time[i]);
    CHECK(timed->actions[1].cost_ms == 9000);
    graph_destroy(timed);

    for (u32 m = 0; m < 3; ++m) {
        Text path = {};
        text_init(&path, arena);
        put(&path, dir);
        put(&path, "/uc_exec_test_ir");
        put_u64(&path, m);
        put(&path, ".ll");
        file_delete(arena, text_str(&path));
    }
}

// Remote slots (RemoteRunner): actions UBT lets run remotely go to agents when a local slot has
// not taken them first; links and local-only actions never do; one given back runs here.
struct FakeRemote {
    FakeRun local;
    u32 remote_ran[64];
    u32 remote_count;  // atomic
    u32 returned_action;  // this one is given back the first time
    u32 gave_back;        // atomic
    u32 slots_taken;      // atomic
    u32 last_demand;      // atomic
    u32 hold;             // atomic: while 1, the local slot waits, so the agents get work
};

static bool fake_take_slot(void* context, u32) {
    FakeRemote* fake = static_cast<FakeRemote*>(context);
    atomic_add(&fake->slots_taken, 1u);
    return true;
}

static void fake_demand(void* context, u32 ready) { atomic_store(&static_cast<FakeRemote*>(context)->last_demand, ready); }

static SpawnResult fake_remote_run(void* context, Arena* arena, const Graph& graph, u32 action) {
    FakeRemote* fake = static_cast<FakeRemote*>(context);
    if (action == fake->returned_action && atomic_add(&fake->gave_back, 1u) == 0) {
        SpawnResult back = {};
        back.returned = true;
        return back;
    }
    fake->remote_ran[atomic_add(&fake->remote_count, 1u)] = action;
    SpawnResult result = fake_run(&fake->local, arena, graph, action);
    atomic_store(&fake->hold, 0u);
    return result;
}

static SpawnResult fake_slow_local(void* context, Arena* arena, const Graph& graph, u32 action) {
    FakeRemote* fake = static_cast<FakeRemote*>(context);
    // The first local action waits until an agent has run something, so both kinds of slot get work.
    for (u32 spins = 0; atomic_load(&fake->hold) != 0 && spins < 2000; ++spins) jcc::os_sleep_ms(1);
    return fake_run(&fake->local, arena, graph, action);
}

static void test_run_remote(Arena* arena) {
    Graph* g = load(arena, R"({"Actions":[
        {"Id":0,"Type":"Compile","StatusDescription":"a","bCanExecuteRemotely":true,"bCanExecuteInUBA":true},
        {"Id":1,"Type":"Compile","StatusDescription":"b","bCanExecuteRemotely":true,"bCanExecuteInUBA":true},
        {"Id":2,"Type":"Compile","StatusDescription":"c","bCanExecuteRemotely":true,"bCanExecuteInUBA":true},
        {"Id":3,"Type":"Compile","StatusDescription":"d","bCanExecuteRemotely":true,"bCanExecuteInUBA":true},
        {"Id":4,"Type":"Compile","StatusDescription":"pch","bCanExecuteRemotely":false,"bCanExecuteInUBA":true},
        {"Id":5,"Type":"Compile","StatusDescription":"no-uba","bCanExecuteRemotely":true,"bCanExecuteInUBA":false},
        {"Id":6,"Type":"Link","StatusDescription":"link","bCanExecuteRemotely":true,"bCanExecuteInUBA":true,
         "PrerequisiteActions":[0,1,2,3,4,5]}]})");
    CHECK((g->actions[0].flags & (kActionRemote | kActionInUba)) == (kActionRemote | kActionInUba));
    CHECK(!(g->actions[4].flags & kActionRemote) && !(g->actions[5].flags & kActionInUba));
    FakeRemote fake = {};
    fake.returned_action = 3;
    fake.hold = 1;
    RunOptions options = {};
    options.jobs = 1;
    options.quiet = true;
    options.memory_limit_percent = 100;
    options.remote.slots = 2;
    options.remote.take_slot = fake_take_slot;
    options.remote.run = fake_remote_run;
    options.remote.demand = fake_demand;
    options.remote.context = &fake;
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(run_graph(g, options, fake_slow_local, &fake, &results, &summary));
    CHECK(summary.succeeded == 7 && summary.failed == 0);
    // Whether 3 reaches an agent first depends on which slot takes it; if it does, it comes back.
    CHECK(summary.returned == fake.gave_back && fake.gave_back <= 1);
    CHECK(summary.remote == fake.remote_count && fake.remote_count >= 1);
    for (u32 i = 0; i < fake.remote_count; ++i) CHECK(fake.remote_ran[i] <= 2);  // never 3 (given back), the PCH, no-uba or the link
    CHECK(!results[3].remote && !results[4].remote && !results[5].remote && !results[6].remote);
    u32 remote_flags = 0;
    for (u32 i = 0; i < 7; ++i) remote_flags += results[i].remote;
    CHECK(remote_flags == summary.remote);
    CHECK(fake.last_demand == 0);
    graph_destroy(g);

    // Without take_slot and run, the slots are ignored and everything runs here.
    g = load(arena, R"({"Actions":[{"Id":0,"bCanExecuteRemotely":true,"bCanExecuteInUBA":true}]})");
    FakeRun plain = {};
    RunOptions none = {};
    none.quiet = true;
    none.remote.slots = 4;
    CHECK(run_graph(g, none, fake_run, &plain, &results, &summary));
    CHECK(plain.count == 1 && summary.remote == 0);
    graph_destroy(g);
}

// jcc-build as a UBA host (exec/uba.h), against a stand-in for UbaHost.dll: an "agent" thread
// asks for work, one action is given back, one fails remotely, and both then run here.
#if defined(_WIN32)
#define UBA_TEXT(x) L##x
#else
#define UBA_TEXT(x) x
#endif

struct FakeUbaProcess {
    const UbaChar* fields[4];  // as ProcessStartInfo begins: application, arguments, working dir, description
    u32 action;
    u32 done;       // atomic
    u32 cancelled;  // atomic
    u32 exit_code;
};

struct FakeUba {
    void (*available)(void*, bool);
    void* available_user;
    void (*returned)(void*, void*);
    void* returned_user;
    FakeUbaProcess infos[64];
    u32 info_count;  // atomic
    FakeUbaProcess processes[64];
    u32 process_count;  // atomic
    u32 give_back_action;
    u32 fail_action;
    u32 gave_back;   // atomic
    u32 cancelled;   // atomic
    u32 summaries;   // UBA's summary printed
    u32 requests;    // atomic: the agent's requests for work
    u32 stop_agent;  // atomic
    jcc::OsThread agent;
    bool listening;
    u32 clients;
    char registered[4][512];
    u32 registered_count;  // atomic
    u32 hold_local;        // atomic: the local slot waits while this is 1
};
static FakeUba g_uba;

static void* fake_handle(u64 n) { return reinterpret_cast<void*>(n); }
static void* fake_writer(void (*)(), void (*)(), void (*)(u8, const UbaChar*, u32)) { return fake_handle(1); }
static void fake_destroy_writer(void*) {}
static void* fake_network(void*, u32, u32, u32, bool) { return fake_handle(2); }
static void fake_agent(void*) {
    while (atomic_load(&g_uba.stop_agent) == 0) {
        atomic_add(&g_uba.requests, 1u);
        g_uba.available(g_uba.available_user, false);
        jcc::os_sleep_ms(1);
    }
}
static bool fake_listen(void*, int port, const UbaChar*, const UbaChar*) {
    g_uba.listening = port == 1345;
    return jcc::os_thread_start(&g_uba.agent, fake_agent, nullptr);
}
static bool fake_add_client(void*, const UbaChar*, int, const UbaChar*) { return ++g_uba.clients != 0; }
static void fake_network_stop(void*) {
    atomic_store(&g_uba.stop_agent, 1u);
    jcc::os_thread_join(&g_uba.agent);
}
static void fake_destroy(void*) {}
static void* fake_storage(void*, const UbaChar*, u64, bool, void*, const UbaChar*) { return fake_handle(3); }
static void* fake_session_info(void*, void*, void*, const UbaChar*, const UbaChar*, bool, bool, bool, bool, bool, bool,
                               bool, bool) {
    return fake_handle(4);
}
static void* fake_session(void*, const u8*, u32) { return fake_handle(5); }
static void fake_set_available(void*, void (*available)(void*, bool), void* user) {
    g_uba.available = available;
    g_uba.available_user = user;
}
static void fake_set_returned(void*, void (*returned)(void*, void*), void* user) {
    g_uba.returned = returned;
    g_uba.returned_user = user;
}
static bool fake_register(void*, const UbaChar* path) {
    u32 at = atomic_add(&g_uba.registered_count, 1u);
    if (at >= 4) return true;
    u32 i = 0;
    for (; path[i] && i < 511; ++i) g_uba.registered[at][i] = static_cast<char>(path[i]);
    g_uba.registered[at][i] = 0;
    return true;
}
static void* fake_start_info(const UbaChar* app, const UbaChar* args, const UbaChar* dir, const UbaChar* desc, u32, u64,
                             bool, const UbaChar*, void*) {
    FakeUbaProcess* info = &g_uba.infos[atomic_add(&g_uba.info_count, 1u)];
    info->fields[0] = app;
    info->fields[1] = args;
    info->fields[2] = dir;
    info->fields[3] = desc;
    return info;
}
static void* fake_run_remote(void*, void* start_info, float, const void*, u32, bool) {
    FakeUbaProcess* p = &g_uba.processes[atomic_add(&g_uba.process_count, 1u)];
    *p = *static_cast<FakeUbaProcess*>(start_info);
    p->action = uba_action_from_description(p->fields[3]);
    if (p->action == g_uba.give_back_action) {
        atomic_add(&g_uba.gave_back, 1u);
        g_uba.returned(p, g_uba.returned_user);  // as UBA does when no agent is connected
        return p;
    }
    p->exit_code = p->action == g_uba.fail_action ? 1 : 0;
    atomic_store(&p->done, 1u);
    atomic_store(&g_uba.hold_local, atomic_load(&g_uba.process_count) >= 3 ? 0u : 1u);
    return p;
}
static FakeUbaProcess* fake_process(const void* handle) { return static_cast<FakeUbaProcess*>(const_cast<void*>(handle)); }
static u32 fake_exit_code(const void* h) {
    return atomic_load(&fake_process(h)->cancelled) != 0 ? 0x0FFFFFFFu : fake_process(h)->exit_code;
}
static const UbaChar* fake_log_line(const void*, u32 index) { return index == 0 ? UBA_TEXT("from the agent") : nullptr; }
static u64 fake_ticks(const void*) { return 10; }
static u64 fake_peak(const void*) { return 3ull << 30; }
static bool fake_wait(const void* h, u32) {
    return atomic_load(&fake_process(h)->done) != 0 || atomic_load(&fake_process(h)->cancelled) != 0;
}
static void fake_cancel(const void* h, bool) {
    atomic_store(&fake_process(h)->cancelled, 1u);
    atomic_add(&g_uba.cancelled, 1u);
}
static void fake_destroy_const(const void*) {}
static void fake_summary(void*) { ++g_uba.summaries; }
static const void* fake_get_start_info(const void* process) { return process; }

static UbaApi fake_uba_api() {
    UbaApi api = {};
    api.CreateCallbackLogWriter = fake_writer;
    api.DestroyCallbackLogWriter = fake_destroy_writer;
    api.NetworkServer_Create = fake_network;
    api.NetworkServer_StartListen = fake_listen;
    api.NetworkServer_AddClient = fake_add_client;
    api.NetworkServer_Stop = fake_network_stop;
    api.NetworkServer_Destroy = fake_destroy;
    api.StorageServer_Create = fake_storage;
    api.StorageServer_Destroy = fake_destroy;
    api.SessionServerCreateInfo_Create = fake_session_info;
    api.SessionServerCreateInfo_Destroy = fake_destroy;
    api.SessionServer_Create = fake_session;
    api.SessionServer_SetRemoteProcessAvailable = fake_set_available;
    api.SessionServer_SetRemoteProcessReturned = fake_set_returned;
    api.SessionServer_RegisterNewFile = fake_register;
    api.SessionServer_RunProcessRemote = fake_run_remote;
    api.SessionServer_PrintSummary = fake_summary;
    api.SessionServer_Destroy = fake_destroy;
    api.ProcessStartInfo_Create = fake_start_info;
    api.ProcessStartInfo_Destroy = fake_destroy;
    api.ProcessHandle_GetExitCode = fake_exit_code;
    api.ProcessHandle_GetLogLine = fake_log_line;
    api.ProcessHandle_GetTotalProcessorTime = fake_ticks;
    api.ProcessHandle_GetTotalWallTime = fake_ticks;
    api.ProcessHandle_GetPeakMemory = fake_peak;
    api.ProcessHandle_WaitForExit = fake_wait;
    api.ProcessHandle_Cancel = fake_cancel;
    api.ProcessHandle_Destroy = fake_destroy_const;
    api.Process_GetStartInfo = fake_get_start_info;
    return api;
}

static SpawnResult fake_held_local(void* context, Arena* arena, const Graph& graph, u32 action) {
    // The local slot holds its first action until agents have had three, so they get work.
    for (u32 spins = 0; atomic_load(&g_uba.hold_local) != 0 && spins < 5000; ++spins) jcc::os_sleep_ms(1);
    return fake_run(static_cast<FakeRun*>(context), arena, graph, action);
}

static void test_uba(Arena* arena) {
    CHECK(uba_remote_weight(1, 0) == 1.0f && uba_remote_weight(kUbaMbPerWeight, 0) == 1.0f);
    CHECK(uba_remote_weight(kUbaMbPerWeight * 3 / 2, 0) == 1.5f && uba_remote_weight(1u << 30, 0) == kUbaMaxWeight);
    // Never measured: weighed as kUbaUnknownPeakMb, more than a light compile.
    CHECK(uba_remote_weight(0, kUbaMbPerWeight) == static_cast<float>(kUbaUnknownPeakMb) / kUbaMbPerWeight);
    CHECK(uba_remote_weight(3000, 1000) == 3.0f);

    // Memory kills lower the memory per weight, once per shortage; quiet minutes raise it back.
    {
        UbaWeightControl control = {};
        u64 t = 5 * kUbaLowerIntervalNs;
        control.changed_ns = t;
        CHECK(uba_weight_control_update(&control, 0, t + 1) == kUbaMbPerWeight);
        CHECK(uba_weight_control_update(&control, 1, t + 2) == kUbaMbPerWeight / 4 * 3);
        CHECK(uba_weight_control_update(&control, 3, t + 3) == kUbaMbPerWeight / 4 * 3);  // the same shortage
        t += kUbaLowerIntervalNs + 3;
        CHECK(uba_weight_control_update(&control, 4, t) == kUbaMbPerWeight / 4 * 3 / 4 * 3);
        u32 low = 0;
        for (u32 kills = 5; kills < 40; ++kills) {
            t += kUbaLowerIntervalNs;
            low = uba_weight_control_update(&control, kills, t);
        }
        CHECK(low == kUbaMinMbPerWeight);
        CHECK(uba_weight_control_update(&control, 39, t + kUbaRaiseIntervalNs - 1) == kUbaMinMbPerWeight);
        t += kUbaRaiseIntervalNs;
        CHECK(uba_weight_control_update(&control, 39, t) == kUbaMinMbPerWeight + kUbaMinMbPerWeight / 8);
        for (u32 i = 0; i < 100; ++i) {
            t += kUbaRaiseIntervalNs;
            low = uba_weight_control_update(&control, 39, t);
        }
        CHECK(low == kUbaMbPerWeight);
    }
    CHECK(uba_log_is_memory_kill(UBA_TEXT("Client helper-1 returned process 12 to queue (Running out of memory)"), 68));
    CHECK(!uba_log_is_memory_kill(UBA_TEXT("Client helper-1 returned process 12 to queue (Disconnected)"), 59));
    CHECK(!uba_log_is_memory_kill(UBA_TEXT("(Running out of memory)"), 23));
    CHECK(!uba_log_is_memory_kill(nullptr, 0));

    CHECK(uba_action_from_description(UBA_TEXT("Actor.cpp #12")) == 12);
    CHECK(uba_action_from_description(UBA_TEXT("#0")) == 0);
    CHECK(uba_action_from_description(UBA_TEXT("Actor.cpp")) == ~0u);
    CHECK(uba_action_from_description(UBA_TEXT("Actor.cpp #")) == ~0u);
    CHECK(uba_action_from_description(UBA_TEXT("12")) == ~0u);
    CHECK(uba_action_from_description(nullptr) == ~0u);

    Graph* g = load(arena, R"({"Actions":[
        {"Id":0,"Type":"Compile","StatusDescription":"a","bCanExecuteRemotely":false,"bCanExecuteInUBA":true},
        {"Id":1,"Type":"Compile","StatusDescription":"b","bCanExecuteRemotely":true,"bCanExecuteInUBA":true},
        {"Id":2,"Type":"Compile","StatusDescription":"c","bCanExecuteRemotely":true,"bCanExecuteInUBA":true},
        {"Id":3,"Type":"Compile","StatusDescription":"d","bCanExecuteRemotely":true,"bCanExecuteInUBA":true},
        {"Id":4,"Type":"Link","StatusDescription":"link","PrerequisiteActions":[0,1,2,3]}]})");
    g_uba = {};
    g_uba.give_back_action = 1;
    g_uba.fail_action = 2;
    g_uba.hold_local = 1;
    Text root = {};
    text_init(&root, arena);
    put(&root, temp_dir(arena));
    put(&root, "/jcc-exec-test-uba");
    UbaOptions options = {};
    options.root_dir = text_str(&root);
    options.max_remote = 2;
    options.agents = s("helper-1, helper-2:7001,");
    Uba* uba = uba_start_with(arena, options, g->actions.count, fake_uba_api());
    CHECK(uba != nullptr && g_uba.listening && g_uba.clients == 2);
    if (!uba) return;
    // Agents handed over on --uba-control input; lines that are not one are ignored.
    uba_control_line(uba, arena, s("agent 10.0.0.7 7002 key"));
    uba_control_line(uba, arena, s("  agent\thelper-3   7003"));
    uba_control_line(uba, arena, s("agent helper-4 70x3"));
    uba_control_line(uba, arena, s("agent helper-4 0"));
    uba_control_line(uba, arena, s("agent helper-4 65536"));
    uba_control_line(uba, arena, s("agent helper-4"));
    uba_control_line(uba, arena, s("agents helper-4 7004"));
    uba_control_line(uba, arena, s(""));
    CHECK(g_uba.clients == 4);

    FakeRun local = {};
    RunOptions run = {};
    run.jobs = 1;
    run.quiet = true;
    run.memory_limit_percent = 100;
    run.remote = uba_remote_runner(uba);
    CHECK(run.remote.slots == 2);
    Slice<ActionResult> results = {};
    RunSummary summary = {};
    CHECK(run_graph(g, run, fake_held_local, &local, &results, &summary));
    UbaStats stats = uba_stop(uba, true);
    CHECK(summary.succeeded == 5 && summary.failed == 0);
    CHECK(stats.agents == 4);
    // 0 (local only) is held here; agents get 1 (given back), 2 (fails there) and 3; 1 and 2 then run here.
    CHECK(stats.sent == 3 && stats.ran == 1 && stats.given_back == 1 && stats.failed == 1);
    CHECK(summary.remote == 1 && summary.returned == 2);
    CHECK(results[3].peak_bytes == 3ull << 30 && results[0].peak_bytes == 0);
    CHECK(results[3].remote && !results[0].remote && !results[1].remote && !results[2].remote && !results[4].remote);
    CHECK(g_uba.gave_back == 1 && g_uba.cancelled == 1);
    CHECK(local.count == 4);  // 0, 1, 2 and the link
    CHECK(atomic_load(&g_uba.requests) != 0);
    CHECK(g_uba.summaries == 1);  // actions went to agents
    graph_destroy(g);

#if !defined(_WIN32)
    // A local action's outputs are registered with the session; one it did not write is not.
    Text out = {};
    text_init(&out, arena);
    put(&out, text_str(&root));
    put(&out, "/out.txt");
    Text json = {};
    text_init(&json, arena);
    put(&json, R"({"Actions":[{"Id":0,"CommandPath":"/bin/sh","CommandArguments":"-c \"echo hi > ')");
    put(&json, text_str(&out));
    put(&json, R"('\"","ProducedItems":[")");
    put(&json, text_str(&out));
    put(&json, R"(",")");
    put(&json, text_str(&root));
    put(&json, R"(/never.txt"]}]})");
    put_char(&json, 0);
    g = load(arena, json.chars.data);
    g_uba = {};
    uba = uba_start_with(arena, UbaOptions{.root_dir = text_str(&root)}, g->actions.count, fake_uba_api());
    CHECK(uba != nullptr);
    if (!uba) return;
    ActionRunner runner = {};
    CHECK(spawner_init(&runner.spawner));
    UbaLocalRunner uba_local = {&runner, uba};
    SpawnResult spawned = uba_run_local(&uba_local, arena, *g, 0);
    uba_stop(uba, true);
    CHECK(g_uba.summaries == 0);  // nothing went to an agent: UBA's summary would be all zeros
    CHECK(spawned.started && spawned.exit_code == 0);
    CHECK(g_uba.registered_count == 1 && same(s(g_uba.registered[0]), push_str(arena, text_str(&out)).data));
    graph_destroy(g);
#endif
}

int main() {
    Arena arena = {};
    if (!arena_init(&arena, {.reserve_size = megabytes(256), .name = "exec test"})) return 2;
    test_json_values(&arena);
    test_json_arrays(&arena);
    test_json_errors(&arena);
    test_args(&arena);
    test_put_arg(&arena);
    test_paths(&arena);
    test_graph_load(&arena);
    test_graph_analysis(&arena);
    test_graph_msvc(&arena);
    test_graph_ispc(&arena);
    test_graph_errors(&arena);
    test_plan(&arena);
    test_run_order(&arena);
    test_run_stamp(&arena);
    test_run_priority(&arena);
    test_run_parallel(&arena);
    test_run_failure(&arena);
    test_run_empty(&arena);
    test_memory_load();
    test_run_memory_brake(&arena);
    test_run_adaptive(&arena);
    test_run_remote(&arena);
    test_uba(&arena);
    test_history(&arena);
    test_run_ir_by_size(&arena);
    arena_destroy(&arena);
    if (g_failures) {
        printf("%d check(s) failed\n", g_failures);
        return 1;
    }
    printf("exec tests passed\n");
    return 0;
}
