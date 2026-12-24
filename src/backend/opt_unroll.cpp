// Short loops whose number of rounds is known are written out: one copy of the body for each round.
//
// opt_unroll runs before opt_turn and opt_rebuild, on code whose variables are still in memory. So a round leaves
// nothing behind in values, the counter is a stack slot, and there are no phis to repair but those where the loop is
// left. opt_rebuild then sees the counter's value in every copy, and folds what depends on it.
//
// The loop is one as `for` is written: the counter is set right before it, compared with a constant at the
// start of each round, and changed by a constant at the end. The test may be the first part of `a && b`.
// Other ways out of it stay as they are. Only loops with no loop in them are written out, so opt_unroll is
// called again to do the ones around those.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

constexpr u32 MOST_ROUNDS = 16;
constexpr u32 MOST_WRITTEN = 160;    // instructions of all copies together, as cost_of counts them
constexpr u32 MOST_COPIED = 20000;   // instructions in a function, every one counted

struct Rolled {
    u32 head, latch;       // the test, and the block that goes back to it
    u32 stay;              // where the test goes while there are rounds left
    u32 join;              // the second block of `a && b`, or OPT_NONE: phis and a branch on one of them
    u32 out;               // where the loop goes when no rounds are left
    u32 rounds;
    u32 first, count;      // its blocks: in Unroll::blocks, head and join first
    u32 size;              // their instructions
    u32 new_block, new_inst;  // where its copies start
};
struct Unroll {
    Opt* o;
    View in;
    Graph g;
    u8* slots;             // by instruction: SLOT_*
    Array<Rolled> loops;
    Array<u32> blocks;
    u32* loop_of;          // by block: the loop, plus one
    u32* index_of;         // by block: its place among the loop's
    u32* offset_of;        // by block: of its first instruction in a copy
    u32* block_of;         // by instruction
};
enum : u8 {
    SLOT_ALLOCA = 1,
    SLOT_KNOWN = 2,   // only loaded and stored
    SLOT_ROUND = 4,   // (not a slot) a value that depends on nothing but the round
};

const Inst* made_by(const View& in, Operand o) { return is_value(o) ? &in.insts[op_payload(o) - 1] : nullptr; }

void find_slots(Unroll* u) {
    Opt* o = u->o;
    const View& in = u->in;
    u->slots = push_array_zero<u8>(o->scratch, in.inst_count);
    for (u32 b : u->g.order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            u->block_of[i] = b;
            if (in.insts[i].op == OP_ALLOCA) u->slots[i] = SLOT_ALLOCA | SLOT_KNOWN;
        }
    }
    for (u32 b : u->g.order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = in.insts[i];
            const bool plain = !(inst.flags & (MEM_VOLATILE | MEM_ORDER));
            if (inst.op == OP_LOAD && plain) continue;
            if (inst.op == OP_CALL) {
                const Operand callee = call_words(in.extra, inst)->callee;
                if (op_kind(callee) == OPK_GLOBAL && o->m->symbols.data[op_payload(callee)].intrinsic == I_LIFETIME) continue;
            }
            o->slots.clear();
            inst_operand_slots(o->m, const_cast<u32*>(in.extra), const_cast<Inst*>(&inst), &o->slots);
            for (const Operand* slot : o->slots) {
                if (is_value(*slot) && !(inst.op == OP_STORE && plain && slot == &inst.b)) u->slots[op_payload(*slot) - 1] &= ~SLOT_KNOWN;
            }
        }
    }
}

bool is_slot(const Unroll* u, Operand o) { return is_value(o) && (u->slots[op_payload(o) - 1] & SLOT_ALLOCA); }

// The last store to the slot in the block, or null.
const Inst* last_store(const Unroll* u, u32 b, Operand slot) {
    const Block& block = u->in.blocks[b];
    for (u32 i = block.first_inst + block.inst_count; i-- > block.first_inst;) {
        if (u->in.insts[i].op == OP_STORE && u->in.insts[i].b == slot) return &u->in.insts[i];
    }
    return nullptr;
}

// How often the loop with its test in `head` goes around. 0: it is not known, or too often. `first`: what the test says first.
// `read_in`: the block that reads the counter to change it, which has to be in the loop.
u32 count_rounds(const Unroll* u, u32 head, u32 latch, u32 before, Operand* counter, u32* read_in, bool* first) {
    const Module* m = u->o->m;
    const View& in = u->in;
    const Inst* test = made_by(in, block_end(in, head).a);
    if (!test || test->op != OP_ICMP || m->types.data[test->type].kind != TY_INT || m->types.data[test->type].count > 64 || test->type == T_I1) return 0;
    const TypeId type = test->type;
    const Inst* load = made_by(in, test->a);
    i64 limit = 0, value = 0, step = 0;
    if (!load || load->op != OP_LOAD || load->type != type || u->block_of[op_payload(test->a) - 1] != head || !is_slot(u, load->a) ||
        !(u->slots[op_payload(load->a) - 1] & SLOT_KNOWN) || !int_value(m, test->b, type, &limit)) return 0;
    *counter = load->a;
    const Inst* start = last_store(u, before, load->a);
    const Inst* next = last_store(u, latch, load->a);
    if (!start || start->type != type || !int_value(m, start->a, type, &value) || !next || next->type != type) return 0;
    const Inst* sum = made_by(in, next->a);
    if (!sum || (sum->op != OP_ADD && sum->op != OP_SUB) || !int_value(m, sum->b, type, &step)) return 0;
    const Inst* old = made_by(in, sum->a);
    if (!old || old->op != OP_LOAD || old->type != type || old->a != load->a) return 0;
    *read_in = u->block_of[op_payload(sum->a) - 1];
    if (sum->op == OP_SUB) step = static_cast<i64>(0 - static_cast<u64>(step));
    const u32 unused = 64 - static_cast<u32>(m->types.data[type].count);
    *first = compare_ints(test->sub, value, limit);
    for (u32 n = 1; n <= MOST_ROUNDS; n++) {
        value = static_cast<i64>((static_cast<u64>(value) + static_cast<u64>(step)) << unused) >> unused;
        if (compare_ints(test->sub, value, limit) != *first) return n;
    }
    return 0;
}

// What an instruction of a loop costs in each copy: nothing if it folds there, or makes no code of its own.
u32 cost_of(Unroll* u, u32 i, Operand counter) {
    const Inst& inst = u->in.insts[i];
    switch (inst.op) {
        case OP_PHI: case OP_BR: return 0;
        case OP_LOAD:
            if (inst.a == counter) u->slots[i] |= SLOT_ROUND;
            return !is_slot(u, inst.a);
        case OP_STORE: return !is_slot(u, inst.b);
        case OP_CALL: return 1;
        default: break;
    }
    u->o->slots.clear();
    inst_operand_slots(u->o->m, const_cast<u32*>(u->in.extra), const_cast<Inst*>(&inst), &u->o->slots);
    bool folds = true;
    for (const Operand* slot : u->o->slots) folds &= !is_value(*slot) || (u->slots[op_payload(*slot) - 1] & SLOT_ROUND);
    if (folds) u->slots[i] |= SLOT_ROUND;
    return !folds && inst.op != OP_PTRADD && inst.op != OP_GEP && inst.op != OP_BITCAST && inst.op != OP_ZEXT && inst.op != OP_TRUNC && inst.op != OP_INSERTELEMENT;
}

// Adds the loop to `loops` if it can be written out.
void look_at_loop(Unroll* u, u32 head, u32 latch) {
    Opt* o = u->o;
    const View& in = u->in;
    const Graph& g = u->g;
    const u32 at = g.place[head];
    u32 before = OPT_NONE;
    for (u32 k = g.first_pred[at]; k < g.first_pred[at + 1]; k++) {
        const u32 from = g.order.data[g.preds[k]];
        if (from == latch) continue;
        if (before != OPT_NONE || g.preds[k] >= at) return;
        before = from;
    }
    if (before == OPT_NONE || u->loop_of[latch] || !dominates(&g, at, g.place[latch])) return;
    if (!u->slots) find_slots(u);
    Operand counter = 0;
    bool goes_on = false;
    u32 read_in = 0;
    Rolled loop = {};
    loop.head = head;
    loop.latch = latch;
    loop.rounds = count_rounds(u, head, latch, before, &counter, &read_in, &goes_on);
    if (!loop.rounds) return;
    const Inst& test = block_end(in, head);
    loop.stay = goes_on ? test.b : test.type;
    loop.out = goes_on ? test.type : test.b;
    loop.join = OPT_NONE;

    const u32 index = u->loops.count + 1;
    loop.first = u->blocks.count;
    auto enter = [&](u32 b) {
        if (u->loop_of[b] == index) return;
        u->loop_of[b] = index;
        u->blocks.push(b);
    };
    auto give_up = [&] {
        for (u32 k = loop.first; k < u->blocks.count; k++) u->loop_of[u->blocks.data[k]] = 0;
        u->blocks.truncate(loop.first);
    };
    enter(head);
    enter(latch);
    for (u32 k = loop.first + 1; k < u->blocks.count; k++) {
        const u32 b = g.place[u->blocks.data[k]];
        for (u32 p = g.first_pred[b]; p < g.first_pred[b + 1]; p++) {
            // (One of those is another loop inside.)
            const u32 from = g.order.data[g.preds[p]];
            if (g.preds[p] >= b || (u->loop_of[from] && u->loop_of[from] != index)) return give_up();
            enter(from);
        }
    }
    if (u->loop_of[loop.stay] != index || u->loop_of[read_in] != index || loop.stay == head || loop.out == head) return give_up();
    if (u->loop_of[loop.out] == index) {
        // Then it must be the join, which with nothing but the test gone false leaves the loop.
        loop.join = loop.out;
        const Block& block = in.blocks[loop.join];
        const Inst& end = block_end(in, loop.join);
        const Inst* decider = end.op == OP_CONDBR ? made_by(in, end.a) : nullptr;
        if (!decider || decider->op != OP_PHI || u->block_of[op_payload(end.a) - 1] != loop.join || g.first_pred[g.place[loop.join] + 1] - g.first_pred[g.place[loop.join]] < 2) return give_up();
        for (u32 i = 0; i + 1 < block.inst_count; i++) {
            if (in.insts[block.first_inst + i].op != OP_PHI) return give_up();
        }
        i64 value = 0;
        bool known = false;
        for (u32 e = 0; e < decider->b; e++) {
            if (in.extra[decider->a + 2 * e + 1] == head) known = int_value(o->m, in.extra[decider->a + 2 * e], T_I1, &value);
        }
        loop.out = value & 1 ? end.b : end.type;
        if (!known || u->loop_of[loop.out] == index || end.b == end.type) return give_up();
        for (u32 k = loop.first; k < u->blocks.count; k++) {
            if (u->blocks.data[k] != loop.join) continue;
            u->blocks.data[k] = u->blocks.data[loop.first + 1];
            u->blocks.data[loop.first + 1] = loop.join;
        }
    }
    loop.count = u->blocks.count - loop.first;

    u32 cost = 0;
    for (u32 k = 0; k < loop.count; k++) {
        const u32 b = u->blocks.data[loop.first + k];
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = in.insts[i];
            switch (inst.op) {
                case OP_PHI:
                    if (b == head) return give_up();
                    break;
                case OP_STORE:
                    if (inst.b == counter && (b != latch || &inst != last_store(u, latch, counter))) return give_up();
                    break;
                case OP_CALL: {
                    const Operand callee = call_words(in.extra, inst)->callee;
                    if (!(callee_flags(o, call_words(in.extra, inst)) & SYM_INTRINSIC)) return give_up();
                    if (o->m->symbols.data[op_payload(callee)].intrinsic != I_LIFETIME) break;
                    const CallArg* args = call_args(in.extra, inst);
                    for (u32 a = 0; a < call_words(in.extra, inst)->arg_count; a++) {
                        if (args[a].value == counter) return give_up();
                    }
                    continue;
                }
                case OP_ALLOCA: case OP_INVOKE: case OP_INDIRECTBR: case OP_CATCHSWITCH: case OP_CATCHPAD: case OP_CLEANUPPAD: case OP_CATCHRET: case OP_CLEANUPRET:
                    return give_up();
                default: break;
            }
            cost += cost_of(u, i, counter);
        }
        u->index_of[b] = k;
        u->offset_of[b] = loop.size;
        loop.size += block.inst_count;
    }
    if (cost * loop.rounds > MOST_WRITTEN) return give_up();
    u->loops.push(loop);
}

// Takes loops off the list whose values are used outside, other than by phis of the blocks they lead to.
bool check_uses(Unroll* u) {
    Opt* o = u->o;
    const View& in = u->in;
    for (u32 b : u->g.order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            if (in.insts[i].op == OP_PHI) {
                const u32* x = in.extra + in.insts[i].a;
                for (u32 e = 0; e < in.insts[i].b; e++) {
                    if (!is_value(x[2 * e]) || op_payload(x[2 * e]) - 1 < in.arg_count) continue;
                    const u32 home = u->block_of[op_payload(x[2 * e]) - 1];
                    if (home == OPT_NONE) continue;  // (made where control never comes, like the block it is given by)
                    const u32 made_in = u->loop_of[home];
                    if (made_in && made_in != u->loop_of[x[2 * e + 1]]) u->loops.data[made_in - 1].rounds = 0;
                }
                continue;
            }
            o->slots.clear();
            inst_operand_slots(o->m, const_cast<u32*>(in.extra), const_cast<Inst*>(&in.insts[i]), &o->slots);
            for (const Operand* slot : o->slots) {
                if (!is_value(*slot) || op_payload(*slot) - 1 < in.arg_count) continue;
                const u32 made_in = u->loop_of[u->block_of[op_payload(*slot) - 1]];
                if (made_in && made_in != u->loop_of[b]) u->loops.data[made_in - 1].rounds = 0;
            }
        }
    }
    bool any = false;
    u32 size = in.inst_count;
    for (Rolled& loop : u->loops) {
        if (loop.rounds && (size + loop.rounds * loop.size > MOST_COPIED || !opt_may(o, OPT_UNROLL))) loop.rounds = 0;
        size += loop.rounds * loop.size;
        any |= loop.rounds != 0;
        for (u32 k = 0; k < loop.count && !loop.rounds; k++) u->loop_of[u->blocks.data[loop.first + k]] = 0;
    }
    return any;
}

// Copy 0 is the loop where it was. The last one, number `rounds`, has only the test and the join.
u32 block_in(const Unroll* u, u32 copy, u32 b) {
    const u32 l = u->loop_of[b];
    if (!l || !copy) return b;
    const Rolled& loop = u->loops.data[l - 1];
    return loop.new_block + (copy - 1) * loop.count + u->index_of[b];
}
Operand value_in(const Unroll* u, u32 copy, Operand o) {
    if (!is_value(o) || !copy) return o;
    const u32 i = op_payload(o) - 1;
    if (i < u->in.arg_count) return o;
    const u32 b = u->block_of[i];
    if (b == OPT_NONE || !u->loop_of[b]) return o;
    const Rolled& loop = u->loops.data[u->loop_of[b] - 1];
    return op_value(loop.new_inst + (copy - 1) * loop.size + u->offset_of[b] + (i - u->in.blocks[b].first_inst) + 1);
}
// Whether the copy of `from`, a block of the loop, still goes to `to`.
bool goes_to(const Rolled& loop, u32 copy, u32 from, u32 to) {
    const bool last = copy == loop.rounds;
    if (from == loop.head) return to == (!last ? loop.stay : loop.join != OPT_NONE ? loop.join : loop.out);
    if (last) return from == loop.join && to == loop.out;
    return true;
}

// Writes the phi `i` of block `b`, in a copy of it, at the end of `extra`.
Inst write_phi(Unroll* u, Body* out, u32 i, u32 b, u32 copy) {
    const View& in = u->in;
    Inst phi = in.insts[i];
    const u32 first = out->extra.count;
    for (u32 e = 0; e < phi.b; e++) {
        const Operand value = in.extra[phi.a + 2 * e];
        const u32 from = in.extra[phi.a + 2 * e + 1];
        const u32 l = u->loop_of[from];
        if (!l) {
            out->extra.push(value);
            out->extra.push(from);
            continue;
        }
        // From the same loop it comes in the same copy; to a block outside it may come from every one.
        const Rolled& loop = u->loops.data[l - 1];
        const bool inside = u->loop_of[b] == l;
        for (u32 c = inside ? copy : 0; c <= (inside ? copy : loop.rounds); c++) {
            if (!goes_to(loop, c, from, b)) continue;
            out->extra.push(value_in(u, c, value));
            out->extra.push(block_in(u, c, from));
        }
    }
    phi.a = first;
    phi.b = (out->extra.count - first) / 2;
    return phi;
}

void write_copy(Unroll* u, Body* out, const Rolled& loop, u32 copy) {
    Opt* o = u->o;
    const View& in = u->in;
    const bool last = copy == loop.rounds;
    const u32 count = !last ? loop.count : loop.join != OPT_NONE ? 2 : 1;
    for (u32 k = 0; k < count; k++) {
        const u32 b = u->blocks.data[loop.first + k];
        const Block& block = in.blocks[b];
        body_open(out);
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const u32 loc = in.locs ? in.locs[i] : 0;
            if (in.insts[i].op == OP_PHI) {
                const Inst phi = write_phi(u, out, i, b, copy);
                body_put_for(out, phi, loc, i);
                continue;
            }
            if (i + 1 == block.first_inst + block.inst_count) {
                u32 to = OPT_NONE;
                if (b == loop.head) to = last && loop.join == OPT_NONE ? loop.out : block_in(u, copy, last ? loop.join : loop.stay);
                else if (last) to = loop.out;
                else if (b == loop.latch) to = block_in(u, copy + 1, loop.head);
                if (to != OPT_NONE) {
                    body_put_for(out, make_inst(OP_BR, T_VOID, to, 0), loc, i);
                    continue;
                }
            }
            const u32 at = body_copy(o, out, in, i, loc);
            Inst* inst = &out->insts.data[at];
            o->slots.clear();
            inst_operand_slots(o->m, out->extra.data, inst, &o->slots);
            for (Operand* slot : o->slots) *slot = value_in(u, copy, *slot);
            if (!op_is_terminator(inst->op)) continue;
            o->block_slots.clear();
            inst_successor_slots(out->extra.data, inst, &o->block_slots);
            for (u32* slot : o->block_slots) {
                if (u->loop_of[*slot] == u->loop_of[b]) *slot = block_in(u, copy, *slot);
            }
        }
        body_close(out);
    }
}

// ---- loops whose variables are values already ------------------------------------------------------
//
// The number of rounds may only be known once the function is rebuilt: a count that is an argument of a function that was
// copied in. By then the loop has phis, and its test is at its end. Copy 0 is the loop where it was, and there is
// one for every other round. Each has the phis of the loop's start, given what the round before leaves.

// The block value `o` is made in, if that is in a loop that is written out: the loop, plus one.
u32 loop_of_value(const Unroll* u, Operand o) {
    if (!is_value(o) || op_payload(o) - 1 < u->in.arg_count) return 0;
    const u32 home = u->block_of[op_payload(o) - 1];
    return home == OPT_NONE ? 0 : u->loop_of[home];
}
// What a user in `copy` of loop `l` (or outside any: 0) finds for `o`: that of the same round, or after the loop that of the last.
Operand used_in(const Unroll* u, u32 l, u32 copy, Operand o) {
    const u32 made_in = loop_of_value(u, o);
    if (!made_in) return o;
    return value_in(u, made_in == l ? copy : u->loops.data[made_in - 1].rounds - 1, o);
}

// How often a loop goes around whose block `latch` tests a counter and goes back to `head`. 0: it is not known, or too often.
u32 count_turns(const Unroll* u, u32 head, u32 latch, u32* counter) {
    const Module* m = u->o->m;
    const View& in = u->in;
    const Inst& end = block_end(in, latch);
    const Inst* test = made_by(in, end.a);
    i64 limit = 0, value = 0, step = 0;
    if (!test || test->op != OP_ICMP || !is_value(test->a) || m->types.data[test->type].kind != TY_INT || width_of(m, test->type) > 64 || test->type == T_I1 ||
        !int_value(m, test->b, test->type, &limit)) return 0;
    const TypeId type = test->type;
    // The test is of the counter, or of what it is in the next round.
    const Inst* sum = made_by(in, test->a);
    u32 phi = op_payload(test->a) - 1;
    const bool next = sum->op == OP_ADD;
    if (next) {
        if (!is_value(sum->a)) return 0;
        phi = op_payload(sum->a) - 1;
    }
    if (in.insts[phi].op != OP_PHI || u->block_of[phi] != head) return 0;
    const u32* x = in.extra + in.insts[phi].a;
    Operand start = 0, left = 0;
    for (u32 e = 0; e < in.insts[phi].b; e++) {
        Operand* o = x[2 * e + 1] == latch ? &left : &start;
        if (*o && *o != x[2 * e]) return 0;
        *o = x[2 * e];
    }
    if (!is_value(left) || !start || !int_value(m, start, type, &value)) return 0;
    if (next && left != test->a) return 0;
    sum = made_by(in, left);
    if (sum->op != OP_ADD || sum->a != op_value(phi + 1) || !int_value(m, sum->b, type, &step)) return 0;
    *counter = phi;
    const bool stay = end.b == head;
    const u32 unused = 64 - width_of(m, type);
    for (u32 n = 1; n <= MOST_ROUNDS; n++) {
        const i64 more = static_cast<i64>((static_cast<u64>(value) + static_cast<u64>(step)) << unused) >> unused;
        if (compare_ints(test->sub, next ? more : value, limit) != stay) return n;
        value = more;
    }
    return 0;
}

void look_at_turned(Unroll* u, u32 head, u32 latch) {
    Opt* o = u->o;
    const View& in = u->in;
    const Graph& g = u->g;
    const u32 at = g.place[head];
    if (u->loop_of[latch] || u->loop_of[head] || !dominates(&g, at, g.place[latch])) return;
    for (u32 k = g.first_pred[at]; k < g.first_pred[at + 1]; k++) {
        if (g.preds[k] >= at && g.order.data[g.preds[k]] != latch) return;
    }
    u32 counter = 0;
    Rolled loop = {};
    loop.head = head;
    loop.latch = latch;
    loop.join = OPT_NONE;
    loop.rounds = count_turns(u, head, latch, &counter);
    if (!loop.rounds) return;
    const Inst& test = block_end(in, latch);
    loop.stay = head;
    loop.out = test.b == head ? test.type : test.b;

    const u32 index = u->loops.count + 1;
    loop.first = u->blocks.count;
    auto enter = [&](u32 b) {
        if (u->loop_of[b] == index) return;
        u->loop_of[b] = index;
        u->blocks.push(b);
    };
    auto give_up = [&] {
        for (u32 k = loop.first; k < u->blocks.count; k++) u->loop_of[u->blocks.data[k]] = 0;
        u->blocks.truncate(loop.first);
    };
    enter(head);
    enter(latch);
    for (u32 k = loop.first + 1; k < u->blocks.count; k++) {
        const u32 b = g.place[u->blocks.data[k]];
        for (u32 p = g.first_pred[b]; p < g.first_pred[b + 1]; p++) {
            const u32 from = g.order.data[g.preds[p]];
            if (g.preds[p] >= b || (u->loop_of[from] && u->loop_of[from] != index)) return give_up();
            enter(from);
        }
    }
    loop.count = u->blocks.count - loop.first;
    u32 cost = 0;
    for (u32 k = 0; k < loop.count; k++) {
        const u32 b = u->blocks.data[loop.first + k];
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = in.insts[i];
            switch (inst.op) {
                case OP_CALL:
                    if (!(callee_flags(o, call_words(in.extra, inst)) & SYM_INTRINSIC)) return give_up();
                    break;
                case OP_ALLOCA: case OP_INVOKE: case OP_INDIRECTBR: case OP_CATCHSWITCH: case OP_CATCHPAD: case OP_CLEANUPPAD: case OP_CATCHRET: case OP_CLEANUPRET:
                    return give_up();
                default: break;
            }
            // (What depends on nothing but the round folds in each copy.)
            bool folds = i == counter;
            if (inst.op != OP_PHI && inst.op != OP_LOAD && inst.op != OP_STORE && inst.op != OP_CALL) {
                o->slots.clear();
                inst_operand_slots(o->m, const_cast<u32*>(in.extra), const_cast<Inst*>(&inst), &o->slots);
                folds = true;
                for (const Operand* slot : o->slots) folds &= !is_value(*slot) || (u->slots[op_payload(*slot) - 1] & SLOT_ROUND);
            }
            if (folds) u->slots[i] |= SLOT_ROUND;
            cost += !folds && inst.op != OP_PHI && inst.op != OP_PTRADD && inst.op != OP_GEP && inst.op != OP_BITCAST && inst.op != OP_ZEXT && inst.op != OP_TRUNC;
        }
        u->index_of[b] = k;
        u->offset_of[b] = loop.size;
        loop.size += block.inst_count;
    }
    if (cost * loop.rounds > MOST_WRITTEN) return give_up();
    u->loops.push(loop);
}

// Takes loops off the list that are left from several places and whose values are used after them, other than by phis of the blocks they lead to.
bool check_turned(Unroll* u) {
    Opt* o = u->o;
    const View& in = u->in;
    const u32 loops = u->loops.count;
    u8* several = push_array_zero<u8>(o->scratch, u64{loops} + 1);
    for (const Rolled& loop : u->loops) {
        const u32 l = u->loop_of[loop.head];
        for (u32 k = 0; k < loop.count; k++) {
            const u32 b = u->blocks.data[loop.first + k], at = u->g.place[b];
            for (u32 s = u->g.first_succ[at]; s < u->g.first_succ[at + 1]; s++) several[l] |= b != loop.latch && u->loop_of[u->g.order.data[u->g.succs[s]]] != l;
            several[l] |= in.insts[in.blocks[b].first_inst + in.blocks[b].inst_count - 1].op == OP_RET;
        }
    }
    auto used = [&](Operand v, u32 l) {
        const u32 made_in = loop_of_value(u, v);
        if (made_in && made_in != l && several[made_in]) u->loops.data[made_in - 1].rounds = 0;
    };
    for (u32 b : u->g.order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            if (in.insts[i].op == OP_PHI) {
                const u32* x = in.extra + in.insts[i].a;
                for (u32 e = 0; e < in.insts[i].b; e++) used(x[2 * e], u->loop_of[x[2 * e + 1]]);
                continue;
            }
            o->slots.clear();
            inst_operand_slots(o->m, const_cast<u32*>(in.extra), const_cast<Inst*>(&in.insts[i]), &o->slots);
            for (const Operand* slot : o->slots) used(*slot, u->loop_of[b]);
        }
    }
    bool any = false;
    u32 size = in.inst_count;
    for (Rolled& loop : u->loops) {
        if (loop.rounds && (size + loop.rounds * loop.size > MOST_COPIED || !opt_may(o, OPT_UNROLL))) loop.rounds = 0;
        size += loop.rounds * loop.size;
        any |= loop.rounds != 0;
        for (u32 k = 0; k < loop.count && !loop.rounds; k++) u->loop_of[u->blocks.data[loop.first + k]] = 0;
    }
    return any;
}

// As write_phi.
Inst write_turned_phi(Unroll* u, Body* out, u32 i, u32 b, u32 copy) {
    const View& in = u->in;
    Inst phi = in.insts[i];
    const u32 first = out->extra.count, here = u->loop_of[b];
    for (u32 e = 0; e < phi.b; e++) {
        const Operand value = in.extra[phi.a + 2 * e];
        const u32 from = in.extra[phi.a + 2 * e + 1], l = u->loop_of[from];
        auto put = [&](u32 c) {
            out->extra.push(used_in(u, l, c, value));
            out->extra.push(block_in(u, c, from));
        };
        if (!l) {
            // (Into the loop: in its first round.)
            if (!here || !copy) put(0);
            continue;
        }
        const Rolled& loop = u->loops.data[l - 1];
        if (here == l) {
            if (b != loop.head) put(copy);
            else if (copy) put(copy - 1);
        } else if (from == loop.latch) {
            if (here && copy) continue;
            put(loop.rounds - 1);
        } else {
            for (u32 c = 0; c < loop.rounds && !(here && copy); c++) put(c);
        }
    }
    phi.a = first;
    phi.b = (out->extra.count - first) / 2;
    return phi;
}

void write_turned_copy(Unroll* u, Body* out, u32 l, u32 copy) {
    Opt* o = u->o;
    const View& in = u->in;
    const Rolled& loop = u->loops.data[l - 1];
    for (u32 k = 0; k < loop.count; k++) {
        const u32 b = u->blocks.data[loop.first + k];
        const Block& block = in.blocks[b];
        body_open(out);
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const u32 loc = in.locs ? in.locs[i] : 0;
            if (in.insts[i].op == OP_PHI) {
                body_put_for(out, write_turned_phi(u, out, i, b, copy), loc, i);
                continue;
            }
            if (b == loop.latch && i + 1 == block.first_inst + block.inst_count) {
                body_put_for(out, make_inst(OP_BR, T_VOID, copy + 1 < loop.rounds ? block_in(u, copy + 1, loop.head) : loop.out, 0), loc, i);
                continue;
            }
            const u32 at = body_copy(o, out, in, i, loc);
            Inst* inst = &out->insts.data[at];
            o->slots.clear();
            inst_operand_slots(o->m, out->extra.data, inst, &o->slots);
            for (Operand* slot : o->slots) *slot = used_in(u, l, copy, *slot);
            if (!op_is_terminator(inst->op)) continue;
            o->block_slots.clear();
            inst_successor_slots(out->extra.data, inst, &o->block_slots);
            for (u32* slot : o->block_slots) {
                if (u->loop_of[*slot] == l) *slot = block_in(u, copy, *slot);
            }
        }
        body_close(out);
    }
}

}  // namespace

bool opt_unroll(Opt* o, const View& in, Body* out) {
    if (!opt_on(o, OPT_UNROLL)) return false;
    // (Most functions have no such loop, and are done here.)
    bool any = false;
    for (u32 b = 0; b < in.block_count && !any; b++) {
        const Inst& end = block_end(in, b);
        if (end.op != OP_BR || end.a == b) continue;
        const Inst& test = block_end(in, end.a);
        const Inst* compare = test.op == OP_CONDBR && test.b != test.type ? made_by(in, test.a) : nullptr;
        any = compare && compare->op == OP_ICMP && !is_value(compare->b) && in.insts[in.blocks[end.a].first_inst].op != OP_PHI;
    }
    if (!any) return false;

    Unroll unroll = {};
    Unroll* u = &unroll;
    u->o = o;
    u->in = in;
    read_graph(o, in, &u->g);
    u->loops.init(o->scratch, 8);
    u->blocks.init(o->scratch, 64);
    u->loop_of = push_array_zero<u32>(o->scratch, in.block_count);
    u->index_of = push_array<u32>(o->scratch, in.block_count);
    u->offset_of = push_array<u32>(o->scratch, in.block_count);
    u->block_of = push_array<u32>(o->scratch, in.inst_count);
    memset(u->block_of, 0xFF, u64{in.inst_count} * 4);
    const Graph& g = u->g;
    for (u32 b = 0; b < g.n; b++) {
        const u32 block = g.order.data[b];
        const Inst& end = block_end(in, block);
        if (end.op != OP_BR || g.place[end.a] >= b || u->loop_of[end.a]) continue;
        const Inst& test = block_end(in, end.a);
        if (test.op == OP_CONDBR && test.b != test.type) look_at_loop(u, end.a, block);
    }
    if (!u->loops.count || !check_uses(u)) return false;

    // What is there keeps its numbers, and the copies come after it.
    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.inst_count; i++) body_copy(o, out, in, i, in.locs ? in.locs[i] : 0);
    out->blocks.append(in.blocks, in.block_count);
    u32 blocks = in.block_count, insts = in.inst_count;
    for (Rolled& loop : u->loops) {
        if (!loop.rounds) continue;
        const u32 last_blocks = loop.join != OPT_NONE ? 2 : 1;
        loop.new_block = blocks;
        loop.new_inst = insts;
        blocks += (loop.rounds - 1) * loop.count + last_blocks;
        insts += (loop.rounds - 1) * loop.size + in.blocks[loop.head].inst_count + (last_blocks == 2 ? in.blocks[loop.join].inst_count : 0);
    }
    for (u32 b : g.order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; in.insts[i].op == OP_PHI; i++) {
            const u32* x = in.extra + in.insts[i].a;
            bool changes = false;
            for (u32 e = 0; e < in.insts[i].b; e++) changes |= u->loop_of[x[2 * e + 1]] != 0;
            if (changes) out->insts.data[i] = write_phi(u, out, i, b, 0);
        }
    }
    for (const Rolled& loop : u->loops) {
        if (!loop.rounds) continue;
        const Block& head = in.blocks[loop.head];
        const Block& latch = in.blocks[loop.latch];
        out->insts.data[head.first_inst + head.inst_count - 1] = make_inst(OP_BR, T_VOID, loop.stay, 0);
        out->insts.data[latch.first_inst + latch.inst_count - 1].a = block_in(u, 1, loop.head);
        for (u32 copy = 1; copy <= loop.rounds; copy++) write_copy(u, out, loop, copy);
    }
    UC_CHECK(out->insts.count == insts && out->blocks.count == blocks);
    carry_over(o, in, out, nullptr, nullptr);
    return true;
}

bool opt_unroll_turned(Opt* o, const View& in, Body* out) {
    if (!opt_on(o, OPT_UNROLL)) return false;
    // (As above: most functions are done here.)
    auto back_to = [&](u32 b) {
        const Inst& end = block_end(in, b);
        const Inst* test = end.op == OP_CONDBR && end.b != end.type ? made_by(in, end.a) : nullptr;
        if (!test || test->op != OP_ICMP || !is_value(test->a) || is_value(test->b)) return OPT_NONE;
        const u32 made = op_payload(test->a) - 1;
        const Inst* x = &in.insts[made];
        if (x->op == OP_ADD && is_value(x->a)) x = made_by(in, x->a);
        if (x->op != OP_PHI) return OPT_NONE;
        const u32 at = static_cast<u32>(x - in.insts);
        const auto in_block = [&](u32 to) { return at >= in.blocks[to].first_inst && at < in.blocks[to].first_inst + in.blocks[to].inst_count; };
        return in_block(end.type) ? end.type : in_block(end.b) ? end.b : OPT_NONE;
    };
    bool any = false;
    for (u32 b = 0; b < in.block_count && !any; b++) any = back_to(b) != OPT_NONE;
    if (!any) return false;

    Unroll unroll = {};
    Unroll* u = &unroll;
    u->o = o;
    u->in = in;
    read_graph(o, in, &u->g);
    u->loops.init(o->scratch, 8);
    u->blocks.init(o->scratch, 64);
    u->loop_of = push_array_zero<u32>(o->scratch, in.block_count);
    u->index_of = push_array<u32>(o->scratch, in.block_count);
    u->offset_of = push_array<u32>(o->scratch, in.block_count);
    u->block_of = push_array<u32>(o->scratch, in.inst_count);
    u->slots = push_array_zero<u8>(o->scratch, in.inst_count);
    memset(u->block_of, 0xFF, u64{in.inst_count} * 4);
    const Graph& g = u->g;
    for (u32 b : g.order) {
        for (u32 k = 0; k < in.blocks[b].inst_count; k++) u->block_of[in.blocks[b].first_inst + k] = b;
    }
    for (u32 b = 0; b < g.n; b++) {
        const u32 block = g.order.data[b], head = back_to(block);
        if (head != OPT_NONE && g.place[head] <= b) look_at_turned(u, head, block);
    }
    if (!u->loops.count || !check_turned(u)) return false;

    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.inst_count; i++) body_copy(o, out, in, i, in.locs ? in.locs[i] : 0);
    out->blocks.append(in.blocks, in.block_count);
    u32 blocks = in.block_count, insts = in.inst_count;
    for (Rolled& loop : u->loops) {
        if (!loop.rounds) continue;
        loop.new_block = blocks;
        loop.new_inst = insts;
        blocks += (loop.rounds - 1) * loop.count;
        insts += (loop.rounds - 1) * loop.size;
    }
    for (u32 b : g.order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            if (in.insts[i].op == OP_PHI) {
                const u32* x = in.extra + in.insts[i].a;
                bool changes = false;
                for (u32 e = 0; e < in.insts[i].b; e++) changes |= u->loop_of[x[2 * e + 1]] || loop_of_value(u, x[2 * e]);
                if (changes) out->insts.data[i] = write_turned_phi(u, out, i, b, 0);
                continue;
            }
            o->slots.clear();
            inst_operand_slots(o->m, out->extra.data, &out->insts.data[i], &o->slots);
            for (Operand* slot : o->slots) *slot = used_in(u, u->loop_of[b], 0, *slot);
        }
    }
    for (u32 k = 0; k < u->loops.count; k++) {
        const Rolled& loop = u->loops.data[k];
        if (!loop.rounds) continue;
        const Block& latch = in.blocks[loop.latch];
        out->insts.data[latch.first_inst + latch.inst_count - 1] = make_inst(OP_BR, T_VOID, loop.rounds > 1 ? block_in(u, 1, loop.head) : loop.out, 0);
        for (u32 copy = 1; copy < loop.rounds; copy++) write_turned_copy(u, out, k + 1, copy);
    }
    UC_CHECK(out->insts.count == insts && out->blocks.count == blocks);
    carry_over(o, in, out, nullptr, nullptr);
    return true;
}

}  // namespace uc::be
