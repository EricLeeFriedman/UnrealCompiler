// Works out which commands of a build.ninja have to run, and hands them to the scheduler as one graph
// (docs/ninja.md). Ninja's rules decide what is out of date, so that a build does the same work whichever
// of the two runs it.
#pragma once

#include "exec/ninja_file.h"
#include "exec/ninja_log.h"

namespace uc::exec {

struct NinjaEdgeState {
    Range deps;          // in NinjaPlan::deps: the nodes its compiler said it read
    u64 command;         // hash of its command and response file
    const char* reason;  // why it is dirty: a string literal
    u32 reason_node;     // the file `reason` is about
    u8 visit;            // of ninja_plan_make's walk
    bool dirty;          // its command has to run, unless what it waits on turns out unchanged (`must_run`)
    bool must_run;       // its command has to run whatever the ones it waits on do
    bool waits;          // dirty, or waits on an edge that is: part of the graph
};
UC_ASSERT_PLAIN_DATA(NinjaEdgeState);

struct NinjaPlan {
    Arena arena;
    Array<u64> times;              // per node: its last write time, 0 if it is not there
    Array<NinjaEdgeState> states;  // per edge
    Array<u32> deps;
    Array<u32> order;              // the edges the targets need, each after those that make what it reads
    u32 dirty_count;               // commands, without phony edges

    // The graph ninja_plan_graph made.
    Array<u32> action_edges;  // per action: its edge
    Array<u8> after_only;     // per entry of Graph::edges: it only runs after that one, and does not read what it makes
};
UC_ASSERT_PLAIN_DATA(NinjaPlan);

// Reserves memory. The plan must be all-zero.
bool ninja_plan_init(NinjaPlan* plan);
void ninja_plan_destroy(NinjaPlan* plan);

// Finds what has to run to bring `targets` (nodes) up to date. False if a file is missing that nothing makes,
// or if files depend on each other in a circle.
bool ninja_plan_make(NinjaPlan* plan, NinjaFile* file, const NinjaLog* log, Slice<u32> targets, NinjaError* error);

// Fills `graph`, which is empty, with the edges that wait, and links it. `verbose` shows commands in place of
// their descriptions.
bool ninja_plan_graph(NinjaPlan* plan, const NinjaFile* file, const NinjaLog* log, bool verbose, Graph* graph, GraphError* error);

}  // namespace uc::exec
