// The reader: see ir_read.h.
//
// One pass over the text, character by character: there is no token stream. A top-level line is
// dispatched on its first character, an instruction on its opcode word, found in one probe of a
// table built at compile time. Names of a function's values and blocks live in one hash table that
// is emptied between functions by bumping a generation number. A name used before it is defined
// (a branch forward, a phi) leaves a chain threaded through the very slots that will hold it, and
// the definition walks the chain: no second pass and no side list.
#include "backend/ir_read.h"

#include "backend/metadata.h"
#include "base/hash.h"
#include "base/thread_arenas.h"

#include <algorithm>
#include <cstdio>
#include <cstdlib>

namespace uc::be {

namespace {

// ---- keywords -------------------------------------------------------------------------------------

enum KwCat : u8 { KC_OP = 1, KC_FLAG, KC_PRED, KC_ORDER, KC_RMW, KC_PATTR, KC_FATTR, KC_LINK, KC_VIS, KC_DLL, KC_CCONV, KC_CONST, KC_TLS };

// Opcode words that are not instructions of ours.
enum : u16 { KOP_TAIL = 200, KOP_MUSTTAIL, KOP_NOTAIL, KOP_ADDRSPACECAST, KOP_UNSUPPORTED };
enum : u16 { KF_NUW = 1, KF_NSW, KF_EXACT, KF_DISJOINT, KF_NNEG, KF_SAMESIGN, KF_FAST, KF_NNAN, KF_NINF, KF_NSZ, KF_ARCP, KF_CONTRACT, KF_AFN, KF_REASSOC, KF_INBOUNDS, KF_NUSW };
// Parameter attributes by what follows the word.
enum : u16 { PF_PLAIN = 0, PF_TYPE, PF_PARENS, PF_ALIGN };
enum : u16 { KK_TRUE = 1, KK_FALSE, KK_NULL, KK_UNDEF, KK_POISON, KK_ZERO, KK_NONE, KK_GEP, KK_PTRTOINT, KK_INTTOPTR, KK_BITCAST, KK_TRUNC, KK_ADD, KK_SUB, KK_XOR,
              KK_BLOCKADDRESS, KK_SPLAT, KK_ASM, KK_ADDRSPACECAST, KK_SAME, KK_OTHER_EXPR };

struct KwDef {
    const char* text;
    u8 cat;
    u16 id;
    u32 aux;
};

constexpr KwDef KEYWORDS[] = {
    {"add", KC_OP, OP_ADD, 0}, {"sub", KC_OP, OP_SUB, 0}, {"mul", KC_OP, OP_MUL, 0}, {"udiv", KC_OP, OP_UDIV, 0}, {"sdiv", KC_OP, OP_SDIV, 0},
    {"urem", KC_OP, OP_UREM, 0}, {"srem", KC_OP, OP_SREM, 0}, {"shl", KC_OP, OP_SHL, 0}, {"lshr", KC_OP, OP_LSHR, 0}, {"ashr", KC_OP, OP_ASHR, 0},
    {"and", KC_OP, OP_AND, 0}, {"or", KC_OP, OP_OR, 0}, {"xor", KC_OP, OP_XOR, 0}, {"fadd", KC_OP, OP_FADD, 0}, {"fsub", KC_OP, OP_FSUB, 0},
    {"fmul", KC_OP, OP_FMUL, 0}, {"fdiv", KC_OP, OP_FDIV, 0}, {"frem", KC_OP, OP_FREM, 0}, {"fneg", KC_OP, OP_FNEG, 0}, {"freeze", KC_OP, OP_FREEZE, 0},
    {"icmp", KC_OP, OP_ICMP, 0}, {"fcmp", KC_OP, OP_FCMP, 0}, {"trunc", KC_OP, OP_TRUNC, 0}, {"zext", KC_OP, OP_ZEXT, 0}, {"sext", KC_OP, OP_SEXT, 0},
    {"fptrunc", KC_OP, OP_FPTRUNC, 0}, {"fpext", KC_OP, OP_FPEXT, 0}, {"fptoui", KC_OP, OP_FPTOUI, 0}, {"fptosi", KC_OP, OP_FPTOSI, 0},
    {"uitofp", KC_OP, OP_UITOFP, 0}, {"sitofp", KC_OP, OP_SITOFP, 0}, {"ptrtoint", KC_OP, OP_PTRTOINT, 0}, {"inttoptr", KC_OP, OP_INTTOPTR, 0},
    {"bitcast", KC_OP, OP_BITCAST, 0}, {"alloca", KC_OP, OP_ALLOCA, 0}, {"load", KC_OP, OP_LOAD, 0}, {"store", KC_OP, OP_STORE, 0},
    {"getelementptr", KC_OP, OP_GEP, 0}, {"phi", KC_OP, OP_PHI, 0}, {"select", KC_OP, OP_SELECT, 0}, {"call", KC_OP, OP_CALL, 0},
    {"invoke", KC_OP, OP_INVOKE, 0}, {"extractvalue", KC_OP, OP_EXTRACTVALUE, 0}, {"insertvalue", KC_OP, OP_INSERTVALUE, 0},
    {"extractelement", KC_OP, OP_EXTRACTELEMENT, 0}, {"insertelement", KC_OP, OP_INSERTELEMENT, 0}, {"shufflevector", KC_OP, OP_SHUFFLEVECTOR, 0},
    {"atomicrmw", KC_OP, OP_ATOMICRMW, 0}, {"cmpxchg", KC_OP, OP_CMPXCHG, 0}, {"fence", KC_OP, OP_FENCE, 0}, {"va_arg", KC_OP, OP_VA_ARG, 0},
    {"ret", KC_OP, OP_RET, 0}, {"br", KC_OP, OP_BR, 0}, {"switch", KC_OP, OP_SWITCH, 0}, {"indirectbr", KC_OP, OP_INDIRECTBR, 0},
    {"unreachable", KC_OP, OP_UNREACHABLE, 0}, {"catchswitch", KC_OP, OP_CATCHSWITCH, 0}, {"catchret", KC_OP, OP_CATCHRET, 0},
    {"cleanupret", KC_OP, OP_CLEANUPRET, 0}, {"catchpad", KC_OP, OP_CATCHPAD, 0}, {"cleanuppad", KC_OP, OP_CLEANUPPAD, 0},
    {"tail", KC_OP, KOP_TAIL, 0}, {"musttail", KC_OP, KOP_MUSTTAIL, 0}, {"notail", KC_OP, KOP_NOTAIL, 0},
    {"landingpad", KC_OP, KOP_UNSUPPORTED, 0}, {"resume", KC_OP, KOP_UNSUPPORTED, 0}, {"callbr", KC_OP, KOP_UNSUPPORTED, 0},
    {"addrspacecast", KC_OP, KOP_ADDRSPACECAST, 0},

    {"nuw", KC_FLAG, KF_NUW, 0}, {"nsw", KC_FLAG, KF_NSW, 0}, {"exact", KC_FLAG, KF_EXACT, 0}, {"disjoint", KC_FLAG, KF_DISJOINT, 0},
    {"nneg", KC_FLAG, KF_NNEG, 0}, {"samesign", KC_FLAG, KF_SAMESIGN, 0}, {"fast", KC_FLAG, KF_FAST, 0}, {"nnan", KC_FLAG, KF_NNAN, 0},
    {"ninf", KC_FLAG, KF_NINF, 0}, {"nsz", KC_FLAG, KF_NSZ, 0}, {"arcp", KC_FLAG, KF_ARCP, 0}, {"contract", KC_FLAG, KF_CONTRACT, 0},
    {"afn", KC_FLAG, KF_AFN, 0}, {"reassoc", KC_FLAG, KF_REASSOC, 0}, {"inbounds", KC_FLAG, KF_INBOUNDS, 0}, {"nusw", KC_FLAG, KF_NUSW, 0},

    {"eq", KC_PRED, P_EQ, 0}, {"ne", KC_PRED, P_NE, 0}, {"ugt", KC_PRED, P_UGT, 0}, {"uge", KC_PRED, P_UGE, 0}, {"ult", KC_PRED, P_ULT, 0},
    {"ule", KC_PRED, P_ULE, 0}, {"sgt", KC_PRED, P_SGT, 0}, {"sge", KC_PRED, P_SGE, 0}, {"slt", KC_PRED, P_SLT, 0}, {"sle", KC_PRED, P_SLE, 0},
    {"false", KC_PRED, P_FALSE, 0}, {"oeq", KC_PRED, P_OEQ, 0}, {"ogt", KC_PRED, P_OGT, 0}, {"oge", KC_PRED, P_OGE, 0}, {"olt", KC_PRED, P_OLT, 0},
    {"ole", KC_PRED, P_OLE, 0}, {"one", KC_PRED, P_ONE, 0}, {"ord", KC_PRED, P_ORD, 0}, {"ueq", KC_PRED, P_UEQ, 0}, {"une", KC_PRED, P_UNE, 0},
    {"uno", KC_PRED, P_UNO, 0}, {"true", KC_PRED, P_TRUE, 0},

    {"unordered", KC_ORDER, AO_UNORDERED, 0}, {"monotonic", KC_ORDER, AO_MONOTONIC, 0}, {"acquire", KC_ORDER, AO_ACQUIRE, 0},
    {"release", KC_ORDER, AO_RELEASE, 0}, {"acq_rel", KC_ORDER, AO_ACQ_REL, 0}, {"seq_cst", KC_ORDER, AO_SEQ_CST, 0},

    {"xchg", KC_RMW, RMW_XCHG, 0}, {"add", KC_RMW, RMW_ADD, 0}, {"sub", KC_RMW, RMW_SUB, 0}, {"and", KC_RMW, RMW_AND, 0}, {"nand", KC_RMW, RMW_NAND, 0},
    {"or", KC_RMW, RMW_OR, 0}, {"xor", KC_RMW, RMW_XOR, 0}, {"max", KC_RMW, RMW_MAX, 0}, {"min", KC_RMW, RMW_MIN, 0}, {"umax", KC_RMW, RMW_UMAX, 0},
    {"umin", KC_RMW, RMW_UMIN, 0}, {"fadd", KC_RMW, RMW_FADD, 0}, {"fsub", KC_RMW, RMW_FSUB, 0}, {"fmax", KC_RMW, RMW_FMAX, 0}, {"fmin", KC_RMW, RMW_FMIN, 0},

    {"zeroext", KC_PATTR, PF_PLAIN, PA_ZEROEXT}, {"signext", KC_PATTR, PF_PLAIN, PA_SIGNEXT}, {"noext", KC_PATTR, PF_PLAIN, 0},
    {"inreg", KC_PATTR, PF_PLAIN, PA_INREG}, {"byval", KC_PATTR, PF_TYPE, PA_BYVAL}, {"byref", KC_PATTR, PF_TYPE, PA_BYREF},
    {"preallocated", KC_PATTR, PF_TYPE, PA_PREALLOCATED}, {"inalloca", KC_PATTR, PF_TYPE, PA_INALLOCA}, {"sret", KC_PATTR, PF_TYPE, PA_SRET},
    {"elementtype", KC_PATTR, PF_TYPE, 0}, {"align", KC_PATTR, PF_ALIGN, 0}, {"noalias", KC_PATTR, PF_PLAIN, 0}, {"nocapture", KC_PATTR, PF_PLAIN, 0},
    {"nofree", KC_PATTR, PF_PLAIN, 0}, {"nest", KC_PATTR, PF_PLAIN, PA_NEST}, {"returned", KC_PATTR, PF_PLAIN, 0}, {"nonnull", KC_PATTR, PF_PLAIN, 0},
    {"dereferenceable", KC_PATTR, PF_PARENS, 0}, {"dereferenceable_or_null", KC_PATTR, PF_PARENS, 0}, {"swiftself", KC_PATTR, PF_PLAIN, 0},
    {"swiftasync", KC_PATTR, PF_PLAIN, 0}, {"swifterror", KC_PATTR, PF_PLAIN, 0}, {"immarg", KC_PATTR, PF_PLAIN, 0}, {"noundef", KC_PATTR, PF_PLAIN, 0},
    {"nofpclass", KC_PATTR, PF_PARENS, 0}, {"alignstack", KC_PATTR, PF_PARENS, 0}, {"allocalign", KC_PATTR, PF_PLAIN, 0},
    {"allocptr", KC_PATTR, PF_PLAIN, 0}, {"readnone", KC_PATTR, PF_PLAIN, 0}, {"readonly", KC_PATTR, PF_PLAIN, 0}, {"writeonly", KC_PATTR, PF_PLAIN, 0},
    {"writable", KC_PATTR, PF_PLAIN, 0}, {"dead_on_unwind", KC_PATTR, PF_PLAIN, 0}, {"range", KC_PATTR, PF_PARENS, 0},
    {"captures", KC_PATTR, PF_PARENS, 0}, {"initializes", KC_PATTR, PF_PARENS, 0},

    {"alwaysinline", KC_FATTR, 0, FA_ALWAYSINLINE}, {"builtin", KC_FATTR, 0, 0}, {"cold", KC_FATTR, 0, 0}, {"convergent", KC_FATTR, 0, 0},
    {"hot", KC_FATTR, 0, 0}, {"inlinehint", KC_FATTR, 0, FA_INLINEHINT}, {"jumptable", KC_FATTR, 0, 0}, {"minsize", KC_FATTR, 0, 0},
    {"naked", KC_FATTR, 0, FA_NAKED}, {"nobuiltin", KC_FATTR, 0, FA_NOBUILTIN}, {"nocallback", KC_FATTR, 0, 0}, {"noduplicate", KC_FATTR, 0, 0},
    {"nofree", KC_FATTR, 0, 0}, {"noimplicitfloat", KC_FATTR, 0, 0}, {"noinline", KC_FATTR, 0, FA_NOINLINE}, {"nomerge", KC_FATTR, 0, 0},
    {"nonlazybind", KC_FATTR, 0, 0}, {"noprofile", KC_FATTR, 0, 0}, {"noredzone", KC_FATTR, 0, 0}, {"noreturn", KC_FATTR, 0, FA_NORETURN},
    {"norecurse", KC_FATTR, 0, 0}, {"willreturn", KC_FATTR, 0, 0}, {"nosync", KC_FATTR, 0, 0}, {"nounwind", KC_FATTR, 0, FA_NOUNWIND},
    {"optforfuzzing", KC_FATTR, 0, 0}, {"optnone", KC_FATTR, 0, FA_OPTNONE}, {"optsize", KC_FATTR, 0, 0}, {"readnone", KC_FATTR, 0, 0},
    {"readonly", KC_FATTR, 0, 0}, {"writeonly", KC_FATTR, 0, 0}, {"returns_twice", KC_FATTR, 0, FA_RETURNS_TWICE}, {"safestack", KC_FATTR, 0, 0},
    {"sanitize_address", KC_FATTR, 0, 0}, {"sanitize_memory", KC_FATTR, 0, 0}, {"sanitize_thread", KC_FATTR, 0, 0},
    {"sanitize_hwaddress", KC_FATTR, 0, 0}, {"sanitize_memtag", KC_FATTR, 0, 0}, {"speculatable", KC_FATTR, 0, 0}, {"ssp", KC_FATTR, 0, FA_SSP},
    {"sspreq", KC_FATTR, 0, FA_SSP}, {"sspstrong", KC_FATTR, 0, FA_SSP}, {"strictfp", KC_FATTR, 0, FA_STRICTFP}, {"uwtable", KC_FATTR, 0, 0},
    {"nocf_check", KC_FATTR, 0, 0}, {"shadowcallstack", KC_FATTR, 0, 0}, {"mustprogress", KC_FATTR, 0, 0}, {"allocsize", KC_FATTR, 0, 0},
    {"allockind", KC_FATTR, 0, 0}, {"memory", KC_FATTR, 0, 0}, {"vscale_range", KC_FATTR, 0, 0}, {"null_pointer_is_valid", KC_FATTR, 0, 0},
    {"presplitcoroutine", KC_FATTR, 0, 0}, {"fn_ret_thunk_extern", KC_FATTR, 0, 0}, {"skipprofile", KC_FATTR, 0, 0},
    {"hybrid_patchable", KC_FATTR, 0, 0}, {"nosanitize_coverage", KC_FATTR, 0, 0}, {"nosanitize_bounds", KC_FATTR, 0, 0},
    {"disable_sanitizer_instrumentation", KC_FATTR, 0, 0}, {"speculative_load_hardening", KC_FATTR, 0, 0}, {"alignstack", KC_FATTR, 0, 0},
    {"nodivergencesource", KC_FATTR, 0, 0}, {"sanitize_realtime", KC_FATTR, 0, 0}, {"sanitize_numerical_stability", KC_FATTR, 0, 0},

    {"private", KC_LINK, L_PRIVATE, 0}, {"internal", KC_LINK, L_INTERNAL, 0}, {"available_externally", KC_LINK, L_AVAILABLE_EXTERNALLY, 0},
    {"linkonce", KC_LINK, L_LINKONCE, 0}, {"weak", KC_LINK, L_WEAK, 0}, {"common", KC_LINK, L_COMMON, 0}, {"appending", KC_LINK, L_APPENDING, 0},
    {"extern_weak", KC_LINK, L_EXTERN_WEAK, 0}, {"linkonce_odr", KC_LINK, L_LINKONCE_ODR, 0}, {"weak_odr", KC_LINK, L_WEAK_ODR, 0},
    {"external", KC_LINK, L_EXTERNAL, 0},
    {"default", KC_VIS, V_DEFAULT, 0}, {"hidden", KC_VIS, V_HIDDEN, 0}, {"protected", KC_VIS, V_PROTECTED, 0},
    {"dllimport", KC_DLL, DLL_IMPORT, 0}, {"dllexport", KC_DLL, DLL_EXPORT, 0},
    {"ccc", KC_CCONV, 0, 0}, {"fastcc", KC_CCONV, 8, 0}, {"coldcc", KC_CCONV, 9, 0}, {"x86_stdcallcc", KC_CCONV, 64, 0},
    {"x86_fastcallcc", KC_CCONV, 65, 0}, {"x86_thiscallcc", KC_CCONV, 70, 0}, {"x86_64_sysvcc", KC_CCONV, 78, 0}, {"win64cc", KC_CCONV, 79, 0},
    {"x86_vectorcallcc", KC_CCONV, 80, 0}, {"preserve_mostcc", KC_CCONV, 14, 0}, {"preserve_allcc", KC_CCONV, 15, 0}, {"swiftcc", KC_CCONV, 16, 0},
    {"tailcc", KC_CCONV, 18, 0}, {"swifttailcc", KC_CCONV, 20, 0}, {"preserve_nonecc", KC_CCONV, 21, 0}, {"x86_intrcc", KC_CCONV, 83, 0},
    {"intel_ocl_bicc", KC_CCONV, 77, 0}, {"x86_regcallcc", KC_CCONV, 92, 0}, {"cc", KC_CCONV, 0xFFFF, 0},
    {"localdynamic", KC_TLS, TLS_LOCALDYNAMIC, 0}, {"initialexec", KC_TLS, TLS_INITIALEXEC, 0}, {"localexec", KC_TLS, TLS_LOCALEXEC, 0},

    {"true", KC_CONST, KK_TRUE, 0}, {"false", KC_CONST, KK_FALSE, 0}, {"null", KC_CONST, KK_NULL, 0}, {"undef", KC_CONST, KK_UNDEF, 0},
    {"poison", KC_CONST, KK_POISON, 0}, {"zeroinitializer", KC_CONST, KK_ZERO, 0}, {"none", KC_CONST, KK_NONE, 0},
    {"getelementptr", KC_CONST, KK_GEP, 0}, {"ptrtoint", KC_CONST, KK_PTRTOINT, 0}, {"inttoptr", KC_CONST, KK_INTTOPTR, 0},
    {"bitcast", KC_CONST, KK_BITCAST, 0}, {"trunc", KC_CONST, KK_TRUNC, 0}, {"add", KC_CONST, KK_ADD, 0}, {"sub", KC_CONST, KK_SUB, 0},
    {"blockaddress", KC_CONST, KK_BLOCKADDRESS, 0}, {"splat", KC_CONST, KK_SPLAT, 0}, {"asm", KC_CONST, KK_ASM, 0},
    {"icmp", KC_CONST, KK_OTHER_EXPR, 0}, {"fcmp", KC_CONST, KK_OTHER_EXPR, 0}, {"select", KC_CONST, KK_OTHER_EXPR, 0},
    {"mul", KC_CONST, KK_OTHER_EXPR, 0}, {"shl", KC_CONST, KK_OTHER_EXPR, 0}, {"xor", KC_CONST, KK_XOR, 0},
    {"zext", KC_CONST, KK_OTHER_EXPR, 0}, {"sext", KC_CONST, KK_OTHER_EXPR, 0}, {"addrspacecast", KC_CONST, KK_ADDRSPACECAST, 0},
    {"extractelement", KC_CONST, KK_OTHER_EXPR, 0}, {"insertelement", KC_CONST, KK_OTHER_EXPR, 0}, {"shufflevector", KC_CONST, KK_OTHER_EXPR, 0},
    {"dso_local_equivalent", KC_CONST, KK_SAME, 0}, {"no_cfi", KC_CONST, KK_SAME, 0}, {"ptrauth", KC_CONST, KK_OTHER_EXPR, 0},
};
constexpr u32 KEYWORD_COUNT = sizeof(KEYWORDS) / sizeof(KEYWORDS[0]);
constexpr u32 KW_SLOTS = 1024;

struct KwSlot {
    u64 head;  // the word's first 8 bytes
    u16 def;   // index in KEYWORDS plus one; 0: empty
    u8 len;
    u8 cat;
};
struct KwTable {
    KwSlot slots[KW_SLOTS];
};

constexpr u32 kw_slot_of(u64 head, u32 len, u32 cat) {
    u64 h = (head ^ (u64{len} << 56) ^ (u64{cat} * 0x9E3779B97F4A7C15ull)) * 0xD6E8FEB86659FD93ull;
    return static_cast<u32>(h >> 54);
}

constexpr KwTable kw_build() {
    KwTable table = {};
    for (u32 i = 0; i < KEYWORD_COUNT; i++) {
        const char* text = KEYWORDS[i].text;
        u32 len = 0;
        while (text[len]) len++;
        u64 head = 0;
        for (u32 c = 0; c < len && c < 8; c++) head |= u64{static_cast<u8>(text[c])} << (8 * c);
        u32 slot = kw_slot_of(head, len, KEYWORDS[i].cat);
        while (table.slots[slot].def) slot = (slot + 1) & (KW_SLOTS - 1);
        table.slots[slot].head = head;
        table.slots[slot].def = static_cast<u16>(i + 1);
        table.slots[slot].len = static_cast<u8>(len);
        table.slots[slot].cat = KEYWORDS[i].cat;
    }
    return table;
}
constexpr KwTable KW = kw_build();

inline u64 load8(const char* p) {
    u64 v;  // plain-data-ok: memcpy fills it
    memcpy(&v, p, 8);
    return v;
}

// The keyword of category `cat` that the `len` bytes at `p` spell, or null. Eight bytes at `p` are readable.
inline const KwDef* kw_find(const char* p, u32 len, u32 cat) {
    u64 head = load8(p);
    if (len < 8) head &= (u64{1} << (8 * len)) - 1;
    for (u32 slot = kw_slot_of(head, len, cat);; slot = (slot + 1) & (KW_SLOTS - 1)) {
        const KwSlot& s = KW.slots[slot];
        if (!s.def) return nullptr;
        if (s.head == head && s.len == len && s.cat == cat) {
            const KwDef* def = &KEYWORDS[s.def - 1];
            if (len <= 8 || memcmp(def->text + 8, p + 8, len - 8) == 0) return def;
        }
    }
}

// ---- characters -----------------------------------------------------------------------------------

struct CharTable {
    u8 ident[256];  // 1: may be in a name written without quotes
};
constexpr CharTable chars_build() {
    CharTable t = {};
    for (u32 c = 'a'; c <= 'z'; c++) t.ident[c] = 1;
    for (u32 c = 'A'; c <= 'Z'; c++) t.ident[c] = 1;
    for (u32 c = '0'; c <= '9'; c++) t.ident[c] = 1;
    t.ident[static_cast<u8>('$')] = t.ident[static_cast<u8>('.')] = t.ident[static_cast<u8>('_')] = t.ident[static_cast<u8>('-')] = 1;
    return t;
}
constexpr CharTable CHARS = chars_build();
inline bool is_ident(char c) { return CHARS.ident[static_cast<u8>(c)] != 0; }
inline bool is_digit(char c) { return c >= '0' && c <= '9'; }

// ---- the reader's state ---------------------------------------------------------------------------

constexpr u32 CHAIN_END = 0xFFFFFFFF;
constexpr u32 LOC_EXTRA = 0x80000000;  // a slot in the function's extra words; else instruction * 4 + field
enum : u32 { FIELD_TYPE = 0, FIELD_A = 1, FIELD_B = 2 };

// A name of a value or a block in the function being read.
struct Local {
    u64 key;           // the name's first 8 bytes when it is that short, else its hash
    const char* name;
    u32 len;
    u32 generation;    // the function it belongs to; another value means the slot is free
    u32 id;            // the value, or the block's index plus one; 0 while only used
    u32 chain;         // the slots waiting for it
    u8 is_block;
};

// A blockaddress constant whose block is not known yet: resolved when its function has been read.
struct PendingBlock {
    u32 addr;      // the ConstAddr or (with RELOC_RARE) RareReloc to fill
    u32 function;  // symbol; 0 once resolved
    Str name;
    bool minus;    // the block subtracted
};

struct MdNode {
    u32 number;
    bool kept;
    Str line;
};

struct Reader {
    Module* m;
    Arena* scratch;
    const char* begin;
    const char* end;
    const char* p;
    bool failed;
    ReadError* error;

    // The function being read.
    Function fn;
    Local* locals;
    u32 local_capacity;
    u32 local_count;
    u32 locals_defined;
    u32 generation;
    u32 unnamed_args;
    bool block_open;
    u32 loc;    // the node after the last instruction's !dbg, plus one
    u32 space;  // the address space of the last pointer type that named one (parse_type)

    // Numbered metadata lines, sorted by number when the module has been read.
    Array<MdNode> md_nodes;
    Array<Str> md_named;
    HashIndex comdat_index;  // of Module::comdats by name
    Array<PendingBlock> pending_blocks;
    Array<const char*> body_text;  // by function (Module::functions): where its body starts in the text
};

void fail(Reader* r, const char* what, Str detail = {}) {
    if (r->failed) return;
    r->failed = true;
    const char* at = r->p > r->end ? r->end : r->p;
    u32 line = 1, column = 1;
    for (const char* c = r->begin; c < at; c++) {
        if (*c == '\n') {
            line++;
            column = 1;
        } else {
            column++;
        }
    }
    r->error->line = line;
    r->error->column = column;
    if (detail.len) {
        snprintf(r->error->message, sizeof(r->error->message), "%s: %.*s", what, static_cast<int>(min_of<u64>(detail.len, 120)), detail.data);
    } else {
        snprintf(r->error->message, sizeof(r->error->message), "%s", what);
    }
    r->p = r->end;  // every loop below stops at the 0 that ends the text
}

inline void skip_inline(Reader* r) {
    while (*r->p == ' ' || *r->p == '\t') r->p++;
}

inline void skip(Reader* r) {
    for (;;) {
        char c = *r->p;
        if (c == ' ' || c == '\n' || c == '\t' || c == '\r') {
            r->p++;
        } else if (c == ';') {
            while (*r->p && *r->p != '\n') r->p++;
        } else {
            return;
        }
    }
}

inline bool accept(Reader* r, char c) {
    skip(r);
    if (*r->p != c) return false;
    r->p++;
    return true;
}

inline void expect(Reader* r, char c) {
    skip(r);
    if (*r->p == c) {
        r->p++;
        return;
    }
    char what[] = "expected ' '";
    what[10] = c;
    fail(r, what, Str{r->p, min_of<u64>(static_cast<u64>(r->end - r->p), 24)});
}

// The length of the word at p.
inline u32 word_len(const char* p) {
    u32 n = 0;
    while (is_ident(p[n])) n++;
    return n;
}

inline bool at_word(Reader* r, const char* word, u32 len) { return memcmp(r->p, word, len) == 0 && !is_ident(r->p[len]); }
#define AT_WORD(r, literal) at_word(r, literal, sizeof(literal) - 1)

inline u64 parse_u64(Reader* r) {
    skip(r);
    if (!is_digit(*r->p)) {
        fail(r, "expected a number", Str{r->p, 16});
        return 0;
    }
    u64 v = 0;
    while (is_digit(*r->p)) v = v * 10 + static_cast<u64>(*r->p++ - '0');
    return v;
}

// A string in quotes, escapes as written: the text between the quotes.
Str parse_quoted_raw(Reader* r) {
    skip(r);
    if (*r->p != '"') {
        fail(r, "expected a string");
        return Str{};
    }
    const char* start = ++r->p;
    while (*r->p && *r->p != '"') r->p++;
    if (!*r->p) {
        fail(r, "a string does not end");
        return Str{};
    }
    Str s = {start, static_cast<u64>(r->p - start)};
    r->p++;
    return s;
}

// The name after a sigil (@, %, $, !): bare or quoted, escapes replaced.
Str parse_name(Reader* r) {
    if (*r->p == '"') return md_string(r->scratch, parse_quoted_raw(r));
    u32 n = word_len(r->p);
    if (n == 0) fail(r, "expected a name");
    Str s = {r->p, n};
    r->p += n;
    return s;
}

// ---- types ----------------------------------------------------------------------------------------

inline bool narrow_space(u32 space) { return space == 270 || space == 271; }

TypeId parse_type(Reader* r);

TypeId parse_type_suffix(Reader* r, TypeId t) {
    // A function type: the result, then the parameters in parentheses.
    for (;;) {
        skip_inline(r);
        if (*r->p == '*') {  // (the typed pointers of old IR)
            r->p++;
            t = T_PTR;
            continue;
        }
        if (*r->p != '(') return t;
        r->p++;
        TypeId members[256];  // plain-data-ok: filled as far as it is read
        u32 count = 0;
        members[count++] = t;
        bool vararg = false;
        skip(r);
        while (*r->p != ')' && !r->failed) {
            if (r->p[0] == '.' && r->p[1] == '.' && r->p[2] == '.') {
                r->p += 3;
                vararg = true;
            } else {
                if (count == 256) {
                    fail(r, "a function type with more than 255 parameters");
                    return t;
                }
                members[count++] = parse_type(r);
            }
            skip(r);
            if (*r->p == ',') r->p++;
            skip(r);
        }
        expect(r, ')');
        t = type_function(r->m, members, count, vararg);
    }
}

TypeId parse_type(Reader* r) {
    skip(r);
    const char* p = r->p;
    TypeId t = 0;
    switch (*p) {
        case 'i':
            if (is_digit(p[1])) {
                u32 bits = 0;
                p++;
                while (is_digit(*p)) bits = bits * 10 + static_cast<u32>(*p++ - '0');
                r->p = p;
                if (bits == 32) {
                    t = T_I32;
                } else if (bits == 64) {
                    t = T_I64;
                } else if (bits == 8) {
                    t = T_I8;
                } else if (bits == 1) {
                    t = T_I1;
                } else if (bits == 0 || bits > (1u << 23)) {
                    fail(r, "an integer type of that width");
                    return T_I32;
                } else {
                    t = type_int(r->m, bits);
                }
                break;
            }
            goto unknown;
        case 'p':
            if (AT_WORD(r, "ptr")) {
                r->p += 3;
                t = T_PTR;
                skip_inline(r);
                if (AT_WORD(r, "addrspace")) [[unlikely]] {
                    r->p += 9;
                    expect(r, '(');
                    r->space = static_cast<u32>(parse_u64(r));
                    expect(r, ')');
                    // __ptr32 (270 is __sptr, 271 is __uptr) is an i32 to everything but the few
                    // places that turn it into an address; 256 and 257 are relative to gs and fs; all others are plain addresses.
                    t = narrow_space(r->space) ? TypeId{T_I32} : r->space == 256 || r->space == 257 ? type_ptr(r->m, r->space) : TypeId{T_PTR};
                }
                break;
            }
            goto unknown;
        case 'v':
            if (AT_WORD(r, "void")) {
                r->p += 4;
                t = T_VOID;
                break;
            }
            goto unknown;
        case 'h':
            if (AT_WORD(r, "half")) {
                r->p += 4;
                t = T_HALF;
                break;
            }
            goto unknown;
        case 'f':
            if (AT_WORD(r, "float")) {
                r->p += 5;
                t = T_FLOAT;
                break;
            }
            goto unknown;
        case 'd':
            if (AT_WORD(r, "double")) {
                r->p += 6;
                t = T_DOUBLE;
                break;
            }
            goto unknown;
        case 'l':
            if (AT_WORD(r, "label")) {
                r->p += 5;
                t = T_LABEL;
                break;
            }
            goto unknown;
        case 't':
            if (AT_WORD(r, "token")) {
                r->p += 5;
                t = T_TOKEN;
                break;
            }
            goto unknown;
        case 'm':
            if (AT_WORD(r, "metadata")) {
                r->p += 8;
                t = T_METADATA;
                break;
            }
            goto unknown;
        case 'x':
            if (AT_WORD(r, "x86_fp80")) {
                r->p += 8;
                Type fp80 = {};
                fp80.kind = TY_X86_FP80;
                // (One entry, found by walking: a module has none or a handful of uses.)
                for (u32 i = T_FIXED_COUNT; i < r->m->types.count; i++) {
                    if (r->m->types.data[i].kind == TY_X86_FP80) t = i;
                }
                if (!t) {
                    r->m->type_names.push(StrId{});
                    t = r->m->types.push(fp80);
                }
                break;
            }
            goto unknown;
        case '[':
        case '<': {
            char open = *p;
            if (open == '<' && p[1] == '{') {
                r->p++;
                TypeId body = parse_type(r);  // the struct, read below as '{'
                expect(r, '>');
                // (Made again as a packed struct with the same members.)
                const Type& s = r->m->types[body];
                Scratch scratch = scratch_begin(r->scratch);
                TypeId* members = push_array<TypeId>(scratch.arena, s.count + 1);
                memcpy(members, r->m->type_members.data + s.elem, s.count * sizeof(TypeId));
                t = type_struct(r->m, members, static_cast<u32>(s.count), true);
                scratch_end(scratch);
                break;
            }
            r->p++;
            skip(r);
            if (AT_WORD(r, "vscale")) {
                fail(r, "a scalable vector type");
                return T_I32;
            }
            u64 count = parse_u64(r);
            skip(r);
            if (*r->p != 'x') {
                fail(r, "expected 'x' in an array or vector type");
                return T_I32;
            }
            r->p++;
            TypeId elem = parse_type(r);
            expect(r, open == '[' ? ']' : '>');
            t = open == '[' ? type_array(r->m, elem, count) : type_vector(r->m, elem, count);
            break;
        }
        case '{': {
            r->p++;
            Scratch scratch = scratch_begin(r->scratch);
            Array<TypeId> members = {};
            members.init(scratch.arena);
            skip(r);
            while (*r->p != '}' && !r->failed) {
                members.push(parse_type(r));
                skip(r);
                if (*r->p == ',') r->p++;
                skip(r);
            }
            expect(r, '}');
            t = type_struct(r->m, members.data, members.count, false);
            scratch_end(scratch);
            break;
        }
        case '%': {
            r->p++;
            Str name = parse_name(r);
            t = type_named(r->m, strtab_intern(&r->m->strings, name));
            break;
        }
        default:
        unknown:
            fail(r, "expected a type", Str{r->p, min_of<u64>(static_cast<u64>(r->end - r->p), 24)});
            return T_I32;
    }
    skip_inline(r);
    if (*r->p == '(' || *r->p == '*') [[unlikely]] return parse_type_suffix(r, t);
    return t;
}

// ---- symbols --------------------------------------------------------------------------------------

u32 symbol_for(Reader* r, Str name) {
    const u32 symbol = symbol_named(r->m, name);
    if (symbol > OP_PAYLOAD) [[unlikely]] fail(r, "too many symbols");
    return symbol;
}

// At '@': the symbol named.
u32 parse_symbol(Reader* r) {
    r->p++;
    if (*r->p == '"') {
        const char* start = r->p + 1;
        const char* close = start;
        while (*close != '"' && *close != '\\' && *close) close++;
        if (*close == '"') [[likely]] {
            r->p = close + 1;
            return symbol_for(r, Str{start, static_cast<u64>(close - start)});
        }
    }
    return symbol_for(r, parse_name(r));
}

// ---- names in a function --------------------------------------------------------------------------

void locals_grow(Reader* r) {
    u32 old_capacity = r->local_capacity;
    Local* old = r->locals;
    r->local_capacity = old_capacity ? old_capacity * 2 : 1024;
    r->locals = push_array_zero<Local>(r->scratch, r->local_capacity);
    u32 mask = r->local_capacity - 1;
    for (u32 i = 0; i < old_capacity; i++) {
        if (old[i].generation != r->generation) continue;
        u32 slot = static_cast<u32>(hash_u64(old[i].key ^ old[i].len ^ (u64{old[i].is_block} << 63)) >> 32) & mask;
        while (r->locals[slot].generation == r->generation) slot = (slot + 1) & mask;
        r->locals[slot] = old[i];
    }
}

// The entry for a name, made when it is new.
inline Local* local_find(Reader* r, const char* name, u32 len, bool is_block) {
    u64 key = len <= 8 ? (len == 8 ? load8(name) : load8(name) & ((u64{1} << (8 * len)) - 1)) : hash_bytes(name, len);
    u32 mask = r->local_capacity - 1;
    u32 slot = static_cast<u32>(hash_u64(key ^ len ^ (u64{is_block} << 63)) >> 32) & mask;
    for (;; slot = (slot + 1) & mask) {
        Local* l = &r->locals[slot];
        if (l->generation != r->generation) {
            if ((r->local_count + 1) * 2 > r->local_capacity) [[unlikely]] {
                locals_grow(r);
                return local_find(r, name, len, is_block);
            }
            r->local_count++;
            l->key = key;
            l->name = name;
            l->len = len;
            l->generation = r->generation;
            l->id = 0;
            l->chain = CHAIN_END;
            l->is_block = is_block;
            return l;
        }
        if (l->key == key && l->len == len && (l->is_block != 0) == is_block && (len <= 8 || memcmp(l->name, name, len) == 0)) return l;
    }
}

// At the name after '%' (or a label's name): its span. Quoted names keep their quotes out.
inline const char* local_name(Reader* r, u32* len) {
    if (*r->p == '"') [[unlikely]] {
        Str s = md_string(r->scratch, parse_quoted_raw(r));
        *len = static_cast<u32>(s.len);
        return s.data;
    }
    const char* name = r->p;
    u32 n = word_len(name);
    if (n == 0) fail(r, "expected a name after '%'");
    r->p += n;
    *len = n;
    return name;
}

inline u32* slot_at(Reader* r, u32 loc) {
    if (loc & LOC_EXTRA) return &r->m->extra.data[r->fn.first_extra + (loc & ~LOC_EXTRA)];
    Inst* inst = &r->m->insts.data[r->fn.first_inst + (loc >> 2)];
    u32 field = loc & 3;
    return field == FIELD_A ? &inst->a : field == FIELD_B ? &inst->b : &inst->type;
}

// At the '(' of llvm.dbg.declare's arguments, or of the record in its place: which variable is in which slot,
//     (metadata ptr %x.addr, metadata !12, metadata !DIExpression())
// What says something else (the variable is a register, or at a distance from the address) is not kept.
void read_debug_var(Reader* r) {
    const char* start = r->p;
    const char* p = start + 1;
    auto pass = [&p](Str word) {
        if (strncmp(p, word.data, word.len) == 0) p += word.len;
    };
    pass(str_lit("metadata "));
    pass(str_lit("ptr "));
    if (*p != '%') return;
    r->p = p + 1;
    u32 len = 0;
    const char* name = local_name(r, &len);
    p = r->p;
    r->p = start;
    if (r->failed) return;
    const Local* l = local_find(r, name, len, false);
    if (!l->id) return;  // (Used below, or an error the end of the function reports.)
    const Inst& slot = r->m->insts.data[r->fn.first_inst + l->id - 1];
    if (slot.op != OP_ALLOCA) return;
    pass(str_lit(", "));
    pass(str_lit("metadata "));
    u32 node = md_ref(Str{p, static_cast<u64>(r->end - p)});
    while (*p == '!' || is_digit(*p)) p++;
    pass(str_lit(", "));
    pass(str_lit("metadata "));
    if (strncmp(p, "!DIExpression(", 14) != 0) return;
    p += 14;
    bool pointer = strncmp(p, "DW_OP_deref", 11) == 0;
    if (pointer) p += 11;
    if (*p != ')' || !node || node >= DEBUG_VAR_POINTER) return;
    // Its place, which says whether its function was inlined: the record's last argument, or the call's !dbg.
    p++;
    constexpr Str after = str_lit("), !dbg ");
    if (strncmp(p, ", ", 2) == 0) p += 2;
    else if (strncmp(p, after.data, after.len) == 0) p += after.len;
    r->m->debug_vars.push(DebugVar{l->id - 1, node | (pointer ? DEBUG_VAR_POINTER : 0), *p == '!' ? md_ref(Str{p, static_cast<u64>(r->end - p)}) : 0});
}

// The id of a local used at slot `loc`; when it is not defined yet, the link that goes in the slot for now.
inline u32 local_use(Local* l, u32 loc) {
    if (l->id) return l->id;
    u32 previous = l->chain;
    l->chain = loc;
    return previous;
}

void local_define(Reader* r, Local* l, u32 id) {
    if (l->id) {
        fail(r, "defined twice", Str{l->name, l->len});
        return;
    }
    l->id = id;
    r->locals_defined++;
    for (u32 loc = l->chain; loc != CHAIN_END;) {
        u32* slot = slot_at(r, loc);
        loc = *slot;
        *slot = l->is_block ? id - 1 : id;
    }
    l->chain = CHAIN_END;
}

inline u32 next_inst_loc(Reader* r, u32 field) { return (r->m->insts.count - r->fn.first_inst) * 4 + field; }
inline u32 next_extra_loc(Reader* r) { return LOC_EXTRA | (r->m->extra.count - r->fn.first_extra); }
inline u32 extra_here(Reader* r) { return r->m->extra.count - r->fn.first_extra; }

// At '%': a block, used at `loc`. The result is its index, or a link while it is not defined.
inline u32 parse_block_ref(Reader* r, u32 loc) {
    skip(r);
    if (*r->p != '%') {
        fail(r, "expected a block");
        return 0;
    }
    r->p++;
    u32 len = 0;
    const char* name = local_name(r, &len);
    Local* l = local_find(r, name, len, true);
    if (l->id) return l->id - 1;
    u32 previous = l->chain;
    l->chain = loc;
    return previous;
}

// `label %name`
inline u32 parse_label(Reader* r, u32 loc) {
    skip(r);
    if (!AT_WORD(r, "label")) {
        fail(r, "expected 'label'");
        return 0;
    }
    r->p += 5;
    return parse_block_ref(r, loc);
}

// ---- constants ------------------------------------------------------------------------------------

// An address's arithmetic wraps, as the machine's does.
inline i64 wrap_add(i64 a, i64 b) { return static_cast<i64>(static_cast<u64>(a) + static_cast<u64>(b)); }
inline i64 wrap_sub(i64 a, i64 b) { return static_cast<i64>(static_cast<u64>(a) - static_cast<u64>(b)); }
inline i64 wrap_mul(i64 a, i64 b) { return static_cast<i64>(static_cast<u64>(a) * static_cast<u64>(b)); }

// A constant that is an address or an integer: symbol + addend - minus, or a block's address.
struct Rel {
    u32 symbol;
    u32 minus;
    u32 block_fn;    // blockaddress: the function's symbol
    Str block_name;  // and the block's name, resolved when the module is read
    u32 minus_block_fn;  // the same for what is subtracted
    Str minus_block_name;
    i64 addend;
};

struct BigInt {
    u64 words[64];
    u32 count;  // words in use (at least 1)
    bool negative;
};

// A decimal integer of any size, two's complement in `out`.
void parse_big_int(Reader* r, BigInt* out) {
    bool negative = false;
    if (*r->p == '-') {
        negative = true;
        r->p++;
    }
    out->count = 1;
    out->words[0] = 0;
    if (!is_digit(*r->p)) fail(r, "expected an integer");
    while (is_digit(*r->p)) {
        u64 carry = static_cast<u64>(*r->p++ - '0');
        for (u32 i = 0; i < out->count; i++) {
            // (Two 32-bit halves, so every step fits 64 bits.)
            u64 low = (out->words[i] & 0xFFFFFFFFu) * 10 + carry;
            u64 high = (out->words[i] >> 32) * 10 + (low >> 32);
            out->words[i] = high << 32 | (low & 0xFFFFFFFFu);
            carry = high >> 32;
        }
        if (carry) {
            if (out->count == 64) {
                fail(r, "an integer too large");
                return;
            }
            out->words[out->count++] = carry;
        }
    }
    out->negative = negative;
    if (negative) {
        // Two's complement over all 64 words' worth: the caller truncates to the type.
        u64 carry = 1;
        for (u32 i = 0; i < out->count; i++) {
            u64 v = ~out->words[i] + carry;
            carry = (carry && v == 0) ? 1 : 0;
            out->words[i] = v;
        }
    }
}

// An integer literal for a type of `bits`: an immediate when it fits, else a table entry.
Operand int_operand(Reader* r, TypeId type, u64 value, u32 bits) {
    i64 as_signed = bits >= 64 ? static_cast<i64>(value) : static_cast<i64>(value << (64 - bits)) >> (64 - bits);
    if (bits == 1) as_signed &= 1;
    if (fits_imm(as_signed)) return op_imm(as_signed);
    Const c = {};
    c.kind = CK_INT;
    c.type = type;
    c.bits = bits >= 64 ? value : value & ((u64{1} << bits) - 1);
    return op_const(r->m->consts.push(c));
}

Operand parse_int_literal(Reader* r, TypeId type) {
    u32 bits = static_cast<u32>(r->m->types.data[type].count);
    const char* p = r->p;
    bool negative = *p == '-';
    if (negative) p++;
    // The usual case: up to 18 digits.
    u64 v = 0;
    u32 digits = 0;
    while (is_digit(*p) && digits < 18) {
        v = v * 10 + static_cast<u64>(*p++ - '0');
        digits++;
    }
    if (digits == 0) {
        fail(r, "expected an integer", Str{r->p, 16});
        return 0;
    }
    if (!is_digit(*p) && bits <= 64) [[likely]] {
        r->p = p;
        return int_operand(r, type, negative ? 0 - v : v, bits);
    }
    BigInt big = {};
    parse_big_int(r, &big);
    if (bits <= 64) return int_operand(r, type, big.words[0], bits);
    u32 words = (bits + 63) / 64;
    Const c = {};
    c.kind = CK_BIGINT;
    c.type = type;
    c.bits = r->m->words.count;
    for (u32 i = 0; i < words; i++) {
        u64 w = i < big.count ? big.words[i] : (big.negative ? ~u64{0} : 0);
        if (i == words - 1 && bits % 64) w &= (u64{1} << (bits % 64)) - 1;
        r->m->words.push(w);
    }
    return op_const(r->m->consts.push(c));
}

// A floating-point literal: the bit pattern of a value of `type`.
// The half nearest to `value` (which a module writes exactly, so no rounding is lost), as its bits.
u64 half_of_double(double value) {
    u64 bits = 0;
    memcpy(&bits, &value, 8);
    u64 sign = (bits >> 63) << 15, fraction = bits & ((u64{1} << 52) - 1);
    i32 exponent = static_cast<i32>(bits >> 52 & 0x7FF) - 1023;
    if (exponent == 1024) return sign | 0x7C00 | fraction >> 42;
    if (exponent > 15) return sign | 0x7C00;
    if (exponent < -24) return sign;
    if (exponent < -14) return sign | (fraction | u64{1} << 52) >> (42 - 14 - exponent);
    return sign | static_cast<u64>(exponent + 15) << 10 | fraction >> 42;
}

u64 parse_fp_bits(Reader* r, TypeId type) {
    bool is_float = r->m->types.data[type].kind == TY_FLOAT;
    double value = 0;
    if (r->p[0] == '0' && r->p[1] == 'x') {
        r->p += 2;
        bool half = *r->p == 'H' && type == T_HALF;
        if (half) r->p++;
        if (!(hex_digit(*r->p) >= 0)) {
            // 0xK (x86_fp80) and the like.
            fail(r, "a floating-point literal of a format we do not read");
            return 0;
        }
        u64 bits = 0;
        while (hex_digit(*r->p) >= 0) bits = bits << 4 | static_cast<u64>(hex_digit(*r->p++));
        if (half || (!is_float && type != T_HALF)) return bits;
        // A float (or a half) written as the double of the same value. A NaN keeps its bits, the
        // quiet one included: a conversion by the machine would set it.
        if (is_float && (bits >> 52 & 0x7FF) == 0x7FF) return (bits >> 63) << 31 | 0x7F800000 | (bits >> 29 & 0x7FFFFF);
        memcpy(&value, &bits, 8);
    } else {
        char* end = nullptr;
        value = strtod(r->p, &end);
        if (end == r->p) {
            fail(r, "expected a floating-point literal");
            return 0;
        }
        r->p = end;
    }
    if (type == T_HALF) return half_of_double(value);
    if (is_float) {
        float narrow = static_cast<float>(value);
        u32 bits = 0;
        memcpy(&bits, &narrow, 4);
        return bits;
    }
    u64 bits = 0;
    memcpy(&bits, &value, 8);
    return bits;
}

bool parse_rel(Reader* r, Rel* out);

// `type value` inside a constant expression, as a Rel.
bool parse_typed_rel(Reader* r, Rel* out) {
    parse_type(r);
    skip(r);
    return parse_rel(r, out);
}

// The byte offset a constant getelementptr adds: indices after the first walk into `type`.
bool const_gep_offset(Reader* r, TypeId type, i64* offset) {
    bool first = true;
    while (accept(r, ',')) {
        skip(r);
        if (AT_WORD(r, "inrange")) {
            fail(r, "an 'inrange' index");
            return false;
        }
        parse_type(r);
        skip(r);
        Rel index = {};
        if (!parse_rel(r, &index) || index.symbol || index.block_fn) {
            fail(r, "a getelementptr constant with an index that is not an integer");
            return false;
        }
        if (first) {
            *offset = wrap_add(*offset, wrap_mul(index.addend, static_cast<i64>(type_size(r->m, type))));
            first = false;
            continue;
        }
        const Type& t = r->m->types[type];
        if (t.kind == TY_STRUCT) {
            if (static_cast<u64>(index.addend) >= t.count) {
                fail(r, "a struct index out of range");
                return false;
            }
            *offset += static_cast<i64>(type_member_offset(r->m, type, static_cast<u64>(index.addend)));
            type = type_member(r->m, type, static_cast<u64>(index.addend));
        } else if (t.kind == TY_ARRAY || t.kind == TY_VECTOR) {
            type = static_cast<TypeId>(t.elem);
            *offset = wrap_add(*offset, wrap_mul(index.addend, static_cast<i64>(type_size(r->m, type))));
        } else {
            fail(r, "a getelementptr constant that indexes into a scalar");
            return false;
        }
    }
    return true;
}

// At a constant that is an integer, an address or arithmetic on them. False (with nothing consumed
// and no error) when what is there is something else.
bool parse_rel(Reader* r, Rel* out) {
    char c = *r->p;
    if (c == '@') {
        out->symbol = parse_symbol(r);
        return true;
    }
    if (is_digit(c) || c == '-') {
        BigInt big = {};
        parse_big_int(r, &big);
        out->addend = static_cast<i64>(big.words[0]);
        return true;
    }
    u32 len = word_len(r->p);
    const KwDef* kw = len ? kw_find(r->p, len, KC_CONST) : nullptr;
    if (!kw) return false;
    switch (kw->id) {
        case KK_NULL:
        case KK_FALSE:
        case KK_ZERO:
        case KK_UNDEF:
        case KK_POISON:
            r->p += len;
            return true;
        case KK_TRUE:
            r->p += len;
            out->addend = 1;
            return true;
        case KK_PTRTOINT:
        case KK_INTTOPTR:
        case KK_BITCAST:
        case KK_TRUNC: {
            r->p += len;
            skip_inline(r);
            while (AT_WORD(r, "nuw") || AT_WORD(r, "nsw")) {
                r->p += 3;
                skip_inline(r);
            }
            expect(r, '(');
            if (!parse_typed_rel(r, out)) {
                fail(r, "a constant expression we do not read");
                return false;
            }
            skip(r);
            if (!AT_WORD(r, "to")) {
                fail(r, "expected 'to'");
                return false;
            }
            r->p += 2;
            TypeId to = parse_type(r);
            expect(r, ')');
            if (kw->id == KK_TRUNC && !out->symbol && !out->block_fn) {
                u64 bits = r->m->types[to].count;
                if (bits < 64) out->addend &= static_cast<i64>((u64{1} << bits) - 1);
            }
            return true;
        }
        case KK_ADDRSPACECAST: {
            r->p += len;
            expect(r, '(');
            r->space = 0;
            parse_type(r);
            u32 from = r->space;
            skip(r);
            if (!parse_rel(r, out)) {
                fail(r, "a constant expression we do not read");
                return false;
            }
            skip(r);
            if (!AT_WORD(r, "to")) {
                fail(r, "expected 'to'");
                return false;
            }
            r->p += 2;
            r->space = 0;
            parse_type(r);
            expect(r, ')');
            if (!out->symbol && !out->block_fn) {
                if (from == 270) out->addend = static_cast<i32>(out->addend);
                if (from == 271 || narrow_space(r->space)) out->addend = static_cast<u32>(out->addend);
            } else if (narrow_space(from)) {
                fail(r, "a symbol's address cut to 32 bits and extended");
                return false;
            }
            return true;
        }
        case KK_SAME:
            r->p += len;
            skip(r);
            if (*r->p != '@') {
                fail(r, "expected a function");
                return false;
            }
            out->symbol = parse_symbol(r);
            return true;
        case KK_ADD:
        case KK_SUB:
        case KK_XOR: {
            r->p += len;
            skip_inline(r);
            while (AT_WORD(r, "nuw") || AT_WORD(r, "nsw")) {
                r->p += 3;
                skip_inline(r);
            }
            expect(r, '(');
            Rel a = {}, b = {};
            if (!parse_typed_rel(r, &a)) {
                fail(r, "a constant expression we do not read");
                return false;
            }
            expect(r, ',');
            if (!parse_typed_rel(r, &b)) {
                fail(r, "a constant expression we do not read");
                return false;
            }
            expect(r, ')');
            auto plain = [](const Rel& x) { return !x.symbol && !x.minus && !x.block_fn && !x.minus_block_fn; };
            bool add = kw->id == KK_ADD;
            if (kw->id == KK_XOR) {
                // (x ^ -1 is -1 - x, which an address can be; with another number it is no sum)
                const Rel& mask = plain(a) ? a : b;
                if (!plain(mask) || mask.addend != -1) {
                    fail(r, "a constant expression we do not read", str_lit("xor"));
                    return false;
                }
                if (&mask == &b) b = a;
                a = Rel{};
                a.addend = -1;
            }
            // The address `b` adds and the one it subtracts, which `sub` turns around.
            Rel plus = {}, minus = {};
            plus.symbol = add ? b.symbol : b.minus;
            plus.block_fn = add ? b.block_fn : b.minus_block_fn;
            plus.block_name = add ? b.block_name : b.minus_block_name;
            minus.symbol = add ? b.minus : b.symbol;
            minus.block_fn = add ? b.minus_block_fn : b.block_fn;
            minus.block_name = add ? b.minus_block_name : b.block_name;
            if ((a.symbol || a.block_fn) && (plus.symbol || plus.block_fn)) {
                fail(r, "the sum of two addresses");
                return false;
            }
            if ((a.minus || a.minus_block_fn) && (minus.symbol || minus.block_fn)) {
                fail(r, "a number less two addresses");
                return false;
            }
            *out = a;
            if (plus.symbol || plus.block_fn) {
                out->symbol = plus.symbol;
                out->block_fn = plus.block_fn;
                out->block_name = plus.block_name;
            }
            // (With `symbol` 0 nothing is added, one address is subtracted.)
            if (minus.symbol || minus.block_fn) {
                out->minus = minus.symbol;
                out->minus_block_fn = minus.block_fn;
                out->minus_block_name = minus.block_name;
            }
            out->addend = add ? wrap_add(a.addend, b.addend) : wrap_sub(a.addend, b.addend);
            return true;
        }
        case KK_GEP: {
            r->p += len;
            skip_inline(r);
            for (;;) {
                if (AT_WORD(r, "inbounds")) {
                    r->p += 8;
                } else if (AT_WORD(r, "nuw")) {
                    r->p += 3;
                } else if (AT_WORD(r, "nusw")) {
                    r->p += 4;
                } else if (AT_WORD(r, "inrange")) {
                    r->p += 7;
                    while (*r->p && *r->p != ')') r->p++;
                    if (*r->p) r->p++;
                } else {
                    break;
                }
                skip_inline(r);
            }
            expect(r, '(');
            TypeId elem = parse_type(r);
            expect(r, ',');
            if (!parse_typed_rel(r, out)) {
                fail(r, "a constant expression we do not read");
                return false;
            }
            if (out->block_fn || out->minus) {
                fail(r, "a getelementptr constant on a block's address");
                return false;
            }
            if (!const_gep_offset(r, elem, &out->addend)) return false;
            expect(r, ')');
            return true;
        }
        case KK_BLOCKADDRESS: {
            r->p += len;
            expect(r, '(');
            skip(r);
            if (*r->p != '@') {
                fail(r, "expected a function in blockaddress");
                return false;
            }
            out->block_fn = parse_symbol(r);
            expect(r, ',');
            skip(r);
            if (*r->p != '%') {
                fail(r, "expected a block in blockaddress");
                return false;
            }
            r->p++;
            u32 name_len = 0;
            const char* name = local_name(r, &name_len);
            out->block_name = Str{name, name_len};
            expect(r, ')');
            return true;
        }
        case KK_OTHER_EXPR:
            fail(r, "a constant expression we do not read", Str{r->p, len});
            return false;
        default:
            return false;
    }
}

u32 push_addr(Reader* r, const Rel& rel) {
    ConstAddr a = {};
    a.symbol = rel.block_fn ? rel.block_fn : rel.symbol;
    a.minus = rel.minus_block_fn ? rel.minus_block_fn : rel.minus;
    a.addend = rel.addend;
    u32 index = r->m->addrs.push(a);
    if (rel.block_fn) {
        PendingBlock pending = {index, rel.block_fn, rel.block_name, false};
        r->pending_blocks.push(pending);
    }
    if (rel.minus_block_fn) {
        PendingBlock pending = {index, rel.minus_block_fn, rel.minus_block_name, true};
        r->pending_blocks.push(pending);
    }
    return index;
}

Operand rel_operand(Reader* r, TypeId type, const Rel& rel) {
    const Type& t = r->m->types.data[type];
    if (!rel.symbol && !rel.minus && !rel.block_fn && !rel.minus_block_fn) {
        if (t.kind == TY_PTR) {
            if (rel.addend == 0) return op_imm(0);
            Const c = {};
            c.kind = CK_INT;
            c.type = type;
            c.bits = static_cast<u64>(rel.addend);
            return op_const(r->m->consts.push(c));
        }
        return int_operand(r, type, static_cast<u64>(rel.addend), static_cast<u32>(t.count));
    }
    if (rel.symbol && !rel.minus && !rel.minus_block_fn && rel.addend == 0 && type == T_PTR) return op_global(rel.symbol);
    Const c = {};
    c.kind = CK_ADDR;
    c.type = type;
    c.bits = push_addr(r, rel);
    return op_const(r->m->consts.push(c));
}

Operand parse_operand(Reader* r, TypeId type, u32 loc);

// The elements of an aggregate constant, each `type value`, up to `close`.
Operand parse_aggregate(Reader* r, TypeId type, char close) {
    Module* m = r->m;
    const Type t = m->types[type];
    Scratch scratch = scratch_begin(r->scratch);
    Array<Operand> elems = {};
    elems.init(scratch.arena);
    skip(r);
    while (*r->p != close && !r->failed) {
        TypeId elem_type = parse_type(r);
        skip(r);
        elems.push(parse_operand(r, elem_type, CHAIN_END));
        skip(r);
        if (*r->p == ',') r->p++;
        skip(r);
    }
    expect(r, close);
    Operand result = 0;
    if (elems.count != t.count && !r->failed) {
        fail(r, "an aggregate constant with the wrong number of elements");
    } else {
        Const c = {};
        c.kind = CK_AGG;
        c.type = type;
        c.bits = m->const_elems.count;
        m->const_elems.append(elems.data, elems.count);
        result = op_const(m->consts.push(c));
    }
    scratch_end(scratch);
    return result;
}

// The bytes of a c"..." string, appended to Module::data.
u64 parse_c_string(Reader* r, u64* size) {
    Str raw = parse_quoted_raw(r);
    Module* m = r->m;
    u64 start = m->data.count;
    u8* out = m->data.push_n(static_cast<u32>(raw.len));
    u64 n = 0;
    for (u64 i = 0; i < raw.len;) out[n++] = static_cast<u8>(string_byte(raw, &i));
    m->data.truncate(static_cast<u32>(start + n));
    *size = n;
    return start;
}

void parse_init(Reader* r, TypeId type, u64 base, u64 offset);

// The whole number of `width` bits (up to 64) that begins at bit `at` of `bytes`.
u64 bits_at(const u8* bytes, u64 at, u64 width) {
    u64 bits = 0;
    for (u64 i = 0; i < width; ++i) bits |= u64{(bytes[(at + i) / 8] >> ((at + i) % 8)) & 1u} << i;
    return bits;
}

// `bytes` as a constant of `type`: a number, or a vector of numbers.
Operand constant_of_bytes(Reader* r, TypeId type, const u8* bytes) {
    Module* m = r->m;
    const Type t = m->types.data[type];
    Const c = {};
    c.type = type;
    if (t.kind == TY_VECTOR) {
        // (Its elements are numbers, which add nothing to const_elems themselves.)
        c.kind = CK_AGG;
        c.bits = m->const_elems.count;
        const u64 each = type_size(m, static_cast<TypeId>(t.elem));
        const Type elem = m->types.data[t.elem];
        // (Elements that are no whole bytes, "<128 x i1>", stand side by side.)
        const bool packed = elem.kind == TY_INT && elem.count <= 64 && elem.count % 8 != 0;
        for (u64 i = 0; i < t.count && !r->failed; i++) {
            if (packed) {
                m->const_elems.push(int_operand(r, static_cast<TypeId>(t.elem), bits_at(bytes, i * elem.count, elem.count), static_cast<u32>(elem.count)));
                continue;
            }
            m->const_elems.push(constant_of_bytes(r, static_cast<TypeId>(t.elem), bytes + i * each));
        }
        return op_const(m->consts.push(c));
    }
    const bool fp = t.kind == TY_FLOAT || t.kind == TY_DOUBLE || t.kind == TY_HALF;
    if (!fp && (t.kind != TY_INT || t.count > 64 || t.count % 8)) {
        fail(r, "a constant bitcast to a type that is not whole numbers of up to 64 bits");
        return 0;
    }
    u64 bits = 0;
    memcpy(&bits, bytes, fp ? t.size : t.count / 8);
    if (!fp) return int_operand(r, type, bits, static_cast<u32>(t.count));
    c.kind = CK_FP;
    c.bits = bits;
    return op_const(m->consts.push(c));
}

// At the `(` of a bitcast of numbers or a vector of them to `type`: the constant it makes.
Operand parse_constant_bitcast(Reader* r, TypeId type) {
    Module* m = r->m;
    expect(r, '(');
    const TypeId from = parse_type(r);
    const u64 size = type_size(m, from);
    if (r->failed || size > 64 || size != type_size(m, type)) {
        fail(r, "a constant bitcast we do not read");
        return 0;
    }
    // Written where the bytes of variables go, and taken away again.
    const u32 start = m->data.count, relocs = m->relocs.count;
    memset(m->data.push_n(static_cast<u32>(size)), 0, size);
    parse_init(r, from, start, 0);
    u8 bytes[64] = {};
    memcpy(bytes, m->data.data + start, size);
    m->data.truncate(start);
    if (m->relocs.count != relocs) fail(r, "a constant bitcast of an address");
    skip(r);
    if (!AT_WORD(r, "to")) {
        fail(r, "expected 'to'");
        return 0;
    }
    r->p += 2;
    parse_type(r);
    expect(r, ')');
    return r->failed ? 0 : constant_of_bytes(r, type, bytes);
}

// A value of `type` used at slot `loc` (CHAIN_END: where no value of the function may be).
Operand parse_operand(Reader* r, TypeId type, u32 loc) {
    skip_inline(r);
    char c = *r->p;
    if (c == '%') {
        r->p++;
        u32 len = 0;
        const char* name = local_name(r, &len);
        if (loc == CHAIN_END) {
            fail(r, "a value of a function where a constant must be");
            return 0;
        }
        return local_use(local_find(r, name, len, false), loc);
    }
    const Type& t = r->m->types.data[type];
    if (c == '@') {
        Rel rel = {};
        rel.symbol = parse_symbol(r);
        return rel_operand(r, type, rel);
    }
    if (is_digit(c) || c == '-') {
        if (t.kind == TY_INT) return parse_int_literal(r, type);
        if (t.kind == TY_FLOAT || t.kind == TY_DOUBLE || t.kind == TY_HALF) {
            Const k = {};
            k.kind = CK_FP;
            k.type = type;
            k.bits = parse_fp_bits(r, type);
            return op_const(r->m->consts.push(k));
        }
        fail(r, "a number where the type is not a number's");
        return 0;
    }
    if (c == '[' || c == '{') {
        r->p++;
        return parse_aggregate(r, type, c == '[' ? ']' : '}');
    }
    if (c == '<') {
        r->p++;
        if (*r->p == '{') {
            r->p++;
            Operand o = parse_aggregate(r, type, '}');
            expect(r, '>');
            return o;
        }
        return parse_aggregate(r, type, '>');
    }
    if (c == 'c' && r->p[1] == '"') {
        r->p++;
        Const k = {};
        k.kind = CK_BYTES;
        k.type = type;
        u64 size = 0;
        k.bits = parse_c_string(r, &size);
        if (size != t.count && !r->failed) fail(r, "a string constant of the wrong length");
        return op_const(r->m->consts.push(k));
    }
    u32 len = word_len(r->p);
    const KwDef* kw = len ? kw_find(r->p, len, KC_CONST) : nullptr;
    if (!kw) {
        fail(r, "expected a value", Str{r->p, min_of<u64>(static_cast<u64>(r->end - r->p), 24)});
        return 0;
    }
    if (kw->id == KK_BITCAST && t.kind != TY_PTR) {
        r->p += len;
        return parse_constant_bitcast(r, type);
    }
    switch (kw->id) {
        case KK_TRUE:
            r->p += len;
            return op_imm(1);
        case KK_FALSE:
            r->p += len;
            return op_imm(0);
        case KK_NULL:
            r->p += len;
            return op_imm(0);
        case KK_ZERO:
            r->p += len;
            return op_const(C_ZERO);
        case KK_UNDEF:
            r->p += len;
            return op_const(C_UNDEF);
        case KK_POISON:
            r->p += len;
            return op_const(C_POISON);
        case KK_NONE:
            r->p += len;
            return op_const(C_NONE_TOKEN);
        case KK_SPLAT: {
            r->p += len;
            expect(r, '(');
            TypeId elem_type = parse_type(r);
            Operand elem = parse_operand(r, elem_type, CHAIN_END);
            expect(r, ')');
            Const k = {};
            k.kind = CK_AGG;
            k.type = type;
            k.bits = r->m->const_elems.count;
            for (u64 i = 0; i < t.count; i++) r->m->const_elems.push(elem);
            return op_const(r->m->consts.push(k));
        }
        case KK_ASM: {
            const char* start = r->p;
            r->p += len;
            skip_inline(r);
            while (is_ident(*r->p)) {  // sideeffect, alignstack, inteldialect, unwind
                r->p += word_len(r->p);
                skip_inline(r);
            }
            parse_quoted_raw(r);
            expect(r, ',');
            parse_quoted_raw(r);
            Const k = {};
            k.kind = CK_ASM;
            k.type = type;
            k.bits = r->m->asms.push(Str{start, static_cast<u64>(r->p - start)});
            return op_const(r->m->consts.push(k));
        }
        default: {
            Rel rel = {};
            if (!parse_rel(r, &rel)) {
                fail(r, "expected a value", Str{r->p, len});
                return 0;
            }
            return rel_operand(r, type, rel);
        }
    }
}

// ---- initializers ---------------------------------------------------------------------------------

void write_le(u8* at, u64 value, u64 bytes) {
    for (u64 i = 0; i < bytes && i < 8; i++) at[i] = static_cast<u8>(value >> (8 * i));
}

void push_reloc(Reader* r, u64 offset, const Rel& rel, u64 bytes) {
    Module* m = r->m;
    if (offset > 0xFFFFFFFFull) {
        fail(r, "an address more than 4 GB into a variable");
        return;
    }
    Reloc reloc = {};
    reloc.offset = static_cast<u32>(offset);
    if (bytes == 8 && !rel.minus && !rel.block_fn && !rel.minus_block_fn) {
        reloc.symbol = rel.symbol;
        reloc.addend = rel.addend;
    } else {
        RareReloc rare = {};
        rare.addr.symbol = rel.block_fn ? rel.block_fn : rel.symbol;
        rare.addr.minus = rel.minus_block_fn ? rel.minus_block_fn : rel.minus;
        rare.addr.addend = rel.addend;
        rare.size = static_cast<u32>(bytes);
        u32 index = m->rare_relocs.push(rare);
        reloc.symbol = RELOC_RARE | index;
        if (rel.block_fn) {
            PendingBlock pending = {RELOC_RARE | index, rel.block_fn, rel.block_name, false};
            r->pending_blocks.push(pending);
        }
        if (rel.minus_block_fn) {
            PendingBlock pending = {RELOC_RARE | index, rel.minus_block_fn, rel.minus_block_name, true};
            r->pending_blocks.push(pending);
        }
    }
    m->relocs.push(reloc);
}

// A constant of `type` written into the variable's bytes (`base` in Module::data) at `offset`.
void parse_init(Reader* r, TypeId type, u64 base, u64 offset) {
    Module* m = r->m;
    skip(r);
    const Type t = type_get(m, type);
    char c = *r->p;
    if (t.kind == TY_INT && (is_digit(c) || c == '-')) {
        u64 bytes = (t.count + 7) / 8;
        const char* p = r->p;
        bool negative = *p == '-';
        if (negative) p++;
        u64 v = 0;
        u32 digits = 0;
        while (is_digit(*p) && digits < 18) {
            v = v * 10 + static_cast<u64>(*p++ - '0');
            digits++;
        }
        if (!is_digit(*p) && digits) [[likely]] {
            r->p = p;
            if (negative) v = 0 - v;
            if (t.count < 64) v &= (u64{1} << t.count) - 1;
            u8* at = m->data.data + base + offset;
            write_le(at, v, bytes);
            if (bytes > 8 && negative) memset(at + 8, 0xFF, bytes - 8);
            if (bytes > 8 && negative && t.count % 8) at[bytes - 1] &= static_cast<u8>((1u << (t.count % 8)) - 1);
            return;
        }
        BigInt big = {};
        parse_big_int(r, &big);
        u8* at = m->data.data + base + offset;
        for (u64 i = 0; i < bytes; i++) {
            u64 word = i / 8 < big.count ? big.words[i / 8] : (big.negative ? ~u64{0} : 0);
            at[i] = static_cast<u8>(word >> (8 * (i % 8)));
        }
        if (t.count % 8) at[bytes - 1] &= static_cast<u8>((1u << (t.count % 8)) - 1);
        return;
    }
    if ((t.kind == TY_FLOAT || t.kind == TY_DOUBLE || t.kind == TY_HALF) && (is_digit(c) || c == '-')) {
        u64 bits = parse_fp_bits(r, type);
        write_le(m->data.data + base + offset, bits, t.size);
        return;
    }
    if (c == '[' || c == '{' || c == '<') {
        r->p++;
        bool packed_struct = c == '<' && *r->p == '{';
        if (packed_struct) r->p++;
        char close = c == '[' ? ']' : (c == '{' || packed_struct) ? '}' : '>';
        if (t.kind != TY_STRUCT && t.kind != TY_ARRAY && t.kind != TY_VECTOR) {
            fail(r, "an aggregate constant for a type that is not one");
            return;
        }
        u64 elem_size = t.kind == TY_STRUCT ? 0 : type_size(m, static_cast<TypeId>(t.elem));
        if (t.kind == TY_VECTOR && m->types[t.elem].kind == TY_INT && m->types[t.elem].count % 8) {
            fail(r, "a vector constant of integers that are not whole bytes, in a variable");
            return;
        }
        u64 index = 0;
        skip(r);
        while (*r->p != close && !r->failed) {
            if (index >= t.count) {
                fail(r, "an aggregate constant with too many elements");
                return;
            }
            TypeId elem_type = 0;
            // (The element's type is written before each element: read past it quickly when it is the usual one.)
            elem_type = parse_type(r);
            u64 elem_offset = t.kind == TY_STRUCT ? m->member_offsets.data[t.elem + index] : index * elem_size;
            parse_init(r, elem_type, base, offset + elem_offset);
            index++;
            skip(r);
            if (*r->p == ',') r->p++;
            skip(r);
        }
        expect(r, close);
        if (packed_struct) expect(r, '>');
        if (index != t.count && !r->failed) fail(r, "an aggregate constant with too few elements");
        return;
    }
    if (c == 'c' && r->p[1] == '"') {
        r->p++;
        Str raw = parse_quoted_raw(r);
        u8* out = m->data.data + base + offset;
        u64 n = 0;
        for (u64 i = 0; i < raw.len;) {
            const u8 byte = static_cast<u8>(string_byte(raw, &i));
            if (n >= t.size) {
                fail(r, "a string constant longer than its type");
                return;
            }
            out[n++] = byte;
        }
        return;
    }
    if (AT_WORD(r, "splat")) {
        r->p += 5;
        expect(r, '(');
        TypeId elem_type = parse_type(r);
        u64 elem_size = type_size(m, elem_type);
        parse_init(r, elem_type, base, offset);
        expect(r, ')');
        for (u64 i = 1; i < t.count; i++) memcpy(m->data.data + base + offset + i * elem_size, m->data.data + base + offset, elem_size);
        return;
    }
    if (AT_WORD(r, "bitcast")) {
        // The bytes are the same whatever the type.
        r->p += 7;
        expect(r, '(');
        const TypeId from = parse_type(r);
        if (!r->failed && type_size(m, from) != type_size(m, type)) fail(r, "a bitcast between types of two sizes");
        if (r->failed) return;
        parse_init(r, from, base, offset);
        skip(r);
        if (!AT_WORD(r, "to")) {
            fail(r, "expected 'to'");
            return;
        }
        r->p += 2;
        parse_type(r);
        expect(r, ')');
        return;
    }
    Rel rel = {};
    if (!parse_rel(r, &rel)) {
        if (!r->failed) fail(r, "expected a constant", Str{r->p, min_of<u64>(static_cast<u64>(r->end - r->p), 24)});
        return;
    }
    u64 bytes = t.kind == TY_PTR ? 8 : (t.count + 7) / 8;
    if (t.kind != TY_PTR && t.kind != TY_INT) {
        if (rel.symbol || rel.block_fn || rel.addend) fail(r, "an address or an integer for a type that holds neither");
        return;  // zeroinitializer, undef, poison: the bytes are zero already
    }
    if (rel.symbol || rel.block_fn) {
        if (bytes != 8 && bytes != 4) {
            fail(r, "an address in an integer that is not 32 or 64 bits");
            return;
        }
        push_reloc(r, offset, rel, bytes);
    } else {
        write_le(m->data.data + base + offset, static_cast<u64>(rel.addend), bytes);
    }
}

// ---- attributes -----------------------------------------------------------------------------------

// At '(': past the matching ')'.
void skip_parens(Reader* r) {
    u32 depth = 0;
    do {
        char c = *r->p;
        if (c == 0) {
            fail(r, "parentheses that do not close");
            return;
        }
        if (c == '"') {
            parse_quoted_raw(r);
            continue;
        }
        if (c == '(') depth++;
        if (c == ')') depth--;
        r->p++;
    } while (depth);
}

u32 intern_param_attr(Reader* r, Str text, u32 flags, TypeId type, u32 align) {
    Module* m = r->m;
    StrId id = strtab_intern(&m->strings, text);
    if (id.value >= m->attr_of_text.count) {
        u32 old = m->attr_of_text.count;
        u32 grown = max_of(id.value + 1, old * 2);
        memset(m->attr_of_text.push_n(grown - old), 0, u64{grown - old} * sizeof(u32));
    }
    u32* slot = &m->attr_of_text.data[id.value];
    if (*slot == 0) {
        ParamAttr attr = {id, flags, type, align};
        *slot = m->param_attrs.push(attr);
    }
    return *slot;
}

// Parameter (or result) attributes, as far as they go on this line; 0 when there are none.
u32 parse_param_attrs(Reader* r) {
    skip_inline(r);
    const char* start = r->p;
    const char* last = start;
    u32 flags = 0, align = 0;
    TypeId type = 0;
    for (;;) {
        char c = *r->p;
        // (What follows the attributes: a value, a type, the end of a parameter.)
        if (c < 'a' || c > 'z') break;
        u32 len = word_len(r->p);
        const KwDef* kw = kw_find(r->p, len, KC_PATTR);
        if (!kw) break;
        r->p += len;
        flags |= kw->aux;
        if (kw->id == PF_TYPE) {
            skip_inline(r);
            if (*r->p == '(') {
                r->p++;
                type = parse_type(r);
                expect(r, ')');
            }
        } else if (kw->id == PF_PARENS) {
            skip_inline(r);
            if (*r->p == '(') skip_parens(r);
        } else if (kw->id == PF_ALIGN) {
            skip_inline(r);
            if (*r->p == '(') {
                r->p++;
                align = static_cast<u32>(parse_u64(r));
                expect(r, ')');
            } else {
                align = static_cast<u32>(parse_u64(r));
            }
        }
        last = r->p;
        skip_inline(r);
    }
    if (last == start) return 0;
    return intern_param_attr(r, Str{start, static_cast<u64>(last - start)}, flags, type, align);
}

// Function attributes after a parameter list, on this line: keywords, "strings", #groups. 0 when none.
u32 parse_fn_attrs(Reader* r) {
    Module* m = r->m;
    skip_inline(r);
    const char* start = r->p;
    const char* last = start;
    for (;;) {
        char c = *r->p;
        if (c == '#') {
            r->p++;
            while (is_digit(*r->p)) r->p++;
        } else if (c == '"') {
            parse_quoted_raw(r);
            if (*r->p == '=') {
                r->p++;
                parse_quoted_raw(r);
            }
        } else if (c >= 'a' && c <= 'z') {
            u32 len = word_len(r->p);
            const KwDef* kw = kw_find(r->p, len, KC_FATTR);
            if (!kw) break;
            // (`align N` after the attributes is the function's own alignment, and `alignstack` needs its parentheses.)
            r->p += len;
            const char* word_end = r->p;
            skip_inline(r);
            if (*r->p == '(') {
                skip_parens(r);
            } else {
                r->p = word_end;
            }
        } else {
            break;
        }
        last = r->p;
        skip_inline(r);
    }
    r->p = last;
    if (last == start) return 0;
    StrId id = strtab_intern(&m->strings, Str{start, static_cast<u64>(last - start)});
    if (id.value >= m->attr_of_text.count) {
        u32 old = m->attr_of_text.count;
        u32 grown = max_of(id.value + 1, old * 2);
        memset(m->attr_of_text.push_n(grown - old), 0, u64{grown - old} * sizeof(u32));
    }
    // (A text can be both a parameter's and a function's attributes ("nofree"): the function's entry has the high bit.)
    u32* slot = &m->attr_of_text.data[id.value];
    if (*slot == 0 || !(*slot & 0x80000000)) {
        // Parameter attribute texts and function attribute texts are told apart by where they are found.
        for (u32 i = 1; i < m->fn_attrs.count; i++) {
            if (m->fn_attrs.data[i].text == id) return i;
        }
        FnAttr attr = {id, 0};
        u32 index = m->fn_attrs.push(attr);
        if (*slot == 0) *slot = 0x80000000 | index;
        return index;
    }
    return *slot & 0x7FFFFFFF;
}

// What a target feature lets the code generator use, itself and what every processor with it has.
struct Feature {
    const char* name;
    u32 len;
    u32 flags;
};
constexpr Feature FEATURES[] = {
    {"+ssse3", 6, FA_SSSE3},
    {"+sse4.1", 7, FA_SSSE3 | FA_SSE41},
    {"+sse4.2", 7, FA_SSSE3 | FA_SSE41 | FA_SSE42},
    {"+avx", 4, FA_SSSE3 | FA_SSE41 | FA_SSE42 | FA_AVX},
    {"+f16c", 5, FA_SSSE3 | FA_SSE41 | FA_SSE42 | FA_F16C},
    {"+popcnt", 7, FA_POPCNT},
};

// The FA_* flags the words of `text` set, groups followed.
u32 fn_attr_flags(Module* m, Str text, u32 depth) {
    u32 flags = 0;
    const char* p = text.data;
    const char* end = text.data + text.len;
    while (p < end) {
        if (*p == '#') {
            u32 group = 0;
            p++;
            while (p < end && is_digit(*p)) group = group * 10 + static_cast<u32>(*p++ - '0');
            if (depth == 0 && group < m->attr_groups.count && m->attr_groups.data[group].data) flags |= fn_attr_flags(m, m->attr_groups.data[group], 1);
        } else if (*p == '"') {
            p++;
            static constexpr char features[] = "target-features\"";
            if (static_cast<u64>(end - p) >= sizeof(features) - 1 && memcmp(p, features, sizeof(features) - 1) == 0) flags |= FA_FEATURES;
            for (; p < end && *p != '"'; p++) {
                if (*p != '+') continue;
                for (const Feature& f : FEATURES) {
                    if (static_cast<u64>(end - p) >= f.len && memcmp(p, f.name, f.len) == 0) flags |= f.flags;
                }
            }
            p++;
        } else if (is_ident(*p)) {
            u32 len = 0;
            while (p + len < end && is_ident(p[len])) len++;
            char padded[48] = {};
            if (len < 40) {
                memcpy(padded, p, len);
                if (const KwDef* kw = kw_find(padded, len, KC_FATTR)) flags |= kw->aux;
            }
            p += len;
        } else {
            p++;
        }
    }
    return flags;
}

// ---- instructions ---------------------------------------------------------------------------------

inline void xpush(Reader* r, u32 word) { r->m->extra.push(word); }
// A value pushed on the extra words, chained there if it is not defined yet.
inline void xpush_operand(Reader* r, TypeId type) {
    u32 loc = next_extra_loc(r);
    u32* slot = r->m->extra.push_n(1);
    u32 at = static_cast<u32>(slot - r->m->extra.data);
    Operand o = parse_operand(r, type, loc);
    r->m->extra.data[at] = o;
}

// The way a conditional branch seldom goes, by the weights written after it: BR_SELDOM_*, or 0. (Those in a node by itself,
// "!prof !5", say nothing: our frontend writes them here.)
u16 branch_weights(const char* p) {
    constexpr Str start = str_lit(", !prof !{!\"branch_weights\", i32 ");
    if (*p != ',' || strncmp(p, start.data, start.len) != 0) return 0;
    p += start.len;
    u64 weights[2] = {};
    for (u32 k = 0; k < 2; k++) {
        for (; is_digit(*p) && weights[k] <= 0xFFFFFFFF; p++) weights[k] = weights[k] * 10 + static_cast<u64>(*p - '0');
        if (k == 0 && strncmp(p, ", i32 ", 6) != 0) return 0;
        if (k == 0) p += 6;
    }
    if (*p != '}') return 0;
    constexpr u64 SELDOM = 64;  // one time in so many
    return weights[0] * SELDOM <= weights[1] ? u16{BR_SELDOM_YES} : weights[1] * SELDOM <= weights[0] ? u16{BR_SELDOM_NO} : u16{0};
}

// `, align N` and metadata attachments after an instruction; then the line must end.
inline void end_of_inst(Reader* r) {
    skip_inline(r);
    char c = *r->p;
    if (c == '\n') [[likely]] {
        r->p++;
        return;
    }
    while (*r->p == ',') {
        r->p++;
        skip_inline(r);
        if (*r->p != '!') {
            fail(r, "unexpected text after an instruction", Str{r->p, 24});
            return;
        }
        // !name !node, where the node is a number, !{...} or !DIName(...).
        r->p++;
        u32 name_len = word_len(r->p);
        bool dbg = name_len == 3 && memcmp(r->p, "dbg", 3) == 0;
        r->p += name_len;
        skip_inline(r);
        if (*r->p == '!') {
            r->p++;
            if (dbg) r->loc = md_ref(Str{r->p - 1, static_cast<u64>(r->end - r->p) + 1});
            if (*r->p == '{') {
                u32 depth = 0;
                do {
                    if (*r->p == '{') depth++;
                    if (*r->p == '}') depth--;
                    if (!*r->p) break;
                    r->p++;
                } while (depth);
            } else {
                r->p += word_len(r->p);
                if (*r->p == '(') skip_parens(r);
            }
        }
        skip_inline(r);
    }
    if (*r->p == ';') {
        while (*r->p && *r->p != '\n') r->p++;
    }
    if (*r->p == '\r') r->p++;
    if (*r->p == '\n') {
        r->p++;
    } else if (*r->p && *r->p != '}') {
        fail(r, "unexpected text after an instruction", Str{r->p, min_of<u64>(static_cast<u64>(r->end - r->p), 24)});
    }
}

// `, align N` when it is next: log2 of N plus one, else 0.
inline u16 parse_align_suffix(Reader* r) {
    skip_inline(r);
    if (r->p[0] != ',') return 0;
    const char* p = r->p + 1;
    while (*p == ' ') p++;
    if (memcmp(p, "align ", 6) != 0) return 0;
    r->p = p + 6;
    u64 align = parse_u64(r);
    if (!is_pow2(align) || align > (u64{1} << 32)) {
        fail(r, "an alignment that is not a power of two");
        return 0;
    }
    u16 log2 = 0;
    while ((u64{1} << log2) < align) log2++;
    return static_cast<u16>(log2 + 1);
}

u8 parse_ordering(Reader* r) {
    skip_inline(r);
    u32 len = word_len(r->p);
    const KwDef* kw = len ? kw_find(r->p, len, KC_ORDER) : nullptr;
    if (!kw) {
        fail(r, "expected an atomic ordering");
        return 0;
    }
    r->p += len;
    return static_cast<u8>(kw->id);
}

// `syncscope("...")` before an ordering. Whether it is "singlethread", which matters to a fence; on others it is as if it
// were not there.
bool parse_syncscope(Reader* r) {
    skip_inline(r);
    if (!AT_WORD(r, "syncscope")) return false;
    r->p += 9;
    skip_inline(r);
    const bool thread = memcmp(r->p, "(\"singlethread\")", 16) == 0;
    if (*r->p == '(') skip_parens(r);
    return thread;
}

// The flag words before an instruction's type.
u16 parse_flags(Reader* r, u8 op) {
    u16 flags = 0;
    for (;;) {
        skip_inline(r);
        char c = *r->p;
        if (c == 'i' && is_digit(r->p[1])) return flags;  // the type: the usual way out
        if (c < 'a' || c > 'z') return flags;
        u32 len = word_len(r->p);
        const KwDef* kw = kw_find(r->p, len, KC_FLAG);
        if (!kw) return flags;
        r->p += len;
        switch (kw->id) {
            case KF_NUW: flags |= (op == OP_GEP ? u16{GEP_NUW} : u16{F_NUW}); break;
            case KF_NSW: flags |= F_NSW; break;
            case KF_EXACT: flags |= F_EXACT; break;
            case KF_DISJOINT: flags |= F_DISJOINT; break;
            case KF_NNEG: flags |= F_NNEG; break;
            case KF_SAMESIGN: flags |= F_SAMESIGN; break;
            case KF_FAST: flags |= 127; break;
            case KF_REASSOC: flags |= FM_REASSOC; break;
            case KF_NNAN: flags |= FM_NNAN; break;
            case KF_NINF: flags |= FM_NINF; break;
            case KF_NSZ: flags |= FM_NSZ; break;
            case KF_ARCP: flags |= FM_ARCP; break;
            case KF_CONTRACT: flags |= FM_CONTRACT; break;
            case KF_AFN: flags |= FM_AFN; break;
            case KF_INBOUNDS: flags |= GEP_INBOUNDS; break;
            case KF_NUSW: flags |= GEP_NUSW; break;
        }
    }
}

// At `!"text"`, the value of a metadata argument: the text.
Str parse_metadata_string(Reader* r) {
    skip(r);
    if (r->p[0] != '!' || r->p[1] != '"') {
        fail(r, "a call with a metadata argument");
        return Str{};
    }
    r->p++;
    return parse_quoted_raw(r);
}

TypeId parse_pointer_type(Reader* r);
Operand parse_address(Reader* r, u32 loc);
inline void push_inst(Reader* r, const Inst& inst) { r->m->insts.push(inst); }

// The arguments of llvm.experimental.constrained.<name>. True: it was one with an instruction, which
// `inst` now is. False: it is a function, and `callee` the plain one.
bool parse_constrained(Reader* r, Inst* inst, Str name, Operand* callee) {
    static constexpr struct { const char* name; u8 op; } ops[] = {
        {"fadd", OP_FADD}, {"fsub", OP_FSUB}, {"fmul", OP_FMUL}, {"fdiv", OP_FDIV}, {"frem", OP_FREM}, {"fcmp", OP_FCMP}, {"fcmps", OP_FCMP}, {"fptosi", OP_FPTOSI},
        {"fptoui", OP_FPTOUI}, {"sitofp", OP_SITOFP}, {"uitofp", OP_UITOFP}, {"fpext", OP_FPEXT}, {"fptrunc", OP_FPTRUNC}};
    u64 dot = 0;
    while (dot < name.len && name.data[dot] != '.') dot++;
    u8 op = 0;
    for (const auto& known : ops) {
        if (strlen(known.name) == dot && memcmp(known.name, name.data, dot) == 0) op = known.op;
    }
    if (!op) {
        // (Calls other intrinsics by their plain names.)
        char* plain = push_array<char>(r->scratch, name.len + 5);
        memcpy(plain, "llvm.", 5);
        memcpy(plain + 5, name.data, name.len);
        *callee = op_global(symbol_for(r, Str{plain, name.len + 5}));
        return false;
    }
    inst->op = op;
    inst->a = 0;
    expect(r, '(');
    skip(r);
    TypeId type = parse_type(r);
    parse_param_attrs(r);
    inst->a = parse_operand(r, type, next_inst_loc(r, FIELD_A));
    if (op <= OP_FREM || op == OP_FCMP) {
        inst->type = type;
        expect(r, ',');
        skip(r);
        parse_type(r);
        parse_param_attrs(r);
        inst->b = parse_operand(r, type, next_inst_loc(r, FIELD_B));
    } else {
        inst->b = type;
    }
    while (accept(r, ',') && !r->failed) {
        skip(r);
        parse_type(r);
        Str text = parse_metadata_string(r);
        const KwDef* predicate = op == OP_FCMP && text.len && text.data[0] != 'f' ? kw_find(text.data, static_cast<u32>(text.len), KC_PRED) : nullptr;
        if (!predicate) continue;
        inst->sub = static_cast<u8>(predicate->id);
        if (inst->sub >= P_UGT && inst->sub <= P_ULE) inst->sub = static_cast<u8>(inst->sub - P_UGT + P_FUGT);
    }
    expect(r, ')');
    parse_fn_attrs(r);
    return true;
}

// The arguments of llvm.ucmp and llvm.scmp, which are -1, 0 or 1 as the first is less, the same or more. They are read as
// what makes that: whether it is more, less whether it is less. `inst` is the last instruction of it.
void parse_three_way(Reader* r, Inst* inst, TypeId type, bool sign) {
    Module* m = r->m;
    Operand sides[2] = {};
    TypeId of = 0;
    expect(r, '(');
    for (u32 k = 0; k < 2; k++) {
        if (k) expect(r, ',');
        skip(r);
        of = parse_type(r);
        parse_param_attrs(r);
        // (Named by an instruction of its own: it is used twice, and may be a value that is not read yet.)
        Inst same = {};
        same.op = OP_FREEZE;
        same.type = of;
        same.a = parse_operand(r, of, next_inst_loc(r, FIELD_A));
        push_inst(r, same);
        sides[k] = op_value(m->insts.count - r->fn.first_inst);
    }
    expect(r, ')');
    parse_fn_attrs(r);
    const Type t = m->types.data[of];
    const TypeId truth = t.kind == TY_VECTOR ? type_vector(m, T_I1, t.count) : TypeId{T_I1};
    Operand ways[2] = {};
    for (u32 k = 0; k < 2; k++) {
        Inst compare = {};
        compare.op = OP_ICMP;
        compare.sub = k ? (sign ? P_SLT : P_ULT) : (sign ? P_SGT : P_UGT);
        compare.type = of;
        compare.a = sides[0];
        compare.b = sides[1];
        push_inst(r, compare);
        Inst number = {};
        number.op = OP_ZEXT;
        number.type = type;
        number.a = op_value(m->insts.count - r->fn.first_inst);
        number.b = truth;
        push_inst(r, number);
        ways[k] = op_value(m->insts.count - r->fn.first_inst);
    }
    inst->op = OP_SUB;
    inst->type = type;
    inst->flags = 0;
    inst->a = ways[0];
    inst->b = ways[1];
}

// The arguments of a call after its "(", up to its ")": pushed as CallArgs, and counted. Those of a `constrained` intrinsic that
// say what an optimiser may not do are left out. False when it failed.
bool parse_call_args(Reader* r, Inst* inst, bool intrinsic, bool constrained, u32* arg_count) {
    Module* m = r->m;
    skip(r);
    while (*r->p != ')' && !r->failed) {
        if (r->p[0] == '.' && r->p[1] == '.' && r->p[2] == '.') {
            // (A musttail call of a variadic function forwards them.)
            inst->flags |= CALL_FORWARDS_VARARGS;
            r->p += 3;
            skip(r);
            continue;
        }
        TypeId arg_type = parse_pointer_type(r);
        if (arg_type == T_METADATA) {
            if (constrained) {
                parse_metadata_string(r);
                skip(r);
                if (*r->p == ',') r->p++;
                skip(r);
                continue;
            }
            fail(r, "a call with a metadata argument");
            return false;
        }
        u32 attrs = parse_param_attrs(r);
        u32 loc = next_extra_loc(r);
        u32* words = m->extra.push_n(CALL_ARG_WORDS);
        u32 at = static_cast<u32>(words - m->extra.data);
        Operand value = 0;
        if (intrinsic && narrow_space(r->space)) {
            // (llvm.memcpy.p0.p270 and the like take an address like any other here.)
            value = parse_address(r, loc);
            arg_type = T_PTR;
        } else {
            value = parse_operand(r, arg_type, loc);
        }
        CallArg arg = {value, arg_type, attrs};
        memcpy(m->extra.data + at, &arg, sizeof(arg));
        ++*arg_count;
        skip(r);
        if (*r->p == ',') r->p++;
        skip(r);
    }
    return true;
}

// The plain function that a constrained intrinsic is now a call of, which the module may not declare: by the arguments of the
// call whose words are at `header_at`.
void declare_called(Reader* r, u32 symbol_at, TypeId type, u32 header_at, u32 arg_count) {
    Module* m = r->m;
    Scratch scratch = scratch_begin(r->scratch);
    TypeId* members = push_array<TypeId>(scratch.arena, arg_count + 1);
    members[0] = type;
    for (u32 k = 0; k < arg_count; k++) members[k + 1] = m->extra.data[header_at + CALL_WORDS + k * CALL_ARG_WORDS + 1];
    Symbol* symbol = &m->symbols.data[symbol_at];
    symbol->kind = SYM_FUNCTION;
    symbol->linkage = L_EXTERNAL;
    symbol->intrinsic = I_OTHER;
    symbol->type = type_function(m, members, arg_count + 1, false);
    scratch_end(scratch);
}

// (The words of a call's header whose places are given by number: 0, 5, 6 and 7.)
static_assert(offsetof(CallWords, callee) == 0 && offsetof(CallWords, funclet) == 20 && offsetof(CallWords, normal) == 24 && offsetof(CallWords, unwind) == 28);

// Passes over operand bundles, `["tag"(...), ...]`: those of llvm.assume say what an optimiser may believe.
void skip_bundles(Reader* r) {
    do {
        r->p++;
        skip(r);
        parse_quoted_raw(r);
        skip(r);
        skip_parens(r);
        skip(r);
    } while (*r->p == ',' && !r->failed);
    expect(r, ']');
}

// The operand bundle of a call: only `["funclet"(token %pad)]` means something to us. False when it failed.
bool parse_funclet(Reader* r, u32 header_at, CallWords* words) {
    r->p++;
    skip(r);
    Str tag = parse_quoted_raw(r);
    if (!(tag.len == 7 && memcmp(tag.data, "funclet", 7) == 0)) {
        fail(r, "an operand bundle we do not read", tag);
        return false;
    }
    expect(r, '(');
    TypeId token = parse_type(r);
    // (The pad is always defined before the call it holds, so there is no link to leave here.)
    u32 funclet_loc = LOC_EXTRA | (header_at - r->fn.first_extra + 5);
    words->funclet = parse_operand(r, token, funclet_loc);
    expect(r, ')');
    expect(r, ']');
    return true;
}

// Where an invoke goes on: `to label %normal unwind label %pad`. False when it failed.
bool parse_invoke_ends(Reader* r, u32 header_at, CallWords* words) {
    skip(r);
    if (!AT_WORD(r, "to")) {
        fail(r, "expected 'to' in an invoke");
        return false;
    }
    r->p += 2;
    u32 base = header_at - r->fn.first_extra;
    words->normal = parse_label(r, LOC_EXTRA | (base + 6));
    skip(r);
    if (!AT_WORD(r, "unwind")) {
        fail(r, "expected 'unwind' in an invoke");
        return false;
    }
    r->p += 6;
    words->unwind = parse_label(r, LOC_EXTRA | (base + 7));
    return true;
}

// A call or invoke after its word (and after any `tail`): the instruction is filled, its extra words pushed.
// False when the call is one the module does not keep (a debug intrinsic's).
bool parse_call(Reader* r, Inst* inst) {
    Module* m = r->m;
    inst->flags = parse_flags(r, OP_CALL);  // fast-math flags
    u32 cconv = 0;
    skip_inline(r);
    if (*r->p >= 'a' && *r->p <= 'z' && !(r->p[0] == 'i' && is_digit(r->p[1]))) {
        u32 len = word_len(r->p);
        if (const KwDef* kw = kw_find(r->p, len, KC_CCONV)) {
            r->p += len;
            cconv = kw->id;
            if (cconv == 0xFFFF) cconv = static_cast<u32>(parse_u64(r));
        }
    }
    u32 ret_attrs = parse_param_attrs(r);
    skip_inline(r);
    if (AT_WORD(r, "addrspace")) {
        r->p += 9;
        skip_parens(r);
    }
    TypeId type = parse_type(r);
    TypeId fn_type = 0;
    if (m->types.data[type].kind == TY_FUNCTION) [[unlikely]] {
        fn_type = type;
        type = m->type_members[m->types.data[type].elem];
    }
    inst->type = type;
    inst->a = extra_here(r);
    u32 header_loc = next_extra_loc(r);
    u32 header_at = m->extra.count;
    m->extra.push_n(CALL_WORDS);
    skip_inline(r);
    Operand callee = 0;
    bool debug_call = false, intrinsic = false, constrained = false, runtime_check = false;
    if (*r->p == '@') [[likely]] {
        u32 symbol = parse_symbol(r);
        callee = op_global(symbol);
        // (llvm.dbg.declare and its kin: named by their text here, as the symbol may be declared later.)
        Str name = strtab_get(&m->strings, m->symbols.data[symbol].name);
        if (name.len > 9 && memcmp(name.data, "llvm.", 5) == 0) {
            intrinsic = true;
            debug_call = memcmp(name.data, "llvm.dbg.", 9) == 0 || str_eq(name, str_lit("llvm.experimental.noalias.scope.decl")) || str_eq(name, str_lit("llvm.codeview.annotation"));
            runtime_check = str_eq(name, str_lit("llvm.allow.runtime.check"));
            if (inst->op == OP_CALL && (memcmp(name.data, "llvm.ucmp.", 10) == 0 || memcmp(name.data, "llvm.scmp.", 10) == 0)) {
                m->extra.truncate(header_at);
                parse_three_way(r, inst, type, name.data[5] == 's');
                return !r->failed;
            }
            constexpr u32 CONSTRAINED = 30;
            if (name.len > CONSTRAINED && memcmp(name.data, "llvm.experimental.constrained.", CONSTRAINED) == 0) {
                // The strict forms of floating point: the same operation, with arguments that say what an
                // optimiser may not do to it. Nothing here moves or removes floating point.
                if (parse_constrained(r, inst, Str{name.data + CONSTRAINED, name.len - CONSTRAINED}, &callee)) {
                    m->extra.truncate(header_at);
                    return !r->failed;
                }
                constrained = true;
            }
        }
    } else {
        callee = parse_operand(r, T_PTR, header_loc);  // (CallWords::callee is the header's first word)
    }
    skip_inline(r);
    if (*r->p != '(') {
        fail(r, "expected '(' after a call's callee");
        return false;
    }
    if (runtime_check) {
        // (Whether to make a check that a build may leave out: always.)
        skip_parens(r);
        parse_fn_attrs(r);
        m->extra.truncate(header_at);
        inst->op = OP_FREEZE;
        inst->a = op_imm(1);
        return !r->failed;
    }
    if (debug_call) {
        if (str_eq(strtab_get(&m->strings, m->symbols.data[op_payload(callee)].name), str_lit("llvm.dbg.declare"))) read_debug_var(r);
        skip_parens(r);
        m->extra.truncate(header_at);
        return false;
    }
    r->p++;
    u32 arg_count = 0;
    if (!parse_call_args(r, inst, intrinsic, constrained, &arg_count)) return false;
    expect(r, ')');
    if (constrained && !m->symbols.data[op_payload(callee)].kind) declare_called(r, op_payload(callee), type, header_at, arg_count);
    CallWords words = {};
    words.callee = callee;
    words.fn_type = fn_type;
    words.ret_attrs = ret_attrs;
    words.fn_attrs = parse_fn_attrs(r);
    words.arg_count = arg_count;
    words.cconv = cconv;
    words.normal = words.unwind = NO_BLOCK;
    skip_inline(r);
    if (*r->p == '[') {
        if (intrinsic && str_eq(symbol_name(m, op_payload(callee)), str_lit("llvm.assume"))) {
            skip_bundles(r);
            memcpy(m->extra.data + header_at, &words, sizeof(words));
            return !r->failed;
        }
        if (!parse_funclet(r, header_at, &words)) return false;
    }
    if (inst->op == OP_INVOKE && !parse_invoke_ends(r, header_at, &words)) return false;
    // (The callee, funclet and blocks may have left links in the header's slots: those are what is stored.)
    memcpy(m->extra.data + header_at, &words, sizeof(words));
    return true;
}

// The arguments of a pad: `[type value, ...]`, pushed as n, then pairs.
void parse_pad_args(Reader* r) {
    Module* m = r->m;
    expect(r, '[');
    u32 count_at = m->extra.count;
    xpush(r, 0);
    u32 count = 0;
    skip(r);
    while (*r->p != ']' && !r->failed) {
        TypeId type = parse_type(r);
        xpush(r, type);
        xpush_operand(r, type);
        count++;
        skip(r);
        if (*r->p == ',') r->p++;
        skip(r);
    }
    expect(r, ']');
    m->extra.data[count_at] = count;
}

// The flag of a load or store for the type of its address.
u16 segment_flag(Reader* r, TypeId pointer) {
    const Type& t = r->m->types[pointer];
    if (t.kind != TY_PTR && !narrow_space(r->space)) {
        fail(r, "a load or store through something that is not a pointer we know");
        return 0;
    }
    return t.kind != TY_PTR ? u16{0} : t.count == 256 ? u16{MEM_GS} : t.count == 257 ? u16{MEM_FS} : u16{0};
}

// After an operand: steps to the next one if the instruction has one. A metadata attachment
// (`, !dbg !5`) is not one: end_of_inst skips it.
inline bool next_operand(Reader* r) {
    skip_inline(r);
    if (*r->p != ',') return false;
    const char* p = r->p + 1;
    while (*p == ' ') p++;
    if (*p == '!') return false;
    r->p = p;
    return true;
}

// The indices of an OP_GEP whose base is pushed already.
void parse_gep_indices(Reader* r, Inst* inst) {
    u32 count = 0;
    while (next_operand(r)) {
        TypeId index_type = parse_type(r);
        if (r->m->types.data[index_type].kind != TY_INT) {
            fail(r, "a getelementptr with a vector index");
            return;
        }
        xpush(r, index_type);
        xpush_operand(r, index_type);
        count++;
    }
    inst->b = count;
}

// Of a pointer that is an address in this instruction: `ptr addrspace(270)` and the like say so in Reader::space.
TypeId parse_pointer_type(Reader* r) {
    r->space = 0;
    return parse_type(r);
}

// The operand after parse_pointer_type: an address of 64 bits, which a 32-bit one is made into first.
Operand parse_address(Reader* r, u32 loc) {
    if (!narrow_space(r->space)) [[likely]] return parse_operand(r, T_PTR, loc);
    Inst wide = {};
    wide.op = r->space == 270 ? OP_SEXT : OP_ZEXT;
    wide.type = T_I64;
    wide.b = T_I32;
    wide.a = parse_operand(r, T_I32, next_inst_loc(r, FIELD_A));
    push_inst(r, wide);
    Inst pointer = {};
    pointer.op = OP_INTTOPTR;
    pointer.type = T_PTR;
    pointer.b = T_I64;
    pointer.a = op_value(r->m->insts.count - r->fn.first_inst);
    push_inst(r, pointer);
    return op_value(r->m->insts.count - r->fn.first_inst);
}

// One instruction, at its opcode word. `result` is the name it defines, or null.
void parse_inst(Reader* r, Local* result) {
    const Local* locals_at_entry = r->locals;
    Module* m = r->m;
    u32 len = word_len(r->p);
    const KwDef* kw = kw_find(r->p, len, KC_OP);
    if (!kw) [[unlikely]] {
        fail(r, "expected an instruction", Str{r->p, min_of<u64>(static_cast<u64>(r->end - r->p), 24)});
        return;
    }
    r->p += len;
    Inst inst = {};
    inst.op = static_cast<u8>(kw->id);
    bool defines = true;
    switch (kw->id) {
        case OP_LOAD: {
            skip_inline(r);
            if (*r->p == 'a' && AT_WORD(r, "atomic")) {
                r->p += 6;
                inst.flags |= static_cast<u16>(AO_NONE);  // the ordering follows the address
                inst.sub = 1;
                skip_inline(r);
            }
            if (*r->p == 'v' && AT_WORD(r, "volatile")) {
                r->p += 8;
                inst.flags |= MEM_VOLATILE;
            }
            inst.type = parse_type(r);
            expect(r, ',');
            skip_inline(r);
            if (memcmp(r->p, "ptr ", 4) == 0 && r->p[4] != 'a') [[likely]] {
                r->p += 4;
                r->space = 0;
            } else {
                inst.flags |= segment_flag(r, parse_pointer_type(r));
            }
            inst.a = parse_address(r, next_inst_loc(r, FIELD_A));
            if (inst.sub) {
                parse_syncscope(r);
                inst.flags |= static_cast<u16>(parse_ordering(r) << MEM_ORDER_SHIFT);
                inst.sub = 0;
            }
            inst.flags |= parse_align_suffix(r);
            break;
        }
        case OP_STORE: {
            defines = false;
            skip_inline(r);
            bool atomic = false;
            if (*r->p == 'a' && AT_WORD(r, "atomic")) {
                r->p += 6;
                atomic = true;
                skip_inline(r);
            }
            if (*r->p == 'v' && AT_WORD(r, "volatile")) {
                r->p += 8;
                inst.flags |= MEM_VOLATILE;
            }
            inst.type = parse_type(r);
            skip_inline(r);
            const char* stored = r->p;
            inst.a = parse_operand(r, inst.type, next_inst_loc(r, FIELD_A));
            expect(r, ',');
            skip_inline(r);
            if (memcmp(r->p, "ptr ", 4) == 0 && r->p[4] != 'a') [[likely]] {
                r->p += 4;
                r->space = 0;
            } else {
                inst.flags |= segment_flag(r, parse_pointer_type(r));
                if (narrow_space(r->space) && *stored == '%') {
                    // (The address takes instructions of its own, so what is stored must not be waiting for this one's place.)
                    const char* p = r->p;
                    r->p = stored + 1;
                    u32 name_len = 0;
                    const char* name = local_name(r, &name_len);
                    if (!local_find(r, name, name_len, false)->id) fail(r, "a store through a 32-bit pointer of a value that comes later");
                    if (!r->failed) r->p = p;
                }
            }
            inst.b = parse_address(r, next_inst_loc(r, FIELD_B));
            if (atomic) {
                parse_syncscope(r);
                inst.flags |= static_cast<u16>(parse_ordering(r) << MEM_ORDER_SHIFT);
            }
            inst.flags |= parse_align_suffix(r);
            break;
        }
        case OP_ALLOCA: {
            skip_inline(r);
            if (AT_WORD(r, "inalloca")) {
                r->p += 8;
                inst.flags |= MEM_INALLOCA;
            }
            inst.type = parse_type(r);
            skip_inline(r);
            if (*r->p == ',') {
                const char* p = r->p + 1;
                while (*p == ' ') p++;
                if (*p != '!' && memcmp(p, "align ", 6) != 0 && memcmp(p, "addrspace", 9) != 0) {
                    r->p = p;
                    inst.b = parse_type(r);
                    inst.a = parse_operand(r, inst.b, next_inst_loc(r, FIELD_A));
                }
            }
            inst.flags |= parse_align_suffix(r);
            skip_inline(r);
            if (*r->p == ',') {
                const char* p = r->p + 1;
                while (*p == ' ') p++;
                if (memcmp(p, "addrspace", 9) == 0) {
                    r->p = p + 9;
                    skip_parens(r);
                }
            }
            break;
        }
        case OP_GEP: {
            inst.flags = parse_flags(r, OP_GEP);
            TypeId elem = parse_type(r);
            expect(r, ',');
            TypeId base_type = parse_pointer_type(r);
            if (m->types.data[base_type].kind != TY_PTR && !narrow_space(r->space)) {
                fail(r, "a getelementptr on a vector of pointers");
                return;
            }
            if (r->space) [[unlikely]] {
                bool narrow = narrow_space(r->space);
                Operand base = parse_address(r, next_inst_loc(r, FIELD_A));
                if (!narrow) {
                    // (Named by an instruction of its own, so that what follows is the same for all.)
                    Inst same = {};
                    same.op = OP_BITCAST;
                    same.type = T_PTR;
                    same.b = base_type;
                    same.a = base;
                    push_inst(r, same);
                    base = op_value(m->insts.count - r->fn.first_inst);
                }
                inst.type = elem;
                inst.a = extra_here(r);
                xpush(r, base);
                parse_gep_indices(r, &inst);
                push_inst(r, inst);
                Inst back = {};
                back.op = narrow ? OP_PTRTOINT : OP_BITCAST;
                back.type = narrow ? TypeId{T_I32} : base_type;
                back.b = T_PTR;
                back.a = op_value(m->insts.count - r->fn.first_inst);
                inst = back;
                break;
            }
            // The usual shape, a byte offset, needs no extra words.
            if (elem == T_I8) {
                inst.op = OP_PTRADD;
                inst.a = parse_operand(r, T_PTR, next_inst_loc(r, FIELD_A));
                if (next_operand(r)) {
                    inst.type = parse_type(r);
                    inst.b = parse_operand(r, inst.type, next_inst_loc(r, FIELD_B));
                    if (next_operand(r)) {
                        fail(r, "a getelementptr i8 with more than one index");
                        return;
                    }
                } else {
                    inst.type = T_I64;
                    inst.b = op_imm(0);
                }
                break;
            }
            inst.type = elem;
            inst.a = extra_here(r);
            xpush_operand(r, T_PTR);
            parse_gep_indices(r, &inst);
            break;
        }
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: case OP_SHL: case OP_LSHR:
        case OP_ASHR: case OP_AND: case OP_OR: case OP_XOR: case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FREM: {
            inst.flags = parse_flags(r, inst.op);
            inst.type = parse_type(r);
            inst.a = parse_operand(r, inst.type, next_inst_loc(r, FIELD_A));
            expect(r, ',');
            inst.b = parse_operand(r, inst.type, next_inst_loc(r, FIELD_B));
            break;
        }
        case OP_FNEG:
        case OP_FREEZE:
            inst.flags = parse_flags(r, inst.op);
            inst.type = parse_type(r);
            inst.a = parse_operand(r, inst.type, next_inst_loc(r, FIELD_A));
            break;
        case OP_ICMP:
        case OP_FCMP: {
            inst.flags = parse_flags(r, inst.op);
            skip_inline(r);
            u32 pred_len = word_len(r->p);
            const KwDef* pred = pred_len ? kw_find(r->p, pred_len, KC_PRED) : nullptr;
            if (!pred) {
                fail(r, "expected a comparison's predicate");
                return;
            }
            r->p += pred_len;
            inst.sub = static_cast<u8>(pred->id);
            if (inst.op == OP_FCMP && inst.sub >= P_UGT && inst.sub <= P_ULE) inst.sub = static_cast<u8>(inst.sub - P_UGT + P_FUGT);
            inst.type = parse_type(r);
            inst.a = parse_operand(r, inst.type, next_inst_loc(r, FIELD_A));
            expect(r, ',');
            inst.b = parse_operand(r, inst.type, next_inst_loc(r, FIELD_B));
            break;
        }
        case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_FPTRUNC: case OP_FPEXT: case OP_FPTOUI: case OP_FPTOSI: case OP_UITOFP:
        case OP_SITOFP: case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST: {
            inst.flags = parse_flags(r, inst.op);
            inst.b = parse_type(r);
            inst.a = parse_operand(r, inst.b, next_inst_loc(r, FIELD_A));
            skip_inline(r);
            if (!AT_WORD(r, "to")) {
                fail(r, "expected 'to' in a cast");
                return;
            }
            r->p += 2;
            inst.type = parse_type(r);
            // (A 32-bit pointer is an integer already.)
            if ((inst.op == OP_PTRTOINT && inst.b == T_I32) || (inst.op == OP_INTTOPTR && inst.type == T_I32)) {
                u64 from = m->types.data[inst.b].count, to = m->types.data[inst.type].count;
                inst.op = from < to ? OP_ZEXT : from > to ? OP_TRUNC : OP_BITCAST;
            }
            break;
        }
        case KOP_ADDRSPACECAST: {
            inst.b = parse_pointer_type(r);
            u32 from = r->space;
            if (narrow_space(from)) {
                inst.op = OP_SEXT;
                if (from == 271) inst.op = OP_ZEXT;
                inst.type = T_I64;
            }
            inst.a = parse_operand(r, inst.b, next_inst_loc(r, FIELD_A));
            skip_inline(r);
            if (!AT_WORD(r, "to")) {
                fail(r, "expected 'to' in a cast");
                return;
            }
            r->p += 2;
            TypeId to = parse_pointer_type(r);
            if (narrow_space(from) && narrow_space(r->space)) {
                inst.op = OP_BITCAST;
            } else if (narrow_space(from)) {
                push_inst(r, inst);
                inst = Inst{};
                inst.op = OP_INTTOPTR;
                inst.b = T_I64;
                inst.a = op_value(m->insts.count - r->fn.first_inst);
            } else {
                inst.op = narrow_space(r->space) ? OP_PTRTOINT : OP_BITCAST;
            }
            inst.type = to;
            break;
        }
        case OP_BR: {
            defines = false;
            skip_inline(r);
            if (memcmp(r->p, "label ", 6) == 0) {
                r->p += 6;
                inst.a = parse_block_ref(r, next_inst_loc(r, FIELD_A));
            } else {
                inst.op = OP_CONDBR;
                TypeId cond_type = parse_type(r);
                if (cond_type != T_I1) {
                    fail(r, "a branch on something that is not an i1");
                    return;
                }
                inst.a = parse_operand(r, T_I1, next_inst_loc(r, FIELD_A));
                expect(r, ',');
                inst.b = parse_label(r, next_inst_loc(r, FIELD_B));
                expect(r, ',');
                inst.type = parse_label(r, next_inst_loc(r, FIELD_TYPE));
                inst.flags = branch_weights(r->p);
            }
            break;
        }
        case OP_RET: {
            defines = false;
            inst.type = parse_type(r);
            if (inst.type != T_VOID) inst.a = parse_operand(r, inst.type, next_inst_loc(r, FIELD_A));
            break;
        }
        case KOP_TAIL:
        case KOP_MUSTTAIL:
        case KOP_NOTAIL: {
            inst.sub = kw->id == KOP_TAIL ? TAIL_TAIL : kw->id == KOP_MUSTTAIL ? TAIL_MUSTTAIL : TAIL_NOTAIL;
            skip_inline(r);
            if (!AT_WORD(r, "call")) {
                fail(r, "expected 'call'");
                return;
            }
            r->p += 4;
            inst.op = OP_CALL;
            [[fallthrough]];
        }
        case OP_CALL:
        case OP_INVOKE: {
            if (!parse_call(r, &inst)) {
                if (r->failed) return;
                end_of_inst(r);
                return;  // a call that is not kept
            }
            defines = inst.type != T_VOID;
            break;
        }
        case OP_PHI: {
            inst.flags = parse_flags(r, OP_PHI);
            inst.type = parse_type(r);
            inst.a = extra_here(r);
            u32 count = 0;
            for (;;) {
                expect(r, '[');
                xpush_operand(r, inst.type);
                expect(r, ',');
                u32 loc = next_extra_loc(r);
                u32* slot = m->extra.push_n(1);
                u32 at = static_cast<u32>(slot - m->extra.data);
                u32 block = parse_block_ref(r, loc);
                m->extra.data[at] = block;
                expect(r, ']');
                count++;
                skip_inline(r);
                if (*r->p != ',' || r->failed) break;
                const char* p = r->p + 1;
                while (*p == ' ') p++;
                if (*p != '[') break;
                r->p = p;
            }
            inst.b = count;
            break;
        }
        case OP_SELECT: {
            inst.flags = parse_flags(r, OP_SELECT);
            TypeId cond_type = parse_type(r);
            inst.a = parse_operand(r, cond_type, next_inst_loc(r, FIELD_A));
            expect(r, ',');
            inst.type = parse_type(r);
            inst.b = extra_here(r);
            xpush_operand(r, inst.type);
            expect(r, ',');
            TypeId other = parse_type(r);
            if (other != inst.type) {
                fail(r, "a select between two types");
                return;
            }
            xpush_operand(r, inst.type);
            xpush(r, cond_type);
            break;
        }
        case OP_SWITCH: {
            defines = false;
            inst.type = parse_type(r);
            inst.a = parse_operand(r, inst.type, next_inst_loc(r, FIELD_A));
            expect(r, ',');
            inst.b = extra_here(r);
            {
                u32 loc = next_extra_loc(r);
                u32 at = m->extra.count;
                m->extra.push_n(2);
                u32 target = parse_label(r, loc);
                m->extra.data[at] = target;
                expect(r, '[');
                u32 count = 0;
                skip(r);
                while (*r->p != ']' && !r->failed) {
                    TypeId case_type = parse_type(r);
                    Operand value = parse_operand(r, case_type, CHAIN_END);
                    xpush(r, value);
                    expect(r, ',');
                    u32 case_loc = next_extra_loc(r);
                    u32 case_at = m->extra.count;
                    m->extra.push_n(1);
                    u32 block = parse_label(r, case_loc);
                    m->extra.data[case_at] = block;
                    count++;
                    skip(r);
                }
                expect(r, ']');
                m->extra.data[at + 1] = count;
            }
            break;
        }
        case OP_INDIRECTBR: {
            defines = false;
            TypeId address_type = parse_type(r);
            inst.a = parse_operand(r, address_type, next_inst_loc(r, FIELD_A));
            expect(r, ',');
            expect(r, '[');
            inst.b = extra_here(r);
            u32 at = m->extra.count;
            xpush(r, 0);
            u32 count = 0;
            skip(r);
            while (*r->p != ']' && !r->failed) {
                u32 loc = next_extra_loc(r);
                u32 block_at = m->extra.count;
                m->extra.push_n(1);
                u32 block = parse_label(r, loc);
                m->extra.data[block_at] = block;
                count++;
                skip(r);
                if (*r->p == ',') r->p++;
                skip(r);
            }
            expect(r, ']');
            m->extra.data[at] = count;
            break;
        }
        case OP_UNREACHABLE:
            defines = false;
            break;
        case OP_EXTRACTVALUE: {
            TypeId agg_type = parse_type(r);
            inst.a = parse_operand(r, agg_type, next_inst_loc(r, FIELD_A));
            inst.b = extra_here(r);
            xpush(r, agg_type);
            u32 count_at = m->extra.count;
            xpush(r, 0);
            u32 count = 0;
            TypeId t = agg_type;
            skip_inline(r);
            while (*r->p == ',' && !r->failed) {
                const char* p = r->p + 1;
                while (*p == ' ') p++;
                if (!is_digit(*p)) break;
                r->p = p;
                u64 index = parse_u64(r);
                if (!type_is_aggregate(m, t) || (m->types[t].kind == TY_STRUCT && index >= m->types[t].count)) {
                    fail(r, "an extractvalue index into what is not an aggregate");
                    return;
                }
                t = type_member(m, t, index);
                xpush(r, static_cast<u32>(index));
                count++;
                skip_inline(r);
            }
            m->extra.data[count_at] = count;
            inst.type = t;
            break;
        }
        case OP_INSERTVALUE: {
            inst.type = parse_type(r);
            inst.a = extra_here(r);
            xpush_operand(r, inst.type);
            expect(r, ',');
            TypeId value_type = parse_type(r);
            xpush_operand(r, value_type);
            xpush(r, value_type);
            u32 count_at = m->extra.count;
            xpush(r, 0);
            u32 count = 0;
            skip_inline(r);
            while (*r->p == ',' && !r->failed) {
                const char* p = r->p + 1;
                while (*p == ' ') p++;
                if (!is_digit(*p)) break;
                r->p = p;
                xpush(r, static_cast<u32>(parse_u64(r)));
                count++;
                skip_inline(r);
            }
            m->extra.data[count_at] = count;
            break;
        }
        case OP_EXTRACTELEMENT: {
            TypeId vector_type = parse_type(r);
            if (m->types.data[vector_type].kind != TY_VECTOR) {
                fail(r, "an extractelement from what is not a vector");
                return;
            }
            inst.type = static_cast<TypeId>(m->types.data[vector_type].elem);
            inst.a = parse_operand(r, vector_type, next_inst_loc(r, FIELD_A));
            expect(r, ',');
            inst.b = extra_here(r);
            xpush(r, vector_type);
            TypeId index_type = parse_type(r);
            xpush_operand(r, index_type);
            xpush(r, index_type);
            break;
        }
        case OP_INSERTELEMENT: {
            inst.type = parse_type(r);
            if (m->types.data[inst.type].kind != TY_VECTOR) {
                fail(r, "an insertelement into what is not a vector");
                return;
            }
            inst.a = extra_here(r);
            xpush_operand(r, inst.type);
            expect(r, ',');
            TypeId elem_type = parse_type(r);
            xpush_operand(r, elem_type);
            expect(r, ',');
            TypeId index_type = parse_type(r);
            xpush_operand(r, index_type);
            xpush(r, index_type);
            break;
        }
        case OP_SHUFFLEVECTOR: {
            TypeId source_type = parse_type(r);
            if (m->types.data[source_type].kind != TY_VECTOR) {
                fail(r, "a shufflevector of what is not a vector");
                return;
            }
            inst.a = extra_here(r);
            xpush_operand(r, source_type);
            expect(r, ',');
            parse_type(r);
            xpush_operand(r, source_type);
            xpush(r, source_type);
            expect(r, ',');
            TypeId mask_type = parse_type(r);
            u64 count = m->types[mask_type].count;
            inst.type = type_vector(m, static_cast<TypeId>(m->types[source_type].elem), count);
            skip_inline(r);
            if (*r->p == '<') {
                r->p++;
                for (u64 i = 0; i < count && !r->failed; i++) {
                    parse_type(r);
                    skip_inline(r);
                    if (is_digit(*r->p)) {
                        xpush(r, static_cast<u32>(parse_u64(r)));
                    } else {
                        r->p += word_len(r->p);  // undef, poison
                        xpush(r, 0xFFFFFFFF);
                    }
                    skip_inline(r);
                    if (*r->p == ',') r->p++;
                }
                expect(r, '>');
            } else {
                u32 word_length = word_len(r->p);
                bool zero = word_length == 15 && memcmp(r->p, "zeroinitializer", 15) == 0;
                bool any = (word_length == 5 && memcmp(r->p, "undef", 5) == 0) || (word_length == 6 && memcmp(r->p, "poison", 6) == 0);
                if (!zero && !any) {
                    fail(r, "a shufflevector mask we do not read");
                    return;
                }
                r->p += word_length;
                for (u64 i = 0; i < count; i++) xpush(r, zero ? 0 : 0xFFFFFFFF);
            }
            break;
        }
        case OP_ATOMICRMW: {
            skip_inline(r);
            if (AT_WORD(r, "volatile")) {
                r->p += 8;
                inst.flags |= MEM_VOLATILE;
                skip_inline(r);
            }
            u32 op_len = word_len(r->p);
            const KwDef* rmw = op_len ? kw_find(r->p, op_len, KC_RMW) : nullptr;
            if (!rmw) {
                fail(r, "expected an atomicrmw operation");
                return;
            }
            r->p += op_len;
            inst.sub = static_cast<u8>(rmw->id);
            inst.flags |= segment_flag(r, parse_pointer_type(r));
            inst.a = parse_address(r, next_inst_loc(r, FIELD_A));
            expect(r, ',');
            inst.type = parse_type(r);
            inst.b = parse_operand(r, inst.type, next_inst_loc(r, FIELD_B));
            parse_syncscope(r);
            inst.flags |= static_cast<u16>(parse_ordering(r) << MEM_ORDER_SHIFT);
            inst.flags |= parse_align_suffix(r);
            break;
        }
        case OP_CMPXCHG: {
            skip_inline(r);
            if (AT_WORD(r, "weak")) {
                r->p += 4;
                inst.flags |= MEM_WEAK;
                skip_inline(r);
            }
            if (AT_WORD(r, "volatile")) {
                r->p += 8;
                inst.flags |= MEM_VOLATILE;
            }
            inst.flags |= segment_flag(r, parse_pointer_type(r));
            inst.a = extra_here(r);
            if (narrow_space(r->space)) xpush(r, parse_address(r, 0));
            else xpush_operand(r, T_PTR);
            expect(r, ',');
            inst.type = parse_type(r);
            xpush_operand(r, inst.type);
            expect(r, ',');
            parse_type(r);
            xpush_operand(r, inst.type);
            TypeId members[2] = {inst.type, T_I1};
            xpush(r, type_struct(m, members, 2, false));
            parse_syncscope(r);
            inst.flags |= static_cast<u16>(parse_ordering(r) << MEM_ORDER_SHIFT);
            inst.flags |= static_cast<u16>(parse_ordering(r) << MEM_FAIL_SHIFT);
            inst.flags |= parse_align_suffix(r);
            break;
        }
        case OP_FENCE:
            defines = false;
            if (parse_syncscope(r)) inst.flags |= MEM_THREAD;
            inst.flags |= static_cast<u16>(parse_ordering(r) << MEM_ORDER_SHIFT);
            break;
        case OP_VA_ARG: {
            parse_type(r);
            inst.a = parse_operand(r, T_PTR, next_inst_loc(r, FIELD_A));
            expect(r, ',');
            inst.type = parse_type(r);
            break;
        }
        case OP_CATCHSWITCH: {
            skip_inline(r);
            if (!AT_WORD(r, "within")) {
                fail(r, "expected 'within'");
                return;
            }
            r->p += 6;
            inst.a = extra_here(r);
            xpush_operand(r, T_TOKEN);
            u32 at = m->extra.count;
            m->extra.push_n(2);
            expect(r, '[');
            u32 count = 0;
            skip(r);
            while (*r->p != ']' && !r->failed) {
                u32 loc = next_extra_loc(r);
                u32 block_at = m->extra.count;
                m->extra.push_n(1);
                u32 block = parse_label(r, loc);
                m->extra.data[block_at] = block;
                count++;
                skip(r);
                if (*r->p == ',') r->p++;
                skip(r);
            }
            expect(r, ']');
            skip(r);
            if (!AT_WORD(r, "unwind")) {
                fail(r, "expected 'unwind'");
                return;
            }
            r->p += 6;
            skip(r);
            u32 unwind = NO_BLOCK;
            if (AT_WORD(r, "to")) {
                r->p += 2;
                skip(r);
                r->p += word_len(r->p);  // caller
            } else {
                unwind = parse_label(r, LOC_EXTRA | (at - r->fn.first_extra));
            }
            m->extra.data[at] = unwind;
            m->extra.data[at + 1] = count;
            break;
        }
        case OP_CATCHPAD:
        case OP_CLEANUPPAD: {
            skip_inline(r);
            if (!AT_WORD(r, "within")) {
                fail(r, "expected 'within'");
                return;
            }
            r->p += 6;
            inst.a = parse_operand(r, T_TOKEN, next_inst_loc(r, FIELD_A));
            inst.b = extra_here(r);
            parse_pad_args(r);
            break;
        }
        case OP_CATCHRET: {
            defines = false;
            skip_inline(r);
            if (!AT_WORD(r, "from")) {
                fail(r, "expected 'from'");
                return;
            }
            r->p += 4;
            inst.a = parse_operand(r, T_TOKEN, next_inst_loc(r, FIELD_A));
            skip(r);
            if (!AT_WORD(r, "to")) {
                fail(r, "expected 'to'");
                return;
            }
            r->p += 2;
            inst.b = parse_label(r, next_inst_loc(r, FIELD_B));
            break;
        }
        case OP_CLEANUPRET: {
            defines = false;
            skip_inline(r);
            if (!AT_WORD(r, "from")) {
                fail(r, "expected 'from'");
                return;
            }
            r->p += 4;
            inst.a = parse_operand(r, T_TOKEN, next_inst_loc(r, FIELD_A));
            skip(r);
            if (!AT_WORD(r, "unwind")) {
                fail(r, "expected 'unwind'");
                return;
            }
            r->p += 6;
            skip(r);
            if (AT_WORD(r, "to")) {
                r->p += 2;
                skip(r);
                r->p += word_len(r->p);  // caller
                inst.b = NO_BLOCK;
            } else {
                inst.b = parse_label(r, next_inst_loc(r, FIELD_B));
            }
            break;
        }
        default:
            fail(r, "an instruction we do not read", Str{kw->text, strlen(kw->text)});
            return;
    }
    if (r->failed) return;
    u32 value = r->m->insts.count - r->fn.first_inst + 1;
    push_inst(r, inst);
    if (result) {
        if (!defines) {
            fail(r, "a name for an instruction that makes no value");
            return;
        }
        // (The table of names may have grown while the operands were read: the old table is still
        // readable, and says which name to find in the new one.)
        if (r->locals != locals_at_entry) [[unlikely]] result = local_find(r, result->name, result->len, false);
        local_define(r, result, value);
    }
    end_of_inst(r);
}

// ---- functions ------------------------------------------------------------------------------------

struct Header {
    u8 linkage;
    u8 visibility;
    u8 dll;
    u8 flags;
    u8 tls;
    u32 cconv;
};

// The words before a global's type or a function's result: linkage, visibility and the like.
void parse_header_words(Reader* r, Header* h, bool function) {
    for (;;) {
        skip_inline(r);
        char c = *r->p;
        if (c < 'a' || c > 'z' || (c == 'i' && is_digit(r->p[1]))) return;
        u32 len = word_len(r->p);
        const KwDef* kw = nullptr;
        if ((kw = kw_find(r->p, len, KC_LINK))) {
            h->linkage = static_cast<u8>(kw->id);
        } else if ((kw = kw_find(r->p, len, KC_VIS))) {
            h->visibility = static_cast<u8>(kw->id);
        } else if ((kw = kw_find(r->p, len, KC_DLL))) {
            h->dll = static_cast<u8>(kw->id);
        } else if (function && (kw = kw_find(r->p, len, KC_CCONV))) {
            r->p += len;
            h->cconv = kw->id;
            if (h->cconv == 0xFFFF) h->cconv = static_cast<u32>(parse_u64(r));
            continue;
        } else if (len == 9 && memcmp(r->p, "dso_local", 9) == 0) {
            h->flags |= SF_DSO_LOCAL;
        } else if (len == 15 && memcmp(r->p, "dso_preemptable", 15) == 0) {
        } else if (len == 12 && memcmp(r->p, "unnamed_addr", 12) == 0) {
            h->flags |= SF_UNNAMED_ADDR;
        } else if (len == 18 && memcmp(r->p, "local_unnamed_addr", 18) == 0) {
            h->flags |= SF_LOCAL_UNNAMED_ADDR;
        } else if (!function && len == 22 && memcmp(r->p, "externally_initialized", 22) == 0) {
            h->flags |= SF_EXTERNALLY_INITIALIZED;
        } else if (!function && len == 12 && memcmp(r->p, "thread_local", 12) == 0) {
            r->p += len;
            h->tls = TLS_GENERAL;
            if (*r->p == '(') {
                r->p++;
                u32 model_len = word_len(r->p);
                if (const KwDef* model = kw_find(r->p, model_len, KC_TLS)) h->tls = static_cast<u8>(model->id);
                r->p += model_len;
                expect(r, ')');
            }
            continue;
        } else if (len == 9 && memcmp(r->p, "addrspace", 9) == 0) {
            r->p += len;
            skip_parens(r);
            continue;
        } else {
            return;
        }
        r->p += len;
    }
}

u32 comdat_for(Reader* r, Str name) {
    Module* m = r->m;
    StrId id = strtab_intern(&m->strings, name);
    const u64 hash = hash_u64(id.value);
    const u32 found = r->comdat_index.find(hash, [&](u32 i) { return m->comdats.data[i].name == id; });
    if (found != HashIndex::kNone) return found;
    Comdat c = {};
    c.name = id;
    const u32 made = m->comdats.push(c);
    r->comdat_index.add(hash, made);
    return made;
}

// `comdat` or `comdat($name)` after its word.
u32 parse_comdat_ref(Reader* r, u32 symbol) {
    skip_inline(r);
    if (*r->p == '(') {
        r->p++;
        skip(r);
        if (*r->p != '$') {
            fail(r, "expected a comdat's name");
            return 0;
        }
        r->p++;
        u32 comdat = comdat_for(r, parse_name(r));
        expect(r, ')');
        return comdat;
    }
    return comdat_for(r, strtab_get(&r->m->strings, r->m->symbols.data[symbol].name));
}

u8 align_code(Reader* r, u64 align) {
    if (!is_pow2(align)) {
        fail(r, "an alignment that is not a power of two");
        return 0;
    }
    u8 log2 = 0;
    while ((u64{1} << log2) < align) log2++;
    return static_cast<u8>(log2 + 1);
}

u8 intrinsic_of(Str name) {
    if (name.len < 5 || memcmp(name.data, "llvm.", 5) != 0) return I_NOT;
    auto starts = [&](const char* prefix) { return name.len >= strlen(prefix) && memcmp(name.data, prefix, strlen(prefix)) == 0; };
    if (starts("llvm.memcpy.")) return I_MEMCPY;
    if (starts("llvm.memmove.")) return I_MEMMOVE;
    if (starts("llvm.memset.")) return I_MEMSET;
    if (starts("llvm.dbg.")) return I_DBG;
    if (starts("llvm.lifetime.")) return I_LIFETIME;
    if (starts("llvm.va_start")) return I_VA_START;
    if (starts("llvm.va_end")) return I_VA_END;
    if (starts("llvm.va_copy")) return I_VA_COPY;
    if (starts("llvm.threadlocal.address")) return I_THREAD_VARIABLE;
    return I_OTHER;
}

// A function's blocks: from after '{' to after '}'.
void parse_body(Reader* r) {
    Module* m = r->m;
    r->block_open = false;
    auto open_block = [&]() {
        Block b = {};
        b.first_inst = m->insts.count - r->fn.first_inst;
        m->blocks.push(b);
        r->block_open = true;
    };
    auto close_block = [&]() {
        Block* b = &m->blocks.data[m->blocks.count - 1];
        b->inst_count = m->insts.count - r->fn.first_inst - b->first_inst;
        r->block_open = false;
    };
    for (;;) {
        skip(r);
        const char* p = r->p;
        char c = *p;
        if (c == '}') {
            r->p++;
            break;
        }
        if (c == 0) {
            fail(r, "a function that does not end");
            return;
        }
        Local* result = nullptr;
        if (c == '%') {
            r->p++;
            u32 len = 0;
            const char* name = local_name(r, &len);
            result = local_find(r, name, len, false);
            skip_inline(r);
            if (*r->p != '=') {
                fail(r, "expected '=' after a value's name");
                return;
            }
            r->p++;
            skip_inline(r);
        } else if (c == '#') {
            // A debug record: #dbg_declare(...) is the same as the call.
            constexpr Str declare = str_lit("#dbg_declare(");
            bool is_declare = strncmp(r->p, declare.data, declare.len) == 0;
            while (*r->p && *r->p != '(') r->p++;
            if (is_declare) read_debug_var(r);
            skip_parens(r);
            continue;
        } else {
            // A label, when the word (or quoted name) is followed by ':'.
            u32 len = 0;
            const char* name = nullptr;
            const char* after = nullptr;
            if (c == '"') {
                const char* q = p + 1;
                while (*q && *q != '"') q++;
                if (*q == '"' && q[1] == ':') {
                    name = p + 1;
                    len = static_cast<u32>(q - p - 1);
                    after = q + 2;
                }
            } else {
                len = word_len(p);
                if (p[len] == ':') {
                    name = p;
                    after = p + len + 1;
                }
            }
            if (name) {
                if (r->block_open) close_block();
                u32 index = m->blocks.count - r->fn.first_block;
                open_block();
                if (c == '"') {
                    Str unescaped = md_string(r->scratch, Str{name, len});
                    name = unescaped.data;
                    len = static_cast<u32>(unescaped.len);
                }
                local_define(r, local_find(r, name, len, true), index + 1);
                r->p = after;
                continue;
            }
        }
        if (!r->block_open) {
            bool entry = m->blocks.count == r->fn.first_block;
            open_block();
            if (entry) {
                // The entry block, when it has no label: its name is the number after the arguments'.
                char* number = push_array<char>(r->scratch, 12);
                u32 number_len = static_cast<u32>(snprintf(number, 12, "%u", r->unnamed_args));
                local_define(r, local_find(r, number, number_len, true), 1);
            }
            // Any later block with no label follows a terminator: nothing can name it, so nothing jumps to it.
        }
        u32 before = m->insts.count;
        parse_inst(r, result);
        if (r->failed) return;
        if (r->loc) {
            inst_locs_fill(m, before, 0);
            inst_locs_fill(m, m->insts.count, r->loc);
            r->loc = 0;
        }
        if (m->insts.count > before && op_is_terminator(m->insts.data[m->insts.count - 1].op)) close_block();
    }
    if (r->block_open) close_block();
}

// `define` or `declare`, after the word.
void parse_function(Reader* r, bool define) {
    Module* m = r->m;
    Header h = {};
    skip_inline(r);
    while (!define && *r->p == '!') {
        // (Metadata on a declaration comes before everything else.)
        for (u32 k = 0; k < 2 && *r->p == '!'; k++) {
            r->p++;
            r->p += word_len(r->p);
            skip_inline(r);
        }
    }
    parse_header_words(r, &h, true);
    u32 ret_attrs = parse_param_attrs(r);
    Scratch scratch = scratch_begin(r->scratch);
    Array<TypeId> members = {};
    members.init(scratch.arena);
    members.push(parse_type(r));
    skip(r);
    if (*r->p != '@') {
        fail(r, "expected a function's name");
        scratch_end(scratch);
        return;
    }
    u32 symbol = parse_symbol(r);
    expect(r, '(');

    // A new function begins: its names, and (for a definition) its ranges.
    r->generation++;
    r->local_count = 0;
    r->locals_defined = 0;
    r->unnamed_args = 0;
    r->fn = Function{};
    r->fn.symbol = symbol;
    r->fn.first_inst = m->insts.count;
    r->fn.first_block = m->blocks.count;
    r->fn.first_extra = m->extra.count;
    r->fn.first_debug_var = m->debug_vars.count;
    r->fn.ret_attrs = ret_attrs;
    r->fn.cconv = h.cconv;

    bool vararg = false;
    u8 sret_count = 0;
    skip(r);
    while (*r->p != ')' && !r->failed) {
        if (r->p[0] == '.' && r->p[1] == '.' && r->p[2] == '.') {
            r->p += 3;
            vararg = true;
            skip(r);
            continue;
        }
        TypeId type = parse_type(r);
        members.push(type);
        u32 attrs = parse_param_attrs(r);
        if (attrs && (m->param_attrs.data[attrs].flags & PA_SRET)) sret_count++;
        skip_inline(r);
        if (define) {
            Inst arg = {};
            arg.op = OP_ARG;
            arg.type = type;
            arg.a = attrs;
            u32 value = m->insts.count - r->fn.first_inst + 1;
            m->insts.push(arg);
            if (*r->p == '%') {
                r->p++;
                u32 len = 0;
                const char* name = local_name(r, &len);
                if (is_digit(name[0])) r->unnamed_args++;
                local_define(r, local_find(r, name, len, false), value);
            } else {
                // An argument without a name takes the next number.
                char* number = push_array<char>(r->scratch, 12);
                u32 len = static_cast<u32>(snprintf(number, 12, "%u", r->unnamed_args++));
                local_define(r, local_find(r, number, len, false), value);
            }
        } else if (*r->p == '%') {
            r->p++;
            u32 len = 0;
            local_name(r, &len);
        }
        skip(r);
        if (*r->p == ',') r->p++;
        skip(r);
    }
    expect(r, ')');
    r->fn.arg_count = members.count - 1;

    Symbol* s = &m->symbols.data[symbol];
    if (s->kind != SYM_NONE && (s->kind != SYM_FUNCTION || (define && (s->flags & SF_DEFINED)))) {
        fail(r, "defined twice", strtab_get(&m->strings, s->name));
        scratch_end(scratch);
        return;
    }
    bool redeclared = s->kind == SYM_FUNCTION && !define;
    TypeId fn_type = type_function(m, members.data, members.count, vararg);
    scratch_end(scratch);
    s = &m->symbols.data[symbol];
    if (!redeclared) {
        s->kind = SYM_FUNCTION;
        s->type = fn_type;
        s->linkage = h.linkage;
        s->visibility = h.visibility;
        s->dll = h.dll;
        s->flags = h.flags;
        s->intrinsic = intrinsic_of(strtab_get(&m->strings, s->name));
        if (h.cconv == 80) {
            s->flags |= SF_VECTORCALL;
            s->tls = sret_count;
        }
    }

    // After the parameters: unnamed_addr, the attributes, then section, comdat, align, personality.
    Header after = {};
    parse_header_words(r, &after, false);
    u32 fn_attrs = parse_fn_attrs(r);
    u32 comdat = 0;
    StrId section = {};
    u8 align = 0;
    for (;;) {
        skip_inline(r);
        if (AT_WORD(r, "section")) {
            r->p += 7;
            section = strtab_intern(&m->strings, md_string(r->scratch, parse_quoted_raw(r)));
        } else if (AT_WORD(r, "comdat")) {
            r->p += 6;
            comdat = parse_comdat_ref(r, symbol);
        } else if (AT_WORD(r, "align")) {
            r->p += 5;
            align = align_code(r, parse_u64(r));
        } else if (AT_WORD(r, "personality")) {
            r->p += 11;
            TypeId type = parse_type(r);
            r->fn.personality = parse_operand(r, type, CHAIN_END);
        } else if (*r->p == '!') {
            // Metadata on the function. (!dbg !5 is kept: what describes it.)
            r->p++;
            u32 name_len = word_len(r->p);
            bool dbg = name_len == 3 && memcmp(r->p, "dbg", 3) == 0;
            r->p += name_len;
            skip_inline(r);
            if (*r->p == '!') {
                if (dbg) r->fn.subprogram = md_ref(Str{r->p, static_cast<u64>(r->end - r->p)});
                r->p++;
                r->p += word_len(r->p);
            }
        } else if (AT_WORD(r, "gc") || AT_WORD(r, "prefix") || AT_WORD(r, "prologue") || AT_WORD(r, "partition")) {
            fail(r, "a function with gc, prefix, prologue or partition");
            return;
        } else {
            break;
        }
        if (r->failed) return;
    }
    s = &m->symbols.data[symbol];
    if (!redeclared) {
        s->flags |= after.flags;
        s->attrs = fn_attrs;
        s->comdat = comdat;
        s->section = section;
        s->align_log2_plus1 = align;
    }
    if (!define) return;

    expect(r, '{');
    while (r->body_text.count <= m->functions.count) r->body_text.push(nullptr);
    r->body_text.data[m->functions.count] = r->p;
    parse_body(r);
    if (r->failed) return;
    // Every name used must have been defined. (The table is only read to name one that is not: it stays as
    // large as the largest function so far needed, and most functions are small.)
    for (u32 i = 0; r->locals_defined != r->local_count && i < r->local_capacity; i++) {
        const Local* l = &r->locals[i];
        if (l->generation == r->generation && l->id == 0) {
            fail(r, l->is_block ? "a block that is used and never defined" : "a value that is used and never defined", Str{l->name, l->len});
            return;
        }
    }
    r->fn.inst_count = m->insts.count - r->fn.first_inst;
    r->fn.block_count = m->blocks.count - r->fn.first_block;
    r->fn.extra_count = m->extra.count - r->fn.first_extra;
    r->fn.debug_var_count = m->debug_vars.count - r->fn.first_debug_var;
    if (r->fn.inst_count >= (1u << 29)) {
        fail(r, "a function with too many instructions");
        return;
    }
    if (r->fn.block_count == 0) {
        fail(r, "a function with no blocks");
        return;
    }
    s = &m->symbols.data[symbol];
    s->flags |= SF_DEFINED;
    s->body = m->functions.push(r->fn);
}

// Resolves the blockaddress constants that name blocks of `function`, now that its names are known.
void resolve_block_addresses(Reader* r, u32 symbol) {
    Module* m = r->m;
    for (u32 i = 0; i < r->pending_blocks.count; i++) {
        PendingBlock* pending = &r->pending_blocks.data[i];
        if (pending->function != symbol) continue;
        Local* l = local_find(r, pending->name.data, static_cast<u32>(pending->name.len), true);
        if (!l->id) {
            fail(r, "blockaddress of a block that does not exist", pending->name);
            return;
        }
        ConstAddr* addr = (pending->addr & RELOC_RARE) ? &m->rare_relocs.data[pending->addr & ~RELOC_RARE].addr : &m->addrs.data[pending->addr];
        (pending->minus ? addr->minus_block : addr->block) = l->id;
        pending->function = 0;
    }
}

// The index plus one of the block `name` in the body that starts at `text`, found by reading the
// labels again; 0 when there is none. For a blockaddress written after its function.
u32 find_block_in_text(const char* text, Str name) {
    u32 index = 0;
    bool first = true;
    const char* p = text;
    for (;;) {
        while (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n') p++;
        if (*p == 0 || *p == '}') return 0;
        const char* label = nullptr;
        u32 len = 0;
        if (*p == '"') {
            const char* q = p + 1;
            while (*q && *q != '"' && *q != '\n') q++;
            if (*q == '"' && q[1] == ':') {
                label = p + 1;
                len = static_cast<u32>(q - p - 1);
            }
        } else {
            u32 n = word_len(p);
            if (n && p[n] == ':') {
                label = p;
                len = n;
            }
        }
        if (label) {
            if (!first) index++;
            if (len == name.len && memcmp(label, name.data, len) == 0) return index + 1;
        } else if (*p != ';' && first) {
            // (The entry block has no label: the first labelled block is the second.)
        }
        if (*p != ';') first = false;
        while (*p && *p != '\n') p++;
    }
}

// ---- the top level --------------------------------------------------------------------------------

// `@name = ...`: a variable or an alias.
void parse_global(Reader* r) {
    Module* m = r->m;
    bool numbered = is_digit(r->p[1]);
    u32 symbol = parse_symbol(r);
    expect(r, '=');
    Header h = {};
    parse_header_words(r, &h, false);
    skip_inline(r);
    Symbol* s = &m->symbols.data[symbol];
    if (s->kind != SYM_NONE) {
        fail(r, "defined twice", strtab_get(&m->strings, s->name));
        return;
    }
    if (numbered) h.flags |= SF_NUMBERED;
    if (AT_WORD(r, "alias")) {
        r->p += 5;
        TypeId type = parse_type(r);
        expect(r, ',');
        skip(r);
        // (A constant expression carries its own type; a plain symbol has `ptr` before it.)
        if (!kw_find(r->p, word_len(r->p), KC_CONST)) parse_type(r);
        skip(r);
        Rel rel = {};
        if (!parse_rel(r, &rel) || !rel.symbol || rel.minus || rel.block_fn) {
            fail(r, "an alias of something that is not a symbol");
            return;
        }
        Const c = {};
        c.kind = CK_ADDR;
        c.type = T_PTR;
        c.bits = push_addr(r, rel);
        s = &m->symbols.data[symbol];
        s->kind = SYM_ALIAS;
        s->type = type;
        s->linkage = h.linkage;
        s->visibility = h.visibility;
        s->dll = h.dll;
        s->flags = static_cast<u8>(h.flags | SF_DEFINED);
        s->tls = h.tls;
        s->body = m->consts.push(c);
        return;
    }
    if (AT_WORD(r, "ifunc")) {
        fail(r, "an ifunc");
        return;
    }
    if (AT_WORD(r, "constant")) {
        r->p += 8;
        h.flags |= SF_CONSTANT;
    } else if (AT_WORD(r, "global")) {
        r->p += 6;
    } else {
        fail(r, "expected 'global' or 'constant'");
        return;
    }
    TypeId type = parse_type(r);
    Variable v = {};
    v.symbol = symbol;
    v.first_reloc = m->relocs.count;
    bool defined = !(h.linkage == L_EXTERNAL && false);
    // A declaration has no initializer: the line ends, or a comma follows the type.
    skip_inline(r);
    defined = !(*r->p == ',' || *r->p == '\n' || *r->p == '\r' || *r->p == 0 || *r->p == ';' || *r->p == '!');
    if (defined) {
        v.size = type_size(m, type);
        if (AT_WORD(r, "zeroinitializer") || AT_WORD(r, "undef") || AT_WORD(r, "poison")) {
            r->p += word_len(r->p);
            v.zero = 1;
        } else {
            if (v.size > 0xFFFFFFF0ull - m->data.count) {
                fail(r, "more than 4 GB of initialized data");
                return;
            }
            // (Aligned to 16 in the table, so that the bytes can be read in place as what they are.)
            u32 pad = static_cast<u32>(align_up(m->data.count, 16) - m->data.count);
            if (pad) memset(m->data.push_n(pad), 0, pad);
            v.data = m->data.count;
            if (v.size) memset(m->data.push_n(static_cast<u32>(v.size)), 0, v.size);
            parse_init(r, type, v.data, 0);
            if (r->failed) return;
        }
    }
    v.reloc_count = m->relocs.count - v.first_reloc;
    u32 comdat = 0;
    StrId section = {};
    u8 align = 0;
    u32 debug_node = 0;
    for (;;) {
        skip_inline(r);
        if (*r->p != ',') break;
        r->p++;
        skip_inline(r);
        if (AT_WORD(r, "section")) {
            r->p += 7;
            section = strtab_intern(&m->strings, md_string(r->scratch, parse_quoted_raw(r)));
        } else if (AT_WORD(r, "comdat")) {
            r->p += 6;
            comdat = parse_comdat_ref(r, symbol);
        } else if (AT_WORD(r, "align")) {
            r->p += 5;
            align = align_code(r, parse_u64(r));
        } else if (*r->p == '!') {
            r->p++;
            bool dbg = AT_WORD(r, "dbg");
            r->p += word_len(r->p);
            skip_inline(r);
            if (*r->p == '!') {
                if (dbg) debug_node = md_ref(Str{r->p, static_cast<u64>(r->end - r->p)});
                r->p++;
                r->p += word_len(r->p);
            }
        } else {
            fail(r, "something after a variable that we do not read", Str{r->p, 24});
            return;
        }
        if (r->failed) return;
    }
    skip_inline(r);
    StrId attr_text = {};
    if (*r->p == '#') {
        const char* start = r->p++;
        while (is_digit(*r->p)) r->p++;
        attr_text = strtab_intern(&m->strings, Str{start, static_cast<u64>(r->p - start)});
    }
    s = &m->symbols.data[symbol];
    s->kind = SYM_VARIABLE;
    s->type = type;
    s->linkage = h.linkage;
    s->visibility = h.visibility;
    s->dll = h.dll;
    s->flags = static_cast<u8>(h.flags | (defined ? SF_DEFINED : 0));
    s->tls = h.tls;
    s->comdat = comdat;
    s->section = section;
    s->align_log2_plus1 = align;
    s->attrs = attr_text.value;
    s->body = m->variables.push(v);
    if (debug_node && defined) m->debug_globals.push(DebugGlobal{symbol, debug_node});
}

// `%name = type ...`
void parse_type_def(Reader* r) {
    Module* m = r->m;
    r->p++;
    Str name = parse_name(r);
    TypeId named = type_named(m, strtab_intern(&m->strings, name));
    expect(r, '=');
    skip(r);
    if (!AT_WORD(r, "type")) {
        fail(r, "expected 'type'");
        return;
    }
    r->p += 4;
    skip(r);
    if (AT_WORD(r, "opaque")) {
        r->p += 6;
        return;
    }
    bool packed = *r->p == '<';
    if (packed) r->p++;
    if (*r->p != '{') {
        fail(r, "a named type that is not a struct");
        return;
    }
    r->p++;
    Scratch scratch = scratch_begin(r->scratch);
    Array<TypeId> members = {};
    members.init(scratch.arena);
    skip(r);
    while (*r->p != '}' && !r->failed) {
        members.push(parse_type(r));
        skip(r);
        if (*r->p == ',') r->p++;
        skip(r);
    }
    expect(r, '}');
    if (packed) expect(r, '>');
    if (!r->failed) type_set_body(m, named, members.data, members.count, packed);
    scratch_end(scratch);
}

// The rest of the line, without its end.
Str take_line(Reader* r) {
    const char* start = r->p;
    while (*r->p && *r->p != '\n') r->p++;
    const char* stop = r->p;
    while (stop > start && (stop[-1] == '\r' || stop[-1] == ' ')) stop--;
    return Str{start, static_cast<u64>(stop - start)};
}

// Marks the numbered metadata nodes that `text` names, and what they name.
void mark_metadata(Reader* r, Str text, u32 depth) {
    for (u64 i = 0; i + 1 < text.len; i++) {
        if (text.data[i] != '!' || !is_digit(text.data[i + 1])) continue;
        u32 number = 0;
        u64 j = i + 1;
        while (j < text.len && is_digit(text.data[j])) number = number * 10 + static_cast<u32>(text.data[j++] - '0');
        i = j - 1;
        u32 low = 0, high = r->md_nodes.count;
        while (low < high) {
            u32 mid = (low + high) / 2;
            if (r->md_nodes.data[mid].number < number) {
                low = mid + 1;
            } else {
                high = mid;
            }
        }
        if (low == r->md_nodes.count || r->md_nodes.data[low].number != number || r->md_nodes.data[low].kept) continue;
        r->md_nodes.data[low].kept = true;
        if (depth < 64) mark_metadata(r, r->md_nodes.data[low].line, depth + 1);
    }
}

// Which entries of debug_locs and debug_sites the nodes became, by node plus one; 0: not yet.
struct LocsMade { u32 *locs, *sites, count; };

// The entry of debug_locs of a DILocation, with the calls it was inlined at.
u32 make_loc(Module* m, LocsMade* made, u32 node, u32 depth) {
    if (!node || node > made->count) return 0;
    if (made->locs[node]) return made->locs[node];
    u32 at = 0;
    DebugLoc loc = md_location(m, node, &at);
    if (at && at <= made->count && depth < 1000) {  // (Nothing has checked that calls inlined into each other end.)
        if (!made->sites[at]) {
            u32 call = make_loc(m, made, at, depth + 1), function = md_function_of(m, loc.scope);
            // (Without a line for the call there is no place to say that it was inlined at.)
            if (call && function) made->sites[at] = m->debug_sites.push(DebugSite{function, call});
        }
        loc.site = made->sites[at];
        if (!loc.site) loc.line = 0;
    }
    return made->locs[node] = m->debug_locs.push(loc);
}

// Keeps the metadata when the object should have debug information: there is a compile unit, and the
// module's flags ask for CodeView. inst_locs has metadata nodes until now.
void keep_debug_info(Reader* r) {
    Module* m = r->m;
    u32 unit = 0;
    bool code_view = false;
    for (const Str& line : r->md_named) {
        if (line.len < 12 || memcmp(line.data, "!llvm.dbg.cu", 12) != 0) continue;
        for (u64 i = 12; i < line.len && !unit; i++) {
            if (line.data[i] == '!') unit = md_ref(Str{line.data + i, line.len - i});
        }
    }
    for (const Str& line : m->passthrough) code_view = code_view || md_is_flag(line, str_lit("CodeView"));
    if (!unit || !code_view) {
        m->inst_locs.clear();
        m->debug_vars.clear();
        m->debug_globals.clear();
        for (Function& f : m->functions) f.subprogram = f.debug_var_count = 0;
        return;
    }
    // The table goes by number, and debug information is numbered from 0 with few gaps. What is numbered far
    // above that (the linker options cc_compile.cpp adds start at 1 << 30) describes nothing and is left out.
    u64 limit = u64{r->md_nodes.count} * 4 + 1024;
    u32 kept = r->md_nodes.count;
    while (kept && r->md_nodes.data[kept - 1].number >= limit) kept--;
    u32 count = kept ? r->md_nodes.data[kept - 1].number + 1 : 0;
    if (count) memset(static_cast<void*>(m->metadata.push_n(count)), 0, u64{count} * sizeof(Str));
    for (u32 i = 0; i < kept; i++) m->metadata.data[r->md_nodes.data[i].number] = r->md_nodes.data[i].line;
    m->compile_unit = unit;

    m->debug_locs.push(DebugLoc{});
    inst_locs_fill(m, m->insts.count, 0);
    m->debug_sites.push(DebugSite{});
    LocsMade made = {push_array_zero<u32>(r->scratch, u64{count} + 1), push_array_zero<u32>(r->scratch, u64{count} + 1), count};
    for (u32& loc : m->inst_locs) loc = make_loc(m, &made, loc, 0);
    // (Until now `site` is the node of the variable's own DILocation. One that is in no code needs no site.)
    for (DebugVar& var : m->debug_vars) {
        u32 loc = m->debug_sites.count > 1 ? make_loc(m, &made, var.site, 0) : 0;
        var.site = m->debug_locs.data[loc].site;
    }
}

}  // namespace

bool ir_read(Module* m, Str text, Arena* scratch_arena, ReadError* error) {
    UC_CHECK(text.data[text.len] == 0);
    Temp temp = temp_begin(scratch_arena);
    Reader reader = {};
    Reader* r = &reader;
    r->m = m;
    r->scratch = scratch_arena;
    r->begin = text.data;
    r->end = text.data + text.len;
    r->p = text.data;
    r->error = error;
    error->message[0] = 0;
    r->generation = 1;
    locals_grow(r);
    r->md_nodes.init(scratch_arena);
    r->md_named.init(scratch_arena);
    r->pending_blocks.init(scratch_arena);
    r->body_text.init(scratch_arena);
    r->comdat_index.init(&m->misc);  // (it may grow while what is in scratch is about to be given back)

    for (;;) {
        skip(r);
        if (r->failed) break;
        char c = *r->p;
        if (c == 0) break;
        if (c == 'd' && AT_WORD(r, "define")) {
            r->p += 6;
            parse_function(r, true);
            if (!r->failed && r->pending_blocks.count) resolve_block_addresses(r, r->fn.symbol);
        } else if (c == 'd' && AT_WORD(r, "declare")) {
            r->p += 7;
            parse_function(r, false);
        } else if (c == '@') {
            parse_global(r);
        } else if (c == '$') {
            r->p++;
            u32 comdat = comdat_for(r, parse_name(r));
            expect(r, '=');
            skip(r);
            if (!AT_WORD(r, "comdat")) {
                fail(r, "expected 'comdat'");
                break;
            }
            r->p += 6;
            skip(r);
            u32 len = word_len(r->p);
            u8 kind = COMDAT_ANY;
            if (len == 10 && memcmp(r->p, "exactmatch", 10) == 0) kind = COMDAT_EXACTMATCH;
            if (len == 7 && memcmp(r->p, "largest", 7) == 0) kind = COMDAT_LARGEST;
            if (len == 13 && memcmp(r->p, "nodeduplicate", 13) == 0) kind = COMDAT_NODEDUPLICATE;
            if (len == 8 && memcmp(r->p, "samesize", 8) == 0) kind = COMDAT_SAMESIZE;
            r->p += len;
            m->comdats.data[comdat].kind = kind;
        } else if (c == '%') {
            parse_type_def(r);
        } else if (c == '!') {
            Str line = take_line(r);
            if (is_digit(line.data[1])) {
                MdNode node = {};
                for (u64 i = 1; i < line.len && is_digit(line.data[i]); i++) node.number = node.number * 10 + static_cast<u32>(line.data[i] - '0');
                node.line = line;
                r->md_nodes.push(node);
            } else {
                r->md_named.push(line);
            }
        } else if (c == 'a' && AT_WORD(r, "attributes")) {
            r->p += 10;
            skip(r);
            if (*r->p != '#') {
                fail(r, "expected '#' after 'attributes'");
                break;
            }
            r->p++;
            u32 group = static_cast<u32>(parse_u64(r));
            expect(r, '=');
            expect(r, '{');
            const char* start = r->p;
            while (*r->p && *r->p != '}') {
                if (*r->p == '"') {
                    parse_quoted_raw(r);
                } else {
                    r->p++;
                }
            }
            Str body = {start, static_cast<u64>(r->p - start)};
            expect(r, '}');
            while (m->attr_groups.count <= group) m->attr_groups.push(Str{});
            m->attr_groups.data[group] = body;
        } else if (c == 't' && AT_WORD(r, "target")) {
            r->p += 6;
            skip(r);
            bool layout = AT_WORD(r, "datalayout");
            r->p += word_len(r->p);
            expect(r, '=');
            Str value = parse_quoted_raw(r);
            if (layout) {
                m->datalayout = value;
                // (The one thing that differs between the LLVM versions we are handed modules of.)
                bool i128_aligned = false;
                for (u64 i = 0; i + 8 <= value.len; i++) {
                    if (memcmp(value.data + i, "i128:128", 8) == 0) i128_aligned = true;
                }
                m->i128_align_log2 = i128_aligned ? 4 : 3;
            } else {
                m->triple = value;
            }
        } else if (c == 's' && AT_WORD(r, "source_filename")) {
            r->p += 15;
            expect(r, '=');
            m->source_filename = parse_quoted_raw(r);
        } else if (c == 'm' && AT_WORD(r, "module")) {
            m->passthrough.push(take_line(r));
        } else if (c == 'u' && (AT_WORD(r, "uselistorder") || AT_WORD(r, "uselistorder_bb"))) {
            take_line(r);
        } else {
            fail(r, "a line we do not read", Str{r->p, min_of<u64>(static_cast<u64>(r->end - r->p), 32)});
        }
    }

    if (!r->failed) {
        for (u32 i = 1; i < m->symbols.count && !r->failed; i++) {
            Symbol* s = &m->symbols.data[i];
            Str name = strtab_get(&m->strings, s->name);
            if (s->kind == SYM_NONE && intrinsic_of(name) != I_NOT) {
                // LLVM declares its own functions itself when a module does not.
                s->kind = SYM_FUNCTION;
                s->intrinsic = intrinsic_of(name);
                continue;
            }
            if (m->symbols.data[i].kind == SYM_NONE) {
                r->p = r->end;
                fail(r, "used and never declared", strtab_get(&m->strings, m->symbols.data[i].name));
            }
        }
        for (u32 i = 0; i < r->pending_blocks.count && !r->failed; i++) {
            PendingBlock* pending = &r->pending_blocks.data[i];
            const Symbol& fs = m->symbols.data[pending->function];
            if (pending->function && fs.kind == SYM_FUNCTION && (fs.flags & SF_DEFINED)) {
                u32 block = find_block_in_text(r->body_text.data[fs.body], pending->name);
                if (block) {
                    ConstAddr* addr = (pending->addr & RELOC_RARE) ? &m->rare_relocs.data[pending->addr & ~RELOC_RARE].addr : &m->addrs.data[pending->addr];
                    (pending->minus ? addr->minus_block : addr->block) = block;
                    pending->function = 0;
                }
            }
            if (r->pending_blocks.data[i].function) {
                r->p = r->end;
                fail(r, "blockaddress of a function that is not defined in the module");
            }
        }
    }
    if (!r->failed) {
        for (u32 i = 1; i < m->fn_attrs.count; i++) {
            const u32 flags = fn_attr_flags(m, strtab_get(&m->strings, m->fn_attrs.data[i].text), 0);
            m->fn_attrs.data[i].flags = flags & FA_FEATURES ? flags : flags | FA_BUILD_FEATURES | m->more_features;
        }
        m->fn_attrs.data[0].flags |= m->more_features;
        // Metadata kept for the printer: the named lists that are not debug information, and the
        // nodes they reach. Nothing an instruction named is kept, as no instruction names it now.
        std::sort(r->md_nodes.begin(), r->md_nodes.end(), [](const MdNode& a, const MdNode& b) { return a.number < b.number; });
        for (u32 i = 0; i < r->md_named.count; i++) {
            Str line = r->md_named.data[i];
            if (line.len >= 12 && memcmp(line.data, "!llvm.dbg.cu", 12) == 0) continue;
            m->passthrough.push(line);
            mark_metadata(r, line, 0);
        }
        for (u32 i = 0; i < r->md_nodes.count; i++) {
            if (r->md_nodes.data[i].kept) m->passthrough.push(r->md_nodes.data[i].line);
        }
        keep_debug_info(r);
    }
    temp_end(temp);
    return !r->failed;
}

Str read_file(Arena* arena, const char* path) {
    FILE* f = fopen(path, "rb");
    if (!f) return Str{};
    fseek(f, 0, SEEK_END);
    long size = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (size < 0) {
        fclose(f);
        return Str{};
    }
    char* data = push_array<char>(arena, static_cast<u64>(size) + 16);
    u64 got = fread(data, 1, static_cast<u64>(size), f);
    fclose(f);
    if (got != static_cast<u64>(size)) return Str{};
    memset(data + got, 0, 16);
    return Str{data, got};
}

}  // namespace uc::be
