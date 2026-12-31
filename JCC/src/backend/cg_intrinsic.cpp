// Calls of the functions LLVM defines (llvm.*), but for those of one instruction set
// (cg_x86.cpp), and inline assembly that has no text.
#include "backend/cg.h"

#include <bit>

namespace uc::be {

namespace {

// What gen_intrinsic does for a name, beside the LaneKinds.
enum Special : u8 {
    IN_NONE = 0,
    IN_LANE,        // `op` says which
    IN_REDUCE,      // of a vector's elements, with `op`
    IN_NOTHING,
    IN_ZERO,        // a value of 0
    IN_SAME,        // the first argument
    IN_MEMCPY, IN_MEMMOVE, IN_MEMSET,
    IN_VA_START, IN_VA_COPY,
    IN_STACKSAVE, IN_STACKRESTORE,
    IN_RETURNADDRESS, IN_ADDRESSOFRETURNADDRESS, IN_FRAMEADDRESS,
    IN_SJLJ_SETJMP, IN_SJLJ_LONGJMP,
    IN_TRAP, IN_DEBUGTRAP,
    IN_IS_FPCLASS, IN_OBJECTSIZE, IN_PTRMASK, IN_LROUND, IN_LLROUND, IN_LRINT, IN_READCYCLES,
    IN_FREXP, IN_GET_ROUNDING, IN_SET_ROUNDING, IN_UNWIND_INIT,
    IN_LOCALESCAPE, IN_LOCALRECOVER, IN_LOCALADDRESS, IN_RECOVERFP, IN_EXCEPTIONCODE,
};

struct Entry {
    const char* name;  // after "llvm.": the whole name, or up to a '.'
    u8 special;
    u8 op;
};

constexpr Entry ENTRIES[] = {
    {"dbg", IN_NOTHING, 0}, {"lifetime", IN_NOTHING, 0}, {"prefetch", IN_NOTHING, 0}, {"assume", IN_NOTHING, 0}, {"donothing", IN_NOTHING, 0},
    {"experimental.noalias.scope.decl", IN_NOTHING, 0}, {"sideeffect", IN_NOTHING, 0}, {"invariant.end", IN_NOTHING, 0},
    {"var.annotation", IN_NOTHING, 0}, {"pseudoprobe", IN_NOTHING, 0}, {"va_end", IN_NOTHING, 0}, {"invariant.start", IN_ZERO, 0},
    {"is.constant", IN_ZERO, 0}, {"memcpy", IN_MEMCPY, 0}, {"memmove", IN_MEMMOVE, 0}, {"memset", IN_MEMSET, 0},
    {"va_start", IN_VA_START, 0}, {"va_copy", IN_VA_COPY, 0}, {"stacksave", IN_STACKSAVE, 0}, {"stackrestore", IN_STACKRESTORE, 0},
    {"returnaddress", IN_RETURNADDRESS, 0}, {"addressofreturnaddress", IN_ADDRESSOFRETURNADDRESS, 0}, {"frameaddress", IN_FRAMEADDRESS, 0},
    {"sponentry", IN_FRAMEADDRESS, 0}, {"eh.sjlj.setjmp", IN_SJLJ_SETJMP, 0}, {"eh.sjlj.longjmp", IN_SJLJ_LONGJMP, 0},
    {"trap", IN_TRAP, 0}, {"ubsantrap", IN_TRAP, 0}, {"debugtrap", IN_DEBUGTRAP, 0}, {"threadlocal.address", IN_SAME, 0}, {"expect", IN_SAME, 0},
    {"launder.invariant.group", IN_SAME, 0}, {"strip.invariant.group", IN_SAME, 0}, {"ssa.copy", IN_SAME, 0}, {"annotation", IN_SAME, 0},
    {"ptr.annotation", IN_SAME, 0}, {"arithmetic.fence", IN_SAME, 0}, {"is.fpclass", IN_IS_FPCLASS, 0}, {"objectsize", IN_OBJECTSIZE, 0},
    {"ptrmask", IN_PTRMASK, 0}, {"lround", IN_LROUND, 0}, {"llround", IN_LLROUND, 0}, {"lrint", IN_LRINT, 0}, {"llrint", IN_LRINT, 0},
    {"readcyclecounter", IN_READCYCLES, 0}, {"frexp", IN_FREXP, 0}, {"eh.unwind.init", IN_UNWIND_INIT, 0}, {"get.rounding", IN_GET_ROUNDING, 0}, {"set.rounding", IN_SET_ROUNDING, 0},
    {"localescape", IN_LOCALESCAPE, 0}, {"localrecover", IN_LOCALRECOVER, 0}, {"localaddress", IN_LOCALADDRESS, 0},
    {"eh.recoverfp", IN_RECOVERFP, 0}, {"eh.exceptioncode", IN_EXCEPTIONCODE, 0}, {"seh", IN_NOTHING, 0},
    // (The caches of data and of code agree on this processor.)
    {"clear_cache", IN_NOTHING, 0},
    {"abs", IN_LANE, LN_ABS}, {"smax", IN_LANE, LN_SMAX}, {"smin", IN_LANE, LN_SMIN}, {"umax", IN_LANE, LN_UMAX}, {"umin", IN_LANE, LN_UMIN},
    {"uadd.sat", IN_LANE, LN_UADD_SAT}, {"sadd.sat", IN_LANE, LN_SADD_SAT}, {"usub.sat", IN_LANE, LN_USUB_SAT}, {"ssub.sat", IN_LANE, LN_SSUB_SAT},
    {"ctpop", IN_LANE, LN_CTPOP}, {"ctlz", IN_LANE, LN_CTLZ}, {"cttz", IN_LANE, LN_CTTZ}, {"bswap", IN_LANE, LN_BSWAP},
    {"bitreverse", IN_LANE, LN_BITREVERSE}, {"fshl", IN_LANE, LN_FSHL}, {"fshr", IN_LANE, LN_FSHR},
    {"uadd.with.overflow", IN_LANE, LN_UADD_O}, {"sadd.with.overflow", IN_LANE, LN_SADD_O}, {"usub.with.overflow", IN_LANE, LN_USUB_O},
    {"ssub.with.overflow", IN_LANE, LN_SSUB_O}, {"umul.with.overflow", IN_LANE, LN_UMUL_O}, {"smul.with.overflow", IN_LANE, LN_SMUL_O},
    {"fabs", IN_LANE, LN_FABS}, {"copysign", IN_LANE, LN_COPYSIGN}, {"sqrt", IN_LANE, LN_SQRT}, {"fmuladd", IN_LANE, LN_FMULADD}, {"fma", IN_LANE, LN_FMA},
    {"trunc", IN_LANE, LN_TRUNC}, {"floor", IN_LANE, LN_FLOOR}, {"ceil", IN_LANE, LN_CEIL}, {"round", IN_LANE, LN_ROUND}, {"roundeven", IN_LANE, LN_ROUNDEVEN},
    {"rint", IN_LANE, LN_RINT}, {"nearbyint", IN_LANE, LN_NEARBYINT}, {"canonicalize", IN_LANE, LN_CANONICALIZE}, {"maximum", IN_LANE, LN_MAXIMUM}, {"minimum", IN_LANE, LN_MINIMUM}, {"maxnum", IN_LANE, LN_MAXNUM}, {"minnum", IN_LANE, LN_MINNUM},
    {"maximumnum", IN_LANE, LN_MAXNUM}, {"minimumnum", IN_LANE, LN_MINNUM}, {"pow", IN_LANE, LN_POW}, {"powi", IN_LANE, LN_POWI},
    {"exp", IN_LANE, LN_EXP}, {"exp2", IN_LANE, LN_EXP2}, {"exp10", IN_LANE, LN_EXP10}, {"log", IN_LANE, LN_LOG}, {"log2", IN_LANE, LN_LOG2},
    {"log10", IN_LANE, LN_LOG10}, {"sin", IN_LANE, LN_SIN}, {"cos", IN_LANE, LN_COS}, {"tan", IN_LANE, LN_TAN}, {"asin", IN_LANE, LN_ASIN},
    {"acos", IN_LANE, LN_ACOS}, {"atan", IN_LANE, LN_ATAN}, {"sinh", IN_LANE, LN_SINH}, {"cosh", IN_LANE, LN_COSH}, {"tanh", IN_LANE, LN_TANH},
    {"atan2", IN_LANE, LN_ATAN2}, {"ldexp", IN_LANE, LN_LDEXP},
    {"vector.reduce.add", IN_REDUCE, OP_ADD}, {"vector.reduce.mul", IN_REDUCE, OP_MUL}, {"vector.reduce.and", IN_REDUCE, OP_AND},
    {"vector.reduce.or", IN_REDUCE, OP_OR}, {"vector.reduce.xor", IN_REDUCE, OP_XOR}, {"vector.reduce.smax", IN_REDUCE, LN_SMAX},
    {"vector.reduce.smin", IN_REDUCE, LN_SMIN}, {"vector.reduce.umax", IN_REDUCE, LN_UMAX}, {"vector.reduce.umin", IN_REDUCE, LN_UMIN},
    {"vector.reduce.fmax", IN_REDUCE, LN_MAXNUM}, {"vector.reduce.fmin", IN_REDUCE, LN_MINNUM}, {"vector.reduce.fmaximum", IN_REDUCE, LN_MAXIMUM},
    {"vector.reduce.fminimum", IN_REDUCE, LN_MINIMUM}, {"vector.reduce.fadd", IN_REDUCE, OP_FADD}, {"vector.reduce.fmul", IN_REDUCE, OP_FMUL},
};

// A value of Codegen::intrinsics: 0 (not an intrinsic), one more than an entry of ENTRIES, X86_FIRST
// plus an entry of cg_x86.cpp's table, or NOT_KNOWN.
constexpr u32 X86_FIRST = 0x1000, NOT_KNOWN = 0xFFFF;

// (The longest name that fits: "round" is not "roundeven", but "va_start.p0" is "va_start".)
u32 find_entry(Str name) {
    u32 found = NOT_KNOWN;
    u64 found_len = 0;
    for (u32 k = 0; k < sizeof(ENTRIES) / sizeof(ENTRIES[0]); k++) {
        u64 len = strlen(ENTRIES[k].name);
        if (name.len < len || memcmp(name.data, ENTRIES[k].name, len) != 0) continue;
        if (name.len != len && name.data[len] != '.') continue;
        if (len > found_len) {
            found = k + 1;
            found_len = len;
        }
    }
    return found;
}

Entry entry_of(u32 which) { return which && which < X86_FIRST ? ENTRIES[which - 1] : Entry{}; }

// A call of a C function with arguments that each fit a general register. Variables may have the registers that it
// changes until then, so nothing is written before all are read, as in gen_call.
void call_library(FnCg* c, const char* name, const CallArg* args, u32 count) {
    static constexpr Reg registers[] = {RCX, RDX, R8, R9};
    RegMove moves[4] = {};
    Mem stored[4] = {};
    u32 move_count = 0, in_memory = 0, made_here = 0;
    for (u32 k = 0; k < count; k++) {
        const Operand o = args[k].value;
        const Value* v = is_value(o) ? value_of(c, o) : nullptr;
        if (!v || (v->flags & VF_LAZY)) {
            made_here |= 1u << k;
            continue;
        }
        Reg from = v->reg != NO_REG ? v->reg : home_reg(c, v);
        if (from == NO_REG && (v->flags & VF_IN_MEM)) {
            in_memory |= 1u << k;
            stored[k] = frame_mem(c, v->slot);
            continue;
        }
        if (from == NO_REG) from = use_reg(c, o, args[k].type);
        else c->locked |= reg_bit(from);
        if (from != registers[k]) moves[move_count++] = RegMove{registers[k], from};
    }
    for (u32 k = 0; k < count; k++) consume(c, args[k].value);
    spill_volatile(c);
    move_at_once(c, moves, move_count, false);
    c->flags_free = true;
    for (u32 k = 0; k < count; k++) {
        c->locked = c->taken = ~0u & ~reg_bit(registers[k]);
        if (in_memory & 1u << k) x_load(&c->a, type_info(c, args[k].type).size, registers[k], stored[k]);
        if (made_here & 1u << k) load_to(c, registers[k], args[k].value, args[k].type);
    }
    c->flags_free = false;
    c->locked = c->taken = 0;
    call_runtime(c, name);
}

void consume_args(FnCg* c, const CallWords* call, const CallArg* args) {
    for (u32 k = 0; k < call->arg_count; k++) consume(c, args[k].value);
}

constexpr i64 INLINE_COPY = 128;  // bytes: a longer copy is a call

// Whether so many bytes are read by one instruction, before any is written.
bool moves_at_once(i64 size) { return size == 0 || size == 1 || size == 2 || size == 4 || size == 8 || size == 16; }

void gen_memcpy(FnCg* c, const CallArg* args) {
    i64 size = 0;
    if (const_int(c, args[2].value, args[2].type, &size) && size >= 0 && size <= INLINE_COPY) {
        if (size) {
            Mem to = use_address(c, args[0].value), from = use_address(c, args[1].value);
            copy_mem(c, to, from, static_cast<u32>(size));
        }
        for (u32 k = 0; k < 2; k++) consume_address(c, args[k].value);
        return;
    }
    call_library(c, "memcpy", args, 3);
}

constexpr i64 INLINE_MOVE = 32;

// Both halves are read before any is written, as what is copied may be partly where it is copied to.
void gen_memmove(FnCg* c, const CallArg* args) {
    i64 size = 0;
    if (!const_int(c, args[2].value, args[2].type, &size) || size < 0 || size > INLINE_MOVE) {
        call_library(c, "memmove", args, 3);
        return;
    }
    if (moves_at_once(size)) {
        gen_memcpy(c, args);
        return;
    }
    Asm* a = &c->a;
    const Mem to = use_address(c, args[0].value), from = use_address(c, args[1].value);
    const u32 part = size > 16 ? 16 : size > 8 ? 8 : size > 4 ? 4 : 2;
    const i32 second = static_cast<i32>(size) - static_cast<i32>(part);  // (the two overlap when it is not twice the part)
    if (part == 16) {
        const Reg x = take_x(c);
        x_rm(a, X_MOVUPS, XSCRATCH, from);
        x_rm(a, X_MOVUPS, x, mem_plus(from, second));
        x_rm(a, X_MOVUPS_ST, XSCRATCH, to);
        x_rm(a, X_MOVUPS_ST, x, mem_plus(to, second));
    } else {
        const Reg r = take_reg(c, C_GPR);
        mov_rm(a, part, SCRATCH, from);
        mov_rm(a, part, r, mem_plus(from, second));
        mov_mr(a, part, to, SCRATCH);
        mov_mr(a, part, mem_plus(to, second), r);
    }
    for (u32 k = 0; k < 2; k++) consume_address(c, args[k].value);
}

void gen_memset(FnCg* c, const CallArg* args) {
    Asm* a = &c->a;
    i64 size = 0, value = 0;
    if (!const_int(c, args[2].value, args[2].type, &size) || size < 0 || size > INLINE_COPY || !const_int(c, args[1].value, T_I8, &value)) {
        call_library(c, "memset", args, 3);
        return;
    }
    if (size) {
        Mem to = use_address(c, args[0].value);
        u32 at = 0, n = static_cast<u32>(size);
        if ((value & 0xFF) == 0) {
            zero_mem(c, to, n);
        } else {
            mov_ri(a, SCRATCH, 0x0101010101010101u * static_cast<u64>(value & 0xFF));
            for (u32 step = 8; step; step /= 2) {
                for (; n - at >= step; at += step) mov_mr(a, step, mem_plus(to, static_cast<i32>(at)), SCRATCH);
            }
        }
    }
    consume_address(c, args[0].value);
}

// A float or double, for which there are the instructions of a vector: it is the first lane of one.
void gen_scalar_as_lane(FnCg* c, u32 i, u32 op, const CallArg* args, u32 count) {
    const TyInfo ti = type_info(c, args[0].type);
    Reg x = use_reg(c, args[0].value, args[0].type), to = take_x(c);
    if (sse_rounding(op)) {
        x_rri(&c->a, ti.size == 8 ? X_ROUNDSD : X_ROUNDSS, to, x, sse_rounding(op));
    } else {
        Reg y = use_reg(c, args[1].value, args[1].type), spare = take_x(c);
        VecInfo v = {};
        v.kind = ti.kind;
        v.count = 1;
        v.bits = ti.bits;
        v.stride = ti.size;
        move_x(c, to, x);
        sse_lanes(c, op, v, to, y, NO_REG, spare);
    }
    for (u32 k = 0; k < count; k++) consume(c, args[k].value);
    def_from(c, i, to);
}

void gen_lane_call(FnCg* c, u32 i, const Inst& inst, u32 op, const CallWords* call, const CallArg* args) {
    Asm* a = &c->a;
    u32 count = op == LN_FSHL || op == LN_FSHR || op == LN_FMA || op == LN_FMULADD ? 3 : 2;
    if (op == LN_ABS || op == LN_CTLZ || op == LN_CTTZ || call->arg_count < 2) count = 1;
    bool overflow = op >= LN_UADD_O && op <= LN_SMUL_O;
    if (is_vector(c, args[0].type)) {
        if (overflow) {
            cg_fail(c, "overflow arithmetic on vectors");
            return;
        }
        Operand operands[3] = {};
        TypeId types[3] = {};
        for (u32 k = 0; k < count; k++) {
            operands[k] = args[k].value;
            types[k] = args[k].type;
        }
        u32 wide = op;
        if (is_mask(type_info(c, args[0].type))) {
            // (Numbers of one bit, 0 and -1, in lanes of more: where a wider number would leave the two, it stays here.)
            if (op == LN_ABS) {
                Reg x = use_reg(c, operands[0], types[0]);
                consume(c, operands[0]);
                move_x(c, def_reg(c, i, x), x);
                def_done(c, i);
                return;
            }
            if (op == LN_SADD_SAT) wide = OP_OR;
            if (op == LN_SSUB_SAT) wide = LN_USUB_SAT;
        }
        if (gen_sse_lanes(c, i, wide, operands, args[0].type, count)) return;
        gen_lanes(c, i, op, 0, operands, types, count);
        return;
    }
    const TyInfo ti = type_info(c, args[0].type);
    if ((ti.kind == TY_FLOAT || ti.kind == TY_DOUBLE) && (op == LN_MAXNUM || op == LN_MINNUM || (sse_rounding(op) && has_feature(c, FA_SSE41)))) {
        gen_scalar_as_lane(c, i, op, args, count);
        return;
    }
    if (ti.cls == C_XMM) {
        static constexpr Reg registers[] = {XMM0, XMM1, XMM2};
        for (u32 k = 0; k < count; k++) load_fixed(c, type_info(c, args[k].type).cls == C_XMM ? registers[k] : RDX, args[k].value, args[k].type);
        for (u32 k = 0; k < count; k++) consume(c, args[k].value);
        bool in_place = ti.kind != TY_HALF && (op == LN_FABS || op == LN_COPYSIGN || op == LN_SQRT || op == LN_FMULADD);
        if (ti.kind == TY_HALF) claim(c, RAX);
        if (!in_place) spill_volatile(c);
        lane_fp(c, op, 0, ti.kind);
        c->taken = c->locked = reg_bit(XMM0);
        def_from(c, i, XMM0);
        return;
    }
    if (ti.cls == C_MEM) {
        if (!gen_wide_intrinsic(c, i, inst, op, args)) cg_fail(c, "an operation on an integer of %u bits", ti.bits);
        return;
    }
    i64 by = 0;
    if ((op == LN_FSHL || op == LN_FSHR) && args[0].value == args[1].value && (ti.bits == 32 || ti.bits == 64) && const_int(c, args[2].value, args[2].type, &by)) {
        // A rotation.
        Reg x = use_reg(c, args[0].value, args[0].type);
        consume_args(c, call, args);
        Reg to = def_reg(c, i, x);
        if (to != x) mov_rr(a, ti.size, to, x);
        shift_ri(a, op == LN_FSHL ? SH_ROL : SH_ROR, ti.size, to, static_cast<u8>(by & (ti.bits - 1)));
        def_done(c, i, ti.bits == 32 ? VF_ZX : u8{0});
        return;
    }
    if (op == LN_BSWAP && (ti.bits == 16 || ti.bits == 32 || ti.bits == 64)) {
        const u32 size = ti.bits == 64 ? 8 : 4;
        Reg x = use_reg(c, args[0].value, args[0].type);
        consume_args(c, call, args);
        Reg to = def_reg(c, i, x);
        if (to != x) mov_rr(a, size, to, x);
        bswap_r(a, size, to);
        if (ti.bits == 16) shift_ri(a, SH_SHR, 4, to, 16);
        def_done(c, i, ti.bits == 64 ? u8{0} : VF_ZX);
        return;
    }
    i64 poison = 0;
    const bool population = op == LN_CTPOP && has_feature(c, FA_POPCNT);
    const bool counts = (op == LN_CTTZ || op == LN_CTLZ) && const_int(c, args[1].value, args[1].type, &poison) && poison;
    if ((ti.bits == 32 || ti.bits == 64) && (population || counts)) {
        // One instruction, or two. (Where there is no tzcnt its bytes are bsf's, which only differs for a zero.)
        Reg x = use_reg(c, args[0].value, args[0].type);
        consume_args(c, call, args);
        Reg to = def_reg(c, i, x);
        // (Some processors wait for what was there, which costs most where one number after the other is counted. For tzcnt
        // those are from before 2015.)
        if (to != x && op != LN_CTTZ) alu_rr(a, ALU_XOR, 4, to, to);
        x_rr(a, x_size(population ? X_POPCNT : op == LN_CTTZ ? X_TZCNT : X_BSR, ti.size), to, x);
        if (op == LN_CTLZ && !turned_back(c, i)) alu_ri(a, ALU_XOR, 4, to, static_cast<i32>(ti.bits) - 1);
        def_done(c, i, VF_ZX);
        return;
    }
    static constexpr Reg registers[] = {RAX, RCX, RDX};
    for (u32 k = 0; k < count; k++) load_fixed(c, registers[k], args[k].value, args[k].type);
    for (u32 k = count; k < 3; k++) claim(c, registers[k]);
    claim(c, R8);
    consume_args(c, call, args);
    lane_int(c, op, 0, ti.bits);
    if (overflow) {
        Mem to = def_mem(c, i);
        store_scalar(c, to, RAX, args[0].type);
        mov_mr(a, 1, mem_plus(to, static_cast<i32>(type_member_offset(c->m, inst.type, 1))), RCX);
        return;
    }
    def_from(c, i, RAX, ti.bits == 32 ? VF_ZX : u8{0});
}

void gen_reduce(FnCg* c, u32 i, u32 op, const CallArg* args) {
    // (Those of fadd and fmul have a first operand to begin with.)
    bool start = op == OP_FADD || op == OP_FMUL;
    const CallArg& vector = args[start];
    const VecInfo v = vec_info(c, vector.type);
    bool fp = type_info(c, v.elem).cls == C_XMM;
    if (!fp && type_info(c, v.elem).cls != C_GPR) {
        cg_fail(c, "a reduction of this type");
        return;
    }
    if (gen_sse_reduce(c, i, op, vector.value, vector.type, start, start ? args[0].value : 0)) return;
    Mem in = use_any_mem(c, vector.value, vector.type), first = in;
    if (start) first = use_any_mem(c, args[0].value, args[0].type);
    for (u32 k = 0; k <= u32{start}; k++) consume(c, args[k].value);
    spill_volatile(c);
    load_scalar(c, fp ? XMM0 : RAX, first, v.elem);
    for (u32 lane = start ? 0 : 1; lane < v.count; lane++) {
        load_scalar(c, fp ? XMM1 : RCX, mem_plus(in, static_cast<i32>(lane * v.stride)), v.elem);
        if (fp) lane_fp(c, op, 0, v.kind);
        else lane_int(c, op, 0, v.bits);
    }
    c->taken = c->locked = reg_bit(fp ? XMM0 : RAX);
    def_from(c, i, fp ? XMM0 : RAX);
}

// The numbers of each class are one or two ranges of the bits, read as an integer without a sign.
struct Range { u64 first, last; };
u32 fpclass_ranges(u8 kind, i64 mask, Range* ranges) {
    bool wide = kind == TY_DOUBLE, half = kind == TY_HALF;
    u64 sign = wide ? u64{1} << 63 : half ? 0x8000 : u64{1} << 31, inf = wide ? 0x7FF0000000000000 : half ? 0x7C00 : 0x7F800000;
    u64 quiet = wide ? 0x7FF8000000000000 : half ? 0x7E00 : 0x7FC00000, normal = wide ? 0x0010000000000000 : half ? 0x0400 : 0x00800000;
    u32 count = 0;
    auto add = [&](u32 bit, u64 first, u64 last) {
        if (!(mask >> bit & 1)) return;
        if (count && ranges[count - 1].last + 1 == first) ranges[count - 1].last = last;
        else ranges[count++] = Range{first, last};
    };
    add(6, 0, 0);
    add(7, 1, normal - 1);
    add(8, normal, inf - 1);
    add(9, inf, inf);
    add(0, inf + 1, quiet - 1);
    add(1, quiet, sign - 1);
    add(5, sign, sign);
    add(4, sign + 1, sign + normal - 1);
    add(3, sign + normal, sign + inf - 1);
    add(2, sign + inf, sign + inf);
    add(0, sign + inf + 1, sign + quiet - 1);
    add(1, sign + quiet, sign + sign - 1);
    return count;
}

void gen_is_fpclass(FnCg* c, u32 i, const CallArg* args) {
    Asm* a = &c->a;
    bool vector = is_vector(c, args[0].type);
    const TypeId t = vector ? vec_info(c, args[0].type).elem : args[0].type;
    const TyInfo ti = type_info(c, t);
    i64 mask = 0;
    if ((ti.kind != TY_FLOAT && ti.kind != TY_DOUBLE && ti.kind != TY_HALF) || !const_int(c, args[1].value, args[1].type, &mask)) {
        cg_fail(c, "llvm.is.fpclass of this type");
        return;
    }
    Range ranges[12] = {};
    u32 count = fpclass_ranges(ti.kind, mask, ranges);
    u32 size = ti.size;
    Reg bits = take_g(c), sum = take_g(c), with = take_g(c);
    auto test = [&]() {
        alu_rr(a, ALU_XOR, 4, sum, sum);
        for (u32 k = 0; k < count; k++) {
            mov_rr(a, size, SCRATCH, bits);
            mov_ri(a, with, ranges[k].first);
            alu_rr(a, ALU_SUB, size, SCRATCH, with);
            mov_ri(a, with, ranges[k].last - ranges[k].first);
            alu_rr(a, ALU_CMP, size, SCRATCH, with);
            setcc(a, CC_BE, SCRATCH);
            alu_rr(a, ALU_OR, 1, sum, SCRATCH);
        }
    };
    if (vector) {
        const VecInfo v = vec_info(c, args[0].type);
        const bool in_reg = c->values[i].cls != C_MEM;
        const u32 share = in_reg ? 16 / v.count : 1;
        Mem in = use_any_mem(c, args[0].value, args[0].type), to = in_reg ? frame_mem(c, temp_slot(c, 16)) : def_mem(c, i);
        for (u32 lane = 0; lane < v.count; lane++) {
            Mem at = mem_plus(in, static_cast<i32>(lane * v.stride));
            if (ti.store == 2) x_rm(a, X_MOVZX16, bits, at);
            else mov_rm(a, ti.store, bits, at);
            test();
            mov_mr(a, 1, mem_plus(to, static_cast<i32>(lane * share)), sum);
        }
        consume(c, args[0].value);
        if (in_reg) {
            Reg r = def_reg(c, i);
            x_load(a, 16, r, to);
            spread_low_bits(c, r, share);
            def_done(c, i);
        }
        return;
    }
    x_rr(a, size == 8 ? X_MOVD_FROM_XMM | E_W : X_MOVD_FROM_XMM, use_reg(c, args[0].value, args[0].type), bits);
    if (ti.kind == TY_HALF) x_rr(a, X_MOVZX16, bits, bits);
    test();
    consume(c, args[0].value);
    def_from(c, i, sum, VF_ZX);
}

// The number between 0.5 and 1, and the exponent, by the C library's function for a double: it is
// exact for every smaller type, and Windows has no other.
void gen_frexp(FnCg* c, u32 i, const Inst& inst, const CallArg* args) {
    Asm* a = &c->a;
    bool vector = is_vector(c, args[0].type);
    const VecInfo v = vector ? vec_info(c, args[0].type) : VecInfo{};
    TypeId t = vector ? v.elem : args[0].type, exponent = type_member(c->m, inst.type, 1);
    if (vector) exponent = c->m->types[exponent].elem;
    const TyInfo ti = type_info(c, t);
    if (ti.cls != C_XMM || type_info(c, exponent).cls != C_GPR) {
        cg_fail(c, "llvm.frexp of this type");
        return;
    }
    Mem in = use_any_mem(c, args[0].value, args[0].type), to = def_mem(c, i), slot = frame_mem(c, temp_slot(c, 8));
    Mem exponents = mem_plus(to, static_cast<i32>(type_member_offset(c->m, inst.type, 1)));
    consume(c, args[0].value);
    spill_volatile(c);
    for (u32 lane = 0; lane < (vector ? v.count : 1); lane++) {
        load_scalar(c, XMM0, mem_plus(in, static_cast<i32>(lane * v.stride)), t);
        if (t != T_DOUBLE) lane_cast(c, OP_FPEXT, t, T_DOUBLE);
        lea(a, RDX, slot);
        call_runtime(c, "frexp");
        if (t != T_DOUBLE) lane_cast(c, OP_FPTRUNC, T_DOUBLE, t);
        store_scalar(c, mem_plus(to, static_cast<i32>(lane * v.stride)), XMM0, t);
        mov_rm(a, 4, RAX, slot);
        store_scalar(c, mem_plus(exponents, static_cast<i32>(lane * type_info(c, exponent).store)), RAX, exponent);
    }
}

// The rounding mode, as C numbers it (0: to zero, 1: to nearest, 2: up, 3: down), of the SSE unit's
// control register, which numbers it otherwise: each table has two bits for each number.
void gen_get_rounding(FnCg* c, u32 i) {
    Asm* a = &c->a;
    Mem slot = frame_mem(c, temp_slot(c, 8));
    claim(c, RCX);
    Reg to = take_g(c);
    x_rm(a, E_0F | 0xAE, 3, slot);  // stmxcsr
    mov_rm(a, 4, RCX, slot);
    shift_ri(a, SH_SHR, 4, RCX, 12);
    alu_ri(a, ALU_AND, 4, RCX, 6);
    mov_ri(a, to, 0x2D);
    shift_rcl(a, SH_SHR, 4, to);
    alu_ri(a, ALU_AND, 4, to, 3);
    def_from(c, i, to, VF_ZX);
}
void gen_set_rounding(FnCg* c, const CallArg* args) {
    Asm* a = &c->a;
    Mem slot = frame_mem(c, temp_slot(c, 8));
    load_fixed(c, RCX, args[0].value, args[0].type);
    Reg mode = take_g(c);
    alu_rr(a, ALU_ADD, 4, RCX, RCX);
    alu_ri(a, ALU_AND, 4, RCX, 6);
    mov_ri(a, mode, 0x63);
    shift_rcl(a, SH_SHR, 4, mode);
    alu_ri(a, ALU_AND, 4, mode, 3);
    // Both units: bits 10 and 11 of the x87 one's word, 13 and 14 of the SSE one's.
    shift_ri(a, SH_SHL, 4, mode, 10);
    x_rm(a, 0xD9, 7, slot);  // fnstcw
    x_rm(a, X_MOVZX16, RCX, slot);
    alu_ri(a, ALU_AND, 4, RCX, ~0xC00);
    alu_rr(a, ALU_OR, 4, RCX, mode);
    mov_mr(a, 2, slot, RCX);
    x_rm(a, 0xD9, 5, slot);  // fldcw
    shift_ri(a, SH_SHL, 4, mode, 3);
    x_rm(a, E_0F | 0xAE, 3, slot);  // stmxcsr
    mov_rm(a, 4, RCX, slot);
    alu_ri(a, ALU_AND, 4, RCX, ~0x6000);
    alu_rr(a, ALU_OR, 4, RCX, mode);
    mov_mr(a, 4, slot, RCX);
    x_rm(a, E_0F | 0xAE, 2, slot);  // ldmxcsr
    consume(c, args[0].value);
}

void gen_sjlj_setjmp(FnCg* c, u32 i, const CallArg* args) {
    // The frontend has stored the frame and the stack pointer; the second word is where to go on.
    // A longjmp comes back with those two registers alone, and everything here is in the frame.
    Asm* a = &c->a;
    load_fixed(c, RAX, args[0].value, args[0].type);
    consume(c, args[0].value);
    spill_volatile(c);
    u32 again = asm_label(a), done = asm_label(a);
    lea(a, SCRATCH, Mem{MEM_BLOCK, NO_REG, NO_REG, 0, 0, {}, 0, again});
    mov_mr(a, 8, mem_base(RAX, 8), SCRATCH);
    mov_ri(a, RAX, 0);
    jmp_to(a, done);
    asm_bind(a, again);
    mov_ri(a, RAX, 1);
    asm_bind(a, done);
    c->taken = c->locked = reg_bit(RAX);
    def_from(c, i, RAX);
}

}  // namespace

void find_intrinsics(const Module* m, Codegen* cg) {
    for (u32 k = 0; k < m->symbols.count; k++) {
        const Symbol& s = m->symbols.data[k];
        u32 which = 0;
        if (s.kind == SYM_FUNCTION && !(s.flags & SF_DEFINED)) {
            Str name = symbol_name(m, k);
            if (name_starts(name, "llvm.x86.")) {
                u32 entry = find_x86_intrinsic(Str{name.data + 9, name.len - 9});
                which = entry == ~0u ? NOT_KNOWN : X86_FIRST + entry;
            } else if (name_starts(name, "llvm.")) {
                which = find_entry(Str{name.data + 5, name.len - 5});
            }
        }
        cg->intrinsics.push(static_cast<u16>(which));
    }
}

bool intrinsic_ignores_arguments(u32 which) {
    u8 special = entry_of(which).special;
    return special == IN_NOTHING || special == IN_ZERO;
}

bool intrinsic_gives_argument(u32 which) { return entry_of(which).special == IN_SAME; }
bool intrinsic_traps(u32 which) { return entry_of(which).special == IN_TRAP; }

u8 intrinsic_lane_kind(u32 which) {
    const Entry e = entry_of(which);
    return e.special == IN_LANE ? e.op : u8{LN_NONE};
}

u32 intrinsic_x86_registers(u32 which) { return which >= X86_FIRST && which != NOT_KNOWN ? x86_registers(which - X86_FIRST) : ~0u; }

u32 copied_in_place(FnCg* c, const CallWords* call, u32 which) {
    const u32 special = entry_of(which).special;
    if (special != IN_MEMCPY && special != IN_MEMMOVE && special != IN_MEMSET) return 0;
    const CallArg* args = reinterpret_cast<const CallArg*>(reinterpret_cast<const u32*>(call) + CALL_WORDS);
    i64 size = 0, value = 0;
    if (!const_int(c, args[2].value, args[2].type, &size) || size < 0 || size > (special == IN_MEMMOVE ? INLINE_MOVE : INLINE_COPY)) return 0;
    if (special != IN_MEMSET) return 2;
    return const_int(c, args[1].value, T_I8, &value);
}

// Whether the zeroes above the highest bit set, which `bsr` numbers from below, are counted for nothing but its number: "63 - zeroes",
// which is "zeroes ^ 63" and comes next. It is there already.
bool turned_back(FnCg* c, u32 i) {
    if (i + 1 >= c->f->inst_count || c->insts[i].op != OP_CALL || c->values[i].uses != 1 || (c->values[i].flags & VF_CROSS)) return false;
    const Inst& next = c->insts[i + 1];
    const TyInfo ti = type_info(c, next.type);
    i32 with = 0;
    if (next.op != OP_XOR || next.a != op_value(i + 1) || (ti.bits != 32 && ti.bits != 64) || !const_i32(c, next.b, next.type, &with) || with != static_cast<i32>(ti.bits) - 1) return false;
    const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + c->insts[i].a);
    const u32 which = called_intrinsic(c, call);
    i64 poison = 0;
    if (!which || call->arg_count != 2 || intrinsic_lane_kind(which) != LN_CTLZ) return false;
    const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + c->insts[i].a + CALL_WORDS);
    return const_int(c, args[1].value, args[1].type, &poison) && poison;
}

bool is_breakpoint(u32 which) { return entry_of(which).special == IN_DEBUGTRAP; }

bool intrinsic_leaves_zeroes(FnCg* c, const CallWords* call, u32 which) {
    if (which >= X86_FIRST) return which != NOT_KNOWN && x86_gives_number(which - X86_FIRST);
    const u32 lane = intrinsic_lane_kind(which);
    if (lane == LN_CTPOP) return has_feature(c, FA_POPCNT);
    if (lane != LN_CTTZ && lane != LN_CTLZ) return false;
    const CallArg* args = reinterpret_cast<const CallArg*>(reinterpret_cast<const u32*>(call) + CALL_WORDS);
    i64 poison = 0;
    return const_int(c, args[1].value, args[1].type, &poison) && poison;
}

bool intrinsic_in_place(u32 which) { return which >= X86_FIRST && which != NOT_KNOWN && x86_in_place(which - X86_FIRST); }

bool intrinsic_takes_signs(u32 which) { return which >= X86_FIRST && which != NOT_KNOWN && x86_takes_signs(which - X86_FIRST); }

bool intrinsic_is_plain_call(FnCg* c, const CallWords* call, u32 which) {
    const u32 special = entry_of(which).special;
    return (special == IN_MEMCPY || special == IN_MEMMOVE || special == IN_MEMSET) && !copied_in_place(c, call, which);
}

bool intrinsic_calls(FnCg* c, const CallWords* call, u32 which) {
    const Entry e = entry_of(which);
    switch (e.special) {
        case IN_LANE: return e.op > LN_FABS;
        case IN_REDUCE: return e.op >= LN_FP || (e.op >= OP_FADD && e.op <= OP_FREM);
        case IN_MEMCPY: case IN_MEMMOVE: case IN_MEMSET: return !copied_in_place(c, call, which);
        case IN_FREXP: case IN_LROUND: case IN_LLROUND: case IN_LRINT: return true;
        default: return false;
    }
}

void gen_intrinsic(FnCg* c, u32 i, const Inst& inst, const CallWords* call, const CallArg* args, u32 which) {
    Asm* a = &c->a;
    const Str name = symbol_name(c->m, op_payload(call->callee));
    if (which >= X86_FIRST) {
        if (which == NOT_KNOWN || !gen_x86_intrinsic(c, i, inst, call, args, which - X86_FIRST)) cg_fail(c, "%.*s", static_cast<int>(name.len), name.data);
        return;
    }
    const Entry e = entry_of(which);
    switch (e.special) {
        case IN_LANE: gen_lane_call(c, i, inst, e.op, call, args); break;
        case IN_REDUCE: gen_reduce(c, i, e.op, args); break;
        case IN_NOTHING: break;
        case IN_ZERO: case IN_OBJECTSIZE: {
            i64 smallest = 1;
            if (e.special == IN_OBJECTSIZE) {
                const_int(c, args[1].value, args[1].type, &smallest);
                consume_args(c, call, args);
            }
            Reg to = def_reg(c, i);
            // (A size that is not known is -1, or 0 when the smallest possible is asked for.)
            mov_ri(a, to, smallest & 1 ? 0 : ~u64{0});
            def_done(c, i);
            break;
        }
        case IN_SAME: {
            Inst same = {};
            same.op = OP_FREEZE;
            same.type = args[0].type;
            same.a = args[0].value;
            gen_freeze(c, i, same);
            for (u32 k = 1; k < call->arg_count; k++) consume(c, args[k].value);
            break;
        }
        case IN_MEMCPY: gen_memcpy(c, args); break;
        case IN_MEMMOVE: {
            gen_memmove(c, args);
            break;
        }
        case IN_MEMSET: gen_memset(c, args); break;
        case IN_VA_START: {
            Mem list = use_address(c, args[0].value);
            lea(a, SCRATCH, incoming_mem(c, c->arg_slots));
            mov_mr(a, 8, list, SCRATCH);
            consume(c, args[0].value);
            break;
        }
        case IN_VA_COPY:
            copy_mem(c, use_address(c, args[0].value), use_address(c, args[1].value), 8);
            consume_args(c, call, args);
            break;
        case IN_STACKSAVE: {
            Reg to = def_reg(c, i);
            mov_rr(a, 8, to, RSP);
            def_done(c, i);
            break;
        }
        case IN_STACKRESTORE:
            mov_rr(a, 8, RSP, use_last(c, args[0].value, args[0].type));
            break;
        case IN_RETURNADDRESS: case IN_ADDRESSOFRETURNADDRESS: case IN_FRAMEADDRESS: {
            i64 level = 0;
            if (call->arg_count) const_int(c, args[0].value, args[0].type, &level);
            Reg to = def_reg(c, i);
            Mem at = mem_plus(incoming_mem(c, 0), -8);
            // (What an outer level is only its own function knows: no return address, and the end of this frame.)
            if (level && e.special == IN_RETURNADDRESS) mov_ri(a, to, 0);
            else if (level) lea(a, to, incoming_mem(c, 0));
            else if (e.special == IN_RETURNADDRESS) mov_rm(a, 8, to, at);
            else if (e.special == IN_ADDRESSOFRETURNADDRESS) lea(a, to, at);
            // (The address the unwinder knows the frame by: what the stack pointer is after the prologue.)
            else lea(a, to, frame_mem(c, 0));
            def_done(c, i);
            break;
        }
        case IN_SJLJ_SETJMP: gen_sjlj_setjmp(c, i, args); break;
        case IN_SJLJ_LONGJMP: {
            Reg buffer = use_reg(c, args[0].value, args[0].type);
            mov_rr(a, 8, SCRATCH, buffer);
            mov_rm(a, 8, RAX, mem_base(SCRATCH, 8));
            mov_rm(a, 8, RBP, mem_base(SCRATCH, 0));
            mov_rm(a, 8, RSP, mem_base(SCRATCH, 16));
            jmp_r(a, RAX);
            break;
        }
        case IN_TRAP: ud2(a); break;
        case IN_DEBUGTRAP:
            c->traps.push(asm_at(a));
            int3(a);
            break;
        case IN_IS_FPCLASS: gen_is_fpclass(c, i, args); break;
        case IN_PTRMASK: {
            Inst both = {};
            both.op = OP_AND;
            both.type = T_I64;
            both.a = args[0].value;
            both.b = args[1].value;
            gen_binary(c, i, both);
            break;
        }
        case IN_LROUND: case IN_LLROUND: {
            const TyInfo ti = type_info(c, args[0].type);
            load_fixed(c, XMM0, args[0].value, args[0].type);
            consume(c, args[0].value);
            spill_volatile(c);
            bool wide = ti.kind == TY_DOUBLE;
            call_runtime(c, e.special == IN_LROUND ? (wide ? "lround" : "lroundf") : (wide ? "llround" : "llroundf"));
            c->taken = c->locked = reg_bit(RAX);
            def_from(c, i, RAX);
            break;
        }
        case IN_LRINT: {
            const TyInfo ti = type_info(c, args[0].type);
            Reg x = use_last(c, args[0].value, args[0].type);
            Reg to = def_reg(c, i);
            Enc convert = ti.kind == TY_DOUBLE ? X_CVTSD2SI : X_CVTSS2SI;
            x_rr(a, c->values[i].size == 8 ? convert | E_W : convert, to, x);
            def_done(c, i);
            break;
        }
        case IN_FREXP: gen_frexp(c, i, inst, args); break;
        case IN_UNWIND_INIT: break;  // (scan_calls had every register saved)
        // Slots of this function that its filters and __finally blocks, functions of their own, find by the
        // address of its frame: what the unwinder gives them, and llvm.localaddress.
        case IN_LOCALESCAPE:
            for (u32 k = 0; k < call->arg_count; k++) {
                const Value* v = is_value(args[k].value) ? value_of(c, args[k].value) : nullptr;
                if (!v || !(v->flags & VF_LAZY) || v->var) return cg_fail(c, "llvm.localescape of what is not at a fixed place in the frame");
                c->cg->escaped.push(EscapedSlot{c->f->symbol, k, static_cast<u32>(v->slot)});
                consume(c, args[k].value);
            }
            break;
        case IN_LOCALRECOVER: {
            i64 index = 0;
            const_int(c, args[2].value, args[2].type, &index);
            Reg frame = use_last(c, args[1].value, args[1].type);
            Reg to = def_reg(c, i, frame);
            lea(a, to, mem_base(frame, 0x7FFFFF00));  // (codegen_module puts the distance there)
            c->recovers.push(EscapedSlot{op_payload(args[0].value), static_cast<u32>(index), asm_at(a) - 4});
            def_done(c, i);
            break;
        }
        case IN_LOCALADDRESS: {
            Reg to = def_reg(c, i);
            mov_rr(a, 8, to, frame_base(c));
            def_done(c, i);
            break;
        }
        case IN_RECOVERFP: {
            Inst same = {};
            same.op = OP_FREEZE;
            same.type = args[1].type;
            same.a = args[1].value;
            gen_freeze(c, i, same);
            break;
        }
        case IN_EXCEPTIONCODE: {
            i32 slot = value_of(c, args[0].value)->slot;
            if (c->eh != EH_SEH || slot == NO_SLOT) return cg_fail(c, "llvm.eh.exceptioncode outside an __except block");
            Reg to = def_reg(c, i);
            mov_rm(a, 4, to, frame_mem(c, slot));
            def_done(c, i);
            break;
        }
        case IN_GET_ROUNDING: gen_get_rounding(c, i); break;
        case IN_SET_ROUNDING: gen_set_rounding(c, args); break;
        case IN_READCYCLES: gen_x86_intrinsic(c, i, inst, call, args, find_x86_intrinsic(str_lit("rdtsc"))); break;
        default: cg_fail(c, "%.*s", static_cast<int>(name.len), name.data); break;
    }
    if (inst.op == OP_INVOKE) {
        gen_edge(c, call->normal);
        jump_to_block(c, call->normal);
    }
}

}  // namespace uc::be
