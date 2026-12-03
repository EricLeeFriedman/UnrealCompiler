// Types and record layouts written as clang writes them, for checking against
// -fdump-record-layouts-complete.
#include <cstdio>
#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

namespace {

// A line of text being built. Types are printed inside out, each level into its own Buf, so
// nothing is built on an arena another level is writing to.
struct Buf {
    char data[2048];
    u32 len;
};

void put(Buf* b, Str s) {
    u64 n = min_of<u64>(s.len, sizeof(b->data) - b->len);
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

// The name of a class, enum or typedef with the scopes around it, as clang prints it: inline
// namespaces and anonymous structs and unions left out, and nothing for a class inside a
// function.
void put_qualified(Sema* s, Buf* out, u32 decl, bool later) {
    const Parser* p = s->p;
    u32 parts[64];  // plain-data-ok: filled below up to `count`
    u32 count = 0;
    for (u32 sc = p->decls.data[decl].scope; sc > 1 && count < 64;) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind == ScopeKind::Redirect || scope.kind == ScopeKind::TemplateParams) {
            sc = scope.parent;
            continue;
        }
        if (scope.kind == ScopeKind::Function || scope.kind == ScopeKind::Block) break;
        u32 owner = scope.owner;
        if (scope.kind == ScopeKind::Namespace) {
            if (!(p->decls.data[owner].flags & kDeclInline)) parts[count++] = owner;
            sc = scope.parent;
            continue;
        }
        if (scope.kind == ScopeKind::Class) {
            // An unnamed class is left out of the names of what is inside it.
            const Decl& c = p->decls.data[owner];
            if (!(c.kind == DeclKind::Class && c.name == 0)) parts[count++] = owner;
            sc = c.scope;
            continue;
        }
        sc = scope.parent;
    }
    for (u32 i = count; i-- > 0;) {
        const Decl& part = p->decls.data[parts[i]];
        if (part.kind == DeclKind::Namespace) {
            if (part.name == kNameAnonNamespace || part.name == 0) {
                put(out, "(anonymous namespace)");
            } else {
                put(out, ident_text(s, part.name));
            }
        } else if (part.name != 0 && part.name < kNameSpecial) {
            put(out, ident_text(s, part.name));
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
    } else if (later && d.kind == DeclKind::Class && (d.flags & kDeclTypedefName)) {
        // "typedef struct { ... } X;": once the typedef is seen, the struct goes by its name.
        put(out, ident_text(s, d.target));
    } else {
        bool anonymous = later && d.kind == DeclKind::Class && d.reserved == kClassAnonymousMember;
        put(out, anonymous ? "(anonymous at " : "(unnamed at ");
        put_place(s, out, d.tok);
        put(out, ")");
    }
}

const char* class_keyword(Sema* s, u32 def) {
    const Decl& d = s->p->decls.data[def];
    if (d.flags & kDeclUnion) return "union";
    const DeclSyntax* sx = syntax_or_null(s, def);
    if (sx != nullptr && sx->spec_first != 0) {
        Kw k = kw_at(s, sx->spec_first);
        if (k == Kw::class_) return "class";
        if (k == Kw::interface_) return "__interface";
    }
    return "struct";
}

// later: printed after the class's definition is complete, when an anonymous member is known
// to be one and a typedef may have named an unnamed class.
void put_record_name(Sema* s, Buf* out, u32 decl, bool later) {
    u32 def = tag_definition(s, decl);
    u32 named = def != 0 ? def : decl;
    const Decl& d = s->p->decls.data[named];
    if (!(later && d.name == 0 && (d.flags & kDeclTypedefName))) {
        put(out, class_keyword(s, named));
        put(out, " ");
    }
    put_qualified(s, out, named, later);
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
        case Builtin::NullPtr: return "std::nullptr_t";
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

// A name in a qualifier ("X::") that names a class: clang prints it with its keyword.
const char* qualifier_keyword(Sema* s, u32 tok, u32 end) {
    u32 n = tok + 1;
    if (n < end && tok_is(s, n, Tok::Less)) return nullptr;  // a specialization: no keyword
    if (n >= end || !tok_is(s, n, Tok::ColonColon)) return nullptr;
    u32 decl = s->p->tok_ref.data[tok];
    for (u32 steps = 0; decl != 0 && steps < 8; ++steps) {
        const Decl& d = s->p->decls.data[decl];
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
// "> >" for nested lists, and a class in a qualifier with its keyword ("N::struct A::B").
void put_written(Sema* s, Buf* out, u32 first, u32 end, u32 depth) {
    bool space = false;
    for (u32 t = first; t < end;) {
        const PpToken& tok = tok_at(s, t);
        if (tok.kind == Tok::Identifier && tok.reserved == 0) {
            const char* keyword = qualifier_keyword(s, t, end);
            if (keyword != nullptr) {
                if (space) put(out, " ");
                put(out, keyword);
                space = true;
            }
        }
        if (tok.kind == Tok::Less) {
            u32 after = skip_template_args(s, t);
            if (after != 0 && depth < 16) {
                u32 inner_end = after;
                if (after > t + 1 && tok_is(s, after - 1, Tok::Greater)) inner_end = after - 1;
                put(out, "<");
                put_written(s, out, t + 1, inner_end, depth + 1);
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
        Temp temp = temp_begin(&s->scratch);
        put(out, pp_spelling(s->p->pp, &s->scratch, tok));
        temp_end(temp);
        space = word;
        ++t;
    }
}

void put_unresolved(Sema* s, Buf* out, u32 tok) {
    // The name as written, up to the end of its last component.
    u32 end = tok;
    u32 limit = s->p->toks.count;
    if (end < limit && tok_is(s, end, Tok::ColonColon)) ++end;
    while (end < limit) {
        if (kw_at(s, end) == Kw::template_) ++end;
        if (end >= limit || tok_at(s, end).kind != Tok::Identifier) break;
        ++end;
        if (end < limit && tok_is(s, end, Tok::Less)) {
            u32 after = skip_template_args(s, end);
            if (after == 0) break;
            end = after;
        }
        if (end < limit && tok_is(s, end, Tok::ColonColon)) {
            ++end;
            continue;
        }
        break;
    }
    if (end == tok) {
        put(out, "<unresolved>");
        return;
    }
    put_written(s, out, tok, end, 0);
}

void put_type(Sema* s, Buf* out, QualType t, Str declarator);

// "*", "&" or "C::*", its qualifiers and the declarator, in parentheses if `inner` is an
// array or a function; then the type it applies to.
void put_wrapped(Sema* s, Buf* out, QualType inner, Str declarator, Str op, u32 quals) {
    Buf d;  // plain-data-ok: only data[0, len) is read
    d.len = 0;
    const Type& it = type_of(s, inner);
    bool parens = it.kind == TypeKind::Array || it.kind == TypeKind::Function;
    if (parens) put(&d, "(");
    put(&d, op);
    put_quals(&d, quals);
    if (declarator.len != 0) {
        if (quals != 0) put(&d, " ");
        put(&d, declarator);
    }
    if (parens) put(&d, ")");
    put_type(s, out, inner, text_of(&d));
}

void put_type(Sema* s, Buf* out, QualType t, Str declarator) {
    const Type& ty = type_of(s, t);
    u32 quals = qt_quals(t);
    switch (ty.kind) {
        case TypeKind::Pointer: put_wrapped(s, out, ty.a, declarator, str_lit("*"), quals); return;
        case TypeKind::LValueRef: put_wrapped(s, out, ty.a, declarator, str_lit("&"), 0); return;
        case TypeKind::RValueRef: put_wrapped(s, out, ty.a, declarator, str_lit("&&"), 0); return;
        case TypeKind::MemberPointer: {
            Buf op;  // plain-data-ok: only data[0, len) is read
            op.len = 0;
            const Type& cls = canonical_type(s, ty.b);
            if (cls.kind == TypeKind::Record) {
                u32 def = tag_definition(s, cls.a);
                put_qualified(s, &op, def != 0 ? def : cls.a, false);
            } else {
                put(&op, "?");
            }
            put(&op, "::*");
            put_wrapped(s, out, ty.a, declarator, text_of(&op), quals);
            return;
        }
        case TypeKind::Array: {
            Buf d;  // plain-data-ok: only data[0, len) is read
            d.len = 0;
            put(&d, declarator);
            put(&d, "[");
            if (!(ty.flags & kTypeIncomplete)) put_u64(&d, ty.b);
            put(&d, "]");
            put_type(s, out, ty.a | quals, text_of(&d));
            return;
        }
        case TypeKind::Function: {
            Buf d;  // plain-data-ok: only data[0, len) is read
            d.len = 0;
            put(&d, declarator);
            put(&d, "(");
            for (u32 i = 0; i < ty.c; ++i) {
                if (i != 0) put(&d, ", ");
                put_type(s, &d, s->type_lists.data[ty.b + i], Str{});
            }
            if (ty.flags & kTypeVariadic) put(&d, ty.c != 0 ? ", ..." : "...");
            if (ty.c == 0 && !(ty.flags & kTypeVariadic)) put(&d, "void");
            put(&d, ")");
            if (ty.flags & kTypeConst) put(&d, " const");
            if (ty.flags & kTypeVolatile) put(&d, " volatile");
            if (ty.flags & kTypeRefLValue) put(&d, " &");
            if (ty.flags & kTypeRefRValue) put(&d, " &&");
            put_type(s, out, ty.a, text_of(&d));
            return;
        }
        default: break;
    }
    if (quals != 0) {
        put_quals(out, quals);
        put(out, " ");
    }
    switch (ty.kind) {
        case TypeKind::Builtin: put(out, builtin_name(ty.builtin)); break;
        case TypeKind::Record: put_record_name(s, out, ty.a, true); break;
        case TypeKind::Enum: put_qualified(s, out, ty.a, false); break;
        case TypeKind::Typedef: put_qualified(s, out, ty.a, false); break;
        case TypeKind::Vector: put(out, "<vector>"); break;
        case TypeKind::Unresolved: put_unresolved(s, out, ty.b); break;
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
                    put_written(s, out, at, name_end, 0);
                } else {
                    put(out, "(unnamed ");
                    put(out, word);
                    put(out, " at ");
                    put_place(s, out, ty.b);
                    put(out, ")");
                }
            } else {
                put_written(s, out, ty.b, ty.c, 0);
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
        Buf b;  // plain-data-ok: only data[0, len) is read
        b.len = 0;
        put(&b, "(unnamed at ");
        put_place(s, &b, d.tok);
        put(&b, ")");
        put(out, text_of(&b));
    }
}

void dump_record(Sema* s, Arena* out, u32 def, u64 offset, u32 indent, Str description, bool size_info, bool vbases, bool later,
                 u32 depth) {
    Why why = Why::None;
    const RecordLayout* layout = sema_layout(s, def, &why);
    if (layout == nullptr || depth > 64) return;
    put_offset(out, offset, indent);
    Buf name;  // plain-data-ok: only data[0, len) is read
    name.len = 0;
    put_record_name(s, &name, def, later);
    put(out, text_of(&name));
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
    for (u32 i = 0; i < nv; ++i) {
        Str desc = sorted[i].decl == layout->primary_base ? str_lit("(primary base)") : str_lit("(base)");
        dump_record(s, out, sorted[i].decl, offset + sorted[i].offset, indent, desc, false, false, true, depth + 1);
    }
    if ((layout->flags & kLayoutVbptr) && layout->shared_vbptr_base == 0) {
        put_offset(out, offset + layout->vbptr_offset, indent);
        put(out, "(");
        put_simple_name(s, out, def);
        put(out, " vbtable pointer)\n");
    }
    const Parser* p = s->p;
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        u64 bits = s->field_offsets.data[layout->first_field + i];
        u64 field_offset = offset + bits / 8;
        const Decl& fd = p->decls.data[field];
        QualType type = fd.kind == DeclKind::Field ? sema_decl_type(s, field) : type_record(s, tag_key(s, field));
        const Type& c = canonical_type(s, type);
        Str field_name = str_lit("");
        if (fd.kind == DeclKind::Field && fd.name != 0 && fd.name < kNameSpecial) field_name = ident_text(s, fd.name);
        if (c.kind == TypeKind::Record) {
            u32 rec = tag_definition(s, c.a);
            dump_record(s, out, rec, field_offset, indent, field_name, false, true, true, depth + 1);
            continue;
        }
        const DeclSyntax* sx = syntax_or_null(s, field);
        bool bitfield = fd.kind == DeclKind::Field && sx != nullptr && sx->extra != 0;
        if (bitfield) {
            Value v = {};
            eval_node(s, sx->extra, &v);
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
        Buf type_text;  // plain-data-ok: only data[0, len) is read
        type_text.len = 0;
        put_type(s, &type_text, type, Str{});
        put(out, text_of(&type_text));
        put(out, " ");
        put(out, field_name);
        put(out, "\n");
    }
    if (vbases) {
        for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
            const BasePlace& vb = s->bases.data[layout->first_base + i];
            if (vb.vtordisp) {
                put_offset(out, offset + vb.offset - 4, indent);
                put(out, "(vtordisp for vbase ");
                put_simple_name(s, out, vb.decl);
                put(out, ")\n");
            }
            dump_record(s, out, vb.decl, offset + vb.offset, indent, str_lit("(virtual base)"), false, false, true, depth + 1);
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

}  // namespace

void sema_print_type(Sema* s, QualType t, Arena* out) {
    Buf b;  // plain-data-ok: only data[0, len) is read
    b.len = 0;
    put_type(s, &b, t, Str{});
    put(out, text_of(&b));
}

Str sema_dump_layouts(Sema* s, Arena* arena) {
    u64 start = arena->pos;
    const Parser* p = s->p;
    // The counts are of this dump.
    s->stats.records = 0;
    s->stats.laid_out = 0;
    std::memset(s->stats.not_laid_out, 0, sizeof(s->stats.not_laid_out));
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Class || !(d.flags & kDeclDefinition) || (d.flags & kDeclHidden)) continue;
        if (decl_is_dependent(s, decl)) {
            // clang lays out only what it instantiates. A class inside a function template has
            // a plain name when it is: say which ones there are, so they can be told apart.
            if (!(d.flags & kDeclTemplated)) {
                put(arena, "*** Not laid out in-template ");
                Buf name;  // plain-data-ok: only data[0, len) is read
                name.len = 0;
                put_record_name(s, &name, decl, false);
                put(arena, text_of(&name));
                put(arena, "\n");
            }
            continue;
        }
        ++s->stats.records;
        Why why = Why::Template;
        const RecordLayout* layout = (d.flags & kDeclSpecialization) ? nullptr : sema_layout(s, decl, &why);
        if (layout == nullptr) {
            ++s->stats.not_laid_out[static_cast<u32>(why)];
            put(arena, "*** Not laid out ");
            put(arena, why_name(why));
            put(arena, " ");
            if (!(d.flags & kDeclSpecialization)) {
                Buf name;  // plain-data-ok: only data[0, len) is read
                name.len = 0;
                put_record_name(s, &name, decl, false);
                put(arena, text_of(&name));
            }
            put(arena, "\n");
            continue;
        }
        ++s->stats.laid_out;
        put(arena, "\n*** Dumping AST Record Layout\n");
        dump_record(s, arena, decl, 0, 0, Str{}, true, true, false, 0);
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

}  // namespace uc
