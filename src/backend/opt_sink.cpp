// A value that only some ways need is computed on those.
//
// Code is written with what it works on at the top: "Index = Num - 1; if (!Ptr) return; ...". Computed there, a value is
// computed for nothing on the ways that do not use it, and on the others it has a register, or a place in the frame, until it
// is used. Here it moves down to the first use, if all uses are behind one block; never into a loop, which would do it each time round.
//
// What it is made from is kept longer instead. So a value made from two others moves only when one of them is wanted down
// there anyway. A load moves only over what does not write memory.
//
// In a loop, the step of what it counts with goes behind the last use of the count before it.
//
// An address a constant distance from another is worked out in each block that needs it, if the other is there anyway
// ("&Array.Num" next to "Array"): that is one instruction, as it would be to fetch it from where it was kept. And what a branch asks is
// asked again where something else wants the answer as a number.
//
// opt_hoist moves the other way, and opt_rebuild makes one of what is computed on two ways, so this comes after them.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

constexpr u32 MOST_USES = 16;       // of a value that is looked at
constexpr u32 MOST_PLACES = 4;      // an address is worked out in, besides where it was
constexpr u32 MOST_LOAD_BLOCKS = 4;  // that a load moves down, one the only way to the next

// What is written before an instruction: a value that moved there, or another of one that stays.
struct Written {
    u32 inst;
    u32 next;   // the one to write after it, plus one
    u32 place;  // where it is
    u32 other;  // of one that stays: the one before it in the list of these, plus one
    Operand value;  // in `out`
};
struct Sink {
    Opt* o;
    View in;
    Graph g;
    u32* block_of;     // by instruction: the place of its block, or OPT_NONE
    u32* first_use;    // by instruction, and one more: its entries in `uses`
    u32* uses;         // the instructions that use it
    u32* loop_of;      // by place: the header of the innermost loop it is in, or OPT_NONE
    u32* before;       // by instruction: the one it is written before now, or OPT_NONE for where it is
    u32* now_in;       // by instruction: the place it runs in now
    u32* first_write;  // by instruction, and one more: how many before it may write memory
    u32* first_at;     // by instruction: of `written`, the first before it, plus one
    u32* others;       // by instruction that stays: the last of `written` that is one more of it, plus one
    Array<Written> written;
    u8* pad;           // by place: a handler or a clean-up starts there, before which nothing may be
};

bool may_write(const Sink* s, const Inst& inst) {
    if (inst.op == OP_LOAD) return (inst.flags & (MEM_VOLATILE | MEM_ORDER)) != 0;
    if (is_call(inst)) return !(callee_flags(s->o, call_words(s->in.extra, inst)) & SYM_NOMEM);
    return inst.op == OP_STORE || inst.op == OP_FENCE || inst.op == OP_CMPXCHG || inst.op == OP_ATOMICRMW || inst.op == OP_VA_ARG || op_is_pad(inst.op) ||
           (op_is_terminator(inst.op) && inst.op != OP_BR && inst.op != OP_CONDBR && inst.op != OP_SWITCH);
}

// (Also the intrinsic that only names a variable of the thread: finding that takes three loads.)
bool can_move(const Sink* s, const Inst& inst) {
    if (is_call(inst)) {
        const CallWords* call = call_words(s->in.extra, inst);
        return (callee_flags(s->o, call) & SYM_INTRINSIC) && s->o->m->symbols.data[op_payload(call->callee)].intrinsic == I_THREAD_VARIABLE;
    }
    if (inst.op == OP_LOAD) return !(inst.flags & (MEM_VOLATILE | MEM_ORDER));
    if (inst.op == OP_UDIV || inst.op == OP_SDIV || inst.op == OP_UREM || inst.op == OP_SREM) return false;  // (a remainder goes with its quotient)
    return (inst.op >= OP_ADD && inst.op <= OP_BITCAST) || inst.op == OP_PTRADD || inst.op == OP_GEP || inst.op == OP_SELECT;
}

void find_uses(Sink* s, Body* b) {
    Opt* o = s->o;
    const u32 n = s->in.inst_count;
    s->first_use = push_array_zero<u32>(o->scratch, u64{n} + 2);
    for (u32 pass = 0; pass < 2; pass++) {
        for (u32 i = s->in.arg_count; i < n; i++) {
            if (s->block_of[i] == OPT_NONE) continue;
            o->slots.clear();
            inst_operand_slots(o->m, b->extra.data, &b->insts.data[i], &o->slots);
            for (const Operand* slot : o->slots) {
                if (!is_value(*slot)) continue;
                const u32 made = op_payload(*slot) - 1;
                if (pass) s->uses[s->first_use[made + 1]++] = i;
                else s->first_use[made + 2]++;
            }
        }
        if (pass) break;
        for (u32 i = 0; i <= n; i++) s->first_use[i + 1] += s->first_use[i];
        s->uses = push_array<u32>(o->scratch, u64{s->first_use[n + 1]} + 1);
    }
}

void find_loops(Sink* s) {
    const Graph& g = s->g;
    s->loop_of = push_array<u32>(s->o->scratch, g.n);
    memset(s->loop_of, 0xFF, u64{g.n} * 4);
    u32* seen = push_array_zero<u32>(s->o->scratch, g.n);
    Array<u32> work = {};
    work.init(s->o->scratch, 32);
    for (u32 header = g.n; --header > 0;) {
        auto enter = [&](u32 b) {
            if (seen[b] == header) return;
            seen[b] = header;
            if (s->loop_of[b] == OPT_NONE) s->loop_of[b] = header;
            if (b != header) work.push(b);
        };
        for (u32 k = g.first_pred[header]; k < g.first_pred[header + 1]; k++) {
            if (!dominates(&g, header, g.preds[k])) continue;
            enter(header);
            enter(g.preds[k]);
        }
        while (work.count) {
            const u32 b = work.pop();
            for (u32 k = g.first_pred[b]; k < g.first_pred[b + 1]; k++) enter(g.preds[k]);
        }
    }
}

// The place instruction `i` uses its operand `value` in: for a phi, the end of the way that brings it. OPT_NONE: not looked at.
u32 used_in(const Sink* s, u32 i, Operand value) {
    const Inst& inst = s->in.insts[i];
    if (inst.op != OP_PHI) return s->now_in[i];
    u32 in = OPT_NONE;
    for (u32 k = 0; k < inst.b; k++) {
        if (s->in.extra[inst.a + 2 * k] != value) continue;
        const u32 from = s->g.place[s->in.extra[inst.a + 2 * k + 1]];
        if (in != OPT_NONE && in != from) return OPT_NONE;
        in = from;
    }
    return in;
}

// Whether value `made` is used from place `to` on by something else than `i`.
bool is_wanted(const Sink* s, u32 made, u32 i, u32 to) {
    const u32 first = s->first_use[made], end = min_of(s->first_use[made + 1], first + MOST_USES);
    for (u32 k = first; k < end; k++) {
        if (s->uses[k] != i && s->in.insts[s->uses[k]].op != OP_PHI && dominates(&s->g, to, s->now_in[s->uses[k]])) return true;
    }
    return false;
}

// Whether the operands of `inst` make it no dearer to keep them than to keep it: at most one that nothing else wants from place `to` on.
bool keeps_no_more(const Sink* s, u32 i, u32 to) {
    Opt* o = s->o;
    Inst inst = s->in.insts[i];
    u32 only_here = 0;
    o->slots.clear();
    inst_operand_slots(o->m, const_cast<u32*>(s->in.extra), &inst, &o->slots);
    for (const Operand* slot : o->slots) {
        if (!is_value(*slot)) continue;
        const u32 made = op_payload(*slot) - 1;
        if (s->in.insts[made].op == OP_ALLOCA) continue;  // (an address in the frame)
        only_here += !is_wanted(s, made, i, to);
    }
    return only_here <= 1;
}

// Whether nothing may write memory from instruction `i` to the start of place `to`, which only one way leads to.
bool nothing_written(const Sink* s, u32 i, u32 to) {
    const u32 home = s->block_of[i];
    for (u32 steps = 0; steps < MOST_LOAD_BLOCKS && to != home; steps++) {
        if (s->g.first_pred[to + 1] - s->g.first_pred[to] != 1) return false;
        to = s->g.preds[s->g.first_pred[to]];
        const Block& block = s->in.blocks[s->g.order.data[to]];
        const u32 from = to == home ? i + 1 : block.first_inst;
        if (s->first_write[block.first_inst + block.inst_count] != s->first_write[from]) return false;
    }
    return to == home;
}

// The instruction of place `to` that what `i` makes has to be written before: the first there that uses it.
u32 first_user(const Sink* s, u32 i, u32 to) {
    const Block& block = s->in.blocks[s->g.order.data[to]];
    u32 at = block.first_inst + block.inst_count - 1;
    for (u32 k = s->first_use[i]; k < s->first_use[i + 1]; k++) {
        const u32 use = s->uses[k];
        if (s->in.insts[use].op != OP_PHI && s->now_in[use] == to) at = min_of(at, s->before[use] == OPT_NONE ? use : s->before[use]);
    }
    return at;
}
// (What was written last uses none that come after it, so this goes first.)
u32 write_before(Sink* s, u32 at, u32 i, u32 place) {
    const u32 k = s->written.push(Written{i, s->first_at[at], place, 0, 0});
    s->first_at[at] = k + 1;
    return k;
}

// Whether `i` is a comparison that the jump right after it depends on, and that something further on wants as a number. For the jump
// it is in the flags. To have the number as well takes two instructions there, on all ways.
bool is_asked_at_once(const Sink* s, u32 i) {
    const Block& block = s->in.blocks[s->g.order.data[s->block_of[i]]];
    if (s->in.insts[i].op != OP_ICMP || s->o->m->types.data[s->in.insts[i].type].kind == TY_VECTOR) return false;
    u32 at_home = 0;
    for (u32 k = s->first_use[i]; k < s->first_use[i + 1]; k++) {
        if (s->block_of[s->uses[k]] != s->block_of[i]) continue;
        if (s->uses[k] != block.first_inst + block.inst_count - 1) return false;
        at_home++;
    }
    return at_home == 1 && s->in.insts[block.first_inst + block.inst_count - 1].op == OP_CONDBR;
}

// In all blocks that use it: an address a constant distance from another that is wanted there, or a comparison whose answer is in the
// flags where it is.
void write_in_each(Sink* s, u32 i) {
    const Inst& inst = s->in.insts[i];
    i64 by = 0;
    const bool asked = is_asked_at_once(s, i);
    if (!asked && (inst.op != OP_PTRADD || !is_value(inst.a) || !int_value(s->o->m, inst.b, inst.type, &by) || by < INT32_MIN || by > INT32_MAX)) return;
    const u32 home = s->block_of[i], base = asked ? 0 : op_payload(inst.a) - 1, first = s->first_use[i], end = s->first_use[i + 1];
    if (end - first > MOST_USES || (!asked && s->in.insts[base].op == OP_ALLOCA)) return;
    u32 places[MOST_PLACES] = {};
    u32 count = 0;
    for (u32 k = first; k < end; k++) {
        const u32 use = s->uses[k], place = s->now_in[use];
        if (s->in.insts[use].op == OP_PHI) return;
        u32 at = 0;
        while (at < count && places[at] != place) at++;
        if (place == home || at < count) continue;
        if (count == MOST_PLACES || (s->loop_of[place] != OPT_NONE && !dominates(&s->g, s->loop_of[place], home)) || s->pad[place] || (!asked && !is_wanted(s, base, i, place))) return;
        places[count++] = place;
    }
    if (!count || !opt_may(s->o, OPT_SINK)) return;
    for (u32 k = 0; k < count; k++) {
        const u32 w = write_before(s, first_user(s, i, places[k]), i, places[k]);
        s->written.data[w].other = s->others[i];
        s->others[i] = w + 1;
    }
}

// What a loop computes in each round from what it has anyway, and only the code after it wants ("return Index" of a counter that is
// wider than the index): in each block after the loop that uses it, or that brings it to a phi.
bool leaves_loop(Sink* s, u32 i) {
    const Inst& inst = s->in.insts[i];
    const u32 home = s->block_of[i], loop = s->loop_of[home], first = s->first_use[i], end = s->first_use[i + 1];
    if ((inst.op != OP_TRUNC && inst.op != OP_SEXT && inst.op != OP_ZEXT) || loop == OPT_NONE || first == end || end - first > MOST_USES || !is_value(inst.a)) return false;
    u32 places[MOST_PLACES] = {};
    u32 count = 0;
    for (u32 k = first; k < end; k++) {
        const u32 place = used_in(s, s->uses[k], op_value(i + 1));
        if (place == OPT_NONE || s->pad[place]) return false;
        u32 at = 0;
        while (at < count && places[at] != place) at++;
        if (at < count) continue;
        // (Not in it, nor in one that is in it: a loop around it starts with a block that all ways here go through.)
        if (count == MOST_PLACES || (s->loop_of[place] != OPT_NONE && (s->loop_of[place] == loop || !dominates(&s->g, s->loop_of[place], loop)))) return false;
        places[count++] = place;
    }
    // (Something else in the loop has to want what it is made from, or that would be kept instead.)
    bool wanted = false;
    const u32 from = op_payload(inst.a) - 1;
    for (u32 k = s->first_use[from]; k < s->first_use[from + 1] && !wanted; k++) {
        const u32 use = s->uses[k];
        wanted = use != i && s->block_of[use] != OPT_NONE && s->loop_of[s->block_of[use]] == loop;
    }
    if (!wanted || !opt_may(s->o, OPT_SINK)) return false;
    for (u32 k = 0; k < count; k++) {
        const u32 w = write_before(s, first_user(s, i, places[k]), i, places[k]);
        s->written.data[w].other = s->others[i];
        s->others[i] = w + 1;
    }
    return true;
}

// Whether `i` now goes where only some of the ways lead.
bool moves_down(Sink* s, u32 i) {
    const Inst& inst = s->in.insts[i];
    const u32 home = s->block_of[i], first = s->first_use[i], end = s->first_use[i + 1];
    const Graph& g = s->g;
    if (!can_move(s, inst) || first == end || end - first > MOST_USES) return false;
    u32 to = OPT_NONE;
    for (u32 k = first; k < end; k++) {
        u32 b = used_in(s, s->uses[k], op_value(i + 1));
        if (b == OPT_NONE) return false;
        if (to == OPT_NONE) to = b;
        while (!dominates(&g, to, b)) to = g.idom[to];
        if (to == home) return false;
    }
    // (Not into a loop, nor to where the code of a handler or a clean-up is.)
    u32 lowest = to;
    for (u32 b = to; b != home; b = g.idom[b]) {
        if (s->pad[b]) lowest = g.idom[b];
    }
    to = lowest;
    while (to != home && s->loop_of[to] != OPT_NONE && !dominates(&g, s->loop_of[to], home)) to = g.idom[s->loop_of[to]];
    if (to == home || !keeps_no_more(s, i, to) || (inst.op == OP_LOAD && !nothing_written(s, i, to))) return false;
    const u32 at = first_user(s, i, to);
    if (inst.op == OP_LOAD && s->first_write[at] != s->first_write[s->in.blocks[g.order.data[to]].first_inst]) return false;
    if (!opt_may(s->o, OPT_SINK)) return false;
    s->before[i] = at;
    s->now_in[i] = to;
    write_before(s, at, i, to);
    return true;
}

// "n != 1" of a counter that then goes down by one is "n - 1 != 0": one of the two is enough, and the step says itself whether it made a
// zero. True if a test was changed, so that `first_use` has to be found again. Where the step comes after the test, the test moves
// behind it, which only a branch at the end of the block may use. (`before` says so.)
bool test_steps(Sink* s, Body* b) {
    bool any = false;
    for (u32 i = s->in.arg_count; i < s->in.inst_count; i++) {
        Inst* test = &b->insts.data[i];
        i64 by = 0, with = 0;
        if (test->op != OP_ICMP || (test->sub != P_EQ && test->sub != P_NE) || s->block_of[i] == OPT_NONE || !is_value(test->a) || !int_bits(s->o->m, test->type) ||
            int_bits(s->o->m, test->type) > 64 || !int_value(s->o->m, test->b, test->type, &with)) continue;
        const u32 phi = op_payload(test->a) - 1, home = s->block_of[i];
        if (s->in.insts[phi].op != OP_PHI) continue;
        const Block& block = s->in.blocks[s->g.order.data[home]];
        for (u32 k = s->first_use[phi]; k < s->first_use[phi + 1]; k++) {
            const u32 step = s->uses[k];
            const Inst& sum = s->in.insts[step];
            if (s->block_of[step] != home || sum.op != OP_ADD || sum.a != test->a || !int_value(s->o->m, sum.b, sum.type, &by)) continue;
            bool goes_round = false;
            for (u32 n = s->first_use[step]; n < s->first_use[step + 1]; n++) goes_round |= s->uses[n] == phi;
            const u32 last = block.first_inst + block.inst_count - 1;
            if (!goes_round || (step > i && (s->first_use[i + 1] - s->first_use[i] != 1 || s->uses[s->first_use[i]] != last)) || !opt_may(s->o, OPT_SINK)) break;
            test->a = op_value(step + 1);
            test->b = int_operand(s->o->m, test->type, static_cast<i64>(static_cast<u64>(with) + static_cast<u64>(by)));
            // (The step may be cut off where it was not before anything asked about it.)
            b->insts.data[step].flags = 0;
            if (step > i) {
                s->before[i] = last;
                write_before(s, last, i, home);
            }
            any = true;
            break;
        }
    }
    return any;
}

// The step of a loop's counter or pointer goes behind the last use of the one it steps from: "x = *p++" has the step first, and then
// both are wanted at once, which takes two registers and a move at the end of each round.
bool steps_late(Sink* s, u32 i) {
    const Inst& inst = s->in.insts[i];
    const u32 home = s->block_of[i];
    i64 by = 0;
    if ((inst.op != OP_ADD && inst.op != OP_PTRADD) || !is_value(inst.a) || !int_value(s->o->m, inst.b, inst.type, &by)) return false;
    const u32 from = op_payload(inst.a) - 1, end = s->in.blocks[s->g.order.data[home]].first_inst + s->in.blocks[s->g.order.data[home]].inst_count;
    if (s->in.insts[from].op != OP_PHI) return false;
    u32 last = 0;
    for (u32 k = s->first_use[from]; k < s->first_use[from + 1]; k++) {
        const u32 use = s->uses[k];
        if (s->block_of[use] == home && s->in.insts[use].op != OP_PHI) last = max_of(last, use);
    }
    if (last <= i || last + 1 >= end) return false;
    bool goes_round = false;
    for (u32 k = s->first_use[i]; k < s->first_use[i + 1]; k++) {
        const u32 use = s->uses[k];
        if (s->in.insts[use].op == OP_PHI) goes_round |= use == from;
        else if (s->block_of[use] == home && (s->before[use] == OPT_NONE ? use : s->before[use]) <= last) return false;
    }
    if (!goes_round || !opt_may(s->o, OPT_SINK)) return false;
    s->before[i] = last + 1;
    write_before(s, last + 1, i, home);
    return true;
}

// A variable that is one value from its one note on is that from where the value is made now.
void note_again(const View& in, Body* out, const Operand* moved, u32 var_count, Arena* scratch) {
    if (!in.notes.count) return;
    u32* times = push_array_zero<u32>(scratch, var_count);
    for (const DebugNote& note : in.notes) times[note.var]++;
    for (const DebugNote& note : in.notes) {
        if (times[note.var] != 1 || (note.flags & NOTE_JOIN) || !is_value(note.value) || !moved[op_payload(note.value) - 1]) continue;
        DebugNote again = note;
        again.value = moved[op_payload(note.value) - 1];
        again.at = op_payload(again.value);  // (the instruction after it)
        u32 at = out->notes.count;
        out->notes.push(again);
        for (; at && out->notes.data[at - 1].at > again.at; at--) out->notes.data[at] = out->notes.data[at - 1];
        out->notes.data[at] = again;
    }
}

}  // namespace

bool opt_sink(Opt* o, Body* b, Body* out) {
    if (!opt_on(o, OPT_SINK) || b->blocks.count < 2) return false;
    Sink sink = {};
    Sink* s = &sink;
    s->o = o;
    s->in = body_view(b, o);
    const View& in = s->in;
    read_graph(o, in, &s->g);
    const Graph& g = s->g;
    s->block_of = push_array<u32>(o->scratch, in.inst_count);
    s->before = push_array<u32>(o->scratch, in.inst_count);
    memset(s->block_of, 0xFF, u64{in.inst_count} * 4);
    memset(s->before, 0xFF, u64{in.inst_count} * 4);
    s->pad = push_array_zero<u8>(o->scratch, g.n);
    s->first_write = push_array_zero<u32>(o->scratch, u64{in.inst_count} + 1);
    for (u32 i = in.arg_count; i < in.inst_count; i++) s->first_write[i + 1] = s->first_write[i] + may_write(s, in.insts[i]);
    for (u32 p = 0; p < g.n; p++) {
        const Block& block = in.blocks[g.order.data[p]];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            s->block_of[i] = p;
            if (op_is_pad(in.insts[i].op)) s->pad[p] = 1;
        }
    }
    s->now_in = push_array<u32>(o->scratch, in.inst_count);
    memcpy(s->now_in, s->block_of, u64{in.inst_count} * 4);
    s->first_at = push_array_zero<u32>(o->scratch, in.inst_count);
    s->others = push_array_zero<u32>(o->scratch, in.inst_count);
    s->written.init(o->scratch, 32);
    find_uses(s, b);
    const bool tests = test_steps(s, b);
    if (tests) find_uses(s, b);
    find_loops(s);
    // What uses a value comes before it, so that all that makes a value can go where it goes.
    for (u32 p = g.n; p-- > 0;) {
        const Block& block = in.blocks[g.order.data[p]];
        for (u32 i = block.first_inst + block.inst_count; i-- > block.first_inst;) {
            if (s->before[i] != OPT_NONE) continue;  // (a test that has moved)
            if (!moves_down(s, i) && !steps_late(s, i) && !leaves_loop(s, i)) write_in_each(s, i);
        }
    }
    if (!s->written.count) return false;  // (a test that was changed in place is changed)

    // The code again. (`map` is for what is outside the code: there a value that moved is not known until it is made.)
    Operand* map = push_array_zero<Operand>(o->scratch, in.inst_count);
    Operand* moved = push_array_zero<Operand>(o->scratch, in.inst_count);
    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) {
        body_put(out, in.insts[i], 0);
        map[i] = op_value(i + 1);
    }
    for (u32 k = 0; k < in.block_count; k++) {
        body_open(out);
        const Block& block = in.blocks[k];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            for (u32 next = s->first_at[i]; next; next = s->written.data[next - 1].next) {
                Written* w = &s->written.data[next - 1];
                const u32 copy = body_copy(o, out, in, w->inst, in.locs ? in.locs[w->inst] : 0);
                if (out->from.arena) out->from.data[copy] = 0;
                w->value = op_value(copy + 1);
                if (s->before[w->inst] != OPT_NONE) moved[w->inst] = w->value;
            }
            if (s->before[i] != OPT_NONE) continue;
            map[i] = op_value(body_copy(o, out, in, i, in.locs ? in.locs[i] : 0) + 1);
        }
        body_close(out);
    }
    for (u32 at = 0; at < out->blocks.count; at++) {
        const Block& block = out->blocks.data[at];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            o->slots.clear();
            inst_operand_slots(o->m, out->extra.data, &out->insts.data[i], &o->slots);
            const bool phi = out->insts.data[i].op == OP_PHI;
            for (Operand* slot : o->slots) {
                if (!is_value(*slot)) continue;
                const u32 made = op_payload(*slot) - 1;
                *slot = moved[made] ? moved[made] : map[made];
                // (A phi uses it at the end of the way that brings it, which is the word after it.)
                const u32 place = g.place[phi ? slot[1] : at];
                for (u32 k = s->others[made]; k; k = s->written.data[k - 1].other) {
                    if (s->written.data[k - 1].place == place) *slot = s->written.data[k - 1].value;
                }
            }
        }
    }
    carry_over(o, in, out, map, nullptr);
    note_again(in, out, moved, o->vars.count, o->scratch);
    return true;
}

}  // namespace uc::be
