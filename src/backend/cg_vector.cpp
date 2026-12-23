// Vectors. One of 16 bytes with whole elements is in an xmm register, and what SSE2 has an
// instruction for is that instruction. Everything else is done an element at a time in memory
// (cg_lane.cpp), where every vector has the same shape: its elements one after another, a byte
// for each of a vector of i1.
#include "backend/cg.h"

#include <bit>

namespace uc::be {

namespace {

Mem lane_mem(const Mem& m, const VecInfo& v, u32 lane) { return mem_plus(m, static_cast<i32>(lane * v.stride)); }

// A result written in memory: its own place, or a slot it is loaded from into its register.
Mem begin_result(FnCg* c, u32 i) {
    return c->values[i].cls == C_MEM ? def_mem(c, i) : frame_mem(c, temp_slot(c, 16));
}
void end_result(FnCg* c, u32 i, const Mem& m) {
    const Value& v = c->values[i];
    if (v.cls == C_MEM) return;
    Reg r = def_reg(c, i);
    x_load(&c->a, v.size, r, m);
    def_done(c, i);
}

// `to` = x op y, where `to` may be y.
void sse_three(FnCg* c, Enc op, Reg to, Reg x, Reg y) {
    Asm* a = &c->a;
    if (to == y && to != x) {
        x_rr(a, X_MOVAPS, XSCRATCH, y);
        y = XSCRATCH;
    }
    if (to != x) x_rr(a, X_MOVAPS, to, x);
    x_rr(a, op, to, y);
}

// The instruction for an operation on 16 bytes of such elements, or 0.
Enc sse_of(u8 op, const VecInfo& v) {
    u32 k = v.bits == 8 ? 0 : v.bits == 16 ? 1 : v.bits == 32 ? 2 : 3;
    static constexpr Enc add[] = {X_PADDB, X_PADDW, X_PADDD, X_PADDQ}, sub[] = {X_PSUBB, X_PSUBW, X_PSUBD, X_PSUBQ};
    Enc wide = v.kind == TY_DOUBLE ? E_66 : 0;
    switch (op) {
        case OP_ADD: return add[k];
        case OP_SUB: return sub[k];
        case OP_MUL: return v.bits == 16 ? X_PMULLW : 0;
        case OP_AND: return X_PAND;
        case OP_OR: return X_POR;
        case OP_XOR: return X_PXOR;
        case OP_FADD: return X_ADDPS | wide;
        case OP_FSUB: return X_SUBPS | wide;
        case OP_FMUL: return X_MULPS | wide;
        case OP_FDIV: return X_DIVPS | wide;
        default: return 0;
    }
}

// The one amount every element of a constant is.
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

// Eight or fewer bits of a packed vector of i1 to a byte for each, and back.
void unpack_bools(FnCg* c, const Mem& to, const Mem& from, u32 count) {
    Asm* a = &c->a;
    for (u32 k = 0; k < count; k++) {
        x_rm(a, X_MOVZX8, SCRATCH, mem_plus(from, static_cast<i32>(k / 8)));
        if (k % 8) shift_ri(a, SH_SHR, 4, SCRATCH, static_cast<u8>(k % 8));
        alu_ri(a, ALU_AND, 4, SCRATCH, 1);
        mov_mr(a, 1, mem_plus(to, static_cast<i32>(k)), SCRATCH);
    }
}
void pack_bools(FnCg* c, const Mem& to, const Mem& from, u32 count) {
    Asm* a = &c->a;
    Reg sum = take_g(c);
    for (u32 k = 0; k < count; k += 8) {
        u32 n = min_of(count - k, 8u);
        alu_rr(a, ALU_XOR, 4, sum, sum);
        for (u32 bit = n; bit-- > 0;) {
            x_rm(a, X_MOVZX8, SCRATCH, mem_plus(from, static_cast<i32>(k + bit)));
            alu_ri(a, ALU_AND, 4, SCRATCH, 1);
            lea(a, sum, mem_index(SCRATCH, sum, 1, 0));
        }
        mov_mr(a, 1, mem_plus(to, static_cast<i32>(k / 8)), sum);
    }
}

}  // namespace

void gen_vector_binary(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const VecInfo v = vec_info(c, inst.type);
    if (c->values[i].cls == C_XMM) {
        if (Enc op = sse_of(inst.op, v)) {
            Reg x = use_reg(c, inst.a, inst.type), y = use_reg(c, inst.b, inst.type);
            consume(c, inst.a);
            consume(c, inst.b);
            Reg to = def_reg(c, i, x);
            sse_three(c, op, to, x, y);
            def_done(c, i);
            return;
        }
        i64 by = 0;
        bool shift = inst.op == OP_SHL || inst.op == OP_LSHR || (inst.op == OP_ASHR && v.bits != 64);
        if (shift && v.bits >= 16 && same_constant(c, inst.b, v.elem, v.count, &by) && by >= 0 && by < static_cast<i64>(v.bits)) {
            static constexpr VShift left[] = {VS_PSLLW, VS_PSLLD, VS_PSLLQ}, right[] = {VS_PSRLW, VS_PSRLD, VS_PSRLQ}, sign[] = {VS_PSRAW, VS_PSRAD};
            u32 k = v.bits == 16 ? 0 : v.bits == 32 ? 1 : 2;
            Reg x = use_reg(c, inst.a, inst.type);
            consume(c, inst.a);
            Reg to = def_reg(c, i, x);
            if (to != x) x_rr(a, X_MOVAPS, to, x);
            x_vshift(a, inst.op == OP_SHL ? left[k] : inst.op == OP_LSHR ? right[k] : sign[k], to, static_cast<u8>(by));
            def_done(c, i);
            return;
        }
        if (inst.op == OP_MUL && v.bits == 32) {
            // Elements 0 and 2, then 1 and 3, each to 64 bits, of which the low halves are put together.
            Reg x = use_reg(c, inst.a, inst.type), y = use_reg(c, inst.b, inst.type);
            Reg odd = take_x(c), even = take_x(c);
            x_rri(a, X_PSHUFD, odd, x, 0xF5);
            x_rri(a, X_PSHUFD, XSCRATCH, y, 0xF5);
            x_rr(a, X_PMULUDQ, odd, XSCRATCH);
            x_rr(a, X_MOVAPS, even, x);
            x_rr(a, X_PMULUDQ, even, y);
            x_rri(a, X_PSHUFD, even, even, 0x08);
            x_rri(a, X_PSHUFD, odd, odd, 0x08);
            x_rr(a, X_PUNPCKLDQ, even, odd);
            consume(c, inst.a);
            consume(c, inst.b);
            def_from(c, i, even);
            return;
        }
    }
    const Operand operands[] = {inst.a, inst.b};
    const TypeId types[] = {inst.type, inst.type};
    gen_lanes(c, i, inst.op, 0, operands, types, 2);
}

void gen_vector_fneg(FnCg* c, u32 i, const Inst& inst) {
    if (c->values[i].cls == C_XMM) {
        gen_fneg(c, i, inst);
        return;
    }
    gen_lanes(c, i, OP_FNEG, 0, &inst.a, &inst.type, 1);
}

void gen_vector_cmp(FnCg* c, u32 i, const Inst& inst) {
    const Operand operands[] = {inst.a, inst.b};
    const TypeId types[] = {inst.type, inst.type};
    gen_lanes(c, i, inst.op, inst.sub, operands, types, 2);
}

void gen_vector_cast(FnCg* c, u32 i, const Inst& inst) {
    if (inst.op == OP_FPEXT && type_info(c, inst.type).cls == C_XMM && has_f16c(c)) {
        const VecInfo from = vec_info(c, inst.b), to = vec_info(c, inst.type);
        if (from.kind == TY_HALF && to.kind == TY_FLOAT && to.count == 4) {
            Mem halves = use_any_mem(c, inst.a, inst.b);
            Reg x = def_reg(c, i);
            x_load(&c->a, 8, x, halves);
            vcvtph2ps(&c->a, x, x);
            consume(c, inst.a);
            def_done(c, i);
            return;
        }
    }
    gen_lanes(c, i, inst.op, 0, &inst.a, &inst.b, 1);
}

void gen_bitcast(FnCg* c, u32 i, const Inst& inst) {
    const TyInfo to_type = type_info(c, inst.type);
    bool from_bools = is_vector(c, inst.b) && vec_info(c, inst.b).bits == 1, to_bools = is_vector(c, inst.type) && vec_info(c, inst.type).bits == 1;
    // (A constant is read as the type it is of.)
    if (!from_bools && !to_bools && to_type.cls == C_XMM && type_info(c, inst.b).cls == C_XMM && op_kind(inst.a) != OPK_CONST) {
        Inst same = inst;
        same.op = OP_FREEZE;
        gen_freeze(c, i, same);
        return;
    }
    Mem from = use_any_mem(c, inst.a, inst.b);
    if (from_bools) {
        Mem packed = frame_mem(c, temp_slot(c, max_of(type_info(c, inst.b).store + 8, 16u)));
        pack_bools(c, packed, from, vec_info(c, inst.b).count);
        from = packed;
    }
    if (to_bools) {
        unpack_bools(c, def_mem(c, i), from, vec_info(c, inst.type).count);
    } else if (to_type.cls == C_MEM) {
        copy_mem(c, def_mem(c, i), from, to_type.store);
    } else {
        Reg to = def_reg(c, i);
        load_scalar(c, to, from, inst.type);
        def_done(c, i);
    }
    consume(c, inst.a);
}

void gen_vector_select(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.b;
    const VecInfo v = vec_info(c, inst.type);
    Mem when = use_mem(c, inst.a, x[2]), yes = use_any_mem(c, x[0], inst.type), no = use_any_mem(c, x[1], inst.type);
    Mem to = begin_result(c, i);
    for (u32 lane = 0; lane < v.count; lane++) {
        u32 other = asm_label(a), done = asm_label(a);
        test_mi8(a, mem_plus(when, static_cast<i32>(lane)), 1);
        jcc_to(a, CC_E, other);
        copy_mem(c, lane_mem(to, v, lane), lane_mem(yes, v, lane), v.stride);
        jmp_to(a, done);
        asm_bind(a, other);
        copy_mem(c, lane_mem(to, v, lane), lane_mem(no, v, lane), v.stride);
        asm_bind(a, done);
    }
    consume(c, inst.a);
    consume(c, x[0]);
    consume(c, x[1]);
    end_result(c, i, to);
}

namespace {

// The element an index names in a vector at `m`.
Mem indexed_lane(FnCg* c, const Mem& m, const VecInfo& v, Operand index, TypeId index_type) {
    Asm* a = &c->a;
    i64 at = 0;
    if (const_int(c, index, index_type, &at)) return lane_mem(m, v, static_cast<u32>(at) % max_of(v.count, 1u));
    Reg base = take_g(c), n = take_g(c);
    const TyInfo ti = type_info(c, index_type);
    if (ti.cls == C_MEM) mov_rm(a, 8, n, use_mem(c, index, index_type));
    else extend_reg(c, n, use_reg(c, index, index_type), ti.bits, false, 8);
    // (One past the end is a mistake of the program's that must not become a write to the frame.)
    if (is_pow2(v.count)) alu_ri(a, ALU_AND, 4, n, static_cast<i32>(v.count - 1));
    if (v.stride != 1) imul_rri(a, 8, n, n, static_cast<i32>(v.stride));
    lea(a, base, m);
    return mem_index(base, n, 0, 0);
}

}  // namespace

void gen_extractelement(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.b;
    const VecInfo v = vec_info(c, x[0]);
    Value* result = &c->values[i];
    i64 at = 0;
    if (type_info(c, x[0]).cls == C_XMM && const_int(c, x[1], x[2], &at) && at >= 0 && at < v.count && v.bits >= 32) {
        Reg from = use_reg(c, inst.a, x[0]);
        consume(c, inst.a);
        Reg part = from;
        if (result->cls == C_XMM) {
            Reg to = def_reg(c, i, from);
            if (at == 0) {
                if (to != from) x_rr(a, X_MOVAPS, to, from);
            } else {
                x_rri(a, X_PSHUFD, to, from, static_cast<u8>(v.bits == 64 ? 0xEE : at * 0x55));
            }
        } else {
            if (at) {
                part = XSCRATCH;
                x_rri(a, X_PSHUFD, part, from, static_cast<u8>(v.bits == 64 ? 0xEE : at * 0x55));
            }
            Reg to = def_reg(c, i);
            x_rr(a, v.bits == 64 ? X_MOVD_FROM_XMM | E_W : X_MOVD_FROM_XMM, part, to);
        }
        def_done(c, i, result->cls == C_GPR && v.bits == 32 ? VF_ZX : u8{0});
        return;
    }
    Mem from = indexed_lane(c, use_any_mem(c, inst.a, x[0]), v, x[1], x[2]);
    consume(c, inst.a);
    consume(c, x[1]);
    if (result->cls == C_MEM) {
        copy_mem(c, def_mem(c, i), from, type_info(c, inst.type).store);
        return;
    }
    Reg to = def_reg(c, i);
    load_scalar(c, to, from, inst.type);
    def_done(c, i, result->cls == C_GPR ? VF_ZX : u8{0});
}

void gen_insertelement(FnCg* c, u32 i, const Inst& inst) {
    const u32* x = c->extra + inst.a;
    const VecInfo v = vec_info(c, inst.type);
    Mem to = begin_result(c, i);
    if (!is_undef(c, x[0])) copy_mem(c, to, use_any_mem(c, x[0], inst.type), type_info(c, inst.type).cell);
    Mem at = indexed_lane(c, to, v, x[2], x[3]);
    if (type_info(c, v.elem).cls == C_MEM) copy_mem(c, at, use_mem(c, x[1], v.elem), type_info(c, v.elem).store);
    else store_scalar(c, at, use_reg(c, x[1], v.elem), v.elem);
    consume(c, x[0]);
    consume(c, x[1]);
    consume(c, x[2]);
    end_result(c, i, to);
}

void gen_shuffle(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.a;
    const u32* mask = x + 3;
    const VecInfo from = vec_info(c, x[2]), to_info = vec_info(c, inst.type);
    if (c->values[i].cls == C_XMM && type_info(c, x[2]).cls == C_XMM && from.bits >= 32) {
        // Every element from one operand, or the low half from one and the high half from another.
        u32 per = from.bits / 32, n = from.count;
        u32 source[2] = {~0u, ~0u};
        bool halves = true, one = true;
        u32 which = ~0u;
        for (u32 k = 0; k < n; k++) {
            if (mask[k] == ~0u) continue;
            u32 side = mask[k] / n, half = k >= n / 2;
            if (source[half] == ~0u) source[half] = side;
            else if (source[half] != side) halves = false;
            if (which == ~0u) which = side;
            else if (which != side) one = false;
        }
        auto control = [&]() {
            u32 imm = 0;
            for (u32 k = 0; k < 4; k++) {
                u32 element = mask[k / per] == ~0u ? k / per : mask[k / per] % n;
                imm |= (element * per + k % per) << (2 * k);
            }
            return static_cast<u8>(imm);
        };
        if (one) {
            Operand o = x[which == 1 ? 1 : 0];
            Reg r = use_reg(c, o, x[2]);
            consume(c, x[0]);
            consume(c, x[1]);
            Reg to = def_reg(c, i, r);
            x_rri(a, X_PSHUFD, to, r, control());
            def_done(c, i);
            return;
        }
        if (halves) {
            Reg low = use_reg(c, x[source[0] == 1 ? 1 : 0], x[2]), high = use_reg(c, x[source[1] == 1 ? 1 : 0], x[2]);
            consume(c, x[0]);
            consume(c, x[1]);
            Reg to = def_reg(c, i, low);
            if (to == high && to != low) {
                x_rr(a, X_MOVAPS, XSCRATCH, high);
                high = XSCRATCH;
            }
            if (to != low) x_rr(a, X_MOVAPS, to, low);
            x_rri(a, X_SHUFPS, to, high, control());
            def_done(c, i);
            return;
        }
    }
    Mem in[2] = {};
    bool used[2] = {};
    for (u32 k = 0; k < to_info.count; k++) {
        if (mask[k] != ~0u) used[mask[k] >= from.count] = true;
    }
    for (u32 k = 0; k < 2; k++) {
        if (used[k]) in[k] = use_any_mem(c, x[k], x[2]);
    }
    Mem to = begin_result(c, i);
    for (u32 k = 0; k < to_info.count; k++) {
        if (mask[k] == ~0u) continue;
        copy_mem(c, lane_mem(to, to_info, k), lane_mem(in[mask[k] >= from.count], from, mask[k] % from.count), from.stride);
    }
    consume(c, x[0]);
    consume(c, x[1]);
    end_result(c, i, to);
}

void gen_bool_vector_load(FnCg* c, u32 i, const Inst& inst) {
    Mem from = use_address(c, inst.a);
    unpack_bools(c, def_mem(c, i), from, vec_info(c, inst.type).count);
    consume_address(c, inst.a);
}

void gen_bool_vector_store(FnCg* c, const Inst& inst) {
    Mem to = use_address(c, inst.b);
    pack_bools(c, to, use_mem(c, inst.a, inst.type), vec_info(c, inst.type).count);
    consume(c, inst.a);
    consume_address(c, inst.b);
}

}  // namespace uc::be
