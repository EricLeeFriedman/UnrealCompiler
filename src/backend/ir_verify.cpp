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

}  // namespace uc::be
