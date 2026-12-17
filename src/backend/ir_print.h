// The printer: a Module (ir.h) as LLVM IR text.
//
// What it writes is a module LLVM reads and that does what the module that was read does: the
// same symbols with the same linkage, the same instructions with the same flags and attributes.
// It is not the same text. Values and blocks are named by their numbers (%v12, b3), variables'
// initializers are rebuilt from their bytes, and metadata that instructions named is gone.
// This keeps LLVM usable behind our IR, and lets LLVM check the reader: a module read and printed
// must compile to a program that runs as the original does.
#pragma once

#include "backend/ir.h"

namespace uc::be {

// The text, pushed on `out` (and nothing else is left there).
Str ir_print(Module* m, Arena* out);

}  // namespace uc::be
