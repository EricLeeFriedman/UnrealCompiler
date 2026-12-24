// The same work on numbers next to each other, done on all of them at once: docs/backend/optimizer.md, "Numbers packed".
//
// It starts where two doubles or four floats are stored next to each other, or where two products of doubles are added, and
// goes from there to what these are made of, as long as that is the same operation for each. What it finds in a block is a
// set of packs, of which each stands for as many instructions. They are counted both ways, and written only when that is less.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

constexpr u32 MOST_LANES = 4;
constexpr u32 MOST_PACKS = 256;  // in a block: all are looked at for each start
constexpr u32 MOST_STORES = 256;
constexpr u32 FAR = 256;         // instructions that something is moved over
constexpr u32 DEEP = 12;
constexpr i32 MAY_COST = 2;      // what a start may cost that another may pay for: "x * (x | y)" pays for the loads of the sum

enum PackKind : u8 {
    PACK_OP,      // an operation for each lane
    PACK_LOAD,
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
    u32 at;           // where it is written: at the last of its instructions
    u32 users;
    u32 written;      // its instruction in the new body, plus one
};
UC_ASSERT_PLAIN_DATA(Pack);

struct Start { u32 lanes[MOST_LANES], span; };  // stores, or the two products of a sum
UC_ASSERT_PLAIN_DATA(Start);
struct StoreAt { Place to; u32 store; };
struct Fix { u32 word; u32 pack; Operand constant; };
UC_ASSERT_PLAIN_DATA(Fix);

struct Packer {
    Opt* o;
    Module* m;
    View in;
    u32 lanes;               // of the packs being made
    u32 first, end;          // of the block
    Array<Pack> packs;       // of the block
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
bool turns(u8 op) { return op == OP_FADD || op == OP_FMUL; }
bool here(const Packer* p, Operand v) { return is_value(v) && op_payload(v) - 1 >= p->first && op_payload(v) - 1 >= p->in.arg_count && op_payload(v) - 1 < p->end; }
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
    for (u32 n = 0; n < p->packs.count; n++) {
        const Pack& pack = p->packs.data[n];
        if (pack.kind == kind && pack.elem == elem && !memcmp(pack.lanes, lanes, sizeof pack.lanes)) return n + 1;
    }
    return 0;
}

u32 put_pack(Packer* p, PackKind kind, const Operand* lanes, TypeId elem) {
    Pack pack = {};
    pack.kind = kind;
    pack.elem = elem;
    memcpy(pack.lanes, lanes, sizeof pack.lanes);
    if (kind == PACK_OP || kind == PACK_LOAD || kind == PACK_STORE) {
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
        if (pack.kind > PACK_STORE) continue;
        for (u32 k = 0; k < p->lanes; k++) p->member[op_payload(pack.lanes[k]) - 1] = 0;
    }
    p->packs.truncate(count);
}

u32 gather(Packer* p, const Operand* lanes, TypeId elem) {
    const u32 old = find_pack(p, PACK_GATHER, lanes, elem);
    return old ? old : put_pack(p, PACK_GATHER, lanes, elem);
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
    if (!inside || depth == DEEP || p->packs.count >= MOST_PACKS - 8) return gather(p, lanes, elem);
    const Inst& inst = inst_of(p, lanes[0]);
    if (inst.op != OP_LOAD && !is_arithmetic(inst.op)) return gather(p, lanes, elem);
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
    if (inst.op == OP_LOAD) {
        const Place low = place(p, inst.a, elem);
        for (u32 k = 0; k < p->lanes; k++) {
            const u32 i = op_payload(lanes[k]) - 1;
            const Place other = place(p, p->in.insts[i].a, elem);
            if (!is_plain(p->in.insts[i]) || other.base != low.base || other.from != low.from + static_cast<i64>(k * low.size) || !may_move(p, i, last)) return gather(p, lanes, elem);
        }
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
    auto apart = [&](u32 pack) { return !pack || p->packs.data[pack - 1].kind == PACK_GATHER; };
    if (apart(x) && apart(y)) {
        take_back(p, count);
        return gather(p, lanes, elem);
    }
    p->packs.data[made - 1].operands[0] = x;
    p->packs.data[made - 1].operands[1] = y;
    return made;
}

// ---- counting -------------------------------------------------------------------------------------

// Whether an operation may leave its result where `v` is, as nothing else wants that.
bool used_up(const Packer* p, Operand v) { return here(p, v) && use_count(p, op_payload(v) - 1) == 1; }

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

// How many more instructions there are with all packs than without. False: one of them cannot be, for `*wrong`, which is
// wanted before the pack is there.
bool count_packs(Packer* p, i32* more, u32* wrong) {
    i32 total = 0;
    for (Pack& pack : p->packs) pack.users = 0;
    for (const Pack& pack : p->packs) {
        for (u32 operand : pack.operands) {
            if (!operand) continue;
            Pack* of = &p->packs.data[operand - 1];
            of->users++;
            if (of->kind > PACK_VECTOR) continue;
            for (u32 k = 0; k < p->lanes; k++) p->taken[op_payload(of->lanes[k]) - 1]++;
        }
    }
    bool fits = true;
    for (const Pack& pack : p->packs) {
        switch (pack.kind) {
            case PACK_OP: {
                auto last_use = [&](u32 operand) { return operand && p->packs.data[operand - 1].users == 1 && p->packs.data[operand - 1].kind != PACK_NUMBERS; };
                total += last_use(pack.operands[0]) || (turns(pack.op) && last_use(pack.operands[1])) ? 1 : 2;
                for (u32 k = 0; k < p->lanes; k++) {
                    const u32 i = op_payload(pack.lanes[k]) - 1;
                    const Inst& inst = p->in.insts[i];
                    total -= used_up(p, inst.a) || (turns(inst.op) && used_up(p, inst.b)) ? 1 : 2;
                    if (use_count(p, i) == p->taken[i]) continue;
                    total += k != 0;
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
    for (const Pack& pack : p->packs) {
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
        bool free = p->packs.count < MOST_PACKS - 16;
        u32 last = 0;
        for (u32 k = 0; k < p->lanes; k++) {
            lanes[k] = op_value(start.lanes[k] + 1);
            values[k] = p->in.insts[start.lanes[k]].a;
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
            made = p->packs.data[value - 1].kind == PACK_OP;
        } else {
            made = p->packs.data[pack_values(p, lanes, elem, 0) - 1].kind == PACK_OP;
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
    p->packs.clear();
    p->pending.clear();
    u32 kept = 0;        // packs that are certain
    i32 more = 0, now = 0;  // with those, and with the pending ones
    for (const Start& start : starts) {
        i32 with = 0;
        const u32 count = p->packs.count;
        if (!try_start(p, start, &with)) continue;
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

// Where packs of `elem` may start in the block.
void find_starts(Packer* p, TypeId elem, Array<Start>* starts) {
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
}

// ---- writing --------------------------------------------------------------------------------------

u32 write_shuffle(Packer* p, TypeId vector, u32 of, u32 loc) {
    const u32 x = p->out->extra.count;
    u32* words = p->out->extra.push_n(3 + p->lanes);
    memset(words, 0, (3 + p->lanes) * sizeof(u32));
    words[1] = op_const(C_UNDEF);
    words[2] = vector;
    p->fixes.push(Fix{x | WORD_EXTRA, of, 0});
    return body_put(p->out, make_inst(OP_SHUFFLEVECTOR, vector, x, 0), loc);
}

u32 write_insert(Packer* p, TypeId vector, u32 into, Operand value, u32 lane, u32 loc) {
    const u32 x = p->out->extra.count;
    u32* words = p->out->extra.push_n(4);
    words[0] = op_const(C_UNDEF);
    words[1] = value;  // (as in the old body: it is seen to with all others)
    words[2] = op_imm(lane);
    words[3] = T_I64;
    if (into) p->fixes.push(Fix{x | WORD_EXTRA, into, 0});
    return body_put(p->out, make_inst(OP_INSERTELEMENT, vector, x, 0), loc);
}

// A pack that has no place of its own is written before the first that uses it.
void write_pack(Packer* p, u32 n, u32 loc) {
    Pack* pack = &p->packs.data[n - 1];
    if (pack->written || pack->kind == PACK_NUMBERS || pack->kind == PACK_VECTOR) return;
    for (u32 operand : pack->operands) {
        if (operand) write_pack(p, operand, loc);
    }
    const TypeId vector = type_vector(p->m, pack->elem, p->lanes);
    const u32 size = static_cast<u32>(16 / p->lanes);
    u32 at = 0;
    // (What it works on is written into its words when all others have theirs.)
    auto use = [&](u32 operand, u32 inst, bool second) {
        const Pack& of = p->packs.data[operand - 1];
        Fix fix = {};
        fix.word = inst * 4 + (second ? 3 : 2);
        fix.pack = of.written;
        if (of.kind == PACK_VECTOR) {
            // (The value as it was: it is in the word already.)
            (second ? p->out->insts.data[inst].b : p->out->insts.data[inst].a) = inst_of(p, of.lanes[0]).a;
            return;
        }
        if (of.kind == PACK_NUMBERS) {
            u8 bytes[16] = {};
            for (u32 k = 0; k < p->lanes; k++) {
                u64 bits = 0;
                float_value(p->m, of.lanes[k], of.elem, &bits);
                memcpy(bytes + k * size, &bits, size);
            }
            fix.constant = number_of_bytes(p->m, vector, bytes);
        }
        p->fixes.push(fix);
    };
    switch (pack->kind) {
        case PACK_OP: {
            Inst inst = make_inst(pack->op, vector, 0, 0);
            inst.flags = pack->flags;
            at = body_put(p->out, inst, loc);
            use(pack->operands[0], at, false);
            if (pack->operands[1]) use(pack->operands[1], at, true);
            break;
        }
        case PACK_LOAD: case PACK_STORE: {
            const Inst& low = inst_of(p, pack->lanes[0]);
            Inst inst = low;
            inst.type = vector;
            inst.flags = static_cast<u16>(align_of(p->m, low));
            if (pack->kind == PACK_STORE) inst.a = 0;
            at = body_put(p->out, inst, loc);
            if (pack->kind == PACK_STORE) use(pack->operands[0], at, false);
            break;
        }
        case PACK_SAME:
            at = write_insert(p, vector, 0, pack->lanes[0], 0, loc);
            at = write_shuffle(p, vector, at + 1, loc);
            break;
        default:
            for (u32 k = 0; k < p->lanes; k++) at = write_insert(p, vector, k ? at + 1 : 0, pack->lanes[k], k, loc);
            break;
    }
    pack->written = at + 1;
}

void write_block(Packer* p) {
    i32 more = 0;
    u32 wrong = 0;
    count_packs(p, &more, &wrong);
    for (const Pack& pack : p->packs) {
        for (u32 operand : pack.operands) {
            if (!operand || p->packs.data[operand - 1].kind > PACK_LOAD) continue;
            for (u32 k = 0; k < p->lanes; k++) p->taken[op_payload(p->packs.data[operand - 1].lanes[k]) - 1]++;
        }
    }
    body_open(p->out);
    for (u32 i = p->first; i < p->end; i++) {
        const u32 loc = p->in.locs ? p->in.locs[i] : 0;
        const Inst& inst = p->in.insts[i];
        const u32 n = p->member[i];
        // (A load of which one lane is wanted by itself stays for that.)
        if (!n || (inst.op == OP_LOAD && p->taken[i] != use_count(p, i))) p->map[i] = op_value(body_copy(p->o, p->out, p->in, i, loc) + 1);
        if (!n || p->packs.data[n - 1].at != i) continue;
        write_pack(p, n, loc);
        const Pack& pack = p->packs.data[n - 1];
        if (pack.kind != PACK_OP) continue;
        for (u32 k = 0; k < p->lanes; k++) {
            const u32 lane = op_payload(pack.lanes[k]) - 1;
            if (p->taken[lane] == use_count(p, lane)) continue;
            const u32 x = p->out->extra.count;
            u32* words = p->out->extra.push_n(3);
            words[0] = type_vector(p->m, pack.elem, p->lanes);
            words[1] = op_imm(k);
            words[2] = T_I64;
            const u32 at = body_put(p->out, make_inst(OP_EXTRACTELEMENT, pack.elem, 0, x), loc);
            p->fixes.push(Fix{at * 4 + 2, pack.written, 0});
            p->map[lane] = op_value(at + 1);
        }
    }
    body_close(p->out);
}

}  // namespace

bool opt_pack(Opt* o, const View& in, Body* out) {
    Module* m = o->m;
    if (!opt_on(o, OPT_PACK)) return false;
    // Two stores of what was worked out, or two products: most functions have none.
    bool worth = false;
    for (u32 b = 0; b < in.block_count && !worth; b++) {
        const Block& block = in.blocks[b];
        u32 work = 0, ends = 0;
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

    Array<Start> starts = {};
    starts.init(o->scratch, 32);
    bool any = false;
    for (u32 b = 0; b < in.block_count; b++) {
        const Block& block = in.blocks[b];
        p->first = block.first_inst;
        p->end = block.first_inst + block.inst_count;
        p->packs.clear();
        // (A block with both, doubles and floats, has the first of them done.)
        for (u32 lanes = 2; lanes <= MOST_LANES && !p->packs.count; lanes += 2) {
            p->lanes = lanes;
            find_starts(p, lanes == 2 ? T_DOUBLE : T_FLOAT, &starts);
            if (starts.count) find_packs(p, starts);
        }
        if (!p->packs.count && !any) continue;
        if (!any) {
            any = true;
            p->map = push_array_zero<Operand>(o->scratch, in.inst_count);
            body_init(out, o->scratch, in);
            for (u32 i = 0; i < in.arg_count; i++) {
                body_put(out, in.insts[i], 0);
                p->map[i] = op_value(i + 1);
            }
            const u32 first = p->first, end = p->end;
            for (u32 before = 0; before < b; before++) {
                body_open(out);
                for (u32 i = in.blocks[before].first_inst; i < in.blocks[before].first_inst + in.blocks[before].inst_count; i++) {
                    p->map[i] = op_value(body_copy(o, out, in, i, in.locs ? in.locs[i] : 0) + 1);
                }
                body_close(out);
            }
            p->first = first;
            p->end = end;
        }
        write_block(p);
    }
    if (!any) return false;
    for (u32 i = in.arg_count; i < out->insts.count; i++) {
        o->slots.clear();
        inst_operand_slots(m, out->extra.data, &out->insts.data[i], &o->slots);
        for (Operand* slot : o->slots) {
            if (is_value(*slot)) *slot = p->map[op_payload(*slot) - 1];
        }
    }
    for (const Fix& fix : p->fixes) *word_at(out, fix.word) = fix.pack ? op_value(fix.pack) : fix.constant;
    // (A debugger is not told of what is a lane now: its number comes later than it did.)
    for (u32 i = in.arg_count; i < in.inst_count; i++) {
        if (p->member[i] && in.insts[i].op != OP_LOAD) p->map[i] = 0;
    }
    carry_over(o, in, out, p->map, nullptr);
    return true;
}

}  // namespace uc::be
