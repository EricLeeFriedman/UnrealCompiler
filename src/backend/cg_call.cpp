// Calls, returns, and a function's own arguments: the Windows x64 calling convention.
//
// Every argument takes one slot of 8 bytes: the first four are in registers (rcx, rdx, r8, r9, or
// xmm0 to xmm3 for a float or double, by position), the rest on the stack above 32 bytes the
// callee may use. What does not fit a slot is passed as the address of a copy. LLVM flattens an
// argument that is a struct or an array into its members, each with a slot; so does this.
#include "backend/cg.h"

#include <bit>

namespace uc::be {

namespace {

constexpr Reg ARG_GPR[4] = {RCX, RDX, R8, R9};
constexpr Reg ARG_XMM[4] = {XMM0, XMM1, XMM2, XMM3};

// What one slot (or, for a return value, one register) holds: a part of an argument.
struct Part {
    u32 arg;
    u32 offset;   // of the part in the argument's cell, when it is not the whole
    TypeId type;  // of the part
    u32 size;     // of what is passed by address: bytes of it
    bool whole;   // the argument is this one register value
    bool fp;      // goes in an xmm register
    bool address; // the slot holds the address of `size` bytes
};

// Appends the parts of an argument of type `t` (or of its member at `offset`).
void add_parts(FnCg* c, u32 arg, u32 offset, TypeId t, bool whole, Array<Part>* out) {
    const TyInfo ti = type_info(c, t);
    Part p = {};
    p.arg = arg;
    p.offset = offset;
    p.type = t;
    p.whole = whole;
    if (ti.cls == C_VOID) return;
    if (ti.kind == TY_STRUCT || ti.kind == TY_ARRAY) {
        u64 n = c->m->types[t].count;
        for (u64 k = 0; k < n; k++) add_parts(c, arg, offset + static_cast<u32>(type_member_offset(c->m, t, k)), type_member(c->m, t, k), false, out);
        return;
    }
    if (ti.kind == TY_VECTOR && c->m->types[t].count == 1) {  // (as LLVM has it: its one element)
        add_parts(c, arg, offset, c->m->types[t].elem, false, out);
        return;
    }
    if (ti.kind == TY_VECTOR || (ti.kind == TY_INT && ti.bits == 128)) {
        // (A vector of more than 16 bytes is several; a smaller one is passed as if it had 16.)
        p.address = true;
        p.whole = whole && ti.cls == C_XMM;
        for (u32 at = 0; at < ti.cell; at += 16) {
            p.offset = offset + at;
            p.size = min_of(ti.cell - at, 16u);
            out->push(p);
        }
        return;
    }
    if (ti.cls == C_MEM) {
        p.type = T_I64;
        p.whole = false;
        for (u32 at = 0; at < ti.cell; at += 8) {
            p.offset = offset + at;
            out->push(p);
        }
        return;
    }
    p.fp = ti.cls == C_XMM;
    out->push(p);
}

// Which registers a value is returned in. False: through memory the caller names.
struct ReturnPart {
    u32 offset;
    TypeId type;
    u32 size;  // 16: a whole xmm register (of which `size` bytes are the value's); else a scalar of `type`
    Reg reg;
};
bool return_parts(FnCg* c, TypeId t, u32 offset, u32* gprs, u32* xmms, Array<ReturnPart>* out) {
    static constexpr Reg general[] = {RAX, RDX, RCX};
    static constexpr Reg vector[] = {XMM0, XMM1, XMM2, XMM3};
    const TyInfo ti = type_info(c, t);
    if (ti.cls == C_VOID) return true;
    if (ti.kind == TY_STRUCT || ti.kind == TY_ARRAY) {
        u64 n = c->m->types[t].count;
        for (u64 k = 0; k < n; k++) {
            if (!return_parts(c, type_member(c->m, t, k), offset + static_cast<u32>(type_member_offset(c->m, t, k)), gprs, xmms, out)) return false;
        }
        return true;
    }
    if (ti.kind == TY_VECTOR && c->m->types[t].count == 1) return return_parts(c, c->m->types[t].elem, offset, gprs, xmms, out);
    if (ti.kind == TY_VECTOR || (ti.kind == TY_INT && ti.bits == 128)) {
        for (u32 at = 0; at < ti.cell; at += 16) {
            if (*xmms == 4) return false;
            out->push(ReturnPart{offset + at, t, min_of(ti.cell - at, 16u), vector[(*xmms)++]});
        }
        return true;
    }
    if (ti.cls == C_MEM) {
        for (u32 at = 0; at < ti.cell; at += 8) {
            if (*gprs == 3) return false;
            out->push(ReturnPart{offset + at, T_I64, 0, general[(*gprs)++]});
        }
        return true;
    }
    if (ti.cls == C_XMM) {
        if (*xmms == 4) return false;
        out->push(ReturnPart{offset, t, 0, vector[(*xmms)++]});
        return true;
    }
    if (*gprs == 3) return false;
    out->push(ReturnPart{offset, t, 0, general[(*gprs)++]});
    return true;
}

void load_part16(FnCg* c, Reg to, const Mem& m, u32 size) {
    // (All 16 bytes are there: a cell is at least that, but for an i128 in the middle of nothing.)
    if (size == 8) x_rm(&c->a, X_MOVSD, to, m);
    else x_rm(&c->a, X_MOVUPS, to, m);
}

const char* convention_not_done(FnCg* c, u32 cconv, TypeId fn_type) {
    if (cconv == 80) {
        const Type& type = c->m->types[fn_type];
        for (u64 k = 0; k < type.count; k++) {
            u8 cls = type_info(c, c->m->type_members[static_cast<u32>(type.elem + k)]).cls;
            if (cls == C_XMM || cls == C_MEM) return "__vectorcall with vector or floating-point arguments";
        }
        return nullptr;
    }
    // C, fast, cold, tail, win64, and the C++ and stdcall ones of x86, which mean nothing here.
    if (cconv == 0 || cconv == 8 || cconv == 9 || cconv == 18 || cconv == 64 || cconv == 65 || cconv == 70 || cconv == 79) return nullptr;
    return "a calling convention other than the usual ones";
}

}  // namespace

Mem incoming_mem(FnCg* c, u32 slot) {
    Mem m = mem_base(c->dynamic_stack ? RBP : RSP, static_cast<i32>(8 * slot));
    m.kind = MEM_INCOMING;
    return m;
}

bool returns_in_memory(FnCg* c, TypeId t) {
    if (type_info(c, t).cls != C_MEM) return false;
    Temp temp = temp_begin(c->scratch);
    Array<ReturnPart> parts = {};
    parts.init(c->scratch);
    u32 gprs = 0, xmms = 0;
    bool fits = return_parts(c, t, 0, &gprs, &xmms, &parts);
    temp_end(temp);
    return !fits;
}

u32 outgoing_size(FnCg* c) {
    Module* m = c->m;
    u32 most = 0;
    bool calls = c->dynamic_stack;
    Array<Part> parts = {};
    parts.init(c->scratch);
    for (u32 i = 0; i < c->f->inst_count; i++) {
        const Inst& inst = c->insts[i];
        switch (inst.op) {
            case OP_CALL: case OP_INVOKE: {
                const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
                const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
                if (op_kind(call->callee) == OPK_CONST && m->consts[op_payload(call->callee)].kind == CK_ASM) break;
                if (u32 which = called_intrinsic(c, call)) {
                    calls |= intrinsic_calls(which);
                    break;
                }
                calls = true;
                parts.clear();
                for (u32 k = 0; k < call->arg_count; k++) add_parts(c, k, 0, args[k].type, true, &parts);
                most = max_of(most, parts.count + returns_in_memory(c, inst.type));
                break;
            }
            case OP_FREM: calls = true; break;
            case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FCMP: case OP_FPEXT: case OP_FPTRUNC: case OP_FPTOSI: case OP_FPTOUI:
            case OP_SITOFP: case OP_UITOFP: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: {
                auto may_call = [&](TypeId t) {
                    if (is_vector(c, t)) t = m->types[t].elem;
                    const TyInfo& ti = type_info(c, t);
                    return ti.kind == TY_HALF || ti.cls == C_MEM;
                };
                calls |= may_call(inst.type) || (inst.op >= OP_TRUNC && inst.op <= OP_BITCAST && may_call(inst.b));
                break;
            }
            default: break;
        }
    }
    c->has_calls = calls;
    return calls ? static_cast<u32>(align_up(8 * max_of(most, 4u), 16)) : 0;
}

void call_runtime(FnCg* c, const char* name) { call_ref(&c->a, extern_ref(c, str_from_cstr(name))); }

// ---- calls ----------------------------------------------------------------------------------------

void gen_call(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    Module* m = c->m;
    const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
    const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
    if (op_kind(call->callee) == OPK_CONST && m->consts[op_payload(call->callee)].kind == CK_ASM) {
        gen_inline_asm(c, i, inst, call, args, m->asms[static_cast<u32>(m->consts[op_payload(call->callee)].bits)]);
        return;
    }
    if (u32 which = called_intrinsic(c, call)) {
        gen_intrinsic(c, i, inst, call, args, which);
        return;
    }
    if (const char* why = convention_not_done(c, call->cconv, call->fn_type)) {
        cg_fail(c, "%s", why);
        return;
    }
    bool must_tail = inst.sub == TAIL_MUSTTAIL;
    bool hidden = returns_in_memory(c, inst.type);
    Array<Part> parts = {};
    parts.init(c->scratch);
    if (hidden) {
        Part p = {};
        p.arg = ~0u;
        parts.push(p);
    }
    for (u32 k = 0; k < call->arg_count; k++) {
        if (args[k].attrs && (m->param_attrs[args[k].attrs].flags & (PA_INALLOCA | PA_PREALLOCATED | PA_NEST))) cg_fail(c, "an inalloca, preallocated or nest argument");
        add_parts(c, k, 0, args[k].type, true, &parts);
    }

    // What is passed by address is copied first (the callee may change it); then where each part is.
    enum : u8 { AT_REG, AT_MEM, AT_OPERAND, AT_ADDRESS };
    struct Source {
        Reg reg;
        u8 kind;
        Mem mem;
    };
    Source* sources = push_array_zero<Source>(c->scratch, u64{parts.count} + 1);
    Mem hidden_mem = {};
    auto source_of = [&](Operand o, TypeId t) {
        Source s = {};
        s.kind = AT_OPERAND;
        if (!is_value(o)) return s;
        Value* v = value_of(c, o);
        if (v->flags & VF_LAZY) return s;
        s.kind = AT_REG;
        if (v->reg != NO_REG) s.reg = v->reg;
        else if (v->var && c->vars[v->var].reg != NO_REG) s.reg = c->vars[v->var].reg;
        else if (v->flags & VF_IN_MEM) { s.kind = AT_MEM; s.mem = frame_mem(c, v->slot); }
        else s.reg = use_reg(c, o, t);
        return s;
    };
    for (u32 n = 0; n < parts.count; n++) {
        const Part& p = parts[n];
        if (p.arg == ~0u) {
            hidden_mem = def_mem(c, i);
            sources[n].kind = AT_ADDRESS;
            sources[n].mem = hidden_mem;
            continue;
        }
        Operand o = args[p.arg].value;
        u32 flags = args[p.arg].attrs ? m->param_attrs[args[p.arg].attrs].flags : 0;
        if (flags & PA_BYVAL) {
            u32 size = static_cast<u32>(type_size(m, m->param_attrs[args[p.arg].attrs].type));
            Mem copy = frame_mem(c, temp_slot(c, max_of(size, 16u)));
            copy_mem(c, copy, use_address(c, o), size);
            sources[n].kind = AT_ADDRESS;
            sources[n].mem = copy;
            c->locked = c->taken = 0;
        } else if (p.address) {
            Mem copy = frame_mem(c, temp_slot(c, 16));
            if (p.whole) x_store(a, 16, copy, use_reg(c, o, p.type));
            else copy_mem(c, copy, mem_plus(use_mem(c, o, args[p.arg].type), static_cast<i32>(p.offset)), p.size);
            sources[n].kind = AT_ADDRESS;
            sources[n].mem = copy;
            c->locked = c->taken = 0;
        } else if (!p.whole) {
            sources[n].kind = AT_MEM;
            sources[n].mem = mem_plus(use_mem(c, o, args[p.arg].type), static_cast<i32>(p.offset));
        }
    }
    auto extension = [&](const Part& p) -> u32 {
        if (!p.whole || p.fp || p.address || !args[p.arg].attrs || type_info(c, p.type).bits >= 32) return 0;
        return m->param_attrs[args[p.arg].attrs].flags & (PA_ZEROEXT | PA_SIGNEXT);
    };

    // The stack arguments, one at a time.
    for (u32 n = 4; n < parts.count; n++) {
        const Part& p = parts[n];
        Mem to = must_tail ? incoming_mem(c, n) : mem_base(RSP, static_cast<i32>(8 * n));
        const TyInfo ti = p.arg == ~0u ? type_info(c, T_PTR) : type_info(c, p.type);
        if (sources[n].kind == AT_ADDRESS) {
            lea(a, SCRATCH, sources[n].mem);
            mov_mr(a, 8, to, SCRATCH);
        } else if (!p.whole) {
            Reg r = p.fp ? XSCRATCH : take_g(c);
            load_scalar(c, r, sources[n].mem, p.type);
            x_store(a, ti.size, to, r);
        } else {
            Operand o = args[p.arg].value;
            i32 imm = 0;
            u32 extend = extension(p);
            if (const_i32(c, o, p.type, &imm)) {
                if (extend == PA_ZEROEXT && ti.bits < 32) imm &= static_cast<i32>((1u << ti.bits) - 1);
                mov_mi(a, 8, to, imm);
            } else {
                Reg r = extend == PA_ZEROEXT ? use_zext(c, o, p.type) : extend ? use_sext(c, o, p.type) : use_reg(c, o, p.type);
                x_store(a, ti.size, to, r);
            }
        }
        c->locked = c->taken = 0;
    }

    // The callee, when it is an address that is computed: in rax, which passes nothing.
    u32 callee_symbol = op_kind(call->callee) == OPK_GLOBAL ? op_payload(call->callee) : 0;
    bool direct = callee_symbol && (symbol_is_plain(c, callee_symbol) || m->symbols[callee_symbol].dll == DLL_IMPORT);
    u32 in_registers = min_of(parts.count, 4u);
    for (u32 n = 0; n < in_registers; n++) {
        if (parts[n].arg != ~0u && sources[n].kind == AT_REG) sources[n] = source_of(args[parts[n].arg].value, parts[n].type);
    }
    Source callee = {};
    callee.kind = AT_OPERAND;
    if (!direct) callee = source_of(call->callee, T_PTR);

    // Nothing is needed from the values any more but what is in those places now.
    for (u32 k = 0; k < call->arg_count; k++) consume(c, args[k].value);
    consume(c, call->callee);
    spill_volatile(c);
    c->locked = c->taken = 0;

    // From register to register, all at once.
    struct Move { Reg to, from; };
    Move moves[5] = {};
    u32 move_count = 0;
    auto add_move = [&](Reg to, Reg from) {
        if (to != from) moves[move_count++] = Move{to, from};
    };
    for (u32 n = 0; n < in_registers; n++) {
        if (sources[n].kind == AT_REG) add_move(parts[n].fp ? ARG_XMM[n] : ARG_GPR[n], sources[n].reg);
    }
    if (!direct && callee.kind == AT_REG) add_move(RAX, callee.reg);
    auto move = [&](Reg to, Reg from) {
        if (is_xmm(to)) x_rr(a, X_MOVAPS, to, from);
        else mov_rr(a, 8, to, from);
    };
    while (move_count) {
        bool found = false;
        for (u32 k = 0; k < move_count; k++) {
            bool read = false;
            for (u32 j = 0; j < move_count; j++) read |= j != k && moves[j].from == moves[k].to;
            if (read) continue;
            move(moves[k].to, moves[k].from);
            moves[k] = moves[--move_count];
            found = true;
            break;
        }
        if (found) continue;
        // A ring: one of them steps aside.
        Reg aside = is_xmm(moves[0].from) ? XSCRATCH : SCRATCH;
        move(aside, moves[0].from);
        Reg was = moves[0].from;
        for (u32 k = 0; k < move_count; k++) {
            if (moves[k].from == was) moves[k].from = aside;
        }
    }
    // Then what comes from memory or is made here, which needs no register but its own.
    for (u32 n = 0; n < in_registers; n++) {
        const Part& p = parts[n];
        Reg to = p.fp ? ARG_XMM[n] : ARG_GPR[n];
        c->locked = c->taken = ~0u & ~reg_bit(to);
        if (sources[n].kind == AT_ADDRESS) lea(a, to, sources[n].mem);
        else if (sources[n].kind == AT_MEM && p.whole) x_load(a, type_info(c, p.type).size, to, sources[n].mem);
        else if (sources[n].kind == AT_MEM) load_scalar(c, to, sources[n].mem, p.type);
        else if (sources[n].kind == AT_OPERAND) load_to(c, to, args[p.arg].value, p.type);
        if (u32 extend = extension(p)) extend_reg(c, to, to, type_info(c, p.type).bits, extend == PA_SIGNEXT, 4);
    }
    if (!direct && callee.kind == AT_MEM) mov_rm(a, 8, RAX, callee.mem);
    if (!direct && callee.kind == AT_OPERAND) load_to(c, RAX, call->callee, T_PTR);
    if (m->types[call->fn_type].flags & TYF_VARARG) {
        // (The callee does not know which arguments are floating point, so it looks in the general ones.)
        for (u32 n = 0; n < in_registers; n++) {
            if (parts[n].fp) x_rr(a, X_MOVD_FROM_XMM | E_W, ARG_XMM[n], ARG_GPR[n]);
        }
    }
    c->locked = c->taken = 0;

    if (must_tail) {
        for (u32 n = 0; n < parts.count; n++) {
            if (sources[n].kind == AT_ADDRESS) cg_fail(c, "a musttail call that passes something by its address");
        }
        if ((inst.flags & CALL_FORWARDS_VARARGS) && c->forward_slot != NO_SLOT) {
            for (u32 n = parts.count; n < 4; n++) {
                mov_rm(a, 8, ARG_GPR[n], frame_mem(c, c->forward_slot + static_cast<i32>(8 * n)));
                x_rm(a, X_MOVUPS, ARG_XMM[n], frame_mem(c, c->forward_slot + static_cast<i32>(32 + 16 * n)));
            }
        }
        emit_epilogue(c);
        if (!direct) jmp_r(a, RAX);
        else if (m->symbols[callee_symbol].dll == DLL_IMPORT) jmp_m(a, mem_ref(ref_make(REF_IMPORT, callee_symbol), 0));
        else jmp_ref(a, ref_make(REF_SYMBOL, callee_symbol));
        return;
    }
    if (!direct) call_r(a, RAX);
    else if (m->symbols[callee_symbol].dll == DLL_IMPORT) call_m(a, mem_ref(ref_make(REF_IMPORT, callee_symbol), 0));
    else call_ref(a, ref_make(REF_SYMBOL, callee_symbol));

    // The result.
    const TyInfo ti = type_info(c, inst.type);
    if (ti.cls == C_GPR || ti.cls == C_XMM) {
        Reg r = ti.cls == C_GPR ? RAX : XMM0;
        c->taken = c->locked = reg_bit(r);
        def_from(c, i, r);
    } else if (ti.cls == C_MEM && !hidden) {
        Array<ReturnPart> returned = {};
        returned.init(c->scratch);
        u32 gprs = 0, xmms = 0;
        return_parts(c, inst.type, 0, &gprs, &xmms, &returned);
        Mem to = def_mem(c, i);
        for (const ReturnPart& p : returned) {
            Mem at = mem_plus(to, static_cast<i32>(p.offset));
            if (p.size) x_store(a, p.size, at, p.reg);
            else store_scalar(c, at, p.reg, p.type);
        }
    }
    if (inst.op == OP_INVOKE) {
        gen_edge(c, call->normal);
        jump_to_block(c, call->normal);
    }
}

// ---- returns --------------------------------------------------------------------------------------

void gen_ret(FnCg* c, const Inst& inst) {
    Asm* a = &c->a;
    if (inst.type != T_VOID) {
        const TyInfo ti = type_info(c, inst.type);
        if (c->sret_hidden) {
            Mem from = use_mem(c, inst.a, inst.type);
            Reg to = take_g(c);
            mov_rm(a, 8, to, frame_mem(c, c->sret_slot));
            copy_mem(c, mem_base(to, 0), from, ti.cell);
        } else if (ti.cls == C_MEM) {
            Array<ReturnPart> parts = {};
            parts.init(c->scratch);
            u32 gprs = 0, xmms = 0;
            return_parts(c, inst.type, 0, &gprs, &xmms, &parts);
            Mem from = use_mem(c, inst.a, inst.type);
            for (const ReturnPart& p : parts) {
                Mem at = mem_plus(from, static_cast<i32>(p.offset));
                if (p.size) load_part16(c, p.reg, at, p.size);
                else load_scalar(c, p.reg, at, p.type);
            }
        } else if (!is_undef(c, inst.a)) {
            Reg r = ti.cls == C_GPR ? RAX : XMM0;
            load_fixed(c, r, inst.a, inst.type);
            u32 flags = c->f->ret_attrs ? c->m->param_attrs[c->f->ret_attrs].flags : 0;
            if (ti.cls == C_GPR && ti.bits < 32 && (flags & (PA_ZEROEXT | PA_SIGNEXT))) extend_reg(c, RAX, RAX, ti.bits, flags & PA_SIGNEXT, 4);
        }
        consume(c, inst.a);
    }
    if (c->sret_slot != NO_SLOT) mov_rm(a, 8, RAX, frame_mem(c, c->sret_slot));
    c->epilogue_used = true;
    if (c->at + 1 < c->order_count) jmp_to(a, c->epilogue);
}

// ---- the function's own arguments -----------------------------------------------------------------

void gen_arguments(FnCg* c) {
    Asm* a = &c->a;
    Module* m = c->m;
    const Symbol& symbol = m->symbols[c->f->symbol];
    if (const char* why = convention_not_done(c, c->f->cconv, symbol.type)) {
        cg_fail(c, "%s", why);
        return;
    }
    if (c->f->personality && !c->cg->no_handlers) cg_fail(c, "a function with an exception handler");
    c->saves_arguments = m->types[symbol.type].flags & TYF_VARARG;
    Array<Part> parts = {};
    parts.init(c->scratch);
    TypeId returned = m->type_members[m->types[symbol.type].elem];
    c->sret_hidden = returns_in_memory(c, returned);
    if (c->sret_hidden) {
        Part p = {};
        p.arg = ~0u;
        parts.push(p);
    }
    for (u32 k = 0; k < c->f->arg_count; k++) {
        const Inst& arg = c->insts[k];
        u32 flags = arg.a ? m->param_attrs[arg.a].flags : 0;
        if (flags & (PA_INALLOCA | PA_PREALLOCATED | PA_NEST)) cg_fail(c, "an inalloca, preallocated or nest argument");
        if ((flags & PA_SRET) && c->sret_slot == NO_SLOT && parts.count < 4) {
            c->sret_slot = frame_alloc(c, 8, 8);
            mov_mr(a, 8, frame_mem(c, c->sret_slot), ARG_GPR[parts.count]);
        }
        add_parts(c, k, 0, arg.type, true, &parts);
    }
    c->arg_slots = parts.count;
    if (c->sret_hidden) {
        c->sret_slot = frame_alloc(c, 8, 8);
        mov_mr(a, 8, frame_mem(c, c->sret_slot), RCX);
    }
    if (c->forwards_arguments) {
        c->forward_slot = frame_alloc(c, 32 + 64, 16);
        for (u32 n = 0; n < 4; n++) {
            mov_mr(a, 8, frame_mem(c, c->forward_slot + static_cast<i32>(8 * n)), ARG_GPR[n]);
            x_rm(a, X_MOVUPS_ST, ARG_XMM[n], frame_mem(c, c->forward_slot + static_cast<i32>(32 + 16 * n)));
        }
    }
    u32 in_registers = min_of(parts.count, 4u);
    // First what is in registers and stays there or goes to a home of its own: that needs no other register.
    u32 pending = 0;
    for (u32 n = 0; n < in_registers; n++) {
        const Part& p = parts[n];
        if (p.arg == ~0u || c->values[p.arg].uses == 0) continue;
        Reg from = p.fp ? ARG_XMM[n] : ARG_GPR[n];
        if (p.address) {
            pending |= reg_bit(from);
            continue;
        }
        if (!p.whole) {
            store_scalar(c, mem_plus(def_mem(c, p.arg), static_cast<i32>(p.offset)), from, p.type);
            continue;
        }
        Value* v = &c->values[p.arg];
        Reg home = v->var ? c->vars[v->var].reg : NO_REG;
        if (home != NO_REG) {
            if (p.fp) x_rr(a, X_MOVAPS, home, from);
            else mov_rr(a, v->size, home, from);
            continue;
        }
        c->owner[from] = p.arg + 1;
        v->reg = from;
        def_done(c, p.arg);
    }
    for (u32 n = 0; n < parts.count; n++) {
        const Part& p = parts[n];
        if (p.arg == ~0u || c->values[p.arg].uses == 0 || (n < 4 && !p.address)) continue;
        c->locked = c->taken = pending;
        Value* v = &c->values[p.arg];
        if (p.address) {
            Reg from = n < 4 ? ARG_GPR[n] : take_g(c);
            if (n >= 4) mov_rm(a, 8, from, incoming_mem(c, n));
            if (p.whole) {
                Reg to = def_reg(c, p.arg);
                x_rm(a, X_MOVUPS, to, mem_base(from, 0));
                def_done(c, p.arg);
            } else {
                copy_mem(c, mem_plus(def_mem(c, p.arg), static_cast<i32>(p.offset)), mem_base(from, 0), p.size);
            }
            if (n < 4) pending &= ~reg_bit(from);
        } else if (p.whole) {
            Reg to = def_reg(c, p.arg);
            x_load(a, v->size, to, incoming_mem(c, n));
            def_done(c, p.arg);
        } else {
            Reg via = p.fp ? XSCRATCH : take_g(c);
            x_load(a, type_info(c, p.type).size, via, incoming_mem(c, n));
            store_scalar(c, mem_plus(def_mem(c, p.arg), static_cast<i32>(p.offset)), via, p.type);
        }
    }
    end_inst(c);
}

}  // namespace uc::be
