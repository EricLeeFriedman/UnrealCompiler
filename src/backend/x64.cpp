// The x64 encoder (x64.h).
#include "backend/x64.h"

namespace uc::be {

void asm_begin(Asm* a, Arena* code, Arena* tables) {
    arena_reset(code);
    a->arena = code;
    a->start = a->p = static_cast<u8*>(arena_push(code, 4096, 16));
    a->limit = a->start + 4096;
    a->relocs.init(tables);
    a->fixups.init(tables);
    a->incoming.init(tables);
    a->labels.init(tables);
}

void asm_grow(Asm* a) {
    u64 more = max_of<u64>(static_cast<u64>(a->limit - a->start), 4096);
    arena_push(a->arena, more, 1);  // (straight after what is there)
    a->limit += more;
}

namespace {

// Prefixes, REX and opcode, for the registers' high bits given.
inline void put_opcode(Asm* a, Enc e, u32 rex) {
    switch (e & E_PREFIX) {
        case E_66: put8(a, 0x66); break;
        case E_F3: put8(a, 0xF3); break;
        case E_F2: put8(a, 0xF2); break;
        default: break;
    }
    if (rex) put8(a, 0x40 | (rex & 15));
    switch (e & E_MAP) {
        case E_0F: put8(a, 0x0F); break;
        case E_0F38: put8(a, 0x0F); put8(a, 0x38); break;
        case E_0F3A: put8(a, 0x0F); put8(a, 0x3A); break;
        default: break;
    }
    put8(a, e & 0xFF);
}

inline u32 rex_of(Enc e, Reg reg) {
    u32 rex = (e & E_W ? 8 : 0) | (reg & 8 ? 4 : 0);
    if ((e & E_BREG) && reg >= RSP && reg <= RDI) rex |= 0x40;
    return rex;
}

}  // namespace

void x_rr(Asm* a, Enc e, Reg reg, Reg rm) {
    asm_room(a);
    u32 rex = rex_of(e, reg) | (rm & 8 ? 1 : 0);
    if ((e & E_BRM) && rm >= RSP && rm <= RDI) rex |= 0x40;
    put_opcode(a, e, rex);
    put8(a, 0xC0 | (reg & 7u) << 3 | (rm & 7u));
}

void x_rm(Asm* a, Enc e, Reg reg, const Mem& m, u32 tail) {
    asm_room(a);
    if (m.segment) put8(a, m.segment);
    u32 r = (reg & 7u) << 3;
    if (m.kind == MEM_REF || m.kind == MEM_BLOCK) {
        put_opcode(a, e, rex_of(e, reg));
        put8(a, r | 5);
        if (m.kind == MEM_REF) {
            a->relocs.push(CodeReloc{asm_at(a), m.ref, m.disp - static_cast<i32>(tail), CR_REL32, {}});
        } else {
            a->fixups.push(Fixup{asm_at(a), m.ref});
        }
        put32(a, 0);
        return;
    }
    bool has_base = m.base != NO_REG, has_index = m.index != NO_REG;
    u32 rex = rex_of(e, reg) | (has_base && (m.base & 8) ? 1 : 0) | (has_index && (m.index & 8) ? 2 : 0);
    put_opcode(a, e, rex);
    u32 low = m.base & 7u;
    if (!has_base) {
        // (No base: a SIB byte that says so, and always four bytes of displacement.)
        put8(a, r | 4);
        put8(a, u32{m.scale} << 6 | (has_index ? (m.index & 7u) << 3 : 4u << 3) | 5);
        put32(a, static_cast<u32>(m.disp));
        return;
    }
    u32 mod = m.kind == MEM_INCOMING || m.ref ? 2 : m.disp == 0 && low != RBP ? 0 : m.disp >= -128 && m.disp < 128 ? 1 : 2;
    if (has_index || low == RSP) {
        put8(a, mod << 6 | r | 4);
        put8(a, u32{m.scale} << 6 | (has_index ? (m.index & 7u) << 3 : 4u << 3) | low);
    } else {
        put8(a, mod << 6 | r | low);
    }
    if (m.kind == MEM_INCOMING) a->incoming.push(asm_at(a));
    if (m.kind == MEM_BASE && m.ref) {
        a->relocs.push(CodeReloc{asm_at(a), m.ref, m.disp, CR_SECREL, {}});
        put32(a, 0);
        return;
    }
    if (mod == 1) put8(a, static_cast<u32>(m.disp));
    if (mod == 2) put32(a, static_cast<u32>(m.disp));
}

void mov_ri(Asm* a, Reg to, u64 value) {
    asm_room(a);
    u32 high = to & 8 ? 1 : 0;
    if (value <= 0xFFFFFFFF) {
        if (high) put8(a, 0x41);
        put8(a, 0xB8 | (to & 7u));
        put32(a, static_cast<u32>(value));
    } else if (static_cast<i64>(value) == static_cast<i32>(value)) {
        put8(a, 0x48 | high);
        put8(a, 0xC7);
        put8(a, 0xC0 | (to & 7u));
        put32(a, static_cast<u32>(value));
    } else {
        put8(a, 0x48 | high);
        put8(a, 0xB8 | (to & 7u));
        memcpy(a->p, &value, 8);
        a->p += 8;
    }
}

namespace {

inline void put_imm(Asm* a, u32 size, i32 imm) {
    if (size == 1) put8(a, static_cast<u32>(imm));
    else if (size == 2) { put8(a, static_cast<u32>(imm)); put8(a, static_cast<u32>(imm) >> 8); }
    else put32(a, static_cast<u32>(imm));
}
inline u32 imm_bytes(u32 size) { return size > 4 ? 4 : size; }
// (The byte forms of the group instructions have only their operand in bytes: `reg` is part of the opcode.)
constexpr Enc group(u32 opcode, u32 size) { return x_wide(opcode, size) & ~static_cast<Enc>(E_BREG); }

}  // namespace

void mov_mi(Asm* a, u32 size, const Mem& m, i32 imm) {
    x_rm(a, group(0xC6, size), 0, m, imm_bytes(size));
    put_imm(a, size, imm);
}

void alu_ri(Asm* a, Alu op, u32 size, Reg to, i32 imm) {
    if (size > 1 && imm >= -128 && imm < 128) {
        x_rr(a, x_size(0x83, size), op, to);
        put8(a, static_cast<u32>(imm));
        return;
    }
    x_rr(a, group(0x80, size), op, to);
    put_imm(a, size, imm);
}

void alu_mi(Asm* a, Alu op, u32 size, const Mem& m, i32 imm) {
    if (size > 1 && imm >= -128 && imm < 128) {
        x_rm(a, x_size(0x83, size), op, m, 1);
        put8(a, static_cast<u32>(imm));
        return;
    }
    x_rm(a, group(0x80, size), op, m, imm_bytes(size));
    put_imm(a, size, imm);
}

namespace {
// 1 for `inc`, -1 for `dec`, else 0. (And 128 is a byte less as -128, the other way around.)
i32 one_step(Alu* op, u32 size, i32* imm) {
    if (*op != ALU_ADD && *op != ALU_SUB) return 0;
    if (size > 1 && *imm == 128) {
        *op = *op == ALU_ADD ? ALU_SUB : ALU_ADD;
        *imm = -128;
    }
    return *imm != 1 && *imm != -1 ? 0 : *op == ALU_ADD ? *imm : -*imm;
}
}  // namespace

void alu_short_ri(Asm* a, Alu op, u32 size, Reg to, i32 imm) {
    if (const i32 step = one_step(&op, size, &imm)) x_rr(a, group(0xFE, size), step < 0, to);
    else alu_ri(a, op, size, to, imm);
}
void alu_short_mi(Asm* a, Alu op, u32 size, const Mem& m, i32 imm) {
    if (const i32 step = one_step(&op, size, &imm)) x_rm(a, group(0xFE, size), step < 0, m);
    else alu_mi(a, op, size, m, imm);
}

void test_ri(Asm* a, u32 size, Reg x, i32 imm) {
    x_rr(a, group(0xF6, size), 0, x);
    put_imm(a, size, imm);
}
void test_mi8(Asm* a, const Mem& m, u8 imm) {
    x_rm(a, group(0xF6, 1), 0, m, 1);
    put8(a, imm);
}

void imul_rri(Asm* a, u32 size, Reg to, Reg from, i32 imm) {
    bool small = imm >= -128 && imm < 128;
    x_rr(a, x_size(small ? 0x6B : 0x69, size), to, from);
    put_imm(a, small ? 1 : 4, imm);
}

void unary_r(Asm* a, Unary op, u32 size, Reg r) { x_rr(a, group(0xF6, size), op, r); }
void unary_m(Asm* a, Unary op, u32 size, const Mem& m) { x_rm(a, group(0xF6, size), op, m); }
void shift_ri(Asm* a, Shift op, u32 size, Reg r, u8 by) {
    if (by == 1) {
        x_rr(a, group(0xD0, size), op, r);
        return;
    }
    x_rr(a, group(0xC0, size), op, r);
    put8(a, by);
}
void shift_rcl(Asm* a, Shift op, u32 size, Reg r) { x_rr(a, group(0xD2, size), op, r); }

void bswap_r(Asm* a, u32 size, Reg r) {
    asm_room(a);
    u32 rex = (size == 8 ? 8 : 0) | (r & 8 ? 1 : 0);
    if (rex) put8(a, 0x40 | rex);
    put8(a, 0x0F);
    put8(a, 0xC8 | (r & 7u));
}

namespace {
inline void put_lock(Asm* a) {
    asm_room(a);
    put8(a, 0xF0);
}
}  // namespace

void lock_xadd(Asm* a, u32 size, const Mem& m, Reg r) { put_lock(a); x_rm(a, x_wide(0xC0, size) | E_0F, r, m); }
void lock_cmpxchg(Asm* a, u32 size, const Mem& m, Reg r) { put_lock(a); x_rm(a, x_wide(0xB0, size) | E_0F, r, m); }
void lock_cmpxchg16b(Asm* a, const Mem& m) { put_lock(a); x_rm(a, E_0F | 0xC7 | E_W, 1, m); }
void lock_alu_mr(Asm* a, Alu op, u32 size, const Mem& m, Reg from) { put_lock(a); alu_mr(a, op, size, m, from); }
void lock_alu_mi(Asm* a, Alu op, u32 size, const Mem& m, i32 imm) { put_lock(a); alu_short_mi(a, op, size, m, imm); }
void rep_movsb(Asm* a) { asm_room(a); put8(a, 0xF3); put8(a, 0xA4); }
void rep_stosb(Asm* a) { asm_room(a); put8(a, 0xF3); put8(a, 0xAA); }

void x_vshift(Asm* a, VShift op, Reg xmm, u8 by) {
    x_rr(a, E_66 | E_0F | (op >> 8), op & 7, xmm);
    put8(a, by);
}

void push_r(Asm* a, Reg r) {
    asm_room(a);
    if (r & 8) put8(a, 0x41);
    put8(a, 0x50 | (r & 7u));
}
void pop_r(Asm* a, Reg r) {
    asm_room(a);
    if (r & 8) put8(a, 0x41);
    put8(a, 0x58 | (r & 7u));
}

namespace {
void put_target(Asm* a, u32 target) {
    a->fixups.push(Fixup{asm_at(a), target | JUMP_BIT});
    put32(a, 0);
}
void put_ref(Asm* a, u32 ref) {
    a->relocs.push(CodeReloc{asm_at(a), ref, 0, CR_REL32, {}});
    put32(a, 0);
}
}  // namespace

void jmp_to(Asm* a, u32 target) { asm_room(a); put8(a, 0xE9); put_target(a, target); }
void jcc_to(Asm* a, Cond cc, u32 target) { asm_room(a); put8(a, 0x0F); put8(a, 0x80 | cc); put_target(a, target); }
void jmp_r(Asm* a, Reg r) { x_rr(a, 0xFF, 4, r); }
void jmp_m(Asm* a, const Mem& m) { x_rm(a, 0xFF, 4, m); }
void jmp_ref(Asm* a, u32 ref) { asm_room(a); put8(a, 0xE9); put_ref(a, ref); }
void call_r(Asm* a, Reg r) { x_rr(a, 0xFF, 2, r); }
void call_m(Asm* a, const Mem& m) { x_rm(a, 0xFF, 2, m); }
void call_ref(Asm* a, u32 ref) { asm_room(a); put8(a, 0xE8); put_ref(a, ref); }

void nops(Asm* a, u32 count) {
    for (u32 i = 0; i < count; i++) {
        asm_room(a);
        put8(a, 0x90);
    }
}

void pad_nops(Asm* a, u32 count) {
    // (As the processors' manuals write them: a "nop" with an operand nobody reads.)
    static constexpr u8 forms[9][9] = {
        {0x90}, {0x66, 0x90}, {0x0F, 0x1F, 0x00}, {0x0F, 0x1F, 0x40, 0x00}, {0x0F, 0x1F, 0x44, 0x00, 0x00}, {0x66, 0x0F, 0x1F, 0x44, 0x00, 0x00},
        {0x0F, 0x1F, 0x80, 0, 0, 0, 0}, {0x0F, 0x1F, 0x84, 0, 0, 0, 0, 0}, {0x66, 0x0F, 0x1F, 0x84, 0, 0, 0, 0, 0}};
    while (count) {
        u32 n = min_of(count, 9u);
        x_bytes(a, forms[n - 1], n);
        count -= n;
    }
}

void vcvtph2ps(Asm* a, Reg to, Reg from) {
    u32 r = to - XMM0, m = from - XMM0;
    const u8 bytes[] = {0xC4, static_cast<u8>((r < 8 ? 0x80 : 0) | 0x40 | (m < 8 ? 0x20 : 0) | 2), 0x79, 0x13, static_cast<u8>(0xC0 | (r & 7) << 3 | (m & 7))};
    x_bytes(a, bytes, sizeof(bytes));
}

void vcvtps2ph(Asm* a, Reg to, Reg from, u8 rounding) {
    u32 r = from - XMM0, m = to - XMM0;
    const u8 bytes[] = {0xC4, static_cast<u8>((r < 8 ? 0x80 : 0) | 0x40 | (m < 8 ? 0x20 : 0) | 3), 0x79, 0x1D, static_cast<u8>(0xC0 | (r & 7) << 3 | (m & 7)), rounding};
    x_bytes(a, bytes, sizeof(bytes));
}

void x_bytes(Asm* a, const u8* bytes, u32 count) {
    asm_room(a);
    for (u32 i = 0; i < count; i++) put8(a, bytes[i]);
}

}  // namespace uc::be
