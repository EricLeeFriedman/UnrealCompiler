// Inside the code generator: the state of the function being generated, and what its files
// (codegen.cpp, cg_analyze.cpp, cg_registers.cpp, cg_scalar.cpp, cg_memory.cpp, cg_call.cpp, cg_intrinsic.cpp,
// cg_vector.cpp, cg_vector_cast.cpp, cg_shuffle.cpp, cg_loop_const.cpp, cg_wide.cpp, cg_lane.cpp,
// cg_x86.cpp, cg_asm.cpp) call in each other. The design is described at the top of codegen.cpp.
#pragma once

#include "backend/codegen.h"
#include "backend/ir_walk.h"
#include "backend/x64.h"

namespace uc::be {

// ---- types, as the generator sees them ------------------------------------------------------------

enum ValueClass : u8 {
    C_VOID = 0,  // void
    C_GPR,       // an integer of up to 64 bits, or a pointer: a general register. The bits above the
                 // value's width are not defined unless the value is marked VF_ZX.
    C_XMM,       // a float, a double, a half (its 16 bits at the bottom), a vector of exactly 16 bytes, a
                 // mask: 2, 4, 8 or 16 i1, each of them all ones or all zeros in its share of the 16 bytes
    C_MEM,       // anything else (wide integers, aggregates, other vectors): always in the frame, laid
                 // out as in memory, except that a vector of i1 has a byte for each element
};
struct TyInfo {
    u8 cls;
    u8 size;      // C_GPR: 4 or 8, C_XMM: 4, 8 or 16: the operand size, and what a spill takes
    u8 kind;      // TypeKind
    u8 ready;
    u32 bits;     // of an integer (64 for a pointer), or of a float or double; of a mask: how many i1
    u32 store;    // bytes a store writes
    u32 cell;     // bytes its place in the frame takes
};
UC_ASSERT_PLAIN_DATA(TyInfo);
inline bool is_mask(const TyInfo& ti) { return ti.kind == TY_VECTOR && ti.bits != 0; }

// ---- values ---------------------------------------------------------------------------------------

constexpr u8
    VF_CROSS = 1,    // used outside the block that makes it, or a phi: it has a home (`var`, or `slot`)
    VF_IN_MEM = 2,   // `slot` holds it now
    VF_ZX = 4,       // the bits above its width are zero
    VF_LAZY = 8,     // an address that is a constant distance from the frame or a symbol: computed where used
    VF_FOLDED = 16,  // an address only used as one, in its own block: part of the using instruction
    VF_DEFERRED = 32,  // made by what uses it: a compare whose one use is the branch or select that consumes the flags,
                       // a load whose one use can read memory itself, an `and` that is only compared with zero,
                       // or what is stored where one of its operands was loaded from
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
constexpr i32 INCOMING_SLOT = INT32_MIN;  // plus an offset: not in the function's frame, but among the arguments its caller put on the stack
constexpr bool is_incoming(i32 slot) { return slot < INCOMING_SLOT / 2; }
// Nor is one of these: the value is read again where it was loaded from (FnCg::loaded_from).
constexpr bool is_loaded_again(i32 slot) { return slot < NO_SLOT && !is_incoming(slot); }
constexpr i32 loaded_slot(u32 index) { return NO_SLOT - 1 - static_cast<i32>(index); }
struct LoadedFrom {
    Mem m;
    bool aligned;  // to 16
    bool twice;    // eight bytes, for both halves of the register
};
UC_ASSERT_PLAIN_DATA(LoadedFrom);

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
    bool past_a_call;  // (with only_wanted) or a value of one block that a call comes before the last use of: in any that calls keep
    u32 weight;        // accesses, each as many as `block_runs` has for its block
    TypeId type;
    u32 part;          // the only part of the function it is used in, or SEVERAL_PARTS
    bool doubled;      // in its register for the function itself, and in its slot for the funclets, or in the blocks of `away`
    u32 away;          // (with `doubled`) or 0: where in FnCg::away the blocks start, a bit each by position, in which it is only in its slot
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

// Instructions of one block, both ends included, that a register is taken for.
struct VarPiece {
    u32 first, last, var, next;
    u32 way;  // for a phi that is only written there, on the way to its block: that block's position + 1
};
UC_ASSERT_PLAIN_DATA(VarPiece);

// A constant of the pool that is in a register while an innermost loop runs. The block that goes to
// the loop loads it.
struct LoopConst {
    u32 pool;          // or POOL_ZERO
    Reg reg;           // callee-saved
    u32 before;        // positions: of the block that loads it,
    u32 first, last;   // and of the loop's blocks
    u32 uses;
};
UC_ASSERT_PLAIN_DATA(LoopConst);
constexpr u32 POOL_ZERO = 0xFFFFFFFF;
constexpr u32 MOST_LOOP_CONSTS = 256;  // in a function

constexpr u32 ONE_RUN = 16;

// Positions of blocks: from where a back edge goes to where it leaves.
struct Loop { u32 first, last; };
UC_ASSERT_PLAIN_DATA(Loop);

// The stretches of blocks (by position) that registers are given away for. `heads`: by register, its
// last one, each naming the one before it. Entry 0: none.
struct Stretch { u32 first, last, next; };
UC_ASSERT_PLAIN_DATA(Stretch);
struct Stretches {
    Array<Stretch> list;
    u32 heads[32];
};
UC_ASSERT_PLAIN_DATA(Stretches);
bool take_stretch(Stretches* s, Reg r, u32 first, u32 last);  // false: some of it is taken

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

// No-ops before a loop, so that it starts at a multiple of LOOP_ALIGN.
struct LoopPad {
    u32 offset, size;  // in the body
};
UC_ASSERT_PLAIN_DATA(LoopPad);

struct EhTables;        // what cg_eh.cpp knows of the function's pads

enum EhKind : u8 { EH_NONE = 0, EH_CXX /* __CxxFrameHandler3 */, EH_SEH /* __C_specific_handler */ };

// Which registers of temporaries variables may have, and the blocks where they may not (by position).
constexpr u32 MOST_FULL = 8;
struct Lending {
    u32 registers;
    u32 full_count;
    u32 full[MOST_FULL];
    u32 made_once;  // (for Codegen::twice)
    u32 not_in_part;  // no variable may have one in only some of the blocks it is live in: that left too few once
};

// Where a value was that some bytes of a variable of the program are.
struct ValueRange {
    u32 fragment;     // in NotedValues::fragments
    u32 start, end;   // in the body
    u32 last;         // or it ends one byte after this place, if that is before `end`; ~0: it does not
    i32 offset;       // VAR_IN_FRAME: in the frame
    u8 reg;           // or VAR_IN_FRAME
    u8 is_float;
    u8 base;          // VAR_IN_FRAME: the register that has the frame's address
    u8 arrives;       // it is in its register from the function's first instruction on
};
UC_ASSERT_PLAIN_DATA(ValueRange);
struct NotedValues;     // what cg_debug.cpp knows of the values variables of the program are

// A question that a function asks first and returns after, when the answer is `if_true` (cg_early.cpp).
struct EarlyWay {
    Inst branch;           // what asks, as it was
    u32 at, ret;           // where that is, and what returns
    Operand value;         // what is returned
    bool if_true;
    u32 jump, after;       // where the jump is, and what comes after it, from the start of the function
    u32 start;             // what it goes to, in the body
};
UC_ASSERT_PLAIN_DATA(EarlyWay);
constexpr u32 MOST_EARLY = 4;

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
    Reg* passed_in;      // by instruction: the register + 1 a call wants a temporary in, or 0; null when there is none
    Array<Fold> folds;
    Array<LoadedFrom> loaded_from;
    Array<Var> vars;     // entry 0: none
    Array<Overaligned> overaligned;
    VarPiece* pieces;                // where the variables that are values have their registers, when they have them only there; or null
    const u32* piece_heads;       // by position: the last of the block's in `pieces`, each naming the one before it; 0: none
    Array<LoopConst> loop_consts;    // those of a loop one after the other, by where it starts
    u32 loop_const, loop_const_end;  // those of the loop of the block being generated
    u32* order;          // the blocks in the order they are generated; order_count of them
    u32 order_count;
    u32* position;       // by block: its place in `order` (~0: not reachable)
    u32* pred_count;     // by block: edges from reachable blocks
    u32* loop_depth;     // by position
    u32* block_runs;     // by position: how often it is thought to run, in parts of what the function does (ONE_RUN)
    u32* block_start;    // by block: where its code starts
    u8* block_flags;     // by block: BF_*
    u32 at;              // position of the block being generated
    u32 block;           // the block being generated

    // Registers.
    u32 owner[32];       // the value (its instruction plus one) a temporary register holds, or 0
    u32 temps;           // registers temporaries may take: the caller-saved ones, and what was taken of spare_xmms
    u32 spare_xmms;      // callee-saved ones no variable was given: for temporaries, where there are too many
    u32 crowded;         // how often outside of loops there were, since the last of them was taken
    Array<u32> away;     // see Var::away
    bool lent_in_part;   // a variable has a register that calls change in only some of the blocks it is live in
    u32* arriving;       // by position: registers that variables have where the block starts; or null, when that is not known
    u32* lent;           // by position: those they may not, which variables have there; or null
    Lending lend;
    const u32* last_use; // by instruction: where the code is that needs a value without a variable last, in its block; or null
    u32 leaving;         // registers of variables in the first block, in which an argument is that is not needed there any more when they are made
    u32* temporaries;    // by position: how many general registers they want at once there, and in the upper half xmm registers; or null
    bool out_of_registers;
    u32 locked;          // registers this instruction is using
    u32 taken;           // registers this instruction took for itself: free again after it
    u32 inst;            // the instruction being generated
    u32 skip;            // how many after it were generated with it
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
    i32 sret_slot;           // where that pointer is kept, which is returned in rax, or NO_SLOT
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
    u32 epilogue_end;        // where it ends: only what place_code puts there comes after it
    bool is_turned;          // place_code changed something: blocks are not where their positions say
    NotedValues* places;     // the values variables of the program are (Function::debug_note_count), or null
    bool has_asm;
    bool keeps_places;  // inline assembly with more in it than a `nop`, which may count on where its bytes are

    bool aligned;            // offsets in the body are aligned as they are in memory
    Array<LoopPad> pads;
    Array<u32> traps;         // where a breakpoint is, in the body: code that is there for what never happens
    Array<Loop> inner_loops;  // of more than one block, with no loop in them

    u32 flags_at, flags_size;  // where in the code the flags say if register flags_of, of that size, is zero
    Reg flags_of;
    u32 asked_at, asked;  // where in the code the flags say `asked_if` when compare `asked` (instruction plus one) is true
    Cond asked_if;
    bool flags_free;         // nobody reads the flags as they are now: zero is made by xor
    u32 epilogue;            // the label of the code that returns
    bool epilogue_used;
    Array<EpilogueField> epilogue_fields;
    EarlyWay early[MOST_EARLY];
    u32 early_count;
};
UC_ASSERT_PLAIN_DATA(FnCg);

enum : u8 {
    BF_SHADOW = 1,     // reached by indirectbr: its phis are written to shadow slots by every predecessor
    BF_ADDRESS = 2,    // its address is taken
    BF_LOOP = 4,       // where a loop starts that has no other in it: its code is aligned
    BF_LOOP_CONSTS = 8,  // loads the constants of the loop that comes after it
    BF_SHIFTS = 16,    // shifts by a number that is not constant, which has to be in rcx
    BF_PASSED = 32,    // has no code: the block before it goes to the one after it
    BF_COLD = 64,      // the program seldom comes to it: a branch says so, or it is for a check that failed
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
void drop_address_casts(FnCg* c);  // an address and the number that it is become one value
// The operand whose register an instruction would like for its result.
Operand first_operand(FnCg* c, const Inst& inst);
// Whether the result is made in the register of the first operand: any other costs a move.
bool made_in_place(FnCg* c, const Inst& inst);
void find_passed(FnCg* c);  // fills FnCg::passed_in
// Flags of an OP_MUL of 64 bits that only `analyze` sets: the upper half of the whole product is wanted.
// Set by drop_names on an insertelement whose vector is the number in its first element: there are zeroes in the others.
constexpr u16 INSERT_ALONE = 1u << 14;
constexpr u16 INSERT_BOTH = 1u << 13;   // a double put in the first lane of a new vector is put in the second as well
constexpr u16 MUL_HIGH = 1u << 14, MUL_HIGH_SIGNED = 1u << 15;
// Whether the function is as it was written, for the debugger (Codegen::keep_variables).
inline bool keeps_variables(const FnCg* c) { return c->cg->keep_variables || (c->m->fn_attrs[c->m->symbols[c->f->symbol].attrs].flags & FA_OPTNONE); }
// (cg_registers.cpp) Whether the instruction has read its operands when it writes its result, if that goes to a register.
bool reads_first(FnCg* c, u32 i);
// (cg_registers.cpp) Gives registers to the variables that matter most. `exact`: a value has its own
// only where `uses` say that it is live, and else in every block from its first to its last.
void choose_registers(FnCg* c, Slice<const VarUse> uses, bool exact, Slice<const Loop> loops);

// Calls visit(operand, type) for every value `inst` uses (not a phi's), and use_kind as below.
enum UseKind : u8 { USE_PLAIN = 0, USE_ADDRESS /* of a load or store */, USE_STORED, USE_CONDITION, USE_PTR_BASE };

// Whether an instruction is a call of a function. It takes what it passes from wherever that is, all at once, and what
// it returns goes from rax or xmm0 to where it is wanted: such a value may be in any register up to it, or from it on.
bool is_plain_call(FnCg* c, const Inst& inst);  // (or a copy or fill of memory that is one)
u32 registers_named(FnCg* c, const Inst& inst);
// Whether the function's arguments are in rcx, rdx, r8, r9 or the xmm registers of the same places, in their order.
bool arguments_are_simple(FnCg* c);
constexpr Reg ARG_GPR[4] = {RCX, RDX, R8, R9}, ARG_XMM[4] = {XMM0, XMM1, XMM2, XMM3};

// ---- what variables are (cg_debug.cpp) ------------------------------------------------------------

// Some bytes of a variable that the optimizer made into values.
struct Fragment {
    u32 var;    // of the function's variables
    u32 offset, size;
    u32 next;   // of the same variable, plus one
    bool part;  // the variable has more bytes than these
};
UC_ASSERT_PLAIN_DATA(Fragment);
// A value a fragment has from an instruction on, or from the start of a block.
struct NotedValue { u32 at, fragment; Operand value; };
UC_ASSERT_PLAIN_DATA(NotedValue);
struct ActiveValue {
    u32 fragment;
    Operand value;
    u32 start;
    u32 until;  // it stays there until just before this instruction, less one; 0: that is not known
    i32 offset;
    u8 reg;     // as ValueRange's, or VAR_NOWHERE
    u8 is_float, base;
};
UC_ASSERT_PLAIN_DATA(ActiveValue);
struct NotedValues {
    Array<Fragment> fragments;
    Array<NotedValue> notes;    // by instruction
    Array<NotedValue> entries;  // `at`: the position of a block
    u32* first_entry;           // by position, one more at the end
    Array<ActiveValue> active;  // at the instruction at hand
    u32* active_at;             // by fragment: its entry of `active` plus one, or 0
    u32* last_range;            // by fragment: its last entry of `ranges` plus one, or 0
    Array<ValueRange> ranges;
    u32* first_piece;           // by variable of FnCg::vars, one more at the end: in `pieces`
    u64* pieces;                // the block's position << 32 | entry of FnCg::pieces, in order
    u32 next_note;
    u32 before;                 // where the code of the instruction before this one starts
    u32 before_inst;            // plus one; 0 at the start of a block
};
UC_ASSERT_PLAIN_DATA(NotedValues);
// What the function's variables are at the start of each block. After the registers are chosen.
NotedValues* find_noted_values(FnCg* c);
// Instruction `i` is about to be generated, or the block's last one has been: where those values are now.
constexpr u32 END_OF_BLOCK = 0xFFFFFFFF;
void follow_values(FnCg* c, u32 i);
// The ranges as they are in the function's code: `shift` is the size of the prologue.
void write_var_ranges(FnCg* c, u32 shift, u32 first_var);
// The variables that have no place because each value they are given is the same integer.
void write_var_constants(FnCg* c, u32 first_var);

// ---- frame ----------------------------------------------------------------------------------------

i32 frame_alloc(FnCg* c, u32 size, u32 align);
// A stack slot whose uses are between marks (SlotMark), so it may have a place that another one has too.
struct SharedSlot {
    u32 inst;
    u32 size, align;
    u32 place;  // which of the shared places it is given
};
UC_ASSERT_PLAIN_DATA(SharedSlot);
void share_slots(FnCg* c, Slice<SharedSlot> slots);  // gives each its place in the frame
// (A funclet has a frame of its own for its calls, and rbp points at the function's.)
// A value with a register of its own is found there, whatever else holds a copy. (`var` of an
// address that is not computed says where its parts are, not which variable it is.)
inline Reg home_reg(const FnCg* c, const Value* v) {
    if (!v->var || (v->flags & (VF_LAZY | VF_FOLDED))) return NO_REG;
    const Var& var = c->vars[v->var];
    if (var.away && (c->away.data[var.away + c->at / 32] >> (c->at % 32) & 1)) return NO_REG;
    return var.doubled && c->part ? NO_REG : var.reg;
}
// The register a phi is written to on the way to its block, whatever that holds in the block at hand.
inline Reg phi_home(const FnCg* c, const Value* v) {
    if (!v->var || (v->flags & (VF_LAZY | VF_FOLDED))) return NO_REG;
    const Var& var = c->vars[v->var];
    return var.doubled && c->part ? NO_REG : var.reg;
}
inline Reg frame_base(const FnCg* c) { return c->dynamic_stack || c->part ? RBP : RSP; }
inline Mem frame_mem(const FnCg* c, i32 offset) {
    if (is_loaded_again(offset)) return c->loaded_from.data[NO_SLOT - 1 - offset].m;
    Mem m = mem_base(frame_base(c), is_incoming(offset) ? offset - INCOMING_SLOT : offset);
    if (is_incoming(offset)) m.kind = MEM_INCOMING;
    return m;
}
// Whether an instruction that wants 16 bytes at a multiple of 16 may not read them there.
inline bool is_loaded_unaligned(const FnCg* c, i32 slot) { return is_loaded_again(slot) && !c->loaded_from.data[NO_SLOT - 1 - slot].aligned; }
// A place of 8 or 16 bytes (or `size`, rounded up) until the end of this instruction.
i32 temp_slot(FnCg* c, u32 size);

// ---- registers (codegen.cpp) ----------------------------------------------------------------------

// These two are never given to a value: every instruction may use them between its own steps.
constexpr Reg SCRATCH = R11, XSCRATCH = XMM5;

inline Value* value_of(FnCg* c, Operand o) { return &c->values[op_payload(o) - 1]; }
inline bool is_value(Operand o) { return op_kind(o) == OPK_VALUE && o != 0; }
// Whether gen_cast may make the value another name for the register of what it is made from, which then has to stay as long.
inline bool may_be_name(const Inst& inst) { return inst.op == OP_TRUNC || inst.op == OP_ZEXT || inst.op == OP_PTRTOINT || inst.op == OP_INTTOPTR; }

// Any register of the class that is not locked, emptied if it must be; it is this instruction's until its end.
Reg take_reg(FnCg* c, u8 cls);
inline Reg take_g(FnCg* c) { return take_reg(c, C_GPR); }
bool has_free_xmm(const FnCg* c);
inline Reg take_x(FnCg* c) { return take_reg(c, C_XMM); }
// This very register, its value (if any is still needed) moved elsewhere.
void claim(FnCg* c, Reg r);
// The same where variables may have that register in this block, but the one that has it now is what is wanted there, or none has.
void vacate(FnCg* c, Reg r);

// The register that holds operand `o` of type `t` (loaded, or made, if it was not in one), locked.
// It must not be written: other uses may follow.
Reg use_reg(FnCg* c, Operand o, TypeId t);
// The same with the bits above the type's width made zero (or copies of the sign).
// (In `to`, which may be SCRATCH, when what is asked for is not in a register already.)
Reg use_zext(FnCg* c, Operand o, TypeId t, Reg to = NO_REG);
Reg use_sext(FnCg* c, Operand o, TypeId t, Reg to = NO_REG);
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
u32 pool_splat(FnCg* c, u64 bits);  // 16 bytes: these eight, twice
inline Mem pool_mem(u32 entry) { return mem_ref(ref_make(REF_POOL, entry), 0); }
u32 extern_ref(FnCg* c, Str name);
// Copies between places that do not overlap (or are the same). Uses SCRATCH and XSCRATCH.
void copy_mem(FnCg* c, const Mem& to, const Mem& from, u32 size);
void zero_mem(FnCg* c, const Mem& to, u32 size);
// A variable's register is about to change: who still needs what it holds gets a copy.
void break_aliases(FnCg* c, u32 var);
void gen_load(FnCg* c, u32 i, const Inst& inst);
void gen_store(FnCg* c, const Inst& inst);
// Whether the operand is a load that waits for this use, and then the memory it reads. `consume` is as for any value.
bool is_memory(FnCg* c, Operand o);
bool is_deferred(FnCg* c, Operand o, u8 op);  // whether `o` is an instruction of this kind that its use makes
Mem use_loaded(FnCg* c, Operand o);
// The load of which `inst`, a shuffle, reads eight bytes, `at` bytes from its start, for both halves of a register; or 0.
Operand loaded_twice(FnCg* c, const Inst& inst, i32* at);
void gen_alloca(FnCg* c, u32 i, const Inst& inst);
void gen_ptradd(FnCg* c, u32 i, const Inst& inst);
void gen_gep(FnCg* c, u32 i, const Inst& inst);
void gen_atomicrmw(FnCg* c, u32 i, const Inst& inst);
void gen_atomic_update(FnCg* c, const Inst& inst);  // of which nobody asks what was there, but perhaps whether it leaves a zero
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
bool in_flags(const FnCg* c, Operand o);  // whether what came before leaves the answer of condition `o` in the flags
Flags gen_condition(FnCg* c, Operand o);         // an i1: the deferred compare it is, or a test of its bit
void flags_to_reg(FnCg* c, Flags fl, Reg to);    // 0 or 1 in 32 bits; `to` is not SCRATCH
void jump_if(FnCg* c, Flags fl, bool when, u32 target);
void gen_binary(FnCg* c, u32 i, const Inst& inst);
// True for a signed division by plus or minus a power of 2 (more than 1) that needs no register of its own: `gen_divide_power`.
bool divides_in_place(u8 op, u32 bits, i64 by);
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

// The function may use the instructions of this feature (FA_SSSE3, FA_SSE41, FA_SSE42, FA_POPCNT).
inline bool has_feature(const FnCg* c, u32 flag) { return c->m->fn_attrs[c->m->symbols[c->f->symbol].attrs].flags & flag; }

// A vector as SSE instructions see it. A mask's elements are integers as wide as their share of the register.
VecInfo lanes_of(FnCg* c, TypeId t);
// Its elements are 8, 16, 32 or 64 bits that SSE can work on (not halves; not i1 that are bytes in memory).
bool has_sse_lanes(const VecInfo& v);
inline u32 lane_bytes(const VecInfo& v) { return v.bits / 8; }

// An operand of an instruction `op xmm, xmm/mem`: a register, or 16 aligned bytes.
struct XmmOrMem {
    Mem m;
    Reg reg;  // NO_REG: in memory
};
UC_ASSERT_PLAIN_DATA(XmmOrMem);
// A constant, or a value that is in the frame and used once more or finds no register free, is left in memory.
XmmOrMem use_xmm_or_mem(FnCg* c, Operand o, TypeId t);
void x_ro(FnCg* c, Enc op, Reg to, const XmmOrMem& y);
// Result `i` = x op y, of numbers or of vectors in registers. `imm`: the instruction's constant byte, if it has one.
void gen_two(FnCg* c, u32 i, Enc op, Operand x, Operand y, TypeId t, bool commutes, i32 imm = -1);
XmmOrMem pool_value(FnCg* c, u32 entry);  // a constant of the pool, in the register the loop keeps it in when it does
bool same_constant(FnCg* c, Operand o, TypeId elem, u32 count, i64* out);  // the one number every element of a constant is
Reg kept_zero(const FnCg* c);              // the register the loop keeps zero in, or NO_REG
XmmOrMem splat(FnCg* c, u64 bits);        // 16 bytes of the pool: these eight, twice
void move_x(FnCg* c, Reg to, Reg from);
void ones(FnCg* c, Reg r);
// `to` = x op y (with a byte after it when imm is not -1), where `to` may be y. May change XSCRATCH.
void sse_three(FnCg* c, Enc op, Reg to, Reg x, Reg y, i32 imm = -1);
// The 16 bytes from `at` of a vector's cell or register, in `to`: a register of ours.
bool is_half(FnCg* c, TypeId t);  // vectors of 8 bytes, in memory
void load_chunk(FnCg* c, Reg to, Operand o, TypeId t, u32 at);
// 16 bytes each, `count` of them, in memory or (one) in a register.
inline u32 chunks_of(FnCg* c, TypeId t) { return type_info(c, t).cell / 16; }

// Operation `op` (an Opcode or LaneKind) on all lanes of x (in `to`), y and z, when there are SSE
// instructions for it; false when not. `to` NO_REG only asks. Changes `spare` and XSCRATCH; `to` is
// not y, z or `spare`.
bool sse_lanes(FnCg* c, u32 op, const VecInfo& v, Reg to, Reg y, Reg z, Reg spare);
// The same for a whole instruction, of any number of chunks; false (and nothing done) when there is no way.
bool gen_sse_lanes(FnCg* c, u32 i, u32 op, const Operand* operands, TypeId t, u32 count);
bool gen_sse_reduce(FnCg* c, u32 i, u32 op, Operand o, TypeId t, bool ordered, Operand start);
u8 sse_rounding(u32 op);  // the byte roundps takes for LN_FLOOR and its like, or 0

// (cg_vector_cast.cpp) Lanes of `from` bytes to lanes of `to`, wider: those that start `within` bytes into `r`.
void widen_lanes(FnCg* c, Reg r, u32 from, u32 to, u32 within, bool sign);
// The low parts of the lanes of `count` registers, all in regs[0]. `mask`: the lanes are all ones or zeros.
void narrow_lanes(FnCg* c, Reg* regs, u32 count, u32 from, u32 to, bool mask);
// Lanes of which the lowest bit counts: all of each becomes that bit.
void spread_low_bits(FnCg* c, Reg r, u32 bytes);
void mask_to_bits(FnCg* c, Reg to, Reg mask, u32 count);   // to the low bits of a general register, the others 0
void bits_to_mask(FnCg* c, Reg to, Reg bits, u32 count);

// (cg_shuffle.cpp) The bytes of `to`, each from x (0 to 15) or y (16 to 31), or any (0xFF). `to` may be x, not y.
// False, and nothing done, when it would be no better than through memory. Changes XSCRATCH and SCRATCH.
bool shuffle_bytes(FnCg* c, Reg to, Reg x, Reg y, const u8* bytes, bool y_is_zero, bool floats);
// The four numbers of 32 bits of x in another order (the control byte of pshufd). `floats` says what they are: many processors
// take a cycle more to bring a number from an instruction for integers to one for floating point.
void order_four(FnCg* c, Reg to, Reg x, u8 order, bool floats);
// What a shuffle of up to 8 bytes takes from one vector in a register: what makes the lanes wider can read them there.
struct VectorPart {
    Operand vector;
    TypeId type;    // the vector's
    bool low;       // they are its lowest, as they are there
    u8 bytes[16];   // or these, as shuffle_bytes has them
};
UC_ASSERT_PLAIN_DATA(VectorPart);
bool part_of_vector(FnCg* c, const Inst& shuffle, VectorPart* out);
// Whether a shuffle's result is the 8 bytes of a vector in memory, as they are there, with anything above: what is made
// is a load of 8 bytes, which leaves zeroes above.
bool widens_half(FnCg* c, const Inst& shuffle);
// The same, or those 8 bytes twice.
bool takes_half(FnCg* c, const Inst& shuffle);
// (cg_vector_cast.cpp) Whether a cast of the part does that.
bool casts_part(FnCg* c, const Inst& cast);
// Whether one is made with vector instructions, not an element at a time.
bool cast_asks_first(FnCg* c, const Inst& cast);
// (cg_vector.cpp) Whether an instruction on vectors, which is not a call, takes only registers it asks for. Then the
// others can be lent to variables; when it finds too few, the function is generated again without.
bool vector_asks_first(FnCg* c, const Inst& inst);
// (cg_x86.cpp) Which registers one of the intrinsics names; ~0: do not ask.
u32 x86_registers(u32 entry);
// (cg_intrinsic.cpp) The same of a value of Codegen::intrinsics; ~0 for all others.
u32 intrinsic_x86_registers(u32 which);
// Whether an insertelement can take its number from memory itself.
bool inserts_from_memory(FnCg* c, const Inst& inst);

void gen_vector_binary(FnCg* c, u32 i, const Inst& inst);
void gen_vector_fneg(FnCg* c, u32 i, const Inst& inst);
void gen_vector_cmp(FnCg* c, u32 i, const Inst& inst);
void gen_vector_cast(FnCg* c, u32 i, const Inst& inst);
void gen_bitcast(FnCg* c, u32 i, const Inst& inst);  // with a vector on either side
void gen_vector_select(FnCg* c, u32 i, const Inst& inst);
void gen_extractelement(FnCg* c, u32 i, const Inst& inst);
void gen_insertelement(FnCg* c, u32 i, const Inst& inst);
// Whether a load of a vector says that its address is a multiple of 16, as other instructions than a load need it.
bool is_aligned_16(FnCg* c, const Inst& load);
// What a ptradd or getelementptr with at most one index that is not constant adds to its base (cg_analyze.cpp).
bool address_parts(FnCg* c, const Inst& inst, Operand* base, Operand* index, u64* scale, i64* disp);
// The vector of which `inst` can read the lanes it wants from memory, if that is what a load is of; or 0.
Operand lanes_read(FnCg* c, const Inst& inst);
void gen_shuffle(FnCg* c, u32 i, const Inst& inst);
bool is_packed_vector(FnCg* c, TypeId t);  // of i1, i2 or the like: in memory bits without gaps, in the frame whole bytes for each
void check_whole_bytes(FnCg* c, TypeId t);  // (one of more than 64 bits is refused when an element would be in two words)
void gen_packed_vector_load(FnCg* c, u32 i, const Inst& inst);   // (of those that are not masks)
void gen_packed_vector_store(FnCg* c, const Inst& inst);
void load_mask(FnCg* c, Reg to, const Mem& m, u32 count);        // between a mask and its bits in memory
void store_mask(FnCg* c, const Mem& m, Reg from, u32 count);

// ---- calls (cg_call.cpp) --------------------------------------------------------------------------

void gen_call(FnCg* c, u32 i, const Inst& inst);
void gen_ret(FnCg* c, const Inst& inst);
void gen_arguments(FnCg* c);  // the function's own, at its start
// Calls a function of the C runtime. Arguments have been put in their registers by the caller
// (which claimed them) after spill_volatile.
void call_runtime(FnCg* c, const char* name);
struct RegMove { Reg to, from; };
void move_at_once(FnCg* c, RegMove* moves, u32 count, bool uses_xscratch);
bool has_f16c(const FnCg* c);  // the function may use the instructions between half and float
// Between a half and a float, in xmm0: a call like any other of a runtime function, or an instruction.
void extend_half(FnCg* c);
void round_to_half(FnCg* c);
// A slot of the function's own arguments, as its caller stored them.
Mem incoming_mem(FnCg* c, u32 slot);
// Bytes the arguments of the function's calls take, its own home space included (0: it makes none).
u32 outgoing_size(FnCg* c);
constexpr u32 CC_VECTORCALL = 80;
bool returns_in_memory(FnCg* c, TypeId t);
bool is_simple_return(const FnCg* c, const Inst& inst);  // of a constant, or of what has a place of its own

// ---- constants kept in registers (cg_loop_const.cpp) ----------------------------------------------

bool returns_at(const FnCg* c, u32 offset);
void place_code(FnCg* c);  // the last block of a loop before its first, where that takes fewer jumps, and what seldom runs at the end

// ---- returning at once (cg_early.cpp) -------------------------------------------------------------

// Finds what the function's first blocks ask before they return, for FnCg::early. They ask it no more in the instructions
// from then until restore_early_ways.
void find_early_ways(FnCg* c);
void restore_early_ways(FnCg* c);
// Asks that before the prologue. `near`: the returns are close enough for short jumps.
void write_early_tests(FnCg* c, Asm* a, bool near);
// Writes the returns after the body in `a`, which comes `shift` bytes after the start of `tests`, and has the tests jump there.
void write_early_ways(FnCg* c, Asm* a, u8* tests, u32 shift);
void choose_loop_consts(FnCg* c, Slice<const Loop> loops, Stretches* taken);  // after the variables have their registers
void enter_loop_consts(FnCg* c);  // at the start of a block: which are in registers there
void load_loop_consts(FnCg* c);   // those of a loop the current block goes to

// ---- intrinsics (cg_intrinsic.cpp, cg_x86.cpp) ----------------------------------------------------

// Fills Codegen::intrinsics: which symbols are functions named llvm.*, and which each one is.
void find_intrinsics(const Module* m, Codegen* cg);
bool turned_back(FnCg* c, u32 i);  // `i` is ctlz and the next instruction makes the number of the highest bit of it, which is there already
u8 intrinsic_lane_kind(u32 which);  // the LaneKind (or Opcode) it does to each element, or LN_NONE
// Of a call: the intrinsic it calls, or 0.
inline u32 called_intrinsic(const FnCg* c, const CallWords* call) {
    return op_kind(call->callee) == OPK_GLOBAL ? c->cg->intrinsics.data[op_payload(call->callee)] : 0;
}
void gen_intrinsic(FnCg* c, u32 i, const Inst& inst, const CallWords* call, const CallArg* args, u32 which);
bool gen_x86_intrinsic(FnCg* c, u32 i, const Inst& inst, const CallWords* call, const CallArg* args, u32 entry);
u32 find_x86_intrinsic(Str name);  // `name` is what comes after "llvm.x86."; ~0: not one we generate
// True for a call of an intrinsic that turns into a call of a library function, or may.
bool intrinsic_traps(u32 which);  // one that ends the program there and then
bool intrinsic_calls(FnCg* c, const CallWords* call, u32 which);
bool intrinsic_is_plain_call(FnCg* c, const CallWords* call, u32 which);  // of memcpy, memmove or memset, all but the last argument passed
// For a copy or fill of a few bytes, whose number is known, how many of its arguments are addresses: it is done in place, with the
// scratch registers. Otherwise 0.
u32 copied_in_place(FnCg* c, const CallWords* call, u32 which);
// True for one that gives a number of 32 bits in a register with zeroes above it.
bool intrinsic_leaves_zeroes(FnCg* c, const CallWords* call, u32 which);
bool is_breakpoint(u32 which);  // llvm.debugtrap
bool x86_gives_number(u32 entry);  // (one of the x86 ones that does)
bool intrinsic_in_place(u32 which);  // one that writes over its first argument
bool x86_in_place(u32 entry);
bool intrinsic_takes_signs(u32 which);  // one that gives the highest bits of a vector's lanes as a number
bool x86_takes_signs(u32 entry);
// True for one that does nothing with its arguments, which are then not uses.
bool intrinsic_ignores_arguments(u32 which);
bool intrinsic_gives_argument(u32 which);  // (the first one, as it is)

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

void gen_edge(FnCg* c, u32 to, bool flags_wanted = false);  // flags_wanted: a jump after it reads them  // what the phis of block `to` get when control comes from the current block
bool edge_has_moves(FnCg* c, u32 to);
void jump_to_block(FnCg* c, u32 to);  // nothing when it is generated next
void gen_invoke_end(FnCg* c, const Inst& inst, const CallWords* call);  // the way on after an invoke; nothing for a call
void emit_epilogue(FnCg* c);  // up to the return, without it
void finish_frame(FnCg* c);  // how large it is: when nothing can be added to it any more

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
// The flags for which an integer compare is true.
constexpr Cond int_cond(u8 predicate) {
    switch (predicate) {
        case P_EQ: return CC_E;
        case P_NE: return CC_NE;
        case P_UGT: return CC_A;
        case P_UGE: return CC_AE;
        case P_ULT: return CC_B;
        case P_ULE: return CC_BE;
        case P_SGT: return CC_G;
        case P_SGE: return CC_GE;
        case P_SLT: return CC_L;
        default: return CC_LE;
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
