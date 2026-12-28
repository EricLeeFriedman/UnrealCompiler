// The reader: LLVM IR text to a Module (ir.h).
//
// It reads the LLVM IR our frontend writes and the IR clang writes for C and C++ programs at -O0
// for x86_64-pc-windows-msvc, in one pass over the text and without building tokens. Of a module with
// CodeView debug information it keeps the line of every instruction and the metadata nodes as text
// (Module::inst_locs, metadata), and which variable is in which stack slot (Module::debug_vars); other metadata on
// instructions is skipped. What it does not read (inline assembly bodies are kept as text; scalable vectors, landing pads, constant
// expressions other than address arithmetic) stops the read with a message that names the line.
#pragma once

#include "backend/ir.h"

namespace uc::be {

struct ReadError {
    char message[240];
    u32 line;    // 1-based
    u32 column;  // 1-based
};
UC_ASSERT_PLAIN_DATA(ReadError);

// Reads `text` into `m`, which must be freshly initialised or reset. The byte after the text must be
// readable and 0, with 15 more readable bytes after it (read_file gives that); the module keeps
// pointers into the text, which must outlive it. `scratch` holds the reader's own tables while it
// runs and is left as it was found. On failure `error` says why and the module is not usable.
bool ir_read(Module* m, Str text, Arena* scratch, ReadError* error);

// The whole file, pushed on `arena` and followed by 16 zero bytes. `data` is null if it cannot be read.
Str read_file(Arena* arena, const char* path);

}  // namespace uc::be
