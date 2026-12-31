// Where the code of a loop goes, once all of a function's is there.
//
// The blocks are generated in an order in which a value is made before it is used, so the last block of a loop,
// which goes back to its start, comes after everything else in it:
//
//     head: ..; je last            head -> last is taken, and last -> head is
//           ..
//     last: ..; jb head
//
// The way from the head past what is only sometimes done takes two jumps each time around. With the last block
// first it takes one, and so does the other way:
//
//           jmp head
//     last: ..; jae after
//     head: ..; je last
//           ..; jmp last
//     after:
//
// A processor goes on past one taken jump in a cycle at most, so that is a cycle of a short loop.
//
// Where the last block only jumps back, as after a head that asks two things of which the second leaves the loop, the loop starts
// after that second question:
//
//     head: ..; jne rare                 jmp head
//           ..; je after           more: ..
//           ..; jmp head           head: ..; jne rare
//     after:                             ..; jne more
//                                  after:
//
// What is done only on a way out of the loop is written where the way starts, and everything else jumps over it. It goes
// to the end of the function:
//
//     ..; jne more                 ..; je out
//     mov eax, r10d; jmp done      more: ..
//     more: ..                     (after the function) out: mov eax, r10d; jmp done
//
// So does what comes back but has a breakpoint in it, as a check that fails does: it is there for what never happens. And so do,
// outside loops too, the blocks that the program seldom comes to (BF_COLD).
// (The end of the function itself: its funclets come after that.)
//
// Nothing in the blocks changes, and only bytes are moved here.

#include "backend/cg.h"

#include <algorithm>

namespace uc::be {

namespace {

constexpr u32 LARGEST_LOOP = 1024;  // bytes: the jump saved is nothing beside more than that
constexpr u32 JCC_SIZE = 6, JMP_SIZE = 5;

// Code that stays together: from `start` to where the next piece starts, in the order it was generated in.
struct Piece {
    u32 start;
    u32 now;  // where it starts now
};
UC_ASSERT_PLAIN_DATA(Piece);

// What goes to the end of the function: from after the jump over it, which is in Asm::fixups, to where that goes.
struct Cut {
    u32 jump;
    u32 from, to;
    u32 label;  // LABEL_BIT | the label of where it is now
    bool returns;  // it goes on to what follows it
    u32 back;      // and that is this block or label, or 0: where the jump over it goes
    u8 before;     // the size of the jump, right before it, that is no longer needed, or 0
    bool asks;     // that is one on a condition: the opposite one takes its place, and goes to where the code is now
};
UC_ASSERT_PLAIN_DATA(Cut);

// A loop to change. Its bytes are, in this order: a padding, `head`, `last`, and what is at `after`.
struct Turn {
    u32 pad;               // in FnCg::pads
    u32 head, last, after;
    u32 back;              // the jump back, in Asm::fixups, or 0: the last block stays where it is
    u32 head_block, last_block;
    u32 split, leaves;     // where the loop is to start, after the jump `leaves`, or 0
    u32 first_cut, end_cut;
    bool falls;            // what is before `last` goes on into it
    u32 ends;              // the jump out of the loop right before `last`, or 0: it goes on to `last` instead, when the loop goes on
};
UC_ASSERT_PLAIN_DATA(Turn);

bool is_jump(const Fixup& fix) { return (fix.target & JUMP_BIT) != 0; }
bool is_jcc(const Asm& a, const Fixup& fix) { return is_jump(fix) && a.start[fix.offset - 1] != 0xE9; }

u32 first_fixup(const Fixup* fixups, u32 count, u32 offset) {
    return static_cast<u32>(std::lower_bound(fixups, fixups + count, offset, [](const Fixup& fix, u32 at) { return fix.offset < at; }) - fixups);
}

// Whether all blocks from `from` up to `to` are ones the program seldom comes to.
bool is_cold(const FnCg* c, u32 own_blocks, u32 from, u32 to) {
    const u32* at = std::lower_bound(c->order, c->order + own_blocks, from, [&](u32 block, u32 offset) { return c->block_start[block] < offset; });
    if (at == c->order + own_blocks || c->block_start[*at] != from) return false;
    for (; at < c->order + own_blocks && c->block_start[*at] < to; at++) {
        if (!(c->block_flags[*at] & (BF_COLD | BF_PASSED))) return false;
    }
    return true;
}

bool has_trap(const FnCg* c, u32 from, u32 to) {
    for (u32 at : c->traps) {
        if (at >= from && at < to) return true;
    }
    return false;
}

u32 place_of(const FnCg* c, const Fixup& fix) {
    const u32 to = fix.target & ~JUMP_BIT;
    return (to & LABEL_BIT) ? c->a.labels[to & ~LABEL_BIT] : c->block_start[to];
}

// Where the loop, up to `end`, is to start when it ends with a jump to its head: after a jump out of it, best after one to what follows it.
void find_split(const FnCg* c, u32 head, u32 end, u32 first_fix, u32 end_fix, const Array<Cut>& cuts, Turn* t) {
    const Asm& a = c->a;
    if (end_fix == first_fix) return;
    const Fixup& back = a.fixups[end_fix - 1];
    if (back.target != (head | JUMP_BIT) || is_jcc(a, back) || back.offset + 4 != end) return;
    bool to_next = false;
    for (u32 n = first_fix, cut = t->first_cut; n + 1 < end_fix && !to_next; n++) {
        const Fixup& jump = a.fixups[n];
        while (cut < t->end_cut && cuts[cut].to <= jump.offset) cut++;
        if (!is_jcc(a, jump) || (cut < t->end_cut && (cuts[cut].jump == n || cuts[cut].from <= jump.offset))) continue;
        const u32 to = place_of(c, jump);
        if (to >= t->head && to < end) continue;
        to_next = to == end;
        if (t->split && !to_next) continue;
        t->split = jump.offset + 4;
        t->leaves = n;
    }
}

// Finds what is to gain in the loop, if anything.
bool find_turn(FnCg* c, const Loop& loop, u32 own_blocks, Turn* t, Array<Cut>* cuts) {
    const Asm& a = c->a;
    const u32 head = c->order[loop.first], last = c->order[loop.last];
    t->head_block = head;
    t->last_block = last;
    t->head = c->block_start[head];
    t->last = c->block_start[last];
    const u32 end = loop.last + 1 < own_blocks ? c->block_start[c->order[loop.last + 1]] : c->body_end;
    if (t->last <= t->head || end - t->head > LARGEST_LOOP) return false;
    t->after = end;
    const u32 first_fix = first_fixup(a.fixups.data, a.fixups.count, t->head), last_fix = first_fixup(a.fixups.data, a.fixups.count, t->last);
    // (The last of the jumps back: the others may stay as they are.)
    u32 end_fix = last_fix;
    for (; end_fix < a.fixups.count && a.fixups[end_fix].offset < end; end_fix++) {
        if (a.fixups[end_fix].target == (head | JUMP_BIT) && is_jcc(a, a.fixups[end_fix])) t->back = end_fix;
    }
    t->first_cut = cuts->count;
    bool jumped_to = false;
    for (u32 n = first_fix, next = first_fix; n < (t->back ? t->back : end_fix); n = next) {
        next = n + 1;
        const Fixup& jump = a.fixups[n];
        if (!is_jump(jump)) continue;
        const u32 from = jump.offset + 4, to = place_of(c, jump);
        if (is_jcc(a, jump) && to > from && to < end && (from >= t->last || to <= t->last)) {
            u32 ends = n;
            while (ends + 1 < end_fix && a.fixups[ends + 1].offset < to) ends++;
            const Fixup& out = a.fixups[ends];
            const u32 goes = place_of(c, out);
            if (ends != n && (ends < t->back || !t->back) && is_jump(out) && !is_jcc(a, out) && out.offset + 4 == to && (goes < t->head || goes >= end)) {
                cuts->push(Cut{n, from, to, 0, false, 0, JCC_SIZE, true});
                next = ends + 1;
                continue;
            }
            // (Not where the jump back is in it, or where it goes on into the last block, which may move.)
            if (ends < (t->back ? t->back : end_fix) && to != t->last && (has_trap(c, from, to) || is_cold(c, own_blocks, from, to))) {
                cuts->push(Cut{n, from, to, 0, true, 0, JCC_SIZE, true});
                next = ends + 1;
                continue;
            }
        }
        jumped_to |= n < last_fix && to == t->last && from != to;
    }
    t->end_cut = cuts->count;
    if (jumped_to && t->back) {
        t->after = a.fixups[t->back].offset + 4;
        const Fixup* before = last_fix > first_fix ? &a.fixups[last_fix - 1] : nullptr;
        t->falls = !(before && is_jump(*before) && before->offset + 4 == t->last && !is_jcc(a, *before));
        if (t->falls && before && is_jcc(a, *before) && before->offset + 4 == t->last && (place_of(c, *before) < t->head || place_of(c, *before) >= t->after)) t->ends = last_fix - 1;
        // (The jump over what comes right before the last block goes straight there now.)
        u32 kept = t->first_cut;
        for (u32 n = t->first_cut; n < t->end_cut; n++) {
            if ((*cuts)[n].to != t->last) (*cuts)[kept++] = (*cuts)[n];
        }
        t->end_cut = kept;
        cuts->truncate(kept);
    } else {
        t->back = 0;
        find_split(c, head, end, first_fix, end_fix, *cuts, t);
    }
    return t->back || t->split || t->end_cut > t->first_cut;
}

// Finds the blocks outside the loops of `turns` that the program seldom comes to and that others jump over.
void find_cold(const FnCg* c, u32 own_blocks, const Turn* turns, u32 turn_count, Array<Cut>* cuts) {
    const Asm& a = c->a;
    const auto start = [&](u32 k) { return k < own_blocks ? c->block_start[c->order[k]] : c->body_end; };
    const auto flags = [&](u32 k) { return c->block_flags[c->order[k]]; };
    u32 turn = 0, pad = 0;
    for (u32 k = 1, next = 1; k < own_blocks; k = next) {
        next = k + 1;
        if (!(flags(k) & BF_COLD)) continue;
        while (next < own_blocks && (flags(next) & (BF_COLD | BF_PASSED))) next++;
        // (The padding of a loop that follows stays before it.)
        const u32 from = start(k);
        u32 to = start(next);
        while (pad < c->pads.count && c->pads[pad].offset < from) pad++;
        bool has_pad = false;
        for (u32 p = pad; p < c->pads.count && c->pads[p].offset < to; p++) {
            if (c->pads[p].offset + c->pads[p].size == to) to = c->pads[p].offset;
            else has_pad = true;  // (a loop: its padding is of use only where it is)
        }
        if (from >= to || has_pad) continue;
        const u32 fix = first_fixup(a.fixups.data, a.fixups.count, from);
        if (!fix || !is_jump(a.fixups[fix - 1]) || a.fixups[fix - 1].offset + 4 != from) continue;
        const Fixup& over = a.fixups[fix - 1];
        // (A loop that ends with that jump may come to end with another.)
        while (turn < turn_count && turns[turn].after < over.offset) turn++;
        if (turn < turn_count && c->pads[turns[turn].pad].offset < to) continue;
        const bool asks = is_jcc(a, over), goes_over = place_of(c, over) >= to && place_of(c, over) <= start(next);
        if (asks && !goes_over) continue;
        // (The jump stays where a call returns to it: nothing else is to be at that address, see returns_at.)
        const u8 before = !goes_over ? u8{0} : asks ? static_cast<u8>(JCC_SIZE) : returns_at(c, over.offset - 1) ? u8{0} : static_cast<u8>(JMP_SIZE);
        const u32 end = first_fixup(a.fixups.data, a.fixups.count, to);
        const bool returns = !(end > fix && is_jump(a.fixups[end - 1]) && a.fixups[end - 1].offset + 4 == to && !is_jcc(a, a.fixups[end - 1]));
        cuts->push(Cut{fix - 1, from, to, 0, returns, next < own_blocks ? c->order[next] | JUMP_BIT : c->epilogue | JUMP_BIT, before, asks});
    }
}

}  // namespace

void place_code(FnCg* c) {
    // (What a structured exception's handler is for is said of all there is between two calls, and a load may be the cause of one.)
    if (c->eh == EH_SEH) return;
    bool any_cold = false;
    for (u32 k = 0; k < c->order_count && !any_cold; k++) any_cold = (c->block_flags[c->order[k]] & BF_COLD) != 0;
    if (!any_cold && !c->inner_loops.count) return;
    Asm* a = &c->a;
    // (Of the function itself: the loops of funclets stay as they are.)
    const u32 own_blocks = c->parts.count ? c->parts[0].last : c->order_count;
    Turn* turns = push_array<Turn>(c->scratch, c->inner_loops.count);
    Array<Cut> cuts = {};
    cuts.init(c->scratch);
    u32 count = 0, pad = 0;
    for (const Loop& loop : c->inner_loops) {
        if (loop.first >= own_blocks) continue;
        const u32 head = c->block_start[c->order[loop.first]];
        while (pad < c->pads.count && c->pads[pad].offset + c->pads[pad].size < head) pad++;
        if (pad == c->pads.count || c->pads[pad].offset + c->pads[pad].size != head) continue;
        Turn t = {};
        if (!find_turn(c, loop, own_blocks, &t, &cuts)) continue;
        t.pad = pad;
        turns[count++] = t;
    }
    const u32 of_turns = cuts.count;
    if (any_cold && !keeps_variables(c)) find_cold(c, own_blocks, turns, count, &cuts);
    if (!count && cuts.count == of_turns) return;
    c->is_turned = true;

    const u32 size = asm_at(a), own_size = c->parts.count ? c->parts[0].end : size, fix_count = a->fixups.count, line_count = c->lines.count, label_count = a->labels.count;
    u8* old = push_array<u8>(c->scratch, size);
    memcpy(old, a->start, size);
    Fixup* fixups = push_array<Fixup>(c->scratch, fix_count);
    memcpy(fixups, a->fixups.data, u64{fix_count} * sizeof(Fixup));
    LineEntry* lines = push_array<LineEntry>(c->scratch, line_count);
    if (line_count) memcpy(lines, c->lines.data, u64{line_count} * sizeof(LineEntry));
    a->p = a->start;
    a->fixups.count = c->lines.count = 0;
    Piece* pieces = push_array<Piece>(c->scratch, u64{count} * 4 + u64{cuts.count} * 3 + 2);
    u32 piece_count = 0;
    auto move = [&](u32 from, u32 to) {
        const u32 now = asm_at(a);
        pieces[piece_count++] = Piece{from, now};
        for (u32 at = from, n = 0; at < to; at += n) {
            n = min_of(to - at, 4096u);
            while (static_cast<u64>(a->limit - a->p) < n) asm_grow(a);
            memcpy(a->p, old + at, n);
            a->p += n;
        }
        for (u32 n = first_fixup(fixups, fix_count, from); n < fix_count && fixups[n].offset < to; n++) a->fixups.push(Fixup{fixups[n].offset - from + now, fixups[n].target});
        // (The line that the first of it is of may have started before it.)
        u32 line = static_cast<u32>(std::upper_bound(lines, lines + line_count, from, [](u32 at, const LineEntry& e) { return at < e.offset; }) - lines);
        if (line && from < to) c->lines.push(LineEntry{now, lines[line - 1].loc});
        for (; line < line_count && lines[line].offset < to; line++) c->lines.push(LineEntry{lines[line].offset - from + now, lines[line].loc});
    };
    auto opposite = [&](u32 jump) { return cond_not(static_cast<Cond>(old[fixups[jump].offset - 1] & 15)); };
    auto move_without = [&](u32 first_cut, u32 end_cut, u32 from, u32 to) {
        for (u32 n = first_cut; n < end_cut; n++) {
            Cut* cut = &cuts[n];
            if (cut->from < from || cut->from >= to) continue;
            move(from, cut->from - cut->before);
            cut->label = asm_label(a);
            if (cut->asks) jcc_to(a, opposite(cut->jump), cut->label);
            from = cut->to;
        }
        move(from, to);
    };
    auto move_without_cuts = [&](const Turn& t, u32 from, u32 to) { move_without(t.first_cut, t.end_cut, from, to); };
    u32 next_cold = of_turns;
    auto move_outside = [&](u32 from, u32 to) {
        const u32 first = next_cold;
        while (next_cold < cuts.count && cuts[next_cold].from < to) next_cold++;
        move_without(first, next_cold, from, to);
    };
    u32 done = 0;
    for (u32 n = 0; n < count; n++) {
        const Turn& t = turns[n];
        LoopPad* before = &c->pads[t.pad];
        if (t.split) {
            move_outside(done, before->offset);
            if (before->size) pieces[piece_count++] = Piece{before->offset, asm_at(a)};
            jmp_to(a, t.head_block);
            before->offset = asm_at(a);
            pad_nops(a, before->size);
            const u32 more = asm_label(a);
            asm_bind(a, more);
            move_without_cuts(t, t.split, returns_at(c, t.after - JMP_SIZE) ? t.after : t.after - JMP_SIZE);
            move_without_cuts(t, t.head, t.split - JCC_SIZE);
            jcc_to(a, opposite(t.leaves), more);
            const u32 out = fixups[t.leaves].target & ~JUMP_BIT;
            if ((out & LABEL_BIT) || c->block_start[out] != t.after) jmp_to(a, out);
            done = t.after;
            continue;
        }
        if (!t.back) {
            move_outside(done, t.head);
            move_without_cuts(t, t.head, t.after);
            done = t.after;
            continue;
        }
        const u32 after = asm_label(a);
        move_outside(done, before->offset);
        // (A block with nothing in it that goes on into the loop starts where the padding did.)
        if (before->size) pieces[piece_count++] = Piece{before->offset, asm_at(a)};
        jmp_to(a, fixups[t.back].target & ~JUMP_BIT);
        before->offset = asm_at(a);
        pad_nops(a, before->size);
        move_without_cuts(t, t.last, t.after - JCC_SIZE);
        jcc_to(a, opposite(t.back), after);
        move_without_cuts(t, t.head, t.ends ? t.last - JCC_SIZE : t.last);
        if (t.ends) {
            jcc_to(a, opposite(t.ends), t.last_block);
            const u32 out = fixups[t.ends].target & ~JUMP_BIT;
            if ((out & LABEL_BIT) || c->block_start[out] != t.after) jmp_to(a, out);
        }
        else if (t.falls) jmp_to(a, t.last_block);
        asm_bind(a, after);
        done = t.after;
    }
    move_outside(done, own_size);
    for (Cut& cut : cuts) {
        asm_bind(a, cut.label);
        move(cut.from, cut.to);
        if (cut.returns) jmp_to(a, (cut.back ? cut.back : fixups[cut.jump].target) & ~JUMP_BIT);
    }
    const u32 own_end = asm_at(a);
    if (own_size < size) move(own_size, size);
    std::sort(pieces, pieces + piece_count, [](const Piece& x, const Piece& y) { return x.start != y.start ? x.start < y.start : x.now < y.now; });

    auto moved = [&](u32 offset) {
        const Piece& p = std::upper_bound(pieces, pieces + piece_count, offset, [](u32 at, const Piece& x) { return at < x.start; })[-1];
        return offset - p.start + p.now;
    };
    for (u32 n = 0, turned = 0; n < c->pads.count; n++) {
        while (turned < count && (turns[turned].pad < n || !(turns[turned].back || turns[turned].split))) turned++;
        if (turned == count || turns[turned].pad != n) c->pads[n].offset = moved(c->pads[n].offset);
    }
    for (u32 b = 0; b < c->f->block_count; b++) c->block_start[b] = moved(c->block_start[b]);
    for (u32 n = 0; n < label_count; n++) a->labels[n] = a->labels[n] == ~0u ? ~0u : moved(a->labels[n]);
    for (CodeReloc& reloc : a->relocs) reloc.offset = moved(reloc.offset);
    for (u32& offset : a->incoming) offset = moved(offset);
    for (EpilogueField& field : c->epilogue_fields) field.offset = moved(field.offset);
    for (EscapedSlot& r : c->recovers) r.at = moved(r.at);
    // (Where a value was is said of each piece by itself.)
    for (u32 n = 0, ranges = c->places ? c->places->ranges.count : 0; n < ranges; n++) {
        const ValueRange r = c->places->ranges[n];
        const u32 end = r.last == ~0u ? r.end : min_of(r.last + 1, r.end);
        bool first = true;
        for (u32 at = r.start; at < end;) {
            const Piece* next = std::upper_bound(pieces, pieces + piece_count, at, [](u32 x, const Piece& p) { return x < p.start; });
            const u32 to = next == pieces + piece_count ? end : min_of(end, next->start);
            ValueRange part = r;
            part.start = moved(at);
            part.end = moved(to - 1) + 1;
            part.last = ~0u;
            part.arrives = r.arrives && first;
            if (first) c->places->ranges[n] = part;
            else c->places->ranges.push(part);
            first = false;
            at = to;
        }
    }
    for (FnPart& part : c->parts) {
        if (!part.start) {
            part.end = own_end;
            continue;
        }
        part.start = moved(part.start);
        part.end = moved(part.end - 1) + 1;
    }
    // (Handlers are found by address, so these are in the order of that.)
    for (EhCall& call : c->eh_calls) {
        call.start = moved(call.start);
        call.end = moved(call.end - 1) + 1;
    }
    std::sort(c->eh_calls.data, c->eh_calls.data + c->eh_calls.count, [](const EhCall& x, const EhCall& y) { return x.start < y.start; });
    std::sort(c->pads.data, c->pads.data + c->pads.count, [](const LoopPad& x, const LoopPad& y) { return x.offset < y.offset; });
    c->epilogue_end = moved(c->epilogue_end - 1) + 1;
    c->body_end = moved(c->body_end);
}

}  // namespace uc::be
