// Folding: what an instruction is known to be from its operands alone.
//
// Only what holds for every value: floating point is computed as the program would, to the last bit, and a
// result that is not defined (a shift by too much, a division by zero) is left to the program.
#include "backend/opt_body.h"
#include "base/hash.h"

#include <bit>
#include <cmath>

namespace uc::be {

// ---- constants ------------------------------------------------------------------------------------

u32 int_bits(const Module* m, TypeId t) {
    const Type& type = m->types.data[t];
    return type.kind == TY_INT ? static_cast<u32>(type.count) : type.kind == TY_PTR ? 64 : 0;
}

namespace {

i64 extend(u64 v, u32 bits) {
    if (bits == 1) return static_cast<i64>(v & 1);
    return bits >= 64 ? static_cast<i64>(v) : static_cast<i64>(v << (64 - bits)) >> (64 - bits);
}

}  // namespace

bool int_value(const Module* m, Operand o, TypeId t, i64* out) {
    u32 bits = int_bits(m, t);
    if (!bits || bits > 64) return false;
    if (op_kind(o) == OPK_IMM) {
        *out = extend(static_cast<u64>(op_imm_value(o)), bits);
        return true;
    }
    if (op_kind(o) != OPK_CONST) return false;
    const Const& k = m->consts.data[op_payload(o)];
    if (k.kind == CK_INT) *out = extend(k.bits, bits);
    else if (k.kind == CK_ZERO) *out = 0;
    else return false;
    return true;
}

Operand int_operand(Module* m, TypeId t, i64 value) {
    u32 bits = int_bits(m, t);
    value = extend(static_cast<u64>(value), bits);
    if (fits_imm(value) && (m->types.data[t].kind != TY_PTR || value == 0)) return op_imm(value);
    Const c = {};
    c.kind = CK_INT;
    c.type = t;
    c.bits = static_cast<u64>(value) & mask_of(bits);
    // (The same number is often asked for again at once.)
    u32 n = m->consts.count;
    for (u32 k = n; k-- > C_FIXED_COUNT && k + 16 > n;) {
        const Const& old = m->consts.data[k];
        if (old.kind == CK_INT && old.type == t && old.bits == c.bits) return op_const(k);
    }
    return op_const(m->consts.push(c));
}

bool float_value(const Module* m, Operand o, TypeId t, u64* bits) {
    if ((t != T_FLOAT && t != T_DOUBLE) || op_kind(o) != OPK_CONST) return false;
    const Const& k = m->consts.data[op_payload(o)];
    if (k.kind == CK_FP) *bits = k.bits;
    else if (k.kind == CK_ZERO) *bits = 0;
    else return false;
    return true;
}

Operand float_operand(Module* m, TypeId t, u64 bits) {
    Const c = {};
    c.kind = CK_FP;
    c.type = t;
    c.bits = bits;
    u32 n = m->consts.count;
    for (u32 k = n; k-- > C_FIXED_COUNT && k + 16 > n;) {
        const Const& old = m->consts.data[k];
        if (old.kind == CK_FP && old.type == t && old.bits == bits) return op_const(k);
    }
    return op_const(m->consts.push(c));
}

namespace {

// The bytes that say what constant `k` is, besides its kind and type. False: it is not looked at further. (Of the numbers of a vector
// each is the first of its kind already.)
bool constant_bytes(Opt* o, const Const& k, const void** bytes, u64* size) {
    Module* m = o->m;
    const Type& type = m->types.data[k.type];
    switch (k.kind) {
        case CK_INT: case CK_FP: *bytes = &k.bits, *size = sizeof(k.bits); return true;
        case CK_ADDR: *bytes = &m->addrs.data[k.bits], *size = sizeof(ConstAddr); return true;
        case CK_BYTES: *bytes = m->data.data + k.bits, *size = type.count * type_store_size(m, type.elem); return type.kind == TY_VECTOR;
        case CK_AGG: *bytes = m->const_elems.data + k.bits, *size = type.count * sizeof(Operand); return type.kind == TY_VECTOR;
        default: return false;
    }
}

}  // namespace

Operand one_constant(Opt* o, Operand c) {
    Module* m = o->m;
    const u32 at = op_payload(c);
    if (at < C_FIXED_COUNT) return c;
    if (!o->same_const.arena) {
        o->same_const.init(&m->misc, m->consts.count + 64);
        o->const_index.init(&m->misc, 256);
    }
    if (at >= o->same_const.count) {
        const u32 more = m->consts.count - o->same_const.count;
        memset(o->same_const.push_n(more), 0, u64{more} * sizeof(u32));
    }
    if (const u32 known = o->same_const.data[at]) return op_const(known - 1);
    const Const k = m->consts.data[at];
    if (k.kind == CK_AGG && m->types.data[k.type].kind == TY_VECTOR) {
        // (In place: it is the same constant with these.)
        for (u64 n = 0; n < m->types.data[k.type].count; n++) {
            Operand* elem = &m->const_elems.data[k.bits + n];
            if (op_kind(*elem) == OPK_CONST) *elem = one_constant(o, *elem);
        }
    }
    const void* bytes = nullptr;
    u64 size = 0;
    u32 found = at;
    if (constant_bytes(o, k, &bytes, &size)) {
        const u64 hash = hash_bytes(bytes, size, (u64{k.type} << 8) | k.kind);
        found = o->const_index.find(hash, [&](u32 other) {
            const Const& there = m->consts.data[other];
            const void* its = nullptr;
            u64 its_size = 0;
            return there.kind == k.kind && there.type == k.type && constant_bytes(o, there, &its, &its_size) && its_size == size && memcmp(its, bytes, size) == 0;
        });
        if (found == HashIndex::kNone) {
            found = at;
            o->const_index.add(hash, at);
        }
    }
    o->same_const.data[at] = found + 1;
    return op_const(found);
}

void address_of(const Module* m, const Inst* insts, Operand address, Operand* base, i64* offset) {
    i64 at = 0;
    while (is_value(address)) {
        const Inst& inst = insts[op_payload(address) - 1];
        i64 by = 0;
        if (inst.op != OP_PTRADD || !int_value(m, inst.b, inst.type, &by)) break;
        at = static_cast<i64>(static_cast<u64>(at) + static_cast<u64>(by));
        address = inst.a;
    }
    *base = address;
    *offset = at;
}

i64 bytes_before(const Module* m, const Inst* insts, Operand address) {
    i64 at = 0, most = 0;
    while (is_value(address)) {
        const Inst& inst = insts[op_payload(address) - 1];
        i64 by = 0;
        if (inst.op != OP_PTRADD || !(inst.flags & GEP_INBOUNDS) || !int_value(m, inst.b, inst.type, &by) || by > INT32_MAX || by < INT32_MIN) break;
        at += by;
        most = max_of(most, at);
        address = inst.a;
    }
    return most;
}

bool is_further_on(const Module* m, const Inst* insts, const u32* extra, Operand base, i64 offset, u64 size, i64 ahead) {
    if (size > INT32_MAX || offset + static_cast<i64>(size) > ahead) return false;
    if (is_value(base)) {
        const Inst& inst = insts[op_payload(base) - 1];
        if (inst.op != OP_CALL) return inst.op == OP_ALLOCA;
        const Operand callee = reinterpret_cast<const CallWords*>(extra + inst.a)->callee;
        return op_kind(callee) == OPK_GLOBAL && m->symbols.data[op_payload(callee)].intrinsic == I_THREAD_VARIABLE;
    }
    return op_kind(base) == OPK_GLOBAL && m->symbols.data[op_payload(base)].kind == SYM_VARIABLE;
}

bool compare_ints(u8 predicate, i64 a, i64 b) {
    u64 ua = static_cast<u64>(a), ub = static_cast<u64>(b);
    switch (predicate) {
        case P_EQ: return a == b;
        case P_NE: return a != b;
        case P_UGT: return ua > ub;
        case P_UGE: return ua >= ub;
        case P_ULT: return ua < ub;
        case P_ULE: return ua <= ub;
        case P_SGT: return a > b;
        case P_SGE: return a >= b;
        case P_SLT: return a < b;
        default: return a <= b;
    }
}

void numbers_of(u8 predicate, u64 k, u32 bits, bool wanted, u64* first, u64* count) {
    const u64 mask = mask_of(bits), lowest = u64{1} << (bits - 1);  // (the lowest signed one)
    const u64 below = (k - lowest) & mask;                          // how many signed ones are less than k
    switch (predicate) {
        case P_EQ: case P_NE: *first = k, *count = 1; break;
        case P_ULT: case P_UGE: *first = 0, *count = k; break;
        case P_ULE: case P_UGT: *first = 0, *count = k + 1; break;
        case P_SLT: case P_SGE: *first = lowest, *count = below; break;
        default: *first = lowest, *count = below + 1; break;  // P_SLE and P_SGT
    }
    const bool other = predicate == P_NE || predicate == P_UGE || predicate == P_UGT || predicate == P_SGE || predicate == P_SGT;
    if (other != wanted) return;
    *first = (*first + *count) & mask;
    *count = mask - *count + 1;
}

bool one_row(const u64* first, const u64* count, u64 mask, u64* start, u64* together) {
    if (!count[0] || !count[1] || count[0] > mask || count[1] > mask) return false;  // (none, or all)
    for (u32 n = 0; n < 2; n++) {
        // (Where the second starts in the first, or right after it.)
        const u64 after = (first[1 - n] - first[n]) & mask;
        if (after > count[n]) continue;
        *start = first[n];
        *together = max_of(count[n], after + count[1 - n]);
        return count[1 - n] <= mask - after;  // (not all of them)
    }
    return false;
}

bool row_question(u64 start, u64 together, u64 mask, u8* predicate, u64* with) {
    const u64 lowest = (mask >> 1) + 1, end = (start + together) & mask;  // (the lowest signed one, and the first after them)
    if (together == 1) return *predicate = P_EQ, *with = start, true;
    if (together == mask) return *predicate = P_NE, *with = (start - 1) & mask, true;
    if (start == 0) return *predicate = P_ULT, *with = together, true;
    if (end == 0) return *predicate = P_UGE, *with = start, true;
    if (start == lowest) return *predicate = P_SLT, *with = end, true;
    if (end == lowest) return *predicate = P_SGE, *with = start, true;
    return false;
}

// ---- folding --------------------------------------------------------------------------------------

namespace {

struct Folder {
    Opt* o;
    Module* m;
    Body* b;
    Inst* inst;
};

const Inst* made_by(const Folder* f, Operand o) { return is_value(o) ? &f->b->insts.data[op_payload(o) - 1] : nullptr; }

// The bits of integer `o` that may be set; the others are known to be zero.
u64 bits_of(const Folder* f, Operand o, TypeId t, u32 depth) {
    const u32 bits = int_bits(f->m, t);
    const u64 all = bits > 64 ? ~u64{0} : mask_of(bits);
    i64 v = 0;
    if (bits > 64) return all;
    if (int_value(f->m, o, t, &v)) return static_cast<u64>(v) & all;
    const Inst* x = made_by(f, o);
    if (!x || depth == 5 || f->m->types.data[t].kind != TY_INT) return all;
    auto by_known = [&]() { return int_value(f->m, x->b, t, &v) && v >= 0 && v < static_cast<i64>(bits); };
    switch (x->op) {
        case OP_ZEXT: return f->m->types.data[x->b].kind == TY_INT ? bits_of(f, x->a, x->b, depth + 1) & all : all;
        case OP_TRUNC: return bits_of(f, x->a, x->b, depth + 1) & all;
        case OP_AND: return bits_of(f, x->a, t, depth + 1) & bits_of(f, x->b, t, depth + 1);
        case OP_OR: case OP_XOR: return bits_of(f, x->a, t, depth + 1) | bits_of(f, x->b, t, depth + 1);
        case OP_SHL: return by_known() ? (bits_of(f, x->a, t, depth + 1) << v) & all : all;
        case OP_LSHR: return by_known() ? bits_of(f, x->a, t, depth + 1) >> v : all;
        case OP_ADD: case OP_MUL: {
            // As many as the largest result has, when no result is cut off.
            const u64 a = bits_of(f, x->a, t, depth + 1), b = a == all ? all : bits_of(f, x->b, t, depth + 1);
            if (x->op == OP_ADD) return b > all - a ? all : mask_of(static_cast<u32>(std::bit_width(a + b)));
            return a && b > all / a ? all : mask_of(static_cast<u32>(std::bit_width(a * b)));
        }
        case OP_CALL: {
            const CallWords* call = call_words(f->b->extra.data, *x);
            if (!(callee_flags(f->o, call) & SYM_COUNTS)) return all;
            // (All of them, if there may be no bit that is set, or not to count.)
            const CallArg* args = reinterpret_cast<const CallArg*>(call + 1);
            const bool never_all = call->arg_count == 2 && int_value(f->m, args[1].value, T_I1, &v) && v != 0;
            return mask_of(static_cast<u32>(std::bit_width(never_all ? bits - 1 : bits)));
        }
        case OP_SELECT: {
            const u32* sides = f->b->extra.data + x->b;
            return bits_of(f, sides[0], t, depth + 1) | bits_of(f, sides[1], t, depth + 1);
        }
        case OP_PHI:
            if (const u64 most = phi_most(x->flags); most != ~u64{0}) return mask_of(static_cast<u32>(std::bit_width(most)));
            return x->flags & PHI_NOT_NEGATIVE ? all >> 1 : all;
        default: return all;
    }
}

// The largest that integer `o` may be, as an unsigned number.
u64 most_of(const Folder* f, Operand o, TypeId t, u32 depth) {
    const u64 most = bits_of(f, o, t, 0);
    const Inst* x = made_by(f, o);
    if (!x || depth == 3 || f->m->types.data[t].kind != TY_INT) return most;
    i64 by = 0;
    if (x->op == OP_SELECT) {
        const u32* sides = f->b->extra.data + x->b;
        return min_of(most, max_of(most_of(f, sides[0], t, depth + 1), most_of(f, sides[1], t, depth + 1)));
    }
    if (x->op == OP_UREM && int_value(f->m, x->b, t, &by) && by > 0) return min_of(most, static_cast<u64>(by) - 1);
    if (x->op == OP_ZEXT && f->m->types.data[x->b].kind == TY_INT && int_bits(f->m, x->b) <= 64) return min_of(most, most_of(f, x->a, x->b, depth + 1));
    if (x->op == OP_PHI) return min_of(most, phi_most(x->flags));
    return most;
}

u32 low_bits(const Folder* f, Operand o, TypeId t) {
    const u32 bits = int_bits(f->m, t);
    return bits > 64 ? bits : static_cast<u32>(std::bit_width(bits_of(f, o, t, 0)));
}

// A value whose bits under `wanted` are the same as those of `o`: without what was put beside them.
Operand only_for(const Folder* f, Operand o, TypeId t, u64 wanted) {
    for (u32 steps = 0; steps < 8; steps++) {
        const Inst* x = made_by(f, o);
        if (!x || (x->op != OP_AND && x->op != OP_OR && x->op != OP_XOR)) return o;
        i64 v = 0;
        if (x->op == OP_AND) {
            if (!int_value(f->m, x->b, t, &v) || (static_cast<u64>(v) & wanted) != wanted) return o;
            o = x->a;
        } else if ((bits_of(f, x->b, t, 2) & wanted) == 0) {
            o = x->a;
        } else if ((bits_of(f, x->a, t, 2) & wanted) == 0) {
            o = x->b;
        } else {
            return o;
        }
    }
    return o;
}

bool compare_float(u8 predicate, double a, double b) {
    bool unordered = a != a || b != b;
    switch (predicate) {
        case P_FALSE: return false;
        case P_OEQ: return !unordered && a == b;
        case P_OGT: return !unordered && a > b;
        case P_OGE: return !unordered && a >= b;
        case P_OLT: return !unordered && a < b;
        case P_OLE: return !unordered && a <= b;
        case P_ONE: return !unordered && a != b;
        case P_ORD: return !unordered;
        case P_UEQ: return unordered || a == b;
        case P_FUGT: return unordered || a > b;
        case P_FUGE: return unordered || a >= b;
        case P_FULT: return unordered || a < b;
        case P_FULE: return unordered || a <= b;
        case P_UNE: return unordered || a != b;
        case P_UNO: return unordered;
        default: return true;
    }
}

}  // namespace

u8 opposite(u8 predicate) {
    static constexpr u8 of[] = {P_NE, P_EQ, P_ULE, P_ULT, P_UGE, P_UGT, P_SLE, P_SLT, P_SGE, P_SGT,
                                P_TRUE, P_UNE, P_FULE, P_FULT, P_FUGE, P_FUGT, P_UEQ, P_UNO, P_ONE, P_OLE, P_OLT, P_OGE, P_OGT, P_OEQ, P_ORD, P_FALSE};
    return of[predicate];
}

u8 swapped(u8 predicate) {
    static constexpr u8 of[] = {P_EQ, P_NE, P_ULT, P_ULE, P_UGT, P_UGE, P_SLT, P_SLE, P_SGT, P_SGE};
    return of[predicate];
}

namespace {

double as_double(TypeId t, u64 bits) { return t == T_FLOAT ? static_cast<double>(std::bit_cast<float>(static_cast<u32>(bits))) : std::bit_cast<double>(bits); }
u64 float_bits(TypeId t, double v) { return t == T_FLOAT ? std::bit_cast<u32>(static_cast<float>(v)) : std::bit_cast<u64>(v); }

// Both operands are constants.
bool compute(u8 op, u32 bits, i64 a, i64 b, i64* out) {
    u64 mask = mask_of(bits), ua = static_cast<u64>(a) & mask, ub = static_cast<u64>(b) & mask;
    if (bits == 1) a = -a, b = -b;
    switch (op) {
        case OP_ADD: *out = static_cast<i64>(ua + ub); return true;
        case OP_SUB: *out = static_cast<i64>(ua - ub); return true;
        case OP_MUL: *out = static_cast<i64>(ua * ub); return true;
        case OP_AND: *out = static_cast<i64>(ua & ub); return true;
        case OP_OR: *out = static_cast<i64>(ua | ub); return true;
        case OP_XOR: *out = static_cast<i64>(ua ^ ub); return true;
        case OP_SHL: *out = static_cast<i64>(ub < bits ? ua << ub : 0); return ub < bits;
        case OP_LSHR: *out = static_cast<i64>(ub < bits ? ua >> ub : 0); return ub < bits;
        case OP_ASHR: *out = ub < bits ? a >> ub : 0; return ub < bits;
        case OP_UDIV: *out = ub ? static_cast<i64>(ua / ub) : 0; return ub != 0;
        case OP_UREM: *out = ub ? static_cast<i64>(ua % ub) : 0; return ub != 0;
        case OP_SDIV: case OP_SREM:
            if (b == 0 || b == -1) return false;
            *out = op == OP_SDIV ? a / b : a % b;
            return true;
        default: return false;
    }
}

bool commutes(u8 op) { return op == OP_ADD || op == OP_MUL || op == OP_AND || op == OP_OR || op == OP_XOR || op == OP_FADD || op == OP_FMUL; }

// How many of the high bits of `o` are the same as its sign, at least, the sign included.
u32 sign_bits(const Folder* f, Operand o, TypeId t) {
    const u32 bits = int_bits(f->m, t);
    const Inst* x = made_by(f, o);
    if (x && x->op == OP_SEXT && int_bits(f->m, x->b)) return bits - int_bits(f->m, x->b) + 1;
    return max_of(bits - low_bits(f, o, t), 1u);
}

// The number that `x` is a multiple of `by` of, when it is 0 only if that number is, or 0: nothing was lost at the top.
Operand times_what(const Folder* f, const Inst* x, i64* by) {
    if (!x || (x->op != OP_SHL && x->op != OP_MUL) || !int_value(f->m, x->b, x->type, by) || *by <= 0) return 0;
    const u32 bits = int_bits(f->m, x->type);
    if (x->op == OP_SHL && *by >= static_cast<i64>(bits) - 1) return 0;
    const u32 grows = x->op == OP_SHL ? static_cast<u32>(*by) : static_cast<u32>(std::bit_width(static_cast<u64>(*by)));
    if (!(x->flags & (F_NUW | F_NSW)) && sign_bits(f, x->a, x->type) <= grows) return 0;
    if (x->op == OP_SHL) *by = i64{1} << *by;
    return x->a;
}

// An address as what it was made from, a number of `scale` bytes each and a distance; `index` is 0 when there is none.
struct Place {
    Operand base, index;
    i64 scale, distance;
    bool inside;  // the number times the scale did not go around
};
UC_ASSERT_PLAIN_DATA(Place);

// (`numbers`: also takes one apart that a number was added to.)
Place place_of(const Folder* f, Operand address, bool numbers) {
    Module* m = f->m;
    Place p = {};
    address_of(m, f->b->insts.data, address, &p.base, &p.distance);
    const Inst* x = made_by(f, p.base);
    if (!x || !numbers) return p;
    Operand from = 0;
    if (x->op == OP_PTRADD && x->type == T_I64) {
        from = x->a;
        p.index = x->b;
        p.scale = 1;
        p.inside = true;
    } else if (x->op == OP_GEP && x->b == 1) {
        const u32* words = f->b->extra.data + x->a;
        const u64 size = type_size(m, x->type);
        if (words[1] != T_I64 || size == 0 || size > 1u << 30) return p;
        from = words[0];
        p.index = words[2];
        p.scale = static_cast<i64>(size);
        p.inside = (x->flags & (GEP_INBOUNDS | GEP_NUSW)) != 0;
    } else {
        return p;
    }
    i64 more = 0;
    address_of(m, f->b->insts.data, from, &p.base, &more);
    p.distance = static_cast<i64>(static_cast<u64>(p.distance) + static_cast<u64>(more));
    return p;
}

// Two addresses made from one, with as little beside it as there can be. False when they are not.
bool places_of(const Folder* f, Operand a, Operand b, Place* p, Place* q) {
    for (u32 way = 0; way < 4; way++) {
        *p = place_of(f, a, (way & 1) != 0);
        *q = place_of(f, b, (way & 2) != 0);
        if (p->base == q->base) return true;
    }
    return false;
}

// The distance between two of them: "end - begin".
Operand fold_distance(Folder* f, const Inst* x, const Inst* y) {
    Module* m = f->m;
    Place p = {}, q = {};
    if (!places_of(f, x->a, y->a, &p, &q)) return 0;
    const i64 distance = static_cast<i64>(static_cast<u64>(p.distance) - static_cast<u64>(q.distance));
    const bool alike = p.index == q.index && p.scale == q.scale;
    if (alike) return int_operand(m, T_I64, distance);
    if (q.index || distance != 0) return 0;
    if (p.scale == 1) return p.index;
    const bool shift = is_pow2(static_cast<u64>(p.scale));
    Inst made = make_inst(shift ? OP_SHL : OP_MUL, T_I64, p.index, int_operand(m, T_I64, shift ? std::countr_zero(static_cast<u64>(p.scale)) : p.scale));
    made.flags = p.inside ? F_NSW : 0;
    *f->inst = made;
    return 0;
}

// Only these bits of the first operand matter. True when a number made with less work, which has the same, took its place.
bool keep_wanted(Folder* f, TypeId t, u64 wanted) {
    const Operand less = only_for(f, f->inst->a, t, wanted);
    if (less == f->inst->a) return false;
    f->inst->a = less;
    f->inst->flags = 0;
    return true;
}

// "all & ~some" is "all ^ some" when `all` has every bit that `some` has.
Operand fold_and_not(Folder* f, TypeId t, u32 bits) {
    Module* m = f->m;
    Inst* inst = f->inst;
    i64 b = 0;
    for (u32 swap = 0; swap < 2; swap++) {
        const Operand all = swap ? inst->b : inst->a;
        const Inst* opposite = made_by(f, swap ? inst->a : inst->b);
        if (!opposite || opposite->op != OP_XOR || !int_value(m, opposite->b, t, &b) || b != (bits == 1 ? 1 : -1)) continue;
        const Inst *wide = made_by(f, all), *some = made_by(f, opposite->a);
        const auto has = [&](Operand o) { return is_value(o) && (o == all || (wide && wide->op == OP_OR && (wide->a == o || wide->b == o))); };
        if (!has(opposite->a) && (!some || some->op != OP_AND || (!has(some->a) && !has(some->b)))) continue;
        *inst = make_inst(OP_XOR, t, all, opposite->a);
        return 0;
    }
    return 0;
}

// One value less another.
Operand fold_difference(Folder* f, TypeId t, u32 bits) {
    Module* m = f->m;
    Inst* inst = f->inst;
    i64 b = 0;
    const Inst *x = made_by(f, inst->a), *y = made_by(f, inst->b);
    if (x && y && x->op == OP_PTRTOINT && y->op == OP_PTRTOINT && t == T_I64) return fold_distance(f, x, y);
    if (x && x->op == OP_ADD && (x->a == inst->b || x->b == inst->b)) return x->a == inst->b ? x->b : x->a;
    if (y && y->op == OP_SUB && y->a == inst->a) return y->b;
    // The distance of a number from itself with a constant added, as `Num - (Num - 1)` when the last element of an array goes.
    const bool wider = x && y && x->op == OP_SEXT && y->op == OP_SEXT && x->b == y->b;
    const auto without_added = [&](Operand o, i64* added) {
        const Inst* sum = made_by(f, o);
        if (!sum || sum->op != OP_ADD || (wider && !(sum->flags & F_NSW)) || !int_value(m, sum->b, sum->type, added)) return o;
        return sum->a;
    };
    i64 more = 0, less = 0;
    if (without_added(wider ? x->a : inst->a, &more) == without_added(wider ? y->a : inst->b, &less)) {
        return int_operand(m, t, extend(static_cast<u64>(more) - static_cast<u64>(less), bits));
    }
    // (Without some of its bits.)
    if (y && y->op == OP_AND && y->a == inst->a && int_value(m, y->b, t, &b)) *inst = make_inst(OP_AND, t, inst->a, int_operand(m, t, extend(~static_cast<u64>(b), bits)));
    return 0;
}

// An operation whose second operand is no constant.
Operand fold_two_values(Folder* f, TypeId t, u32 bits) {
    Module* m = f->m;
    Inst* inst = f->inst;
    if (inst->op == OP_AND) return fold_and_not(f, t, bits);
    if (inst->op == OP_SUB) return fold_difference(f, t, bits);
    // Two parts of one number put together again.
    const Inst *x = made_by(f, inst->a), *y = made_by(f, inst->b);
    i64 a = 0, b = 0;
    if (inst->op == OP_ADD) {
        if (x && x->op == OP_SUB && x->b == inst->b) return x->a;
        return y && y->op == OP_SUB && y->b == inst->a ? y->a : 0;
    }
    if (inst->op != OP_OR || !y || y->op != OP_AND || !int_value(m, y->b, t, &b)) return 0;
    if (y->a == inst->a) return inst->a;
    if (x && x->op == OP_AND && x->a == y->a && int_value(m, x->b, t, &a)) *inst = make_inst(OP_AND, t, x->a, int_operand(m, t, a | b));
    return 0;
}

// A shift by the constant `b`.
Operand fold_shift(Folder* f, TypeId t, u32 bits, i64 b) {
    Module* m = f->m;
    Inst* inst = f->inst;
    const Inst* x = made_by(f, inst->a);
    i64 inner = 0;
    if (b == 0) return inst->a;
    if (!x || b < 0 || b >= static_cast<i64>(bits)) return 0;
    // (What was multiplied and lost nothing is divided again.)
    if (inst->op == OP_ASHR && x->op == OP_SHL && x->b == inst->b && ((x->flags & F_NSW) || sign_bits(f, x->a, t) > static_cast<u32>(b))) return x->a;
    // (No sign to move in.)
    if (inst->op == OP_ASHR && !(bits_of(f, inst->a, t, 0) & ~(mask_of(bits) >> 1))) inst->op = OP_LSHR;
    if (inst->op != OP_ASHR && keep_wanted(f, t, inst->op == OP_SHL ? mask_of(bits) >> b : (mask_of(bits) << b) & mask_of(bits))) return 0;
    // Out and back again: the low or the high bits alone.
    if (inst->op == OP_LSHR && x->op == OP_SHL && x->b == inst->b) {
        *inst = make_inst(OP_AND, t, x->a, int_operand(m, t, static_cast<i64>(mask_of(bits) >> b)));
    } else if (inst->op == OP_SHL && x->op == OP_LSHR && x->b == inst->b) {
        *inst = make_inst(OP_AND, t, x->a, int_operand(m, t, static_cast<i64>(mask_of(bits) << b)));
    } else if (const Inst* y = inst->op == OP_SHL && x->op == OP_AND && int_value(m, x->b, t, &inner) ? made_by(f, x->a) : nullptr; y && y->op == OP_LSHR && y->b == inst->b) {
        // (A bit-field that is copied to the same place in another number.)
        *inst = make_inst(OP_AND, t, y->a, int_operand(m, t, extend(static_cast<u64>(inner) << b, bits)));
    } else if (inst->op == OP_LSHR && x->op == OP_SHL && int_value(m, x->b, t, &inner) && inner > 0 && inner < static_cast<i64>(bits) &&
               bits_of(f, x->a, t, 0) >> (static_cast<i64>(bits) - inner) == 0) {
        // (Nothing was shifted out.)
        *inst = make_inst(inner > b ? OP_SHL : OP_LSHR, t, x->a, op_imm(inner > b ? inner - b : b - inner));
    } else if (x && x->op == inst->op && int_value(m, x->b, t, &inner) && inner >= 0 && b >= 0 && inner + b < static_cast<i64>(bits)) {
        inst->a = x->a;
        inst->b = int_operand(m, t, inner + b);
        inst->flags = 0;
    }
    return 0;
}

// An operation whose second operand is the constant `b`.
Operand fold_by_constant(Folder* f, TypeId t, u32 bits, i64 b) {
    Module* m = f->m;
    Inst* inst = f->inst;
    i64 ones = bits == 1 ? 1 : -1;
    const Inst* x = made_by(f, inst->a);
    i64 inner = 0;
    switch (inst->op) {
        case OP_ADD: case OP_SUB:
            if (b == 0) return inst->a;
            if (inst->op == OP_SUB) {
                inst->op = OP_ADD;
                const i64 added = extend(u64{0} - static_cast<u64>(b), bits);
                inst->flags = added != b ? static_cast<u16>(inst->flags & F_NSW) : u16{0};  // (the least number is its own negative)
                b = added;
                inst->b = int_operand(m, t, b);
            }
            if (x && x->op == OP_ADD && int_value(m, x->b, t, &inner)) {
                const i64 both = extend(static_cast<u64>(b) + static_cast<u64>(inner), bits);
                if (both == 0) return x->a;
                // (Two steps the same way that stay inside are one that does.)
                const bool inside = (inst->flags & x->flags & F_NSW) && (b < 0) == (inner < 0) && (b < 0) == (both < 0);
                b = both;
                inst->a = x->a;
                inst->b = int_operand(m, t, b);
                inst->flags = inside ? F_NSW : 0;
            }
            return 0;
        case OP_MUL:
            if (b == 0) return op_imm(0);
            if (b == 1) return inst->a;
            if (b > 0 && is_pow2(static_cast<u64>(b))) {
                inst->op = OP_SHL;
                inst->flags = static_cast<u16>(inst->flags & F_NUW);
                inst->b = op_imm(std::countr_zero(static_cast<u64>(b)));
            }
            return 0;
        case OP_AND:
            if (b == 0) return op_imm(0);
            if (b == ones) return inst->a;
            if (x && x->op == OP_AND && int_value(m, x->b, t, &inner)) {
                inst->a = x->a;
                inst->b = int_operand(m, t, b & inner);
                if ((b & inner) == 0) return op_imm(0);
            } else if (x) {
                const u64 has = bits_of(f, inst->a, t, 0);
                if ((has & static_cast<u64>(b)) == 0) return op_imm(0);
                if ((has & ~static_cast<u64>(b)) == 0) return inst->a;
                keep_wanted(f, t, static_cast<u64>(b) & mask_of(bits));
            }
            return 0;
        case OP_OR:
            if (b == 0) return inst->a;
            if (b == ones) return int_operand(m, t, ones);
            if (x && x->op == OP_OR && int_value(m, x->b, t, &inner)) {
                inst->a = x->a;
                inst->b = int_operand(m, t, b | inner);
            }
            return 0;
        case OP_XOR:
            if (b == 0) return inst->a;
            if (x && x->op == OP_XOR && int_value(m, x->b, t, &inner)) {
                if (b == inner) return x->a;
                inst->a = x->a;
                inst->b = int_operand(m, t, b ^ inner);
            } else if (bits == 1 && x && (x->op == OP_ICMP || x->op == OP_FCMP) && m->types.data[x->type].kind != TY_VECTOR) {
                // The opposite comparison.
                Inst turned = *x;
                turned.sub = opposite(x->sub);
                *inst = turned;
            }
            return 0;
        case OP_SHL: case OP_LSHR: case OP_ASHR: return fold_shift(f, t, bits, b);
        case OP_UDIV: case OP_UREM: {
            u64 by = static_cast<u64>(b) & mask_of(bits);
            if (by == 1) return inst->op == OP_UDIV ? inst->a : op_imm(0);
            if (!is_pow2(by)) return 0;
            bool divides = inst->op == OP_UDIV;
            inst->op = divides ? OP_LSHR : OP_AND;
            inst->b = divides ? op_imm(std::countr_zero(by)) : int_operand(m, t, static_cast<i64>(by - 1));
            inst->flags = 0;
            return 0;
        }
        case OP_SDIV:
            if (b == 1) return inst->a;
            // (Nothing is lost, so there is nothing to round.)
            if ((inst->flags & F_EXACT) && b > 1 && is_pow2(static_cast<u64>(b))) {
                inst->op = OP_ASHR;
                inst->b = op_imm(std::countr_zero(static_cast<u64>(b)));
            }
            return 0;
        case OP_SREM:
            if (b == 1) return op_imm(0);
            return 0;
        default: return 0;
    }
}

Operand fold_int(Folder* f) {
    Module* m = f->m;
    Inst* inst = f->inst;
    TypeId t = inst->type;
    if (m->types.data[t].kind == TY_VECTOR) return fold_vector_int(m, f->b, inst);
    if (m->types.data[t].kind != TY_INT) return 0;
    u32 bits = int_bits(m, t);
    if (bits > 64) return 0;
    if (inst->op == OP_AND || inst->op == OP_OR || inst->op == OP_XOR) {
        // (Bits nobody has set yet, as where the first field is stored among others, are zeroes.)
        if (is_undef(m, inst->a)) inst->a = int_operand(m, t, 0);
        if (is_undef(m, inst->b)) inst->b = int_operand(m, t, 0);
    }
    i64 a = 0, b = 0;
    bool has_a = int_value(m, inst->a, t, &a), has_b = int_value(m, inst->b, t, &b);
    if (has_a && has_b) {
        i64 r = 0;
        return compute(inst->op, bits, a, b, &r) ? int_operand(m, t, r) : 0;
    }
    if (commutes(inst->op) && (has_a || (!has_b && is_value(inst->a) && is_value(inst->b) && op_payload(inst->a) > op_payload(inst->b)))) {
        Operand x = inst->a;
        inst->a = inst->b;
        inst->b = x;
        bool h = has_a;
        has_a = has_b;
        has_b = h;
        b = a;
    }
    if (is_value(inst->a) && inst->a == inst->b) {
        switch (inst->op) {
            case OP_SUB: case OP_XOR: return op_imm(0);
            case OP_AND: case OP_OR: return inst->a;
            default: return 0;
        }
    }
    // Nothing moved or divided is nothing.
    if (has_a && a == 0 && inst->op >= OP_UDIV && inst->op <= OP_ASHR) return op_imm(0);
    if (has_a && inst->op == OP_SUB && a > 0 && is_pow2(static_cast<u64>(a) + 1) && (bits_of(f, inst->b, t, 0) & ~static_cast<u64>(a)) == 0) {
        // "63 - n" of an n that is no more than that: nothing is borrowed.
        *inst = make_inst(OP_XOR, t, inst->b, inst->a);
        return fold_int(f);
    }
    if (has_a && inst->op == OP_SUB && a == (bits == 1 ? 1 : -1)) {
        *inst = make_inst(OP_XOR, t, inst->b, inst->a);  // "-1 - n"
        return fold_int(f);
    }
    if (const Inst* y = has_a && a == 0 && inst->op == OP_SUB ? made_by(f, inst->b) : nullptr; y && y->op == OP_XOR && bits > 1 && int_value(m, y->b, t, &b) && b == -1) {
        *inst = make_inst(OP_ADD, t, y->a, int_operand(m, t, 1));  // "-~n"
        return fold_int(f);
    }
    return has_b ? fold_by_constant(f, t, bits, b) : fold_two_values(f, t, bits);
}

// The element of a constant vector, or 0.
Operand constant_element(const Module* m, Operand vector, u32 at) {
    if (op_kind(vector) != OPK_CONST) return 0;
    const Const& k = m->consts.data[op_payload(vector)];
    if (k.kind == CK_AGG) return m->const_elems.data[k.bits + at];
    if (k.kind == CK_ZERO || k.kind == CK_UNDEF || k.kind == CK_POISON) return vector;
    return 0;
}

// Whether every element of a vector is this one number.
bool same_float_everywhere(const Module* m, Operand vector, TypeId t, u64* bits) {
    const Type type = m->types.data[t];
    if (type.kind != TY_VECTOR || type.count > 16) return false;
    for (u32 k = 0; k < type.count; k++) {
        u64 v = 0;
        if (!float_value(m, constant_element(m, vector, k), type.elem, &v) || (k && v != *bits)) return false;
        *bits = v;
    }
    return true;
}

// A vector with the same number in every element.
Operand fold_float_vector(Folder* f) {
    Module* m = f->m;
    Inst* inst = f->inst;
    const TypeId elem = m->types.data[inst->type].elem;
    u64 b = 0;
    if ((elem != T_FLOAT && elem != T_DOUBLE) || inst->op == OP_FNEG) return 0;
    if (commutes(inst->op) && !is_value(inst->a) && is_value(inst->b)) {
        const Operand first = inst->a;
        inst->a = inst->b;
        inst->b = first;
    }
    if (!same_float_everywhere(m, inst->b, inst->type, &b)) return 0;
    const double y = as_double(elem, b);
    switch (inst->op) {
        case OP_FADD: return y == 0 && b != 0 ? inst->a : 0;
        case OP_FSUB: return b == 0 ? inst->a : 0;
        default:
            if (y == 1.0) return inst->a;
            if (y == -1.0) *inst = make_inst(OP_FNEG, inst->type, inst->a, 0);
            return 0;
    }
}

Operand fold_float(Folder* f) {
    Module* m = f->m;
    Inst* inst = f->inst;
    TypeId t = inst->type;
    // Added with the other sign is subtracted, and the other way round.
    if (const Inst* y = made_by(f, inst->b); (inst->op == OP_FADD || inst->op == OP_FSUB) && y && y->op == OP_FNEG) {
        inst->op = inst->op == OP_FADD ? OP_FSUB : OP_FADD;
        inst->b = y->a;
    } else if (const Inst* x = made_by(f, inst->a); inst->op == OP_FADD && x && x->op == OP_FNEG) {
        inst->op = OP_FSUB;
        inst->a = inst->b;
        inst->b = x->a;
    }
    if (m->types.data[t].kind == TY_VECTOR) return fold_float_vector(f);
    if (t != T_FLOAT && t != T_DOUBLE) return 0;
    u64 a = 0, b = 0;
    bool has_a = float_value(m, inst->a, t, &a);
    if (inst->op == OP_FNEG) return has_a ? float_operand(m, t, a ^ (t == T_FLOAT ? u64{1} << 31 : u64{1} << 63)) : 0;
    bool has_b = float_value(m, inst->b, t, &b);
    double x = as_double(t, a), y = as_double(t, b), r = 0;
    if (has_a && has_b) {
        // (A float's sum, product or quotient rounded once more from the double is the same number: a double has
        // more than twice the digits.)
        switch (inst->op) {
            case OP_FADD: r = x + y; break;
            case OP_FSUB: r = x - y; break;
            case OP_FMUL: r = x * y; break;
            case OP_FDIV: r = x / y; break;
            default: return 0;
        }
        if (r != r) return 0;  // (which NaN is the processor's to say)
        return float_operand(m, t, float_bits(t, r));
    }
    if (has_a && commutes(inst->op)) {
        Operand first = inst->a;
        inst->a = inst->b;
        inst->b = first;
        has_b = true;
        b = a;
        y = x;
    }
    if (!has_b) return 0;
    u64 sign = t == T_FLOAT ? u64{1} << 31 : u64{1} << 63;
    switch (inst->op) {
        case OP_FADD: return b == sign ? inst->a : 0;
        case OP_FSUB: return b == 0 ? inst->a : 0;
        case OP_FMUL: case OP_FDIV: {
            if (y == 1.0) return inst->a;
            if (y == -1.0) {
                *inst = make_inst(OP_FNEG, t, inst->a, 0);
                return 0;
            }
            if (inst->op == OP_FMUL) return 0;
            // By a power of two is times its reciprocal, which is exact.
            int exponent = 0;
            double part = std::frexp(y, &exponent);
            if ((part == 0.5 || part == -0.5) && exponent > -120 && exponent < 120) {
                inst->op = OP_FMUL;
                inst->b = float_operand(m, t, float_bits(t, 1.0 / y));
            }
            return 0;
        }
        default: return 0;
    }
}

// An address that cannot be null: of a variable, a function, or a stack slot, or of what lies further on in an object: adding to its
// address does not go over the end of the memory, also when a null pointer is one that may be used.
bool never_null(const Folder* f, Operand o) {
    Operand base = 0;
    i64 offset = 0;
    if (const Inst* made = made_by(f, o); made && made->op == OP_PTRADD && (made->flags & (GEP_INBOUNDS | GEP_NUSW | GEP_NUW)) && int_value(f->m, made->b, made->type, &offset) && offset > 0)
        return true;
    address_of(f->m, f->b->insts.data, o, &base, &offset);
    if (const Inst* made = made_by(f, base)) return made->op == OP_ALLOCA;
    if (op_kind(base) != OPK_GLOBAL || offset != 0) return false;
    return f->m->symbols.data[op_payload(base)].linkage != L_EXTERN_WEAK;
}

// "What cmpxchg found is what it was to find" is what it says itself. (Also for a weak one: the processor's never fails
// when they are the same.)
bool ask_exchange(Folder* f) {
    Inst* inst = f->inst;
    if (inst->sub != P_EQ) return false;
    for (u32 k = 0; k < 2; k++) {
        const Inst* found = made_by(f, k ? inst->b : inst->a);
        const Inst* from = found && found->op == OP_EXTRACTVALUE ? made_by(f, found->a) : nullptr;
        if (!from || from->op != OP_CMPXCHG) continue;
        const u32* words = f->b->extra.data + found->b;
        if (words[1] != 1 || words[2] != 0 || f->b->extra.data[from->a + 1] != (k ? inst->a : inst->b)) continue;
        const u32 made[3] = {words[0], 1, 1};
        const Operand exchange = found->a;
        const u32 at = f->b->extra.count;
        f->b->extra.append(made, 3);
        *inst = make_inst(OP_EXTRACTVALUE, T_I1, exchange, at);
        return true;
    }
    return false;
}

// Whether two addresses are in two objects of which one at least is a stack slot, the other that or a variable.
bool is_apart(const Folder* f, Operand a, Operand b) {
    const Operand addresses[2] = {a, b};
    Operand objects[2] = {};
    u32 slots = 0;
    for (u32 k = 0; k < 2; k++) {
        i64 offset = 0;
        address_of(f->m, f->b->insts.data, addresses[k], &objects[k], &offset);
        const Inst* made = made_by(f, objects[k]);
        u64 size = 0;
        if (made && made->op == OP_ALLOCA && fixed_alloca(f->o, *made, &size)) {
            slots++;
        } else if (op_kind(objects[k]) == OPK_GLOBAL && f->m->symbols.data[op_payload(objects[k])].kind == SYM_VARIABLE &&
                   (f->m->symbols.data[op_payload(objects[k])].flags & SF_DEFINED)) {
            size = f->m->variables.data[f->m->symbols.data[op_payload(objects[k])].body].size;
        } else {
            return false;
        }
        // (One behind the end may be where the other starts.)
        if (offset < 0 || static_cast<u64>(offset) >= size) return false;
    }
    return slots && objects[0] != objects[1];
}

Operand fold_icmp(Folder* f);

// Compares two numbers or addresses that are both not known.
Operand fold_icmp_of_two(Folder* f) {
    Module* m = f->m;
    Inst* inst = f->inst;
    const TypeId t = inst->type;
    const u32 bits = int_bits(m, t);
    if (t == T_PTR && (inst->sub == P_EQ || inst->sub == P_NE)) {
        // Two addresses made from one are the same when what was added is.
        Place p = {}, q = {};
        if (!places_of(f, inst->a, inst->b, &p, &q)) {
            if (is_apart(f, inst->a, inst->b)) return op_imm(inst->sub == P_NE);
            // Two that are as far from two others are the same when those are, as the members of two objects.
            const Inst *x = made_by(f, inst->a), *y = made_by(f, inst->b);
            i64 far = 0, too = 0;
            if (!x || !y || x->op != OP_PTRADD || y->op != OP_PTRADD || !int_value(m, x->b, x->type, &far) || !int_value(m, y->b, y->type, &too) || far != too) return 0;
            inst->a = x->a;
            inst->b = y->a;
            return fold_icmp(f);
        }
        if (p.index == q.index && p.scale == q.scale) return op_imm((p.distance == q.distance) == (inst->sub == P_EQ));
        if (p.distance != q.distance) return 0;
        const Place& more = p.index ? p : q;
        const Operand other = p.index ? q.index : 0;  // (0: none)
        if ((more.scale != 1 && !more.inside) || (other && (q.scale != p.scale || (p.scale != 1 && !q.inside)))) return 0;
        inst->type = T_I64;
        inst->a = more.index;
        inst->b = other;
        if (!other) inst->b = op_imm(0);
        return fold_icmp(f);
    }
    // Two numbers that were widened alike compare as they did before.
    const Inst *x = made_by(f, inst->a), *y = made_by(f, inst->b);
    // A number and the same with a constant added, or two of these, compare as the constants do when nothing went over the end.
    auto with_added = [&](const Inst* made, Operand of, i64* added) {
        if (!made || made->op != OP_ADD || !(made->flags & F_NSW) || !int_value(m, made->b, t, added)) return of;
        return made->a;
    };
    i64 more = 0, less = 0;
    const Operand of = with_added(x, inst->a, &more), other = with_added(y, inst->b, &less);
    if (is_value(of) && of == other && bits > 1 && (inst->sub >= P_SGT || inst->sub == P_EQ || inst->sub == P_NE)) return op_imm(compare_ints(inst->sub, more, less));
    if (!x || !y || x->op != y->op || x->b != y->b || (x->op != OP_ZEXT && x->op != OP_SEXT) || int_bits(m, x->b) < 8) return 0;
    if (x->op == OP_ZEXT && inst->sub >= P_SGT) inst->sub = static_cast<u8>(inst->sub - P_SGT + P_UGT);
    inst->a = x->a;
    inst->b = y->a;
    inst->type = x->b;
    return fold_icmp(f);
}

// The comparison is whether what `x` makes, its first side, is the constant `b`, or is not: asked of what `x` is made from instead.
// 0 when it stays a comparison, which may have changed in its place.
Operand fold_equality(Folder* f, const Inst* x, i64 b) {
    Module* m = f->m;
    Inst* inst = f->inst;
    const TypeId t = inst->type;
    const u32 bits = int_bits(m, t);
    i64 inner = 0;
    if (t == T_I1) {
        // x == true, x != false; and the two that are its opposite.
        if ((inst->sub == P_EQ) == (b != 0)) return inst->a;
        *inst = make_inst(OP_XOR, T_I1, inst->a, op_imm(1));
        f->inst = inst;
        return fold_int(f);
    }
    if (x->op == OP_ZEXT && int_bits(m, x->b)) {
        u32 from = int_bits(m, x->b);
        if (b < 0 || (static_cast<u64>(b) & ~mask_of(from))) return op_imm(inst->sub == P_NE);
        inst->a = x->a;
        inst->type = x->b;
        inst->b = int_operand(m, x->b, b);
        return fold_icmp(f);
    }
    if (x->op == OP_SEXT && int_bits(m, x->b) > 1 && extend(static_cast<u64>(b), int_bits(m, x->b)) == b) {
        inst->a = x->a;
        inst->type = x->b;
        inst->b = int_operand(m, x->b, b);
        return fold_icmp(f);
    }
    if (x->op == OP_ADD && int_value(m, x->b, t, &inner)) {
        inst->a = x->a;
        inst->b = int_operand(m, t, extend(static_cast<u64>(b) - static_cast<u64>(inner), bits));
        return fold_icmp(f);
    }
    if (x->op == OP_LSHR && int_value(m, x->b, t, &inner) && inner > 0 && inner < static_cast<i64>(bits)) {
        if (inner == static_cast<i64>(bits) - 1 && (b == 0 || b == 1)) {
            // The sign.
            inst->sub = (inst->sub == P_EQ) == (b == 1) ? P_SLT : P_SGE;
            inst->a = x->a;
            inst->b = op_imm(0);
        } else if (b == 0 && inner <= 30) {
            inst->sub = inst->sub == P_EQ ? P_ULT : P_UGE;
            inst->a = x->a;
            inst->b = int_operand(m, t, i64{1} << inner);
        }
        return 0;
    }
    if (x->op == OP_OR && b == 0) {
        // A number and what is nothing when the number is: `m | m << 2`, as the sign bits of a vector's two halves are joined.
        const Operand sides[2] = {x->a, x->b};
        for (u32 k = 0; k < 2; k++) {
            const Inst* other = made_by(f, sides[1 - k]);
            if (!other || !is_value(sides[k]) || other->a != sides[k] || (other->op != OP_SHL && other->op != OP_LSHR && other->op != OP_ASHR && other->op != OP_AND && other->op != OP_MUL)) continue;
            inst->a = sides[k];
            return fold_icmp(f);
        }
    }
    if (x->op == OP_SUB && b == 0) {
        inst->b = x->b;
        inst->a = x->a;
        return 0;
    }
    i64 by = 0;
    if (const Operand of = b == 0 ? times_what(f, x, &by) : 0) {
        inst->a = of;
        return fold_icmp(f);
    }
    if (x->op == OP_XOR && int_value(m, x->b, t, &inner)) {
        inst->a = x->a;
        inst->b = int_operand(m, t, b ^ inner);
    }
    return 0;
}

Operand fold_icmp(Folder* f) {
    Module* m = f->m;
    Inst* inst = f->inst;
    TypeId t = inst->type;
    u32 bits = int_bits(m, t);
    if (!bits || bits > 64) return 0;
    if (ask_exchange(f)) return 0;
    i64 a = 0, b = 0;
    bool has_a = int_value(m, inst->a, t, &a), has_b = int_value(m, inst->b, t, &b);
    if (has_a && has_b) {
        if (bits == 1 && inst->sub >= P_SGT) a = -a, b = -b;
        return op_imm(compare_ints(inst->sub, a, b));
    }
    if (has_a) {
        Operand x = inst->a;
        inst->a = inst->b;
        inst->b = x;
        inst->sub = swapped(inst->sub);
        b = a;
        has_b = true;
    }
    if (is_value(inst->a) && inst->a == inst->b) {
        u8 p = inst->sub;
        return op_imm(p == P_EQ || p == P_UGE || p == P_ULE || p == P_SGE || p == P_SLE);
    }
    if (!has_b) return fold_icmp_of_two(f);
    bool equality = inst->sub == P_EQ || inst->sub == P_NE;
    if (b == 0) {
        if (inst->sub == P_ULT) return op_imm(0);
        if (inst->sub == P_UGE) return op_imm(1);
        if (inst->sub == P_UGT) inst->sub = P_NE, equality = true;
        if (inst->sub == P_ULE) inst->sub = P_EQ, equality = true;
        if (equality && t == T_PTR && never_null(f, inst->a)) return op_imm(inst->sub == P_NE);
    }
    if (inst->sub == P_ULT && b == 1) inst->sub = P_EQ, inst->b = op_imm(0), b = 0, equality = true;
    // (Against zero a comparison is the shortest there is.)
    if (b == 1 && bits > 1 && (inst->sub == P_SLT || inst->sub == P_SGE)) inst->sub = inst->sub == P_SLT ? P_SLE : P_SGT, inst->b = op_imm(0), b = 0;
    if (b == -1 && bits > 1 && (inst->sub == P_SGT || inst->sub == P_SLE)) inst->sub = inst->sub == P_SGT ? P_SGE : P_SLT, inst->b = op_imm(0), b = 0;
    if (equality && b != 0) {
        // One bit of a number that is the same as the bit itself is not zero.
        const Inst* x = made_by(f, inst->a);
        i64 only = 0;
        if (x && x->op == OP_AND && int_value(m, x->b, t, &only) && ((only ^ b) & static_cast<i64>(mask_of(bits))) == 0 && is_pow2(static_cast<u64>(b) & mask_of(bits))) {
            inst->sub = inst->sub == P_EQ ? P_NE : P_EQ;
            inst->b = op_imm(0);
            b = 0;
        }
    }
    if (!equality && bits > 1) {
        // Nothing is beyond the least and the most, which leaves only the number itself.
        const bool is_signed = inst->sub >= P_SGT;
        const u64 with = static_cast<u64>(b) & mask_of(bits), most = is_signed ? mask_of(bits) >> 1 : mask_of(bits), least = is_signed ? most + 1 : 0;
        const u8 p = is_signed ? static_cast<u8>(inst->sub - P_SGT + P_UGT) : inst->sub;
        if (with == most && (p == P_UGT || p == P_ULE)) return op_imm(p == P_ULE);
        if (with == least && (p == P_ULT || p == P_UGE)) return op_imm(p == P_UGE);
        if (with == most) inst->sub = p == P_ULT ? P_NE : P_EQ, equality = true;
        else if (with == least) inst->sub = p == P_UGT ? P_NE : P_EQ, equality = true;
    }
    const Inst* x = made_by(f, inst->a);
    if (!x) return 0;
    if (const u32 from = x->op == OP_SEXT && inst->sub >= P_SGT ? int_bits(m, x->b) : 0; from > 1) {
        // One that was widened is compared as it was, or is on one side of what it never was.
        if (extend(static_cast<u64>(b), from) != b) return op_imm((b > 0) == (inst->sub == P_SLT || inst->sub == P_SLE));
        inst->a = x->a;
        inst->type = x->b;
        inst->b = int_operand(m, x->b, b);
        return fold_icmp(f);
    }
    if (equality && t != T_I1 && (static_cast<u64>(b) & mask_of(bits) & ~bits_of(f, inst->a, t, 0))) return op_imm(inst->sub == P_NE);
    if (i64 far = 0; x->op == OP_ADD && (inst->sub == P_ULT || inst->sub == P_UGE) && int_value(m, x->b, t, &far) && far == b) {
        // The numbers from one up to the last there is.
        inst->sub = opposite(inst->sub);
        inst->a = x->a;
        inst->b = int_operand(m, t, extend(0 - static_cast<u64>(b), bits));
        return fold_icmp(f);
    }
    if (i64 more = 0; x->op == OP_ADD && inst->sub >= P_SGT && (x->flags & F_NSW) && int_value(m, x->b, t, &more) && bits < 64) {
        // A number with a constant added, as the last index of an array has, compares as the number does when nothing went over the end. (Not a loop's
        // counter: that would be needed as it was and as it is next.)
        const i64 before = b - more;
        if (extend(static_cast<u64>(before), bits) != before) return op_imm((before > 0) == (inst->sub == P_SLT || inst->sub == P_SLE));
        if (const Inst* counter = made_by(f, x->a); !counter || counter->op != OP_PHI) {
            inst->a = x->a;
            inst->b = int_operand(m, t, before);
            return fold_icmp(f);
        }
    }
    if (x->op == OP_SELECT && t != T_I1) {
        // A choice of two numbers compares as one of them does, or as the condition says.
        const u32* sides = f->b->extra.data + x->b;
        i64 yes = 0, no = 0;
        if (sides[2] == T_I1 && int_value(m, sides[0], t, &yes) && int_value(m, sides[1], t, &no)) {
            const bool is = compare_ints(inst->sub, yes, b);
            if (is == compare_ints(inst->sub, no, b)) return op_imm(is);
            if (is) return x->a;
            *inst = make_inst(OP_XOR, T_I1, x->a, op_imm(1));
            f->inst = inst;
            return fold_int(f);
        }
    }
    if (const u64 most = most_of(f, inst->a, t, 0), all = mask_of(bits); !equality && t != T_I1 && most != all) {
        // All the numbers it can be are on one side of this one.
        const u64 with = static_cast<u64>(b) & all;
        const bool is_signed = inst->sub >= P_SGT, same_sign = most <= all >> 1;
        if (!is_signed || (same_sign && b >= 0)) {
            const u8 p = is_signed ? static_cast<u8>(inst->sub - P_SGT + P_UGT) : inst->sub;
            if (most < with || (most == with && (p == P_UGT || p == P_ULE))) return op_imm(p == P_ULT || p == P_ULE);
            if (with == 0 && p == P_UGE) return op_imm(1);
            if (with == 0 && p == P_ULT) return op_imm(0);
        } else if (same_sign) {
            return op_imm(inst->sub == P_SGT || inst->sub == P_SGE);
        }
    }
    if (const u32 from = !equality && x->op == OP_ZEXT && b >= 0 ? int_bits(m, x->b) : 0; from == 8 || (from == 16 && b <= INT8_MAX)) {
        // One of 8 or 16 bits is compared as it was. (A constant of 16 bits would make the processor stop to find the instruction's end.)
        if (inst->sub >= P_SGT) inst->sub = static_cast<u8>(inst->sub - P_SGT + P_UGT);
        inst->a = x->a;
        inst->type = x->b;
        inst->b = int_operand(m, x->b, extend(static_cast<u64>(b), from));
        return fold_icmp(f);
    }
    return equality ? fold_equality(f, x, b) : 0;
}

}  // namespace

// The bytes of a constant number, or of a vector of numbers, of up to 16. False when they are not known here.
bool number_bytes(Module* m, Operand o, TypeId t, u8* bytes) {
    const Type type = m->types.data[t];
    i64 v = 0;
    u64 bits = 0;
    if (type.kind == TY_VECTOR) {
        u64 each = type_size(m, type.elem);
        if (type.count * each > 16 || type.elem == T_I1) return false;
        for (u32 k = 0; k < type.count; k++) {
            Operand elem = constant_element(m, o, k);
            if (!elem || !number_bytes(m, elem, type.elem, bytes + k * each)) return false;
        }
        return true;
    }
    if (type.kind == TY_INT && type.count % 8 == 0 && int_value(m, o, t, &v)) memcpy(bytes, &v, type.count / 8);
    else if (float_value(m, o, t, &bits)) memcpy(bytes, &bits, t == T_FLOAT ? 4 : 8);
    else return false;
    return true;
}

namespace {

Operand constant_vector(Module* m, TypeId t, const Operand* elems) {
    // (Zero has one form, which passes and the code generator look for.)
    const u32 count = static_cast<u32>(m->types.data[t].count);
    bool zero = true;
    for (u32 k = 0; k < count && zero; k++) {
        const TypeId elem = m->types.data[t].elem;
        i64 v = 0;
        u64 bits = 0;
        zero = int_value(m, elems[k], elem, &v) ? v == 0 : float_value(m, elems[k], elem, &bits) && bits == 0;
    }
    if (zero && count) return op_const(C_ZERO);
    Const c = {};
    c.kind = CK_AGG;
    c.type = t;
    c.bits = m->const_elems.count;
    m->const_elems.append(elems, static_cast<u32>(m->types.data[t].count));
    return op_const(m->consts.push(c));
}

}  // namespace

// And the number, or the vector, of bytes. 0 when it is of another kind.
Operand number_of_bytes(Module* m, TypeId t, const u8* bytes) {
    const Type type = m->types.data[t];
    if (type.kind == TY_VECTOR) {
        u64 each = type_size(m, type.elem);
        Operand elems[16] = {};
        if (type.count > 16 || type.elem == T_I1) return 0;
        for (u32 k = 0; k < type.count; k++) {
            elems[k] = number_of_bytes(m, type.elem, bytes + k * each);
            if (!elems[k]) return 0;
        }
        return constant_vector(m, t, elems);
    }
    u64 bits = 0;
    if (type.kind == TY_INT && type.count % 8 == 0 && type.count <= 64) {
        memcpy(&bits, bytes, type.count / 8);
        return int_operand(m, t, static_cast<i64>(bits));
    }
    if (t != T_FLOAT && t != T_DOUBLE) return 0;
    memcpy(&bits, bytes, t == T_FLOAT ? 4 : 8);
    return float_operand(m, t, bits);
}

namespace {

Operand fold_cast(Folder* f);

// A constant vector whose elements are converted.
Operand cast_elements(Folder* f) {
    Module* m = f->m;
    const Inst inst = *f->inst;
    const Type to = m->types.data[inst.type], from = m->types.data[inst.b];
    if (to.kind != TY_VECTOR || from.kind != TY_VECTOR || to.count != from.count || to.count > 16) return 0;
    Operand elems[16] = {};
    for (u32 k = 0; k < to.count; k++) {
        const Operand elem = constant_element(m, inst.a, k);
        if (!elem) return 0;
        Inst one = make_inst(inst.op, static_cast<TypeId>(to.elem), elem, from.elem);
        Folder folder = {f->o, m, f->b, &one};
        elems[k] = fold_cast(&folder);
        if (!elems[k]) return 0;
    }
    return constant_vector(m, inst.type, elems);
}

// What is cut to 64 bits from `x`, of 128. The lower half of a product of two widened numbers is their product. The upper
// half stays as it is written, which the code generator knows, but for one of constants.
Operand fold_half_product(Folder* f, const Inst* x) {
    Module* m = f->m;
    i64 by = 0;
    const bool high = (x->op == OP_LSHR || x->op == OP_ASHR) && small_i128(m, x->b, &by) && by == 64;
    if (high) x = made_by(f, x->a);
    if (!x || x->op != OP_MUL) return 0;
    auto narrow = [&](Operand o) -> Operand {
        i64 value = 0;
        if (small_i128(m, o, &value)) return !high || value >= 0 ? op_imm(value) : 0;
        const Inst* wide = made_by(f, o);
        return wide && (wide->op == OP_ZEXT || (wide->op == OP_SEXT && !high)) && wide->b == T_I64 ? wide->a : 0;
    };
    const Operand p = narrow(x->a), q = narrow(x->b);
    if (!p || !q) return 0;
    if (!high) {
        *f->inst = make_inst(OP_MUL, T_I64, p, q);
        return fold_int(f);
    }
    i64 a = 0, b = 0;
    if (!int_value(m, p, T_I64, &a) || !int_value(m, q, T_I64, &b)) return 0;
    const u64 a0 = static_cast<u32>(a), a1 = static_cast<u64>(a) >> 32, b0 = static_cast<u32>(b), b1 = static_cast<u64>(b) >> 32;
    const u64 low = a0 * b0, one = a1 * b0 + (low >> 32), other = a0 * b1 + (one & 0xFFFFFFFF);
    return int_operand(m, T_I64, static_cast<i64>(a1 * b1 + (one >> 32) + (other >> 32)));
}

Operand fold_cast(Folder* f) {
    Module* m = f->m;
    Inst* inst = f->inst;
    TypeId to = inst->type, from = inst->b;
    if (is_undef(m, inst->a) && inst->op != OP_ZEXT && inst->op != OP_SEXT) return op_const(C_UNDEF);
    if (inst->op == OP_BITCAST && to == from) return inst->a;
    u32 to_bits = int_bits(m, to), from_bits = int_bits(m, from);
    i64 v = 0;
    u64 fp = 0;
    if (int_value(m, inst->a, from, &v)) {
        switch (inst->op) {
            case OP_TRUNC: case OP_SEXT:
                if (!to_bits || to_bits > 64) return 0;
                return int_operand(m, to, from_bits == 1 && inst->op == OP_SEXT ? -v : v);
            case OP_ZEXT:
                if (!to_bits || to_bits > 64) return 0;
                return int_operand(m, to, static_cast<i64>(static_cast<u64>(v) & mask_of(from_bits)));
            case OP_INTTOPTR: return from_bits == 64 ? int_operand(m, to, v) : int_operand(m, to, static_cast<i64>(static_cast<u64>(v) & mask_of(from_bits)));
            case OP_PTRTOINT: return to_bits <= 64 ? int_operand(m, to, v) : 0;
            case OP_SITOFP: case OP_UITOFP: {
                if (to != T_FLOAT && to != T_DOUBLE) return 0;
                // (Rounded once, straight from the integer.)
                bool sign = inst->op == OP_SITOFP;
                if (sign && from_bits == 1) v = -v;
                u64 u = static_cast<u64>(v) & mask_of(from_bits);
                u64 made = to == T_FLOAT ? std::bit_cast<u32>(sign ? static_cast<float>(v) : static_cast<float>(u))
                                         : std::bit_cast<u64>(sign ? static_cast<double>(v) : static_cast<double>(u));
                return float_operand(m, to, made);
            }
            case OP_BITCAST:
                if ((to == T_FLOAT && from_bits == 32) || (to == T_DOUBLE && from_bits == 64)) return float_operand(m, to, static_cast<u64>(v) & mask_of(from_bits));
                return 0;
            default: return 0;
        }
    }
    if (float_value(m, inst->a, from, &fp)) {
        double d = as_double(from, fp);
        switch (inst->op) {
            case OP_FPEXT: return to == T_DOUBLE && d == d ? float_operand(m, to, std::bit_cast<u64>(d)) : 0;
            case OP_FPTRUNC: return to == T_FLOAT && d == d ? float_operand(m, to, float_bits(T_FLOAT, d)) : 0;
            case OP_BITCAST: return to_bits == (from == T_FLOAT ? 32u : 64u) ? int_operand(m, to, static_cast<i64>(fp)) : 0;
            case OP_FPTOSI:
                if (to_bits < 8 || to_bits > 64 || !(std::fabs(d) < std::ldexp(1.0, static_cast<int>(to_bits) - 1))) return 0;
                return int_operand(m, to, static_cast<i64>(d));
            default: return 0;
        }
    }
    if (inst->op == OP_BITCAST && op_kind(inst->a) == OPK_CONST) {
        u8 bytes[16] = {};
        return number_bytes(m, inst->a, from, bytes) ? number_of_bytes(m, to, bytes) : 0;
    }
    if (op_kind(inst->a) == OPK_CONST && !to_bits) return cast_elements(f);
    const Inst* x = made_by(f, inst->a);
    if (!x) return 0;
    switch (inst->op) {
        case OP_TRUNC:
            if (x->op == OP_TRUNC) {
                inst->a = x->a;
                inst->b = x->b;
                inst->flags = 0;
            } else if ((x->op == OP_ZEXT || x->op == OP_SEXT) && int_bits(m, x->b)) {
                u32 start = int_bits(m, x->b);
                if (start == to_bits) return x->a;
                Inst made = make_inst(start < to_bits ? x->op : u8{OP_TRUNC}, to, x->a, x->b);
                *inst = made;
            } else if (from_bits && from_bits <= 64 && to_bits) {
                if ((bits_of(f, inst->a, from, 0) & mask_of(to_bits)) == 0) return op_imm(0);
                const Operand less = only_for(f, inst->a, from, mask_of(to_bits));
                if (less != inst->a) inst->flags = 0;
                inst->a = less;
            } else if (from == T_I128 && to == T_I64) {
                return fold_half_product(f, x);
            }
            return 0;
        case OP_ZEXT:
            if (x->op == OP_ZEXT && to != T_I128) {  // (which the generator wants from 64 bits)
                inst->a = x->a;
                inst->b = x->b;
            } else if (x->op == OP_TRUNC && x->b == to && to_bits && to_bits <= 64) {
                *inst = make_inst(OP_AND, to, x->a, int_operand(m, to, static_cast<i64>(mask_of(from_bits))));
                return fold_int(f);
            } else if (x->op == OP_TRUNC && to_bits && to_bits <= 64 && int_bits(m, x->b) <= 64 && (bits_of(f, x->a, x->b, 0) & ~mask_of(from_bits)) == 0) {
                // (Nothing but zeroes was cut off.)
                *inst = make_inst(int_bits(m, x->b) > to_bits ? OP_TRUNC : OP_ZEXT, to, x->a, x->b);
            }
            return 0;
        case OP_SEXT:
            if ((x->op == OP_SEXT || (x->op == OP_ZEXT && x->b != from)) && to != T_I128) {
                inst->op = x->op;
                inst->a = x->a;
                inst->b = x->b;
                inst->flags = 0;
            } else if (from_bits && x->op != OP_PHI && low_bits(f, inst->a, from) < from_bits) {
                // (The sign is known to be 0. What was cut off may not be. A counter is widened by opt_widen, with its sign.)
                if (x->op == OP_TRUNC && x->b == to && low_bits(f, x->a, to) < from_bits) return x->a;
                inst->op = OP_ZEXT;
                inst->flags = 0;
            }
            return 0;
        case OP_BITCAST:
            if (x->op == OP_BITCAST) {
                if (x->b == to) return x->a;
                inst->a = x->a;
                inst->b = x->b;
            }
            return 0;
        case OP_INTTOPTR: return x->op == OP_PTRTOINT && from == T_I64 && x->b == to ? x->a : 0;
        case OP_PTRTOINT: return x->op == OP_INTTOPTR && x->b == to && to == T_I64 ? x->a : 0;
        default: return 0;
    }
}

Operand fold_ptradd(Folder* f) {
    Module* m = f->m;
    Inst* inst = f->inst;
    i64 by = 0;
    if (int_value(m, inst->b, inst->type, &by)) {
        if (by == 0) return inst->a;
        i64 base = 0;
        if (int_value(m, inst->a, T_PTR, &base)) return int_operand(m, T_PTR, static_cast<i64>(static_cast<u64>(base) + static_cast<u64>(by)));
        const Inst* x = made_by(f, inst->a);
        i64 inner = 0;
        if (x && x->op == OP_PTRADD && int_value(m, x->b, x->type, &inner)) {
            i64 sum = static_cast<i64>(static_cast<u64>(by) + static_cast<u64>(inner));
            if (sum == 0) return x->a;
            inst->flags = static_cast<u16>(inst->flags & x->flags);
            inst->a = x->a;
            inst->type = T_I64;
            inst->b = int_operand(m, T_I64, sum);
        } else if (inst->type != T_I64) {
            inst->type = T_I64;
            inst->b = int_operand(m, T_I64, by);
        }
        return 0;
    }
    // A number times 2, 4 or 8 is an index: the processor does the multiplication in the address.
    const Inst* x = made_by(f, inst->b);
    i64 shift = 0;
    if (inst->type == T_I64 && x && x->op == OP_SHL && int_value(m, x->b, x->type, &shift) && shift >= 1 && shift <= 3) {
        u32 at = f->b->extra.count;
        f->b->extra.push(inst->a);
        f->b->extra.push(T_I64);
        f->b->extra.push(x->a);
        *inst = make_inst(OP_GEP, shift == 1 ? T_I16 : shift == 2 ? T_I32 : T_I64, at, 1);
    }
    return 0;
}

// An index list with nothing in it but constants is a distance.
Operand fold_gep(Folder* f) {
    Module* m = f->m;
    Inst* inst = f->inst;
    const u32* x = f->b->extra.data + inst->a;
    TypeId t = inst->type;
    i64 distance = 0;
    for (u32 k = 0; k < inst->b; k++) {
        i64 v = 0;
        if (!int_value(m, x[2 + 2 * k], x[1 + 2 * k], &v)) return 0;
        const GepStep step = gep_step(m, &t, k, v);
        distance += step.at + v * static_cast<i64>(step.size);
    }
    u16 flags = inst->flags;
    *inst = make_inst(OP_PTRADD, T_I64, x[0], int_operand(m, T_I64, distance));
    inst->flags = flags;
    return fold_ptradd(f);
}

Operand fold_select(Folder* f) {
    Module* m = f->m;
    Inst* inst = f->inst;
    const u32* x = f->b->extra.data + inst->b;
    i64 when = 0;
    if (x[0] == x[1]) return x[0];
    if (x[2] != T_I1) return 0;
    if (int_value(m, inst->a, T_I1, &when)) return when ? x[0] : x[1];
    // What a cmpxchg found, or what it was to find when that is what it found.
    const Inst *way = made_by(f, inst->a), *found = made_by(f, x[1]);
    if (way && found && way->op == OP_EXTRACTVALUE && found->op == OP_EXTRACTVALUE && way->a == found->a) {
        const Inst* from = made_by(f, way->a);
        const u32 *p = f->b->extra.data + way->b, *q = f->b->extra.data + found->b;
        if (from && from->op == OP_CMPXCHG && p[1] == 1 && p[2] == 1 && q[1] == 1 && q[2] == 0 && f->b->extra.data[from->a + 1] == x[0]) return x[1];
    }
    // "a == b ? a : b" is b. (Of two addresses that are the same number each may still be for something else, unless a is null.)
    if (way && way->op == OP_ICMP && way->type == inst->type && (way->sub == P_EQ || way->sub == P_NE) &&
        ((way->a == x[0] && way->b == x[1]) || (way->a == x[1] && way->b == x[0]))) {
        const Operand same = way->sub == P_EQ ? x[0] : x[1];
        i64 address = 0;
        if (inst->type != T_PTR || (int_value(m, same, T_PTR, &address) && address == 0)) return way->sub == P_EQ ? x[1] : x[0];
    }
    i64 yes = 0, no = 0;
    if (inst->type == T_I1 && int_value(m, x[0], T_I1, &yes) && int_value(m, x[1], T_I1, &no)) {
        if (yes && !no) return inst->a;
        *inst = make_inst(OP_XOR, T_I1, inst->a, op_imm(1));
        return fold_int(f);
    }
    if (const u32 bits = int_bits(m, inst->type); m->types.data[inst->type].kind == TY_INT && bits >= 8 && bits <= 64 && int_value(m, x[0], inst->type, &yes) && yes == 1 && int_value(m, x[1], inst->type, &no) && no == 0) {
        *inst = make_inst(OP_ZEXT, inst->type, inst->a, T_I1);
    }
    return 0;
}

Operand fold_extractelement(Folder* f) {
    Module* m = f->m;
    const u32* x = f->b->extra.data + f->inst->b;
    i64 at = 0;
    if (!int_value(m, x[1], x[2], &at) || at < 0 || static_cast<u64>(at) >= m->types.data[x[0]].count) return 0;
    Operand vector = f->inst->a;
    for (u32 steps = 0; steps < 32; steps++) {
        if (Operand k = constant_element(m, vector, static_cast<u32>(at))) return k;
        const Inst* made = made_by(f, vector);
        if (!made || made->op != OP_INSERTELEMENT) return 0;
        const u32* y = f->b->extra.data + made->a;
        i64 put = 0;
        if (!int_value(m, y[2], y[3], &put)) return 0;
        if (put == at) return y[1];
        vector = y[0];
    }
    return 0;
}

// The last of the inserts that put one number in every element of a vector: a shuffle of the one that put it in
// element 0, which is one instruction.
bool spread(Folder* f) {
    Module* m = f->m;
    const TypeId type = f->inst->type;
    const u64 count = m->types.data[type].count;
    const Operand element = f->b->extra.data[f->inst->a + 1];
    if (count < 2 || count > 32) return false;
    u32 lanes = 0;
    Operand low = 0, vector = 0;
    const Inst* inst = f->inst;
    for (u32 steps = 0; steps < 32 && lanes != static_cast<u32>((u64{1} << count) - 1); steps++) {
        if (!inst || inst->op != OP_INSERTELEMENT) return false;
        const u32* x = f->b->extra.data + inst->a;
        i64 at = 0;
        if (x[1] != element || !int_value(m, x[2], x[3], &at) || at < 0 || static_cast<u64>(at) >= count) return false;
        lanes |= 1u << at;
        if (at == 0 && !low) low = vector;
        vector = x[0];
        inst = made_by(f, vector);
    }
    if (!low || lanes != static_cast<u32>((u64{1} << count) - 1)) return false;
    Array<u32>* extra = &f->b->extra;
    const u32 words = extra->count;
    extra->push(low);
    extra->push(op_const(C_UNDEF));
    extra->push(type);
    for (u64 k = 0; k < count; k++) extra->push(0);
    *f->inst = make_inst(OP_SHUFFLEVECTOR, type, words, 0);
    return true;
}

// The last of the inserts that put a vector together from its own lanes, one after another: that vector.
Operand put_together(Folder* f) {
    Module* m = f->m;
    const u64 count = m->types.data[f->inst->type].count;
    if (count > 32) return 0;
    Operand whole = 0;
    u32 lanes = 0;
    const Inst* inst = f->inst;
    for (u32 steps = 0; steps < 32; steps++) {
        if (!inst || inst->op != OP_INSERTELEMENT) return 0;
        const u32* x = f->b->extra.data + inst->a;
        const Inst* lane = made_by(f, x[1]);
        const u32* y = lane && lane->op == OP_EXTRACTELEMENT ? f->b->extra.data + lane->b : nullptr;
        i64 to = 0, from = 0;
        if (!y || y[0] != f->inst->type || !int_value(m, x[2], x[3], &to) || !int_value(m, y[1], y[2], &from) || to != from || to < 0 || static_cast<u64>(to) >= count) return 0;
        if (whole && whole != lane->a) return 0;
        whole = lane->a;
        lanes |= 1u << to;
        if (lanes == static_cast<u32>((u64{1} << count) - 1)) return whole;
        inst = made_by(f, x[0]);
    }
    return 0;
}

// The constant in one lane of a vector, also of one that numbers were put into, or 0.
Operand constant_lane(const Folder* f, Operand vector, u32 at) {
    for (u32 steps = 0; steps < 8; steps++) {
        if (const Operand k = constant_element(f->m, vector, at)) return k;
        const Inst* made = made_by(f, vector);
        if (!made || made->op != OP_INSERTELEMENT) return 0;
        const u32* x = f->b->extra.data + made->a;
        i64 put = 0;
        if (!int_value(f->m, x[2], x[3], &put)) return 0;
        if (put == at) return is_value(x[1]) ? 0 : x[1];
        vector = x[0];
    }
    return 0;
}

Operand fold_insertelement(Folder* f) {
    Module* m = f->m;
    if (const Operand whole = put_together(f)) return whole;
    const u32* x = f->b->extra.data + f->inst->a;
    const Type type = m->types.data[f->inst->type];
    i64 at = 0;
    if (is_value(x[1]) && spread(f)) return 0;
    if (u64 zero = 0; float_value(m, x[1], type.elem, &zero) && zero == 0 && int_value(m, x[2], x[3], &at) && at >= 0 && static_cast<u64>(at) < type.count) {
        // Zero where there is zero already.
        Operand vector = x[0];
        for (u32 steps = 0; steps < 8 && is_value(vector); steps++) {
            const Inst* made = made_by(f, vector);
            const u32* y = f->b->extra.data + made->a;
            i64 put = 0;
            if (made->op != OP_INSERTELEMENT || !int_value(m, y[2], y[3], &put) || put == at) break;
            vector = y[0];
        }
        u64 there = 0;
        if (float_value(m, constant_element(m, vector, static_cast<u32>(at)), type.elem, &there) && there == 0) return x[0];
    }
    if (is_value(x[0]) && (op_kind(x[1]) == OPK_CONST || op_kind(x[1]) == OPK_IMM) && type.count <= 16 && int_value(m, x[2], x[3], &at) && at >= 0 && static_cast<u64>(at) < type.count) {
        // A constant beside a number put into constants is one of those: { number, 0, 0, 0 } is made at once.
        const Inst* made = made_by(f, x[0]);
        const u32* y = made && made->op == OP_INSERTELEMENT ? f->b->extra.data + made->a : nullptr;
        i64 other = 0;
        if (y && op_kind(y[0]) == OPK_CONST && is_value(y[1]) && constant_element(m, y[0], 0) && int_value(m, y[2], y[3], &other) && other != at) {
            Operand elems[16] = {};
            for (u32 k = 0; k < type.count; k++) elems[k] = k == static_cast<u32>(at) ? x[1] : constant_element(m, y[0], k);
            // (The place of the number itself is as good as any constant there: zero, if the others are.)
            if (other >= 0 && static_cast<u64>(other) < type.count) elems[other] = elems[other == 0 ? 1 : 0];
            const u32 words[4] = {constant_vector(m, f->inst->type, elems), y[1], y[2], y[3]};
            const u32 first = f->b->extra.count;
            f->b->extra.append(words, 4);
            f->inst->a = first;
            return 0;
        }
    }
    if (op_kind(x[0]) != OPK_CONST || is_value(x[1]) || x[1] == 0 || !int_value(m, x[2], x[3], &at) || at < 0 || static_cast<u64>(at) >= type.count) return 0;
    if (type.count > 16 || !constant_element(m, x[0], 0)) return 0;
    Operand elems[16] = {};
    for (u32 k = 0; k < type.count; k++) elems[k] = k == static_cast<u32>(at) ? x[1] : constant_element(m, x[0], k);
    return constant_vector(m, f->inst->type, elems);
}

// A shuffle whose lanes all come from one vector has that first and nothing second, and is of what that one is a
// shuffle of, if it is such a one itself.
void shuffle_one(Folder* f) {
    Module* m = f->m;
    Array<u32>* extra = &f->b->extra;
    const u32 words = f->inst->a;
    const u32 count = static_cast<u32>(m->types.data[f->inst->type].count);
    if (count > 32) return;
    for (u32 round = 0; round < 4; round++) {
        const u32* x = extra->data + f->inst->a;
        const u32 from = static_cast<u32>(m->types.data[x[2]].count);
        Operand source = 0;
        for (u32 k = 0; k < count; k++) {
            if (x[3 + k] == ~0u) continue;
            const Operand o = x[x[3 + k] >= from];
            if (source && source != o) return;
            source = o;
        }
        if (!is_value(source)) return;
        const Inst* made = made_by(f, source);
        const u32* y = made && made->op == OP_SHUFFLEVECTOR ? extra->data + made->a : nullptr;
        const u32 inner = y ? static_cast<u32>(m->types.data[y[2]].count) : 0;
        for (u32 k = 0; y && k < count; k++) {
            if (x[3 + k] == ~0u) continue;
            const u32 lane = y[3 + x[3 + k] % from];
            if (lane != ~0u && lane >= inner) y = nullptr;
        }
        if (!y && x[0] == source && !is_value(x[1])) return;
        u32 lanes[32] = {};
        for (u32 k = 0; k < count; k++) {
            lanes[k] = x[3 + k] == ~0u ? ~0u : x[3 + k] % from;
            if (y && lanes[k] != ~0u) lanes[k] = y[3 + lanes[k]];
        }
        const u32 first = y ? y[0] : source, type = y ? y[2] : x[2];
        if (f->inst->a == words) f->inst->a = extra->count;
        else extra->count = f->inst->a;
        extra->push(first);
        extra->push(op_const(C_UNDEF));
        extra->push(type);
        for (u32 k = 0; k < count; k++) extra->push(lanes[k]);
    }
}

// A shuffle that leaves a vector as it is, or one of constants.
// Whether a shuffle of two vectors of four lanes of 32 bits is one instruction.
bool is_one_step(const u32* lanes) {
    const auto of = [&](u32 k) { return lanes[k] == ~0u ? ~0u : lanes[k] / 4; };
    const auto both = [&](u32 a, u32 b) { return of(a) == ~0u || of(b) == ~0u || of(a) == of(b); };
    if (both(0, 1) && both(2, 3)) return true;
    bool in_place = true;
    for (u32 k = 0; k < 4; k++) in_place &= lanes[k] == ~0u || lanes[k] % 4 == k;
    if (in_place) return true;
    // Two neighbours of each, one from the one and one from the other in turn.
    for (u32 high = 0; high < 2; high++) {
        bool fits = both(0, 2) && both(1, 3);
        for (u32 k = 0; k < 4; k++) fits &= lanes[k] == ~0u || lanes[k] % 4 == 2 * high + k / 2;
        if (fits) return true;
    }
    return false;
}

// A shuffle of shuffles that takes its lanes from two vectors in all is one of those two, if that is one instruction. (Of two lanes it always is.)
void shuffle_two(Folder* f) {
    Module* m = f->m;
    Array<u32>* extra = &f->b->extra;
    const TypeId type = f->inst->type;
    const u32* x = extra->data + f->inst->a;
    const u32 n = static_cast<u32>(m->types.data[type].count);
    if ((n != 2 && n != 4) || x[2] != type || type_size(m, type) != 16) return;
    // (Through both; or one, when the other's are of too many.)
    for (u32 through = 3; through; through--) {
        const u32* y[2] = {};
        Operand constant[2] = {};  // instead of one that has a number put into it, which is not asked for
        for (u32 s = 0; s < 2; s++) {
            const Inst* made = (through >> s & 1) && is_value(x[s]) ? made_by(f, x[s]) : nullptr;
            if (!made) continue;
            if (made->op == OP_SHUFFLEVECTOR && extra->data[made->a + 2] == type) y[s] = extra->data + made->a;
            i64 at = 0;
            if (made->op != OP_INSERTELEMENT) continue;
            const u32* put = extra->data + made->a;
            if (op_kind(put[0]) != OPK_CONST || is_undef(m, put[0]) || !int_value(m, put[2], put[3], &at)) continue;
            constant[s] = put[0];
            for (u32 k = 0; k < n; k++) if (x[3 + k] == n * s + static_cast<u64>(at)) constant[s] = 0;
        }
        if (!y[0] && !y[1] && !constant[0] && !constant[1]) continue;
        Operand sources[2] = {};
        u32 count = 0, lanes[4] = {};
        bool fits = true;
        for (u32 k = 0; k < n && fits; k++) {
            lanes[k] = ~0u;
            u32 lane = x[3 + k];
            if (lane == ~0u) continue;
            const u32 of = lane / n;
            Operand source = constant[of] ? constant[of] : x[of];
            if (const u32* inner = y[of]) {
                lane = inner[3 + lane % n];
                if (lane == ~0u) continue;
                source = inner[lane / n];
            }
            u32 s = 0;
            while (s < count && sources[s] != source) s++;
            fits = s < 2;
            if (fits && s == count) sources[count++] = source;
            lanes[k] = n * s + lane % n;
        }
        if (!fits || count == 0 || (n == 4 && !is_one_step(lanes))) continue;
        const u32 words[7] = {sources[0], count == 2 ? sources[1] : op_const(C_UNDEF), type, lanes[0], lanes[1], lanes[2], lanes[3]};
        const u32 first = extra->count;
        extra->append(words, 3 + n);
        f->inst->a = first;
        return;
    }
}

Operand fold_shuffle(Folder* f) {
    Module* m = f->m;
    shuffle_two(f);
    shuffle_one(f);
    const u32* x = f->b->extra.data + f->inst->a;
    const TypeId type = f->inst->type;
    const u64 count = m->types.data[type].count, from = m->types.data[x[2]].count;
    if (type == x[2]) {
        bool same = true;
        for (u64 k = 0; k < count && same; k++) same = x[3 + k] == k;
        if (same) return x[0];
    }
    if (count > 16) return 0;
    Operand elems[16] = {};
    for (u64 k = 0; k < count; k++) {
        const u32 lane = x[3 + k];
        elems[k] = lane == 0xFFFFFFFF ? op_const(C_UNDEF) : constant_lane(f, x[lane >= from], static_cast<u32>(lane >= from ? lane - from : lane));
        if (!elems[k]) return 0;
    }
    return constant_vector(m, type, elems);
}

Operand fold_extractvalue(Folder* f) {
    Module* m = f->m;
    const u32* x = f->b->extra.data + f->inst->b;
    if (x[1] != 1) return 0;
    Operand from = f->inst->a;
    for (u32 steps = 0; steps < 32; steps++) {
        if (op_kind(from) == OPK_CONST) return is_undef(m, from) || op_payload(from) == C_ZERO ? from : 0;
        const Inst* made = made_by(f, from);
        if (!made || made->op != OP_INSERTVALUE) return 0;
        const u32* y = f->b->extra.data + made->a;
        if (y[3] != 1) return 0;
        if (y[4] == x[2]) return y[1];
        from = y[0];
    }
    return 0;
}

}  // namespace

bool is_not_negative(Opt* o, Body* b, Operand value, TypeId t) {
    const Folder f = {o, o->m, b, nullptr};
    const u32 bits = int_bits(o->m, t);
    return bits && bits <= 64 && bits_of(&f, value, t, 0) <= mask_of(bits) >> 1;
}

u64 most_of(Opt* o, Body* b, Operand value, TypeId t) {
    const Folder f = {o, o->m, b, nullptr};
    const u32 bits = int_bits(o->m, t);
    return bits && bits <= 64 ? most_of(&f, value, t, 0) : ~u64{0};
}

u64 opt_bits_of(Opt* o, Body* b, Operand value, TypeId t) {
    const Folder f = {o, o->m, b, nullptr};
    return bits_of(&f, value, t, 0);
}

Operand fold_inst(Opt* o, Body* b, Inst* inst) {
    Folder folder = {o, o->m, b, inst};
    Folder* f = &folder;
    switch (inst->op) {
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: case OP_SHL: case OP_LSHR: case OP_ASHR:
        case OP_AND: case OP_OR: case OP_XOR: return fold_int(f);
        case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FNEG: return fold_float(f);
        case OP_ICMP: return fold_icmp(f);
        case OP_FCMP: {
            u64 x = 0, y = 0;
            if (!float_value(f->m, inst->a, inst->type, &x) || !float_value(f->m, inst->b, inst->type, &y)) return 0;
            return op_imm(compare_float(inst->sub, as_double(inst->type, x), as_double(inst->type, y)));
        }
        case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_FPTRUNC: case OP_FPEXT: case OP_FPTOUI: case OP_FPTOSI: case OP_UITOFP: case OP_SITOFP:
        case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST: return fold_cast(f);
        case OP_PTRADD: return fold_ptradd(f);
        case OP_GEP: return fold_gep(f);
        case OP_SELECT: return fold_select(f);
        case OP_EXTRACTELEMENT: return fold_extractelement(f);
        case OP_INSERTELEMENT: return fold_insertelement(f);
        case OP_SHUFFLEVECTOR: return fold_shuffle(f);
        case OP_EXTRACTVALUE: return fold_extractvalue(f);
        default: return 0;
    }
}

bool float_everywhere(const Module* m, Operand vector, TypeId t, u64* bits) { return same_float_everywhere(m, vector, t, bits); }

// A vector of integers with the same number in every element.
Operand number_everywhere(Module* m, TypeId t, i64 number) {
    Operand elems[16] = {};
    const Type type = m->types.data[t];
    UC_CHECK(type.kind == TY_VECTOR && type.count <= 16);
    for (u32 k = 0; k < type.count; k++) elems[k] = int_operand(m, type.elem, number);
    return constant_vector(m, t, elems);
}

}  // namespace uc::be
