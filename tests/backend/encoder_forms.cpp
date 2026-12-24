// Every instruction form the code generator can write, with what it should be. Each line is the
// bytes the encoder (src/backend/x64.h) gives, and the instruction in LLVM's Intel syntax, written
// here from the operands alone. encoder_test.py has LLVM disassemble the bytes and compares.
//
// Every form is written with every register in each place it can have one, and with a set of
// memory operands; the memory operands themselves, every base, index, scale and size of
// displacement, are written with a few instructions of each kind.
#include "backend/asm_text.h"
#include "backend/x64.h"
#include "base/thread_arenas.h"

#include <cstdarg>
#include <cstdio>

using namespace uc;
using namespace uc::be;

namespace {

const char* const NAMES[5][16] = {
    {"al", "cl", "dl", "bl", "spl", "bpl", "sil", "dil", "r8b", "r9b", "r10b", "r11b", "r12b", "r13b", "r14b", "r15b"},
    {"ax", "cx", "dx", "bx", "sp", "bp", "si", "di", "r8w", "r9w", "r10w", "r11w", "r12w", "r13w", "r14w", "r15w"},
    {"eax", "ecx", "edx", "ebx", "esp", "ebp", "esi", "edi", "r8d", "r9d", "r10d", "r11d", "r12d", "r13d", "r14d", "r15d"},
    {"rax", "rcx", "rdx", "rbx", "rsp", "rbp", "rsi", "rdi", "r8", "r9", "r10", "r11", "r12", "r13", "r14", "r15"},
    {"xmm0", "xmm1", "xmm2", "xmm3", "xmm4", "xmm5", "xmm6", "xmm7", "xmm8", "xmm9", "xmm10", "xmm11", "xmm12", "xmm13", "xmm14", "xmm15"},
};

struct Text { char s[96]; };

// `kind`: '1', '2', '4' or '8' bytes of a general register, or 'x'.
const char* reg_name(char kind, u32 n) { return NAMES[kind == '1' ? 0 : kind == '2' ? 1 : kind == '4' ? 2 : kind == '8' ? 3 : 4][n]; }
Reg reg_of(char kind, u32 n) { return static_cast<Reg>(kind == 'x' ? XMM0 + n : n); }
const char* size_name(u32 bytes) {
    switch (bytes) {
        case 1: return "byte ptr ";
        case 2: return "word ptr ";
        case 4: return "dword ptr ";
        case 8: return "qword ptr ";
        case 16: return "xmmword ptr ";
        default: return "";
    }
}

Text mem_text(const Mem& m, u32 bytes) {
    Text t = {};
    int n = snprintf(t.s, sizeof(t.s), "%s%s[", size_name(bytes), m.segment == 0x65 ? "gs:" : m.segment == 0x64 ? "fs:" : "");
    bool first = true;
    auto part = [&](const char* text) {
        n += snprintf(t.s + n, sizeof(t.s) - static_cast<size_t>(n), "%s%s", first ? "" : " + ", text);
        first = false;
    };
    if (m.kind != MEM_BASE && m.kind != MEM_INCOMING) part("rip");
    if (m.base != NO_REG) part(NAMES[3][m.base]);
    if (m.index != NO_REG) {
        char scaled[16] = {};
        if (m.scale) snprintf(scaled, sizeof(scaled), "%u*%s", 1u << m.scale, NAMES[3][m.index]);
        else snprintf(scaled, sizeof(scaled), "%s", NAMES[3][m.index]);
        part(scaled);
    }
    // (What a relocation or a fixup fills in is still zero.)
    i32 disp = m.kind == MEM_BASE || m.kind == MEM_INCOMING ? m.disp : 0;
    if (first) n += snprintf(t.s + n, sizeof(t.s) - static_cast<size_t>(n), "%d", disp);
    else if (disp) n += snprintf(t.s + n, sizeof(t.s) - static_cast<size_t>(n), " %c %lld", disp < 0 ? '-' : '+', disp < 0 ? -static_cast<long long>(disp) : static_cast<long long>(disp));
    snprintf(t.s + n, sizeof(t.s) - static_cast<size_t>(n), "]");
    return t;
}

Asm g_asm;  // (of a program that does one thing)

// Prints what was just written, and starts over.
void line(const char* format, ...) {
    Asm* a = &g_asm;
    for (const u8* p = a->start; p < a->p; p++) printf("%s0x%02x", p == a->start ? "" : " ", *p);
    putchar('\t');
    va_list args;
    va_start(args, format);
    vprintf(format, args);
    va_end(args);
    putchar('\n');
    a->p = a->start;
    a->relocs.clear();
    a->fixups.clear();
    a->incoming.clear();
}

// ---- memory operands ------------------------------------------------------------------------------

Mem g_some[32];
u32 g_some_count;

void make_memory_operands() {
    auto add = [](Mem m) { g_some[g_some_count++] = m; };
    add(mem_base(RAX, 0));
    add(mem_base(RSP, 0));
    add(mem_base(RBP, 0));
    add(mem_base(R12, 0x40));
    add(mem_base(R13, 0));
    add(mem_base(R11, -0x1000));
    add(mem_index(RSP, RAX, 3, 0x20));
    add(mem_index(R13, R12, 2, 0));
    add(mem_index(RBX, R15, 0, -8));
    add(mem_ref(ref_make(REF_POOL, 0), 0));
    Mem segment = mem_base(NO_REG, 0x58);
    segment.segment = 0x65;
    add(segment);
}

// ---- instructions with a register and a register or memory ----------------------------------------

struct Form {
    Enc e;
    const char* name;
    char reg, rm;     // kinds, as reg_name's
    u8 memory;        // bytes; 0: no memory operand; 255: one without a size (lea)
    bool rm_first;    // the register-or-memory operand is written first (a store)
    bool imm;
    bool only_memory;
};

#define SSE(e, name, bytes) {e, name, 'x', 'x', bytes, false, false, false}
#define SSE_IMM(e, name, bytes) {e, name, 'x', 'x', bytes, false, true, false}
#define PACKED(e, base) SSE(e, base "ps", 16), SSE(e | E_66, base "pd", 16), SSE(e | E_F3, base "ss", 4), SSE(e | E_F2, base "sd", 8)

const Form FORMS[] = {
    {X_IMUL, "imul", '4', '4', 4, false, false, false}, {x_size(X_IMUL, 8), "imul", '8', '8', 8, false, false, false},
    {X_BSF, "bsf", '4', '4', 4, false, false, false}, {X_BSF | E_W, "bsf", '8', '8', 8, false, false, false},
    {X_BSR, "bsr", '4', '4', 4, false, false, false}, {X_BSR | E_W, "bsr", '8', '8', 8, false, false, false},
    {X_POPCNT, "popcnt", '4', '4', 4, false, false, false}, {X_POPCNT | E_W, "popcnt", '8', '8', 8, false, false, false},
    {X_LZCNT, "lzcnt", '4', '4', 4, false, false, false}, {X_LZCNT | E_W, "lzcnt", '8', '8', 8, false, false, false},
    {X_TZCNT, "tzcnt", '4', '4', 4, false, false, false}, {X_TZCNT | E_W, "tzcnt", '8', '8', 8, false, false, false},
    {X_MOVZX8, "movzx", '4', '1', 1, false, false, false}, {X_MOVZX8 | E_W, "movzx", '8', '1', 1, false, false, false},
    {X_MOVZX16, "movzx", '4', '2', 2, false, false, false}, {X_MOVZX16 | E_W, "movzx", '8', '2', 2, false, false, false},
    {X_MOVSX8, "movsx", '4', '1', 1, false, false, false}, {X_MOVSX8 | E_W, "movsx", '8', '1', 1, false, false, false},
    {X_MOVSX16, "movsx", '4', '2', 2, false, false, false}, {X_MOVSX16 | E_W, "movsx", '8', '2', 2, false, false, false},
    {X_MOVSXD, "movsxd", '8', '4', 4, false, false, false},
    {X_LEA, "lea", '8', '8', 255, false, false, true}, {0x8D, "lea", '4', '4', 255, false, false, true},
    {X_CRC32_8, "crc32", '4', '1', 1, false, false, false}, {X_CRC32, "crc32", '4', '4', 4, false, false, false},
    {X_CRC32 | E_W, "crc32", '8', '8', 8, false, false, false},
    // Moves of a vector register.
    SSE(X_MOVSS, "movss", 4), SSE(X_MOVSD, "movsd", 8), SSE(X_MOVUPS, "movups", 16), SSE(X_MOVAPS, "movaps", 16), SSE(X_MOVDQA, "movdqa", 16), SSE(X_MOVQ, "movq", 8),
    {X_MOVSS_ST, "movss", 'x', 'x', 4, true, false, true}, {X_MOVSD_ST, "movsd", 'x', 'x', 8, true, false, true},
    {X_MOVUPS_ST, "movups", 'x', 'x', 16, true, false, true}, {X_MOVAPS_ST, "movaps", 'x', 'x', 16, true, false, true},
    {X_MOVQ_ST, "movq", 'x', 'x', 8, true, false, true}, {X_MOVHPS_ST, "movhps", 'x', 'x', 8, true, false, true},
    {X_MOVD_TO_XMM, "movd", 'x', '4', 4, false, false, false}, {X_MOVD_TO_XMM | E_W, "movq", 'x', '8', 8, false, false, false},
    {X_MOVD_FROM_XMM, "movd", 'x', '4', 4, true, false, false}, {X_MOVD_FROM_XMM | E_W, "movq", 'x', '8', 8, true, false, false},
    SSE(X_MOVDDUP, "movddup", 8), SSE(X_MOVSLDUP, "movsldup", 16), SSE(X_MOVSHDUP, "movshdup", 16),
    SSE(X_MOVHLPS, "movhlps", 0), SSE(X_MOVLHPS, "movlhps", 0),
    {X_MOVMSKPS, "movmskps", '4', 'x', 0, false, false, false}, {X_MOVMSKPD, "movmskpd", '4', 'x', 0, false, false, false},
    {X_PMOVMSKB, "pmovmskb", '4', 'x', 0, false, false, false},
    // Floating point.
    PACKED(X_ADDPS, "add"), PACKED(X_MULPS, "mul"), PACKED(X_SUBPS, "sub"), PACKED(X_MINPS, "min"), PACKED(X_DIVPS, "div"), PACKED(X_MAXPS, "max"),
    PACKED(X_SQRTPS, "sqrt"), SSE(X_RSQRTPS, "rsqrtps", 16), SSE(X_RSQRTPS | E_F3, "rsqrtss", 4), SSE(X_RCPPS, "rcpps", 16), SSE(X_RCPPS | E_F3, "rcpss", 4),
    SSE(X_ANDPS, "andps", 16), SSE(X_ANDNPS, "andnps", 16), SSE(X_ORPS, "orps", 16), SSE(X_XORPS, "xorps", 16),
    SSE(X_UCOMISS, "ucomiss", 4), SSE(X_UCOMISD, "ucomisd", 8), SSE(X_CVTSS2SD, "cvtss2sd", 4), SSE(X_CVTSD2SS, "cvtsd2ss", 8),
    SSE(X_CVTPS2PD, "cvtps2pd", 8), SSE(X_CVTPD2PS, "cvtpd2ps", 16), SSE(X_CVTDQ2PS, "cvtdq2ps", 16), SSE(X_CVTPS2DQ, "cvtps2dq", 16),
    SSE(X_CVTTPS2DQ, "cvttps2dq", 16), SSE(X_CVTDQ2PD, "cvtdq2pd", 8), SSE(X_CVTTPD2DQ, "cvttpd2dq", 16), SSE(X_CVTPD2DQ, "cvtpd2dq", 16),
    {X_CVTSI2SS, "cvtsi2ss", 'x', '4', 4, false, false, false}, {X_CVTSI2SS | E_W, "cvtsi2ss", 'x', '8', 8, false, false, false},
    {X_CVTSI2SD, "cvtsi2sd", 'x', '4', 4, false, false, false}, {X_CVTSI2SD | E_W, "cvtsi2sd", 'x', '8', 8, false, false, false},
    {X_CVTTSS2SI, "cvttss2si", '4', 'x', 4, false, false, false}, {X_CVTTSS2SI | E_W, "cvttss2si", '8', 'x', 4, false, false, false},
    {X_CVTTSD2SI, "cvttsd2si", '4', 'x', 8, false, false, false}, {X_CVTTSD2SI | E_W, "cvttsd2si", '8', 'x', 8, false, false, false},
    {X_CVTSS2SI, "cvtss2si", '4', 'x', 4, false, false, false}, {X_CVTSS2SI | E_W, "cvtss2si", '8', 'x', 4, false, false, false},
    {X_CVTSD2SI, "cvtsd2si", '4', 'x', 8, false, false, false}, {X_CVTSD2SI | E_W, "cvtsd2si", '8', 'x', 8, false, false, false},
    // Vectors of integers, and their elements.
    SSE(X_UNPCKLPS, "unpcklps", 16), SSE(X_UNPCKHPS, "unpckhps", 16), SSE(X_UNPCKLPD, "unpcklpd", 16), SSE(X_UNPCKHPD, "unpckhpd", 16),
    SSE(X_PUNPCKLBW, "punpcklbw", 16), SSE(X_PUNPCKLWD, "punpcklwd", 16), SSE(X_PUNPCKLDQ, "punpckldq", 16), SSE(X_PUNPCKLQDQ, "punpcklqdq", 16),
    SSE(X_PUNPCKHBW, "punpckhbw", 16), SSE(X_PUNPCKHWD, "punpckhwd", 16), SSE(X_PUNPCKHDQ, "punpckhdq", 16), SSE(X_PUNPCKHQDQ, "punpckhqdq", 16),
    SSE(X_PACKSSWB, "packsswb", 16), SSE(X_PACKSSDW, "packssdw", 16), SSE(X_PACKUSWB, "packuswb", 16), SSE(X_PACKUSDW, "packusdw", 16),
    SSE(X_PADDB, "paddb", 16), SSE(X_PADDW, "paddw", 16), SSE(X_PADDD, "paddd", 16), SSE(X_PADDQ, "paddq", 16),
    SSE(X_PSUBB, "psubb", 16), SSE(X_PSUBW, "psubw", 16), SSE(X_PSUBD, "psubd", 16), SSE(X_PSUBQ, "psubq", 16),
    SSE(X_PADDSB, "paddsb", 16), SSE(X_PADDSW, "paddsw", 16), SSE(X_PADDUSB, "paddusb", 16), SSE(X_PADDUSW, "paddusw", 16),
    SSE(X_PSUBSB, "psubsb", 16), SSE(X_PSUBSW, "psubsw", 16), SSE(X_PSUBUSB, "psubusb", 16), SSE(X_PSUBUSW, "psubusw", 16),
    SSE(X_PMULLW, "pmullw", 16), SSE(X_PMULHW, "pmulhw", 16), SSE(X_PMULHUW, "pmulhuw", 16), SSE(X_PMULUDQ, "pmuludq", 16),
    SSE(X_PMADDWD, "pmaddwd", 16), SSE(X_PMULLD, "pmulld", 16), SSE(X_PSADBW, "psadbw", 16), SSE(X_PAVGB, "pavgb", 16), SSE(X_PAVGW, "pavgw", 16),
    SSE(X_PMINUB, "pminub", 16), SSE(X_PMAXUB, "pmaxub", 16), SSE(X_PMINSW, "pminsw", 16), SSE(X_PMAXSW, "pmaxsw", 16),
    SSE(X_PAND, "pand", 16), SSE(X_PANDN, "pandn", 16), SSE(X_POR, "por", 16), SSE(X_PXOR, "pxor", 16),
    SSE(X_PCMPEQB, "pcmpeqb", 16), SSE(X_PCMPEQW, "pcmpeqw", 16), SSE(X_PCMPEQD, "pcmpeqd", 16),
    SSE(X_PCMPGTB, "pcmpgtb", 16), SSE(X_PCMPGTW, "pcmpgtw", 16), SSE(X_PCMPGTD, "pcmpgtd", 16),
    SSE(X_PSLLW, "psllw", 16), SSE(X_PSLLD, "pslld", 16), SSE(X_PSLLQ, "psllq", 16), SSE(X_PSRLW, "psrlw", 16), SSE(X_PSRLD, "psrld", 16),
    SSE(X_PSRLQ, "psrlq", 16), SSE(X_PSRAW, "psraw", 16), SSE(X_PSRAD, "psrad", 16),
    SSE(X_PABSB, "pabsb", 16), SSE(X_PABSW, "pabsw", 16), SSE(X_PABSD, "pabsd", 16), SSE(X_PCMPEQQ, "pcmpeqq", 16), SSE(X_PCMPGTQ, "pcmpgtq", 16),
    SSE(X_PMINSB, "pminsb", 16), SSE(X_PMINSD, "pminsd", 16), SSE(X_PMINUW, "pminuw", 16), SSE(X_PMINUD, "pminud", 16),
    SSE(X_PMAXSB, "pmaxsb", 16), SSE(X_PMAXSD, "pmaxsd", 16), SSE(X_PMAXUW, "pmaxuw", 16), SSE(X_PMAXUD, "pmaxud", 16),
    SSE(X_PMOVZXBW, "pmovzxbw", 8), SSE(X_PMOVSXBW, "pmovsxbw", 8), SSE(X_PMOVZXBD, "pmovzxbd", 4), SSE(X_PMOVSXBD, "pmovsxbd", 4),
    SSE(X_PMOVZXBQ, "pmovzxbq", 2), SSE(X_PMOVSXBQ, "pmovsxbq", 2), SSE(X_PMOVZXWD, "pmovzxwd", 8), SSE(X_PMOVSXWD, "pmovsxwd", 8),
    SSE(X_PMOVZXWQ, "pmovzxwq", 4), SSE(X_PMOVSXWQ, "pmovsxwq", 4), SSE(X_PMOVZXDQ, "pmovzxdq", 8), SSE(X_PMOVSXDQ, "pmovsxdq", 8),
    {X_MOVHPS, "movhps", 'x', 'x', 8, false, false, true}, SSE_IMM(X_BLENDPS, "blendps", 16), SSE_IMM(X_BLENDPD, "blendpd", 16), SSE_IMM(X_PBLENDW, "pblendw", 16),
    SSE_IMM(X_SHUFPS, "shufps", 16), SSE_IMM(X_SHUFPD, "shufpd", 16), SSE_IMM(X_PSHUFD, "pshufd", 16), SSE_IMM(X_PSHUFHW, "pshufhw", 16), SSE_IMM(X_PSHUFLW, "pshuflw", 16),
    {X_PINSRW, "pinsrw", 'x', '4', 2, false, true, false}, {X_PEXTRW, "pextrw", '4', 'x', 0, false, true, false},
    SSE_IMM(X_PALIGNR, "palignr", 16), SSE_IMM(X_INSERTPS, "insertps", 4), {X_PINSRB, "pinsrb", 'x', '4', 1, false, true, false},
    {X_PINSRD, "pinsrd", 'x', '4', 4, false, true, false}, {X_PINSRD | E_W, "pinsrq", 'x', '8', 8, false, true, false},
    // The llvm.x86.* instructions that have no name in x64.h: cg_x86.cpp writes these from its table.
    SSE(E_66 | E_0F38 | 0xDC, "aesenc", 16), SSE(E_66 | E_0F38 | 0xDD, "aesenclast", 16), SSE(E_66 | E_0F38 | 0xDE, "aesdec", 16),
    SSE(E_66 | E_0F38 | 0xDF, "aesdeclast", 16), SSE(E_66 | E_0F38 | 0xDB, "aesimc", 16), SSE_IMM(E_66 | E_0F3A | 0xDF, "aeskeygenassist", 16),
    SSE_IMM(E_0F3A | 0xCC, "sha1rnds4", 16), SSE_IMM(E_66 | E_0F3A | 0x44, "pclmulqdq", 16), SSE(E_66 | E_0F38 | 0x00, "pshufb", 16),
    SSE(E_66 | E_0F38 | 0x01, "phaddw", 16), SSE(E_66 | E_0F38 | 0x02, "phaddd", 16), SSE(E_66 | E_0F38 | 0x03, "phaddsw", 16),
    SSE(E_66 | E_0F38 | 0x04, "pmaddubsw", 16), SSE(E_66 | E_0F38 | 0x05, "phsubw", 16), SSE(E_66 | E_0F38 | 0x06, "phsubd", 16),
    SSE(E_66 | E_0F38 | 0x07, "phsubsw", 16), SSE(E_66 | E_0F38 | 0x08, "psignb", 16), SSE(E_66 | E_0F38 | 0x09, "psignw", 16),
    SSE(E_66 | E_0F38 | 0x0A, "psignd", 16), SSE(E_66 | E_0F38 | 0x0B, "pmulhrsw", 16), SSE(E_66 | E_0F38 | 0x17, "ptest", 16),
    SSE_IMM(E_66 | E_0F3A | 0x08, "roundps", 16), SSE_IMM(E_66 | E_0F3A | 0x09, "roundpd", 16), SSE_IMM(E_66 | E_0F3A | 0x0A, "roundss", 4),
    SSE_IMM(E_66 | E_0F3A | 0x0B, "roundsd", 8), SSE_IMM(E_66 | E_0F3A | 0x40, "dpps", 16), SSE_IMM(E_66 | E_0F3A | 0x41, "dppd", 16),
    SSE_IMM(E_66 | E_0F3A | 0x42, "mpsadbw", 16), SSE_IMM(E_66 | E_0F3A | 0x63, "pcmpistri", 16),
};

void write_form(const Form& f) {
    Asm* a = &g_asm;
    constexpr u8 IMM = 0x1B;
    char tail[8] = {};
    if (f.imm) snprintf(tail, sizeof(tail), ", %d", IMM);
    auto emit = [&](u32 reg, u32 rm, const Mem* m) {
        Text at = {};
        if (m) at = mem_text(*m, f.memory == 255 ? 0 : f.memory);
        else snprintf(at.s, sizeof(at.s), "%s", reg_name(f.rm, rm));
        if (m && f.imm) x_rmi(a, f.e, reg_of(f.reg, reg), *m, IMM);
        else if (m) x_rm(a, f.e, reg_of(f.reg, reg), *m);
        else if (f.imm) x_rri(a, f.e, reg_of(f.reg, reg), reg_of(f.rm, rm), IMM);
        else x_rr(a, f.e, reg_of(f.reg, reg), reg_of(f.rm, rm));
        if (f.rm_first) line("%s %s, %s%s", f.name, at.s, reg_name(f.reg, reg), tail);
        else line("%s %s, %s%s", f.name, reg_name(f.reg, reg), at.s, tail);
    };
    if (!f.only_memory) {
        for (u32 reg = 0; reg < 16; reg++) {
            for (u32 rm = 0; rm < 16; rm++) emit(reg, rm, nullptr);
        }
    }
    if (!f.memory) return;
    for (u32 k = 0; k < g_some_count; k++) {
        for (u32 reg = 1; reg < 16; reg += 7) emit(reg, 0, &g_some[k]);
    }
}

// Every way to name memory, with an instruction of each kind.
void write_memory() {
    static constexpr i32 displacements[] = {0, 1, 127, -128, 128, -129, 0x12345678, INT32_MIN + 1};
    Asm* a = &g_asm;
    for (u32 base = 0; base <= 16; base++) {
        for (u32 index = 0; index <= 16; index++) {
            if (index == RSP || (base == 16 && index != 16)) continue;
            for (u8 scale = 0; scale < (index == 16 ? 1 : 4); scale++) {
                for (i32 disp : displacements) {
                    Mem m = mem_index(base == 16 ? NO_REG : static_cast<Reg>(base), index == 16 ? NO_REG : static_cast<Reg>(index), scale, disp);
                    Text t = mem_text(m, 8);
                    mov_rm(a, 8, R9, m);
                    line("mov r9, %s", t.s);
                    x_store(a, 8, m, XMM3);
                    line("movsd %s, xmm3", t.s);
                    alu_mi(a, ALU_ADD, 8, m, 0x1234);
                    line("add %s, 4660", t.s);
                }
            }
        }
    }
    for (u32 base = 0; base < 16; base++) {
        Mem m = mem_base(static_cast<Reg>(base), 0x18);
        m.segment = 0x64;
        mov_rm(a, 4, RCX, m);
        line("mov ecx, %s", mem_text(m, 4).s);
        // (The caller's stack arguments: always four bytes of displacement, to be added to.)
        m = mem_base(static_cast<Reg>(base), 0x7F000000);
        m.kind = MEM_INCOMING;
        mov_rm(a, 8, R15, m);
        line("mov r15, %s", mem_text(m, 8).s);
    }
    Mem block = {MEM_BLOCK, NO_REG, NO_REG, 0, 0, {}, 0, 3};
    lea(a, R11, block);
    line("lea r11, [rip]");
}

constexpr char kind_of_size(u32 size) { return static_cast<char>('0' + size); }
constexpr u32 SIZES[] = {1, 2, 4, 8};
constexpr i32 IMMEDIATES[] = {1, 127, -128, 128, -129, 0x7FFF, 0x12345678, INT32_MIN};

// As the instruction of `size` bytes holds it and LLVM prints it.
bool imm_fits(u32 size, i32 imm) { return size >= 4 || (size == 2 ? imm == static_cast<i16>(imm) : imm == static_cast<i8>(imm)); }

void write_integer() {
    Asm* a = &g_asm;
    static constexpr const char* alu[] = {"add", "or", "adc", "sbb", "and", "sub", "xor", "cmp"};
    static constexpr const char* conditions[] = {"o", "no", "b", "ae", "e", "ne", "be", "a", "s", "ns", "p", "np", "l", "ge", "le", "g"};
    for (u32 size : SIZES) {
        char k = kind_of_size(size);
        for (u32 x = 0; x < 16; x++) {
            Reg r = static_cast<Reg>(x);
            const char* rn = reg_name(k, x);
            for (u32 y = 0; y < 16; y++) {
                Reg s = static_cast<Reg>(y);
                const char* sn = reg_name(k, y);
                for (u8 op = 0; op < 8; op++) {
                    alu_rr(a, static_cast<Alu>(op), size, r, s);
                    line("%s %s, %s", alu[op], rn, sn);
                }
                test_rr(a, size, r, s);
                line("test %s, %s", rn, sn);
                if (size < 4) continue;
                mov_rr(a, size, r, s);
                line("mov %s, %s", rn, sn);
                for (u8 cc = 0; cc < 16; cc++) {
                    cmov_rr(a, static_cast<Cond>(cc), size, r, s);
                    line("cmov%s %s, %s", conditions[cc], rn, sn);
                }
                shld_cl(a, size, r, s);
                line("shld %s, %s, cl", rn, sn);
                shrd_cl(a, size, r, s);
                line("shrd %s, %s, cl", rn, sn);
                shld_ri(a, size, r, s, 13);
                line("shld %s, %s, 13", rn, sn);
                shrd_ri(a, size, r, s, 13);
                line("shrd %s, %s, 13", rn, sn);
                for (i32 imm : IMMEDIATES) {
                    imul_rri(a, size, r, s, imm);
                    line("imul %s, %s, %d", rn, sn, imm);
                }
            }
            for (i32 imm : IMMEDIATES) {
                if (!imm_fits(size, imm)) continue;
                for (u8 op = 0; op < 8; op++) {
                    alu_ri(a, static_cast<Alu>(op), size, r, imm);
                    line("%s %s, %d", alu[op], rn, imm);
                }
                test_ri(a, size, r, imm);
                line("test %s, %d", rn, imm);
            }
            static constexpr struct { Unary op; const char* name; } unary[] = {{UN_NOT, "not"}, {UN_NEG, "neg"}, {UN_MUL, "mul"}, {UN_IMUL, "imul"}, {UN_DIV, "div"}, {UN_IDIV, "idiv"}};
            for (const auto& u : unary) {
                unary_r(a, u.op, size, r);
                line("%s %s", u.name, rn);
            }
            static constexpr struct { Shift op; const char* name; } shifts[] = {{SH_ROL, "rol"}, {SH_ROR, "ror"}, {SH_SHL, "shl"}, {SH_SHR, "shr"}, {SH_SAR, "sar"}};
            for (const auto& s : shifts) {
                shift_ri(a, s.op, size, r, 1);
                line("%s %s", s.name, rn);
                shift_ri(a, s.op, size, r, 5);
                line("%s %s, 5", s.name, rn);
                shift_rcl(a, s.op, size, r);
                line("%s %s, cl", s.name, rn);
            }
            if (size >= 4) {
                bswap_r(a, size, r);
                line("bswap %s", rn);
            }
        }
        for (u32 n = 0; n < g_some_count; n++) {
            const Mem& m = g_some[n];
            Text t = mem_text(m, size);
            for (u32 x = 0; x < 16; x++) {
                Reg r = static_cast<Reg>(x);
                const char* rn = reg_name(k, x);
                mov_rm(a, size, r, m);
                line("mov %s, %s", rn, t.s);
                mov_mr(a, size, m, r);
                line("mov %s, %s", t.s, rn);
                for (u8 op = 0; op < 8; op++) {
                    alu_rm(a, static_cast<Alu>(op), size, r, m);
                    line("%s %s, %s", alu[op], rn, t.s);
                    alu_mr(a, static_cast<Alu>(op), size, m, r);
                    line("%s %s, %s", alu[op], t.s, rn);
                }
                xchg_mr(a, size, m, r);
                line("xchg %s, %s", t.s, rn);
                lock_xadd(a, size, m, r);
                line("lock xadd %s, %s", t.s, rn);
                lock_cmpxchg(a, size, m, r);
                line("lock cmpxchg %s, %s", t.s, rn);
                lock_alu_mr(a, ALU_OR, size, m, r);
                line("lock or %s, %s", t.s, rn);
            }
            for (i32 imm : IMMEDIATES) {
                if (!imm_fits(size, imm)) continue;
                mov_mi(a, size, m, imm);
                line("mov %s, %d", t.s, imm);
                for (u8 op = 0; op < 8; op++) {
                    alu_mi(a, static_cast<Alu>(op), size, m, imm);
                    line("%s %s, %d", alu[op], t.s, imm);
                }
            }
            unary_m(a, UN_MUL, size, m);
            line("mul %s", t.s);
            unary_m(a, UN_NEG, size, m);
            line("neg %s", t.s);
        }
    }
    static constexpr u64 values[] = {0, 1, 0x7FFFFFFF, 0x80000000, 0xFFFFFFFF, 0x100000000, 0xFFFFFFFF80000000, 0xFFFFFFFFFFFFFFFF, 0x123456789ABCDEF0};
    for (u32 x = 0; x < 16; x++) {
        Reg r = static_cast<Reg>(x);
        for (u64 value : values) {
            mov_ri(a, r, value);
            if (value <= 0xFFFFFFFF) line("mov %s, %llu", NAMES[2][x], static_cast<unsigned long long>(value));
            else if (static_cast<i64>(value) == static_cast<i32>(value)) line("mov %s, %lld", NAMES[3][x], static_cast<long long>(value));
            else line("movabs %s, %lld", NAMES[3][x], static_cast<long long>(value));
        }
        for (u8 cc = 0; cc < 16; cc++) {
            setcc(a, static_cast<Cond>(cc), r);
            line("set%s %s", conditions[cc], NAMES[0][x]);
        }
        push_r(a, r);
        line("push %s", NAMES[3][x]);
        pop_r(a, r);
        line("pop %s", NAMES[3][x]);
        jmp_r(a, r);
        line("jmp %s", NAMES[3][x]);
        call_r(a, r);
        line("call %s", NAMES[3][x]);
        // umonitor, umwait, tpause: cg_x86.cpp writes them with these.
        x_rr(a, E_F3 | E_0F | 0xAE, 6, r);
        line("umonitor %s", NAMES[3][x]);
        x_rr(a, E_F2 | E_0F | 0xAE, 6, r);
        line("umwait %s", NAMES[2][x]);
        x_rr(a, E_66 | E_0F | 0xAE, 6, r);
        line("tpause %s", NAMES[2][x]);
    }
    for (u32 x = 0; x < 16; x++) {
        for (u32 y = 0; y < 16; y++) {
            vcvtph2ps(a, reg_of('x', x), reg_of('x', y));
            line("vcvtph2ps %s, %s", NAMES[4][x], NAMES[4][y]);
            vcvtps2ph(a, reg_of('x', x), reg_of('x', y), 4);
            line("vcvtps2ph %s, %s, 4", NAMES[4][x], NAMES[4][y]);
        }
    }
    for (u32 n = 0; n < g_some_count; n++) {
        const Mem& m = g_some[n];
        x_rm(a, 0xD9, 7, m);
        line("fnstcw %s", mem_text(m, 2).s);
        x_rm(a, 0xD9, 5, m);
        line("fldcw %s", mem_text(m, 2).s);
        for (u32 cc = 0; cc < 16; cc++) {
            x_rm(a, X_CMOV + cc, R9, m);
            line("cmov%s r9d, %s", conditions[cc], mem_text(m, 4).s);
            x_rm(a, (X_CMOV + cc) | E_W, RBX, m);
            line("cmov%s rbx, %s", conditions[cc], mem_text(m, 8).s);
        }
        test_mi8(a, m, 1);
        line("test %s, 1", mem_text(m, 1).s);
        jmp_m(a, m);
        line("jmp %s", mem_text(m, 8).s);
        call_m(a, m);
        line("call %s", mem_text(m, 8).s);
        lock_cmpxchg16b(a, m);
        line("lock cmpxchg16b %s", mem_text(m, 16).s);
        x_rm(a, E_0F | 0x94, 0, m);
        line("sete %s", mem_text(m, 1).s);
        x_rm(a, E_0F | 0xAE, 3, m);
        line("stmxcsr %s", mem_text(m, 4).s);
        x_rm(a, E_0F | 0xAE, 2, m);
        line("ldmxcsr %s", mem_text(m, 4).s);
        x_rm(a, E_0F | 0xAE, 7, m);
        line("clflush %s", mem_text(m, 1).s);
    }
    for (u8 cc = 0; cc < 16; cc++) {
        jcc_to(a, static_cast<Cond>(cc), 0);
        line("j%s 0", conditions[cc]);
    }
    jmp_to(a, 0);
    line("jmp 0");
    jmp_ref(a, 0);
    line("jmp 0");
    call_ref(a, 0);
    line("call 0");
    cdq(a);
    line("cdq");
    cqo(a);
    line("cqo");
    ret(a);
    line("ret");
    int3(a);
    line("int3");
    ud2(a);
    line("ud2");
    nops(a, 1);
    line("nop");
    static constexpr const char* padding[] = {"nop", "nop", "nop dword ptr [rax]", "nop dword ptr [rax]", "nop dword ptr [rax + rax]", "nop word ptr [rax + rax]",
                                              "nop dword ptr [rax]", "nop dword ptr [rax + rax]", "nop word ptr [rax + rax]"};
    for (u32 n = 1; n <= 9; n++) {
        pad_nops(a, n);
        line("%s", padding[n - 1]);
    }
    rep_movsb(a);
    line("rep movsb byte ptr es:[rdi], byte ptr [rsi]");
    rep_stosb(a);
    line("rep stosb byte ptr es:[rdi], al");
    // What cg_x86.cpp and cg_memory.cpp write as bytes.
    static constexpr struct { u8 bytes[6]; u8 n; const char* text; } whole[] = {
        {{0x0F, 0x31}, 2, "rdtsc"}, {{0x0F, 0xAE, 0xF8}, 3, "sfence"}, {{0x0F, 0xAE, 0xE8}, 3, "lfence"}, {{0x0F, 0xAE, 0xF0}, 3, "mfence"},
        {{0xF3, 0x90}, 2, "pause"}};
    for (const auto& w : whole) {
        x_bytes(a, w.bytes, w.n);
        line("%s", w.text);
    }
}

void write_vector() {
    Asm* a = &g_asm;
    static constexpr const char* predicates[] = {"eq", "lt", "le", "unord", "neq", "nlt", "nle", "ord"};
    static constexpr struct { Enc prefix; const char* name; } widths[] = {{0, "ps"}, {E_66, "pd"}, {E_F3, "ss"}, {E_F2, "sd"}};
    static constexpr struct { VShift op; const char* name; } shifts[] = {
        {VS_PSRLW, "psrlw"}, {VS_PSRAW, "psraw"}, {VS_PSLLW, "psllw"}, {VS_PSRLD, "psrld"}, {VS_PSRAD, "psrad"}, {VS_PSLLD, "pslld"},
        {VS_PSRLQ, "psrlq"}, {VS_PSRLDQ, "psrldq"}, {VS_PSLLQ, "psllq"}, {VS_PSLLDQ, "pslldq"}};
    for (u32 x = 0; x < 16; x++) {
        Reg r = static_cast<Reg>(XMM0 + x);
        for (u32 y = 0; y < 16; y++) {
            Reg s = static_cast<Reg>(XMM0 + y);
            for (const auto& w : widths) {
                for (u8 p = 0; p < 8; p++) {
                    x_rri(a, X_CMPPS | w.prefix, r, s, p);
                    line("cmp%s%s %s, %s", predicates[p], w.name, NAMES[4][x], NAMES[4][y]);
                }
            }
            static constexpr struct { u8 op; const char* name; } blends[] = {{0x15, "blendvpd"}, {0x14, "blendvps"}, {0x10, "pblendvb"}};
            for (const auto& b : blends) {
                x_rr(a, E_66 | E_0F38 | b.op, r, s);
                line("%s %s, %s, xmm0", b.name, NAMES[4][x], NAMES[4][y]);
            }
        }
        for (const auto& s : shifts) {
            x_vshift(a, s.op, r, 9);
            line("%s %s, 9", s.name, NAMES[4][x]);
        }
    }
}

// The assembler of inline assembly: each line of asm_forms.txt is an instruction in Intel's syntax,
// or in AT&T's after "att ", then " => " and LLVM's text for it when that is another. `$0` to `$3` are
// ecx, a constant 7, [rsi + 16] and an address relative to the instruction.
int write_assembled(const char* path) {
    Asm* a = &g_asm;
    FILE* f = fopen(path, "rb");
    if (!f) {
        fprintf(stderr, "cannot read %s\n", path);
        return 1;
    }
    Arena scratch = {};
    if (!arena_init(&scratch, {.reserve_size = megabytes(16), .name = "assembler"})) return 1;
    AsmOperand operands[4] = {};
    operands[0].kind = ASM_REG;
    operands[0].size = 4;
    operands[0].reg = RCX;
    operands[1].kind = ASM_IMM;
    operands[1].imm = 7;
    operands[2].kind = ASM_MEM;
    operands[2].size = 4;
    operands[2].mem = mem_base(RSI, 16);
    operands[3].kind = ASM_MEM;
    operands[3].size = 4;
    operands[3].mem = mem_ref(ref_make(REF_SYMBOL, 1), 0);
    int wrong = 0;
    char text[400] = {};
    while (fgets(text, sizeof(text), f)) {
        u64 len = strlen(text);
        while (len && (text[len - 1] == '\n' || text[len - 1] == '\r')) text[--len] = 0;
        if (!len || text[0] == '#') continue;
        bool att = strncmp(text, "att ", 4) == 0;
        char* input = text + (att ? 4 : 0);
        char* arrow = strstr(input, " => ");
        const char* meant = arrow ? arrow + 4 : input;
        if (arrow) *arrow = 0;
        AsmText in = {};
        in.text = Str{input, strlen(input)};
        in.intel = !att;
        in.operands = Slice<const AsmOperand>{operands, 4};
        in.scratch = &scratch;
        char error[200] = {};
        if (assemble(a, in, error, sizeof(error))) {
            line("%s", meant);
        } else {
            a->p = a->start;
            fprintf(stderr, "%s: %s\n", input, error);
            wrong++;
        }
        arena_reset(&scratch);
    }
    fclose(f);
    return wrong ? 1 : 0;
}

}  // namespace

int main(int argc, char** argv) {
    thread_arenas_init();
    Arena code = {}, tables = {};
    if (!arena_init(&code, {.reserve_size = megabytes(16), .name = "code"}) || !arena_init(&tables, {.reserve_size = megabytes(64), .name = "tables"})) return 1;
    asm_begin(&g_asm, &code, &tables);
    if (argc > 1) return write_assembled(argv[1]);
    make_memory_operands();
    for (const Form& f : FORMS) write_form(f);
    write_memory();
    write_integer();
    write_vector();
    return 0;
}
