// Which of a build's compiles are our compiler's, and the processes that do them (Route::Worker).
#pragma once

#include "exec/graph.h"
#include "exec/run.h"
#include "exec/text.h"

namespace uc::exec {

// The commands of the build's compiles that are our shim: `frontend_shim`, the one --frontend routes to (or
// empty), and any compiler with ucc.cfg beside it (the Compiler=Ucc toolchain's ucc.exe).
Slice<StrId> our_compilers(Arena* arena, Graph* graph, Str frontend_shim);

// Has processes that stay for the build do its compiles by our compiler, if there are enough of them and our own
// backend makes the objects. The workers for ActionRunner, or null. Call once the environment is set.
CompileWorkers* compile_workers_begin(Arena* arena, Graph* graph, Str frontend_shim);

// One line on what they did.
void put_workers_summary(Text* text, const CompileWorkers& workers);

}  // namespace uc::exec
