// The same work on numbers next to each other, done on all of them at once: docs/backend/optimizer.md, "Numbers packed".
//
// It starts where two doubles or four floats are stored next to each other, or where two products of doubles are added, and
// goes from there to what these are made of, as long as that is the same operation for each. What it finds in a block is a
// set of packs, of which each stands for as many instructions. They are counted both ways, and written only when that is less.
// Values that one block puts together may be a pack of the block that makes them. So blocks are looked at from the last to the
// first, and what was put together in those before is where to start as well.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

constexpr u32 MOST_LANES = 4;
constexpr u32 MOST_PACKS = 256;  // in a block: all are looked at for each start
constexpr u32 MOST_WANTS = 256;  // that wait for the blocks that make the values
constexpr u32 MOST_STORES = 256;
constexpr u32 FAR = 256;         // instructions that something is moved over
constexpr u32 DEEP = 12;
constexpr i32 MAY_COST = 2;      // what a start may cost that another may pay for: "x * (x | y)" pays for the loads of the sum

enum PackKind : u8 {
    PACK_OP,      // an operation for each lane
    PACK_LOAD,
    PACK_PHI,
    PACK_STORE,   // (its lanes are the stores)
    PACK_VECTOR,  // the first lanes of a vector that is there
    PACK_NUMBERS,
    PACK_SAME,    // one value in all lanes
    PACK_GATHER,  // values put together one by one
};
struct Pack {
    u8 kind;
    u8 op;
    u16 flags;
    TypeId elem;
    Operand lanes[MOST_LANES];
    u32 operands[2];  // packs, plus one
    u32 first_edge, edges;  // of a phi, in Packer::edges
    u32 at;           // where it is written: at the last of its instructions
    u32 users;
    u32 same;         // the pack that a PACK_GATHER is, in the block that makes its values, plus one
    u32 written;      // its instruction in the new body, plus one
    u8 at_end;        // it is written at the end of its block, for a phi of another
    u8 free;          // it is not counted: before a loop, or
    u8 hoped;         // most likely a pack of another block that has not been looked at
};
UC_ASSERT_PLAIN_DATA(Pack);

struct Edge { u32 pack, block; };  // what a phi is given by a block: a pack, plus one
UC_ASSERT_PLAIN_DATA(Edge);
struct Start { u32 lanes[MOST_LANES], span; };  // stores, the two products of a sum, or what another block puts together
UC_ASSERT_PLAIN_DATA(Start);
struct StoreAt { Place to; u32 store; };
struct Fix { u32 word; u32 pack; u32 made; Operand constant; };  // the operand: a pack, or an instruction, each plus one, or a constant
UC_ASSERT_PLAIN_DATA(Fix);

struct Packer {
    Opt* o;
    Module* m;
    View in;
    u32 lanes;               // of the packs being made
    u32 first, end;          // of the block
    u32 block;               // where it is in `order`
    Array<u32> order;
    u32* place;              // by block: where it is in `order`, or OPT_NONE
    u32* block_of;           // by instruction
    u32* loop;               // by place in `order`: that of the first block of the innermost loop it is in, or 0
    bool phis;               // those can be packed
    Array<Pack> packs;       // of all blocks
    u32 base;                // the first of this block's
    Array<Edge> edges;
    Array<u32> wants;        // PACK_GATHERs of other blocks whose values one block makes, which has not been looked at
    u32 *first_user, *users; // by instruction
    u32* member;             // by instruction: the pack it is a lane of, plus one
    u32* taken;              // by instruction, while a set is counted: uses that take it from its pack
    u8* alone;               // by instruction: it cannot be in a pack where it was tried
    Array<u32> tried;        // those
    Array<StoreAt> stores;
    Array<Start> pending;
    Body* out;
    Operand* map;
    Array<Fix> fixes;
};

bool is_arithmetic(u8 op) { return op == OP_FADD || op == OP_FSUB || op == OP_FMUL || op == OP_FDIV || op == OP_FNEG; }
bool makes_packs(u8 op) { return is_arithmetic(op) || op == OP_LOAD || op == OP_PHI; }
bool turns(u8 op) { return op == OP_FADD || op == OP_FMUL; }
bool here(const Packer* p, Operand v) { return is_value(v) && op_payload(v) - 1 >= p->first && op_payload(v) - 1 >= p->in.arg_count && op_payload(v) - 1 < p->end; }
u32 lanes_of(TypeId elem) { return elem == T_FLOAT ? 4 : 2; }
const Inst& inst_of(const Packer* p, Operand v) { return p->in.insts[op_payload(v) - 1]; }
u32 use_count(const Packer* p, u32 i) { return p->first_user[i + 1] - p->first_user[i]; }
Place place(const Packer* p, Operand address, TypeId t) { return place_of(p->m, p->in.insts, address, t); }

bool read_extract(const Packer* p, Operand v, Operand* vector, i64* lane) {
    if (!is_value(v)) return false;
    const Inst& inst = inst_of(p, v);
    if (inst.op != OP_EXTRACTELEMENT) return false;
    const u32* x = p->in.extra + inst.b;
    const Type& t = p->m->types.data[x[0]];
    *vector = inst.a;
    return t.kind == TY_VECTOR && t.count == p->lanes && int_value(p->m, x[1], x[2], lane);
}

// ---- finding --------------------------------------------------------------------------------------

// Whether nothing between a load or store and where it is moved to, further down, is in its way.
bool may_move(const Packer* p, u32 from, u32 to) {
    const Inst& moved = p->in.insts[from];
    const bool store = moved.op == OP_STORE;
    if (to - from > FAR) return false;
    const Place mine = place(p, store ? moved.b : moved.a, moved.type);
    for (u32 i = from + 1; i < to; i++) {
        const Inst& inst = p->in.insts[i];
        if (inst.op == OP_LOAD && is_plain(inst)) {
            if (store && may_overlap(p->m, p->in, mine, place(p, inst.a, inst.type))) return false;
        } else if (inst.op == OP_STORE && is_plain(inst)) {
            // (One that is moved as well is out of a load's way when it goes further.)
            if (!store && p->member[i] && p->packs.data[p->member[i] - 1].at > to) continue;
            if (may_overlap(p->m, p->in, mine, place(p, inst.b, inst.type))) return false;
        } else if (is_call(inst) ? !(callee_flags(p->o, call_words(p->in.extra, inst)) & SYM_NOMEM) : !is_removable(p->o, p->in, inst)) {
            return false;
        }
    }
    return true;
}

// How well two values go together as lanes 0 and `lane`.
u32 likeness(const Packer* p, Operand a, Operand b, u32 lane) {
    if (a == b) return 2;
    if (!is_value(a) || !is_value(b)) return is_value(a) == is_value(b) ? 3 : 0;
    Operand x = 0, y = 0;
    i64 i = 0, k = 0;
    if (read_extract(p, a, &x, &i) && read_extract(p, b, &y, &k)) return x == y && i == 0 && k == lane ? 5 : 0;
    if (!here(p, a) || !here(p, b)) return 0;
    const u32 pack = p->member[op_payload(a) - 1];
    if (pack && p->packs.data[pack - 1].lanes[0] == a && p->packs.data[pack - 1].lanes[lane] == b) return 5;
    const Inst &one = inst_of(p, a), &other = inst_of(p, b);
    if (one.op != other.op) return 0;
    if (is_arithmetic(one.op)) return 3;
    if (one.op != OP_LOAD) return 0;
    const Place low = place(p, one.a, one.type), high = place(p, other.a, other.type);
    if (low.base != high.base) return 0;
    return low.from + static_cast<i64>(low.size * lane) == high.from ? 4 : 1;
}

u32 find_pack(const Packer* p, PackKind kind, const Operand* lanes, TypeId elem) {
    for (u32 n = p->base; n < p->packs.count; n++) {
        const Pack& pack = p->packs.data[n];
        if (pack.kind == kind && !pack.at_end && pack.elem == elem && !memcmp(pack.lanes, lanes, sizeof pack.lanes)) return n + 1;
    }
    return 0;
}

u32 put_pack(Packer* p, PackKind kind, const Operand* lanes, TypeId elem) {
    Pack pack = {};
    pack.kind = kind;
    pack.elem = elem;
    memcpy(pack.lanes, lanes, sizeof pack.lanes);
    if (kind <= PACK_STORE) {
        for (u32 k = 0; k < p->lanes; k++) {
            p->member[op_payload(lanes[k]) - 1] = p->packs.count + 1;
            pack.at = max_of(pack.at, op_payload(lanes[k]) - 1);
        }
    }
    p->packs.push(pack);
    return p->packs.count;
}

void take_back(Packer* p, u32 count) {
    for (u32 n = count; n < p->packs.count; n++) {
        const Pack& pack = p->packs.data[n];
        if (pack.kind == PACK_PHI && pack.edges) p->edges.truncate(min_of(p->edges.count, pack.first_edge));
        if (pack.kind > PACK_STORE) continue;
        for (u32 k = 0; k < p->lanes; k++) p->member[op_payload(pack.lanes[k]) - 1] = 0;
    }
    p->packs.truncate(count);
}

// Whether Y and Z would be loaded together where X is wanted too: most likely X and Y were just stored together, and Z by
// itself, and a load that needs both stores waits until they are written.
bool is_across(const Packer* p, u32 load) {
    const TypeId elem = p->in.insts[load].type;
    const Place low = place(p, p->in.insts[load].a, elem);
    const u32 from = max_of(load - p->first > FAR ? load - FAR : p->first, p->in.arg_count), to = min_of(p->end, load + FAR);
    // The numbers next to each other around it that are loaded or stored here.
    constexpr i64 AROUND = 16;
    u64 there = 0;
    for (u32 i = from; i < to; i++) {
        const Inst& inst = p->in.insts[i];
        if (inst.type != elem || (inst.op != OP_LOAD && inst.op != OP_STORE)) continue;
        const Place other = place(p, inst.op == OP_LOAD ? inst.a : inst.b, elem);
        const i64 distance = other.from - low.from, size = static_cast<i64>(low.size);
        if (other.base == low.base && distance % size == 0 && distance / size >= -AROUND && distance / size < AROUND) there |= u64{1} << (distance / size + AROUND);
    }
    u32 before = 0, count = 1;
    while (before < AROUND && (there >> (AROUND - 1 - before) & 1)) before++;
    while (count < AROUND && (there >> (AROUND + count) & 1)) count++;
    count += before;
    if (p->lanes == 4) return before % 4 != 0;
    return count % 3 == 0 ? before % 3 == 1 : before % 2 == 1 && before % 3 != 0;
}

u32 pack_phis(Packer* p, const Operand* lanes, TypeId elem, u32 depth);

u32 gather(Packer* p, const Operand* lanes, TypeId elem) {
    const u32 old = find_pack(p, PACK_GATHER, lanes, elem);
    return old ? old : put_pack(p, PACK_GATHER, lanes, elem);
}

// Whether numbers that are put together are what the same operation of another block makes, which may be a pack there. (Loads only
// when they are next to each other.)
bool may_be_pack(const Packer* p, const Pack& gathered) {
    for (u32 k = 0; k < p->lanes; k++) {
        const Operand lane = gathered.lanes[k];
        if (!is_value(lane) || here(p, lane) || op_payload(lane) <= p->in.arg_count) return false;
        const u8 op = inst_of(p, lane).op;
        if (op != inst_of(p, gathered.lanes[0]).op || !makes_packs(op)) return false;
        if (op != OP_LOAD) continue;
        const Place first = place(p, inst_of(p, gathered.lanes[0]).a, gathered.elem), at = place(p, inst_of(p, lane).a, gathered.elem);
        if (at.base != first.base || at.from != first.from + static_cast<i64>(k * first.size)) return false;
    }
    return true;
}

// The pack of these values, one for each lane: plus one, as always there is one.
u32 pack_values(Packer* p, const Operand* lanes, TypeId elem, u32 depth) {
    bool constant = true, same = true, inside = true;
    u64 bits = 0;
    for (u32 k = 0; k < p->lanes; k++) {
        constant &= float_value(p->m, lanes[k], elem, &bits);
        same &= lanes[k] == lanes[0];
        inside &= here(p, lanes[k]);
    }
    if (constant || same) {
        const PackKind kind = constant ? PACK_NUMBERS : PACK_SAME;
        const u32 old = find_pack(p, kind, lanes, elem);
        return old ? old : put_pack(p, kind, lanes, elem);
    }
    Operand vector = 0, first_vector = 0;
    i64 lane = 0;
    bool there = true;
    for (u32 k = 0; k < p->lanes && there; k++) {
        there = read_extract(p, lanes[k], &vector, &lane) && lane == k && (!k || vector == first_vector);
        first_vector = vector;
    }
    if (there) {
        const u32 old = find_pack(p, PACK_VECTOR, lanes, elem);
        return old ? old : put_pack(p, PACK_VECTOR, lanes, elem);
    }
    if (!inside || depth == DEEP || p->packs.count - p->base >= MOST_PACKS - 8) return gather(p, lanes, elem);
    const Inst& inst = inst_of(p, lanes[0]);
    if (!makes_packs(inst.op)) return gather(p, lanes, elem);
    const u32 old = p->member[op_payload(lanes[0]) - 1];
    if (old && !memcmp(p->packs.data[old - 1].lanes, lanes, sizeof p->packs.data[0].lanes)) return old;
    u32 last = 0;
    u16 flags = inst.flags;
    for (u32 k = 0; k < p->lanes; k++) {
        const u32 i = op_payload(lanes[k]) - 1;
        const Inst& other = p->in.insts[i];
        if (other.op != inst.op || other.type != elem || p->member[i] || p->alone[i]) return gather(p, lanes, elem);
        for (u32 before = 0; before < k; before++) {
            if (lanes[before] == lanes[k]) return gather(p, lanes, elem);
        }
        flags &= other.flags;
        last = max_of(last, i);
    }
    if (inst.op == OP_PHI) return pack_phis(p, lanes, elem, depth);
    if (inst.op == OP_LOAD) {
        const Place low = place(p, inst.a, elem);
        for (u32 k = 0; k < p->lanes; k++) {
            const u32 i = op_payload(lanes[k]) - 1;
            const Place other = place(p, p->in.insts[i].a, elem);
            if (!is_plain(p->in.insts[i]) || other.base != low.base || other.from != low.from + static_cast<i64>(k * low.size) || !may_move(p, i, last)) return gather(p, lanes, elem);
        }
        if (is_across(p, op_payload(lanes[0]) - 1)) return gather(p, lanes, elem);
        return put_pack(p, PACK_LOAD, lanes, elem);
    }
    const u32 count = p->packs.count, made = put_pack(p, PACK_OP, lanes, elem);
    p->packs.data[made - 1].op = inst.op;
    p->packs.data[made - 1].flags = flags;
    Operand a[MOST_LANES] = {}, b[MOST_LANES] = {};
    for (u32 k = 0; k < p->lanes; k++) {
        const Inst& other = inst_of(p, lanes[k]);
        a[k] = other.a;
        b[k] = other.b;
        if (k && turns(inst.op) && likeness(p, a[0], b[k], k) + likeness(p, b[0], a[k], k) > likeness(p, a[0], a[k], k) + likeness(p, b[0], b[k], k)) {
            a[k] = other.b;
            b[k] = other.a;
        }
    }
    const u32 x = pack_values(p, a, elem, depth + 1);
    const u32 y = inst.op == OP_FNEG ? 0 : pack_values(p, b, elem, depth + 1);
    // (To put together both of what it works on is more than to do that with what it makes.)
    auto apart = [&](u32 pack) { return !pack || (p->packs.data[pack - 1].kind == PACK_GATHER && !may_be_pack(p, p->packs.data[pack - 1])); };
    if (apart(x) && apart(y)) {
        take_back(p, count);
        return gather(p, lanes, elem);
    }
    p->packs.data[made - 1].operands[0] = x;
    p->packs.data[made - 1].operands[1] = y;
    return made;
}

bool is_pack(const Packer* p, u32 pack, const Operand* lanes) { return pack && !memcmp(p->packs.data[pack - 1].lanes, lanes, sizeof p->packs.data[0].lanes); }

// Phis of this block, which are given a pack by each of the blocks before it.
u32 pack_phis(Packer* p, const Operand* lanes, TypeId elem, u32 depth) {
    const Inst& first = inst_of(p, lanes[0]);
    const u32* x = p->in.extra + first.a;
    bool fits = p->phis && first.b != 0, loops = false;
    for (u32 e = 0; e < first.b && fits; e++) {
        for (u32 before = 0; before < e; before++) fits &= x[2 * before + 1] != x[2 * e + 1];
        loops |= p->place[x[2 * e + 1]] != OPT_NONE && p->place[x[2 * e + 1]] >= p->block;
    }
    for (u32 k = 1; k < p->lanes; k++) fits &= inst_of(p, lanes[k]).b == first.b;
    if (!fits || first.b > 8) return gather(p, lanes, elem);
    const u32 made = put_pack(p, PACK_PHI, lanes, elem), edges = p->edges.count;
    p->packs.data[made - 1].first_edge = edges;
    p->packs.data[made - 1].edges = first.b;
    p->edges.push_n(first.b);
    for (u32 e = 0; e < first.b; e++) {
        const u32 from = x[2 * e + 1];
        Operand values[MOST_LANES] = {x[2 * e]};
        for (u32 k = 1; k < p->lanes; k++) {
            const Inst& other = inst_of(p, lanes[k]);
            for (u32 n = 0; n < other.b; n++) {
                if (p->in.extra[other.a + 2 * n + 1] == from) values[k] = p->in.extra[other.a + 2 * n];
            }
        }
        const u32 old = is_value(values[0]) ? p->member[op_payload(values[0]) - 1] : 0;
        u32 given = 0;
        if (is_pack(p, old, values)) {
            given = old;
        } else if (p->place[from] == p->block) {
            given = pack_values(p, values, elem, depth + 1);
        } else {
            bool constant = true, same = true, alike = is_value(values[0]);
            u64 bits = 0;
            for (u32 k = 0; k < p->lanes; k++) {
                constant &= float_value(p->m, values[k], elem, &bits);
                same &= values[k] == values[0];
                alike = alike && is_value(values[k]) && p->block_of[op_payload(values[k]) - 1] == p->block_of[op_payload(values[0]) - 1] && inst_of(p, values[k]).op == inst_of(p, values[0]).op;
            }
            given = put_pack(p, constant ? PACK_NUMBERS : same ? PACK_SAME : PACK_GATHER, values, elem);
            const u32 place = p->place[from];
            // (What a loop starts with is worked out once.)
            const bool entry = loops && place < p->block;
            p->packs.data[given - 1].hoped = !entry && !constant && !same && alike && place < p->block && makes_packs(inst_of(p, values[0]).op);
            p->packs.data[given - 1].free = entry || p->packs.data[given - 1].hoped;
            p->packs.data[given - 1].at_end = 1;
        }
        p->edges.data[edges + e] = Edge{given, from};
    }
    return made;
}

// Calls visit(pack, plus one) for each that `pack` works on.
template <class Visit>
void each_operand(const Packer* p, const Pack& pack, Visit visit) {
    for (u32 operand : pack.operands) {
        if (operand) visit(operand);
    }
    for (u32 e = pack.first_edge; e < pack.first_edge + pack.edges; e++) visit(p->edges.data[e].pack);
}

// ---- counting -------------------------------------------------------------------------------------

// Whether an operation may leave its result where `v` is, as nothing else wants that.
bool used_up(const Packer* p, Operand v) { return here(p, v) && use_count(p, op_payload(v) - 1) == 1; }

// Whether nothing wants `v` after instruction `i` of the block, so that its register may take what `i` makes.
bool ends_at(const Packer* p, Operand v, u32 i) {
    constexpr u32 MOST = 8;  // uses that are looked at
    if (!is_value(v)) return false;
    const u32 of = op_payload(v) - 1;
    if (use_count(p, of) > MOST || p->place[p->block_of[of]] < p->loop[p->block]) return false;
    for (u32 n = p->first_user[of]; n < p->first_user[of + 1]; n++) {
        const u32 user = p->users[n], at = p->place[p->block_of[user]];
        const Inst& inst = p->in.insts[user];
        if (inst.op == OP_PHI) {
            for (u32 k = 0; k < inst.b; k++) {
                const u32* pair = p->in.extra + inst.a + 2 * k;
                if (pair[0] == v && p->place[pair[1]] >= p->block) return false;
            }
        } else if (at > p->block || (at == p->block && user > i)) {
            return false;
        }
    }
    return true;
}

// The instructions a load takes: none when it is part of the one that uses it.
i32 load_size(const Packer* p, u32 i) {
    if (use_count(p, i) != 1) return 1;
    const u32 user = p->users[p->first_user[i]];
    const Inst& inst = p->in.insts[user];
    if (user < p->first || user >= p->end || !is_arithmetic(inst.op) || inst.op == OP_FNEG) return 1;
    const Operand v = op_value(i + 1);
    if (inst.b == v) return used_up(p, inst.a) ? 0 : 1;
    return turns(inst.op) && used_up(p, inst.b) && inst_of(p, inst.b).op != OP_LOAD ? 0 : 1;
}

// The pack that `v` is taken from when it is put beside another number, or into all lanes, plus one, or 0. One shuffle takes
// it from there, so it need not be by itself.
u32 taken_from(const Packer* p, const Pack& user, Operand v) {
    if (user.same || !is_value(v) || (user.kind != PACK_SAME && (user.kind != PACK_GATHER || user.elem != T_DOUBLE))) return 0;
    const u32 pack = p->member[op_payload(v) - 1];
    return pack && (p->packs.data[pack - 1].kind == PACK_OP || p->packs.data[pack - 1].kind == PACK_PHI) ? pack : 0;
}

// Whether all that `pack` is wanted for by itself, lane by lane, is phis of one block, which most likely are a pack too. (In a
// block that has been looked at, those that are no pack stay apart.)
bool goes_to_phis(const Packer* p, const Pack& pack) {
    if (!p->phis) return false;
    for (u32 k = 0; k < p->lanes; k++) {
        const u32 i = op_payload(pack.lanes[k]) - 1, first = op_payload(pack.lanes[0]) - 1;
        for (u32 n = p->first_user[i]; n < p->first_user[i + 1]; n++) {
            const u32 user = p->users[n];
            if (p->member[user]) continue;
            if (p->in.insts[user].op != OP_PHI || p->place[p->block_of[user]] > p->block) return false;
            bool beside = false;
            for (u32 other = p->first_user[first]; other < p->first_user[first + 1] && !beside; other++) {
                beside = p->in.insts[p->users[other]].op == OP_PHI && p->block_of[p->users[other]] == p->block_of[user] && (!k || p->users[other] != user);
            }
            if (!beside) return false;
        }
    }
    return true;
}

// How many more instructions there are with all packs of the block than without. False: one of them cannot be, for `*wrong`, which is
// wanted before the pack is there.
bool count_packs(Packer* p, i32* more, u32* wrong) {
    i32 total = 0;
    const Slice<Pack> packs = {p->packs.data + p->base, p->packs.count - p->base};
    for (Pack& pack : packs) pack.users = 0;
    for (const Pack& pack : packs) {
        each_operand(p, pack, [&](u32 operand) {
            Pack* of = &p->packs.data[operand - 1];
            if (operand > p->base) of->users++;
            if (operand <= p->base || of->kind > PACK_VECTOR) return;
            for (u32 k = 0; k < p->lanes; k++) p->taken[op_payload(of->lanes[k]) - 1]++;
        });
    }
    for (const Pack& pack : packs) {
        for (u32 k = 0; k < p->lanes; k++) {
            if (taken_from(p, pack, pack.lanes[k]) > p->base) p->taken[op_payload(pack.lanes[k]) - 1] += pack.users;
        }
    }
    // What other blocks do not put together any more.
    for (u32 want : p->wants) {
        const Pack& pack = p->packs.data[want];
        const u32 made = p->member[op_payload(pack.lanes[0]) - 1];
        if (made <= p->base || !is_pack(p, made, pack.lanes)) continue;
        total -= static_cast<i32>(p->lanes) - 1;
        for (u32 k = 0; k < p->lanes; k++) p->taken[op_payload(pack.lanes[k]) - 1] += pack.users;
    }
    bool fits = true;
    for (const Pack& pack : packs) {
        if (pack.free) continue;
        switch (pack.kind) {
            case PACK_PHI:
                // (Phis for phis are where the ways through a loop meet: the pack for it saves putting them together.)
                if (goes_to_phis(p, pack)) {
                    total -= static_cast<i32>(p->lanes) - 1;
                    break;
                }
                for (u32 k = 1; k < p->lanes; k++) total += use_count(p, op_payload(pack.lanes[k]) - 1) != p->taken[op_payload(pack.lanes[k]) - 1];
                break;
            case PACK_OP: {
                const bool to_phis = goes_to_phis(p, pack);
                auto last_use = [&](u32 operand) { return operand && p->packs.data[operand - 1].users == 1 && p->packs.data[operand - 1].kind != PACK_NUMBERS; };
                // (One operation between putting together and taking apart is seldom worth it: here it matters what copies there really are.)
                auto put_together = [&](u32 operand) { return !operand || (p->packs.data[operand - 1].kind >= PACK_NUMBERS && !p->packs.data[operand - 1].hoped && !p->packs.data[operand - 1].same && !may_be_pack(p, p->packs.data[operand - 1])); };
                const bool by_itself = !pack.users && put_together(pack.operands[0]) && put_together(pack.operands[1]);
                auto ends = [&](Operand v, u32 i) { return by_itself ? ends_at(p, v, i) : used_up(p, v); };
                total += last_use(pack.operands[0]) || (turns(pack.op) && last_use(pack.operands[1])) ? 1 : 2;
                for (u32 k = 0; k < p->lanes; k++) {
                    const u32 i = op_payload(pack.lanes[k]) - 1;
                    const Inst& inst = p->in.insts[i];
                    total -= ends(inst.a, i) || (turns(inst.op) && ends(inst.b, i)) ? 1 : 2;
                    total += use_count(p, i) != p->taken[i] && k != 0 && !to_phis;
                    for (u32 n = p->first_user[i]; n < p->first_user[i + 1]; n++) {
                        const u32 user = p->users[n];
                        if (user <= i || user >= p->end) continue;
                        const u32 wanted = p->member[user] ? p->packs.data[p->member[user] - 1].at : user;
                        if (wanted > pack.at) continue;
                        fits = false;
                        *wrong = i;
                    }
                }
                break;
            }
            case PACK_LOAD:
                total++;
                for (u32 k = 0; k < p->lanes; k++) {
                    const u32 i = op_payload(pack.lanes[k]) - 1;
                    if (use_count(p, i) == p->taken[i]) total -= load_size(p, i);
                }
                break;
            case PACK_STORE: total -= static_cast<i32>(p->lanes) - 1; break;
            case PACK_VECTOR:
                for (u32 k = 1; k < p->lanes; k++) {
                    const u32 i = op_payload(pack.lanes[k]) - 1;
                    if (use_count(p, i) == p->taken[i]) total--;
                }
                break;
            case PACK_NUMBERS: break;
            case PACK_SAME:
                total++;
                if (here(p, pack.lanes[0]) && inst_of(p, pack.lanes[0]).op == OP_LOAD && use_count(p, op_payload(pack.lanes[0]) - 1) == pack.users * p->lanes) total--;
                break;
            default:
                for (u32 k = 0; k < p->lanes; k++) {
                    if (used_up(p, pack.lanes[k]) && inst_of(p, pack.lanes[k]).op == OP_LOAD) total += 1 - load_size(p, op_payload(pack.lanes[k]) - 1);
                    else total += k != 0;
                }
                break;
        }
    }
    for (const Pack& pack : packs) {
        if (pack.kind > PACK_VECTOR) continue;
        for (u32 k = 0; k < p->lanes; k++) p->taken[op_payload(pack.lanes[k]) - 1] = 0;
    }
    *more = total;
    return fits;
}

// Adds the packs of a start to those there are. False: there are none.
bool try_start(Packer* p, const Start& start, i32* more) {
    const u32 count = p->packs.count;
    const Inst& first = p->in.insts[start.lanes[0]];
    const TypeId elem = first.type;
    bool made = false;
    // (What is wanted too early is left alone, and then there may be another way.)
    for (u32 round = 0; round < 4 && !made; round++) {
        Operand lanes[MOST_LANES] = {}, values[MOST_LANES] = {};
        bool free = p->packs.count - p->base < MOST_PACKS - 16;
        u32 last = 0;
        for (u32 k = 0; k < p->lanes; k++) {
            lanes[k] = op_value(start.lanes[k] + 1);
            if (first.op == OP_STORE) values[k] = p->in.insts[start.lanes[k]].a;
            free &= !p->member[start.lanes[k]];
            last = max_of(last, start.lanes[k]);
        }
        if (!free) break;
        if (first.op == OP_STORE) {
            for (u32 k = 0; k < p->lanes && free; k++) free = may_move(p, start.lanes[k], last);
            if (!free) break;
            const u32 store = put_pack(p, PACK_STORE, lanes, elem);
            const u32 value = pack_values(p, values, elem, 0);
            p->packs.data[store - 1].operands[0] = value;
            const Pack& of = p->packs.data[value - 1];
            // (What is only loaded to be stored is for opt_join, but what was loaded for something else is there already.)
            made = of.kind == PACK_OP || of.kind == PACK_PHI || (of.kind == PACK_LOAD && value <= count) || (of.kind == PACK_GATHER && may_be_pack(p, of));
        } else {
            const u8 kind = p->packs.data[pack_values(p, lanes, elem, 0) - 1].kind;
            made = kind == PACK_OP || kind == PACK_LOAD || kind == PACK_PHI;
        }
        u32 wrong = 0;
        if (made && count_packs(p, more, &wrong)) break;
        take_back(p, count);
        if (!made) break;
        made = false;
        p->alone[wrong] = 1;
        p->tried.push(wrong);
    }
    for (u32 i : p->tried) p->alone[i] = 0;
    p->tried.clear();
    return made;
}

// The packs of one block that are worth it.
void find_packs(Packer* p, const Array<Start>& starts) {
    p->pending.clear();
    u32 kept = p->packs.count;  // packs that are certain
    i32 more = 0, now = 0;  // with those, and with the pending ones
    for (const Start& start : starts) {
        i32 with = 0;
        const u32 count = p->packs.count;
        if (!try_start(p, start, &with)) continue;
        // (Stores of what another block makes cost the same as one, and the block has a reason to make a pack then.)
        const Pack& last = p->packs.data[p->packs.count - 1];
        if (with == more && !p->pending.count && p->packs.count == count + 2 && last.kind == PACK_GATHER && opt_may(p->o, OPT_PACK)) {
            kept = p->packs.count;
            continue;
        }
        if (with >= more && with - more <= MAY_COST) {
            p->pending.push(start);
            now = with;
            continue;
        }
        if (with < more && p->pending.count) {
            // (Those that wait only come with it when it is better for them.)
            i32 single = 0;
            take_back(p, kept);
            if (!try_start(p, start, &single) || single > with) {
                take_back(p, kept);
                for (const Start& before : p->pending) try_start(p, before, &single);
                try_start(p, start, &single);
            }
            with = single;
        }
        if (with < more && opt_may(p->o, OPT_PACK)) {
            kept = p->packs.count;
            more = now = with;
            p->pending.clear();
            continue;
        }
        if (with < more) break;
        take_back(p, count);
        if (!p->pending.count || with - now > MAY_COST) continue;
        // This one instead of those that wait.
        take_back(p, kept);
        p->pending.clear();
        now = more;
        if (try_start(p, start, &with) && with - more <= MAY_COST) {
            p->pending.push(start);
            now = with;
        } else {
            take_back(p, kept);
        }
    }
    take_back(p, kept);
}

// What this block works out for phis next to each other of a block it goes to, as the sums that a loop makes.
void find_given(Packer* p, TypeId elem, Array<Start>* starts) {
    Opt* o = p->o;
    const u32 here_block = p->order.data[p->block];
    o->block_slots.clear();
    inst_successor_slots(const_cast<u32*>(p->in.extra), const_cast<Inst*>(&block_end(p->in, here_block)), &o->block_slots);
    for (const u32* to : o->block_slots) {
        const Block& next = p->in.blocks[*to];
        Start start = {};
        u32 count = 0;
        for (u32 i = next.first_inst; p->in.insts[i].op == OP_PHI; i++) {
            const Inst& phi = p->in.insts[i];
            if (phi.type != elem) continue;
            Operand given = 0;
            for (u32 e = 0; e < phi.b; e++) {
                if (p->in.extra[phi.a + 2 * e + 1] == here_block) given = p->in.extra[phi.a + 2 * e];
            }
            if (!here(p, given) || !makes_packs(inst_of(p, given).op) || inst_of(p, given).op == OP_LOAD) {
                count = 0;
                continue;
            }
            if (count && p->in.insts[start.lanes[0]].op != inst_of(p, given).op) count = 0;
            if (count == p->lanes) {  // (the last of them are the first of the next try)
                for (u32 k = 1; k < p->lanes; k++) start.lanes[k - 1] = start.lanes[k];
                count--;
            }
            start.lanes[count++] = op_payload(given) - 1;
            if (count == p->lanes) starts->push(start);
        }
    }
}

// Where packs of `elem` may start in the block. Returns how many of them are not stores: those come first.
u32 find_starts(Packer* p, TypeId elem, Array<Start>* starts) {
    starts->clear();
    p->stores.clear();
    for (u32 i = max_of(p->first, p->in.arg_count); i < p->end; i++) {
        const Inst& inst = p->in.insts[i];
        if (inst.type != elem) continue;
        if (inst.op == OP_STORE && is_plain(inst) && !inst.sub && p->stores.count < MOST_STORES) {
            StoreAt s = {};
            s.to = place(p, inst.b, elem);
            s.store = i;
            u32 at = p->stores.count;
            p->stores.push(s);
            auto before = [](const StoreAt& a, const StoreAt& b) { return a.to.base != b.to.base ? a.to.base < b.to.base : a.to.from < b.to.from; };
            for (; at && before(s, p->stores.data[at - 1]); at--) p->stores.data[at] = p->stores.data[at - 1];
            p->stores.data[at] = s;
        }
        if (p->lanes != 2 || (inst.op != OP_FADD && inst.op != OP_FSUB) || inst.a == inst.b || !here(p, inst.a) || !here(p, inst.b)) continue;
        if (inst_of(p, inst.a).op != OP_FMUL || inst_of(p, inst.b).op != OP_FMUL) continue;
        Start start = {};
        start.lanes[0] = op_payload(inst.a) - 1;
        start.lanes[1] = op_payload(inst.b) - 1;
        starts->push(start);
    }
    for (u32 want : p->wants) {
        const Pack& pack = p->packs.data[want];
        if (pack.elem != elem || !here(p, pack.lanes[0])) continue;
        Start start = {};
        for (u32 k = 0; k < p->lanes; k++) start.lanes[k] = op_payload(pack.lanes[k]) - 1;
        starts->push(start);
    }
    const u32 products = starts->count;
    for (u32 n = 0; n + p->lanes <= p->stores.count; n++) {
        Start start = {};
        u32 low_store = p->end, high_store = 0;
        u32 k = 0;
        for (; k < p->lanes; k++) {
            const StoreAt &low = p->stores.data[n], &s = p->stores.data[n + k];
            if (s.to.base != low.to.base || s.to.from != low.to.from + static_cast<i64>(k * low.to.size)) break;
            start.lanes[k] = s.store;
            low_store = min_of(low_store, s.store);
            high_store = max_of(high_store, s.store);
        }
        if (k < p->lanes) continue;
        // (Members of one thing are most likely stored one right after the other: these first.)
        start.span = high_store - low_store;
        u32 at = starts->count;
        starts->push(start);
        for (; at > products && start.span < starts->data[at - 1].span; at--) starts->data[at] = starts->data[at - 1];
        starts->data[at] = start;
    }
    if (p->phis) find_given(p, elem, starts);
    return products;
}

// Phis that were packed in the hope that what they are given is a pack as well, but is not, are phis again.
void drop_phis(Packer* p) {
    for (bool changed = true; changed;) {
        changed = false;
        for (u32 n = 0; n < p->packs.count; n++) {
            Pack* pack = &p->packs.data[n];
            if (pack->kind != PACK_PHI) continue;
            bool holds = true;
            for (u32 e = pack->first_edge; e < pack->first_edge + pack->edges && holds; e++) {
                const Pack& given = p->packs.data[p->edges.data[e].pack - 1];
                holds = !given.hoped || is_pack(p, p->member[op_payload(given.lanes[0]) - 1], given.lanes);
            }
            if (holds) continue;
            changed = true;
            pack->kind = PACK_GATHER;
            for (u32 e = pack->first_edge; e < pack->first_edge + pack->edges; e++) p->edges.data[e].block = OPT_NONE;
            pack->edges = 0;
            for (u32 k = 0; k < lanes_of(pack->elem); k++) p->member[op_payload(pack->lanes[k]) - 1] = 0;
        }
    }
    // (What a phi is given is put together at the end of the block that it comes from.)
    for (Edge& e : p->edges) {
        const Pack pack = p->packs.data[e.pack - 1];
        if (e.block == OPT_NONE || pack.kind != PACK_GATHER || pack.at_end || p->block_of[op_payload(pack.lanes[0]) - 1] == e.block) continue;
        Pack own = {};
        own.kind = PACK_GATHER;
        own.elem = pack.elem;
        own.at_end = 1;
        memcpy(own.lanes, pack.lanes, sizeof own.lanes);
        p->packs.push(own);
        e.pack = p->packs.count;
    }
}

// ---- writing --------------------------------------------------------------------------------------

u32 write_shuffle(Packer* p, TypeId vector, u32 of, u32 loc) {
    const u32 x = p->out->extra.count;
    u32* words = p->out->extra.push_n(3 + p->lanes);
    memset(words, 0, (3 + p->lanes) * sizeof(u32));
    words[1] = op_const(C_UNDEF);
    words[2] = vector;
    p->fixes.push(Fix{x | WORD_EXTRA, 0, of, 0});
    return body_put(p->out, make_inst(OP_SHUFFLEVECTOR, vector, x, 0), loc);
}

u32 write_insert(Packer* p, TypeId vector, u32 into, Operand value, u32 lane, u32 loc) {
    const u32 x = p->out->extra.count;
    u32* words = p->out->extra.push_n(4);
    words[0] = op_const(C_UNDEF);
    words[1] = value;  // (as in the old body: it is seen to with all others)
    words[2] = op_imm(lane);
    words[3] = T_I64;
    if (into) p->fixes.push(Fix{x | WORD_EXTRA, 0, into, 0});
    return body_put(p->out, make_inst(OP_INSERTELEMENT, vector, x, 0), loc);
}

Operand constant_of(Packer* p, const Pack& pack) {
    const u32 lanes = lanes_of(pack.elem), size = 16 / lanes;
    u8 bytes[16] = {};
    for (u32 k = 0; k < lanes; k++) {
        u64 bits = 0;
        float_value(p->m, pack.lanes[k], pack.elem, &bits);
        memcpy(bytes + k * size, &bits, size);
    }
    return number_of_bytes(p->m, type_vector(p->m, pack.elem, lanes), bytes);
}

// The operand at `word` is a pack. (What it is is written there when all other operands are seen to.)
void use_pack(Packer* p, u32 pack, u32 word) {
    const Pack& of = p->packs.data[pack - 1];
    Fix fix = {};
    fix.word = word;
    if (of.kind == PACK_VECTOR) {
        *word_at(p->out, word) = inst_of(p, of.lanes[0]).a;  // (the value as it was)
        return;
    }
    if (of.kind == PACK_NUMBERS) fix.constant = constant_of(p, of);
    else fix.pack = of.same ? of.same : pack;
    p->fixes.push(fix);
}

// Numbers put beside each other, of which some are lanes of packs.
u32 shuffle_lanes(Packer* p, const Pack& pack, TypeId vector, u32 loc) {
    const u32 lanes = lanes_of(pack.elem), sources = pack.kind == PACK_SAME ? 1 : 2;
    u32 from[2] = {}, alone[2] = {}, lane[2] = {};  // packs, or numbers in a vector of their own
    for (u32 s = 0; s < sources; s++) {
        from[s] = taken_from(p, pack, pack.lanes[s]);
        if (!from[s]) alone[s] = write_insert(p, vector, 0, pack.lanes[s], 0, loc) + 1;
        while (from[s] && p->packs.data[from[s] - 1].lanes[lane[s]] != pack.lanes[s]) lane[s]++;
    }
    const u32 x = p->out->extra.count;
    u32* words = p->out->extra.push_n(3 + lanes);
    words[0] = words[1] = op_const(C_UNDEF);
    words[2] = vector;
    for (u32 k = 0; k < lanes; k++) words[3 + k] = sources == 1 ? lane[0] : lane[k] + k * lanes;
    for (u32 s = 0; s < sources; s++) p->fixes.push(Fix{(x + s) | WORD_EXTRA, from[s], alone[s], 0});
    return body_put(p->out, make_inst(OP_SHUFFLEVECTOR, vector, x, 0), loc);
}

// A pack that has no place of its own is written before the first that uses it.
void write_pack(Packer* p, u32 n, u32 loc) {
    Pack* pack = &p->packs.data[n - 1];
    if (pack->written || pack->same || pack->kind == PACK_NUMBERS || pack->kind == PACK_VECTOR) return;
    for (u32 operand : pack->operands) {
        if (operand) write_pack(p, operand, loc);
    }
    const u32 lanes = lanes_of(pack->elem);
    const TypeId vector = type_vector(p->m, pack->elem, lanes);
    p->lanes = lanes;
    u32 at = 0;
    switch (pack->kind) {
        case PACK_OP: {
            Inst inst = make_inst(pack->op, vector, 0, 0);
            inst.flags = pack->flags;
            at = body_put(p->out, inst, loc);
            use_pack(p, pack->operands[0], at * 4 + 2);
            if (pack->operands[1]) use_pack(p, pack->operands[1], at * 4 + 3);
            break;
        }
        case PACK_LOAD: case PACK_STORE: {
            const Inst& low = inst_of(p, pack->lanes[0]);
            Inst inst = low;
            inst.type = vector;
            inst.flags = static_cast<u16>(align_of(p->m, low));
            if (pack->kind == PACK_STORE) inst.a = 0;
            at = body_put(p->out, inst, loc);
            if (pack->kind == PACK_STORE) use_pack(p, pack->operands[0], at * 4 + 2);
            break;
        }
        case PACK_PHI: {
            const u32 x = p->out->extra.count;
            u32* words = p->out->extra.push_n(2 * pack->edges);
            memset(words, 0, 2 * pack->edges * sizeof(u32));
            for (u32 e = 0; e < pack->edges; e++) words[2 * e + 1] = p->edges.data[pack->first_edge + e].block;
            at = body_put(p->out, make_inst(OP_PHI, vector, x, pack->edges), loc);
            for (u32 e = 0; e < pack->edges; e++) use_pack(p, p->edges.data[pack->first_edge + e].pack, (x + 2 * e) | WORD_EXTRA);
            break;
        }
        case PACK_SAME: case PACK_GATHER:
            if (taken_from(p, *pack, pack->lanes[0]) || taken_from(p, *pack, pack->lanes[1])) {
                at = shuffle_lanes(p, *pack, vector, loc);
                break;
            }
            if (pack->kind == PACK_SAME) {
                at = write_insert(p, vector, 0, pack->lanes[0], 0, loc);
                at = write_shuffle(p, vector, at + 1, loc);
                break;
            }
            [[fallthrough]];
        default:
            for (u32 k = 0; k < lanes; k++) at = write_insert(p, vector, k ? at + 1 : 0, pack->lanes[k], k, loc);
            break;
    }
    pack->written = at + 1;
}

// The lanes of a pack that something wants by themselves.
void write_lanes(Packer* p, const Pack& pack, u32 loc) {
    const u32 lanes = lanes_of(pack.elem);
    for (u32 k = 0; k < lanes; k++) {
        const u32 lane = op_payload(pack.lanes[k]) - 1;
        if (p->taken[lane] == use_count(p, lane)) continue;
        const u32 x = p->out->extra.count;
        u32* words = p->out->extra.push_n(3);
        words[0] = type_vector(p->m, pack.elem, lanes);
        words[1] = op_imm(k);
        words[2] = T_I64;
        const u32 at = body_put(p->out, make_inst(OP_EXTRACTELEMENT, pack.elem, 0, x), loc);
        p->fixes.push(Fix{at * 4 + 2, 0, pack.written, 0});
        p->map[lane] = op_value(at + 1);
    }
}

void write_block(Packer* p, u32 b, const Slice<Edge>& ends) {
    const Block& block = p->in.blocks[b];
    const u32 first = block.first_inst, end = block.first_inst + block.inst_count;
    u32 phis = first;  // the first that is none
    while (phis < end && p->in.insts[phis].op == OP_PHI) phis++;
    body_open(p->out);
    for (u32 i = first; i < end; i++) {
        const u32 loc = p->in.locs ? p->in.locs[i] : 0;
        if (i == phis) {
            for (u32 phi = first; phi < phis; phi++) {
                const u32 n = p->member[phi];
                if (n && p->packs.data[n - 1].at == phi) write_lanes(p, p->packs.data[n - 1], loc);
            }
        }
        if (i == end - 1) {
            for (const Edge& e : ends) {
                if (e.block == b && p->packs.data[e.pack - 1].kind > PACK_STORE) write_pack(p, e.pack, loc);
            }
        }
        const Inst& inst = p->in.insts[i];
        const u32 n = p->member[i];
        // (A load of which one lane is wanted by itself stays for that.)
        if (!n || (inst.op == OP_LOAD && p->taken[i] != use_count(p, i))) p->map[i] = op_value(body_copy(p->o, p->out, p->in, i, loc) + 1);
        if (!n || p->packs.data[n - 1].at != i) continue;
        write_pack(p, n, loc);
        if (p->packs.data[n - 1].kind == PACK_OP) write_lanes(p, p->packs.data[n - 1], loc);
    }
    body_close(p->out);
}

// What put numbers into vectors before has lanes of the new ones now, which may be all of one in their order: that one then.
void fold_vectors(Packer* p) {
    Opt* o = p->o;
    Body* out = p->out;
    Operand* instead = push_array_zero<Operand>(o->scratch, out->insts.count);
    auto resolve = [&](Inst* inst) {
        o->slots.clear();
        inst_operand_slots(p->m, out->extra.data, inst, &o->slots);
        for (Operand* slot : o->slots) {
            while (is_value(*slot) && instead[op_payload(*slot) - 1]) *slot = instead[op_payload(*slot) - 1];
        }
    };
    bool any = false;
    for (u32 i = p->in.arg_count; i < out->insts.count; i++) {
        Inst inst = out->insts.data[i];
        if (inst.op != OP_INSERTELEMENT && inst.op != OP_EXTRACTELEMENT && inst.op != OP_SHUFFLEVECTOR) continue;
        if (any) resolve(&inst);
        instead[i] = fold_inst(o, out, &inst);
        any |= instead[i] != 0;
        out->insts.data[i] = inst;
    }
    for (u32 i = p->in.arg_count; any && i < out->insts.count; i++) resolve(&out->insts.data[i]);
}

}  // namespace

bool opt_pack(Opt* o, const View& in, Body* out) {
    Module* m = o->m;
    if (!opt_on(o, OPT_PACK)) return false;
    // Two stores of what was worked out, or two products: most functions have none.
    bool worth = false;
    u32 work = 0, ends = 0;
    for (u32 b = 0; b < in.block_count && !worth; b++) {
        const Block& block = in.blocks[b];
        for (u32 i = max_of(block.first_inst, in.arg_count); i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = in.insts[i];
            if (inst.type != T_FLOAT && inst.type != T_DOUBLE) continue;
            work += is_arithmetic(inst.op);
            ends += inst.op == OP_STORE || inst.op == OP_FMUL;
        }
        worth = work >= 2 && ends >= 2;
    }
    if (!worth) return false;

    Packer packer = {};
    Packer* p = &packer;
    p->o = o;
    p->m = m;
    p->in = in;
    p->packs.init(o->scratch, 64);
    p->tried.init(o->scratch, 8);
    p->stores.init(o->scratch, 32);
    p->pending.init(o->scratch, 8);
    p->fixes.init(o->scratch, 64);
    p->member = push_array_zero<u32>(o->scratch, in.inst_count);
    p->taken = push_array_zero<u32>(o->scratch, in.inst_count);
    p->alone = push_array_zero<u8>(o->scratch, in.inst_count);
    p->first_user = push_array_zero<u32>(o->scratch, u64{in.inst_count} + 2);
    p->out = out;
    auto each_use = [&](auto visit) {
        for (u32 i = in.arg_count; i < in.inst_count; i++) {
            o->slots.clear();
            Inst inst = in.insts[i];
            inst_operand_slots(m, const_cast<u32*>(in.extra), &inst, &o->slots);
            for (const Operand* slot : o->slots) {
                if (is_value(*slot)) visit(op_payload(*slot) - 1, i);
            }
        }
    };
    each_use([&](u32 value, u32) { p->first_user[value + 2]++; });
    for (u32 i = 2; i < in.inst_count + 2; i++) p->first_user[i] += p->first_user[i - 1];
    p->users = push_array<u32>(o->scratch, u64{p->first_user[in.inst_count + 1]} + 1);
    each_use([&](u32 value, u32 user) { p->users[p->first_user[value + 1]++] = user; });

    p->edges.init(o->scratch, 16);
    p->wants.init(o->scratch, 16);
    p->order.init(o->scratch, in.block_count);
    order_blocks(o, in, &p->order);
    p->place = push_array<u32>(o->scratch, in.block_count);
    p->block_of = push_array_zero<u32>(o->scratch, in.inst_count);
    for (u32 b = 0; b < in.block_count; b++) p->place[b] = OPT_NONE;
    for (u32 k = 0; k < p->order.count; k++) p->place[p->order.data[k]] = k;
    for (u32 b = 0; b < in.block_count; b++) {
        for (u32 i = in.blocks[b].first_inst; i < in.blocks[b].first_inst + in.blocks[b].inst_count; i++) p->block_of[i] = b;
    }
    p->loop = push_array_zero<u32>(o->scratch, p->order.count);
    u32* last = push_array_zero<u32>(o->scratch, p->order.count);  // by place: that of the last block that goes back to it
    for (u32 k = 0; k < p->order.count; k++) {
        const Block& block = in.blocks[p->order.data[k]];
        o->block_slots.clear();
        inst_successor_slots(const_cast<u32*>(in.extra), const_cast<Inst*>(&in.insts[block.first_inst + block.inst_count - 1]), &o->block_slots);
        for (const u32* to : o->block_slots) {
            if (p->place[*to] <= k) last[p->place[*to]] = k;
        }
    }
    for (u32 k = 1; k < p->order.count; k++) {
        for (u32 in_it = k; in_it <= last[k]; in_it++) p->loop[in_it] = k;
    }
    // (What handles exceptions has blocks that nothing can be put at the end of.)
    p->phis = !m->functions.data[o->function].personality && p->order.count > 1;
    Array<Start> starts = {};
    starts.init(o->scratch, 32);
    Array<Start> stores_first = {};
    stores_first.init(o->scratch, 32);
    for (u32 k = p->order.count; k-- > 0;) {
        const Block& block = in.blocks[p->order.data[k]];
        p->block = k;
        p->first = block.first_inst;
        p->end = block.first_inst + block.inst_count;
        p->base = p->packs.count;
        // (A block with both, doubles and floats, has the first of them done.)
        for (p->lanes = 2; p->lanes <= MOST_LANES && p->packs.count == p->base; p->lanes += 2) {
            const u32 products = find_starts(p, p->lanes == 2 ? T_DOUBLE : T_FLOAT, &starts);
            if (!starts.count) continue;
            find_packs(p, starts);
            // (The products of a sum may be lanes as well of what is stored next to each other: both ways are tried then.)
            if (products && products < starts.count && p->packs.count != p->base) {
                i32 one = 0, other = 0;
                u32 no = 0;
                count_packs(p, &one, &no);
                take_back(p, p->base);
                stores_first.clear();
                stores_first.append(starts.data + products, starts.count - products);
                stores_first.append(starts.data, products);
                find_packs(p, stores_first);
                if (p->packs.count != p->base) count_packs(p, &other, &no);
                if (other >= one) {
                    take_back(p, p->base);
                    find_packs(p, starts);
                }
            }
            if (p->packs.count == p->base) continue;
            i32 more = 0;
            u32 wrong = 0;
            count_packs(p, &more, &wrong);  // (for how often each is used)
        }
        // What this block puts together of what one other makes. Those that this one made are what they are.
        u32 kept = 0;
        for (u32 want : p->wants) {
            const Pack& pack = p->packs.data[want];
            if (p->block_of[op_payload(pack.lanes[0]) - 1] != p->order.data[k]) p->wants.data[kept++] = want;
        }
        p->wants.truncate(kept);
        for (u32 n = p->base; n < p->packs.count && p->wants.count < MOST_WANTS; n++) {
            const Pack& pack = p->packs.data[n];
            if (pack.kind != PACK_GATHER) continue;
            bool one = true;
            for (u32 lane = 0; lane < lanes_of(pack.elem) && one; lane++) {
                const Operand v = pack.lanes[lane];
                one = is_value(v) && op_payload(v) - 1 >= in.arg_count && p->block_of[op_payload(v) - 1] == p->block_of[op_payload(pack.lanes[0]) - 1];
            }
            if (one && p->place[p->block_of[op_payload(pack.lanes[0]) - 1]] < k) p->wants.push(n);
        }
    }
    drop_phis(p);
    bool any = false;
    for (const Pack& pack : p->packs) any |= pack.kind <= PACK_STORE;
    if (!any) return false;

    for (Pack& pack : p->packs) {
        if (pack.kind != PACK_GATHER || !is_value(pack.lanes[0])) continue;
        const u32 made = p->member[op_payload(pack.lanes[0]) - 1];
        if (is_pack(p, made, pack.lanes)) pack.same = made;
    }
    for (const Pack& pack : p->packs) {
        each_operand(p, pack, [&](u32 operand) {
            const Pack* of = &p->packs.data[operand - 1];
            if (of->same) of = &p->packs.data[of->same - 1];
            if (of->kind > PACK_VECTOR) return;
            for (u32 k = 0; k < lanes_of(of->elem); k++) p->taken[op_payload(of->lanes[k]) - 1]++;
        });
    }
    for (Pack& pack : p->packs) pack.users = 0;
    for (const Pack& pack : p->packs) each_operand(p, pack, [&](u32 operand) { p->packs.data[operand - 1].users++; });
    for (const Pack& pack : p->packs) {
        for (u32 k = 0; k < lanes_of(pack.elem); k++) {
            if (taken_from(p, pack, pack.lanes[k])) p->taken[op_payload(pack.lanes[k]) - 1] += pack.users;
        }
    }
    p->map = push_array_zero<Operand>(o->scratch, in.inst_count);
    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) {
        body_put(out, in.insts[i], 0);
        p->map[i] = op_value(i + 1);
    }
    for (u32 b = 0; b < in.block_count; b++) write_block(p, b, Slice<Edge>{p->edges.data, p->edges.count});
    for (u32 i = in.arg_count; i < out->insts.count; i++) {
        o->slots.clear();
        inst_operand_slots(m, out->extra.data, &out->insts.data[i], &o->slots);
        for (Operand* slot : o->slots) {
            if (is_value(*slot)) *slot = p->map[op_payload(*slot) - 1];
        }
    }
    for (const Fix& fix : p->fixes) *word_at(out, fix.word) = fix.pack ? op_value(p->packs.data[fix.pack - 1].written) : fix.made ? op_value(fix.made) : fix.constant;
    fold_vectors(p);
    // (A debugger is not told of what is a lane now: its number comes later than it did.)
    for (u32 i = in.arg_count; i < in.inst_count; i++) {
        if (p->member[i] && in.insts[i].op != OP_LOAD) p->map[i] = 0;
    }
    carry_over(o, in, out, p->map, nullptr);
    return true;
}

}  // namespace uc::be
