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

constexpr u32 LENT = reg_bit(R9) | reg_bit(R10);
constexpr u32 MOST_VARS = 512;  // past the few hundred that matter most, no register is looked for

// Instructions of one block, both ends included, that a register is taken for.
struct Piece { u32 first, last, var, next; };
// Instructions of the block at `position` where the variable at hand is live.
struct Part { u32 position, first, last; };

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
    u32* seen;               // by position: the last variable that was live at the start of the block
    u32* end;                // and to where in it
    Array<u32> work;
    Array<Part> parts;
};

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
    auto live_in = [&](u32 position, u32 to) {
        if (r->seen[position] == n) {
            r->end[position] = max_of(r->end[position], to);
            return;
        }
        r->seen[position] = n;
        r->end[position] = to;
        r->work.push(position);
        r->parts.push(Part{position, 0, 0});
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
    r->parts.push(Part{home, made, made_end});
    if (!phi) return;
    // It is written at the end of each block that leads to it.
    for (u32 k = r->first_pred[home]; k < r->first_pred[home + 1]; k++) {
        u32 from = r->preds[k], at = last_of(c, from);
        bool there = from == home ? made_end == at : r->seen[from] == n && r->end[from] == at;
        if (!there) r->parts.push(Part{from, at, at});
    }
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

// Whether code for the instruction may use any register for its own purposes, not only those it asks for: a call,
// and what is done with a call or with registers the processor names (but for rax, rcx, rdx and r8).
bool needs_all(FnCg* c, const Inst& inst) {
    switch (inst.op) {
        case OP_BR: case OP_CONDBR: case OP_SWITCH: case OP_UNREACHABLE: case OP_RET: case OP_PHI: case OP_ARG: case OP_GEP: case OP_PTRADD:
        case OP_LOAD: case OP_STORE: case OP_EXTRACTVALUE: case OP_INSERTVALUE:
            return false;
        case OP_ALLOCA: return c->dynamic_stack;
        case OP_CALL: return !intrinsic_ignores_arguments(called_intrinsic(c, reinterpret_cast<const CallWords*>(c->extra + inst.a)));
        case OP_SELECT: return is_vector(c, inst.type);
        default: break;
    }
    if (inst.op < OP_ADD || inst.op > OP_BITCAST) return true;
    const TyInfo ti = type_info(c, inst.type);
    if (ti.cls == C_MEM || ti.kind == TY_HALF || inst.op == OP_FREM) return true;
    if (ti.kind == TY_VECTOR) return inst.op < OP_FADD || inst.op > OP_FDIV;
    if (inst.op < OP_TRUNC) return false;
    const TyInfo from = type_info(c, inst.b);
    return from.cls == C_MEM || from.kind == TY_HALF || from.kind == TY_VECTOR;
}

// By position: the registers of temporaries that variables may have there. (The four that are left are enough for
// any instruction in such a block; one that needs more after all has the function made again without.)
u32* find_lendable(FnCg* c) {
    u32* lendable = push_array<u32>(c->scratch, c->order_count);
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        // (Until the function's own arguments are in their places one may be in r9.)
        u32 set = k ? reg_bit(R9) | reg_bit(R10) : reg_bit(R10);
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count && set; i++) {
            if (needs_all(c, c->insts[i])) set = 0;
        }
        lendable[k] = set;
    }
    return lendable;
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
    // Then two that calls change, for what is not live at any.
    static constexpr Reg general[] = {RBX, RSI, RDI, RBP, R14, R15, R12, R13, R9, R10};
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
        if (c->lend) lendable = find_lendable(c);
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
        Slice<const Reg> order = v->cls == C_XMM ? Slice<const Reg>{vector, 10} : Slice<const Reg>{general, 10};
        u32 set = 0;
        u32 set_to_save = 0;  // a register not used yet costs a save and a restore
        for (Reg reg : order) {
            if (reg == RBP && (c->dynamic_stack || part)) continue;
            if (reg == R9 || reg == R10) {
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
            const u32 wanted = wanted_registers(r, var);
            if (v->only_wanted) set &= wanted;
            if (!set) continue;
            find_parts_of(r, var);
            for (const Part& p : r->parts) {
                if (set & LENT) set &= ~LENT | (lendable ? lendable[p.position] : 0);
            }
        }
        if (!set) continue;
        set &= ~(pieces ? taken_registers(r, var, set) : taken_registers(r, v->first, last, set));
        if (!set) continue;
        if (u32 wanted = pieces ? wanted_registers(r, var) & set : 0) set = wanted;
        else if (set & ~set_to_save) set &= ~set_to_save;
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
            r->piece_heads[p.position] = r->pieces.push(Piece{p.first, p.last, var, r->piece_heads[p.position]});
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
