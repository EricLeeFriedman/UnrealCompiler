// A function written again in one walk: variables in stack slots become values, constants fold, what was
// computed or loaded before is used again, and code no branch reaches is left out.
//
// All of it is one pass because each part feeds the others: a load gives a constant, the constant decides a
// branch, and the slot written on the side not taken needs no phi. The walk goes down the dominator tree, and
// among the children of a block in reverse postorder. So when a block is written, what dominates it is
// written, and so is every way into it but those that close a loop.
//
// Blocks are numbered here by their place in reverse postorder ("place"), 0 being the entry.
#include "backend/opt_body.h"

#include <bit>

namespace uc::be {

namespace {

constexpr u32 MAX_PARTS = 64;             // of one slot; with more it stays in memory
constexpr u64 MAX_COPY = 128;             // bytes a memcpy to or from a slot may have to be done piece by piece
constexpr u32 MAX_KNOWN = 32;             // places in memory whose content is remembered
constexpr i64 ANYWHERE = INT64_MIN;       // an offset that is not known

struct Part {
    u32 offset, size;
    TypeId type;
    u32 filler;  // nothing uses it by itself: it is here because a copy moves its bytes
};
// A stack slot of the entry block.
struct Slot {
    u64 size;
    u32 first_part;     // once they are settled: in Rebuild::part_types
    u8 split;           // it is made into values, one for each part
    u8 escaped;         // its address is where other code may find it
    Array<Part> parts;  // that do not overlap, in no order
};
enum : u8 { AC_LOAD, AC_STORE, AC_COPY };
struct Access {
    u32 inst, place;
    u32 slot;  // plus one; AC_COPY: an entry of Rebuild::copies
    u32 kind;
};
// A memcpy, memmove or memset of a length that is known, of which one side at least is a slot.
struct Copy {
    u32 inst;
    u32 to, from;  // slots plus one; 0: memory elsewhere
    u32 is_set;    // a memset of `value`
    u64 to_at, from_at, size;
    u64 value;
};

struct Side { u32 home; u8 local; u8 truth; };  // home: the place it is in; local: an alloca nothing else knows; truth: 1 false, 2 true, here
struct Known { Operand base, object, value; TypeId type; i64 offset; u64 size; };  // what is in memory
struct Snapshot { const Known* known; u32 count; };
struct Undo { u32 what; u32 old; };
struct HeaderPhi { u32 inst, place, index; };
struct Fact { Operand condition; u32 truth; };

struct Rebuild {
    Opt* o;
    Module* m;
    Arena* scratch;
    View in;
    Body* out;
    // The graph. Blocks are places in `order` but where it says otherwise.
    Array<u32> order;   // blocks of `in`
    u32* place;         // by block of `in`, or OPT_NONE
    u32 n;
    u32 *first_pred, *preds, *first_succ, *succs;
    u32 *idom, *pre, *below;  // below: how many blocks it dominates, itself included
    u32* walk;          // places in the order they are written
    // Slots.
    Array<Slot> slots;
    u32* root;          // by instruction of `in`: the slot it is an address in, plus one
    i64* at;            // and where in it
    Array<Access> accesses;
    Array<Copy> copies;
    u32* copy_of;       // by instruction: its copy, plus one
    Array<TypeId> part_types;
    u32 *first_part_phi, *part_phis;  // by place: the parts that have a phi there
    // The walk.
    u32 here;           // the block being written
    u32 loc;
    Operand* map;       // by instruction of `in`
    Operand* current;   // by part: its value at this point
    Array<Side> sides;  // beside out->insts
    Array<Undo> undo_parts, undo_truths;
    u32* out_block;     // by place, or OPT_NONE when it is not reached
    u32* arrived;       // by place: how many edges to it are written
    u64* first_incoming;  // by place: for each edge in the order they are written, the place it is from and the phis' values
    u32* phi_count;     // by place: phis of `in`, then parts
    u32* in_phis;
    Operand* incoming;
    Array<HeaderPhi> headers;
    Snapshot* snapshots;
    Fact* facts;        // by place: what is known where the only way to it is one side of a branch
    Known known[MAX_KNOWN];
    u32 known_count, known_next;
    u32* table;         // instructions of `out` plus one, by what they compute
    u32 table_mask, table_used;
};

bool dominates(const Rebuild* r, u32 a, u32 b) { return r->pre[b] - r->pre[a] < r->below[a]; }
u32 pred_count(const Rebuild* r, u32 b) { return r->first_pred[b + 1] - r->first_pred[b]; }

// ---- the graph ------------------------------------------------------------------------------------

void read_graph(Rebuild* r) {
    Opt* o = r->o;
    const View& v = r->in;
    r->order.init(r->scratch, v.block_count);
    order_blocks(o, v, &r->order);
    u32 n = r->n = r->order.count;
    r->place = push_array<u32>(r->scratch, v.block_count);
    memset(r->place, 0xFF, u64{v.block_count} * 4);
    for (u32 b = 0; b < n; b++) r->place[r->order.data[b]] = b;
    r->first_succ = push_array<u32>(r->scratch, u64{n} + 1);
    r->first_pred = push_array_zero<u32>(r->scratch, u64{n} + 2);
    Array<u32> succs = {};
    succs.init(r->scratch, n * 2 + 8);
    for (u32 b = 0; b < n; b++) {
        r->first_succ[b] = succs.count;
        o->block_slots.clear();
        inst_successor_slots(const_cast<u32*>(v.extra), const_cast<Inst*>(&block_end(v, r->order.data[b])), &o->block_slots);
        for (u32* slot : o->block_slots) {
            u32 s = r->place[*slot];
            succs.push(s);
            r->first_pred[s + 2]++;
        }
    }
    r->first_succ[n] = succs.count;
    r->succs = succs.data;
    for (u32 b = 0; b < n; b++) r->first_pred[b + 2] += r->first_pred[b + 1];
    r->preds = push_array<u32>(r->scratch, u64{succs.count} + 1);
    for (u32 b = 0; b < n; b++) {
        for (u32 k = r->first_succ[b]; k < r->first_succ[b + 1]; k++) r->preds[r->first_pred[r->succs[k] + 1]++] = b;
    }
    // Dominators (Cooper, Harvey and Kennedy).
    r->idom = push_array<u32>(r->scratch, n);
    memset(r->idom, 0xFF, u64{n} * 4);
    r->idom[0] = 0;
    for (bool changed = true; changed;) {
        changed = false;
        for (u32 b = 1; b < n; b++) {
            u32 dom = OPT_NONE;
            for (u32 k = r->first_pred[b]; k < r->first_pred[b + 1]; k++) {
                u32 p = r->preds[k];
                if (r->idom[p] == OPT_NONE) continue;
                if (dom == OPT_NONE) {
                    dom = p;
                    continue;
                }
                while (p != dom) {
                    while (p > dom) p = r->idom[p];
                    while (dom > p) dom = r->idom[dom];
                }
            }
            if (r->idom[b] != dom) {
                r->idom[b] = dom;
                changed = true;
            }
        }
    }
    r->pre = push_array<u32>(r->scratch, n);
    r->below = push_array<u32>(r->scratch, n);
    r->walk = push_array<u32>(r->scratch, n);
    u32* next = push_array<u32>(r->scratch, n);
    for (u32 b = 0; b < n; b++) r->below[b] = 1;
    for (u32 b = n; --b > 0;) r->below[r->idom[b]] += r->below[b];
    r->pre[0] = 0;
    next[0] = 1;
    r->walk[0] = 0;
    for (u32 b = 1; b < n; b++) {
        u32 p = r->idom[b];
        r->pre[b] = next[p];
        next[p] += r->below[b];
        next[b] = r->pre[b] + 1;
        r->walk[r->pre[b]] = b;
    }
}

// ---- stack slots ----------------------------------------------------------------------------------

// Types whose values can be turned into each other's when they have the same size.
bool is_plain(const Module* m, TypeId t) {
    const Type& type = m->types.data[t];
    switch (type.kind) {
        case TY_INT: return type.count >= 8 && type.count <= 128 && is_pow2(type.count);
        case TY_FLOAT: case TY_DOUBLE: return true;
        case TY_PTR: return t == T_PTR;
        case TY_VECTOR: return m->types.data[type.elem].kind != TY_PTR && is_plain(m, static_cast<TypeId>(type.elem));
        default: return false;
    }
}
// A value that is all of the bytes it takes, so that it can stand for them.
bool fills_its_bytes(Module* m, TypeId t) {
    u8 kind = m->types.data[t].kind;
    if (kind == TY_VECTOR) return is_plain(m, t) && type_size(m, t) == type_store_size(m, t);
    return t == T_I1 || t == T_HALF || is_plain(m, t);
}

// Adds a part, or makes it one the slot has already. True when that changed anything.
bool add_part(Rebuild* r, Slot* s, u64 offset, u64 size, TypeId type, bool filler) {
    for (Part& p : s->parts) {
        if (offset + size <= p.offset || p.offset + u64{p.size} <= offset) continue;
        if (p.offset != offset || p.size != size) {
            s->split = 0;
            return true;
        }
        if (p.type == type) {
            if (filler || !p.filler) return false;
            p.filler = 0;
            return true;
        }
        if (p.type == T_I1 || type == T_I1) {
            // (A byte that is a bool here and any other byte there keeps all its bits.)
            if ((p.type != T_I8 && type != T_I8) || (p.type == T_I8 && !p.filler)) {
                if (p.type == T_I8) return false;
                s->split = 0;
                return true;
            }
            p.type = T_I8;
            p.filler = 0;
            return true;
        }
        if (!is_plain(r->m, p.type) || !is_plain(r->m, type)) {
            s->split = 0;
            return true;
        }
        if (filler || !p.filler) return false;
        p.type = type;
        p.filler = 0;
        return true;
    }
    if (s->parts.count == MAX_PARTS) {
        s->split = 0;
        return true;
    }
    if (!s->parts.arena) s->parts.init(r->scratch, 4);
    s->parts.push(Part{static_cast<u32>(offset), static_cast<u32>(size), type, filler});
    return true;
}

void find_access(Rebuild* r, u32 i, u32 place, Operand address, u8 kind) {
    if (!is_value(address)) return;
    u32 root = r->root[op_payload(address) - 1];
    if (!root) return;
    Slot* s = &r->slots.data[root - 1];
    i64 at = r->at[op_payload(address) - 1];
    const Inst& inst = r->in.insts[i];
    if (at == ANYWHERE || (inst.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS)) || !fills_its_bytes(r->m, inst.type)) {
        s->split = 0;
        return;
    }
    u64 size = type_size(r->m, inst.type);
    if (at < 0 || static_cast<u64>(at) + size > s->size) {
        s->split = 0;
        return;
    }
    if (s->split) add_part(r, s, static_cast<u64>(at), size, inst.type, false);
    r->accesses.push(Access{i, place, root, kind});
}

void escape(Rebuild* r, Operand o) {
    if (!is_value(o) || !r->root[op_payload(o) - 1]) return;
    Slot* s = &r->slots.data[r->root[op_payload(o) - 1] - 1];
    s->escaped = 1;
    s->split = 0;
}

// memcpy, memmove, memset. False when it is not one whose bytes are known.
bool find_copy(Rebuild* r, u32 i, u32 place, u8 intrinsic) {
    const Inst& inst = r->in.insts[i];
    const CallWords* call = call_words(r->in.extra, inst);
    const CallArg* args = call_args(r->in.extra, inst);
    if (call->arg_count != 4) return false;
    auto root_of = [&](Operand o) { return is_value(o) ? r->root[op_payload(o) - 1] : 0u; };
    u32 to = root_of(args[0].value), from = intrinsic == I_MEMSET ? 0 : root_of(args[1].value);
    if (!to && !from) return true;
    Copy c = {};
    c.inst = i;
    c.is_set = intrinsic == I_MEMSET;
    i64 size = 0, is_volatile = 0, value = 0;
    bool known = int_value(r->m, args[2].value, args[2].type, &size) && size >= 0 && int_value(r->m, args[3].value, T_I1, &is_volatile) && !is_volatile;
    if (c.is_set) known &= int_value(r->m, args[1].value, T_I8, &value);
    c.size = static_cast<u64>(size);
    c.value = static_cast<u64>(value) & 0xFF;
    auto end = [&](u32 root, Operand o, u32* slot, u64* at) {
        if (!root) return;
        Slot* s = &r->slots.data[root - 1];
        i64 offset = r->at[op_payload(o) - 1];
        if (!known || offset == ANYWHERE || offset < 0 || static_cast<u64>(offset) + c.size > s->size || (to && from && to == from)) {
            s->split = 0;
            return;
        }
        *slot = root;
        *at = static_cast<u64>(offset);
    };
    end(to, args[0].value, &c.to, &c.to_at);
    end(from, args[1].value, &c.from, &c.from_at);
    if (c.to || c.from) {
        r->copy_of[i] = r->copies.push(c) + 1;
        r->accesses.push(Access{i, place, r->copies.count - 1, AC_COPY});
    }
    return true;
}

// Which addresses are of which slot, and what is done with them.
void find_uses(Rebuild* r) {
    Opt* o = r->o;
    Module* m = r->m;
    const View& v = r->in;
    for (u32 b = 0; b < r->n; b++) {
        const Block& block = v.blocks[r->order.data[b]];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = v.insts[i];
            switch (inst.op) {
                case OP_ALLOCA: {
                    Slot s = {};
                    if (b != 0 || !fixed_alloca(o, inst, &s.size)) break;
                    s.split = opt_may(o, OPT_PROMOTE);
                    r->root[i] = r->slots.push(s) + 1;
                    break;
                }
                case OP_LOAD: find_access(r, i, b, inst.a, AC_LOAD); break;
                case OP_STORE:
                    escape(r, inst.a);
                    find_access(r, i, b, inst.b, AC_STORE);
                    break;
                case OP_PTRADD: {
                    if (!is_value(inst.a) || !r->root[op_payload(inst.a) - 1]) break;
                    i64 by = 0, from = r->at[op_payload(inst.a) - 1];
                    r->root[i] = r->root[op_payload(inst.a) - 1];
                    r->at[i] = from != ANYWHERE && int_value(m, inst.b, inst.type, &by) ? from + by : ANYWHERE;
                    break;
                }
                case OP_GEP: {
                    const u32* x = v.extra + inst.a;
                    if (!is_value(x[0]) || !r->root[op_payload(x[0]) - 1]) break;
                    r->root[i] = r->root[op_payload(x[0]) - 1];
                    i64 at = r->at[op_payload(x[0]) - 1];
                    TypeId t = inst.type;
                    for (u32 k = 0; k < inst.b && at != ANYWHERE; k++) {
                        i64 index = 0;
                        if (!int_value(m, x[2 + 2 * k], x[1 + 2 * k], &index)) {
                            at = ANYWHERE;
                        } else if (k == 0) {
                            at += index * static_cast<i64>(type_size(m, t));
                        } else if (m->types.data[t].kind == TY_STRUCT) {
                            at += static_cast<i64>(type_member_offset(m, t, static_cast<u64>(index)));
                            t = type_member(m, t, static_cast<u64>(index));
                        } else {
                            bool vector = m->types.data[t].kind == TY_VECTOR;
                            t = m->types.data[t].elem;
                            at += index * static_cast<i64>(vector ? type_store_size(m, t) : type_size(m, t));
                        }
                    }
                    r->at[i] = at;
                    break;
                }
                case OP_ICMP: break;  // (what an address is does not say what is there)
                case OP_CALL: {
                    const CallWords* call = call_words(v.extra, inst);
                    u8 intrinsic = op_kind(call->callee) == OPK_GLOBAL ? m->symbols.data[op_payload(call->callee)].intrinsic : u8{I_NOT};
                    if (intrinsic == I_LIFETIME) break;
                    if ((intrinsic == I_MEMCPY || intrinsic == I_MEMMOVE || intrinsic == I_MEMSET) && find_copy(r, i, b, intrinsic)) break;
                    [[fallthrough]];
                }
                default:
                    o->slots.clear();
                    inst_operand_slots(m, const_cast<u32*>(v.extra), const_cast<Inst*>(&inst), &o->slots);
                    for (Operand* slot : o->slots) escape(r, *slot);
                    break;
            }
        }
    }
}

// Every byte of the range that is in no part gets one, of as many bytes as fit.
bool fill_gaps(Rebuild* r, Slot* s, u64 from, u64 size) {
    bool added = false;
    for (u64 at = from; at < from + size && s->split;) {
        u64 limit = from + size;
        bool inside = false;
        for (const Part& p : s->parts) {
            if (p.offset <= at && at < p.offset + u64{p.size}) {
                at = p.offset + u64{p.size};
                inside = true;
                break;
            }
            if (p.offset > at) limit = min_of<u64>(limit, p.offset);
        }
        if (inside) continue;
        u64 most = 8;
        while (at % most != 0 || at + most > limit) most /= 2;
        added |= add_part(r, s, at, most, most == 8 ? T_I64 : most == 4 ? T_I32 : most == 2 ? T_I16 : T_I8, true);
        at += most;
    }
    return added;
}

bool give_up(Slot* s) {
    bool was = s->split;
    s->split = 0;
    return was;
}

// The parts of slots that are copied to each other are the same parts; bytes that come from memory or go there
// are all in some part.
void settle_parts(Rebuild* r) {
    auto slot = [&](u32 k) { return k && r->slots.data[k - 1].split ? &r->slots.data[k - 1] : nullptr; };
    auto share = [&](const Slot* from, u64 from_at, Slot* to, u64 to_at, u64 size) {
        bool changed = false;
        for (u32 k = 0; k < from->parts.count && to->split; k++) {
            Part p = from->parts.data[k];
            if (p.offset < from_at || p.offset + u64{p.size} > from_at + size) continue;
            changed |= add_part(r, to, p.offset - from_at + to_at, p.size, p.type, p.filler);
        }
        return changed;
    };
    auto cut = [&](Slot* s, u64 at, u64 size) {
        for (const Part& p : s->parts) {
            bool apart = p.offset + u64{p.size} <= at || at + size <= p.offset, within = p.offset >= at && p.offset + u64{p.size} <= at + size;
            if (!apart && !within) return true;
        }
        return false;
    };
    bool changed = r->copies.count != 0;
    for (u32 round = 0; round < 32 && changed; round++) {
        changed = false;
        for (const Copy& c : r->copies) {
            Slot *to = slot(c.to), *from = slot(c.from);
            if (to && from) {
                changed |= share(to, c.to_at, from, c.from_at, c.size);
                if (to->split && from->split) changed |= share(from, c.from_at, to, c.to_at, c.size);
            }
            if (to && to->split && cut(to, c.to_at, c.size)) changed |= give_up(to);
            if (from && from->split && cut(from, c.from_at, c.size)) changed |= give_up(from);
            if (c.is_set && c.value && to) {
                for (const Part& p : to->parts) {
                    if (p.offset >= c.to_at && p.offset < c.to_at + c.size && (p.size > 8 || r->m->types.data[p.type].kind == TY_VECTOR || p.type == T_HALF)) changed |= give_up(to);
                }
            }
        }
        if (changed) continue;
        for (const Copy& c : r->copies) {
            Slot *to = slot(c.to), *from = slot(c.from);
            if (c.is_set || (to && from) || (!to && !from)) continue;
            Slot* s = to ? to : from;
            if (c.size > MAX_COPY) changed |= give_up(s);
            else changed |= fill_gaps(r, s, to ? c.to_at : c.from_at, c.size);
        }
    }
    if (changed) {
        for (const Copy& c : r->copies) {
            if (c.to) give_up(&r->slots.data[c.to - 1]);
            if (c.from) give_up(&r->slots.data[c.from - 1]);
        }
    }
    r->part_types.init(r->scratch, r->slots.count);
    for (Slot& s : r->slots) {
        if (!s.split) continue;
        s.first_part = r->part_types.count;
        for (const Part& p : s.parts) r->part_types.push(p.type);
        r->o->stats->slots_promoted++;
    }
}

u32 part_at(const Slot* s, u64 offset) {
    for (u32 k = 0; k < s->parts.count; k++) {
        if (s->parts.data[k].offset == offset) return k;
    }
    UC_FATAL("optimizer: a slot's part is missing");
}

// Calls visit(part) for the slot's parts in a range.
template <class Visit>
void visit_parts(const Rebuild* r, u32 slot, u64 at, u64 size, Visit visit) {
    if (!slot || !r->slots.data[slot - 1].split) return;
    const Slot& s = r->slots.data[slot - 1];
    for (u32 k = 0; k < s.parts.count; k++) {
        if (s.parts.data[k].offset >= at && s.parts.data[k].offset < at + size) visit(s.first_part + k);
    }
}

// Where a part has different values by the way a block was come from, and is used after.
void place_phis(Rebuild* r) {
    u32 parts = r->part_types.count, n = r->n;
    r->first_part_phi = push_array_zero<u32>(r->scratch, u64{n} + 2);
    if (!parts) return;
    struct Event { u32 part, block; };
    Array<Event> uses = {}, defs = {}, phis = {};
    uses.init(r->scratch, r->accesses.count + 8);
    defs.init(r->scratch, r->accesses.count + 8);
    phis.init(r->scratch, 64);
    u32* used = push_array_zero<u32>(r->scratch, parts);  // the last block it was, plus one
    u32* defined = push_array_zero<u32>(r->scratch, parts);
    for (const Access& a : r->accesses) {
        auto use = [&](u32 part) {
            if (defined[part] == a.place + 1 || used[part] == a.place + 1) return;
            used[part] = a.place + 1;
            uses.push(Event{part, a.place});
        };
        auto define = [&](u32 part) {
            if (defined[part] == a.place + 1) return;
            defined[part] = a.place + 1;
            defs.push(Event{part, a.place});
        };
        if (a.kind == AC_COPY) {
            const Copy& c = r->copies.data[a.slot];
            visit_parts(r, c.from, c.from_at, c.size, use);
            visit_parts(r, c.to, c.to_at, c.size, define);
            continue;
        }
        const Slot& s = r->slots.data[a.slot - 1];
        if (!s.split) continue;
        const Inst& inst = r->in.insts[a.inst];
        u32 part = s.first_part + part_at(&s, static_cast<u64>(r->at[op_payload(a.kind == AC_LOAD ? inst.a : inst.b) - 1]));
        if (a.kind == AC_LOAD) use(part);
        else define(part);
    }
    if (!uses.count) return;
    auto by_part = [&](Array<Event>* events, u32** first) {
        u32* f = push_array_zero<u32>(r->scratch, u64{parts} + 2);
        for (const Event& e : *events) f[e.part + 2]++;
        for (u32 p = 0; p < parts; p++) f[p + 2] += f[p + 1];
        u32* sorted = push_array<u32>(r->scratch, u64{events->count} + 1);
        for (const Event& e : *events) sorted[f[e.part + 1]++] = e.block;
        *first = f;
        return sorted;
    };
    u32 *first_use = nullptr, *first_def = nullptr;
    u32 *use_blocks = by_part(&uses, &first_use), *def_blocks = by_part(&defs, &first_def);
    // The dominance frontier of each block, as linked lists.
    struct Link { u32 block, next; };
    Array<Link> links = {};
    links.init(r->scratch, n);
    links.push(Link{});
    u32* frontier = push_array_zero<u32>(r->scratch, n);
    for (u32 b = 0; b < n; b++) {
        if (pred_count(r, b) < 2) continue;
        for (u32 k = r->first_pred[b]; k < r->first_pred[b + 1]; k++) {
            for (u32 p = r->preds[k]; p != r->idom[b]; p = r->idom[p]) {
                if (frontier[p] && links.data[frontier[p]].block == b) break;  // (the rest of the way was gone before)
                frontier[p] = links.push(Link{b, frontier[p]});
            }
        }
    }
    u32* live = push_array_zero<u32>(r->scratch, n);  // the last part that is live into the block, plus one
    u32* wrote = push_array_zero<u32>(r->scratch, n);
    u32* placed = push_array_zero<u32>(r->scratch, n);
    Array<u32> work = {};
    work.init(r->scratch, 64);
    for (u32 part = 0; part < parts; part++) {
        if (first_use[part] == first_use[part + 1]) continue;
        u32 mark = part + 1;
        for (u32 k = first_def[part]; k < first_def[part + 1]; k++) wrote[def_blocks[k]] = mark;
        for (u32 k = first_use[part]; k < first_use[part + 1]; k++) {
            live[use_blocks[k]] = mark;
            work.push(use_blocks[k]);
        }
        while (work.count) {
            u32 b = work.pop();
            for (u32 k = r->first_pred[b]; k < r->first_pred[b + 1]; k++) {
                u32 p = r->preds[k];
                if (wrote[p] == mark || live[p] == mark) continue;
                live[p] = mark;
                work.push(p);
            }
        }
        work.append(def_blocks + first_def[part], first_def[part + 1] - first_def[part]);
        while (work.count) {
            for (u32 l = frontier[work.pop()]; l; l = links.data[l].next) {
                u32 b = links.data[l].block;
                if (placed[b] == mark || live[b] != mark) continue;
                placed[b] = mark;
                phis.push(Event{part, b});
                work.push(b);
            }
        }
    }
    for (const Event& e : phis) r->first_part_phi[e.block + 2]++;
    for (u32 b = 0; b < n; b++) r->first_part_phi[b + 2] += r->first_part_phi[b + 1];
    r->part_phis = push_array<u32>(r->scratch, u64{phis.count} + 1);
    for (const Event& e : phis) r->part_phis[r->first_part_phi[e.block + 1]++] = e.part;
}

// ---- writing instructions -------------------------------------------------------------------------

u32 put(Rebuild* r, const Inst& inst) {
    r->sides.push(Side{r->here, 0, 0});
    return body_put(r->out, inst, r->loc);
}

Operand known_now(const Rebuild* r, Operand o) {
    if (!is_value(o)) return o;
    u8 truth = r->sides.data[op_payload(o) - 1].truth;
    return truth ? op_imm(truth - 1) : o;
}
Operand get(const Rebuild* r, Operand o) {
    if (!is_value(o)) return o;
    Operand v = r->map[op_payload(o) - 1];
    UC_CHECK(v != 0);
    return known_now(r, v);
}

bool can_reuse(const Rebuild* r, const Inst& inst) {
    if ((inst.op >= OP_ADD && inst.op <= OP_BITCAST) || inst.op == OP_PTRADD || inst.op == OP_GEP || inst.op == OP_SELECT ||
        (inst.op >= OP_EXTRACTVALUE && inst.op <= OP_SHUFFLEVECTOR)) return true;
    return inst.op == OP_CALL && (callee_flags(r->o, call_words(r->out->extra.data, inst)) & SYM_PURE);
}

// The instruction just written (the last), if one that is always executed before computes the same.
Operand reuse(Rebuild* r, u32 at) {
    Body* out = r->out;
    Inst inst = out->insts.data[at];
    u16 flags = inst.flags;
    inst.flags = 0;
    u32 count = 0;
    u32* field = inst_extra_field(r->m, out->extra.data, &inst, &count);
    const u32* words = nullptr;
    if (field) {
        words = out->extra.data + *field;
        *field = 0;
    }
    u64 hash = hash_bytes(&inst, sizeof(inst));
    if (count) hash = hash_bytes(words, u64{count} * 4, hash);
    for (u32 slot = static_cast<u32>(hash) & r->table_mask;; slot = (slot + 1) & r->table_mask) {
        u32 entry = r->table[slot];
        if (!entry) {
            if (r->table_used * 4 < r->table_mask * 3) {
                r->table[slot] = at + 1;
                r->table_used++;
            }
            return 0;
        }
        Inst old = out->insts.data[entry - 1];
        if (old.op != inst.op || old.sub != inst.sub || old.type != inst.type) continue;
        old.flags = 0;
        u32 old_count = 0;
        u32* old_field = inst_extra_field(r->m, out->extra.data, &old, &old_count);
        if (old_count != count) continue;
        const u32* old_words = nullptr;
        if (old_field) {
            old_words = out->extra.data + *old_field;
            *old_field = 0;
        }
        if (memcmp(&old, &inst, sizeof(inst)) != 0 || (count && memcmp(old_words, words, u64{count} * 4) != 0)) continue;
        // (One that does not dominate this block dominates none that is still to come.)
        if (!dominates(r, r->sides.data[entry - 1].home, r->here) || !opt_may(r->o, OPT_REUSE)) {
            r->table[slot] = at + 1;
            return 0;
        }
        out->insts.data[entry - 1].flags &= flags;
        return op_value(entry);
    }
}

// The value of the instruction just written: folded, or one there is, or itself.
Operand settle(Rebuild* r, u32 at, u32 extra_before) {
    Body* out = r->out;
    Operand value = 0;
    if (opt_on(r->o, OPT_FOLD)) {
        for (u32 tries = 0; tries < 4 && !value; tries++) {
            Inst before = out->insts.data[at];
            value = fold_inst(r->o, out, &out->insts.data[at]);
            if (!value && memcmp(&before, &out->insts.data[at], sizeof(Inst)) == 0) break;
            r->o->stats->changes++;
        }
    }
    if (!value && opt_on(r->o, OPT_REUSE) && can_reuse(r, out->insts.data[at])) value = reuse(r, at);
    if (!value) return op_value(at + 1);
    out->insts.truncate(at);
    out->extra.truncate(extra_before);
    if (out->locs.arena) out->locs.truncate(at);
    r->sides.truncate(at);
    return known_now(r, value);
}

Operand make(Rebuild* r, u8 op, TypeId type, Operand a, Operand b) {
    u32 before = r->out->extra.count;
    return settle(r, put(r, make_inst(op, type, a, b)), before);
}

// Copies an instruction of `in`, with its operands as they are here.
u32 copy(Rebuild* r, u32 i) {
    Opt* o = r->o;
    u32 at = body_copy(o, r->out, r->in, i, r->loc);
    r->sides.push(Side{r->here, 0, 0});
    o->slots.clear();
    inst_operand_slots(r->m, r->out->extra.data, &r->out->insts.data[at], &o->slots);
    for (Operand* slot : o->slots) *slot = get(r, *slot);
    return at;
}

// The bytes of a value as a value of another type of the same size.
Operand convert(Rebuild* r, Operand v, TypeId from, TypeId to) {
    if (from == to) return v;
    if (is_undef(r->m, v)) return op_const(C_UNDEF);
    if (from == T_I1) return convert(r, make(r, OP_ZEXT, T_I8, v, T_I1), T_I8, to);
    if (to == T_I1) return make(r, OP_TRUNC, T_I1, convert(r, v, from, T_I8), T_I8);
    if (from == T_PTR) return convert(r, make(r, OP_PTRTOINT, T_I64, v, T_PTR), T_I64, to);
    if (to == T_PTR) return make(r, OP_INTTOPTR, T_PTR, convert(r, v, from, T_I64), T_I64);
    return make(r, OP_BITCAST, to, v, from);
}

Operand zero_of(Module* m, TypeId t) {
    u8 kind = m->types.data[t].kind;
    if (kind == TY_INT || kind == TY_PTR) return op_imm(0);
    return t == T_FLOAT || t == T_DOUBLE ? float_operand(m, t, 0) : op_const(C_ZERO);
}

// ---- memory ---------------------------------------------------------------------------------------

// What an address points into: an alloca, a variable, or a value nothing more is known of. 0: not looked for.
Operand object_of(const Rebuild* r, Operand base) {
    for (u32 steps = 0; steps < 16; steps++) {
        if (op_kind(base) == OPK_CONST) {
            const Const& k = r->m->consts.data[op_payload(base)];
            if (k.kind != CK_ADDR) return base;
            const ConstAddr& a = r->m->addrs.data[k.bits];
            return a.symbol && !a.minus && !a.block ? op_global(a.symbol) : 0;
        }
        if (!is_value(base)) return base;
        const Inst& inst = r->out->insts.data[op_payload(base) - 1];
        if (inst.op == OP_PTRADD) base = inst.a;
        else if (inst.op == OP_GEP) base = r->out->extra.data[inst.a];
        else return base;
    }
    return 0;
}
bool is_local(const Rebuild* r, Operand object) { return is_value(object) && r->sides.data[op_payload(object) - 1].local; }
// An object of its own: two of them are never the same memory.
bool is_distinct(const Rebuild* r, Operand object) {
    if (is_value(object)) return r->out->insts.data[op_payload(object) - 1].op == OP_ALLOCA;
    if (op_kind(object) != OPK_GLOBAL) return false;
    const Symbol& s = r->m->symbols.data[op_payload(object)];
    return s.kind == SYM_VARIABLE && s.linkage != L_EXTERN_WEAK;
}

struct Where { Operand base, object; i64 offset; u64 size; };
Where where_is(const Rebuild* r, Operand address, u64 size) {
    Where w = {};
    address_of(r->m, r->out, address, &w.base, &w.offset);
    w.object = object_of(r, w.base);
    w.size = size;
    return w;
}

bool may_overlap(const Rebuild* r, const Known& k, const Where& w) {
    if (k.base == w.base) return w.size > u64{1} << 40 || (k.offset < w.offset + static_cast<i64>(w.size) && w.offset < k.offset + static_cast<i64>(k.size));
    if (!k.object || !w.object || k.object == w.object) return true;
    if (is_local(r, k.object) || is_local(r, w.object)) return false;
    return !(is_distinct(r, k.object) && is_distinct(r, w.object));
}
void forget(Rebuild* r, const Where& w) {
    u32 kept = 0;
    for (u32 k = 0; k < r->known_count; k++) {
        if (!may_overlap(r, r->known[k], w)) r->known[kept++] = r->known[k];
    }
    r->known_count = kept;
}
// Something wrote that knows every address the program let out.
void forget_shared(Rebuild* r) {
    u32 kept = 0;
    for (u32 k = 0; k < r->known_count; k++) {
        if (is_local(r, r->known[k].object)) r->known[kept++] = r->known[k];
    }
    r->known_count = kept;
}
void remember(Rebuild* r, const Where& w, TypeId type, Operand value) {
    Known k = {w.base, w.object, value, type, w.offset, w.size};
    if (r->known_count < MAX_KNOWN) r->known[r->known_count++] = k;
    else r->known[r->known_next++ % MAX_KNOWN] = k;
}

// What a constant variable has at an offset, or 0.
Operand constant_at(Rebuild* r, u32 symbol, i64 offset, TypeId t) {
    Module* m = r->m;
    const Symbol& s = m->symbols.data[symbol];
    if (s.kind != SYM_VARIABLE || !(s.flags & SF_CONSTANT) || !(s.flags & SF_DEFINED) || (s.flags & SF_EXTERNALLY_INITIALIZED) || s.tls || !s.body) return 0;
    if (s.linkage == L_WEAK || s.linkage == L_LINKONCE || s.linkage == L_EXTERN_WEAK || s.linkage == L_COMMON || s.linkage == L_APPENDING) return 0;
    const Variable& var = m->variables.data[s.body];
    const Type type = m->types.data[t];
    u64 size = type_size(m, t);
    if (offset < 0 || static_cast<u64>(offset) + size > var.size) return 0;
    if (type.kind == TY_VECTOR) {
        if (type.count > 16) return 0;
        Operand elems[16] = {};
        u64 each = type_size(m, type.elem);
        bool zero = true;
        for (u32 k = 0; k < type.count; k++) {
            elems[k] = constant_at(r, symbol, offset + static_cast<i64>(k * each), type.elem);
            if (!elems[k]) return 0;
            u64 bits = 1;
            i64 v = 1;
            if (float_value(m, elems[k], type.elem, &bits)) zero &= bits == 0;
            else zero &= int_value(m, elems[k], type.elem, &v) && v == 0;
        }
        if (zero) return op_const(C_ZERO);
        Const c = {};
        c.kind = CK_AGG;
        c.type = t;
        c.bits = m->const_elems.count;
        m->const_elems.append(elems, static_cast<u32>(type.count));
        return op_const(m->consts.push(c));
    }
    if (size > 8) return 0;
    u32 low = 0, high = var.reloc_count;
    const Reloc* relocs = m->relocs.data + var.first_reloc;
    while (low < high) {
        u32 mid = (low + high) / 2;
        if (relocs[mid].offset + i64{8} <= offset) low = mid + 1;
        else high = mid;
    }
    if (low < var.reloc_count && relocs[low].offset < offset + static_cast<i64>(size)) {
        const Reloc& reloc = relocs[low];
        if (t != T_PTR || reloc.offset != offset || (reloc.symbol & RELOC_RARE)) return 0;
        if (reloc.addend == 0) return op_global(reloc.symbol);
        ConstAddr a = {};
        a.symbol = reloc.symbol;
        a.addend = reloc.addend;
        Const c = {};
        c.kind = CK_ADDR;
        c.type = T_PTR;
        c.bits = m->addrs.push(a);
        return op_const(m->consts.push(c));
    }
    u64 bits = 0;
    if (!var.zero) memcpy(&bits, m->data.data + var.data + offset, size);
    if (t == T_FLOAT || t == T_DOUBLE) return float_operand(m, t, bits);
    if (type.kind == TY_INT) return int_operand(m, t, static_cast<i64>(bits));
    return t == T_PTR && bits == 0 ? op_imm(0) : 0;
}

constexpr u16 MEM_SPECIAL = MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS;

Operand load(Rebuild* r, TypeId type, Operand address, u16 flags) {
    Module* m = r->m;
    if (flags & MEM_SPECIAL) {
        if (flags & MEM_ORDER) forget_shared(r);
        u32 at = put(r, make_inst(OP_LOAD, type, address, 0));
        r->out->insts.data[at].flags = flags;
        return op_value(at + 1);
    }
    bool whole = fills_its_bytes(m, type);
    Where w = where_is(r, address, whole ? type_size(m, type) : 0);
    if (whole && opt_on(r->o, OPT_FORWARD)) {
        for (u32 k = 0; k < r->known_count; k++) {
            const Known known = r->known[k];
            if (known.base != w.base || known.offset != w.offset || known.size != w.size) continue;
            if (known.type != type && (!is_plain(m, known.type) || !is_plain(m, type)) && !(known.type == T_I1 && type == T_I8) && !(known.type == T_I8 && type == T_I1)) continue;
            r->o->stats->changes++;
            return known_now(r, convert(r, known.value, known.type, type));
        }
        if (op_kind(w.object) == OPK_GLOBAL && (w.base == w.object || op_kind(w.base) == OPK_CONST)) {
            i64 offset = w.offset;
            if (op_kind(w.base) == OPK_CONST) offset += m->addrs.data[m->consts.data[op_payload(w.base)].bits].addend;
            if (Operand k = constant_at(r, op_payload(w.object), offset, type)) {
                r->o->stats->changes++;
                return k;
            }
        }
    }
    u32 at = put(r, make_inst(OP_LOAD, type, address, 0));
    r->out->insts.data[at].flags = flags;
    if (whole) remember(r, w, type, op_value(at + 1));
    return op_value(at + 1);
}

void store(Rebuild* r, TypeId type, Operand value, Operand address, u16 flags) {
    Module* m = r->m;
    bool whole = !(flags & MEM_SPECIAL) && fills_its_bytes(m, type);
    Where w = where_is(r, address, type_size(m, type));
    if (whole && opt_on(r->o, OPT_FORWARD)) {
        bool there = is_undef(m, value);
        for (u32 k = 0; k < r->known_count && !there; k++) {
            const Known& known = r->known[k];
            there = known.base == w.base && known.offset == w.offset && known.type == type && known.value == value;
        }
        if (there) {
            r->o->stats->changes++;
            return;
        }
    }
    if (flags & (MEM_ORDER | MEM_GS | MEM_FS)) forget_shared(r);
    forget(r, w);
    u32 at = put(r, make_inst(OP_STORE, type, value, address));
    r->out->insts.data[at].flags = flags;
    if (whole) remember(r, w, type, value);
}

// ---- the walk -------------------------------------------------------------------------------------

void set_part(Rebuild* r, u32 part, Operand value) {
    r->undo_parts.push(Undo{part, r->current[part]});
    r->current[part] = value;
}

// From here down, a condition is known.
void learn(Rebuild* r, Operand condition, bool is_true, u32 depth) {
    if (!is_value(condition) || depth > 8) return;
    u32 at = op_payload(condition) - 1;
    if (r->sides.data[at].truth) return;
    r->undo_truths.push(Undo{at, 0});
    r->sides.data[at].truth = is_true ? 2 : 1;
    const Inst inst = r->out->insts.data[at];
    if (inst.type != T_I1) return;
    if (inst.op == OP_XOR && inst.b == op_imm(1)) learn(r, inst.a, !is_true, depth + 1);
    if ((inst.op == OP_AND && is_true) || (inst.op == OP_OR && !is_true)) {
        learn(r, inst.a, is_true, depth + 1);
        learn(r, inst.b, is_true, depth + 1);
    }
}

// Whether an edge that closes a loop goes to the block, and one from a block it does not dominate.
void loop_edges(const Rebuild* r, u32 b, bool* header, bool* irregular) {
    for (u32 k = r->first_pred[b]; k < r->first_pred[b + 1]; k++) {
        if (r->preds[k] < b) continue;
        *header = true;
        if (!dominates(r, b, r->preds[k])) *irregular = true;
    }
}

TypeId phi_type(const Rebuild* r, u32 b, u32 k) {
    if (k < r->in_phis[b]) return r->in.insts[r->in.blocks[r->order.data[b]].first_inst + k].type;
    return r->part_types.data[r->part_phis[r->first_part_phi[b] + k - r->in_phis[b]]];
}

// Whether a value is there, and is the same one, on every way into a block. (One the block makes itself is, on the way
// round a loop, that of the time before.)
bool is_there(const Rebuild* r, Operand value, u32 b) {
    if (!is_value(value)) return true;
    u32 home = r->sides.data[op_payload(value) - 1].home;
    return home != b && dominates(r, home, b);
}

// The value of phi `k` of a block all of whose edges are written, or 0 when it takes a phi.
Operand one_value(const Rebuild* r, u32 b, u32 k) {
    u32 width = 1 + r->phi_count[b];
    const Operand* edge = r->incoming + r->first_incoming[b];
    Operand value = 0;
    bool any = false;
    for (u32 e = 0; e < r->arrived[b]; e++) {
        Operand v = edge[u64{e} * width + 1 + k];
        if (is_undef(r->m, v)) any = true;
        else if (!value) value = v;
        else if (value != v) return 0;
    }
    if (!value) return op_const(C_UNDEF);
    return any && !is_there(r, value, b) ? 0 : value;
}

void write_phis(Rebuild* r, u32 b, bool header) {
    u32 count = r->phi_count[b], width = 1 + count;
    const Operand* edge = r->incoming + r->first_incoming[b];
    u32 first = r->in.blocks[r->order.data[b]].first_inst;
    for (u32 k = 0; k < count; k++) {
        r->loc = k < r->in_phis[b] && r->in.locs ? r->in.locs[first + k] : 0;
        Operand value = header ? 0 : one_value(r, b, k);
        if (!value) {
            Array<u32>* x = &r->out->extra;
            u32 pairs = header ? pred_count(r, b) : r->arrived[b];
            u32 at = put(r, make_inst(OP_PHI, phi_type(r, b, k), x->count, header ? 0 : pairs));
            u32* words = x->push_n(pairs * 2);
            if (header) {
                memset(words, 0, u64{pairs} * 8);
                r->headers.push(HeaderPhi{at, b, k});
            } else {
                for (u32 e = 0; e < pairs; e++) {
                    words[2 * e] = edge[u64{e} * width + 1 + k];
                    words[2 * e + 1] = edge[u64{e} * width];
                }
            }
            value = op_value(at + 1);
        }
        if (k < r->in_phis[b]) r->map[first + k] = value;
        else set_part(r, r->part_phis[r->first_part_phi[b] + k - r->in_phis[b]], value);
    }
}

// What is known of memory where a block starts: what is known at the end of each block it is come to from.
void enter_memory(Rebuild* r, u32 b, bool header) {
    r->known_count = 0;
    u32 edges = r->arrived[b];
    if (header || edges == 0 || edges > 4) return;
    u32 width = 1 + r->phi_count[b];
    const Operand* edge = r->incoming + r->first_incoming[b];
    Snapshot first = r->snapshots[edge[0]];
    for (u32 k = 0; k < first.count; k++) {
        const Known& known = first.known[k];
        bool everywhere = true;
        for (u32 e = 1; e < edges && everywhere; e++) {
            const Snapshot& other = r->snapshots[edge[u64{e} * width]];
            everywhere = false;
            for (u32 j = 0; j < other.count && !everywhere; j++) {
                const Known& x = other.known[j];
                everywhere = x.base == known.base && x.offset == known.offset && x.type == known.type && x.value == known.value;
            }
        }
        if (everywhere) r->known[r->known_count++] = known;
    }
}

// The edge from this block to `s` is written: the values its phis have by it.
void arrive(Rebuild* r, u32 s) {
    u32 e = r->arrived[s]++, width = 1 + r->phi_count[s];
    UC_CHECK(e < pred_count(r, s));
    Operand* edge = r->incoming + r->first_incoming[s] + u64{e} * width;
    edge[0] = r->here;
    u32 first = r->in.blocks[r->order.data[s]].first_inst, block = r->order.data[r->here], hint = 0;
    for (u32 k = 0; k < r->in_phis[s]; k++) {
        const Inst& phi = r->in.insts[first + k];
        const u32* x = r->in.extra + phi.a;
        // (Phis of a block mostly list the blocks in the same order.)
        if (hint >= phi.b || x[2 * hint + 1] != block) {
            for (hint = 0; hint < phi.b && x[2 * hint + 1] != block;) hint++;
        }
        UC_CHECK(hint < phi.b);
        edge[1 + k] = get(r, x[2 * hint]);
    }
    for (u32 k = r->in_phis[s]; k < r->phi_count[s]; k++) edge[1 + k] = known_now(r, r->current[r->part_phis[r->first_part_phi[s] + k - r->in_phis[s]]]);
}

void leave(Rebuild* r) {
    Opt* o = r->o;
    if (r->known_count) {
        Known* kept = push_array<Known>(r->scratch, r->known_count);
        memcpy(kept, r->known, r->known_count * sizeof(Known));
        r->snapshots[r->here] = Snapshot{kept, r->known_count};
    }
    o->block_slots.clear();
    inst_successor_slots(r->out->extra.data, &r->out->insts.last(), &o->block_slots);
    for (u32* slot : o->block_slots) arrive(r, r->place[*slot]);
    body_close(r->out);
}

u16 align_flags(const Module* m, u32 attrs, u64 distance) {
    u64 align = attrs && m->param_attrs.data[attrs].align ? m->param_attrs.data[attrs].align : 1;
    if (distance) align = min_of<u64>(align, distance & (0 - distance));
    return static_cast<u16>(std::countr_zero(align) + 1);
}

// memcpy, memmove, memset. False when it stays a call.
bool write_copy(Rebuild* r, u32 i) {
    Module* m = r->m;
    const CallWords* call = call_words(r->in.extra, r->in.insts[i]);
    const CallArg* args = call_args(r->in.extra, r->in.insts[i]);
    bool is_set = m->symbols.data[op_payload(call->callee)].intrinsic == I_MEMSET;
    if (r->copy_of[i]) {
        const Copy c = r->copies.data[r->copy_of[i] - 1];
        const Slot* to = c.to && r->slots.data[c.to - 1].split ? &r->slots.data[c.to - 1] : nullptr;
        const Slot* from = c.from && r->slots.data[c.from - 1].split ? &r->slots.data[c.from - 1] : nullptr;
        if (to) {
            for (u32 k = 0; k < to->parts.count; k++) {
                const Part p = to->parts.data[k];
                if (p.offset < c.to_at || p.offset >= c.to_at + c.size) continue;
                u64 distance = p.offset - c.to_at;
                Operand value = 0;
                if (c.is_set) {
                    u64 bytes = c.value * 0x0101010101010101u;
                    if (p.size < 8) bytes &= (u64{1} << (p.size * 8)) - 1;
                    if (!c.value) value = zero_of(m, p.type);
                    else if (p.type == T_FLOAT || p.type == T_DOUBLE) value = float_operand(m, p.type, bytes);
                    else value = int_operand(m, p.type, static_cast<i64>(bytes));
                } else if (from) {
                    u32 q = part_at(from, c.from_at + distance);
                    value = convert(r, r->current[from->first_part + q], from->parts.data[q].type, p.type);
                } else {
                    Operand address = make(r, OP_PTRADD, T_I64, get(r, args[1].value), int_operand(m, T_I64, static_cast<i64>(distance)));
                    value = load(r, p.type, address, align_flags(m, args[1].attrs, distance));
                }
                set_part(r, to->first_part + k, value);
            }
            return true;
        }
        if (from) {
            for (u32 k = 0; k < from->parts.count; k++) {
                const Part p = from->parts.data[k];
                if (p.offset < c.from_at || p.offset >= c.from_at + c.size) continue;
                u64 distance = p.offset - c.from_at;
                Operand value = known_now(r, r->current[from->first_part + k]);
                if (is_undef(m, value)) continue;
                Operand address = make(r, OP_PTRADD, T_I64, get(r, args[0].value), int_operand(m, T_I64, static_cast<i64>(distance)));
                store(r, p.type, value, address, align_flags(m, args[0].attrs, distance));
            }
            return true;
        }
    }
    i64 size = 0, is_volatile = 0, value = 0;
    if (!opt_on(r->o, OPT_FORWARD) || call->arg_count != 4 || args[0].type != T_PTR || !int_value(m, get(r, args[2].value), args[2].type, &size) ||
        !int_value(m, args[3].value, T_I1, &is_volatile) || is_volatile) return false;
    if (size == 0) return true;
    if (size > 16 || !is_pow2(static_cast<u64>(size))) return false;
    TypeId type = size == 1 ? T_I8 : size == 2 ? T_I16 : size == 4 ? T_I32 : size == 8 ? T_I64 : type_vector(m, T_I64, 2);
    Operand moved = 0;
    if (is_set) {
        if (!int_value(m, get(r, args[1].value), T_I8, &value) || (size == 16 && value)) return false;
        u64 bytes = (static_cast<u64>(value) & 0xFF) * 0x0101010101010101u;
        moved = size == 16 ? op_const(C_ZERO) : int_operand(m, type, static_cast<i64>(bytes));
    } else {
        if (args[1].type != T_PTR) return false;
        moved = load(r, type, get(r, args[1].value), align_flags(m, args[1].attrs, 0));
    }
    r->o->stats->changes++;
    store(r, type, moved, get(r, args[0].value), align_flags(m, args[0].attrs, 0));
    return true;
}

bool named(const Module* m, u32 symbol, const char* prefix) {
    Str name = symbol_name(m, symbol);
    u64 n = strlen(prefix);
    return name.len >= n && memcmp(name.data, prefix, n) == 0;
}

void write_call(Rebuild* r, u32 i) {
    Module* m = r->m;
    const Inst& inst = r->in.insts[i];
    const CallWords* call = call_words(r->in.extra, inst);
    const CallArg* args = call_args(r->in.extra, inst);
    u8 flags = callee_flags(r->o, call);
    if (flags & SYM_INTRINSIC) {
        u32 symbol = op_payload(call->callee);
        u8 intrinsic = m->symbols.data[symbol].intrinsic;
        if (intrinsic == I_LIFETIME || (intrinsic == I_OTHER && named(m, symbol, "llvm.assume"))) return;
        if ((intrinsic == I_MEMCPY || intrinsic == I_MEMMOVE || intrinsic == I_MEMSET) && write_copy(r, i)) return;
        if (intrinsic == I_OTHER && named(m, symbol, "llvm.expect.")) {
            r->map[i] = get(r, args[0].value);
            return;
        }
        if (intrinsic == I_OTHER && named(m, symbol, "llvm.is.constant.") && !is_value(get(r, args[0].value))) {
            r->map[i] = op_imm(1);
            return;
        }
    }
    u32 before = r->out->extra.count, at = copy(r, i);
    if (flags & SYM_NOMEM) {
        r->map[i] = flags & SYM_PURE ? settle(r, at, before) : op_value(at + 1);
        return;
    }
    r->map[i] = op_value(at + 1);
    const CallWords* out_call = call_words(r->out->extra.data, r->out->insts.data[at]);
    const CallArg* out_args = call_args(r->out->extra.data, r->out->insts.data[at]);
    u8 intrinsic = flags & SYM_INTRINSIC ? m->symbols.data[op_payload(out_call->callee)].intrinsic : u8{I_NOT};
    if (intrinsic == I_MEMCPY || intrinsic == I_MEMMOVE || intrinsic == I_MEMSET) {
        i64 size = 0;
        bool known = int_value(m, out_args[2].value, out_args[2].type, &size) && size >= 0;
        forget(r, where_is(r, out_args[0].value, known ? static_cast<u64>(size) : ~u64{0}));
        return;
    }
    forget_shared(r);
}

void write_br(Rebuild* r, u32 block) { put(r, make_inst(OP_BR, T_VOID, block, 0)); }

void write_condbr(Rebuild* r, const Inst& inst) {
    Operand condition = get(r, inst.a);
    u32 yes = inst.b, no = inst.type;
    if (opt_on(r->o, OPT_BRANCH)) {
        for (u32 steps = 0; steps < 8 && is_value(condition); steps++) {
            const Inst& made = r->out->insts.data[op_payload(condition) - 1];
            if (made.op != OP_XOR || made.type != T_I1 || made.b != op_imm(1)) break;
            condition = known_now(r, made.a);
            u32 t = yes;
            yes = no;
            no = t;
        }
        i64 when = 0;
        bool known = int_value(r->m, condition, T_I1, &when);
        if (known || yes == no || is_undef(r->m, condition)) {
            r->o->stats->changes++;
            write_br(r, known && when ? yes : no);
            return;
        }
    }
    u32 at = put(r, make_inst(OP_CONDBR, no, condition, yes));
    r->out->insts.data[at].flags = inst.flags;
    if (yes == no) return;
    if (u32 s = r->place[yes]; pred_count(r, s) == 1) r->facts[s] = Fact{condition, 2};
    if (u32 s = r->place[no]; pred_count(r, s) == 1) r->facts[s] = Fact{condition, 1};
}

void write_switch(Rebuild* r, u32 i) {
    const Inst& inst = r->in.insts[i];
    const u32* x = r->in.extra + inst.b;
    Operand on = get(r, inst.a);
    i64 value = 0;
    if (opt_on(r->o, OPT_BRANCH) && (x[1] == 0 || is_undef(r->m, on) || int_value(r->m, on, inst.type, &value))) {
        u32 to = x[0];
        for (u32 k = 0; k < x[1] && !is_undef(r->m, on); k++) {
            i64 which = 0;
            if (!int_value(r->m, x[2 + 2 * k], inst.type, &which) || which != value) continue;
            to = x[3 + 2 * k];
            break;
        }
        r->o->stats->changes++;
        write_br(r, to);
        return;
    }
    copy(r, i);
}

void write_inst(Rebuild* r, u32 i) {
    const Inst& inst = r->in.insts[i];
    r->loc = r->in.locs ? r->in.locs[i] : 0;
    auto split = [&](Operand address) -> const Slot* {
        u32 root = is_value(address) ? r->root[op_payload(address) - 1] : 0;
        return root && r->slots.data[root - 1].split ? &r->slots.data[root - 1] : nullptr;
    };
    switch (inst.op) {
        case OP_PHI: return;
        case OP_ALLOCA: {
            u32 at = copy(r, i);
            if (r->root[i]) r->sides.data[at].local = !r->slots.data[r->root[i] - 1].escaped;
            r->map[i] = op_value(at + 1);
            return;
        }
        case OP_LOAD:
            if (const Slot* s = split(inst.a)) {
                u32 k = part_at(s, static_cast<u64>(r->at[op_payload(inst.a) - 1]));
                r->map[i] = convert(r, known_now(r, r->current[s->first_part + k]), s->parts.data[k].type, inst.type);
                return;
            }
            r->map[i] = load(r, inst.type, get(r, inst.a), inst.flags);
            return;
        case OP_STORE:
            if (const Slot* s = split(inst.b)) {
                u32 k = part_at(s, static_cast<u64>(r->at[op_payload(inst.b) - 1]));
                set_part(r, s->first_part + k, convert(r, get(r, inst.a), inst.type, s->parts.data[k].type));
                return;
            }
            store(r, inst.type, get(r, inst.a), get(r, inst.b), inst.flags);
            return;
        case OP_CALL: write_call(r, i); return;
        case OP_INVOKE: {
            u32 at = copy(r, i);
            r->map[i] = op_value(at + 1);
            forget_shared(r);
            const CallWords* call = call_words(r->out->extra.data, r->out->insts.data[at]);
            if (!call_unwinds(r->o, call) && opt_may(r->o, OPT_UNWIND)) {
                r->out->insts.data[at].op = OP_CALL;
                write_br(r, call->normal);
            }
            return;
        }
        case OP_CONDBR: write_condbr(r, inst); return;
        case OP_SWITCH: write_switch(r, i); return;
        case OP_ATOMICRMW: case OP_CMPXCHG: case OP_FENCE: case OP_VA_ARG: case OP_CATCHPAD: case OP_CLEANUPPAD:
            r->map[i] = op_value(copy(r, i) + 1);
            forget_shared(r);
            // (These may write a slot whose address went nowhere else.)
            if (inst.op == OP_ATOMICRMW || inst.op == OP_CMPXCHG || inst.op == OP_VA_ARG) r->known_count = 0;
            return;
        default: {
            u32 before = r->out->extra.count, at = copy(r, i);
            r->map[i] = op_is_terminator(inst.op) || inst.op == OP_FREEZE ? op_value(at + 1) : settle(r, at, before);
            return;
        }
    }
}

void write_block(Rebuild* r, u32 b, bool header) {
    r->here = b;
    if (b != 0) body_open(r->out);
    r->out_block[b] = r->out->blocks.count - 1;
    if (r->facts[b].truth) learn(r, r->facts[b].condition, r->facts[b].truth == 2, 0);
    write_phis(r, b, header);
    enter_memory(r, b, header);
    const Block& block = r->in.blocks[r->order.data[b]];
    for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) write_inst(r, i);
    leave(r);
}

void walk(Rebuild* r) {
    struct Level { u32 place, parts, truths; };
    Array<Level> levels = {};
    levels.init(r->scratch, 64);
    for (u32 k = 0; k < r->n; k++) {
        u32 b = r->walk[k];
        while (levels.count && !dominates(r, levels.last().place, b)) {
            Level level = levels.pop();
            while (r->undo_parts.count > level.parts) {
                Undo u = r->undo_parts.pop();
                r->current[u.what] = u.old;
            }
            while (r->undo_truths.count > level.truths) r->sides.data[r->undo_truths.pop().what].truth = 0;
        }
        bool header = false, irregular = false;
        loop_edges(r, b, &header, &irregular);
        if (b != 0 && !r->arrived[b] && !(irregular && r->out_block[r->idom[b]] != OPT_NONE)) continue;
        levels.push(Level{b, r->undo_parts.count, r->undo_truths.count});
        write_block(r, b, header);
    }
}

// The phis at the heads of loops, whose last edges are written now, and the numbers of the blocks.
void finish(Rebuild* r) {
    Body* out = r->out;
    Operand* replaced = r->o->replaced = push_array_zero<Operand>(r->scratch, u64{out->insts.count} + 1);
    for (const HeaderPhi& h : r->headers) {
        Inst* phi = &out->insts.data[h.inst];
        u32 width = 1 + r->phi_count[h.place];
        const Operand* edge = r->incoming + r->first_incoming[h.place];
        phi->b = r->arrived[h.place];
        for (u32 e = 0; e < phi->b; e++) {
            out->extra.data[phi->a + 2 * e] = edge[u64{e} * width + 1 + h.index];
            out->extra.data[phi->a + 2 * e + 1] = edge[u64{e} * width];
        }
    }
    auto resolve = [&](Operand o) {
        while (is_value(o) && replaced[op_payload(o) - 1]) o = replaced[op_payload(o) - 1];
        return o;
    };
    bool changed = true;
    for (u32 round = 0; round < 8 && changed; round++) {
        changed = false;
        for (const HeaderPhi& h : r->headers) {
            if (replaced[h.inst]) continue;
            const Inst& phi = out->insts.data[h.inst];
            Operand value = 0;
            bool any = false, one = true;
            for (u32 e = 0; e < phi.b && one; e++) {
                Operand v = resolve(out->extra.data[phi.a + 2 * e]);
                if (v == op_value(h.inst + 1)) continue;
                if (is_undef(r->m, v)) any = true;
                else if (!value) value = v;
                else one = value == v;
            }
            if (!one || (any && !is_there(r, value, h.place))) continue;
            replaced[h.inst] = value ? value : op_const(C_UNDEF);
            changed = true;
        }
    }
    for (u32 b = 0; b < out->blocks.count; b++) {
        const Block& block = out->blocks.data[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count && out->insts.data[i].op == OP_PHI; i++) {
            const Inst& phi = out->insts.data[i];
            for (u32 e = 0; e < phi.b; e++) {
                u32* from = &out->extra.data[phi.a + 2 * e + 1];
                *from = r->out_block[*from];
            }
        }
        r->o->block_slots.clear();
        inst_successor_slots(out->extra.data, &out->insts.data[block.first_inst + block.inst_count - 1], &r->o->block_slots);
        for (u32* slot : r->o->block_slots) {
            *slot = r->out_block[r->place[*slot]];
            UC_CHECK(*slot != OPT_NONE);
        }
    }
    for (Operand& followed : r->o->followed) {
        if (is_value(followed)) followed = r->map[op_payload(followed) - 1];
    }
}

}  // namespace

void opt_rebuild(Opt* o, const View& in, Body* out) {
    Rebuild* r = push_struct_zero<Rebuild>(o->scratch);
    r->o = o;
    r->m = o->m;
    r->scratch = o->scratch;
    r->in = in;
    r->out = out;
    read_graph(r);
    u32 n = r->n;
    r->root = push_array_zero<u32>(r->scratch, in.inst_count);
    r->at = push_array_zero<i64>(r->scratch, in.inst_count);
    r->copy_of = push_array_zero<u32>(r->scratch, in.inst_count);
    r->slots.init(r->scratch, 32);
    r->copies.init(r->scratch, 16);
    r->accesses.init(r->scratch, in.inst_count / 2 + 16);
    find_uses(r);
    settle_parts(r);
    place_phis(r);

    r->in_phis = push_array_zero<u32>(r->scratch, n);
    r->phi_count = push_array<u32>(r->scratch, n);
    r->first_incoming = push_array<u64>(r->scratch, n);
    u64 incoming = 0;
    for (u32 b = 0; b < n; b++) {
        const Block& block = in.blocks[r->order.data[b]];
        while (in.insts[block.first_inst + r->in_phis[b]].op == OP_PHI) r->in_phis[b]++;
        r->phi_count[b] = r->in_phis[b] + r->first_part_phi[b + 1] - r->first_part_phi[b];
        r->first_incoming[b] = incoming;
        incoming += u64{pred_count(r, b)} * (1 + r->phi_count[b]);
    }
    r->incoming = push_array<Operand>(r->scratch, incoming + 1);
    r->map = push_array_zero<Operand>(r->scratch, in.inst_count);
    r->current = push_array<Operand>(r->scratch, u64{r->part_types.count} + 1);
    for (u32 k = 0; k < r->part_types.count; k++) r->current[k] = op_const(C_UNDEF);
    r->out_block = push_array<u32>(r->scratch, n);
    memset(r->out_block, 0xFF, u64{n} * 4);
    r->arrived = push_array_zero<u32>(r->scratch, n);
    r->snapshots = push_array_zero<Snapshot>(r->scratch, n);
    r->facts = push_array_zero<Fact>(r->scratch, n);
    r->headers.init(r->scratch, 16);
    r->undo_parts.init(r->scratch, 64);
    r->undo_truths.init(r->scratch, 16);
    r->sides.init(r->scratch, in.inst_count + 16);
    u32 size = 64;
    while (size < in.inst_count * 2) size *= 2;
    r->table = push_array_zero<u32>(r->scratch, size);
    r->table_mask = size - 1;
    body_init(out, r->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) r->map[i] = op_value(put(r, in.insts[i]) + 1);
    body_open(out);
    walk(r);
    finish(r);
}

}  // namespace uc::be
