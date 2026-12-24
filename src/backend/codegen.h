// The baseline code generator: a verified module (ir.h) to x64 machine code for Windows, a function
// at a time, and what the object writer (coff.h) needs beside the bytes.
//
// How it generates code is described at the top of codegen.cpp. What comes out is flat tables again:
// the code of all functions in one array, their relocations in another, unwind codes in a third,
// and a table of constants the code reads. A function is a range of each.
#pragma once

#include "backend/ir.h"

namespace uc::be {

// What a relocation in code refers to: a 2-bit kind and 30 bits of payload.
enum : u32 {
    REF_SYMBOL = 0,  // a symbol of the module
    REF_IMPORT = 1,  // the import table entry of a symbol of the module: __imp_<name>
    REF_POOL = 2,    // an entry of Codegen::pool
    REF_EXTERN = 3,  // a name the code needs that the module does not declare (memcpy, __chkstk,
                     // _tls_index): an entry of Codegen::externs
    REF_SHIFT = 30,
    REF_PAYLOAD = (1u << 30) - 1,
};
constexpr u32 ref_kind(u32 ref) { return ref >> REF_SHIFT; }
constexpr u32 ref_payload(u32 ref) { return ref & REF_PAYLOAD; }
constexpr u32 ref_make(u32 kind, u32 payload) { return (kind << REF_SHIFT) | payload; }

enum CodeRelocKind : u8 {
    CR_REL32 = 0,  // target + addend - (address of the field + 4)
    CR_SECREL,     // target + addend, from the start of its section (.tls$)
};

// Four bytes of code to patch. The field itself holds zero; the addend is only here.
struct CodeReloc {
    u32 offset;  // from the start of the function
    u32 ref;     // REF_*
    i32 addend;
    u8 kind;
    u8 pad[3];
};
UC_ASSERT_PLAIN_DATA(CodeReloc);

// A constant the code reads from memory: read-only bytes, and the addresses to put in them.
struct PoolConst {
    u32 data;  // where its bytes start in Codegen::pool_data
    u32 size;
    u32 first_reloc, reloc_count;  // in Codegen::pool_relocs, offsets from the start of the constant
    u8 align_log2;
    u8 pad[3];
};
UC_ASSERT_PLAIN_DATA(PoolConst);

// From `offset` of a function's code on, the code is of the line of `loc` (Module::debug_locs).
struct LineEntry {
    u32 offset;
    u32 loc;
};
UC_ASSERT_PLAIN_DATA(LineEntry);

enum : u8 {
    FRAME_POINTER = 1,     // its variables are found from rbp, not from the stack pointer
    FRAME_ALLOCA = 2,      // it moves the stack pointer
    FRAME_SETJMP = 4,
    FRAME_ASM = 8,         // it has inline assembly
};

// Where a variable of the program is (Module::debug_vars), from `start` to `end` in the function's code. One in
// the frame is there in the funclets too.
struct VarPlace {
    u32 node;    // as in DebugVar
    u32 site;    // too
    u8 reg;      // the register it is in, or VAR_IN_FRAME, or VAR_NOWHERE: nothing uses it
    u8 size;     // of what is in the register
    u8 is_float;
    u8 is_near;  // not in the register but in memory, `offset` from what is in the register
    i32 offset;  // in the frame, from the stack pointer after the prologue
    u32 start, end;
    i64 value;   // VAR_CONSTANT: what it always is
    u32 first_range, range_count;  // VAR_IN_RANGES: in Codegen::var_ranges, by `at`, then by the place, then by where they start
};
UC_ASSERT_PLAIN_DATA(VarPlace);
enum : u8 { VAR_CONSTANT = 0xFC, VAR_IN_RANGES = 0xFD /* see Codegen::var_ranges */, VAR_IN_FRAME = 0xFE, VAR_NOWHERE = 0xFF };

// Where some bytes of a variable are for a stretch of its function's code. A variable that the optimizer made into values
// has any number of them.
struct VarRange {
    u32 var;          // in Codegen::vars, from the function's first
    u32 start, end;
    i32 offset;       // VAR_IN_FRAME: in the frame
    u16 at, size;     // the bytes of the variable
    u8 reg;           // or VAR_IN_FRAME
    u8 is_float;
    u8 is_part;       // the variable has more bytes than these
    u8 base;          // VAR_IN_FRAME: the register that has the frame's address there
};
UC_ASSERT_PLAIN_DATA(VarRange);

// Between which blocks, by their place in the code, a function has code of a call that was inlined.
struct SiteBlocks { u32 function, first, last; };
UC_ASSERT_PLAIN_DATA(SiteBlocks);

struct FunctionCode {
    u32 function;  // in Module::functions
    u32 code, code_size;  // in Codegen::code; jump tables that follow the instructions included
    u32 first_reloc, reloc_count;    // in Codegen::relocs, by offset
    u32 first_part, part_count;      // in Codegen::parts; none: a function that moves neither the stack
                                     // pointer nor a saved register, which needs no unwind entry
    // What the exception handler is told (cg_eh.cpp), in Codegen::eh_words and eh_relocs. It goes
    // after the unwind information of the function's parts, which is written last part first.
    u32 first_eh_word, eh_word_count;
    u32 first_eh_reloc, eh_reloc_count;
    u32 personality;                 // the handler's symbol, when a part has one
    // For a debugger. No lines: the module has no debug information, or not for this function.
    u32 first_line, line_count;      // in Codegen::lines, by offset
    u32 frame_size;                  // what the prologue takes from the stack pointer after its pushes
    u32 pushed_size;
    u32 frame_flags;                 // FRAME_*
    u32 first_var, var_count;        // in Codegen::vars
};
UC_ASSERT_PLAIN_DATA(FunctionCode);

enum PartHandler : u8 {
    PART_PLAIN = 0,   // no handler
    PART_WORDS,       // the handler, then the function's words (structured exceptions; the first part only)
    PART_TABLE,       // the handler, then the image-relative address of the words (C++)
};

// A stretch of a function's instructions with an unwind entry of its own: the function itself, then
// each of its funclets. UNWIND_INFO is as Windows defines it: the codes are in the order the format
// wants (last prologue instruction first), ready to be copied.
struct CodePart {
    u32 start, end;      // from the start of the function's code
    u32 first_unwind;
    u8 unwind_count;     // 16-bit slots in Codegen::unwind (without padding to an even number)
    u8 prologue_size;
    u8 frame_register;   // 0: none. It holds what the stack pointer is after the prologue.
    u8 handler;          // PartHandler
};
UC_ASSERT_PLAIN_DATA(CodePart);

// A word of the exception tables that is an image-relative address: of `base` plus what the word holds.
struct EhReloc {
    u32 word;  // from the function's first
    u32 base;  // EH_CODE: the function's code; EH_WORDS: its words; else a symbol of the module
};
UC_ASSERT_PLAIN_DATA(EhReloc);
constexpr u32 EH_CODE = 0xFFFFFFFF, EH_WORDS = 0xFFFFFFFE;

// Where a block whose address the module takes is in its function's code.
struct BlockLabel {
    u32 symbol;  // the function
    u32 block;
    u32 offset;
};
UC_ASSERT_PLAIN_DATA(BlockLabel);

// A stack slot that a function lets others find (llvm.localescape), and code that asks where one is
// (llvm.localrecover), which is filled in when every function's frame is known.
struct EscapedSlot {
    u32 symbol;  // the function
    u32 index;
    u32 at;      // the slot: its distance from the function's frame; the code: where its four bytes are in Codegen::code
};
UC_ASSERT_PLAIN_DATA(EscapedSlot);

struct Codegen {
    u8 twice;          // generate every function a second time, as one is that had too few registers, for tests
    Arena arenas[15];  // one for each table, so each grows in place
    Array<u8> code;
    Array<CodeReloc> relocs;
    Array<u16> unwind;
    Array<FunctionCode> functions;
    Array<CodePart> parts;
    Array<u32> eh_words;
    Array<EhReloc> eh_relocs;
    Array<PoolConst> pool;
    Array<u8> pool_data;
    Array<Reloc> pool_relocs;
    Array<Str> externs;
    Array<BlockLabel> labels;
    Array<LineEntry> lines;
    Array<VarPlace> vars;
    Array<VarRange> var_ranges;
    HashIndex pool_index;  // by the bytes and relocations of a constant
    Arena misc;
    Arena scratch;         // what one function needs; empty between functions
    Arena body_code, prologue_code;  // the function being generated, before its parts are joined
    Array<u16> intrinsics;           // by symbol: the intrinsic it is (cg_intrinsic.cpp), or 0
    Array<EscapedSlot> escaped, recovers;
    SiteBlocks* site_blocks;         // by entry of Module::debug_sites, when the module has notes of values
    Array<BlockLabel> taken_blocks;  // whose address something in the module is (offset: not used)
    // Set by the caller, for a module nobody optimized: a variable of the program keeps its place after its last use, for the
    // debugger. (With and without debug information: the code is the same.) An `optnone` function's do in any module.
    u8 keep_variables;
};
UC_ASSERT_PLAIN_DATA(Codegen);

struct CodegenError {
    u32 function;       // in Module::functions
    char message[256];  // what the function has that is not generated
};
UC_ASSERT_PLAIN_DATA(CodegenError);

bool codegen_init(Codegen* cg);
void codegen_destroy(Codegen* cg);
void codegen_reset(Codegen* cg);

// Generates every function of `m`, which ir_verify has accepted. False when a function has
// something we do not generate yet: the module then goes to LLVM whole.
bool codegen_module(Codegen* cg, Module* m, CodegenError* error);

}  // namespace uc::be
