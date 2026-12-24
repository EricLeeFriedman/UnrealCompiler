// A loop's counter of 32 bits that indexes an array is counted in 64 bits.
//
// "for (int i = 0; i < n; i++) sum += a[i]" widens `i` with its sign each time round, because an address has 64 bits. As
// `i` may not overflow (`nsw`), a counter of 64 bits has the same value all along, and nothing is left to widen. What
// still wants 32 bits of it takes the lower half, which is no instruction: the register has another name.
//
// opt_widen runs on clean code, before opt_hoist, which moves what is widened here once for the whole loop out of it.
#include "backend/opt_body.h"

#include <algorithm>

namespace uc::be {

namespace {

constexpr u32 MOST_COUNTERS = 64;  // of one function
constexpr u32 MOST_STEPS = 6;      // from what is widened back to the counter

// An instruction to come before another. Its value is that of the one numbered past the last there is, and so on.
// (An op of 0: nothing comes, and the value is `a`.)
struct Added { u32 before; Inst inst; };
struct Widen {
    Opt* o;
    Body* b;
    Graph g;
    u32* block_of;       // by instruction
    u32* counter_of;     // by instruction: the counter it is a constant distance from, plus one
    u8* needed;          // by instruction: it is to have 64 bits
    Array<u32> counters;  // phis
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
    while (is_member(w, v, counter) && !w->needed[op_payload(v) - 1]) {
        const u32 at = op_payload(v) - 1;
        const Inst& inst = w->b->insts.data[at];
        w->needed[at] = 1;
        if (inst.op == OP_PHI) return;
        v = is_member(w, inst.a, counter) ? inst.a : inst.b;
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
    w->counter_of[phi] = phi + 1;
    for (u32 i = b->arg_count; i < n; i++) {
        const Inst& inst = insts[i];
        if (!is_step(inst)) continue;
        const bool first = is_member(w, inst.a, phi), second = is_member(w, inst.b, phi);
        if (first != second && is_outside(w, first ? inst.b : inst.a, header)) w->counter_of[i] = phi + 1;
    }
    auto from_outside = [&](u32 e) { return !dominates(&w->g, header, w->g.place[b->extra.data[insts[phi].a + 2 * e + 1]]); };
    // (Nothing can be made at the end of a block that chooses a handler.)
    auto has_room = [&](u32 block) { return insts[b->blocks.data[block].first_inst + b->blocks.data[block].inst_count - 1].op != OP_CATCHSWITCH; };
    bool fits = true;
    for (u32 e = 0; e < insts[phi].b; e++) {
        const Operand v = b->extra.data[insts[phi].a + 2 * e];
        const u32 from = b->extra.data[insts[phi].a + 2 * e + 1];
        if (w->g.place[from] == OPT_NONE || !has_room(from)) fits = false;
        else if (from_outside(e)) fits &= op_kind(v) != OPK_GLOBAL && (!is_value(v) || op_payload(v) - 1 != b->blocks.data[from].first_inst + b->blocks.data[from].inst_count - 1);
        else if (is_member(w, v, phi) && op_payload(v) - 1 != phi) need(w, v, phi);
        else fits = false;
    }
    // What is saved each round, and what it costs: the lower half has to be made where another phi is given it.
    u32 saved = 0, cost = 0;
    for (u32 i = b->arg_count; i < n && fits; i++) {
        const Inst& inst = insts[i];
        if (inst.op == OP_SEXT && inst.b == T_I32 && inst.type == T_I64 && is_member(w, inst.a, phi)) {
            need(w, inst.a, phi);
            saved += in_loop(place_of(w, i));
        }
        if (inst.op != OP_PHI || i == phi) continue;
        for (u32 e = 0; e < inst.b; e++) {
            if (!is_member(w, b->extra.data[inst.a + 2 * e], phi)) continue;
            cost += in_loop(w->g.place[b->extra.data[inst.a + 2 * e + 1]]);
            fits &= has_room(b->extra.data[inst.a + 2 * e + 1]);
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
        for (u32 i = phi; i < n; i++) {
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
    insts[phi].type = T_I64;
    for (u32 e = 0; e < insts[phi].b; e++) {
        const Block& from = b->blocks.data[b->extra.data[insts[phi].a + 2 * e + 1]];
        Operand* v = &b->extra.data[insts[phi].a + 2 * e];
        if (!is_wide(*v)) *v = widened(w, *v, from.first_inst + from.inst_count - 1);
    }
    for (u32 i = b->arg_count; i < n; i++) {
        Inst* inst = &insts[i];
        if (i == phi || w->counter_of[i] != phi + 1 || !w->needed[i]) continue;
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

}  // namespace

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
    o->replaced = push_array_zero<Operand>(o->scratch, n);
    any = false;
    for (u32 k = w->counters.count; k-- > 0;) any |= widen_counter(w, w->counters.data[k]);  // (mostly the inner ones first)
    if (any) write_widened(w, out);
    return any;
}

}  // namespace uc::be
