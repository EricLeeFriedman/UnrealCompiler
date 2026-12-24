// What a loop computes again each time round though nothing it depends on changes is computed once, before it.
//
// opt_hoist runs last, on clean code. It goes over the loops from the innermost out, so what leaves one loop can
// leave the loop around it as well. Arithmetic may move past a branch, because it does nothing but make its value.
// A load may not, unless the memory is known to be there: it moves only when a round cannot end without it, and
// when nothing in the loop may write what it reads.
//
// What moves is what costs something (is_worth_it): an address a load adds up itself, a compare for a branch or a cast
// that makes no code is done where it is used, and moves only when something that depends on it does.
//
// What a round loads from where the round before stored it, as in "*sum += x[i]", stays in a register (Carried): it is
// loaded once before the loop, and the store stays where it is.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

constexpr u32 MOST_WRITES = 32;  // stores of a loop that are told apart
constexpr u32 MOST_CARRIED = 4;  // values that a loop keeps from one round to the next instead of loading them back

struct Place { Operand base, object; i64 offset; u64 size; };  // somewhere in memory
struct Carried {
    u32 loop;
    u32 load, store;  // instructions
    Operand before;   // once the function is written: what is loaded before the loop
    u32 phi;          // and what is used in it
};
struct Loop {
    u32 header;        // a place, as all blocks here
    u32 end;           // past its last block
    u32 parent;        // the loop around it, or OPT_NONE
    u32 first, last;   // instructions: the range its blocks are in
    u32 ends;          // on every way to the end of a round
    u32 turns;         // and to the next round
    u32 inner;         // the first block of a cycle inside it: what comes after may never be reached
    u32 outside;       // edges that enter it
    u32 before;        // the block of the function that ends with a jump to it and goes nowhere else, or OPT_NONE
    bool closed;       // there is no place before it for anything
};
struct Hoist {
    Opt* o;
    View in;
    Graph g;
    Array<Loop> loops;  // inner ones first
    u32* loop_of;       // by place: the innermost loop it is in
    u32* at;            // by instruction: the place it runs in now
    u32* now_in;        // by instruction: the innermost loop it is in now
    u32* out_of;        // by instruction: the loop it is written before, or OPT_NONE
    u32* found;         // by instruction: the last loop, plus one, in which it did not change
    u8* wanted;
    u8* indexed;        // by instruction: an address adds an index to it
    Place writes[MOST_WRITES];
    u32 write_of[MOST_WRITES];  // the instruction that does each
    u32 write_count;
    Array<Carried> carried;     // by loop, as they are gone over
    bool writes_all;    // the loop calls something, or writes more than is told apart
};

bool is_inside(const Hoist* h, u32 loop, u32 around) {
    while (loop != OPT_NONE && loop < around) loop = h->loops.data[loop].parent;
    return loop == around;
}

void find_loops(Hoist* h) {
    const Graph& g = h->g;
    u32* seen = push_array_zero<u32>(h->o->scratch, g.n);
    Array<u32> work = {};
    work.init(h->o->scratch, 32);
    for (u32 header = g.n; --header > 0;) {
        work.clear();
        Loop loop = {};
        loop.header = header;
        loop.parent = OPT_NONE;
        loop.ends = OPT_NONE;
        loop.inner = OPT_NONE;
        const u32 index = h->loops.count;
        auto runs = [&](u32 b) {  // a round may end after b
            if (loop.ends == OPT_NONE) loop.ends = b;
            while (!dominates(&g, loop.ends, b)) loop.ends = g.idom[loop.ends];
        };
        auto enter = [&](u32 b) {
            if (seen[b] == index + 1) return;
            seen[b] = index + 1;
            work.push(b);
        };
        for (u32 k = g.first_pred[header]; k < g.first_pred[header + 1]; k++) {
            if (!dominates(&g, header, g.preds[k])) continue;
            runs(g.preds[k]);
            enter(g.preds[k]);
        }
        loop.turns = loop.ends;
        if (loop.ends == OPT_NONE) continue;
        enter(header);
        for (u32 k = 0; k < work.count; k++) {
            const u32 b = work.data[k];
            if (b == header) continue;
            for (u32 p = g.first_pred[b]; p < g.first_pred[b + 1]; p++) {
                enter(g.preds[p]);
                if (g.preds[p] >= b) loop.inner = min_of(loop.inner, b);
            }
        }
        loop.first = OPT_NONE;
        for (u32 b : work) {
            loop.end = max_of(loop.end, b + 1);
            for (u32 k = g.first_succ[b]; k < g.first_succ[b + 1]; k++) {
                if (seen[g.succs[k]] != index + 1) runs(b);
            }
            const Block& block = h->in.blocks[g.order.data[b]];
            loop.first = min_of(loop.first, block.first_inst);
            loop.last = max_of(loop.last, block.first_inst + block.inst_count);
            u32 inner = h->loop_of[b];
            if (inner == OPT_NONE) {
                h->loop_of[b] = index;
                continue;
            }
            while (inner != index && h->loops.data[inner].parent != OPT_NONE) inner = h->loops.data[inner].parent;
            if (inner != index) h->loops.data[inner].parent = index;
        }
        // Where what leaves it goes.
        loop.before = OPT_NONE;
        for (u32 k = g.first_pred[header]; k < g.first_pred[header + 1]; k++) {
            if (seen[g.preds[k]] == index + 1) continue;
            loop.outside++;
            const u32 from = g.order.data[g.preds[k]];
            const u8 op = block_end(h->in, from).op;
            loop.closed |= op != OP_BR && op != OP_CONDBR && op != OP_SWITCH && op != OP_INVOKE;
            if (op == OP_BR) loop.before = from;
        }
        if (loop.outside != 1) loop.before = OPT_NONE;
        u32 i = h->in.blocks[g.order.data[header]].first_inst;
        while (h->in.insts[i].op == OP_PHI) i++;
        const u8 op = h->in.insts[i].op;
        loop.closed |= op == OP_CATCHSWITCH || op == OP_CATCHPAD || op == OP_CLEANUPPAD;
        h->loops.push(loop);
    }
}

// ---- memory ---------------------------------------------------------------------------------------

Operand object_of(const Hoist* h, Operand base) {
    const Module* m = h->o->m;
    for (u32 steps = 0; steps < 16; steps++) {
        if (op_kind(base) == OPK_CONST) {
            const Const& k = m->consts.data[op_payload(base)];
            if (k.kind != CK_ADDR) return base;
            const ConstAddr& a = m->addrs.data[k.bits];
            return a.symbol && !a.minus && !a.block ? op_global(a.symbol) : 0;
        }
        if (!is_value(base)) return base;
        const Inst& inst = h->in.insts[op_payload(base) - 1];
        if (inst.op == OP_PTRADD) base = inst.a;
        else if (inst.op == OP_GEP) base = h->in.extra[inst.a];
        else return base;
    }
    return 0;
}
Place place_of(const Hoist* h, Operand address, u64 size) {
    Place p = {};
    address_of(h->o->m, h->in.insts, address, &p.base, &p.offset);
    p.object = object_of(h, p.base);
    p.size = size;
    return p;
}
bool is_distinct(const Hoist* h, Operand object) {
    if (is_value(object)) return h->in.insts[op_payload(object) - 1].op == OP_ALLOCA;
    if (op_kind(object) != OPK_GLOBAL) return false;
    const Symbol& s = h->o->m->symbols.data[op_payload(object)];
    return s.kind == SYM_VARIABLE && s.linkage != L_EXTERN_WEAK;
}
bool may_overlap(const Hoist* h, const Place& a, const Place& b) {
    // (The same base is the same address in every round only if it does not change, which that of a load that moves does not.)
    if (a.base == b.base) return b.size > u64{1} << 40 || (a.offset < b.offset + static_cast<i64>(b.size) && b.offset < a.offset + static_cast<i64>(a.size));
    if (!a.object || !b.object || a.object == b.object) return true;
    // (What the function was given an address of was there before its own variables.)
    if (is_value(a.object) && is_value(b.object)) {
        const u8 x = h->in.insts[op_payload(a.object) - 1].op, y = h->in.insts[op_payload(b.object) - 1].op;
        if ((x == OP_ARG && y == OP_ALLOCA) || (x == OP_ALLOCA && y == OP_ARG)) return false;
    }
    return !(is_distinct(h, a.object) && is_distinct(h, b.object));
}

void find_writes(Hoist* h, u32 loop) {
    Module* m = h->o->m;
    const Loop& l = h->loops.data[loop];
    h->write_count = 0;
    h->writes_all = false;
    auto write = [&](Operand address, u64 size, u32 by) {
        if (h->write_count == MOST_WRITES) {
            h->writes_all = true;
            return;
        }
        h->write_of[h->write_count] = by;
        h->writes[h->write_count++] = place_of(h, address, size);
    };
    for (u32 b = l.header; b < l.end && !h->writes_all; b++) {
        if (!is_inside(h, h->loop_of[b], loop)) continue;
        const Block& block = h->in.blocks[h->g.order.data[b]];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count && !h->writes_all; i++) {
            const Inst& inst = h->in.insts[i];
            switch (inst.op) {
                case OP_LOAD: h->writes_all = (inst.flags & MEM_ORDER) != 0; break;
                case OP_STORE:
                    if (inst.flags & (MEM_ORDER | MEM_GS | MEM_FS)) h->writes_all = true;
                    else write(inst.b, type_size(m, inst.type), i);
                    break;
                case OP_CALL: case OP_INVOKE: {
                    const CallWords* call = call_words(h->in.extra, inst);
                    const u16 flags = callee_flags(h->o, call);
                    if (flags & (SYM_NOMEM | SYM_READS)) break;
                    const u8 intrinsic = flags & SYM_INTRINSIC ? m->symbols.data[op_payload(call->callee)].intrinsic : u8{I_NOT};
                    if (intrinsic != I_MEMCPY && intrinsic != I_MEMMOVE && intrinsic != I_MEMSET) {
                        h->writes_all = true;
                        break;
                    }
                    const CallArg* args = call_args(h->in.extra, inst);
                    i64 size = 0;
                    const bool known = int_value(m, args[2].value, args[2].type, &size) && size >= 0;
                    write(args[0].value, known ? static_cast<u64>(size) : ~u64{0}, i);
                    break;
                }
                case OP_ATOMICRMW: case OP_CMPXCHG: case OP_FENCE: case OP_VA_ARG: case OP_CATCHPAD: case OP_CLEANUPPAD: h->writes_all = true; break;
                default: break;
            }
        }
    }
}

// Whether the memory is there whatever the program did before.
bool is_there(const Hoist* h, const Place& p) {
    Module* m = h->o->m;
    if (p.base != p.object || !is_distinct(h, p.object) || p.offset < 0) return false;
    u64 size = 0;
    if (is_value(p.object)) {
        if (!fixed_alloca(h->o, h->in.insts[op_payload(p.object) - 1], &size)) return false;
    } else {
        const Symbol& s = m->symbols.data[op_payload(p.object)];
        if (!(s.flags & SF_DEFINED) || s.tls) return false;
        size = type_size(m, s.type);
    }
    return static_cast<u64>(p.offset) + p.size <= size;
}

bool may_move_load(const Hoist* h, const Loop& l, u32 i) {
    Module* m = h->o->m;
    const Inst& inst = h->in.insts[i];
    if (inst.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS)) return false;
    const Place p = place_of(h, inst.a, type_size(m, inst.type));
    const bool constant = op_kind(p.object) == OPK_GLOBAL && (m->symbols.data[op_payload(p.object)].flags & SF_CONSTANT) != 0 &&
                          !(m->symbols.data[op_payload(p.object)].flags & SF_EXTERNALLY_INITIALIZED);
    // (A call may not come back, so with one in the loop nothing is sure to run.)
    if (!is_there(h, p) && (h->writes_all || h->at[i] > l.inner || !dominates(&h->g, h->at[i], l.ends))) return false;
    if (constant) return true;
    if (h->writes_all) return false;
    for (u32 k = 0; k < h->write_count; k++) {
        if (may_overlap(h, p, h->writes[k])) return false;
    }
    return true;
}

// The store of the loop that load `i`, which every round starts with, gets its value from in the round before, or OPT_NONE.
u32 loads_back(const Hoist* h, const Loop& l, u32 i) {
    Module* m = h->o->m;
    const Inst& load = h->in.insts[i];
    if (h->writes_all || h->at[i] != l.header || l.inner != OPT_NONE || (load.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS))) return OPT_NONE;
    const u8 kind = m->types.data[load.type].kind;
    if (kind != TY_INT && kind != TY_PTR && kind != TY_FLOAT && kind != TY_DOUBLE && kind != TY_VECTOR) return OPT_NONE;
    const Place p = place_of(h, load.a, type_size(m, load.type));
    u32 store = OPT_NONE;
    for (u32 k = 0; k < h->write_count; k++) {
        const Place& w = h->writes[k];
        if (!may_overlap(h, p, w)) continue;
        const u32 by = h->write_of[k];
        const Inst& inst = h->in.insts[by];
        const bool same = inst.op == OP_STORE && !(inst.flags & MEM_VOLATILE) && inst.type == load.type && w.base == p.base && w.offset == p.offset;
        // (On every way to the end of a round, and after the load.)
        if (!same || store != OPT_NONE || !dominates(&h->g, h->at[by], l.ends) || (h->at[by] == l.header && by < i)) return OPT_NONE;
        store = by;
    }
    return store;
}

// ---- what moves -----------------------------------------------------------------------------------

// Whether an instruction only makes a value, and does so whatever its operands are.
bool may_move(const Hoist* h, const Loop& l, u32 i) {
    const Inst& inst = h->in.insts[i];
    switch (inst.op) {
        case OP_LOAD: return may_move_load(h, l, i);
        case OP_UDIV: case OP_UREM: case OP_SDIV: case OP_SREM: {
            i64 by = 0;
            return int_value(h->o->m, inst.b, inst.type, &by) && by != 0 && by != -1;
        }
        case OP_CALL: return (callee_flags(h->o, call_words(h->in.extra, inst)) & SYM_PURE) != 0 && inst.sub != TAIL_MUSTTAIL && !call_words(h->in.extra, inst)->funclet;
        case OP_PTRADD: case OP_GEP: case OP_SELECT: return true;
        default: return (inst.op >= OP_ADD && inst.op <= OP_BITCAST) || (inst.op >= OP_EXTRACTVALUE && inst.op <= OP_SHUFFLEVECTOR);
    }
}
// A value that is kept from before the loop takes a register all through it. That is no gain for what a load does in
// its own address, and for one cheap step only when every round takes it.
bool is_worth_it(const Hoist* h, const Loop& l, u32 i) {
    Module* m = h->o->m;
    const Inst& inst = h->in.insts[i];
    switch (inst.op) {
        case OP_TRUNC: case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST: case OP_FREEZE: case OP_EXTRACTVALUE: case OP_INSERTVALUE:
            return false;
        // (With an index of its own an address cannot take another one.)
        case OP_PTRADD: return is_value(inst.b) && h->indexed[i] && dominates(&h->g, h->at[i], l.turns);
        case OP_GEP: {
            const u64 size = type_size(m, inst.type);
            return inst.b != 1 || size > 8 || !is_pow2(size);
        }
        default: break;
    }
    if (m->types.data[inst.type].kind == TY_VECTOR) return true;
    switch (inst.op) {
        case OP_ICMP: case OP_FCMP: return false;
        case OP_CALL: return (callee_flags(h->o, call_words(h->in.extra, inst)) & SYM_INTRINSIC) || dominates(&h->g, h->at[i], l.turns);  // (one of the C library's takes long)
        case OP_ADD: case OP_SUB: case OP_SHL: case OP_LSHR: case OP_ASHR: case OP_AND: case OP_OR: case OP_XOR: case OP_ZEXT: case OP_SEXT:
        case OP_SELECT: return dominates(&h->g, h->at[i], l.turns);
        default: return true;
    }
}

bool leave_loop(Hoist* h, u32 loop) {
    Opt* o = h->o;
    const Loop& l = h->loops.data[loop];
    auto operands = [&](u32 i) {
        o->slots.clear();
        inst_operand_slots(o->m, const_cast<u32*>(h->in.extra), const_cast<Inst*>(&h->in.insts[i]), &o->slots);
        return Slice<Operand* const>{o->slots.data, o->slots.count};
    };
    find_writes(h, loop);
    const u32 carried = h->carried.count;
    bool any = false;
    for (u32 i = l.first; i < l.last; i++) {
        if (h->now_in[i] != loop) continue;
        bool same = true;
        const u8 op = h->in.insts[i].op;
        if (op == OP_PHI || op == OP_STORE || op_is_terminator(op)) continue;
        for (const Operand* slot : operands(i)) {
            if (!is_value(*slot)) continue;
            const u32 v = op_payload(*slot) - 1;
            same = same && (h->found[v] == loop + 1 || !is_inside(h, h->now_in[v], loop));
        }
        if (!same) continue;
        if (!may_move(h, l, i)) {
            const u32 store = op == OP_LOAD && h->carried.count - carried < MOST_CARRIED ? loads_back(h, l, i) : OPT_NONE;
            if (store != OPT_NONE && opt_may(o, OPT_HOIST)) h->carried.push(Carried{loop, i, store, 0, 0});
            continue;
        }
        h->found[i] = loop + 1;
        any = true;
    }
    for (u32 k = carried; k < h->carried.count; k++) {
        const u32 load = h->carried.data[k].load;
        const Operand address = h->in.insts[load].a;
        if (is_value(address) && h->found[op_payload(address) - 1] == loop + 1) h->wanted[op_payload(address) - 1] = 1;
        h->out_of[load] = loop;
    }
    if (!any) return h->carried.count != carried;
    any = false;
    for (u32 i = l.last; i-- > l.first;) {
        if (h->found[i] != loop + 1) continue;
        const bool needed = h->wanted[i] != 0;
        h->wanted[i] = 0;
        if (!needed && (!is_worth_it(h, l, i) || !opt_may(o, OPT_HOIST))) continue;
        h->now_in[i] = l.parent;
        h->out_of[i] = loop;
        h->at[i] = l.header;
        any = true;
        for (const Operand* slot : operands(i)) {
            if (is_value(*slot) && h->found[op_payload(*slot) - 1] == loop + 1) h->wanted[op_payload(*slot) - 1] = 1;
        }
    }
    return any || h->carried.count != carried;
}

// ---- the function written again -------------------------------------------------------------------

struct Rewrite {
    Hoist* h;
    Body* out;
    Operand* map;      // by instruction
    u32* block;        // by block: its new number
    u32* first_moved;  // by loop: where in `moved` what is written before it starts
    u32* moved;        // instructions, in order
};

void write_moved(Rewrite* w, u32 loop, u32 loc) {
    for (u32 k = w->first_moved[loop]; k < w->first_moved[loop + 1]; k++) {
        const u32 at = body_copy(w->h->o, w->out, w->h->in, w->moved[k], loc);
        if (w->out->from.arena) w->out->from.data[at] = 0;  // (not where it was)
    }
}

void write_block_before(Rewrite* w, u32 loop) {
    Hoist* h = w->h;
    Body* out = w->out;
    const Loop& l = h->loops.data[loop];
    const u32 header = h->g.order.data[l.header];
    const Block& block = h->in.blocks[header];
    // It is of the line that goes to the loop: a breakpoint on one inside is to stop in every round.
    u32 loc = 0;
    for (u32 k = h->g.first_pred[l.header]; k < h->g.first_pred[l.header + 1] && h->in.locs && !loc; k++) {
        const u32 from = h->g.preds[k];
        const Block& before = h->in.blocks[h->g.order.data[from]];
        if (!is_inside(h, h->loop_of[from], loop)) loc = h->in.locs[before.first_inst + before.inst_count - 1];
    }
    body_open(out);
    for (u32 i = block.first_inst; l.outside > 1 && h->in.insts[i].op == OP_PHI; i++) {
        const Inst& phi = h->in.insts[i];
        const u32 first = out->extra.count;
        for (u32 e = 0; e < phi.b; e++) {
            const u32 from = h->in.extra[phi.a + 2 * e + 1];
            if (is_inside(h, h->loop_of[h->g.place[from]], loop)) continue;
            out->extra.push(h->in.extra[phi.a + 2 * e]);
            out->extra.push(from);
        }
        body_put(out, make_inst(OP_PHI, phi.type, first, (out->extra.count - first) / 2), loc);
    }
    write_moved(w, loop, loc);
    body_put(out, make_inst(OP_BR, T_VOID, header, 0), loc);
    body_close(out);
}

u32 count_phis(const View& v, u32 block) {
    u32 n = 0;
    while (v.insts[v.blocks[block].first_inst + n].op == OP_PHI) n++;
    return n;
}

void rewrite(Hoist* h, Body* out) {
    Opt* o = h->o;
    const View& in = h->in;
    const u32 loops = h->loops.count;
    Rewrite rewrite = {};
    Rewrite* w = &rewrite;
    w->h = h;
    w->out = out;
    w->map = push_array_zero<Operand>(o->scratch, in.inst_count);
    w->block = push_array_zero<u32>(o->scratch, in.block_count);
    w->first_moved = push_array_zero<u32>(o->scratch, u64{loops} + 2);
    for (u32 i = 0; i < in.inst_count; i++) {
        if (h->out_of[i] != OPT_NONE) w->first_moved[h->out_of[i] + 2]++;
    }
    for (u32 k = 0; k < loops; k++) w->first_moved[k + 2] += w->first_moved[k + 1];
    w->moved = push_array<u32>(o->scratch, u64{w->first_moved[loops + 1]} + 1);
    for (u32 i = 0; i < in.inst_count; i++) {
        if (h->out_of[i] != OPT_NONE) w->moved[w->first_moved[h->out_of[i] + 1]++] = i;
    }
    // By block: the loop whose code goes to its end, and the one that gets a block of its own before it, plus one.
    u32* at_end = push_array_zero<u32>(o->scratch, in.block_count);
    u32* new_before = push_array_zero<u32>(o->scratch, in.block_count);
    for (u32 k = 0; k < loops; k++) {
        const Loop& l = h->loops.data[k];
        if (w->first_moved[k] == w->first_moved[k + 1]) continue;
        if (l.before != OPT_NONE) at_end[l.before] = k + 1;
        else new_before[h->g.order.data[l.header]] = k + 1;
    }

    Carried** first_carried = push_array_zero<Carried*>(o->scratch, loops);  // by loop, or null; they follow each other
    for (u32 k = h->carried.count; k-- > 0;) first_carried[h->carried.data[k].loop] = &h->carried.data[k];
    auto carried_by = [&](u32 loop) {
        Carried* first = first_carried[loop];
        u32 n = 0;
        while (first && first + n < h->carried.data + h->carried.count && first[n].loop == loop) n++;
        return Slice<Carried>{first, n};
    };
    // By block: the loop that starts there, plus one, when it carries something.
    u32* carries = push_array_zero<u32>(o->scratch, in.block_count);
    for (const Carried& c : h->carried) carries[h->g.order.data[h->loops.data[c.loop].header]] = c.loop + 1;

    // First every number, then the code.
    u32 next = in.arg_count, blocks = 0;
    for (u32 i = 0; i < in.arg_count; i++) w->map[i] = op_value(i + 1);
    auto number = [&](u32 loop) {
        for (u32 k = w->first_moved[loop]; k < w->first_moved[loop + 1]; k++) w->map[w->moved[k]] = op_value(++next);
        // (In the loop, what is loaded back is a phi.)
        for (Carried& c : carried_by(loop)) c.before = w->map[c.load];
    };
    for (u32 b = 0; b < in.block_count; b++) {
        if (u32 loop = new_before[b]) {
            if (h->loops.data[loop - 1].outside > 1) next += count_phis(in, b);
            number(loop - 1);
            next++;
            blocks++;
        }
        w->block[b] = blocks++;
        const Block& block = in.blocks[b];
        u32 i = block.first_inst;
        if (carries[b]) {
            while (in.insts[i].op == OP_PHI) w->map[i++] = op_value(++next);
            for (Carried& c : carried_by(carries[b] - 1)) c.phi = next++;
        }
        for (; i < block.first_inst + block.inst_count - 1; i++) {
            if (h->out_of[i] == OPT_NONE) w->map[i] = op_value(++next);
        }
        if (at_end[b]) number(at_end[b] - 1);
        w->map[block.first_inst + block.inst_count - 1] = op_value(++next);
    }

    for (const Carried& c : h->carried) w->map[c.load] = op_value(c.phi + 1);

    // Operands and blocks are still the old ones here.
    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) body_put(out, in.insts[i], 0);
    for (u32 b = 0; b < in.block_count; b++) {
        const u32 loop = new_before[b];
        if (loop) write_block_before(w, loop - 1);
        body_open(out);
        const Block& block = in.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const u32 loc = in.locs ? in.locs[i] : 0;
            if (carries[b] && in.insts[i].op != OP_PHI && (i == block.first_inst || in.insts[i - 1].op == OP_PHI)) {
                for (const Carried& c : carried_by(carries[b] - 1)) body_put(out, make_inst(OP_PHI, in.insts[c.load].type, 0, 0), in.locs ? in.locs[c.load] : 0);
            }
            if (i == block.first_inst + block.inst_count - 1 && at_end[b]) write_moved(w, at_end[b] - 1, loc);
            if (h->out_of[i] == OPT_NONE) body_copy(o, out, in, i, loc);
        }
        body_close(out);
    }
    UC_CHECK(out->insts.count == next && out->blocks.count == blocks);

    // Values and blocks get their new numbers.
    for (u32 i = in.arg_count; i < next; i++) {
        o->slots.clear();
        inst_operand_slots(o->m, out->extra.data, &out->insts.data[i], &o->slots);
        for (Operand* slot : o->slots) {
            if (is_value(*slot)) *slot = w->map[op_payload(*slot) - 1];
        }
    }
    for (u32 b = 0; b < in.block_count; b++) {
        const u32 loop = new_before[b];
        auto renumber = [&](u32 now, bool is_new) {
            const Block& block = out->blocks.data[now];
            Inst* end = &out->insts.data[block.first_inst + block.inst_count - 1];
            o->block_slots.clear();
            inst_successor_slots(out->extra.data, end, &o->block_slots);
            for (u32* slot : o->block_slots) {
                // An edge that enters a loop goes to the block before it.
                const u32 to = new_before[*slot];
                const bool enters = to && !is_new && !is_inside(h, h->loop_of[h->g.place[b]], to - 1);
                *slot = w->block[*slot] - (enters ? 1 : 0);
            }
            for (u32 i = block.first_inst; out->insts.data[i].op == OP_PHI; i++) {
                Inst* phi = &out->insts.data[i];
                u32 kept = 0;
                bool entered = false;
                for (u32 e = 0; e < phi->b; e++) {
                    const u32 from = out->extra.data[phi->a + 2 * e + 1];
                    Operand value = out->extra.data[phi->a + 2 * e];
                    u32 from_now = w->block[from];
                    if (loop && !is_new && !is_inside(h, h->loop_of[h->g.place[from]], loop - 1)) {
                        if (entered) continue;
                        entered = true;
                        from_now = w->block[b] - 1;
                        // (Of several ways in, the new block's phi has the values: its phis are in the same order.)
                        if (h->loops.data[loop - 1].outside > 1) value = op_value(out->blocks.data[from_now].first_inst + i - block.first_inst + 1);
                    }
                    out->extra.data[phi->a + 2 * kept] = value;
                    out->extra.data[phi->a + 2 * kept + 1] = from_now;
                    kept++;
                }
                phi->b = kept;
            }
        };
        if (loop) renumber(w->block[b] - 1, true);
        renumber(w->block[b], false);
    }
    for (const Carried& c : h->carried) {
        const Loop& l = h->loops.data[c.loop];
        const u32 header = h->g.order.data[l.header], first = out->extra.count;
        const Operand stored = in.insts[c.store].a;
        out->extra.push(c.before);
        out->extra.push(l.before != OPT_NONE ? w->block[l.before] : w->block[header] - 1);
        for (u32 k = h->g.first_pred[l.header]; k < h->g.first_pred[l.header + 1]; k++) {
            if (!is_inside(h, h->loop_of[h->g.preds[k]], c.loop)) continue;
            out->extra.push(is_value(stored) ? w->map[op_payload(stored) - 1] : stored);
            out->extra.push(w->block[h->g.order.data[h->g.preds[k]]]);
        }
        out->insts.data[c.phi].a = first;
        out->insts.data[c.phi].b = (out->extra.count - first) / 2;
    }
    carry_over(o, in, out, w->map, nullptr);
}

}  // namespace

bool opt_hoist(Opt* o, const View& in, Body* out) {
    if (!opt_on(o, OPT_HOIST) || in.block_count < 2) return false;
    Hoist hoist = {};
    Hoist* h = &hoist;
    h->o = o;
    h->in = in;
    read_graph(o, in, &h->g);
    bool any = h->g.n == in.block_count;
    for (u32 b = 1, loops = 0; any; b++) {
        if (b == h->g.n) {
            any = loops != 0;
            break;
        }
        for (u32 k = h->g.first_pred[b]; k < h->g.first_pred[b + 1]; k++) loops += h->g.preds[k] >= b;
    }
    if (!any) return false;
    h->loops.init(o->scratch, 8);
    h->loop_of = push_array<u32>(o->scratch, h->g.n);
    memset(h->loop_of, 0xFF, u64{h->g.n} * 4);
    find_loops(h);
    if (!h->loops.count) return false;
    h->at = push_array_zero<u32>(o->scratch, in.inst_count);
    h->now_in = push_array<u32>(o->scratch, in.inst_count);
    h->out_of = push_array<u32>(o->scratch, in.inst_count);
    memset(h->now_in, 0xFF, u64{in.inst_count} * 4);
    memset(h->out_of, 0xFF, u64{in.inst_count} * 4);
    for (u32 b = 0; b < h->g.n; b++) {
        const Block& block = in.blocks[h->g.order.data[b]];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            h->at[i] = b;
            h->now_in[i] = h->loop_of[b];
        }
    }
    h->found = push_array_zero<u32>(o->scratch, in.inst_count);
    h->wanted = push_array_zero<u8>(o->scratch, in.inst_count);
    h->indexed = push_array_zero<u8>(o->scratch, in.inst_count);
    for (u32 i = in.arg_count; i < in.inst_count; i++) {
        const Inst& inst = in.insts[i];
        if (inst.op == OP_GEP && is_value(in.extra[inst.a])) h->indexed[op_payload(in.extra[inst.a]) - 1] = 1;
        else if (inst.op == OP_PTRADD && is_value(inst.a) && is_value(inst.b)) h->indexed[op_payload(inst.a) - 1] = 1;
    }
    h->carried.init(o->scratch, 8);
    any = false;
    for (u32 k = 0; k < h->loops.count; k++) {
        if (!h->loops.data[k].closed) any |= leave_loop(h, k);
    }
    if (any) rewrite(h, out);
    return any;
}

}  // namespace uc::be
