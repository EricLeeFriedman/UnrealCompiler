// Half of a vector in memory, wanted twice over, is loaded for that.
//
// `movddup` puts 8 bytes from memory in both halves of a register, and is no more than a load to the processor. From a vector
// in a register the same takes a shuffle, and mostly a copy, as the vector is wanted whole too: a quaternion of doubles that is
// multiplied by another takes four. So a load that has other uses is written once more for its halves, and the code generator
// makes each of these part of the instruction (lanes_from_memory).
//
// opt_rebuild makes one of loads that are the same, so this comes after it.
//
// And two comparisons that ask how far from zero numbers are become one.
#include "backend/opt_body.h"

#include <algorithm>

namespace uc::be {

namespace {

constexpr u32 FAR = 40;  // instructions from the load to the last shuffle: the code generator looks no further than 48

// The load that shuffle `i` takes one half of twice, or OPT_NONE.
u32 doubled_load(Module* m, const View& in, u32 i) {
    const u32* x = in.extra + in.insts[i].a;
    const Type& from = m->types.data[x[2]];
    if (!is_value(x[0]) || from.kind != TY_VECTOR || (from.count != 2 && from.count != 4) || m->types.data[in.insts[i].type].count != from.count) return OPT_NONE;
    const u32 half = static_cast<u32>(from.count / 2);
    if (type_size(m, from.elem) * from.count != 16) return OPT_NONE;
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

// One side of a question whether numbers are further from zero than a limit, or no further: `value` against the number `limit`.
struct Side {
    Operand value;
    TypeId type;
    u64 limit;
    u8 predicate;  // with the value on the left
    u32 compare, widened;
    Operand constant;  // the limit in every element
};

bool side_of(Module* m, const Body* b, Operand mask, Side* side) {
    if (!is_value(mask)) return false;
    side->widened = op_payload(mask) - 1;
    const Inst& wide = b->insts.data[side->widened];
    if (wide.op != OP_SEXT || !is_value(wide.a)) return false;
    side->compare = op_payload(wide.a) - 1;
    const Inst& inst = b->insts.data[side->compare];
    if (inst.op != OP_FCMP) return false;
    side->type = inst.type;
    side->value = inst.a;
    side->predicate = inst.sub;
    side->constant = inst.b;
    if (float_everywhere(m, inst.b, inst.type, &side->limit)) return is_value(inst.a);
    if (!float_everywhere(m, inst.a, inst.type, &side->limit)) return false;
    side->value = inst.b;
    side->constant = inst.a;
    switch (inst.sub) {
        case P_OGT: side->predicate = P_OLT; break;
        case P_OGE: side->predicate = P_OLE; break;
        case P_OLT: side->predicate = P_OGT; break;
        case P_OLE: side->predicate = P_OGE; break;
        default: return false;
    }
    return is_value(inst.b);
}

// `x < -c | x > c` asks whether the absolute value of `x` is more than `c`, and `x >= -c & x <= c` whether it is no more: one comparison, and
// the sign taken off. The five instructions there were are the five this takes, so they are written over. (A NaN is neither.)
void ask_distance(Opt* o, Body* b) {
    Module* m = o->m;
    u32* uses = nullptr;
    for (u32 i = b->arg_count; i < b->insts.count; i++) {
        const Inst both = b->insts.data[i];
        Side x = {}, y = {};
        if ((both.op != OP_OR && both.op != OP_AND) || m->types.data[both.type].kind != TY_VECTOR || !side_of(m, b, both.a, &x) || !side_of(m, b, both.b, &y)) continue;
        if (x.value != y.value || x.type != y.type || x.compare == y.compare || type_size(m, x.type) != type_size(m, both.type)) continue;
        const TypeId elem = m->types.data[x.type].elem;
        const u64 sign = elem == T_FLOAT ? u64{1} << 31 : u64{1} << 63;
        // (The one with the positive limit says what is asked.)
        const Side &up = x.limit & sign ? y : x, &down = x.limit & sign ? x : y;
        if ((up.limit & sign) || down.limit != (up.limit | sign)) continue;
        const u8 out = both.op == OP_OR ? P_OGT : P_OLT, in = both.op == OP_OR ? P_OLT : P_OGT;
        if (!(up.predicate == out && down.predicate == in) && !(up.predicate == out + 1 && down.predicate == in + 1)) continue;
        if (!uses) {
            uses = push_array_zero<u32>(o->scratch, b->insts.count);
            for (u32 k = b->arg_count; k < b->insts.count; k++) {
                o->slots.clear();
                inst_operand_slots(m, b->extra.data, &b->insts.data[k], &o->slots);
                for (const Operand* slot : o->slots) {
                    if (is_value(*slot)) uses[op_payload(*slot) - 1]++;
                }
            }
        }
        u32 at[4] = {x.compare, x.widened, y.compare, y.widened};
        std::sort(at, at + 4);
        // (What is in between is of the same block when no branch is.)
        bool alone = i - at[0] < FAR;
        for (const u32 k : at) alone &= uses[k] == 1;
        for (u32 k = at[0]; alone && k < i; k++) alone = !op_is_terminator(b->insts.data[k].op);
        if (!alone || !opt_may(o, OPT_LANES)) continue;
        const TypeId bits = both.type;
        const Operand limit = up.constant, value = x.value;
        b->insts.data[at[0]] = make_inst(OP_BITCAST, bits, value, x.type);
        b->insts.data[at[1]] = make_inst(OP_AND, bits, op_value(at[0] + 1), number_everywhere(m, bits, elem == T_FLOAT ? 0x7FFFFFFF : 0x7FFFFFFFFFFFFFFF));
        b->insts.data[at[2]] = make_inst(OP_BITCAST, x.type, op_value(at[1] + 1), bits);
        Inst asked = make_inst(OP_FCMP, x.type, op_value(at[2] + 1), limit);
        asked.sub = up.predicate;
        b->insts.data[at[3]] = asked;
        b->insts.data[i] = make_inst(OP_SEXT, bits, op_value(at[3] + 1), type_vector(m, T_I1, m->types.data[bits].count));
        for (DebugNote& note : b->notes) {
            for (const u32 k : at) {
                if (note.value == op_value(k + 1)) note.value = 0;
            }
        }
    }
}

}  // namespace

bool opt_lanes(Opt* o, Body* b, Body* out) {
    Module* m = o->m;
    if (opt_on(o, OPT_LANES)) ask_distance(o, b);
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
