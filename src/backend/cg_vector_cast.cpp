// Vectors: casts, which make lanes wider or narrower and change their kind, and masks as bits.
//
// A cast works out each 16 bytes of its result: the lanes of the operand they come from are found,
// widened or narrowed, and converted between integers and floating point at 32 bits.
#include "backend/cg.h"

#include <bit>

namespace uc::be {

// ---- lanes of another width -----------------------------------------------------------------------

void widen_lanes(FnCg* c, Reg r, u32 from, u32 to, u32 within, bool sign) {
    Asm* a = &c->a;
    static constexpr Enc low[] = {X_PUNPCKLBW, X_PUNPCKLWD, X_PUNPCKLDQ}, high[] = {X_PUNPCKHBW, X_PUNPCKHWD, X_PUNPCKHDQ};
    const u32 last = min_of(to, 4u);
    u32 size = from, k = static_cast<u32>(std::countr_zero(from));
    if (!sign) x_rr(a, X_PXOR, XSCRATCH, XSCRATCH);
    // With a sign, each lane is put beside itself until it is wide enough, and its top then moved down.
    // (The lanes looked for start at `within`; at every step they are in one half, which is all that is kept.)
    for (; size < last; size *= 2, k++) {
        const bool upper = within >= 8;
        x_rr(a, upper ? high[k] : low[k], r, sign ? r : XSCRATCH);
        within = (within & 7) * 2;
    }
    if (sign && last > from) x_vshift(a, last == 2 ? VS_PSRAW : VS_PSRAD, r, static_cast<u8>(8 * (last - from)));
    if (to != 8 || from == 8) return;
    if (sign) {
        x_rr(a, X_MOVAPS, XSCRATCH, r);
        x_vshift(a, VS_PSRAD, XSCRATCH, 31);
    }
    x_rr(a, within >= 8 ? X_PUNPCKHDQ : X_PUNPCKLDQ, r, XSCRATCH);
}

void narrow_lanes(FnCg* c, Reg* regs, u32 count, u32 from, u32 to, bool mask) {
    Asm* a = &c->a;
    for (u32 size = from; size > to; size /= 2) {
        // (Bytes are packed from numbers of 0 to 255, 16 bits from any sign: made so first, once.)
        if (!mask && size == 4) {
            for (u32 k = 0; k < count; k++) {
                if (to == 1) {
                    x_ro(c, X_PAND, regs[k], splat(c, 0x000000FF000000FF));
                } else {
                    x_vshift(a, VS_PSLLD, regs[k], 16);
                    x_vshift(a, VS_PSRAD, regs[k], 16);
                }
            }
        } else if (!mask && size == 2 && from == 2) {
            for (u32 k = 0; k < count; k++) x_ro(c, X_PAND, regs[k], splat(c, 0x00FF00FF00FF00FF));
        }
        const u32 pairs = (count + 1) / 2;
        for (u32 k = 0; k < pairs; k++) {
            const Reg x = regs[2 * k], y = 2 * k + 1 < count ? regs[2 * k + 1] : x;
            if (size == 8) x_rri(a, X_SHUFPS, x, y, 0x88);
            else x_rr(a, size == 4 ? X_PACKSSDW : mask ? X_PACKSSWB : X_PACKUSWB, x, y);
            regs[k] = x;
        }
        count = pairs;
    }
}

void spread_low_bits(FnCg* c, Reg r, u32 bytes) {
    static constexpr Enc subtract[] = {X_PSUBB, X_PSUBW, X_PSUBD, X_PSUBQ};
    static constexpr u64 bit[] = {0x0101010101010101, 0x0001000100010001, 0x0000000100000001, 1};
    const u32 k = static_cast<u32>(std::countr_zero(bytes));
    x_ro(c, X_PAND, r, splat(c, bit[k]));
    x_rr(&c->a, X_PXOR, XSCRATCH, XSCRATCH);
    x_rr(&c->a, subtract[k], XSCRATCH, r);
    x_rr(&c->a, X_MOVAPS, r, XSCRATCH);
}

// ---- masks as bits --------------------------------------------------------------------------------

void mask_to_bits(FnCg* c, Reg to, Reg mask, u32 count) {
    Asm* a = &c->a;
    switch (count) {
        case 2: x_rr(a, X_MOVMSKPD, to, mask); return;
        case 4: x_rr(a, X_MOVMSKPS, to, mask); return;
        case 8:
            x_rr(a, X_MOVAPS, XSCRATCH, mask);
            x_rr(a, X_PACKSSWB, XSCRATCH, XSCRATCH);
            x_rr(a, X_PMOVMSKB, to, XSCRATCH);
            alu_ri(a, ALU_AND, 4, to, 0xFF);
            return;
        default: x_rr(a, X_PMOVMSKB, to, mask); return;
    }
}

void bits_to_mask(FnCg* c, Reg to, Reg bits, u32 count) {
    Asm* a = &c->a;
    // All of the bits in every lane, of which each keeps its own.
    static constexpr u64 own2[] = {0x0000000100000001, 0x0000000200000002}, own4[] = {0x0000000200000001, 0x0000000800000004},
                         own8[] = {0x0008000400020001, 0x0080004000200010}, own16[] = {0x8040201008040201, 0x8040201008040201};
    const XmmOrMem own = pool_value(c, pool_bytes(c, count == 2 ? own2 : count == 4 ? own4 : count == 8 ? own8 : own16, 16, 16));
    x_rr(a, X_MOVD_TO_XMM, to, bits);
    if (count == 16) {
        x_rr(a, X_PUNPCKLBW, to, to);
        x_rri(a, X_PSHUFLW, to, to, 0x50);
        x_rri(a, X_PSHUFD, to, to, 0x50);
    } else {
        if (count == 8) x_rri(a, X_PSHUFLW, to, to, 0);
        x_rri(a, X_PSHUFD, to, to, 0);
    }
    x_ro(c, X_PAND, to, own);
    if (count == 16) x_ro(c, X_PCMPEQB, to, own);
    else x_ro(c, count == 8 ? X_PCMPEQW : X_PCMPEQD, to, own);
}

void load_mask(FnCg* c, Reg to, const Mem& m, u32 count) {
    if (count == 16) x_rm(&c->a, X_MOVZX16, SCRATCH, m);
    else x_rm(&c->a, X_MOVZX8 & ~static_cast<Enc>(E_BRM), SCRATCH, m);
    bits_to_mask(c, to, SCRATCH, count);
}

void store_mask(FnCg* c, const Mem& m, Reg from, u32 count) {
    mask_to_bits(c, SCRATCH, from, count);
    mov_mr(&c->a, count == 16 ? 2 : 1, m, SCRATCH);
}

namespace {

// A packed vector of i2, i7, i12 or the like, of which none is in two words of 64 bits, to whole bytes for each element, and back.
void unpack_lanes(FnCg* c, const Mem& to, const Mem& from, const VecInfo& v) {
    Asm* a = &c->a;
    const Mem whole = frame_mem(c, temp_slot(c, 16));
    const u32 bytes = (v.count * v.bits + 7) / 8, each = 64 / v.bits;
    for (u32 k = 0; k < v.count; k++) {
        const u32 at = k / each * 8;
        if (k % each == 0) copy_mem(c, whole, mem_plus(from, static_cast<i32>(at)), min_of(bytes - at, 8u));
        mov_rm(a, 8, SCRATCH, whole);
        if (const u32 above = 64 - (k % each + 1) * v.bits) shift_ri(a, SH_SHL, 8, SCRATCH, static_cast<u8>(above));
        shift_ri(a, SH_SHR, 8, SCRATCH, static_cast<u8>(64 - v.bits));
        mov_mr(a, v.stride, mem_plus(to, static_cast<i32>(k * v.stride)), SCRATCH);
    }
}
void pack_lanes(FnCg* c, const Mem& to, const Mem& from, const VecInfo& v) {
    Asm* a = &c->a;
    const Mem whole = frame_mem(c, temp_slot(c, 16));
    const u32 bytes = (v.count * v.bits + 7) / 8, each = 64 / v.bits;
    Reg sum = take_g(c);
    for (u32 k = v.count; k-- > 0;) {
        if (k == v.count - 1 || k % each == each - 1) alu_rr(a, ALU_XOR, 4, sum, sum);
        const Mem lane = mem_plus(from, static_cast<i32>(k * v.stride));
        if (v.stride < 4) x_rm(a, v.stride == 1 ? X_MOVZX8 : X_MOVZX16, SCRATCH, lane);
        else mov_rm(a, v.stride, SCRATCH, lane);
        shift_ri(a, SH_SHL, 8, SCRATCH, static_cast<u8>(64 - v.bits));
        shift_ri(a, SH_SHR, 8, SCRATCH, static_cast<u8>(64 - v.bits));
        shift_ri(a, SH_SHL, 8, sum, static_cast<u8>(v.bits));
        alu_rr(a, ALU_OR, 8, sum, SCRATCH);
        if (k % each) continue;
        const u32 at = k / each * 8;
        mov_mr(a, 8, whole, sum);
        copy_mem(c, mem_plus(to, static_cast<i32>(at)), whole, min_of(bytes - at, 8u));
    }
}

// Eight or fewer bits of a packed vector of i1 to a byte for each, and back.
void unpack_vector(FnCg* c, const Mem& to, const Mem& from, const VecInfo& v) {
    if (v.bits != 1) return unpack_lanes(c, to, from, v);
    const u32 count = v.count;
    Asm* a = &c->a;
    for (u32 k = 0; k < count; k++) {
        x_rm(a, X_MOVZX8, SCRATCH, mem_plus(from, static_cast<i32>(k / 8)));
        if (k % 8) shift_ri(a, SH_SHR, 4, SCRATCH, static_cast<u8>(k % 8));
        alu_ri(a, ALU_AND, 4, SCRATCH, 1);
        mov_mr(a, 1, mem_plus(to, static_cast<i32>(k)), SCRATCH);
    }
}
void pack_vector(FnCg* c, const Mem& to, const Mem& from, const VecInfo& v) {
    if (v.bits != 1) return pack_lanes(c, to, from, v);
    const u32 count = v.count;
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

void gen_packed_vector_load(FnCg* c, u32 i, const Inst& inst) {
    Mem from = use_address(c, inst.a);
    unpack_vector(c, def_mem(c, i), from, vec_info(c, inst.type));
    consume_address(c, inst.a);
}

void gen_packed_vector_store(FnCg* c, const Inst& inst) {
    Mem to = use_address(c, inst.b);
    pack_vector(c, to, use_mem(c, inst.a, inst.type), vec_info(c, inst.type));
    consume(c, inst.a);
    consume_address(c, inst.b);
}

void gen_bitcast(FnCg* c, u32 i, const Inst& inst) {
    check_whole_bytes(c, inst.type);
    check_whole_bytes(c, inst.b);
    const TyInfo to_type = type_info(c, inst.type), from_type = type_info(c, inst.b);
    const bool from_mask = is_mask(from_type), to_mask = is_mask(to_type);
    const bool from_bools = is_packed_vector(c, inst.b), to_bools = is_packed_vector(c, inst.type);
    if (from_mask && to_type.cls == C_GPR) {
        Reg mask = use_last(c, inst.a, inst.b);
        Reg to = def_reg(c, i);
        mask_to_bits(c, to, mask, from_type.bits);
        def_done(c, i, VF_ZX);
        return;
    }
    if (to_mask && from_type.cls == C_GPR) {
        Reg bits = use_last(c, inst.a, inst.b);
        Reg to = def_reg(c, i);
        bits_to_mask(c, to, bits, to_type.bits);
        def_done(c, i);
        return;
    }
    // (A constant is read as the type it is of.)
    if (!from_bools && !to_bools && from_mask == to_mask && to_type.cls == C_XMM && from_type.cls == C_XMM && op_kind(inst.a) != OPK_CONST) {
        Inst same = inst;
        same.op = OP_FREEZE;
        gen_freeze(c, i, same);
        return;
    }
    // Through memory, as a store and a load would do it.
    Mem from = {};
    if (from_mask) {
        from = frame_mem(c, temp_slot(c, 16));
        store_mask(c, from, use_reg(c, inst.a, inst.b), from_type.bits);
    } else {
        from = use_any_mem(c, inst.a, inst.b);
    }
    if (from_bools) {
        Mem packed = frame_mem(c, temp_slot(c, max_of(from_type.store + 8, 16u)));
        pack_vector(c, packed, from, vec_info(c, inst.b));
        from = packed;
    }
    if (to_bools) {
        unpack_vector(c, def_mem(c, i), from, vec_info(c, inst.type));
    } else if (to_type.cls == C_MEM) {
        copy_mem(c, def_mem(c, i), from, to_type.store);
    } else {
        Reg to = def_reg(c, i);
        load_scalar(c, to, from, inst.type);
        def_done(c, i);
    }
    consume(c, inst.a);
}

// ---- casts ----------------------------------------------------------------------------------------

namespace {

enum CastShape : u8 {
    CAST_NONE = 0,   // an element at a time
    CAST_SAME,       // the bits as they are
    CAST_WIDEN,      // integers, to wider ones
    CAST_NARROW,
    CAST_TO_MASK,
    CAST_TO_FLOAT,   // integers of up to 32 bits
    CAST_TO_DOUBLE,
    CAST_FROM_FLOAT, // to integers of up to 32 bits
    CAST_FROM_DOUBLE,
    CAST_FPEXT,
    CAST_FPTRUNC,
};

CastShape cast_shape(u32 op, const VecInfo& from, const VecInfo& to, bool from_mask, bool to_mask) {
    if (!has_sse_lanes(from) || !has_sse_lanes(to)) return CAST_NONE;
    const u32 ratio = max_of(from.bits, to.bits) / min_of(from.bits, to.bits);
    switch (op) {
        case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_PTRTOINT: case OP_INTTOPTR:
            if (to_mask) return from.bits / to.bits <= 4 ? CAST_TO_MASK : CAST_NONE;
            if (op == OP_ZEXT || op == OP_SEXT || from.bits < to.bits) return CAST_WIDEN;
            if (from.bits == to.bits) return CAST_SAME;
            return ratio <= 4 || from.count <= 8 ? CAST_NARROW : CAST_NONE;
        case OP_SITOFP: case OP_UITOFP:
            if (from.bits == 64 && !from_mask) return CAST_NONE;
            return to.kind == TY_FLOAT ? CAST_TO_FLOAT : CAST_TO_DOUBLE;
        case OP_FPTOSI: case OP_FPTOUI:
            if (to.bits == 64 || to_mask) return CAST_NONE;
            if (from.kind == TY_FLOAT) return CAST_FROM_FLOAT;
            return op == OP_FPTOSI && to.bits == 32 ? CAST_FROM_DOUBLE : CAST_NONE;
        case OP_FPEXT: return CAST_FPEXT;
        case OP_FPTRUNC: return CAST_FPTRUNC;
        default: return CAST_NONE;
    }
}

struct Cast {
    Operand o;
    TypeId from_type;
    VecInfo from, to;
    u8 shape;   // CastShape
    bool sign, from_mask;
    bool positive;  // (nneg) an unsigned number that is one with a sign too
};

// The lanes of the operand that start with element `first`, in `r`, as integers of `size` bytes: its own, or wider.
// (Or narrower, of a mask: two i1 are 8 bytes each, whatever they become.)
void load_wide(FnCg* c, const Cast& k, Reg r, u32 first, u32 size) {
    const u32 bytes = lane_bytes(k.from), at = first * bytes;
    load_chunk(c, r, k.o, k.from_type, at & ~15u);
    if (size > bytes) {
        widen_lanes(c, r, bytes, size, at & 15, k.sign || k.from_mask);
    } else if (size < bytes) {
        Reg only[] = {r};
        narrow_lanes(c, only, 1, bytes, size, true);
    }
    // (A mask's lanes are -1; without a sign they are 1.)
    if (!k.from_mask || k.sign) return;
    if (size == 1) x_ro(c, X_PAND, r, splat(c, 0x0101010101010101));
    else x_vshift(&c->a, size == 8 ? VS_PSRLQ : size == 4 ? VS_PSRLD : VS_PSRLW, r, static_cast<u8>(8 * size - 1));
}

// Chunk `n` of the result, in regs[0]. The others are ours to use too.
void cast_chunk(FnCg* c, const Cast& k, u32 n, Reg* regs) {
    Asm* a = &c->a;
    const Reg r = regs[0], spare = regs[1];
    const u32 lanes = 16 / k.to.stride, first = n * lanes, bytes = lane_bytes(k.from);
    switch (k.shape) {
        case CAST_SAME: load_chunk(c, r, k.o, k.from_type, 16 * n); return;
        case CAST_WIDEN: load_wide(c, k, r, first, lane_bytes(k.to)); return;
        case CAST_NARROW: case CAST_TO_MASK: {
            const u32 some = max_of(bytes / lane_bytes(k.to), 1u), count = min_of(some, chunks_of(c, k.from_type) - n * some);
            for (u32 m = 0; m < count; m++) {
                load_chunk(c, regs[m], k.o, k.from_type, 16 * (n * some + m));
                if (k.shape == CAST_TO_MASK) spread_low_bits(c, regs[m], bytes);
            }
            if (bytes > lane_bytes(k.to)) narrow_lanes(c, regs, count, bytes, lane_bytes(k.to), k.shape == CAST_TO_MASK);
            else if (bytes < lane_bytes(k.to)) widen_lanes(c, r, bytes, lane_bytes(k.to), 0, true);
            return;
        }
        case CAST_TO_FLOAT:
            load_wide(c, k, r, first, 4);
            if (k.sign || k.positive || bytes < 4 || k.from_mask) {
                x_rr(a, X_CVTDQ2PS, r, r);
                return;
            }
            // Both halves exactly, and one rounding when they are added.
            x_rr(a, X_MOVAPS, spare, r);
            x_vshift(a, VS_PSRLD, spare, 16);
            x_ro(c, X_PAND, r, splat(c, 0x0000FFFF0000FFFF));
            x_rr(a, X_CVTDQ2PS, spare, spare);
            x_rr(a, X_CVTDQ2PS, r, r);
            x_ro(c, X_MULPS, spare, splat(c, 0x4780000047800000));  // 65536
            x_rr(a, X_ADDPS, r, spare);
            return;
        case CAST_TO_DOUBLE:
            // (Four lanes of 32 bits, of which this chunk wants two.)
            load_wide(c, k, r, first & ~3u, 4);
            if (first & 2) x_rri(a, X_PSHUFD, r, r, 0xEE);
            if (k.sign || k.positive || bytes < 4 || k.from_mask) {
                x_rr(a, X_CVTDQ2PD, r, r);
                return;
            }
            // The low bits of 2 to the 52, which is then taken away.
            x_ro(c, X_PUNPCKLDQ, r, splat(c, 0x4330000043300000));
            x_ro(c, X_SUBPS | E_66, r, splat(c, 0x4330000000000000));
            return;
        case CAST_FROM_FLOAT: {
            const u32 some = 4 / lane_bytes(k.to), count = min_of(some, chunks_of(c, k.from_type) - n * some);
            for (u32 m = 0; m < count; m++) {
                load_chunk(c, regs[m], k.o, k.from_type, 16 * (n * some + m));
                if (k.sign || some > 1) {
                    x_rr(a, X_CVTTPS2DQ, regs[m], regs[m]);
                    continue;
                }
                // What is too large for a sign gives 0x80000000: then what is over 2 to the 31 is added to it.
                x_rr(a, X_MOVAPS, XSCRATCH, r);
                x_ro(c, X_SUBPS, XSCRATCH, splat(c, 0x4F0000004F000000));
                x_rr(a, X_CVTTPS2DQ, XSCRATCH, XSCRATCH);
                x_rr(a, X_CVTTPS2DQ, r, r);
                x_rr(a, X_MOVAPS, spare, r);
                x_vshift(a, VS_PSRAD, spare, 31);
                x_rr(a, X_PAND, XSCRATCH, spare);
                x_rr(a, X_POR, r, XSCRATCH);
            }
            if (some > 1) narrow_lanes(c, regs, count, 4, lane_bytes(k.to), false);
            return;
        }
        case CAST_FPEXT:
            load_chunk(c, r, k.o, k.from_type, (first & ~3u) * 4);
            if (first & 2) x_rr(a, X_MOVHLPS, r, r);
            x_rr(a, X_CVTPS2PD, r, r);
            return;
        case CAST_FROM_DOUBLE: case CAST_FPTRUNC: {
            const Enc convert = k.shape == CAST_FPTRUNC ? X_CVTPD2PS : X_CVTTPD2DQ;
            const u32 count = min_of(2u, chunks_of(c, k.from_type) - 2 * n);
            for (u32 m = 0; m < count; m++) {
                load_chunk(c, regs[m], k.o, k.from_type, 16 * (2 * n + m));
                x_rr(a, convert, regs[m], regs[m]);
            }
            if (count == 2) x_rr(a, X_MOVLHPS, r, regs[1]);
            return;
        }
        default: return;
    }
}

// A cast whose lanes are the low ones of one register, and which is one instruction, or two: the lanes made wider and
// then converted. 0 in `convert`: they are only made wider.
struct OneCast {
    Enc widen, convert;
};
bool one_cast(FnCg* c, u32 shape, const VecInfo& from, const VecInfo& to, bool sign, bool positive, OneCast* out) {
    static constexpr Enc zero[3][3] = {{X_PMOVZXBW, X_PMOVZXBD, X_PMOVZXBQ}, {X_PMOVZXWD, X_PMOVZXWQ, 0}, {X_PMOVZXDQ, 0, 0}};
    static constexpr Enc top[3][3] = {{X_PMOVSXBW, X_PMOVSXBD, X_PMOVSXBQ}, {X_PMOVSXWD, X_PMOVSXWQ, 0}, {X_PMOVSXDQ, 0, 0}};
    *out = {};
    u32 wide = lane_bytes(to);
    switch (shape) {
        case CAST_FPEXT: out->convert = X_CVTPS2PD; return true;
        case CAST_FROM_FLOAT: out->convert = X_CVTTPS2DQ; return sign && wide == 4;
        case CAST_TO_FLOAT: out->convert = X_CVTDQ2PS; wide = 4; break;
        case CAST_TO_DOUBLE: out->convert = X_CVTDQ2PD; wide = 4; break;
        case CAST_WIDEN: break;
        default: return false;
    }
    const u32 bytes = lane_bytes(from);
    if (bytes == wide) return out->convert && (sign || positive);
    if (bytes > wide || !has_feature(c, FA_SSE41)) return false;
    const u32 k = static_cast<u32>(std::countr_zero(bytes)), more = static_cast<u32>(std::countr_zero(wide)) - k - 1;
    out->widen = (sign ? top : zero)[k][more];
    return true;
}

// The same of an instruction: where its operand is in a register, or a part of one.
bool one_cast_of(FnCg* c, const Inst& inst, OneCast* out) {
    if (type_info(c, inst.type).cls != C_XMM || type_info(c, inst.type).size != 16 || !is_vector(c, inst.type) || !is_vector(c, inst.b)) return false;
    if (is_mask(type_info(c, inst.b)) || is_mask(type_info(c, inst.type)) || vec_info(c, inst.b).bits == 1) return false;
    const VecInfo from = lanes_of(c, inst.b), to = lanes_of(c, inst.type);
    const bool sign = inst.op == OP_SEXT || inst.op == OP_SITOFP || inst.op == OP_FPTOSI;
    return one_cast(c, cast_shape(inst.op, from, to, false, false), from, to, sign, inst.op == OP_UITOFP && (inst.flags & F_NNEG), out);
}

}  // namespace

bool casts_part(FnCg* c, const Inst& cast) {
    OneCast one = {};
    return cast.op >= OP_TRUNC && cast.op <= OP_BITCAST && one_cast_of(c, cast, &one);
}

bool cast_asks_first(FnCg* c, const Inst& cast) {
    if (!is_vector(c, cast.type) || !is_vector(c, cast.b)) return false;
    return cast_shape(cast.op, lanes_of(c, cast.b), lanes_of(c, cast.type), is_mask(type_info(c, cast.b)), is_mask(type_info(c, cast.type))) != CAST_NONE;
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
    const bool deferred = is_deferred(c, inst.a, OP_SHUFFLEVECTOR);
    if (OneCast one = {}; (deferred || type_info(c, inst.b).cls == C_XMM) && one_cast_of(c, inst, &one)) {
        Reg from = NO_REG;
        if (deferred) {
            VectorPart part = {};
            part_of_vector(c, c->insts[op_payload(inst.a) - 1], &part);
            from = use_reg(c, part.vector, part.type);
            if (!part.low) {
                const Reg own = take_x(c);
                shuffle_bytes(c, own, from, from, part.bytes, false, vec_info(c, part.type).kind == TY_FLOAT);
                from = own;
            }
        } else {
            from = use_reg(c, inst.a, inst.b);
        }
        consume(c, inst.a);
        const Reg to = def_reg(c, i, from);
        if (one.widen) x_rr(&c->a, one.widen, to, from);
        if (one.convert) x_rr(&c->a, one.convert, to, one.widen ? to : from);
        def_done(c, i);
        return;
    }
    Cast k = {};
    k.o = inst.a;
    k.from_type = inst.b;
    k.from = lanes_of(c, inst.b);
    k.to = lanes_of(c, inst.type);
    k.from_mask = is_mask(type_info(c, inst.b));
    const bool to_mask = is_mask(type_info(c, inst.type));
    k.shape = cast_shape(inst.op, k.from, k.to, k.from_mask, to_mask);
    if (k.shape == CAST_NONE) {
        gen_lanes(c, i, inst.op, 0, &inst.a, &inst.b, 1);
        return;
    }
    k.sign = inst.op == OP_SEXT || inst.op == OP_SITOFP || inst.op == OP_FPTOSI;
    k.positive = inst.op == OP_UITOFP && (inst.flags & F_NNEG);
    // (A mask that becomes numbers with a sign of the width it has is them already.)
    if (k.shape == CAST_SAME || (k.from_mask && k.sign && k.shape == CAST_WIDEN && k.from.bits == k.to.bits)) {
        if (c->values[i].cls == C_XMM) {
            Reg x = use_last(c, inst.a, inst.b);
            Reg to = def_reg(c, i, x);
            move_x(c, to, x);
            def_done(c, i);
            return;
        }
        k.shape = CAST_SAME;
    }
    const u32 most = k.shape == CAST_NARROW || k.shape == CAST_TO_MASK || k.shape == CAST_FROM_FLOAT ? min_of(max_of(k.from.bits / k.to.bits, 1u), chunks_of(c, inst.b)) : 1;
    Reg regs[4] = {};
    for (u32 n = 0; n < max_of(most, 2u); n++) regs[n] = take_x(c);
    if (c->values[i].cls == C_XMM) {
        cast_chunk(c, k, 0, regs);
        consume(c, inst.a);
        def_from(c, i, regs[0]);
        return;
    }
    Mem to = def_mem(c, i);
    for (u32 n = 0; n < chunks_of(c, inst.type); n++) {
        // (narrow_lanes leaves its result in the first, and no register is lost.)
        Reg own[4] = {regs[0], regs[1], regs[2], regs[3]};
        cast_chunk(c, k, n, own);
        x_store(&c->a, 16, mem_plus(to, static_cast<i32>(16 * n)), own[0]);
    }
    consume(c, inst.a);
}

}  // namespace uc::be
