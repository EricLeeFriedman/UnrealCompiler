// What the generator must know about a function before it writes code for it: the order of the
// blocks, how often each value is used and whether another block uses it, which addresses can be
// part of the instruction that uses them, and which variables get a register of their own.
//
// Everything is a pass over the function's instructions or blocks in order; nothing is solved to a
// fixed point except the stretch of blocks a variable is live in, and that over loops only.
#include "backend/cg.h"

#include <algorithm>

namespace uc::be {

namespace {

const Inst& inst_at(const FnCg* c, u32 i) { return c->insts[i]; }

// visit(operand, UseKind) for each operand of an instruction that is not a phi.
template <class Visit>
void visit_uses(FnCg* c, const Inst& inst, Visit visit) {
    const u32* x = c->extra;
    switch (inst.op) {
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: case OP_SHL: case OP_LSHR: case OP_ASHR:
        case OP_AND: case OP_OR: case OP_XOR: case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FREM: case OP_ICMP: case OP_FCMP:
            visit(inst.a, USE_PLAIN);
            visit(inst.b, USE_PLAIN);
            break;
        case OP_FNEG: case OP_FREEZE: case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_FPTRUNC: case OP_FPEXT: case OP_FPTOUI: case OP_FPTOSI:
        case OP_UITOFP: case OP_SITOFP: case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST: case OP_EXTRACTVALUE: case OP_VA_ARG:
        case OP_SWITCH: case OP_INDIRECTBR: case OP_ALLOCA:
            visit(inst.a, USE_PLAIN);
            break;
        case OP_LOAD:
            visit(inst.a, USE_ADDRESS);
            break;
        case OP_STORE:
            if (inst.sub) break;  // (a mark makes no code)
            visit(inst.a, USE_STORED);
            visit(inst.b, USE_ADDRESS);
            break;
        case OP_PTRADD:
            visit(inst.a, USE_PTR_BASE);
            visit(inst.b, USE_PLAIN);
            break;
        case OP_GEP:
            visit(x[inst.a], USE_PTR_BASE);
            for (u32 k = 0; k < inst.b; k++) visit(x[inst.a + 2 + 2 * k], USE_PLAIN);
            break;
        case OP_SELECT:
            visit(inst.a, USE_CONDITION);
            visit(x[inst.b], USE_PLAIN);
            visit(x[inst.b + 1], USE_PLAIN);
            break;
        case OP_CALL: case OP_INVOKE: {
            const CallWords* call = reinterpret_cast<const CallWords*>(x + inst.a);
            const CallArg* args = reinterpret_cast<const CallArg*>(x + inst.a + CALL_WORDS);
            const u32 which = called_intrinsic(c, call);
            if (intrinsic_ignores_arguments(which)) break;
            visit(call->callee, USE_PLAIN);
            const u32 addresses = which ? copied_in_place(c, call, which) : 0;
            for (u32 k = 0; k < call->arg_count; k++) visit(args[k].value, k < addresses ? USE_ADDRESS : USE_PLAIN);
            break;
        }
        case OP_INSERTVALUE: case OP_INSERTELEMENT:
            visit(x[inst.a], USE_PLAIN);
            visit(x[inst.a + 1], USE_PLAIN);
            if (inst.op == OP_INSERTELEMENT) visit(x[inst.a + 2], USE_PLAIN);
            break;
        case OP_EXTRACTELEMENT:
            visit(inst.a, USE_PLAIN);
            visit(x[inst.b + 1], USE_PLAIN);
            break;
        case OP_SHUFFLEVECTOR:
            visit(x[inst.a], USE_PLAIN);
            visit(x[inst.a + 1], USE_PLAIN);
            break;
        case OP_ATOMICRMW:
            // (Those done in a loop want most of the registers there are.)
            visit(inst.a, inst.sub <= RMW_SUB && type_info(c, inst.type).cls == C_GPR ? USE_ADDRESS : USE_PLAIN);
            visit(inst.b, USE_PLAIN);
            break;
        case OP_CMPXCHG:
            visit(x[inst.a], type_info(c, inst.type).cls == C_GPR ? USE_ADDRESS : USE_PLAIN);
            for (u32 k = 1; k < 3; k++) visit(x[inst.a + k], USE_PLAIN);
            break;
        case OP_RET:
            if (inst.type != T_VOID) visit(inst.a, USE_PLAIN);
            break;
        case OP_CONDBR:
            visit(inst.a, USE_CONDITION);
            break;
        case OP_CATCHPAD: case OP_CLEANUPPAD:
            for (u32 k = 0; k < x[inst.b]; k++) visit(x[inst.b + 2 + 2 * k], USE_PLAIN);
            break;
        default:
            break;
    }
}

// An instruction that need not be generated when nothing uses its value.
bool removable(const Inst& inst) {
    if (inst.op == OP_LOAD) return !(inst.flags & (MEM_VOLATILE | MEM_ORDER));
    if (inst.op >= OP_ADD && inst.op <= OP_BITCAST) return true;
    switch (inst.op) {
        case OP_PTRADD: case OP_GEP: case OP_SELECT: case OP_PHI: case OP_EXTRACTVALUE: case OP_INSERTVALUE: case OP_EXTRACTELEMENT:
        case OP_INSERTELEMENT: case OP_SHUFFLEVECTOR: case OP_ALLOCA:
            return true;
        default: return false;
    }
}

// Whether what instruction `a` makes is still in its register where `b` is: another part of the function finds it in the frame.
bool in_one_part(const FnCg* c, u32 a, u32 b) { return !c->part_of || c->part_of[c->block_of[a]] == c->part_of[c->block_of[b]]; }

// Whether the code for `inst`, which makes 32 bits, always leaves zeroes above them in its register.
bool leaves_zeroes(FnCg* c, const Inst& inst) {
    switch (inst.op) {
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_AND: case OP_OR: case OP_XOR: case OP_SHL: case OP_LSHR: case OP_ASHR: return true;
        case OP_ZEXT: return type_info(c, inst.b).cls == C_GPR;
        case OP_LOAD: return !(inst.flags & LOAD_SIGNED);  // (as one is when the function is generated again)
        case OP_CALL: {
            const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
            const u32 which = called_intrinsic(c, call);
            return which && intrinsic_leaves_zeroes(c, call, which);
        }
        default: return false;
    }
}

// A number of 32 bits that is widened with zeroes is there already, in the register of the narrow one, when that has
// zeroes above it. So what uses the wide one gets the narrow one, which is then kept in 64 bits. A loop's counter that
// indexes something is the usual case: the two would be a register each.
void drop_widening(FnCg* c) {
    Temp temp = temp_begin(c->scratch);
    u32 phis = 0, widened = 0;
    u8* clean = nullptr;
    enum : u8 { CLEAN = 1, WIDENED = 2, CUT = 4, WANTED = 8 };
    const u32 n = c->f->inst_count;
    for (u32 i = c->f->arg_count; i < n && !widened; i++) widened += c->insts[i].op == OP_ZEXT && c->insts[i].b == T_I32 && c->insts[i].type == T_I64;
    if (!widened) return temp_end(temp);
    clean = push_array_zero<u8>(c->scratch, n);
    u32* phi_list = push_array<u32>(c->scratch, n);
    for (u32 i = c->f->arg_count; i < n; i++) {
        const Inst& inst = c->insts[i];
        // (When the function is generated again, a phi may have a loaded byte already, for what widened it: widen_loads.)
        if (inst.op == OP_LOAD && !(inst.flags & LOAD_SIGNED) && type_info(c, inst.type).cls == C_GPR && type_info(c, inst.type).bits < 32) clean[i] = CLEAN;
        if (inst.type != T_I32) continue;
        if (inst.op == OP_PHI) phi_list[phis++] = i;
        if (inst.op == OP_PHI || leaves_zeroes(c, inst)) clean[i] = CLEAN;
        if (inst.op == OP_TRUNC && type_info(c, inst.b).cls == C_GPR) clean[i] = CUT;  // (a move makes it clean, once, where a phi is given it or it is widened)
    }
    for (bool changed = true; changed;) {
        changed = false;
        for (u32 k = 0; k < phis; k++) {
            const Inst& phi = c->insts[phi_list[k]];
            if (!clean[phi_list[k]]) continue;
            for (u32 e = 0; e < phi.b; e++) {
                const Operand o = c->extra[phi.a + 2 * e];
                if (is_value(o) ? clean[op_payload(o) - 1] != 0 : !is_undef(c, o)) continue;
                clean[phi_list[k]] = 0;
                changed = true;
                break;
            }
        }
    }
    widened = 0;
    for (u32 i = c->f->arg_count; i < n; i++) {
        const Inst& inst = c->insts[i];
        if (inst.op != OP_ZEXT || inst.b != T_I32 || inst.type != T_I64 || !is_value(inst.a) || !(clean[op_payload(inst.a) - 1] & (CLEAN | CUT)) || !in_one_part(c, op_payload(inst.a) - 1, i)) continue;
        clean[i] |= WIDENED;
        clean[op_payload(inst.a) - 1] |= WANTED;
        c->values[op_payload(inst.a) - 1].size = 8;
        widened++;
    }
    for (bool changed = widened != 0; changed;) {
        changed = false;
        for (u32 k = 0; k < phis; k++) {
            const Inst& phi = c->insts[phi_list[k]];
            if (!(clean[phi_list[k]] & WANTED)) continue;
            for (u32 e = 0; e < phi.b; e++) {
                const Operand o = c->extra[phi.a + 2 * e];
                if (!is_value(o) || (clean[op_payload(o) - 1] & WANTED)) continue;
                clean[op_payload(o) - 1] |= WANTED;
                c->values[op_payload(o) - 1].size = 8;
                changed = true;
            }
        }
    }
    Array<Operand*> slots = {};
    slots.init(c->scratch);
    for (u32 i = c->f->arg_count; i < n && widened; i++) {
        each_operand(c->extra, &c->insts[i], [&](Operand* slot) {
            if (is_value(*slot) && (clean[op_payload(*slot) - 1] & WIDENED)) *slot = c->insts[op_payload(*slot) - 1].a;
        });
    }
    temp_end(temp);
}

// Whether `o`, a floating-point number, is what an instruction left in the lowest lane of a register that is its own: then
// it can be kept, and read, as the vector that has it there and anything above.
bool is_whole_register(FnCg* c, Operand o) {
    if (!is_value(o)) return false;
    const Inst& inst = inst_at(c, op_payload(o) - 1);
    if (inst.type != T_FLOAT && inst.type != T_DOUBLE) return false;
    if (inst.op != OP_ARG) return inst.op >= OP_FADD && inst.op <= OP_FDIV;
    // An argument is passed in one too, if it is among the first four, of which a result in memory may have one.
    const u32 last = op_payload(o) - 1;
    bool first = last < 3;
    for (u32 k = 0; k < last && first; k++) {
        const Type& t = c->m->types.data[inst_at(c, k).type];
        first = t.kind == TY_PTR || t.kind == TY_FLOAT || t.kind == TY_DOUBLE || (t.kind == TY_INT && t.count <= 64);
    }
    return first;
}

// Whether vector constant `o` is zeroes, but for elements that may be anything.
bool is_zero_or_any(FnCg* c, Operand o, u32 count) {
    if (op_kind(o) != OPK_CONST || c->m->consts[op_payload(o)].kind != CK_AGG) return false;
    const Operand* elements = c->m->const_elems.data + c->m->consts[op_payload(o)].bits;
    for (u32 k = 0; k < count; k++) {
        if (op_kind(elements[k]) == OPK_IMM ? op_imm_value(elements[k]) != 0 : op_kind(elements[k]) != OPK_CONST) return false;
        if (op_kind(elements[k]) == OPK_IMM) continue;
        const Const& e = c->m->consts[op_payload(elements[k])];
        if (e.kind != CK_ZERO && e.kind != CK_UNDEF && e.kind != CK_POISON && ((e.kind != CK_INT && e.kind != CK_FP) || e.bits != 0)) return false;
    }
    return true;
}

// Whether shuffle `inst` puts zeroes above 8 bytes that were loaded with zeroes above.
bool zeroes_above(FnCg* c, const Inst& inst) {
    const u32* x = c->extra + inst.a;
    if (!is_value(x[0]) || inst.type != x[2] || op_kind(x[1]) != OPK_CONST || c->m->consts[op_payload(x[1])].kind != CK_ZERO) return false;
    const Inst& low = inst_at(c, op_payload(x[0]) - 1);
    if (low.op != OP_SHUFFLEVECTOR || !widens_half(c, low)) return false;
    const u32 count = static_cast<u32>(c->m->types.data[inst.type].count);
    for (u32 k = 0; k < count; k++) {
        if (x[3 + k] != ~0u && (k < count / 2 ? x[3 + k] != k : x[3 + k] < count / 2)) return false;
    }
    return true;
}

// What `inst` is another name for: the vector whose bytes it gives another type, or whose lowest element, a
// floating-point number, it is. An xmm register holds all of them alike. 0: it is a value of its own.
Operand other_name_of(FnCg* c, const Inst& inst) {
    if (inst.op == OP_INSERTELEMENT) {
        const u32* x = c->extra + inst.a;
        i64 at = 0;
        return !(inst.flags & INSERT_BOTH) && is_undef(c, x[0]) && type_info(c, inst.type).cls == C_XMM && const_int(c, x[2], x[3], &at) && at == 0 && is_whole_register(c, x[1]) ? x[1] : 0;
    }
    if (inst.op == OP_SHUFFLEVECTOR) return zeroes_above(c, inst) ? c->extra[inst.a] : 0;
    if (!is_value(inst.a)) return 0;
    if (inst.op == OP_BITCAST) {
        const TyInfo to = type_info(c, inst.type), from = type_info(c, inst.b);
        return to.cls == C_XMM && from.cls == C_XMM && to.size == 16 && from.size == 16 && !is_mask(to) && !is_mask(from) ? inst.a : 0;
    }
    if (inst.op != OP_EXTRACTELEMENT || (inst.type != T_FLOAT && inst.type != T_DOUBLE)) return 0;
    const u32* x = c->extra + inst.b;
    i64 at = 0;
    // (Of a vector in memory only the one element is read.)
    return type_info(c, x[0]).cls == C_XMM && const_int(c, x[1], x[2], &at) && at == 0 && inst_at(c, op_payload(inst.a) - 1).op != OP_LOAD ? inst.a : 0;
}

// Whether a shuffle is a number in both lanes, which the instruction that makes the vector it is in can do.
bool doubled_number(FnCg* c, const Inst& shuffle) {
    const u32* x = c->extra + shuffle.a;
    const Type& t = c->m->types.data[shuffle.type];
    if (!is_value(x[0]) || !has_feature(c, FA_SSSE3) || t.kind != TY_VECTOR || t.elem != T_DOUBLE || t.count != 2 || x[2] != shuffle.type || x[3] != 0 || x[4] != 0) return false;
    Inst* made = const_cast<Inst*>(&inst_at(c, op_payload(x[0]) - 1));
    if (made->op != OP_INSERTELEMENT) return false;
    const u32* y = c->extra + made->a;
    i64 at = 0;
    if (!is_undef(c, y[0]) || !const_int(c, y[2], y[3], &at) || at != 0 || !is_value(y[1]) || other_name_of(c, *made)) return false;
    made->flags |= INSERT_BOTH;
    return true;
}

// What a shuffle takes from an insertelement: the vector without the number, or the number alone.
Operand part_taken(FnCg* c, Operand o, TypeId type, u32 lanes) {
    for (u32 steps = 0; steps < 16 && is_value(o); steps++) {
        const Inst& inst = inst_at(c, op_payload(o) - 1);
        if (inst.op != OP_INSERTELEMENT || inst.type != type || (inst.flags & (INSERT_ALONE | INSERT_BOTH))) break;
        const u32* x = c->extra + inst.a;
        i64 at = 0;
        if (!const_int(c, x[2], x[3], &at) || at < 0 || at > 31) break;
        if (!(lanes >> at & 1)) {
            o = x[0];
            continue;
        }
        return lanes == 1 && is_whole_register(c, x[1]) ? x[1] : o;
    }
    return o;
}

// A number put beside one that has zeroes above it: one instruction does both, given that number alone.
void insert_second(FnCg* c, Inst* second) {
    u32* x = c->extra + second->a;
    i64 at = 0;
    if (second->flags & INSERT_ALONE) c->values[op_payload(x[0]) - 1].size = 16;  // (from when it was generated before)
    if (!is_value(x[0]) || !has_feature(c, FA_SSE41) || (second->flags & INSERT_ALONE)) return;
    if (c->m->types.data[second->type].elem != T_FLOAT || c->m->types.data[second->type].count != 4 || !const_int(c, x[2], x[3], &at) || at < 1 || at > 3) return;
    const Inst& first = inst_at(c, op_payload(x[0]) - 1);
    // (Of the same type: a double, seen as floats, has its upper half in the second.)
    if (first.op != OP_INSERTELEMENT || first.type != second->type) return;
    const u32* y = c->extra + first.a;
    if (!const_int(c, y[2], y[3], &at) || at != 0 || op_kind(y[0]) != OPK_CONST || c->m->consts[op_payload(y[0])].kind != CK_ZERO || !is_whole_register(c, y[1])) return;
    x[0] = y[1];
    c->values[op_payload(y[1]) - 1].size = 16;
    second->flags |= INSERT_ALONE;
}

// A store of the first element of a vector of integers stores it from the vector's register.
void store_element(FnCg* c, Inst* store) {
    if (!is_value(store->a) || (store->type != T_I32 && store->type != T_I64) || (store->flags & (MEM_VOLATILE | MEM_ORDER))) return;
    const Inst& made = inst_at(c, op_payload(store->a) - 1);
    if (made.op != OP_EXTRACTELEMENT || (is_value(store->b) && inst_at(c, op_payload(store->b) - 1).op == OP_ALLOCA)) return;
    const u32* x = c->extra + made.b;
    i64 at = 0;
    // (Of a vector in memory only the one element is read.)
    if (!is_value(made.a) || type_info(c, x[0]).cls != C_XMM || !const_int(c, x[1], x[2], &at) || at != 0 || inst_at(c, op_payload(made.a) - 1).op == OP_LOAD) return;
    store->a = made.a;
    store->type = store->type == T_I32 ? T_FLOAT : T_DOUBLE;
}

// Whether the highest bits of the lanes of `o`, each of `bits`, are zero.
bool has_no_signs(FnCg* c, Operand o, u32 bits) {
    if (!is_value(o)) return false;
    const Inst& inst = inst_at(c, op_payload(o) - 1);
    if (inst.op != OP_AND || !is_vector(c, inst.type) || type_info(c, inst.type).cls != C_XMM || is_mask(type_info(c, inst.type))) return false;
    const VecInfo v = vec_info(c, inst.type);
    i64 mask = 0;
    if (v.kind != TY_INT || v.bits < bits || !same_constant(c, inst.b, v.elem, v.count, &mask)) return false;
    for (u32 at = bits - 1; at < v.bits; at += bits) {
        if (static_cast<u64>(mask) >> at & 1) return false;
    }
    return true;
}

// A number that is loaded and wanted with its sign in more bits as well, as an array's count is that is compared and then used as an
// index, is loaded that way, and what widened it is not needed: whoever uses the narrow one looks at its lower part. A byte, or two,
// is loaded with zeroes above it as it is.
void widen_loads(FnCg* c) {
    const u32 n = c->f->inst_count;
    auto loaded = [&](const Inst& inst) -> u32 {
        const u32 at = is_value(inst.a) ? op_payload(inst.a) - 1 : 0;
        if (at < c->f->arg_count || (inst.b != T_I8 && inst.b != T_I16 && inst.b != T_I32)) return 0;
        const Inst& load = c->insts[at];
        if (load.op != OP_LOAD || load.type != inst.b || (load.flags & MEM_ORDER) || (is_value(load.a) && c->insts[op_payload(load.a) - 1].op == OP_ALLOCA)) return 0;
        return at;
    };
    u32 widened = 0;
    for (u32 i = c->f->arg_count; i < n; i++) {
        const Inst& inst = c->insts[i];
        if (inst.op != OP_SEXT || (inst.type != T_I32 && inst.type != T_I64)) continue;
        const u32 at = loaded(inst);
        // (In another part of the function it would be in the frame. With zeroes above it, it is wanted that way.)
        if (!at || c->values[at].size == 8 || !in_one_part(c, at, i)) continue;
        const_cast<Inst&>(c->insts[at]).flags |= LOAD_SIGNED;
        widened++;
    }
    const auto is_byte = [](const Inst& inst) { return inst.op == OP_ZEXT && inst.b != T_I32 && (inst.type == T_I32 || inst.type == T_I64); };
    for (u32 i = c->f->arg_count; i < n; i++) {
        const Inst& inst = c->insts[i];
        if (inst.op != OP_ZEXT) continue;
        const u32 at = loaded(inst);
        if (!at) continue;
        const_cast<Inst&>(c->insts[at]).flags &= static_cast<u16>(~LOAD_SIGNED);
        if (!is_byte(inst) || !in_one_part(c, at, i)) continue;
        c->values[at].size = 8;
        widened++;
    }
    if (!widened) return;
    // (Of what a function looks like that is generated again, too, where they are replaced already.)
    for (u32 i = c->f->arg_count; i < n; i++) {
        if (c->insts[i].op == OP_LOAD && (c->insts[i].flags & LOAD_SIGNED)) c->values[i].size = 8;
    }
    Temp temp = temp_begin(c->scratch);
    Array<Operand*> slots = {};
    slots.init(c->scratch);
    for (u32 i = c->f->arg_count; i < n; i++) {
        each_operand(c->extra, &c->insts[i], [&](Operand* slot) {
            if (!is_value(*slot)) return;
            const u32 made = op_payload(*slot) - 1;
            const Inst& inst = c->insts[made];
            const bool zeroes = is_byte(inst);
            if (!zeroes && (inst.op != OP_SEXT || (inst.type != T_I32 && inst.type != T_I64))) return;
            const u32 at = loaded(inst);
            if (zeroes) {
                if (at && in_one_part(c, at, made)) *slot = inst.a;
                return;
            }
            // (One of 32 bits that is kept in 64 has zeroes above it, not its sign.)
            if (!at || !(c->insts[at].flags & LOAD_SIGNED) || !in_one_part(c, at, made) || (inst.type == T_I32 && c->values[made].size == 8)) return;
            *slot = inst.a;
        });
    }
    temp_end(temp);
}

// What `o` is, if that is an address made a number or a number made an address: the one or the other before that.
Operand without_address_cast(const FnCg* c, Operand o) {
    while (is_value(o)) {
        const Inst& inst = c->insts[op_payload(o) - 1];
        const bool same = (inst.op == OP_PTRTOINT && inst.type == T_I64 && inst.b == T_PTR) || (inst.op == OP_INTTOPTR && inst.type == T_PTR && inst.b == T_I64);
        // (What is in the frame has an address of its own kind.)
        if (!same || !is_value(inst.a) || c->insts[op_payload(inst.a) - 1].op == OP_ALLOCA) break;
        o = inst.a;
    }
    return o;
}

// The processor takes a shift's distance modulo 32, or 64, and `bt` its bit, so what cuts it to that is not needed.
void drop_shift_masks(FnCg* c) {
    for (u32 i = c->f->arg_count; i < c->f->inst_count; i++) {
        Inst& inst = const_cast<Inst&>(c->insts[i]);
        if ((inst.op != OP_SHL && inst.op != OP_LSHR && inst.op != OP_ASHR) || (inst.type != T_I32 && inst.type != T_I64) || !is_value(inst.b)) continue;
        const Inst& cut = c->insts[op_payload(inst.b) - 1];
        const i64 all = inst.type == T_I32 ? 31 : 63;
        i64 mask = 0;
        if (cut.op == OP_AND && is_value(cut.a) && const_int(c, cut.b, cut.type, &mask) && (mask & all) == all && in_one_part(c, op_payload(cut.a) - 1, i)) inst.b = cut.a;
    }
}

// A function that makes its result where its caller says returns that address, which the IR does not show. Here it does from now on.
void return_address_of_result(FnCg* c) {
    u32 k = 0;
    while (k < c->f->arg_count && k < 4 && !(c->insts[k].a && (c->m->param_attrs[c->insts[k].a].flags & PA_SRET))) k++;
    if (k == c->f->arg_count || k == 4) return;
    for (u32 b = 0; b < c->f->block_count; b++) {
        const Block& block = c->blocks[b];
        const u32 last = block.first_inst + block.inst_count - 1;
        Inst& ret = const_cast<Inst&>(c->insts[last]);
        if (ret.op != OP_RET || ret.type != T_VOID) continue;
        // (What is jumped to returns it itself.)
        if (block.inst_count > 1 && c->insts[last - 1].op == OP_CALL && (c->insts[last - 1].sub == TAIL_MUSTTAIL || c->insts[last - 1].sub == TAIL_LAST)) continue;
        ret.type = T_PTR;
        ret.a = op_value(k + 1);
    }
}

// Half of the product of two numbers of 64 bits, written as LLVM has it: both widened to 128 bits, multiplied, and cut, for
// the upper half after a shift. The processor does it in one step, so the cut becomes that multiplication, and nothing uses
// the rest any more.
void find_half_products(FnCg* c) {
    auto made_by = [&](Operand o, u8 op) {
        const Inst* x = is_value(o) ? &c->insts[op_payload(o) - 1] : nullptr;
        return x && x->op == op ? x : nullptr;
    };
    for (u32 i = c->f->arg_count; i < c->f->inst_count; i++) {
        const Inst& cut = c->insts[i];
        if (cut.op != OP_TRUNC || cut.b != T_I128 || cut.type != T_I64) continue;
        const Inst* shift = made_by(cut.a, OP_LSHR);
        if (!shift) shift = made_by(cut.a, OP_ASHR);
        i64 value = 0;
        if (shift && (!small_i128(c->m, shift->b, &value) || value != 64)) continue;
        const Inst* product = made_by(shift ? shift->a : cut.a, OP_MUL);
        if (!product) continue;
        for (u8 widen = OP_ZEXT; widen <= OP_SEXT; widen++) {
            auto narrow = [&](Operand o) -> Operand {
                if (small_i128(c->m, o, &value)) return widen == OP_SEXT || value >= 0 ? op_imm(value) : 0;
                const Inst* x = made_by(o, widen);
                return x && x->b == T_I64 ? x->a : 0;
            };
            const Operand x = narrow(product->a), y = narrow(product->b);
            if (!x || !y) continue;
            Inst& half = const_cast<Inst&>(cut);
            half.op = OP_MUL;
            half.flags = !shift ? u16{0} : widen == OP_ZEXT ? MUL_HIGH : MUL_HIGH_SIGNED;
            half.a = x;
            half.b = y;
            break;
        }
    }
}

// By block: the head of the innermost loop it is in, and by head that of the loop around it; NO_BLOCK where there is none.
struct LoopHeads { u32 *head, *outer; };

// Once the blocks are in an order. False when there is no loop.
bool find_heads(FnCg* c, LoopHeads* loops) {
    const u32 n = c->f->block_count;
    bool any = false;
    for (u32 k = 0; k < c->order_count && !any; k++) {
        visit_successors(c, terminator(c, c->order[k]), [&](u32 to) { any |= c->position[to] <= k; });
    }
    if (!any) return false;
    *loops = {push_array<u32>(c->scratch, n), push_array<u32>(c->scratch, n)};
    memset(loops->head, 0xFF, u64{n} * 4);
    memset(loops->outer, 0xFF, u64{n} * 4);
    u32* first_pred = push_array_zero<u32>(c->scratch, u64{n} + 2);
    for (u32 b = 0; b < n; b++) first_pred[b + 2] = first_pred[b + 1] + c->pred_count[b];
    u32* preds = push_array<u32>(c->scratch, u64{first_pred[n + 1]} + 1);
    for (u32 k = 0; k < c->order_count; k++) {
        visit_successors(c, terminator(c, c->order[k]), [&](u32 to) { preds[first_pred[to + 1]++] = c->order[k]; });
    }
    Array<u32> work = {};
    work.init(c->scratch);
    // (Inner loops first: a block that is in one stands for all of it.)
    for (u32 k = c->order_count; k-- > 0;) {
        const u32 head = c->order[k];
        auto add_preds = [&](u32 of) {
            for (u32 e = first_pred[of]; e < first_pred[of + 1]; e++) {
                if (c->position[preds[e]] >= k) work.push(preds[e]);
            }
        };
        add_preds(head);
        if (!work.count) continue;
        while (work.count) {
            u32 b = work.pop();
            if (loops->head[b] != NO_BLOCK) {
                b = loops->head[b];
                while (loops->outer[b] != NO_BLOCK) b = loops->outer[b];
                if (b == head) continue;
                loops->outer[b] = head;
            } else {
                loops->head[b] = head;
                if (b == head) continue;
            }
            add_preds(b);
        }
        loops->head[head] = head;
    }
    return true;
}

// The highest bits of "x | (y & 0x20)" are x's, which is there sooner.
void take_signs_early(FnCg* c, const Inst& inst) {
    const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
    const u32 which = called_intrinsic(c, call);
    if (!which || !intrinsic_takes_signs(which)) return;
    CallArg* arg = reinterpret_cast<CallArg*>(c->extra + inst.a + CALL_WORDS);
    const u32 bits = vec_info(c, arg->type).bits;
    while (is_value(arg->value)) {
        const Inst& made = inst_at(c, op_payload(arg->value) - 1);
        if ((made.op != OP_OR && made.op != OP_XOR) || !is_vector(c, made.type)) return;
        const Operand from = has_no_signs(c, made.b, bits) ? made.a : has_no_signs(c, made.a, bits) ? made.b : 0;
        if (!is_value(from)) return;
        arg->value = from;
    }
}

// The shuffle that `o` is when its second operand is zero, both are vectors in registers, and its result has as many lanes.
const Inst* shuffle_with_zeroes(FnCg* c, Operand o) {
    if (!is_value(o)) return nullptr;
    const Inst& inst = inst_at(c, op_payload(o) - 1);
    if (inst.op != OP_SHUFFLEVECTOR) return nullptr;
    const u32* x = c->extra + inst.a;
    const TyInfo from = type_info(c, x[2]), to = type_info(c, inst.type);
    if (from.cls != C_XMM || to.cls != C_XMM || from.size != 16 || to.size != 16 || is_mask(from) || !is_value(x[0])) return nullptr;
    if (op_kind(x[1]) != OPK_CONST || c->m->consts[op_payload(x[1])].kind != CK_ZERO) return nullptr;
    return c->m->types.data[inst.type].count == c->m->types.data[x[2]].count ? &inst : nullptr;
}

// Bytes made 16 bits wide with zeroes, and those 32 bits, are bytes made 32 bits wide, and so on: one instruction. `uses`
// is, by instruction, how many things use it. The words of the first shuffle become those of the second.
void widen_at_once(FnCg* c, u32 i, const u8* uses) {
    const Inst* second = shuffle_with_zeroes(c, op_value(i + 1));
    const Inst* first = second ? shuffle_with_zeroes(c, c->extra[second->a]) : nullptr;
    if (!first || uses[first - c->insts] != 1) return;
    u32* x = c->extra + first->a;
    const u32* y = c->extra + second->a;
    const u32 n = static_cast<u32>(c->m->types.data[first->type].count), m = static_cast<u32>(c->m->types.data[second->type].count);
    if (n > 16 || n < m || n % m) return;
    u32 lanes[16] = {};
    for (u32 k = 0; k < n; k++) {
        const u32 from = y[3 + k / (n / m)];
        lanes[k] = from == ~0u ? ~0u : from >= m ? n : x[3 + from * (n / m) + k % (n / m)];
    }
    for (u32 wide = 4; wide <= n / 2; wide *= 2) {
        bool fits = true;
        for (u32 k = 0; k < n && fits; k++) fits = lanes[k] == ~0u || (k % wide ? lanes[k] >= n : lanes[k] == k / wide);
        if (!fits) continue;
        memcpy(x + 3, lanes, n * sizeof(u32));
        Inst* to = const_cast<Inst*>(second);
        to->a = first->a;
        to->type = first->type;
        return;
    }
}

// What uses another name for a vector uses the vector.
void drop_names(FnCg* c) {
    if (c->f->personality) return;
    Temp temp = temp_begin(c->scratch);
    const u32 n = c->f->inst_count;
    u32* names = nullptr;  // by instruction: what it is another name for, or 0
    for (u32 i = c->f->arg_count; i < n; i++) {
        const Inst& inst = c->insts[i];
        if (inst.op == OP_SHUFFLEVECTOR) {
            u32* x = c->extra + inst.a;
            const u32 count = static_cast<u32>(c->m->types.data[inst.type].count), from = static_cast<u32>(c->m->types.data[x[2]].count);
            for (u32 s = 0; s < 2; s++) {
                if (is_zero_or_any(c, x[s], from)) x[s] = op_const(C_ZERO);
            }
            const Operand of = doubled_number(c, inst) ? x[0] : other_name_of(c, inst);
            if (of) {
                if (!names) names = push_array_zero<u32>(c->scratch, n);
                names[i] = of;
                continue;
            }
            if (type_info(c, x[2]).cls != C_XMM || type_info(c, inst.type).cls != C_XMM || from > 32) continue;
            u32 lanes[2] = {};
            for (u32 k = 0; k < count; k++) {
                if (x[3 + k] != ~0u) lanes[x[3 + k] >= from] |= 1u << x[3 + k] % from;
            }
            for (u32 s = 0; s < 2; s++) {
                const Operand taken = part_taken(c, x[s], x[2], lanes[s]);
                if (is_whole_register(c, taken)) c->values[op_payload(taken) - 1].size = 16;
                x[s] = taken;
            }
            continue;
        }
        if (inst.op != OP_BITCAST && inst.op != OP_EXTRACTELEMENT && inst.op != OP_INSERTELEMENT) continue;
        if (inst.op == OP_INSERTELEMENT && is_zero_or_any(c, c->extra[inst.a], static_cast<u32>(c->m->types.data[inst.type].count))) c->extra[inst.a] = op_const(C_ZERO);
        if (inst.op == OP_INSERTELEMENT) insert_second(c, const_cast<Inst*>(&inst));
        const Operand of = other_name_of(c, inst);
        if (inst.op == OP_INSERTELEMENT && of) c->values[op_payload(of) - 1].size = 16;
        if (!of) continue;
        if (!names) names = push_array_zero<u32>(c->scratch, n);
        names[i] = of;
    }
    Array<Operand*> slots = {};
    slots.init(c->scratch);
    for (u32 i = c->f->arg_count; i < n && names; i++) {
        each_operand(c->extra, &c->insts[i], [&](Operand* slot) {
            while (is_value(*slot) && names[op_payload(*slot) - 1]) *slot = names[op_payload(*slot) - 1];
        });
    }
    u8* uses = nullptr;  // by instruction: how many things use it, up to 2
    for (u32 i = c->f->arg_count; i < n; i++) {
        if (c->insts[i].op == OP_CALL) take_signs_early(c, c->insts[i]);
        if (c->insts[i].op == OP_STORE) store_element(c, const_cast<Inst*>(&c->insts[i]));
        if (c->insts[i].op != OP_SHUFFLEVECTOR || !has_feature(c, FA_SSE41)) continue;
        const Inst* second = shuffle_with_zeroes(c, op_value(i + 1));
        if (!second || !shuffle_with_zeroes(c, c->extra[second->a])) continue;
        if (!uses) {
            uses = push_array_zero<u8>(c->scratch, n);
            for (u32 k = c->f->arg_count; k < n; k++) {
                if (names && names[k]) continue;
                each_operand(c->extra, &c->insts[k], [&](const Operand* slot) {
                    if (is_value(*slot)) uses[op_payload(*slot) - 1] = static_cast<u8>(min_of(uses[op_payload(*slot) - 1] + 1, 2));
                });
            }
        }
        widen_at_once(c, i, uses);
    }
    temp_end(temp);
}

// Reverse postorder: every block after what leads to it, but for the edges that close loops. Of two ways to go on, the one
// that stays in a loop comes next, so that a loop is one piece of code, and one that ends the program comes last. So does
// one that returns from inside a loop: what follows the loop would jump over it.
void order_blocks(FnCg* c) {
    u32 n = c->f->block_count;
    c->order = push_array<u32>(c->scratch, n);
    c->position = push_array<u32>(c->scratch, n);
    c->pred_count = push_array_zero<u32>(c->scratch, n);
    c->block_flags = push_array_zero<u8>(c->scratch, n);
    c->block_start = push_array_zero<u32>(c->scratch, n);
    memset(c->position, 0xFF, u64{n} * 4);
    struct Visit { u32 block, next, first, count; };
    Temp temp = temp_begin(c->scratch);
    Visit* stack = push_array<Visit>(c->scratch, n);
    Array<u32> successors = {};
    successors.init(c->scratch);
    u8* seen = push_array_zero<u8>(c->scratch, n);
    LoopHeads loops = {};
    // Whether `to` is better not written right after `block`.
    auto leaves = [&](u32 block, u32 to) {
        const Inst& end = terminator(c, block);
        if (terminator(c, to).op == OP_UNREACHABLE || goes_seldom(end, to)) return true;
        if (!loops.head || loops.head[block] == NO_BLOCK) return false;
        u32 around = loops.head[to];
        while (around != NO_BLOCK && around != loops.head[block]) around = loops.outer[around];
        return around == NO_BLOCK;
    };
    Array<u32> returns = {};  // the blocks that come last
    returns.init(c->scratch);
    u32 depth = 0, done = n;
    bool again = false;
    auto enter = [&](u32 block) {
        seen[block] = 1;
        u32 first = successors.count;
        const Inst& t = terminator(c, block);
        // (Visited last to first, so the first successor comes straight after its block when it can.)
        visit_successors(c, t, [&](u32 to) {
            successors.push(to);
            if (again) return;
            c->pred_count[to]++;
            // (A pad's phis are given their values before the call that may end there is made.)
            if (t.op == OP_INDIRECTBR || t.op == OP_CATCHSWITCH || t.op == OP_CLEANUPRET || (t.op == OP_INVOKE && successors.count > first + 1)) c->block_flags[to] |= BF_SHADOW;
        });
        // (One whose condition is known has only one.)
        if (t.op == OP_CONDBR && successors.count == first + 2 && leaves(block, successors[first]) && !leaves(block, successors[first + 1])) std::swap(successors[first], successors[first + 1]);
        stack[depth++] = Visit{block, successors.count - first, first, successors.count - first};
    };
    // The block that returns if a condition in the middle of a loop holds, or NO_BLOCK. (At its end, what returns comes next.)
    auto returns_from = [&](u32 block) {
        const Inst& t = terminator(c, block);
        u32 only = 0;
        // (One whose condition is known goes one way. The block on the other may be another's to return from, and is written once.)
        if (t.op != OP_CONDBR || loops.head[block] == NO_BLOCK || known_branch(c, t, &only)) return NO_BLOCK;
        for (const u32 to : {t.b, t.type}) {
            const u32 other = to == t.b ? t.type : t.b;
            if (terminator(c, to).op == OP_RET && c->pred_count[to] == 1 && other != loops.head[block] && !leaves(block, other)) return to;
        }
        return NO_BLOCK;
    };
    auto walk = [&]() {
        done = n;
        for (const u32 block : returns) {
            seen[block] = 1;
            c->order[--done] = block;
        }
        enter(0);
        while (depth) {
            Visit* v = &stack[depth - 1];
            if (v->next == 0) {
                c->order[--done] = v->block;
                successors.truncate(v->first);
                depth--;
                continue;
            }
            u32 to = successors[v->first + --v->next];
            if (!seen[to]) enter(to);
        }
        UC_CHECK(done <= n);  // (else a block was written twice)
        c->order_count = n - done;
        memmove(c->order, c->order + done, u64{c->order_count} * 4);
        for (u32 k = 0; k < c->order_count; k++) c->position[c->order[k]] = k;
    };
    walk();
    if (find_heads(c, &loops)) {
        again = true;
        memset(seen, 0, n);
        for (u32 k = c->order_count; k-- > 0;) {
            if (const u32 to = returns_from(c->order[k]); to != NO_BLOCK) returns.push(to);
        }
        walk();
    }
    temp_end(temp);
}

struct Analysis {
    FnCg* c;
    Array<Loop> loops;
    u32* address_uses;  // by instruction: how many of its uses are as the address of a load or store
    u32* lane_uses;     // by instruction, a vector load: how many read some of its lanes from memory if they can
    u32* only_user;     // by instruction: the last instruction seen to use it (its only one when uses is 1), or ~0 when that one
                        // was dropped: another is left, and which is not known
    u8* index_depth;    // by instruction: how many registers the addresses it is folded into take for their indexes
    u8* under_index;    // by instruction: whether an address with an index of its own is folded over it
    Array<VarUse> var_uses;
    bool exact;         // where values are live is found to the instruction
    u32* access_type;   // by alloca: the type it is loaded and stored as; ~0: not only loaded and stored whole
};

// The end of a loop inside `loop` that has the same start, as two loops have when the outer one's own start is left out: a
// phi that is itself on some of the ways back, all of them before the others, is what only the outer loop changes. Or `loop.last`.
u32 inner_end(FnCg* c, const Loop& loop) {
    const Block& head = c->blocks[c->order[loop.first]];
    for (u32 i = head.first_inst; c->insts[i].op == OP_PHI; i++) {
        const Inst& phi = c->insts[i];
        u32 same = 0, other = NO_BLOCK;  // the last way back on which it stays, and the first on which it does not
        for (u32 k = 0; k < phi.b; k++) {
            const u32 from = c->position[c->extra[phi.a + 2 * k + 1]];
            if (from == ~0u || from < loop.first) continue;
            if (c->extra[phi.a + 2 * k] == op_value(i + 1)) same = max_of(same, from);
            else other = min_of(other, from);
        }
        if (same >= loop.first && other != NO_BLOCK && same < other) return same;
    }
    return loop.last;
}

// (A loop comes right after one in it that has the same start.)
void find_loops(Analysis* an) {
    FnCg* c = an->c;
    an->loops.init(c->scratch);
    for (u32 k = 0; k < c->order_count; k++) {
        visit_successors(c, terminator(c, c->order[k]), [&](u32 to) {
            u32 head = c->position[to];
            if (head > k) return;
            for (Loop& loop : an->loops) {
                if (loop.first == head) {
                    loop.last = k;  // (k only grows)
                    return;
                }
            }
            an->loops.push(Loop{head, k});
        });
    }
    for (u32 n = 0; n < an->loops.count; n++) {
        const Loop loop = an->loops[n];
        const u32 last = inner_end(c, loop);
        if (last == loop.last) continue;
        an->loops[n].last = last;
        an->loops.push(loop);
        for (u32 k = an->loops.count - 1; k > n + 1; k--) std::swap(an->loops[k], an->loops[k - 1]);
        n++;
    }
}

// Puts the blocks of each funclet together. A loop is then the blocks it had of the part its head is
// in: what is only used in one part is not touched while another runs.
void separate_parts(Analysis* an) {
    FnCg* c = an->c;
    Temp temp = temp_begin(c->scratch);
    u32* before = push_array<u32>(c->scratch, c->order_count);
    memcpy(before, c->order, u64{c->order_count} * 4);
    u32 at = 0;
    for (u32 p = 0; p < c->parts.count; p++) c->parts[p].last = 0;
    for (u32 k = 0; k < c->order_count; k++) c->parts[c->part_of[before[k]]].last++;
    for (FnPart& part : c->parts) {
        part.first = at;
        at += part.last;
        part.last = part.first;
    }
    for (u32 k = 0; k < c->order_count; k++) {
        u32 to = c->parts[c->part_of[before[k]]].last++;
        c->order[to] = before[k];
        c->position[before[k]] = to;
    }
    for (Loop& loop : an->loops) {
        u32 head = before[loop.first], last = loop.last;
        while (c->part_of[before[last]] != c->part_of[head]) last--;
        loop = Loop{c->position[head], c->position[before[last]]};
    }
    temp_end(temp);
}

// The blocks for a check that failed, by block: one with a breakpoint in it, and one that only calls what reports the failure and
// says whether to stop there.
u8* find_failed_checks(FnCg* c) {
    constexpr u32 MOST = 8;  // instructions: there is not much in one, and the others are not looked through
    u8* failed = push_array_zero<u8>(c->scratch, c->f->block_count);
    u32 count = 0;
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; b.inst_count <= MOST && i < b.first_inst + b.inst_count; i++) {
            if (c->insts[i].op != OP_CALL) continue;
            const u32 which = called_intrinsic(c, reinterpret_cast<const CallWords*>(c->extra + c->insts[i].a));
            if (which && is_breakpoint(which)) count += !failed[c->order[k]], failed[c->order[k]] = 1;
        }
    }
    for (u32 k = 0; k < c->order_count && count; k++) {
        const u32 b = c->order[k];
        const Inst& t = terminator(c, b);
        if (t.op != OP_CONDBR || !is_value(t.a) || !(failed[t.b] || failed[t.type])) continue;
        const u32 asked = op_payload(t.a) - 1;
        if (c->insts[asked].op == OP_CALL && c->block_of[asked] == b && c->blocks[b].inst_count <= MOST) failed[b] = 2;
    }
    return count ? failed : nullptr;
}

// How often each block runs: a loop's eight times as often as what is around it, and of two ways to go on each half as
// often, but for one that ends the program or unwinds, that is for a check that failed, or that leaves a loop. What is asked before a loop, whether there is
// anything for it to do, is mostly so. A loop is worth something however many questions come before it: when it runs, it is what takes the time.
void guess_runs(FnCg* c) {
    c->block_runs = push_array_zero<u32>(c->scratch, c->order_count);
    u32* runs = c->block_runs;  // (first without the loops, of WHOLE)
    constexpr u32 WHOLE = 1024;
    runs[0] = WHOLE;
    const u8* failed = find_failed_checks(c);
    for (u32 k = 1; k < c->order_count; k++) c->block_flags[c->order[k]] |= BF_COLD;  // (until something else leads there)
    for (u32 k = 0; k < c->order_count; k++) {
        const Inst& t = terminator(c, c->order[k]);
        const u32 depth = c->loop_depth[k], share = min_of(runs[k], WHOLE);
        auto is_rare = [&](u32 to) {
            const CallWords* call = t.op == OP_INVOKE ? reinterpret_cast<const CallWords*>(c->extra + t.a) : nullptr;
            return terminator(c, to).op == OP_UNREACHABLE || goes_seldom(t, to) || (failed && failed[to]) || (call && to == call->unwind);
        };
        auto starts_loop = [&](u32 to) {
            const Inst& next = terminator(c, to);
            return c->loop_depth[c->position[to]] > depth || (next.op == OP_BR && c->loop_depth[c->position[next.a]] > depth);
        };
        u32 ways = 0;
        visit_successors(c, t, [&](u32 to) { ways += !is_rare(to) && c->loop_depth[c->position[to]] >= depth; });
        visit_successors(c, t, [&](u32 to) {
            const u32 at = c->position[to];
            if (!is_rare(to) && !(c->block_flags[c->order[k]] & BF_COLD)) c->block_flags[to] &= static_cast<u8>(~BF_COLD);
            if (at > k && !is_rare(to)) runs[at] += c->loop_depth[at] < depth ? WHOLE : starts_loop(to) ? share : share / ways;
        });
        runs[k] = max_of((depth ? max_of(share, WHOLE / 8) : share) * ONE_RUN / WHOLE, 1u) << (3 * min_of(depth, 5u));
    }
}

void find_loop_depths(Analysis* an) {
    FnCg* c = an->c;
    c->loop_depth = push_array_zero<u32>(c->scratch, u64{c->order_count} + 1);
    for (const Loop& loop : an->loops) {
        c->loop_depth[loop.first]++;
        c->loop_depth[loop.last + 1]--;
    }
    for (u32 k = 1; k < c->order_count; k++) c->loop_depth[k] += c->loop_depth[k - 1];
    if (c->m->fn_attrs[c->m->symbols[c->f->symbol].attrs].flags & FA_OPTNONE) return;
    c->inner_loops.reserve(an->loops.count);  // (no more memory for it while there is temporary memory)
    // The last loop to start before a place is the innermost there, if it has not ended.
    Temp temp = temp_begin(c->scratch);
    u32* starts = push_array_zero<u32>(c->scratch, u64{c->order_count} + 1);  // by position: how many loops start before it
    for (const Loop& loop : an->loops) starts[loop.first + 1] = 1;
    for (u32 k = 1; k <= c->order_count; k++) starts[k] += starts[k - 1];
    for (u32 n = 0; n < an->loops.count; n++) {
        const Loop loop = an->loops[n];
        if (starts[loop.last + 1] != starts[loop.first + 1] || (n && an->loops[n - 1].first == loop.first)) continue;
        c->block_flags[c->order[loop.first]] |= BF_LOOP;
        if (loop.first != loop.last) c->inner_loops.push(loop);
    }
    temp_end(temp);
}

}  // namespace

// The compile-time distance `inst` (a ptradd or getelementptr) moves its base by, and its one index
// that is not constant with its scale. False when it has more, or one that is not 64 bits.
bool address_parts(FnCg* c, const Inst& inst, Operand* base, Operand* index, u64* scale, i64* disp) {
    *index = 0;
    *scale = 1;
    *disp = 0;
    if (inst.op == OP_PTRADD) {
        *base = inst.a;
        if (const_int(c, inst.b, inst.type, disp)) return true;
        *index = inst.b;
        return type_info(c, inst.type).bits == 64;
    }
    const u32* x = c->extra + inst.a;
    *base = x[0];
    TypeId t = inst.type;
    for (u32 k = 0; k < inst.b; k++) {
        TypeId index_type = x[1 + 2 * k];
        Operand o = x[2 + 2 * k];
        i64 v = 0;
        bool constant = const_int(c, o, index_type, &v);
        if (k > 0 && c->m->types[t].kind == TY_STRUCT) {
            *disp += static_cast<i64>(type_member_offset(c->m, t, static_cast<u64>(v)));
            t = type_member(c->m, t, static_cast<u64>(v));
            continue;
        }
        u64 step = 0;
        if (k == 0) {
            step = type_size(c->m, t);
        } else {
            bool vector = c->m->types[t].kind == TY_VECTOR;
            t = c->m->types[t].elem;
            step = vector ? type_store_size(c->m, t) : type_size(c->m, t);
        }
        if (constant) {
            *disp += v * static_cast<i64>(step);
        } else {
            if (*index || type_info(c, index_type).bits != 64) return false;
            *index = o;
            *scale = step;
        }
    }
    return true;
}

namespace {

void count_uses(Analysis* an) {
    FnCg* c = an->c;
    for (u32 k = 0; k < c->order_count; k++) {
        u32 block = c->order[k];
        const Block& b = c->blocks[block];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            const Inst& inst = inst_at(c, i);
            if (inst.op == OP_PHI) {
                c->values[i].flags |= VF_CROSS;
                const u32* x = c->extra + inst.a;
                for (u32 e = 0; e < inst.b; e++) {
                    if (!is_value(x[2 * e]) || c->position[x[2 * e + 1]] == ~0u) continue;
                    u32 v = op_payload(x[2 * e]) - 1;
                    c->values[v].uses++;
                    an->only_user[v] = i;
                    an->access_type[v] = ~0u;
                    if (c->block_of[v] != x[2 * e + 1]) c->values[v].flags |= VF_CROSS;
                }
                continue;
            }
            visit_uses(c, inst, [&](Operand o, UseKind kind) {
                if (!is_value(o)) return;
                u32 v = op_payload(o) - 1;
                c->values[v].uses++;
                an->only_user[v] = i;
                if (kind == USE_ADDRESS) an->address_uses[v]++;
                if (c->block_of[v] != block) c->values[v].flags |= VF_CROSS;
                if (inst_at(c, v).op != OP_ALLOCA) return;
                // A variable that is only read and written whole, always as one kind of scalar.
                if (kind != USE_ADDRESS || (inst.op != OP_LOAD && inst.op != OP_STORE) || (inst.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS))) {
                    an->access_type[v] = ~0u;
                } else if (an->access_type[v] == 0) {
                    an->access_type[v] = inst.type;
                } else if (an->access_type[v] != ~0u && an->access_type[v] != inst.type) {
                    const TyInfo& was = type_info(c, an->access_type[v]);
                    const TyInfo& now = type_info(c, inst.type);
                    if (was.cls != now.cls || was.store != now.store || was.bits != now.bits) an->access_type[v] = ~0u;
                }
            });
        }
    }
}

bool constant_alloca(FnCg* c, const Inst& inst) {
    i64 n = 0;
    return !inst.a || const_int(c, inst.a, inst.b, &n);
}

// What a load may not be moved past.
bool may_write(const Inst& inst) {
    return inst.op == OP_STORE || inst.op == OP_CALL || inst.op == OP_INVOKE || inst.op == OP_ATOMICRMW || inst.op == OP_CMPXCHG || inst.op == OP_FENCE || inst.op == OP_VA_ARG ||
           (inst.op == OP_LOAD && (inst.flags & (MEM_VOLATILE | MEM_ORDER)));
}

// Where a value that waits for its one use is generated.
u32 generated_at(const Analysis* an, u32 i) {
    while (an->c->values[i].flags & VF_DEFERRED) i = an->only_user[i];
    return i;
}

constexpr u32 FAR = 16;  // instructions that something may be moved down

// Whether `i` is an `and` of which only one compare wants to know whether it is zero: that can be a `test`.
bool only_tested(const Analysis* an, u32 i) {
    FnCg* c = an->c;
    const Inst& inst = inst_at(c, i);
    const Value& v = c->values[i];
    if (inst.op != OP_AND || v.uses != 1 || (v.flags & VF_CROSS) || v.cls != C_GPR || is_vector(c, inst.type)) return false;
    const u32 bits = type_info(c, inst.type).bits;
    const Inst& user = inst_at(c, an->only_user[i]);
    i64 zero = 1;
    return user.op == OP_ICMP && user.type == inst.type && (user.sub == P_EQ || user.sub == P_NE) && user.a == op_value(i + 1) && const_int(c, user.b, inst.type, &zero) && zero == 0 &&
           (bits == 8 || bits == 16 || bits == 32 || bits == 64) && generated_at(an, i) == i && generated_at(an, an->only_user[i]) - i <= FAR;
}

// Whether shift `i` only says which bit a test asks about: `x & 1 << n` or `x >> n & 1`. That is a `bt`.
bool only_picks_bit(const Analysis* an, u32 i) {
    FnCg* c = an->c;
    const Inst& inst = inst_at(c, i);
    const Value& v = c->values[i];
    if ((inst.op != OP_SHL && inst.op != OP_LSHR) || (inst.type != T_I32 && inst.type != T_I64) || v.uses != 1 || (v.flags & VF_CROSS) || !is_value(inst.b)) return false;
    const u32 by = an->only_user[i];
    const Inst& user = inst_at(c, by);
    if (user.op != OP_AND || !(c->values[by].flags & VF_DEFERRED) || inst_at(c, an->only_user[by]).op != OP_ICMP || user.a == user.b) return false;
    i64 bit = 0;
    return const_int(c, inst.op == OP_SHL ? inst.a : user.a == op_value(i + 1) ? user.b : user.a, inst.type, &bit) && bit == 1 && generated_at(an, by) - i <= FAR;
}

// Whether an instruction on whole vectors is one of the processor's that takes `o` from memory, if that is aligned.
bool reads_vector(FnCg* c, const Inst& user, Operand o) {
    switch (user.op) {
        case OP_ADD: case OP_AND: case OP_OR: case OP_XOR: case OP_FADD: case OP_FMUL: return true;
        case OP_MUL: return vec_info(c, user.type).bits == 16;
        case OP_SUB: case OP_FSUB: case OP_FDIV: return user.b == o;
        default: return false;
    }
}

constexpr u32 FAR_FOR_LANES = 48;

// Whether all that use vector load `i` read their lanes from memory themselves.
bool lanes_from_memory(const Analysis* an, u32 i, u32 written) {
    FnCg* c = an->c;
    const Inst& load = inst_at(c, i);
    const u32 at = an->only_user[i];
    return an->lane_uses[i] == c->values[i].uses && at <= written && at - i <= FAR_FOR_LANES && !(load.flags & (MEM_VOLATILE | MEM_ORDER)) &&
           (is_value(load.a) ? inst_at(c, op_payload(load.a) - 1).op != OP_ALLOCA : op_kind(load.a) == OPK_GLOBAL && symbol_is_plain(c, op_payload(load.a)));
}

// Whether `store` can take what it stores from the vector a shuffle takes it from.
bool stores_part(FnCg* c, const Inst& store) {
    if (store.op != OP_STORE || (store.flags & (MEM_VOLATILE | MEM_ORDER)) || (is_value(store.b) && inst_at(c, op_payload(store.b) - 1).op == OP_ALLOCA)) return false;
    const TyInfo ti = type_info(c, store.type);
    return ti.cls == C_MEM && (ti.store == 4 || ti.store == 8) && !is_mask(ti);
}

// Whether load `i` can be part of the instruction that uses its value: one with a form that reads memory,
// not far, with nothing before it that writes any.
bool used_from_memory(const Analysis* an, u32 i, u32 written) {
    FnCg* c = an->c;
    const Inst& load = inst_at(c, i);
    const u32 by = an->only_user[i], at = generated_at(an, by);
    if (at > written || at - i > FAR || (load.flags & (MEM_VOLATILE | MEM_ORDER)) || (is_value(load.a) && inst_at(c, op_payload(load.a) - 1).op == OP_ALLOCA)) return false;
    const Inst& user = inst_at(c, by);
    const TyInfo& ti = type_info(c, load.type);
    if (user.op == OP_SHUFFLEVECTOR && takes_half(c, user)) return c->extra[user.a] == op_value(i + 1);
    if ((ti.cls != C_GPR && ti.cls != C_XMM) || is_mask(ti)) return false;
    if (c->values[i].size != ti.size) return false;  // (wanted wider than it is in memory)
    if (ti.kind == TY_VECTOR) return is_aligned_16(c, load) && reads_vector(c, user, op_value(i + 1));
    // (What a store adds to in memory, or what it adds.)
    if ((c->values[by].flags & VF_DEFERRED) && inst_at(c, an->only_user[by]).op == OP_STORE) return c->values[i].flags & VF_DEFERRED;
    const Operand other = user.op != OP_SEXT && user.a == op_value(i + 1) ? user.b : user.a;
    i32 imm = 0;
    // (`test` takes a byte of memory and a constant.)
    if (user.op == OP_AND && (c->values[by].flags & VF_DEFERRED) && const_i32(c, other, load.type, &imm)) return imm >= 0 && imm <= 255;
    switch (user.op) {
        case OP_ICMP: return ti.bits == 8 || ti.bits == 16 || ti.bits == 32 || ti.bits == 64;
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_AND: case OP_OR: case OP_XOR:
            return (ti.bits == 32 || ti.bits == 64) && !const_i32(c, other, load.type, &imm) && (user.op != OP_SUB || user.b == op_value(i + 1));
        case OP_SEXT: return (ti.bits == 8 || ti.bits == 16 || ti.bits == 32) && type_info(c, user.type).cls == C_GPR;
        case OP_FCMP: case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: return ti.kind != TY_HALF;
        case OP_INSERTELEMENT: return (ti.bits == 32 || ti.bits == 64) && inserts_from_memory(c, user);
        // (Of a virtual function, say. One that is left for good has nothing to keep an address in by then.)
        case OP_CALL: case OP_INVOKE:
            return reinterpret_cast<const CallWords*>(c->extra + user.a)->callee == op_value(i + 1) && (user.op == OP_INVOKE || user.sub != TAIL_MUSTTAIL);
        default: return false;
    }
}

// The compare that asks if what instruction `by` makes is zero, when the jump after store `at` depends on that alone and nothing comes
// between the two; or 0.
u32 zero_asked_after(FnCg* c, u32 by, u32 at) {
    const Inst& jump = terminator(c, c->block_of[at]);
    if (jump.op != OP_CONDBR || jump.b == jump.type || !is_value(jump.a)) return 0;
    const u32 asked = op_payload(jump.a) - 1;
    const Inst& compare = inst_at(c, asked);
    i64 zero = 1;
    if (compare.op != OP_ICMP || (compare.sub != P_EQ && compare.sub != P_NE) || compare.a != op_value(by + 1) || !const_int(c, compare.b, compare.type, &zero) || zero != 0) return 0;
    if (c->values[asked].uses != 1 || (c->values[asked].flags & VF_CROSS)) return 0;
    for (u32 i = at + 1; &inst_at(c, i) != &jump; i++) {
        if (i != asked && !(c->values[i].flags & VF_DEAD)) return 0;
    }
    return asked;
}

// Whether store `at` writes back what was there with something added, or the like, which one instruction does; and marks it
// and the load, and the jump's question if what is left is zero, which that instruction answers. (Nothing between the load and the store writes memory.)
void find_update(Analysis* an, u32 at) {
    FnCg* c = an->c;
    const Inst& store = inst_at(c, at);
    if ((store.flags & (MEM_VOLATILE | MEM_ORDER)) || !is_value(store.a) || !is_value(store.b) || inst_at(c, op_payload(store.b) - 1).op == OP_ALLOCA) return;
    const u32 by = op_payload(store.a) - 1;
    const Inst& made = inst_at(c, by);
    if (made.op != OP_ADD && made.op != OP_SUB && made.op != OP_AND && made.op != OP_OR && made.op != OP_XOR) return;
    const u32 bits = type_info(c, made.type).bits;
    if (is_vector(c, made.type) || (bits != 8 && bits != 16 && bits != 32 && bits != 64) || (c->values[by].flags & VF_CROSS)) return;
    const u32 asked = c->values[by].uses == 2 && made.op != OP_XOR ? zero_asked_after(c, by, at) : 0;
    if (c->values[by].uses != 1 && !asked) return;
    for (const Operand o : {made.a, made.op == OP_SUB ? made.a : made.b}) {
        if (!is_value(o)) continue;
        const u32 from = op_payload(o) - 1;
        const Inst& load = inst_at(c, from);
        if (load.op != OP_LOAD || load.a != store.b || load.type != store.type || c->values[from].uses != 1 || (c->values[from].flags & VF_CROSS) || at - from > FAR ||
            ((load.flags ^ store.flags) & (MEM_GS | MEM_FS)) || (load.flags & (MEM_VOLATILE | MEM_ORDER))) continue;
        bool written = false;
        for (u32 i = from + 1; i < at; i++) written |= may_write(inst_at(c, i));
        if (written) continue;
        c->values[by].flags |= VF_DEFERRED;
        c->values[from].flags |= VF_DEFERRED;
        if (asked) c->values[asked].flags |= VF_DEFERRED;
        an->only_user[by] = at;  // (which may have been another that is dropped)
        an->only_user[from] = by;
        return;
    }
}

// Whether all that is asked about what atomic `i` finds is whether it leaves a zero, right after it.
bool only_zero_asked(const Analysis* an, u32 i, u32 touched) {
    FnCg* c = an->c;
    const Inst& inst = inst_at(c, i);
    const Value& v = c->values[i];
    if (inst.op != OP_ATOMICRMW || (inst.sub != RMW_ADD && inst.sub != RMW_SUB) || v.uses != 1 || (v.flags & VF_CROSS) || v.cls != C_GPR) return false;
    const u32 bits = type_info(c, inst.type).bits;
    const u32 by = an->only_user[i];
    const Inst& compare = inst_at(c, by);
    i64 step = 0, was = 0;
    if (compare.op != OP_ICMP || (compare.sub != P_EQ && compare.sub != P_NE) || compare.a != op_value(i + 1) || (bits != 8 && bits != 16 && bits != 32 && bits != 64)) return false;
    if (!const_int(c, inst.b, inst.type, &step) || !const_int(c, compare.b, inst.type, &was)) return false;
    const u64 left = inst.sub == RMW_ADD ? static_cast<u64>(was) + static_cast<u64>(step) : static_cast<u64>(was) - static_cast<u64>(step);
    const u32 at = generated_at(an, by);
    return (left << (64 - bits)) == 0 && at < touched && at - i <= FAR;
}

// Backwards over the function, so that an instruction is seen after everything that uses it (but
// for phis): drops what nothing uses, and folds addresses into what loads and stores through them.
void fold_addresses(Analysis* an) {
    FnCg* c = an->c;
    for (u32 k = c->order_count; k-- > 0;) {
        const Block& b = c->blocks[c->order[k]];
        u32 written = ~0u;  // the next instruction that may write memory
        u32 touched = ~0u;  // and that may read it
        for (u32 i = b.first_inst + b.inst_count; i-- > b.first_inst;) {
            const Inst& inst = inst_at(c, i);
            Value* v = &c->values[i];
            if (an->only_user[i] != ~0u && only_zero_asked(an, i, touched)) v->flags |= VF_DEFERRED;
            if (may_write(inst)) written = i;
            if (written == i || inst.op == OP_LOAD) touched = i;
            if (inst.op == OP_STORE) find_update(an, i);
            if (const Operand vector = v->uses ? lanes_read(c, inst) : 0; is_value(vector)) an->lane_uses[op_payload(vector) - 1]++;
            if (inst.op == OP_LOAD && an->lane_uses[i] && !(v->flags & VF_CROSS) && lanes_from_memory(an, i, written)) {
                v->flags |= VF_DEFERRED;
            } else if (inst.op == OP_LOAD && v->uses == 1 && an->only_user[i] != ~0u && !(v->flags & VF_CROSS) && used_from_memory(an, i, written)) {
                v->flags |= VF_DEFERRED;
                if (is_value(inst.a)) an->index_depth[op_payload(inst.a) - 1] = 1;  // (the instruction has another operand to keep in a register)
            }
            if (inst.op == OP_CALL) {
                // (A copy keeps both of its addresses in registers.)
                const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
                const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
                const u32 which = called_intrinsic(c, call), addresses = which ? copied_in_place(c, call, which) : 0;
                for (u32 n = 0; n < addresses; n++) {
                    if (is_value(args[n].value)) an->index_depth[op_payload(args[n].value) - 1] = 1;
                }
            }
            if (v->uses == 0 && removable(inst)) {
                v->flags |= VF_DEAD;
                if (inst.op == OP_PHI) continue;  // (what it would have been given stays, as used in vain)
                visit_uses(c, inst, [&](Operand o, UseKind kind) {
                    if (!is_value(o)) return;
                    const u32 used = op_payload(o) - 1;
                    c->values[used].uses--;
                    if (an->only_user[used] == i) an->only_user[used] = ~0u;
                    if (kind == USE_ADDRESS) an->address_uses[used]--;
                });
                continue;
            }
            if (an->only_user[i] != ~0u && only_tested(an, i)) {
                v->flags |= VF_DEFERRED;
                continue;
            }
            if (inst.op == OP_SHUFFLEVECTOR && v->uses == 1 && an->only_user[i] != ~0u && !(v->flags & VF_CROSS)) {
                VectorPart part = {};
                const u32 by = an->only_user[i];
                const Inst& user = inst_at(c, by);
                if (by - i <= FAR_FOR_LANES && (casts_part(c, user) || stores_part(c, user)) && part_of_vector(c, inst, &part)) v->flags |= VF_DEFERRED;
                continue;
            }
            if ((inst.op == OP_ICMP || inst.op == OP_FCMP) && v->uses == 1 && an->only_user[i] != ~0u && !(v->flags & VF_CROSS) && !is_vector(c, inst.type)) {
                const Inst& user = inst_at(c, an->only_user[i]);
                if (user.op == OP_CONDBR || (user.op == OP_SELECT && user.a == op_value(i + 1))) v->flags |= VF_DEFERRED;
                continue;
            }
            if (an->only_user[i] != ~0u && only_picks_bit(an, i)) {
                v->flags |= VF_DEFERRED;
                continue;
            }
            if (i64 by = 0; (inst.op == OP_SHL || inst.op == OP_LSHR || inst.op == OP_ASHR) && !const_int(c, inst.b, inst.type, &by)) c->block_flags[c->order[k]] |= BF_SHIFTS;
            if (inst.op != OP_PTRADD && inst.op != OP_GEP) continue;
            Operand base = 0, index = 0;
            u64 scale = 0;
            i64 disp = 0;
            if (!address_parts(c, inst, &base, &index, &scale, &disp) || disp != static_cast<i32>(disp)) continue;
            // (In other blocks too when it is a constant distance from a value: that value is then needed
            // there instead, and often is for more than this address. An argument would be loaded each time.)
            bool elsewhere = v->flags & VF_CROSS;
            u8 from = is_value(base) ? inst_at(c, op_payload(base) - 1).op : u8{OP_ALLOCA};
            bool in_use = v->uses == an->address_uses[i] && (!elsewhere || (!index && from != OP_ALLOCA && from != OP_ARG));
            if (index && (!in_use || (scale != 1 && scale != 2 && scale != 4 && scale != 8))) continue;
            if (!is_value(base) && op_kind(base) != OPK_GLOBAL) continue;
            if (!in_use && is_value(base)) continue;  // (lazy_addresses looks again, with the allocas known)
            if (op_kind(base) == OPK_GLOBAL && !symbol_is_plain(c, op_payload(base))) continue;
            // (An address made of many would want more registers at once than there are.)
            constexpr u32 MOST_INDEXES = 2;
            u32 indexes = an->index_depth[i] + (index != 0);
            if (indexes > MOST_INDEXES) continue;
            // (With one index of its own beside another it is worked out in a register at each use: once is enough.)
            if (index && an->under_index[i] && v->uses > 1) continue;
            if (index && is_value(base)) an->under_index[op_payload(base) - 1] = 1;
            if (!index && an->under_index[i] && is_value(base)) an->under_index[op_payload(base) - 1] = 1;
            if (in_use && is_value(base)) an->index_depth[op_payload(base) - 1] = max_of(an->index_depth[op_payload(base) - 1], static_cast<u8>(indexes));
            v->flags |= in_use ? VF_FOLDED : VF_LAZY;
            u8 log2 = scale == 8 ? 3 : scale == 4 ? 2 : scale == 2 ? 1 : 0;
            v->var = c->folds.push(Fold{base, index, static_cast<i32>(disp), index ? log2 : u8{0}, {}});
            if (!in_use) continue;
            // Its uses are now uses of what it is made of.
            if (is_value(base)) {
                c->values[op_payload(base) - 1].uses += v->uses - 1;
                if (elsewhere) c->values[op_payload(base) - 1].flags |= VF_CROSS;
                an->address_uses[op_payload(base) - 1] += v->uses;
            }
            if (index && is_value(index)) c->values[op_payload(index) - 1].uses += v->uses - 1;
        }
    }
}

// Forward: a constant distance from a stack slot (or from such an address) needs no register at
// all, wherever it is used.
void lazy_addresses(Analysis* an) {
    FnCg* c = an->c;
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            const Inst& inst = inst_at(c, i);
            Value* v = &c->values[i];
            if ((inst.op != OP_PTRADD && inst.op != OP_GEP) || (v->flags & (VF_DEAD | VF_FOLDED | VF_LAZY)) || v->cls != C_GPR) continue;
            Operand base = 0, index = 0;
            u64 scale = 0;
            i64 disp = 0;
            if (!address_parts(c, inst, &base, &index, &scale, &disp) || index || !is_value(base)) continue;
            const Value& from = c->values[op_payload(base) - 1];
            if (!(from.flags & VF_LAZY)) continue;
            if (from.var) {
                const Fold inner = c->folds[from.var];
                disp += inner.disp;
                base = inner.base;
            }
            if (disp != static_cast<i32>(disp)) continue;
            v->flags |= VF_LAZY;
            v->var = c->folds.push(Fold{base, 0, static_cast<i32>(disp), 0, {}});
        }
    }
}

// Every alloca: a variable of its own, or a place in the frame.
void place_allocas(Analysis* an) {
    FnCg* c = an->c;
    Array<SharedSlot> shared = {};
    shared.init(c->scratch);
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            const Inst& inst = inst_at(c, i);
            Value* v = &c->values[i];
            if (inst.op != OP_ALLOCA || (v->flags & VF_DEAD)) continue;
            i64 n = 1;
            // (What a funclet allocates is gone when it returns: a place in the frame does, outside loops.)
            bool once = k == 0 || (c->part_of && c->part_of[c->order[k]] && c->loop_depth[k] == 0);
            if (!constant_alloca(c, inst) || (inst.a && (const_int(c, inst.a, inst.b, &n), !once))) {
                c->dynamic_stack = true;
                continue;
            }
            u64 size = type_size(c->m, inst.type) * static_cast<u64>(n);
            u32 align = (inst.flags & MEM_ALIGN) ? 1u << ((inst.flags & MEM_ALIGN) - 1) : static_cast<u32>(type_align(c->m, inst.type));
            u32 access = an->access_type[i];
            if (access != ~0u && access != 0 && !c->returns_twice) {
                const TyInfo& ti = type_info(c, access);
                if (ti.cls != C_MEM && ti.store <= size && ti.kind != TY_HALF) {
                    Var var = {};
                    var.inst = i;
                    var.reg = NO_REG;
                    var.cls = ti.cls;
                    var.size = ti.size;
                    var.is_alloca = 1;
                    var.slot = NO_SLOT;
                    var.first = ~0u;
                    var.type = access;
                    var.part = NO_PART;
                    v->var = c->vars.push(var);
                    continue;
                }
            }
            if (size > 0x7FFF0000 || c->frame_size + size > 0x7FFF0000) {
                cg_fail(c, "a stack frame of more than 2 GB");
                return;
            }
            if (align > 16) {
                // The frame is aligned to 16: room to find an aligned address in, which is then a value
                // like any other.
                v->flags |= VF_CROSS;
                c->overaligned.push(Overaligned{i, frame_alloc(c, static_cast<u32>(size) + align, 16), align});
            } else {
                v->flags |= VF_LAZY;
                if (inst.sub == SLOT_HAS_MARKS && !c->returns_twice && size) {
                    shared.push(SharedSlot{i, static_cast<u32>(size), max_of<u32>(align, size >= 16 ? 16u : 1u), 0});
                    continue;
                }
                v->slot = frame_alloc(c, max_of<u32>(static_cast<u32>(size), 1), max_of<u32>(align, size >= 16 ? 16u : 1u));
            }
        }
    }
    share_slots(c, Slice<SharedSlot>{shared.data, shared.count});
}

// How many general registers the temporaries of each block want at once, and in the upper half how many xmm registers.
void count_temporaries(FnCg* c, const u32* last_use) {
    c->temporaries = push_array<u32>(c->scratch, c->order_count);
    Temp temp = temp_begin(c->scratch);
    u32* ends[2] = {push_array_zero<u32>(c->scratch, c->f->inst_count), push_array_zero<u32>(c->scratch, c->f->inst_count)};
    u8* lends = push_array_zero<u8>(c->scratch, c->f->inst_count);  // by instruction: the variable it makes lends its register already
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        u32 live[2] = {}, most[2] = {};
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            for (u32 n = 0; n < 2; n++) live[n] -= ends[n][i];
            if (last_use[i] <= i) continue;  // (a use in the block comes later; one of a value with none is 0)
            // (What drops the bits above a value is the same register when nothing else reads it.)
            if (c->insts[i].op == OP_TRUNC && is_value(c->insts[i].a) && last_use[op_payload(c->insts[i].a) - 1] == last_use[i] && value_of(c, c->insts[i].a)->uses == 1) continue;
            if (const u32 var = c->values[i].var; var && c->vars[var].only_wanted) continue;  // (in the register of what it becomes)
            // (Nor does one take a register that a variable made of it can lend it: see made_into.)
            const Value& made = c->values[last_use[i]];
            if (made.var && !c->vars[made.var].only_wanted && made.cls == c->values[i].cls && !lends[last_use[i]] && reads_first(c, last_use[i])) {
                lends[last_use[i]] = 1;
                continue;
            }
            const u32 n = c->values[i].cls == C_XMM;
            ends[n][last_use[i]]++;
            most[n] = max_of(most[n], ++live[n]);
        }
        c->temporaries[k] = min_of(most[0], 0xFFFFu) | min_of(most[1], 0xFFFFu) << 16;
    }
    temp_end(temp);
}

// A variable for every value with a home, and the blocks and weight of each variable.
void find_live_ranges(Analysis* an) {
    FnCg* c = an->c;
    bool passed = false;  // a use where unwinding passes a catchswitch: in any funclet that ends there
    // (Not where the phis of a block of the same part are written early. A pad's belong to several parts.)
    an->exact = true;
    for (u32 k = 0; k < c->order_count; k++) an->exact &= terminator(c, c->order[k]).op != OP_INDIRECTBR;
    u32 after = 0;  // 1 for a use after an invoke, by what the block it goes on to is given
    an->var_uses.init(c->scratch);
    auto weigh = [&](u32 var, u32 position) {
        Var* v = &c->vars[var];
        v->first = min_of(v->first, position);
        v->last = max_of(v->last, position);
        v->weight = min_of(v->weight + c->block_runs[position], 1u << 31);
        u32 part = c->part_of ? c->part_of[c->order[position]] : 0;
        v->part = v->part == NO_PART || v->part == part ? part : SEVERAL_PARTS;
        if (passed) v->part = SEVERAL_PARTS;
    };
    auto touch = [&](u32 var, u32 position, u32 at, u32 other) {
        weigh(var, position);
        if (an->exact && !c->vars[var].is_alloca) an->var_uses.push(VarUse{var, position, at + after, other});
    };
    auto add = [&](u32 i, u32 position, bool only_wanted) {
        Value* v = &c->values[i];
        if (!(v->flags & VF_CROSS || only_wanted) || (v->flags & (VF_DEAD | VF_LAZY | VF_FOLDED)) || (v->cls != C_GPR && v->cls != C_XMM) || v->var) return;
        Var var = {};
        var.inst = i;
        var.reg = NO_REG;
        var.cls = v->cls;
        var.size = v->size;
        var.slot = NO_SLOT;
        var.first = var.last = position;
        var.type = inst_result_type(c->m, c->f, &inst_at(c, i));
        var.part = i < c->f->arg_count ? 0 : NO_PART;  // (an argument arrives in the function itself, wherever it is used)
        var.only_wanted = only_wanted;
        v->var = c->vars.push(var);
    };
    // The last use of a value, as below: a folded address is a use of its parts, and another name for a register one of that.
    u32* last_seen = an->exact ? push_array_zero<u32>(c->scratch, c->f->inst_count) : nullptr;
    auto see = [&](auto& self, Operand o, u32 at) -> void {
        if (!is_value(o)) return;
        const Value& v = *value_of(c, o);
        if (v.flags & (VF_FOLDED | VF_LAZY)) {
            if (!v.var) return;
            const Fold fold = c->folds[v.var];
            self(self, fold.base, at);
            self(self, fold.index, at);
            return;
        }
        last_seen[op_payload(o) - 1] = max_of(last_seen[op_payload(o) - 1], at);
        const Inst& made = inst_at(c, op_payload(o) - 1);
        if (may_be_name(made) && !(v.flags & VF_CROSS)) self(self, made.a, at);
    };
    // A value of one block that is needed after a call would be stored before it and loaded again.
    auto add_past_calls = [&](u32 position) {
        const Block& b = c->blocks[c->order[position]];
        const u32 end = b.first_inst + b.inst_count;
        u32 last_call = 0;
        for (u32 i = b.first_inst; i < end; i++) {
            if (is_plain_call(c, inst_at(c, i))) last_call = i;
        }
        if (!last_call) return;
        for (u32 i = b.first_inst; i < end; i++) {
            const Inst& inst = inst_at(c, i);
            if (inst.op == OP_PHI || (c->values[i].flags & (VF_DEAD | VF_FOLDED | VF_LAZY))) continue;
            const u32 at = generated_at(an, i);
            visit_uses(c, inst, [&](Operand o, UseKind) { see(see, o, at); });
        }
        u32 next_call = 0;
        auto look = [&](u32 i) {
            if (!next_call || last_seen[i] <= next_call || (c->values[i].flags & (VF_CROSS | VF_DEFERRED))) return;
            const u32 before = c->vars.count;
            add(i, position, true);
            if (c->vars.count != before) c->vars.last().past_a_call = true;
        };
        for (u32 i = last_call + 1; i-- > b.first_inst;) {
            look(i);
            if (is_plain_call(c, inst_at(c, i))) next_call = i;
        }
        for (u32 i = 0; position == 0 && i < c->f->arg_count; i++) look(i);
    };
    for (u32 i = 0; i < c->f->arg_count; i++) add(i, 0, false);
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) add(i, k, false);
        if (an->exact) add_past_calls(k);
    }
    // What a phi is given may be made where the phi is.
    for (u32 k = 0; k < c->order_count && an->exact; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count && inst_at(c, i).op == OP_PHI; i++) {
            const Inst& phi = inst_at(c, i);
            const u32* x = c->extra + phi.a;
            for (u32 e = 0; e < phi.b && c->values[i].var; e++) {
                if (!is_value(x[2 * e]) || c->position[x[2 * e + 1]] == ~0u) continue;
                const u32 from = op_payload(x[2 * e]) - 1;
                if (!(c->values[from].flags & (VF_CROSS | VF_DEFERRED))) add(from, c->position[x[2 * e + 1]], true);
            }
        }
    }
    // So may what such a value, or any other that has a register, is made from: "(n + 1) & mask".
    for (u32 n = 1; n < c->vars.count && an->exact; n++) {
        const Var v = c->vars[n];
        const Inst& inst = inst_at(c, v.inst);
        const Operand first = v.is_alloca || !made_in_place(c, inst) ? 0 : first_operand(c, inst);
        if (!is_value(first)) continue;
        const u32 from = op_payload(first) - 1;
        const Value& operand = c->values[from];
        const u8 op = inst_at(c, from).op;
        if (operand.uses != 1 || operand.cls != v.cls || (operand.flags & (VF_CROSS | VF_DEFERRED)) || op == OP_PHI || op == OP_ARG) continue;
        // (What a function returns is where it returns it.)
        if (op == OP_CALL && !called_intrinsic(c, reinterpret_cast<const CallWords*>(c->extra + inst_at(c, from).a))) continue;
        add(from, c->position[c->block_of[from]], true);
    }
    // By instruction: where a temporary, which is a value without a variable, is used last.
    u32* last_use = an->exact ? push_array_zero<u32>(c->scratch, c->f->inst_count) : nullptr;
    // The use of a folded address is a use of its parts.
    auto use = [&](auto& self, Operand o, u32 position, u32 at, u32 other) -> void {
        if (!is_value(o)) return;
        const Value& v = *value_of(c, o);
        if (v.flags & (VF_FOLDED | VF_LAZY)) {
            if (!v.var) return;
            const Fold fold = c->folds[v.var];
            self(self, fold.base, position, at, 0);
            self(self, fold.index, position, at, 0);
            return;
        }
        if (v.var) touch(v.var, position, at, other);
        else if (last_use && (v.cls == C_GPR || v.cls == C_XMM) && !(v.flags & VF_DEFERRED)) last_use[op_payload(o) - 1] = max_of(last_use[op_payload(o) - 1], at);
        // (What drops or adds the bits above a value, or takes an address for a number, may be another name for its register.)
        const Inst& made = inst_at(c, op_payload(o) - 1);
        // (Not where the wide one has a register only if the narrow one has the same, and one of its own.)
        // (`var` of a folded address is no variable.)
        const Value* of = may_be_name(made) && is_value(made.a) ? value_of(c, made.a) : nullptr;
        const bool only_for_it = of && !(of->flags & (VF_FOLDED | VF_LAZY)) && of->var && c->vars[of->var].only_wanted && of->uses == 1;
        if (may_be_name(made) && !only_for_it && !(v.flags & VF_CROSS) && an->exact) self(self, made.a, position, at, 0);
    };
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            const Inst& inst = inst_at(c, i);
            const Value& v = c->values[i];
            if (v.flags & VF_DEAD) continue;
            if (inst.op == OP_PHI) {
                const u32* x = c->extra + inst.a;
                for (u32 e = 0; e < inst.b; e++) {
                    u32 from = c->position[x[2 * e + 1]];
                    if (from == ~0u) continue;
                    const Block& source = c->blocks[x[2 * e + 1]];
                    const u32 at = source.first_inst + source.inst_count - 1;
                    if (v.var) weigh(v.var, from);  // (written at the end of each block it comes from)
                    passed = c->part_of && inst_at(c, at).op == OP_CATCHSWITCH;
                    after = inst_at(c, at).op == OP_INVOKE && reinterpret_cast<const CallWords*>(c->extra + inst_at(c, at).a)->normal == c->order[k];
                    use(use, x[2 * e], from, at, v.var);
                    passed = false;
                    after = 0;
                    // (What it comes from may choose its register first.)
                    if (an->exact && v.var && is_value(x[2 * e]) && !(value_of(c, x[2 * e])->flags & (VF_FOLDED | VF_LAZY))) {
                        an->var_uses.push(VarUse{v.var, k, b.first_inst, value_of(c, x[2 * e])->var});
                    }
                }
                if (v.var) touch(v.var, k, b.first_inst, 0);
                // (A catchswitch has no code: the funclets reached through it write what its phis are.)
                if (v.var && c->part_of && inst_at(c, b.first_inst + b.inst_count - 1).op == OP_CATCHSWITCH) c->vars[v.var].part = SEVERAL_PARTS;
                continue;
            }
            // (A folded address is not an instruction any more; what uses it counts.)
            if (v.flags & (VF_FOLDED | VF_LAZY)) continue;
            const bool value = v.var && !c->vars[v.var].is_alloca;
            const u32 first = value ? first_operand(c, inst) : 0;
            const u32 comes_from = is_value(first) && !(value_of(c, first)->flags & (VF_FOLDED | VF_LAZY)) ? value_of(c, first)->var : 0;
            if (value) touch(v.var, k, i, comes_from);
            // (A deferred compare or load is generated where it is used, in its own block.)
            const u32 at = generated_at(an, i);
            visit_uses(c, inst, [&](Operand o, UseKind) { use(use, o, k, at, value && o == first ? v.var : 0); });
        }
    }
    c->last_use = last_use;
    if (last_use && c->vars.count > 1) count_temporaries(c, last_use);
    // Live around the loops it is used in: a value made before a loop and used in it lives to the
    // loop's end; what a variable of the program holds may come from any round of any loop it is in.
    for (u32 n = 1; n < c->vars.count; n++) {
        Var* v = &c->vars[n];
        if (v->first == ~0u) v->first = v->last = 0;
        if (an->exact && !v->is_alloca) continue;
        for (bool changed = true; changed;) {
            changed = false;
            for (const Loop& loop : an->loops) {
                if (loop.first > v->last || loop.last < v->first) continue;
                if (v->is_alloca) {
                    if (loop.first < v->first) { v->first = loop.first; changed = true; }
                    if (loop.last > v->last) { v->last = loop.last; changed = true; }
                } else if (loop.first > v->first && loop.last > v->last) {
                    v->last = loop.last;
                    changed = true;
                }
            }
        }
    }
}

// Those without a register of their own have a place in the frame.
void place_vars(FnCg* c) {
    for (u32 k = 1; k < c->vars.count; k++) {
        Var* v = &c->vars[k];
        if (v->only_wanted || (v->reg != NO_REG && !v->doubled)) continue;
        if (!v->is_alloca && !v->doubled && v->inst < c->f->arg_count) continue;  // (gen_arguments finds one, when it needs any)
        v->slot = frame_alloc(c, max_of<u32>(v->size, 4), max_of<u32>(v->size, 4));
        if (!v->is_alloca) c->values[v->inst].slot = v->slot;
    }
}

// Whether operand `o` of type i1 has zeroes above it however it gets to where it is used, if the phis marked so have.
bool is_clean_flag(const FnCg* c, Operand o, u32 depth) {
    if (!is_value(o)) return op_kind(o) == OPK_IMM;
    const u32 at = op_payload(o) - 1;
    const Inst& inst = c->insts[at];
    switch (inst.op) {
        case OP_ICMP: case OP_FCMP: return true;
        case OP_AND: case OP_OR: case OP_XOR: return depth < 4 && is_clean_flag(c, inst.a, depth + 1) && is_clean_flag(c, inst.b, depth + 1);
        case OP_PHI: return (c->values[at].flags & VF_ZX) != 0;
        default: return false;
    }
}
// Phis of comparisons and of true and false.
void find_clean_flags(FnCg* c) {
    Array<u32> phis = {};
    phis.init(c->scratch);
    for (u32 b = 0; b < c->f->block_count; b++) {
        for (u32 i = c->blocks[b].first_inst; c->insts[i].op == OP_PHI; i++) {
            if (c->insts[i].type != T_I1) continue;
            phis.push(i);
            c->values[i].flags |= VF_ZX;
        }
    }
    for (bool changed = phis.count != 0; changed;) {
        changed = false;
        for (u32 i : phis) {
            if (!(c->values[i].flags & VF_ZX)) continue;
            bool clean = true;
            for (u32 k = 0; k < c->insts[i].b && clean; k++) clean = is_clean_flag(c, c->extra[c->insts[i].a + 2 * k], 0);
            if (clean) continue;
            c->values[i].flags &= static_cast<u8>(~VF_ZX);
            changed = true;
        }
    }
}

}  // namespace

// "n - 1 == 0" is asked of the difference, which that instruction answers, not as "n == 1", where the difference is made before it.
// (Not what is asked before the prologue: there is no difference yet.)
void ask_for_zero(FnCg* c) {
    constexpr u32 FAR_BACK = 8;
    auto asked_early = [&](u32 i) {
        for (u32 k = 0; k < c->early_count; k++) {
            if (c->early[k].branch.a == op_value(i + 1)) return true;
        }
        return false;
    };
    for (u32 i = c->f->arg_count; i < c->f->inst_count; i++) {
        Inst& compare = const_cast<Inst&>(c->insts[i]);
        i64 is = 0, added = 0;
        if (compare.op != OP_ICMP || (compare.sub != P_EQ && compare.sub != P_NE) || !is_value(compare.a) || is_vector(c, compare.type) || !const_int(c, compare.b, compare.type, &is) || is == 0 || asked_early(i)) continue;
        const u32 bits = type_info(c, compare.type).bits, first = max_of(c->blocks[c->block_of[i]].first_inst, i > FAR_BACK ? i - FAR_BACK : 0);
        for (u32 k = i; k-- > first;) {
            const Inst& sum = c->insts[k];
            if (sum.op != OP_ADD || sum.a != compare.a || sum.type != compare.type || !const_int(c, sum.b, sum.type, &added) || bits > 64 || (static_cast<u64>(is) + static_cast<u64>(added)) << (64 - bits)) continue;
            compare.a = op_value(k + 1);
            compare.b = op_imm(0);
            break;
        }
    }
}

// An address less a number is one subtraction, not the number's negative added.
void subtract_from_addresses(FnCg* c) {
    for (u32 i = c->f->arg_count; i < c->f->inst_count; i++) {
        Inst& sum = const_cast<Inst&>(c->insts[i]);
        if (sum.op != OP_PTRADD || sum.type != T_I64 || !is_value(sum.a) || !is_value(sum.b) || c->insts[op_payload(sum.a) - 1].op == OP_ALLOCA) continue;
        const Inst& less = c->insts[op_payload(sum.b) - 1];
        i64 zero = 1;
        if (less.op != OP_SUB || less.type != T_I64 || !const_int(c, less.a, T_I64, &zero) || zero != 0 || !is_value(less.b) || !in_one_part(c, op_payload(less.b) - 1, i)) continue;
        const Operand by = less.b;
        sum.op = OP_SUB;
        sum.b = by;
        sum.flags = 0;
    }
}

// An address and the number that it is are one value with one register.
void drop_address_casts(FnCg* c) {
    const u32 n = c->f->inst_count;
    u32 first = c->f->arg_count;
    while (first < n && without_address_cast(c, op_value(first + 1)) == op_value(first + 1)) first++;
    if (first == n) return;
    for (u32 i = c->f->arg_count; i < n; i++) {
        each_operand(c->extra, &c->insts[i], [&](Operand* slot) {
            const Operand of = without_address_cast(c, *slot);
            // (In another part of the function it would be in the frame.)
            if (of != *slot && in_one_part(c, op_payload(of) - 1, i)) *slot = of;
        });
    }
}

Operand first_operand(FnCg* c, const Inst& inst) {
    // (Lanes are chosen over those of the second.)
    if (inst.op == OP_SELECT) return c->extra[inst.b + is_vector(c, inst.type)];
    if (inst.op == OP_SHUFFLEVECTOR) return c->extra[inst.a];
    if (inst.op == OP_CALL) {
        const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
        const u32 which = called_intrinsic(c, call);
        return which && intrinsic_in_place(which) ? reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS)->value : 0;
    }
    // (Of two that may change places, not the one that is there for longer: "mask & (n + 1)".)
    const bool swaps = inst.op == OP_ADD || inst.op == OP_MUL || inst.op == OP_AND || inst.op == OP_OR || inst.op == OP_XOR || inst.op == OP_FADD || inst.op == OP_FMUL;
    if (swaps && is_vector(c, inst.type)) return is_value(inst.b) && (!is_value(inst.a) || value_of(c, inst.a)->uses != 1) && value_of(c, inst.b)->uses == 1 ? inst.b : inst.a;
    if (swaps && is_value(inst.a) && is_value(inst.b) && !is_vector(c, inst.type)) {
        const Value& x = *value_of(c, inst.a);
        const Value& y = *value_of(c, inst.b);
        if ((x.flags & VF_CROSS) && c->insts[op_payload(inst.a) - 1].op != OP_PHI && y.uses == 1 && !(y.flags & (VF_CROSS | VF_DEFERRED))) return inst.b;
    }
    if (inst.op == OP_PTRADD || inst.op == OP_FREEZE || (inst.op >= OP_ADD && inst.op <= OP_BITCAST) || ((inst.op == OP_ICMP || inst.op == OP_FCMP) && is_vector(c, inst.type))) return inst.a;
    return 0;
}

bool made_in_place(FnCg* c, const Inst& inst) {
    if (is_vector(c, inst.type) && type_info(c, inst.type).cls != C_XMM) return false;
    // (Of two vectors either may be written over.)
    if (inst.op == OP_SHUFFLEVECTOR) return !is_value(c->extra[inst.a + 1]) && type_info(c, c->extra[inst.a + 2]).cls == C_XMM;
    if (inst.op == OP_TRUNC) return type_info(c, inst.type).cls == C_GPR && type_info(c, inst.b).cls == C_GPR;
    if (inst.op < OP_ADD || inst.op > OP_FDIV) return is_vector(c, inst.type) && (inst.op == OP_SELECT || inst.op == OP_ICMP || inst.op == OP_FCMP || inst.op == OP_SEXT || inst.op == OP_CALL);
    return inst.op < OP_UDIV || inst.op > OP_SREM;
}

void analyze(FnCg* c) {
    Analysis an = {};
    an.c = c;
    u32 n = c->f->inst_count;
    c->values = push_array_zero<Value>(c->scratch, n);
    c->block_of = push_array<u32>(c->scratch, n);
    an.address_uses = push_array_zero<u32>(c->scratch, n);
    an.only_user = push_array_zero<u32>(c->scratch, n);
    an.lane_uses = push_array_zero<u32>(c->scratch, n);
    an.index_depth = push_array_zero<u8>(c->scratch, n);
    an.under_index = push_array_zero<u8>(c->scratch, n);
    an.access_type = push_array_zero<u32>(c->scratch, n);
    c->folds.init(c->scratch);
    c->folds.push(Fold{});
    c->vars.init(c->scratch);
    c->vars.push(Var{});
    c->overaligned.init(c->scratch);
    c->loop_consts.init(c->scratch);
    for (u32 i = 0; i < c->f->arg_count; i++) c->block_of[i] = 0;
    for (u32 b = 0; b < c->f->block_count; b++) {
        for (u32 k = 0; k < c->blocks[b].inst_count; k++) c->block_of[c->blocks[b].first_inst + k] = b;
    }
    for (u32 i = 0; i < n; i++) {
        Value* v = &c->values[i];
        const TyInfo& ti = type_info(c, inst_result_type(c->m, c->f, &c->insts[i]));
        v->cls = ti.cls;
        v->size = ti.size;
        v->reg = NO_REG;
        v->slot = NO_SLOT;
    }
    return_address_of_result(c);
    find_clean_flags(c);
    drop_names(c);
    find_half_products(c);
    ask_for_zero(c);
    order_blocks(c);
    find_loops(&an);
    if (c->f->personality) find_parts(c);
    if (c->failed) return;
    if (c->f->personality) drop_address_casts(c);
    subtract_from_addresses(c);
    drop_widening(c);
    widen_loads(c);
    drop_shift_masks(c);
    if (c->parts.count) separate_parts(&an);
    find_loop_depths(&an);
    guess_runs(c);
    count_uses(&an);
    fold_addresses(&an);
    place_allocas(&an);
    if (c->failed) return;
    lazy_addresses(&an);
    find_live_ranges(&an);
    if (c->vars.count > 1 && !c->returns_twice) choose_registers(c, Slice<const VarUse>{an.var_uses.data, an.var_uses.count}, an.exact, Slice<const Loop>{an.loops.data, an.loops.count});
    place_vars(c);
    find_passed(c);
}

}  // namespace uc::be
