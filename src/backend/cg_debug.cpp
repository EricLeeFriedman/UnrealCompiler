// Where the variables of the program are that the optimizer made into values.
//
// The optimizer says which value a variable is from which instruction on (Module::debug_notes). Here that is carried
// from block to block, and while the code is generated each value is looked up before every instruction: in the
// register it has for itself, in the one it is in for now, or in the frame, where one that has a register in only some blocks is
// as well (Var::doubled). Nothing here has any influence on the code.
//
// A value is gone once nothing uses it any more, and then its variable has no place until it is given another one. A
// variable that only ever has one value, a constant, is said to be that (write_var_constants).
#include "backend/cg.h"

#include <algorithm>

namespace uc::be {

namespace {

constexpr u32 MOST_STEPS = 4000000;  // edges looked at for one function: past that, what is left is not carried on

u32 first_of(const FnCg* c, u32 position) { return c->blocks[c->order[position]].first_inst; }
u32 last_of(const FnCg* c, u32 position) {
    const Block& b = c->blocks[c->order[position]];
    return b.first_inst + b.inst_count - 1;
}

// Variable `n`, a value, is in its register just before instruction `i` of the block at `position`: until just before which
// one it stays there, plus one. 0: it is not there. With END_OF_BLOCK, whether it is when the last instruction has read what
// it uses.
u32 home_until(const FnCg* c, const NotedValues* n, u32 var_index, u32 position, u32 i) {
    const Var& var = c->vars[var_index];
    if (var.is_alloca || position < var.first || position > var.last) return 0;
    const u32 start = first_of(c, position), end = last_of(c, position);
    if (!c->pieces) return end + 1;
    if (i == END_OF_BLOCK) i = end;
    const u64 *first = n->pieces + n->first_piece[var_index], *last = n->pieces + n->first_piece[var_index + 1];
    for (const u64* at = std::lower_bound(first, last, u64{position} << 32); at != last && *at >> 32 == position; at++) {
        const VarPiece& piece = c->pieces[static_cast<u32>(*at)];
        if (i > piece.last || (i <= piece.first && piece.first != start)) continue;
        // (A phi of the next block is written by the last instruction, which may be the only one.)
        if (piece.way || (piece.first == end && c->insts[var.inst].op == OP_PHI)) continue;
        return piece.last + 1;
    }
    return 0;
}

// `until`: as home_until's; 0: it has to be looked for again before the next instruction.
struct Place { u32 until; i32 offset; u8 reg, is_float, base; };
bool same(const Place& x, const ActiveValue& y) { return x.reg == y.reg && x.offset == y.offset && x.is_float == y.is_float && x.base == y.base; }

// Whether a value fills the byte a debugger reads: an i1, which a bool may be, can have anything above it.
bool fills_byte(const FnCg* c, u32 at) {
    const Inst& inst = c->insts[at];
    if (inst.type != T_I1 || (c->values[at].flags & VF_ZX)) return true;
    u32 attrs = 0;
    if (at < c->f->arg_count) attrs = inst.a;
    else if (inst.op == OP_CALL || inst.op == OP_INVOKE) attrs = reinterpret_cast<const CallWords*>(c->extra + inst.a)->ret_attrs;
    return attrs && (c->m->param_attrs[attrs].flags & PA_ZEROEXT);
}

Place find_place(const FnCg* c, Operand value, u32 i) {
    Place place = {};
    place.reg = VAR_NOWHERE;
    if (!is_value(value)) return place;
    const u32 at = op_payload(value) - 1;
    const Value& v = c->values[at];
    if ((v.flags & (VF_LAZY | VF_FOLDED | VF_DEFERRED | VF_DEAD)) || !fills_byte(c, at)) return place;
    const Reg home = home_reg(c, &v);
    if (home != NO_REG) place.until = home_until(c, c->places, v.var, c->at, i);
    if (place.until) place.reg = home;
    else if (v.reg != NO_REG && c->owner[v.reg] == at + 1) place.reg = v.reg;
    if (place.reg != VAR_NOWHERE) {
        place.is_float = v.cls == C_XMM;
    } else if ((home == NO_REG || c->vars[v.var].doubled) && (v.flags & VF_IN_MEM) && v.slot != NO_SLOT && !is_loaded_again(v.slot)) {
        place.reg = VAR_IN_FRAME;
        place.offset = v.slot;
        place.base = frame_base(c);
        if (v.flags & VF_CROSS) place.until = last_of(c, c->at) + 1;
    }
    return place;
}

// Whether a value can still be somewhere at the start of the block at `position`.
bool can_enter(const FnCg* c, const NotedValues* n, Operand value, u32 position) {
    if (!is_value(value)) return value != 0;
    const Value& v = c->values[op_payload(value) - 1];
    if (!(v.flags & VF_CROSS) || (v.flags & (VF_LAZY | VF_FOLDED | VF_DEAD))) return false;
    return !v.var || c->vars[v.var].reg == NO_REG || c->vars[v.var].doubled || home_until(c, n, v.var, position, first_of(c, position));
}

// Where the function has code of the calls that were inlined into it: their variables matter nowhere else.
void find_sites(FnCg* c) {
    const Module* m = c->m;
    const u32 function = static_cast<u32>(c->f - m->functions.data);
    for (u32 p = 0; p < c->order_count; p++) {
        const Block& b = c->blocks[c->order[p]];
        u32 before = 0;
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            if (c->locs[i] == before) continue;
            before = c->locs[i];
            for (u32 site = m->debug_locs.data[before].site; site; site = m->debug_locs.data[m->debug_sites.data[site].loc].site) {
                SiteBlocks* at = &c->cg->site_blocks[site];
                if (at->function == function && at->last == p) break;
                if (at->function != function) *at = SiteBlocks{function, p, p};
                at->last = p;
            }
        }
    }
}

// The value of one fragment at the starts of blocks.
struct Carry {
    FnCg* c;
    u32 *first_pred, *preds;  // by position
    u32 *first_succ, *succs;
    u32 stamp;                // one for each fragment
    u32 *seen_in, *seen_out;  // by position: the last stamp with which `in` and `out` were set
    Operand *in, *out;        // `out`: what the block's own notes leave
    Array<u32> work;
    u32 steps;
};

// What the variable is where the block at `position` ends; false when nothing is known of that yet.
bool value_after(const Carry* k, u32 position, Operand* value) {
    if (k->seen_out[position] == k->stamp) {
        *value = k->out[position];
        return true;
    }
    if (k->seen_in[position] != k->stamp) return false;
    *value = k->in[position];
    // (What the block makes itself is another one by its end, unless a phi.)
    if (is_value(*value)) {
        const u32 at = op_payload(*value) - 1;
        if (k->c->insts[at].op != OP_PHI && k->c->position[k->c->block_of[at]] == position) *value = 0;
    }
    return true;
}

Operand given_by(const FnCg* c, const Inst& phi, u32 block) {
    const u32* x = c->extra + phi.a;
    for (u32 e = 0; e < phi.b; e++) {
        if (x[2 * e + 1] == block) return x[2 * e];
    }
    return 0;
}

// What the variable is where the block at `position` starts: the same by every way there, or the phi of what it is by each.
// `all_known`: a way of which nothing is known counts as one where the variable is not known.
Operand value_before(Carry* k, u32 position, bool all_known) {
    const FnCg* c = k->c;
    const u32 first = k->first_pred[position], last = k->first_pred[position + 1];
    k->steps += last - first;
    if (last - first == 1) {
        Operand value = 0;
        return value_after(k, k->preds[first], &value) ? value : 0;
    }
    Operand all = 0;
    bool any = false, one = true;
    for (u32 p = first; p < last; p++) {
        Operand value = 0;
        if (!value_after(k, k->preds[p], &value) && !all_known) continue;
        if (!value) return 0;
        if (any && value != all) one = false;
        all = value;
        any = true;
    }
    const Block& block = c->blocks[c->order[position]];
    for (u32 i = block.first_inst; c->insts[i].op == OP_PHI; i++) {
        if (one && all == op_value(i + 1)) one = false;  // (that was what it was the last time)
    }
    if (one) return all;
    for (u32 i = block.first_inst; c->insts[i].op == OP_PHI; i++) {
        bool fits = true;
        for (u32 p = first; p < last && fits; p++) {
            Operand value = 0;
            if (value_after(k, k->preds[p], &value)) fits = value == given_by(c, c->insts[i], c->order[k->preds[p]]);
        }
        k->steps += last - first;
        if (fits) return op_value(i + 1);
    }
    return 0;
}

// Which value comes later: each block goes through these once, so it ends.
u32 rank_of(const FnCg* c, Operand value, u32 position) {
    if (!value) return 2;
    if (!is_value(value)) return 0;
    const u32 at = op_payload(value) - 1;
    return c->insts[at].op == OP_PHI && c->position[c->block_of[at]] == position;
}

void find_preds(Carry* k) {
    FnCg* c = k->c;
    k->first_pred = push_array_zero<u32>(c->scratch, u64{c->order_count} + 2);
    k->first_succ = push_array<u32>(c->scratch, u64{c->order_count} + 1);
    Array<u32> succs = {};
    succs.init(c->scratch, c->order_count * 2);
    for (u32 p = 0; p < c->order_count; p++) {
        k->first_succ[p] = succs.count;
        visit_successors(c, terminator(c, c->order[p]), [&](u32 to) {
            k->first_pred[c->position[to] + 2]++;
            succs.push(c->position[to]);
        });
    }
    k->first_succ[c->order_count] = succs.count;
    k->succs = succs.data;
    for (u32 p = 2; p < c->order_count + 2; p++) k->first_pred[p] += k->first_pred[p - 1];
    k->preds = push_array<u32>(c->scratch, u64{succs.count} + 1);
    for (u32 p = 0; p < c->order_count; p++) {
        for (u32 e = k->first_succ[p]; e < k->first_succ[p + 1]; e++) k->preds[k->first_pred[k->succs[e] + 1]++] = p;
    }
}

// The fragments the notes are of, and the notes again by fragment. Where one is of bytes that others are of as well, those
// are not known any more.
void find_fragments(FnCg* c, NotedValues* n) {
    const Slice<const DebugNote> notes = {c->m->debug_notes.data + c->f->first_debug_note, c->f->debug_note_count};
    u32* first = push_array_zero<u32>(c->scratch, u64{c->f->debug_var_count} + 1);  // by variable, plus one
    u32* fragment_of = push_array<u32>(c->scratch, notes.count);
    for (u32 k = 0; k < notes.count; k++) {
        const DebugNote& note = notes[k];
        u32 at = first[note.var];
        while (at && (n->fragments[at - 1].offset != note.offset || n->fragments[at - 1].size != note.size)) at = n->fragments[at - 1].next;
        if (!at) {
            at = n->fragments.push(Fragment{note.var, note.offset, note.size, first[note.var], (note.flags & NOTE_PART) != 0}) + 1;
            first[note.var] = at;
        }
        fragment_of[k] = at - 1;
    }
    for (u32 k = 0; k < notes.count; k++) {
        const DebugNote& note = notes[k];
        for (u32 at = first[note.var]; at; at = n->fragments[at - 1].next) {
            const Fragment& other = n->fragments[at - 1];
            const bool overlaps = other.offset < note.offset + note.size && note.offset < other.offset + other.size;
            if (at - 1 != fragment_of[k] && overlaps && !(note.flags & NOTE_JOIN)) n->notes.push(NotedValue{note.at, at - 1, 0});
        }
        n->notes.push(NotedValue{note.at, fragment_of[k], note.value});
    }
}

// The pieces of each variable, by the block they are in.
void find_pieces(FnCg* c, NotedValues* n) {
    n->first_piece = push_array_zero<u32>(c->scratch, u64{c->vars.count} + 2);
    if (!c->pieces) return;
    u32 count = 0;
    for (u32 p = 0; p < c->order_count; p++) {
        for (u32 k = c->piece_heads[p]; k; k = c->pieces[k].next, count++) n->first_piece[c->pieces[k].var + 2]++;
    }
    for (u32 v = 2; v < c->vars.count + 2; v++) n->first_piece[v] += n->first_piece[v - 1];
    n->pieces = push_array<u64>(c->scratch, u64{count} + 1);
    for (u32 p = 0; p < c->order_count; p++) {
        for (u32 k = c->piece_heads[p]; k; k = c->pieces[k].next) n->pieces[n->first_piece[c->pieces[k].var + 1]++] = u64{p} << 32 | k;
    }
}

}  // namespace

NotedValues* find_noted_values(FnCg* c) {
    NotedValues* n = push_struct_zero<NotedValues>(c->scratch);
    n->fragments.init(c->scratch);
    n->notes.init(c->scratch, c->f->debug_note_count);
    n->entries.init(c->scratch);
    n->active.init(c->scratch, 32);
    n->ranges.init(c->scratch, c->f->debug_note_count);
    find_fragments(c, n);
    find_pieces(c, n);
    find_sites(c);
    const u32 fragments = n->fragments.count, blocks = c->order_count;
    n->active_at = push_array_zero<u32>(c->scratch, u64{fragments} + 1);
    n->last_range = push_array_zero<u32>(c->scratch, u64{fragments} + 1);

    // What each block leaves of a fragment: its last note of it.
    struct Left { u32 position; Operand value; };
    u32* first_left = push_array_zero<u32>(c->scratch, u64{fragments} + 2);
    for (const NotedValue& note : n->notes) first_left[note.fragment + 2]++;
    for (u32 f = 2; f < fragments + 2; f++) first_left[f] += first_left[f - 1];
    Left* left = push_array<Left>(c->scratch, u64{n->notes.count} + 1);
    for (const NotedValue& note : n->notes) left[first_left[note.fragment + 1]++] = Left{c->position[c->block_of[note.at]], note.value};

    Carry carry = {};
    Carry* k = &carry;
    k->c = c;
    find_preds(k);
    k->seen_in = push_array_zero<u32>(c->scratch, blocks);
    k->seen_out = push_array_zero<u32>(c->scratch, blocks);
    k->in = push_array<Operand>(c->scratch, blocks);
    k->out = push_array<Operand>(c->scratch, blocks);
    k->work.init(c->scratch, 32);
    Array<u32> reached = {};
    reached.init(c->scratch, 32);
    for (u32 f = 0; f < fragments && k->steps < MOST_STEPS; f++) {
        k->stamp = f + 1;
        u32 first_block = 0, last_block = blocks;
        if (const u32 site = c->m->debug_vars.data[c->f->first_debug_var + n->fragments[f].var].site) {
            const SiteBlocks& at = c->cg->site_blocks[site];
            if (at.function != static_cast<u32>(c->f - c->m->functions.data)) continue;
            first_block = at.first;
            last_block = at.last;
        }
        k->work.clear();
        reached.clear();
        // (Where a variable is not known is not carried on: a block that nothing is known of counts as that in the end.)
        auto go_on = [&](u32 position, bool known) {
            for (u32 e = k->first_succ[position]; e < k->first_succ[position + 1]; e++) {
                const u32 to = k->succs[e];
                if (to < first_block || to > last_block) continue;
                if (known || (k->seen_in[to] == k->stamp && k->in[to])) k->work.push(to);
            }
        };
        for (u32 e = first_left[f]; e < first_left[f + 1]; e++) {
            if (left[e].position == ~0u) continue;  // (not reached)
            k->seen_out[left[e].position] = k->stamp;
            k->out[left[e].position] = left[e].value;
        }
        for (u32 e = first_left[f]; e < first_left[f + 1]; e++) {
            if (left[e].position != ~0u && (e == first_left[f] || left[e].position != left[e - 1].position)) go_on(left[e].position, k->out[left[e].position] != 0);
        }
        while (k->work.count && k->steps < MOST_STEPS) {
            const u32 position = k->work.pop();
            const bool seen = k->seen_in[position] == k->stamp;
            if (seen && !k->in[position]) continue;
            Operand value = value_before(k, position, false);
            if (!can_enter(c, n, value, position)) value = 0;
            if (seen) {
                if (value == k->in[position]) continue;
                if (rank_of(c, value, position) <= rank_of(c, k->in[position], position)) value = 0;
            } else {
                k->seen_in[position] = k->stamp;
                reached.push(position);
            }
            k->in[position] = value;
            if (k->seen_out[position] != k->stamp) go_on(position, value != 0);
        }
        // Then what was only so for want of knowing better goes.
        for (u32 position : reached) {
            if (k->in[position] && k->first_pred[position + 1] - k->first_pred[position] > 1) k->work.push(position);
        }
        while (k->work.count && k->steps < MOST_STEPS) {
            const u32 position = k->work.pop();
            if (!k->in[position] || k->seen_in[position] != k->stamp || value_before(k, position, true) == k->in[position]) continue;
            k->in[position] = 0;
            if (k->seen_out[position] != k->stamp) go_on(position, false);
        }
        if (k->steps >= MOST_STEPS) break;
        for (u32 position : reached) {
            if (is_value(k->in[position])) n->entries.push(NotedValue{position, f, k->in[position]});
        }
    }
    n->first_entry = push_array_zero<u32>(c->scratch, u64{blocks} + 2);
    for (const NotedValue& entry : n->entries) n->first_entry[entry.at + 2]++;
    for (u32 p = 2; p < blocks + 2; p++) n->first_entry[p] += n->first_entry[p - 1];
    NotedValue* sorted = push_array<NotedValue>(c->scratch, u64{n->entries.count} + 1);
    for (const NotedValue& entry : n->entries) sorted[n->first_entry[entry.at + 1]++] = entry;
    if (n->entries.count) memcpy(n->entries.data, sorted, u64{n->entries.count} * sizeof(NotedValue));
    return n;
}

namespace {

// The value was where `a` says up to `end`, or, with `last`, one byte after that place: an instruction of the machine that
// starts there still finds it.
void end_range(NotedValues* n, const ActiveValue& a, u32 end, u32 last) {
    if (a.reg == VAR_NOWHERE || a.start >= end || (last != ~0u && last < a.start)) return;
    if (const u32 before = n->last_range[a.fragment]) {
        ValueRange* r = &n->ranges[before - 1];
        if (r->end == a.start && r->last == ~0u && r->reg == a.reg && r->offset == a.offset && r->is_float == a.is_float && r->base == a.base) {
            r->end = end;
            r->last = last;
            return;
        }
    }
    ValueRange range = {};
    range.fragment = a.fragment;
    range.start = a.start;
    range.end = end;
    range.last = last;
    range.offset = a.offset;
    range.reg = a.reg;
    range.is_float = a.is_float;
    range.base = a.base;
    n->last_range[a.fragment] = n->ranges.push(range) + 1;
}

void drop(NotedValues* n, u32 k) {
    n->active_at[n->active[k].fragment] = 0;
    n->active[k] = n->active.last();
    n->active.pop();
    if (k < n->active.count) n->active_at[n->active[k].fragment] = k + 1;
}

void begin_value(FnCg* c, NotedValues* n, u32 fragment, Operand value, u32 i, u32 at) {
    const Place place = find_place(c, value, i);
    if (place.reg == VAR_NOWHERE) return;
    n->active_at[fragment] = n->active.push(ActiveValue{fragment, value, at, place.until, place.offset, place.reg, place.is_float, place.base}) + 1;
}

// An argument is in its register from the function's start, and at least until the first instruction of the body.
void begin_argument(FnCg* c, NotedValues* n, const NotedValue& note, u32 at) {
    if (!is_value(note.value) || op_payload(note.value) > min_of(c->f->arg_count, 4u) || !arguments_are_simple(c)) return;
    const u32 k = op_payload(note.value) - 1;
    if (!fills_byte(c, k)) return;
    const bool is_float = c->values[k].cls == C_XMM;
    const Reg reg = is_float ? ARG_XMM[k] : ARG_GPR[k];
    const Place place = find_place(c, note.value, note.at);
    ValueRange range = {};
    range.fragment = note.fragment;
    range.end = at;
    range.last = place.reg == reg ? ~0u : 0;
    range.reg = reg;
    range.is_float = is_float;
    range.arrives = 1;
    n->last_range[note.fragment] = n->ranges.push(range) + 1;
}

}  // namespace

void follow_values(FnCg* c, u32 i) {
    NotedValues* n = c->places;
    const u32 at = asm_at(&c->a);
    if (i == END_OF_BLOCK) {
        // What the last instruction leaves where it was goes on to the next block. It writes the phis there.
        Operand written[32] = {};  // by register: the value that goes there
        constexpr Operand SEVERAL = ~0u;
        bool stored = false;
        visit_successors(c, terminator(c, c->block), [&](u32 to) {
            for (u32 k = c->blocks[to].first_inst; c->insts[k].op == OP_PHI; k++) {
                const Reg home = home_reg(c, &c->values[k]);
                const Operand value = given_by(c, c->insts[k], c->block);
                if (home == NO_REG) stored = true;
                else written[home] = !written[home] || written[home] == value ? value : SEVERAL;
            }
        });
        for (const ActiveValue& a : n->active) {
            const bool intact = a.reg == VAR_IN_FRAME ? !stored : !written[a.reg] || written[a.reg] == a.value;
            const bool stays = intact && (c->values[op_payload(a.value) - 1].flags & VF_CROSS) && same(find_place(c, a.value, i), a);
            end_range(n, a, at, stays ? ~0u : n->before);
            n->active_at[a.fragment] = 0;
        }
        n->active.clear();
        n->before_inst = 0;
        return;
    }
    const u32 first = c->blocks[c->block].first_inst;
    if (i == first) {
        for (u32 k = n->first_entry[c->at]; k < n->first_entry[c->at + 1]; k++) begin_value(c, n, n->entries[k].fragment, n->entries[k].value, i, at);
        const NotedValue* note = std::lower_bound(n->notes.begin(), n->notes.end(), i, [](const NotedValue& x, u32 inst) { return x.at < inst; });
        n->next_note = static_cast<u32>(note - n->notes.begin());
    }
    for (u32 k = 0; k < n->active.count;) {
        ActiveValue* a = &n->active[k];
        const bool made_again = n->before_inst && a->value == op_value(n->before_inst);
        if (!made_again && i < a->until) {
            k++;
            continue;
        }
        const Place place = find_place(c, a->value, i);
        if (!made_again && same(place, *a)) {
            k++;
            continue;
        }
        end_range(n, *a, at, n->before);
        if (made_again || place.reg == VAR_NOWHERE) {
            drop(n, k);
            continue;
        }
        // (What is in the frame after a call was put there before it.)
        const bool before_call = place.reg == VAR_IN_FRAME && c->last_call != ~0u && c->last_call <= at && c->last_call > n->before + 1;
        *a = ActiveValue{a->fragment, a->value, before_call ? c->last_call - 1 : at, place.until, place.offset, place.reg, place.is_float, place.base};
        k++;
    }
    for (; n->next_note < n->notes.count && n->notes[n->next_note].at == i; n->next_note++) {
        const NotedValue note = n->notes[n->next_note];
        if (const u32 active = n->active_at[note.fragment]) {
            if (n->active[active - 1].value == note.value) continue;
            end_range(n, n->active[active - 1], at, ~0u);
            drop(n, active - 1);
        }
        if (c->at == 0 && i == first && !n->last_range[note.fragment]) begin_argument(c, n, note, at);
        begin_value(c, n, note.fragment, note.value, i, at);
    }
    n->before = at;
    n->before_inst = i + 1;
}

void write_var_ranges(FnCg* c, u32 shift, u32 first_var) {
    NotedValues* n = c->places;
    Array<VarRange>* out = &c->cg->var_ranges;
    const u32 first = out->count;
    for (const ValueRange& r : n->ranges) {
        const Fragment& f = n->fragments[r.fragment];
        VarRange range = {};
        range.var = f.var;
        range.start = r.arrives ? 0 : shift + r.start;
        range.end = shift + max_of(r.last == ~0u ? r.end : min_of(r.last + 1, r.end), r.arrives ? 1u : 0u);
        range.offset = is_incoming(r.offset) ? r.offset - INCOMING_SLOT + static_cast<i32>(c->stack_bytes + 8 + pushed_bytes(c->saved)) : r.offset;
        range.at = static_cast<u16>(f.offset);
        range.size = static_cast<u16>(f.size);
        range.reg = r.reg;
        range.is_float = r.is_float;
        range.is_part = f.part;
        range.base = r.base;
        if (range.start < range.end) out->push(range);
    }
    std::sort(out->data + first, out->data + out->count, [](const VarRange& x, const VarRange& y) {
        if (x.var != y.var) return x.var < y.var;
        if (x.at != y.at) return x.at < y.at;
        if (x.reg != y.reg) return x.reg < y.reg;
        if (x.offset != y.offset) return x.offset < y.offset;
        if (x.base != y.base) return x.base < y.base;
        return x.start != y.start ? x.start < y.start : x.end < y.end;
    });
    for (u32 k = first; k < out->count;) {
        VarPlace* place = &c->cg->vars[first_var + out->data[k].var];
        const u32 start = k;
        while (k < out->count && out->data[k].var == out->data[start].var) k++;
        if (place->reg != VAR_NOWHERE) continue;
        place->reg = VAR_IN_RANGES;
        place->first_range = start;
        place->range_count = k - start;
    }
}

namespace {

bool noted_integer(const FnCg* c, Operand value, i64* out) {
    if (op_kind(value) == OPK_IMM) {
        *out = op_imm_value(value);
        return true;
    }
    if (op_kind(value) != OPK_CONST) return false;
    const Const& k = c->m->consts[op_payload(value)];
    if (k.kind != CK_INT && k.kind != CK_ZERO) return false;
    *out = k.kind == CK_INT ? static_cast<i64>(k.bits) : 0;
    return true;
}

}  // namespace

void write_var_constants(FnCg* c, u32 first_var) {
    const Slice<const DebugNote> notes = {c->m->debug_notes.data + c->f->first_debug_note, c->f->debug_note_count};
    // (One that is a constant only for a while has no place then: CodeView has a constant's value for a whole scope.)
    u8* differs = push_array_zero<u8>(c->scratch, u64{c->f->debug_var_count} + 1);
    for (const DebugNote& note : notes) {
        VarPlace* place = &c->cg->vars[first_var + note.var];
        if ((place->reg != VAR_NOWHERE && place->reg != VAR_CONSTANT) || differs[note.var]) continue;
        i64 value = 0;
        const u32 unused = 64 - min_of(note.size, 8u) * 8;
        differs[note.var] = (note.flags & NOTE_PART) || (place->node & DEBUG_VAR_POINTER) || !note.size || note.size > 8 || !noted_integer(c, note.value, &value);
        value = static_cast<i64>(static_cast<u64>(value) << unused) >> unused;
        if (place->reg == VAR_CONSTANT && place->value != value) differs[note.var] = 1;
        place->reg = differs[note.var] ? VAR_NOWHERE : VAR_CONSTANT;
        place->value = value;
        place->size = static_cast<u8>(note.size);
    }
}

}  // namespace uc::be
