// Runs the commands of a NinjaPlan (docs/ninja.md): what Ninja does around each of them, with the scheduler
// (exec/run.h) deciding when.
#pragma once

#include "exec/ninja_plan.h"
#include "exec/run.h"

namespace uc::exec {

struct NinjaRun {
    NinjaFile* file;
    NinjaLog* log;
    const NinjaPlan* plan;
    ActionRunner runner;
    Lock lock;       // `file` and `log`, which grow by the headers compilers name
    u8* changed;     // per action, once it has ended: whether what it makes is new
    bool dry_run;    // -n: say what would run
    bool keep_rsp;   // -d keeprsp
    bool keep_depfile;  // -d keepdepfile
    bool log_failed;    // the log could not be written
};
UC_ASSERT_PLAIN_DATA(NinjaRun);

// The RunActionFn. `context` is a NinjaRun*. A command that was only out of date because of what it waited on is
// not run if none of that is new after all. After one that ran, the files its compiler said it read go to
// the log and leave its output.
SpawnResult ninja_run_action(void* context, Arena* arena, const Graph& graph, u32 action);

}  // namespace uc::exec
