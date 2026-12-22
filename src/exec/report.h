// What ucc-build says about a build: a few lines for the console, and a JSON file with the
// groups, PCHs and per-action timings for tools that plan from them.
#pragma once

#include "exec/graph.h"
#include "exec/run.h"
#include "exec/text.h"

namespace uc::exec {

// A short description of the analysed graph: action counts, settings groups, PCHs.
void put_analysis_summary(Text* text, const Graph& graph);

// One line on what the history file says the build will cost; nothing if no action has a time.
void put_timing_summary(Text* text, const Graph& graph);

// Two lines on the machine and how much of it a run of `actions` actions with `options` uses, as
// UBT's own executors say before they start: the cores, the memory, and how many actions run at
// once and why.
void put_parallelism(Text* text, const RunOptions& options, u32 actions);

// One line on how a run went, with how many actions ran at once on average and at the most.
void put_run_summary(Text* text, const RunSummary& summary);

// Phase records (--profile, docs/profiling.md). Each compile our frontend takes appends lines of
// JSON to <object>.ucc.prof beside its object when UCC_PROFILE is set; these collect them.
//
// Deletes the records an earlier run left beside the outputs of the graph's compiles, so that
// none is taken for this run's.
void profile_forget(Arena* scratch, const Graph& graph);
// Reads and deletes the records of every compile: one entry per action, the lines of its first
// output's record (empty for none). Lines that are not one JSON object each are dropped.
// Returns how many actions have one.
u32 profile_gather(Arena* arena, const Graph& graph, Slice<Str>* records);

// The whole report as JSON. `results` and `summary` may be null for a graph that was not run, and
// `records` (from profile_gather) for a run without --profile.
void put_report_json(Text* text, const Graph& graph, const Slice<ActionResult>* results, const RunSummary* summary,
                     const Slice<Str>* records = nullptr);

}  // namespace uc::exec
