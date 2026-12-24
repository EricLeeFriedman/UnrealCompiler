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
// A processor goes on past one taken jump in a cycle at most, so that is a cycle of a short loop. Nothing in the
// blocks changes, and only bytes are moved here.

#include "backend/cg.h"

#include <algorithm>

namespace uc::be {

namespace {

constexpr u32 LARGEST_TURNED = 1024;  // bytes: the jump saved is nothing beside more than that
constexpr u32 JCC_SIZE = 6;

// Code that stays together: from `start` to where the next piece starts, in the order it was generated in.
struct Piece {
    u32 start;
    u32 now;  // where it starts now
};
UC_ASSERT_PLAIN_DATA(Piece);

// A loop to turn. Its bytes are, in this order: a padding, `head`, `last`, and what is at `after`.
struct Turn {
    u32 pad;           // in FnCg::pads
    u32 head, last, after;
    u32 first_fix, last_fix, back;  // in Asm::fixups: the first one in `head`, the first one in `last`, and the jump back
    u32 last_block;
    bool falls;        // what is before `last` goes on into it
};

bool is_jcc(const Asm& a, const Fixup& fix) { return (fix.target & JUMP_BIT) && a.start[fix.offset - 1] != 0xE9; }

u32 first_fixup(const Asm& a, u32 offset) {
    const Fixup *begin = a.fixups.data, *end = begin + a.fixups.count;
    return static_cast<u32>(std::lower_bound(begin, end, offset, [](const Fixup& fix, u32 at) { return fix.offset < at; }) - begin);
}

// Whether there is something to gain by turning the loop around.
bool find_turn(FnCg* c, const Loop& loop, Turn* t) {
    const Asm& a = c->a;
    const u32 head = c->order[loop.first], last = c->order[loop.last];
    t->last_block = last;
    t->head = c->block_start[head];
    t->last = c->block_start[last];
    const u32 end = loop.last + 1 < c->order_count ? c->block_start[c->order[loop.last + 1]] : c->body_end;
    if (t->last <= t->head || end - t->head > LARGEST_TURNED) return false;
    t->first_fix = first_fixup(a, t->head);
    t->last_fix = first_fixup(a, t->last);
    // (The last of them: the others may stay as they are.)
    t->back = 0;
    for (u32 n = t->last_fix; n < a.fixups.count && a.fixups[n].offset < end; n++) {
        if (a.fixups[n].target == (head | JUMP_BIT) && is_jcc(a, a.fixups[n])) t->back = n;
    }
    if (!t->back) return false;
    t->after = a.fixups[t->back].offset + 4;
    bool jumped_to = false;
    for (u32 n = t->first_fix; n < t->last_fix; n++) jumped_to |= a.fixups[n].target == (last | JUMP_BIT) && a.fixups[n].offset + 4 != t->last;
    if (!jumped_to) return false;
    const Fixup* before = t->last_fix > t->first_fix ? &a.fixups[t->last_fix - 1] : nullptr;
    t->falls = !(before && (before->target & JUMP_BIT) && before->offset + 4 == t->last && !is_jcc(a, *before));
    return true;
}

}  // namespace

void turn_loops(FnCg* c) {
    if (c->eh || c->parts.count || !c->inner_loops.count) return;
    Asm* a = &c->a;
    Turn* turns = push_array<Turn>(c->scratch, c->inner_loops.count);
    u32 count = 0, pad = 0;
    for (const Loop& loop : c->inner_loops) {
        Turn t = {};
        if (!find_turn(c, loop, &t)) continue;
        while (pad < c->pads.count && c->pads[pad].offset + c->pads[pad].size < t.head) pad++;
        if (pad == c->pads.count || c->pads[pad].offset + c->pads[pad].size != t.head) continue;
        t.pad = pad;
        turns[count++] = t;
    }
    if (!count) return;

    const u32 size = asm_at(a), fix_count = a->fixups.count, line_count = c->lines.count;
    u8* old = push_array<u8>(c->scratch, size);
    memcpy(old, a->start, size);
    Fixup* fixups = push_array<Fixup>(c->scratch, fix_count);
    memcpy(fixups, a->fixups.data, u64{fix_count} * sizeof(Fixup));
    LineEntry* lines = push_array<LineEntry>(c->scratch, line_count);
    if (line_count) memcpy(lines, c->lines.data, u64{line_count} * sizeof(LineEntry));
    a->p = a->start;
    a->fixups.count = c->lines.count = 0;
    Piece* pieces = push_array<Piece>(c->scratch, u64{count} * 4 + 1);
    u32 piece_count = 0;
    auto move = [&](u32 from, u32 to, u32 fix, u32 fix_end) {
        const u32 now = asm_at(a);
        pieces[piece_count++] = Piece{from, now};
        for (u32 at = from, n = 0; at < to; at += n) {
            n = min_of(to - at, 4096u);
            while (static_cast<u64>(a->limit - a->p) < n) asm_grow(a);
            memcpy(a->p, old + at, n);
            a->p += n;
        }
        for (; fix < fix_end; fix++) a->fixups.push(Fixup{fixups[fix].offset - from + now, fixups[fix].target});
        // (The line that the first of it is of may have started before it.)
        u32 line = static_cast<u32>(std::upper_bound(lines, lines + line_count, from, [](u32 at, const LineEntry& e) { return at < e.offset; }) - lines);
        if (line && from < to) c->lines.push(LineEntry{now, lines[line - 1].loc});
        for (; line < line_count && lines[line].offset < to; line++) c->lines.push(LineEntry{lines[line].offset - from + now, lines[line].loc});
    };
    u32 done = 0, fixes_done = 0;
    for (u32 n = 0; n < count; n++) {
        const Turn& t = turns[n];
        LoopPad* before = &c->pads[t.pad];
        const Fixup back = fixups[t.back];
        const u32 after = asm_label(a);  // (bound below)
        move(done, before->offset, fixes_done, t.first_fix);
        // (A block with nothing in it that goes on into the loop starts where the padding did.)
        if (before->size) pieces[piece_count++] = Piece{before->offset, asm_at(a)};
        jmp_to(a, back.target & ~JUMP_BIT);
        before->offset = asm_at(a);
        pad_nops(a, before->size);
        move(t.last, t.after - JCC_SIZE, t.last_fix, t.back);
        jcc_to(a, cond_not(static_cast<Cond>(old[back.offset - 1] & 15)), after);
        move(t.head, t.last, t.first_fix, t.last_fix);
        if (t.falls) jmp_to(a, t.last_block);
        done = t.after;
        fixes_done = t.back + 1;
    }
    const u32 label_count = a->labels.count - count;
    move(done, size, fixes_done, fix_count);
    std::sort(pieces, pieces + piece_count, [](const Piece& x, const Piece& y) { return x.start != y.start ? x.start < y.start : x.now < y.now; });

    auto moved = [&](u32 offset) {
        const Piece& p = std::upper_bound(pieces, pieces + piece_count, offset, [](u32 at, const Piece& x) { return at < x.start; })[-1];
        return offset - p.start + p.now;
    };
    for (u32 n = 0, turned = 0; n < c->pads.count; n++) {
        if (turned < count && turns[turned].pad == n) turned++;
        else c->pads[n].offset = moved(c->pads[n].offset);
    }
    for (u32 b = 0; b < c->f->block_count; b++) c->block_start[b] = moved(c->block_start[b]);
    for (u32 n = 0; n < label_count; n++) a->labels[n] = a->labels[n] == ~0u ? ~0u : moved(a->labels[n]);
    for (u32 n = 0; n < count; n++) a->labels[label_count + n] = moved(turns[n].after);
    for (CodeReloc& reloc : a->relocs) reloc.offset = moved(reloc.offset);
    for (u32& offset : a->incoming) offset = moved(offset);
    for (EpilogueField& field : c->epilogue_fields) field.offset = moved(field.offset);
    for (EscapedSlot& r : c->recovers) r.at = moved(r.at);
    c->body_end = moved(c->body_end);
}

}  // namespace uc::be
