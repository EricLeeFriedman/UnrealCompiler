// The interpreter (interp.h).
//
// A function's frame is one block of bytes on the interpreter's stack: a cell for the value of each
// instruction, at an offset worked out the first time the function is called. A scalar of up to 64
// bits (integer, float, double, pointer) is a 64-bit cell, kept zero-extended. Everything else
// (wider integers, vectors, structs, arrays) is kept as its bytes in memory are, so a load or a
// store of one is a copy.
//
// Arguments are passed as Windows x64 passes them, whoever calls: an array of 64-bit slots, one per
// argument, a pointer to a copy for what does not fit. That is what a thunk is given, what
// va_start walks, and what the machine code of a function that is not interpreted expects.
#include "backend/interp.h"

#include "base/os.h"

namespace uc::be {

namespace {
Interp g;  // plain-data-ok: static storage is zero
}

Interp* interp() { return &g; }

}  // namespace uc::be

#if UC_INTERP_SUPPORTED

#include <cmath>
#include <csetjmp>
#include <csignal>
#include <cstdarg>
#include <cstdio>
#include <cpuid.h>
#include <sys/mman.h>
#include <unistd.h>

// uc_interp_native_call(function, slots, count, result): calls `function` the Windows x64 way with
// `count` argument slots (the first four go in rcx, rdx, r8, r9 and, as the same bits, in xmm0 to
// xmm3; all of them go on the stack, where the callee's home space and stack arguments are).
// result[0] gets rax, result[1] and result[2] get xmm0.
__asm__(R"(
    .pushsection .text
    .globl uc_interp_native_call
    .type uc_interp_native_call, @function
uc_interp_native_call:
    push %rbp
    mov %rsp, %rbp
    push %rbx
    push %r12
    mov %rcx, %rbx
    mov %rdi, %r10
    mov %rdx, %rax
    cmp $4, %rax
    jae 1f
    mov $4, %rax
1:  add $1, %rax
    and $-2, %rax
    shl $3, %rax
    sub %rax, %rsp
    mov %rdx, %rcx
    mov %rsp, %rdi
    cld
    rep movsq
    mov (%rsp), %rcx
    mov 8(%rsp), %rdx
    mov 16(%rsp), %r8
    mov 24(%rsp), %r9
    movq %rcx, %xmm0
    movq %rdx, %xmm1
    movq %r8, %xmm2
    movq %r9, %xmm3
    call *%r10
    mov %rax, (%rbx)
    movups %xmm0, 8(%rbx)
    lea -16(%rbp), %rsp
    pop %r12
    pop %rbx
    pop %rbp
    ret
    .size uc_interp_native_call, .-uc_interp_native_call
    .popsection
)");
extern "C" void uc_interp_native_call(uc::u64 function, const uc::u64* slots, uc::u64 count, uc::u64* result);

namespace uc::be {

namespace {

enum ValueClass : u8 { VC_VOID = 0, VC_SCALAR, VC_WIDE, VC_VECTOR, VC_AGG };

// What a callee is when it is not a function to call. Found by name (CALLEES below).
enum CalleeKind : u16 {
    IX_NONE = 0,
    IX_UNKNOWN,  // an llvm.* name the interpreter has nothing for: fatal when called
    IX_NOP, IX_MEMCPY, IX_MEMMOVE, IX_MEMSET, IX_VA_START, IX_VA_END, IX_VA_COPY, IX_IS_FPCLASS, IX_FMULADD, IX_FMA,
    IX_OBJECTSIZE, IX_IDENTITY, IX_STACKSAVE, IX_STACKRESTORE, IX_RETURNADDRESS, IX_FRAMEADDRESS, IX_SETJMP, IX_LONGJMP,
    IX_SJLJ_SETJMP, IX_SJLJ_LONGJMP, IX_FABS, IX_COPYSIGN, IX_CTTZ, IX_CTLZ, IX_CTPOP, IX_ABS, IX_UADD_O, IX_SADD_O, IX_USUB_O,
    IX_SSUB_O, IX_UMUL_O, IX_SMUL_O, IX_UADD_SAT, IX_SADD_SAT, IX_USUB_SAT, IX_SSUB_SAT, IX_TRAP, IX_BSWAP, IX_BITREVERSE,
    IX_ZERO, IX_FSHL, IX_FSHR, IX_SMAX, IX_SMIN, IX_UMAX, IX_UMIN, IX_SQRT, IX_TRUNC, IX_ROUND, IX_FLOOR, IX_CEIL, IX_RINT,
    IX_ROUNDEVEN, IX_MAXNUM, IX_MINNUM, IX_POW, IX_POWI, IX_EXP, IX_EXP2, IX_LOG, IX_LOG2, IX_LOG10, IX_SIN, IX_COS,
    IX_PTRMASK, IX_FPTOSI_SAT, IX_FPTOUI_SAT, IX_LROUND, IX_LRINT, IX_IS_CONSTANT,
    IX_REDUCE_ADD, IX_REDUCE_MUL, IX_REDUCE_AND, IX_REDUCE_OR, IX_REDUCE_XOR, IX_REDUCE_SMAX, IX_REDUCE_SMIN, IX_REDUCE_UMAX, IX_REDUCE_UMIN,
};

const u16 IX_X86 = 0x1000;  // a CalleeKind from here on is IX_X86 plus an entry of X86_INTRINSICS

struct CalleeName {
    const char* name;  // matches the symbol's whole name, or its start up to a '.'
    u16 kind;
};
UC_ASSERT_PLAIN_DATA(CalleeName);

const CalleeName CALLEES[] = {
    {"llvm.dbg", IX_NOP}, {"llvm.lifetime", IX_NOP}, {"llvm.prefetch", IX_NOP}, {"llvm.assume", IX_NOP}, {"llvm.donothing", IX_NOP},
    {"llvm.experimental.noalias.scope.decl", IX_NOP}, {"llvm.sideeffect", IX_NOP}, {"llvm.invariant.end", IX_NOP},
    {"llvm.var.annotation", IX_NOP}, {"llvm.pseudoprobe", IX_NOP}, {"llvm.invariant.start", IX_ZERO}, {"llvm.is.constant", IX_IS_CONSTANT},
    {"llvm.memcpy", IX_MEMCPY}, {"llvm.memmove", IX_MEMMOVE}, {"llvm.memset", IX_MEMSET},
    {"llvm.va_start", IX_VA_START}, {"llvm.va_end", IX_VA_END}, {"llvm.va_copy", IX_VA_COPY},
    {"llvm.is.fpclass", IX_IS_FPCLASS}, {"llvm.fmuladd", IX_FMULADD}, {"llvm.fma", IX_FMA}, {"llvm.objectsize", IX_OBJECTSIZE},
    {"llvm.threadlocal.address", IX_IDENTITY}, {"llvm.expect", IX_IDENTITY}, {"llvm.launder.invariant.group", IX_IDENTITY},
    {"llvm.strip.invariant.group", IX_IDENTITY}, {"llvm.ssa.copy", IX_IDENTITY}, {"llvm.annotation", IX_IDENTITY},
    {"llvm.ptr.annotation", IX_IDENTITY}, {"llvm.stacksave", IX_STACKSAVE}, {"llvm.stackrestore", IX_STACKRESTORE},
    {"llvm.returnaddress", IX_RETURNADDRESS}, {"llvm.addressofreturnaddress", IX_FRAMEADDRESS}, {"llvm.frameaddress", IX_FRAMEADDRESS},
    {"llvm.eh.sjlj.setjmp", IX_SJLJ_SETJMP}, {"llvm.eh.sjlj.longjmp", IX_SJLJ_LONGJMP},
    {"setjmp", IX_SETJMP}, {"_setjmp", IX_SETJMP}, {"_setjmpex", IX_SETJMP}, {"__intrinsic_setjmp", IX_SETJMP},
    {"__intrinsic_setjmpex", IX_SETJMP}, {"longjmp", IX_LONGJMP},
    {"llvm.fabs", IX_FABS}, {"llvm.copysign", IX_COPYSIGN}, {"llvm.cttz", IX_CTTZ}, {"llvm.ctlz", IX_CTLZ}, {"llvm.ctpop", IX_CTPOP},
    {"llvm.abs", IX_ABS}, {"llvm.uadd.with.overflow", IX_UADD_O}, {"llvm.sadd.with.overflow", IX_SADD_O},
    {"llvm.usub.with.overflow", IX_USUB_O}, {"llvm.ssub.with.overflow", IX_SSUB_O}, {"llvm.umul.with.overflow", IX_UMUL_O},
    {"llvm.smul.with.overflow", IX_SMUL_O}, {"llvm.uadd.sat", IX_UADD_SAT}, {"llvm.sadd.sat", IX_SADD_SAT},
    {"llvm.usub.sat", IX_USUB_SAT}, {"llvm.ssub.sat", IX_SSUB_SAT}, {"llvm.trap", IX_TRAP}, {"llvm.debugtrap", IX_TRAP},
    {"llvm.ubsantrap", IX_TRAP}, {"llvm.bswap", IX_BSWAP}, {"llvm.bitreverse", IX_BITREVERSE}, {"llvm.fshl", IX_FSHL},
    {"llvm.fshr", IX_FSHR}, {"llvm.smax", IX_SMAX}, {"llvm.smin", IX_SMIN}, {"llvm.umax", IX_UMAX}, {"llvm.umin", IX_UMIN},
    {"llvm.sqrt", IX_SQRT}, {"llvm.trunc", IX_TRUNC}, {"llvm.round", IX_ROUND}, {"llvm.floor", IX_FLOOR}, {"llvm.ceil", IX_CEIL},
    {"llvm.rint", IX_RINT}, {"llvm.nearbyint", IX_RINT}, {"llvm.roundeven", IX_ROUNDEVEN}, {"llvm.maxnum", IX_MAXNUM},
    {"llvm.minnum", IX_MINNUM}, {"llvm.maximumnum", IX_MAXNUM}, {"llvm.minimumnum", IX_MINNUM}, {"llvm.pow", IX_POW},
    {"llvm.powi", IX_POWI}, {"llvm.exp", IX_EXP}, {"llvm.exp2", IX_EXP2}, {"llvm.log", IX_LOG}, {"llvm.log2", IX_LOG2},
    {"llvm.log10", IX_LOG10}, {"llvm.sin", IX_SIN}, {"llvm.cos", IX_COS}, {"llvm.ptrmask", IX_PTRMASK},
    {"llvm.fptosi.sat", IX_FPTOSI_SAT}, {"llvm.fptoui.sat", IX_FPTOUI_SAT}, {"llvm.lround", IX_LROUND}, {"llvm.llround", IX_LROUND},
    {"llvm.lrint", IX_LRINT}, {"llvm.llrint", IX_LRINT},
    {"llvm.vector.reduce.add", IX_REDUCE_ADD}, {"llvm.vector.reduce.mul", IX_REDUCE_MUL}, {"llvm.vector.reduce.and", IX_REDUCE_AND},
    {"llvm.vector.reduce.or", IX_REDUCE_OR}, {"llvm.vector.reduce.xor", IX_REDUCE_XOR}, {"llvm.vector.reduce.smax", IX_REDUCE_SMAX},
    {"llvm.vector.reduce.smin", IX_REDUCE_SMIN}, {"llvm.vector.reduce.umax", IX_REDUCE_UMAX}, {"llvm.vector.reduce.umin", IX_REDUCE_UMIN},
};

u16 x86_kind_of(Str name);

u16 callee_kind_of(Str name) {
    u16 found = IX_NONE;
    u64 found_len = 0;
    for (const CalleeName& c : CALLEES) {
        u64 len = strlen(c.name);
        if (name.len < len || memcmp(name.data, c.name, len) != 0) continue;
        if (name.len != len && name.data[len] != '.') continue;
        if (c.name[0] != 'l' && name.len != len) continue;  // (a C name matches whole)
        if (len > found_len) {
            found = c.kind;
            found_len = len;
        }
    }
    if (name.len > 9 && memcmp(name.data, "llvm.x86.", 9) == 0) return x86_kind_of(Str{name.data + 9, name.len - 9});
    if (!found && name.len > 5 && memcmp(name.data, "llvm.", 5) == 0) return IX_UNKNOWN;
    return found;
}

// The program asked for what the interpreter does not have. (121 is ucc-objrun's "unsupported".)
[[noreturn]] void unsupported(const char* format, ...) {
    va_list args;  // plain-data-ok: va_start fills it
    va_start(args, format);
    fflush(stdout);
    fprintf(stderr, "ucc-objrun: the interpreter does not do this: ");
    vfprintf(stderr, format, args);
    fputc('\n', stderr);
    fflush(stderr);
    va_end(args);
    _exit(121);
}

inline u64 mask_bits(u64 v, u32 bits) { return bits >= 64 ? v : v & ((u64{1} << bits) - 1); }
inline i64 sext_bits(u64 v, u32 bits) {
    if (bits >= 64 || bits == 0) return static_cast<i64>(v);
    u32 shift = 64 - bits;
    return static_cast<i64>(v << shift) >> shift;
}
inline u64 load_u64(const u8* p) { u64 v; memcpy(&v, p, 8); return v; }  // plain-data-ok: memcpy fills it
inline void store_u64(u8* p, u64 v) { memcpy(p, &v, 8); }
inline float as_float(u64 bits) { float f; u32 narrow = static_cast<u32>(bits); memcpy(&f, &narrow, 4); return f; }  // plain-data-ok: memcpy fills it
inline double as_double(u64 bits) { double d; memcpy(&d, &bits, 8); return d; }  // plain-data-ok: memcpy fills it
inline u64 float_bits(float f) { u32 narrow; memcpy(&narrow, &f, 4); return narrow; }  // plain-data-ok: memcpy fills it
inline u64 double_bits(double d) { u64 bits; memcpy(&bits, &d, 8); return bits; }  // plain-data-ok: memcpy fills it

using u128 = unsigned __int128;
using i128 = __int128;
inline u128 mask_wide(u128 v, u32 bits) { return bits >= 128 ? v : v & ((u128{1} << bits) - 1); }
inline i128 sext_wide(u128 v, u32 bits) {
    if (bits >= 128) return static_cast<i128>(v);
    u32 shift = 128 - bits;
    return static_cast<i128>(v << shift) >> shift;
}

// ---- types ----------------------------------------------------------------------------------------

[[gnu::noinline]] const InterpType& type_info_slow(InterpModule* im, TypeId t) {
    Module* m = im->m;
    if (t >= im->type_capacity) {
        u32 capacity = max_of<u32>(m->types.count * 2, t + 64);
        InterpType* grown = push_array_zero<InterpType>(&g.memory, capacity);
        memcpy(grown, im->types, u64{im->type_capacity} * sizeof(InterpType));
        im->types = grown;
        im->type_capacity = capacity;
    }
    InterpType info = {};
    const Type type = m->types[t];
    info.ready = 1;
    info.kind = type.kind;
    switch (type.kind) {
        case TY_VOID: case TY_LABEL: case TY_TOKEN: case TY_METADATA: case TY_FUNCTION:
            info.cls = VC_VOID;
            info.cell = 8;
            im->types[t] = info;
            return im->types[t];
        case TY_INT:
            info.bits = static_cast<u32>(type.count);
            info.cls = type.count <= 64 ? VC_SCALAR : VC_WIDE;
            if (type.count > 128) info.cls = VC_AGG;  // (copied, never computed with)
            break;
        case TY_FLOAT:
            info.bits = 32;
            info.cls = VC_SCALAR;
            break;
        case TY_DOUBLE: case TY_PTR:
            info.bits = 64;
            info.cls = VC_SCALAR;
            break;
        case TY_HALF:
            info.bits = 16;
            info.cls = VC_SCALAR;
            break;
        case TY_VECTOR:
            info.cls = VC_VECTOR;
            info.elem = type.elem;
            info.count = static_cast<u32>(type.count);
            break;
        default:
            info.cls = VC_AGG;
            break;
    }
    if (type.kind == TY_STRUCT && (type.flags & TYF_OPAQUE)) unsupported("a value of a type that was never defined");
    info.size = type_size(m, t);
    u64 store = type_store_size(m, t);
    if (type.kind == TY_VECTOR) {
        // (Kept as its elements one after the other, each in whole bytes: an i1 is a byte.)
        u64 stride = max_of<u64>(type_store_size(m, type.elem), 1);
        info.size = max_of(info.size, stride * type.count);
        if (m->types[type.elem].kind == TY_INT && m->types[type.elem].count < 8) store = stride * type.count;
    }
    u64 cell = info.cls == VC_SCALAR ? 8 : align_up(max_of<u64>(max_of(info.size, store), 8), 8);
    if (info.cls == VC_WIDE) cell = max_of<u64>(cell, 16);
    // (A type of 4 GB or more is the type of memory, never of a value: no frame holds one.)
    info.store = static_cast<u32>(min_of<u64>(store, 0xFFFFFFF0));
    info.cell = static_cast<u32>(min_of<u64>(cell, 0xFFFFFFF0));
    im->types[t] = info;
    return im->types[t];
}

inline const InterpType& type_info(InterpModule* im, TypeId t) {
    if (t < im->type_capacity && im->types[t].ready) [[likely]] return im->types[t];
    return type_info_slow(im, t);
}

// ---- symbols and constants ------------------------------------------------------------------------

inline u64 symbol_addr(InterpModule* im, u32 symbol) {
    u64 address = im->symbol_address[symbol];
    if (!address) [[unlikely]] {
        address = g.resolve(im, symbol);
        im->symbol_address[symbol] = address;
    }
    return address;
}

// A block's address: its function's, plus one, plus its number. (Never called; told apart by indirectbr.)
inline u64 block_address(InterpModule* im, u32 function_symbol, u32 block) { return symbol_addr(im, function_symbol) + 1 + block; }

u64 addr_value(InterpModule* im, const ConstAddr& a) {
    u64 v = 0;
    if (a.block) {
        v = block_address(im, a.symbol, a.block - 1);
    } else if (a.symbol) {
        v = symbol_addr(im, a.symbol);
    }
    v += static_cast<u64>(a.addend);
    if (a.minus_block) {
        v -= block_address(im, a.minus, a.minus_block - 1);
    } else if (a.minus) {
        v -= symbol_addr(im, a.minus);
    }
    return v;
}

[[gnu::noinline]] u64 const_scalar(InterpModule* im, u32 index, const InterpType& ti) {
    const Const c = im->m->consts[index];
    switch (c.kind) {
        case CK_INT: case CK_FP: return c.bits;
        case CK_ADDR: return mask_bits(addr_value(im, im->m->addrs[static_cast<u32>(c.bits)]), ti.bits);
        case CK_BIGINT: return mask_bits(im->m->words[static_cast<u32>(c.bits)], ti.bits);
        default: return 0;  // zero, undef, poison
    }
}

u8* zeros(u64 size) {
    if (size > g.zeros_size) {
        g.zeros_size = align_up(max_of<u64>(size, 4096), 4096);
        g.zeros = push_array_zero<u8>(&g.memory, g.zeros_size);
    }
    return g.zeros;
}

// Writes a constant operand of type `t` to memory, as a store would.
void write_constant(InterpModule* im, u8* dst, Operand o, TypeId t) {
    Module* m = im->m;
    const InterpType& ti = type_info(im, t);
    switch (op_kind(o)) {
        case OPK_IMM: {
            i64 v = op_imm_value(o);
            i64 wide[4] = {v, v < 0 ? -1 : 0, v < 0 ? -1 : 0, v < 0 ? -1 : 0};
            memcpy(dst, wide, min_of<u64>(ti.store, sizeof(wide)));
            return;
        }
        case OPK_GLOBAL: {
            u64 v = symbol_addr(im, op_payload(o));
            memcpy(dst, &v, 8);
            return;
        }
        case OPK_VALUE: unsupported("a constant that names an instruction");
        default: break;
    }
    const Const c = m->consts[op_payload(o)];
    switch (c.kind) {
        case CK_INT: case CK_FP: memcpy(dst, &c.bits, min_of<u64>(ti.store, 8)); return;
        case CK_BIGINT: memcpy(dst, &m->words[static_cast<u32>(c.bits)], ti.store); return;
        case CK_ADDR: {
            u64 v = addr_value(im, m->addrs[static_cast<u32>(c.bits)]);
            memcpy(dst, &v, min_of<u64>(ti.store, 8));
            return;
        }
        case CK_BYTES: memcpy(dst, m->data.data + c.bits, ti.size); return;
        case CK_AGG: {
            const Operand* elems = m->const_elems.data + c.bits;
            const Type type = m->types[t];
            if (type.kind == TY_STRUCT) {
                for (u64 i = 0; i < type.count; i++) write_constant(im, dst + type_member_offset(m, t, i), elems[i], type_member(m, t, i));
            } else {
                u64 stride = type.kind == TY_VECTOR ? max_of<u64>(type_store_size(m, type.elem), 1) : type_size(m, type.elem);
                for (u64 i = 0; i < type.count; i++) write_constant(im, dst + i * stride, elems[i], type.elem);
            }
            return;
        }
        default: memset(dst, 0, max_of<u64>(ti.size, ti.store)); return;
    }
}

// The bytes of a constant that is not a scalar.
[[gnu::noinline]] const u8* constant_bytes(InterpModule* im, u32 index, TypeId t) {
    const Const c = im->m->consts[index];
    const InterpType& ti = type_info(im, t);
    if (c.kind <= CK_POISON || c.kind == CK_NONE_TOKEN) return zeros(ti.cell);
    if (im->const_bytes[index]) return im->const_bytes[index];
    u8* bytes = push_array_zero<u8>(&g.memory, ti.cell);
    write_constant(im, bytes, op_const(index), t);
    im->const_bytes[index] = bytes;
    return bytes;
}

// ---- an activation --------------------------------------------------------------------------------

struct Act {
    InterpModule* im;
    const Function* f;
    const Inst* insts;
    const u32* off;    // the cells' offsets, by instruction of the function
    const u32* extra;
    u8* cells;
    u64* slots;        // the arguments, as they were passed
    u8* result;
    u64 mark;          // the stack when it was entered
    u64 slot_mark;     // and the program's stack slots
    u64 activation;
};
UC_ASSERT_PLAIN_DATA(Act);

inline u64 scalar(const Act* a, Operand o, const InterpType& ti) {
    switch (op_kind(o)) {
        case OPK_VALUE: return load_u64(a->cells + a->off[op_payload(o) - 1]);
        case OPK_IMM: return mask_bits(static_cast<u64>(op_imm_value(o)), ti.bits);
        case OPK_GLOBAL: return symbol_addr(a->im, op_payload(o));
        default: return const_scalar(a->im, op_payload(o), ti);
    }
}
inline u64 scalar(const Act* a, Operand o, TypeId t) { return scalar(a, o, type_info(a->im, t)); }
// An operand that is a pointer.
inline u64 pointer(const Act* a, Operand o) {
    if (op_kind(o) == OPK_VALUE) [[likely]] return load_u64(a->cells + a->off[op_payload(o) - 1]);
    if (op_kind(o) == OPK_GLOBAL) return symbol_addr(a->im, op_payload(o));
    return scalar(a, o, T_PTR);
}

// The bytes of an operand that is not a scalar. (A small integer for a wide type is written to the stack.)
const u8* operand_bytes(const Act* a, Operand o, TypeId t) {
    switch (op_kind(o)) {
        case OPK_VALUE: return a->cells + a->off[op_payload(o) - 1];
        case OPK_CONST: return constant_bytes(a->im, op_payload(o), t);
        default: {
            const InterpType& ti = type_info(a->im, t);
            u8* temp = static_cast<u8*>(arena_push(&g.stack, ti.cell, 16));
            memset(temp, 0, ti.cell);
            write_constant(a->im, temp, o, t);
            return temp;
        }
    }
}

inline u128 wide(const Act* a, Operand o, const InterpType& ti, TypeId t) {
    if (op_kind(o) == OPK_IMM) return mask_wide(static_cast<u128>(static_cast<i128>(op_imm_value(o))), ti.bits);
    u128 v = 0;
    memcpy(&v, operand_bytes(a, o, t), 16);
    return mask_wide(v, ti.bits);
}
inline void store_wide(u8* cell, u128 v, u32 bits) {
    v = mask_wide(v, bits);
    memcpy(cell, &v, 16);
}

// An operand's value as a frame keeps it.
inline void operand_to_cell(const Act* a, u8* cell, Operand o, TypeId t) {
    const InterpType& ti = type_info(a->im, t);
    if (ti.cls == VC_SCALAR) {
        store_u64(cell, scalar(a, o, ti));
    } else if (ti.cls != VC_VOID) {
        memmove(cell, operand_bytes(a, o, t), ti.cell);
    }
}

// Memory to a cell and back.
// (The sizes nearly every load and store has are read and written directly: a memcpy of a size
// the compiler cannot see is a call. The address is the program's: a null one is the program's
// fault, to be reported as the fault it is on the machine, not as the interpreter's.)
#define UC_PROGRAM_MEMORY __attribute__((no_sanitize("undefined")))
UC_PROGRAM_MEMORY inline u64 load_bytes(const u8* p, u64 size) {
    switch (size) {
        case 8: { u64 v; memcpy(&v, p, 8); return v; }  // plain-data-ok: filled by the memcpy
        case 4: { u32 v; memcpy(&v, p, 4); return v; }  // plain-data-ok: filled by the memcpy
        case 1: return *p;
        case 2: { u16 v; memcpy(&v, p, 2); return v; }  // plain-data-ok: filled by the memcpy
        default: {
            u64 v = 0;
            memcpy(&v, p, size);
            return v;
        }
    }
}
UC_PROGRAM_MEMORY inline void store_bytes(u8* p, u64 v, u64 size) {
    switch (size) {
        case 8: memcpy(p, &v, 8); break;
        case 4: memcpy(p, &v, 4); break;
        case 1: *p = static_cast<u8>(v); break;
        case 2: memcpy(p, &v, 2); break;
        default: memcpy(p, &v, size); break;
    }
}
inline u64 load_scalar(const u8* p, const InterpType& ti) { return mask_bits(load_bytes(p, ti.store), ti.bits); }
inline void load_to_cell(u8* cell, const u8* p, const InterpType& ti) {
    if (ti.cls == VC_SCALAR) {
        store_u64(cell, load_scalar(p, ti));
    } else {
        memcpy(cell, p, ti.store);
    }
}
inline void operand_to_memory(const Act* a, u8* p, Operand o, TypeId t) {
    const InterpType& ti = type_info(a->im, t);
    if (ti.cls == VC_SCALAR) {
        u64 v = scalar(a, o, ti);
        store_bytes(p, v, ti.store);
    } else if (ti.cls != VC_VOID) {
        memmove(p, operand_bytes(a, o, t), ti.store);
    }
}

// ---- arithmetic on scalars ------------------------------------------------------------------------

[[gnu::noinline]] u64 divide(u8 op, u64 x, u64 y, u32 bits) {
    // (A division by zero, and the most negative number by -1, end the program as the machine's own would.)
    if (y == 0 || ((op == OP_SDIV || op == OP_SREM) && sext_bits(y, bits) == -1 && sext_bits(x, bits) == sext_bits(u64{1} << (bits - 1), bits))) {
        fflush(stdout);
        raise(SIGFPE);
        _exit(136);
    }
    switch (op) {
        case OP_UDIV: return x / y;
        case OP_UREM: return x % y;
        case OP_SDIV: return static_cast<u64>(sext_bits(x, bits) / sext_bits(y, bits));
        default: return static_cast<u64>(sext_bits(x, bits) % sext_bits(y, bits));
    }
}

inline u64 int_binary(u8 op, u64 x, u64 y, u32 bits) {
    switch (op) {
        case OP_ADD: return mask_bits(x + y, bits);
        case OP_SUB: return mask_bits(x - y, bits);
        case OP_MUL: return mask_bits(x * y, bits);
        case OP_UDIV: case OP_UREM: case OP_SDIV: case OP_SREM: return mask_bits(divide(op, x, y, bits), bits);
        case OP_SHL: return y >= bits ? 0 : mask_bits(x << y, bits);
        case OP_LSHR: return y >= bits ? 0 : x >> y;
        case OP_ASHR: return mask_bits(static_cast<u64>(sext_bits(x, bits) >> (y >= bits ? bits - 1 : y)), bits);
        case OP_AND: return x & y;
        case OP_OR: return x | y;
        default: return x ^ y;
    }
}

[[gnu::noinline]] double half_value(u64 bits) {
    u16 raw = static_cast<u16>(bits);
    _Float16 h = 0;
    memcpy(&h, &raw, 2);
    return static_cast<double>(h);
}
[[gnu::noinline]] u64 half_bits(double v) {
    _Float16 h = static_cast<_Float16>(v);
    u16 raw = 0;
    memcpy(&raw, &h, 2);
    return raw;
}
inline u64 fp_binary(u8 op, u64 x, u64 y, u32 bits) {
    if (bits == 32) {
        float a = as_float(x), b = as_float(y);
        switch (op) {
            case OP_FADD: return float_bits(a + b);
            case OP_FSUB: return float_bits(a - b);
            case OP_FMUL: return float_bits(a * b);
            case OP_FDIV: return float_bits(a / b);
            default: return float_bits(fmodf(a, b));
        }
    }
    if (bits == 16) [[unlikely]] return half_bits(as_double(fp_binary(op, double_bits(half_value(x)), double_bits(half_value(y)), 64)));
    double a = as_double(x), b = as_double(y);
    switch (op) {
        case OP_FADD: return double_bits(a + b);
        case OP_FSUB: return double_bits(a - b);
        case OP_FMUL: return double_bits(a * b);
        case OP_FDIV: return double_bits(a / b);
        default: return double_bits(fmod(a, b));
    }
}

inline u64 int_compare(u8 predicate, u64 x, u64 y, u32 bits) {
    switch (predicate) {
        case P_EQ: return x == y;
        case P_NE: return x != y;
        case P_UGT: return x > y;
        case P_UGE: return x >= y;
        case P_ULT: return x < y;
        case P_ULE: return x <= y;
        case P_SGT: return sext_bits(x, bits) > sext_bits(y, bits);
        case P_SGE: return sext_bits(x, bits) >= sext_bits(y, bits);
        case P_SLT: return sext_bits(x, bits) < sext_bits(y, bits);
        default: return sext_bits(x, bits) <= sext_bits(y, bits);
    }
}

inline u64 fp_compare(u8 predicate, u64 x, u64 y, u32 bits) {
    double a = bits == 32 ? static_cast<double>(as_float(x)) : bits == 16 ? half_value(x) : as_double(x);
    double b = bits == 32 ? static_cast<double>(as_float(y)) : bits == 16 ? half_value(y) : as_double(y);
    bool unordered = a != a || b != b;
    switch (predicate) {
        case P_FALSE: return 0;
        case P_OEQ: return !unordered && a == b;
        case P_OGT: return !unordered && a > b;
        case P_OGE: return !unordered && a >= b;
        case P_OLT: return !unordered && a < b;
        case P_OLE: return !unordered && a <= b;
        case P_ONE: return !unordered && a != b;
        case P_ORD: return !unordered;
        case P_UEQ: return unordered || a == b;
        case P_FUGT: return unordered || a > b;
        case P_FUGE: return unordered || a >= b;
        case P_FULT: return unordered || a < b;
        case P_FULE: return unordered || a <= b;
        case P_UNE: return unordered || a != b;
        case P_UNO: return unordered;
        default: return 1;
    }
}

// A float or double to an integer the way the machine's own instructions do it (an out-of-range
// value gives the most negative number of the register the conversion is done in).
inline double fp_of(u64 bits, u32 width) {
    if (width == 16) [[unlikely]] return half_value(bits);
    return width == 32 ? static_cast<double>(as_float(bits)) : as_double(bits);
}
inline u64 fp_bits(double v, u32 width) {
    if (width == 16) [[unlikely]] return half_bits(v);
    return width == 32 ? float_bits(static_cast<float>(v)) : double_bits(v);
}

inline u64 fp_to_int(double v, u32 bits, bool is_signed) {
    if (is_signed) {
        if (bits <= 32) return mask_bits(static_cast<u64>(static_cast<i64>(v == v && v > -2147483649.0 && v < 2147483648.0 ? static_cast<i32>(v) : INT32_MIN)), bits);
        return mask_bits(v == v && v >= -9223372036854775808.0 && v < 9223372036854775808.0 ? static_cast<u64>(static_cast<i64>(v)) : u64{1} << 63, bits);
    }
    if (bits <= 32) return mask_bits(v == v && v >= -9223372036854775808.0 && v < 9223372036854775808.0 ? static_cast<u64>(static_cast<i64>(v)) : u64{1} << 63, bits);
    if (v != v) return u64{1} << 63;
    if (v >= 9223372036854775808.0) return v < 18446744073709551616.0 ? static_cast<u64>(static_cast<i64>(v - 9223372036854775808.0)) ^ (u64{1} << 63) : ~u64{0};
    return v > -9223372036854775808.0 ? static_cast<u64>(static_cast<i64>(v)) : u64{1} << 63;
}

// A cast between two scalars.
inline u64 cast_scalar(u8 op, u64 v, const InterpType& from, const InterpType& to) {
    switch (op) {
        case OP_TRUNC: case OP_PTRTOINT: return mask_bits(v, to.bits);
        case OP_SEXT: return mask_bits(static_cast<u64>(sext_bits(v, from.bits)), to.bits);
        case OP_FPTRUNC: return to.bits == 32 && from.bits == 64 ? float_bits(static_cast<float>(as_double(v))) : fp_bits(fp_of(v, from.bits), to.bits);
        case OP_FPEXT: return to.bits == 64 && from.bits == 32 ? double_bits(static_cast<double>(as_float(v))) : fp_bits(fp_of(v, from.bits), to.bits);
        case OP_FPTOUI: return fp_to_int(fp_of(v, from.bits), to.bits, false);
        case OP_FPTOSI: return fp_to_int(fp_of(v, from.bits), to.bits, true);
        case OP_UITOFP: return to.bits == 32 ? float_bits(static_cast<float>(v)) : to.bits == 64 ? double_bits(static_cast<double>(v)) : fp_bits(static_cast<double>(v), to.bits);
        case OP_SITOFP: {
            i64 value = sext_bits(v, from.bits);
            return to.bits == 32 ? float_bits(static_cast<float>(value)) : to.bits == 64 ? double_bits(static_cast<double>(value)) : fp_bits(static_cast<double>(value), to.bits);
        }
        default: return v;  // zext, inttoptr, bitcast
    }
}

inline u128 wide_binary(u8 op, u128 x, u128 y, u32 bits) {
    switch (op) {
        case OP_ADD: return x + y;
        case OP_SUB: return x - y;
        case OP_MUL: return x * y;
        case OP_UDIV: case OP_UREM: case OP_SDIV: case OP_SREM:
            if (y == 0) {
                fflush(stdout);
                raise(SIGFPE);
                _exit(136);
            }
            if (op == OP_UDIV) return x / y;
            if (op == OP_UREM) return x % y;
            if (op == OP_SDIV) return static_cast<u128>(sext_wide(x, bits) / sext_wide(y, bits));
            return static_cast<u128>(sext_wide(x, bits) % sext_wide(y, bits));
        case OP_SHL: return y >= bits ? 0 : x << static_cast<u32>(y);
        case OP_LSHR: return y >= bits ? 0 : x >> static_cast<u32>(y);
        case OP_ASHR: return static_cast<u128>(sext_wide(x, bits) >> (y >= bits ? bits - 1 : static_cast<u32>(y)));
        case OP_AND: return x & y;
        case OP_OR: return x | y;
        default: return x ^ y;
    }
}

inline u64 wide_compare(u8 predicate, u128 x, u128 y, u32 bits) {
    switch (predicate) {
        case P_EQ: return x == y;
        case P_NE: return x != y;
        case P_UGT: return x > y;
        case P_UGE: return x >= y;
        case P_ULT: return x < y;
        case P_ULE: return x <= y;
        case P_SGT: return sext_wide(x, bits) > sext_wide(y, bits);
        case P_SGE: return sext_wide(x, bits) >= sext_wide(y, bits);
        case P_SLT: return sext_wide(x, bits) < sext_wide(y, bits);
        default: return sext_wide(x, bits) <= sext_wide(y, bits);
    }
}

// ---- integers wider than 128 bits -----------------------------------------------------------------
//
// Rare (clang makes an i129 to check a 128-bit multiplication for overflow), so not fast: a value is
// BIG_WORDS words, the low one first, and every operation works on all of them. A frame keeps such a
// value as it keeps an aggregate, in whole words.

constexpr u32 BIG_WORDS = 64;
constexpr u32 BIG_BITS = BIG_WORDS * 64;

// Makes every bit from `bits` up a copy of the top bit (`sign`) or zero.
void big_extend(u64* w, u32 bits, bool sign) {
    if (bits >= BIG_BITS) return;
    u32 word = bits / 64, bit = bits % 64;
    bool negative = sign && bits && ((w[(bits - 1) / 64] >> ((bits - 1) % 64)) & 1);
    u64 fill = negative ? ~u64{0} : 0;
    if (bit) {
        u64 low = (u64{1} << bit) - 1;
        w[word] = (w[word] & low) | (fill & ~low);
        word++;
    }
    for (; word < BIG_WORDS; word++) w[word] = fill;
}

// An integer operand of any width, extended to all the words.
void big_read(const Act* a, Operand o, const InterpType& ti, TypeId t, u64* w, bool sign) {
    // (A word is kept spare, so that no step of a division or a negation runs out of bits.)
    if (ti.bits > BIG_BITS - 64) unsupported("arithmetic on an integer of more than %u bits", BIG_BITS - 64);
    memset(w, 0, BIG_WORDS * 8);
    if (ti.cls == VC_SCALAR) {
        w[0] = scalar(a, o, ti);
    } else if (op_kind(o) == OPK_IMM) {
        i64 v = op_imm_value(o);
        for (u32 i = 0; i < BIG_WORDS; i++) w[i] = v < 0 ? ~u64{0} : 0;
        w[0] = static_cast<u64>(v);
    } else {
        memcpy(w, operand_bytes(a, o, t), min_of<u64>(ti.store, BIG_WORDS * 8));
    }
    big_extend(w, ti.bits, sign);
}

// To a frame's cell (or a member of a struct in one), cut to the type's bits.
void big_write(u8* dst, const InterpType& ti, u64* w, u64 bytes) {
    big_extend(w, ti.bits, false);
    memcpy(dst, w, min_of<u64>(bytes, BIG_WORDS * 8));
}

bool big_is_zero(const u64* w) {
    for (u32 i = 0; i < BIG_WORDS; i++) {
        if (w[i]) return false;
    }
    return true;
}
bool big_equal(const u64* x, const u64* y) { return memcmp(x, y, BIG_WORDS * 8) == 0; }
bool big_less(const u64* x, const u64* y) {  // unsigned
    for (u32 i = BIG_WORDS; i-- > 0;) {
        if (x[i] != y[i]) return x[i] < y[i];
    }
    return false;
}
void big_add(u64* r, const u64* x, const u64* y) {
    u64 carry = 0;
    for (u32 i = 0; i < BIG_WORDS; i++) {
        u128 sum = static_cast<u128>(x[i]) + y[i] + carry;
        r[i] = static_cast<u64>(sum);
        carry = static_cast<u64>(sum >> 64);
    }
}
void big_sub(u64* r, const u64* x, const u64* y) {
    u64 borrow = 0;
    for (u32 i = 0; i < BIG_WORDS; i++) {
        u128 difference = static_cast<u128>(x[i]) - y[i] - borrow;
        r[i] = static_cast<u64>(difference);
        borrow = static_cast<u64>(difference >> 64) & 1;
    }
}
void big_negate(u64* w) {
    u64 zero[BIG_WORDS] = {};
    u64 x[BIG_WORDS];  // plain-data-ok: copied from w below
    memcpy(x, w, sizeof(x));
    big_sub(w, zero, x);
}
void big_mul(u64* r, const u64* x, const u64* y) {  // the low BIG_WORDS words of the product
    u64 out[BIG_WORDS] = {};
    for (u32 i = 0; i < BIG_WORDS; i++) {
        if (!x[i]) continue;
        u64 carry = 0;
        for (u32 j = 0; i + j < BIG_WORDS; j++) {
            u128 t = static_cast<u128>(x[i]) * y[j] + out[i + j] + carry;
            out[i + j] = static_cast<u64>(t);
            carry = static_cast<u64>(t >> 64);
        }
    }
    memcpy(r, out, sizeof(out));
}
void big_shift_left(u64* w, u32 by) {
    u32 words = by / 64, bits = by % 64;
    for (u32 i = BIG_WORDS; i-- > 0;) {
        u64 v = i >= words ? w[i - words] << bits : 0;
        if (bits && i > words) v |= w[i - words - 1] >> (64 - bits);
        w[i] = v;
    }
}
void big_shift_right(u64* w, u32 by) {  // what comes in at the top is zero
    u32 words = by / 64, bits = by % 64;
    for (u32 i = 0; i < BIG_WORDS; i++) {
        u64 v = i + words < BIG_WORDS ? w[i + words] >> bits : 0;
        if (bits && i + words + 1 < BIG_WORDS) v |= w[i + words + 1] << (64 - bits);
        w[i] = v;
    }
}
// x / y and x % y, unsigned, a bit at a time.
void big_divide(u64* quotient, u64* remainder, const u64* x, const u64* y) {
    u64 q[BIG_WORDS] = {}, rem[BIG_WORDS] = {};
    for (u32 i = BIG_BITS; i-- > 0;) {
        big_shift_left(rem, 1);
        rem[0] |= (x[i / 64] >> (i % 64)) & 1;
        if (!big_less(rem, y)) {
            big_sub(rem, rem, y);
            q[i / 64] |= u64{1} << (i % 64);
        }
    }
    memcpy(quotient, q, sizeof(q));
    memcpy(remainder, rem, sizeof(rem));
}

// x op y for an integer type of `bits` bits. The operands were read extended (by sign for the
// operations that need it: see big_needs_sign).
inline bool big_needs_sign(u8 op) { return op == OP_SDIV || op == OP_SREM || op == OP_ASHR; }
void big_binary(u8 op, u64* r, const u64* x, const u64* y, u32 bits) {
    switch (op) {
        case OP_ADD: big_add(r, x, y); return;
        case OP_SUB: big_sub(r, x, y); return;
        case OP_MUL: big_mul(r, x, y); return;
        case OP_UDIV: case OP_UREM: case OP_SDIV: case OP_SREM: {
            if (big_is_zero(y)) {
                fflush(stdout);
                raise(SIGFPE);
                _exit(136);
            }
            u64 p[BIG_WORDS], q[BIG_WORDS], quotient[BIG_WORDS], remainder[BIG_WORDS];  // plain-data-ok: all four filled below
            memcpy(p, x, sizeof(p));
            memcpy(q, y, sizeof(q));
            bool negative_x = false, negative_y = false;
            if (op == OP_SDIV || op == OP_SREM) {
                negative_x = p[BIG_WORDS - 1] >> 63;
                negative_y = q[BIG_WORDS - 1] >> 63;
                if (negative_x) big_negate(p);
                if (negative_y) big_negate(q);
            }
            big_divide(quotient, remainder, p, q);
            if (op == OP_UDIV || op == OP_SDIV) {
                if (negative_x != negative_y) big_negate(quotient);
                memcpy(r, quotient, sizeof(quotient));
            } else {
                if (negative_x) big_negate(remainder);
                memcpy(r, remainder, sizeof(remainder));
            }
            return;
        }
        case OP_SHL: case OP_LSHR: case OP_ASHR: {
            // (The amount is unsigned, and one of `bits` or more gives poison: zero here, or the sign.)
            u64 amount[BIG_WORDS];  // plain-data-ok: copied from y below
            memcpy(amount, y, sizeof(amount));
            big_extend(amount, bits, false);
            bool over = amount[0] >= bits;
            for (u32 i = 1; i < BIG_WORDS; i++) over = over || amount[i];
            u32 by = over ? (op == OP_ASHR ? bits - 1 : BIG_BITS - 1) : static_cast<u32>(amount[0]);
            memcpy(r, x, BIG_WORDS * 8);
            if (op == OP_SHL) {
                big_shift_left(r, by);
                if (over) big_shift_left(r, 1);
            } else {
                bool negative = op == OP_ASHR && (r[BIG_WORDS - 1] >> 63);
                big_shift_right(r, by);
                if (over && op == OP_LSHR) big_shift_right(r, 1);
                if (negative && by) {
                    // (What came in at the top was zero: make it ones.)
                    u64 ones[BIG_WORDS];  // plain-data-ok: filled by the memset
                    memset(ones, 0xFF, sizeof(ones));
                    big_shift_left(ones, BIG_BITS - by);
                    for (u32 i = 0; i < BIG_WORDS; i++) r[i] |= ones[i];
                }
            }
            return;
        }
        case OP_AND: for (u32 i = 0; i < BIG_WORDS; i++) r[i] = x[i] & y[i]; return;
        case OP_OR: for (u32 i = 0; i < BIG_WORDS; i++) r[i] = x[i] | y[i]; return;
        default: for (u32 i = 0; i < BIG_WORDS; i++) r[i] = x[i] ^ y[i]; return;
    }
}

inline bool big_predicate_signed(u8 predicate) { return predicate == P_SGT || predicate == P_SGE || predicate == P_SLT || predicate == P_SLE; }
// (Operands read extended by sign for a signed predicate.)
u64 big_compare(u8 predicate, const u64* x, const u64* y) {
    bool less = false, equal = big_equal(x, y);
    if (big_predicate_signed(predicate)) {
        bool nx = x[BIG_WORDS - 1] >> 63, ny = y[BIG_WORDS - 1] >> 63;
        less = nx != ny ? nx : big_less(x, y);
    } else {
        less = big_less(x, y);
    }
    switch (predicate) {
        case P_EQ: return equal;
        case P_NE: return !equal;
        case P_UGT: case P_SGT: return !less && !equal;
        case P_UGE: case P_SGE: return !less;
        case P_ULT: case P_SLT: return less;
        default: return less || equal;
    }
}

// ---- vectors: element by element ------------------------------------------------------------------

struct Elements {
    const InterpType* ti;  // the element's
    u64 stride;
    u32 count;
};
UC_ASSERT_PLAIN_DATA(Elements);

inline Elements elements_of(InterpModule* im, const InterpType& vector) {
    const InterpType& eti = type_info(im, vector.elem);
    if (eti.cls != VC_SCALAR) unsupported("a vector whose elements are not scalars");
    return Elements{&eti, max_of<u64>(eti.store, 1), vector.count};
}
inline u64 load_element(const u8* p, const Elements& e, u32 i) { return load_scalar(p + i * e.stride, *e.ti); }
inline void store_element(u8* p, const Elements& e, u32 i, u64 v) { memcpy(p + i * e.stride, &v, e.stride); }

// ---- intrinsics -----------------------------------------------------------------------------------

// llvm.is.fpclass's mask, bit by bit.
u64 is_fpclass(u64 bits, u32 width, u64 mask) {
    u64 fraction = width == 32 ? bits & 0x7FFFFF : bits & 0xFFFFFFFFFFFFFull;
    u64 exponent = width == 32 ? (bits >> 23) & 0xFF : (bits >> 52) & 0x7FF;
    u64 max_exponent = width == 32 ? 0xFF : 0x7FF;
    bool negative = (bits >> (width - 1)) & 1;
    u64 quiet = width == 32 ? 0x400000 : 0x8000000000000ull;
    u32 kind = 0;
    if (exponent == max_exponent) {
        kind = fraction == 0 ? (negative ? 2 : 9) : (fraction & quiet) ? 1 : 0;
    } else if (exponent == 0) {
        kind = fraction == 0 ? (negative ? 5 : 6) : (negative ? 4 : 7);
    } else {
        kind = negative ? 3 : 8;
    }
    return (mask >> kind) & 1;
}

// A math intrinsic on one scalar element. v: the arguments.
u64 math_scalar(u16 kind, const u64* v, const InterpType& ti, u64 extra_arg) {
    u32 bits = ti.bits;
    bool fp = ti.kind == TY_FLOAT || ti.kind == TY_DOUBLE;
    if (fp) {
        double x = fp_of(v[0], bits), y = fp_of(v[1], bits);
        switch (kind) {
            case IX_FABS: return bits == 32 ? v[0] & 0x7FFFFFFF : v[0] & ~(u64{1} << 63);
            case IX_COPYSIGN: {
                u64 sign = u64{1} << (bits - 1);
                return (v[0] & ~sign) | (v[1] & sign);
            }
            case IX_FMULADD: case IX_FMA:
                if (bits == 32) return float_bits(kind == IX_FMA ? fmaf(as_float(v[0]), as_float(v[1]), as_float(v[2])) : as_float(v[0]) * as_float(v[1]) + as_float(v[2]));
                return double_bits(kind == IX_FMA ? fma(x, y, as_double(v[2])) : x * y + as_double(v[2]));
            case IX_SQRT: return bits == 32 ? float_bits(sqrtf(as_float(v[0]))) : double_bits(sqrt(x));
            case IX_TRUNC: return fp_bits(trunc(x), bits);
            case IX_ROUND: return fp_bits(round(x), bits);
            case IX_FLOOR: return fp_bits(floor(x), bits);
            case IX_CEIL: return fp_bits(ceil(x), bits);
            case IX_RINT: return fp_bits(nearbyint(x), bits);
            case IX_ROUNDEVEN: return fp_bits(roundeven(x), bits);
            case IX_MAXNUM: return fp_bits(fmax(x, y), bits);
            case IX_MINNUM: return fp_bits(fmin(x, y), bits);
            case IX_POW: return bits == 32 ? float_bits(powf(as_float(v[0]), as_float(v[1]))) : double_bits(pow(x, y));
            case IX_POWI: return fp_bits(pow(x, static_cast<double>(static_cast<i32>(v[1]))), bits);
            case IX_EXP: return bits == 32 ? float_bits(expf(as_float(v[0]))) : double_bits(exp(x));
            case IX_EXP2: return bits == 32 ? float_bits(exp2f(as_float(v[0]))) : double_bits(exp2(x));
            case IX_LOG: return bits == 32 ? float_bits(logf(as_float(v[0]))) : double_bits(log(x));
            case IX_LOG2: return bits == 32 ? float_bits(log2f(as_float(v[0]))) : double_bits(log2(x));
            case IX_LOG10: return bits == 32 ? float_bits(log10f(as_float(v[0]))) : double_bits(log10(x));
            case IX_SIN: return bits == 32 ? float_bits(sinf(as_float(v[0]))) : double_bits(sin(x));
            case IX_COS: return bits == 32 ? float_bits(cosf(as_float(v[0]))) : double_bits(cos(x));
            default: break;
        }
        unsupported("a floating-point intrinsic (%u)", kind);
    }
    u64 x = v[0], y = v[1];
    i64 sx = sext_bits(x, bits), sy = sext_bits(y, bits);
    switch (kind) {
        case IX_CTTZ: return x == 0 ? bits : static_cast<u64>(__builtin_ctzll(x));
        case IX_CTLZ: return x == 0 ? bits : static_cast<u64>(__builtin_clzll(x)) - (64 - bits);
        case IX_CTPOP: return static_cast<u64>(__builtin_popcountll(x));
        case IX_ABS: return mask_bits(static_cast<u64>(sx < 0 ? -static_cast<u64>(sx) : static_cast<u64>(sx)), bits);
        case IX_BSWAP: return __builtin_bswap64(x) >> (64 - bits);
        case IX_BITREVERSE: {
            u64 r = 0;
            for (u32 i = 0; i < bits; i++) r |= ((x >> i) & 1) << (bits - 1 - i);
            return r;
        }
        case IX_FSHL: case IX_FSHR: {
            // (x:y shifted as one 2*bits-wide number; the high half for fshl, the low for fshr.)
            u64 shift = v[2] % bits;
            if (shift == 0) return kind == IX_FSHL ? x : y;
            if (kind == IX_FSHL) return mask_bits((x << shift) | (y >> (bits - shift)), bits);
            return mask_bits((y >> shift) | (x << (bits - shift)), bits);
        }
        case IX_SMAX: return sx > sy ? x : y;
        case IX_SMIN: return sx < sy ? x : y;
        case IX_UMAX: return x > y ? x : y;
        case IX_UMIN: return x < y ? x : y;
        case IX_UADD_SAT: return mask_bits(x + y, bits) < x ? mask_bits(~u64{0}, bits) : x + y;
        case IX_USUB_SAT: return x < y ? 0 : x - y;
        case IX_SADD_SAT: case IX_SSUB_SAT: {
            i128 r = kind == IX_SADD_SAT ? static_cast<i128>(sx) + sy : static_cast<i128>(sx) - sy;
            i128 high = (i128{1} << (bits - 1)) - 1, low = -(i128{1} << (bits - 1));
            return mask_bits(static_cast<u64>(static_cast<i64>(r > high ? high : r < low ? low : r)), bits);
        }
        case IX_PTRMASK: return x & y;
        default: break;
    }
    (void)extra_arg;
    unsupported("an integer intrinsic (%u)", kind);
}

struct Call {
    const CallWords* words;
    const CallArg* args;
    u8* dst;
    TypeId type;
};
UC_ASSERT_PLAIN_DATA(Call);

inline u64 arg_scalar(const Act* a, const Call& c, u32 i) { return scalar(a, c.args[i].value, c.args[i].type); }
// The low `bytes` of an argument that is a vector (or the scalar itself).
inline u64 arg_low(const Act* a, const Call& c, u32 i, u32 bytes) {
    const InterpType& ti = type_info(a->im, c.args[i].type);
    if (ti.cls == VC_SCALAR) return scalar(a, c.args[i].value, ti);
    u64 v = 0;
    memcpy(&v, operand_bytes(a, c.args[i].value, c.args[i].type), bytes);
    return v;
}

// ---- the machine's own instructions ---------------------------------------------------------------
//
// An llvm.x86.* intrinsic is one instruction of the machine the interpreter itself runs on, so the
// instruction is what runs: its bytes are written to a page, between loads of the arguments and a
// store of the result, and called. (A machine without the instruction faults, as the program would.)

enum X86Shape : u8 {
    X_VV,     // xmm0 = op(xmm0: the first argument, xmm1: the second, a vector or a count)
    X_V,      // xmm0 = op(xmm1: the argument)
    X_VI,     // xmm0 = op(xmm1: the first argument, the second as the instruction's last byte)
    X_VVI,    // xmm0 = op(xmm0, xmm1, the third argument as the last byte)
    X_BLEND,  // xmm1 = op(xmm1: the first, xmm2: the second, xmm0: the third)
    X_V_RAX,  // rax = op(xmm1: the argument)
    X_VV_CC,   // a condition of op(xmm0, xmm1); code[5]: its number in setcc
    X_VVI_CC,  // the same with the third argument as the last byte
    X_VVI_RCX, // ecx = op(xmm0, xmm1, byte)
    X_COMI_S, X_COMI_D,  // a comparison of the low elements; `code[0]` is the X86Compare
    X_ADDCARRY, X_SUBBORROW, X_RDTSC, X_STMXCSR, X_LDMXCSR, X_NOTHING, X_ZERO,
};
enum X86Compare : u8 { XC_EQ, XC_LT, XC_LE, XC_GT, XC_GE, XC_NEQ };

struct X86Intrinsic {
    const char* name;  // after "llvm.x86."
    u8 shape;
    u8 len;
    u8 code[6];
};
UC_ASSERT_PLAIN_DATA(X86Intrinsic);

const X86Intrinsic X86_INTRINSICS[] = {
    {"aesni.aesenc", X_VV, 5, {0x66, 0x0F, 0x38, 0xDC, 0xC1}}, {"aesni.aesenclast", X_VV, 5, {0x66, 0x0F, 0x38, 0xDD, 0xC1}},
    {"aesni.aesdec", X_VV, 5, {0x66, 0x0F, 0x38, 0xDE, 0xC1}}, {"aesni.aesdeclast", X_VV, 5, {0x66, 0x0F, 0x38, 0xDF, 0xC1}},
    {"aesni.aesimc", X_V, 5, {0x66, 0x0F, 0x38, 0xDB, 0xC1}}, {"aesni.aeskeygenassist", X_VI, 5, {0x66, 0x0F, 0x3A, 0xDF, 0xC1}},
    {"pclmulqdq", X_VVI, 5, {0x66, 0x0F, 0x3A, 0x44, 0xC1}}, {"sha1rnds4", X_VVI, 4, {0x0F, 0x3A, 0xCC, 0xC1}},
    {"sse.min.ps", X_VV, 3, {0x0F, 0x5D, 0xC1}}, {"sse.max.ps", X_VV, 3, {0x0F, 0x5F, 0xC1}},
    {"sse2.min.pd", X_VV, 4, {0x66, 0x0F, 0x5D, 0xC1}}, {"sse2.max.pd", X_VV, 4, {0x66, 0x0F, 0x5F, 0xC1}},
    {"sse.min.ss", X_VV, 4, {0xF3, 0x0F, 0x5D, 0xC1}}, {"sse.max.ss", X_VV, 4, {0xF3, 0x0F, 0x5F, 0xC1}},
    {"sse2.min.sd", X_VV, 4, {0xF2, 0x0F, 0x5D, 0xC1}}, {"sse2.max.sd", X_VV, 4, {0xF2, 0x0F, 0x5F, 0xC1}},
    {"sse.cmp.ss", X_VVI, 4, {0xF3, 0x0F, 0xC2, 0xC1}}, {"sse2.cmp.sd", X_VVI, 4, {0xF2, 0x0F, 0xC2, 0xC1}},
    {"sse.cmp.ps", X_VVI, 3, {0x0F, 0xC2, 0xC1}}, {"sse2.cmp.pd", X_VVI, 4, {0x66, 0x0F, 0xC2, 0xC1}},
    {"sse2.packssdw.128", X_VV, 4, {0x66, 0x0F, 0x6B, 0xC1}}, {"sse2.packsswb.128", X_VV, 4, {0x66, 0x0F, 0x63, 0xC1}},
    {"sse2.packuswb.128", X_VV, 4, {0x66, 0x0F, 0x67, 0xC1}}, {"sse41.packusdw", X_VV, 5, {0x66, 0x0F, 0x38, 0x2B, 0xC1}},
    {"sse2.pmadd.wd", X_VV, 4, {0x66, 0x0F, 0xF5, 0xC1}}, {"sse2.pmulhu.w", X_VV, 4, {0x66, 0x0F, 0xE4, 0xC1}},
    {"sse2.pmulh.w", X_VV, 4, {0x66, 0x0F, 0xE5, 0xC1}}, {"sse2.psad.bw", X_VV, 4, {0x66, 0x0F, 0xF6, 0xC1}},
    {"sse2.pavg.b", X_VV, 4, {0x66, 0x0F, 0xE0, 0xC1}}, {"sse2.pavg.w", X_VV, 4, {0x66, 0x0F, 0xE3, 0xC1}},
    {"sse2.pslli.w", X_VV, 4, {0x66, 0x0F, 0xF1, 0xC1}}, {"sse2.pslli.d", X_VV, 4, {0x66, 0x0F, 0xF2, 0xC1}},
    {"sse2.pslli.q", X_VV, 4, {0x66, 0x0F, 0xF3, 0xC1}}, {"sse2.psrli.w", X_VV, 4, {0x66, 0x0F, 0xD1, 0xC1}},
    {"sse2.psrli.d", X_VV, 4, {0x66, 0x0F, 0xD2, 0xC1}}, {"sse2.psrli.q", X_VV, 4, {0x66, 0x0F, 0xD3, 0xC1}},
    {"sse2.psrai.w", X_VV, 4, {0x66, 0x0F, 0xE1, 0xC1}}, {"sse2.psrai.d", X_VV, 4, {0x66, 0x0F, 0xE2, 0xC1}},
    {"sse2.psll.w", X_VV, 4, {0x66, 0x0F, 0xF1, 0xC1}}, {"sse2.psll.d", X_VV, 4, {0x66, 0x0F, 0xF2, 0xC1}},
    {"sse2.psll.q", X_VV, 4, {0x66, 0x0F, 0xF3, 0xC1}}, {"sse2.psrl.w", X_VV, 4, {0x66, 0x0F, 0xD1, 0xC1}},
    {"sse2.psrl.d", X_VV, 4, {0x66, 0x0F, 0xD2, 0xC1}}, {"sse2.psrl.q", X_VV, 4, {0x66, 0x0F, 0xD3, 0xC1}},
    {"sse2.psra.w", X_VV, 4, {0x66, 0x0F, 0xE1, 0xC1}}, {"sse2.psra.d", X_VV, 4, {0x66, 0x0F, 0xE2, 0xC1}},
    {"ssse3.phadd.w.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x01, 0xC1}}, {"ssse3.phadd.d.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x02, 0xC1}},
    {"ssse3.phadd.sw.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x03, 0xC1}}, {"ssse3.pmadd.ub.sw.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x04, 0xC1}},
    {"ssse3.phsub.w.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x05, 0xC1}}, {"ssse3.phsub.d.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x06, 0xC1}},
    {"ssse3.phsub.sw.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x07, 0xC1}}, {"ssse3.psign.b.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x08, 0xC1}},
    {"ssse3.psign.w.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x09, 0xC1}}, {"ssse3.psign.d.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x0A, 0xC1}},
    {"ssse3.pmul.hr.sw.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x0B, 0xC1}}, {"ssse3.pshuf.b.128", X_VV, 5, {0x66, 0x0F, 0x38, 0x00, 0xC1}},
    {"sse2.cvtpd2ps", X_V, 4, {0x66, 0x0F, 0x5A, 0xC1}}, {"sse2.cvtps2dq", X_V, 4, {0x66, 0x0F, 0x5B, 0xC1}},
    {"sse2.cvttpd2dq", X_V, 4, {0x66, 0x0F, 0xE6, 0xC1}}, {"sse2.cvttps2dq", X_V, 4, {0xF3, 0x0F, 0x5B, 0xC1}},
    {"sse2.cvtpd2dq", X_V, 4, {0xF2, 0x0F, 0xE6, 0xC1}}, {"sse.rcp.ps", X_V, 3, {0x0F, 0x53, 0xC1}},
    {"sse.rsqrt.ps", X_V, 3, {0x0F, 0x52, 0xC1}}, {"sse.rcp.ss", X_VV, 4, {0xF3, 0x0F, 0x53, 0xC0}},
    {"sse.rsqrt.ss", X_VV, 4, {0xF3, 0x0F, 0x52, 0xC0}},
    {"sse41.round.pd", X_VI, 5, {0x66, 0x0F, 0x3A, 0x09, 0xC1}}, {"sse41.round.ps", X_VI, 5, {0x66, 0x0F, 0x3A, 0x08, 0xC1}},
    {"sse41.round.sd", X_VVI, 5, {0x66, 0x0F, 0x3A, 0x0B, 0xC1}}, {"sse41.round.ss", X_VVI, 5, {0x66, 0x0F, 0x3A, 0x0A, 0xC1}},
    {"sse41.dpps", X_VVI, 5, {0x66, 0x0F, 0x3A, 0x40, 0xC1}}, {"sse41.dppd", X_VVI, 5, {0x66, 0x0F, 0x3A, 0x41, 0xC1}},
    {"sse41.mpsadbw", X_VVI, 5, {0x66, 0x0F, 0x3A, 0x42, 0xC1}},
    // (vcvtps2ph xmm0, xmm1, byte: only the VEX form exists.)
    {"vcvtps2ph.128", X_VI, 5, {0xC4, 0xE3, 0x79, 0x1D, 0xC8}},
    {"sse41.blendvpd", X_BLEND, 5, {0x66, 0x0F, 0x38, 0x15, 0xCA}}, {"sse41.blendvps", X_BLEND, 5, {0x66, 0x0F, 0x38, 0x14, 0xCA}},
    {"sse41.pblendvb", X_BLEND, 5, {0x66, 0x0F, 0x38, 0x10, 0xCA}},
    {"sse.cvtss2si", X_V_RAX, 4, {0xF3, 0x0F, 0x2D, 0xC1}}, {"sse.cvttss2si", X_V_RAX, 4, {0xF3, 0x0F, 0x2C, 0xC1}},
    {"sse.cvtss2si64", X_V_RAX, 5, {0xF3, 0x48, 0x0F, 0x2D, 0xC1}}, {"sse.cvttss2si64", X_V_RAX, 5, {0xF3, 0x48, 0x0F, 0x2C, 0xC1}},
    {"sse2.cvtsd2si", X_V_RAX, 4, {0xF2, 0x0F, 0x2D, 0xC1}}, {"sse2.cvttsd2si", X_V_RAX, 4, {0xF2, 0x0F, 0x2C, 0xC1}},
    {"sse2.cvtsd2si64", X_V_RAX, 5, {0xF2, 0x48, 0x0F, 0x2D, 0xC1}}, {"sse2.cvttsd2si64", X_V_RAX, 5, {0xF2, 0x48, 0x0F, 0x2C, 0xC1}},
    {"sse.movmsk.ps", X_V_RAX, 3, {0x0F, 0x50, 0xC1}}, {"sse2.movmsk.pd", X_V_RAX, 4, {0x66, 0x0F, 0x50, 0xC1}},
    {"sse2.pmovmskb.128", X_V_RAX, 4, {0x66, 0x0F, 0xD7, 0xC1}},
    {"sse42.pcmpistric128", X_VVI_CC, 5, {0x66, 0x0F, 0x3A, 0x63, 0xC1, 2}}, {"sse42.pcmpistria128", X_VVI_CC, 5, {0x66, 0x0F, 0x3A, 0x63, 0xC1, 7}},
    {"sse42.pcmpistrio128", X_VVI_CC, 5, {0x66, 0x0F, 0x3A, 0x63, 0xC1, 0}}, {"sse42.pcmpistris128", X_VVI_CC, 5, {0x66, 0x0F, 0x3A, 0x63, 0xC1, 8}},
    {"sse42.pcmpistriz128", X_VVI_CC, 5, {0x66, 0x0F, 0x3A, 0x63, 0xC1, 4}}, {"sse42.pcmpistri128", X_VVI_RCX, 5, {0x66, 0x0F, 0x3A, 0x63, 0xC1}},
    {"sse42.pcmpistrm128", X_VVI, 5, {0x66, 0x0F, 0x3A, 0x62, 0xC1}}, {"sse41.insertps", X_VVI, 5, {0x66, 0x0F, 0x3A, 0x21, 0xC1}},
    {"sha1nexte", X_VV, 4, {0x0F, 0x38, 0xC8, 0xC1}}, {"sha1msg1", X_VV, 4, {0x0F, 0x38, 0xC9, 0xC1}}, {"sha1msg2", X_VV, 4, {0x0F, 0x38, 0xCA, 0xC1}},
    {"sha256rnds2", X_BLEND, 4, {0x0F, 0x38, 0xCB, 0xCA}}, {"sha256msg1", X_VV, 4, {0x0F, 0x38, 0xCC, 0xC1}}, {"sha256msg2", X_VV, 4, {0x0F, 0x38, 0xCD, 0xC1}},
    {"sse.comieq.ss", X_COMI_S, 0, {XC_EQ}}, {"sse.comilt.ss", X_COMI_S, 0, {XC_LT}}, {"sse.comile.ss", X_COMI_S, 0, {XC_LE}},
    {"sse.comigt.ss", X_COMI_S, 0, {XC_GT}}, {"sse.comige.ss", X_COMI_S, 0, {XC_GE}}, {"sse.comineq.ss", X_COMI_S, 0, {XC_NEQ}},
    {"sse.ucomieq.ss", X_COMI_S, 0, {XC_EQ}}, {"sse.ucomilt.ss", X_COMI_S, 0, {XC_LT}}, {"sse.ucomile.ss", X_COMI_S, 0, {XC_LE}},
    {"sse.ucomigt.ss", X_COMI_S, 0, {XC_GT}}, {"sse.ucomige.ss", X_COMI_S, 0, {XC_GE}}, {"sse.ucomineq.ss", X_COMI_S, 0, {XC_NEQ}},
    {"sse2.comieq.sd", X_COMI_D, 0, {XC_EQ}}, {"sse2.comilt.sd", X_COMI_D, 0, {XC_LT}}, {"sse2.comile.sd", X_COMI_D, 0, {XC_LE}},
    {"sse2.comigt.sd", X_COMI_D, 0, {XC_GT}}, {"sse2.comige.sd", X_COMI_D, 0, {XC_GE}}, {"sse2.comineq.sd", X_COMI_D, 0, {XC_NEQ}},
    {"sse2.ucomieq.sd", X_COMI_D, 0, {XC_EQ}}, {"sse2.ucomilt.sd", X_COMI_D, 0, {XC_LT}}, {"sse2.ucomile.sd", X_COMI_D, 0, {XC_LE}},
    {"sse2.ucomigt.sd", X_COMI_D, 0, {XC_GT}}, {"sse2.ucomige.sd", X_COMI_D, 0, {XC_GE}}, {"sse2.ucomineq.sd", X_COMI_D, 0, {XC_NEQ}},
    {"sse41.ptestz", X_VV_CC, 5, {0x66, 0x0F, 0x38, 0x17, 0xC1, 4}}, {"sse41.ptestc", X_VV_CC, 5, {0x66, 0x0F, 0x38, 0x17, 0xC1, 2}},
    {"sse41.ptestnzc", X_VV_CC, 5, {0x66, 0x0F, 0x38, 0x17, 0xC1, 7}},
    {"addcarry.32", X_ADDCARRY, 0, {}}, {"addcarry.64", X_ADDCARRY, 0, {}},
    {"subborrow.32", X_SUBBORROW, 0, {}}, {"subborrow.64", X_SUBBORROW, 0, {}},
    {"rdtsc", X_RDTSC, 0, {}}, {"sse.stmxcsr", X_STMXCSR, 0, {}}, {"sse.ldmxcsr", X_LDMXCSR, 0, {}},
    {"sse.sfence", X_NOTHING, 0, {}}, {"sse2.lfence", X_NOTHING, 0, {}}, {"sse2.mfence", X_NOTHING, 0, {}},
    {"sse2.pause", X_NOTHING, 0, {}}, {"sse2.clflush", X_NOTHING, 0, {}}, {"umonitor", X_NOTHING, 0, {}},
    {"tpause", X_ZERO, 0, {}}, {"umwait", X_ZERO, 0, {}},
};

u16 x86_kind_of(Str name) {
    for (u32 i = 0; i < sizeof(X86_INTRINSICS) / sizeof(X86_INTRINSICS[0]); i++) {
        if (str_eq(name, str_from_cstr(X86_INTRINSICS[i].name))) return static_cast<u16>(IX_X86 + i);
    }
    return IX_UNKNOWN;
}

// An argument as 16 bytes: a vector's, or a scalar's with zeros above.
void arg_vector(const Act* a, const Call& c, u32 i, u8* out) {
    const InterpType& ti = type_info(a->im, c.args[i].type);
    memset(out, 0, 16);
    if (ti.cls == VC_SCALAR) {
        u64 v = scalar(a, c.args[i].value, ti);
        memcpy(out, &v, 8);
    } else {
        memcpy(out, operand_bytes(a, c.args[i].value, c.args[i].type), min_of<u64>(ti.cell, 16));
    }
}

[[gnu::noinline]] void x86_intrinsic(Act* a, u32 index, const Call& c) {
    InterpModule* im = a->im;
    const X86Intrinsic& x = X86_INTRINSICS[index];
    const InterpType& rti = type_info(im, c.type);
    alignas(16) u8 v[3][16] = {};
    u32 vectors = min_of<u32>(c.words->arg_count, 3);
    switch (x.shape) {
        case X_COMI_S: case X_COMI_D: {
            double l = fp_of(arg_low(a, c, 0, x.shape == X_COMI_S ? 4 : 8), x.shape == X_COMI_S ? 32 : 64);
            double r = fp_of(arg_low(a, c, 1, x.shape == X_COMI_S ? 4 : 8), x.shape == X_COMI_S ? 32 : 64);
            bool result = false;
            switch (x.code[0]) {
                case XC_EQ: result = l == r; break;
                case XC_LT: result = l < r; break;
                case XC_LE: result = l <= r; break;
                case XC_GT: result = l > r; break;
                case XC_GE: result = l >= r; break;
                default: result = l != r; break;
            }
            store_u64(c.dst, result);
            return;
        }
        case X_ADDCARRY: case X_SUBBORROW: {
            // { i8 carry out, the sum } of (i8 carry in, x, y).
            const InterpType& ti = type_info(im, c.args[1].type);
            u64 carry = arg_scalar(a, c, 0) != 0, l = arg_scalar(a, c, 1), r = arg_scalar(a, c, 2);
            u128 wide = x.shape == X_ADDCARRY ? u128{l} + r + carry : u128{l} - r - carry;
            u64 low = mask_bits(static_cast<u64>(wide), ti.bits);
            c.dst[0] = static_cast<u8>((wide >> ti.bits) & 1);
            memcpy(c.dst + type_member_offset(im->m, c.type, 1), &low, ti.store);
            return;
        }
        case X_RDTSC: store_u64(c.dst, __builtin_ia32_rdtsc()); return;
        case X_STMXCSR: {
            u32 csr = __builtin_ia32_stmxcsr();
            memcpy(reinterpret_cast<void*>(arg_scalar(a, c, 0)), &csr, 4);
            return;
        }
        case X_LDMXCSR: {
            u32 csr = 0;
            memcpy(&csr, reinterpret_cast<const void*>(arg_scalar(a, c, 0)), 4);
            __builtin_ia32_ldmxcsr(csr);
            return;
        }
        case X_NOTHING: return;
        case X_ZERO: store_u64(c.dst, 0); return;
        default: break;
    }
    for (u32 i = 0; i < vectors; i++) arg_vector(a, c, i, v[i]);
    if (!g.code) {
        void* page = mmap(nullptr, 4096, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
        if (page == MAP_FAILED) unsupported("llvm.x86.%s: no page to write the instruction to", x.name);
        g.code = static_cast<u8*>(page) + 16;   // (UBSan reads the 8 bytes before a function it calls)
    }
    // (rdi, rsi, rdx: what xmm0, xmm1 and xmm2 are loaded from; rcx: where the result goes.)
    const u8* in[3] = {v[0], v[1], v[2]};
    u8 imm = 0;
    bool has_imm = false, result_xmm1 = false, result_rax = false;
    switch (x.shape) {
        case X_V: case X_V_RAX: in[1] = v[0]; result_rax = x.shape == X_V_RAX; break;
        case X_VI: in[1] = v[0]; imm = v[1][0]; has_imm = true; break;
        case X_VVI: imm = v[2][0]; has_imm = true; break;
        case X_VV_CC: result_rax = true; break;
        case X_VVI_CC: case X_VVI_RCX: imm = v[2][0]; has_imm = true; result_rax = true; break;
        case X_BLEND: in[0] = v[2]; in[1] = v[0]; in[2] = v[1]; result_xmm1 = true; break;
        default: break;
    }
    u8* p = g.code;
    // movups xmm0, [rdi]; xmm1, [rsi]; xmm2, [rdx]; mov r8, rcx (an instruction may write ecx)
    const u8 loads[] = {0x0F, 0x10, 0x07, 0x0F, 0x10, 0x0E, 0x0F, 0x10, 0x12, 0x49, 0x89, 0xC8};
    memcpy(p, loads, sizeof(loads));
    p += sizeof(loads);
    memcpy(p, x.code, x.len);
    p += x.len;
    if (has_imm) *p++ = imm;
    if (x.shape == X_VV_CC || x.shape == X_VVI_CC) {
        const u8 condition[] = {0x0F, static_cast<u8>(0x90 + x.code[5]), 0xC0, 0x0F, 0xB6, 0xC0};  // setcc al; movzx eax, al
        memcpy(p, condition, sizeof(condition));
        p += sizeof(condition);
    } else if (x.shape == X_VVI_RCX) {
        const u8 move_index[] = {0x89, 0xC8};  // mov eax, ecx
        memcpy(p, move_index, sizeof(move_index));
        p += sizeof(move_index);
    }
    const u8 store[] = {0x41, 0x0F, 0x11, static_cast<u8>(result_xmm1 ? 0x08 : 0x00), 0xC3};  // movups [r8], xmm0 or xmm1; ret
    memcpy(p, store, sizeof(store));
    alignas(16) u8 out[16] = {};
    u64 rax = reinterpret_cast<u64 (*)(const u8*, const u8*, const u8*, u8*)>(g.code)(in[0], in[1], in[2], out);
    if (result_rax) {
        store_u64(c.dst, mask_bits(rax, rti.bits));
    } else if (rti.cls == VC_SCALAR) {
        store_u64(c.dst, mask_bits(load_u64(out), rti.bits));
    } else {
        memcpy(c.dst, out, min_of<u64>(rti.cell, 16));
    }
}

// The integer intrinsics on an integer of more than 64 bits. False for one that is not done.
bool big_intrinsic(const Act* a, const Call& c, u16 kind, const InterpType& ti) {
    u32 bits = ti.bits;
    bool is_signed = kind == IX_ABS || kind == IX_SMAX || kind == IX_SMIN || kind == IX_SADD_SAT || kind == IX_SSUB_SAT;
    bool one = kind == IX_ABS || kind == IX_CTTZ || kind == IX_CTLZ || kind == IX_CTPOP || kind == IX_BSWAP || kind == IX_BITREVERSE;
    u64 x[BIG_WORDS], y[BIG_WORDS] = {}, r[BIG_WORDS] = {};  // plain-data-ok: x is filled by big_read
    big_read(a, c.args[0].value, ti, c.args[0].type, x, is_signed);
    if (!one) big_read(a, c.args[1].value, ti, c.args[1].type, y, is_signed);
    auto bit = [](const u64* w, u32 i) { return (w[i / 64] >> (i % 64)) & 1; };
    switch (kind) {
        case IX_ABS:
            memcpy(r, x, sizeof(r));
            if (x[BIG_WORDS - 1] >> 63) big_negate(r);
            break;
        case IX_SMAX: case IX_SMIN: case IX_UMAX: case IX_UMIN: {
            bool x_less = big_compare(is_signed ? P_SLT : P_ULT, x, y);
            bool take_x = (kind == IX_SMIN || kind == IX_UMIN) ? x_less : !x_less;
            memcpy(r, take_x ? x : y, sizeof(r));
            break;
        }
        case IX_CTPOP:
            for (u32 i = 0; i < BIG_WORDS; i++) r[0] += static_cast<u64>(__builtin_popcountll(x[i]));
            break;
        case IX_CTTZ:
            while (r[0] < bits && !bit(x, static_cast<u32>(r[0]))) r[0]++;
            break;
        case IX_CTLZ:
            while (r[0] < bits && !bit(x, bits - 1 - static_cast<u32>(r[0]))) r[0]++;
            break;
        case IX_BSWAP: {
            u32 bytes = bits / 8;
            for (u32 i = 0; i < bytes; i++) {
                u32 from = bytes - 1 - i;
                r[i / 8] |= ((x[from / 8] >> (from % 8 * 8)) & 0xFF) << (i % 8 * 8);
            }
            break;
        }
        case IX_BITREVERSE:
            for (u32 i = 0; i < bits; i++) r[i / 64] |= bit(x, bits - 1 - i) << (i % 64);
            break;
        case IX_FSHL: case IX_FSHR: {
            // fshl(x, y, s) is the top half of x:y shifted left by s: x << s | y >> (bits - s).
            // fshr(x, y, s) is the low half of it shifted right by s: the same with bits - s for s.
            u64 amount[BIG_WORDS], modulus[BIG_WORDS] = {}, quotient[BIG_WORDS];  // plain-data-ok: filled by big_read and big_divide
            big_read(a, c.args[2].value, ti, c.args[2].type, amount, false);
            modulus[0] = bits;
            big_divide(quotient, amount, amount, modulus);
            u32 shift = static_cast<u32>(amount[0]);
            if (shift == 0) {
                memcpy(r, kind == IX_FSHL ? x : y, sizeof(r));
                break;
            }
            if (kind == IX_FSHR) shift = bits - shift;
            memcpy(r, x, sizeof(r));
            big_shift_left(r, shift);
            big_shift_right(y, bits - shift);
            for (u32 i = 0; i < BIG_WORDS; i++) r[i] |= y[i];
            break;
        }
        case IX_UADD_SAT: case IX_USUB_SAT: case IX_SADD_SAT: case IX_SSUB_SAT: {
            // The exact answer, and when the type does not hold it, the nearest it does.
            bool add = kind == IX_UADD_SAT || kind == IX_SADD_SAT;
            if (add) {
                big_add(r, x, y);
            } else {
                big_sub(r, x, y);
            }
            u64 cut[BIG_WORDS];  // plain-data-ok: copied from r below
            memcpy(cut, r, sizeof(cut));
            big_extend(cut, bits, is_signed);
            if (!big_equal(cut, r)) {
                bool negative = r[BIG_WORDS - 1] >> 63;
                memset(r, 0, sizeof(r));
                if (is_signed && negative) {
                    r[(bits - 1) / 64] = u64{1} << ((bits - 1) % 64);  // the most negative
                } else if (is_signed) {
                    memset(r, 0xFF, sizeof(r));
                    big_extend(r, bits - 1, false);  // the most positive
                } else if (add) {
                    memset(r, 0xFF, sizeof(r));
                }
            }
            break;
        }
        default: return false;
    }
    big_write(c.dst, ti, r, ti.cell);
    return true;
}

// Every intrinsic but the ones that leave or re-enter a function (setjmp, longjmp), which the loop does.
[[gnu::noinline]] void intrinsic(Act* a, u16 kind, const Call& c) {
    InterpModule* im = a->im;
    Module* m = im->m;
    if (kind >= IX_X86) {
        x86_intrinsic(a, kind - IX_X86, c);
        return;
    }
    const InterpType& rti = type_info(im, c.type);
    switch (kind) {
        case IX_NOP: case IX_VA_END: return;
        case IX_ZERO: case IX_IS_CONSTANT:
            store_u64(c.dst, 0);
            return;
        case IX_MEMCPY: case IX_MEMMOVE:
            memmove(reinterpret_cast<void*>(arg_scalar(a, c, 0)), reinterpret_cast<const void*>(arg_scalar(a, c, 1)), arg_scalar(a, c, 2));
            return;
        case IX_MEMSET:
            memset(reinterpret_cast<void*>(arg_scalar(a, c, 0)), static_cast<int>(arg_scalar(a, c, 1)), arg_scalar(a, c, 2));
            return;
        case IX_VA_START: {
            const u64* first = a->slots + a->f->arg_count;
            memcpy(reinterpret_cast<void*>(arg_scalar(a, c, 0)), &first, 8);
            return;
        }
        case IX_VA_COPY:
            memcpy(reinterpret_cast<void*>(arg_scalar(a, c, 0)), reinterpret_cast<const void*>(arg_scalar(a, c, 1)), 8);
            return;
        case IX_IS_FPCLASS: {
            const InterpType& ti = type_info(im, c.args[0].type);
            if (ti.cls != VC_SCALAR) unsupported("llvm.is.fpclass of a vector");
            store_u64(c.dst, is_fpclass(arg_scalar(a, c, 0), ti.bits, arg_scalar(a, c, 1)));
            return;
        }
        case IX_OBJECTSIZE:
            // (Not known: -1, or 0 when the smallest possible size is asked for.)
            store_u64(c.dst, arg_scalar(a, c, 1) ? 0 : mask_bits(~u64{0}, rti.bits));
            return;
        case IX_IDENTITY:
            operand_to_cell(a, c.dst, c.args[0].value, c.args[0].type);
            return;
        case IX_STACKSAVE:
            store_u64(c.dst, g.slot_top);
            return;
        case IX_STACKRESTORE:
            g.slot_top = arg_scalar(a, c, 0);
            return;
        case IX_RETURNADDRESS:
            store_u64(c.dst, g.thunk_base);
            return;
        case IX_FRAMEADDRESS:
            store_u64(c.dst, reinterpret_cast<u64>(a->cells));
            return;
        case IX_TRAP:
            fflush(stdout);
            __builtin_trap();
        case IX_UADD_O: case IX_SADD_O: case IX_USUB_O: case IX_SSUB_O: case IX_UMUL_O: case IX_SMUL_O: {
            const InterpType& ti = type_info(im, c.args[0].type);
            bool is_signed = kind == IX_SADD_O || kind == IX_SSUB_O || kind == IX_SMUL_O;
            bool overflow = false;
            u8* flag = c.dst + type_member_offset(m, c.type, 1);
            if (ti.cls == VC_SCALAR) {
                u64 x = arg_scalar(a, c, 0), y = arg_scalar(a, c, 1);
                i128 sx = sext_bits(x, ti.bits), sy = sext_bits(y, ti.bits);
                i128 r = 0;
                if (is_signed) {
                    r = kind == IX_SADD_O ? sx + sy : kind == IX_SSUB_O ? sx - sy : sx * sy;
                    overflow = r != static_cast<i128>(sext_bits(mask_bits(static_cast<u64>(r), ti.bits), ti.bits));
                } else {
                    u128 ur = kind == IX_UADD_O ? static_cast<u128>(x) + y : kind == IX_USUB_O ? static_cast<u128>(x) - y : static_cast<u128>(x) * y;
                    overflow = ur != static_cast<u128>(mask_bits(static_cast<u64>(ur), ti.bits));
                    r = static_cast<i128>(ur);
                }
                u64 low = mask_bits(static_cast<u64>(r), ti.bits);
                memcpy(c.dst, &low, ti.store);
            } else if (ti.cls == VC_WIDE) {
                u128 x = wide(a, c.args[0].value, ti, c.args[0].type), y = wide(a, c.args[1].value, ti, c.args[1].type);
                u128 r = 0;
                if (kind == IX_UADD_O) {
                    overflow = __builtin_add_overflow(x, y, &r) || mask_wide(r, ti.bits) != r;
                } else if (kind == IX_USUB_O) {
                    overflow = x < y;
                    r = x - y;
                } else if (kind == IX_UMUL_O) {
                    overflow = __builtin_mul_overflow(x, y, &r) || mask_wide(r, ti.bits) != r;
                } else {
                    i128 sx = sext_wide(x, ti.bits), sy = sext_wide(y, ti.bits), sr = 0;
                    overflow = kind == IX_SADD_O ? __builtin_add_overflow(sx, sy, &sr) : kind == IX_SSUB_O ? __builtin_sub_overflow(sx, sy, &sr) : __builtin_mul_overflow(sx, sy, &sr);
                    overflow = overflow || sext_wide(mask_wide(static_cast<u128>(sr), ti.bits), ti.bits) != sr;
                    r = static_cast<u128>(sr);
                }
                r = mask_wide(r, ti.bits);
                memcpy(c.dst, &r, min_of<u64>(ti.store, 16));
            } else if (ti.kind == TY_INT) {
                // The exact result, in more bits than the type has, against the result cut to the type.
                bool is_mul = kind == IX_UMUL_O || kind == IX_SMUL_O;
                if (ti.bits * (is_mul ? 2 : 1) + 1 > BIG_BITS) unsupported("overflow arithmetic on an integer of %u bits", ti.bits);
                u64 x[BIG_WORDS], y[BIG_WORDS], exact[BIG_WORDS], cut[BIG_WORDS];  // plain-data-ok: filled below
                big_read(a, c.args[0].value, ti, c.args[0].type, x, is_signed);
                big_read(a, c.args[1].value, ti, c.args[1].type, y, is_signed);
                big_binary(kind == IX_UADD_O || kind == IX_SADD_O ? OP_ADD : is_mul ? OP_MUL : OP_SUB, exact, x, y, ti.bits);
                memcpy(cut, exact, sizeof(cut));
                big_extend(cut, ti.bits, is_signed);
                overflow = !big_equal(cut, exact);
                big_write(c.dst, ti, cut, ti.store);
            } else {
                unsupported("overflow arithmetic on this type");
            }
            *flag = overflow;
            return;
        }
        case IX_FPTOSI_SAT: case IX_FPTOUI_SAT: {
            const InterpType& from = type_info(im, c.args[0].type);
            double v = fp_of(arg_scalar(a, c, 0), from.bits);
            u32 bits = rti.bits;
            if (rti.cls != VC_SCALAR) unsupported("a saturating conversion to this type");
            u64 r = 0;
            if (kind == IX_FPTOSI_SAT) {
                double high = ldexp(1.0, static_cast<int>(bits) - 1);
                r = v != v ? 0 : v >= high ? mask_bits(~u64{0}, bits - 1) : v < -high ? u64{1} << (bits - 1) : mask_bits(static_cast<u64>(static_cast<i64>(v)), bits);
            } else {
                double high = ldexp(1.0, static_cast<int>(bits));
                r = !(v > 0) ? 0 : v >= high ? mask_bits(~u64{0}, bits) : fp_to_int(v, 64, false);
            }
            store_u64(c.dst, r);
            return;
        }
        case IX_LROUND: case IX_LRINT: {
            const InterpType& from = type_info(im, c.args[0].type);
            double v = fp_of(arg_scalar(a, c, 0), from.bits);
            store_u64(c.dst, mask_bits(static_cast<u64>(kind == IX_LROUND ? llround(v) : llrint(v)), rti.bits));
            return;
        }
        case IX_REDUCE_ADD: case IX_REDUCE_MUL: case IX_REDUCE_AND: case IX_REDUCE_OR: case IX_REDUCE_XOR: case IX_REDUCE_SMAX:
        case IX_REDUCE_SMIN: case IX_REDUCE_UMAX: case IX_REDUCE_UMIN: {
            // The elements of a vector of integers, folded into one.
            const InterpType& vector = type_info(im, c.args[0].type);
            if (vector.cls != VC_VECTOR || rti.cls != VC_SCALAR) unsupported("a reduction of this type");
            Elements e = elements_of(im, vector);
            const u8* in = operand_bytes(a, c.args[0].value, c.args[0].type);
            static const u8 BINARY[] = {OP_ADD, OP_MUL, OP_AND, OP_OR, OP_XOR};
            static const u16 PICK[] = {IX_SMAX, IX_SMIN, IX_UMAX, IX_UMIN};
            u64 v[3] = {load_element(in, e, 0), 0, 0};
            for (u32 k = 1; k < e.count; k++) {
                v[1] = load_element(in, e, k);
                v[0] = kind < IX_REDUCE_SMAX ? int_binary(BINARY[kind - IX_REDUCE_ADD], v[0], v[1], e.ti->bits) : math_scalar(PICK[kind - IX_REDUCE_SMAX], v, *e.ti, 0);
            }
            store_u64(c.dst, mask_bits(v[0], rti.bits));
            return;
        }
        case IX_UNKNOWN: {
            Str name = symbol_name(m, op_payload(c.words->callee));
            unsupported("%.*s", static_cast<int>(name.len), name.data);
        }
        default: break;
    }
    // The rest work on a scalar, or on each element of a vector.
    u32 n = min_of<u32>(c.words->arg_count, 3);
    u64 v[3] = {};
    if (rti.cls == VC_SCALAR) {
        for (u32 i = 0; i < n; i++) v[i] = arg_scalar(a, c, i);
        store_u64(c.dst, math_scalar(kind, v, rti, 0));
        return;
    }
    if (rti.cls == VC_VECTOR) {
        Elements e = elements_of(im, rti);
        const u8* in[3] = {};
        bool is_vector[3] = {};
        for (u32 i = 0; i < n; i++) {
            is_vector[i] = type_info(im, c.args[i].type).cls == VC_VECTOR;
            if (is_vector[i]) {
                in[i] = operand_bytes(a, c.args[i].value, c.args[i].type);
            } else {
                v[i] = arg_scalar(a, c, i);
            }
        }
        for (u32 k = 0; k < e.count; k++) {
            for (u32 i = 0; i < n; i++) {
                if (is_vector[i]) v[i] = load_element(in[i], e, k);
            }
            store_element(c.dst, e, k, math_scalar(kind, v, *e.ti, 0));
        }
        return;
    }
    if (rti.kind == TY_INT && big_intrinsic(a, c, kind, rti)) return;
    Str name = symbol_name(m, op_payload(c.words->callee));
    unsupported("%.*s on this type", static_cast<int>(name.len), name.data);
}

constexpr u64 SLOT_STACK_SIZE = u64{8} << 30;
constexpr u64 SLOT_COMMIT_CHUNK = u64{1} << 20;

// A stack slot of `size` bytes, below the ones in use.
inline u64 push_slot(u64 size, u64 align) {
    u64 top = g.slot_top;
    if (size > top - g.slot_low) [[unlikely]] {
        fflush(stdout);
        fprintf(stderr, "ucc-objrun: the interpreted program's stack slots take more than %llu GB\n", static_cast<unsigned long long>(SLOT_STACK_SIZE >> 30));
        _exit(121);
    }
    top = (top - size) & ~(align - 1);
    if (top < g.slot_committed) [[unlikely]] {
        u64 from = max_of(top & ~(SLOT_COMMIT_CHUNK - 1), g.slot_low);
        if (top < g.slot_low || !os_commit(reinterpret_cast<void*>(from), g.slot_committed - from)) {
            fflush(stdout);
            fprintf(stderr, "ucc-objrun: no memory for the interpreted program's stack slots\n");
            _exit(121);
        }
        g.slot_committed = from;
    }
    g.slot_top = top;
    return top;
}

// ---- a function's frame ---------------------------------------------------------------------------

// llvm.is.constant answers false here. LLVM lowers it to false at every level too, and then removes
// what was computed only to ask the question: `__builtin_constant_p(p[123456])` reads nothing. So
// the instructions whose values nothing else uses are not run: the function gets its own copy of
// its instructions with those made into ones that do nothing.
bool removable_when_unused(const Inst& inst) {
    switch (inst.op) {
        case OP_LOAD: return !(inst.flags & (MEM_VOLATILE | MEM_ORDER));
        case OP_PTRADD: case OP_GEP: case OP_SELECT: case OP_FNEG: case OP_FREEZE: case OP_ICMP: case OP_FCMP:
        case OP_EXTRACTVALUE: case OP_INSERTVALUE: case OP_EXTRACTELEMENT: case OP_INSERTELEMENT: case OP_SHUFFLEVECTOR:
            return true;
        default: return (inst.op >= OP_ADD && inst.op <= OP_FREM) || (inst.op >= OP_TRUNC && inst.op <= OP_BITCAST);
    }
}

[[gnu::noinline]] void drop_what_only_is_constant_uses(InterpModule* im, u32 function) {
    Module* m = im->m;
    const Function* f = &m->functions[function];
    const Inst* insts = m->insts.data + f->first_inst;
    u64 mark = g.stack.pos;
    u32* uses = push_array_zero<u32>(&g.stack, f->inst_count);
    u32* pending = push_array<u32>(&g.stack, f->inst_count);
    u8* dead = push_array_zero<u8>(&g.stack, f->inst_count);
    Array<TypedOperand> operands = {};
    operands.init(&g.stack, 16);
    for (u32 i = 0; i < f->inst_count; i++) {
        operands.count = 0;
        inst_operands(m, f, &insts[i], &operands);
        for (u32 k = 0; k < operands.count; k++) {
            if (op_kind(operands[k].value) == OPK_VALUE) uses[op_payload(operands[k].value) - 1]++;
        }
    }
    // What a removed instruction used has one use fewer, and may go too.
    u32 pending_count = 0, dead_count = 0;
    auto release = [&](u32 i) {
        operands.count = 0;
        inst_operands(m, f, &insts[i], &operands);
        for (u32 k = 0; k < operands.count; k++) {
            if (op_kind(operands[k].value) != OPK_VALUE) continue;
            u32 used = op_payload(operands[k].value) - 1;
            if (--uses[used] == 0 && !dead[used] && removable_when_unused(insts[used])) {
                dead[used] = 1;
                dead_count++;
                pending[pending_count++] = used;
            }
        }
    };
    for (u32 i = 0; i < f->inst_count; i++) {
        if (insts[i].op != OP_CALL) continue;
        Operand callee = reinterpret_cast<const CallWords*>(function_extra(m, f) + insts[i].a)->callee;
        if (op_kind(callee) == OPK_GLOBAL && im->callee_kind[op_payload(callee)] == IX_IS_CONSTANT) release(i);
    }
    while (pending_count) release(pending[--pending_count]);
    if (dead_count) {
        Inst* own = push_array<Inst>(&g.memory, f->inst_count);
        memcpy(own, insts, u64{f->inst_count} * sizeof(Inst));
        for (u32 i = 0; i < f->inst_count; i++) {
            if (!dead[i]) continue;
            Inst nothing = {};
            nothing.op = OP_FENCE;
            own[i] = nothing;
        }
        im->insts[function] = own;
    }
    arena_reset_to(&g.stack, mark);
}

[[gnu::noinline]] void prepare_function(InterpModule* im, u32 function) {
    Module* m = im->m;
    const Function* f = &m->functions[function];
    u32* off = im->value_offset + f->first_inst;
    u64 at = 0;
    for (u32 i = 0; i < f->inst_count; i++) {
        const Inst* inst = &m->insts[f->first_inst + i];
        TypeId t = inst->op == OP_ARG ? inst->type : inst_result_type(m, f, inst);
        off[i] = static_cast<u32>(at);
        at += type_info(im, t).cell;
        if (inst->op == OP_ARG && inst->a && (m->param_attrs[inst->a].flags & PA_SRET)) im->sret_param[function] = i + 1;
        if (at > 0x7FFFFFF0) unsupported("a function whose values take more than 2 GB");
    }
    im->frame_size[function] = static_cast<u32>(at) + 1;
    for (u32 i = 0; i < f->inst_count; i++) {
        const Inst* inst = &m->insts[f->first_inst + i];
        if (inst->op != OP_CALL) continue;
        Operand callee = reinterpret_cast<const CallWords*>(function_extra(m, f) + inst->a)->callee;
        if (op_kind(callee) == OPK_GLOBAL && im->callee_kind[op_payload(callee)] == IX_IS_CONSTANT) {
            drop_what_only_is_constant_uses(im, function);
            break;
        }
    }
}

void run_function(InterpModule* im, u32 function, u64* slots, u8* result);

// Calls what is at `target` with the arguments of a call instruction.
inline void call_target(Act* a, const Inst& inst, const Call& c, u64 target) {
    InterpModule* im = a->im;
    u32 n = c.words->arg_count;
    u64 mark = g.stack.pos;
    u32 forwarded = (inst.flags & CALL_FORWARDS_VARARGS) ? 12 : 0;
    // (Twelve slots past the last are readable, for a callee that passes its own on.)
    u64* slots = static_cast<u64*>(arena_push(&g.stack, (u64{max_of<u32>(n + forwarded, 4)} + 12) * 8, 16));
    for (u32 i = 0; i < n; i++) {
        const CallArg& arg = c.args[i];
        const InterpType& ti = type_info(im, arg.type);
        if (ti.cls == VC_SCALAR) {
            u64 v = scalar(a, arg.value, ti);
            if (arg.attrs && (im->m->param_attrs[arg.attrs].flags & PA_BYVAL)) {
                // (The callee is given a copy of what the pointer points at.)
                const InterpType& pointee = type_info(im, im->m->param_attrs[arg.attrs].type);
                u8* copy = static_cast<u8*>(arena_push(&g.stack, max_of<u64>(pointee.size, 8), 16));
                memcpy(copy, reinterpret_cast<const void*>(v), pointee.size);
                v = reinterpret_cast<u64>(copy);
            }
            slots[i] = v;
        } else {
            // Passed by the address of a copy.
            u8* copy = static_cast<u8*>(arena_push(&g.stack, ti.cell, 16));
            memcpy(copy, operand_bytes(a, arg.value, arg.type), ti.cell);
            slots[i] = reinterpret_cast<u64>(copy);
        }
    }
    if (forwarded) {
        memcpy(slots + n, a->slots + a->f->arg_count, u64{forwarded} * 8);
        n += forwarded;
    }
    u64 thunk = target - g.thunk_base;
    if (thunk < u64{g.thunk_count} * INTERP_THUNK_SIZE && thunk % INTERP_THUNK_SIZE == 0) {
        InterpThunk to = g.thunks[thunk / INTERP_THUNK_SIZE];
        run_function(&g.modules[to.module], to.function, slots, c.dst);
    } else {
        u64 native[3] = {};
        uc_interp_native_call(target, slots, n, native);
        const InterpType& rti = type_info(im, c.type);
        if (rti.cls == VC_SCALAR) {
            store_u64(c.dst, mask_bits(rti.kind == TY_FLOAT || rti.kind == TY_DOUBLE ? native[1] : native[0], rti.bits));
        } else if (rti.cls == VC_VECTOR || rti.cls == VC_WIDE) {
            memcpy(c.dst, &native[1], min_of<u64>(rti.cell, 16));
        } else if (rti.cls == VC_AGG) {
            memcpy(c.dst, &native[0], min_of<u64>(rti.cell, 8));
        } else if (forwarded) {
            store_u64(c.dst, native[0]);
        }
    }
    arena_reset_to(&g.stack, mark);
}

InterpJump* find_jump(u64 buffer, bool add) {
    for (u32 i = 0; i < g.jump_count; i++) {
        if (g.jumps[i].buffer == buffer) return &g.jumps[i];
    }
    if (!add) return nullptr;
    if (g.jump_count == g.jump_capacity) {
        u32 capacity = g.jump_capacity ? g.jump_capacity * 2 : 64;
        InterpJump* grown = push_array_zero<InterpJump>(&g.memory, capacity);
        if (g.jump_count) memcpy(grown, g.jumps, u64{g.jump_count} * sizeof(InterpJump));
        g.jumps = grown;
        g.jump_capacity = capacity;
    }
    InterpJump* jump = &g.jumps[g.jump_count++];
    *jump = InterpJump{};
    jump->buffer = buffer;
    return jump;
}

// (gcc warns of every local of the loop that a longjmp could find changed. The ones the code
// after a setjmp's second return reads are read again from the jump's record: see IX_SETJMP.)
#if defined(__GNUC__) && !defined(__clang__)
#pragma GCC diagnostic ignored "-Wclobbered"
#endif
void run_function(InterpModule* im, u32 function, u64* slots, u8* result) {
    Module* m = im->m;
    if (!im->frame_size[function]) [[unlikely]] prepare_function(im, function);
    Act act = {};
    Act* a = &act;
    a->im = im;
    a->f = &m->functions[function];
    a->insts = im->insts[function] ? im->insts[function] : m->insts.data + a->f->first_inst;
    a->off = im->value_offset + a->f->first_inst;
    a->extra = m->extra.data + a->f->first_extra;
    a->slots = slots;
    a->result = result;
    a->mark = g.stack.pos;
    a->slot_mark = g.slot_top;
    a->activation = ++g.next_activation;
    const u32 caller_module = g.running_module, caller_function = g.running_function;
    g.running_module = im->index + 1;
    g.running_function = function;
    a->cells = static_cast<u8*>(arena_push(&g.stack, u64{im->frame_size[function]} + 15, 16));
    const Inst* const insts = a->insts;
    const u32* const off = a->off;
    const u32* const extra = a->extra;
    u8* const cells = a->cells;
    const Block* const blocks = m->blocks.data + a->f->first_block;
    jmp_buf* host_jump = nullptr;

    // The parameters, from their slots.
    for (u32 i = 0; i < a->f->arg_count; i++) {
        const InterpType& ti = type_info(im, insts[i].type);
        if (ti.cls == VC_SCALAR) {
            store_u64(cells + off[i], mask_bits(slots[i], ti.bits));
        } else {
            memcpy(cells + off[i], reinterpret_cast<const void*>(slots[i]), ti.cell);
        }
    }

    // The commonest instructions end by going straight to the code of the one that follows
    // (INTERP_NEXT), each through a jump of its own: the processor then learns what follows each
    // kind, which it cannot from the one jump of a switch.
    static const void* labels[OP_COUNT];
    static bool labels_ready;
    if (!labels_ready) [[unlikely]] {
        for (u32 i = 0; i < OP_COUNT; i++) labels[i] = &&L_switch;
        labels[OP_ADD] = &&L_arith; labels[OP_SUB] = &&L_arith; labels[OP_MUL] = &&L_arith; labels[OP_UDIV] = &&L_arith; labels[OP_SDIV] = &&L_arith; labels[OP_UREM] = &&L_arith; labels[OP_SREM] = &&L_arith; labels[OP_SHL] = &&L_arith; labels[OP_LSHR] = &&L_arith; labels[OP_ASHR] = &&L_arith; labels[OP_AND] = &&L_arith; labels[OP_OR] = &&L_arith; labels[OP_XOR] = &&L_arith;
        labels[OP_FADD] = &&L_fp_arith; labels[OP_FSUB] = &&L_fp_arith; labels[OP_FMUL] = &&L_fp_arith; labels[OP_FDIV] = &&L_fp_arith; labels[OP_FREM] = &&L_fp_arith;
        labels[OP_ICMP] = &&L_compare; labels[OP_FCMP] = &&L_compare;
        labels[OP_TRUNC] = &&L_cast; labels[OP_ZEXT] = &&L_cast; labels[OP_SEXT] = &&L_cast; labels[OP_FPTRUNC] = &&L_cast; labels[OP_FPEXT] = &&L_cast; labels[OP_FPTOUI] = &&L_cast; labels[OP_FPTOSI] = &&L_cast; labels[OP_UITOFP] = &&L_cast; labels[OP_SITOFP] = &&L_cast; labels[OP_PTRTOINT] = &&L_cast; labels[OP_INTTOPTR] = &&L_cast; labels[OP_BITCAST] = &&L_cast;
        labels[OP_LOAD] = &&L_load;
        labels[OP_STORE] = &&L_store;
        labels[OP_PTRADD] = &&L_ptradd;
        labels[OP_GEP] = &&L_gep;
        labels[OP_BR] = &&L_br;
        labels[OP_CONDBR] = &&L_condbr;
        labels_ready = true;
    }
#define INTERP_NEXT()                \
    do {                             \
        ip++;                        \
        inst = insts[ip];            \
        dst = cells + off[ip];       \
        goto *labels[inst.op];       \
    } while (0)
    Inst inst = {};
    u8* dst = nullptr;
    u32 block = 0, prev = NO_BLOCK, ip = 0, end = 0;
enter_block:
    ip = blocks[block].first_inst;
    end = ip + blocks[block].inst_count;
    if (insts[ip].op == OP_PHI) {
        // Every phi of the block reads its value as it was before any of them changed.
        u32 count = 1;
        while (ip + count < end && insts[ip + count].op == OP_PHI) count++;
        u64 mark = g.stack.pos;
        u8* temp = nullptr;
        u64 temp_size = 0;
        if (count > 1) {
            for (u32 k = 0; k < count; k++) temp_size += type_info(im, insts[ip + k].type).cell;
            temp = static_cast<u8*>(arena_push(&g.stack, temp_size, 16));
        }
        u64 at = 0;
        for (u32 k = 0; k < count; k++) {
            const Inst& phi = insts[ip + k];
            const u32* x = extra + phi.a;
            u32 from = 0;
            while (from < phi.b && x[2 * from + 1] != prev) from++;
            if (from == phi.b) unsupported("a phi with no value for the block it was reached from");
            if (count == 1) {
                operand_to_cell(a, cells + off[ip], x[2 * from], phi.type);
            } else {
                operand_to_cell(a, temp + at, x[2 * from], phi.type);
                at += type_info(im, phi.type).cell;
            }
        }
        if (count > 1) {
            at = 0;
            for (u32 k = 0; k < count; k++) {
                u64 size = type_info(im, insts[ip + k].type).cell;
                memcpy(cells + off[ip + k], temp + at, size);
                at += size;
            }
        }
        arena_reset_to(&g.stack, mark);
        ip += count;
    }
    inst = insts[ip];
    dst = cells + off[ip];
    goto *labels[inst.op];
    for (;; ip++) {
        inst = insts[ip];
        dst = cells + off[ip];
    L_switch:
        switch (inst.op) {
            case OP_ADD: case OP_SUB: case OP_MUL: case OP_UDIV: case OP_SDIV: case OP_UREM: case OP_SREM: case OP_SHL: case OP_LSHR:
            case OP_ASHR: case OP_AND: case OP_OR: case OP_XOR: L_arith: {
                const InterpType& ti = type_info(im, inst.type);
                if (ti.cls == VC_SCALAR) [[likely]] {
                    store_u64(dst, int_binary(inst.op, scalar(a, inst.a, ti), scalar(a, inst.b, ti), ti.bits));
                    INTERP_NEXT();
                } else if (ti.cls == VC_WIDE) {
                    store_wide(dst, wide_binary(inst.op, wide(a, inst.a, ti, inst.type), wide(a, inst.b, ti, inst.type), ti.bits), ti.bits);
                } else if (ti.cls == VC_VECTOR) {
                    Elements e = elements_of(im, ti);
                    const u8* x = operand_bytes(a, inst.a, inst.type);
                    const u8* y = operand_bytes(a, inst.b, inst.type);
                    for (u32 k = 0; k < e.count; k++) store_element(dst, e, k, int_binary(inst.op, load_element(x, e, k), load_element(y, e, k), e.ti->bits));
                } else if (ti.kind == TY_INT) {
                    u64 x[BIG_WORDS], y[BIG_WORDS], r[BIG_WORDS];  // plain-data-ok: filled by big_read and big_binary
                    big_read(a, inst.a, ti, inst.type, x, big_needs_sign(inst.op));
                    big_read(a, inst.b, ti, inst.type, y, big_needs_sign(inst.op));
                    big_binary(inst.op, r, x, y, ti.bits);
                    big_write(dst, ti, r, ti.cell);
                } else {
                    unsupported("arithmetic on this type");
                }
                break;
            }
            case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FREM: L_fp_arith: {
                const InterpType& ti = type_info(im, inst.type);
                if (ti.cls == VC_SCALAR) [[likely]] {
                    store_u64(dst, fp_binary(inst.op, scalar(a, inst.a, ti), scalar(a, inst.b, ti), ti.bits));
                    INTERP_NEXT();
                } else if (ti.cls == VC_VECTOR) {
                    Elements e = elements_of(im, ti);
                    const u8* x = operand_bytes(a, inst.a, inst.type);
                    const u8* y = operand_bytes(a, inst.b, inst.type);
                    for (u32 k = 0; k < e.count; k++) store_element(dst, e, k, fp_binary(inst.op, load_element(x, e, k), load_element(y, e, k), e.ti->bits));
                } else {
                    unsupported("floating-point arithmetic on this type");
                }
                break;
            }
            case OP_FNEG: {
                const InterpType& ti = type_info(im, inst.type);
                if (ti.cls == VC_SCALAR) [[likely]] {
                    store_u64(dst, scalar(a, inst.a, ti) ^ (u64{1} << (ti.bits - 1)));
                } else if (ti.cls == VC_VECTOR) {
                    Elements e = elements_of(im, ti);
                    const u8* x = operand_bytes(a, inst.a, inst.type);
                    for (u32 k = 0; k < e.count; k++) store_element(dst, e, k, load_element(x, e, k) ^ (u64{1} << (e.ti->bits - 1)));
                } else {
                    unsupported("fneg on this type");
                }
                break;
            }
            case OP_FREEZE:
                operand_to_cell(a, dst, inst.a, inst.type);
                break;
            case OP_ICMP: case OP_FCMP: L_compare: {
                const InterpType& ti = type_info(im, inst.type);
                bool fp = inst.op == OP_FCMP;
                if (ti.cls == VC_SCALAR) [[likely]] {
                    u64 x = scalar(a, inst.a, ti), y = scalar(a, inst.b, ti);
                    store_u64(dst, fp ? fp_compare(inst.sub, x, y, ti.bits) : int_compare(inst.sub, x, y, ti.bits));
                    INTERP_NEXT();
                } else if (ti.cls == VC_WIDE) {
                    store_u64(dst, wide_compare(inst.sub, wide(a, inst.a, ti, inst.type), wide(a, inst.b, ti, inst.type), ti.bits));
                } else if (ti.cls == VC_VECTOR) {
                    Elements e = elements_of(im, ti);
                    const u8* x = operand_bytes(a, inst.a, inst.type);
                    const u8* y = operand_bytes(a, inst.b, inst.type);
                    for (u32 k = 0; k < e.count; k++) {
                        u64 p = load_element(x, e, k), q = load_element(y, e, k);
                        dst[k] = static_cast<u8>(fp ? fp_compare(inst.sub, p, q, e.ti->bits) : int_compare(inst.sub, p, q, e.ti->bits));
                    }
                } else if (ti.kind == TY_INT && !fp) {
                    u64 x[BIG_WORDS], y[BIG_WORDS];  // plain-data-ok: filled by big_read
                    big_read(a, inst.a, ti, inst.type, x, big_predicate_signed(inst.sub));
                    big_read(a, inst.b, ti, inst.type, y, big_predicate_signed(inst.sub));
                    store_u64(dst, big_compare(inst.sub, x, y));
                } else {
                    unsupported("a comparison of this type");
                }
                break;
            }
            case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_FPTRUNC: case OP_FPEXT: case OP_FPTOUI: case OP_FPTOSI: case OP_UITOFP:
            case OP_SITOFP: case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST: L_cast: {
                const InterpType& to = type_info(im, inst.type);
                const InterpType& from = type_info(im, inst.b);
                if (to.cls == VC_SCALAR && from.cls == VC_SCALAR) [[likely]] {
                    store_u64(dst, cast_scalar(inst.op, scalar(a, inst.a, from), from, to));
                    INTERP_NEXT();
                } else if (inst.op == OP_BITCAST) {
                    // The same bytes. (A vector of i1 is a byte an element here, and a bit an element as an integer.)
                    bool bits_in = from.cls == VC_VECTOR && type_info(im, from.elem).bits == 1;
                    bool bits_out = to.cls == VC_VECTOR && type_info(im, to.elem).bits == 1;
                    u8 bytes[64] = {};
                    if (from.cls == VC_SCALAR) {
                        u64 v = scalar(a, inst.a, from);
                        memcpy(bytes, &v, 8);
                    } else if (bits_in) {
                        const u8* in = operand_bytes(a, inst.a, inst.b);
                        for (u32 k = 0; k < from.count && k < 512; k++) bytes[k / 8] |= static_cast<u8>((in[k] & 1) << (k % 8));
                    } else {
                        if (from.cell > sizeof(bytes) && to.cls != VC_SCALAR) {
                            memmove(dst, operand_bytes(a, inst.a, inst.b), min_of(from.cell, to.cell));
                            break;
                        }
                        memcpy(bytes, operand_bytes(a, inst.a, inst.b), min_of<u64>(from.cell, sizeof(bytes)));
                    }
                    if (to.cls == VC_SCALAR) {
                        store_u64(dst, mask_bits(load_u64(bytes), to.bits));
                    } else if (bits_out) {
                        for (u32 k = 0; k < to.count && k < 512; k++) dst[k] = (bytes[k / 8] >> (k % 8)) & 1;
                    } else {
                        memcpy(dst, bytes, min_of<u64>(to.cell, sizeof(bytes)));
                    }
                } else if (to.cls == VC_VECTOR && from.cls == VC_VECTOR) {
                    Elements in = elements_of(im, from), out = elements_of(im, to);
                    const u8* x = operand_bytes(a, inst.a, inst.b);
                    for (u32 k = 0; k < out.count; k++) store_element(dst, out, k, cast_scalar(inst.op, load_element(x, in, k), *in.ti, *out.ti));
                } else if (to.cls == VC_WIDE && from.cls == VC_SCALAR) {
                    u64 v = scalar(a, inst.a, from);
                    u128 r = 0;
                    switch (inst.op) {
                        case OP_SEXT: r = static_cast<u128>(static_cast<i128>(sext_bits(v, from.bits))); break;
                        case OP_FPTOUI: r = static_cast<u128>(fp_of(v, from.bits)); break;
                        case OP_FPTOSI: r = static_cast<u128>(static_cast<i128>(fp_of(v, from.bits))); break;
                        default: r = v; break;
                    }
                    store_wide(dst, r, to.bits);
                } else if (to.cls == VC_SCALAR && from.cls == VC_WIDE) {
                    u128 v = wide(a, inst.a, from, inst.b);
                    u64 r = 0;
                    switch (inst.op) {
                        case OP_UITOFP: r = fp_bits(static_cast<double>(v), to.bits); break;
                        case OP_SITOFP: r = fp_bits(static_cast<double>(sext_wide(v, from.bits)), to.bits); break;
                        default: r = mask_bits(static_cast<u64>(v), to.bits); break;
                    }
                    store_u64(dst, r);
                } else if (to.cls == VC_WIDE && from.cls == VC_WIDE) {
                    u128 v = wide(a, inst.a, from, inst.b);
                    store_wide(dst, inst.op == OP_SEXT ? static_cast<u128>(sext_wide(v, from.bits)) : v, to.bits);
                } else if (to.kind == TY_INT && from.kind == TY_INT && (inst.op == OP_TRUNC || inst.op == OP_ZEXT || inst.op == OP_SEXT)) {
                    u64 v[BIG_WORDS];  // plain-data-ok: filled by big_read
                    if (to.bits > BIG_BITS - 64) unsupported("arithmetic on an integer of more than %u bits", BIG_BITS - 64);
                    big_read(a, inst.a, from, inst.b, v, inst.op == OP_SEXT);
                    big_write(dst, to, v, to.cell);
                } else {
                    unsupported("a cast between these types");
                }
                break;
            }
            case OP_ALLOCA: {
                const InterpType& ti = type_info(im, inst.type);
                u64 count = inst.a ? scalar(a, inst.a, inst.b) : 1;
                u64 align = (inst.flags & MEM_ALIGN) ? u64{1} << ((inst.flags & MEM_ALIGN) - 1) : type_align(m, inst.type);
                store_u64(dst, push_slot(max_of<u64>(ti.size * count, 1), max_of<u64>(align, 16)));
                break;
            }
            case OP_LOAD: L_load: {
                const InterpType& ti = type_info(im, inst.type);
                u64 address = pointer(a, inst.a);
                if (inst.flags & (MEM_GS | MEM_FS)) [[unlikely]] {
                    if (inst.flags & MEM_FS) unsupported("a load through fs");
                    address += g.gs_base;
                }
                load_to_cell(dst, reinterpret_cast<const u8*>(address), ti);
                INTERP_NEXT();
            }
            case OP_STORE: L_store: {
                u64 address = pointer(a, inst.b);
                if (inst.flags & (MEM_GS | MEM_FS)) [[unlikely]] {
                    if (inst.flags & MEM_FS) unsupported("a store through fs");
                    address += g.gs_base;
                }
                operand_to_memory(a, reinterpret_cast<u8*>(address), inst.a, inst.type);
                INTERP_NEXT();
            }
            case OP_PTRADD: L_ptradd: {
                const InterpType& ti = type_info(im, inst.type);
                store_u64(dst, pointer(a, inst.a) + static_cast<u64>(sext_bits(scalar(a, inst.b, ti), ti.bits)));
                INTERP_NEXT();
            }
            case OP_GEP: L_gep: {
                const u32* x = extra + inst.a;
                u64 address = pointer(a, x[0]);
                TypeId t = inst.type;
                for (u32 k = 0; k < inst.b; k++) {
                    const InterpType& index_type = type_info(im, x[1 + 2 * k]);
                    if (index_type.cls != VC_SCALAR) unsupported("a getelementptr with a vector of indices");
                    i64 index = sext_bits(scalar(a, x[2 + 2 * k], index_type), index_type.bits);
                    if (k == 0) {
                        address += static_cast<u64>(index) * type_info(im, t).size;
                        continue;
                    }
                    const Type type = m->types[t];
                    if (type.kind == TY_STRUCT) {
                        address += type_member_offset(m, t, static_cast<u64>(index));
                        t = type_member(m, t, static_cast<u64>(index));
                    } else {
                        t = type.elem;
                        address += static_cast<u64>(index) * (type.kind == TY_VECTOR ? max_of<u64>(type_store_size(m, t), 1) : type_size(m, t));
                    }
                }
                store_u64(dst, address);
                INTERP_NEXT();
            }
            case OP_SELECT: {
                const u32* x = extra + inst.b;
                const InterpType& cond = type_info(im, x[2]);
                if (cond.cls == VC_SCALAR) [[likely]] {
                    operand_to_cell(a, dst, (scalar(a, inst.a, cond) & 1) ? x[0] : x[1], inst.type);
                } else {
                    const InterpType& ti = type_info(im, inst.type);
                    Elements e = elements_of(im, ti);
                    const u8* which = operand_bytes(a, inst.a, x[2]);
                    const u8* yes = operand_bytes(a, x[0], inst.type);
                    const u8* no = operand_bytes(a, x[1], inst.type);
                    for (u32 k = 0; k < e.count; k++) memcpy(dst + k * e.stride, ((which[k] & 1) ? yes : no) + k * e.stride, e.stride);
                }
                break;
            }
            case OP_CALL: case OP_INVOKE: {
                Call c = {};
                c.words = reinterpret_cast<const CallWords*>(extra + inst.a);
                c.args = reinterpret_cast<const CallArg*>(c.words + 1);
                c.dst = dst;
                c.type = inst.type;
                // A thunk that passes its arguments on also passes the result on, whatever its own type says.
                if (inst.flags & CALL_FORWARDS_VARARGS) c.dst = a->result;
                u64 target = 0;
                u16 kind = IX_NONE;
                Operand callee = c.words->callee;
                if (op_kind(callee) == OPK_GLOBAL) [[likely]] {
                    kind = im->callee_kind[op_payload(callee)];
                    if (!kind) target = symbol_addr(im, op_payload(callee));
                } else if (op_kind(callee) == OPK_CONST && m->consts[op_payload(callee)].kind == CK_ASM) {
                    Str text = m->asms[static_cast<u32>(m->consts[op_payload(callee)].bits)];
                    // Assembly with no text is only a wall to the optimiser: an output tied to an input is that input.
                    u64 open = 0;
                    while (open < text.len && text.data[open] != '"') open++;
                    u64 close = open + 1;
                    while (close < text.len && text.data[close] != '"') close++;
                    Str body = close < text.len ? Str{text.data + open + 1, close - open - 1} : Str{};
                    const InterpType& asm_result = type_info(im, inst.type);
                    if (memmem(body.data, body.len, "cpuid", 5) != nullptr && asm_result.cls == VC_AGG && m->types[inst.type].count == 4 && asm_result.size == 16) {
                        // The one instruction programs reach through assembly that has no intrinsic: eax, ebx, ecx and edx
                        // of the leaf and subleaf given.
                        u32 regs[4] = {};
                        __cpuid_count(static_cast<u32>(arg_scalar(a, c, 0)), c.words->arg_count > 1 ? static_cast<u32>(arg_scalar(a, c, 1)) : 0, regs[0],
                                      regs[1], regs[2], regs[3]);
                        memcpy(dst, regs, 16);
                        body = Str{};
                    } else if (str_eq(body, str_lit("nop"))) {
                        body = Str{};
                    }
                    if (close >= text.len || body.len) {
                        unsupported("inline assembly: %.*s", static_cast<int>(min_of<u64>(text.len, 120)), text.data);
                    }
                    u64 at = close + 1;
                    while (at < text.len && text.data[at] != '"') at++;
                    at++;
                    u32 arg = 0;
                    while (at < text.len && text.data[at] != '"') {
                        u64 item_end = at;
                        while (item_end < text.len && text.data[item_end] != ',' && text.data[item_end] != '"') item_end++;
                        bool output = text.data[at] == '=' && !(at + 1 < item_end && text.data[at + 1] == '*');
                        if (text.data[at] != '~' && !output) {
                            if (item_end == at + 1 && text.data[at] == '0' && arg < c.words->arg_count) operand_to_cell(a, dst, c.args[arg].value, inst.type);
                            arg++;
                        }
                        at = item_end + (item_end < text.len && text.data[item_end] == ',' ? 1 : 0);
                    }
                    if (inst.op == OP_INVOKE) {
                        prev = block;
                        block = c.words->normal;
                        goto enter_block;
                    }
                    break;
                } else {
                    target = pointer(a, callee);
                }
                if (!kind) [[likely]] {
                    call_target(a, inst, c, target);
                } else if (kind == IX_SETJMP || kind == IX_SJLJ_SETJMP) {
                    // The program's buffer is only a name for the place: the interpreter's own state is kept beside it.
                    InterpJump* jump = find_jump(arg_scalar(a, c, 0), true);
                    if (!host_jump) host_jump = static_cast<jmp_buf*>(arena_push(&g.stack, sizeof(jmp_buf), 16));
                    jump->activation = a->activation;
                    jump->host = host_jump;
                    jump->stack = g.stack.pos;
                    jump->slots = g.slot_top;
                    jump->ip = ip;
                    jump->block = block;
                    jump->prev = prev;
                    if (_setjmp(*host_jump) != 0) {
                        // A longjmp came back here: to the place its buffer names, which may be another call of setjmp.
                        const InterpJump* target_jump = g.jump_target;
                        g.running_module = im->index + 1;
                        g.running_function = function;
                        ip = target_jump->ip;
                        block = target_jump->block;
                        prev = target_jump->prev;
                        end = blocks[block].first_inst + blocks[block].inst_count;
                        arena_reset_to(&g.stack, target_jump->stack);
                        g.slot_top = target_jump->slots;
                        store_u64(cells + off[ip], g.jump_value);
                        if (insts[ip].op == OP_INVOKE) {
                            prev = block;
                            block = reinterpret_cast<const CallWords*>(extra + insts[ip].a)->normal;
                            goto enter_block;
                        }
                        continue;
                    }
                    store_u64(dst, 0);
                } else if (kind == IX_LONGJMP || kind == IX_SJLJ_LONGJMP) {
                    InterpJump* jump = find_jump(arg_scalar(a, c, 0), false);
                    if (!jump) unsupported("a longjmp to a setjmp that code outside the interpreter made");
                    u64 value = kind == IX_LONGJMP && c.words->arg_count > 1 ? mask_bits(arg_scalar(a, c, 1), 32) : 1;
                    g.jump_target = jump;
                    g.jump_value = value ? value : 1;
                    _longjmp(*static_cast<jmp_buf*>(jump->host), 1);
                } else {
                    intrinsic(a, kind, c);
                }
                if (inst.op == OP_INVOKE) {
                    prev = block;
                    block = c.words->normal;
                    goto enter_block;
                }
                break;
            }
            case OP_EXTRACTVALUE: {
                const u32* x = extra + inst.b;
                TypeId t = x[0];
                const u8* from = operand_bytes(a, inst.a, t);
                for (u32 k = 0; k < x[1]; k++) {
                    from += type_member_offset(m, t, x[2 + k]);
                    t = type_member(m, t, x[2 + k]);
                }
                load_to_cell(dst, from, type_info(im, inst.type));
                break;
            }
            case OP_INSERTVALUE: {
                const u32* x = extra + inst.a;
                memmove(dst, operand_bytes(a, x[0], inst.type), type_info(im, inst.type).cell);
                TypeId t = inst.type;
                u8* to = dst;
                for (u32 k = 0; k < x[3]; k++) {
                    to += type_member_offset(m, t, x[4 + k]);
                    t = type_member(m, t, x[4 + k]);
                }
                operand_to_memory(a, to, x[1], x[2]);
                break;
            }
            case OP_EXTRACTELEMENT: {
                const u32* x = extra + inst.b;
                Elements e = elements_of(im, type_info(im, x[0]));
                u64 index = scalar(a, x[1], x[2]);
                if (index >= e.count) unsupported("an element past the end of a vector");
                store_u64(dst, load_element(operand_bytes(a, inst.a, x[0]), e, static_cast<u32>(index)));
                break;
            }
            case OP_INSERTELEMENT: {
                const u32* x = extra + inst.a;
                const InterpType& ti = type_info(im, inst.type);
                Elements e = elements_of(im, ti);
                memmove(dst, operand_bytes(a, x[0], inst.type), ti.cell);
                u64 index = scalar(a, x[2], x[3]);
                if (index >= e.count) unsupported("an element past the end of a vector");
                store_element(dst, e, static_cast<u32>(index), scalar(a, x[1], *e.ti));
                break;
            }
            case OP_SHUFFLEVECTOR: {
                const u32* x = extra + inst.a;
                const InterpType& ti = type_info(im, inst.type);
                Elements e = elements_of(im, ti);
                u32 in_count = type_info(im, x[2]).count;
                const u8* first = operand_bytes(a, x[0], x[2]);
                const u8* second = operand_bytes(a, x[1], x[2]);
                for (u32 k = 0; k < e.count; k++) {
                    u32 which = x[3 + k];
                    u64 v = which == 0xFFFFFFFF ? 0 : which < in_count ? load_element(first, e, which) : load_element(second, e, which - in_count);
                    store_element(dst, e, k, v);
                }
                break;
            }
            case OP_ATOMICRMW: {
                const InterpType& ti = type_info(im, inst.type);
                if (ti.cls != VC_SCALAR || (inst.flags & (MEM_GS | MEM_FS))) unsupported("atomicrmw on this type");
                u8* address = reinterpret_cast<u8*>(pointer(a, inst.a));
                u64 old = load_scalar(address, ti), v = scalar(a, inst.b, ti), r = 0;
                switch (inst.sub) {
                    case RMW_XCHG: r = v; break;
                    case RMW_ADD: r = old + v; break;
                    case RMW_SUB: r = old - v; break;
                    case RMW_AND: r = old & v; break;
                    case RMW_NAND: r = ~(old & v); break;
                    case RMW_OR: r = old | v; break;
                    case RMW_XOR: r = old ^ v; break;
                    case RMW_MAX: r = sext_bits(old, ti.bits) > sext_bits(v, ti.bits) ? old : v; break;
                    case RMW_MIN: r = sext_bits(old, ti.bits) < sext_bits(v, ti.bits) ? old : v; break;
                    case RMW_UMAX: r = old > v ? old : v; break;
                    case RMW_UMIN: r = old < v ? old : v; break;
                    case RMW_FADD: r = fp_binary(OP_FADD, old, v, ti.bits); break;
                    case RMW_FSUB: r = fp_binary(OP_FSUB, old, v, ti.bits); break;
                    default: unsupported("this atomicrmw");
                }
                r = mask_bits(r, ti.bits);
                memcpy(address, &r, ti.store);
                store_u64(dst, old);
                break;
            }
            case OP_CMPXCHG: {
                const u32* x = extra + inst.a;
                const InterpType& ti = type_info(im, inst.type);
                if (inst.flags & (MEM_GS | MEM_FS)) unsupported("cmpxchg relative to gs or fs");
                u8* address = reinterpret_cast<u8*>(pointer(a, x[0]));
                if (ti.cls != VC_SCALAR) {
                    // (A wider value, as 128 bits: by its bytes.)
                    u8 was[32] = {};
                    if (ti.store > sizeof(was)) unsupported("cmpxchg on this type");
                    memcpy(was, address, ti.store);
                    bool same = memcmp(was, operand_bytes(a, x[1], inst.type), ti.store) == 0;
                    if (same) memcpy(address, operand_bytes(a, x[2], inst.type), ti.store);
                    memcpy(dst, was, ti.store);
                    dst[type_member_offset(m, x[3], 1)] = same;
                    break;
                }
                u64 old = load_scalar(address, ti), expected = scalar(a, x[1], ti);
                if (old == expected) {
                    u64 v = scalar(a, x[2], ti);
                    memcpy(address, &v, ti.store);
                }
                memcpy(dst, &old, ti.store);
                dst[type_member_offset(m, x[3], 1)] = old == expected;
                break;
            }
            case OP_FENCE:
                break;
            case OP_VA_ARG: {
                const InterpType& ti = type_info(im, inst.type);
                u64* list = reinterpret_cast<u64*>(pointer(a, inst.a));
                const u64* slot = reinterpret_cast<const u64*>(*list);
                *list += 8;
                if (ti.cls == VC_SCALAR) {
                    store_u64(dst, mask_bits(*slot, ti.bits));
                } else {
                    memcpy(dst, reinterpret_cast<const void*>(*slot), ti.cell);
                }
                break;
            }
            case OP_RET: {
                if (inst.type != T_VOID) {
                    operand_to_cell(a, result, inst.a, inst.type);
                } else if (u32 sret = im->sret_param[function]) {
                    // (Windows x64 returns the address of the result it was given.)
                    memcpy(result, cells + off[sret - 1], 8);
                }
                arena_reset_to(&g.stack, a->mark);
                g.slot_top = a->slot_mark;
                g.running_module = caller_module;
                g.running_function = caller_function;
                return;
            }
            case OP_BR: L_br:
                prev = block;
                block = inst.a;
                goto enter_block;
            case OP_CONDBR: L_condbr:
                prev = block;
                block = (scalar(a, inst.a, T_I1) & 1) ? inst.b : inst.type;
                goto enter_block;
            case OP_SWITCH: {
                const InterpType& ti = type_info(im, inst.type);
                const u32* x = extra + inst.b;
                u32 to = x[0];
                if (ti.cls == VC_SCALAR) [[likely]] {
                    u64 v = scalar(a, inst.a, ti);
                    for (u32 k = 0; k < x[1]; k++) {
                        if (scalar(a, x[2 + 2 * k], ti) == v) {
                            to = x[3 + 2 * k];
                            break;
                        }
                    }
                } else {
                    u128 v = wide(a, inst.a, ti, inst.type);
                    for (u32 k = 0; k < x[1]; k++) {
                        if (wide(a, x[2 + 2 * k], ti, inst.type) == v) {
                            to = x[3 + 2 * k];
                            break;
                        }
                    }
                }
                prev = block;
                block = to;
                goto enter_block;
            }
            case OP_INDIRECTBR: {
                u64 address = pointer(a, inst.a);
                u64 to = address - symbol_addr(im, a->f->symbol) - 1;
                if (to >= a->f->block_count) unsupported("a jump to an address that is no block of the function");
                prev = block;
                block = static_cast<u32>(to);
                goto enter_block;
            }
            case OP_UNREACHABLE:
                fflush(stdout);
                __builtin_trap();
            case OP_PHI:
                unsupported("a phi after the start of its block");
            default:
                // catchswitch, catchret, cleanupret and the pads: only an exception reaches them.
                unsupported("exception handling (instruction %u)", inst.op);
        }
    }
}

// What a thunk calls: thunk `id` was called with these argument slots (the first four from the
// registers, in the caller's home space) and these four floating-point registers. The result goes
// where the floating-point registers were, for the thunk to load rax and xmm0 from.
__attribute__((ms_abi)) void interp_entry(u32 id, u64* slots, u64* fp) {
    InterpThunk thunk = g.thunks[id];
    InterpModule* im = &g.modules[thunk.module];
    Module* m = im->m;
    const Function* f = &m->functions[thunk.function];
    // A float or double among the first four parameters came in its xmm register.
    for (u32 i = 0; i < f->arg_count && i < 4; i++) {
        u8 kind = m->types[m->insts[f->first_inst + i].type].kind;
        if (kind == TY_FLOAT || kind == TY_DOUBLE) slots[i] = fp[i];
    }
    alignas(16) u8 result[256] = {};
    TypeId return_type = m->type_members[m->types[m->symbols[f->symbol].type].elem];
    if (type_info(im, return_type).cell > sizeof(result)) unsupported("a function called from machine code that returns more than 256 bytes");
    run_function(im, thunk.function, slots, result);
    memcpy(fp, result, 16);
}

}  // namespace

bool interp_init(u32 module_count, u32 thunk_count) {
    if (!arena_init(&g.stack, {.reserve_size = gigabytes(8), .commit_chunk = megabytes(1), .name = "interpreter stack"}) ||
        !arena_init(&g.memory, {.reserve_size = gigabytes(64), .commit_chunk = megabytes(1), .name = "interpreter tables"})) {
        return false;
    }
    void* slots = os_reserve(SLOT_STACK_SIZE);
    if (!slots) return false;
    g.slot_low = reinterpret_cast<u64>(slots);
    g.slot_top = g.slot_committed = g.slot_low + SLOT_STACK_SIZE;
    g.modules = push_array_zero<InterpModule>(&g.memory, module_count);
    g.module_count = module_count;
    g.thunks = push_array_zero<InterpThunk>(&g.memory, max_of<u32>(thunk_count, 1));
    g.thunk_count = thunk_count;
    return true;
}

InterpModule* interp_module_init(u32 index, Module* m, const char* path, u32 first_thunk) {
    InterpModule* im = &g.modules[index];
    im->m = m;
    im->path = path;
    im->index = index;
    im->first_thunk = first_thunk;
    im->symbol_address = push_array_zero<u64>(&g.memory, m->symbols.count);
    im->callee_kind = push_array_zero<u16>(&g.memory, m->symbols.count);
    im->value_offset = push_array_zero<u32>(&g.memory, m->insts.count + 1);
    im->frame_size = push_array_zero<u32>(&g.memory, m->functions.count);
    im->sret_param = push_array_zero<u32>(&g.memory, m->functions.count);
    im->const_bytes = push_array_zero<u8*>(&g.memory, m->consts.count);
    im->insts = push_array_zero<const Inst*>(&g.memory, m->functions.count);
    im->type_capacity = m->types.count + 64;
    im->types = push_array_zero<InterpType>(&g.memory, im->type_capacity);
    for (u32 s = 1; s < m->symbols.count; s++) {
        const Symbol& symbol = m->symbols[s];
        // (A function the module itself defines is that function, whatever its name.)
        if (symbol.kind == SYM_FUNCTION && !(symbol.flags & SF_DEFINED)) im->callee_kind[s] = callee_kind_of(symbol_name(m, s));
    }
    for (u32 f = 1; f < m->functions.count; f++) g.thunks[first_thunk + f - 1] = InterpThunk{index, f};
    return im;
}

void interp_write_thunk(u32 thunk) {
    u8 code[INTERP_THUNK_SIZE] = {
        0x48, 0x89, 0x4C, 0x24, 0x08,        // mov [rsp+8], rcx
        0x48, 0x89, 0x54, 0x24, 0x10,        // mov [rsp+16], rdx
        0x4C, 0x89, 0x44, 0x24, 0x18,        // mov [rsp+24], r8
        0x4C, 0x89, 0x4C, 0x24, 0x20,        // mov [rsp+32], r9
        0x48, 0x83, 0xEC, 0x48,              // sub rsp, 0x48
        0xF2, 0x0F, 0x11, 0x44, 0x24, 0x20,  // movsd [rsp+0x20], xmm0
        0xF2, 0x0F, 0x11, 0x4C, 0x24, 0x28,  // movsd [rsp+0x28], xmm1
        0xF2, 0x0F, 0x11, 0x54, 0x24, 0x30,  // movsd [rsp+0x30], xmm2
        0xF2, 0x0F, 0x11, 0x5C, 0x24, 0x38,  // movsd [rsp+0x38], xmm3
        0xB9, 0, 0, 0, 0,                    // mov ecx, the thunk's number
        0x48, 0x8D, 0x54, 0x24, 0x50,        // lea rdx, [rsp+0x50]: the home space, then the stack arguments
        0x4C, 0x8D, 0x44, 0x24, 0x20,        // lea r8, [rsp+0x20]
        0x48, 0xB8, 0, 0, 0, 0, 0, 0, 0, 0,  // mov rax, interp_entry
        0xFF, 0xD0,                          // call rax
        0x48, 0x8B, 0x44, 0x24, 0x20,        // mov rax, [rsp+0x20]
        0x0F, 0x10, 0x44, 0x24, 0x20,        // movups xmm0, [rsp+0x20]
        0x48, 0x83, 0xC4, 0x48,              // add rsp, 0x48
        0xC3,                                // ret
    };
    memcpy(code + 49, &thunk, 4);
    u64 entry = reinterpret_cast<u64>(&interp_entry);
    memcpy(code + 65, &entry, 8);
    memcpy(reinterpret_cast<void*>(g.thunk_base + u64{thunk} * INTERP_THUNK_SIZE), code, sizeof(code));
}

u64 interp_addr_value(InterpModule* im, const ConstAddr& addr) { return addr_value(im, addr); }

u64 interp_const_address(InterpModule* im, u32 constant) {
    InterpType pointer = {};
    pointer.bits = 64;
    Operand o = op_const(constant);
    if (im->m->consts[constant].kind == CK_NONE) return 0;
    return const_scalar(im, op_payload(o), pointer);
}

}  // namespace uc::be

#endif
