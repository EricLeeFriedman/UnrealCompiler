// The text of inline assembly to machine code: a small assembler for x64 instructions in both ways
// of writing them, AT&T's (GNU asm) and Intel's (__asm).
//
// It knows the instructions of its table (asm_text.cpp) and says which one it does not know. The
// bytes are written by the encoder the code generator uses (x64.h).
#pragma once

#include "backend/x64.h"

namespace uc::be {

enum AsmOperandKind : u8 { ASM_NONE = 0, ASM_REG, ASM_MEM, ASM_IMM, ASM_SYMBOL };

// What "$0", "$1", ... in the text stand for.
struct AsmOperand {
    u8 kind;
    u8 size;  // of a register, in bytes, unless the text asks for another
    Reg reg;
    u8 pad;
    u32 ref;  // ASM_SYMBOL: its address (REF_*) plus `imm`
    i64 imm;
    Mem mem;
};
UC_ASSERT_PLAIN_DATA(AsmOperand);

struct AsmText {
    Str text;     // as LLVM IR has it, without the escapes of its string: "$$" is a dollar sign
    bool intel;
    Slice<const AsmOperand> operands;
    Arena* scratch;
    // The reference to a symbol the text names; null: none can be named.
    u32 (*symbol_ref)(void* user, Str name);
    void* user;
};
UC_ASSERT_PLAIN_DATA(AsmText);

// Appends the instructions. False, with what is wrong in `error`, when there is one it does not know.
bool assemble(Asm* a, const AsmText& in, char* error, u32 error_size);

// A register by its name in any case, without "%": its number, and its size in bytes (16 for an xmm
// register, 10 for st, numbered in `reg` from 0). NO_REG when it is not one we know.
enum AsmRegClass : u8 { ARC_NONE = 0, ARC_GPR, ARC_HIGH /* ah to bh, numbered 4 to 7 */, ARC_XMM, ARC_ST, ARC_SEGMENT, ARC_CONTROL, ARC_DEBUG, ARC_IP };
struct AsmReg {
    u8 cls;
    u8 size;
    Reg reg;
};
UC_ASSERT_PLAIN_DATA(AsmReg);
AsmReg asm_find_register(Str name);
// "ne", "nz", "c", ...: false when it is not a condition.
bool asm_find_condition(Str name, Cond* out);

}  // namespace uc::be
