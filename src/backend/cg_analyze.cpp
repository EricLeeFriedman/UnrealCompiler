// What the generator must know about a function before it writes code for it: the order of the
// blocks, how often each value is used and whether another block uses it, which addresses can be
// part of the instruction that uses them, and which variables get a register of their own.
//
// Everything is a pass over the function's instructions or blocks in order; nothing is solved to a
// fixed point except the stretch of blocks a variable is live in, and that over loops only.
#include "backend/cg.h"

#include <algorithm>

namespace uc::be {

namespace {

const Inst& inst_at(const FnCg* c, u32 i) { return c->insts[i]; }

// visit(operand, UseKind) for each operand of an instruction that is not a phi.
template <class Visit>
void visit_uses(FnCg* c, const Inst& inst, Visit visit) {
    const u32* x = c->extra;
    switch (inst.op) {
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: case OP_SHL: case OP_LSHR: case OP_ASHR:
        case OP_AND: case OP_OR: case OP_XOR: case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FREM: case OP_ICMP: case OP_FCMP:
            visit(inst.a, USE_PLAIN);
            visit(inst.b, USE_PLAIN);
            break;
        case OP_FNEG: case OP_FREEZE: case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_FPTRUNC: case OP_FPEXT: case OP_FPTOUI: case OP_FPTOSI:
        case OP_UITOFP: case OP_SITOFP: case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST: case OP_EXTRACTVALUE: case OP_VA_ARG:
        case OP_SWITCH: case OP_INDIRECTBR: case OP_ALLOCA:
            visit(inst.a, USE_PLAIN);
            break;
        case OP_LOAD:
            visit(inst.a, USE_ADDRESS);
            break;
        case OP_STORE:
            visit(inst.a, USE_STORED);
            visit(inst.b, USE_ADDRESS);
            break;
        case OP_PTRADD:
            visit(inst.a, USE_PTR_BASE);
            visit(inst.b, USE_PLAIN);
            break;
        case OP_GEP:
            visit(x[inst.a], USE_PTR_BASE);
            for (u32 k = 0; k < inst.b; k++) visit(x[inst.a + 2 + 2 * k], USE_PLAIN);
            break;
        case OP_SELECT:
            visit(inst.a, USE_CONDITION);
            visit(x[inst.b], USE_PLAIN);
            visit(x[inst.b + 1], USE_PLAIN);
            break;
        case OP_CALL: case OP_INVOKE: {
            const CallWords* call = reinterpret_cast<const CallWords*>(x + inst.a);
            const CallArg* args = reinterpret_cast<const CallArg*>(x + inst.a + CALL_WORDS);
            if (intrinsic_ignores_arguments(called_intrinsic(c, call))) break;
            visit(call->callee, USE_PLAIN);
            for (u32 k = 0; k < call->arg_count; k++) visit(args[k].value, USE_PLAIN);
            break;
        }
        case OP_INSERTVALUE: case OP_INSERTELEMENT:
            visit(x[inst.a], USE_PLAIN);
            visit(x[inst.a + 1], USE_PLAIN);
            if (inst.op == OP_INSERTELEMENT) visit(x[inst.a + 2], USE_PLAIN);
            break;
        case OP_EXTRACTELEMENT:
            visit(inst.a, USE_PLAIN);
            visit(x[inst.b + 1], USE_PLAIN);
            break;
        case OP_SHUFFLEVECTOR:
            visit(x[inst.a], USE_PLAIN);
            visit(x[inst.a + 1], USE_PLAIN);
            break;
        case OP_ATOMICRMW:
            // (Those done in a loop want most of the registers there are.)
            visit(inst.a, inst.sub <= RMW_SUB && type_info(c, inst.type).cls == C_GPR ? USE_ADDRESS : USE_PLAIN);
            visit(inst.b, USE_PLAIN);
            break;
        case OP_CMPXCHG:
            visit(x[inst.a], type_info(c, inst.type).cls == C_GPR ? USE_ADDRESS : USE_PLAIN);
            for (u32 k = 1; k < 3; k++) visit(x[inst.a + k], USE_PLAIN);
            break;
        case OP_RET:
            if (inst.type != T_VOID) visit(inst.a, USE_PLAIN);
            break;
        case OP_CONDBR:
            visit(inst.a, USE_CONDITION);
            break;
        case OP_CATCHPAD: case OP_CLEANUPPAD:
            for (u32 k = 0; k < x[inst.b]; k++) visit(x[inst.b + 2 + 2 * k], USE_PLAIN);
            break;
        default:
            break;
    }
}

// An instruction that need not be generated when nothing uses its value.
bool removable(const Inst& inst) {
    if (inst.op == OP_LOAD) return !(inst.flags & (MEM_VOLATILE | MEM_ORDER));
    if (inst.op >= OP_ADD && inst.op <= OP_BITCAST) return true;
    switch (inst.op) {
        case OP_PTRADD: case OP_GEP: case OP_SELECT: case OP_PHI: case OP_EXTRACTVALUE: case OP_INSERTVALUE: case OP_EXTRACTELEMENT:
        case OP_INSERTELEMENT: case OP_SHUFFLEVECTOR: case OP_ALLOCA:
            return true;
        default: return false;
    }
}

// Whether the code for `inst`, which makes 32 bits, always leaves zeroes above them in its register.
bool leaves_zeroes(FnCg* c, const Inst& inst) {
    switch (inst.op) {
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_AND: case OP_OR: case OP_XOR: case OP_SHL: case OP_LSHR: case OP_ASHR: return true;
        case OP_ZEXT: return type_info(c, inst.b).cls == C_GPR;
        case OP_LOAD: return true;
        default: return false;
    }
}

// A number of 32 bits that is widened with zeroes is there already, in the register of the narrow one, when that has
// zeroes above it. So what uses the wide one gets the narrow one, which is then kept in 64 bits. A loop's counter that
// indexes something is the usual case: the two would be a register each.
void drop_widening(FnCg* c) {
    if (c->f->personality) return;
    Temp temp = temp_begin(c->scratch);
    u32 phis = 0, widened = 0;
    u8* clean = nullptr;
    enum : u8 { CLEAN = 1, WIDENED = 2, CUT = 4, WANTED = 8 };
    const u32 n = c->f->inst_count;
    for (u32 i = c->f->arg_count; i < n && !widened; i++) widened += c->insts[i].op == OP_ZEXT && c->insts[i].b == T_I32 && c->insts[i].type == T_I64;
    if (!widened) return temp_end(temp);
    clean = push_array_zero<u8>(c->scratch, n);
    u32* phi_list = push_array<u32>(c->scratch, n);
    for (u32 i = c->f->arg_count; i < n; i++) {
        const Inst& inst = c->insts[i];
        if (inst.type != T_I32) continue;
        if (inst.op == OP_PHI) phi_list[phis++] = i;
        if (inst.op == OP_PHI || leaves_zeroes(c, inst)) clean[i] = CLEAN;
        if (inst.op == OP_TRUNC && type_info(c, inst.b).cls == C_GPR) clean[i] = CUT;  // (a move makes it clean, once, where a phi is given it)
    }
    for (bool changed = true; changed;) {
        changed = false;
        for (u32 k = 0; k < phis; k++) {
            const Inst& phi = c->insts[phi_list[k]];
            if (!clean[phi_list[k]]) continue;
            for (u32 e = 0; e < phi.b; e++) {
                const Operand o = c->extra[phi.a + 2 * e];
                if (is_value(o) ? clean[op_payload(o) - 1] != 0 : !is_undef(c, o)) continue;
                clean[phi_list[k]] = 0;
                changed = true;
                break;
            }
        }
    }
    widened = 0;
    for (u32 i = c->f->arg_count; i < n; i++) {
        const Inst& inst = c->insts[i];
        if (inst.op != OP_ZEXT || inst.b != T_I32 || inst.type != T_I64 || !is_value(inst.a) || !(clean[op_payload(inst.a) - 1] & CLEAN)) continue;
        clean[i] |= WIDENED;
        clean[op_payload(inst.a) - 1] |= WANTED;
        c->values[op_payload(inst.a) - 1].size = 8;
        widened++;
    }
    for (bool changed = widened != 0; changed;) {
        changed = false;
        for (u32 k = 0; k < phis; k++) {
            const Inst& phi = c->insts[phi_list[k]];
            if (!(clean[phi_list[k]] & WANTED)) continue;
            for (u32 e = 0; e < phi.b; e++) {
                const Operand o = c->extra[phi.a + 2 * e];
                if (!is_value(o) || (clean[op_payload(o) - 1] & WANTED)) continue;
                clean[op_payload(o) - 1] |= WANTED;
                c->values[op_payload(o) - 1].size = 8;
                changed = true;
            }
        }
    }
    Array<Operand*> slots = {};
    slots.init(c->scratch);
    for (u32 i = c->f->arg_count; i < n && widened; i++) {
        slots.clear();
        inst_operand_slots(c->m, c->extra, const_cast<Inst*>(&c->insts[i]), &slots);
        for (Operand* slot : slots) {
            if (is_value(*slot) && (clean[op_payload(*slot) - 1] & WIDENED)) *slot = c->insts[op_payload(*slot) - 1].a;
        }
    }
    temp_end(temp);
}

// Half of the product of two numbers of 64 bits, written as LLVM has it: both widened to 128 bits, multiplied, and cut, for
// the upper half after a shift. The processor does it in one step, so the cut becomes that multiplication, and nothing uses
// the rest any more.
void find_half_products(FnCg* c) {
    auto made_by = [&](Operand o, u8 op) {
        const Inst* x = is_value(o) ? &c->insts[op_payload(o) - 1] : nullptr;
        return x && x->op == op ? x : nullptr;
    };
    for (u32 i = c->f->arg_count; i < c->f->inst_count; i++) {
        const Inst& cut = c->insts[i];
        if (cut.op != OP_TRUNC || cut.b != T_I128 || cut.type != T_I64) continue;
        const Inst* shift = made_by(cut.a, OP_LSHR);
        if (!shift) shift = made_by(cut.a, OP_ASHR);
        i64 value = 0;
        if (shift && (!small_i128(c->m, shift->b, &value) || value != 64)) continue;
        const Inst* product = made_by(shift ? shift->a : cut.a, OP_MUL);
        if (!product) continue;
        for (u8 widen = OP_ZEXT; widen <= OP_SEXT; widen++) {
            auto narrow = [&](Operand o) -> Operand {
                if (small_i128(c->m, o, &value)) return widen == OP_SEXT || value >= 0 ? op_imm(value) : 0;
                const Inst* x = made_by(o, widen);
                return x && x->b == T_I64 ? x->a : 0;
            };
            const Operand x = narrow(product->a), y = narrow(product->b);
            if (!x || !y) continue;
            Inst& half = const_cast<Inst&>(cut);
            half.op = OP_MUL;
            half.flags = !shift ? u16{0} : widen == OP_ZEXT ? MUL_HIGH : MUL_HIGH_SIGNED;
            half.a = x;
            half.b = y;
            break;
        }
    }
}

// By block: the head of the innermost loop it is in, and by head that of the loop around it; NO_BLOCK where there is none.
struct LoopHeads { u32 *head, *outer; };

// Once the blocks are in an order. False when there is no loop.
bool find_heads(FnCg* c, LoopHeads* loops) {
    const u32 n = c->f->block_count;
    bool any = false;
    for (u32 k = 0; k < c->order_count && !any; k++) {
        visit_successors(c, terminator(c, c->order[k]), [&](u32 to) { any |= c->position[to] <= k; });
    }
    if (!any) return false;
    *loops = {push_array<u32>(c->scratch, n), push_array<u32>(c->scratch, n)};
    memset(loops->head, 0xFF, u64{n} * 4);
    memset(loops->outer, 0xFF, u64{n} * 4);
    u32* first_pred = push_array_zero<u32>(c->scratch, u64{n} + 2);
    for (u32 b = 0; b < n; b++) first_pred[b + 2] = first_pred[b + 1] + c->pred_count[b];
    u32* preds = push_array<u32>(c->scratch, u64{first_pred[n + 1]} + 1);
    for (u32 k = 0; k < c->order_count; k++) {
        visit_successors(c, terminator(c, c->order[k]), [&](u32 to) { preds[first_pred[to + 1]++] = c->order[k]; });
    }
    Array<u32> work = {};
    work.init(c->scratch);
    // (Inner loops first: a block that is in one stands for all of it.)
    for (u32 k = c->order_count; k-- > 0;) {
        const u32 head = c->order[k];
        auto add_preds = [&](u32 of) {
            for (u32 e = first_pred[of]; e < first_pred[of + 1]; e++) {
                if (c->position[preds[e]] >= k) work.push(preds[e]);
            }
        };
        add_preds(head);
        if (!work.count) continue;
        while (work.count) {
            u32 b = work.pop();
            if (loops->head[b] != NO_BLOCK) {
                b = loops->head[b];
                while (loops->outer[b] != NO_BLOCK) b = loops->outer[b];
                if (b == head) continue;
                loops->outer[b] = head;
            } else {
                loops->head[b] = head;
                if (b == head) continue;
            }
            add_preds(b);
        }
        loops->head[head] = head;
    }
    return true;
}

// Reverse postorder: every block after what leads to it, but for the edges that close loops. Of two ways to go on, the one
// that stays in a loop comes next, so that a loop is one piece of code, and one that ends the program comes last.
void order_blocks(FnCg* c) {
    u32 n = c->f->block_count;
    c->order = push_array<u32>(c->scratch, n);
    c->position = push_array<u32>(c->scratch, n);
    c->pred_count = push_array_zero<u32>(c->scratch, n);
    c->block_flags = push_array_zero<u8>(c->scratch, n);
    c->block_start = push_array_zero<u32>(c->scratch, n);
    memset(c->position, 0xFF, u64{n} * 4);
    struct Visit { u32 block, next, first, count; };
    Temp temp = temp_begin(c->scratch);
    Visit* stack = push_array<Visit>(c->scratch, n);
    Array<u32> successors = {};
    successors.init(c->scratch);
    u8* seen = push_array_zero<u8>(c->scratch, n);
    LoopHeads loops = {};
    // Whether `to` is better not written right after `block`.
    auto leaves = [&](u32 block, u32 to) {
        if (terminator(c, to).op == OP_UNREACHABLE) return true;
        if (!loops.head || loops.head[block] == NO_BLOCK) return false;
        u32 around = loops.head[to];
        while (around != NO_BLOCK && around != loops.head[block]) around = loops.outer[around];
        return around == NO_BLOCK;
    };
    u32 depth = 0, done = n;
    bool again = false;
    auto enter = [&](u32 block) {
        seen[block] = 1;
        u32 first = successors.count;
        const Inst& t = terminator(c, block);
        // (Visited last to first, so the first successor comes straight after its block when it can.)
        visit_successors(c, t, [&](u32 to) {
            successors.push(to);
            if (again) return;
            c->pred_count[to]++;
            // (A pad's phis are given their values before the call that may end there is made.)
            if (t.op == OP_INDIRECTBR || t.op == OP_CATCHSWITCH || t.op == OP_CLEANUPRET || (t.op == OP_INVOKE && successors.count > first + 1)) c->block_flags[to] |= BF_SHADOW;
        });
        // (One whose condition is known has only one.)
        if (t.op == OP_CONDBR && successors.count == first + 2 && leaves(block, successors[first]) && !leaves(block, successors[first + 1])) std::swap(successors[first], successors[first + 1]);
        stack[depth++] = Visit{block, successors.count - first, first, successors.count - first};
    };
    auto walk = [&]() {
        done = n;
        enter(0);
        while (depth) {
            Visit* v = &stack[depth - 1];
            if (v->next == 0) {
                c->order[--done] = v->block;
                successors.truncate(v->first);
                depth--;
                continue;
            }
            u32 to = successors[v->first + --v->next];
            if (!seen[to]) enter(to);
        }
        c->order_count = n - done;
        memmove(c->order, c->order + done, u64{c->order_count} * 4);
        for (u32 k = 0; k < c->order_count; k++) c->position[c->order[k]] = k;
    };
    walk();
    if (find_heads(c, &loops)) {
        again = true;
        memset(seen, 0, n);
        walk();
    }
    temp_end(temp);
}

struct Analysis {
    FnCg* c;
    Array<Loop> loops;
    u32* address_uses;  // by instruction: how many of its uses are as the address of a load or store
    u32* lane_uses;     // by instruction, a vector load: how many read some of its lanes from memory if they can
    u32* only_user;     // by instruction: the last instruction seen to use it (its only one when uses is 1), or ~0 when that one
                        // was dropped: another is left, and which is not known
    u8* index_depth;    // by instruction: how many registers the addresses it is folded into take for their indexes
    Array<VarUse> var_uses;
    bool exact;         // where values are live is found to the instruction
    u32* access_type;   // by alloca: the type it is loaded and stored as; ~0: not only loaded and stored whole
};

void find_loops(Analysis* an) {
    FnCg* c = an->c;
    an->loops.init(c->scratch);
    for (u32 k = 0; k < c->order_count; k++) {
        visit_successors(c, terminator(c, c->order[k]), [&](u32 to) {
            u32 head = c->position[to];
            if (head > k) return;
            for (Loop& loop : an->loops) {
                if (loop.first == head) {
                    loop.last = k;  // (k only grows)
                    return;
                }
            }
            an->loops.push(Loop{head, k});
        });
    }
}

// Puts the blocks of each funclet together. A loop is then the blocks it had of the part its head is
// in: what is only used in one part is not touched while another runs.
void separate_parts(Analysis* an) {
    FnCg* c = an->c;
    Temp temp = temp_begin(c->scratch);
    u32* before = push_array<u32>(c->scratch, c->order_count);
    memcpy(before, c->order, u64{c->order_count} * 4);
    u32 at = 0;
    for (u32 p = 0; p < c->parts.count; p++) c->parts[p].last = 0;
    for (u32 k = 0; k < c->order_count; k++) c->parts[c->part_of[before[k]]].last++;
    for (FnPart& part : c->parts) {
        part.first = at;
        at += part.last;
        part.last = part.first;
    }
    for (u32 k = 0; k < c->order_count; k++) {
        u32 to = c->parts[c->part_of[before[k]]].last++;
        c->order[to] = before[k];
        c->position[before[k]] = to;
    }
    for (Loop& loop : an->loops) {
        u32 head = before[loop.first], last = loop.last;
        while (c->part_of[before[last]] != c->part_of[head]) last--;
        loop = Loop{c->position[head], c->position[before[last]]};
    }
    temp_end(temp);
}

void find_loop_depths(Analysis* an) {
    FnCg* c = an->c;
    c->loop_depth = push_array_zero<u32>(c->scratch, u64{c->order_count} + 1);
    for (const Loop& loop : an->loops) {
        c->loop_depth[loop.first]++;
        c->loop_depth[loop.last + 1]--;
    }
    for (u32 k = 1; k < c->order_count; k++) c->loop_depth[k] += c->loop_depth[k - 1];
    if (c->m->fn_attrs[c->m->symbols[c->f->symbol].attrs].flags & FA_OPTNONE) return;
    // The last loop to start before a place is the innermost there, if it has not ended.
    Temp temp = temp_begin(c->scratch);
    u32* starts = push_array_zero<u32>(c->scratch, u64{c->order_count} + 1);  // by position: how many loops start before it
    for (const Loop& loop : an->loops) starts[loop.first + 1] = 1;
    for (u32 k = 1; k <= c->order_count; k++) starts[k] += starts[k - 1];
    for (const Loop& loop : an->loops) {
        if (starts[loop.last + 1] == starts[loop.first + 1]) c->block_flags[c->order[loop.first]] |= BF_LOOP;
    }
    temp_end(temp);
}

// The compile-time distance `inst` (a ptradd or getelementptr) moves its base by, and its one index
// that is not constant with its scale. False when it has more, or one that is not 64 bits.
bool address_parts(FnCg* c, const Inst& inst, Operand* base, Operand* index, u64* scale, i64* disp) {
    *index = 0;
    *scale = 1;
    *disp = 0;
    if (inst.op == OP_PTRADD) {
        *base = inst.a;
        if (const_int(c, inst.b, inst.type, disp)) return true;
        *index = inst.b;
        return type_info(c, inst.type).bits == 64;
    }
    const u32* x = c->extra + inst.a;
    *base = x[0];
    TypeId t = inst.type;
    for (u32 k = 0; k < inst.b; k++) {
        TypeId index_type = x[1 + 2 * k];
        Operand o = x[2 + 2 * k];
        i64 v = 0;
        bool constant = const_int(c, o, index_type, &v);
        if (k > 0 && c->m->types[t].kind == TY_STRUCT) {
            *disp += static_cast<i64>(type_member_offset(c->m, t, static_cast<u64>(v)));
            t = type_member(c->m, t, static_cast<u64>(v));
            continue;
        }
        u64 step = 0;
        if (k == 0) {
            step = type_size(c->m, t);
        } else {
            bool vector = c->m->types[t].kind == TY_VECTOR;
            t = c->m->types[t].elem;
            step = vector ? type_store_size(c->m, t) : type_size(c->m, t);
        }
        if (constant) {
            *disp += v * static_cast<i64>(step);
        } else {
            if (*index || type_info(c, index_type).bits != 64) return false;
            *index = o;
            *scale = step;
        }
    }
    return true;
}

void count_uses(Analysis* an) {
    FnCg* c = an->c;
    for (u32 k = 0; k < c->order_count; k++) {
        u32 block = c->order[k];
        const Block& b = c->blocks[block];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            const Inst& inst = inst_at(c, i);
            if (inst.op == OP_PHI) {
                c->values[i].flags |= VF_CROSS;
                const u32* x = c->extra + inst.a;
                for (u32 e = 0; e < inst.b; e++) {
                    if (!is_value(x[2 * e]) || c->position[x[2 * e + 1]] == ~0u) continue;
                    u32 v = op_payload(x[2 * e]) - 1;
                    c->values[v].uses++;
                    an->only_user[v] = i;
                    an->access_type[v] = ~0u;
                    if (c->block_of[v] != x[2 * e + 1]) c->values[v].flags |= VF_CROSS;
                }
                continue;
            }
            visit_uses(c, inst, [&](Operand o, UseKind kind) {
                if (!is_value(o)) return;
                u32 v = op_payload(o) - 1;
                c->values[v].uses++;
                an->only_user[v] = i;
                if (kind == USE_ADDRESS) an->address_uses[v]++;
                if (c->block_of[v] != block) c->values[v].flags |= VF_CROSS;
                if (inst_at(c, v).op != OP_ALLOCA) return;
                // A variable that is only read and written whole, always as one kind of scalar.
                if (kind != USE_ADDRESS || (inst.op != OP_LOAD && inst.op != OP_STORE) || (inst.flags & (MEM_VOLATILE | MEM_ORDER | MEM_GS | MEM_FS))) {
                    an->access_type[v] = ~0u;
                } else if (an->access_type[v] == 0) {
                    an->access_type[v] = inst.type;
                } else if (an->access_type[v] != ~0u && an->access_type[v] != inst.type) {
                    const TyInfo& was = type_info(c, an->access_type[v]);
                    const TyInfo& now = type_info(c, inst.type);
                    if (was.cls != now.cls || was.store != now.store || was.bits != now.bits) an->access_type[v] = ~0u;
                }
            });
        }
    }
}

bool constant_alloca(FnCg* c, const Inst& inst) {
    i64 n = 0;
    return !inst.a || const_int(c, inst.a, inst.b, &n);
}

// What a load may not be moved past.
bool may_write(const Inst& inst) {
    return inst.op == OP_STORE || inst.op == OP_CALL || inst.op == OP_INVOKE || inst.op == OP_ATOMICRMW || inst.op == OP_CMPXCHG || inst.op == OP_FENCE || inst.op == OP_VA_ARG ||
           (inst.op == OP_LOAD && (inst.flags & (MEM_VOLATILE | MEM_ORDER)));
}

// Where a value that waits for its one use is generated.
u32 generated_at(const Analysis* an, u32 i) {
    while (an->c->values[i].flags & VF_DEFERRED) i = an->only_user[i];
    return i;
}

constexpr u32 FAR = 16;  // instructions that something may be moved down

// Whether `i` is an `and` of which only one compare wants to know whether it is zero: that can be a `test`.
bool only_tested(const Analysis* an, u32 i) {
    FnCg* c = an->c;
    const Inst& inst = inst_at(c, i);
    const Value& v = c->values[i];
    if (inst.op != OP_AND || v.uses != 1 || (v.flags & VF_CROSS) || v.cls != C_GPR || is_vector(c, inst.type)) return false;
    const u32 bits = type_info(c, inst.type).bits;
    const Inst& user = inst_at(c, an->only_user[i]);
    i64 zero = 1;
    return user.op == OP_ICMP && user.type == inst.type && (user.sub == P_EQ || user.sub == P_NE) && user.a == op_value(i + 1) && const_int(c, user.b, inst.type, &zero) && zero == 0 &&
           (bits == 8 || bits == 16 || bits == 32 || bits == 64) && generated_at(an, i) == i && generated_at(an, an->only_user[i]) - i <= FAR;
}

// Whether an instruction on whole vectors is one of the processor's that takes `o` from memory, if that is aligned.
bool reads_vector(FnCg* c, const Inst& user, Operand o) {
    switch (user.op) {
        case OP_ADD: case OP_AND: case OP_OR: case OP_XOR: case OP_FADD: case OP_FMUL: return true;
        case OP_MUL: return vec_info(c, user.type).bits == 16;
        case OP_SUB: case OP_FSUB: case OP_FDIV: return user.b == o;
        default: return false;
    }
}

constexpr u32 FAR_FOR_LANES = 48;

// Whether all that use vector load `i` read their lanes from memory themselves.
bool lanes_from_memory(const Analysis* an, u32 i, u32 written) {
    FnCg* c = an->c;
    const Inst& load = inst_at(c, i);
    const u32 at = an->only_user[i];
    return an->lane_uses[i] == c->values[i].uses && at <= written && at - i <= FAR_FOR_LANES && !(load.flags & (MEM_VOLATILE | MEM_ORDER)) &&
           (is_value(load.a) ? inst_at(c, op_payload(load.a) - 1).op != OP_ALLOCA : op_kind(load.a) == OPK_GLOBAL && symbol_is_plain(c, op_payload(load.a)));
}

// Whether load `i` can be part of the instruction that uses its value: one with a form that reads memory,
// not far, with nothing before it that writes any.
bool used_from_memory(const Analysis* an, u32 i, u32 written) {
    FnCg* c = an->c;
    const Inst& load = inst_at(c, i);
    const u32 by = an->only_user[i], at = generated_at(an, by);
    if (at > written || at - i > FAR || (load.flags & (MEM_VOLATILE | MEM_ORDER)) || (is_value(load.a) && inst_at(c, op_payload(load.a) - 1).op == OP_ALLOCA)) return false;
    const Inst& user = inst_at(c, by);
    const TyInfo& ti = type_info(c, load.type);
    if ((ti.cls != C_GPR && ti.cls != C_XMM) || is_mask(ti)) return false;
    if (c->values[i].size != ti.size) return false;  // (wanted wider than it is in memory)
    if (ti.kind == TY_VECTOR) return is_aligned_16(c, load) && reads_vector(c, user, op_value(i + 1));
    // (What a store adds to in memory, or what it adds.)
    if ((c->values[by].flags & VF_DEFERRED) && inst_at(c, an->only_user[by]).op == OP_STORE) return c->values[i].flags & VF_DEFERRED;
    const Operand other = user.op != OP_SEXT && user.a == op_value(i + 1) ? user.b : user.a;
    i32 imm = 0;
    // (`test` takes a byte of memory and a constant.)
    if (user.op == OP_AND && (c->values[by].flags & VF_DEFERRED) && const_i32(c, other, load.type, &imm)) return imm >= 0 && imm <= 255;
    switch (user.op) {
        case OP_ICMP: return ti.bits == 8 || ti.bits == 16 || ti.bits == 32 || ti.bits == 64;
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_AND: case OP_OR: case OP_XOR:
            return (ti.bits == 32 || ti.bits == 64) && !const_i32(c, other, load.type, &imm) && (user.op != OP_SUB || user.b == op_value(i + 1));
        case OP_SEXT: return (ti.bits == 8 || ti.bits == 16 || ti.bits == 32) && type_info(c, user.type).cls == C_GPR;
        case OP_FCMP: case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: return ti.kind != TY_HALF;
        // (Of a virtual function, say. One that is left for good has nothing to keep an address in by then.)
        case OP_CALL: case OP_INVOKE:
            return reinterpret_cast<const CallWords*>(c->extra + user.a)->callee == op_value(i + 1) && (user.op == OP_INVOKE || user.sub != TAIL_MUSTTAIL);
        default: return false;
    }
}

// Whether store `at` writes back what was there with something added, or the like, which one instruction does; and marks it
// and the load. (Nothing between the load and the store writes memory.)
void find_update(Analysis* an, u32 at) {
    FnCg* c = an->c;
    const Inst& store = inst_at(c, at);
    if ((store.flags & (MEM_VOLATILE | MEM_ORDER)) || !is_value(store.a) || !is_value(store.b) || inst_at(c, op_payload(store.b) - 1).op == OP_ALLOCA) return;
    const u32 by = op_payload(store.a) - 1;
    const Inst& made = inst_at(c, by);
    if (made.op != OP_ADD && made.op != OP_SUB && made.op != OP_AND && made.op != OP_OR && made.op != OP_XOR) return;
    const u32 bits = type_info(c, made.type).bits;
    if (is_vector(c, made.type) || (bits != 8 && bits != 16 && bits != 32 && bits != 64) || c->values[by].uses != 1 || (c->values[by].flags & VF_CROSS)) return;
    for (const Operand o : {made.a, made.op == OP_SUB ? made.a : made.b}) {
        if (!is_value(o)) continue;
        const u32 from = op_payload(o) - 1;
        const Inst& load = inst_at(c, from);
        if (load.op != OP_LOAD || load.a != store.b || load.type != store.type || c->values[from].uses != 1 || (c->values[from].flags & VF_CROSS) || at - from > FAR ||
            ((load.flags ^ store.flags) & (MEM_GS | MEM_FS)) || (load.flags & (MEM_VOLATILE | MEM_ORDER))) continue;
        bool written = false;
        for (u32 i = from + 1; i < at; i++) written |= may_write(inst_at(c, i));
        if (written) continue;
        c->values[by].flags |= VF_DEFERRED;
        c->values[from].flags |= VF_DEFERRED;
        an->only_user[by] = at;  // (which may have been another that is dropped)
        an->only_user[from] = by;
        return;
    }
}

// Whether all that is asked about what atomic `i` finds is whether it leaves a zero, right after it.
bool only_zero_asked(const Analysis* an, u32 i, u32 touched) {
    FnCg* c = an->c;
    const Inst& inst = inst_at(c, i);
    const Value& v = c->values[i];
    if (inst.op != OP_ATOMICRMW || (inst.sub != RMW_ADD && inst.sub != RMW_SUB) || v.uses != 1 || (v.flags & VF_CROSS) || v.cls != C_GPR) return false;
    const u32 bits = type_info(c, inst.type).bits;
    const u32 by = an->only_user[i];
    const Inst& compare = inst_at(c, by);
    i64 step = 0, was = 0;
    if (compare.op != OP_ICMP || (compare.sub != P_EQ && compare.sub != P_NE) || compare.a != op_value(i + 1) || (bits != 8 && bits != 16 && bits != 32 && bits != 64)) return false;
    if (!const_int(c, inst.b, inst.type, &step) || !const_int(c, compare.b, inst.type, &was)) return false;
    const u64 left = inst.sub == RMW_ADD ? static_cast<u64>(was) + static_cast<u64>(step) : static_cast<u64>(was) - static_cast<u64>(step);
    const u32 at = generated_at(an, by);
    return (left << (64 - bits)) == 0 && at < touched && at - i <= FAR;
}

// Backwards over the function, so that an instruction is seen after everything that uses it (but
// for phis): drops what nothing uses, and folds addresses into what loads and stores through them.
void fold_addresses(Analysis* an) {
    FnCg* c = an->c;
    for (u32 k = c->order_count; k-- > 0;) {
        const Block& b = c->blocks[c->order[k]];
        u32 written = ~0u;  // the next instruction that may write memory
        u32 touched = ~0u;  // and that may read it
        for (u32 i = b.first_inst + b.inst_count; i-- > b.first_inst;) {
            const Inst& inst = inst_at(c, i);
            Value* v = &c->values[i];
            if (an->only_user[i] != ~0u && only_zero_asked(an, i, touched)) v->flags |= VF_DEFERRED;
            if (may_write(inst)) written = i;
            if (written == i || inst.op == OP_LOAD) touched = i;
            if (inst.op == OP_STORE) find_update(an, i);
            if (const Operand vector = v->uses ? lanes_read(c, inst) : 0; is_value(vector)) an->lane_uses[op_payload(vector) - 1]++;
            if (inst.op == OP_LOAD && an->lane_uses[i] && !(v->flags & VF_CROSS) && lanes_from_memory(an, i, written)) {
                v->flags |= VF_DEFERRED;
            } else if (inst.op == OP_LOAD && v->uses == 1 && an->only_user[i] != ~0u && !(v->flags & VF_CROSS) && used_from_memory(an, i, written)) {
                v->flags |= VF_DEFERRED;
                if (is_value(inst.a)) an->index_depth[op_payload(inst.a) - 1] = 1;  // (the instruction has another operand to keep in a register)
            }
            if (v->uses == 0 && removable(inst)) {
                v->flags |= VF_DEAD;
                if (inst.op == OP_PHI) continue;  // (what it would have been given stays, as used in vain)
                visit_uses(c, inst, [&](Operand o, UseKind kind) {
                    if (!is_value(o)) return;
                    const u32 used = op_payload(o) - 1;
                    c->values[used].uses--;
                    if (an->only_user[used] == i) an->only_user[used] = ~0u;
                    if (kind == USE_ADDRESS) an->address_uses[used]--;
                });
                continue;
            }
            if (an->only_user[i] != ~0u && only_tested(an, i)) {
                v->flags |= VF_DEFERRED;
                continue;
            }
            if ((inst.op == OP_ICMP || inst.op == OP_FCMP) && v->uses == 1 && an->only_user[i] != ~0u && !(v->flags & VF_CROSS) && !is_vector(c, inst.type)) {
                const Inst& user = inst_at(c, an->only_user[i]);
                if (user.op == OP_CONDBR || (user.op == OP_SELECT && user.a == op_value(i + 1))) v->flags |= VF_DEFERRED;
                continue;
            }
            if (i64 by = 0; (inst.op == OP_SHL || inst.op == OP_LSHR || inst.op == OP_ASHR) && !const_int(c, inst.b, inst.type, &by)) c->block_flags[c->order[k]] |= BF_SHIFTS;
            if (inst.op != OP_PTRADD && inst.op != OP_GEP) continue;
            Operand base = 0, index = 0;
            u64 scale = 0;
            i64 disp = 0;
            if (!address_parts(c, inst, &base, &index, &scale, &disp) || disp != static_cast<i32>(disp)) continue;
            // (In other blocks too when it is a constant distance from a value: that value is then needed
            // there instead, and often is for more than this address. An argument would be loaded each time.)
            bool elsewhere = v->flags & VF_CROSS;
            u8 from = is_value(base) ? inst_at(c, op_payload(base) - 1).op : u8{OP_ALLOCA};
            bool in_use = v->uses == an->address_uses[i] && (!elsewhere || (!index && from != OP_ALLOCA && from != OP_ARG));
            if (index && (!in_use || (scale != 1 && scale != 2 && scale != 4 && scale != 8))) continue;
            if (!is_value(base) && op_kind(base) != OPK_GLOBAL) continue;
            if (!in_use && is_value(base)) continue;  // (lazy_addresses looks again, with the allocas known)
            if (op_kind(base) == OPK_GLOBAL && !symbol_is_plain(c, op_payload(base))) continue;
            // (An address made of many would want more registers at once than there are.)
            constexpr u32 MOST_INDEXES = 2;
            u32 indexes = an->index_depth[i] + (index != 0);
            if (indexes > MOST_INDEXES) continue;
            if (in_use && is_value(base)) an->index_depth[op_payload(base) - 1] = max_of(an->index_depth[op_payload(base) - 1], static_cast<u8>(indexes));
            v->flags |= in_use ? VF_FOLDED : VF_LAZY;
            u8 log2 = scale == 8 ? 3 : scale == 4 ? 2 : scale == 2 ? 1 : 0;
            v->var = c->folds.push(Fold{base, index, static_cast<i32>(disp), index ? log2 : u8{0}, {}});
            if (!in_use) continue;
            // Its uses are now uses of what it is made of.
            if (is_value(base)) {
                c->values[op_payload(base) - 1].uses += v->uses - 1;
                if (elsewhere) c->values[op_payload(base) - 1].flags |= VF_CROSS;
                an->address_uses[op_payload(base) - 1] += v->uses;
            }
            if (index && is_value(index)) c->values[op_payload(index) - 1].uses += v->uses - 1;
        }
    }
}

// Forward: a constant distance from a stack slot (or from such an address) needs no register at
// all, wherever it is used.
void lazy_addresses(Analysis* an) {
    FnCg* c = an->c;
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            const Inst& inst = inst_at(c, i);
            Value* v = &c->values[i];
            if ((inst.op != OP_PTRADD && inst.op != OP_GEP) || (v->flags & (VF_DEAD | VF_FOLDED | VF_LAZY)) || v->cls != C_GPR) continue;
            Operand base = 0, index = 0;
            u64 scale = 0;
            i64 disp = 0;
            if (!address_parts(c, inst, &base, &index, &scale, &disp) || index || !is_value(base)) continue;
            const Value& from = c->values[op_payload(base) - 1];
            if (!(from.flags & VF_LAZY)) continue;
            if (from.var) {
                const Fold inner = c->folds[from.var];
                disp += inner.disp;
                base = inner.base;
            }
            if (disp != static_cast<i32>(disp)) continue;
            v->flags |= VF_LAZY;
            v->var = c->folds.push(Fold{base, 0, static_cast<i32>(disp), 0, {}});
        }
    }
}

// Every alloca: a variable of its own, or a place in the frame.
void place_allocas(Analysis* an) {
    FnCg* c = an->c;
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            const Inst& inst = inst_at(c, i);
            Value* v = &c->values[i];
            if (inst.op != OP_ALLOCA || (v->flags & VF_DEAD)) continue;
            i64 n = 1;
            // (What a funclet allocates is gone when it returns: a place in the frame does, outside loops.)
            bool once = k == 0 || (c->part_of && c->part_of[c->order[k]] && c->loop_depth[k] == 0);
            if (!constant_alloca(c, inst) || (inst.a && (const_int(c, inst.a, inst.b, &n), !once))) {
                c->dynamic_stack = true;
                continue;
            }
            u64 size = type_size(c->m, inst.type) * static_cast<u64>(n);
            u32 align = (inst.flags & MEM_ALIGN) ? 1u << ((inst.flags & MEM_ALIGN) - 1) : static_cast<u32>(type_align(c->m, inst.type));
            u32 access = an->access_type[i];
            if (access != ~0u && access != 0 && !c->returns_twice) {
                const TyInfo& ti = type_info(c, access);
                if (ti.cls != C_MEM && ti.store <= size && ti.kind != TY_HALF) {
                    Var var = {};
                    var.inst = i;
                    var.reg = NO_REG;
                    var.cls = ti.cls;
                    var.size = ti.size;
                    var.is_alloca = 1;
                    var.slot = NO_SLOT;
                    var.first = ~0u;
                    var.type = access;
                    var.part = NO_PART;
                    v->var = c->vars.push(var);
                    continue;
                }
            }
            if (size > 0x7FFF0000 || c->frame_size + size > 0x7FFF0000) {
                cg_fail(c, "a stack frame of more than 2 GB");
                return;
            }
            if (align > 16) {
                // The frame is aligned to 16: room to find an aligned address in, which is then a value
                // like any other.
                v->flags |= VF_CROSS;
                c->overaligned.push(Overaligned{i, frame_alloc(c, static_cast<u32>(size) + align, 16), align});
            } else {
                v->flags |= VF_LAZY;
                v->slot = frame_alloc(c, max_of<u32>(static_cast<u32>(size), 1), max_of<u32>(align, size >= 16 ? 16u : 1u));
            }
        }
    }
}

// The operand whose register an instruction would like for its result.
Operand first_operand(FnCg* c, const Inst& inst) {
    if (inst.op == OP_SELECT) return c->extra[inst.b];
    // (Of two that may change places, not the one that is there for longer: "mask & (n + 1)".)
    const bool swaps = inst.op == OP_ADD || inst.op == OP_MUL || inst.op == OP_AND || inst.op == OP_OR || inst.op == OP_XOR || inst.op == OP_FADD || inst.op == OP_FMUL;
    if (swaps && is_value(inst.a) && is_value(inst.b) && !is_vector(c, inst.type)) {
        const Value& x = *value_of(c, inst.a);
        const Value& y = *value_of(c, inst.b);
        if ((x.flags & VF_CROSS) && c->insts[op_payload(inst.a) - 1].op != OP_PHI && y.uses == 1 && !(y.flags & (VF_CROSS | VF_DEFERRED))) return inst.b;
    }
    if (inst.op == OP_PTRADD || inst.op == OP_FREEZE || (inst.op >= OP_ADD && inst.op <= OP_BITCAST)) return inst.a;
    return 0;
}

// Whether the result is made in the register of the first operand: any other costs a move.
bool made_in_place(FnCg* c, const Inst& inst) {
    if (inst.op < OP_ADD || inst.op > OP_FDIV || is_vector(c, inst.type)) return false;
    return inst.op < OP_UDIV || inst.op > OP_SREM;
}

// How many general registers the temporaries of each block want at once, and in the upper half how many xmm registers.
void count_temporaries(FnCg* c, const u32* last_use) {
    c->temporaries = push_array<u32>(c->scratch, c->order_count);
    Temp temp = temp_begin(c->scratch);
    u32* ends[2] = {push_array_zero<u32>(c->scratch, c->f->inst_count), push_array_zero<u32>(c->scratch, c->f->inst_count)};
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        u32 live[2] = {}, most[2] = {};
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            for (u32 n = 0; n < 2; n++) live[n] -= ends[n][i];
            if (last_use[i] <= i) continue;  // (a use in the block comes later; one of a value with none is 0)
            const u32 n = c->values[i].cls == C_XMM;
            ends[n][last_use[i]]++;
            most[n] = max_of(most[n], ++live[n]);
        }
        c->temporaries[k] = min_of(most[0], 0xFFFFu) | min_of(most[1], 0xFFFFu) << 16;
    }
    temp_end(temp);
}

// A variable for every value with a home, and the blocks and weight of each variable.
void find_live_ranges(Analysis* an) {
    FnCg* c = an->c;
    bool passed = false;  // a use where unwinding passes a catchswitch: in any funclet that ends there
    // (Not where the phis of a block of the same part are written early. A pad's belong to several parts.)
    an->exact = true;
    for (u32 k = 0; k < c->order_count; k++) an->exact &= terminator(c, c->order[k]).op != OP_INDIRECTBR;
    u32 after = 0;  // 1 for a use after an invoke, by what the block it goes on to is given
    an->var_uses.init(c->scratch);
    auto weigh = [&](u32 var, u32 position) {
        Var* v = &c->vars[var];
        v->first = min_of(v->first, position);
        v->last = max_of(v->last, position);
        v->weight += 1u << (3 * min_of(c->loop_depth[position], 6u));
        u32 part = c->part_of ? c->part_of[c->order[position]] : 0;
        v->part = v->part == NO_PART || v->part == part ? part : SEVERAL_PARTS;
        if (passed) v->part = SEVERAL_PARTS;
    };
    auto touch = [&](u32 var, u32 position, u32 at, u32 other) {
        weigh(var, position);
        if (an->exact && !c->vars[var].is_alloca) an->var_uses.push(VarUse{var, position, at + after, other});
    };
    auto add = [&](u32 i, u32 position, bool only_wanted) {
        Value* v = &c->values[i];
        if (!(v->flags & VF_CROSS || only_wanted) || (v->flags & (VF_DEAD | VF_LAZY | VF_FOLDED)) || (v->cls != C_GPR && v->cls != C_XMM) || v->var) return;
        Var var = {};
        var.inst = i;
        var.reg = NO_REG;
        var.cls = v->cls;
        var.size = v->size;
        var.slot = NO_SLOT;
        var.first = var.last = position;
        var.type = inst_result_type(c->m, c->f, &inst_at(c, i));
        var.part = i < c->f->arg_count ? 0 : NO_PART;  // (an argument arrives in the function itself, wherever it is used)
        var.only_wanted = only_wanted;
        v->var = c->vars.push(var);
    };
    // The last use of a value, as below: a folded address is a use of its parts, and another name for a register one of that.
    u32* last_seen = an->exact ? push_array_zero<u32>(c->scratch, c->f->inst_count) : nullptr;
    auto see = [&](auto& self, Operand o, u32 at) -> void {
        if (!is_value(o)) return;
        const Value& v = *value_of(c, o);
        if (v.flags & (VF_FOLDED | VF_LAZY)) {
            if (!v.var) return;
            const Fold fold = c->folds[v.var];
            self(self, fold.base, at);
            self(self, fold.index, at);
            return;
        }
        last_seen[op_payload(o) - 1] = max_of(last_seen[op_payload(o) - 1], at);
        const Inst& made = inst_at(c, op_payload(o) - 1);
        if ((made.op == OP_TRUNC || made.op == OP_ZEXT) && !(v.flags & VF_CROSS)) self(self, made.a, at);
    };
    // A value of one block that is needed after a call would be stored before it and loaded again.
    auto add_past_calls = [&](u32 position) {
        const Block& b = c->blocks[c->order[position]];
        const u32 end = b.first_inst + b.inst_count;
        u32 last_call = 0;
        for (u32 i = b.first_inst; i < end; i++) {
            if (is_plain_call(c, inst_at(c, i))) last_call = i;
        }
        if (!last_call) return;
        for (u32 i = b.first_inst; i < end; i++) {
            const Inst& inst = inst_at(c, i);
            if (inst.op == OP_PHI || (c->values[i].flags & (VF_DEAD | VF_FOLDED | VF_LAZY))) continue;
            const u32 at = generated_at(an, i);
            visit_uses(c, inst, [&](Operand o, UseKind) { see(see, o, at); });
        }
        u32 next_call = 0;
        auto look = [&](u32 i) {
            if (!next_call || last_seen[i] <= next_call || (c->values[i].flags & (VF_CROSS | VF_DEFERRED))) return;
            const u32 before = c->vars.count;
            add(i, position, true);
            if (c->vars.count != before) c->vars.last().past_a_call = true;
        };
        for (u32 i = last_call + 1; i-- > b.first_inst;) {
            look(i);
            if (is_plain_call(c, inst_at(c, i))) next_call = i;
        }
        for (u32 i = 0; position == 0 && i < c->f->arg_count; i++) look(i);
    };
    for (u32 i = 0; i < c->f->arg_count; i++) add(i, 0, false);
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) add(i, k, false);
        if (an->exact) add_past_calls(k);
    }
    // What a phi is given may be made where the phi is.
    for (u32 k = 0; k < c->order_count && an->exact; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count && inst_at(c, i).op == OP_PHI; i++) {
            const Inst& phi = inst_at(c, i);
            const u32* x = c->extra + phi.a;
            for (u32 e = 0; e < phi.b && c->values[i].var; e++) {
                if (!is_value(x[2 * e]) || c->position[x[2 * e + 1]] == ~0u) continue;
                const u32 from = op_payload(x[2 * e]) - 1;
                if (!(c->values[from].flags & (VF_CROSS | VF_DEFERRED))) add(from, c->position[x[2 * e + 1]], true);
            }
        }
    }
    // So may what such a value, or any other that has a register, is made from: "(n + 1) & mask".
    for (u32 n = 1; n < c->vars.count && an->exact; n++) {
        const Var v = c->vars[n];
        const Inst& inst = inst_at(c, v.inst);
        const Operand first = v.is_alloca || !made_in_place(c, inst) ? 0 : first_operand(c, inst);
        if (!is_value(first)) continue;
        const u32 from = op_payload(first) - 1;
        const Value& operand = c->values[from];
        const u8 op = inst_at(c, from).op;
        if (operand.uses != 1 || operand.cls != v.cls || (operand.flags & (VF_CROSS | VF_DEFERRED)) || op == OP_PHI || op == OP_ARG || op == OP_CALL) continue;
        add(from, c->position[c->block_of[from]], true);
    }
    // By instruction: where a temporary, which is a value without a variable, is used last.
    u32* last_use = an->exact && c->vars.count > 1 ? push_array_zero<u32>(c->scratch, c->f->inst_count) : nullptr;
    // The use of a folded address is a use of its parts.
    auto use = [&](auto& self, Operand o, u32 position, u32 at, u32 other) -> void {
        if (!is_value(o)) return;
        const Value& v = *value_of(c, o);
        if (v.flags & (VF_FOLDED | VF_LAZY)) {
            if (!v.var) return;
            const Fold fold = c->folds[v.var];
            self(self, fold.base, position, at, 0);
            self(self, fold.index, position, at, 0);
            return;
        }
        if (v.var) touch(v.var, position, at, other);
        else if (last_use && (v.cls == C_GPR || v.cls == C_XMM) && !(v.flags & VF_DEFERRED)) last_use[op_payload(o) - 1] = max_of(last_use[op_payload(o) - 1], at);
        // (What drops or adds the bits above a value may be another name for its register.)
        const Inst& made = inst_at(c, op_payload(o) - 1);
        if ((made.op == OP_TRUNC || made.op == OP_ZEXT) && !(v.flags & VF_CROSS) && an->exact) self(self, made.a, position, at, 0);
    };
    for (u32 k = 0; k < c->order_count; k++) {
        const Block& b = c->blocks[c->order[k]];
        for (u32 i = b.first_inst; i < b.first_inst + b.inst_count; i++) {
            const Inst& inst = inst_at(c, i);
            const Value& v = c->values[i];
            if (v.flags & VF_DEAD) continue;
            if (inst.op == OP_PHI) {
                const u32* x = c->extra + inst.a;
                for (u32 e = 0; e < inst.b; e++) {
                    u32 from = c->position[x[2 * e + 1]];
                    if (from == ~0u) continue;
                    const Block& source = c->blocks[x[2 * e + 1]];
                    const u32 at = source.first_inst + source.inst_count - 1;
                    if (v.var) weigh(v.var, from);  // (written at the end of each block it comes from)
                    passed = c->part_of && inst_at(c, at).op == OP_CATCHSWITCH;
                    after = inst_at(c, at).op == OP_INVOKE && reinterpret_cast<const CallWords*>(c->extra + inst_at(c, at).a)->normal == c->order[k];
                    use(use, x[2 * e], from, at, v.var);
                    passed = false;
                    after = 0;
                    // (What it comes from may choose its register first.)
                    if (an->exact && v.var && is_value(x[2 * e]) && !(value_of(c, x[2 * e])->flags & (VF_FOLDED | VF_LAZY))) {
                        an->var_uses.push(VarUse{v.var, k, b.first_inst, value_of(c, x[2 * e])->var});
                    }
                }
                if (v.var) touch(v.var, k, b.first_inst, 0);
                // (A catchswitch has no code: the funclets reached through it write what its phis are.)
                if (v.var && c->part_of && inst_at(c, b.first_inst + b.inst_count - 1).op == OP_CATCHSWITCH) c->vars[v.var].part = SEVERAL_PARTS;
                continue;
            }
            // (A folded address is not an instruction any more; what uses it counts.)
            if (v.flags & (VF_FOLDED | VF_LAZY)) continue;
            const bool value = v.var && !c->vars[v.var].is_alloca;
            const u32 first = value ? first_operand(c, inst) : 0;
            const u32 comes_from = is_value(first) && !(value_of(c, first)->flags & (VF_FOLDED | VF_LAZY)) ? value_of(c, first)->var : 0;
            if (value) touch(v.var, k, i, comes_from);
            // (A deferred compare or load is generated where it is used, in its own block.)
            const u32 at = generated_at(an, i);
            visit_uses(c, inst, [&](Operand o, UseKind) { use(use, o, k, at, value && o == first ? v.var : 0); });
        }
    }
    if (last_use) count_temporaries(c, last_use);
    // Live around the loops it is used in: a value made before a loop and used in it lives to the
    // loop's end; what a variable of the program holds may come from any round of any loop it is in.
    for (u32 n = 1; n < c->vars.count; n++) {
        Var* v = &c->vars[n];
        if (v->first == ~0u) v->first = v->last = 0;
        if (an->exact && !v->is_alloca) continue;
        for (bool changed = true; changed;) {
            changed = false;
            for (const Loop& loop : an->loops) {
                if (loop.first > v->last || loop.last < v->first) continue;
                if (v->is_alloca) {
                    if (loop.first < v->first) { v->first = loop.first; changed = true; }
                    if (loop.last > v->last) { v->last = loop.last; changed = true; }
                } else if (loop.first > v->first && loop.last > v->last) {
                    v->last = loop.last;
                    changed = true;
                }
            }
        }
    }
}

// Those without a register of their own have a place in the frame.
void place_vars(FnCg* c) {
    for (u32 k = 1; k < c->vars.count; k++) {
        Var* v = &c->vars[k];
        if (v->only_wanted || (v->reg != NO_REG && !v->doubled)) continue;
        if (!v->is_alloca && !v->doubled && v->inst < c->f->arg_count) continue;  // (gen_arguments finds one, when it needs any)
        v->slot = frame_alloc(c, max_of<u32>(v->size, 4), max_of<u32>(v->size, 4));
        if (!v->is_alloca) c->values[v->inst].slot = v->slot;
    }
}

// Whether operand `o` of type i1 has zeroes above it however it gets to where it is used, if the phis marked so have.
bool is_clean_flag(const FnCg* c, Operand o, u32 depth) {
    if (!is_value(o)) return op_kind(o) == OPK_IMM;
    const u32 at = op_payload(o) - 1;
    const Inst& inst = c->insts[at];
    switch (inst.op) {
        case OP_ICMP: case OP_FCMP: return true;
        case OP_AND: case OP_OR: case OP_XOR: return depth < 4 && is_clean_flag(c, inst.a, depth + 1) && is_clean_flag(c, inst.b, depth + 1);
        case OP_PHI: return (c->values[at].flags & VF_ZX) != 0;
        default: return false;
    }
}
// Phis of comparisons and of true and false.
void find_clean_flags(FnCg* c) {
    Array<u32> phis = {};
    phis.init(c->scratch);
    for (u32 b = 0; b < c->f->block_count; b++) {
        for (u32 i = c->blocks[b].first_inst; c->insts[i].op == OP_PHI; i++) {
            if (c->insts[i].type != T_I1) continue;
            phis.push(i);
            c->values[i].flags |= VF_ZX;
        }
    }
    for (bool changed = phis.count != 0; changed;) {
        changed = false;
        for (u32 i : phis) {
            if (!(c->values[i].flags & VF_ZX)) continue;
            bool clean = true;
            for (u32 k = 0; k < c->insts[i].b && clean; k++) clean = is_clean_flag(c, c->extra[c->insts[i].a + 2 * k], 0);
            if (clean) continue;
            c->values[i].flags &= static_cast<u8>(~VF_ZX);
            changed = true;
        }
    }
}

}  // namespace

void analyze(FnCg* c) {
    Analysis an = {};
    an.c = c;
    u32 n = c->f->inst_count;
    c->values = push_array_zero<Value>(c->scratch, n);
    c->block_of = push_array<u32>(c->scratch, n);
    an.address_uses = push_array_zero<u32>(c->scratch, n);
    an.only_user = push_array_zero<u32>(c->scratch, n);
    an.lane_uses = push_array_zero<u32>(c->scratch, n);
    an.index_depth = push_array_zero<u8>(c->scratch, n);
    an.access_type = push_array_zero<u32>(c->scratch, n);
    c->folds.init(c->scratch);
    c->folds.push(Fold{});
    c->vars.init(c->scratch);
    c->vars.push(Var{});
    c->overaligned.init(c->scratch);
    c->loop_consts.init(c->scratch);
    for (u32 i = 0; i < c->f->arg_count; i++) c->block_of[i] = 0;
    for (u32 b = 0; b < c->f->block_count; b++) {
        for (u32 k = 0; k < c->blocks[b].inst_count; k++) c->block_of[c->blocks[b].first_inst + k] = b;
    }
    for (u32 i = 0; i < n; i++) {
        Value* v = &c->values[i];
        const TyInfo& ti = type_info(c, inst_result_type(c->m, c->f, &c->insts[i]));
        v->cls = ti.cls;
        v->size = ti.size;
        v->reg = NO_REG;
        v->slot = NO_SLOT;
    }
    find_clean_flags(c);
    drop_widening(c);
    find_half_products(c);
    order_blocks(c);
    find_loops(&an);
    if (c->f->personality) find_parts(c);
    if (c->failed) return;
    if (c->parts.count) separate_parts(&an);
    find_loop_depths(&an);
    count_uses(&an);
    fold_addresses(&an);
    place_allocas(&an);
    if (c->failed) return;
    lazy_addresses(&an);
    find_live_ranges(&an);
    if (c->vars.count > 1 && !c->returns_twice) choose_registers(c, Slice<const VarUse>{an.var_uses.data, an.var_uses.count}, an.exact, Slice<const Loop>{an.loops.data, an.loops.count});
    place_vars(c);
}

}  // namespace uc::be
