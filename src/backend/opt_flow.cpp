// Where control goes: blocks that only decide what was decided before. opt_jumps runs after opt_rebuild and changes the body
// in place.
#include <bit>

#include "backend/opt_body.h"

namespace uc::be {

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

constexpr u32 MOST_DECIDING = 8;  // blocks that do so for one

// The blocks that still come to `block` decide themselves, when none does anything else at its end and each has what it
// decides on from a comparison, which a branch takes as it is.
void decide_before(Jumps* j, u32 block, u32 phis, u32 decider) {
    Body* b = j->b;
    Opt* o = j->o;
    const u32 first = b->blocks.data[block].first_inst;
    const Inst end = *end_of(b, block);
    const Inst decides = b->insts.data[decider];
    if (end.op != OP_CONDBR || decides.b == 0 || decides.b > MOST_DECIDING) return;
    for (u32 e = 0; e < decides.b; e++) {
        const Operand given = resolved(o, b->extra.data[decides.a + 2 * e]);
        const u32 from = b->extra.data[decides.a + 2 * e + 1];
        if (from == block || end_of(b, from)->op != OP_BR) return;
        if (decides.b == 1) continue;
        if (!is_value(given) || j->uses[op_payload(given) - 1] != 1) return;
        const u8 op = b->insts.data[op_payload(given) - 1].op;
        if (op != OP_ICMP && op != OP_FCMP) return;
    }
    // What a phi of `block` is on way `e` from there.
    auto on_way = [&](Operand v, u32 from) {
        if (!is_value(v) || op_payload(v) - 1 < first || op_payload(v) - 1 >= first + phis) return v;
        const Inst& phi = b->insts.data[op_payload(v) - 1];
        return resolved(o, b->extra.data[phi.a + 2 * entry_from(b, phi, from)]);
    };
    for (u32 k = 0; k < phis; k++) {
        for (u32 e = 0; e < decides.b; e++) {
            const Operand v = resolved(o, b->extra.data[b->insts.data[first + k].a + 2 * e]);
            if (is_value(v) && op_payload(v) - 1 >= first && op_payload(v) - 1 < first + phis) return;
        }
    }
    if (decides.b > 1 && !opt_may(o, OPT_JUMP)) return;
    const u32 ways[] = {end.b, end.type};
    for (u32 to : ways) {
        forget_notes(o, b, block, to);
        for (u32 i = b->blocks.data[to].first_inst; b->insts.data[i].op == OP_PHI; i++) {
            const Inst phi = b->insts.data[i];
            const u32 through = entry_from(b, phi, block);
            const Operand v = resolved(o, b->extra.data[phi.a + 2 * through]);
            const u32 list = b->extra.count;
            u32* words = b->extra.push_n(2 * (phi.b + decides.b - 1));
            memcpy(words, b->extra.data + phi.a, u64{phi.b} * 8);
            for (u32 e = 0; e < decides.b; e++) {
                const u32 from = b->extra.data[decides.a + 2 * e + 1], at = e ? phi.b + e - 1 : through;
                words[2 * at] = on_way(v, from);
                words[2 * at + 1] = from;
                if (is_value(words[2 * at])) j->uses[op_payload(words[2 * at]) - 1]++;
            }
            b->insts.data[i].a = list;
            b->insts.data[i].b = phi.b + decides.b - 1;
        }
    }
    for (u32 e = 0; e < decides.b; e++) {
        const u32 from = b->extra.data[decides.a + 2 * e + 1];
        Inst branch = end;
        branch.a = on_way(op_value(decider + 1), from);
        if (is_value(branch.a)) j->uses[op_payload(branch.a) - 1]++;
        *end_of(b, from) = branch;
    }
    for (u32 k = 0; k < phis && decides.b == 1; k++) o->replaced[first + k] = resolved(o, b->extra.data[b->insts.data[first + k].a]);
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

// Whether the loop that is block `k` alone is over some time, by the counter its end compares: one that goes by one comes to
// any number. `around`: whether the compare is true for another round.
bool comes_to_an_end(const Jumps* j, u32 k, const Inst& test, bool around) {
    const Body* b = j->b;
    const u32 first = b->blocks.data[k].first_inst, last = first + b->blocks.data[k].inst_count;
    const auto is_inside = [&](Operand v) { return is_value(v) && op_payload(v) - 1 >= first && op_payload(v) - 1 < last; };
    const Operand sides[] = {resolved(j->o, test.a), resolved(j->o, test.b)};
    if (test.op != OP_ICMP || is_inside(sides[0]) == is_inside(sides[1])) return false;
    const u8 predicate = around ? test.sub : opposite(test.sub);
    const Operand counter = is_inside(sides[0]) ? sides[0] : sides[1];
    // The counter as a round starts, and as it ends.
    const Inst* start = &b->insts.data[op_payload(counter) - 1];
    if (start->op == OP_ADD) {
        const Operand of = resolved(j->o, start->a);
        if (!is_inside(of)) return false;
        start = &b->insts.data[op_payload(of) - 1];
    }
    if (start->op != OP_PHI) return false;
    const u32 e = entry_from(b, *start, k);
    const Operand next = e == OPT_NONE ? 0 : resolved(j->o, b->extra.data[start->a + 2 * e]);
    if (!is_inside(next)) return false;
    const Inst& step = b->insts.data[op_payload(next) - 1];
    i64 by = 0;
    const Operand from = step.op == OP_ADD ? resolved(j->o, step.a) : 0;
    if (!is_value(from) || &b->insts.data[op_payload(from) - 1] != start || !int_value(j->o->m, step.b, step.type, &by) || (by != 1 && by != -1)) return false;
    // (Another number may be added to it for the compare, but then it is not the one that is compared when it cannot go around.)
    if (predicate == P_ULE || predicate == P_UGE) return false;
    return (predicate != P_SLE && predicate != P_SGE) || ((step.flags & F_NSW) && (counter == from || counter == next));
}

// What uses instruction `i`, which `value` was found to be, uses that itself: something else is written there now.
void use_instead(Jumps* j, u32 i, Operand value) {
    Opt* o = j->o;
    Body* b = j->b;
    const auto change = [&](Operand* slot) {
        if (*slot == op_value(i + 1)) *slot = value;
    };
    for (u32 k = 0; k < b->insts.count; k++) {
        change(&o->replaced[k]);
        o->slots.clear();
        inst_operand_slots(o->m, b->extra.data, &b->insts.data[k], &o->slots);
        for (Operand* slot : o->slots) change(slot);
    }
    for (Operand& followed : o->followed) change(&followed);
    for (DebugNote& note : b->notes) change(&note.value);
}

// A loop of one block that only makes numbers, of which nothing else uses any, is not gone through, as where the destructors
// of an array's elements do nothing. The block is empty then.
void drop_loops(Jumps* j) {
    Opt* o = j->o;
    Body* b = j->b;
    const u32 n = b->blocks.count;
    const View view = body_view(b, o);
    for (u32 k = 1; k < n; k++) {
        Block* block = &b->blocks.data[k];
        const Inst end = *end_of(b, k);
        if (end.op != OP_CONDBR || (end.b == k) == (end.type == k) || block->inst_count > 16) continue;
        const Operand condition = resolved(o, end.a);
        const u32 first = block->first_inst, last = first + block->inst_count;
        if (!is_value(condition) || op_payload(condition) - 1 < first || op_payload(condition) - 1 >= last) continue;
        bool only_numbers = true;
        for (u32 i = first; i + 1 < last && only_numbers; i++) only_numbers = is_removable(o, view, b->insts.data[i]);
        if (!only_numbers || !comes_to_an_end(j, k, b->insts.data[op_payload(condition) - 1], end.b == k)) continue;
        const auto is_inside = [&](Operand v) { return is_value(v) && op_payload(v) - 1 >= first && op_payload(v) - 1 < last; };
        bool used = false;
        for (u32 other = 0; other < n && !used; other++) {
            const Block& at = b->blocks.data[other];
            for (u32 i = at.first_inst; other != k && i < at.first_inst + at.inst_count && !used; i++) {
                if (o->replaced[i]) continue;
                o->slots.clear();
                inst_operand_slots(o->m, b->extra.data, &b->insts.data[i], &o->slots);
                for (const Operand* slot : o->slots) used |= is_inside(resolved(o, *slot));
            }
        }
        for (Operand v : o->followed) used |= is_inside(v);
        if (used || !opt_may(o, OPT_JUMP)) continue;
        if (o->replaced[first]) use_instead(j, first, resolved(o, op_value(first + 1)));
        b->insts.data[first] = make_inst(OP_BR, T_VOID, end.b == k ? end.type : end.b, 0);
        o->replaced[first] = 0;
        block->inst_count = 1;
        for (DebugNote& note : b->notes) {
            if (is_inside(note.value)) note.value = 0;
            if (note.at > first && note.at < last) note.at = first;
        }
    }
}

// Blocks that only go on to the same one, and give its phis the same, become one.
void join_same(Jumps* j) {
    constexpr u32 MOST = 16;  // that one is compared with
    Opt* o = j->o;
    Body* b = j->b;
    const u32 n = b->blocks.count;
    u32* last = push_array<u32>(o->scratch, n);    // by block: the last block kept that only goes there
    u32* before = push_array<u32>(o->scratch, n);  // and by that one: the one before it
    u32* now = push_array<u32>(o->scratch, n);
    memset(last, 0xFF, u64{n} * 4);
    bool any = false;
    for (u32 k = 0; k < n; k++) {
        now[k] = k;
        const Inst& end = *end_of(b, k);
        if (k == 0 || end.op != OP_BR || b->blocks.data[k].inst_count != 1 || end.a == k) continue;
        const u32 to = end.a, phis = count_phis(b, to), first = b->blocks.data[to].first_inst;
        if (!phis) continue;
        u32 same = OPT_NONE;
        u32 looked = 0;
        for (u32 other = last[to]; other != OPT_NONE && same == OPT_NONE && looked < MOST; other = before[other], looked++) {
            bool equal = true;
            for (u32 i = first; i < first + phis && equal; i++) {
                const Inst& phi = b->insts.data[i];
                const u32 x = entry_from(b, phi, k), y = entry_from(b, phi, other);
                equal = o->replaced[i] || (x != OPT_NONE && y != OPT_NONE && resolved(o, b->extra.data[phi.a + 2 * x]) == resolved(o, b->extra.data[phi.a + 2 * y]));
            }
            if (equal) same = other;
        }
        if (same == OPT_NONE || !opt_may(o, OPT_JUMP)) {
            before[k] = last[to];
            last[to] = k;
            continue;
        }
        now[k] = same;
        any = true;
        for (u32 i = first; i < first + phis; i++) {
            Inst* phi = &b->insts.data[i];
            u32* pairs = b->extra.data + phi->a;
            const u32 e = entry_from(b, *phi, k);
            if (e == OPT_NONE) continue;
            phi->b--;
            for (u32 x = 2 * e; x < 2 * phi->b; x++) pairs[x] = pairs[x + 2];
        }
        // (What a debugger is told in one of them does not hold in the other.)
        const u32 kept = b->blocks.data[same].first_inst;
        for (DebugNote& note : b->notes) {
            if (note.at == kept && !(note.flags & NOTE_JOIN)) note.value = 0;
        }
        forget_notes(o, b, k, same);
    }
    for (u32 k = 0; k < n && any; k++) {
        o->block_slots.clear();
        inst_successor_slots(b->extra.data, end_of(b, k), &o->block_slots);
        for (u32* slot : o->block_slots) *slot = now[*slot];
    }
}

// Blocks that do the same and go on to the same become one, so what branches choose between them for may fall away. A programmer writes such
// a branch to have something said about one of the ways, or a macro does; and what is copied into a caller is smaller.
struct SameBlocks {
    Jumps* j;
    u32* block_of;  // by instruction
    u32* pair;      // by instruction of the first of two blocks: the one in the other's place, plus one
    u8* outside;    // by instruction: used in another block, but for what its own block gives to a phi
    u32* now;       // by block: the one it became
};

bool is_same_value(SameBlocks* s, Operand x, Operand y, u32 first, u32 second) {
    x = resolved(s->j->o, x);
    y = resolved(s->j->o, y);
    if (is_value(x) && s->block_of[op_payload(x) - 1] == first) return is_value(y) && s->block_of[op_payload(y) - 1] == second && s->pair[op_payload(x) - 1] == op_payload(y);
    return x == y;
}

// Whether two instructions do the same, in blocks that have done the same so far.
bool does_same(SameBlocks* s, u32 x, u32 y, u32 first, u32 second) {
    Opt* o = s->j->o;
    Body* b = s->j->b;
    Inst p = b->insts.data[x], q = b->insts.data[y];
    if (p.op != q.op || p.type != q.type || p.sub != q.sub || p.flags != q.flags) return false;
    u32 count[2] = {};
    const u32* p_field = inst_extra_field(o->m, b->extra.data, &p, &count[0]);
    const u32* q_field = inst_extra_field(o->m, b->extra.data, &q, &count[1]);
    if (count[0] != count[1]) return false;
    const u32 *p_words = p_field ? b->extra.data + *p_field : nullptr, *q_words = q_field ? b->extra.data + *q_field : nullptr;
    // (Every word that is no operand is the same; an operand that is not may still be the same value.)
    o->slots.clear();
    inst_operand_slots(o->m, b->extra.data, &p, &o->slots);
    auto is_operand = [&](const u32* word) {
        for (const Operand* slot : o->slots) {
            if (slot == word) return true;
        }
        return false;
    };
    auto same = [&](const u32* v, const u32* w) { return is_operand(v) ? is_same_value(s, *v, *w, first, second) : *v == *w; };
    if (&p.a != p_field && !same(&p.a, &q.a)) return false;
    if (&p.b != p_field && !same(&p.b, &q.b)) return false;
    for (u32 k = 0; k < count[0]; k++) {
        if (!same(p_words + k, q_words + k)) return false;
    }
    return true;
}

// Whether nothing is left of an instruction but a name for another value.
bool is_gone(const Jumps* j, u32 i) {
    const u8 op = j->b->insts.data[i].op;
    return j->o->replaced[i] && op != OP_CALL && op != OP_STORE;
}

bool is_same_block(SameBlocks* s, u32 first, u32 second) {
    Body* b = s->j->b;
    const Block &x = b->blocks.data[first], &y = b->blocks.data[second];
    const Inst &x_end = *end_of(b, first), &y_end = *end_of(b, second);
    if (x_end.op != y_end.op) return false;
    const u32 x_last = x.first_inst + x.inst_count - 1, y_last = y.first_inst + y.inst_count - 1;
    for (u32 p = x.first_inst, q = y.first_inst;; p++, q++) {
        while (p < x_last && is_gone(s->j, p)) p++;
        while (q < y_last && is_gone(s->j, q)) q++;
        if ((p == x_last) != (q == y_last)) return false;
        if (p == x_last) break;
        if (!does_same(s, p, q, first, second)) return false;
        s->pair[p] = q + 1;
    }
    if (x_end.op == OP_UNREACHABLE) return true;
    const bool branch = x_end.op == OP_CONDBR;
    const u32 ways[2][2] = {{s->now[branch ? x_end.b : x_end.a], branch ? s->now[x_end.type] : OPT_NONE}, {s->now[branch ? y_end.b : y_end.a], branch ? s->now[y_end.type] : OPT_NONE}};
    if (ways[0][0] != ways[1][0] || ways[0][1] != ways[1][1] || ways[0][0] == ways[0][1]) return false;
    if (branch && !is_same_value(s, x_end.a, y_end.a, first, second)) return false;
    for (const u32 to : ways[0]) {
        if (to == OPT_NONE) continue;
        const u32 start = b->blocks.data[to].first_inst;
        for (u32 i = start; b->insts.data[i].op == OP_PHI; i++) {
            if (s->j->o->replaced[i]) continue;
            const Inst& phi = b->insts.data[i];
            const u32 e = entry_from(b, phi, first), f = entry_from(b, phi, second);
            if (e == OPT_NONE || f == OPT_NONE || !is_same_value(s, b->extra.data[phi.a + 2 * e], b->extra.data[phi.a + 2 * f], first, second)) return false;
        }
    }
    return true;
}

// Whether a block has something in it but not much, and only goes on further down. (join_same sees to those with nothing but their end.)
bool is_short(Body* b, u32 k) {
    constexpr u32 LONGEST = 32;
    const Inst& end = *end_of(b, k);
    if (b->blocks.data[k].inst_count < 2 || b->blocks.data[k].inst_count > LONGEST || b->insts.data[b->blocks.data[k].first_inst].op == OP_PHI) return false;
    return end.op == OP_UNREACHABLE || (end.op == OP_BR && end.a > k) || (end.op == OP_CONDBR && end.b > k && end.type > k);
}

// Whether a short block may be one of two: nothing it makes is used elsewhere, and it is not where a debugger is to stop.
bool may_be_same(const SameBlocks* s, u32 k) {
    const Opt* o = s->j->o;
    const Body* b = s->j->b;
    const Block& block = b->blocks.data[k];
    const u32 last = block.first_inst + block.inst_count - 1;
    for (u32 i = block.first_inst; i < last; i++) {
        const Inst& inst = b->insts.data[i];
        if (inst.op == OP_PHI || inst.op == OP_ALLOCA || s->outside[i]) return false;
        if (inst.op != OP_CALL) continue;
        const Operand callee = reinterpret_cast<const CallWords*>(b->extra.data + inst.a)->callee;
        if (is_value(callee)) continue;
        if (op_kind(callee) != OPK_GLOBAL || (o->sym[op_payload(callee)] & SYM_BREAKPOINT)) return false;
    }
    return true;
}

bool join_equal(Jumps* j) {
    constexpr u32 MOST = 8;  // that one is compared with
    Opt* o = j->o;
    Body* b = j->b;
    const u32 n = b->blocks.count;
    if (n < 4) return false;
    // (Mostly no two do as much as the same operations.)
    u32* hashes = push_array<u32>(o->scratch, n);
    const u32 mask = std::bit_ceil(2 * n) - 1;
    u32* alike = push_array_zero<u32>(o->scratch, u64{mask} + 1);
    bool some = false;
    for (u32 k = 1; k < n; k++) {
        if (!is_short(b, k)) continue;
        const Block& block = b->blocks.data[k];
        u32 hash = 0;
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            if (!is_gone(j, i)) hash = (hash ^ b->insts.data[i].op) * 0x01000193u ^ hash >> 15;
        }
        hashes[k] = hash;
        u32 at = hash & mask;
        while (alike[at] && hashes[alike[at]] != hash) at = (at + 1) & mask;
        some |= alike[at] != 0;
        alike[at] = k;
    }
    if (!some) return false;
    for (u32 k = 0; k < n; k++) {
        const u8 end = end_of(b, k)->op;
        if (end == OP_INVOKE || end == OP_CLEANUPRET || end == OP_CATCHSWITCH || end == OP_INDIRECTBR) return false;
    }
    SameBlocks same = {};
    SameBlocks* s = &same;
    s->j = j;
    s->block_of = push_array<u32>(o->scratch, b->insts.count);
    s->pair = push_array_zero<u32>(o->scratch, b->insts.count);
    s->outside = push_array_zero<u8>(o->scratch, b->insts.count);
    s->now = push_array<u32>(o->scratch, n);
    memset(s->block_of, 0xFF, u64{b->insts.count} * 4);
    for (u32 k = 0; k < n; k++) {
        s->now[k] = k;
        const Block& block = b->blocks.data[k];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) s->block_of[i] = k;
    }
    for (u32 k = 0; k < n; k++) {
        const Block& block = b->blocks.data[k];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            if (is_gone(j, i)) continue;
            Inst* inst = &b->insts.data[i];
            if (inst->op == OP_PHI) {
                for (u32 e = 0; e < inst->b; e++) {
                    const Operand v = resolved(o, b->extra.data[inst->a + 2 * e]);
                    if (is_value(v) && s->block_of[op_payload(v) - 1] != b->extra.data[inst->a + 2 * e + 1]) s->outside[op_payload(v) - 1] = 1;
                }
                continue;
            }
            o->slots.clear();
            inst_operand_slots(o->m, b->extra.data, inst, &o->slots);
            for (const Operand* slot : o->slots) {
                if (const Operand v = resolved(o, *slot); is_value(v) && s->block_of[op_payload(v) - 1] != k) s->outside[op_payload(v) - 1] = 1;
            }
        }
    }
    if (o->followed.count && is_value(o->followed.data[0])) s->outside[op_payload(o->followed.data[0]) - 1] = 1;
    // By where they go, those that come later first: what goes to two blocks that became one goes to the same.
    u32* last = push_array<u32>(o->scratch, u64{n} + 1);    // by block (or `n`: nowhere): the last one kept that goes there first
    u32* before = push_array<u32>(o->scratch, n);           // and by that one: the one before it
    memset(last, 0xFF, (u64{n} + 1) * 4);
    bool any = false;
    for (u32 k = n; k-- > 1;) {
        if (!is_short(b, k) || !may_be_same(s, k)) continue;
        const Inst& end = *end_of(b, k);
        const u32 to = end.op == OP_UNREACHABLE ? n : s->now[end.op == OP_CONDBR ? end.b : end.a];
        u32 other = last[to];
        for (u32 looked = 0; other != OPT_NONE && (looked == MOST || !is_same_block(s, other, k)); looked++) other = looked == MOST ? OPT_NONE : before[other];
        if (other == OPT_NONE || !opt_may(o, OPT_JUMP)) {
            before[k] = last[to];
            last[to] = k;
            continue;
        }
        s->now[k] = other;
        any = true;
        const u32 ways[] = {end.op == OP_UNREACHABLE ? OPT_NONE : to, end.op == OP_CONDBR ? s->now[end.type] : OPT_NONE};
        for (const u32 way : ways) {
            if (way == OPT_NONE) continue;
            for (u32 i = b->blocks.data[way].first_inst; b->insts.data[i].op == OP_PHI; i++) {
                Inst* phi = &b->insts.data[i];
                u32* pairs = b->extra.data + phi->a;
                const u32 e = entry_from(b, *phi, k);
                if (e == OPT_NONE) continue;
                phi->b--;
                for (u32 x = 2 * e; x < 2 * phi->b; x++) pairs[x] = pairs[x + 2];
            }
        }
        // (What a debugger is told in one of them does not hold in the other.)
        const Block& kept = b->blocks.data[other];
        for (DebugNote& note : b->notes) {
            if (note.at >= kept.first_inst && note.at < kept.first_inst + kept.inst_count && !(note.flags & NOTE_JOIN)) note.value = 0;
        }
        forget_notes(o, b, k, other);
    }
    for (u32 k = 0; k < n && any; k++) {
        o->block_slots.clear();
        inst_successor_slots(b->extra.data, end_of(b, k), &o->block_slots);
        for (u32* slot : o->block_slots) *slot = s->now[*slot];
    }
    return any;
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

void opt_jumps(Opt* o, Body* b, bool join) {
    if (!opt_on(o, OPT_JUMP)) return;
    Jumps jumps = {};
    Jumps* j = &jumps;
    j->o = o;
    j->b = b;
    const u32 n = b->blocks.count;
    drop_loops(j);
    if (join) join_equal(j);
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
    }
    join_same(j);
    skip_empty(j);
    for (u32 k = 0; k < n; k++) {
        Inst* end = end_of(b, k);
        if (end->op == OP_CONDBR && end->b == end->type && count_phis(b, end->b) == 0) *end = make_inst(OP_BR, T_VOID, end->b, 0);
    }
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
        decide_before(j, k, phis, decider);
    }
}

// ---- splitting ------------------------------------------------------------------------------------

namespace {

constexpr u32 MOST_TESTS = 4;  // of one branch
constexpr u32 IS_NEW = 1u << 31;
constexpr u32 IS_SHARED = 1u << 30;  // the block before one of `in` that several ways to it share

struct Loops {
    u32* head;   // by place: that of the innermost loop it is in, or OPT_NONE
    u32* outer;  // by place of a head: that of the loop around it
};

bool find_loops(Opt* o, const Graph& g, Loops* loops) {
    loops->head = push_array<u32>(o->scratch, g.n);
    loops->outer = push_array<u32>(o->scratch, g.n);
    memset(loops->head, 0xFF, u64{g.n} * 4);
    memset(loops->outer, 0xFF, u64{g.n} * 4);
    Array<u32> work = {};
    work.init(o->scratch, 32);
    bool any = false;
    // (Inner loops first: a block that is in one stands for all of it.)
    for (u32 head = g.n; head-- > 0;) {
        for (u32 k = g.first_pred[head]; k < g.first_pred[head + 1]; k++) {
            if (dominates(&g, head, g.preds[k])) work.push(g.preds[k]);
        }
        if (!work.count) continue;
        any = true;
        loops->head[head] = head;
        while (work.count) {
            u32 b = work.pop();
            if (b == head) continue;
            if (loops->head[b] != OPT_NONE) {
                b = loops->head[b];
                while (loops->outer[b] != OPT_NONE) b = loops->outer[b];
                if (b == head) continue;
                loops->outer[b] = head;
            } else {
                loops->head[b] = head;
            }
            for (u32 k = g.first_pred[b]; k < g.first_pred[b + 1]; k++) work.push(g.preds[k]);
        }
    }
    return any;
}

struct Split {
    Opt* o;
    View in;
    Body* out;
    struct Edge { u32 from, to, block; };
    Array<Edge> edges;           // of blocks of `in` whose end is not in one block any more: from, to, and the block of `out`
    Array<u32> conditions;       // branches written here, whose condition is a number of `out`
    bool ended;                  // the block at hand has the first of its branches
};

// The tests that a condition is made of, when each is a comparison: 0 when it is not made of any.
u32 count_tests(const View& v, Operand condition, u32 depth) {
    if (!is_value(condition)) return 0;
    const Inst& inst = v.insts[op_payload(condition) - 1];
    if (inst.op == OP_ICMP || inst.op == OP_FCMP) return 1;
    if ((inst.op != OP_AND && inst.op != OP_OR) || inst.type != T_I1 || depth == 0) return 0;
    const u32 a = count_tests(v, inst.a, depth - 1), b = count_tests(v, inst.b, depth - 1);
    return a && b ? a + b : 0;
}

// The end of a block that goes to `yes` when a condition holds and to `no` when not. Either is a block of `in`, or one of
// `out` that is about to be written, with IS_NEW, or one that ways share, with IS_SHARED.
void put_tests(Split* s, u32 from, Operand condition, u32 yes, u32 no, u32 loc) {
    Body* out = s->out;
    const Inst inst = s->in.insts[op_payload(condition) - 1];
    if (inst.op == OP_AND || inst.op == OP_OR) {
        // (Each test takes a block.)
        const u32 next = IS_NEW | (out->blocks.count - 1 + count_tests(s->in, inst.a, MOST_TESTS));
        put_tests(s, from, inst.a, inst.op == OP_OR ? yes : next, inst.op == OP_OR ? next : no, loc);
        body_open(out);
        put_tests(s, from, inst.b, yes, no, loc);
        return;
    }
    const u32 test = body_copy(s->o, out, s->in, op_payload(condition) - 1, loc);
    if (out->from.arena) out->from.data[test] = 0;  // (not where it was)
    const Inst branch = make_inst(OP_CONDBR, static_cast<TypeId>(no), op_value(test + 1), yes);
    // (The first of them is where the block's end was.)
    const Block& end = s->in.blocks[from];
    s->conditions.push(s->ended ? body_put(out, branch, loc) : body_put_for(out, branch, loc, end.first_inst + end.inst_count - 1));
    s->ended = true;
    const u32 block = out->blocks.count - 1;
    body_close(out);
    if (!(yes & (IS_NEW | IS_SHARED))) s->edges.push(Split::Edge{from, yes, block});
    if (!(no & (IS_NEW | IS_SHARED))) s->edges.push(Split::Edge{from, no, block});
}

// Whether what the phis of block `to` are given by their entry `a` is what they are given by entry `b`.
bool is_same_way(const View& v, u32 to, u32 a, u32 b) {
    for (u32 i = v.blocks[to].first_inst; v.insts[i].op == OP_PHI; i++) {
        if (v.extra[v.insts[i].a + 2 * a] != v.extra[v.insts[i].a + 2 * b]) return false;
    }
    return true;
}

// The entry of the phis of block `to` that is what most of the ways there from a branch are, when two are, or OPT_NONE.
// All phis list the blocks in the same order then.
u32 find_shared(const Graph& g, const View& v, u32 to) {
    const Inst& phi = v.insts[v.blocks[to].first_inst];
    if (phi.op != OP_PHI || phi.b < 3 || g.place[to] == OPT_NONE) return OPT_NONE;
    const u32* list = v.extra + phi.a;
    for (u32 i = v.blocks[to].first_inst + 1; v.insts[i].op == OP_PHI; i++) {
        if (v.insts[i].b != phi.b) return OPT_NONE;
        for (u32 e = 0; e < phi.b; e++) {
            if (v.extra[v.insts[i].a + 2 * e + 1] != list[2 * e + 1]) return OPT_NONE;
        }
    }
    auto may = [&](u32 e) {
        const Inst& end = block_end(v, list[2 * e + 1]);
        return end.op == OP_CONDBR && end.b != end.type && g.place[list[2 * e + 1]] != OPT_NONE;
    };
    u32 most = OPT_NONE, votes = 0, count = 0;
    for (u32 e = 0; e < phi.b; e++) {
        if (!may(e)) continue;
        if (votes == 0) most = e;
        votes = votes == 0 || is_same_way(v, to, most, e) ? votes + 1 : votes - 1;
    }
    for (u32 e = 0; e < phi.b && most != OPT_NONE; e++) count += may(e) && is_same_way(v, to, most, e);
    return count > 1 ? most : OPT_NONE;
}

}  // namespace

bool opt_split(Opt* o, const View& in, Body* out) {
    if (!opt_on(o, OPT_JUMP)) return false;
    // What there is to do, by block.
    enum : u8 { NOTHING, TESTS = 1, YES = 2, NO = 4, SHARED_YES = 8, SHARED_NO = 16 };
    u8* todo = push_array_zero<u8>(o->scratch, in.block_count);
    bool any = false;
    Graph g = {};
    read_graph(o, in, &g);
    Loops loops = {};
    const bool has_loops = find_loops(o, g, &loops);
    u32* shared = push_array<u32>(o->scratch, in.block_count);  // by block: an entry of its phis that others are like, or OPT_NONE
    for (u32 b = 0; b < in.block_count; b++) {
        shared[b] = find_shared(g, in, b);
        if (shared[b] == OPT_NONE) continue;
        if (!opt_may(o, OPT_JUMP)) {
            shared[b] = OPT_NONE;
            continue;
        }
        const Inst& phi = in.insts[in.blocks[b].first_inst];
        for (u32 e = 0; e < phi.b; e++) {
            const u32 from = in.extra[phi.a + 2 * e + 1];
            const Inst& end = block_end(in, from);
            if (end.op != OP_CONDBR || end.b == end.type || g.place[from] == OPT_NONE || !is_same_way(in, b, shared[b], e)) continue;
            todo[from] |= end.b == b ? SHARED_YES : SHARED_NO;
        }
        any = true;
    }
    for (u32 b = 0; b < in.block_count; b++) {
        const Inst& end = block_end(in, b);
        if (end.op != OP_CONDBR || end.b == end.type || g.place[b] == OPT_NONE) continue;
        if (const u32 tests = count_tests(in, end.a, MOST_TESTS); tests > 1 && tests <= MOST_TESTS && opt_may(o, OPT_JUMP)) todo[b] |= TESTS;
        const u32 head = has_loops ? loops.head[g.place[b]] : OPT_NONE;
        for (u32 way = 0; way < 2 && head != OPT_NONE; way++) {
            const u32 to = way ? end.type : end.b;
            if (in.insts[in.blocks[to].first_inst].op != OP_PHI || (todo[b] & (way ? SHARED_NO : SHARED_YES))) continue;
            u32 around = loops.head[g.place[to]];
            while (around != OPT_NONE && around != head) around = loops.outer[around];
            if (around == OPT_NONE && opt_may(o, OPT_JUMP)) todo[b] |= way ? NO : YES;
        }
        any |= todo[b] != 0;
    }
    if (!any) return false;
    o->stats->changes++;

    body_init(out, o->scratch, in);
    Split split = {};
    Split* s = &split;
    s->o = o;
    s->in = in;
    s->out = out;
    s->edges.init(o->scratch, 16);
    s->conditions.init(o->scratch, 16);
    Operand* map = push_array_zero<Operand>(o->scratch, in.inst_count);
    u32* first = push_array<u32>(o->scratch, in.block_count);
    u32* last = push_array<u32>(o->scratch, in.block_count);  // OPT_NONE: see `edges`
    u32* before = push_array<u32>(o->scratch, in.block_count);  // the one for `shared`
    for (u32 i = 0; i < in.arg_count; i++) map[i] = op_value(body_put(out, in.insts[i], in.locs ? in.locs[i] : 0) + 1);
    // Operands and blocks are still those of `in` here, but where `conditions` tells and those with IS_NEW.
    for (u32 b = 0; b < in.block_count; b++) {
        const Block& block = in.blocks[b];
        if (shared[b] != OPT_NONE) {
            body_open(out);
            body_put(out, make_inst(OP_BR, T_VOID, b, 0), in.locs ? in.locs[block.first_inst] : 0);
            body_close(out);
            before[b] = out->blocks.count - 1;
        }
        body_open(out);
        first[b] = last[b] = out->blocks.count - 1;
        const u32 end = block.first_inst + block.inst_count - 1;
        for (u32 i = block.first_inst; i < end + !todo[b]; i++) map[i] = op_value(body_copy(o, out, in, i, in.locs ? in.locs[i] : 0) + 1);
        if (!todo[b]) {
            body_close(out);
            continue;
        }
        const u32 loc = in.locs ? in.locs[end] : 0;
        const Inst branch = in.insts[end];
        const u32 tests = todo[b] & TESTS ? count_tests(in, branch.a, MOST_TESTS) : 1;
        // (The blocks of the tests come first, then one for each way out.)
        const u32 behind = out->blocks.count - 1 + tests;
        const u32 yes = todo[b] & YES ? IS_NEW | behind : todo[b] & SHARED_YES ? IS_SHARED | branch.b : branch.b;
        const u32 no = todo[b] & NO ? IS_NEW | (behind + (todo[b] & YES ? 1 : 0)) : todo[b] & SHARED_NO ? IS_SHARED | branch.type : branch.type;
        last[b] = OPT_NONE;
        if (todo[b] & TESTS) {
            s->ended = false;
            put_tests(s, b, branch.a, yes, no, loc);
        } else {
            body_put_for(out, make_inst(OP_CONDBR, static_cast<TypeId>(no), branch.a, yes), loc, end);
            if (!(yes & (IS_NEW | IS_SHARED))) s->edges.push(Split::Edge{b, yes, out->blocks.count - 1});
            if (!(no & (IS_NEW | IS_SHARED))) s->edges.push(Split::Edge{b, no, out->blocks.count - 1});
            body_close(out);
        }
        for (u32 way = YES; way <= NO; way *= 2) {
            if (!(todo[b] & way)) continue;
            const u32 to = way == YES ? branch.b : branch.type;
            body_open(out);
            body_put(out, make_inst(OP_BR, T_VOID, to, 0), loc);
            s->edges.push(Split::Edge{b, to, out->blocks.count - 1});
            body_close(out);
        }
    }
    // The numbers and blocks of `out`.
    u32 next_condition = 0;
    for (u32 b = 0; b < out->blocks.count; b++) {
        const Block& block = out->blocks.data[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            Inst* inst = &out->insts.data[i];
            const bool done = next_condition < s->conditions.count && s->conditions.data[next_condition] == i;
            next_condition += done;
            o->slots.clear();
            inst_operand_slots(o->m, out->extra.data, inst, &o->slots);
            for (Operand* slot : o->slots) {
                if (!done && is_value(*slot)) *slot = map[op_payload(*slot) - 1];
            }
            if (op_is_terminator(inst->op)) {
                o->block_slots.clear();
                inst_successor_slots(out->extra.data, inst, &o->block_slots);
                for (u32* slot : o->block_slots) *slot = *slot & IS_NEW ? *slot & ~IS_NEW : *slot & IS_SHARED ? before[*slot & ~IS_SHARED] : first[*slot];
            }
        }
    }
    for (u32 b = 0; b < in.block_count; b++) {
        for (u32 i = in.blocks[b].first_inst; in.insts[i].op == OP_PHI; i++) {
            Inst* phi = &out->insts.data[op_payload(map[i]) - 1];
            const u32 old = phi->a, start = out->extra.count;
            for (u32 e = 0; e < phi->b; e++) {
                const Operand value = out->extra.data[old + 2 * e];
                const u32 from = out->extra.data[old + 2 * e + 1];
                if (last[from] != OPT_NONE) {
                    out->extra.push(value);
                    out->extra.push(last[from]);
                    continue;
                }
                for (const Split::Edge& edge : s->edges) {
                    if (edge.from != from || edge.to != b) continue;
                    out->extra.push(value);
                    out->extra.push(edge.block);
                }
            }
            if (shared[b] != OPT_NONE) {
                const Operand value = out->extra.data[old + 2 * shared[b]];
                out->extra.push(value);
                out->extra.push(before[b]);
            }
            phi->a = start;
            phi->b = (out->extra.count - start) / 2;
        }
    }
    carry_over(o, in, out, map, nullptr);
    return true;
}

}  // namespace uc::be
