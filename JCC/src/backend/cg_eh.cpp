// Exceptions: C++ ones (__CxxFrameHandler3) and structured ones (__C_specific_handler), as Windows
// x64 handles them. docs/backend/codegen.md describes the frame and the tables.
//
// The code between a cleanuppad or a C++ catchpad and its cleanupret or catchret is a funclet: a
// function of its own to the unwinder, which calls it with the frame of the function it belongs to in
// rdx. It has a prologue and an unwind entry, keeps that frame in rbp, and finds every variable where
// the function has it. So what a funclet and the function both use lives in the frame, never in a
// register (cg_analyze.cpp), and a register that only one of them uses needs no thought: each saves
// what it changes. An __except block is not a funclet: the unwinder goes on there in the function.
//
// Nothing is executed to enter a `try`. Each call that may throw has a state, a number the tables give
// for where it is, and a table of states says what to clean up in it and which other state is around
// it. States are numbered as LLVM's WinEHPrepare numbers them.
#include "backend/cg.h"

#include <bit>

namespace uc::be {

namespace {

// A catchswitch, a catchpad or a cleanuppad that is reached.
struct Pad {
    u32 block, inst;
    u8 op;
    bool numbered;
    i32 state;        // of a call that ends here (a catchswitch or a cleanuppad)
    i32 inside;       // of a call in a C++ catch block that nothing in the block handles
    u32 unwind;       // where what it does not handle goes: a block, or NO_BLOCK for the caller
    u32 parent;       // the pad it is in, or 0 (of a catchpad: its catchswitch)
    u32 first_from, next_from;  // the pads whose unwinding goes on to it, and the next that unwinds where this does
    u32 first_in, next_in;      // the pads inside it, and the next inside its parent
};
struct State {
    i32 outer;
    u32 pad;          // what to do on leaving it: a cleanuppad; of a structured exception, also a catchpad; or 0
};
struct Try {
    i32 low, high, catch_high;
    u32 pad;          // its catchswitch
};

}  // namespace

struct EhTables {
    u32* pad_of;      // by block
    Array<Pad> pads;  // entry 0: none
    Array<State> states;
    Array<Try> tries;
};

namespace {

u32 first_not_phi(const FnCg* c, u32 block) {
    u32 i = c->blocks[block].first_inst;
    while (c->insts[i].op == OP_PHI) i++;
    return i;
}
// The block a pad, given as an operand, starts.
u32 pad_block(const FnCg* c, Operand pad) { return c->block_of[op_payload(pad) - 1]; }

EhKind personality_kind(FnCg* c) {
    Operand p = c->f->personality;
    Str name = op_kind(p) == OPK_GLOBAL ? symbol_name(c->m, op_payload(p)) : Str{};
    if (name_is(name, "__CxxFrameHandler3")) return EH_CXX;
    if (name_is(name, "__C_specific_handler")) return EH_SEH;
    cg_fail(c, "the exception handler %.*s", static_cast<int>(name.len), name.data);
    return EH_NONE;
}

}  // namespace

void find_parts(FnCg* c) {
    bool handles = false;
    for (u32 k = 0; k < c->order_count && !handles; k++) handles = terminator(c, c->order[k]).op == OP_INVOKE;
    if (!handles) return;  // (nothing leads to a handler)
    c->eh = personality_kind(c);
    if (!c->eh) return;
    c->part_of = push_array<u32>(c->scratch, c->f->block_count);
    memset(c->part_of, 0xFF, u64{c->f->block_count} * 4);
    // (Inline assembly may change a callee-saved register in any of them.)
    u32 saved = c->saved | reg_bit(RBP);
    c->parts.push(FnPart{});
    c->part_of[0] = 0;
    // A block comes after one that leads to it, whose part is known then.
    for (u32 k = 0; k < c->order_count; k++) {
        u32 block = c->order[k], here = c->part_of[block];
        const Inst& t = terminator(c, block);
        visit_successors(c, t, [&](u32 to) {
            const Inst& first = c->insts[first_not_phi(c, to)];
            u32 part = here;
            if (first.op == OP_CLEANUPPAD || (first.op == OP_CATCHPAD && c->eh == EH_CXX)) {
                if (c->part_of[to] != NO_PART) return;
                FnPart funclet = {};
                funclet.pad = to;
                funclet.saved = saved;
                funclet.is_catch = first.op == OP_CATCHPAD;
                part = c->parts.push(funclet);
            } else if (first.op == OP_CATCHSWITCH) {
                Operand parent = c->extra[first.a];
                part = is_value(parent) ? c->part_of[pad_block(c, parent)] : 0;
            } else if (t.op == OP_CATCHRET) {
                part = c->part_of[pad_block(c, c->insts[op_payload(t.a) - 1].a)];
            }
            if (c->part_of[to] == NO_PART) {
                c->part_of[to] = part;
            } else if (c->part_of[to] != part && first.op != OP_UNREACHABLE) {
                // (Where nothing is executed any more it does not matter whose code it is.)
                cg_fail(c, "a block that two exception handlers share");
            }
        });
    }
}

namespace {

void find_pads(FnCg* c, EhTables* t) {
    t->pad_of = push_array_zero<u32>(c->scratch, c->f->block_count);
    t->pads.init(c->scratch);
    t->pads.push(Pad{});
    // (In the order they are in the function, which their states follow.)
    for (u32 b = 0; b < c->f->block_count; b++) {
        if (c->position[b] == ~0u) continue;
        u32 i = first_not_phi(c, b);
        const Inst& inst = c->insts[i];
        if (!op_is_pad(inst.op)) continue;
        Pad pad = {};
        pad.block = b;
        pad.inst = i;
        pad.op = inst.op;
        pad.state = pad.inside = -1;
        pad.unwind = inst.op == OP_CATCHSWITCH ? c->extra[inst.a + 1] : NO_BLOCK;
        t->pad_of[b] = t->pads.push(pad);
    }
    for (u32 k = 0; k < c->order_count; k++) {
        const Inst& end = terminator(c, c->order[k]);
        if (end.op == OP_CLEANUPRET) t->pads[t->pad_of[pad_block(c, end.a)]].unwind = end.b;
    }
    for (u32 n = 1; n < t->pads.count; n++) {
        Pad* pad = &t->pads[n];
        const Inst& inst = c->insts[pad->inst];
        Operand parent = inst.op == OP_CATCHSWITCH ? c->extra[inst.a] : inst.a;
        pad->parent = is_value(parent) ? t->pad_of[pad_block(c, parent)] : 0;
        if (pad->op == OP_CATCHPAD) pad->unwind = c->extra[c->insts[op_payload(parent) - 1].a + 1];
        // (A cleanup inside a cleanup never runs: what gets there has ended the program. Neither our
        // frontend, clang nor LLVM's inliner puts a handler there.)
        else if (pad->op == OP_CATCHSWITCH && t->pads[pad->parent].op == OP_CLEANUPPAD) cg_fail(c, "an exception caught inside a cleanup");
    }
    for (u32 n = t->pads.count; n-- > 1;) {
        Pad* pad = &t->pads[n];
        if (pad->op == OP_CATCHPAD) continue;
        if (pad->parent) {
            pad->next_in = t->pads[pad->parent].first_in;
            t->pads[pad->parent].first_in = n;
        }
        Pad* to = pad->unwind == NO_BLOCK ? nullptr : &t->pads[t->pad_of[pad->unwind]];
        if (to) {
            pad->next_from = to->first_from;
            to->first_from = n;
        }
    }
}

// Gives `top`, what unwinds to it and what is inside its handlers their states; `outer` is the state
// around it. (A stack of its own: a function of many variables nests as deep as it has destructors.)
void number_pads(FnCg* c, EhTables* t, u32 top) {
    enum : u8 { ENTER, FROM, INSIDE };
    struct Step { u32 pad; i32 outer, inside; u32 next, handler, tried; u8 stage; };
    Array<Step> steps = {};
    steps.init(c->scratch);
    auto add_state = [&](i32 outer, u32 pad) { return static_cast<i32>(t->states.push(State{outer, pad})); };
    auto handler_pad = [&](const Pad& p, u32 k) { return t->pad_of[c->extra[c->insts[p.inst].a + 3 + k]]; };
    steps.push(Step{top, -1, 0, 0, 0, 0, ENTER});
    while (steps.count) {
        Step* s = &steps[steps.count - 1];
        Pad* p = &t->pads[s->pad];
        bool catches = p->op == OP_CATCHSWITCH;
        if (s->stage == ENTER) {
            if (p->numbered) {
                steps.pop();
                continue;
            }
            p->numbered = true;
            p->state = add_state(s->outer, !catches ? s->pad : c->eh == EH_SEH ? handler_pad(*p, 0) : 0);
            s->next = p->first_from;
            s->stage = FROM;
        } else if (s->stage == FROM) {
            if (s->next) {
                u32 n = s->next;
                const Pad& from = t->pads[n];
                s->next = from.next_from;
                // (One of another handler has the states of that.)
                if (from.parent == p->parent) steps.push(Step{n, p->state, 0, 0, 0, 0, ENTER});
                continue;
            }
            if (!catches) {
                steps.pop();
                continue;
            }
            u32 count = c->extra[c->insts[p->inst].a + 2];
            s->inside = s->outer;
            if (c->eh == EH_CXX) {
                s->inside = add_state(s->outer, 0);
                s->tried = t->tries.push(Try{p->state, s->inside - 1, 0, s->pad});
                for (u32 k = 0; k < count; k++) t->pads[handler_pad(*p, k)].inside = s->inside;
            }
            s->next = t->pads[handler_pad(*p, 0)].first_in;
            s->stage = INSIDE;
        } else if (s->next) {
            u32 n = s->next;
            const Pad& in = t->pads[n];
            s->next = in.next_in;
            if (in.unwind == NO_BLOCK || in.unwind == p->unwind) steps.push(Step{n, s->inside, 0, 0, 0, 0, ENTER});
        } else if (++s->handler < c->extra[c->insts[p->inst].a + 2]) {
            s->next = t->pads[handler_pad(*p, s->handler)].first_in;
        } else {
            if (c->eh == EH_CXX) t->tries[s->tried].catch_high = static_cast<i32>(t->states.count) - 1;
            steps.pop();
        }
    }
}

}  // namespace

void number_states(FnCg* c) {
    EhTables* t = push_struct_zero<EhTables>(c->scratch);
    c->eh_tables = t;
    t->states.init(c->scratch);
    t->tries.init(c->scratch);
    find_pads(c, t);
    if (c->failed) return;
    for (u32 n = 1; n < t->pads.count; n++) {
        const Pad& p = t->pads[n];
        if (p.op != OP_CATCHPAD && !p.parent && p.unwind == NO_BLOCK) number_pads(c, t, n);
    }
    if (c->eh != EH_CXX) return;
    c->unwind_help = frame_alloc(c, 8, 8);
    mov_mi(&c->a, 8, frame_mem(c, c->unwind_help), -2);
}

void note_call(FnCg* c, const Inst& inst, const CallWords* call, u32 start) {
    const EhTables* t = c->eh_tables;
    const FnPart& part = c->parts[c->part];
    if (c->part && !part.is_catch) return;  // (what a cleanup throws ends the program)
    i32 state = -1;
    const Pad* around = c->part ? &t->pads[t->pad_of[part.pad]] : nullptr;
    if (around) state = around->inside;
    if (inst.op == OP_INVOKE) {
        const Pad& to = t->pads[t->pad_of[call->unwind]];
        if (!around || around->unwind != call->unwind) {
            state = to.state;
            if (!to.numbered) cg_fail(c, "an exception pad that leads nowhere");
        }
    } else {
        u32 flags = call->fn_attrs ? c->m->fn_attrs[call->fn_attrs].flags : 0;
        if (op_kind(call->callee) == OPK_GLOBAL) {
            const Symbol& callee = c->m->symbols[op_payload(call->callee)];
            if (callee.kind == SYM_FUNCTION) flags |= c->m->fn_attrs[callee.attrs].flags;
        }
        if (flags & FA_NOUNWIND) return;
    }
    c->eh_calls.push(EhCall{start, asm_at(&c->a), state});
}

void begin_funclet(FnCg* c) {
    Asm* a = &c->a;
    FnPart* part = &c->parts[c->part];
    part->start = asm_at(a);
    c->last_call = ~0u;
    mov_mr(a, 8, mem_base(RSP, 16), RDX);  // (where the tables say the function's frame is found)
    Prologue p = {};
    p.start = part->start;
    p.saved = part->saved;
    p.xmm_saves = static_cast<u32>(align_up(c->outgoing, 16));
    u32 pushed = 8 + pushed_bytes(p.saved);
    p.stack_bytes = static_cast<u32>(align_up(p.xmm_saves + 16 * static_cast<u32>(std::popcount(p.saved >> XMM0)) + pushed, 16)) - pushed;
    Unwind unwind = {};
    write_prologue(c, a, p, &unwind);
    part->prologue_size = static_cast<u8>(asm_at(a) - part->start);
    part->first_unwind = store_unwind(c->cg, unwind);
    part->unwind_count = static_cast<u8>(unwind.count);
    part->frame = p.stack_bytes + pushed - 8;
    mov_rr(a, 8, RBP, RDX);
}

namespace {

void end_funclet(FnCg* c) {
    Asm* a = &c->a;
    const FnPart& part = c->parts[c->part];
    if (c->last_call == asm_at(a)) nops(a, 1);  // (see emit_epilogue)
    i32 at = static_cast<i32>(align_up(c->outgoing, 16));
    for (u32 left = part.saved >> XMM0; left; left &= left - 1, at += 16) {
        x_rm(a, X_MOVAPS, static_cast<Reg>(XMM0 + std::countr_zero(left)), mem_base(RSP, at));
    }
    alu_ri(a, ALU_ADD, 8, RSP, static_cast<i32>(part.frame - pushed_bytes(part.saved)));
    pop_saved(a, part.saved);
    ret(a);
}

}  // namespace

void gen_unwind_edge(FnCg* c, u32 to) {
    gen_edge(c, to);
    const Inst& end = terminator(c, to);
    if (end.op != OP_CATCHSWITCH || c->extra[end.a + 1] == NO_BLOCK) return;
    // What no handler there catches goes on to the next pad, and no code runs in between.
    c->passed.push(c->block);
    c->block = to;
    gen_unwind_edge(c, c->extra[end.a + 1]);
    c->block = c->passed.pop();
}

namespace {

// A catchswitch has no code: what its phis are is settled wherever unwinding can arrive through it. (When
// it came another way they are not used, and get what they were given last.)
void settle_passed(FnCg* c, u32 pad) {
    const EhTables* t = c->eh_tables;
    for (u32 n = t->pads.data[pad].first_from; n; n = t->pads.data[n].next_from) {
        if (t->pads.data[n].op != OP_CATCHSWITCH) continue;
        settle_passed(c, n);
        if (c->block_flags[t->pads.data[n].block] & BF_SHADOW) gen_phis_shadow(c, t->pads.data[n].block);
    }
}

}  // namespace

void enter_pad(FnCg* c) {
    u32 pad = c->eh_tables->pad_of[c->block];
    if (!pad || c->eh_tables->pads[pad].op == OP_CATCHSWITCH) return;
    if (c->eh_tables->pads[pad].op == OP_CATCHPAD) {
        pad = c->eh_tables->pads[pad].parent;
        if (c->block_flags[c->eh_tables->pads[pad].block] & BF_SHADOW) gen_phis_shadow(c, c->eh_tables->pads[pad].block);
    }
    settle_passed(c, pad);
}

void gen_eh_inst(FnCg* c, u32 i, const Inst& inst) {
    Asm* a = &c->a;
    switch (inst.op) {
        case OP_CATCHPAD: {
            Value* v = &c->values[i];
            if (c->eh != EH_SEH || !v->uses) break;
            // The unwinder leaves the exception's code in eax, for llvm.eh.exceptioncode.
            v->slot = frame_alloc(c, 4, 4);
            mov_mr(a, 4, frame_mem(c, v->slot), RAX);
            break;
        }
        case OP_CATCHRET:
            gen_edge(c, inst.b);
            if (c->eh == EH_SEH) {
                jump_to_block(c, inst.b);
                break;
            }
            // A catch funclet returns where the function goes on.
            lea(a, RAX, Mem{MEM_BLOCK, NO_REG, NO_REG, 0, 0, {}, 0, inst.b});
            end_funclet(c);
            break;
        case OP_CLEANUPRET:
            if (inst.b != NO_BLOCK) gen_unwind_edge(c, inst.b);
            end_funclet(c);
            break;
        default: break;  // (a catchswitch or a cleanuppad: only the tables have it)
    }
}

// ---- the tables -----------------------------------------------------------------------------------

namespace {

struct Words {
    FnCg* c;
    u32 first;  // in Codegen::eh_words
};
void word(Words* w, u32 value) { w->c->cg->eh_words.push(value); }
void word_address(Words* w, u32 base, u32 value) {
    w->c->cg->eh_relocs.push(EhReloc{w->c->cg->eh_words.count - w->first, base});
    word(w, value);
}
// A symbol's address, or `null` for a null pointer.
void word_symbol(Words* w, Operand o, u32 null) {
    i64 value = 0;
    if (op_kind(o) == OPK_GLOBAL) word_address(w, op_payload(o), 0);
    else if (const_int(w->c, o, T_PTR, &value) && value == 0) word(w, null);
    else cg_fail(w->c, "an exception pad with an address that is computed");
}

// Where the frame has what a catch block's variable is copied to; 0: it has none.
u32 catch_object(FnCg* c, Operand o) {
    i64 value = 0;
    if (const_int(c, o, T_PTR, &value) && value == 0) return 0;
    if (is_value(o)) {
        const Value* v = value_of(c, o);
        i32 disp = 0;
        if ((v->flags & VF_LAZY) && v->var) {
            disp = c->folds[v->var].disp;
            Operand base = c->folds[v->var].base;
            v = is_value(base) ? value_of(c, base) : nullptr;
        }
        if (v && (v->flags & VF_LAZY) && !v->var) return static_cast<u32>(v->slot + disp);
    }
    cg_fail(c, "a catch block's variable that is not at a fixed place in the frame");
    return 0;
}

struct Range { u32 at; i32 state; };

void write_cxx_tables(FnCg* c, u32 shift, Words* w) {
    const EhTables& t = *c->eh_tables;
    auto funclet_start = [&](u32 pad) { return shift + c->parts[c->part_of[t.pads[pad].block]].start; };
    // Which state each address is in: from there to the next. (The first is the prologue's.)
    Array<Range> ranges = {};
    ranges.init(c->scratch);
    u32 next = 0;
    for (u32 p = 0; p < c->parts.count; p++) {
        const FnPart& part = c->parts[p];
        if (p && !part.is_catch) continue;
        i32 state = p ? t.pads[t.pad_of[part.pad]].inside : -1;
        ranges.push(Range{p ? shift + part.start : 0, state});
        for (; next < c->eh_calls.count && c->eh_calls[next].start < part.end; next++) {
            const EhCall& call = c->eh_calls[next];
            if (call.state == state) continue;
            if (next && c->eh_calls[next - 1].end == call.start) return cg_fail(c, "a call that returns to where one of another state starts");
            state = call.state;
            ranges.push(Range{shift + call.start, state});
        }
    }
    constexpr u32 INFO_WORDS = 10;
    u32 unwind_map = 4 * INFO_WORDS, try_map = unwind_map + 8 * t.states.count, handlers = try_map + 20 * t.tries.count, handler_count = 0;
    for (const Try& tried : t.tries) handler_count += c->extra[c->insts[t.pads[tried.pad].inst].a + 2];
    u32 range_map = handlers + 20 * handler_count;
    // FuncInfo
    word(w, 0x19930522);
    word(w, t.states.count);
    if (t.states.count) word_address(w, EH_WORDS, unwind_map);
    else word(w, 0);
    word(w, t.tries.count);
    if (t.tries.count) word_address(w, EH_WORDS, try_map);
    else word(w, 0);
    word(w, ranges.count);
    word_address(w, EH_WORDS, range_map);
    word(w, static_cast<u32>(c->unwind_help));
    word(w, 0);
    word(w, 1);  // only C++ exceptions are caught (/EHs)
    for (const State& state : t.states) {
        word(w, static_cast<u32>(state.outer));
        if (state.pad) word_address(w, EH_CODE, funclet_start(state.pad));
        else word(w, 0);
    }
    for (const Try& tried : t.tries) {
        u32 count = c->extra[c->insts[t.pads[tried.pad].inst].a + 2];
        word(w, static_cast<u32>(tried.low));
        word(w, static_cast<u32>(tried.high));
        word(w, static_cast<u32>(tried.catch_high));
        word(w, count);
        word_address(w, EH_WORDS, handlers);
        handlers += 20 * count;
    }
    for (const Try& tried : t.tries) {
        const u32* x = c->extra + c->insts[t.pads[tried.pad].inst].a + 2;
        for (u32 k = 0; k < x[0]; k++) {
            u32 n = t.pad_of[x[1 + k]];
            const u32* args = c->extra + c->insts[t.pads[n].inst].b;
            i64 adjectives = 0;
            if (args[0] != 3 || !const_int(c, args[4], args[3], &adjectives)) return cg_fail(c, "a catchpad that is not one of C++");
            word(w, static_cast<u32>(adjectives));
            word_symbol(w, args[2], 0);
            word(w, catch_object(c, args[6]));
            word_address(w, EH_CODE, funclet_start(n));
            word(w, c->parts[c->part_of[x[1 + k]]].frame + 16);  // (where the funclet put rdx)
        }
    }
    for (const Range& range : ranges) {
        word_address(w, EH_CODE, range.at);
        word(w, static_cast<u32>(range.state));
    }
}

// A structured exception's: for each stretch of calls, what is around it from the inside out.
void write_seh_tables(FnCg* c, u32 shift, Words* w) {
    const EhTables& t = *c->eh_tables;
    word(w, 0);
    u32 count = 0;
    for (u32 k = 0; k < c->eh_calls.count;) {
        const EhCall first = c->eh_calls[k];
        u32 end = 0;
        for (; k < c->eh_calls.count && c->eh_calls[k].state == first.state; k++) end = c->eh_calls[k].end;
        for (i32 s = first.state; s != -1; s = t.states[static_cast<u32>(s)].outer, count++) {
            const Pad& pad = t.pads[t.states[static_cast<u32>(s)].pad];
            word_address(w, EH_CODE, shift + first.start);
            word_address(w, EH_CODE, shift + end + 1);  // (where the last call returns to is still in it)
            if (pad.op == OP_CLEANUPPAD) {
                word_address(w, EH_CODE, shift + c->parts[c->part_of[pad.block]].start);
                word(w, 0);
                continue;
            }
            const u32* args = c->extra + c->insts[pad.inst].b;
            if (args[0] != 1) return cg_fail(c, "a catchpad that is not one of a structured exception");
            word_symbol(w, args[2], 1);  // (no filter: every exception)
            word_address(w, EH_CODE, shift + c->block_start[pad.block]);
        }
    }
    c->cg->eh_words[w->first] = count;
}

}  // namespace

void write_eh_tables(FnCg* c, u32 shift, FunctionCode* out) {
    Codegen* cg = c->cg;
    for (u32 p = 1; p < c->parts.count; p++) {
        const FnPart& part = c->parts[p];
        CodePart entry = {};
        entry.start = shift + part.start;
        entry.end = shift + part.end;
        entry.first_unwind = part.first_unwind;
        entry.unwind_count = part.unwind_count;
        entry.prologue_size = part.prologue_size;
        entry.handler = part.is_catch ? PART_TABLE : PART_PLAIN;
        cg->parts.push(entry);
    }
    out->personality = op_payload(c->f->personality);
    out->first_eh_word = cg->eh_words.count;
    out->first_eh_reloc = cg->eh_relocs.count;
    Words w = {c, out->first_eh_word};
    if (c->eh == EH_CXX) write_cxx_tables(c, shift, &w);
    else write_seh_tables(c, shift, &w);
    out->eh_word_count = cg->eh_words.count - out->first_eh_word;
    out->eh_reloc_count = cg->eh_relocs.count - out->first_eh_reloc;
}

}  // namespace uc::be
