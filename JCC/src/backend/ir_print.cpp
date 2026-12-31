// The printer: see ir_print.h.
#include "backend/ir_print.h"

#include "base/thread_arenas.h"

#include <algorithm>
#include <cstdio>

namespace uc::be {

namespace {

struct Writer {
    Module* m;
    Arena* out;
    const Function* fn;  // the function being written
};

inline void put(Writer* w, const char* s, u64 len) { memcpy(push_array<char>(w->out, len), s, len); }
inline void put(Writer* w, Str s) { put(w, s.data, s.len); }
template <usize N> inline void put(Writer* w, const char (&literal)[N]) { put(w, literal, N - 1); }
inline void put_char(Writer* w, char c) { *push_array<char>(w->out, 1) = c; }
inline void put_word(Writer* w, const char* word) { put(w, word, strlen(word)); }

void put_u64(Writer* w, u64 v) {
    char digits[24];  // plain-data-ok: filled from the end
    u32 n = 0;
    do {
        digits[23 - n++] = static_cast<char>('0' + v % 10);
        v /= 10;
    } while (v);
    put(w, digits + 24 - n, n);
}

void put_i64(Writer* w, i64 v) {
    if (v < 0) {
        put_char(w, '-');
        put_u64(w, 0 - static_cast<u64>(v));
    } else {
        put_u64(w, static_cast<u64>(v));
    }
}

void put_hex64(Writer* w, u64 v) {
    char text[20];  // plain-data-ok: snprintf fills it
    int n = snprintf(text, sizeof(text), "0x%016llX", static_cast<unsigned long long>(v));
    put(w, text, static_cast<u64>(n));
}

bool plain_name(Str s) {
    if (s.len == 0) return false;
    for (u64 i = 0; i < s.len; i++) {
        char c = s.data[i];
        bool ok = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '$' || c == '.' || c == '_' || c == '-';
        if (!ok) return false;
    }
    return !(s.data[0] >= '0' && s.data[0] <= '9');
}

void put_escaped(Writer* w, const char* data, u64 len) {
    static const char HEX[] = "0123456789ABCDEF";
    for (u64 i = 0; i < len; i++) {
        u8 c = static_cast<u8>(data[i]);
        if (c < 32 || c >= 127 || c == '"' || c == '\\') {
            char escape[3] = {'\\', HEX[c >> 4], HEX[c & 15]};
            put(w, escape, 3);
        } else {
            put_char(w, static_cast<char>(c));
        }
    }
}

void put_name(Writer* w, Str s) {
    if (plain_name(s)) {
        put(w, s);
        return;
    }
    put_char(w, '"');
    put_escaped(w, s.data, s.len);
    put_char(w, '"');
}

void put_symbol(Writer* w, u32 symbol) {
    const Symbol& s = w->m->symbols[symbol];
    put_char(w, '@');
    if (s.flags & SF_NUMBERED) put(w, ".ucn.");  // a number is not a name LLVM lets us choose
    put_name(w, strtab_get(&w->m->strings, s.name));
}

void put_type(Writer* w, TypeId id) {
    Module* m = w->m;
    const Type t = m->types[id];
    switch (t.kind) {
        case TY_VOID: put(w, "void"); break;
        case TY_INT:
            put_char(w, 'i');
            put_u64(w, t.count);
            break;
        case TY_FLOAT: put(w, "float"); break;
        case TY_DOUBLE: put(w, "double"); break;
        case TY_PTR:
            put(w, "ptr");
            if (t.count) {
                put(w, " addrspace(");
                put_u64(w, t.count);
                put_char(w, ')');
            }
            break;
        case TY_LABEL: put(w, "label"); break;
        case TY_TOKEN: put(w, "token"); break;
        case TY_METADATA: put(w, "metadata"); break;
        case TY_X86_FP80: put(w, "x86_fp80"); break;
        case TY_HALF: put(w, "half"); break;
        case TY_VECTOR:
        case TY_ARRAY:
            put_char(w, t.kind == TY_ARRAY ? '[' : '<');
            put_u64(w, t.count);
            put(w, " x ");
            put_type(w, static_cast<TypeId>(t.elem));
            put_char(w, t.kind == TY_ARRAY ? ']' : '>');
            break;
        case TY_STRUCT:
            if (t.flags & TYF_NAMED) {
                put_char(w, '%');
                put_name(w, strtab_get(&m->strings, m->type_names[id]));
                break;
            }
            put_word(w, (t.flags & TYF_PACKED) ? "<{" : "{");
            for (u64 i = 0; i < t.count; i++) {
                put_word(w, i ? ", " : " ");
                put_type(w, m->type_members[static_cast<u32>(t.elem + i)]);
            }
            put_word(w, (t.flags & TYF_PACKED) ? " }>" : " }");
            break;
        case TY_FUNCTION:
            put_type(w, m->type_members[t.elem]);
            put(w, " (");
            for (u64 i = 1; i < t.count; i++) {
                if (i > 1) put(w, ", ");
                put_type(w, m->type_members[static_cast<u32>(t.elem + i)]);
            }
            if (t.flags & TYF_VARARG) put_word(w, t.count > 1 ? ", ..." : "...");
            put_char(w, ')');
            break;
    }
}

void put_value(Writer* w, u32 value) {
    put(w, "%v");
    put_u64(w, value);
}
void put_block(Writer* w, u32 block) {
    put(w, "%b");
    put_u64(w, block);
}

// A multi-word unsigned integer in decimal.
void put_big(Writer* w, const u64* words, u32 count) {
    u64 copy[64];  // plain-data-ok: filled below
    count = min_of<u32>(count, 64);
    memcpy(copy, words, count * sizeof(u64));
    char digits[1300];  // plain-data-ok: filled from the end
    u32 n = 0;
    for (;;) {
        u64 remainder = 0;
        bool any = false;
        for (u32 i = count; i-- > 0;) {
            // (Two 32-bit halves, so every step fits 64 bits.)
            u64 high = remainder << 32 | copy[i] >> 32;
            u64 low = (high % 10) << 32 | (copy[i] & 0xFFFFFFFFu);
            copy[i] = (high / 10) << 32 | low / 10;
            remainder = low % 10;
            any |= copy[i] != 0;
        }
        digits[sizeof(digits) - 1 - n++] = static_cast<char>('0' + remainder);
        if (!any) break;
    }
    put(w, digits + sizeof(digits) - n, n);
}

void put_fp(Writer* w, TypeId type, u64 bits) {
    if (type == T_HALF) {
        char text[12];  // plain-data-ok: snprintf fills it
        int n = snprintf(text, sizeof(text), "0xH%04X", static_cast<unsigned>(bits & 0xFFFF));
        put(w, text, static_cast<u64>(n));
        return;
    }
    if (w->m->types[type].kind == TY_FLOAT) {
        // (LLVM writes a float as the double of the same value.)
        float f = 0;
        u32 narrow = static_cast<u32>(bits);
        memcpy(&f, &narrow, 4);
        double d = f;
        // A signalling NaN must not be quieted by the conversion: build the double's bits by hand.
        if (f != f) {
            u64 wide = (u64{narrow >> 31} << 63) | (u64{0x7FF} << 52) | (u64{narrow & 0x7FFFFF} << 29);
            put_hex64(w, wide);
            return;
        }
        memcpy(&bits, &d, 8);
    }
    put_hex64(w, bits);
}

// symbol + addend - minus, or a block's address, as a constant of `type`.
void put_addr(Writer* w, TypeId type, const ConstAddr& a) {
    Module* m = w->m;
    const Type t = m->types[type];
    bool is_ptr = t.kind == TY_PTR;
    // The address as a pointer first.
    auto base = [&]() {
        if (a.block) {
            put(w, "blockaddress(");
            put_symbol(w, a.symbol);
            put(w, ", %b");
            put_u64(w, a.block - 1);
            put_char(w, ')');
            return;
        }
        if (a.addend && !a.minus && !a.block) {
            put(w, "getelementptr (i8, ptr ");
            put_symbol(w, a.symbol);
            put(w, ", i64 ");
            put_i64(w, a.addend);
            put_char(w, ')');
            return;
        }
        put_symbol(w, a.symbol);
    };
    if (!a.minus) {
        if (is_ptr) {
            base();
        } else if (t.count == 64) {
            put(w, "ptrtoint (ptr ");
            base();
            put(w, " to i64)");
        } else {
            put(w, "trunc (i64 ptrtoint (ptr ");
            base();
            put(w, " to i64) to ");
            put_type(w, type);
            put_char(w, ')');
        }
        return;
    }
    // A difference: sub (i64 ptrtoint a, i64 ptrtoint b), plus the addend.
    auto difference = [&]() {
        bool negated = !a.symbol && !a.block;  // integer - address: the addend is what it is taken from
        if (a.addend && !negated) put(w, "add (i64 ");
        if (negated) {
            put(w, "sub (i64 ");
            put_i64(w, a.addend);
            put(w, ", i64 ptrtoint (ptr ");
        } else {
            put(w, "sub (i64 ptrtoint (ptr ");
            base();
            put(w, " to i64), i64 ptrtoint (ptr ");
        }
        if (a.minus_block) {
            put(w, "blockaddress(");
            put_symbol(w, a.minus);
            put(w, ", %b");
            put_u64(w, a.minus_block - 1);
            put_char(w, ')');
        } else {
            put_symbol(w, a.minus);
        }
        put(w, " to i64))");
        if (a.addend && !negated) {
            put(w, ", i64 ");
            put_i64(w, a.addend);
            put_char(w, ')');
        }
    };
    if (is_ptr) {
        put(w, "inttoptr (i64 ");
        difference();
        put(w, " to ptr)");
    } else if (t.count == 64) {
        difference();
    } else {
        put(w, "trunc (i64 ");
        difference();
        put(w, " to ");
        put_type(w, type);
        put_char(w, ')');
    }
}

void put_operand(Writer* w, TypeId type, Operand o) {
    Module* m = w->m;
    switch (op_kind(o)) {
        case OPK_VALUE:
            put_value(w, o);
            return;
        case OPK_GLOBAL:
            put_symbol(w, op_payload(o));
            return;
        case OPK_IMM: {
            i64 v = op_imm_value(o);
            const Type& t = m->types[type];
            if (t.kind == TY_PTR) {
                put(w, "null");
            } else if (type == T_I1) {
                put_word(w, (v & 1) ? "true" : "false");
            } else {
                put_i64(w, v);
            }
            return;
        }
    }
    const Const c = m->consts[op_payload(o)];
    switch (c.kind) {
        case CK_ZERO: put_word(w, m->types[type].kind == TY_PTR ? "null" : "zeroinitializer"); break;
        case CK_UNDEF: put(w, "undef"); break;
        case CK_POISON: put(w, "poison"); break;
        case CK_NONE_TOKEN: put(w, "none"); break;
        case CK_INT:
            if (m->types[type].kind == TY_PTR) {
                put(w, "inttoptr (i64 ");
                put_u64(w, c.bits);
                put(w, " to ptr)");
            } else {
                put_u64(w, c.bits);
            }
            break;
        case CK_BIGINT: put_big(w, m->words.data + c.bits, static_cast<u32>((m->types[type].count + 63) / 64)); break;
        case CK_FP: put_fp(w, type, c.bits); break;
        case CK_AGG: {
            const Type t = m->types[type];
            const char* open = t.kind == TY_ARRAY ? "[" : t.kind == TY_VECTOR ? "<" : (t.flags & TYF_PACKED) ? "<{ " : "{ ";
            const char* close = t.kind == TY_ARRAY ? "]" : t.kind == TY_VECTOR ? ">" : (t.flags & TYF_PACKED) ? " }>" : " }";
            put(w, open, strlen(open));
            for (u64 i = 0; i < t.count; i++) {
                if (i) put(w, ", ");
                TypeId elem = type_member(m, type, i);
                put_type(w, elem);
                put_char(w, ' ');
                put_operand(w, elem, m->const_elems[static_cast<u32>(c.bits + i)]);
            }
            put(w, close, strlen(close));
            break;
        }
        case CK_BYTES:
            put(w, "c\"");
            put_escaped(w, reinterpret_cast<const char*>(m->data.data + c.bits), m->types[type].count);
            put_char(w, '"');
            break;
        case CK_ADDR: put_addr(w, type, m->addrs[static_cast<u32>(c.bits)]); break;
        case CK_ASM: put(w, m->asms[static_cast<u32>(c.bits)]); break;
        default: put(w, "undef"); break;
    }
}

void put_typed(Writer* w, TypeId type, Operand o) {
    put_type(w, type);
    put_char(w, ' ');
    put_operand(w, type, o);
}

// ---- initializers ---------------------------------------------------------------------------------

struct InitCursor {
    const u8* bytes;     // the variable's
    const Reloc* relocs;
    u32 reloc_count;
    u32 next;            // the first relocation not yet passed
};

bool all_zero(const u8* p, u64 n) {
    for (u64 i = 0; i < n; i++) {
        if (p[i]) return false;
    }
    return true;
}

// Whether a relocation lands in [offset, offset + size); the cursor is moved up to `offset`.
bool reloc_in(InitCursor* c, u64 offset, u64 size) {
    while (c->next < c->reloc_count && c->relocs[c->next].offset < offset) c->next++;
    return c->next < c->reloc_count && c->relocs[c->next].offset < offset + size;
}

void put_init(Writer* w, TypeId type, InitCursor* c, u64 offset) {
    Module* m = w->m;
    const Type t = type_get(m, type);
    const u8* at = c->bytes + offset;
    bool has_reloc = reloc_in(c, offset, t.size);
    switch (t.kind) {
        case TY_INT:
        case TY_PTR: {
            if (has_reloc && c->relocs[c->next].offset == offset) {
                const Reloc& reloc = c->relocs[c->next++];
                ConstAddr a = {};
                if (reloc.symbol & RELOC_RARE) {
                    a = m->rare_relocs[reloc.symbol & ~RELOC_RARE].addr;
                } else {
                    a.symbol = reloc.symbol;
                    a.addend = reloc.addend;
                }
                put_addr(w, type, a);
                return;
            }
            u64 bytes = t.kind == TY_PTR ? 8 : (t.count + 7) / 8;
            if (bytes > 8) {
                u64 words[64] = {};
                memcpy(words, at, min_of<u64>(bytes, sizeof(words)));
                put_big(w, words, static_cast<u32>((bytes + 7) / 8));
                return;
            }
            u64 v = 0;
            memcpy(&v, at, bytes);
            if (t.kind == TY_PTR) {
                if (v == 0) {
                    put(w, "null");
                } else {
                    put(w, "inttoptr (i64 ");
                    put_u64(w, v);
                    put(w, " to ptr)");
                }
            } else if (type == T_I1) {
                put_word(w, (v & 1) ? "true" : "false");
            } else {
                put_u64(w, v);
            }
            return;
        }
        case TY_FLOAT:
        case TY_DOUBLE:
        case TY_HALF: {
            u64 bits = 0;
            memcpy(&bits, at, t.size);
            put_fp(w, type, bits);
            return;
        }
        case TY_ARRAY:
        case TY_VECTOR:
        case TY_STRUCT: {
            if (!has_reloc && all_zero(at, t.size)) {
                put(w, "zeroinitializer");
                return;
            }
            if (t.kind == TY_ARRAY && t.elem == T_I8 && !has_reloc) {
                put(w, "c\"");
                put_escaped(w, reinterpret_cast<const char*>(at), t.count);
                put_char(w, '"');
                return;
            }
            const char* open = t.kind == TY_ARRAY ? "[" : t.kind == TY_VECTOR ? "<" : (t.flags & TYF_PACKED) ? "<{ " : "{ ";
            const char* close = t.kind == TY_ARRAY ? "]" : t.kind == TY_VECTOR ? ">" : (t.flags & TYF_PACKED) ? " }>" : " }";
            put(w, open, strlen(open));
            for (u64 i = 0; i < t.count; i++) {
                if (i) put(w, ", ");
                TypeId elem = type_member(m, type, i);
                put_type(w, elem);
                put_char(w, ' ');
                put_init(w, elem, c, offset + type_member_offset(m, type, i));
            }
            put(w, close, strlen(close));
            return;
        }
        default:
            put(w, "zeroinitializer");
            return;
    }
}

// ---- symbols --------------------------------------------------------------------------------------

const char* const LINKAGE_WORDS[] = {"", "private ", "internal ", "available_externally ", "linkonce ", "weak ", "common ", "appending ",
                                     "extern_weak ", "linkonce_odr ", "weak_odr "};

void put_symbol_header(Writer* w, const Symbol& s, bool declaration) {
    if (s.linkage == L_EXTERNAL) {
        if (declaration && s.kind == SYM_VARIABLE) put(w, "external ");
    } else {
        put(w, LINKAGE_WORDS[s.linkage], strlen(LINKAGE_WORDS[s.linkage]));
    }
    if (s.flags & SF_DSO_LOCAL) put(w, "dso_local ");
    if (s.visibility == V_HIDDEN) put(w, "hidden ");
    if (s.visibility == V_PROTECTED) put(w, "protected ");
    if (s.dll == DLL_IMPORT) put(w, "dllimport ");
    if (s.dll == DLL_EXPORT) put(w, "dllexport ");
}

void put_unnamed_addr(Writer* w, const Symbol& s) {
    if (s.flags & SF_UNNAMED_ADDR) put(w, "unnamed_addr ");
    if (s.flags & SF_LOCAL_UNNAMED_ADDR) put(w, "local_unnamed_addr ");
}

void put_comdat(Writer* w, u32 comdat) {
    put(w, "comdat($");
    put_name(w, strtab_get(&w->m->strings, w->m->comdats[comdat].name));
    put_char(w, ')');
}

void put_param_attrs(Writer* w, u32 attrs) {
    if (!attrs) return;
    put(w, strtab_get(&w->m->strings, w->m->param_attrs[attrs].text));
    put_char(w, ' ');
}

void put_align(Writer* w, u32 log2_plus1) {
    put(w, ", align ");
    put_u64(w, u64{1} << (log2_plus1 - 1));
}

void put_variable(Writer* w, u32 symbol) {
    Module* m = w->m;
    const Symbol s = m->symbols[symbol];
    put_symbol(w, symbol);
    put(w, " = ");
    if (s.kind == SYM_ALIAS) {
        put_symbol_header(w, s, false);
        put_unnamed_addr(w, s);
        put(w, "alias ");
        put_type(w, s.type);
        put(w, ", ptr ");
        put_operand(w, T_PTR, op_const(s.body));
        put_char(w, '\n');
        return;
    }
    const Variable v = m->variables[s.body];
    bool declaration = !(s.flags & SF_DEFINED);
    put_symbol_header(w, s, declaration);
    if (s.tls) {
        static const char* const MODELS[] = {"", "thread_local ", "thread_local(localdynamic) ", "thread_local(initialexec) ", "thread_local(localexec) "};
        put(w, MODELS[s.tls], strlen(MODELS[s.tls]));
    }
    put_unnamed_addr(w, s);
    if (s.flags & SF_EXTERNALLY_INITIALIZED) put(w, "externally_initialized ");
    put_word(w, (s.flags & SF_CONSTANT) ? "constant " : "global ");
    put_type(w, s.type);
    if (!declaration) {
        put_char(w, ' ');
        if (v.zero) {
            put_word(w, m->types[s.type].kind == TY_PTR ? "null" : "zeroinitializer");
        } else {
            InitCursor cursor = {m->data.data + v.data, m->relocs.data + v.first_reloc, v.reloc_count, 0};
            put_init(w, s.type, &cursor, 0);
        }
    }
    if (s.section) {
        put(w, ", section \"");
        Str section = strtab_get(&m->strings, s.section);
        put_escaped(w, section.data, section.len);
        put_char(w, '"');
    }
    if (s.comdat) {
        put(w, ", ");
        put_comdat(w, s.comdat);
    }
    if (s.align_log2_plus1) put_align(w, s.align_log2_plus1);
    if (s.attrs) {
        put_char(w, ' ');
        put(w, strtab_get(&m->strings, StrId{s.attrs}));
    }
    put_char(w, '\n');
}

// ---- instructions ---------------------------------------------------------------------------------

void put_fast_math(Writer* w, u16 flags) {
    flags &= 127;
    if (flags == 127) {
        put(w, "fast ");
        return;
    }
    if (flags & FM_REASSOC) put(w, "reassoc ");
    if (flags & FM_NNAN) put(w, "nnan ");
    if (flags & FM_NINF) put(w, "ninf ");
    if (flags & FM_NSZ) put(w, "nsz ");
    if (flags & FM_ARCP) put(w, "arcp ");
    if (flags & FM_CONTRACT) put(w, "contract ");
    if (flags & FM_AFN) put(w, "afn ");
}

const char* const OP_WORDS[OP_COUNT] = {
    "", "", "add", "sub", "mul", "udiv", "sdiv", "urem", "srem", "shl", "lshr", "ashr", "and", "or", "xor", "fadd", "fsub", "fmul", "fdiv", "frem",
    "fneg", "freeze", "icmp", "fcmp", "trunc", "zext", "sext", "fptrunc", "fpext", "fptoui", "fptosi", "uitofp", "sitofp", "ptrtoint", "inttoptr",
    "bitcast", "alloca", "load", "store", "getelementptr", "getelementptr", "phi", "select", "call", "invoke", "extractvalue", "insertvalue",
    "extractelement", "insertelement", "shufflevector", "atomicrmw", "cmpxchg", "fence", "va_arg", "ret", "br", "br", "switch", "indirectbr",
    "unreachable", "catchswitch", "catchret", "cleanupret", "catchpad", "cleanuppad",
};
const char* const PRED_WORDS[] = {"eq", "ne", "ugt", "uge", "ult", "ule", "sgt", "sge", "slt", "sle", "false", "oeq", "ogt", "oge", "olt", "ole",
                                  "one", "ord", "ueq", "ugt", "uge", "ult", "ule", "une", "uno", "true"};
const char* const ORDER_WORDS[] = {"", "unordered", "monotonic", "acquire", "release", "acq_rel", "seq_cst"};
const char* const RMW_WORDS[] = {"xchg", "add", "sub", "and", "nand", "or", "xor", "max", "min", "umax", "umin", "fadd", "fsub", "fmax", "fmin"};

void put_cconv(Writer* w, u32 cconv) {
    if (!cconv) return;
    put(w, "cc ");
    put_u64(w, cconv);
    put_char(w, ' ');
}

void put_gep_flags(Writer* w, u16 flags) {
    if (flags & GEP_INBOUNDS) put(w, "inbounds ");
    if (flags & GEP_NUSW) put(w, "nusw ");
    if (flags & GEP_NUW) put(w, "nuw ");
}

void put_mem_align(Writer* w, u16 flags) {
    if (flags & MEM_ALIGN) put_align(w, flags & MEM_ALIGN);
}

void put_segment(Writer* w, u16 flags) {
    if (flags & MEM_GS) put(w, "addrspace(256) ");
    if (flags & MEM_FS) put(w, "addrspace(257) ");
}

void put_pad_args(Writer* w, const u32* x) {
    put(w, " [");
    for (u32 i = 0; i < x[0]; i++) {
        if (i) put(w, ", ");
        put_typed(w, x[1 + 2 * i], x[2 + 2 * i]);
    }
    put_char(w, ']');
}

void put_inst(Writer* w, const Inst& inst, u32 value) {
    Module* m = w->m;
    const u32* extra = function_extra(m, w->fn);
    put(w, "  ");
    if (inst_result_type(m, w->fn, &inst) != T_VOID) {
        put_value(w, value);
        put(w, " = ");
    }
    switch (inst.op) {
        case OP_ADD: case OP_SUB: case OP_MUL: case OP_SHL:
            put_word(w, OP_WORDS[inst.op]);
            put_char(w, ' ');
            if (inst.flags & F_NUW) put(w, "nuw ");
            if (inst.flags & F_NSW) put(w, "nsw ");
            goto binary;
        case OP_UDIV: case OP_SDIV: case OP_LSHR: case OP_ASHR:
            put_word(w, OP_WORDS[inst.op]);
            put_char(w, ' ');
            if (inst.flags & F_EXACT) put(w, "exact ");
            goto binary;
        case OP_OR:
            put(w, "or ");
            if (inst.flags & F_DISJOINT) put(w, "disjoint ");
            goto binary;
        case OP_UREM: case OP_SREM: case OP_AND: case OP_XOR:
            put_word(w, OP_WORDS[inst.op]);
            put_char(w, ' ');
            goto binary;
        case OP_FADD: case OP_FSUB: case OP_FMUL: case OP_FDIV: case OP_FREM:
            put_word(w, OP_WORDS[inst.op]);
            put_char(w, ' ');
            put_fast_math(w, inst.flags);
        binary:
            put_typed(w, inst.type, inst.a);
            put(w, ", ");
            put_operand(w, inst.type, inst.b);
            break;
        case OP_FNEG:
            put(w, "fneg ");
            put_fast_math(w, inst.flags);
            put_typed(w, inst.type, inst.a);
            break;
        case OP_FREEZE:
            put(w, "freeze ");
            put_typed(w, inst.type, inst.a);
            break;
        case OP_ICMP:
        case OP_FCMP:
            put_word(w, OP_WORDS[inst.op]);
            put_char(w, ' ');
            if (inst.op == OP_FCMP) put_fast_math(w, inst.flags);
            if (inst.op == OP_ICMP && (inst.flags & F_SAMESIGN)) put(w, "samesign ");
            put_word(w, PRED_WORDS[inst.sub]);
            put_char(w, ' ');
            put_typed(w, inst.type, inst.a);
            put(w, ", ");
            put_operand(w, inst.type, inst.b);
            break;
        case OP_TRUNC: case OP_ZEXT: case OP_SEXT: case OP_FPTRUNC: case OP_FPEXT: case OP_FPTOUI: case OP_FPTOSI: case OP_UITOFP:
        case OP_SITOFP: case OP_PTRTOINT: case OP_INTTOPTR: case OP_BITCAST:
            put_word(w, OP_WORDS[inst.op]);
            put_char(w, ' ');
            if (inst.op == OP_TRUNC) {
                if (inst.flags & F_NUW) put(w, "nuw ");
                if (inst.flags & F_NSW) put(w, "nsw ");
            } else if (inst.op == OP_ZEXT || inst.op == OP_UITOFP) {
                if (inst.flags & F_NNEG) put(w, "nneg ");
            } else if (inst.op == OP_FPTRUNC || inst.op == OP_FPEXT) {
                put_fast_math(w, inst.flags);
            }
            put_typed(w, inst.b, inst.a);
            put(w, " to ");
            put_type(w, inst.type);
            break;
        case OP_ALLOCA:
            put(w, "alloca ");
            if (inst.flags & MEM_INALLOCA) put(w, "inalloca ");
            put_type(w, inst.type);
            if (inst.b) {
                put(w, ", ");
                put_typed(w, inst.b, inst.a);
            }
            put_mem_align(w, inst.flags);
            break;
        case OP_LOAD: {
            u32 order = (inst.flags & MEM_ORDER) >> MEM_ORDER_SHIFT;
            put(w, "load ");
            if (order) put(w, "atomic ");
            if (inst.flags & MEM_VOLATILE) put(w, "volatile ");
            put_type(w, inst.type);
            put(w, ", ptr ");
            put_segment(w, inst.flags);
            put_operand(w, T_PTR, inst.a);
            if (order) {
                put_char(w, ' ');
                put_word(w, ORDER_WORDS[order]);
            }
            put_mem_align(w, inst.flags);
            break;
        }
        case OP_STORE: {
            u32 order = (inst.flags & MEM_ORDER) >> MEM_ORDER_SHIFT;
            put(w, "store ");
            if (order) put(w, "atomic ");
            if (inst.flags & MEM_VOLATILE) put(w, "volatile ");
            put_typed(w, inst.type, inst.a);
            put(w, ", ptr ");
            put_segment(w, inst.flags);
            put_operand(w, T_PTR, inst.b);
            if (order) {
                put_char(w, ' ');
                put_word(w, ORDER_WORDS[order]);
            }
            put_mem_align(w, inst.flags);
            break;
        }
        case OP_PTRADD:
            put(w, "getelementptr ");
            put_gep_flags(w, inst.flags);
            put(w, "i8, ptr ");
            put_operand(w, T_PTR, inst.a);
            put(w, ", ");
            put_typed(w, inst.type, inst.b);
            break;
        case OP_GEP: {
            const u32* x = extra + inst.a;
            put(w, "getelementptr ");
            put_gep_flags(w, inst.flags);
            put_type(w, inst.type);
            put(w, ", ptr ");
            put_operand(w, T_PTR, x[0]);
            for (u32 i = 0; i < inst.b; i++) {
                put(w, ", ");
                put_typed(w, x[1 + 2 * i], x[2 + 2 * i]);
            }
            break;
        }
        case OP_PHI: {
            const u32* x = extra + inst.a;
            put(w, "phi ");
            put_fast_math(w, inst.flags);
            put_type(w, inst.type);
            for (u32 i = 0; i < inst.b; i++) {
                put_word(w, i ? ", [ " : " [ ");
                put_operand(w, inst.type, x[2 * i]);
                put(w, ", ");
                put_block(w, x[2 * i + 1]);
                put(w, " ]");
            }
            break;
        }
        case OP_SELECT: {
            const u32* x = extra + inst.b;
            put(w, "select ");
            put_fast_math(w, inst.flags);
            put_typed(w, x[2], inst.a);
            put(w, ", ");
            put_typed(w, inst.type, x[0]);
            put(w, ", ");
            put_typed(w, inst.type, x[1]);
            break;
        }
        case OP_CALL:
        case OP_INVOKE: {
            CallWords call;  // plain-data-ok: memcpy fills it
            memcpy(&call, extra + inst.a, sizeof(call));
            const u32* args = extra + inst.a + CALL_WORDS;
            if (inst.sub == TAIL_TAIL || inst.sub == TAIL_LAST) put(w, "tail ");
            if (inst.sub == TAIL_MUSTTAIL) put(w, "musttail ");
            if (inst.sub == TAIL_NOTAIL) put(w, "notail ");
            put_word(w, OP_WORDS[inst.op]);
            put_char(w, ' ');
            put_fast_math(w, inst.flags);
            put_cconv(w, call.cconv);
            put_param_attrs(w, call.ret_attrs);
            put_type(w, call.fn_type ? call.fn_type : inst.type);
            put_char(w, ' ');
            put_operand(w, T_PTR, call.callee);
            put_char(w, '(');
            for (u32 i = 0; i < call.arg_count; i++) {
                CallArg arg;  // plain-data-ok: memcpy fills it
                memcpy(&arg, args + i * CALL_ARG_WORDS, sizeof(arg));
                if (i) put(w, ", ");
                put_type(w, arg.type);
                put_char(w, ' ');
                put_param_attrs(w, arg.attrs);
                put_operand(w, arg.type, arg.value);
            }
            if (inst.flags & CALL_FORWARDS_VARARGS) put_word(w, call.arg_count ? ", ..." : "...");
            put_char(w, ')');
            if (call.fn_attrs) {
                put_char(w, ' ');
                put(w, strtab_get(&m->strings, m->fn_attrs[call.fn_attrs].text));
            }
            if (call.funclet) {
                put(w, " [ \"funclet\"(token ");
                put_operand(w, T_TOKEN, call.funclet);
                put(w, ") ]");
            }
            if (inst.op == OP_INVOKE) {
                put(w, "\n          to label ");
                put_block(w, call.normal);
                put(w, " unwind label ");
                put_block(w, call.unwind);
            }
            break;
        }
        case OP_EXTRACTVALUE: {
            const u32* x = extra + inst.b;
            put(w, "extractvalue ");
            put_typed(w, x[0], inst.a);
            for (u32 i = 0; i < x[1]; i++) {
                put(w, ", ");
                put_u64(w, x[2 + i]);
            }
            break;
        }
        case OP_INSERTVALUE: {
            const u32* x = extra + inst.a;
            put(w, "insertvalue ");
            put_typed(w, inst.type, x[0]);
            put(w, ", ");
            put_typed(w, x[2], x[1]);
            for (u32 i = 0; i < x[3]; i++) {
                put(w, ", ");
                put_u64(w, x[4 + i]);
            }
            break;
        }
        case OP_EXTRACTELEMENT: {
            const u32* x = extra + inst.b;
            put(w, "extractelement ");
            put_typed(w, x[0], inst.a);
            put(w, ", ");
            put_typed(w, x[2], x[1]);
            break;
        }
        case OP_INSERTELEMENT: {
            const u32* x = extra + inst.a;
            put(w, "insertelement ");
            put_typed(w, inst.type, x[0]);
            put(w, ", ");
            put_typed(w, static_cast<TypeId>(m->types[inst.type].elem), x[1]);
            put(w, ", ");
            put_typed(w, x[3], x[2]);
            break;
        }
        case OP_SHUFFLEVECTOR: {
            const u32* x = extra + inst.a;
            u64 count = m->types[inst.type].count;
            put(w, "shufflevector ");
            put_typed(w, x[2], x[0]);
            put(w, ", ");
            put_typed(w, x[2], x[1]);
            put(w, ", <");
            put_u64(w, count);
            put(w, " x i32> <");
            for (u64 i = 0; i < count; i++) {
                if (i) put(w, ", ");
                put(w, "i32 ");
                if (x[3 + i] == 0xFFFFFFFF) {
                    put(w, "poison");
                } else {
                    put_u64(w, x[3 + i]);
                }
            }
            put_char(w, '>');
            break;
        }
        case OP_ATOMICRMW:
            put(w, "atomicrmw ");
            if (inst.flags & MEM_VOLATILE) put(w, "volatile ");
            put_word(w, RMW_WORDS[inst.sub]);
            put(w, " ptr ");
            put_segment(w, inst.flags);
            put_operand(w, T_PTR, inst.a);
            put(w, ", ");
            put_typed(w, inst.type, inst.b);
            put_char(w, ' ');
            put_word(w, ORDER_WORDS[(inst.flags & MEM_ORDER) >> MEM_ORDER_SHIFT]);
            put_mem_align(w, inst.flags);
            break;
        case OP_CMPXCHG: {
            const u32* x = extra + inst.a;
            put(w, "cmpxchg ");
            if (inst.flags & MEM_WEAK) put(w, "weak ");
            if (inst.flags & MEM_VOLATILE) put(w, "volatile ");
            put(w, "ptr ");
            put_segment(w, inst.flags);
            put_operand(w, T_PTR, x[0]);
            put(w, ", ");
            put_typed(w, inst.type, x[1]);
            put(w, ", ");
            put_typed(w, inst.type, x[2]);
            put_char(w, ' ');
            put_word(w, ORDER_WORDS[(inst.flags & MEM_ORDER) >> MEM_ORDER_SHIFT]);
            put_char(w, ' ');
            put_word(w, ORDER_WORDS[(inst.flags & MEM_FAIL) >> MEM_FAIL_SHIFT]);
            put_mem_align(w, inst.flags);
            break;
        }
        case OP_FENCE:
            put(w, "fence ");
            if (inst.flags & MEM_THREAD) put(w, "syncscope(\"singlethread\") ");
            put_word(w, ORDER_WORDS[(inst.flags & MEM_ORDER) >> MEM_ORDER_SHIFT]);
            break;
        case OP_VA_ARG:
            put(w, "va_arg ptr ");
            put_operand(w, T_PTR, inst.a);
            put(w, ", ");
            put_type(w, inst.type);
            break;
        case OP_RET:
            put(w, "ret ");
            if (inst.type == T_VOID) {
                put(w, "void");
            } else {
                put_typed(w, inst.type, inst.a);
            }
            break;
        case OP_BR:
            put(w, "br label ");
            put_block(w, inst.a);
            break;
        case OP_CONDBR:
            put(w, "br i1 ");
            put_operand(w, T_I1, inst.a);
            put(w, ", label ");
            put_block(w, inst.b);
            put(w, ", label ");
            put_block(w, inst.type);
            if (inst.flags & BR_SELDOM_YES) put(w, ", !prof !{!\"branch_weights\", i32 1, i32 2000}");
            else if (inst.flags & BR_SELDOM_NO) put(w, ", !prof !{!\"branch_weights\", i32 2000, i32 1}");
            break;
        case OP_SWITCH: {
            const u32* x = extra + inst.b;
            put(w, "switch ");
            put_typed(w, inst.type, inst.a);
            put(w, ", label ");
            put_block(w, x[0]);
            put(w, " [\n");
            for (u32 i = 0; i < x[1]; i++) {
                put(w, "    ");
                put_typed(w, inst.type, x[2 + 2 * i]);
                put(w, ", label ");
                put_block(w, x[3 + 2 * i]);
                put_char(w, '\n');
            }
            put(w, "  ]");
            break;
        }
        case OP_INDIRECTBR: {
            const u32* x = extra + inst.b;
            put(w, "indirectbr ptr ");
            put_operand(w, T_PTR, inst.a);
            put(w, ", [");
            for (u32 i = 0; i < x[0]; i++) {
                put_word(w, i ? ", label " : "label ");
                put_block(w, x[1 + i]);
            }
            put_char(w, ']');
            break;
        }
        case OP_UNREACHABLE:
            put(w, "unreachable");
            break;
        case OP_CATCHSWITCH: {
            const u32* x = extra + inst.a;
            put(w, "catchswitch within ");
            put_operand(w, T_TOKEN, x[0]);
            put(w, " [");
            for (u32 i = 0; i < x[2]; i++) {
                put_word(w, i ? ", label " : "label ");
                put_block(w, x[3 + i]);
            }
            put(w, "] unwind ");
            if (x[1] == NO_BLOCK) {
                put(w, "to caller");
            } else {
                put(w, "label ");
                put_block(w, x[1]);
            }
            break;
        }
        case OP_CATCHPAD:
        case OP_CLEANUPPAD:
            put_word(w, OP_WORDS[inst.op]);
            put(w, " within ");
            put_operand(w, T_TOKEN, inst.a);
            put_pad_args(w, extra + inst.b);
            break;
        case OP_CATCHRET:
            put(w, "catchret from ");
            put_operand(w, T_TOKEN, inst.a);
            put(w, " to label ");
            put_block(w, inst.b);
            break;
        case OP_CLEANUPRET:
            put(w, "cleanupret from ");
            put_operand(w, T_TOKEN, inst.a);
            if (inst.b == NO_BLOCK) {
                put(w, " unwind to caller");
            } else {
                put(w, " unwind label ");
                put_block(w, inst.b);
            }
            break;
        default:
            put(w, "; an instruction the printer does not know");
            break;
    }
    put_char(w, '\n');
}

void put_function(Writer* w, u32 symbol) {
    Module* m = w->m;
    const Symbol s = m->symbols[symbol];
    const Type type = m->types[s.type];
    bool defined = (s.flags & SF_DEFINED) != 0;
    const Function* f = defined ? &m->functions[s.body] : nullptr;
    w->fn = f;
    put_word(w, defined ? "define " : "declare ");
    put_symbol_header(w, s, !defined);
    if (f) {
        put_cconv(w, f->cconv);
        put_param_attrs(w, f->ret_attrs);
    } else if (s.flags & SF_VECTORCALL) {
        put_cconv(w, 80);
    }
    put_type(w, m->type_members[type.elem]);
    put_char(w, ' ');
    put_symbol(w, symbol);
    put_char(w, '(');
    for (u64 i = 1; i < type.count; i++) {
        if (i > 1) put(w, ", ");
        put_type(w, m->type_members[static_cast<u32>(type.elem + i)]);
        if (f) {
            put_char(w, ' ');
            put_param_attrs(w, m->insts[f->first_inst + static_cast<u32>(i - 1)].a);
            put_value(w, static_cast<u32>(i));
        }
    }
    if (type.flags & TYF_VARARG) put_word(w, type.count > 1 ? ", ..." : "...");
    put(w, ") ");
    put_unnamed_addr(w, s);
    if (s.attrs) {
        put(w, strtab_get(&m->strings, m->fn_attrs[s.attrs].text));
        put_char(w, ' ');
    }
    if (s.section) {
        put(w, "section \"");
        Str section = strtab_get(&m->strings, s.section);
        put_escaped(w, section.data, section.len);
        put(w, "\" ");
    }
    if (s.comdat) {
        put_comdat(w, s.comdat);
        put_char(w, ' ');
    }
    if (s.align_log2_plus1) {
        put(w, "align ");
        put_u64(w, u64{1} << (s.align_log2_plus1 - 1));
        put_char(w, ' ');
    }
    if (!f) {
        put_char(w, '\n');
        return;
    }
    if (f->personality) {
        put(w, "personality ptr ");
        put_operand(w, T_PTR, f->personality);
        put_char(w, ' ');
    }
    put(w, "{\n");
    Slice<Block> blocks = function_blocks(m, f);
    const Inst* insts = m->insts.data + f->first_inst;
    for (u32 b = 0; b < blocks.count; b++) {
        put_char(w, 'b');
        put_u64(w, b);
        put(w, ":\n");
        for (u32 i = blocks[b].first_inst; i < blocks[b].first_inst + blocks[b].inst_count; i++) put_inst(w, insts[i], i + 1);
    }
    put(w, "}\n\n");
}

}  // namespace

Str ir_print(Module* m, Arena* out) {
    Writer writer = {m, out, nullptr};
    Writer* w = &writer;
    const char* start = reinterpret_cast<const char*>(out->base + out->pos);
    if (m->source_filename.data) {
        put(w, "source_filename = \"");
        put(w, m->source_filename);
        put(w, "\"\n");
    }
    if (m->datalayout.data) {
        put(w, "target datalayout = \"");
        put(w, m->datalayout);
        put(w, "\"\n");
    }
    if (m->triple.data) {
        put(w, "target triple = \"");
        put(w, m->triple);
        put(w, "\"\n");
    }
    put_char(w, '\n');
    for (u32 i = T_FIXED_COUNT; i < m->types.count; i++) {
        const Type t = m->types[i];
        if (!(t.flags & TYF_NAMED)) continue;
        put_char(w, '%');
        put_name(w, strtab_get(&m->strings, m->type_names[i]));
        put(w, " = type ");
        if (t.flags & TYF_OPAQUE) {
            put(w, "opaque\n");
            continue;
        }
        put_word(w, (t.flags & TYF_PACKED) ? "<{" : "{");
        for (u64 k = 0; k < t.count; k++) {
            put_word(w, k ? ", " : " ");
            put_type(w, m->type_members[static_cast<u32>(t.elem + k)]);
        }
        put_word(w, (t.flags & TYF_PACKED) ? " }>\n" : " }\n");
    }
    static const char* const COMDAT_WORDS[] = {"any", "exactmatch", "largest", "nodeduplicate", "samesize"};
    for (u32 i = 1; i < m->comdats.count; i++) {
        put_char(w, '$');
        put_name(w, strtab_get(&m->strings, m->comdats[i].name));
        put(w, " = comdat ");
        put_word(w, COMDAT_WORDS[m->comdats[i].kind]);
        put_char(w, '\n');
    }
    for (u32 i = 0; i < m->passthrough.count; i++) {
        if (m->passthrough[i].len >= 6 && memcmp(m->passthrough[i].data, "module", 6) == 0) {
            put(w, m->passthrough[i]);
            put_char(w, '\n');
        }
    }
    put_char(w, '\n');
    // Variables and defined functions in the order of their tables, which is the order they were
    // read in. Aliases and declared functions have no table: by name, so that the text does not
    // depend on which use of a symbol came first.
    for (u32 i = 1; i < m->variables.count; i++) put_variable(w, m->variables[i].symbol);
    Scratch scratch = scratch_begin(out);
    u32* by_name = push_array<u32>(scratch.arena, m->symbols.count);
    u32 alias_count = 0;
    for (u32 i = 1; i < m->symbols.count; i++) {
        if (m->symbols[i].kind == SYM_ALIAS) by_name[alias_count++] = i;
    }
    u32 declared_count = 0;
    u32* declared = by_name + alias_count;
    for (u32 i = 1; i < m->symbols.count; i++) {
        const Symbol& s = m->symbols[i];
        if (s.kind == SYM_FUNCTION && s.type && !(s.flags & SF_DEFINED)) declared[declared_count++] = i;
    }
    auto name_before = [m](u32 a, u32 b) {
        Str x = symbol_name(m, a);
        Str y = symbol_name(m, b);
        int order = memcmp(x.data, y.data, min_of(x.len, y.len));
        return order ? order < 0 : x.len != y.len ? x.len < y.len : a < b;
    };
    std::sort(by_name, by_name + alias_count, name_before);
    std::sort(declared, declared + declared_count, name_before);
    for (u32 i = 0; i < alias_count; i++) put_variable(w, by_name[i]);
    put_char(w, '\n');
    for (u32 i = 1; i < m->functions.count; i++) put_function(w, m->functions[i].symbol);
    for (u32 i = 0; i < declared_count; i++) put_function(w, declared[i]);
    scratch_end(scratch);
    put_char(w, '\n');
    for (u32 i = 0; i < m->attr_groups.count; i++) {
        if (!m->attr_groups[i].data) continue;
        put(w, "attributes #");
        put_u64(w, i);
        put(w, " = {");
        put(w, m->attr_groups[i]);
        put(w, "}\n");
    }
    for (u32 i = 0; i < m->passthrough.count; i++) {
        if (m->passthrough[i].len >= 6 && memcmp(m->passthrough[i].data, "module", 6) == 0) continue;
        put(w, m->passthrough[i]);
        put_char(w, '\n');
    }
    return Str{start, static_cast<u64>(reinterpret_cast<const char*>(out->base + out->pos) - start)};
}

}  // namespace uc::be
