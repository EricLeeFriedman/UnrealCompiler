// Types and record layouts written as clang writes them, for checking against
// -fdump-record-layouts-complete.
#include <cstdio>
#include <cstdlib>
#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

// How a specialization's name is printed (sema_template.cpp).
u32 shown_args(Sema* s, u32 inst, u32* base, u32* cuts, u32 cap);
u32 explicit_specialization_of(Sema* s, u32 inst);

namespace {

// A line of text being built. Types are printed inside out, each level into its own Buf, so
// nothing is built on an arena another level is writing to. The text lives on the scratch
// arena: whoever starts printing brackets it with temp_begin and temp_end.
struct Buf {
    char* data;
    u32 len;
    u32 cap;
};

const u32 kBufSize = 1 << 15;

Buf buf_new(Sema* s) {
    Buf b = {};
    b.data = push_array<char>(&s->scratch, kBufSize);
    b.cap = kBufSize;
    return b;
}

void put(Buf* b, Str s) {
    u64 n = min_of<u64>(s.len, b->cap - b->len);
    if (n != 0) std::memcpy(b->data + b->len, s.data, n);
    b->len += static_cast<u32>(n);
}
void put(Buf* b, const char* s) { put(b, str_from_cstr(s)); }
void put_u64(Buf* b, u64 v) {
    char text[24];
    u32 n = format_u64(text, v);
    put(b, Str{text, n});
}
Str text_of(const Buf* b) { return Str{b->data, b->len}; }

void put(Arena* out, Str s) {
    if (s.len == 0) return;
    char* at = static_cast<char*>(arena_push(out, s.len, 1));
    std::memcpy(at, s.data, s.len);
}
void put(Arena* out, const char* s) { put(out, str_from_cstr(s)); }
void put_u64(Arena* out, u64 v) {
    char text[24];
    u32 n = format_u64(text, v);
    put(out, Str{text, n});
}

void put_place(Sema* s, Buf* out, u32 tok) {
    Str file = {};
    u32 line = 0;
    parse_token_place(s->p, tok, &file, &line);
    put(out, file);
    put(out, ":");
    put_u64(out, line);
}

void put_type(Sema* s, Buf* out, QualType t, Str declarator, u8 brief);
void put_args(Sema* s, Buf* out, u32 inst, u8 brief, bool own_name);
void put_written(Sema* s, Buf* out, u32 first, u32 end, u32 inst, u32 depth);
void put_expression(Sema* s, Buf* out, u32 first, u32 end, u32 inst);
void put_value(Sema* s, Buf* out, const TArg& arg, u8 brief);
const char* qualifier_keyword(Sema* s, u32 tok, u32 end);
void put_debug_unnamed(Sema* s, Buf* out, u32 decl, u32 inst);

// put_type's `brief` for the names a debugger shows, as clang writes them into CodeView: every template
// argument, a default's too, "," between them, and numbers for enumerators and "true".
const u8 kPrintDebug = 3;

// The instance, among `inst` and those around it, that class definition `cls` is the pattern
// of; for an explicit specialization, its own instance.
u32 inst_of_pattern(Sema* s, u32 cls, u32 inst) {
    for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
        if (s->insts.data[i].pattern == cls) return i;
    }
    if (is_explicit_specialization(s, cls)) return specialization_inst(s, cls);
    return 0;
}

struct NamePart {
    u32 decl;
    u32 inst;  // not 0: a template's specialization, printed with its arguments
};

// The name of a class, enum or typedef with the scopes around it, as clang prints it: inline
// namespaces and anonymous structs and unions left out, a class template's specialization with
// its arguments, and nothing for a class inside a function. `inst` is the instance the
// declaration is in, or for a specialization's own class, that specialization.
void put_qualified(Sema* s, Buf* out, u32 decl, u32 inst, bool later, u8 brief) {
    const Parser* p = s->p;
    NamePart parts[64];  // plain-data-ok: filled below up to `count`
    u32 count = 0;
    u32 self_inst = 0;
    u32 around = inst;
    u32 start = decl;
    if (inst != 0) {
        const Inst& in = s->insts.data[inst];
        if (in.tmpl != 0 && (p->decls.data[in.tmpl].kind == DeclKind::ClassTemplate || p->decls.data[in.tmpl].kind == DeclKind::TemplateTemplateParam) &&
            (p->decls.data[in.tmpl].target == decl || in.tmpl == decl)) {
            self_inst = inst;
            around = in.parent;
            start = in.tmpl;
        }
    }
    for (u32 sc = brief == 1 ? 0 : p->decls.data[start].scope; sc > 1 && count < 64;) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind == ScopeKind::Redirect || scope.kind == ScopeKind::TemplateParams) {
            sc = scope.parent;
            continue;
        }
        if (scope.kind == ScopeKind::Function || scope.kind == ScopeKind::Block) break;
        u32 owner = scope.owner;
        if (scope.kind == ScopeKind::Namespace) {
            // (An anonymous namespace too, in C++'s printing.)
            const Decl& ns = p->decls.data[owner];
            if (!(ns.flags & kDeclInline) || brief == kPrintDebug || (brief == 2 && (ns.name == 0 || ns.name == kNameAnonNamespace))) parts[count++] = NamePart{owner, 0};
            sc = scope.parent;
            continue;
        }
        if (scope.kind == ScopeKind::Class) {
            const Decl& c = p->decls.data[owner];
            u32 spec = (c.flags & (kDeclTemplated | kDeclSpecialization)) ? inst_of_pattern(s, owner, around) : 0;
            if (spec != 0) {
                // The class around it is a specialization: named by the template, with arguments.
                const Inst& in = s->insts.data[spec];
                parts[count++] = NamePart{p->decls.data[in.tmpl].target, spec};
                around = in.parent;
                sc = p->decls.data[in.tmpl].scope;
                continue;
            }
            // An unnamed class is left out of the names of what is inside it.
            if (!(c.kind == DeclKind::Class && c.name == 0)) parts[count++] = NamePart{owner, 0};
            sc = c.scope;
            continue;
        }
        sc = scope.parent;
    }
    for (u32 i = count; i-- > 0;) {
        const Decl& part = p->decls.data[parts[i].decl];
        if (part.kind == DeclKind::Namespace) {
            if (part.name == kNameAnonNamespace || part.name == 0) {
                put(out, "(anonymous namespace)");
            } else {
                put(out, ident_text(s, part.name));
            }
        } else if (part.name != 0 && part.name < kNameSpecial) {
            put(out, ident_text(s, part.name));
            if (parts[i].inst != 0) put_args(s, out, parts[i].inst, brief >= 2 ? brief : 0, false);
        } else if (brief == kPrintDebug) {
            put_debug_unnamed(s, out, parts[i].decl, parts[i].inst);
        } else {
            put(out, "(unnamed at ");
            put_place(s, out, part.tok);
            put(out, ")");
        }
        put(out, "::");
    }
    const Decl& d = p->decls.data[decl];
    if (d.name != 0 && d.name < kNameSpecial) {
        put(out, ident_text(s, d.name));
        if (self_inst != 0) put_args(s, out, self_inst, brief, true);
    } else if (later && d.kind == DeclKind::Class && (d.flags & kDeclTypedefName)) {
        // "typedef struct { ... } X;": once the typedef is seen, the struct goes by its name.
        put(out, ident_text(s, d.target));
    } else if (brief == kPrintDebug) {
        put_debug_unnamed(s, out, decl, inst);
    } else {
        bool anonymous = later && d.kind == DeclKind::Class && (d.reserved & kClassAnonymousMember);
        put(out, anonymous ? "(anonymous at " : "(unnamed at ");
        put_place(s, out, d.tok);
        put(out, ")");
    }
}

const char* class_keyword(Sema* s, u32 def) {
    const Decl& d = s->p->decls.data[def];
    if (d.flags & kDeclUnion) return "union";
    const DeclSyntax* sx = syntax_or_null(s, def);
    u32 key = sx != nullptr ? sx->spec_first : 0;
    bool found = key != 0;  // token 0 can be the key too: the first class of a translation unit
    if (key == 0 && d.tok != 0 && !(d.flags & kDeclHidden)) {
        // A declaration without a body: the class-key is before the name and its qualifiers.
        u32 t = d.tok;
        for (u32 steps = 0; t > 0 && steps < 64; ++steps) {
            --t;
            Kw k = kw_at(s, t);
            if (k == Kw::class_ || k == Kw::struct_ || k == Kw::interface_ || k == Kw::union_) {
                key = t;
                found = true;
                break;
            }
            Tok kind = tok_at(s, t).kind;
            if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::RBrace || kind == Tok::Comma || kind == Tok::Equal) break;
        }
    }
    if (found) {
        Kw k = kw_at(s, key);
        if (k == Kw::class_) return "class";
        if (k == Kw::interface_) return "__interface";
    }
    return "struct";
}

// The definition whose keyword a record type is printed with: for a specialization, what it
// was instantiated from if that is known, else the template's.
u32 keyword_decl(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    if (inst != 0) {
        const Inst& in = s->insts.data[inst];
        if (in.tmpl != 0 && p->decls.data[in.tmpl].kind == DeclKind::ClassTemplate && p->decls.data[in.tmpl].target == decl) {
            if (in.pattern != 0) return in.pattern;
            // Not instantiated: the template's definition, or its latest declaration.
            u32 def = tag_definition(s, decl);
            if (def != 0) return def;
            const u32* slot = s->template_index.find(in.tmpl);
            if (slot != nullptr) {
                const TemplateInfo& ti = s->templates.data[*slot];
                if (ti.definition != 0) return p->decls.data[ti.definition].target;
                if (ti.first_decl != 0) return p->decls.data[ti.first_decl].target;
            }
            return decl;
        }
    }
    u32 def = tag_definition(s, decl);
    return def != 0 ? def : decl;
}

// later: printed after the class's definition is complete, when an anonymous member is known
// to be one and a typedef may have named an unnamed class.
void put_record_name(Sema* s, Buf* out, u32 decl, u32 inst, bool later, u8 brief) {
    u32 named = keyword_decl(s, decl, inst);
    const Decl& d = s->p->decls.data[named];
    if (brief == 0 && !(later && d.name == 0 && (d.flags & kDeclTypedefName))) {
        put(out, class_keyword(s, named));
        put(out, " ");
    }
    bool is_spec = inst != 0 && s->insts.data[inst].tmpl != 0 && s->p->decls.data[s->insts.data[inst].tmpl].target == decl;
    put_qualified(s, out, is_spec ? decl : named, inst, later, brief);
}

const char* builtin_name(Builtin b) {
    switch (b) {
        case Builtin::Void: return "void";
        case Builtin::Bool: return "_Bool";
        case Builtin::Char: return "char";
        case Builtin::SChar: return "signed char";
        case Builtin::UChar: return "unsigned char";
        case Builtin::WChar: return "wchar_t";
        case Builtin::Char8: return "char8_t";
        case Builtin::Char16: return "char16_t";
        case Builtin::Char32: return "char32_t";
        case Builtin::Short: return "short";
        case Builtin::UShort: return "unsigned short";
        case Builtin::Int: return "int";
        case Builtin::UInt: return "unsigned int";
        case Builtin::Long: return "long";
        case Builtin::ULong: return "unsigned long";
        case Builtin::LongLong: return "long long";
        case Builtin::ULongLong: return "unsigned long long";
        case Builtin::Int128: return "__int128";
        case Builtin::UInt128: return "unsigned __int128";
        case Builtin::Float16: return "_Float16";
        case Builtin::Float: return "float";
        case Builtin::Double: return "double";
        case Builtin::LongDouble: return "long double";
        case Builtin::Float128: return "__float128";
        case Builtin::BFloat16: return "__bf16";
        case Builtin::NullPtr: return "nullptr_t";  // as clang's record layouts spell it, like "_Bool"
        default: return "?";
    }
}

void put_quals(Buf* out, u32 quals) {
    bool any = false;
    if (quals & kQualConst) {
        put(out, "const");
        any = true;
    }
    if (quals & kQualVolatile) {
        if (any) put(out, " ");
        put(out, "volatile");
        any = true;
    }
    if (quals & kQualRestrict) {
        if (any) put(out, " ");
        put(out, "__restrict");
    }
}

// What a debugger calls a class or enum without a name: by the typedef or the variable it is declared with. Empty if there is
// none ("union { int a; float b; };" in a class).
Str debug_unnamed(Sema* s, u32 decl, u32 inst) {
    const Decl& d = s->p->decls.data[decl];
    if ((d.flags & kDeclTypedefName) && d.target != 0) return ident_text(s, d.target);
    const Str name = d.kind == DeclKind::Enum ? unnamed_enum_variable_name(s, decl) : unnamed_type_name(s, decl, inst);
    const bool numbered = name.len > 14 && name.data[14] == '$';  // (for a mangled name only)
    return numbered ? Str{} : name;
}

void put_debug_unnamed(Sema* s, Buf* out, u32 decl, u32 inst) {
    const Str name = debug_unnamed(s, decl, inst);
    put(out, name.len != 0 ? name : str_lit("<unnamed-tag>"));
}

// A character literal's quotes and what is between them, as clang writes it (CharacterLiteral::print).
static void put_character_literal(Buf* out, u32 value) {
    const char* escaped = nullptr;
    switch (value) {
        case '\'': escaped = "'\\''"; break;
        case '\\': escaped = "'\\\\'"; break;
        case '\a': escaped = "'\\a'"; break;
        case '\b': escaped = "'\\b'"; break;
        case '\f': escaped = "'\\f'"; break;
        case '\n': escaped = "'\\n'"; break;
        case '\r': escaped = "'\\r'"; break;
        case '\t': escaped = "'\\t'"; break;
        case '\v': escaped = "'\\v'"; break;
        default: break;
    }
    if (escaped != nullptr) {
        put(out, escaped);
        return;
    }
    char text[16] = {};
    const char* format = value >= 32 && value < 127 ? "'%c'" : value < 256 ? "'\\x%02x'" : value <= 0xffff ? "'\\u%04x'" : "'\\U%08x'";
    std::snprintf(text, sizeof(text), format, value);
    put(out, text);
}

// A character as a template argument, "'a'".
void put_debug_character(Buf* out, char ch) {
    const char* escaped = nullptr;
    switch (ch) {
        case '\'': escaped = "'\\''"; break;
        case '\\': escaped = "'\\\\'"; break;
        case '\a': escaped = "'\\a'"; break;
        case '\b': escaped = "'\\b'"; break;
        case '\f': escaped = "'\\f'"; break;
        case '\n': escaped = "'\\n'"; break;
        case '\r': escaped = "'\\r'"; break;
        case '\t': escaped = "'\\t'"; break;
        case '\v': escaped = "'\\v'"; break;
        default: break;
    }
    char text[8] = {};
    if (escaped == nullptr) std::snprintf(text, sizeof(text), ch >= 32 && ch < 127 ? "'%c'" : "'\\x%02x'", static_cast<unsigned>(static_cast<u8>(ch)));
    put(out, escaped != nullptr ? escaped : text);
}

// An object of a class given as a template argument, from its slots, as clang writes its value (APValue::printPretty):
// "{1, {2, true}}", bases then members. False for what is not followed: a union, an array, a bit-field, and the like.
static bool put_object_slots(Sema* s, Buf* out, QualType type, const Value* slots, u32 length, u32* at, u32 depth) {
    if (depth > 16) return false;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Record) {
        Why why = Why::None;
        const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
        if (layout == nullptr || layout->vbase_count != 0 || (layout->flags & (kLayoutPolymorphic | kLayoutVbptr | kLayoutUnion))) return false;
        put(out, "{");
        bool first = true;
        for (u32 i = 0; i < layout->base_count; ++i) {
            const BasePlace b = s->bases.data[layout->first_base + i];
            if (!first) put(out, ", ");
            first = false;
            if (!put_object_slots(s, out, type_record(s, b.decl, b.inst), slots, length, at, depth + 1)) return false;
        }
        if (layout->field_count == 0 && layout->base_count == 0) ++*at;  // (an empty class's one slot)
        for (u32 i = 0; i < layout->field_count; ++i) {
            const u32 field = s->field_decls.data[layout->first_field + i];
            if (s->field_offsets.data[layout->first_field + i] % 8 != 0) return false;
            if (!first) put(out, ", ");
            first = false;
            if (!put_object_slots(s, out, decl_type(s, field, layout->inst), slots, length, at, depth + 1)) return false;
        }
        put(out, "}");
        return true;
    }
    const bool scalar = c.kind == TypeKind::Builtin || c.kind == TypeKind::Enum;
    if ((!scalar && c.kind != TypeKind::Pointer) || *at >= length) return false;
    const Value v = slots[(*at)++];
    if (c.kind == TypeKind::Pointer) {
        const u32 var = constant_address_of_variable(s, v);
        if (var == 0) {
            if (v.object != 0 || v.bits != 0) return false;
            put(out, "nullptr");
            return true;
        }
        const u32 name = s->p->decls.data[var].name;
        if (name == 0 || name >= kNameSpecial) return false;
        put(out, "&");
        put(out, ident_text(s, name));
        return true;
    }
    if (v.object != 0) return false;
    if (c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool) {
        put(out, v.bits != 0 ? "true" : "false");
    } else if (c.kind == TypeKind::Builtin && (c.builtin == Builtin::Float || c.builtin == Builtin::Double || c.builtin == Builtin::LongDouble)) {
        double value = 0;
        std::memcpy(&value, &v.bits, sizeof(value));
        char digits[40] = {};
        std::snprintf(digits, sizeof(digits), "%e", value);
        put(out, digits);
    } else if (c.kind == TypeKind::Builtin && !builtin_is_integer(c.builtin)) {
        return false;
    } else if (!v.is_unsigned && value_signed(v) < 0) {
        put(out, "-");
        put_u64(out, 0 - static_cast<u64>(value_signed(v)));
    } else {
        put_u64(out, v.width == 64 || v.is_unsigned ? v.bits : static_cast<u64>(value_signed(v)));
    }
    return true;
}

// "&C::m" for a pointer to a data member: the argument has the member's place in C, not which it is. False where that
// does not say (a union's), or the class's layout is not known.
static bool put_data_member(Sema* s, Buf* out, const TArg& arg, const Type& type, u8 brief) {
    const Parser* p = s->p;
    const Type cls = canonical_type(s, type.b);
    Why why = Why::None;
    const RecordLayout* layout = type.kind == TypeKind::MemberPointer && cls.kind == TypeKind::Record ? layout_of(s, cls.a, cls.d, &why) : nullptr;
    if (layout == nullptr || (layout->flags & kLayoutUnion)) return false;
    for (u32 i = 0; i < layout->field_count; ++i) {
        const u32 field = s->field_decls.data[layout->first_field + i];
        const u32 name = p->decls.data[field].name;
        if (s->field_offsets.data[layout->first_field + i] != arg.value * 8 || name == 0 || name >= kNameSpecial) continue;
        put(out, "&");
        put_qualified(s, out, cls.a, cls.d, false, brief);
        put(out, "::");
        put(out, ident_text(s, name));
        return true;
    }
    return false;
}

// A template argument that is a value, in a name for the debugger. False: as for the other names.
bool put_debug_value(Sema* s, Buf* out, const TArg& arg, const Type& type) {
    if (arg.reserved == kArgFunction || arg.reserved == kArgVariable) {
        const QualType named = arg.reserved == kArgVariable ? decl_type(s, static_cast<u32>(arg.value), static_cast<u32>(arg.value >> 32)) : 0;
        const bool array = named != 0 && !is_unresolved(s, named) && canonical_type(s, named).kind == TypeKind::Array;
        if (!array && (type.kind == TypeKind::Pointer || type.kind == TypeKind::MemberPointer)) put(out, "&");
        put_qualified(s, out, static_cast<u32>(arg.value), static_cast<u32>(arg.value >> 32), false, kPrintDebug);
        return true;
    }
    if (arg.reserved == kArgMember) return put_data_member(s, out, arg, type, kPrintDebug);
    if (arg.reserved == kArgObject || arg.reserved == kArgParamObject) {  // (by its class: the value is a place in a table)
        put_type(s, out, arg.type, Str{}, kPrintDebug);
        put(out, "{...}");
        return true;
    }
    if (arg.reserved != 0) return false;
    if (type.kind == TypeKind::Pointer || type.kind == TypeKind::MemberPointer || (type.kind == TypeKind::Builtin && type.builtin == Builtin::NullPtr)) {
        if (arg.value != 0 && type.kind == TypeKind::Pointer) return false;
        put(out, "nullptr");
        return true;
    }
    Builtin b = type.kind == TypeKind::Builtin ? type.builtin : Builtin::Int;
    if (type.kind == TypeKind::Enum) {
        // The number, whether or not an enumerator has it.
        const u32 def = enum_definition_in(s, type.a, type.d);
        const QualType under = decl_type(s, def != 0 ? def : type.a, type.d);
        const Type ut = under != 0 && !is_unresolved(s, under) ? canonical_type(s, under) : Type{};
        b = ut.kind == TypeKind::Builtin ? ut.builtin : Builtin::Int;
    } else if (b == Builtin::Char || b == Builtin::SChar || b == Builtin::UChar) {
        put_debug_character(out, static_cast<char>(arg.value));
        return true;
    }
    if (builtin_is_signed(b) && static_cast<i64>(arg.value) < 0) {
        put(out, "-");
        put_u64(out, 0 - arg.value);
    } else {
        put_u64(out, arg.value);
    }
    return true;
}

// A template argument that is a value, as clang's TemplateArgument::print writes it.
void put_value(Sema* s, Buf* out, const TArg& arg, u8 brief) {
    const Parser* p = s->p;
    const Type c = arg.type != 0 ? canonical_type(s, arg.type) : Type{};
    if (brief == kPrintDebug && put_debug_value(s, out, arg, c)) return;
    if (arg.reserved == kArgFunction) {
        // "&Ns::Class::function", without the arguments of a function template's instance. (Clang
        // leaves out the "&" where the parameter is a reference, which the argument does not say.)
        const u32 fn = static_cast<u32>(arg.value);
        const u32 name = p->decls.data[fn].name;
        if (name != 0 && name < kNameSpecial) {
            put(out, "&");
            put_qualified(s, out, fn, static_cast<u32>(arg.value >> 32), false, false);
            return;
        }
    }
    if (arg.reserved == kArgMember && brief == 2 && put_data_member(s, out, arg, c, 2)) return;
    if (arg.reserved == kArgVariable) {
        // "&N" for a pointer's, the variable's name for a reference's.
        const u32 var = static_cast<u32>(arg.value);
        const u32 name = p->decls.data[var].name;
        if (name != 0 && name < kNameSpecial) {
            if (c.kind == TypeKind::Pointer) put(out, "&");
            put_qualified(s, out, var, static_cast<u32>(arg.value >> 32), false, false);
            return;
        }
    }
    if (brief == 2 && arg.reserved == 0 && (c.kind == TypeKind::Pointer || c.kind == TypeKind::MemberPointer || (c.kind == TypeKind::Builtin && c.builtin == Builtin::NullPtr))) {
        put(out, "nullptr");
        return;
    }
    if (brief == 2 && (arg.reserved == kArgObject || arg.reserved == kArgParamObject) && c.kind == TypeKind::Record) {
        // ("K{1, 2}"; "?" for one not followed, which no name is then composed with.)
        u32 length = 0;
        const Value* slots = constant_object_slots(s, static_cast<u32>(arg.value), &length);
        u32 at = 0;
        put_type(s, out, arg.type & ~kQualMask, Str{}, brief);
        if (slots == nullptr || !put_object_slots(s, out, arg.type, slots, length, &at, 0)) put(out, "?");
        return;
    }
    if (arg.reserved == kArgFloating && brief == 2) {
        // (As "%e" writes it: "2.500000e+00".)
        double value = 0;
        std::memcpy(&value, &arg.value, sizeof(value));
        char digits[40] = {};
        std::snprintf(digits, sizeof(digits), "%e", value);
        put(out, digits);
        return;
    }
    if (arg.reserved == kArgFloating) {
        // The fewest digits that say it, with a point or an exponent: "1.5F", "100.0".
        double value = 0;
        std::memcpy(&value, &arg.value, sizeof(value));
        const bool single = c.builtin == Builtin::Float;
        char digits[40] = {};
        for (int precision = 1; precision <= 17; ++precision) {
            std::snprintf(digits, sizeof(digits), "%.*g", precision, value);
            const double read = std::strtod(digits, nullptr);
            if (single ? static_cast<float>(read) == static_cast<float>(value) : read == value) break;
        }
        put(out, digits);
        if (std::strpbrk(digits, ".en") == nullptr) put(out, ".0");
        if (single) put(out, "F");
        return;
    }
    if (brief == 2 && arg.reserved == 0 && c.kind == TypeKind::Builtin) {
        const char* prefix = c.builtin == Builtin::WChar    ? "L"
                             : c.builtin == Builtin::Char8  ? "u8"
                             : c.builtin == Builtin::Char16 ? "u"
                             : c.builtin == Builtin::Char32 ? "U"
                             : c.builtin == Builtin::Char || c.builtin == Builtin::SChar || c.builtin == Builtin::UChar ? ""
                                                                                                                        : nullptr;
        if (prefix != nullptr) {
            const bool narrow = c.builtin == Builtin::Char || c.builtin == Builtin::SChar || c.builtin == Builtin::UChar || c.builtin == Builtin::Char8;
            put(out, prefix);
            put_character_literal(out, static_cast<u32>(arg.value & (narrow ? 0xffu : c.builtin == Builtin::Char32 ? 0xffffffffu : 0xffffu)));
            return;
        }
    }
    if (c.kind == TypeKind::Enum) {
        // The enumerator with that value, by its qualified name.
        u32 def = tag_definition(s, c.a);
        for (u32 e = def != 0 ? p->decls.data[def].first_child : 0; e != 0; e = p->decls.data[e].next) {
            if (p->decls.data[e].kind != DeclKind::Enumerator) continue;
            Value v = {};
            Why why = Why::None;
            if (!decl_value(s, e, c.d, &v, &why)) continue;
            u64 bits = v.width == 64 || v.is_unsigned ? v.bits : static_cast<u64>(value_signed(v));
            if (bits != arg.value) continue;
            // An unscoped enum's enumerators are named in the scope around the enum.
            bool scoped = (p->decls.data[def].flags & kDeclScoped) != 0;
            if (scoped) {
                put_qualified(s, out, def, c.d, false, false);
                put(out, "::");
            } else {
                Buf scope = buf_new(s);
                put_qualified(s, &scope, def, c.d, false, false);
                // Drop the enum's own name: everything after the last "::".
                u32 cut = scope.len;
                while (cut > 0 && !(cut >= 2 && scope.data[cut - 1] == ':' && scope.data[cut - 2] == ':')) --cut;
                put(out, Str{scope.data, cut});
            }
            put(out, ident_text(s, p->decls.data[e].name));
            return;
        }
        // No enumerator has the value: clang prints it as a number cast to the type.
        if (brief == 2) {
            put(out, "(");
            put_type(s, out, arg.type, Str{}, brief);
            put(out, ")");
        }
        if (brief == 2 && static_cast<i64>(arg.value) < 0) {
            put(out, "-");
            put_u64(out, 0 - arg.value);
        } else {
            put_u64(out, arg.value);
        }
        return;
    }
    if (c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool) {
        put(out, arg.value != 0 ? "true" : "false");
        return;
    }
    if (c.kind == TypeKind::Builtin && (c.builtin == Builtin::Char || c.builtin == Builtin::SChar || c.builtin == Builtin::UChar)) {
        char ch = static_cast<char>(arg.value);
        char text[8];
        if (ch == '\'') {
            std::snprintf(text, sizeof(text), "'\\''");
        } else if (ch == '\\') {
            std::snprintf(text, sizeof(text), "'\\\\'");
        } else if (ch >= 32 && ch < 127) {
            std::snprintf(text, sizeof(text), "'%c'", ch);
        } else {
            std::snprintf(text, sizeof(text), "'\\x%02X'", static_cast<unsigned>(static_cast<u8>(ch)));
        }
        put(out, text);
        return;
    }
    bool is_signed = c.kind != TypeKind::Builtin || builtin_is_signed(c.builtin) || arg.type == 0;
    if (is_signed && static_cast<i64>(arg.value) < 0) {
        put(out, "-");
        put_u64(out, 0 - arg.value);
    } else {
        put_u64(out, arg.value);
    }
}

void put_arg(Sema* s, Buf* out, const TArg& arg, u8 brief, bool* first) {
    if (arg.kind == ArgKind::Pack) {
        for (u32 i = 0; i < pack_count(arg); ++i) put_arg(s, out, s->targs.data[pack_first(arg) + i], brief, first);
        return;
    }
    if (!*first) put(out, brief == kPrintDebug ? "," : ", ");
    *first = false;
    switch (arg.kind) {
        case ArgKind::Type: put_type(s, out, arg.type, Str{}, brief); break;
        case ArgKind::Value: put_value(s, out, arg, brief); break;
        case ArgKind::Template: {
            u32 tmpl = static_cast<u32>(arg.value);
            u32 parent = static_cast<u32>(arg.value >> 32);
            const Decl& td = s->p->decls.data[tmpl];
            if (td.kind == DeclKind::TemplateTemplateParam || td.target == 0) {
                if (td.name != 0 && td.name < kNameSpecial) put(out, ident_text(s, td.name));
            } else {
                // The template's name, qualified as its class is but with no arguments.
                Buf name = buf_new(s);
                put_qualified(s, &name, td.target, parent, false, brief);
                put(out, text_of(&name));
            }
            break;
        }
        case ArgKind::ValueParam: {
            const Decl& pd = s->p->decls.data[static_cast<u32>(arg.value)];
            if (pd.name != 0 && pd.name < kNameSpecial) put(out, ident_text(s, pd.name));
            break;
        }
        case ArgKind::Expansion: {
            bool inner_first = true;
            put_arg(s, out, s->targs.data[arg.value], brief, &inner_first);
            put(out, "...");
            break;
        }
        default: put(out, "?"); break;
    }
}

// An expression as clang prints it back: the tokens, with spaces around binary operators, a
// class or enum in a qualifier with its keyword, and template parameters as their arguments.
void put_expression(Sema* s, Buf* out, u32 first, u32 end, u32 inst) {
    bool operand = false;  // the last token ended an operand
    for (u32 t = first; t < end; ++t) {
        const PpToken& tok = tok_at(s, t);
        bool binary = false;
        switch (tok.kind) {
            case Tok::Plus: case Tok::Minus: case Tok::Star: case Tok::Amp: binary = operand; break;
            case Tok::Slash: case Tok::Percent: case Tok::Less: case Tok::Greater: case Tok::LessEqual: case Tok::GreaterEqual:
            case Tok::EqualEqual: case Tok::ExclaimEqual: case Tok::AmpAmp: case Tok::PipePipe: case Tok::Pipe: case Tok::Caret:
            case Tok::LessLess: case Tok::GreaterGreater: case Tok::Question: case Tok::Colon:
                binary = true;
                break;
            default: break;
        }
        if (tok.kind == Tok::Less) {
            // A template argument list, not a comparison.
            u32 after = skip_template_args(s, t);
            if (after != 0 && after <= end + 1 && t > first && tok_at(s, t - 1).kind == Tok::Identifier) {
                put_written(s, out, t, after, inst, 1);
                t = after - 1;
                operand = true;
                continue;
            }
        }
        if (binary) {
            put(out, " ");
            Temp temp = temp_begin(&s->scratch);
            put(out, pp_spelling(s->p->pp, &s->scratch, tok));
            temp_end(temp);
            put(out, " ");
            operand = false;
            continue;
        }
        if (tok.kind == Tok::Comma) {
            put(out, ", ");
            operand = false;
            continue;
        }
        if (tok.kind == Tok::Identifier && tok.reserved == 0) {
            const char* keyword = qualifier_keyword(s, t, end);
            if (keyword != nullptr) {
                put(out, keyword);
                put(out, " ");
            }
        }
        put_written(s, out, t, t + 1, inst, 1);
        operand = tok.kind == Tok::Identifier || tok.kind == Tok::Number || tok.kind == Tok::RParen || tok.kind == Tok::RSquare ||
                  tok.kind == Tok::CharConstant;
        if (tok.kind == Tok::Identifier && tok.reserved != 0) {
            Kw k = kw_of(tok);
            operand = k == Kw::true_ || k == Kw::false_ || k == Kw::nullptr_ || k == Kw::this_;
        }
    }
}

// The arguments an explicit specialization is declared with, as clang prints them: each type as
// it is written there, each expression as it is written.
void put_written_args(Sema* s, Buf* out, u32 spec, u32 parent) {
    u32 less = s->p->decls.data[spec].tok + 1;
    u32 end = template_args_end(s, less);
    Env env = {parent, spec};
    bool first_arg = true;
    for (u32 t = less + 1; t < end;) {
        u32 first = t;
        for (; t < end; ++t) {
            Tok kind = tok_at(s, t).kind;
            if (kind == Tok::Comma) break;
            if (kind == Tok::LParen || kind == Tok::LSquare || kind == Tok::LBrace) {
                t = skip_group(s, t, end) - 1;
            } else if (kind == Tok::Less) {
                u32 after = skip_template_args(s, t);
                if (after != 0 && after <= end + 1 && after > t) t = after - 1;
            }
        }
        u32 stop = min_of(t, end);
        t = stop + 1;
        if (!first_arg) put(out, ", ");
        first_arg = false;
        if (s->p->targ_nodes.find(first) != nullptr) {
            put_expression(s, out, first, stop, parent);
            continue;
        }
        QualType type = read_type_id(s, first, stop, env);
        if (type != 0 && !is_unresolved(s, type)) {
            put_type(s, out, type, Str{}, false);
        } else {
            put_written(s, out, first, stop, parent, 1);
        }
    }
}

// A value or a type of a template argument as clang writes it in "__PRETTY_FUNCTION__": an integer of another type than int with
// its suffix or cast ("7U", "-9LL", "(short)3", "u8'a'"), a null pointer "nullptr". False if it would not be read back right.
static bool put_pretty_argument(Sema* s, Buf* out, const TArg& arg) {
    bool first = true;
    if (arg.kind != ArgKind::Value || arg.type == 0 || arg.reserved == kArgFunction || arg.reserved == kArgVariable || arg.reserved == kArgMember || arg.reserved == kArgObject || arg.reserved == kArgParamObject) {
        put_arg(s, out, arg, 2, &first);
        return true;
    }
    const Type c = canonical_type(s, arg.type);
    if (c.kind == TypeKind::Enum) {
        put_value(s, out, arg, 2);
        return true;
    }
    if (arg.reserved == 0 && (c.kind == TypeKind::Pointer || c.kind == TypeKind::MemberPointer || (c.kind == TypeKind::Builtin && c.builtin == Builtin::NullPtr))) {
        put(out, "nullptr");
        return true;
    }
    if (c.kind != TypeKind::Builtin) return false;
    const char* suffix = nullptr;
    const char* cast = nullptr;
    switch (c.builtin) {
        case Builtin::UInt: suffix = "U"; break;
        case Builtin::Long: suffix = "L"; break;
        case Builtin::ULong: suffix = "UL"; break;
        case Builtin::LongLong: suffix = "LL"; break;
        case Builtin::ULongLong: suffix = "ULL"; break;
        case Builtin::Short: cast = "(short)"; break;
        case Builtin::UShort: cast = "(unsigned short)"; break;
        case Builtin::SChar: cast = "(signed char)"; break;
        case Builtin::UChar: cast = "(unsigned char)"; break;
        default: break;
    }
    if (cast != nullptr) put(out, cast);
    put_value(s, out, arg, 2);
    if (suffix != nullptr) put(out, suffix);
    return true;
}

// The argument of a parameter of a deduced type, or each of its pack's.
static void put_typed_arg(Sema* s, Buf* out, const TArg& arg, bool* first) {
    if (arg.kind == ArgKind::Pack) {
        for (u32 i = 0; i < pack_count(arg); ++i) put_typed_arg(s, out, s->targs.data[pack_first(arg) + i], first);
        return;
    }
    if (!*first) put(out, ", ");
    *first = false;
    const u32 from = out->len;
    if (!put_pretty_argument(s, out, arg)) {
        out->len = from;
        bool alone = true;
        put_arg(s, out, arg, 2, &alone);
    }
}

// "<arguments>" of a specialization: trailing arguments that are their parameters' defaults
// are left out, as clang leaves them out. `own_name`: the specialization's own name, not a
// scope in another's; clang prints an explicit specialization's own name with the arguments
// its declaration writes.
void put_args(Sema* s, Buf* out, u32 inst, u8 brief, bool own_name) {
    const Inst in = s->insts.data[inst];
    u32 shown = in.arg_count;
    u32 cuts[8] = {};
    u32 cut_count = 0;
    if (!(in.flags & (kInstDependent | kInstRaw)) && brief != kPrintDebug) {
        // (Where a specialization's member is named, "A<5U>::m()", clang writes the arguments themselves; a type's name
        // is as its declaration writes them, "A<5u>".)
        u32 spec = own_name && !s->printing_function_class ? explicit_specialization_of(s, inst) : 0;
        // (A value is not written as the declaration has it: "C<3UL>" for one declared "C<3ul>".)
        for (u32 i = 0; spec != 0 && brief == 2 && i < in.arg_count; ++i) {
            if (s->targs.data[in.first_arg + i].kind != ArgKind::Type) spec = 0;
        }
        if (spec != 0) {
            put(out, "<");
            u32 start = out->len;
            put_written_args(s, out, spec, in.parent);
            // "< ::A>": clang keeps "<:" from reading as a digraph.
            if (out->len > start && out->data[start] == ':' && out->len < out->cap) {
                std::memmove(out->data + start + 1, out->data + start, out->len - start);
                out->data[start] = ' ';
                ++out->len;
            }
            put(out, out->len > 0 && out->data[out->len - 1] == '>' ? " >" : ">");
            return;
        }
        cut_count = shown_args(s, inst, &shown, cuts, 8);
    }
    put(out, "<");
    bool first = true;
    u32 params[32];  // plain-data-ok: template_params fills `count`
    const u32 count = brief == 2 ? template_params(s, in.tmpl, params, 32) : 0;
    const bool naming = s->printing_function_class;
    s->printing_function_class = false;  // (not the arguments' own classes)
    for (u32 i = 0; i < shown; ++i) {
        const TArg& arg = s->targs.data[in.first_arg + i];
        if (i < count && deduced_value_param(s, params[i])) {
            put_typed_arg(s, out, arg, &first);
        } else {
            put_arg(s, out, arg, brief, &first);
        }
    }
    if (cut_count != 0) {
        if (s->options.mark_defaulted_values != 0 && brief != 2) {
            // Each longer form clang may print, as an optional piece inside the one before.
            u32 from = shown;
            for (u32 c = 0; c < cut_count; ++c) {
                put(out, "`[");
                for (u32 i = from; i < cuts[c]; ++i) put_arg(s, out, s->targs.data[in.first_arg + i], brief, &first);
                from = cuts[c];
            }
            for (u32 c = 0; c < cut_count; ++c) put(out, "]`");
        } else {
            // The longest form whose last value was written where this was first named.
            u32 written = in.written != 0 ? in.written - 1u : 0;
            u32 upto = shown;
            for (u32 c = 0; c < cut_count; ++c) {
                if (cuts[c] <= written) upto = cuts[c];
            }
            for (u32 i = shown; i < upto; ++i) put_arg(s, out, s->targs.data[in.first_arg + i], brief, &first);
        }
    }
    s->printing_function_class = naming;
    bool close_space = out->len > 0 && out->data[out->len - 1] == '>';
    if (out->len > 1 && out->data[out->len - 1] == '`' && out->data[out->len - 2] == ']') close_space = false;
    put(out, close_space && brief != 2 ? " >" : ">");
}

// A name in a qualifier ("X::") that names a class: clang prints it with its keyword.
const char* qualifier_keyword(Sema* s, u32 tok, u32 end) {
    u32 n = tok + 1;
    if (n < end && tok_is(s, n, Tok::Less)) return nullptr;  // a specialization: no keyword
    if (n >= end || !tok_is(s, n, Tok::ColonColon)) return nullptr;
    u32 decl = s->p->tok_ref.data[tok];
    for (u32 steps = 0; decl != 0 && steps < 8; ++steps) {
        const Decl& d = s->p->decls.data[decl];
        if (d.kind == DeclKind::Enum) return "enum";
        if (d.kind != DeclKind::Class) return nullptr;
        if ((d.flags & kDeclHidden) && d.target != 0) {
            decl = d.target;
            continue;
        }
        u32 def = tag_definition(s, decl);
        return class_keyword(s, def != 0 ? def : decl);
    }
    return nullptr;
}

// The tokens of a type as written, as clang prints them: ", " between template arguments,
// "> >" for nested lists, a class in a qualifier with its keyword ("N::struct A::B"), and a
// template parameter as the argument it stands for in `inst`.
void put_written(Sema* s, Buf* out, u32 first, u32 end, u32 inst, u32 depth) {
    bool space = false;
    for (u32 t = first; t < end;) {
        const PpToken& tok = tok_at(s, t);
        if (tok.kind == Tok::Identifier && tok.reserved == 0) {
            u32 decl = s->p->tok_ref.data[t];
            if (decl != 0 && inst != 0 && is_template_param(s->p->decls.data[decl].kind)) {
                TArg arg = {};
                if (find_binding(s, inst, decl, &arg) && (arg.kind == ArgKind::Type || arg.kind == ArgKind::Value || arg.kind == ArgKind::Pack)) {
                    if (space) put(out, " ");
                    bool first_arg = true;
                    if (arg.kind == ArgKind::Value && arg.type != 0 && canonical_type(s, arg.type).kind == TypeKind::Enum) {
                        // clang prints the expression it put in the parameter's place: a cast
                        // of the value, written as a character if the enum is one byte.
                        const Type et = canonical_type(s, arg.type);
                        u32 def = enum_definition_in(s, et.a, et.d);
                        QualType under = decl_type(s, def != 0 ? def : et.a, et.d);
                        put(out, "(");
                        put_type(s, out, arg.type, Str{}, true);
                        put(out, ")");
                        TArg plain = arg;
                        plain.type = under != 0 && !is_unresolved(s, under) ? canonical(s, under) : 0;
                        put_value(s, out, plain, 0);
                    } else {
                        put_arg(s, out, arg, depth != 0, &first_arg);
                    }
                    space = true;
                    ++t;
                    // A pack's "..." is part of what was just printed.
                    if (arg.kind == ArgKind::Pack && t < end && tok_is(s, t, Tok::Ellipsis)) ++t;
                    continue;
                }
            }
            const char* keyword = qualifier_keyword(s, t, end);
            if (keyword != nullptr) {
                if (space) put(out, " ");
                put(out, keyword);
                space = true;
            }
            if (decl != 0 && s->p->decls.data[decl].kind == DeclKind::Class && (s->p->decls.data[decl].flags & kDeclHidden) &&
                s->p->decls.data[decl].target != 0 && !(t + 1 < end && tok_is(s, t + 1, Tok::Less))) {
                // A class template's own name inside itself: clang prints the specialization.
                u32 cls = s->p->decls.data[decl].target;
                u32 self = (s->p->decls.data[cls].flags & (kDeclTemplated | kDeclSpecialization)) ? inst_of_pattern(s, cls, inst) : 0;
                if (self != 0) {
                    if (space) put(out, " ");
                    put(out, ident_text(s, tok.ident));
                    put_args(s, out, self, true, false);
                    space = true;
                    ++t;
                    continue;
                }
            }
        }
        if (tok.kind == Tok::Less) {
            u32 after = skip_template_args(s, t);
            u32 inner_end = template_args_end(s, t);
            if (after != 0 && depth < 16) {
                put(out, "<");
                u32 start = out->len;
                // Each argument: an expression is spaced as clang prints one.
                for (u32 a = t + 1; a < inner_end;) {
                    u32 arg_first = a;
                    for (; a < inner_end; ++a) {
                        Tok kind = tok_at(s, a).kind;
                        if (kind == Tok::Comma) break;
                        if (kind == Tok::LParen || kind == Tok::LSquare || kind == Tok::LBrace) {
                            a = skip_group(s, a, inner_end) - 1;
                        } else if (kind == Tok::Less) {
                            u32 inner_after = skip_template_args(s, a);
                            if (inner_after != 0 && inner_after <= inner_end + 1 && inner_after > a) a = inner_after - 1;
                        }
                    }
                    u32 arg_end = min_of(a, inner_end);
                    a = arg_end + 1;
                    if (arg_first != t + 1) put(out, ", ");
                    if (s->p->targ_nodes.find(arg_first) != nullptr) {
                        put_expression(s, out, arg_first, arg_end, inst);
                    } else {
                        put_written(s, out, arg_first, arg_end, inst, depth + 1);
                    }
                }
                // "< ::A>": clang keeps "<:" from reading as a digraph.
                if (out->len > start && out->data[start] == ':' && out->len < out->cap) {
                    std::memmove(out->data + start + 1, out->data + start, out->len - start);
                    out->data[start] = ' ';
                    ++out->len;
                }
                put(out, out->len > 0 && out->data[out->len - 1] == '>' ? " >" : ">");
                t = after;
                space = false;
                continue;
            }
        }
        if (tok.kind == Tok::Comma) {
            put(out, ", ");
            space = false;
            ++t;
            continue;
        }
        bool word = tok.kind == Tok::Identifier || tok.kind == Tok::Number;
        if (space && word) put(out, " ");
        if (tok.kind == Tok::Star || tok.kind == Tok::Amp || tok.kind == Tok::AmpAmp) put(out, " ");
        if (kw_of(tok) == Kw::bool_) {
            put(out, "_Bool");  // a type's name here, which clang's layout dump spells the C way
        } else {
            Temp temp = temp_begin(&s->scratch);
            put(out, pp_spelling(s->p->pp, &s->scratch, tok));
            temp_end(temp);
        }
        space = word;
        ++t;
    }
}

void put_unresolved(Sema* s, Buf* out, u32 tok) {
    // The name as written, up to the end of its last component.
    u32 end = written_name_end(s, tok);
    if (end == tok) {
        put(out, "<unresolved>");
        return;
    }
    put_written(s, out, tok, end, 0, 0);
}

// "*", "&" or "C::*", its qualifiers and the declarator, in parentheses if `inner` is an
// array or a function; then the type it applies to.
void put_wrapped(Sema* s, Buf* out, QualType inner, Str declarator, Str op, u32 quals, u8 brief) {
    Buf d = buf_new(s);
    const Type& it = type_of(s, inner);
    bool parens = it.kind == TypeKind::Array || it.kind == TypeKind::Function;
    if (parens) put(&d, "(");
    put(&d, op);
    put_quals(&d, quals);
    if (declarator.len != 0) {
        // (An array's bound follows the qualifier: "int *const[2]".)
        if (quals != 0 && declarator.data[0] != '[') put(&d, " ");
        put(&d, declarator);
    }
    if (parens) put(&d, ")");
    put_type(s, out, inner, text_of(&d), brief);
}

void put_type_inner(Sema* s, Buf* out, QualType t, Str declarator, u8 brief);

// A type's name. One that holds itself many times at each of many levels ("Foo<A, A, A, ...>" with each A the same
// of the level below, ten levels deep) is not printed whole: its text would be longer than the buffer, and it would
// take longer than anyone waits for. After four thousand types in one name, nothing more is added.
void put_type(Sema* s, Buf* out, QualType t, Str declarator, u8 brief) {
    const bool top = !s->print_limited;
    if (top) {
        s->print_limited = true;
        s->print_budget = 1 << 12;
    } else if (s->print_budget == 0) {
        return;
    } else {
        --s->print_budget;
    }
    put_type_inner(s, out, t, declarator, brief);
    if (top) s->print_limited = false;
}

void put_type_inner(Sema* s, Buf* out, QualType t, Str declarator, u8 brief) {
    const Type ty = type_of(s, t);
    u32 quals = qt_quals(t);
    switch (ty.kind) {
        case TypeKind::Pointer: put_wrapped(s, out, ty.a, declarator, str_lit("*"), quals, brief); return;
        case TypeKind::LValueRef: put_wrapped(s, out, ty.a, declarator, str_lit("&"), 0, brief); return;
        case TypeKind::RValueRef: put_wrapped(s, out, ty.a, declarator, str_lit("&&"), 0, brief); return;
        case TypeKind::MemberPointer: {
            Buf op = buf_new(s);
            const Type cls = canonical_type(s, ty.b);
            if (cls.kind == TypeKind::Record) {
                put_qualified(s, &op, cls.a, cls.d, false, brief == kPrintDebug || brief == 2 ? brief : 0);
            } else {
                put(&op, "?");
            }
            put(&op, "::*");
            put_wrapped(s, out, ty.a, declarator, text_of(&op), quals, brief);
            return;
        }
        case TypeKind::Array: {
            Buf d = buf_new(s);
            put(&d, declarator);
            put(&d, "[");
            if (ty.flags & kTypeVariable) {
                put(&d, "*");  // (as C writes a variable-length array with no bound named)
            } else if (!(ty.flags & kTypeIncomplete)) {
                put_u64(&d, ty.b);
            }
            put(&d, "]");
            put_type(s, out, ty.a | quals, text_of(&d), brief);
            return;
        }
        case TypeKind::Function: {
            Buf d = buf_new(s);
            put(&d, declarator);
            put(&d, "(");
            for (u32 i = 0; i < ty.c; ++i) {
                if (i != 0) put(&d, ", ");
                put_type(s, &d, s->type_lists.data[ty.b + i], Str{}, brief);
            }
            if (ty.flags & kTypeVariadic) put(&d, ty.c != 0 ? ", ..." : "...");
            if (ty.c == 0 && !(ty.flags & kTypeVariadic) && brief < 2) put(&d, "void");
            put(&d, ")");
            if (ty.flags & kTypeConst) put(&d, " const");
            if (ty.flags & kTypeVolatile) put(&d, " volatile");
            if (ty.flags & kTypeRefLValue) put(&d, " &");
            if (ty.flags & kTypeRefRValue) put(&d, " &&");
            if (brief == kPrintDebug && (ty.flags & kTypeVectorcall)) put(&d, " __attribute__((vectorcall))");
            if (brief >= 2 && (ty.flags & kTypeNoexcept)) put(&d, " noexcept");
            put_type(s, out, ty.a, text_of(&d), brief);
            return;
        }
        default: break;
    }
    // (A vector's qualifiers are printed after it, as clang prints a type under an attribute.)
    if (quals != 0 && ty.kind != TypeKind::Vector) {
        put_quals(out, quals);
        put(out, " ");
    }
    switch (ty.kind) {
        case TypeKind::Builtin:
            // (C++'s spellings, for a function's name as __PRETTY_FUNCTION__ has it.)
            if (brief >= 2 && ty.builtin == Builtin::Bool) {
                put(out, "bool");
            } else if (brief >= 2 && ty.builtin == Builtin::NullPtr) {
                put(out, "std::nullptr_t");
            } else {
                put(out, builtin_name(ty.builtin));
            }
            break;
        case TypeKind::Record: put_record_name(s, out, ty.a, ty.d, true, brief); break;
        case TypeKind::Enum: {
            u32 def = enum_definition_in(s, ty.a, ty.d);
            if (brief == 0) put(out, "enum ");
            put_qualified(s, out, def != 0 ? def : ty.a, ty.d, false, brief);
            break;
        }
        case TypeKind::Typedef: put_qualified(s, out, ty.a, ty.d, false, brief); break;
        case TypeKind::Complex:
            put(out, "_Complex ");
            put_type(s, out, ty.a, Str{}, brief);
            if (quals != 0) {
                put(out, " ");
                put_quals(out, quals);
            }
            break;
        case TypeKind::Vector: {
            // A GNU vector, as clang spells one: the element count is of its size in bytes.
            u64 element = 0;
            u32 align = 0;
            Why why = Why::None;
            if (!sema_size_align(s, ty.a, &element, &align, &why) || element == 0) element = 1;
            put(out, "__attribute__((__vector_size__(");
            put_u64(out, ty.b / element);
            put(out, " * sizeof(");
            put_type(s, out, ty.a, Str{}, brief);
            put(out, ")))) ");
            put_type(s, out, ty.a, Str{}, brief);
            if (quals != 0) {
                put(out, " ");
                put_quals(out, quals);
            }
            break;
        }
        case TypeKind::Unresolved: put_unresolved(s, out, ty.b); break;
        case TypeKind::Closure:
            put(out, brief == kPrintDebug ? "`lambda at " : "(lambda at ");
            put_place(s, out, s->p->nodes.data[ty.a].tok);
            put(out, brief == kPrintDebug ? "'" : ")");
            break;
        case TypeKind::Param: {
            const Decl& pd = s->p->decls.data[ty.a];
            if (pd.name != 0 && pd.name < kNameSpecial) put(out, ident_text(s, pd.name));
            break;
        }
        case TypeKind::PackExpansion:
            put_type(s, out, ty.a, Str{}, brief);
            put(out, "...");
            break;
        case TypeKind::Written: {
            Kw k = kw_at(s, ty.b);
            if (k == Kw::class_ || k == Kw::struct_ || k == Kw::union_ || k == Kw::interface_ || k == Kw::enum_) {
                // "struct X", "enum E", or for an unnamed one "struct (unnamed struct at ...)".
                const char* word = k == Kw::class_ ? "class" : k == Kw::struct_ ? "struct" : k == Kw::union_ ? "union" : k == Kw::enum_ ? "enum" : "__interface";
                put(out, word);
                put(out, " ");
                u32 at = ty.b + 1;
                if (k == Kw::enum_ && (kw_at(s, at) == Kw::class_ || kw_at(s, at) == Kw::struct_)) ++at;
                while (at < ty.c) {
                    Kw a = kw_at(s, at);
                    if (a == Kw::declspec || a == Kw::attribute || a == Kw::alignas_ || (tok_is(s, at, Tok::LSquare) && tok_is(s, at + 1, Tok::LSquare))) {
                        at = skip_attribute(s, at, ty.c);
                    } else {
                        break;
                    }
                }
                u32 name_end = at;
                while (name_end < ty.c && !tok_is(s, name_end, Tok::LBrace) && !tok_is(s, name_end, Tok::Colon) &&
                       !(tok_at(s, name_end).kind == Tok::Identifier && tok_at(s, name_end).reserved == 0 && name_end > at &&
                         !tok_is(s, name_end - 1, Tok::ColonColon))) {
                    if (tok_is(s, name_end, Tok::Less)) {
                        u32 after = skip_template_args(s, name_end);
                        name_end = after != 0 ? after : name_end + 1;
                        continue;
                    }
                    ++name_end;
                }
                if (name_end > at) {
                    put_written(s, out, at, name_end, ty.d, 0);
                } else {
                    put(out, "(unnamed ");
                    put(out, word);
                    put(out, " at ");
                    put_place(s, out, ty.b);
                    put(out, ")");
                }
            } else {
                put_written(s, out, ty.b, ty.c, ty.d, 0);
            }
            break;
        }
        default: put(out, "?"); break;
    }
    if (declarator.len != 0) {
        if (declarator.data[0] != '[') put(out, " ");
        put(out, declarator);
    }
}

// ---- cl.exe's names -------------------------------------------------------------------------
//
// __FUNCSIG__ as cl.exe writes it (tools/funcsig/funcsig.cpp is what it was read from):
// "struct N::T &__cdecl N::T::operator +=(const struct N::T &)". Two styles of a type: in a
// parameter or a result, "const int *" and "void (__cdecl *)(int)"; among template arguments,
// "const int*" and "void(__cdecl *)(int)". Nothing for what is not followed (false).

bool cl_type(Sema* s, Buf* out, QualType t, Str declarator, bool in_args, u32 depth);
bool cl_args(Sema* s, Buf* out, u32 inst, const TArg* args, u32 count, bool function, u32 depth);
bool cl_scoped_name(Sema* s, Buf* out, u32 decl, u32 inst, u32 depth);

const char* cl_builtin(Builtin b) {
    switch (b) {
        case Builtin::Bool: return "bool";
        case Builtin::LongLong: return "__int64";
        case Builtin::ULongLong: return "unsigned __int64";
        case Builtin::NullPtr: return "nullptr";
        case Builtin::Int128:
        case Builtin::UInt128:
        case Builtin::Float16:
        case Builtin::Float128:
        case Builtin::BFloat16: return nullptr;
        default: return builtin_name(b);
    }
}

// "(int,float,...)", "(void)".
bool cl_parameters(Sema* s, Buf* out, const Type& fn, u32 depth) {
    put(out, "(");
    for (u32 i = 0; i < fn.c; ++i) {
        if (i != 0) put(out, ",");
        if (!cl_type(s, out, s->type_lists.data[fn.b + i], Str{}, false, depth)) return false;
    }
    if (fn.flags & kTypeVariadic) put(out, fn.c != 0 ? ",..." : "...");
    else if (fn.c == 0) put(out, "void");
    put(out, ")");
    return true;
}

// What follows a function's parameters.
void cl_function_qualifiers(Buf* out, u16 flags) {
    if (flags & kTypeConst) put(out, " const");
    if (flags & kTypeVolatile) put(out, " volatile");
    if (flags & kTypeRefLValue) put(out, " &");
    if (flags & kTypeRefRValue) put(out, " &&");
    if (flags & kTypeNoexcept) put(out, " noexcept");
}

const char* cl_convention(u16 flags) { return (flags & kTypeVectorcall) ? "__vectorcall" : "__cdecl"; }

// A type, around `declarator` ("*", "(__cdecl *)", "[3]" come from the levels outside).
bool cl_type(Sema* s, Buf* out, QualType t, Str declarator, bool in_args, u32 depth) {
    if (t == 0 || depth > 16) return false;
    QualType c = canonical(s, t);
    u32 quals = qt_quals(c);
    const Type ty = type_of(s, c);
    switch (ty.kind) {
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef:
        case TypeKind::MemberPointer: {
            const Type to = canonical_type(s, ty.a);
            Buf d = buf_new(s);
            bool wrapped = to.kind == TypeKind::Function || to.kind == TypeKind::Array;
            if (wrapped) put(&d, "(");
            if (to.kind == TypeKind::Function) {
                put(&d, cl_convention(to.flags));
                put(&d, " ");
            }
            if (ty.kind == TypeKind::MemberPointer) {
                const Type cls = canonical_type(s, ty.b);
                if (cls.kind != TypeKind::Record || !cl_scoped_name(s, &d, cls.a, cls.d, depth + 1)) return false;
                put(&d, "::* ");
            } else {
                put(&d, ty.kind == TypeKind::Pointer ? "*" : ty.kind == TypeKind::LValueRef ? "&" : "&&");
            }
            if (quals & kQualConst) put(&d, "const ");
            if (quals & kQualVolatile) put(&d, "volatile ");
            put(&d, declarator);
            if (wrapped) put(&d, ")");
            return cl_type(s, out, ty.a, text_of(&d), in_args, depth + 1);
        }
        case TypeKind::Array: {
            if (ty.flags & (kTypeIncomplete | kTypeVariable)) return false;
            Buf d = buf_new(s);
            put(&d, declarator);
            put(&d, "[");
            put_u64(&d, ty.b);
            put(&d, "]");
            return cl_type(s, out, ty.a | quals, text_of(&d), in_args, depth + 1);
        }
        case TypeKind::Function: {
            Buf d = buf_new(s);
            put(&d, declarator);
            if (!cl_parameters(s, &d, ty, depth + 1)) return false;
            cl_function_qualifiers(&d, ty.flags);
            Buf result = buf_new(s);
            if (!cl_type(s, &result, ty.a, Str{}, in_args, depth + 1)) return false;
            put(out, text_of(&result));
            if (!in_args) put(out, " ");
            put(out, text_of(&d));
            return true;
        }
        default: break;
    }
    if (quals & kQualConst) put(out, "const ");
    if (quals & kQualVolatile) put(out, "volatile ");
    if (ty.kind == TypeKind::Builtin) {
        const char* name = cl_builtin(ty.builtin);
        if (name == nullptr) return false;
        put(out, name);
    } else if (ty.kind == TypeKind::Record) {
        u32 named = keyword_decl(s, ty.a, ty.d);
        put(out, class_keyword(s, named));
        put(out, " ");
        bool is_spec = ty.d != 0 && s->insts.data[ty.d].tmpl != 0 && s->p->decls.data[s->insts.data[ty.d].tmpl].target == ty.a;
        if (!cl_scoped_name(s, out, is_spec ? ty.a : named, ty.d, depth + 1)) return false;
    } else if (ty.kind == TypeKind::Enum) {
        u32 def = enum_definition_in(s, ty.a, ty.d);
        put(out, "enum ");
        if (!cl_scoped_name(s, out, def != 0 ? def : ty.a, ty.d, depth + 1)) return false;
    } else {
        return false;
    }
    if (declarator.len != 0) {
        // "const int *const ", "int (&)[3]", and among template arguments "const int*".
        if (!in_args && declarator.data[0] != '[') put(out, " ");
        put(out, declarator);
    }
    return true;
}

// A template argument that is a value: a number in hexadecimal, "true", an enumerator.
// `declared`: its parameter's type, for an argument that does not say its own.
bool cl_value(Sema* s, Buf* out, TArg arg, QualType declared) {
    if (arg.type == 0) arg.type = declared;
    const Type c = arg.type != 0 ? canonical_type(s, arg.type) : Type{};
    if (arg.reserved & kArgFunction) return false;
    if (c.kind == TypeKind::Enum) {
        Buf name = buf_new(s);
        put_value(s, &name, arg, 0);
        if (name.len == 0 || (name.data[0] >= '0' && name.data[0] <= '9') || name.data[0] == '-') return false;
        put(out, text_of(&name));
        return true;
    }
    if (c.kind != TypeKind::Builtin) return false;
    if (c.builtin == Builtin::Bool) {
        put(out, arg.value != 0 ? "true" : "false");
        return true;
    }
    u64 value = arg.value;
    if (c.builtin == Builtin::Char || c.builtin == Builtin::SChar || c.builtin == Builtin::UChar) value &= 0xff;
    char text[24];
    std::snprintf(text, sizeof(text), "0x%llx", static_cast<unsigned long long>(value));
    put(out, text);
    return true;
}

bool cl_arg(Sema* s, Buf* out, const TArg& arg, QualType declared, u32 depth, bool* first) {
    if (arg.kind == ArgKind::Pack) {
        // (An empty pack after other arguments leaves its comma: "pack_values<int,>".)
        if (pack_count(arg) == 0 && !*first) put(out, ",");
        for (u32 i = 0; i < pack_count(arg); ++i) {
            if (!cl_arg(s, out, s->targs.data[pack_first(arg) + i], declared, depth, first)) return false;
        }
        return true;
    }
    if (!*first) put(out, ",");
    *first = false;
    if (arg.kind == ArgKind::Type) return cl_type(s, out, arg.type, Str{}, true, depth);
    if (arg.kind == ArgKind::Value) return cl_value(s, out, arg, declared);
    if (arg.kind == ArgKind::Template) {
        u32 tmpl = static_cast<u32>(arg.value);
        const Decl& td = s->p->decls.data[tmpl];
        if (td.kind == DeclKind::TemplateTemplateParam || td.target == 0) return false;
        put(out, class_keyword(s, td.target));
        put(out, " ");
        return cl_scoped_name(s, out, td.target, static_cast<u32>(arg.value >> 32), depth + 1);
    }
    return false;
}

// "<int,struct S>". A class's list that ends in another's closes "> >"; a function's does not.
bool cl_args(Sema* s, Buf* out, u32 inst, const TArg* args, u32 count, bool function, u32 depth) {
    u32 params[16];  // plain-data-ok: template_params fills `named`
    u32 named = template_params(s, s->insts.data[inst].tmpl, params, 16);
    put(out, "<");
    bool first = true;
    for (u32 i = 0; i < count; ++i) {
        QualType declared = i < named && s->p->decls.data[params[i]].kind == DeclKind::TemplateValueParam ? decl_type(s, params[i], inst) : 0;
        if (!cl_arg(s, out, args[i], declared, depth, &first)) return false;
    }
    put(out, !function && out->len > 0 && out->data[out->len - 1] == '>' ? " >" : ">");
    return true;
}

// A class's or enum's name with the scopes around it, a specialization's with its arguments:
// "N::W<struct S>", "`anonymous-namespace'::Hidden".
bool cl_scoped_name(Sema* s, Buf* out, u32 decl, u32 inst, u32 depth) {
    const Parser* p = s->p;
    if (depth > 16) return false;
    NamePart parts[32];  // plain-data-ok: filled below up to `count`
    u32 count = 0;
    u32 self_inst = 0;
    u32 around = inst;
    u32 start = decl;
    if (inst != 0) {
        const Inst& in = s->insts.data[inst];
        if (in.tmpl != 0 && p->decls.data[in.tmpl].kind == DeclKind::ClassTemplate && (p->decls.data[in.tmpl].target == decl || in.tmpl == decl)) {
            self_inst = inst;
            around = in.parent;
            start = in.tmpl;
        }
    }
    for (u32 sc = p->decls.data[start].scope; sc > 1;) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind == ScopeKind::Redirect || scope.kind == ScopeKind::TemplateParams) {
            sc = scope.parent;
            continue;
        }
        if (scope.kind == ScopeKind::Function || scope.kind == ScopeKind::Block || count == 32) return false;
        u32 owner = scope.owner;
        if (scope.kind == ScopeKind::Namespace) {
            parts[count++] = NamePart{owner, 0};
            sc = scope.parent;
            continue;
        }
        if (scope.kind == ScopeKind::Class) {
            const Decl& c = p->decls.data[owner];
            u32 spec = (c.flags & (kDeclTemplated | kDeclSpecialization)) ? inst_of_pattern(s, owner, around) : 0;
            if (spec != 0) {
                const Inst& in = s->insts.data[spec];
                parts[count++] = NamePart{p->decls.data[in.tmpl].target, spec};
                around = in.parent;
                sc = p->decls.data[in.tmpl].scope;
                continue;
            }
            if ((c.flags & kDeclTemplated) || c.name == 0 || c.name >= kNameSpecial) return false;
            parts[count++] = NamePart{owner, 0};
            sc = c.scope;
            continue;
        }
        sc = scope.parent;
    }
    for (u32 i = count; i-- > 0;) {
        const Decl& part = p->decls.data[parts[i].decl];
        if (part.kind == DeclKind::Namespace && (part.name == kNameAnonNamespace || part.name == 0)) {
            put(out, "`anonymous-namespace'");
        } else if (part.name != 0 && part.name < kNameSpecial) {
            put(out, ident_text(s, part.name));
            if (parts[i].inst != 0) {
                const Inst& in = s->insts.data[parts[i].inst];
                if ((in.flags & (kInstDependent | kInstRaw)) || !cl_args(s, out, parts[i].inst, s->targs.data + in.first_arg, in.arg_count, false, depth + 1)) return false;
            }
        } else {
            return false;
        }
        put(out, "::");
    }
    const Decl& d = p->decls.data[decl];
    if (d.name == 0 || d.name >= kNameSpecial) return false;
    put(out, ident_text(s, d.name));
    if (self_inst != 0) {
        const Inst& in = s->insts.data[self_inst];
        if ((in.flags & (kInstDependent | kInstRaw)) || !cl_args(s, out, self_inst, s->targs.data + in.first_arg, in.arg_count, false, depth + 1)) return false;
    }
    return true;
}

// ---- layouts --------------------------------------------------------------------------------

void put_offset(Arena* out, u64 offset, u32 indent) {
    char text[32];
    std::snprintf(text, sizeof(text), "%10llu | ", static_cast<unsigned long long>(offset));
    put(out, text);
    for (u32 i = 0; i < indent; ++i) put(out, "  ");
}

void put_no_offset(Arena* out, u32 indent) {
    put(out, "           | ");
    for (u32 i = 0; i < indent; ++i) put(out, "  ");
}

void put_simple_name(Sema* s, Arena* out, u32 def) {
    const Decl& d = s->p->decls.data[def];
    if (d.name != 0 && d.name < kNameSpecial) {
        put(out, ident_text(s, d.name));
    } else {
        Temp temp = temp_begin(&s->scratch);
        Buf b = buf_new(s);
        put(&b, "(unnamed at ");
        put_place(s, &b, d.tok);
        put(&b, ")");
        put(out, text_of(&b));
        temp_end(temp);
    }
}

void print_record(Sema* s, Arena* out, u32 decl, u32 inst, u64 offset, u32 indent, Str description, bool size_info, bool vbases, bool later,
                 u32 depth) {
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, decl, inst, &why);
    if (layout == nullptr || depth > 64) return;
    u32 def = layout->decl;
    u32 member_inst = layout->inst;
    put_offset(out, offset, indent);
    {
        Temp temp = temp_begin(&s->scratch);
        Buf name = buf_new(s);
        put_record_name(s, &name, decl, inst, later, false);
        put(out, text_of(&name));
        temp_end(temp);
    }
    if (description.data != nullptr) {
        put(out, " ");
        put(out, description);
    }
    if (layout->flags & kLayoutEmpty) put(out, " (empty)");
    put(out, "\n");
    ++indent;
    if (layout->flags & kLayoutOwnVfptr) {
        put_offset(out, offset, indent);
        put(out, "(");
        put_simple_name(s, out, def);
        put(out, " vftable pointer)\n");
    }
    // Non-virtual bases by offset.
    u32 nv = layout->base_count - layout->vbase_count;
    BasePlace sorted[64];  // plain-data-ok: filled below up to `nv`
    if (nv > 64) nv = 64;
    for (u32 i = 0; i < nv; ++i) sorted[i] = s->bases.data[layout->first_base + i];
    for (u32 i = 1; i < nv; ++i) {
        BasePlace x = sorted[i];
        u32 j = i;
        while (j > 0 && sorted[j - 1].offset > x.offset) {
            sorted[j] = sorted[j - 1];
            --j;
        }
        sorted[j] = x;
    }
    Entity primary = layout->primary_base;
    for (u32 i = 0; i < nv; ++i) {
        bool is_primary = sorted[i].decl == primary.decl && sorted[i].inst == primary.inst;
        Str desc = is_primary ? str_lit("(primary base)") : str_lit("(base)");
        print_record(s, out, sorted[i].decl, sorted[i].inst, offset + sorted[i].offset, indent, desc, false, false, true, depth + 1);
    }
    layout = layout_of(s, decl, inst, &why);
    if ((layout->flags & kLayoutVbptr) && layout->shared_vbptr_base.decl == 0) {
        put_offset(out, offset + layout->vbptr_offset, indent);
        put(out, "(");
        put_simple_name(s, out, def);
        put(out, " vbtable pointer)\n");
    }
    const Parser* p = s->p;
    u32 field_count = layout->field_count;
    u32 first_field = layout->first_field;
    for (u32 i = 0; i < field_count; ++i) {
        u32 field = s->field_decls.data[first_field + i];
        u64 bits = s->field_offsets.data[first_field + i];
        u64 field_offset = offset + bits / 8;
        const Decl& fd = p->decls.data[field];
        QualType type = fd.kind == DeclKind::Field ? decl_type(s, field, member_inst) : type_record(s, tag_key(s, field), member_inst);
        const Type c = canonical_type(s, type);
        Str field_name = str_lit("");
        if (fd.kind == DeclKind::Field && fd.name != 0 && fd.name < kNameSpecial) field_name = ident_text(s, fd.name);
        if (c.kind == TypeKind::Record) {
            print_record(s, out, c.a, c.d, field_offset, indent, field_name, false, true, true, depth + 1);
            continue;
        }
        const DeclSyntax* sx = syntax_or_null(s, field);
        bool bitfield = fd.kind == DeclKind::Field && sx != nullptr && sx->extra != 0;
        if (bitfield) {
            Value v = {};
            Why bit_why = Why::None;
            eval_number_node(s, sx->extra, Env{member_inst, field}, &v, &bit_why);
            char field_text[40];
            u64 begin = bits % 8;
            if (v.bits == 0) {
                std::snprintf(field_text, sizeof(field_text), "%llu:-", static_cast<unsigned long long>(field_offset));
            } else {
                std::snprintf(field_text, sizeof(field_text), "%llu:%llu-%llu", static_cast<unsigned long long>(field_offset),
                              static_cast<unsigned long long>(begin), static_cast<unsigned long long>(begin + v.bits - 1));
            }
            char text[56];
            std::snprintf(text, sizeof(text), "%10s | ", field_text);
            put(out, text);
            for (u32 k = 0; k < indent; ++k) put(out, "  ");
        } else {
            put_offset(out, field_offset, indent);
        }
        Temp temp = temp_begin(&s->scratch);
        Buf type_text = buf_new(s);
        put_type(s, &type_text, type, Str{}, false);
        put(out, text_of(&type_text));
        temp_end(temp);
        put(out, " ");
        put(out, field_name);
        put(out, "\n");
    }
    layout = layout_of(s, decl, inst, &why);
    if (vbases) {
        for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
            const BasePlace vb = s->bases.data[layout->first_base + i];
            if (vb.vtordisp) {
                put_offset(out, offset + vb.offset - 4, indent);
                put(out, "(vtordisp for vbase ");
                u32 vb_def = 0;
                u32 vb_inst = 0;
                Why vb_why = Why::None;
                put_simple_name(s, out, class_pattern(s, vb.decl, vb.inst, &vb_def, &vb_inst, &vb_why) ? vb_def : vb.decl);
                put(out, ")\n");
            }
            print_record(s, out, vb.decl, vb.inst, offset + vb.offset, indent, str_lit("(virtual base)"), false, false, true, depth + 1);
        }
    }
    if (!size_info) return;
    put_no_offset(out, indent - 1);
    put(out, "[sizeof=");
    put_u64(out, layout->size);
    put(out, ", align=");
    put_u64(out, layout->align);
    put(out, ",\n");
    put_no_offset(out, indent - 1);
    put(out, " nvsize=");
    put_u64(out, layout->nv_size);
    put(out, ", nvalign=");
    put_u64(out, layout->align);
    put(out, "]\n");
}

void put_not_laid_out(Sema* s, Arena* arena, Why why, u32 decl, u32 inst, bool named) {
    put(arena, "*** Not laid out ");
    put(arena, why_name(why));
    put(arena, " ");
    if (named) {
        Temp temp = temp_begin(&s->scratch);
        Buf name = buf_new(s);
        put_record_name(s, &name, decl, inst, false, false);
        put(arena, text_of(&name));
        temp_end(temp);
    }
    put(arena, "\n");
}

}  // namespace

const char* sema_class_keyword(Sema* s, u32 def) { return class_keyword(s, def); }

void trace_not_laid_out(Sema* s, u32 def, u32 inst, u32 member, Why why) {
    Arena* out = s->options.trace;
    const Parser* p = s->p;
    Temp temp = temp_begin(&s->scratch);
    Buf b = buf_new(s);
    put(&b, why_name(why));
    put(&b, ": ");
    bool is_spec = inst != 0 && s->insts.data[inst].pattern == def;
    put_record_name(s, &b, is_spec ? p->decls.data[s->insts.data[inst].tmpl].target : tag_key(s, def), inst, false, false);
    if (member != 0) {
        const Decl& md = p->decls.data[member];
        put(&b, md.kind == DeclKind::Function ? " method " : " member ");
        if (md.name != 0 && md.name < kNameSpecial) put(&b, ident_text(s, md.name));
        put(&b, " at ");
        put_place(s, &b, md.tok);
    } else {
        put(&b, " (a base or an override)");
        put(&b, " at ");
        put_place(s, &b, p->decls.data[def].tok);
    }
    put(&b, "\n");
    put(out, text_of(&b));
    temp_end(temp);
}

void sema_print_type(Sema* s, QualType t, Arena* out) {
    Temp temp = temp_begin(&s->scratch);
    Buf b = buf_new(s);
    put_type(s, &b, t, Str{}, false);
    put(out, text_of(&b));
    temp_end(temp);
}

// __FUNCSIG__ of function `fn` in instance `inst` (0: no template's), as cl.exe writes it.
// Empty for a function this does not follow: a lambda's, one declared in a function, a member of
// a class template's partial specialization.
static Str cl_function_text(Sema* s, u32 fn, u32 inst, bool name_only, Arena* arena) {
    const Parser* p = s->p;
    if (fn == 0) return Str{};
    const Decl& d = p->decls.data[fn];
    if (d.kind != DeclKind::Function || d.name == 0 || (d.flags & (kDeclLambda | kDeclLocal))) return Str{};
    QualType type = decl_type(s, fn, inst);
    Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function) return Str{};
    // (The parameters as declared, where the type has them so: "const int *const " keeps the
    // parameter's own const, which the canonical function type drops.)
    const Type written = type_of(s, type);
    if (written.kind == TypeKind::Function && written.c == ft.c) ft.b = written.b;
    Temp temp = temp_begin(&s->scratch);
    Buf out = buf_new(s);
    Buf name = buf_new(s);
    bool ok = true;
    bool structor = d.name == kNameConstructor || d.name == kNameDestructor;
    // The function's own instance, where it is a template's: its arguments follow its name.
    const Inst* own = nullptr;
    u32 around = inst;
    if (inst != 0) {
        const Inst& in = s->insts.data[inst];
        if (in.tmpl != 0 && p->decls.data[in.tmpl].kind == DeclKind::FunctionTemplate) {
            if (in.flags & (kInstDependent | kInstRaw)) ok = false;
            own = &in;
            around = in.parent;
        }
    }
    // The scopes around it: a class as a type's name is written, and namespaces.
    u32 scope = own != nullptr ? p->decls.data[own->tmpl].scope : d.scope;
    while (scope > 1 && (p->scopes.data[scope].kind == ScopeKind::TemplateParams || p->scopes.data[scope].kind == ScopeKind::Redirect)) scope = p->scopes.data[scope].parent;
    if (ok && scope > 1) {
        const Scope& sc = p->scopes.data[scope];
        if (sc.kind == ScopeKind::Class) {
            const Decl& c = p->decls.data[sc.owner];
            u32 spec = (c.flags & (kDeclTemplated | kDeclSpecialization)) ? inst_of_pattern(s, sc.owner, around) : 0;
            if (spec != 0) {
                ok = cl_scoped_name(s, &name, p->decls.data[s->insts.data[spec].tmpl].target, spec, 0);
            } else {
                ok = !(c.flags & kDeclTemplated) && cl_scoped_name(s, &name, sc.owner, 0, 0);
            }
            put(&name, "::");
        } else if (sc.kind == ScopeKind::Namespace) {
            u32 chain[32] = {};
            u32 count = 0;
            for (u32 n = scope; n > 1 && ok; n = p->scopes.data[n].parent) {
                if (p->scopes.data[n].kind != ScopeKind::Namespace) continue;
                if (count == 32) ok = false;
                else chain[count++] = p->scopes.data[n].owner;
            }
            for (u32 i = count; i-- > 0;) {
                const Decl& ns = p->decls.data[chain[i]];
                put(&name, ns.name == 0 || ns.name == kNameAnonNamespace ? str_lit("`anonymous-namespace'") : ident_text(s, ns.name));
                put(&name, "::");
            }
        } else {
            ok = false;
        }
    }
    bool conversion = d.name == kNameConversion;
    if (structor) {
        u32 sc = p->scopes.data[scope].kind == ScopeKind::Class ? p->scopes.data[scope].owner : 0;
        if (d.name == kNameDestructor) put(&name, "~");
        if (sc != 0 && p->decls.data[sc].name != 0 && p->decls.data[sc].name < kNameSpecial) put(&name, ident_text(s, p->decls.data[sc].name));
        else ok = false;
    } else if (conversion) {
        put(&name, "operator ");
        ok = ok && cl_type(s, &name, conversion_target(s, fn, inst), Str{}, false, 0);
    } else if (d.name >= kNameSpecial) {
        const char* text = d.name == kNameOperatorCall        ? "()"
                           : d.name == kNameOperatorSubscript ? "[]"
                           : d.name == kNameOperatorNew       ? "new"
                           : d.name == kNameOperatorDelete    ? "delete"
                           : d.name >= kNameOperatorTok && d.name < kNameOperatorTok + static_cast<u32>(Tok::Count) ? operator_spelling(static_cast<Tok>(d.name - kNameOperatorTok))
                                                                                                                   : nullptr;
        if (text != nullptr) {
            put(&name, "operator ");
            put(&name, text[0] == ' ' ? text + 1 : text);
        } else {
            ok = false;
        }
    } else {
        put(&name, ident_text(s, d.name));
    }
    if (ok && !name_only && own != nullptr && !conversion && !structor) ok = cl_args(s, &name, inst, s->targs.data + own->first_bind, own->bind_count, true, 0);
    // The result, which a constructor, a destructor and a conversion have none of. A deduced
    // one is written as declared, "auto" or "decltype(auto)"; a trailing one as its type.
    if (ok && !name_only && !structor && !conversion) {
        const DeclSyntax* sx = syntax_or_null(s, fn);
        bool placeholder = false;
        bool decltype_auto = false;
        bool plain = true;  // "auto" with no cv-qualifier, constraint or declarator operator
        bool trailing = false;
        for (u32 t = sx != nullptr ? sx->spec_first : 0; sx != nullptr && t != 0 && t < sx->spec_end; ++t) {
            Kw kw = kw_at(s, t);
            placeholder = placeholder || kw == Kw::auto_;
            decltype_auto = decltype_auto || kw == Kw::decltype_;
            if (kw == Kw::const_ || kw == Kw::volatile_ || (kw == Kw::auto_ && t > sx->spec_first && tok_at(s, t - 1).kind == Tok::Identifier && kw_at(s, t - 1) == Kw::none))
                plain = false;
        }
        for (u32 t = d.tok; sx != nullptr && placeholder && t + 1 < sx->decl_end; ++t) {
            // (The arrow of "f() -> int", which follows the parameters or their qualifiers.)
            Kw kw = kw_at(s, t);
            trailing = trailing || ((tok_is(s, t, Tok::RParen) || tok_is(s, t, Tok::Amp) || tok_is(s, t, Tok::AmpAmp) || kw == Kw::const_ || kw == Kw::noexcept_) &&
                                    tok_is(s, t + 1, Tok::Arrow));
        }
        for (u32 t = sx != nullptr ? sx->spec_end : 0; sx != nullptr && t != 0 && t < d.tok; ++t)
            plain = plain && !(tok_is(s, t, Tok::Star) || tok_is(s, t, Tok::Amp) || tok_is(s, t, Tok::AmpAmp));
        if (placeholder && !trailing) {
            if (decltype_auto) put(&out, "decltype(auto) ");
            else if (plain) put(&out, "auto ");
            else ok = false;
        } else {
            ok = cl_type(s, &out, ft.a, Str{}, false, 0);
            if (ok && out.len != 0 && out.data[out.len - 1] != '*' && out.data[out.len - 1] != '&') put(&out, " ");
        }
    }
    if (!name_only) {
        put(&out, cl_convention(ft.flags));
        put(&out, " ");
    }
    put(&out, text_of(&name));
    if (!name_only) {
        ok = ok && cl_parameters(s, &out, ft, 0);
        cl_function_qualifiers(&out, ft.flags);
    }
    Str result = {};
    ok = ok && out.len < out.cap;
    u32 len = out.len;
    const char* data = out.data;
    // (The text is on the scratch arena, which `arena` may be: then it is copied above what was
    // built, and all of it is the caller's to release.)
    if (ok) {
        char* at = static_cast<char*>(arena_push(arena, len, 1));
        std::memcpy(at, data, len);
        result = Str{at, len};
    }
    if (!ok || arena != &s->scratch) temp_end(temp);
    return result;
}

Str cl_function_signature(Sema* s, u32 fn, u32 inst, Arena* arena) { return cl_function_text(s, fn, inst, false, arena); }

Str cl_function_full_name(Sema* s, u32 fn, u32 inst, Arena* arena) { return cl_function_text(s, fn, inst, true, arena); }

u32 sema_print_type_cxx(Sema* s, QualType t, char* out, u32 cap) {
    Temp temp = temp_begin(&s->scratch);
    Buf b = buf_new(s);
    put_type(s, &b, t, Str{}, 2);
    u32 len = b.len < cap ? b.len : cap;
    std::memcpy(out, b.data, len);
    temp_end(temp);
    return len;
}

u32 sema_print_converted_to(Sema* s, QualType t, char* out, u32 cap) {
    const Type c = canonical_type(s, t);
    const u32 name = c.kind == TypeKind::Record ? s->p->decls.data[c.a].name : 0;
    if (name == 0 || name >= kNameSpecial) return sema_print_type_cxx(s, t, out, cap);
    const Str text = ident_text(s, name);
    const u32 len = text.len < cap ? static_cast<u32>(text.len) : cap;
    std::memcpy(out, text.data, len);
    return len;
}

// Whether a template's parameter is a value one of a deduced type ("auto V"): clang writes its argument with what its
// type is (TemplateParameterList::shouldIncludeTypeForArgument).
bool deduced_value_param(Sema* s, u32 param) {
    if (param == 0 || s->p->decls.data[param].kind != DeclKind::TemplateValueParam) return false;
    // (Also the "auto" of "decltype(auto)", which is in the parentheses.)
    const DeclSyntax* sx = syntax_or_null(s, param);
    for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok != 0 && tok < sx->spec_end; ++tok) {
        if (kw_at(s, tok) == Kw::auto_) return true;
    }
    return false;
}

u32 sema_print_template_argument_cxx(Sema* s, const TArg& arg, bool typed, char* out, u32 cap) {
    Temp temp = temp_begin(&s->scratch);
    Buf b = buf_new(s);
    bool ok = true;
    if (arg.kind == ArgKind::Pack) {
        put(&b, str_lit("<"));
        for (u32 i = 0; i < pack_count(arg) && ok; ++i) {
            if (i != 0) put(&b, str_lit(", "));
            const TArg& one = s->targs.data[pack_first(arg) + i];
            bool alone = true;
            if (typed) {
                ok = put_pretty_argument(s, &b, one);
            } else {
                put_arg(s, &b, one, 2, &alone);
            }
        }
        put(&b, str_lit(">"));
    } else if (typed) {
        ok = put_pretty_argument(s, &b, arg);
    } else {
        bool alone = true;
        put_arg(s, &b, arg, 2, &alone);
    }
    u32 len = ok ? (b.len < cap ? b.len : cap) : 0;
    std::memcpy(out, b.data, len);
    temp_end(temp);
    return len;
}

u32 sema_print_debug_name(Sema* s, QualType t, char* out, u32 cap) {
    Temp temp = temp_begin(&s->scratch);
    Buf b = buf_new(s);
    const Type ty = canonical_type(s, t);
    const u32 def = tag_definition(s, ty.a);
    u32 args = 0;
    if (ty.kind == TypeKind::Record && ty.d != 0) {
        const Inst& in = s->insts.data[ty.d];
        if (in.tmpl != 0 && s->p->decls.data[in.tmpl].target == ty.a) args = ty.d;
    }
    const u32 name = s->p->decls.data[ty.a].name;
    if (name != 0 && name < kNameSpecial) {
        put(&b, ident_text(s, name));
        if (args != 0) put_args(s, &b, args, kPrintDebug, false);
    } else {
        put(&b, debug_unnamed(s, def != 0 ? def : ty.a, ty.d));
    }
    u32 len = min_of(b.len, cap);
    std::memcpy(out, b.data, len);
    temp_end(temp);
    return len;
}

u32 sema_print_type_to(Sema* s, QualType t, char* out, u32 cap) {
    Temp temp = temp_begin(&s->scratch);
    Buf b = buf_new(s);
    put_type(s, &b, t, Str{}, false);
    u32 len = b.len < cap ? b.len : cap;
    std::memcpy(out, b.data, len);
    temp_end(temp);
    return len;
}

u32 sema_print_declarator_to(Sema* s, QualType t, Str declarator, char* out, u32 cap) {
    Temp temp = temp_begin(&s->scratch);
    Buf b = buf_new(s);
    put_type(s, &b, t, declarator, 0);
    u32 len = b.len < cap ? b.len : cap;
    std::memcpy(out, b.data, len);
    temp_end(temp);
    return len;
}

Str sema_print_typedefs(Sema* s, Arena* arena) {
    u64 start = arena->pos;
    const Parser* p = s->p;
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Typedef || d.name == 0 || d.name >= kNameSpecial) continue;
        // One inside a template stands for another type in each instance: "*".
        bool known = !decl_is_dependent(s, decl);
        QualType type = known ? decl_type(s, decl, 0) : 0;
        if (known && (type == 0 || is_unresolved(s, type))) continue;
        Temp temp = temp_begin(&s->scratch);
        Buf b = buf_new(s);
        if (known) {
            put_qualified(s, &b, decl, 0, false, false);
        } else {
            put(&b, ident_text(s, d.name));
        }
        put(&b, "\t");
        if (known) {
            put_type(s, &b, canonical(s, type), Str{}, false);
        } else {
            put(&b, "*");
        }
        put(&b, "\n");
        put(arena, text_of(&b));
        temp_end(temp);
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

Str sema_print_layouts(Sema* s, Arena* arena) {
    u64 start = arena->pos;
    const Parser* p = s->p;
    // The counts are of this dump.
    s->stats.records = 0;
    s->stats.laid_out = 0;
    s->stats.instance_records = 0;
    s->stats.instance_laid_out = 0;
    std::memset(s->stats.not_laid_out, 0, sizeof(s->stats.not_laid_out));
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Class || !(d.flags & kDeclDefinition) || (d.flags & kDeclHidden)) continue;
        if (decl_is_dependent(s, decl) || ((d.flags & kDeclSpecialization) && !is_explicit_specialization(s, decl))) {
            // clang lays out only what it instantiates. A class inside a function template has
            // a plain name when it is: say which ones there are, so they can be told apart.
            if (!(d.flags & (kDeclTemplated | kDeclSpecialization))) {
                put(arena, "*** Not laid out in-template ");
                Temp temp = temp_begin(&s->scratch);
                Buf name = buf_new(s);
                put_record_name(s, &name, decl, 0, false, false);
                put(arena, text_of(&name));
                temp_end(temp);
                put(arena, "\n");
            }
            continue;
        }
        Why why = Why::Template;
        const RecordLayout* layout = sema_layout(s, decl, &why);
        if (layout != nullptr && layout->inst != 0) continue;  // an explicit specialization or inside one: with the instances below
        ++s->stats.records;
        if (layout == nullptr) {
            bool is_spec = (d.flags & kDeclSpecialization) != 0;
            if (is_spec && specialization_inst(s, decl) != 0) {
                --s->stats.records;  // listed with the instances
                continue;
            }
            bool outside = false;
            if (!is_spec && owner_inst(s, decl, 0, &outside) != 0) {
                --s->stats.records;
                continue;
            }
            ++s->stats.not_laid_out[static_cast<u32>(why)];
            put_not_laid_out(s, arena, why, decl, 0, !is_spec);
            continue;
        }
        ++s->stats.laid_out;
        put(arena, "\n*** Dumping AST Record Layout\n");
        print_record(s, arena, decl, 0, 0, 0, Str{}, true, true, false, 0);
    }
    // The records of instances: each class whose definition something needed. Laying one out
    // can need more, which join the end of the list.
    for (u32 i = 0; i < s->completed.count; ++i) {
        Entity e = s->completed.data[i];
        ++s->stats.instance_records;
        Why why = Why::None;
        const RecordLayout* layout = layout_of(s, e.decl, e.inst, &why);
        if (layout == nullptr) {
            ++s->stats.not_laid_out[static_cast<u32>(why)];
            put_not_laid_out(s, arena, why, e.decl, e.inst, true);
            continue;
        }
        ++s->stats.instance_laid_out;
        put(arena, "\n*** Dumping AST Record Layout\n");
        print_record(s, arena, e.decl, e.inst, 0, 0, Str{}, true, true, false, 0);
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

}  // namespace uc
