// Vectors: elements moved about. Shuffles, inserts and extracts.
#include "backend/cg.h"

#include <bit>

namespace uc::be {

// ---- shuffles of bytes ----------------------------------------------------------------------------

namespace {

constexpr u8 ANY = 0xFF;

// The shuffle as one of lanes of `size` bytes: out[k] is a lane of x and y one after the other, or ANY.
bool as_lanes(const u8* bytes, u32 size, u8* out) {
    for (u32 k = 0; k < 16 / size; k++) {
        out[k] = ANY;
        for (u32 b = 0; b < size; b++) {
            const u8 from = bytes[k * size + b];
            if (from == ANY) continue;
            if (from % size != b || (out[k] != ANY && out[k] != from / size)) return false;
            out[k] = static_cast<u8>(from / size);
        }
    }
    return true;
}

bool lane_is(u8 lane, u32 want) { return lane == ANY || lane == want; }

// Lanes taken in turn from the low halves (or the high ones) of two operands: x and y, y and x, or one twice.
// *first and *second: which.
bool is_unpack(const u8* lanes, u32 count, bool high, bool* first, bool* second) {
    for (u32 way = 0; way < 4; way++) {
        const u32 p = way & 1 ? count : 0, q = way & 2 ? count : 0;
        bool fits = true;
        for (u32 k = 0; k < count && fits; k++) fits = lane_is(lanes[k], (k & 1 ? q : p) + k / 2 + (high ? count / 2 : 0));
        if (!fits) continue;
        *first = p != 0;
        *second = q != 0;
        return true;
    }
    return false;
}

u8 control(const u8* lanes) {
    u32 imm = 0;
    for (u32 k = 0; k < 4; k++) imm |= (lanes[k] == ANY ? k : lanes[k] & 3u) << (2 * k);
    return static_cast<u8>(imm);
}

// Four lanes of 32 bits from both operands, with shufps, which takes two from each. Two at most: the first
// brings together what the second puts in order.
void shuffle_four(FnCg* c, Reg to, Reg x, Reg y, const u8* lanes) {
    Asm* a = &c->a;
    u32 from_y = 0, defined = 0;
    for (u32 k = 0; k < 4; k++) {
        if (lanes[k] == ANY) continue;
        defined |= 1u << k;
        if (lanes[k] >= 4) from_y |= 1u << k;
    }
    const auto pure = [&](u32 half) { return ((defined >> half) & 3 & ~(from_y >> half)) == 0 || ((from_y >> half) & 3) == 0; };
    const auto pick = [](u32 p, u32 q, u32 r, u32 s) { return static_cast<i32>(p | q << 2 | r << 4 | s << 6); };
    if (pure(0) && pure(2)) {
        const Reg low = from_y & 3 ? y : x, high = from_y & 12 ? y : x;
        sse_three(c, X_SHUFPS, to, low, high, control(lanes));
        return;
    }
    const u32 count_y = static_cast<u32>(std::popcount(from_y)), count_x = static_cast<u32>(std::popcount(defined & ~from_y));
    if (count_x <= 2 && count_y <= 2) {
        // x's two at the bottom, y's two at the top, and then where they belong.
        u32 at[4] = {}, nx = 0, ny = 2;
        u8 order[4] = {ANY, ANY, ANY, ANY};
        for (u32 k = 0; k < 4; k++) {
            if (lanes[k] == ANY) continue;
            u32* n = lanes[k] >= 4 ? &ny : &nx;
            at[*n] = lanes[k] & 3;
            order[k] = static_cast<u8>((*n)++);
        }
        sse_three(c, X_SHUFPS, to, x, y, pick(at[0], at[1], at[2], at[3]));
        x_rri(a, X_SHUFPS, to, to, control(order));
        return;
    }
    // One of the other among three that stay where they are.
    const u32 single = count_y == 1 ? from_y : defined & ~from_y;
    bool others_stay = has_feature(c, FA_SSE41);
    for (u32 k = 0; k < 4; k++) others_stay &= lanes[k] == ANY || (single >> k & 1) || (lanes[k] & 3u) == k;
    if (others_stay) {
        const u32 place = static_cast<u32>(std::countr_zero(single));
        sse_three(c, X_INSERTPS, to, count_y == 1 ? x : y, count_y == 1 ? y : x, (lanes[place] & 3) << 6 | static_cast<i32>(place << 4));
        return;
    }
    // Three of one and one of the other: that one and its neighbour first, then the half they are and the pure one.
    const u32 lone = count_y == 1 ? from_y : defined & ~from_y;
    const u32 at = static_cast<u32>(std::countr_zero(lone)), beside = at ^ 1;
    const Reg most = count_y == 1 ? x : y, one = count_y == 1 ? y : x;
    const auto lane = [&](u32 k) { return lanes[k] == ANY ? 0u : lanes[k] & 3u; };
    x_rr(a, X_MOVAPS, XSCRATCH, one);
    x_rri(a, X_SHUFPS, XSCRATCH, most, static_cast<u8>(pick(lane(at), lane(at), lane(beside), lane(beside))));
    const u32 even = at & 1 ? 2 : 0, odd = at & 1 ? 0 : 2;
    if (at < 2) {
        x_rri(a, X_SHUFPS, XSCRATCH, most, static_cast<u8>(pick(even, odd, lane(2), lane(3))));
        move_x(c, to, XSCRATCH);
    } else {
        move_x(c, to, most);
        x_rri(a, X_SHUFPS, to, XSCRATCH, static_cast<u8>(pick(lane(0), lane(1), even, odd)));
    }
}

// Eight lanes of 16 bits of one operand, each from its own half (or all four of a half the same).
bool shuffle_eight(FnCg* c, Reg to, Reg x, const u8* w) {
    Asm* a = &c->a;
    bool own = true, same = true;
    u8 the = ANY;
    for (u32 k = 0; k < 8; k++) {
        if (w[k] == ANY) continue;
        own &= w[k] / 4u == k / 4;
        same &= the == ANY || the == w[k];
        the = w[k];
    }
    if (same) {
        x_rri(a, the < 4 ? X_PSHUFLW : X_PSHUFHW, to, x, static_cast<u8>((the & 3) * 0x55));
        x_rri(a, X_PSHUFD, to, to, the < 4 ? 0 : 0xAA);
        return true;
    }
    if (!own) return false;
    const u8 low = control(w), high = control(w + 4);
    if (low != 0xE4) x_rri(a, X_PSHUFLW, to, x, low);
    if (high != 0xE4) x_rri(a, X_PSHUFHW, to, low != 0xE4 ? to : x, high);
    return true;
}

// Every second lane of `size` bytes of x, then of y: those at even places, or at odd ones.
void pack_lanes(FnCg* c, Reg to, Reg x, Reg y, u32 size, bool odd) {
    Asm* a = &c->a;
    const bool twice = x == y;
    if (!twice) x_rr(a, X_MOVAPS, XSCRATCH, y);
    move_x(c, to, x);
    const Reg both[] = {to, XSCRATCH};
    for (Reg r : both) {
        if (r == XSCRATCH && twice) break;
        if (size == 2) {
            if (!odd) x_vshift(a, VS_PSLLD, r, 16);
            x_vshift(a, VS_PSRAD, r, 16);
        } else if (odd) {
            x_vshift(a, VS_PSRLW, r, 8);
        } else {
            x_ro(c, X_PAND, r, splat(c, 0x00FF00FF00FF00FF));
        }
    }
    x_rr(a, size == 2 ? X_PACKSSDW : X_PACKUSWB, to, twice ? to : XSCRATCH);
}

// Lanes of x, and zero: made wider with zeroes, or the other lanes cleared. (With SSE4.1.) Only asks whether that can
// be when `to` is NO_REG.
bool shuffle_with_zero(FnCg* c, Reg to, Reg x, const u8* bytes) {
    static constexpr Enc widen[3][3] = {{X_PMOVZXBW, X_PMOVZXBD, X_PMOVZXBQ}, {X_PMOVZXWD, X_PMOVZXWQ, 0}, {X_PMOVZXDQ, 0, 0}};
    for (u32 from = 0; from < 3; from++) {
        for (u32 more = 1; from + more <= 3; more++) {
            const u32 size = 1u << from, wide = size << more;
            // (Those of the lower half; or, once they are moved there, of the upper one.)
            for (u32 first = 0; first < 16; first += 8) {
                bool fits = true;
                for (u32 k = 0; k < 16 && fits; k++) fits = bytes[k] == ANY || (k % wide < size ? bytes[k] == first + k / wide * size + k % wide : bytes[k] >= 16);
                if (!fits) continue;
                if (to == NO_REG) return true;
                if (const Reg zero = first && more == 1 ? kept_zero(c) : NO_REG; zero != NO_REG) {
                    sse_three(c, from == 0 ? X_PUNPCKHBW : from == 1 ? X_PUNPCKHWD : X_PUNPCKHDQ, to, x, zero);
                    return true;
                }
                if (first) x_rri(&c->a, X_PSHUFD, to, x, 0xEE);
                x_rr(&c->a, widen[from][more - 1], to, first ? to : x);
                return true;
            }
        }
    }
    // The lower half and zero.
    bool half = true;
    for (u32 k = 0; k < 16; k++) half &= bytes[k] == ANY || (k < 8 ? bytes[k] == k : bytes[k] >= 16);
    if (half) {
        if (to != NO_REG) x_rr(&c->a, X_MOVQ, to, x);
        return true;
    }
    u8 lanes[4] = {};
    if (!as_lanes(bytes, 4, lanes)) return false;
    u32 clear = 0, keep = 4;
    for (u32 k = 0; k < 4; k++) {
        if (lanes[k] == ANY) continue;
        if (lanes[k] >= 4) clear |= 1u << k;
        else if (lanes[k] != k) return false;
        else keep = k;
    }
    if (keep == 4) return false;
    if (to != NO_REG) sse_three(c, X_INSERTPS, to, x, x, static_cast<i32>(keep << 6 | keep << 4 | clear));
    return true;
}

}  // namespace

void order_four(FnCg* c, Reg to, Reg x, u8 order, bool floats) {
    const bool sse3 = floats && has_feature(c, FA_SSSE3);
    if (sse3 && order == 0x44) x_rr(&c->a, X_MOVDDUP, to, x);
    else if (sse3 && order == 0xA0) x_rr(&c->a, X_MOVSLDUP, to, x);
    else if (sse3 && order == 0xF5) x_rr(&c->a, X_MOVSHDUP, to, x);
    else if (floats) { move_x(c, to, x); x_rri(&c->a, X_SHUFPS, to, to, order); }
    else x_rri(&c->a, X_PSHUFD, to, x, order);
}

bool shuffle_bytes(FnCg* c, Reg to, Reg x, Reg y, const u8* wanted, bool y_is_zero, bool floats) {
    Asm* a = &c->a;
    u8 bytes[16] = {}, lanes[16] = {};
    bool any_x = false, any_y = false;
    for (u32 k = 0; k < 16; k++) {
        bytes[k] = wanted[k];
        if (bytes[k] == ANY) continue;
        any_x |= bytes[k] < 16;
        any_y |= bytes[k] >= 16;
    }
    if (any_y && !any_x) {
        x = y;
        for (u8& b : bytes) b = b == ANY ? ANY : static_cast<u8>(b & 15);
        any_y = false;
    }
    if (!any_y) y = x;

    if (y_is_zero && any_y && has_feature(c, FA_SSE41) && shuffle_with_zero(c, to, x, bytes)) return true;
    if (any_y && has_feature(c, FA_SSE41)) {
        // Each 16 bits in their own place, from one or the other.
        bool blends = as_lanes(bytes, 2, lanes);
        u32 from_y = 0;
        for (u32 k = 0; k < 8 && blends; k++) {
            blends = lanes[k] == ANY || (lanes[k] & 7u) == k;
            if (lanes[k] != ANY && lanes[k] >= 8) from_y |= 1u << k;
        }
        if (blends) {
            // (Lanes of 32 bits when it can be: those of 16 may be floating point only where nobody would see it.)
            u32 pairs = 0;
            bool whole = true;
            for (u32 k = 0; k < 4; k++) {
                const u32 two = from_y >> (2 * k) & 3;
                whole &= two == 0 || two == 3 || (two == 1 ? lanes[2 * k + 1] : lanes[2 * k]) == ANY;
                if (two) pairs |= 1u << k;
            }
            sse_three(c, whole ? X_BLENDPS : X_PBLENDW, to, x, y, static_cast<i32>(whole ? pairs : from_y));
            return true;
        }
    }

    static constexpr Enc unpack[2][4] = {{X_PUNPCKLBW, X_PUNPCKLWD, X_UNPCKLPS, X_UNPCKLPD}, {X_PUNPCKHBW, X_PUNPCKHWD, X_UNPCKHPS, X_UNPCKHPD}};
    for (u32 log = 4; log-- > 0;) {
        const u32 size = 1u << log, count = 16 / size;
        if (!as_lanes(bytes, size, lanes)) continue;
        // As it is.
        bool still = true;
        for (u32 k = 0; k < count; k++) still &= lane_is(lanes[k], k);
        if (still) {
            move_x(c, to, x);
            return true;
        }
        if (log == 2 && !any_y) {
            const bool odd = lane_is(lanes[0], 1) && lane_is(lanes[1], 1) && lane_is(lanes[2], 3) && lane_is(lanes[3], 3);
            order_four(c, to, x, odd ? u8{0xF5} : control(lanes), floats);
            return true;
        }
        if (log == 3 && any_y && lane_is(lanes[0], 2) && lane_is(lanes[1], 1)) {
            sse_three(c, X_MOVSD, to, x, y);
            return true;
        }
        if (log == 2 && lane_is(lanes[0], 4) && lane_is(lanes[1], 1) && lane_is(lanes[2], 2) && lane_is(lanes[3], 3)) {
            sse_three(c, X_MOVSS, to, x, y);
            return true;
        }
        for (u32 high = 0; high < 2 && (log != 3 || any_y); high++) {
            bool first = false, second = false;
            if (!is_unpack(lanes, count, high, &first, &second)) continue;
            sse_three(c, unpack[high][log], to, first ? y : x, second ? y : x);
            return true;
        }
        if (log == 2) {
            shuffle_four(c, to, x, y, lanes);
            return true;
        }
        if (log == 1 && !any_y && shuffle_eight(c, to, x, lanes)) return true;
        if (log > 1) continue;
        // Every second lane.
        for (u32 odd = 0; odd < 2; odd++) {
            for (u32 way = 0; way < (any_y ? 2u : 1u); way++) {
                bool fits = true;
                const u32 other = !any_y ? 0 : count;
                for (u32 k = 0; k < count && fits; k++) fits = lane_is(lanes[k], 2 * (k % (count / 2)) + odd + ((k >= count / 2) != (way == 1) ? other : 0));
                if (!fits) continue;
                if (way && to == x) continue;  // (y's come first, and x would be gone)
                pack_lanes(c, to, way ? y : x, way ? x : y, size, odd);
                return true;
            }
        }
    }
    // The same byte everywhere.
    u8 the = ANY;
    bool same = true;
    for (u8 b : bytes) {
        if (b == ANY) continue;
        same &= the == ANY || the == b;
        the = b;
    }
    if (same && the == 0 && has_feature(c, FA_SSSE3)) {
        Reg zero = kept_zero(c);
        if (zero == NO_REG) {
            zero = XSCRATCH;
            x_rr(a, X_PXOR, zero, zero);
        }
        move_x(c, to, x);
        x_rr(a, X_PSHUFB, to, zero);
        return true;
    }
    if (same) {
        sse_three(c, the < 8 ? X_PUNPCKLBW : X_PUNPCKHBW, to, x, x);
        u8 words[8] = {};
        for (u8& w : words) w = the & 7;
        return shuffle_eight(c, to, to, words);
    }
    // Moved along by some bytes: 16 from somewhere in the two after one another.
    for (u32 way = 0; way < (any_y ? 2u : 1u); way++) {
        u32 by = 0;
        bool fits = true;
        const auto place = [&](u8 b) { return way ? (b + 16u) & 31 : u32{b}; };
        for (u32 k = 0; k < 16 && fits; k++) {
            if (bytes[k] == ANY) continue;
            const u32 at = any_y ? place(bytes[k]) : bytes[k] < k ? bytes[k] + 16u : u32{bytes[k]};
            fits = at > k && (by == 0 || by == at - k);
            by = at - k;
        }
        if (!fits || by >= 16) continue;
        const Reg low = way ? y : x, high = way ? x : y;
        if (y_is_zero && any_y) {
            move_x(c, to, x);
            x_vshift(a, way ? VS_PSLLDQ : VS_PSRLDQ, to, static_cast<u8>(way ? 16 - by : by));
        } else if (has_feature(c, FA_SSSE3)) {
            sse_three(c, X_PALIGNR, to, high, low, static_cast<i32>(by));
        } else {
            x_rr(a, X_MOVAPS, XSCRATCH, y);
            move_x(c, to, x);
            x_vshift(a, VS_PSRLDQ, way ? XSCRATCH : to, static_cast<u8>(by));
            x_vshift(a, VS_PSLLDQ, way ? to : XSCRATCH, static_cast<u8>(16 - by));
            x_rr(a, X_POR, to, XSCRATCH);
        }
        return true;
    }
    // Each in its own place, or zero.
    bool in_place = true;
    u8 keep[16] = {}, take[16] = {};
    for (u32 k = 0; k < 16; k++) {
        const u8 b = bytes[k];
        if (b == ANY) continue;
        in_place &= (b & 15u) == k || (y_is_zero && b >= 16);
        (b < 16 ? keep : take)[k] = 0xFF;
    }
    if (in_place) {
        if (!y_is_zero) {
            x_rr(a, X_MOVAPS, XSCRATCH, y);
            x_ro(c, X_PAND, XSCRATCH, pool_value(c, pool_bytes(c, take, 16, 16)));
        }
        move_x(c, to, x);
        x_ro(c, X_PAND, to, pool_value(c, pool_bytes(c, keep, 16, 16)));
        if (!y_is_zero) x_rr(a, X_POR, to, XSCRATCH);
        return true;
    }
    if (has_feature(c, FA_SSSE3)) {
        // Any at all: what is not from the operand becomes zero.
        for (u32 k = 0; k < 16; k++) {
            keep[k] = bytes[k] < 16 ? bytes[k] : 0x80;
            take[k] = bytes[k] >= 16 && bytes[k] != ANY ? bytes[k] & 15 : 0x80;
        }
        const bool both = any_y && !y_is_zero;
        if (both) {
            x_rr(a, X_MOVAPS, XSCRATCH, y);
            x_ro(c, X_PSHUFB, XSCRATCH, pool_value(c, pool_bytes(c, take, 16, 16)));
        }
        move_x(c, to, x);
        x_ro(c, X_PSHUFB, to, pool_value(c, pool_bytes(c, keep, 16, 16)));
        if (both) x_rr(a, X_POR, to, XSCRATCH);
        return true;
    }
    if (!as_lanes(bytes, 2, lanes)) return false;
    // 16 bits at a time, through a general register.
    for (u32 k = 0; k < 8; k++) {
        if (lanes[k] == ANY) continue;
        x_rri(a, X_PEXTRW, SCRATCH, lanes[k] < 8 ? x : y, lanes[k] & 7);
        x_rri(a, X_PINSRW, XSCRATCH, SCRATCH, static_cast<u8>(k));
    }
    x_rr(a, X_MOVAPS, to, XSCRATCH);
    return true;
}

// ---- shufflevector --------------------------------------------------------------------------------

namespace {

bool is_zero_vector(FnCg* c, Operand o) { return op_kind(o) == OPK_CONST && c->m->consts[op_payload(o)].kind == CK_ZERO; }

bool is_zero_float(FnCg* c, Operand o) {
    if (op_kind(o) != OPK_CONST) return false;
    const Const& k = c->m->consts[op_payload(o)];
    return k.kind == CK_ZERO || (k.kind == CK_FP && k.bits == 0);
}

// Of a shuffle of two registers, whether y should be the first: the one an instruction will write its result over.
bool better_exchanged(const u8* bytes, bool x_ends, bool y_ends) {
    bool in_place = true;
    u8 first = ANY;
    for (u32 k = 0; k < 16; k++) {
        if (bytes[k] == ANY) continue;
        in_place &= (bytes[k] & 15u) == k;
        if (first == ANY) first = bytes[k];
    }
    return in_place ? y_ends && !x_ends : first != ANY && first >= 16;
}

// Every element copied through a general register, between vectors in memory (or stored for it).
void shuffle_in_memory(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.a;
    const u32* mask = x + 3;
    const VecInfo from = vec_info(c, x[2]), to_info = vec_info(c, inst.type);
    Mem in[2] = {};
    bool used[2] = {};
    for (u32 k = 0; k < to_info.count; k++) {
        if (mask[k] != ~0u) used[mask[k] >= from.count] = true;
    }
    for (u32 k = 0; k < 2; k++) {
        if (used[k]) in[k] = use_any_mem(c, x[k], x[2]);
    }
    const bool in_reg = c->values[i].cls != C_MEM;
    Mem to = in_reg ? frame_mem(c, temp_slot(c, 16)) : def_mem(c, i);
    for (u32 k = 0; k < to_info.count; k++) {
        if (mask[k] == ~0u) continue;
        const Mem at = mem_plus(to, static_cast<i32>(k * to_info.stride)), source = mem_plus(in[mask[k] >= from.count], static_cast<i32>(mask[k] % from.count * from.stride));
        if (from.bits != 1) {
            copy_mem(c, at, source, from.stride);
            continue;
        }
        // (An i1 fills more of one mask than of another.)
        x_rm(a, X_MOVZX8, SCRATCH, source);
        mov_mr(a, 1, at, SCRATCH);
    }
    consume(c, x[0]);
    consume(c, x[1]);
    if (!in_reg) return;
    Reg r = def_reg(c, i);
    x_load(a, 16, r, to);
    if (to_info.bits == 1) spread_low_bits(c, r, to_info.stride);
    def_done(c, i);
}

// What one 16 bytes of the result is made of: at most two 16 bytes of the operands.
struct ChunkSource {
    Operand o[2];
    u32 at[2];      // which bytes of it
    u32 count;
    u8 bytes[16];
};
bool chunk_source(const u32* x, const VecInfo& from, const VecInfo& to, u32 n, ChunkSource* out) {
    const u32* mask = x + 3;
    memset(out->bytes, ANY, 16);
    out->count = 0;
    for (u32 k = 0; k < 16 / to.stride && n * (16 / to.stride) + k < to.count; k++) {
        const u32 element = mask[n * (16 / to.stride) + k];
        if (element == ~0u) continue;
        const Operand o = x[element >= from.count];
        const u32 byte = element % from.count * from.stride, at = byte & ~15u;
        u32 s = 0;
        while (s < out->count && (out->o[s] != o || out->at[s] != at)) s++;
        if (s == 2) return false;
        if (s == out->count) {
            out->o[s] = o;
            out->at[s] = at;
            out->count++;
        }
        for (u32 b = 0; b < to.stride; b++) out->bytes[k * to.stride + b] = static_cast<u8>(16 * s + (byte & 15) + b);
    }
    return true;
}

}  // namespace

namespace {

// What a shuffle of one vector does, as pshufd is told: which 32 bits of it are where in the result.
struct OneShuffle {
    u8 order;
    bool twice;  // it is one element of 64 bits twice
    u8 element;  // which
};
// False when it is another kind of shuffle.
bool one_shuffle(FnCg* c, const Inst& inst, OneShuffle* out) {
    const u32* x = c->extra + inst.a;
    const TyInfo from = type_info(c, x[2]), to = type_info(c, inst.type);
    if (from.cls != C_XMM || to.cls != C_XMM || is_mask(from)) return false;
    const VecInfo v = lanes_of(c, x[2]);
    if (!has_sse_lanes(v) || (v.count != 2 && v.count != 4) || v.count * v.stride != 16 || lanes_of(c, inst.type).count != v.count) return false;
    u32 lanes[4] = {};
    for (u32 k = 0; k < v.count; k++) {
        const u32 element = x[3 + k];
        if (element >= v.count && element != ~0u) return false;
        lanes[k] = element == ~0u ? k : element;
    }
    *out = {};
    if (v.count == 4) {
        out->order = static_cast<u8>(lanes[0] | lanes[1] << 2 | lanes[2] << 4 | lanes[3] << 6);
        out->twice = out->order == 0x44 || out->order == 0xEE;
        out->element = out->order == 0xEE;
        return true;
    }
    if (x[3] == ~0u) lanes[0] = lanes[1];
    if (x[4] == ~0u) lanes[1] = lanes[0];
    out->order = static_cast<u8>((4 + 10 * lanes[0]) | (4 + 10 * lanes[1]) << 4);
    out->twice = lanes[0] == lanes[1];
    out->element = static_cast<u8>(lanes[0]);
    return true;
}

}  // namespace

bool part_of_vector(FnCg* c, const Inst& inst, VectorPart* out) {
    const u32* x = c->extra + inst.a;
    const TyInfo of = type_info(c, x[2]), ti = type_info(c, inst.type);
    if (of.cls != C_XMM || is_mask(of) || ti.kind != TY_VECTOR || ti.store > 8) return false;
    const VecInfo from = lanes_of(c, x[2]), to = lanes_of(c, inst.type);
    ChunkSource s = {};
    if (!has_sse_lanes(from) || !has_sse_lanes(to) || from.stride != to.stride || !chunk_source(x, from, to, 0, &s) || s.count != 1 || !is_value(s.o[0])) return false;
    out->vector = s.o[0];
    out->type = x[2];
    out->low = true;
    memcpy(out->bytes, s.bytes, 16);
    for (u32 k = 0; k < 16; k++) out->low &= s.bytes[k] == ANY || s.bytes[k] == k;
    return out->low || has_feature(c, FA_SSSE3);
}

// Whether it lays out the elements of a half over 16 bytes, in lanes that SSE has and that are as wide as before. `from`, `to`: the lanes of both.
static bool is_from_half(FnCg* c, const Inst& inst, VecInfo* from, VecInfo* to) {
    const u32* x = c->extra + inst.a;
    const TyInfo ti = type_info(c, inst.type);
    if (!is_half(c, x[2]) || ti.cls != C_XMM || ti.size != 16 || is_mask(ti) || !is_value(x[0])) return false;
    *from = lanes_of(c, x[2]);
    *to = lanes_of(c, inst.type);
    return has_sse_lanes(*to) && from->stride == to->stride;
}

bool widens_half(FnCg* c, const Inst& inst) {
    const u32* x = c->extra + inst.a;
    VecInfo from = {}, to = {};
    if (!is_from_half(c, inst, &from, &to)) return false;
    for (u32 k = 0; k < to.count; k++) {
        if (x[3 + k] != ~0u && (x[3 + k] != k || k >= from.count)) return false;
    }
    return true;
}

// Whether it is those elements twice.
static bool doubles_half(FnCg* c, const Inst& inst) {
    const u32* x = c->extra + inst.a;
    VecInfo from = {}, to = {};
    if (!is_from_half(c, inst, &from, &to)) return false;
    for (u32 k = 0; k < to.count; k++) {
        if (x[3 + k] != ~0u && x[3 + k] != k % from.count) return false;
    }
    return true;
}

bool takes_half(FnCg* c, const Inst& inst) { return widens_half(c, inst) || doubles_half(c, inst); }

bool is_aligned_16(FnCg* c, const Inst& load) {
    if (((load.flags & MEM_ALIGN) ? u64{1} << ((load.flags & MEM_ALIGN) - 1) : type_align(c->m, load.type)) >= 16) return true;
    // (Not all that load from a stack slot know that they do.)
    Operand from = load.a;
    i64 at = 0;
    for (u32 steps = 0; steps < 4 && is_value(from); steps++) {
        const Inst& made = c->insts[op_payload(from) - 1];
        if (made.op == OP_ALLOCA) return (made.flags & MEM_ALIGN) && (u64{1} << ((made.flags & MEM_ALIGN) - 1)) >= 16 && at % 16 == 0;
        Operand base = 0, index = 0;
        u64 scale = 0;
        i64 disp = 0;
        if ((made.op != OP_PTRADD && made.op != OP_GEP) || !address_parts(c, made, &base, &index, &scale, &disp) || index) return false;
        at += disp;
        from = base;
    }
    return false;
}

Operand lanes_read(FnCg* c, const Inst& inst) {
    if (inst.op == OP_EXTRACTELEMENT) {
        const u32* x = c->extra + inst.b;
        const TyInfo ti = type_info(c, x[0]);
        i64 at = 0;
        return is_value(inst.a) && ti.cls == C_XMM && !is_mask(ti) && const_int(c, x[1], x[2], &at) && at >= 0 && at < lanes_of(c, x[0]).count ? inst.a : 0;
    }
    if (inst.op != OP_SHUFFLEVECTOR) return 0;
    const Operand o = c->extra[inst.a];
    if (!is_value(o) || c->insts[op_payload(o) - 1].op != OP_LOAD) return 0;
    OneShuffle s = {};
    return one_shuffle(c, inst, &s) && ((s.twice && has_feature(c, FA_SSSE3)) || is_aligned_16(c, c->insts[op_payload(o) - 1])) ? o : 0;
}

Operand loaded_twice(FnCg* c, const Inst& inst, i32* at) {
    if (inst.op != OP_SHUFFLEVECTOR || !is_memory(c, c->extra[inst.a]) || !has_feature(c, FA_SSSE3) || !lanes_read(c, inst)) return 0;
    OneShuffle one = {};
    one_shuffle(c, inst, &one);
    if (!one.twice) return 0;
    *at = static_cast<i32>(8 * one.element);
    return c->extra[inst.a];
}

void gen_shuffle(FnCg* c, u32 i, const Inst& inst) {
    const u32* x = c->extra + inst.a;
    if (is_memory(c, x[0]) && lanes_read(c, inst)) {
        OneShuffle one = {};
        one_shuffle(c, inst, &one);
        const Mem m = use_loaded(c, x[0]);
        consume(c, x[0]);
        consume(c, x[1]);
        const Reg to = def_reg(c, i);
        if (one.twice && has_feature(c, FA_SSSE3)) x_rm(&c->a, X_MOVDDUP, to, mem_plus(m, 8 * one.element));
        else x_rmi(&c->a, X_PSHUFD, to, m, one.order);
        def_done(c, i);
        return;
    }
    if (const bool once = widens_half(c, inst); once || doubles_half(c, inst)) {
        const Mem m = is_memory(c, x[0]) ? use_loaded(c, x[0]) : use_mem(c, x[0], x[2]);
        consume(c, x[0]);
        const Reg to = def_reg(c, i);
        if (once || !has_feature(c, FA_SSSE3)) x_load(&c->a, 8, to, m);
        else x_rm(&c->a, X_MOVDDUP, to, m);
        if (!once && !has_feature(c, FA_SSSE3)) x_rr(&c->a, X_MOVLHPS, to, to);
        def_done(c, i);
        return;
    }
    const VecInfo from = lanes_of(c, x[2]), to_info = lanes_of(c, inst.type);
    const bool direct = has_sse_lanes(from) && has_sse_lanes(to_info) && from.stride == to_info.stride;
    ChunkSource s = {};
    const u32 chunks = chunks_of(c, inst.type);
    bool fits = direct;
    for (u32 n = 0; n < chunks && fits; n++) fits = chunk_source(x, from, to_info, n, &s);
    if (fits && c->values[i].cls == C_XMM) {
        // (What the one chunk is made of is in `s`.)
        const bool in_reg = type_info(c, x[2]).cls == C_XMM;
        Reg r[2] = {NO_REG, NO_REG};
        // (With zero first the shuffle is the other way round.)
        if (s.count == 2 && is_zero_vector(c, s.o[0])) {
            const Operand zeroes = s.o[0];
            const u32 at = s.at[0];
            s.o[0] = s.o[1];
            s.at[0] = s.at[1];
            s.o[1] = zeroes;
            s.at[1] = at;
            for (u8& b : s.bytes) b = b == ANY ? ANY : static_cast<u8>(b ^ 16);
        }
        const bool second_zero = s.count == 2 && is_zero_vector(c, s.o[1]);
        // (Nor is a register of zeroes needed for some.)
        const bool alone = second_zero && has_feature(c, FA_SSE41) && shuffle_with_zero(c, NO_REG, NO_REG, s.bytes);
        for (u32 k = 0; k < (alone ? 1 : s.count); k++) {
            if (in_reg) {
                r[k] = use_reg(c, s.o[k], x[2]);
            } else {
                r[k] = take_x(c);
                load_chunk(c, r[k], s.o[k], x[2], s.at[k]);
            }
        }
        if (s.count == 0) {
            r[0] = take_x(c);
            x_rr(&c->a, X_XORPS, r[0], r[0]);
        }
        const auto ends = [&](Operand o) { return !in_reg || (is_value(o) && value_of(c, o)->uses == 1 && home_reg(c, value_of(c, o)) == NO_REG); };
        if (s.count == 2 && !second_zero && better_exchanged(s.bytes, ends(s.o[0]), ends(s.o[1]))) {
            const Reg was = r[0];
            r[0] = r[1];
            r[1] = was;
            for (u8& b : s.bytes) b = b == ANY ? ANY : static_cast<u8>(b ^ 16);
        }
        const Reg spare = has_feature(c, FA_SSSE3) ? NO_REG : take_x(c);
        // (Only of bytes without SSSE3 can there be no way: that is asked with a register to spare.)
        if (spare != NO_REG) {
            if (!shuffle_bytes(c, spare, r[0], r[1], s.bytes, second_zero, from.kind == TY_FLOAT || from.kind == TY_DOUBLE)) {
                shuffle_in_memory(c, i, inst);
                return;
            }
            consume(c, x[0]);
            consume(c, x[1]);
            def_from(c, i, spare);
            return;
        }
        consume(c, x[0]);
        consume(c, x[1]);
        Reg to = def_reg(c, i, r[0]);
        shuffle_bytes(c, to, r[0], r[1], s.bytes, second_zero, from.kind == TY_FLOAT || from.kind == TY_DOUBLE);
        def_done(c, i);
        return;
    }
    if (!fits || (from.stride == 1 && !has_feature(c, FA_SSSE3))) {
        shuffle_in_memory(c, i, inst);
        return;
    }
    Reg first = take_x(c), second = take_x(c), to = take_x(c);
    Mem out = def_mem(c, i);
    for (u32 n = 0; n < chunks; n++) {
        chunk_source(x, from, to_info, n, &s);
        if (s.count == 0) continue;
        load_chunk(c, first, s.o[0], x[2], s.at[0]);
        if (s.count == 2) load_chunk(c, second, s.o[1], x[2], s.at[1]);
        shuffle_bytes(c, to, first, second, s.bytes, false, from.kind == TY_FLOAT || from.kind == TY_DOUBLE);
        x_store(&c->a, 16, mem_plus(out, static_cast<i32>(16 * n)), to);
    }
    consume(c, x[0]);
    consume(c, x[1]);
}

// ---- one element ----------------------------------------------------------------------------------

namespace {

// The element an index names in a vector at `m`.
Mem indexed_lane(FnCg* c, const Mem& m, const VecInfo& v, Operand index, TypeId index_type) {
    Asm* a = &c->a;
    i64 at = 0;
    if (const_int(c, index, index_type, &at)) return mem_plus(m, static_cast<i32>(static_cast<u32>(at) % max_of(v.count, 1u) * v.stride));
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

// The elements of `o`, a vector of `type`, that may hold something: a bit for each of the first 32. Looks through a few inserts.
u32 defined_lanes(FnCg* c, Operand o, TypeId type) {
    u32 lanes = 0;
    for (u32 depth = 0; depth < 16; depth++) {
        if (is_undef(c, o)) return lanes;
        if (!is_value(o)) return ~0u;
        const Inst& inst = c->insts[op_payload(o) - 1];
        if (inst.op != OP_INSERTELEMENT || inst.type != type || (inst.flags & (INSERT_ALONE | INSERT_BOTH))) return ~0u;
        const u32* x = c->extra + inst.a;
        i64 at = 0;
        if (!const_int(c, x[2], x[3], &at) || at < 0 || at > 31) return ~0u;
        lanes |= 1u << at;
        o = x[0];
    }
    return ~0u;
}

// Element `at` of `to` = the number in `from`, a general register for an integer and an xmm one for the others. The
// other elements stay, those in `defined` at least. Changes XSCRATCH and SCRATCH.
void insert_lane(FnCg* c, Reg to, Reg from, const VecInfo& v, u32 at, u32 defined) {
    Asm* a = &c->a;
    const u32 others = defined & ((1u << v.count) - 1) & ~(1u << at);
    const bool general = !is_xmm(from), sse41 = has_feature(c, FA_SSE41);
    const Enc size = v.bits == 64 ? E_W : 0;
    if (v.bits == 16) {
        x_rri(a, X_PINSRW, to, from, static_cast<u8>(at));
        return;
    }
    if (v.bits == 8) {
        if (sse41) {
            x_rri(a, X_PINSRB, to, from, static_cast<u8>(at));
            return;
        }
        // The 16 bits it is half of: those of the other byte, and in their place the new one.
        const Reg word = take_g(c);
        x_rri(a, X_PEXTRW, word, to, static_cast<u8>(at / 2));
        x_rr(a, X_MOVZX8, SCRATCH, from);
        if (at & 1) shift_ri(a, SH_SHL, 4, SCRATCH, 8);
        alu_ri(a, ALU_AND, 4, word, at & 1 ? 0xFF : 0xFF00);
        alu_rr(a, ALU_OR, 4, word, SCRATCH);
        x_rri(a, X_PINSRW, to, word, static_cast<u8>(at / 2));
        return;
    }
    if (others == 0 && at == 0) {
        if (general) x_rr(a, X_MOVD_TO_XMM | size, to, from);
        else move_x(c, to, from);
        return;
    }
    if (general && sse41) {
        x_rri(a, X_PINSRD | size, to, from, static_cast<u8>(at));
        return;
    }
    if (general) {
        x_rr(a, X_MOVD_TO_XMM | size, XSCRATCH, from);
        from = XSCRATCH;
    }
    if (v.bits == 64) {
        x_rr(a, at == 0 ? X_MOVSD : X_MOVLHPS, to, from);
        return;
    }
    if (at == 0) {
        x_rr(a, X_MOVSS, to, from);
    } else if (at == 1 && (others & ~1u) == 0) {
        x_rr(a, X_UNPCKLPS, to, from);
    } else if (at == 2 && (others & 8) == 0) {
        x_rr(a, X_MOVLHPS, to, from);
    } else if (sse41) {
        x_rri(a, X_INSERTPS, to, from, static_cast<u8>(at << 4));
    } else {
        // To the bottom, exchanged with what is there, and back.
        const u8 exchange = at == 1 ? 0xE1 : at == 2 ? 0xC6 : 0x27;
        x_rri(a, X_SHUFPS, to, to, exchange);
        x_rr(a, X_MOVSS, to, from);
        x_rri(a, X_SHUFPS, to, to, exchange);
    }
}

// Element 0 of a vector whose others are zero, from a register.
void only_element(FnCg* c, Reg to, Reg from, const VecInfo& v) {
    Asm* a = &c->a;
    if (!is_xmm(from)) {
        x_rr(a, X_MOVD_TO_XMM | (v.bits == 64 ? E_W : 0), to, from);
    } else if (v.bits == 64) {
        x_rr(a, X_MOVQ, to, from);
    } else if (has_feature(c, FA_SSE41)) {
        sse_three(c, X_INSERTPS, to, from, from, 0x0E);
    } else {
        x_rr(a, X_XORPS, XSCRATCH, XSCRATCH);
        x_rr(a, X_MOVSS, XSCRATCH, from);
        x_rr(a, X_MOVAPS, to, XSCRATCH);
    }
}

}  // namespace

bool inserts_from_memory(FnCg* c, const Inst& inst) {
    const u32* x = c->extra + inst.a;
    const TyInfo ti = type_info(c, inst.type);
    const VecInfo v = vec_info(c, inst.type);
    i64 at = 0;
    if (ti.cls != C_XMM || is_mask(ti) || (v.bits != 32 && v.bits != 64) || !const_int(c, x[2], x[3], &at) || at < 0 || at >= v.count) return false;
    if (at == 0 && (is_undef(c, x[0]) || is_zero_vector(c, x[0]))) return true;
    if (v.bits == 64 && at == 1) return true;
    return has_feature(c, FA_SSE41) && v.kind != TY_DOUBLE;
}

void gen_extractelement(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.b;
    const VecInfo v = lanes_of(c, x[0]);
    Value* result = &c->values[i];
    i64 at = 0;
    if (is_memory(c, inst.a) && lanes_read(c, inst)) {
        const_int(c, x[1], x[2], &at);
        const Mem m = mem_plus(use_loaded(c, inst.a), static_cast<i32>(at * v.stride));
        consume(c, inst.a);
        const Reg to = def_reg(c, i);
        load_scalar(c, to, m, inst.type);
        def_done(c, i, result->cls == C_GPR ? VF_ZX : u8{0});
        return;
    }
    if (type_info(c, x[0]).cls == C_XMM && const_int(c, x[1], x[2], &at) && at >= 0 && at < v.count) {
        const bool mask = is_mask(type_info(c, x[0]));
        Reg from = use_reg(c, inst.a, x[0]);
        consume(c, inst.a);
        Reg part = from;
        if (result->cls == C_XMM) {
            Reg to = def_reg(c, i, from);
            if (at == 0) move_x(c, to, from);
            else order_four(c, to, from, static_cast<u8>(v.bits == 64 || at == 2 ? 0xEE : at == 1 ? 0xF5 : 0xFF), true);
        } else if (v.bits >= 32 && !mask) {
            if (at) {
                part = XSCRATCH;
                x_rri(a, X_PSHUFD, part, from, static_cast<u8>(v.bits == 64 ? 0xEE : at * 0x55));
            }
            Reg to = def_reg(c, i);
            x_rr(a, v.bits == 64 ? X_MOVD_FROM_XMM | E_W : X_MOVD_FROM_XMM, part, to);
        } else {
            // (Of a mask, the first 16 bits of the element, or its byte.)
            const u32 byte = static_cast<u32>(at) * v.stride;
            Reg to = def_reg(c, i);
            x_rri(a, X_PEXTRW, to, from, static_cast<u8>(byte / 2));
            if (byte & 1) shift_ri(a, SH_SHR, 4, to, 8);
            else if (v.bits == 8 && !mask) x_rr(a, X_MOVZX8, to, to);
        }
        def_done(c, i, result->cls == C_GPR && !mask ? VF_ZX : u8{0});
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
    def_done(c, i, result->cls == C_GPR && type_info(c, v.elem).bits != 1 ? VF_ZX : u8{0});
}

void gen_insertelement(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.a;
    const TyInfo ti = type_info(c, inst.type);
    const VecInfo v = vec_info(c, inst.type);
    i64 at = 0;
    if (ti.cls == C_XMM && !is_mask(ti) && const_int(c, x[2], x[3], &at) && at >= 0 && at < v.count) {
        const bool alone = at == 0 && is_zero_vector(c, x[0]);
        const u8 zeroes = inst.flags & INSERT_ALONE ? static_cast<u8>(14 & ~(1u << at)) : u8{0};  // (elements that become zero)
        if (is_memory(c, x[1])) {
            const Mem m = use_loaded(c, x[1]);
            const bool fresh = at == 0 && (alone || is_undef(c, x[0]));
            const Reg base = fresh ? NO_REG : use_reg(c, x[0], inst.type);
            consume(c, x[0]);
            consume(c, x[1]);
            const Reg to = def_reg(c, i, base);
            if (inst.flags & INSERT_BOTH) {
                x_rm(a, X_MOVDDUP, to, m);
            } else if (fresh) {
                x_load(a, v.bits / 8, to, m);
            } else {
                move_x(c, to, base);
                if (v.bits == 64 && at == 1) x_rm(a, X_MOVHPS, to, m);
                else if (v.bits == 64) x_rmi(a, X_PINSRD | E_W, to, m, 0);
                else x_rmi(a, v.kind == TY_FLOAT ? X_INSERTPS : X_PINSRD, to, m, static_cast<u8>(v.kind == TY_FLOAT ? at << 4 | zeroes : at));
            }
            def_done(c, i);
            return;
        }
        if (alone) {
            const Reg part = v.bits < 32 ? use_zext(c, x[1], v.elem) : use_reg(c, x[1], v.elem);
            consume(c, x[0]);
            consume(c, x[1]);
            const Reg to = def_reg(c, i, part);
            only_element(c, to, part, v);
            def_done(c, i);
            return;
        }
        if (v.kind == TY_FLOAT && at != 0 && has_feature(c, FA_SSE41) && is_zero_float(c, x[1])) {
            // Zero there, and the first element where it is.
            const Reg base = use_reg(c, x[0], inst.type);
            consume(c, x[0]);
            consume(c, x[1]);
            const Reg to = def_reg(c, i, base);
            sse_three(c, X_INSERTPS, to, base, base, 1 << at);
            def_done(c, i);
            return;
        }
        if (inst.flags & INSERT_ALONE) {
            const Reg base = use_reg(c, x[0], inst.type), other = use_reg(c, x[1], v.elem);
            consume(c, x[0]);
            consume(c, x[1]);
            const Reg to = def_reg(c, i, base);
            sse_three(c, X_INSERTPS, to, base, other, static_cast<i32>(at << 4 | zeroes));
            def_done(c, i);
            return;
        }
        const u32 defined = defined_lanes(c, x[0], inst.type);
        Reg part = use_reg(c, x[1], v.elem);
        if (at == 0 && is_xmm(part) && (defined & ~1u & ((1u << v.count) - 1)) == 0) {
            // The first of a new vector: the number's own register will do.
            consume(c, x[0]);
            consume(c, x[1]);
            Reg to = def_reg(c, i, part);
            if (inst.flags & INSERT_BOTH) x_rr(a, X_MOVDDUP, to, part);
            else move_x(c, to, part);
            def_done(c, i);
            return;
        }
        const bool fresh = is_undef(c, x[0]);
        Reg base = fresh ? NO_REG : use_reg(c, x[0], inst.type);
        const bool again = is_xmm(part) && part == base;  // (the vector's own first element)
        consume(c, x[0]);
        Reg to = again ? take_x(c) : def_reg(c, i, base);
        if (!fresh) move_x(c, to, base);
        else if (v.bits < 32 && at != 0) x_rr(a, X_PXOR, to, to);  // (or it would wait for whatever was there)
        if (fresh && v.bits < 32 && at == 0) x_rr(a, X_MOVD_TO_XMM, to, part);
        else insert_lane(c, to, part, v, static_cast<u32>(at), defined);
        consume(c, x[1]);
        if (again) def_from(c, i, to);
        else def_done(c, i);
        return;
    }
    const bool in_reg = ti.cls != C_MEM;
    Mem to = in_reg ? frame_mem(c, temp_slot(c, 16)) : def_mem(c, i);
    if (!is_undef(c, x[0])) copy_mem(c, to, use_any_mem(c, x[0], inst.type), ti.cell);
    Mem lane = indexed_lane(c, to, v, x[2], x[3]);
    if (type_info(c, v.elem).cls == C_MEM) copy_mem(c, lane, use_mem(c, x[1], v.elem), type_info(c, v.elem).store);
    else store_scalar(c, lane, use_reg(c, x[1], v.elem), v.elem);
    consume(c, x[0]);
    consume(c, x[1]);
    consume(c, x[2]);
    if (!in_reg) return;
    Reg r = def_reg(c, i);
    x_load(a, 16, r, to);
    if (is_mask(ti)) spread_low_bits(c, r, v.stride);
    def_done(c, i);
}

}  // namespace uc::be
