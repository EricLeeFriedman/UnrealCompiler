// The build plan: ucc-build's own input file, which any build system can write (docs/build-systems.md has the format).
//
// It is read into the same Graph as the action file of UBT's -WriteOutdatedActions (graph_load), and everything
// after that is the same for both. A plan comes from code that people write to connect a build system, so a key that
// is misspelt or a file that two actions write is an error. (Of UBT's file, keys not needed are passed over.)
#pragma once

#include "exec/graph.h"
#include "exec/text.h"

namespace uc::exec {

// The version of the format this reads, which a plan has to name.
constexpr u32 kPlanVersion = 1;

// Whether `json` is a build plan and not UBT's action file: UBT's has "Actions", a plan "actions". `scratch` holds
// temporaries.
bool plan_is(Arena* scratch, Str json);

// Reads a plan. Relative paths in it start at `cwd`, a full path. `json` is only read during the call. Call
// graph_link next, as after graph_load.
bool plan_load(Graph* graph, Str json, Str cwd, GraphError* error);

// Looks for mistakes in a graph that loads all the same: an action whose command line names a file that another action
// makes, without waiting for it. Describes the first few in `text` and returns how many there are. Adds which compiles
// by `compilers`, the programs that are ours, have a form our frontend leaves to clang-cl (server/cc_args.h); those
// are no mistakes and not counted. Call after graph_analyze.
u32 plan_check(Graph* graph, Slice<StrId> compilers, Text* text);

}  // namespace uc::exec
