// The assembler for inline assembly (asm_text.h).
//
// The text is expanded first: "$$", the alternatives of the two dialects "$(a$|b$)" and "${:uid}"
// become plain text, and each operand a mark of three bytes, which the parser reads as the
// operand itself. Then one statement after another is read and written at once: labels,
// directives of data, and instructions. An instruction's operands are brought into Intel's order,
// destination first, whatever the dialect; its name is looked up in TABLE, whose entries say which
// operands it takes (a Shape) and its opcode.
#include "backend/asm_text.h"

#include <cstdarg>
#include <cstdio>

namespace uc::be {

namespace {

// ---- names ----------------------------------------------------------------------------------------

inline char lower(char c) { return c >= 'A' && c <= 'Z' ? static_cast<char>(c + 32) : c; }
inline bool is_digit(char c) { return c >= '0' && c <= '9'; }
inline bool is_name(char c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || is_digit(c) || c == '_' || c == '.' || c == '$' || c == '@' || c == '?'; }
inline bool is_space(char c) { return c == ' ' || c == '\t' || c == '\r'; }

bool same_name(Str s, const char* text) {
    u64 k = 0;
    for (; k < s.len && text[k]; k++) {
        if (lower(s.data[k]) != text[k]) return false;
    }
    return k == s.len && !text[k];
}

struct Condition {
    const char* name;
    Cond cc;
};
constexpr Condition CONDITIONS[] = {
    {"o", CC_O}, {"no", CC_NO}, {"b", CC_B}, {"c", CC_B}, {"nae", CC_B}, {"ae", CC_AE}, {"nb", CC_AE}, {"nc", CC_AE}, {"e", CC_E}, {"z", CC_E},
    {"ne", CC_NE}, {"nz", CC_NE}, {"be", CC_BE}, {"na", CC_BE}, {"a", CC_A}, {"nbe", CC_A}, {"s", CC_S}, {"ns", CC_NS}, {"p", CC_P}, {"pe", CC_P},
    {"np", CC_NP}, {"po", CC_NP}, {"l", CC_L}, {"nge", CC_L}, {"ge", CC_GE}, {"nl", CC_GE}, {"le", CC_LE}, {"ng", CC_LE}, {"g", CC_G}, {"nle", CC_G},
};

// ---- instructions ---------------------------------------------------------------------------------

// Which operands an instruction takes, destination first. "r" is a general register, "rm" that or
// memory, "x" an xmm register, "xm" that or memory, "i" a constant.
enum Shape : u8 {
    S_NONE = 0,
    S_BYTES,    // none; code: the bytes, the first one highest
    S_ALU,      // rm, r | r, rm | rm, i; digit: which of the eight
    S_TEST,
    S_MOV,
    S_MOVQ,     // movq: a general move, or one of a vector register
    S_MOVABS,
    S_RM_R,     // rm, r; code: the byte form, the others one above it
    S_XCHG,
    S_M,        // m; digit
    S_ONE,      // rm; code: the byte form; digit
    S_IMUL,
    S_SHIFT,    // rm [, i | cl]; digit
    S_DOUBLE,   // rm, r, i | cl; code: the form with a constant, the other one above it
    S_BIT,      // rm, r | rm, i; digit
    S_R_RM,     // r, rm of its size; code
    S_CRC,
    S_EXTEND,   // r, rm of one or two bytes; code: the byte form
    S_MOVSXD,
    S_LEA,
    S_BSWAP,
    S_PUSH,
    S_POP,
    S_JUMP,     // a label, a symbol, rm; digit: 4 jmp, 2 call
    S_LOOP,     // a label; code: the opcode, which has only one byte for the distance
    S_INT,
    S_RET,
    S_IN,
    S_OUT,
    S_R64,      // a register; code, digit
    S_R32,
    S_X_XM,     // x, xm
    S_X_XM_I,
    S_X_X,      // x, x
    S_X_MOVE,   // x, xm | xm, x; code: the load; digit: the store's opcode
    S_X_HALF,   // x, m | m, x; the same
    S_X_LOAD,   // x, m
    S_X_STORE,  // m, x
    S_X_RM,     // x, rm of 4 or 8 bytes
    S_R_XM,     // r of 4 or 8 bytes, xm
    S_R_X,      // r, x
    S_MOVD,
    S_X_RM_I,   // x, rm, i: pinsr; digit: the size of the register (0: as it is)
    S_RM_X_I,   // rm, x, i: pextr
    S_X_SHIFT,  // x, xm | x, i; code: the first; digit: VShift - 0x7100 of the second
    S_X_SHIFT_I,
    S_X_BLEND,  // x, xm [, xmm0]
    S_FLOAD,    // fld and the like: m of 4, 8 or 10 bytes, or st(i); digit: an entry of FLOADS
    S_FINT,     // fild and the like: m of 2, 4 or 8 bytes; digit: an entry of FINTS
    S_FARITH,   // m, or st with st(i); digit
    S_FPOP,     // st(i) [, st]; digit
    S_FREG,     // [st,] st(i), or nothing for st(1); code: two bytes, with i added to the last
    S_FNSTSW,
};

enum : u8 {
    F_SUFFIX = 1,  // AT&T may say its size with a letter: b, w, l or q
    F_WAIT = 2,    // fwait comes before it
    F_ATT = 4,     // only in AT&T's dialect
    F_SIZED = 8,   // S_M: 8 bytes, with REX.W
};

struct Instruction {
    const char* name;
    u8 shape;
    u8 digit;
    u8 flags;
    u32 code;
};

constexpr Enc P66 = E_66 | E_0F, PF3 = E_F3 | E_0F, PF2 = E_F2 | E_0F, P38 = E_66 | E_0F38, P3A = E_66 | E_0F3A;

#define ALL_FOUR(base, opcode) \
    {base "ps", S_X_XM, 0, 0, E_0F | (opcode)}, {base "pd", S_X_XM, 0, 0, P66 | (opcode)}, {base "ss", S_X_XM, 0, 0, PF3 | (opcode)}, {base "sd", S_X_XM, 0, 0, PF2 | (opcode)}

constexpr Instruction TABLE[] = {
    // No operands.
    {"nop", S_BYTES, 0, 0, 0x90}, {"pause", S_BYTES, 0, 0, 0xF390}, {"cpuid", S_BYTES, 0, 0, 0x0FA2}, {"xgetbv", S_BYTES, 0, 0, 0x0F01D0},
    {"xsetbv", S_BYTES, 0, 0, 0x0F01D1}, {"rdtsc", S_BYTES, 0, 0, 0x0F31}, {"rdtscp", S_BYTES, 0, 0, 0x0F01F9}, {"rdpmc", S_BYTES, 0, 0, 0x0F33},
    {"rdmsr", S_BYTES, 0, 0, 0x0F32}, {"wrmsr", S_BYTES, 0, 0, 0x0F30}, {"mfence", S_BYTES, 0, 0, 0x0FAEF0}, {"lfence", S_BYTES, 0, 0, 0x0FAEE8},
    {"sfence", S_BYTES, 0, 0, 0x0FAEF8}, {"int3", S_BYTES, 0, 0, 0xCC}, {"ud2", S_BYTES, 0, 0, 0x0F0B}, {"hlt", S_BYTES, 0, 0, 0xF4},
    {"cli", S_BYTES, 0, 0, 0xFA}, {"sti", S_BYTES, 0, 0, 0xFB}, {"cld", S_BYTES, 0, 0, 0xFC}, {"std", S_BYTES, 0, 0, 0xFD}, {"clc", S_BYTES, 0, 0, 0xF8},
    {"stc", S_BYTES, 0, 0, 0xF9}, {"cmc", S_BYTES, 0, 0, 0xF5}, {"lahf", S_BYTES, 0, 0, 0x9F}, {"sahf", S_BYTES, 0, 0, 0x9E}, {"leave", S_BYTES, 0, 0, 0xC9},
    {"leaveq", S_BYTES, 0, F_ATT, 0xC9}, {"pushf", S_BYTES, 0, 0, 0x9C}, {"pushfq", S_BYTES, 0, 0, 0x9C}, {"popf", S_BYTES, 0, 0, 0x9D}, {"popfq", S_BYTES, 0, 0, 0x9D},
    {"cbw", S_BYTES, 0, 0, 0x6698}, {"cwde", S_BYTES, 0, 0, 0x98}, {"cdqe", S_BYTES, 0, 0, 0x4898}, {"cwd", S_BYTES, 0, 0, 0x6699}, {"cdq", S_BYTES, 0, 0, 0x99},
    {"cqo", S_BYTES, 0, 0, 0x4899}, {"cbtw", S_BYTES, 0, F_ATT, 0x6698}, {"cwtl", S_BYTES, 0, F_ATT, 0x98}, {"cltq", S_BYTES, 0, F_ATT, 0x4898},
    {"cwtd", S_BYTES, 0, F_ATT, 0x6699}, {"cltd", S_BYTES, 0, F_ATT, 0x99}, {"cqto", S_BYTES, 0, F_ATT, 0x4899}, {"xlatb", S_BYTES, 0, 0, 0xD7},
    {"syscall", S_BYTES, 0, 0, 0x0F05}, {"sysenter", S_BYTES, 0, 0, 0x0F34}, {"swapgs", S_BYTES, 0, 0, 0x0F01F8}, {"wbinvd", S_BYTES, 0, 0, 0x0F09},
    {"invd", S_BYTES, 0, 0, 0x0F08}, {"clts", S_BYTES, 0, 0, 0x0F06}, {"monitor", S_BYTES, 0, 0, 0x0F01C8}, {"mwait", S_BYTES, 0, 0, 0x0F01C9},
    {"iretq", S_BYTES, 0, 0, 0x48CF}, {"emms", S_BYTES, 0, 0, 0x0F77}, {"serialize", S_BYTES, 0, 0, 0x0F01E8}, {"xend", S_BYTES, 0, 0, 0x0F01D5},
    {"xtest", S_BYTES, 0, 0, 0x0F01D6}, {"endbr64", S_BYTES, 0, 0, 0xF30F1EFA},
    {"movsb", S_BYTES, 0, 0, 0xA4}, {"movsw", S_BYTES, 0, 0, 0x66A5}, {"movsl", S_BYTES, 0, F_ATT, 0xA5}, {"movsd", S_BYTES, 0, 0, 0xA5}, {"movsq", S_BYTES, 0, 0, 0x48A5},
    {"stosb", S_BYTES, 0, 0, 0xAA}, {"stosw", S_BYTES, 0, 0, 0x66AB}, {"stosl", S_BYTES, 0, F_ATT, 0xAB}, {"stosd", S_BYTES, 0, 0, 0xAB}, {"stosq", S_BYTES, 0, 0, 0x48AB},
    {"lodsb", S_BYTES, 0, 0, 0xAC}, {"lodsw", S_BYTES, 0, 0, 0x66AD}, {"lodsl", S_BYTES, 0, F_ATT, 0xAD}, {"lodsd", S_BYTES, 0, 0, 0xAD}, {"lodsq", S_BYTES, 0, 0, 0x48AD},
    {"scasb", S_BYTES, 0, 0, 0xAE}, {"scasw", S_BYTES, 0, 0, 0x66AF}, {"scasl", S_BYTES, 0, F_ATT, 0xAF}, {"scasd", S_BYTES, 0, 0, 0xAF}, {"scasq", S_BYTES, 0, 0, 0x48AF},
    {"cmpsb", S_BYTES, 0, 0, 0xA6}, {"cmpsw", S_BYTES, 0, 0, 0x66A7}, {"cmpsl", S_BYTES, 0, F_ATT, 0xA7}, {"cmpsd", S_BYTES, 0, 0, 0xA7}, {"cmpsq", S_BYTES, 0, 0, 0x48A7},
    // Integers.
    {"add", S_ALU, 0, F_SUFFIX, 0}, {"or", S_ALU, 1, F_SUFFIX, 0}, {"adc", S_ALU, 2, F_SUFFIX, 0}, {"sbb", S_ALU, 3, F_SUFFIX, 0}, {"and", S_ALU, 4, F_SUFFIX, 0},
    {"sub", S_ALU, 5, F_SUFFIX, 0}, {"xor", S_ALU, 6, F_SUFFIX, 0}, {"cmp", S_ALU, 7, F_SUFFIX, 0}, {"test", S_TEST, 0, F_SUFFIX, 0},
    {"movq", S_MOVQ, 0, 0, 0}, {"mov", S_MOV, 0, F_SUFFIX, 0}, {"movabs", S_MOVABS, 0, F_SUFFIX, 0}, {"xchg", S_XCHG, 0, F_SUFFIX, 0},
    {"xadd", S_RM_R, 0, F_SUFFIX, E_0F | 0xC0}, {"cmpxchg", S_RM_R, 0, F_SUFFIX, E_0F | 0xB0},
    {"cmpxchg8b", S_M, 1, 0, E_0F | 0xC7}, {"cmpxchg16b", S_M, 1, F_SIZED, E_0F | 0xC7},
    {"not", S_ONE, 2, F_SUFFIX, 0xF6}, {"neg", S_ONE, 3, F_SUFFIX, 0xF6}, {"mul", S_ONE, 4, F_SUFFIX, 0xF6}, {"div", S_ONE, 6, F_SUFFIX, 0xF6},
    {"idiv", S_ONE, 7, F_SUFFIX, 0xF6}, {"inc", S_ONE, 0, F_SUFFIX, 0xFE}, {"dec", S_ONE, 1, F_SUFFIX, 0xFE}, {"imul", S_IMUL, 0, F_SUFFIX, 0},
    {"rol", S_SHIFT, 0, F_SUFFIX, 0}, {"ror", S_SHIFT, 1, F_SUFFIX, 0}, {"rcl", S_SHIFT, 2, F_SUFFIX, 0}, {"rcr", S_SHIFT, 3, F_SUFFIX, 0},
    {"shl", S_SHIFT, 4, F_SUFFIX, 0}, {"sal", S_SHIFT, 4, F_SUFFIX, 0}, {"shr", S_SHIFT, 5, F_SUFFIX, 0}, {"sar", S_SHIFT, 7, F_SUFFIX, 0},
    {"shld", S_DOUBLE, 0, F_SUFFIX, E_0F | 0xA4}, {"shrd", S_DOUBLE, 0, F_SUFFIX, E_0F | 0xAC},
    {"bt", S_BIT, 4, F_SUFFIX, 0}, {"bts", S_BIT, 5, F_SUFFIX, 0}, {"btr", S_BIT, 6, F_SUFFIX, 0}, {"btc", S_BIT, 7, F_SUFFIX, 0},
    {"bsf", S_R_RM, 0, F_SUFFIX, X_BSF}, {"bsr", S_R_RM, 0, F_SUFFIX, X_BSR}, {"popcnt", S_R_RM, 0, F_SUFFIX, X_POPCNT},
    {"lzcnt", S_R_RM, 0, F_SUFFIX, X_LZCNT}, {"tzcnt", S_R_RM, 0, F_SUFFIX, X_TZCNT}, {"adcx", S_R_RM, 0, F_SUFFIX, P38 | 0xF6}, {"adox", S_R_RM, 0, F_SUFFIX, E_F3 | E_0F38 | 0xF6},
    {"crc32", S_CRC, 0, F_SUFFIX, 0}, {"movzx", S_EXTEND, 0, 0, E_0F | 0xB6}, {"movsx", S_EXTEND, 0, 0, E_0F | 0xBE}, {"movsxd", S_MOVSXD, 0, 0, 0},
    {"movslq", S_MOVSXD, 0, F_ATT, 0}, {"lea", S_LEA, 0, F_SUFFIX, 0}, {"bswap", S_BSWAP, 0, F_SUFFIX, 0},
    {"push", S_PUSH, 0, F_SUFFIX, 0}, {"pop", S_POP, 0, F_SUFFIX, 0}, {"rdrand", S_R_RM, 6, F_SUFFIX, E_0F | 0xC7}, {"rdseed", S_R_RM, 7, F_SUFFIX, E_0F | 0xC7},
    // Going elsewhere. (jcc, setcc and cmovcc are found by their conditions.)
    {"jmp", S_JUMP, 4, F_SUFFIX, 0}, {"call", S_JUMP, 2, F_SUFFIX, 0}, {"loop", S_LOOP, 0, 0, 0xE2}, {"loope", S_LOOP, 0, 0, 0xE1}, {"loopz", S_LOOP, 0, 0, 0xE1},
    {"loopne", S_LOOP, 0, 0, 0xE0}, {"loopnz", S_LOOP, 0, 0, 0xE0}, {"jrcxz", S_LOOP, 0, 0, 0xE3}, {"jecxz", S_LOOP, 0, 0, 0x67E3},
    {"int", S_INT, 0, 0, 0}, {"ret", S_RET, 0, 0, 0}, {"retq", S_RET, 0, F_ATT, 0}, {"in", S_IN, 0, F_SUFFIX, 0}, {"out", S_OUT, 0, F_SUFFIX, 0},
    // Memory and the state of the processor.
    {"prefetchnta", S_M, 0, 0, E_0F | 0x18}, {"prefetcht0", S_M, 1, 0, E_0F | 0x18}, {"prefetcht1", S_M, 2, 0, E_0F | 0x18}, {"prefetcht2", S_M, 3, 0, E_0F | 0x18},
    {"prefetch", S_M, 0, 0, E_0F | 0x0D}, {"prefetchw", S_M, 1, 0, E_0F | 0x0D}, {"clflush", S_M, 7, 0, E_0F | 0xAE}, {"clflushopt", S_M, 7, 0, P66 | 0xAE},
    {"clwb", S_M, 6, 0, P66 | 0xAE}, {"fxsave", S_M, 0, 0, E_0F | 0xAE}, {"fxrstor", S_M, 1, 0, E_0F | 0xAE}, {"fxsave64", S_M, 0, F_SIZED, E_0F | 0xAE},
    {"fxrstor64", S_M, 1, F_SIZED, E_0F | 0xAE}, {"ldmxcsr", S_M, 2, 0, E_0F | 0xAE}, {"stmxcsr", S_M, 3, 0, E_0F | 0xAE}, {"xsave", S_M, 4, 0, E_0F | 0xAE},
    {"xrstor", S_M, 5, 0, E_0F | 0xAE}, {"xsaveopt", S_M, 6, 0, E_0F | 0xAE}, {"xsave64", S_M, 4, F_SIZED, E_0F | 0xAE}, {"xrstor64", S_M, 5, F_SIZED, E_0F | 0xAE},
    {"invlpg", S_M, 7, 0, E_0F | 0x01}, {"sgdt", S_M, 0, 0, E_0F | 0x01}, {"sidt", S_M, 1, 0, E_0F | 0x01}, {"lgdt", S_M, 2, 0, E_0F | 0x01}, {"lidt", S_M, 3, 0, E_0F | 0x01},
    {"movnti", S_RM_R, 1, F_SUFFIX, E_0F | 0xC3}, {"movbe", S_RM_R, 2, F_SUFFIX, E_0F38 | 0xF0},
    {"rdfsbase", S_R64, 0, F_SUFFIX, PF3 | 0xAE}, {"rdgsbase", S_R64, 1, F_SUFFIX, PF3 | 0xAE}, {"wrfsbase", S_R64, 2, F_SUFFIX, PF3 | 0xAE}, {"wrgsbase", S_R64, 3, F_SUFFIX, PF3 | 0xAE},
    {"umonitor", S_R64, 6, 0, PF3 | 0xAE}, {"umwait", S_R32, 6, 0, PF2 | 0xAE}, {"tpause", S_R32, 6, 0, P66 | 0xAE},
    // Vector registers: moves.
    {"movaps", S_X_MOVE, 0x29, 0, X_MOVAPS}, {"movapd", S_X_MOVE, 0x29, 0, P66 | 0x28}, {"movups", S_X_MOVE, 0x11, 0, X_MOVUPS}, {"movupd", S_X_MOVE, 0x11, 0, P66 | 0x10},
    {"movdqa", S_X_MOVE, 0x7F, 0, X_MOVDQA}, {"movdqu", S_X_MOVE, 0x7F, 0, PF3 | 0x6F}, {"movss", S_X_MOVE, 0x11, 0, X_MOVSS}, {"movsd", S_X_MOVE, 0x11, 0, X_MOVSD},
    {"movlps", S_X_HALF, 0x13, 0, E_0F | 0x12}, {"movhps", S_X_HALF, 0x17, 0, E_0F | 0x16}, {"movlpd", S_X_HALF, 0x13, 0, P66 | 0x12}, {"movhpd", S_X_HALF, 0x17, 0, P66 | 0x16},
    {"movhlps", S_X_X, 0, 0, X_MOVHLPS}, {"movlhps", S_X_X, 0, 0, X_MOVLHPS}, {"lddqu", S_X_LOAD, 0, 0, PF2 | 0xF0}, {"movntdqa", S_X_LOAD, 0, 0, P38 | 0x2A},
    {"movntps", S_X_STORE, 0, 0, E_0F | 0x2B}, {"movntpd", S_X_STORE, 0, 0, P66 | 0x2B}, {"movntdq", S_X_STORE, 0, 0, P66 | 0xE7}, {"movd", S_MOVD, 0, 0, 0},
    {"movmskps", S_R_X, 0, 0, X_MOVMSKPS}, {"movmskpd", S_R_X, 0, 0, X_MOVMSKPD}, {"pmovmskb", S_R_X, 0, 0, X_PMOVMSKB},
    {"movddup", S_X_XM, 0, 0, PF2 | 0x12}, {"movshdup", S_X_XM, 0, 0, PF3 | 0x16}, {"movsldup", S_X_XM, 0, 0, PF3 | 0x12},
    // Floating point.
    ALL_FOUR("add", 0x58), ALL_FOUR("mul", 0x59), ALL_FOUR("sub", 0x5C), ALL_FOUR("min", 0x5D), ALL_FOUR("div", 0x5E), ALL_FOUR("max", 0x5F), ALL_FOUR("sqrt", 0x51),
    {"rsqrtps", S_X_XM, 0, 0, X_RSQRTPS}, {"rsqrtss", S_X_XM, 0, 0, X_RSQRTPS | E_F3}, {"rcpps", S_X_XM, 0, 0, X_RCPPS}, {"rcpss", S_X_XM, 0, 0, X_RCPPS | E_F3},
    {"andps", S_X_XM, 0, 0, X_ANDPS}, {"andnps", S_X_XM, 0, 0, X_ANDNPS}, {"orps", S_X_XM, 0, 0, X_ORPS}, {"xorps", S_X_XM, 0, 0, X_XORPS},
    {"andpd", S_X_XM, 0, 0, X_ANDPS | E_66}, {"andnpd", S_X_XM, 0, 0, X_ANDNPS | E_66}, {"orpd", S_X_XM, 0, 0, X_ORPS | E_66}, {"xorpd", S_X_XM, 0, 0, X_XORPS | E_66},
    {"ucomiss", S_X_XM, 0, 0, X_UCOMISS}, {"ucomisd", S_X_XM, 0, 0, X_UCOMISD}, {"comiss", S_X_XM, 0, 0, E_0F | 0x2F}, {"comisd", S_X_XM, 0, 0, P66 | 0x2F},
    {"haddps", S_X_XM, 0, 0, PF2 | 0x7C}, {"haddpd", S_X_XM, 0, 0, P66 | 0x7C}, {"hsubps", S_X_XM, 0, 0, PF2 | 0x7D}, {"hsubpd", S_X_XM, 0, 0, P66 | 0x7D},
    {"addsubps", S_X_XM, 0, 0, PF2 | 0xD0}, {"addsubpd", S_X_XM, 0, 0, P66 | 0xD0}, {"unpcklps", S_X_XM, 0, 0, X_UNPCKLPS}, {"unpckhps", S_X_XM, 0, 0, X_UNPCKHPS},
    {"unpcklpd", S_X_XM, 0, 0, X_UNPCKLPD}, {"unpckhpd", S_X_XM, 0, 0, X_UNPCKHPD}, {"cvtss2sd", S_X_XM, 0, 0, X_CVTSS2SD}, {"cvtsd2ss", S_X_XM, 0, 0, X_CVTSD2SS},
    {"cvtps2pd", S_X_XM, 0, 0, X_CVTPS2PD}, {"cvtpd2ps", S_X_XM, 0, 0, X_CVTPD2PS}, {"cvtdq2ps", S_X_XM, 0, 0, X_CVTDQ2PS}, {"cvtps2dq", S_X_XM, 0, 0, X_CVTPS2DQ},
    {"cvttps2dq", S_X_XM, 0, 0, X_CVTTPS2DQ}, {"cvtdq2pd", S_X_XM, 0, 0, X_CVTDQ2PD}, {"cvttpd2dq", S_X_XM, 0, 0, X_CVTTPD2DQ}, {"cvtpd2dq", S_X_XM, 0, 0, X_CVTPD2DQ},
    {"cvtsi2ss", S_X_RM, 0, F_SUFFIX, X_CVTSI2SS}, {"cvtsi2sd", S_X_RM, 0, F_SUFFIX, X_CVTSI2SD}, {"cvtss2si", S_R_XM, 0, F_SUFFIX, X_CVTSS2SI},
    {"cvtsd2si", S_R_XM, 0, F_SUFFIX, X_CVTSD2SI}, {"cvttss2si", S_R_XM, 0, F_SUFFIX, X_CVTTSS2SI}, {"cvttsd2si", S_R_XM, 0, F_SUFFIX, X_CVTTSD2SI},
    {"cmpps", S_X_XM_I, 0, 0, X_CMPPS}, {"cmppd", S_X_XM_I, 0, 0, X_CMPPS | E_66}, {"cmpss", S_X_XM_I, 0, 0, X_CMPPS | E_F3}, {"cmpsd", S_X_XM_I, 0, 0, X_CMPPS | E_F2},
    {"shufps", S_X_XM_I, 0, 0, X_SHUFPS}, {"shufpd", S_X_XM_I, 0, 0, X_SHUFPD}, {"roundps", S_X_XM_I, 0, 0, P3A | 0x08}, {"roundpd", S_X_XM_I, 0, 0, P3A | 0x09},
    {"roundss", S_X_XM_I, 0, 0, P3A | 0x0A}, {"roundsd", S_X_XM_I, 0, 0, P3A | 0x0B}, {"blendps", S_X_XM_I, 0, 0, P3A | 0x0C}, {"blendpd", S_X_XM_I, 0, 0, P3A | 0x0D},
    {"dpps", S_X_XM_I, 0, 0, P3A | 0x40}, {"dppd", S_X_XM_I, 0, 0, P3A | 0x41}, {"insertps", S_X_XM_I, 0, 0, P3A | 0x21}, {"extractps", S_RM_X_I, 4, 0, P3A | 0x17},
    {"blendvps", S_X_BLEND, 0, 0, P38 | 0x14}, {"blendvpd", S_X_BLEND, 0, 0, P38 | 0x15}, {"pblendvb", S_X_BLEND, 0, 0, P38 | 0x10},
    // Vectors of integers.
    {"punpcklbw", S_X_XM, 0, 0, X_PUNPCKLBW}, {"punpcklwd", S_X_XM, 0, 0, X_PUNPCKLWD}, {"punpckldq", S_X_XM, 0, 0, X_PUNPCKLDQ}, {"punpcklqdq", S_X_XM, 0, 0, X_PUNPCKLQDQ},
    {"punpckhbw", S_X_XM, 0, 0, X_PUNPCKHBW}, {"punpckhwd", S_X_XM, 0, 0, X_PUNPCKHWD}, {"punpckhdq", S_X_XM, 0, 0, X_PUNPCKHDQ}, {"punpckhqdq", S_X_XM, 0, 0, X_PUNPCKHQDQ},
    {"packsswb", S_X_XM, 0, 0, X_PACKSSWB}, {"packssdw", S_X_XM, 0, 0, X_PACKSSDW}, {"packuswb", S_X_XM, 0, 0, X_PACKUSWB}, {"packusdw", S_X_XM, 0, 0, X_PACKUSDW},
    {"paddb", S_X_XM, 0, 0, X_PADDB}, {"paddw", S_X_XM, 0, 0, X_PADDW}, {"paddd", S_X_XM, 0, 0, X_PADDD}, {"paddq", S_X_XM, 0, 0, X_PADDQ},
    {"psubb", S_X_XM, 0, 0, X_PSUBB}, {"psubw", S_X_XM, 0, 0, X_PSUBW}, {"psubd", S_X_XM, 0, 0, X_PSUBD}, {"psubq", S_X_XM, 0, 0, X_PSUBQ},
    {"paddsb", S_X_XM, 0, 0, X_PADDSB}, {"paddsw", S_X_XM, 0, 0, X_PADDSW}, {"paddusb", S_X_XM, 0, 0, X_PADDUSB}, {"paddusw", S_X_XM, 0, 0, X_PADDUSW},
    {"psubsb", S_X_XM, 0, 0, X_PSUBSB}, {"psubsw", S_X_XM, 0, 0, X_PSUBSW}, {"psubusb", S_X_XM, 0, 0, X_PSUBUSB}, {"psubusw", S_X_XM, 0, 0, X_PSUBUSW},
    {"pmullw", S_X_XM, 0, 0, X_PMULLW}, {"pmulhw", S_X_XM, 0, 0, X_PMULHW}, {"pmulhuw", S_X_XM, 0, 0, X_PMULHUW}, {"pmuludq", S_X_XM, 0, 0, X_PMULUDQ},
    {"pmaddwd", S_X_XM, 0, 0, X_PMADDWD}, {"pmulld", S_X_XM, 0, 0, X_PMULLD}, {"pmuldq", S_X_XM, 0, 0, P38 | 0x28}, {"psadbw", S_X_XM, 0, 0, X_PSADBW},
    {"pavgb", S_X_XM, 0, 0, X_PAVGB}, {"pavgw", S_X_XM, 0, 0, X_PAVGW}, {"pminub", S_X_XM, 0, 0, X_PMINUB}, {"pmaxub", S_X_XM, 0, 0, X_PMAXUB},
    {"pminsw", S_X_XM, 0, 0, X_PMINSW}, {"pmaxsw", S_X_XM, 0, 0, X_PMAXSW}, {"pminsb", S_X_XM, 0, 0, P38 | 0x38}, {"pminsd", S_X_XM, 0, 0, P38 | 0x39},
    {"pminuw", S_X_XM, 0, 0, P38 | 0x3A}, {"pminud", S_X_XM, 0, 0, P38 | 0x3B}, {"pmaxsb", S_X_XM, 0, 0, P38 | 0x3C}, {"pmaxsd", S_X_XM, 0, 0, P38 | 0x3D},
    {"pmaxuw", S_X_XM, 0, 0, P38 | 0x3E}, {"pmaxud", S_X_XM, 0, 0, P38 | 0x3F}, {"pand", S_X_XM, 0, 0, X_PAND}, {"pandn", S_X_XM, 0, 0, X_PANDN},
    {"por", S_X_XM, 0, 0, X_POR}, {"pxor", S_X_XM, 0, 0, X_PXOR}, {"pcmpeqb", S_X_XM, 0, 0, X_PCMPEQB}, {"pcmpeqw", S_X_XM, 0, 0, X_PCMPEQW},
    {"pcmpeqd", S_X_XM, 0, 0, X_PCMPEQD}, {"pcmpeqq", S_X_XM, 0, 0, P38 | 0x29}, {"pcmpgtb", S_X_XM, 0, 0, X_PCMPGTB}, {"pcmpgtw", S_X_XM, 0, 0, X_PCMPGTW},
    {"pcmpgtd", S_X_XM, 0, 0, X_PCMPGTD}, {"pcmpgtq", S_X_XM, 0, 0, P38 | 0x37}, {"ptest", S_X_XM, 0, 0, P38 | 0x17},
    {"pshufb", S_X_XM, 0, 0, P38 | 0x00}, {"phaddw", S_X_XM, 0, 0, P38 | 0x01}, {"phaddd", S_X_XM, 0, 0, P38 | 0x02}, {"phaddsw", S_X_XM, 0, 0, P38 | 0x03},
    {"pmaddubsw", S_X_XM, 0, 0, P38 | 0x04}, {"phsubw", S_X_XM, 0, 0, P38 | 0x05}, {"phsubd", S_X_XM, 0, 0, P38 | 0x06}, {"phsubsw", S_X_XM, 0, 0, P38 | 0x07},
    {"psignb", S_X_XM, 0, 0, P38 | 0x08}, {"psignw", S_X_XM, 0, 0, P38 | 0x09}, {"psignd", S_X_XM, 0, 0, P38 | 0x0A}, {"pmulhrsw", S_X_XM, 0, 0, P38 | 0x0B},
    {"pabsb", S_X_XM, 0, 0, P38 | 0x1C}, {"pabsw", S_X_XM, 0, 0, P38 | 0x1D}, {"pabsd", S_X_XM, 0, 0, P38 | 0x1E}, {"phminposuw", S_X_XM, 0, 0, P38 | 0x41},
    {"pmovsxbw", S_X_XM, 0, 0, P38 | 0x20}, {"pmovsxbd", S_X_XM, 0, 0, P38 | 0x21}, {"pmovsxbq", S_X_XM, 0, 0, P38 | 0x22}, {"pmovsxwd", S_X_XM, 0, 0, P38 | 0x23},
    {"pmovsxwq", S_X_XM, 0, 0, P38 | 0x24}, {"pmovsxdq", S_X_XM, 0, 0, P38 | 0x25}, {"pmovzxbw", S_X_XM, 0, 0, P38 | 0x30}, {"pmovzxbd", S_X_XM, 0, 0, P38 | 0x31},
    {"pmovzxbq", S_X_XM, 0, 0, P38 | 0x32}, {"pmovzxwd", S_X_XM, 0, 0, P38 | 0x33}, {"pmovzxwq", S_X_XM, 0, 0, P38 | 0x34}, {"pmovzxdq", S_X_XM, 0, 0, P38 | 0x35},
    {"pshufd", S_X_XM_I, 0, 0, X_PSHUFD}, {"pshufhw", S_X_XM_I, 0, 0, X_PSHUFHW}, {"pshuflw", S_X_XM_I, 0, 0, X_PSHUFLW}, {"palignr", S_X_XM_I, 0, 0, P3A | 0x0F},
    {"pblendw", S_X_XM_I, 0, 0, P3A | 0x0E}, {"mpsadbw", S_X_XM_I, 0, 0, P3A | 0x42}, {"pcmpestrm", S_X_XM_I, 0, 0, P3A | 0x60}, {"pcmpestri", S_X_XM_I, 0, 0, P3A | 0x61},
    {"pcmpistrm", S_X_XM_I, 0, 0, P3A | 0x62}, {"pcmpistri", S_X_XM_I, 0, 0, P3A | 0x63}, {"pinsrw", S_X_RM_I, 2, 0, X_PINSRW}, {"pinsrb", S_X_RM_I, 1, 0, P3A | 0x20},
    {"pinsrd", S_X_RM_I, 4, 0, P3A | 0x22}, {"pinsrq", S_X_RM_I, 8, 0, P3A | 0x22 | E_W}, {"pextrw", S_RM_X_I, 2, 0, P3A | 0x15}, {"pextrb", S_RM_X_I, 1, 0, P3A | 0x14},
    {"pextrd", S_RM_X_I, 4, 0, P3A | 0x16}, {"pextrq", S_RM_X_I, 8, 0, P3A | 0x16 | E_W},
    {"psrlw", S_X_SHIFT, 0x02, 0, X_PSRLW}, {"psraw", S_X_SHIFT, 0x04, 0, X_PSRAW}, {"psllw", S_X_SHIFT, 0x06, 0, X_PSLLW}, {"psrld", S_X_SHIFT, 0x12, 0, X_PSRLD},
    {"psrad", S_X_SHIFT, 0x14, 0, X_PSRAD}, {"pslld", S_X_SHIFT, 0x16, 0, X_PSLLD}, {"psrlq", S_X_SHIFT, 0x22, 0, X_PSRLQ}, {"psllq", S_X_SHIFT, 0x26, 0, X_PSLLQ},
    {"psrldq", S_X_SHIFT_I, 0x23, 0, 0}, {"pslldq", S_X_SHIFT_I, 0x27, 0, 0},
    // Cryptography.
    {"aesenc", S_X_XM, 0, 0, P38 | 0xDC}, {"aesenclast", S_X_XM, 0, 0, P38 | 0xDD}, {"aesdec", S_X_XM, 0, 0, P38 | 0xDE}, {"aesdeclast", S_X_XM, 0, 0, P38 | 0xDF},
    {"aesimc", S_X_XM, 0, 0, P38 | 0xDB}, {"aeskeygenassist", S_X_XM_I, 0, 0, P3A | 0xDF}, {"pclmulqdq", S_X_XM_I, 0, 0, P3A | 0x44},
    {"sha1rnds4", S_X_XM_I, 0, 0, E_0F3A | 0xCC}, {"sha1nexte", S_X_XM, 0, 0, E_0F38 | 0xC8}, {"sha1msg1", S_X_XM, 0, 0, E_0F38 | 0xC9}, {"sha1msg2", S_X_XM, 0, 0, E_0F38 | 0xCA},
    {"sha256rnds2", S_X_BLEND, 0, 0, E_0F38 | 0xCB}, {"sha256msg1", S_X_XM, 0, 0, E_0F38 | 0xCC}, {"sha256msg2", S_X_XM, 0, 0, E_0F38 | 0xCD},
    // The x87 unit.
    {"fld1", S_BYTES, 0, 0, 0xD9E8}, {"fldl2t", S_BYTES, 0, 0, 0xD9E9}, {"fldl2e", S_BYTES, 0, 0, 0xD9EA}, {"fldpi", S_BYTES, 0, 0, 0xD9EB},
    {"fldlg2", S_BYTES, 0, 0, 0xD9EC}, {"fldln2", S_BYTES, 0, 0, 0xD9ED}, {"fldz", S_BYTES, 0, 0, 0xD9EE}, {"fchs", S_BYTES, 0, 0, 0xD9E0},
    {"fabs", S_BYTES, 0, 0, 0xD9E1}, {"ftst", S_BYTES, 0, 0, 0xD9E4}, {"fxam", S_BYTES, 0, 0, 0xD9E5}, {"f2xm1", S_BYTES, 0, 0, 0xD9F0}, {"fyl2x", S_BYTES, 0, 0, 0xD9F1},
    {"fptan", S_BYTES, 0, 0, 0xD9F2}, {"fpatan", S_BYTES, 0, 0, 0xD9F3}, {"fxtract", S_BYTES, 0, 0, 0xD9F4}, {"fprem1", S_BYTES, 0, 0, 0xD9F5},
    {"fdecstp", S_BYTES, 0, 0, 0xD9F6}, {"fincstp", S_BYTES, 0, 0, 0xD9F7}, {"fprem", S_BYTES, 0, 0, 0xD9F8}, {"fyl2xp1", S_BYTES, 0, 0, 0xD9F9},
    {"fsqrt", S_BYTES, 0, 0, 0xD9FA}, {"fsincos", S_BYTES, 0, 0, 0xD9FB}, {"frndint", S_BYTES, 0, 0, 0xD9FC}, {"fscale", S_BYTES, 0, 0, 0xD9FD},
    {"fsin", S_BYTES, 0, 0, 0xD9FE}, {"fcos", S_BYTES, 0, 0, 0xD9FF}, {"fnop", S_BYTES, 0, 0, 0xD9D0}, {"fcompp", S_BYTES, 0, 0, 0xDED9}, {"fucompp", S_BYTES, 0, 0, 0xDAE9},
    {"fninit", S_BYTES, 0, 0, 0xDBE3}, {"finit", S_BYTES, 0, F_WAIT, 0xDBE3}, {"fnclex", S_BYTES, 0, 0, 0xDBE2}, {"fclex", S_BYTES, 0, F_WAIT, 0xDBE2},
    {"fwait", S_BYTES, 0, 0, 0x9B}, {"wait", S_BYTES, 0, 0, 0x9B},
    {"fld", S_FLOAD, 0, F_SUFFIX, 0}, {"fst", S_FLOAD, 2, F_SUFFIX, 0}, {"fstp", S_FLOAD, 3, F_SUFFIX, 0},
    {"fild", S_FINT, 0, F_SUFFIX, 0}, {"fisttp", S_FINT, 1, F_SUFFIX, 0}, {"fist", S_FINT, 2, F_SUFFIX, 0}, {"fistp", S_FINT, 3, F_SUFFIX, 0},
    {"fadd", S_FARITH, 0, F_SUFFIX, 0}, {"fmul", S_FARITH, 1, F_SUFFIX, 0}, {"fcom", S_FARITH, 2, F_SUFFIX, 0}, {"fcomp", S_FARITH, 3, F_SUFFIX, 0},
    {"fsub", S_FARITH, 4, F_SUFFIX, 0}, {"fsubr", S_FARITH, 5, F_SUFFIX, 0}, {"fdiv", S_FARITH, 6, F_SUFFIX, 0}, {"fdivr", S_FARITH, 7, F_SUFFIX, 0},
    {"faddp", S_FPOP, 0, 0, 0}, {"fmulp", S_FPOP, 1, 0, 0}, {"fsubp", S_FPOP, 4, 0, 0}, {"fsubrp", S_FPOP, 5, 0, 0}, {"fdivp", S_FPOP, 6, 0, 0}, {"fdivrp", S_FPOP, 7, 0, 0},
    {"fxch", S_FREG, 0, 0, 0xD9C8}, {"fucom", S_FREG, 0, 0, 0xDDE0}, {"fucomp", S_FREG, 0, 0, 0xDDE8}, {"fucomi", S_FREG, 0, 0, 0xDBE8}, {"fucompi", S_FREG, 0, 0, 0xDFE8},
    {"fucomip", S_FREG, 0, 0, 0xDFE8}, {"fcomi", S_FREG, 0, 0, 0xDBF0}, {"fcompi", S_FREG, 0, 0, 0xDFF0}, {"fcomip", S_FREG, 0, 0, 0xDFF0}, {"ffree", S_FREG, 0, 0, 0xDDC0},
    {"fldcw", S_M, 5, 0, 0xD9}, {"fnstcw", S_M, 7, 0, 0xD9}, {"fstcw", S_M, 7, F_WAIT, 0xD9}, {"fldenv", S_M, 4, 0, 0xD9}, {"fnstenv", S_M, 6, 0, 0xD9},
    {"fstenv", S_M, 6, F_WAIT, 0xD9}, {"fnsave", S_M, 6, 0, 0xDD}, {"frstor", S_M, 4, 0, 0xDD}, {"fnstsw", S_FNSTSW, 0, 0, 0}, {"fstsw", S_FNSTSW, 0, F_WAIT, 0},
};

const Instruction* find_instruction(Str name, bool intel, bool operands) {
    char first = name.len ? lower(name.data[0]) : '\0';
    for (const Instruction& t : TABLE) {
        // (movsd and cmpsd are an instruction with operands and another without.)
        if (t.name[0] == first && same_name(name, t.name) && !(intel && (t.flags & F_ATT)) && !(operands && t.shape == S_BYTES)) return &t;
    }
    return nullptr;
}

// ---- reading --------------------------------------------------------------------------------------

enum ArgKind : u8 { ARG_NONE = 0, ARG_REG, ARG_MEM, ARG_IMM, ARG_LABEL, ARG_SYMBOL };
struct Arg {
    u8 kind;
    u8 cls;      // ARG_REG: AsmRegClass
    u8 size;     // bytes; of memory 0 when the text does not say
    Reg reg;
    bool star;   // "*": an address to go to that is read from here
    bool addr32; // memory named by 32-bit registers
    Mem mem;
    i64 imm;     // also a symbol's addend
    u32 target;  // ARG_LABEL: an Asm label; ARG_SYMBOL: a REF_*
};

struct NamedLabel {
    Str name;
    u32 label;
    bool bound;
};

constexpr char MARK = 1;  // then the operand's number, then its modifier (0: none)

struct Parser {
    Asm* a;
    const AsmText* in;
    const char* p;
    const char* end;
    bool intel;
    bool failed;
    char* error;
    u32 error_size;
    Str word;  // the instruction being read, for errors
    Array<NamedLabel> labels;
};

void fail(Parser* s, const char* format, ...) {
    if (s->failed) return;
    s->failed = true;
    va_list list;  // plain-data-ok: va_start fills it
    va_start(list, format);
    u32 n = static_cast<u32>(snprintf(s->error, s->error_size, "`%.*s`: ", static_cast<int>(min_of<u64>(s->word.len, 40)), s->word.data));
    if (n < s->error_size) vsnprintf(s->error + n, s->error_size - n, format, list);
    va_end(list);
}

void skip_space(Parser* s) {
    for (;;) {
        while (s->p < s->end && is_space(*s->p)) s->p++;
        if (s->end - s->p < 2 || s->p[0] != '/' || s->p[1] != '*') return;
        s->p += 2;
        while (s->end - s->p >= 2 && !(s->p[0] == '*' && s->p[1] == '/')) s->p++;
        s->p = s->end - s->p >= 2 ? s->p + 2 : s->end;
    }
}
char peek(Parser* s) {
    skip_space(s);
    return s->p < s->end ? *s->p : '\0';
}
bool accept(Parser* s, char c) {
    if (peek(s) != c) return false;
    s->p++;
    return true;
}
void expect(Parser* s, char c) {
    if (!accept(s, c)) fail(s, "expected '%c'", c);
}
bool at_end_of_statement(Parser* s) {
    char c = peek(s);
    return c == '\0' || c == '\n' || c == ';' || c == '#' || (c == '/' && s->end - s->p > 1 && s->p[1] == '/');
}

Str read_name(Parser* s) {
    const char* start = s->p;
    while (s->p < s->end && is_name(*s->p)) s->p++;
    return Str{start, static_cast<u64>(s->p - start)};
}

u32 label_named(Parser* s, Str name) {
    for (const NamedLabel& l : s->labels) {
        if (str_eq(l.name, name)) return l.label;
    }
    u32 label = asm_label(s->a);
    s->labels.push(NamedLabel{name, label, false});
    return label;
}

// "1:" may be written again and again: "1b" is the last one before, "1f" the next one after. The entry
// of a number that is not bound is the next.
u32 label_numbered(Parser* s, Str number, bool forward) {
    for (u32 k = s->labels.count; k-- > 0;) {
        const NamedLabel& l = s->labels[k];
        if (str_eq(l.name, number) && l.bound != forward) return l.label;
    }
    if (!forward) {
        fail(s, "no label %.*s before this", static_cast<int>(number.len), number.data);
        return LABEL_BIT;
    }
    u32 label = asm_label(s->a);
    s->labels.push(NamedLabel{number, label, false});
    return label;
}

void bind_label(Parser* s, Str name) {
    bool number = is_digit(name.data[0]);
    for (NamedLabel& l : s->labels) {
        if (!str_eq(l.name, name)) continue;
        if (l.bound && number) continue;
        if (l.bound) fail(s, "a label that is defined twice");
        l.bound = true;
        asm_bind(s->a, l.label);
        return;
    }
    u32 label = asm_label(s->a);
    asm_bind(s->a, label);
    s->labels.push(NamedLabel{name, label, true});
}

// An address or a number as it is added up.
struct Sum {
    i64 imm;
    u32 ref, label;
    Reg base, index;
    u8 scale;
    u8 regs;        // how many registers were named, by their size in bytes: 0, 4 or 8
    u8 segment;
    bool has_ref, has_label, has_mem, brackets, rip;
    Mem mem;        // an operand of the assembly that is in memory
};

void sum_register(Parser* s, Sum* sum, AsmReg r, i64 scale) {
    if (r.cls == ARC_IP) {
        sum->rip = true;
        return;
    }
    if (r.cls != ARC_GPR || r.size < 4) {
        fail(s, "an address of a register that has no addresses");
        return;
    }
    if (sum->regs && sum->regs != r.size) fail(s, "an address of 32-bit and 64-bit registers");
    sum->regs = r.size;
    if (scale == 1 && sum->base == NO_REG) {
        sum->base = r.reg;
        return;
    }
    if (sum->index != NO_REG || (scale != 1 && scale != 2 && scale != 4 && scale != 8)) {
        fail(s, "an address of a form there is not");
        return;
    }
    sum->index = r.reg;
    sum->scale = scale == 8 ? 3 : scale == 4 ? 2 : scale == 2 ? 1 : 0;
}

bool read_number(Parser* s, i64* out) {
    const char* start = s->p;
    const char* e = start;
    while (e < s->end && ((*e >= '0' && *e <= '9') || (lower(*e) >= 'a' && lower(*e) <= 'z'))) e++;
    u64 len = static_cast<u64>(e - start);
    u32 base = 10;
    const char* digits = start;
    const char* stop = e;
    char last = len ? lower(e[-1]) : '\0';
    if (len > 2 && start[0] == '0' && lower(start[1]) == 'x') {
        base = 16;
        digits += 2;
        while (stop > digits && (lower(stop[-1]) == 'l' || lower(stop[-1]) == 'u')) stop--;
    } else if (s->intel && len > 1 && last == 'h') {
        base = 16;
        stop--;
    } else if (len > 2 && start[0] == '0' && lower(start[1]) == 'b') {
        base = 2;
        digits += 2;
    } else {
        while (stop > digits && (lower(stop[-1]) == 'l' || lower(stop[-1]) == 'u')) stop--;
        if (stop - digits > 1 && digits[0] == '0') base = 8;
    }
    u64 value = 0;
    if (digits == stop) fail(s, "a number that is not one");
    for (; digits < stop; digits++) {
        char c = lower(*digits);
        u32 d = is_digit(c) ? static_cast<u32>(c - '0') : c >= 'a' && c <= 'f' ? static_cast<u32>(c - 'a' + 10) : 99;
        if (d >= base) {
            fail(s, "a number that is not one");
            return false;
        }
        value = value * base + d;
    }
    s->p = e;
    *out = static_cast<i64>(value);
    return true;
}

void read_sum(Parser* s, Sum* sum, i64 sign, u32 depth);

const AsmOperand* read_mark(Parser* s, char* modifier) {
    u32 number = static_cast<u8>(s->p[1]);
    *modifier = s->p[2];
    s->p += 3;
    if (number >= s->in->operands.count || s->in->operands[number].kind == ASM_NONE) {
        fail(s, "an operand there is not ($%u)", number);
        return nullptr;
    }
    return &s->in->operands[number];
}

AsmReg register_of(Parser* s, const AsmOperand& o, char modifier) {
    AsmReg r = {};
    r.reg = o.reg;
    r.cls = is_xmm(o.reg) ? ARC_XMM : ARC_GPR;
    r.size = o.size;
    if (r.cls == ARC_XMM) return r;
    switch (modifier) {
        case 'b': r.size = 1; break;
        case 'w': r.size = 2; break;
        case 'k': r.size = 4; break;
        case 'q': case 'a': case 'A': case 'P': r.size = 8; break;
        case 'h':
            if (o.reg > RBX) fail(s, "the second byte of a register that has none");
            r.cls = ARC_HIGH;
            r.size = 1;
            r.reg = static_cast<Reg>(o.reg + 4);
            break;
        default: break;
    }
    return r;
}

// One term of an address or number. (A product is a term: only numbers and one register times a number.)
void read_term(Parser* s, Sum* sum, i64 sign, u32 depth) {
    char c = peek(s);
    if (depth > 20) {
        fail(s, "an expression too deep");
        return;
    }
    if (c == '-' || c == '+') {
        s->p++;
        read_term(s, sum, c == '-' ? -sign : sign, depth + 1);
        return;
    }
    if (c == '~') {
        s->p++;
        Sum inner = {};
        inner.base = inner.index = NO_REG;
        read_term(s, &inner, 1, depth + 1);
        if (inner.has_ref || inner.has_label || inner.has_mem || inner.regs) fail(s, "the complement of an address");
        sum->imm += sign * ~inner.imm;
        return;
    }
    i64 value = 0;
    AsmReg reg = {};
    if (c == '[' && s->intel) {
        s->p++;
        sum->brackets = true;
        read_sum(s, sum, sign, depth + 1);
        expect(s, ']');
        return;
    }
    if (c == '(') {
        s->p++;
        Sum inner = {};
        inner.base = inner.index = NO_REG;
        read_sum(s, &inner, 1, depth + 1);
        expect(s, ')');
        if (inner.has_ref || inner.has_label || inner.has_mem || inner.regs) {
            fail(s, "an address in parentheses");
            return;
        }
        value = inner.imm;
    } else if (is_digit(c)) {
        if (!read_number(s, &value)) return;
    } else if (c == '\'' && s->end - s->p >= 3 && s->p[2] == '\'') {
        value = static_cast<u8>(s->p[1]);
        s->p += 3;
    } else if (c == MARK) {
        char modifier = 0;
        const AsmOperand* o = read_mark(s, &modifier);
        if (!o) return;
        if (o->kind == ASM_IMM) {
            value = modifier == 'n' ? -o->imm : o->imm;
        } else if (o->kind == ASM_REG) {
            reg = register_of(s, *o, modifier);
        } else {
            if (sign != 1 || sum->has_ref || sum->has_mem) {
                fail(s, "the difference of two addresses");
                return;
            }
            if (o->kind == ASM_SYMBOL) {
                sum->has_ref = true;
                sum->ref = o->ref;
                sum->imm += o->imm;
            } else {
                sum->has_mem = true;
                sum->mem = o->mem;
                if (modifier == 'H') sum->mem.disp += 8;
            }
            return;
        }
    } else if (is_name(c)) {
        Str name = read_name(s);
        if (s->intel) reg = asm_find_register(name);
        if (reg.cls == ARC_NONE) {
            if (sign != 1 || sum->has_ref || sum->has_label) {
                fail(s, "the difference of two addresses");
                return;
            }
            bool local = name.len > 2 && name.data[0] == '.' && name.data[1] == 'L';
            for (const NamedLabel& l : s->labels) local |= str_eq(l.name, name);
            if (local) {
                sum->has_label = true;
                sum->label = label_named(s, name);
            } else if (s->in->symbol_ref) {
                sum->has_ref = true;
                sum->ref = s->in->symbol_ref(s->in->user, name);
            } else {
                fail(s, "a name that is not known: %.*s", static_cast<int>(name.len), name.data);
            }
            return;
        }
    } else {
        fail(s, "an operand we do not read");
        return;
    }
    // Products, and shifts of numbers.
    for (;;) {
        char op = peek(s);
        bool shift = (op == '<' || op == '>') && s->end - s->p > 1 && s->p[1] == op;
        if (op != '*' && op != '/' && !shift) break;
        s->p += shift ? 2 : 1;
        i64 by = 0;
        char next = peek(s);
        if (is_digit(next)) {
            if (!read_number(s, &by)) return;
        } else if (next == MARK && s->in->operands.count > static_cast<u8>(s->p[1]) && s->in->operands[static_cast<u8>(s->p[1])].kind == ASM_IMM) {
            char modifier = 0;
            by = read_mark(s, &modifier)->imm;
        } else if (op == '*' && s->intel && reg.cls == ARC_NONE && (is_name(next) || next == MARK)) {
            // (4*eax)
            by = value;
            if (next == MARK) {
                char modifier = 0;
                const AsmOperand* o = read_mark(s, &modifier);
                if (o && o->kind == ASM_REG) reg = register_of(s, *o, modifier);
            } else {
                reg = asm_find_register(read_name(s));
            }
            if (reg.cls == ARC_NONE) fail(s, "a product we do not read");
            value = by;
            continue;
        } else {
            fail(s, "a product we do not read");
            return;
        }
        if (reg.cls != ARC_NONE) {
            if (op != '*' || value) fail(s, "a product we do not read");
            value = by;
        } else if (op == '*') {
            value = static_cast<i64>(static_cast<u64>(value) * static_cast<u64>(by));
        } else if (op == '/') {
            if (by == 0) fail(s, "a division by zero");
            else value /= by;
        } else {
            value = by < 0 || by > 63 ? 0 : op == '<' ? static_cast<i64>(static_cast<u64>(value) << by) : value >> by;
        }
    }
    if (reg.cls == ARC_NONE) {
        sum->imm = static_cast<i64>(static_cast<u64>(sum->imm) + static_cast<u64>(sign) * static_cast<u64>(value));
    } else if (sign != 1) {
        fail(s, "a register taken away");
    } else {
        sum_register(s, sum, reg, value ? value : 1);
    }
}

void read_sum(Parser* s, Sum* sum, i64 sign, u32 depth) {
    read_term(s, sum, sign, depth);
    while (!s->failed) {
        char c = peek(s);
        if (c == '+' || c == '-') {
            s->p++;
            read_term(s, sum, c == '-' ? -sign : sign, depth);
        } else if (c == '[' && s->intel) {
            read_term(s, sum, sign, depth);
        } else if ((c == '|' || c == '&' || c == '^') && !sum->has_ref && !sum->has_label && !sum->has_mem && !sum->regs) {
            s->p++;
            Sum other = {};
            other.base = other.index = NO_REG;
            read_term(s, &other, 1, depth);
            sum->imm = c == '|' ? sum->imm | other.imm : c == '&' ? sum->imm & other.imm : sum->imm ^ other.imm;
        } else {
            return;
        }
    }
}

// The memory the parts name.
void sum_to_memory(Parser* s, const Sum& sum, Arg* out) {
    out->kind = ARG_MEM;
    Mem m = mem_base(NO_REG, 0);
    if (sum.has_mem) {
        m = sum.mem;
        bool room = m.kind == MEM_BASE && (sum.base == NO_REG || m.base == NO_REG || m.index == NO_REG) && (sum.index == NO_REG || m.index == NO_REG) &&
                    !(sum.base != NO_REG && sum.index != NO_REG);
        if (sum.has_ref || sum.has_label || (sum.regs && (!room || sum.regs == 4))) {
            fail(s, "an address of more parts than an instruction has room for");
            return;
        }
        if (sum.base != NO_REG) {
            if (m.base == NO_REG) m.base = sum.base;
            else m.index = sum.base;
        }
        if (sum.index != NO_REG) {
            m.index = sum.index;
            m.scale = sum.scale;
        }
    } else if (sum.has_ref || sum.has_label) {
        if (sum.regs) {
            fail(s, "a symbol's address with a register added, which has 32 bits for it");
            return;
        }
        if (sum.has_label) m = Mem{MEM_BLOCK, NO_REG, NO_REG, 0, 0, {}, 0, sum.label};
        else m = mem_ref(sum.ref, 0);
        if (sum.has_label && sum.imm) fail(s, "a distance from a label");
    } else {
        if (sum.rip) {
            fail(s, "an address relative to the instruction with no symbol");
            return;
        }
        m = mem_index(sum.base, sum.index, sum.scale, 0);
    }
    i64 disp = i64{m.disp} + sum.imm;
    if (disp != static_cast<i32>(disp) && disp != static_cast<i64>(static_cast<u32>(disp))) fail(s, "an address out of reach");
    m.disp = static_cast<i32>(disp);
    if (m.index == RSP) {
        // (Only a base may be rsp.)
        if (m.scale || m.base == RSP) {
            fail(s, "rsp as an index");
        } else {
            m.index = m.base;
            m.base = RSP;
        }
    }
    if (sum.segment) m.segment = sum.segment;
    out->addr32 = sum.regs == 4;
    out->mem = m;
}

u8 segment_prefix(Parser* s, Reg r) {
    static constexpr u8 prefixes[] = {0x26, 0x2E, 0x36, 0x3E, 0x64, 0x65};
    if (r > 5) {
        fail(s, "a segment there is not");
        return 0;
    }
    return prefixes[r];
}

void register_arg(Arg* out, AsmReg r) {
    out->kind = ARG_REG;
    out->cls = r.cls;
    out->size = r.size;
    out->reg = r.reg;
}

// A register, after "%".
AsmReg read_register(Parser* s) {
    const char* start = s->p;
    while (s->p < s->end && is_name(*s->p)) s->p++;
    if (s->p - start == 2 && lower(start[0]) == 's' && lower(start[1]) == 't' && s->end - s->p >= 3 && s->p[0] == '(') s->p += 3;
    AsmReg r = asm_find_register(Str{start, static_cast<u64>(s->p - start)});
    if (r.cls == ARC_NONE) fail(s, "a register we do not know: %.*s", static_cast<int>(s->p - start), start);
    return r;
}

// "1f", "2b": the label it names, for a jump.
bool read_numbered_label(Parser* s, Arg* out) {
    const char* e = s->p;
    while (e < s->end && is_digit(*e)) e++;
    if (e == s->p || e >= s->end || (lower(*e) != 'f' && lower(*e) != 'b') || (e + 1 < s->end && is_name(e[1]))) return false;
    out->kind = ARG_LABEL;
    out->target = label_numbered(s, Str{s->p, static_cast<u64>(e - s->p)}, lower(*e) == 'f');
    s->p = e + 1;
    return true;
}

// What a sum that is not memory by itself is: a number, or (for a jump) where to go.
void sum_to_place(const Sum& sum, Arg* out) {
    out->imm = sum.imm;
    if (sum.has_label) {
        out->kind = ARG_LABEL;
        out->target = sum.label;
    } else if (sum.has_ref) {
        out->kind = ARG_SYMBOL;
        out->target = sum.ref;
    } else {
        out->kind = ARG_IMM;
    }
}

void read_att_operand(Parser* s, Arg* out, bool jump) {
    if (accept(s, '*')) out->star = true;
    Sum sum = {};
    sum.base = sum.index = NO_REG;
    char c = peek(s);
    if (c == '%') {
        s->p++;
        AsmReg r = read_register(s);
        if (r.cls != ARC_SEGMENT || !accept(s, ':')) {
            register_arg(out, r);
            return;
        }
        sum.segment = segment_prefix(s, r.reg);
        c = peek(s);
    }
    if (c == '$') {
        s->p++;
        read_sum(s, &sum, 1, 0);
        if (sum.has_mem || sum.regs) fail(s, "a constant that is not one");
        sum_to_place(sum, out);
        if (out->kind != ARG_IMM) fail(s, "a symbol's address as a constant, which has 32 bits for it");
        return;
    }
    if (c == MARK && !sum.segment) {
        const char* before = s->p;
        char modifier = 0;
        const AsmOperand* o = read_mark(s, &modifier);
        if (!o) return;
        char next = peek(s);
        if (o->kind == ASM_REG && next != '(') {
            AsmReg r = register_of(s, *o, modifier);
            if (modifier == 'A') out->star = true;
            if (modifier != 'a') {
                register_arg(out, r);
                return;
            }
            sum_register(s, &sum, r, 1);
            sum_to_memory(s, sum, out);
            return;
        }
        // (With one of these letters it is written without "$": a number in an address, or a place to go.)
        bool bare = modifier == 'c' || modifier == 'P' || modifier == 'p' || modifier == 'a' || modifier == 'n' || modifier == 'l';
        if (o->kind == ASM_IMM && !bare) {
            out->kind = ARG_IMM;
            out->imm = o->imm;
            return;
        }
        if (o->kind == ASM_SYMBOL && !bare && !jump) {
            fail(s, "a symbol's address as a constant, which has 32 bits for it");
            return;
        }
        s->p = before;
    }
    if (jump && read_numbered_label(s, out)) return;
    // disp(base, index, scale): "(" begins the registers, unless a number is in it.
    bool registers = false;
    auto at_registers = [&]() {
        if (peek(s) != '(') return false;
        const char* q = s->p + 1;
        while (q < s->end && is_space(*q)) q++;
        return q < s->end && (*q == '%' || *q == ',' || (*q == MARK && static_cast<u8>(q[1]) < s->in->operands.count && s->in->operands[static_cast<u8>(q[1])].kind == ASM_REG));
    };
    if (!at_registers()) read_sum(s, &sum, 1, 0);
    if (at_registers()) {
        s->p++;
        registers = true;
        AsmReg parts[2] = {};
        for (u32 k = 0; k < 2 && !s->failed; k++) {
            char next = peek(s);
            if (next == '%') {
                s->p++;
                parts[k] = read_register(s);
            } else if (next == MARK) {
                char modifier = 0;
                const AsmOperand* o = read_mark(s, &modifier);
                if (o && o->kind == ASM_REG) parts[k] = register_of(s, *o, modifier);
                else fail(s, "an address of something that is not a register");
            }
            if (k == 0 && !accept(s, ',')) break;
        }
        i64 scale = 1;
        if (parts[1].cls != ARC_NONE && accept(s, ',')) {
            Sum number = {};
            number.base = number.index = NO_REG;
            read_sum(s, &number, 1, 0);
            scale = number.imm;
        }
        expect(s, ')');
        if (parts[0].cls != ARC_NONE) sum_register(s, &sum, parts[0], 1);
        if (parts[1].cls != ARC_NONE) {
            if (scale == 1 && sum.base == NO_REG && !sum.has_mem) {
                // (Not the base, although nothing else is: it keeps its place.)
                sum.index = parts[1].reg;
                sum.regs = parts[1].size;
            } else {
                sum_register(s, &sum, parts[1], scale);
            }
        }
    }
    if (s->failed) return;
    if (jump && !registers && !out->star && !sum.has_mem && !sum.segment) {
        sum_to_place(sum, out);
        return;
    }
    if ((sum.has_ref || sum.has_label) && !registers) {
        fail(s, "a symbol's address that is not relative to the instruction: (%%rip) after it makes it so");
        return;
    }
    sum_to_memory(s, sum, out);
}

void read_intel_operand(Parser* s, Arg* out, bool jump) {
    static constexpr struct { const char* name; u8 size; } sizes[] = {{"byte", 1}, {"word", 2}, {"dword", 4}, {"qword", 8}, {"xmmword", 16}, {"oword", 16}, {"tbyte", 10}, {"real4", 4}, {"real8", 8}, {"real10", 10}, {"fword", 6}};
    Sum sum = {};
    sum.base = sum.index = NO_REG;
    bool memory = false;
    if (jump && read_numbered_label(s, out)) return;
    for (;;) {
        char c = peek(s);
        if (!is_name(c) || is_digit(c)) break;
        const char* before = s->p;
        Str name = read_name(s);
        bool known = false;
        for (const auto& size : sizes) {
            if (!same_name(name, size.name)) continue;
            out->size = size.size;
            known = memory = true;
        }
        if (same_name(name, "ptr") || same_name(name, "short") || same_name(name, "near")) known = true;
        if (known) continue;
        if (same_name(name, "offset")) {
            fail(s, "a symbol's address as a constant, which has 32 bits for it");
            return;
        }
        AsmReg r = asm_find_register(name);
        if (r.cls == ARC_ST && peek(s) == '(') {
            s->p = before;
            r = read_register(s);
        }
        if (r.cls == ARC_SEGMENT && accept(s, ':')) {
            sum.segment = segment_prefix(s, r.reg);
            memory = true;
            continue;
        }
        char next = peek(s);
        if (r.cls != ARC_NONE && !memory && next != '[' && next != '+' && next != '*' && next != '-') {
            register_arg(out, r);
            return;
        }
        s->p = before;
        break;
    }
    if (peek(s) == MARK) {
        const char* before = s->p;
        char modifier = 0;
        const AsmOperand* o = read_mark(s, &modifier);
        if (!o) return;
        if (o->kind == ASM_REG && !memory && peek(s) != '[' && peek(s) != '+') {
            register_arg(out, register_of(s, *o, modifier));
            return;
        }
        // ("call ${0:P}" goes to what the operand is, not to what is stored in it.)
        if (o->kind == ASM_MEM && jump && modifier == 'P' && o->mem.kind == MEM_REF && ref_kind(o->mem.ref) != REF_POOL) {
            out->kind = ARG_SYMBOL;
            out->target = o->mem.ref;
            out->imm = o->mem.disp;
            return;
        }
        s->p = before;
    }
    read_sum(s, &sum, 1, 0);
    if (s->failed) return;
    if (!memory && !sum.brackets && !sum.regs && !sum.has_mem) {
        if (jump || (!sum.has_ref && !sum.has_label)) {
            sum_to_place(sum, out);
            return;
        }
    }
    sum_to_memory(s, sum, out);
}

// ---- writing --------------------------------------------------------------------------------------

bool is_general(const Arg& g) { return g.kind == ARG_REG && (g.cls == ARC_GPR || g.cls == ARC_HIGH); }
bool is_vector_reg(const Arg& g) { return g.kind == ARG_REG && g.cls == ARC_XMM; }
bool is_general_or_memory(const Arg& g) { return is_general(g) || g.kind == ARG_MEM; }
bool is_vector_or_memory(const Arg& g) { return is_vector_reg(g) || g.kind == ARG_MEM; }

Arg digit_arg(u32 digit) {
    Arg g = {};
    g.kind = ARG_REG;
    g.cls = ARC_NONE;
    g.reg = static_cast<Reg>(digit);
    return g;
}

// `op reg, rm` with the prefixes its operands need. `e` has no E_BREG or E_BRM.
void write_op(Parser* s, Enc e, const Arg& reg, const Arg& rm, u32 tail = 0) {
    Asm* a = s->a;
    asm_room(a);
    bool high = false, rex = (e & E_W) != 0;
    const Arg* both[2] = {&reg, &rm};
    for (const Arg* g : both) {
        if (g->kind != ARG_REG) continue;
        high |= g->cls == ARC_HIGH;
        if (g->cls != ARC_NONE && (g->reg & 8)) rex = true;
        if (g->cls == ARC_GPR && g->size == 1 && g->reg >= RSP && g->reg <= RDI) {
            rex = true;
            e |= g == &reg ? E_BREG : E_BRM;
        }
    }
    if (rm.kind == ARG_MEM && rm.mem.kind == MEM_BASE && ((rm.mem.base != NO_REG && (rm.mem.base & 8)) || (rm.mem.index != NO_REG && (rm.mem.index & 8)))) rex = true;
    if (high && rex) fail(s, "ah, bh, ch or dh in an instruction that needs a REX prefix");
    if (rm.kind == ARG_REG) {
        x_rr(a, e, reg.reg, rm.reg);
        return;
    }
    if (rm.mem.kind == MEM_BLOCK && tail) fail(s, "a constant and a label's address in one instruction");
    if (rm.addr32) put8(a, 0x67);
    x_rm(a, e, reg.reg, rm.mem, tail);
}

void write_imm(Asm* a, u32 bytes, i64 value) {
    for (u32 k = 0; k < bytes; k++) put8(a, static_cast<u32>(static_cast<u64>(value) >> (8 * k)));
}

// The operand size: what the suffix says, or the general registers, or memory of a size that is given.
u32 operand_size(Parser* s, u32 suffix, const Arg* args, u32 count) {
    u32 size = suffix;
    for (u32 k = 0; k < count; k++) {
        if (!is_general(args[k]) && (args[k].kind != ARG_MEM || !args[k].size)) continue;
        if (size && size != args[k].size) {
            fail(s, "operands of different sizes");
            return 4;
        }
        size = args[k].size;
    }
    if (!size) fail(s, "operands that do not say their size");
    else if (size > 8) fail(s, "an operand of a size there is not");
    return size ? size : 4;
}

// True when `value` is one an instruction of `size` bytes can hold; brings it to its signed form.
bool fit_imm(u32 size, i64* value) {
    if (size == 8) return *value == static_cast<i32>(*value);
    u32 bits = 8 * size;
    if (*value < -(i64{1} << (bits - 1)) || *value >= i64{1} << bits) return false;
    *value = static_cast<i64>(static_cast<u64>(*value) << (64 - bits)) >> (64 - bits);
    return true;
}

// The form of an opcode for `size` bytes, whose byte form is `code`.
constexpr Enc wide(Enc code, u32 size) { return size == 1 ? code : x_size(code + 1, size); }

void bad_operands(Parser* s) { fail(s, "operands we do not assemble it with"); }

void write_move(Parser* s, u32 suffix, const Arg* args) {
    Asm* a = s->a;
    const Arg &to = args[0], &from = args[1];
    // Segment, control and debug registers.
    for (u32 k = 0; k < 2; k++) {
        const Arg &special = args[k], &other = args[1 - k];
        if (special.kind != ARG_REG || special.cls < ARC_SEGMENT || special.cls > ARC_DEBUG) continue;
        bool segment = special.cls == ARC_SEGMENT;
        if (!is_general_or_memory(other) || (!segment && (other.kind != ARG_REG || other.size != 8))) return bad_operands(s);
        Arg field = digit_arg(special.reg);
        if (segment) write_op(s, (k == 0 ? 0x8E : 0x8C) | (k == 1 && is_general(other) && other.size == 2 ? E_66 : 0) | (k == 1 && is_general(other) && other.size == 8 ? E_W : 0), field, other);
        else write_op(s, E_0F | (special.cls == ARC_CONTROL ? (k == 0 ? 0x22 : 0x20) : (k == 0 ? 0x23 : 0x21)), field, other);
        return;
    }
    u32 size = operand_size(s, suffix, args, 2);
    if (s->failed) return;
    if (from.kind == ARG_IMM && is_general(to)) {
        i64 value = from.imm;
        bool fits = fit_imm(size, &value);
        if (size != 8 && !fits) return fail(s, "a constant that does not fit");
        if (size == 8 && fits) {
            write_op(s, 0xC7 | E_W, digit_arg(0), to);
            write_imm(a, 4, value);
            return;
        }
        asm_room(a);
        bool rex = to.cls == ARC_GPR && ((to.reg & 8) || size == 8 || (size == 1 && to.reg >= RSP));
        if (size == 2) put8(a, 0x66);
        if (rex) put8(a, 0x40u | (size == 8 ? 8 : 0) | (to.reg >> 3));
        put8(a, (size == 1 ? 0xB0u : 0xB8u) | (to.reg & 7u));
        write_imm(a, size, from.imm);
    } else if (from.kind == ARG_IMM && to.kind == ARG_MEM) {
        i64 value = from.imm;
        if (!fit_imm(size, &value)) return fail(s, "a constant that does not fit");
        write_op(s, wide(0xC6, size), digit_arg(0), to, min_of(size, 4u));
        write_imm(a, min_of(size, 4u), value);
    } else if (is_general(from) && is_general_or_memory(to)) {
        write_op(s, wide(0x88, size), from, to);
    } else if (is_general(to) && from.kind == ARG_MEM) {
        write_op(s, wide(0x8A, size), to, from);
    } else {
        bad_operands(s);
    }
}

void write_x87(Parser* s, const Instruction& t, char suffix, const Arg* args, u32 count) {
    Asm* a = s->a;
    const Arg& m = args[0];
    auto in_stack = [](const Arg& g) { return g.kind == ARG_REG && g.cls == ARC_ST; };
    auto two = [&](u32 code) { put8(a, code >> 8); put8(a, code & 0xFF); };
    asm_room(a);
    switch (t.shape) {
        case S_FLOAD: {
            u32 size = suffix == 's' ? 4 : suffix == 'l' ? 8 : suffix == 't' ? 10 : m.size;
            if (count == 1 && in_stack(m)) return two((t.digit == 0 ? 0xD9C0u : t.digit == 2 ? 0xDDD0u : 0xDDD8u) + m.reg);
            if (count != 1 || m.kind != ARG_MEM) return bad_operands(s);
            if (size == 10 && t.digit != 2) return write_op(s, 0xDB, digit_arg(t.digit == 0 ? 5 : 7), m);
            if (size != 4 && size != 8) return fail(s, "operands that do not say their size");
            return write_op(s, size == 4 ? 0xD9 : 0xDD, digit_arg(t.digit), m);
        }
        case S_FINT: {
            u32 size = suffix == 's' ? 2 : suffix == 'l' ? 4 : suffix == 'q' ? 8 : m.size;
            if (count != 1 || m.kind != ARG_MEM) return bad_operands(s);
            if (size == 2 || size == 4) return write_op(s, size == 2 ? 0xDF : 0xDB, digit_arg(t.digit), m);
            if (size != 8 || t.digit == 2) return fail(s, "operands that do not say their size");
            return write_op(s, t.digit == 1 ? 0xDD : 0xDF, digit_arg(t.digit == 0 ? 5 : t.digit == 1 ? 1 : 7), m);
        }
        case S_FARITH: {
            if (count == 1 && m.kind == ARG_MEM) {
                u32 size = suffix == 's' ? 4 : suffix == 'l' ? 8 : m.size;
                if (size != 4 && size != 8) return fail(s, "operands that do not say their size");
                return write_op(s, size == 4 ? 0xD8 : 0xDC, digit_arg(t.digit), m);
            }
            if (count == 1 && in_stack(m)) return two((0xD8C0u | u32{t.digit} << 3) + m.reg);
            if (count != 2 || !in_stack(m) || !in_stack(args[1])) return bad_operands(s);
            if (m.reg == 0) return two((0xD8C0u | u32{t.digit} << 3) + args[1].reg);
            if (args[1].reg != 0 || t.digit == 2 || t.digit == 3) return bad_operands(s);
            // (Where st(i) is the result, the two subtractions and the two divisions have changed places;
            // AT&T's names never followed that.)
            return two((0xDCC0u | (t.digit >= 4 && s->intel ? t.digit ^ 1u : u32{t.digit}) << 3) + m.reg);
        }
        case S_FPOP: {
            u32 i = count == 0 ? 1 : m.reg;
            if (count > 2 || (count > 0 && !in_stack(m)) || (count == 2 && (!in_stack(args[1]) || args[1].reg != 0))) return bad_operands(s);
            return two((0xDEC0u | (t.digit >= 4 && s->intel ? t.digit ^ 1u : u32{t.digit}) << 3) + i);
        }
        case S_FREG: {
            if (count > 2 || (count > 0 && !in_stack(args[count - 1])) || (count == 2 && (!in_stack(m) || m.reg != 0))) return bad_operands(s);
            return two(t.code + (count == 0 ? 1 : args[count - 1].reg));
        }
        default:  // S_FNSTSW
            if (count == 1 && is_general(m) && m.reg == RAX && m.size == 2) return two(0xDFE0);
            if (count != 1 || m.kind != ARG_MEM) return bad_operands(s);
            return write_op(s, 0xDD, digit_arg(7), m);
    }
}

// `suffix`: the letter AT&T's name ended in, that the table's does not; or 0. The operands are in Intel's order.
void write_instruction(Parser* s, const Instruction& t, char suffix, const Arg* args, u32 count) {
    Asm* a = s->a;
    const Arg &x = args[0], &y = args[1], &z = args[2];
    u32 letter = suffix == 'b' ? 1 : suffix == 'w' ? 2 : suffix == 'l' ? 4 : suffix == 'q' ? 8 : 0;
    asm_room(a);
    if (t.flags & F_WAIT) put8(a, 0x9B);
    if (t.shape >= S_FLOAD) return write_x87(s, t, suffix, args, count);
    if (letter == 0 && suffix) return bad_operands(s);
    auto byte_imm = [&](const Arg& g) {
        if (g.kind != ARG_IMM || g.imm < -128 || g.imm > 255) bad_operands(s);
        return static_cast<u32>(g.imm);
    };
    Enc special = t.code;
    switch (t.shape) {
        case S_BYTES:
            if (count) return bad_operands(s);
            for (u32 k = 4, some = 0; k-- > 0;) {
                u32 byte = t.code >> (8 * k) & 0xFF;
                some |= byte;
                if (some) put8(a, byte);
            }
            return;
        case S_ALU: {
            if (count != 2) return bad_operands(s);
            u32 size = operand_size(s, letter, args, 2);
            if (y.kind == ARG_IMM && is_general_or_memory(x)) {
                i64 value = y.imm;
                if (!fit_imm(size, &value)) return fail(s, "a constant that does not fit");
                bool small = size > 1 && value == static_cast<i8>(value);
                write_op(s, small ? x_size(0x83, size) : wide(0x80, size), digit_arg(t.digit), x, small ? 1 : min_of(size, 4u));
                return write_imm(a, small ? 1 : min_of(size, 4u), value);
            }
            if (is_general(y) && is_general_or_memory(x)) return write_op(s, wide(t.digit * 8u, size), y, x);
            if (is_general(x) && y.kind == ARG_MEM) return write_op(s, wide(t.digit * 8u + 2, size), x, y);
            return bad_operands(s);
        }
        case S_TEST: {
            if (count != 2) return bad_operands(s);
            u32 size = operand_size(s, letter, args, 2);
            if (y.kind == ARG_IMM && is_general_or_memory(x)) {
                i64 value = y.imm;
                if (!fit_imm(size, &value)) return fail(s, "a constant that does not fit");
                write_op(s, wide(0xF6, size), digit_arg(0), x, min_of(size, 4u));
                return write_imm(a, min_of(size, 4u), value);
            }
            if (is_general(y) && is_general_or_memory(x)) return write_op(s, wide(0x84, size), y, x);
            if (is_general(x) && y.kind == ARG_MEM) return write_op(s, wide(0x84, size), x, y);
            return bad_operands(s);
        }
        case S_MOVQ:
            if (count != 2) return bad_operands(s);
            if (is_vector_reg(x) || is_vector_reg(y)) {
                if (is_vector_reg(x) && is_general(y)) return write_op(s, X_MOVD_TO_XMM | E_W, x, y);
                if (is_vector_reg(y) && is_general(x)) return write_op(s, X_MOVD_FROM_XMM | E_W, y, x);
                if (is_vector_reg(x) && is_vector_or_memory(y)) return write_op(s, X_MOVQ, x, y);
                if (is_vector_reg(y) && x.kind == ARG_MEM) return write_op(s, X_MOVQ_ST, y, x);
                return bad_operands(s);
            }
            return write_move(s, 8, args);
        case S_MOV:
            if (count != 2) return bad_operands(s);
            return write_move(s, letter, args);
        case S_MOVABS:
            if (count != 2 || !is_general(x) || x.size != 8 || y.kind != ARG_IMM) return bad_operands(s);
            put8(a, 0x48u | (x.reg >> 3));
            put8(a, 0xB8u | (x.reg & 7u));
            return write_imm(a, 8, y.imm);
        case S_XCHG: {
            if (count != 2) return bad_operands(s);
            u32 size = operand_size(s, letter, args, 2);
            if (is_general(y) && is_general_or_memory(x)) return write_op(s, wide(0x86, size), y, x);
            if (is_general(x) && y.kind == ARG_MEM) return write_op(s, wide(0x86, size), x, y);
            return bad_operands(s);
        }
        case S_RM_R: {
            if (count != 2) return bad_operands(s);
            u32 size = operand_size(s, letter, args, 2);
            if (t.digit == 2 && size >= 2 && is_general(x) && y.kind == ARG_MEM) return write_op(s, x_size(t.code, size), x, y);  // (movbe)
            if (!is_general(y) || !is_general_or_memory(x) || (t.digit && (x.kind != ARG_MEM || size < (t.digit == 1 ? 4u : 2u)))) return bad_operands(s);
            return write_op(s, t.digit == 1 ? x_size(t.code, size) : wide(t.code, size), y, x);
        }
        case S_M:
            if (count != 1 || x.kind != ARG_MEM) return bad_operands(s);
            return write_op(s, t.code | (t.flags & F_SIZED ? E_W : 0), digit_arg(t.digit), x);
        case S_ONE:
            if (count != 1 || !is_general_or_memory(x)) return bad_operands(s);
            return write_op(s, wide(t.code, operand_size(s, letter, args, 1)), digit_arg(t.digit), x);
        case S_IMUL: {
            if (count == 1 && is_general_or_memory(x)) return write_op(s, wide(0xF6, operand_size(s, letter, args, 1)), digit_arg(5), x);
            u32 size = operand_size(s, letter, args, count);
            if (count < 2 || size == 1 || !is_general(x)) return bad_operands(s);
            const Arg& last = args[count - 1];
            if (last.kind == ARG_IMM) {
                const Arg& from = count == 3 ? y : x;
                i64 value = last.imm;
                if (!is_general_or_memory(from)) return bad_operands(s);
                if (!fit_imm(size, &value)) return fail(s, "a constant that does not fit");
                u32 bytes = value == static_cast<i8>(value) ? 1 : min_of(size, 4u);
                write_op(s, x_size(bytes == 1 ? 0x6B : 0x69, size), x, from, bytes);
                return write_imm(a, bytes, value);
            }
            if (count != 2 || !is_general_or_memory(y)) return bad_operands(s);
            return write_op(s, x_size(X_IMUL, size), x, y);
        }
        case S_SHIFT: {
            if (count < 1 || count > 2 || !is_general_or_memory(x)) return bad_operands(s);
            u32 size = operand_size(s, letter, args, 1);
            if (count == 1 || (y.kind == ARG_IMM && y.imm == 1)) return write_op(s, wide(0xD0, size), digit_arg(t.digit), x);
            if (y.kind == ARG_IMM) {
                u32 by = byte_imm(y);
                write_op(s, wide(0xC0, size), digit_arg(t.digit), x, 1);
                return write_imm(a, 1, by);
            }
            if (!is_general(y) || y.reg != RCX || y.size != 1) return bad_operands(s);
            return write_op(s, wide(0xD2, size), digit_arg(t.digit), x);
        }
        case S_DOUBLE: {
            if (count != 3 || !is_general(y) || !is_general_or_memory(x)) return bad_operands(s);
            u32 size = operand_size(s, letter, args, 2);
            if (size == 1) return bad_operands(s);
            if (z.kind == ARG_IMM) {
                u32 by = byte_imm(z);
                write_op(s, x_size(t.code, size), y, x, 1);
                return write_imm(a, 1, by);
            }
            if (!is_general(z) || z.reg != RCX || z.size != 1) return bad_operands(s);
            return write_op(s, x_size(t.code + 1, size), y, x);
        }
        case S_BIT: {
            if (count != 2 || !is_general_or_memory(x)) return bad_operands(s);
            u32 size = operand_size(s, letter, args, 2);
            if (size == 1) return bad_operands(s);
            if (y.kind == ARG_IMM) {
                u32 bit = byte_imm(y);
                write_op(s, x_size(E_0F | 0xBA, size), digit_arg(t.digit), x, 1);
                return write_imm(a, 1, bit);
            }
            if (!is_general(y)) return bad_operands(s);
            return write_op(s, x_size(E_0F | (0x83u + t.digit * 8u), size), y, x);
        }
        case S_R_RM: {
            u32 size = operand_size(s, letter, args, count);
            if (size == 1 || count < 1 || !is_general(x)) return bad_operands(s);
            if (t.digit) {  // (one operand: rdrand, rdseed)
                if (count != 1) return bad_operands(s);
                return write_op(s, x_size(t.code, size), digit_arg(t.digit), x);
            }
            if (count != 2 || !is_general_or_memory(y)) return bad_operands(s);
            if (size == 2 && (t.code & E_PREFIX)) put8(a, 0x66);
            return write_op(s, size == 8 ? t.code | E_W : size == 2 && !(t.code & E_PREFIX) ? t.code | E_66 : t.code, x, y);
        }
        case S_CRC: {
            if (count != 2 || !is_general(x) || x.size < 4 || !is_general_or_memory(y)) return bad_operands(s);
            u32 size = operand_size(s, letter, args + 1, 1);
            if (size == 2) put8(a, 0x66);
            return write_op(s, E_F2 | E_0F38 | (size == 1 ? 0xF0 : 0xF1) | (x.size == 8 ? E_W : 0), x, y);
        }
        case S_EXTEND: {
            if (count != 2 || !is_general(x) || !is_general_or_memory(y)) return bad_operands(s);
            if (y.size != 1 && y.size != 2) return y.size ? bad_operands(s) : fail(s, "operands that do not say their size");
            if (x.size <= y.size) return bad_operands(s);
            return write_op(s, x_size(t.code + (y.size == 2), x.size), x, y);
        }
        case S_MOVSXD:
            if (count != 2 || !is_general(x) || x.size != 8 || !is_general_or_memory(y) || (y.size && y.size != 4)) return bad_operands(s);
            return write_op(s, X_MOVSXD, x, y);
        case S_LEA: {
            if (count != 2 || !is_general(x) || y.kind != ARG_MEM) return bad_operands(s);
            u32 size = operand_size(s, letter, args, 1);
            if (size == 1) return bad_operands(s);
            return write_op(s, x_size(0x8D, size), x, y);
        }
        case S_BSWAP:
            if (count != 1 || !is_general(x) || operand_size(s, letter, args, 1) < 4) return bad_operands(s);
            return bswap_r(a, x.size, x.reg);
        case S_PUSH: case S_POP: {
            bool push = t.shape == S_PUSH;
            if (count != 1) return bad_operands(s);
            if (x.kind == ARG_REG && x.cls == ARC_SEGMENT && x.reg >= 4) {
                put8(a, 0x0F);
                return put8(a, (push ? 0xA0u : 0xA1u) + (x.reg == 5 ? 8 : 0));
            }
            if (push && x.kind == ARG_IMM) {
                if (x.imm != static_cast<i32>(x.imm)) return fail(s, "a constant that does not fit");
                bool small = x.imm == static_cast<i8>(x.imm);
                put8(a, small ? 0x6A : 0x68);
                return write_imm(a, small ? 1 : 4, x.imm);
            }
            if (!is_general_or_memory(x)) return bad_operands(s);
            u32 size = x.kind == ARG_MEM && !letter && !x.size ? 8 : operand_size(s, letter, args, 1);
            if (size != 8 && size != 2) return bad_operands(s);
            if (x.kind == ARG_MEM) return write_op(s, (push ? 0xFF : 0x8F) | (size == 2 ? E_66 : 0), digit_arg(push ? 6 : 0), x);
            if (size == 2) put8(a, 0x66);
            return push ? push_r(a, x.reg) : pop_r(a, x.reg);
        }
        case S_JUMP:
            if (count != 1) return bad_operands(s);
            if (x.kind == ARG_LABEL) {
                if (t.digit == 4) return jmp_to(a, x.target);
                put8(a, 0xE8);
                a->fixups.push(Fixup{asm_at(a), x.target});
                return put32(a, 0);
            }
            if (x.kind == ARG_SYMBOL) {
                put8(a, t.digit == 4 ? 0xE9 : 0xE8);
                a->relocs.push(CodeReloc{asm_at(a), x.target, static_cast<i32>(x.imm), CR_REL32, {}});
                return put32(a, 0);
            }
            if (!is_general_or_memory(x) || (x.size && x.size != 8)) return bad_operands(s);
            return write_op(s, 0xFF, digit_arg(t.digit), x);
        case S_LOOP:
            // The distance has one byte, which the label may not be within: so over a jump that is not
            // taken when it falls through.
            if (count != 1 || x.kind != ARG_LABEL) return bad_operands(s);
            if (t.code > 0xFF) put8(a, t.code >> 8);
            put8(a, t.code & 0xFF);
            put8(a, 2);
            put8(a, 0xEB);
            put8(a, 5);
            return jmp_to(a, x.target);
        case S_INT:
            if (count != 1) return bad_operands(s);
            if (byte_imm(x) == 3) return put8(a, 0xCC);
            put8(a, 0xCD);
            return put8(a, byte_imm(x));
        case S_RET:
            if (count == 0) return put8(a, 0xC3);
            if (count != 1 || x.kind != ARG_IMM || x.imm < 0 || x.imm > 0xFFFF) return bad_operands(s);
            put8(a, 0xC2);
            return write_imm(a, 2, x.imm);
        case S_IN: case S_OUT: {
            bool in = t.shape == S_IN;
            const Arg &data = in ? x : y, &port = in ? y : x;
            if (count != 2 || !is_general(data) || data.reg != RAX || data.size == 8 || (letter && letter != data.size)) return bad_operands(s);
            bool constant = port.kind == ARG_IMM;
            if (!constant && (!is_general(port) || port.reg != RDX || port.size != 2)) return bad_operands(s);
            if (data.size == 2) put8(a, 0x66);
            put8(a, (constant ? 0xE4u : 0xECu) + (in ? 0 : 2) + (data.size > 1));
            if (constant) put8(a, byte_imm(port));
            return;
        }
        case S_R64: case S_R32: {
            u32 size = t.shape == S_R64 ? 8 : 4;
            if (count != 1 || !is_general(x) || x.size != size) return bad_operands(s);
            return write_op(s, t.code | (size == 8 && t.digit < 4 ? E_W : 0), digit_arg(t.digit), x);
        }
        case S_X_XM: case S_X_X: case S_X_LOAD:
            if (count != 2 || !is_vector_reg(x) || !is_vector_or_memory(y) || (t.shape == S_X_X && y.kind == ARG_MEM) || (t.shape == S_X_LOAD && y.kind == ARG_REG)) return bad_operands(s);
            return write_op(s, t.code, x, y);
        case S_X_XM_I: {
            if (count != 3 || !is_vector_reg(x) || !is_vector_or_memory(y)) return bad_operands(s);
            u32 imm = byte_imm(z);
            write_op(s, t.code, x, y, 1);
            return put8(a, imm);
        }
        case S_X_MOVE: case S_X_HALF:
            if (count != 2) return bad_operands(s);
            if (is_vector_reg(x) && is_vector_or_memory(y) && (t.shape == S_X_MOVE || y.kind == ARG_MEM)) return write_op(s, t.code, x, y);
            if (is_vector_reg(y) && x.kind == ARG_MEM) return write_op(s, (t.code & ~0xFFu) | t.digit, y, x);
            return bad_operands(s);
        case S_X_STORE:
            if (count != 2 || x.kind != ARG_MEM || !is_vector_reg(y)) return bad_operands(s);
            return write_op(s, t.code, y, x);
        case S_X_RM: {
            if (count != 2 || !is_vector_reg(x) || !is_general_or_memory(y)) return bad_operands(s);
            u32 size = operand_size(s, letter, args + 1, 1);
            if (size < 4) return bad_operands(s);
            return write_op(s, x_size(t.code, size), x, y);
        }
        case S_R_XM: case S_R_X:
            if (count != 2 || !is_general(x) || x.size < 4 || !is_vector_or_memory(y) || (t.shape == S_R_X && y.kind == ARG_MEM)) return bad_operands(s);
            if (letter && letter != x.size) return bad_operands(s);
            return write_op(s, t.shape == S_R_X ? t.code : x_size(t.code, x.size), x, y);
        case S_MOVD: {
            if (count != 2) return bad_operands(s);
            bool load = is_vector_reg(x);
            const Arg &vector = load ? x : y, &other = load ? y : x;
            if (!is_vector_reg(vector) || !is_general_or_memory(other) || (is_general(other) && other.size < 4)) return bad_operands(s);
            return write_op(s, (load ? X_MOVD_TO_XMM : X_MOVD_FROM_XMM) | (is_general(other) && other.size == 8 ? E_W : 0), vector, other);
        }
        case S_X_RM_I: case S_RM_X_I: {
            bool insert = t.shape == S_X_RM_I;
            const Arg &vector = insert ? x : y;
            Arg other = insert ? y : x;
            if (count != 3 || !is_vector_reg(vector) || !is_general_or_memory(other)) return bad_operands(s);
            u32 imm = byte_imm(z);
            if (is_general(other)) {
                // (A byte or a word is named by the whole register it is at the bottom of.)
                if ((t.digit == 8) != (other.size == 8) && t.digit >= 4) return bad_operands(s);
                if (other.size < 4) return bad_operands(s);
                other.size = 4;
                if (!insert && t.digit == 2) {
                    write_op(s, X_PEXTRW, other, vector, 1);
                    return put8(a, imm);
                }
            }
            write_op(s, special, vector, other, 1);
            return put8(a, imm);
        }
        case S_X_SHIFT: case S_X_SHIFT_I:
            if (count != 2 || !is_vector_reg(x)) return bad_operands(s);
            if (y.kind == ARG_IMM) return x_vshift(a, static_cast<VShift>(0x7100 + (u32{t.digit} >> 4 << 8) + (t.digit & 15u)), x.reg, static_cast<u8>(byte_imm(y)));
            if (t.shape == S_X_SHIFT_I || !is_vector_or_memory(y)) return bad_operands(s);
            return write_op(s, t.code, x, y);
        case S_X_BLEND:
            if (count < 2 || count > 3 || !is_vector_reg(x) || !is_vector_or_memory(y) || (count == 3 && (!is_vector_reg(z) || z.reg != XMM0))) return bad_operands(s);
            return write_op(s, t.code, x, y);
        default: return bad_operands(s);
    }
}

// Instructions named by a condition, and AT&T's names of two sizes. False: `name` is not one.
bool write_named(Parser* s, Str name, const Arg* args, u32 count) {
    auto starts = [&](const char* text) {
        u64 n = strlen(text);
        return name.len > n && same_name(Str{name.data, n}, text);
    };
    auto after = [&](u64 n) { return Str{name.data + n, name.len - n}; };
    Cond cc = CC_O;
    if (starts("j") && asm_find_condition(after(1), &cc)) {
        if (count != 1 || (args[0].kind != ARG_LABEL && args[0].kind != ARG_SYMBOL)) {
            bad_operands(s);
        } else if (args[0].kind == ARG_LABEL) {
            jcc_to(s->a, cc, args[0].target);
        } else {
            asm_room(s->a);
            put8(s->a, 0x0F);
            put8(s->a, 0x80u | cc);
            s->a->relocs.push(CodeReloc{asm_at(s->a), args[0].target, static_cast<i32>(args[0].imm), CR_REL32, {}});
            put32(s->a, 0);
        }
        return true;
    }
    if (starts("set")) {
        Str rest = after(3);
        if (!asm_find_condition(rest, &cc) && (s->intel || lower(rest.data[rest.len - 1]) != 'b' || !asm_find_condition(Str{rest.data, rest.len - 1}, &cc))) return false;
        if (count != 1 || !is_general_or_memory(args[0]) || args[0].size > 1) bad_operands(s);
        else write_op(s, E_0F | (0x90u + cc), digit_arg(0), args[0]);
        return true;
    }
    if (starts("cmov")) {
        Str rest = after(4);
        u32 letter = 0;
        if (!asm_find_condition(rest, &cc)) {
            char last = lower(rest.data[rest.len - 1]);
            letter = last == 'w' ? 2 : last == 'l' ? 4 : last == 'q' ? 8 : 0;
            if (s->intel || !letter || !asm_find_condition(Str{rest.data, rest.len - 1}, &cc)) return false;
        }
        u32 size = operand_size(s, letter, args, count);
        if (count != 2 || size == 1 || !is_general(args[0]) || !is_general_or_memory(args[1])) bad_operands(s);
        else write_op(s, x_size(X_CMOV + cc, size), args[0], args[1]);
        return true;
    }
    if (!s->intel && name.len == 6 && (starts("movz") || starts("movs"))) {
        // movzbl and the like.
        auto size_of = [](char c) { c = lower(c); return c == 'b' ? 1u : c == 'w' ? 2u : c == 'l' ? 4u : c == 'q' ? 8u : 0u; };
        u32 from = size_of(name.data[4]), to = size_of(name.data[5]);
        if (!from || from > 2 || to <= from) return false;
        if (count != 2 || !is_general(args[0]) || args[0].size != to || !is_general_or_memory(args[1]) || (is_general(args[1]) && args[1].size != from)) bad_operands(s);
        else write_op(s, x_size(E_0F | ((lower(name.data[3]) == 'z' ? 0xB6u : 0xBEu) + (from == 2)), to), args[0], args[1]);
        return true;
    }
    if (starts("cmp") && name.len >= 7) {
        // cmpeqps and the like.
        static constexpr const char* predicates[] = {"eq", "lt", "le", "unord", "neq", "nlt", "nle", "ord"};
        Str rest = after(3), width = after(name.len - 2);
        Enc prefix = same_name(width, "ps") ? 0 : same_name(width, "pd") ? E_66 : same_name(width, "ss") ? E_F3 : same_name(width, "sd") ? E_F2 : 1;
        for (u32 k = 0; k < 8 && prefix != 1; k++) {
            if (!same_name(Str{rest.data, rest.len - 2}, predicates[k])) continue;
            if (count != 2 || !is_vector_reg(args[0]) || !is_vector_or_memory(args[1])) {
                bad_operands(s);
            } else {
                write_op(s, X_CMPPS | prefix, args[0], args[1], 1);
                put8(s->a, k);
            }
            return true;
        }
    }
    return false;
}

// ---- statements -----------------------------------------------------------------------------------

void read_directive(Parser* s, Str name) {
    Asm* a = s->a;
    static constexpr struct { const char* name; u8 bytes; } data[] = {{".byte", 1}, {".word", 2}, {".short", 2}, {".value", 2}, {".hword", 2}, {".2byte", 2}, {".long", 4}, {".int", 4}, {".4byte", 4}, {".quad", 8}, {".8byte", 8}};
    for (const auto& d : data) {
        if (!same_name(name, d.name)) continue;
        do {
            Sum sum = {};
            sum.base = sum.index = NO_REG;
            read_sum(s, &sum, 1, 0);
            if (sum.has_ref || sum.has_label || sum.has_mem || sum.regs) fail(s, "data that is not a number");
            asm_room(a);
            write_imm(a, d.bytes, sum.imm);
        } while (!s->failed && accept(s, ','));
        return;
    }
    if (same_name(name, ".zero") || same_name(name, ".skip") || same_name(name, ".space")) {
        i64 n = 0;
        if (!is_digit(peek(s)) || !read_number(s, &n)) return fail(s, "data that is not a number");
        for (i64 k = 0; k < n; k++) {
            asm_room(a);
            put8(a, 0);
        }
        return;
    }
    if (same_name(name, ".align") || same_name(name, ".balign") || same_name(name, ".p2align") || same_name(name, ".even")) {
        // Where the code will be is only known when the prologue is, and nothing but speed depends on it.
        while (!at_end_of_statement(s)) s->p++;
        return;
    }
    if (same_name(name, ".att_syntax") || same_name(name, ".intel_syntax")) {
        s->intel = lower(name.data[1]) == 'i';
        if (is_name(peek(s))) read_name(s);
        return;
    }
    fail(s, "a directive we do not know");
}

void read_statement(Parser* s) {
    static constexpr struct { const char* name; u8 byte; } prefixes[] = {
        {"lock", 0xF0}, {"rep", 0xF3}, {"repe", 0xF3}, {"repz", 0xF3}, {"repne", 0xF2}, {"repnz", 0xF2}, {"data16", 0x66}, {"addr32", 0x67}, {"xacquire", 0xF2}, {"xrelease", 0xF3}, {"notrack", 0x3E}};
    for (;;) {
        if (at_end_of_statement(s)) return;
        char c = *s->p;
        s->word = Str{s->p, 1};
        if (!is_name(c) || c == '$') return fail(s, "not an instruction");
        Str name = read_name(s);
        s->word = name;
        if (s->p < s->end && *s->p == ':') {
            s->p++;
            bind_label(s, name);
            continue;
        }
        if (c == '.') return read_directive(s, name);
        bool prefix = false;
        for (const auto& p : prefixes) {
            if (!same_name(name, p.name)) continue;
            asm_room(s->a);
            put8(s->a, p.byte);
            prefix = true;
        }
        if (prefix) continue;
        bool jump = lower(c) == 'j' || same_name(name, "call") || same_name(name, "callq") || (name.len >= 4 && same_name(Str{name.data, 4}, "loop"));
        Arg args[4] = {};
        u32 count = 0;
        while (!at_end_of_statement(s)) {
            if (count == 4) return fail(s, "more operands than any instruction we know has");
            if (s->intel) read_intel_operand(s, &args[count], jump);
            else read_att_operand(s, &args[count], jump);
            if (s->failed) return;
            count++;
            if (!accept(s, ',')) break;
        }
        if (!at_end_of_statement(s)) return fail(s, "something after its operands");
        if (!s->intel) {
            for (u32 k = 0; k < count / 2; k++) {
                Arg t = args[k];
                args[k] = args[count - 1 - k];
                args[count - 1 - k] = t;
            }
        }
        const Instruction* t = find_instruction(name, s->intel, count != 0);
        char suffix = 0;
        if (!t) {
            if (write_named(s, name, args, count)) return;
            if (!s->intel && name.len > 1) {
                suffix = lower(name.data[name.len - 1]);
                u64 len = name.len - 1;
                // (fildll is fildq.)
                if (name.len > 5 && same_name(Str{name.data, 3}, "fil") && suffix == 'l' && lower(name.data[len - 1]) == 'l') {
                    len--;
                    suffix = 'q';
                }
                if (name.len > 6 && same_name(Str{name.data, 4}, "fist") && suffix == 'l' && lower(name.data[len - 1]) == 'l') {
                    len--;
                    suffix = 'q';
                }
                t = find_instruction(Str{name.data, len}, false, count != 0);
                if (t && !(t->flags & F_SUFFIX)) t = nullptr;
            }
            if (!t) return fail(s, "an instruction we do not know");
        }
        return write_instruction(s, *t, suffix, args, count);
    }
}

// The text with its "$" sequences replaced, operands by marks (see the top of the file).
Str expand(Parser* s) {
    Str text = s->in->text;
    char* out = push_array<char>(s->in->scratch, 3 * text.len + 16);
    u64 n = 0;
    i32 variant = -1;  // inside "$( $| $)": which alternative
    i32 wanted = s->in->intel ? 1 : 0;
    auto put = [&](char c) {
        if (variant == -1 || variant == wanted) out[n++] = c;
    };
    auto bad = [&]() {
        s->word = text;
        fail(s, "an operand written in a way we do not read");
    };
    auto number_at = [&](u64* at) {
        u32 v = 0;
        for (; *at < text.len && is_digit(text.data[*at]); ++*at) v = min_of(v * 10 + static_cast<u32>(text.data[*at] - '0'), 255u);
        return v;
    };
    for (u64 i = 0; i < text.len && !s->failed;) {
        char c = text.data[i++];
        if (c != '$') {
            put(c == '\0' || c == MARK ? ' ' : c);
            continue;
        }
        if (i == text.len) {
            bad();
            break;
        }
        c = text.data[i++];
        u32 number = 0;
        char modifier = 0;
        if (c == '$') {
            // (Intel's constants have no "$" before them.)
            if (!s->in->intel) put('$');
            continue;
        } else if (c == '(') {
            if (variant != -1) bad();
            variant = 0;
            continue;
        } else if (c == '|') {
            if (variant == -1) put('|');
            else variant++;
            continue;
        } else if (c == ')') {
            if (variant == -1) put('}');
            variant = -1;
            continue;
        } else if (c == '{' && i < text.len && text.data[i] == ':') {
            // (The labels of one piece of assembly are its own, so its number says nothing.)
            bool uid = text.len - i > 5 && memcmp(text.data + i, ":uid}", 5) == 0;
            while (i < text.len && text.data[i] != '}') i++;
            i++;
            if (uid) put('0');
            continue;
        } else if (c == '{' && i < text.len && is_digit(text.data[i])) {
            number = number_at(&i);
            if (i + 1 < text.len && text.data[i] == ':') {
                modifier = text.data[i + 1];
                i += 2;
            }
            if (i >= text.len || text.data[i] != '}') bad();
            i++;
        } else if (is_digit(c)) {
            i--;
            number = number_at(&i);
        } else {
            bad();
            break;
        }
        if (modifier == 'z') {
            u32 size = number < s->in->operands.count ? s->in->operands[number].size : 0;
            put(size == 1 ? 'b' : size == 2 ? 'w' : size == 4 ? 'l' : 'q');
            continue;
        }
        put(MARK);
        put(static_cast<char>(number));
        put(modifier);
    }
    return Str{out, n};
}

}  // namespace

AsmReg asm_find_register(Str name) {
    static constexpr const char* old[8] = {"ax", "cx", "dx", "bx", "sp", "bp", "si", "di"};
    static constexpr const char* bytes[8] = {"al", "cl", "dl", "bl", "ah", "ch", "dh", "bh"};
    static constexpr const char* low[4] = {"spl", "bpl", "sil", "dil"};
    static constexpr const char* segments[6] = {"es", "cs", "ss", "ds", "fs", "gs"};
    AsmReg r = {};
    char text[8] = {};
    if (name.len < 2 || name.len > 6) return r;
    for (u64 k = 0; k < name.len; k++) text[k] = lower(name.data[k]);
    auto is = [&](const char* with) { return strcmp(text, with) == 0; };
    auto number = [&](u64 from, u64 to, u32* out) {
        if (from >= to || to - from > 2 || (text[from] == '0' && to - from > 1)) return false;
        *out = 0;
        for (u64 k = from; k < to; k++) {
            if (!is_digit(text[k])) return false;
            *out = *out * 10 + static_cast<u32>(text[k] - '0');
        }
        return true;
    };
    auto made = [&](u8 cls, u32 size, u32 reg) { return AsmReg{cls, static_cast<u8>(size), static_cast<Reg>(reg)}; };
    for (u32 k = 0; k < 8; k++) {
        if (is(old[k])) return made(ARC_GPR, 2, k);
        if (name.len == 3 && (text[0] == 'e' || text[0] == 'r') && strcmp(text + 1, old[k]) == 0) return made(ARC_GPR, text[0] == 'e' ? 4 : 8, k);
        if (is(bytes[k])) return made(k < 4 ? ARC_GPR : ARC_HIGH, 1, k);
        if (k < 4 && is(low[k])) return made(ARC_GPR, 1, k + 4);
        if (k < 6 && is(segments[k])) return made(ARC_SEGMENT, 2, k);
    }
    u32 n = 0;
    if (text[0] == 'r') {
        if (is("rip")) return made(ARC_IP, 8, 0);
        char last = text[name.len - 1];
        u32 size = last == 'b' ? 1 : last == 'w' ? 2 : last == 'd' ? 4 : 8;
        if (number(1, size == 8 ? name.len : name.len - 1, &n) && n >= 8 && n < 16) return made(ARC_GPR, size, n);
        return r;
    }
    if (strncmp(text, "xmm", 3) == 0 && number(3, name.len, &n) && n < 16) return made(ARC_XMM, 16, XMM0 + n);
    if (is("st")) return made(ARC_ST, 10, 0);
    if (strncmp(text, "st(", 3) == 0 && name.len == 5 && text[4] == ')' && text[3] >= '0' && text[3] <= '7') return made(ARC_ST, 10, static_cast<u32>(text[3] - '0'));
    if (text[0] == 'c' && text[1] == 'r' && number(2, name.len, &n) && n < 16) return made(ARC_CONTROL, 8, n);
    if (text[0] == 'd' && text[1] == 'r' && number(2, name.len, &n) && n < 16) return made(ARC_DEBUG, 8, n);
    return r;
}

bool asm_find_condition(Str name, Cond* out) {
    for (const Condition& c : CONDITIONS) {
        if (!same_name(name, c.name)) continue;
        *out = c.cc;
        return true;
    }
    return false;
}

bool assemble(Asm* a, const AsmText& in, char* error, u32 error_size) {
    Parser s = {};
    s.a = a;
    s.in = &in;
    s.intel = in.intel;
    s.error = error;
    s.error_size = error_size;
    s.labels.init(in.scratch);
    Str text = expand(&s);
    s.p = text.data;
    s.end = text.data + text.len;
    while (s.p < s.end && !s.failed) {
        read_statement(&s);
        if (s.failed) break;
        // Past what ends it: a comment goes to the end of the line.
        if (at_end_of_statement(&s) && s.p < s.end && *s.p != ';') {
            while (s.p < s.end && *s.p != '\n') s.p++;
        }
        if (s.p < s.end) s.p++;
    }
    for (const NamedLabel& l : s.labels) {
        if (!l.bound) {
            s.word = l.name;
            fail(&s, "a label that is not in the assembly");
        }
    }
    return !s.failed;
}

}  // namespace uc::be
