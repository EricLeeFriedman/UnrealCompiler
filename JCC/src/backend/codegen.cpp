// The baseline code generator: one pass over each function that chooses instructions, assigns
// registers and writes bytes together.
//
// Before it, one analysis (cg_analyze.cpp) orders the blocks, counts the uses of every value, and
// gives a callee-saved register to the variables that matter most: the program's own locals that
// are only loaded and stored, and the values that more than one block uses. Such a variable has
// its register (or, when they run out, a place in the frame) for as long as it is live, so nothing
// has to agree at the ends of blocks: that is its home, everywhere.
//
// All other values live inside one block. They take the caller-saved registers as they come, move
// to a slot in the frame when those run out or a call would lose them, and are gone after their
// last use, which the use counts tell. A value with a home may be in such a register as well, as
// a copy; at the start of a block that is reached from elsewhere the copies are forgotten.
//
// Work is saved where it costs nothing to know that it can be:
//   - an address that is a constant distance from the frame or a symbol is never computed, and one
//     only used to load and store is part of those instructions;
//   - a load of a variable that has a register makes no code: the value is that register until the
//     variable is written, when whoever still needs the old value gets a copy first;
//   - a compare used by the branch or select after it leaves its answer in the flags.
//
// Loops get more care, as that is where the time goes:
//   - a value for which there is no caller-saved vector register takes a callee-saved one that no
//     variable was given, rather than memory;
//   - the floating-point and vector constants of an innermost loop are kept in registers
//     (cg_loop_const.cpp);
//   - what the phis at a loop's start get for the next round is written before the compare that ends
//     this one, when nothing after the loop wants the old values, so a round has one jump;
//   - an innermost loop starts at a multiple of 16 bytes, except in a function marked optnone.
//
// The frame. Offsets count up from the stack pointer after the prologue: the space for the
// arguments of calls, then slots as they are asked for, then the saved registers. So an offset is
// final when it is handed out although the size of the frame is only known at the end; the
// prologue is written last, in front of the body. A function that moves its stack pointer (an
// alloca of a size not known here) keeps its value after the prologue in rbp and counts from that.
#include "backend/cg.h"

#include <algorithm>
#include <bit>
#include <cstdarg>
#include <cstdio>

namespace uc::be {

namespace {
constexpr u32 TEMP_GPRS = reg_bit(RAX) | reg_bit(RCX) | reg_bit(RDX) | reg_bit(R8) | reg_bit(R9) | reg_bit(R10);
constexpr u32 LOOP_ALIGN = 16;  // (what functions are aligned to)
constexpr u32 TEMP_XMMS = reg_bit(XMM0) | reg_bit(XMM1) | reg_bit(XMM2) | reg_bit(XMM3) | reg_bit(XMM4);
constexpr u32 LENT = TEMP_GPRS | TEMP_XMMS;  // variables may have these too, in blocks where nothing needs them
}  // namespace

void cg_fail(FnCg* c, const char* format, ...) {
    if (c->failed) return;
    c->failed = true;
    va_list list;  // plain-data-ok: va_start fills it
    va_start(list, format);
    vsnprintf(c->error->message, sizeof(c->error->message), format, list);
    va_end(list);
}

// ---- types ----------------------------------------------------------------------------------------

const TyInfo& type_info_slow(FnCg* c, TypeId t) {
    if (t >= c->type_capacity) {
        u32 capacity = max_of<u32>(c->m->types.count, t + 1) + 256;
        TyInfo* grown = push_array_zero<TyInfo>(&c->cg->misc, capacity);
        if (c->type_capacity) memcpy(grown, c->types, u64{c->type_capacity} * sizeof(TyInfo));
        c->types = grown;
        c->type_capacity = capacity;
    }
    TyInfo ti = {};
    ti.ready = 1;
    const Type type = c->m->types[t];
    ti.kind = type.kind;
    switch (type.kind) {
        case TY_VOID: case TY_LABEL: case TY_TOKEN: case TY_METADATA: case TY_FUNCTION: break;
        case TY_INT:
            ti.bits = static_cast<u32>(type.count);
            ti.store = (ti.bits + 7) / 8;
            ti.cls = ti.bits <= 64 ? C_GPR : C_MEM;
            ti.size = ti.bits <= 32 ? 4 : 8;
            // (In whole words, which the operations on wide integers work in.)
            ti.cell = ti.bits <= 64 ? ti.size : (ti.bits + 63) / 64 * 8;
            break;
        case TY_PTR: ti = TyInfo{C_GPR, 8, TY_PTR, 1, 64, 8, 8}; break;
        case TY_FLOAT: ti = TyInfo{C_XMM, 4, TY_FLOAT, 1, 32, 4, 4}; break;
        case TY_DOUBLE: ti = TyInfo{C_XMM, 8, TY_DOUBLE, 1, 64, 8, 8}; break;
        case TY_HALF: ti = TyInfo{C_XMM, 4, TY_HALF, 1, 16, 2, 4}; break;
        case TY_VECTOR: {
            const TyInfo elem = type_info(c, type.elem);
            ti.store = static_cast<u32>(type_store_size(c->m, t));
            bool whole = elem.kind == TY_PTR || elem.kind == TY_FLOAT || elem.kind == TY_DOUBLE ||
                         (elem.kind == TY_INT && (elem.bits == 8 || elem.bits == 16 || elem.bits == 32 || elem.bits == 64));
            bool mask = elem.kind == TY_INT && elem.bits == 1 && (type.count == 2 || type.count == 4 || type.count == 8 || type.count == 16);
            if ((whole && ti.store == 16) || mask) {
                ti.cls = C_XMM;
                ti.size = 16;
                ti.cell = 16;
                if (mask) ti.bits = static_cast<u32>(type.count);
            } else {
                ti.cls = C_MEM;
                ti.cell = static_cast<u32>(align_up(type.count * max_of<u32>(elem.store, 1), 16));
            }
            break;
        }
        case TY_ARRAY: case TY_STRUCT: {
            u64 size = type_size(c->m, t);
            ti.cls = C_MEM;
            ti.store = static_cast<u32>(size);
            ti.cell = static_cast<u32>(align_up(max_of<u64>(size, 1), 8));
            if (size > 0x7FFF0000) cg_fail(c, "a value of more than 2 GB");
            break;
        }
        default: cg_fail(c, "a value of a type we do not generate (kind %u)", type.kind); break;
    }
    c->types[t] = ti;
    return c->types[t];
}

VecInfo vec_info(FnCg* c, TypeId vector) {
    const Type type = c->m->types[vector];
    const TyInfo elem = type_info(c, type.elem);
    VecInfo v = {};
    v.elem = type.elem;
    v.kind = elem.kind;
    v.count = static_cast<u32>(type.count);
    v.bits = elem.bits;
    v.stride = is_mask(type_info(c, vector)) ? 16 / v.count : max_of<u32>(elem.store, 1);
    return v;
}

// ---- frame ----------------------------------------------------------------------------------------

i32 frame_alloc(FnCg* c, u32 size, u32 align) {
    c->frame_size = static_cast<u32>(align_up(c->frame_size, align));
    u32 at = c->frame_size;
    c->frame_size += size;
    if (c->frame_size > 0x7FFF0000) cg_fail(c, "a stack frame of more than 2 GB");
    return static_cast<i32>(at);
}

namespace {

// A slot of 8 or 16 bytes, one that is free when there is one.
i32 slot_alloc(FnCg* c, u32 size) {
    u32 which = size > 8;
    if (c->free_slots[which].count) return c->free_slots[which].pop();
    return frame_alloc(c, which ? 16 : 8, which ? 16 : 8);
}
// Free after this instruction. (Not in a function that calls setjmp: what was there when it was
// called must still be there when it returns again.)
void slot_free(FnCg* c, i32 slot, u32 size) {
    if (!c->returns_twice && slot >= 0) c->dead_slots[size > 8].push(slot);
}

}  // namespace

i32 temp_slot(FnCg* c, u32 size) {
    if (size > 16) return frame_alloc(c, size, 16);
    i32 slot = slot_alloc(c, size);
    slot_free(c, slot, size);
    return slot;
}

// ---- registers ------------------------------------------------------------------------------------

namespace {

constexpr u32 XMMS = 0xFFFF0000, SAVED_XMMS = 0xFFC00000;  // (all, and those a function must leave as they were)

inline u32 class_mask(const FnCg* c, u8 cls) { return c->temps & (cls == C_XMM ? XMMS : ~XMMS); }

constexpr u32 CROWDED = 2;     // values put in memory for want of a register, for which one more is saved
constexpr u32 LOOK_AHEAD = 48;  // instructions, for which of the values in registers is used last

// A register to use instead of putting a value in memory: a save and a restore for the whole function
// are less than what a loop would store and load, or a long calculation that does so again and again.
bool more_xmms(FnCg* c) {
    if (!c->spare_xmms || (c->loop_depth[c->at] == 0 && ++c->crowded < CROWDED)) return false;
    c->crowded = 0;
    u32 more = c->spare_xmms & (0u - c->spare_xmms);
    c->spare_xmms &= ~more;
    c->temps |= more;
    c->saved |= more;
    return true;
}

// Whether instruction `i` leaves what a load has read as it was.
bool leaves_memory(FnCg* c, u32 i) {
    const Inst& inst = c->insts[i];
    if (inst.op == OP_LOAD) return !(inst.flags & (MEM_VOLATILE | MEM_ORDER));
    if (inst.op >= OP_ADD && inst.op <= OP_BITCAST) return true;
    switch (inst.op) {
        case OP_GEP: case OP_PTRADD: case OP_ICMP: case OP_FCMP: case OP_SELECT: case OP_EXTRACTELEMENT: case OP_INSERTELEMENT: case OP_SHUFFLEVECTOR: return true;
        case OP_CALL: break;
        default: return false;
    }
    const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
    const u32 which = called_intrinsic(c, call);
    if (!which || (intrinsic_lane_kind(which) == LN_NONE && intrinsic_x86_registers(which) == ~0u)) return false;
    const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
    for (u32 k = 0; k < call->arg_count; k++) {
        if (type_info(c, args[k].type).kind == TY_PTR) return false;
    }
    return true;
}

// Whether variable `var`, which is in its register now, can stay there until after instruction `last` of this block. Then it does.
bool stays_in_home(FnCg* c, u32 var, u32 last) {
    if (!c->piece_heads) return false;
    VarPiece* own = nullptr;
    for (u32 k = c->piece_heads[c->at]; k; k = c->pieces[k].next) {
        VarPiece* piece = &c->pieces[k];
        if (c->vars[piece->var].reg != c->vars[var].reg) continue;
        if (piece->way) return false;
        if (piece->var == var && piece->first <= c->inst && c->inst <= piece->last) own = piece;
        else if (piece->first <= last + 1 && piece->last >= c->inst) return false;
    }
    if (own) own->last = max_of(own->last, last + 1);
    return own != nullptr;
}

// The same for value `i`, which is no variable, as an argument of a function that is one block. No other value gets its register in this
// block any more then.
bool stays_in_temporary(FnCg* c, u32 i, u32 last) {
    constexpr int ENOUGH = 4;  // general registers for the other temporaries
    const Reg r = c->values[i].reg;
    if (r == NO_REG || c->owner[r] != i + 1 || !(TEMP_GPRS & reg_bit(r)) || (c->lent && (c->lent[c->at] & reg_bit(r)))) return false;
    if ((c->temps & reg_bit(r)) && std::popcount(c->temps & TEMP_GPRS) <= ENOUGH) return false;
    for (u32 k = c->inst; k <= last; k++) {
        if (registers_named(c, c->insts[k]) & reg_bit(r)) return false;
    }
    c->temps &= ~reg_bit(r);
    return true;
}

// Whether the address `o` can be used up to instruction `last` of this block, and is no more than a register, a symbol or a place in the
// frame, and a distance.
bool simple_address(FnCg* c, Operand o, u32 last, Mem* out) {
    i32 disp = 0;
    while (is_value(o)) {
        const Value& v = *value_of(c, o);
        if ((v.flags & VF_FOLDED) || ((v.flags & VF_LAZY) && v.var)) {
            const Fold fold = c->folds[v.var];
            const i64 sum = i64{disp} + fold.disp;
            if (fold.index || sum != static_cast<i32>(sum)) return false;
            disp = static_cast<i32>(sum);
            o = fold.base;
            continue;
        }
        if (v.flags & VF_LAZY) {
            if (is_incoming(v.slot)) return false;
            *out = mem_plus(frame_mem(c, v.slot), disp);
            return true;
        }
        const Reg r = home_reg(c, &v);
        *out = mem_base(r != NO_REG ? r : v.reg, disp);
        return r != NO_REG ? stays_in_home(c, v.var, last) : stays_in_temporary(c, op_payload(o) - 1, last);
    }
    if (op_kind(o) != OPK_GLOBAL || !symbol_is_plain(c, op_payload(o))) return false;
    *out = mem_ref(ref_make(REF_SYMBOL, op_payload(o)), disp);
    return true;
}

// Whether value `i`, a number or vector that this block has loaded, can be read again from where that was until its last use.
bool is_still_there(FnCg* c, u32 i, LoadedFrom* out) {
    const Value& v = c->values[i];
    if (v.cls != C_XMM || (v.flags & VF_CROSS) || !c->last_use || c->returns_twice || (v.size != 4 && v.size != 8 && v.size != 16)) return false;
    i32 at = 0;
    const Operand twice = v.size == 16 ? loaded_twice(c, c->insts[i], &at) : 0;
    const Inst& load = c->insts[twice ? op_payload(twice) - 1 : i];
    if (load.op != OP_LOAD || (load.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS))) return false;
    if (type_info(c, load.type).store != v.size) return false;
    const u32 last = c->last_use[i];
    if (last < c->inst || last - i > 4 * LOOK_AHEAD) return false;
    for (u32 k = i + 1; k <= last; k++) {
        if (!leaves_memory(c, k) && !(k == last && c->insts[k].op == OP_STORE)) return false;
    }
    // (Asked last: its register is kept then.)
    if (!simple_address(c, load.a, last, &out->m)) return false;
    out->m = mem_plus(out->m, at);
    out->aligned = !twice && is_aligned_16(c, load);
    out->twice = twice != 0;
    return true;
}

// A value in a temporary register moves to memory: nothing to do when it is there already, or still where it was loaded from.
void spill(FnCg* c, Reg r) {
    Value* v = &c->values[c->owner[r] - 1];
    if (LoadedFrom from = {}; !(v->flags & VF_IN_MEM) && v->slot == NO_SLOT && is_still_there(c, c->owner[r] - 1, &from)) {
        v->slot = loaded_slot(c->loaded_from.push(from));
        v->flags |= VF_IN_MEM;
    }
    if (!(v->flags & VF_IN_MEM)) {
        if (v->slot == NO_SLOT) v->slot = slot_alloc(c, v->size);
        x_store(&c->a, v->size, frame_mem(c, v->slot), r);
        v->flags |= VF_IN_MEM;
    }
    v->reg = NO_REG;
    c->owner[r] = 0;
}

// Of these registers, all of temporaries, one whose value is not used for the longest time.
u32 used_last(FnCg* c, u32 set) {
    const Block& b = c->blocks[c->block];
    const u32 end = min_of(b.first_inst + b.inst_count, c->inst + LOOK_AHEAD);
    u32 left = set;
    // The values an instruction reads, those of the addresses and compares that are part of it too.
    auto look = [&](auto& self, u32 i, u32 depth) -> void {
        each_operand(c->extra, &c->insts[i], [&](const Operand* o) {
            if (!is_value(*o)) return;
            const u32 at = op_payload(*o) - 1;
            const Value& v = c->values[at];
            if (v.flags & (VF_FOLDED | VF_LAZY | VF_DEFERRED)) {
                if (depth < 3) self(self, at, depth + 1);
            } else if (v.reg != NO_REG && c->owner[v.reg] == at + 1 && (left & (left - 1))) {
                left &= ~reg_bit(v.reg);
            }
        });
    };
    for (u32 i = c->inst; i < end && (left & (left - 1)); i++) {
        if (!(c->values[i].flags & (VF_DEAD | VF_FOLDED | VF_LAZY | VF_DEFERRED))) look(look, i, 0);
    }
    // (One that is in memory already need not be written.)
    for (u32 k = left; k; k &= k - 1) {
        const u32 r = static_cast<u32>(std::countr_zero(k));
        LoadedFrom from = {};
        if ((c->values[c->owner[r] - 1].flags & VF_IN_MEM) || is_still_there(c, c->owner[r] - 1, &from)) return 1u << r;
    }
    return left & (0u - left);
}

inline void move_reg(FnCg* c, u8 cls, u32 size, Reg to, Reg from) {
    if (to == from) return;
    if (cls == C_XMM) x_rr(&c->a, X_MOVAPS, to, from);
    else mov_rr(&c->a, size, to, from);
}

}  // namespace

Reg take_reg(FnCg* c, u8 cls) {
    u32 set = class_mask(c, cls) & ~c->locked & ~c->taken;
    u32 free = 0;
    for (u32 left = set; left; left &= left - 1) {
        u32 r = static_cast<u32>(std::countr_zero(left));
        if (c->owner[r]) continue;
        free = 1u << r;
        // (A shift to come would move the value out of rcx again.)
        if (r != RCX || !(c->block_flags[c->block] & BF_SHIFTS)) break;
    }
    Reg r = NO_REG;
    if (free) {
        r = static_cast<Reg>(std::countr_zero(free));
    } else {
        if (!set) {
            cg_fail(c, "an instruction that needs more registers than there are");
            c->out_of_registers = true;
            return cls == C_XMM ? XMM0 : RAX;
        }
        const u32 more = cls == C_XMM && more_xmms(c) ? class_mask(c, cls) & ~set & ~c->locked & ~c->taken : 0;
        r = static_cast<Reg>(std::countr_zero(more ? more : used_last(c, set)));
        if (c->owner[r]) spill(c, r);
    }
    c->taken |= reg_bit(r);
    c->locked |= reg_bit(r);
    return r;
}

bool has_free_xmm(const FnCg* c) {
    for (u32 left = class_mask(c, C_XMM) & ~c->locked & ~c->taken; left; left &= left - 1) {
        if (!c->owner[std::countr_zero(left)]) return true;
    }
    return false;
}

void vacate(FnCg* c, Reg r) {
    if (c->owner[r]) {
        Value* v = &c->values[c->owner[r] - 1];
        u32 free = class_mask(c, v->cls) & ~c->locked & ~c->taken & ~reg_bit(r);
        Reg to = NO_REG;
        for (u32 left = free; left; left &= left - 1) {
            u32 n = static_cast<u32>(std::countr_zero(left));
            if (!c->owner[n]) {
                to = static_cast<Reg>(n);
                break;
            }
        }
        if (v->flags & VF_IN_MEM) {
            v->reg = NO_REG;
        } else if (to != NO_REG) {
            move_reg(c, v->cls, v->size, to, r);
            c->owner[to] = c->owner[r];
            v->reg = to;
        } else {
            spill(c, r);
        }
        c->owner[r] = 0;
    }
    c->taken |= reg_bit(r);
    c->locked |= reg_bit(r);
}

void claim(FnCg* c, Reg r) {
    if (c->lent && (c->lent[c->at] & LENT & reg_bit(r))) {
        cg_fail(c, "an instruction that needs a register a variable has");
        c->out_of_registers = true;
    }
    vacate(c, r);
}

bool const_int(FnCg* c, Operand o, TypeId t, i64* out) {
    const TyInfo ti = type_info(c, t);
    if (ti.cls != C_GPR) return false;
    u64 bits = 0;
    if (op_kind(o) == OPK_IMM) {
        bits = static_cast<u64>(op_imm_value(o));
    } else if (op_kind(o) == OPK_CONST) {
        const Const k = c->m->consts[op_payload(o)];
        if (k.kind == CK_INT) bits = k.bits;
        else if (k.kind != CK_ZERO && k.kind != CK_UNDEF && k.kind != CK_POISON) return false;
    } else {
        return false;
    }
    *out = ti.bits >= 64 ? static_cast<i64>(bits) : static_cast<i64>(bits << (64 - ti.bits)) >> (64 - ti.bits);
    return true;
}

namespace {

bool branch_target(FnCg* c, const Inst& t, u32* budget, u32* to);

// The value of an integer that is the same whatever the function is given (sign-extended from its
// width): a constant, or what comparisons, "&", "|", "^" and phis make of constants, as in
// "if (!!0 || !!0)". `budget`: how many instructions may still be looked at.
bool known_value(FnCg* c, Operand o, TypeId type, u32* budget, i64* out) {
    if (const_int(c, o, type, out)) return true;
    if (!is_value(o) || *budget == 0) return false;
    --*budget;
    u32 at = op_payload(o) - 1;
    const Inst& inst = c->insts[at];
    i64 a = 0, b = 0;
    // (One of 32 bits may stand for itself with zeroes above: drop_widening.)
    auto widened = [&](i64 value) { return inst.type == T_I32 && type == T_I64 ? static_cast<i64>(static_cast<u32>(value)) : value; };
    switch (inst.op) {
        case OP_ICMP: {
            if (!known_value(c, inst.a, inst.type, budget, &a) || !known_value(c, inst.b, inst.type, budget, &b)) return false;
            // (Sign-extended, both keep their order as unsigned numbers too.)
            u64 ua = static_cast<u64>(a), ub = static_cast<u64>(b);
            bool holds = false;
            switch (inst.sub) {
                case P_EQ: holds = a == b; break;
                case P_NE: holds = a != b; break;
                case P_UGT: holds = ua > ub; break;
                case P_UGE: holds = ua >= ub; break;
                case P_ULT: holds = ua < ub; break;
                case P_ULE: holds = ua <= ub; break;
                case P_SGT: holds = a > b; break;
                case P_SGE: holds = a >= b; break;
                case P_SLT: holds = a < b; break;
                case P_SLE: holds = a <= b; break;
                default: return false;
            }
            *out = holds ? -1 : 0;
            return true;
        }
        case OP_XOR: case OP_AND: case OP_OR:
            if (!known_value(c, inst.a, inst.type, budget, &a) || !known_value(c, inst.b, inst.type, budget, &b)) return false;
            *out = widened(inst.op == OP_XOR ? a ^ b : inst.op == OP_AND ? a & b : a | b);
            return true;
        case OP_ZEXT:
            // (Seen through, as it may be gone the next time this is asked.)
            if (inst.b != T_I32 || inst.type != T_I64 || !known_value(c, inst.a, inst.b, budget, &a)) return false;
            *out = static_cast<i64>(static_cast<u32>(a));
            return true;
        case OP_PHI: {
            // The same from every block that can go to this one.
            const u32* from = c->extra + inst.a;
            u32 found = 0;
            for (u32 e = 0; e < inst.b; e++) {
                const Inst& t = terminator(c, from[2 * e + 1]);
                u32 to = 0;
                // (Before analyze, nobody knows the phi's block: every edge counts. find_early_ways asks then.)
                if (t.op == OP_CONDBR && c->block_of && branch_target(c, t, budget, &to) && to != c->block_of[at]) continue;
                if (!known_value(c, from[2 * e], inst.type, budget, &b) || (found++ != 0 && a != b)) return false;
                a = b;
            }
            *out = widened(a);
            return found != 0;
        }
        default: return false;
    }
}

bool branch_target(FnCg* c, const Inst& t, u32* budget, u32* to) {
    i64 holds = 0;
    if (!known_value(c, t.a, T_I1, budget, &holds)) return false;
    *to = holds & 1 ? t.b : t.type;
    return true;
}

}  // namespace

bool known_branch(FnCg* c, const Inst& t, u32* to) {
    u32 budget = 24;
    return branch_target(c, t, &budget, to);
}

bool is_undef(FnCg* c, Operand o) {
    if (op_kind(o) != OPK_CONST) return false;
    u8 kind = c->m->consts[op_payload(o)].kind;
    return kind == CK_UNDEF || kind == CK_POISON;
}

namespace {

// Puts operand `o` in `to` without touching what the allocator knows: `to` is SCRATCH, XSCRATCH or
// a register nothing is in. Does not touch the flags.
void peek_to(FnCg* c, Reg to, Operand o, TypeId t) {
    Asm* a = &c->a;
    const TyInfo ti = type_info(c, t);
    if (is_value(o)) {
        Value* v = value_of(c, o);
        Reg home = home_reg(c, v);
        if (v->flags & VF_LAZY) {
            Operand base = o;
            i32 disp = 0;
            if (v->var) {
                base = c->folds[v->var].base;
                disp = c->folds[v->var].disp;
            }
            if (op_kind(base) == OPK_GLOBAL) lea(a, to, mem_ref(ref_make(REF_SYMBOL, op_payload(base)), disp));
            else lea(a, to, mem_plus(frame_mem(c, value_of(c, base)->slot), disp));  // (`disp` may be before the frame)
        } else if (v->reg != NO_REG) {
            move_reg(c, v->cls, v->size, to, v->reg);
        } else if (home != NO_REG) {
            move_reg(c, v->cls, v->size, to, home);
        } else if (v->flags & VF_IN_MEM) {
            const Mem from = frame_mem(c, v->slot);
            if (is_loaded_again(v->slot) && c->loaded_from.data[NO_SLOT - 1 - v->slot].twice) x_rm(a, X_MOVDDUP, to, from);
            else x_load(a, v->size, to, from);
        } else {
            cg_fail(c, "a value that is used before it is made (instruction %u)", op_payload(o) - 1);
        }
        return;
    }
    if (ti.cls == C_XMM) {
        u64 bits = 0;
        bool simple = ti.size <= 8;
        if (op_kind(o) == OPK_CONST) {
            const Const k = c->m->consts[op_payload(o)];
            if (k.kind == CK_FP) bits = k.bits;
            else if (k.kind == CK_ZERO || k.kind == CK_UNDEF || k.kind == CK_POISON) simple = true;
        }
        if (simple && bits == 0) {
            x_rr(a, X_XORPS, to, to);
        } else {
            const XmmOrMem from = simple ? pool_value(c, pool_bytes(c, &bits, ti.size, ti.size)) : use_xmm_or_mem(c, o, t);
            if (from.reg != NO_REG) move_x(c, to, from.reg);
            else x_load(a, ti.size, to, from.m);
        }
        return;
    }
    i64 value = 0;
    if (const_int(c, o, t, &value)) {
        if (ti.bits == 1) value &= 1;
        if (value == 0 && c->flags_free) alu_rr(a, ALU_XOR, 4, to, to);
        else mov_ri(a, to, ti.size == 4 ? static_cast<u32>(value) : static_cast<u64>(value));
    } else if (op_kind(o) == OPK_GLOBAL) {
        load_symbol(c, to, op_payload(o), 0);
    } else if (op_kind(o) == OPK_CONST && c->m->consts[op_payload(o)].kind == CK_ADDR) {
        load_address_const(c, to, c->m->addrs[static_cast<u32>(c->m->consts[op_payload(o)].bits)]);
    } else {
        cg_fail(c, "a constant of a kind we do not generate");
    }
}

}  // namespace

void load_to(FnCg* c, Reg to, Operand o, TypeId t) {
    if (is_value(o) && (value_of(c, o)->flags & VF_DEFERRED)) {
        Reg r = use_reg(c, o, t);
        move_reg(c, value_of(c, o)->cls, value_of(c, o)->size, to, r);
        return;
    }
    peek_to(c, to, o, t);
}

// Whether `v`, used here for the last time, is in a register that what is in `to` can have instead of going to memory.
static bool changes_places(const FnCg* c, Reg to, const Value& v) {
    if (v.reg == NO_REG || v.uses != 1 || !(c->temps & reg_bit(v.reg)) || c->owner[v.reg] == 0 || &c->values[c->owner[v.reg] - 1] != &v) return false;
    if (c->owner[to] == 0 || ((c->locked | c->taken) & (reg_bit(to) | reg_bit(v.reg)))) return false;
    if (c->values[c->owner[to] - 1].flags & VF_IN_MEM) return false;
    return !has_free_xmm(c);
}

void load_fixed(FnCg* c, Reg to, Operand o, TypeId t) {
    Value* v = is_value(o) ? value_of(c, o) : nullptr;
    if (v && v->reg == to) {
        // (A value with no other use is left where it is; one with more moves away, and its bits stay.)
        if (v->uses == 1) {
            c->taken |= reg_bit(to);
            c->locked |= reg_bit(to);
        } else {
            claim(c, to);
        }
        return;
    }
    if (v && v->cls == C_XMM && changes_places(c, to, *v)) {
        const Reg from = v->reg;
        x_rr(&c->a, X_MOVAPS, XSCRATCH, to);
        x_rr(&c->a, X_MOVAPS, to, from);
        x_rr(&c->a, X_MOVAPS, from, XSCRATCH);
        c->owner[from] = c->owner[to];
        c->values[c->owner[from] - 1].reg = from;
        c->owner[to] = op_payload(o);
        v->reg = to;
        c->taken |= reg_bit(to);
        c->locked |= reg_bit(to);
        return;
    }
    claim(c, to);
    load_to(c, to, o, t);
}

Reg use_reg(FnCg* c, Operand o, TypeId t) {
    if (!is_value(o)) {
        Reg r = take_reg(c, type_info(c, t).cls);
        peek_to(c, r, o, t);
        return r;
    }
    Value* v = value_of(c, o);
    if (v->flags & VF_DEFERRED) {
        // (Used by something that wants the value, not the flags.)
        const bool loads = is_memory(c, o), masks = is_deferred(c, o, OP_AND);
        // What it reads itself, as the parts of an address, is done with once it is made.
        const u32 locked = c->locked, taken = c->taken;
        v->flags = static_cast<u8>(v->flags & ~VF_DEFERRED);
        if (loads || masks) {
            const Inst& made = c->insts[op_payload(o) - 1];
            if (loads) gen_load(c, op_payload(o) - 1, made);
            else gen_binary(c, op_payload(o) - 1, made);
            c->locked = locked;
            c->taken = taken;
            return use_reg(c, o, t);
        }
        Flags fl = gen_compare(c, c->insts[op_payload(o) - 1]);
        Reg r = take_g(c);
        flags_to_reg(c, fl, r);
        c->taken &= ~reg_bit(r);
        v->reg = r;
        v->flags |= VF_ZX;
        c->owner[r] = op_payload(o);
        return r;
    }
    Reg home = home_reg(c, v);
    if (v->reg == NO_REG && !(v->flags & VF_LAZY) && home != NO_REG) return home;
    if (v->reg != NO_REG) {
        c->locked |= reg_bit(v->reg);
        return v->reg;
    }
    if (v->flags & VF_FOLDED) {
        cg_fail(c, "a folded address used as a value");
        return RAX;
    }
    Reg r = take_reg(c, v->cls);
    peek_to(c, r, o, t);
    if (!(v->flags & VF_LAZY)) {
        // It stays in the register for the uses to come.
        c->taken &= ~reg_bit(r);
        c->owner[r] = op_payload(o);
        v->reg = r;
    }
    return r;
}

namespace {

Reg use_extended(FnCg* c, Operand o, TypeId t, bool sign, Reg to) {
    const TyInfo ti = type_info(c, t);
    i64 value = 0;
    if (const_int(c, o, t, &value)) {
        if (!sign && ti.bits < 64) value = static_cast<i64>(static_cast<u64>(value) & ((u64{1} << ti.bits) - 1));
        if (to == NO_REG) to = take_g(c);
        mov_ri(&c->a, to, ti.size == 4 ? static_cast<u32>(value) : static_cast<u64>(value));
        return to;
    }
    Reg r = use_reg(c, o, t);
    if (ti.bits == 32 || ti.bits == 64) return r;
    if (!sign && is_value(o) && (value_of(c, o)->flags & VF_ZX)) return r;
    if (to == NO_REG) to = take_g(c);
    extend_reg(c, to, r, ti.bits, sign, ti.size);
    return to;
}

}  // namespace

Reg use_zext(FnCg* c, Operand o, TypeId t, Reg to) { return use_extended(c, o, t, false, to); }
Reg use_sext(FnCg* c, Operand o, TypeId t, Reg to) { return use_extended(c, o, t, true, to); }

void consume(FnCg* c, Operand o) {
    if (!is_value(o)) return;
    Value* v = value_of(c, o);
    if (v->uses == 0) return;  // (a phi's operands are not consumed, so a count can only be too high)
    if (--v->uses != 0 || (v->flags & VF_LAZY)) return;
    if (is_memory(c, o)) return consume_address(c, c->insts[op_payload(o) - 1].a);
    if (is_deferred(c, o, OP_SHUFFLEVECTOR)) {
        const u32* x = c->extra + c->insts[op_payload(o) - 1].a;
        consume(c, x[0]);
        consume(c, x[1]);
        return;
    }
    if (is_deferred(c, o, OP_AND) || is_deferred(c, o, OP_SHL) || is_deferred(c, o, OP_LSHR)) {
        consume(c, c->insts[op_payload(o) - 1].a);
        consume(c, c->insts[op_payload(o) - 1].b);
        return;
    }
    if (v->reg != NO_REG) {
        c->owner[v->reg] = 0;
        v->reg = NO_REG;
    }
    if (v->flags & VF_CROSS) return;  // (its home stays: the block may run again)
    if (v->slot != NO_SLOT) {
        if (v->cls != C_MEM) slot_free(c, v->slot, v->size);
        else if (type_info(c, inst_result_type(c->m, c->f, &c->insts[op_payload(o) - 1])).cell <= 16) slot_free(c, v->slot, 16);
        v->slot = NO_SLOT;
        v->flags = static_cast<u8>(v->flags & ~VF_IN_MEM);
    }
}

// Whether variables have `r`, which calls change, in this block, but none from here to the next call: what the call is passed
// may be made there. Whatever is in such a register is somewhere else after the call.
bool is_free_to_call(FnCg* c, Reg r) {
    if (!c->lent || !(c->lent[c->at] & LENT & reg_bit(r))) return false;
    const Block& b = c->blocks[c->block];
    const u32 end = min_of(b.first_inst + b.inst_count, c->inst + LOOK_AHEAD);
    u32 call = c->inst + 1;
    while (call < end && !is_plain_call(c, c->insts[call])) call++;
    if (call >= end) return false;
    for (u32 k = c->piece_heads[c->at]; k; k = c->pieces[k].next) {
        const VarPiece& piece = c->pieces[k];
        if (c->vars[piece.var].reg == r && piece.first < call && piece.last >= c->inst) return false;
    }
    return true;
}

// Whether variables have `r` in this block, but none from where instruction `i` makes its value to where that is used last: it may be
// in `r` as long. One that calls keep must have been a variable's just before, in this block: then it is saved, and nothing else has it.
bool is_free_until_used(FnCg* c, Reg r, u32 i) {
    const bool xmm = c->values[i].cls == C_XMM;
    if (!c->last_use || !c->piece_heads || (r >= XMM0) != xmm || (c->values[i].flags & VF_CROSS)) return false;
    bool ours = c->lent && (c->lent[c->at] & (xmm ? TEMP_XMMS : TEMP_GPRS) & reg_bit(r));
    if (!ours && !(reg_bit(r) & CALLEE_SAVED)) return false;
    const u32 last = c->last_use[i];
    if (last <= i || i != c->inst) return false;
    for (u32 k = c->piece_heads[c->at]; k; k = c->pieces[k].next) {
        const VarPiece& piece = c->pieces[k];
        if (c->vars[piece.var].reg != r) continue;
        const bool ended = piece.last < i || (piece.last == i && reads_first(c, i));
        if (piece.first > last) continue;
        const bool starts_later = piece.first == last && c->vars[piece.var].inst == last && reads_first(c, last);
        if (piece.way || !(ended || starts_later)) return false;
        ours |= ended;
    }
    return ours;
}

// The register of the variable that is made where value `i` is used last, if that is free until then: `i` needs none of its own.
Reg made_into(FnCg* c, u32 i) {
    if (!c->last_use || c->last_use[i] <= i) return NO_REG;
    const Value& v = c->values[c->last_use[i]];
    const Reg r = v.var && v.cls == c->values[i].cls ? home_reg(c, &v) : NO_REG;
    return r != NO_REG && !((c->locked | c->taken) & reg_bit(r)) && !c->owner[r] && is_free_until_used(c, r, i) ? r : NO_REG;
}

Reg def_reg(FnCg* c, u32 i, Reg prefer) {
    Value* v = &c->values[i];
    Reg home = home_reg(c, v);
    if (home != NO_REG) return home;
    Reg r = prefer;
    bool ours = r != NO_REG && r != SCRATCH && r != XSCRATCH && ((class_mask(c, v->cls) & reg_bit(r)) || is_free_until_used(c, r, i)) && !c->owner[r];
    Reg wanted = c->passed_in && c->passed_in[i] ? static_cast<Reg>(c->passed_in[i] - 1) : NO_REG;
    // (Wanted where nothing is passed: r10 is as good.)
    if (wanted == RAX && ((c->locked | c->taken) & reg_bit(RAX) || c->owner[RAX])) wanted = R10;
    if (wanted != NO_REG && !((c->locked | c->taken) & reg_bit(wanted)) && !c->owner[wanted] && ((class_mask(c, v->cls) & reg_bit(wanted)) || is_free_to_call(c, wanted))) {
        r = wanted;
    } else if (!ours) {
        r = made_into(c, i);
        if (r == NO_REG) r = take_reg(c, v->cls);
    }
    c->taken &= ~reg_bit(r);
    c->locked |= reg_bit(r);
    c->owner[r] = i + 1;
    v->reg = r;
    return r;
}

void store_double(FnCg* c, Value* v) {
    if (!v->var || !c->vars[v->var].doubled) return;
    x_store(&c->a, v->size, frame_mem(c, v->slot), c->vars[v->var].reg);
    v->flags |= VF_IN_MEM;
}

void def_done(FnCg* c, u32 i, u8 more_flags) {
    Value* v = &c->values[i];
    v->flags |= more_flags;
    if (v->reg == NO_REG) {  // (in the register that is its home)
        store_double(c, v);
        return;
    }
    if (v->flags & VF_CROSS) {
        if (v->slot == NO_SLOT) v->slot = slot_alloc(c, v->size);
        x_store(&c->a, v->size, frame_mem(c, v->slot), v->reg);
        v->flags |= VF_IN_MEM;
    }
    if (v->uses == 0) {
        c->owner[v->reg] = 0;
        v->reg = NO_REG;
    }
}

void def_from(FnCg* c, u32 i, Reg r, u8 more_flags) {
    c->taken &= ~reg_bit(r);
    Reg to = def_reg(c, i, r);
    move_reg(c, c->values[i].cls, c->values[i].size, to, r);
    def_done(c, i, more_flags);
}

Mem def_mem(FnCg* c, u32 i) {
    Value* v = &c->values[i];
    if (v->slot == NO_SLOT) {
        u32 cell = type_info(c, inst_result_type(c->m, c->f, &c->insts[i])).cell;
        v->slot = cell <= 16 ? slot_alloc(c, 16) : frame_alloc(c, cell, 16);
    }
    v->flags |= VF_IN_MEM;
    if (v->uses == 0 && !(v->flags & VF_CROSS) && type_info(c, inst_result_type(c->m, c->f, &c->insts[i])).cell <= 16) slot_free(c, v->slot, 16);
    return frame_mem(c, v->slot);
}

void end_inst(FnCg* c) {
    c->locked = 0;
    c->taken = 0;
    for (u32 k = 0; k < 2; k++) {
        if (!c->dead_slots[k].count) continue;
        c->free_slots[k].append(c->dead_slots[k].data, c->dead_slots[k].count);
        c->dead_slots[k].clear();
    }
}

void spill_volatile(FnCg* c) {
    for (u32 left = TEMP_GPRS | TEMP_XMMS; left; left &= left - 1) {
        Reg r = static_cast<Reg>(std::countr_zero(left));
        if (c->owner[r]) spill(c, r);
    }
}

// ---- edges ----------------------------------------------------------------------------------------

namespace {

Operand phi_operand(const FnCg* c, const Inst& phi, u32 from) {
    const u32* x = c->extra + phi.a;
    for (u32 e = 0; e < phi.b; e++) {
        if (x[2 * e + 1] == from) return x[2 * e];
    }
    return op_const(C_UNDEF);
}
// What `phi` gets from the current block.
Operand phi_source(const FnCg* c, const Inst& phi) {
    u32 from = c->block;
    Operand o = phi_operand(c, phi, from);
    // (A catchswitch that is passed has no code, so a phi of any of those on the way is what the block
    // before that one gives.)
    for (u32 k = c->passed.count; k-- > 0 && is_value(o);) {
        const u32 made = op_payload(o) - 1, before = c->passed.data[k];
        if (c->block_of[made] == from && c->insts[made].op == OP_PHI) o = phi_operand(c, c->insts[made], before);
        from = before;
    }
    return o;
}

// Writes `o` to the home of phi `i`, or to the slot beside it when its block is reached by indirectbr.
void write_phi(FnCg* c, u32 i, Operand o, TypeId t, bool shadow, const Mem* from) {
    Value* v = &c->values[i];
    const TyInfo ti = type_info(c, t);
    if (ti.cls == C_MEM) {
        Mem to = frame_mem(c, v->slot);
        if (shadow) to = mem_plus(to, static_cast<i32>(align_up(ti.cell, 16)));
        if (from) copy_mem(c, to, *from, ti.cell);
        else if (!is_undef(c, o)) copy_mem(c, to, use_mem(c, o, t), ti.cell);
        return;
    }
    Reg home = phi_home(c, v);
    Reg via = ti.cls == C_XMM ? XSCRATCH : SCRATCH;
    if (home != NO_REG && !shadow) {
        if (from) x_load(&c->a, ti.size, home, *from);
        else peek_to(c, home, o, t);
        store_double(c, v);
        return;
    }
    if (i64 bits = 0; !from && !shadow && ti.cls == C_GPR && const_int(c, o, t, &bits) && bits == static_cast<i32>(bits) && (bits >= 0 || v->size == ti.size)) {
        mov_mi(&c->a, v->size, frame_mem(c, v->slot), static_cast<i32>(ti.bits == 1 ? bits & 1 : bits));
        return;
    }
    if (from) {
        x_load(&c->a, ti.size, via, *from);
    } else if (is_value(o) && value_of(c, o)->reg != NO_REG && !(value_of(c, o)->flags & VF_LAZY)) {
        via = value_of(c, o)->reg;
    } else if (is_value(o) && !(value_of(c, o)->flags & VF_DEFERRED) && home_reg(c, value_of(c, o)) != NO_REG) {
        via = home_reg(c, value_of(c, o));
    } else {
        peek_to(c, via, o, t);
    }
    Mem to = shadow ? frame_mem(c, c->vars[v->var].slot) : frame_mem(c, v->slot);
    x_store(&c->a, v->size, to, via);
}

// The slots phis of a block reached by indirectbr are written to, made when first asked for.
void need_shadow(FnCg* c, u32 i) {
    Value* v = &c->values[i];
    if (v->cls == C_MEM) return;
    Var* var = &c->vars[v->var];
    // (A phi whose home is a slot has it in both; then the shadow is another.)
    if (var->reg != NO_REG ? var->slot == NO_SLOT : var->slot == v->slot) var->slot = frame_alloc(c, max_of<u32>(v->size, 8), max_of<u32>(v->size, 8));
}

// Whether a phi that is given itself is only in the frame here, and has a register where it goes.
bool comes_back(const FnCg* c, const Value& v) { return home_reg(c, &v) != phi_home(c, &v); }

}  // namespace

bool edge_has_moves(FnCg* c, u32 to) {
    const Block& b = c->blocks[to];
    for (u32 i = b.first_inst; i < b.first_inst + b.inst_count && c->insts[i].op == OP_PHI; i++) {
        if (c->values[i].flags & VF_DEAD) continue;
        Operand o = phi_source(c, c->insts[i]);
        const Value* v = &c->values[i];
        if (is_undef(c, o) || (o == op_value(i + 1) && !comes_back(c, *v))) continue;
        // (What is in the phi's own register already is not moved.)
        const Reg home = home_reg(c, v);
        if (is_value(o) && home != NO_REG && !c->vars[v->var].doubled && !(value_of(c, o)->flags & VF_DEFERRED) && home_reg(c, value_of(c, o)) == home) continue;
        return true;
    }
    return false;
}

void gen_edge(FnCg* c, u32 to, bool flags_wanted) {
    c->flags_free = !flags_wanted;
    const Block& b = c->blocks[to];
    bool shadow = c->block_flags[to] & BF_SHADOW;
    u32 end = b.first_inst + b.inst_count;
    struct Saved { u32 phi; i32 slot; };
    Saved* saved = nullptr;
    u32 saved_count = 0, phi_count = 0;
    while (b.first_inst + phi_count < end && c->insts[b.first_inst + phi_count].op == OP_PHI) phi_count++;
    // Phis change together: one that is given another phi of the same block must read it before
    // that one is written, so those are put aside first.
    for (u32 i = b.first_inst; i < b.first_inst + phi_count && !shadow; i++) {
        if (c->values[i].flags & VF_DEAD) continue;
        Operand o = phi_source(c, c->insts[i]);
        u32 from = is_value(o) ? op_payload(o) - 1 : ~0u;
        if (from == ~0u || from == i || from < b.first_inst || from >= b.first_inst + phi_count) continue;
        if (!saved) saved = push_array<Saved>(c->scratch, phi_count);
        const TyInfo ti = type_info(c, c->insts[i].type);
        i32 slot = temp_slot(c, ti.cls == C_MEM ? ti.cell : 16);
        if (ti.cls == C_MEM) {
            copy_mem(c, frame_mem(c, slot), use_mem(c, o, c->insts[i].type), ti.cell);
        } else {
            Reg via = ti.cls == C_XMM ? XSCRATCH : SCRATCH;
            peek_to(c, via, o, c->insts[i].type);
            x_store(&c->a, ti.size, frame_mem(c, slot), via);
        }
        saved[saved_count++] = Saved{i, slot};
    }
    for (u32 i = b.first_inst, next = 0; i < b.first_inst + phi_count; i++) {
        if (c->values[i].flags & VF_DEAD) continue;
        if (next < saved_count && saved[next].phi == i) {
            Mem from = frame_mem(c, saved[next++].slot);
            write_phi(c, i, 0, c->insts[i].type, false, &from);
            continue;
        }
        Operand o = phi_source(c, c->insts[i]);
        if (o == op_value(i + 1) && !shadow) {
            const Value* v = &c->values[i];
            if (comes_back(c, *v)) x_load(&c->a, v->size, phi_home(c, v), frame_mem(c, v->slot));
            continue;
        }
        if (is_undef(c, o)) continue;
        if (shadow) need_shadow(c, i);
        write_phi(c, i, o, c->insts[i].type, shadow, nullptr);
    }
    c->flags_free = false;
}

// The block whose code comes next, or ~0.
u32 next_block(const FnCg* c) {
    u32 at = c->at + 1;
    while (at < c->order_count && (c->block_flags[c->order[at]] & BF_PASSED)) at++;
    return at < c->order_count ? c->order[at] : ~0u;
}

void jump_to_block(FnCg* c, u32 to) {
    if (next_block(c) == to) return;
    jmp_to(&c->a, to);
}

void gen_invoke_end(FnCg* c, const Inst& inst, const CallWords* call) {
    if (inst.op != OP_INVOKE) return;
    gen_edge(c, call->normal);
    jump_to_block(c, call->normal);
}

namespace {

// ---- blocks ---------------------------------------------------------------------------------------

// At the start of a block: which registers still hold what they did.
void enter_block(FnCg* c) {
    bool follows = c->at > 0 && c->pred_count[c->block] == 1;
    if (follows) {
        // (Its one predecessor must be the block just generated.)
        u32 at = c->at - 1;
        while (at && (c->block_flags[c->order[at]] & BF_PASSED)) at--;
        const u32 before = c->order[at];
        const Inst& t = c->insts[c->blocks[before].first_inst + c->blocks[before].inst_count - 1];
        follows = (t.op == OP_BR && t.a == c->block) || (t.op == OP_INVOKE && reinterpret_cast<const CallWords*>(c->extra + t.a)->normal == c->block);
        if (t.op == OP_CONDBR) visit_successors(c, t, [&](u32 to) { follows |= to == c->block; });
    }
    // (An argument that a variable has taken the register of: see FnCg::leaving.)
    for (u32 left = c->leaving; left; left &= left - 1) {
        const u32 r = static_cast<u32>(std::countr_zero(left));
        if (c->owner[r]) c->values[c->owner[r] - 1].reg = NO_REG;
        c->owner[r] = 0;
    }
    c->leaving = 0;
    c->temps = (c->temps | LENT) & ~(c->lent ? c->lent[c->at] & LENT : 0);
    for (u32 left = c->temps | LENT | CALLEE_SAVED; left; left &= left - 1) {
        u32 r = static_cast<u32>(std::countr_zero(left));
        if (!c->owner[r]) continue;
        Value* v = &c->values[c->owner[r] - 1];
        if (follows && (c->temps & (1u << r)) && (v->flags & VF_CROSS) && v->uses) continue;
        v->reg = NO_REG;
        c->owner[r] = 0;
    }
    c->aliases.clear();
    c->flags_at = ~0u;  // (other blocks come here too)
}

}  // namespace

void gen_phis_shadow(FnCg* c, u32 block) {
    const Block& b = c->blocks[block];
    for (u32 i = b.first_inst; i < b.first_inst + b.inst_count && c->insts[i].op == OP_PHI; i++) {
        Value* v = &c->values[i];
        if (v->flags & VF_DEAD) continue;
        const TyInfo ti = type_info(c, c->insts[i].type);
        if (ti.cls == C_MEM) {
            Mem home = frame_mem(c, v->slot);
            copy_mem(c, home, mem_plus(home, static_cast<i32>(align_up(ti.cell, 16))), ti.cell);
            continue;
        }
        need_shadow(c, i);
        Reg home = home_reg(c, v), via = home != NO_REG ? home : ti.cls == C_XMM ? XSCRATCH : SCRATCH;
        x_load(&c->a, v->size, via, frame_mem(c, c->vars[v->var].slot));
        if (home == NO_REG) x_store(&c->a, v->size, frame_mem(c, v->slot), via);
    }
}

namespace {

bool is_phi_of(FnCg* c, Operand o, u32 block) {
    return is_value(o) && c->block_of[op_payload(o) - 1] == block && c->insts[op_payload(o) - 1].op == OP_PHI;
}

// Whether condition `o` can be tested after the phis of `block` have been given their next values.
bool reads_no_phi(FnCg* c, Operand o, u32 block) {
    if (!is_value(o) || is_phi_of(c, o, block)) return !is_value(o);
    if (!(value_of(c, o)->flags & VF_DEFERRED)) return true;
    const Inst& compare = c->insts[op_payload(o) - 1];
    for (Operand x : {compare.a, compare.b}) {
        if (is_value(x) && (is_phi_of(c, x, block) || (value_of(c, x)->flags & (VF_FOLDED | VF_DEFERRED)))) return false;
    }
    return true;
}

// The registers of variables that making `o` reads.
u32 variables_read(FnCg* c, Operand o) {
    if (!is_value(o)) return 0;
    const Value v = *value_of(c, o);
    const Inst& inst = c->insts[op_payload(o) - 1];
    if (v.flags & (VF_LAZY | VF_FOLDED)) {
        if (!v.var) return 0;
        const Fold fold = c->folds[v.var];
        return variables_read(c, fold.base) | variables_read(c, fold.index);
    }
    if (v.flags & VF_DEFERRED) {
        if (inst.op == OP_LOAD) return variables_read(c, inst.a);
        // (Of anything else that is made where it is used: all of them.)
        return inst.op == OP_ICMP || inst.op == OP_FCMP || inst.op == OP_AND ? variables_read(c, inst.a) | variables_read(c, inst.b) : ~0u;
    }
    const Reg home = home_reg(c, &v);
    return home == NO_REG ? 0 : reg_bit(home);
}

// Whether what the phis of `to` get can be written before the jump that decides between it and `other`:
// nobody reads what is in their places on the way to `other`. (Making the moves leaves the flags as they are.) `written` is
// their registers.
bool moves_before_jump(FnCg* c, u32 to, u32 other, u32* written) {
    const Block& b = c->blocks[to];
    *written = 0;
    if ((c->block_flags[to] | c->block_flags[other]) & BF_SHADOW) return false;
    u32 away = c->position[other];
    for (u32 i = b.first_inst; c->insts[i].op == OP_PHI; i++) {
        const Value& v = c->values[i];
        if (v.flags & VF_DEAD) continue;
        if (!v.var || c->vars[v.var].is_alloca) return false;
        const Reg home = phi_home(c, &v);
        // (What is there already is not written: a counter that was stepped in its register. But for the frame, if it is there too.)
        if (const Operand o = phi_source(c, c->insts[i]); home != NO_REG && !c->vars[v.var].doubled && is_value(o)) {
            const Value& from = *value_of(c, o);
            if (!(from.flags & (VF_LAZY | VF_FOLDED | VF_DEFERRED)) && home_reg(c, &from) == home) continue;
        }
        if (home != NO_REG) *written |= reg_bit(home);
        // (In a register of its own it may be found not to be wanted there. Of what is in memory only from where to where it is used is known.)
        if (home != NO_REG && c->arriving && !c->vars[v.var].doubled) {
            if (c->arriving[away] & reg_bit(home)) return false;
        } else if (c->parts.count || (home != NO_REG && c->arriving && (c->arriving[away] & reg_bit(home))) || (c->vars[v.var].first <= away && away <= c->vars[v.var].last)) {
            return false;
        }
    }
    const Block& out = c->blocks[other];
    for (u32 i = out.first_inst; c->insts[i].op == OP_PHI; i++) {
        if (c->values[i].flags & VF_DEAD) continue;
        const Operand from = phi_source(c, c->insts[i]);
        if (is_phi_of(c, from, to) || (variables_read(c, from) & *written)) return false;
    }
    return true;
}

// Whether one instruction, which leaves the flags as they are, puts constant `o` in a register.
bool is_set_at_once(FnCg* c, Operand o, TypeId type) {
    i64 number = 0;
    if (op_kind(o) == OPK_GLOBAL) return symbol_is_plain(c, op_payload(o));
    if (type == T_FLOAT || type == T_DOUBLE) return true;
    return const_int(c, o, type, &number);
}

// Whether the phis of `to`, further on, are given no more than a constant or two, or what is in other registers, and
// `other` needs nothing of what is in theirs. Then they are written before the jump, which costs less than a jump around
// that on the way to `other`. `written` is their registers.
bool sets_before_jump(FnCg* c, u32 to, u32 other, u32* written) {
    constexpr u32 MOST = 2;
    if (!c->arriving || ((c->block_flags[to] | c->block_flags[other]) & BF_SHADOW)) return false;
    u32 moves = 0, read = 0;
    *written = 0;
    const Block& b = c->blocks[to];
    for (u32 i = b.first_inst; c->insts[i].op == OP_PHI; i++) {
        const Value& v = c->values[i];
        const Operand o = phi_source(c, c->insts[i]);
        if ((v.flags & VF_DEAD) || is_undef(c, o)) continue;
        const Reg home = phi_home(c, &v);
        if ((v.cls != C_GPR && v.cls != C_XMM) || home == NO_REG || c->vars[v.var].doubled || c->vars[v.var].is_alloca) return false;
        if (is_value(o)) {
            const Value& from = *value_of(c, o);
            const Reg there = from.flags & (VF_LAZY | VF_FOLDED | VF_DEFERRED) ? NO_REG : home_reg(c, &from);
            if (there == NO_REG) return false;
            if (there == home) continue;
            read |= reg_bit(there);
        } else if (!is_set_at_once(c, o, c->insts[i].type)) {
            return false;
        }
        if (++moves > MOST) return false;
        *written |= reg_bit(home);
    }
    // (What the phis of `other` are given is read after this.)
    for (u32 i = c->blocks[other].first_inst; c->insts[i].op == OP_PHI; i++) {
        if (!(c->values[i].flags & VF_DEAD)) read |= variables_read(c, phi_source(c, c->insts[i]));
    }
    return !(*written & (c->arriving[c->position[other]] | read));
}

// Where the way to `to`, which only this block leads to, goes on to when there is nothing to do on it: the values the
// next block wants of it are in the registers it wants them in. Then `to` has no code.
u32 pass_block(FnCg* c, u32 to) {
    const Block& b = c->blocks[to];
    const Inst& last = terminator(c, to);
    if (last.op != OP_BR || c->pred_count[to] != 1 || c->block_flags[to] || c->part_of || c->position[to] <= c->at || last.a == to) return to;
    for (u32 i = b.first_inst; i + 1 < b.first_inst + b.inst_count; i++) {
        if (!(c->values[i].flags & (VF_DEAD | VF_LAZY | VF_FOLDED))) return to;
    }
    const u32 from = c->block;
    c->block = to;
    const bool moves = (c->block_flags[last.a] & BF_SHADOW) || edge_has_moves(c, last.a);
    c->block = from;
    if (moves) return to;
    c->block_flags[to] |= BF_PASSED;
    return last.a;
}

void gen_condbr(FnCg* c, const Inst& inst) {
    u32 yes = inst.b, no = inst.type;
    if (yes == no) {
        consume(c, inst.a);
        gen_edge(c, yes);
        jump_to_block(c, yes);
        return;
    }
    if (u32 to = 0; known_branch(c, inst, &to)) {
        consume(c, inst.a);
        gen_edge(c, to);
        jump_to_block(c, to);
        return;
    }
    const u32 ways[2] = {no, yes};
    // (One of the two at most: they may go on to the same block with different values.)
    if (const u32 passed = pass_block(c, yes); passed != yes && passed != no) yes = passed;
    else if (passed != yes) c->block_flags[yes] &= static_cast<u8>(~BF_PASSED);
    else if (const u32 other = pass_block(c, no); other != no && other != yes) no = other;
    else if (other != no) c->block_flags[no] &= static_cast<u8>(~BF_PASSED);
    // (Nothing is to be done on the way past a block, but what is written before the jump may be needed there.)
    const bool asked = in_flags(c, inst.a);
    const bool yes_moves = yes == ways[1] && edge_has_moves(c, yes), no_moves = no == ways[0] && edge_has_moves(c, no);
    // Back to the start of a loop: one jump, with the moves before it, and before the compare when that
    // does not mind (a processor takes a compare and the jump after it as one).
    for (bool when : {true, false}) {
        u32 to = when ? yes : no, other = when ? no : yes;
        u32 written = 0;
        if (!(when ? yes_moves : no_moves) || c->position[to] > c->at || !moves_before_jump(c, to, ways[!when], &written)) continue;
        bool first = !asked && reads_no_phi(c, inst.a, to) && !(variables_read(c, inst.a) & written);
        if (first) gen_edge(c, to);
        Flags fl = gen_condition(c, inst.a);
        if (!first) gen_edge(c, to, true);
        jump_if(c, fl, when, to);
        if (when ? no_moves : yes_moves) gen_edge(c, other);
        jump_to_block(c, other);
        return;
    }
    const u32 next = next_block(c);
    for (bool when : {true, false}) {
        const u32 to = when ? yes : no, other = when ? no : yes;
        u32 written = 0;
        if (!(when ? yes_moves : no_moves) || to == next || c->position[to] <= c->at || !sets_before_jump(c, to, ways[!when], &written)) continue;
        const bool first = !asked && !(variables_read(c, inst.a) & written);
        if (first) gen_edge(c, to);
        const Flags fl = gen_condition(c, inst.a);
        if (!first) gen_edge(c, to, true);
        jump_if(c, fl, when, to);
        if (when ? no_moves : yes_moves) gen_edge(c, other);
        jump_to_block(c, other);
        return;
    }
    Flags fl = gen_condition(c, inst.a);
    if (!yes_moves && (no_moves || no == next || yes != next)) {
        jump_if(c, fl, true, yes);
        if (no_moves) gen_edge(c, no);
        jump_to_block(c, no);
        return;
    }
    if (!no_moves) {
        jump_if(c, fl, false, no);
        if (yes_moves) gen_edge(c, yes);
        jump_to_block(c, yes);
        return;
    }
    // (The way around a loop goes first, which costs that one jump less.)
    const bool no_first = c->position[no] <= c->at && c->position[yes] > c->at;
    const u32 first = no_first ? no : yes, second = no_first ? yes : no;
    u32 other = asm_label(&c->a);
    jump_if(c, fl, no_first, other);
    gen_edge(c, first);
    jmp_to(&c->a, first);
    asm_bind(&c->a, other);
    gen_edge(c, second);
    jump_to_block(c, second);
}

struct Case { u64 value; u32 target; };

// A jump table to write after the code: `count` cases from `first`, and where values between them go.
struct Table { u32 label; u32 first, count; u32 otherwise; };

void compare_with(FnCg* c, Reg r, u32 size, u64 value) {
    if (size == 4 || static_cast<i64>(value) == static_cast<i32>(value)) {
        alu_ri(&c->a, ALU_CMP, size, r, static_cast<i32>(value));
    } else {
        mov_ri(&c->a, SCRATCH, value);
        alu_rr(&c->a, ALU_CMP, size, r, SCRATCH);
    }
}

constexpr u32 MOST_ASKED = 3;  // places that one row of cases goes to when bits say which

// The end of the longest row of cases from sorted[lo] on that bits can tell apart: the values are less than 64 apart, and there are
// enough of them for each place they go to that this takes fewer instructions than a compare for each. `lo` when there is none.
u32 cases_in_bits(const Case* cases, u32 lo, u32 hi) {
    u32 targets[MOST_ASKED] = {}, count = 0, end = lo;
    for (u32 k = lo; k < hi && cases[k].value - cases[lo].value < 64; k++) {
        u32 t = 0;
        while (t < count && targets[t] != cases[k].target) t++;
        if (t == MOST_ASKED) break;
        if (t == count) targets[count++] = cases[k].target;
        if (k + 1 - lo >= 2 * count + 1) end = k + 1;
    }
    return end;
}

// Goes where cases sorted[lo, hi) do, which are less than 64 apart: a bit of a constant for each value says so. Other numbers go to
// `otherwise`, or, when `falls`, on to what comes next, which may be as well what `otherwise` is.
void gen_cases_in_bits(FnCg* c, Reg r, Reg spare, u32 size, u32 otherwise, const Case* cases, u32 lo, u32 hi, bool falls) {
    Asm* a = &c->a;
    // (Of small numbers the bits are those of the numbers themselves.)
    const u64 lowest = cases[hi - 1].value < 64 ? 0 : cases[lo].value;
    const u64 range = cases[hi - 1].value - lowest;
    Reg from = r;
    if (lowest) {
        from = spare;
        if (static_cast<i64>(lowest) == static_cast<i32>(lowest) && lowest != static_cast<u64>(INT32_MIN)) {
            x_rm(a, size == 8 ? X_LEA : 0x8D, spare, mem_base(r, -static_cast<i32>(lowest)));
        } else {
            mov_ri(a, spare, u64{0} - lowest);
            alu_rr(a, ALU_ADD, size, spare, r);
        }
    }
    alu_ri(a, ALU_CMP, size, from, static_cast<i32>(range));
    jcc_to(a, CC_A, otherwise);
    u64 asked = 0;
    for (u32 k = lo; k < hi; k++) {
        if (asked >> (cases[k].value - lowest) & 1) continue;
        u64 mask = 0;
        for (u32 n = k; n < hi; n++) {
            if (cases[n].target == cases[k].target) mask |= u64{1} << (cases[n].value - lowest);
        }
        asked |= mask;
        mov_ri(a, SCRATCH, mask);
        x_rr(a, x_size(E_0F | 0xA3, range >= 32 ? 8 : 4), from, SCRATCH);  // bt (which of 32 bits would be asked of 32 as well)
        jcc_to(a, CC_B, cases[k].target);
    }
    if (!falls) jmp_to(a, otherwise);
}

// Cases sorted[lo, hi) of a switch on `r`: by bits when they go to few places, a jump table when they are dense, else by halves.
void gen_cases(FnCg* c, Reg r, Reg spare, u32 size, u32 otherwise, const Case* cases, u32 lo, u32 hi, Array<Table>* tables) {
    Asm* a = &c->a;
    if (const u32 end = cases_in_bits(cases, lo, hi); end > lo && end == hi) {
        return gen_cases_in_bits(c, r, spare, size, otherwise, cases, lo, hi, false);
    } else if (end > lo && hi - end <= 3) {
        const u32 rest = asm_label(a);
        gen_cases_in_bits(c, r, spare, size, rest, cases, lo, end, true);
        asm_bind(a, rest);
        lo = end;
    }
    if (hi - lo <= 3) {
        for (u32 k = lo; k < hi; k++) {
            compare_with(c, r, size, cases[k].value);
            jcc_to(a, CC_E, cases[k].target);
        }
        jmp_to(a, otherwise);
        return;
    }
    u64 range = cases[hi - 1].value - cases[lo].value;
    if (range / 4 < hi - lo) {
        Table table = {asm_label(a), lo, hi - lo, otherwise};
        // spare = r - lowest; spare = table[spare]; jump to table + spare
        u64 lowest = cases[lo].value;
        if (static_cast<i64>(lowest) == static_cast<i32>(lowest) && lowest != static_cast<u64>(INT32_MIN)) {
            mov_rr(a, size, spare, r);
            if (lowest) alu_ri(a, ALU_SUB, size, spare, static_cast<i32>(lowest));
        } else {
            mov_ri(a, spare, u64{0} - lowest);
            alu_rr(a, ALU_ADD, size, spare, r);
        }
        alu_ri(a, ALU_CMP, size, spare, static_cast<i32>(range));
        jcc_to(a, CC_A, otherwise);
        Mem at = {MEM_BLOCK, NO_REG, NO_REG, 0, 0, {}, 0, table.label};
        lea(a, SCRATCH, at);
        x_rm(a, X_MOVSXD, spare, mem_index(SCRATCH, spare, 2, 0));
        alu_rr(a, ALU_ADD, 8, spare, SCRATCH);
        jmp_r(a, spare);
        tables->push(table);
        return;
    }
    // (A row that bits tell apart stays together.)
    u32 middle = lo + (hi - lo) / 2;
    for (u32 k = lo, end = lo; k < middle; k = end) {
        end = cases_in_bits(cases, k, hi);
        if (end == k) end++;
        if (end > middle) middle = end == hi || (k > lo && middle - k < end - middle) ? k : end;
    }
    u32 upper = asm_label(a);
    compare_with(c, r, size, cases[middle].value);
    jcc_to(a, CC_AE, upper);
    gen_cases(c, r, spare, size, otherwise, cases, lo, middle, tables);
    asm_bind(a, upper);
    gen_cases(c, r, spare, size, otherwise, cases, middle, hi, tables);
}

void gen_switch(FnCg* c, const Inst& inst, Array<Table>* tables, Array<Case>* all_cases) {
    const u32* x = c->extra + inst.b;
    u32 otherwise = x[0], n = x[1];
    const TyInfo ti = type_info(c, inst.type);
    if (ti.cls != C_GPR) {
        // A wide integer: one compare after another, a word at a time.
        Mem value = use_mem(c, inst.a, inst.type);
        for (u32 k = 0; k < n; k++) {
            Mem with = use_mem(c, x[2 + 2 * k], inst.type);
            u32 differs = asm_label(&c->a), top = ti.bits & 63;
            for (u32 w = 0; w < ti.cell; w += 8) {
                mov_rm(&c->a, 8, SCRATCH, mem_plus(value, static_cast<i32>(w)));
                alu_rm(&c->a, ALU_XOR, 8, SCRATCH, mem_plus(with, static_cast<i32>(w)));
                if (top && w + 8 == ti.cell) shift_ri(&c->a, SH_SHL, 8, SCRATCH, static_cast<u8>(64 - top));
                test_rr(&c->a, 8, SCRATCH, SCRATCH);
                jcc_to(&c->a, CC_NE, differs);
            }
            gen_edge(c, x[3 + 2 * k]);
            jmp_to(&c->a, x[3 + 2 * k]);
            asm_bind(&c->a, differs);
        }
        gen_edge(c, otherwise);
        jump_to_block(c, otherwise);
        return;
    }
    Reg r = use_zext(c, inst.a, inst.type);
    Reg spare = take_g(c);
    // An edge that moves values goes through a stub of its own.
    struct Stub { u32 block, label; };
    Stub* stubs = push_array<Stub>(c->scratch, u64{n} + 1);
    u32 stub_count = 0;
    auto target_of = [&](u32 block) {
        if (!edge_has_moves(c, block)) return block;
        for (u32 k = 0; k < stub_count; k++) {
            if (stubs[k].block == block) return stubs[k].label;
        }
        stubs[stub_count] = Stub{block, asm_label(&c->a)};
        return stubs[stub_count++].label;
    };
    Case* sorted = push_array<Case>(c->scratch, n);
    u32 count = 0;
    u32 other = target_of(otherwise);
    for (u32 k = 0; k < n; k++) {
        if (x[3 + 2 * k] == otherwise) continue;
        i64 value = 0;
        const_int(c, x[2 + 2 * k], inst.type, &value);
        u64 bits = ti.bits >= 64 ? static_cast<u64>(value) : static_cast<u64>(value) & ((u64{1} << ti.bits) - 1);
        sorted[count++] = Case{bits, target_of(x[3 + 2 * k])};
    }
    std::sort(sorted, sorted + count, [](const Case& p, const Case& q) { return p.value < q.value; });
    u32 first_table = tables->count;
    gen_cases(c, r, spare, ti.size, other, sorted, 0, count, tables);
    for (u32 k = first_table; k < tables->count; k++) {
        Table* table = &(*tables)[k];
        u32 at = all_cases->count;
        all_cases->append(sorted + table->first, table->count);
        table->first = at;
    }
    for (u32 k = 0; k < stub_count; k++) {
        asm_bind(&c->a, stubs[k].label);
        gen_edge(c, stubs[k].block);
        jmp_to(&c->a, stubs[k].block);
    }
}

void gen_indirectbr(FnCg* c, const Inst& inst) {
    const u32* x = c->extra + inst.b;
    Reg r = use_reg(c, inst.a, T_PTR);
    // Every block it may go to is given its phis (in slots beside their homes, which a block that is
    // not taken does not miss).
    for (u32 k = 0; k < x[0]; k++) gen_edge(c, x[1 + k]);
    jmp_r(&c->a, r);
}

void gen_inst(FnCg* c, u32 i, const Inst& inst) {
    switch (inst.op) {
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: case OP_SHL: case OP_LSHR: case OP_ASHR:
        case OP_AND: case OP_OR: case OP_XOR:
            if (is_vector(c, inst.type)) gen_vector_binary(c, i, inst);
            else if (c->values[i].cls == C_MEM) gen_wide_binary(c, i, inst);
            else gen_binary(c, i, inst);
            break;
        case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FREM:
            if (is_vector(c, inst.type)) gen_vector_binary(c, i, inst);
            else gen_fp_binary(c, i, inst);
            break;
        case OP_FNEG:
            if (is_vector(c, inst.type)) gen_vector_fneg(c, i, inst);
            else gen_fneg(c, i, inst);
            break;
        case OP_FREEZE: gen_freeze(c, i, inst); break;
        case OP_ICMP: case OP_FCMP:
            if (is_vector(c, inst.type)) gen_vector_cmp(c, i, inst);
            else gen_cmp(c, i, inst);
            break;
        case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_FPTRUNC: case OP_FPEXT: case OP_FPTOUI: case OP_FPTOSI: case OP_UITOFP: case OP_SITOFP:
        case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST:
            if (inst.op == OP_BITCAST && (is_vector(c, inst.type) || is_vector(c, inst.b))) gen_bitcast(c, i, inst);
            else if (is_vector(c, inst.type)) gen_vector_cast(c, i, inst);
            else if (c->values[i].cls == C_MEM || type_info(c, inst.b).cls == C_MEM) gen_wide_cast(c, i, inst);
            else gen_cast(c, i, inst);
            break;
        case OP_ALLOCA: gen_alloca(c, i, inst); break;
        case OP_LOAD: gen_load(c, i, inst); break;
        case OP_STORE: gen_store(c, inst); break;
        case OP_PTRADD: gen_ptradd(c, i, inst); break;
        case OP_GEP: gen_gep(c, i, inst); break;
        case OP_SELECT: gen_select(c, i, inst); break;
        case OP_CALL: case OP_INVOKE: gen_call(c, i, inst); break;
        case OP_EXTRACTVALUE: gen_extractvalue(c, i, inst); break;
        case OP_INSERTVALUE: gen_insertvalue(c, i, inst); break;
        case OP_EXTRACTELEMENT: gen_extractelement(c, i, inst); break;
        case OP_INSERTELEMENT: gen_insertelement(c, i, inst); break;
        case OP_SHUFFLEVECTOR: gen_shuffle(c, i, inst); break;
        case OP_ATOMICRMW: gen_atomicrmw(c, i, inst); break;
        case OP_CMPXCHG: gen_cmpxchg(c, i, inst); break;
        case OP_FENCE:
            if ((inst.flags & MEM_ORDER) >> MEM_ORDER_SHIFT == AO_SEQ_CST && !(inst.flags & MEM_THREAD)) {
                static constexpr u8 mfence[] = {0x0F, 0xAE, 0xF0};
                x_bytes(&c->a, mfence, 3);
            }
            break;
        case OP_VA_ARG: gen_va_arg(c, i, inst); break;
        case OP_RET: gen_ret(c, inst); break;
        case OP_BR:
            gen_edge(c, inst.a);
            jump_to_block(c, inst.a);
            break;
        case OP_CONDBR: gen_condbr(c, inst); break;
        case OP_INDIRECTBR: gen_indirectbr(c, inst); break;
        case OP_UNREACHABLE: {
            // (A trap is not followed by another.)
            const Inst* before = i ? &c->insts[i - 1] : nullptr;
            if (!before || before->op != OP_CALL || !intrinsic_traps(called_intrinsic(c, reinterpret_cast<const CallWords*>(c->extra + before->a)))) ud2(&c->a);
            break;
        }
        case OP_CATCHSWITCH: case OP_CATCHPAD: case OP_CLEANUPPAD: case OP_CATCHRET: case OP_CLEANUPRET: gen_eh_inst(c, i, inst); break;
        default: cg_fail(c, "an instruction of kind %u", inst.op); break;
    }
}

// ---- the prologue and what is patched when the frame is known -------------------------------------

}  // namespace

constexpr Reg PUSH_ORDER[] = {RBP, R15, R14, R13, R12, RDI, RSI, RBX};  // (as LLVM's functions do)

u32 pushed_bytes(u32 saved) {
    u32 n = 0;
    for (Reg r : PUSH_ORDER) n += (saved & reg_bit(r)) ? 8 : 0;
    return n;
}

void pop_saved(Asm* a, u32 saved) {
    for (u32 k = sizeof(PUSH_ORDER); k-- > 0;) {
        if (saved & reg_bit(PUSH_ORDER[k])) pop_r(a, PUSH_ORDER[k]);
    }
}

void finish_frame(FnCg* c) {
    if (c->frame_known) return;
    c->frame_known = true;
    u32 xmms = static_cast<u32>(std::popcount(c->saved >> XMM0));
    if (xmms) {
        c->frame_size = static_cast<u32>(align_up(c->frame_size, 16));
        c->xmm_saves = c->frame_size;
        c->frame_size += 16 * xmms;
    }
    // At a call the stack pointer is a multiple of 16: the return address, the pushes and this add up to one.
    u32 pushed = 8 + pushed_bytes(c->saved);
    if (c->frame_size == 0 && !c->has_calls) return;
    c->stack_bytes = static_cast<u32>(align_up(c->frame_size + pushed, 16)) - pushed;
}

void emit_epilogue(FnCg* c) {
    c->spare_xmms = 0;  // (this one restores what is saved now: no more from here on)
    // The one at the end of the function knows the frame. One before a tail call does not: its
    // offsets are written as four bytes and filled in by write_function.
    Asm* a = &c->a;
    constexpr i32 LATER = 0x7FFFFF00;
    bool known = c->frame_known;
    // (A call that returns to an epilogue is taken for one that has left the function already, and no
    // handler is looked for.)
    if (c->eh && c->last_call == asm_at(a)) nops(a, 1);
    for (u32 left = c->saved >> XMM0, k = 0; left; left &= left - 1, k++) {
        x_rm(a, X_MOVAPS, static_cast<Reg>(XMM0 + std::countr_zero(left)), frame_mem(c, known ? static_cast<i32>(c->xmm_saves + 16 * k) : LATER));
        if (!known) c->epilogue_fields.push(EpilogueField{asm_at(a) - 4, k + 1});
    }
    if (c->dynamic_stack) {
        lea(a, RSP, mem_base(RBP, known ? static_cast<i32>(c->stack_bytes) : LATER));
    } else if (!known || c->stack_bytes) {
        alu_ri(a, ALU_ADD, 8, RSP, known ? static_cast<i32>(c->stack_bytes) : LATER);
    }
    if (!known) c->epilogue_fields.push(EpilogueField{asm_at(a) - 4, 0});
    pop_saved(a, c->saved);
}

namespace {

enum : u32 { UWOP_PUSH_NONVOL = 0, UWOP_ALLOC_LARGE = 1, UWOP_ALLOC_SMALL = 2, UWOP_SET_FPREG = 3, UWOP_SAVE_XMM128 = 8, UWOP_SAVE_XMM128_FAR = 9 };
void unwind_code(Unwind* u, u32 at, u32 op, u32 info) { u->codes[u->count++] = static_cast<u16>(at | op << 8 | info << 12); }
// (The operand of a code comes after it, and everything is reversed at the end: so it is pushed first, high half first.)
void unwind_operand(Unwind* u, u32 value) { u->codes[u->count++] = static_cast<u16>(value); }

}  // namespace

void write_prologue(FnCg* c, Asm* a, const Prologue& p, Unwind* u) {
    u32 size = p.stack_bytes, start = p.start;
    if (p.saves_arguments) {
        // (The caller left room for its first four arguments above the return address.)
        static constexpr Reg registers[] = {RCX, RDX, R8, R9};
        for (u32 k = 0; k < 4; k++) mov_mr(a, 8, mem_base(RSP, static_cast<i32>(8 + 8 * k)), registers[k]);
    }
    for (Reg r : PUSH_ORDER) {
        if (!(p.saved & reg_bit(r))) continue;
        push_r(a, r);
        unwind_code(u, asm_at(a) - start, UWOP_PUSH_NONVOL, r);
    }
    if (size) {
        if (size >= 4096) {
            // Touches every page on the way down, as Windows wants.
            mov_ri(a, RAX, size);
            call_ref(a, extern_ref(c, str_lit("__chkstk")));
            alu_rr(a, ALU_SUB, 8, RSP, RAX);
        } else {
            alu_ri(a, ALU_SUB, 8, RSP, static_cast<i32>(size));
        }
        if (size <= 128) {
            unwind_code(u, asm_at(a) - start, UWOP_ALLOC_SMALL, size / 8 - 1);
        } else if (size / 8 <= 0xFFFF) {
            unwind_operand(u, size / 8);
            unwind_code(u, asm_at(a) - start, UWOP_ALLOC_LARGE, 0);
        } else {
            unwind_operand(u, size >> 16);
            unwind_operand(u, size & 0xFFFF);
            unwind_code(u, asm_at(a) - start, UWOP_ALLOC_LARGE, 1);
        }
    }
    if (p.frame_pointer) {
        mov_rr(a, 8, RBP, RSP);
        unwind_code(u, asm_at(a) - start, UWOP_SET_FPREG, 0);
    }
    u32 at = p.xmm_saves;
    for (u32 left = p.saved >> XMM0; left; left &= left - 1, at += 16) {
        u32 n = static_cast<u32>(std::countr_zero(left));
        x_rm(a, X_MOVAPS_ST, static_cast<Reg>(XMM0 + n), mem_base(RSP, static_cast<i32>(at)));
        if (at / 16 <= 0xFFFF) {
            unwind_operand(u, at / 16);
            unwind_code(u, asm_at(a) - start, UWOP_SAVE_XMM128, n);
        } else {
            unwind_operand(u, at >> 16);
            unwind_operand(u, at & 0xFFFF);
            unwind_code(u, asm_at(a) - start, UWOP_SAVE_XMM128_FAR, n);
        }
    }
}

u32 store_unwind(Codegen* cg, const Unwind& u) {
    u32 first = cg->unwind.count;
    for (u32 k = u.count; k-- > 0;) cg->unwind.push(u.codes[k]);
    return first;
}

namespace {

struct Span { u32 start, end; };
UC_ASSERT_PLAIN_DATA(Span);

// Where the code of the blocks from position `first` to `last` is, now that loops were turned and blocks went to the end of
// the function: `spans`, with room for each block, in the order of the code. How many there are.
u32 spans_of(const FnCg* c, const u32* starts, u32 first, u32 last, Span* spans) {
    u32 count = 0;
    for (u32 k = first; k <= last; k++) {
        const u32 start = c->block_start[c->order[k]];
        const u32 next = *std::upper_bound(starts, starts + c->order_count + 1, start);
        const u32 end = start < c->body_end ? min_of(next, c->body_end) : next;
        if (start < end) spans[count++] = Span{start, end};
    }
    std::sort(spans, spans + count, [](const Span& x, const Span& y) { return x.start < y.start; });
    u32 kept = 0;
    for (u32 k = 0; k < count; k++) {
        if (kept && spans[k].start <= spans[kept - 1].end) spans[kept - 1].end = max_of(spans[kept - 1].end, spans[k].end);
        else spans[kept++] = spans[k];
    }
    return kept;
}

void patch32(Asm* a, u32 offset, u32 value) { memcpy(a->start + offset, &value, 4); }

// Where each variable of the program is, now that every block has its place. `shift`: the size of the prologue.
void write_var_places(FnCg* c, u32 shift) {
    const DebugVar* vars = c->m->debug_vars.data + c->f->first_debug_var;
    // The first byte of the epilogue too: a call may end the body, and in its caller's frame a debugger looks where the call returns to.
    const u32 end = c->is_turned ? asm_at(&c->a) : min_of(c->body_end + 1, asm_at(&c->a));
    u32* starts = nullptr;  // of the blocks, in the order of the code, and where it ends
    Span* spans = nullptr;
    if (c->is_turned && c->f->debug_var_count) {
        starts = push_array<u32>(c->scratch, u64{c->order_count} + 1);
        spans = push_array<Span>(c->scratch, c->order_count);
        for (u32 k = 0; k < c->order_count; k++) starts[k] = c->block_start[c->order[k]];
        starts[c->order_count] = asm_at(&c->a);
        std::sort(starts, starts + c->order_count);
    }
    for (u32 i = 0; i < c->f->debug_var_count; i++) {
        VarPlace place = {};
        place.node = vars[i].node;
        place.site = vars[i].site;
        place.reg = VAR_NOWHERE;
        bool near = vars[i].slot != DEBUG_VAR_NO_SLOT && (vars[i].slot & DEBUG_VAR_IN_CORO);
        if (vars[i].slot == DEBUG_VAR_NO_SLOT || (near && !is_value(c->f->coro_frame))) {
            c->cg->vars.push(place);
            continue;
        }
        const Value& v = c->values[near ? op_payload(c->f->coro_frame) - 1 : vars[i].slot];
        place.start = shift;
        place.end = shift + end;
        // (An alloca with neither a variable nor a fixed place is at an address found while the function runs.)
        i32 slot = (v.flags & (VF_LAZY | VF_DEAD)) == VF_LAZY ? v.slot : NO_SLOT;
        if (v.var && !(v.flags & (VF_LAZY | VF_DEAD))) {
            // In a register only between the blocks that use it: others may have the register elsewhere.
            const Var& var = c->vars[v.var];
            slot = var.slot;
            const bool in_register = var.reg != NO_REG && !var.gaps && var.first <= var.last;
            u32 count = in_register;
            Span only = {};
            if (in_register && c->is_turned) {
                count = spans_of(c, starts, var.first, var.last, spans);
                if (count) only = spans[0];
            } else if (in_register) {
                const u32 next = var.last + 1;
                only.start = c->block_start[c->order[var.first]];
                only.end = next < (c->parts.count ? c->parts[0].last : c->order_count) ? c->block_start[c->order[next]] : end;
            }
            if (count) {
                place.reg = var.reg;
                place.size = static_cast<u8>(type_info(c, var.type).store);
                place.is_float = var.cls == C_XMM;
                place.start = shift + only.start;
                place.end = shift + only.end;
            }
            if (count > 1 && !near) {
                place.reg = VAR_IN_RANGES;
                place.first_range = c->cg->var_ranges.count;
                place.range_count = count;
                for (u32 k = 0; k < count; k++) {
                    VarRange range = {};
                    range.var = i;
                    range.start = shift + spans[k].start;
                    range.end = shift + spans[k].end;
                    range.size = place.size;
                    range.reg = var.reg;
                    range.is_float = place.is_float;
                    c->cg->var_ranges.push(range);
                }
            }
        }
        if (near) {
            // (With the frame's address in the frame itself there is no way to say it: LLVM's linker drops the record for that.)
            place.is_near = place.reg != VAR_NOWHERE;
            place.offset = static_cast<i32>(vars[i].slot & ~DEBUG_VAR_IN_CORO);
        } else if (place.reg == VAR_NOWHERE && slot != NO_SLOT) {
            place.reg = VAR_IN_FRAME;
            place.offset = slot;
        }
        c->cg->vars.push(place);
    }
}

constexpr u32 NO_FIELD = ~0u;  // as Fixup::offset: the jump was left out; as ValueRange::last: there is none
constexpr u32 SHORT_BIT = 0x20000000;  // in Fixup::target, beside JUMP_BIT: the field is one byte
constexpr u32 DEAD_BIT = 0x10000000;   // and: nothing comes to this jump

u32 fixup_place(const FnCg* c, u32 target) {
    u32 index = target & ~(LABEL_BIT | JUMP_BIT | SHORT_BIT | DEAD_BIT);
    return (target & LABEL_BIT) ? c->a.labels[index] : c->block_start[index];
}

// Bytes of the body that become fewer, or, before a loop, sometimes more.
struct Edit {
    u32 end;           // of the bytes, as the body is
    u8 size, new_size;
    bool is_pad;
    bool returns;      // a jump to the epilogue, which is copied to where the jump is
    bool dead;         // a jump that nothing comes to
    u32 may_grow;      // how much the paddings and copied epilogues up to here can grow, all together
    i32 moved;         // how far what follows moves
};

// What the jump at `offset` of the body goes to, as in Fixup::target: 0 when there is another instruction (or a jump to block 0).
u32 jump_there(const FnCg* c, u32 offset) {
    const Asm& a = c->a;
    if (offset + 5 > asm_at(&a) || a.start[offset] != 0xE9) return 0;
    const Fixup *begin = a.fixups.data, *end = begin + a.fixups.count;
    const Fixup* next = std::lower_bound(begin, end, offset + 1, [](const Fixup& fix, u32 at) { return fix.offset < at; });
    return next != end && next->offset == offset + 1 && (next->target & JUMP_BIT) ? next->target & ~JUMP_BIT : 0;
}

// A jump to a jump goes to where that one does. (Not in a module nobody optimized: a breakpoint on a `break;` is on such a jump.)
void follow_jumps(FnCg* c) {
    constexpr u32 LONGEST_WAY = 8;  // (an endless loop of nothing but jumps has no end)
    for (Fixup& fix : c->a.fixups) {
        if (!(fix.target & JUMP_BIT)) continue;
        for (u32 n = 0; n < LONGEST_WAY; n++) {
            const u32 next = jump_there(c, fixup_place(c, fix.target));
            if (!next) break;
            fix.target = next | JUMP_BIT;
        }
    }
}

// Marks the jumps that nothing comes to any more, now that others go straight to where they go: those after a jump that no jump and
// no table has for its target.
void find_dead_jumps(FnCg* c, const Array<Table>& tables, const Array<Case>& cases) {
    if (c->eh || c->parts.count) return;
    for (u32 b = 0; b < c->f->block_count; b++) {
        if (c->block_flags[b] & BF_ADDRESS) return;
    }
    Array<Fixup*> found = {};
    found.init(c->scratch);
    u32 end = ~0u;  // of the jump before
    for (Fixup& fix : c->a.fixups) {
        if (!(fix.target & JUMP_BIT) || c->a.start[fix.offset - 1] != 0xE9) continue;
        if (fix.offset - 1 == end) found.push(&fix);
        end = fix.offset + 4;
    }
    if (!found.count) return;
    bool* wanted = push_array_zero<bool>(c->scratch, found.count);
    auto want = [&](u32 target) {
        const u32 at = fixup_place(c, target) + 1;
        Fixup** it = std::lower_bound(found.begin(), found.end(), at, [](const Fixup* fix, u32 offset) { return fix->offset < offset; });
        if (it != found.end() && (*it)->offset == at) wanted[it - found.begin()] = true;
    };
    for (const Fixup& fix : c->a.fixups) want(fix.target);
    for (const Case& one : cases) want(one.target);
    for (const Table& table : tables) want(table.otherwise);
    for (u32 n = 0; n < found.count; n++) {
        if (!wanted[n]) found[n]->target |= DEAD_BIT;
    }
}

// Whether a jump to `target` ends at `label`, there and then or after one more jump.
bool goes_to(const FnCg* c, u32 target, u32 label) {
    if ((target & ~JUMP_BIT) == label) return true;
    const u32 next = jump_there(c, fixup_place(c, target));
    return next && next == label;
}

}  // namespace

// Whether a call that a handler may be for returns to `offset`. Then nothing but what runs after it is to be there: an exception is
// taken for one of the call that starts at the address it came from, and for none where an epilogue does.
bool returns_at(const FnCg* c, u32 offset) {
    const EhCall *begin = c->eh_calls.data, *end = begin + c->eh_calls.count;
    const EhCall* call = std::lower_bound(begin, end, offset, [](const EhCall& x, u32 at) { return x.end < at; });
    return call != end && call->end == offset;
}

namespace {

// Jumps are written with a distance of four bytes, since most go to code that is not there yet. Now that
// all of it is, those that go less than 128 bytes get the form with one, and everything after them moves up. The code
// goes `after` a prologue of that many bytes, so where a loop starts at a multiple of LOOP_ALIGN is known only now.
// A jump to an epilogue of a few bytes becomes the epilogue.
void shorten_jumps(FnCg* c, u32 after) {
    Asm* a = &c->a;
    constexpr u32 SHORT_EPILOGUE = 10;  // (three registers restored and the frame given back)
    const u32 epilogue = a->labels[c->epilogue & ~LABEL_BIT], epilogue_size = c->body_end == epilogue ? c->epilogue_end - epilogue : ~0u;
    const bool copied = epilogue_size <= SHORT_EPILOGUE && c->epilogue_used && !c->eh && !c->parts.count && !c->epilogue_fields.count;
    Edit* edits = push_array<Edit>(c->scratch, u64{a->fixups.count} + c->pads.count);
    u32 count = 0, pad = 0, may_grow = 0;
    auto add_pads = [&](u32 before) {
        for (; pad < c->pads.count && c->pads[pad].offset < before; pad++) {
            u32 size = c->pads[pad].size;
            may_grow += LOOP_ALIGN - 1 - size;
            edits[count++] = Edit{c->pads[pad].offset + size, static_cast<u8>(size), static_cast<u8>(size), true, false, false, may_grow, 0};
        }
    };
    for (const Fixup& fix : a->fixups) {
        if (!(fix.target & JUMP_BIT)) continue;
        add_pads(fix.offset);
        u8 size = a->start[fix.offset - 1] == 0xE9 ? 5 : 6;
        // (Not the last of them, which is left out or a jump to the next bytes.)
        const bool dead = (fix.target & DEAD_BIT) != 0;
        const bool returns = !dead && copied && size == 5 && fix.offset + 4 != epilogue && goes_to(c, fix.target, c->epilogue);
        if (returns && epilogue_size > size) may_grow += epilogue_size - size;
        edits[count++] = Edit{fix.offset + 4, size, size, false, returns, dead, may_grow, 0};
    }
    if (count == pad) return;
    add_pads(~0u);
    auto edits_before = [&](u32 offset) {
        return static_cast<u32>(std::upper_bound(edits, edits + count, offset, [](u32 at, const Edit& e) { return at < e.end; }) - edits);
    };
    // A jump is short if it is when no other one is, and the paddings it goes over are as large as they get.
    u32 k = 0;
    bool any = false;
    for (Fixup& fix : a->fixups) {
        if (!(fix.target & JUMP_BIT)) continue;
        while (edits[k].is_pad) k++;
        Edit* e = &edits[k++];
        u32 to = fixup_place(c, fix.target), n = edits_before(to);
        u32 next = e->end;
        for (u32 d = k; d < count && edits[d].dead && edits[d].end - edits[d].size == next; d++) next = edits[d].end;
        // One to what comes next is left out. (Not after a call that may throw: handlers go by the address it returns to.)
        if (e->dead || (e->size == 5 && (to == e->end || to == next) && !returns_at(c, e->end - e->size))) {
            fix.offset = NO_FIELD;
            e->new_size = 0;
            any = true;
            continue;
        }
        if (e->returns) {
            fix.offset = NO_FIELD;
            e->new_size = static_cast<u8>(epilogue_size);
            any = true;
            continue;
        }
        u32 grown = n ? edits[n - 1].may_grow : 0;
        bool is_short = to >= e->end ? to - e->end + (grown - e->may_grow) <= 127 : e->end - e->size + 2 - to + (e->may_grow - grown) <= 128;
        if (!is_short) continue;
        fix.target |= SHORT_BIT;
        fix.offset -= e->size - 5;  // (the field comes after one byte now)
        e->new_size = 2;
        any = true;
    }
    if (!any && (!c->pads.count || after % LOOP_ALIGN == 0)) return;

    u32 size = asm_at(a), done = 0;
    u8* old = push_array<u8>(c->scratch, size);
    memcpy(old, a->start, size);
    a->p = a->start;
    auto copy_to = [&](u32 end) {
        for (u32 n = 0; done < end; done += n) {
            n = min_of(end - done, 4096u);
            while (static_cast<u64>(a->limit - a->p) < n) asm_grow(a);
            memcpy(a->p, old + done, n);
            a->p += n;
        }
    };
    for (u32 i = 0; i < count; i++) {
        Edit* e = &edits[i];
        if (e->is_pad) {
            copy_to(e->end - e->size);
            pad_nops(a, (0u - (after + asm_at(a))) & (LOOP_ALIGN - 1));
            done = e->end;
        } else if (e->returns) {
            copy_to(e->end - e->size);
            asm_room(a);
            memcpy(a->p, old + epilogue, epilogue_size);
            a->p += epilogue_size;
            done = e->end;
        } else if (e->new_size != e->size) {
            u32 from = e->end - e->size;
            copy_to(from);
            if (e->new_size) {
                asm_room(a);
                put8(a, e->size == 5 ? 0xEB : 0x70 | (old[from + 1] & 15));
                put8(a, 0);
            }
            done = e->end;
        }
        e->moved = static_cast<i32>(asm_at(a)) - static_cast<i32>(done);
    }
    copy_to(size);

    auto moved = [&](u32 offset) {
        u32 n = edits_before(offset);
        return n ? offset + static_cast<u32>(edits[n - 1].moved) : offset;
    };
    for (u32 b = 0; b < c->f->block_count; b++) c->block_start[b] = moved(c->block_start[b]);
    for (u32& label : a->labels) label = label == ~0u ? label : moved(label);
    for (Fixup& fix : a->fixups) fix.offset = fix.offset == NO_FIELD ? NO_FIELD : moved(fix.offset);
    for (CodeReloc& reloc : a->relocs) reloc.offset = moved(reloc.offset);
    for (u32& offset : a->incoming) offset = moved(offset);
    for (EpilogueField& field : c->epilogue_fields) field.offset = moved(field.offset);
    for (FnPart& part : c->parts) {
        part.start = moved(part.start);
        part.end = moved(part.end);
    }
    for (EhCall& call : c->eh_calls) {
        call.start = moved(call.start);
        call.end = moved(call.end - 1) + 1;  // (not after the padding that may follow it)
    }
    for (EscapedSlot& r : c->recovers) r.at = moved(r.at);
    c->body_end = moved(c->body_end);
    c->epilogue_end = moved(c->epilogue_end);
    if (c->places) {
        for (ValueRange& range : c->places->ranges) {
            range.start = moved(range.start);
            range.end = moved(range.end);
            if (range.last != NO_FIELD) range.last = moved(range.last);
        }
    }
    // (A line whose only code was a jump that was left out is gone too.)
    u32 lines = 0;
    for (const LineEntry& entry : c->lines) {
        const LineEntry line = {moved(entry.offset), entry.loc};
        if (lines && c->lines[lines - 1].offset == line.offset) lines--;
        c->lines[lines++] = line;
    }
    while (lines && c->lines[lines - 1].offset >= asm_at(a)) lines--;
    c->lines.truncate(lines);
}

// Joins the prologue and the body, fills in what waited for the frame's size, and appends the
// function to the module's code.
void write_function(FnCg* c, const Array<Table>& tables, const Array<Case>& cases) {
    Codegen* cg = c->cg;
    Asm* a = &c->a;
    Asm prologue = {};
    asm_begin(&prologue, &cg->prologue_code, c->scratch);
    Unwind unwind = {};
    // (No more than this many bytes can be between the tests and the returns, whatever the jumps and the paddings come to.)
    write_early_tests(c, &prologue, asm_at(a) + 5 * a->fixups.count + 3 * LOOP_ALIGN * c->pads.count + pushed_bytes(c->saved) / 4 + 7 + 16 * c->early_count <= 127 && !(c->saved >> XMM0));
    const u32 tests_size = asm_at(&prologue);
    write_prologue(c, &prologue, Prologue{tests_size, c->saved, c->stack_bytes, c->xmm_saves, c->saves_arguments, c->dynamic_stack}, &unwind);
    u32 prologue_size = asm_at(&prologue) - tests_size;
    // (Inline assembly may count on where its bytes are: jumps stay as they are. Loops are at a multiple of LOOP_ALIGN in the body then.)
    if (c->keeps_places && c->aligned) pad_nops(&prologue, (0u - asm_at(&prologue)) & (LOOP_ALIGN - 1));
    u32 shift = asm_at(&prologue);
    if (!c->keeps_places) {
        place_code(c);
        if (!keeps_variables(c)) {
            follow_jumps(c);
            find_dead_jumps(c, tables, cases);
        }
        shorten_jumps(c, shift);
    }
    // Tables go after the code, four bytes for each value: how far its block is from the table.
    u32 body_size = asm_at(a);
    u32 own_size = c->parts.count ? c->parts[0].end : body_size;
    write_early_ways(c, a, prologue.start, shift);
    if (tables.count) {
        while (asm_at(a) & 3) int3(a);
        for (const Table& table : tables) {
            asm_bind(a, table.label);
            u32 base = asm_at(a);
            u64 lowest = cases[table.first].value;
            u32 next = 0;
            for (u64 value = lowest; next < table.count; value++) {
                u32 target = table.otherwise;
                if (cases[table.first + next].value == value) target = cases[table.first + next++].target;
                asm_room(a);
                put32(a, ((target & LABEL_BIT) ? a->labels[target & ~LABEL_BIT] : c->block_start[target]) - base);
            }
        }
    }
    for (const Fixup& fix : a->fixups) {
        if (fix.offset == NO_FIELD) continue;
        u32 to = fixup_place(c, fix.target);
        if (fix.target & SHORT_BIT) a->start[fix.offset] = static_cast<u8>(to - (fix.offset + 1));
        else patch32(a, fix.offset, to - (fix.offset + 4));
    }
    for (const EpilogueField& field : c->epilogue_fields) {
        patch32(a, field.offset, field.what ? c->xmm_saves + 16 * (field.what - 1) : c->stack_bytes);
        // (Without a frame there is nothing to add to the stack pointer: a nop of the same seven bytes.)
        if (!field.what && !c->stack_bytes && !c->dynamic_stack) memcpy(a->start + field.offset - 3, "\x0F\x1F\x80", 3);
    }
    u32 above = c->stack_bytes + 8 + pushed_bytes(c->saved);
    for (u32 offset : a->incoming) {
        u32 disp = 0;
        memcpy(&disp, a->start + offset, 4);
        patch32(a, offset, disp + above);
    }
    u32 size = asm_at(a);

    FunctionCode out = {};
    out.function = static_cast<u32>(c->f - c->m->functions.data);
    while (cg->code.count & 15) cg->code.push(0xCC);
    out.code = cg->code.count;
    out.code_size = shift + size;
    cg->code.append(prologue.start, shift);
    cg->code.append(a->start, size);
    // (Tables are four-byte aligned from the start of the body: only their speed depends on it.)
    out.first_reloc = cg->relocs.count;
    cg->relocs.append(prologue.relocs.data, prologue.relocs.count);
    for (CodeReloc reloc : a->relocs) {
        reloc.offset += shift;
        cg->relocs.push(reloc);
    }
    out.reloc_count = cg->relocs.count - out.first_reloc;
    out.first_part = cg->parts.count;
    if (unwind.count || c->eh) {
        CodePart part = {};
        part.start = tests_size;
        part.end = shift + own_size;
        part.first_unwind = store_unwind(cg, unwind);
        part.unwind_count = static_cast<u8>(unwind.count);
        part.prologue_size = static_cast<u8>(prologue_size);
        if (c->dynamic_stack) part.frame_register = RBP;
        part.handler = c->eh == EH_CXX ? PART_TABLE : c->eh == EH_SEH ? PART_WORDS : PART_PLAIN;
        cg->parts.push(part);
    }
    if (c->eh) write_eh_tables(c, shift, &out);
    out.part_count = cg->parts.count - out.first_part;
    out.first_line = cg->lines.count;
    // (The function starts on its first line. The jumps are on the lines of what asks.)
    auto add_early = [&](u32 offset, u32 inst) {
        const u32 loc = c->locs[inst];
        // (Two that return the same are one, on the line of the first.)
        if (cg->lines.count > out.first_line && cg->lines.last().offset >= offset) return;
        if (loc && c->m->debug_locs.data[loc].line) cg->lines.push(LineEntry{offset, loc});
    };
    for (u32 k = 0; k < c->early_count && c->lines.count; k++) add_early(c->early[k].jump, c->early[k].at);
    for (const LineEntry& line : c->lines) cg->lines.push(LineEntry{shift + line.offset, line.loc});
    for (u32 k = 0; k < c->early_count && c->lines.count; k++) add_early(shift + c->early[k].start, c->early[k].ret);
    out.line_count = cg->lines.count - out.first_line;
    out.first_var = cg->vars.count;
    if (c->lines.count) {
        write_var_places(c, shift);
        if (c->places) {
            write_var_ranges(c, shift, out.first_var);
            write_var_constants(c, out.first_var);
        }
    }
    out.var_count = cg->vars.count - out.first_var;
    out.frame_size = c->stack_bytes;
    out.pushed_size = pushed_bytes(c->saved);
    out.frame_flags = (c->dynamic_stack ? FRAME_POINTER | FRAME_ALLOCA : 0u) | (c->calls_setjmp ? u32{FRAME_SETJMP} : 0u) | (c->has_asm ? u32{FRAME_ASM} : 0u);
    for (const EscapedSlot& r : c->recovers) cg->recovers.push(EscapedSlot{r.symbol, r.index, out.code + shift + r.at});
    for (u32 b = 0; b < c->f->block_count; b++) {
        if (c->block_flags[b] & BF_ADDRESS) cg->labels.push(BlockLabel{c->f->symbol, b, shift + c->block_start[b]});
    }
    cg->functions.push(out);
}

void find_address_taken_blocks(Module* m, Codegen* cg) {
    for (const ConstAddr& addr : m->addrs) {
        if (addr.block) cg->taken_blocks.push(BlockLabel{addr.symbol, addr.block - 1, 0});
        if (addr.minus_block) cg->taken_blocks.push(BlockLabel{addr.minus, addr.minus_block - 1, 0});
    }
    for (const RareReloc& rare : m->rare_relocs) {
        if (rare.addr.block) cg->taken_blocks.push(BlockLabel{rare.addr.symbol, rare.addr.block - 1, 0});
        if (rare.addr.minus_block) cg->taken_blocks.push(BlockLabel{rare.addr.minus, rare.addr.minus_block - 1, 0});
    }
}

bool returns_twice_name(Str name) {
    return name_is(name, "setjmp") || name_is(name, "_setjmp") || name_is(name, "_setjmpex") || name_is(name, "sigsetjmp") ||
           name_is(name, "__sigsetjmp") || name_is(name, "savectx") || name_is(name, "vfork") || name_is(name, "getcontext");
}

// What decides the shape of the frame, looked for before anything is placed in it.
void scan_calls(FnCg* c) {
    Module* m = c->m;
    for (u32 i = 0; i < c->f->inst_count; i++) {
        const Inst& inst = c->insts[i];
        if (inst.op == OP_ALLOCA && inst.a) {
            i64 n = 0;
            if (!const_int(c, inst.a, inst.b, &n)) c->dynamic_stack = true;
        }
        if (inst.op != OP_CALL && inst.op != OP_INVOKE) continue;
        const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
        if (const Str* text = called_asm(c, call)) {
            c->has_asm = true;
            scan_inline_asm(c, inst, call, reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS), *text);
        }
        if ((op_kind(call->callee) == OPK_GLOBAL && returns_twice_name(symbol_name(m, op_payload(call->callee)))) ||
            (call->fn_attrs && (m->fn_attrs[call->fn_attrs].flags & FA_RETURNS_TWICE))) {
            c->returns_twice = c->calls_setjmp = true;
        }
        if (inst.flags & CALL_FORWARDS_VARARGS) c->forwards_arguments = true;
        // (llvm.eh.sjlj.longjmp brings back rsp and rbp alone, so the function restores all the others.)
        Str name = op_kind(call->callee) == OPK_GLOBAL ? symbol_name(m, op_payload(call->callee)) : Str{};
        if (name_starts(name, "llvm.eh.") && (name_is(name, "llvm.eh.sjlj.setjmp") || name_is(name, "llvm.eh.unwind.init"))) {
            for (Reg r : PUSH_ORDER) c->saved |= reg_bit(r);
            for (u32 r = XMM6; r <= XMM15; r++) c->saved |= reg_bit(static_cast<Reg>(r));
            if (name_is(name, "llvm.eh.sjlj.setjmp")) c->returns_twice = true;
        }
    }
}

// The code from line_from to here is of the line of `loc`.
void add_line(FnCg* c, u32 loc) {
    if (!c->lines.count || c->lines.last().loc != loc) c->lines.push(LineEntry{c->line_from, loc});
    c->line_from = asm_at(&c->a);
}

// Instruction `i` has been generated. Code of instructions without a line goes with what is before it in
// its block, or, at the start of the block, with what comes next.
void note_line(FnCg* c, u32 i) {
    u32 loc = c->locs[i];
    if (loc && !c->m->debug_locs.data[loc].line) loc = 0;
    if (loc && c->insts[i].op == OP_RET && c->m->debug_locs.data[loc].line >= c->m->debug_locs.data[c->ret_loc].line) c->ret_loc = loc;
    if (asm_at(&c->a) == c->line_from) return;
    if (loc) {
        add_line(c, loc);
        c->block_has_line = true;
    } else if (c->block_has_line) {
        c->line_from = asm_at(&c->a);
    }
}

// After the blocks of the function itself: the code that returns. When funclets follow, which may take
// more of the frame, its size is filled in later.
void end_function_part(FnCg* c) {
    c->line_from = c->body_end = asm_at(&c->a);
    asm_bind(&c->a, c->epilogue);
    if (c->epilogue_used) {
        emit_epilogue(c);
        ret(&c->a);
        if (c->ret_loc) add_line(c, c->ret_loc);
    } else {
        int3(&c->a);
    }
    c->epilogue_end = asm_at(&c->a);
    if (c->parts.count) c->parts[0].end = asm_at(&c->a);
}

constexpr i64 MOST_STEP = 1 << 20;

// The number of loads at the start of a function that does nothing but fetch another through its first argument and go on to
// it with everything as it came (what a pointer to a virtual member function points to), or 0. The code needs rax alone.
u32 count_steps(FnCg* c) {
    if (c->f->block_count != 1 || c->f->arg_count != 1 || c->insts[0].type != T_PTR || c->insts[0].a) return 0;
    const Inst* call = &c->insts[c->f->inst_count - 2];
    if (c->f->inst_count < 4 || call->op != OP_CALL || call->sub != TAIL_MUSTTAIL || !(call->flags & CALL_FORWARDS_VARARGS)) return 0;
    const CallWords* words = reinterpret_cast<const CallWords*>(c->extra + call->a);
    const CallArg* first = reinterpret_cast<const CallArg*>(c->extra + call->a + CALL_WORDS);
    const u32 last = c->f->inst_count - 3;
    if (words->arg_count != 1 || first->value != op_value(1) || first->attrs || words->callee != op_value(last + 1) || c->insts[last].op != OP_LOAD) return 0;
    u32 steps = 0;
    for (u32 i = 1; i <= last; i++) {
        const Inst& inst = c->insts[i];
        i64 n = 0;
        if (inst.a != op_value(i)) return 0;
        if (inst.op == OP_LOAD && inst.type == T_PTR && !(inst.flags & MEM_VOLATILE)) steps++;
        else if (inst.op != OP_PTRADD || !const_int(c, inst.b, T_I64, &n) || n < -MOST_STEP || n > MOST_STEP) return 0;
    }
    return steps;
}

void gen_steps(FnCg* c) {
    i64 offset = 0;
    Reg from = RCX;
    for (u32 i = 1; i + 2 < c->f->inst_count; i++) {
        const Inst& inst = c->insts[i];
        if (inst.op == OP_PTRADD) {
            i64 n = 0;
            const_int(c, inst.b, T_I64, &n);
            offset += n;
            continue;
        }
        mov_rm(&c->a, 8, RAX, mem_base(from, static_cast<i32>(offset)));
        from = RAX;
        offset = 0;
    }
    x_rr(&c->a, 0xFF, 4, RAX);
}

// `again`: it failed for want of registers that were lent, and `lend` now says to lend fewer.
bool gen_function(Codegen* cg, Module* m, u32 index, FnCg* keep, CodegenError* error, Lending* lend, bool* again) {
    arena_reset(&cg->scratch);
    FnCg c = {};
    c.cg = cg;
    c.m = m;
    c.f = &m->functions[index];
    c.insts = m->insts.data + c.f->first_inst;
    c.blocks = m->blocks.data + c.f->first_block;
    c.extra = m->extra.data + c.f->first_extra;
    c.scratch = &cg->scratch;
    c.types = keep->types;
    c.type_capacity = keep->type_capacity;
    c.error = error;
    c.lend = *lend;
    c.temps = TEMP_GPRS | TEMP_XMMS;
    c.sret_slot = c.forward_slot = NO_SLOT;
    for (u32 k = 0; k < 2; k++) {
        c.free_slots[k].init(c.scratch);
        c.dead_slots[k].init(c.scratch);
    }
    c.aliases.init(c.scratch);
    c.loaded_from.init(c.scratch);
    c.epilogue_fields.init(c.scratch);
    c.parts.init(c.scratch);
    c.eh_calls.init(c.scratch);
    c.recovers.init(c.scratch);
    c.lines.init(c.scratch);
    c.pads.init(c.scratch);
    c.inner_loops.init(c.scratch);
    c.traps.init(c.scratch);
    if (c.f->subprogram && m->inst_locs.count) c.locs = m->inst_locs.data + c.f->first_inst;
    c.passed.init(c.scratch);
    c.away.init(c.scratch);
    c.last_call = ~0u;
    Array<Table> tables = {};
    tables.init(c.scratch);
    Array<Case> cases = {};
    cases.init(c.scratch);
    asm_begin(&c.a, &cg->body_code, c.scratch);

    scan_calls(&c);
    c.outgoing = c.frame_size = outgoing_size(&c);
    // A naked function is its assembly and nothing else, which has a stack frame if it wants one.
    bool naked = m->fn_attrs[m->symbols[c.f->symbol].attrs].flags & FA_NAKED;
    if (!c.f->personality) drop_address_casts(&c);  // (else once it is known which part of the function each is in)
    if (!naked && !keeps_variables(&c)) find_early_ways(&c);
    analyze(&c);
    const u32 steps = c.forwards_arguments ? count_steps(&c) : 0;
    naked |= steps != 0;
    if (naked) {
        c.dynamic_stack = c.has_calls = false;
        c.saved = c.outgoing = c.frame_size = 0;
    }
    if (c.dynamic_stack) c.saved |= reg_bit(RBP);
    // (A funclet saves what it uses itself, and longjmp brings no register back.)
    if (!naked && !c.returns_twice && !c.parts.count) c.spare_xmms = SAVED_XMMS & ~c.saved;
    for (const BlockLabel& taken : cg->taken_blocks) {
        if (taken.symbol == c.f->symbol) c.block_flags[taken.block] |= BF_ADDRESS;
    }
    c.epilogue = asm_label(&c.a);
    // The phis that live in the frame have their places before anything jumps to them.
    for (u32 k = 0; k < c.order_count && !c.failed; k++) {
        const Block& b = c.blocks[c.order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count && c.insts[i].op == OP_PHI; i++) {
            Value* v = &c.values[i];
            if (v->flags & VF_DEAD) continue;
            if (v->cls == C_MEM) {
                u32 cell = static_cast<u32>(align_up(type_info(&c, c.insts[i].type).cell, 16));
                v->slot = frame_alloc(&c, (c.block_flags[c.order[k]] & BF_SHADOW) ? 2 * cell : cell, 16);
            }
            v->flags |= VF_IN_MEM;
        }
    }
    // The function itself is generated before its funclets, so it may use what one of them makes before
    // that has been seen: such values have their places from the start too.
    for (u32 k = c.parts.count ? c.parts[0].last : c.order_count; k < c.order_count && !c.failed; k++) {
        const Block& b = c.blocks[c.order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            Value* v = &c.values[i];
            if (!(v->flags & VF_CROSS) || (v->flags & (VF_DEAD | VF_LAZY | VF_FOLDED)) || c.insts[i].op == OP_PHI) continue;
            if (v->cls == C_MEM) v->slot = frame_alloc(&c, type_info(&c, inst_result_type(m, c.f, &c.insts[i])).cell, 16);
            else if (home_reg(&c, v) != NO_REG) continue;
            v->flags |= VF_IN_MEM;
        }
    }
    if (c.locs && c.f->debug_note_count && !c.failed) c.places = find_noted_values(&c);
    if (c.eh && !c.failed) number_states(&c);
    if (!c.failed && !naked) gen_arguments(&c);
    c.part_end = c.parts.count ? c.parts[0].last : c.order_count;
    for (c.at = 0; c.at < c.order_count && !c.failed; c.at++) {
        c.block = c.order[c.at];
        if (c.block_flags[c.block] & BF_PASSED) {
            c.block_start[c.block] = asm_at(&c.a);
            continue;
        }
        c.line_from = asm_at(&c.a);
        c.block_has_line = false;
        if (c.at == c.part_end) {
            if (c.part == 0) end_function_part(&c);
            else c.parts[c.part].end = asm_at(&c.a);
            c.part++;
            c.line_from = asm_at(&c.a);
            c.part_end = c.parts[c.part].last;
            enter_block(&c);
            begin_funclet(&c);
        }
        if (c.block_flags[c.block] & BF_LOOP) {
            u32 at = asm_at(&c.a), size = (0u - at) & (LOOP_ALIGN - 1);
            c.pads.push(LoopPad{at, size});
            pad_nops(&c.a, size);
            c.aligned = true;
            c.line_from = asm_at(&c.a);  // (a breakpoint on the loop's first line is hit in every round)
        }
        c.block_start[c.block] = asm_at(&c.a);
        c.a.copied = nullptr;
        if (c.at) enter_block(&c);
        if (c.eh) enter_pad(&c);
        if ((c.block_flags[c.block] & BF_SHADOW) && terminator(&c, c.block).op != OP_CATCHSWITCH) gen_phis_shadow(&c, c.block);
        const Block& b = c.blocks[c.block];
        if (c.loop_consts.count) enter_loop_consts(&c);
        if (steps) {
            gen_steps(&c);
            if (c.locs) note_line(&c, c.f->inst_count - 2);
            break;
        }
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count && !c.failed; i++) {
            const Inst& inst = c.insts[i];
            if (c.places) follow_values(&c, i);
            if ((c.block_flags[c.block] & BF_LOOP_CONSTS) && i + 1 == b.first_inst + b.inst_count) load_loop_consts(&c);
            c.inst = i;
            if (c.skip) {
                c.skip--;
                continue;
            }
            if (inst.op == OP_ARG || inst.op == OP_PHI || (c.values[i].flags & (VF_DEAD | VF_LAZY | VF_FOLDED | VF_DEFERRED))) continue;
            if (inst.op == OP_SWITCH) gen_switch(&c, inst, &tables, &cases);
            else gen_inst(&c, i, inst);
            if (c.locs) note_line(&c, i);
            end_inst(&c);
            // (The callee returns for this function: the ret after the call has nothing to do.)
            if (inst.op == OP_CALL && (inst.sub == TAIL_MUSTTAIL || inst.sub == TAIL_LAST)) break;
        }
        if (c.places) follow_values(&c, END_OF_BLOCK);
    }
    if (!c.failed) {
        // A block that is never reached but whose address is taken starts where the function ends.
        for (u32 b = 0; b < c.f->block_count; b++) {
            if (c.position[b] == ~0u) c.block_start[b] = asm_at(&c.a);
        }
        if (naked && (c.frame_size || c.saved)) cg_fail(&c, "a naked function with something in it that needs a frame");
        if (c.part) {
            c.parts[c.part].end = asm_at(&c.a);
            finish_frame(&c);
        } else {
            finish_frame(&c);
            end_function_part(&c);
        }
        if (!c.failed && cg->twice && !lend->made_once) {
            restore_early_ways(&c);
            keep->types = c.types;
            keep->type_capacity = c.type_capacity;
            lend->made_once = 1;
            *again = true;
            return false;
        }
        if (!c.failed) write_function(&c, tables, cases);
    }
    keep->types = c.types;
    keep->type_capacity = c.type_capacity;
    restore_early_ways(&c);
    if (c.failed) error->function = index;
    *again = c.out_of_registers && lend->registers != 0;
    if (*again && c.lent_in_part) lend->not_in_part = 1;  // (first without those)
    else if (*again && lend->full_count < MOST_FULL) lend->full[lend->full_count++] = c.at ? c.at - 1 : 0;  // (the loop had gone on by one)
    else if (*again) lend->registers = 0;
    return !c.failed;
}

// Where llvm.localrecover finds a slot of another function: known now that all are generated.
bool fill_recovered(Codegen* cg, Module* m, CodegenError* error) {
    if (!cg->recovers.count) return true;
    auto before = [](const EscapedSlot& x, const EscapedSlot& y) { return x.symbol != y.symbol ? x.symbol < y.symbol : x.index < y.index; };
    std::sort(cg->escaped.begin(), cg->escaped.end(), before);
    for (const EscapedSlot& r : cg->recovers) {
        const EscapedSlot* slot = std::lower_bound(cg->escaped.begin(), cg->escaped.end(), r, before);
        if (slot == cg->escaped.end() || before(r, *slot)) {
            error->function = m->symbols[r.symbol].body;
            snprintf(error->message, sizeof(error->message), "llvm.localrecover of a slot its function does not have");
            return false;
        }
        memcpy(cg->code.data + r.at, &slot->at, 4);
    }
    return true;
}

}  // namespace

// ---- the module -----------------------------------------------------------------------------------

bool codegen_init(Codegen* cg) {
    static constexpr const char* names[] = {"code", "code relocations", "unwind codes", "function code", "constant pool", "constants", "constant relocations", "extern names", "block labels", "function parts", "exception tables", "exception relocations", "line numbers", "variables' places", "variables' ranges"};
    for (u32 i = 0; i < 15; i++) {
        if (!arena_init(&cg->arenas[i], {.reserve_size = gigabytes(4), .name = names[i]})) return false;
    }
    if (!arena_init(&cg->misc, {.reserve_size = gigabytes(4), .name = "code generator"}) ||
        !arena_init(&cg->scratch, {.reserve_size = gigabytes(16), .commit_chunk = megabytes(1), .name = "code generator scratch"}) ||
        !arena_init(&cg->body_code, {.reserve_size = gigabytes(4), .name = "function body"}) ||
        !arena_init(&cg->prologue_code, {.reserve_size = megabytes(1), .name = "function prologue"})) {
        return false;
    }
    codegen_reset(cg);
    return true;
}

void codegen_destroy(Codegen* cg) {
    for (Arena& arena : cg->arenas) arena_destroy(&arena);
    arena_destroy(&cg->misc);
    arena_destroy(&cg->scratch);
    arena_destroy(&cg->body_code);
    arena_destroy(&cg->prologue_code);
    *cg = Codegen{};
}

void codegen_reset(Codegen* cg) {
    for (Arena& arena : cg->arenas) arena_reset(&arena);
    arena_reset(&cg->misc);
    arena_reset(&cg->scratch);
    cg->code.init(&cg->arenas[0]);
    cg->relocs.init(&cg->arenas[1]);
    cg->unwind.init(&cg->arenas[2]);
    cg->functions.init(&cg->arenas[3]);
    cg->pool.init(&cg->arenas[4]);
    cg->pool_data.init(&cg->arenas[5]);
    cg->pool_relocs.init(&cg->arenas[6]);
    cg->externs.init(&cg->arenas[7]);
    cg->labels.init(&cg->arenas[8]);
    cg->parts.init(&cg->arenas[9]);
    cg->eh_words.init(&cg->arenas[10]);
    cg->eh_relocs.init(&cg->arenas[11]);
    cg->lines.init(&cg->arenas[12]);
    cg->vars.init(&cg->arenas[13]);
    cg->var_ranges.init(&cg->arenas[14]);
    cg->escaped.init(&cg->misc);
    cg->recovers.init(&cg->misc);
    cg->taken_blocks.init(&cg->misc);
    cg->intrinsics.init(&cg->misc);
    cg->pool_index.init(&cg->misc);
}

bool codegen_module(Codegen* cg, Module* m, CodegenError* error) {
    find_address_taken_blocks(m, cg);
    find_intrinsics(m, cg);
    cg->site_blocks = m->debug_notes.count ? push_array_zero<SiteBlocks>(&cg->misc, m->debug_sites.count) : nullptr;
    FnCg keep = {};
    for (u32 i = 1; i < m->functions.count; i++) {
        const u32 escaped = cg->escaped.count;
        // (A block that has too few registers is made again with all of its own, the others as they were.)
        Lending lend = {};
        lend.registers = LENT;
        bool made = false, again = true;
        while (again) {
            cg->escaped.truncate(escaped);
            made = gen_function(cg, m, i, &keep, error, &lend, &again);
        }
        if (!made) return false;
    }
    return fill_recovered(cg, m, error);
}

}  // namespace uc::be
