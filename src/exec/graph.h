// The dependency graph of one build's actions: everything Unreal Build Tool decided has to run,
// read from the file its -WriteOutdatedActions option writes, plus what we work out from it.
//
// Having the whole build in hand before the first process starts is the point of the scheduler.
// The per-action view UBT gives a compiler ("here is one command line") hides what this shows:
// which translation units are compiled with identical settings, which precompiled header each
// one starts from, and which actions the most other work is waiting on.
//
// Strings are interned in `strings`; actions refer to each other by index into `actions`.
#pragma once

#include "base/array.h"
#include "base/string_table.h"

namespace uc::exec {

// A run of entries in one of the graph's arrays. Loops read `first` and `count` straight from the
// owner (`for (u32 e = a.prereqs.first, end = e + a.prereqs.count; ...)`) instead of copying the
// Range to a local first: MSVC 14.52 at /O2 loads such a copy as one 64-bit value and then uses
// all 64 bits, count included, as the index of the loop's first iteration.
struct Range {
    u32 first;
    u32 count;
};

enum class ActionKind : u8 {
    Other,    // run as given, nothing more is known about it
    Compile,  // UBT's "Compile": a C++ translation unit, a PCH, a resource, an ISPC file
    Link,
};

// How an action is carried out.
enum class Route : u8 {
    Spawn,     // start `command_path` with `command_args`: clang-cl, cl, the linker, anything else
    Server,    // the compile server runs the same command, in a process that stays up between builds
    Worker,    // our compiler compiles it in a process that stays for the build's other compiles (graph_route_to_workers)
    Stamp,     // an action it waits on wrote its outputs too (graph_ispc_once): give them the time of now
    Console,   // as Spawn, but the command has our console to itself (Ninja's pool of that name)
    Group,     // no command: only a name for what it waits on (Ninja's `phony`), and not counted as an action
};

constexpr u8 kActionDeleteOutputsOnError = 1;  // UBT: bDeleteProducedItemsOnError
constexpr u8 kActionShowStatus = 2;            // UBT: bShouldOutputStatusDescription
constexpr u8 kActionShowLog = 4;               // UBT: bShouldOutputLog
constexpr u8 kActionReadsIr = 8;   // a prerequisite writes LLVM IR (.ll or .bc) that this action compiles
constexpr u8 kActionTimed = 16;    // cost_ms comes from an earlier run (history_apply), not an estimate
constexpr u8 kActionRemote = 32;   // UBT: bCanExecuteRemotely (another machine may run it)
constexpr u8 kActionInUba = 64;    // UBT: bCanExecuteInUBA (Unreal Build Accelerator may detour it)
constexpr u8 kActionPeakEstimated = 128;  // peak_mb is its module's average (history_apply), not its own

// What compiling LLVM IR at -O2 costs before its size is known: about the median of the editor's
// unity modules (docs/full-build.md, "Order without history"). Once the IR exists, its size says:
// clang 20 takes about 0.54 s per MB of IR text, with a rank correlation of 0.96 over 179 modules.
constexpr u32 kIrDefaultCostMs = 8000;
constexpr u32 kIrBytesPerMs = 1850;

struct Action {
    u32 id;  // the Id UBT gave it; prerequisites are named by it in the file
    ActionKind kind;
    Route route;
    u8 flags;
    StrId type;  // UBT's ActionType as text
    StrId working_dir;
    StrId command_path;
    StrId command_args;
    StrId description;      // "Compile [x64]"
    StrId status;           // "Actor.cpp"
    StrId dependency_list;  // the .d or .dep.json the compiler writes, if any
    Range prereqs;          // in Graph::edges: actions that must finish before this one starts
    Range dependents;       // in Graph::reverse_edges: actions waiting on this one
    Range outputs;          // in Graph::files: what it produces
    Range rsp;              // in Graph::rsp_args: the response file's arguments, unquoted
    u32 pool;               // in Graph::pool_depths: actions of which only so many run at once; 0: no limit
    u32 cost_ms;            // estimated run time
    u32 peak_mb;            // memory it peaked at in an earlier build (history_apply); 0 if unknown
    u32 priority;           // cost of the longest chain of actions from this one to the end of the build
};
UC_ASSERT_PLAIN_DATA(Action);

struct EnvVar {
    StrId name;
    StrId value;
};

// What is known about a compile, one per action (all-zero for every other action).
struct Compile {
    StrId source;        // the translation unit, as path_normalize gives it; 0 if not understood
    u32 group;           // index into Graph::groups, 0 for none
    u32 next_in_group;   // action index + 1 of the next member, 0 at the end
    u32 pch_action;      // action index + 1 of the action that builds the PCH this one includes
    u32 pch_users;       // for an action that builds a PCH: how many compiles include it
    bool creates_pch;
};
UC_ASSERT_PLAIN_DATA(Compile);

// Compiles whose settings are identical: same compiler, working directory and arguments, apart
// from the source file and the files the compile writes. Every member sees the same include
// paths, definitions, forced includes and PCH, so whatever one learns about a header holds for
// all of them. These are the units to parse shared headers for once, to share template
// instantiations within, and to send to a build agent as one batch.
struct Group {
    u64 key;
    u32 count;
    u32 first;       // action index + 1
    u32 last;        // action index + 1
    u32 pch_action;  // action index + 1, or 0: the PCH every member includes
    StrId label;     // the directory the objects go to, which is UBT's module name
};
UC_ASSERT_PLAIN_DATA(Group);

struct Graph {
    Arena arena;    // every array below
    Arena scratch;  // temporaries while loading and analysing
    StringTable strings;

    Array<EnvVar> env;  // variables UBT set for the tools it runs
    Array<Action> actions;
    Array<u32> edges;
    Array<u32> reverse_edges;
    Array<StrId> files;
    Array<StrId> rsp_args;
    Array<u32> pool_depths;  // per pool (Action::pool): how many of its actions run at once. Element 0 is unused
    Array<u32> order;  // every action after its prerequisites

    Array<Compile> compiles;  // parallel to `actions` after graph_analyze
    Array<Group> groups;      // element 0 is unused
    u32 compile_count;        // compiles that are in a group
    u32 pch_count;
    u32 longest_chain;        // actions on the longest path through the graph
    u32 critical_path_ms;     // cost of the costliest path: no number of jobs finishes sooner
    u32 timed_count;          // actions whose cost is a measured time from an earlier run
    u32 estimated_count;      // actions whose cost is the average of their group's measured members
    u64 total_cost_ms;        // cost of every action: the time one job would take
};
UC_ASSERT_PLAIN_DATA(Graph);

struct GraphError {
    const char* message;  // null on success; a string literal
    u64 offset;           // byte offset in the text, for load errors
    u32 action;           // UBT id of the action involved, where there is one
};
UC_ASSERT_PLAIN_DATA(GraphError);

// Reserves the graph's memory. The graph must be all-zero.
bool graph_init(Graph* graph);
void graph_destroy(Graph* graph);

// Reads UBT's action export. `json` is only read during the call.
bool graph_load(Graph* graph, Str json, GraphError* error);

// Resolves prerequisite ids to indices, builds the reverse edges, orders the actions and gives
// each its priority. Fails if a prerequisite is unknown or the graph has a cycle.
bool graph_link(Graph* graph, GraphError* error);

// Works out every action's priority, the critical path and the total cost from the actions'
// `cost_ms`. graph_link does this; call it again after changing costs.
void graph_prioritize(Graph* graph);

// For an action that compiles LLVM IR (kActionReadsIr) without a measured time, once its
// prerequisites have run: its cost from the size of the IR they wrote, and its priority moved by
// the difference. Only the action's own entries change. `scratch` holds temporaries.
void graph_estimate_from_inputs(Graph* graph, Arena* scratch, u32 action);

// Fills `compiles` and `groups`: finds each compile's source, its settings group and its PCH.
// Call after graph_link.
void graph_analyze(Graph* graph);

// Gives every clang-cl compile that creates a PCH the argument that makes it write the debug
// info of the PCH's types once, into the PCH's object file (ucc::kPchDebugInfoArg). The
// translation units that use the PCH then stop describing those types again, each in full,
// which is a large part of their compile time; UBT already links the PCH's object file into
// every module that uses it. Returns how many compiles have the argument. Call after
// graph_analyze.
u32 graph_share_pch_debug_info(Graph* graph);

// UBT compiles each .ispc file twice: once for the header the C++ code includes, dropping the code
// it made, and once for the objects. With `merge`, the first command becomes the second with the
// header asked for too, and the second action only stamps the objects (Route::Stamp), which UBT
// wants newer than the dependency list the first writes. That is for a build with more work than
// job slots: the C++ code waits for the objects as well. A header command that stays on its own
// gets `-O0`, which the header does not depend on. Commands not of the form UBT writes are left
// alone. Call once, after graph_link.
struct IspcOnce {
    u32 merged;    // files compiled once
    u32 headers;   // header commands that stay, with -O0
};
UC_ASSERT_PLAIN_DATA(IspcOnce);
IspcOnce graph_ispc_once(Graph* graph, bool merge);

// How many actions a build has at least when graph_ispc_once should merge. An edit of one .ispc file
// is under it: there both commands run at once, and the C++ code is better off with its header early.
constexpr u32 kIspcMergeMinActions = 500;

// Sends every compile through the compile server (docs/compile-server.md). The server runs the
// command UBT wrote, so the outputs are the same; it is the warm process our own compiler will
// live in. Returns how many actions now go to the server.
u32 graph_route_to_server(Graph* graph);

// Has workers (server/worker.h) compile what one of `compilers`, the programs that are ours, was to: the
// one with the most compiles, if it has at least `min_compiles`. Returns how many compiles, and
// the program.
u32 graph_route_to_workers(Graph* graph, Slice<StrId> compilers, u32 min_compiles, StrId* program);

// How many compiles a build has at least when it uses workers. In a smaller one, such as an edit's, a compile
// with an error would be tried twice, and there are few processes to save.
constexpr u32 kWorkerMinCompiles = 100;

// The command of the first clang-cl compile (clang-cl.exe, or clang-cl off Windows), or empty if
// the build has none, for example because it compiles with MSVC's cl.
Str graph_clang_cl(const Graph* graph);

// Hands every compile whose command is `clang_cl` to our frontend: the command becomes `shim`,
// ucc-shim built with our frontend, with the same arguments. The shim compiles each C++ file to
// its object itself and gives everything else to the real clang-cl, which the caller names to it
// in UCC_REAL_COMPILER (docs/packaging.md). These compiles are started here, never sent to the
// compile server, since the shim uses the server itself for what it passes on. Returns how many
// compiles were handed over.
u32 graph_route_to_frontend(Graph* graph, Str clang_cl, Str shim);

// Splits the compiles of each link that our frontend runs into their halves, with the share step
// between them (ucc::cc_share, src/server/cc_share.h): each compile whose command is one of
// `shims` (ucc.exe, or ucc-shim as --frontend routes to it) and whose object goes to links only,
// one of them making a DLL or executable (the others import libraries), becomes `<shim> --ucc-stage=ir <its arguments>`; one action per link, after those,
// runs `<shim> --ucc-share @<list>`, the list being written beside the link's first such
// object (<link output's name>.ucc-share.rsp); and after that, `<shim> --ucc-stage=llvm <its arguments>` makes each object,
// which the links then wait on. A link with fewer than `min_compiles` such compiles is left as
// it is, as is a compile that creates a precompiled header. Relinks the graph and returns how
// many links were split; 0 if a list cannot be written, with nothing changed.
u32 graph_split_for_sharing(Graph* graph, Slice<StrId> shims, u32 min_compiles);

inline Str graph_str(const Graph* graph, StrId id) { return strtab_get(&graph->strings, id); }

}  // namespace uc::exec
