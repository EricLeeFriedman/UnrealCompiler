// What a debugger reads about a module, in CodeView: the contents of the object's .debug$S sections, which
// have the module's compiler, source files and global variables, and each function's name, type, size, frame, variables and line
// table; and of .debug$T and .debug$H, the types (codeview_types.h).
#pragma once

#include "backend/codegen.h"

namespace uc::be {

// The first four bytes of a section of CodeView.
constexpr u32 CODEVIEW_SIGNATURE = 4;

// Six bytes that say where a function or a variable is, or a place in it: its offset in its section, then the section's number.
struct DebugReloc {
    u32 offset;  // in the piece; the four bytes there are the distance from its start
    u32 symbol;
};
UC_ASSERT_PLAIN_DATA(DebugReloc);

// A stretch of whole subsections. The piece of a function or a variable goes in the section of its COMDAT; the others go
// together, in their order.
struct DebugPiece {
    u32 symbol;       // the function or variable, or 0
    u32 first, size;  // in DebugSymbols::bytes
    u32 first_reloc, reloc_count;
};
UC_ASSERT_PLAIN_DATA(DebugPiece);

struct DebugSymbols {
    Array<u8> bytes;
    Array<DebugReloc> relocs;
    Array<DebugPiece> pieces;
    Str types;   // what .debug$T has, without its first four bytes
    Str hashes;  // of each type; empty when the module does not ask for them
};
UC_ASSERT_PLAIN_DATA(DebugSymbols);

// A source file's whole path, from the folder and the name that a metadata node has.
Str codeview_path(Arena* arena, Str folder, Str name);

// `m` has a compile unit. The arrays are put on `arena`.
void codeview_symbols(const Module* m, const Codegen* cg, Arena* arena, DebugSymbols* out);

}  // namespace uc::be
