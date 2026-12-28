// The verifier: see ir_verify.h.
#include "backend/ir_verify.h"

#include <cstdio>

namespace uc::be {

namespace {

struct Verifier {
    Module* m;
    VerifyError* error;
    const Function* f;
    u32 inst;  // the instruction being checked, in the function
    bool failed;
};

void fault(Verifier* v, const char* what) {
    if (v->failed) return;
    v->failed = true;
    Str name = v->f ? symbol_name(v->m, v->f->symbol) : Str{};
    if (v->f) {
        snprintf(v->error->message, sizeof(v->error->message), "%.*s, instruction %u: %s", static_cast<int>(min_of<u64>(name.len, 160)), name.data, v->inst, what);
    } else {
        snprintf(v->error->message, sizeof(v->error->message), "%s", what);
    }
}

bool type_is_int_or_vector(Module* m, TypeId t, u8 kind_a, u8 kind_b) {
    const Type& type = m->types[t];
    u8 kind = type.kind == TY_VECTOR ? m->types[type.elem].kind : type.kind;
    return kind == kind_a || kind == kind_b;
}

void check_function(Verifier* v, const Function* f, Array<TypedOperand>* operands, Array<u32>* successors) {
    Module* m = v->m;
    v->f = f;
    v->inst = 0;
    if (u64{f->first_inst} + f->inst_count > m->insts.count || u64{f->first_block} + f->block_count > m->blocks.count ||
        u64{f->first_extra} + f->extra_count > m->extra.count) {
        fault(v, "a range outside the module's tables");
        return;
    }
    Slice<Inst> insts = function_insts(m, f);
    Slice<Block> blocks = function_blocks(m, f);
    if (f->arg_count > insts.count || blocks.count == 0) {
        fault(v, "no blocks");
        return;
    }
    for (u32 i = 0; i < f->arg_count; i++) {
        if (insts[i].op != OP_ARG) {
            v->inst = i;
            fault(v, "a parameter that is not first");
            return;
        }
    }
    u32 next = f->arg_count;
    for (u32 b = 0; b < blocks.count && !v->failed; b++) {
        const Block& block = blocks[b];
        v->inst = block.first_inst;
        if (block.first_inst != next || block.inst_count == 0 || u64{block.first_inst} + block.inst_count > insts.count) {
            fault(v, "blocks that do not follow each other, or an empty block");
            return;
        }
        next = block.first_inst + block.inst_count;
        bool phis_over = false;
        for (u32 i = block.first_inst; i < next && !v->failed; i++) {
            const Inst& inst = insts[i];
            v->inst = i;
            bool last = i + 1 == next;
            if (inst.op == OP_NONE || inst.op >= OP_COUNT || inst.op == OP_ARG) fault(v, "not an instruction");
            if (op_is_terminator(inst.op) != last) fault(v, last ? "a block that does not end in a terminator" : "a terminator before the end of its block");
            if (inst.op == OP_PHI) {
                if (phis_over) fault(v, "a phi after another instruction of its block");
            } else {
                if (phis_over && op_is_pad(inst.op)) fault(v, "a handler's pad after another instruction of its block");
                phis_over = true;
            }
            if (inst.type >= m->types.count && inst.op != OP_CONDBR) fault(v, "a type that does not exist");
            if (v->failed) return;

            operands->clear();
            inst_operands(m, f, &inst, operands);
            for (u32 k = 0; k < operands->count && !v->failed; k++) {
                TypedOperand o = operands->data[k];
                if (o.type >= m->types.count) {
                    fault(v, "an operand type that does not exist");
                    break;
                }
                u32 payload = op_payload(o.value);
                switch (op_kind(o.value)) {
                    case OPK_VALUE: {
                        if (payload == 0 || payload > insts.count) {
                            fault(v, "an operand that is no value of the function");
                            break;
                        }
                        TypeId made = inst_result_type(m, f, &insts[payload - 1]);
                        if (made == T_VOID) fault(v, "an operand that is an instruction with no value");
                        // (A call's result is checked by what its uses expect; everything else must agree.)
                        if (made != o.type) fault(v, "an operand of another type than the instruction expects");
                        break;
                    }
                    case OPK_IMM: {
                        u8 kind = m->types[o.type].kind;
                        if (kind != TY_INT && !(kind == TY_PTR && payload == 0)) fault(v, "a small integer where the type is not an integer's");
                        break;
                    }
                    case OPK_GLOBAL:
                        if (payload == 0 || payload >= m->symbols.count) fault(v, "a symbol that does not exist");
                        break;
                    case OPK_CONST:
                        if (payload == 0 || payload >= m->consts.count) fault(v, "a constant that does not exist");
                        break;
                }
            }
            successors->clear();
            inst_successors(m, f, &inst, successors);
            for (u32 k = 0; k < successors->count; k++) {
                if (successors->data[k] >= blocks.count) fault(v, "a block that does not exist");
            }
            if (inst.op == OP_PHI) {
                const u32* x = function_extra(m, f) + inst.a;
                for (u32 k = 0; k < inst.b; k++) {
                    if (x[2 * k + 1] >= blocks.count) fault(v, "a phi from a block that does not exist");
                }
            }
            switch (inst.op) {
                case OP_ADD: case OP_SUB: case OP_MUL: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: case OP_SHL: case OP_LSHR:
                case OP_ASHR: case OP_AND: case OP_OR: case OP_XOR:
                    if (!type_is_int_or_vector(m, inst.type, TY_INT, TY_INT)) fault(v, "integer arithmetic on what is not an integer");
                    break;
                case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FREM: case OP_FNEG:
                    if (!type_is_int_or_vector(m, inst.type, TY_FLOAT, TY_DOUBLE) && !type_is_int_or_vector(m, inst.type, TY_X86_FP80, TY_HALF)) {
                        fault(v, "floating-point arithmetic on what is not floating point");
                    }
                    break;
                case OP_ICMP:
                    if (!type_is_int_or_vector(m, inst.type, TY_INT, TY_PTR)) fault(v, "an integer comparison of what is neither integer nor pointer");
                    break;
                case OP_LOAD:
                case OP_STORE:
                    if (inst.type == T_VOID || m->types[inst.type].kind == TY_FUNCTION || m->types[inst.type].kind == TY_LABEL) {
                        fault(v, "a load or store of a type with no size");
                    }
                    break;
                case OP_RET: {
                    const Type& fn_type = m->types[m->symbols[f->symbol].type];
                    if (m->type_members[fn_type.elem] != inst.type) fault(v, "a return of another type than the function's");
                    break;
                }
                default:
                    break;
            }
        }
    }
    if (!v->failed && next != insts.count) fault(v, "instructions after the last block");
}

}  // namespace

bool ir_verify(Module* m, Arena* scratch, VerifyError* error) {
    Temp temp = temp_begin(scratch);
    Verifier verifier = {};
    verifier.m = m;
    verifier.error = error;
    error->message[0] = 0;
    Array<TypedOperand> operands = {};
    Array<u32> successors = {};
    Arena* own = scratch;
    operands.init(own, 256);
    successors.init(own, 256);
    for (u32 i = 1; i < m->symbols.count && !verifier.failed; i++) {
        const Symbol& s = m->symbols[i];
        if (s.kind == SYM_NONE) fault(&verifier, "a symbol that is nothing");
        if (s.kind == SYM_FUNCTION && (s.flags & SF_DEFINED) && (s.body == 0 || s.body >= m->functions.count)) fault(&verifier, "a defined function with no body");
        if (s.kind == SYM_VARIABLE && (s.body == 0 || s.body >= m->variables.count)) fault(&verifier, "a variable with no entry");
    }
    for (u32 i = 1; i < m->variables.count && !verifier.failed; i++) {
        const Variable& var = m->variables[i];
        if (!var.zero && var.data + var.size > m->data.count) fault(&verifier, "a variable whose bytes are outside the module's data");
        u32 last = 0;
        for (u32 k = 0; k < var.reloc_count && !verifier.failed; k++) {
            const Reloc& reloc = m->relocs[var.first_reloc + k];
            if (reloc.offset < last || u64{reloc.offset} + 4 > var.size) fault(&verifier, "relocations out of order or outside their variable");
            last = reloc.offset;
        }
    }
    for (u32 i = 1; i < m->functions.count && !verifier.failed; i++) check_function(&verifier, &m->functions[i], &operands, &successors);
    temp_end(temp);
    return !verifier.failed;
}

namespace {

// Dominators, by the simple way: a block's are found from its predecessors' until nothing changes.
void check_flow(Verifier* v, const Function* f, Arena* scratch) {
    Module* m = v->m;
    v->f = f;
    Temp temp = temp_begin(scratch);
    Slice<Inst> insts = function_insts(m, f);
    Slice<Block> blocks = function_blocks(m, f);
    u32 n = f->block_count;
    struct Visit { u32 block, next; };
    Array<u32> edges = {};
    edges.init(scratch, n * 2 + 8);
    u32* first = push_array<u32>(scratch, u64{n} + 1);
    for (u32 b = 0; b < n; b++) {
        first[b] = edges.count;
        inst_successors(m, f, &insts[blocks[b].first_inst + blocks[b].inst_count - 1], &edges);
    }
    first[n] = edges.count;
    // The blocks that can be reached, in reverse postorder.
    u32* number = push_array_zero<u32>(scratch, n);  // n - k for the k-th block finished; 0: not reached
    u32* order = push_array<u32>(scratch, u64{n} + 1);
    u8* seen = push_array_zero<u8>(scratch, n);
    Visit* stack = push_array<Visit>(scratch, n);
    u32 depth = 0, left = n;
    stack[depth++] = Visit{0, first[0]};
    seen[0] = 1;
    while (depth) {
        Visit* top = &stack[depth - 1];
        if (top->next < first[top->block + 1]) {
            u32 to = edges[top->next++];
            if (!seen[to]) {
                seen[to] = 1;
                stack[depth++] = Visit{to, first[to]};
            }
            continue;
        }
        order[left] = top->block;
        number[top->block] = left--;
        depth--;
    }
    u32* idom = push_array_zero<u32>(scratch, u64{n} + 1);  // by number; 0: not known yet
    u32 root = left + 1;
    idom[root] = root;
    for (bool changed = true; changed;) {
        changed = false;
        for (u32 at = root; at <= n; at++) {
            u32 b = order[at];
            for (u32 k = first[b]; k < first[b + 1]; k++) {
                u32 to = number[edges[k]], from = at;
                if (to == root) continue;
                u32 dom = idom[to];
                if (!dom) {
                    idom[to] = from;
                    changed = true;
                    continue;
                }
                u32 other = dom;
                while (from != other) {
                    while (from > other) from = idom[from];
                    while (other > from) other = idom[other];
                }
                if (other != dom) {
                    idom[to] = other;
                    changed = true;
                }
            }
        }
    }
    u32* block_of = push_array<u32>(scratch, insts.count);
    for (u32 i = 0; i < f->arg_count; i++) block_of[i] = 0;
    for (u32 b = 0; b < n; b++) {
        for (u32 i = 0; i < blocks[b].inst_count; i++) block_of[blocks[b].first_inst + i] = b;
    }
    // Whether the value is there at the end of the block, or before instruction `at` of it.
    auto is_there = [&](Operand o, u32 b, u32 at) {
        if (op_kind(o) != OPK_VALUE || o == 0) return true;
        u32 made = op_payload(o) - 1, home = block_of[made];
        if (made < f->arg_count) return true;
        if (insts[made].op == OP_INVOKE) {
            // (Its value is there only where it returned.)
            if (home == b) return at == NO_BLOCK && insts[made].op == OP_INVOKE;
        } else if (home == b) {
            return made < at;
        }
        u32 k = number[b];
        while (k > number[home]) k = idom[k];
        return k == number[home];
    };
    Array<TypedOperand> operands = {};
    operands.init(scratch, 64);
    u32* from = push_array_zero<u32>(scratch, n);  // by block: edges from it to the one at hand
    Array<u32> into = {};
    into.init(scratch, 64);
    u32* first_into = push_array_zero<u32>(scratch, u64{n} + 2);
    for (u32 b = 0; b < n; b++) {
        if (!number[b]) continue;
        for (u32 k = first[b]; k < first[b + 1]; k++) first_into[edges[k] + 2]++;
    }
    for (u32 b = 0; b < n; b++) first_into[b + 2] += first_into[b + 1];
    u32* sources = into.push_n(edges.count);
    for (u32 b = 0; b < n; b++) {
        if (!number[b]) continue;
        for (u32 k = first[b]; k < first[b + 1]; k++) sources[first_into[edges[k] + 1]++] = b;
    }
    for (u32 b = 0; b < n && !v->failed; b++) {
        if (!number[b]) continue;
        for (u32 k = first_into[b]; k < first_into[b + 1]; k++) from[sources[k]]++;
        for (u32 i = blocks[b].first_inst; i < blocks[b].first_inst + blocks[b].inst_count; i++) {
            const Inst& inst = insts[i];
            v->inst = i;
            if (inst.op == OP_PHI) {
                const u32* x = function_extra(m, f) + inst.a;
                u32 count = 0;
                for (u32 k = 0; k < inst.b; k++) {
                    u32 source = x[2 * k + 1];
                    if (!number[source]) continue;
                    count++;
                    if (!from[source]) fault(v, "a phi from a block that does not go to it");
                    if (!is_there(x[2 * k], source, NO_BLOCK)) fault(v, "a phi of a value that is not there at the end of the block it comes from");
                }
                if (count != first_into[b + 1] - first_into[b]) fault(v, "a phi with more or fewer values than its block has edges to it");
                continue;
            }
            operands.clear();
            inst_operands(m, f, &inst, &operands);
            for (const TypedOperand& o : operands) {
                if (!is_there(o.value, b, i)) fault(v, "an operand whose value is not there yet");
            }
        }
        for (u32 k = first_into[b]; k < first_into[b + 1]; k++) from[sources[k]] = 0;
    }
    temp_end(temp);
}

}  // namespace

bool ir_verify_flow(Module* m, Arena* scratch, VerifyError* error) {
    Verifier verifier = {};
    verifier.m = m;
    verifier.error = error;
    error->message[0] = 0;
    for (u32 i = 1; i < m->functions.count && !verifier.failed; i++) check_flow(&verifier, &m->functions[i], scratch);
    return !verifier.failed;
}

}  // namespace uc::be
