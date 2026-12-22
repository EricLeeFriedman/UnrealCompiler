// Integers of more than 64 bits. They are in the frame as whole 64-bit words, least significant
// first; the bits of the last word above the type's width are not defined, as in a register.
#include "backend/cg.h"

#include <bit>

namespace uc::be {

namespace {

Mem word(const Mem& m, u32 k) { return mem_plus(m, static_cast<i32>(8 * k)); }
u32 words_of(u32 bits) { return (bits + 63) / 64; }
Mem temp_words(FnCg* c, u32 n) { return frame_mem(c, temp_slot(c, max_of(8 * n, 16u))); }

// Makes the bits of `m` from `bits` up to `n` words zero, or copies of the top one.
void fill_above(FnCg* c, const Mem& m, u32 bits, u32 n, bool sign) {
    Asm* a = &c->a;
    u32 have = words_of(bits), top = bits & 63;
    if (top) {
        mov_rm(a, 8, SCRATCH, word(m, have - 1));
        shift_ri(a, SH_SHL, 8, SCRATCH, static_cast<u8>(64 - top));
        shift_ri(a, sign ? SH_SAR : SH_SHR, 8, SCRATCH, static_cast<u8>(64 - top));
        mov_mr(a, 8, word(m, have - 1), SCRATCH);
    }
    if (have >= n) return;
    if (sign) {
        if (!top) mov_rm(a, 8, SCRATCH, word(m, have - 1));
        shift_ri(a, SH_SAR, 8, SCRATCH, 63);
    }
    for (u32 k = have; k < n; k++) {
        if (sign) mov_mr(a, 8, word(m, k), SCRATCH);
        else mov_mi(a, 8, word(m, k), 0);
    }
}

// The operand in a place of its own of `n` words, extended to all of them.
Mem extended(FnCg* c, Operand o, TypeId t, u32 n, bool sign) {
    const TyInfo ti = type_info(c, t);
    Mem to = temp_words(c, max_of(n, words_of(ti.bits)));
    copy_mem(c, to, use_mem(c, o, t), ti.cell);
    fill_above(c, to, ti.bits, n, sign);
    return to;
}

// (SCRATCH moves the words, which leaves the carry alone.)
void add_words(FnCg* c, const Mem& to, const Mem& x, const Mem& y, u32 n, bool sub) {
    Asm* a = &c->a;
    for (u32 k = 0; k < n; k++) {
        mov_rm(a, 8, SCRATCH, word(x, k));
        alu_rm(a, sub ? (k ? ALU_SBB : ALU_SUB) : (k ? ALU_ADC : ALU_ADD), 8, SCRATCH, word(y, k));
        mov_mr(a, 8, word(to, k), SCRATCH);
    }
}

// The low `n` words of x * y, in `to`, which is neither. Changes rax and rdx.
void mul_words(FnCg* c, const Mem& to, const Mem& x, const Mem& y, u32 n) {
    Asm* a = &c->a;
    for (u32 k = 0; k < n; k++) mov_mi(a, 8, word(to, k), 0);
    for (u32 j = 0; j < n; j++) {
        // SCRATCH carries from word to word.
        alu_rr(a, ALU_XOR, 4, SCRATCH, SCRATCH);
        for (u32 k = 0; j + k < n; k++) {
            mov_rm(a, 8, RAX, word(x, k));
            unary_m(a, UN_MUL, 8, word(y, j));
            alu_rr(a, ALU_ADD, 8, RAX, SCRATCH);
            alu_ri(a, ALU_ADC, 8, RDX, 0);
            alu_mr(a, ALU_ADD, 8, word(to, j + k), RAX);
            alu_ri(a, ALU_ADC, 8, RDX, 0);
            mov_rr(a, 8, SCRATCH, RDX);
        }
    }
}

// ZF: are they equal? Changes `use`.
void equal_words(FnCg* c, const Mem& x, const Mem& y, u32 n, Reg use) {
    Asm* a = &c->a;
    for (u32 k = 0; k < n; k++) {
        Reg r = k ? SCRATCH : use;
        mov_rm(a, 8, r, word(x, k));
        alu_rm(a, ALU_XOR, 8, r, word(y, k));
        if (k) alu_rr(a, ALU_OR, 8, use, SCRATCH);
    }
}

// The flags of x - y in whole words: CC_B, CC_AE, CC_L and CC_GE say what they always do.
void compare_words(FnCg* c, const Mem& x, const Mem& y, u32 n) {
    Asm* a = &c->a;
    for (u32 k = 0; k < n; k++) {
        mov_rm(a, 8, SCRATCH, word(x, k));
        alu_rm(a, k ? ALU_SBB : ALU_CMP, 8, SCRATCH, word(y, k));
    }
}

// A runtime function of integers of 128 bits: operands by address, the result in xmm0.
void call_128(FnCg* c, const char* name, const Mem* x, const Mem* y) {
    spill_volatile(c);
    c->locked = c->taken = 0;
    if (x) lea(&c->a, RCX, *x);
    if (y) lea(&c->a, RDX, *y);
    call_runtime(c, name);
}

// (An operand of a call is in the frame, where the callee may write to it.)
Mem in_frame(FnCg* c, const Mem& m, u32 size) {
    if (m.kind == MEM_BASE) return m;
    Mem to = temp_words(c, (size + 7) / 8);
    copy_mem(c, to, m, size);
    return to;
}

// to = x shifted by a number of bits known here.
void shift_const(FnCg* c, const Mem& to, const Mem& x, u32 n, u32 op, u32 by) {
    Asm* a = &c->a;
    u32 skip = by / 64, bits = by % 64;
    Reg high = take_g(c), low = take_g(c);
    if (op == OP_SHL) {
        for (u32 k = n; k-- > 0;) {
            if (k < skip) {
                mov_mi(a, 8, word(to, k), 0);
                continue;
            }
            mov_rm(a, 8, high, word(x, k - skip));
            if (bits && k > skip) {
                mov_rm(a, 8, low, word(x, k - skip - 1));
                shld_ri(a, 8, high, low, static_cast<u8>(bits));
            } else if (bits) {
                shift_ri(a, SH_SHL, 8, high, static_cast<u8>(bits));
            }
            mov_mr(a, 8, word(to, k), high);
        }
        return;
    }
    bool sign = op == OP_ASHR;
    for (u32 k = 0; k < n; k++) {
        if (k + skip >= n) {
            if (sign) {
                mov_rm(a, 8, low, word(x, n - 1));
                shift_ri(a, SH_SAR, 8, low, 63);
                mov_mr(a, 8, word(to, k), low);
            } else {
                mov_mi(a, 8, word(to, k), 0);
            }
            continue;
        }
        mov_rm(a, 8, low, word(x, k + skip));
        if (bits && k + skip + 1 < n) {
            mov_rm(a, 8, high, word(x, k + skip + 1));
            shrd_ri(a, 8, low, high, static_cast<u8>(bits));
        } else if (bits) {
            shift_ri(a, sign ? SH_SAR : SH_SHR, 8, low, static_cast<u8>(bits));
        }
        mov_mr(a, 8, word(to, k), low);
    }
}

// to = x shifted by rcx bits (fewer than the width). `x` is read at the byte the shift starts at,
// from a copy with the words that come in beside it; what is left is a shift of fewer than 8 bits.
void shift_variable(FnCg* c, const Mem& to, const Mem& x, u32 n, u32 op) {
    Asm* a = &c->a;
    Mem wide = temp_words(c, 2 * n + 1);
    u32 at = op == OP_SHL ? n + 1 : 0;
    copy_mem(c, word(wide, at), x, 8 * n);
    if (op == OP_SHL) zero_mem(c, wide, 8 * (n + 1));
    else fill_above(c, wide, 64 * n, 2 * n + 1, op == OP_ASHR);
    Reg place = take_g(c), high = take_g(c);
    mov_rr(a, 4, place, RCX);
    shift_ri(a, SH_SHR, 4, place, 3);
    alu_ri(a, ALU_AND, 4, RCX, 7);
    if (op == OP_SHL) unary_r(a, UN_NEG, 8, place);
    lea(a, SCRATCH, word(wide, at));
    alu_rr(a, ALU_ADD, 8, place, SCRATCH);
    for (u32 k = 0; k < n; k++) {
        i32 disp = static_cast<i32>(8 * k);
        if (op == OP_SHL) {
            mov_rm(a, 8, high, mem_base(place, disp));
            mov_rm(a, 8, SCRATCH, mem_base(place, disp - 8));
            shld_cl(a, 8, high, SCRATCH);
        } else {
            mov_rm(a, 8, high, mem_base(place, disp));
            mov_rm(a, 8, SCRATCH, mem_base(place, disp + 8));
            shrd_cl(a, 8, high, SCRATCH);
        }
        mov_mr(a, 8, word(to, k), high);
    }
}

// Long division a bit at a time, for what is wider than the runtime's functions: `x` becomes the
// quotient and `rest` the remainder. Both of `n` words, without a sign.
void divide_words(FnCg* c, const Mem& x, const Mem& y, const Mem& rest, u32 n) {
    Asm* a = &c->a;
    zero_mem(c, rest, 8 * n);
    Reg count = take_g(c), carry = take_g(c);
    mov_ri(a, count, 64 * n);
    u32 again = asm_label(a), next = asm_label(a);
    asm_bind(a, again);
    // rest:x moves up a bit.
    for (u32 k = 0; k < 2 * n; k++) {
        Mem at = k < n ? word(x, k) : word(rest, k - n);
        mov_rm(a, 8, SCRATCH, at);
        alu_rr(a, k ? ALU_ADC : ALU_ADD, 8, SCRATCH, SCRATCH);
        mov_mr(a, 8, at, SCRATCH);
    }
    setcc(a, CC_B, carry);
    // Where the divisor fits, it goes in once. (With a bit pushed out of rest, it does.)
    u32 fits = asm_label(a);
    test_rr(a, 1, carry, carry);
    jcc_to(a, CC_NE, fits);
    compare_words(c, rest, y, n);
    jcc_to(a, CC_B, next);
    asm_bind(a, fits);
    add_words(c, rest, rest, y, n, true);
    alu_mi(a, ALU_OR, 8, x, 1);
    asm_bind(a, next);
    alu_ri(a, ALU_SUB, 4, count, 1);
    jcc_to(a, CC_NE, again);
}

// m = -m when the word at `sign_of` (a copy of a top word) is negative.
void negate_if(FnCg* c, const Mem& m, u32 n, const Mem& sign_of) {
    Asm* a = &c->a;
    u32 skip = asm_label(a);
    alu_mi(a, ALU_CMP, 8, sign_of, 0);
    jcc_to(a, CC_GE, skip);
    for (u32 k = 0; k < n; k++) {
        mov_ri(a, SCRATCH, 0);
        alu_rm(a, k ? ALU_SBB : ALU_SUB, 8, SCRATCH, word(m, k));
        mov_mr(a, 8, word(m, k), SCRATCH);
    }
    asm_bind(a, skip);
}

void divide(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    bool sign = inst.op == OP_SDIV || inst.op == OP_SREM, rest_wanted = inst.op == OP_UREM || inst.op == OP_SREM;
    u32 n = words_of(ti.bits);
    Mem x = extended(c, inst.a, inst.type, n, sign), y = extended(c, inst.b, inst.type, n, sign);
    consume(c, inst.a);
    consume(c, inst.b);
    if (n == 2) {
        call_128(c, inst.op == OP_SDIV ? "__divti3" : inst.op == OP_UDIV ? "__udivti3" : inst.op == OP_SREM ? "__modti3" : "__umodti3", &x, &y);
        x_store(a, 16, def_mem(c, i), XMM0);
        return;
    }
    Mem signs = temp_words(c, 2), rest = temp_words(c, n);
    if (sign) {
        // The remainder has the sign of x, the quotient the product of both.
        mov_rm(a, 8, SCRATCH, word(x, n - 1));
        mov_mr(a, 8, signs, SCRATCH);
        alu_rm(a, ALU_XOR, 8, SCRATCH, word(y, n - 1));
        mov_mr(a, 8, word(signs, 1), SCRATCH);
        negate_if(c, x, n, signs);
        negate_if(c, y, n, word(y, n - 1));
    }
    divide_words(c, x, y, rest, n);
    if (sign) negate_if(c, rest_wanted ? rest : x, n, rest_wanted ? signs : word(signs, 1));
    copy_mem(c, def_mem(c, i), rest_wanted ? rest : x, 8 * n);
}

}  // namespace

Mem wide_operand(FnCg* c, Operand o, TypeId t, bool sign) {
    const TyInfo ti = type_info(c, t);
    if (!(ti.bits & 63)) return use_mem(c, o, t);
    return extended(c, o, t, words_of(ti.bits), sign);
}

void gen_wide_binary(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    u32 n = words_of(ti.bits);
    switch (inst.op) {
        case OP_ADD: case OP_SUB: {
            Mem x = use_mem(c, inst.a, inst.type), y = use_mem(c, inst.b, inst.type);
            add_words(c, def_mem(c, i), x, y, n, inst.op == OP_SUB);
            break;
        }
        case OP_AND: case OP_OR: case OP_XOR: {
            Mem x = use_mem(c, inst.a, inst.type), y = use_mem(c, inst.b, inst.type), to = def_mem(c, i);
            for (u32 k = 0; k < n; k++) {
                mov_rm(a, 8, SCRATCH, word(x, k));
                alu_rm(a, inst.op == OP_AND ? ALU_AND : inst.op == OP_OR ? ALU_OR : ALU_XOR, 8, SCRATCH, word(y, k));
                mov_mr(a, 8, word(to, k), SCRATCH);
            }
            break;
        }
        case OP_MUL: {
            claim(c, RAX);
            claim(c, RDX);
            Mem x = use_mem(c, inst.a, inst.type), y = use_mem(c, inst.b, inst.type);
            mul_words(c, def_mem(c, i), x, y, n);
            break;
        }
        case OP_SHL: case OP_LSHR: case OP_ASHR: {
            Mem x = inst.op == OP_SHL ? use_mem(c, inst.a, inst.type) : wide_operand(c, inst.a, inst.type, inst.op == OP_ASHR);
            // (The amount is less than the width, so it is all in the low 32 bits.)
            u64 by = 0;
            bool known = op_kind(inst.b) == OPK_IMM;
            if (known) {
                by = static_cast<u64>(op_imm_value(inst.b));
            } else if (op_kind(inst.b) == OPK_CONST) {
                const Const k = c->m->consts[op_payload(inst.b)];
                known = true;
                if (k.kind == CK_INT) by = k.bits;
                else if (k.kind == CK_BIGINT) by = c->m->words[static_cast<u32>(k.bits)];
            }
            if (known) {
                shift_const(c, def_mem(c, i), x, n, inst.op, static_cast<u32>(by % ti.bits));
            } else {
                claim(c, RCX);
                mov_rm(a, 4, RCX, use_mem(c, inst.b, inst.type));
                if (is_pow2(ti.bits)) alu_ri(a, ALU_AND, 4, RCX, static_cast<i32>(ti.bits - 1));
                shift_variable(c, def_mem(c, i), x, n, inst.op);
            }
            break;
        }
        default: divide(c, i, inst); return;
    }
    consume(c, inst.a);
    consume(c, inst.b);
}

Flags gen_wide_compare(FnCg* c, const Inst& inst) {
    const TyInfo ti = type_info(c, inst.type);
    u32 n = words_of(ti.bits);
    u8 predicate = inst.sub;
    bool sign = predicate >= P_SGT;
    Mem x = wide_operand(c, inst.a, inst.type, sign), y = wide_operand(c, inst.b, inst.type, sign);
    consume(c, inst.a);
    consume(c, inst.b);
    Cond cc = CC_E;
    if (predicate == P_EQ || predicate == P_NE) {
        equal_words(c, x, y, n, take_g(c));
        cc = predicate == P_EQ ? CC_E : CC_NE;
    } else {
        bool swap = predicate == P_UGT || predicate == P_ULE || predicate == P_SGT || predicate == P_SLE;
        compare_words(c, swap ? y : x, swap ? x : y, n);
        bool less = predicate == P_UGT || predicate == P_ULT || predicate == P_SGT || predicate == P_SLT;
        cc = sign ? (less ? CC_L : CC_GE) : (less ? CC_B : CC_AE);
    }
    return Flags{cc, cc, FL_ONE};
}

void gen_wide_cast(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const TyInfo to_type = type_info(c, inst.type), from_type = type_info(c, inst.b);
    switch (inst.op) {
        case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_PTRTOINT: case OP_INTTOPTR: {
            if (to_type.cls == C_GPR) {
                Mem from = use_mem(c, inst.a, inst.b);
                consume(c, inst.a);
                Reg to = def_reg(c, i);
                mov_rm(a, to_type.size, to, from);
                def_done(c, i, to_type.bits == 32 ? VF_ZX : u8{0});
                return;
            }
            u32 n = words_of(to_type.bits);
            bool sign = inst.op == OP_SEXT;
            if (from_type.cls == C_MEM) {
                Mem from = use_mem(c, inst.a, inst.b), to = def_mem(c, i);
                copy_mem(c, to, from, min_of(to_type.cell, from_type.cell));
                if (to_type.bits > from_type.bits) fill_above(c, to, from_type.bits, n, sign);
                consume(c, inst.a);
                return;
            }
            Reg x = use_reg(c, inst.a, inst.b);
            Mem to = def_mem(c, i);
            extend_reg(c, SCRATCH, x, from_type.bits, sign, 8);
            mov_mr(a, 8, to, SCRATCH);
            if (sign) shift_ri(a, SH_SAR, 8, SCRATCH, 63);
            for (u32 k = 1; k < n; k++) {
                if (sign) mov_mr(a, 8, word(to, k), SCRATCH);
                else mov_mi(a, 8, word(to, k), 0);
            }
            consume(c, inst.a);
            return;
        }
        case OP_BITCAST: gen_bitcast(c, i, inst); return;
        case OP_SITOFP: case OP_UITOFP: {
            bool sign = inst.op == OP_SITOFP;
            if (from_type.bits > 128) {
                cg_fail(c, "an integer of %u bits to floating point", from_type.bits);
                return;
            }
            Mem x = in_frame(c, extended(c, inst.a, inst.b, 2, sign), 16);
            consume(c, inst.a);
            bool wide = to_type.size == 8;
            call_128(c, sign ? (wide ? "__floattidf" : "__floattisf") : (wide ? "__floatuntidf" : "__floatuntisf"), &x, nullptr);
            if (to_type.kind == TY_HALF) call_runtime(c, "__truncsfhf2");
            c->taken = c->locked = reg_bit(XMM0);
            def_from(c, i, XMM0);
            return;
        }
        case OP_FPTOSI: case OP_FPTOUI: {
            if (to_type.bits > 128) {
                cg_fail(c, "floating point to an integer of %u bits", to_type.bits);
                return;
            }
            bool sign = inst.op == OP_FPTOSI, wide = from_type.size == 8;
            load_fixed(c, XMM0, inst.a, inst.b);
            consume(c, inst.a);
            spill_volatile(c);
            if (from_type.kind == TY_HALF) call_runtime(c, "__extendhfsf2");
            call_runtime(c, sign ? (wide ? "__fixdfti" : "__fixsfti") : (wide ? "__fixunsdfti" : "__fixunssfti"));
            c->taken = c->locked = 0;
            x_store(a, 16, def_mem(c, i), XMM0);
            return;
        }
        default: cg_fail(c, "a cast of a wide integer (instruction kind %u)", inst.op); return;
    }
}

bool gen_wide_intrinsic(FnCg* c, u32 i, const Inst& inst, u32 op, const CallArg* args) {
    Asm* a = &c->a;
    TypeId t = args[0].type;
    const TyInfo ti = type_info(c, t);
    u32 bits = ti.bits, n = words_of(bits);
    Operand p = args[0].value, q = 0;
    // The few that work in registers have them to themselves.
    auto finish = [&]() {
        consume(c, p);
        if (q) consume(c, q);
    };
    switch (op) {
        case LN_ABS: {
            Mem x = extended(c, p, t, n, true);
            negate_if(c, x, n, word(x, n - 1));
            copy_mem(c, def_mem(c, i), x, 8 * n);
            finish();
            return true;
        }
        case LN_SMAX: case LN_SMIN: case LN_UMAX: case LN_UMIN: {
            q = args[1].value;
            bool sign = op == LN_SMAX || op == LN_SMIN;
            Mem x = wide_operand(c, p, t, sign), y = wide_operand(c, q, t, sign), to = def_mem(c, i);
            u32 other = asm_label(a), done = asm_label(a);
            compare_words(c, x, y, n);
            bool less = op == LN_SMIN || op == LN_UMIN;
            Cond below = sign ? CC_L : CC_B;
            jcc_to(a, less ? below : cond_not(below), other);
            copy_mem(c, to, y, 8 * n);
            jmp_to(a, done);
            asm_bind(a, other);
            copy_mem(c, to, x, 8 * n);
            asm_bind(a, done);
            finish();
            return true;
        }
        case LN_CTPOP: case LN_CTTZ: case LN_CTLZ: {
            Mem x = extended(c, p, t, n, false);
            finish();
            spill_volatile(c);
            c->locked = c->taken = 0;
            Mem to = def_mem(c, i);
            if (op == LN_CTPOP) {
                alu_rr(a, ALU_XOR, 4, RCX, RCX);
                for (u32 k = 0; k < n; k++) {
                    mov_rm(a, 8, RAX, word(x, k));
                    lane_int(c, LN_CTPOP, 0, 64);
                    alu_rr(a, ALU_ADD, 4, RCX, RAX);
                }
                mov_rr(a, 4, RAX, RCX);
            } else {
                // The first word that is not zero, from the end that is counted from.
                u32 done = asm_label(a);
                for (u32 k = 0; k < n; k++) {
                    u32 next = asm_label(a), w = op == LN_CTTZ ? k : n - 1 - k;
                    mov_rm(a, 8, SCRATCH, word(x, w));
                    test_rr(a, 8, SCRATCH, SCRATCH);
                    jcc_to(a, CC_E, next);
                    if (op == LN_CTTZ) {
                        x_rr(a, X_BSF | E_W, RAX, SCRATCH);
                        if (w) alu_ri(a, ALU_ADD, 4, RAX, static_cast<i32>(64 * w));
                    } else {
                        x_rr(a, X_BSR | E_W, RCX, SCRATCH);
                        mov_ri(a, RAX, bits - 1 - 64 * w);
                        alu_rr(a, ALU_SUB, 4, RAX, RCX);
                    }
                    jmp_to(a, done);
                    asm_bind(a, next);
                }
                mov_ri(a, RAX, bits);
                asm_bind(a, done);
            }
            mov_mr(a, 8, to, RAX);
            for (u32 k = 1; k < n; k++) mov_mi(a, 8, word(to, k), 0);
            return true;
        }
        case LN_BSWAP: case LN_BITREVERSE: {
            Mem x = use_mem(c, p, t);
            finish();
            spill_volatile(c);
            c->locked = c->taken = 0;
            u32 above = 64 * n - bits;
            Mem to = above ? temp_words(c, n) : def_mem(c, i);
            for (u32 k = 0; k < n; k++) {
                mov_rm(a, 8, RAX, word(x, k));
                lane_int(c, op, 0, 64);
                mov_mr(a, 8, word(to, n - 1 - k), RAX);
            }
            if (above) shift_const(c, def_mem(c, i), to, n, OP_LSHR, above);
            return true;
        }
        case LN_FSHL: case LN_FSHR: {
            // Both halves in one number of twice the width.
            if (bits & 63) return false;
            q = args[1].value;
            Operand by = args[2].value;
            Mem both = temp_words(c, 2 * n), out = temp_words(c, 2 * n);
            copy_mem(c, both, use_mem(c, q, t), 8 * n);
            copy_mem(c, word(both, n), use_mem(c, p, t), 8 * n);
            claim(c, RCX);
            if (is_pow2(bits)) {
                mov_rm(a, 4, RCX, use_mem(c, by, t));
                alu_ri(a, ALU_AND, 4, RCX, static_cast<i32>(bits - 1));
            } else {
                return false;
            }
            shift_variable(c, out, both, 2 * n, op == LN_FSHL ? OP_SHL : OP_LSHR);
            copy_mem(c, def_mem(c, i), op == LN_FSHL ? word(out, n) : out, 8 * n);
            finish();
            consume(c, by);
            return true;
        }
        case LN_UADD_O: case LN_SADD_O: case LN_USUB_O: case LN_SSUB_O: case LN_UMUL_O: case LN_SMUL_O:
        case LN_UADD_SAT: case LN_SADD_SAT: case LN_USUB_SAT: case LN_SSUB_SAT: {
            // The exact result, in more words than the type has, against itself cut to the type.
            q = args[1].value;
            bool sign = op == LN_SADD_O || op == LN_SSUB_O || op == LN_SMUL_O || op == LN_SADD_SAT || op == LN_SSUB_SAT;
            bool mul = op == LN_UMUL_O || op == LN_SMUL_O;
            bool sub = op == LN_USUB_O || op == LN_SSUB_O || op == LN_USUB_SAT || op == LN_SSUB_SAT;
            u32 wide = mul ? 2 * n : words_of(bits + 1);
            claim(c, RAX);
            claim(c, RDX);
            Mem x = extended(c, p, t, wide, sign), y = extended(c, q, t, wide, sign), exact = temp_words(c, wide), cut = temp_words(c, wide);
            if (mul) mul_words(c, exact, x, y, wide);
            else add_words(c, exact, x, y, wide, sub);
            copy_mem(c, cut, exact, 8 * n);
            fill_above(c, cut, bits, wide, sign);
            equal_words(c, exact, cut, wide, RAX);
            finish();
            Mem to = def_mem(c, i);
            if (op >= LN_UADD_O && op <= LN_SMUL_O) {
                setcc(a, CC_NE, RAX);
                copy_mem(c, to, cut, ti.store);
                mov_mr(a, 1, mem_plus(to, static_cast<i32>(type_member_offset(c->m, inst.type, 1))), RAX);
                return true;
            }
            u32 fits = asm_label(a);
            copy_mem(c, to, cut, 8 * n);
            jcc_to(a, CC_E, fits);
            if (!sign) {
                for (u32 k = 0; k < n; k++) mov_mi(a, 8, word(to, k), sub ? 0 : -1);
            } else {
                // The largest when it went over, the smallest when it went under.
                mov_rm(a, 8, SCRATCH, word(exact, wide - 1));
                shift_ri(a, SH_SAR, 8, SCRATCH, 63);
                unary_r(a, UN_NOT, 8, SCRATCH);
                for (u32 k = 0; k + 1 < n; k++) mov_mr(a, 8, word(to, k), SCRATCH);
                mov_ri(a, RAX, u64{1} << ((bits - 1) & 63));
                alu_rr(a, ALU_XOR, 8, RAX, SCRATCH);
                mov_mr(a, 8, word(to, n - 1), RAX);
            }
            asm_bind(a, fits);
            return true;
        }
        default: return false;
    }
}

}  // namespace uc::be
