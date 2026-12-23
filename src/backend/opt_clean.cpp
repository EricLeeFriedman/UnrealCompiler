// What a pass leaves behind goes: instructions nothing uses, phis that turned out to be one value, and the
// borders between blocks that always follow each other.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

// Whether an instruction may go when nothing uses its value.
bool is_removable(const Opt* o, const View& v, const Inst& inst) {
    switch (inst.op) {
        case OP_LOAD: return !(inst.flags & (MEM_VOLATILE | MEM_ORDER));
        case OP_ALLOCA: return !(inst.flags & MEM_INALLOCA);
        case OP_CALL: return (callee_flags(o, call_words(v.extra, inst)) & SYM_PURE) != 0;
        case OP_PTRADD: case OP_GEP: case OP_PHI: case OP_SELECT: return true;
        default: return (inst.op >= OP_ADD && inst.op <= OP_BITCAST) || (inst.op >= OP_EXTRACTVALUE && inst.op <= OP_SHUFFLEVECTOR);
    }
}

struct Clean {
    Opt* o;
    View in;
    Body* out;
    Array<u32> order;
    u8* live;         // by instruction
    u8* reached;      // by block
    u32* edges;       // by block: how many edges to it from blocks that are reached
    u32* joined;      // by block: the block that is written right after it, as one with it, plus one
    u8* is_joined;    // by block: it is written after another
    u32* last;        // by block: the block written its end is in
    u32* first;       // and its start
    Operand* map;     // by instruction
    u8* is_address;   // by instruction: something a load or a store adds up itself, and what it is used for (AT_*)
    Operand* local;   // by instruction: that address as the last block that needed it made it
};
enum : u8 { AT_CAN = 1, AT_ELSEWHERE = 2 };

Operand resolve(const Clean* c, Operand o) {
    if (!c->o->replaced) return o;
    while (is_value(o) && c->o->replaced[op_payload(o) - 1]) o = c->o->replaced[op_payload(o) - 1];
    return o;
}

void mark(Clean* c) {
    Opt* o = c->o;
    const View& v = c->in;
    Array<u32> work = {};
    work.init(o->scratch, v.inst_count / 4 + 16);
    for (u32 b : c->order) {
        const Block& block = v.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            if (is_removable(o, v, v.insts[i])) continue;
            c->live[i] = 1;
            work.push(i);
        }
    }
    auto use = [&](Operand operand) {
        operand = resolve(c, operand);
        if (!is_value(operand) || c->live[op_payload(operand) - 1]) return;
        c->live[op_payload(operand) - 1] = 1;
        work.push(op_payload(operand) - 1);
    };
    while (work.count) {
        const Inst& inst = v.insts[work.pop()];
        if (inst.op == OP_PHI) {
            for (u32 k = 0; k < inst.b; k++) {
                if (c->reached[v.extra[inst.a + 2 * k + 1]]) use(v.extra[inst.a + 2 * k]);
            }
            continue;
        }
        o->slots.clear();
        inst_operand_slots(o->m, const_cast<u32*>(v.extra), const_cast<Inst*>(&inst), &o->slots);
        for (Operand* slot : o->slots) use(*slot);
    }
}

// An address that a load or a store can add up itself is written in the block that uses it, as often as there
// are such blocks. Kept from one block to another it would take a register, or a place in the frame to be loaded
// from, beside what it is added up from.
bool adds_up(Module* m, const Inst& inst) {
    i64 by = 0;
    if (inst.op == OP_PTRADD) return int_value(m, inst.b, inst.type, &by) && by >= INT32_MIN && by <= INT32_MAX;
    return inst.op == OP_GEP && inst.b == 1 && is_pow2(type_size(m, inst.type)) && type_size(m, inst.type) <= 8;
}
void find_addresses(Clean* c) {
    Opt* o = c->o;
    const View& v = c->in;
    for (u32 b : c->order) {
        const Block& block = v.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = v.insts[i];
            if (!c->live[i] || (o->replaced && o->replaced[i])) continue;
            if (adds_up(o->m, inst)) c->is_address[i] |= AT_CAN;
            const Operand address = inst.op == OP_LOAD ? inst.a : inst.op == OP_STORE ? inst.b : 0;
            o->slots.clear();
            inst_operand_slots(o->m, const_cast<u32*>(v.extra), const_cast<Inst*>(&inst), &o->slots);
            u32 as_address = 0;
            for (Operand* slot : o->slots) {
                const Operand used = resolve(c, *slot);
                if (!is_value(used)) continue;
                if (*slot == address && !as_address++) continue;
                c->is_address[op_payload(used) - 1] |= AT_ELSEWHERE;
            }
        }
    }
}

Operand get(const Clean* c, Operand o) {
    o = resolve(c, o);
    if (!is_value(o)) return o;
    UC_CHECK(c->map[op_payload(o) - 1] != 0);
    return c->map[op_payload(o) - 1];
}

}  // namespace

namespace {

// The address of a load or a store that is about to be written. One that adds up is made in this block, unless it was already.
Operand get_address(Clean* c, Operand address, u32 loc) {
    address = resolve(c, address);
    if (!is_value(address)) return address;
    const u32 i = op_payload(address) - 1;
    const u32 start = c->out->blocks.last().first_inst;
    if (!(c->is_address[i] & AT_CAN)) return get(c, address);
    if (op_payload(c->map[i]) > start) return c->map[i];
    if (op_payload(c->local[i]) > start) return c->local[i];
    if (c->map[i] && !opt_may(c->o, OPT_FOLD)) return c->map[i];
    const u32 at = body_copy(c->o, c->out, c->in, i, loc);
    c->o->slots.clear();
    inst_operand_slots(c->o->m, c->out->extra.data, &c->out->insts.data[at], &c->o->slots);
    for (Operand* slot : c->o->slots) *slot = get(c, *slot);
    return c->local[i] = op_value(at + 1);
}

}  // namespace

void opt_clean(Opt* o, const View& in, Body* out) {
    Clean clean = {};
    Clean* c = &clean;
    c->o = o;
    c->in = in;
    c->out = out;
    c->order.init(o->scratch, in.block_count);
    order_blocks(o, in, &c->order);
    c->live = push_array_zero<u8>(o->scratch, in.inst_count);
    c->reached = push_array_zero<u8>(o->scratch, in.block_count);
    c->edges = push_array_zero<u32>(o->scratch, in.block_count);
    c->joined = push_array_zero<u32>(o->scratch, in.block_count);
    c->is_joined = push_array_zero<u8>(o->scratch, in.block_count);
    c->first = push_array<u32>(o->scratch, in.block_count);
    c->last = push_array<u32>(o->scratch, in.block_count);
    c->map = push_array_zero<Operand>(o->scratch, in.inst_count);
    for (u32 b : c->order) {
        c->reached[b] = 1;
        o->block_slots.clear();
        inst_successor_slots(const_cast<u32*>(in.extra), const_cast<Inst*>(&block_end(in, b)), &o->block_slots);
        for (u32* slot : o->block_slots) c->edges[*slot]++;
    }
    for (u32 b : c->order) {
        const Inst& end = block_end(in, b);
        if (end.op != OP_BR || c->edges[end.a] != 1 || !opt_may(o, OPT_BRANCH)) continue;
        c->joined[b] = end.a + 1;
        c->is_joined[end.a] = 1;
    }
    mark(c);
    c->is_address = push_array_zero<u8>(o->scratch, in.inst_count);
    c->local = push_array_zero<Operand>(o->scratch, in.inst_count);
    if (opt_on(o, OPT_FOLD)) find_addresses(c);

    body_init(out, o->scratch, in);
    struct PhiPatch { u32 inst, from; };
    Array<PhiPatch> phis = {};
    phis.init(o->scratch, 32);
    for (u32 i = 0; i < in.arg_count; i++) c->map[i] = op_value(body_put(out, in.insts[i], 0) + 1);
    for (u32 start : c->order) {
        if (c->is_joined[start]) continue;
        body_open(out);
        for (u32 b = start;;) {
            c->first[b] = c->last[b] = out->blocks.count - 1;
            const Block& block = in.blocks[b];
            u32 count = block.inst_count - (c->joined[b] ? 1 : 0);
            for (u32 i = block.first_inst; i < block.first_inst + count; i++) {
                if (!c->live[i] || (o->replaced && o->replaced[i])) continue;
                const Inst& inst = in.insts[i];
                u32 loc = in.locs ? in.locs[i] : 0;
                if (inst.op == OP_PHI) {
                    if (c->edges[b] == 1) {
                        u32 k = 0;
                        while (!c->reached[in.extra[inst.a + 2 * k + 1]]) k++;
                        c->map[i] = get(c, in.extra[inst.a + 2 * k]);
                        continue;
                    }
                    u32 at = body_put(out, make_inst(OP_PHI, inst.type, 0, 0), loc);
                    phis.push(PhiPatch{at, i});
                    c->map[i] = op_value(at + 1);
                    continue;
                }
                // (One that only loads and stores use is written where they are.)
                if (c->is_address[i] == AT_CAN) continue;
                if (inst.op == OP_LOAD || inst.op == OP_STORE) {
                    const bool is_load = inst.op == OP_LOAD;
                    const Operand address = get_address(c, is_load ? inst.a : inst.b, loc);
                    const Operand value = is_load ? 0 : get(c, inst.a);
                    const u32 at = body_copy(o, out, in, i, loc);
                    out->insts.data[at].a = is_load ? address : value;
                    if (!is_load) out->insts.data[at].b = address;
                    c->map[i] = op_value(at + 1);
                    continue;
                }
                u32 at = body_copy(o, out, in, i, loc);
                o->slots.clear();
                inst_operand_slots(o->m, out->extra.data, &out->insts.data[at], &o->slots);
                for (Operand* slot : o->slots) *slot = get(c, *slot);
                c->map[i] = op_value(at + 1);
            }
            if (!c->joined[b]) break;
            b = c->joined[b] - 1;
        }
        body_close(out);
    }
    for (const PhiPatch& p : phis) {
        const Inst& old = in.insts[p.from];
        u32 first = out->extra.count;
        for (u32 k = 0; k < old.b; k++) {
            u32 from = in.extra[old.a + 2 * k + 1];
            if (!c->reached[from]) continue;
            out->extra.push(get(c, in.extra[old.a + 2 * k]));
            out->extra.push(c->last[from]);
        }
        out->insts.data[p.inst].a = first;
        out->insts.data[p.inst].b = (out->extra.count - first) / 2;
    }
    for (const Block& block : out->blocks) {
        o->block_slots.clear();
        inst_successor_slots(out->extra.data, &out->insts.data[block.first_inst + block.inst_count - 1], &o->block_slots);
        for (u32* slot : o->block_slots) *slot = c->first[*slot];
    }
    for (Operand& followed : o->followed) {
        followed = resolve(c, followed);
        if (is_value(followed)) followed = c->map[op_payload(followed) - 1];
    }
    o->replaced = nullptr;
}

}  // namespace uc::be
