// Half of a vector in memory, wanted twice over, is loaded for that.
//
// `movddup` puts 8 bytes from memory in both halves of a register, and is no more than a load to the processor. From a vector
// in a register the same takes a shuffle, and mostly a copy, as the vector is wanted whole too: a quaternion of doubles that is
// multiplied by another takes four. So a load that has other uses is written once more for its halves, and the code generator
// makes each of these part of the instruction (lanes_from_memory).
//
// opt_rebuild makes one of loads that are the same, so this comes after it.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

constexpr u32 FAR = 40;  // instructions from the load to the last shuffle: the code generator looks no further than 48

// The load that shuffle `i` takes one half of twice, or OPT_NONE.
u32 doubled_load(const Module* m, const View& in, u32 i) {
    const u32* x = in.extra + in.insts[i].a;
    const Type& from = m->types.data[x[2]];
    if (!is_value(x[0]) || from.kind != TY_VECTOR || (from.count != 2 && from.count != 4) || m->types.data[in.insts[i].type].count != from.count) return OPT_NONE;
    const u32 half = static_cast<u32>(from.count / 2);
    if (from.size != 16 || m->types.data[from.elem].size * from.count != 16) return OPT_NONE;
    const u32 first = x[3] < half ? 0 : half;
    for (u32 k = 0; k < from.count; k++) {
        if (x[3 + k] != first + k % half) return OPT_NONE;
    }
    const u32 made = op_payload(x[0]) - 1;
    const Inst& load = in.insts[made];
    return load.op == OP_LOAD && !(load.flags & (MEM_VOLATILE | MEM_ORDER)) ? made : OPT_NONE;
}

bool may_write(const Inst& inst) {
    return inst.op == OP_STORE || inst.op == OP_CALL || inst.op == OP_INVOKE || inst.op == OP_ATOMICRMW || inst.op == OP_CMPXCHG || inst.op == OP_FENCE || inst.op == OP_VA_ARG ||
           (inst.op == OP_LOAD && (inst.flags & (MEM_VOLATILE | MEM_ORDER)));
}

}  // namespace

bool opt_lanes(Opt* o, Body* b, Body* out) {
    Module* m = o->m;
    if (!opt_on(o, OPT_LANES) || !(m->fn_attrs.data[m->symbols.data[m->functions.data[o->function].symbol].attrs].flags & FA_SSSE3)) return false;
    const View in = body_view(b, o);
    u32* halves = nullptr;  // by load: how many shuffles take a half of it twice, before anything writes memory
    u32 count = 0;
    for (u32 k = 0; k < in.block_count; k++) {
        const Block& block = in.blocks[k];
        u32 written = block.first_inst;  // the last instruction so far that may write
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            if (may_write(in.insts[i])) written = i;
            if (in.insts[i].op != OP_SHUFFLEVECTOR) continue;
            const u32 load = doubled_load(m, in, i);
            if (load == OPT_NONE || load < written || i - load > FAR) continue;
            if (!halves) halves = push_array_zero<u32>(o->scratch, in.inst_count);
            halves[load]++;
            count++;
        }
    }
    if (!count) return false;
    u32* others = push_array_zero<u32>(o->scratch, in.inst_count);  // by instruction: its uses
    for (u32 i = in.arg_count; i < in.inst_count; i++) {
        o->slots.clear();
        inst_operand_slots(m, b->extra.data, &b->insts.data[i], &o->slots);
        for (const Operand* slot : o->slots) {
            if (is_value(*slot)) others[op_payload(*slot) - 1]++;
        }
    }
    bool any = false;
    for (u32 i = in.arg_count; i < in.inst_count; i++) {
        if (!halves[i]) continue;
        // (Something in the frame is most likely in a register, or just written.)
        const Operand address = in.insts[i].a;
        if (others[i] == halves[i] || (is_value(address) && in.insts[op_payload(address) - 1].op == OP_ALLOCA) || !opt_may(o, OPT_LANES)) halves[i] = 0;
        any |= halves[i] != 0;
    }
    if (!any) return false;

    Operand* map = push_array_zero<Operand>(o->scratch, in.inst_count);
    u32* twice = push_array_zero<u32>(o->scratch, u64{in.inst_count} + count);  // by instruction of `out`: the load of `in` a shuffle takes a half of, plus one
    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) {
        body_put(out, in.insts[i], 0);
        map[i] = op_value(i + 1);
    }
    for (u32 k = 0; k < in.block_count; k++) {
        body_open(out);
        const Block& block = in.blocks[k];
        u32 written = block.first_inst;
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const u32 loc = in.locs ? in.locs[i] : 0;
            if (may_write(in.insts[i])) written = i;
            if (in.insts[i].op == OP_SHUFFLEVECTOR) {
                const u32 load = doubled_load(m, in, i);
                if (load != OPT_NONE && load >= written && i - load <= FAR && halves[load]) twice[out->insts.count] = load + 1;
            }
            map[i] = op_value(body_copy(o, out, in, i, loc) + 1);
            if (halves[i]) body_copy(o, out, in, i, loc);
        }
        body_close(out);
    }
    for (u32 i = in.arg_count; i < out->insts.count; i++) {
        o->slots.clear();
        inst_operand_slots(m, out->extra.data, &out->insts.data[i], &o->slots);
        for (Operand* slot : o->slots) {
            if (is_value(*slot)) *slot = map[op_payload(*slot) - 1];
        }
        // (The second of the two loads is right behind the first.)
        if (twice[i]) out->extra.data[out->insts.data[i].a] = op_value(op_payload(map[twice[i] - 1]) + 1);
    }
    for (Operand& followed : o->followed) {
        if (is_value(followed)) followed = map[op_payload(followed) - 1];
    }
    carry_over(o, in, out, map, nullptr);
    return true;
}

}  // namespace uc::be
