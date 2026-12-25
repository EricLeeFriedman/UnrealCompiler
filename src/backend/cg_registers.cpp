// Which variables have a register of their own, and which one.
//
// The variables that matter most choose first. One that is a value has its register only where it is
// live, to the instruction: from what makes it, along every way to each use, and nowhere else. The
// way back from a use stops at a block that was reached before, so a variable costs as many steps as
// there are blocks it is live in. What the program changes itself (an alloca) has its register for
// whole blocks, from the first that uses it to the last: what a debugger is told, and what a load
// that is still to be used may read. In code that nobody optimized it keeps it to the function's end, where a debugger may
// still ask for it.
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

constexpr u32 LENT_GPRS = reg_bit(RAX) | reg_bit(RCX) | reg_bit(RDX) | reg_bit(R8) | reg_bit(R9) | reg_bit(R10);
constexpr u32 LENT_XMMS = reg_bit(XMM0) | reg_bit(XMM1) | reg_bit(XMM2) | reg_bit(XMM3) | reg_bit(XMM4);
constexpr u32 LENT = LENT_GPRS | LENT_XMMS;
constexpr u32 WORTH_SAVING = 2 * ONE_RUN;  // accesses of what a register is saved and restored for, which are two themselves
constexpr u32 MOST_SHARED = 64;  // that are looked at for a register in some of their blocks
constexpr u32 MOST_VARS = 512;  // past the few hundred that matter most, no register is looked for

// Instructions of the block at `position` where the variable at hand is live.
struct Part { u32 position, first, last, way; };

struct Registers {
    FnCg* c;
    const VarUse* uses;      // by variable, those of n at first_use[n] to first_use[n + 1]
    u32* first_use;
    u32* first_pred;         // by position: where its predecessors start in `preds`, one more at the end
    u32* preds;              // positions
    Stretches stretches;     // whole blocks a register is taken for
    Array<VarPiece> pieces;
    u32* piece_heads;        // by position
    u32* busy;               // by position: registers with a piece there
    // Of the variable at hand.
    u32 stamp;               // one for each time its parts are looked for
    u32* seen;               // by position: the last stamp with which a variable was live at the start of the block
    u32* end;                // and to where in it
    Array<u32> work;
    Array<Part> parts;
    Array<u32> calls;        // instructions: those that change every lendable register, but only once they have read their operands
    u32* keep_back;          // by position: how many lendable registers its temporaries need, and in the upper half how many xmm registers
    u32* needed;             // by position: the registers of arguments whose variables are live there
    u32 waiting;             // of these, those of variables whose turn is to come
    u32* first_call;         // by position: where its calls start in `calls`, one more at the end
    u32* exchanges;   // by position: the only instruction in the block that names rax, if that is a compare-exchange
    // What is in registers when the function starts.
    u32 arguments[4];        // the variables of the first four arguments, or 0
    u32 argument_count;
    u32 full;                // the registers with arguments
    u8* tried;               // by variable: its turn has come
    u32 kept;                // of these, those of arguments that have no variable, or may end up without, and stay there until they are used
};

// Where the function's arguments are when it starts.
void find_arguments(Registers* r) {
    FnCg* c = r->c;
    r->full = r->kept = LENT & ~reg_bit(RAX) & ~reg_bit(R10);  // (when it is not as simple as that)
    r->argument_count = 0;
    if (!arguments_are_simple(c)) return;
    r->full = r->kept = 0;
    for (u32 k = 0; k < c->f->arg_count && k < 4; k++) {
        const Value& v = c->values[k];
        r->arguments[r->argument_count++] = v.uses ? v.var : 0;
        if (!v.uses) continue;
        const u32 bit = reg_bit(v.cls == C_XMM ? ARG_XMM[k] : ARG_GPR[k]);
        r->full |= bit;
        if (!v.var || c->vars[v.var].only_wanted) r->kept |= bit;
    }
}

// The register variable `n` is in when the function starts, if it is such an argument.
Reg arrives_in(const Registers* r, u32 n) {
    const u32 inst = r->c->vars[n].inst;
    if (inst >= r->argument_count || !n || r->arguments[inst] != n) return NO_REG;
    return r->c->vars[n].cls == C_XMM ? ARG_XMM[inst] : ARG_GPR[inst];
}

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
// Where what is live when the block ends ends: after the last instruction if that is an invoke, which is a call.
u32 end_of(const FnCg* c, u32 position) {
    const u32 last = last_of(c, position);
    return last + (c->insts[last].op == OP_INVOKE);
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
bool written_on_the_way(FnCg* c, u32 from, u32 to) {
    const Inst& t = terminator(c, c->order[from]);
    if (t.op != OP_CONDBR || t.b == t.type || to <= from) return false;
    // (What the phis are given is read there. An address or a load that is made only then reads more than it says.)
    const Block& b = c->blocks[c->order[to]];
    for (u32 i = b.first_inst; c->insts[i].op == OP_PHI; i++) {
        const Operand o = phi_given(c, i, c->order[from]);
        if (!is_value(o)) continue;
        const Inst& given = c->insts[op_payload(o) - 1];
        const Value& v = c->values[op_payload(o) - 1];
        // (These two may be another name for a register, but not where they are needed in other blocks or with zeros above them.)
        const bool name = may_be_name(given) && !(v.flags & VF_CROSS) && v.size <= type_info(c, given.type).size;
        if ((v.flags & (VF_FOLDED | VF_LAZY | VF_DEFERRED)) || name) return false;
    }
    return true;
}

// Fills `parts` with where variable `n`, a value, is live. Of a function in several parts only the one it has a register in:
// each funclet saves the registers it changes, and finds what others use too in the frame.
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
            if (from == home) made_end = end_of(c, home);
            else live_in(from, end_of(c, from));
        }
    }
    for (Part& part : r->parts) {
        part.first = first_of(c, part.position);
        part.last = r->end[part.position];
    }
    r->parts.push(Part{home, made, made_end, 0});
    if (c->part_of) {
        const u32 own = c->vars[n].part >= SEVERAL_PARTS ? 0 : c->vars[n].part;
        u32 kept = 0;
        for (const Part& part : r->parts) {
            if (c->part_of[c->order[part.position]] == own) r->parts[kept++] = part;
        }
        r->parts.truncate(kept);
    }
    if (!phi) return;
    // It is written at the end of each block that leads to it.
    for (u32 k = r->first_pred[home]; k < r->first_pred[home + 1]; k++) {
        u32 from = r->preds[k], at = end_of(c, from);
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

}  // namespace

bool reads_first(FnCg* c, u32 i) {
    const Inst& inst = c->insts[i];
    if (inst.op >= OP_ADD && inst.op <= OP_BITCAST && (is_vector(c, inst.type) || (inst.op >= OP_TRUNC && is_vector(c, inst.b)))) {
        return (inst.op >= OP_FADD && inst.op <= OP_FDIV) || inst.op == OP_ADD || inst.op == OP_SUB || inst.op == OP_AND || inst.op == OP_OR || inst.op == OP_XOR;
    }
    switch (inst.op) {
        case OP_PTRADD: case OP_GEP: case OP_LOAD: case OP_FREEZE: return true;
        case OP_SELECT: return !is_vector(c, c->extra[inst.b + 2]);
        case OP_CALL: case OP_INVOKE: {
            const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
            return !called_intrinsic(c, call) && !called_asm(c, call);
        }
        default: return inst.op >= OP_ADD && inst.op <= OP_BITCAST;
    }
}

namespace {

// Whether phi `phi` is given the value `value` at `at`, the end of the block at `position`.
bool is_given(const FnCg* c, u32 phi, u32 value, u32 position, u32 at) {
    const Inst& inst = c->insts[phi];
    if (at != end_of(c, position)) return false;
    const u32* x = c->extra + inst.a;
    for (u32 e = 0; e < inst.b; e++) {
        if (x[2 * e + 1] == c->order[position]) return x[2 * e] == op_value(value + 1);
    }
    return false;
}

// Whether variables n and m can have one register although both are live at `at`, where n starts to be and m ends.
bool may_meet(FnCg* c, u32 n, u32 m, u32 position, u32 at) {
    const u32 made = c->vars[n].inst, ends = c->vars[m].inst;
    if (c->insts[made].op == OP_PHI) return is_given(c, made, ends, position, at);
    if (made != at || at < c->f->arg_count) return false;
    const Inst& inst = c->insts[at];
    // (What writes over one of its operands may do so for good.)
    return reads_first(c, at) || (made_in_place(c, inst) && is_vector(c, inst.type) && first_operand(c, inst) == op_value(ends + 1));
}

// The registers of `set` that something else is in where variable `n`, the one at hand, is live in `part`. (None if none is busy there.)
u32 taken_in(Registers* r, u32 n, const Part& part, u32 set) {
    FnCg* c = r->c;
    u32 taken = 0;
    for (u32 k = r->piece_heads[part.position]; k; k = r->pieces[k].next) {
        const VarPiece& piece = r->pieces[k];
        u32 bit = reg_bit(c->vars[piece.var].reg);
        if (!(bit & set) || (bit & taken)) continue;
        u32 first = max_of(part.first, piece.first), last = min_of(part.last, piece.last);
        if (first > last) continue;
        if (first == last && part.first == first && piece.last == first && may_meet(c, n, piece.var, part.position, first)) continue;
        if (first == last && piece.first == first && part.last == first && may_meet(c, piece.var, n, part.position, first)) continue;
        // (A phi written on one way out of the block, and what only another way needs.)
        if (part.way != piece.way) {
            if (part.way && piece.way) continue;
            const u32 way = max_of(part.way, piece.way) - 1, needed = part.way ? piece.var : n;
            const bool live = part.way ? is_live_in(r, needed, way) : r->seen[way] == r->stamp;
            if (!live && !gives(c, needed, part.position, way)) continue;
        }
        taken |= bit;
    }
    return taken;
}
// Those that are taken there for whole blocks.
u32 taken_for_blocks(const Registers* r, u32 position, u32 set) {
    u32 taken = 0;
    for (u32 left = set; left; left &= left - 1) {
        const u32 reg = static_cast<u32>(std::countr_zero(left));
        for (u32 s = r->stretches.heads[reg]; s && !(taken & (1u << reg)); s = r->stretches.list[s].next) {
            if (position >= r->stretches.list[s].first && position <= r->stretches.list[s].last) taken |= 1u << reg;
        }
    }
    return taken;
}

// Those that are taken for whole blocks anywhere.
u32 with_stretches(const Registers* r, u32 set) {
    u32 with = 0;
    for (u32 left = set; left; left &= left - 1) {
        const u32 reg = static_cast<u32>(std::countr_zero(left));
        if (r->stretches.heads[reg]) with |= 1u << reg;
    }
    return with;
}

// The registers of `set` that something else is in where the variable at hand is live.
u32 taken_registers(Registers* r, u32 n, u32 set) {
    u32 taken = 0;
    for (const Part& part : r->parts) {
        if (r->busy[part.position] & set & ~taken) taken |= taken_in(r, n, part, set & ~taken);
    }
    const u32 whole = with_stretches(r, set & ~taken);
    for (const Part& part : r->parts) {
        if (whole & ~taken) taken |= taken_for_blocks(r, part.position, whole & ~taken);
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

// Whether variable `n` is only made for a narrower or wider value that has no register of its own. That is another name
// for the register of `n` then, for longer than `n` is known to be live (see only_for_it).
bool loses_its_name(const Registers* r, u32 n) {
    const FnCg* c = r->c;
    const u32 made = c->vars[n].inst;
    if (c->values[made].uses != 1) return false;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
        const Inst& user = c->insts[r->uses[k].at];
        if (!may_be_name(user) || !is_value(user.a) || op_payload(user.a) - 1 != made) continue;
        const u32 name = c->values[r->uses[k].at].var;
        return !name || c->vars[name].reg == NO_REG;
    }
    return false;
}

// Whether a call makes what `inst` is, or a phi is on one of its ways.
bool is_made_by_call(FnCg* c, u32 i) {
    const Inst& inst = c->insts[i];
    if (inst.op != OP_PHI) return is_plain_call(c, inst);
    for (u32 k = 0; k < inst.b && k < 4; k++) {
        const Operand v = c->extra[inst.a + 2 * k];
        if (is_value(v) && c->insts[op_payload(v) - 1].op == OP_CALL && is_plain_call(c, c->insts[op_payload(v) - 1])) return true;
    }
    return false;
}

// The register in which the function returns variable `n`, if it does. With `next`, or a variable without a register that it becomes.
u32 returned_registers(const Registers* r, u32 n, bool next) {
    const FnCg* c = r->c;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
        const VarUse& use = r->uses[k];
        if (use.at <= last_of(c, use.position) && c->insts[use.at].op == OP_RET) return reg_bit(c->vars[n].cls == C_XMM ? XMM0 : RAX);
        if (!next || !use.other || use.other == n || c->vars[use.other].reg != NO_REG || c->insts[c->vars[use.other].inst].op != OP_PHI) continue;
        if (const u32 back = returned_registers(r, use.other, false)) return back;
    }
    return 0;
}

// The registers wanted for what variable `n` is given, where that has none itself yet and is not a variable without one.
u32 wanted_before(const Registers* r, u32 n) {
    const FnCg* c = r->c;
    u32 wanted = 0;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
        const u32 other = r->uses[k].other;
        if (other && other != n && c->vars[other].reg == NO_REG && c->vars[other].only_wanted) wanted |= wanted_registers(r, other);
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

}  // namespace

// Which of the lendable registers the code for an instruction may use without asking for them: all, if it is a call
// or done with one; those the processor or the code generator names; or none. (Not asked about plain calls.)
u32 registers_named(FnCg* c, const Inst& inst) {
    switch (inst.op) {
        case OP_BR: case OP_CONDBR: case OP_SWITCH: case OP_UNREACHABLE: case OP_PHI: case OP_ARG: case OP_GEP: case OP_PTRADD:
        case OP_LOAD: case OP_STORE: case OP_EXTRACTVALUE: case OP_INSERTVALUE:
            return 0;
        case OP_CLEANUPPAD: case OP_CLEANUPRET: return 0;  // (Nothing is in a register when the unwinder calls a clean-up.)
        case OP_CATCHPAD: case OP_CATCHRET: return reg_bit(RAX);
        case OP_RET: return is_simple_return(c, inst) ? 0 : reg_bit(RAX) | reg_bit(XMM0);
        case OP_ALLOCA: return c->dynamic_stack ? LENT : 0;
        case OP_FENCE: return 0;
        case OP_FREEZE: return type_info(c, inst.type).kind == TY_HALF ? LENT : 0;
        case OP_CMPXCHG: return type_info(c, inst.type).cls == C_GPR ? reg_bit(RAX) : LENT;
        case OP_ATOMICRMW: {
            const TyInfo ti = type_info(c, inst.type);
            if (ti.cls == C_MEM || ti.kind == TY_HALF || inst.sub == RMW_FMAX || inst.sub == RMW_FMIN) return LENT;
            return inst.sub == RMW_XCHG || inst.sub == RMW_ADD || inst.sub == RMW_SUB ? 0 : reg_bit(RAX);
        }
        case OP_CALL: {
            const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
            const u32 which = called_intrinsic(c, call);
            if (which && (intrinsic_ignores_arguments(which) || copied_in_place(c, call, which))) return 0;
            if (which && intrinsic_gives_argument(which) && type_info(c, inst.type).kind == TY_PTR) return 0;
            if (const u32 named = intrinsic_x86_registers(which); named != ~0u) return named;
            const u32 kind = which && call->arg_count ? intrinsic_lane_kind(which) : u32{LN_NONE};
            if (kind == LN_NONE) return LENT;
            const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
            const TyInfo ti = type_info(c, args->type);
            if (ti.kind == TY_FLOAT || ti.kind == TY_DOUBLE) {
                if (kind == LN_FABS || kind == LN_SQRT) return reg_bit(XMM0);
                if (kind == LN_COPYSIGN) return reg_bit(XMM0) | reg_bit(XMM1);
                return kind == LN_FMULADD ? reg_bit(XMM0) | reg_bit(XMM1) | reg_bit(XMM2) : LENT;
            }
            if (ti.kind == TY_VECTOR && ti.cls == C_XMM && !is_mask(ti)) {
                const VecInfo v = lanes_of(c, args->type);
                return has_sse_lanes(v) && sse_lanes(c, kind, v, NO_REG, NO_REG, NO_REG, NO_REG) ? 0 : LENT;
            }
            if (ti.kind != TY_INT || ti.cls != C_GPR) return LENT;
            if ((ti.bits == 32 || ti.bits == 64) && kind == LN_CTPOP && has_feature(c, FA_POPCNT)) return 0;
            if (kind == LN_BSWAP && (ti.bits == 16 || ti.bits == 32 || ti.bits == 64)) return 0;
            i64 poison = 0, by = 0;
            if ((ti.bits == 32 || ti.bits == 64) && (kind == LN_FSHL || kind == LN_FSHR) && args[0].value == args[1].value && const_int(c, args[2].value, args[2].type, &by)) return 0;
            if ((ti.bits == 32 || ti.bits == 64) && (kind == LN_CTTZ || kind == LN_CTLZ) && const_int(c, args[1].value, args[1].type, &poison) && poison) return 0;
            return reg_bit(RAX) | reg_bit(RCX) | reg_bit(RDX) | reg_bit(R8);
        }
        case OP_SELECT: return !is_vector(c, inst.type) ? 0 : vector_asks_first(c, inst) ? reg_bit(XMM0) : LENT;
        case OP_EXTRACTELEMENT: case OP_INSERTELEMENT: case OP_SHUFFLEVECTOR: return vector_asks_first(c, inst) ? 0 : LENT;
        default: break;
    }
    if (inst.op < OP_ADD || inst.op > OP_BITCAST) return LENT;
    const TyInfo ti = type_info(c, inst.type);
    if (ti.cls == C_MEM || ti.kind == TY_HALF || inst.op == OP_FREM) return LENT;
    if (ti.kind == TY_VECTOR) return vector_asks_first(c, inst) ? 0 : LENT;
    if (i64 by = 0; inst.op >= OP_UDIV && inst.op <= OP_SREM && const_int(c, inst.b, inst.type, &by) && divides_in_place(inst.op, ti.bits, by)) return 0;
    if ((inst.op >= OP_UDIV && inst.op <= OP_SREM) || (inst.op == OP_MUL && (inst.flags & (MUL_HIGH | MUL_HIGH_SIGNED)))) return reg_bit(RAX) | reg_bit(RDX);
    if (inst.op == OP_SHL || inst.op == OP_LSHR || inst.op == OP_ASHR) {
        i64 by = 0;
        return const_int(c, inst.b, inst.type, &by) ? 0 : reg_bit(RCX);
    }
    if (inst.op < OP_TRUNC) return 0;
    const TyInfo from = type_info(c, inst.b);
    if (from.kind == TY_VECTOR) return vector_asks_first(c, inst) ? 0 : LENT;
    return from.cls == C_MEM || from.kind == TY_HALF ? LENT : 0;
}

namespace {

// By position: the registers of temporaries that variables may have there. (What is left is enough for
// any instruction in such a block; where one needs more after all, the function is made again with fewer lent in that block, and then with none.)
u32* find_lendable(Registers* r) {
    FnCg* c = r->c;
    r->calls.init(c->scratch);
    r->first_call = push_array<u32>(c->scratch, c->order_count + 1);
    u32* lendable = push_array<u32>(c->scratch, c->order_count);
    r->keep_back = push_array<u32>(c->scratch, c->order_count);
    r->exchanges = push_array_zero<u32>(c->scratch, c->order_count);
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        u32 failed = 0;  // how often there were too few left for the temporaries of this block: one more is kept back then, or all
        for (u32 n = 0; n < c->lend.full_count; n++) failed += c->lend.full[n] == k;
        u32 set = failed < 2 ? c->lend.registers : 0;
        r->first_call[k] = r->calls.count;
        u32 exchange = 0, wants_rax = 0;
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count && set; i++) {
            if (is_plain_call(c, c->insts[i])) r->calls.push(i);
            else {
                const u32 named = registers_named(c, c->insts[i]);
                set &= ~named;
                if (!(named & reg_bit(RAX))) continue;
                wants_rax++;
                if (c->insts[i].op == OP_CMPXCHG && named == reg_bit(RAX)) exchange = i;
            }
        }
        if (set && wants_rax == 1 && !failed) r->exchanges[k] = exchange;
        // (One more than the temporaries want, for the result of the instruction at hand.)
        const u32 wanted = c->temporaries[k], shifts = (c->block_flags[c->order[k]] & BF_SHIFTS) != 0;  // (rcx is only for these then)
        r->keep_back[k] = ((wanted & 0xFFFF) + failed + shifts) | (max_of(wanted >> 16, 1u) + failed) << 16;
        lendable[k] = set;
    }
    r->first_call[c->order_count] = r->calls.count;
    return lendable;
}

// Whether a call comes where variable `n` is live before it and after it.
bool lives_through_call(const Registers* r, u32 n, const Part& p) {
    for (u32 k = r->first_call[p.position]; k < r->first_call[p.position + 1]; k++) {
        const u32 at = r->calls[k];
        if (at >= p.first && at < p.last && at != r->c->vars[n].inst) return true;
    }
    return false;
}

// Of the registers that arguments without a variable stay in, those that are free again when variable `n` is made, in `part`.
u32 left_by_arguments(const Registers* r, u32 n, const Part& part) {
    FnCg* c = r->c;
    u32 left = 0;
    for (u32 k = 0; k < r->argument_count && c->last_use; k++) {
        const Value& v = c->values[k];
        if (!v.uses || r->arguments[k]) continue;
        const u32 last = c->last_use[k];
        if (part.first > last || (part.first == last && c->vars[n].inst == last && reads_first(c, last))) left |= reg_bit(v.cls == C_XMM ? ARG_XMM[k] : ARG_GPR[k]);
    }
    return left & r->kept;
}

// rax, if a compare-exchange expects variable `n`.
u32 exchanged_register(const Registers* r, u32 n) {
    const FnCg* c = r->c;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
        const VarUse& use = r->uses[k];
        if (r->exchanges[use.position] == use.at && c->insts[use.at].op == OP_CMPXCHG && c->extra[c->insts[use.at].a + 1] == op_value(c->vars[n].inst + 1)) return reg_bit(RAX);
    }
    return 0;
}

// Fills FnCg::leaving, when all have chosen.
void find_leaving(Registers* r) {
    FnCg* c = r->c;
    for (u32 k = 0; k < r->argument_count; k++) {
        const Value& v = c->values[k];
        const u32 n = r->arguments[k], bit = reg_bit(v.cls == C_XMM ? ARG_XMM[k] : ARG_GPR[k]);
        if (!v.uses || (n && c->vars[n].reg != NO_REG) || !(r->busy[0] & bit)) continue;
        u32 last = n ? 0 : c->last_use ? c->last_use[k] : ~0u;
        for (u32 u = r->first_use[n]; n && u < r->first_use[n + 1]; u++) {
            if (r->uses[u].position == 0) last = max_of(last, r->uses[u].at);
        }
        bool leaves = true;
        for (u32 p = r->piece_heads[0]; p; p = r->pieces[p].next) {
            const VarPiece& piece = r->pieces[p];
            if (reg_bit(c->vars[piece.var].reg) != bit) continue;
            leaves &= piece.first > last || (piece.first == last && c->vars[piece.var].inst == last && reads_first(c, last));
        }
        if (leaves) c->leaving |= bit;
    }
}

// Whether variable `n` may have rax in `p` although a compare-exchange there needs it: when it is what that expects to find, or
// comes to be after it. So a loop that tries until nobody else has changed what it changes keeps in rax what it found.
bool is_exchanged(const Registers* r, u32 n, const Part& p) {
    const FnCg* c = r->c;
    const u32 at = r->exchanges[p.position];
    return at && (p.first > at || (p.last <= at && c->extra[c->insts[at].a + 1] == op_value(c->vars[n].inst + 1)));
}

// Where the variables of arguments are live.
void find_needed(Registers* r) {
    r->needed = push_array_zero<u32>(r->c->scratch, r->c->order_count);
    r->waiting = 0;
    for (u32 k = 0; k < r->argument_count; k++) {
        const u32 n = r->arguments[k];
        if (!n || r->c->vars[n].only_wanted) continue;
        const u32 own = reg_bit(arrives_in(r, n));
        r->waiting |= own;
        find_parts_of(r, n);
        for (const Part& p : r->parts) r->needed[p.position] |= own;
    }
}

// The registers that variable `n` may still take at `position`: those that variables have there already, and the others while more are
// left than the temporaries need, and `spare` more. An argument whose turn is to come has the register it arrives in.
u32 not_kept_back(const Registers* r, u32 n, u32 position, u32 spare) {
    const u32 keep = r->keep_back[position];
    const Reg own = arrives_in(r, n);
    const u32 has = r->busy[position] | (position == 0 ? r->full : 0) | (r->needed[position] & r->waiting & ~(own != NO_REG ? reg_bit(own) : 0));
    u32 may = has;
    if (static_cast<u32>(std::popcount(LENT_GPRS & ~has)) > (keep & 0xFFFF) + spare) may |= LENT_GPRS;
    if (static_cast<u32>(std::popcount(LENT_XMMS & ~has)) > (keep >> 16) + spare) may |= LENT_XMMS;
    return may;
}

// Of the registers that calls change, those that variable `n` may have in part `p` of where it is live, if nothing else has them.
u32 lent_in(Registers* r, u32 n, const Part& p, const u32* lendable, u32 spare) {
    if (!lendable || lives_through_call(r, n, p)) return 0;
    const u32 lent = (lendable[p.position] & not_kept_back(r, n, p.position, spare)) | (is_exchanged(r, n, p) ? reg_bit(RAX) : 0);
    if (p.position != 0) return lent;
    // (Where the function starts an argument stays where it is or goes where none is: they are moved one by one.)
    return lent & (r->c->vars[n].inst >= r->c->f->arg_count ? ~r->kept | left_by_arguments(r, n, p) : ~r->full | (arrives_in(r, n) != NO_REG ? reg_bit(arrives_in(r, n)) : 0));
}

// The registers of `set` that are free wherever variable `n` is live, which is in `parts` then.
u32 free_registers(Registers* r, u32 n, u32 set, const u32* lendable) {
    find_parts_of(r, n);
    for (const Part& p : r->parts) {
        if (!(set & LENT)) break;
        set &= ~LENT | lent_in(r, n, p, lendable, 0);
    }
    return set ? set & ~taken_registers(r, n, set) : 0;
}

// The registers of `set` in which `n`, or what becomes it or what it becomes, is when the function starts.
u32 arriving_registers(const Registers* r, u32 n, u32 set) {
    if (const Reg own = arrives_in(r, n); own != NO_REG) return reg_bit(own) & set;
    u32 found = 0;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
        const u32 other = r->uses[k].other;
        if (other && r->c->vars[other].reg == NO_REG && arrives_in(r, other) != NO_REG) found |= reg_bit(arrives_in(r, other)) & set;
    }
    return found;
}

// The last argument of an intrinsic that copies or fills memory, whether that is volatile, is not passed.
u32 passed_count(FnCg* c, const CallWords* call) { return called_intrinsic(c, call) ? call->arg_count - 1 : call->arg_count; }

// The registers that calls want variable `n` in.
u32 passed_registers(const Registers* r, u32 n) {
    FnCg* c = r->c;
    u32 found = 0;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
        const VarUse& use = r->uses[k];
        if (use.at > last_of(c, use.position) || !is_plain_call(c, c->insts[use.at])) continue;
        const Inst& inst = c->insts[use.at];
        const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
        if (call->cconv == CC_VECTORCALL) continue;
        const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
        const u32 hidden = returns_in_memory(c, inst.type);
        for (u32 p = 0; p < passed_count(c, call) && p + hidden < 4; p++) {
            if (args[p].value == op_value(c->vars[n].inst + 1)) found |= reg_bit(c->vars[n].cls == C_XMM ? ARG_XMM[p + hidden] : ARG_GPR[p + hidden]);
        }
    }
    return found;
}

// Whether variable `n` ends in the block where `var` is made, by the instruction that makes it.
bool ends_before(const Registers* r, u32 n, u32 var) {
    const FnCg* c = r->c;
    const u32 made = c->vars[var].inst, home = c->position[c->block_of[made]];
    if (c->insts[made].op == OP_PHI || c->vars[n].last != home) return false;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
        if (r->uses[k].position == home && r->uses[k].at > made) return false;
    }
    return true;
}

// Those of arguments that have not chosen yet, would like to stay where they are, and are needed after variable `var` is made.
u32 waiting_registers(const Registers* r, u32 var) {
    u32 waiting = 0;
    for (u32 k = 0; k < r->argument_count; k++) {
        const u32 n = r->arguments[k];
        if (n && n != var && r->c->vars[n].reg == NO_REG && !r->tried[n] && r->c->vars[n].last >= r->c->vars[var].first && !ends_before(r, n, var)) waiting |= reg_bit(arrives_in(r, n));
    }
    return waiting;
}

// Those of `set`, which are free for variable `n`, that are free as well for the variables that become it, or that it
// becomes, as far as those have no register yet: with one for all, nothing is copied from one to the next.
u32 shared_registers(Registers* r, u32 n, u32 set, const u32* lendable) {
    constexpr u32 MOST = 4;
    FnCg* c = r->c;
    u32 looked = 0, last = 0;
    for (u32 k = r->first_use[n]; k < r->first_use[n + 1] && looked < MOST && std::popcount(set) > 1; k++) {
        const u32 other = r->uses[k].other;
        if (!other || other == n || other == last || c->vars[other].reg != NO_REG) continue;
        last = other;
        looked++;
        if (const u32 both = free_registers(r, other, set, lendable)) set = both;
    }
    if (looked) find_parts_of(r, n);
    return set;
}

// Notes for the temporaries that a call passes in registers which one each is wanted in.
void want_arguments(FnCg* c, const Inst& inst) {
    const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
    if (call->cconv == CC_VECTORCALL) return;
    const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
    const u32 hidden = returns_in_memory(c, inst.type);
    for (u32 k = 0; k < passed_count(c, call) && k + hidden < 4; k++) {
        const Operand o = args[k].value;
        if (!is_value(o)) continue;
        const Value& v = *value_of(c, o);
        if (v.cls == C_MEM || v.size > 8 || v.var || (v.flags & (VF_CROSS | VF_FOLDED | VF_LAZY | VF_DEFERRED)) || c->block_of[op_payload(o) - 1] != c->block_of[&inst - c->insts]) continue;
        const TyInfo ti = type_info(c, args[k].type);
        if (ti.kind == TY_VECTOR || ti.kind == TY_HALF) continue;
        if (!c->passed_in) c->passed_in = push_array_zero<Reg>(c->scratch, c->f->inst_count);
        c->passed_in[op_payload(o) - 1] = static_cast<Reg>((v.cls == C_XMM ? ARG_XMM[k + hidden] : ARG_GPR[k + hidden]) + 1);
    }
    // And the table a virtual function is found in wants to be where nothing is passed.
    Operand table = call->callee;
    if (is_value(table) && c->insts[op_payload(table) - 1].op == OP_LOAD && (value_of(c, table)->flags & VF_DEFERRED)) table = c->insts[op_payload(table) - 1].a;
    if (is_value(table) && (value_of(c, table)->flags & VF_FOLDED)) table = c->folds[value_of(c, table)->var].base;
    if (!is_value(table)) return;
    const Value& v = *value_of(c, table);
    if (v.cls != C_GPR || v.var || (v.flags & (VF_CROSS | VF_FOLDED | VF_LAZY | VF_DEFERRED)) || c->block_of[op_payload(table) - 1] != c->block_of[&inst - c->insts]) return;
    if (!c->passed_in) c->passed_in = push_array_zero<Reg>(c->scratch, c->f->inst_count);
    if (Reg* wanted = &c->passed_in[op_payload(table) - 1]; !*wanted) *wanted = static_cast<Reg>(RAX + 1);
}

// Gives variable `n`, whose parts are at hand, its register in them.
void take_parts(Registers* r, u32 n) {
    FnCg* c = r->c;
    Var* v = &c->vars[n];
    v->first = ~0u;
    v->last = 0;
    for (const Part& p : r->parts) {
        r->piece_heads[p.position] = r->pieces.push(VarPiece{p.first, p.last, n, r->piece_heads[p.position], p.way});
        r->busy[p.position] |= reg_bit(v->reg);
        // (What the block's first instruction makes is not there yet.)
        if (p.first == first_of(c, p.position) && (v->inst != p.first || c->insts[v->inst].op == OP_PHI)) c->arriving[p.position] |= reg_bit(v->reg);
        v->first = min_of(v->first, p.position);
        v->last = max_of(v->last, p.position);
    }
    // (Each block it is live in is there once, but for one a phi is both live in and written at the end of.)
    v->gaps = v->last - v->first + 1 > r->parts.count;
    // (Nor is it there after a call in its last block. A debugger is not told of a place that may have something else in it.)
    for (const Part& p : r->parts) {
        if (reg_bit(v->reg) & LENT) v->gaps |= r->first_call[p.position] != r->first_call[p.position + 1];
    }
}

// Takes the pieces of variable `n` in the blocks of `away` out, which `out` then has, or puts them back.
void take_out(Registers* r, u32 n, const u32* away, Array<u32>* out) {
    FnCg* c = r->c;
    const u32 bit = reg_bit(c->vars[n].reg);
    for (u32 p = 0; p < c->order_count; p++) {
        if (!(away[p / 32] >> (p % 32) & 1)) continue;
        u32* at = &r->piece_heads[p];
        while (r->pieces[*at].var != n) at = &r->pieces[*at].next;  // (what is made once has one in a block)
        out->push(p);
        out->push(*at);
        *at = r->pieces[*at].next;
        u32 busy = 0;
        for (u32 k = r->piece_heads[p]; k; k = r->pieces[k].next) busy |= reg_bit(c->vars[r->pieces[k].var].reg);
        r->busy[p] = busy;
        c->arriving[p] &= ~bit;
    }
}
void put_back(Registers* r, u32 n, const Array<u32>& out) {
    FnCg* c = r->c;
    const u32 bit = reg_bit(c->vars[n].reg);
    for (u32 k = 0; k < out.count; k += 2) {
        const u32 p = out[k], piece = out[k + 1];
        r->pieces[piece].next = r->piece_heads[p];
        r->piece_heads[p] = piece;
        r->busy[p] |= bit;
        c->arriving[p] |= bit;
    }
}

// The blocks in which variable `m`, which has a register, would be only in the frame if the variable whose parts are at hand had that
// register: from the first in which both are live on, wherever that leads. Returns what that costs, or all ones when it cannot be or
// costs `most` or more. `both`: the blocks with those parts and `m`.
u64 leave(Registers* r, u32 m, u64 most, const u32* both, u32* away, u32 words) {
    FnCg* c = r->c;
    const u32 home = c->position[c->block_of[c->vars[m].inst]];
    auto cost_in = [&](const u32* blocks) {
        u64 sum = c->block_runs[home];
        for (u32 k = r->first_use[m]; k < r->first_use[m + 1] && sum < most; k++) {
            const u32 p = r->uses[k].position;
            if (blocks[p / 32] >> (p % 32) & 1) sum += c->block_runs[p];
        }
        return sum < most ? sum : ~u64{0};
    };
    // (Most are used right there.)
    if ((both[home / 32] >> (home % 32) & 1) || cost_in(both) == ~u64{0}) return ~u64{0};
    memcpy(away, both, words * sizeof(u32));
    r->work.clear();
    auto piece_at = [&](u32 p) {
        u32 k = r->piece_heads[p];
        while (k && r->pieces[k].var != m) k = r->pieces[k].next;
        return k;
    };
    auto leaves = [&](u32 p) {
        if (away[p / 32] >> (p % 32) & 1) return;
        away[p / 32] |= 1u << (p % 32);
        r->work.push(p);
    };
    for (u32 w = 0; w < words; w++) {
        for (u32 left = both[w]; left; left &= left - 1) r->work.push(w * 32 + static_cast<u32>(std::countr_zero(left)));
    }
    while (r->work.count) {
        const u32 p = r->work.pop();
        visit_successors(c, terminator(c, c->order[p]), [&](u32 to) {
            const u32 next = c->position[to], k = piece_at(next);
            if (k && next != home && r->pieces[k].first == first_of(c, next)) leaves(next);
        });
    }
    return cost_in(away);
}

// Looks for a variable that can leave its register to variable `n`, which has none: a value that is made once and hardly used where `n`
// is live and after that, as what a function needs again only after its loops. It is written to the frame where it is made, and read
// from there in those blocks.
void make_room(Registers* r, u32 n) {
    constexpr u32 MOST = 16;  // that are looked at
    FnCg* c = r->c;
    Var* v = &c->vars[n];
    find_parts_of(r, n);
    u32 others[MOST] = {}, count = 0;
    const u32 words = c->order_count / 32 + 1;
    u32 *away = push_array<u32>(c->scratch, words), *both = push_array_zero<u32>(c->scratch, u64{words} * MOST);  // (for each of them)
    u8* known = push_array_zero<u8>(c->scratch, c->vars.count);  // by variable: which of them, plus one, or that it is none
    constexpr u8 NONE = 0xFF;
    for (const Part& part : r->parts) {
        for (u32 k = r->piece_heads[part.position]; k; k = r->pieces[k].next) {
            const u32 m = r->pieces[k].var;
            if (known[m] == NONE) continue;
            if (known[m]) {
                both[(known[m] - 1u) * words + part.position / 32] |= 1u << (part.position % 32);
                continue;
            }
            known[m] = NONE;
            if (count == MOST) continue;
            const Var& other = c->vars[m];
            if (other.cls != v->cls || (reg_bit(other.reg) & LENT) || other.is_alloca || other.doubled || c->insts[other.inst].op == OP_PHI) continue;
            if (other.inst < c->f->arg_count && arrives_in(r, m) == NO_REG) continue;
            both[count * words + part.position / 32] |= 1u << (part.position % 32);
            others[count++] = m;
            known[m] = static_cast<u8>(count);
        }
    }
    const u64 most = v->weight - ONE_RUN + 1;  // (not for next to nothing)
    u64 costs[MOST] = {};
    for (u32 o = 0; o < count; o++) costs[o] = leave(r, others[o], most, both + o * words, away, words);
    Array<u32> out = {};
    out.init(c->scratch);
    for (u32 tries = 0; tries < count; tries++) {
        u32 least = 0;
        for (u32 o = 1; o < count; o++) least = costs[o] < costs[least] ? o : least;
        if (costs[least] == ~u64{0}) return;
        costs[least] = ~u64{0};
        Var* other = &c->vars[others[least]];
        leave(r, others[least], most, both + least * words, away, words);
        out.clear();
        take_out(r, others[least], away, &out);
        if (taken_registers(r, n, reg_bit(other->reg))) {
            put_back(r, others[least], out);
            continue;
        }
        other->doubled = other->gaps = true;
        if (!c->away.count) c->away.push(0);
        other->away = c->away.count;
        c->away.append(away, words);
        v->reg = other->reg;
        take_parts(r, n);
        return;
    }
}

// Looks for a register that variable `n`, which has none, can have in some of the blocks it is live in, although others are in it
// elsewhere: a value that a loop hands on, and that has nothing to do on one long way through the loop. It is written to the frame too
// wherever it is written, and read from there where something else has the register, and in whatever comes after that until it is
// written again. Where it is made, and where a phi is written, the register has to be free.
bool take_some(Registers* r, u32 n, u32 set, const u32* lendable) {
    FnCg* c = r->c;
    Var* v = &c->vars[n];
    find_parts_of(r, n);
    const u32 home = c->position[c->block_of[v->inst]], live = r->parts.count;
    const bool phi = c->insts[v->inst].op == OP_PHI;
    // (What leads to a phi's block writes it there, also where it is live already.)
    for (u32 k = r->first_pred[home]; phi && k < r->first_pred[home + 1]; k++) {
        const u32 from = r->preds[k], at = end_of(c, from);
        bool known = false;
        for (const Part& p : r->parts) known |= p.position == from && p.first == at;
        if (!known) r->parts.push(Part{from, at, at, written_on_the_way(c, from, home) ? home + 1 : 0});
    }
    auto is_written = [&](const Part& p) { return p.position == home || (phi && p.first == end_of(c, p.position)); };
    u32* taken = push_array<u32>(c->scratch, r->parts.count);
    const u32 whole = with_stretches(r, set);
    // (First where it has to be free, which mostly settles it.)
    for (u32 k = 0; k < 2 * r->parts.count && set; k++) {
        const u32 at = k % r->parts.count;
        const Part p = r->parts[at];
        if (is_written(p) != (k < r->parts.count)) continue;
        taken[at] = (set & LENT ? set & LENT & ~lent_in(r, n, p, lendable, 1) : 0) | (r->busy[p.position] & set ? taken_in(r, n, p, set) : 0) | taken_for_blocks(r, p.position, whole);
        if (is_written(p)) set &= ~taken[at];
    }
    if (!set) return false;
    const u32 words = c->order_count / 32 + 1;
    u32 *away = push_array<u32>(c->scratch, words), *best = push_array<u32>(c->scratch, words);
    auto is_away = [&](u32 p) { return (away[p / 32] >> (p % 32) & 1) != 0; };
    auto leaves = [&](u32 p) {
        if (is_away(p)) return;
        away[p / 32] |= 1u << (p % 32);
        r->work.push(p);
    };
    i64 most = ONE_RUN;  // (not for next to nothing)
    Reg found = NO_REG;
    for (u32 left = set; left; left &= left - 1) {
        const Reg reg = static_cast<Reg>(std::countr_zero(left));
        memset(away, 0, words * sizeof(u32));
        r->work.clear();
        for (u32 k = 0; k < live; k++) {
            if (taken[k] & reg_bit(reg)) leaves(r->parts[k].position);
        }
        while (r->work.count) {
            visit_successors(c, terminator(c, c->order[r->work.pop()]), [&](u32 to) {
                if (const u32 next = c->position[to]; next != home && r->seen[next] == r->stamp) leaves(next);
            });
        }
        i64 gain = 0;
        for (u32 k = r->first_use[n]; k < r->first_use[n + 1]; k++) {
            if (!is_away(r->uses[k].position)) gain += c->block_runs[r->uses[k].position];
        }
        // (A move to the register where only the frame was written, or a load where it is handed on as it is.)
        for (u32 k = r->first_pred[home]; phi && k < r->first_pred[home + 1]; k++) {
            const u32 from = r->preds[k];
            const bool same = phi_given(c, v->inst, c->order[from]) == op_value(v->inst + 1);
            gain -= is_away(from) && same ? c->block_runs[from] : c->block_runs[from] / 4;
        }
        if (gain <= most) continue;
        most = gain;
        found = reg;
        memcpy(best, away, words * sizeof(u32));
    }
    if (found == NO_REG) return false;
    v->reg = found;
    v->doubled = true;
    if (!c->away.count) c->away.push(0);
    v->away = c->away.count;
    c->away.append(best, words);
    u32 first = ~0u, last = 0, kept = 0;
    for (u32 k = 0; k < r->parts.count; k++) {
        const Part p = r->parts[k];
        first = min_of(first, p.position);
        last = max_of(last, p.position);
        // (Where it is live to the end the other piece says that already.)
        if (k < live ? !(best[p.position / 32] >> (p.position % 32) & 1) || (phi && p.first == end_of(c, p.position)) : (best[p.position / 32] >> (p.position % 32) & 1) != 0) r->parts[kept++] = p;
    }
    r->parts.truncate(kept);
    take_parts(r, n);
    v->first = first;
    v->last = last;
    v->gaps = true;
    return true;
}

}  // namespace

bool is_plain_call(FnCg* c, const Inst& inst) {
    if (inst.op != OP_CALL && inst.op != OP_INVOKE) return false;
    const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
    if (const u32 which = called_intrinsic(c, call)) return intrinsic_is_plain_call(c, call, which);
    return !called_asm(c, call);
}

bool arguments_are_simple(FnCg* c) {
    if (c->f->cconv == CC_VECTORCALL) return false;
    const Symbol& symbol = c->m->symbols[c->f->symbol];
    if (returns_in_memory(c, c->m->type_members[c->m->types[symbol.type].elem])) return false;  // (its address is the first)
    for (u32 k = 0; k < c->f->arg_count; k++) {
        const TyInfo ti = type_info(c, c->insts[k].type);
        if (ti.kind != TY_INT && ti.kind != TY_PTR && ti.kind != TY_FLOAT && ti.kind != TY_DOUBLE) return false;
        if (ti.cls == C_MEM) return false;
    }
    return true;
}

// What is made for a call is best made where the call wants it, when nothing on the way there names that register; and
// so is what that is made from, in place.
void find_passed(FnCg* c) {
    c->passed_in = nullptr;
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        u32 named = ~0u;  // from here to the next call
        for (u32 i = b.first_inst + b.inst_count; i-- > b.first_inst;) {
            const Inst& inst = c->insts[i];
            if (is_plain_call(c, inst)) {
                want_arguments(c, inst);
                named = 0;
                continue;
            }
            if (named == ~0u || (c->values[i].flags & (VF_DEAD | VF_FOLDED | VF_LAZY))) continue;
            if (Reg* wanted = c->passed_in ? &c->passed_in[i] : nullptr; wanted && *wanted) {
                const Operand first = made_in_place(c, inst) ? first_operand(c, inst) : 0;
                if (named & reg_bit(static_cast<Reg>(*wanted - 1))) {
                    *wanted = 0;
                } else if (is_value(first) && op_payload(first) - 1 >= b.first_inst && op_payload(first) - 1 < i) {
                    const Value& v = *value_of(c, first);
                    if (v.uses == 1 && v.cls == c->values[i].cls && !v.var && !(v.flags & (VF_CROSS | VF_FOLDED | VF_LAZY | VF_DEFERRED))) c->passed_in[op_payload(first) - 1] = *wanted;
                }
            }
            named |= registers_named(c, inst);
        }
    }
}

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
    // Then those that calls change, for what is not live at any.
    static constexpr Reg general[] = {RBX, RSI, RDI, RBP, R14, R15, R12, R13, R9, R10, R8, RDX, RCX, RAX};
    static constexpr Reg vector[] = {XMM6, XMM7, XMM8, XMM9, XMM10, XMM11, XMM12, XMM13, XMM14, XMM15, XMM4, XMM3, XMM2, XMM1, XMM0};
    Registers registers = {};
    Registers* r = &registers;
    r->c = c;
    struct Ranked { u32 weight, var; };
    Ranked* ranked = push_array<Ranked>(c->scratch, n);
    u32 count = 0;
    bool values = false;
    for (u32 k = 1; k < n; k++) {
        ranked[count++] = Ranked{c->vars[k].only_wanted && !c->vars[k].past_a_call ? 0 : c->vars[k].weight, k};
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
        r->pieces.push(VarPiece{});
        r->piece_heads = push_array_zero<u32>(c->scratch, c->order_count);
        r->busy = push_array_zero<u32>(c->scratch, c->order_count);
        c->arriving = push_array_zero<u32>(c->scratch, c->order_count);
        r->seen = push_array_zero<u32>(c->scratch, c->order_count);
        r->end = push_array<u32>(c->scratch, c->order_count);
        r->work.init(c->scratch);
        r->parts.init(c->scratch);
        find_arguments(r);
        r->tried = push_array_zero<u8>(c->scratch, n);
        if (c->lend.registers) {
            lendable = find_lendable(r);
            find_needed(r);
        }
    }
    // For a debugger a variable keeps its place after its last use, in code that nobody optimized.
    const bool keep = keeps_variables(c);
    // Visual Studio reads another register for a breakpoint's condition on a number of 32 bits or less in one of these, and none
    // right for a floating-point number in any. (MSVC's own programs have that too. The variables window is right.)
    constexpr u32 MISREAD = reg_bit(RBX) | reg_bit(R12) | reg_bit(R13);
    // First what is worth saving and restoring a register for by itself. Then the others, for as long as all that are left
    // are worth it together: they may share one.
    u32 left = 0;
    for (u32 turn = 0; turn < 2 * count; turn++) {
        const bool again = turn >= count;
        const u32 k = again ? turn - count : turn;
        const u32 var = ranked[k].var;
        Var* v = &c->vars[var];
        if (turn == count) {
            for (u32 n1 = 0; n1 < count && n1 < MOST_VARS; n1++) {
                const Var& one = c->vars[ranked[n1].var];
                if (one.reg == NO_REG && !one.is_alloca && (one.past_a_call || !one.only_wanted)) left += one.weight;
            }
            if (!exact || left < WORTH_SAVING) break;
        }
        if (again && (k >= MOST_VARS || v->reg != NO_REG || v->is_alloca || (v->only_wanted && !v->past_a_call))) continue;
        // (A coroutine's variables are found from the address of its frame, which a debugger needs to the end too.)
        const bool frame = is_value(c->f->coro_frame) && v->inst == op_payload(c->f->coro_frame) - 1;
        const bool whole = v->is_alloca || (frame && keep && !v->only_wanted);  // (in one register from its first block to its last)
        if (whole && keep) v->last = max_of(v->last, (c->parts.count ? c->parts[0].last : c->order_count) - 1);
        if (keep && v->is_alloca && v->cls == C_XMM && v->size <= 8) continue;
        // (Those that are only wanted come last. Without its phi's register such a value is no variable.)
        if (v->only_wanted) c->values[v->inst].var = 0;
        if (k >= MOST_VARS && !v->only_wanted) continue;
        // (A coroutine's variables are found from the address of its frame, by its code and by a debugger, so
        // that is in a register also when funclets use it. Nothing changes it.)
        // So may any value be that is made once, before a funclet needs it: it is written to the frame, but not read from there.
        const bool once = exact && !v->is_alloca && !v->only_wanted && c->insts[v->inst].op != OP_PHI && (v->inst >= c->f->arg_count || arrives_in(r, var) != NO_REG);
        bool doubled = v->part == SEVERAL_PARTS && (frame || once) && !c->part_of[c->block_of[v->inst]];
        u32 last = doubled ? min_of(v->last, c->parts[0].last - 1) : v->last;
        // What more than one part uses is in the frame, where each finds it. So is a variable of the
        // program that only a funclet uses: it may expect what it was when the funclet last ran.
        u32 part = v->part == NO_PART || doubled ? 0 : v->part;
        if (part == SEVERAL_PARTS || (part && (v->is_alloca || again))) continue;
        u32* saved = saved_registers(c, part);
        Slice<const Reg> order = v->cls == C_XMM ? Slice<const Reg>{vector, 15} : Slice<const Reg>{general, 14};
        u32 set = 0;
        u32 set_to_save = 0;  // a register not used yet costs a save and a restore
        for (Reg reg : order) {
            if (reg == RBP && (c->dynamic_stack || part)) continue;
            if (keep && v->is_alloca && v->size <= 4 && (reg_bit(reg) & MISREAD)) continue;
            if (reg_bit(reg) & LENT) {
                if (lendable && !whole) set |= reg_bit(reg);
                continue;
            }
            if (!(*saved & reg_bit(reg))) {
                if ((again ? left : v->weight) < WORTH_SAVING) continue;
                set_to_save |= reg_bit(reg);
            }
            set |= reg_bit(reg);
        }
        const bool pieces = exact && !whole;
        if (exact) {
            r->tried[var] = 1;
            if (const Reg own = arrives_in(r, var); own != NO_REG) r->waiting &= ~reg_bit(own);
        }
        if (pieces) {
            if (v->only_wanted && loses_its_name(r, var)) set = 0;
            if (v->only_wanted && !v->past_a_call) set &= wanted_registers(r, var);
            if (!set) continue;
            set = free_registers(r, var, set, lendable);
        } else {
            set &= ~taken_registers(r, v->first, last, set);
        }
        if (!set) continue;
        if (const u32 exchanged = lendable && pieces ? exchanged_register(r, var) & set : 0) {
            set = exchanged;
        } else if (const u32 wanted = pieces ? wanted_registers(r, var) & set : 0) {
            set = wanted;
        } else if (const u32 before = pieces ? wanted_before(r, var) & set : 0) {
            set = before;
        } else {
            if (pieces) set = shared_registers(r, var, set, lendable);
            if (const u32 back = pieces ? returned_registers(r, var, true) & set : 0) set = back;
            if (const u32 there = pieces ? arriving_registers(r, var, set) : 0) set = there;
            if (const u32 there = is_made_by_call(c, v->inst) ? reg_bit(v->cls == C_XMM ? XMM0 : RAX) & set : 0) set = there;
            // (To save another register is a push and a pop, and an argument that has to go needs those and a move.)
            const u32 waiting = waiting_registers(r, var);
            if (const u32 passed = pieces ? passed_registers(r, var) & set & ~waiting : 0) set = passed;
            if (const u32 others = set & ~waiting & ~set_to_save) set = others;
            else if (const u32 saved_too = set & ~waiting) set = saved_too;
            else if (set & ~set_to_save) set &= ~set_to_save;
        }
        for (Reg reg : order) {
            if (!(set & reg_bit(reg))) continue;
            v->reg = reg;
            break;
        }
        if (again) left -= min_of(left, v->weight);
        v->doubled = doubled;
        *saved |= reg_bit(v->reg) & ~LENT;
        if (v->only_wanted) {
            v->only_wanted = false;
            c->values[v->inst].var = var;
            c->values[v->inst].flags |= VF_CROSS;
        }
        if (!pieces) {
            take_stretch(&r->stretches, v->reg, v->first, last);
            for (u32 p = v->first; p <= last && c->arriving; p++) c->arriving[p] |= reg_bit(v->reg);
            continue;
        }
        take_parts(r, var);
        lent |= reg_bit(v->reg) & LENT;
    }
    for (u32 k = 0; exact && !keep && !c->parts.count && k < min_of(count, MOST_VARS); k++) {
        const Var& v = c->vars[ranked[k].var];
        if (v.reg == NO_REG && !v.is_alloca && !v.only_wanted && v.weight > WORTH_SAVING) make_room(r, ranked[k].var);
    }
    for (u32 k = 0, tries = 0; exact && !keep && !c->parts.count && k < min_of(count, MOST_VARS) && tries < MOST_SHARED; k++) {
        const Var& v = c->vars[ranked[k].var];
        if (v.reg != NO_REG || v.is_alloca || v.only_wanted || v.weight <= WORTH_SAVING || v.inst < c->f->arg_count || (c->block_flags[c->block_of[v.inst]] & BF_SHADOW)) continue;
        tries++;
        const u32 xmms = 0xFFFF0000u;
        u32 set = (*saved_registers(c, 0) & CALLEE_SAVED) | (lendable && !c->lend.not_in_part ? LENT : 0);
        set &= v.cls == C_XMM ? xmms : ~xmms & ~(c->dynamic_stack ? reg_bit(RBP) : 0);
        if (!take_some(r, ranked[k].var, set, lendable) || !(reg_bit(v.reg) & LENT)) continue;
        lent |= reg_bit(v.reg);
        c->lent_in_part = true;
    }
    if (exact) {
        c->pieces = r->pieces.data;
        c->piece_heads = r->piece_heads;
        find_leaving(r);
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
