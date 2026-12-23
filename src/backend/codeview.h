// What a debugger reads about a module, in CodeView: the contents of the object's .debug$S sections. It
// has the module's compiler and source files, and each function's name, size, frame and line table.
// Variables and types are not written yet.
#pragma once

#include "backend/codegen.h"

namespace uc::be {

// The first four bytes of a section of CodeView.
constexpr u32 CODEVIEW_SIGNATURE = 4;

// Six bytes that say where a function is: its offset in its section, then the section's number.
struct DebugReloc {
    u32 offset;  // in the piece
    u32 symbol;
};
UC_ASSERT_PLAIN_DATA(DebugReloc);

// A stretch of whole subsections. A function's piece goes in the section of its COMDAT; the others go
// together, in their order.
struct DebugPiece {
    u32 symbol;       // the function, or 0
    u32 first, size;  // in DebugSymbols::bytes
    u32 first_reloc, reloc_count;
};
UC_ASSERT_PLAIN_DATA(DebugPiece);

struct DebugSymbols {
    Array<u8> bytes;
    Array<DebugReloc> relocs;
    Array<DebugPiece> pieces;
};
UC_ASSERT_PLAIN_DATA(DebugSymbols);

// `m` has a compile unit. The arrays are put on `arena`.
void codeview_symbols(const Module* m, const Codegen* cg, Arena* arena, DebugSymbols* out);

}  // namespace uc::be
