// Addresses, constants in memory, loads and stores, and what works on memory: allocas, atomics,
// the members of aggregates.
#include "backend/cg.h"

#include "base/hash.h"

#include <bit>

namespace uc::be {

// ---- symbols --------------------------------------------------------------------------------------

namespace {

bool symbol_is_tls(const Symbol& s) { return s.kind == SYM_VARIABLE && s.tls != TLS_NONE; }
// (An undefined weak symbol is at address 0, which is out of reach of the code, whatever the module says.)
bool symbol_may_be_null(const Symbol& s) { return s.linkage == L_EXTERN_WEAK; }

}  // namespace

bool symbol_is_plain(FnCg* c, u32 symbol) {
    const Symbol& s = c->m->symbols[symbol];
    return !symbol_is_tls(s) && s.dll != DLL_IMPORT && !symbol_may_be_null(s);
}

// `to` = the thread's block for this module, from the array at gs:[58h].
static void load_thread_block(FnCg* c, Reg to) {
    Asm* a = &c->a;
    Reg index = to == SCRATCH ? RAX : SCRATCH;
    if (to == SCRATCH) push_r(a, RAX);
    mov_rm(a, 4, index, mem_ref(extern_ref(c, str_lit("_tls_index")), 0));
    Mem array = mem_base(NO_REG, 0x58);
    array.segment = 0x65;
    mov_rm(a, 8, to, array);
    mov_rm(a, 8, to, mem_index(to, index, 3, 0));
    if (to == SCRATCH) pop_r(a, RAX);
}

// Where a variable of the thread is, when `block` is the thread's block.
static Mem thread_mem(Reg block, u32 symbol, i32 disp) {
    Mem m = mem_base(block, disp);
    m.ref = ref_make(REF_SYMBOL, symbol);
    return m;
}

void load_symbol(FnCg* c, Reg to, u32 symbol, i64 addend) {
    Asm* a = &c->a;
    const Symbol& s = c->m->symbols[symbol];
    i32 near = static_cast<i32>(addend);
    if (symbol_is_plain(c, symbol) && near == addend) {
        lea(a, to, mem_ref(ref_make(REF_SYMBOL, symbol), near));
        return;
    }
    if (symbol_is_tls(s)) {
        load_thread_block(c, to);
        lea(a, to, thread_mem(to, symbol, near == addend ? near : 0));
        if (near == addend) return;
    } else if (s.dll == DLL_IMPORT) {
        mov_rm(a, 8, to, mem_ref(ref_make(REF_IMPORT, symbol), 0));
    } else if (symbol_may_be_null(s)) {
        mov_rm(a, 8, to, pool_mem(pool_operand(c, op_global(symbol), T_PTR)));
    } else {
        lea(a, to, mem_ref(ref_make(REF_SYMBOL, symbol), 0));
    }
    if (addend == 0) return;
    if (near == addend) {
        lea(a, to, mem_base(to, near));
    } else if (to != SCRATCH) {
        mov_ri(a, SCRATCH, static_cast<u64>(addend));
        lea(a, to, mem_index(to, SCRATCH, 0, 0));
    } else {
        cg_fail(c, "an address far from its symbol");
    }
}

void load_address_const(FnCg* c, Reg to, const ConstAddr& addr) {
    Asm* a = &c->a;
    auto place = [&](Reg r, u32 symbol, u32 block) {
        if (!block) {
            load_symbol(c, r, symbol, 0);
        } else if (symbol != c->f->symbol) {
            cg_fail(c, "the address of a block of another function");
        } else {
            lea(a, r, Mem{MEM_BLOCK, NO_REG, NO_REG, 0, 0, {}, 0, block - 1});
        }
    };
    if (!addr.minus) {
        if (addr.symbol && !addr.block) {
            load_symbol(c, to, addr.symbol, addr.addend);
            return;
        }
        if (addr.symbol) place(to, addr.symbol, addr.block);
        else mov_ri(a, to, 0);
    } else {
        if (to == SCRATCH) {
            cg_fail(c, "the difference of two addresses given to a phi");
            return;
        }
        if (addr.symbol) place(to, addr.symbol, addr.block);
        else mov_ri(a, to, 0);
        place(SCRATCH, addr.minus, addr.minus_block);
        alu_rr(a, ALU_SUB, 8, to, SCRATCH);
    }
    if (addr.addend == static_cast<i32>(addr.addend)) {
        if (addr.addend) alu_ri(a, ALU_ADD, 8, to, static_cast<i32>(addr.addend));
    } else {
        cg_fail(c, "a large number added to an address");
    }
}

u32 extern_ref(FnCg* c, Str name) {
    Array<Str>& externs = c->cg->externs;
    for (u32 i = 0; i < externs.count; i++) {
        if (str_eq(externs[i], name)) return ref_make(REF_EXTERN, i);
    }
    return ref_make(REF_EXTERN, externs.push(push_str(&c->cg->misc, name)));
}

// ---- constants in memory --------------------------------------------------------------------------

namespace {

u32 pool_add(FnCg* c, const u8* bytes, u32 size, u32 align, const Reloc* relocs, u32 reloc_count) {
    Codegen* cg = c->cg;
    u64 hash = hash_u64(hash_bytes(bytes, size) ^ size);
    for (u32 k = 0; k < reloc_count; k++) hash = hash_u64(hash ^ relocs[k].symbol ^ u64{relocs[k].offset} << 32 ^ static_cast<u64>(relocs[k].addend));
    u8 align_log2 = 0;
    while (1u << align_log2 < align) align_log2++;
    u32 found = cg->pool_index.find(hash, [&](u32 id) {
        const PoolConst& p = cg->pool[id];
        if (p.size != size || p.reloc_count != reloc_count || memcmp(cg->pool_data.data + p.data, bytes, size) != 0) return false;
        for (u32 k = 0; k < reloc_count; k++) {
            const Reloc& x = cg->pool_relocs[p.first_reloc + k];
            if (x.offset != relocs[k].offset || x.symbol != relocs[k].symbol || x.addend != relocs[k].addend) return false;
        }
        return true;
    });
    if (found != HashIndex::kNone) {
        PoolConst* p = &cg->pool[found];
        p->align_log2 = max_of(p->align_log2, align_log2);
        return found;
    }
    PoolConst p = {};
    p.data = cg->pool_data.count;
    p.size = size;
    p.first_reloc = cg->pool_relocs.count;
    p.reloc_count = reloc_count;
    p.align_log2 = align_log2;
    cg->pool_data.append(bytes, size);
    cg->pool_relocs.append(relocs, reloc_count);
    u32 id = cg->pool.push(p);
    cg->pool_index.add(hash, id);
    return id;
}

// An address in a constant that only code can work out: of an imported or thread-local symbol, or
// of a block.
struct LateAddress {
    u64 at;
    Operand o;
};
UC_ASSERT_PLAIN_DATA(LateAddress);

// Writes a constant as a store would, into zeroed bytes at `at` in `bytes`. Addresses that only
// code can work out stay zero, and are added to `late`.
void write_const(FnCg* c, u8* bytes, u64 at, Operand o, TypeId t, Array<Reloc>* relocs, Array<LateAddress>* late) {
    Module* m = c->m;
    const TyInfo ti = type_info(c, t);
    if (op_kind(o) == OPK_IMM) {
        i64 v = op_imm_value(o);
        for (u32 k = 0; k < ti.store; k++) bytes[at + k] = static_cast<u8>(k < 8 ? v >> (8 * k) : v >> 63);
        if (ti.kind == TY_INT && (ti.bits & 7)) bytes[at + ti.store - 1] &= static_cast<u8>((1u << (ti.bits & 7)) - 1);
        return;
    }
    if (op_kind(o) == OPK_GLOBAL) {
        if (symbol_is_plain(c, op_payload(o)) || symbol_may_be_null(m->symbols[op_payload(o)])) {
            relocs->push(Reloc{static_cast<u32>(at), op_payload(o), 0});
        } else {
            late->push(LateAddress{at, o});
        }
        return;
    }
    if (op_kind(o) == OPK_VALUE) {
        cg_fail(c, "a constant that names an instruction");
        return;
    }
    const Const k = m->consts[op_payload(o)];
    switch (k.kind) {
        case CK_INT: case CK_FP: memcpy(bytes + at, &k.bits, min_of<u32>(ti.store, 8)); break;
        case CK_BIGINT: memcpy(bytes + at, &m->words[static_cast<u32>(k.bits)], ti.store); break;
        case CK_BYTES: memcpy(bytes + at, m->data.data + k.bits, type_size(m, t)); break;
        case CK_ADDR: {
            const ConstAddr& addr = m->addrs[static_cast<u32>(k.bits)];
            if (addr.minus || !addr.symbol || ti.store < 8) {
                cg_fail(c, "an address of this kind in a constant");
            } else if (addr.block || !symbol_is_plain(c, addr.symbol)) {
                late->push(LateAddress{at, o});
            } else {
                relocs->push(Reloc{static_cast<u32>(at), addr.symbol, addr.addend});
            }
            break;
        }
        case CK_AGG: {
            const Operand* elems = m->const_elems.data + k.bits;
            const Type type = m->types[t];
            if (type.kind == TY_STRUCT) {
                for (u64 i = 0; i < type.count; i++) write_const(c, bytes, at + type_member_offset(m, t, i), elems[i], type_member(m, t, i), relocs, late);
            } else if (type.kind == TY_VECTOR && type_info(c, type.elem).bits == 1) {
                for (u64 i = 0; i < type.count; i++) {
                    i64 v = 0;
                    if (const_int(c, elems[i], type.elem, &v) && (v & 1)) bytes[at + i / 8] |= static_cast<u8>(1u << (i & 7));
                }
            } else {
                u64 stride = type.kind == TY_VECTOR ? max_of<u64>(type_store_size(m, type.elem), 1) : type_size(m, type.elem);
                for (u64 i = 0; i < type.count; i++) write_const(c, bytes, at + i * stride, elems[i], type.elem, relocs, late);
            }
            break;
        }
        default: break;  // zero, undef, poison
    }
}

u32 pool_const(FnCg* c, Operand o, TypeId t, Array<LateAddress>* late) {
    const TyInfo ti = type_info(c, t);
    u32 size = max_of<u32>(ti.cell, 1);
    u8* bytes = push_array_zero<u8>(c->scratch, u64{size} + 8);
    Array<Reloc> relocs = {};
    relocs.init(c->scratch);
    const Type type = c->m->types[t];
    if (type.kind == TY_VECTOR && type_info(c, type.elem).bits == 1) {
        // (A byte for each element, or all of a mask's lanes, as such a vector is in the frame.)
        const u32 share = is_mask(ti) ? 16 / ti.bits : 1;
        const Const k = op_kind(o) == OPK_CONST ? c->m->consts[op_payload(o)] : Const{};
        for (u64 i = 0; k.kind == CK_AGG && i < type.count; i++) {
            i64 v = 0;
            if (const_int(c, c->m->const_elems[static_cast<u32>(k.bits + i)], type.elem, &v) && (v & 1)) memset(bytes + i * share, is_mask(ti) ? 0xFF : 1, share);
        }
    } else {
        write_const(c, bytes, 0, o, t, &relocs, late);
    }
    return pool_add(c, bytes, size, size >= 16 ? 16 : size >= 8 ? 8 : size >= 4 ? 4 : 1, relocs.data, relocs.count);
}

}  // namespace

Mem const_mem(FnCg* c, Operand o, TypeId t) {
    Temp temp = temp_begin(c->scratch);
    Array<LateAddress> late = {};
    late.init(c->scratch);
    Mem m = pool_mem(pool_const(c, o, t, &late));
    if (!late.count) {
        temp_end(temp);
        return m;
    }
    // (The code written below may grow arrays of this arena, so what is in it now stays.)
    const u32 size = max_of<u32>(type_info(c, t).cell, 1);
    Mem to = frame_mem(c, temp_slot(c, size));
    copy_mem(c, to, m, size);
    for (u32 i = 0; i < late.count; i++) {
        if (op_kind(late[i].o) == OPK_GLOBAL) {
            load_symbol(c, SCRATCH, op_payload(late[i].o), 0);
        } else {
            load_address_const(c, SCRATCH, c->m->addrs[static_cast<u32>(c->m->consts[op_payload(late[i].o)].bits)]);
        }
        mov_mr(&c->a, 8, mem_plus(to, static_cast<i32>(late[i].at)), SCRATCH);
    }
    return to;
}

u32 pool_bytes(FnCg* c, const void* bytes, u32 size, u32 align) { return pool_add(c, static_cast<const u8*>(bytes), size, align, nullptr, 0); }

u32 pool_splat(FnCg* c, u64 bits) {
    const u64 twice[2] = {bits, bits};
    return pool_bytes(c, twice, 16, 16);
}

u32 pool_operand(FnCg* c, Operand o, TypeId t) {
    Temp temp = temp_begin(c->scratch);
    Array<LateAddress> late = {};
    late.init(c->scratch);
    u32 id = pool_const(c, o, t, &late);
    if (late.count) cg_fail(c, "an address that code works out, in a constant of the pool");
    temp_end(temp);
    return id;
}

// ---- operands in memory ---------------------------------------------------------------------------

namespace {

// `m` moved by `disp`, and by an index: in a register of its own when the parts do not go together.
Mem address_add(FnCg* c, Mem m, i32 disp, Reg index, u8 scale) {
    i64 sum = i64{m.disp} + disp;
    if (sum != static_cast<i32>(sum)) {
        Reg r = take_g(c);
        lea(&c->a, r, m);
        m = mem_base(r, disp);
    } else {
        m.disp = static_cast<i32>(sum);
    }
    if (index == NO_REG) return m;
    if (m.kind == MEM_BASE && m.index == NO_REG) {
        m.index = index;
        m.scale = scale;
        return m;
    }
    // (A register this instruction took for the address so far is done with once it is read.)
    Reg r = m.base != NO_REG && (c->taken & reg_bit(m.base)) && !c->owner[m.base] ? m.base : take_g(c);
    lea(&c->a, r, m);
    return mem_index(r, index, scale, 0);
}

}  // namespace

Mem use_address(FnCg* c, Operand o) {
    if (is_value(o)) {
        Value* v = value_of(c, o);
        if (v->flags & (VF_LAZY | VF_FOLDED)) {
            if (!v->var) return frame_mem(c, v->slot);
            const Fold fold = c->folds[v->var];
            Mem m = use_address(c, fold.base);
            Reg index = fold.index ? use_reg(c, fold.index, T_I64) : NO_REG;
            return address_add(c, m, fold.disp, index, fold.scale);
        }
        return mem_base(use_reg(c, o, T_PTR), 0);
    }
    auto in_thread = [&](u32 symbol, i32 disp) {
        const Reg block = take_g(c);
        load_thread_block(c, block);
        return thread_mem(block, symbol, disp);
    };
    if (op_kind(o) == OPK_GLOBAL) {
        if (symbol_is_plain(c, op_payload(o))) return mem_ref(ref_make(REF_SYMBOL, op_payload(o)), 0);
        if (symbol_is_tls(c->m->symbols[op_payload(o)])) return in_thread(op_payload(o), 0);
    }
    if (op_kind(o) == OPK_CONST && c->m->consts[op_payload(o)].kind == CK_ADDR) {
        const ConstAddr& addr = c->m->addrs[static_cast<u32>(c->m->consts[op_payload(o)].bits)];
        if (addr.symbol && !addr.minus && !addr.block && symbol_is_plain(c, addr.symbol) && addr.addend == static_cast<i32>(addr.addend)) {
            return mem_ref(ref_make(REF_SYMBOL, addr.symbol), static_cast<i32>(addr.addend));
        }
        if (addr.symbol && !addr.minus && !addr.block && symbol_is_tls(c->m->symbols[addr.symbol]) && addr.addend == static_cast<i32>(addr.addend)) {
            return in_thread(addr.symbol, static_cast<i32>(addr.addend));
        }
    }
    return mem_base(use_reg(c, o, T_PTR), 0);
}

void consume_address(FnCg* c, Operand o) {
    if (!is_value(o)) return;
    Value* v = value_of(c, o);
    if (v->flags & VF_FOLDED) {
        if (v->uses) v->uses--;
        const Fold fold = c->folds[v->var];
        consume_address(c, fold.base);
        consume(c, fold.index);
        return;
    }
    consume(c, o);
}

Mem use_mem(FnCg* c, Operand o, TypeId t) {
    if (!is_value(o)) return const_mem(c, o, t);
    Value* v = value_of(c, o);
    if (v->cls != C_MEM) return use_any_mem(c, o, t);
    if (v->slot == NO_SLOT) {
        cg_fail(c, "a value that is used before it is made (instruction %u)", op_payload(o) - 1);
        return frame_mem(c, 0);
    }
    return frame_mem(c, v->slot);
}

Mem use_any_mem(FnCg* c, Operand o, TypeId t) {
    if (!is_value(o)) return const_mem(c, o, t);
    Value* v = value_of(c, o);
    if (v->cls == C_MEM || (v->flags & VF_IN_MEM && v->slot != NO_SLOT && home_reg(c, v) == NO_REG && (v->size < 16 || !is_loaded_unaligned(c, v->slot)))) return frame_mem(c, v->slot);
    Mem m = frame_mem(c, temp_slot(c, v->size));
    x_store(&c->a, v->size, m, use_reg(c, o, t));
    return m;
}

void copy_mem(FnCg* c, const Mem& to, const Mem& from, u32 size) {
    Asm* a = &c->a;
    u32 at = 0;
    if (size > 256 && is_one_register(to) && is_one_register(from)) {
        // SCRATCH counts up to zero, so that one addition moves both addresses and ends the loop.
        u32 whole = size & ~15u;
        mov_ri(a, SCRATCH, static_cast<u64>(-static_cast<i64>(whole)));
        u32 again = asm_label(a);
        asm_bind(a, again);
        i32 end = static_cast<i32>(whole);
        x_rm(a, X_MOVUPS, XSCRATCH, mem_index(from.base, SCRATCH, 0, from.disp + end));
        x_rm(a, X_MOVUPS_ST, XSCRATCH, mem_index(to.base, SCRATCH, 0, to.disp + end));
        alu_ri(a, ALU_ADD, 8, SCRATCH, 16);
        jcc_to(a, CC_NE, again);
        at = whole;
    }
    for (; size - at >= 16; at += 16) {
        x_rm(a, X_MOVUPS, XSCRATCH, mem_plus(from, static_cast<i32>(at)));
        x_rm(a, X_MOVUPS_ST, XSCRATCH, mem_plus(to, static_cast<i32>(at)));
    }
    for (u32 step = 8; step; step /= 2) {
        for (; size - at >= step; at += step) {
            mov_rm(a, step, SCRATCH, mem_plus(from, static_cast<i32>(at)));
            mov_mr(a, step, mem_plus(to, static_cast<i32>(at)), SCRATCH);
        }
    }
}

void zero_mem(FnCg* c, const Mem& to, u32 size) {
    Asm* a = &c->a;
    u32 at = 0;
    if (size >= 16) x_rr(a, X_XORPS, XSCRATCH, XSCRATCH);
    if (size > 256 && is_one_register(to)) {
        u32 whole = size & ~15u;
        mov_ri(a, SCRATCH, static_cast<u64>(-static_cast<i64>(whole)));
        u32 again = asm_label(a);
        asm_bind(a, again);
        x_rm(a, X_MOVUPS_ST, XSCRATCH, mem_index(to.base, SCRATCH, 0, to.disp + static_cast<i32>(whole)));
        alu_ri(a, ALU_ADD, 8, SCRATCH, 16);
        jcc_to(a, CC_NE, again);
        at = whole;
    }
    for (; size - at >= 16; at += 16) x_rm(a, X_MOVUPS_ST, XSCRATCH, mem_plus(to, static_cast<i32>(at)));
    for (u32 step = 8; step; step /= 2) {
        for (; size - at >= step; at += step) mov_mi(a, step, mem_plus(to, static_cast<i32>(at)), 0);
    }
}

// ---- loads and stores -----------------------------------------------------------------------------

void load_scalar(FnCg* c, Reg to, const Mem& m, TypeId t) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, t);
    if (ti.cls == C_XMM) {
        if (ti.kind == TY_HALF) {
            x_rm(a, X_MOVZX16, SCRATCH, m);
            x_rr(a, X_MOVD_TO_XMM, to, SCRATCH);
        } else if (is_mask(ti)) {
            load_mask(c, to, m, ti.bits);
        } else {
            x_load(a, ti.size, to, m);
        }
        return;
    }
    switch (ti.store) {
        case 1: x_rm(a, X_MOVZX8 & ~static_cast<Enc>(E_BRM), to, m); break;
        case 2: x_rm(a, X_MOVZX16, to, m); break;
        case 4: mov_rm(a, 4, to, m); break;
        case 8: mov_rm(a, 8, to, m); break;
        case 3:
            x_rm(a, X_MOVZX8, SCRATCH, mem_plus(m, 2));
            x_rm(a, X_MOVZX16, to, m);
            shift_ri(a, SH_SHL, 4, SCRATCH, 16);
            alu_rr(a, ALU_OR, 4, to, SCRATCH);
            break;
        default: {
            // 5, 6 or 7 bytes: the first four, and the last four of them moved up over the first ones.
            u32 over = ti.store - 4;
            mov_rm(a, 4, SCRATCH, mem_plus(m, static_cast<i32>(over)));
            mov_rm(a, 4, to, m);
            shift_ri(a, SH_SHL, 8, SCRATCH, static_cast<u8>(8 * over));
            alu_rr(a, ALU_OR, 8, to, SCRATCH);
            break;
        }
    }
}

void store_scalar(FnCg* c, const Mem& m, Reg from, TypeId t) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, t);
    if (ti.cls == C_XMM) {
        if (ti.kind == TY_HALF) {
            x_rr(a, X_MOVD_FROM_XMM, from, SCRATCH);
            mov_mr(a, 2, m, SCRATCH);
        } else if (is_mask(ti)) {
            store_mask(c, m, from, ti.bits);
        } else {
            x_store(a, ti.size, m, from);
        }
        return;
    }
    if (ti.bits & 7) {
        // (What is above the value's width in its last byte is zero in memory.)
        extend_reg(c, SCRATCH, from, ti.bits, false, ti.size);
        from = SCRATCH;
    }
    if (ti.store == 1 || ti.store == 2 || ti.store == 4 || ti.store == 8) {
        mov_mr(a, ti.store, m, from);
        return;
    }
    if (from != SCRATCH) mov_rr(a, ti.size, SCRATCH, from);
    u32 at = 0;
    for (u32 step = 4; step; step /= 2) {
        if (!(ti.store & step)) continue;
        mov_mr(a, step, mem_plus(m, static_cast<i32>(at)), SCRATCH);
        at += step;
        if (at < ti.store) shift_ri(a, SH_SHR, ti.size, SCRATCH, static_cast<u8>(8 * step));
    }
}

void break_aliases(FnCg* c, u32 var) {
    for (u32 i : c->aliases) {
        Value* v = &c->values[i];
        if (!(v->flags & VF_ALIAS) || v->var != var || v->uses == 0) continue;
        Reg r = take_reg(c, v->cls);
        if (v->cls == C_XMM) x_rr(&c->a, X_MOVAPS, r, c->vars[var].reg);
        else mov_rr(&c->a, v->size, r, c->vars[var].reg);
        c->taken &= ~reg_bit(r);
        v->flags = static_cast<u8>(v->flags & ~VF_ALIAS);
        v->var = 0;
        v->reg = r;
        c->owner[r] = i + 1;
    }
}

namespace {

// The variable an address operand is, when it is an alloca that became one; else 0.
u32 promoted(FnCg* c, Operand address) {
    if (!is_value(address)) return 0;
    const Value& v = *value_of(c, address);
    return c->insts[op_payload(address) - 1].op == OP_ALLOCA && v.var && c->vars[v.var].is_alloca ? v.var : 0;
}

// `m` relative to gs or fs, when the instruction's address is.
Mem segment_of(Mem m, u16 flags) {
    if (flags & (MEM_GS | MEM_FS)) m.segment = flags & MEM_GS ? 0x65 : 0x64;
    return m;
}

Mem data_address(FnCg* c, Operand o, u16 flags) {
    i32 at = 0;  // (in the thread's block: always one of the first bytes)
    const bool fixed = (flags & (MEM_GS | MEM_FS)) && !is_value(o) && const_i32(c, o, T_PTR, &at);
    Mem m = fixed ? mem_base(NO_REG, at) : use_address(c, o);
    if (flags & (MEM_GS | MEM_FS)) {
        if (m.kind != MEM_BASE) {
            Reg r = take_g(c);
            lea(&c->a, r, m);
            m = mem_base(r, 0);
        }
        m = segment_of(m, flags);
    }
    return m;
}

}  // namespace

bool is_packed_vector(FnCg* c, TypeId t) {
    if (!is_vector(c, t) || type_info(c, t).cls != C_MEM) return false;
    const VecInfo v = vec_info(c, t);
    return v.kind == TY_INT && v.bits % 8;
}

void check_whole_bytes(FnCg* c, TypeId t) {
    if (!is_vector(c, t)) return;
    const VecInfo v = vec_info(c, t);
    const bool fits = v.bits == 1 || ((v.count * v.bits <= 64 || 64 % v.bits == 0) && std::has_single_bit(v.stride) && v.stride <= 8);
    if (v.kind == TY_INT && v.bits % 8 && !fits) cg_fail(c, "a vector of i%u read as its bits, or in memory", v.bits);
}

void gen_load(FnCg* c, u32 i, const Inst& inst) {
    Value* v = &c->values[i];
    if (u32 n = promoted(c, inst.a)) {
        const Var var = c->vars[n];
        if (var.reg == NO_REG) {
            Reg to = def_reg(c, i);
            x_load(&c->a, var.size, to, frame_mem(c, var.slot));
            def_done(c, i);
        } else if (v->flags & VF_CROSS) {
            Reg to = def_reg(c, i);
            if (var.cls == C_XMM) x_rr(&c->a, X_MOVAPS, to, var.reg);
            else mov_rr(&c->a, var.size, to, var.reg);
            def_done(c, i);
        } else {
            v->flags |= VF_ALIAS;
            v->var = n;
            c->aliases.push(i);
        }
        consume(c, inst.a);
        return;
    }
    check_whole_bytes(c, inst.type);
    if (is_packed_vector(c, inst.type)) {
        gen_packed_vector_load(c, i, inst);
        return;
    }
    Mem m = data_address(c, inst.a, inst.flags);
    if (v->cls == C_MEM) {
        copy_mem(c, def_mem(c, i), m, type_info(c, inst.type).store);
        consume_address(c, inst.a);
        return;
    }
    consume_address(c, inst.a);
    // (The address's own register will do for what is read through it, once nothing else needs it.)
    Reg to = def_reg(c, i, m.kind == MEM_BASE && m.index == NO_REG ? m.base : NO_REG);
    if (inst.flags & LOAD_SIGNED) {
        x_rm(&c->a, inst.type == T_I32 ? X_MOVSXD : x_size(inst.type == T_I8 ? X_MOVSX8 : X_MOVSX16, 8), to, m);
        def_done(c, i);
        return;
    }
    load_scalar(c, to, m, inst.type);
    def_done(c, i, v->cls == C_GPR ? VF_ZX : u8{0});
}

bool is_deferred(FnCg* c, Operand o, u8 op) { return is_value(o) && (value_of(c, o)->flags & VF_DEFERRED) && c->insts[op_payload(o) - 1].op == op; }
bool is_memory(FnCg* c, Operand o) { return is_deferred(c, o, OP_LOAD); }

Mem use_loaded(FnCg* c, Operand o) {
    const Inst& load = c->insts[op_payload(o) - 1];
    return data_address(c, load.a, load.flags);
}

namespace {

// "x += y" and the like, in memory.
void gen_update(FnCg* c, const Inst& store, const Inst& made) {
    const Alu op = made.op == OP_ADD ? ALU_ADD : made.op == OP_SUB ? ALU_SUB : made.op == OP_AND ? ALU_AND : made.op == OP_OR ? ALU_OR : ALU_XOR;
    const bool second = is_memory(c, made.b);
    const Operand loaded = second ? made.b : made.a, by = second ? made.a : made.b;
    const u32 size = type_info(c, store.type).store;
    const Mem m = data_address(c, store.b, store.flags);
    i32 imm = 0;
    if (!const_i32(c, by, store.type, &imm)) alu_mr(&c->a, op, size, m, use_reg(c, by, store.type));
    else if (op == ALU_XOR && imm == -1) unary_m(&c->a, UN_NOT, size, m);
    else alu_short_mi(&c->a, op, size, m, imm);
    // (The jump asks if that leaves zero.)
    if (value_of(c, store.a)->uses == 2) {
        const u32 asked = op_payload(terminator(c, c->block).a);
        c->asked = asked;
        c->asked_at = asm_at(&c->a);
        c->asked_if = c->insts[asked - 1].sub == P_EQ ? CC_E : CC_NE;
    }
    value_of(c, store.a)->uses = 0;
    consume(c, loaded);
    consume(c, by);
    consume_address(c, store.b);
}

}  // namespace

void store_part(FnCg* c, const Inst& store) {
    VectorPart part = {};
    part_of_vector(c, c->insts[op_payload(store.a) - 1], &part);
    const u32 size = type_info(c, store.type).store;
    const Mem m = data_address(c, store.b, store.flags);
    Reg from = use_reg(c, part.vector, part.type);
    bool high = size == 8;
    for (u32 k = 0; k < 8; k++) high &= part.bytes[k] == 0xFF || part.bytes[k] == k + 8;
    if (!part.low && !high) {
        const Reg own = take_x(c);
        shuffle_bytes(c, own, from, from, part.bytes, false, false);
        from = own;
    }
    if (!part.low && high) x_rm(&c->a, X_MOVHPS_ST, from, m);
    else x_store(&c->a, size, m, from);
    consume(c, store.a);
    consume_address(c, store.b);
}

void gen_store(FnCg* c, u32 i, const Inst& inst) {
    (void)i;
    if (inst.sub) return;
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    if (u32 n = promoted(c, inst.b)) {
        const Var var = c->vars[n];
        if (is_undef(c, inst.a)) return;
        if (var.reg == NO_REG) {
            x_store(a, var.size, frame_mem(c, var.slot), use_last(c, inst.a, inst.type));
            return;
        }
        if (is_value(inst.a)) {
            Reg from = use_last(c, inst.a, inst.type);
            if (from == var.reg) return;  // (x = x)
            break_aliases(c, n);
            if (var.cls == C_XMM) x_rr(a, X_MOVAPS, var.reg, from);
            else mov_rr(a, var.size, var.reg, from);
        } else {
            break_aliases(c, n);
            load_to(c, var.reg, inst.a, inst.type);
        }
        return;
    }
    if (is_undef(c, inst.a) && !(inst.flags & MEM_VOLATILE)) {
        consume_address(c, inst.b);
        return;
    }
    if (is_deferred(c, inst.a, OP_SHUFFLEVECTOR)) return store_part(c, inst);
    if (is_value(inst.a) && (value_of(c, inst.a)->flags & VF_DEFERRED)) return gen_update(c, inst, c->insts[op_payload(inst.a) - 1]);
    check_whole_bytes(c, inst.type);
    if (is_packed_vector(c, inst.type)) {
        gen_packed_vector_store(c, inst);
        return;
    }
    Mem m = data_address(c, inst.b, inst.flags);
    bool sequential = ((inst.flags & MEM_ORDER) >> MEM_ORDER_SHIFT) == AO_SEQ_CST;
    if (ti.cls == C_MEM) {
        copy_mem(c, m, use_mem(c, inst.a, inst.type), ti.store);
        if (ti.kind == TY_INT && (ti.bits & 7)) alu_mi(a, ALU_AND, 1, mem_plus(m, static_cast<i32>(ti.store - 1)), static_cast<i32>((1u << (ti.bits & 7)) - 1));
        consume(c, inst.a);
        consume_address(c, inst.b);
        return;
    }
    i32 imm = 0;
    if (!sequential && ti.cls == C_GPR && (ti.store == 1 || ti.store == 2 || ti.store == 4 || ti.store == 8) && (ti.bits < 32 || !(ti.bits & 7)) && const_i32(c, inst.a, inst.type, &imm)) {
        if (ti.bits & 7) imm &= static_cast<i32>((1u << ti.bits) - 1);
        mov_mi(a, ti.store, m, imm);
        consume_address(c, inst.b);
        return;
    }
    if (ti.cls == C_XMM && ti.size <= 8 && op_kind(inst.a) == OPK_CONST) {
        const Const k = c->m->consts[op_payload(inst.a)];
        if (k.kind == CK_FP || k.kind == CK_ZERO) {
            u64 bits = k.kind == CK_FP ? k.bits : 0;
            i64 wide = static_cast<i64>(bits);
            if (ti.store < 8 || wide == static_cast<i32>(wide)) {
                mov_mi(a, ti.store, m, static_cast<i32>(bits));
            } else {
                mov_ri(a, SCRATCH, bits);
                mov_mr(a, 8, m, SCRATCH);
            }
            consume_address(c, inst.b);
            return;
        }
    }
    Reg from = use_reg(c, inst.a, inst.type);
    if (sequential) {
        // (An exchange: a store that nothing after it can pass.)
        if (ti.cls != C_GPR || (ti.store != 1 && ti.store != 2 && ti.store != 4 && ti.store != 8)) {
            store_scalar(c, m, from, inst.type);
            static constexpr u8 mfence[] = {0x0F, 0xAE, 0xF0};
            x_bytes(a, mfence, 3);
        } else {
            if (ti.bits & 7) extend_reg(c, SCRATCH, from, ti.bits, false, ti.size);
            else mov_rr(a, ti.size, SCRATCH, from);
            xchg_mr(a, ti.store, m, SCRATCH);
        }
    } else {
        store_scalar(c, m, from, inst.type);
    }
    consume(c, inst.a);
    consume_address(c, inst.b);
}

// ---- addresses ------------------------------------------------------------------------------------

void gen_alloca(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    if (c->values[i].var && c->vars[c->values[i].var].is_alloca) return;
    for (const Overaligned& o : c->overaligned) {
        if (o.inst != i) continue;
        Reg to = def_reg(c, i);
        lea(a, to, frame_mem(c, o.area + static_cast<i32>(o.align) - 1));
        alu_ri(a, ALU_AND, 8, to, -static_cast<i32>(o.align));
        def_done(c, i);
        return;
    }
    // A size only known now, or an alloca that may run more than once.
    if (c->part) return cg_fail(c, "an alloca of a size not known here, in an exception handler");
    u64 size = type_size(c->m, inst.type);
    u32 align = (inst.flags & MEM_ALIGN) ? 1u << ((inst.flags & MEM_ALIGN) - 1) : static_cast<u32>(type_align(c->m, inst.type));
    u32 more = align > 16 ? align : 16;  // rounded up to 16, with room to align in
    claim(c, R10);  // (__chkstk may change it)
    i64 n = 1;
    if (!inst.a || const_int(c, inst.a, inst.b, &n)) {
        claim(c, RAX);
        mov_ri(a, RAX, align_up(size * static_cast<u64>(n), 16) + (align > 16 ? align : 0));
    } else {
        load_fixed(c, RAX, inst.a, inst.b);
        consume(c, inst.a);
        extend_reg(c, RAX, RAX, type_info(c, inst.b).bits, false, 8);
        if (size == static_cast<u64>(static_cast<i32>(size))) {
            if (size != 1) imul_rri(a, 8, RAX, RAX, static_cast<i32>(size));
        } else {
            mov_ri(a, SCRATCH, size);
            x_rr(a, X_IMUL | E_W, RAX, SCRATCH);
        }
        alu_ri(a, ALU_ADD, 8, RAX, static_cast<i32>(align > 16 ? more + 15 : 15));
        alu_ri(a, ALU_AND, 8, RAX, -16);
    }
    call_ref(a, extern_ref(c, str_lit("__chkstk")));
    alu_rr(a, ALU_SUB, 8, RSP, RAX);
    Reg to = def_reg(c, i, RAX);
    lea(a, to, mem_base(RSP, static_cast<i32>(c->outgoing + (align > 16 ? align - 1 : 0))));
    if (align > 16) alu_ri(a, ALU_AND, 8, to, -static_cast<i32>(align));
    def_done(c, i);
}

void gen_ptradd(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    i64 by = 0;
    if (const_int(c, inst.b, inst.type, &by) && by == static_cast<i32>(by)) {
        Mem m = use_address(c, inst.a);
        consume_address(c, inst.a);
        Reg to = def_reg(c, i, m.kind == MEM_BASE && m.index == NO_REG ? m.base : NO_REG);
        if (is_one_register(m) && m.disp == 0) {
            if (by == 0) { if (to != m.base) mov_rr(a, 8, to, m.base); }
            else if (to == m.base) alu_short_ri(a, ALU_ADD, 8, to, static_cast<i32>(by));
            else lea(a, to, mem_base(m.base, static_cast<i32>(by)));
        } else if (i64{m.disp} + by == static_cast<i32>(m.disp + by)) {
            lea(a, to, mem_plus(m, static_cast<i32>(by)));
        } else {
            lea(a, to, m);
            alu_short_ri(a, ALU_ADD, 8, to, static_cast<i32>(by));
        }
        def_done(c, i);
        return;
    }
    Reg base = use_reg(c, inst.a, T_PTR);
    Reg index = type_info(c, inst.type).bits == 64 ? use_reg(c, inst.b, inst.type) : NO_REG;
    if (index == NO_REG) {
        Reg narrow = use_reg(c, inst.b, inst.type);
        index = take_g(c);
        extend_reg(c, index, narrow, type_info(c, inst.type).bits, true, 8);
    }
    consume(c, inst.a);
    consume(c, inst.b);
    Reg to = def_reg(c, i, base);
    lea(a, to, mem_index(base, index, 0, 0));
    def_done(c, i);
}

void gen_gep(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.a;
    if (c->values[i].cls != C_GPR || is_vector(c, x[1])) {
        cg_fail(c, "a getelementptr of vectors");
        return;
    }
    // The address so far is `sum` + `index` << `scale` + `disp`. The last step puts it together, in the
    // register the result is wanted in. `sum` is the base itself until something is added to it.
    Reg sum = use_reg(c, x[0], T_PTR), index = NO_REG, own = NO_REG;
    u8 scale = 0;
    auto add_up = [&](Reg r, u8 by) {
        if (own == NO_REG) own = take_g(c);
        lea(a, own, mem_index(sum, r, by, 0));
        sum = own;
    };
    i64 disp = 0;
    TypeId t = inst.type;
    for (u32 k = 0; k < inst.b; k++) {
        TypeId index_type = x[1 + 2 * k];
        Operand o = x[2 + 2 * k];
        i64 v = 0;
        bool constant = const_int(c, o, index_type, &v);
        if (k > 0 && c->m->types[t].kind == TY_STRUCT) {
            disp += static_cast<i64>(type_member_offset(c->m, t, static_cast<u64>(v)));
            t = type_member(c->m, t, static_cast<u64>(v));
            continue;
        }
        if (k > 0) {
            const bool vector = c->m->types[t].kind == TY_VECTOR;
            t = c->m->types[t].elem;
            // (A vector's numbers are next to each other in memory, bit by bit.)
            if (vector && type_info(c, t).bits % 8) cg_fail(c, "a getelementptr into a vector of numbers that are not whole bytes");
        }
        u64 step = type_size(c->m, t);
        if (constant) {
            disp += v * static_cast<i64>(step);
            continue;
        }
        Reg r = use_reg(c, o, index_type);
        u32 bits = type_info(c, index_type).bits;
        if ((step == 1 || step == 2 || step == 4 || step == 8) && bits == 64) {
            if (index != NO_REG) add_up(index, scale);
            index = r;
            scale = static_cast<u8>(std::countr_zero(step));
            continue;
        }
        extend_reg(c, SCRATCH, r, min_of<u32>(bits, 64), true, 8);
        if (step == static_cast<u64>(static_cast<i32>(step))) {
            imul_rri(a, 8, SCRATCH, SCRATCH, static_cast<i32>(step));
        } else {
            Reg by = take_g(c);
            mov_ri(a, by, step);
            x_rr(a, X_IMUL | E_W, SCRATCH, by);
        }
        add_up(SCRATCH, 0);
    }
    if (disp != static_cast<i32>(disp)) {
        mov_ri(a, SCRATCH, static_cast<u64>(disp));
        add_up(SCRATCH, 0);
        disp = 0;
    }
    consume(c, x[0]);
    for (u32 k = 0; k < inst.b; k++) consume(c, x[2 + 2 * k]);
    Reg to = def_reg(c, i, sum);
    if (index != NO_REG) lea(a, to, mem_index(sum, index, scale, static_cast<i32>(disp)));
    else if (to == sum && disp) alu_short_ri(a, ALU_ADD, 8, to, static_cast<i32>(disp));
    else if (disp) lea(a, to, mem_base(sum, static_cast<i32>(disp)));
    else if (to != sum) mov_rr(a, 8, to, sum);
    def_done(c, i);
}

// ---- atomics --------------------------------------------------------------------------------------

namespace {

// On 128 bits: old in rdx:rax, new in rcx:rbx, as cmpxchg16b has them.
void gen_wide_atomicrmw(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    claim(c, RAX);
    claim(c, RCX);
    claim(c, RDX);
    Reg address = take_g(c);
    Mem m = use_address(c, inst.a);
    lea(a, address, m);
    m = segment_of(mem_base(address, 0), inst.flags);
    Mem with = use_mem(c, inst.b, inst.type), with_high = mem_plus(with, 8);
    mov_rr(a, 8, SCRATCH, RBX);  // (rbx may be some variable's)
    mov_rm(a, 8, RAX, m);
    mov_rm(a, 8, RDX, mem_plus(m, 8));
    u32 again = asm_label(a);
    asm_bind(a, again);
    if (inst.sub == RMW_XCHG) {
        mov_rm(a, 8, RBX, with);
        mov_rm(a, 8, RCX, with_high);
    } else {
        mov_rr(a, 8, RBX, RAX);
        mov_rr(a, 8, RCX, RDX);
        switch (inst.sub) {
            case RMW_ADD: alu_rm(a, ALU_ADD, 8, RBX, with); alu_rm(a, ALU_ADC, 8, RCX, with_high); break;
            case RMW_SUB: alu_rm(a, ALU_SUB, 8, RBX, with); alu_rm(a, ALU_SBB, 8, RCX, with_high); break;
            case RMW_OR: alu_rm(a, ALU_OR, 8, RBX, with); alu_rm(a, ALU_OR, 8, RCX, with_high); break;
            case RMW_XOR: alu_rm(a, ALU_XOR, 8, RBX, with); alu_rm(a, ALU_XOR, 8, RCX, with_high); break;
            case RMW_AND: case RMW_NAND:
                alu_rm(a, ALU_AND, 8, RBX, with);
                alu_rm(a, ALU_AND, 8, RCX, with_high);
                if (inst.sub == RMW_AND) break;
                unary_r(a, UN_NOT, 8, RBX);
                unary_r(a, UN_NOT, 8, RCX);
                break;
            default: {
                // The flags of old - with, whose high half is then put back.
                alu_rm(a, ALU_CMP, 8, RBX, with);
                alu_rm(a, ALU_SBB, 8, RCX, with_high);
                mov_rr(a, 8, RCX, RDX);
                Cond take = inst.sub == RMW_MAX ? CC_L : inst.sub == RMW_MIN ? CC_GE : inst.sub == RMW_UMAX ? CC_B : CC_AE;
                x_rm(a, x_size(X_CMOV + u32{take}, 8), RBX, with);
                x_rm(a, x_size(X_CMOV + u32{take}, 8), RCX, with_high);
                break;
            }
        }
    }
    lock_cmpxchg16b(a, m);
    jcc_to(a, CC_NE, again);
    mov_rr(a, 8, RBX, SCRATCH);
    Mem to = def_mem(c, i);
    mov_mr(a, 8, to, RAX);
    mov_mr(a, 8, mem_plus(to, 8), RDX);
    consume_address(c, inst.a);
    consume(c, inst.b);
}

// An operation on floating point that may be a call: everything is in the frame around it.
void gen_calling_atomicrmw(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    u32 op = inst.sub == RMW_FADD ? u32{OP_FADD} : inst.sub == RMW_FSUB ? u32{OP_FSUB} : inst.sub == RMW_FMAX ? u32{LN_MAXNUM} : u32{LN_MINNUM};
    Reg pointer = take_g(c);
    lea(a, pointer, use_address(c, inst.a));
    Mem address = frame_mem(c, temp_slot(c, 8)), old = frame_mem(c, temp_slot(c, 8));
    mov_mr(a, 8, address, pointer);
    Mem with = use_any_mem(c, inst.b, inst.type);
    consume_address(c, inst.a);
    consume(c, inst.b);
    spill_volatile(c);
    u32 again = asm_label(a);
    asm_bind(a, again);
    mov_rm(a, 8, RAX, address);
    mov_rm(a, ti.store, RAX, segment_of(mem_base(RAX, 0), inst.flags));
    mov_mr(a, ti.store, old, RAX);
    load_scalar(c, XMM0, old, inst.type);
    x_load(a, ti.size, XMM1, with);
    lane_fp(c, op, 0, ti.kind);
    x_rr(a, ti.size == 8 ? X_MOVD_FROM_XMM | E_W : X_MOVD_FROM_XMM, XMM0, RCX);
    mov_rm(a, 8, RDX, address);
    mov_rm(a, ti.store, RAX, old);
    lock_cmpxchg(a, ti.store, segment_of(mem_base(RDX, 0), inst.flags), RCX);
    jcc_to(a, CC_NE, again);
    c->locked = c->taken = 0;
    Reg to = def_reg(c, i);
    load_scalar(c, to, old, inst.type);
    def_done(c, i);
}

}  // namespace

void gen_atomic_update(FnCg* c, const Inst& inst) {
    const Alu op = inst.sub == RMW_ADD ? ALU_ADD : inst.sub == RMW_SUB ? ALU_SUB : inst.sub == RMW_AND ? ALU_AND : inst.sub == RMW_OR ? ALU_OR : ALU_XOR;
    const u32 size = type_info(c, inst.type).store;
    const Mem m = data_address(c, inst.a, inst.flags);
    i32 imm = 0;
    if (const_i32(c, inst.b, inst.type, &imm)) lock_alu_mi(&c->a, op, size, m, imm);
    else lock_alu_mr(&c->a, op, size, m, use_reg(c, inst.b, inst.type));
    consume_address(c, inst.a);
    consume(c, inst.b);
}

void gen_atomicrmw(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, inst.type);
    bool fp = ti.cls == C_XMM;
    u32 size = ti.store;
    if (ti.cls == C_MEM && ti.kind == TY_INT && ti.store == 16) return gen_wide_atomicrmw(c, i, inst);
    if (ti.cls == C_XMM && ti.size <= 8 && inst.sub != RMW_XCHG && (ti.kind == TY_HALF || inst.sub == RMW_FMAX || inst.sub == RMW_FMIN)) return gen_calling_atomicrmw(c, i, inst);
    if (ti.cls == C_MEM || ti.size == 16 || (size != 1 && size != 2 && size != 4 && size != 8)) {
        cg_fail(c, "atomicrmw on this type");
        return;
    }
    const bool plain = inst.sub == RMW_ADD || inst.sub == RMW_SUB || inst.sub == RMW_AND || inst.sub == RMW_OR || inst.sub == RMW_XOR;
    if (plain && !c->values[i].uses && !(c->values[i].flags & VF_CROSS)) {
        // What was there is not asked for.
        return gen_atomic_update(c, inst);
    }
    if (inst.sub == RMW_XCHG || inst.sub == RMW_ADD || inst.sub == RMW_SUB) {
        Mem m = data_address(c, inst.a, inst.flags);
        Reg r = take_g(c);
        i64 by = 0;
        const bool less = inst.sub == RMW_SUB, known = less && const_int(c, inst.b, inst.type, &by);
        if (fp) x_rr(a, size == 8 ? X_MOVD_FROM_XMM | E_W : X_MOVD_FROM_XMM, use_reg(c, inst.b, inst.type), r);
        else if (known) mov_ri(a, r, ti.size == 8 ? 0 - static_cast<u64>(by) : static_cast<u32>(0 - static_cast<u64>(by)));
        else load_to(c, r, inst.b, inst.type);
        if (less && !known) unary_r(a, UN_NEG, ti.size, r);
        if (inst.sub == RMW_XCHG) xchg_mr(a, size, m, r);
        else lock_xadd(a, size, m, r);
        consume_address(c, inst.a);
        consume(c, inst.b);
        if (fp) {
            Reg to = def_reg(c, i);
            x_rr(a, size == 8 ? X_MOVD_TO_XMM | E_W : X_MOVD_TO_XMM, to, r);
            def_done(c, i);
        } else {
            def_from(c, i, r);
        }
        return;
    }
    // Read, change, and write if nobody else has written in between; else again.
    claim(c, RAX);
    Mem m = data_address(c, inst.a, inst.flags);
    Reg with = use_reg(c, inst.b, inst.type), next = take_g(c);
    bool wide = size >= 4;
    bool sign = inst.sub == RMW_MAX || inst.sub == RMW_MIN;
    bool ordered = sign || inst.sub == RMW_UMAX || inst.sub == RMW_UMIN;
    if (ordered && !wide) {
        Reg extended = take_g(c);
        extend_reg(c, extended, with, 8 * size, sign, 4);
        with = extended;
    }
    u32 again = asm_label(a);
    mov_rm(a, size, RAX, m);
    asm_bind(a, again);
    if (fp) {
        Enc scalar = size == 8 ? E_F2 : E_F3;
        x_rr(a, size == 8 ? X_MOVD_TO_XMM | E_W : X_MOVD_TO_XMM, XSCRATCH, RAX);
        x_rr(a, (inst.sub == RMW_FADD ? X_ADDPS : X_SUBPS) | scalar, XSCRATCH, with);
        x_rr(a, size == 8 ? X_MOVD_FROM_XMM | E_W : X_MOVD_FROM_XMM, XSCRATCH, next);
    } else if (ordered) {
        if (wide) mov_rr(a, size, next, RAX);
        else extend_reg(c, next, RAX, 8 * size, sign, 4);
        alu_rr(a, ALU_CMP, wide ? size : 4, next, with);
        Cond keep_with = inst.sub == RMW_MAX ? CC_L : inst.sub == RMW_MIN ? CC_G : inst.sub == RMW_UMAX ? CC_B : CC_A;
        cmov_rr(a, keep_with, ti.size, next, with);
    } else {
        mov_rr(a, ti.size, next, RAX);
        alu_rr(a, inst.sub == RMW_OR ? ALU_OR : inst.sub == RMW_XOR ? ALU_XOR : ALU_AND, ti.size, next, with);
        if (inst.sub == RMW_NAND) unary_r(a, UN_NOT, ti.size, next);
    }
    lock_cmpxchg(a, size, m, next);
    jcc_to(a, CC_NE, again);
    consume_address(c, inst.a);
    consume(c, inst.b);
    if (fp) {
        Reg to = def_reg(c, i);
        x_rr(a, size == 8 ? X_MOVD_TO_XMM | E_W : X_MOVD_TO_XMM, to, RAX);
        def_done(c, i);
    } else {
        def_from(c, i, RAX);
    }
}

namespace {

// How many instructions after a cmpxchg take what it gives apart, when nothing else uses it. It then never is in memory.
u32 takers_of(const FnCg* c, u32 i) {
    const Value& v = c->values[i];
    const Block& b = c->blocks[c->block];
    if (v.flags & VF_CROSS) return 0;
    u32 uses = 0, count = 0;
    while (uses < v.uses && i + count + 1 < b.first_inst + b.inst_count) {
        const Inst& next = c->insts[i + count + 1];
        if (next.op != OP_EXTRACTVALUE || next.a != op_value(i + 1) || c->extra[next.b + 1] != 1) return 0;
        count++;
        uses += !(c->values[i + count].flags & VF_DEAD);
    }
    return uses == v.uses ? count : 0;
}

// Which of the `after` instructions that take apart what cmpxchg `i` gives is whether it was done, if only the jump asks that
// which comes next, with nothing between them that would change the flags; or 0.
u32 asked_by_jump(const FnCg* c, u32 i, u32 after) {
    const Block& b = c->blocks[c->block];
    const u32 end = b.first_inst + b.inst_count - 1;
    const Inst& jump = c->insts[end];
    if (jump.op != OP_CONDBR || jump.b == jump.type || !is_value(jump.a)) return 0;
    const u32 asked = op_payload(jump.a) - 1;
    if (asked <= i || asked > i + after || c->extra[c->insts[asked].b + 2] != 1 || c->values[asked].uses != 1 || (c->values[asked].flags & VF_CROSS)) return 0;
    for (u32 j = i + 1; j < end; j++) {
        const bool takes = j <= i + after;
        if (takes && j != asked && !(c->values[j].flags & VF_DEAD) && c->extra[c->insts[j].b + 2] == 1) return 0;
        if (!takes && !(c->values[j].flags & (VF_DEAD | VF_LAZY | VF_FOLDED))) return 0;
    }
    return asked;
}

}  // namespace

void gen_cmpxchg(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    const u32* x = c->extra + inst.a;
    const TyInfo ti = type_info(c, inst.type);
    TypeId result = x[3];
    i32 flag_at = static_cast<i32>(type_member_offset(c->m, result, 1));
    if (ti.cls == C_MEM && ti.cell == 16 && ti.kind == TY_INT) {
        claim(c, RAX);
        claim(c, RDX);
        claim(c, RCX);
        Reg address = take_g(c);
        lea(a, address, use_address(c, x[0]));
        Mem expected = use_mem(c, x[1], inst.type), next = use_mem(c, x[2], inst.type);
        mov_rm(a, 8, RAX, expected);
        mov_rm(a, 8, RDX, mem_plus(expected, 8));
        mov_rm(a, 8, RCX, mem_plus(next, 8));
        mov_rr(a, 8, SCRATCH, RBX);  // (rbx may be some variable's)
        mov_rm(a, 8, RBX, next);
        lock_cmpxchg16b(a, segment_of(mem_base(address, 0), inst.flags));
        mov_rr(a, 8, RBX, SCRATCH);
        Mem to = def_mem(c, i);
        x_rm(a, E_0F | 0x94, 0, mem_plus(to, flag_at));
        mov_mr(a, 8, to, RAX);
        mov_mr(a, 8, mem_plus(to, 8), RDX);
        for (u32 k = 0; k < 3; k++) k ? consume(c, x[k]) : consume_address(c, x[k]);
        return;
    }
    if (ti.cls != C_GPR || (ti.store != 1 && ti.store != 2 && ti.store != 4 && ti.store != 8)) {
        cg_fail(c, "cmpxchg on this type");
        return;
    }
    if (c->lent && (c->lent[c->at] & reg_bit(RAX))) {
        // (A variable has it that is what is expected, or comes to be only after this, or was in it before. In that last case what
        // is stored or the address may be in it now, having been made there by a call.)
        const Value* v = is_value(x[1]) ? value_of(c, x[1]) : nullptr;
        if (v && (home_reg(c, v) == RAX || (v->reg == RAX && v->uses == 1))) {
            c->taken |= reg_bit(RAX);
            c->locked |= reg_bit(RAX);
        } else {
            const bool there = v && v->reg == RAX;
            vacate(c, RAX);
            if (!there) load_to(c, RAX, x[1], inst.type);
        }
    } else {
        load_fixed(c, RAX, x[1], inst.type);
    }
    Mem m = data_address(c, x[0], inst.flags);
    Reg next = use_reg(c, x[2], inst.type);
    lock_cmpxchg(a, ti.store, m, next);
    if (const u32 after = takers_of(c, i)) {
        const u32 asked = asked_by_jump(c, i, after);
        if (!asked) setcc(a, CC_E, SCRATCH);
        consume_address(c, x[0]);
        consume(c, x[1]);
        consume(c, x[2]);
        for (u32 j = i + 1; j <= i + after; j++) {
            if (c->values[j].flags & VF_DEAD) continue;
            if (c->extra[c->insts[j].b + 2] == 0) {
                def_from(c, j, RAX);
                continue;
            }
            if (j == asked) {
                c->values[j].flags |= VF_DEFERRED;
                continue;
            }
            const Reg to = def_reg(c, j);
            x_rr(a, X_MOVZX8, to, SCRATCH);
            def_done(c, j, VF_ZX);
        }
        c->values[i].uses = 0;
        c->skip = after;
        return;
    }
    Mem to = def_mem(c, i);
    x_rm(a, E_0F | 0x94, 0, mem_plus(to, flag_at));  // sete
    mov_mr(a, ti.store, to, RAX);
    consume_address(c, x[0]);
    consume(c, x[1]);
    consume(c, x[2]);
}

// ---- the rest -------------------------------------------------------------------------------------

void gen_va_arg(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    Mem list = use_address(c, inst.a);
    Reg slot = take_g(c);
    mov_rm(a, 8, slot, list);
    alu_mi(a, ALU_ADD, 8, list, 8);
    consume_address(c, inst.a);
    const TyInfo ti = type_info(c, inst.type);
    if (ti.cls == C_MEM || ti.size == 16) mov_rm(a, 8, slot, mem_base(slot, 0));  // (passed by its address)
    if (ti.cls == C_MEM) {
        copy_mem(c, def_mem(c, i), mem_base(slot, 0), ti.cell);
        return;
    }
    Reg to = def_reg(c, i);
    load_scalar(c, to, mem_base(slot, 0), inst.type);
    def_done(c, i, ti.cls == C_GPR ? VF_ZX : u8{0});
}

namespace {

// Where the member that `indices` name is in an aggregate, and its type.
u64 member_at(FnCg* c, TypeId* t, const u32* indices, u32 n) {
    u64 at = 0;
    for (u32 k = 0; k < n; k++) {
        at += type_member_offset(c->m, *t, indices[k]);
        *t = type_member(c->m, *t, indices[k]);
    }
    return at;
}

}  // namespace

void gen_extractvalue(FnCg* c, u32 i, const Inst& inst) {
    const u32* x = c->extra + inst.b;
    TypeId t = x[0];
    Mem from = use_mem(c, inst.a, t);
    from = mem_plus(from, static_cast<i32>(member_at(c, &t, x + 2, x[1])));
    if (c->values[i].cls == C_MEM) {
        copy_mem(c, def_mem(c, i), from, type_info(c, t).store);
        consume(c, inst.a);
        return;
    }
    Reg to = def_reg(c, i);
    load_scalar(c, to, from, t);
    def_done(c, i, c->values[i].cls == C_GPR ? VF_ZX : u8{0});
    consume(c, inst.a);
}

void gen_insertvalue(FnCg* c, u32 i, const Inst& inst) {
    const u32* x = c->extra + inst.a;
    TypeId t = inst.type;
    u32 at = static_cast<u32>(member_at(c, &t, x + 4, x[3]));
    Mem to = def_mem(c, i);
    if (!is_undef(c, x[0])) copy_mem(c, to, use_mem(c, x[0], inst.type), type_info(c, inst.type).cell);
    Mem member = mem_plus(to, static_cast<i32>(at));
    if (type_info(c, t).cls == C_MEM) copy_mem(c, member, use_mem(c, x[1], t), type_info(c, t).store);
    else store_scalar(c, member, use_reg(c, x[1], t), t);
    consume(c, x[0]);
    consume(c, x[1]);
}

}  // namespace uc::be
