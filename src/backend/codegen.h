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

struct FunctionCode {
    u32 function;  // in Module::functions
    u32 code, code_size;  // in Codegen::code; jump tables that follow the instructions included
    u32 body_size;        // the instructions alone: what the unwind entry covers
    u32 first_reloc, reloc_count;    // in Codegen::relocs, by offset
    // UNWIND_INFO, as Windows defines it. The codes are in the order the format wants (last
    // prologue instruction first), ready to be copied. No codes and no frame register: a function
    // that moves neither the stack pointer nor a saved register, which needs no unwind entry.
    u32 first_unwind;
    u8 unwind_count;     // 16-bit slots in Codegen::unwind (without padding to an even number)
    u8 prologue_size;
    u8 frame_register;   // 0: none
    u8 frame_offset;     // in units of 16 bytes
};
UC_ASSERT_PLAIN_DATA(FunctionCode);

// Where a block whose address the module takes is in its function's code.
struct BlockLabel {
    u32 symbol;  // the function
    u32 block;
    u32 offset;
};
UC_ASSERT_PLAIN_DATA(BlockLabel);

struct Codegen {
    bool no_handlers;  // set by the caller: a function that handles exceptions is generated without its
                       // handlers, for a place where nothing unwinds. Else it is not generated.
    Arena arenas[9];  // one for each table, so each grows in place
    Array<u8> code;
    Array<CodeReloc> relocs;
    Array<u16> unwind;
    Array<FunctionCode> functions;
    Array<PoolConst> pool;
    Array<u8> pool_data;
    Array<Reloc> pool_relocs;
    Array<Str> externs;
    Array<BlockLabel> labels;
    HashIndex pool_index;  // by the bytes and relocations of a constant
    Arena misc;
    Arena scratch;         // what one function needs; empty between functions
    Arena body_code, prologue_code;  // the function being generated, before its parts are joined
    Array<u16> intrinsics;           // by symbol: the intrinsic it is (cg_intrinsic.cpp), or 0
    Array<BlockLabel> taken_blocks;  // whose address something in the module is (offset: not used)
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
