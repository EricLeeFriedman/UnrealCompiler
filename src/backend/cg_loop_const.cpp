// Constants in the registers of a loop. An instruction reads a floating-point or vector constant from
// memory, and a loop with several does that in every round, which keeps the processor's load ports
// busy. So the constants of an innermost loop get callee-saved registers that no variable was given
// there, as far as those last, and the block that goes to the loop loads them.
//
// Which constants the code of an instruction will want is worked out here, before there is code: its
// operands, and the masks for a sign. One that is missed is read from memory, and one that turns out
// not to be wanted costs its load, so this need not follow every case of the code generator.
#include "backend/cg.h"

#include <algorithm>

namespace uc::be {

namespace {

// What is known of the loop of a block.
struct Entry {
    u32 from;     // the position of the only block outside that goes to the loop, or NOT_ONE
    u32 outside;  // how many edges from outside have been seen
};
constexpr u32 NO_LOOP = 0xFFFFFFFF, NOT_ONE = 0xFFFFFFFF;

// Constants that cost nothing to make are not worth a register: zero, and for integers all ones.
bool worth_keeping(FnCg* c, Operand o, TypeId t) {
    const TyInfo ti = type_info(c, t);
    if (op_kind(o) != OPK_CONST || ti.cls != C_XMM || ti.kind == TY_HALF) return false;
    const Type type = c->m->types[t];
    if (type.kind == TY_VECTOR && (is_mask(ti) || c->m->types[type.elem].kind == TY_PTR)) return false;
    const Const k = c->m->consts[op_payload(o)];
    if (type.kind != TY_VECTOR) return k.kind == CK_FP && k.bits != 0;
    if (k.kind == CK_BYTES) return true;
    if (k.kind != CK_AGG) return false;
    const Operand* elems = c->m->const_elems.data + k.bits;
    for (u64 i = 0; i < type.count; i++) {
        i64 v = 0;
        if (!const_int(c, elems[i], type.elem, &v) || v != -1) return true;
    }
    return false;
}

// Calls want(entry of the pool) for each constant `inst` will read.
template <class Want>
void visit_constants(FnCg* c, const Inst& inst, Want want) {
    auto operand = [&](Operand o, TypeId t) {
        if (worth_keeping(c, o, t)) want(pool_operand(c, o, t));
    };
    const u32* x = c->extra;
    switch (inst.op) {
        case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_ICMP: case OP_FCMP:
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_AND: case OP_OR: case OP_XOR:
            operand(inst.a, inst.type);
            operand(inst.b, inst.type);
            return;
        case OP_SELECT:
            operand(x[inst.b], inst.type);
            operand(x[inst.b + 1], inst.type);
            return;
        case OP_FNEG: {
            const TyInfo ti = type_info(c, inst.type);
            if (ti.cls != C_XMM || ti.kind == TY_HALF) return;
            const TyInfo elem = type_info(c, is_vector(c, inst.type) ? c->m->types[inst.type].elem : inst.type);
            if (elem.kind != TY_HALF) want(pool_splat(c, elem.kind == TY_DOUBLE ? 0x8000000000000000 : 0x8000000080000000));
            return;
        }
        case OP_CALL: {
            const CallWords* call = reinterpret_cast<const CallWords*>(x + inst.a);
            const CallArg* args = reinterpret_cast<const CallArg*>(x + inst.a + CALL_WORDS);
            const u32 which = called_intrinsic(c, call);
            if (!which || intrinsic_calls(c, call, which) || intrinsic_ignores_arguments(which)) return;
            for (u32 k = 0; k < call->arg_count; k++) operand(args[k].value, args[k].type);
            if (intrinsic_lane_kind(which) != LN_FABS) return;
            const TypeId t = args[0].type;
            const TyInfo elem = type_info(c, is_vector(c, t) ? c->m->types[t].elem : t);
            if (elem.kind != TY_HALF) want(pool_splat(c, elem.kind == TY_DOUBLE ? 0x7FFFFFFFFFFFFFFF : 0x7FFFFFFF7FFFFFFF));
            return;
        }
        default: return;
    }
}

}  // namespace

void choose_loop_consts(FnCg* c, Slice<const Loop> loops, Stretches* taken) {
    // (A funclet has registers of its own to save, and unwinding could go around the loads.)
    if (!loops.count || c->parts.count) return;
    static constexpr Reg registers[] = {XMM6, XMM7, XMM8, XMM9, XMM10, XMM11};  // (the others are left for temporaries)
    constexpr u32 count = sizeof(registers) / sizeof(registers[0]);

    // By position: the innermost loop there, which is one that has no other in it.
    u32* loop_at = push_array<u32>(c->scratch, c->order_count);
    memset(loop_at, 0xFF, u64{c->order_count} * 4);
    Entry* entries = push_array_zero<Entry>(c->scratch, loops.count);
    bool any = false;
    for (u32 n = 0; n < loops.count; n++) {
        if (!(c->block_flags[c->order[loops[n].first]] & BF_LOOP)) continue;
        any = true;
        for (u32 k = loops[n].first; k <= loops[n].last; k++) loop_at[k] = n;
    }
    if (!any) return;
    for (u32 k = 0; k < c->order_count; k++) {
        const Inst& t = terminator(c, c->order[k]);
        visit_successors(c, t, [&](u32 to) {
            const u32 at = c->position[to], n = loop_at[at];
            if (n == NO_LOOP || loop_at[k] == n) return;
            const bool good = entries[n].outside++ == 0 && at == loops[n].first && loop_at[k] == NO_LOOP && k < at && (t.op == OP_BR || t.op == OP_CONDBR);
            entries[n].from = good ? k : NOT_ONE;
        });
    }

    for (u32 n = 0; n < loops.count; n++) {
        const Loop loop = loops[n];
        if (loop_at[loop.first] != n || !entries[n].outside || entries[n].from == NOT_ONE) continue;
        LoopConst found[16] = {};
        u32 found_count = 0;
        for (u32 k = loop.first; k <= loop.last; k++) {
            const Block& b = c->blocks[c->order[k]];
            for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
                if (c->values[i].flags & VF_DEAD) continue;
                visit_constants(c, c->insts[i], [&](u32 pool) {
                    u32 at = 0;
                    while (at < found_count && found[at].pool != pool) at++;
                    if (at == 16) return;
                    if (at == found_count) found[found_count++] = LoopConst{pool, NO_REG, entries[n].from, loop.first, loop.last, 0};
                    found[at].uses++;
                });
            }
        }
        std::stable_sort(found, found + found_count, [](const LoopConst& x, const LoopConst& y) { return x.uses > y.uses; });
        for (u32 f = 0, r = 0; f < found_count && c->loop_consts.count < MOST_LOOP_CONSTS; f++) {
            while (r < count && !take_stretch(taken, registers[r], entries[n].from, loop.last)) r++;
            if (r == count) break;
            found[f].reg = registers[r++];
            c->saved |= reg_bit(found[f].reg);
            c->loop_consts.push(found[f]);
            c->block_flags[c->order[entries[n].from]] |= BF_LOOP_CONSTS;
        }
    }
    std::stable_sort(c->loop_consts.begin(), c->loop_consts.end(), [](const LoopConst& x, const LoopConst& y) { return x.first < y.first; });
}

void enter_loop_consts(FnCg* c) {
    if (c->loop_const < c->loop_const_end && c->at <= c->loop_consts[c->loop_const].last) return;
    c->loop_const = c->loop_const_end;
    while (c->loop_const_end < c->loop_consts.count && c->loop_consts[c->loop_const_end].first == c->at) c->loop_const_end++;
}

void load_loop_consts(FnCg* c) {
    for (const LoopConst& k : c->loop_consts) {
        if (k.before == c->at) x_load(&c->a, c->cg->pool[k.pool].size, k.reg, pool_mem(k.pool));
    }
}

}  // namespace uc::be
