// Inside the optimizer: a function while it is being rewritten, and what the files opt*.cpp call in each other.
#pragma once

#include "backend/ir_walk.h"
#include "backend/opt.h"
#include "base/hash_index.h"
#include "base/hash.h"

namespace uc::be {

constexpr u32 OPT_NONE = 0xFFFFFFFF;

// A function's code as a pass reads it: the module's tables, or what the pass before it wrote.
struct View {
    const Inst* insts;
    const u32* extra;
    const Block* blocks;
    const u32* locs;  // beside insts, or null
    u32 inst_count, block_count, arg_count;
    Slice<const DebugNote> notes;  // by instruction; `var` is an entry of Opt::vars
    bool noted;                    // what is written from this has notes too
};
UC_ASSERT_PLAIN_DATA(View);

// Before instruction `at` of what a pass writes the code goes through where `from` was, of which nothing is left.
struct Passed { u32 at, from; };
UC_ASSERT_PLAIN_DATA(Passed);

// A function's code as a pass writes it. Everything is in the scratch arena, and may move while it grows:
// a place in it that is filled in later is remembered by its word (word_of).
struct Body {
    Array<Inst> insts;
    Array<u32> extra;
    Array<Block> blocks;
    Array<u32> locs;  // beside insts, when the module has line numbers
    u32 arg_count;
    // When the function has variables of the program (Opt::vars). No pass may decide anything by these.
    Array<DebugNote> notes;
    Array<u32> from;  // beside insts: the instruction that body_copy copied, plus one, or 0
    Array<Passed> passed;  // in the order of `at`
};
UC_ASSERT_PLAIN_DATA(Body);

// What is known of a symbol that is called.
enum : u16 {
    SYM_NOUNWIND = 1,   // never unwinds
    SYM_NOMEM = 2,      // it neither reads nor writes memory the program sees, and comes back
    SYM_PURE = 4,       // and whose result depends on its arguments alone
    SYM_INTRINSIC = 8,
    SYM_COUNTS = 16,    // an intrinsic that counts bits: its result is no more than there are
    SYM_COPIES = 32,    // the C library's memcpy, memmove or memset
    SYM_MATH = 64,      // its sqrt or fabs, or that of a float
    SYM_LENGTH = 128,   // its strlen or wcslen
    SYM_READS = 256,    // writes nothing its caller can see, and comes back
    SYM_BREAKPOINT = 512,  // llvm.debugtrap
};
// What callers need to know of a function, by its entry in Module::functions.
struct FnInfo {
    u32 size;         // its instructions after its own optimization, but for those that make no code
    u32 group;        // of functions that call each other
    u32 slots;        // bytes of its stack slots
    u32 calls;        // that it makes where it is not only seldom, but for those that do not return
    u8 inlinable;     // its body may be copied into a caller
    u8 always;        // and must be, where it can
    u8 hint;          // the programmer asked (`inline`)
    u8 has_pads;      // it handles exceptions
    u8 pad_calls;     // a handler or cleanup of its own makes a plain call that may throw
    u8 inner_unwind;  // one of its handlers or cleanups unwinds to another
    u8 only_ends;     // all it does with an exception is to end the program
    u8 straight;      // it is one block: all of it runs when it is called
    u8 of_vectors;    // 1: more than a tenth of it is about vectors, 2: more than half: there is much for it to compute, and what is passed in memory is to be in registers
    u8 only_once;     // nothing but one call refers to it
    u8 skip;          // it is left as it is
    u8 done;          // it has been through its own optimization
};
UC_ASSERT_PLAIN_DATA(FnInfo);

// Which block leads to which, and which are on every way to another. A block is its place in `order`, 0 being the entry.
struct Graph {
    Array<u32> order;   // blocks of the view that can be reached, in reverse postorder
    u32* place;         // by block of the view, or OPT_NONE
    u32 n;
    u32 *first_pred, *preds, *first_succ, *succs;
    u32 *idom, *pre, *below;  // below: how many blocks it dominates, itself included
    u32* walk;          // places, each after the one that dominates it
};
UC_ASSERT_PLAIN_DATA(Graph);

struct Opt {
    Module* m;
    Arena* scratch;      // of the function being rewritten
    OptOptions options;
    u32 changes;         // made so far, for `options.limit`
    u16* sym;            // by symbol: SYM_*
    u32 sym_count;       // there is room for MOST_MADE_SYMBOLS more
    FnInfo* info;        // by function
    u32 function;        // the one being rewritten
    // Values outside the code that follow it: the coroutine's frame, then the slot of each variable a debugger knows.
    Array<Operand> followed;
    Array<DebugVar> vars;     // those variables, with the ones of what was inlined; `slot` is as it was before
    Operand* replaced;        // by instruction opt_rebuild wrote: the value to use instead, or 0
    Array<Operand*> slots;    // of the instruction at hand
    Array<u32*> block_slots;
    Graph graph;              // what read_graph made last, in `scratch`
    const Block* graph_of;    // the blocks it is of, or null
    // By constant: the first one looked at that is the same, plus one; 0 when it was not looked at yet (one_constant).
    Array<u32> same_const;
    HashIndex const_index;    // the first ones
};
UC_ASSERT_PLAIN_DATA(Opt);

// The lowest `bits` bits of a number.
inline u64 mask_of(u32 bits) { return bits >= 64 ? ~u64{0} : (u64{1} << bits) - 1; }

// Whether a pass may make its next change. Counts it if so.
inline bool opt_may(Opt* o, u32 pass) {
    if (o->options.off & pass) return false;
    if (o->options.limit && o->changes >= o->options.limit) return false;
    o->changes++;
    return true;
}
inline bool opt_on(const Opt* o, u32 pass) { return !(o->options.off & pass) && !(o->options.limit && o->changes >= o->options.limit); }

// ---- bodies ---------------------------------------------------------------------------------------

void body_init(Body* b, Arena* arena, const View& like);
View body_view(const Body* b, const Opt* o);
inline Inst make_inst(u8 op, TypeId type, Operand a, Operand b) {
    Inst inst = {};
    inst.op = op;
    inst.type = type;
    inst.a = a;
    inst.b = b;
    return inst;
}
inline u32 body_put(Body* b, const Inst& inst, u32 loc) {
    if (b->locs.arena) b->locs.push(loc);
    if (b->from.arena) b->from.push(0);
    return b->insts.push(inst);
}
// As it, of one that stands for instruction `from` of what the pass reads, at the same place.
inline u32 body_put_for(Body* b, const Inst& inst, u32 loc, u32 from) {
    const u32 at = body_put(b, inst, loc);
    if (b->from.arena) b->from.data[at] = from + 1;
    return at;
}
// Instruction `from`, the end of a block, is not written: what follows goes on where it went. (The notes before it are kept so.)
inline void body_pass(Body* b, u32 from) {
    if (b->from.arena) b->passed.push(Passed{b->insts.count, from});
}
inline void body_truncate(Body* b, u32 insts) {
    b->insts.truncate(insts);
    if (b->locs.arena) b->locs.truncate(insts);
    if (b->from.arena) b->from.truncate(insts);
}
inline void body_open(Body* b) { b->blocks.push(Block{b->insts.count, 0}); }
inline void body_close(Body* b) {
    Block* block = &b->blocks.last();
    block->inst_count = b->insts.count - block->first_inst;
}
// Copies an instruction with its extra words. Its operands and blocks are still those of `from`.
u32 body_copy(Opt* o, Body* b, const View& from, u32 inst, u32 loc);

// At the end of a pass that wrote `out` with body_copy: what is outside the code follows it. `map`: by instruction of `in`,
// its value in `out`, or 0; null: the same. `aside` (or null): by block of `in`, whether its code now runs on other ways too.
//
// A note goes with the instruction it is before, or the next one of its block that is left. When its value is not in
// `out`, or there are several and none in the block the note goes to, the variable is not known from there on.
void carry_over(Opt* o, const View& in, Body* out, const Operand* map, const u8* aside);
// (For a pass that changes `b` in place.) What goes to `to` no longer goes through `block`, whose notes are lost.
void forget_notes(Opt* o, Body* b, u32 block, u32 to);

// A 32-bit word of a body: of an instruction, or with WORD_EXTRA an extra word.
constexpr u32 WORD_EXTRA = 0x80000000;
inline u32 word_of(const Body* b, const u32* p) {
    const u32* insts = reinterpret_cast<const u32*>(b->insts.data);
    if (p >= insts && p < insts + u64{b->insts.count} * 4) return static_cast<u32>(p - insts);
    return static_cast<u32>(p - b->extra.data) | WORD_EXTRA;
}
inline u32* word_at(const Body* b, u32 word) {
    return word & WORD_EXTRA ? b->extra.data + (word & ~WORD_EXTRA) : reinterpret_cast<u32*>(b->insts.data) + word;
}

inline const Inst& block_end(const View& v, u32 block) { return v.insts[v.blocks[block].first_inst + v.blocks[block].inst_count - 1]; }
inline const CallWords* call_words(const u32* extra, const Inst& inst) { return reinterpret_cast<const CallWords*>(extra + inst.a); }
inline const CallArg* call_args(const u32* extra, const Inst& inst) { return reinterpret_cast<const CallArg*>(extra + inst.a + CALL_WORDS); }
inline bool is_value(Operand o) { return op_kind(o) == OPK_VALUE && o != 0; }
inline bool is_call(const Inst& inst) { return inst.op == OP_CALL || inst.op == OP_INVOKE; }

// Reverse postorder of the blocks that can be reached.
void order_blocks(Opt* o, const View& v, Array<u32>* order);
// The graph of a body, which is the one the last call made when that was for the same body: passes that find nothing to do leave the
// next one what they read. A pass may not change the graph, nor the blocks of what it read when it returns false.
void read_graph(Opt* o, const View& v, Graph* g);
inline bool dominates(const Graph* g, u32 a, u32 b) { return g->pre[b] - g->pre[a] < g->below[a]; }
// The function a call calls, as SYM_* say it is known, or 0 for one through a pointer.
inline u16 callee_flags(const Opt* o, const CallWords* call) {
    return op_kind(call->callee) == OPK_GLOBAL && op_payload(call->callee) < o->sym_count ? o->sym[op_payload(call->callee)] : u16{0};
}
bool call_unwinds(const Opt* o, const CallWords* call);
// Whether an instruction may go when nothing uses its value.
bool is_removable(const Opt* o, const View& v, const Inst& inst);
// About how many instructions of the processor's one makes. 0: none, or none of its own.
u32 inst_size(const Opt* o, const u32* extra, const Inst& inst);
constexpr u32 MOST_MADE_SYMBOLS = 16;
// The symbol of one of LLVM's own functions on a number of type `type`, which takes `count` of them: llvm.bswap.i32, say.
u32 intrinsic_symbol(Opt* o, const char* name, TypeId type, u32 count);
// LLVM's own memcpy, memmove or memset, for that of the C library.
u32 copying_symbol(Opt* o, u32 library);
u32 zeroes_symbol(Opt* o, TypeId type);  // LLVM's own for how many bits are zero below the lowest that is one
u32 math_symbol(Opt* o, TypeId type, bool root);  // LLVM's own for the square root, or for the number without its sign
// The size of what is allocated, or false when it is not known here or not in the entry block.
bool fixed_alloca(Opt* o, const Inst& inst, u64* size);

// ---- what is in memory (opt_join.cpp) ---------------------------------------------------------------

// What a load or store reaches: `size` bytes, `from` bytes behind `base`, which is in `object`.
struct Place { Operand base, object; i64 from; u64 size; };
UC_ASSERT_PLAIN_DATA(Place);
Place place_of(Module* m, const Inst* insts, Operand address, TypeId t);
bool may_overlap(const Module* m, const View& v, const Place& a, const Place& b);
// Whether two objects, what addresses start from, are never the same memory: slots, variables, what is passed to the function.
bool are_apart(const Module* m, const Inst* insts, Operand a, Operand b);
inline bool is_plain(const Inst& inst) { return !(inst.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS)); }  // (a load or store)
u32 align_of(Module* m, const Inst& inst);  // of a load or store, as in its flags

// ---- the passes -----------------------------------------------------------------------------------

// Each reads `in` and writes `out`, but for one. False: there was nothing to do, and `out` was not touched.
bool opt_inline(Opt* o, const View& in, Body* out, Operand* personality);
bool opt_unroll(Opt* o, const View& in, Body* out);
bool opt_unroll_turned(Opt* o, const View& in, Body* out);  // (of what opt_clean or opt_thread wrote)
// The last one: a branch on two tests joined by "and" or "or" becomes two, and what a way out of a loop gives the phis it
// goes to is given in a block of its own.
bool opt_split(Opt* o, const View& in, Body* out);
// Writes `out` always. True: with what it found out, more slots can be made into values another time.
bool opt_rebuild(Opt* o, const View& in, Body* out);
void opt_jumps(Opt* o, Body* b, bool join);  // (in place; `join`: also makes blocks that do the same one)
// Writes `out` always. True: an address is chosen from two now, so that opt_rebuild may find something, or a side of a
// branch only makes numbers now.
bool opt_clean(Opt* o, const View& in, Body* out);
bool opt_thread(Opt* o, const View& in, Body* out);  // of what opt_clean wrote; opt_rebuild has to follow
bool opt_widen(Opt* o, Body* b, Body* out);  // of what opt_clean wrote, which it changes when it returns true
bool opt_scale(Opt* o, Body* b, Body* out);  // of that, in the same way
bool opt_hoist(Opt* o, const View& in, Body* out);  // of what opt_clean wrote
bool opt_sink(Opt* o, Body* b, Body* out);     // of what opt_hoist wrote
bool opt_address(Opt* o, Body* b, Body* out);  // of what the others wrote, as the last but three
bool opt_compare(Opt* o, Body* b, Body* out);  // of that
bool opt_lanes(Opt* o, Body* b, Body* out);  // of that, as the last
// These when all functions are done, as one that is copied into another is better copied as it was. The first three are of
// what store_body wrote, the others are in place, on the module.
bool opt_loops(Opt* o, const View& in, Body* out);
bool opt_pack(Opt* o, const View& in, Body* out);
bool opt_order(Opt* o, const View& in, Body* out);  // as the last that writes a body
void opt_join(Opt* o, const Function& f, const View& v);
void opt_tail(Opt* o, const Function& f, const View& v);

// ---- constants (opt_fold.cpp) ---------------------------------------------------------------------

// The value of an integer or pointer constant, sign-extended from its width (i1: 0 or 1).
bool int_value(const Module* m, Operand o, TypeId t, i64* out);
// Among the flags of a phi of integers: none of its values is below zero, as of what counts up from nothing.
constexpr u16 PHI_NOT_NEGATIVE = 1 << 14;
// And of one that chooses between small numbers, the largest, plus one, in these six bits. (0: not known. The last two: it is a byte,
// or two of them, with zeros above.)
constexpr u32 PHI_MOST_SHIFT = 8, PHI_MOST_MASK = 63, PHI_BYTE = 62, PHI_TWO_BYTES = 63;
// The largest that those flags allow, or all ones.
inline u64 phi_most(u32 flags) {
    const u32 known = flags >> PHI_MOST_SHIFT & PHI_MOST_MASK;
    return known == PHI_BYTE ? 0xFF : known == PHI_TWO_BYTES ? 0xFFFF : u64{known} - 1;
}
// The largest an integer may be, as an unsigned number, by how it was made.
u64 most_of(Opt* o, Body* b, Operand value, TypeId t);
bool is_not_negative(Opt* o, Body* b, Operand value, TypeId t);
Operand int_operand(Module* m, TypeId t, i64 value);
// The first constant that is the same as `c`: each is in the module as often as it was written, and what is computed twice is found by
// comparing operands.
Operand one_constant(Opt* o, Operand c);
// The answer of an integer compare (P_*) of constants as int_value gives them.
bool compare_ints(u8 predicate, i64 a, i64 b);
u8 opposite(u8 predicate);  // of an integer or a float compare
u8 swapped(u8 predicate);   // of an integer compare: the one that says the same with its operands the other way around
u32 int_bits(const Module* m, TypeId t);  // of an integer or an address; 0 for any other type
inline u32 width_of(const Module* m, TypeId t) { return static_cast<u32>(m->types.data[t].count); }
// The numbers of `bits` bits for which "x predicate k" is `wanted`: `count` of them from `first` on, going around.
// (Of 64 bits, all of them are a count of 0.)
void numbers_of(u8 predicate, u64 k, u32 bits, bool wanted, u64* first, u64* count);
// Whether two such rows of numbers are one together, and not all there are: that one.
bool one_row(const u64* first, const u64* count, u64 mask, u64* start, u64* together);
// The question whether a number is in such a row, when it is one of the number as it is: a row that starts with the least number there
// is or ends with the most, or has one or all but one. Otherwise the start has to be taken away first.
bool row_question(u64 start, u64 together, u64 mask, u8* predicate, u64* with);
bool float_value(const Module* m, Operand o, TypeId t, u64* bits);
bool float_everywhere(const Module* m, Operand vector, TypeId t, u64* bits);  // (in every element of it)
Operand number_everywhere(Module* m, TypeId t, i64 number);
Operand float_operand(Module* m, TypeId t, u64 bits);
inline bool is_undef(const Module* m, Operand o) {
    return op_kind(o) == OPK_CONST && (m->consts.data[op_payload(o)].kind == CK_UNDEF || m->consts.data[op_payload(o)].kind == CK_POISON);
}
// What `inst` (the last of `b`, its operands in place) is known to be, or 0. It may be changed to a simpler one
// that does the same; and it may only look at values, not use new instructions.
Operand fold_inst(Opt* o, Body* b, Inst* inst);
// (opt_fold.cpp) The bits of an integer that may be set; the others are known to be zero.
u64 opt_bits_of(Opt* o, Body* b, Operand value, TypeId t);
// The bytes a constant number or vector has in memory (false: it is not one, or not known), and the constant that has these
// bytes (0: none can).
bool number_bytes(Module* m, Operand o, TypeId t, u8* bytes);
Operand number_of_bytes(Module* m, TypeId t, const u8* bytes);
// (opt_vector.cpp) The same as fold_inst for an operation on the bits of a vector.
Operand fold_vector_int(Module* m, Body* b, Inst* inst);
// Lanes from one of two vectors, by a comparison: what an `or` or `xor` of masks is.
struct LaneChoice {
    Operand mask;  // of `type`
    Operand condition;
    TypeId condition_type;
    TypeId type;  // the vector of integers with lanes as wide as the mask's
    Operand yes, no;
    TypeId yes_type, no_type;
};
bool find_lane_choice(Module* m, const Body* b, const Inst& inst, LaneChoice* out);
// A product with numbers that are 1 or -1, by one bit of each: `x` with its signs turned where `signs`, of `type`, has that bit,
// or where it has not (by element, what `turned` says: a constant).
struct SignChoice {
    Operand x, signs, turned;
    TypeId type;  // a vector of integers as wide
};
bool find_sign_choice(Module* m, const Body* b, const Inst& inst, SignChoice* out);
// An address as a base and a constant distance from it.
void address_of(const Module* m, const Inst* insts, Operand address, Operand* base, i64* offset);
// How many bytes before the address the program says to be in the same object as it.
i64 bytes_before(const Module* m, const Inst* insts, Operand address);
// Whether what is `ahead` bytes or more after the start of its object is none of the bytes at `base` and up to `end` after it, because
// `base` is where an object starts. (As a member of what a pointer points to is not one of the variable the pointer is in.)
bool is_further_on(const Module* m, const Inst* insts, const u32* extra, Operand base, i64 offset, u64 size, i64 ahead);

}  // namespace uc::be
