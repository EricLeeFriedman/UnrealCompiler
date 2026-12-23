// The address of a variable that an index is added to is worked out once, not at each use.
//
// An instruction can name a variable and a constant distance from it itself. With an index there is no such form:
// the address is made by an instruction of its own each time, and in a loop that goes over an array or two those
// are what the processor waits for. So here such an address becomes a value: one before the outermost loop that
// uses it, or, with several uses in one block and no call between them, one before the first of these.
//
// The value is a freeze of the variable, which nothing looks through. So this comes after everything that asks what
// an address is of.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

constexpr u32 MOST_BASES = 256;     // uses in a function that are looked at
constexpr u32 MOST_FOR_LOOP = 8;    // variables whose address is kept for one loop

struct BaseUse {
    u32 inst;
    u32 symbol;
    i64 addend;
    u32 before;  // where the address is made: before this instruction, or OPT_NONE for where it is used
};

// The variable and distance an address is made of from, if that is constant.
bool known_place(const Module* m, Operand base, u32* symbol, i64* addend) {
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
    return s.kind == SYM_VARIABLE && !s.tls;
}

Operand* base_of(Body* b, u32 i) {
    Inst* inst = &b->insts.data[i];
    return inst->op == OP_GEP ? &b->extra.data[inst->a] : &inst->a;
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
    for (u32 i = in.arg_count; i < in.inst_count && found.count < MOST_BASES; i++) {
        const Inst& inst = in.insts[i];
        if (inst.op != OP_PTRADD && inst.op != OP_GEP) continue;
        BaseUse use = {};
        use.inst = i;
        use.before = OPT_NONE;
        i64 by = 0;
        if (inst.op == OP_PTRADD && int_value(m, inst.b, inst.type, &by)) continue;
        if (known_place(m, *base_of(b, i), &use.symbol, &use.addend)) found.push(use);
    }
    if (!found.count) return false;
    const u32 count = found.count;
    BaseUse* uses = found.data;

    Graph g = {};
    read_graph(o, in, &g);
    const u32* loop_of = outermost_loops(o, g);
    u32* kept = push_array_zero<u32>(o->scratch, g.n);  // by the header of a loop: how many are made before it
    u32 made = 0;
    for (u32 block = 0, u = 0; u < count; block++) {
        const u32 first = in.blocks[block].first_inst, end = first + in.blocks[block].inst_count, place = g.place[block];
        const u32 loop = place == OPT_NONE ? OPT_NONE : loop_of[place];
        const u32 start = u;
        for (; u < count && uses[u].inst < end; u++) {
            BaseUse* use = &uses[u];
            if (loop != OPT_NONE) {
                const Block& before = in.blocks[g.order.data[g.idom[loop]]];
                const u32 last = before.first_inst + before.inst_count - 1;
                bool is_new = true;
                for (u32 k = 0; k < u && is_new; k++) is_new = uses[k].symbol != use->symbol || uses[k].before != last;
                if (in.insts[last].op != OP_CATCHSWITCH && (!is_new || (kept[loop] < MOST_FOR_LOOP && opt_may(o, OPT_ADDRESS)))) {
                    use->before = last;
                    kept[loop] += is_new;
                    made++;
                    continue;
                }
            }
            for (u32 k = u; k-- > start;) {
                if (uses[k].symbol != use->symbol || (uses[k].before != OPT_NONE && uses[k].before < first)) continue;
                bool calls = false;
                for (u32 i = uses[k].inst; i < use->inst && !calls; i++) calls = is_call(in.insts[i]);
                if (calls || (uses[k].before == OPT_NONE && !opt_may(o, OPT_ADDRESS))) break;
                if (uses[k].before == OPT_NONE) uses[k].before = uses[k].inst;
                use->before = uses[k].before;
                made++;
                break;
            }
        }
    }
    if (!made) return false;

    // The code again, with a new number for everything after the first address.
    Operand* map = push_array<Operand>(o->scratch, in.inst_count);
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
    for (Operand& followed : o->followed) {
        if (is_value(followed)) followed = map[op_payload(followed) - 1];
    }
    return true;
}

}  // namespace uc::be
