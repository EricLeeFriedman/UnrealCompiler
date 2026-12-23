// Inside the code generator: the state of the function being generated, and what its files
// (codegen.cpp, cg_analyze.cpp, cg_registers.cpp, cg_scalar.cpp, cg_memory.cpp, cg_call.cpp, cg_intrinsic.cpp,
// cg_vector.cpp, cg_wide.cpp, cg_lane.cpp, cg_x86.cpp, cg_asm.cpp) call in each other. The design is described at the top of codegen.cpp.
#pragma once

#include "backend/codegen.h"
#include "backend/x64.h"

namespace uc::be {

// ---- types, as the generator sees them ------------------------------------------------------------

enum ValueClass : u8 {
    C_VOID = 0,  // void
    C_GPR,       // an integer of up to 64 bits, or a pointer: a general register. The bits above the
                 // value's width are not defined unless the value is marked VF_ZX.
    C_XMM,       // a float, a double, a half (its 16 bits at the bottom), a vector of exactly 16 bytes
    C_MEM,       // anything else (wide integers, aggregates, other vectors): always in the frame, laid
                 // out as in memory, except that a vector of i1 has a byte for each element
};
struct TyInfo {
    u8 cls;
    u8 size;      // C_GPR: 4 or 8, C_XMM: 4, 8 or 16: the operand size, and what a spill takes
    u8 kind;      // TypeKind
    u8 ready;
    u32 bits;     // of an integer (64 for a pointer), or of a float or double
    u32 store;    // bytes a store writes
    u32 cell;     // bytes its place in the frame takes
};
UC_ASSERT_PLAIN_DATA(TyInfo);

// ---- values ---------------------------------------------------------------------------------------

constexpr u8
    VF_CROSS = 1,    // used outside the block that makes it, or a phi: it has a home (`var`, or `slot`)
    VF_IN_MEM = 2,   // `slot` holds it now
    VF_ZX = 4,       // the bits above its width are zero
    VF_LAZY = 8,     // an address that is a constant distance from the frame or a symbol: computed where used
    VF_FOLDED = 16,  // an address only used as one, in its own block: part of the using instruction
    VF_DEFERRED = 32,  // a compare whose one use is the branch or select that consumes the flags
    VF_ALIAS = 64,   // read from a promoted variable's register, which still holds it
    VF_DEAD = 128;   // not used by anything, and nothing is lost without it

struct Value {
    u8 cls;
    Reg reg;      // the temporary register that holds it now, or NO_REG
    u8 flags;     // VF_*
    u8 size;      // as TyInfo's
    i32 slot;     // its place in the frame, or NO_SLOT
    u32 uses;     // that have not been generated yet
    u32 var;      // the variable (index in FnCg::vars) whose register is its home, or which it aliases;
                  // of a folded or lazy address: its entry in FnCg::folds
};
UC_ASSERT_PLAIN_DATA(Value);
constexpr i32 NO_SLOT = -1;

// base + index << scale + disp
struct Fold {
    Operand base;
    Operand index;  // a 64-bit value, or 0
    i32 disp;
    u8 scale;
    u8 pad[3];
};
UC_ASSERT_PLAIN_DATA(Fold);

// Something that may have a register of its own for a stretch of blocks: a stack slot of the
// program that is only loaded and stored whole, or a value used in several blocks.
struct Var {
    u32 inst;          // the alloca, or the instruction that makes the value
    Reg reg;           // a callee-saved register, or NO_REG
    u8 cls;
    u8 size;
    u8 is_alloca;
    i32 slot;          // when it has no register, or is `doubled`
    u32 first, last;   // the blocks (by position) between which it is live
    bool gaps;         // a value: but not in all of them
    bool only_wanted;  // a value of one block that a phi is given: it is a variable only in that phi's register
    u32 weight;        // accesses, eight times as many for each loop they are in
    TypeId type;
    u32 part;          // the only part of the function it is used in, or SEVERAL_PARTS
    bool doubled;      // in its register for the function itself, and in its slot for the funclets
};
UC_ASSERT_PLAIN_DATA(Var);
// Where a value that is a variable is used or made.
struct VarUse {
    u32 var;
    u32 position;      // of the block
    u32 at;            // the instruction
    u32 other;         // a variable it becomes there, or comes from, or 0
};
UC_ASSERT_PLAIN_DATA(VarUse);
constexpr u32 NO_PART = 0xFFFFFFFF, SEVERAL_PARTS = 0xFFFFFFFE;

// An alloca aligned to more than the frame is: somewhere in `area` is an address that will do.
struct Overaligned {
    u32 inst;
    i32 area;
    u32 align;
};
UC_ASSERT_PLAIN_DATA(Overaligned);

// Four bytes of an epilogue that wait for the size of the frame.
struct EpilogueField {
    u32 offset;
    u32 what;  // 0: the size; n: where the nth saved xmm register is
};
UC_ASSERT_PLAIN_DATA(EpilogueField);

// The function itself (0), or one of its funclets: code the unwinder calls to clean up or to catch
// (cg_eh.cpp). Each is generated whole, one after another.
struct FnPart {
    u32 pad;            // the block it starts with
    u32 first, last;    // its blocks: positions, `last` not one of them
    u32 saved;          // (of a funclet) callee-saved registers it uses
    u32 start, end;     // its code, from the start of the body
    u32 first_unwind;   // (of a funclet) as CodePart's
    u8 unwind_count, prologue_size;
    u8 is_catch;        // of a C++ exception: the unwinder looks for handlers of what it throws
    u8 pad_;
    u32 frame;          // from the stack pointer after its prologue to where it was before the call
};
UC_ASSERT_PLAIN_DATA(FnPart);

// A call that may throw.
struct EhCall {
    u32 start, end;     // in the body: the call, and where it returns to
    i32 state;
};
UC_ASSERT_PLAIN_DATA(EhCall);

struct EhTables;        // what cg_eh.cpp knows of the function's pads

enum EhKind : u8 { EH_NONE = 0, EH_CXX /* __CxxFrameHandler3 */, EH_SEH /* __C_specific_handler */ };

struct FnCg {
    Codegen* cg;
    Module* m;
    const Function* f;
    const Inst* insts;
    const Block* blocks;
    u32* extra;
    Arena* scratch;
    TyInfo* types;   // of the module, by TypeId
    u32 type_capacity;
    CodegenError* error;
    bool failed;

    Asm a;

    Value* values;       // by instruction
    u32* block_of;       // by instruction: its block
    Array<Fold> folds;
    Array<Var> vars;     // entry 0: none
    Array<Overaligned> overaligned;
    u32* order;          // the blocks in the order they are generated; order_count of them
    u32 order_count;
    u32* position;       // by block: its place in `order` (~0: not reachable)
    u32* pred_count;     // by block: edges from reachable blocks
    u32* loop_depth;     // by position
    u32* block_start;    // by block: where its code starts
    u8* block_flags;     // by block: BF_*
    u32 at;              // position of the block being generated
    u32 block;           // the block being generated

    // Registers.
    u32 owner[32];       // the value (its instruction plus one) a temporary register holds, or 0
    u32 temps;           // registers temporaries may take in this block
    u32* lent;           // by position: those they may not, which variables have there; or null
    bool lend;           // variables may have some of those registers
    bool out_of_registers;
    u32 locked;          // registers this instruction is using
    u32 taken;           // registers this instruction took for itself: free again after it
    u32 next_victim;
    u32 saved;           // callee-saved registers the function uses
    Array<u32> aliases;  // values that alias a variable's register, since the start of the block
    Array<i32> free_slots[2];     // of 8 and 16 bytes
    Array<i32> dead_slots[2];     // free after this instruction

    // Frame. Offsets are from the stack pointer after the prologue (kept in rbp when the function
    // moves it): first the space for the arguments of calls, then everything else.
    u32 frame_size;
    u32 outgoing;            // bytes of it for the arguments of calls
    bool frame_known;        // everything has its place: the next two are set
    u32 stack_bytes;         // what the prologue takes from the stack pointer after the pushes
    u32 xmm_saves;           // where the first saved xmm register is
    bool dynamic_stack;      // has an alloca of a size not known here
    bool returns_twice;      // calls setjmp, or what the compiler has for it
    bool calls_setjmp;       // calls the library's
    bool saves_arguments;    // variadic: the four argument registers are stored in their home space
    bool forwards_arguments; // a musttail call that passes on `...`
    bool has_calls;
    bool sret_hidden;        // returns through a pointer the caller passes, which the IR does not show
    u32 arg_slots;           // that the function's named arguments take
    i32 sret_slot;           // where the pointer to return in rax is kept, or NO_SLOT
    i32 forward_slot;        // forwards_arguments: rcx, rdx, r8, r9, xmm0-3 as they came
    // Exceptions.
    EhKind eh;               // EH_NONE: nothing here handles any, and there is one part
    u32 part;                // the one being generated
    u32 part_end;            // position of its last block plus one
    Array<FnPart> parts;       // (empty when there is one)
    u32* part_of;            // by block; null when there is one
    EhTables* eh_tables;
    Array<EhCall> eh_calls;
    Array<EscapedSlot> recovers;  // `at`: in the body
    Array<u32> passed;       // while the edges of a call that unwinds are generated: the blocks before
                             // `block`, which are catchswitches but for the first
    u32 last_call;           // where the last call returns to
    i32 unwind_help;         // eight bytes the C++ handler keeps in the frame

    // Line numbers.
    const u32* locs;         // beside insts: entries of Module::debug_locs. Null: none are wanted
    Array<LineEntry> lines;  // offsets in the body
    u32 line_from;           // code from here on is not in `lines` yet
    u32 ret_loc;             // the return's furthest down the source: the epilogue is on its line
    bool block_has_line;     // something in this block was
    u32 body_end;            // where the code that returns starts
    bool has_asm;

    u32 epilogue;            // the label of the code that returns
    bool epilogue_used;
    Array<EpilogueField> epilogue_fields;
};
UC_ASSERT_PLAIN_DATA(FnCg);

enum : u8 {
    BF_SHADOW = 1,     // reached by indirectbr: its phis are written to shadow slots by every predecessor
    BF_ADDRESS = 2,    // its address is taken
};

// ---- failure --------------------------------------------------------------------------------------

// The function has something that is not generated. The first reason stays; generation goes on to
// the end of the instruction, writing code nobody will use.
void cg_fail(FnCg* c, const char* format, ...);

// ---- types ----------------------------------------------------------------------------------------

const TyInfo& type_info_slow(FnCg* c, TypeId t);
inline const TyInfo& type_info(FnCg* c, TypeId t) {
    // (A type may be made while code is generated, past the end of the table.)
    if (t >= c->type_capacity || !c->types[t].ready) [[unlikely]] return type_info_slow(c, t);
    return c->types[t];
}
// A vector's elements.
struct VecInfo {
    TypeId elem;
    u8 kind;      // of the element: TypeKind
    u8 pad[3];
    u32 count;
    u32 bits;     // of an element
    u32 stride;   // bytes from one to the next, in a register or a cell
};
UC_ASSERT_PLAIN_DATA(VecInfo);
VecInfo vec_info(FnCg* c, TypeId vector);
inline bool is_vector(FnCg* c, TypeId t) { return c->m->types.data[t].kind == TY_VECTOR; }

// ---- analysis (cg_analyze.cpp) --------------------------------------------------------------------

void analyze(FnCg* c);
// (cg_registers.cpp) Gives registers to the variables that matter most. `exact`: a value has its own
// only where `uses` say that it is live, and else in every block from its first to its last.
void choose_registers(FnCg* c, Slice<const VarUse> uses, bool exact);

// Calls visit(operand, type) for every value `inst` uses (not a phi's), and use_kind as below.
enum UseKind : u8 { USE_PLAIN = 0, USE_ADDRESS /* of a load or store */, USE_STORED, USE_CONDITION, USE_PTR_BASE };

// ---- frame ----------------------------------------------------------------------------------------

i32 frame_alloc(FnCg* c, u32 size, u32 align);
// (A funclet has a frame of its own for its calls, and rbp points at the function's.)
// A value with a register of its own is found there, whatever else holds a copy. (`var` of an
// address that is not computed says where its parts are, not which variable it is.)
inline Reg home_reg(const FnCg* c, const Value* v) {
    if (!v->var || (v->flags & (VF_LAZY | VF_FOLDED))) return NO_REG;
    const Var& var = c->vars[v->var];
    return var.doubled && c->part ? NO_REG : var.reg;
}
inline Reg frame_base(const FnCg* c) { return c->dynamic_stack || c->part ? RBP : RSP; }
inline Mem frame_mem(const FnCg* c, i32 offset) { return mem_base(frame_base(c), offset); }
// A place of 8 or 16 bytes (or `size`, rounded up) until the end of this instruction.
i32 temp_slot(FnCg* c, u32 size);

// ---- registers (codegen.cpp) ----------------------------------------------------------------------

// These two are never given to a value: every instruction may use them between its own steps.
constexpr Reg SCRATCH = R11, XSCRATCH = XMM5;

inline Value* value_of(FnCg* c, Operand o) { return &c->values[op_payload(o) - 1]; }
inline bool is_value(Operand o) { return op_kind(o) == OPK_VALUE && o != 0; }

// Any register of the class that is not locked, emptied if it must be; it is this instruction's until its end.
Reg take_reg(FnCg* c, u8 cls);
inline Reg take_g(FnCg* c) { return take_reg(c, C_GPR); }
inline Reg take_x(FnCg* c) { return take_reg(c, C_XMM); }
// This very register, its value (if any is still needed) moved elsewhere.
void claim(FnCg* c, Reg r);

// The register that holds operand `o` of type `t` (loaded, or made, if it was not in one), locked.
// It must not be written: other uses may follow.
Reg use_reg(FnCg* c, Operand o, TypeId t);
// The same with the bits above the type's width made zero (or copies of the sign).
Reg use_zext(FnCg* c, Operand o, TypeId t);
Reg use_sext(FnCg* c, Operand o, TypeId t);
// Puts it in this very register, which is then ours to change.
void load_fixed(FnCg* c, Reg to, Operand o, TypeId t);
// Puts it in a register of ours: `to` was claimed or taken.
void load_to(FnCg* c, Reg to, Operand o, TypeId t);
// One use of the operand is done; after the last, its register is free (but locked until end_inst).
void consume(FnCg* c, Operand o);
inline Reg use_last(FnCg* c, Operand o, TypeId t) { Reg r = use_reg(c, o, t); consume(c, o); return r; }

// The register to compute the result of instruction `i` in. `prefer`: an operand's register, given
// back when its value died there or was a temporary of ours.
Reg def_reg(FnCg* c, u32 i, Reg prefer = NO_REG);
// The result is in the register def_reg gave: stores it if its home is memory.
void def_done(FnCg* c, u32 i, u8 more_flags = 0);
// Of a value just put in its register: stores it in its slot too, when it has both.
void store_double(FnCg* c, Value* v);
// The result is in `r`, one of ours (taken or claimed): moved to where it belongs.
void def_from(FnCg* c, u32 i, Reg r, u8 more_flags = 0);
// The place in the frame of a C_MEM result, which the caller fills.
Mem def_mem(FnCg* c, u32 i);

void end_inst(FnCg* c);
// Stores every value a call would lose. `consumed` uses are already taken off.
void spill_volatile(FnCg* c);

// The integer an operand is, when it is a constant (sign-extended from the type's width).
bool const_int(FnCg* c, Operand o, TypeId t, i64* out);
inline bool const_i32(FnCg* c, Operand o, TypeId t, i32* out) {
    i64 v = 0;
    if (!const_int(c, o, t, &v) || v != static_cast<i32>(v)) return false;
    *out = static_cast<i32>(v);
    return true;
}
bool is_undef(FnCg* c, Operand o);

// ---- memory (cg_memory.cpp) -----------------------------------------------------------------------

// The memory an address operand names, using locked registers. Then consume_address.
Mem use_address(FnCg* c, Operand o);
void consume_address(FnCg* c, Operand o);
// The memory that holds a C_MEM or C_XMM operand: its frame slot, or the constant in the pool.
Mem use_mem(FnCg* c, Operand o, TypeId t);
// The same for any class: a register's value is stored to a temporary slot if it has none.
Mem use_any_mem(FnCg* c, Operand o, TypeId t);
// The address of a symbol plus `addend`, in `to`.
void load_symbol(FnCg* c, Reg to, u32 symbol, i64 addend);
bool symbol_is_plain(FnCg* c, u32 symbol);  // a rip-relative displacement reaches it
void load_address_const(FnCg* c, Reg to, const ConstAddr& a);
// Constants in memory.
u32 pool_bytes(FnCg* c, const void* bytes, u32 size, u32 align);
u32 pool_operand(FnCg* c, Operand o, TypeId t);
// A constant in memory: in the pool, or in the frame when it holds addresses that only code can work
// out, such as an imported one. Uses SCRATCH and XSCRATCH for those.
Mem const_mem(FnCg* c, Operand o, TypeId t);
inline Mem pool_mem(u32 entry) { return mem_ref(ref_make(REF_POOL, entry), 0); }
u32 extern_ref(FnCg* c, Str name);
// Copies between places that do not overlap (or are the same). Uses SCRATCH and XSCRATCH.
void copy_mem(FnCg* c, const Mem& to, const Mem& from, u32 size);
void zero_mem(FnCg* c, const Mem& to, u32 size);
// A variable's register is about to change: who still needs what it holds gets a copy.
void break_aliases(FnCg* c, u32 var);
void gen_load(FnCg* c, u32 i, const Inst& inst);
void gen_store(FnCg* c, u32 i, const Inst& inst);
void gen_alloca(FnCg* c, u32 i, const Inst& inst);
void gen_ptradd(FnCg* c, u32 i, const Inst& inst);
void gen_gep(FnCg* c, u32 i, const Inst& inst);
void gen_atomicrmw(FnCg* c, u32 i, const Inst& inst);
void gen_cmpxchg(FnCg* c, u32 i, const Inst& inst);
void gen_va_arg(FnCg* c, u32 i, const Inst& inst);
void gen_extractvalue(FnCg* c, u32 i, const Inst& inst);
void gen_insertvalue(FnCg* c, u32 i, const Inst& inst);
// Reads or writes a scalar of type `t` at `m`, converting between its register and memory forms.
void load_scalar(FnCg* c, Reg to, const Mem& m, TypeId t);
void store_scalar(FnCg* c, const Mem& m, Reg from, TypeId t);

// ---- scalars (cg_scalar.cpp) ----------------------------------------------------------------------

// What the flags say after a compare: `a`, or `a` and `b` both, or one of them.
struct Flags {
    Cond a, b;
    u8 mode;  // FL_*
};
enum : u8 { FL_ONE = 0, FL_AND, FL_OR };
UC_ASSERT_PLAIN_DATA(Flags);
Flags gen_compare(FnCg* c, const Inst& cmp);     // the operands' uses are consumed
Flags fp_compare_flags(FnCg* c, u32 predicate, u32 size, Reg x, Reg y);  // of two floats or doubles in registers
Flags gen_condition(FnCg* c, Operand o);         // an i1: the deferred compare it is, or a test of its bit
void flags_to_reg(FnCg* c, Flags fl, Reg to);    // 0 or 1 in 32 bits; `to` is not SCRATCH
void jump_if(FnCg* c, Flags fl, bool when, u32 target);
void gen_binary(FnCg* c, u32 i, const Inst& inst);
void gen_fp_binary(FnCg* c, u32 i, const Inst& inst);
void gen_fneg(FnCg* c, u32 i, const Inst& inst);
void gen_freeze(FnCg* c, u32 i, const Inst& inst);
void gen_cmp(FnCg* c, u32 i, const Inst& inst);
void gen_cast(FnCg* c, u32 i, const Inst& inst);
void gen_select(FnCg* c, u32 i, const Inst& inst);
// The low `bits` of `from` extended to `size` (4 or 8) bytes.
void extend_reg(FnCg* c, Reg to, Reg from, u32 bits, bool sign, u32 size);

// A double or float of 0 to 2^64 as an integer, and back. `more` is a general register to use.
void fp_to_u64(FnCg* c, Reg to, Reg from, u32 size, Reg more);
void u64_to_fp(FnCg* c, Reg to, Reg from, u32 size, Reg more);

// ---- one element at a time (cg_lane.cpp) ----------------------------------------------------------

// What an operation does to a number, with its operands and result in fixed registers. The scalar
// intrinsics are one of these; a vector operation without an instruction of its own is one for
// each element. The numbers below LN_FIRST are Opcodes (the arithmetic and compares).
enum LaneKind : u8 {
    LN_NONE = 0,
    LN_FIRST = OP_COUNT,
    // Integers.
    LN_ABS, LN_SMAX, LN_SMIN, LN_UMAX, LN_UMIN, LN_UADD_SAT, LN_SADD_SAT, LN_USUB_SAT, LN_SSUB_SAT, LN_CTPOP, LN_CTLZ, LN_CTTZ,
    LN_BSWAP, LN_BITREVERSE, LN_FSHL, LN_FSHR, LN_UADD_O, LN_SADD_O, LN_USUB_O, LN_SSUB_O, LN_UMUL_O, LN_SMUL_O,
    // Floating point.
    LN_FP, LN_FABS = LN_FP, LN_COPYSIGN, LN_SQRT, LN_FMULADD, LN_FMA, LN_TRUNC, LN_FLOOR, LN_CEIL, LN_ROUND, LN_ROUNDEVEN, LN_RINT, LN_NEARBYINT,
    LN_CANONICALIZE, LN_MAXIMUM, LN_MINIMUM, LN_MAXNUM, LN_MINNUM, LN_POW, LN_EXP, LN_EXP2, LN_EXP10, LN_LOG, LN_LOG2, LN_LOG10, LN_SIN, LN_COS, LN_TAN, LN_ASIN, LN_ACOS, LN_ATAN,
    LN_SINH, LN_COSH, LN_TANH, LN_ATAN2, LN_LDEXP, LN_POWI,
};
// x in rax, y in rcx, z in rdx (whatever is above their width); the result in rax, and an overflow
// as 0 or 1 in rcx. Changes rax, rcx, rdx, r8 and SCRATCH.
void lane_int(FnCg* c, u32 op, u32 sub, u32 bits);
// x, y, z in xmm0 to xmm2 (an integer exponent in edx); the result in xmm0, or a compare's 0 or 1 in rax.
// May call: every register that a call loses is lost.
void lane_fp(FnCg* c, u32 op, u32 sub, u8 kind);
// From rax or xmm0 to rax or xmm0. As lane_fp.
void lane_cast(FnCg* c, u32 op, TypeId from, TypeId to);
// The same for every element of vectors (an operand that is not a vector goes to every element).
void gen_lanes(FnCg* c, u32 i, u32 op, u32 sub, const Operand* operands, const TypeId* types, u32 count);

// ---- wide integers (cg_wide.cpp) ------------------------------------------------------------------

bool gen_wide_intrinsic(FnCg* c, u32 i, const Inst& inst, u32 op, const CallArg* args);
// `from` as whole words, as far as they go: `o` itself, or a copy with the bits above its width filled in.
Mem wide_operand(FnCg* c, Operand o, TypeId t, bool sign);
void gen_wide_binary(FnCg* c, u32 i, const Inst& inst);
Flags gen_wide_compare(FnCg* c, const Inst& inst);
void gen_wide_cast(FnCg* c, u32 i, const Inst& inst);

// ---- vectors (cg_vector.cpp) ----------------------------------------------------------------------

void gen_vector_binary(FnCg* c, u32 i, const Inst& inst);
void gen_vector_fneg(FnCg* c, u32 i, const Inst& inst);
void gen_vector_cmp(FnCg* c, u32 i, const Inst& inst);
void gen_vector_cast(FnCg* c, u32 i, const Inst& inst);
void gen_bitcast(FnCg* c, u32 i, const Inst& inst);  // with a vector on either side
void gen_vector_select(FnCg* c, u32 i, const Inst& inst);
void gen_extractelement(FnCg* c, u32 i, const Inst& inst);
void gen_insertelement(FnCg* c, u32 i, const Inst& inst);
void gen_shuffle(FnCg* c, u32 i, const Inst& inst);
void gen_bool_vector_load(FnCg* c, u32 i, const Inst& inst);
void gen_bool_vector_store(FnCg* c, const Inst& inst);

// ---- calls (cg_call.cpp) --------------------------------------------------------------------------

void gen_call(FnCg* c, u32 i, const Inst& inst);
void gen_ret(FnCg* c, const Inst& inst);
void gen_arguments(FnCg* c);  // the function's own, at its start
// Calls a function of the C runtime. Arguments have been put in their registers by the caller
// (which claimed them) after spill_volatile.
void call_runtime(FnCg* c, const char* name);
bool has_f16c(const FnCg* c);  // the function may use the instructions between half and float
// Between a half and a float, in xmm0: a call like any other of a runtime function, or an instruction.
void extend_half(FnCg* c);
void round_to_half(FnCg* c);
// A slot of the function's own arguments, as its caller stored them.
Mem incoming_mem(FnCg* c, u32 slot);
// Bytes the arguments of the function's calls take, its own home space included (0: it makes none).
u32 outgoing_size(FnCg* c);
bool returns_in_memory(FnCg* c, TypeId t);

// ---- intrinsics (cg_intrinsic.cpp, cg_x86.cpp) ----------------------------------------------------

// Fills Codegen::intrinsics: which symbols are functions named llvm.*, and which each one is.
void find_intrinsics(const Module* m, Codegen* cg);
// Of a call: the intrinsic it calls, or 0.
inline u32 called_intrinsic(const FnCg* c, const CallWords* call) {
    return op_kind(call->callee) == OPK_GLOBAL ? c->cg->intrinsics.data[op_payload(call->callee)] : 0;
}
void gen_intrinsic(FnCg* c, u32 i, const Inst& inst, const CallWords* call, const CallArg* args, u32 which);
bool gen_x86_intrinsic(FnCg* c, u32 i, const Inst& inst, const CallWords* call, const CallArg* args, u32 entry);
u32 find_x86_intrinsic(Str name);  // `name` is what comes after "llvm.x86."; ~0: not one we generate
// True for an intrinsic that turns into a call of a library function, or may.
bool intrinsic_calls(u32 which);
// True for one that does nothing with its arguments, which are then not uses.
bool intrinsic_ignores_arguments(u32 which);

// ---- inline assembly (cg_asm.cpp) -----------------------------------------------------------------

// `text`: the assembly and its constraints, as LLVM writes them.
void gen_inline_asm(FnCg* c, u32 i, const Inst& inst, const CallWords* call, const CallArg* args, Str text);
// Before anything is generated: which callee-saved registers it changes.
void scan_inline_asm(FnCg* c, const Inst& inst, const CallWords* call, const CallArg* args, Str text);
bool inline_asm_calls(Str text);  // it may call something, which needs a frame
// The assembly a call "calls", or null.
inline const Str* called_asm(const FnCg* c, const CallWords* call) {
    if (op_kind(call->callee) != OPK_CONST || c->m->consts[op_payload(call->callee)].kind != CK_ASM) return nullptr;
    return &c->m->asms[static_cast<u32>(c->m->consts[op_payload(call->callee)].bits)];
}

// ---- the function (codegen.cpp) -------------------------------------------------------------------

void gen_edge(FnCg* c, u32 to);  // what the phis of block `to` get when control comes from the current block
bool edge_has_moves(FnCg* c, u32 to);
void jump_to_block(FnCg* c, u32 to);  // nothing when it is generated next
void emit_epilogue(FnCg* c);  // up to the return, without it

// Unwind codes are written as the prologue goes, and stored last first.
struct Unwind {
    u16 codes[64];
    u32 count;
};
UC_ASSERT_PLAIN_DATA(Unwind);
struct Prologue {
    u32 start;          // where the function or funclet starts
    u32 saved;          // callee-saved registers
    u32 stack_bytes;    // what it takes from the stack pointer after the pushes
    u32 xmm_saves;      // where the first xmm register goes
    bool saves_arguments, frame_pointer;
};
UC_ASSERT_PLAIN_DATA(Prologue);
void write_prologue(FnCg* c, Asm* a, const Prologue& p, Unwind* u);
u32 store_unwind(Codegen* cg, const Unwind& u);  // returns where they start in Codegen::unwind
u32 pushed_bytes(u32 saved);
void pop_saved(Asm* a, u32 saved);

// ---- exceptions (cg_eh.cpp) -----------------------------------------------------------------------

// Whether a conditional branch always goes one way, as "if (0 != 0)" does, and where. The other
// block is not reached from here, and is not generated when nothing else leads to it: it may hold
// what this processor has no instruction for (another's inline assembly).
bool known_branch(FnCg* c, const Inst& t, u32* to);

template <class Visit>
void visit_successors(FnCg* c, const Inst& t, Visit visit) {
    const u32* x = c->extra;
    switch (t.op) {
        case OP_BR: visit(t.a); break;
        case OP_CONDBR:
            if (u32 to = 0; known_branch(c, t, &to)) {
                visit(to);
                break;
            }
            visit(t.b);
            if (t.type != t.b) visit(t.type);
            break;
        case OP_SWITCH:
            visit(x[t.b]);
            for (u32 k = 0; k < x[t.b + 1]; k++) visit(x[t.b + 3 + 2 * k]);
            break;
        case OP_INDIRECTBR:
            for (u32 k = 0; k < x[t.b]; k++) visit(x[t.b + 1 + k]);
            break;
        case OP_INVOKE: {
            const CallWords* call = reinterpret_cast<const CallWords*>(x + t.a);
            visit(call->normal);
            visit(call->unwind);
            break;
        }
        case OP_CATCHSWITCH:
            for (u32 k = 0; k < x[t.a + 2]; k++) visit(x[t.a + 3 + k]);
            if (x[t.a + 1] != NO_BLOCK) visit(x[t.a + 1]);
            break;
        case OP_CATCHRET: visit(t.b); break;
        case OP_CLEANUPRET:
            if (t.b != NO_BLOCK) visit(t.b);
            break;
        default: break;
    }
}
inline const Inst& terminator(const FnCg* c, u32 block) { return c->insts[c->blocks[block].first_inst + c->blocks[block].inst_count - 1]; }

// After the blocks are ordered: finds the function's funclets and puts the blocks of each together,
// those of the function itself first. Nothing when no exception is handled.
void find_parts(FnCg* c);
void gen_phis_shadow(FnCg* c, u32 block);  // (codegen.cpp) the phis of a block that is reached without a branch
inline u32* saved_registers(FnCg* c, u32 part) { return part ? &c->parts[part].saved : &c->saved; }
void number_states(FnCg* c);  // after find_parts
void begin_funclet(FnCg* c);  // at the start of its first block
void gen_unwind_edge(FnCg* c, u32 to);  // what the phis of the pad `to` get, before a call that may end there
void note_call(FnCg* c, const Inst& inst, const CallWords* call, u32 start);  // the call was just written
void gen_eh_inst(FnCg* c, u32 i, const Inst& inst);
void enter_pad(FnCg* c);      // at the start of any block of such a function
// The words of the tables, once all code has its place; `shift`: how far the body moves.
void write_eh_tables(FnCg* c, u32 shift, FunctionCode* out);

inline bool name_is(Str s, const char* text) { return s.len == strlen(text) && memcmp(s.data, text, s.len) == 0; }
inline bool name_starts(Str s, const char* text) { u64 n = strlen(text); return s.len >= n && memcmp(s.data, text, n) == 0; }

}  // namespace uc::be
