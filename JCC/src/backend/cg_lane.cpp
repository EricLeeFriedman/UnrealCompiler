// Operations on one number with its operands in fixed registers, and vectors done with them an
// element at a time.
#include "backend/cg.h"

#include <bit>
#include <cstdio>

namespace uc::be {

namespace {

void mov_mask(Asm* a, Reg to, u32 bits) { mov_ri(a, to, bits >= 64 ? ~u64{0} : (u64{1} << bits) - 1); }

// x and y as whole registers.
void widen(FnCg* c, Reg r, u32 bits, u32 size, bool sign) {
    if (bits != size * 8) extend_reg(c, r, r, bits, sign, size);
}

void count_bits(FnCg* c, u32 size) {
    Asm* a = &c->a;
    auto mask = [&](Reg r, u64 value) {
        if (size == 4) {
            alu_ri(a, ALU_AND, 4, r, static_cast<i32>(value));
        } else {
            mov_ri(a, RDX, value);
            alu_rr(a, ALU_AND, 8, r, RDX);
        }
    };
    mov_rr(a, size, SCRATCH, RAX);
    shift_ri(a, SH_SHR, size, SCRATCH, 1);
    mask(SCRATCH, 0x5555555555555555);
    alu_rr(a, ALU_SUB, size, RAX, SCRATCH);
    mov_rr(a, size, SCRATCH, RAX);
    shift_ri(a, SH_SHR, size, SCRATCH, 2);
    mask(SCRATCH, 0x3333333333333333);
    mask(RAX, 0x3333333333333333);
    alu_rr(a, ALU_ADD, size, RAX, SCRATCH);
    mov_rr(a, size, SCRATCH, RAX);
    shift_ri(a, SH_SHR, size, SCRATCH, 4);
    alu_rr(a, ALU_ADD, size, RAX, SCRATCH);
    mask(RAX, 0x0F0F0F0F0F0F0F0F);
    if (size == 4) {
        imul_rri(a, 4, RAX, RAX, 0x01010101);
    } else {
        mov_ri(a, RDX, 0x0101010101010101);
        x_rr(a, X_IMUL | E_W, RAX, RDX);
    }
    shift_ri(a, SH_SHR, size, RAX, static_cast<u8>(8 * size - 8));
}

void reverse_bits(FnCg* c, u32 bits, u32 size) {
    Asm* a = &c->a;
    bswap_r(a, size, RAX);
    static constexpr u64 masks[] = {0x0F0F0F0F0F0F0F0F, 0x3333333333333333, 0x5555555555555555};
    for (u32 k = 0; k < 3; k++) {
        u8 by = static_cast<u8>(4 >> k);
        mov_ri(a, RDX, size == 4 ? static_cast<u32>(masks[k]) : masks[k]);
        mov_rr(a, size, SCRATCH, RAX);
        shift_ri(a, SH_SHR, size, SCRATCH, by);
        alu_rr(a, ALU_AND, size, SCRATCH, RDX);
        alu_rr(a, ALU_AND, size, RAX, RDX);
        shift_ri(a, SH_SHL, size, RAX, by);
        alu_rr(a, ALU_OR, size, RAX, SCRATCH);
    }
    if (bits != size * 8) shift_ri(a, SH_SHR, size, RAX, static_cast<u8>(size * 8 - bits));
}

void funnel(FnCg* c, bool left, u32 bits, u32 size) {
    Asm* a = &c->a;
    if (bits == size * 8) {
        mov_rr(a, size, SCRATCH, RCX);
        mov_rr(a, 4, RCX, RDX);
        if (left) {
            shld_cl(a, size, RAX, SCRATCH);
        } else {
            shrd_cl(a, size, SCRATCH, RAX);
            mov_rr(a, size, RAX, SCRATCH);
        }
        return;
    }
    if (bits > 32) {
        cg_fail(c, "a funnel shift of %u bits", bits);
        return;
    }
    // Both halves in one register, shifted by the amount modulo the width.
    extend_reg(c, SCRATCH, RCX, bits, false, 4);
    extend_reg(c, R8, RAX, bits, false, 4);
    shift_ri(a, SH_SHL, 8, R8, static_cast<u8>(bits));
    alu_rr(a, ALU_OR, 8, R8, SCRATCH);
    extend_reg(c, RAX, RDX, bits, false, 4);
    if (bits & (bits - 1)) {
        alu_rr(a, ALU_XOR, 4, RDX, RDX);
        mov_ri(a, RCX, bits);
        unary_r(a, UN_DIV, 4, RCX);
        mov_rr(a, 4, RCX, RDX);
    } else {
        mov_rr(a, 4, RCX, RAX);
        alu_ri(a, ALU_AND, 4, RCX, static_cast<i32>(bits - 1));
    }
    mov_rr(a, 8, RAX, R8);
    shift_rcl(a, left ? SH_SHL : SH_SHR, 8, RAX);
    if (left) shift_ri(a, SH_SHR, 8, RAX, static_cast<u8>(bits));
}

void overflowing(FnCg* c, u32 op, u32 bits, u32 size) {
    Asm* a = &c->a;
    bool sign = op == LN_SADD_O || op == LN_SSUB_O || op == LN_SMUL_O;
    bool whole = bits == size * 8;
    Cond overflow = sign ? CC_O : CC_B;
    widen(c, RAX, bits, size, sign);
    widen(c, RCX, bits, size, sign);
    if (op == LN_UMUL_O || op == LN_SMUL_O) {
        // (With one operand at the top of the register the product overflows it just when it overflows the type.)
        if (!whole) shift_ri(a, SH_SHL, size, RAX, static_cast<u8>(size * 8 - bits));
        if (sign) x_rr(a, x_size(X_IMUL, size), RAX, RCX);
        else unary_r(a, UN_MUL, size, RCX);
        setcc(a, overflow, RCX);
        if (!whole) shift_ri(a, sign ? SH_SAR : SH_SHR, size, RAX, static_cast<u8>(size * 8 - bits));
    } else {
        alu_rr(a, op == LN_UADD_O || op == LN_SADD_O ? ALU_ADD : ALU_SUB, size, RAX, RCX);
        if (!whole) {
            extend_reg(c, SCRATCH, RAX, bits, sign, size);
            alu_rr(a, ALU_CMP, size, SCRATCH, RAX);
            overflow = CC_NE;
        }
        setcc(a, overflow, RCX);
    }
    x_rr(a, X_MOVZX8, RCX, RCX);
}

void saturating(FnCg* c, u32 op, u32 bits, u32 size) {
    Asm* a = &c->a;
    bool sign = op == LN_SADD_SAT || op == LN_SSUB_SAT, add = op == LN_UADD_SAT || op == LN_SADD_SAT;
    bool whole = bits == size * 8;
    widen(c, RAX, bits, size, sign);
    widen(c, RCX, bits, size, sign);
    if (sign && whole) {
        // (An overflow is towards the sign x has.)
        mov_rr(a, size, SCRATCH, RAX);
        shift_ri(a, SH_SAR, size, SCRATCH, static_cast<u8>(size * 8 - 1));
        mov_mask(a, RDX, bits - 1);
        alu_rr(a, ALU_XOR, size, SCRATCH, RDX);
        alu_rr(a, add ? ALU_ADD : ALU_SUB, size, RAX, RCX);
        cmov_rr(a, CC_O, size, RAX, SCRATCH);
        return;
    }
    alu_rr(a, add ? ALU_ADD : ALU_SUB, size, RAX, RCX);
    if (sign) {
        mov_mask(a, SCRATCH, bits - 1);
        alu_rr(a, ALU_CMP, size, RAX, SCRATCH);
        cmov_rr(a, CC_G, size, RAX, SCRATCH);
        unary_r(a, UN_NOT, size, SCRATCH);
        alu_rr(a, ALU_CMP, size, RAX, SCRATCH);
        cmov_rr(a, CC_L, size, RAX, SCRATCH);
    } else if (!add) {
        mov_ri(a, SCRATCH, 0);  // (keeps the flags)
        cmov_rr(a, CC_B, size, RAX, SCRATCH);
    } else {
        mov_mask(a, SCRATCH, bits);
        if (!whole) alu_rr(a, ALU_CMP, size, RAX, SCRATCH);
        cmov_rr(a, whole ? CC_B : CC_A, size, RAX, SCRATCH);
    }
}

}  // namespace

void lane_int(FnCg* c, u32 op, u32 sub, u32 bits) {
    Asm* a = &c->a;
    u32 size = bits <= 32 ? 4 : 8;
    switch (op) {
        case OP_ADD: alu_rr(a, ALU_ADD, size, RAX, RCX); break;
        case OP_SUB: alu_rr(a, ALU_SUB, size, RAX, RCX); break;
        case OP_AND: alu_rr(a, ALU_AND, size, RAX, RCX); break;
        case OP_OR: alu_rr(a, ALU_OR, size, RAX, RCX); break;
        case OP_XOR: alu_rr(a, ALU_XOR, size, RAX, RCX); break;
        case OP_MUL: x_rr(a, x_size(X_IMUL, size), RAX, RCX); break;
        case OP_SHL: case OP_LSHR: case OP_ASHR:
            if (bits < 8) extend_reg(c, RCX, RCX, bits, false, 4);
            if (op != OP_SHL) widen(c, RAX, bits, size, op == OP_ASHR);
            shift_rcl(a, op == OP_SHL ? SH_SHL : op == OP_LSHR ? SH_SHR : SH_SAR, size, RAX);
            break;
        case OP_UDIV: case OP_UREM: case OP_SDIV: case OP_SREM: {
            bool sign = op == OP_SDIV || op == OP_SREM;
            widen(c, RAX, bits, size, sign);
            widen(c, RCX, bits, size, sign);
            if (!sign) alu_rr(a, ALU_XOR, 4, RDX, RDX);
            else if (size == 8) cqo(a);
            else cdq(a);
            unary_r(a, sign ? UN_IDIV : UN_DIV, size, RCX);
            if (op == OP_UREM || op == OP_SREM) mov_rr(a, size, RAX, RDX);
            break;
        }
        case OP_ICMP: {
            static constexpr Cond conditions[] = {CC_E, CC_NE, CC_A, CC_AE, CC_B, CC_BE, CC_G, CC_GE, CC_L, CC_LE};
            widen(c, RAX, bits, size, sub >= P_SGT);
            widen(c, RCX, bits, size, sub >= P_SGT);
            alu_rr(a, ALU_CMP, size, RAX, RCX);
            setcc(a, conditions[sub], RAX);
            x_rr(a, X_MOVZX8, RAX, RAX);
            break;
        }
        case LN_ABS:
            widen(c, RAX, bits, size, true);
            mov_rr(a, size, SCRATCH, RAX);
            shift_ri(a, SH_SAR, size, SCRATCH, static_cast<u8>(size * 8 - 1));
            alu_rr(a, ALU_XOR, size, RAX, SCRATCH);
            alu_rr(a, ALU_SUB, size, RAX, SCRATCH);
            break;
        case LN_SMAX: case LN_SMIN: case LN_UMAX: case LN_UMIN: {
            bool sign = op == LN_SMAX || op == LN_SMIN;
            widen(c, RAX, bits, size, sign);
            widen(c, RCX, bits, size, sign);
            alu_rr(a, ALU_CMP, size, RAX, RCX);
            cmov_rr(a, op == LN_SMAX ? CC_L : op == LN_SMIN ? CC_G : op == LN_UMAX ? CC_B : CC_A, size, RAX, RCX);
            break;
        }
        case LN_UADD_SAT: case LN_SADD_SAT: case LN_USUB_SAT: case LN_SSUB_SAT: saturating(c, op, bits, size); break;
        case LN_UADD_O: case LN_SADD_O: case LN_USUB_O: case LN_SSUB_O: case LN_UMUL_O: case LN_SMUL_O: overflowing(c, op, bits, size); break;
        case LN_CTPOP:
            widen(c, RAX, bits, size, false);
            if (has_feature(c, FA_POPCNT)) x_rr(a, x_size(X_POPCNT, size), RAX, RAX);
            else count_bits(c, size);
            break;
        case LN_CTLZ:
            widen(c, RAX, bits, size, false);
            mov_ri(a, SCRATCH, 0xFFFFFFFF);
            x_rr(a, x_size(X_BSR, size), RCX, RAX);
            cmov_rr(a, CC_E, 4, RCX, SCRATCH);
            mov_ri(a, RAX, bits - 1);
            alu_rr(a, ALU_SUB, 4, RAX, RCX);
            break;
        case LN_CTTZ:
            widen(c, RAX, bits, size, false);
            mov_ri(a, SCRATCH, bits);
            x_rr(a, x_size(X_BSF, size), RAX, RAX);
            cmov_rr(a, CC_E, 4, RAX, SCRATCH);
            break;
        case LN_BSWAP:
            bswap_r(a, size, RAX);
            if (bits != size * 8) shift_ri(a, SH_SHR, size, RAX, static_cast<u8>(size * 8 - bits));
            break;
        case LN_BITREVERSE: reverse_bits(c, bits, size); break;
        case LN_FSHL: case LN_FSHR: funnel(c, op == LN_FSHL, bits, size); break;
        default: cg_fail(c, "an integer operation (kind %u)", op); break;
    }
}

namespace {

struct LibraryName {
    u8 op;
    const char* name;  // of the double one; the float one has an f after it
};
constexpr LibraryName LIBRARY[] = {
    {OP_FREM, "fmod"}, {LN_FMA, "fma"}, {LN_TRUNC, "trunc"}, {LN_FLOOR, "floor"}, {LN_CEIL, "ceil"}, {LN_ROUND, "round"},
    {LN_ROUNDEVEN, "roundeven"}, {LN_RINT, "rint"}, {LN_NEARBYINT, "nearbyint"}, {LN_MAXNUM, "fmax"}, {LN_MINNUM, "fmin"},
    {LN_POW, "pow"}, {LN_EXP, "exp"}, {LN_EXP2, "exp2"}, {LN_EXP10, "exp10"}, {LN_LOG, "log"}, {LN_LOG2, "log2"}, {LN_LOG10, "log10"},
    {LN_SIN, "sin"}, {LN_COS, "cos"}, {LN_TAN, "tan"}, {LN_ASIN, "asin"}, {LN_ACOS, "acos"}, {LN_ATAN, "atan"}, {LN_SINH, "sinh"},
    {LN_COSH, "cosh"}, {LN_TANH, "tanh"}, {LN_ATAN2, "atan2"}, {LN_LDEXP, "ldexp"},
};

u32 fp_operands(u32 op) {
    switch (op) {
        case LN_FMULADD: case LN_FMA: return 3;
        case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FREM: case OP_FCMP: case LN_COPYSIGN: case LN_MAXIMUM: case LN_MINIMUM: case LN_MAXNUM: case LN_MINNUM: case LN_POW: case LN_ATAN2: return 2;
        default: return 1;
    }
}

}  // namespace

void lane_fp(FnCg* c, u32 op, u32 sub, u8 kind) {
    Asm* a = &c->a;
    if (kind == TY_HALF) {
        if (op == OP_FNEG || op == LN_FABS) {
            x_rr(a, X_MOVD_FROM_XMM, XMM0, RAX);
            alu_ri(a, op == OP_FNEG ? ALU_XOR : ALU_AND, 4, RAX, op == OP_FNEG ? 0x8000 : 0x7FFF);
            x_rr(a, X_MOVD_TO_XMM, XMM0, RAX);
            return;
        }
        // In float, a call for each operand and one for the result.
        u32 n = fp_operands(op);
        i32 slots = frame_alloc(c, 16, 16);
        mov_mr(a, 4, frame_mem(c, slots + 12), RDX);
        for (u32 k = 1; k < n; k++) x_store(a, 4, frame_mem(c, slots + static_cast<i32>(4 * k)), static_cast<Reg>(XMM0 + k));
        for (u32 k = 0; k < n; k++) {
            if (k) x_load(a, 4, XMM0, frame_mem(c, slots + static_cast<i32>(4 * k)));
            extend_half(c);
            x_store(a, 4, frame_mem(c, slots + static_cast<i32>(4 * k)), XMM0);
        }
        for (u32 k = 0; k < n; k++) x_load(a, 4, static_cast<Reg>(XMM0 + k), frame_mem(c, slots + static_cast<i32>(4 * k)));
        mov_rm(a, 4, RDX, frame_mem(c, slots + 12));
        lane_fp(c, op, sub, TY_FLOAT);
        if (op != OP_FCMP) round_to_half(c);
        return;
    }
    u32 size = kind == TY_DOUBLE ? 8 : 4;
    Enc scalar = size == 8 ? E_F2 : E_F3;
    const u64 sign = size == 8 ? 0x8000000000000000 : 0x8000000080000000;
    switch (op) {
        case OP_FADD: x_rr(a, X_ADDPS | scalar, XMM0, XMM1); return;
        case OP_FSUB: x_rr(a, X_SUBPS | scalar, XMM0, XMM1); return;
        case OP_FMUL: x_rr(a, X_MULPS | scalar, XMM0, XMM1); return;
        case OP_FDIV: x_rr(a, X_DIVPS | scalar, XMM0, XMM1); return;
        case OP_FNEG: x_ro(c, X_XORPS, XMM0, splat(c, sign)); return;
        case LN_FABS: x_ro(c, X_ANDPS, XMM0, splat(c, ~sign)); return;
        case LN_COPYSIGN:
            x_ro(c, X_ANDPS, XMM0, splat(c, ~sign));
            x_ro(c, X_ANDPS, XMM1, splat(c, sign));
            x_rr(a, X_ORPS, XMM0, XMM1);
            return;
        case LN_SQRT: x_rr(a, X_SQRTPS | scalar, XMM0, XMM0); return;
        case LN_CANONICALIZE: {
            u64 one = size == 8 ? 0x3FF0000000000000 : 0x3F800000;
            x_rm(a, X_MULPS | scalar, XMM0, pool_mem(pool_bytes(c, &one, size, size)));
            return;
        }
        case LN_FMULADD:
            x_rr(a, X_MULPS | scalar, XMM0, XMM1);
            x_rr(a, X_ADDPS | scalar, XMM0, XMM2);
            return;
        case OP_FCMP: flags_to_reg(c, fp_compare_flags(c, sub, size, XMM0, XMM1), RAX); return;
        case LN_MAXIMUM: case LN_MINIMUM: {
            // Unlike maxnum: a NaN is the result, and -0 is less than 0. The instruction does neither.
            u32 differ = asm_label(a), nan = asm_label(a), end = asm_label(a);
            x_rr(a, size == 8 ? X_UCOMISD : X_UCOMISS, XMM0, XMM1);
            jcc_to(a, CC_P, nan);
            jcc_to(a, CC_NE, differ);
            x_rr(a, op == LN_MAXIMUM ? X_ANDPS : X_ORPS, XMM0, XMM1);
            jmp_to(a, end);
            asm_bind(a, nan);
            x_rr(a, X_ADDPS | scalar, XMM0, XMM1);
            jmp_to(a, end);
            asm_bind(a, differ);
            x_rr(a, (op == LN_MAXIMUM ? X_MAXPS : X_MINPS) | scalar, XMM0, XMM1);
            asm_bind(a, end);
            return;
        }
        case LN_POWI: call_runtime(c, size == 8 ? "__powidf2" : "__powisf2"); return;
        default: break;
    }
    for (const LibraryName& entry : LIBRARY) {
        if (entry.op != op) continue;
        char name[16] = {};
        snprintf(name, sizeof(name), "%s%s", entry.name, size == 8 ? "" : "f");
        call_runtime(c, name);
        return;
    }
    cg_fail(c, "a floating-point operation (kind %u)", op);
}

void lane_cast(FnCg* c, u32 op, TypeId from_type, TypeId to_type) {
    Asm* a = &c->a;
    const TyInfo from = type_info(c, from_type), to = type_info(c, to_type);
    switch (op) {
        case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_PTRTOINT: case OP_INTTOPTR:
            if (to.bits > from.bits) extend_reg(c, RAX, RAX, from.bits, op == OP_SEXT, to.size);
            return;
        case OP_FPEXT: case OP_FPTRUNC:
            if (from.kind == TY_HALF) {
                extend_half(c);
                if (to.size == 8) x_rr(a, X_CVTSS2SD, XMM0, XMM0);
            } else if (to.kind == TY_HALF) {
                if (from.size == 8) call_runtime(c, "__truncdfhf2");
                else round_to_half(c);
            } else {
                x_rr(a, op == OP_FPEXT ? X_CVTSS2SD : X_CVTSD2SS, XMM0, XMM0);
            }
            return;
        case OP_FPTOSI: case OP_FPTOUI:
            if (from.kind == TY_HALF) extend_half(c);
            if (op == OP_FPTOUI && to.bits == 64) fp_to_u64(c, RAX, XMM0, from.size, RCX);
            else x_rr(a, (from.size == 8 ? X_CVTTSD2SI : X_CVTTSS2SI) | E_W, RAX, XMM0);
            return;
        case OP_SITOFP: case OP_UITOFP:
            x_rr(a, X_XORPS, XMM0, XMM0);
            if (op == OP_UITOFP && from.bits == 64) {
                u64_to_fp(c, XMM0, RAX, to.size, RCX);
            } else {
                extend_reg(c, RAX, RAX, from.bits, op == OP_SITOFP, 8);
                x_rr(a, (to.size == 8 ? X_CVTSI2SD : X_CVTSI2SS) | E_W, XMM0, RAX);
            }
            if (to.kind == TY_HALF) round_to_half(c);
            return;
        default: cg_fail(c, "a cast (instruction kind %u)", op); return;
    }
}

void gen_lanes(FnCg* c, u32 i, u32 op, u32 sub, const Operand* operands, const TypeId* types, u32 count) {
    const TypeId result = inst_result_type(c->m, c->f, &c->insts[i]);
    static constexpr Reg general[] = {RAX, RCX, RDX}, vector[] = {XMM0, XMM1, XMM2};
    // (A lane is worked on in a register. One that does not fit, such as an i128, is only loaded, stored and moved.)
    for (u32 k = 0; k <= count; k++) {
        const TypeId t = k < count ? types[k] : result;
        const TyInfo lane = type_info(c, is_vector(c, t) ? c->m->types[t].elem : t);
        if (lane.cls == C_XMM || lane.cls == C_GPR) continue;
        cg_fail(c, "an operation on a vector of elements of %u bits", lane.bits);
        return;
    }
    Mem in[3] = {};
    for (u32 k = 0; k < count; k++) in[k] = use_any_mem(c, operands[k], types[k]);
    for (u32 k = 0; k < count; k++) consume(c, operands[k]);
    spill_volatile(c);
    c->locked = c->taken = 0;
    bool in_reg = c->values[i].cls != C_MEM;
    Mem out = in_reg ? frame_mem(c, temp_slot(c, 16)) : def_mem(c, i);
    const VecInfo to = vec_info(c, result);
    bool cast = op >= OP_TRUNC && op <= OP_BITCAST;
    for (u32 lane = 0; lane < to.count && !c->failed; lane++) {
        for (u32 k = 0; k < count; k++) {
            bool each = is_vector(c, types[k]);
            TypeId t = each ? c->m->types[types[k]].elem : types[k];
            Mem at = each ? mem_plus(in[k], static_cast<i32>(lane * vec_info(c, types[k]).stride)) : in[k];
            bool fp = type_info(c, t).cls == C_XMM;
            // (An integer beside floating-point operands is an exponent, in edx.)
            load_scalar(c, fp ? vector[k] : k == 1 && (op == LN_POWI || op == LN_LDEXP) ? RDX : general[k], at, t);
        }
        const VecInfo first = vec_info(c, types[0]);
        if (cast) lane_cast(c, op, first.elem, to.elem);
        else if (type_info(c, first.elem).cls == C_XMM) lane_fp(c, op, sub, first.kind);
        else lane_int(c, op, sub, first.bits);
        store_scalar(c, mem_plus(out, static_cast<i32>(lane * to.stride)), type_info(c, to.elem).cls == C_XMM ? XMM0 : RAX, to.elem);
    }
    if (in_reg) {
        Reg r = def_reg(c, i);
        x_load(&c->a, 16, r, out);
        if (to.bits == 1) spread_low_bits(c, r, to.stride);
        def_done(c, i);
    }
}

}  // namespace uc::be
