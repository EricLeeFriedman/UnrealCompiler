// The backend's IR: a module as flat tables of small plain structs.
//
// It holds what an LLVM IR module holds that decides what the program does and what its object
// file must contain. What only permits optimizations (most metadata, value names) is not kept; the
// metadata that is debug information is, as text, with the line each instruction comes from.
// The reader (ir_read.h) fills it from LLVM IR text, the printer (ir_print.h) writes it back as
// LLVM IR text, the verifier (ir_verify.h) checks it, and the interpreter (interp.h) runs it.
//
// Layout, and why:
//
//   - Every table is module-wide and append-only while a module is read: instructions of all
//     functions are in one array, blocks in another, extra operands in a third. A function is
//     three ranges. Nothing is allocated per function, block or instruction.
//   - Inside a function everything is function-relative: a value is the index of the instruction
//     that makes it (plus one), a block its index in the function, an extra operand list its
//     offset in the function's extra range. So a function's ranges can be read by one thread
//     while others read theirs, and a pass that rewrites a function copies three ranges.
//   - An instruction is 16 bytes: opcode, a sub-opcode, flags, a type and two operands. The few
//     instructions with more operands (calls, phis, switches, general getelementptr) keep the
//     rest in the extra array. Loads, stores, stack slots, byte-offset address arithmetic,
//     arithmetic, compares, casts and branches, which are over 80% of what our frontend writes,
//     need nothing but their 16 bytes.
//   - An operand is 32 bits: a value of the function, a small integer, a global's address or an
//     entry of the constant table. Its type is always known from the instruction that uses it,
//     so small integers and `null` cost no table entry.
//   - A global variable's initializer is kept as the object file will have it: bytes, and the
//     addresses to patch into them (relocations). The printer turns that back into typed
//     constants by walking the variable's type.
//
// All types here are plain data and valid when zero. Index 0 of the type, symbol, constant and
// attribute tables is a "none" entry.
#pragma once

#include "base/arena.h"
#include "base/array.h"
#include "base/hash_index.h"
#include "base/string_table.h"

namespace uc::be {

// ---- types ----------------------------------------------------------------------------------------

using TypeId = u32;

enum TypeKind : u8 {
    TY_VOID = 0,
    TY_INT,       // count: bits
    TY_FLOAT,
    TY_DOUBLE,
    TY_PTR,       // count: the address space (T_PTR is 0; 256 and 257 are x86's gs and fs segments)
    TY_VECTOR,    // elem, count
    TY_ARRAY,     // elem, count
    TY_STRUCT,    // members: `count` entries of Module::type_members from `elem`
    TY_FUNCTION,  // members: the return type, then `count - 1` parameter types
    TY_LABEL,
    TY_TOKEN,
    TY_METADATA,
    TY_X86_FP80,
    TY_HALF,  // (kept next to x86_fp80: the two floating-point types no table of ours is laid out for)
     // read and printed; not laid out as the target lays it out anywhere we run
};

enum TypeFlags : u8 {
    TYF_PACKED = 1,    // a struct without padding
    TYF_VARARG = 2,    // a function type that ends in ...
    TYF_NAMED = 4,     // a struct with a name (Module::type_names): distinct from every other type
    TYF_OPAQUE = 8,    // a named struct whose body was not given (yet)
    TYF_LAID_OUT = 16  // size, align and the members' offsets are filled
};

struct Type {
    u8 kind;
    u8 flags;
    u8 align_log2;
    u8 pad;
    u32 elem;   // the element type, or where the members start
    u64 count;  // bits, elements or members
    u64 size;   // bytes a value takes in memory, padding to its alignment included
};
UC_ASSERT_PLAIN_DATA(Type);

// Fixed entries of every module's type table.
enum : TypeId {
    T_VOID = 0, T_I1, T_I8, T_I16, T_I32, T_I64, T_I128, T_FLOAT, T_DOUBLE, T_PTR, T_LABEL, T_TOKEN, T_METADATA, T_HALF,
    T_FIXED_COUNT
};

// ---- operands -------------------------------------------------------------------------------------

// 32 bits: a 2-bit kind and 30 bits of payload. 0 is "no operand".
using Operand = u32;
enum : u32 {
    OPK_VALUE = 0,   // payload: the instruction that makes the value, as its index in the function plus one
    OPK_IMM = 1,     // payload: a signed 30-bit integer (null, when the type is a pointer)
    OPK_GLOBAL = 2,  // payload: a symbol; the value is its address
    OPK_CONST = 3,   // payload: an entry of Module::consts
    OPK_SHIFT = 30,
    OP_PAYLOAD = (1u << 30) - 1,
};
constexpr u32 op_kind(Operand o) { return o >> OPK_SHIFT; }
constexpr u32 op_payload(Operand o) { return o & OP_PAYLOAD; }
constexpr Operand op_value(u32 value) { return value; }
constexpr Operand op_global(u32 symbol) { return (OPK_GLOBAL << OPK_SHIFT) | symbol; }
constexpr Operand op_const(u32 index) { return (OPK_CONST << OPK_SHIFT) | index; }
constexpr Operand op_imm(i64 v) { return (OPK_IMM << OPK_SHIFT) | (static_cast<u32>(v) & OP_PAYLOAD); }
constexpr bool fits_imm(i64 v) { return v >= -(1 << 29) && v < (1 << 29); }
constexpr i64 op_imm_value(Operand o) { return static_cast<i32>(o << 2) >> 2; }

enum ConstKind : u8 {
    CK_NONE = 0,
    CK_ZERO,    // zeroinitializer (and null); fixed entry C_ZERO
    CK_UNDEF,   // fixed entry C_UNDEF
    CK_POISON,  // fixed entry C_POISON
    CK_INT,     // bits: the value, zero-extended (an integer of up to 64 bits, or an inttoptr of one)
    CK_BIGINT,  // bits: where its 64-bit words start in Module::words, least significant first
    CK_FP,      // bits: the float's or the double's own bit pattern
    CK_AGG,     // bits: where its elements (Operands) start in Module::const_elems; the type has the count
    CK_BYTES,   // bits: where its bytes start in Module::data (a c"..." array)
    CK_ADDR,    // bits: an entry of Module::addrs (a symbol's address with arithmetic, a block's address)
    CK_NONE_TOKEN,  // `none`, the parent of a pad at the top of a function
    CK_ASM,     // bits: an entry of Module::asms (inline assembly, as a call's callee)
};
struct Const {
    u8 kind;
    u8 pad[3];
    TypeId type;  // 0 for the fixed entries, which take the type of where they are used
    u64 bits;
};
UC_ASSERT_PLAIN_DATA(Const);
enum : u32 { C_NONE = 0, C_ZERO, C_UNDEF, C_POISON, C_NONE_TOKEN, C_FIXED_COUNT };

// symbol + addend - minus, kept to the width of the constant's type. With `block`, the address of
// that block (index plus one) of the function `symbol`; with `minus_block`, of the function `minus`.
// `symbol` is 0 when no address is added (an integer minus an address).
struct ConstAddr {
    u32 symbol;
    u32 minus;
    u32 block;
    u32 minus_block;
    i64 addend;
};
UC_ASSERT_PLAIN_DATA(ConstAddr);

// ---- instructions ---------------------------------------------------------------------------------

// Below, for each opcode: what `type`, `a` and `b` are, and what its extra words are when it has
// any ("x:" is the offset in the function's extra range).
enum Opcode : u8 {
    OP_NONE = 0,
    OP_ARG,  // a parameter. type; a: its ParamAttr
    // Two operands of `type`.
    OP_ADD, OP_SUB, OP_MUL, OP_UDIV, OP_SDIV, OP_UREM, OP_SREM, OP_SHL, OP_LSHR, OP_ASHR, OP_AND, OP_OR, OP_XOR,
    OP_FADD, OP_FSUB, OP_FMUL, OP_FDIV, OP_FREM,
    OP_FNEG,    // a
    OP_FREEZE,  // a
    OP_ICMP, OP_FCMP,  // sub: the predicate; type: of the operands; a, b
    // Casts. type: the result's; a: the operand; b: the operand's type.
    OP_TRUNC, OP_ZEXT, OP_SEXT, OP_FPTRUNC, OP_FPEXT, OP_FPTOUI, OP_FPTOSI, OP_UITOFP, OP_SITOFP, OP_PTRTOINT,
    OP_INTTOPTR, OP_BITCAST,
    OP_ALLOCA,  // type: what is allocated; a: how many (0: one); b: the count's type; flags: the alignment
    OP_LOAD,    // type; a: the address; flags: MEM_*
    OP_STORE,   // type: the value's; a: the value; b: the address; flags: MEM_*
    OP_PTRADD,  // getelementptr i8: type: the offset's; a: the base; b: the offset in bytes; flags: GEP_*
    OP_GEP,     // type: the element type indexed from; a: x; b: the number of indices; flags: GEP_*.
                // x: base, then (index type, index) pairs
    OP_PHI,     // type; a: x; b: the number of incoming values. x: (value, block) pairs
    OP_SELECT,  // type; a: the condition; b: x. x: if true, if false, the condition's type
    OP_CALL,    // type: the result's; a: x (a CallWords header, then the arguments); sub: TAIL_*
    OP_INVOKE,  // as OP_CALL
    OP_EXTRACTVALUE,    // type: the result's; a: the aggregate; b: x. x: the aggregate's type, n, n indices
    OP_INSERTVALUE,     // type: the aggregate's; a: x. x: aggregate, value, the value's type, n, n indices
    OP_EXTRACTELEMENT,  // type: the result's; a: the vector; b: x. x: the vector's type, index, the index's type
    OP_INSERTELEMENT,   // type: the vector's; a: x. x: vector, element, index, the index's type
    OP_SHUFFLEVECTOR,   // type: the result's; a: x. x: first, second, their type, then one u32 per result
                        // element: which element of the two (0xFFFFFFFF: any)
    OP_ATOMICRMW,  // sub: RMW_*; type: the value's; a: the address; b: the value; flags: MEM_*
    OP_CMPXCHG,    // type: the value's; a: x; flags: MEM_*. x: address, expected, new, the result's type
    OP_FENCE,      // flags: MEM_ORDER, MEM_THREAD
    OP_VA_ARG,     // type; a: the va_list's address
    // Terminators.
    OP_RET,          // type: the value's, or void; a: the value
    OP_BR,           // a: the block
    OP_CONDBR,       // a: the condition; b: the block if true; type: the block if false (not a type)
    OP_SWITCH,       // type: the condition's; a: the condition; b: x. x: default block, n, n (value, block) pairs
    OP_INDIRECTBR,   // a: the address; b: x. x: n, n blocks
    OP_UNREACHABLE,
    OP_CATCHSWITCH,  // a: x. x: the parent pad (C_NONE_TOKEN: none), the unwind block (NO_BLOCK: the caller), n, n blocks
    OP_CATCHRET,     // a: the pad; b: the block
    OP_CLEANUPRET,   // a: the pad; b: the block (NO_BLOCK: unwinds to the caller)
    // Exception pads.
    OP_CATCHPAD,     // a: its catchswitch; b: x. x: n, n (type, operand) pairs
    OP_CLEANUPPAD,   // a: the parent pad (C_NONE_TOKEN: none); b: x, as OP_CATCHPAD
    OP_COUNT,
};
constexpr u32 NO_BLOCK = 0xFFFFFFFF;

constexpr bool op_is_terminator(u8 op) { return (op >= OP_RET && op <= OP_CLEANUPRET) || op == OP_INVOKE; }
constexpr bool op_is_pad(u8 op) { return op == OP_CATCHSWITCH || op == OP_CATCHPAD || op == OP_CLEANUPPAD; }

enum Predicate : u8 {
    // icmp
    P_EQ, P_NE, P_UGT, P_UGE, P_ULT, P_ULE, P_SGT, P_SGE, P_SLT, P_SLE,
    // fcmp
    P_FALSE, P_OEQ, P_OGT, P_OGE, P_OLT, P_OLE, P_ONE, P_ORD, P_UEQ, P_FUGT, P_FUGE, P_FULT, P_FULE, P_UNE, P_UNO, P_TRUE,
};
enum RmwOp : u8 { RMW_XCHG, RMW_ADD, RMW_SUB, RMW_AND, RMW_NAND, RMW_OR, RMW_XOR, RMW_MAX, RMW_MIN, RMW_UMAX, RMW_UMIN, RMW_FADD, RMW_FSUB, RMW_FMAX, RMW_FMIN };
// (TAIL_LAST: opt_tail found that it is the last thing the function does, so it can be a jump. `tail` in LLVM's text.)
enum TailKind : u8 { TAIL_NONE, TAIL_TAIL, TAIL_MUSTTAIL, TAIL_NOTAIL, TAIL_LAST };

// Inst::flags. Which bits mean something depends on the opcode.
enum : u16 {
    // Arithmetic and casts.
    F_NUW = 1, F_NSW = 2, F_EXACT = 4, F_DISJOINT = 8, F_NNEG = 16, F_SAMESIGN = 32,
    // Floating point (with the above never set): the fast-math flags, in the order LLVM prints them.
    FM_REASSOC = 1, FM_NNAN = 2, FM_NINF = 4, FM_NSZ = 8, FM_ARCP = 16, FM_CONTRACT = 32, FM_AFN = 64,
    // Memory: the low 6 bits are log2 of the alignment plus one (0: the type's own).
    MEM_ALIGN = 63, MEM_VOLATILE = 64, MEM_WEAK = 128,
    MEM_ORDER_SHIFT = 8, MEM_ORDER = 7 << 8,   // AtomicOrder; a cmpxchg's on success
    MEM_FAIL_SHIFT = 11, MEM_FAIL = 7 << 11,   // a cmpxchg's on failure
    MEM_THREAD = 128,                          // (on a fence) for this thread alone: the compiler moves nothing across it, the processor may
    LOAD_SIGNED = 128,                         // (on a load, set by the code generator) with its sign in all of the register
    MEM_INALLOCA = 64,                         // (on an alloca)
    MEM_GS = 0x4000, MEM_FS = 0x8000,          // a load or store through `ptr addrspace(256)` or `(257)`: relative to gs or fs
    // getelementptr.
    GEP_INBOUNDS = 1, GEP_NUW = 2, GEP_NUSW = 4,
    // A call (beside its fast-math flags): a musttail call that passes on its caller's variable arguments (...).
    CALL_FORWARDS_VARARGS = 0x8000,
    // A conditional branch: the program seldom goes to the block if true, or to the one if false (`!prof`, from __builtin_expect).
    BR_SELDOM_YES = 1, BR_SELDOM_NO = 2,
};
inline u16 br_turned(u16 flags) { return static_cast<u16>((flags & BR_SELDOM_YES ? BR_SELDOM_NO : 0) | (flags & BR_SELDOM_NO ? BR_SELDOM_YES : 0)); }
// Inst::sub of an alloca whose uses are between marks, and of the stores that are these marks: nobody has used the slot before
// SLOT_STARTS, or on the way from a SLOT_ENDS to the next one. What such a store stores is the undefined value of the slot's
// type, so to anyone who does not know of marks it is what it says. (The inliner makes them; the text has nothing of them.)
enum SlotMark : u8 { SLOT_HAS_MARKS = 1, SLOT_STARTS = 1, SLOT_ENDS = 2 };
enum AtomicOrder : u8 { AO_NONE, AO_UNORDERED, AO_MONOTONIC, AO_ACQUIRE, AO_RELEASE, AO_ACQ_REL, AO_SEQ_CST };

struct Inst {
    u8 op;
    u8 sub;
    u16 flags;
    TypeId type;
    Operand a;
    Operand b;
};
UC_ASSERT_PLAIN_DATA(Inst);
static_assert(sizeof(Inst) == 16);
// Whether a branch seldom goes on to what is at `slot`, one of its two.
inline bool is_seldom(const Inst& end, const u32* slot) { return end.op == OP_CONDBR && end.b != end.type && (end.flags & (slot == &end.b ? BR_SELDOM_YES : BR_SELDOM_NO)); }
inline bool goes_seldom(const Inst& end, u32 to) { return is_seldom(end, end.b == to ? &end.b : &end.type); }
inline bool is_slot_mark(const Inst& inst) { return inst.op == OP_STORE && inst.sub != 0; }

// The header of a call's extra words; `arg_count` CallArg follow it.
struct CallWords {
    Operand callee;
    TypeId fn_type;   // the callee's function type, when the call writes it (it must for `...`); else 0
    u32 ret_attrs;    // a ParamAttr
    u32 fn_attrs;     // a FnAttr
    u32 arg_count;
    Operand funclet;  // the pad the call is in (its "funclet" bundle), or 0
    u32 normal;       // an invoke's blocks
    u32 unwind;
    u32 cconv;        // 0: the C calling convention; else LLVM's number
};
UC_ASSERT_PLAIN_DATA(CallWords);
struct CallArg {
    Operand value;
    TypeId type;
    u32 attrs;  // a ParamAttr
};
UC_ASSERT_PLAIN_DATA(CallArg);
constexpr u32 CALL_WORDS = sizeof(CallWords) / 4, CALL_ARG_WORDS = sizeof(CallArg) / 4;

struct Block {
    u32 first_inst;  // in the function
    u32 inst_count;
};
UC_ASSERT_PLAIN_DATA(Block);

// ---- attributes -----------------------------------------------------------------------------------

// Attributes are kept as the text they were written with, interned, so that the printer gives
// LLVM back exactly what it was given; what the backend itself acts on is parsed out beside it.
enum : u32 {
    PA_SRET = 1, PA_BYVAL = 2, PA_ZEROEXT = 4, PA_SIGNEXT = 8, PA_INREG = 16, PA_INALLOCA = 32, PA_PREALLOCATED = 64,
    PA_NEST = 128, PA_BYREF = 256,
};
struct ParamAttr {
    StrId text;
    u32 flags;
    TypeId type;   // of sret, byval, inalloca, byref
    u32 align;     // bytes; 0: not given
};
UC_ASSERT_PLAIN_DATA(ParamAttr);

enum : u32 {
    FA_NORETURN = 1, FA_RETURNS_TWICE = 2, FA_NAKED = 4, FA_NOINLINE = 8, FA_ALWAYSINLINE = 16, FA_NOUNWIND = 32,
    FA_OPTNONE = 64, FA_NOBUILTIN = 128, FA_STRICTFP = 256,
    FA_F16C = 512, FA_AVX = 1024,  // the target features have +f16c, +avx or any later one
    FA_INLINEHINT = 2048, FA_SSP = 4096 /* ssp, sspstrong or sspreq */,
    FA_SSSE3 = 8192, FA_SSE41 = 16384, FA_SSE42 = 32768, FA_POPCNT = 65536,  // the same: +ssse3 or any later one, ...
    FA_FEATURES = 131072,  // it has "target-features"
    // What every build has (-msse4.2, which is what LLVM is given with our frontend's modules too). It holds for a function that
    // says nothing of its features: our frontend writes them only where one has more than that.
    FA_BUILD_FEATURES = FA_SSSE3 | FA_SSE41 | FA_SSE42 | FA_POPCNT,
};
struct FnAttr {
    StrId text;  // the keywords and "#n" as written (a group's text is Module::attr_groups[n])
    u32 flags;   // FA_*, the groups it names included
};
UC_ASSERT_PLAIN_DATA(FnAttr);

// ---- symbols --------------------------------------------------------------------------------------

enum SymKind : u8 { SYM_NONE = 0, SYM_FUNCTION, SYM_VARIABLE, SYM_ALIAS };
enum Linkage : u8 {
    L_EXTERNAL = 0, L_PRIVATE, L_INTERNAL, L_AVAILABLE_EXTERNALLY, L_LINKONCE, L_WEAK, L_COMMON, L_APPENDING,
    L_EXTERN_WEAK, L_LINKONCE_ODR, L_WEAK_ODR,
};
enum Visibility : u8 { V_DEFAULT = 0, V_HIDDEN, V_PROTECTED };
enum DllStorage : u8 { DLL_NONE = 0, DLL_IMPORT, DLL_EXPORT };
enum TlsModel : u8 { TLS_NONE = 0, TLS_GENERAL, TLS_LOCALDYNAMIC, TLS_INITIALEXEC, TLS_LOCALEXEC };
enum : u8 {
    SF_DEFINED = 1,        // has a body or an initializer
    SF_DSO_LOCAL = 2,
    SF_UNNAMED_ADDR = 4,
    SF_LOCAL_UNNAMED_ADDR = 8,
    SF_CONSTANT = 16,      // a variable that is `constant`
    SF_EXTERNALLY_INITIALIZED = 32,
    SF_NUMBERED = 64,      // named by a number (@0) in the text
    SF_VECTORCALL = 128,   // a function called by __vectorcall, which its name in the object says too
};

// A named thing with an address: a function, a variable or an alias.
struct Symbol {
    StrId name;
    u8 kind;
    u8 linkage;
    u8 visibility;
    u8 dll;
    u8 flags;
    u8 tls;               // a variable's TlsModel; of an SF_VECTORCALL function: how many parameters are sret
    u8 align_log2_plus1;  // 0: not given
    u8 intrinsic;         // an Intrinsic, for a function LLVM itself defines
    TypeId type;          // a function's type, a variable's value type, an alias's value type
    u32 comdat;           // an entry of Module::comdats, or 0
    StrId section;
    u32 body;             // a function: its entry in Module::functions (0: declared only);
                          // a variable: its entry in Module::variables; an alias: an entry of Module::consts
    u32 attrs;            // a function's FnAttr; a variable's attribute text (a StrId's value)
};
UC_ASSERT_PLAIN_DATA(Symbol);

struct Function {
    u32 symbol;
    u32 first_inst, inst_count;    // in Module::insts; the parameters' OP_ARG come first
    u32 first_block, block_count;  // in Module::blocks
    u32 first_extra, extra_count;  // in Module::extra
    u32 arg_count;
    u32 ret_attrs;                 // a ParamAttr
    Operand personality;
    u32 cconv;
    u32 subprogram;                // the metadata node that describes it, plus one (Module::metadata)
    u32 first_debug_var, debug_var_count;  // in Module::debug_vars
    u32 first_debug_note, debug_note_count;  // in Module::debug_notes
    Operand coro_frame;            // of a part of a coroutine: the value that is the address of the coroutine's frame
};
UC_ASSERT_PLAIN_DATA(Function);

// A variable's initializer: `size` bytes at `data` in Module::data, unless `zero` (then no bytes are
// kept), and the relocations that apply to them.
struct Variable {
    u32 symbol;
    u32 first_reloc, reloc_count;  // in Module::relocs, sorted by offset
    u8 zero;
    u8 pad[3];
    u64 data;
    u64 size;
};
UC_ASSERT_PLAIN_DATA(Variable);

// The 8 bytes at `offset` in the variable are a symbol's address plus `addend`. With RELOC_RARE set
// in `symbol`, the rest of it is an entry of Module::rare_relocs instead, which says what is there.
struct Reloc {
    u32 offset;
    u32 symbol;
    i64 addend;
};
UC_ASSERT_PLAIN_DATA(Reloc);
constexpr u32 RELOC_RARE = 0x80000000;
struct RareReloc {
    ConstAddr addr;
    u32 size;  // bytes patched: 1, 2, 4 or 8
    u32 pad;
};
UC_ASSERT_PLAIN_DATA(RareReloc);

enum ComdatKind : u8 { COMDAT_ANY = 0, COMDAT_EXACTMATCH, COMDAT_LARGEST, COMDAT_NODEDUPLICATE, COMDAT_SAMESIZE };
struct Comdat {
    StrId name;
    u8 kind;
    u8 pad[3];
};
UC_ASSERT_PLAIN_DATA(Comdat);

// Functions LLVM defines that the backend treats by name. Others keep I_OTHER and are looked up by
// their names where they are needed.
enum Intrinsic : u8 { I_NOT = 0, I_OTHER, I_MEMCPY, I_MEMMOVE, I_MEMSET, I_DBG, I_LIFETIME, I_VA_START, I_VA_END, I_VA_COPY, I_THREAD_VARIABLE };

// ---- debug information ----------------------------------------------------------------------------

// Where an instruction comes from (a DILocation).
struct DebugLoc {
    u32 line;   // 0: none
    u32 scope;  // the metadata node of the function or block it is in, plus one
    u32 site;   // where that function was inlined: in Module::debug_sites; 0: it was not
};
UC_ASSERT_PLAIN_DATA(DebugLoc);

// A call that was replaced by the body of what it calls.
struct DebugSite {
    u32 function;  // that function: the metadata node that describes it, plus one
    u32 loc;       // the call's line, in Module::debug_locs. It may be in a function that was inlined too.
};
UC_ASSERT_PLAIN_DATA(DebugSite);

// A variable of the program that is in a stack slot (llvm.dbg.declare).
struct DebugVar {
    u32 slot;  // the alloca: its instruction in the function; or with DEBUG_VAR_IN_CORO where it is in the coroutine's
               // frame (Function::coro_frame); or DEBUG_VAR_NO_SLOT
    u32 node;  // what describes it: a metadata node plus one; with DEBUG_VAR_POINTER when the slot has its address
    u32 site;  // of a function that was inlined, where: in Module::debug_sites; else 0
};
UC_ASSERT_PLAIN_DATA(DebugVar);
// From just before an instruction on, some bytes of a variable are a value: what the optimizer leaves of a variable whose
// stack slot is gone (it writes these, nothing reads them from a file). No code depends on them.
struct DebugNote {
    u32 at;        // the instruction, in its function
    u32 var;       // of the function's variables
    Operand value; // 0: not known
    u32 offset, size;
    u32 flags;     // NOTE_*
};
UC_ASSERT_PLAIN_DATA(DebugNote);
enum : u32 {
    NOTE_JOIN = 1,  // the variable has not changed: here ways meet by which it came to have different values
    NOTE_PART = 2,  // the variable has more bytes than these
    NOTE_IN_SLOT = 4,  // the value is an alloca, and the variable what that has where the note's block starts (from opt_thread to opt_rebuild)
};
constexpr u32 DEBUG_VAR_POINTER = 0x80000000, DEBUG_VAR_IN_CORO = 0x80000000, DEBUG_VAR_NO_SLOT = 0xFFFFFFFF;

// A variable the module defines that a node describes (`!dbg`).
struct DebugGlobal {
    u32 symbol;
    u32 node;  // plus one: a DIGlobalVariableExpression
};
UC_ASSERT_PLAIN_DATA(DebugGlobal);

// ---- the module -----------------------------------------------------------------------------------

struct ModuleDesc {
    // 0 picks the default for any field.
    u64 reserve_scale;  // every table's reservation is multiplied by this (default 1: tables for a module of 4 GB of text)
};
UC_ASSERT_PLAIN_DATA(ModuleDesc);

struct Module {
    // Each table has an arena of its own, so each grows in place.
    Arena arenas[27];
    Arena misc;  // small things read once: names, the hash indexes
    StringTable strings;  // symbol names, sections, attribute texts, comdat and type names

    Array<Type> types;
    Array<TypeId> type_members;
    Array<u64> member_offsets;  // beside type_members, for structs that are laid out
    Array<StrId> type_names;    // beside types (0: none)
    HashIndex type_index;
    u32 int_types[129];         // by bits; 0: not made yet

    Array<Symbol> symbols;
    Array<u32> symbol_of_name;  // by StrId value: the symbol, or 0
    Array<Function> functions;
    Array<Variable> variables;
    Array<Comdat> comdats;
    Array<Block> blocks;
    Array<Inst> insts;
    Array<u32> extra;

    Array<Const> consts;
    Array<Operand> const_elems;
    Array<u64> words;
    Array<ConstAddr> addrs;
    Array<u8> data;
    Array<Reloc> relocs;
    Array<RareReloc> rare_relocs;

    Array<ParamAttr> param_attrs;   // by StrId: found through attr_of_text
    Array<FnAttr> fn_attrs;
    u32 more_features;  // FA_*: what this build has besides FA_BUILD_FEATURES (/arch:AVX2), set after module_reset and before reading
    Array<u32> attr_of_text;        // by StrId value: (the ParamAttr or FnAttr) or 0
    Array<Str> attr_groups;         // by group number: the text between the braces (data null: no such group)
    Array<Str> passthrough;         // module-level lines kept as they were and printed back: metadata, module asm
    // Debug information, all six empty when the module has none that the object should have.
    Array<u32> inst_locs;           // beside insts: an entry of debug_locs (0: none)
    Array<DebugLoc> debug_locs;
    Array<DebugSite> debug_sites;
    Array<DebugVar> debug_vars;     // of each function, in the order it declares them
    Array<DebugNote> debug_notes;   // of each function, by instruction
    Array<DebugGlobal> debug_globals;
    Array<Str> metadata;            // by number: the node's whole line (data null: no such node). metadata.h reads it
    u32 compile_unit;               // the node of the first one, plus one

    Array<Str> asms;                // inline assembly, as written from `asm` to the end of its strings

    Str source_filename;
    Str datalayout;
    Str triple;
    u8 i128_align_log2;
};
UC_ASSERT_PLAIN_DATA(Module);

bool module_init(Module* m, const ModuleDesc& desc = {});
void module_destroy(Module* m);
// Empties every table (memory stays committed), ready for another module.
void module_reset(Module* m);

// Instructions up to `end` (an index in Module::insts) that have no entry of inst_locs yet get `loc`.
inline void inst_locs_fill(Module* m, u32 end, u32 loc) {
    while (m->inst_locs.count < end) m->inst_locs.push(loc);
}

// ---- types: making and measuring ------------------------------------------------------------------

TypeId type_int(Module* m, u32 bits);
TypeId type_ptr(Module* m, u32 address_space);
TypeId type_vector(Module* m, TypeId elem, u64 count);
TypeId type_array(Module* m, TypeId elem, u64 count);
// The symbol of that name: one of kind SYM_NONE when there was none.
u32 symbol_named(Module* m, Str name);
// `members` are copied. A function's are the return type, then the parameters.
TypeId type_struct(Module* m, const TypeId* members, u32 count, bool packed);
TypeId type_function(Module* m, const TypeId* members, u32 count, bool vararg);
// The struct of that name: made opaque when it is new. type_set_body gives it its members.
TypeId type_named(Module* m, StrId name);
void type_set_body(Module* m, TypeId named, const TypeId* members, u32 count, bool packed);

// Fills size, alignment and member offsets (of the type and of what it is made of).
void type_lay_out(Module* m, TypeId t);
inline const Type& type_get(Module* m, TypeId t) {
    Type& type = m->types[t];
    if (!(type.flags & TYF_LAID_OUT)) [[unlikely]] type_lay_out(m, t);
    return type;
}
inline u64 type_size(Module* m, TypeId t) { return type_get(m, t).size; }
inline u64 type_align(Module* m, TypeId t) { return u64{1} << type_get(m, t).align_log2; }
// Bytes a store writes: without the padding after an odd-sized integer.
u64 type_store_size(Module* m, TypeId t);
inline bool type_is_aggregate(const Module* m, TypeId t) { return m->types.data[t].kind == TY_STRUCT || m->types.data[t].kind == TY_ARRAY; }
// The type of member `index` of a struct, or the element type of an array or vector.
TypeId type_member(Module* m, TypeId t, u64 index);
u64 type_member_offset(Module* m, TypeId t, u64 index);
// What index `k` of a getelementptr, of value `v`, adds to an address of a `*t`: `at` + `v` * `size` bytes. `*t` is then the type of
// what is there. Of a struct's index, which is a constant in valid IR, `size` is 0; for any other `v` need not be known.
struct GepStep {
    u64 size;
    i64 at;
};
UC_ASSERT_PLAIN_DATA(GepStep);
GepStep gep_step(Module* m, TypeId* t, u32 k, i64 v);

// ---- reading a function ---------------------------------------------------------------------------

// Whether two operands of one floating-point type are the same: a constant may be written more than once.
inline bool same_number(const Module* m, Operand a, Operand b) {
    if (a == b) return true;
    if (op_kind(a) != OPK_CONST || op_kind(b) != OPK_CONST) return false;
    const Const &x = m->consts.data[op_payload(a)], &y = m->consts.data[op_payload(b)];
    if ((x.kind != CK_FP && x.kind != CK_ZERO) || (y.kind != CK_FP && y.kind != CK_ZERO)) return false;
    return (x.kind == CK_FP ? x.bits : 0) == (y.kind == CK_FP ? y.bits : 0);
}

inline Slice<Inst> function_insts(const Module* m, const Function* f) { return Slice<Inst>{m->insts.data + f->first_inst, f->inst_count}; }
inline Slice<Block> function_blocks(const Module* m, const Function* f) { return Slice<Block>{m->blocks.data + f->first_block, f->block_count}; }
inline u32* function_extra(const Module* m, const Function* f) { return m->extra.data + f->first_extra; }
// The type of the value an instruction makes (T_VOID when it makes none).
TypeId inst_result_type(Module* m, const Function* f, const Inst* inst);

// An operand with the type it is used at.
struct TypedOperand {
    Operand value;
    TypeId type;
};
UC_ASSERT_PLAIN_DATA(TypedOperand);
// Appends every value an instruction uses (not the blocks it names) to `out`, in the order they are written.
void inst_operands(Module* m, const Function* f, const Inst* inst, Array<TypedOperand>* out);
// Appends the blocks an instruction can pass control to. An invoke's are its normal block, then its unwind block.
void inst_successors(const Module* m, const Function* f, const Inst* inst, Array<u32>* out);

// A constant of 128 bits that is a small number, with its sign.
bool small_i128(const Module* m, Operand o, i64* out);

// The same as places to write, for a pass that copies an instruction and gives the copy other operands: `extra`
// is the function's extra words, `inst` an instruction whose extra words are in it.
void inst_operand_slots(u32* extra, Inst* inst, Array<Operand*>* out);
void inst_successor_slots(u32* extra, Inst* inst, Array<u32*>* out);
// The field of `inst` that says where its extra words start, and how many it has; null when it has none.
u32* inst_extra_field(const Module* m, const u32* extra, Inst* inst, u32* count);

inline Str symbol_name(const Module* m, u32 symbol) { return strtab_get(&m->strings, m->symbols.data[symbol].name); }

}  // namespace uc::be
