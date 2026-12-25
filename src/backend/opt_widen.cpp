// A loop's counter of 32 bits that indexes an array is counted in 64 bits.
//
// "for (int i = 0; i < n; i++) sum += a[i]" widens `i` with its sign each time round, because an address has 64 bits. As
// `i` may not overflow (`nsw`), a counter of 64 bits has the same value all along, and nothing is left to widen. What
// still wants 32 bits of it takes the lower half, which is no instruction: the register has another name.
//
// Where a loop counts in more than one place, as "while (a[i] < p) i++;" does inside another loop on `i`, there is a phi for each
// place where ways meet. They are all widened together, or a value would be widened on each way from one to the next.
//
// opt_widen runs on clean code, before opt_hoist, which moves what is widened here once for the whole loop out of it.
//
// opt_scale: a counter that is only wanted shifted ("group * 16" of a hash table's groups) is counted that way, in steps that
// are shifted too. Else the counter and what is made of it both have a register all through the loop.
#include "backend/opt_body.h"

#include <algorithm>

namespace uc::be {

namespace {

constexpr u32 MOST_COUNTERS = 64;  // of one function
constexpr u32 MOST_STEPS = 6;      // from what is widened back to the counter
constexpr u32 MOST_ROUNDS = 4;     // that look for what comes from it

// An instruction to come before another. Its value is that of the one numbered past the last there is, and so on.
// (An op of 0: nothing comes, and the value is `a`.)
struct Added { u32 before; Inst inst; };
struct Widen {
    Opt* o;
    Body* b;
    Graph g;
    u32* block_of;       // by instruction
    u32* counter_of;     // by instruction: the counter it comes from by steps and phis, plus one
    u8* needed;          // by instruction: it is to have 64 bits
    Array<u32> counters;  // phis
    Array<u32> left;      // needed, and what they are made of has yet to be
    Array<Added> added;
};

bool is_step(const Inst& inst) { return (inst.op == OP_ADD || inst.op == OP_SUB) && inst.type == T_I32 && (inst.flags & F_NSW); }

// Whether an operand is an instruction to come: the half, or the double, of a counter that was widened before.
bool is_added(const Widen* w, Operand v) { return is_value(v) && op_payload(v) > w->b->insts.count; }

u32 place_of(const Widen* w, u32 inst) {
    UC_ASSERT(inst < w->b->insts.count);
    return w->g.place[w->block_of[inst]];
}

// Whether `v` is the same in every round of the loop that starts at the block with this place: made before it, or by
// arithmetic of what is, which opt_hoist has yet to move.
bool is_outside(const Widen* w, Operand v, u32 header, u32 depth = 0) {
    if (!is_value(v)) return op_kind(v) != OPK_GLOBAL;
    if (is_added(w, v)) return false;
    const u32 at = op_payload(v) - 1;
    if (at < w->b->arg_count) return true;
    const u32 place = place_of(w, at);
    if (place != header && place != OPT_NONE && dominates(&w->g, place, header)) return true;
    const Inst& inst = w->b->insts.data[at];
    const bool two = inst.op >= OP_ADD && inst.op <= OP_XOR && inst.op != OP_UDIV && inst.op != OP_SDIV && inst.op != OP_UREM && inst.op != OP_SREM;
    return two && depth < 3 && is_outside(w, inst.a, header, depth + 1) && is_outside(w, inst.b, header, depth + 1);
}

// The phi a value of 32 bits is counted from, or OPT_NONE.
u32 find_counter(const Widen* w, Operand v) {
    for (u32 steps = 0; steps < MOST_STEPS && is_value(v); steps++) {
        const u32 at = op_payload(v) - 1;
        const Inst& inst = w->b->insts.data[at];
        if (inst.op == OP_PHI) return inst.type == T_I32 ? at : OPT_NONE;
        if (at < w->b->arg_count || !is_step(inst)) return OPT_NONE;
        // (Of two values the one that is made later is the one that changes.)
        v = !is_value(inst.a) ? inst.b : !is_value(inst.b) ? inst.a : place_of(w, op_payload(inst.a) - 1) >= place_of(w, op_payload(inst.b) - 1) ? inst.a : inst.b;
    }
    return OPT_NONE;
}

bool is_member(const Widen* w, Operand v, u32 counter) { return is_value(v) && !is_added(w, v) && w->counter_of[op_payload(v) - 1] == counter + 1; }

void need(Widen* w, Operand v, u32 counter) {
    auto add = [&](Operand x) {
        if (!is_member(w, x, counter) || w->needed[op_payload(x) - 1]) return;
        w->needed[op_payload(x) - 1] = 1;
        w->left.push(op_payload(x) - 1);
    };
    w->left.clear();
    add(v);
    while (w->left.count) {
        const Inst& inst = w->b->insts.data[w->left.data[--w->left.count]];
        if (inst.op == OP_PHI) {
            for (u32 e = 0; e < inst.b; e++) add(w->b->extra.data[inst.a + 2 * e]);
        } else {
            add(is_member(w, inst.a, counter) ? inst.a : inst.b);
        }
    }
}

Operand add_before(Widen* w, u32 before, const Inst& inst) {
    w->added.push(Added{before, inst});
    return op_value(w->b->insts.count + w->added.count);
}

// `v`, which has 32 bits, in 64 for the instruction `user`.
Operand widened(Widen* w, Operand v, u32 user) {
    i64 value = 0;
    if (is_undef(w->o->m, v)) return v;
    if (int_value(w->o->m, v, T_I32, &value)) return int_operand(w->o->m, T_I64, value);
    return add_before(w, user, make_inst(OP_SEXT, T_I64, v, T_I32));
}

// Gives counter `phi` 64 bits, and says what is used in place of what was widened from it. False: it is left alone.
bool widen_counter(Widen* w, u32 phi) {
    Opt* o = w->o;
    Body* b = w->b;
    Inst* insts = b->insts.data;
    const u32 n = b->insts.count, header = place_of(w, phi);
    if (header == OPT_NONE) return false;
    // The loop goes from the header to the last block that leads back to it.
    u32 end = 0;
    for (u32 k = w->g.first_pred[header]; k < w->g.first_pred[header + 1]; k++) {
        if (dominates(&w->g, header, w->g.preds[k])) end = max_of(end, w->g.preds[k]);
    }
    if (end < header || (end == 0 && header == 0)) return false;
    auto in_loop = [&](u32 place) { return place != OPT_NONE && place >= header && place <= end && dominates(&w->g, header, place); };
    auto from_outside = [&](u32 e) { return !dominates(&w->g, header, w->g.place[b->extra.data[insts[phi].a + 2 * e + 1]]); };
    // (Nothing can be made at the end of a block that chooses a handler.)
    auto has_room = [&](u32 block) { return insts[b->blocks.data[block].first_inst + b->blocks.data[block].inst_count - 1].op != OP_CATCHSWITCH; };
    // Everything that may come from the counter, and then without what has something else in it too, until nothing more goes.
    w->counter_of[phi] = phi + 1;
    bool changed = true;
    for (u32 round = 0; round < MOST_ROUNDS && changed; round++) {
        changed = false;
        for (u32 i = b->arg_count; i < n; i++) {
            const Inst& inst = insts[i];
            if (w->counter_of[i] || o->replaced[i]) continue;
            bool joins = false;
            if (inst.op == OP_PHI && inst.type == T_I32 && in_loop(place_of(w, i))) {
                for (u32 e = 0; e < inst.b; e++) joins |= is_member(w, b->extra.data[inst.a + 2 * e], phi);
            } else if (is_step(inst)) {
                const bool first = is_member(w, inst.a, phi), second = is_member(w, inst.b, phi);
                joins = first != second && is_outside(w, first ? inst.b : inst.a, header);
            }
            if (!joins) continue;
            w->counter_of[i] = phi + 1;
            changed = true;
        }
    }
    for (changed = true; changed;) {
        changed = false;
        for (u32 i = b->arg_count; i < n; i++) {
            const Inst& inst = insts[i];
            if (w->counter_of[i] != phi + 1 || i == phi) continue;
            bool stays = true;
            if (inst.op == OP_PHI) {
                for (u32 e = 0; e < inst.b && stays; e++) {
                    const Operand v = b->extra.data[inst.a + 2 * e];
                    const u32 from = b->extra.data[inst.a + 2 * e + 1];
                    stays = is_member(w, v, phi) || (w->g.place[from] != OPT_NONE && has_room(from) && is_outside(w, v, header));
                }
            } else {
                stays = is_member(w, inst.a, phi) != is_member(w, inst.b, phi);
            }
            if (stays) continue;
            w->counter_of[i] = 0;
            changed = true;
        }
    }
    bool fits = true;
    for (u32 e = 0; e < insts[phi].b; e++) {
        const Operand v = b->extra.data[insts[phi].a + 2 * e];
        const u32 from = b->extra.data[insts[phi].a + 2 * e + 1];
        if (w->g.place[from] == OPT_NONE || !has_room(from)) fits = false;
        else if (from_outside(e)) fits &= op_kind(v) != OPK_GLOBAL && (!is_value(v) || op_payload(v) - 1 != b->blocks.data[from].first_inst + b->blocks.data[from].inst_count - 1);
        else if (is_member(w, v, phi) && op_payload(v) - 1 != phi) need(w, v, phi);
        else fits = false;
    }
    // What is saved each round, and what it costs: the lower half has to be made where another phi of the loop is given it, and what
    // one of these is given from elsewhere has to be widened.
    u32 saved = 0, cost = 0;
    for (u32 i = b->arg_count; i < n && fits; i++) {
        const Inst& inst = insts[i];
        if (inst.op == OP_SEXT && inst.b == T_I32 && inst.type == T_I64 && is_member(w, inst.a, phi)) {
            need(w, inst.a, phi);
            saved += in_loop(place_of(w, i));
        }
    }
    for (u32 i = b->arg_count; i < n && fits; i++) {
        const Inst& inst = insts[i];
        if (inst.op != OP_PHI || i == phi) continue;
        for (u32 e = 0; e < inst.b; e++) {
            const Operand v = b->extra.data[inst.a + 2 * e];
            if (w->needed[i] && w->counter_of[i] == phi + 1) {
                cost += !is_member(w, v, phi) && is_value(v);
            } else if (is_member(w, v, phi)) {
                cost += in_loop(place_of(w, i));
                fits &= has_room(b->extra.data[inst.a + 2 * e + 1]);
            }
        }
    }
    // (An inner counter may start at this one, and have been widened.)
    for (u32 k = 0; k < w->added.count && fits; k++) {
        const Added& a = w->added.data[k];
        if (a.inst.op != OP_SEXT || !is_member(w, a.inst.a, phi)) continue;
        need(w, a.inst.a, phi);
        saved += in_loop(place_of(w, a.before));
    }
    if (!fits || saved <= cost || !opt_may(o, OPT_WIDEN)) {
        for (u32 i = b->arg_count; i < n; i++) {
            if (w->counter_of[i] == phi + 1) w->counter_of[i] = w->needed[i] = 0;
        }
        return false;
    }
    auto is_wide = [&](Operand v) { return is_member(w, v, phi) && w->needed[op_payload(v) - 1]; };
    // What uses it first, while it is still told by its type.
    for (u32 i = b->arg_count; i < n; i++) {
        Inst* inst = &insts[i];
        if (i == phi || (w->counter_of[i] == phi + 1 && w->needed[i]) || o->replaced[i]) continue;
        if (inst->op == OP_SEXT && inst->b == T_I32 && inst->type == T_I64 && is_wide(inst->a)) {
            o->replaced[i] = inst->a;
            continue;
        }
        if (inst->op == OP_PHI) {
            for (u32 e = 0; e < inst->b; e++) {
                Operand* v = &b->extra.data[inst->a + 2 * e];
                if (!is_wide(*v)) continue;
                const Block& from = b->blocks.data[b->extra.data[inst->a + 2 * e + 1]];
                *v = add_before(w, from.first_inst + from.inst_count - 1, make_inst(OP_TRUNC, T_I32, *v, T_I64));
            }
            continue;
        }
        o->slots.clear();
        inst_operand_slots(o->m, b->extra.data, inst, &o->slots);
        bool uses = false;
        for (const Operand* v : o->slots) uses |= is_wide(*v);
        if (!uses) continue;
        const bool by_sign = inst->op == OP_ICMP && (inst->sub == P_EQ || inst->sub == P_NE || inst->sub == P_SGT || inst->sub == P_SGE || inst->sub == P_SLT || inst->sub == P_SLE);
        if (by_sign && (is_wide(inst->a) || is_outside(w, inst->a, header)) && (is_wide(inst->b) || is_outside(w, inst->b, header))) {
            const Operand x = is_wide(inst->a) ? inst->a : widened(w, inst->a, i), y = is_wide(inst->b) ? inst->b : widened(w, inst->b, i);
            inst->type = T_I64;
            inst->a = x;
            inst->b = y;
            inst->flags = 0;
            continue;
        }
        Operand was[2] = {}, half[2] = {};
        for (Operand* v : o->slots) {
            if (!is_wide(*v)) continue;
            const u32 k = was[0] && was[0] != *v;
            if (was[k] != *v) {
                was[k] = *v;
                half[k] = add_before(w, i, make_inst(OP_TRUNC, T_I32, *v, T_I64));
            }
            *v = half[k];
        }
    }
    // (Another counter may have been widened from it.)
    for (Added& a : w->added) {
        if (a.inst.op == OP_SEXT && is_wide(a.inst.a)) a.inst.op = 0;
    }
    // Then the counter and what is counted from it.
    for (u32 i = b->arg_count; i < n; i++) {
        Inst* inst = &insts[i];
        if (w->counter_of[i] != phi + 1) continue;
        if (!w->needed[i]) {
            w->counter_of[i] = 0;  // (it may be another one's)
            continue;
        }
        if (inst->op == OP_PHI) {
            inst->type = T_I64;
            for (u32 e = 0; e < inst->b; e++) {
                const Block& from = b->blocks.data[b->extra.data[inst->a + 2 * e + 1]];
                Operand* v = &b->extra.data[inst->a + 2 * e];
                if (!is_wide(*v)) *v = widened(w, *v, from.first_inst + from.inst_count - 1);
            }
            continue;
        }
        const Operand x = is_wide(inst->a) ? inst->a : widened(w, inst->a, i), y = is_wide(inst->b) ? inst->b : widened(w, inst->b, i);
        inst->type = T_I64;
        inst->a = x;
        inst->b = y;
        inst->flags = F_NSW;
    }
    return true;
}

// Writes the body again, with what was added and without what was widened.
void write_widened(Widen* w, Body* out) {
    Opt* o = w->o;
    const Body* b = w->b;
    const View in = body_view(b, o);
    const u32 n = in.inst_count, added = w->added.count;
    u32* order = push_array<u32>(o->scratch, added + 1);
    for (u32 k = 0; k < added; k++) order[k] = k;
    std::sort(order, order + added, [&](u32 x, u32 y) {
        return w->added.data[x].before != w->added.data[y].before ? w->added.data[x].before < w->added.data[y].before : x < y;
    });
    Operand* map = push_array<Operand>(o->scratch, u64{n} + added);
    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) {
        body_put(out, in.insts[i], 0);
        map[i] = op_value(i + 1);
    }
    u32 next = 0;
    for (u32 k = 0; k < in.block_count; k++) {
        body_open(out);
        const Block& block = in.blocks[k];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const u32 loc = in.locs ? in.locs[i] : 0;
            for (; next < added && w->added.data[order[next]].before == i; next++) {
                const Inst& inst = w->added.data[order[next]].inst;
                if (inst.op) map[n + order[next]] = op_value(body_put(out, inst, loc) + 1);
            }
            if (!o->replaced[i]) map[i] = op_value(body_copy(o, out, in, i, loc) + 1);
        }
        body_close(out);
    }
    UC_CHECK(next == added);
    for (u32 i = in.arg_count; i < n; i++) {
        if (o->replaced[i]) map[i] = map[op_payload(o->replaced[i]) - 1];
    }
    for (u32 k = 0; k < added; k++) {
        if (!w->added.data[k].inst.op) map[n + k] = map[op_payload(w->added.data[k].inst.a) - 1];
    }
    for (u32 i = in.arg_count; i < out->insts.count; i++) {
        o->slots.clear();
        inst_operand_slots(o->m, out->extra.data, &out->insts.data[i], &o->slots);
        for (Operand* slot : o->slots) {
            if (is_value(*slot)) *slot = map[op_payload(*slot) - 1];
        }
    }
    carry_over(o, in, out, map, nullptr);
}

constexpr u32 MOST_SCALED = 16;  // counters looked at in one function
constexpr u32 MOST_CHAIN = 4;    // instructions from a counter to the next

// Whether `inst` makes one number from another in a way that can as well be done to both shifted: "(x op c) << k" is
// "(x << k) op (c << k)", whatever is cut off.
bool can_scale(const Opt* o, const Inst& inst, TypeId type) {
    i64 value = 0;
    return (inst.op == OP_ADD || inst.op == OP_AND || inst.op == OP_OR || inst.op == OP_XOR) && inst.type == type && is_value(inst.a) && int_value(o->m, inst.b, type, &value);
}

// The phi that `v` is made from in that way, or OPT_NONE.
u32 counted_from(const Opt* o, const Body* b, Operand v, TypeId type) {
    for (u32 steps = 0; steps <= MOST_CHAIN && is_value(v) && op_payload(v) > b->arg_count; steps++) {
        const Inst& inst = b->insts.data[op_payload(v) - 1];
        if (inst.op == OP_PHI) return op_payload(v) - 1;
        if (!can_scale(o, inst, type)) break;
        v = inst.a;
    }
    return OPT_NONE;
}

// Counts `phi` shifted by `by` if nothing wants it, or what is between it and the next, in another way. `chain` has room for all instructions.
bool scale_counter(Widen* w, u32 phi, i64 by, u32* chain) {
    Opt* o = w->o;
    Body* b = w->b;
    Inst* insts = b->insts.data;
    const TypeId type = insts[phi].type;
    const u32 n = b->insts.count, mark = phi + 1;
    const Operand* given = b->extra.data + insts[phi].a;
    u32 rounds = 0;
    bool fits = true;
    for (u32 e = 0; e < insts[phi].b && fits; e++) {
        const Block& from = b->blocks.data[given[2 * e + 1]];
        const u32 last = from.first_inst + from.inst_count - 1;
        for (u32 other = 0; other < e; other++) fits &= given[2 * other + 1] != given[2 * e + 1];
        if (counted_from(o, b, given[2 * e], type) != phi) {
            // (It is shifted at the end of the way that brings it, which may be what makes it.)
            fits &= insts[last].op != OP_CATCHSWITCH && op_kind(given[2 * e]) != OPK_GLOBAL && (!is_value(given[2 * e]) || op_payload(given[2 * e]) - 1 != last);
            continue;
        }
        rounds++;
        for (Operand v = given[2 * e]; op_payload(v) - 1 != phi; v = insts[op_payload(v) - 1].a) chain[op_payload(v) - 1] = mark;
    }
    if (!fits || !rounds) return false;
    // (An inner counter that was shifted starts at a value that was added, which is numbered after the others.)
    auto is_count = [&](Operand v) { return is_value(v) && op_payload(v) <= n && (op_payload(v) - 1 == phi || chain[op_payload(v) - 1] == mark); };
    auto is_wanted_shift = [&](const Inst& inst) {
        i64 shift = 0;
        return inst.op == OP_SHL && inst.type == type && is_count(inst.a) && int_value(o->m, inst.b, type, &shift) && shift == by;
    };
    for (u32 i = b->arg_count; i < n && fits; i++) {
        if (i == phi || chain[i] == mark || is_wanted_shift(insts[i])) continue;
        o->slots.clear();
        inst_operand_slots(o->m, b->extra.data, &insts[i], &o->slots);
        for (const Operand* slot : o->slots) fits &= !is_count(*slot);
    }
    for (const Operand followed : o->followed) fits &= !is_count(followed);
    // (An inner counter that starts at this one may have been shifted already.)
    auto is_same_distance = [&](const Inst& inst) { return inst.type == type && inst.b == int_operand(o->m, type, by); };
    for (const Added& a : w->added) fits &= !is_count(a.inst.a) || (a.inst.op != OP_NONE && is_same_distance(a.inst));
    if (!fits || !opt_may(o, OPT_WIDEN)) return false;
    auto shifted = [&](Operand v) {
        i64 value = 0;
        UC_CHECK(int_value(o->m, v, type, &value));
        return int_operand(o->m, type, static_cast<i64>(static_cast<u64>(value) << by));
    };
    for (u32 i = b->arg_count; i < n; i++) {
        Inst* inst = &insts[i];
        if (chain[i] == mark) {
            inst->b = shifted(inst->b);
            inst->flags = 0;
        } else if (is_wanted_shift(*inst)) {
            o->replaced[i] = inst->a;
        }
    }
    for (Added& a : w->added) {
        if (is_count(a.inst.a)) a.inst.op = OP_NONE;
    }
    insts[phi].flags = 0;  // (what was known of its size)
    for (u32 e = 0; e < insts[phi].b; e++) {
        Operand* v = &b->extra.data[insts[phi].a + 2 * e];
        if (is_count(*v)) continue;
        i64 value = 0;
        if (is_undef(o->m, *v)) continue;
        if (int_value(o->m, *v, type, &value)) {
            *v = shifted(*v);
            continue;
        }
        const Block& from = b->blocks.data[b->extra.data[insts[phi].a + 2 * e + 1]];
        // (It may be there already.)
        const u32 last = from.first_inst + from.inst_count - 1;
        const Operand distance = int_operand(o->m, type, by);
        u32 there = from.first_inst;
        while (there < last && (insts[there].op != OP_SHL || insts[there].a != *v || insts[there].b != distance || insts[there].type != type || o->replaced[there])) there++;
        *v = there < last ? op_value(there + 1) : add_before(w, last, make_inst(OP_SHL, type, *v, distance));
    }
    // (A variable that is the counter has no place any more.)
    for (DebugNote& note : b->notes) {
        if (is_count(note.value)) note.value = 0;
    }
    return true;
}

}  // namespace

bool opt_scale(Opt* o, Body* b, Body* out) {
    if (!opt_on(o, OPT_WIDEN) || b->blocks.count < 2) return false;
    struct Scaled { u32 phi; i64 by; };
    Scaled found[MOST_SCALED] = {};
    u32 count = 0;
    for (u32 i = b->arg_count; i < b->insts.count && count < MOST_SCALED; i++) {
        const Inst& inst = b->insts.data[i];
        i64 by = 0;
        if (inst.op != OP_SHL || (inst.type != T_I32 && inst.type != T_I64) || !is_value(inst.a)) continue;
        const u32 phi = counted_from(o, b, inst.a, inst.type);
        if (phi == OPT_NONE || !int_value(o->m, inst.b, inst.type, &by) || by <= 0 || by >= (inst.type == T_I32 ? 32 : 64)) continue;
        bool is_new = true;
        for (u32 k = 0; k < count; k++) is_new &= found[k].phi != phi;
        if (is_new) found[count++] = Scaled{phi, by};
    }
    if (!count) return false;
    Widen widen = {};
    Widen* w = &widen;
    w->o = o;
    w->b = b;
    w->added.init(o->scratch, 16);
    o->replaced = push_array_zero<Operand>(o->scratch, b->insts.count);
    u32* chain = push_array_zero<u32>(o->scratch, b->insts.count);
    bool any = false;
    for (u32 k = 0; k < count; k++) any |= scale_counter(w, found[k].phi, found[k].by, chain);
    if (any) write_widened(w, out);
    return any;
}

bool opt_widen(Opt* o, Body* b, Body* out) {
    if (!opt_on(o, OPT_WIDEN) || b->blocks.count < 2) return false;
    const u32 n = b->insts.count;
    bool any = false;
    for (u32 i = b->arg_count; i < n && !any; i++) any = b->insts.data[i].op == OP_SEXT && b->insts.data[i].b == T_I32 && b->insts.data[i].type == T_I64;
    if (!any) return false;
    Widen widen = {};
    Widen* w = &widen;
    w->o = o;
    w->b = b;
    read_graph(o, body_view(b, o), &w->g);
    w->block_of = push_array_zero<u32>(o->scratch, n);
    for (u32 k = 0; k < b->blocks.count; k++) {
        const Block& block = b->blocks.data[k];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) w->block_of[i] = k;
    }
    w->counters.init(o->scratch, 8);
    for (u32 i = b->arg_count; i < n; i++) {
        const Inst& inst = b->insts.data[i];
        if (inst.op != OP_SEXT || inst.b != T_I32 || inst.type != T_I64) continue;
        const u32 phi = find_counter(w, inst.a);
        if (phi == OPT_NONE || w->counters.count == MOST_COUNTERS) continue;
        bool is_new = true;
        for (u32 c : w->counters) is_new &= c != phi;
        if (is_new) w->counters.push(phi);
    }
    if (!w->counters.count) return false;
    w->counter_of = push_array_zero<u32>(o->scratch, n);
    w->needed = push_array_zero<u8>(o->scratch, n);
    w->added.init(o->scratch, 16);
    w->left.init(o->scratch, 64);
    o->replaced = push_array_zero<Operand>(o->scratch, n);
    any = false;
    // (Mostly the outer ones first, as the inner ones may come from those.)
    for (u32 phi : w->counters) {
        if (!w->counter_of[phi]) any |= widen_counter(w, phi);
    }
    if (any) write_widened(w, out);
    return any;
}

}  // namespace uc::be
