// What a pass leaves behind goes: instructions nothing uses, phis that turned out to be one value, and the
// borders between blocks that always follow each other.
#include "backend/opt_body.h"

namespace uc::be {

bool is_removable(const Opt* o, const View& v, const Inst& inst) {
    switch (inst.op) {
        case OP_LOAD: return !(inst.flags & (MEM_VOLATILE | MEM_ORDER));
        case OP_ALLOCA: return !(inst.flags & MEM_INALLOCA);
        case OP_CALL: return (callee_flags(o, call_words(v.extra, inst)) & SYM_PURE) != 0;
        case OP_PTRADD: case OP_GEP: case OP_PHI: case OP_SELECT: return true;
        default: return (inst.op >= OP_ADD && inst.op <= OP_BITCAST) || (inst.op >= OP_EXTRACTVALUE && inst.op <= OP_SHUFFLEVECTOR);
    }
}

namespace {

// Two tests of one number after each other that lead to one place, as in "c >= '0' && c <= '9'" or "(f & 1) || (f & 4)",
// which one test does.
struct Merged {
    Operand value;
    TypeId type;
    u64 first, count;  // the numbers that lead there: so many from `first` on, going around
    u64 mask;          // or, when this is not 0, those that have any of these bits
    u32 to, otherwise;
    Operand other;   // another number of which any bit will do as well, or 0
    u16 seldom;      // BR_SELDOM_*
};

// A small "if" whose one or two sides only make numbers: both are made, and selects choose.
struct Choice {
    u32 block;          // ends with the branch
    u32 yes, no, join;  // where each number comes from: a side, or `block` itself
    Operand condition;  // once it is written
    u32 first;          // then what it gives each phi of `join`, from here in `given`
};
constexpr u32 MOST_EITHER_WAY = 2;  // instructions of both sides together, and numbers chosen

struct Clean {
    Opt* o;
    View in;
    Body* out;
    Array<u32> order;
    u8* live;         // by instruction
    u8* overwritten;  // by instruction: a store of what nobody reads before it is stored over
    u8* reached;      // by block
    u32* edges;       // by block: how many edges to it from blocks that are reached
    u32* joined;      // by block: the block that is written right after it, as one with it, plus one
    u8* is_joined;    // by block: it is written after another
    u32* last;        // by block: the block written its end is in
    u32* first;       // and its start
    Operand* map;     // by instruction
    u8* is_address;   // by instruction: something a load or a store adds up itself, and what it is used for (AT_*)
    Operand* local;   // by instruction: that address as the last block that needed it made it
    Array<Merged> merged;
    u32* first_test;  // by block that ends with the first of two tests: where the second goes too, plus one
                      // (or by block that is written as part of one that goes there: a choice)
    u32* merged_end;  // by block that ends with the second: its entry in `merged`, plus one
    Array<Choice> choices;
    u32* chooses;     // by block that ends with the branch of a choice: its entry in `choices`, plus one
    u32* chosen_end;  // and by the last side of one
    Array<Operand> given;  // what each choice gives the phis of the block it goes on to
    u32* half;         // by instruction: a phi that is always this phi, plus one: of 64 bits, and of 32 with zeros above, or of one or two bytes, and
                       // the low ones of an i32; or null
    bool again;        // another round may find something: see opt_clean
};
enum : u8 { AT_CAN = 1, AT_ELSEWHERE = 2 };

Operand resolve(const Clean* c, Operand o) {
    if (!c->o->replaced) return o;
    while (is_value(o) && c->o->replaced[op_payload(o) - 1]) o = c->o->replaced[op_payload(o) - 1];
    return o;
}

// The stores and fills of a block that others in it write over, when nothing between them can have read what they wrote. So may those
// at the start of the block it always goes on to, `after`: a number is counted in one way of a question, and again after it.
void find_overwritten(Clean* c, const Block& block, const Block* after) {
    Opt* o = c->o;
    const View& v = c->in;
    const u32 end = block.first_inst + block.inst_count;
    u32 first = block.first_inst;  // that may write: nothing before it is written over, or matters to what is
    while (first < end && v.insts[first].op != OP_STORE && v.insts[first].op != OP_CALL) first++;
    if (first == end) return;
    // What is stored over from here on, whatever comes before.
    struct Later { Operand base, object; i64 from, to; };
    constexpr u32 MOST_LATER = 8;
    Later later[MOST_LATER] = {};
    u32 count = 0, next = 0;
    auto place = [&](Operand address, u64 size) {
        Later at = {resolve(c, address), 0, 0, 0};
        for (Operand before = 0; before != at.base;) {
            i64 by = 0;
            before = at.base;
            address_of(o->m, v.insts, before, &at.base, &by);
            at.base = resolve(c, at.base);
            at.from = static_cast<i64>(static_cast<u64>(at.from) + static_cast<u64>(by));
        }
        at.object = at.base;
        while (is_value(at.object) && v.insts[op_payload(at.object) - 1].op == OP_PTRADD) at.object = resolve(c, v.insts[op_payload(at.object) - 1].a);
        at.to = static_cast<i64>(static_cast<u64>(at.from) + size);
        return at;
    };
    auto read = [&](const Later& at) {
        u32 kept = 0;
        for (u32 k = 0; k < count; k++) {
            const bool other = later[k].base == at.base ? later[k].to <= at.from || at.to <= later[k].from : are_apart(o->m, v.insts, later[k].object, at.object);
            if (other) later[kept++] = later[k];
        }
        count = kept;
    };
    auto is_over = [&](const Later& at) {
        // (By one of them, or by several next to each other.)
        i64 left = at.from;
        for (u32 k = 0; k < count && left < at.to; k++) {
            if (later[k].base != at.base || later[k].from > left || left >= later[k].to) continue;
            left = later[k].to;
            k = ~0u;
        }
        return left >= at.to;
    };
    auto written = [&](const Later& at) {
        if (count < MOST_LATER) later[count++] = at;
        else later[next++ % MOST_LATER] = at;
    };
    auto stops = [&](const Inst& inst) { return is_call(inst) && !(callee_flags(o, call_words(v.extra, inst)) & SYM_NOMEM); };
    auto look_at = [&](u32 i, bool ahead) {
        const Inst& inst = v.insts[i];
        if (o->replaced && o->replaced[i]) return;
        if (inst.op == OP_CALL) {
            const CallWords* call = call_words(v.extra, inst);
            const CallArg* args = call_args(v.extra, inst);
            const u16 which = op_kind(call->callee) == OPK_GLOBAL ? o->m->symbols.data[op_payload(call->callee)].intrinsic : u16{I_NOT};
            i64 size = 0, is_volatile = 0;
            if ((which == I_MEMSET || which == I_MEMCPY || which == I_MEMMOVE) && call->arg_count == 4 && int_value(o->m, args[2].value, args[2].type, &size) && size > 0 &&
                size < i64{1} << 40 && int_value(o->m, args[3].value, T_I1, &is_volatile) && !is_volatile) {
                const Later at = place(args[0].value, static_cast<u64>(size));
                if (!ahead && is_over(at) && opt_may(o, OPT_FORWARD)) {
                    c->overwritten[i] = 1;
                    return;
                }
                written(at);
                if (which != I_MEMSET) read(place(args[1].value, static_cast<u64>(size)));
                return;
            }
        }
        if (inst.op != OP_LOAD && inst.op != OP_STORE) {
            if (is_call(inst) ? stops(inst) : !is_removable(o, v, inst)) count = 0;
            return;
        }
        if (inst.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS)) {
            count = 0;
            return;
        }
        if (inst.op == OP_LOAD && !count) return;
        const Later at = place(inst.op == OP_LOAD ? inst.a : inst.b, type_store_size(o->m, inst.type));
        if (inst.op == OP_LOAD) {
            read(at);
            return;
        }
        const u8 kind = o->m->types.data[inst.type].kind;
        if (!ahead && is_over(at) && !inst.sub && opt_may(o, OPT_FORWARD)) c->overwritten[i] = 1;
        else if (inst.sub || (kind != TY_STRUCT && kind != TY_ARRAY)) written(at);  // (which may leave some bytes as they are)
    };
    constexpr u32 MOST_AHEAD = 24;
    bool stores = false;  // (or there is nothing to look ahead for)
    for (u32 i = end - 1, seen = 0; after && !stores && i > block.first_inst && seen < MOST_AHEAD; seen++) {
        i--;
        stores = v.insts[i].op == OP_STORE;
        if (stops(v.insts[i])) break;
    }
    if (stores) {
        u32 i = after->first_inst;
        while (i < after->first_inst + min_of(after->inst_count, MOST_AHEAD) && !stops(v.insts[i])) i++;
        while (i-- > after->first_inst) look_at(i, true);
        // (An address made there is not what it was here, if this is a loop.)
        u32 kept = 0;
        for (u32 k = 0; k < count; k++) {
            const u32 made = is_value(later[k].base) ? op_payload(later[k].base) - 1 : ~0u;
            if (made < after->first_inst || made >= after->first_inst + after->inst_count) later[kept++] = later[k];
        }
        count = kept;
        next = 0;
    }
    for (u32 i = after ? end - 1 : end; i-- > first;) look_at(i, false);
}

void mark(Clean* c) {
    Opt* o = c->o;
    const View& v = c->in;
    Array<u32> work = {};
    work.init(o->scratch, v.inst_count / 4 + 16);
    auto use = [&](Operand operand) {
        operand = resolve(c, operand);
        if (!is_value(operand) || c->live[op_payload(operand) - 1]) return;
        c->live[op_payload(operand) - 1] = 1;
        work.push(op_payload(operand) - 1);
    };
    u8* seen = push_array_zero<u8>(o->scratch, v.block_count);  // by block (one that was seen is not after this one: neither of two in a loop goes for the other)
    for (u32 b : c->order) {
        const Block& block = v.blocks[b];
        seen[b] = 1;
        const Inst& last = block_end(v, b);
        find_overwritten(c, block, last.op == OP_BR && !seen[last.a] ? &v.blocks[last.a] : nullptr);
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            if (is_removable(o, v, v.insts[i]) || c->overwritten[i]) continue;
            // (Of two tests made one, only the number is used.)
            const bool is_end = i + 1 == block.first_inst + block.inst_count;
            if (is_end && c->merged_end[b]) {
                const Merged& merged = c->merged.data[c->merged_end[b] - 1];
                use(merged.value);
                if (merged.other) use(merged.other);
                continue;
            }
            if (is_end && c->chooses[b]) use(v.insts[i].a);
            if (is_end && c->first_test[b]) continue;
            c->live[i] = 1;
            work.push(i);
        }
    }
    while (work.count) {
        const Inst& inst = v.insts[work.pop()];
        if (inst.op == OP_PHI && c->half && c->half[&inst - v.insts]) {
            use(op_value(c->half[&inst - v.insts]));
            continue;
        }
        if (inst.op == OP_PHI) {
            for (u32 k = 0; k < inst.b; k++) {
                if (c->reached[v.extra[inst.a + 2 * k + 1]]) use(v.extra[inst.a + 2 * k]);
            }
            continue;
        }
        each_operand(v.extra, &inst, [&](Operand* slot) { use(*slot); });
    }
}

// An address that a load or a store can add up itself is written in the block that uses it, as often as there
// are such blocks. Kept from one block to another it would take a register, or a place in the frame to be loaded
// from, beside what it is added up from. So is one that a call in a handler or a clean-up is given, which could only be found
// in the frame there: the clean-ups of an object's members would have each member's address stored when it is made.
bool adds_up(Module* m, const Inst& inst) {
    i64 by = 0;
    if (inst.op == OP_PTRADD) return int_value(m, inst.b, inst.type, &by) && by >= INT32_MIN && by <= INT32_MAX;
    return inst.op == OP_GEP && inst.b == 1 && is_pow2(type_size(m, inst.type)) && type_size(m, inst.type) <= 8;
}
void find_addresses(Clean* c) {
    Opt* o = c->o;
    const View& v = c->in;
    for (u32 b : c->order) {
        const Block& block = v.blocks[b];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const Inst& inst = v.insts[i];
            if (!c->live[i] || (o->replaced && o->replaced[i])) continue;
            if (adds_up(o->m, inst)) c->is_address[i] |= AT_CAN;
            const Operand address = inst.op == OP_LOAD ? inst.a : inst.op == OP_STORE ? inst.b : 0;
            const bool in_handler = is_call(inst) && call_words(v.extra, inst)->funclet;
            u32 as_address = 0;
            each_operand(v.extra, &inst, [&](const Operand* slot) {
                const Operand used = resolve(c, *slot);
                if (!is_value(used)) return;
                if (*slot == address && !as_address++) return;
                if (in_handler && adds_up(o->m, v.insts[op_payload(used) - 1])) return;
                c->is_address[op_payload(used) - 1] |= AT_ELSEWHERE;
            });
        }
    }
}

Operand get(const Clean* c, Operand o) {
    o = resolve(c, o);
    if (!is_value(o)) return o;
    UC_CHECK(c->map[op_payload(o) - 1] != 0);
    return c->map[op_payload(o) - 1];
}

// Whether a comparison is the test for any of some bits of a number, or for none of them. The sign is one.
bool tests_bits(const Clean* c, const Inst& cmp, Operand* number, u64* mask, bool* any) {
    const Module* m = c->o->m;
    i64 k = 0;
    if (cmp.op != OP_ICMP || m->types.data[cmp.type].kind != TY_INT || !int_value(m, cmp.b, cmp.type, &k) || k != 0) return false;
    const u32 bits = width_of(m, cmp.type);
    const Operand tested = resolve(c, cmp.a);
    if (bits < 8 || bits > 64 || !is_value(tested)) return false;
    *any = cmp.sub == P_NE || cmp.sub == P_SLT;
    if (cmp.sub == P_SLT || cmp.sub == P_SGE) {
        *number = tested;
        *mask = u64{1} << (bits - 1);
        return bits <= 32;
    }
    const Inst& masked = c->in.insts[op_payload(tested) - 1];
    if ((cmp.sub != P_NE && cmp.sub != P_EQ) || masked.op != OP_AND || !int_value(m, resolve(c, masked.b), cmp.type, &k)) return false;
    *number = resolve(c, masked.a);
    *mask = static_cast<u64>(k) & mask_of(bits);
    return bits <= 32 || (k >= 0 && k <= INT32_MAX);
}

// Whether the end of block `b` tests a number that the end of the block after it tests again, with the same place to go to.
bool find_merged(Clean* c, u32 b, Merged* merged, u32* second) {
    Opt* o = c->o;
    const View& v = c->in;
    const Inst& end = block_end(v, b);
    if (end.op != OP_CONDBR || end.b == end.type) return false;
    static constexpr bool ways[] = {true, false};
    for (bool yes : ways) {
        const u32 to = yes ? end.b : end.type, next = yes ? end.type : end.b;
        const Inst& next_end = block_end(v, next);
        if (c->edges[next] != 1 || next_end.op != OP_CONDBR || next_end.b == next_end.type || (next_end.b != to && next_end.type != to) || next == b) continue;
        const Operand tests[] = {resolve(c, end.a), resolve(c, next_end.a)};
        if (!is_value(tests[0]) || !is_value(tests[1])) continue;
        const Inst& x = v.insts[op_payload(tests[0]) - 1];
        const Inst& y = v.insts[op_payload(tests[1]) - 1];
        i64 k = 0, l = 0;
        if (x.op != OP_ICMP || y.op != OP_ICMP || x.type != y.type || o->m->types.data[x.type].kind != TY_INT) continue;
        const u32 bits = width_of(o->m, x.type);
        Operand of[2] = {};
        u64 masks[2] = {};
        bool any[2] = {};
        const bool of_bits = tests_bits(c, x, &of[0], &masks[0], &any[0]) && tests_bits(c, y, &of[1], &masks[1], &any[1]) && of[0] == of[1] &&
                             any[0] == yes && any[1] == (next_end.b == to);
        // (Any bit of either.)
        const bool of_two = !of_bits && x.b == op_imm(0) && y.b == op_imm(0) && x.sub == (yes ? P_NE : P_EQ) && y.sub == (next_end.b == to ? P_NE : P_EQ) &&
                            is_value(resolve(c, x.a)) && is_value(resolve(c, y.a)) && resolve(c, x.a) != resolve(c, y.a) && bits >= 8 && bits <= 64;
        if (!of_bits && !of_two && (resolve(c, x.a) != resolve(c, y.a) || bits < 8 || bits > 64 || !int_value(o->m, x.b, x.type, &k) || !int_value(o->m, y.b, y.type, &l))) continue;
        // Nothing else happens between them, and it makes no difference which of them led there.
        bool good = true;
        const Block& between = v.blocks[next];
        for (u32 i = between.first_inst; i < between.first_inst + between.inst_count - 1; i++) {
            good &= (o->replaced && o->replaced[i]) || i == op_payload(tests[1]) - 1 || (of_bits && v.insts[i].op == OP_AND);
        }
        const Block& target = v.blocks[to];
        for (u32 i = target.first_inst; v.insts[i].op == OP_PHI; i++) {
            const u32* from = v.extra + v.insts[i].a;
            Operand given[2] = {};
            for (u32 e = 0; e < v.insts[i].b; e++) {
                if (from[2 * e + 1] == b) given[0] = resolve(c, from[2 * e]);
                if (from[2 * e + 1] == next) given[1] = resolve(c, from[2 * e]);
            }
            good &= given[0] == given[1];
        }
        if (!good) continue;
        const u16 seldom = goes_seldom(end, to) && goes_seldom(next_end, to) ? BR_SELDOM_YES : goes_seldom(next_end, next_end.b == to ? next_end.type : next_end.b) ? BR_SELDOM_NO : 0;
        if (of_bits) {
            if (!opt_may(o, OPT_JUMP)) return false;
            *merged = Merged{of[0], x.type, 0, 0, masks[0] | masks[1], to, next_end.b == to ? next_end.type : next_end.b, 0, seldom};
            *second = next;
            return true;
        }
        if (of_two) {
            if (!opt_may(o, OPT_JUMP)) return false;
            *merged = Merged{x.a, x.type, 0, 0, 0, to, next_end.b == to ? next_end.type : next_end.b, resolve(c, y.a), seldom};
            *second = next;
            return true;
        }
        const u64 mask = mask_of(bits);
        u64 first[2] = {}, count[2] = {};
        numbers_of(x.sub, static_cast<u64>(k) & mask, bits, yes, &first[0], &count[0]);
        numbers_of(y.sub, static_cast<u64>(l) & mask, bits, next_end.b == to, &first[1], &count[1]);
        u64 start = 0, together = 0;
        if (!one_row(first, count, mask, &start, &together)) continue;
        if (!opt_may(o, OPT_JUMP)) return false;
        *merged = Merged{x.a, x.type, start, together, 0, to, next_end.b == to ? next_end.type : next_end.b, 0, seldom};
        *second = next;
        return true;
    }
    return false;
}

// Writes the test.
Operand put_merged(Clean* c, const Merged& t, u32 loc) {
    Module* m = c->o->m;
    const u64 mask = mask_of(width_of(m, t.type));
    auto number = [&](u64 n) { return int_operand(m, t.type, static_cast<i64>(n)); };
    Inst test = make_inst(OP_ICMP, t.type, get(c, t.value), 0);
    if (t.other) {
        test.a = op_value(body_put(c->out, make_inst(OP_OR, t.type, test.a, get(c, t.other)), loc) + 1);
        test.sub = P_NE;
        test.b = op_imm(0);
    } else if (t.mask) {
        test.a = op_value(body_put(c->out, make_inst(OP_AND, t.type, test.a, number(t.mask)), loc) + 1);
        test.sub = P_NE;
        test.b = op_imm(0);
    } else if (u64 with = 0; row_question(t.first, t.count, mask, &test.sub, &with)) {
        test.b = number(with);
    } else {
        test.a = op_value(body_put(c->out, make_inst(OP_ADD, t.type, test.a, number(0 - t.first)), loc) + 1);
        test.sub = P_ULT;
        test.b = number(t.count);
    }
    if (const Operand known = opt_on(c->o, OPT_FOLD) ? fold_inst(c->o, c->out, &test) : 0) {
        c->again |= !is_value(known);  // (the branch goes one way)
        return known;
    }
    return op_value(body_put(c->out, test, loc) + 1);
}

Operand given_by(const Clean* c, const Inst& phi, u32 from) {
    for (u32 e = 0; e < phi.b; e++) {
        if (c->in.extra[phi.a + 2 * e + 1] == from) return resolve(c, c->in.extra[phi.a + 2 * e]);
    }
    return 0;
}

// Whether `side` is entered from one block alone and does nothing but make a number or two, for the block it goes to.
bool only_makes_numbers(const Clean* c, u32 side, u32* count) {
    const View& v = c->in;
    if (c->edges[side] != 1 || c->is_joined[side] || c->joined[side] || c->first_test[side] || c->merged_end[side] || block_end(v, side).op != OP_BR) return false;
    const Block& block = v.blocks[side];
    if (block.inst_count > 32) return false;
    // Which of them are used: only they themselves and the phis of the block it goes to can.
    u32 used = 0;
    auto use = [&](Operand o) {
        o = resolve(c, o);
        if (is_value(o) && op_payload(o) - 1 >= block.first_inst && op_payload(o) - 1 < block.first_inst + block.inst_count) used |= 1u << (op_payload(o) - 1 - block.first_inst);
    };
    for (u32 k = v.blocks[block_end(v, side).a].first_inst; v.insts[k].op == OP_PHI; k++) use(given_by(c, v.insts[k], side));
    for (u32 i = block.first_inst + block.inst_count - 1; i-- > block.first_inst;) {
        if (c->o->replaced && c->o->replaced[i]) continue;
        const Inst& inst = v.insts[i];
        const Type& type = c->o->m->types.data[inst.type];
        const bool is_cast = inst.op == OP_TRUNC || inst.op == OP_ZEXT || inst.op == OP_SEXT;
        const bool cheap = inst.op == OP_ADD || inst.op == OP_SUB || (inst.op >= OP_SHL && inst.op <= OP_XOR) || inst.op == OP_ICMP || is_cast || inst.op == OP_PTRADD ||
                           (inst.op == OP_SELECT && v.extra[inst.b + 2] == T_I1);
        const bool compared = inst.op == OP_FCMP && (inst.type == T_FLOAT || inst.type == T_DOUBLE);
        if (!compared && (!cheap || (type.kind != TY_PTR && (type.kind != TY_INT || type.count > 64)))) return false;
        if (is_cast && (c->o->m->types.data[inst.b].kind != TY_INT || c->o->m->types.data[inst.b].count > 64)) return false;
        if (!(used >> (i - block.first_inst) & 1)) continue;
        // (The lower part of a number is in the register of the number.)
        if (inst.op != OP_TRUNC || inst.type == T_I1) ++*count;
        if (*count > MOST_EITHER_WAY) return false;
        use(inst.a);
        if (inst.op == OP_SELECT) use(v.extra[inst.b]), use(v.extra[inst.b + 1]);
        else if (!is_cast) use(inst.b);
    }
    return true;
}

// Whether a choice between two floats by a compare of the two is one instruction: the smaller or the larger of them.
bool is_min_max(const Clean* c, Operand condition, Operand x, Operand y) {
    condition = resolve(c, condition);
    if (!is_value(condition)) return false;
    const Inst& test = c->in.insts[op_payload(condition) - 1];
    if (test.op != OP_FCMP || (test.type != T_FLOAT && test.type != T_DOUBLE)) return false;
    const Operand a = resolve(c, test.a), b = resolve(c, test.b);
    const Module* m = c->o->m;
    return ((same_number(m, x, a) && same_number(m, y, b)) || (same_number(m, x, b) && same_number(m, y, a))) && (test.sub == P_OLT || test.sub == P_OGT || test.sub == P_FUGE || test.sub == P_FULE);
}

// Whether what the branch at the end of block `b` decides can be a choice of numbers.
bool find_choice(Clean* c, u32 b, Choice* choice) {
    Opt* o = c->o;
    const View& v = c->in;
    const Inst& end = block_end(v, b);
    if (end.op != OP_CONDBR || end.b == end.type || c->first_test[b]) return false;
    const Merged* test = c->merged_end[b] ? &c->merged.data[c->merged_end[b] - 1] : nullptr;
    const u32 yes = test ? test->to : end.b, no = test ? test->otherwise : end.type;
    u32 count = 0;
    const bool yes_makes = only_makes_numbers(c, yes, &count);
    if (!yes_makes) count = 0;
    const bool no_makes = only_makes_numbers(c, no, &count);
    if (yes_makes && block_end(v, yes).a == no) *choice = Choice{b, yes, b, no, 0};
    else if (no_makes && block_end(v, no).a == yes) *choice = Choice{b, b, no, yes, 0};
    else if (yes_makes && no_makes && block_end(v, yes).a == block_end(v, no).a) *choice = Choice{b, yes, no, block_end(v, yes).a, 0};
    else return false;
    if (choice->join == b) return false;
    // (Where it goes on by a number that says which side it came from, opt_thread gives each side its way.)
    if (const Inst& next = block_end(v, choice->join); next.op == OP_SWITCH && is_value(next.a)) {
        const u32 by = op_payload(next.a) - 1, first = v.blocks[choice->join].first_inst;
        if (by >= first && by < first + v.blocks[choice->join].inst_count) return false;
    }
    u32 chosen = 0;
    const Block& join = v.blocks[choice->join];
    for (u32 i = join.first_inst; v.insts[i].op == OP_PHI; i++) {
        if (o->replaced && o->replaced[i]) continue;
        const Operand x = given_by(c, v.insts[i], choice->yes), y = given_by(c, v.insts[i], choice->no);
        if (x == y) continue;
        const Type& type = o->m->types.data[v.insts[i].type];
        const bool number = type.kind == TY_PTR || (type.kind == TY_INT && type.count <= 64) || (!test && is_min_max(c, end.a, x, y));
        if (!number || ++chosen > MOST_EITHER_WAY) return false;
    }
    return opt_may(o, OPT_JUMP);
}

// The opposite of a condition that is written: another comparison, where it is one.
Operand put_opposite(Clean* c, Operand condition, u32 loc) {
    Inst made = make_inst(OP_XOR, T_I1, condition, op_imm(1));
    if (is_value(condition)) {
        const Inst& test = c->out->insts.data[op_payload(condition) - 1];
        if (test.op == OP_ICMP || test.op == OP_FCMP) {
            made = test;
            made.sub = opposite(test.sub);
        }
    }
    return op_value(body_put(c->out, made, loc) + 1);
}

// Whether `wide`, of 32 bits, is `narrow`, of the smaller type `t`, with zeros above.
bool is_byte_widened(const Clean* c, Operand wide, Operand narrow, TypeId t) {
    i64 all = 0, low = 0;
    if (int_value(c->o->m, wide, T_I32, &all)) return int_value(c->o->m, narrow, t, &low) && static_cast<u32>(all) == (static_cast<u32>(low) & ((1u << int_bits(c->o->m, t)) - 1));
    if (!is_value(wide) || op_payload(wide) - 1 < c->in.arg_count) return false;
    const Inst& inst = c->in.insts[op_payload(wide) - 1];
    return inst.op == OP_ZEXT && inst.b == t && resolve(c, inst.a) == narrow;
}

// Whether `wide`, of 64 bits, is `narrow`, of 32, with zeros above.
bool is_widened(const Clean* c, Operand wide, Operand narrow) {
    const View& v = c->in;
    const Module* m = c->o->m;
    i64 all = 0, low = 0;
    if (int_value(m, wide, T_I64, &all)) return int_value(m, narrow, T_I32, &low) && static_cast<u64>(all) == static_cast<u32>(low);
    if (!is_value(wide) || !is_value(narrow)) return false;
    const u32 at = op_payload(wide) - 1, from = op_payload(narrow) - 1;
    if (at < v.arg_count) return false;
    const Inst& inst = v.insts[at];
    if (inst.op == OP_ZEXT) return resolve(c, inst.a) == narrow;
    if (inst.op == OP_PHI) return c->half && c->half[at] == from + 1;
    if (from < v.arg_count || v.insts[from].op != OP_TRUNC || v.insts[from].b != T_I64) return false;
    const Operand whole = resolve(c, v.insts[from].a);
    if (inst.op == OP_LSHR) return whole == wide && int_value(m, inst.b, T_I64, &all) && all >= 32 && all < 64;
    return inst.op == OP_AND && whole == resolve(c, inst.a) && int_value(m, inst.b, T_I64, &all) && all == 0xFFFFFFFF;
}

// A number of 32 bits that a loop indexes with is often kept twice, once with the zeros an address wants above it. The
// second costs nothing to make of the first, and a register to keep. Of a byte and the same with zeros above, the byte is the one
// that costs nothing: it is the low one of the same register.
void find_halves(Clean* c, u32 b) {
    Opt* o = c->o;
    const View& v = c->in;
    const u32 first = v.blocks[b].first_inst;
    constexpr u32 MOST_PHIS = 32;
    if (c->edges[b] <= 1) return;
    for (u32 i = first; i < first + MOST_PHIS && v.insts[i].op == OP_PHI; i++) {
        const TypeId type = v.insts[i].type;
        if ((type != T_I64 && type != T_I8 && type != T_I16) || (o->replaced && o->replaced[i])) continue;
        for (u32 k = first; k < first + MOST_PHIS && v.insts[k].op == OP_PHI; k++) {
            if (v.insts[k].type != T_I32 || (o->replaced && o->replaced[k])) continue;
            if (!c->half) c->half = push_array_zero<u32>(o->scratch, v.inst_count);
            c->half[i] = k + 1;  // (what a round leaves as it is, is itself)
            bool same = true;
            for (u32 e = 0; e < v.insts[i].b && same; e++) {
                const u32 from = v.extra[v.insts[i].a + 2 * e + 1];
                const Operand mine = resolve(c, v.extra[v.insts[i].a + 2 * e]), other = given_by(c, v.insts[k], from);
                same = !c->reached[from] || (type == T_I64 ? is_widened(c, mine, other) : is_byte_widened(c, other, mine, type));
            }
            if (same && opt_may(o, OPT_REUSE)) {
                c->again |= type != T_I64;  // (what is made of it folds)
                break;
            }
            c->half[i] = 0;
        }
    }
}

// Writes what chooses the numbers of a choice: both sides are written.
void put_chosen(Clean* c, Choice* choice, u32 loc) {
    const View& v = c->in;
    Body* out = c->out;
    const Block& join = v.blocks[choice->join];
    choice->first = c->given.count;
    for (u32 i = join.first_inst; v.insts[i].op == OP_PHI; i++) c->given.push(0);
    for (u32 i = join.first_inst; v.insts[i].op == OP_PHI; i++) {
        if (!c->live[i] || (c->o->replaced && c->o->replaced[i]) || (c->half && c->half[i])) continue;
        const Operand x = get(c, given_by(c, v.insts[i], choice->yes)), y = get(c, given_by(c, v.insts[i], choice->no));
        Operand* given = &c->given.data[choice->first + i - join.first_inst];
        *given = x;
        if (x == y) continue;
        const TypeId type = v.insts[i].type;
        i64 value = 0;
        Inst made = {};
        if (type == T_I1 && int_value(c->o->m, y, T_I1, &value) && value == 0) {
            made = make_inst(OP_AND, T_I1, choice->condition, x);
        } else if (type == T_I1 && int_value(c->o->m, x, T_I1, &value) && value != 0) {
            made = make_inst(OP_OR, T_I1, choice->condition, y);
        } else if (type == T_I1 && int_value(c->o->m, x, T_I1, &value)) {  // (false)
            made = make_inst(OP_AND, T_I1, put_opposite(c, choice->condition, loc), y);
        } else if (type == T_I1 && int_value(c->o->m, y, T_I1, &value)) {  // (true)
            made = make_inst(OP_OR, T_I1, put_opposite(c, choice->condition, loc), x);
        } else {
            const u32 words = out->extra.count;
            out->extra.push(x);
            out->extra.push(y);
            out->extra.push(T_I1);
            made = make_inst(OP_SELECT, type, choice->condition, words);
            if (const Operand known = opt_on(c->o, OPT_FOLD) ? fold_inst(c->o, out, &made) : 0) {
                out->extra.truncate(words);
                *given = known;
                continue;
            }
            c->again |= type == T_PTR && is_value(x) && is_value(y);
        }
        *given = op_value(body_put(out, made, loc) + 1);
    }
}

}  // namespace

namespace {

// The address of a load or a store that is about to be written. One that adds up is made in this block, unless it was already.
Operand get_address(Clean* c, Operand address, u32 loc) {
    address = resolve(c, address);
    if (!is_value(address)) return address;
    const u32 i = op_payload(address) - 1;
    const u32 start = c->out->blocks.last().first_inst;
    if (!(c->is_address[i] & AT_CAN)) return get(c, address);
    if (op_payload(c->map[i]) > start) return c->map[i];
    if (op_payload(c->local[i]) > start) return c->local[i];
    if (c->map[i] && !opt_may(c->o, OPT_FOLD)) return c->map[i];
    const u32 at = body_copy(c->o, c->out, c->in, i, loc);
    if (c->out->from.arena) c->out->from.data[at] = 0;  // (not where it was)
    each_operand(c->out->extra.data, &c->out->insts.data[at], [&](Operand* slot) { *slot = get(c, *slot); });
    return c->local[i] = op_value(at + 1);
}

constexpr u32 MOST_EARLY = 2, MOST_BEFORE_EARLY = 16;

// Loads that both ways from the end of block `b` start with are made before it, so that there is one of each; one way
// at least is come to from nowhere else. That the later ones are not needed any more is found by another round.
void load_early(Clean* c, u32 b, u32 loc) {
    const View& v = c->in;
    Module* m = c->o->m;
    const Inst& end = block_end(v, b);
    if (end.op != OP_CONDBR || end.b == end.type) return;
    const u32 ways[2] = {end.b, end.type};
    if ((c->edges[ways[0]] != 1 && c->edges[ways[1]] != 1) || c->first[ways[0]] != OPT_NONE || c->first[ways[1]] != OPT_NONE || !opt_on(c->o, OPT_FORWARD)) return;
    struct Early { Operand base; i64 offset; TypeId type; u16 flags; };
    Early early[2][4] = {};
    u32 count[2] = {};
    for (u32 way = 0; way < 2; way++) {
        const Block& block = v.blocks[ways[way]];
        const u32 last = block.first_inst + min_of(block.inst_count - 1, MOST_BEFORE_EARLY);
        for (u32 i = block.first_inst; i < last && count[way] < 4; i++) {
            const Inst& inst = v.insts[i];
            if (is_slot_mark(inst)) continue;
            if (inst.op == OP_STORE || inst.op == OP_CALL || inst.op == OP_ATOMICRMW || inst.op == OP_CMPXCHG || inst.op == OP_FENCE || inst.op == OP_VA_ARG) break;
            if (inst.op != OP_LOAD || !c->live[i] || (c->o->replaced && c->o->replaced[i])) continue;
            if (inst.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS)) break;
            Early* e = &early[way][count[way]];
            Operand address = resolve(c, inst.a);
            *e = Early{0, 0, inst.type, inst.flags};
            for (i64 by = 0; is_value(address); address = resolve(c, v.insts[op_payload(address) - 1].a)) {
                const Inst& sum = v.insts[op_payload(address) - 1];
                if (sum.op != OP_PTRADD || !int_value(m, sum.b, sum.type, &by)) break;
                e->offset += by;
            }
            e->base = address;
            const u32 from = is_value(address) ? op_payload(address) - 1 : 0;
            bool made_there = false;
            for (u32 to : ways) made_there |= is_value(address) && from >= v.blocks[to].first_inst && from < v.blocks[to].first_inst + v.blocks[to].inst_count;
            count[way] += !made_there;
        }
        if (!count[way]) return;
    }
    u32 made = 0;
    for (u32 k = 0; k < count[0] && made < MOST_EARLY; k++) {
        const Early& e = early[0][k];
        bool both = false;
        for (u32 n = 0; n < count[1]; n++) both |= early[1][n].base == e.base && early[1][n].offset == e.offset && early[1][n].type == e.type && early[1][n].flags == e.flags;
        if (!both || !opt_may(c->o, OPT_FORWARD)) continue;
        Operand address = get_address(c, e.base, loc);
        if (e.offset) address = op_value(body_put(c->out, make_inst(OP_PTRADD, T_I64, address, int_operand(m, T_I64, e.offset)), loc) + 1);
        Inst load = make_inst(OP_LOAD, e.type, address, 0);
        load.flags = e.flags;
        body_put(c->out, load, loc);
        c->again = true;
        made++;
    }
}

// Whether block `from`, which went to `block`, still does.
bool comes_from(const Clean* c, u32 from, u32 block) { return c->reached[from] && c->first_test[from] != block + 1; }

// What phi `i` of `block` gets by its entry `k`, once the block it comes from is written.
Operand given_to(Clean* c, u32 i, u32 block, u32 k) {
    const u32* entry = c->in.extra + c->in.insts[i].a + 2 * k;
    const Choice* choice = c->chosen_end[entry[1]] ? &c->choices.data[c->chosen_end[entry[1]] - 1] : nullptr;
    if (choice && choice->join == block) return c->given.data[choice->first + i - c->in.blocks[block].first_inst];
    return get(c, entry[0]);
}

}  // namespace

// The clean-up that an exception goes on to after the one that `end` ends, where both are of one function or handler, or NO_BLOCK.
static u32 next_clean_up(const View& in, const Inst& end) {
    if (end.op != OP_CLEANUPRET || end.b == NO_BLOCK || !is_value(end.a)) return NO_BLOCK;
    const Inst &pad = in.insts[op_payload(end.a) - 1], &next = in.insts[in.blocks[end.b].first_inst];
    return pad.op == OP_CLEANUPPAD && next.op == OP_CLEANUPPAD && pad.a == next.a ? end.b : NO_BLOCK;
}

bool opt_clean(Opt* o, const View& in, Body* out) {
    Clean clean = {};
    Clean* c = &clean;
    c->o = o;
    c->in = in;
    c->out = out;
    c->order.init(o->scratch, in.block_count);
    order_blocks(o, in, &c->order);
    c->live = push_array_zero<u8>(o->scratch, in.inst_count);
    c->overwritten = push_array_zero<u8>(o->scratch, in.inst_count);
    c->reached = push_array_zero<u8>(o->scratch, in.block_count);
    c->edges = push_array_zero<u32>(o->scratch, in.block_count);
    c->joined = push_array_zero<u32>(o->scratch, in.block_count);
    c->is_joined = push_array_zero<u8>(o->scratch, in.block_count);
    c->first = push_array<u32>(o->scratch, in.block_count);
    memset(c->first, 0xFF, u64{in.block_count} * 4);  // (not written yet)
    c->last = push_array<u32>(o->scratch, in.block_count);
    c->map = push_array_zero<Operand>(o->scratch, in.inst_count);
    for (u32 b : c->order) {
        c->reached[b] = 1;
        each_successor(in.extra, &block_end(in, b), [&](u32* slot) { c->edges[*slot]++; });
    }
    c->first_test = push_array_zero<u32>(o->scratch, in.block_count);
    c->merged_end = push_array_zero<u32>(o->scratch, in.block_count);
    c->merged.init(o->scratch, 8);
    for (u32 b : c->order) {
        Merged merged = {};
        u32 second = 0;
        if (c->merged_end[b] || !find_merged(c, b, &merged, &second)) continue;
        c->merged.push(merged);
        c->first_test[b] = merged.to + 1;
        c->merged_end[second] = c->merged.count;
        c->edges[merged.to]--;
        c->joined[b] = second + 1;
        c->is_joined[second] = 1;
    }
    c->choices.init(o->scratch, 8);
    c->chooses = push_array_zero<u32>(o->scratch, in.block_count);
    c->chosen_end = push_array_zero<u32>(o->scratch, in.block_count);
    c->given.init(o->scratch, 8);
    for (u32 b : c->order) {
        Choice choice = {};
        if (!find_choice(c, b, &choice)) continue;
        c->choices.push(choice);
        c->chooses[b] = c->choices.count;
        // The sides follow, and the last goes on.
        u32 at = b;
        const u32 sides[] = {choice.yes, choice.no};
        for (u32 side : sides) {
            if (side == b) continue;
            c->joined[at] = side + 1;
            c->is_joined[side] = 1;
            c->first_test[at] = choice.join + 1;
            at = side;
        }
        c->chosen_end[at] = c->choices.count;
        c->edges[choice.join]--;
        // (What is left may be a side of another choice, as in "x < low ? low : x > high ? high : x".)
        c->again |= c->edges[b] == 1;
    }
    for (u32 b : c->order) {
        const Inst& end = block_end(in, b);
        const u32 to = end.op == OP_BR ? end.a : next_clean_up(in, end);
        if (to == NO_BLOCK || c->first_test[b] || c->edges[to] != 1 || !opt_may(o, OPT_BRANCH)) continue;
        c->joined[b] = to + 1;
        c->is_joined[to] = 1;
    }
    if (opt_on(o, OPT_REUSE)) {
        for (u32 b : c->order) find_halves(c, b);
    }
    mark(c);
    c->is_address = push_array_zero<u8>(o->scratch, in.inst_count);
    c->local = push_array_zero<Operand>(o->scratch, in.inst_count);
    if (opt_on(o, OPT_FOLD)) find_addresses(c);

    body_init(out, o->scratch, in);
    struct PhiPatch { u32 inst, from, block; };
    Array<PhiPatch> phis = {};
    phis.init(o->scratch, 32);
    for (u32 i = 0; i < in.arg_count; i++) c->map[i] = op_value(body_put(out, in.insts[i], 0) + 1);
    for (u32 start : c->order) {
        if (c->is_joined[start]) continue;
        body_open(out);
        Operand before = 0;  // the clean-up of the block before
        for (u32 b = start;;) {
            c->first[b] = c->last[b] = out->blocks.count - 1;
            const Block& block = in.blocks[b];
            u32 count = block.inst_count - (c->joined[b] || c->merged_end[b] || c->chosen_end[b] ? 1 : 0);
            const bool goes_on = !c->joined[b] && !c->merged_end[b] && !c->chosen_end[b] && !c->chooses[b] && !c->first_test[b];
            const bool is_side = c->chosen_end[b] || (c->first_test[b] && !c->chooses[b] && block_end(in, b).op == OP_BR);
            u32 halves = c->half ? block.first_inst : OPT_NONE;  // where the phis start that may be others with zeros above
            for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
                const Inst& inst = in.insts[i];
                if (inst.op != OP_PHI && halves != OPT_NONE) {
                    for (; halves < i; halves++) {
                        if (!c->live[halves] || !c->half[halves]) continue;
                        const TypeId type = in.insts[halves].type;
                        c->map[halves] = op_value(body_put_for(out, make_inst(type == T_I64 ? OP_ZEXT : OP_TRUNC, type, c->map[c->half[halves] - 1], T_I32), in.locs ? in.locs[halves] : 0, halves) + 1);
                    }
                    halves = OPT_NONE;
                }
                if (i >= block.first_inst + count) break;
                if (goes_on && i + 1 == block.first_inst + count) load_early(c, b, in.locs ? in.locs[i] : 0);
                if (!c->live[i] || (o->replaced && o->replaced[i]) || (c->half && c->half[i])) continue;
                u32 loc = in.locs ? in.locs[i] : 0;
                if (inst.op == OP_PHI) {
                    if (c->edges[b] == 1) {
                        u32 k = 0;
                        while (!comes_from(c, in.extra[inst.a + 2 * k + 1], b)) k++;
                        c->map[i] = given_to(c, i, b, k);
                        continue;
                    }
                    u32 at = body_put_for(out, make_inst(OP_PHI, inst.type, 0, 0), loc, i);
                    out->insts.data[at].flags = inst.flags & (PHI_NOT_NEGATIVE | PHI_MOST_MASK << PHI_MOST_SHIFT);
                    phis.push(PhiPatch{at, i, b});
                    c->map[i] = op_value(at + 1);
                    continue;
                }
                if (inst.op == OP_CLEANUPPAD && b != start) {
                    c->map[i] = get(c, before);
                    continue;
                }
                // (One that only loads and stores use is written where they are.)
                if (c->is_address[i] == AT_CAN) continue;
                if (inst.op == OP_LOAD || inst.op == OP_STORE) {
                    const bool is_load = inst.op == OP_LOAD;
                    const Operand address = get_address(c, is_load ? inst.a : inst.b, loc);
                    const Operand value = is_load ? 0 : get(c, inst.a);
                    const u32 at = body_copy(o, out, in, i, loc);
                    out->insts.data[at].a = is_load ? address : value;
                    if (!is_load) out->insts.data[at].b = address;
                    c->map[i] = op_value(at + 1);
                    continue;
                }
                const bool in_handler = is_call(inst) && call_words(in.extra, inst)->funclet;
                if (in_handler) {
                    const CallArg* args = call_args(in.extra, inst);
                    get_address(c, call_words(in.extra, inst)->callee, loc);
                    for (u32 k = 0; k < call_words(in.extra, inst)->arg_count; k++) get_address(c, args[k].value, loc);
                }
                u32 at = body_copy(o, out, in, i, loc);
                each_operand(out->extra.data, &out->insts.data[at], [&](Operand* slot) {
                    const bool was_value = is_value(*slot);
                    *slot = in_handler ? get_address(c, *slot, loc) : get(c, *slot);
                    // (A phi that turned out to be a constant: it folds.)
                    c->again |= was_value && !is_value(*slot) && inst.op <= OP_BITCAST;
                });
                // (Made whether it is wanted or not, it promises nothing.)
                if (is_side) out->insts.data[at].flags = 0;
                c->map[i] = op_value(at + 1);
            }
            const u32 end_loc = in.locs ? in.locs[block.first_inst + block.inst_count - 1] : 0;
            if (count < block.inst_count) body_pass(out, block.first_inst + count);
            Operand test = 0;
            if (c->merged_end[b]) test = put_merged(c, c->merged.data[c->merged_end[b] - 1], end_loc);
            if (c->chooses[b]) {
                c->choices.data[c->chooses[b] - 1].condition = test ? test : get(c, block_end(in, b).a);
            } else if (test) {
                const Merged& t = c->merged.data[c->merged_end[b] - 1];
                Inst branch = make_inst(OP_CONDBR, t.otherwise, test, t.to);
                branch.flags = t.seldom;
                body_put(out, branch, end_loc);
            }
            if (c->chosen_end[b]) {
                put_chosen(c, &c->choices.data[c->chosen_end[b] - 1], end_loc);
                if (!c->joined[b]) body_put(out, block_end(in, b), end_loc);
            }
            if (!c->joined[b]) break;
            if (block_end(in, b).op == OP_CLEANUPRET) before = block_end(in, b).a;
            b = c->joined[b] - 1;
        }
        body_close(out);
    }
    for (const PhiPatch& p : phis) {
        const Inst& old = in.insts[p.from];
        u32 first = out->extra.count;
        for (u32 k = 0; k < old.b; k++) {
            u32 from = in.extra[old.a + 2 * k + 1];
            if (!comes_from(c, from, p.block)) continue;
            out->extra.push(given_to(c, p.from, p.block, k));
            out->extra.push(c->last[from]);
        }
        out->insts.data[p.inst].a = first;
        out->insts.data[p.inst].b = (out->extra.count - first) / 2;
    }
    for (const Block& block : out->blocks) {
        each_successor(out->extra.data, &out->insts.data[block.first_inst + block.inst_count - 1], [&](u32* slot) { *slot = c->first[*slot]; });
    }
    for (Operand& followed : o->followed) followed = resolve(c, followed);
    u8* aside = nullptr;
    if (in.notes.count) {
        for (u32 i = in.arg_count; i < in.inst_count; i++) {
            if (!o->replaced || !o->replaced[i]) continue;
            const Operand now = resolve(c, op_value(i + 1));
            c->map[i] = is_value(now) ? c->map[op_payload(now) - 1] : now;
        }
        aside = push_array_zero<u8>(o->scratch, in.block_count);
        for (u32 b : c->order) aside[b] = c->merged_end[b] || c->chosen_end[b] || (c->first_test[b] && !c->chooses[b] && block_end(in, b).op == OP_BR);
    }
    carry_over(o, in, out, c->map, aside);
    o->replaced = nullptr;
    return c->again;
}

}  // namespace uc::be
