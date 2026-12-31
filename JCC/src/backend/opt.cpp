// The optimizer's driver: which functions, in which order, and what is left of the module after.
#include "backend/opt_body.h"
#include <bit>

#include <algorithm>
#include <cstdio>

namespace uc::be {

// ---- bodies ---------------------------------------------------------------------------------------

void body_init(Body* b, Arena* arena, const View& like) {
    *b = {};
    b->insts.init(arena, like.inst_count + like.inst_count / 4 + 16);
    b->extra.init(arena, like.inst_count + 16);
    b->blocks.init(arena, like.block_count + 8);
    if (like.locs) b->locs.init(arena, like.inst_count + 16);
    b->arg_count = like.arg_count;
    if (!like.noted) return;
    b->notes.init(arena, static_cast<u32>(like.notes.count) + 16);
    b->from.init(arena, like.inst_count + 16);
    b->passed.init(arena, 16);
}

View body_view(const Body* b, const Opt* o) {
    return View{b->insts.data, b->extra.data, b->blocks.data, b->locs.arena ? b->locs.data : nullptr, b->insts.count, b->blocks.count, b->arg_count, {b->notes.data, b->notes.count}, o->vars.count != 0};
}

u32 body_copy(Opt* o, Body* b, const View& from, u32 i, u32 loc) {
    Inst inst = from.insts[i];
    u32 count = 0;
    if (u32* field = inst_extra_field(o->m, from.extra, &inst, &count)) {
        u32 at = *field;
        *field = b->extra.count;
        b->extra.append(from.extra + at, count);
    }
    return body_put_for(b, inst, loc, i);
}

namespace {

// The instruction a note at the start of a block is before: the first that is no phi.
u32 after_phis(const Body* b, u32 block) {
    u32 i = b->blocks.data[block].first_inst;
    while (b->insts.data[i].op == OP_PHI) i++;
    return i;
}

struct CarryNotes {
    Opt* o;
    View in;
    Body* out;
    const Operand* map;
    const u8* aside;
    u32* block_of;                // by instruction of `in`
    u32* first_note;              // by block of `in`: its first note, one more at the end of all by `end_note`
    u32* end_note;
    u32* runs;                    // by block of `in`: how often its code is in `out`
    u32* latest;                  // by instruction of `in`: the last one written in this block of `out` that is it, plus one
    Array<u32>* lost;             // by block of `in`: variables' notes that were in blocks before it that are gone
};

Operand value_here(const CarryNotes* k, Operand value, u32 block_start) {
    if (!is_value(value)) return value;
    const u32 i = op_payload(value) - 1;
    if (i < k->in.arg_count || k->runs[k->block_of[i]] <= 1) return k->map ? k->map[i] : value;
    return k->latest[i] > block_start ? op_value(k->latest[i]) : 0;
}

void put_note(CarryNotes* k, u32 note, u32 at, u32 block_start) {
    DebugNote n = k->in.notes[note];
    if (k->aside && k->aside[k->block_of[n.at]]) {
        if (n.flags & NOTE_JOIN) return;
        n.value = 0;
    }
    const Operand value = n.value;
    n.value = value_here(k, value, block_start);
    // (A bool is an i1 made a byte to be stored. When only the i1 is still wanted, that is the variable.)
    if (!n.value && is_value(value)) {
        const Inst& made = k->in.insts[op_payload(value) - 1];
        if (made.op == OP_ZEXT && made.b == T_I1 && made.type == T_I8) n.value = value_here(k, made.a, block_start);
    }
    n.at = at;
    k->out->notes.push(n);
}

// What the notes of a block that is not in `out` say, or were to say of a block like that before it, is not known in those after it.
void find_lost(CarryNotes* k) {
    const u32 blocks = k->in.block_count;
    Array<u32> work = {};
    work.init(k->o->scratch, 16);
    k->lost = push_array_zero<Array<u32>>(k->o->scratch, blocks);
    Array<u32> order = {};
    order.init(k->o->scratch, blocks);
    order_blocks(k->o, k->in, &order);
    auto lose = [&](u32 block, u32 note) {
        Array<u32>* list = &k->lost[block];
        const DebugNote& n = k->in.notes[note];
        for (u32 other : *list) {
            const DebugNote& x = k->in.notes[other];
            if (x.var == n.var && x.offset == n.offset && x.size == n.size) return false;
        }
        if (!list->arena) list->init(k->o->scratch, 4);
        list->push(note);
        return true;
    };
    for (u32 b : order) {
        if (k->runs[b]) continue;
        for (u32 note = k->first_note[b]; note < k->end_note[b]; note++) {
            if (!(k->in.notes[note].flags & NOTE_JOIN) && lose(b, note) && (!work.count || work.last() != b)) work.push(b);
        }
    }
    while (work.count) {
        const u32 b = work.pop();
        each_successor(k->in.extra, &block_end(k->in, b), [&](const u32* to) {
            bool more = false;
            for (u32 e = 0; e < k->lost[b].count; e++) more |= lose(*to, k->lost[b].data[e]);
            if (more && !k->runs[*to]) work.push(*to);
        });
    }
}

void carry_notes(CarryNotes* k) {
    Opt* o = k->o;
    const View& in = k->in;
    Body* out = k->out;
    k->block_of = push_array<u32>(o->scratch, in.inst_count);
    memset(k->block_of, 0xFF, u64{in.inst_count} * 4);
    k->first_note = push_array_zero<u32>(o->scratch, in.block_count);
    k->end_note = push_array_zero<u32>(o->scratch, in.block_count);
    for (u32 b = 0; b < in.block_count; b++) {
        const Block& block = in.blocks[b];
        for (u32 i = 0; i < block.inst_count; i++) k->block_of[block.first_inst + i] = b;
    }
    for (u32 n = 0; n < in.notes.count; n++) {
        const u32 b = k->block_of[in.notes[n].at];
        if (!k->end_note[b]) k->first_note[b] = n;
        k->end_note[b] = n + 1;
    }
    k->runs = push_array_zero<u32>(o->scratch, in.block_count);
    k->latest = push_array_zero<u32>(o->scratch, in.inst_count);
    for (const Block& block : out->blocks) {
        u32 run = OPT_NONE;
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            if (!out->from.data[i]) continue;
            const u32 b = k->block_of[out->from.data[i] - 1];
            if (b == OPT_NONE || b == run) continue;
            run = b;
            k->runs[b]++;
        }
    }
    for (const Passed& p : out->passed) {
        const u32 b = k->block_of[p.from];
        if (b != OPT_NONE && !k->runs[b]) k->runs[b] = 1;
    }
    find_lost(k);
    // (The notes are to be in the order of the instructions, which the blocks need not be in.)
    u64* order = push_array<u64>(o->scratch, out->blocks.count);
    for (u32 b = 0; b < out->blocks.count; b++) order[b] = u64{out->blocks.data[b].first_inst} << 32 | b;
    std::sort(order, order + out->blocks.count);
    u32 passed = 0;
    for (u32 place = 0; place < out->blocks.count; place++) {
        const u32 at_block = static_cast<u32>(order[place]);
        const Block block = out->blocks.data[at_block];
        const u32 start = block.first_inst, last = start + block.inst_count - 1, body = after_phis(out, at_block);
        u32 run = OPT_NONE, next = 0, end = 0;  // the notes of the block being copied that are still to come
        auto come_to = [&](u32 from, u32 at) {
            const u32 b = k->block_of[from];
            if (b == OPT_NONE) return;
            if (b != run) {
                for (; next < end; next++) put_note(k, next, at, start);
                run = b;
                next = k->first_note[b];
                end = k->end_note[b];
                for (u32 note : k->lost[b]) {
                    DebugNote n = in.notes[note];
                    n.value = 0;
                    n.at = at;
                    out->notes.push(n);
                }
            }
            for (; next < end && in.notes[next].at <= from; next++) put_note(k, next, at, start);
        };
        for (u32 i = start; i <= last; i++) {
            const u32 at = max_of(i, body);
            for (; passed < out->passed.count && out->passed.data[passed].at <= i; passed++) come_to(out->passed.data[passed].from, at);
            if (const u32 from = out->from.data[i]) {
                come_to(from - 1, at);
                k->latest[from - 1] = i + 1;
            }
            if (i == last) {
                for (; next < end; next++) put_note(k, next, i, start);
            }
        }
    }
}

}  // namespace

void carry_over(Opt* o, const View& in, Body* out, const Operand* map, const u8* aside) {
    for (Operand& followed : o->followed) {
        if (is_value(followed) && map) followed = map[op_payload(followed) - 1];
    }
    if (!in.notes.count) return;
    CarryNotes notes = {};
    notes.o = o;
    notes.in = in;
    notes.out = out;
    notes.map = map;
    notes.aside = aside;
    carry_notes(&notes);
}

void forget_notes(Opt* o, Body* b, u32 block, u32 to) {
    if (!b->notes.count) return;
    const Block& gone = b->blocks.data[block];
    const u32 at = after_phis(b, to), count = b->notes.count;
    auto before = [](const DebugNote& x, u32 inst) { return x.at < inst; };
    const u32 place = static_cast<u32>(std::lower_bound(b->notes.begin(), b->notes.end(), at, before) - b->notes.begin());
    const u32 first = static_cast<u32>(std::lower_bound(b->notes.begin(), b->notes.end(), gone.first_inst, before) - b->notes.begin());
    // (Before those that are there. One that is there already for the same bytes says enough: with a second for each way, a row of
    // blocks that go away one after the other would have as many as there are ways through all of them.)
    u32 there = place;
    while (there < count && b->notes.data[there].at == at) there++;
    Array<DebugNote> forgotten = {};
    forgotten.init(o->scratch, 8);
    HashIndex known = {};
    known.init(o->scratch, 16);
    auto is_new = [&](const DebugNote& note, u32 id) {
        const u64 hash = hash_u64(hash_u64(u64{note.var} << 32 | note.offset) + note.size);
        const u32 same = known.find(hash, [&](u32 other) {
            const DebugNote& x = other < count ? b->notes.data[other] : forgotten.data[other - count];
            return x.var == note.var && x.offset == note.offset && x.size == note.size;
        });
        if (same != HashIndex::kNone) return false;
        known.add(hash, id);
        return true;
    };
    for (u32 n = place; n < there; n++) {
        if (!(b->notes.data[n].flags & NOTE_JOIN)) is_new(b->notes.data[n], n);
    }
    for (u32 n = first; n < count && b->notes.data[n].at < gone.first_inst + gone.inst_count; n++) {
        DebugNote note = b->notes.data[n];
        if ((note.flags & NOTE_JOIN) || !is_new(note, count + forgotten.count)) continue;
        note.at = at;
        note.value = 0;
        forgotten.push(note);
    }
    if (!forgotten.count) return;
    b->notes.push_n(forgotten.count);
    memmove(b->notes.data + place + forgotten.count, b->notes.data + place, u64{count - place} * sizeof(DebugNote));
    memcpy(b->notes.data + place, forgotten.data, u64{forgotten.count} * sizeof(DebugNote));
}

void order_blocks(Opt* o, const View& v, Array<u32>* order) {
    struct Visit { u32 block, next, first; };
    u32 n = v.block_count;
    order->clear();
    u32* reversed = order->push_n(n);
    Array<u32> successors = {};
    successors.init(o->scratch, 64);
    Visit* stack = push_array<Visit>(o->scratch, n);
    u8* seen = push_array_zero<u8>(o->scratch, n);
    u32 depth = 0, done = 0;
    auto enter = [&](u32 block) {
        seen[block] = 1;
        const u32 first = successors.count;
        each_successor(v.extra, &block_end(v, block), [&](const u32* to) { successors.push(*to); });
        stack[depth++] = Visit{block, successors.count, first};
    };
    enter(0);
    while (depth) {
        Visit* visit = &stack[depth - 1];
        if (visit->next == visit->first) {
            reversed[done++] = visit->block;
            successors.truncate(visit->first);
            depth--;
            continue;
        }
        // (Last to first, so that the first successor comes right after its block when it can.)
        u32 to = successors.data[--visit->next];
        if (!seen[to]) enter(to);
    }
    for (u32 k = 0; k < done / 2; k++) {
        u32 t = reversed[k];
        reversed[k] = reversed[done - 1 - k];
        reversed[done - 1 - k] = t;
    }
    order->truncate(done);
}

void read_graph(Opt* o, const View& v, Graph* out) {
    Graph* g = &o->graph;
    if (o->graph_of == v.blocks) {
        *out = *g;
        return;
    }
    o->graph_of = v.blocks;
    g->order.init(o->scratch, v.block_count);
    order_blocks(o, v, &g->order);
    u32 n = g->n = g->order.count;
    g->place = push_array<u32>(o->scratch, v.block_count);
    memset(g->place, 0xFF, u64{v.block_count} * 4);
    for (u32 b = 0; b < n; b++) g->place[g->order.data[b]] = b;
    g->first_succ = push_array<u32>(o->scratch, u64{n} + 1);
    g->first_pred = push_array_zero<u32>(o->scratch, u64{n} + 2);
    Array<u32> succs = {};
    succs.init(o->scratch, n * 2 + 8);
    for (u32 b = 0; b < n; b++) {
        g->first_succ[b] = succs.count;
        each_successor(v.extra, &block_end(v, g->order.data[b]), [&](u32* slot) {
            u32 s = g->place[*slot];
            succs.push(s);
            g->first_pred[s + 2]++;
        });
    }
    g->first_succ[n] = succs.count;
    g->succs = succs.data;
    for (u32 b = 0; b < n; b++) g->first_pred[b + 2] += g->first_pred[b + 1];
    g->preds = push_array<u32>(o->scratch, u64{succs.count} + 1);
    for (u32 b = 0; b < n; b++) {
        for (u32 k = g->first_succ[b]; k < g->first_succ[b + 1]; k++) g->preds[g->first_pred[g->succs[k] + 1]++] = b;
    }
    // Dominators (Cooper, Harvey and Kennedy).
    g->idom = push_array<u32>(o->scratch, n);
    memset(g->idom, 0xFF, u64{n} * 4);
    g->idom[0] = 0;
    for (bool changed = true; changed;) {
        changed = false;
        for (u32 b = 1; b < n; b++) {
            u32 dom = OPT_NONE;
            for (u32 k = g->first_pred[b]; k < g->first_pred[b + 1]; k++) {
                u32 p = g->preds[k];
                if (g->idom[p] == OPT_NONE) continue;
                if (dom == OPT_NONE) {
                    dom = p;
                    continue;
                }
                while (p != dom) {
                    while (p > dom) p = g->idom[p];
                    while (dom > p) dom = g->idom[dom];
                }
            }
            if (g->idom[b] != dom) {
                g->idom[b] = dom;
                changed = true;
            }
        }
    }
    g->pre = push_array<u32>(o->scratch, n);
    g->below = push_array<u32>(o->scratch, n);
    g->walk = push_array<u32>(o->scratch, n);
    u32* next = push_array<u32>(o->scratch, n);
    for (u32 b = 0; b < n; b++) g->below[b] = 1;
    for (u32 b = n; --b > 0;) g->below[g->idom[b]] += g->below[b];
    g->pre[0] = 0;
    next[0] = 1;
    g->walk[0] = 0;
    for (u32 b = 1; b < n; b++) {
        u32 p = g->idom[b];
        g->pre[b] = next[p];
        next[p] += g->below[b];
        next[b] = g->pre[b] + 1;
        g->walk[g->pre[b]] = b;
    }
    *out = *g;
}

bool fixed_alloca(Opt* o, const Inst& inst, u64* size) {
    i64 n = 1;
    if (inst.a && !int_value(o->m, inst.a, inst.b, &n)) return false;
    if (n < 0 || (inst.flags & MEM_INALLOCA)) return false;
    *size = type_size(o->m, inst.type) * static_cast<u64>(n);
    return *size < u64{1} << 30;
}

bool call_unwinds(const Opt* o, const CallWords* call) {
    if (call->fn_attrs && (o->m->fn_attrs.data[call->fn_attrs].flags & FA_NOUNWIND)) return false;
    if (callee_flags(o, call) & (SYM_NOUNWIND | SYM_INTRINSIC)) return false;
    // (Inline assembly does not, unless it says so.)
    if (op_kind(call->callee) == OPK_CONST) {
        const Const& k = o->m->consts.data[op_payload(call->callee)];
        if (k.kind == CK_ASM) {
            Str text = o->m->asms.data[k.bits];
            for (u64 i = 0; i + 6 <= text.len && text.data[i] != '"'; i++) {
                if (memcmp(text.data + i, "unwind", 6) == 0) return true;
            }
            return false;
        }
    }
    return true;
}

namespace {

bool starts(Str s, const char* text) { u64 n = strlen(text); return s.len >= n && memcmp(s.data, text, n) == 0; }

// What an intrinsic does, by its name after "llvm.". What is not listed may do anything.
u16 intrinsic_flags(Str name) {
    static constexpr const char* pure[] = {
        "abs.", "smax.", "smin.", "umax.", "umin.", "bswap.", "bitreverse.", "fshl.", "fshr.", "sadd.", "uadd.",
        "ssub.", "usub.", "smul.", "umul.", "sqrt.", "fabs.", "copysign.", "fma.", "fmuladd.", "floor.", "ceil.", "trunc.", "round.",
        "roundeven.", "maxnum.", "minnum.", "maximum.", "minimum.", "expect.", "threadlocal.address", "is.constant.", "vector.reduce.",
        "is.fpclass.", "x86.sse.min.", "x86.sse.max.", "x86.sse.cmp.", "x86.sse.rcp.", "x86.sse.rsqrt.", "x86.sse.movmsk", "x86.sse.cvtt",
        "x86.sse.comi", "x86.sse.ucomi", "x86.sse2.min.", "x86.sse2.max.", "x86.sse2.cmp.", "x86.sse2.movmsk", "x86.sse2.pmovmskb", "x86.sse2.cvtt",
        "x86.sse2.comi", "x86.sse2.ucomi", "x86.sse2.pack", "x86.sse2.psll", "x86.sse2.psrl", "x86.sse2.psra", "x86.sse2.pmadd", "x86.sse2.pmul",
        "x86.sse2.psad", "x86.sse2.pavg", "x86.sse3.addsub", "x86.sse3.hadd", "x86.sse3.hsub", "x86.ssse3.", "x86.sse41.blendv",
        "x86.sse41.ptest", "x86.sse41.insertps", "x86.sse41.dpp", "x86.sse41.mpsadbw", "x86.sse41.packusdw", "x86.sse41.phminposuw", "x86.sse42.",
        "x86.aesni.", "x86.pclmulqdq", "x86.sha"};
    // (These follow the rounding mode, which the program may change; or do nothing the optimizer minds.)
    static constexpr const char* no_memory[] = {"rint.", "nearbyint.", "pow.", "powi.", "exp", "log", "sin", "cos", "tan", "asin", "acos", "atan", "ldexp.",
        "frexp.", "x86.sse.cvt", "x86.sse2.cvt", "x86.sse41.round", "assume", "donothing", "dbg.", "prefetch", "x86.sse2.pause",
        "canonicalize.", "x86.rdtsc", "pseudoprobe", "sideeffect"};
    static constexpr const char* counts[] = {"ctpop.", "ctlz.", "cttz."};
    for (const char* p : counts) {
        if (starts(name, p)) return SYM_INTRINSIC | SYM_NOUNWIND | SYM_NOMEM | SYM_PURE | SYM_COUNTS;
    }
    if (starts(name, "debugtrap")) return SYM_INTRINSIC | SYM_NOUNWIND | SYM_NOMEM | SYM_BREAKPOINT;
    for (const char* p : pure) if (starts(name, p)) return SYM_INTRINSIC | SYM_NOUNWIND | SYM_NOMEM | SYM_PURE;
    for (const char* p : no_memory) if (starts(name, p)) return SYM_INTRINSIC | SYM_NOUNWIND | SYM_NOMEM;
    return SYM_INTRINSIC | SYM_NOUNWIND;
}

// Whether the body here is what a call of the symbol runs, whichever object the linker takes it from.
bool body_is_known(const Symbol& s) {
    switch (s.linkage) {
        case L_EXTERNAL: case L_PRIVATE: case L_INTERNAL: case L_AVAILABLE_EXTERNALLY: case L_LINKONCE_ODR: case L_WEAK_ODR: return true;
        default: return false;
    }
}

bool sets_jump(Str name) {
    static constexpr const char* names[] = {"setjmp", "_setjmp", "_setjmpex", "sigsetjmp", "llvm.eh.sjlj.setjmp"};
    for (const char* n : names) if (name.len == strlen(n) && starts(name, n)) return true;
    return false;
}

// What only this function's own frame or address makes sense of: it is neither copied into another nor, when
// `rewritten` is asked, changed.
bool frame_intrinsic(Str name, bool rewritten) {
    if (starts(name, "llvm.localescape") || starts(name, "llvm.localrecover") || starts(name, "llvm.eh.") || starts(name, "llvm.seh.") ||
        starts(name, "llvm.coro.") || starts(name, "llvm.call.preallocated")) return true;
    return !rewritten && (starts(name, "llvm.va_") || starts(name, "llvm.returnaddress") || starts(name, "llvm.addressofreturnaddress") ||
                          starts(name, "llvm.frameaddress") || starts(name, "llvm.stack") || starts(name, "llvm.sponentry"));
}

// Whether a callee is inline assembly with any text in it.
bool has_assembly(const Module* m, Operand callee) {
    const Const& k = m->consts.data[op_payload(callee)];
    if (k.kind != CK_ASM) return false;
    Str text = m->asms.data[k.bits];
    u64 quote = 0;
    while (quote < text.len && text.data[quote] != '"') quote++;
    return quote + 1 < text.len && text.data[quote + 1] != '"';
}

struct Driver {
    Opt opt;
    Arena* keep;        // what lasts while the module is optimized
    u8* block_taken;    // by symbol: the address of one of its blocks is somewhere
    Array<u32> order;   // functions, callees first
    u32* uses;          // by symbol: how often the module's code and data name it
    u8* called_only;    // by symbol: every use of it in code is as what a call calls, and data does not name it
    Operand* given;     // by function and argument, the first MOST_GIVEN: what all calls pass, 0 when none was seen, GIVEN_MORE when they differ
};
constexpr u32 MOST_GIVEN = 8;
constexpr Operand GIVEN_MORE = ~Operand{0};

View function_view(const Module* m, const Function& f) {
    return View{m->insts.data + f.first_inst, m->extra.data + f.first_extra, m->blocks.data + f.first_block,
                m->inst_locs.count ? m->inst_locs.data + f.first_inst : nullptr, f.inst_count, f.block_count, f.arg_count,
                {m->debug_notes.data + f.first_debug_note, f.debug_note_count}, f.debug_var_count != 0};
}

// Calls visit(symbol) for every symbol a constant names.
template <class Visit>
void visit_symbols(const Module* m, Operand o, Visit visit) {
    if (op_kind(o) == OPK_GLOBAL) {
        visit(op_payload(o));
        return;
    }
    if (op_kind(o) != OPK_CONST) return;
    const Const& k = m->consts.data[op_payload(o)];
    if (k.kind == CK_ADDR) {
        const ConstAddr& a = m->addrs.data[k.bits];
        if (a.symbol) visit(a.symbol);
        if (a.minus) visit(a.minus);
    } else if (k.kind == CK_AGG) {
        const Type& t = m->types.data[k.type];
        for (u64 i = 0; i < t.count; i++) visit_symbols(m, m->const_elems.data[k.bits + i], visit);
    }
}

// The same for what a variable has an address of.
template <class Visit>
void visit_reloc(const Module* m, const Reloc& r, Visit visit) {
    if (!(r.symbol & RELOC_RARE)) {
        visit(r.symbol);
        return;
    }
    const ConstAddr& a = m->rare_relocs.data[r.symbol & ~RELOC_RARE].addr;
    if (a.symbol) visit(a.symbol);
    if (a.minus) visit(a.minus);
}

// Calls visit(symbol) for what the module's variables and aliases name.
template <class Visit>
void visit_data(const Module* m, Visit visit) {
    for (const Reloc& r : m->relocs) visit_reloc(m, r, visit);
    for (u32 s = 1; s < m->symbols.count; s++) {
        if (m->symbols.data[s].kind == SYM_ALIAS) visit_symbols(m, op_const(m->symbols.data[s].body), visit);
    }
}

// Which of LLVM's own functions does what a function of the C library does, or I_NOT.
u8 copying_intrinsic(Str name) {
    if (str_eq(name, str_lit("memcpy"))) return I_MEMCPY;
    if (str_eq(name, str_lit("memmove"))) return I_MEMMOVE;
    return str_eq(name, str_lit("memset")) ? u8{I_MEMSET} : u8{I_NOT};
}

// Which function of the C library a symbol without a body is, of those the optimizer knows.
u16 library_flags(const Module* m, u32 s) {
    const Symbol& symbol = m->symbols.data[s];
    if (symbol.body || (symbol.attrs && (m->fn_attrs.data[symbol.attrs].flags & FA_NOBUILTIN))) return 0;
    const Str name = symbol_name(m, s);
    const Type& type = m->types.data[symbol.type];
    const TypeId* types = m->type_members.data + type.elem;
    if (copying_intrinsic(name)) {
        const TypeId second = name.data[3] == 's' ? T_I32 : T_PTR;
        return type.count == 4 && types[0] == T_PTR && types[1] == T_PTR && types[2] == second && types[3] == T_I64 ? SYM_NOUNWIND | SYM_COPIES : 0;
    }
    // (As with clang-cl, these say nothing in errno, so their result is all they do.)
    static constexpr const char* math[] = {"sin", "cos", "tan", "asin", "acos", "atan", "atan2", "sinh", "cosh", "tanh", "exp", "exp2", "log", "log2", "log10", "pow",
                                           "fmod", "floor", "ceil", "trunc", "round", "cbrt", "hypot"};
    for (const char* known : math) {
        const u64 length = strlen(known);
        const bool narrow = name.len == length + 1 && name.data[length] == 'f';
        if ((name.len != length && !narrow) || memcmp(name.data, known, length) != 0) continue;
        const TypeId t = narrow ? T_FLOAT : T_DOUBLE;
        bool alike = type.count >= 2 && type.count <= 3;
        for (u64 k = 0; k < type.count && alike; k++) alike = types[k] == t;
        if (alike) return SYM_NOUNWIND | SYM_NOMEM | SYM_PURE;
    }
    // What compares or looks through strings: what it returns, the pointers it is given, and whether a number comes last.
    struct Reading { const char* name; TypeId result; u8 pointers, others; TypeId other; };
    static constexpr Reading reading[] = {{"memcmp", T_I32, 2, 1, T_I64}, {"strcmp", T_I32, 2, 0, 0}, {"strncmp", T_I32, 2, 1, T_I64}, {"wcscmp", T_I32, 2, 0, 0},
                                          {"wcsncmp", T_I32, 2, 1, T_I64}, {"strchr", T_PTR, 1, 1, T_I32}, {"strrchr", T_PTR, 1, 1, T_I32}, {"strstr", T_PTR, 2, 0, 0}};
    for (const Reading& r : reading) {
        if (name.len != strlen(r.name) || memcmp(name.data, r.name, name.len) != 0) continue;
        if (type.count != 1u + r.pointers + r.others || types[0] != r.result || types[1] != T_PTR || types[2] != (r.pointers == 2 ? TypeId{T_PTR} : r.other)) return 0;
        return r.pointers + r.others < 3 || types[3] == r.other ? SYM_NOUNWIND | SYM_READS : 0;
    }
    if (type.count != 2) return 0;
    if (str_eq(name, str_lit("sqrt")) || str_eq(name, str_lit("fabs"))) return types[0] == T_DOUBLE && types[1] == T_DOUBLE ? SYM_NOUNWIND | SYM_MATH : 0;
    if (str_eq(name, str_lit("sqrtf")) || str_eq(name, str_lit("fabsf"))) return types[0] == T_FLOAT && types[1] == T_FLOAT ? SYM_NOUNWIND | SYM_MATH : 0;
    if (str_eq(name, str_lit("strlen")) || str_eq(name, str_lit("wcslen"))) return types[0] == T_I64 && types[1] == T_PTR ? SYM_NOUNWIND | SYM_LENGTH | SYM_READS : 0;
    return 0;
}

void find_symbols(Driver* d) {
    Module* m = d->opt.m;
    u32 n = m->symbols.count;
    d->opt.sym_count = n;
    d->opt.sym = push_array_zero<u16>(d->keep, u64{n} + MOST_MADE_SYMBOLS);
    d->block_taken = push_array_zero<u8>(d->keep, n);
    d->uses = push_array_zero<u32>(d->keep, n);
    d->called_only = push_array<u8>(d->keep, n);
    d->given = push_array_zero<Operand>(d->keep, u64{m->functions.count} * MOST_GIVEN);
    memset(d->called_only, 1, n);
    for (u32 s = 1; s < n; s++) {
        const Symbol& symbol = m->symbols.data[s];
        if (symbol.kind != SYM_FUNCTION) continue;
        if (symbol.intrinsic != I_NOT) {
            Str name = symbol_name(m, s);
            d->opt.sym[s] = intrinsic_flags(Str{name.data + 5, name.len - 5});
        } else if (symbol.attrs && (m->fn_attrs.data[symbol.attrs].flags & FA_NOUNWIND)) {
            d->opt.sym[s] = SYM_NOUNWIND;
        }
        if (symbol.intrinsic == I_NOT) d->opt.sym[s] |= library_flags(m, s);
    }
    auto taken = [&](const ConstAddr& a) {
        if (a.block) d->block_taken[a.symbol] = 1;
        if (a.minus_block) d->block_taken[a.minus] = 1;
    };
    for (const ConstAddr& a : m->addrs) taken(a);
    for (const RareReloc& r : m->rare_relocs) taken(r.addr);
    visit_data(m, [&](u32 s) {
        d->uses[s]++;
        d->called_only[s] = 0;
    });
}

// What a call of a function of this module that only the module can call passes. (`call`: null when that is not known.)
void note_given(Driver* d, u32 callee, const CallWords* call, const CallArg* args) {
    const Module* m = d->opt.m;
    const Function& f = m->functions.data[callee];
    const Symbol& s = m->symbols.data[f.symbol];
    if (s.linkage != L_INTERNAL && s.linkage != L_PRIVATE) return;
    const bool fits = call && call->arg_count == f.arg_count;
    for (u32 k = 0; k < f.arg_count && k < MOST_GIVEN; k++) {
        Operand* given = &d->given[u64{callee} * MOST_GIVEN + k];
        if (*given == GIVEN_MORE) continue;
        const TypeId type = m->insts.data[f.first_inst + k].type;
        const Type& t = m->types.data[type];
        const Operand o = fits && args[k].type == type ? args[k].value : 0;
        const u32 kind = op_kind(o);
        const bool constant = o && (kind == OPK_IMM || kind == OPK_GLOBAL || (kind == OPK_CONST && m->consts.data[op_payload(o)].kind != CK_UNDEF && m->consts.data[op_payload(o)].kind != CK_POISON));
        const bool plain = (t.kind == TY_INT && t.count <= 64) || t.kind == TY_PTR || t.kind == TY_FLOAT || t.kind == TY_DOUBLE;
        const bool floats = t.kind == TY_FLOAT || t.kind == TY_DOUBLE;
        if (!constant || !plain || (*given && *given != o && !(floats && same_number(m, *given, o)))) *given = GIVEN_MORE;
        else if (!*given) *given = o;
    }
}

// An argument that is the same constant in every call is that constant in the function.
void use_given(Driver* d, u32 index) {
    Opt* o = &d->opt;
    Module* m = o->m;
    const Function& f = m->functions.data[index];
    if (!d->called_only[f.symbol]) return;
    Operand given[MOST_GIVEN] = {};
    bool any = false;
    for (u32 k = 0; k < f.arg_count && k < MOST_GIVEN; k++) {
        const Operand value = d->given[u64{index} * MOST_GIVEN + k];
        const Inst& arg = m->insts.data[f.first_inst + k];
        // (The address of a copy that the call makes is not the one it is given.)
        const bool copied = arg.a && (m->param_attrs.data[arg.a].flags & (PA_BYVAL | PA_INALLOCA | PA_PREALLOCATED | PA_NEST | PA_BYREF));
        if (!value || value == GIVEN_MORE || copied || !opt_may(o, OPT_FOLD)) continue;
        given[k] = value;
        any = true;
    }
    if (!any) return;
    for (u32 i = f.arg_count; i < f.inst_count; i++) {
        each_operand(function_extra(m, &f), &m->insts.data[f.first_inst + i], [&](Operand* slot) {
            if (is_value(*slot) && op_payload(*slot) <= f.arg_count && op_payload(*slot) <= MOST_GIVEN && given[op_payload(*slot) - 1]) *slot = given[op_payload(*slot) - 1];
        });
    }
}

// What of a function decides whether it is rewritten and whether it may be copied, and what it calls.
void look_at(Driver* d, u32 index, Array<u32>* callees) {
    Opt* o = &d->opt;
    Module* m = o->m;
    const Function& f = m->functions.data[index];
    const Symbol& s = m->symbols.data[f.symbol];
    FnInfo* info = &o->info[index];
    u32 attrs = s.attrs ? m->fn_attrs.data[s.attrs].flags : 0;
    bool skip = (attrs & (FA_OPTNONE | FA_NAKED)) != 0 || d->block_taken[f.symbol];
    bool inlinable = !(attrs & (FA_NOINLINE | FA_OPTNONE | FA_NAKED | FA_RETURNS_TWICE)) && body_is_known(s) &&
                     !f.coro_frame && f.cconv == 0;
    if (f.personality) {
        // (A structured handler may be entered from any instruction that can fault, which no edge shows.)
        bool cxx = op_kind(f.personality) == OPK_GLOBAL && starts(symbol_name(m, op_payload(f.personality)), "__CxxFrameHandler");
        if (!cxx) skip = true;
    }
    const u32* extra = function_extra(m, &f);
    for (u32 i = 0; i < f.arg_count; i++) {
        const Inst& arg = m->insts.data[f.first_inst + i];
        if (arg.a && (m->param_attrs.data[arg.a].flags & (PA_BYVAL | PA_INALLOCA | PA_PREALLOCATED | PA_NEST | PA_BYREF))) inlinable = false;
    }
    u32 entry_end = f.arg_count + (f.block_count ? m->blocks.data[f.first_block].inst_count : 0);
    for (u32 i = f.arg_count; i < f.inst_count; i++) {
        const Inst& inst = m->insts.data[f.first_inst + i];
        if (inst.op == OP_ALLOCA) {
            u64 size = 0;
            if (i >= entry_end || !fixed_alloca(o, inst, &size)) inlinable = false;
        }
        if (inst.op == OP_INDIRECTBR) skip = true;
        if (inst.op == OP_VA_ARG) inlinable = false;
        const CallWords* call = is_call(inst) ? call_words(extra, inst) : nullptr;
        each_operand(extra, &inst, [&](const Operand* slot) {
            if (op_kind(*slot) == OPK_VALUE || op_kind(*slot) == OPK_IMM) return;
            visit_symbols(m, *slot, [&](u32 symbol) {
                d->uses[symbol]++;
                if (!call || slot != &call->callee) d->called_only[symbol] = 0;
            });
        });
        if (!call) continue;
        if (inst.sub == TAIL_MUSTTAIL) inlinable = false;
        if (call->fn_attrs && (m->fn_attrs.data[call->fn_attrs].flags & FA_RETURNS_TWICE)) skip = true;
        // (Text of the machine's may name labels, or registers a larger function needs.)
        if (op_kind(call->callee) == OPK_CONST && !(attrs & FA_ALWAYSINLINE) && has_assembly(m, call->callee)) inlinable = false;
        if (op_kind(call->callee) != OPK_GLOBAL) {
            visit_symbols(m, call->callee, [&](u32 symbol) { d->called_only[symbol] = 0; });
            continue;
        }
        u32 callee = op_payload(call->callee);
        const Symbol& to = m->symbols.data[callee];
        if (to.kind != SYM_FUNCTION) continue;
        if (to.body && (to.flags & SF_DEFINED)) {
            callees->push(to.body);
            note_given(d, to.body, call, call_args(extra, inst));
            continue;
        }
        Str name = symbol_name(m, callee);
        if (sets_jump(name)) skip = true;
        if (to.intrinsic != I_NOT) {
            if (frame_intrinsic(name, true)) skip = true;
            if (frame_intrinsic(name, false)) inlinable = false;
        }
    }
    info->skip = skip;
    info->inlinable = inlinable && !skip;
    info->always = (attrs & FA_ALWAYSINLINE) != 0;
    info->hint = (attrs & FA_INLINEHINT) != 0;
}

// Tarjan's algorithm: groups of functions that call each other come out after every group they call.
void order_functions(Driver* d) {
    Opt* o = &d->opt;
    Module* m = o->m;
    u32 n = m->functions.count;
    Array<u32> callees = {};
    callees.init(o->scratch, m->insts.count / 16 + 64);
    u32* first = push_array<u32>(d->keep, u64{n} + 1);
    for (u32 i = 1; i < n; i++) {
        first[i] = callees.count;
        look_at(d, i, &callees);
    }
    first[n] = callees.count;
    struct Visit { u32 fn, next; };
    u32* index = push_array_zero<u32>(d->keep, n);
    u32* low = push_array<u32>(d->keep, n);
    u8* waiting = push_array_zero<u8>(d->keep, n);
    Visit* stack = push_array<Visit>(d->keep, n);
    u32* pending = push_array<u32>(d->keep, n);
    u32 depth = 0, pending_count = 0, next_index = 1, groups = 0;
    d->order.init(d->keep, n);
    for (u32 root = 1; root < n; root++) {
        if (index[root]) continue;
        stack[depth++] = Visit{root, first[root]};
        index[root] = low[root] = next_index++;
        waiting[root] = 1;
        pending[pending_count++] = root;
        while (depth) {
            Visit* v = &stack[depth - 1];
            if (v->next < first[v->fn + 1]) {
                u32 to = callees.data[v->next++];
                if (!index[to]) {
                    index[to] = low[to] = next_index++;
                    waiting[to] = 1;
                    pending[pending_count++] = to;
                    stack[depth++] = Visit{to, first[to]};
                } else if (waiting[to]) {
                    low[v->fn] = min_of(low[v->fn], index[to]);
                }
                continue;
            }
            u32 fn = v->fn;
            depth--;
            if (depth) low[stack[depth - 1].fn] = min_of(low[stack[depth - 1].fn], low[fn]);
            if (low[fn] != index[fn]) continue;
            groups++;
            const u32 end = pending_count;
            do {
                const u32 member = pending[--pending_count];
                waiting[member] = 0;
                o->info[member].group = groups;
            } while (pending[pending_count] != fn);
            // (Those that must be copied into who calls them first, so that they are done then.)
            for (u32 always = 2; always-- > 0;) {
                for (u32 k = end; k-- > pending_count;) {
                    if (o->info[pending[k]].always == always) d->order.push(pending[k]);
                }
            }
        }
    }
}

// Whether an address is of a variable of the function itself.
bool is_own(const Module* m, const Function& f, Operand address) {
    const u32* extra = function_extra(m, &f);
    for (u32 steps = 0; steps < 16 && is_value(address); steps++) {
        const Inst& inst = m->insts.data[f.first_inst + op_payload(address) - 1];
        if (inst.op == OP_ALLOCA) return true;
        if (inst.op == OP_PTRADD) address = inst.a;
        else if (inst.op == OP_GEP) address = extra[inst.a];
        else return false;
    }
    return false;
}

// Whether a function only reads what its callers can see, and comes back to them: from each of its blocks there is a way
// to where it returns. (That one of these ways is taken in the end is what C++ lets a compiler count on in a loop that does nothing else.)
bool only_reads(Opt* o, const Function& f) {
    const Module* m = o->m;
    const u32* extra = function_extra(m, &f);
    constexpr u32 MOST_BLOCKS = 64;
    if (f.block_count > MOST_BLOCKS) return false;
    for (u32 i = f.arg_count; i < f.inst_count; i++) {
        const Inst& inst = m->insts.data[f.first_inst + i];
        switch (inst.op) {
            case OP_LOAD:
                if (inst.flags & (MEM_VOLATILE | MEM_ORDER)) return false;
                break;
            case OP_STORE:
                if ((inst.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS)) || !is_own(m, f, inst.b)) return false;
                break;
            case OP_CALL: {
                const CallWords* call = call_words(extra, inst);
                const u16 flags = callee_flags(o, call);
                if (flags & (SYM_NOMEM | SYM_READS)) break;
                const u8 intrinsic = flags & SYM_INTRINSIC ? m->symbols.data[op_payload(call->callee)].intrinsic : u8{I_NOT};
                if (intrinsic == I_LIFETIME) break;
                if ((intrinsic != I_MEMCPY && intrinsic != I_MEMMOVE && intrinsic != I_MEMSET) || !is_own(m, f, call_args(extra, inst)[0].value)) return false;
                break;
            }
            case OP_INVOKE: case OP_ATOMICRMW: case OP_CMPXCHG: case OP_FENCE: case OP_VA_ARG: case OP_CATCHSWITCH: case OP_CATCHPAD: case OP_CLEANUPPAD: case OP_CLEANUPRET:
                return false;
            default: break;
        }
    }
    u64 returns = 0;  // a bit for each block
    for (bool changed = true; changed;) {
        changed = false;
        for (u32 b = f.block_count; b-- > 0;) {
            if (returns >> b & 1) continue;
            const Block& block = m->blocks.data[f.first_block + b];
            Inst* end = &const_cast<Module*>(m)->insts.data[f.first_inst + block.first_inst + block.inst_count - 1];
            bool found = end->op == OP_RET || end->op == OP_UNREACHABLE;
            each_successor(extra, end, [&](const u32* slot) { found |= (returns >> *slot & 1) != 0; });
            if (!found) continue;
            returns |= u64{1} << b;
            changed = true;
        }
    }
    return static_cast<u32>(std::popcount(returns)) == f.block_count;
}

// Whether each of a function's pads is a clean-up that calls `terminate` and nothing else: the function is `noexcept`.
bool only_ends(const Module* m, const Function& f) {
    const u32* extra = function_extra(m, &f);
    for (u32 b = 0; b < f.block_count; b++) {
        const Block& block = m->blocks.data[f.first_block + b];
        const Inst* inst = &m->insts.data[f.first_inst + block.first_inst];
        if (!op_is_pad(inst->op)) continue;
        if (inst->op != OP_CLEANUPPAD || block.inst_count != 3 || inst[1].op != OP_CALL || inst[2].op != OP_UNREACHABLE) return false;
        const Operand callee = call_words(extra, inst[1])->callee;
        if (op_kind(callee) != OPK_GLOBAL || !str_eq(symbol_name(m, op_payload(callee)), str_lit("__std_terminate"))) return false;
    }
    return true;
}

// The calls in the blocks that something leads to that is not only seldom so. (Its blocks are in an order in which only a loop goes back.)
u32 calls_made(Opt* o, const Function& f) {
    const Module* m = o->m;
    const u32* extra = function_extra(m, &f);
    const Inst* insts = m->insts.data + f.first_inst;
    Temp temp = temp_begin(o->scratch);
    bool* often = push_array_zero<bool>(o->scratch, f.block_count);
    often[0] = true;
    u32 calls = 0;
    for (u32 b = 0; b < f.block_count; b++) {
        if (!often[b]) continue;
        const Block& block = m->blocks.data[f.first_block + b];
        Inst end = insts[block.first_inst + block.inst_count - 1];
        each_successor(extra, &end, [&](const u32* slot) { often[*slot] |= !is_seldom(end, slot); });
        if (end.op == OP_UNREACHABLE) continue;
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            calls += is_call(insts[i]) && !(callee_flags(o, call_words(extra, insts[i])) & SYM_INTRINSIC);
        }
    }
    temp_end(temp);
    return calls;
}

// After a function's last pass: what its callers may know of it.
constexpr u32 MOST_PURE_BLOCKS = 32;  // of a function that is looked at for whether all it does is to make its result
void learn(Driver* d, u32 index) {
    Opt* o = &d->opt;
    Module* m = o->m;
    const Function& f = m->functions.data[index];
    const u32* extra = function_extra(m, &f);
    FnInfo* info = &o->info[index];
    bool unwinds = false, edge_out = false;
    bool memory = f.block_count > MOST_PURE_BLOCKS, traps = false;  // it may do something with memory; it may divide
    u32 size = 0, vectors = 0;
    u64 slots = 0;
    for (u32 i = f.arg_count; i < f.inst_count; i++) {
        const Inst& inst = m->insts.data[f.first_inst + i];
        const u32 own = inst_size(o, extra, inst);
        size += own;
        if (inst.op != OP_CONDBR && m->types.data[inst.type].kind == TY_VECTOR) vectors += own;  // (a jump has a block there)
        switch (inst.op) {
            case OP_ALLOCA: {
                u64 bytes = 0;
                if (fixed_alloca(o, inst, &bytes)) slots += bytes;
                break;
            }
            case OP_CALL: case OP_INVOKE: {
                const CallWords* call = call_words(extra, inst);
                u16 known = callee_flags(o, call);
                memory |= !(known & SYM_NOMEM) || inst.op == OP_INVOKE;
                traps |= !(known & SYM_PURE);
                if (!call_unwinds(o, call)) break;
                if (inst.op == OP_CALL) unwinds = true;
                if (inst.op == OP_CALL && call->funclet) info->pad_calls = 1;
                break;
            }
            case OP_CATCHSWITCH:
                info->has_pads = 1;
                if (extra[inst.a + 1] == NO_BLOCK) edge_out = true;
                else info->inner_unwind = 1;
                break;
            case OP_CLEANUPPAD: info->has_pads = 1; break;
            case OP_CLEANUPRET:
                if (inst.b == NO_BLOCK) edge_out = true;
                else info->inner_unwind = 1;
                break;
            case OP_LOAD: case OP_STORE: case OP_ATOMICRMW: case OP_CMPXCHG: case OP_FENCE: case OP_VA_ARG: case OP_INDIRECTBR:
                memory = true;
                break;
            case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM:
                traps = true;
                break;
            default: break;
        }
        if (inst.op == OP_UNREACHABLE || inst.op == OP_ALLOCA || inst.op == OP_CATCHSWITCH || inst.op == OP_CLEANUPPAD) memory = true;
    }
    info->only_ends = info->has_pads && !info->inner_unwind && !edge_out && only_ends(m, f);
    info->size = size;
    info->done = 1;
    info->straight = f.block_count == 1;
    info->calls = calls_made(o, f);
    info->of_vectors = vectors * 2 > size ? 2 : vectors * 10 > size ? 1 : 0;
    info->slots = slots < 0xFFFFFFFF ? static_cast<u32>(slots) : 0xFFFFFFFF;
    const Symbol& s = m->symbols.data[f.symbol];
    if (!unwinds && !edge_out && opt_on(o, OPT_UNWIND) && body_is_known(s)) o->sym[f.symbol] |= SYM_NOUNWIND;
    if (opt_on(o, OPT_FORWARD) && body_is_known(s) && only_reads(o, f)) o->sym[f.symbol] |= SYM_READS;
    // (Its blocks are in an order in which only a loop goes back, and one may never end.)
    for (u32 b = 0; b < f.block_count && !memory; b++) {
        const Block& block = m->blocks.data[f.first_block + b];
        Inst end = m->insts.data[f.first_inst + block.first_inst + block.inst_count - 1];
        each_successor(extra, &end, [&](const u32* slot) { memory |= *slot <= b; });
    }
    if (!memory && !unwinds && !edge_out && !f.coro_frame && opt_on(o, OPT_REUSE) && body_is_known(s)) o->sym[f.symbol] |= traps ? SYM_NOMEM : SYM_NOMEM | SYM_PURE;
    if (d->uses[f.symbol] == 1 && d->called_only[f.symbol] && (s.linkage == L_INTERNAL || s.linkage == L_PRIVATE)) info->only_once = 1;
}

// The body becomes the function's own ranges of the module's tables.
void store_body(Opt* o, Function* f, const Body* b) {
    Module* m = o->m;
    f->first_inst = m->insts.count;
    f->inst_count = b->insts.count;
    f->first_block = m->blocks.count;
    f->block_count = b->blocks.count;
    f->first_extra = m->extra.count;
    f->extra_count = b->extra.count;
    m->insts.append(b->insts.data, b->insts.count);
    m->blocks.append(b->blocks.data, b->blocks.count);
    m->extra.append(b->extra.data, b->extra.count);
    if (b->locs.arena) m->inst_locs.append(b->locs.data, b->locs.count);
    f->first_debug_note = m->debug_notes.count;
    f->debug_note_count = b->notes.count;
    m->debug_notes.append(b->notes.data, b->notes.count);
}

// What is known of a function outside its code, which follows it from here on; and back, when its code is stored.
void follow(Opt* o, const Function& f) {
    const Module* m = o->m;
    o->followed.init(o->scratch, f.debug_var_count + 1);
    o->followed.push(f.coro_frame);
    o->vars.init(o->scratch, f.debug_var_count);
    o->vars.append(m->debug_vars.data + f.first_debug_var, f.debug_var_count);
    for (const DebugVar& var : o->vars) o->followed.push(var.slot & DEBUG_VAR_IN_CORO ? 0 : op_value(var.slot + 1));
}
void store_followed(Opt* o, Function* f) {
    Module* m = o->m;
    f->coro_frame = o->followed.data[0];
    u32 first_var = m->debug_vars.count;
    for (u32 i = 0; i < o->vars.count; i++) {
        DebugVar var = o->vars.data[i];
        Operand slot = o->followed.data[i + 1];
        if (!(var.slot & DEBUG_VAR_IN_CORO)) {
            bool there = is_value(slot) && m->insts.data[f->first_inst + op_payload(slot) - 1].op == OP_ALLOCA;
            var.slot = there ? op_payload(slot) - 1 : DEBUG_VAR_NO_SLOT;
        }
        m->debug_vars.push(var);
    }
    // (A slot that is left, but what was stored there is not, has nothing to show.)
    for (u32 n = 0; n < f->debug_note_count; n++) {
        const DebugNote& note = m->debug_notes.data[f->first_debug_note + n];
        if (!(note.flags & NOTE_JOIN)) m->debug_vars.data[first_var + note.var].slot = DEBUG_VAR_NO_SLOT;
    }
    f->first_debug_var = first_var;
    f->debug_var_count = o->vars.count;
}

constexpr u32 MOST_THREADED = 3;  // times that ways through a function are sought, as one found may show another

void optimize_function(Driver* d, u32 index) {
    Opt* o = &d->opt;
    Module* m = o->m;
    Function* f = &m->functions.data[index];
    if (!o->info[index].skip) {
        Temp temp = temp_begin(o->scratch);
        o->function = index;
        o->graph_of = nullptr;
        o->slots.init(o->scratch, 64);
        o->block_slots.init(o->scratch, 64);
        use_given(d, index);
        follow(o, *f);
        View v = function_view(m, *f);
        Body bodies[5] = {}, unrolled[3] = {};
        if (opt_inline(o, v, &bodies[0], &f->personality)) v = body_view(&bodies[0], o);
        // (Three deep, as when matrices are multiplied.)
        for (u32 deep = 0; deep < 3 && opt_unroll(o, v, &unrolled[deep]); deep++) v = body_view(&unrolled[deep], o);
        if (opt_rebuild(o, v, &bodies[1])) {
            opt_clean(o, body_view(&bodies[1], o), &bodies[3]);
            bodies[1] = {};
            opt_rebuild(o, body_view(&bodies[3], o), &bodies[1]);
        }
        opt_jumps(o, &bodies[1], false);
        bool chose = opt_clean(o, body_view(&bodies[1], o), &bodies[2]);
        for (u32 round = 0; round < MOST_THREADED; round++) {
            Body threaded = {}, written_out = {}, cleaned = {}, rebuilt = {};
            Body* last = opt_thread(o, body_view(&bodies[2], o), &threaded) ? &threaded : &bodies[2];
            if (opt_unroll_turned(o, body_view(last, o), &written_out)) last = &written_out;
            if (last == &bodies[2] && !chose) break;
            if (opt_rebuild(o, body_view(last, o), &rebuilt)) {
                opt_clean(o, body_view(&rebuilt, o), &cleaned);
                rebuilt = {};
                opt_rebuild(o, body_view(&cleaned, o), &rebuilt);
            }
            opt_jumps(o, &rebuilt, round == 0);
            chose = opt_clean(o, body_view(&rebuilt, o), &bodies[2]);
        }
        Body wide = {}, scaled = {}, addressed = {}, sunk = {}, split = {}, compared = {}, halved = {};
        Body* last = opt_widen(o, &bodies[2], &wide) ? &wide : &bodies[2];
        if (opt_scale(o, last, &scaled)) last = &scaled;
        if (opt_hoist(o, body_view(last, o), &bodies[4])) last = &bodies[4];
        // (So that what only one way out of a loop needs has a place there.)
        if (opt_split(o, body_view(last, o), &split)) last = &split;
        if (opt_sink(o, last, &sunk)) last = &sunk;
        if (opt_address(o, last, &addressed)) last = &addressed;
        if (opt_compare(o, last, &compared)) last = &compared;
        if (opt_lanes(o, last, &halved)) last = &halved;
        store_body(o, f, last);
        store_followed(o, f);
        temp_end(temp);
        // (These were in what was just given back.)
        o->slots.init(o->scratch);
        o->block_slots.init(o->scratch);
    }
    learn(d, index);
}

void pack_function(Opt* o, u32 index) {
    Function* f = &o->m->functions.data[index];
    Temp temp = temp_begin(o->scratch);
    // (What these grow into is given back with the rest, so they are as before when it is.)
    const Array<Operand*> slots = o->slots;
    const Array<u32*> block_slots = o->block_slots;
    o->block_slots.init(o->scratch, 64);
    o->function = index;
    o->graph_of = nullptr;
    follow(o, *f);
    Body looped = {}, packed = {}, ordered = {};
    if (opt_loops(o, function_view(o->m, *f), &looped)) {
        store_body(o, f, &looped);
        store_followed(o, f);
        follow(o, *f);
    }
    if (opt_pack(o, function_view(o->m, *f), &packed)) {
        store_body(o, f, &packed);
        store_followed(o, f);
        follow(o, *f);
    }
    if (opt_order(o, function_view(o->m, *f), &ordered)) {
        store_body(o, f, &ordered);
        store_followed(o, f);
    }
    o->slots = slots;
    o->block_slots = block_slots;
    temp_end(temp);
}

bool may_drop(const Symbol& s) {
    return s.dll != DLL_EXPORT && (s.linkage == L_PRIVATE || s.linkage == L_INTERNAL || s.linkage == L_LINKONCE || s.linkage == L_LINKONCE_ODR);
}

// Functions and variables nothing refers to any more become declarations, which are not in the object.
void drop_unused(Driver* d) {
    Opt* o = &d->opt;
    Module* m = o->m;
    const u32 n = m->functions.count, symbols = m->symbols.count;
    u8* live = push_array_zero<u8>(d->keep, symbols);
    // By COMDAT, its first member, and by symbol the next one: the linker takes all of them from one object.
    u32* first_member = push_array_zero<u32>(d->keep, u64{m->comdats.count} + 1);
    u32* next_member = push_array_zero<u32>(d->keep, symbols);
    for (u32 s = symbols; s-- > 1;) {
        const u32 comdat = m->symbols.data[s].comdat;
        if (!comdat) continue;
        next_member[s] = first_member[comdat];
        first_member[comdat] = s;
    }
    Array<u32> work = {};
    work.init(d->keep, symbols);
    auto refer = [&](u32 s) {
        if (live[s]) return;
        live[s] = 1;
        work.push(s);
    };
    auto stays = [&](const Symbol& s) {
        if (s.linkage == L_AVAILABLE_EXTERNALLY) return false;
        return !may_drop(s) || (s.kind == SYM_VARIABLE && s.section);  // (the linker puts what is in a section of its own where it is looked for)
    };
    for (u32 s = 1; s < symbols; s++) {
        const Symbol& symbol = m->symbols.data[s];
        if ((symbol.kind == SYM_ALIAS || (symbol.flags & SF_DEFINED)) && stays(symbol)) refer(s);
    }
    while (work.count) {
        const u32 at = work.pop();
        const Symbol& s = m->symbols.data[at];
        if (s.kind == SYM_ALIAS) {
            visit_symbols(m, op_const(s.body), refer);
        } else if (!(s.flags & SF_DEFINED) || s.linkage == L_AVAILABLE_EXTERNALLY) {
            continue;
        } else if (s.kind == SYM_VARIABLE) {
            const Variable& v = m->variables.data[s.body];
            for (u32 r = v.first_reloc; r < v.first_reloc + v.reloc_count; r++) visit_reloc(m, m->relocs.data[r], refer);
        } else if (s.kind == SYM_FUNCTION && s.body) {
            const Function& f = m->functions.data[s.body];
            u32* extra = function_extra(m, &f);
            if (f.personality) visit_symbols(m, f.personality, refer);
            for (u32 i = f.arg_count; i < f.inst_count; i++) {
                each_operand(extra, &m->insts.data[f.first_inst + i], [&](Operand* slot) {
                    if (op_kind(*slot) == OPK_GLOBAL || op_kind(*slot) == OPK_CONST) visit_symbols(m, *slot, refer);
                });
            }
        }
        if (s.comdat) {
            for (u32 k = first_member[s.comdat]; k; k = next_member[k]) refer(k);
        }
    }
    // (One change, or none: what is left would name something that is gone.)
    if (!opt_may(o, OPT_DROP)) return;
    auto drop = [&](Symbol* s) {
        s->flags = static_cast<u8>(s->flags & ~SF_DEFINED);
        s->comdat = 0;
        s->linkage = L_EXTERNAL;
    };
    for (u32 s = 1; s < symbols; s++) {
        Symbol* symbol = &m->symbols.data[s];
        if (live[s] || symbol->kind == SYM_FUNCTION || !(symbol->kind == SYM_ALIAS || (symbol->flags & SF_DEFINED))) continue;
        drop(symbol);
        if (symbol->kind == SYM_ALIAS) symbol->kind = SYM_NONE;
    }
    u32 kept = 1;
    for (u32 i = 1; i < n; i++) {
        Function f = m->functions.data[i];
        Symbol* s = &m->symbols.data[f.symbol];
        if (!live[f.symbol]) {
            drop(s);
            s->body = 0;
            continue;
        }
        s->body = kept;
        o->info[kept] = o->info[i];
        m->functions.data[kept++] = f;
    }
    m->functions.truncate(kept);
}

}  // namespace

u32 inst_size(const Opt* o, const u32* extra, const Inst& inst) {
    switch (inst.op) {
        case OP_ALLOCA: case OP_BR: case OP_RET: case OP_UNREACHABLE: case OP_BITCAST: case OP_PTRTOINT: case OP_INTTOPTR: case OP_PHI: case OP_CLEANUPRET: return 0;
        case OP_STORE: return !inst.sub;
        case OP_PTRADD: return op_kind(inst.b) != OPK_IMM;
        case OP_TRUNC: return inst.type == T_I1;              // (the same register)
        case OP_ZEXT: return inst.b != T_I32 && inst.b != T_I1;  // (32 bits have zeroes above them, and so has a flag)
        case OP_CALL: case OP_INVOKE: {
            const CallWords* call = call_words(extra, inst);
            return callee_flags(o, call) & SYM_INTRINSIC ? 1 : 3 + call->arg_count;
        }
        case OP_CATCHSWITCH: case OP_CLEANUPPAD: return 4;
        default: return 1;
    }
}

u32 intrinsic_symbol(Opt* o, const char* name, TypeId type, u32 count) {
    Module* m = o->m;
    char text[48] = {};
    const int len = snprintf(text, sizeof(text), "llvm.%s.i%u", name, static_cast<u32>(m->types.data[type].count));
    const u32 found = symbol_named(m, Str{text, static_cast<u64>(len)});
    Symbol* s = &m->symbols.data[found];
    if (s->kind != SYM_NONE) return found;
    TypeId types[4] = {type, type, type, type};
    UC_CHECK(count < 4 && found == o->sym_count);
    s->kind = SYM_FUNCTION;
    s->intrinsic = I_OTHER;
    s->type = type_function(m, types, count + 1, false);
    o->sym[o->sym_count++] = intrinsic_flags(Str{text + 5, static_cast<u64>(len) - 5});
    return found;
}

u32 zeroes_symbol(Opt* o, TypeId type) {
    Module* m = o->m;
    const u32 found = symbol_named(m, str_from_cstr(type == T_I64 ? "llvm.cttz.i64" : "llvm.cttz.i32"));
    Symbol* s = &m->symbols.data[found];
    if (s->kind != SYM_NONE) return found;
    TypeId types[3] = {type, type, T_I1};
    UC_CHECK(found == o->sym_count);
    s->kind = SYM_FUNCTION;
    s->intrinsic = I_OTHER;
    s->type = type_function(m, types, 3, false);
    o->sym[o->sym_count++] = intrinsic_flags(str_lit("cttz."));
    return found;
}

u32 copying_symbol(Opt* o, u32 library) {
    Module* m = o->m;
    const u8 which = copying_intrinsic(symbol_name(m, library));
    const u32 found = symbol_named(m, str_from_cstr(which == I_MEMCPY ? "llvm.memcpy.p0.p0.i64" : which == I_MEMMOVE ? "llvm.memmove.p0.p0.i64" : "llvm.memset.p0.i64"));
    Symbol* s = &m->symbols.data[found];
    if (s->kind != SYM_NONE) return found;
    TypeId types[5] = {T_VOID, T_PTR, which == I_MEMSET ? T_I8 : T_PTR, T_I64, T_I1};
    UC_CHECK(found == o->sym_count);
    s->kind = SYM_FUNCTION;
    s->intrinsic = which;
    s->type = type_function(m, types, 5, false);
    o->sym[o->sym_count++] = SYM_INTRINSIC | SYM_NOUNWIND;
    return found;
}

u32 math_symbol(Opt* o, TypeId type, bool root) {
    Module* m = o->m;
    const u32 found = symbol_named(m, str_from_cstr(type == T_FLOAT ? (root ? "llvm.sqrt.f32" : "llvm.fabs.f32") : root ? "llvm.sqrt.f64" : "llvm.fabs.f64"));
    Symbol* s = &m->symbols.data[found];
    if (s->kind != SYM_NONE) return found;
    TypeId types[2] = {type, type};
    UC_CHECK(found == o->sym_count);
    s->kind = SYM_FUNCTION;
    s->intrinsic = I_OTHER;
    s->type = type_function(m, types, 2, false);
    o->sym[o->sym_count++] = intrinsic_flags(str_lit("sqrt."));
    return found;
}

bool opt_passes(const char* letters, u32* off) {
    static constexpr char names[] = "ipfrlbudtjhwsacmkvqneo";
    for (; *letters; letters++) {
        const char* at = strchr(names, *letters);
        if (!at) return false;
        *off |= 1u << (at - names);
    }
    return true;
}

void opt_module(Module* m, const OptOptions& options, Arena* scratch) {
    if (m->functions.count <= 1) return;
    Temp temp = temp_begin(scratch);
    Driver driver = {};
    Driver* d = &driver;
    d->keep = scratch;
    d->opt.m = m;
    d->opt.scratch = scratch;
    d->opt.options = options;
    d->opt.info = push_array_zero<FnInfo>(scratch, m->functions.count);
    find_symbols(d);
    d->opt.slots.init(scratch, 256);
    d->opt.block_slots.init(scratch, 64);
    order_functions(d);
    for (u32 index : d->order) optimize_function(d, index);
    drop_unused(d);  // (first, as most functions are gone when they are copied into all their callers)
    d->opt.slots.init(scratch, 256);
    for (u32 i = 1; i < m->functions.count; i++) {
        if (d->opt.info[i].skip) continue;
        pack_function(&d->opt, i);
        opt_join(&d->opt, m->functions.data[i], function_view(m, m->functions.data[i]));
        if (!d->opt.info[i].has_pads) opt_tail(&d->opt, m->functions.data[i], function_view(m, m->functions.data[i]));
    }
    temp_end(temp);
}

}  // namespace uc::be
