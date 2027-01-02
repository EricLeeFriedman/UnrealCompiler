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

#include <algorithm>
#include <bit>

namespace uc::be {

namespace {

constexpr u32 MAX_PARTS = 256;             // of one slot; with more it stays in memory
constexpr u64 MAX_COPY = 512;             // bytes a memcpy to or from a slot may have to be done piece by piece
constexpr u32 MOST_LEFT_BY = 4;          // ways to a block that what they left in memory is looked at of
constexpr u32 MOST_LEFT = 8;             // places in memory of which each way has left another value
constexpr u32 MAX_KNOWN = 32;             // places in memory whose content is remembered
constexpr i64 ANYWHERE = INT64_MIN;       // an offset that is not known
constexpr u32 MAX_MEMBERS = 8;            // of a struct that is loaded or stored as one value and gets into parts

// The parts of a slot do not overlap. A load or a store may be of one part, of some bytes of one, or of several.
struct Part {
    u32 offset, size;
    TypeId type;
    u8 filler;  // nothing uses it by itself: it is here because a copy moves its bytes
    u8 whole;   // something uses it as a number, an address or a vector that is not an integer: it is not cut
};
// A stack slot of the entry block.
struct Slot {
    u64 size;
    u32 first_part;     // once they are settled: in Rebuild::part_types
    u8 split;           // it is made into values, one for each part
    u8 escaped;         // its address is where other code may find it
    u8 read;            // something loads from it, or copies
    u8 somewhere;       // it is used at an offset that is not known
    u32 escape_place, escape_inst;  // the first in the order of places that lets it out, but for those with Rebuild::leaves
    u32 leave_place, leave_inst;    // and the first of these
    Array<Part> parts;  // in no order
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

// home: the place it is in; slot: of an alloca, plus one; truth: 1 false, 2 true, here; half: the last instruction that takes
// the lower 32 of its 64 bits, plus one.
struct Side { u32 home, slot; u8 truth; u32 half; };
struct Known { Operand base, object, value; TypeId type; i64 offset, ahead; u64 size; u32 kept; };  // what is in memory. Of type T_VOID: zeroes, any number of them
// Known::kept, of a value that was loaded: a call came since; or it is known where a loop starts that it was loaded before.
enum : u32 { KEPT_OVER_CALL = 1, KEPT_OVER_LOOP = 2 };
struct Snapshot { const Known* known; u32 count; };
struct Undo { u32 what; u32 old; };
struct HeaderPhi { u32 inst, place, index; };
struct Fact { Operand condition, tested; u32 truth; };  // (the same said in two ways, often in one)

struct Rebuild {
    Opt* o;
    Module* m;
    Arena* scratch;
    View in;
    Body* out;
    Graph g;            // of `in`. Blocks are places in its order but where it says otherwise.
    // Slots.
    Array<Slot> slots;
    u32* root;          // by instruction of `in`: the slot it is an address in, plus one
    i64* at;            // and where in it
    Array<Access> accesses;
    Array<Copy> copies;
    u32* copy_of;       // by instruction: its copy, plus one
    Array<TypeId> part_types;
    u32* var_in;        // by slot: a variable of the program that is in it, plus one; or null, when none is
    u32* next_var;      // by variable: another one in the same slot
    Array<u32> slot_of; // by part, when var_in is there: its slot
    u32 *first_part_phi, *part_phis;  // by place: the parts that have a phi there
    u8* leaves;         // by place: all ways from it leave the function by an exception, or end the program
    Array<u32> writes;    // the instructions that write where their operands say, in the order of the places
    u32* first_write;     // by place, and one more: where its own start in `writes`; null when there are no loops
    u32* first_unknown;   // and how many before it write anything that others know the address of
    u32* in_loop;         // by place: the last loop, by its start plus one, that it was found to be in
    u32* loop_blocks;     // room for the places of a loop
    u32* loop_end;      // by place that something later in the order may come back to: the last place of all such, plus one
    // The walk.
    u32 here;           // the block being written, and the instruction of `in`
    u32 now;
    u32 loc;
    Operand* map;       // by instruction of `in`
    Operand* current;   // by part: its value at this point
    Array<Side> sides;  // beside out->insts
    Array<Undo> undo_parts, undo_truths;
    u32* out_block;     // by place, or OPT_NONE when it is not reached
    u32* arrived;       // by place: how many edges to it are written
    u64* first_incoming;  // by place: for each edge in the order they are written, the place it is from and the phis' values
    u32* phi_count;     // by place: phis of `in`, then parts
    u32* phi_home;      // by instruction of `in` that is a phi: its block
    u32* in_phis;
    Operand* incoming;
    Array<HeaderPhi> headers;
    Snapshot* snapshots;
    Fact* facts;        // by place: what is known where the only way to it is one side of a branch
    Known known[MAX_KNOWN];
    u32 known_count, known_next;
    u32* table;         // instructions of `out` plus one, by what they compute
    u32 table_mask, table_used;
    bool found_more;    // something that kept a slot in memory is gone: a choice between addresses, a copy of unknown length
};

bool dominates(const Rebuild* r, u32 a, u32 b) { return dominates(&r->g, a, b); }
u32 pred_count(const Rebuild* r, u32 b) { return r->g.first_pred[b + 1] - r->g.first_pred[b]; }
// Whether one edge alone enters a block, but for those that go around the loop that starts at it: what is known on that
// edge is then known in all the block dominates, as values made before it stay the same.
bool has_one_way_in(const Rebuild* r, u32 b) {
    u32 ways = 0;
    for (u32 k = r->g.first_pred[b]; k < r->g.first_pred[b + 1]; k++) ways += r->g.preds[k] < b || !dominates(&r->g, b, r->g.preds[k]);
    return ways == 1;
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

// An integer of 3, 5, 6 or 7 bytes, as bit-fields beside each other are read and written.
bool is_odd(const Module* m, TypeId t) {
    const Type& type = m->types.data[t];
    return type.kind == TY_INT && type.count > 16 && type.count < 64 && type.count % 8 == 0 && type.count != 32;
}

// A struct or an array of a few members, each of which could be a part of a slot: "{ ptr, i64 }", as functions return it.
bool has_members(Module* m, TypeId t) {
    const Type type = m->types.data[t];
    if ((type.kind != TY_STRUCT && type.kind != TY_ARRAY) || type.count == 0 || type.count > MAX_MEMBERS) return false;
    for (u64 k = 0; k < type.count; k++) {
        if (!fills_its_bytes(m, type_member(m, t, k))) return false;
    }
    return true;
}
// Calls visit(offset, size, type, index) for each member of such a type, or once for what is loaded or stored as it is.
template <class Visit>
void visit_members(Module* m, TypeId t, Visit visit) {
    const Type type = m->types.data[t];
    if (type.kind != TY_STRUCT && type.kind != TY_ARRAY) {
        visit(u64{0}, type_store_size(m, t), t, 0u);
        return;
    }
    for (u32 k = 0; k < type.count; k++) {
        const TypeId member = type_member(m, t, k);
        visit(type_member_offset(m, t, k), type_store_size(m, member), member, k);
    }
}

u32 end_of(const Part& p) { return p.offset + p.size; }
bool overlaps(const Part& p, u64 offset, u64 size) { return offset < end_of(p) && p.offset < offset + size; }

bool give_up(Slot* s) {
    bool was = s->split;
    s->split = 0;
    return was;
}

// The integer of up to 8 bytes that has that many, or the next larger one.
TypeId int_of_size(u64 size) { return size > 4 ? T_I64 : size > 2 ? T_I32 : size == 2 ? T_I16 : T_I8; }

bool push_part(Rebuild* r, Slot* s, u64 offset, u64 size, TypeId type, bool filler, bool whole) {
    if (s->parts.count == MAX_PARTS) return give_up(s);
    if (!s->parts.arena) s->parts.init(r->scratch, 4);
    s->parts.push(Part{static_cast<u32>(offset), static_cast<u32>(size), type, filler, whole});
    return true;
}

// Every byte of the range that is in no part gets one, of as many bytes as fit.
bool fill_gaps(Rebuild* r, Slot* s, u64 from, u64 size) {
    bool added = false;
    for (u64 at = from; at < from + size && s->split;) {
        u64 limit = from + size;
        bool inside = false;
        for (const Part& p : s->parts) {
            if (p.offset <= at && at < end_of(p)) {
                at = end_of(p);
                inside = true;
                break;
            }
            if (p.offset > at) limit = min_of<u64>(limit, p.offset);
        }
        if (inside) continue;
        u64 most = 8;
        while (at % most != 0 || at + most > limit) most /= 2;
        added |= push_part(r, s, at, most, int_of_size(most), true, false);
        at += most;
    }
    return added;
}

// A byte that is a bool here and part of something else there keeps all its bits.
bool keep_bits(Slot* s, u64 offset, u64 size) {
    bool changed = false;
    for (Part& p : s->parts) {
        if (p.type != T_I1 || !overlaps(p, offset, size)) continue;
        p.type = T_I8;
        p.filler = 0;
        changed = true;
    }
    return changed;
}

// The slot has a part that is used by itself just as it is.
bool add_same(Rebuild* r, Slot* s, Part* p, TypeId type, bool filler, bool whole) {
    if (whole && !filler) p->whole = 1;
    if (p->type == type) {
        if (filler || !p->filler) return false;
        p->filler = 0;
        return true;
    }
    if (p->type == T_I1 || type == T_I1) {
        if (p->type == T_I8 && !p->filler) return false;
        p->type = T_I8;
        p->filler = 0;
        return true;
    }
    if (!is_plain(r->m, p->type) || !is_plain(r->m, type)) return give_up(s);
    if (filler || !p->filler) return false;
    p->type = type;
    p->filler = 0;
    return true;
}

// Makes room for a use of some bytes of the slot. True when that changed anything.
//
// Where uses overlap, integers give way: those of a few bytes are put into and taken out of the larger one they are
// bytes of, and one that is read over several floats or addresses is put together from them.
bool add_part(Rebuild* r, Slot* s, u64 offset, u64 size, TypeId type, bool filler) {
    const Module* m = r->m;
    const bool whole = m->types.data[type].kind != TY_INT || size > 8;
    u64 from = offset, to = offset + size;  // what the fillers in the way took up
    u32 over = 0, within = 0, wholes = 0;
    Part around = {};  // a part that has all of the bytes and more
    u64 low = offset, high = offset + size;
    for (Part& p : s->parts) {
        if (!overlaps(p, offset, size)) continue;
        if (p.offset == offset && p.size == size) return add_same(r, s, &p, type, filler, whole);
        if ((type != T_I1 && !is_plain(m, type)) || (p.type != T_I1 && !is_plain(m, p.type))) return give_up(s);
        if (p.filler) {
            from = min_of<u64>(from, p.offset);
            to = max_of<u64>(to, end_of(p));
            continue;
        }
        over++;
        wholes += p.whole;
        low = min_of<u64>(low, p.offset);
        high = max_of<u64>(high, end_of(p));
        if (p.offset >= offset && end_of(p) <= offset + size && (size <= 8 || (p.size <= 8 && (p.offset - offset) % p.size == 0))) within++;
        if (p.offset <= offset && end_of(p) >= offset + size) around = p;
    }
    if (filler) {
        const bool changed = keep_bits(s, offset, size);
        return fill_gaps(r, s, offset, size) || changed;
    }
    auto remove = [&](u64 at, u64 end, bool only_fillers) {
        u32 kept = 0;
        for (u32 k = 0; k < s->parts.count; k++) {
            const Part p = s->parts.data[k];
            if (!overlaps(p, at, end - at) || (only_fillers && !p.filler)) s->parts.data[kept++] = p;
        }
        s->parts.truncate(kept);
    };
    if (over == 0) {
        remove(offset, offset + size, true);
        push_part(r, s, offset, size, type, false, whole);
        fill_gaps(r, s, from, to - from);
        return true;
    }
    if (!whole && !wholes) {
        if (around.size) return false;
        u64 bytes = size;
        while (bytes < 8 && low / bytes != (high - 1) / bytes) bytes *= 2;
        low = low / bytes * bytes;
        if (low + bytes >= high && low + bytes <= s->size) {
            remove(low, low + bytes, false);
            add_part(r, s, low, bytes, int_of_size(bytes), false);
            fill_gaps(r, s, from, to - from);
            return true;
        }
    } else if (whole && !wholes && around.size) {
        remove(around.offset, end_of(around), false);
        push_part(r, s, offset, size, type, false, true);
        fill_gaps(r, s, around.offset, around.size);
        return true;
    } else if (whole && within == over && (!wholes || size == 16)) {
        remove(offset, offset + size, false);
        push_part(r, s, offset, size, size <= 8 ? int_of_size(size) : type, false, true);
        fill_gaps(r, s, from, to - from);
        return true;
    }
    const bool changed = keep_bits(s, offset, size);
    return fill_gaps(r, s, offset, size) || changed;
}

// Whether a value of these bytes can be put together from the parts they are in, and be taken apart into them.
bool can_touch(const Rebuild* r, const Slot* s, u64 offset, u64 size, TypeId type) {
    u64 bytes = 0;
    for (const Part& p : s->parts) {
        if (!overlaps(p, offset, size)) continue;
        const u64 low = max_of<u64>(offset, p.offset), high = min_of<u64>(offset + size, end_of(p)), part = high - low;
        bytes += part;
        if (p.offset == offset && p.size == size) continue;
        if ((type != T_I1 && !is_plain(r->m, type) && !is_odd(r->m, type)) || (p.type != T_I1 && !is_plain(r->m, p.type))) return false;
        if (is_odd(r->m, type) && p.size > 8) return false;
        if (size <= 8 && p.size <= 8) continue;
        // One of them is a vector, and what is shared an element of it.
        if ((size > 8 && (size != 16 || r->m->types.data[type].kind != TY_VECTOR)) || (p.size > 8 && (p.size != 16 || r->m->types.data[p.type].kind != TY_VECTOR))) return false;
        if (part > 8 || !is_pow2(part) || (low - offset) % part != 0 || (low - p.offset) % part != 0) return false;
    }
    return bytes == size;
}

// Makes room for a use of an integer of 3, 5, 6 or 7 bytes: they are some of those of one of 4 or 8, or, where the slot
// has none, of two or three.
void add_odd(Rebuild* r, Slot* s, u64 offset, u64 size) {
    const u64 around = size > 4 ? 8 : 4, low = offset / around * around;
    if (low + around >= offset + size && low + around <= s->size) {
        add_part(r, s, low, around, int_of_size(around), false);
        return;
    }
    for (u64 at = offset; at < offset + size && s->split;) {
        u64 bytes = 4;
        while (at % bytes != 0 || at + bytes > offset + size) bytes /= 2;
        add_part(r, s, at, bytes, int_of_size(bytes), false);
        at += bytes;
    }
}

void find_access(Rebuild* r, u32 i, u32 place, Operand address, u8 kind) {
    if (!is_value(address)) return;
    u32 root = r->root[op_payload(address) - 1];
    if (!root) return;
    Slot* s = &r->slots.data[root - 1];
    i64 at = r->at[op_payload(address) - 1];
    const Inst& inst = r->in.insts[i];
    if (kind == AC_LOAD || (inst.flags & (MEM_VOLATILE | MEM_ORDER))) s->read = 1;
    if (at == ANYWHERE) s->somewhere = 1;
    const bool odd = is_odd(r->m, inst.type);
    bool members = has_members(r->m, inst.type);
    // (Constants of such types are not taken apart, but for those that are zero or nothing.)
    if (members && kind == AC_STORE && op_kind(inst.a) == OPK_CONST && op_payload(inst.a) != C_ZERO && !is_undef(r->m, inst.a)) members = false;
    if (at == ANYWHERE || (inst.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS)) || (!odd && !members && !fills_its_bytes(r->m, inst.type))) {
        s->split = 0;
        return;
    }
    u64 size = type_store_size(r->m, inst.type);
    if (at < 0 || static_cast<u64>(at) + size > s->size) {
        s->split = 0;
        return;
    }
    if (s->split && odd) add_odd(r, s, static_cast<u64>(at), size);
    else visit_members(r->m, inst.type, [&](u64 offset, u64 bytes, TypeId type, u32) {
        if (s->split) add_part(r, s, static_cast<u64>(at) + offset, bytes, type, false);
    });
    r->accesses.push(Access{i, place, root, kind});
}

void escape(Rebuild* r, u32 i, u32 place, Operand o) {
    if (!is_value(o) || !r->root[op_payload(o) - 1]) return;
    Slot* s = &r->slots.data[r->root[op_payload(o) - 1] - 1];
    if (!s->escaped) s->escape_place = s->leave_place = OPT_NONE;
    u32* first = r->leaves[place] ? &s->leave_place : &s->escape_place;
    u32* inst = r->leaves[place] ? &s->leave_inst : &s->escape_inst;
    if (place < *first || (place == *first && i < *inst)) {
        *first = place;
        *inst = i;
    }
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
    if (from) r->slots.data[from - 1].read = 1;
    Copy c = {};
    c.inst = i;
    c.is_set = intrinsic == I_MEMSET;
    i64 size = 0, is_volatile = 0, value = 0;
    bool known = int_value(r->m, args[2].value, args[2].type, &size) && size >= 0 && int_value(r->m, args[3].value, T_I1, &is_volatile) && !is_volatile;
    if (c.is_set) known &= int_value(r->m, args[1].value, T_I8, &value);
    c.size = static_cast<u64>(size);
    c.value = static_cast<u64>(value) & 0xFF;
    if (to && (!int_value(r->m, args[3].value, T_I1, &is_volatile) || is_volatile)) r->slots.data[to - 1].read = 1;
    auto end = [&](u32 root, Operand o, u32* slot, u64* at) {
        if (!root) return;
        Slot* s = &r->slots.data[root - 1];
        i64 offset = r->at[op_payload(o) - 1];
        if (offset == ANYWHERE) s->somewhere = 1;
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

// From which places all ways leave the function by an exception, or end the program.
// (Backwards in the order: a loop is not known to be such a place, which is safe.)
void find_leaving(Rebuild* r) {
    r->leaves = push_array_zero<u8>(r->scratch, r->g.n);
    for (u32 b = r->g.n; b-- > 0;) {
        const u8 end = block_end(r->in, r->g.order.data[b]).op;
        if (end != OP_CLEANUPRET && end != OP_UNREACHABLE && end != OP_BR && end != OP_CONDBR && end != OP_SWITCH && end != OP_INVOKE) continue;
        bool all = true;
        for (u32 k = r->g.first_succ[b]; k < r->g.first_succ[b + 1]; k++) all &= r->leaves[r->g.succs[k]] != 0;
        r->leaves[b] = all;
    }
}

// Which addresses are of which slot, and what is done with them.
void find_uses(Rebuild* r) {
    Opt* o = r->o;
    Module* m = r->m;
    const View& v = r->in;
    for (u32 b = 0; b < r->g.n; b++) {
        const Block& block = v.blocks[r->g.order.data[b]];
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
                    if (inst.sub) break;
                    escape(r, i, b, inst.a);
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
                            break;
                        }
                        const GepStep step = gep_step(m, &t, k, index);
                        at += step.at + index * static_cast<i64>(step.size);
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
                    each_operand(v.extra, &inst, [&](Operand* slot) { escape(r, i, b, *slot); });
                    break;
            }
        }
    }
    // What a phi is given by an edge that closes a loop is made further down: only now is it known to be an address in a slot.
    for (u32 b = 0; b < r->g.n; b++) {
        bool loops = false;
        for (u32 k = r->g.first_pred[b]; k < r->g.first_pred[b + 1]; k++) loops |= r->g.preds[k] >= b;
        const Block& block = v.blocks[r->g.order.data[b]];
        for (u32 i = block.first_inst; loops && i < block.first_inst + block.inst_count && v.insts[i].op == OP_PHI; i++) {
            each_operand(v.extra, &v.insts[i], [&](Operand* slot) { escape(r, i, b, *slot); });
        }
    }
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
    // Whether the bytes of a copy can be moved one part, or one integer of a part, at a time.
    auto moves = [&](const Slot* s, u64 at, const Slot* other, u64 other_at, u64 size) {
        for (const Part& p : s->parts) {
            if (!overlaps(p, at, size)) continue;
            const u64 low = max_of<u64>(at, p.offset), bytes = min_of<u64>(at + size, end_of(p)) - low;
            const bool all = bytes == p.size;
            if (!all && (bytes > 8 || !is_pow2(bytes) || !can_touch(r, s, low, bytes, int_of_size(bytes)))) return false;
            if (other && !can_touch(r, other, low - at + other_at, bytes, all ? p.type : int_of_size(bytes))) return false;
        }
        return true;
    };
    // A bool copied to or from what is not one.
    auto bools = [&](const Slot* from, u64 from_at, Slot* to, u64 to_at, u64 size) {
        bool changed = false;
        for (Part& p : to->parts) {
            if (p.type != T_I1 || p.offset < to_at || p.offset >= to_at + size) continue;
            for (const Part& q : from->parts) {
                if (overlaps(q, p.offset - to_at + from_at, 1) && q.type != T_I1) p.type = T_I8;
            }
            changed |= p.type != T_I1;
        }
        return changed;
    };
    bool changed = true;
    for (u32 round = 0; round < 32 && changed; round++) {
        changed = false;
        for (const Copy& c : r->copies) {
            Slot *to = slot(c.to), *from = slot(c.from);
            if (to && from) {
                changed |= share(to, c.to_at, from, c.from_at, c.size);
                if (to->split && from->split) changed |= share(from, c.from_at, to, c.to_at, c.size);
            }
            if (c.is_set && c.value && to) {
                for (const Part& p : to->parts) {
                    if (overlaps(p, c.to_at, c.size) && (p.size > 8 || r->m->types.data[p.type].kind == TY_VECTOR || p.type == T_HALF)) changed |= give_up(to);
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
        if (changed) continue;
        for (const Copy& c : r->copies) {
            Slot *to = slot(c.to), *from = slot(c.from);
            if (to && from) {
                changed |= bools(from, c.from_at, to, c.to_at, c.size);
                changed |= bools(to, c.to_at, from, c.from_at, c.size);
            }
            if ((to && !moves(to, c.to_at, from, c.from_at, c.size)) || (from && !moves(from, c.from_at, to, c.to_at, c.size))) {
                if (to) changed |= give_up(to);
                if (from) changed |= give_up(from);
            }
        }
        for (const Access& a : r->accesses) {
            if (a.kind == AC_COPY) continue;
            Slot* s = slot(a.slot);
            const Inst& inst = r->in.insts[a.inst];
            const u64 at = static_cast<u64>(r->at[op_payload(a.kind == AC_LOAD ? inst.a : inst.b) - 1]);
            visit_members(r->m, inst.type, [&](u64 offset, u64 bytes, TypeId type, u32) {
                if (s && s->split && !can_touch(r, s, at + offset, bytes, type)) changed |= give_up(s);
            });
        }
    }
    if (changed) {
        for (Slot& s : r->slots) s.split = 0;
    }
    r->part_types.init(r->scratch, r->slots.count);
    for (Slot& s : r->slots) {
        if (!s.split) continue;
        s.first_part = r->part_types.count;
        for (const Part& p : s.parts) r->part_types.push(p.type);
        for (u32 k = 0; r->var_in && k < s.parts.count; k++) r->slot_of.push(static_cast<u32>(&s - r->slots.data));
    }
}

// Calls visit(part, whether all of it is) for the slot's parts that have bytes of a range.
template <class Visit>
void visit_parts(const Rebuild* r, u32 slot, u64 at, u64 size, Visit visit) {
    if (!slot || !r->slots.data[slot - 1].split) return;
    const Slot& s = r->slots.data[slot - 1];
    for (u32 k = 0; k < s.parts.count; k++) {
        const Part& p = s.parts.data[k];
        if (overlaps(p, at, size)) visit(s.first_part + k, p.offset >= at && end_of(p) <= at + size);
    }
}

// Where a part has different values by the way a block was come from, and is used after.
void place_phis(Rebuild* r) {
    u32 parts = r->part_types.count, n = r->g.n;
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
        auto use = [&](u32 part, bool) {
            if (defined[part] == a.place + 1 || used[part] == a.place + 1) return;
            used[part] = a.place + 1;
            uses.push(Event{part, a.place});
        };
        auto define = [&](u32 part, bool all) {
            if (!all) use(part, false);  // (the rest of it stays)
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
        const Inst& inst = r->in.insts[a.inst];
        const u64 at = static_cast<u64>(r->at[op_payload(a.kind == AC_LOAD ? inst.a : inst.b) - 1]);
        visit_members(r->m, inst.type, [&](u64 offset, u64 bytes, TypeId, u32) {
            if (a.kind == AC_LOAD) visit_parts(r, a.slot, at + offset, bytes, use);
            else visit_parts(r, a.slot, at + offset, bytes, define);
        });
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
        for (u32 k = r->g.first_pred[b]; k < r->g.first_pred[b + 1]; k++) {
            for (u32 p = r->g.preds[k]; p != r->g.idom[b]; p = r->g.idom[p]) {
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
            for (u32 k = r->g.first_pred[b]; k < r->g.first_pred[b + 1]; k++) {
                u32 p = r->g.preds[k];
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
    r->sides.push(Side{r->here, 0, 0, 0});
    return body_put(r->out, inst, r->loc);
}

Operand known_now(const Rebuild* r, Operand o) {
    if (!is_value(o)) return o;
    u8 truth = r->sides.data[op_payload(o) - 1].truth;
    return truth ? op_imm(truth - 1) : o;
}
Operand get(const Rebuild* r, Operand o) {
    if (!is_value(o)) return op_kind(o) == OPK_CONST ? one_constant(r->o, o) : o;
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

Operand load_whole(Rebuild* r, const Inst& inst);
Operand choose_lanes(Rebuild* r, const Inst& inst);
Operand turn_signs(Rebuild* r, const Inst& inst);

Operand make(Rebuild* r, u8 op, TypeId type, Operand a, Operand b);

// Some bits of a number that are moved down only to be compared with a constant ("flags.waiting == 0", of a bit-field):
// they are compared where they are. The comparison is the last instruction, and is written again.
bool compare_in_place(Rebuild* r, u32 at) {
    Body* out = r->out;
    Module* m = r->m;
    const Inst cmp = out->insts.data[at];
    if (cmp.op != OP_ICMP || (cmp.sub != P_EQ && cmp.sub != P_NE) || !is_value(cmp.a) || m->types.data[cmp.type].kind != TY_INT) return false;
    const Inst masked = out->insts.data[op_payload(cmp.a) - 1];
    if (masked.op != OP_AND || !is_value(masked.a)) return false;
    const Inst shifted = out->insts.data[op_payload(masked.a) - 1];
    i64 wanted = 0, mask = 0, by = 0;
    if (shifted.op != OP_LSHR || !int_value(m, cmp.b, cmp.type, &wanted) || !int_value(m, masked.b, cmp.type, &mask) || !int_value(m, shifted.b, cmp.type, &by)) return false;
    // (Both have to fit the instruction.)
    if (mask <= 0 || by <= 0 || by > 31 || mask > (i64{INT32_MAX} >> by) || (wanted & ~mask)) return false;
    if (!opt_may(r->o, OPT_FOLD)) return false;
    body_truncate(out, at);
    r->sides.truncate(at);
    const Operand in_place = make(r, OP_AND, cmp.type, shifted.a, int_operand(m, cmp.type, mask << by));
    Inst again = cmp;
    again.a = in_place;
    again.b = int_operand(m, cmp.type, wanted << by);
    put(r, again);
    return true;
}

// What `o` is the remainder of when divided by a power of two, `by`, with a sign: a division, or what one was written as
// (`write_remainder`). 0 when it is not one.
Operand remainder_of(const Rebuild* r, Operand o, TypeId t, i64* by) {
    const Inst* insts = r->out->insts.data;
    if (!is_value(o) || r->m->types.data[t].kind != TY_INT) return 0;
    const Inst& x = insts[op_payload(o) - 1];
    if (x.op == OP_SREM && int_value(r->m, x.b, t, by) && *by > 1 && is_pow2(static_cast<u64>(*by))) return x.a;
    if (x.op != OP_SUB || !is_value(x.b)) return 0;
    const Inst& whole = insts[op_payload(x.b) - 1];
    i64 up = 0;
    if (whole.op != OP_SHL || !is_value(whole.a) || !int_value(r->m, whole.b, t, &up)) return 0;
    const Inst& quotient = insts[op_payload(whole.a) - 1];
    return quotient.op == OP_SDIV && quotient.a == x.a && int_value(r->m, quotient.b, t, by) && *by > 1 && up == std::countr_zero(static_cast<u64>(*by)) && up < 63 ? x.a : 0;
}

// A remainder that is less than nothing where the number is, and that is only compared with zero or shifted by, is some of
// the number's bits: as many as no shift is by fewer than none ("1 << (index % 32)"), or by "32 - index % 32". The last instruction, written again.
bool use_low_bits(Rebuild* r, u32 at) {
    Body* out = r->out;
    Module* m = r->m;
    Inst inst = out->insts.data[at];
    const TypeId t = inst.type;
    const bool compares = inst.op == OP_ICMP;
    i64 by = 0, value = 0;
    if (compares && ((inst.sub != P_EQ && inst.sub != P_NE) || !int_value(m, inst.b, t, &value) || value != 0)) return false;
    Operand* where = compares ? &inst.a : &inst.b;
    if (!is_value(*where) || m->types.data[t].kind != TY_INT) return false;
    Operand of = remainder_of(r, *where, t, &by);
    bool turned = false;
    if (!of && !compares) {
        const Inst& from = out->insts.data[op_payload(*where) - 1];
        const u32 bits = int_bits(m, t);
        if (from.op != OP_SUB || !int_value(m, from.a, t, &value) || value != static_cast<i64>(bits) || (bits != 32 && bits != 64)) return false;
        of = remainder_of(r, from.b, t, &by);
        if (by != value) return false;
        turned = true;
    }
    if (!of || by > i64{1} << 30 || !opt_may(r->o, OPT_FOLD)) return false;
    body_truncate(out, at);
    r->sides.truncate(at);
    if (turned) of = make(r, OP_SUB, t, op_imm(0), of);
    *where = make(r, OP_AND, t, of, int_operand(m, t, by - 1));
    put(r, inst);
    return true;
}

// Two tests of one number of which both, or one, must hold, as in "c >= '0' && c <= '9'", where no branch is between them:
// one test. The instruction that joins them is the last, and the test takes its place.
bool join_tests(Rebuild* r, u32 at) {
    Body* out = r->out;
    Module* m = r->m;
    const Inst joins = out->insts.data[at];
    if (joins.type != T_I1 || !is_value(joins.a) || !is_value(joins.b)) return false;
    const Inst tests[2] = {out->insts.data[op_payload(joins.a) - 1], out->insts.data[op_payload(joins.b) - 1]};
    const TypeId t = tests[0].type;
    if (tests[0].op != OP_ICMP || tests[1].op != OP_ICMP || t != tests[1].type || m->types.data[t].kind != TY_INT) return false;
    const u32 bits = width_of(m, t);
    if (bits < 8 || bits > 64) return false;
    // Of "both" it is the numbers for which one of the two does not hold that are looked at.
    const bool one = joins.op == OP_OR;
    const u64 mask = mask_of(bits);
    Operand x[2] = {};
    u64 first[2] = {}, count[2] = {};
    bool zero = true;
    for (u32 k = 0; k < 2; k++) {
        i64 with = 0, more = 0;
        if (!is_value(tests[k].a) || !int_value(m, tests[k].b, t, &with)) return false;
        zero &= with == 0 && tests[k].sub == (one ? P_NE : P_EQ);
        numbers_of(tests[k].sub, static_cast<u64>(with) & mask, bits, one, &first[k], &count[k]);
        x[k] = tests[k].a;
        const Inst& sum = out->insts.data[op_payload(x[k]) - 1];
        if (sum.op != OP_ADD || !int_value(m, sum.b, t, &more)) continue;
        x[k] = sum.a;
        first[k] = (first[k] - static_cast<u64>(more)) & mask;
    }
    u64 start = 0, together = 0, bit = 0;
    if (zero && bits <= 64 && (x[0] != x[1] || tests[0].a != tests[1].a)) {
        start = 1, together = mask;  // (any bit of either)
    } else if (x[0] != x[1]) {
        return false;
    } else if (!one_row(first, count, mask, &start, &together)) {
        // Two rows of the same length that one bit of the number tells apart, as capitals and small letters.
        bit = first[0] ^ first[1];
        start = first[0] & ~bit;
        together = count[0];
        if (count[0] != count[1] || !is_pow2(bit) || !together || together > bit || (start & bit) || ((start ^ (start + together - 1)) & ~(bit - 1))) return false;
        if (bits == 64 && bit > INT32_MAX) return false;
    }
    if (!opt_may(r->o, OPT_FOLD)) return false;
    body_truncate(out, at);
    r->sides.truncate(at);
    auto number = [&](u64 n) { return int_operand(m, t, static_cast<i64>(n)); };
    Inst test = make_inst(OP_ICMP, t, x[0], 0);
    if (zero && start == 1 && together == mask) {
        test.a = make(r, OP_OR, t, tests[0].a, tests[1].a);
        test.sub = P_NE;
        test.b = op_imm(0);
    } else {
        if (bit) test.a = make(r, OP_AND, t, test.a, number(~bit));
        if (u64 with = 0; row_question(start, together, mask, &test.sub, &with)) {
            test.b = number(with);
        } else {
            test.a = make(r, OP_ADD, t, test.a, number(0 - start));
            test.sub = P_ULT;
            test.b = number(together);
        }
    }
    if (!one) test.sub = opposite(test.sub);
    put(r, test);
    return true;
}

// Two tests that are widened and then joined: joined first. The instruction that joins them is the last.
bool join_bits(Rebuild* r, u32 at) {
    Body* out = r->out;
    const Inst joins = out->insts.data[at];
    if (joins.type == T_I1 || !is_value(joins.a) || !is_value(joins.b)) return false;
    const Inst x = out->insts.data[op_payload(joins.a) - 1], y = out->insts.data[op_payload(joins.b) - 1];
    if (x.op != OP_ZEXT || y.op != OP_ZEXT || x.b != T_I1 || y.b != T_I1 || !opt_may(r->o, OPT_FOLD)) return false;
    body_truncate(out, at);
    r->sides.truncate(at);
    const Operand both = make(r, joins.op, T_I1, x.a, y.a);
    put(r, make_inst(OP_ZEXT, joins.type, both, T_I1));
    return true;
}

// Some bits of a number that was cut off and is widened again, the last instruction: cut off where it is wanted, if at all. Then the mask
// is seen by what follows, as the next one with a bit-field.
bool widen_mask(Rebuild* r, u32 at) {
    Body* out = r->out;
    Module* m = r->m;
    const Inst wide = out->insts.data[at];
    const u32 bits = int_bits(m, wide.type), narrow = int_bits(m, wide.b);
    i64 mask = 0;
    if (!is_value(wide.a) || !bits || bits > 64 || !narrow) return false;
    const Inst masked = out->insts.data[op_payload(wide.a) - 1];
    if (masked.op != OP_AND || !is_value(masked.a) || !int_value(m, masked.b, wide.b, &mask)) return false;
    const Inst cut = out->insts.data[op_payload(masked.a) - 1];
    if (cut.op != OP_TRUNC || !int_bits(m, cut.b) || int_bits(m, cut.b) < bits || int_bits(m, cut.b) > 64 || !opt_may(r->o, OPT_FOLD)) return false;
    body_truncate(out, at);
    r->sides.truncate(at);
    const Operand of = cut.b == wide.type ? cut.a : make(r, OP_TRUNC, wide.type, cut.a, cut.b);
    put(r, make_inst(OP_AND, wide.type, of, int_operand(m, wide.type, static_cast<i64>(static_cast<u64>(mask) & mask_of(narrow)))));
    return true;
}

// A small number without a sign and a constant, added and then widened, the last instruction: "Digit - '0'" as part of a longer one. The
// sum goes over no end, so the number is what is widened, which it is already where it was loaded.
bool widen_first(Rebuild* r, u32 at) {
    Body* out = r->out;
    Module* m = r->m;
    const Inst wide = out->insts.data[at];
    const u32 bits = int_bits(m, wide.type), narrow = int_bits(m, wide.b);
    i64 more = 0;
    if (!is_value(wide.a) || bits > 64 || narrow < 16) return false;
    const Inst sum = out->insts.data[op_payload(wide.a) - 1];
    if (sum.op != OP_ADD || !is_value(sum.a) || !int_value(m, sum.b, wide.b, &more) || more >= i64{1} << (narrow - 2) || (wide.op == OP_ZEXT && more < 0)) return false;
    const Inst small = out->insts.data[op_payload(sum.a) - 1];
    if (small.op != OP_ZEXT || !int_bits(m, small.b) || int_bits(m, small.b) > narrow - 2 || !opt_may(r->o, OPT_FOLD)) return false;
    body_truncate(out, at);
    r->sides.truncate(at);
    Inst added = make_inst(OP_ADD, wide.type, make(r, OP_ZEXT, wide.type, small.a, small.b), int_operand(m, wide.type, more));
    added.flags = F_NSW;
    put(r, added);
    return true;
}

// "(x | some) & others", the last instruction, as "(x & others) | (some & others)": constants that follow each other,
// as where one bit-field after another is written, then come together.
bool mask_first(Rebuild* r, u32 at) {
    Body* out = r->out;
    Module* m = r->m;
    const Inst masked = out->insts.data[at];
    i64 others = 0, some = 0;
    if (masked.op != OP_AND || !is_value(masked.a) || m->types.data[masked.type].kind != TY_INT || !int_value(m, masked.b, masked.type, &others)) return false;
    const Inst joined = out->insts.data[op_payload(masked.a) - 1];
    if (joined.op != OP_OR || !int_value(m, joined.b, masked.type, &some) || !opt_may(r->o, OPT_FOLD)) return false;
    body_truncate(out, at);
    r->sides.truncate(at);
    const Operand kept = make(r, OP_AND, masked.type, joined.a, masked.b);
    put(r, make_inst(OP_OR, masked.type, kept, int_operand(m, masked.type, some & others)));
    return true;
}

// Some bits of each of a few numbers and some that are always set, all joined.
constexpr u32 MOST_MASKED = 8;
struct Masked {
    Operand of[MOST_MASKED];
    u64 bits[MOST_MASKED];
    u64 set;
    u32 count, ors, ands;
    u32 steps;  // values left to look at
    bool gone;  // one of the numbers was not needed
};

// Adds the bits `wanted` of `o` to `all`; false when that is more than it can say. A number that none of them can be set in is left out.
bool add_masked(const Rebuild* r, Masked* all, Operand o, TypeId t, u64 wanted) {
    i64 v = 0;
    if (int_value(r->m, o, t, &v)) {
        all->set |= static_cast<u64>(v) & wanted;
        return true;
    }
    if (all->steps == 0) return false;
    all->steps--;
    const Inst* x = is_value(o) ? &r->out->insts.data[op_payload(o) - 1] : nullptr;
    if (x && x->op == OP_AND && int_value(r->m, x->b, t, &v)) {
        all->ands++;
        return add_masked(r, all, x->a, t, wanted & static_cast<u64>(v));
    }
    if (x && x->op == OP_OR) {
        all->ors++;
        return add_masked(r, all, x->a, t, wanted) && add_masked(r, all, x->b, t, wanted);
    }
    if ((opt_bits_of(r->o, r->out, o, t) & wanted) == 0) {
        all->gone = true;
        return true;
    }
    u32 k = 0;
    while (k < all->count && all->of[k] != o) k++;
    if (k == MOST_MASKED) return false;
    if (k == all->count) all->of[all->count++] = o;
    all->bits[k] |= wanted;
    return true;
}

// One bit-field after another written to a number, or copied from one to another, the last instruction: all of them at once, and what was there
// before goes when each of its bits is written over.
bool join_masks(Rebuild* r, u32 at) {
    Body* out = r->out;
    Module* m = r->m;
    const Inst joins = out->insts.data[at];
    const TypeId t = joins.type;
    const u32 bits = m->types.data[t].kind == TY_INT ? static_cast<u32>(m->types.data[t].count) : 0;
    if (bits < 8 || bits > 64 || !is_value(joins.a) || (!is_value(joins.b) && joins.op != OP_AND)) return false;
    Masked all = {};
    all.steps = 32;
    if (!add_masked(r, &all, op_value(at + 1), t, mask_of(bits)) || all.ors < (joins.op == OP_AND ? 1u : 2u) || all.count == 0) return false;
    // (Only for fewer instructions than there are. Some of those may have another use and stay, so many are only joined where a number goes.)
    u32 made = all.count - 1 + (all.set != 0);
    bool whole[MOST_MASKED] = {};
    for (u32 k = 0; k < all.count; k++) {
        whole[k] = (opt_bits_of(r->o, out, all.of[k], t) & ~all.bits[k]) == 0;
        made += !whole[k];
    }
    if (made >= all.ors + all.ands || (all.count > 2 && !all.gone) || !opt_may(r->o, OPT_FOLD)) return false;
    body_truncate(out, at);
    r->sides.truncate(at);
    // (The last one is put as it is: whoever asked looks at it further.)
    Operand value = 0;
    for (u32 k = 0; k < all.count; k++) {
        const bool last = k + 1 == all.count && !all.set;
        const Inst some = make_inst(OP_AND, t, all.of[k], int_operand(m, t, static_cast<i64>(whole[k] ? mask_of(bits) : all.bits[k])));
        if (last && !value) {
            put(r, some);
            return true;
        }
        const Operand one = whole[k] ? some.a : make(r, OP_AND, t, some.a, some.b);
        if (last) put(r, make_inst(OP_OR, t, value, one));
        else value = value ? make(r, OP_OR, t, value, one) : one;
    }
    if (all.set) put(r, make_inst(OP_OR, t, value, int_operand(m, t, static_cast<i64>(all.set))));
    return true;
}

bool named(const Module* m, u32 symbol, const char* prefix) {
    Str name = symbol_name(m, symbol);
    u64 n = strlen(prefix);
    return name.len >= n && memcmp(name.data, prefix, n) == 0;
}

// Which bytes of a number the bytes of another are, as far as shifts and masks tell.
struct Bytes {
    Operand from;
    TypeId type;   // of `from`
    u32 count;
    u8 at[8];      // from the lowest: which byte of `from`, or NO_BYTE for a zero
};
constexpr u8 NO_BYTE = 0xFF;
constexpr u32 MOST_BYTE_STEPS = 128;  // values looked at for one number

bool same_bytes(const Module* m, TypeId t) { return m->types.data[t].kind == TY_INT && m->types.data[t].count <= 64 && m->types.data[t].count % 8 == 0; }

Bytes find_bytes(const Rebuild* r, Operand o, TypeId t, u32* steps) {
    const Module* m = r->m;
    const u32 count = width_of(m, t) / 8;
    Bytes own = {o, t, count, {}};
    for (u32 k = 0; k < count; k++) own.at[k] = static_cast<u8>(k);
    if (!is_value(o) || *steps == 0) return own;
    --*steps;
    const Inst& inst = r->out->insts.data[op_payload(o) - 1];
    i64 by = 0;
    Bytes b = {};
    // Bytes `down` further down, with zeroes from above; or up.
    auto moved = [&](const Bytes& x, i64 down) {
        Bytes y = x;
        y.count = count;
        for (u32 k = 0; k < count; k++) {
            const i64 from = k + down;
            y.at[k] = from >= 0 && from < x.count ? x.at[from] : NO_BYTE;
        }
        return y;
    };
    switch (inst.op) {
        case OP_SHL: case OP_LSHR:
            if (!int_value(m, inst.b, t, &by) || by < 0 || by % 8 || by >= count * 8) return own;
            return moved(find_bytes(r, inst.a, t, steps), inst.op == OP_SHL ? -by / 8 : by / 8);
        case OP_ASHR:
            if (!int_value(m, inst.b, t, &by) || by < 0 || by % 8 || by >= count * 8) return own;
            b = find_bytes(r, inst.a, t, steps);
            return b.at[count - 1] == NO_BYTE ? moved(b, by / 8) : own;
        case OP_ZEXT: case OP_TRUNC:
            return same_bytes(m, inst.b) ? moved(find_bytes(r, inst.a, inst.b, steps), 0) : own;
        case OP_AND:
            if (!int_value(m, inst.b, t, &by)) return own;
            for (u32 k = 0; k < count; k++) {
                const u8 mask = static_cast<u8>(static_cast<u64>(by) >> (8 * k));
                if (mask != 0 && mask != 0xFF) return own;
            }
            b = find_bytes(r, inst.a, t, steps);
            for (u32 k = 0; k < count; k++) {
                if (!(static_cast<u64>(by) >> (8 * k) & 0xFF)) b.at[k] = NO_BYTE;
            }
            return b;
        case OP_OR: {
            // (The second is one byte, as a rule, and says whether the rest is worth a look.)
            if (!is_value(inst.a) || !is_value(inst.b)) return own;
            b = find_bytes(r, inst.b, t, steps);
            const Bytes a = find_bytes(r, inst.a, t, steps);
            if (a.from != b.from) return own;
            for (u32 k = 0; k < count; k++) {
                if (a.at[k] != NO_BYTE && b.at[k] != NO_BYTE) return own;
                if (b.at[k] == NO_BYTE) b.at[k] = a.at[k];
            }
            return b;
        }
        case OP_CALL: {
            // (A rotation, by which two bytes at a time are moved.)
            const CallWords* call = call_words(r->out->extra.data, inst);
            const CallArg* args = call_args(r->out->extra.data, inst);
            if (!(callee_flags(r->o, call) & SYM_INTRINSIC) || !named(m, op_payload(call->callee), "llvm.fshl.") || args[0].value != args[1].value || !int_value(m, args[2].value, t, &by) || by < 0 || by % 8) return own;
            b = find_bytes(r, args[0].value, t, steps);
            const Bytes x = b;
            for (u32 k = 0; k < count; k++) b.at[(k + static_cast<u32>(by) / 8) % count] = x.at[k];
            return b;
        }
        default: return own;
    }
}

// Whether bytes are those of a number from the last to the first, or a part of them and nothing else.
bool goes_backwards(const Bytes& b, bool all) {
    for (u32 k = 0; k < b.count; k++) {
        if (b.at[k] == NO_BYTE ? all : b.at[k] != b.count - 1 - k) return false;
    }
    return true;
}

// Bits that are moved around as the last instruction puts them together, as hashes and ciphers do it and readers of
// files from other machines: one instruction of the processor's. The call of LLVM's function for it takes its place.
bool move_bits(Rebuild* r, u32 at) {
    Body* out = r->out;
    Module* m = r->m;
    const Inst inst = out->insts.data[at];
    const u32 bits = m->types.data[inst.type].kind == TY_INT ? width_of(m, inst.type) : 0;
    Operand x = 0, by = 0;
    if (inst.op == OP_TRUNC) {
        if (bits != 16 || !is_value(inst.a) || out->insts.data[op_payload(inst.a) - 1].op != OP_OR || !same_bytes(m, inst.b)) return false;
    } else if ((bits != 16 && bits != 32 && bits != 64) || !is_value(inst.a) || !is_value(inst.b)) {
        return false;
    } else if (bits != 16) {
        Inst up = out->insts.data[op_payload(inst.a) - 1], down = out->insts.data[op_payload(inst.b) - 1];
        if (up.op == OP_LSHR) {
            const Inst first = up;
            up = down;
            down = first;
        }
        i64 k = 0, l = 0;
        if (up.op == OP_SHL && down.op == OP_LSHR && up.a == down.a && int_value(m, up.b, inst.type, &k) && int_value(m, down.b, inst.type, &l) && k > 0 && l > 0 && k + l == bits) {
            x = up.a;
            by = up.b;
        }
    }
    TypeId from = inst.type;
    // (Two bytes at a time that change places may be the last step of a number turned around.)
    if (!x || by == op_imm(16)) {
        u32 steps = MOST_BYTE_STEPS;
        if ((inst.op == OP_OR && goes_backwards(find_bytes(r, inst.b, inst.type, &steps), false)) || inst.op == OP_TRUNC) {
            const Bytes b = find_bytes(r, op_value(at + 1), inst.type, &steps);
            if (goes_backwards(b, true) && m->types.data[b.type].count >= bits) {
                x = b.from;
                from = b.type;
                by = 0;
            }
        }
        if (!x) return false;
    }
    if (!opt_may(r->o, OPT_FOLD)) return false;
    body_truncate(out, at);
    r->sides.truncate(at);
    if (from != inst.type) x = make(r, OP_TRUNC, inst.type, x, from);
    CallWords words = {};
    words.callee = op_global(intrinsic_symbol(r->o, by ? "fshl" : "bswap", inst.type, by ? 3 : 1));
    words.arg_count = by ? 3 : 1;
    const u32 first = out->extra.count;
    out->extra.append(reinterpret_cast<const u32*>(&words), CALL_WORDS);
    const CallArg args[3] = {{x, inst.type, 0}, {x, inst.type, 0}, {by, inst.type, 0}};
    out->extra.append(reinterpret_cast<const u32*>(args), words.arg_count * CALL_ARG_WORDS);
    put(r, make_inst(OP_CALL, inst.type, first, 0));
    return true;
}

// `x` where `o` is `(x & -x) - 1`, the bits below the lowest of `x` that is one; or 0.
Operand below_lowest_of(const Module* m, const Inst* insts, Operand o, TypeId t) {
    const auto made = [&](Operand v, u8 op) -> const Inst* {
        const Inst* x = is_value(v) ? &insts[op_payload(v) - 1] : nullptr;
        return x && x->op == op && x->type == t ? x : nullptr;
    };
    i64 k = 0;
    const Inst *more = made(o, OP_ADD), *less = made(o, OP_SUB);
    const Inst* below = more ? more : less;
    const Inst* bit = below && int_value(m, below->b, t, &k) && k == (more ? -1 : 1) ? made(below->a, OP_AND) : nullptr;
    for (u32 side = 0; bit && side < 2; side++) {
        const Operand of = side ? bit->b : bit->a;
        const Inst* minus = made(side ? bit->a : bit->b, OP_SUB);
        if (minus && minus->b == of && int_value(m, minus->a, t, &k) && k == 0) return of;
    }
    return 0;
}

// A call of LLVM's own for how many of the bits of `x` are one, or, with `lowest`, how many below the lowest one are zero.
u32 put_count(Rebuild* r, TypeId t, Operand x, bool lowest, bool never_zero) {
    CallWords words = {};
    words.callee = op_global(lowest ? zeroes_symbol(r->o, t) : intrinsic_symbol(r->o, "ctpop", t, 1));
    words.arg_count = lowest ? 2 : 1;
    const u32 first = r->out->extra.count;
    r->out->extra.append(reinterpret_cast<const u32*>(&words), CALL_WORDS);
    const CallArg args[2] = {{x, t, 0}, {op_imm(never_zero), T_I1, 0}};
    r->out->extra.append(reinterpret_cast<const u32*>(args), words.arg_count * CALL_ARG_WORDS);
    return put(r, make_inst(OP_CALL, t, first, 0));
}

// The last step, a shift, of how a program counts the bits of a number that are one without the instruction for it: the ones of each two bits, of
// each four and of each eight, and a product that adds those up. It is that instruction; and where the number is the bits below the lowest that is
// one, `(x & -x) - 1`, what finds that bit.
bool count_ones(Rebuild* r, u32 at) {
    Body* out = r->out;
    Module* m = r->m;
    const Inst inst = out->insts.data[at];
    const TypeId t = inst.type;
    i64 k = 0;
    if ((t != T_I32 && t != T_I64) || !int_value(m, inst.b, t, &k) || k != (t == T_I64 ? 56 : 24)) return false;
    const auto made = [&](Operand o, u8 op) -> const Inst* {
        const Inst* x = is_value(o) ? &out->insts.data[op_payload(o) - 1] : nullptr;
        return x && x->op == op && x->type == t ? x : nullptr;
    };
    // (The byte in each byte of the number.)
    const auto each = [&](Operand o, u32 byte) {
        i64 v = 0;
        return int_value(m, o, t, &v) && (static_cast<u64>(v) & (t == T_I64 ? ~u64{0} : 0xFFFFFFFF)) == u64{byte} * (t == T_I64 ? 0x0101010101010101u : 0x01010101u);
    };
    // What `x >> by & mask` is of, or `x & mask` when `by` is 0; without a mask when that is 0.
    const auto part = [&](Operand o, u32 byte, i64 by) -> Operand {
        if (byte) {
            const Inst* masked = made(o, OP_AND);
            if (!masked || !each(masked->b, byte)) return 0;
            o = masked->a;
        }
        if (!by) return o;
        const Inst* down = made(o, OP_LSHR);
        i64 v = 0;
        return down && int_value(m, down->b, t, &v) && v == by ? down->a : 0;
    };
    const Inst* product = made(inst.a, OP_MUL);
    if (!product || !each(product->b, 0x01)) return false;
    const Operand eight = part(product->a, 0x0F, 0);
    const Inst* sum = eight ? made(eight, OP_ADD) : nullptr;
    if (!sum) return false;
    const Operand four = part(sum->b, 0, 4) == sum->a ? sum->a : part(sum->a, 0, 4) == sum->b ? sum->b : 0;
    sum = four ? made(four, OP_ADD) : nullptr;
    if (!sum) return false;
    Operand two = part(sum->a, 0x33, 0);
    if (!two || part(sum->b, 0x33, 2) != two) two = part(sum->b, 0x33, 0);
    if (!two || (part(sum->a, 0x33, 2) != two && part(sum->b, 0x33, 2) != two)) return false;
    const Inst* less = made(two, OP_SUB);
    Operand x = less && part(less->b, 0x55, 1) == less->a ? less->a : 0;
    if (!x) return false;
    const u32 attrs = m->symbols.data[m->functions.data[r->o->function].symbol].attrs;
    if (!((attrs ? m->fn_attrs.data[attrs].flags : u32{FA_BUILD_FEATURES}) & FA_POPCNT) || !opt_may(r->o, OPT_FOLD)) return false;
    const Operand lowest = below_lowest_of(m, out->insts.data, x, t);
    body_truncate(out, at);
    r->sides.truncate(at);
    put_count(r, t, lowest ? lowest : x, lowest != 0, false);
    return true;
}

// What a compare says of its two numbers: less, the same and more, a bit each.
u32 ways_of(u8 predicate) {
    constexpr u32 LESS = 1, SAME = 2, MORE = 4;
    switch (predicate) {
        case P_EQ: return SAME;
        case P_NE: return LESS | MORE;
        case P_UGT: case P_SGT: return MORE;
        case P_UGE: case P_SGE: return MORE | SAME;
        case P_ULT: case P_SLT: return LESS;
        default: return LESS | SAME;
    }
}

// Whether a compare is true (2) or false (1) wherever another one is `truth`; 0 when that does not say. With `more` the compare is
// of its first number and that many more, with a constant.
u32 follows(const Rebuild* r, const Inst& test, const Inst& known, bool truth, u64 more = 0) {
    if (known.op != OP_ICMP || known.type != test.type) return 0;
    u8 predicate = truth ? known.sub : opposite(known.sub);
    const bool turned = known.a != test.a && known.a == test.b && known.b == test.a;
    if (turned) predicate = swapped(predicate);
    if (!more && (turned || (known.a == test.a && known.b == test.b))) {
        const auto either = [](u8 p) { return p == P_EQ || p == P_NE; };
        if (either(predicate) || either(test.sub) || (predicate >= P_SGT) == (test.sub >= P_SGT)) {
            const u32 is = ways_of(predicate), asked = ways_of(test.sub);
            return (is & ~asked) == 0 ? 2 : (is & asked) == 0 ? 1 : 0;
        }
    }
    // Of one number with two constants: the numbers of the one among those of the other.
    i64 k = 0, l = 0;
    const u32 bits = int_bits(r->m, test.type);
    if (known.a != test.a || bits < 2 || bits > 64 || !int_value(r->m, known.b, test.type, &k) || !int_value(r->m, test.b, test.type, &l)) return 0;
    const u64 mask = mask_of(bits);
    u64 first = 0, count = 0;
    numbers_of(predicate, static_cast<u64>(k) & mask, bits, true, &first, &count);
    if (count == 0 || count > mask) return 0;
    for (u32 yes = 0; yes < 2; yes++) {
        u64 start = 0, among = 0;
        numbers_of(test.sub, static_cast<u64>(l) & mask, bits, yes != 0, &start, &among);
        if (among == 0 || among > mask) return 0;
        const u64 after = (first + more - start) & mask;
        if (after < among && count <= among - after) return 1 + yes;
    }
    return 0;
}

// A compare whose answer follows from the branches that led here.
Operand answer(const Rebuild* r, const Inst& test) {
    if (test.op != OP_ICMP || !is_value(test.a) || !int_bits(r->m, test.type)) return 0;
    constexpr u32 MOST = 24;
    const u32 count = r->undo_truths.count;
    // (Of a number and some more, as "is it 1 or 2?" is asked in one, what is known of the number says it too.)
    Inst of = test;
    const Inst& sum = r->out->insts.data[op_payload(test.a) - 1];
    i64 more = 0;
    if (sum.op == OP_ADD && is_value(sum.a) && int_value(r->m, sum.b, test.type, &more)) of.a = sum.a;
    else more = 0;
    for (u32 k = count; k > 0 && count - k < MOST; k--) {
        const u32 at = r->undo_truths.data[k - 1].what;
        const u8 truth = r->sides.data[at].truth;
        if (truth == 0) continue;
        if (const u32 is = follows(r, test, r->out->insts.data[at], truth == 2)) return op_imm(is - 1);
        if (!more) continue;
        if (const u32 is = follows(r, of, r->out->insts.data[at], truth == 2, static_cast<u64>(more))) return op_imm(is - 1);
    }
    // (Of a number without a sign, what is known of it as one with a sign.)
    i64 with = 0;
    if ((test.sub == P_ULT || test.sub == P_UGE) && int_value(r->m, test.b, test.type, &with) && with > 0 && is_not_negative(r->o, r->out, test.a, test.type)) {
        Inst again = test;
        again.sub = test.sub == P_ULT ? P_SLT : P_SGE;
        return answer(r, again);
    }
    return 0;
}

// Whether a test of a phi of `in` with a constant has one answer on every way to it, by the constants and the branches there:
// "is there one?" of an index that a loop went on with because it is not the one that stands for none. The answer, or 0.
Operand answer_on_ways(const Rebuild* r, const Inst& test) {
    constexpr u32 MOST = 8, FAR = 4;
    if (test.op != OP_ICMP || !is_value(test.a) || !int_bits(r->m, test.type) || is_value(test.b)) return 0;
    const u32 i = op_payload(test.a) - 1;
    const Inst& phi = r->in.insts[i];
    if (phi.op != OP_PHI || phi.b > MOST) return 0;
    const u32 home = r->phi_home[i];
    const u32* pairs = r->in.extra + phi.a;
    Operand is = 0;
    for (u32 k = 0; k < phi.b; k++) {
        const Operand v = pairs[2 * k];
        const u32 from = r->g.place[pairs[2 * k + 1]];
        if (from == OPT_NONE || v == test.a) continue;  // (never runs, or changes nothing)
        Operand here = 0;
        Inst of = test;
        of.a = v;
        const Operand made = is_value(v) ? r->map[op_payload(v) - 1] : v;
        const u32 at = is_value(made) ? r->sides.data[op_payload(made) - 1].home : 0;
        if (i64 a = 0, b = 0; made && int_value(r->m, made, test.type, &a)) {
            if (!int_value(r->m, test.b, test.type, &b)) return 0;
            if (test.type == T_I1 && test.sub >= P_SGT) a = -a, b = -b;  // (one bit is its own sign)
            here = op_imm(compare_ints(test.sub, a, b));
        } else if (is_value(made) && at != home && dominates(r, at, home)) {
            // (What was there before the phi is still the same here, with what is known of it.)
            Inst now = test;
            now.a = made;
            here = answer(r, now);
        }
        for (u32 b = from, to = home, far = 0; !here && far < FAR; far++) {
            const Block& block = r->in.blocks[r->g.order.data[b]];
            const Inst& end = r->in.insts[block.first_inst + block.inst_count - 1];
            if (end.op == OP_CONDBR && end.b != end.type && is_value(end.a)) {
                const u32 says = follows(r, of, r->in.insts[op_payload(end.a) - 1], end.b == r->g.order.data[to]);
                if (says) here = op_imm(says - 1);
            }
            if (r->g.first_pred[b + 1] - r->g.first_pred[b] != 1) break;
            to = b;
            b = r->g.preds[r->g.first_pred[b]];
        }
        if (!here || (is && here != is)) return 0;
        is = here;
    }
    return is;
}

// Whether a number has no sign, by how it was made or by the branches that led here.
bool is_never_negative(const Rebuild* r, Operand value, TypeId type) {
    if (is_not_negative(r->o, r->out, value, type)) return true;
    Inst test = make_inst(OP_ICMP, type, value, op_imm(0));
    test.sub = P_SGE;
    return opt_on(r->o, OPT_BRANCH) && answer(r, test) == op_imm(1);
}

// The value of the instruction just written: folded, or one there is, or itself.
Operand settle(Rebuild* r, u32 at, u32 extra_before) {
    Body* out = r->out;
    Operand value = 0;
    const u8 op = out->insts.data[at].op;
    if (opt_on(r->o, OPT_FOLD)) {
        if (((op == OP_AND || op == OP_OR || op == OP_XOR) && join_bits(r, at)) || ((op == OP_OR || op == OP_AND) && join_masks(r, at)) || ((op == OP_OR || op == OP_ADD || op == OP_XOR || op == OP_TRUNC) && move_bits(r, at)) || (op == OP_ICMP && (compare_in_place(r, at) || use_low_bits(r, at))) || (op == OP_LSHR && count_ones(r, at)) || (op >= OP_SHL && op <= OP_ASHR && use_low_bits(r, at)) || (op == OP_AND && mask_first(r, at)) || (op == OP_ZEXT && widen_mask(r, at)) || ((op == OP_ZEXT || op == OP_SEXT) && widen_first(r, at)) || ((op == OP_AND || op == OP_OR) && join_tests(r, at))) at = out->insts.count - 1;
        for (u32 tries = 0; tries < 4 && !value; tries++) {
            Inst before = out->insts.data[at];
            value = fold_inst(r->o, out, &out->insts.data[at]);
            if (!value && memcmp(&before, &out->insts.data[at], sizeof(Inst)) == 0) break;
            r->o->changes++;
        }
    }
    if (!value && opt_on(r->o, OPT_FORWARD) && out->insts.data[at].op == OP_OR) {
        // (What was written is not used, and goes.)
        if (Operand whole = load_whole(r, out->insts.data[at])) return whole;
    }
    if (!value && op == OP_ICMP && opt_on(r->o, OPT_BRANCH)) {
        value = answer(r, out->insts.data[at]);
        if (value && !opt_may(r->o, OPT_BRANCH)) value = 0;
    }
    if (!value && opt_on(r->o, OPT_FOLD) && (out->insts.data[at].op == OP_OR || out->insts.data[at].op == OP_XOR)) {
        if (Operand chosen = choose_lanes(r, out->insts.data[at])) return chosen;
    }
    if (!value && opt_on(r->o, OPT_FOLD) && out->insts.data[at].op == OP_FMUL) {
        if (Operand turned = turn_signs(r, out->insts.data[at])) return turned;
    }
    if (!value && opt_on(r->o, OPT_REUSE) && can_reuse(r, out->insts.data[at])) {
        Inst* inst = &out->insts.data[at];
        const bool is_low = inst->op == OP_AND && inst->type == T_I64 && is_value(inst->a);
        if (i64 kept = 0; is_low && int_value(r->m, inst->b, T_I64, &kept) && kept == 0xFFFFFFFF) {
            const u32 half = r->sides.data[op_payload(inst->a) - 1].half;
            if (half && dominates(r, r->sides.data[half - 1].home, r->here)) *inst = make_inst(OP_ZEXT, T_I64, op_value(half), T_I32);
        }
        value = reuse(r, at);
    }
    if (!value) {
        const Inst& inst = out->insts.data[at];
        if (inst.op == OP_TRUNC && inst.type == T_I32 && inst.b == T_I64 && is_value(inst.a)) r->sides.data[op_payload(inst.a) - 1].half = at + 1;
        return op_value(at + 1);
    }
    body_truncate(out, at);
    out->extra.truncate(extra_before);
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
    r->sides.push(Side{r->here, 0, 0, 0});
    each_operand(r->out->extra.data, &r->out->insts.data[at], [&](Operand* slot) { *slot = get(r, *slot); });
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

// Lanes chosen with masks: the select that is, or 0.
Operand choose_lanes(Rebuild* r, const Inst& inst) {
    LaneChoice of = {};
    const TypeId type = inst.type;
    if (!find_lane_choice(r->m, r->out, inst, &of)) return 0;
    r->o->changes++;
    alignas(8) u64 yes[2] = {}, no[2] = {};
    if (!is_value(of.yes) && !is_value(of.no) && number_bytes(r->m, of.yes, of.yes_type, reinterpret_cast<u8*>(yes)) &&
        number_bytes(r->m, of.no, of.no_type, reinterpret_cast<u8*>(no))) {
        // (Of two constants: where they differ, and the one.)
        for (u32 k = 0; k < 2; k++) yes[k] ^= no[k];
        const Operand apart = make(r, OP_AND, of.type, of.mask, number_of_bytes(r->m, of.type, reinterpret_cast<const u8*>(yes)));
        return convert(r, make(r, OP_XOR, of.type, apart, number_of_bytes(r->m, of.type, reinterpret_cast<const u8*>(no))), of.type, type);
    }
    const Operand a = convert(r, of.yes, of.yes_type, of.type), b = convert(r, of.no, of.no_type, of.type);
    const u32 words = r->out->extra.count;
    r->out->extra.push(a);
    r->out->extra.push(b);
    r->out->extra.push(of.condition_type);
    return convert(r, settle(r, put(r, make_inst(OP_SELECT, of.type, of.condition, words)), words), of.type, type);
}

// A product with numbers that are 1 or -1: the other number with its sign turned or not, or 0.
Operand turn_signs(Rebuild* r, const Inst& inst) {
    SignChoice of = {};
    const TypeId type = inst.type;
    if (!find_sign_choice(r->m, r->out, inst, &of) || !opt_may(r->o, OPT_FOLD)) return 0;
    const Operand signs = make(r, OP_XOR, of.type, of.signs, of.turned);
    return convert(r, make(r, OP_XOR, of.type, convert(r, of.x, type, of.type), signs), of.type, type);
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
// Whether an object is a slot that nothing else knows the address of, or not yet.
bool is_local(const Rebuild* r, Operand object) {
    if (!is_value(object)) return false;
    const u32 slot = r->sides.data[op_payload(object) - 1].slot;
    if (!slot) return false;
    const Slot& s = r->slots.data[slot - 1];
    if (!s.escaped) return true;
    // (What a clean-up is given on the way out is not known to what runs when nothing was thrown.)
    const bool leaves = r->leaves[r->here] && s.leave_place < s.escape_place;
    const u32 place = leaves ? s.leave_place : s.escape_place;
    if (place >= max_of(r->loop_end[r->here], r->here + 1)) return true;
    return place == r->here && !r->loop_end[r->here] && r->now < (leaves ? s.leave_inst : s.escape_inst);
}
// The places from the head of a loop to its end, and all that such stretches have in common, are one.
void find_loop_ends(Rebuild* r) {
    const u32 n = r->g.n;
    r->loop_end = push_array_zero<u32>(r->scratch, n);
    for (u32 b = 0; b < n; b++) {
        for (u32 k = r->g.first_pred[b]; k < r->g.first_pred[b + 1]; k++) {
            if (r->g.preds[k] >= b) r->loop_end[b] = max_of(r->loop_end[b], r->g.preds[k] + 1);
        }
    }
    for (u32 b = 0; b < n; b++) {
        u32 end = r->loop_end[b];
        for (u32 k = b + 1; k < end; k++) end = max_of(end, r->loop_end[k]);
        for (u32 k = b; k < end; k++) r->loop_end[k] = end;
        if (end) b = end - 1;
    }
}
struct Where { Operand base, object; i64 offset, ahead; u64 size; };
Where where_is(const Rebuild* r, Operand address, u64 size) {
    Where w = {};
    address_of(r->m, r->out->insts.data, address, &w.base, &w.offset);
    w.object = object_of(r, w.base);
    w.ahead = bytes_before(r->m, r->out->insts.data, address);
    w.size = size;
    return w;
}

bool may_overlap(const Rebuild* r, const Known& k, const Where& w) {
    if (k.base == w.base) return w.size > u64{1} << 40 || (k.offset < w.offset + static_cast<i64>(w.size) && w.offset < k.offset + static_cast<i64>(k.size));
    const Inst* insts = r->out->insts.data;
    const u32* extra = r->out->extra.data;
    if (is_further_on(r->m, insts, extra, k.base, k.offset, k.size, w.ahead) || is_further_on(r->m, insts, extra, w.base, w.offset, w.size, k.ahead)) return false;
    if (!k.object || !w.object || k.object == w.object) return true;
    if (is_local(r, k.object) || is_local(r, w.object)) return false;
    return !are_apart(r->m, r->out->insts.data, k.object, w.object);
}
void forget(Rebuild* r, const Where& w) {
    u32 kept = 0;
    Known after = {};
    for (u32 k = 0; k < r->known_count; k++) {
        const Known known = r->known[k];
        if (!may_overlap(r, known, w)) {
            r->known[kept++] = known;
        } else if (known.type == T_VOID && known.base == w.base && w.size <= u64{1} << 40) {
            // The zeroes before what is written, and those after it.
            const i64 end = known.offset + static_cast<i64>(known.size), from = w.offset + static_cast<i64>(w.size);
            if (from < end) after = Known{known.base, known.object, 0, T_VOID, from, 0, static_cast<u64>(end - from)};
            if (known.offset < w.offset) {
                r->known[kept] = known;
                r->known[kept++].size = static_cast<u64>(w.offset - known.offset);
            } else if (after.size) {
                r->known[kept++] = after;
                after = {};
            }
        }
    }
    r->known_count = kept;
    if (after.size && kept < MAX_KNOWN) r->known[r->known_count++] = after;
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
    Known k = {w.base, w.object, value, type, w.offset, w.ahead, w.size};
    if (r->known_count < MAX_KNOWN) r->known[r->known_count++] = k;
    else r->known[r->known_next++ % MAX_KNOWN] = k;
}

// Whether there are only zeroes in memory there.
bool zero_there(const Rebuild* r, const Where& w) {
    for (u32 k = 0; k < r->known_count; k++) {
        const Known& known = r->known[k];
        if (known.type == T_VOID && known.base == w.base && known.offset <= w.offset && w.offset + static_cast<i64>(w.size) <= known.offset + static_cast<i64>(known.size)) return true;
    }
    return false;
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

enum : u8 { AT_NOT = 0, AT_KNOWN = 1, AT_SLOT = 2 };

// Whether bytes at an address can be loaded also where the program does not: they are in a stack slot, or were loaded
// or stored just before. An address that is one of two: both, and whether one of them is in a slot.
u8 can_load(const Rebuild* r, Operand address, u64 size, u32 depth) {
    if (!is_value(address)) return AT_NOT;
    const Inst& inst = r->out->insts.data[op_payload(address) - 1];
    if (inst.op == OP_SELECT) {
        const u32* x = r->out->extra.data + inst.b;
        if (inst.type != T_PTR || x[2] != T_I1 || depth == 3) return AT_NOT;
        const u8 yes = can_load(r, x[0], size, depth + 1), no = can_load(r, x[1], size, depth + 1);
        return yes && no ? max_of(yes, no) : u8{AT_NOT};
    }
    Operand base = 0;
    i64 offset = 0;
    address_of(r->m, r->out->insts.data, address, &base, &offset);
    if (is_value(base)) {
        const Inst& slot = r->out->insts.data[op_payload(base) - 1];
        u64 all = 0;
        if (slot.op == OP_ALLOCA && fixed_alloca(r->o, slot, &all) && offset >= 0 && static_cast<u64>(offset) + size <= all) return AT_SLOT;
    }
    for (u32 k = 0; k < r->known_count; k++) {
        const Known& known = r->known[k];
        if (known.base == base && known.offset == offset && known.size == size) return AT_KNOWN;
    }
    return AT_NOT;
}

Operand load(Rebuild* r, TypeId type, Operand address, u16 flags);

// What is loaded from one of two slots is one of what is loaded from both, so that neither has to be in memory: "the
// smaller of two" is given two addresses and gives one. 0 when the address is not one of two.
Operand load_either(Rebuild* r, TypeId type, Operand address, u16 flags) {
    if (!is_value(address) || !opt_may(r->o, OPT_PROMOTE)) return 0;
    const Inst choice = r->out->insts.data[op_payload(address) - 1];
    if (choice.op != OP_SELECT) return 0;
    const u8 where = can_load(r, address, type_size(r->m, type), 0);
    if (where == AT_NOT) return 0;
    r->found_more |= where == AT_SLOT;
    const Operand yes = r->out->extra.data[choice.b], no = r->out->extra.data[choice.b + 1];
    const Operand a = load(r, type, yes, flags), b = load(r, type, no, flags);
    const u32 before = r->out->extra.count;
    u32* words = r->out->extra.push_n(3);
    words[0] = a;
    words[1] = b;
    words[2] = T_I1;
    return settle(r, put(r, make_inst(OP_SELECT, type, known_now(r, choice.a), before)), before);
}

// A call is written. A float or a vector that was loaded is loaded again after it: a register that calls keep for it would be saved and
// restored, which is more. (Not in a loop that it was loaded before.)
void pass_call(Rebuild* r) {
    const Module* m = r->m;
    for (u32 k = 0; k < r->known_count; k++) {
        Known& known = r->known[k];
        if (known.kept || !is_value(known.value) || r->out->insts.data[op_payload(known.value) - 1].op != OP_LOAD) continue;
        if (known.type == T_FLOAT || known.type == T_DOUBLE || m->types.data[known.type].kind == TY_VECTOR) known.kept = KEPT_OVER_CALL;
    }
}

Operand load(Rebuild* r, TypeId type, Operand address, u16 flags) {
    Module* m = r->m;
    if (flags & MEM_SPECIAL) {
        if (flags & MEM_ORDER) forget_shared(r);
        u32 at = put(r, make_inst(OP_LOAD, type, address, 0));
        r->out->insts.data[at].flags = flags;
        return op_value(at + 1);
    }
    if (Operand either = load_either(r, type, address, flags)) return either;
    bool whole = fills_its_bytes(m, type);
    Where w = where_is(r, address, whole ? type_size(m, type) : 0);
    if (whole && opt_on(r->o, OPT_FORWARD)) {
        for (u32 k = 0; k < r->known_count; k++) {
            const Known known = r->known[k];
            if (known.type == T_VOID || known.base != w.base || known.offset != w.offset || known.size != w.size) continue;
            if (known.type != type && (!is_plain(m, known.type) || !is_plain(m, type)) && !(known.type == T_I1 && type == T_I8) && !(known.type == T_I8 && type == T_I1)) continue;
            if (known.kept == KEPT_OVER_CALL && known.type == type) {
                const u32 at = put(r, make_inst(OP_LOAD, type, address, 0));
                r->out->insts.data[at].flags = flags;
                r->known[k].value = op_value(at + 1);
                r->known[k].kept = 0;
                return op_value(at + 1);
            }
            r->o->changes++;
            return known_now(r, convert(r, known.value, known.type, type));
        }
        if (zero_there(r, w)) {
            r->o->changes++;
            return zero_of(m, type);
        }
        if (op_kind(w.object) == OPK_GLOBAL && (w.base == w.object || op_kind(w.base) == OPK_CONST)) {
            i64 offset = w.offset;
            if (op_kind(w.base) == OPK_CONST) offset += m->addrs.data[m->consts.data[op_payload(w.base)].bits].addend;
            if (Operand k = constant_at(r, op_payload(w.object), offset, type)) {
                r->o->changes++;
                return k;
            }
        }
    }
    u32 at = put(r, make_inst(OP_LOAD, type, address, 0));
    r->out->insts.data[at].flags = flags;
    if (whole) remember(r, w, type, op_value(at + 1));
    return op_value(at + 1);
}

// An integer put together from two halves that were loaded from beside each other, and are there still, is loaded
// whole. 0 when it is not one.
Operand load_whole(Rebuild* r, const Inst& inst) {
    if (inst.op != OP_OR || !is_value(inst.a) || !is_value(inst.b)) return 0;
    const Inst* insts = r->out->insts.data;
    Inst low = insts[op_payload(inst.a) - 1], high = insts[op_payload(inst.b) - 1];
    if (low.op == OP_SHL) {
        const Inst x = low;
        low = high;
        high = x;
    }
    if (low.op != OP_ZEXT || high.op != OP_SHL || !is_value(high.a) || (low.b != T_I8 && low.b != T_I16 && low.b != T_I32)) return 0;
    const u64 size = type_size(r->m, low.b);
    const Inst wide = insts[op_payload(high.a) - 1];
    if (type_size(r->m, inst.type) < size * 2 || high.b != op_imm(static_cast<i64>(size * 8)) || wide.op != OP_ZEXT || wide.b != low.b) return 0;
    if (!is_value(low.a) || !is_value(wide.a)) return 0;
    const Inst first = insts[op_payload(low.a) - 1], second = insts[op_payload(wide.a) - 1];
    if (first.op != OP_LOAD || second.op != OP_LOAD) return 0;
    Where w = where_is(r, first.a, size), next = where_is(r, second.a, size);
    if (w.base != next.base || next.offset != w.offset + static_cast<i64>(size)) return 0;
    u32 there = 0;
    for (u32 k = 0; k < r->known_count; k++) {
        const Known& known = r->known[k];
        if (known.base == w.base && known.size == size) there |= (known.offset == w.offset && known.value == low.a) | (known.offset == next.offset && known.value == wide.a) << 1;
    }
    if (there != 3) return 0;
    const TypeId whole = int_of_size(size * 2);
    const Operand value = load(r, whole, first.a, first.flags);
    return whole == inst.type ? value : make(r, OP_ZEXT, inst.type, value, whole);
}

void store(Rebuild* r, TypeId type, Operand value, Operand address, u16 flags) {
    Module* m = r->m;
    bool whole = !(flags & MEM_SPECIAL) && fills_its_bytes(m, type);
    Where w = where_is(r, address, type_size(m, type));
    if (whole && opt_on(r->o, OPT_FORWARD)) {
        bool there = is_undef(m, value) || (value == zero_of(m, type) && zero_there(r, w));
        for (u32 k = 0; k < r->known_count && !there; k++) {
            const Known& known = r->known[k];
            there = known.base == w.base && known.offset == w.offset && known.type == type && known.value == value;
        }
        if (there) {
            r->o->changes++;
            return;
        }
    }
    if (flags & (MEM_ORDER | MEM_GS | MEM_FS)) forget_shared(r);
    forget(r, w);
    u32 at = put(r, make_inst(OP_STORE, type, value, address));
    r->out->insts.data[at].flags = flags;
    const bool zeroes = value == zero_of(m, type);  // (of which any part is known too)
    if (whole) remember(r, w, zeroes ? T_VOID : type, zeroes ? 0 : value);
}

// ---- the walk -------------------------------------------------------------------------------------

// Some bytes of a number of up to 8, as an integer of as many bytes, or of another type of that size.
Operand bytes_of(Rebuild* r, Operand v, TypeId type, u64 size, u64 at, u64 bytes, TypeId to) {
    const TypeId all = int_of_size(size), some = int_of_size(bytes);
    v = convert(r, v, type, all);
    if (at) v = make(r, OP_LSHR, all, v, op_imm(static_cast<i64>(at * 8)));
    if (some != all) v = make(r, OP_TRUNC, some, v, all);
    return convert(r, v, some, to);
}
// A vector of 16 bytes as one whose elements have `bytes`.
TypeId with_elements(Module* m, TypeId vector, u64 bytes) {
    return type_size(m, m->types.data[vector].elem) == bytes ? vector : type_vector(m, int_of_size(bytes), 16 / bytes);
}
Operand element_of(Rebuild* r, Operand v, TypeId vector, u64 at, u64 bytes, TypeId to) {
    const TypeId t = with_elements(r->m, vector, bytes);
    v = convert(r, v, vector, t);
    const u32 before = r->out->extra.count;
    u32* x = r->out->extra.push_n(3);
    x[0] = t;
    x[1] = op_imm(static_cast<i64>(at / bytes));
    x[2] = T_I64;
    const TypeId elem = static_cast<TypeId>(r->m->types.data[t].elem);
    return convert(r, settle(r, put(r, make_inst(OP_EXTRACTELEMENT, elem, v, before)), before), elem, to);
}
Operand with_element(Rebuild* r, Operand v, TypeId vector, u64 at, u64 bytes, Operand value, TypeId type) {
    const TypeId t = with_elements(r->m, vector, bytes);
    v = convert(r, v, vector, t);
    value = convert(r, value, type, static_cast<TypeId>(r->m->types.data[t].elem));
    const u32 before = r->out->extra.count;
    u32* x = r->out->extra.push_n(4);
    x[0] = v;
    x[1] = value;
    x[2] = op_imm(static_cast<i64>(at / bytes));
    x[3] = T_I64;
    return convert(r, settle(r, put(r, make_inst(OP_INSERTELEMENT, t, before, 0)), before), t, vector);
}

// Part `p` with some of its bytes replaced by those of an integer that has nothing else.
Operand join(Rebuild* r, Operand old, const Part& p, u64 low, u64 bytes, Operand some) {
    const TypeId t = int_of_size(p.size);
    if (!is_undef(r->m, old)) {
        const u64 gone = ((u64{1} << (bytes * 8)) - 1) << ((low - p.offset) * 8);
        Operand rest = make(r, OP_AND, t, convert(r, old, p.type, t), int_operand(r->m, t, static_cast<i64>(~gone)));
        some = make(r, OP_OR, t, rest, some);
    }
    return convert(r, some, t, p.type);
}

// The value of some bytes of a slot, now.
Operand read_slot(Rebuild* r, const Slot* s, u64 at, u64 size, TypeId type) {
    Operand value = op_const(C_UNDEF);
    const TypeId whole = size <= 8 ? int_of_size(size) : type;
    for (u32 k = 0; k < s->parts.count; k++) {
        const Part p = s->parts.data[k];
        if (!overlaps(p, at, size)) continue;
        const Operand now = known_now(r, r->current[s->first_part + k]);
        if (p.offset == at && p.size == size) return convert(r, now, p.type, type);
        if (is_undef(r->m, now)) continue;
        const u64 low = max_of<u64>(at, p.offset), bytes = min_of<u64>(at + size, end_of(p)) - low;
        if (p.size > 8 || size > 8) {
            const TypeId t = int_of_size(bytes);
            const Operand some = p.size > 8 ? element_of(r, now, p.type, low - p.offset, bytes, t) : bytes_of(r, now, p.type, p.size, low - p.offset, bytes, t);
            if (bytes == size) return convert(r, some, t, type);
            if (size > 8) {
                value = with_element(r, value, type, low - at, bytes, some, t);
                continue;
            }
            Operand wide = make(r, OP_ZEXT, whole, some, t);
            if (low != at) wide = make(r, OP_SHL, whole, wide, op_imm(static_cast<i64>((low - at) * 8)));
            value = is_undef(r->m, value) ? wide : make(r, OP_OR, whole, value, wide);
            continue;
        }
        // (What is above the bytes that are wanted is shifted out, or was never there.)
        const TypeId t = int_of_size(p.size);
        Operand some = convert(r, now, p.type, t);
        if (low != p.offset) some = make(r, OP_LSHR, t, some, op_imm(static_cast<i64>((low - p.offset) * 8)));
        if (t != whole) some = make(r, p.size < size ? OP_ZEXT : OP_TRUNC, whole, some, t);
        if (low != at) some = make(r, OP_SHL, whole, some, op_imm(static_cast<i64>((low - at) * 8)));
        value = is_undef(r->m, value) ? some : make(r, OP_OR, whole, value, some);
    }
    if (is_odd(r->m, type) && !is_undef(r->m, value)) return make(r, OP_TRUNC, type, value, whole);
    return convert(r, value, whole, type);
}

// From here on, bytes of a slot are `value` (0: something else) to a debugger.
void note_value(Rebuild* r, u32 slot, u64 offset, u64 size, Operand value, u32 flags) {
    constexpr u64 MOST = 4096;  // (a debugger is not told of more)
    if (!r->var_in || !r->var_in[slot] || offset >= MOST) return;
    if (is_undef(r->m, value)) value = 0;
    if (offset != 0 || size < r->slots.data[slot].size) flags |= NOTE_PART;
    for (u32 v = r->var_in[slot]; v; v = r->next_var[v - 1]) {
        r->out->notes.push(DebugNote{r->out->insts.count, v - 1, value, static_cast<u32>(offset), static_cast<u32>(min_of(size, MOST)), flags});
    }
}
void note_part(Rebuild* r, u32 part, u32 flags) {
    if (!r->var_in) return;
    const Slot& s = r->slots.data[r->slot_of.data[part]];
    const Part& p = s.parts.data[part - s.first_part];
    note_value(r, r->slot_of.data[part], p.offset, p.size, r->current[part], flags);
}

void put_part(Rebuild* r, u32 part, Operand value) {
    r->undo_parts.push(Undo{part, r->current[part]});
    r->current[part] = value;
}
void set_part(Rebuild* r, u32 part, Operand value) {
    put_part(r, part, value);
    note_part(r, part, 0);
}

void write_slot(Rebuild* r, const Slot* s, u64 at, u64 size, TypeId type, Operand value) {
    const bool nothing = is_undef(r->m, value);
    if (is_odd(r->m, type)) {
        if (!nothing) value = make(r, OP_ZEXT, int_of_size(size), value, type);
        type = int_of_size(size);
    }
    for (u32 k = 0; k < s->parts.count; k++) {
        const Part p = s->parts.data[k];
        if (!overlaps(p, at, size)) continue;
        const u32 part = s->first_part + k;
        if (p.offset == at && p.size == size) {
            set_part(r, part, convert(r, value, type, p.type));
            return;
        }
        const u64 low = max_of<u64>(at, p.offset), bytes = min_of<u64>(at + size, end_of(p)) - low;
        if (nothing) {
            if (bytes == p.size) set_part(r, part, value);
            continue;
        }
        const Operand old = known_now(r, r->current[part]);
        if (p.size > 8 || size > 8) {
            const TypeId t = bytes == p.size ? p.type : bytes == size ? type : int_of_size(bytes);
            const Operand some = size > 8 ? element_of(r, value, type, low - at, bytes, t) : bytes_of(r, value, type, size, low - at, bytes, t);
            if (p.size > 8) {
                set_part(r, part, with_element(r, old, p.type, low - p.offset, bytes, some, t));
                continue;
            }
            if (bytes == p.size) {
                set_part(r, part, some);
                continue;
            }
            const TypeId whole = int_of_size(p.size);
            Operand wide = make(r, OP_ZEXT, whole, some, t);
            if (low != p.offset) wide = make(r, OP_SHL, whole, wide, op_imm(static_cast<i64>((low - p.offset) * 8)));
            set_part(r, part, join(r, old, p, low, bytes, wide));
            continue;
        }
        const TypeId from = int_of_size(size), to = int_of_size(p.size);
        Operand some = convert(r, value, type, from);
        if (low != at) some = make(r, OP_LSHR, from, some, op_imm(static_cast<i64>((low - at) * 8)));
        if (from != to) some = make(r, size < p.size ? OP_ZEXT : OP_TRUNC, to, some, from);
        if (low != p.offset) some = make(r, OP_SHL, to, some, op_imm(static_cast<i64>((low - p.offset) * 8)));
        set_part(r, part, bytes == p.size ? convert(r, some, to, p.type) : join(r, old, p, low, bytes, some));
    }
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
    for (u32 k = r->g.first_pred[b]; k < r->g.first_pred[b + 1]; k++) {
        if (r->g.preds[k] < b) continue;
        *header = true;
        if (!dominates(r, b, r->g.preds[k])) *irregular = true;
    }
}

TypeId phi_type(const Rebuild* r, u32 b, u32 k) {
    if (k < r->in_phis[b]) return r->in.insts[r->in.blocks[r->g.order.data[b]].first_inst + k].type;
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

// The largest that `next`, of phi `i` of `in`, may be on the way round that comes from `from` to block `to`, by the test at its end:
// "next < 4". All ones when it says nothing.
u64 most_on_way(const Rebuild* r, Operand next, u64 at_first, i64 step, TypeId type, u32 from, u32 to) {
    const Block& block = r->in.blocks[from];
    const Inst& end = r->in.insts[block.first_inst + block.inst_count - 1];
    if (end.op != OP_CONDBR || end.b == end.type || !is_value(end.a)) return ~u64{0};
    const Inst& test = r->in.insts[op_payload(end.a) - 1];
    i64 with = 0;
    if (test.op != OP_ICMP || test.a != next || test.type != type || !int_value(r->m, test.b, type, &with) || with <= 0) return ~u64{0};
    const u8 p = end.b == to ? test.sub : opposite(test.sub);
    const u64 end_of_it = static_cast<u64>(with);
    if (p == P_SLT || p == P_ULT) return end_of_it - 1;
    if (p == P_SLE || p == P_ULE) return end_of_it;
    return p == P_NE && step == 1 && at_first < end_of_it ? end_of_it - 1 : ~u64{0};
}

// What the flags of a phi of so many bits say of the largest it is given.
u16 most_flags(u64 most, u32 bits) {
    const u32 known = most < PHI_BYTE - 1 ? static_cast<u32>(most) + 1 : most <= 0xFF && bits > 8 ? PHI_BYTE : most <= 0xFFFF && bits > 16 ? PHI_TWO_BYTES : 0;
    return known ? static_cast<u16>(known << PHI_MOST_SHIFT | PHI_NOT_NEGATIVE) : u16{0};
}

// What is known of phi `i` of `in`, at the head of a loop, as flags of it: it has no sign when it starts at no less than zero on
// each way in and is only added to on each way round, or is a smaller
// number with zeros above there.
u16 counts_up(Rebuild* r, u32 b, u32 i) {
    const Inst& phi = r->in.insts[i];
    const u32 bits = int_bits(r->m, phi.type);
    if (bits < 8 || bits > 64 || phi.type == T_PTR) return 0;
    const u32* pairs = r->in.extra + phi.a;
    u64 most = 0;  // (the ways in come first, below)
    for (u32 k = 0; k < phi.b; k++) {
        const Operand v = pairs[2 * k];
        if (r->g.place[pairs[2 * k + 1]] >= b) continue;  // (or never runs)
        if (is_value(v) && !r->map[op_payload(v) - 1]) return 0;
        if (!is_not_negative(r->o, r->out, get(r, v), phi.type)) return 0;
        most = max_of(most, most_of(r->o, r->out, get(r, v), phi.type));
    }
    const u64 at_first = most;
    for (u32 k = 0; k < phi.b; k++) {
        const Operand v = pairs[2 * k];
        const u32 from = r->g.place[pairs[2 * k + 1]];
        if (from == OPT_NONE || from < b || v == op_value(i + 1)) continue;
        i64 more = 0;
        if (!is_value(v)) return 0;
        const Inst& sum = r->in.insts[op_payload(v) - 1];
        if (sum.op == OP_ZEXT && r->m->types.data[sum.b].kind == TY_INT) {
            most = max_of(most, (u64{1} << int_bits(r->m, sum.b)) - 1);
            continue;
        }
        if (sum.op != OP_ADD || !(sum.flags & F_NSW) || sum.a != op_value(i + 1) || !int_value(r->m, sum.b, phi.type, &more) || more < 0) return 0;
        most = max_of(most, most_on_way(r, v, at_first, more, phi.type, pairs[2 * k + 1], r->g.order.data[b]));
    }
    return static_cast<u16>(PHI_NOT_NEGATIVE | most_flags(most, bits));
}

// Whether phi `k` of a block all of whose edges are written is given the same computation on each, of what is there before:
// that instruction, which promises what all of them do, or one that is nothing. As where both sides of a branch take one
// object's address.
// (Not in a handler's or a clean-up's block: nothing but phis may come before its pad.)
Inst one_computation(const Rebuild* r, u32 b, u32 k) {
    const u32 width = 1 + r->phi_count[b];
    const Operand* edge = r->incoming + r->first_incoming[b];
    const Inst* insts = r->out->insts.data;
    if (r->arrived[b] < 2 || !is_value(edge[1 + k])) return {};
    if (op_is_pad(r->in.insts[r->in.blocks[r->g.order.data[b]].first_inst + r->in_phis[b]].op)) return {};
    Inst made = insts[op_payload(edge[1 + k]) - 1];
    if (!((made.op >= OP_ADD && made.op <= OP_BITCAST) || made.op == OP_PTRADD) || !is_there(r, made.a, b)) return {};
    const bool one = made.op >= OP_TRUNC && made.op <= OP_BITCAST;  // (`b` is a type)
    if (!one && !is_there(r, made.b, b)) return {};
    for (u32 e = 1; e < r->arrived[b]; e++) {
        const Operand v = edge[u64{e} * width + 1 + k];
        if (!is_value(v)) return {};
        const Inst& other = insts[op_payload(v) - 1];
        if (other.op != made.op || other.sub != made.sub || other.type != made.type || other.a != made.a || other.b != made.b) return {};
        made.flags &= other.flags;
    }
    return made;
}

// The flags of a phi with these ways in.
u16 most_given(const Rebuild* r, const u32* words, u32 pairs, TypeId type) {
    const u32 bits = int_bits(r->m, type);
    if (bits < 8 || bits > 64 || type == T_PTR) return 0;
    u64 most = 0;
    for (u32 e = 0; e < pairs && most <= 0xFFFF; e++) most = max_of(most, most_of(r->o, r->out, words[2 * e], type));
    return most_flags(most, bits);
}

void write_phis(Rebuild* r, u32 b, bool header) {
    u32 count = r->phi_count[b], width = 1 + count;
    const Operand* edge = r->incoming + r->first_incoming[b];
    u32 first = r->in.blocks[r->g.order.data[b]].first_inst;
    const auto give = [&](u32 k, Operand value) {
        if (k < r->in_phis[b]) r->map[first + k] = value;
        else put_part(r, r->part_phis[r->first_part_phi[b] + k - r->in_phis[b]], value);
    };
    Inst* computed = header || !count ? nullptr : push_array_zero<Inst>(r->scratch, count);
    bool any = false;
    for (u32 k = 0; k < count; k++) {
        r->loc = k < r->in_phis[b] && r->in.locs ? r->in.locs[first + k] : 0;
        Operand value = header ? 0 : one_value(r, b, k);
        if (!value && !header && opt_on(r->o, OPT_REUSE)) computed[k] = one_computation(r, b, k);
        if (!value && !header && computed[k].op && opt_may(r->o, OPT_REUSE)) {
            any = true;
            continue;
        }
        if (!value) {
            Array<u32>* x = &r->out->extra;
            u32 pairs = header ? pred_count(r, b) : r->arrived[b];
            u32 at = put(r, make_inst(OP_PHI, phi_type(r, b, k), x->count, header ? 0 : pairs));
            u32* words = x->push_n(pairs * 2);
            if (header) {
                memset(words, 0, u64{pairs} * 8);
                if (k < r->in_phis[b]) r->out->insts.data[at].flags = counts_up(r, b, first + k);
                r->headers.push(HeaderPhi{at, b, k});
            } else {
                for (u32 e = 0; e < pairs; e++) {
                    words[2 * e] = edge[u64{e} * width + 1 + k];
                    words[2 * e + 1] = edge[u64{e} * width];
                }
                r->out->insts.data[at].flags = most_given(r, words, pairs, phi_type(r, b, k));
            }
            value = op_value(at + 1);
        }
        if (computed) computed[k] = {};
        give(k, value);
    }
    for (u32 k = 0; k < count && any; k++) {
        const Inst made = computed[k];
        if (!made.op) continue;
        r->loc = k < r->in_phis[b] && r->in.locs ? r->in.locs[first + k] : 0;
        r->found_more |= made.op == OP_PTRADD && is_value(made.a) && r->out->insts.data[op_payload(made.a) - 1].op == OP_ALLOCA;
        const u32 before = r->out->extra.count;
        give(k, settle(r, put(r, made), before));
    }
}

// What is in memory at `known` where block `b` starts, when each way to it has left something of its own there: the phi of
// those, or 0. (The value of a member that one of the ways gave it, as when an array had to grow first.)
Operand left_there(Rebuild* r, u32 b, const Known& known) {
    const u32 edges = r->arrived[b], width = 1 + r->phi_count[b], start = r->out->blocks.data[r->out_block[b]].first_inst;
    const Operand* edge = r->incoming + r->first_incoming[b];
    if (known.type == T_VOID || r->m->types.data[known.type].kind == TY_VECTOR) return 0;
    if (r->out->insts.count > start && r->out->insts.last().op != OP_PHI) return 0;
    Operand value[MOST_LEFT_BY] = {};
    for (u32 e = 0; e < edges; e++) {
        const Snapshot& other = r->snapshots[edge[u64{e} * width]];
        for (u32 j = 0; j < other.count; j++) {
            const Known& x = other.known[j];
            if (x.base == known.base && x.offset == known.offset && x.type == known.type) value[e] = x.value;
        }
        if (!value[e] || is_undef(r->m, value[e])) return 0;
    }
    // (There may be one, of a variable that was written there.)
    for (u32 at = start; at < r->out->insts.count; at++) {
        const Inst& phi = r->out->insts.data[at];
        bool same = phi.type == known.type && phi.b == edges;
        for (u32 e = 0; e < edges && same; e++) same = r->out->extra.data[phi.a + 2 * e] == value[e] && r->out->extra.data[phi.a + 2 * e + 1] == edge[u64{e} * width];
        if (same) return op_value(at + 1);
    }
    if (!opt_may(r->o, OPT_FORWARD)) return 0;
    r->loc = 0;
    const u32 at = put(r, make_inst(OP_PHI, known.type, r->out->extra.count, edges));
    u32* words = r->out->extra.push_n(edges * 2);
    for (u32 e = 0; e < edges; e++) {
        words[2 * e] = value[e];
        words[2 * e + 1] = edge[u64{e} * width];
    }
    r->out->insts.data[at].flags = most_given(r, words, edges, known.type);
    return op_value(at + 1);
}

// What is written to a slot that nothing ever reads is not.
bool is_never_read(const Rebuild* r, Operand address) {
    const u32 root = is_value(address) ? r->root[op_payload(address) - 1] : 0;
    if (!root) return false;
    const Slot& s = r->slots.data[root - 1];
    return !s.read && !s.escaped && !s.split && opt_may(r->o, OPT_PROMOTE);
}

// What writes to memory, for `keep_over_loop`. What leaves the function for good is not asked for: no loop goes on after it.
void find_writes(Rebuild* r) {
    const u32 n = r->g.n;
    bool loops = false;
    for (u32 b = 0; b < n && !loops; b++) loops = r->loop_end[b] != 0;
    if (!loops || !opt_on(r->o, OPT_FORWARD)) return;
    r->writes.init(r->scratch, 64);
    r->first_write = push_array<u32>(r->scratch, u64{n} + 1);
    r->first_unknown = push_array<u32>(r->scratch, u64{n} + 1);
    r->in_loop = push_array_zero<u32>(r->scratch, n);
    r->loop_blocks = push_array<u32>(r->scratch, n);
    u32 unknown = 0;
    for (u32 b = 0; b < n; b++) {
        r->first_write[b] = r->writes.count;
        r->first_unknown[b] = unknown;
        if (r->leaves[b] || !r->loop_end[b]) continue;
        const Block& block = r->in.blocks[r->g.order.data[b]];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = r->in.insts[i];
            switch (inst.op) {
                case OP_LOAD: unknown += (inst.flags & MEM_ORDER) != 0; break;
                case OP_STORE:
                    unknown += (inst.flags & (MEM_ORDER | MEM_GS | MEM_FS)) != 0;
                    r->writes.push(i);
                    break;
                case OP_CALL: {
                    const CallWords* call = call_words(r->in.extra, inst);
                    const u32 flags = callee_flags(r->o, call);
                    const u8 intrinsic = flags & SYM_INTRINSIC ? r->m->symbols.data[op_payload(call->callee)].intrinsic : u8{I_NOT};
                    if ((flags & (SYM_NOMEM | SYM_READS)) || intrinsic == I_LIFETIME) break;
                    if (intrinsic == I_MEMCPY || intrinsic == I_MEMMOVE || intrinsic == I_MEMSET) r->writes.push(i);
                    else unknown++;
                    break;
                }
                case OP_ATOMICRMW: case OP_CMPXCHG: case OP_VA_ARG:
                    r->writes.push(i);
                    unknown++;
                    break;
                case OP_INVOKE: case OP_FENCE: case OP_CATCHPAD: case OP_CLEANUPPAD: unknown++; break;
                default: break;
            }
        }
    }
    r->first_write[n] = r->writes.count;
    r->first_unknown[n] = unknown;
}

// Where an instruction of `in` writes that comes after the block being opened: the address has been written if it is from
// before that, and else it is anywhere. Of no size when it is a slot that will not be in memory.
Where will_write(const Rebuild* r, const Inst& inst) {
    Operand address = inst.op == OP_STORE ? inst.b : inst.a;
    u64 size = type_store_size(r->m, inst.type);
    if (inst.op == OP_CMPXCHG) {
        address = r->in.extra[inst.a];
    } else if (inst.op == OP_CALL) {
        const CallArg* args = call_args(r->in.extra, inst);
        i64 bytes = 0;
        address = args[0].value;
        size = int_value(r->m, args[2].value, args[2].type, &bytes) && bytes >= 0 ? static_cast<u64>(bytes) : ~u64{0};
    }
    if (const u32 root = is_value(address) ? r->root[op_payload(address) - 1] : 0; (root && r->slots.data[root - 1].split) || is_never_read(r, address)) return {};
    const Operand anywhere = op_const(C_UNDEF);
    Operand from = 0;
    i64 offset = 0;
    address_of(r->m, r->in.insts, address, &from, &offset);
    const i64 ahead = bytes_before(r->m, r->in.insts, address);
    const Operand base = is_value(from) ? r->map[op_payload(from) - 1] : from;
    if (base) {
        Where w = where_is(r, base, size);
        w.offset += offset;
        w.ahead = max_of(w.ahead, ahead);
        return w;
    }
    // (What it is an element of may be known.)
    while (is_value(from)) {
        const Inst& step = r->in.insts[op_payload(from) - 1];
        if (step.op != OP_PTRADD && step.op != OP_GEP) break;
        from = step.op == OP_GEP ? r->in.extra[step.a] : step.a;
    }
    const Operand object = is_value(from) ? r->map[op_payload(from) - 1] : from;
    return Where{anywhere, object ? object_of(r, object) : anywhere, 0, ahead, ~u64{0}};
}

// What is known before a loop is so at the start of each round, unless something in the loop may write there.
void keep_over_loop(Rebuild* r, u32 b) {
    constexpr u32 MOST_WRITES = 64;
    // Its blocks are those from which there is a way back to its start. (Others may be between them in the order.)
    u32 count = 0, writes = 0;
    bool unknown = false;
    r->in_loop[b] = b + 1;
    for (u32 n = 0; n <= count; n++) {
        const u32 k = n ? r->loop_blocks[n - 1] : b;
        unknown |= r->first_unknown[k] != r->first_unknown[k + 1];
        writes += r->first_write[k + 1] - r->first_write[k];
        for (u32 e = r->g.first_pred[k]; e < r->g.first_pred[k + 1]; e++) {
            const u32 from = r->g.preds[e];
            if (from < b || r->in_loop[from] == b + 1) continue;
            r->in_loop[from] = b + 1;
            r->loop_blocks[count++] = from;
        }
    }
    if (writes > MOST_WRITES) {
        r->known_count = 0;
        return;
    }
    if (unknown) forget_shared(r);
    for (u32 n = 0; n <= count && writes; n++) {
        const u32 k = n ? r->loop_blocks[n - 1] : b;
        for (u32 w = r->first_write[k]; w < r->first_write[k + 1]; w++) {
            const Inst& inst = r->in.insts[r->writes.data[w]];
            const Where to = inst.op == OP_VA_ARG ? Where{} : will_write(r, inst);
            if (inst.op == OP_VA_ARG) r->known_count = 0;
            else if (to.size) forget(r, to);
        }
    }
}

// What is known of memory where a block starts: what is known at the end of each block it is come to from.
void enter_memory(Rebuild* r, u32 b, bool header, bool irregular) {
    r->known_count = 0;
    u32 edges = r->arrived[b];
    if (irregular || (header && !r->first_write) || edges == 0 || edges > MOST_LEFT_BY) return;
    u32 made = 0, width = 1 + r->phi_count[b];
    const Operand* edge = r->incoming + r->first_incoming[b];
    Snapshot first = r->snapshots[edge[0]];
    for (u32 k = 0; k < first.count; k++) {
        Known known = first.known[k];
        bool everywhere = true;
        for (u32 e = 1; e < edges && everywhere; e++) {
            const Snapshot& other = r->snapshots[edge[u64{e} * width]];
            everywhere = false;
            for (u32 j = 0; j < other.count && !everywhere; j++) {
                const Known& x = other.known[j];
                everywhere = x.base == known.base && x.offset == known.offset && x.size == known.size && x.type == known.type && x.value == known.value;
                if (everywhere) known.kept |= x.kept;
            }
        }
        if (everywhere) {
            r->known[r->known_count++] = known;
        } else if (const Operand value = edges > 1 && !header && made < MOST_LEFT && opt_on(r->o, OPT_FORWARD) ? left_there(r, b, known) : 0) {
            r->known[r->known_count] = known;
            r->known[r->known_count++].value = value;
            made++;
        }
    }
    for (u32 k = 0; k < r->known_count && header; k++) r->known[k].kept = KEPT_OVER_LOOP;
    if (header && r->known_count) keep_over_loop(r, b);
}

// What a condition is where another one is `truth`: 2 true, 1 false, 0 when that does not say.
u32 said_by(const Rebuild* r, Operand condition, Operand known, bool truth) {
    if (condition == known) return truth ? 2 : 1;
    if (!is_value(condition) || !is_value(known)) return 0;
    const Inst &x = r->out->insts.data[op_payload(condition) - 1], &y = r->out->insts.data[op_payload(known) - 1];
    if (x.op == OP_ICMP) return follows(r, x, y, truth);
    if (x.op != OP_FCMP || y.op != OP_FCMP || x.type != y.type || x.a != y.a || x.b != y.b || (x.sub != y.sub && x.sub != opposite(y.sub))) return 0;
    return truth == (x.sub == y.sub) ? 2 : 1;
}

// A value on the way out of this block, by a branch whose condition `tested` is `taken` there (0: no such branch). A choice that the branches
// have made by then is the one of its two values: "found" that is set where a loop is left, on the way that goes on.
Operand on_the_way(Rebuild* r, Operand v, Operand tested, bool taken) {
    constexpr u32 MOST = 8;
    if (tested && v == tested) return op_imm(taken);
    for (u32 steps = 0; steps < 4 && is_value(v); steps++) {
        const Inst& choice = r->out->insts.data[op_payload(v) - 1];
        const u32* x = r->out->extra.data + choice.b;
        if (choice.op != OP_SELECT || x[2] != T_I1 || !is_value(choice.a) || !opt_on(r->o, OPT_BRANCH)) break;
        u32 is = r->sides.data[op_payload(choice.a) - 1].truth;
        if (!is && tested) is = said_by(r, choice.a, tested, taken);
        const u32 count = r->undo_truths.count;
        for (u32 k = count; k > 0 && count - k < MOST && !is; k--) {
            const u32 at = r->undo_truths.data[k - 1].what;
            if (const u8 truth = r->sides.data[at].truth) is = said_by(r, choice.a, op_value(at + 1), truth == 2);
        }
        if (!is || !opt_may(r->o, OPT_BRANCH)) break;
        v = known_now(r, x[is == 2 ? 0 : 1]);
    }
    return v;
}

// The edge from this block to `s` is written: the values its phis have by it.
void arrive(Rebuild* r, u32 s) {
    u32 e = r->arrived[s]++, width = 1 + r->phi_count[s];
    UC_CHECK(e < pred_count(r, s));
    Operand* edge = r->incoming + r->first_incoming[s] + u64{e} * width;
    edge[0] = r->here;
    u32 first = r->in.blocks[r->g.order.data[s]].first_inst, block = r->g.order.data[r->here], hint = 0;
    // (What the branch asks is known on each of its two ways.)
    const Inst& end = r->out->insts.last();
    const Operand tested = end.op == OP_CONDBR && end.b != end.type && is_value(end.a) ? end.a : 0;
    const bool taken = end.b == r->g.order.data[s];
    for (u32 k = 0; k < r->in_phis[s]; k++) {
        const Inst& phi = r->in.insts[first + k];
        const u32* x = r->in.extra + phi.a;
        // (Phis of a block mostly list the blocks in the same order.)
        if (hint >= phi.b || x[2 * hint + 1] != block) {
            for (hint = 0; hint < phi.b && x[2 * hint + 1] != block;) hint++;
        }
        UC_CHECK(hint < phi.b);
        edge[1 + k] = on_the_way(r, get(r, x[2 * hint]), tested, taken);
    }
    for (u32 k = r->in_phis[s]; k < r->phi_count[s]; k++) edge[1 + k] = on_the_way(r, known_now(r, r->current[r->part_phis[r->first_part_phi[s] + k - r->in_phis[s]]]), tested, taken);
}

void leave(Rebuild* r) {
    if (r->known_count) {
        Known* kept = push_array<Known>(r->scratch, r->known_count);
        memcpy(kept, r->known, r->known_count * sizeof(Known));
        r->snapshots[r->here] = Snapshot{kept, r->known_count};
    }
    each_successor(r->out->extra.data, &r->out->insts.last(), [&](u32* slot) { arrive(r, r->g.place[*slot]); });
    body_close(r->out);
}

u16 align_flags(const Module* m, u32 attrs, u64 distance) {
    u64 align = attrs && m->param_attrs.data[attrs].align ? m->param_attrs.data[attrs].align : 1;
    if (distance) align = min_of<u64>(align, distance & (0 - distance));
    return static_cast<u16>(std::countr_zero(align) + 1);
}

// A copy of what is known is as many stores of it: read whole where it was just written in parts, the processor would wait until the parts
// are in the cache. And what is stored that way can be known, and written over, by itself.
bool write_known(Rebuild* r, const CallArg* args, u64 size) {
    constexpr u32 MOST_KNOWN = 6;
    constexpr u64 MOST_BYTES = 64;
    if (args[1].type != T_PTR || size > MOST_BYTES) return false;
    const Where from = where_is(r, get(r, args[1].value), size);
    Known parts[MOST_KNOWN] = {};
    u32 count = 0;
    for (u64 at = 0; at < size;) {
        const i64 offset = from.offset + static_cast<i64>(at);
        const Known* part = nullptr;
        for (u32 k = 0; k < r->known_count && !part; k++) {
            const Known& known = r->known[k];
            if (known.base == from.base && known.offset == offset && known.type != T_VOID && known.size && known.size <= size - at) part = &known;
        }
        if (!part || count == (size > 16 ? MOST_KNOWN : 2)) return false;
        parts[count++] = *part;
        at += part->size;
    }
    if (!opt_may(r->o, OPT_FORWARD)) return false;
    const Operand to = get(r, args[0].value);
    u64 at = 0;
    for (u32 k = 0; k < count; k++) {
        const Operand address = at ? make(r, OP_PTRADD, T_I64, to, int_operand(r->m, T_I64, static_cast<i64>(at))) : to;
        store(r, parts[k].type, parts[k].value, address, align_flags(r->m, args[0].attrs, at));
        at += parts[k].size;
    }
    return true;
}

// memcpy, memmove, memset. False when it stays a call.
bool write_copy(Rebuild* r, u32 i) {
    Module* m = r->m;
    const CallWords* call = call_words(r->in.extra, r->in.insts[i]);
    const CallArg* args = call_args(r->in.extra, r->in.insts[i]);
    if (is_never_read(r, args[0].value)) {
        const u32 slot = r->root[op_payload(args[0].value) - 1] - 1;
        note_value(r, slot, 0, r->slots.data[slot].size, 0, 0);
        return true;
    }
    bool is_set = m->symbols.data[op_payload(call->callee)].intrinsic == I_MEMSET;
    if (r->copy_of[i]) {
        const Copy c = r->copies.data[r->copy_of[i] - 1];
        const Slot* to = c.to && r->slots.data[c.to - 1].split ? &r->slots.data[c.to - 1] : nullptr;
        const Slot* from = c.from && r->slots.data[c.from - 1].split ? &r->slots.data[c.from - 1] : nullptr;
        const Slot* s = to ? to : from;
        const u64 start = to ? c.to_at : c.from_at;
        for (u32 k = 0; s && k < s->parts.count; k++) {
            const Part p = s->parts.data[k];
            if (!overlaps(p, start, c.size)) continue;
            const u64 low = max_of<u64>(start, p.offset), bytes = min_of<u64>(start + c.size, end_of(p)) - low, distance = low - start;
            const TypeId type = bytes == p.size ? p.type : int_of_size(bytes);
            Operand value = 0;
            if (from) {
                value = read_slot(r, from, c.from_at + distance, bytes, type);
            } else if (c.is_set) {
                u64 all = c.value * 0x0101010101010101u;
                if (bytes < 8) all &= (u64{1} << (bytes * 8)) - 1;
                if (!c.value) value = zero_of(m, type);
                else if (type == T_FLOAT || type == T_DOUBLE) value = float_operand(m, type, all);
                else value = int_operand(m, type, static_cast<i64>(all));
            } else {
                Operand address = make(r, OP_PTRADD, T_I64, get(r, args[1].value), int_operand(m, T_I64, static_cast<i64>(distance)));
                value = load(r, type, address, align_flags(m, args[1].attrs, distance));
            }
            if (to) {
                write_slot(r, to, low, bytes, type, value);
            } else if (!is_undef(m, value)) {
                Operand address = make(r, OP_PTRADD, T_I64, get(r, args[0].value), int_operand(m, T_I64, static_cast<i64>(distance)));
                store(r, type, value, address, align_flags(m, args[0].attrs, distance));
            }
        }
        if (s) return true;
    }
    i64 size = 0, is_volatile = 0, value = 0;
    if (!opt_on(r->o, OPT_FORWARD) || call->arg_count != 4 || args[0].type != T_PTR || !int_value(m, get(r, args[2].value), args[2].type, &size) ||
        !int_value(m, args[3].value, T_I1, &is_volatile) || is_volatile) return false;
    if (size == 0) return true;
    if (!is_set && size > 0 && write_known(r, args, static_cast<u64>(size))) return true;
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
    r->o->changes++;
    auto in_slot = [&](Operand o) { return is_value(o) && r->root[op_payload(o) - 1] != 0; };
    if (is_value(args[2].value)) r->found_more |= in_slot(args[0].value) || (!is_set && in_slot(args[1].value));
    store(r, type, moved, get(r, args[0].value), align_flags(m, args[0].attrs, 0));
    return true;
}

// The bits below the lowest one, counted, are how far that is from the end; and how far it is, or the highest, is asked in one
// instruction of a number that is not zero, by the branches that led here. The call with its operands as they are here, or 0.
Operand find_bit(Rebuild* r, const Inst& inst, u32 symbol) {
    const TypeId t = inst.type;
    if (t != T_I32 && t != T_I64) return 0;
    const Module* m = r->m;
    const CallArg* args = call_args(r->in.extra, inst);
    Operand from = args[0].value;
    const bool ones = named(m, symbol, "llvm.ctpop.");
    if (ones) {
        from = below_lowest_of(m, r->in.insts, from, t);
        if (!from) return 0;
    } else if (!(named(m, symbol, "llvm.cttz.") || named(m, symbol, "llvm.ctlz.")) || args[1].value != op_imm(0)) {
        return 0;
    }
    const Operand x = get(r, from);
    Inst test = make_inst(OP_ICMP, t, x, op_imm(0));
    test.sub = P_NE;
    bool never_zero = false;
    if (opt_on(r->o, OPT_BRANCH) && is_value(x)) {
        never_zero = answer(r, test) == op_imm(1);
        test.a = from;
        if (!never_zero) never_zero = answer_on_ways(r, test) == op_imm(1);
    }
    if ((!ones && !never_zero) || !opt_may(r->o, OPT_FOLD)) return 0;
    const u32 before = r->out->extra.count;
    if (ones || named(m, symbol, "llvm.cttz.")) return settle(r, put_count(r, t, x, true, never_zero), before);
    CallWords words = *call_words(r->in.extra, inst);
    const CallArg now[2] = {{x, t, 0}, {op_imm(1), T_I1, 0}};
    r->out->extra.append(reinterpret_cast<const u32*>(&words), CALL_WORDS);
    r->out->extra.append(reinterpret_cast<const u32*>(now), 2 * CALL_ARG_WORDS);
    return settle(r, put(r, make_inst(OP_CALL, t, before, 0)), before);
}

// What one of LLVM's functions on the bits of a number makes of constants, or 0.
Operand count_bits(const Rebuild* r, const Inst& inst, u32 symbol) {
    const Module* m = r->m;
    const CallWords* call = call_words(r->in.extra, inst);
    const CallArg* args = call_args(r->in.extra, inst);
    if (m->types.data[inst.type].kind != TY_INT || call->arg_count == 0 || call->arg_count > 3) return 0;
    const u32 bits = static_cast<u32>(m->types.data[inst.type].count);
    i64 x[3] = {};
    for (u32 k = 0; k < call->arg_count; k++) {
        if (!int_value(m, get(r, args[k].value), args[k].type, &x[k])) return 0;
    }
    if (args[0].type != inst.type || (bits != 8 && bits != 16 && bits != 32 && bits != 64)) return 0;
    const u64 all = ~u64{0} >> (64 - bits), a = static_cast<u64>(x[0]) & all, b = static_cast<u64>(x[1]) & all;
    u64 value = 0;
    if (named(m, symbol, "llvm.bswap.")) {
        for (u32 k = 0; k < bits; k += 8) value = value << 8 | (a >> k & 0xFF);
    } else if (named(m, symbol, "llvm.ctpop.")) {
        value = static_cast<u64>(std::popcount(a));
    } else if (named(m, symbol, "llvm.ctlz.") || named(m, symbol, "llvm.cttz.")) {
        if (a == 0 && x[1]) return 0;
        value = named(m, symbol, "llvm.ctlz.") ? static_cast<u64>(std::countl_zero(a)) - (64 - bits) : min_of(static_cast<u64>(std::countr_zero(a)), u64{bits});
    } else if (named(m, symbol, "llvm.fshl.") || named(m, symbol, "llvm.fshr.")) {
        const u64 by = static_cast<u64>(x[2]) % bits, up = named(m, symbol, "llvm.fshl.") ? by : bits - by;
        value = up == 0 ? a : up == bits ? b : a << up | b >> (bits - up);
    } else if (named(m, symbol, "llvm.umin.")) {
        value = min_of(a, b);
    } else if (named(m, symbol, "llvm.umax.")) {
        value = max_of(a, b);
    } else if (named(m, symbol, "llvm.smin.")) {
        value = static_cast<u64>(min_of(x[0], x[1]));
    } else if (named(m, symbol, "llvm.smax.")) {
        value = static_cast<u64>(max_of(x[0], x[1]));
    } else {
        return 0;
    }
    return int_operand(r->m, inst.type, static_cast<i64>(value));
}

constexpr i64 MOST_COPIED = 128, MOST_MOVED = 32;  // bytes: more than these are for the C library

// A call of the C library's memcpy, memmove or memset of a small known size is LLVM's own, which is no call in the end.
bool write_library(Rebuild* r, u32 i) {
    Module* m = r->m;
    const Inst& inst = r->in.insts[i];
    const CallWords* call = call_words(r->in.extra, inst);
    const CallArg* args = call_args(r->in.extra, inst);
    const Operand size = get(r, args[2].value);
    i64 bytes = 0, value = 0;
    if (call->arg_count != 3 || !int_value(m, size, T_I64, &bytes) || bytes < 0 || bytes > MOST_COPIED) return false;
    const Operand to = get(r, args[0].value);
    Operand from = get(r, args[1].value);
    const bool sets = args[1].type != T_PTR;
    if (!sets && bytes > MOST_MOVED && str_eq(symbol_name(m, op_payload(call->callee)), str_lit("memmove"))) return false;
    if (sets && !int_value(m, from, args[1].type, &value)) return false;
    if (!opt_may(r->o, OPT_FOLD)) return false;
    if (sets) from = op_imm(static_cast<i32>(value & 0xFF));
    CallWords words = {};
    words.callee = op_global(copying_symbol(r->o, op_payload(call->callee)));
    words.arg_count = 4;
    words.funclet = call->funclet ? get(r, call->funclet) : 0;
    Array<u32>* extra = &r->out->extra;
    const u32 first = extra->count;
    extra->append(reinterpret_cast<const u32*>(&words), CALL_WORDS);
    const CallArg given[4] = {{to, T_PTR, 0}, {from, sets ? T_I8 : T_PTR, 0}, {size, T_I64, 0}, {op_imm(0), T_I1, 0}};
    extra->append(reinterpret_cast<const u32*>(given), 4 * CALL_ARG_WORDS);
    put(r, make_inst(OP_CALL, T_VOID, first, 0));
    if (bytes) forget(r, where_is(r, to, static_cast<u64>(bytes)));
    r->found_more = true;  // (now it may be a load and a store, and what it copies no longer be in memory)
    r->map[i] = to;
    return true;
}

// A square root is an instruction, and so is taking a sign away. (The library's function also sets errno for that of a negative number, which clang-cl
// does not keep either.)
void write_math(Rebuild* r, u32 i, TypeId type, Operand of, bool root) {
    CallWords words = {};
    words.callee = op_global(math_symbol(r->o, type, root));
    words.arg_count = 1;
    Array<u32>* extra = &r->out->extra;
    const u32 first = extra->count;
    extra->append(reinterpret_cast<const u32*>(&words), CALL_WORDS);
    const CallArg given = {of, type, 0};
    extra->append(reinterpret_cast<const u32*>(&given), CALL_ARG_WORDS);
    r->map[i] = settle(r, put(r, make_inst(OP_CALL, type, first, 0)), first);
}

// The length of a string that is written in the program, or of one of two.
Operand length_of(Rebuild* r, Operand string, bool wide, u32 depth) {
    constexpr i64 MOST = 4096;
    Operand base = 0;
    i64 offset = 0;
    address_of(r->m, r->out->insts.data, string, &base, &offset);
    if (const Inst choice = is_value(base) ? r->out->insts.data[op_payload(base) - 1] : Inst{}; choice.op == OP_SELECT && offset == 0 && depth < 2) {
        const u32* x = r->out->extra.data + choice.b;
        const Operand ways[2] = {x[0], x[1]};
        const u32 of = x[2];
        const Operand yes = of == T_I1 ? length_of(r, ways[0], wide, depth + 1) : 0, no = yes ? length_of(r, ways[1], wide, depth + 1) : 0;
        if (!yes || !no) return 0;
        const u32 words[3] = {yes, no, T_I1};
        const u32 before = r->out->extra.count;
        r->out->extra.append(words, 3);
        return settle(r, put(r, make_inst(OP_SELECT, T_I64, known_now(r, choice.a), before)), before);
    }
    if (op_kind(base) != OPK_GLOBAL) return 0;
    const TypeId type = wide ? T_I16 : T_I8;
    for (i64 k = 0; k < MOST; k++) {
        i64 c = 0;
        const Operand at = constant_at(r, op_payload(base), offset + (wide ? 2 * k : k), type);
        if (!at || !int_value(r->m, at, type, &c)) return 0;
        if (c == 0) return op_imm(static_cast<i32>(k));
    }
    return 0;
}

void write_call(Rebuild* r, u32 i) {
    Module* m = r->m;
    const Inst& inst = r->in.insts[i];
    const CallWords* call = call_words(r->in.extra, inst);
    const CallArg* args = call_args(r->in.extra, inst);
    u16 flags = callee_flags(r->o, call);
    if ((flags & SYM_COPIES) && write_library(r, i)) return;
    if ((flags & SYM_MATH) && call->arg_count == 1 && opt_may(r->o, OPT_FOLD)) {
        write_math(r, i, inst.type, get(r, args[0].value), symbol_name(m, op_payload(call->callee)).data[0] == 's');
        return;
    }
    if ((flags & SYM_LENGTH) && call->arg_count == 1 && opt_on(r->o, OPT_FOLD)) {
        if (const Operand known = length_of(r, get(r, args[0].value), symbol_name(m, op_payload(call->callee)).data[0] == 'w', 0)) {
            r->o->changes++;
            r->map[i] = known;
            return;
        }
    }
    if (flags & SYM_INTRINSIC) {
        u32 symbol = op_payload(call->callee);
        u8 intrinsic = m->symbols.data[symbol].intrinsic;
        if (intrinsic == I_LIFETIME || (intrinsic == I_OTHER && named(m, symbol, "llvm.assume"))) return;
        if ((intrinsic == I_MEMCPY || intrinsic == I_MEMMOVE || intrinsic == I_MEMSET) && write_copy(r, i)) return;
        if (intrinsic == I_OTHER && named(m, symbol, "llvm.expect.")) {
            r->map[i] = get(r, args[0].value);
            return;
        }
        if (intrinsic == I_OTHER && named(m, symbol, "llvm.fmuladd.")) {
            // (No processor we make code for has it as one instruction.)
            const Operand product = make(r, OP_FMUL, inst.type, get(r, args[0].value), get(r, args[1].value));
            r->map[i] = make(r, OP_FADD, inst.type, product, get(r, args[2].value));
            return;
        }
        if (intrinsic == I_OTHER && (flags & SYM_PURE) && opt_on(r->o, OPT_FOLD)) {
            if (const Operand known = count_bits(r, inst, symbol)) {
                r->o->changes++;
                r->map[i] = known;
                return;
            }
            if (const Operand found = find_bit(r, inst, symbol)) {
                r->map[i] = found;
                return;
            }
        }
        if (intrinsic == I_OTHER && named(m, symbol, "llvm.is.constant.") && !is_value(get(r, args[0].value))) {
            r->map[i] = op_imm(1);
            return;
        }
    }
    // Zeroes for a whole object are often put there by its constructor again, and by what it is a part of before.
    i64 bytes = 0, byte = 0, is_volatile = 0;
    const bool zeroes = (flags & SYM_INTRINSIC) && m->symbols.data[op_payload(call->callee)].intrinsic == I_MEMSET && opt_on(r->o, OPT_FORWARD) &&
                        int_value(m, get(r, args[1].value), T_I8, &byte) && byte == 0 && int_value(m, get(r, args[2].value), args[2].type, &bytes) && bytes > 0 &&
                        int_value(m, args[3].value, T_I1, &is_volatile) && !is_volatile;
    if (zeroes && zero_there(r, where_is(r, get(r, args[0].value), static_cast<u64>(bytes))) && opt_may(r->o, OPT_FORWARD)) return;
    u32 before = r->out->extra.count, at = copy(r, i);
    if (!(flags & SYM_INTRINSIC)) pass_call(r);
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
        const Where to = where_is(r, out_args[0].value, known ? static_cast<u64>(size) : ~u64{0});
        // (What was known where it is read is so where it is written.)
        Known copied[8] = {};
        u32 count = 0;
        const Where from = where_is(r, intrinsic == I_MEMSET ? out_args[0].value : out_args[1].value, to.size);
        for (u32 k = 0; k < r->known_count && count < 8 && known && intrinsic != I_MEMSET; k++) {
            const Known& x = r->known[k];
            if (x.base == from.base && x.type != T_VOID && x.offset >= from.offset && x.offset + static_cast<i64>(x.size) <= from.offset + size) copied[count++] = x;
        }
        forget(r, to);
        if (zeroes) remember(r, to, T_VOID, 0);
        for (u32 k = 0; k < count; k++) {
            Where w = to;
            w.offset += copied[k].offset - from.offset;
            w.size = copied[k].size;
            remember(r, w, copied[k].type, copied[k].value);
        }
        return;
    }
    if (!(flags & SYM_READS)) forget_shared(r);
}

void write_br(Rebuild* r, u32 block) { put(r, make_inst(OP_BR, T_VOID, block, 0)); }

// Whether the program says that it never comes to the block.
bool is_never(const Rebuild* r, u32 block) {
    return r->in.insts[r->in.blocks[block].first_inst].op == OP_UNREACHABLE;
}

void write_condbr(Rebuild* r, Operand condition, u32 yes, u32 no, u16 flags) {
    if (opt_on(r->o, OPT_BRANCH)) {
        for (u32 steps = 0; steps < 8 && is_value(condition); steps++) {
            const Inst& made = r->out->insts.data[op_payload(condition) - 1];
            if (made.op != OP_XOR || made.type != T_I1 || made.b != op_imm(1)) break;
            condition = known_now(r, made.a);
            u32 t = yes;
            yes = no;
            no = t;
            flags = br_turned(flags);
        }
        i64 when = 0;
        bool known = int_value(r->m, condition, T_I1, &when);
        if (known || yes == no || is_undef(r->m, condition)) {
            r->o->changes++;
            write_br(r, known && when ? yes : no);
            return;
        }
        if (is_never(r, yes) || is_never(r, no)) {
            const u32 to = is_never(r, no) ? yes : no;
            r->o->changes++;
            write_br(r, to);
            if (u32 s = r->g.place[to]; s > r->here && has_one_way_in(r, s)) r->facts[s] = Fact{condition, condition, to == yes ? u8{2} : u8{1}};
            return;
        }
    }
    // The lowest bit of a number, as of a "bool" that was loaded, is tested as any other bit is: in memory, when it is there.
    // (What is known on each way is still said of the number of one bit.)
    Operand tested = condition;
    if (const Inst cut = is_value(condition) ? r->out->insts.data[op_payload(condition) - 1] : Inst{};
        cut.op == OP_TRUNC && r->m->types.data[cut.b].kind == TY_INT && r->m->types.data[cut.b].count <= 64 && opt_may(r->o, OPT_FOLD)) {
        tested = make(r, OP_AND, cut.b, cut.a, op_imm(1));
        const u32 before = r->out->extra.count;
        Inst test = make_inst(OP_ICMP, cut.b, tested, op_imm(0));
        test.sub = P_NE;
        tested = known_now(r, settle(r, put(r, test), before));
        i64 when = 0;
        if (opt_on(r->o, OPT_BRANCH) && int_value(r->m, tested, T_I1, &when)) {
            r->o->changes++;
            write_br(r, when ? yes : no);
            return;
        }
    }
    u32 at = put(r, make_inst(OP_CONDBR, no, tested, yes));
    r->out->insts.data[at].flags = flags;
    if (yes == no) return;
    if (u32 s = r->g.place[yes]; s > r->here && has_one_way_in(r, s)) r->facts[s] = Fact{condition, tested, 2};
    if (u32 s = r->g.place[no]; s > r->here && has_one_way_in(r, s)) r->facts[s] = Fact{condition, tested, 1};
}

// Where a switch never comes to its default, and the numbers go to one or two places, one of these is the default: a jump, or fewer
// compares. (With more of them a table that need not ask whether the number is in it may be the better.)
void drop_never(Rebuild* r, u32 at) {
    u32* y = r->out->extra.data + r->out->insts.data[at].b;
    if (!y[1] || !is_never(r, y[0])) return;
    const u32 one = y[3];
    u32 other = one, ones = 0;
    for (u32 k = 0; k < y[1]; k++) {
        const u32 to = y[3 + 2 * k];
        if (to == one) ones++;
        else if (other != one && to != other) return;
        else other = to;
    }
    y[0] = 2 * ones >= y[1] ? one : other;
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
        r->o->changes++;
        write_br(r, to);
        return;
    }
    const u32 at = copy(r, i);
    if (!opt_on(r->o, OPT_BRANCH)) return;
    drop_never(r, at);
    // (A number that goes where all others do needs no mention, and with one left it is a compare.)
    u32* y = r->out->extra.data + r->out->insts.data[at].b;
    u32 left = 0;
    for (u32 k = 0; k < y[1]; k++) {
        if (y[3 + 2 * k] == y[0]) continue;
        y[2 + 2 * left] = y[2 + 2 * k];
        y[3 + 2 * left++] = y[3 + 2 * k];
    }
    if (left == y[1] && left != 1) return;
    r->o->changes++;
    y[1] = left;
    if (left > 1) return;
    const u32 others = y[0], number = y[2], to = y[3];
    body_truncate(r->out, at);
    r->sides.truncate(at);
    if (!left) {
        write_br(r, others);
        return;
    }
    const u32 before = r->out->extra.count;
    Inst test = make_inst(OP_ICMP, inst.type, on, number);
    test.sub = P_EQ;
    write_condbr(r, known_now(r, settle(r, put(r, test), before)), to, others, 0);
}

// An index into structs of a size that is not 1, 2, 4 or 8 is multiplied by an instruction of its own, so that
// one that is used again is multiplied once. False when the address is one the processor adds up.
bool write_index(Rebuild* r, u32 i) {
    Module* m = r->m;
    const Inst& inst = r->in.insts[i];
    const u32* x = r->in.extra + inst.a;
    // Calls step(index, its type, how far one is, how far it is when it is constant) for each.
    auto each = [&](auto step) {
        TypeId t = inst.type;
        for (u32 k = 0; k < inst.b; k++) {
            const Operand index = get(r, x[2 + 2 * k]);
            i64 v = 0;
            const bool known = int_value(m, index, x[1 + 2 * k], &v);
            const GepStep by = gep_step(m, &t, k, v);
            if (known) step(Operand{0}, T_I64, u64{0}, by.at + v * static_cast<i64>(by.size));
            else step(index, static_cast<TypeId>(x[1 + 2 * k]), by.size, i64{0});
        }
    };
    bool multiplies = false, numbers = true;
    each([&](Operand index, TypeId type, u64 size, i64) {
        if (!index) return;
        multiplies |= size > 8 || (size && !is_pow2(size));
        numbers &= m->types.data[type].kind == TY_INT && m->types.data[type].count <= 64 && size <= INT32_MAX;
    });
    if (!multiplies || !numbers) return false;
    Operand address = get(r, x[0]);
    i64 distance = 0;
    each([&](Operand index, TypeId type, u64 size, i64 constant) {
        distance += constant;
        if (!index || !size) return;
        if (type != T_I64) index = make(r, OP_SEXT, T_I64, index, type);
        if (size != 1) index = make(r, OP_MUL, T_I64, index, int_operand(m, T_I64, static_cast<i64>(size)));
        address = make(r, OP_PTRADD, T_I64, address, index);
    });
    if (distance) {
        Inst last = make_inst(OP_PTRADD, T_I64, address, int_operand(m, T_I64, distance));
        last.flags = inst.flags;
        const u32 before = r->out->extra.count;
        address = settle(r, put(r, last), before);
    }
    r->map[i] = address;
    return true;
}

Operand copy_settled(Rebuild* r, u32 i) {
    const u32 before = r->out->extra.count, at = copy(r, i);
    return settle(r, at, before);
}

// The remainder of a division by a constant is made from the quotient, which is often wanted too. (The code generator
// would do the same.) 0 when it stays one.
Operand write_remainder(Rebuild* r, u32 i) {
    const Inst inst = r->in.insts[i];
    const Operand x = get(r, inst.a), by = get(r, inst.b);
    i64 value = 0;
    if (!is_value(x) || !int_value(r->m, by, inst.type, &value) || type_size(r->m, inst.type) > 8) return 0;
    const u64 size = inst.op == OP_SREM && value < 0 ? 0 - static_cast<u64>(value) : static_cast<u64>(value);
    if (size <= 1 || (inst.op == OP_UREM && (value < 0 || is_pow2(size))) || (is_pow2(size) && (value < 0 || size > u64{1} << 30))) return 0;
    const Operand quotient = make(r, inst.op == OP_UREM ? OP_UDIV : OP_SDIV, inst.type, x, by);
    return make(r, OP_SUB, inst.type, x, make(r, OP_MUL, inst.type, quotient, by));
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
            r->sides.data[at].slot = r->root[i];
            r->map[i] = op_value(at + 1);
            return;
        }
        case OP_LOAD:
            if (const Slot* s = split(inst.a)) {
                const u64 at = static_cast<u64>(r->at[op_payload(inst.a) - 1]);
                if (!has_members(r->m, inst.type)) {
                    r->map[i] = read_slot(r, s, at, type_store_size(r->m, inst.type), inst.type);
                    return;
                }
                r->map[i] = op_const(C_UNDEF);
                visit_members(r->m, inst.type, [&](u64 offset, u64 bytes, TypeId type, u32 k) {
                    const u32 x[5] = {r->map[i], read_slot(r, s, at + offset, bytes, type), type, 1, k};
                    if (is_undef(r->m, x[1])) return;
                    const u32 first = r->out->extra.count;
                    r->out->extra.append(x, 5);
                    r->map[i] = op_value(put(r, make_inst(OP_INSERTVALUE, inst.type, first, 0)) + 1);
                });
                return;
            }
            r->map[i] = load(r, inst.type, get(r, inst.a), inst.flags);
            return;
        case OP_STORE:
            if (inst.sub) {
                if (split(inst.b) || is_never_read(r, inst.b)) return;
                const Inst mark = {OP_STORE, inst.sub, 0, inst.type, inst.a, get(r, inst.b)};
                put(r, mark);
                forget(r, where_is(r, mark.b, type_store_size(r->m, inst.type)));
                return;
            }
            if (const Slot* s = split(inst.b)) {
                const u64 at = static_cast<u64>(r->at[op_payload(inst.b) - 1]);
                const Operand value = get(r, inst.a);
                visit_members(r->m, inst.type, [&](u64 offset, u64 bytes, TypeId type, u32 k) {
                    Operand member = value;
                    if (type != inst.type) {
                        const u32 x[3] = {inst.type, 1, k}, first = r->out->extra.count;
                        r->out->extra.append(x, 3);
                        member = settle(r, put(r, make_inst(OP_EXTRACTVALUE, type, value, first)), first);
                    }
                    write_slot(r, s, at + offset, bytes, type, member);
                });
                return;
            }
            if (is_never_read(r, inst.b)) {
                const u32 address = op_payload(inst.b) - 1, slot = r->root[address] - 1;
                const i64 at = r->at[address];
                if (at == ANYWHERE || at < 0) note_value(r, slot, 0, r->slots.data[slot].size, 0, 0);
                else note_value(r, slot, static_cast<u64>(at), type_store_size(r->m, inst.type), get(r, inst.a), 0);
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
        case OP_CONDBR: write_condbr(r, get(r, inst.a), inst.b, inst.type, inst.flags); return;
        case OP_SWITCH: write_switch(r, i); return;
        case OP_ATOMICRMW: case OP_CMPXCHG: case OP_FENCE: case OP_VA_ARG: case OP_CATCHPAD: case OP_CLEANUPPAD:
            r->map[i] = op_value(copy(r, i) + 1);
            forget_shared(r);
            // (These may write a slot whose address went nowhere else.)
            if (inst.op == OP_VA_ARG) r->known_count = 0;
            if (inst.op == OP_ATOMICRMW || inst.op == OP_CMPXCHG) {
                const Inst& made = r->out->insts.last();
                forget(r, where_is(r, inst.op == OP_ATOMICRMW ? made.a : r->out->extra.data[made.a], type_size(r->m, made.type)));
            }
            return;
        case OP_GEP:
            if (opt_on(r->o, OPT_FOLD) && write_index(r, i)) return;
            r->map[i] = copy_settled(r, i);
            return;
        case OP_FPTRUNC: {
            // The root of a float, worked out as a double's, is the same rounded once.
            const Operand root = get(r, inst.a);
            const Inst* made = inst.type == T_FLOAT && is_value(root) ? &r->out->insts.data[op_payload(root) - 1] : nullptr;
            if (made && made->op == OP_CALL && made->type == T_DOUBLE && opt_on(r->o, OPT_FOLD)) {
                const CallWords* call = call_words(r->out->extra.data, *made);
                const Operand of = call->arg_count == 1 ? call_args(r->out->extra.data, *made)[0].value : 0;
                const Inst* wide = is_value(of) ? &r->out->insts.data[op_payload(of) - 1] : nullptr;
                if (wide && wide->op == OP_FPEXT && wide->b == T_FLOAT && op_kind(call->callee) == OPK_GLOBAL &&
                    str_eq(symbol_name(r->m, op_payload(call->callee)), str_lit("llvm.sqrt.f64")) && opt_may(r->o, OPT_FOLD)) {
                    write_math(r, i, T_FLOAT, wide->a, true);
                    return;
                }
                if (wide && wide->op == OP_FPEXT && wide->b == T_FLOAT && op_kind(call->callee) == OPK_GLOBAL &&
                    str_eq(symbol_name(r->m, op_payload(call->callee)), str_lit("llvm.fabs.f64")) && opt_may(r->o, OPT_FOLD)) {
                    write_math(r, i, T_FLOAT, wide->a, false);
                    return;
                }
            }
            r->map[i] = copy_settled(r, i);
            return;
        }
        case OP_SELECT: {
            // (Between what other choices are here.)
            const u32 before = r->out->extra.count, at = copy(r, i);
            for (u32 k = 0; k < 2; k++) {
                const u32 x = r->out->insts.data[at].b + k;
                r->out->extra.data[x] = on_the_way(r, r->out->extra.data[x], 0, false);
            }
            r->map[i] = settle(r, at, before);
            return;
        }
        case OP_ICMP: {
            const Operand is = opt_on(r->o, OPT_BRANCH) ? answer_on_ways(r, inst) : 0;
            r->map[i] = is && opt_may(r->o, OPT_BRANCH) ? is : copy_settled(r, i);
            return;
        }
        case OP_SDIV: case OP_SREM: {
            // (What is known not to be negative is divided by a power of two without a sign: a shift, or some of its bits.)
            i64 by = 0;
            const Operand of = get(r, inst.a);
            if (opt_on(r->o, OPT_FOLD) && is_value(of) && int_value(r->m, get(r, inst.b), inst.type, &by) && by > 1 && is_pow2(static_cast<u64>(by)) && is_never_negative(r, of, inst.type)) {
                r->map[i] = make(r, inst.op == OP_SDIV ? OP_UDIV : OP_UREM, inst.type, of, int_operand(r->m, inst.type, by));
                return;
            }
            // What leaves nothing, as the distance of two pointers does, is a product: an odd number has an inverse among numbers that go around.
            const u32 bits = int_bits(r->m, inst.type);
            if (inst.op == OP_SDIV && (inst.flags & F_EXACT) && opt_on(r->o, OPT_FOLD) && (bits == 32 || bits == 64) && int_value(r->m, get(r, inst.b), inst.type, &by) && by > 2 &&
                !is_pow2(static_cast<u64>(by)) && opt_may(r->o, OPT_FOLD)) {
                const u32 twos = static_cast<u32>(std::countr_zero(static_cast<u64>(by)));
                const u64 odd = static_cast<u64>(by) >> twos;
                u64 inverse = odd;  // (right for three bits, and each step doubles that)
                for (u32 k = 0; k < 5; k++) inverse *= 2 - odd * inverse;
                Operand whole = of;
                if (twos) {
                    Inst shift = make_inst(OP_ASHR, inst.type, of, op_imm(static_cast<i32>(twos)));
                    shift.flags = F_EXACT;
                    const u32 before = r->out->extra.count;
                    whole = settle(r, put(r, shift), before);
                }
                r->map[i] = make(r, OP_MUL, inst.type, whole, int_operand(r->m, inst.type, static_cast<i64>(inverse)));
                return;
            }
            [[fallthrough]];
        }
        case OP_UREM:
            if (inst.op == OP_SDIV) {
                r->map[i] = copy_settled(r, i);
                return;
            }
            r->map[i] = opt_on(r->o, OPT_FOLD) ? write_remainder(r, i) : 0;
            if (!r->map[i]) r->map[i] = copy_settled(r, i);
            return;
        default: {
            r->map[i] = op_is_terminator(inst.op) || inst.op == OP_FREEZE ? op_value(copy(r, i) + 1) : copy_settled(r, i);
            return;
        }
    }
}

// What a slot of one part, an alloca of `in`, has where block `b` starts, which has just been opened; 0 when that is not known, as
// where ways meet that leave different values there and nothing reads it after: it has no phi then.
Operand in_slot_at(const Rebuild* r, u32 b, Operand slot) {
    const u32 root = r->root[op_payload(slot) - 1];
    if (!root || r->slots.data[root - 1].parts.count != 1) return 0;
    const u32 part = r->slots.data[root - 1].first_part;
    bool known = pred_count(r, b) < 2;
    for (u32 k = r->first_part_phi[b]; k < r->first_part_phi[b + 1] && !known; k++) known = r->part_phis[k] == part;
    return known && !is_undef(r->m, r->current[part]) ? r->current[part] : 0;
}

void write_block(Rebuild* r, u32 b, bool header, bool irregular) {
    r->here = b;
    if (b != 0) body_open(r->out);
    r->out_block[b] = r->out->blocks.count - 1;
    if (const Fact& fact = r->facts[b]; fact.truth) {
        learn(r, fact.condition, fact.truth == 2, 0);
        learn(r, fact.tested, fact.truth == 2, 0);
    }
    write_phis(r, b, header);
    for (u32 k = r->first_part_phi[b]; r->var_in && k < r->first_part_phi[b + 1]; k++) note_part(r, r->part_phis[k], NOTE_JOIN);
    enter_memory(r, b, header, irregular);
    const Block& block = r->in.blocks[r->g.order.data[b]];
    const Slice<const DebugNote> notes = r->in.notes;
    const DebugNote* note = std::lower_bound(notes.begin(), notes.end(), block.first_inst, [](const DebugNote& x, u32 i) { return x.at < i; });
    for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
        for (; note != notes.end() && note->at == i; note++) {
            DebugNote here = *note;
            here.at = r->out->insts.count;
            if (here.flags & NOTE_IN_SLOT) here.value = in_slot_at(r, b, here.value), here.flags &= ~u32{NOTE_IN_SLOT};
            else if (is_value(here.value)) here.value = r->map[op_payload(here.value) - 1];
            r->out->notes.push(here);
        }
        r->now = i;
        write_inst(r, i);
    }
    leave(r);
}

void walk(Rebuild* r) {
    struct Level { u32 place, parts, truths; };
    Array<Level> levels = {};
    levels.init(r->scratch, 64);
    for (u32 k = 0; k < r->g.n; k++) {
        u32 b = r->g.walk[k];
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
        if (b != 0 && !r->arrived[b] && !(irregular && r->out_block[r->g.idom[b]] != OPT_NONE)) continue;
        levels.push(Level{b, r->undo_parts.count, r->undo_truths.count});
        write_block(r, b, header, irregular);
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
        each_successor(out->extra.data, &out->insts.data[block.first_inst + block.inst_count - 1], [&](u32* slot) {
            *slot = r->out_block[r->g.place[*slot]];
            UC_CHECK(*slot != OPT_NONE);
        });
    }
    for (Operand& followed : r->o->followed) {
        if (is_value(followed)) followed = r->map[op_payload(followed) - 1];
    }
}

// Whether something asks for the sign of a loop's counter that never has one. That is known of a phi as it is written, but this one was in
// memory until now (`counts_up`).
bool tests_a_counter(const Rebuild* r) {
    const Inst* insts = r->out->insts.data;
    u8* counts = nullptr;
    for (const HeaderPhi& h : r->headers) {
        const Inst& phi = insts[h.inst];
        const u32 bits = int_bits(r->m, phi.type);
        if (h.index < r->in_phis[h.place] || bits < 8 || bits > 64 || r->o->replaced[h.inst]) continue;
        bool up = true;
        for (u32 e = 0; e < phi.b && up; e++) {
            const Operand v = r->out->extra.data[phi.a + 2 * e];
            i64 more = 0;
            const Inst* sum = is_value(v) ? &insts[op_payload(v) - 1] : nullptr;
            up = v == op_value(h.inst + 1) || (sum && sum->op == OP_ADD && (sum->flags & F_NSW) && sum->a == op_value(h.inst + 1) && int_value(r->m, sum->b, phi.type, &more) && more >= 0) ||
                 is_not_negative(r->o, r->out, v, phi.type);
        }
        if (!up) continue;
        if (!counts) counts = push_array_zero<u8>(r->scratch, r->out->insts.count);
        counts[h.inst] = 1;
    }
    for (u32 i = r->in.arg_count; counts && i < r->out->insts.count; i++) {
        if (insts[i].op != OP_ICMP || !is_value(insts[i].a) || !counts[op_payload(insts[i].a) - 1]) continue;
        if (insts[i].sub >= P_SGT && (insts[i].b == op_imm(0) || insts[i].b == op_imm(-1))) return true;
        // (Both ends of a row, joined into one test.)
        if ((insts[i].sub == P_ULT || insts[i].sub == P_UGE) && !is_value(insts[i].b)) return true;
    }
    return false;
}

// Whether a slot stayed in memory for an offset that turned out to be a number, or for what found_more
// tells of: another time it can be made into values.
bool found_offsets(const Rebuild* r) {
    if (!opt_may(r->o, OPT_PROMOTE)) return false;
    if (r->found_more || tests_a_counter(r)) return true;
    // (Or for what a block did with it that turned out never to run.)
    for (u32 b = 0; b < r->g.n && r->slots.count; b++) {
        if (r->out_block[b] != OPT_NONE) continue;
        const Block& block = r->in.blocks[r->g.order.data[b]];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            bool there = false;
            each_operand(r->in.extra, &r->in.insts[i], [&](const Operand* slot) {
                const u32 root = is_value(*slot) ? r->root[op_payload(*slot) - 1] : 0;
                there |= root && !r->slots.data[root - 1].split;
            });
            if (there) return true;
        }
    }
    bool any = false;
    for (const Slot& s : r->slots) any |= s.somewhere && !s.escaped && s.read;
    if (!any) return false;
    u8* unknown = push_array_zero<u8>(r->scratch, r->slots.count + 1);
    for (u32 i = 0; i < r->in.inst_count; i++) {
        if (!r->root[i] || r->at[i] != ANYWHERE || !r->map[i]) continue;
        Operand base = 0;
        i64 offset = 0;
        address_of(r->m, r->out->insts.data, r->map[i], &base, &offset);
        if (!is_value(base) || r->out->insts.data[op_payload(base) - 1].op != OP_ALLOCA) unknown[r->root[i]] = 1;
    }
    for (u32 k = 0; k < r->slots.count; k++) {
        const Slot& s = r->slots.data[k];
        if (s.somewhere && !s.escaped && s.read && !unknown[k + 1]) return true;
    }
    return false;
}

// Which variables of the program are in the slots.
void find_vars(Rebuild* r) {
    const Opt* o = r->o;
    if (!o->vars.count || !r->slots.count) return;
    r->var_in = push_array_zero<u32>(r->scratch, r->slots.count);
    r->next_var = push_array_zero<u32>(r->scratch, o->vars.count);
    r->slot_of.init(r->scratch, r->slots.count);
    for (u32 v = 0; v < o->vars.count; v++) {
        const Operand slot = o->followed.data[v + 1];
        const u32 root = is_value(slot) ? r->root[op_payload(slot) - 1] : 0;
        if (!root) continue;
        r->next_var[v] = r->var_in[root - 1];
        r->var_in[root - 1] = v + 1;
    }
}

}  // namespace

bool opt_rebuild(Opt* o, const View& in, Body* out) {
    Rebuild* r = push_struct_zero<Rebuild>(o->scratch);
    r->o = o;
    r->m = o->m;
    r->scratch = o->scratch;
    r->in = in;
    r->out = out;
    read_graph(o, in, &r->g);
    u32 n = r->g.n;
    r->root = push_array_zero<u32>(r->scratch, in.inst_count);
    r->at = push_array_zero<i64>(r->scratch, in.inst_count);
    r->copy_of = push_array_zero<u32>(r->scratch, in.inst_count);
    r->slots.init(r->scratch, 32);
    r->copies.init(r->scratch, 16);
    r->accesses.init(r->scratch, in.inst_count / 2 + 16);
    find_leaving(r);
    find_uses(r);
    find_loop_ends(r);
    find_writes(r);
    find_vars(r);
    settle_parts(r);
    place_phis(r);

    r->in_phis = push_array_zero<u32>(r->scratch, n);
    r->phi_home = push_array<u32>(r->scratch, in.inst_count);
    r->phi_count = push_array<u32>(r->scratch, n);
    r->first_incoming = push_array<u64>(r->scratch, n);
    u64 incoming = 0;
    for (u32 b = 0; b < n; b++) {
        const Block& block = in.blocks[r->g.order.data[b]];
        while (in.insts[block.first_inst + r->in_phis[b]].op == OP_PHI) r->phi_home[block.first_inst + r->in_phis[b]++] = b;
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
    return found_offsets(r);
}

}  // namespace uc::be
