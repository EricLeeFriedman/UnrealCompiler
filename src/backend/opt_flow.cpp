// Where control goes: loops that test at their end, and blocks that only decide what was decided before.
//
// opt_turn runs before opt_rebuild, on code whose variables are still in memory. A loop that tests at its
// start, as while and for are written, gets a copy of the test at its end, so a round makes one jump and
// not two, and what is before the loop's first block runs once. There is nothing to repair because the
// values of such a test are used only in it; one with phis is left alone.
//
// opt_jumps runs after it and changes the body in place.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

constexpr u32 MOST_TURNED = 16;  // instructions of a test that is copied

struct Turn {
    Opt* o;
    View in;
    u32* place;        // by block: in reverse postorder, or OPT_NONE
    u32* first_pred;   // by block
    u32* preds;        // blocks
    u32* seen;         // by block: the last loop it was found in
    u32* test_of;      // by block that ends with a jump back: the block it goes to plus one, when that is copied
};

void find_preds(Turn* t, const Array<u32>& order) {
    Opt* o = t->o;
    const View& in = t->in;
    t->first_pred = push_array_zero<u32>(o->scratch, u64{in.block_count} + 2);
    for (u32 pass = 0; pass < 2; pass++) {
        for (u32 b : order) {
            o->block_slots.clear();
            inst_successor_slots(const_cast<u32*>(in.extra), const_cast<Inst*>(&block_end(in, b)), &o->block_slots);
            for (u32* slot : o->block_slots) {
                if (pass) t->preds[t->first_pred[*slot + 1]++] = b;
                else t->first_pred[*slot + 2]++;
            }
        }
        if (pass) break;
        for (u32 b = 0; b < in.block_count; b++) t->first_pred[b + 2] += t->first_pred[b + 1];
        t->preds = push_array<u32>(o->scratch, u64{t->first_pred[in.block_count + 1]} + 1);
    }
}

// Whether a block may stand twice: small, and nothing in it that must be there once or that another block uses.
bool may_copy(const Turn* t, u32 b, const u8* used_elsewhere) {
    const Block& block = t->in.blocks[b];
    if (block.inst_count > MOST_TURNED || block_end(t->in, b).op != OP_CONDBR) return false;
    for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
        const Inst& inst = t->in.insts[i];
        if (used_elsewhere[i]) return false;
        switch (inst.op) {
            case OP_PHI: case OP_ALLOCA: case OP_ATOMICRMW: case OP_CMPXCHG: return false;
            case OP_CALL:
                if (!(callee_flags(t->o, call_words(t->in.extra, inst)) & SYM_INTRINSIC)) return false;
                break;
            default: break;
        }
    }
    return true;
}

// Whether one way out of the block at the head of a loop stays in the loop, and one leaves it.
bool is_test(Turn* t, u32 head, u32 mark, Array<u32>* work) {
    work->clear();
    t->seen[head] = mark;
    for (u32 k = t->first_pred[head]; k < t->first_pred[head + 1]; k++) {
        u32 from = t->preds[k];
        if (t->place[from] < t->place[head] || t->seen[from] == mark) continue;
        t->seen[from] = mark;
        work->push(from);
    }
    while (work->count) {
        u32 b = work->pop();
        for (u32 k = t->first_pred[b]; k < t->first_pred[b + 1]; k++) {
            u32 from = t->preds[k];
            // (Entered elsewhere than at its head, it is no loop to turn.)
            if (t->place[from] < t->place[head]) return false;
            if (t->seen[from] == mark) continue;
            t->seen[from] = mark;
            work->push(from);
        }
    }
    const Inst& end = block_end(t->in, head);
    return (t->seen[end.b] == mark) != (t->seen[end.type] == mark);
}

}  // namespace

bool opt_turn(Opt* o, const View& in, Body* out) {
    if (!opt_on(o, OPT_TURN)) return false;
    Turn turn = {};
    Turn* t = &turn;
    t->o = o;
    t->in = in;
    Array<u32> order = {};
    order.init(o->scratch, in.block_count);
    order_blocks(o, in, &order);
    t->place = push_array<u32>(o->scratch, in.block_count);
    memset(t->place, 0xFF, u64{in.block_count} * 4);
    for (u32 k = 0; k < order.count; k++) t->place[order.data[k]] = k;
    bool any = false;
    for (u32 b : order) {
        const Inst& end = block_end(in, b);
        any |= end.op == OP_BR && t->place[end.a] <= t->place[b] && block_end(in, end.a).op == OP_CONDBR && end.a != b;
    }
    if (!any) return false;

    find_preds(t, order);
    u32* block_of = push_array<u32>(o->scratch, in.inst_count);
    memset(block_of, 0xFF, u64{in.inst_count} * 4);
    for (u32 b : order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) block_of[i] = b;
    }
    u8* used_elsewhere = push_array_zero<u8>(o->scratch, in.inst_count);
    for (u32 b : order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            o->slots.clear();
            inst_operand_slots(o->m, const_cast<u32*>(in.extra), const_cast<Inst*>(&in.insts[i]), &o->slots);
            for (const Operand* slot : o->slots) {
                if (is_value(*slot) && (block_of[op_payload(*slot) - 1] != b || in.insts[i].op == OP_PHI)) used_elsewhere[op_payload(*slot) - 1] = 1;
            }
        }
    }
    t->seen = push_array_zero<u32>(o->scratch, in.block_count);
    t->test_of = push_array_zero<u32>(o->scratch, in.block_count);
    Array<u32> work = {};
    work.init(o->scratch, 32);
    u32 mark = 0;
    any = false;
    for (u32 head : order) {
        bool back = false;
        for (u32 k = t->first_pred[head]; k < t->first_pred[head + 1]; k++) {
            back |= t->place[t->preds[k]] >= t->place[head] && t->preds[k] != head && block_end(in, t->preds[k]).op == OP_BR;
        }
        if (!back || !may_copy(t, head, used_elsewhere) || !is_test(t, head, ++mark, &work) || !opt_may(o, OPT_TURN)) continue;
        for (u32 k = t->first_pred[head]; k < t->first_pred[head + 1]; k++) {
            u32 from = t->preds[k];
            if (t->place[from] >= t->place[head] && block_end(in, from).op == OP_BR) t->test_of[from] = head + 1;
        }
        any = true;
    }
    if (!any) return false;

    // Blocks keep their numbers. The new number of each instruction is known before any is written. (Of two loops
    // where one's test jumps back to the other's, neither copy has copies in it: a test ends with two ways to go.)
    body_init(out, o->scratch, in);
    Operand* map = push_array_zero<Operand>(o->scratch, in.inst_count);
    u32 next = in.arg_count;
    for (u32 i = 0; i < in.arg_count; i++) map[i] = op_value(i + 1);
    for (u32 b = 0; b < in.block_count; b++) {
        if (t->place[b] == OPT_NONE) {
            next++;  // (it stays as a block that ends at once)
            continue;
        }
        const Block& block = in.blocks[b];
        for (u32 i = 0; i < block.inst_count; i++) map[block.first_inst + i] = op_value(next + i + 1);
        next += block.inst_count;
        if (t->test_of[b]) next += in.blocks[t->test_of[b] - 1].inst_count - 1;
    }
    for (u32 i = 0; i < in.arg_count; i++) body_put(out, in.insts[i], 0);
    for (u32 b = 0; b < in.block_count; b++) {
        body_open(out);
        if (t->place[b] == OPT_NONE) {
            body_put(out, make_inst(OP_UNREACHABLE, T_VOID, 0, 0), 0);
            body_close(out);
            continue;
        }
        const Block& block = in.blocks[b];
        const u32 test = t->test_of[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count - (test ? 1 : 0); i++) {
            const Inst& inst = in.insts[i];
            const u32 loc = in.locs ? in.locs[i] : 0;
            if (inst.op != OP_PHI) {
                const u32 at = body_copy(o, out, in, i, loc);
                o->slots.clear();
                inst_operand_slots(o->m, out->extra.data, &out->insts.data[at], &o->slots);
                for (Operand* slot : o->slots) {
                    if (is_value(*slot)) *slot = map[op_payload(*slot) - 1];
                }
                continue;
            }
            // What comes from a test comes from each of its copies as well.
            const u32 first = out->extra.count;
            for (u32 e = 0; e < inst.b; e++) {
                const Operand value = in.extra[inst.a + 2 * e];
                const u32 from = in.extra[inst.a + 2 * e + 1];
                if (t->place[from] == OPT_NONE) continue;
                const Operand now = is_value(value) ? map[op_payload(value) - 1] : value;
                out->extra.push(now);
                out->extra.push(from);
                for (u32 k = t->first_pred[from]; k < t->first_pred[from + 1]; k++) {
                    if (t->test_of[t->preds[k]] != from + 1) continue;
                    out->extra.push(now);
                    out->extra.push(t->preds[k]);
                }
            }
            body_put_for(out, make_inst(OP_PHI, inst.type, first, (out->extra.count - first) / 2), loc, i);
        }
        if (test) {
            body_pass(out, block.first_inst + block.inst_count - 1);
            const Block& copied = in.blocks[test - 1];
            const u32 shift = out->insts.count;
            for (u32 i = copied.first_inst; i < copied.first_inst + copied.inst_count; i++) {
                const u32 at = body_copy(o, out, in, i, in.locs ? in.locs[i] : 0);
                o->slots.clear();
                inst_operand_slots(o->m, out->extra.data, &out->insts.data[at], &o->slots);
                for (Operand* slot : o->slots) {
                    if (!is_value(*slot)) continue;
                    const u32 v = op_payload(*slot) - 1;
                    *slot = v >= copied.first_inst && v < copied.first_inst + copied.inst_count ? op_value(shift + v - copied.first_inst + 1) : map[v];
                }
            }
        }
        body_close(out);
    }
    UC_CHECK(out->insts.count == next);
    carry_over(o, in, out, map, nullptr);
    return true;
}

// ---- jumps ----------------------------------------------------------------------------------------

namespace {

struct Jumps {
    Opt* o;
    Body* b;
    u32* uses;   // by instruction
    u8* changed; // by instruction, when there are notes: it has another value now
};

Operand resolved(const Opt* o, Operand v) {
    while (is_value(v) && o->replaced[op_payload(v) - 1]) v = o->replaced[op_payload(v) - 1];
    return v;
}

Inst* end_of(Body* b, u32 block) {
    const Block& at = b->blocks.data[block];
    return &b->insts.data[at.first_inst + at.inst_count - 1];
}

u32 count_phis(const Body* b, u32 block) {
    const Block& at = b->blocks.data[block];
    u32 n = 0;
    while (b->insts.data[at.first_inst + n].op == OP_PHI) n++;
    return n;
}

// The entry of a phi for block `from`, or OPT_NONE.
u32 entry_from(const Body* b, const Inst& phi, u32 from) {
    for (u32 e = 0; e < phi.b; e++) {
        if (b->extra.data[phi.a + 2 * e + 1] == from) return e;
    }
    return OPT_NONE;
}

// How many ways the end of block `from` goes to `to`.
u32 count_edges(Jumps* j, u32 from, u32 to) {
    j->o->block_slots.clear();
    inst_successor_slots(j->b->extra.data, end_of(j->b, from), &j->o->block_slots);
    u32 n = 0;
    for (const u32* slot : j->o->block_slots) n += *slot == to;
    return n;
}

// The phi that `block` decides on, or OPT_NONE. It has nothing but phis and a branch on one of them, and only the phis of the
// blocks it goes to use them too. Or it goes on to one block like that, which decides on what this phi is given.
u32 decides_on(Jumps* j, u32 block, u32 phis) {
    Body* b = j->b;
    const u32 first = b->blocks.data[block].first_inst;
    const Inst& end = *end_of(b, block);
    if ((end.op != OP_CONDBR && end.op != OP_BR) || b->blocks.data[block].inst_count != phis + 1) return OPT_NONE;
    const bool branch = end.op == OP_CONDBR;
    const u32 ways[] = {branch ? end.b : end.a, branch ? end.type : OPT_NONE};
    if (ways[0] == ways[1] || ways[0] == block || ways[1] == block) return OPT_NONE;
    Operand condition = branch ? resolved(j->o, end.a) : 0;
    if (!branch) {
        const Inst& next = *end_of(b, end.a);
        const u32 next_phis = count_phis(b, end.a), next_first = b->blocks.data[end.a].first_inst;
        if (next.op != OP_CONDBR || b->blocks.data[end.a].inst_count != next_phis + 1) return OPT_NONE;
        const Operand decider = resolved(j->o, next.a);
        if (!is_value(decider) || op_payload(decider) - 1 < next_first || op_payload(decider) - 1 >= next_first + next_phis) return OPT_NONE;
        const Inst& phi = b->insts.data[op_payload(decider) - 1];
        const u32 e = entry_from(b, phi, block);
        condition = e == OPT_NONE ? 0 : resolved(j->o, b->extra.data[phi.a + 2 * e]);
    }
    if (!is_value(condition) || op_payload(condition) - 1 < first || op_payload(condition) - 1 >= first + phis) return OPT_NONE;
    u32 known = branch, total = 0;  // the branch's own use
    for (u32 to : ways) {
        if (to == OPT_NONE) continue;
        for (u32 i = b->blocks.data[to].first_inst; b->insts.data[i].op == OP_PHI; i++) {
            if (j->o->replaced[i]) continue;
            const u32 e = entry_from(b, b->insts.data[i], block);
            const Operand v = e == OPT_NONE ? 0 : resolved(j->o, b->extra.data[b->insts.data[i].a + 2 * e]);
            known += is_value(v) && op_payload(v) - 1 >= first && op_payload(v) - 1 < first + phis;
        }
    }
    for (u32 k = 0; k < phis; k++) {
        if (j->o->replaced[first + k]) return OPT_NONE;
        total += j->uses[first + k];
    }
    return known == total ? op_payload(condition) - 1 : OPT_NONE;
}

// The one block that still comes to `block`, if it does nothing else at its end, decides itself.
void decide_before(Jumps* j, u32 block, u32 phis) {
    Body* b = j->b;
    Opt* o = j->o;
    const u32 first = b->blocks.data[block].first_inst;
    const Inst end = *end_of(b, block);
    if (end.op != OP_CONDBR || b->insts.data[first].b != 1) return;
    const u32 from = b->extra.data[b->insts.data[first].a + 1];
    if (from == block || end_of(b, from)->op != OP_BR) return;
    for (u32 k = 0; k < phis; k++) {
        const Operand given = resolved(o, b->extra.data[b->insts.data[first + k].a]);
        if (given == op_value(first + k + 1)) return;
        o->replaced[first + k] = given;
    }
    const u32 ways[] = {end.b, end.type};
    for (u32 to : ways) {
        forget_notes(o, b, block, to);
        for (u32 i = b->blocks.data[to].first_inst; b->insts.data[i].op == OP_PHI; i++) {
            const Inst& phi = b->insts.data[i];
            b->extra.data[phi.a + 2 * entry_from(b, phi, block) + 1] = from;
        }
    }
    *end_of(b, from) = end;
}

// A block that comes to `block` with what it decides on known goes where that leads at once.
void go_past(Jumps* j, u32 block, u32 phis, u32 decider) {
    Body* b = j->b;
    Opt* o = j->o;
    const u32 first = b->blocks.data[block].first_inst;
    for (u32 e = 0; e < b->insts.data[decider].b;) {
        i64 value = 0;
        const u32 from = b->extra.data[b->insts.data[decider].a + 2 * e + 1];
        const Operand given = resolved(o, b->extra.data[b->insts.data[decider].a + 2 * e]);
        const Inst& end = *end_of(b, block);
        const bool is_known = int_value(o->m, given, T_I1, &value);
        const u32 to = end.op == OP_BR ? end.a : value & 1 ? end.b : end.type;
        if (from == block || !is_known || (end_of(b, from)->op != OP_BR && end_of(b, from)->op != OP_CONDBR) ||
            count_edges(j, from, block) != 1 || count_edges(j, from, to) != 0 || !opt_may(o, OPT_JUMP)) {
            e++;
            continue;
        }
        for (u32 i = b->blocks.data[to].first_inst; b->insts.data[i].op == OP_PHI; i++) {
            const Inst phi = b->insts.data[i];
            const u32 through = entry_from(b, phi, block);
            UC_CHECK(through != OPT_NONE);
            Operand v = resolved(o, b->extra.data[phi.a + 2 * through]);
            if (is_value(v) && op_payload(v) - 1 >= first && op_payload(v) - 1 < first + phis) {
                const Inst& passed = b->insts.data[op_payload(v) - 1];
                v = b->extra.data[passed.a + 2 * entry_from(b, passed, from)];
            }
            const u32 list = b->extra.count;
            u32* words = b->extra.push_n(2 * phi.b + 2);
            memcpy(words, b->extra.data + phi.a, u64{phi.b} * 8);
            words[2 * phi.b] = v;
            words[2 * phi.b + 1] = from;
            b->insts.data[i].a = list;
            b->insts.data[i].b = phi.b + 1;
            if (is_value(resolved(o, v))) j->uses[op_payload(resolved(o, v)) - 1]++;
        }
        for (u32 k = 0; k < phis; k++) {
            Inst* phi = &b->insts.data[first + k];
            const u32 gone = entry_from(b, *phi, from);
            const Operand v = resolved(o, b->extra.data[phi->a + 2 * gone]);
            if (is_value(v)) j->uses[op_payload(v) - 1]--;
            phi->b--;
            for (u32 w = 2 * gone; w < 2 * phi->b; w++) b->extra.data[phi->a + w] = b->extra.data[phi->a + w + 2];
        }
        o->block_slots.clear();
        inst_successor_slots(b->extra.data, end_of(b, from), &o->block_slots);
        for (u32* slot : o->block_slots) {
            if (*slot == block) *slot = to;
        }
        forget_notes(o, b, block, to);
    }
}

// Whether a phi is given only constants, by few blocks.
bool is_of_constants(const Body* b, const Inst& phi) {
    if (phi.op != OP_PHI || phi.b == 0 || phi.b > 8) return false;
    for (u32 e = 0; e < phi.b; e++) {
        if (is_value(b->extra.data[phi.a + 2 * e])) return false;
    }
    return true;
}

// A phi of constants that is used once, by what makes another number of it alone, is a phi of those numbers: "was there
// one" that is set to 0 or 1 and then widened, compared and negated.
void compute_before(Jumps* j, u32 i, const u32* user) {
    Body* b = j->b;
    Opt* o = j->o;
    Inst* phi = &b->insts.data[i];
    for (u32 at = i; j->uses[i] == 1;) {
        const u32 by = user[at];
        const Inst use = b->insts.data[by];
        const bool cast = use.op >= OP_TRUNC && use.op <= OP_BITCAST, two = (use.op >= OP_ADD && use.op <= OP_XOR) || use.op == OP_ICMP;
        if (!cast && !two) return;  // (what `a` is depends on the operation)
        const bool first = resolved(o, use.a) == op_value(i + 1), second = two && resolved(o, use.b) == op_value(i + 1);
        const TypeId type = use.op == OP_ICMP ? T_I1 : use.type;
        if (first == second || (two && is_value(first ? use.b : use.a)) || o->m->types.data[type].kind != TY_INT) return;
        Operand made[8] = {};
        for (u32 e = 0; e < phi->b; e++) {
            Inst one = use;
            (first ? one.a : one.b) = b->extra.data[phi->a + 2 * e];
            made[e] = fold_inst(o, b, &one);
            if (!made[e] || is_value(made[e])) return;
        }
        if (!opt_may(o, OPT_JUMP)) return;
        for (u32 e = 0; e < phi->b; e++) b->extra.data[phi->a + 2 * e] = made[e];
        phi->type = type;
        if (j->changed) j->changed[i] = 1;
        o->replaced[by] = op_value(i + 1);
        j->uses[i] = j->uses[by];
        at = by;
    }
}

// A block that only goes on to one with phis goes, where a branch in one other block leads to it and that block does not
// lead to those phis already.
void skip_empty(Jumps* j) {
    Opt* o = j->o;
    Body* b = j->b;
    const u32 n = b->blocks.count;
    u32* from = push_array<u32>(o->scratch, n);   // the one block that leads to each, or OPT_NONE
    u32* edges = push_array_zero<u32>(o->scratch, n);
    for (u32 k = 0; k < n; k++) {
        o->block_slots.clear();
        inst_successor_slots(b->extra.data, end_of(b, k), &o->block_slots);
        for (const u32* slot : o->block_slots) from[*slot] = k, edges[*slot]++;
    }
    for (u32 k = 1; k < n; k++) {
        const Inst& end = *end_of(b, k);
        if (edges[k] != 1 || end.op != OP_BR || b->blocks.data[k].inst_count != 1 || end.a == k) continue;
        const u32 to = end.a, before = from[k];
        Inst* branch = end_of(b, before);
        const u32 phis = count_phis(b, to);
        if (!phis || branch->op != OP_CONDBR || branch->b == to || branch->type == to || before == k || !opt_may(o, OPT_JUMP)) continue;
        if (branch->b == k) branch->b = to;
        else branch->type = to;
        const u32 first = b->blocks.data[to].first_inst;
        for (u32 i = first; i < first + phis; i++) {
            u32* pairs = b->extra.data + b->insts.data[i].a;
            for (u32 e = 0; e < b->insts.data[i].b; e++) {
                if (pairs[2 * e + 1] == k) pairs[2 * e + 1] = before;
            }
        }
        edges[k] = 0;
        if (edges[to] == 1) from[to] = before;
        forget_notes(o, b, k, to);
    }
}

}  // namespace

void opt_jumps(Opt* o, Body* b) {
    if (!opt_on(o, OPT_JUMP)) return;
    Jumps jumps = {};
    Jumps* j = &jumps;
    j->o = o;
    j->b = b;
    const u32 n = b->blocks.count;
    // Blocks that only go on to one without phis.
    u32* forward = push_array<u32>(o->scratch, n);
    bool any = false, decides = false, constants = false;
    for (u32 k = 0; k < n; k++) {
        const Inst& end = *end_of(b, k);
        const bool empty = k != 0 && end.op == OP_BR && b->blocks.data[k].inst_count == 1 && end.a != k && count_phis(b, end.a) == 0 && opt_may(o, OPT_JUMP);
        forward[k] = empty ? end.a : k;
        any |= empty;
        for (u32 i = b->blocks.data[k].first_inst; !constants && b->insts.data[i].op == OP_PHI; i++) constants = !o->replaced[i] && is_of_constants(b, b->insts.data[i]);
        decides |= (end.op == OP_CONDBR || end.op == OP_BR) && b->insts.data[b->blocks.data[k].first_inst].op == OP_PHI;
    }
    for (u32 k = 0; k < n && any; k++) {
        o->block_slots.clear();
        inst_successor_slots(b->extra.data, end_of(b, k), &o->block_slots);
        for (u32* slot : o->block_slots) {
            // (Empty blocks may go around in a circle: that loop has nothing in it and never ends.)
            for (u32 steps = 0; forward[*slot] != *slot && steps < 16; steps++) *slot = forward[*slot];
        }
        if (forward[k] != k && b->notes.count) {
            u32 to = k;
            for (u32 steps = 0; forward[to] != to && steps < 17; steps++) to = forward[to];
            forget_notes(o, b, k, to);
        }
        Inst* end = end_of(b, k);
        if (end->op == OP_CONDBR && end->b == end->type && count_phis(b, end->b) == 0) *end = make_inst(OP_BR, T_VOID, end->b, 0);
    }
    skip_empty(j);
    if (!decides && !constants) return;
    j->uses = push_array_zero<u32>(o->scratch, b->insts.count);
    u32* user = push_array<u32>(o->scratch, b->insts.count);  // the last of them
    const View view = body_view(b, o);
    // (Backwards, so that what only something unused uses is not used either; the phis first, as they use what comes later.)
    auto count_uses = [&](u32 i) {
        o->slots.clear();
        inst_operand_slots(o->m, b->extra.data, &b->insts.data[i], &o->slots);
        for (const Operand* slot : o->slots) {
            const Operand v = resolved(o, *slot);
            if (!is_value(v)) continue;
            j->uses[op_payload(v) - 1]++;
            user[op_payload(v) - 1] = i;
        }
    };
    for (u32 i = b->arg_count; i < b->insts.count; i++) {
        if (!o->replaced[i] && b->insts.data[i].op == OP_PHI) count_uses(i);
    }
    for (u32 i = b->insts.count; i-- > b->arg_count;) {
        const Inst& inst = b->insts.data[i];
        if (!o->replaced[i] && inst.op != OP_PHI && (j->uses[i] || !is_removable(o, view, inst))) count_uses(i);
    }
    if (constants && b->notes.count) j->changed = push_array_zero<u8>(o->scratch, b->insts.count);
    for (u32 i = b->arg_count; i < b->insts.count && constants; i++) {
        if (!o->replaced[i] && is_of_constants(b, b->insts.data[i])) compute_before(j, i, user);
    }
    // (A variable is not what was computed from it.)
    for (DebugNote& note : b->notes) {
        if (j->changed && is_value(note.value) && j->changed[op_payload(note.value) - 1]) note.value = 0;
    }
    for (u32 k = 1; k < n; k++) {
        const u32 phis = count_phis(b, k);
        const u32 decider = phis ? decides_on(j, k, phis) : OPT_NONE;
        if (decider == OPT_NONE) continue;
        go_past(j, k, phis, decider);
        decide_before(j, k, phis);
    }
}

}  // namespace uc::be
