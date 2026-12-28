// The x64 encoder: one small function for each shape of instruction, writing bytes at a cursor.
//
// An instruction is an `Enc`, a packed constant that says its prefix, opcode map and opcode, given
// to x_rr (register, register), x_rm (register, memory) or a wrapper that adds an immediate. The
// lists below name every one the code generator uses. tests/backend/encoder_test.py has LLVM
// disassemble each with every kind of operand.
#pragma once

#include "backend/codegen.h"

namespace uc::be {

// ---- operands -------------------------------------------------------------------------------------

using Reg = u8;
constexpr Reg
    RAX = 0, RCX = 1, RDX = 2, RBX = 3, RSP = 4, RBP = 5, RSI = 6, RDI = 7,
    R8 = 8, R9 = 9, R10 = 10, R11 = 11, R12 = 12, R13 = 13, R14 = 14, R15 = 15,
    XMM0 = 16, XMM1 = 17, XMM2 = 18, XMM3 = 19, XMM4 = 20, XMM5 = 21, XMM6 = 22, XMM7 = 23,
    XMM8 = 24, XMM9 = 25, XMM10 = 26, XMM11 = 27, XMM12 = 28, XMM13 = 29, XMM14 = 30, XMM15 = 31,
    NO_REG = 0xFF;
constexpr bool is_xmm(Reg r) { return r >= XMM0 && r <= XMM15; }
constexpr u32 reg_bit(Reg r) { return 1u << r; }
constexpr u32 CALLEE_SAVED = reg_bit(RBX) | reg_bit(RBP) | reg_bit(RSI) | reg_bit(RDI) | reg_bit(R12) | reg_bit(R13) | reg_bit(R14) | reg_bit(R15) | 0xFFC00000u;  // (xmm6 to xmm15 too)

enum MemKind : u8 {
    MEM_BASE = 0,   // [base + index << scale + disp]; base or index may be NO_REG. With a `ref`, that variable's place in
                    // the thread's block is added, by a relocation
    MEM_REF,        // [rip + ref + disp], with a relocation (REF_*)
    MEM_BLOCK,      // [rip + the start of block `ref`]: only lea takes one
    MEM_INCOMING,   // [the caller's stack arguments + disp]: the frame's size is added at the end
};
struct Mem {
    u8 kind;
    Reg base;
    Reg index;
    u8 scale;     // log2
    u8 segment;   // 0, or the prefix byte of gs (0x65) or fs (0x64)
    u8 pad[3];
    i32 disp;
    u32 ref;
};
UC_ASSERT_PLAIN_DATA(Mem);
constexpr Mem mem_base(Reg base, i32 disp) { return Mem{MEM_BASE, base, NO_REG, 0, 0, {}, disp, 0}; }
constexpr Mem mem_index(Reg base, Reg index, u8 scale, i32 disp) { return Mem{MEM_BASE, base, index, scale, 0, {}, disp, 0}; }
constexpr Mem mem_ref(u32 ref, i32 disp) { return Mem{MEM_REF, NO_REG, NO_REG, 0, 0, {}, disp, ref}; }
constexpr bool is_one_register(const Mem& m) { return m.kind == MEM_BASE && m.index == NO_REG && !m.ref; }  // (and disp)
constexpr Mem mem_plus(Mem m, i32 more) { m.disp += more; return m; }

enum Cond : u8 { CC_O = 0, CC_NO, CC_B, CC_AE, CC_E, CC_NE, CC_BE, CC_A, CC_S, CC_NS, CC_P, CC_NP, CC_L, CC_GE, CC_LE, CC_G };
constexpr Cond cond_not(Cond c) { return static_cast<Cond>(c ^ 1); }

// ---- instructions ---------------------------------------------------------------------------------

using Enc = u32;
constexpr Enc E_0F = 1 << 8, E_0F38 = 2 << 8, E_0F3A = 3 << 8, E_MAP = 3 << 8;
constexpr Enc E_66 = 1 << 10, E_F3 = 2 << 10, E_F2 = 3 << 10, E_PREFIX = 3 << 10;
constexpr Enc E_W = 1 << 12;     // 64-bit operands
constexpr Enc E_BREG = 1 << 13;  // the register operand is a byte: spl, bpl, sil and dil need a REX prefix
constexpr Enc E_BRM = 1 << 14;   // the register-or-memory operand is

// The eight operations that share an encoding. As a number: the opcode is op * 8 + form.
enum Alu : u8 { ALU_ADD = 0, ALU_OR, ALU_ADC, ALU_SBB, ALU_AND, ALU_SUB, ALU_XOR, ALU_CMP };
enum Shift : u8 { SH_ROL = 0, SH_ROR, SH_SHL = 4, SH_SHR, SH_SAR = 7 };
enum Unary : u8 { UN_NOT = 2, UN_NEG, UN_MUL, UN_IMUL, UN_DIV, UN_IDIV };  // the last four: rdx:rax

// Integer instructions with a register destination, for x_rr and x_rm. size() adds the operand size.
constexpr Enc
    X_IMUL = E_0F | 0xAF,
    X_BSF = E_0F | 0xBC, X_BSR = E_0F | 0xBD,
    X_POPCNT = E_F3 | E_0F | 0xB8, X_LZCNT = E_F3 | E_0F | 0xBD, X_TZCNT = E_F3 | E_0F | 0xBC,
    X_MOVZX8 = E_0F | 0xB6 | E_BRM, X_MOVZX16 = E_0F | 0xB7,
    X_MOVSX8 = E_0F | 0xBE | E_BRM, X_MOVSX16 = E_0F | 0xBF, X_MOVSXD = 0x63 | E_W,
    X_CMOV = E_0F | 0x40,  // + the condition
    X_LEA = 0x8D | E_W,
    X_CRC32_8 = E_F2 | E_0F38 | 0xF0 | E_BRM, X_CRC32 = E_F2 | E_0F38 | 0xF1;

// SSE instructions `op xmm, xmm/mem` (or as said).
constexpr Enc
    X_MOVSS = E_F3 | E_0F | 0x10, X_MOVSD = E_F2 | E_0F | 0x10,  // from memory: the rest of the register is zeroed
    X_MOVSS_ST = E_F3 | E_0F | 0x11, X_MOVSD_ST = E_F2 | E_0F | 0x11,  // to memory
    X_MOVUPS = E_0F | 0x10, X_MOVUPS_ST = E_0F | 0x11, X_MOVAPS = E_0F | 0x28, X_MOVAPS_ST = E_0F | 0x29,
    X_MOVDQA = E_66 | E_0F | 0x6F,
    X_MOVQ = E_F3 | E_0F | 0x7E, X_MOVQ_ST = E_66 | E_0F | 0xD6,
    X_MOVD_TO_XMM = E_66 | E_0F | 0x6E, X_MOVD_FROM_XMM = E_66 | E_0F | 0x7E,  // (reg: the xmm; rm: the general one; E_W: movq)
    X_MOVHLPS = E_0F | 0x12, X_MOVLHPS = E_0F | 0x16,
    X_MOVHPS = X_MOVLHPS, X_MOVHPS_ST = E_0F | 0x17,  // from 8 bytes of memory to the upper half, and back
    X_MOVMSKPS = E_0F | 0x50, X_MOVMSKPD = E_66 | E_0F | 0x50, X_PMOVMSKB = E_66 | E_0F | 0xD7,  // to a general register
    X_ADDPS = E_0F | 0x58, X_MULPS = E_0F | 0x59, X_SUBPS = E_0F | 0x5C, X_MINPS = E_0F | 0x5D, X_DIVPS = E_0F | 0x5E, X_MAXPS = E_0F | 0x5F,
    X_SQRTPS = E_0F | 0x51, X_RSQRTPS = E_0F | 0x52, X_RCPPS = E_0F | 0x53,
    // (Those of one float, one double and two doubles: the same with E_F3, E_F2 or E_66.)
    X_ANDPS = E_0F | 0x54, X_ANDNPS = E_0F | 0x55, X_ORPS = E_0F | 0x56, X_XORPS = E_0F | 0x57,
    X_UCOMISS = E_0F | 0x2E, X_UCOMISD = E_66 | E_0F | 0x2E,
    X_CVTSS2SD = E_F3 | E_0F | 0x5A, X_CVTSD2SS = E_F2 | E_0F | 0x5A, X_CVTPS2PD = E_0F | 0x5A, X_CVTPD2PS = E_66 | E_0F | 0x5A,
    X_CVTSI2SS = E_F3 | E_0F | 0x2A, X_CVTSI2SD = E_F2 | E_0F | 0x2A,      // from a general register (E_W: 64 bits)
    X_CVTTSS2SI = E_F3 | E_0F | 0x2C, X_CVTTSD2SI = E_F2 | E_0F | 0x2C,    // to a general register
    X_CVTSS2SI = E_F3 | E_0F | 0x2D, X_CVTSD2SI = E_F2 | E_0F | 0x2D,
    X_CVTDQ2PS = E_0F | 0x5B, X_CVTPS2DQ = E_66 | E_0F | 0x5B, X_CVTTPS2DQ = E_F3 | E_0F | 0x5B,
    X_CVTDQ2PD = E_F3 | E_0F | 0xE6, X_CVTTPD2DQ = E_66 | E_0F | 0xE6, X_CVTPD2DQ = E_F2 | E_0F | 0xE6,
    X_UNPCKLPS = E_0F | 0x14, X_UNPCKHPS = E_0F | 0x15, X_UNPCKLPD = E_66 | E_0F | 0x14, X_UNPCKHPD = E_66 | E_0F | 0x15,
    X_PUNPCKLBW = E_66 | E_0F | 0x60, X_PUNPCKLWD = E_66 | E_0F | 0x61, X_PUNPCKLDQ = E_66 | E_0F | 0x62, X_PUNPCKLQDQ = E_66 | E_0F | 0x6C,
    X_PUNPCKHBW = E_66 | E_0F | 0x68, X_PUNPCKHWD = E_66 | E_0F | 0x69, X_PUNPCKHDQ = E_66 | E_0F | 0x6A, X_PUNPCKHQDQ = E_66 | E_0F | 0x6D,
    X_PACKSSWB = E_66 | E_0F | 0x63, X_PACKSSDW = E_66 | E_0F | 0x6B, X_PACKUSWB = E_66 | E_0F | 0x67, X_PACKUSDW = E_66 | E_0F38 | 0x2B,
    X_PADDB = E_66 | E_0F | 0xFC, X_PADDW = E_66 | E_0F | 0xFD, X_PADDD = E_66 | E_0F | 0xFE, X_PADDQ = E_66 | E_0F | 0xD4,
    X_PSUBB = E_66 | E_0F | 0xF8, X_PSUBW = E_66 | E_0F | 0xF9, X_PSUBD = E_66 | E_0F | 0xFA, X_PSUBQ = E_66 | E_0F | 0xFB,
    X_PADDSB = E_66 | E_0F | 0xEC, X_PADDSW = E_66 | E_0F | 0xED, X_PADDUSB = E_66 | E_0F | 0xDC, X_PADDUSW = E_66 | E_0F | 0xDD,
    X_PSUBSB = E_66 | E_0F | 0xE8, X_PSUBSW = E_66 | E_0F | 0xE9, X_PSUBUSB = E_66 | E_0F | 0xD8, X_PSUBUSW = E_66 | E_0F | 0xD9,
    X_PMULLW = E_66 | E_0F | 0xD5, X_PMULHW = E_66 | E_0F | 0xE5, X_PMULHUW = E_66 | E_0F | 0xE4, X_PMULUDQ = E_66 | E_0F | 0xF4,
    X_PMADDWD = E_66 | E_0F | 0xF5, X_PMULLD = E_66 | E_0F38 | 0x40,
    X_PSADBW = E_66 | E_0F | 0xF6, X_PAVGB = E_66 | E_0F | 0xE0, X_PAVGW = E_66 | E_0F | 0xE3,
    X_PMINUB = E_66 | E_0F | 0xDA, X_PMAXUB = E_66 | E_0F | 0xDE, X_PMINSW = E_66 | E_0F | 0xEA, X_PMAXSW = E_66 | E_0F | 0xEE,
    X_PAND = E_66 | E_0F | 0xDB, X_PANDN = E_66 | E_0F | 0xDF, X_POR = E_66 | E_0F | 0xEB, X_PXOR = E_66 | E_0F | 0xEF,
    X_PCMPEQB = E_66 | E_0F | 0x74, X_PCMPEQW = E_66 | E_0F | 0x75, X_PCMPEQD = E_66 | E_0F | 0x76,
    X_PCMPGTB = E_66 | E_0F | 0x64, X_PCMPGTW = E_66 | E_0F | 0x65, X_PCMPGTD = E_66 | E_0F | 0x66,
    X_PSLLW = E_66 | E_0F | 0xF1, X_PSLLD = E_66 | E_0F | 0xF2, X_PSLLQ = E_66 | E_0F | 0xF3,  // by the low 64 bits of the second
    X_PSRLW = E_66 | E_0F | 0xD1, X_PSRLD = E_66 | E_0F | 0xD2, X_PSRLQ = E_66 | E_0F | 0xD3,
    X_PSRAW = E_66 | E_0F | 0xE1, X_PSRAD = E_66 | E_0F | 0xE2;
// Those only a function with the feature may use (FA_SSSE3, FA_SSE41, FA_SSE42).
constexpr Enc
    X_MOVDDUP = E_F2 | E_0F | 0x12, X_MOVSLDUP = E_F3 | E_0F | 0x12, X_MOVSHDUP = E_F3 | E_0F | 0x16,  // (SSE3)
    X_PSHUFB = E_66 | E_0F38 | 0x00, X_PABSB = E_66 | E_0F38 | 0x1C, X_PABSW = E_66 | E_0F38 | 0x1D, X_PABSD = E_66 | E_0F38 | 0x1E,
    X_PCMPEQQ = E_66 | E_0F38 | 0x29, X_PCMPGTQ = E_66 | E_0F38 | 0x37,  // (the second: SSE4.2)
    X_PMINSB = E_66 | E_0F38 | 0x38, X_PMINSD = E_66 | E_0F38 | 0x39, X_PMINUW = E_66 | E_0F38 | 0x3A, X_PMINUD = E_66 | E_0F38 | 0x3B,
    X_PMAXSB = E_66 | E_0F38 | 0x3C, X_PMAXSD = E_66 | E_0F38 | 0x3D, X_PMAXUW = E_66 | E_0F38 | 0x3E, X_PMAXUD = E_66 | E_0F38 | 0x3F,
    X_PMOVZXBW = E_66 | E_0F38 | 0x30, X_PMOVZXBD = E_66 | E_0F38 | 0x31, X_PMOVZXBQ = E_66 | E_0F38 | 0x32, X_PMOVZXWD = E_66 | E_0F38 | 0x33,
    X_PMOVZXWQ = E_66 | E_0F38 | 0x34, X_PMOVZXDQ = E_66 | E_0F38 | 0x35,
    X_PMOVSXBW = E_66 | E_0F38 | 0x20, X_PMOVSXBD = E_66 | E_0F38 | 0x21, X_PMOVSXBQ = E_66 | E_0F38 | 0x22, X_PMOVSXWD = E_66 | E_0F38 | 0x23,
    X_PMOVSXWQ = E_66 | E_0F38 | 0x24, X_PMOVSXDQ = E_66 | E_0F38 | 0x25,
    X_PBLENDVB = E_66 | E_0F38 | 0x10,  // (which bytes: by the top bits of those in xmm0)
    X_BLENDVPS = E_66 | E_0F38 | 0x14, X_BLENDVPD = E_66 | E_0F38 | 0x15;  // (which lanes: the same)
// SSE instructions with a byte after them (x_rri, x_rmi).
constexpr Enc
    X_CMPPS = E_0F | 0xC2,  // (CMPSS, CMPSD, CMPPD: with E_F3, E_F2, E_66)
    X_SHUFPS = E_0F | 0xC6, X_SHUFPD = E_66 | E_0F | 0xC6,
    X_PSHUFD = E_66 | E_0F | 0x70, X_PSHUFHW = E_F3 | E_0F | 0x70, X_PSHUFLW = E_F2 | E_0F | 0x70,
    X_PINSRW = E_66 | E_0F | 0xC4, X_PEXTRW = E_66 | E_0F | 0xC5;  // (rm: general for the first; reg: general for the second)
// With a feature: SSSE3 for the first, SSE4.1 for the others.
constexpr Enc
    X_PALIGNR = E_66 | E_0F3A | 0x0F,
    X_ROUNDPS = E_66 | E_0F3A | 0x08, X_ROUNDPD = E_66 | E_0F3A | 0x09, X_ROUNDSS = E_66 | E_0F3A | 0x0A, X_ROUNDSD = E_66 | E_0F3A | 0x0B,
    X_BLENDPS = E_66 | E_0F3A | 0x0C, X_BLENDPD = E_66 | E_0F3A | 0x0D, X_PBLENDW = E_66 | E_0F3A | 0x0E,
    X_INSERTPS = E_66 | E_0F3A | 0x21, X_PINSRB = E_66 | E_0F3A | 0x20, X_PINSRD = E_66 | E_0F3A | 0x22;  // (rm: general for the last two; E_W: pinsrq)
// Shifts of a vector by a constant: x_vshift(which, xmm, by).
enum VShift : u16 {
    VS_PSRLW = 0x7102, VS_PSRAW = 0x7104, VS_PSLLW = 0x7106, VS_PSRLD = 0x7202, VS_PSRAD = 0x7204, VS_PSLLD = 0x7206,
    VS_PSRLQ = 0x7302, VS_PSRLDQ = 0x7303, VS_PSLLQ = 0x7306, VS_PSLLDQ = 0x7307,
};

// ---- the assembler --------------------------------------------------------------------------------

// A jump or an address inside the function whose four bytes are filled in at the end.
struct Fixup {
    u32 offset;  // of the field
    u32 target;  // a block (its index in the function), or LABEL_BIT | a label; with JUMP_BIT in a jump
};
UC_ASSERT_PLAIN_DATA(Fixup);
constexpr u32 LABEL_BIT = 0x80000000;
constexpr u32 JUMP_BIT = 0x40000000;  // written by jmp_to or jcc_to: has a form of two bytes

struct Asm {
    Arena* arena;  // holds the code alone, so it grows in place
    u8* start;
    u8* p;
    u8* limit;
    Array<CodeReloc> relocs;   // offsets from `start`
    Array<Fixup> fixups;
    Array<u32> incoming;       // offsets of the displacements of MEM_INCOMING operands
    Array<u32> labels;         // where each label was bound (~0: not yet)
    u8* copied;                // the end of the last copy of a whole register: one back right after it is not made
    Reg copied_to, copied_from;
};
UC_ASSERT_PLAIN_DATA(Asm);

void asm_begin(Asm* a, Arena* code, Arena* tables);
void asm_grow(Asm* a);
inline u32 asm_at(const Asm* a) { return static_cast<u32>(a->p - a->start); }
// Every instruction starts here: 32 bytes are free after it.
inline void asm_room(Asm* a) {
    if (a->p + 32 > a->limit) [[unlikely]] asm_grow(a);
}
inline void put8(Asm* a, u32 v) { *a->p++ = static_cast<u8>(v); }
inline void put32(Asm* a, u32 v) { memcpy(a->p, &v, 4); a->p += 4; }

inline u32 asm_label(Asm* a) { return a->labels.push(~0u) | LABEL_BIT; }
inline void asm_bind(Asm* a, u32 label) { a->copied = nullptr; a->labels[label & ~LABEL_BIT] = asm_at(a); }

// `op reg, rm`: the operand size is in the Enc (see x_size).
void x_rr(Asm* a, Enc e, Reg reg, Reg rm);
// `tail`: how many immediate bytes the caller writes after it (a rip-relative address counts from their end).
void x_rm(Asm* a, Enc e, Reg reg, const Mem& m, u32 tail = 0);
inline void x_rri(Asm* a, Enc e, Reg reg, Reg rm, u8 imm) { x_rr(a, e, reg, rm); put8(a, imm); }
inline void x_rmi(Asm* a, Enc e, Reg reg, const Mem& m, u8 imm) { x_rm(a, e, reg, m, 1); put8(a, imm); }

// The Enc `e` with 2-, 4- or 8-byte operands. (Not for F2/F3 instructions with 2-byte ones.)
constexpr Enc x_size(Enc e, u32 size) { return size == 8 ? e | E_W : size == 2 ? e | E_66 : e; }
// The Enc of an instruction whose byte form is `opcode` and whose wider form is `opcode + 1`.
constexpr Enc x_wide(u32 opcode, u32 size) { return size == 1 ? (opcode | E_BREG | E_BRM) : x_size(opcode + 1, size); }

// Size 4 or 8.
inline void mov_rr(Asm* a, u32 size, Reg to, Reg from) {
    if (size == 8 && a->copied == a->p && to == a->copied_from && from == a->copied_to) return;
    x_rr(a, size == 8 ? 0x8B | E_W : 0x8B, to, from);
    if (size != 8) return;
    a->copied = a->p;
    a->copied_to = to;
    a->copied_from = from;
}
inline void mov_rm(Asm* a, u32 size, Reg to, const Mem& m) { x_rm(a, x_wide(0x8A, size), to, m); }
inline void mov_mr(Asm* a, u32 size, const Mem& m, Reg from) { x_rm(a, x_wide(0x88, size), from, m); }
void mov_ri(Asm* a, Reg to, u64 value);  // does not touch the flags
void mov_mi(Asm* a, u32 size, const Mem& m, i32 imm);  // (sign-extended to 8 bytes)
inline void lea(Asm* a, Reg to, const Mem& m) { x_rm(a, X_LEA, to, m); }

inline void alu_rr(Asm* a, Alu op, u32 size, Reg to, Reg from) { x_rr(a, x_wide(op * 8 + 2, size), to, from); }
inline void alu_rm(Asm* a, Alu op, u32 size, Reg to, const Mem& m) { x_rm(a, x_wide(op * 8 + 2, size), to, m); }
inline void alu_mr(Asm* a, Alu op, u32 size, const Mem& m, Reg from) { x_rm(a, x_wide(op * 8, size), from, m); }
void alu_ri(Asm* a, Alu op, u32 size, Reg to, i32 imm);
void alu_mi(Asm* a, Alu op, u32 size, const Mem& m, i32 imm);
inline void test_rr(Asm* a, u32 size, Reg x, Reg y) { x_rr(a, x_wide(0x84, size), y, x); }
// The same, in as few bytes as it takes: for where nobody asks for the carry flag.
void alu_short_ri(Asm* a, Alu op, u32 size, Reg to, i32 imm);
void alu_short_mi(Asm* a, Alu op, u32 size, const Mem& m, i32 imm);
void test_ri(Asm* a, u32 size, Reg x, i32 imm);
void test_mi8(Asm* a, const Mem& m, u8 imm);
void imul_rri(Asm* a, u32 size, Reg to, Reg from, i32 imm);  // size 4 or 8
void unary_r(Asm* a, Unary op, u32 size, Reg r);
void unary_m(Asm* a, Unary op, u32 size, const Mem& m);
void shift_ri(Asm* a, Shift op, u32 size, Reg r, u8 by);
void shift_rcl(Asm* a, Shift op, u32 size, Reg r);
// Shifts `to` left (right for shrd) and fills in from `from`, by cl or a constant. size 4 or 8
inline void shld_cl(Asm* a, u32 size, Reg to, Reg from) { x_rr(a, x_size(E_0F | 0xA5, size), from, to); }
inline void shrd_cl(Asm* a, u32 size, Reg to, Reg from) { x_rr(a, x_size(E_0F | 0xAD, size), from, to); }
inline void shld_ri(Asm* a, u32 size, Reg to, Reg from, u8 by) { x_rri(a, x_size(E_0F | 0xA4, size), from, to, by); }
inline void shrd_ri(Asm* a, u32 size, Reg to, Reg from, u8 by) { x_rri(a, x_size(E_0F | 0xAC, size), from, to, by); }
void bswap_r(Asm* a, u32 size, Reg r);  // size 4 or 8
inline void setcc(Asm* a, Cond cc, Reg r) { x_rr(a, E_0F | (0x90u + u32{cc}) | E_BRM, 0, r); }
inline void cmov_rr(Asm* a, Cond cc, u32 size, Reg to, Reg from) { x_rr(a, x_size(X_CMOV + u32{cc}, size), to, from); }  // size 4 or 8
inline void cdq(Asm* a) { asm_room(a); put8(a, 0x99); }
inline void cdqe(Asm* a) { asm_room(a); put8(a, 0x48); put8(a, 0x98); }
inline void cqo(Asm* a) { asm_room(a); put8(a, 0x48); put8(a, 0x99); }

inline void xchg_mr(Asm* a, u32 size, const Mem& m, Reg r) { x_rm(a, x_wide(0x86, size), r, m); }  // (atomic by itself)
void lock_xadd(Asm* a, u32 size, const Mem& m, Reg r);
void lock_cmpxchg(Asm* a, u32 size, const Mem& m, Reg r);  // compares with al/ax/eax/rax
void lock_cmpxchg16b(Asm* a, const Mem& m);
void lock_alu_mr(Asm* a, Alu op, u32 size, const Mem& m, Reg from);
void lock_alu_mi(Asm* a, Alu op, u32 size, const Mem& m, i32 imm);  // (as alu_short_mi)
void rep_movsb(Asm* a);
void rep_stosb(Asm* a);

void x_vshift(Asm* a, VShift op, Reg xmm, u8 by);

void push_r(Asm* a, Reg r);
void pop_r(Asm* a, Reg r);
inline void ret(Asm* a) { asm_room(a); put8(a, 0xC3); }
inline void int3(Asm* a) { asm_room(a); put8(a, 0xCC); }
inline void ud2(Asm* a) { asm_room(a); put8(a, 0x0F); put8(a, 0x0B); }
void jmp_to(Asm* a, u32 target);  // a block, or a label
void jcc_to(Asm* a, Cond cc, u32 target);
void jmp_r(Asm* a, Reg r);
void jmp_m(Asm* a, const Mem& m);
void jmp_ref(Asm* a, u32 ref);
void call_r(Asm* a, Reg r);
void call_m(Asm* a, const Mem& m);
void call_ref(Asm* a, u32 ref);
void nops(Asm* a, u32 count);
void pad_nops(Asm* a, u32 count);  // the same bytes in as few instructions as it takes, for code that runs through them
// Between four halves and four floats, in xmm registers (F16C; only VEX forms exist).
void vcvtph2ps(Asm* a, Reg to, Reg from);
void vcvtps2ph(Asm* a, Reg to, Reg from, u8 rounding);
void x_bytes(Asm* a, const u8* bytes, u32 count);  // an instruction with no operands: cpuid, mfence, pause

// A register and memory that are the same width whatever they hold: spills, copies.
inline void x_load(Asm* a, u32 size, Reg to, const Mem& m) {
    if (!is_xmm(to)) mov_rm(a, size, to, m);
    else x_rm(a, size == 4 ? X_MOVSS : size == 8 ? X_MOVSD : X_MOVUPS, to, m);
}
inline void x_store(Asm* a, u32 size, const Mem& m, Reg from) {
    if (!is_xmm(from)) mov_mr(a, size, m, from);
    else x_rm(a, size == 4 ? X_MOVSS_ST : size == 8 ? X_MOVSD_ST : X_MOVUPS_ST, from, m);
}

}  // namespace uc::be
