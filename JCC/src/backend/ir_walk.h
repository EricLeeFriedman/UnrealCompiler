// Going over what an instruction uses and where it may go, in place: for the loops of the optimizer and the code generator that do so
// for each instruction of a function. (ir.h has the same as lists.)
#pragma once

#include "backend/ir.h"

namespace uc::be {

// The pointer type a load or store goes through: plain, or relative to gs or fs.
inline TypeId memory_pointer_type(Module* m, u16 flags) {
    if (flags & MEM_GS) return type_ptr(m, 256);
    if (flags & MEM_FS) return type_ptr(m, 257);
    return T_PTR;
}

// Calls `add(slot, type)` with every place in `inst` and its extra words that holds a value. (Without TYPES the types
// of some are not looked up, and `m` may be null.)
template <bool TYPES, class Add>
inline void walk_operands(Module* m, u32* extra, Inst* inst, Add add) {
    switch (inst->op) {
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: case OP_SHL: case OP_LSHR:
        case OP_ASHR: case OP_AND: case OP_OR: case OP_XOR: case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FREM:
        case OP_ICMP: case OP_FCMP:
            add(inst->a, inst->type);
            add(inst->b, inst->type);
            break;
        case OP_FNEG:
        case OP_FREEZE:
            add(inst->a, inst->type);
            break;
        case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_FPTRUNC: case OP_FPEXT: case OP_FPTOUI: case OP_FPTOSI: case OP_UITOFP:
        case OP_SITOFP: case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST:
            add(inst->a, inst->b);
            break;
        case OP_ALLOCA:
            if (inst->b) add(inst->a, inst->b);
            break;
        case OP_VA_ARG:
            add(inst->a, T_PTR);
            break;
        case OP_LOAD:
            add(inst->a, TYPES ? memory_pointer_type(m, inst->flags) : T_PTR);
            break;
        case OP_STORE:
            add(inst->a, inst->type);
            add(inst->b, TYPES ? memory_pointer_type(m, inst->flags) : T_PTR);
            break;
        case OP_PTRADD:
            add(inst->a, T_PTR);
            add(inst->b, inst->type);
            break;
        case OP_GEP: {
            u32* x = extra + inst->a;
            add(x[0], T_PTR);
            for (u32 i = 0; i < inst->b; i++) add(x[2 + 2 * i], x[1 + 2 * i]);
            break;
        }
        case OP_PHI: {
            u32* x = extra + inst->a;
            for (u32 i = 0; i < inst->b; i++) add(x[2 * i], inst->type);
            break;
        }
        case OP_SELECT: {
            u32* x = extra + inst->b;
            add(inst->a, x[2]);
            add(x[0], inst->type);
            add(x[1], inst->type);
            break;
        }
        case OP_CALL:
        case OP_INVOKE: {
            CallWords* call = reinterpret_cast<CallWords*>(extra + inst->a);
            CallArg* args = reinterpret_cast<CallArg*>(extra + inst->a + CALL_WORDS);
            add(call->callee, T_PTR);
            for (u32 i = 0; i < call->arg_count; i++) add(args[i].value, args[i].type);
            if (call->funclet) add(call->funclet, T_TOKEN);
            break;
        }
        case OP_EXTRACTVALUE:
            add(inst->a, extra[inst->b]);
            break;
        case OP_INSERTVALUE: {
            u32* x = extra + inst->a;
            add(x[0], inst->type);
            add(x[1], x[2]);
            break;
        }
        case OP_EXTRACTELEMENT: {
            u32* x = extra + inst->b;
            add(inst->a, x[0]);
            add(x[1], x[2]);
            break;
        }
        case OP_INSERTELEMENT: {
            u32* x = extra + inst->a;
            add(x[0], inst->type);
            add(x[1], TYPES ? static_cast<TypeId>(m->types[inst->type].elem) : T_VOID);
            add(x[2], x[3]);
            break;
        }
        case OP_SHUFFLEVECTOR: {
            u32* x = extra + inst->a;
            add(x[0], x[2]);
            add(x[1], x[2]);
            break;
        }
        case OP_ATOMICRMW:
            add(inst->a, TYPES ? memory_pointer_type(m, inst->flags) : T_PTR);
            add(inst->b, inst->type);
            break;
        case OP_CMPXCHG: {
            u32* x = extra + inst->a;
            add(x[0], TYPES ? memory_pointer_type(m, inst->flags) : T_PTR);
            add(x[1], inst->type);
            add(x[2], inst->type);
            break;
        }
        case OP_RET:
            if (inst->type != T_VOID) add(inst->a, inst->type);
            break;
        case OP_CONDBR:
            add(inst->a, T_I1);
            break;
        case OP_SWITCH:
            add(inst->a, inst->type);
            break;
        case OP_INDIRECTBR:
            add(inst->a, T_PTR);
            break;
        case OP_CATCHSWITCH:
            add(extra[inst->a], T_TOKEN);
            break;
        case OP_CATCHRET:
        case OP_CLEANUPRET:
            add(inst->a, T_TOKEN);
            break;
        case OP_CATCHPAD:
        case OP_CLEANUPPAD: {
            u32* x = extra + inst->b;
            add(inst->a, T_TOKEN);
            for (u32 i = 0; i < x[0]; i++) add(x[2 + 2 * i], x[1 + 2 * i]);
            break;
        }
        default:
            break;
    }
}

// Calls `f(slot)` with a pointer to every value `inst` uses, in the order they are written. `f` may change it where the instruction
// is the caller's to change, and may not add to `extra`.
template <class F>
inline void each_operand(const u32* extra, const Inst* inst, F f) {
    walk_operands<false>(nullptr, const_cast<u32*>(extra), const_cast<Inst*>(inst), [&](Operand& slot, TypeId) { f(&slot); });
}

// Calls `add(slot)` with every place in `inst` and its extra words that names a block.
template <class Add>
inline void walk_successors(u32* extra, Inst* inst, Add add) {
    switch (inst->op) {
        case OP_BR:
            add(inst->a);
            break;
        case OP_CONDBR:
            add(inst->b);
            add(inst->type);
            break;
        case OP_SWITCH: {
            u32* x = extra + inst->b;
            add(x[0]);
            for (u32 i = 0; i < x[1]; i++) add(x[3 + 2 * i]);
            break;
        }
        case OP_INDIRECTBR: {
            u32* x = extra + inst->b;
            for (u32 i = 0; i < x[0]; i++) add(x[1 + i]);
            break;
        }
        case OP_INVOKE: {
            CallWords* call = reinterpret_cast<CallWords*>(extra + inst->a);
            add(call->normal);
            add(call->unwind);
            break;
        }
        case OP_CATCHSWITCH: {
            u32* x = extra + inst->a;
            for (u32 i = 0; i < x[2]; i++) add(x[3 + i]);
            if (x[1] != NO_BLOCK) add(x[1]);
            break;
        }
        case OP_CATCHRET:
            add(inst->b);
            break;
        case OP_CLEANUPRET:
            if (inst->b != NO_BLOCK) add(inst->b);
            break;
        default:
            break;
    }
}

// Calls `f(slot)` with a pointer to every place in `inst` that names a block it can go to.
template <class F>
inline void each_successor(const u32* extra, const Inst* inst, F f) {
    walk_successors(const_cast<u32*>(extra), const_cast<Inst*>(inst), [&](u32& slot) { f(&slot); });
}

}  // namespace uc::be
