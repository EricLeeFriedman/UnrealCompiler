// `ucc-backend compile` and `object-stubs <module.ll> -o <out.obj> ...`: see compile.cpp.
#pragma once

#include "backend/ir.h"

namespace uc::be {

// `argv` holds the arguments after the command: a module, -o, its object, any number of times.
// Returns the exit status.
int compile_main(bool stubs, int argc, char** argv, Module* m, Arena* files, Arena* scratch);

}  // namespace uc::be
