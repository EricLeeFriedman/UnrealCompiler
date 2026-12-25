// A block that keeps more numbers and vectors than there are registers for is put in an order that keeps fewer.
//
// The inverse of a matrix written with vectors names all its parts first and then works on them. In that order 19 vectors are
// wanted at once, and some go to the frame and back in every round; in another 12 are enough. The program's order is all a
// one-pass code generator has, so it is changed here.
//
// The order is found from the end of the block to its start, where what is chosen next is one of the instructions whose uses all
// are chosen. An instruction that makes a value frees its register there, and one that uses a value for the last time takes
// one. The best next step does not always lead to the best order, so the KEPT best beginnings (of the end) are followed side by
// side. Two that have chosen the same instructions keep the same values, whatever their order, so only the better one goes on.
//
// What works on no vector is not chosen but follows as soon as its uses are there, which leaves integers about as they were.
// Memory is written, and calls are made, in the order they were; a load moves only over what does not write. This runs after all
// passes that look for instructions next to each other. Few blocks are looked at, and most code has none.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

constexpr u32 REGISTERS = 14;    // for values: of the 16, one is the code generator's, and one is for a result beside its operands
constexpr u32 MOST_INSTS = 512;  // of a block that is looked at
constexpr u32 KEPT = 8;
constexpr u32 NO_REGISTER = OPT_NONE;

// The end of the block in some order.
struct Tail {
    u64* chosen;  // by instruction of the block
    u64* ready;   // may be chosen next
    u64* live;    // by value: wanted by what is chosen, and not made there
    u64 key;      // of the set `chosen`
    u32 count;    // of `live`
    u32 over;     // by how many registers too few there are, over all steps
    u32 area;     // how many values are kept, over all steps
};
struct Step { u32 from, inst; };  // the entry among those kept a step before, and what was chosen
struct Ordering {
    Opt* o;
    View in;
    u32* place;         // by instruction: which block it is in
    u8* leaves;         // by instruction: something in another block, or a phi, uses it
    u32* value_of;      // by instruction: the value it makes or is another name for, in the block being looked at, or NO_REGISTER
    // Of that block, by instruction after its phis:
    u32 first, count, words, value_words;
    u32* makes;         // the value it makes, or NO_REGISTER
    u32* first_use;     // and one more: its entries in `uses`
    Array<u32> uses;    // the values it uses, each once
    u32* first_before;  // and one more: its entries in `before`
    Array<u32> before;  // what has to come before it
    u64* after;         // `words` for each: what has to come after it
    u64* live_out;
    u32 steps;          // how many work on vectors
};

bool has_bit(const u64* bits, u32 i) { return bits[i / 64] >> (i % 64) & 1; }
void set_bit(u64* bits, u32 i) { bits[i / 64] |= u64{1} << (i % 64); }
void clear_bit(u64* bits, u32 i) { bits[i / 64] &= ~(u64{1} << (i % 64)); }

enum Room : u8 { ROOM_NONE, ROOM_REGISTER, ROOM_MORE };  // what a value of a type takes of the vector registers
Room room_of(Module* m, TypeId t) {
    const u8 kind = m->types.data[t].kind;
    if (kind == TY_FLOAT || kind == TY_DOUBLE || kind == TY_HALF) return ROOM_REGISTER;
    if (kind != TY_VECTOR) return ROOM_NONE;
    return type_size(m, t) <= 16 ? ROOM_REGISTER : ROOM_MORE;
}
Room room_of_result(const Ordering* s, const Inst& inst) {
    Module* m = s->o->m;
    return room_of(m, inst_result_type(m, &m->functions.data[s->o->function], &inst));
}

// Whether an instruction only makes a value of its operands. The others stay in their order.
bool only_makes(const Ordering* s, const Inst& inst) {
    if (inst.op == OP_LOAD) return is_plain(inst);
    if (is_call(inst)) {
        const u16 flags = callee_flags(s->o, call_words(s->in.extra, inst));
        return inst.op == OP_CALL && (flags & SYM_INTRINSIC) && (flags & SYM_NOMEM) && (flags & SYM_PURE);
    }
    if (inst.op == OP_UDIV || inst.op == OP_SDIV || inst.op == OP_UREM || inst.op == OP_SREM) return false;
    return (inst.op >= OP_ADD && inst.op <= OP_BITCAST) || inst.op == OP_PTRADD || inst.op == OP_GEP || inst.op == OP_SELECT || inst.op == OP_SHUFFLEVECTOR ||
           inst.op == OP_INSERTELEMENT || inst.op == OP_EXTRACTELEMENT || inst.op == OP_FNEG || inst.op == OP_ICMP || inst.op == OP_FCMP;
}

// The operand that `inst` is another name for: the same register holds both.
Operand renamed(const Ordering* s, const Inst& inst) {
    Module* m = s->o->m;
    if (inst.op == OP_BITCAST) return room_of(m, inst.type) == ROOM_REGISTER && room_of(m, inst.b) == ROOM_REGISTER ? inst.a : 0;
    if (inst.op != OP_EXTRACTELEMENT || room_of(m, inst.type) != ROOM_REGISTER) return 0;
    const u32* x = s->in.extra + inst.b;
    i64 at = 0;
    return room_of(m, x[0]) == ROOM_REGISTER && int_value(m, x[1], x[2], &at) && at == 0 ? inst.a : 0;
}

const Array<Operand*>& operands_of(const Ordering* s, u32 i) {
    s->o->slots.clear();
    inst_operand_slots(s->o->m, const_cast<u32*>(s->in.extra), const_cast<Inst*>(&s->in.insts[i]), &s->o->slots);
    return s->o->slots;
}

// Whether a block may be put in another order, and has enough values for that to matter.
bool worth_a_look(const Ordering* s, const Block& block) {
    if (block.inst_count > MOST_INSTS) return false;
    u32 values = 0;
    for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
        const Inst& inst = s->in.insts[i];
        if (op_is_pad(inst.op) || inst.op == OP_ALLOCA) return false;
        if (is_call(inst)) {
            // (A call that is one leaves few registers as they are.)
            const CallWords* call = call_words(s->in.extra, inst);
            if (!(callee_flags(s->o, call) & SYM_INTRINSIC)) return false;
        }
        // (What a comparison leaves in the flags has to be used at once.)
        if (inst.op == OP_FCMP && room_of(s->o->m, inst.type) == ROOM_REGISTER && s->o->m->types.data[inst.type].kind != TY_VECTOR) return false;
        const Room room = room_of_result(s, inst);
        if (room == ROOM_MORE) return false;
        values += room == ROOM_REGISTER;
    }
    return values > REGISTERS;
}

// Finds what uses what in block `b`, and what has to stay before what.
void read_block(Ordering* s, u32 b) {
    Opt* o = s->o;
    const View& in = s->in;
    const Block& block = in.blocks[b];
    s->first = block.first_inst;
    const u32 end = block.first_inst + block.inst_count;
    while (in.insts[s->first].op == OP_PHI) s->first++;
    const u32 n = s->count = end - s->first;
    s->words = (n + 63) / 64;
    s->makes = push_array<u32>(o->scratch, n);
    s->first_use = push_array<u32>(o->scratch, u64{n} + 1);
    s->first_before = push_array<u32>(o->scratch, u64{n} + 1);
    s->after = push_array_zero<u64>(o->scratch, u64{n} * s->words);
    s->uses.init(o->scratch, u64{n} * 2);
    s->before.init(o->scratch, u64{n} * 3);
    bool again = false;  // the block is a loop
    o->block_slots.clear();
    inst_successor_slots(const_cast<u32*>(in.extra), const_cast<Inst*>(&block_end(in, b)), &o->block_slots);
    for (const u32* to : o->block_slots) again |= *to == b;

    Array<u32> outside = {};  // instructions elsewhere, or phis, whose values are used here
    outside.init(o->scratch, 16);
    Array<u32> stays = {};  // values that are wanted after the block
    stays.init(o->scratch, 16);
    u32 values = 0, last_ordered = OPT_NONE, loads_from = 0;
    s->steps = 0;
    for (u32 k = 0; k < n; k++) {
        const u32 i = s->first + k;
        const Inst& inst = in.insts[i];
        s->first_use[k] = s->uses.count;
        s->first_before[k] = s->before.count;
        s->makes[k] = NO_REGISTER;
        const bool moves = only_makes(s, inst);
        const Operand other = renamed(s, inst);
        for (const Operand* slot : operands_of(s, i)) {
            if (!is_value(*slot)) continue;
            const u32 made = op_payload(*slot) - 1;
            const bool here = made >= s->first && made < i;
            if (here) s->before.push(made - s->first);
            if (!here && s->value_of[made] == NO_REGISTER && room_of_result(s, in.insts[made]) == ROOM_REGISTER) {
                s->value_of[made] = values;
                outside.push(made);
                if (again && (made < block.first_inst || made >= end)) stays.push(values);  // (in every round)
                values++;
            }
            const u32 value = s->value_of[made];
            if (value == NO_REGISTER || other) continue;
            UC_ASSERT(value < values);
            bool known = false;
            for (u32 u = s->first_use[k]; u < s->uses.count; u++) known |= s->uses.data[u] == value;
            if (!known) s->uses.push(value);
        }
        if (is_value(other)) {
            s->value_of[i] = s->value_of[op_payload(other) - 1];
        } else if (room_of_result(s, inst) == ROOM_REGISTER) {
            s->makes[k] = s->value_of[i] = values++;
        }
        if (s->leaves[i] && s->value_of[i] != NO_REGISTER) stays.push(s->value_of[i]);
        // What stays in its order: after the one before it, and after the loads since then.
        if (inst.op == OP_LOAD || !moves) {
            if (last_ordered != OPT_NONE) s->before.push(last_ordered);
        }
        if (!moves) {
            for (u32 l = loads_from; l < k; l++) {
                if (in.insts[s->first + l].op == OP_LOAD) s->before.push(l);
            }
            last_ordered = k;
            loads_from = k + 1;
        }
        // (The end of the block comes after all.)
        if (k + 1 == n) {
            for (u32 l = 0; l < k; l++) s->before.push(l);
        }
        for (u32 e = s->first_before[k]; e < s->before.count; e++) set_bit(s->after + u64{s->before.data[e]} * s->words, k);
        s->steps += s->uses.count != s->first_use[k];
    }
    s->first_use[n] = s->uses.count;
    s->first_before[n] = s->before.count;
    s->value_words = values / 64 + 1;
    s->live_out = push_array_zero<u64>(o->scratch, s->value_words);
    for (u32 value : stays) set_bit(s->live_out, value);
    // (For the next block these are values from outside.)
    for (u32 made : outside) s->value_of[made] = NO_REGISTER;
    for (u32 i = s->first; i < end; i++) s->value_of[i] = NO_REGISTER;
}

bool works_on_values(const Ordering* s, u32 k) { return s->first_use[k] != s->first_use[k + 1]; }

void tail_init(const Ordering* s, Tail* t) {
    t->chosen = push_array<u64>(s->o->scratch, s->words);
    t->ready = push_array<u64>(s->o->scratch, s->words);
    t->live = push_array<u64>(s->o->scratch, s->value_words);
}

void tail_start(const Ordering* s, Tail* t) {
    memset(t->chosen, 0, u64{s->words} * 8);
    memset(t->ready, 0, u64{s->words} * 8);
    memcpy(t->live, s->live_out, u64{s->value_words} * 8);
    t->key = 0;
    t->count = t->over = t->area = 0;
    for (u32 v = 0; v < s->value_words * 64; v++) t->count += has_bit(t->live, v);
    set_bit(t->ready, s->count - 1);
}

void tail_copy(const Ordering* s, Tail* to, const Tail& from) {
    memcpy(to->chosen, from.chosen, u64{s->words} * 8);
    memcpy(to->ready, from.ready, u64{s->words} * 8);
    memcpy(to->live, from.live, u64{s->value_words} * 8);
    to->key = from.key;
    to->count = from.count;
    to->over = from.over;
    to->area = from.area;
}

u64 key_of(u32 k) { return hash_u64(u64{k} + 1); }

// How many values are wanted before instruction `k`, when it comes before those of `t`.
u32 wanted_with(const Ordering* s, const Tail& t, u32 k) {
    u32 count = t.count;
    if (s->makes[k] != NO_REGISTER) count -= has_bit(t.live, s->makes[k]);
    for (u32 u = s->first_use[k]; u < s->first_use[k + 1]; u++) count += !has_bit(t.live, s->uses.data[u]);
    return count;
}

// Puts instruction `k` before those of `t`.
void choose(const Ordering* s, Tail* t, u32 k) {
    t->count = wanted_with(s, *t, k);
    if (s->makes[k] != NO_REGISTER) clear_bit(t->live, s->makes[k]);
    for (u32 u = s->first_use[k]; u < s->first_use[k + 1]; u++) set_bit(t->live, s->uses.data[u]);
    if (works_on_values(s, k)) {
        t->over += t->count > REGISTERS ? t->count - REGISTERS : 0;
        t->area += t->count;
    }
    t->key ^= key_of(k);
    set_bit(t->chosen, k);
    clear_bit(t->ready, k);
    for (u32 e = s->first_before[k]; e < s->first_before[k + 1]; e++) {
        const u32 other = s->before.data[e];
        const u64* after = s->after + u64{other} * s->words;
        bool all = true;
        for (u32 w = 0; w < s->words && all; w++) all = (after[w] & ~t->chosen[w]) == 0;
        if (all) set_bit(t->ready, other);
    }
}

// The last instruction before `k` that may be chosen next, or OPT_NONE.
u32 last_ready(const Tail& t, u32 k) {
    while (k-- > 0) {
        if (!t.ready[k / 64]) k &= ~63u;
        else if (has_bit(t.ready, k)) return k;
    }
    return OPT_NONE;
}

// Then all that uses no vector and whose uses are chosen, the last ones first. They are added to `order`, if there is one.
void follow_up(const Ordering* s, Tail* t, Array<u32>* order) {
    for (bool any = true; any;) {
        any = false;
        for (u32 k = last_ready(*t, s->count); k != OPT_NONE && !any; k = last_ready(*t, k)) {
            if (works_on_values(s, k)) continue;
            choose(s, t, k);
            if (order) order->push(k);
            any = true;
        }
    }
}

// Puts the instructions of the block that was read in a better order, the last one first. False: there is none that is much better.
bool find_order(const Ordering* s, Array<u32>* order) {
    Arena* scratch = s->o->scratch;
    Tail now = {};
    tail_init(s, &now);
    tail_start(s, &now);
    for (u32 k = s->count; k-- > 0;) choose(s, &now, k);
    if (!now.over) return false;
    const u32 over = now.over;

    struct Next { u64 key; u32 from, inst, over, area; };
    Tail tails[2][KEPT] = {};
    for (u32 k = 0; k < KEPT; k++) {
        tail_init(s, &tails[0][k]);
        tail_init(s, &tails[1][k]);
    }
    Step* steps = push_array<Step>(scratch, u64{s->steps} * KEPT);
    tail_start(s, &tails[0][0]);
    follow_up(s, &tails[0][0], nullptr);
    u32 kept = 1;
    for (u32 step = 0; step < s->steps; step++) {
        const Tail* from = tails[step % 2];
        Tail* to = tails[(step + 1) % 2];
        Next next[KEPT] = {};
        u32 found = 0;
        for (u32 f = 0; f < kept; f++) {
            for (u32 k = last_ready(from[f], s->count); k != OPT_NONE; k = last_ready(from[f], k)) {
                const u32 count = wanted_with(s, from[f], k);
                const Next one = {from[f].key ^ key_of(k), f, k, from[f].over + (count > REGISTERS ? count - REGISTERS : 0), from[f].area + count};
                auto better = [](const Next& x, const Next& y) { return x.over != y.over ? x.over < y.over : x.area < y.area; };
                // (Among equals the first stays: of the instructions, the one that was last.)
                u32 same = 0;
                while (same < found && next[same].key != one.key) same++;
                if (same < found && !better(one, next[same])) continue;
                if (same == found && found == KEPT && !better(one, next[KEPT - 1])) continue;
                u32 at = same < found ? same : found < KEPT ? found++ : KEPT - 1;
                for (; at > 0 && better(one, next[at - 1]); at--) next[at] = next[at - 1];
                next[at] = one;
            }
        }
        UC_CHECK(found);
        for (u32 k = 0; k < found; k++) {
            steps[u64{step} * KEPT + k] = Step{next[k].from, next[k].inst};
            tail_copy(s, &to[k], from[next[k].from]);
            choose(s, &to[k], next[k].inst);
            follow_up(s, &to[k], nullptr);
        }
        kept = found;
        if (to[0].over * 2 > over) return false;
    }
    // The way there, and once more from the start with all that follows.
    u32* way = push_array<u32>(scratch, s->steps);
    for (u32 step = s->steps, at = 0; step-- > 0;) {
        way[step] = steps[u64{step} * KEPT + at].inst;
        at = steps[u64{step} * KEPT + at].from;
    }
    tail_start(s, &now);
    order->clear();
    follow_up(s, &now, order);
    for (u32 step = 0; step < s->steps; step++) {
        choose(s, &now, way[step]);
        order->push(way[step]);
        follow_up(s, &now, order);
    }
    UC_CHECK(order->count == s->count);
    return true;
}

// A note of a variable is behind the value it names, and behind the notes that came before it.
void notes_behind_values(Body* out) {
    u32 note = 0;
    for (const Block& block : out->blocks) {
        const u32 end = block.first_inst + block.inst_count;
        u32 least = 0;
        while (note < out->notes.count && out->notes.data[note].at < block.first_inst) note++;
        for (; note < out->notes.count && out->notes.data[note].at < end; note++) {
            DebugNote* n = &out->notes.data[note];
            const u32 made = is_value(n->value) ? op_payload(n->value) - 1 : 0;
            if (made >= n->at && made < end - 1) n->at = made + 1;
            least = n->at = max_of(n->at, least);
        }
    }
}

}  // namespace

bool opt_order(Opt* o, const View& in, Body* out) {
    if (!opt_on(o, OPT_ORDER)) return false;
    Ordering ordering = {};
    Ordering* s = &ordering;
    s->o = o;
    s->in = in;
    u32* new_order = nullptr;  // by instruction: the one that is there now, or OPT_NONE when the block is as it was
    for (u32 b = 0; b < in.block_count; b++) {
        if (!worth_a_look(s, in.blocks[b])) continue;
        if (!s->place) {
            s->place = push_array_zero<u32>(o->scratch, in.inst_count);
            s->leaves = push_array_zero<u8>(o->scratch, in.inst_count);
            s->value_of = push_array<u32>(o->scratch, in.inst_count);
            memset(s->value_of, 0xFF, u64{in.inst_count} * 4);
            for (u32 k = 0; k < in.block_count; k++) {
                for (u32 i = 0; i < in.blocks[k].inst_count; i++) s->place[in.blocks[k].first_inst + i] = k + 1;
            }
            for (u32 i = in.arg_count; i < in.inst_count; i++) {
                if (!s->place[i]) continue;
                for (const Operand* slot : operands_of(s, i)) {
                    if (is_value(*slot) && (in.insts[i].op == OP_PHI || s->place[op_payload(*slot) - 1] != s->place[i])) s->leaves[op_payload(*slot) - 1] = 1;
                }
            }
        }
        read_block(s, b);
        Array<u32> order = {};
        order.init(o->scratch, s->count);
        if (!find_order(s, &order) || !opt_may(o, OPT_ORDER)) continue;
        if (!new_order) {
            new_order = push_array<u32>(o->scratch, in.inst_count);
            memset(new_order, 0xFF, u64{in.inst_count} * 4);
        }
        for (u32 k = 0; k < s->count; k++) new_order[s->first + k] = s->first + order.data[s->count - 1 - k];
    }
    if (!new_order) return false;

    Operand* map = push_array_zero<Operand>(o->scratch, in.inst_count);
    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) {
        body_put(out, in.insts[i], 0);
        map[i] = op_value(i + 1);
    }
    for (u32 b = 0; b < in.block_count; b++) {
        body_open(out);
        const Block& block = in.blocks[b];
        u32 furthest = 0;
        for (u32 at = block.first_inst; at < block.first_inst + block.inst_count; at++) {
            const u32 i = new_order[at] == OPT_NONE ? at : new_order[at];
            const u32 copy = body_copy(o, out, in, i, in.locs ? in.locs[i] : 0);
            map[i] = op_value(copy + 1);
            // (A note goes with the first instruction that was behind it.)
            if (out->from.arena && i < furthest) out->from.data[copy] = 0;
            furthest = max_of(furthest, i);
        }
        body_close(out);
    }
    for (u32 i = in.arg_count; i < out->insts.count; i++) {
        o->slots.clear();
        inst_operand_slots(o->m, out->extra.data, &out->insts.data[i], &o->slots);
        for (Operand* slot : o->slots) {
            if (is_value(*slot)) *slot = map[op_payload(*slot) - 1];
        }
    }
    carry_over(o, in, out, map, nullptr);
    notes_behind_values(out);
    return true;
}

}  // namespace uc::be
