// `ucc-backend object-stubs <module.ll> -o <out.obj> ...`: see object_stubs.cpp.
#pragma once

#include "backend/ir.h"

namespace uc::be {

// `argv` holds the arguments after the command: a module, -o, its object, any number of times.
// Returns the exit status.
int object_stubs_main(int argc, char** argv, Module* m, Arena* files, Arena* scratch);

}  // namespace uc::be
