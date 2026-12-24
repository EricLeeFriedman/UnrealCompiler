// A compare that a branch in another block needs is done again there.
//
// The processor has one set of flags, and almost everything changes it: what a compare gives is only there for the branch
// right after it. Kept for a later one it is made a number, which has a register or a place in the frame until then, and
// is tested. To compare again takes no more than the test, and what is compared is mostly there anyway.
//
// opt_rebuild makes one of compares that are the same, so this comes after it.
#include "backend/opt_body.h"

namespace uc::be {

namespace {

// The operand of an instruction that asks for a flag, or null.
Operand* condition_of(Body* b, u32 i) {
    Inst* inst = &b->insts.data[i];
    return inst->op == OP_CONDBR ? &inst->a : nullptr;
}

}  // namespace

bool opt_compare(Opt* o, Body* b, Body* out) {
    if (!opt_on(o, OPT_COMPARE)) return false;
    Module* m = o->m;
    const View in = body_view(b, o);
    if (in.block_count < 2) return false;
    // By instruction: how often it is used, and of a compare in how many branches of other blocks.
    u32* used = nullptr;
    u32* again = nullptr;
    auto compare_for = [&](u32 k) -> u32 {
        const Block& block = in.blocks[k];
        if (!block.inst_count) return OPT_NONE;
        const Operand* condition = condition_of(b, block.first_inst + block.inst_count - 1);
        if (!condition || !is_value(*condition)) return OPT_NONE;
        const u32 made = op_payload(*condition) - 1;
        const u8 op = in.insts[made].op;
        return (op == OP_ICMP || op == OP_FCMP) && (made < block.first_inst || made >= block.first_inst + block.inst_count) ? made : OPT_NONE;
    };
    bool any = false;
    for (u32 k = 0; k < in.block_count && !any; k++) any = compare_for(k) != OPT_NONE;
    if (!any) return false;
    used = push_array_zero<u32>(o->scratch, in.inst_count);
    again = push_array_zero<u32>(o->scratch, in.inst_count);
    for (u32 i = in.arg_count; i < in.inst_count; i++) {
        o->slots.clear();
        inst_operand_slots(m, b->extra.data, &b->insts.data[i], &o->slots);
        for (const Operand* slot : o->slots) {
            if (is_value(*slot)) used[op_payload(*slot) - 1]++;
        }
    }
    u8* here = push_array_zero<u8>(o->scratch, in.block_count);
    u32 count = 0;
    for (u32 k = 0; k < in.block_count; k++) {
        const u32 made = compare_for(k);
        if (made == OPT_NONE) continue;
        // (Two values that nothing else needs would be kept for the one that they give.)
        const Inst& cmp = in.insts[made];
        const auto only_here = [&](Operand x) { return is_value(x) && used[op_payload(x) - 1] == 1; };
        if ((only_here(cmp.a) && only_here(cmp.b)) || !opt_may(o, OPT_COMPARE)) continue;
        here[k] = 1;
        again[made]++;
        count++;
    }
    if (!count) return false;

    Operand* map = push_array_zero<Operand>(o->scratch, in.inst_count);
    body_init(out, o->scratch, in);
    for (u32 i = 0; i < in.arg_count; i++) {
        body_put(out, in.insts[i], 0);
        map[i] = op_value(i + 1);
    }
    u32* compared = push_array_zero<u32>(o->scratch, u64{in.inst_count} + count);  // by instruction of `out`: the branch right after its compare
    for (u32 k = 0; k < in.block_count; k++) {
        body_open(out);
        const Block& block = in.blocks[k];
        for (u32 i = block.first_inst; i < block.first_inst + block.inst_count; i++) {
            const u32 loc = in.locs ? in.locs[i] : 0;
            if (again[i] && again[i] == used[i]) continue;
            if (here[k] && i + 1 == block.first_inst + block.inst_count) {
                body_copy(o, out, in, compare_for(k), loc);
                compared[out->insts.count] = 1;
            }
            map[i] = op_value(body_copy(o, out, in, i, loc) + 1);
        }
        body_close(out);
    }
    for (u32 i = in.arg_count; i < out->insts.count; i++) {
        o->slots.clear();
        inst_operand_slots(m, out->extra.data, &out->insts.data[i], &o->slots);
        for (Operand* slot : o->slots) {
            if (is_value(*slot)) *slot = map[op_payload(*slot) - 1];
        }
        if (compared[i]) *condition_of(out, i) = op_value(i);
    }
    for (Operand& followed : o->followed) {
        if (is_value(followed)) followed = map[op_payload(followed) - 1];
    }
    carry_over(o, in, out, map, nullptr);
    return true;
}

}  // namespace uc::be
