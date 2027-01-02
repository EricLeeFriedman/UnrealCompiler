// Loops that do the same to one element after the other are done several elements at a time.
//
// The loop is one block, and how often it goes around is known when it starts. What changes from round to round is of three
// kinds: a number or address that grows by the same amount in each (the counter, where the next element is), what is worked
// out from the elements, which is done in vectors of 16 bytes, and a sum of those (or another reduction whose order does not
// matter). Anything else, and the loop stays as it is.
//
//     before:   questions     are there enough rounds? are the arrays far enough from each other?
//               the vectors   (only for what the questions let through)
//               after         the lanes of a sum are added up; are there rounds left?
//     head:     the loop as it was, for the rounds that are left, or for all of them
//
// This is done when all functions are finished, as one that is copied into another is better copied as it was, and nothing
// cleans up afterwards: so what is written here is what the code generator sees.
#include "backend/opt_body.h"

#include <bit>
#include <utility>

namespace uc::be {

namespace {

constexpr u32 MOST_IN_LOOP = 64;     // instructions
constexpr u32 MOST_VECTORS = 24;     // of them, those done in vectors
constexpr u32 MOST_COPIES = 2;       // vectors of the same in one round
constexpr u32 MOST_QUESTIONS = 6;    // pairs of arrays that may overlap
constexpr i64 MOST_APART = 1 << 20;  // bytes between the elements that are gathered

enum Kind : u8 {
    K_OTHER,    // not known (yet), or not wanted
    K_STEADY,   // changes by `step` in each round
    K_VECTOR,   // done in vectors
    K_SUM,      // (a phi) a reduction
};
struct Part {
    Kind kind;
    u8 size;        // K_VECTOR: bytes of an element, or for i1 of what was compared
    u8 op;          // K_SUM: OP_ADD, OP_OR, OP_XOR or OP_AND
    bool wanted;    // K_STEADY: in the vectors' loop
    bool flag;      // K_SUM: whether something was found in any round, which `found` says of one
    u16 uses;       // in the loop
    i64 step;       // K_STEADY, modulo its width
    Operand found;
    Operand start;      // its value in the first round, once it has been written
    Operand round;      // K_STEADY: in the vectors' loop, for the first element of a round
    Operand next;       // K_STEADY, a phi: the same after a round of vectors
    Operand vec[MOST_COPIES];
};
struct Lined { Operand of, vector; TypeId type; };  // an operand from before the loop, in all lanes

struct Vectors {
    Opt* o;
    Module* m;
    View in;
    Graph g;
    bool has_graph;
    u32* block_of;       // by instruction
    Body* out;
    // The loop at hand.
    u32 b, first, count;     // its block and instructions
    u32 before, leave;       // the block that leads to it, and the one it leads to
    Part parts[MOST_IN_LOOP];
    u32 lanes, copies;
    u32 counter;             // the phi the loop's end is tested by, as all here from `first` on
    Operand limit;
    bool of_next;            // the test is of what the counter is next
    bool straight_out;       // when no round is left the loop is not entered again
    bool cut;                // what is tested is the lower half of a counter of 64 bits
    bool with_limit;         // there is a round for the limit too ("<=", and not "<")
    u8 stay;                 // the predicate that says there is another round
    bool unsigned_ok, signed_ok;  // the counter does not wrap around while the loop runs
    u32 loc;
    Array<Lined> lined;
};

const Inst& inst_at(const Vectors* v, u32 k) { return v->in.insts[v->first + k]; }
bool is_inside(const Vectors* v, Operand o) { return is_value(o) && op_payload(o) - 1 >= v->first && op_payload(o) - 1 < v->first + v->count; }
Part* part_of(Vectors* v, Operand o) { return &v->parts[op_payload(o) - 1 - v->first]; }
u32 index_of(const Vectors* v, Operand o) { return op_payload(o) - 1 - v->first; }

Operand put(Vectors* v, const Inst& inst) { return op_value(body_put(v->out, inst, v->loc) + 1); }
Operand put(Vectors* v, u8 op, TypeId type, Operand a, Operand b) { return put(v, make_inst(op, type, a, b)); }

// ---- finding out ----------------------------------------------------------------------------------

// How far `o` is from the phi `from`, when that is a constant.
bool distance(Vectors* v, Operand o, Operand from, i64* by) {
    u64 sum = 0;
    for (u32 deep = 0; o != from; deep++) {
        if (!is_inside(v, o) || deep == 8) return false;
        const Inst& inst = inst_at(v, index_of(v, o));
        i64 k = 0;
        if (inst.op == OP_ADD || inst.op == OP_SUB || inst.op == OP_PTRADD) {
            if (!int_value(v->m, inst.b, inst.type, &k)) return false;
            sum += inst.op == OP_SUB ? 0 - static_cast<u64>(k) : static_cast<u64>(k);
        } else {
            return false;
        }
        o = inst.a;
    }
    *by = static_cast<i64>(sum);
    return true;
}

// The step of an operand of the loop: 0 for one from before it. False when it has none.
bool step_of(Vectors* v, Operand o, i64* step) {
    *step = 0;
    if (!is_inside(v, o)) return true;
    const Part& p = *part_of(v, o);
    *step = p.step;
    return p.kind == K_STEADY;
}

// Whether instruction `k` changes by the same amount in each round, as what it is made from does.
bool find_step(Vectors* v, u32 k, i64* step) {
    Module* m = v->m;
    const Inst& inst = inst_at(v, k);
    i64 a = 0, b = 0, by = 0;
    switch (inst.op) {
        case OP_ADD: case OP_SUB: case OP_PTRADD:
            if ((inst.op != OP_PTRADD && !int_bits(m, inst.type)) || !step_of(v, inst.a, &a) || !step_of(v, inst.b, &b)) return false;
            if (inst.op == OP_PTRADD && b && inst.type != T_I64) return false;
            *step = static_cast<i64>(inst.op == OP_SUB ? static_cast<u64>(a) - static_cast<u64>(b) : static_cast<u64>(a) + static_cast<u64>(b));
            return true;
        case OP_MUL: case OP_SHL:
            if (!int_bits(m, inst.type) || !step_of(v, inst.a, &a) || !int_value(m, inst.b, inst.type, &by)) return false;
            if (inst.op == OP_SHL && static_cast<u64>(by) >= int_bits(m, inst.type)) return false;
            *step = static_cast<i64>(static_cast<u64>(a) * (inst.op == OP_SHL ? u64{1} << by : static_cast<u64>(by)));
            return true;
        case OP_ZEXT: case OP_SEXT: {
            if (!step_of(v, inst.a, &a)) return false;
            *step = a;
            if (!is_inside(v, inst.a)) return true;
            i64 from_counter = 0;
            const bool counts = distance(v, inst.a, op_value(v->first + v->counter + 1), &from_counter) && (!from_counter || from_counter == v->parts[v->counter].step);
            return counts && (inst.op == OP_ZEXT ? v->unsigned_ok : v->signed_ok);
        }
        case OP_TRUNC:
            *step = 0;
            return int_bits(m, inst.type) >= 8 && step_of(v, inst.a, step);
        case OP_PTRTOINT: case OP_INTTOPTR:
            return (inst.op == OP_PTRTOINT ? inst.type : inst.b) == T_I64 && step_of(v, inst.a, step);
        case OP_GEP: {
            const u32* x = v->in.extra + inst.a;
            if (!step_of(v, x[0], &a)) return false;
            u64 sum = static_cast<u64>(a);
            TypeId t = inst.type;
            for (u32 n = 0; n < inst.b; n++) {
                const Type type = type_get(m, t);
                i64 index = 0;
                const bool constant = int_value(m, x[2 + 2 * n], x[1 + 2 * n], &index);
                if (n && type.kind == TY_STRUCT) {
                    if (!constant) return false;
                    t = type_member(m, t, static_cast<u64>(index));
                    continue;
                }
                if (n) t = type.elem;
                if (n && type.kind != TY_ARRAY) return false;
                if (!step_of(v, x[2 + 2 * n], &index) || (index && x[1 + 2 * n] != T_I64)) return false;
                sum += static_cast<u64>(index) * type_size(m, t);
            }
            *step = static_cast<i64>(sum);
            return true;
        }
        default: return false;
    }
}

// The type of the elements that a value of `type` is, in vectors: an address is a number there. 0: there are no such vectors.
TypeId lane_type(TypeId type) { return type == T_PTR ? T_I64 : type == T_I8 || type == T_I16 || type == T_I32 || type == T_I64 || type == T_FLOAT || type == T_DOUBLE ? type : 0; }
u32 lane_size(TypeId type) { return type == T_I8 ? 1 : type == T_I16 ? 2 : type == T_I32 || type == T_FLOAT ? 4 : 8; }
// The whole vector, of which a value that is narrower than the widest has only the first lanes.
TypeId vector_of(Vectors* v, TypeId type) { return type_vector(v->m, lane_type(type), 16 / lane_size(type)); }

// The size of an operand's elements; 0: it can not be in vectors. `type`: its type.
u32 want(Vectors* v, Operand o, TypeId type);

// What is wanted of instruction `k`, whose value is no steady one, so that it can be done in vectors.
bool look_at(Vectors* v, u32 k) {
    Module* m = v->m;
    const Inst& inst = inst_at(v, k);
    Part* p = &v->parts[k];
    if (p->kind == K_VECTOR || p->kind == K_SUM) return true;
    if (p->kind == K_STEADY) return false;
    p->kind = K_VECTOR;  // (what it is made from comes before it, but for sums, which have their kind)
    if (inst.type != T_I1) p->size = static_cast<u8>(lane_type(inst.type) ? lane_size(inst.type) : 0);
    i64 by = 0;
    const u32 size = p->size;
    switch (inst.op) {
        case OP_LOAD: return size && is_plain(inst);
        case OP_ADD: case OP_SUB: return size && want(v, inst.a, inst.type) && want(v, inst.b, inst.type);
        case OP_MUL: return (size == 2 || size == 4) && want(v, inst.a, inst.type) && want(v, inst.b, inst.type);
        case OP_AND: case OP_OR: case OP_XOR: {
            const u32 a = want(v, inst.a, inst.type);
            if (inst.type != T_I1) return size && a && want(v, inst.b, inst.type);
            p->size = static_cast<u8>(a);
            return a && is_inside(v, inst.b) && want(v, inst.b, inst.type) == a;
        }
        case OP_SHL: case OP_LSHR: case OP_ASHR:
            return size >= 2 && !(size == 8 && inst.op == OP_ASHR) && int_value(m, inst.b, inst.type, &by) && by >= 0 && by < static_cast<i64>(size * 8) && want(v, inst.a, inst.type);
        case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: return (inst.type == T_FLOAT || inst.type == T_DOUBLE) && want(v, inst.a, inst.type) && want(v, inst.b, inst.type);
        case OP_FNEG: return (inst.type == T_FLOAT || inst.type == T_DOUBLE) && want(v, inst.a, inst.type);
        case OP_ZEXT: case OP_SEXT: {
            if (!size) return false;
            const u32 from = want(v, inst.a, inst.b);
            return from && (inst.b == T_I1 ? from == size : true);
        }
        case OP_TRUNC: return size && want(v, inst.a, inst.b);
        case OP_PTRTOINT: case OP_INTTOPTR: return size == 8 && want(v, inst.a, inst.b);
        case OP_BITCAST: return size && lane_type(inst.b) && lane_size(inst.b) == size && want(v, inst.a, inst.b);
        case OP_SITOFP: return inst.type == T_FLOAT && inst.b == T_I32 && want(v, inst.a, inst.b);
        case OP_ICMP: case OP_FCMP:
            p->size = static_cast<u8>(lane_type(inst.type) ? lane_size(inst.type) : 0);
            return p->size && !(p->size == 8 && inst.op == OP_ICMP && inst.sub != P_EQ && inst.sub != P_NE) && want(v, inst.a, inst.type) && want(v, inst.b, inst.type);
        case OP_SELECT: {
            const u32* x = v->in.extra + inst.b;
            return size && x[2] == T_I1 && is_inside(v, inst.a) && want(v, inst.a, T_I1) == size && want(v, x[0], inst.type) && want(v, x[1], inst.type);
        }
        default: return false;
    }
}
u32 want(Vectors* v, Operand o, TypeId type) {
    if (type != T_I1 && !lane_type(type)) return 0;
    if (!is_inside(v, o)) return type == T_I1 || is_undef(v->m, o) ? 0 : lane_size(type);
    Part* p = part_of(v, o);
    if (p->kind == K_STEADY) return type == T_I32 || type == T_I64 ? lane_size(type) : 0;
    return look_at(v, index_of(v, o)) ? (p->kind == K_SUM ? lane_size(type) : p->size) : 0;
}

// Whether a steady value is kept from round to round in the vectors' loop, where the counter that is made wider has 64 bits itself.
bool is_counted(const Inst& inst) { return inst.op == OP_PHI || ((inst.op == OP_ZEXT || inst.op == OP_SEXT) && inst.type == T_I64); }

// The steady values that are needed to make `o` in the vectors' loop.
void want_round(Vectors* v, Operand o) {
    if (!is_inside(v, o)) return;
    Part* p = part_of(v, o);
    if (p->wanted) return;
    p->wanted = true;
    Inst inst = inst_at(v, index_of(v, o));
    if (is_counted(inst)) return;
    Array<Operand*> slots = {};
    slots.init(v->o->scratch, 8);
    inst_operand_slots(const_cast<u32*>(v->in.extra), &inst, &slots);
    for (const Operand* slot : slots) want_round(v, *slot);
}

// What the phi `k` is given: before the loop, or at the end of a round.
Operand given(const Vectors* v, u32 k, bool next) {
    const Inst& phi = inst_at(v, k);
    const u32* x = v->in.extra + phi.a;
    return x[(x[1] == v->b) == next ? 0 : 2];
}

// Whether the phi `k` is a sum, or as one: nothing in the loop but the next step of it sees it.
bool find_sum(Vectors* v, u32 k) {
    const TypeId type = inst_at(v, k).type;
    const Operand next = given(v, k, true);
    Operand at = op_value(v->first + k + 1);
    u8 op = 0;
    if (!is_inside(v, next) || !int_bits(v->m, type) || !lane_type(type) || type == T_PTR) return false;
    for (u32 n = k + 1; n < v->count && at != next; n++) {
        const Inst& inst = inst_at(v, n);
        const bool adds = inst.op == OP_ADD || inst.op == OP_SUB;
        if (!adds && inst.op != OP_AND && inst.op != OP_OR && inst.op != OP_XOR) continue;
        if (inst.a != at && (inst.op == OP_SUB || inst.b != at)) continue;
        const u8 as = adds ? u8{OP_ADD} : inst.op;
        if (part_of(v, at)->uses != 1 || (op && op != as) || inst.type != type) return false;
        op = as;
        at = op_value(v->first + n + 1);
    }
    if (at != next || part_of(v, next)->uses != 1) return false;
    v->parts[k].op = op;
    v->parts[k].size = static_cast<u8>(lane_size(type));
    return true;
}

// Whether the phi `k` is a flag that a round can only set: "Any |= C > 127", which is a byte from round to round.
bool find_flag(Vectors* v, u32 k) {
    const TypeId type = inst_at(v, k).type;
    const Operand next = given(v, k, true), phi = op_value(v->first + k + 1);
    if (!is_inside(v, next) || !int_bits(v->m, type) || v->parts[k].uses != 1) return false;
    const Inst& number = inst_at(v, index_of(v, next));
    if (number.op != OP_ZEXT || number.b != T_I1 || part_of(v, next)->uses != 1 || !is_inside(v, number.a)) return false;
    const Inst& either = inst_at(v, index_of(v, number.a));
    if (either.op != OP_OR || part_of(v, number.a)->uses != 1) return false;
    for (const Operand before : {either.a, either.b}) {
        if (!is_inside(v, before) || part_of(v, before)->uses != 1) continue;
        const Inst& cut = inst_at(v, index_of(v, before));
        if (cut.op != OP_TRUNC || cut.a != phi) continue;
        Part* p = &v->parts[k];
        p->found = before == either.a ? either.b : either.a;
        p->flag = is_inside(v, p->found);
        return p->flag;
    }
    return false;
}

// Reads the branch at the loop's end.
bool find_end(Vectors* v) {
    Module* m = v->m;
    const Inst& end = inst_at(v, v->count - 1);
    if (!is_inside(v, end.a) || end.b == end.type) return false;
    const Inst& test = inst_at(v, index_of(v, end.a));
    if (test.op != OP_ICMP || (test.type != T_I32 && test.type != T_I64 && test.type != T_PTR)) return false;
    v->leave = end.b == v->b ? end.type : end.b;
    v->stay = end.b == v->b ? test.sub : opposite(test.sub);
    Operand tested = test.a;
    v->limit = test.b;
    // (A number from before the loop may be cut where it is used.)
    auto is_steady = [&](Operand o) { return !is_inside(v, o) || (inst_at(v, index_of(v, o)).op == OP_TRUNC && !is_inside(v, inst_at(v, index_of(v, o)).a)); };
    if (!is_steady(v->limit)) {
        std::swap(tested, v->limit);
        v->stay = swapped(v->stay);
    }
    if (!is_steady(v->limit) || !is_inside(v, tested)) return false;
    v->with_limit = v->stay == P_SLE || v->stay == P_ULE;
    TypeId counts = test.type;
    const Inst& lower = inst_at(v, index_of(v, tested));
    v->cut = lower.op == OP_TRUNC && test.type == T_I32 && lower.b == T_I64;
    if (v->cut) {
        tested = lower.a;
        counts = T_I64;
        if (!is_inside(v, tested)) return false;
    }
    for (u32 k = 0; k < v->count && inst_at(v, k).op == OP_PHI; k++) {
        const Operand phi = op_value(v->first + k + 1);
        i64 step = 0, by = 0;
        if (inst_at(v, k).type != counts || !distance(v, given(v, k, true), phi, &step) || !distance(v, tested, phi, &by) || (by && by != step)) continue;
        const u64 size = static_cast<u64>(step < 0 ? 0 - static_cast<u64>(step) : static_cast<u64>(step));
        if (!size || (size & (size - 1)) || size > 4096) return false;
        if (v->stay != P_NE && v->stay != P_ULT && v->stay != P_SLT && !v->with_limit) return false;
        if (v->stay != P_NE && (step < 0 || (!by && size > 1))) return false;
        v->counter = k;
        v->of_next = by != 0;
        i64 start = 0;
        const bool known = int_value(m, given(v, k, false), test.type, &start) && start >= 0;
        const bool counts_up = (inst_at(v, k).flags & PHI_NOT_NEGATIVE) != 0;
        // (Up to a limit that is the largest number there is the loop would not end.)
        const bool by_sign = v->stay == P_SLT || v->stay == P_SLE;
        v->unsigned_ok = !v->cut && (v->stay == P_ULT || v->stay == P_ULE || (by_sign && (known || counts_up)) || (v->stay == P_NE && step == 1));  // (the last one is asked for)
        v->signed_ok = !v->cut && by_sign;
        return true;
    }
    return false;
}

// Whether a branch on the only way to the loop has found out that the counter starts below its limit.
bool is_ordered(const Vectors* v) {
    if (v->cut) return false;
    const View& in = v->in;
    const Operand start = given(v, v->counter, false);
    const u8 below = v->stay == P_NE ? u8{P_ULT} : v->stay;
    u32 to = v->b, from = v->before;
    for (u32 up = 0; up < 4; up++) {
        const Inst& way = block_end(in, from);
        if (way.op == OP_CONDBR && way.b != way.type && is_value(way.a)) {
            const Inst& test = in.insts[op_payload(way.a) - 1];
            if (test.op == OP_ICMP && test.type == inst_at(v, v->counter).type) {
                const u8 is = way.b == to ? test.sub : opposite(test.sub);
                if ((test.a == start && test.b == v->limit && is == below) || (test.b == start && test.a == v->limit && swapped(is) == below)) return true;
                // (More than nothing is what is not nothing.)
                i64 k = 0;
                const bool nothing = int_value(v->m, start, test.type, &k) && !k && below == P_ULT;
                if (nothing && is == P_NE && test.a == v->limit && int_value(v->m, test.b, test.type, &k) && !k) return true;
            }
        }
        const u32 at = v->g.place[from];
        if (at == OPT_NONE || v->g.first_pred[at + 1] - v->g.first_pred[at] != 1) return false;
        to = from;
        from = v->g.order.data[v->g.preds[v->g.first_pred[at]]];
    }
    return false;
}

// Where the loop's values are used after it: whether that is only by phis for which it leads there.
void find_ways_out(Vectors* v) {
    const View& in = v->in;
    const Block& leave = in.blocks[v->leave];
    // (A block that does nothing but go on stands for the way out.)
    const Inst& only = in.insts[leave.first_inst];
    const u32 at = v->g.place[v->leave];
    const u32 behind = only.op == OP_BR && v->g.first_pred[at + 1] - v->g.first_pred[at] == 1 ? only.a : v->leave;
    v->straight_out = true;
    auto known = [&](Operand o) {
        if (!is_inside(v, o)) return true;
        for (u32 k = 0; k < v->count && inst_at(v, k).op == OP_PHI; k++) {
            if (given(v, k, true) == o) return true;
        }
        return false;
    };
    // (To another such loop there is one way only, which that one may have to turn aside.)
    const Inst& there = block_end(in, behind);
    if (there.op == OP_CONDBR && (there.b == behind || there.type == behind)) v->straight_out = false;
    for (u32 b = 0; b < in.block_count && v->straight_out; b++) {
        if (b == v->b) continue;
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            Inst inst = in.insts[i];
            if (inst.op == OP_PHI) {
                for (u32 e = 0; e < inst.b; e++) {
                    const Operand value = in.extra[inst.a + 2 * e];
                    if (!is_inside(v, value)) continue;
                    const u32 from = in.extra[inst.a + 2 * e + 1];
                    v->straight_out &= known(value) && b == behind && from == (behind == v->leave ? v->b : v->leave);
                }
                continue;
            }
            each_operand(in.extra, &inst, [&](const Operand* slot) { v->straight_out &= !is_inside(v, *slot); });
        }
    }
}

// An address of the loop as what it starts from and the distance that never changes, when all that changes is steps.
struct Spot { Operand base, object; i64 from; };
Spot spot_of(const Vectors* v, Operand address) {
    Spot s = {};
    address_of(v->m, v->in.insts, address, &s.base, &s.from);
    s.object = s.base;
    for (u32 deep = 0; deep < 16 && is_value(s.object); deep++) {
        const Inst& inst = v->in.insts[op_payload(s.object) - 1];
        if (inst.op == OP_PTRADD) s.object = inst.a;
        else if (inst.op == OP_GEP) s.object = v->in.extra[inst.a];
        else if (inst.op == OP_PHI && is_inside(v, s.object)) s.object = given(v, index_of(v, s.object), false);
        else break;
    }
    return s;
}

// How often the loop goes around when that is known now; else 0.
u64 known_rounds(const Vectors* v) {
    const TypeId type = v->cut ? T_I32 : inst_at(v, v->counter).type;
    i64 start = 0, limit = 0;
    if (type == T_PTR || !int_value(v->m, given(v, v->counter, false), inst_at(v, v->counter).type, &start) || !int_value(v->m, v->limit, type, &limit)) return 0;
    if (v->cut) start = static_cast<i32>(start);
    if (v->stay != P_NE && !compare_ints(v->stay, start, limit)) return 0;
    const i64 step = v->parts[v->counter].step;
    const u64 far = (step < 0 ? static_cast<u64>(start) - static_cast<u64>(limit) : static_cast<u64>(limit) - static_cast<u64>(start)) & mask_of(int_bits(v->m, type));
    const u64 size = static_cast<u64>(step < 0 ? -step : step);
    return far / size + (v->with_limit || far % size != 0) + !v->of_next;  // (the last step may go past the limit)
}

struct Question { Operand store, other; u32 store_size, other_size; i64 other_step; };
// Whether the two go on by the same in each round.
bool go_together(const Question& q) { return q.store_size == q.other_size && q.other_step == q.store_size; }

// Whether the loop in block `b` can be done in vectors. `questions`: what has to be asked before.
bool look_at_loop(Vectors* v, u32 b, Array<Question>* questions) {
    Opt* o = v->o;
    Module* m = v->m;
    const View& in = v->in;
    const Block& block = in.blocks[b];
    v->b = b;
    v->first = block.first_inst;
    v->count = block.inst_count;
    if (v->count > MOST_IN_LOOP || in.insts[v->first].op != OP_PHI) return false;
    memset(v->parts, 0, sizeof(v->parts));
    questions->clear();

    bool works = false;
    for (u32 k = 0; k + 1 < v->count; k++) {
        const Inst& inst = inst_at(v, k);
        if (inst.op == OP_PHI && inst.b != 2) return false;
        if (inst.op == OP_CALL || inst.op == OP_ATOMICRMW || inst.op == OP_CMPXCHG || inst.op == OP_FENCE || inst.op == OP_VA_ARG || inst.op == OP_ALLOCA) return false;
        if ((inst.op == OP_LOAD || inst.op == OP_STORE) && (!is_plain(inst) || inst.sub)) return false;
        works |= inst.op == OP_LOAD || inst.op == OP_STORE;
        o->slots.clear();
        Inst copy = inst;
        inst_operand_slots(const_cast<u32*>(in.extra), &copy, &o->slots);
        for (const Operand* slot : o->slots) {
            if (is_inside(v, *slot)) part_of(v, *slot)->uses++;
        }
    }
    if (!works || !find_end(v)) return false;

    // What is steady.
    for (u32 k = 0; k + 1 < v->count; k++) {
        Part* p = &v->parts[k];
        const Inst& inst = inst_at(v, k);
        if (inst.op != OP_PHI) {
            if (inst.op != OP_LOAD && inst.op != OP_STORE && find_step(v, k, &p->step)) p->kind = K_STEADY;
        } else if (distance(v, given(v, k, true), op_value(v->first + k + 1), &p->step)) {
            p->kind = K_STEADY;
        } else if (find_sum(v, k) || find_flag(v, k)) {
            p->kind = K_SUM;
        } else {
            return false;
        }
    }
    // What is done in vectors: what is stored, and what is added up.
    u32 widest = 0;
    for (u32 k = 0; k + 1 < v->count; k++) {
        const Inst& inst = inst_at(v, k);
        if (inst.op == OP_STORE && !want(v, inst.a, inst.type)) return false;
        if (v->parts[k].flag) {
            v->parts[k].size = static_cast<u8>(want(v, v->parts[k].found, T_I1));
            if (!v->parts[k].size) return false;
        } else if (v->parts[k].kind == K_SUM && !want(v, given(v, k, true), inst.type)) {
            return false;
        }
        if (inst.op == OP_STORE) widest = max_of(widest, lane_size(inst.type));
    }
    u32 vectors = 0;
    bool converts = false;
    for (u32 k = 0; k + 1 < v->count; k++) {
        if (v->parts[k].kind != K_VECTOR && v->parts[k].kind != K_SUM && inst_at(v, k).op != OP_STORE) continue;
        vectors++;
        widest = max_of(widest, u32{v->parts[k].size});
    }
    if (vectors > MOST_VECTORS || !widest) return false;
    v->lanes = 16 / widest;
    u32 gathers = 0, once = 0;
    for (u32 k = 0; k + 1 < v->count; k++) {
        const Part& p = v->parts[k];
        const Inst& inst = inst_at(v, k);
        if (p.kind == K_SUM && p.size != widest) return false;
        if (p.kind == K_VECTOR && p.size != widest) converts = true;
        if (p.kind != K_VECTOR && inst.op != OP_STORE) continue;
        if (inst.op != OP_LOAD && inst.op != OP_STORE) continue;
        // The next element is right behind this one, or a load gathers them from where they are: a column, or a field of structs.
        const Operand address = inst.op == OP_LOAD ? inst.a : inst.b;
        const i64 size = lane_size(inst.type);
        i64 step = 0;
        if (!step_of(v, address, &step) || size * v->lanes < 4) return false;
        if (!step && inst.op == OP_LOAD) {
            // (One place, which only a store that may be to it kept in the loop: it is loaded before.)
            once++;
        } else if (step != size) {
            if (inst.op != OP_LOAD || size < 4 || size != widest || (step < size && step > -size) || step > MOST_APART || step < -MOST_APART) return false;
            gathers++;
        }
        want_round(v, address);
    }
    // (Each lane but the first is one instruction more then, which the others have to save.)
    if (3 * gathers > vectors - once) return false;
    if (converts && v->lanes == 2) return false;
    v->copies = v->lanes <= 4 && vectors <= 10 ? 2 : 1;

    if (const u64 rounds = known_rounds(v); rounds && rounds < 2 * v->lanes * v->copies) return false;

    // What may be the same memory.
    const i64 at_once = v->lanes * v->copies;
    for (u32 k = 0; k + 1 < v->count; k++) {
        const Inst& store = inst_at(v, k);
        if (store.op != OP_STORE) continue;
        const Spot to = spot_of(v, store.b);
        for (u32 n = 0; n + 1 < v->count; n++) {
            const Inst& other = inst_at(v, n);
            if (n == k || !(other.op == OP_STORE ? n > k : other.op == OP_LOAD && v->parts[n].kind == K_VECTOR)) continue;
            const Operand address = other.op == OP_STORE ? other.b : other.a;
            const Spot at = spot_of(v, address);
            const u32 size = lane_size(store.type), other_size = lane_size(other.type);
            if (at.base == to.base) {
                const i64 between = at.from - to.from;
                if (size != other_size || (between && between < at_once * size && between > -at_once * size)) return false;
                continue;
            }
            if (at.object != to.object && are_apart(m, in.insts, at.object, to.object)) continue;
            bool asked = false;
            for (const Question& q : *questions) asked |= q.store == store.b && q.other == address && q.other_size == other_size;
            if (asked) continue;
            if (questions->count == MOST_QUESTIONS) return false;
            i64 other_step = 0;
            step_of(v, address, &other_step);
            questions->push(Question{store.b, address, size, other_size, other_step});
        }
    }

    // Who leads here.
    if (!v->has_graph) {
        read_graph(o, in, &v->g);
        v->has_graph = true;
    }
    if (v->g.place[b] == OPT_NONE) return false;
    const u32* x = in.extra + in.insts[v->first].a;
    v->before = x[1] == b ? x[3] : x[1];
    if (v->before == b || v->g.first_pred[v->g.place[b] + 1] - v->g.first_pred[v->g.place[b]] != 2) return false;
    const Inst& way = block_end(in, v->before);
    if (way.op != OP_BR && way.op != OP_CONDBR && way.op != OP_SWITCH && way.op != OP_INVOKE) return false;
    find_ways_out(v);
    return true;
}

// ---- writing --------------------------------------------------------------------------------------

// Two numbers worked with, or what that is if both are known.
Operand reckon(Vectors* v, u8 op, TypeId type, Operand a, Operand b) {
    i64 x = 0, y = 0;
    const bool second = int_value(v->m, b, type, &y);
    if (second && !y && op != OP_AND && op != OP_MUL) return a;
    if (op == OP_ADD && int_value(v->m, a, type, &x) && !x) return b;
    if (second && int_value(v->m, a, type, &x)) {
        const u64 p = static_cast<u64>(x) & mask_of(int_bits(v->m, type)), q = static_cast<u64>(y);
        const u64 is = op == OP_ADD ? p + q : op == OP_SUB ? p - q : op == OP_MUL ? p * q : op == OP_AND ? p & q : op == OP_LSHR ? p >> q : p << q;
        return int_operand(v->m, type, static_cast<i64>(is));
    }
    return put(v, op, type, a, b);
}
Operand moved(Vectors* v, TypeId type, Operand from, Operand by) {  // `by`: of 64 bits for an address, else of `type`
    if (type != T_PTR) return reckon(v, OP_ADD, type, from, by);
    i64 k = 0;
    if (int_value(v->m, by, T_I64, &k) && !k) return from;
    return put(v, OP_PTRADD, T_I64, from, by);
}

// A steady value where the loop starts, or in the vectors' loop for the first element of a round.
Operand steady(Vectors* v, Operand o, bool at_start) {
    if (!is_inside(v, o)) return o;
    const u32 k = index_of(v, o);
    Part* p = &v->parts[k];
    Operand* there = at_start ? &p->start : &p->round;
    if (*there) return *there;
    const Inst& inst = inst_at(v, k);
    if (inst.op == OP_PHI) return *there = given(v, k, false);  // (those of a round are there)
    Array<Operand*> slots = {};
    slots.init(v->o->scratch, 8);
    Operand made[16] = {};
    Inst copy = inst;
    inst_operand_slots(const_cast<u32*>(v->in.extra), &copy, &slots);
    if (slots.count > 16) UC_CHECK(false);
    u32 n = 0;
    for (const Operand* slot : slots) made[n++] = steady(v, *slot, at_start);
    // (With numbers the loop starts from, mostly nothing, some of it is known.)
    i64 is = 0;
    if (inst.op == OP_ADD || inst.op == OP_SUB || inst.op == OP_MUL || inst.op == OP_SHL) return *there = reckon(v, inst.op, inst.type, made[0], made[1]);
    if (inst.op == OP_PTRADD && inst.type == T_I64) return *there = moved(v, T_PTR, made[0], made[1]);
    if ((inst.op == OP_ZEXT || inst.op == OP_SEXT || inst.op == OP_TRUNC) && int_value(v->m, made[0], inst.b, &is)) {
        return *there = int_operand(v->m, inst.type, inst.op == OP_ZEXT ? static_cast<i64>(static_cast<u64>(is) & mask_of(int_bits(v->m, inst.b))) : is);
    }
    if (inst.op == OP_GEP) {
        bool nowhere = true;
        for (u32 j = 1; j < n; j++) nowhere &= int_value(v->m, made[j], v->in.extra[inst.a + 2 * j - 1], &is) && !is;
        if (nowhere) return *there = made[0];
    }
    const u32 at = body_copy(v->o, v->out, v->in, v->first + k, v->loc);
    if (v->out->from.arena) v->out->from.data[at] = 0;
    slots.clear();
    inst_operand_slots(v->out->extra.data, &v->out->insts.data[at], &slots);
    n = 0;
    for (Operand* slot : slots) *slot = made[n++];
    return *there = op_value(at + 1);
}

Operand insert_first(Vectors* v, TypeId vector, Operand into, Operand value) {
    const u32 x = v->out->extra.count;
    u32* words = v->out->extra.push_n(4);
    words[0] = into;
    words[1] = value;
    words[2] = op_imm(0);
    words[3] = T_I64;
    return put(v, OP_INSERTELEMENT, vector, x, 0);
}
// Element n of the result is element first + n * step of `a`, as long as there are such; then any.
Operand shuffle(Vectors* v, TypeId from, Operand a, u32 count, u32 result_count, u32 first, u32 step) {
    const TypeId result = type_vector(v->m, v->m->types.data[from].elem, result_count);
    const u32 x = v->out->extra.count;
    u32* words = v->out->extra.push_n(3 + result_count);
    words[0] = a;
    words[1] = op_const(C_UNDEF);
    words[2] = from;
    for (u32 n = 0; n < result_count; n++) words[3 + n] = n < count ? first + n * step : 0xFFFFFFFF;
    return put(v, OP_SHUFFLEVECTOR, result, x, 0);
}
Operand cast(Vectors* v, TypeId to, TypeId from, Operand o) { return to == from ? o : put(v, OP_BITCAST, to, o, from); }

// A number in all lanes. A constant is one again.
Operand in_all(Vectors* v, Operand o, TypeId type) {
    const TypeId vector = vector_of(v, type);
    u8 bytes[16] = {};
    const u32 size = lane_size(type);
    const TypeId elem = lane_type(type);
    i64 address = 0;
    if (type == T_PTR && int_value(v->m, o, type, &address)) o = int_operand(v->m, T_I64, address);
    if (op_kind(o) != OPK_GLOBAL && !is_value(o) && number_bytes(v->m, o, elem, bytes)) {
        for (u32 k = size; k < 16; k += size) memcpy(bytes + k, bytes, size);
        if (const Operand made = number_of_bytes(v->m, vector, bytes)) return made;
    }
    if (type == T_PTR) o = put(v, OP_PTRTOINT, T_I64, o, T_PTR);
    return shuffle(v, vector, insert_first(v, vector, op_const(C_UNDEF), o), 16 / size, 16 / size, 0, 0);
}
// `first`, `first` + `step` and so on, as a constant.
Operand steps(Vectors* v, TypeId type, i64 first, i64 step) {
    u8 bytes[16] = {};
    const u32 size = lane_size(type);
    for (u32 k = 0; k < 16 / size; k++) {
        const u64 is = static_cast<u64>(first) + static_cast<u64>(step) * k;
        memcpy(bytes + k * size, &is, size);
    }
    return number_of_bytes(v->m, vector_of(v, type), bytes);
}

// An operand in copy `c` of the vectors.
Operand vector_at(Vectors* v, Operand o, TypeId type, u32 c) {
    if (!is_inside(v, o)) {
        for (const Lined& l : v->lined) {
            if (l.of == o && l.type == type) return l.vector;
        }
        UC_CHECK(false);
    }
    Part* p = part_of(v, o);
    if (p->kind == K_STEADY && !p->vec[c]) {
        const TypeId vector = vector_of(v, type);
        const Operand low = c ? vector_at(v, o, type, 0) : in_all(v, steady(v, o, false), type);
        p->vec[c] = put(v, OP_ADD, vector, low, c ? steps(v, type, p->step * static_cast<i64>(v->lanes * c), 0) : steps(v, type, 0, p->step));
    }
    return p->vec[c];
}
// Those from before the loop are made before it.
void line_up(Vectors* v, Operand o, TypeId type) {
    if (is_inside(v, o)) return;
    for (const Lined& l : v->lined) {
        if (l.of == o && l.type == type) return;
    }
    const Operand vector = in_all(v, o, type);
    v->lined.push(Lined{o, vector, type});
}

// What a compare is with: "below 26" is "at most 25" of unsigned numbers, which has an instruction.
Operand compared_with(const Vectors* v, const Inst& inst, u8* predicate) {
    i64 k = 0;
    *predicate = inst.sub;
    if (inst.op != OP_ICMP || inst.type == T_PTR || (inst.sub != P_ULT && inst.sub != P_UGT) || !int_value(v->m, inst.b, inst.type, &k) || k == (inst.sub == P_ULT ? 0 : -1)) return inst.b;
    *predicate = inst.sub == P_ULT ? u8{P_ULE} : u8{P_UGE};
    return int_operand(v->m, inst.type, inst.sub == P_ULT ? k - 1 : k + 1);
}

// Calls `visit` with each operand instruction `k` has as a vector, and its type.
template <class Visit>
void visit_vectors(const Vectors* v, u32 k, Visit visit) {
    const Inst& inst = inst_at(v, k);
    switch (inst.op) {
        case OP_PHI: case OP_LOAD: return;
        case OP_STORE: visit(inst.a, inst.type); return;
        case OP_SHL: case OP_LSHR: case OP_ASHR: visit(inst.a, inst.type); visit(inst.b, inst.type); return;
        case OP_FNEG: visit(inst.a, inst.type); return;
        case OP_SELECT: visit(v->in.extra[inst.b], inst.type); visit(v->in.extra[inst.b + 1], inst.type); return;
        case OP_ZEXT: case OP_SEXT: case OP_TRUNC: case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST: case OP_SITOFP:
            if (inst.b != T_I1) visit(inst.a, inst.b);
            return;
        case OP_ICMP: {
            u8 predicate = 0;
            visit(inst.a, inst.type);
            visit(compared_with(v, inst, &predicate), inst.type);
            return;
        }
        default:
            if (inst.type == T_I1) return;
            visit(inst.a, inst.type);
            visit(inst.b, inst.type);
            return;
    }
}

TypeId int_lane(u32 size) { return size == 1 ? T_I8 : size == 2 ? T_I16 : size == 4 ? T_I32 : T_I64; }

void write_vector(Vectors* v, u32 k, u32 c) {
    Module* m = v->m;
    const Inst& inst = inst_at(v, k);
    Part* p = &v->parts[k];
    Operand* to = &p->vec[c];
    const bool stores = inst.op == OP_STORE;
    const u32 size = stores ? lane_size(inst.type) : p->size;
    if (inst.op == OP_LOAD || stores) {
        const TypeId vector = vector_of(v, inst.type);
        Operand address = steady(v, stores ? inst.b : inst.a, false);
        i64 step = 0;
        step_of(v, stores ? inst.b : inst.a, &step);
        if (!stores && !step) return;  // (it is there)
        if (!stores && step != size) {
            // (As floats, which go from memory to where they are wanted.)
            const TypeId element = size == 4 ? T_FLOAT : T_DOUBLE, floats = type_vector(m, element, v->lanes);
            Operand all = op_const(C_UNDEF);
            for (u32 n = 0; n < v->lanes; n++) {
                Inst access = make_inst(OP_LOAD, element, moved(v, T_PTR, address, int_operand(m, T_I64, step * (c * v->lanes + n))), 0);
                access.flags = static_cast<u16>(align_of(m, inst));
                const Operand one = put(v, access);
                const u32 x = v->out->extra.count;
                u32* words = v->out->extra.push_n(4);
                words[0] = all;
                words[1] = one;
                words[2] = op_imm(static_cast<i32>(n));
                words[3] = T_I64;
                all = put(v, OP_INSERTELEMENT, floats, x, 0);
            }
            *to = cast(v, vector, floats, all);
            return;
        }
        const u32 bytes = size * v->lanes;
        if (c) address = put(v, OP_PTRADD, T_I64, address, int_operand(m, T_I64, c * bytes));
        const TypeId as = bytes == 16 ? vector : int_lane(bytes), whole = bytes == 16 ? vector : type_vector(m, as, 16 / bytes);
        Inst access = make_inst(inst.op, as, address, 0);
        access.flags = static_cast<u16>(align_of(m, inst));
        if (!stores) {
            *to = put(v, access);
            if (bytes != 16) *to = cast(v, vector, whole, insert_first(v, whole, op_const(C_ZERO), *to));
            return;
        }
        access.b = address;
        access.a = vector_at(v, inst.a, inst.type, c);
        if (bytes != 16) {
            access.a = cast(v, whole, vector, access.a);
            const u32 x = v->out->extra.count;
            u32* words = v->out->extra.push_n(3);
            words[0] = whole;
            words[1] = op_imm(0);
            words[2] = T_I64;
            access.a = put(v, OP_EXTRACTELEMENT, as, access.a, x);
        }
        put(v, access);
        return;
    }
    const TypeId vector = inst.type == T_I1 ? type_vector(m, T_I1, 16 / size) : vector_of(v, inst.type);
    switch (inst.op) {
        case OP_ICMP: case OP_FCMP: {
            u8 predicate = 0;
            const Operand with = compared_with(v, inst, &predicate);
            Inst compare = make_inst(inst.op, vector_of(v, inst.type), vector_at(v, inst.a, inst.type, c), vector_at(v, with, inst.type, c));
            compare.sub = predicate;
            compare.flags = inst.flags;
            *to = put(v, compare);
            return;
        }
        case OP_SELECT: {
            const u32* x = v->in.extra + inst.b;
            const Operand yes = vector_at(v, x[0], inst.type, c), no = vector_at(v, x[1], inst.type, c);
            const u32 at = v->out->extra.count;
            u32* words = v->out->extra.push_n(3);
            words[0] = yes;
            words[1] = no;
            words[2] = type_vector(m, T_I1, 16 / size);
            *to = put(v, OP_SELECT, vector, part_of(v, inst.a)->vec[c], at);
            return;
        }
        case OP_PTRTOINT: case OP_INTTOPTR: *to = vector_at(v, inst.a, inst.b, c); return;
        case OP_BITCAST: *to = cast(v, vector, vector_of(v, inst.b), vector_at(v, inst.a, inst.b, c)); return;
        case OP_SITOFP: *to = put(v, OP_SITOFP, vector, vector_at(v, inst.a, inst.b, c), vector_of(v, inst.b)); return;
        case OP_FNEG: *to = put(v, OP_FNEG, vector, vector_at(v, inst.a, inst.type, c), 0); return;
        case OP_ZEXT: case OP_SEXT: {
            if (inst.b == T_I1) {
                *to = put(v, inst.op, vector, part_of(v, inst.a)->vec[c], type_vector(m, T_I1, 16 / size));
                return;
            }
            // Twice as wide at a time: with zeroes behind each element, or itself, of which then the sign is left.
            *to = vector_at(v, inst.a, inst.b, c);
            for (u32 half = lane_size(inst.b); half < size; half *= 2) {
                const TypeId from = type_vector(m, int_lane(half), 16 / half), wide = type_vector(m, int_lane(2 * half), 8 / half);
                const u32 x = v->out->extra.count;
                u32* words = v->out->extra.push_n(3 + 16 / half);
                words[0] = *to;
                words[1] = inst.op == OP_ZEXT ? op_const(C_ZERO) : *to;
                words[2] = from;
                for (u32 n = 0; n < 16 / half; n++) words[3 + n] = n / 2 + (n % 2 ? 16 / half : 0);
                *to = cast(v, wide, from, put(v, OP_SHUFFLEVECTOR, from, x, 0));
                if (inst.op == OP_SEXT) *to = put(v, OP_ASHR, wide, *to, steps(v, int_lane(2 * half), half * 8, 0));
            }
            return;
        }
        case OP_TRUNC: {
            const u32 from = lane_size(inst.b);
            *to = shuffle(v, vector, cast(v, vector, vector_of(v, inst.b), vector_at(v, inst.a, inst.b, c)), 16 / from, 16 / size, 0, from / size);
            return;
        }
        default: {
            const bool masks = inst.type == T_I1;
            Inst same = make_inst(inst.op, vector, 0, 0);
            same.a = masks ? part_of(v, inst.a)->vec[c] : vector_at(v, inst.a, inst.type, c);
            same.b = masks ? part_of(v, inst.b)->vec[c] : vector_at(v, inst.b, inst.type, c);
            if (inst.op >= OP_FADD && inst.op <= OP_FREM) same.flags = inst.flags;
            *to = put(v, same);
            return;
        }
    }
}

// Goes to `yes` if `condition` holds, and else to `no`.
void put_question(Vectors* v, Operand condition, u32 yes, u32 no) { body_put(v->out, make_inst(OP_CONDBR, static_cast<TypeId>(no), condition, yes), v->loc); }
Operand compare(Vectors* v, u8 predicate, TypeId type, Operand a, Operand b) {
    Inst test = make_inst(OP_ICMP, type, a, b);
    test.sub = predicate;
    return put(v, test);
}
void put_phi_entry(Body* out, Inst* phi, Operand value, u32 from) {
    // (Its words move to the end, where there is room.)
    const u32 old = phi->a, at = out->extra.count;
    out->extra.push_n(2 * phi->b + 2);
    memcpy(out->extra.data + at, out->extra.data + old, u64{phi->b} * 8);
    out->extra.data[at + 2 * phi->b] = value;
    out->extra.data[at + 2 * phi->b + 1] = from;
    phi->a = at;
    phi->b++;
}

// What is tested at the loop's end, before the first round.
Operand first_tested(Vectors* v) {
    const Operand start = given(v, v->counter, false);
    i64 is = 0;
    if (!v->cut) return start;
    return int_value(v->m, start, T_I64, &is) ? int_operand(v->m, T_I32, static_cast<i32>(is)) : put(v, OP_TRUNC, T_I32, start, T_I64);
}

// How often the loop goes around, in 64 bits, of what is known before it. (0 when it is too often for that.)
Operand count_rounds(Vectors* v) {
    const TypeId type = v->cut ? T_I32 : inst_at(v, v->counter).type;
    Operand start = first_tested(v), limit = steady(v, v->limit, true);
    const i64 step = v->parts[v->counter].step;
    const TypeId number = type == T_PTR ? T_I64 : type;
    if (type == T_PTR) {
        start = put(v, OP_PTRTOINT, T_I64, start, T_PTR);
        limit = put(v, OP_PTRTOINT, T_I64, limit, T_PTR);
    }
    Operand n = step < 0 ? reckon(v, OP_SUB, number, start, limit) : reckon(v, OP_SUB, number, limit, start);
    if (number == T_I32) {
        i64 k = 0;
        n = int_value(v->m, n, number, &k) ? int_operand(v->m, T_I64, static_cast<i64>(static_cast<u64>(k) & 0xFFFFFFFF)) : put(v, OP_ZEXT, T_I64, n, T_I32);
    }
    u32 log = 0;
    for (u64 size = static_cast<u64>(step < 0 ? -step : step); size > 1; size /= 2) log++;
    // (The last step may go past the limit, unless the two are to meet.)
    if (log && v->stay != P_NE && !v->with_limit) n = reckon(v, OP_ADD, T_I64, n, int_operand(v->m, T_I64, (i64{1} << log) - 1));
    n = reckon(v, OP_LSHR, T_I64, n, int_operand(v->m, T_I64, log));
    return reckon(v, OP_ADD, T_I64, n, int_operand(v->m, T_I64, !v->of_next + v->with_limit));
}

// The blocks written before the loop, by their numbers in `out`.
struct NewBlocks {
    u32 first, count;       // the questions, each in a block of its own
    u32 whole, prepare;     // where a "no" goes, and from there to the loop as it was; and where the last "yes" does
    u32 vectors, after;     // the vectors' loop, and what follows it
    u32 straight;           // straight on behind the loop: only when `straight_out`
};

// The questions, and the block a "no" goes to. Returns the rounds there are, of which `known` is the number when that is not 0.
// `orders`: that the counter starts below its limit is asked too.
Operand write_questions(Vectors* v, const Array<Question>& questions, const NewBlocks& at, u64 known, bool orders) {
    Module* m = v->m;
    Body* out = v->out;
    const u32 chunk = v->lanes * v->copies;
    u32 asked = 0;
    auto ask = [&](Operand condition) {
        asked++;
        put_question(v, condition, asked == at.count ? at.prepare : at.first + asked, at.whole);
        body_close(out);
        body_open(out);
    };
    body_open(out);
    if (orders) {
        const Operand start = first_tested(v), limit = steady(v, v->limit, true);
        ask(compare(v, v->stay == P_NE ? u8{P_UGT} : swapped(v->stay), v->cut ? T_I32 : inst_at(v, v->counter).type, limit, start));
    }
    const Operand rounds = known ? int_operand(m, T_I64, static_cast<i64>(known)) : count_rounds(v);
    if (!known) ask(compare(v, v->straight_out ? P_UGE : P_UGT, T_I64, rounds, int_operand(m, T_I64, chunk)));
    for (const Question& q : questions) {
        const Operand to = put(v, OP_PTRTOINT, T_I64, steady(v, q.store, true), T_PTR), other = put(v, OP_PTRTOINT, T_I64, steady(v, q.other, true), T_PTR);
        if (go_together(q)) {
            // Both go on by the same: it is enough that they are never both among the elements of one round.
            const i64 far = i64{chunk} * q.store_size;
            const Operand between = put(v, OP_ADD, T_I64, put(v, OP_SUB, T_I64, to, other), int_operand(m, T_I64, far - 1));
            ask(compare(v, P_UGT, T_I64, between, int_operand(m, T_I64, 2 * far - 2)));
            continue;
        }
        auto after = [&](Operand from, i64 step) {
            const u64 far = static_cast<u64>(step);
            const bool shifts = step > 0 && !(far & (far - 1));
            return put(v, OP_ADD, T_I64, from, shifts ? reckon(v, OP_SHL, T_I64, rounds, int_operand(m, T_I64, std::countr_zero(far))) : reckon(v, OP_MUL, T_I64, rounds, int_operand(m, T_I64, step)));
        };
        // (Where the first byte of the other is, and where it ends. What goes down is where it will be one round too late, which is before all of it.)
        const Operand low = q.other_step < 0 ? after(other, q.other_step) : other;
        const Operand high = q.other_step <= 0 ? put(v, OP_ADD, T_I64, other, int_operand(m, T_I64, q.other_size)) : after(other, q.other_step);
        // (Behind each other in either order: a "no" to the first is asked the second.)
        asked += 2;
        put_question(v, compare(v, P_ULE, T_I64, after(to, q.store_size), low), asked == at.count ? at.prepare : at.first + asked, at.first + asked - 1);
        body_close(out);
        body_open(out);
        put_question(v, compare(v, P_ULE, T_I64, high, to), asked == at.count ? at.prepare : at.first + asked, at.whole);
        body_close(out);
        body_open(out);
    }
    UC_CHECK(asked == at.count && out->blocks.count - 1 == at.whole);
    body_put(out, make_inst(OP_BR, T_VOID, v->b, 0), v->loc);
    body_close(out);
    return rounds;
}

// Where the steady phi `k` is when `done` rounds are.
Operand steady_after(Vectors* v, u32 k, Operand done) {
    Module* m = v->m;
    const TypeId type = inst_at(v, k).type, number = type == T_PTR ? T_I64 : type;
    i64 is = 0;
    Operand n = done;
    if (number != T_I64) n = int_value(m, done, T_I64, &is) ? int_operand(m, number, is) : put(v, OP_TRUNC, number, done, T_I64);
    const i64 step = v->parts[k].step;
    const u64 size = static_cast<u64>(step);
    if (size && !(size & (size - 1))) {
        u32 log = 0;
        while (u64{1} << log != size) log++;
        if (log < int_bits(m, number)) n = reckon(v, OP_SHL, number, n, int_operand(m, number, log));
        else n = int_operand(m, number, 0);
    } else {
        n = reckon(v, OP_MUL, number, n, int_operand(m, number, step));
    }
    return moved(v, type, steady(v, op_value(v->first + k + 1), true), n);
}

// The vectors' loop, which ends when the steady `ends_by` is at `end`.
void write_vectors_loop(Vectors* v, const NewBlocks& at, u32 ends_by, Operand end) {
    Module* m = v->m;
    Body* out = v->out;
    const u32 chunk = v->lanes * v->copies;
    body_open(out);
    struct Given { u32 inst, k, copy; };
    Array<Given> phis = {};
    phis.init(v->o->scratch, 16);
    auto put_phi = [&](u32 k, u32 c, TypeId type, Operand before) {
        const u32 x = out->extra.count;
        u32* words = out->extra.push_n(4);
        words[0] = before;
        words[1] = at.prepare;
        words[2] = 0;  // (when it is known)
        words[3] = at.vectors;
        const Operand phi = put(v, OP_PHI, type, x, 2);
        phis.push(Given{op_payload(phi) - 1, k, c});
        return phi;
    };
    for (u32 k = 0; k < v->count; k++) {
        Part* p = &v->parts[k];
        const TypeId type = inst_at(v, k).type;
        if (p->kind == K_STEADY && p->wanted && is_counted(inst_at(v, k))) p->round = put_phi(k, 0, type, p->start);
        if (p->kind != K_SUM) continue;
        const TypeId of = p->flag ? int_lane(p->size) : type;
        const Operand nothing = steps(v, of, p->op == OP_AND ? -1 : 0, 0);
        for (u32 c = 0; c < v->copies; c++) p->vec[c] = put_phi(k, c, vector_of(v, of), nothing);
    }
    for (u32 c = 0; c < v->copies; c++) {
        for (u32 k = 0; k + 1 < v->count; k++) {
            if (v->parts[k].kind == K_VECTOR || inst_at(v, k).op == OP_STORE) write_vector(v, k, c);
        }
    }
    Operand last = 0;
    for (const Given& phi : phis) {
        const Part& p = v->parts[phi.k];
        Operand next = 0;
        if (p.kind == K_STEADY) {
            const TypeId type = inst_at(v, phi.k).type;
            next = moved(v, type, p.round, int_operand(m, type == T_PTR ? T_I64 : type, static_cast<i64>(static_cast<u64>(p.step) * chunk)));
            v->parts[phi.k].next = next;
            if (phi.k == ends_by) last = next;
        } else if (p.flag) {
            const TypeId vector = vector_of(v, int_lane(p.size));
            const Operand found = put(v, OP_SEXT, vector, part_of(v, p.found)->vec[phi.copy], type_vector(m, T_I1, 16 / p.size));
            next = part_of(v, given(v, phi.k, true))->vec[phi.copy] = put(v, OP_OR, vector, p.vec[phi.copy], found);
        } else {
            next = part_of(v, given(v, phi.k, true))->vec[phi.copy];
        }
        out->extra.data[out->insts.data[phi.inst].a + 2] = next;
    }
    put_question(v, compare(v, P_NE, inst_at(v, ends_by).type, last, end), at.vectors, at.after);
    body_close(out);
}

// What the sum `k` has come to behind the vectors' loop: its vectors put together, and what it started from.
Operand write_sum(Vectors* v, u32 k) {
    Module* m = v->m;
    Body* out = v->out;
    const Part& p = v->parts[k];
    const TypeId type = inst_at(v, k).type, of = p.flag ? int_lane(p.size) : type, vector = vector_of(v, of);
    const Operand start = given(v, k, false);
    const u8 op = p.flag ? u8{OP_OR} : p.op;
    const Part& next = *part_of(v, given(v, k, true));
    Operand sum = next.vec[0];
    for (u32 c = 1; c < v->copies; c++) sum = put(v, op, vector, sum, next.vec[c]);
    // (Halves onto each other, as numbers of 32 bits at least, which any processor moves around in one step.)
    for (u32 n = v->lanes / 2; n; n /= 2) sum = put(v, op, vector, sum, shuffle(v, vector, sum, n, v->lanes, n, 1));
    const u32 x = out->extra.count;
    u32* words = out->extra.push_n(3);
    words[0] = vector;
    words[1] = op_imm(0);
    words[2] = T_I64;
    sum = put(v, OP_EXTRACTELEMENT, of, sum, x);
    if (p.flag) {
        const Operand found = put(v, OP_ZEXT, type, compare(v, P_NE, of, sum, int_operand(m, of, 0)), T_I1);
        return reckon(v, OP_OR, type, found, reckon(v, OP_AND, type, start, int_operand(m, type, 1)));
    }
    i64 is = 0;
    const bool from_nothing = int_value(m, start, type, &is) && is == (p.op == OP_AND ? -1 : 0);
    return from_nothing ? sum : put(v, p.op, type, sum, start);
}

// Goes straight on behind the loop, with what is known now.
void write_straight(Vectors* v, const Operand* reached, u32 straight) {
    Body* out = v->out;
    const Block& leave = v->in.blocks[v->leave];
    const Inst& only = v->in.insts[leave.first_inst];
    const u32 at = v->g.place[v->leave];
    const bool passes = only.op == OP_BR && v->g.first_pred[at + 1] - v->g.first_pred[at] == 1;
    const u32 to = passes ? only.a : v->leave, from = passes ? v->leave : v->b;
    body_open(out);
    body_put(out, make_inst(OP_BR, T_VOID, to, 0), v->loc);
    body_close(out);
    for (u32 i = v->in.blocks[to].first_inst; out->insts.data[i].op == OP_PHI; i++) {
        Inst* phi = &out->insts.data[i];
        for (u32 e = 0; e < phi->b; e++) {
            if (out->extra.data[phi->a + 2 * e + 1] != from) continue;
            Operand value = out->extra.data[phi->a + 2 * e];
            for (u32 k = 0; k < v->count && inst_at(v, k).op == OP_PHI && is_inside(v, value); k++) {
                if (given(v, k, true) == value) value = reached[k];
            }
            put_phi_entry(out, phi, value, straight);
            break;
        }
    }
}

// Writes what comes before the loop. The loop itself and all else is in `out` already, its values and blocks as they were.
void write_loop(Vectors* v, const Array<Question>& questions) {
    Module* m = v->m;
    Body* out = v->out;
    const u32 chunk = v->lanes * v->copies;
    v->loc = v->in.locs ? v->in.locs[v->first + v->count - 1] : 0;
    v->lined.clear();
    const Inst& counter = inst_at(v, v->counter);
    const Operand start = given(v, v->counter, false);
    // (Of a known number either some are left or none.)
    const u64 known = known_rounds(v);
    const bool none_left = known && v->straight_out && known % chunk == 0;
    if (known && !none_left) v->straight_out = false;
    i64 known_start = 0;
    const bool from_nothing = int_value(m, start, counter.type, &known_start) && !known_start;
    // (That the counter starts below its limit: for "not equal" only of a number of 32 bits that is widened.)
    const bool orders = !known && (v->stay != P_NE || ((counter.type == T_I32 || v->cut) && !from_nothing)) && !is_ordered(v);

    NewBlocks at = {};
    at.first = out->blocks.count;
    at.count = !known + orders + questions.count;
    for (const Question& q : questions) at.count += !go_together(q);
    at.whole = at.first + at.count;
    at.prepare = at.whole + 1;
    at.vectors = at.whole + 2;
    at.after = at.whole + 3;
    at.straight = at.whole + 4;
    const Operand rounds = write_questions(v, questions, at, known, orders);

    // What the vectors need that does not change.
    body_open(out);
    for (u32 k = 0; k + 1 < v->count; k++) {
        if (v->parts[k].kind != K_VECTOR && inst_at(v, k).op != OP_STORE) continue;
        visit_vectors(v, k, [&](Operand o, TypeId type) { line_up(v, o, type); });
        visit_vectors(v, k, [&](Operand o, TypeId) {
            if (is_inside(v, o) && part_of(v, o)->kind == K_STEADY) want_round(v, o);
        });
    }
    for (u32 k = 0; k + 1 < v->count; k++) {
        const Inst& inst = inst_at(v, k);
        i64 step = 0;
        if (v->parts[k].kind != K_VECTOR || inst.op != OP_LOAD || !step_of(v, inst.a, &step) || step) continue;
        Inst load = make_inst(OP_LOAD, inst.type, steady(v, inst.a, true), 0);
        load.flags = static_cast<u16>(align_of(m, inst));
        const Operand all = in_all(v, put(v, load), inst.type);
        for (u32 c = 0; c < v->copies; c++) v->parts[k].vec[c] = all;
    }
    const Operand most = v->straight_out ? rounds : reckon(v, OP_SUB, T_I64, rounds, int_operand(m, T_I64, 1));
    const Operand done = reckon(v, OP_AND, T_I64, most, int_operand(m, T_I64, -i64{chunk}));
    // The vectors' loop ends by a phi it has in any case, or by the counter.
    u32 ends_by = v->counter;
    for (u32 k = 0; k < v->count && !v->parts[v->counter].wanted; k++) {
        const Part& p = v->parts[k];
        if (p.kind == K_STEADY && p.wanted && p.step && is_counted(inst_at(v, k)) && (inst_at(v, k).type == T_PTR || inst_at(v, k).type == T_I64)) ends_by = k;
    }
    v->parts[ends_by].wanted = true;
    const Operand end = steady_after(v, ends_by, done);
    for (u32 k = 0; k < v->count; k++) {
        if (v->parts[k].kind == K_STEADY && v->parts[k].wanted && is_counted(inst_at(v, k))) steady(v, op_value(v->first + k + 1), true);
    }
    body_put(out, make_inst(OP_BR, T_VOID, at.vectors, 0), v->loc);
    body_close(out);

    write_vectors_loop(v, at, ends_by, end);

    // After it: what the loop goes on from, or what it would have come to.
    body_open(out);
    Operand* reached = push_array_zero<Operand>(v->o->scratch, v->count);
    for (u32 k = 0; k < v->count && inst_at(v, k).op == OP_PHI; k++) {
        const Part& p = v->parts[k];
        if (p.kind == K_STEADY) reached[k] = p.next ? p.next : steady_after(v, k, done);
        else reached[k] = write_sum(v, k);
    }
    if (v->straight_out && !known) put_question(v, compare(v, P_EQ, T_I64, done, rounds), at.straight, v->b);
    else if (none_left) body_put(out, make_inst(OP_BR, T_VOID, at.straight, 0), v->loc);
    else body_put(out, make_inst(OP_BR, T_VOID, v->b, 0), v->loc);
    body_close(out);

    // The loop as it was goes on from there, or starts.
    for (u32 k = 0; k < v->count && inst_at(v, k).op == OP_PHI; k++) {
        Inst* phi = &out->insts.data[v->first + k];
        u32* x = out->extra.data + phi->a;
        for (u32 e = 0; e < phi->b; e++) {
            if (x[2 * e + 1] != v->b) x[2 * e + 1] = at.whole;
        }
        if (!none_left) put_phi_entry(out, phi, reached[k], at.after);
    }
    Inst* way = &out->insts.data[v->in.blocks[v->before].first_inst + v->in.blocks[v->before].inst_count - 1];
    each_successor(out->extra.data, way, [&](u32* slot) {
        if (*slot == v->b) *slot = at.count ? at.first : at.prepare;
    });
    if (v->straight_out) write_straight(v, reached, at.straight);
}

}  // namespace

bool opt_loops(Opt* o, const View& in, Body* out) {
    if (!opt_on(o, OPT_LOOPS)) return false;
    auto may_be = [&](u32 b) {
        const Inst& end = block_end(in, b);
        return end.op == OP_CONDBR && (end.b == b || end.type == b);
    };
    // (Most functions have no such loop.)
    bool any = false;
    for (u32 b = 0; b < in.block_count && !any; b++) any = may_be(b);
    if (!any) return false;

    Vectors* v = push_array_zero<Vectors>(o->scratch, 1);
    v->o = o;
    v->m = o->m;
    v->in = in;
    v->out = out;
    v->lined.init(o->scratch, 16);
    Array<Question> questions = {};
    questions.init(o->scratch, MOST_QUESTIONS);
    any = false;
    for (u32 b = 0; b < in.block_count; b++) {
        if (!may_be(b) || !look_at_loop(v, b, &questions) || !opt_may(o, OPT_LOOPS)) continue;
        if (!any) {
            any = true;
            // All as it is, so that every value and block keeps its number. What is new comes behind.
            body_init(out, o->scratch, in);
            for (u32 i = 0; i < in.arg_count; i++) body_put_for(out, in.insts[i], in.locs ? in.locs[i] : 0, i);
            for (u32 k = 0; k < in.block_count; k++) {
                body_open(out);
                for (u32 i = in.blocks[k].first_inst; i < in.blocks[k].first_inst + in.blocks[k].inst_count; i++) body_copy(o, out, in, i, in.locs ? in.locs[i] : 0);
                body_close(out);
            }
        }
        write_loop(v, questions);
    }
    if (any) carry_over(o, in, out, nullptr, nullptr);
    return any;
}

}  // namespace uc::be
