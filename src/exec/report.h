// What the executor says about a build: a few lines for the console, and a JSON file with the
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

// One line on how a run went.
void put_run_summary(Text* text, const RunSummary& summary);

// The whole report as JSON. `results` and `summary` may be null for a graph that was not run.
void put_report_json(Text* text, const Graph& graph, const Slice<ActionResult>* results, const RunSummary* summary);

}  // namespace uc::exec
