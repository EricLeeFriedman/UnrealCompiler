// The module's tables and its type table: see ir.h.
#include "backend/ir.h"

#include "base/hash.h"

namespace uc::be {

namespace {

// Binds every table to its arena and gives each its "none" entry and fixed entries.
void tables_begin(Module* m) {
    u32 next = 0;
    m->types.init(&m->arenas[next++]);
    m->type_members.init(&m->arenas[next++]);
    m->member_offsets.init(&m->arenas[next++]);
    m->type_names.init(&m->arenas[next++]);
    m->symbols.init(&m->arenas[next++]);
    m->symbol_of_name.init(&m->arenas[next++]);
    m->functions.init(&m->arenas[next++]);
    m->variables.init(&m->arenas[next++]);
    m->blocks.init(&m->arenas[next++]);
    m->insts.init(&m->arenas[next++]);
    m->extra.init(&m->arenas[next++]);
    m->consts.init(&m->arenas[next++]);
    m->const_elems.init(&m->arenas[next++]);
    m->words.init(&m->arenas[next++]);
    m->addrs.init(&m->arenas[next++]);
    m->data.init(&m->arenas[next++]);
    m->relocs.init(&m->arenas[next++]);
    m->rare_relocs.init(&m->arenas[next++]);
    m->attr_of_text.init(&m->arenas[next++]);
    m->passthrough.init(&m->arenas[next++]);
    m->inst_locs.init(&m->arenas[next++]);
    m->debug_locs.init(&m->arenas[next++]);
    m->debug_sites.init(&m->arenas[next++]);
    m->debug_vars.init(&m->arenas[next++]);
    m->debug_notes.init(&m->arenas[next++]);
    m->debug_globals.init(&m->arenas[next++]);
    m->metadata.init(&m->arenas[next++]);
    m->compile_unit = 0;
    m->more_features = 0;
    UC_CHECK(next == sizeof(m->arenas) / sizeof(m->arenas[0]));
    m->comdats.init(&m->misc);
    m->param_attrs.init(&m->misc);
    m->fn_attrs.init(&m->misc);
    m->attr_groups.init(&m->misc);
    m->asms.init(&m->misc);
    m->type_index.init(&m->misc);

    static const Type fixed[T_FIXED_COUNT] = {
        {TY_VOID, TYF_LAID_OUT, 0, 0, 0, 0, 0},      {TY_INT, TYF_LAID_OUT, 0, 0, 0, 1, 1},      {TY_INT, TYF_LAID_OUT, 0, 0, 0, 8, 1},
        {TY_INT, TYF_LAID_OUT, 1, 0, 0, 16, 2},      {TY_INT, TYF_LAID_OUT, 2, 0, 0, 32, 4},     {TY_INT, TYF_LAID_OUT, 3, 0, 0, 64, 8},
        {TY_INT, 0, 0, 0, 0, 128, 0},                {TY_FLOAT, TYF_LAID_OUT, 2, 0, 0, 0, 4},    {TY_DOUBLE, TYF_LAID_OUT, 3, 0, 0, 0, 8},
        {TY_PTR, TYF_LAID_OUT, 3, 0, 0, 0, 8},       {TY_LABEL, TYF_LAID_OUT, 0, 0, 0, 0, 0},    {TY_TOKEN, TYF_LAID_OUT, 0, 0, 0, 0, 0},
        {TY_METADATA, TYF_LAID_OUT, 0, 0, 0, 0, 0},  {TY_HALF, TYF_LAID_OUT, 1, 0, 0, 0, 2},
    };
    m->types.append(fixed, T_FIXED_COUNT);
    memset(m->type_names.push_n(T_FIXED_COUNT), 0, T_FIXED_COUNT * sizeof(StrId));
    memset(m->int_types, 0, sizeof(m->int_types));
    m->int_types[1] = T_I1;
    m->int_types[8] = T_I8;
    m->int_types[16] = T_I16;
    m->int_types[32] = T_I32;
    m->int_types[64] = T_I64;
    m->int_types[128] = T_I128;

    m->symbols.push(Symbol{});
    m->functions.push(Function{});
    m->variables.push(Variable{});
    m->comdats.push(Comdat{});
    m->param_attrs.push(ParamAttr{});
    m->fn_attrs.push(FnAttr{{}, FA_BUILD_FEATURES});
    static const Const fixed_consts[C_FIXED_COUNT] = {{CK_NONE, {}, 0, 0}, {CK_ZERO, {}, 0, 0}, {CK_UNDEF, {}, 0, 0}, {CK_POISON, {}, 0, 0}, {CK_NONE_TOKEN, {}, 0, 0}};
    m->consts.append(fixed_consts, C_FIXED_COUNT);
    m->addrs.push(ConstAddr{});
    m->rare_relocs.push(RareReloc{});

    m->source_filename = Str{};
    m->datalayout = Str{};
    m->triple = Str{};
    m->i128_align_log2 = 4;
}

u64 hash_type(u8 kind, u8 flags, u64 count, u32 elem, const TypeId* members, u32 member_count) {
    u64 head[2] = {u64{kind} | u64{flags} << 8 | u64{elem} << 32, count};
    u64 h = hash_bytes(head, sizeof(head));
    return member_count ? hash_bytes(members, u64{member_count} * sizeof(TypeId), h) : h;
}

TypeId type_push(Module* m, const Type& t) {
    m->type_names.push(StrId{});
    return m->types.push(t);
}

TypeId type_with_elem(Module* m, u8 kind, TypeId elem, u64 count) {
    u64 h = hash_type(kind, 0, count, elem, nullptr, 0);
    u32 found = m->type_index.find(h, [&](u32 id) {
        const Type& t = m->types.data[id];
        return t.kind == kind && t.elem == elem && t.count == count;
    });
    if (found != HashIndex::kNone) return found;
    Type t = {};
    t.kind = kind;
    t.elem = elem;
    t.count = count;
    TypeId id = type_push(m, t);
    m->type_index.add(h, id);
    return id;
}

TypeId type_with_members(Module* m, u8 kind, u8 flags, const TypeId* members, u32 count) {
    u64 h = hash_type(kind, flags, count, 0, members, count);
    u32 found = m->type_index.find(h, [&](u32 id) {
        const Type& t = m->types.data[id];
        return t.kind == kind && t.flags == (flags | (t.flags & TYF_LAID_OUT)) && t.count == count &&
               (count == 0 || memcmp(m->type_members.data + t.elem, members, u64{count} * sizeof(TypeId)) == 0);
    });
    if (found != HashIndex::kNone) return found;
    Type t = {};
    t.kind = kind;
    t.flags = flags;
    t.elem = m->type_members.count;
    t.count = count;
    m->type_members.append(members, count);
    if (count) memset(m->member_offsets.push_n(count), 0, u64{count} * sizeof(u64));
    TypeId id = type_push(m, t);
    m->type_index.add(h, id);
    return id;
}

u8 log2_of(u64 pow2) {
    u8 n = 0;
    while ((u64{1} << n) < pow2) n++;
    return n;
}

}  // namespace

bool module_init(Module* m, const ModuleDesc& desc) {
    u64 scale = desc.reserve_scale ? desc.reserve_scale : 1;
    for (Arena& arena : m->arenas) {
        if (!arena_init(&arena, {.reserve_size = gigabytes(8) * scale, .commit_chunk = megabytes(1), .name = "backend module table"})) return false;
    }
    if (!arena_init(&m->misc, {.reserve_size = gigabytes(4) * scale, .name = "backend module"})) return false;
    if (!strtab_init(&m->strings)) return false;
    tables_begin(m);
    return true;
}

void module_destroy(Module* m) {
    for (Arena& arena : m->arenas) arena_destroy(&arena);
    arena_destroy(&m->misc);
    strtab_destroy(&m->strings);
    memset(static_cast<void*>(m), 0, sizeof(*m));
}

void module_reset(Module* m) {
    for (Arena& arena : m->arenas) arena_reset(&arena);
    arena_reset(&m->misc);
    strtab_reset(&m->strings);
    tables_begin(m);
}

TypeId type_int(Module* m, u32 bits) {
    if (bits <= 128 && m->int_types[bits]) return m->int_types[bits];
    TypeId id = type_with_elem(m, TY_INT, 0, bits);
    if (bits <= 128) m->int_types[bits] = id;
    return id;
}

TypeId type_ptr(Module* m, u32 address_space) {
    if (address_space == 0) return T_PTR;
    TypeId id = type_with_elem(m, TY_PTR, 0, address_space);
    Type& t = m->types[id];
    t.align_log2 = 3;
    t.size = 8;
    t.flags |= TYF_LAID_OUT;
    return id;
}

TypeId type_vector(Module* m, TypeId elem, u64 count) { return type_with_elem(m, TY_VECTOR, elem, count); }
TypeId type_array(Module* m, TypeId elem, u64 count) { return type_with_elem(m, TY_ARRAY, elem, count); }
TypeId type_struct(Module* m, const TypeId* members, u32 count, bool packed) {
    return type_with_members(m, TY_STRUCT, packed ? TYF_PACKED : 0, members, count);
}
TypeId type_function(Module* m, const TypeId* members, u32 count, bool vararg) {
    return type_with_members(m, TY_FUNCTION, vararg ? TYF_VARARG : 0, members, count);
}

TypeId type_named(Module* m, StrId name) {
    // (Few: found by walking the names. A module of C has tens, our frontend's modules none.)
    u64 h = hash_u64(u64{name.value} | u64{1} << 40);
    u32 found = m->type_index.find(h, [&](u32 id) { return m->type_names.data[id] == name; });
    if (found != HashIndex::kNone) return found;
    Type t = {};
    t.kind = TY_STRUCT;
    t.flags = TYF_NAMED | TYF_OPAQUE;
    TypeId id = type_push(m, t);
    m->type_names.data[id] = name;
    m->type_index.add(h, id);
    return id;
}

void type_set_body(Module* m, TypeId named, const TypeId* members, u32 count, bool packed) {
    Type& t = m->types[named];
    t.flags = static_cast<u8>(TYF_NAMED | (packed ? TYF_PACKED : 0));
    t.elem = m->type_members.count;
    t.count = count;
    m->type_members.append(members, count);
    if (count) memset(m->member_offsets.push_n(count), 0, u64{count} * sizeof(u64));
}

void type_lay_out(Module* m, TypeId id) {
    Type t = m->types[id];
    switch (t.kind) {
        case TY_INT: {
            u64 bytes = (t.count + 7) / 8;
            // (An integer takes the alignment of the next size the data layout names: 8, 16, 32, 64, 128 bits.)
            u64 align = t.count <= 8 ? 1 : t.count <= 16 ? 2 : t.count <= 32 ? 4 : t.count <= 64 ? 8 : u64{1} << m->i128_align_log2;
            t.align_log2 = log2_of(align);
            t.size = align_up(bytes, align);
            break;
        }
        case TY_X86_FP80:
            t.align_log2 = 4;
            t.size = 16;
            break;
        case TY_VECTOR: {
            const Type& elem = type_get(m, static_cast<TypeId>(t.elem));
            u64 bits = (elem.kind == TY_INT ? elem.count : elem.size * 8) * t.count;
            u64 bytes = (bits + 7) / 8;
            // (A vector is aligned to its size, rounded up to a power of two.)
            u64 align = next_pow2(max_of<u64>(bytes, 1));
            t.align_log2 = log2_of(align);
            t.size = align_up(bytes, align);
            break;
        }
        case TY_ARRAY: {
            const Type& elem = type_get(m, static_cast<TypeId>(t.elem));
            t.align_log2 = elem.align_log2;
            t.size = elem.size * t.count;
            break;
        }
        case TY_STRUCT: {
            u64 offset = 0;
            u8 align_log2 = 0;
            bool packed = (t.flags & TYF_PACKED) != 0;
            for (u64 i = 0; i < t.count; i++) {
                const Type& member = type_get(m, m->type_members[static_cast<u32>(t.elem + i)]);
                u8 member_align = packed ? 0 : member.align_log2;
                offset = align_up(offset, u64{1} << member_align);
                m->member_offsets[static_cast<u32>(t.elem + i)] = offset;
                offset += member.size;
                align_log2 = max_of(align_log2, member_align);
            }
            t.align_log2 = align_log2;
            t.size = align_up(offset, u64{1} << align_log2);
            break;
        }
        default:
            break;
    }
    t.flags |= TYF_LAID_OUT;
    m->types[id] = t;
}

u64 type_store_size(Module* m, TypeId id) {
    const Type& t = type_get(m, id);
    if (t.kind == TY_INT) return (t.count + 7) / 8;
    if (t.kind == TY_VECTOR) {
        const Type& elem = type_get(m, static_cast<TypeId>(t.elem));
        return ((elem.kind == TY_INT ? elem.count : elem.size * 8) * t.count + 7) / 8;
    }
    if (t.kind == TY_X86_FP80) return 10;
    return t.size;
}

TypeId type_member(Module* m, TypeId id, u64 index) {
    const Type& t = m->types[id];
    if (t.kind == TY_STRUCT) {
        UC_CHECK(index < t.count);
        return m->type_members[static_cast<u32>(t.elem + index)];
    }
    return static_cast<TypeId>(t.elem);
}

u64 type_member_offset(Module* m, TypeId id, u64 index) {
    const Type& t = type_get(m, id);
    if (t.kind == TY_STRUCT) {
        UC_CHECK(index < t.count);
        return m->member_offsets[static_cast<u32>(t.elem + index)];
    }
    return type_size(m, static_cast<TypeId>(t.elem)) * index;
}

TypeId inst_result_type(Module* m, const Function* f, const Inst* inst) {
    switch (inst->op) {
        case OP_ICMP:
        case OP_FCMP: {
            const Type& t = m->types[inst->type];
            return t.kind == TY_VECTOR ? type_vector(m, T_I1, t.count) : T_I1;
        }
        case OP_ALLOCA:
        case OP_PTRADD:
            return T_PTR;
        case OP_GEP: {
            // (A vector of pointers when the base or an index is one: not something we are handed.)
            return T_PTR;
        }
        case OP_STORE:
        case OP_FENCE:
        case OP_RET:
        case OP_BR:
        case OP_CONDBR:
        case OP_SWITCH:
        case OP_INDIRECTBR:
        case OP_UNREACHABLE:
        case OP_CATCHRET:
        case OP_CLEANUPRET:
            return T_VOID;
        case OP_CMPXCHG:
            return function_extra(m, f)[inst->a + 3];
        case OP_CATCHSWITCH:
        case OP_CATCHPAD:
        case OP_CLEANUPPAD:
            return T_TOKEN;
        default:
            return inst->type;
    }
}

// The pointer type a load or store goes through: plain, or relative to gs or fs.
static TypeId memory_pointer_type(Module* m, u16 flags) {
    if (flags & MEM_GS) return type_ptr(m, 256);
    if (flags & MEM_FS) return type_ptr(m, 257);
    return T_PTR;
}

// Calls `add(slot, type)` with every place in `inst` and its extra words that holds a value.
template <class Add>
static inline void walk_operands(Module* m, u32* extra, Inst* inst, Add add) {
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
            add(inst->a, memory_pointer_type(m, inst->flags));
            break;
        case OP_STORE:
            add(inst->a, inst->type);
            add(inst->b, memory_pointer_type(m, inst->flags));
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
            add(x[1], static_cast<TypeId>(m->types[inst->type].elem));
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
            add(inst->a, memory_pointer_type(m, inst->flags));
            add(inst->b, inst->type);
            break;
        case OP_CMPXCHG: {
            u32* x = extra + inst->a;
            add(x[0], memory_pointer_type(m, inst->flags));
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

void inst_operands(Module* m, const Function* f, const Inst* inst, Array<TypedOperand>* out) {
    walk_operands(m, function_extra(m, f), const_cast<Inst*>(inst), [&](Operand& slot, TypeId type) { out->push(TypedOperand{slot, type}); });
}

bool small_i128(const Module* m, Operand o, i64* out) {
    if (op_kind(o) == OPK_IMM) {
        *out = op_imm_value(o);
        return true;
    }
    if (op_kind(o) != OPK_CONST) return false;
    const Const k = m->consts[op_payload(o)];
    if (k.type != T_I128 || k.kind != CK_BIGINT) return false;
    const u64 low = m->words[static_cast<u32>(k.bits)], high = m->words[static_cast<u32>(k.bits) + 1];
    *out = static_cast<i64>(low);
    return high == (low >> 63 ? ~u64{0} : 0) && fits_imm(*out);
}

void inst_operand_slots(Module* m, u32* extra, Inst* inst, Array<Operand*>* out) {
    walk_operands(m, extra, inst, [&](Operand& slot, TypeId) { out->push(&slot); });
}

// Calls `add(slot)` with every place in `inst` and its extra words that names a block.
template <class Add>
static inline void walk_successors(u32* extra, Inst* inst, Add add) {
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

void inst_successors(const Module* m, const Function* f, const Inst* inst, Array<u32>* out) {
    walk_successors(function_extra(m, f), const_cast<Inst*>(inst), [&](u32& slot) { out->push(slot); });
}

void inst_successor_slots(u32* extra, Inst* inst, Array<u32*>* out) {
    walk_successors(extra, inst, [&](u32& slot) { out->push(&slot); });
}

// The extra words of an instruction that has them: `count` from offset `*field`. Null when it has none.
u32* inst_extra_field(const Module* m, const u32* extra, Inst* inst, u32* count) {
    switch (inst->op) {
        case OP_GEP:
            *count = 1 + 2 * inst->b;
            return &inst->a;
        case OP_PHI:
            *count = 2 * inst->b;
            return &inst->a;
        case OP_SELECT:
        case OP_EXTRACTELEMENT:
            *count = 3;
            return &inst->b;
        case OP_CALL:
        case OP_INVOKE:
            *count = CALL_WORDS + CALL_ARG_WORDS * reinterpret_cast<const CallWords*>(extra + inst->a)->arg_count;
            return &inst->a;
        case OP_EXTRACTVALUE:
            *count = 2 + extra[inst->b + 1];
            return &inst->b;
        case OP_INSERTVALUE:
            *count = 4 + extra[inst->a + 3];
            return &inst->a;
        case OP_SHUFFLEVECTOR:
            *count = 3 + static_cast<u32>(m->types.data[inst->type].count);
            return &inst->a;
        case OP_INSERTELEMENT:
        case OP_CMPXCHG:
            *count = 4;
            return &inst->a;
        case OP_SWITCH:
            *count = 2 + 2 * extra[inst->b + 1];
            return &inst->b;
        case OP_INDIRECTBR:
            *count = 1 + extra[inst->b];
            return &inst->b;
        case OP_CATCHSWITCH:
            *count = 3 + extra[inst->a + 2];
            return &inst->a;
        case OP_CATCHPAD:
        case OP_CLEANUPPAD:
            *count = 1 + 2 * extra[inst->b];
            return &inst->b;
        default:
            *count = 0;
            return nullptr;
    }
}

u32 symbol_named(Module* m, Str name) {
    const StrId id = strtab_intern(&m->strings, name);
    if (id.value >= m->symbol_of_name.count) {
        const u32 old = m->symbol_of_name.count, grown = max_of(id.value + 1, old * 2);
        memset(m->symbol_of_name.push_n(grown - old), 0, u64{grown - old} * sizeof(u32));
    }
    if (const u32 symbol = m->symbol_of_name.data[id.value]) return symbol;
    Symbol s = {};
    s.name = id;
    return m->symbol_of_name.data[id.value] = m->symbols.push(s);
}

}  // namespace uc::be
