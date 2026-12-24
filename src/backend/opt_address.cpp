// The address of a variable that an index is added to is worked out once, not at each use, and so is that of a variable
// each thread has its own of.
//
// An instruction can name a variable and a constant distance from it itself. With an index there is no such form:
// the address is made by an instruction of its own each time, and in a loop that goes over an array or two those
// are what the processor waits for. A thread's own variable is found through three loads, index or not. So here such an
// address becomes a value: one before the outermost loop that uses it, or, with several uses one after the other and no
// call between them, one before the first of these.
//
// The value is a freeze of the variable, which nothing looks through. So this comes after everything that asks what
// an address is of.
#include "backend/opt_body.h"

#include <algorithm>

namespace uc::be {

namespace {

constexpr u32 MOST_BASES = 256;     // uses in a function that are looked at
constexpr u32 MOST_FOR_LOOP = 8;    // variables whose address is kept for one loop
constexpr u32 MOST_BLOCKS_BACK = 6;

struct BaseUse {
    u32 inst;
    u32 symbol;
    i64 addend;
    u32 before;  // where the address is made: before this instruction, or OPT_NONE for where it is used
};

// The variable and distance an address is made of from, if that is constant.
bool known_place(const Module* m, Operand base, u32* symbol, i64* addend, bool* thread) {
    *addend = 0;
    if (op_kind(base) == OPK_GLOBAL) {
        *symbol = op_payload(base);
    } else {
        if (op_kind(base) != OPK_CONST || m->consts.data[op_payload(base)].kind != CK_ADDR) return false;
        const ConstAddr& a = m->addrs.data[m->consts.data[op_payload(base)].bits];
        if (!a.symbol || a.minus || a.block) return false;
        *symbol = a.symbol;
        *addend = a.addend;
    }
    const Symbol& s = m->symbols.data[*symbol];
    *thread = s.tls != TLS_NONE;
    return s.kind == SYM_VARIABLE;
}

// The operand of an instruction that can be the address of a variable we look for, or null.
Operand* base_of(Body* b, u32 i) {
    Inst* inst = &b->insts.data[i];
    switch (inst->op) {
        case OP_GEP: return &b->extra.data[inst->a];
        case OP_PTRADD: case OP_LOAD: return &inst->a;
        case OP_STORE: return &inst->b;
        case OP_CALL: return call_words(b->extra.data, *inst)->arg_count == 1 ? &reinterpret_cast<CallArg*>(b->extra.data + inst->a + CALL_WORDS)->value : nullptr;
        default: return nullptr;
    }
}

// Whether an instruction is the intrinsic that only names a variable of the thread.
bool names_thread_variable(const Opt* o, const View& in, u32 i) {
    if (in.insts[i].op != OP_CALL) return false;
    const CallWords* call = call_words(in.extra, in.insts[i]);
    return (callee_flags(o, call) & SYM_INTRINSIC) && o->m->symbols.data[op_payload(call->callee)].intrinsic == I_THREAD_VARIABLE;
}

// By place: the header of the outermost loop it is in, or OPT_NONE.
u32* outermost_loops(Opt* o, const Graph& g) {
    u32* loop = push_array<u32>(o->scratch, g.n);
    memset(loop, 0xFF, u64{g.n} * 4);
    Array<u32> work = {};
    work.init(o->scratch, 32);
    for (u32 header = 1; header < g.n; header++) {
        if (loop[header] != OPT_NONE) continue;
        auto enter = [&](u32 b) {
            if (loop[b] == header) return;
            loop[b] = header;
            work.push(b);
        };
        for (u32 k = g.first_pred[header]; k < g.first_pred[header + 1]; k++) {
            if (!dominates(&g, header, g.preds[k])) continue;
            loop[header] = header;
            enter(g.preds[k]);
        }
        while (work.count) {
            const u32 b = work.pop();
            for (u32 k = g.first_pred[b]; k < g.first_pred[b + 1]; k++) enter(g.preds[k]);
        }
    }
    return loop;
}

}  // namespace

bool opt_address(Opt* o, Body* b, Body* out) {
    if (!opt_on(o, OPT_ADDRESS)) return false;
    Module* m = o->m;
    const View in = body_view(b, o);
    Array<BaseUse> found = {};
    found.init(o->scratch, 16);
    bool named = false;
    u8* indexed = push_array_zero<u8>(o->scratch, in.inst_count);  // by instruction: whether an index is added to it
    for (u32 i = in.arg_count; i < in.inst_count; i++) {
        const Inst& inst = in.insts[i];
        i64 by = 0;
        const Operand to = inst.op == OP_GEP ? in.extra[inst.a] : inst.op == OP_PTRADD && !int_value(m, inst.b, inst.type, &by) ? inst.a : 0;
        if (is_value(to)) indexed[op_payload(to) - 1] = 1;
    }
    for (u32 i = in.arg_count; i < in.inst_count && found.count < MOST_BASES; i++) {
        const Inst& inst = in.insts[i];
        const Operand* base = base_of(b, i);
        if (!base || is_value(*base)) continue;
        BaseUse use = {};
        use.inst = i;
        use.before = OPT_NONE;
        i64 by = 0;
        bool thread = false;
        if (!known_place(m, *base, &use.symbol, &use.addend, &thread)) continue;
        if (thread) {
            const bool names = names_thread_variable(o, in, i);
            if (inst.op == OP_CALL && !names) continue;
            named |= names;
        } else {
            // (A constant distance is part of the instruction, but not where an index is added to it: "Table[2][i]".)
            if ((inst.op != OP_PTRADD && inst.op != OP_GEP) || (inst.op == OP_PTRADD && !indexed[i] && int_value(m, inst.b, inst.type, &by))) continue;
        }
        found.push(use);
    }
    if (!found.count) return false;
    const u32 count = found.count;
    BaseUse* uses = found.data;

    // A variable of the thread that is named for one load or store is named there.
    u8* gone = push_array_zero<u8>(o->scratch, in.inst_count);
    bool any_gone = false;
    if (named) {
        u32* used = push_array_zero<u32>(o->scratch, in.inst_count);  // how often, and by which address operand
        u32* by = push_array_zero<u32>(o->scratch, in.inst_count);
        for (u32 i = in.arg_count; i < in.inst_count; i++) {
            o->slots.clear();
            inst_operand_slots(m, b->extra.data, &b->insts.data[i], &o->slots);
            for (const Operand* slot : o->slots) {
                if (is_value(*slot)) used[op_payload(*slot) - 1]++;
            }
            const u8 op = in.insts[i].op;
            const Operand address = op == OP_LOAD ? in.insts[i].a : op == OP_STORE ? in.insts[i].b : 0;
            if (is_value(address)) by[op_payload(address) - 1] = i;
        }
        for (u32 u = 0; u < count; u++) {
            const u32 i = uses[u].inst;
            if (in.insts[i].op != OP_CALL || used[i] != 1 || !by[i]) continue;
            Operand* slot = base_of(b, by[i]);
            *slot = *base_of(b, i);
            uses[u].inst = by[i];
            gone[i] = 1;
            any_gone = true;
        }
        std::sort(uses, uses + count, [](const BaseUse& x, const BaseUse& y) { return x.inst < y.inst; });
    }

    Graph g = {};
    read_graph(o, in, &g);
    const u32* loop_of = outermost_loops(o, g);
    u32* kept = push_array_zero<u32>(o->scratch, g.n);  // by the header of a loop: how many are made before it
    u32* calls = push_array<u32>(o->scratch, u64{in.inst_count} + 1);  // by instruction: how many calls come before it
    calls[0] = 0;
    for (u32 i = 0; i < in.inst_count; i++) {
        calls[i + 1] = calls[i] + (is_call(in.insts[i]) && !(callee_flags(o, call_words(in.extra, in.insts[i])) & SYM_INTRINSIC));
    }
    u32* first_use = push_array<u32>(o->scratch, u64{in.block_count} + 1);  // by block, the last one's end too
    for (u32 k = 0, u = 0; k <= in.block_count; k++) {
        while (u < count && k < in.block_count && uses[u].inst < in.blocks[k].first_inst) u++;
        first_use[k] = k == in.block_count ? count : u;
    }
    u32 made = 0;
    for (u32 block = 0; block < in.block_count; block++) {
        const u32 loop = g.place[block] == OPT_NONE ? OPT_NONE : loop_of[g.place[block]];
        for (u32 u = first_use[block]; u < first_use[block + 1]; u++) {
            BaseUse* use = &uses[u];
            if (use->before != OPT_NONE || g.place[block] == OPT_NONE) continue;
            if (loop != OPT_NONE) {
                const Block& before = in.blocks[g.order.data[g.idom[loop]]];
                const u32 last = before.first_inst + before.inst_count - 1;
                bool is_new = true;
                for (u32 k = 0; k < count && is_new; k++) is_new = uses[k].symbol != use->symbol || uses[k].before != last;
                if (in.insts[last].op != OP_CATCHSWITCH && (!is_new || (kept[loop] < MOST_FOR_LOOP && opt_may(o, OPT_ADDRESS)))) {
                    use->before = last;
                    kept[loop] += is_new;
                    made++;
                    continue;
                }
            }
            // The use before it on the only way here.
            u32 at = block, end = use->inst, last = u;
            for (u32 steps = 0; steps < MOST_BLOCKS_BACK; steps++) {
                u32 k = last;
                while (k > first_use[at] && uses[k - 1].symbol != use->symbol) k--;
                const u32 from = k > first_use[at] ? uses[k - 1].inst : in.blocks[at].first_inst;
                if (calls[from] != calls[end]) break;
                if (k > first_use[at]) {
                    BaseUse* earlier = &uses[k - 1];
                    if (earlier->before == OPT_NONE && !opt_may(o, OPT_ADDRESS)) break;
                    if (earlier->before == OPT_NONE) earlier->before = earlier->inst;
                    use->before = earlier->before;
                    made++;
                    break;
                }
                const u32 place = g.place[at];
                if (g.first_pred[place + 1] - g.first_pred[place] != 1 || !place) break;
                at = g.order.data[g.preds[g.first_pred[place]]];
                end = in.blocks[at].first_inst + in.blocks[at].inst_count - 1;
                if (in.insts[end].op != OP_BR && in.insts[end].op != OP_CONDBR && in.insts[end].op != OP_SWITCH) break;
                last = first_use[at + 1];
            }
        }
    }
    if (!made && !any_gone) return false;

    // The code again, with a new number for everything after the first address.
    Operand* map = push_array_zero<Operand>(o->scratch, in.inst_count);
    Operand* address = push_array_zero<Operand>(o->scratch, count);  // by use: what it uses instead, a number of `out`
    u32* order = push_array<u32>(o->scratch, count);                 // uses, by where their address is made
    u32 waiting = 0;
    for (u32 u = 0; u < count; u++) {
        if (uses[u].before == OPT_NONE) continue;
        u32 at = waiting++;
        for (; at && uses[order[at - 1]].before > uses[u].before; at--) order[at] = order[at - 1];
        order[at] = u;
    }
    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) {
        body_put(out, in.insts[i], 0);
        map[i] = op_value(i + 1);
    }
    u32* place = push_array_zero<u32>(o->scratch, in.inst_count);  // by instruction: the use it is, plus one
    for (u32 u = 0; u < count; u++) place[uses[u].inst] = uses[u].before == OPT_NONE ? 0 : u + 1;
    // By instruction of `out`: the use, plus one, whose address is its base; or OPT_NONE when it is made here.
    u32* from = push_array_zero<u32>(o->scratch, u64{in.inst_count} + 2 * u64{count});
    u32 next = 0;
    for (u32 k = 0; k < in.block_count; k++) {
        body_open(out);
        const Block& block = in.blocks[k];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const u32 loc = in.locs ? in.locs[i] : 0;
            for (const u32 first = next; next < waiting && uses[order[next]].before == i; next++) {
                const u32 u = order[next];
                for (u32 p = first; p < next && !address[u]; p++) {
                    if (uses[order[p]].symbol == uses[u].symbol) address[u] = address[order[p]];
                }
                if (address[u]) continue;
                from[out->insts.count] = OPT_NONE;
                address[u] = op_value(body_put(out, make_inst(OP_FREEZE, T_PTR, op_global(uses[u].symbol), 0), loc) + 1);
            }
            if (gone[i]) continue;
            const u32 use = place[i];
            if (use && uses[use - 1].addend) {
                from[out->insts.count] = use;
                body_put(out, make_inst(OP_PTRADD, T_I64, 0, int_operand(m, T_I64, uses[use - 1].addend)), loc);
            } else if (use) {
                from[out->insts.count] = use;
            }
            const u32 copy = body_copy(o, out, in, i, loc);
            map[i] = op_value(copy + 1);
        }
        body_close(out);
    }
    for (u32 i = in.arg_count; i < out->insts.count; i++) {
        if (from[i] == OPT_NONE) continue;
        Inst* inst = &out->insts.data[i];
        o->slots.clear();
        inst_operand_slots(m, out->extra.data, inst, &o->slots);
        for (Operand* slot : o->slots) {
            if (is_value(*slot)) *slot = map[op_payload(*slot) - 1];
        }
        if (from[i]) *base_of(out, i) = address[from[i] - 1];
        else if (i && from[i - 1] && from[i - 1] != OPT_NONE && uses[from[i - 1] - 1].addend) *base_of(out, i) = op_value(i);  // (the distance added just before)
    }
    carry_over(o, in, out, map, nullptr);
    return true;
}

}  // namespace uc::be
