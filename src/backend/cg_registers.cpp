// Which variables have a register of their own, and which one.
//
// The variables that matter most choose first. One that is a value has its register only where it is
// live, to the instruction: from what makes it, along every way to each use, and nowhere else. The
// way back from a use stops at a block that was reached before, so a variable costs as many steps as
// there are blocks it is live in. What the program changes itself (an alloca) has its register for
// whole blocks, from the first that uses it to the last: what a debugger is told, and what a load
// that is still to be used may read.
//
// Two values may share a register although one is made where the other ends: at an instruction that
// reads everything before it writes its result, and where a phi is given that very value. Each value
// asks for the register of such a neighbour first, so a loop's counter, its next value and the phi
// they come from are one register, and nothing is copied on the way around.
#include "backend/cg.h"

#include <algorithm>
#include <bit>

namespace uc::be {

namespace {

constexpr u32 LENT = reg_bit(RDX) | reg_bit(R8) | reg_bit(R9) | reg_bit(R10);
constexpr u32 MOST_VARS = 512;  // past the few hundred that matter most, no register is looked for

// Instructions of one block, both ends included, that a register is taken for.
struct Piece {
    u32 first, last, var, next;
    u32 way;  // for a phi that is only written there, on the way to its block: that block's position + 1
};
// Instructions of the block at `position` where the variable at hand is live.
struct Part { u32 position, first, last, way; };

struct Registers {
    FnCg* c;
    const VarUse* uses;      // by variable, those of n at first_use[n] to first_use[n + 1]
    u32* first_use;
    u32* first_pred;         // by position: where its predecessors start in `preds`, one more at the end
    u32* preds;              // positions
    Stretches stretches;     // whole blocks a register is taken for
    Array<Piece> pieces;
    u32* piece_heads;        // by position
    u32* busy;               // by position: registers with a piece there
    // Of the variable at hand.
    u32 stamp;               // one for each time its parts are looked for
    u32* seen;               // by position: the last stamp with which a variable was live at the start of the block
    u32* end;                // and to where in it
    Array<u32> work;
    Array<Part> parts;
};

// What phi `phi` gets from `block`.
Operand phi_given(const FnCg* c, u32 phi, u32 block) {
    const Inst& inst = c->insts[phi];
    const u32* x = c->extra + inst.a;
    for (u32 e = 0; e < inst.b; e++) {
        if (x[2 * e + 1] == block) return x[2 * e];
    }
    return 0;
}

u32 last_of(const FnCg* c, u32 position) {
    const Block& b = c->blocks[c->order[position]];
    return b.first_inst + b.inst_count - 1;
}
u32 first_of(const FnCg* c, u32 position) { return c->blocks[c->order[position]].first_inst; }

void find_preds(Registers* r) {
    FnCg* c = r->c;
    r->first_pred = push_array_zero<u32>(c->scratch, u64{c->order_count} + 2);
    u32 count = 0;
    for (u32 k = 0; k < c->order_count; k++) {
        visit_successors(c, terminator(c, c->order[k]), [&](u32 to) { r->first_pred[c->position[to] + 2]++; count++; });
    }
    for (u32 k = 2; k < c->order_count + 2; k++) r->first_pred[k] += r->first_pred[k - 1];
    r->preds = push_array<u32>(c->scratch, count + 1);
    for (u32 k = 0; k < c->order_count; k++) {
        visit_successors(c, terminator(c, c->order[k]), [&](u32 to) { r->preds[r->first_pred[c->position[to] + 1]++] = k; });
    }
}

// Whether the phis of the block at `to` are written after the jump at the end of the one at `from` has chosen that way:
// not when there is no choice, and not when they are written before it (to a loop's start) or for other blocks as well.
bool written_on_the_way(const FnCg* c, u32 from, u32 to) {
    const Inst& t = terminator(c, c->order[from]);
    if (t.op != OP_CONDBR || t.b == t.type || to <= from) return false;
    // (What the phis are given is read there. An address or a load that is made only then reads more than it says.)
    const Block& b = c->blocks[c->order[to]];
    for (u32 i = b.first_inst; c->insts[i].op == OP_PHI; i++) {
        const Operand o = phi_given(c, i, c->order[from]);
        if (!is_value(o)) continue;
        const u8 op = c->insts[op_payload(o) - 1].op;  // (these two may be another name for a register)
        if ((c->values[op_payload(o) - 1].flags & (VF_FOLDED | VF_LAZY | VF_DEFERRED)) || op == OP_TRUNC || op == OP_ZEXT) return false;
    }
    return true;
}

// Fills `parts` with where variable `n`, a value, is live.
void find_parts_of(Registers* r, u32 n) {
    FnCg* c = r->c;
    const u32 inst = c->vars[n].inst, home = c->position[c->block_of[inst]];
    const bool phi = c->insts[inst].op == OP_PHI;
    // (A phi and an argument are there when their block starts.)
    const u32 made = phi || inst < c->f->arg_count ? first_of(c, home) : inst;
    u32 made_end = made;
    r->parts.clear();
    r->work.clear();
    r->stamp++;
    auto live_in = [&](u32 position, u32 to) {
        if (r->seen[position] == r->stamp) {
            r->end[position] = max_of(r->end[position], to);
            return;
        }
        r->seen[position] = r->stamp;
        r->end[position] = to;
        r->work.push(position);
        r->parts.push(Part{position, 0, 0, 0});
    };
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
        const VarUse& use = r->uses[k];
        if (use.position == home && use.at >= made) made_end = max_of(made_end, use.at);
        else live_in(use.position, use.at);
    }
    while (r->work.count) {
        u32 position = r->work.pop();
        for (u32 k = r->first_pred[position]; k < r->first_pred[position + 1]; k++) {
            u32 from = r->preds[k];
            if (from == home) made_end = last_of(c, home);
            else live_in(from, last_of(c, from));
        }
    }
    for (Part& part : r->parts) {
        part.first = first_of(c, part.position);
        part.last = r->end[part.position];
    }
    r->parts.push(Part{home, made, made_end, 0});
    if (!phi) return;
    // It is written at the end of each block that leads to it.
    for (u32 k = r->first_pred[home]; k < r->first_pred[home + 1]; k++) {
        u32 from = r->preds[k], at = last_of(c, from);
        bool there = from == home ? made_end == at : r->seen[from] == r->stamp && r->end[from] == at;
        if (!there) r->parts.push(Part{from, at, at, written_on_the_way(c, from, home) ? home + 1 : 0});
    }
}

// Whether variable m, which has its register, is live where the block at `position` starts.
bool is_live_in(const Registers* r, u32 m, u32 position) {
    for (u32 k = r->piece_heads[position]; k; k = r->pieces[k].next) {
        if (r->pieces[k].var == m && r->pieces[k].first == first_of(r->c, position)) return true;
    }
    return false;
}

// Whether a phi of the block at `to` is given variable n's value by the one at `from`.
bool gives(const FnCg* c, u32 n, u32 from, u32 to) {
    const Block& b = c->blocks[c->order[to]];
    for (u32 i = b.first_inst; c->insts[i].op == OP_PHI; i++) {
        if (phi_given(c, i, c->order[from]) == op_value(c->vars[n].inst + 1)) return true;
    }
    return false;
}

// Whether the instruction has read its operands when it writes its result, if that goes to a register.
bool reads_first(FnCg* c, u32 i) {
    const Inst& inst = c->insts[i];
    if (inst.op >= OP_ADD && inst.op <= OP_BITCAST && (is_vector(c, inst.type) || (inst.op >= OP_TRUNC && is_vector(c, inst.b)))) {
        return (inst.op >= OP_FADD && inst.op <= OP_FDIV) || inst.op == OP_ADD || inst.op == OP_SUB || inst.op == OP_AND || inst.op == OP_OR || inst.op == OP_XOR;
    }
    switch (inst.op) {
        case OP_PTRADD: case OP_GEP: case OP_LOAD: case OP_FREEZE: return true;
        case OP_SELECT: return !is_vector(c, c->extra[inst.b + 2]);
        case OP_CALL: {
            const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
            return !called_intrinsic(c, call) && !called_asm(c, call);
        }
        default: return inst.op >= OP_ADD && inst.op <= OP_BITCAST;
    }
}

// Whether phi `phi` is given the value `value` at instruction `at`, the end of a block.
bool is_given(const FnCg* c, u32 phi, u32 value, u32 at) {
    const Inst& inst = c->insts[phi];
    if (inst.op != OP_PHI) return false;
    const u32* x = c->extra + inst.a;
    for (u32 e = 0; e < inst.b; e++) {
        const Block& from = c->blocks[x[2 * e + 1]];
        if (from.first_inst + from.inst_count - 1 == at) return x[2 * e] == op_value(value + 1);
    }
    return false;
}

// Whether variables n and m can have one register although both are live at `at`, where n starts to be and m ends.
bool may_meet(FnCg* c, u32 n, u32 m, u32 at) {
    const u32 made = c->vars[n].inst, ends = c->vars[m].inst;
    return made == at ? c->insts[at].op != OP_PHI && at >= c->f->arg_count && reads_first(c, at) : is_given(c, made, ends, at);
}

// The registers of `set` that something else is in where the variable at hand is live.
u32 taken_registers(Registers* r, u32 n, u32 set) {
    FnCg* c = r->c;
    u32 taken = 0;
    for (const Part& part : r->parts) {
        if (!(r->busy[part.position] & set & ~taken)) continue;
        for (u32 k = r->piece_heads[part.position]; k; k = r->pieces[k].next) {
            const Piece& piece = r->pieces[k];
            u32 bit = reg_bit(c->vars[piece.var].reg);
            if (!(bit & set) || (bit & taken)) continue;
            u32 first = max_of(part.first, piece.first), last = min_of(part.last, piece.last);
            if (first > last) continue;
            if (first == last && part.first == first && piece.last == first && may_meet(c, n, piece.var, first)) continue;
            if (first == last && piece.first == first && part.last == first && may_meet(c, piece.var, n, first)) continue;
            // (A phi written on one way out of the block, and what only another way needs.)
            if (part.way != piece.way) {
                if (part.way && piece.way) continue;
                const u32 way = max_of(part.way, piece.way) - 1, needed = part.way ? piece.var : n;
                const bool live = part.way ? is_live_in(r, needed, way) : r->seen[way] == r->stamp;
                if (!live && !gives(c, needed, part.position, way)) continue;
            }
            taken |= bit;
        }
    }
    for (u32 left = set & ~taken; left; left &= left - 1) {
        u32 reg = static_cast<u32>(std::countr_zero(left));
        for (u32 s = r->stretches.heads[reg]; s && !(taken & (1u << reg)); s = r->stretches.list[s].next) {
            for (const Part& part : r->parts) {
                if (part.position >= r->stretches.list[s].first && part.position <= r->stretches.list[s].last) taken |= 1u << reg;
            }
        }
    }
    return taken;
}
u32 taken_registers(Registers* r, u32 first, u32 last, u32 set) {
    u32 taken = 0;
    for (u32 left = set; left; left &= left - 1) {
        u32 reg = static_cast<u32>(std::countr_zero(left));
        for (u32 s = r->stretches.heads[reg]; s; s = r->stretches.list[s].next) {
            if (r->stretches.list[s].first <= last && first <= r->stretches.list[s].last) taken |= 1u << reg;
        }
    }
    if (r->busy) {
        for (u32 k = first; k <= last; k++) taken |= r->busy[k];
    }
    return taken & set;
}

// The registers of variables that become this one, or that it becomes.
u32 wanted_registers(const Registers* r, u32 n) {
    const FnCg* c = r->c;
    u32 wanted = 0;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
        u32 other = r->uses[k].other;
        if (other && c->vars[other].reg != NO_REG) wanted |= reg_bit(c->vars[other].reg);
    }
    return wanted;
}

void sort_uses(Registers* r, Slice<const VarUse> uses) {
    FnCg* c = r->c;
    u32 n = c->vars.count;
    r->first_use = push_array_zero<u32>(c->scratch, u64{n} + 2);
    for (const VarUse& use : uses) r->first_use[use.var + 2]++;
    for (u32 k = 2; k < n + 2; k++) r->first_use[k] += r->first_use[k - 1];
    VarUse* sorted = push_array<VarUse>(c->scratch, uses.count + 1);
    for (const VarUse& use : uses) sorted[r->first_use[use.var + 1]++] = use;
    r->uses = sorted;
}

// Which of the lendable registers the code for an instruction may use without asking for them: all, if it is a call
// or done with one; those the processor or the code generator names; or none.
u32 registers_named(FnCg* c, const Inst& inst) {
    switch (inst.op) {
        case OP_BR: case OP_CONDBR: case OP_SWITCH: case OP_UNREACHABLE: case OP_RET: case OP_PHI: case OP_ARG: case OP_GEP: case OP_PTRADD:
        case OP_LOAD: case OP_STORE: case OP_EXTRACTVALUE: case OP_INSERTVALUE:
            return 0;
        case OP_ALLOCA: return c->dynamic_stack ? LENT : 0;
        case OP_CALL: {
            const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
            const u32 which = called_intrinsic(c, call);
            if (intrinsic_ignores_arguments(which)) return 0;
            const u32 kind = which && call->arg_count ? intrinsic_lane_kind(which) : u32{LN_NONE};
            if (kind == LN_NONE) return LENT;
            const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
            const TyInfo ti = type_info(c, args->type);
            if (ti.kind == TY_FLOAT || ti.kind == TY_DOUBLE) return kind == LN_FABS || kind == LN_COPYSIGN || kind == LN_SQRT || kind == LN_FMULADD ? 0 : LENT;
            if (ti.kind != TY_INT || ti.cls != C_GPR) return LENT;
            if ((ti.bits == 32 || ti.bits == 64) && kind == LN_CTPOP && has_feature(c, FA_POPCNT)) return 0;
            i64 poison = 0;
            if ((ti.bits == 32 || ti.bits == 64) && (kind == LN_CTTZ || kind == LN_CTLZ) && const_int(c, args[1].value, args[1].type, &poison) && poison) return 0;
            return reg_bit(RDX) | reg_bit(R8);
        }
        case OP_SELECT: return is_vector(c, inst.type) ? LENT : 0;
        default: break;
    }
    if (inst.op < OP_ADD || inst.op > OP_BITCAST) return LENT;
    const TyInfo ti = type_info(c, inst.type);
    if (ti.cls == C_MEM || ti.kind == TY_HALF || inst.op == OP_FREM) return LENT;
    if (ti.kind == TY_VECTOR) return inst.op < OP_FADD || inst.op > OP_FDIV ? LENT : 0;
    if (inst.op >= OP_UDIV && inst.op <= OP_SREM) return reg_bit(RDX);
    if (inst.op < OP_TRUNC) return 0;
    const TyInfo from = type_info(c, inst.b);
    return from.cls == C_MEM || from.kind == TY_HALF || from.kind == TY_VECTOR ? LENT : 0;
}

// By position: the registers of temporaries that variables may have there. (What is left is enough for
// any instruction in such a block; where one needs more after all, the function is made again with none lent in that block.)
u32* find_lendable(FnCg* c) {
    u32* lendable = push_array<u32>(c->scratch, c->order_count);
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        // (Until the function's own arguments are in their places some may be in rdx, r8 and r9.)
        u32 set = k ? c->lend.registers : c->lend.registers & reg_bit(R10);
        for (u32 n = 0; n < c->lend.full_count; n++) {
            if (c->lend.full[n] == k) set = 0;
        }
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count && set; i++) set &= ~registers_named(c, c->insts[i]);
        // (One more than the temporaries want, for the result of the instruction at hand.)
        for (Reg r : {RDX, R8, R9, R10}) {
            if (static_cast<u32>(std::popcount(set)) + c->temporaries[k] + 1 > 6) set &= ~reg_bit(r);
        }
        lendable[k] = set;
    }
    return lendable;
}

// The registers of `set` that are free wherever variable `n` is live, which is in `parts` then.
u32 free_registers(Registers* r, u32 n, u32 set, const u32* lendable) {
    find_parts_of(r, n);
    for (const Part& p : r->parts) {
        if (set & LENT) set &= ~LENT | (lendable ? lendable[p.position] : 0);
    }
    return set ? set & ~taken_registers(r, n, set) : 0;
}

// Those of `set`, which are free for variable `n`, that are free as well for the variables that become it, or that it
// becomes, as far as those have no register yet: with one for all, nothing is copied from one to the next.
u32 shared_registers(Registers* r, u32 n, u32 set, const u32* lendable) {
    constexpr u32 MOST = 4;
    FnCg* c = r->c;
    u32 looked = 0, last = 0;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1] && looked < MOST && std::popcount(set) > 1; k++) {
        const u32 other = r->uses[k].other;
        if (!other || other == n || other == last || c->vars[other].reg != NO_REG || c->vars[other].only_wanted) continue;
        last = other;
        looked++;
        if (const u32 both = free_registers(r, other, set, lendable)) set = both;
    }
    if (looked) find_parts_of(r, n);
    return set;
}

}  // namespace

bool take_stretch(Stretches* s, Reg r, u32 first, u32 last) {
    for (u32 k = s->heads[r]; k; k = s->list[k].next) {
        if (s->list[k].first <= last && first <= s->list[k].last) return false;
    }
    s->heads[r] = s->list.push(Stretch{first, last, s->heads[r]});
    return true;
}

void choose_registers(FnCg* c, Slice<const VarUse> uses, bool exact, Slice<const Loop> loops) {
    u32 n = c->vars.count;
    // The callee-saved registers, those that need no REX prefix first.
    // Then three that calls change, for what is not live at any.
    static constexpr Reg general[] = {RBX, RSI, RDI, RBP, R14, R15, R12, R13, R9, R10, R8, RDX};
    static constexpr Reg vector[] = {XMM6, XMM7, XMM8, XMM9, XMM10, XMM11, XMM12, XMM13, XMM14, XMM15};
    Registers registers = {};
    Registers* r = &registers;
    r->c = c;
    struct Ranked { u32 weight, var; };
    Ranked* ranked = push_array<Ranked>(c->scratch, n);
    u32 count = 0;
    bool values = false;
    for (u32 k = 1; k < n; k++) {
        ranked[count++] = Ranked{c->vars[k].only_wanted ? 0 : c->vars[k].weight, k};
        values |= !c->vars[k].is_alloca;
    }
    std::sort(ranked, ranked + count, [](const Ranked& x, const Ranked& y) { return x.weight != y.weight ? x.weight > y.weight : x.var < y.var; });
    r->stretches.list.init(c->scratch);
    r->stretches.list.push(Stretch{});
    exact = exact && values;
    u32* lendable = nullptr;
    u32 lent = 0;
    if (exact) {
        sort_uses(r, uses);
        find_preds(r);
        r->pieces.init(c->scratch);
        r->pieces.push(Piece{});
        r->piece_heads = push_array_zero<u32>(c->scratch, c->order_count);
        r->busy = push_array_zero<u32>(c->scratch, c->order_count);
        r->seen = push_array_zero<u32>(c->scratch, c->order_count);
        r->end = push_array<u32>(c->scratch, c->order_count);
        r->work.init(c->scratch);
        r->parts.init(c->scratch);
        if (c->lend.registers) lendable = find_lendable(c);
    }
    for (u32 k = 0; k < count; k++) {
        const u32 var = ranked[k].var;
        Var* v = &c->vars[var];
        // (Those that are only wanted come last. Without its phi's register such a value is no variable.)
        if (v->only_wanted) c->values[v->inst].var = 0;
        if (k >= MOST_VARS && !v->only_wanted) continue;
        // (A coroutine's variables are found from the address of its frame, by its code and by a debugger, so
        // that is in a register also when funclets use it. Nothing changes it.)
        bool doubled = v->part == SEVERAL_PARTS && is_value(c->f->coro_frame) && v->inst == op_payload(c->f->coro_frame) - 1 &&
                       !c->part_of[c->block_of[v->inst]];
        u32 last = doubled ? min_of(v->last, c->parts[0].last - 1) : v->last;
        // What more than one part uses is in the frame, where each finds it. So is a variable of the
        // program that only a funclet uses: it may expect what it was when the funclet last ran.
        u32 part = v->part == NO_PART || doubled ? 0 : v->part;
        if (part == SEVERAL_PARTS || (part && v->is_alloca)) continue;
        u32* saved = saved_registers(c, part);
        Slice<const Reg> order = v->cls == C_XMM ? Slice<const Reg>{vector, 10} : Slice<const Reg>{general, 12};
        u32 set = 0;
        u32 set_to_save = 0;  // a register not used yet costs a save and a restore
        for (Reg reg : order) {
            if (reg == RBP && (c->dynamic_stack || part)) continue;
            if (reg_bit(reg) & LENT) {
                if (lendable && !v->is_alloca) set |= reg_bit(reg);
                continue;
            }
            if (!(*saved & reg_bit(reg))) {
                if (v->weight < 4) continue;
                set_to_save |= reg_bit(reg);
            }
            set |= reg_bit(reg);
        }
        const bool pieces = exact && !v->is_alloca;
        if (pieces) {
            if (v->only_wanted) set &= wanted_registers(r, var);
            if (!set) continue;
            set = free_registers(r, var, set, lendable);
        } else {
            set &= ~taken_registers(r, v->first, last, set);
        }
        if (!set) continue;
        if (u32 wanted = pieces ? wanted_registers(r, var) & set : 0) {
            set = wanted;
        } else {
            if (pieces) set = shared_registers(r, var, set, lendable);
            if (set & ~set_to_save) set &= ~set_to_save;
        }
        for (Reg reg : order) {
            if (!(set & reg_bit(reg))) continue;
            v->reg = reg;
            break;
        }
        v->doubled = doubled;
        *saved |= reg_bit(v->reg) & ~LENT;
        if (v->only_wanted) {
            v->only_wanted = false;
            c->values[v->inst].var = var;
            c->values[v->inst].flags |= VF_CROSS;
        }
        if (!pieces) {
            take_stretch(&r->stretches, v->reg, v->first, last);
            continue;
        }
        v->first = ~0u;
        v->last = 0;
        for (const Part& p : r->parts) {
            r->piece_heads[p.position] = r->pieces.push(Piece{p.first, p.last, var, r->piece_heads[p.position], p.way});
            r->busy[p.position] |= reg_bit(v->reg);
            v->first = min_of(v->first, p.position);
            v->last = max_of(v->last, p.position);
        }
        // (Each block it is live in is there once, but for one a phi is both live in and written at the end of.)
        v->gaps = v->last - v->first + 1 > r->parts.count;
        lent |= reg_bit(v->reg) & LENT;
    }
    if (lent) {
        c->lent = r->busy;
        c->temps &= ~(lent & c->lent[0]);
    }
    // (Constants are kept in what is left, for whole loops.)
    for (u32 k = 1; k < n && loops.count; k++) {
        const Var& v = c->vars[k];
        if (exact && !v.is_alloca && v.reg != NO_REG && v.cls == C_XMM) {
            r->stretches.heads[v.reg] = r->stretches.list.push(Stretch{v.first, v.last, r->stretches.heads[v.reg]});
        }
    }
    choose_loop_consts(c, loops, &r->stretches);
}

}  // namespace uc::be
