// Stack slots that are never in use at the same time share a place in the frame.
//
// A function that is copied into its caller brings its slots along, and each copy has its own:
//
//     first();  second();  third();        (three slots of 48 bytes, of which one is in use at a time)
//
// The inliner marks where the slots of a copy begin to be used and where that is over (SlotMark). What lies between is
// followed through the blocks here: a slot is in use from its first mark, or from where its address is named, on every way
// up to the mark that ends it. Two slots of which one comes into use while the other is may not share a place.
//
// A slot whose end is not reached, as when an exception leaves the copy, stays in use from there on.

#include "backend/cg.h"

#include <algorithm>
#include <bit>

namespace uc::be {

namespace {

constexpr u32 MOST_SHARED = 1024;           // slots looked at; the others have places of their own
constexpr u64 MOST_WORDS = u64{1} << 20;    // of the sets of all blocks

struct Sharing {
    FnCg* c;
    u32 words;       // of a set of slots
    u32* slot_of;    // by instruction: the slot that it is, or a constant distance or an index into one, plus one
    u64* meets;      // by slot, a set: those in use at some time with it
    u64* now;        // those in use
    Array<Operand*> operands;
    Array<u32*> targets;
};

// Follows one block from `now`. `note`: writes down which slots meet.
void follow(Sharing* s, const Block& block, bool note) {
    FnCg* c = s->c;
    const auto start = [&](u32 slot) {
        u64* word = &s->now[slot / 64];
        const u64 bit = u64{1} << slot % 64;
        if (*word & bit) return;
        *word |= bit;
        if (!note) return;
        for (u32 w = 0; w < s->words; w++) s->meets[u64{slot} * s->words + w] |= s->now[w];
    };
    for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
        Inst* inst = const_cast<Inst*>(&c->insts[i]);
        if (inst->op == OP_ALLOCA) continue;
        if (is_slot_mark(*inst)) {
            const u32 slot = is_value(inst->b) ? s->slot_of[op_payload(inst->b) - 1] : 0;
            if (!slot) continue;
            if (inst->sub == SLOT_STARTS) start(slot - 1);
            else s->now[(slot - 1) / 64] &= ~(u64{1} << (slot - 1) % 64);
            continue;
        }
        s->operands.clear();
        inst_operand_slots(c->m, const_cast<u32*>(c->extra), inst, &s->operands);
        for (const Operand* o : s->operands) {
            if (is_value(*o) && s->slot_of[op_payload(*o) - 1]) start(s->slot_of[op_payload(*o) - 1] - 1);
        }
    }
}

bool can_share(const Sharing* s, u32 a, u32 b) { return !(s->meets[u64{a} * s->words + b / 64] >> b % 64 & 1) && !(s->meets[u64{b} * s->words + a / 64] >> a % 64 & 1); }

}  // namespace

void share_slots(FnCg* c, Slice<SharedSlot> slots) {
    const u32 n = static_cast<u32>(min_of<u64>(slots.count, MOST_SHARED));
    const auto alone = [&](u64 from) {
        for (u64 k = from; k < slots.count; k++) c->values[slots[k].inst].slot = frame_alloc(c, slots[k].size, slots[k].align);
    };
    const u32 words = (n + 63) / 64;
    if (n < 2 || u64{words} * c->order_count > MOST_WORDS) return alone(0);
    // The largest first, so that a place has room for all that are given it.
    std::sort(slots.begin(), slots.begin() + n, [](const SharedSlot& a, const SharedSlot& b) { return a.size != b.size ? a.size > b.size : a.inst < b.inst; });
    Temp temp = temp_begin(c->scratch);
    Sharing s = {};
    s.c = c;
    s.words = words;
    s.slot_of = push_array_zero<u32>(c->scratch, c->f->inst_count);
    s.meets = push_array_zero<u64>(c->scratch, u64{words} * n);
    s.now = push_array<u64>(c->scratch, words);
    s.operands.init(c->scratch, 64);
    s.targets.init(c->scratch, 16);
    for (u32 k = 0; k < n; k++) s.slot_of[slots[k].inst] = k + 1;
    u32* position = push_array<u32>(c->scratch, c->f->block_count);
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        position[c->order[k]] = k;
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            const Inst& inst = c->insts[i];
            const Operand base = inst.op == OP_PTRADD ? inst.a : inst.op == OP_GEP ? c->extra[inst.a] : 0;
            if (is_value(base)) s.slot_of[i] = s.slot_of[op_payload(base) - 1];
        }
    }
    // What is in use where a block starts: what is at the end of any before it.
    u64* arrives = push_array_zero<u64>(c->scratch, u64{words} * c->order_count);
    const auto arrive = [&](u32 k) { memcpy(s.now, arrives + u64{k} * words, words * sizeof(u64)); };
    for (bool changed = true; changed;) {
        changed = false;
        for (u32 k = 0; k < c->order_count; k++) {
            const Block& b = c->blocks[c->order[k]];
            arrive(k);
            follow(&s, b, false);
            s.targets.clear();
            inst_successor_slots(const_cast<u32*>(c->extra), const_cast<Inst*>(&c->insts[b.first_inst + b.inst_count - 1]), &s.targets);
            for (const u32* target : s.targets) {
                if (*target == NO_BLOCK) continue;
                const u32 to = position[*target];
                u64* there = arrives + u64{to} * words;
                for (u32 w = 0; w < words; w++) {
                    if (!(s.now[w] & ~there[w])) continue;
                    there[w] |= s.now[w];
                    changed |= to <= k;
                }
            }
        }
    }
    for (u32 k = 0; k < c->order_count; k++) {
        arrive(k);
        // (Two that are in use on different ways here may each come into use again before the other ends.)
        for (u32 w = 0; w < words; w++) {
            for (u64 left = s.now[w]; left; left &= left - 1) {
                const u32 slot = w * 64 + static_cast<u32>(std::countr_zero(left));
                for (u32 v = 0; v < words; v++) s.meets[u64{slot} * words + v] |= s.now[v];
            }
        }
        follow(&s, c->blocks[c->order[k]], true);
    }
    // Each goes to the first place all of whose slots it never meets.
    i32* at = push_array<i32>(c->scratch, n);  // by place: the slot it was made for, then where it is
    u32 places = 0;
    for (u32 k = 0; k < n; k++) {
        u32 place = 0;
        for (; place < places; place++) {
            bool fits = true;
            for (u32 other = 0; other < k && fits; other++) fits = slots[other].place != place || (slots[other].align >= slots[k].align && can_share(&s, k, other));
            if (fits) break;
        }
        slots[k].place = place;
        if (place == places) at[places++] = static_cast<i32>(k);
    }
    // The small ones first: an address up to 127 bytes away takes three bytes less.
    for (u32 place = places; place-- > 0;) at[place] = frame_alloc(c, slots[at[place]].size, slots[at[place]].align);
    for (u32 k = 0; k < n; k++) c->values[slots[k].inst].slot = at[slots[k].place];
    temp_end(temp);
    alone(n);
}

}  // namespace uc::be
