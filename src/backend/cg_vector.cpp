// Vectors: arithmetic, compares, selects and the intrinsics that work on each lane. Casts are in
// cg_vector_cast.cpp; shuffles, inserts and extracts in cg_shuffle.cpp.
//
// A vector of 16 bytes with whole elements is in an xmm register, and so is a mask, what a compare
// gives: each i1 fills its share of the register with ones or zeros, as the SSE compares write it.
// Any other vector is in the frame, its elements one after another. Its operations are done on 16
// bytes at a time, a chunk; the frame gives every vector whole chunks, so the end of a short one can
// be read and written like the rest.
//
// SSE2 is always there. What later processors added is used in functions whose target features say
// so. Where no instructions will do, each element is done on its own (cg_lane.cpp).
#include "backend/cg.h"

#include <bit>
#include <utility>

namespace uc::be {

// ---- lanes and operands ---------------------------------------------------------------------------

VecInfo lanes_of(FnCg* c, TypeId t) {
    VecInfo v = vec_info(c, t);
    if (is_mask(type_info(c, t))) v.bits = 8 * v.stride;
    return v;
}

bool has_sse_lanes(const VecInfo& v) {
    if (v.kind != TY_INT && v.kind != TY_PTR && v.kind != TY_FLOAT && v.kind != TY_DOUBLE) return false;
    return v.bits == 8 || v.bits == 16 || v.bits == 32 || v.bits == 64;
}

XmmOrMem use_xmm_or_mem(FnCg* c, Operand o, TypeId t) {
    if (!is_value(o)) {
        // (Zero is made faster than it is read.)
        const u8 kind = op_kind(o) == OPK_CONST ? c->m->consts[op_payload(o)].kind : u8{CK_ZERO};
        if (const Reg zero = kind == CK_ZERO ? kept_zero(c) : NO_REG; zero != NO_REG) return XmmOrMem{{}, zero};
        if (kind == CK_ZERO || kind == CK_UNDEF || kind == CK_POISON) return XmmOrMem{{}, use_reg(c, o, t)};
        const Mem m = const_mem(c, o, t);
        return m.kind == MEM_REF && ref_kind(m.ref) == REF_POOL ? pool_value(c, ref_payload(m.ref)) : XmmOrMem{m, NO_REG};
    }
    // (Where every register has a value, bringing this one back would put another in memory.)
    const Value* v = value_of(c, o);
    if (v->reg == NO_REG && (v->uses == 1 || !has_free_xmm(c)) && (v->flags & VF_IN_MEM) && v->slot != NO_SLOT && home_reg(c, v) == NO_REG && (v->size < 16 || !is_loaded_unaligned(c, v->slot))) return XmmOrMem{frame_mem(c, v->slot), NO_REG};
    return XmmOrMem{{}, use_reg(c, o, t)};
}

void x_ro(FnCg* c, Enc op, Reg to, const XmmOrMem& y) {
    if (y.reg == NO_REG) x_rm(&c->a, op, to, y.m);
    else x_rr(&c->a, op, to, y.reg);
}

XmmOrMem pool_value(FnCg* c, u32 entry) {
    for (u32 k = c->loop_const; k < c->loop_const_end; k++) {
        if (c->loop_consts[k].pool == entry) return XmmOrMem{{}, c->loop_consts[k].reg};
    }
    return XmmOrMem{pool_mem(entry), NO_REG};
}

Reg kept_zero(const FnCg* c) {
    for (u32 k = c->loop_const; k < c->loop_const_end; k++) {
        if (c->loop_consts[k].pool == POOL_ZERO) return c->loop_consts[k].reg;
    }
    return NO_REG;
}

XmmOrMem splat(FnCg* c, u64 bits) { return pool_value(c, pool_splat(c, bits)); }

void move_x(FnCg* c, Reg to, Reg from) {
    if (to != from) x_rr(&c->a, X_MOVAPS, to, from);
}

void ones(FnCg* c, Reg r) { x_rr(&c->a, X_PCMPEQD, r, r); }

void sse_three(FnCg* c, Enc op, Reg to, Reg x, Reg y, i32 imm) {
    Reg in = to;
    if (to == y && to != x) in = XSCRATCH;
    move_x(c, in, x);
    if (imm < 0) x_rr(&c->a, op, in, y);
    else x_rri(&c->a, op, in, y, static_cast<u8>(imm));
    move_x(c, to, in);
}

// Whether vectors of type `t` are 8 bytes, stored so: 16 read right after would wait for the store.
bool is_half(FnCg* c, TypeId t) {
    const TyInfo ti = type_info(c, t);
    if (ti.cls != C_MEM || ti.kind != TY_VECTOR || ti.cell != 16 || is_mask(ti)) return false;
    const VecInfo v = lanes_of(c, t);
    return has_sse_lanes(v) && v.count * v.stride == 8;
}

void load_chunk(FnCg* c, Reg to, Operand o, TypeId t, u32 at) {
    if (type_info(c, t).cls == C_XMM) load_to(c, to, o, t);
    else x_load(&c->a, is_half(c, t) ? 8 : 16, to, mem_plus(use_mem(c, o, t), static_cast<i32>(at)));
}

namespace {

constexpr u64 repeat(u64 value, u32 bits) {
    for (; bits < 64; bits *= 2) value |= value << bits;
    return value;
}
constexpr u64 sign_bits(u32 bits) { return repeat(u64{1} << (bits - 1), bits); }

u32 lane_log2(const VecInfo& v) { return static_cast<u32>(std::countr_zero(v.bits)) - 3; }

// This use is the operand's last, and it is in a register that is then free.
bool ends_in_register(FnCg* c, Operand o) {
    if (!is_value(o)) return false;
    const Value* v = value_of(c, o);
    return v->uses == 1 && v->reg != NO_REG;
}

}  // namespace

// Result `i` = x op y, all in registers but y, which may be in memory.
void gen_two(FnCg* c, u32 i, Enc op, Operand x, Operand y, TypeId t, bool commutes, i32 imm) {
    if (commutes && is_memory(c, x)) std::swap(x, y);
    if (x != y && is_memory(c, y)) {
        // (A vector is aligned, or it would have been loaded.)
        const Reg first = use_reg(c, x, t);
        const Mem m = use_loaded(c, y);
        consume(c, x);
        consume(c, y);
        const Reg to = def_reg(c, i, first);
        move_x(c, to, first);
        if (imm < 0) x_rm(&c->a, op, to, m);
        else x_rmi(&c->a, op, to, m, static_cast<u8>(imm));
        def_done(c, i);
        return;
    }
    if (commutes && ((ends_in_register(c, y) && !ends_in_register(c, x)) || (!is_value(x) && is_value(y)))) {
        Operand was = x;
        x = y;
        y = was;
    }
    Reg first = use_reg(c, x, t);
    XmmOrMem second = x == y ? XmmOrMem{{}, first} : use_xmm_or_mem(c, y, t);
    consume(c, x);
    consume(c, y);
    Reg to = def_reg(c, i, first);
    if (commutes && to == second.reg) std::swap(first, second.reg);
    if (second.reg == NO_REG) {
        move_x(c, to, first);
        if (imm < 0) x_rm(&c->a, op, to, second.m);
        else x_rmi(&c->a, op, to, second.m, static_cast<u8>(imm));
    } else {
        sse_three(c, op, to, first, second.reg, imm);
    }
    def_done(c, i);
}

namespace {

// The one instruction for x op y on such lanes, or 0.
Enc one_sse(const FnCg* c, u32 op, const VecInfo& v, bool* commutes) {
    const u32 k = lane_log2(v);
    const bool sse41 = has_feature(c, FA_SSE41);
    const Enc wide = v.kind == TY_DOUBLE ? E_66 : 0;
    *commutes = true;
    auto pick = [&](Enc b, Enc w, Enc d, Enc q) { return k == 0 ? b : k == 1 ? w : k == 2 ? d : q; };
    switch (op) {
        case OP_ADD: return pick(X_PADDB, X_PADDW, X_PADDD, X_PADDQ);
        case OP_SUB: *commutes = false; return pick(X_PSUBB, X_PSUBW, X_PSUBD, X_PSUBQ);
        case OP_MUL: return pick(0, X_PMULLW, sse41 ? X_PMULLD : 0, 0);
        case OP_AND: return X_PAND;
        case OP_OR: return X_POR;
        case OP_XOR: return X_PXOR;
        case OP_FADD: return X_ADDPS | wide;
        case OP_FSUB: *commutes = false; return X_SUBPS | wide;
        case OP_FMUL: return X_MULPS | wide;
        case OP_FDIV: *commutes = false; return X_DIVPS | wide;
        case LN_SMAX: return pick(sse41 ? X_PMAXSB : 0, X_PMAXSW, sse41 ? X_PMAXSD : 0, 0);
        case LN_SMIN: return pick(sse41 ? X_PMINSB : 0, X_PMINSW, sse41 ? X_PMINSD : 0, 0);
        case LN_UMAX: return pick(X_PMAXUB, sse41 ? X_PMAXUW : 0, sse41 ? X_PMAXUD : 0, 0);
        case LN_UMIN: return pick(X_PMINUB, sse41 ? X_PMINUW : 0, sse41 ? X_PMINUD : 0, 0);
        case LN_UADD_SAT: return pick(X_PADDUSB, X_PADDUSW, 0, 0);
        case LN_SADD_SAT: return pick(X_PADDSB, X_PADDSW, 0, 0);
        case LN_USUB_SAT: *commutes = false; return pick(X_PSUBUSB, X_PSUBUSW, 0, 0);
        case LN_SSUB_SAT: *commutes = false; return pick(X_PSUBSB, X_PSUBSW, 0, 0);
        default: return 0;
    }
}

// Whether a vector, by its type one of integers, comes from instructions for floating-point numbers. Many processors take a cycle
// more to give it to one for integers.
bool has_floats(FnCg* c, Operand o, u32 depth) {
    if (!is_value(o)) return false;
    const Inst& inst = c->insts[op_payload(o) - 1];
    const Type& t = c->m->types[inst.type];
    if (t.kind == TY_VECTOR && (t.elem == T_FLOAT || t.elem == T_DOUBLE)) return true;
    switch (inst.op) {
        case OP_FCMP: return true;
        case OP_BITCAST: case OP_SEXT: return depth && has_floats(c, inst.a, depth - 1);
        case OP_AND: case OP_OR: case OP_XOR: return depth && (has_floats(c, inst.a, depth - 1) || has_floats(c, inst.b, depth - 1));
        default: return false;
    }
}
constexpr u32 FLOATS_DEPTH = 4;

// `to` = mask ? to : other. Changes `mask`.
void keep_where(FnCg* c, Reg to, Reg mask, Reg other) {
    x_rr(&c->a, X_PAND, to, mask);
    x_rr(&c->a, X_PANDN, mask, other);
    x_rr(&c->a, X_POR, to, mask);
}

}  // namespace

u8 sse_rounding(u32 op) {
    switch (op) {
        case LN_ROUNDEVEN: return 8;
        case LN_FLOOR: return 9;
        case LN_CEIL: return 10;
        case LN_TRUNC: return 11;
        case LN_RINT: return 4;
        case LN_NEARBYINT: return 12;
        default: return 0;
    }
}

// ---- operations on lanes --------------------------------------------------------------------------

bool sse_lanes(FnCg* c, u32 op, const VecInfo& v, Reg to, Reg y, Reg z, Reg spare) {
    Asm* a = &c->a;
    const bool ask = to == NO_REG;
    const u32 k = lane_log2(v);
    const Enc wide = v.kind == TY_DOUBLE ? E_66 : 0;
    const bool sse41 = has_feature(c, FA_SSE41);
    bool commutes = false;
    if (Enc one = one_sse(c, op, v, &commutes)) {
        if (!ask) x_rr(a, one, to, y);
        return true;
    }
    switch (op) {
        case OP_MUL:
            if (v.bits == 8) {
                // The odd bytes at the top of 16 bits, the even ones at the bottom.
                if (ask) return true;
                x_rr(a, X_MOVAPS, spare, to);
                x_rr(a, X_MOVAPS, XSCRATCH, y);
                x_vshift(a, VS_PSRLW, spare, 8);
                x_vshift(a, VS_PSRLW, XSCRATCH, 8);
                x_rr(a, X_PMULLW, spare, XSCRATCH);
                x_vshift(a, VS_PSLLW, spare, 8);
                x_rr(a, X_PMULLW, to, y);
                x_ro(c, X_PAND, to, splat(c, 0x00FF00FF00FF00FF));
                x_rr(a, X_POR, to, spare);
                return true;
            }
            if (v.bits == 32) {
                // Elements 0 and 2, then 1 and 3, each to 64 bits, of which the low halves are put together.
                if (ask) return true;
                x_rri(a, X_PSHUFD, spare, to, 0xF5);
                x_rri(a, X_PSHUFD, XSCRATCH, y, 0xF5);
                x_rr(a, X_PMULUDQ, spare, XSCRATCH);
                x_rr(a, X_PMULUDQ, to, y);
                x_rri(a, X_PSHUFD, to, to, 0x08);
                x_rri(a, X_PSHUFD, spare, spare, 0x08);
                x_rr(a, X_PUNPCKLDQ, to, spare);
                return true;
            }
            if (v.bits != 64) return false;
            if (ask) return true;
            x_rr(a, X_MOVAPS, XSCRATCH, to);
            x_vshift(a, VS_PSRLQ, XSCRATCH, 32);
            x_rr(a, X_PMULUDQ, XSCRATCH, y);
            x_rr(a, X_MOVAPS, spare, y);
            x_vshift(a, VS_PSRLQ, spare, 32);
            x_rr(a, X_PMULUDQ, spare, to);
            x_rr(a, X_PADDQ, spare, XSCRATCH);
            x_vshift(a, VS_PSLLQ, spare, 32);
            x_rr(a, X_PMULUDQ, to, y);
            x_rr(a, X_PADDQ, to, spare);
            return true;
        case LN_SMAX: case LN_SMIN: case LN_UMAX: case LN_UMIN: {
            if (v.bits == 64) return false;
            if (ask) return true;
            const bool sign = op == LN_SMAX || op == LN_SMIN, most = op == LN_SMAX || op == LN_UMAX;
            if (v.bits == 16) {  // (unsigned: SSE2 has the signed ones)
                x_rr(a, X_MOVAPS, spare, to);
                x_rr(a, X_PSUBUSW, spare, y);
                if (most) {
                    x_rr(a, X_PADDUSW, spare, y);
                    x_rr(a, X_MOVAPS, to, spare);
                } else {
                    x_rr(a, X_PSUBW, to, spare);
                }
                return true;
            }
            // spare = the one that must be more > the other
            x_rr(a, X_MOVAPS, spare, most ? to : y);
            Reg other = most ? y : to;
            if (!sign) {
                x_ro(c, X_PXOR, spare, splat(c, sign_bits(v.bits)));
                x_rr(a, X_MOVAPS, XSCRATCH, other);
                x_ro(c, X_PXOR, XSCRATCH, splat(c, sign_bits(v.bits)));
                other = XSCRATCH;
            }
            x_rr(a, v.bits == 8 ? X_PCMPGTB : X_PCMPGTD, spare, other);
            keep_where(c, to, spare, y);
            return true;
        }
        case LN_USUB_SAT: case LN_UADD_SAT:
            if (v.bits != 32 || !sse41) return false;
            if (ask) return true;
            if (op == LN_USUB_SAT) {
                x_rr(a, X_PMAXUD, to, y);
                x_rr(a, X_PSUBD, to, y);
            } else {
                ones(c, spare);
                x_rr(a, X_PXOR, spare, y);
                x_rr(a, X_PMINUD, to, spare);
                x_rr(a, X_PADDD, to, y);
            }
            return true;
        case LN_ABS: {
            static constexpr Enc absolute[] = {X_PABSB, X_PABSW, X_PABSD}, subtract[] = {X_PSUBB, X_PSUBW, X_PSUBD, X_PSUBQ};
            if (k == 3 && !ask) {
                x_rri(a, X_PSHUFD, spare, to, 0xF5);
                x_vshift(a, VS_PSRAD, spare, 31);
            }
            if (ask) return true;
            if (k < 3 && has_feature(c, FA_SSSE3)) {
                x_rr(a, absolute[k], to, to);
                return true;
            }
            if (k == 0) {
                x_rr(a, X_PXOR, spare, spare);
                x_rr(a, X_PCMPGTB, spare, to);
            } else if (k < 3) {
                x_rr(a, X_MOVAPS, spare, to);
                x_vshift(a, k == 1 ? VS_PSRAW : VS_PSRAD, spare, static_cast<u8>(v.bits - 1));
            }
            x_rr(a, X_PXOR, to, spare);
            x_rr(a, subtract[k], to, spare);
            return true;
        }
        case OP_FNEG:
            if (!ask) x_ro(c, X_XORPS, to, splat(c, sign_bits(v.bits)));
            return true;
        case LN_FABS:
            if (!ask) x_ro(c, X_ANDPS, to, splat(c, ~sign_bits(v.bits)));
            return true;
        case LN_COPYSIGN:
            if (ask) return true;
            x_rr(a, X_MOVAPS, spare, y);
            x_ro(c, X_ANDPS, spare, splat(c, sign_bits(v.bits)));
            x_ro(c, X_ANDPS, to, splat(c, ~sign_bits(v.bits)));
            x_rr(a, X_ORPS, to, spare);
            return true;
        case LN_SQRT:
            if (!ask) x_rr(a, X_SQRTPS | wide, to, to);
            return true;
        case LN_FMULADD:
            if (ask) return true;
            x_rr(a, X_MULPS | wide, to, y);
            x_rr(a, X_ADDPS | wide, to, z);
            return true;
        case LN_FLOOR: case LN_CEIL: case LN_TRUNC: case LN_RINT: case LN_NEARBYINT: case LN_ROUNDEVEN:
            if (!sse41) return false;
            if (!ask) x_rri(a, v.bits == 64 ? X_ROUNDPD : X_ROUNDPS, to, to, sse_rounding(op));
            return true;
        case LN_MAXNUM: case LN_MINNUM:
            // The instruction gives its second operand, x, when either is a NaN; when x is one, y is the answer.
            if (ask) return true;
            x_rr(a, X_MOVAPS, spare, y);
            x_rr(a, (op == LN_MAXNUM ? X_MAXPS : X_MINPS) | wide, spare, to);
            x_rri(a, X_CMPPS | wide, to, to, 3);
            x_rr(a, X_MOVAPS, XSCRATCH, to);
            x_rr(a, X_ANDPS, to, y);
            x_rr(a, X_ANDNPS, XSCRATCH, spare);
            x_rr(a, X_ORPS, to, XSCRATCH);
            return true;
        default: return false;
    }
}

bool gen_sse_lanes(FnCg* c, u32 i, u32 op, const Operand* operands, TypeId t, u32 count) {
    const VecInfo v = lanes_of(c, t);
    if (!has_sse_lanes(v) || !sse_lanes(c, op, v, NO_REG, NO_REG, NO_REG, NO_REG)) return false;
    const bool in_reg = c->values[i].cls == C_XMM;
    bool commutes = false;
    if (Enc one = one_sse(c, op, v, &commutes); one && in_reg) {
        if ((op == OP_AND || op == OP_OR || op == OP_XOR) && (has_floats(c, operands[0], FLOATS_DEPTH) || has_floats(c, operands[1], FLOATS_DEPTH))) one = op == OP_AND ? X_ANDPS : op == OP_OR ? X_ORPS : X_XORPS;
        gen_two(c, i, one, operands[0], operands[1], t, commutes);
        return true;
    }
    if (in_reg) {
        Reg r[3] = {NO_REG, NO_REG, NO_REG};
        for (u32 n = 0; n < count; n++) r[n] = use_reg(c, operands[n], t);
        Reg spare = take_x(c);
        for (u32 n = 0; n < count; n++) consume(c, operands[n]);
        // (x's register is written before the others are done with.)
        const Reg home = home_reg(c, &c->values[i]);
        if (op == OP_MUL && home == r[1]) std::swap(r[0], r[1]);
        const bool again = count > 1 && (r[0] == r[1] || r[0] == r[2] || (home != NO_REG && (home == r[1] || home == r[2])));
        Reg to = again ? take_x(c) : def_reg(c, i, r[0]);
        // (Those that read one register and write another need no copy.)
        const bool rounds = op >= LN_FP && sse_rounding(op) && has_feature(c, FA_SSE41);
        if (op == LN_SQRT) {
            x_rr(&c->a, X_SQRTPS | (v.kind == TY_DOUBLE ? E_66 : 0), to, r[0]);
        } else if (rounds) {
            x_rri(&c->a, v.bits == 64 ? X_ROUNDPD : X_ROUNDPS, to, r[0], sse_rounding(op));
        } else {
            move_x(c, to, r[0]);
            sse_lanes(c, op, v, to, r[1], r[2], spare);
        }
        if (again) def_from(c, i, to);
        else def_done(c, i);
        return true;
    }
    Mem in[3] = {};
    Reg r[3] = {NO_REG, NO_REG, NO_REG};
    for (u32 n = 0; n < count; n++) {
        in[n] = use_mem(c, operands[n], t);
        r[n] = take_x(c);
    }
    Reg spare = take_x(c);
    Mem out = def_mem(c, i);
    for (u32 at = 0; at < 16 * chunks_of(c, t); at += 16) {
        for (u32 n = 0; n < count; n++) x_load(&c->a, 16, r[n], mem_plus(in[n], static_cast<i32>(at)));
        sse_lanes(c, op, v, r[0], r[1], r[2], spare);
        x_store(&c->a, 16, mem_plus(out, static_cast<i32>(at)), r[0]);
    }
    for (u32 n = 0; n < count; n++) consume(c, operands[n]);
    return true;
}

bool gen_sse_reduce(FnCg* c, u32 i, u32 op, Operand o, TypeId t, bool ordered, Operand start) {
    Asm* a = &c->a;
    const VecInfo v = lanes_of(c, t);
    const TyInfo ti = type_info(c, t);
    if (!has_sse_lanes(v) || is_mask(ti)) return false;
    const Enc one = v.kind == TY_DOUBLE ? E_F2 : E_F3;
    if (ordered) {
        // One after another, from `start`.
        if (v.kind != TY_FLOAT && v.kind != TY_DOUBLE) return false;
        Reg sum = take_x(c), part = take_x(c);
        load_to(c, sum, start, v.elem);
        for (u32 lane = 0; lane < v.count; lane++) {
            const u32 within = lane % (128 / v.bits);
            if (within == 0) load_chunk(c, part, o, t, lane * v.stride);
            const Reg from = within ? XSCRATCH : part;
            if (within) x_rri(a, X_PSHUFD, XSCRATCH, part, static_cast<u8>(v.bits == 64 ? 0xEE : within * 0x55));
            x_rr(a, (op == OP_FADD ? X_ADDPS : X_MULPS) | one, sum, from);
        }
        consume(c, start);
        consume(c, o);
        def_from(c, i, sum);
        return true;
    }
    if (v.kind == TY_FLOAT || v.kind == TY_DOUBLE || !std::has_single_bit(v.count) || !sse_lanes(c, op, v, NO_REG, NO_REG, NO_REG, NO_REG)) return false;
    Reg sum = take_x(c), part = take_x(c), spare = take_x(c);
    load_chunk(c, sum, o, t, 0);
    for (u32 at = 16; at < 16 * chunks_of(c, t); at += 16) {
        load_chunk(c, part, o, t, at);
        sse_lanes(c, op, v, sum, part, NO_REG, spare);
    }
    consume(c, o);
    // The upper half of what is left with the lower, until one is.
    for (u32 left = min_of(v.count * v.stride, 16u) / 2; left >= v.stride; left /= 2) {
        if (left == 8) {
            x_rri(a, X_PSHUFD, part, sum, 0xEE);
        } else if (left == 4) {
            x_rri(a, X_PSHUFD, part, sum, 0x55);
        } else {
            x_rr(a, X_MOVAPS, part, sum);
            x_vshift(a, VS_PSRLD, part, static_cast<u8>(8 * left));
        }
        sse_lanes(c, op, v, sum, part, NO_REG, spare);
    }
    Reg to = def_reg(c, i);
    x_rr(a, v.bits == 64 ? X_MOVD_FROM_XMM | E_W : X_MOVD_FROM_XMM, sum, to);
    def_done(c, i, v.bits == 32 ? VF_ZX : u8{0});
    return true;
}

// ---- binary operations ----------------------------------------------------------------------------

bool same_constant(FnCg* c, Operand o, TypeId elem, u32 count, i64* out) {
    if (op_kind(o) != OPK_CONST) return false;
    const Const k = c->m->consts[op_payload(o)];
    if (k.kind == CK_ZERO) {
        *out = 0;
        return true;
    }
    if (k.kind != CK_AGG) return false;
    const Operand* elems = c->m->const_elems.data + k.bits;
    if (!const_int(c, elems[0], elem, out)) return false;
    for (u32 n = 1; n < count; n++) {
        i64 v = 0;
        if (!const_int(c, elems[n], elem, &v) || v != *out) return false;
    }
    return true;
}

namespace {

// `r` shifted by the same constant in every lane.
void shift_lanes(FnCg* c, u32 op, const VecInfo& v, Reg r, Reg spare, u8 by) {
    Asm* a = &c->a;
    static constexpr VShift left[] = {VS_PSLLW, VS_PSLLW, VS_PSLLD, VS_PSLLQ}, right[] = {VS_PSRLW, VS_PSRLW, VS_PSRLD, VS_PSRLQ}, sign[] = {VS_PSRAW, VS_PSRAW, VS_PSRAD};
    const u32 k = lane_log2(v);
    if (by == 0) return;
    if (k == 3 && op == OP_ASHR) {
        // The low halves from a shift of 64 bits, the high ones from one of 32.
        x_rr(a, X_MOVAPS, spare, r);
        x_vshift(a, VS_PSRAD, spare, static_cast<u8>(min_of<u32>(by, 31)));
        if (by >= 32) {
            x_rr(a, X_MOVAPS, XSCRATCH, r);
            x_vshift(a, VS_PSRAD, XSCRATCH, static_cast<u8>(by - 32));
            x_rri(a, X_PSHUFD, r, XSCRATCH, 0x0D);
        } else {
            x_vshift(a, VS_PSRLQ, r, by);
            x_rri(a, X_PSHUFD, r, r, 0x08);
        }
        x_rri(a, X_PSHUFD, spare, spare, 0x0D);
        x_rr(a, X_PUNPCKLDQ, r, spare);
        return;
    }
    if (k != 0) {
        x_vshift(a, op == OP_SHL ? left[k] : op == OP_LSHR ? right[k] : sign[k], r, by);
        return;
    }
    // Bytes: as 16 bits, without what came from the neighbour.
    x_vshift(a, op == OP_SHL ? VS_PSLLW : VS_PSRLW, r, by);
    x_ro(c, X_PAND, r, splat(c, repeat(op == OP_SHL ? (0xFFu << by) & 0xFF : 0xFFu >> by, 8)));
    if (op == OP_ASHR) {
        const XmmOrMem top = splat(c, repeat(0x80u >> by, 8));
        x_ro(c, X_PXOR, r, top);
        x_ro(c, X_PSUBB, r, top);
    }
}

}  // namespace

void gen_vector_binary(FnCg* c, u32 i, const Inst& inst) {
    const VecInfo v = lanes_of(c, inst.type);
    const Operand operands[] = {inst.a, inst.b};
    const bool mask = is_mask(type_info(c, inst.type));
    // (Numbers of one bit: a sum is their xor, a product their and.)
    const u32 op = !mask ? inst.op : inst.op == OP_ADD || inst.op == OP_SUB ? u32{OP_XOR} : inst.op == OP_MUL ? u32{OP_AND} : inst.op;
    i64 by = 0;
    const bool shift = op == OP_SHL || op == OP_LSHR || op == OP_ASHR;
    if (shift && !mask && has_sse_lanes(v) && same_constant(c, inst.b, v.elem, v.count, &by) && by >= 0 && by < static_cast<i64>(v.bits)) {
        Reg spare = v.bits == 64 && op == OP_ASHR ? take_x(c) : NO_REG;
        if (c->values[i].cls == C_XMM) {
            Reg x = use_reg(c, inst.a, inst.type);
            consume(c, inst.a);
            Reg to = def_reg(c, i, x);
            move_x(c, to, x);
            shift_lanes(c, op, v, to, spare, static_cast<u8>(by));
            def_done(c, i);
            return;
        }
        Reg r = take_x(c);
        Mem from = use_mem(c, inst.a, inst.type), to = def_mem(c, i);
        for (u32 at = 0; at < 16 * chunks_of(c, inst.type); at += 16) {
            x_load(&c->a, 16, r, mem_plus(from, static_cast<i32>(at)));
            shift_lanes(c, op, v, r, spare, static_cast<u8>(by));
            x_store(&c->a, 16, mem_plus(to, static_cast<i32>(at)), r);
        }
        consume(c, inst.a);
        return;
    }
    if (gen_sse_lanes(c, i, op, operands, inst.type, 2)) return;
    const TypeId types[] = {inst.type, inst.type};
    gen_lanes(c, i, inst.op, 0, operands, types, 2);
}

void gen_vector_fneg(FnCg* c, u32 i, const Inst& inst) {
    if (gen_sse_lanes(c, i, OP_FNEG, &inst.a, inst.type, 1)) return;
    gen_lanes(c, i, OP_FNEG, 0, &inst.a, &inst.type, 1);
}

// ---- compares -------------------------------------------------------------------------------------

namespace {

// A compare that is one instruction: with y and x exchanged when `swap`, and `imm` when it takes a byte.
struct OneCompare {
    Enc op;
    i32 imm;
    bool swap;
};
OneCompare one_compare(const FnCg* c, u32 predicate, const VecInfo& v) {
    static constexpr Enc equal[] = {X_PCMPEQB, X_PCMPEQW, X_PCMPEQD, X_PCMPEQQ}, greater[] = {X_PCMPGTB, X_PCMPGTW, X_PCMPGTD, X_PCMPGTQ};
    const u32 k = lane_log2(v);
    const Enc fp = v.kind == TY_DOUBLE ? X_CMPPS | E_66 : X_CMPPS;
    switch (predicate) {
        case P_EQ: return {k < 3 || has_feature(c, FA_SSE41) ? equal[k] : 0, -1, false};
        case P_SGT: case P_SLT: return {k < 3 || has_feature(c, FA_SSE42) ? greater[k] : 0, -1, predicate == P_SLT};
        case P_OEQ: return {fp, 0, false};
        case P_OLT: case P_OGT: return {fp, 1, predicate == P_OGT};
        case P_OLE: case P_OGE: return {fp, 2, predicate == P_OGE};
        case P_UNO: return {fp, 3, false};
        case P_UNE: return {fp, 4, false};
        // (Not less is more, equal or neither.)
        case P_FUGE: case P_FULE: return {fp, 5, predicate == P_FULE};
        case P_FUGT: case P_FULT: return {fp, 6, predicate == P_FULT};
        case P_ORD: return {fp, 7, false};
        default: return {};
    }
}

// `to` = to > y, in lanes of 64 bits, for a processor that only compares 32. Changes `spare` and XSCRATCH.
void greater64(FnCg* c, Reg to, Reg y, Reg spare, bool sign) {
    Asm* a = &c->a;
    const XmmOrMem bias = splat(c, sign ? 0x0000000080000000 : 0x8000000080000000);
    x_rr(a, X_MOVAPS, XSCRATCH, y);
    x_ro(c, X_PXOR, XSCRATCH, bias);
    x_ro(c, X_PXOR, to, bias);
    x_rr(a, X_MOVAPS, spare, to);
    x_rr(a, X_PCMPGTD, spare, XSCRATCH);
    x_rr(a, X_PCMPEQD, to, XSCRATCH);
    // The high halves decide; when they are equal, the low ones.
    x_rri(a, X_PSHUFD, to, to, 0xF5);
    x_rri(a, X_PSHUFD, XSCRATCH, spare, 0xA0);
    x_rr(a, X_PAND, to, XSCRATCH);
    x_rri(a, X_PSHUFD, spare, spare, 0xF5);
    x_rr(a, X_POR, to, spare);
}

// `to` = to <predicate> y, each lane all ones or zeros. Changes `spare` and XSCRATCH.
void compare_lanes(FnCg* c, u32 predicate, const VecInfo& v, Reg to, Reg y, Reg spare) {
    Asm* a = &c->a;
    const Enc fp = v.kind == TY_DOUBLE ? X_CMPPS | E_66 : X_CMPPS;
    if (const OneCompare one = one_compare(c, predicate, v); one.op) {
        sse_three(c, one.op, to, one.swap ? y : to, one.swap ? to : y, one.imm);
        return;
    }
    const auto invert = [&]() {
        ones(c, XSCRATCH);
        x_rr(a, X_PXOR, to, XSCRATCH);
    };
    switch (predicate) {
        case P_FALSE: x_rr(a, X_XORPS, to, to); return;
        case P_TRUE: ones(c, to); return;
        case P_ONE: case P_UEQ:
            // Ordered and different; or equal or unordered.
            x_rr(a, X_MOVAPS, spare, to);
            x_rri(a, fp, spare, y, predicate == P_ONE ? 7 : 3);
            x_rri(a, fp, to, y, predicate == P_ONE ? 4 : 0);
            x_rr(a, predicate == P_ONE ? X_ANDPS : X_ORPS, to, spare);
            return;
        case P_EQ:  // (64 bits: both halves)
            x_rr(a, X_PCMPEQD, to, y);
            x_rri(a, X_PSHUFD, spare, to, 0xB1);
            x_rr(a, X_PAND, to, spare);
            return;
        case P_NE:
            compare_lanes(c, P_EQ, v, to, y, spare);
            invert();
            return;
        case P_SGE: case P_SLE:
            compare_lanes(c, predicate == P_SGE ? P_SLT : P_SGT, v, to, y, spare);
            invert();
            return;
        default: break;
    }
    const bool sign = predicate == P_SGT || predicate == P_SLT;
    if (v.bits == 64 && !has_feature(c, FA_SSE42)) {
        const bool exchange = predicate == P_SLT || predicate == P_ULT || predicate == P_UGE;
        const bool opposite = predicate == P_UGE || predicate == P_ULE;
        Reg other = y;
        if (exchange) {
            x_rr(a, X_MOVAPS, XSCRATCH, to);
            x_rr(a, X_MOVAPS, to, y);
            other = XSCRATCH;
        }
        greater64(c, to, other, spare, sign);
        if (opposite) invert();
        return;
    }
    // Unsigned: x is the larger of the two just when it is not below y.
    bool commutes = false;
    const bool upper = predicate == P_UGE || predicate == P_ULT;
    if (Enc choose = one_sse(c, upper ? LN_UMAX : LN_UMIN, v, &commutes)) {
        x_rr(a, X_MOVAPS, spare, to);
        x_rr(a, choose, spare, y);
        x_rr(a, one_compare(c, P_EQ, v).op, to, spare);
        if (predicate == P_ULT || predicate == P_UGT) invert();
        return;
    }
    const XmmOrMem bias = splat(c, sign_bits(v.bits));
    x_rr(a, X_MOVAPS, spare, y);
    x_ro(c, X_PXOR, spare, bias);
    x_ro(c, X_PXOR, to, bias);
    static constexpr u8 as_signed[] = {P_SGT, P_SGE, P_SLT, P_SLE};
    compare_lanes(c, as_signed[predicate - P_UGT], v, to, spare, spare);
}

}  // namespace

void gen_vector_cmp(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const VecInfo v = lanes_of(c, inst.type);
    const u32 chunks = chunks_of(c, inst.type);
    if (c->values[i].cls != C_XMM || !has_sse_lanes(v) || chunks > 4) {
        const Operand operands[] = {inst.a, inst.b};
        const TypeId types[] = {inst.type, inst.type};
        gen_lanes(c, i, inst.op, inst.sub, operands, types, 2);
        return;
    }
    if (type_info(c, inst.type).cls == C_XMM) {
        if (const OneCompare one = one_compare(c, inst.sub, v); one.op) {
            const bool commutes = inst.sub == P_EQ || (one.imm >= 0 && (one.imm & 3) != 1 && (one.imm & 3) != 2);
            gen_two(c, i, one.op, one.swap ? inst.b : inst.a, one.swap ? inst.a : inst.b, inst.type, commutes, one.imm);
            return;
        }
        Reg x = use_reg(c, inst.a, inst.type), y = use_reg(c, inst.b, inst.type), spare = take_x(c), to = take_x(c);
        x_rr(a, X_MOVAPS, to, x);
        compare_lanes(c, inst.sub, v, to, y, spare);
        consume(c, inst.a);
        consume(c, inst.b);
        def_from(c, i, to);
        return;
    }
    // Each chunk's lanes, then as wide as those of the mask.
    const u32 share = 16 / v.count, bytes = lane_bytes(v);
    if (chunks == 4) {
        // (Two halves, each made of two: more registers than that there are not.)
        Reg to = take_x(c), more = take_x(c), y = take_x(c), spare = take_x(c);
        Mem half = frame_mem(c, temp_slot(c, 16));
        for (u32 at = 0; at < 64; at += 32) {
            Reg pair[] = {to, more};
            for (u32 k = 0; k < 2; k++) {
                load_chunk(c, pair[k], inst.a, inst.type, at + 16 * k);
                load_chunk(c, y, inst.b, inst.type, at + 16 * k);
                compare_lanes(c, inst.sub, v, pair[k], y, spare);
            }
            narrow_lanes(c, pair, 2, bytes, bytes / 2, true);
            if (at == 0) x_store(a, 16, half, to);
        }
        Reg pair[] = {more, to};
        x_load(a, 16, more, half);
        narrow_lanes(c, pair, 2, bytes / 2, share, true);
        consume(c, inst.a);
        consume(c, inst.b);
        def_from(c, i, more);
        return;
    }
    Reg r[2] = {take_x(c), chunks == 2 ? take_x(c) : NO_REG}, y = take_x(c), spare = take_x(c);
    for (u32 k = 0; k < chunks; k++) {
        load_chunk(c, r[k], inst.a, inst.type, 16 * k);
        load_chunk(c, y, inst.b, inst.type, 16 * k);
        compare_lanes(c, inst.sub, v, r[k], y, spare);
    }
    if (bytes > share) narrow_lanes(c, r, chunks, bytes, share, true);
    else if (bytes < share) widen_lanes(c, r[0], bytes, share, 0, true);
    consume(c, inst.a);
    consume(c, inst.b);
    def_from(c, i, r[0]);
}

// ---- select ---------------------------------------------------------------------------------------

namespace {

bool is_zero(FnCg* c, Operand o) {
    if (is_undef(c, o)) return true;
    return op_kind(o) == OPK_CONST && c->m->consts[op_payload(o)].kind == CK_ZERO;
}

}  // namespace

void gen_vector_select(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.b;
    const VecInfo v = lanes_of(c, inst.type), when = lanes_of(c, x[2]);
    const TyInfo ti = type_info(c, inst.type);
    if (type_info(c, x[2]).cls == C_XMM && has_sse_lanes(v)) {
        const u32 bytes = lane_bytes(v), share = lane_bytes(when);
        if (ti.cls == C_XMM) {
            // (Then both have lanes of the same width.)
            if (is_zero(c, x[1]) && is_value(inst.a)) {
                gen_two(c, i, v.kind == TY_FLOAT || v.kind == TY_DOUBLE ? X_ANDPS : X_PAND, inst.a, x[0], inst.type, x[0] != inst.a);
                consume(c, x[1]);
                return;
            }
            if (has_feature(c, FA_SSE41) && !is_zero(c, x[0]) && x[0] != x[1] && inst.a != x[0] && inst.a != x[1]) {
                // One instruction, which reads the mask in xmm0 (its highest bits) and writes over `no`.
                load_fixed(c, XMM0, inst.a, x[2]);
                Reg no = use_reg(c, x[1], inst.type);
                const XmmOrMem yes = use_xmm_or_mem(c, x[0], inst.type);
                consume(c, inst.a);
                consume(c, x[0]);
                consume(c, x[1]);
                const Reg to = def_reg(c, i, no);
                const Reg in = to == XMM0 || (to == yes.reg && to != no) ? XSCRATCH : to;
                move_x(c, in, no);
                x_ro(c, share == 4 ? X_BLENDVPS : share == 8 ? X_BLENDVPD : X_PBLENDVB, in, yes);
                move_x(c, to, in);
                def_done(c, i);
                return;
            }
            Reg mask = use_reg(c, inst.a, x[2]);
            const bool only_no = is_zero(c, x[0]);
            const XmmOrMem yes = only_no ? XmmOrMem{} : use_xmm_or_mem(c, x[0], inst.type), no = use_xmm_or_mem(c, x[1], inst.type);
            consume(c, inst.a);
            consume(c, x[0]);
            consume(c, x[1]);
            // (`to` may be a register of `yes` or `no` when the mask is one of them, or be where `no` is for good.)
            const bool same = (yes.reg == mask && !only_no) || no.reg == mask || (no.reg != NO_REG && no.reg == home_reg(c, &c->values[i]));
            Reg to = same ? take_x(c) : def_reg(c, i, mask);
            if (!only_no) {
                move_x(c, XSCRATCH, mask);
                x_ro(c, X_PAND, XSCRATCH, yes);
            }
            move_x(c, to, mask);
            x_ro(c, X_PANDN, to, no);
            if (!only_no) x_rr(a, X_POR, to, XSCRATCH);
            if (same) def_from(c, i, to);
            else def_done(c, i);
            return;
        }
        Reg mask = use_reg(c, inst.a, x[2]), r = take_x(c);
        Mem yes = use_mem(c, x[0], inst.type), no = use_mem(c, x[1], inst.type), to = def_mem(c, i);
        for (u32 at = 0; at < 16 * chunks_of(c, inst.type); at += 16) {
            x_rr(a, X_MOVAPS, r, mask);
            if (bytes > share) {
                widen_lanes(c, r, share, bytes, at / (bytes / share), true);
            } else if (bytes < share) {
                Reg only[] = {r};
                narrow_lanes(c, only, 1, share, bytes, true);
            }
            x_rr(a, X_MOVAPS, XSCRATCH, r);
            x_rm(a, X_PAND, XSCRATCH, mem_plus(yes, static_cast<i32>(at)));
            x_rm(a, X_PANDN, r, mem_plus(no, static_cast<i32>(at)));
            x_rr(a, X_POR, r, XSCRATCH);
            x_store(a, 16, mem_plus(to, static_cast<i32>(at)), r);
        }
        consume(c, inst.a);
        consume(c, x[0]);
        consume(c, x[1]);
        return;
    }
    // An element at a time.
    const u32 step = vec_info(c, x[2]).stride;
    const bool in_reg = ti.cls != C_MEM;
    Mem bits = use_any_mem(c, inst.a, x[2]), yes = use_any_mem(c, x[0], inst.type), no = use_any_mem(c, x[1], inst.type);
    Mem to = in_reg ? frame_mem(c, temp_slot(c, 16)) : def_mem(c, i);
    for (u32 lane = 0; lane < v.count; lane++) {
        u32 other = asm_label(a), done = asm_label(a);
        const i32 at = static_cast<i32>(lane * v.stride);
        test_mi8(a, mem_plus(bits, static_cast<i32>(lane * step)), 1);
        jcc_to(a, CC_E, other);
        copy_mem(c, mem_plus(to, at), mem_plus(yes, at), v.stride);
        jmp_to(a, done);
        asm_bind(a, other);
        copy_mem(c, mem_plus(to, at), mem_plus(no, at), v.stride);
        asm_bind(a, done);
    }
    consume(c, inst.a);
    consume(c, x[0]);
    consume(c, x[1]);
    if (!in_reg) return;
    Reg r = def_reg(c, i);
    x_load(a, 16, r, to);
    def_done(c, i);
}

// ---- registers ------------------------------------------------------------------------------------

bool vector_asks_first(FnCg* c, const Inst& inst) {
    const auto in_register = [&](TypeId t) { return type_info(c, t).cls == C_XMM; };
    const u32* x = c->extra;
    i64 at = 0;
    switch (inst.op) {
        case OP_SHUFFLEVECTOR:
            if (takes_half(c, inst)) return true;
            return has_feature(c, FA_SSSE3) && in_register(x[inst.a + 2]) && !is_mask(type_info(c, x[inst.a + 2])) &&
                   (in_register(inst.type) || (c->values[&inst - c->insts].flags & VF_DEFERRED));
        case OP_EXTRACTELEMENT: return in_register(x[inst.b]) && const_int(c, x[inst.b + 1], x[inst.b + 2], &at) && at >= 0 && at < lanes_of(c, x[inst.b]).count;
        case OP_INSERTELEMENT:
            return in_register(inst.type) && !is_mask(type_info(c, inst.type)) && const_int(c, x[inst.a + 2], x[inst.a + 3], &at) && at >= 0 && at < vec_info(c, inst.type).count;
        case OP_SELECT: return is_vector(c, x[inst.b + 2]) && in_register(x[inst.b + 2]) && in_register(inst.type) && has_sse_lanes(lanes_of(c, inst.type));
        case OP_ICMP: case OP_FCMP: return in_register(inst.type) && has_sse_lanes(lanes_of(c, inst.type));
        case OP_BITCAST: {
            const TyInfo from = type_info(c, inst.b), to = type_info(c, inst.type);
            return (from.cls == C_XMM && to.cls == C_XMM && is_mask(from) == is_mask(to)) || (is_mask(from) && to.cls == C_GPR);
        }
        case OP_SHL: case OP_LSHR: case OP_ASHR:
            return in_register(inst.type) && !is_mask(type_info(c, inst.type)) && has_sse_lanes(lanes_of(c, inst.type)) &&
                   same_constant(c, inst.b, lanes_of(c, inst.type).elem, lanes_of(c, inst.type).count, &at) && at >= 0 && at < static_cast<i64>(lanes_of(c, inst.type).bits);
        default: break;
    }
    if (inst.op >= OP_TRUNC && inst.op < OP_BITCAST) return in_register(inst.type) && cast_asks_first(c, inst);
    if (inst.op < OP_ADD || inst.op > OP_FNEG || !in_register(inst.type) || is_mask(type_info(c, inst.type))) return false;
    const VecInfo v = lanes_of(c, inst.type);
    return has_sse_lanes(v) && sse_lanes(c, inst.op, v, NO_REG, NO_REG, NO_REG, NO_REG);
}

}  // namespace uc::be
