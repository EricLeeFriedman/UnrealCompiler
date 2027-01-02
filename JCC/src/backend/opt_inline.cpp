// Inlining: a function is written again with the bodies of the functions it calls in place of some calls.
//
// Everything is copied in reverse postorder, so a value is written before what uses it and an operand
// is known when it is copied; only phis and the blocks that branches name are filled in at the end.
// The callee was optimized before (opt.cpp goes callees first), so what is copied is as small as it gets.
#include "backend/opt_body.h"

#include "base/hash_map.h"

#include <algorithm>

namespace uc::be {

namespace {

// Instructions of a callee, less what the call itself would take, up to which it is copied.
constexpr i32 SIZE_PLAIN = 45, SIZE_HINT = 65, SIZE_ONLY_ONCE = 4000, SIZE_COLD = 0;
// For a call in a clean-up. It seldom runs, but an object whose destructor is copied in need not be in memory.
constexpr i32 SIZE_CLEAN_UP = 25;
// What each call but one counts for that the callee makes itself, above its own instructions. A function that mostly calls others takes long
// next to being called, so little is gained, and all of its calls are written again in each caller.
constexpr i32 SIZE_CALL_IN_IT = 12;
// A function that has grown to this many takes in only what must be.
constexpr u32 SIZE_CALLER = 20000;
// Bytes of stack slots that a function takes in. A slot of a callee is there for as long as the caller runs, also when
// the call is never reached: a report of an error with a buffer for its text would make every frame above it that large.
constexpr u32 MOST_SLOTS = 4096;

struct Site {
    u32 callee;       // in Module::functions
    u32 first_slot;   // of its stack slots, in Inliner::hoisted
    u32 first_exit, exit_count;  // in Inliner::exits: the blocks written that go where the call unwinds to
};

// A function that is being copied: the caller, or a callee at one site.
struct Frame {
    View v;
    Operand* map;     // by instruction: what it is in the new function
    u32* first_new;   // by block: the block a branch to it goes to, or OPT_NONE when it is not reached
    u32* last_new;    // and the one its end is in
};

struct BlockPatch { u32 word; u32* block; };  // the word is to be what *block is at the end
struct PhiPatch { u32 inst; u32 frame; u32 from; };

// The lines of a callee at one site: they are those of a function that was inlined there.
struct SiteLines {
    u32 call;                 // the call's line; 0: the callee's code gets that for its own
    u32 site;                 // in Module::debug_sites
    HashMap<u32, u32> locs;   // entries of Module::debug_locs in the callee, to what they are here
    HashMap<u32, u32> sites;  // and of Module::debug_sites
    u32 last, last_new;       // the one looked up last
};

struct Inliner {
    Opt* o;
    Module* m;
    Body* out;
    Array<Frame> frames;
    Array<Site> sites;
    u32* site_of;     // by instruction of the caller: its site plus one
    Array<u32> exits;
    Array<BlockPatch> patches;
    Array<PhiPatch> phis;
    Array<DebugVar> vars;       // of the callees
    Array<Operand> var_slots;   // beside them: what Opt::followed gets
};

u32 cur_block(const Inliner* n) { return n->out->blocks.count - 1; }
void put_br(Inliner* n, u32* to, u32 loc) {
    u32 at = body_put(n->out, make_inst(OP_BR, T_VOID, 0, 0), loc);
    n->patches.push(BlockPatch{at * 4 + 2, to});
    body_close(n->out);
}

constexpr u32 LOOKED_AT = 4;  // times the size up to which a function is copied, that one may have to be gone through for a call

// The size a function would have where it is copied: arguments that are constants decide branches in it and make
// numbers, and what an argument points to may be a stack slot of the caller's, which then is a value.
u32 size_here(Opt* o, const View& v, const Inst& inst, const Function& f) {
    Module* m = o->m;
    const CallArg* args = call_args(v.extra, inst);
    enum : u8 { ANY, NUMBER, SLOT, NOT_NULL };  // SLOT: an address in the slot argument `number` points to
    struct Value { u8 kind; i64 number; };
    Temp temp = temp_begin(o->scratch);
    Value* values = push_array_zero<Value>(o->scratch, f.inst_count);
    bool* reached = push_array_zero<bool>(o->scratch, f.block_count);
    u32* saved = push_array_zero<u32>(o->scratch, u64{f.arg_count} + 1);  // by argument: loads and stores through it
    // (What these two grow into here is given back with the rest, so they are as before when it is.)
    const Array<Operand*> slots = o->slots;
    const Array<u32*> block_slots = o->block_slots;
    bool any = false;
    for (u32 k = 0; k < f.arg_count; k++) {
        const Operand a = args[k].value;
        Operand base = a;
        i64 at = 0;
        if (args[k].type == T_PTR) address_of(m, v.insts, a, &base, &at);
        if (int_value(m, a, args[k].type, &values[k].number)) values[k].kind = NUMBER;
        else if (is_value(base) && v.insts[op_payload(base) - 1].op == OP_ALLOCA) values[k] = Value{SLOT, k};
        else if (op_kind(a) == OPK_GLOBAL) values[k].kind = NOT_NULL;
        any |= values[k].kind != ANY;
    }
    u32 size = 0;
    if (!any) {
        temp_end(temp);
        return ~0u;
    }
    const Inst* insts = m->insts.data + f.first_inst;
    const Block* blocks = m->blocks.data + f.first_block;
    const u32* extra = function_extra(m, &f);
    constexpr u32 LOST = 1u << 31;  // the address of the slot goes elsewhere
    auto of = [&](Operand x, TypeId t) {
        Value y = {};
        if (is_value(x)) return values[op_payload(x) - 1];
        if (int_value(m, x, t, &y.number)) y.kind = NUMBER;
        return y;
    };
    auto cut = [&](i64 number, TypeId t) {
        const u32 bits = m->types.data[t].kind == TY_INT ? static_cast<u32>(m->types.data[t].count) : 64;
        return Value{NUMBER, static_cast<i64>(static_cast<u64>(number) << (64 - bits)) >> (64 - bits)};
    };
    reached[0] = true;
    // (Only a loop goes back, to a block that was reached before.)
    for (u32 b = 0; b < f.block_count; b++) {
        if (!reached[b]) continue;
        for (u32 i = blocks[b].first_inst; i < blocks[b].first_inst + blocks[b].inst_count; i++) {
            const Inst& x = insts[i];
            if (x.op == OP_CONDBR || x.op == OP_SWITCH) {
                const Value on = of(x.a, x.op == OP_CONDBR ? T_I1 : x.type);
                if (on.kind == NUMBER) {
                    u32 to = on.number ? x.b : x.type;
                    if (x.op == OP_SWITCH) {
                        const u32* w = extra + x.b;
                        to = w[0];
                        for (u32 k = 0; k < w[1]; k++) {
                            i64 which = 0;
                            if (int_value(m, w[2 + 2 * k], x.type, &which) && which == on.number) to = w[3 + 2 * k];
                        }
                    }
                    reached[to] = true;
                    continue;
                }
            }
            if (op_is_terminator(x.op)) {
                Inst end = x;
                each_successor(extra, &end, [&](const u32* slot) { reached[*slot] = true; });
            }
            if (x.op == OP_ICMP) {
                const Value p = of(x.a, x.type), q = of(x.b, x.type);
                if (p.kind == NUMBER && q.kind == NUMBER) values[i] = Value{NUMBER, compare_ints(x.sub, p.number, q.number) ? -1 : 0};
                else if ((p.kind == SLOT || p.kind == NOT_NULL) && q.kind == NUMBER && q.number == 0 && (x.sub == P_EQ || x.sub == P_NE)) values[i] = Value{NUMBER, x.sub == P_NE ? -1 : 0};
                else size++;
                continue;
            }
            if ((x.op >= OP_ADD && x.op <= OP_XOR) || x.op == OP_TRUNC || x.op == OP_ZEXT || x.op == OP_SEXT) {
                const bool one = x.op >= OP_TRUNC;
                const Value p = of(x.a, one ? static_cast<TypeId>(x.b) : x.type), q = one ? Value{NUMBER, 0} : of(x.b, x.type);
                const u32 bits = m->types.data[one ? x.b : x.type].kind == TY_INT ? static_cast<u32>(m->types.data[one ? x.b : x.type].count) : 0;
                if (p.kind == NUMBER && q.kind == NUMBER && bits && bits <= 64) {
                    const u64 n = static_cast<u64>(p.number), k = static_cast<u64>(q.number);
                    switch (x.op) {
                        case OP_ADD: values[i] = cut(static_cast<i64>(n + k), x.type); break;
                        case OP_SUB: values[i] = cut(static_cast<i64>(n - k), x.type); break;
                        case OP_AND: values[i] = cut(static_cast<i64>(n & k), x.type); break;
                        case OP_OR: values[i] = cut(static_cast<i64>(n | k), x.type); break;
                        case OP_XOR: values[i] = cut(static_cast<i64>(n ^ k), x.type); break;
                        case OP_SHL: if (k < bits) values[i] = cut(static_cast<i64>(n << k), x.type); break;
                        case OP_TRUNC: case OP_SEXT: if (m->types.data[x.type].count <= 64) values[i] = cut(p.number, x.type); break;
                        case OP_ZEXT: if (m->types.data[x.type].count <= 64) values[i] = cut(static_cast<i64>(n << (64 - bits) >> (64 - bits)), x.type); break;
                        default: break;
                    }
                    if (values[i].kind == NUMBER) continue;
                }
            }
            if (is_slot_mark(x)) continue;
            size += inst_size(o, extra, x);
            if (x.op == OP_LOAD || x.op == OP_STORE) {
                if (const Value to = of(x.op == OP_LOAD ? x.a : x.b, T_PTR); to.kind == SLOT) saved[to.number]++;
                if (x.op == OP_LOAD) continue;
                if (const Value stored = of(x.a, x.type); stored.kind == SLOT) saved[stored.number] |= LOST;
                continue;
            }
            if (x.op == OP_PTRADD) {
                if (const Value to = of(x.a, T_PTR); to.kind == SLOT && op_kind(x.b) == OPK_IMM) {
                    values[i] = to;
                    continue;
                }
            }
            Inst any_inst = x;
            each_operand(extra, &any_inst, [&](const Operand* slot) {
                if (is_value(*slot) && values[op_payload(*slot) - 1].kind == SLOT) saved[values[op_payload(*slot) - 1].number] |= LOST;
            });
        }
    }
    for (u32 k = 0; k < f.arg_count; k++) {
        if (values[k].kind == SLOT && !(saved[k] & LOST)) size -= saved[k];
    }
    o->slots = slots;
    o->block_slots = block_slots;
    temp_end(temp);
    return size;
}

// Whether a call is made in a clean-up and to what is `noexcept`. What a clean-up throws ends the program (the C++ runtime sees to it),
// so its body needs no pads there.
bool ends_anyway(const Opt* o, const View& v, const Inst& inst, u32 callee) {
    const Operand funclet = call_words(v.extra, inst)->funclet;
    return inst.op == OP_CALL && is_value(funclet) && v.insts[op_payload(funclet) - 1].op == OP_CLEANUPPAD && o->info[callee].only_ends;
}

// Whether an address is in a slot of the function.
// (In code that is never reached an address may be made of itself.)
bool in_own_slot(const View& v, Operand o) {
    for (u32 steps = 0; is_value(o) && steps < 64; steps++) {
        const Inst& x = v.insts[op_payload(o) - 1];
        if (x.op == OP_ALLOCA) return true;
        if (x.op != OP_PTRADD && x.op != OP_GEP) return false;
        o = x.op == OP_GEP ? v.extra[x.a] : x.a;
    }
    return false;
}

// Whether a call is replaced by the body of what it calls. `cold`: where it is, the program seldom is.
bool wanted(Opt* o, const View& v, const Inst& inst, bool cold, u32 caller_size, u32 taken_in, u32* callee) {
    Module* m = o->m;
    const CallWords* call = call_words(v.extra, inst);
    if (op_kind(call->callee) != OPK_GLOBAL || inst.sub == TAIL_MUSTTAIL || call->cconv != 0) return false;
    const Symbol& s = m->symbols.data[op_payload(call->callee)];
    if (s.kind != SYM_FUNCTION || !s.body || !(s.flags & SF_DEFINED)) return false;
    if (call->fn_type && call->fn_type != s.type) return false;
    if (call->fn_attrs && (m->fn_attrs.data[call->fn_attrs].flags & FA_NOINLINE)) return false;
    const FnInfo& to = o->info[s.body];
    const Function& body = m->functions.data[s.body];
    if (!to.inlinable || (to.group == o->info[o->function].group && !to.done) || body.arg_count > call->arg_count) return false;
    // (What a body leaves alone of `...` is not needed: one that asks for it is not inlinable.)
    if (body.arg_count < call->arg_count && !(m->types.data[s.type].flags & TYF_VARARG)) return false;
    // (C lets a function be called as another type than its own.)
    const TypeId* types = m->type_members.data + m->types.data[s.type].elem;
    const CallArg* args = call_args(v.extra, inst);
    if (types[0] != inst.type) return false;
    for (u32 k = 0; k < body.arg_count; k++) if (types[k + 1] != args[k].type) return false;
    const Function& self = m->functions.data[o->function];
    if (self.coro_frame && to.has_pads) return false;
    if (body.personality && self.personality && body.personality != self.personality) return false;
    u32 theirs = s.attrs ? m->fn_attrs.data[s.attrs].flags : 0, own_attrs = m->symbols.data[self.symbol].attrs;
    u32 ours = own_attrs ? m->fn_attrs.data[own_attrs].flags : 0;
    if ((theirs & (FA_AVX | FA_F16C)) & ~ours) return false;
    if (to.has_pads && call->funclet && inst.op == OP_CALL && !ends_anyway(o, v, inst, s.body)) return false;       // (where would its own unwind to?)
    if (inst.op == OP_INVOKE && to.pad_calls && to.inner_unwind) return false;
    *callee = s.body;
    if (to.always) return true;
    if (to.slots && (to.slots > MOST_SLOTS || taken_in + to.slots > MOST_SLOTS)) return false;
    const i32 call_size = 6 + static_cast<i32>(call->arg_count);
    i32 size = static_cast<i32>(to.size) - call_size;
    i32 most = cold ? SIZE_COLD : to.only_once ? SIZE_ONLY_ONCE : to.hint ? SIZE_HINT : SIZE_PLAIN;
    if (to.straight) most += most / 2;
    if (to.of_vectors) most += to.of_vectors * most / 2;
    if (is_value(call->funclet) && v.insts[op_payload(call->funclet) - 1].op == OP_CLEANUPPAD) most = call->arg_count && in_own_slot(v, args[0].value) ? SIZE_CLEAN_UP : SIZE_COLD;
    if (caller_size > SIZE_CALLER) most = SIZE_COLD;
    if (size > most && most && size <= most * static_cast<i32>(LOOKED_AT) && call->arg_count) {
        const u32 here = size_here(o, v, inst, body);
        if (here != ~0u) size = static_cast<i32>(here) - call_size;
    }
    if (to.calls > 1 && most && !to.only_once) size += SIZE_CALL_IN_IT * static_cast<i32>(to.calls - 1);
    return size <= most;
}

// The notes of the function being copied that are before instruction `i`, from `next` on. `first_var`: where its variables are.
void take_notes(Inliner* n, u32 frame, Slice<const DebugNote> notes, u32* next, u32 i, u32 first_var) {
    for (; *next < notes.count && notes[*next].at == i; ++*next) {
        DebugNote note = notes[*next];
        note.at = n->out->insts.count;
        note.var += first_var;
        if (is_value(note.value)) note.value = n->frames.data[frame].map[op_payload(note.value) - 1];
        n->out->notes.push(note);
    }
}
// The first of them in a block.
u32 first_note(Slice<const DebugNote> notes, const Block& block) {
    return static_cast<u32>(std::lower_bound(notes.begin(), notes.end(), block.first_inst, [](const DebugNote& x, u32 i) { return x.at < i; }) - notes.begin());
}

// Copies instruction `i` of a frame. Its phis' pairs and the blocks it names wait for the end.
// `ends`: an exception is not to be handled, as ends_anyway says.
u32 copy(Inliner* n, u32 frame, u32 i, u32 loc, bool ends) {
    Opt* o = n->o;
    Body* out = n->out;
    const Frame& f = n->frames.data[frame];
    const Inst& old = f.v.insts[i];
    if (old.op == OP_PHI) {
        u32 at = body_put(out, make_inst(OP_PHI, old.type, 0, 0), loc);
        n->phis.push(PhiPatch{at, frame, i});
        return at;
    }
    u32 at = body_copy(o, out, f.v, i, loc);
    Inst* inst = &out->insts.data[at];
    each_operand(out->extra.data, inst, [&](Operand* slot) {
        if (is_value(*slot)) *slot = f.map[op_payload(*slot) - 1];
    });
    if (ends && inst->op == OP_INVOKE) {
        CallWords* call = reinterpret_cast<CallWords*>(out->extra.data + inst->a);
        inst->op = OP_CALL;
        FnAttr attrs = n->m->fn_attrs.data[call->fn_attrs];
        attrs.flags |= FA_NOUNWIND;
        call->fn_attrs = n->m->fn_attrs.push(attrs);
        put_br(n, &f.first_new[call->normal], loc);
    } else if (op_is_terminator(inst->op)) {
        each_successor(out->extra.data, inst, [&](u32* slot) { n->patches.push(BlockPatch{word_of(out, slot), &f.first_new[*slot]}); });
        body_close(out);
    }
    return at;
}

u32 push_frame(Inliner* n, const View& v) {
    Arena* scratch = n->o->scratch;
    Frame f = {};
    f.v = v;
    f.map = push_array_zero<Operand>(scratch, v.inst_count);
    f.first_new = push_array<u32>(scratch, v.block_count);
    f.last_new = push_array<u32>(scratch, v.block_count);
    memset(f.first_new, 0xFF, u64{v.block_count} * 4);
    memset(f.last_new, 0xFF, u64{v.block_count} * 4);
    return n->frames.push(f);
}

u32 line_here(Module* m, SiteLines* lines, u32 loc);

u32 site_here(Module* m, SiteLines* lines, u32 site) {
    if (!site) return lines->site;
    if (const u32* known = lines->sites.find(site)) return *known;
    DebugSite made = m->debug_sites.data[site];
    made.loc = line_here(m, lines, made.loc);
    return *lines->sites.put(site, m->debug_sites.push(made));
}

u32 line_here(Module* m, SiteLines* lines, u32 loc) {
    if (!lines->site) return lines->call;
    if (!loc) return 0;
    if (loc == lines->last) return lines->last_new;
    const u32* known = lines->locs.find(loc);
    u32 here = known ? *known : 0;
    if (!known) {
        DebugLoc made = m->debug_locs.data[loc];
        made.site = site_here(m, lines, made.site);
        here = *lines->locs.put(loc, m->debug_locs.push(made));
    }
    lines->last = loc;
    lines->last_new = here;
    return here;
}

// Marks where the slots of a callee that is copied in are first in use, or no longer. (Not those with marks of their own: the
// slots of what the callee had copied in.)
void mark_slots(Inliner* n, const Site& site, u8 which, u32 loc) {
    const Function& callee = n->m->functions.data[site.callee];
    const Block& entry = n->m->blocks.data[callee.first_block];
    u32 slot = site.first_slot;
    for (u32 k = entry.first_inst; k < entry.first_inst + entry.inst_count; k++) {
        const Inst& inst = n->m->insts.data[callee.first_inst + k];
        if (inst.op != OP_ALLOCA) continue;
        slot++;
        if (inst.sub || inst.a) continue;
        Inst mark = make_inst(OP_STORE, inst.type, op_const(C_UNDEF), op_value(slot));
        mark.sub = which;
        body_put(n->out, mark, loc);
    }
}

// Writes the callee of a site where the call is; what the call returned is `*result`.
void splice(Inliner* n, u32 site_index, const Inst& call_inst, u32 loc, Operand* result) {
    Opt* o = n->o;
    Module* m = n->m;
    Body* out = n->out;
    Site* site = &n->sites.data[site_index];
    const Function& callee = m->functions.data[site->callee];
    const Frame caller = n->frames.data[0];
    const CallWords* call = call_words(caller.v.extra, call_inst);
    const CallArg* args = call_args(caller.v.extra, call_inst);
    const u32* locs = m->inst_locs.count ? m->inst_locs.data + callee.first_inst : nullptr;
    View v = {m->insts.data + callee.first_inst, m->extra.data + callee.first_extra, m->blocks.data + callee.first_block, locs,
              callee.inst_count, callee.block_count, callee.arg_count};
    u32 frame = push_frame(n, v);
    const Frame f = n->frames.data[frame];
    for (u32 k = 0; k < callee.arg_count; k++) f.map[k] = is_value(args[k].value) ? caller.map[op_payload(args[k].value) - 1] : args[k].value;
    SiteLines lines = {};
    lines.call = loc;
    if (loc && callee.subprogram) {
        lines.site = m->debug_sites.push(DebugSite{callee.subprogram, loc});
        lines.locs.init(o->scratch);
        lines.sites.init(o->scratch);
    }
    Operand funclet = is_value(call->funclet) ? caller.map[op_payload(call->funclet) - 1] : call->funclet;
    bool invoke = call_inst.op == OP_INVOKE;
    u32* unwind = invoke ? &caller.first_new[call->unwind] : nullptr;
    site->first_exit = n->exits.count;
    Array<u32> order = {};
    order.init(o->scratch, v.block_count);
    order_blocks(o, v, &order);
    const bool ends = ends_anyway(o, caller.v, call_inst, site->callee);
    if (ends) {
        u32 kept = 0;
        for (u32 b : order) {
            if (v.insts[v.blocks[b].first_inst].op != OP_CLEANUPPAD) order.data[kept++] = b;
        }
        order.count = kept;
    }
    u32 returns = 0;
    for (u32 b : order) returns += block_end(v, b).op == OP_RET;
    // The one return at the very end just goes on into what follows.
    bool falls_out = returns == 1 && block_end(v, order.last()).op == OP_RET;
    u32* after = push_array<u32>(o->scratch, 1);
    struct Return { Operand value; u32 block; };
    Return* returned = push_array<Return>(o->scratch, returns);
    u32 return_count = 0, slot = site->first_slot;
    TypeId type = T_VOID;
    const Slice<const DebugNote> notes = {m->debug_notes.data + callee.first_debug_note, lines.site ? callee.debug_note_count : 0};
    const u32 first_var = o->vars.count + n->vars.count;
    mark_slots(n, *site, SLOT_STARTS, loc);
    for (u32 b : order) {
        if (b != 0) body_open(out);
        f.first_new[b] = cur_block(n);
        const Block& block = v.blocks[b];
        u32 note = first_note(notes, block);
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = v.insts[i];
            take_notes(n, frame, notes, &note, i, first_var);
            if (inst.op == OP_ALLOCA) {
                f.map[i] = op_value(++slot);
                continue;
            }
            if (inst.op == OP_RET) {
                type = inst.type;
                Operand value = type != T_VOID && is_value(inst.a) ? f.map[op_payload(inst.a) - 1] : inst.a;
                returned[return_count++] = Return{value, cur_block(n)};
                if (!falls_out) put_br(n, after, loc);
                continue;
            }
            u32 at = copy(n, frame, i, locs ? line_here(m, &lines, locs[i]) : 0, ends);
            f.map[i] = op_value(at + 1);
            Inst* put = &out->insts.data[at];
            u32* x = out->extra.data;
            switch (inst.op) {
                case OP_CALL: case OP_INVOKE: {
                    CallWords* words = reinterpret_cast<CallWords*>(x + put->a);
                    // (The arguments may now be slots of the caller's, which a tail call must not be given.)
                    if (put->sub == TAIL_TAIL) put->sub = TAIL_NONE;
                    if (funclet && !words->funclet && !(callee_flags(o, words) & SYM_INTRINSIC)) words->funclet = funclet;
                    if (inst.op == OP_INVOKE || !invoke || !call_unwinds(o, words)) break;
                    put->op = OP_INVOKE;
                    words->normal = cur_block(n) + 1;
                    n->patches.push(BlockPatch{word_of(out, &words->unwind), unwind});
                    n->exits.push(cur_block(n));
                    body_close(out);
                    body_open(out);
                    break;
                }
                case OP_CLEANUPPAD:
                    if (funclet && put->a == op_const(C_NONE_TOKEN)) put->a = funclet;
                    break;
                case OP_CATCHSWITCH:
                    if (funclet && x[put->a] == op_const(C_NONE_TOKEN)) x[put->a] = funclet;
                    if (invoke && x[put->a + 1] == NO_BLOCK) {
                        n->patches.push(BlockPatch{word_of(out, &x[put->a + 1]), unwind});
                        n->exits.push(cur_block(n));
                    }
                    break;
                case OP_CLEANUPRET:
                    if (invoke && put->b == NO_BLOCK) {
                        n->patches.push(BlockPatch{word_of(out, &put->b), unwind});
                        n->exits.push(cur_block(n));
                    }
                    break;
                default: break;
            }
        }
        f.last_new[b] = cur_block(n);
    }
    site->exit_count = n->exits.count - site->first_exit;
    for (u32 k = 0; k < callee.debug_var_count && lines.site; k++) {
        DebugVar var = m->debug_vars.data[callee.first_debug_var + k];
        var.site = site_here(m, &lines, var.site);
        // (One in the frame of a coroutine is found from there by the coroutine alone.)
        bool there = !(var.slot & DEBUG_VAR_IN_CORO);
        n->var_slots.push(there ? f.map[var.slot] : 0);
        if (!there) var.slot = DEBUG_VAR_NO_SLOT;
        n->vars.push(var);
    }
    if (falls_out) {
        *result = returned[0].value;
        mark_slots(n, *site, SLOT_ENDS, loc);
        return;
    }
    // (With no return, what follows is a block nothing goes to.)
    body_open(out);
    *after = cur_block(n);
    *result = op_const(C_POISON);
    if (return_count == 1) {
        *result = returned[0].value;
    } else if (return_count && type != T_VOID) {
        u32 x = out->extra.count;
        for (u32 k = 0; k < return_count; k++) {
            out->extra.push(returned[k].value);
            out->extra.push(returned[k].block);
        }
        *result = op_value(body_put(out, make_inst(OP_PHI, type, x, return_count), loc) + 1);
    }
    mark_slots(n, *site, SLOT_ENDS, loc);
}

// The pairs of the phis that were copied, now that every value and block has its number.
void fill_phis(Inliner* n) {
    Body* out = n->out;
    for (const PhiPatch& p : n->phis) {
        const Frame& f = n->frames.data[p.frame];
        const Inst& old = f.v.insts[p.from];
        const u32* x = f.v.extra + old.a;
        u32 first = out->extra.count;
        for (u32 e = 0; e < old.b; e++) {
            u32 from = x[2 * e + 1];
            if (f.last_new[from] == OPT_NONE) continue;
            Operand value = is_value(x[2 * e]) ? f.map[op_payload(x[2 * e]) - 1] : x[2 * e];
            u32 last = f.v.blocks[from].first_inst + f.v.blocks[from].inst_count - 1;
            u32 site = p.frame == 0 ? n->site_of[last] : 0;
            if (site && f.v.insts[last].op == OP_INVOKE) {
                // From an invoke that was replaced: to where it unwinds there are now as many ways as calls that may.
                const CallWords* call = call_words(f.v.extra, f.v.insts[last]);
                const Block& target = f.v.blocks[call->unwind];
                if (p.from >= target.first_inst && p.from < target.first_inst + target.inst_count) {
                    const Site& s = n->sites.data[site - 1];
                    for (u32 k = 0; k < s.exit_count; k++) {
                        out->extra.push(value);
                        out->extra.push(n->exits.data[s.first_exit + k]);
                    }
                    continue;
                }
            }
            out->extra.push(value);
            out->extra.push(f.last_new[from]);
        }
        out->insts.data[p.inst].a = first;
        out->insts.data[p.inst].b = (out->extra.count - first) / 2;
    }
}

}  // namespace

bool opt_inline(Opt* o, const View& in, Body* out, Operand* personality) {
    if (!opt_on(o, OPT_INLINE)) return false;
    Module* m = o->m;
    Inliner inliner = {};
    Inliner* n = &inliner;
    n->o = o;
    n->m = m;
    n->out = out;
    Array<u32> order = {};
    order.init(o->scratch, in.block_count);
    order_blocks(o, in, &order);
    // The blocks that something leads to that is not only seldom so.
    bool* often = push_array_zero<bool>(o->scratch, in.block_count);
    often[0] = true;
    u32 size = in.inst_count, slots = 0, taken_in = 0;
    for (u32 b : order) {
        const Block& block = in.blocks[b];
        const Inst& end = block_end(in, b);
        if (often[b]) each_successor(in.extra, &end, [&](const u32* slot) { often[*slot] |= !is_seldom(end, slot); });
        const bool cold = !often[b] || end.op == OP_UNREACHABLE;
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = in.insts[i];
            u32 callee = 0;
            if (!is_call(inst) || !wanted(o, in, inst, cold || call_words(in.extra, inst)->funclet, size, taken_in, &callee) || !opt_may(o, OPT_INLINE)) continue;
            if (!n->site_of) {
                n->site_of = push_array_zero<u32>(o->scratch, in.inst_count);
                n->sites.init(o->scratch, 16);
            }
            const Function& f = m->functions.data[callee];
            n->site_of[i] = n->sites.push(Site{callee, in.arg_count + slots, 0, 0}) + 1;
            const Block& entry = m->blocks.data[f.first_block];
            for (u32 k = entry.first_inst; k < entry.first_inst + entry.inst_count; k++) slots += m->insts.data[f.first_inst + k].op == OP_ALLOCA;
            size += f.inst_count;
            taken_in = taken_in + o->info[callee].slots < taken_in ? 0xFFFFFFFF : taken_in + o->info[callee].slots;
            if (f.personality) *personality = f.personality;
        }
    }
    if (!n->sites.count) return false;
    View like = in;
    for (const Site& site : n->sites) like.noted |= m->functions.data[site.callee].debug_var_count != 0;
    body_init(out, o->scratch, like);
    n->frames.init(o->scratch, n->sites.count + 1);
    n->exits.init(o->scratch, 16);
    n->patches.init(o->scratch, in.block_count * 2 + 16);
    n->phis.init(o->scratch, 16);
    n->vars.init(o->scratch);
    n->var_slots.init(o->scratch);
    push_frame(n, in);
    const Frame caller = n->frames.data[0];
    for (u32 i = 0; i < in.arg_count; i++) caller.map[i] = op_value(body_put(out, in.insts[i], 0) + 1);
    body_open(out);
    // The callees' stack slots, in the order of the sites.
    for (const Site& site : n->sites) {
        const Function& f = m->functions.data[site.callee];
        const Block& entry = m->blocks.data[f.first_block];
        for (u32 k = entry.first_inst; k < entry.first_inst + entry.inst_count; k++) {
            const Inst& inst = m->insts.data[f.first_inst + k];
            if (inst.op != OP_ALLOCA) continue;
            const u32 at = body_put(out, inst, 0);
            if (!inst.a) out->insts.data[at].sub = SLOT_HAS_MARKS;
        }
    }
    for (u32 b : order) {
        if (b != 0) body_open(out);
        caller.first_new[b] = cur_block(n);
        const Block& block = in.blocks[b];
        u32 note = first_note(in.notes, block);
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            u32 loc = in.locs ? in.locs[i] : 0;
            take_notes(n, 0, in.notes, &note, i, 0);
            if (!n->site_of[i]) {
                caller.map[i] = op_value(copy(n, 0, i, loc, false) + 1);
                continue;
            }
            splice(n, n->site_of[i] - 1, in.insts[i], loc, &caller.map[i]);
            if (in.insts[i].op == OP_INVOKE) put_br(n, &caller.first_new[call_words(in.extra, in.insts[i])->normal], loc);
        }
        caller.last_new[b] = cur_block(n);
    }
    fill_phis(n);
    for (const BlockPatch& p : n->patches) *word_at(out, p.word) = *p.block;
    for (Operand& followed : o->followed) {
        if (is_value(followed)) followed = caller.map[op_payload(followed) - 1];
    }
    o->vars.append(n->vars.data, n->vars.count);
    o->followed.append(n->var_slots.data, n->var_slots.count);
    return true;
}

}  // namespace uc::be
