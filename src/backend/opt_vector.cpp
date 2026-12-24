// Vectors of integers: the bits of constants, and lanes chosen by a comparison.
//
// SSE code chooses lanes with masks: "b ^ (mask & (a ^ b))", or "(mask & a) | (~mask & b)", where `mask` is what a
// comparison gave. Both are a select, which the code generator makes one instruction of where the processor has it, and
// the usual three where not. A product with 1 or -1, as chosen by a comparison or a sign, only turns signs. What the constants in such code do to bits known from other constants is worked out here.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

const Inst* made_by(const Body* b, Operand o) { return is_value(o) ? &b->insts.data[op_payload(o) - 1] : nullptr; }

// `o` before its bits were given other types.
Operand bare(const Module* m, const Body* b, Operand o) {
    for (const Inst* x = made_by(b, o); x && x->op == OP_BITCAST && m->types.data[x->b].kind == TY_VECTOR; x = made_by(b, o)) o = x->a;
    return o;
}

// The 16 bytes of a constant.
bool bits_of_vector(Module* m, Operand o, TypeId t, u64* bits) {
    return !is_value(o) && number_bytes(m, o, t, reinterpret_cast<u8*>(bits));
}
bool are(const u64* bits, u64 v) { return bits[0] == v && bits[1] == v; }

// An instruction `op` with a constant as its second operand, and those bits.
const Inst* with_constant(Module* m, const Body* b, Operand o, u8 op, u64* bits) {
    const Inst* x = made_by(b, bare(m, b, o));
    return x && x->op == op && type_size(m, x->type) == 16 && bits_of_vector(m, x->b, x->type, bits) ? x : nullptr;
}

// The comparison whose lanes, all ones or all zeroes, `o` is; `*opposite` when it is the other way round.
const Inst* mask_from(Module* m, const Body* b, Operand o, bool* opposite) {
    *opposite = false;
    u64 bits[2] = {};
    if (const Inst* x = with_constant(m, b, o, OP_XOR, bits); x && are(bits, ~u64{0})) {
        *opposite = true;
        o = x->a;
    }
    const Inst* x = made_by(b, bare(m, b, o));
    if (!x || x->op != OP_SEXT || type_size(m, x->type) != 16) return nullptr;
    const Type from = m->types.data[x->b];
    return from.kind == TY_VECTOR && from.elem == T_I1 ? x : nullptr;
}

}  // namespace

Operand fold_vector_int(Module* m, Body* b, Inst* inst) {
    const TypeId t = inst->type;
    const u8 op = inst->op;
    if (type_size(m, t) != 16 || m->types.data[t].elem == T_I1 || (op != OP_AND && op != OP_OR && op != OP_XOR)) return 0;
    alignas(8) u64 x[2] = {}, y[2] = {}, inner[2] = {};
    const auto constant = [&](u64 low, u64 high) {
        const u64 both[2] = {low, high};
        return number_of_bytes(m, t, reinterpret_cast<const u8*>(both));
    };
    const bool has_x = bits_of_vector(m, inst->a, t, x);
    bool has_y = bits_of_vector(m, inst->b, t, y);
    if (has_x && has_y) {
        for (u32 k = 0; k < 2; k++) x[k] = op == OP_AND ? x[k] & y[k] : op == OP_OR ? x[k] | y[k] : x[k] ^ y[k];
        return constant(x[0], x[1]);
    }
    if (has_x) {
        const Operand first = inst->a;
        inst->a = inst->b;
        inst->b = first;
        y[0] = x[0];
        y[1] = x[1];
        has_y = true;
    }
    if (!has_y) {
        if (is_value(inst->a) && inst->a == inst->b) return op == OP_XOR ? op_const(C_ZERO) : inst->a;
        if (op != OP_AND) return 0;
        // ((x & k) ^ n) & x: where x is one, k ^ n.
        for (u32 side = 0; side < 2; side++) {
            const Operand other = side ? inst->a : inst->b;
            const Inst* turned = with_constant(m, b, side ? inst->b : inst->a, OP_XOR, y);
            const Inst* some = turned ? with_constant(m, b, turned->a, OP_AND, inner) : nullptr;
            if (!some || !is_value(other) || bare(m, b, some->a) != bare(m, b, other)) continue;
            const Operand kept = constant(y[0] ^ inner[0], y[1] ^ inner[1]);
            if (kept) *inst = make_inst(OP_AND, t, other, kept);
            return 0;
        }
        return 0;
    }
    if (are(y, 0)) return op == OP_AND ? op_const(C_ZERO) : inst->a;
    if (are(y, ~u64{0}) && op != OP_XOR) return op == OP_AND ? inst->a : inst->b;
    // Two constants, one after the other.
    const Inst* first = made_by(b, inst->a);
    if (first && first->op == op && first->type == t && bits_of_vector(m, first->b, t, inner)) {
        for (u32 k = 0; k < 2; k++) y[k] = op == OP_AND ? y[k] & inner[k] : op == OP_OR ? y[k] | inner[k] : y[k] ^ inner[k];
        if (const Operand both = constant(y[0], y[1])) *inst = make_inst(op, t, first->a, both);
    }
    return 0;
}

bool find_lane_choice(Module* m, const Body* b, const Inst& inst, LaneChoice* out) {
    const TypeId t = inst.type;
    if ((inst.op != OP_OR && inst.op != OP_XOR) || m->types.data[t].kind != TY_VECTOR || type_size(m, t) != 16) return false;
    const auto part = [&](Operand o, u8 op) {
        const Inst* x = made_by(b, bare(m, b, o));
        return x && x->op == op && m->types.data[x->type].kind == TY_VECTOR ? x : nullptr;
    };
    const auto take = [&](const Inst* mask, Operand yes, TypeId yes_type, Operand no, TypeId no_type) {
        out->mask = op_value(static_cast<u32>(mask - b->insts.data) + 1);
        out->condition = mask->a;
        out->condition_type = mask->b;
        out->type = mask->type;
        out->yes = yes;
        out->yes_type = yes_type;
        out->no = no;
        out->no_type = no_type;
        return true;
    };
    bool opposite = false, other_opposite = false;
    if (inst.op == OP_OR) {
        const Inst *p = part(inst.a, OP_AND), *q = part(inst.b, OP_AND);
        if (!p || !q) return false;
        for (u32 k = 0; k < 4; k++) {
            const Inst *mask = mask_from(m, b, k & 1 ? p->b : p->a, &opposite), *other = mask_from(m, b, k & 2 ? q->b : q->a, &other_opposite);
            if (!mask || !other || mask->a != other->a || mask->type != other->type || opposite == other_opposite) continue;
            const Operand in_p = k & 1 ? p->a : p->b, in_q = k & 2 ? q->a : q->b;
            return opposite ? take(mask, in_q, q->type, in_p, p->type) : take(mask, in_p, p->type, in_q, q->type);
        }
        return false;
    }
    for (u32 k = 0; k < 4; k++) {
        const Inst* both = part(k & 1 ? inst.b : inst.a, OP_AND);
        const Operand no = k & 1 ? inst.a : inst.b;
        const Inst* mask = both ? mask_from(m, b, k & 2 ? both->b : both->a, &opposite) : nullptr;
        const Inst* apart = mask ? part(k & 2 ? both->a : both->b, OP_XOR) : nullptr;
        if (!apart) continue;
        for (u32 side = 0; side < 2; side++) {
            const Operand yes = side ? apart->b : apart->a, same = side ? apart->a : apart->b;
            u64 x[2] = {}, y[2] = {};
            const bool is_no = is_value(no) ? is_value(same) && bare(m, b, same) == bare(m, b, no)
                                            : bits_of_vector(m, no, t, x) && bits_of_vector(m, same, apart->type, y) && x[0] == y[0] && x[1] == y[1];
            if (is_no) return opposite ? take(mask, no, t, yes, apart->type) : take(mask, yes, apart->type, no, t);
        }
    }
    return false;
}

bool find_sign_choice(Module* m, const Body* b, const Inst& inst, SignChoice* out) {
    const Type of = m->types.data[inst.type];
    if (inst.op != OP_FMUL || of.kind != TY_VECTOR || type_size(m, inst.type) != 16 || (of.elem != T_FLOAT && of.elem != T_DOUBLE)) return false;
    const u64 sign = of.elem == T_FLOAT ? 0x8000000080000000 : u64{1} << 63, one = of.elem == T_FLOAT ? 0x3F8000003F800000 : 0x3FF0000000000000;
    for (u32 side = 0; side < 2; side++) {
        const Operand by = side ? inst.a : inst.b;
        alignas(8) u64 ones[2] = {}, kept[2] = {};
        const Inst* number = with_constant(m, b, by, OP_XOR, ones);
        if (!number) number = with_constant(m, b, by, OP_OR, ones);
        const Inst* signs = number && (ones[0] & ~sign) == one && (ones[1] & ~sign) == one ? with_constant(m, b, number->a, OP_AND, kept) : nullptr;
        if (!signs || ((kept[0] | kept[1]) & ~sign) || signs->type != number->type || (number->op == OP_OR && !(ones[0] == one && ones[1] == one))) continue;
        const u64 turned[2] = {ones[0] & sign, ones[1] & sign};
        out->x = side ? inst.b : inst.a;
        out->signs = number->a;
        out->turned = number_of_bytes(m, number->type, reinterpret_cast<const u8*>(turned));
        out->type = number->type;
        return out->turned != 0;
    }
    return false;
}

}  // namespace uc::be
