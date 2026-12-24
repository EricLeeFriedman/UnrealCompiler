// Coroutines made into ordinary functions: see coro.h, and docs/backend/coroutines.md for the frame.
//
// One function at a time. For a coroutine:
//
//   1. scan_function finds its llvm.coro.* calls; find_edges gives the two graphs its blocks make: the
//      ramp's, and that of the parts that go on from a suspension (the clones). In both a suspend goes
//      only to where a suspended coroutine goes; going on after it is a new start of the clones.
//   2. place_variables decides where each stack slot lives, find_spills which values have to be in the
//      frame, lay_out_frame gives them their offsets.
//   3. emit_part writes the function again, four times: only the blocks that part can reach, each
//      operand looked up in what that part has made of the value.
//
// No value is moved into the frame that need not be, because the frame may be gone: once await_suspend
// has been given the coroutine's handle, another thread may resume the coroutine, or it may be destroyed,
// before this function has got to its suspend point.
//
// Every other function that calls llvm.coro.resume and the like goes through step 3 alone, once, with its
// blocks as they are.
#include "backend/coro.h"

#include <cstdarg>
#include <cstdio>
#include <utility>

namespace uc::be {

namespace {

// The llvm.coro.* calls that are lowered here.
enum CoroCall : u8 {
    CC_NONE = 0, CC_ID, CC_ALLOC, CC_BEGIN, CC_SIZE, CC_ALIGN, CC_FREE, CC_SAVE, CC_SUSPEND, CC_END, CC_FRAME, CC_RESUME, CC_DESTROY,
    CC_DONE, CC_PROMISE, CC_NOOP, CC_SUBFN_ADDR, CC_AWAIT_VOID, CC_AWAIT_BOOL, CC_AWAIT_HANDLE,
    CC_LIFETIME,  // llvm.lifetime.*: dropped from coroutines, whose variables move
    CC_OTHER,
};
struct CoroName {
    Str name;  // after "llvm.coro."
    u8 call;
};
constexpr CoroName CORO_NAMES[] = {
    {str_lit("id"), CC_ID}, {str_lit("alloc"), CC_ALLOC}, {str_lit("begin"), CC_BEGIN}, {str_lit("size.i32"), CC_SIZE},
    {str_lit("size.i64"), CC_SIZE}, {str_lit("align.i32"), CC_ALIGN}, {str_lit("align.i64"), CC_ALIGN}, {str_lit("free"), CC_FREE},
    {str_lit("save"), CC_SAVE}, {str_lit("suspend"), CC_SUSPEND}, {str_lit("end"), CC_END}, {str_lit("frame"), CC_FRAME},
    {str_lit("resume"), CC_RESUME}, {str_lit("destroy"), CC_DESTROY}, {str_lit("done"), CC_DONE}, {str_lit("promise"), CC_PROMISE},
    {str_lit("noop"), CC_NOOP}, {str_lit("subfn.addr"), CC_SUBFN_ADDR}, {str_lit("await.suspend.void"), CC_AWAIT_VOID},
    {str_lit("await.suspend.bool"), CC_AWAIT_BOOL}, {str_lit("await.suspend.handle"), CC_AWAIT_HANDLE},
};

// The frame starts with the two addresses every coroutine's does; the promise is at the first multiple of
// its alignment after them, where llvm.coro.promise looks for it in objects of any compiler.
constexpr u32 FRAME_RESUME = 0, FRAME_DESTROY = 8, FRAME_HEADER = 16;
// What the memory for a frame is aligned to (operator new's promise). A variable that asks for more is given
// room to be aligned in when its address is taken.
constexpr u32 FRAME_ALIGN = 16;

enum Part : u8 {
    PART_PLAIN = 0,  // a function that is no coroutine
    PART_RAMP,
    PART_RESUME,
    PART_DESTROY,
    PART_CLEANUP,    // PART_DESTROY for a frame that is not to be freed
};

constexpr u32 NONE = 0xFFFFFFFF;

struct Suspend {
    u32 block;            // which it ends, with the switch on its result
    u32 inst;
    u32 save;             // its llvm.coro.save, or NONE
    u32 suspended;        // the block a suspended coroutine goes to
    u32 resumed;          // and the ones it goes on at
    u32 destroyed;
    bool final;
};
UC_ASSERT_PLAIN_DATA(Suspend);

struct Edges {
    u32* first;  // by block, and one past the last: where its successors start in `to`
    u32* to;
};
UC_ASSERT_PLAIN_DATA(Edges);

enum : u8 {
    BF_RAMP = 1,    // reached in the ramp
    BF_CLONE = 2,   // reached after some suspension
    BF_PRE = 4,     // reached before there is a frame
    BF_POST = 8,    // reached after llvm.coro.begin
    BF_AFTER = 16,  // reached after llvm.coro.end: the ramp alone, about to return
    BF_START = 32,  // where a clone starts
};
enum : u8 {
    VF_FRAME = 1,   // a stack slot that is in the frame
    VF_STACK = 2,   // a stack slot that each part has for itself
    VF_EARLY = 4,   // VF_FRAME, and used before there is a frame: a stack slot until then
    VF_FIXED = 8,   // a constant distance from a stack slot: made again where it is used
    VF_SPILL = 16,  // kept in the frame too
    VF_CLONES = 32, // a stack slot that a clone uses
};
// What the uses of a stack slot are, while place_variables looks at them.
enum : u8 { USE_PRE = 1, USE_AFTER = 2, USE_CLONE = 4, USE_CATCH = 8, USE_OTHER = 16, USE_BOTH = 32 };

// A place in the new function to be filled in when all of it is written: an operand or the name of a block.
struct Patch {
    u32* at;
    u32 old;    // the value (as an operand) or the block it was in the function rewritten
    bool block;
};
UC_ASSERT_PLAIN_DATA(Patch);

// A phi's incoming pair. `from` is the block it comes from, or, counted on from the last block, the suspend
// point it was entered at.
struct PhiPair {
    u32* at;
    Operand value;
    u32 from;
    bool normal;  // from the normal edge of an invoke
};
UC_ASSERT_PLAIN_DATA(PhiPair);

struct EdgeValue {
    Operand old;
    Operand value;
};
UC_ASSERT_PLAIN_DATA(EdgeValue);
struct EdgeValues {
    u32 first, count;  // in Coro::edge_values
};
UC_ASSERT_PLAIN_DATA(EdgeValues);

struct Coro {
    Module* m;
    Arena* scratch;
    CoroError* error;
    bool failed;
    u8* calls;               // by symbol: a CoroCall
    u32 noop_frame;          // the symbol of the coroutine that does nothing, once asked for
    Array<u32> plain_attrs;  // (attributes, the same without `presplitcoroutine`), in pairs

    // The function being rewritten.
    Function f;
    const Inst* insts;
    const u32* locs;      // beside insts: Module::inst_locs. Null: the module has no debug information
    u32 loc;              // of the instruction being rewritten
    const Block* blocks;
    u32* extra;
    u32* block_of;        // by instruction; NONE for a parameter
    Array<u32> found;     // its llvm.coro.* calls
    Array<Suspend> suspends;
    u32 id, begin;        // instructions, or NONE
    u32 final;            // the suspend point that is the last, or NONE
    bool unwind_end;      // it has an llvm.coro.end where an exception leaves it
    u32* suspend_of;      // by block: the suspend point it ends in, or NONE
    u32* clone_stop;      // by block: the instruction at which a clone returns, or NONE
    u8* clone_tail;       // by block: it ends in an invoke after which a clone only resumes another coroutine
    Edges ramp, clone;    // successors
    u8* block_flags;      // BF_*
    u8* value_flags;      // VF_*, by instruction
    u32* root;            // by instruction: the stack slot its address is in, or NONE
    u32* frame_at;        // by instruction: its offset in the frame
    u64** live;           // by the block a value is made in (parameters: block_count): the blocks a clone can
                          // reach without passing that one, where the value is in the frame alone
    u32 frame_size;
    u32 index_at;
    u32 promise;          // the stack slot it is, or NONE
    u32 promise_align;
    u32 clones[3];        // the symbols of the resume, destroy and cleanup parts

    // The part being written.
    Part part;
    Function out;
    u8* reached;          // by block
    u32* new_block;       // by block
    u32* new_after;       // by block that ends in an invoke: the block put on its normal edge, or 0
    u32* landing;         // by suspend point: the block a clone goes on at it from, or 0
    Operand* map;         // by instruction: what it became
    Operand* cached;      // by instruction: what stands for it in the block being written,
    u32* cached_in;       //   when this is that block (plus one)
    Array<Patch> patches;
    Array<PhiPair> phi_pairs;
    Array<EdgeValue> edge_values;
    EdgeValues* edge_of;  // by block, then by suspend point
    Array<Operand*> slots;  // put_copy's
    Array<u32*> block_slots;
    Array<u32> to_spill;  // phis that go to the frame once the block's phis are over
    bool no_insert;       // where nothing may be put before the instruction being written
};
UC_ASSERT_PLAIN_DATA(Coro);

void coro_fail(Coro* c, const char* format, ...) {
    if (c->failed) return;
    c->failed = true;
    va_list list;  // plain-data-ok: va_start fills it
    va_start(list, format);
    vsnprintf(c->error->message, sizeof(c->error->message), format, list);
    va_end(list);
}

// ---- reading the function -------------------------------------------------------------------------

const CallWords* call_words(const Coro* c, u32 inst) { return reinterpret_cast<const CallWords*>(c->extra + c->insts[inst].a); }
const CallArg* call_args(const Coro* c, u32 inst) { return reinterpret_cast<const CallArg*>(c->extra + c->insts[inst].a + CALL_WORDS); }

u8 coro_call(const Coro* c, u32 inst) {
    u8 op = c->insts[inst].op;
    if (op != OP_CALL && op != OP_INVOKE) return CC_NONE;
    Operand callee = call_words(c, inst)->callee;
    return op_kind(callee) == OPK_GLOBAL ? c->calls[op_payload(callee)] : u8{CC_NONE};
}

bool const_int(const Coro* c, Operand o, u64* value) {
    if (op_kind(o) == OPK_IMM) {
        *value = static_cast<u64>(op_imm_value(o));
        return true;
    }
    if (op_kind(o) != OPK_CONST) return false;
    const Const& k = c->m->consts[op_payload(o)];
    *value = k.kind == CK_INT ? k.bits : 0;
    return k.kind == CK_INT || k.kind == CK_ZERO;
}

// The value of argument `n` of an llvm.coro.* call, which takes only a constant there.
u64 const_arg(Coro* c, u32 inst, u32 n) {
    u64 value = 0;
    if (n >= call_words(c, inst)->arg_count || !const_int(c, call_args(c, inst)[n].value, &value)) coro_fail(c, "an llvm.coro call with an argument that is not a constant");
    return value;
}

// The instruction that makes `o`, or NONE.
u32 made_by(Operand o) { return op_kind(o) == OPK_VALUE && o ? op_payload(o) - 1 : NONE; }

u32 last_of(const Coro* c, u32 block) { return c->blocks[block].first_inst + c->blocks[block].inst_count - 1; }

bool leaves_by_funclet(const Coro* c, u32 end) {
    u32 pad = made_by(call_words(c, end)->funclet);
    return pad != NONE && c->insts[pad].op == OP_CLEANUPPAD;
}

// The llvm.coro.* calls, and the block of every instruction.
void scan_function(Coro* c) {
    c->id = c->begin = c->final = NONE;
    c->unwind_end = false;
    c->found.clear();
    c->suspends.clear();
    memset(c->block_of, 0xFF, u64{c->f.arg_count} * sizeof(u32));
    for (u32 b = 0; b < c->f.block_count; b++) {
        c->suspend_of[b] = c->clone_stop[b] = NONE;
        for (u32 i = c->blocks[b].first_inst; i <= last_of(c, b); i++) {
            c->block_of[i] = b;
            u8 call = coro_call(c, i);
            if (call && call != CC_LIFETIME) c->found.push(i);
        }
    }
    for (u32 i : c->found) {
        u8 call = coro_call(c, i);
        if (call == CC_ID) {
            if (c->id != NONE) coro_fail(c, "a coroutine with two llvm.coro.id");
            c->id = i;
        } else if (call == CC_BEGIN) {
            if (c->begin != NONE) coro_fail(c, "a coroutine with two llvm.coro.begin");
            c->begin = i;
        } else if (call == CC_OTHER) {
            Str name = symbol_name(c->m, op_payload(call_words(c, i)->callee));
            coro_fail(c, "a call of %.*s", static_cast<int>(name.len), name.data);
        }
    }
}

void scan_suspends(Coro* c) {
    Array<u32> targets = {};
    targets.init(c->scratch);
    for (u32 i : c->found) {
        u8 call = coro_call(c, i);
        if (call == CC_END) {
            if (const_arg(c, i, 1) == 0) continue;
            c->unwind_end = true;
        }
        if (call != CC_SUSPEND) continue;
        Suspend s = {};
        s.block = c->block_of[i];
        s.inst = i;
        s.save = made_by(call_args(c, i)[0].value);
        s.final = const_arg(c, i, 1) != 0;
        const Inst& next = c->insts[i + 1];
        if (c->insts[i].op != OP_CALL || i + 1 != last_of(c, s.block) || next.op != OP_SWITCH || next.a != op_value(i + 1)) {
            coro_fail(c, "a suspend whose result is not what the switch after it is on");
            return;
        }
        const u32* x = c->extra + next.b;
        s.suspended = s.resumed = s.destroyed = x[0];
        for (u32 k = 0; k < x[1]; k++) {
            u64 value = 0;
            const_int(c, x[2 + 2 * k], &value);
            if ((value & 0xFF) == 0xFF) s.suspended = x[3 + 2 * k];
            if (value == 0) s.resumed = x[3 + 2 * k];
            if (value == 1) s.destroyed = x[3 + 2 * k];
        }
        if (s.final) c->final = c->suspends.count;
        c->suspend_of[s.block] = c->suspends.push(s);
    }
}

// True when a part that has the frame only returns after `inst`: the suspend it goes to is the next thing
// it does, and nothing is done once it is suspended.
bool only_returns(const Coro* c, u32 inst) {
    for (u32 steps = 0; steps < 256; steps++) {
        const Inst& at = c->insts[inst];
        u8 call = coro_call(c, inst);
        if (at.op == OP_BR) {
            inst = c->blocks[at.a].first_inst;
        } else if (call == CC_SUSPEND) {
            inst = c->blocks[c->suspends[c->suspend_of[c->block_of[inst]]].suspended].first_inst;
        } else if (call == CC_END) {
            u64 unwinds = 1;
            return const_int(c, call_args(c, inst)[1].value, &unwinds) && !unwinds;
        } else if (at.op == OP_PHI || call == CC_LIFETIME) {
            inst++;
        } else {
            return false;
        }
    }
    return false;
}

// Where the clones stop: at the coroutine's end, and where they resume another coroutine as their last act.
void find_stops(Coro* c) {
    for (u32 i : c->found) {
        u32 b = c->block_of[i];
        u8 call = coro_call(c, i);
        bool stops = false;
        if (call == CC_END) {
            stops = const_arg(c, i, 1) == 0 || leaves_by_funclet(c, i);
        } else if (call == CC_RESUME || call == CC_AWAIT_HANDLE) {
            if (c->insts[i].op == OP_CALL) stops = !call_words(c, i)->funclet && only_returns(c, i + 1);
            else if (call == CC_AWAIT_HANDLE) c->clone_tail[b] = only_returns(c, c->blocks[call_words(c, i)->normal].first_inst);
        }
        if (stops && c->clone_stop[b] == NONE) c->clone_stop[b] = i;
    }
}

void find_edges(Coro* c, Edges* edges, bool clone) {
    Array<u32> to = {};
    to.init(c->scratch, 2 * c->f.block_count + 16);
    edges->first = push_array<u32>(c->scratch, u64{c->f.block_count} + 1);
    for (u32 b = 0; b < c->f.block_count; b++) {
        edges->first[b] = to.count;
        if (clone && c->clone_stop[b] != NONE) continue;
        if (c->suspend_of[b] != NONE) {
            to.push(c->suspends[c->suspend_of[b]].suspended);
        } else if (clone && c->clone_tail[b]) {
            to.push(call_words(c, last_of(c, b))->unwind);
        } else {
            inst_successors(c->m, &c->f, &c->insts[last_of(c, b)], &to);
        }
    }
    edges->first[c->f.block_count] = to.count;
    edges->to = to.data;
}

bool has_edge(const Edges* edges, u32 from, u32 to) {
    for (u32 k = edges->first[from]; k < edges->first[from + 1]; k++) {
        if (edges->to[k] == to) return true;
    }
    return false;
}

// Gives `flag` to the blocks reached from those in `work`, which have it already.
void reach(Coro* c, const Edges* edges, u8 flag, Array<u32>* work) {
    while (work->count) {
        u32 b = work->pop();
        for (u32 k = edges->first[b]; k < edges->first[b + 1]; k++) {
            u32 to = edges->to[k];
            if (c->block_flags[to] & flag) continue;
            c->block_flags[to] |= flag;
            work->push(to);
        }
    }
}

void find_reached(Coro* c) {
    Array<u32> work = {};
    work.init(c->scratch, c->f.block_count + 16);
    auto start = [&](u32 b, u8 flag) {
        if (c->block_flags[b] & flag) return;
        c->block_flags[b] |= flag;
        work.push(b);
    };
    auto start_after = [&](u32 b, u8 flag) {
        for (u32 k = c->ramp.first[b]; k < c->ramp.first[b + 1]; k++) start(c->ramp.to[k], flag);
    };
    start(0, BF_RAMP);
    reach(c, &c->ramp, BF_RAMP, &work);
    u32 begin_block = c->block_of[c->begin];
    start_after(begin_block, BF_POST);
    reach(c, &c->ramp, BF_POST, &work);
    // (Before the frame: as far as the block that makes it.)
    Array<u32> before = {};
    before.init(c->scratch, 16);
    c->block_flags[0] |= BF_PRE;
    before.push(0);
    while (before.count) {
        u32 b = before.pop();
        if (b == begin_block) continue;
        for (u32 k = c->ramp.first[b]; k < c->ramp.first[b + 1]; k++) {
            if (c->block_flags[c->ramp.to[k]] & BF_PRE) continue;
            c->block_flags[c->ramp.to[k]] |= BF_PRE;
            before.push(c->ramp.to[k]);
        }
    }
    for (u32 i : c->found) {
        if (coro_call(c, i) == CC_END && const_arg(c, i, 1) == 0 && (c->block_flags[c->block_of[i]] & BF_RAMP)) start_after(c->block_of[i], BF_AFTER);
    }
    reach(c, &c->ramp, BF_AFTER, &work);
    for (const Suspend& s : c->suspends) {
        if (!s.final) c->block_flags[s.resumed] |= BF_START;
        c->block_flags[s.destroyed] |= BF_START;
    }
    for (u32 b = 0; b < c->f.block_count; b++) {
        if (c->block_flags[b] & BF_START) start(b, BF_CLONE);
    }
    reach(c, &c->clone, BF_CLONE, &work);
}

// ---- where things live ----------------------------------------------------------------------------

// Whether there is no frame yet at the instruction (or there may be none).
bool before_frame(const Coro* c, u32 inst) {
    u32 b = c->block_of[inst];
    return b == NONE || ((c->block_flags[b] & BF_PRE) && (b != c->block_of[c->begin] || inst < c->begin));
}

// Whether a clone runs the instruction.
bool in_clones(const Coro* c, u32 inst) {
    u32 b = c->block_of[inst];
    return (c->block_flags[b] & BF_CLONE) && inst <= c->clone_stop[b];
}

// The stretch between an llvm.coro.save and its suspend that each instruction is in: `window` has the suspend
// point (plus one) by block. What is made there is for await_suspend alone, and is used when the frame may be
// gone. The save is on every way to the suspend, so the blocks between are those that lead to it.
void find_windows(Coro* c, u32* window) {
    u32 n = c->f.block_count;
    u32* first = push_array_zero<u32>(c->scratch, u64{n} + 2);
    for (u32 k = 0; k < c->ramp.first[n]; k++) first[c->ramp.to[k] + 2]++;
    for (u32 b = 0; b < n; b++) first[b + 2] += first[b + 1];
    u32* from = push_array<u32>(c->scratch, u64{c->ramp.first[n]} + 1);
    for (u32 b = 0; b < n; b++) {
        for (u32 k = c->ramp.first[b]; k < c->ramp.first[b + 1]; k++) from[first[c->ramp.to[k] + 1]++] = b;
    }
    Array<u32> work = {};
    work.init(c->scratch, 16);
    for (u32 s = 0; s < c->suspends.count; s++) {
        if (c->suspends[s].save == NONE) continue;
        window[c->suspends[s].block] = s + 1;
        work.push(c->suspends[s].block);
        while (work.count) {
            u32 b = work.pop();
            if (b == c->block_of[c->suspends[s].save]) continue;
            for (u32 k = first[b]; k < first[b + 1]; k++) {
                if (window[from[k]] == s + 1) continue;
                window[from[k]] = s + 1;
                work.push(from[k]);
            }
        }
    }
}

u32 window_of(const Coro* c, const u32* window, u32 inst) {
    u32 w = window[c->block_of[inst]];
    if (!w) return 0;
    u32 save = c->suspends[w - 1].save;
    return c->block_of[inst] == c->block_of[save] && inst < save ? 0 : w;
}

// Whether an address in a stack slot is made from its operand and constants alone.
bool fixed_address(const Coro* c, const Inst* inst) {
    u64 value = 0;
    if (inst->op == OP_BITCAST) return inst->type == T_PTR;
    if (inst->op == OP_PTRADD) return const_int(c, inst->b, &value);
    if (inst->op != OP_GEP) return false;
    for (u32 k = 0; k < inst->b; k++) {
        if (!const_int(c, c->extra[inst->a + 2 + 2 * k], &value)) return false;
    }
    return true;
}

// Decides for every stack slot whether it is in the frame or on the stack of each part.
void place_variables(Coro* c) {
    u32 n = c->f.inst_count;
    u32* window = push_array_zero<u32>(c->scratch, c->f.block_count);
    find_windows(c, window);
    memset(c->root, 0xFF, u64{n} * sizeof(u32));
    // Addresses made from a slot's: until nothing new is found, as blocks may be in any order.
    for (bool more = true; more;) {
        more = false;
        for (u32 i = c->f.arg_count; i < n; i++) {
            const Inst& inst = c->insts[i];
            if (c->root[i] != NONE) continue;
            u32 base = NONE;
            if (inst.op == OP_ALLOCA) base = i;
            else if (inst.op == OP_PTRADD || (inst.op == OP_BITCAST && inst.b == T_PTR)) base = made_by(inst.a);
            else if (inst.op == OP_GEP) base = made_by(c->extra[inst.a]);
            if (base == NONE || (base != i && c->root[base] == NONE)) continue;
            c->root[i] = base == i ? i : c->root[base];
            more = true;
            if (base != i && fixed_address(c, &inst) && (c->insts[base].op == OP_ALLOCA || (c->value_flags[base] & VF_FIXED))) c->value_flags[i] |= VF_FIXED;
        }
    }

    u8* uses = push_array_zero<u8>(c->scratch, n);
    u32* only_window = push_array_zero<u32>(c->scratch, n);  // the one stretch all its uses are in (NONE: no such one)
    Array<TypedOperand> operands = {};
    operands.init(c->scratch, 16);
    c->promise = made_by(call_args(c, c->id)[1].value);
    if (c->promise != NONE) c->promise = c->root[c->promise];
    for (u32 i = c->f.arg_count; i < n; i++) {
        const Inst& inst = c->insts[i];
        u32 b = c->block_of[i];
        u8 call = coro_call(c, i);
        if (call == CC_LIFETIME || call == CC_ID || !(c->block_flags[b] & (BF_RAMP | BF_CLONE))) continue;
        operands.clear();
        inst_operands(c->m, &c->f, &inst, &operands);
        bool address = c->root[i] != NONE && inst.op != OP_ALLOCA;
        for (const TypedOperand& o : operands) {
            u32 v = made_by(o.value);
            if (v == NONE) continue;
            if (coro_call(c, v) == CC_SUSPEND && i != v + 1) coro_fail(c, "a suspend whose result is not what the switch after it is on");
            u32 slot = c->root[v];
            if (slot == NONE) continue;
            // (An address made again where it is used is not a use here.)
            if (address && (c->value_flags[i] & VF_FIXED)) continue;
            u32 w = window_of(c, window, i);
            if (inst.op == OP_PHI || inst.op == OP_SELECT || !w) w = NONE;
            only_window[slot] = !uses[slot] || only_window[slot] == w ? w : NONE;
            bool after = (c->block_flags[b] & BF_AFTER) || (c->clone_stop[b] != NONE && coro_call(c, c->clone_stop[b]) == CC_END && i > c->clone_stop[b] && !leaves_by_funclet(c, c->clone_stop[b]));
            u8 use = USE_OTHER;
            if (inst.op == OP_CATCHPAD) use = USE_CATCH;
            else if (after) use = USE_AFTER;
            else if (before_frame(c, i)) use = (c->block_flags[b] & BF_POST) && b != c->block_of[c->begin] ? USE_BOTH : USE_PRE;
            if (in_clones(c, i) && !after) use |= USE_CLONE;
            uses[slot] |= use;
        }
    }
    for (u32 i = c->f.arg_count; i < n && !c->failed; i++) {
        if (c->insts[i].op != OP_ALLOCA) continue;
        bool returned = (uses[i] & USE_AFTER) != 0;
        if (i == c->promise) {
            c->value_flags[i] |= VF_FRAME;
        } else if (!uses[i]) {
            continue;
        } else if ((uses[i] & USE_CATCH) || returned || only_window[i] != NONE) {
            // A caught object is the handler's, which cannot suspend. The object to return is read when the
            // frame may be gone. What is made for await_suspend: see find_windows.
            c->value_flags[i] |= (uses[i] & USE_CLONE) ? VF_STACK | VF_CLONES : VF_STACK;
            if (returned && (uses[i] & USE_CLONE)) coro_fail(c, "a variable used both after llvm.coro.end and after a suspension");
        } else {
            c->value_flags[i] |= VF_FRAME;
        }
        u64 count = 1;
        if (c->insts[i].a && !const_int(c, c->insts[i].a, &count)) coro_fail(c, "a coroutine with an alloca whose size is not a constant");
        if (!(c->value_flags[i] & VF_FRAME)) continue;
        if (uses[i] & USE_BOTH) coro_fail(c, "a variable used where a coroutine's frame may or may not have been made");
        if (uses[i] & USE_PRE) c->value_flags[i] |= VF_EARLY;
    }
}

// Whether a value is a constant or the frame's address in every part, whatever block it is made in.
bool made_anywhere(const Coro* c, u32 v) {
    switch (coro_call(c, v)) {
        case CC_ID: case CC_ALLOC: case CC_BEGIN: case CC_SIZE: case CC_ALIGN: case CC_FREE: case CC_SAVE: case CC_SUSPEND: case CC_END:
        case CC_FRAME:
            return true;
        default:
            return (c->value_flags[v] & (VF_FRAME | VF_STACK | VF_FIXED)) != 0;
    }
}

// A use of a value in a block that is not the one it is made in.
struct FarUse {
    u32 value;
    u32 block;
    u32 next;  // the next with the same home, plus one
};
UC_ASSERT_PLAIN_DATA(FarUse);

// Finds the values that are used after a suspension they were made before.
void find_spills(Coro* c) {
    u32 homes = c->f.block_count + 1;  // the blocks values are made in, then the parameters'
    Array<FarUse> far = {};
    far.init(c->scratch, 64);
    u32* first = push_array_zero<u32>(c->scratch, homes);
    Array<TypedOperand> operands = {};
    operands.init(c->scratch, 16);
    auto home = [&](u32 v) { return min_of(c->block_of[v], c->f.block_count); };
    auto used = [&](u32 v, u32 block) {
        if (v == NONE || made_anywhere(c, v) || home(v) == block) return;
        first[home(v)] = 1 + far.push(FarUse{v, block, first[home(v)]});
    };
    for (u32 i = c->f.arg_count; i < c->f.inst_count; i++) {
        const Inst& inst = c->insts[i];
        u32 b = c->block_of[i];
        if (inst.op == OP_PHI) {
            if (!(c->block_flags[b] & BF_CLONE)) continue;
            const u32* x = c->extra + inst.a;
            for (u32 k = 0; k < inst.b; k++) {
                u32 v = made_by(x[2 * k]), from = x[2 * k + 1];
                if (v == NONE) continue;
                // (Entered from a suspend point, all there is is the frame.)
                u32 s = c->suspend_of[from];
                if (s != NONE && !made_anywhere(c, v) && (c->suspends[s].destroyed == b || (c->suspends[s].resumed == b && !c->suspends[s].final))) c->value_flags[v] |= VF_SPILL;
                if ((c->block_flags[from] & BF_CLONE) && has_edge(&c->clone, from, b)) used(v, from);
            }
            continue;
        }
        if (!in_clones(c, i)) continue;
        u8 call = coro_call(c, i);
        if (call == CC_LIFETIME || call == CC_SAVE || call == CC_SUSPEND || call == CC_FREE) continue;
        operands.clear();
        inst_operands(c->m, &c->f, &inst, &operands);
        for (const TypedOperand& o : operands) used(made_by(o.value), b);
    }

    u32 words = (c->f.block_count + 63) / 64;
    Array<u32> work = {};
    work.init(c->scratch, c->f.block_count + 16);
    u64* row = nullptr;
    for (u32 h = 0; h < homes; h++) {
        if (!first[h]) continue;
        // The blocks reached from a suspension without passing the one the values are made in.
        if (!row) row = push_array<u64>(c->scratch, words);
        memset(row, 0, u64{words} * sizeof(u64));
        auto enter = [&](u32 b) {
            if (b == h || (row[b / 64] >> (b % 64) & 1)) return;
            row[b / 64] |= u64{1} << (b % 64);
            work.push(b);
        };
        for (u32 b = 0; b < c->f.block_count; b++) {
            if (c->block_flags[b] & BF_START) enter(b);
        }
        while (work.count) {
            u32 b = work.pop();
            for (u32 k = c->clone.first[b]; k < c->clone.first[b + 1]; k++) enter(c->clone.to[k]);
        }
        bool kept = false;
        for (u32 k = first[h]; k; k = far[k - 1].next) {
            const FarUse& use = far[k - 1];
            if (!(row[use.block / 64] >> (use.block % 64) & 1)) continue;
            c->value_flags[use.value] |= VF_SPILL;
            kept = true;
        }
        if (!kept) continue;
        c->live[h] = row;
        row = nullptr;
    }
}

u32 slot_align(const Coro* c, const Inst* inst) {
    u32 code = inst->flags & MEM_ALIGN;
    return code ? 1u << (code - 1) : static_cast<u32>(type_align(c->m, inst->type));
}

void lay_out_frame(Coro* c) {
    Module* m = c->m;
    u64 at = FRAME_HEADER;
    auto place = [&](u32 v, u64 size, u64 align) {
        // (Room to align it in, when the frame itself is not aligned as much.)
        if (align > FRAME_ALIGN) size += align - FRAME_ALIGN;
        at = align_up(at, min_of<u64>(align, FRAME_ALIGN));
        c->frame_at[v] = static_cast<u32>(at);
        at += size;
        if (at > (1u << 28)) coro_fail(c, "a coroutine's frame of 256 MB or more");
    };
    auto slot_size = [&](u32 v) {
        u64 count = 1;
        if (c->insts[v].a) const_int(c, c->insts[v].a, &count);
        return count > (1u << 28) ? count : count * type_size(m, c->insts[v].type);
    };
    u32 promise = c->promise;
    c->promise_align = 1;
    if (promise == NONE && made_by(call_args(c, c->id)[1].value) != NONE) coro_fail(c, "a coroutine's promise that is not a variable");
    if (promise != NONE) {
        c->promise_align = slot_align(c, &c->insts[promise]);
        at = align_up(at, c->promise_align);
        c->frame_at[promise] = static_cast<u32>(at);
        at += slot_size(promise);
    }
    at = align_up(at, 4);
    c->index_at = static_cast<u32>(at);
    at += 4;
    for (u32 i = 0; i < c->f.inst_count && !c->failed; i++) {
        if (c->value_flags[i] & VF_SPILL) {
            TypeId type = inst_result_type(m, &c->f, &c->insts[i]);
            if (type == T_TOKEN) coro_fail(c, "a token used after a suspension");
            else if (i < c->f.arg_count && c->insts[i].a && (m->param_attrs[c->insts[i].a].flags & (PA_BYVAL | PA_INALLOCA))) coro_fail(c, "a parameter in the caller's stack used after a suspension");
            else if (c->root[i] != NONE && (c->value_flags[c->root[i]] & VF_STACK)) coro_fail(c, "the address of a variable that is not in the frame, used after a suspension");
            else place(i, type_size(m, type), min_of<u64>(type_align(m, type), FRAME_ALIGN));
        } else if ((c->value_flags[i] & VF_FRAME) && i != promise) {
            place(i, slot_size(i), slot_align(c, &c->insts[i]));
        }
        // (Worked out from the slot the variable has until there is a frame.)
        u32 root = c->root[i];
        if (root != NONE && root != i && (c->value_flags[root] & VF_FRAME) && !(c->value_flags[i] & VF_FIXED) && before_frame(c, i) && c->insts[i].op != OP_ALLOCA) {
            coro_fail(c, "an address in a variable, worked out before the coroutine's frame is made");
        }
    }
    c->frame_size = static_cast<u32>(align_up(at, max_of(c->promise_align, FRAME_ALIGN)));
}

// ---- writing a part -------------------------------------------------------------------------------

u32 cur_block(const Coro* c) { return c->m->blocks.count - c->out.first_block - 1; }

void open_block(Coro* c) { c->m->blocks.push(Block{c->m->insts.count - c->out.first_inst, 0}); }

Operand put(Coro* c, const Inst& inst) { return op_value(c->m->insts.push(inst) - c->out.first_inst + 1); }

// Ends the block being written.
void put_last(Coro* c, const Inst& inst) {
    put(c, inst);
    Block* block = &c->m->blocks.last();
    block->inst_count = c->m->insts.count - c->out.first_inst - block->first_inst;
}

Inst make_inst(u8 op, TypeId type, Operand a, Operand b) {
    Inst inst = {};
    inst.op = op;
    inst.type = type;
    inst.a = a;
    inst.b = b;
    return inst;
}

u16 align_flags(u64 align) {
    u16 code = 1;
    while ((u64{1} << (code - 1)) < align) code++;
    return code;
}

Operand put_load(Coro* c, TypeId type, Operand address) {
    Inst load = make_inst(OP_LOAD, type, address, 0);
    load.flags = align_flags(min_of<u64>(type_align(c->m, type), FRAME_ALIGN));
    return put(c, load);
}

void put_store(Coro* c, TypeId type, Operand value, Operand address) {
    Inst store = make_inst(OP_STORE, type, value, address);
    store.flags = align_flags(min_of<u64>(type_align(c->m, type), FRAME_ALIGN));
    put(c, store);
}

void put_branch(Coro* c, u32 old_block) {
    put_last(c, make_inst(OP_BR, T_VOID, 0, 0));
    c->patches.push(Patch{&c->m->insts.last().a, old_block, true});
}

struct CallDesc {
    Operand callee;
    TypeId result;
    const TypeId* params;
    const Operand* args;
    u32 count;
    const CallWords* like;  // the call it stands for: its funclet and attributes
    u8 tail;
    bool invoke;            // as `like`, to the same blocks
};
UC_ASSERT_PLAIN_DATA(CallDesc);

Operand put_call(Coro* c, const CallDesc& desc) {
    Module* m = c->m;
    TypeId types[4] = {desc.result};
    for (u32 k = 0; k < desc.count; k++) types[k + 1] = desc.params[k];
    CallWords words = {};
    words.callee = desc.callee;
    words.fn_type = type_function(m, types, desc.count + 1, false);
    words.arg_count = desc.count;
    if (desc.like) {
        words.funclet = desc.like->funclet;
        if (u32 pad = made_by(words.funclet); pad != NONE) words.funclet = c->map[pad];
        words.fn_attrs = desc.like->fn_attrs;
    }
    Inst call = make_inst(desc.invoke ? OP_INVOKE : OP_CALL, desc.result, m->extra.count - c->out.first_extra, 0);
    call.sub = desc.tail;
    u32* x = m->extra.push_n(CALL_WORDS + desc.count * CALL_ARG_WORDS);
    memcpy(x, &words, sizeof(words));
    for (u32 k = 0; k < desc.count; k++) {
        CallArg arg = {desc.args[k], desc.params[k], 0};
        memcpy(x + CALL_WORDS + k * CALL_ARG_WORDS, &arg, sizeof(arg));
    }
    return put(c, call);
}

// Calls the function whose address is at `offset` in a coroutine's frame.
void put_frame_call(Coro* c, Operand frame, u32 offset, const CallWords* like, u8 tail) {
    Operand at = offset ? put(c, make_inst(OP_PTRADD, T_I64, frame, op_imm(offset))) : frame;
    TypeId params[1] = {T_PTR};
    CallDesc desc = {};
    desc.callee = put_load(c, T_PTR, at);
    desc.result = T_VOID;
    desc.params = params;
    desc.args = &frame;
    desc.count = 1;
    desc.like = like;
    desc.tail = tail;
    put_call(c, desc);
}

bool is_clone(const Coro* c) { return c->part >= PART_RESUME; }

Operand frame_pointer(const Coro* c) { return is_clone(c) ? op_value(1) : c->map[c->begin]; }

Operand frame_address(Coro* c, u32 offset) { return put(c, make_inst(OP_PTRADD, T_I64, frame_pointer(c), op_imm(offset))); }

// The address in the frame of the stack slot `v`.
Operand slot_address(Coro* c, u32 v) {
    Operand at = frame_address(c, c->frame_at[v]);
    u32 align = slot_align(c, &c->insts[v]);
    // (Where a promise is, is not ours to choose.)
    if (align <= FRAME_ALIGN || v == c->promise) return at;
    at = put(c, make_inst(OP_PTRTOINT, T_I64, at, T_PTR));
    at = put(c, make_inst(OP_ADD, T_I64, at, op_imm(align - 1)));
    at = put(c, make_inst(OP_AND, T_I64, at, op_imm(-static_cast<i64>(align))));
    return put(c, make_inst(OP_INTTOPTR, T_PTR, at, T_I64));
}

constexpr Operand PENDING = 0;  // a value not written yet

// Copies instruction `i` with its operands replaced by `operands` (those of inst_operand_slots, in order);
// what is not known yet, and the blocks it names, are filled in at the end. With `after`, an invoke's
// normal edge goes to the block that is started next.
Operand put_copy(Coro* c, u32 i, const Operand* operands, bool after = false) {
    Module* m = c->m;
    Inst inst = c->insts[i];
    u32 count = 0;
    if (u32* field = inst_extra_field(m, c->extra, &inst, &count)) {
        u32 from = *field;
        *field = m->extra.count - c->out.first_extra;
        m->extra.append(c->extra + from, count);
    }
    Operand made = put(c, inst);
    Array<Operand*>& slots = c->slots;
    Array<u32*>& blocks = c->block_slots;
    slots.clear();
    blocks.clear();
    Inst* copy = &m->insts.last();
    u32* extra = m->extra.data + c->out.first_extra;
    inst_operand_slots(m, extra, copy, &slots);
    if (op_is_terminator(inst.op)) {
        inst_successor_slots(extra, copy, &blocks);
        Block* block = &m->blocks.last();
        block->inst_count = m->insts.count - c->out.first_inst - block->first_inst;
    }
    for (u32 k = 0; k < slots.count; k++) {
        Operand old = *slots[k];
        *slots[k] = operands[k];
        if (operands[k] == PENDING && old) c->patches.push(Patch{slots[k], old, false});
    }
    for (u32 k = 0; k < blocks.count; k++) {
        if (after && k == 0) *blocks[k] = cur_block(c) + 1;
        else c->patches.push(Patch{blocks[k], *blocks[k], true});
    }
    return made;
}

// What stands for the operand `o` in the part being written, at the end of what is written of it; `user` is the
// instruction it is for, or NONE at the start of a clone, where only the frame is there.
Operand resolve(Coro* c, Operand o, u32 user) {
    u32 v = made_by(o);
    if (v == NONE) return o;
    if (c->part == PART_PLAIN) return c->map[v];
    switch (coro_call(c, v)) {
        case CC_BEGIN:
        case CC_FRAME:
            return frame_pointer(c);
        case CC_FREE:
            return c->part == PART_CLEANUP ? op_imm(0) : frame_pointer(c);
        case CC_ALLOC:
            return op_imm(1);
        case CC_SIZE:
            return op_imm(c->frame_size);
        case CC_ALIGN:
            return op_imm(max_of(c->promise_align, FRAME_ALIGN));
        case CC_END:
            return op_imm(is_clone(c) ? 1 : 0);
        case CC_ID:
        case CC_SAVE:
        case CC_SUSPEND:
            coro_fail(c, "a coroutine's token used by what is not a call of llvm.coro");
            return PENDING;
        default:
            break;
    }
    u8 flags = c->value_flags[v];
    bool early = !is_clone(c) && user != NONE && before_frame(c, user);
    bool made_again = (flags & VF_FIXED) || ((flags & VF_FRAME) && !early);
    bool reloaded = false;
    if (is_clone(c) && !made_again && !(flags & VF_STACK)) {
        u32 home = min_of(c->block_of[v], c->f.block_count);
        u32 b = user == NONE ? NONE : c->block_of[user];
        reloaded = user == NONE || (home != b && c->live[home] && (c->live[home][b / 64] >> (b % 64) & 1));
    }
    if (!made_again && !reloaded) return c->map[v];
    if (c->cached_in[v] == cur_block(c) + 1) return c->cached[v];
    if (c->no_insert) {
        coro_fail(c, "an address or a value of the frame needed at the start of an exception handler");
        return PENDING;
    }
    Operand made = PENDING;
    if (!(flags & VF_FIXED) && (flags & VF_FRAME)) {
        made = slot_address(c, v);
    } else if (made_again) {
        const Inst& inst = c->insts[v];
        Inst copy = inst;
        copy.a = resolve(c, inst.op == OP_GEP ? c->extra[inst.a] : inst.a, user);
        if (inst.op == OP_GEP) {
            u32 at = c->m->extra.push(copy.a);
            c->m->extra.append(c->extra + inst.a + 1, 2 * inst.b);
            copy.a = at - c->out.first_extra;
        }
        made = put(c, copy);
    } else {
        UC_ASSERT(flags & VF_SPILL);
        made = put_load(c, inst_result_type(c->m, &c->f, &c->insts[v]), frame_address(c, c->frame_at[v]));
    }
    c->cached_in[v] = cur_block(c) + 1;
    c->cached[v] = made;
    return made;
}

Operand resolve_known(Coro* c, Operand o, u32 user) {
    Operand made = resolve(c, o, user);
    if (made == PENDING) coro_fail(c, "a coroutine whose values are used before they are made");
    return made;
}

void spill(Coro* c, u32 v) {
    put_store(c, inst_result_type(c->m, &c->f, &c->insts[v]), c->map[v], frame_address(c, c->frame_at[v]));
}

// At the end of a block, what the phis of `to` take from it, when that has to be made here. `from` names the
// edge, as a PhiPair does.
void put_phi_values(Coro* c, u32 old_block, u32 from, u32 to, u32 user) {
    const Block& block = c->blocks[to];
    EdgeValues* values = &c->edge_of[from];
    if (!values->count) values->first = c->edge_values.count;
    for (u32 i = block.first_inst; c->insts[i].op == OP_PHI; i++) {
        const u32* x = c->extra + c->insts[i].a;
        for (u32 k = 0; k < c->insts[i].b; k++) {
            if (x[2 * k + 1] != old_block || made_by(x[2 * k]) == NONE) continue;
            Operand made = resolve(c, x[2 * k], user);
            if (made != PENDING) c->edge_values.push(EdgeValue{x[2 * k], made});
        }
    }
    values->count = c->edge_values.count - values->first;
}

const Edges* part_edges(const Coro* c) { return is_clone(c) ? &c->clone : &c->ramp; }

void put_phi(Coro* c, u32 i, u32 block) {
    Module* m = c->m;
    const Inst& old = c->insts[i];
    const u32* x = c->extra + old.a;
    Inst phi = old;
    phi.a = m->extra.count - c->out.first_extra;
    phi.b = 0;
    auto pair = [&](Operand value, u32 from, bool normal) {
        c->phi_pairs.push(PhiPair{m->extra.push_n(2), value, from, normal});
        phi.b++;
    };
    for (u32 k = 0; k < old.b; k++) {
        u32 from = x[2 * k + 1];
        u32 s = c->suspend_of[from];
        // (The switch after a suspend may have named this block more than once.)
        bool again = false;
        for (u32 j = 0; j < k && s != NONE; j++) again |= x[2 * j + 1] == from;
        if (again) continue;
        if (c->reached[from] && has_edge(part_edges(c), from, block)) {
            u32 last = last_of(c, from);
            pair(x[2 * k], from, c->insts[last].op == OP_INVOKE && call_words(c, last)->normal == block);
        }
        if (s != NONE && c->landing[s] && (c->part == PART_RESUME ? c->suspends[s].resumed : c->suspends[s].destroyed) == block) pair(x[2 * k], c->f.block_count + s, false);
    }
    c->map[i] = put(c, phi);
    if (c->value_flags[i] & VF_SPILL) c->to_spill.push(i);
}

void mark_suspended(Coro* c, u32 s) {
    // (A coroutine at its last suspend point has no address to resume: that is what llvm.coro.done asks.)
    if (c->suspends[s].final) put_store(c, T_PTR, op_imm(0), frame_pointer(c));
    put_store(c, T_I32, op_imm(s), frame_address(c, c->index_at));
}

void put_return(Coro* c) { put_last(c, make_inst(OP_RET, T_VOID, 0, 0)); }

// The frame is made: its two addresses, the variables that were already in use, the parameters and other values
// from before that are needed after a suspension.
void put_begin(Coro* c) {
    Module* m = c->m;
    if (is_clone(c)) return;
    c->map[c->begin] = resolve_known(c, call_args(c, c->begin)[1].value, c->begin);
    Operand frame = frame_pointer(c);
    put_store(c, T_PTR, op_global(c->clones[0]), frame);
    put_store(c, T_PTR, op_global(c->clones[1]), frame_address(c, FRAME_DESTROY));
    for (u32 i = 0; i < c->f.inst_count; i++) {
        if (c->value_flags[i] & VF_EARLY) {
            const Inst& slot = c->insts[i];
            u64 count = 1;
            if (slot.a) const_int(c, slot.a, &count);
            TypeId type = slot.a ? type_array(m, slot.type, count) : slot.type;
            put_store(c, type, put_load(c, type, c->map[i]), slot_address(c, i));
        } else if ((c->value_flags[i] & VF_SPILL) && before_frame(c, i)) {
            if (c->map[i] == PENDING) coro_fail(c, "a coroutine whose values are used before they are made");
            spill(c, i);
        }
    }
    // (The variables are elsewhere from here on.)
    memset(c->cached_in, 0, u64{c->f.inst_count} * sizeof(u32));
}

// A call of await_suspend, through the function the frontend wrote for it.
Operand put_await(Coro* c, u32 i, u8 call, bool* ended) {
    const CallArg* args = call_args(c, i);
    const CallWords* words = call_words(c, i);
    bool invoke = c->insts[i].op == OP_INVOKE;
    TypeId params[2] = {T_PTR, T_PTR};
    Operand given[2] = {resolve_known(c, args[0].value, i), resolve_known(c, args[1].value, i)};
    CallDesc desc = {};
    desc.callee = resolve_known(c, args[2].value, i);
    desc.result = call == CC_AWAIT_VOID ? T_VOID : call == CC_AWAIT_BOOL ? T_I1 : T_PTR;
    desc.params = params;
    desc.args = given;
    desc.count = 2;
    desc.like = words;
    desc.invoke = invoke;
    if (invoke) {
        put_phi_values(c, c->block_of[i], c->block_of[i], words->unwind, i);
        if (call != CC_AWAIT_HANDLE) put_phi_values(c, c->block_of[i], c->block_of[i], words->normal, i);
    }
    Operand made = put_call(c, desc);
    bool spilled = (c->value_flags[i] & VF_SPILL) != 0;
    c->map[i] = made;
    if (invoke) {
        Block* block = &c->m->blocks.last();
        block->inst_count = c->m->insts.count - c->out.first_inst - block->first_inst;
        CallWords* copy = reinterpret_cast<CallWords*>(c->m->extra.data + c->out.first_extra + c->m->insts.last().a);
        c->patches.push(Patch{&copy->unwind, words->unwind, true});
        if (call != CC_AWAIT_HANDLE && !spilled) {
            c->patches.push(Patch{&copy->normal, words->normal, true});
            *ended = true;
            return made;
        }
        copy->normal = cur_block(c) + 1;
        open_block(c);
        c->new_after[c->block_of[i]] = cur_block(c);
    }
    if (spilled) spill(c, i);
    if (call == CC_AWAIT_HANDLE) {
        // The coroutine it names goes on, in place of this one when this one has nothing left to do.
        bool tail = is_clone(c) && (invoke ? c->clone_tail[c->block_of[i]] != 0 : c->clone_stop[c->block_of[i]] == i);
        put_frame_call(c, made, FRAME_RESUME, words, tail ? TAIL_MUSTTAIL : TAIL_NONE);
        if (tail) {
            put_return(c);
            *ended = true;
            return made;
        }
    }
    if (invoke) {
        if (call == CC_AWAIT_HANDLE) put_phi_values(c, c->block_of[i], c->block_of[i], words->normal, i);
        put_branch(c, words->normal);
        *ended = true;
    }
    return made;
}

// Lowers an llvm.coro.* call. `ended` is set when that ended the block.
void put_coro_call(Coro* c, u32 i, u8 call, bool* ended) {
    const CallArg* args = call_args(c, i);
    const CallWords* words = call_words(c, i);
    bool invoke = c->insts[i].op == OP_INVOKE;
    bool coroutine = c->part != PART_PLAIN;
    switch (call) {
        case CC_AWAIT_VOID:
        case CC_AWAIT_BOOL:
        case CC_AWAIT_HANDLE:
            if (coroutine) put_await(c, i, call, ended);
            else coro_fail(c, "an llvm.coro.await.suspend outside a coroutine");
            return;
        case CC_RESUME:
        case CC_DESTROY: {
            Operand frame = resolve_known(c, args[0].value, i);
            bool tail = is_clone(c) && c->clone_stop[c->block_of[i]] == i;
            u32 offset = call == CC_RESUME ? FRAME_RESUME : FRAME_DESTROY;
            if (!invoke) {
                put_frame_call(c, frame, offset, words, tail ? u8{TAIL_MUSTTAIL} : c->insts[i].sub);
                if (!tail) return;
                put_return(c);
                *ended = true;
                return;
            }
            // (The same invoke, of the address that is loaded first.)
            u32 b = c->block_of[i];
            if (coroutine) {
                put_phi_values(c, b, b, words->normal, i);
                put_phi_values(c, b, b, words->unwind, i);
            }
            Operand at = offset ? put(c, make_inst(OP_PTRADD, T_I64, frame, op_imm(offset))) : frame;
            Operand funclet = resolve(c, words->funclet, i);
            Operand operands[3] = {put_load(c, T_PTR, at), frame, funclet};
            put_copy(c, i, operands);
            *ended = true;
            return;
        }
        case CC_DONE: {
            Operand resume = put_load(c, T_PTR, resolve_known(c, args[0].value, i));
            Inst compare = make_inst(OP_ICMP, T_PTR, resume, op_imm(0));
            compare.sub = P_EQ;
            c->map[i] = put(c, compare);
            break;
        }
        case CC_PROMISE: {
            i64 offset = static_cast<i64>(align_up(FRAME_HEADER, max_of<u64>(const_arg(c, i, 1), 1)));
            if (const_arg(c, i, 2)) offset = -offset;
            c->map[i] = put(c, make_inst(OP_PTRADD, T_I64, resolve_known(c, args[0].value, i), op_imm(offset)));
            break;
        }
        case CC_SUBFN_ADDR: {
            u64 which = const_arg(c, i, 1);
            if (which > 1) coro_fail(c, "llvm.coro.subfn.addr of a cleanup function");
            Operand frame = resolve_known(c, args[0].value, i);
            c->map[i] = put_load(c, T_PTR, which ? put(c, make_inst(OP_PTRADD, T_I64, frame, op_imm(FRAME_DESTROY))) : frame);
            break;
        }
        case CC_NOOP:
            c->map[i] = op_global(c->noop_frame);
            break;
        case CC_BEGIN:
            put_begin(c);
            return;
        case CC_SAVE:
            for (u32 s = 0; s < c->suspends.count; s++) {
                if (c->suspends[s].save == i) mark_suspended(c, s);
            }
            return;
        case CC_SUSPEND: {
            u32 b = c->block_of[i], s = c->suspend_of[b];
            if (c->suspends[s].save == NONE) mark_suspended(c, s);
            put_phi_values(c, b, b, c->suspends[s].suspended, i);
            put_branch(c, c->suspends[s].suspended);
            *ended = true;
            return;
        }
        case CC_END:
            if (!coroutine) break;
            if (const_arg(c, i, 1)) {
                // An exception leaves the coroutine, which counts as done from now on ([dcl.fct.def.coroutine]).
                put_store(c, T_PTR, op_imm(0), frame_pointer(c));
                if (c->final != NONE) put_store(c, T_I32, op_imm(c->final), frame_address(c, c->index_at));
                if (is_clone(c) && leaves_by_funclet(c, i)) {
                    put_last(c, make_inst(OP_CLEANUPRET, T_VOID, resolve_known(c, words->funclet, i), NO_BLOCK));
                    *ended = true;
                    return;
                }
            } else if (is_clone(c)) {
                put_return(c);
                *ended = true;
                return;
            }
            return;
        case CC_LIFETIME:
            return;
        default:
            if (coroutine) return;  // (What makes a value: see resolve.)
            break;
    }
    if (call == CC_DONE || call == CC_PROMISE || call == CC_NOOP || call == CC_SUBFN_ADDR) {
        if (invoke) coro_fail(c, "an invoke of an llvm.coro call that cannot throw");
        if (coroutine && (c->value_flags[i] & VF_SPILL) && !(c->part == PART_RAMP && before_frame(c, i))) spill(c, i);
        return;
    }
    Str name = symbol_name(c->m, op_payload(words->callee));
    coro_fail(c, "a call of %.*s outside a coroutine", static_cast<int>(name.len), name.data);
}

void put_block(Coro* c, u32 b, Array<Operand*>* slots, Array<Operand>* operands) {
    open_block(c);
    c->new_block[b] = cur_block(c);
    c->to_spill.clear();
    u32 last = last_of(c, b);
    bool coroutine = c->part != PART_PLAIN;
    for (u32 i = c->blocks[b].first_inst; i <= last && !c->failed; i++) {
        const Inst& inst = c->insts[i];
        if (c->locs) {
            // (What has been written since instruction i - 1 was written for it.)
            inst_locs_fill(c->m, c->m->insts.count, c->loc);
            c->loc = c->locs[i];
        }
        if (inst.op == OP_PHI) {
            put_phi(c, i, b);
            continue;
        }
        bool pad = inst.op == OP_CATCHPAD || inst.op == OP_CLEANUPPAD || inst.op == OP_CATCHSWITCH;
        auto spill_phis = [&] {
            for (u32 v : c->to_spill) spill(c, v);
            c->to_spill.clear();
        };
        if (c->to_spill.count && inst.op == OP_CATCHSWITCH) coro_fail(c, "a value chosen at the start of an exception handler, used after a suspension");
        if (!pad) spill_phis();
        if (u8 call = coro_call(c, i); call && !(call == CC_LIFETIME && !coroutine)) {
            bool ended = false;
            put_coro_call(c, i, call, &ended);
            if (ended) return;
            continue;
        }
        u8 flags = coroutine ? c->value_flags[i] : u8{0};
        bool early = coroutine && !is_clone(c) && before_frame(c, i);
        if (inst.op == OP_ALLOCA && coroutine && (is_clone(c) || !(flags & (VF_STACK | VF_EARLY)))) continue;
        if (flags & VF_FIXED) continue;
        c->no_insert = pad;
        if (i == last && coroutine) {
            const Edges* edges = part_edges(c);
            for (u32 k = edges->first[b]; k < edges->first[b + 1]; k++) {
                bool again = false;
                for (u32 j = edges->first[b]; j < k; j++) again |= edges->to[j] == edges->to[k];
                if (!again) put_phi_values(c, b, b, edges->to[k], i);
            }
        }
        slots->clear();
        operands->clear();
        inst_operand_slots(c->m, c->extra, const_cast<Inst*>(&inst), slots);
        for (Operand* slot : *slots) operands->push(resolve(c, *slot, i));
        c->no_insert = false;
        bool after = inst.op == OP_INVOKE && (flags & VF_SPILL) && !early;
        c->map[i] = put_copy(c, i, operands->data, after);
        if (pad) spill_phis();
        if (after) {
            open_block(c);
            c->new_after[b] = cur_block(c);
        }
        if ((flags & VF_SPILL) && !early) spill(c, i);
        if (after) put_branch(c, call_words(c, i)->normal);
    }
}

// The start of a clone: a branch on the suspend point the frame says, and for each a block that has what the phis
// after it need.
void put_dispatch(Coro* c) {
    Module* m = c->m;
    open_block(c);
    for (u32 i = c->f.arg_count; i < c->f.inst_count; i++) {
        if (!(c->value_flags[i] & VF_CLONES)) continue;
        c->map[i] = put(c, c->insts[i]);
    }
    u32 count = 0;
    for (const Suspend& s : c->suspends) count += c->part != PART_RESUME || !s.final;
    if (!count) {
        put_last(c, make_inst(OP_UNREACHABLE, T_VOID, 0, 0));
        return;
    }
    Operand index = put_load(c, T_I32, frame_address(c, c->index_at));
    Inst choose = make_inst(OP_SWITCH, T_I32, index, m->extra.count - c->out.first_extra);
    m->extra.push(1);
    m->extra.push(count);
    u32 block = 2;
    for (u32 s = 0; s < c->suspends.count; s++) {
        if (c->part == PART_RESUME && c->suspends[s].final) continue;
        m->extra.push(op_imm(s));
        m->extra.push(block);
        c->landing[s] = block++;
    }
    put_last(c, choose);
    open_block(c);
    put_last(c, make_inst(OP_UNREACHABLE, T_VOID, 0, 0));
    for (u32 s = 0; s < c->suspends.count; s++) {
        if (!c->landing[s]) continue;
        open_block(c);
        u32 to = c->part == PART_RESUME ? c->suspends[s].resumed : c->suspends[s].destroyed;
        put_phi_values(c, c->suspends[s].block, c->f.block_count + s, to, NONE);
        put_branch(c, to);
    }
}

// The blocks the part reaches, each after those every way to it goes through.
void order_blocks(Coro* c, Array<u32>* order) {
    struct Visit {
        u32 block;
        u32 next;
    };
    const Edges* edges = part_edges(c);
    Array<Visit> stack = {};
    stack.init(c->scratch, 64);
    auto walk = [&](u32 start) {
        if (c->reached[start]) return;
        c->reached[start] = 1;
        stack.push(Visit{start, edges->first[start]});
        while (stack.count) {
            Visit* v = &stack.last();
            if (v->next == edges->first[v->block + 1]) {
                order->push(v->block);
                stack.pop();
                continue;
            }
            u32 to = edges->to[v->next++];
            if (c->reached[to]) continue;
            c->reached[to] = 1;
            stack.push(Visit{to, edges->first[to]});
        }
    };
    if (!is_clone(c)) walk(0);
    for (u32 s = 0; s < c->suspends.count && is_clone(c); s++) {
        if (c->part == PART_RESUME && c->suspends[s].final) continue;
        walk(c->part == PART_RESUME ? c->suspends[s].resumed : c->suspends[s].destroyed);
    }
    for (u32 i = 0; i < order->count / 2; i++) std::swap(order->data[i], order->data[order->count - 1 - i]);
}

void fill_in(Coro* c) {
    for (const PhiPair& pair : c->phi_pairs) {
        Operand value = pair.value;
        if (made_by(value) != NONE) {
            const EdgeValues& values = c->edge_of[pair.from];
            value = PENDING;
            for (u32 k = values.first; k < values.first + values.count && value == PENDING; k++) {
                if (c->edge_values[k].old == pair.value) value = c->edge_values[k].value;
            }
            if (value == PENDING) value = c->map[made_by(pair.value)];
            if (value == PENDING) coro_fail(c, "a phi of a value that is not made");
        }
        pair.at[0] = value;
        if (pair.from >= c->f.block_count) pair.at[1] = c->landing[pair.from - c->f.block_count];
        else if (pair.normal && c->new_after[pair.from]) pair.at[1] = c->new_after[pair.from];
        else pair.at[1] = c->new_block[pair.from];
    }
    for (const Patch& patch : c->patches) {
        *patch.at = patch.block ? c->new_block[patch.old] : c->map[made_by(patch.old)];
        if (*patch.at == (patch.block ? NONE : PENDING)) coro_fail(c, "a coroutine with %s used where it is not reached", patch.block ? "a block" : "a value");
    }
}

// Whether a constant of the module is the address of one of the function's blocks.
bool labels_taken(const Coro* c) {
    u32 symbol = c->f.symbol;
    for (const ConstAddr& a : c->m->addrs) {
        if ((a.block && a.symbol == symbol) || (a.minus_block && a.minus == symbol)) return true;
    }
    for (const RareReloc& r : c->m->rare_relocs) {
        if ((r.addr.block && r.addr.symbol == symbol) || (r.addr.minus_block && r.addr.minus == symbol)) return true;
    }
    return false;
}

// Writes one part after everything in the module's tables, and enters it as the function `symbol`.
void emit_part(Coro* c, Part part, u32 symbol) {
    Module* m = c->m;
    Temp temp = temp_begin(c->scratch);
    u32 n = c->f.inst_count, blocks = c->f.block_count;
    c->part = part;
    c->loc = 0;
    c->out = c->f;
    c->out.symbol = symbol;
    c->out.first_debug_var = m->debug_vars.count;
    c->out.first_inst = m->insts.count;
    c->out.first_block = m->blocks.count;
    c->out.first_extra = m->extra.count;
    c->map = push_array_zero<Operand>(c->scratch, n);
    c->cached = push_array<Operand>(c->scratch, n);
    c->cached_in = push_array_zero<u32>(c->scratch, n);
    c->reached = push_array_zero<u8>(c->scratch, blocks);
    c->new_block = push_array<u32>(c->scratch, blocks);
    memset(c->new_block, 0xFF, u64{blocks} * sizeof(u32));
    c->new_after = push_array_zero<u32>(c->scratch, blocks);
    c->landing = push_array_zero<u32>(c->scratch, u64{c->suspends.count} + 1);
    c->edge_of = push_array_zero<EdgeValues>(c->scratch, u64{blocks} + c->suspends.count);
    c->patches.init(c->scratch, 64);
    c->phi_pairs.init(c->scratch);
    c->edge_values.init(c->scratch);
    c->to_spill.init(c->scratch);
    c->slots.init(c->scratch, 32);
    c->block_slots.init(c->scratch, 32);
    Array<u32> order = {};
    order.init(c->scratch, blocks);
    Array<Operand*> slots = {};
    slots.init(c->scratch, 32);
    Array<Operand> operands = {};
    operands.init(c->scratch, 32);
    if (part == PART_PLAIN && labels_taken(c)) {
        // (Its blocks keep their numbers.)
        for (u32 b = 0; b < blocks; b++) order.push(b);
        memset(c->reached, 1, blocks);
    } else {
        order_blocks(c, &order);
    }
    if (is_clone(c)) {
        c->out.arg_count = 1;
        c->out.ret_attrs = 0;
        c->out.cconv = 0;
        put(c, make_inst(OP_ARG, T_PTR, 0, 0));
        put_dispatch(c);
    } else {
        for (u32 i = 0; i < c->f.arg_count; i++) c->map[i] = put(c, c->insts[i]);
    }
    for (u32 b : order) put_block(c, b, &slots, &operands);
    if (!c->failed) fill_in(c);
    if (c->locs) inst_locs_fill(m, m->insts.count, c->loc);
    c->out.inst_count = m->insts.count - c->out.first_inst;
    c->out.block_count = m->blocks.count - c->out.first_block;
    c->out.extra_count = m->extra.count - c->out.first_extra;
    c->out.coro_frame = part == PART_PLAIN ? 0 : frame_pointer(c);
    // Each variable is on the stack of this part or in the coroutine's frame. (Of one aligned to more than the
    // frame is, no place is known.)
    for (u32 i = 0; i < c->f.debug_var_count; i++) {
        DebugVar var = m->debug_vars.data[c->f.first_debug_var + i];
        u32 slot = var.slot;
        var.slot = made_by(c->map[slot]);
        if (part != PART_PLAIN && c->frame_at[slot]) {
            bool known = slot == c->promise || slot_align(c, &c->insts[slot]) <= FRAME_ALIGN;
            var.slot = known ? DEBUG_VAR_IN_CORO | c->frame_at[slot] : DEBUG_VAR_NO_SLOT;
        } else if (var.slot >= c->out.inst_count || m->insts.data[c->out.first_inst + var.slot].op != OP_ALLOCA) {
            var.slot = DEBUG_VAR_NO_SLOT;
        }
        m->debug_vars.push(var);
    }
    c->out.debug_var_count = m->debug_vars.count - c->out.first_debug_var;
    temp_end(temp);
}

// ---- symbols --------------------------------------------------------------------------------------

// A new symbol, named `name` and `suffix` (and a number, if the module has one of that name).
u32 add_symbol(Module* m, Arena* scratch, Str name, const char* suffix) {
    Temp temp = temp_begin(scratch);
    u64 room = name.len + strlen(suffix) + 16;
    char* text = push_array<char>(scratch, room);
    memcpy(text, name.data, name.len);
    StrId id = {};
    for (u32 number = 0;; number++) {
        int more = number ? snprintf(text + name.len, room - name.len, "%s.%u", suffix, number) : snprintf(text + name.len, room - name.len, "%s", suffix);
        id = strtab_intern(&m->strings, Str{text, name.len + static_cast<u64>(more)});
        if (id.value >= m->symbol_of_name.count || m->symbol_of_name.data[id.value] == 0) break;
    }
    temp_end(temp);
    if (id.value >= m->symbol_of_name.count) {
        u32 old = m->symbol_of_name.count;
        u32 grown = max_of(id.value + 1, old * 2);
        memset(m->symbol_of_name.push_n(grown - old), 0, u64{grown - old} * sizeof(u32));
    }
    Symbol s = {};
    s.name = id;
    s.linkage = L_INTERNAL;
    s.flags = SF_DEFINED | SF_DSO_LOCAL;
    u32 symbol = m->symbols.push(s);
    m->symbol_of_name.data[id.value] = symbol;
    return symbol;
}

// The frame of the coroutine that does nothing, and the function it names twice.
void make_noop_frame(Coro* c) {
    Module* m = c->m;
    u32 function = add_symbol(m, c->scratch, str_lit("__NoopCoro_ResumeDestroy"), "");
    TypeId members[2] = {T_VOID, T_PTR};
    Function f = {};
    f.symbol = function;
    f.first_inst = m->insts.count;
    f.first_block = m->blocks.count;
    f.first_extra = m->extra.count;
    f.inst_count = 2;
    f.block_count = f.arg_count = 1;
    m->insts.push(make_inst(OP_ARG, T_PTR, 0, 0));
    m->insts.push(make_inst(OP_RET, T_VOID, 0, 0));
    m->blocks.push(Block{1, 1});
    if (m->inst_locs.count) inst_locs_fill(m, m->insts.count, 0);
    Symbol* s = &m->symbols[function];
    s->kind = SYM_FUNCTION;
    s->type = type_function(m, members, 2, false);
    s->body = m->functions.push(f);

    c->noop_frame = add_symbol(m, c->scratch, str_lit("NoopCoro.Frame.Const"), "");
    members[0] = T_PTR;
    Variable v = {};
    v.symbol = c->noop_frame;
    v.first_reloc = m->relocs.count;
    v.reloc_count = 2;
    v.data = m->data.count;
    v.size = FRAME_HEADER;
    memset(m->data.push_n(FRAME_HEADER), 0, FRAME_HEADER);
    m->relocs.push(Reloc{FRAME_RESUME, function, 0});
    m->relocs.push(Reloc{FRAME_DESTROY, function, 0});
    s = &m->symbols[c->noop_frame];
    s->kind = SYM_VARIABLE;
    s->flags |= SF_CONSTANT;
    s->type = type_struct(m, members, 2, false);
    s->align_log2_plus1 = 4;
    s->body = m->variables.push(v);
}

// The attributes `attrs` without the word that asks LLVM to split the function. A group it names (#n) that has
// the word is written out.
u32 split_attrs(Coro* c, u32 attrs) {
    if (!attrs) return 0;
    Module* m = c->m;
    for (u32 k = 0; k < c->plain_attrs.count; k += 2) {
        if (c->plain_attrs[k] == attrs) return c->plain_attrs[k + 1];
    }
    constexpr Str word = str_lit("presplitcoroutine");
    auto find = [&](Str text) {
        for (u64 i = 0; i + word.len <= text.len; i++) {
            if (memcmp(text.data + i, word.data, word.len) == 0) return i;
        }
        return text.len;
    };
    Str text = strtab_get(&m->strings, m->fn_attrs[attrs].text);
    Array<char> out = {};
    out.init(c->scratch, 256);
    auto append = [&](Str piece) {
        u64 at = find(piece);
        out.append(piece.data, static_cast<u32>(at));
        if (at < piece.len) out.append(piece.data + at + word.len, static_cast<u32>(piece.len - at - word.len));
    };
    for (u64 i = 0; i < text.len;) {
        u64 end = i;
        while (end < text.len && text.data[end] != '#') end++;
        append(Str{text.data + i, end - i});
        if (end == text.len) break;
        u32 group = 0;
        for (i = end + 1; i < text.len && text.data[i] >= '0' && text.data[i] <= '9'; i++) group = group * 10 + static_cast<u32>(text.data[i] - '0');
        Str body = group < m->attr_groups.count ? m->attr_groups[group] : Str{};
        if (find(body) < body.len) append(body);
        else out.append(text.data + end, static_cast<u32>(i - end));
    }
    FnAttr plain = {strtab_intern(&m->strings, Str{out.data, out.count}), m->fn_attrs[attrs].flags};
    u32 made = m->fn_attrs.push(plain);
    c->plain_attrs.push(attrs);
    c->plain_attrs.push(made);
    return made;
}

// ---- a function, and the module -------------------------------------------------------------------

void lower_function(Coro* c, u32 index) {
    Module* m = c->m;
    Arena* scratch = c->scratch;
    c->f = m->functions[index];
    c->insts = m->insts.data + c->f.first_inst;
    c->locs = m->inst_locs.count ? m->inst_locs.data + c->f.first_inst : nullptr;
    c->blocks = m->blocks.data + c->f.first_block;
    c->extra = m->extra.data + c->f.first_extra;
    u32 blocks = c->f.block_count, n = c->f.inst_count;
    c->found.init(scratch, 64);
    c->suspends.init(scratch);
    c->block_of = push_array<u32>(scratch, n);
    c->suspend_of = push_array<u32>(scratch, blocks);
    c->clone_stop = push_array<u32>(scratch, blocks);
    c->value_flags = push_array_zero<u8>(scratch, n);
    scan_function(c);
    if (c->failed) return;
    if (c->id == NONE && c->begin == NONE) {
        find_edges(c, &c->ramp, false);
        emit_part(c, PART_PLAIN, c->f.symbol);
        if (!c->failed) m->functions[index] = c->out;
        return;
    }
    if (c->id == NONE || c->begin == NONE) {
        coro_fail(c, "a coroutine without llvm.coro.id or llvm.coro.begin");
        return;
    }
    if (labels_taken(c)) coro_fail(c, "a coroutine with a label whose address is taken");
    c->clone_tail = push_array_zero<u8>(scratch, blocks);
    c->block_flags = push_array_zero<u8>(scratch, blocks);
    c->root = push_array<u32>(scratch, n);
    c->frame_at = push_array_zero<u32>(scratch, n);
    c->live = push_array_zero<u64*>(scratch, u64{blocks} + 1);
    scan_suspends(c);
    if (c->failed) return;
    find_stops(c);
    find_edges(c, &c->ramp, false);
    find_edges(c, &c->clone, true);
    find_reached(c);
    if (!(c->block_flags[c->block_of[c->begin]] & BF_RAMP)) coro_fail(c, "a coroutine whose llvm.coro.begin is never reached");
    if (c->failed) return;
    place_variables(c);
    if (c->failed) return;
    find_spills(c);
    lay_out_frame(c);
    if (c->failed) return;

    static constexpr const char* suffixes[3] = {".resume", ".destroy", ".cleanup"};
    TypeId members[2] = {T_VOID, T_PTR};
    TypeId type = type_function(m, members, 2, false);
    u32 attrs = split_attrs(c, m->symbols[c->f.symbol].attrs);
    for (u32 k = 0; k < 3; k++) {
        Str name = push_str(scratch, symbol_name(m, c->f.symbol));
        c->clones[k] = add_symbol(m, scratch, name, suffixes[k]);
        Symbol* s = &m->symbols[c->clones[k]];
        const Symbol& whole = m->symbols[c->f.symbol];
        // (In the coroutine's COMDAT, if it is in one: only it names them.)
        s->kind = SYM_FUNCTION;
        s->type = type;
        s->comdat = whole.comdat;
        s->section = whole.section;
        s->attrs = attrs;
    }
    m->symbols[c->f.symbol].attrs = attrs;
    static constexpr Part parts[4] = {PART_RAMP, PART_RESUME, PART_DESTROY, PART_CLEANUP};
    for (Part part : parts) {
        emit_part(c, part, part == PART_RAMP ? c->f.symbol : c->clones[part - PART_RESUME]);
        if (c->failed) return;
        if (part == PART_RAMP) m->functions[index] = c->out;
        else m->symbols[c->out.symbol].body = m->functions.push(c->out);
    }
}

u8 coro_call_of_name(Str name) {
    constexpr Str prefix = str_lit("llvm.coro.");
    constexpr Str lifetime = str_lit("llvm.lifetime.");
    if (name.len > lifetime.len && memcmp(name.data, lifetime.data, lifetime.len) == 0) return CC_LIFETIME;
    if (name.len <= prefix.len || memcmp(name.data, prefix.data, prefix.len) != 0) return CC_NONE;
    Str rest = Str{name.data + prefix.len, name.len - prefix.len};
    for (const CoroName& known : CORO_NAMES) {
        if (str_eq(rest, known.name)) return known.call;
    }
    return CC_OTHER;
}

}  // namespace

bool coro_lower(Module* m, Arena* scratch, CoroError* error) {
    Temp temp = temp_begin(scratch);
    u8* calls = nullptr;
    bool any = false, noop = false;
    for (u32 i = 1; i < m->symbols.count; i++) {
        if (m->symbols.data[i].intrinsic == I_NOT) continue;
        u8 call = coro_call_of_name(symbol_name(m, i));
        if (!call) continue;
        if (!calls) calls = push_array_zero<u8>(scratch, m->symbols.count);
        calls[i] = call;
        any |= call != CC_LIFETIME;
        noop |= call == CC_NOOP;
    }
    if (!any) {
        temp_end(temp);
        return true;
    }
    Coro coro = {};
    Coro* c = &coro;
    c->m = m;
    c->scratch = scratch;
    c->error = error;
    c->calls = calls;
    c->plain_attrs.init(&m->misc);
    u32 function_count = m->functions.count, symbol_count = m->symbols.count;
    if (noop) make_noop_frame(c);
    for (u32 index = 1; index < function_count && !c->failed; index++) {
        const Function& f = m->functions.data[index];
        const u32* extra = function_extra(m, &f);
        bool calls_one = false;
        for (const Inst& inst : function_insts(m, &f)) {
            if (inst.op != OP_CALL && inst.op != OP_INVOKE) continue;
            Operand callee = reinterpret_cast<const CallWords*>(extra + inst.a)->callee;
            if (op_kind(callee) != OPK_GLOBAL || op_payload(callee) >= symbol_count) continue;
            u8 call = calls[op_payload(callee)];
            calls_one |= call && call != CC_LIFETIME;
        }
        if (!calls_one) continue;
        Temp function_temp = temp_begin(scratch);
        lower_function(c, index);
        temp_end(function_temp);
        if (c->failed) error->function = index;
    }
    temp_end(temp);
    return !c->failed;
}

}  // namespace uc::be
