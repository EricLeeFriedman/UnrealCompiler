// How long each action took in earlier builds, kept in a small text file between runs.
//
// The scheduler starts the action with the costliest chain of work behind it. Without measured
// times every action costs the same and that is just the longest chain; with them it is the
// real critical path, and the build's time can be estimated before it starts.
//
// The file is a header line, then one line per action: a 16-digit hexadecimal key, the wall
// time in milliseconds and the memory it peaked at in MB, where known (Action::peak_mb, which
// weighs it for the next agent: uba_remote_weight). A peak measured on an agent replaces the old
// one; one measured here only raises it. The key is a hash of the action's first output path (or
// of its command when it has no outputs), so it names the same action in every later export of
// the build.
#pragma once

#include "exec/graph.h"
#include "exec/run.h"
#include "exec/text.h"

namespace uc::exec {

// The key an action has in the history file. Never all-ones.
u64 history_key(const Graph& graph, u32 action);

// Gives each action in `history` its measured time as its cost. A translation unit that has no
// measurement but whose settings group has some gets the group's average. Then recomputes
// priorities. Call after graph_analyze; lines that do not parse are ignored.
void history_apply(Graph* graph, Str history);

// Writes the history for the next run: the time of every action that succeeded in `results`,
// and the entries of `old_history` for actions that did not run this time.
void put_history(Text* text, Graph* graph, Slice<ActionResult> results, Str old_history);

}  // namespace uc::exec
