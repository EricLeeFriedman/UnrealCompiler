// The optimizer's driver: which functions, in which order, and what is left of the module after.
#include "backend/opt_body.h"
#include <bit>

namespace uc::be {

// ---- bodies ---------------------------------------------------------------------------------------

void body_init(Body* b, Arena* arena, const View& like) {
    *b = {};
    b->insts.init(arena, like.inst_count + like.inst_count / 4 + 16);
    b->extra.init(arena, like.inst_count + 16);
    b->blocks.init(arena, like.block_count + 8);
    if (like.locs) b->locs.init(arena, like.inst_count + 16);
    b->arg_count = like.arg_count;
}

View body_view(const Body* b, const Opt*) {
    return View{b->insts.data, b->extra.data, b->blocks.data, b->locs.arena ? b->locs.data : nullptr, b->insts.count, b->blocks.count, b->arg_count};
}

u32 body_copy(Opt* o, Body* b, const View& from, u32 i, u32 loc) {
    Inst inst = from.insts[i];
    u32 count = 0;
    if (u32* field = inst_extra_field(o->m, from.extra, &inst, &count)) {
        u32 at = *field;
        *field = b->extra.count;
        b->extra.append(from.extra + at, count);
    }
    return body_put(b, inst, loc);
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
        o->block_slots.clear();
        inst_successor_slots(const_cast<u32*>(v.extra), const_cast<Inst*>(&block_end(v, block)), &o->block_slots);
        stack[depth++] = Visit{block, successors.count + o->block_slots.count, successors.count};
        for (u32* slot : o->block_slots) successors.push(*slot);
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

void read_graph(Opt* o, const View& v, Graph* g) {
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
        o->block_slots.clear();
        inst_successor_slots(const_cast<u32*>(v.extra), const_cast<Inst*>(&block_end(v, g->order.data[b])), &o->block_slots);
        for (u32* slot : o->block_slots) {
            u32 s = g->place[*slot];
            succs.push(s);
            g->first_pred[s + 2]++;
        }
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
u8 intrinsic_flags(Str name) {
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
        "frexp.", "x86.sse.cvt", "x86.sse2.cvt", "x86.sse41.round", "assume", "donothing", "dbg.", "debugtrap", "prefetch", "x86.sse2.pause",
        "canonicalize.", "x86.rdtsc", "pseudoprobe", "sideeffect"};
    static constexpr const char* counts[] = {"ctpop.", "ctlz.", "cttz."};
    for (const char* p : counts) {
        if (starts(name, p)) return SYM_INTRINSIC | SYM_NOUNWIND | SYM_NOMEM | SYM_PURE | SYM_COUNTS;
    }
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
};

View function_view(const Module* m, const Function& f) {
    return View{m->insts.data + f.first_inst, m->extra.data + f.first_extra, m->blocks.data + f.first_block,
                m->inst_locs.count ? m->inst_locs.data + f.first_inst : nullptr, f.inst_count, f.block_count, f.arg_count};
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

// Calls visit(symbol) for what the module's variables and aliases name.
template <class Visit>
void visit_data(const Module* m, Visit visit) {
    for (const Reloc& r : m->relocs) {
        if (!(r.symbol & RELOC_RARE)) {
            visit(r.symbol);
            continue;
        }
        const ConstAddr& a = m->rare_relocs.data[r.symbol & ~RELOC_RARE].addr;
        if (a.symbol) visit(a.symbol);
        if (a.minus) visit(a.minus);
    }
    for (u32 s = 1; s < m->symbols.count; s++) {
        if (m->symbols.data[s].kind == SYM_ALIAS) visit_symbols(m, op_const(m->symbols.data[s].body), visit);
    }
}

void find_symbols(Driver* d) {
    Module* m = d->opt.m;
    u32 n = m->symbols.count;
    d->opt.sym_count = n;
    d->opt.sym = push_array_zero<u8>(d->keep, n);
    d->block_taken = push_array_zero<u8>(d->keep, n);
    d->uses = push_array_zero<u32>(d->keep, n);
    d->called_only = push_array<u8>(d->keep, n);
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

// What of a function decides whether it is rewritten and whether it may be copied, and what it calls.
void look_at(Driver* d, u32 index, Array<u32>* callees) {
    Opt* o = &d->opt;
    Module* m = o->m;
    const Function& f = m->functions.data[index];
    const Symbol& s = m->symbols.data[f.symbol];
    FnInfo* info = &o->info[index];
    u32 attrs = s.attrs ? m->fn_attrs.data[s.attrs].flags : 0;
    bool skip = (attrs & (FA_OPTNONE | FA_NAKED)) != 0 || d->block_taken[f.symbol];
    bool inlinable = !(attrs & (FA_NOINLINE | FA_OPTNONE | FA_NAKED | FA_RETURNS_TWICE)) && body_is_known(s) && !(m->types.data[s.type].flags & TYF_VARARG) &&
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
        o->slots.clear();
        inst_operand_slots(m, const_cast<u32*>(extra), const_cast<Inst*>(&inst), &o->slots);
        const CallWords* call = is_call(inst) ? call_words(extra, inst) : nullptr;
        for (Operand* slot : o->slots) {
            if (op_kind(*slot) == OPK_VALUE || op_kind(*slot) == OPK_IMM) continue;
            visit_symbols(m, *slot, [&](u32 symbol) {
                d->uses[symbol]++;
                if (!call || slot != &call->callee) d->called_only[symbol] = 0;
            });
        }
        if (!call) continue;
        if (inst.sub == TAIL_MUSTTAIL) inlinable = false;
        if (call->fn_attrs && (m->fn_attrs.data[call->fn_attrs].flags & FA_RETURNS_TWICE)) skip = true;
        // (Text of the machine's may name labels, or registers a larger function needs.)
        if (op_kind(call->callee) == OPK_CONST && !(attrs & FA_ALWAYSINLINE) && has_assembly(m, call->callee)) inlinable = false;
        if (op_kind(call->callee) != OPK_GLOBAL) continue;
        u32 callee = op_payload(call->callee);
        const Symbol& to = m->symbols.data[callee];
        if (to.kind != SYM_FUNCTION) continue;
        if (to.body && (to.flags & SF_DEFINED)) {
            callees->push(to.body);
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
            for (;;) {
                u32 member = pending[--pending_count];
                waiting[member] = 0;
                o->info[member].group = groups;
                d->order.push(member);
                if (member == fn) break;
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
                const u8 flags = callee_flags(o, call);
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
            o->block_slots.clear();
            inst_successor_slots(const_cast<u32*>(extra), end, &o->block_slots);
            for (const u32* slot : o->block_slots) found |= (returns >> *slot & 1) != 0;
            if (!found) continue;
            returns |= u64{1} << b;
            changed = true;
        }
    }
    return static_cast<u32>(std::popcount(returns)) == f.block_count;
}

// After a function's last pass: what its callers may know of it.
void learn(Driver* d, u32 index) {
    Opt* o = &d->opt;
    Module* m = o->m;
    const Function& f = m->functions.data[index];
    const u32* extra = function_extra(m, &f);
    FnInfo* info = &o->info[index];
    bool unwinds = false, edge_out = false;
    u32 size = 0;
    u64 slots = 0;
    for (u32 i = f.arg_count; i < f.inst_count; i++) {
        const Inst& inst = m->insts.data[f.first_inst + i];
        switch (inst.op) {
            case OP_ALLOCA: {
                u64 bytes = 0;
                if (fixed_alloca(o, inst, &bytes)) slots += bytes;
                break;
            }
            case OP_BR: case OP_RET: case OP_UNREACHABLE: case OP_BITCAST: case OP_PTRTOINT: case OP_INTTOPTR: case OP_PHI: break;
            case OP_PTRADD: size += op_kind(inst.b) != OPK_IMM; break;
            case OP_CALL: case OP_INVOKE: {
                const CallWords* call = call_words(extra, inst);
                u8 known = callee_flags(o, call);
                size += known & SYM_INTRINSIC ? 1 : 3 + call->arg_count;
                if (!call_unwinds(o, call)) break;
                if (inst.op == OP_CALL) unwinds = true;
                if (inst.op == OP_CALL && call->funclet) info->pad_calls = 1;
                break;
            }
            case OP_CATCHSWITCH:
                info->has_pads = 1;
                size += 4;
                if (extra[inst.a + 1] == NO_BLOCK) edge_out = true;
                else info->inner_unwind = 1;
                break;
            case OP_CLEANUPPAD: info->has_pads = 1; size += 4; break;
            case OP_CLEANUPRET:
                if (inst.b == NO_BLOCK) edge_out = true;
                else info->inner_unwind = 1;
                break;
            default: size++; break;
        }
    }
    info->size = size;
    info->straight = f.block_count == 1;
    info->slots = slots < 0xFFFFFFFF ? static_cast<u32>(slots) : 0xFFFFFFFF;
    const Symbol& s = m->symbols.data[f.symbol];
    if (!unwinds && !edge_out && opt_on(o, OPT_UNWIND) && body_is_known(s)) o->sym[f.symbol] |= SYM_NOUNWIND;
    if (opt_on(o, OPT_FORWARD) && body_is_known(s) && only_reads(o, f)) o->sym[f.symbol] |= SYM_READS;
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
}

constexpr u32 MOST_THREADED = 3;  // times that ways through a function are sought, as one found may show another

void optimize_function(Driver* d, u32 index) {
    Opt* o = &d->opt;
    Module* m = o->m;
    Function* f = &m->functions.data[index];
    if (!o->info[index].skip) {
        Temp temp = temp_begin(o->scratch);
        o->function = index;
        o->slots.init(o->scratch, 64);
        o->block_slots.init(o->scratch, 64);
        o->followed.init(o->scratch, f->debug_var_count + 1);
        o->followed.push(f->coro_frame);
        const DebugVar* vars = m->debug_vars.data + f->first_debug_var;
        for (u32 i = 0; i < f->debug_var_count; i++) o->followed.push(vars[i].slot & DEBUG_VAR_IN_CORO ? 0 : op_value(vars[i].slot + 1));
        View v = function_view(m, *f);
        Body bodies[6] = {}, unrolled[3] = {};
        if (opt_inline(o, v, &bodies[0], &f->personality)) v = body_view(&bodies[0], o);
        // (Three deep, as when matrices are multiplied.)
        for (u32 deep = 0; deep < 3 && opt_unroll(o, v, &unrolled[deep]); deep++) v = body_view(&unrolled[deep], o);
        if (opt_turn(o, v, &bodies[3])) v = body_view(&bodies[3], o);
        if (opt_rebuild(o, v, &bodies[1])) {
            opt_clean(o, body_view(&bodies[1], o), &bodies[5]);
            bodies[1] = {};
            opt_rebuild(o, body_view(&bodies[5], o), &bodies[1]);
        }
        opt_jumps(o, &bodies[1]);
        bool chose = opt_clean(o, body_view(&bodies[1], o), &bodies[2]);
        for (u32 round = 0; round < MOST_THREADED; round++) {
            Body threaded = {}, cleaned = {}, rebuilt = {};
            const bool found = opt_thread(o, body_view(&bodies[2], o), &threaded);
            if (!found && !chose) break;
            if (opt_rebuild(o, body_view(found ? &threaded : &bodies[2], o), &rebuilt)) {
                opt_clean(o, body_view(&rebuilt, o), &cleaned);
                rebuilt = {};
                opt_rebuild(o, body_view(&cleaned, o), &rebuilt);
            }
            opt_jumps(o, &rebuilt);
            chose = opt_clean(o, body_view(&rebuilt, o), &bodies[2]);
        }
        Body wide = {}, addressed = {}, compared = {};
        Body* last = opt_widen(o, &bodies[2], &wide) ? &wide : &bodies[2];
        if (opt_hoist(o, body_view(last, o), &bodies[4])) last = &bodies[4];
        if (opt_address(o, last, &addressed)) last = &addressed;
        if (opt_compare(o, last, &compared)) last = &compared;
        store_body(o, f, last);
        f->coro_frame = o->followed.data[0];
        u32 first_var = m->debug_vars.count;
        for (u32 i = 0; i < f->debug_var_count; i++) {
            DebugVar var = m->debug_vars.data[f->first_debug_var + i];
            Operand slot = o->followed.data[i + 1];
            if (!(var.slot & DEBUG_VAR_IN_CORO)) {
                bool there = is_value(slot) && m->insts.data[f->first_inst + op_payload(slot) - 1].op == OP_ALLOCA;
                var.slot = there ? op_payload(slot) - 1 : DEBUG_VAR_NO_SLOT;
            }
            m->debug_vars.push(var);
        }
        f->first_debug_var = first_var;
        temp_end(temp);
        // (These were in what was just given back.)
        o->slots.init(o->scratch);
        o->block_slots.init(o->scratch);
    }
    learn(d, index);
}

bool may_drop(const Symbol& s) {
    return s.dll != DLL_EXPORT && (s.linkage == L_PRIVATE || s.linkage == L_INTERNAL || s.linkage == L_LINKONCE || s.linkage == L_LINKONCE_ODR);
}

// Functions nothing refers to any more become declarations, which are not in the object.
void drop_functions(Driver* d) {
    Opt* o = &d->opt;
    Module* m = o->m;
    u32 n = m->functions.count;
    u8* live = push_array_zero<u8>(d->keep, m->symbols.count);
    u32* comdat_members = push_array_zero<u32>(d->keep, m->comdats.count + 1);
    Array<u32> work = {};
    work.init(d->keep, n);
    auto refer = [&](u32 s) {
        if (live[s]) return;
        live[s] = 1;
        if (m->symbols.data[s].kind == SYM_FUNCTION && m->symbols.data[s].body && (m->symbols.data[s].flags & SF_DEFINED)) work.push(m->symbols.data[s].body);
    };
    for (u32 s = 1; s < m->symbols.count; s++) {
        if (m->symbols.data[s].comdat) comdat_members[m->symbols.data[s].comdat]++;
    }
    visit_data(m, refer);
    for (u32 i = 1; i < n; i++) {
        const Function& f = m->functions.data[i];
        const Symbol& s = m->symbols.data[f.symbol];
        // (One in a COMDAT with something else stays with it.)
        if (s.linkage == L_AVAILABLE_EXTERNALLY) continue;
        if (!may_drop(s) || (s.comdat && comdat_members[s.comdat] > 1)) refer(f.symbol);
    }
    while (work.count) {
        const Function& f = m->functions.data[work.pop()];
        if (m->symbols.data[f.symbol].linkage == L_AVAILABLE_EXTERNALLY) continue;
        u32* extra = function_extra(m, &f);
        if (f.personality) visit_symbols(m, f.personality, refer);
        for (u32 i = f.arg_count; i < f.inst_count; i++) {
            o->slots.clear();
            inst_operand_slots(m, extra, &m->insts.data[f.first_inst + i], &o->slots);
            for (Operand* slot : o->slots) {
                if (op_kind(*slot) == OPK_GLOBAL || op_kind(*slot) == OPK_CONST) visit_symbols(m, *slot, refer);
            }
        }
    }
    u32 kept = 1;
    for (u32 i = 1; i < n; i++) {
        Function f = m->functions.data[i];
        Symbol* s = &m->symbols.data[f.symbol];
        if (!live[f.symbol] && (may_drop(*s) || s->linkage == L_AVAILABLE_EXTERNALLY) && opt_may(o, OPT_DROP)) {
            o->stats->functions_dropped++;
            s->flags = static_cast<u8>(s->flags & ~SF_DEFINED);
            s->body = 0;
            s->comdat = 0;
            s->linkage = L_EXTERNAL;
            continue;
        }
        s->body = kept;
        m->functions.data[kept++] = f;
    }
    m->functions.truncate(kept);
}

}  // namespace

bool opt_passes(const char* letters, u32* off) {
    static constexpr char names[] = "ipfrlbudtjhwsac";
    for (; *letters; letters++) {
        const char* at = strchr(names, *letters);
        if (!at) return false;
        *off |= 1u << (at - names);
    }
    return true;
}

void opt_module(Module* m, const OptOptions& options, Arena* scratch, OptStats* stats) {
    *stats = {};
    if (m->functions.count <= 1) return;
    Temp temp = temp_begin(scratch);
    Driver driver = {};
    Driver* d = &driver;
    d->keep = scratch;
    d->opt.m = m;
    d->opt.scratch = scratch;
    d->opt.options = options;
    d->opt.stats = stats;
    d->opt.info = push_array_zero<FnInfo>(scratch, m->functions.count);
    for (u32 i = 1; i < m->functions.count; i++) stats->insts_before += m->functions.data[i].inst_count;
    find_symbols(d);
    d->opt.slots.init(scratch, 256);
    d->opt.block_slots.init(scratch, 64);
    order_functions(d);
    for (u32 index : d->order) optimize_function(d, index);
    for (u32 i = 1; i < m->functions.count; i++) stats->insts_after += m->functions.data[i].inst_count;
    d->opt.slots.init(scratch, 256);
    drop_functions(d);
    temp_end(temp);
}

}  // namespace uc::be
