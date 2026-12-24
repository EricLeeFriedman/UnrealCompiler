// Stores next to each other that one store does: docs/backend/optimizer.md, "Stores joined".
#include "backend/opt_body.h"

namespace uc::be {

Place place_of(Module* m, const Inst* insts, Operand address, TypeId t) {
    Place p = {};
    address_of(m, insts, address, &p.base, &p.from);
    p.object = p.base;
    while (is_value(p.object) && insts[op_payload(p.object) - 1].op == OP_PTRADD) p.object = insts[op_payload(p.object) - 1].a;
    p.size = type_store_size(m, t);
    return p;
}

bool may_overlap(const Module* m, const View& v, const Place& a, const Place& b) {
    if (a.base == b.base) return a.from < b.from + static_cast<i64>(b.size) && b.from < a.from + static_cast<i64>(a.size);
    if (a.object == b.object) return true;
    return !are_apart(m, v.insts, a.object, b.object);
}

bool are_apart(const Module* m, const Inst* insts, Operand a, Operand b) {
    enum : u8 { SOMEWHERE, SLOT, VARIABLE, PASSED, RESULT };
    auto kind_of = [&](Operand object) -> u8 {
        if (op_kind(object) == OPK_GLOBAL) {
            const Symbol& s = m->symbols.data[op_payload(object)];
            return s.kind == SYM_VARIABLE && s.linkage != L_EXTERN_WEAK ? VARIABLE : SOMEWHERE;
        }
        if (!is_value(object)) return SOMEWHERE;
        const Inst& inst = insts[op_payload(object) - 1];
        if (inst.op == OP_ALLOCA) return SLOT;
        if (inst.op != OP_ARG) return SOMEWHERE;
        return inst.a && (m->param_attrs.data[inst.a].flags & PA_SRET) ? RESULT : PASSED;
    };
    if (a == b) return false;
    const u8 one = kind_of(a), other = kind_of(b);
    // (What is passed to the function was there before its slots. Two addresses that are passed may be the same, but nothing
    // else that is there is where the result goes, which is made by this function.)
    const u8 low = min_of(one, other), high = max_of(one, other);
    return low && !(high == PASSED && low != SLOT);
}

u32 align_of(Module* m, const Inst& inst) {
    return (inst.flags & MEM_ALIGN) ? inst.flags & MEM_ALIGN : type_get(m, inst.type).align_log2 + 1u;
}

namespace {

// A store that a later one may be joined with. Either it writes a constant, or what `load` reads and nothing else uses.
struct Piece {
    Place to, source;
    u32 store, load;
    bool copies;  // it writes what `load` reads (which may be the function's first instruction)
    i64 value;
};
UC_ASSERT_PLAIN_DATA(Piece);
constexpr u32 MOST_PIECES = 16, FAR = 64;  // instructions between two loads that are joined

struct Join {
    Opt* o;
    const Function* f;
    Inst* insts;
    View v;
    Array<Piece> pieces;
    u32* uses;     // by instruction, once somebody asked
    // Sixteen bytes made in this block, with no call since: zeroes, and the numbers that were wanted last.
    Operand zero, number;
    i64 low, high;
};

void count_uses(Join* j) {
    j->uses = push_array_zero<u32>(j->o->scratch, j->v.inst_count);
    for (u32 i = j->v.arg_count; i < j->v.inst_count; i++) {
        j->o->slots.clear();
        inst_operand_slots(j->o->m, const_cast<u32*>(j->v.extra), &j->insts[i], &j->o->slots);
        for (const Operand* slot : j->o->slots) {
            if (is_value(*slot)) j->uses[op_payload(*slot) - 1]++;
        }
    }
}

// What store `i`, of a block that starts at `first`, writes. False: not something that can be joined.
bool read_piece(Join* j, u32 i, u32 first, Piece* p) {
    const Module* m = j->o->m;
    const Inst& inst = j->insts[i];
    const Type& type = m->types.data[inst.type];
    p->to = place_of(j->o->m, j->insts, inst.b, inst.type);
    p->store = i;
    const bool number = type.kind == TY_INT && type.count >= 8 && type.count <= 64 && !(type.count & (type.count - 1));
    if (!number && type.kind != TY_PTR && type.kind != TY_FLOAT && type.kind != TY_DOUBLE) return false;
    if (!is_value(inst.a)) {
        if (number || type.kind == TY_PTR) return int_value(m, inst.a, inst.type, &p->value);
        u64 bits = 0;
        if (!float_value(m, inst.a, inst.type, &bits)) return false;
        p->value = type.kind == TY_FLOAT ? static_cast<i32>(static_cast<u32>(bits)) : static_cast<i64>(bits);
        return true;
    }
    p->load = op_payload(inst.a) - 1;
    const Inst& load = j->insts[p->load];
    if (load.op != OP_LOAD || p->load < first || p->load > i || load.type != inst.type || !is_plain(load)) return false;
    p->copies = true;
    p->source = place_of(j->o->m, j->insts, load.a, load.type);
    return true;
}

// Whether the two loads can be one where the later of them is.
bool loads_meet(const Join* j, const Piece& low, const Piece& high) {
    if (low.source.base != high.source.base || low.source.from + static_cast<i64>(low.source.size) != high.source.from) return false;
    const u32 from = min_of(low.load, high.load), to = max_of(low.load, high.load);
    if (from == to || to - from > FAR) return false;
    if (!j->uses) count_uses(const_cast<Join*>(j));
    if (j->uses[low.load] != 1 || j->uses[high.load] != 1) return false;
    Place both = low.source;
    both.size += high.source.size;
    for (u32 i = from + 1; i < to; i++) {
        const Inst& inst = j->insts[i];
        if (inst.op == OP_LOAD && is_plain(inst)) continue;
        if (inst.op == OP_STORE && is_plain(inst)) {
            // (These two will be written after the load.)
            if (i != low.store && i != high.store && may_overlap(j->o->m, j->v, both, place_of(j->o->m, j->insts, inst.b, inst.type))) return false;
            continue;
        }
        if (is_call(inst) ? !(callee_flags(j->o, call_words(j->v.extra, inst)) & SYM_NOMEM) : !is_removable(j->o, j->v, inst)) return false;
    }
    return true;
}

// Nothing is left of instruction `i`, whose value nobody uses, but a number.
void drop(Join* j, u32 i) {
    const Operand zero = int_operand(j->o->m, T_I32, 0);
    j->insts[i] = make_inst(OP_ADD, T_I32, zero, zero);
    // (A debugger is not told of a value that is not made any more.)
    for (u32 k = 0; k < j->f->debug_note_count; k++) {
        DebugNote* note = &j->o->m->debug_notes.data[j->f->first_debug_note + k];
        if (note->value == op_value(i + 1)) note->value = 0;
    }
}

// Whether an instruction that stores eight bytes has room for a number.
bool fits_store(i64 value) { return value == static_cast<i32>(value); }

Operand pair_of(Module* m, TypeId type, i64 low, i64 high) {
    const i64 both[2] = {low, high};
    u8 bytes[16] = {};
    memcpy(bytes, both, sizeof bytes);
    return number_of_bytes(m, type, bytes);
}

// Makes `p`, the later store, write what `q` does too, if one instruction can.
bool join(Join* j, const Piece& q, Piece* p) {
    Module* m = j->o->m;
    if (q.to.base != p->to.base || q.to.size != p->to.size || q.copies != p->copies) return false;
    const u32 half = static_cast<u32>(p->to.size), size = 2 * half;
    const bool below = q.to.from + static_cast<i64>(half) == p->to.from;
    if (size > 16 || (!below && p->to.from + static_cast<i64>(half) != q.to.from)) return false;
    const Piece low = below ? q : *p, high = below ? *p : q;
    i64 value = 0;
    if (p->copies) {
        if (!loads_meet(j, low, high)) return false;
    } else if (size == 16) {
        // (Two stores of a number that fits in one, or one load and one store. A number that does not fit takes two of its own.)
        if ((low.value || high.value) && fits_store(low.value) && fits_store(high.value)) return false;
    } else {
        const u64 bits = (static_cast<u64>(low.value) & mask_of(8 * half)) | static_cast<u64>(high.value) << (8 * half);
        value = static_cast<i64>(bits << (64 - 8 * size)) >> (64 - 8 * size);
    }
    if (!opt_may(j->o, OPT_JOIN)) return false;
    const TypeId type = size == 16 ? type_vector(m, T_I64, 2) : size == 8 ? T_I64 : size == 4 ? T_I32 : T_I16;
    Inst store = make_inst(OP_STORE, type, 0, j->insts[low.store].b);
    store.flags = static_cast<u16>(align_of(m, j->insts[low.store]));
    if (p->copies) {
        Inst load = make_inst(OP_LOAD, type, j->insts[low.load].a, 0);
        load.flags = static_cast<u16>(align_of(m, j->insts[low.load]));
        const u32 at = max_of(low.load, high.load);
        drop(j, low.load);
        drop(j, high.load);
        j->insts[at] = load;
        store.a = op_value(at + 1);
        p->load = at;
        p->source = low.source;
        p->source.size = size;
    } else {
        store.a = size < 16 ? int_operand(m, type, value) : low.value || high.value ? (j->number && j->low == low.value && j->high == high.value ? j->number : 0) : j->zero;
    }
    drop(j, q.store);
    if (!store.a) {
        // (A register is cleared once for all of them, and loaded once for the same numbers one after the other.)
        const bool zero = !low.value && !high.value;
        j->insts[q.store] = make_inst(OP_FREEZE, type, zero ? op_const(C_ZERO) : pair_of(m, type, low.value, high.value), 0);
        store.a = op_value(q.store + 1);
        if (zero) {
            j->zero = store.a;
        } else {
            j->number = store.a;
            j->low = low.value;
            j->high = high.value;
        }
    }
    j->insts[p->store] = store;
    p->to.from = low.to.from;
    p->to.size = size;
    p->value = value;
    return true;
}

void forget(Join* j, const Place& place) {
    u32 kept = 0;
    for (const Piece& p : j->pieces) {
        if (!may_overlap(j->o->m, j->v, p.to, place)) j->pieces.data[kept++] = p;
    }
    j->pieces.truncate(kept);
}

}  // namespace

// Works in place on a function of the module, when all are finished: a part of what one store writes would be harder to find
// again in a function this one is copied into.
void opt_join(Opt* o, const Function& f, const View& v) {
    if (!opt_on(o, OPT_JOIN)) return;
    Temp temp = temp_begin(o->scratch);
    // (What this one grows into here is given back with the rest, so it is as before when it is.)
    const Array<Operand*> slots = o->slots;
    Join join_state = {};
    Join* j = &join_state;
    j->o = o;
    j->f = &f;
    j->insts = o->m->insts.data + f.first_inst;
    j->v = v;
    j->pieces.init(o->scratch, MOST_PIECES);
    for (u32 b = 0; b < v.block_count; b++) {
        const Block& block = v.blocks[b];
        j->pieces.clear();
        j->zero = j->number = 0;
        for (u32 i = max_of(block.first_inst, v.arg_count); i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = j->insts[i];
            if (inst.op != OP_LOAD && inst.op != OP_STORE) {
                if (is_call(inst)) j->zero = j->number = 0;
                if (j->pieces.count && (is_call(inst) ? !(callee_flags(o, call_words(v.extra, inst)) & SYM_NOMEM) : !is_removable(o, v, inst))) j->pieces.clear();
                continue;
            }
            if (!is_plain(inst)) {
                j->pieces.clear();
                continue;
            }
            if (inst.op == OP_LOAD) {
                if (j->pieces.count) forget(j, place_of(j->o->m, j->insts, inst.a, inst.type));
                continue;
            }
            if (inst.sub) {
                if (j->pieces.count) forget(j, place_of(j->o->m, j->insts, inst.b, inst.type));
                continue;
            }
            Piece p = {};
            const bool fits = read_piece(j, i, block.first_inst, &p);
            forget(j, p.to);
            if (!fits) continue;
            for (bool joined = true; joined;) {
                joined = false;
                for (u32 k = 0; k < j->pieces.count && !joined; k++) {
                    joined = join(j, j->pieces.data[k], &p);
                    if (!joined) continue;
                    j->pieces.data[k] = j->pieces.last();
                    j->pieces.truncate(j->pieces.count - 1);
                }
            }
            if (j->pieces.count == MOST_PIECES) {
                for (u32 k = 1; k < MOST_PIECES; k++) j->pieces.data[k - 1] = j->pieces.data[k];
                j->pieces.truncate(MOST_PIECES - 1);
            }
            j->pieces.push(p);
        }
    }
    o->slots = slots;
    temp_end(temp);
}

}  // namespace uc::be
