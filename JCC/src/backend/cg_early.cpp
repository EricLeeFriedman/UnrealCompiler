// Functions that return at once for some of their arguments, as "if (!p) return;" does.
//
// What the first block of such a function asks can be asked of the arguments as they come, in their registers. So it comes before
// the prologue, and a call that has nothing to do saves no register and has no frame:
//
//     push rbx; sub rsp, 32               test rcx, rcx; je out
//     mov rbx, rcx                        push rbx; sub rsp, 32
//     test rbx, rbx; je out               mov rbx, rcx
//     ..                                  ..
//     out: add rsp, 32; pop rbx; ret      add rsp, 32; pop rbx; ret
//                                         out: ret
//
// Windows can unwind that: code without an unwind entry is that of a function that has not moved the stack pointer. So the
// function's entry starts at its prologue and ends before `out`.
//
// The first block may only compute something, which is computed after the prologue as before when something needs it. The block that
// it goes on to may ask one more thing, and so on.

#include "backend/cg.h"

namespace uc::be {

namespace {

constexpr u32 MOST_WAY = 4;     // blocks on the way to the return
constexpr u32 MOST_INSTS = 32;  // in a block that asks

// The register that argument `o`, of type `t`, comes in, or NO_REG when it is something else, or not so simple.
Reg comes_in(FnCg* c, Operand o, TypeId t) {
    if (!is_value(o) || op_payload(o) - 1 >= min_of(c->f->arg_count, 4u)) return NO_REG;
    const TypeId is = c->insts[op_payload(o) - 1].type;
    if (is != t && !((is == T_PTR && t == T_I64) || (is == T_I64 && t == T_PTR))) return NO_REG;
    const u32 n = op_payload(o) - 1;
    for (u32 k = 0; k <= n; k++) {
        const Inst& arg = c->insts[k];
        const TyInfo ti = type_info(c, arg.type);
        const u32 flags = arg.a ? c->m->param_attrs[arg.a].flags : 0;
        if ((ti.cls != C_GPR && ti.kind != TY_FLOAT && ti.kind != TY_DOUBLE) || (flags & (PA_SRET | PA_BYVAL | PA_BYREF | PA_INALLOCA | PA_PREALLOCATED | PA_NEST))) return NO_REG;
    }
    return type_info(c, t).cls == C_GPR ? ARG_GPR[n] : NO_REG;
}

// What is asked about: an argument, or a number that one of them points to.
struct Asked {
    Reg reg;    // or the address, with `offset`
    bool in_memory;
    i32 offset;
    u32 size;
};

bool is_asked(FnCg* c, Operand o, TypeId t, Asked* out) {
    const TyInfo ti = type_info(c, t);
    if (ti.cls != C_GPR || (ti.bits != 8 && ti.bits != 16 && ti.bits != 32 && ti.bits != 64)) return false;
    *out = {};
    out->size = ti.bits / 8;
    out->reg = comes_in(c, o, t);
    if (out->reg != NO_REG) return true;
    if (!is_value(o) || op_payload(o) - 1 < c->f->arg_count) return false;
    const Inst& load = c->insts[op_payload(o) - 1];
    if (load.op != OP_LOAD || load.type != t || (load.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS))) return false;
    Operand address = load.a;
    if (is_value(address) && c->insts[op_payload(address) - 1].op == OP_PTRADD) {
        const Inst& add = c->insts[op_payload(address) - 1];
        if (!const_i32(c, add.b, add.type, &out->offset)) return false;
        address = add.a;
    }
    out->reg = comes_in(c, address, T_PTR);
    out->in_memory = true;
    return out->reg != NO_REG;
}

// Compares what the condition is about, and says for which flags it is true. Without `a` it only says whether it can be done.
bool ask(FnCg* c, Asm* a, Operand condition, Cond* when) {
    Asked x = {};
    if (Reg r = comes_in(c, condition, T_I1); r != NO_REG) {
        if (a) test_ri(a, 1, r, 1);
        *when = CC_NE;
        return true;
    }
    if (!is_value(condition) || op_payload(condition) - 1 < c->f->arg_count) return false;
    const Inst& inst = c->insts[op_payload(condition) - 1];
    if (inst.op == OP_TRUNC) {
        if (type_info(c, inst.type).bits != 1 || !is_asked(c, inst.a, inst.b, &x)) return false;
        if (a && x.in_memory) test_mi8(a, mem_base(x.reg, x.offset), 1);
        else if (a) test_ri(a, 1, x.reg, 1);
        *when = CC_NE;
        return true;
    }
    if (inst.op != OP_ICMP) return false;
    *when = int_cond(inst.sub);
    i32 imm = 0;
    Operand of = inst.a;
    if (is_value(of) && op_payload(of) - 1 >= c->f->arg_count && c->insts[op_payload(of) - 1].op == OP_AND && inst.sub <= P_NE && const_i32(c, inst.b, inst.type, &imm) && !imm) {
        const Inst& mask = c->insts[op_payload(of) - 1];
        if (!const_i32(c, mask.b, mask.type, &imm) || !is_asked(c, mask.a, mask.type, &x) || (x.in_memory && (imm < 0 || imm > 255))) return false;
        if (a && x.in_memory) test_mi8(a, mem_base(x.reg, x.offset), static_cast<u8>(imm));
        else if (a) test_ri(a, x.size, x.reg, imm);
        return true;
    }
    if (!is_asked(c, of, inst.type, &x)) return false;
    if (const_i32(c, inst.b, inst.type, &imm)) {
        if (a && x.in_memory) alu_mi(a, ALU_CMP, x.size, mem_base(x.reg, x.offset), imm);
        else if (a && imm == 0) test_rr(a, x.size, x.reg, x.reg);
        else if (a) alu_ri(a, ALU_CMP, x.size, x.reg, imm);
        return true;
    }
    const Reg other = comes_in(c, inst.b, inst.type);
    if (other == NO_REG) return false;
    if (a && x.in_memory) alu_mr(a, ALU_CMP, x.size, mem_base(x.reg, x.offset), other);
    else if (a) alu_rr(a, ALU_CMP, x.size, x.reg, other);
    return true;
}

// Whether what the condition loads is loaded for nothing else. (Else it would be loaded twice, and may not be the same then.)
bool loads_for_itself(FnCg* c, Operand condition) {
    // (The compare, the `and` before it if there is one, and the load.)
    Operand chain[3] = {};
    u32 count = 0;
    for (Operand o = condition; count < 3; o = c->insts[op_payload(o) - 1].a) {
        if (!is_value(o) || op_payload(o) - 1 < c->f->arg_count) return true;
        chain[count++] = o;
        if (c->insts[op_payload(o) - 1].op == OP_LOAD) break;
    }
    if (c->insts[op_payload(chain[count - 1]) - 1].op != OP_LOAD) return true;
    u32 uses = 0;
    Array<TypedOperand> operands = {};
    operands.init(c->scratch);
    for (u32 i = c->f->arg_count; i < c->f->inst_count; i++) {
        operands.clear();
        inst_operands(c->m, c->f, &c->insts[i], &operands);
        for (const TypedOperand& o : operands) uses += o.value == chain[0] || o.value == chain[1] || (o.value == chain[2] && chain[2]);
    }
    return uses == count;
}

// Whether block `b` only computes something before it asks.
bool only_asks(FnCg* c, u32 b) {
    const Block& block = c->blocks[b];
    if (block.inst_count > MOST_INSTS + (b ? 0 : c->f->arg_count) || terminator(c, b).op != OP_CONDBR) return false;
    for (u32 i = block.first_inst; i + 1 < block.first_inst + block.inst_count; i++) {
        const Inst& inst = c->insts[i];
        const bool computes = inst.op == OP_ARG || (inst.op >= OP_ADD && inst.op <= OP_BITCAST) || inst.op == OP_SELECT || inst.op == OP_GEP || inst.op == OP_PTRADD || (inst.op == OP_ALLOCA && !c->dynamic_stack) ||
                              (inst.op == OP_LOAD && !(inst.flags & (MEM_VOLATILE | MEM_ORDER)));
        if (computes) continue;
        if (inst.op != OP_CALL) return false;
        const u32 which = called_intrinsic(c, reinterpret_cast<const CallWords*>(c->extra + inst.a));
        if (!which || !intrinsic_ignores_arguments(which)) return false;
    }
    return true;
}

// Whether the way from block `from` to block `to` only returns, and what.
bool returns_at_once(FnCg* c, u32 from, u32 to, EarlyWay* out) {
    u32 way[MOST_WAY + 1] = {from};
    out->value = 0;
    u32 count = 1;
    for (;; count++) {
        if (count > MOST_WAY) return false;
        way[count] = to;
        const Block& block = c->blocks[to];
        u32 i = block.first_inst;
        while (c->insts[i].op == OP_PHI) i++;
        const Inst& last = c->insts[i];
        if (last.op == OP_RET) {
            out->ret = i;
            break;
        }
        if (last.op != OP_BR) return false;
        to = last.a;
    }
    const Inst& ret = c->insts[out->ret];
    if (ret.type == T_VOID) return true;
    out->value = ret.a;
    for (u32 k = count; k; k--) {
        if (!is_value(out->value)) break;
        const u32 i = op_payload(out->value) - 1;
        const Inst& phi = c->insts[i];
        if (phi.op != OP_PHI || i < c->blocks[way[k]].first_inst || i >= c->blocks[way[k]].first_inst + c->blocks[way[k]].inst_count) continue;
        for (u32 e = 0; e < phi.b; e++) {
            if (c->extra[phi.a + 2 * e + 1] == way[k - 1]) out->value = c->extra[phi.a + 2 * e];
        }
    }
    const TyInfo ti = type_info(c, ret.type);
    if (ti.cls != C_GPR && ti.kind != TY_FLOAT && ti.kind != TY_DOUBLE) return false;
    if (is_undef(c, out->value)) return true;
    i64 number = 0;
    if (ti.cls != C_GPR) {
        if (op_kind(out->value) != OPK_CONST) return false;
        const Const& k = c->m->consts[op_payload(out->value)];
        return k.kind == CK_ZERO || (k.kind == CK_FP && !k.bits);
    }
    if (const_int(c, out->value, ret.type, &number)) return true;
    return (ti.bits == 32 || ti.bits == 64) && comes_in(c, out->value, ret.type) != NO_REG;
}

bool has_one_way_in(FnCg* c, u32 b) {
    u32 ways = 0;
    for (u32 k = 0; k < c->f->block_count; k++) visit_successors(c, terminator(c, k), [&](u32 to) { ways += to == b; });
    return ways == 1 && !(c->block_flags && (c->block_flags[b] & BF_ADDRESS));
}

}  // namespace

void find_early_ways(FnCg* c) {
    if (terminator(c, 0).op != OP_CONDBR || c->f->personality || c->has_asm || c->returns_twice || c->forwards_arguments || c->f->cconv == CC_VECTORCALL) return;
    if (c->m->types[c->m->symbols[c->f->symbol].type].flags & TYF_VARARG) return;
    for (u32 k = 0; k < c->f->arg_count; k++) {
        if (c->insts[k].a && (c->m->param_attrs[c->insts[k].a].flags & PA_SRET)) return;
    }
    for (u32 b = 0; c->early_count < MOST_EARLY && only_asks(c, b);) {
        const u32 at = c->blocks[b].first_inst + c->blocks[b].inst_count - 1;
        const Inst branch = c->insts[at];
        EarlyWay early = {};
        early.at = at;
        early.branch = branch;
        early.if_true = returns_at_once(c, b, branch.b, &early);
        if (branch.b == branch.type || (!early.if_true && !returns_at_once(c, b, branch.type, &early))) return;
        Cond when = CC_E;
        if (!ask(c, nullptr, branch.a, &when) || !loads_for_itself(c, branch.a)) return;
        c->early[c->early_count++] = early;
        Inst on = {};
        on.op = OP_BR;
        on.a = early.if_true ? branch.type : branch.b;
        const_cast<Inst&>(c->insts[at]) = on;
        b = on.a;
        if (!has_one_way_in(c, b)) return;
    }
}

void restore_early_ways(FnCg* c) {
    for (u32 k = 0; k < c->early_count; k++) const_cast<Inst&>(c->insts[c->early[k].at]) = c->early[k].branch;
}

void write_early_tests(FnCg* c, Asm* a, bool near) {
    for (u32 k = 0; k < c->early_count; k++) {
        EarlyWay* early = &c->early[k];
        Cond when = CC_E;
        if (!ask(c, a, early->branch.a, &when)) cg_fail(c, "a question that is another one now");
        if (!early->if_true) when = cond_not(when);
        early->jump = asm_at(a);
        asm_room(a);
        if (near) {
            put8(a, 0x70 | when);
            put8(a, 0);
        } else {
            put8(a, 0x0F);
            put8(a, 0x80 | when);
            put32(a, 0);
        }
        early->after = asm_at(a);
    }
}

void write_early_ways(FnCg* c, Asm* a, u8* tests, u32 shift) {
    for (u32 k = 0; k < c->early_count; k++) {
        EarlyWay* early = &c->early[k];
        const Inst& ret_inst = c->insts[early->ret];
        early->start = asm_at(a);
        for (u32 n = 0; n < k; n++) {
            if (c->early[n].value == early->value) early->start = c->early[n].start;
        }
        const u32 distance = shift + early->start - early->after;
        if (early->after - early->jump == 2) {
            if (distance > 127) cg_fail(c, "a jump that does not reach");
            tests[early->after - 1] = static_cast<u8>(distance);
        } else {
            memcpy(tests + early->after - 4, &distance, 4);
        }
        if (early->start != asm_at(a)) continue;
        i64 number = 0;
        if (ret_inst.type != T_VOID && !is_undef(c, early->value)) {
            const TyInfo ti = type_info(c, ret_inst.type);
            const u32 flags = c->f->ret_attrs ? c->m->param_attrs[c->f->ret_attrs].flags : 0;
            if (ti.cls != C_GPR) {
                x_rr(a, X_XORPS, XMM0, XMM0);
            } else if (const_int(c, early->value, ret_inst.type, &number)) {
                u64 bits = static_cast<u64>(number);
                if (ti.bits < 64 && !(flags & PA_SIGNEXT)) bits &= (u64{1} << ti.bits) - 1;
                if (ti.bits < 64) bits &= 0xFFFFFFFF;
                if (bits) mov_ri(a, RAX, bits);
                else alu_rr(a, ALU_XOR, 4, RAX, RAX);
            } else {
                mov_rr(a, ti.size, RAX, comes_in(c, early->value, ret_inst.type));
            }
        }
        ret(a);
    }
}

}  // namespace uc::be
