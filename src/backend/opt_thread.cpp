// Ways through a block that only decides: who comes to it knowing the answer goes on at once, and a loop's test that
// is at its start is made again at its end.
//
// Both write a copy of a small block at the end of a block before it (or on the way from there), which then goes where
// the copy says. What the block makes has two definitions after that. So it is stored to a slot in both places, and
// loaded where it is used: opt_rebuild runs next, and makes the slots into values with the phis that takes.
#include "backend/opt_body.h"
#include <algorithm>

namespace uc::be {

namespace {

constexpr u32 MOST_COPIED = 16;   // instructions of one copy
constexpr u32 MOST_GROWTH = 256;  // and of all in one function, but for the tests of loops
constexpr u32 MOST_WAYS = 8;      // out of a block that is copied

struct Copy {
    u32 from;   // the block that comes to it
    u32 what;   // the block copied
    u32 to;     // where it goes then, or OPT_NONE: the copy decides
    u32 block;  // the block that has the copy: `from`, or a new one on the way
    u32 next;   // of the same `from`, plus one
};
// What a phi is given by a copy.
struct Given { Operand value; u32 from, next; };

struct Thread {
    Opt* o;
    View in;
    Body* out;
    Graph g;
    Array<Copy> copies;
    u32* copies_of;   // by block: the first of its copies, plus one
    u32* block_of;    // by instruction
    u8* leaves;       // by instruction: used where only a slot can bring it
    Operand* slot;    // by instruction: that slot
    Operand* map;     // by instruction
    Operand* copied;  // by instruction: in the copy being written
    Operand* entry;   // by extra word of `in`: what a phi is given there, when that is loaded
    u32* given;       // by instruction, a phi: from the copies, plus one
    Array<Given> gives;
    Array<DebugNote> phi_notes;  // what the variables that are phis are in the copies, each from where the copy starts
    u32* seen;        // by place: the last loop it was found in
    Array<u32> work;
};

const Inst& end_of(const Thread* t, u32 block) { return block_end(t->in, block); }
bool is_in(const Thread* t, Operand o, u32 block) {
    const Block& b = t->in.blocks[block];
    return is_value(o) && op_payload(o) - 1 >= b.first_inst && op_payload(o) - 1 < b.first_inst + b.inst_count;
}

// What a phi is given on the way from a block that comes to it once.
Operand entry_of(const Thread* t, const Inst& phi, u32 from) {
    for (u32 e = 0; e < phi.b; e++) {
        if (t->in.extra[phi.a + 2 * e + 1] == from) return t->in.extra[phi.a + 2 * e];
    }
    UC_FATAL("optimizer: a phi without one of its ways");
}

// The blocks an instruction goes to. False when there are more than MOST_WAYS, or one twice.
bool ways_of(Thread* t, u32 block, u32* ways, u32* count) {
    Opt* o = t->o;
    o->block_slots.clear();
    inst_successor_slots(const_cast<u32*>(t->in.extra), const_cast<Inst*>(&end_of(t, block)), &o->block_slots);
    *count = o->block_slots.count;
    if (*count > MOST_WAYS) return false;
    for (u32 k = 0; k < *count; k++) {
        ways[k] = *o->block_slots.data[k];
        for (u32 j = 0; j < k; j++) {
            if (ways[j] == ways[k]) return false;
        }
    }
    return true;
}

// Whether the block may stand twice, and how many instructions that adds.
bool may_copy(const Thread* t, u32 block, u32* size) {
    const Module* m = t->o->m;
    const Block& b = t->in.blocks[block];
    *size = 0;
    if (block == 0) return false;
    for (u32 i = b.first_inst; i + 1 < b.first_inst + b.inst_count; i++) {
        const Inst& inst = t->in.insts[i];
        if (inst.op == OP_PHI) continue;
        if (++*size > MOST_COPIED) return false;
        const bool plain = (inst.op >= OP_ADD && inst.op <= OP_BITCAST) || inst.op == OP_LOAD || inst.op == OP_STORE || inst.op == OP_PTRADD ||
                           inst.op == OP_GEP || inst.op == OP_SELECT || inst.op == OP_EXTRACTELEMENT || inst.op == OP_INSERTELEMENT;
        if (!plain || inst.op == OP_UDIV || inst.op == OP_SDIV || inst.op == OP_UREM || inst.op == OP_SREM || inst.op == OP_FDIV) return false;
        const u8 kind = m->types.data[inst.type].kind;
        if (inst.op == OP_LOAD && kind != TY_INT && kind != TY_PTR && kind != TY_FLOAT && kind != TY_DOUBLE) return false;
    }
    return true;
}

// ---- what is known on the way ----------------------------------------------------------------------

// What decides a branch: an i1, or whether `a` is `b` when there is no such value.
struct Question { Operand v, a, b; };

// What the i1 a branch goes by says of the question. 0: nothing, 1: the same, 2: the opposite.
u32 says(const Thread* t, Operand decides, const Question& q) {
    if (q.v) return decides == q.v;
    if (!is_value(decides)) return 0;
    const Inst& inst = t->in.insts[op_payload(decides) - 1];
    if (inst.op != OP_ICMP || inst.a != q.a || inst.b != q.b || inst.sub > P_NE) return 0;
    return inst.sub == P_EQ ? 1 : 2;
}

// Whether the answer is known on the way from `from` to `to`: a branch led there. 0: no, 1: false, 2: true.
u32 truth_on_way(const Thread* t, const Question& q, u32 from, u32 to) {
    const Graph& g = t->g;
    u32 at = g.place[from], next = g.place[to];
    for (u32 steps = 0; steps < 16; steps++) {
        const Inst& end = end_of(t, g.order.data[at]);
        const u32 same = end.op == OP_CONDBR && end.b != end.type && next != OPT_NONE ? says(t, end.a, q) : 0;
        if (same) {
            const u32 there = g.order.data[next];
            if (end.b == there) return same == 1 ? 2 : 1;
            if (end.type == there) return same;
        }
        if (at == 0) return 0;
        const bool one = g.first_pred[at + 1] - g.first_pred[at] == 1;
        next = one ? at : OPT_NONE;
        at = one ? g.preds[g.first_pred[at]] : g.idom[at];
    }
    return 0;
}

// The number `v` is in `block` when it is come to from `from`.
bool number_on_way(const Thread* t, Operand v, TypeId type, u32 block, u32 from, u32 depth, i64* out) {
    const Module* m = t->o->m;
    if (int_value(m, v, type, out)) return true;
    if (!is_value(v) || depth > 4) return false;
    if (!is_in(t, v, block)) {
        const u32 truth = type == T_I1 ? truth_on_way(t, Question{v, 0, 0}, from, block) : 0;
        *out = truth == 2;
        return truth != 0;
    }
    const Inst& inst = t->in.insts[op_payload(v) - 1];
    i64 a = 0, b = 0;
    switch (inst.op) {
        case OP_PHI: {
            const Operand given = entry_of(t, inst, from);
            // (A phi of the block itself is what it was a round ago.)
            if (is_in(t, given, block)) return false;
            return number_on_way(t, given, type, block, from, depth + 1, out);
        }
        case OP_ICMP:
            if (m->types.data[inst.type].kind != TY_INT && inst.type != T_PTR) return false;
            if (!number_on_way(t, inst.b, inst.type, block, from, depth + 1, &b)) return false;
            if (!number_on_way(t, inst.a, inst.type, block, from, depth + 1, &a)) {
                // (What it is may not be known, but that it is not that.)
                const Operand is = is_in(t, inst.a, block) && t->in.insts[op_payload(inst.a) - 1].op == OP_PHI ? entry_of(t, t->in.insts[op_payload(inst.a) - 1], from) : inst.a;
                if (inst.sub > P_NE || !is_value(is) || is_in(t, is, block) || is_in(t, inst.b, block)) return false;
                const u32 equal = !b && t->in.insts[op_payload(is) - 1].op == OP_ALLOCA ? 1 : truth_on_way(t, Question{0, is, inst.b}, from, block);
                *out = (equal == 2) == (inst.sub == P_EQ);
                return equal != 0;
            }
            if (inst.type == T_I1 && inst.sub >= P_SGT) a = -a, b = -b;  // (one bit is its own sign)
            *out = compare_ints(inst.sub, a, b);
            return true;
        case OP_XOR:
            if (type != T_I1 || !number_on_way(t, inst.a, type, block, from, depth + 1, &a) || !number_on_way(t, inst.b, type, block, from, depth + 1, &b)) return false;
            *out = a ^ b;
            return true;
        case OP_ZEXT:
            if (inst.b != T_I1) return false;
            return number_on_way(t, inst.a, T_I1, block, from, depth + 1, out);
        case OP_TRUNC:
            if (type != T_I1 || !number_on_way(t, inst.a, inst.b, block, from, depth + 1, &a)) return false;
            *out = a & 1;
            return true;
        default: return false;
    }
}

// Where the end of `block` goes when it is come to from `from`, or OPT_NONE.
u32 leads_to(const Thread* t, u32 block, u32 from) {
    const Inst& end = end_of(t, block);
    i64 value = 0;
    if (end.op == OP_CONDBR) return number_on_way(t, end.a, T_I1, block, from, 0, &value) ? (value & 1 ? end.b : end.type) : OPT_NONE;
    if (!number_on_way(t, end.a, end.type, block, from, 0, &value)) return OPT_NONE;
    const u32* x = t->in.extra + end.b;
    for (u32 k = 0; k < x[1]; k++) {
        i64 which = 0;
        if (!int_value(t->o->m, x[2 + 2 * k], end.type, &which)) return OPT_NONE;
        if (which == value) return x[3 + 2 * k];
    }
    return x[0];
}

// ---- which -----------------------------------------------------------------------------------------

// Whether one way out of the block (a place) at the head of a loop stays in it, and one leaves it.
bool is_test(Thread* t, u32 head) {
    const Graph& g = t->g;
    const u32 mark = head + 1;
    t->work.clear();
    t->seen[head] = mark;
    auto add = [&](u32 p) {
        if (t->seen[p] == mark) return;
        t->seen[p] = mark;
        t->work.push(p);
    };
    for (u32 k = g.first_pred[head]; k < g.first_pred[head + 1]; k++) {
        if (g.preds[k] < head) continue;
        if (!dominates(&g, head, g.preds[k])) return false;
        add(g.preds[k]);
    }
    while (t->work.count) {
        const u32 b = t->work.pop();
        for (u32 k = g.first_pred[b]; k < g.first_pred[b + 1]; k++) add(g.preds[k]);
    }
    const Inst& end = end_of(t, g.order.data[head]);
    return (t->seen[g.place[end.b]] == mark) != (t->seen[g.place[end.type]] == mark);
}

void find_copies(Thread* t) {
    Opt* o = t->o;
    const Graph& g = t->g;
    u32 growth = 0;
    for (u32 p = 1; p < g.n; p++) {
        const u32 block = g.order.data[p], first = g.first_pred[p], last = g.first_pred[p + 1];
        const Inst& end = end_of(t, block);
        u32 ways[MOST_WAYS] = {}, count = 0, size = 0;
        if ((end.op != OP_CONDBR && end.op != OP_SWITCH) || last - first < 2 || !may_copy(t, block, &size) || !ways_of(t, block, ways, &count)) continue;
        bool is_head = false, itself = false;
        for (u32 k = first; k < last; k++) {
            is_head |= g.preds[k] >= p;
            itself |= g.preds[k] == p;
        }
        if (itself) continue;
        if (is_head && (end.op != OP_CONDBR || !opt_on(o, OPT_TURN) || !is_test(t, p))) continue;
        for (u32 k = first; k < last; k++) {
            const u32 from = g.order.data[g.preds[k]];
            const Inst& before = end_of(t, from);
            Copy copy = Copy{from, block, OPT_NONE, from, t->copies_of[from]};
            if (is_head) {
                if (g.preds[k] < p || before.op != OP_BR) continue;
            } else {
                if (before.op != OP_BR && (before.op != OP_CONDBR || before.b == before.type)) continue;
                copy.to = leads_to(t, block, from);
                if (copy.to == OPT_NONE || copy.to == block) continue;
                if (before.op == OP_CONDBR) copy.block = t->in.block_count;  // (which one is said when all are found)
            }
            if ((!is_head && growth + size > MOST_GROWTH) || !opt_may(o, is_head ? OPT_TURN : OPT_JUMP)) continue;
            growth += is_head ? 0 : size;
            t->copies_of[from] = t->copies.push(copy) + 1;
        }
    }
}

// The copy that takes the way from `from` to `to`, or null.
const Copy* copy_on_way(const Thread* t, u32 from, u32 to) {
    for (u32 k = t->copies_of[from]; k; k = t->copies.data[k - 1].next) {
        if (t->copies.data[k - 1].what == to) return &t->copies.data[k - 1];
    }
    return nullptr;
}

// Which values need a slot. A block with one that can have none is not copied. True when any copy is left.
bool find_leaving(Thread* t) {
    Opt* o = t->o;
    Module* m = o->m;
    const View& in = t->in;
    u8* is_copied = push_array_zero<u8>(o->scratch, in.block_count);
    for (const Copy& c : t->copies) is_copied[c.what] = 1;
    for (u32 b : t->g.order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) t->block_of[i] = b;
    }
    for (u32 b : t->g.order) {
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = in.insts[i];
            auto use = [&](Operand v, u32 where, bool can_load) {
                if (!is_value(v) || op_payload(v) - 1 < in.arg_count) return;
                const u32 at = op_payload(v) - 1, home = t->block_of[at];
                if (home == where || !is_copied[home]) return;
                t->leaves[at] = 1;
                const TypeId type = inst_result_type(m, nullptr, &in.insts[at]);
                const u8 kind = m->types.data[type].kind;
                const bool plain = type == T_I1 || type == T_PTR || kind == TY_FLOAT || kind == TY_DOUBLE ||
                                   (kind == TY_INT && m->types.data[type].count >= 8 && m->types.data[type].count <= 64 && is_pow2(m->types.data[type].count)) ||
                                   (kind == TY_VECTOR && m->types.data[type].elem != T_I1 && type_size(m, type) == 16);
                if (!can_load || !plain) is_copied[home] = 0;
            };
            if (inst.op == OP_PHI) {
                for (u32 e = 0; e < inst.b; e++) {
                    const u32 from = in.extra[inst.a + 2 * e + 1];
                    if (t->g.place[from] != OPT_NONE) use(in.extra[inst.a + 2 * e], from, end_of(t, from).op != OP_CATCHSWITCH);
                }
                continue;
            }
            o->slots.clear();
            inst_operand_slots(m, const_cast<u32*>(in.extra), const_cast<Inst*>(&inst), &o->slots);
            for (const Operand* slot : o->slots) use(*slot, b, inst.op != OP_CATCHPAD && inst.op != OP_CLEANUPPAD && inst.op != OP_CATCHSWITCH);
        }
    }
    u32 kept = 0;
    memset(t->copies_of, 0, u64{in.block_count} * 4);
    for (u32 k = 0; k < t->copies.count; k++) {
        Copy c = t->copies.data[k];
        if (!is_copied[c.what]) continue;
        if (c.block != c.from) c.block = in.block_count + kept;
        c.next = t->copies_of[c.from];
        t->copies.data[kept++] = c;
        t->copies_of[c.from] = kept;
    }
    t->copies.truncate(kept);
    for (u32 i = 0; i < in.inst_count; i++) {
        if (t->leaves[i] && !is_copied[t->block_of[i]]) t->leaves[i] = 0;
    }
    return kept != 0;
}

// ---- writing ---------------------------------------------------------------------------------------

u32 loc_of(const Thread* t, u32 i) { return t->in.locs ? t->in.locs[i] : 0; }

// A value as it is at this point of block `where`.
Operand now(Thread* t, Operand v, u32 where, u32 loc) {
    if (!is_value(v)) return v;
    const u32 at = op_payload(v) - 1;
    if (at < t->in.arg_count || !t->leaves[at] || t->block_of[at] == where) return t->map[at];
    return op_value(body_put(t->out, make_inst(OP_LOAD, inst_result_type(t->o->m, nullptr, &t->in.insts[at]), t->slot[at], 0), loc) + 1);
}

void keep(Thread* t, u32 i, Operand value) {
    if (t->leaves[i]) body_put(t->out, make_inst(OP_STORE, inst_result_type(t->o->m, nullptr, &t->in.insts[i]), value, t->slot[i]), loc_of(t, i));
}

// The variables that are phis of a block are what the phis are given in a copy of it, which starts at `first`.
void note_phis(Thread* t, u32 block, u32 first) {
    const DebugNote* end = t->in.notes.data + t->in.notes.count;
    const Block& b = t->in.blocks[block];
    const DebugNote* note = std::lower_bound(t->in.notes.data, end, b.first_inst, [](const DebugNote& x, u32 at) { return x.at < at; });
    for (; note != end && note->at < b.first_inst + b.inst_count; note++) {
        if (!is_in(t, note->value, block) || t->in.insts[op_payload(note->value) - 1].op != OP_PHI) continue;
        DebugNote known = *note;
        known.at = first;
        known.value = t->copied[op_payload(note->value) - 1];
        t->phi_notes.push(known);
    }
}

void write_copy(Thread* t, const Copy& c) {
    Opt* o = t->o;
    Body* out = t->out;
    const u32 first = out->insts.count;
    const Block& b = t->in.blocks[c.what];
    const u32 last = b.first_inst + b.inst_count - 1;
    auto here = [&](Operand v, u32 loc) { return is_in(t, v, c.what) ? t->copied[op_payload(v) - 1] : now(t, v, c.from, loc); };
    // (What the block made the last time round is loaded before any of it is written anew.)
    auto before = [&](Operand v, u32 loc) { return now(t, v, c.from, loc); };
    for (u32 i = b.first_inst; i <= last; i++) {
        if (t->in.insts[i].op == OP_PHI) t->copied[i] = before(entry_of(t, t->in.insts[i], c.from), loc_of(t, i));
    }
    note_phis(t, c.what, first);
    auto write = [&](u32 i) {
        // (Loads for the operands come before it, and may move the extra words.)
        Operand values[8 + 2 * MOST_WAYS + 2] = {};
        o->slots.clear();
        inst_operand_slots(o->m, const_cast<u32*>(t->in.extra), const_cast<Inst*>(&t->in.insts[i]), &o->slots);
        const u32 count = o->slots.count;
        UC_CHECK(count <= sizeof(values) / sizeof(values[0]));
        for (u32 k = 0; k < count; k++) values[k] = here(*o->slots.data[k], loc_of(t, i));
        const u32 at = body_copy(o, out, t->in, i, loc_of(t, i));
        o->slots.clear();
        inst_operand_slots(o->m, out->extra.data, &out->insts.data[at], &o->slots);
        for (u32 k = 0; k < count; k++) *o->slots.data[k] = values[k];
        return op_value(at + 1);
    };
    for (u32 i = b.first_inst; i < last; i++) {
        if (t->in.insts[i].op != OP_PHI) t->copied[i] = write(i);
    }
    // What the phis it goes on to are given.
    u32 ways[MOST_WAYS] = {}, count = 0;
    if (c.to != OPT_NONE) ways[count++] = c.to;
    else ways_of(t, c.what, ways, &count);
    for (u32 w = 0; w < count; w++) {
        for (u32 i = t->in.blocks[ways[w]].first_inst; t->in.insts[i].op == OP_PHI; i++) {
            const Operand value = here(entry_of(t, t->in.insts[i], c.what), loc_of(t, last));
            t->given[i] = t->gives.push(Given{value, c.block, t->given[i]}) + 1;
        }
    }
    if (c.to == OPT_NONE) {
        // (Its operands are read before the slots are written, and it stays last.)
        const Operand decides = write(last);
        const Inst end = out->insts.data[op_payload(decides) - 1];
        const u32 loc = loc_of(t, last);
        body_truncate(out, op_payload(decides) - 1);
        for (u32 i = b.first_inst; i < last; i++) keep(t, i, t->copied[i]);
        body_put_for(out, end, loc, last);
    } else {
        for (u32 i = b.first_inst; i < last; i++) keep(t, i, t->copied[i]);
        body_put_for(out, make_inst(OP_BR, T_VOID, c.to, 0), loc_of(t, last), last);
    }
}

void write_block(Thread* t, u32 b) {
    Opt* o = t->o;
    const View& in = t->in;
    Body* out = t->out;
    const Block& block = in.blocks[b];
    const u32 last = block.first_inst + block.inst_count - 1;
    const u32 start = out->insts.count;
    if (b == 0) {
        for (u32 i = in.arg_count; i < in.inst_count; i++) {
            if (t->leaves[i]) t->slot[i] = op_value(body_put(out, make_inst(OP_ALLOCA, inst_result_type(o->m, nullptr, &in.insts[i]), 0, 0), 0) + 1);
        }
    }
    u32 phis = 0;
    while (in.insts[block.first_inst + phis].op == OP_PHI) {
        const u32 i = block.first_inst + phis++;
        t->map[i] = op_value(body_put_for(out, in.insts[i], loc_of(t, i), i) + 1);  // (its ways come last)
    }
    for (u32 k = 0; k < phis; k++) keep(t, block.first_inst + k, t->map[block.first_inst + k]);
    const Copy* goes_on = nullptr;
    if (in.insts[last].op == OP_BR) goes_on = copy_on_way(t, b, in.insts[last].a);
    Array<Operand> values = {};
    values.init(o->scratch, 16);
    for (u32 i = block.first_inst + phis; i <= last; i++) {
        if (i == last) {
            if (goes_on) break;
            // What the phis after this block are given, as far as it is loaded.
            o->block_slots.clear();
            inst_successor_slots(const_cast<u32*>(in.extra), const_cast<Inst*>(&in.insts[last]), &o->block_slots);
            for (const u32* to : o->block_slots) {
                for (u32 p = in.blocks[*to].first_inst; in.insts[p].op == OP_PHI; p++) {
                    for (u32 e = 0; e < in.insts[p].b; e++) {
                        const u32 word = in.insts[p].a + 2 * e;
                        const Operand v = in.extra[word];
                        if (in.extra[word + 1] != b || !is_value(v) || !t->leaves[op_payload(v) - 1] || t->block_of[op_payload(v) - 1] == b || t->entry[word]) continue;
                        t->entry[word] = now(t, v, b, loc_of(t, last));
                    }
                }
            }
        }
        values.clear();
        o->slots.clear();
        inst_operand_slots(o->m, const_cast<u32*>(in.extra), const_cast<Inst*>(&in.insts[i]), &o->slots);
        for (u32 k = 0; k < o->slots.count; k++) values.push(now(t, *o->slots.data[k], b, loc_of(t, i)));
        const u32 at = body_copy(o, out, in, i, loc_of(t, i));
        o->slots.clear();
        inst_operand_slots(o->m, out->extra.data, &out->insts.data[at], &o->slots);
        for (u32 k = 0; k < values.count; k++) *o->slots.data[k] = values.data[k];
        t->map[i] = op_value(at + 1);
        keep(t, i, t->map[i]);
    }
    if (goes_on) {
        write_copy(t, *goes_on);
    } else {
        o->block_slots.clear();
        inst_successor_slots(out->extra.data, &out->insts.last(), &o->block_slots);
        for (u32* to : o->block_slots) {
            const Copy* c = copy_on_way(t, b, *to);
            if (c) *to = c->block;
        }
    }
    out->blocks.data[b] = Block{start, out->insts.count - start};
    for (u32 k = t->copies_of[b]; k && !goes_on; k = t->copies.data[k - 1].next) {
        const Copy& c = t->copies.data[k - 1];
        const u32 first = out->insts.count;
        write_copy(t, c);
        out->blocks.data[c.block] = Block{first, out->insts.count - first};
    }
}

// The ways into each phi: those that are left, and those from the copies.
void write_ways(Thread* t) {
    const View& in = t->in;
    Body* out = t->out;
    for (u32 b : t->g.order) {
        for (u32 i = in.blocks[b].first_inst; in.insts[i].op == OP_PHI; i++) {
            const Inst& phi = in.insts[i];
            const u32 first = out->extra.count;
            for (u32 e = 0; e < phi.b; e++) {
                const u32 word = phi.a + 2 * e, from = in.extra[word + 1];
                if (t->g.place[from] == OPT_NONE || copy_on_way(t, from, b)) continue;
                const Operand v = in.extra[word];
                out->extra.push(t->entry[word] ? t->entry[word] : is_value(v) ? t->map[op_payload(v) - 1] : v);
                out->extra.push(from);
            }
            for (u32 k = t->given[i]; k; k = t->gives.data[k - 1].next) {
                out->extra.push(t->gives.data[k - 1].value);
                out->extra.push(t->gives.data[k - 1].from);
            }
            Inst* now = &out->insts.data[op_payload(t->map[i]) - 1];
            now->a = first;
            now->b = (out->extra.count - first) / 2;
        }
    }
}

// Says what the variables that are phis are in the copies, where carry_over could only say that it is not known.
void fill_in_phis(Thread* t) {
    Array<DebugNote>& notes = t->out->notes;
    auto before = [](const DebugNote& x, u32 at) { return x.at < at; };
    for (const DebugNote& known : t->phi_notes) {
        for (DebugNote* n = std::lower_bound(notes.begin(), notes.end(), known.at, before); n != notes.end(); n++) {
            if (n->var != known.var || n->offset != known.offset || n->size != known.size) continue;
            // (Before it may be what the blocks that are gone had to say, which is that it is not known.)
            for (const u32 at = n->at; n != notes.end() && n->at == at; n++) {
                if (n->var == known.var && n->offset == known.offset && n->size == known.size && !n->value) n->value = known.value;
            }
            break;
        }
    }
}

// What the program's variables were in a block that is copied, they are in one that only it goes to. The values are in slots there.
void note_what_leaves(Thread* t) {
    const View& in = t->in;
    if (!in.notes.count) return;
    Array<DebugNote> more = {};
    more.init(t->o->scratch, 16);
    u32* comes = push_array_zero<u32>(t->o->scratch, in.block_count);  // by block: how many ways come to it
    u8* is_copied = push_array_zero<u8>(t->o->scratch, in.block_count);
    for (const Copy& c : t->copies) is_copied[c.what] = 1;
    for (u32 b : t->g.order) {
        t->o->block_slots.clear();
        inst_successor_slots(const_cast<u32*>(in.extra), const_cast<Inst*>(&end_of(t, b)), &t->o->block_slots);
        for (const u32* to : t->o->block_slots) comes[*to]++;
    }
    for (const DebugNote& note : in.notes) {
        const u32 b = t->block_of[note.at];
        if (!is_copied[b] || !is_in(t, note.value, b) || !t->leaves[op_payload(note.value) - 1]) continue;
        t->o->block_slots.clear();
        inst_successor_slots(const_cast<u32*>(in.extra), const_cast<Inst*>(&end_of(t, b)), &t->o->block_slots);
        for (const u32* to : t->o->block_slots) {
            if (comes[*to] != 1) continue;
            DebugNote after = note;
            after.at = t->out->blocks.data[*to].first_inst;
            while (t->out->insts.data[after.at].op == OP_PHI) after.at++;
            after.value = t->slot[op_payload(note.value) - 1];
            after.flags = (note.flags & ~u32{NOTE_JOIN}) | NOTE_IN_SLOT;
            more.push(after);
        }
    }
    if (!more.count) return;
    // (All notes are in the order of the instructions, and these come before what else is said there.)
    more.append(t->out->notes.data, t->out->notes.count);
    u64* order = push_array<u64>(t->o->scratch, more.count);  // the instruction, and the place among the notes before this
    for (u32 k = 0; k < more.count; k++) order[k] = u64{more[k].at} << 32 | k;
    std::sort(order, order + more.count);
    t->out->notes.clear();
    for (u32 k = 0; k < more.count; k++) t->out->notes.push(more[static_cast<u32>(order[k])]);
}

}  // namespace

bool opt_thread(Opt* o, const View& in, Body* out) {
    if (!opt_on(o, OPT_JUMP) || in.block_count < 4) return false;
    Thread thread = {};
    Thread* t = &thread;
    t->o = o;
    t->in = in;
    t->out = out;
    read_graph(o, in, &t->g);
    t->copies.init(o->scratch, 8);
    t->work.init(o->scratch, 32);
    t->copies_of = push_array_zero<u32>(o->scratch, in.block_count);
    t->seen = push_array_zero<u32>(o->scratch, t->g.n);
    find_copies(t);
    if (!t->copies.count) return false;
    t->block_of = push_array_zero<u32>(o->scratch, in.inst_count);
    t->leaves = push_array_zero<u8>(o->scratch, in.inst_count);
    if (!find_leaving(t)) return false;
    t->slot = push_array_zero<Operand>(o->scratch, in.inst_count);
    t->map = push_array_zero<Operand>(o->scratch, in.inst_count);
    t->copied = push_array_zero<Operand>(o->scratch, in.inst_count);
    u32 words = 0;
    for (u32 b : t->g.order) {
        for (u32 i = in.blocks[b].first_inst; in.insts[i].op == OP_PHI; i++) words = max_of(words, in.insts[i].a + 2 * in.insts[i].b);
    }
    t->entry = push_array_zero<Operand>(o->scratch, u64{words} + 1);
    t->given = push_array_zero<u32>(o->scratch, in.inst_count);
    t->gives.init(o->scratch, 16);
    t->phi_notes.init(o->scratch, 16);

    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) t->map[i] = op_value(body_put(out, in.insts[i], 0) + 1);
    const u32 blocks = in.block_count + t->copies.count;
    out->blocks.push_n(blocks);
    memset(out->blocks.data, 0, u64{blocks} * sizeof(Block));
    for (u32 b : t->g.order) write_block(t, b);
    // (Those that nothing comes to are blocks that end at once.)
    const u32 nowhere = body_put(out, make_inst(OP_UNREACHABLE, T_VOID, 0, 0), 0);
    for (Block& b : out->blocks) {
        if (!b.inst_count) b = Block{nowhere, 1};
    }
    write_ways(t);
    carry_over(o, in, out, t->map, nullptr);
    fill_in_phis(t);
    note_what_leaves(t);
    return true;
}

}  // namespace uc::be
