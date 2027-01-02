// Calls, returns, and a function's own arguments: the Windows x64 calling convention.
//
// Every argument takes one slot of 8 bytes: the first four are in registers (rcx, rdx, r8, r9, or
// xmm0 to xmm3 for a float or double, by position), the rest on the stack above 32 bytes the
// callee may use. What does not fit a slot is passed as the address of a copy. LLVM flattens an
// argument that is a struct or an array into its members, each with a slot; so does this.
//
// __vectorcall is the same but for its vectors: the first six arguments may be in xmm0 to xmm5, a
// vector is passed there as itself, and the members of a homogeneous vector aggregate (a struct
// marked inreg) then take the xmm registers that are left, whatever their position.
#include "backend/cg.h"

#include <bit>

namespace uc::be {

namespace {



// What one slot (or, for a return value, one register) holds: a part of an argument.
struct Part {
    u32 arg;
    u32 offset;   // of the part in the argument's cell, when it is not the whole
    TypeId type;  // of the part
    u32 size;     // of a vector or what is passed by address: bytes of it
    u32 slot;     // on the stack, when it has no register: its place in units of 8 bytes
    Reg reg;      // the register it is passed in, or NO_REG
    bool whole;   // the argument is this one register value
    bool fp;      // goes in an xmm register
    bool address; // the slot holds the address of `size` bytes
    bool vector;  // up to 16 bytes, which __vectorcall passes in an xmm register while there is one
    u8 hva;       // a member of a homogeneous vector aggregate; 2: the first
};
constexpr u32 IN_MEMORY = ~0u;  // Part::arg of the pointer to a result returned in memory

// Bytes of a vector or i128: its whole cell when it is a value of its own, and as a member no more than
// what lies in the aggregate.
u32 part_bytes(FnCg* c, TypeId t, bool whole) {
    const TyInfo ti = type_info(c, t);
    if (whole || (ti.cls == C_MEM && ti.kind == TY_VECTOR && vec_info(c, t).bits == 1)) return ti.cell;
    return min_of(ti.cell, static_cast<u32>(type_size(c->m, t)));
}

// A vector over 16 bytes is several here, as LLVM has it without AVX. With AVX it is one, in a ymm
// register or behind one address, which the generator has no instructions for.
void check_no_ymm(FnCg* c) {
    if (c->m->fn_attrs[c->m->symbols[c->f->symbol].attrs].flags & FA_AVX) cg_fail(c, "a vector over 128 bits, passed or returned with AVX");
}

// Whether a vector is passed and returned as its elements, each by itself, as LLVM has it: one of one element, and one
// whose count is no power of two unless it is an xmm register with some lanes to spare.
bool is_split(FnCg* c, TypeId t) {
    const VecInfo v = vec_info(c, t);
    if (v.count == 1) return true;
    if (v.bits == 1 || std::has_single_bit(v.count)) return false;
    const u64 bytes = u64{std::bit_ceil(v.count)} * v.stride;
    if (bytes > 16) check_no_ymm(c);
    return bytes != 16;
}

// Appends the parts of an argument of type `t` (or of its member at `offset`).
void add_parts(FnCg* c, u32 arg, u32 offset, TypeId t, bool whole, Array<Part>* out) {
    const TyInfo ti = type_info(c, t);
    Part p = {};
    p.arg = arg;
    p.offset = offset;
    p.type = t;
    p.whole = whole;
    if (ti.cls == C_VOID) return;
    if (ti.kind == TY_STRUCT || ti.kind == TY_ARRAY) {
        u64 n = c->m->types[t].count;
        for (u64 k = 0; k < n; k++) add_parts(c, arg, offset + static_cast<u32>(type_member_offset(c->m, t, k)), type_member(c->m, t, k), false, out);
        return;
    }
    if (ti.kind == TY_VECTOR && is_split(c, t)) {
        const VecInfo v = vec_info(c, t);
        for (u32 k = 0; k < v.count; k++) add_parts(c, arg, offset + k * v.stride, v.elem, false, out);
        return;
    }
    if (ti.kind == TY_VECTOR || (ti.kind == TY_INT && ti.bits == 128)) {
        // (A vector of more than 16 bytes is several; a smaller one is passed as if it had 16.)
        p.address = true;
        p.vector = ti.kind == TY_VECTOR;
        p.whole = whole && ti.cls == C_XMM;
        u32 bytes = part_bytes(c, t, whole);
        if (bytes > 16) check_no_ymm(c);
        for (u32 at = 0; at < bytes; at += 16) {
            p.offset = offset + at;
            p.size = min_of(bytes - at, 16u);
            out->push(p);
        }
        return;
    }
    if (ti.cls == C_MEM) {
        p.type = T_I64;
        p.whole = false;
        for (u32 at = 0; at < ti.cell; at += 8) {
            p.offset = offset + at;
            out->push(p);
        }
        return;
    }
    p.fp = ti.cls == C_XMM;
    out->push(p);
}

// Gives each part its register or its place on the stack. Returns how many slots of the stack the
// arguments take, the four of the registers included.
u32 place_parts(u32 cconv, Array<Part>* parts) {
    if (cconv != CC_VECTORCALL) {
        for (u32 n = 0; n < parts->count; n++) {
            Part* p = &(*parts)[n];
            p->slot = n;
            p->reg = n >= 4 ? NO_REG : p->fp ? ARG_XMM[n] : ARG_GPR[n];
        }
        return parts->count;
    }
    // (As LLVM does it: `taken` are the xmm registers used, or passed over because an argument at
    // their position is elsewhere; `full` are those that do hold one.)
    u32 gprs = 0, taken = 0, full = 0, slots = 4;
    for (Part& p : *parts) {
        p.reg = NO_REG;
        bool vector = p.fp || p.vector;
        u32 next = static_cast<u32>(std::countr_one(taken));
        if (vector) {
            if (p.hva != 1) {
                if (gprs < 4) gprs++;
                if (next < 6) {
                    taken |= 1u << next;
                    if (next >= 4) slots++;
                    if (!p.hva) {
                        full |= 1u << next;
                        p.reg = static_cast<Reg>(XMM0 + next);
                        p.fp = true;
                        p.address = false;
                        continue;
                    }
                }
            }
            if (p.hva) continue;
        } else if (gprs == 4 && next < 6) {
            taken |= 1u << next;
        }
        if (!p.fp && gprs < 4) {
            taken |= 1u << gprs;
            p.reg = ARG_GPR[gprs++];
        } else {
            p.slot = slots++;
        }
    }
    for (Part& p : *parts) {
        if (!p.hva) continue;
        u32 next = static_cast<u32>(std::countr_one(full));
        full |= 1u << next;
        p.reg = static_cast<Reg>(XMM0 + next);
        p.fp = true;
        p.address = false;
    }
    return slots;
}

// An argument that is a homogeneous vector aggregate, which only __vectorcall knows.
bool is_hva(FnCg* c, u32 cconv, TypeId t, u32 attrs) {
    return cconv == CC_VECTORCALL && attrs && (c->m->param_attrs[attrs].flags & PA_INREG) && type_info(c, t).kind == TY_STRUCT;
}
// The parts of one: false when they are not that, or are more than there are registers.
bool mark_hva(Array<Part>* parts, u32 first) {
    for (u32 n = first; n < parts->count; n++) {
        Part* p = &(*parts)[n];
        if (!p->fp && !p->vector) return false;
        p->hva = n == first ? 2 : 1;
    }
    u32 all = 0;
    for (const Part& p : *parts) all += p.hva != 0;
    return all <= 6;
}

// Which registers a value is returned in. False: through memory the caller names.
struct ReturnPart {
    u32 offset;
    TypeId type;
    u32 size;  // 16: a whole xmm register (of which `size` bytes are the value's); else a scalar of `type`
    Reg reg;
};
bool return_parts(FnCg* c, TypeId t, u32 offset, u32* gprs, u32* xmms, Array<ReturnPart>* out) {
    static constexpr Reg general[] = {RAX, RDX, RCX};
    static constexpr Reg vector[] = {XMM0, XMM1, XMM2, XMM3};
    const TyInfo ti = type_info(c, t);
    if (ti.cls == C_VOID) return true;
    if (ti.kind == TY_STRUCT || ti.kind == TY_ARRAY) {
        u64 n = c->m->types[t].count;
        for (u64 k = 0; k < n; k++) {
            if (!return_parts(c, type_member(c->m, t, k), offset + static_cast<u32>(type_member_offset(c->m, t, k)), gprs, xmms, out)) return false;
        }
        return true;
    }
    if (ti.kind == TY_VECTOR && is_split(c, t)) {
        const VecInfo v = vec_info(c, t);
        for (u32 k = 0; k < v.count; k++) {
            if (!return_parts(c, v.elem, offset + k * v.stride, gprs, xmms, out)) return false;
        }
        return true;
    }
    if (ti.kind == TY_VECTOR || (ti.kind == TY_INT && ti.bits == 128)) {
        u32 bytes = part_bytes(c, t, offset == 0);
        if (bytes > 16) check_no_ymm(c);
        for (u32 at = 0; at < bytes; at += 16) {
            if (*xmms == 4) return false;
            out->push(ReturnPart{offset + at, t, min_of(bytes - at, 16u), vector[(*xmms)++]});
        }
        return true;
    }
    if (ti.cls == C_MEM) {
        for (u32 at = 0; at < ti.cell; at += 8) {
            if (*gprs == 3) return false;
            out->push(ReturnPart{offset + at, T_I64, 0, general[(*gprs)++]});
        }
        return true;
    }
    if (ti.cls == C_XMM) {
        if (*xmms == 4) return false;
        out->push(ReturnPart{offset, t, 0, vector[(*xmms)++]});
        return true;
    }
    if (*gprs == 3) return false;
    out->push(ReturnPart{offset, t, 0, general[(*gprs)++]});
    return true;
}

// Only __vectorcall returns a third float or double in an xmm register. (LLVM uses the x87 stack for it elsewhere.)
void check_returned(FnCg* c, u32 cconv, const Array<ReturnPart>& parts) {
    for (const ReturnPart& p : parts) {
        if (cconv != CC_VECTORCALL && !p.size && is_xmm(p.reg) && p.reg > XMM1) cg_fail(c, "more than two floating-point numbers returned in registers");
    }
}
// (And with __vectorcall for a fifth and a sixth, which are in memory here.)
void check_returned_in_memory(FnCg* c, u32 cconv, TypeId t) {
    if (cconv != CC_VECTORCALL || !is_vector(c, t)) return;
    const VecInfo v = vec_info(c, t);
    if (is_split(c, t) && type_info(c, v.elem).cls == C_XMM && v.count <= 6) cg_fail(c, "more than four floating-point numbers returned in registers");
}

// A vector of `size` bytes (a power of two), at the bottom of an xmm register.
void load_part16(FnCg* c, Reg to, const Mem& m, u32 size) {
    if (size >= 4) {
        x_load(&c->a, size, to, m);
        return;
    }
    x_rm(&c->a, size == 1 ? X_MOVZX8 & ~static_cast<Enc>(E_BRM) : X_MOVZX16, SCRATCH, m);
    x_rr(&c->a, X_MOVD_TO_XMM, to, SCRATCH);
}
void store_part16(FnCg* c, const Mem& m, Reg from, u32 size) {
    if (size >= 4) {
        x_store(&c->a, size, m, from);
        return;
    }
    x_rr(&c->a, X_MOVD_FROM_XMM, from, SCRATCH);
    mov_mr(&c->a, size, m, SCRATCH);
}

const char* convention_not_done(u32 cconv) {
    // C, fast, cold, tail, vectorcall, win64, and the C++ and stdcall ones of x86, which mean nothing here.
    if (cconv == CC_VECTORCALL || cconv == 0 || cconv == 8 || cconv == 9 || cconv == 18 || cconv == 64 || cconv == 65 || cconv == 70 || cconv == 79) return nullptr;
    return "a calling convention other than the usual ones";
}

// Whether an operand that is in a register, and came there from another when it is a value, has what `extend` asks for
// above its width already.
bool is_extended(FnCg* c, Operand o, TypeId t, u32 extend, bool from_register) {
    i32 imm = 0;
    if (const_i32(c, o, t, &imm)) return imm >= 0 || (t == T_I1 && extend == PA_ZEROEXT);
    return from_register && is_value(o) && extend == PA_ZEROEXT && (value_of(c, o)->flags & VF_ZX);
}

}  // namespace

Mem incoming_mem(FnCg* c, u32 slot) { return frame_mem(c, INCOMING_SLOT + static_cast<i32>(8 * slot)); }

// Whether a call at the function's end puts its own arguments where the function's are.
bool reuses_arguments(const FnCg* c) {
    for (u32 b = 0; b < c->f->block_count; b++) {
        const Block& block = c->blocks[b];
        for (u32 i = block.first_inst + block.inst_count; i-- > block.first_inst;) {
            const Inst& inst = c->insts[i];
            if (inst.op == OP_CALL && (inst.sub == TAIL_MUSTTAIL || inst.sub == TAIL_LAST)) return true;
        }
    }
    return false;
}

bool returns_in_memory(FnCg* c, TypeId t) {
    if (type_info(c, t).cls != C_MEM) return false;
    Temp temp = temp_begin(c->scratch);
    Array<ReturnPart> parts = {};
    parts.init(c->scratch);
    u32 gprs = 0, xmms = 0;
    bool fits = return_parts(c, t, 0, &gprs, &xmms, &parts);
    temp_end(temp);
    return !fits;
}

u32 outgoing_size(FnCg* c) {
    Module* m = c->m;
    u32 most = 0;
    bool calls = c->dynamic_stack;
    Array<Part> parts = {};
    parts.init(c->scratch);
    for (u32 i = 0; i < c->f->inst_count; i++) {
        const Inst& inst = c->insts[i];
        switch (inst.op) {
            case OP_CALL: case OP_INVOKE: {
                if (inst.op == OP_CALL && inst.sub == TAIL_LAST) break;  // (a jump: its arguments go where this function's were)
                const CallWords* call = reinterpret_cast<const CallWords*>(c->extra + inst.a);
                const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
                if (const Str* text = called_asm(c, call)) {
                    calls |= inline_asm_calls(*text);
                    break;
                }
                if (u32 which = called_intrinsic(c, call)) {
                    calls |= intrinsic_calls(c, call, which);
                    break;
                }
                calls = true;
                parts.clear();
                if (returns_in_memory(c, inst.type)) parts.push(Part{});
                for (u32 k = 0; k < call->arg_count; k++) {
                    u32 first = parts.count;
                    add_parts(c, k, 0, args[k].type, true, &parts);
                    if (is_hva(c, call->cconv, args[k].type, args[k].attrs) && !mark_hva(&parts, first)) cg_fail(c, "an aggregate of vectors that has no registers");
                }
                most = max_of(most, place_parts(call->cconv, &parts));
                break;
            }
            case OP_FREM: calls = true; break;
            case OP_ATOMICRMW: calls |= inst.sub == RMW_FMAX || inst.sub == RMW_FMIN || type_info(c, inst.type).kind == TY_HALF; break;
            case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FCMP: case OP_FPEXT: case OP_FPTRUNC: case OP_FPTOSI: case OP_FPTOUI:
            case OP_SITOFP: case OP_UITOFP: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: {
                auto may_call = [&](TypeId t) {
                    if (is_vector(c, t)) t = m->types[t].elem;
                    const TyInfo& ti = type_info(c, t);
                    return ti.kind == TY_HALF || ti.cls == C_MEM;
                };
                calls |= may_call(inst.type) || (inst.op >= OP_TRUNC && inst.op <= OP_BITCAST && may_call(inst.b));
                break;
            }
            default: break;
        }
    }
    c->has_calls = calls;
    return calls ? static_cast<u32>(align_up(8 * max_of(most, 4u), 16)) : 0;
}

void call_runtime(FnCg* c, const char* name) { call_ref(&c->a, extern_ref(c, str_from_cstr(name))); }

bool has_f16c(const FnCg* c) { return c->m->fn_attrs[c->m->symbols[c->f->symbol].attrs].flags & FA_F16C; }

void extend_half(FnCg* c) {
    if (has_f16c(c)) vcvtph2ps(&c->a, XMM0, XMM0);
    else call_runtime(c, "__extendhfsf2");
}

void round_to_half(FnCg* c) {
    if (has_f16c(c)) vcvtps2ph(&c->a, XMM0, XMM0, 4);  // (4: as mxcsr says to round)
    else call_runtime(c, "__truncsfhf2");
}

// ---- calls ----------------------------------------------------------------------------------------

// `count` moves from register to register, as if all were made at once. `uses_xscratch`: XSCRATCH is one of them.
void move_at_once(FnCg* c, RegMove* moves, u32 count, bool uses_xscratch) {
    Asm* a = &c->a;
    auto move = [&](Reg to, Reg from) {
        if (is_xmm(to)) x_rr(a, X_MOVAPS, to, from);
        else mov_rr(a, 8, to, from);
    };
    while (count) {
        bool found = false;
        for (u32 k = 0; k < count; k++) {
            bool read = false;
            for (u32 j = 0; j < count; j++) read |= j != k && moves[j].from == moves[k].to;
            if (read) continue;
            move(moves[k].to, moves[k].from);
            moves[k] = moves[--count];
            found = true;
            break;
        }
        if (found) continue;
        // A ring: one of them steps aside.
        if (is_xmm(moves[0].from) && uses_xscratch) {
            // (Where there may be no room for it, two change places: what was in `to` is now in `from`.)
            Reg to = moves[0].to, from = moves[0].from;
            x_rr(a, X_XORPS, to, from);
            x_rr(a, X_XORPS, from, to);
            x_rr(a, X_XORPS, to, from);
            moves[0] = moves[--count];
            for (u32 k = 0; k < count; k++) moves[k].from = moves[k].from == to ? from : moves[k].from == from ? to : moves[k].from;
            for (u32 k = 0; k < count;) {
                if (moves[k].from == moves[k].to) moves[k] = moves[--count];
                else k++;
            }
            continue;
        }
        Reg aside = is_xmm(moves[0].from) ? XSCRATCH : SCRATCH;
        move(aside, moves[0].from);
        Reg was = moves[0].from;
        for (u32 k = 0; k < count; k++) {
            if (moves[k].from == was) moves[k].from = aside;
        }
    }
}

namespace {

// Where a part of an argument, or the callee, is before the registers are set up.
enum : u8 { AT_REG, AT_MEM, AT_OPERAND, AT_ADDRESS };
struct Source {
    Reg reg;
    u8 kind;
    Mem mem;
};

// What the steps of one call share.
struct CallCode {
    const CallWords* words;
    const CallArg* args;
    bool must_tail;     // a jump, after the registers of the function's caller have been restored
    bool variadic;
    bool hidden;        // the result is returned in memory
    Array<Part> parts;
    Source* sources;    // of each part; those in registers (a zero Source) are looked up last, by find_register_arguments
    bool direct;        // the callee is a symbol that the instruction itself names:
    u32 callee_symbol;  // this one
    Source callee;      // when it is not; AT_ADDRESS: it is read through `mem`
    Reg called;         // the register it is called through
};

u32 extension(FnCg* c, const CallCode& call, const Part& p) {
    if (!p.whole || p.fp || p.address || !call.args[p.arg].attrs || type_info(c, p.type).bits >= 32) return 0;
    return c->m->param_attrs[call.args[p.arg].attrs].flags & (PA_ZEROEXT | PA_SIGNEXT);
}

Source source_of(FnCg* c, Operand o, TypeId t) {
    Source s = {};
    s.kind = AT_OPERAND;
    if (!is_value(o)) return s;
    Value* v = value_of(c, o);
    if (v->flags & VF_LAZY) return s;
    s.kind = AT_REG;
    if (v->reg != NO_REG) s.reg = v->reg;
    else if (home_reg(c, v) != NO_REG) s.reg = home_reg(c, v);
    else if (v->flags & VF_IN_MEM) { s.kind = AT_MEM; s.mem = frame_mem(c, v->slot); }
    else s.reg = use_reg(c, o, t);
    return s;
}

// What is passed by address is copied first (the callee may change it); then where each part is that lies in memory.
void find_sources(FnCg* c, u32 i, CallCode* call) {
    Module* m = c->m;
    call->sources = push_array_zero<Source>(c->scratch, u64{call->parts.count} + 1);
    for (u32 n = 0; n < call->parts.count; n++) {
        const Part& p = call->parts[n];
        Source* source = &call->sources[n];
        if (p.arg == IN_MEMORY) {
            source->kind = AT_ADDRESS;
            source->mem = def_mem(c, i);
            continue;
        }
        const CallArg& arg = call->args[p.arg];
        u32 flags = arg.attrs ? m->param_attrs[arg.attrs].flags : 0;
        if (flags & PA_BYVAL) {
            u32 size = static_cast<u32>(type_size(m, m->param_attrs[arg.attrs].type));
            Mem copy = frame_mem(c, temp_slot(c, max_of(size, 16u)));
            copy_mem(c, copy, use_address(c, arg.value), size);
            source->kind = AT_ADDRESS;
            source->mem = copy;
            c->locked = c->taken = 0;
        } else if (p.address) {
            Mem copy = frame_mem(c, temp_slot(c, 16));
            if (p.whole) x_store(&c->a, 16, copy, use_reg(c, arg.value, p.type));
            else copy_mem(c, copy, mem_plus(use_mem(c, arg.value, arg.type), static_cast<i32>(p.offset)), p.size);
            source->kind = AT_ADDRESS;
            source->mem = copy;
            c->locked = c->taken = 0;
        } else if (!p.whole) {
            source->kind = AT_MEM;
            source->mem = mem_plus(use_mem(c, arg.value, arg.type), static_cast<i32>(p.offset));
        }
    }
}

// The stack arguments, one at a time.
void store_stack_arguments(FnCg* c, const Inst& inst, const CallCode& call) {
    Asm* a = &c->a;
    for (u32 n = 0; n < call.parts.count; n++) {
        const Part& p = call.parts[n];
        if (p.reg != NO_REG) continue;
        // (One of the function's own that is passed on is there already.)
        if (inst.sub == TAIL_LAST && call.args[p.arg].value == op_value(p.arg + 1) && !extension(c, call, p)) continue;
        Mem to = call.must_tail ? incoming_mem(c, p.slot) : mem_base(RSP, static_cast<i32>(8 * p.slot));
        const TyInfo ti = p.arg == IN_MEMORY ? type_info(c, T_PTR) : type_info(c, p.type);
        if (call.sources[n].kind == AT_ADDRESS) {
            lea(a, SCRATCH, call.sources[n].mem);
            mov_mr(a, 8, to, SCRATCH);
        } else if (!p.whole) {
            Reg r = p.fp ? XSCRATCH : take_g(c);
            load_scalar(c, r, call.sources[n].mem, p.type);
            x_store(a, ti.size, to, r);
        } else {
            Operand o = call.args[p.arg].value;
            i32 imm = 0;
            u32 extend = extension(c, call, p);
            if (const_i32(c, o, p.type, &imm)) {
                if (extend == PA_ZEROEXT && ti.bits < 32) imm &= static_cast<i32>((1u << ti.bits) - 1);
                mov_mi(a, 8, to, imm);
            } else {
                Reg r = extend == PA_ZEROEXT ? use_zext(c, o, p.type) : extend ? use_sext(c, o, p.type) : use_reg(c, o, p.type);
                x_store(a, ti.size, to, r);
            }
        }
        c->locked = c->taken = 0;
    }
}

// Where the arguments are that are one register value.
void find_register_arguments(FnCg* c, CallCode* call) {
    for (u32 n = 0; n < call->parts.count; n++) {
        const Part& p = call->parts[n];
        if (p.reg != NO_REG && p.arg != IN_MEMORY && call->sources[n].kind == AT_REG) call->sources[n] = source_of(c, call->args[p.arg].value, p.type);
    }
}

// Where the callee is. After the arguments: they have the first choice of registers.
void find_callee(FnCg* c, CallCode* call) {
    const Operand o = call->words->callee;
    call->callee_symbol = op_kind(o) == OPK_GLOBAL ? op_payload(o) : 0;
    call->direct = call->callee_symbol && (symbol_is_plain(c, call->callee_symbol) || c->m->symbols[call->callee_symbol].dll == DLL_IMPORT);
    call->callee.kind = AT_OPERAND;
    if (call->direct) return;
    if (!is_memory(c, o)) {
        call->callee = source_of(c, o, T_PTR);
        return;
    }
    call->callee.mem = use_loaded(c, o);
    call->callee.kind = AT_ADDRESS;
    if (call->callee.mem.base != NO_REG && !is_one_register(call->callee.mem)) {
        call->callee.reg = take_g(c);
        mov_rm(&c->a, 8, call->callee.reg, call->callee.mem);
        call->callee.kind = AT_REG;
    }
}

// From register to register, all at once. A callee that is in a register goes to one that passes nothing, or rax; so does
// the register that it is read through.
void move_registers(FnCg* c, CallCode* call) {
    const Array<Part>& parts = call->parts;
    const Source* sources = call->sources;
    Source* callee = &call->callee;
    RegMove moves[8] = {};
    u32 move_count = 0;
    auto add_move = [&](Reg to, Reg from) {
        if (to != from) moves[move_count++] = RegMove{to, from};
    };
    bool uses_xscratch = false;
    for (u32 n = 0; n < parts.count; n++) {
        if (parts[n].reg == NO_REG) continue;
        if (sources[n].kind == AT_REG) add_move(parts[n].reg, sources[n].reg);
        uses_xscratch |= parts[n].reg == XSCRATCH;
    }
    u32 passing = reg_bit(SCRATCH);
    for (const Part& p : parts) passing |= p.reg == NO_REG ? 0 : reg_bit(p.reg);
    if (call->variadic) passing |= reg_bit(RCX) | reg_bit(RDX) | reg_bit(R8) | reg_bit(R9);
    call->called = RAX;
    if (!call->direct && callee->kind == AT_REG) {
        // (A jump comes after the registers of the function's caller have been restored.)
        if (!call->must_tail && !(passing & reg_bit(callee->reg))) call->called = callee->reg;
        add_move(call->called, callee->reg);
    }
    if (callee->kind == AT_ADDRESS && callee->mem.base != NO_REG) {
        // (Not in the way of an argument that is in rax: that would be a ring.)
        for (u32 k = 0; k < move_count; k++) call->called = moves[k].from == RAX ? R10 : call->called;
        // (An argument that is there already does not mind.)
        bool stays = !(passing & reg_bit(callee->mem.base));
        for (u32 n = 0; n < parts.count && !call->variadic; n++) {
            stays |= parts[n].reg == callee->mem.base && sources[n].kind == AT_REG && sources[n].reg == callee->mem.base && !extension(c, *call, parts[n]);
        }
        if (stays) call->called = callee->mem.base;
        add_move(call->called, callee->mem.base);
        callee->mem.base = call->called;
    }
    move_at_once(c, moves, move_count, uses_xscratch);
}

// Then what comes from memory or is made here, which needs no register but its own.
void load_registers(FnCg* c, const CallCode& call) {
    Asm* a = &c->a;
    c->flags_free = true;
    for (u32 n = 0; n < call.parts.count; n++) {
        const Part& p = call.parts[n];
        const Source& source = call.sources[n];
        if (p.reg == NO_REG) continue;
        Reg to = p.reg;
        c->locked = c->taken = ~0u & ~reg_bit(to);
        if (source.kind == AT_ADDRESS) lea(a, to, source.mem);
        else if (source.kind == AT_MEM && p.whole) x_load(a, type_info(c, p.type).size, to, source.mem);
        else if (source.kind == AT_MEM && p.vector) load_part16(c, to, source.mem, p.size);
        else if (source.kind == AT_MEM) load_scalar(c, to, source.mem, p.type);
        else if (source.kind == AT_OPERAND) load_to(c, to, call.args[p.arg].value, p.type);
        if (u32 extend = extension(c, call, p); extend && !is_extended(c, call.args[p.arg].value, p.type, extend, source.kind == AT_REG)) {
            extend_reg(c, to, to, type_info(c, p.type).bits, extend == PA_SIGNEXT, 4);
        }
    }
    c->flags_free = false;
    if (!call.direct && call.callee.kind == AT_MEM) mov_rm(a, 8, RAX, call.callee.mem);
    if (!call.direct && call.callee.kind == AT_OPERAND) load_to(c, RAX, call.words->callee, T_PTR);
    if (call.variadic) {
        // (The callee does not know which arguments are floating point, so it looks in the general ones.)
        for (u32 n = 0; n < min_of(call.parts.count, 4u); n++) {
            if (call.parts[n].fp) x_rr(a, X_MOVD_FROM_XMM | E_W, ARG_XMM[n], ARG_GPR[n]);
        }
    }
    c->locked = c->taken = 0;
}

// A call that is the function's end: a jump, without this function's frame.
void jump_to_callee(FnCg* c, const Inst& inst, const CallCode& call) {
    Asm* a = &c->a;
    for (u32 n = 0; n < call.parts.count; n++) {
        if (call.sources[n].kind == AT_ADDRESS) cg_fail(c, "a musttail call that passes something by its address");
    }
    if ((inst.flags & CALL_FORWARDS_VARARGS) && c->forward_slot != NO_SLOT) {
        for (u32 n = call.parts.count; n < 4; n++) {
            mov_rm(a, 8, ARG_GPR[n], frame_mem(c, c->forward_slot + static_cast<i32>(8 * n)));
            x_rm(a, X_MOVUPS, ARG_XMM[n], frame_mem(c, c->forward_slot + static_cast<i32>(32 + 16 * n)));
        }
    }
    if (call.callee.kind == AT_ADDRESS) mov_rm(a, 8, RAX, call.callee.mem);
    // (In the last block nothing is left that could make the frame larger.)
    if (c->at + 1 == c->order_count && !c->parts.count) finish_frame(c);
    emit_epilogue(c);
    // (With a frame, Windows takes a jump through a register for the end of an epilogue only when it says 64 bits.)
    if (!call.direct) x_rr(a, 0xFF | (c->saved || c->has_calls || c->frame_size ? E_W : 0), 4, RAX);
    else if (c->m->symbols[call.callee_symbol].dll == DLL_IMPORT) jmp_m(a, mem_ref(ref_make(REF_IMPORT, call.callee_symbol), 0));
    else jmp_ref(a, ref_make(REF_SYMBOL, call.callee_symbol));
}

void call_callee(FnCg* c, const Inst& inst, const CallCode& call) {
    Asm* a = &c->a;
    // (A call that returned to where this one starts would be taken for this one.)
    if (c->eh && c->last_call == asm_at(a)) nops(a, 1);
    u32 start = asm_at(a);
    if (call.callee.kind == AT_ADDRESS) call_m(a, call.callee.mem);
    else if (!call.direct) call_r(a, call.called);
    else if (c->m->symbols[call.callee_symbol].dll == DLL_IMPORT) call_m(a, mem_ref(ref_make(REF_IMPORT, call.callee_symbol), 0));
    else call_ref(a, ref_make(REF_SYMBOL, call.callee_symbol));
    c->last_call = asm_at(a);
    if (c->eh) note_call(c, inst, call.words, start);
}

void take_result(FnCg* c, u32 i, const Inst& inst, const CallCode& call) {
    const TyInfo ti = type_info(c, inst.type);
    if (ti.cls == C_GPR || ti.cls == C_XMM) {
        Reg r = ti.cls == C_GPR ? RAX : XMM0;
        c->taken = c->locked = reg_bit(r);
        def_from(c, i, r);
    } else if (ti.cls == C_MEM && !call.hidden) {
        Array<ReturnPart> returned = {};
        returned.init(c->scratch);
        u32 gprs = 0, xmms = 0;
        return_parts(c, inst.type, 0, &gprs, &xmms, &returned);
        check_returned(c, call.words->cconv, returned);
        Mem to = def_mem(c, i);
        for (const ReturnPart& p : returned) {
            Mem at = mem_plus(to, static_cast<i32>(p.offset));
            if (p.size) store_part16(c, at, p.reg, p.size);
            else store_scalar(c, at, p.reg, p.type);
        }
    }
}

}  // namespace

void gen_call(FnCg* c, u32 i, const Inst& inst) {
    Module* m = c->m;
    const CallWords* words = reinterpret_cast<const CallWords*>(c->extra + inst.a);
    const CallArg* args = reinterpret_cast<const CallArg*>(c->extra + inst.a + CALL_WORDS);
    if (inst.op == OP_INVOKE) gen_unwind_edge(c, words->unwind);
    if (const Str* text = called_asm(c, words)) {
        gen_inline_asm(c, i, inst, words, args, *text);
        return;
    }
    if (u32 which = called_intrinsic(c, words)) {
        gen_intrinsic(c, i, inst, words, args, which);
        return;
    }
    if (const char* why = convention_not_done(words->cconv)) {
        cg_fail(c, "%s", why);
        return;
    }
    CallCode call = {};
    call.words = words;
    call.args = args;
    call.must_tail = inst.sub == TAIL_MUSTTAIL || inst.sub == TAIL_LAST;
    call.variadic = m->types[words->fn_type].flags & TYF_VARARG;
    call.hidden = returns_in_memory(c, inst.type);
    if (call.hidden) check_returned_in_memory(c, words->cconv, inst.type);
    call.parts.init(c->scratch);
    if (call.hidden) {
        Part p = {};
        p.arg = IN_MEMORY;
        call.parts.push(p);
    }
    for (u32 k = 0; k < words->arg_count; k++) {
        if (args[k].attrs && (m->param_attrs[args[k].attrs].flags & (PA_INALLOCA | PA_PREALLOCATED | PA_NEST))) cg_fail(c, "an inalloca, preallocated or nest argument");
        u32 first = call.parts.count;
        add_parts(c, k, 0, args[k].type, true, &call.parts);
        if (is_hva(c, words->cconv, args[k].type, args[k].attrs)) mark_hva(&call.parts, first);
    }
    place_parts(words->cconv, &call.parts);

    find_sources(c, i, &call);
    store_stack_arguments(c, inst, call);
    find_register_arguments(c, &call);
    find_callee(c, &call);
    // Nothing is needed from the values any more but what is now in the places of call.sources and call.callee.
    for (u32 k = 0; k < words->arg_count; k++) consume(c, args[k].value);
    consume(c, words->callee);
    spill_volatile(c);
    c->locked = c->taken = 0;
    move_registers(c, &call);
    load_registers(c, call);
    if (call.must_tail) {
        jump_to_callee(c, inst, call);
        return;
    }
    call_callee(c, inst, call);
    take_result(c, i, inst, call);
    gen_invoke_end(c, inst, words);
}

// ---- returns --------------------------------------------------------------------------------------

bool is_simple_return(const FnCg* c, const Inst& inst) {
    if (!is_value(inst.a)) return true;
    const Value& v = c->values[op_payload(inst.a) - 1];
    return v.var && !(v.flags & (VF_FOLDED | VF_LAZY | VF_DEFERRED));
}

void gen_ret(FnCg* c, const Inst& inst) {
    Asm* a = &c->a;
    if (inst.type != T_VOID) {
        const TyInfo ti = type_info(c, inst.type);
        if (c->sret_hidden) {
            Mem from = use_mem(c, inst.a, inst.type);
            Reg to = take_g(c);
            mov_rm(a, 8, to, frame_mem(c, c->sret_slot));
            copy_mem(c, mem_base(to, 0), from, part_bytes(c, inst.type, false));  // (There may be no more room than that.)
        } else if (ti.cls == C_MEM) {
            Array<ReturnPart> parts = {};
            parts.init(c->scratch);
            u32 gprs = 0, xmms = 0;
            return_parts(c, inst.type, 0, &gprs, &xmms, &parts);
            check_returned(c, c->f->cconv, parts);
            Mem from = use_mem(c, inst.a, inst.type);
            for (const ReturnPart& p : parts) {
                Mem at = mem_plus(from, static_cast<i32>(p.offset));
                if (p.size) load_part16(c, p.reg, at, p.size);
                else load_scalar(c, p.reg, at, p.type);
            }
        } else if (!is_undef(c, inst.a)) {
            Reg r = ti.cls == C_GPR ? RAX : XMM0;
            c->flags_free = true;
            // (Some variable may have been there. Nothing but this value is needed any more.)
            if (is_simple_return(c, inst)) load_to(c, r, inst.a, inst.type);
            else load_fixed(c, r, inst.a, inst.type);
            c->flags_free = false;
            const u32 flags = c->f->ret_attrs ? c->m->param_attrs[c->f->ret_attrs].flags : 0, extend = flags & (PA_ZEROEXT | PA_SIGNEXT);
            if (ti.cls == C_GPR && ti.bits < 32 && extend && !is_extended(c, inst.a, inst.type, extend, true)) {
                extend_reg(c, RAX, RAX, ti.bits, extend & PA_SIGNEXT, 4);
            }
        }
        consume(c, inst.a);
    }
    if (c->sret_slot != NO_SLOT) mov_rm(a, 8, RAX, frame_mem(c, c->sret_slot));
    c->epilogue_used = true;
    if (c->at + 1 < c->part_end) jmp_to(a, c->epilogue);
}

// ---- the function's own arguments -----------------------------------------------------------------

void gen_arguments(FnCg* c) {
    Asm* a = &c->a;
    Module* m = c->m;
    const Symbol& symbol = m->symbols[c->f->symbol];
    if (const char* why = convention_not_done(c->f->cconv)) {
        cg_fail(c, "%s", why);
        return;
    }
    c->saves_arguments = m->types[symbol.type].flags & TYF_VARARG;
    Array<Part> parts = {};
    parts.init(c->scratch);
    TypeId returned = m->type_members[m->types[symbol.type].elem];
    c->sret_hidden = returns_in_memory(c, returned);
    if (c->sret_hidden) {
        check_returned_in_memory(c, c->f->cconv, returned);
        Part p = {};
        p.arg = IN_MEMORY;
        parts.push(p);
    }
    for (u32 k = 0; k < c->f->arg_count; k++) {
        const Inst& arg = c->insts[k];
        u32 flags = arg.a ? m->param_attrs[arg.a].flags : 0;
        if (flags & (PA_INALLOCA | PA_PREALLOCATED | PA_NEST)) cg_fail(c, "an inalloca, preallocated or nest argument");
        u32 first = parts.count;
        add_parts(c, k, 0, arg.type, true, &parts);
        if (is_hva(c, c->f->cconv, arg.type, arg.a) && !mark_hva(&parts, first)) cg_fail(c, "an aggregate of vectors that has no registers");
    }
    place_parts(c->f->cconv, &parts);
    c->arg_slots = parts.count;
    if (c->sret_hidden) {
        c->sret_slot = frame_alloc(c, 8, 8);
        mov_mr(a, 8, frame_mem(c, c->sret_slot), RCX);
    }
    if (c->forwards_arguments) {
        c->forward_slot = frame_alloc(c, 32 + 64, 16);
        for (u32 n = 0; n < 4; n++) {
            mov_mr(a, 8, frame_mem(c, c->forward_slot + static_cast<i32>(8 * n)), ARG_GPR[n]);
            x_rm(a, X_MOVUPS_ST, ARG_XMM[n], frame_mem(c, c->forward_slot + static_cast<i32>(32 + 16 * n)));
        }
    }
    // First what is in registers and stays there or goes to a home of its own: that needs no other register.
    u32 pending = 0, in_xscratch = ~0u;
    const bool stay = parts.count > 4 && !reuses_arguments(c);  // those on the stack are read from there, where that is all
    for (u32 n = 0; n < parts.count; n++) {
        const Part& p = parts[n];
        if (p.reg == NO_REG || p.arg == IN_MEMORY || c->values[p.arg].uses == 0) continue;
        Reg from = p.reg;
        if (p.address) {
            pending |= reg_bit(from);
            continue;
        }
        if (!p.whole) {
            Mem to = mem_plus(def_mem(c, p.arg), static_cast<i32>(p.offset));
            if (p.vector) store_part16(c, to, from, p.size);
            else store_scalar(c, to, from, p.type);
            continue;
        }
        Value* v = &c->values[p.arg];
        Reg home = v->var ? c->vars[v->var].reg : NO_REG;
        if (home != NO_REG) {
            if (p.fp && home != from) x_rr(a, X_MOVAPS, home, from);
            else if (home != from) mov_rr(a, v->size, home, from);
            store_double(c, v);
            continue;
        }
        if (from == XSCRATCH) {
            in_xscratch = p.arg;
            continue;
        }
        c->owner[from] = p.arg + 1;
        v->reg = from;
        def_done(c, p.arg);
        // (Some variable has this register here: the argument is in the frame, or is not needed any more when the variable is made.)
        if (v->reg != NO_REG && !((c->temps | c->leaving) & reg_bit(from))) {
            c->owner[from] = 0;
            v->reg = NO_REG;
        }
    }
    if (in_xscratch != ~0u) {
        // (No value may stay there; one of those before it moves to the frame if it must.)
        c->locked = c->taken = pending;
        x_rr(a, X_MOVAPS, def_reg(c, in_xscratch), XSCRATCH);
        def_done(c, in_xscratch);
    }
    for (u32 n = 0; n < parts.count; n++) {
        const Part& p = parts[n];
        if (p.arg == IN_MEMORY || c->values[p.arg].uses == 0 || (p.reg != NO_REG && !p.address)) continue;
        c->locked = c->taken = pending;
        Value* v = &c->values[p.arg];
        if (p.address) {
            Reg from = p.reg != NO_REG ? p.reg : take_g(c);
            if (p.reg == NO_REG) mov_rm(a, 8, from, incoming_mem(c, p.slot));
            if (p.whole) {
                Reg to = def_reg(c, p.arg);
                x_rm(a, X_MOVUPS, to, mem_base(from, 0));
                def_done(c, p.arg);
            } else {
                copy_mem(c, mem_plus(def_mem(c, p.arg), static_cast<i32>(p.offset)), mem_base(from, 0), p.size);
            }
            pending &= ~reg_bit(from);
        } else if (p.whole && stay && home_reg(c, v) == NO_REG) {
            v->slot = INCOMING_SLOT + static_cast<i32>(8 * p.slot);
            v->flags |= VF_IN_MEM;
        } else if (p.whole) {
            Reg to = def_reg(c, p.arg);
            x_load(a, v->size, to, incoming_mem(c, p.slot));
            def_done(c, p.arg);
        } else {
            Reg via = p.fp ? XSCRATCH : take_g(c);
            x_load(a, type_info(c, p.type).size, via, incoming_mem(c, p.slot));
            store_scalar(c, mem_plus(def_mem(c, p.arg), static_cast<i32>(p.offset)), via, p.type);
        }
    }
    end_inst(c);
}

}  // namespace uc::be
