#include "backend/codeview_types.h"

#include "backend/blake3.h"
#include "backend/codeview.h"
#include "backend/metadata.h"
#include "base/hash.h"
#include "base/thread_arenas.h"

#include <cstdlib>
#include <cstring>

namespace uc::be {

enum NodeKind : u8 {
    N_UNREAD = 0, N_OTHER, N_BASIC, N_UNSPECIFIED, N_POINTER, N_REFERENCE, N_RVALUE_REFERENCE, N_MEMBER_POINTER, N_CONST, N_VOLATILE, N_RESTRICT,
    N_TYPEDEF, N_MEMBER, N_INHERITANCE, N_ENUM, N_CLASS, N_STRUCT, N_UNION, N_ARRAY, N_FUNCTION_TYPE, N_SUBPROGRAM, N_NAMESPACE, N_FILE,
};

enum : u32 {
    NF_ACCESS = 3,  // 1 private, 2 protected, 3 public: as a record has it
    NF_DECLARATION = 1 << 2, NF_ARTIFICIAL = 1 << 3, NF_OBJECT_POINTER = 1 << 4, NF_STATIC = 1 << 5, NF_LVALUE = 1 << 6, NF_RVALUE = 1 << 7,
    NF_VIRTUAL = 1 << 8, NF_INTRODUCED = 1 << 9, NF_BIT_FIELD = 1 << 10, NF_NON_TRIVIAL = 1 << 11, NF_SINGLE = 1 << 12, NF_MULTIPLE = 1 << 13,
    NF_VIRTUAL_BASES = 1 << 14, NF_INDIRECT_BASE = 1 << 15, NF_PURE = 1 << 16,
    NF_CONSTANT = 1 << 17,  // extraData is a number
};

struct TypeNode {
    u8 kind;          // NodeKind
    bool complete_begun;
    bool has_type;
    u8 pad;
    u32 flags;        // NF_*
    u32 type;         // its number, when has_type
    u32 complete;     // of a class: the number of the whole record; 0 while that is being made
    u32 scope, file, line;
    u32 base;         // baseType; a function's type
    u32 extra;        // extraData when it is a node; a method's declaration
    u32 virtual_index;
    i32 this_adjustment;
    u64 size, offset;  // in bits
    u64 value;        // extraData when it is a number, sign-extended; a floating one's bits
    Str name;
    Str identifier;
    Str elements;     // the nodes in it, as text: elements, or a function type's types
    Str encoding;     // of a basic type; a function type's convention
};
UC_ASSERT_PLAIN_DATA(TypeNode);

namespace {

constexpr u32 FIRST_RECORD = 0x1000;
constexpr u32 MAX_RECORD = 0xFF00;  // bytes, with its length
constexpr u32 LINK_SIZE = 8, PREFIX_SIZE = 4;

enum : u16 {
    LF_VTSHAPE = 0x000A, LF_MODIFIER = 0x1001, LF_POINTER = 0x1002, LF_PROCEDURE = 0x1008, LF_MFUNCTION = 0x1009, LF_ARGLIST = 0x1201,
    LF_FIELDLIST = 0x1203, LF_BITFIELD = 0x1205, LF_METHODLIST = 0x1206, LF_BCLASS = 0x1400, LF_VBCLASS = 0x1401, LF_IVBCLASS = 0x1402, LF_INDEX = 0x1404,
    LF_VFUNCTAB = 0x1409, LF_ENUMERATE = 0x1502, LF_ARRAY = 0x1503, LF_CLASS = 0x1504, LF_STRUCTURE = 0x1505, LF_UNION = 0x1506, LF_ENUM = 0x1507,
    LF_MEMBER = 0x150D, LF_STMEMBER = 0x150E, LF_METHOD = 0x150F, LF_NESTTYPE = 0x1510, LF_ONEMETHOD = 0x1511, LF_FUNC_ID = 0x1601, LF_MFUNC_ID = 0x1602,
    LF_BUILDINFO = 0x1603, LF_STRING_ID = 0x1605, LF_UDT_SRC_LINE = 0x1606,
};
// Types without a record: a kind, and in bits 8 to 11 whether it is a pointer to that kind.
enum : u32 {
    T_NOTHING = 0, SIMPLE_VOID = 0x03, SIMPLE_HRESULT = 0x08, SIMPLE_CHAR = 0x70, SIMPLE_WCHAR = 0x71, SIMPLE_SCHAR = 0x10, SIMPLE_UCHAR = 0x20,
    SIMPLE_SHORT = 0x11, SIMPLE_USHORT = 0x21, SIMPLE_LONG = 0x12, SIMPLE_ULONG = 0x22, SIMPLE_INT = 0x74, SIMPLE_UINT = 0x75, SIMPLE_UINT64 = 0x23,
    SIMPLE_NULLPTR = 0x103, SIMPLE_POINTER64 = 0x600, SIMPLE_MODE = 0xF00,
};
enum : u16 { CO_CONSTRUCTOR = 0x02, CO_NESTED = 0x08, CO_CONTAINS_NESTED = 0x10, CO_DECLARATION = 0x80, CO_SCOPED = 0x100, CO_UNIQUE_NAME = 0x200, CO_SEALED = 0x400 };
enum : u32 { PO_VOLATILE = 0x200, PO_CONST = 0x400, PO_RESTRICT = 0x1000, PO_LVALUE_THIS = 0x100000, PO_RVALUE_THIS = 0x200000 };
enum : u32 { POINTER_NEAR64 = 0x0C, MODE_POINTER = 0, MODE_REFERENCE = 1, MODE_DATA_MEMBER = 2, MODE_FUNCTION_MEMBER = 3, MODE_RVALUE_REFERENCE = 4 };
enum : u8 { FO_RETURNS_CLASS = 1, FO_CONSTRUCTOR = 2 };

u32 type_of(TypeTable* t, u32 node, u32 with = 0);

bool is(Str text, const char* word) { return str_eq(text, Str{word, strlen(word)}); }

// ---- metadata -------------------------------------------------------------------------------------

u8 kind_of(Str kind, Str tag) {
    struct Tag {
        const char* name;
        u8 kind;
    };
    static constexpr Tag tags[] = {
        {"DW_TAG_unspecified_type", N_UNSPECIFIED}, {"DW_TAG_pointer_type", N_POINTER}, {"DW_TAG_reference_type", N_REFERENCE},
        {"DW_TAG_rvalue_reference_type", N_RVALUE_REFERENCE}, {"DW_TAG_ptr_to_member_type", N_MEMBER_POINTER}, {"DW_TAG_const_type", N_CONST},
        {"DW_TAG_volatile_type", N_VOLATILE}, {"DW_TAG_restrict_type", N_RESTRICT}, {"DW_TAG_typedef", N_TYPEDEF}, {"DW_TAG_member", N_MEMBER},
        {"DW_TAG_inheritance", N_INHERITANCE}, {"DW_TAG_enumeration_type", N_ENUM}, {"DW_TAG_class_type", N_CLASS},
        {"DW_TAG_structure_type", N_STRUCT}, {"DW_TAG_union_type", N_UNION}, {"DW_TAG_array_type", N_ARRAY},
    };
    static constexpr Tag kinds[] = {{"DIBasicType", N_BASIC}, {"DISubroutineType", N_FUNCTION_TYPE}, {"DISubprogram", N_SUBPROGRAM}, {"DINamespace", N_NAMESPACE}, {"DIFile", N_FILE}};
    if (tag.len) {
        for (const Tag& known : tags) {
            if (is(tag, known.name)) return known.kind;
        }
        return N_OTHER;
    }
    for (const Tag& known : kinds) {
        if (is(kind, known.name)) return known.kind;
    }
    return N_OTHER;
}

u32 flags_of(Str text) {
    struct Flag {
        const char* name;
        u32 bits;
    };
    static constexpr Flag known[] = {
        {"Public", 3}, {"Private", 1}, {"Protected", 2}, {"FwdDecl", NF_DECLARATION}, {"Artificial", NF_ARTIFICIAL}, {"ObjectPointer", NF_OBJECT_POINTER},
        {"StaticMember", NF_STATIC}, {"LValueReference", NF_LVALUE}, {"RValueReference", NF_RVALUE}, {"Virtual", NF_VIRTUAL},
        {"IntroducedVirtual", NF_INTRODUCED}, {"BitField", NF_BIT_FIELD}, {"NonTrivial", NF_NON_TRIVIAL}, {"SingleInheritance", NF_SINGLE},
        {"MultipleInheritance", NF_MULTIPLE}, {"VirtualInheritance", NF_VIRTUAL_BASES}, {"IndirectVirtualBase", NF_VIRTUAL | NF_INDIRECT_BASE},
        {"PureVirtual", NF_PURE},
    };
    u32 flags = 0;
    for (u64 i = 0; i < text.len;) {
        u64 end = i;
        while (end < text.len && text.data[end] != ' ' && text.data[end] != '|') end++;
        // DIFlagPublic, and of a function also DISPFlagVirtual.
        u64 prefix = end - i > 8 && memcmp(text.data + i, "DISPFlag", 8) == 0 ? 8 : 6;
        if (end - i > prefix) {
            Str word = {text.data + i + prefix, end - i - prefix};
            for (const Flag& flag : known) {
                if (is(word, flag.name)) flags |= flag.bits;
            }
        }
        i = end + 1;
    }
    return flags;
}

u64 number_of(Str text) {
    bool negative = text.len && text.data[0] == '-';
    u64 n = 0;
    for (u64 i = negative; i < text.len && text.data[i] >= '0' && text.data[i] <= '9'; i++) n = n * 10 + static_cast<u64>(text.data[i] - '0');
    return negative ? 0 - n : n;
}

// A number as the module writes it, "i64 128", "i1 true", "double 0x3FF0000000000000" (a float's as the double it is).
bool read_constant(Str text, u64* value) {
    u64 space = 0;
    while (space < text.len && text.data[space] != ' ') space++;
    if (space == text.len) return false;
    const Str type = Str{text.data, space}, number = Str{text.data + space + 1, text.len - space - 1};
    if (is(type, "float") || is(type, "double")) {
        double d = 0;
        if (number.len > 2 && number.data[1] == 'x') {
            u64 bits = 0;
            for (u64 i = 2; i < number.len; i++) {
                const char c = number.data[i];
                bits = bits << 4 | static_cast<u64>(c <= '9' ? c - '0' : (c | 0x20) - 'a' + 10);
            }
            memcpy(&d, &bits, 8);
        } else {
            d = strtod(number.data, nullptr);  // (a space or the end of the line is after it)
        }
        if (is(type, "double")) {
            memcpy(value, &d, 8);
            return true;
        }
        const float f = static_cast<float>(d);
        u32 bits = 0;
        memcpy(&bits, &f, 4);
        *value = bits;
        return true;
    }
    if (type.data[0] != 'i') return false;
    *value = is(number, "true") ? 1 : number_of(number);
    return true;
}

TypeNode* node_at(TypeTable* t, u32 node) {
    if (node > t->m->metadata.count) node = 0;
    TypeNode* n = &t->nodes[node];
    if (n->kind != N_UNREAD) return n;
    Str line = md_line(t->m, node), tag = {};
    MdField field = {};
    for (u64 at = 0; md_next(line, &at, &field);) {
        Str name = field.name, value = field.value;
        switch (name.data[0]) {
            case 'b': if (is(name, "baseType")) n->base = md_ref(value); break;
            case 'c': if (is(name, "cc")) n->encoding = value; break;
            case 'd': if (is(name, "declaration")) n->extra = md_ref(value); break;
            case 'e':
                if (is(name, "elements")) {
                    n->elements = md_list(t->m, value);
                } else if (is(name, "encoding")) {
                    n->encoding = value;
                } else if (is(name, "extraData")) {
                    n->extra = md_ref(value);
                    if (!n->extra && read_constant(value, &n->value)) n->flags |= NF_CONSTANT;
                }
                break;
            case 'f':
                if (is(name, "file")) n->file = md_ref(value);
                else if (is(name, "flags")) n->flags |= flags_of(value);
                break;
            case 'i': if (is(name, "identifier")) n->identifier = md_string(t->arena, value); break;
            case 'l': if (is(name, "line")) n->line = md_u32(value); break;
            case 'n': if (is(name, "name")) n->name = md_string(t->arena, value); break;
            case 'o': if (is(name, "offset")) n->offset = number_of(value); break;
            case 's':
                if (is(name, "scope")) n->scope = md_ref(value);
                else if (is(name, "size")) n->size = number_of(value);
                else if (is(name, "spFlags")) n->flags |= flags_of(value);
                break;
            case 't':
                if (is(name, "tag")) tag = value;
                else if (is(name, "type")) n->base = md_ref(value);
                else if (is(name, "types")) n->elements = md_list(t->m, value);
                else if (is(name, "thisAdjustment")) n->this_adjustment = static_cast<i32>(number_of(value));
                break;
            case 'v': if (is(name, "virtualIndex")) n->virtual_index = md_u32(value); break;
            default: break;
        }
    }
    n->kind = kind_of(md_kind(line), tag);
    return n;
}

bool is_class(const TypeNode* n) { return n->kind == N_CLASS || n->kind == N_STRUCT || n->kind == N_UNION; }
bool is_composite(const TypeNode* n) { return is_class(n) || n->kind == N_ENUM || n->kind == N_ARRAY; }
bool is_vtable_shape(const TypeNode* n) { return n->kind == N_POINTER && is(n->name, "__vtbl_ptr_type"); }

// ---- records --------------------------------------------------------------------------------------

// Bytes of a record, or of a list of members, and where in it other records are named.
struct Bytes {
    Array<u8>* bytes;
    Array<u32>* references;
};

void put(Bytes b, const void* data, u32 size) { b.bytes->append(static_cast<const u8*>(data), size); }
void put8(Bytes b, u8 v) { b.bytes->push(v); }
void put16(Bytes b, u32 v) { put(b, &v, 2); }
void put32(Bytes b, u32 v) { put(b, &v, 4); }
void put_type(Bytes b, u32 type) {
    b.references->push(b.bytes->count);
    put32(b, type);
}
// A number: small ones in two bytes, others after two bytes that say how many it has.
void put_number(Bytes b, u64 v) {
    if (v < 0x8000) {
        put16(b, static_cast<u32>(v));
    } else if (v <= 0xFFFF) {
        put16(b, 0x8002);
        put16(b, static_cast<u32>(v));
    } else if (v <= 0xFFFFFFFF) {
        put16(b, 0x8004);
        put32(b, static_cast<u32>(v));
    } else {
        put16(b, 0x800A);
        put(b, &v, 8);
    }
}
// A name, cut to `room` bytes with its zero.
void put_text(Bytes b, Str text, u64 room) {
    put(b, text.data, static_cast<u32>(min_of(text.len, room - 1)));
    put8(b, 0);
}
// Filled to four bytes, each of which says how many are left.
void put_padding(Bytes b) {
    for (u32 left = (0 - b.bytes->count) & 3; left > 0; left--) put8(b, static_cast<u8>(0xF0 + left));
}

Bytes begin(TypeTable* t, u16 kind) {
    t->record.clear();
    t->references.clear();
    Bytes b = {&t->record, &t->references};
    put16(b, 0);
    put16(b, kind);
    return b;
}
u64 room_in(Bytes b) { return MAX_RECORD - b.bytes->count; }

// Adds a record, unless the table has it. `references`: where in it are the numbers of others.
u32 add_record(TypeTable* t, u8* bytes, u32 size, const u32* references, u32 reference_count) {
    u16 length = static_cast<u16>(size - 2);
    memcpy(bytes, &length, 2);
    u64 hash = hash_bytes(bytes, size);
    u32 found = t->index.find(hash, [&](u32 i) {
        const u8* other = t->bytes.data + t->starts.data[i];
        return memcmp(other, bytes, 2) == 0 && memcmp(other, bytes, size) == 0;
    });
    if (found != HashIndex::kNone) return found + FIRST_RECORD;
    if (t->want_hashes) {
        // The record with every number replaced by the hash of what it names, so equal in every object.
        t->hash_input.clear();
        u32 from = 0;
        for (u32 i = 0; i < reference_count; i++) {
            u32 at = references[i], type = 0;
            memcpy(&type, bytes + at, 4);
            t->hash_input.append(bytes + from, at - from);
            if (type < FIRST_RECORD) t->hash_input.append(bytes + at, 4);
            else t->hash_input.append(reinterpret_cast<const u8*>(&t->hashes.data[type - FIRST_RECORD]), 8);
            from = at + 4;
        }
        t->hash_input.append(bytes + from, size - from);
        t->hashes.push(blake3_64(t->hash_input.data, t->hash_input.count));
    }
    u32 made = t->starts.push(t->bytes.count);
    t->bytes.append(bytes, size);
    t->index.add(hash, made);
    return made + FIRST_RECORD;
}

u32 finish(TypeTable* t) {
    put_padding(Bytes{&t->record, &t->references});
    return add_record(t, t->record.data, t->record.count, t->references.data, t->references.count);
}

u32 string_id(TypeTable* t, Str text) {
    Bytes b = begin(t, LF_STRING_ID);
    put_type(b, T_NOTHING);
    put_text(b, text, room_in(b));
    return finish(t);
}

// A class's name and, when it has one, the name that no other class has. Names too long for a record are
// replaced by a hash. (LLVM's is MD5: such a class is not one with LLVM's to the linker.)
void put_names(TypeTable* t, Bytes b, Str name, Str unique) {
    u64 room = room_in(b);
    if (!unique.len) {
        put_text(b, name, room);
        return;
    }
    if (name.len + unique.len + 2 <= room) {
        put_text(b, name, room);
        put_text(b, unique, room);
        return;
    }
    auto hash_text = [&](Str text) {
        char* hex = push_array<char>(t->arena, 32);
        u64 parts[2] = {blake3_64(reinterpret_cast<const u8*>(text.data), text.len), hash_str(text)};
        for (u32 i = 0; i < 32; i++) hex[i] = "0123456789abcdef"[parts[i / 16] >> (4 * (i % 16)) & 15];
        return Str{hex, 32};
    };
    Str whole = hash_text(name);
    put(b, name.data, static_cast<u32>(min_of<u64>(name.len, 4096 - 32)));
    put_text(b, whole, 33);
    put(b, "??@", 3);
    put(b, hash_text(unique).data, 32);
    put_text(b, str_lit("@"), 2);
}

// ---- lists of members -----------------------------------------------------------------------------

// Members of a class, or an enumeration's constants: a record that is split when it gets too long. The
// parts are added last first, as each names the one that comes after it.
struct Members {
    Scratch scratch;
    Array<u8> bytes;
    Array<u32> references;
    Array<u32> parts;  // where each starts
    u32 last;          // where the member being written starts
};

void members_begin(TypeTable* t, Members* list) {
    list->scratch = scratch_begin(t->arena);
    list->bytes.init(list->scratch.arena, 256);
    list->references.init(list->scratch.arena, 32);
    list->parts.init(list->scratch.arena);
    list->parts.push(0);
    Bytes b = {&list->bytes, &list->references};
    put16(b, 0);
    put16(b, LF_FIELDLIST);
}

Bytes member_begin(Members* list, u16 kind) {
    list->last = list->bytes.count;
    Bytes b = {&list->bytes, &list->references};
    put16(b, kind);
    return b;
}

// Its name, last. (Cut so that a member always fits in a part.)
void member_name(Bytes b, Str name) { put_text(b, name, 0xF000); }

void member_end(Members* list) {
    Bytes b = {&list->bytes, &list->references};
    put_padding(b);
    if (list->bytes.count - list->parts.last() <= MAX_RECORD - LINK_SIZE) return;
    // This member starts the next part, after a link to that part and its own four bytes.
    u32 size = list->bytes.count - list->last;
    list->bytes.push_n(LINK_SIZE + PREFIX_SIZE);
    u8* at = list->bytes.data + list->last;
    memmove(at + LINK_SIZE + PREFIX_SIZE, at, size);
    const u16 between[6] = {LF_INDEX, 0, 0, 0, 0, LF_FIELDLIST};
    memcpy(at, between, sizeof(between));
    u32 k = list->references.count;
    while (k > 0 && list->references.data[k - 1] >= list->last) list->references.data[--k] += LINK_SIZE + PREFIX_SIZE;
    list->references.push(0);
    memmove(list->references.data + k + 1, list->references.data + k, (list->references.count - 1 - k) * sizeof(u32));
    list->references.data[k] = list->last + 4;
    list->parts.push(list->last + LINK_SIZE);
}

u32 members_end(TypeTable* t, Members* list) {
    u32 end = list->bytes.count, next = 0, last_reference = list->references.count;
    for (u32 i = list->parts.count; i-- > 0;) {
        u32 start = list->parts.data[i];
        if (next) memcpy(list->bytes.data + end - 4, &next, 4);
        u32 first = last_reference;
        while (first > 0 && list->references.data[first - 1] >= start) list->references.data[--first] -= start;
        next = add_record(t, list->bytes.data + start, end - start, list->references.data + first, last_reference - first);
        last_reference = first;
        end = start;
    }
    scratch_end(list->scratch);
    return next;
}

// ---- types inside each other ----------------------------------------------------------------------

u32 complete_type(TypeTable* t, u32 node);

// Classes met while a type is made are written whole once the outermost is done.
void enter(TypeTable* t) { t->depth++; }
void leave(TypeTable* t) {
    if (t->depth == 1) {
        while (t->next_deferred < t->deferred.count) complete_type(t, t->deferred.data[t->next_deferred++]);
        t->deferred.clear();
        t->next_deferred = 0;
    }
    t->depth--;
}

u32* pair_type(TypeTable* t, u32 node, u32 with, bool* made) {
    u64 hash = hash_u64(u64{node} << 32 | with);
    u32 found = t->pair_index.find(hash, [&](u32 i) { return t->pairs.data[i].node == node && t->pairs.data[i].with == with; });
    *made = found == HashIndex::kNone;
    if (*made) {
        found = t->pairs.push(NodePair{node, with, 0});
        t->pair_index.add(hash, found);
    }
    return &t->pairs.data[found].type;
}

Str scope_name(const TypeNode* n) {
    if (n->name.len) return n->name;
    if (is_class(n) || n->kind == N_ENUM) return str_lit("<unnamed-tag>");
    if (n->kind == N_NAMESPACE) return str_lit("`anonymous namespace'");
    return Str{};
}

// The name with what is around it; `function`: the innermost function among that. The classes among it are written.
Str name_in_scope(TypeTable* t, Str name, u32 scope, u32* function) {
    *function = 0;
    if (!scope || node_at(t, scope)->kind == N_FILE) return name;
    // The scopes come from the inside out, so the text is written from its end.
    u64 len = name.len;
    for (u32 pass = 0;; pass++) {
        char* text = pass ? push_array<char>(t->arena, len) : nullptr;
        u64 at = len - name.len;
        if (pass) memcpy(text + at, name.data, name.len);
        u32 left = 1000;  // (Nothing has checked that scopes end.)
        for (u32 s = scope; s && left; left--) {
            const TypeNode* n = node_at(t, s);
            if (n->kind == N_SUBPROGRAM && !*function) *function = s;
            if (!pass && is_composite(n)) t->deferred.push(s);
            Str part = scope_name(n);
            s = n->kind == N_FILE || n->kind == N_OTHER ? 0 : n->scope;
            if (!part.len || n->kind == N_FILE) continue;
            if (!pass) {
                len += part.len + 2;
                continue;
            }
            at -= 2;
            memcpy(text + at, "::", 2);
            at -= part.len;
            memcpy(text + at, part.data, part.len);
        }
        if (pass || len == name.len) return pass ? Str{text, len} : name;
    }
}

Str qualified_name(TypeTable* t, Str name, u32 scope) {
    enter(t);
    u32 function = 0;
    Str text = name_in_scope(t, name, scope, &function);
    leave(t);
    return text;
}

// Among the names a debugger knows, when it is a definition (also below typedefs and qualifiers).
void add_name(TypeTable* t, u32 node) {
    const TypeNode* n = node_at(t, node);
    if (!n->name.len) return;
    if (n->kind == N_TYPEDEF && is_class(node_at(t, n->scope))) return;
    for (u32 at = node, left = 1000;; left--) {
        const TypeNode* inner = node_at(t, at);
        if (!at || !left || (inner->flags & NF_DECLARATION)) return;
        bool derived = inner->kind >= N_POINTER && inner->kind <= N_INHERITANCE;
        if (!derived) break;
        at = inner->base;
    }
    u32 function = 0;
    Str name = name_in_scope(t, scope_name(n), n->scope, &function);
    if (!function) t->global_names.push(NamedType{name, node});
    else if (function == t->subprogram) t->local_names.push(NamedType{name, node});
}

// ---- types that are not classes -------------------------------------------------------------------

u32 simple_type(const TypeNode* n) {
    u64 size = n->size / 8;
    auto pick = [size](u32 one, u32 two, u32 four, u32 eight, u32 sixteen) {
        return size == 1 ? one : size == 2 ? two : size == 4 ? four : size == 8 ? eight : size == 16 ? sixteen : 0;
    };
    u32 kind = 0;
    if (is(n->encoding, "DW_ATE_boolean")) kind = pick(0x30, 0x31, 0x32, 0x33, 0x34);
    else if (is(n->encoding, "DW_ATE_float")) kind = size == 6 ? 0x44 : size == 10 ? 0x42 : pick(0, 0x46, 0x40, 0x41, 0x43);
    else if (is(n->encoding, "DW_ATE_complex_float")) kind = size == 4 ? 0x56 : size == 8 ? 0x50 : size == 16 ? 0x51 : size == 20 ? 0x52 : size == 32 ? 0x53 : 0;
    else if (is(n->encoding, "DW_ATE_signed")) kind = pick(SIMPLE_SCHAR, SIMPLE_SHORT, SIMPLE_INT, 0x13, 0x14);
    else if (is(n->encoding, "DW_ATE_unsigned")) kind = pick(SIMPLE_UCHAR, SIMPLE_USHORT, SIMPLE_UINT, SIMPLE_UINT64, 0x24);
    else if (is(n->encoding, "DW_ATE_UTF")) kind = pick(0x7C, 0x7A, 0x7B, 0, 0);
    else if (is(n->encoding, "DW_ATE_signed_char")) kind = size == 1 ? u32{SIMPLE_SCHAR} : 0;
    else if (is(n->encoding, "DW_ATE_unsigned_char")) kind = size == 1 ? u32{SIMPLE_UCHAR} : 0;
    // The types that only their names tell from another of the same size.
    if (kind == SIMPLE_INT && (is(n->name, "long int") || is(n->name, "long"))) return SIMPLE_LONG;
    if (kind == SIMPLE_UINT && (is(n->name, "long unsigned int") || is(n->name, "unsigned long"))) return SIMPLE_ULONG;
    if (kind == SIMPLE_USHORT && (is(n->name, "wchar_t") || is(n->name, "__wchar_t"))) return SIMPLE_WCHAR;
    if ((kind == SIMPLE_SCHAR || kind == SIMPLE_UCHAR) && is(n->name, "char")) return SIMPLE_CHAR;
    return kind;
}

u32 pointer_record(TypeTable* t, u32 to, u32 mode, u32 options, u64 size) {
    Bytes b = begin(t, LF_POINTER);
    put_type(b, to);
    put32(b, POINTER_NEAR64 | mode << 5 | options | static_cast<u32>(size & 0x3F) << 13);
    return finish(t);
}

u32 pointer_type(TypeTable* t, const TypeNode* n, u32 options) {
    u32 to = type_of(t, n->base);
    if (to < FIRST_RECORD && !options && !(to & SIMPLE_MODE) && n->kind == N_POINTER) return to | SIMPLE_POINTER64;
    if (n->flags & NF_OBJECT_POINTER) options |= PO_CONST;
    return pointer_record(t, to, n->kind == N_POINTER ? MODE_POINTER : n->kind == N_REFERENCE ? MODE_REFERENCE : MODE_RVALUE_REFERENCE, options, n->size / 8);
}

u32 member_pointer_type(TypeTable* t, const TypeNode* n, u32 options) {
    bool function = node_at(t, n->base)->kind == N_FUNCTION_TYPE;
    u32 in = type_of(t, n->extra), to = type_of(t, n->base, function ? n->extra : 0);
    u32 size = static_cast<u32>(n->size / 8);
    // How it is laid out follows from the class's bases: 1 to 4 for data, 5 to 8 for functions, 0 not known.
    u32 layout = n->flags & NF_SINGLE ? 1 : n->flags & NF_MULTIPLE ? 2 : n->flags & NF_VIRTUAL_BASES ? 3 : size ? 4 : 0;
    if (layout && function) layout += 4;
    Bytes b = begin(t, LF_POINTER);
    put_type(b, to);
    put32(b, POINTER_NEAR64 | (function ? MODE_FUNCTION_MEMBER : MODE_DATA_MEMBER) << 5 | options | (size & 0x3F) << 13);
    put_type(b, in);
    put16(b, layout);
    return finish(t);
}

u32 qualified_type(TypeTable* t, u32 node) {
    u32 options = 0, modifiers = 0;
    const TypeNode* n = node_at(t, node);
    for (; node && n->kind >= N_CONST && n->kind <= N_RESTRICT; node = n->base, n = node_at(t, node)) {
        if (n->kind == N_CONST) modifiers |= 1, options |= PO_CONST;
        else if (n->kind == N_VOLATILE) modifiers |= 2, options |= PO_VOLATILE;
        else options |= PO_RESTRICT;
    }
    // A pointer has its own qualifiers in its record.
    if (node && n->kind >= N_POINTER && n->kind <= N_RVALUE_REFERENCE) return pointer_type(t, n, options);
    if (node && n->kind == N_MEMBER_POINTER) return member_pointer_type(t, n, options);
    u32 type = type_of(t, node);
    if (!modifiers) return type;
    Bytes b = begin(t, LF_MODIFIER);
    put_type(b, type);
    put16(b, modifiers);
    return finish(t);
}

// The size of a type below typedefs and qualifiers, in bits.
u64 size_of_type(TypeTable* t, u32 node) {
    const TypeNode* n = node_at(t, node);
    for (u32 left = 1000; left && (n->kind == N_TYPEDEF || n->kind == N_MEMBER || (n->kind >= N_CONST && n->kind <= N_RESTRICT)); left--) {
        if (!n->base) return 0;
        const TypeNode* base = node_at(t, n->base);
        if (base->kind == N_REFERENCE || base->kind == N_RVALUE_REFERENCE) return n->size;
        n = base;
    }
    return n->size;
}

u32 array_type(TypeTable* t, const TypeNode* n) {
    u32 type = type_of(t, n->base);
    u64 size = size_of_type(t, n->base) / 8;
    Scratch scratch = scratch_begin(t->arena);
    Array<u64> counts = {};
    counts.init(scratch.arena);
    u32 element = 0;
    for (u64 at = 0; md_list_next(n->elements, &at, &element);) {
        Str count = md_field(md_line(t->m, element), str_lit("count"));
        counts.push(count.len && count.data[0] != '-' ? number_of(count) : 0);
    }
    // From the innermost: int[2][3] is two of int[3].
    for (u32 i = counts.count; i-- > 0;) {
        size *= counts.data[i];
        Bytes b = begin(t, LF_ARRAY);
        put_type(b, type);
        put_type(b, SIMPLE_UINT64);
        put_number(b, i == 0 && size == 0 ? n->size / 8 : size);
        put_text(b, i == 0 ? n->name : Str{}, room_in(b));
        type = finish(t);
    }
    scratch_end(scratch);
    return type;
}

u8 convention_of(const TypeNode* function) {
    Str cc = function->encoding;
    return is(cc, "DW_CC_LLVM_vectorcall") ? 0x18 : is(cc, "DW_CC_BORLAND_thiscall") ? 0x0B : is(cc, "DW_CC_BORLAND_stdcall") ? 0x07
         : is(cc, "DW_CC_BORLAND_msfastcall") ? 0x04 : is(cc, "DW_CC_BORLAND_pascal") ? 0x02 : 0;
}

u32 argument_list(TypeTable* t, const u32* types, u32 count) {
    Bytes b = begin(t, LF_ARGLIST);
    put32(b, count);
    for (u32 i = 0; i < count; i++) put_type(b, types[i]);
    return finish(t);
}

u8 function_options(TypeTable* t, const TypeNode* function, u32 in, Str name) {
    u32 result = 0;
    u64 at = 0;
    if (!md_list_next(function->elements, &at, &result)) result = 0;
    const TypeNode* n = node_at(t, result);
    u8 options = is_composite(n) && (in || (n->flags & NF_NON_TRIVIAL)) ? FO_RETURNS_CLASS : 0;
    const TypeNode* owner = node_at(t, in);
    if (in && (owner->flags & NF_NON_TRIVIAL) && str_eq(name, owner->name)) options |= FO_CONSTRUCTOR;
    return options;
}

// A function's type, or with `in` that of a method of that class.
u32 function_type(TypeTable* t, u32 node, u32 in, i32 this_adjustment, bool is_static, u8 options) {
    const TypeNode* n = node_at(t, node);
    u32 owner = in ? type_of(t, in) : 0;
    u32 result = SIMPLE_VOID, self = T_NOTHING;
    Scratch scratch = scratch_begin(t->arena);
    Array<u32> types = {};
    types.init(scratch.arena, 16);
    u32 argument = 0, index = 0;
    for (u64 at = 0; md_list_next(n->elements, &at, &argument); index++) {
        if (index == 0) {
            result = type_of(t, argument);
        } else if (index == 1 && in && !is_static && node_at(t, argument)->kind == N_POINTER) {
            // `this`, which has a place of its own. One of a method with & or && says so.
            bool made = false;
            u32 type = *pair_type(t, argument, node, &made);
            if (made) {
                enter(t);
                type = pointer_type(t, node_at(t, argument), n->flags & NF_LVALUE ? PO_LVALUE_THIS : n->flags & NF_RVALUE ? u32{PO_RVALUE_THIS} : 0);
                *pair_type(t, argument, node, &made) = type;
                leave(t);
            }
            self = type;
        } else {
            types.push(type_of(t, argument));
        }
    }
    // An ellipsis is written as void, and is no type.
    if (types.count && types.last() == SIMPLE_VOID) types.last() = T_NOTHING;
    u32 list = argument_list(t, types.data, types.count);
    Bytes b = begin(t, in ? LF_MFUNCTION : LF_PROCEDURE);
    put_type(b, result);
    if (in) {
        put_type(b, owner);
        put_type(b, self);
    }
    put8(b, convention_of(n));
    put8(b, options);
    put16(b, types.count);
    put_type(b, list);
    if (in) put32(b, static_cast<u32>(this_adjustment));
    scratch_end(scratch);
    return finish(t);
}

u32 method_type(TypeTable* t, u32 method, u32 in) {
    const TypeNode* n = node_at(t, method);
    // (A definition's declaration has the type: that is what the class lists.)
    if (n->extra) n = node_at(t, method = n->extra);
    bool made = false;
    u32 type = *pair_type(t, method, in, &made);
    if (!made) return type;
    enter(t);
    type = function_type(t, n->base, in, n->this_adjustment, n->flags & NF_STATIC, function_options(t, node_at(t, n->base), in, n->name));
    *pair_type(t, method, in, &made) = type;
    leave(t);
    return type;
}

u32 vtable_shape(TypeTable* t, const TypeNode* n) {
    u32 count = static_cast<u32>(n->size / 64);
    Bytes b = begin(t, LF_VTSHAPE);
    put16(b, count);
    // Four bits a slot: 5, a near pointer. (LLVM means the same and has it in the record's hash, but writes 0.)
    for (u32 i = 0; i < count; i += 2) put8(b, i + 1 < count ? 0x55 : 0x50);
    return finish(t);
}

// ---- classes and enumerations ---------------------------------------------------------------------

u16 class_options(TypeTable* t, const TypeNode* n) {
    u16 options = n->identifier.len ? CO_UNIQUE_NAME : 0;
    const TypeNode* scope = node_at(t, n->scope);
    if (is_composite(scope)) options |= CO_NESTED;
    if (n->kind == N_ENUM) return scope->kind == N_SUBPROGRAM ? options | CO_SCOPED : options;
    for (u32 left = 1000; left; left--) {
        if (scope->kind == N_SUBPROGRAM) return options | CO_SCOPED;
        if (!scope->scope || scope->kind == N_FILE) break;
        scope = node_at(t, scope->scope);
    }
    return options;
}

// The record that says where a class is written.
void add_source_line(TypeTable* t, const TypeNode* n, u32 type) {
    if (!n->file) return;
    Str line = md_line(t->m, n->file);
    Str path = codeview_path(t->arena, md_string(t->arena, md_field(line, str_lit("directory"))), md_string(t->arena, md_field(line, str_lit("filename"))));
    u32 file = string_id(t, path);
    Bytes b = begin(t, LF_UDT_SRC_LINE);
    put_type(b, type);
    put_type(b, file);
    put32(b, n->line);
    finish(t);
}

u32 enum_type(TypeTable* t, u32 node) {
    const TypeNode* n = node_at(t, node);
    u16 options = class_options(t, n);
    u32 fields = 0, count = 0;
    if (n->flags & NF_DECLARATION) {
        options |= CO_DECLARATION;
    } else {
        Members list = {};
        members_begin(t, &list);
        u32 element = 0;
        for (u64 at = 0; md_list_next(n->elements, &at, &element);) {
            Str line = md_line(t->m, element);
            if (!is(md_kind(line), "DIEnumerator")) continue;
            Bytes b = member_begin(&list, LF_ENUMERATE);
            put16(b, 3);
            put_number(b, number_of(md_field(line, str_lit("value"))));
            member_name(b, md_string(t->arena, md_field(line, str_lit("name"))));
            member_end(&list);
            count++;
        }
        fields = members_end(t, &list);
    }
    Str name = qualified_name(t, scope_name(n), n->scope);
    u32 base = type_of(t, n->base);
    Bytes b = begin(t, LF_ENUM);
    put16(b, count);
    put16(b, options);
    put_type(b, base);
    put_type(b, fields);
    put_names(t, b, name, n->identifier);
    u32 type = finish(t);
    add_source_line(t, n, type);
    return type;
}

u32 class_record(TypeTable* t, const TypeNode* n, u32 count, u16 options, u32 fields, u32 shape, u64 size, Str name) {
    Bytes b = begin(t, n->kind == N_CLASS ? LF_CLASS : n->kind == N_STRUCT ? LF_STRUCTURE : LF_UNION);
    put16(b, count);
    put16(b, options);
    put_type(b, fields);
    if (n->kind != N_UNION) {
        put_type(b, T_NOTHING);
        put_type(b, shape);
    }
    put_number(b, size);
    put_names(t, b, name, n->identifier);
    return finish(t);
}

// By its name alone, or whole when it has none.
u32 class_type(TypeTable* t, u32 node) {
    const TypeNode* n = node_at(t, node);
    if (!n->name.len && !n->identifier.len && !(n->flags & NF_DECLARATION)) return complete_type(t, node);
    u16 options = class_options(t, n) | CO_DECLARATION;
    u32 type = class_record(t, n, 0, options, 0, 0, 0, qualified_name(t, scope_name(n), n->scope));
    if (!(n->flags & NF_DECLARATION)) t->deferred.push(node);
    return type;
}

struct Field {
    u32 node;
    u32 next;     // of a method: the next with its name; 0: none
    u64 offset;   // of a member: that of the unnamed class it is in
};
UC_ASSERT_PLAIN_DATA(Field);

// What a class has in it, by kind.
struct ClassParts {
    Array<Field> bases, members, methods, nested;
    Array<u32> first_methods, last_methods;  // by name: entries of `methods`
    HashIndex method_names;
    u32 shape;
};

void collect_parts(TypeTable* t, const TypeNode* n, u64 offset, u32 depth, ClassParts* parts) {
    u32 element = 0;
    for (u64 at = 0; md_list_next(n->elements, &at, &element);) {
        const TypeNode* e = node_at(t, element);
        if (e->kind == N_MEMBER) {
            if (e->name.len) {
                parts->members.push(Field{element, 0, offset});
                if ((e->flags & NF_STATIC) && (e->flags & NF_CONSTANT)) t->constants.push(element);
                continue;
            }
            // The members of an unnamed struct or union are the class's own.
            const TypeNode* in = node_at(t, e->base);
            while (in->kind == N_CONST || in->kind == N_VOLATILE) in = node_at(t, in->base);
            if (is_composite(in) && depth < 200) collect_parts(t, in, offset + e->offset, depth + 1, parts);
        } else if (depth) {
            continue;
        } else if (e->kind == N_INHERITANCE) {
            parts->bases.push(Field{element, 0, 0});
        } else if (e->kind == N_SUBPROGRAM) {
            u32 method = parts->methods.push(Field{element, 0, 0});
            u64 hash = hash_str(e->name);
            u32 group = parts->method_names.find(hash, [&](u32 i) { return str_eq(node_at(t, parts->methods.data[parts->first_methods.data[i]].node)->name, e->name); });
            if (group == HashIndex::kNone) {
                group = parts->first_methods.push(method);
                parts->last_methods.push(method);
                parts->method_names.add(hash, group);
            } else {
                parts->methods.data[parts->last_methods.data[group]].next = method;
                parts->last_methods.data[group] = method;
            }
        } else if (is_vtable_shape(e)) {
            parts->shape = type_of(t, element);
        } else if (e->kind == N_TYPEDEF || is_composite(e)) {
            parts->nested.push(Field{element, 0, 0});
        }
    }
}

u32 access_of(const TypeNode* in, const TypeNode* n) { return n->flags & NF_ACCESS ? n->flags & NF_ACCESS : in->kind == N_CLASS ? 1 : 3; }

void put_method(Bytes b, const TypeNode* in, const TypeNode* n, u32 type, bool in_list) {
    enum : u32 { PLAIN = 0, OVERRIDES = 1, STATIC = 2, INTRODUCES = 4, PURE = 5, INTRODUCES_PURE = 6, COMPILER_MADE = 0x100 };
    bool introduced = n->flags & NF_INTRODUCED;
    u32 kind = n->flags & NF_STATIC ? STATIC : n->flags & NF_PURE ? (introduced ? INTRODUCES_PURE : PURE)
             : n->flags & NF_VIRTUAL ? (introduced ? INTRODUCES : OVERRIDES) : PLAIN;
    put16(b, access_of(in, n) | kind << 2 | (n->flags & NF_ARTIFICIAL ? u32{COMPILER_MADE} : 0));
    if (in_list) put16(b, 0);
    put_type(b, type);
    if (kind == INTRODUCES || kind == INTRODUCES_PURE) put32(b, n->virtual_index * 8);
}

// The methods of one name: in place when there is one, else a record that lists them. Returns how many.
u32 put_methods(TypeTable* t, u32 node, const ClassParts& parts, u32 first, Members* list) {
    const TypeNode* in = node_at(t, node);
    const TypeNode* n = node_at(t, parts.methods.data[first].node);
    if (!parts.methods.data[first].next) {
        u32 type = method_type(t, parts.methods.data[first].node, node);
        Bytes b = member_begin(list, LF_ONEMETHOD);
        put_method(b, in, n, type, false);
        member_name(b, n->name);
        member_end(list);
        return 1;
    }
    // (Their types are made before the record is begun, and found again while it is written.)
    u32 count = 0;
    for (u32 i = first, more = 1; more; more = i = parts.methods.data[i].next) {
        method_type(t, parts.methods.data[i].node, node);
        count++;
    }
    Bytes overloads = begin(t, LF_METHODLIST);
    u32 written = 0;
    for (u32 i = first; written < count && overloads.bytes->count < MAX_RECORD - 16; i = parts.methods.data[i].next, written++) {
        put_method(overloads, in, node_at(t, parts.methods.data[i].node), method_type(t, parts.methods.data[i].node, node), true);
    }
    u32 type = finish(t);
    Bytes b = member_begin(list, LF_METHOD);
    put16(b, written);
    put_type(b, type);
    member_name(b, n->name);
    member_end(list);
    return count;
}

// The type of the pointer to a class's table of virtual bases: const int*
u32 virtual_base_pointer(TypeTable* t) {
    if (!t->virtual_base_pointer) {
        Bytes b = begin(t, LF_MODIFIER);
        put_type(b, SIMPLE_INT);
        put16(b, 1);
        t->virtual_base_pointer = pointer_record(t, finish(t), MODE_POINTER, 0, 8);
    }
    return t->virtual_base_pointer;
}

// Everything in the class, as one list. Returns its number.
u32 field_list(TypeTable* t, u32 node, u32* count, u32* shape, bool* has_nested) {
    const TypeNode* n = node_at(t, node);
    Scratch scratch = scratch_begin(t->arena);
    ClassParts parts = {};
    parts.bases.init(scratch.arena);
    parts.members.init(scratch.arena);
    parts.methods.init(scratch.arena);
    parts.nested.init(scratch.arena);
    parts.first_methods.init(scratch.arena);
    parts.last_methods.init(scratch.arena);
    parts.method_names.init(scratch.arena);
    collect_parts(t, n, 0, 0, &parts);
    Members list = {};
    members_begin(t, &list);
    for (const Field& base : parts.bases) {
        const TypeNode* e = node_at(t, base.node);
        u32 type = type_of(t, e->base);
        if (e->flags & NF_VIRTUAL) {
            u32 pointer = virtual_base_pointer(t);
            Bytes b = member_begin(&list, e->flags & NF_INDIRECT_BASE ? LF_IVBCLASS : LF_VBCLASS);
            put16(b, access_of(n, e));
            put_type(b, type);
            put_type(b, pointer);
            put_number(b, e->value);
            put_number(b, e->offset / 4);
        } else {
            Bytes b = member_begin(&list, LF_BCLASS);
            put16(b, access_of(n, e));
            put_type(b, type);
            put_number(b, e->offset / 8);
        }
        member_end(&list);
    }
    for (const Field& member : parts.members) {
        const TypeNode* e = node_at(t, member.node);
        u32 type = type_of(t, e->base);
        if (e->flags & NF_STATIC) {
            Bytes b = member_begin(&list, LF_STMEMBER);
            put16(b, access_of(n, e));
            put_type(b, type);
            member_name(b, e->name);
        } else if ((e->flags & NF_ARTIFICIAL) && e->name.len >= 6 && memcmp(e->name.data, "_vptr$", 6) == 0) {
            Bytes b = member_begin(&list, LF_VFUNCTAB);
            put16(b, 0);
            put_type(b, type);
        } else {
            u64 offset = e->offset + member.offset;
            if (e->flags & NF_BIT_FIELD) {
                u64 unit = e->value + member.offset;
                Bytes b = begin(t, LF_BITFIELD);
                put_type(b, type);
                put8(b, static_cast<u8>(e->size));
                put8(b, static_cast<u8>(offset - unit));
                type = finish(t);
                offset = unit;
            }
            Bytes b = member_begin(&list, LF_MEMBER);
            put16(b, access_of(n, e));
            put_type(b, type);
            put_number(b, offset / 8);
            member_name(b, e->name);
        }
        member_end(&list);
    }
    *count = parts.bases.count + parts.members.count + parts.nested.count;
    for (u32 first : parts.first_methods) *count += put_methods(t, node, parts, first, &list);
    for (const Field& nested : parts.nested) {
        u32 type = type_of(t, nested.node);
        Bytes b = member_begin(&list, LF_NESTTYPE);
        put16(b, 0);
        put_type(b, type);
        member_name(b, node_at(t, nested.node)->name);
        member_end(&list);
    }
    *shape = parts.shape;
    *has_nested = parts.nested.count != 0;
    u32 type = members_end(t, &list);
    scratch_end(scratch);
    return type;
}

u32 complete_type(TypeTable* t, u32 node) {
    if (!node) return SIMPLE_VOID;
    TypeNode* n = node_at(t, node);
    if (n->kind == N_TYPEDEF) {
        type_of(t, node);  // (for the typedef's own name)
        for (u32 left = 1000; left && n->kind == N_TYPEDEF; left--) {
            node = n->base;
            if (!node) return SIMPLE_VOID;
            n = node_at(t, node);
        }
    }
    if (!is_class(n)) return type_of(t, node);
    enter(t);
    u32 type = 0;
    bool named = n->name.len || n->identifier.len;
    if (named) type = type_of(t, node);
    if (!named || !(n->flags & NF_DECLARATION)) {
        if (!n->complete_begun) {
            n->complete_begun = true;
            u16 options = class_options(t, n) | (n->kind == N_UNION ? CO_SEALED : 0);
            u32 count = 0, shape = 0;
            bool has_nested = false;
            u32 fields = field_list(t, node, &count, &shape, &has_nested);
            if (has_nested) options |= CO_CONTAINS_NESTED;
            if (n->kind != N_UNION && (n->flags & NF_NON_TRIVIAL)) options |= CO_CONSTRUCTOR;
            u32 whole = class_record(t, n, count, options, fields, shape, n->size / 8, qualified_name(t, scope_name(n), n->scope));
            add_source_line(t, n, whole);
            add_name(t, node);
            n->complete = whole;
        }
        type = n->complete;
    }
    leave(t);
    return type;
}

u32 make_type(TypeTable* t, u32 node, u32 with) {
    const TypeNode* n = node_at(t, node);
    switch (n->kind) {
        case N_ARRAY: return array_type(t, n);
        case N_TYPEDEF: {
            u32 type = type_of(t, n->base);
            add_name(t, node);
            if (type == SIMPLE_LONG && is(n->name, "HRESULT")) return SIMPLE_HRESULT;
            if (type == SIMPLE_USHORT && is(n->name, "wchar_t")) return SIMPLE_WCHAR;
            return type;
        }
        case N_BASIC: return simple_type(n);
        case N_UNSPECIFIED: return is(n->name, "decltype(nullptr)") ? SIMPLE_NULLPTR : T_NOTHING;
        case N_POINTER:
            if (is_vtable_shape(n)) return vtable_shape(t, n);
            [[fallthrough]];
        case N_REFERENCE:
        case N_RVALUE_REFERENCE: return pointer_type(t, n, 0);
        case N_MEMBER_POINTER: return member_pointer_type(t, n, 0);
        case N_CONST:
        case N_VOLATILE:
        case N_RESTRICT: return qualified_type(t, node);
        case N_FUNCTION_TYPE: return function_type(t, node, with, 0, false, with ? 0 : function_options(t, n, 0, Str{}));
        case N_ENUM: return enum_type(t, node);
        case N_CLASS:
        case N_STRUCT:
        case N_UNION: return class_type(t, node);
        default: return T_NOTHING;
    }
}

u32 type_of(TypeTable* t, u32 node, u32 with) {
    if (!node) return SIMPLE_VOID;
    TypeNode* n = node_at(t, node);
    bool made = false;
    if (with) {
        u32 type = *pair_type(t, node, with, &made);
        if (!made) return type;
    } else if (n->has_type) {
        return n->type;
    }
    // (Types that go round without a class in between are not C++: this ends at the second visit.)
    if (!with) n->has_type = true;
    enter(t);
    u32 type = make_type(t, node, with);
    // (Known before `leave`, which may write classes that name it.)
    if (with) *pair_type(t, node, with, &made) = type;
    else n->type = type;
    leave(t);
    return type;
}

// f<int> is f: the last <...> of a name.
Str without_template_arguments(Str name) {
    if (!name.len || name.data[name.len - 1] != '>') return name;
    u32 depth = 0;
    for (u64 i = name.len; i-- > 0;) {
        if (name.data[i] == '>') depth++;
        else if (name.data[i] == '<' && --depth == 0) return Str{name.data, i};
    }
    return name;
}

}  // namespace

// ---- what the symbols ask for ---------------------------------------------------------------------

void types_begin(TypeTable* t, const Module* m, Arena* arena) {
    t->m = m;
    t->arena = arena;
    t->nodes = push_array_zero<TypeNode>(arena, m->metadata.count + 1);
    t->nodes[0].kind = N_OTHER;
    t->bytes.init(arena, 4096);
    t->starts.init(arena, 256);
    t->hashes.init(arena, 256);
    t->index.init(arena, 256);
    t->pairs.init(arena, 64);
    t->pair_index.init(arena, 64);
    t->deferred.init(arena, 64);
    t->constants.init(arena, 64);
    t->local_names.init(arena);
    t->global_names.init(arena, 64);
    t->record.init(arena, 1024);
    t->references.init(arena, 64);
    t->hash_input.init(arena, 1024);
    for (const Str& line : m->passthrough) t->want_hashes = t->want_hashes || md_is_flag(line, str_lit("CodeViewGHash"));
}

void types_begin_function(TypeTable* t, u32 subprogram) {
    t->subprogram = subprogram;
    t->local_names.clear();
}

Str types_qualified_name(TypeTable* t, Str name, u32 scope) { return qualified_name(t, name, scope); }

// What a number is of once typedefs and qualifiers are off, an enum's the type it is kept in.
static const TypeNode* number_type(TypeTable* t, u32 type) {
    const TypeNode* n = node_at(t, type);
    for (u32 left = 1000; left && n->base && (n->kind == N_TYPEDEF || n->kind == N_CONST || n->kind == N_VOLATILE || n->kind == N_ENUM); left--) n = node_at(t, n->base);
    return n;
}

bool types_is_integer(TypeTable* t, u32 type) {
    const TypeNode* n = number_type(t, type);
    return n->kind == N_POINTER || n->kind == N_ENUM || (n->kind == N_BASIC && !is(n->encoding, "DW_ATE_float") && !is(n->encoding, "DW_ATE_complex_float"));
}

bool types_is_signed(TypeTable* t, u32 type) {
    const TypeNode* n = number_type(t, type);
    return n->kind == N_ENUM || is(n->encoding, "DW_ATE_signed") || is(n->encoding, "DW_ATE_signed_char");
}

NamedConstant types_constant(TypeTable* t, u32 index) {
    const TypeNode* n = node_at(t, t->constants.data[index]);
    NamedConstant c = {};
    c.type = type_of(t, n->base);
    c.name = qualified_name(t, n->name, n->scope);
    c.is_signed = types_is_signed(t, n->base);
    c.value = n->value;
    const u64 size = number_type(t, n->base)->size;
    if (!c.is_signed && size < 64) c.value &= (u64{1} << size) - 1;  // (written with a sign all the same)
    return c;
}

u32 types_function(TypeTable* t, u32 subprogram) {
    TypeNode* n = node_at(t, subprogram);
    if (n->has_type) return n->type;
    Str name = without_template_arguments(n->name);
    const TypeNode* scope = node_at(t, n->scope);
    if (is_composite(scope)) {
        u32 in = type_of(t, n->scope), type = method_type(t, subprogram, n->scope);
        Bytes b = begin(t, LF_MFUNC_ID);
        put_type(b, in);
        put_type(b, type);
        put_text(b, name, room_in(b));
    } else {
        u32 in = 0;
        if (n->scope && scope->kind != N_FILE && scope->kind != N_SUBPROGRAM) {
            TypeNode* space = node_at(t, n->scope);
            if (!space->has_type) {
                space->type = string_id(t, qualified_name(t, scope_name(space), space->scope));
                space->has_type = true;
            }
            in = space->type;
        }
        u32 type = type_of(t, n->base);
        Bytes b = begin(t, LF_FUNC_ID);
        put_type(b, in);
        put_type(b, type);
        put_text(b, name, room_in(b));
    }
    n->type = finish(t);
    n->has_type = true;
    return n->type;
}

u32 types_complete(TypeTable* t, u32 type) { return complete_type(t, type); }

bool types_has_parts(TypeTable* t, u32 type) {
    for (u32 left = 1000; left && type; left--) {
        const TypeNode* n = node_at(t, type);
        if (n->kind != N_TYPEDEF && (n->kind < N_CONST || n->kind > N_RESTRICT)) return n->kind == N_CLASS || n->kind == N_STRUCT;
        type = n->base;
    }
    return false;
}

u32 types_reference_to(TypeTable* t, u32 type) {
    u32 to = type_of(t, type);
    // (LLVM gives such a pointer the size of what it points at, which spoils its flags from 64 bytes on.)
    u64 size = node_at(t, type)->size / 8;
    return pointer_record(t, to, MODE_REFERENCE, 0, size < 64 ? size : 8);
}

void types_retained(TypeTable* t) {
    Str list = md_list(t->m, md_field(md_line(t->m, t->m->compile_unit), str_lit("retainedTypes")));
    u32 node = 0;
    for (u64 at = 0; md_list_next(list, &at, &node);) {
        u8 kind = node_at(t, node)->kind;
        if (kind != N_SUBPROGRAM && kind != N_OTHER) type_of(t, node);
    }
}

u32 types_build_info(TypeTable* t) {
    Str file = md_line(t->m, md_ref(md_field(md_line(t->m, t->m->compile_unit), str_lit("file"))));
    u32 folder = string_id(t, md_string(t->arena, md_field(file, str_lit("directory"))));
    u32 source = string_id(t, md_string(t->arena, md_field(file, str_lit("filename"))));
    // (The compiler and its command line are left empty, as an object should not depend on them.)
    u32 none = string_id(t, Str{});
    Bytes b = begin(t, LF_BUILDINFO);
    put16(b, 5);
    const u32 strings[5] = {folder, none, source, none, none};
    for (u32 string : strings) put_type(b, string);
    return finish(t);
}

}  // namespace uc::be
