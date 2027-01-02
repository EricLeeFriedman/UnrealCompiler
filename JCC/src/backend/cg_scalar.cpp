// Arithmetic, compares, casts and selects of values that fit a register.
#include "backend/cg.h"

#include <bit>
#include <utility>

namespace uc::be {

void extend_reg(FnCg* c, Reg to, Reg from, u32 bits, bool sign, u32 size) {
    Asm* a = &c->a;
    if (bits == 8) {
        x_rr(a, x_size(sign ? X_MOVSX8 : X_MOVZX8, sign ? size : 4), to, from);
    } else if (bits == 16) {
        x_rr(a, x_size(sign ? X_MOVSX16 : X_MOVZX16, sign ? size : 4), to, from);
    } else if (bits == 32) {
        if (sign && size == 8 && to == RAX && from == RAX) cdqe(a);
        else if (sign && size == 8) x_rr(a, X_MOVSXD, to, from);
        else mov_rr(a, 4, to, from);
    } else if (bits >= 64) {
        if (to != from) mov_rr(a, 8, to, from);
    } else if (!sign && bits < 32) {
        if (to != from) mov_rr(a, 4, to, from);
        alu_ri(a, ALU_AND, 4, to, static_cast<i32>((1u << bits) - 1));
    } else {
        u32 width = bits < 32 && size == 4 ? 32 : 64;
        if (to != from) mov_rr(a, width / 8, to, from);
        shift_ri(a, SH_SHL, width / 8, to, static_cast<u8>(width - bits));
        shift_ri(a, sign ? SH_SAR : SH_SHR, width / 8, to, static_cast<u8>(width - bits));
    }
}

// ---- integers -------------------------------------------------------------------------------------

namespace {

// `to` = x op y, where `to` may be either.
// The flags say whether `r`, just written, is zero.
void sets_zero_flag(FnCg* c, u32 size, Reg r) {
    c->flags_at = asm_at(&c->a);
    c->flags_size = size;
    c->flags_of = r;
}

void alu_three(FnCg* c, Alu op, u32 size, Reg to, Reg x, Reg y) {
    Asm* a = &c->a;
    if (to == y && to != x) {
        if (op != ALU_SUB) {
            alu_rr(a, op, size, to, x);
            sets_zero_flag(c, size, to);
            return;
        }
        mov_rr(a, size, SCRATCH, y);
        y = SCRATCH;
    }
    if (to != x && op == ALU_ADD && size >= 4) {
        x_rm(a, size == 8 ? X_LEA : 0x8D, to, mem_index(x, y, 0, 0));
        return;
    }
    if (to != x) mov_rr(a, size, to, x);
    alu_rr(a, op, size, to, y);
    sets_zero_flag(c, size, to);
}

void gen_shift(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    Shift op = inst.op == OP_SHL ? SH_SHL : inst.op == OP_LSHR ? SH_SHR : SH_SAR;
    auto operand = [&]() {
        return inst.op == OP_SHL ? use_reg(c, inst.a, inst.type) : inst.op == OP_LSHR ? use_zext(c, inst.a, inst.type) : use_sext(c, inst.a, inst.type);
    };
    i64 by = 0;
    if (const_int(c, inst.b, inst.type, &by)) {
        Reg x = operand();
        consume(c, inst.a);
        Reg to = def_reg(c, i, x);
        const u8 count = static_cast<u8>(by & (ti.size * 8 - 1));
        if (op == SH_SHL && to != x && count && count <= 3) {
            // (Without a copy first.)
            x_rm(a, ti.size == 8 ? X_LEA : 0x8D, to, count == 1 ? mem_index(x, x, 0, 0) : mem_index(NO_REG, x, count, 0));
            def_done(c, i, ti.bits == 32 ? VF_ZX : u8{0});
            return;
        }
        if (to != x || (!count && ti.bits == 32)) mov_rr(a, ti.size, to, x);  // (for the zeroes above 32 bits, when nothing else makes them)
        if (count) shift_ri(a, op, ti.size, to, count);
        def_done(c, i, inst.op == OP_LSHR || ti.bits == 32 ? VF_ZX : u8{0});
        return;
    }
    load_fixed(c, RCX, inst.b, inst.type);
    if (ti.bits < 8) extend_reg(c, RCX, RCX, ti.bits, false, 4);
    i64 moved = 0;
    const bool constant = const_int(c, inst.a, inst.type, &moved) && ti.bits >= 32;
    // (It has its sign above its width, which is what "ashr" moves in; "lshr" wants zeroes there.)
    if (inst.op == OP_LSHR && ti.bits < 64) moved &= static_cast<i64>((u64{1} << ti.bits) - 1);
    Reg x = constant ? RCX : operand();
    consume(c, inst.a);
    consume(c, inst.b);
    Reg to = def_reg(c, i, x == RCX ? NO_REG : x);
    if (constant) mov_ri(a, to, ti.size == 4 ? static_cast<u32>(moved) : static_cast<u64>(moved));
    else if (to != x) mov_rr(a, ti.size, to, x);
    shift_rcl(a, op, ti.size, to);
    def_done(c, i, inst.op == OP_LSHR || ti.bits == 32 ? VF_ZX : u8{0});
}

// 2^(64 + shift) / by, whose quotient fits 64 bits: that is, by > 2^shift.
u64 divide_power(u32 shift, u64 by, u64* rest) {
    u64 left = u64{1} << shift, quotient = 0;
    for (u32 k = 0; k < 64; k++) {
        const bool over = left >> 63;
        left <<= 1;
        quotient <<= 1;
        if (over || left >= by) {
            left -= by;
            quotient |= 1;
        }
    }
    *rest = left;
    return quotient;
}

// x / by for a constant without dividing: the high half of x times 2^64 / by, rounded up, where the rounding
// is too small to show in the quotient (Granlund and Montgomery, 1994). x is in rax with 64 bits, extended.
// Leaves the quotient in rdx, and x in SCRATCH. `by` is neither 0 nor a power of 2; of a signed division, its magnitude.
void multiply_to_divide(FnCg* c, u64 by, u32 bits, bool sign) {
    Asm* a = &c->a;
    u64 rest = 0;
    mov_rr(a, 8, SCRATCH, RAX);
    if (bits <= 32) {
        mov_ri(a, RDX, divide_power(0, by, &rest) + 1);
        unary_r(a, sign ? UN_IMUL : UN_MUL, 8, RDX);
    } else {
        const u32 log = 63 - static_cast<u32>(std::countl_zero(by));
        u32 shift = sign ? log - 1 : log;
        u64 factor = divide_power(shift, by, &rest) + 1;
        const bool exact = by - rest <= u64{1} << (sign ? shift + 1 : shift);
        if (!exact && sign) factor = divide_power(++shift, by, &rest) + 1;
        if (!exact && !sign) {
            // The factor takes 65 bits: 2^64 and what is left of 2^(65 + log) / by. Its quotient is added without a carry out.
            const u64 half = divide_power(log, by, &rest);
            factor = half * 2 + (rest >= by - rest ? 1 : 0) + 1;
        }
        mov_ri(a, RDX, factor);
        unary_r(a, sign ? UN_IMUL : UN_MUL, 8, RDX);
        if (!exact && sign) alu_rr(a, ALU_ADD, 8, RDX, SCRATCH);  // (a factor of 2^63 and more was negative)
        if (!exact && !sign) {
            mov_rr(a, 8, RAX, SCRATCH);
            alu_rr(a, ALU_SUB, 8, RAX, RDX);
            shift_ri(a, SH_SHR, 8, RAX, 1);
            alu_rr(a, ALU_ADD, 8, RDX, RAX);
        }
        if (shift) shift_ri(a, sign ? SH_SAR : SH_SHR, 8, RDX, static_cast<u8>(shift));
    }
    if (sign) {  // towards zero
        mov_rr(a, 8, RAX, SCRATCH);
        shift_ri(a, SH_SHR, 8, RAX, 63);
        alu_rr(a, ALU_ADD, 8, RDX, RAX);
    }
}

// Signed division of 32 or 64 bits by plus or minus a power of 2: what a shift would round down is moved up first, when
// negative. The rest is what is above the multiple.
void gen_divide_power(FnCg* c, u32 i, const Inst& inst, u64 by, bool negative, bool rest) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    const Reg x = use_reg(c, inst.a, inst.type), t = take_g(c);
    lea(a, t, mem_base(x, static_cast<i32>(by - 1)));
    test_rr(a, ti.size, x, x);
    cmov_rr(a, CC_NS, ti.size, t, x);
    if (rest) {
        alu_ri(a, ALU_AND, ti.size, t, static_cast<i32>(0 - static_cast<u32>(by)));
        unary_r(a, UN_NEG, ti.size, t);
        alu_rr(a, ALU_ADD, ti.size, t, x);
    } else {
        shift_ri(a, SH_SAR, ti.size, t, static_cast<u8>(std::countr_zero(by)));
        if (negative) unary_r(a, UN_NEG, ti.size, t);
    }
    consume(c, inst.a);
    def_from(c, i, t, ti.bits == 32 ? VF_ZX : u8{0});
}

// Division by a constant that is no power of 2, or signed by one. False: it is not one this does.
bool gen_divide_constant(FnCg* c, u32 i, const Inst& inst, i64 value, bool sign, bool rest) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    if (ti.bits > 64 || value == 0) return false;
    u64 by = static_cast<u64>(value);
    if (!sign && ti.bits < 64) by &= (u64{1} << ti.bits) - 1;
    if (sign && value < 0) by = 0 - by;
    if (by == 1 || (!sign && is_pow2(by)) || by >> 63) return false;
    if (divides_in_place(inst.op, ti.bits, value)) {
        gen_divide_power(c, i, inst, by, value < 0, rest);
        return true;
    }
    claim(c, RDX);
    load_fixed(c, RAX, inst.a, inst.type);
    if (ti.bits < 64) extend_reg(c, RAX, RAX, ti.bits, sign, 8);
    consume(c, inst.a);
    if (is_pow2(by)) {
        // (The same with 64 bits, for a number of fewer.)
        const u8 log = static_cast<u8>(std::countr_zero(by));
        mov_rr(a, 8, SCRATCH, RAX);
        mov_rr(a, 8, RDX, RAX);
        if (log > 1) shift_ri(a, SH_SAR, 8, RDX, 63);
        shift_ri(a, SH_SHR, 8, RDX, static_cast<u8>(64 - log));
        alu_rr(a, ALU_ADD, 8, RDX, RAX);
        shift_ri(a, SH_SAR, 8, RDX, log);
    } else {
        multiply_to_divide(c, by, ti.bits, sign);
    }
    if (rest) {
        if (by <= INT32_MAX) {
            imul_rri(a, ti.size, RDX, RDX, static_cast<i32>(by));
        } else {
            mov_ri(a, RAX, by);
            x_rr(a, x_size(X_IMUL, ti.size), RDX, RAX);
        }
        mov_rr(a, ti.size, RAX, SCRATCH);
        alu_rr(a, ALU_SUB, ti.size, RAX, RDX);
        def_from(c, i, RAX, !sign || ti.bits == 32 ? VF_ZX : u8{0});
        return true;
    }
    if (sign && value < 0) unary_r(a, UN_NEG, ti.size, RDX);
    else if (sign && ti.bits == 32) mov_rr(a, 4, RDX, RDX);
    def_from(c, i, RDX, !sign || ti.bits == 32 ? VF_ZX : u8{0});
    return true;
}

void gen_divide(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    bool sign = inst.op == OP_SDIV || inst.op == OP_SREM, rest = inst.op == OP_UREM || inst.op == OP_SREM;
    i64 by = 0;
    if (!sign && const_int(c, inst.b, inst.type, &by)) {
        u64 n = ti.bits >= 64 ? static_cast<u64>(by) : static_cast<u64>(by) & ((u64{1} << ti.bits) - 1);
        if (is_pow2(n) && (!rest || n <= 0x40000000)) {
            Reg x = use_zext(c, inst.a, inst.type);
            consume(c, inst.a);
            Reg to = def_reg(c, i, x);
            // (Divided by 1, a number of 32 bits is moved also to where it is: for the zeroes above it.)
            if (to != x || (n == 1 && ti.bits == 32)) mov_rr(a, ti.size, to, x);
            if (rest) alu_ri(a, ALU_AND, ti.size, to, static_cast<i32>(n - 1));
            else if (n != 1) shift_ri(a, SH_SHR, ti.size, to, static_cast<u8>(std::countr_zero(n)));
            def_done(c, i, VF_ZX);
            return;
        }
    }
    if (const_int(c, inst.b, inst.type, &by) && gen_divide_constant(c, i, inst, by, sign, rest)) return;
    claim(c, RDX);
    load_fixed(c, RAX, inst.a, inst.type);
    if (ti.bits != u32{ti.size} * 8) extend_reg(c, RAX, RAX, ti.bits, sign, ti.size);
    // (Not in rax or rdx, which are taken. When both operands are one value it has moved, or is in rax.)
    Reg y = inst.b == inst.a ? RAX : sign ? use_sext(c, inst.b, inst.type) : use_zext(c, inst.b, inst.type);
    if (y == RAX) {
        mov_rr(a, ti.size, SCRATCH, RAX);
        y = SCRATCH;
    }
    consume(c, inst.a);
    consume(c, inst.b);
    // Most numbers are small, and dividing 32 bits takes many processors a fraction of the time.
    const bool either = ti.size == 8 && y != SCRATCH;
    const u32 wide = either ? asm_label(a) : 0, done = either ? asm_label(a) : 0;
    if (either) {
        mov_rr(a, 8, SCRATCH, RAX);
        alu_rr(a, ALU_OR, 8, SCRATCH, y);
        shift_ri(a, SH_SHR, 8, SCRATCH, 32);
        jcc_to(a, CC_NE, wide);
        alu_rr(a, ALU_XOR, 4, RDX, RDX);
        unary_r(a, UN_DIV, 4, y);
        jmp_to(a, done);
        asm_bind(a, wide);
    }
    if (sign) {
        if (ti.size == 8) cqo(a);
        else cdq(a);
    } else {
        alu_rr(a, ALU_XOR, 4, RDX, RDX);
    }
    unary_r(a, sign ? UN_IDIV : UN_DIV, ti.size, y);
    if (either) asm_bind(a, done);
    def_from(c, i, rest ? RDX : RAX, !sign || ti.bits == 32 ? VF_ZX : u8{0});
}

// The upper half of a product of two numbers of 64 bits.
void gen_high_product(FnCg* c, u32 i, const Inst& inst) {
    claim(c, RDX);
    const bool swap = !is_value(inst.b);  // (A constant has to be in a register, and rax is one it can be in.)
    const Operand x = swap ? inst.b : inst.a, y = swap ? inst.a : inst.b;
    load_fixed(c, RAX, x, T_I64);
    const Reg by = y == x ? RAX : use_reg(c, y, T_I64);
    consume(c, x);
    consume(c, y);
    unary_r(&c->a, (inst.flags & MUL_HIGH_SIGNED) ? UN_IMUL : UN_MUL, 8, by);
    def_from(c, i, RDX, 0);
}

// Whether a value is only on the stack.
bool in_frame(FnCg* c, Operand o) {
    if (!is_value(o)) return false;
    const Value& v = *value_of(c, o);
    return v.cls == C_GPR && v.reg == NO_REG && (v.flags & (VF_IN_MEM | VF_LAZY | VF_FOLDED | VF_DEFERRED)) == VF_IN_MEM && home_reg(c, &v) == NO_REG;
}

}  // namespace

bool divides_in_place(u8 op, u32 bits, i64 by) {
    const u64 size = by < 0 ? 0 - static_cast<u64>(by) : static_cast<u64>(by);
    return (op == OP_SDIV || op == OP_SREM) && (bits == 32 || bits == 64) && size > 1 && size <= u64{1} << 31 && is_pow2(size);
}

// Whether an operand has zeroes above its width, in the register it is in or will be put in.
bool has_zeroes_above(FnCg* c, Operand o, TypeId t) {
    i32 imm = 0;
    if (is_undef(c, o)) return false;
    if (const_i32(c, o, t, &imm)) return imm >= 0 || t == T_I1;
    return is_value(o) && (value_of(c, o)->flags & VF_ZX);
}

void gen_binary(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    if (inst.op == OP_SHL || inst.op == OP_LSHR || inst.op == OP_ASHR) return gen_shift(c, i, inst);
    if (inst.op == OP_UDIV || inst.op == OP_SDIV || inst.op == OP_UREM || inst.op == OP_SREM) return gen_divide(c, i, inst);
    if (inst.op == OP_MUL && (inst.flags & (MUL_HIGH | MUL_HIGH_SIGNED))) return gen_high_product(c, i, inst);
    const TyInfo ti = type_info(c, inst.type);
    u8 clean = ti.bits == 32 ? VF_ZX : u8{0};
    Operand p = inst.a, q = inst.b;
    i32 imm = 0;
    if (inst.op >= OP_AND && inst.op <= OP_XOR && has_zeroes_above(c, p, inst.type) && has_zeroes_above(c, q, inst.type)) clean = VF_ZX;
    if (inst.op != OP_SUB && const_i32(c, p, inst.type, &imm)) {
        p = inst.b;
        q = inst.a;
    }
    if (inst.op == OP_SUB && const_i32(c, p, inst.type, &imm) && imm == 0) {
        const Reg x = use_reg(c, q, inst.type);
        consume(c, q);
        const Reg to = def_reg(c, i, x);
        if (to != x) mov_rr(a, ti.size, to, x);
        unary_r(a, UN_NEG, ti.size, to);
        def_done(c, i, clean);
        return;
    }
    if (inst.op == OP_XOR && i > 0 && inst.a == op_value(i) && turned_back(c, i - 1)) {
        const Reg x = use_reg(c, p, inst.type);
        consume(c, p);
        const Reg to = def_reg(c, i, x);
        if (to != x) mov_rr(a, 4, to, x);
        def_done(c, i, VF_ZX);
        return;
    }
    if (const_i32(c, q, inst.type, &imm)) {
        if (inst.type == T_I1) imm &= 1;
        Reg x = use_reg(c, p, inst.type);
        consume(c, p);
        Reg to = def_reg(c, i, x);
        if (inst.op == OP_MUL) {
            if (is_pow2(static_cast<u32>(imm))) {
                if (to != x || (imm == 1 && ti.bits == 32)) mov_rr(a, ti.size, to, x);
                if (imm != 1) shift_ri(a, SH_SHL, ti.size, to, static_cast<u8>(std::countr_zero(static_cast<u32>(imm))));
                if (imm < 0 && ti.size == 8) unary_r(a, UN_NEG, 8, to);  // (-2^31, sign-extended)
            } else if (const i32 odd = imm > 0 ? imm >> std::countr_zero(static_cast<u32>(imm)) : 0; odd == 3 || odd == 5 || odd == 9) {
                // (Two steps of one cycle, where a multiplication takes three.)
                x_rm(a, ti.size == 8 ? X_LEA : 0x8D, to, mem_index(x, x, static_cast<u8>(odd == 3 ? 1 : odd == 5 ? 2 : 3), 0));
                if (odd != imm) shift_ri(a, SH_SHL, ti.size, to, static_cast<u8>(std::countr_zero(static_cast<u32>(imm))));
            } else {
                imul_rri(a, ti.size, to, x, imm);
            }
        } else {
            Alu op = inst.op == OP_ADD ? ALU_ADD : inst.op == OP_SUB ? ALU_SUB : inst.op == OP_AND ? ALU_AND : inst.op == OP_OR ? ALU_OR : ALU_XOR;
            if (to != x && (op == ALU_ADD || (op == ALU_SUB && imm != INT32_MIN))) {
                // (A three-operand add. In 32 bits, for the zeroes above the result.)
                x_rm(a, ti.size == 8 ? X_LEA : 0x8D, to, mem_base(x, op == ALU_ADD ? imm : -imm));
            } else if (op == ALU_AND && (imm == 0xFF || imm == 0xFFFF) && ti.size >= 4) {
                x_rr(a, imm == 0xFF ? X_MOVZX8 : X_MOVZX16, to, x);
                clean = VF_ZX;
            } else {
                // (What a mask of fewer than 32 bits leaves is made in 32 bits, which takes a byte less.)
                const u32 size = op == ALU_AND && imm >= 0 ? 4 : ti.size;
                if (op == ALU_AND && imm >= 0) clean = VF_ZX;
                if (to != x) mov_rr(a, size, to, x);
                if (op == ALU_XOR && imm == -1) {
                    unary_r(a, UN_NOT, ti.size, to);  // (which leaves the flags as they are)
                } else {
                    alu_short_ri(a, op, size, to, imm);
                    sets_zero_flag(c, ti.size, to);
                }
            }
        }
        def_done(c, i, clean);
        return;
    }
    if (i64 mask = 0; inst.op == OP_AND && ti.bits == 64 && const_int(c, q, inst.type, &mask) && mask == 0xFFFFFFFF) {
        Reg x = use_reg(c, p, inst.type);
        consume(c, p);
        mov_rr(a, 4, def_reg(c, i, x), x);
        def_done(c, i, VF_ZX);
        return;
    }
    if (inst.op != OP_SUB && !is_value(p)) std::swap(p, q);
    if (i64 wide = 0; inst.op != OP_SUB && ti.bits == 64 && is_value(p) && const_int(c, q, inst.type, &wide)) {
        // (Made where the result goes: a register of its own is one that something else may need.)
        const bool loads = is_memory(c, p);
        const Mem m = loads ? use_loaded(c, p) : Mem{};
        const Reg x = loads ? NO_REG : use_reg(c, p, inst.type);
        consume(c, p);
        const Reg to = def_reg(c, i, x);
        const Reg from = to == x || (loads && (to == m.base || to == m.index)) ? SCRATCH : to;
        mov_ri(a, from, static_cast<u64>(wide));
        const Alu op = inst.op == OP_ADD ? ALU_ADD : inst.op == OP_AND ? ALU_AND : inst.op == OP_OR ? ALU_OR : ALU_XOR;
        if (loads) {
            if (inst.op == OP_MUL) x_rm(a, x_size(X_IMUL, 8), from, m);
            else alu_rm(a, op, 8, from, m);
            if (from != to) mov_rr(a, 8, to, from);
        } else {
            const Reg other = from == to ? x : from;
            if (inst.op == OP_MUL) x_rr(a, x_size(X_IMUL, 8), to, other);
            else alu_rr(a, op, 8, to, other);
        }
        if (inst.op != OP_MUL) sets_zero_flag(c, 8, from);
        def_done(c, i, clean);
        return;
    }
    if (inst.op != OP_SUB && (is_memory(c, p) || (in_frame(c, p) && !is_memory(c, q)))) std::swap(p, q);
    if (is_memory(c, q) || (in_frame(c, q) && !in_frame(c, p) && (ti.bits == 32 || ti.bits == 64))) {
        const bool loads = is_memory(c, q);
        Reg x = use_reg(c, p, inst.type);
        const Mem m = loads ? use_loaded(c, q) : frame_mem(c, value_of(c, q)->slot);
        consume(c, p);
        consume(c, q);
        Reg to = def_reg(c, i, x);
        const bool in_address = to != x && (to == m.base || to == m.index);
        if (in_address) mov_rm(a, ti.size, SCRATCH, m);
        if (to != x) mov_rr(a, ti.size, to, x);
        if (inst.op == OP_MUL) {
            if (in_address) x_rr(a, x_size(X_IMUL, ti.size), to, SCRATCH);
            else x_rm(a, x_size(X_IMUL, ti.size), to, m);
        } else {
            const Alu op = inst.op == OP_ADD ? ALU_ADD : inst.op == OP_SUB ? ALU_SUB : inst.op == OP_AND ? ALU_AND : inst.op == OP_OR ? ALU_OR : ALU_XOR;
            if (in_address) alu_rr(a, op, ti.size, to, SCRATCH);
            else alu_rm(a, op, ti.size, to, m);
            sets_zero_flag(c, ti.size, to);
        }
        def_done(c, i, clean);
        return;
    }
    Reg x = use_reg(c, p, inst.type), y = use_reg(c, q, inst.type);
    consume(c, p);
    consume(c, q);
    // (Made in the operand whose register is free now, when only one's is.)
    auto is_free = [&](Reg r) { return (c->temps & reg_bit(r)) && !c->owner[r]; };
    if (inst.op != OP_SUB && !is_free(x) && is_free(y)) std::swap(x, y);
    Reg to = def_reg(c, i, x);
    if (inst.op == OP_MUL) {
        if (to == y) std::swap(x, y);
        if (to != x) mov_rr(a, ti.size, to, x);
        x_rr(a, x_size(X_IMUL, ti.size), to, y);
    } else {
        Alu op = inst.op == OP_ADD ? ALU_ADD : inst.op == OP_SUB ? ALU_SUB : inst.op == OP_AND ? ALU_AND : inst.op == OP_OR ? ALU_OR : ALU_XOR;
        alu_three(c, op, ti.size, to, x, y);
    }
    def_done(c, i, clean);
}

// ---- floating point -------------------------------------------------------------------------------

namespace {

constexpr Enc fp_scalar(u32 size) { return size == 8 ? E_F2 : E_F3; }
constexpr Enc fp_compare(u32 size) { return size == 8 ? X_UCOMISD : X_UCOMISS; }

// A half, as the float of the same value, in `to`. (Its runtime function takes and returns xmm0.)
void half_to_float(FnCg* c, Operand o) {
    load_fixed(c, XMM0, o, T_HALF);
    consume(c, o);
    spill_volatile(c);
    extend_half(c);
}

bool fp_constant(FnCg* c, Operand o) { return op_kind(o) == OPK_CONST && c->m->consts[op_payload(o)].kind == CK_FP; }

}  // namespace

void gen_fp_binary(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    Enc op = inst.op == OP_FADD ? X_ADDPS : inst.op == OP_FSUB ? X_SUBPS : inst.op == OP_FMUL ? X_MULPS : X_DIVPS;
    if (ti.kind == TY_HALF) {
        // In float, which is exact enough that rounding twice gives the half's own result.
        i32 slot = temp_slot(c, 4);
        half_to_float(c, inst.a);
        x_store(a, 4, frame_mem(c, slot), XMM0);
        c->taken = c->locked = 0;
        half_to_float(c, inst.b);
        x_rr(a, X_MOVAPS, XMM1, XMM0);
        x_load(a, 4, XMM0, frame_mem(c, slot));
        if (inst.op == OP_FREM) call_runtime(c, "fmodf");
        else x_rr(a, op | E_F3, XMM0, XMM1);
        round_to_half(c);
        c->taken = c->locked = reg_bit(XMM0);
        def_from(c, i, XMM0);
        return;
    }
    if (inst.op == OP_FREM) {
        // (Each operand is loaded where the call wants it; the first may not be moved by the second.)
        load_fixed(c, XMM0, inst.a, inst.type);
        load_fixed(c, XMM1, inst.b, inst.type);
        consume(c, inst.a);
        consume(c, inst.b);
        spill_volatile(c);
        call_runtime(c, ti.size == 8 ? "fmod" : "fmodf");
        c->taken = c->locked = reg_bit(XMM0);
        def_from(c, i, XMM0);
        return;
    }
    op |= fp_scalar(ti.size);
    Operand p = inst.a, q = inst.b;
    if ((inst.op == OP_FADD || inst.op == OP_FMUL) && fp_constant(c, p) && !fp_constant(c, q)) {
        p = inst.b;
        q = inst.a;
    }
    if ((inst.op == OP_FADD || inst.op == OP_FMUL) && is_memory(c, p) && !fp_constant(c, q)) std::swap(p, q);
    if (is_memory(c, q)) {
        Reg x = use_reg(c, p, inst.type);
        const Mem m = use_loaded(c, q);
        consume(c, p);
        consume(c, q);
        Reg to = def_reg(c, i, x);
        if (to != x) x_rr(a, X_MOVAPS, to, x);
        x_rm(a, op, to, m);
        def_done(c, i);
        return;
    }
    if (fp_constant(c, q)) {
        Reg x = use_reg(c, p, inst.type);
        consume(c, p);
        Reg to = def_reg(c, i, x);
        if (to != x) x_rr(a, X_MOVAPS, to, x);
        x_ro(c, op, to, pool_value(c, pool_operand(c, q, inst.type)));
        def_done(c, i);
        return;
    }
    gen_two(c, i, op, p, q, inst.type, inst.op == OP_FADD || inst.op == OP_FMUL);
}

void gen_fneg(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    // (Of a vector in a register as well.)
    const TyInfo ti = type_info(c, is_vector(c, inst.type) ? c->m->types[inst.type].elem : inst.type);
    const u64 sign = ti.kind == TY_DOUBLE ? 0x8000000000000000 : ti.kind == TY_FLOAT ? 0x8000000080000000 : 0x8000800080008000;
    Reg x = use_reg(c, inst.a, inst.type);
    consume(c, inst.a);
    Reg to = def_reg(c, i, x);
    if (to != x) x_rr(a, X_MOVAPS, to, x);
    x_ro(c, X_XORPS, to, splat(c, sign));
    def_done(c, i);
}

void gen_freeze(FnCg* c, u32 i, const Inst& inst) {
    Value* v = &c->values[i];
    if (v->cls == C_MEM) {
        copy_mem(c, def_mem(c, i), use_mem(c, inst.a, inst.type), type_info(c, inst.type).cell);
        consume(c, inst.a);
        return;
    }
    if (!is_value(inst.a)) {
        load_to(c, def_reg(c, i), inst.a, inst.type);
        def_done(c, i);
        return;
    }
    Reg x = use_reg(c, inst.a, inst.type);
    consume(c, inst.a);
    Reg to = def_reg(c, i, x);
    if (to != x) {
        if (v->cls == C_XMM) x_rr(&c->a, X_MOVAPS, to, x);
        else mov_rr(&c->a, v->size, to, x);
    }
    def_done(c, i);
}

// ---- compares -------------------------------------------------------------------------------------

namespace {

constexpr u8 swapped(u8 predicate) {
    switch (predicate) {
        case P_UGT: return P_ULT;
        case P_UGE: return P_ULE;
        case P_ULT: return P_UGT;
        case P_ULE: return P_UGE;
        case P_SGT: return P_SLT;
        case P_SGE: return P_SLE;
        case P_SLT: return P_SGT;
        case P_SLE: return P_SGE;
        default: return predicate;
    }
}

Flags one(Cond cc) { return Flags{cc, cc, FL_ONE}; }

// The flags after `ucomis x, y` that mean the predicate; `*swap` when it must be `ucomis y, x`.
Flags fp_flags(u8 predicate, bool* swap) {
    *swap = predicate == P_OLT || predicate == P_OLE || predicate == P_FUGT || predicate == P_FUGE;
    switch (predicate) {
        case P_OEQ: return Flags{CC_E, CC_NP, FL_AND};
        case P_UNE: return Flags{CC_NE, CC_P, FL_OR};
        case P_OGT: case P_OLT: return one(CC_A);
        case P_OGE: case P_OLE: return one(CC_AE);
        case P_ONE: return one(CC_NE);
        case P_ORD: return one(CC_NP);
        case P_UEQ: return one(CC_E);
        case P_FUGT: case P_FULT: return one(CC_B);
        case P_FUGE: case P_FULE: return one(CC_BE);
        default: return one(CC_P);
    }
}

// Flags that say yes, or no, whatever came before.
Flags constant_flags(FnCg* c, bool yes) {
    alu_rr(&c->a, ALU_CMP, 4, RSP, RSP);
    return one(yes ? CC_E : CC_NE);
}

}  // namespace

Flags fp_compare_flags(FnCg* c, u32 predicate, u32 size, Reg x, Reg y) {
    if (predicate == P_FALSE || predicate == P_TRUE) return constant_flags(c, predicate == P_TRUE);
    bool swap = false;
    Flags fl = fp_flags(static_cast<u8>(predicate), &swap);
    x_rr(&c->a, fp_compare(size), swap ? y : x, swap ? x : y);
    return fl;
}

Flags gen_compare(FnCg* c, const Inst& cmp) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, cmp.type);
    if (cmp.op == OP_FCMP) {
        if (cmp.sub == P_FALSE || cmp.sub == P_TRUE) {
            consume(c, cmp.a);
            consume(c, cmp.b);
            return constant_flags(c, cmp.sub == P_TRUE);
        }
        bool swap = false;
        Flags fl = fp_flags(cmp.sub, &swap);
        if (ti.kind == TY_HALF) {
            i32 slot = temp_slot(c, 4);
            half_to_float(c, cmp.a);
            x_store(a, 4, frame_mem(c, slot), XMM0);
            c->taken = c->locked = 0;
            half_to_float(c, cmp.b);
            x_rr(a, X_MOVAPS, XMM1, XMM0);
            x_load(a, 4, XMM0, frame_mem(c, slot));
            x_rr(a, X_UCOMISS, swap ? XMM1 : XMM0, swap ? XMM0 : XMM1);
            c->taken = c->locked = 0;
            return fl;
        }
        Operand p = swap ? cmp.b : cmp.a, q = swap ? cmp.a : cmp.b;
        // (A constant that a loop keeps in a register is compared there.)
        Reg x = NO_REG;
        if (fp_constant(c, p) && !fp_constant(c, q)) x = c->m->consts[op_payload(p)].bits ? pool_value(c, pool_operand(c, p, cmp.type)).reg : kept_zero(c);
        if (x == NO_REG) x = use_reg(c, p, cmp.type);
        if (fp_constant(c, q)) {
            x_ro(c, fp_compare(ti.size), x, pool_value(c, pool_operand(c, q, cmp.type)));
        } else if (is_memory(c, q)) {
            x_rm(a, fp_compare(ti.size), x, use_loaded(c, q));
        } else {
            x_rr(a, fp_compare(ti.size), x, use_reg(c, q, cmp.type));
        }
        consume(c, p);
        consume(c, q);
        return fl;
    }
    if (ti.cls == C_MEM) return gen_wide_compare(c, cmp);
    Operand p = cmp.a, q = cmp.b;
    u8 predicate = cmp.sub;
    i32 imm = 0;
    if (const_i32(c, p, cmp.type, &imm)) {
        std::swap(p, q);
        predicate = swapped(predicate);
    }
    bool direct = ti.bits == 8 || ti.bits == 16 || ti.bits == 32 || ti.bits == 64;
    bool sign = predicate >= P_SGT;
    u32 size = direct ? ti.bits / 8 : ti.size;
    if (is_deferred(c, p, OP_ATOMICRMW)) {
        // (Whether what is there now is zero, which is what comparing with what was there comes to.)
        gen_atomic_update(c, c->insts[op_payload(p) - 1]);
        value_of(c, p)->uses = 0;
        return one(int_cond(predicate));
    }
    if (is_deferred(c, p, OP_AND)) {
        const Inst& mask = c->insts[op_payload(p) - 1];
        Operand k = mask.a, l = mask.b;
        if (is_deferred(c, k, OP_SHL) || is_deferred(c, k, OP_LSHR)) std::swap(k, l);
        if (is_deferred(c, l, OP_SHL) || is_deferred(c, l, OP_LSHR)) {
            // (`l` is 1 << n, or x >> n and `k` is 1. In memory the processor would look for the bit beyond the number, and take long.)
            const Inst shift = c->insts[op_payload(l) - 1];
            const Operand number = shift.op == OP_SHL ? k : shift.a;
            const Reg n = use_reg(c, shift.b, cmp.type);
            Reg x = SCRATCH;
            if (is_memory(c, number)) x_load(a, size, x, use_loaded(c, number));
            else x = use_reg(c, number, cmp.type);
            x_rr(a, x_size(E_0F | 0xA3, size), n, x);
            consume(c, p);
            consume(c, q);
            return one(predicate == P_EQ ? CC_AE : CC_B);
        }
        if (const_i32(c, k, cmp.type, &imm) || is_memory(c, l)) std::swap(k, l);
        if (const_i32(c, l, cmp.type, &imm)) {
            if (is_memory(c, k) && imm >= 0 && imm <= 255) test_mi8(a, use_loaded(c, k), static_cast<u8>(imm));
            else test_ri(a, imm >= 0 && imm <= 255 ? 1 : size, use_reg(c, k, cmp.type), imm);
        } else if (is_memory(c, k)) {
            Reg y = use_reg(c, l, cmp.type);
            x_rm(a, x_wide(0x84, size), y, use_loaded(c, k));
        } else {
            Reg x = use_reg(c, k, cmp.type);
            test_rr(a, size, x, use_reg(c, l, cmp.type));
        }
        consume(c, p);
        consume(c, q);
        return one(int_cond(predicate));
    }
    if (is_memory(c, p) || is_memory(c, q)) {  // (only when `direct`)
        if (const_i32(c, q, cmp.type, &imm)) {
            alu_mi(a, ALU_CMP, size, use_loaded(c, p), imm);
        } else if (is_memory(c, q)) {
            Reg x = use_reg(c, p, cmp.type);
            alu_rm(a, ALU_CMP, size, x, use_loaded(c, q));
        } else {
            Reg y = use_reg(c, q, cmp.type);
            alu_mr(a, ALU_CMP, size, use_loaded(c, p), y);
        }
        consume(c, p);
        consume(c, q);
        return one(int_cond(predicate));
    }
    // One that is on the stack is compared there.
    if (direct && size >= 4 && in_frame(c, p) != in_frame(c, q)) {
        const Mem m = frame_mem(c, value_of(c, in_frame(c, p) ? p : q)->slot);
        if (in_frame(c, q)) alu_rm(a, ALU_CMP, size, use_reg(c, p, cmp.type), m);
        else if (const_i32(c, q, cmp.type, &imm)) alu_mi(a, ALU_CMP, size, m, imm);
        else alu_mr(a, ALU_CMP, size, m, use_reg(c, q, cmp.type));
        consume(c, p);
        consume(c, q);
        return one(int_cond(predicate));
    }
    auto operand = [&](Operand o, Reg to) { return direct ? use_reg(c, o, cmp.type) : sign ? use_sext(c, o, cmp.type, to) : use_zext(c, o, cmp.type, to); };
    Reg x = operand(p, NO_REG);
    if (const_i32(c, q, cmp.type, &imm)) {
        if (!direct && !sign) {
            if (ti.bits < 32) imm &= static_cast<i32>((1u << ti.bits) - 1);
            else if (imm < 0) {
                alu_rr(a, ALU_CMP, size, x, use_zext(c, q, cmp.type));
                consume(c, p);
                return one(int_cond(predicate));
            }
        }
        const bool known = imm == 0 && predicate <= P_NE && c->flags_at == asm_at(a) && c->flags_of == x && c->flags_size == size;
        if (known) {
            // (By the instruction before this one, which made x.)
        } else if (imm == 0 && (predicate == P_EQ || predicate == P_NE || sign)) test_rr(a, size, x, x);
        else alu_ri(a, ALU_CMP, size, x, imm);
    } else {
        alu_rr(a, ALU_CMP, size, x, operand(q, SCRATCH));
    }
    consume(c, p);
    consume(c, q);
    return one(int_cond(predicate));
}

bool in_flags(const FnCg* c, Operand o) {
    if (!is_value(o)) return false;
    const u32 at = op_payload(o) - 1;
    if (!(c->values[at].flags & VF_DEFERRED)) return false;
    return c->insts[at].op == OP_EXTRACTVALUE || (c->asked == at + 1 && c->block_of[at] == c->block);
}

Flags gen_condition(FnCg* c, Operand o) {
    if (is_value(o)) {
        Value* v = value_of(c, o);
        if (v->flags & VF_DEFERRED) {
            v->uses = 0;
            if (in_flags(c, o) && c->asked == op_payload(o)) return one(c->asked_if);
            const Inst& made = c->insts[op_payload(o) - 1];
            return made.op == OP_EXTRACTVALUE ? one(CC_E) : gen_compare(c, made);  // (what the cmpxchg before it left in the flags)
        }
    }
    if (is_value(o) && c->asked == op_payload(o) && c->asked_at == asm_at(&c->a) && c->block_of[c->asked - 1] == c->block) {
        consume(c, o);
        return one(c->asked_if);
    }
    Reg r = use_reg(c, o, T_I1);
    test_ri(&c->a, 1, r, 1);
    consume(c, o);
    return one(CC_NE);
}

void flags_to_reg(FnCg* c, Flags fl, Reg to) {
    Asm* a = &c->a;
    // (Zeroed first, which leaves the flags: the byte alone would wait for what was in the register, in a loop that of the
    // round before.)
    mov_ri(a, to, 0);
    setcc(a, fl.a, to);
    if (fl.mode != FL_ONE) {
        setcc(a, fl.b, SCRATCH);
        alu_rr(a, fl.mode == FL_AND ? ALU_AND : ALU_OR, 1, to, SCRATCH);
    }
}

void jump_if(FnCg* c, Flags fl, bool when, u32 target) {
    Asm* a = &c->a;
    if (fl.mode == FL_ONE) {
        jcc_to(a, when ? fl.a : cond_not(fl.a), target);
        return;
    }
    // "a and b" when true, and "a or b" when false, need both tests to go the same way.
    bool both = (fl.mode == FL_AND) == when;
    Cond first = when ? fl.a : cond_not(fl.a), second = when ? fl.b : cond_not(fl.b);
    if (!both) {
        jcc_to(a, first, target);
        jcc_to(a, second, target);
        return;
    }
    u32 skip = asm_label(a);
    jcc_to(a, cond_not(first), skip);
    jcc_to(a, second, target);
    asm_bind(a, skip);
}

void gen_cmp(FnCg* c, u32 i, const Inst& inst) {
    Flags fl = gen_compare(c, inst);
    Reg to = def_reg(c, i);
    flags_to_reg(c, fl, to);
    def_done(c, i, VF_ZX);
    // (Neither that nor a store to the frame changes the flags.)
    c->asked = fl.mode == FL_ONE ? i + 1 : 0;
    c->asked_at = asm_at(&c->a);
    c->asked_if = fl.a;
}

// ---- casts ----------------------------------------------------------------------------------------

void fp_to_u64(FnCg* c, Reg to, Reg from, u32 size, Reg more) {
    // Below 2^63 the signed conversion is right as it is; from there on it gives the sign bit
    // alone, and the conversion of x - 2^63 has the rest.
    Asm* a = &c->a;
    Enc convert = (size == 8 ? X_CVTTSD2SI : X_CVTTSS2SI) | E_W;
    u64 half_range = size == 8 ? 0x43E0000000000000 : 0x5F000000;
    x_rr(a, convert, to, from);
    x_rr(a, X_MOVAPS, XSCRATCH, from);
    x_rm(a, X_SUBPS | fp_scalar(size), XSCRATCH, pool_mem(pool_bytes(c, &half_range, size, size)));
    x_rr(a, convert, SCRATCH, XSCRATCH);
    mov_rr(a, 8, more, to);
    shift_ri(a, SH_SAR, 8, more, 63);
    alu_rr(a, ALU_AND, 8, SCRATCH, more);
    alu_rr(a, ALU_OR, 8, to, SCRATCH);
}

void u64_to_fp(FnCg* c, Reg to, Reg from, u32 size, Reg more) {
    // With the top bit set: half of it, with the bit that is lost kept so that rounding sees it, twice.
    Asm* a = &c->a;
    Enc convert = (size == 8 ? X_CVTSI2SD : X_CVTSI2SS) | E_W;
    u32 big = asm_label(a), done = asm_label(a);
    test_rr(a, 8, from, from);
    jcc_to(a, CC_S, big);
    x_rr(a, convert, to, from);
    jmp_to(a, done);
    asm_bind(a, big);
    mov_rr(a, 8, SCRATCH, from);
    mov_rr(a, 4, more, from);
    shift_ri(a, SH_SHR, 8, SCRATCH, 1);
    alu_ri(a, ALU_AND, 4, more, 1);
    alu_rr(a, ALU_OR, 8, SCRATCH, more);
    x_rr(a, convert, to, SCRATCH);
    x_rr(a, X_ADDPS | fp_scalar(size), to, to);
    asm_bind(a, done);
}

// Whether a value in a register, which has zeroes above its own width, has them above the lowest `bits` as well.
static bool fits(FnCg* c, Operand o, u32 bits) {
    if (!is_value(o) || !(value_of(c, o)->flags & VF_ZX)) return false;
    const Inst& made = c->insts[op_payload(o) - 1];
    i64 by = 0;
    if ((made.op != OP_AND && made.op != OP_LSHR) || !const_int(c, made.b, made.type, &by) || by < 0) return false;
    return made.op == OP_AND ? by >> bits == 0 : type_info(c, made.type).bits <= bits + static_cast<u64>(by);
}

// Whether a value is a phi that gets what it is next at the end of a block.
static bool changes_here(FnCg* c, u32 value, u32 block) {
    if (c->insts[value].op != OP_PHI) return false;
    bool changes = false;
    visit_successors(c, terminator(c, block), [&](u32 to) { changes |= to == c->block_of[value]; });
    return changes;
}

void gen_cast(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const TyInfo to_type = type_info(c, inst.type), from_type = type_info(c, inst.b);
    switch (inst.op) {
        case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_PTRTOINT: case OP_INTTOPTR: {
            Reg x = NO_REG;
            u8 clean = 0;
            if (inst.op == OP_SEXT && is_memory(c, inst.a)) {
                const Mem from = use_loaded(c, inst.a);
                consume(c, inst.a);
                const Reg to = def_reg(c, i);
                const u32 size = to_type.bits > 32 ? 8 : 4;
                if (from_type.bits == 32) x_rm(a, X_MOVSXD, to, from);
                else x_rm(a, x_size(from_type.bits == 8 ? X_MOVSX8 : X_MOVSX16, size), to, from);
                def_done(c, i, to_type.bits == 32 ? VF_ZX : u8{0});
                return;
            }
            // The same bits as a value that stays in its register: another name for it. (A phi's changes at the end
            // of a block that goes to the phi's, where this may still be wanted.)
            const bool cut = inst.op == OP_TRUNC && c->values[i].size > to_type.size;  // (wanted with zeroes above it)
            const bool address = (inst.op == OP_PTRTOINT || inst.op == OP_INTTOPTR) && to_type.size == 8 && from_type.size == 8;
            if (is_value(inst.a) && !cut && !(c->values[i].flags & VF_CROSS) && (inst.op == OP_TRUNC || inst.op == OP_ZEXT || address)) {
                const Value from = *value_of(c, inst.a);
                if (from.reg == NO_REG && home_reg(c, &from) != NO_REG && !(from.flags & VF_ALIAS) && !c->vars[from.var].is_alloca && !c->vars[from.var].doubled &&
                    !changes_here(c, op_payload(inst.a) - 1, c->block_of[i]) && (inst.op == OP_TRUNC || address || (from.flags & VF_ZX))) {
                    c->values[i].flags |= VF_ALIAS | (inst.op == OP_ZEXT ? VF_ZX : 0);
                    c->values[i].var = from.var;
                    consume(c, inst.a);
                    return;
                }
            }
            if (inst.op == OP_TRUNC || to_type.bits <= from_type.bits) {
                x = use_reg(c, inst.a, inst.b);
                consume(c, inst.a);
                Reg to = def_reg(c, i, x);
                if (to != x || cut) mov_rr(a, to_type.size, to, x);
                if (cut || (inst.op == OP_TRUNC && fits(c, inst.a, to_type.bits))) clean = VF_ZX;
            } else {
                bool sign = inst.op == OP_SEXT;
                bool zx = is_value(inst.a) && (value_of(c, inst.a)->flags & VF_ZX);
                x = use_reg(c, inst.a, inst.b);
                consume(c, inst.a);
                Reg to = def_reg(c, i, x);
                if (!sign && zx) {
                    if (to != x) mov_rr(a, to_type.size, to, x);
                } else {
                    extend_reg(c, to, x, from_type.bits, sign, to_type.size);
                }
                clean = !sign || to_type.bits == 32 ? VF_ZX : u8{0};
            }
            def_done(c, i, clean);
            return;
        }
        case OP_BITCAST: {
            Reg x = use_reg(c, inst.a, inst.b);
            consume(c, inst.a);
            if (to_type.cls == from_type.cls) {
                Reg to = def_reg(c, i, x);
                if (to != x) {
                    if (to_type.cls == C_XMM) x_rr(a, X_MOVAPS, to, x);
                    else mov_rr(a, to_type.size, to, x);
                }
            } else {
                Reg to = def_reg(c, i);
                Enc wide = to_type.size == 8 ? E_W : 0;
                if (to_type.cls == C_XMM) x_rr(a, X_MOVD_TO_XMM | wide, to, x);
                else x_rr(a, X_MOVD_FROM_XMM | wide, x, to);
            }
            def_done(c, i, to_type.cls == C_GPR && from_type.kind == TY_FLOAT ? VF_ZX : u8{0});
            return;
        }
        case OP_FPEXT: case OP_FPTRUNC: {
            if (from_type.kind == TY_HALF || to_type.kind == TY_HALF) {
                load_fixed(c, XMM0, inst.a, inst.b);
                consume(c, inst.a);
                spill_volatile(c);
                if (from_type.kind == TY_HALF) {
                    extend_half(c);
                    if (to_type.size == 8) x_rr(a, X_CVTSS2SD, XMM0, XMM0);
                } else {
                    if (from_type.size == 8) call_runtime(c, "__truncdfhf2");
                    else round_to_half(c);
                }
                c->taken = c->locked = reg_bit(XMM0);
                def_from(c, i, XMM0);
                return;
            }
            Reg x = use_reg(c, inst.a, inst.b);
            consume(c, inst.a);
            Reg to = def_reg(c, i, x);
            x_rr(a, inst.op == OP_FPEXT ? X_CVTSS2SD : X_CVTSD2SS, to, x);
            def_done(c, i);
            return;
        }
        case OP_FPTOSI: case OP_FPTOUI: {
            bool sign = inst.op == OP_FPTOSI;
            u32 size = from_type.size;
            Reg x = NO_REG;
            if (from_type.kind == TY_HALF) {
                half_to_float(c, inst.a);
                c->taken = c->locked = reg_bit(XMM0);
                x = XMM0;
            } else {
                x = use_reg(c, inst.a, inst.b);
                consume(c, inst.a);
            }
            Reg to = def_reg(c, i);
            Enc convert = size == 8 ? X_CVTTSD2SI : X_CVTTSS2SI;
            if (sign || to_type.bits < 64) {
                // (An unsigned result of up to 63 bits is in range of the signed 64-bit conversion.)
                x_rr(a, !sign || to_type.size == 8 ? convert | E_W : convert, to, x);
            } else {
                fp_to_u64(c, to, x, size, take_g(c));
            }
            def_done(c, i);
            return;
        }
        case OP_SITOFP: case OP_UITOFP: {
            bool sign = inst.op == OP_SITOFP;
            bool half = to_type.kind == TY_HALF;
            u32 size = to_type.size;
            Enc convert = size == 8 ? X_CVTSI2SD : X_CVTSI2SS;
            Reg x = NO_REG;
            if (half) {
                claim(c, XMM0);
            }
            if (sign) {
                x = use_sext(c, inst.a, inst.b);
            } else if (from_type.bits == 32) {
                // (As 64 bits, where every unsigned 32-bit number is positive.)
                Reg narrow = use_reg(c, inst.a, inst.b);
                mov_rr(a, 4, SCRATCH, narrow);
                x = SCRATCH;
            } else {
                x = use_zext(c, inst.a, inst.b);
            }
            consume(c, inst.a);
            Reg to = half ? XMM0 : def_reg(c, i);
            x_rr(a, X_XORPS, to, to);  // (the conversion keeps the rest of the register: this ends the wait for it)
            if (sign || from_type.bits < 64) {
                bool wide = from_type.size == 8 || (!sign && from_type.bits == 32);
                x_rr(a, wide ? convert | E_W : convert, to, x);
            } else {
                u64_to_fp(c, to, x, size, take_g(c));
            }
            if (half) {
                spill_volatile(c);
                round_to_half(c);
                c->taken = c->locked = reg_bit(XMM0);
                def_from(c, i, XMM0);
                return;
            }
            def_done(c, i);
            return;
        }
        default: cg_fail(c, "a cast (instruction kind %u)", inst.op); return;
    }
}

// ---- select ---------------------------------------------------------------------------------------

namespace {

// The smaller or the larger of the two numbers that a compare is of: one instruction, which gives the second of its
// operands when they are equal or one is not a number.
bool gen_min_max(FnCg* c, u32 i, const Inst& inst) {
    const u32* x = c->extra + inst.b;
    if (!is_deferred(c, inst.a, OP_FCMP) || (inst.type != T_FLOAT && inst.type != T_DOUBLE)) return false;
    const Inst compare = c->insts[op_payload(inst.a) - 1];
    if (compare.type != inst.type) return false;
    const bool straight = same_number(c->m, x[0], compare.a) && same_number(c->m, x[1], compare.b);
    const bool crossed = same_number(c->m, x[0], compare.b) && same_number(c->m, x[1], compare.a);
    if (!straight && !crossed) return false;
    bool less = false, first_when_true = true;
    switch (compare.sub) {
        case P_OLT: less = true; break;
        case P_OGT: break;
        case P_FUGE: less = true; first_when_true = false; break;  // (not less)
        case P_FULE: first_when_true = false; break;               // (not greater)
        default: return false;
    }
    // Now: when compare.a is less (or greater) than compare.b it is `taken`, else the other.
    const Operand taken = first_when_true ? x[0] : x[1], other = first_when_true ? x[1] : x[0];
    const bool smaller = less == (first_when_true == straight);
    value_of(c, inst.a)->uses = 0;
    consume(c, compare.a);
    consume(c, compare.b);
    gen_two(c, i, (smaller ? X_MINPS : X_MAXPS) | fp_scalar(inst.type == T_FLOAT ? 4 : 8), taken, other, inst.type, false);
    return true;
}

}  // namespace

// "c ? 8 : 0" and "c ? 0 : 8" are the condition, moved up: no register for either number, and no choice.
static bool gen_one_bit(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.b;
    const Value* v = &c->values[i];
    i64 yes = 0, no = 0;
    if (v->size > 8 || !const_int(c, x[0], inst.type, &yes) || !const_int(c, x[1], inst.type, &no) || (yes != 0) == (no != 0)) return false;
    const u32 bits = type_info(c, inst.type).bits;
    const u64 one_of = static_cast<u64>(yes | no) & (bits >= 64 ? ~u64{0} : (u64{1} << bits) - 1);
    if (!is_pow2(one_of)) return false;
    Flags fl = gen_condition(c, inst.a);
    if (no != 0) {
        // (The other way round: each flag, and how they are joined.)
        fl.a = cond_not(fl.a);
        fl.b = cond_not(fl.b);
        if (fl.mode != FL_ONE) fl.mode = fl.mode == FL_AND ? FL_OR : FL_AND;
    }
    const Reg to = def_reg(c, i);
    flags_to_reg(c, fl, to);
    if (const u32 by = static_cast<u32>(std::countr_zero(one_of)); by != 0) shift_ri(a, SH_SHL, by < 32 ? 4 : 8, to, static_cast<u8>(by));
    def_done(c, i, VF_ZX);
    return true;
}

void gen_select(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.b;
    if (is_vector(c, x[2])) {
        gen_vector_select(c, i, inst);
        return;
    }
    Value* v = &c->values[i];
    if (v->cls == C_MEM) {
        Mem yes = use_mem(c, x[0], inst.type), no = use_mem(c, x[1], inst.type);
        u32 cell = type_info(c, inst.type).cell;
        Flags fl = gen_condition(c, inst.a);
        Mem to = def_mem(c, i);
        u32 other = asm_label(a), done = asm_label(a);
        jump_if(c, fl, false, other);
        copy_mem(c, to, yes, cell);
        jmp_to(a, done);
        asm_bind(a, other);
        copy_mem(c, to, no, cell);
        asm_bind(a, done);
        consume(c, x[0]);
        consume(c, x[1]);
        return;
    }
    if (v->cls == C_XMM && gen_min_max(c, i, inst)) return;
    if (v->cls == C_GPR && gen_one_bit(c, i, inst)) return;
    const u8 clean = v->cls == C_GPR && has_zeroes_above(c, x[0], inst.type) && has_zeroes_above(c, x[1], inst.type) ? VF_ZX : u8{0};
    // Both values are in registers before the compare: loading one could need the flags' place.
    c->flags_free = true;
    Reg yes = use_reg(c, x[0], inst.type), no = use_reg(c, x[1], inst.type);
    c->flags_free = false;
    // (What the compare took for itself is free again once the flags are made.)
    const u32 locked = c->locked, taken = c->taken;
    Flags fl = gen_condition(c, inst.a);
    c->locked = locked;
    c->taken = taken;
    consume(c, x[0]);
    consume(c, x[1]);
    if (v->cls == C_XMM) {
        Reg to = def_reg(c, i, yes);
        // (`to` starts as one and is overwritten with the other when the condition says so.)
        bool start_yes = to != no;
        Reg start = start_yes ? yes : no, other = start_yes ? no : yes;
        if (to != start) x_rr(a, X_MOVAPS, to, start);
        u32 done = asm_label(a);
        jump_if(c, fl, start_yes, done);
        x_rr(a, X_MOVAPS, to, other);
        asm_bind(a, done);
        def_done(c, i);
        return;
    }
    // Where both flags must say yes, start with yes and let either take it back; else the other way round.
    bool start_yes = fl.mode == FL_AND;
    const bool either = fl.mode == FL_ONE;
    // (One flag can be asked both ways: so the one whose register nothing else needs is what it starts with, if there is one.)
    const auto is_left = [&](Reg r) { return r != SCRATCH && (c->temps & reg_bit(r)) && !c->owner[r]; };
    if (either && !is_left(no) && is_left(yes)) start_yes = true;
    Reg to = def_reg(c, i, start_yes ? yes : no);
    if (either && to != (start_yes ? yes : no) && to == (start_yes ? no : yes)) start_yes = !start_yes;
    Reg start = start_yes ? yes : no, other = start_yes ? no : yes;
    if (to == other && to != start) {
        mov_rr(a, v->size, SCRATCH, other);
        other = SCRATCH;
    }
    if (to != start) mov_rr(a, v->size, to, start);
    cmov_rr(a, start_yes ? cond_not(fl.a) : fl.a, v->size, to, other);
    if (fl.mode != FL_ONE) cmov_rr(a, start_yes ? cond_not(fl.b) : fl.b, v->size, to, other);
    def_done(c, i, clean);
}

}  // namespace uc::be
