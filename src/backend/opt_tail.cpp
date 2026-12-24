// Calls that are the last thing a function does: docs/backend/optimizer.md, "Calls at the end".
#include "backend/opt_body.h"

namespace uc::be {
namespace {

// What is passed and returned in one register or eight bytes of the stack.
bool is_small(const Module* m, TypeId t) {
    const Type& type = m->types.data[t];
    return (type.kind == TY_INT && type.count <= 64) || type.kind == TY_PTR || type.kind == TY_FLOAT || type.kind == TY_DOUBLE;
}

u32 attrs_of(const Module* m, u32 attrs) { return attrs ? m->param_attrs.data[attrs].flags : 0; }

// Whether an address is of one of the function's stack slots.
bool in_a_slot(const View& v, Operand o) {
    while (is_value(o)) {
        const Inst& inst = v.insts[op_payload(o) - 1];
        if (inst.op == OP_ALLOCA) return true;
        if (inst.op != OP_PTRADD) return false;
        o = inst.a;
    }
    return false;
}

// Whether other code may know where one of the function's stack slots is.
bool shows_a_slot(Opt* o, const View& v) {
    Module* m = o->m;
    for (u32 i = v.arg_count; i < v.inst_count; i++) {
        const Inst& inst = v.insts[i];
        if (inst.op == OP_LOAD || inst.op == OP_PTRADD || inst.op == OP_ICMP) continue;
        if (inst.op == OP_STORE) {
            if (in_a_slot(v, inst.a)) return true;
            continue;
        }
        if (inst.op == OP_CALL && op_kind(call_words(v.extra, inst)->callee) == OPK_GLOBAL) {
            const u8 which = m->symbols.data[op_payload(call_words(v.extra, inst)->callee)].intrinsic;
            if (which == I_MEMCPY || which == I_MEMMOVE || which == I_MEMSET || which == I_LIFETIME || which == I_DBG) continue;
        }
        o->slots.clear();
        inst_operand_slots(m, const_cast<u32*>(v.extra), const_cast<Inst*>(&inst), &o->slots);
        for (const Operand* slot : o->slots) {
            if (in_a_slot(v, *slot)) return true;
        }
    }
    return false;
}

// Whether something but `call`'s own argument in the same place uses one of the arguments that came on the stack.
bool uses_stack_arguments(Opt* o, const View& v) {
    for (u32 i = v.arg_count; i < v.inst_count; i++) {
        o->slots.clear();
        inst_operand_slots(o->m, const_cast<u32*>(v.extra), const_cast<Inst*>(&v.insts[i]), &o->slots);
        for (const Operand* slot : o->slots) {
            if (is_value(*slot) && op_payload(*slot) > 4 && op_payload(*slot) <= v.arg_count) return true;
        }
    }
    return false;
}

// Whether the callee can be given the function's own frame: its arguments fit where the function's were, and what it
// returns is where the function's caller looks for it.
bool can_take_over(Opt* o, const View& v, const Function& f, const Inst& inst, TypeId returned) {
    const Module* m = o->m;
    if (inst.op != OP_CALL || inst.sub == TAIL_MUSTTAIL || inst.sub == TAIL_NOTAIL || inst.flags & CALL_FORWARDS_VARARGS) return false;
    const CallWords* call = call_words(v.extra, inst);
    const CallArg* args = call_args(v.extra, inst);
    if (call->cconv || call->funclet || callee_flags(o, call) & SYM_INTRINSIC) return false;
    if (op_kind(call->callee) == OPK_CONST && m->consts.data[op_payload(call->callee)].kind == CK_ASM) return false;
    if (op_kind(call->callee) == OPK_GLOBAL && m->symbols.data[op_payload(call->callee)].intrinsic != I_NOT) return false;
    if (inst.type != T_VOID && !is_small(m, inst.type)) return false;
    if (returned != T_VOID) {
        constexpr u32 extended = PA_ZEROEXT | PA_SIGNEXT;
        if (inst.type != returned || (attrs_of(m, f.ret_attrs) & extended) != (attrs_of(m, call->ret_attrs) & extended)) return false;
    }
    if (call->arg_count > 4 && call->arg_count > v.arg_count) return false;
    // A function that returns something in memory gives its address back, as the callee does when it is the same.
    u32 result = 0;
    for (u32 k = 0; k < v.arg_count; k++) {
        if (call->arg_count > 4 && !is_small(m, v.insts[k].type)) return false;
        if (attrs_of(m, v.insts[k].a) & PA_SRET) result = k + 1;
    }
    bool same_result = false, writes = false;
    for (u32 k = 0; k < call->arg_count; k++) {
        const u32 attrs = attrs_of(m, args[k].attrs);
        if (!is_small(m, args[k].type) || attrs & (PA_BYVAL | PA_INALLOCA | PA_PREALLOCATED | PA_NEST)) return false;
        if (attrs & PA_SRET) same_result = result && args[k].value == op_value(result);
        writes |= k >= 4 && args[k].value != op_value(k + 1);
    }
    if (result && !same_result) return false;
    return !writes || !uses_stack_arguments(o, v);
}

// Whether a block does nothing but return, at most a value that depends on where one comes from.
bool only_returns(const View& v, u32 b) {
    const Block& block = v.blocks[b];
    if (block_end(v, b).op != OP_RET) return false;
    return block.inst_count == 1 || (block.inst_count == 2 && v.insts[block.first_inst].op == OP_PHI && block_end(v, b).a == op_value(block.first_inst + 1));
}

// The block at the end of `from` returns `value` itself instead of going to `to`, which only returns.
void return_here(Module* m, const Function& f, u32 from, u32 to) {
    Inst* insts = m->insts.data + f.first_inst;
    u32* extra = m->extra.data + f.first_extra;
    const Block& block = m->blocks.data[f.first_block + from];
    const Block& other = m->blocks.data[f.first_block + to];
    Inst* phi = &insts[other.first_inst];
    Inst* ret = &insts[other.first_inst + other.inst_count - 1];
    Inst* jump = &insts[block.first_inst + block.inst_count - 1];
    Inst now = *ret;
    if (other.inst_count == 2) {
        u32* ways = extra + phi->a;
        u32 k = 0;
        while (ways[2 * k + 1] != from) k++;
        now.a = ways[2 * k];
        if (phi->b > 1) {
            phi->b--;
            ways[2 * k] = ways[2 * phi->b];
            ways[2 * k + 1] = ways[2 * phi->b + 1];
        } else {
            // (Nothing comes there any more. It has to be a block all the same.)
            ways[0] = op_value(other.first_inst + 1);
            ways[1] = to;
            *ret = *jump;
        }
    }
    *jump = now;
}

}  // namespace

// Works in place on a function of the module, after everything else: a body with this in it is not one to copy into another.
void opt_tail(Opt* o, const Function& f, const View& v) {
    if (!opt_on(o, OPT_TAIL) || f.cconv || o->m->types.data[o->m->symbols.data[f.symbol].type].flags & TYF_VARARG) return;
    bool looked = false;
    for (u32 b = 0; b < v.block_count; b++) {
        const Block& block = v.blocks[b];
        if (block.inst_count < 2) continue;
        const Inst& last = block_end(v, b);
        const u32 at = block.first_inst + block.inst_count - 2;
        const Inst& call = v.insts[at];
        if (call.op != OP_CALL || (last.op != OP_RET && last.op != OP_BR)) continue;
        const u32 to = last.op == OP_BR ? last.a : b;
        if (last.op == OP_BR && !only_returns(v, to)) continue;
        const Inst& ret = block_end(v, to);
        if (ret.type != T_VOID) {
            Operand value = ret.a;
            if (to != b && v.blocks[to].inst_count == 2) {
                const Inst& phi = v.insts[v.blocks[to].first_inst];
                for (u32 k = 0; k < phi.b; k++) {
                    if (v.extra[phi.a + 2 * k + 1] == b) value = v.extra[phi.a + 2 * k];
                }
            }
            if (value != op_value(at + 1)) continue;
        }
        if (!can_take_over(o, v, f, call, ret.type)) continue;
        if (!looked && shows_a_slot(o, v)) return;
        looked = true;
        if (!opt_may(o, OPT_TAIL)) return;
        o->m->insts.data[f.first_inst + at].sub = TAIL_LAST;
        if (to != b) return_here(o->m, f, b, to);
    }
}

}  // namespace uc::be
