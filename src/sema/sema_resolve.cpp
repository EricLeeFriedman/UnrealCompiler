// The types of declarations, read from their tokens.
//
// The parser recorded where each declaration's decl-specifiers and declarator are, and for every
// name the declaration it looked up. Reading a type here is a small parser over those tokens
// that never looks a name up again: a name's meaning is Parser::tok_ref at its token.
#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

// ---- tokens ---------------------------------------------------------------------------------

u32 skip_group(const Sema* s, u32 tok, u32 end) {
    u32 depth = 0;
    for (u32 t = tok; t < end; ++t) {
        switch (tok_at(s, t).kind) {
            case Tok::LParen: case Tok::LSquare: case Tok::LBrace: ++depth; break;
            case Tok::RParen: case Tok::RSquare: case Tok::RBrace:
                if (depth <= 1) return t + 1;
                --depth;
                break;
            case Tok::Eof: return t;
            default: break;
        }
    }
    return end;
}

u32 skip_template_args(const Sema* s, u32 tok) {
    const u32* after = s->p->closers.find(tok);
    return after != nullptr ? *after : 0;
}

u32 skip_attribute(const Sema* s, u32 tok, u32 end) {
    const PpToken& t = tok_at(s, tok);
    if (t.kind == Tok::LSquare) return skip_group(s, tok, end);
    if (tok + 1 < end && tok_is(s, tok + 1, Tok::LParen)) return skip_group(s, tok + 1, end);
    return tok + 1;
}

Str ident_text(const Sema* s, u32 ident) { return strtab_get(&s->p->pp->session->idents, StrId{ident}); }

bool token_integer(const Sema* s, u32 tok, u64* out) {
    const PpToken& t = tok_at(s, tok);
    if (t.kind != Tok::Number) return false;
    Str text = pp_spelling(s->p->pp, &s->p->arena, t);
    u64 value = 0;
    u64 i = 0;
    u32 base = 10;
    if (text.len > 2 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X')) {
        base = 16;
        i = 2;
    } else if (text.len > 1 && text.data[0] == '0') {
        base = 8;
        i = 1;
    }
    bool any = false;
    for (; i < text.len; ++i) {
        char c = text.data[i];
        u32 digit = 0;
        if (c == '\'') continue;
        if (c >= '0' && c <= '9') {
            digit = static_cast<u32>(c - '0');
        } else if (base == 16 && c >= 'a' && c <= 'f') {
            digit = static_cast<u32>(c - 'a' + 10);
        } else if (base == 16 && c >= 'A' && c <= 'F') {
            digit = static_cast<u32>(c - 'A' + 10);
        } else {
            break;
        }
        value = value * base + digit;
        any = true;
    }
    // Only a suffix may follow: u, l, ll, i64 and the like.
    for (; i < text.len; ++i) {
        char c = text.data[i];
        if (!(c == 'u' || c == 'U' || c == 'l' || c == 'L' || c == 'i' || c == '6' || c == '4' || c == '3' || c == '2' || c == '8' ||
              c == 'z' || c == 'Z')) {
            return false;
        }
    }
    *out = value;
    return any || base == 8;
}

namespace {

bool text_is(const Sema* s, u32 tok, const char* text) {
    const PpToken& t = tok_at(s, tok);
    return t.kind == Tok::Identifier && str_eq(ident_text(s, t.ident), str_from_cstr(text));
}

bool is_name_token(const PpToken& t) { return t.kind == Tok::Identifier && t.reserved == 0; }

}  // namespace

u32 read_align_attributes(Sema* s, u32 first, u32 end, bool* no_unique_address) {
    u32 align = 0;
    for (u32 t = first; t < end;) {
        const PpToken& tok = tok_at(s, t);
        Kw k = kw_of(tok);
        if (tok.kind == Tok::LSquare && t + 1 < end && tok_is(s, t + 1, Tok::LSquare)) {
            u32 after = skip_group(s, t, end);
            for (u32 i = t; i + 2 < after; ++i) {
                if (text_is(s, i, "msvc") && tok_is(s, i + 1, Tok::ColonColon) && text_is(s, i + 2, "no_unique_address")) {
                    if (no_unique_address != nullptr) *no_unique_address = true;
                }
            }
            t = after;
            continue;
        }
        if (k == Kw::alignas_ && t + 1 < end && tok_is(s, t + 1, Tok::LParen)) {
            u32 after = skip_group(s, t + 1, end);
            const u32* node = s->p->bounds.find(t);
            if (node != nullptr) {
                const Node& n = s->p->nodes.data[*node];
                if (n.kind == NodeKind::Type) {
                    QualType type = read_type_id(s, n.tok, n.extra);
                    u64 size = 0;
                    u32 type_align = 0;
                    Why why = Why::None;
                    if (type != 0 && sema_size_align(s, type, &size, &type_align, &why)) align = max_of(align, type_align);
                } else {
                    Value v = {};
                    if (eval_node(s, *node, &v)) align = max_of<u32>(align, static_cast<u32>(v.bits));
                }
            }
            t = after;
            continue;
        }
        if ((k == Kw::declspec || k == Kw::attribute) && t + 1 < end && tok_is(s, t + 1, Tok::LParen)) {
            u32 after = skip_group(s, t + 1, end);
            for (u32 i = t + 2; i < after; ++i) {
                if (text_is(s, i, "align") || text_is(s, i, "aligned") || text_is(s, i, "__aligned__")) {
                    u64 value = 16;  // "aligned" alone: the largest alignment of any type
                    if (i + 3 < after && tok_is(s, i + 1, Tok::LParen) && token_integer(s, i + 2, &value)) i += 3;
                    align = max_of<u32>(align, static_cast<u32>(value));
                }
            }
            t = after;
            continue;
        }
        if ((k == Kw::class_ || k == Kw::struct_ || k == Kw::union_ || k == Kw::enum_ || k == Kw::interface_) && first != t) {
            // A class defined in the specifiers: its own attributes are its own.
            const u32* after = s->p->closers.find(t);
            if (after != nullptr && *after > t) {
                t = *after;
                continue;
            }
        }
        if (tok.kind == Tok::LBrace) {
            t = skip_group(s, t, end);
            continue;
        }
        ++t;
    }
    return align;
}

// The vector_size / ext_vector_type attribute among [first, end), in bytes or elements.
static bool read_vector_attribute(Sema* s, u32 first, u32 end, u32* size, bool* elements) {
    for (u32 t = first; t + 3 < end; ++t) {
        bool bytes = text_is(s, t, "vector_size") || text_is(s, t, "__vector_size__");
        bool count = text_is(s, t, "ext_vector_type");
        if (!(bytes || count) || !tok_is(s, t + 1, Tok::LParen)) continue;
        u64 value = 0;
        if (!token_integer(s, t + 2, &value)) return false;
        *size = static_cast<u32>(value);
        *elements = count;
        return true;
    }
    return false;
}

u32 written_name_end(const Sema* s, u32 tok) {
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
    return end;
}

bool same_written_name(Sema* s, u32 a, u32 b) {
    u32 a_end = written_name_end(s, a);
    u32 b_end = written_name_end(s, b);
    if (a_end - a != b_end - b || a_end == a) return false;
    for (u32 i = 0; a + i < a_end; ++i) {
        const PpToken& x = tok_at(s, a + i);
        const PpToken& y = tok_at(s, b + i);
        if (x.kind != y.kind) return false;
        if (x.kind == Tok::Identifier) {
            if (x.ident != y.ident || s->p->tok_ref.data[a + i] != s->p->tok_ref.data[b + i]) return false;
        } else if (x.kind == Tok::Number) {
            Temp temp = temp_begin(&s->scratch);
            bool same = str_eq(pp_spelling(s->p->pp, &s->scratch, x), pp_spelling(s->p->pp, &s->scratch, y));
            temp_end(temp);
            if (!same) return false;
        }
    }
    return true;
}

bool same_type_as_written(Sema* s, QualType a, QualType b, u32 depth) {
    if (depth > 32) return false;
    QualType ca = canonical(s, a);
    QualType cb = canonical(s, b);
    if (ca == cb) return true;
    if (qt_quals(ca) != qt_quals(cb)) return false;
    const Type& ta = type_of(s, ca);
    const Type& tb = type_of(s, cb);
    if (ta.kind != tb.kind) return false;
    switch (ta.kind) {
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef: return same_type_as_written(s, ta.a, tb.a, depth + 1);
        case TypeKind::Array: return ta.b == tb.b && ta.flags == tb.flags && same_type_as_written(s, ta.a, tb.a, depth + 1);
        case TypeKind::Unresolved: return same_written_name(s, ta.b, tb.b);
        default: return false;
    }
}

// ---- declarations ---------------------------------------------------------------------------

DeclInfo* info_of(Sema* s, u32 decl) { return &s->info.data[decl]; }

const DeclSyntax* syntax_or_null(const Sema* s, u32 decl) { return decl < s->p->syntax.count ? &s->p->syntax.data[decl] : nullptr; }

bool decl_is_dependent(const Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.flags & kDeclTemplated) return true;
    for (u32 sc = d.scope; sc > 1; sc = p->scopes.data[sc].parent) {
        if (p->scopes.data[sc].flags & kScopeTemplated) return true;
    }
    return false;
}

u32 tag_key(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.name == 0) return decl;
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    if (latest == nullptr) return decl;
    u32 key = decl;
    u32 steps = 0;
    bool seen = false;
    for (u32 x = *latest; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& one = p->decls.data[x];
        if (one.kind == d.kind && !(one.flags & kDeclHidden) && one.scope == d.scope) {
            key = x;
            seen = true;
        }
    }
    return seen ? key : decl;
}

u32 tag_definition(Sema* s, u32 decl) {
    const Parser* p = s->p;
    if (p->decls.data[decl].flags & kDeclDefinition) return decl;
    u32 key = tag_key(s, decl);
    const Decl& k = p->decls.data[key];
    if (k.flags & kDeclDefinition) return key;
    if (k.own_scope != 0) {
        u32 owner = p->scopes.data[k.own_scope].owner;
        if (owner != 0 && (p->decls.data[owner].flags & kDeclDefinition)) return owner;
    }
    if (k.name == 0) return 0;
    const u32* latest = p->names.find((u64{k.scope} << 32) | k.name);
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& one = p->decls.data[x];
        if (one.kind == k.kind && (one.flags & kDeclDefinition) && !(one.flags & kDeclHidden)) return x;
    }
    return 0;
}

namespace {

struct Reader {
    Sema* s;
    u32 pos;
    u32 end;
    u32 name_tok;  // the declaration's own name, to tell "T (x)" from "T (int)"
};

QualType read_declarator(Reader* r, QualType base, bool* has_name);

QualType hidden_typedef(Sema* s, u32 decl) {
    const u32* words = s->p->keywords->words;
    u32 name = s->p->decls.data[decl].name;
    if (name == words[kWord_size_t_]) return type_typedef(s, decl, type_builtin(s, Builtin::ULongLong));
    // __builtin_va_list and its relatives are "char *" on x64 Windows.
    return type_typedef(s, decl, type_pointer(s, type_builtin(s, Builtin::Char)));
}

// The type a declaration found by lookup stands for.
QualType named_type(Sema* s, u32 decl, u32 tok) {
    const Parser* p = s->p;
    for (u32 steps = 0; steps < 32; ++steps) {
        if (decl == 0) return type_unresolved(s, Why::UnknownName, tok);
        const Decl& d = p->decls.data[decl];
        switch (d.kind) {
            case DeclKind::Class:
                if (d.flags & kDeclHidden) {
                    if (d.target != 0) {
                        decl = d.target;
                        continue;
                    }
                    return type_record(s, decl);  // type_info, _GUID
                }
                // A member of a class template: known once the template is instantiated.
                if (decl_is_dependent(s, decl)) return type_unresolved(s, Why::Template, tok);
                return type_record(s, tag_key(s, decl));
            case DeclKind::Enum:
                if (decl_is_dependent(s, decl)) return type_unresolved(s, Why::Template, tok);
                return type_enum(s, tag_key(s, decl));
            case DeclKind::Typedef:
                if (d.flags & kDeclTemplated) return type_unresolved(s, Why::Template, tok);
                if (d.flags & kDeclHidden) return hidden_typedef(s, decl);
                if ((d.flags & kDeclDependent) || decl_is_dependent(s, decl)) return type_unresolved(s, Why::Template, tok);
                return type_typedef(s, decl, sema_decl_type(s, decl));
            case DeclKind::UsingDecl:
                decl = d.target;
                continue;
            case DeclKind::TemplateTypeParam:
            case DeclKind::TemplateTemplateParam: return type_unresolved(s, Why::Dependent, tok);
            case DeclKind::ClassTemplate:
            case DeclKind::AliasTemplate: return type_unresolved(s, Why::Template, tok);
            default: return type_unresolved(s, Why::UnknownName, tok);
        }
    }
    return type_unresolved(s, Why::UnknownName, tok);
}

// [::] name [<args>] :: ... name [<args>]: a type's name.
QualType read_name_type(Reader* r) {
    Sema* s = r->s;
    u32 first = r->pos;
    u32 t = r->pos;
    bool dependent = false;
    if (tok_is(s, t, Tok::ColonColon)) ++t;
    if (kw_at(s, t) == Kw::super) {
        dependent = true;
        ++t;
        if (tok_is(s, t, Tok::ColonColon)) ++t;
    }
    u32 last = 0;
    bool args = false;
    bool qualifier_args = false;
    while (t < r->end) {
        if (kw_at(s, t) == Kw::template_) ++t;
        if (t >= r->end || !is_name_token(tok_at(s, t))) {
            r->pos = t;
            return type_unresolved(s, Why::Syntax, first);
        }
        last = t++;
        args = false;
        if (t < r->end && tok_is(s, t, Tok::Less)) {
            u32 after = skip_template_args(s, t);
            if (after == 0 || after > r->end) {
                r->pos = t;
                return type_unresolved(s, Why::Syntax, first);
            }
            t = after;
            args = true;
        }
        if (t + 1 < r->end && tok_is(s, t, Tok::ColonColon) && is_name_token(tok_at(s, t + 1))) {
            if (args) qualifier_args = true;
            ++t;
            continue;
        }
        if (t + 1 < r->end && tok_is(s, t, Tok::ColonColon) && kw_at(s, t + 1) == Kw::template_) {
            if (args) qualifier_args = true;
            ++t;
            continue;
        }
        break;
    }
    r->pos = t;
    if (dependent) return type_unresolved(s, Why::Dependent, first);
    if (args || qualifier_args) {
        // A specialization: the injected name of the class around it would be the one exception,
        // and that only inside class templates, which are not read here.
        return type_unresolved(s, Why::Template, first);
    }
    QualType named = named_type(s, s->p->tok_ref.data[last], first);
    return type_of(s, named).kind == TypeKind::Unresolved ? named : type_written(s, named, first, t);
}

bool is_calling_convention(Kw k) {
    return k == Kw::cdecl_ || k == Kw::stdcall_ || k == Kw::fastcall_ || k == Kw::thiscall_ || k == Kw::vectorcall_;
}

// decl-specifiers: the type they name with its qualifiers, or 0 if they name none (a
// constructor). Stops at the first token that cannot continue them, and at a name once a type
// has been seen: that name is the declarator's.
QualType read_specifiers(Reader* r) {
    Sema* s = r->s;
    u32 quals = 0;
    u32 longs = 0;
    u32 shorts = 0;
    bool is_signed = false;
    bool is_unsigned = false;
    bool saw_int = false;
    Builtin base = Builtin::None;
    QualType named = 0;
    while (r->pos < r->end) {
        u32 t = r->pos;
        const PpToken& tok = tok_at(s, t);
        if (tok.kind == Tok::LSquare && t + 1 < r->end && tok_is(s, t + 1, Tok::LSquare)) {
            r->pos = skip_attribute(s, t, r->end);
            continue;
        }
        if (tok.kind == Tok::Identifier && tok.reserved != 0) {
            Kw k = kw_of(tok);
            bool type_word = true;
            switch (k) {
                case Kw::const_: quals |= kQualConst; type_word = false; break;
                case Kw::volatile_: quals |= kQualVolatile; type_word = false; break;
                case Kw::restrict_: quals |= kQualRestrict; type_word = false; break;
                case Kw::unaligned: case Kw::ptr32: case Kw::ptr64: case Kw::sptr: case Kw::uptr: case Kw::w64: case Kw::cdecl_:
                case Kw::stdcall_: case Kw::fastcall_: case Kw::thiscall_: case Kw::vectorcall_: case Kw::typedef_: case Kw::static_:
                case Kw::extern_: case Kw::inline_: case Kw::virtual_: case Kw::friend_: case Kw::constexpr_: case Kw::consteval_:
                case Kw::constinit_: case Kw::mutable_: case Kw::register_: case Kw::thread_local_: case Kw::thread:
                case Kw::forceinline: case Kw::noreturn_: case Kw::extension: case Kw::typename_:
                    type_word = false;
                    break;
                case Kw::explicit_:
                    if (t + 1 < r->end && tok_is(s, t + 1, Tok::LParen)) {
                        r->pos = skip_group(s, t + 1, r->end);
                        continue;
                    }
                    type_word = false;
                    break;
                case Kw::declspec:
                case Kw::attribute:
                case Kw::alignas_: r->pos = skip_attribute(s, t, r->end); continue;
                case Kw::void_: base = Builtin::Void; break;
                case Kw::bool_: base = Builtin::Bool; break;
                case Kw::char_: base = Builtin::Char; break;
                case Kw::char8_t_: base = Builtin::Char8; break;
                case Kw::char16_t_: base = Builtin::Char16; break;
                case Kw::char32_t_: base = Builtin::Char32; break;
                case Kw::wchar_t_: base = Builtin::WChar; break;
                case Kw::float_: base = Builtin::Float; break;
                case Kw::double_: base = Builtin::Double; break;
                case Kw::int_: saw_int = true; break;
                case Kw::short_: ++shorts; break;
                case Kw::long_: ++longs; break;
                case Kw::signed_: is_signed = true; break;
                case Kw::unsigned_: is_unsigned = true; break;
                case Kw::int8: base = Builtin::Char; break;
                case Kw::int16: base = Builtin::Short; break;
                case Kw::int32: base = Builtin::Int; break;
                case Kw::int64: base = Builtin::LongLong; break;
                case Kw::int128: base = Builtin::Int128; break;
                case Kw::float16: base = Builtin::Float16; break;
                case Kw::float128: base = Builtin::Float128; break;
                case Kw::bf16: base = Builtin::BFloat16; break;
                case Kw::class_:
                case Kw::struct_:
                case Kw::union_:
                case Kw::interface_:
                case Kw::enum_: {
                    if (named != 0 || base != Builtin::None) {
                        r->pos = r->end;
                        return type_unresolved(s, Why::Syntax, t);
                    }
                    const u32* after = s->p->closers.find(t);
                    if (after == nullptr || *after <= t) {
                        r->pos = r->end;
                        return type_unresolved(s, Why::Syntax, t);
                    }
                    r->pos = *after;
                    named = named_type(s, s->p->tok_ref.data[t], t);
                    // "struct X" is printed as written, a definition by its name.
                    if (type_of(s, named).kind != TypeKind::Unresolved) named = type_written(s, named, t, *after);
                    continue;
                }
                case Kw::decltype_: {
                    if (named != 0 || base != Builtin::None) goto done;
                    u32 after = skip_group(s, t + 1, r->end);
                    bool null = after == t + 4 && kw_at(s, t + 2) == Kw::nullptr_;
                    r->pos = after;
                    if (r->pos < r->end && tok_is(s, r->pos, Tok::ColonColon)) {
                        ++r->pos;
                        read_name_type(r);
                        null = false;
                    }
                    named = null ? type_written(s, type_builtin(s, Builtin::NullPtr), t, after) : type_unresolved(s, Why::Decltype, t);
                    continue;
                }
                case Kw::auto_:
                case Kw::auto_type:
                    if (named != 0 || base != Builtin::None) goto done;
                    named = type_unresolved(s, Why::Auto, t);
                    break;
                case Kw::typeof_:
                case Kw::underlying_type:
                case Kw::atomic_:
                case Kw::complex_:
                    if (named != 0 || base != Builtin::None) goto done;
                    r->pos = t + 1 < r->end && tok_is(s, t + 1, Tok::LParen) ? skip_group(s, t + 1, r->end) : t + 1;
                    named = type_unresolved(s, Why::Decltype, t);
                    continue;
                case Kw::super:
                    if (named != 0 || base != Builtin::None || saw_int || longs || shorts || is_signed || is_unsigned) goto done;
                    named = read_name_type(r);
                    continue;
                default: goto done;
            }
            (void)type_word;
            ++r->pos;
            continue;
        }
        if (tok.kind == Tok::Identifier || tok.kind == Tok::ColonColon) {
            // A name is the type only if there is none yet; otherwise it is the declarator's.
            if (named != 0 || base != Builtin::None || saw_int || longs || shorts || is_signed || is_unsigned) break;
            named = read_name_type(r);
            continue;
        }
        break;
    }
done:
    QualType result = 0;
    if (named != 0) {
        result = named;
    } else {
        Builtin b = base;
        switch (base) {
            case Builtin::Char: b = is_unsigned ? Builtin::UChar : is_signed ? Builtin::SChar : Builtin::Char; break;
            case Builtin::Double: b = longs != 0 ? Builtin::LongDouble : Builtin::Double; break;
            case Builtin::Short: b = is_unsigned ? Builtin::UShort : Builtin::Short; break;
            case Builtin::Int: b = is_unsigned ? Builtin::UInt : Builtin::Int; break;
            case Builtin::LongLong: b = is_unsigned ? Builtin::ULongLong : Builtin::LongLong; break;
            case Builtin::Int128: b = is_unsigned ? Builtin::UInt128 : Builtin::Int128; break;
            case Builtin::None:
                if (shorts != 0) {
                    b = is_unsigned ? Builtin::UShort : Builtin::Short;
                } else if (longs >= 2) {
                    b = is_unsigned ? Builtin::ULongLong : Builtin::LongLong;
                } else if (longs == 1) {
                    b = is_unsigned ? Builtin::ULong : Builtin::Long;
                } else if (saw_int || is_signed || is_unsigned) {
                    b = is_unsigned ? Builtin::UInt : Builtin::Int;
                }
                break;
            default: break;
        }
        if (b == Builtin::None) return 0;
        result = type_builtin(s, b);
    }
    return add_quals(s, result, quals);
}

// Skips a declarator-id: a possibly qualified name, an operator name, a destructor name.
void skip_declarator_id(Reader* r) {
    Sema* s = r->s;
    if (r->pos < r->end && tok_is(s, r->pos, Tok::ColonColon)) ++r->pos;
    while (r->pos < r->end) {
        u32 t = r->pos;
        if (kw_at(s, t) == Kw::template_) {
            ++r->pos;
            continue;
        }
        if (tok_is(s, t, Tok::Tilde)) {
            r->pos = t + 2;
            if (r->pos < r->end && tok_is(s, r->pos, Tok::Less)) {
                u32 after = skip_template_args(s, r->pos);
                if (after != 0) r->pos = after;
            }
            return;
        }
        if (kw_at(s, t) == Kw::operator_) {
            u32 n = t + 1;
            const PpToken& op = tok_at(s, n);
            Kw k = kw_of(op);
            if (op.kind == Tok::LParen || op.kind == Tok::LSquare) {
                r->pos = n + 2;
            } else if (k == Kw::new_ || k == Kw::delete_) {
                r->pos = n + 1;
                if (r->pos + 1 < r->end && tok_is(s, r->pos, Tok::LSquare) && tok_is(s, r->pos + 1, Tok::RSquare)) r->pos += 2;
            } else if (k == Kw::co_await_) {
                r->pos = n + 1;
            } else if (op.kind == Tok::StringLiteral) {
                r->pos = n + 1;
                if (r->pos < r->end && is_name_token(tok_at(s, r->pos))) ++r->pos;
            } else if (op.kind != Tok::Identifier) {
                r->pos = n + 1;
            } else {
                // A conversion function: operator T*&.
                Reader sub = {s, n, r->end, 0};
                read_specifiers(&sub);
                while (sub.pos < sub.end) {
                    const PpToken& x = tok_at(s, sub.pos);
                    Kw xk = kw_of(x);
                    if (x.kind == Tok::Star || x.kind == Tok::Amp || x.kind == Tok::AmpAmp || xk == Kw::const_ || xk == Kw::volatile_) {
                        ++sub.pos;
                    } else {
                        break;
                    }
                }
                r->pos = sub.pos;
            }
            if (r->pos < r->end && tok_is(s, r->pos, Tok::Less)) {
                u32 after = skip_template_args(s, r->pos);
                if (after != 0) r->pos = after;
            }
            return;
        }
        if (!is_name_token(tok_at(s, t))) return;
        r->pos = t + 1;
        if (r->pos < r->end && tok_is(s, r->pos, Tok::Less)) {
            u32 after = skip_template_args(s, r->pos);
            if (after != 0 && after <= r->end) r->pos = after;
        }
        if (r->pos + 1 < r->end && tok_is(s, r->pos, Tok::ColonColon) && !tok_is(s, r->pos + 1, Tok::Star)) {
            ++r->pos;
            continue;
        }
        return;
    }
}

// At a name: if it is "X::*" (a pointer to member), the class X and the position after "*".
bool member_pointer_at(Reader* r, u32* cls_tok, u32* after) {
    Sema* s = r->s;
    u32 t = r->pos;
    if (tok_is(s, t, Tok::ColonColon)) ++t;
    u32 last = 0;
    while (t < r->end) {
        if (!is_name_token(tok_at(s, t))) return false;
        last = t++;
        if (t < r->end && tok_is(s, t, Tok::Less)) {
            u32 a = skip_template_args(s, t);
            if (a == 0) return false;
            t = a;
        }
        if (t + 1 < r->end && tok_is(s, t, Tok::ColonColon)) {
            if (tok_is(s, t + 1, Tok::Star)) {
                *cls_tok = last;
                *after = t + 2;
                return true;
            }
            ++t;
            continue;
        }
        return false;
    }
    return false;
}

bool is_grouping(Reader* r) {
    Sema* s = r->s;
    u32 n = r->pos + 1;
    if (n >= r->end) return false;
    const PpToken& t = tok_at(s, n);
    if (t.kind == Tok::Star || t.kind == Tok::Amp || t.kind == Tok::AmpAmp || t.kind == Tok::Caret) return true;
    Kw k = kw_of(t);
    if (is_calling_convention(k) || k == Kw::declspec || k == Kw::attribute) return true;
    if (t.kind == Tok::LSquare && n + 1 < r->end && tok_is(s, n + 1, Tok::LSquare)) return true;
    u32 close = skip_group(s, r->pos, r->end);
    if (r->name_tok > r->pos && r->name_tok < close) return true;
    if (t.kind == Tok::Identifier || t.kind == Tok::ColonColon) {
        Reader probe = *r;
        probe.pos = n;
        u32 cls = 0;
        u32 after = 0;
        return member_pointer_at(&probe, &cls, &after);
    }
    return false;
}

u32 read_pointer_quals(Reader* r) {
    Sema* s = r->s;
    u32 quals = 0;
    while (r->pos < r->end) {
        Kw k = kw_at(s, r->pos);
        if (k == Kw::const_) {
            quals |= kQualConst;
        } else if (k == Kw::volatile_) {
            quals |= kQualVolatile;
        } else if (k == Kw::restrict_) {
            quals |= kQualRestrict;
        } else if (k == Kw::ptr32 || k == Kw::ptr64 || k == Kw::unaligned || k == Kw::sptr || k == Kw::uptr || is_calling_convention(k)) {
        } else if (k == Kw::declspec || k == Kw::attribute ||
                   (tok_is(s, r->pos, Tok::LSquare) && r->pos + 1 < r->end && tok_is(s, r->pos + 1, Tok::LSquare))) {
            r->pos = skip_attribute(s, r->pos, r->end);
            continue;
        } else {
            break;
        }
        ++r->pos;
    }
    return quals;
}

// A parameter's type as the function type has it: arrays and functions become pointers. Its
// top-level qualifiers stay, as clang prints them; the canonical function type drops them.
QualType adjust_parameter(Sema* s, QualType t) {
    const Type& c = canonical_type(s, t);
    if (c.kind == TypeKind::Array) {
        const Type& own = type_of(s, t);
        QualType element = own.kind == TypeKind::Array ? own.a : c.a;
        return type_pointer(s, element);
    }
    if (c.kind == TypeKind::Function) return type_pointer(s, t & ~kQualMask);
    return t;
}

// The parameters between "(" at `open` and ")" at `close`.
QualType read_function(Reader* r, u32 open, u32 close, QualType ret, u16 flags) {
    Sema* s = r->s;
    Temp temp = temp_begin(&s->scratch);
    QualType* params = push_array<QualType>(&s->scratch, 256);
    u32 count = 0;
    u32 first = open + 1;
    if (close == first) {
        // "()"
    } else if (close == first + 1 && kw_at(s, first) == Kw::void_) {
        // "(void)"
    } else {
        u32 start = first;
        u32 depth = 0;
        for (u32 t = first; t <= close; ++t) {
            const PpToken& tok = tok_at(s, t);
            bool at_end = t == close;
            if (!at_end) {
                if (tok.kind == Tok::LParen || tok.kind == Tok::LSquare || tok.kind == Tok::LBrace) {
                    ++depth;
                    continue;
                }
                if (tok.kind == Tok::RParen || tok.kind == Tok::RSquare || tok.kind == Tok::RBrace) {
                    --depth;
                    continue;
                }
                if (tok.kind == Tok::Less) {
                    u32 after = skip_template_args(s, t);
                    if (after != 0 && after <= close) t = after - 1;
                    continue;
                }
                if (!(tok.kind == Tok::Comma && depth == 0)) continue;
            }
            // One parameter: [start, t).
            if (t == start + 1 && tok_is(s, start, Tok::Ellipsis)) {
                flags |= kTypeVariadic;
            } else if (t > start) {
                u32 stop = t;
                u32 d2 = 0;
                for (u32 i = start; i < t; ++i) {
                    const PpToken& x = tok_at(s, i);
                    if (x.kind == Tok::LParen || x.kind == Tok::LSquare || x.kind == Tok::LBrace) ++d2;
                    if (x.kind == Tok::RParen || x.kind == Tok::RSquare || x.kind == Tok::RBrace) --d2;
                    if (x.kind == Tok::Equal && d2 == 0) {
                        stop = i;
                        break;
                    }
                }
                Reader sub = {s, start, stop, 0};
                QualType spec = read_specifiers(&sub);
                QualType type = 0;
                if (spec == 0) {
                    type = type_unresolved(s, Why::Syntax, start);
                } else {
                    bool named = false;
                    type = read_declarator(&sub, spec, &named);
                    if (sub.pos < stop && tok_is(s, sub.pos, Tok::Ellipsis)) {
                        // "T... args" or a C variadic written without a comma.
                        if (sub.pos + 1 == stop) {
                            flags |= kTypeVariadic;
                        } else {
                            type = type_unresolved(s, Why::Dependent, start);
                        }
                    } else if (sub.pos != stop) {
                        type = type_unresolved(s, Why::Syntax, sub.pos);
                    }
                }
                if (count < 256) params[count++] = adjust_parameter(s, type);
            }
            start = t + 1;
        }
    }
    QualType result = type_function(s, ret, params, count, flags);
    temp_end(temp);
    return result;
}

struct Suffix {
    u32 open;       // "[" or "("
    u32 close;      // the token after the matching closer
    u16 flags;      // a function's qualifiers
    QualType trailing;
};

QualType read_declarator(Reader* r, QualType base, bool* has_name) {
    Sema* s = r->s;
    // Pointer operators, applied in order.
    while (r->pos < r->end) {
        u32 t = r->pos;
        const PpToken& tok = tok_at(s, t);
        Kw k = kw_of(tok);
        if (tok.kind == Tok::Star) {
            ++r->pos;
            base = type_pointer(s, base);
            base = add_quals(s, base, read_pointer_quals(r));
            continue;
        }
        if (tok.kind == Tok::Amp || tok.kind == Tok::AmpAmp) {
            ++r->pos;
            base = type_reference(s, base, tok.kind == Tok::AmpAmp);
            read_pointer_quals(r);
            continue;
        }
        if (tok.kind == Tok::Caret) {
            ++r->pos;
            base = type_unresolved(s, Why::Syntax, t);
            continue;
        }
        if (k == Kw::ptr32 || k == Kw::ptr64 || k == Kw::unaligned || is_calling_convention(k) || k == Kw::const_ || k == Kw::volatile_) {
            if (k == Kw::const_) base = add_quals(s, base, kQualConst);
            if (k == Kw::volatile_) base = add_quals(s, base, kQualVolatile);
            ++r->pos;
            continue;
        }
        if (k == Kw::declspec || k == Kw::attribute || (tok.kind == Tok::LSquare && t + 1 < r->end && tok_is(s, t + 1, Tok::LSquare))) {
            r->pos = skip_attribute(s, t, r->end);
            continue;
        }
        if (is_name_token(tok) || tok.kind == Tok::ColonColon) {
            u32 cls_tok = 0;
            u32 after = 0;
            if (member_pointer_at(r, &cls_tok, &after)) {
                Reader name = {s, r->pos, after - 2, 0};
                QualType cls = read_name_type(&name);
                r->pos = after;
                base = type_member_pointer(s, base, cls);
                base = add_quals(s, base, read_pointer_quals(r));
                continue;
            }
        }
        break;
    }
    // The name, or a declarator in parentheses.
    u32 inner_first = 0;
    u32 inner_end = 0;
    if (r->pos < r->end && tok_is(s, r->pos, Tok::Ellipsis)) ++r->pos;
    if (r->pos < r->end && tok_is(s, r->pos, Tok::LParen) && is_grouping(r)) {
        u32 close = skip_group(s, r->pos, r->end);
        inner_first = r->pos + 1;
        inner_end = close - 1;
        r->pos = close;
    } else if (r->pos < r->end) {
        const PpToken& tok = tok_at(s, r->pos);
        Kw k = kw_of(tok);
        if (is_name_token(tok) || tok.kind == Tok::ColonColon || tok.kind == Tok::Tilde || k == Kw::operator_) {
            skip_declarator_id(r);
            *has_name = true;
        }
    }
    // Array bounds and parameter lists, applied from the last.
    Suffix suffixes[16];  // plain-data-ok: filled below up to `count`
    u32 count = 0;
    while (r->pos < r->end && count < 16) {
        u32 t = r->pos;
        const PpToken& tok = tok_at(s, t);
        if (tok.kind == Tok::LSquare && !(t + 1 < r->end && tok_is(s, t + 1, Tok::LSquare))) {
            u32 close = skip_group(s, t, r->end);
            suffixes[count++] = Suffix{t, close, 0, 0};
            r->pos = close;
            continue;
        }
        if (tok.kind == Tok::LParen) {
            u32 close = skip_group(s, t, r->end);
            Suffix one = {t, close, 0, 0};
            r->pos = close;
            while (r->pos < r->end) {
                u32 q = r->pos;
                const PpToken& x = tok_at(s, q);
                Kw k = kw_of(x);
                if (k == Kw::const_) {
                    one.flags |= kTypeConst;
                    ++r->pos;
                } else if (k == Kw::volatile_) {
                    one.flags |= kTypeVolatile;
                    ++r->pos;
                } else if (x.kind == Tok::Amp) {
                    one.flags |= kTypeRefLValue;
                    ++r->pos;
                } else if (x.kind == Tok::AmpAmp) {
                    one.flags |= kTypeRefRValue;
                    ++r->pos;
                } else if (k == Kw::noexcept_ || k == Kw::throw_) {
                    ++r->pos;
                    if (r->pos < r->end && tok_is(s, r->pos, Tok::LParen)) r->pos = skip_group(s, r->pos, r->end);
                } else if (k == Kw::restrict_ || k == Kw::unaligned || k == Kw::declspec || k == Kw::attribute ||
                           (x.kind == Tok::LSquare && q + 1 < r->end && tok_is(s, q + 1, Tok::LSquare))) {
                    r->pos = (k == Kw::restrict_ || k == Kw::unaligned) ? q + 1 : skip_attribute(s, q, r->end);
                } else if (x.kind == Tok::Arrow) {
                    ++r->pos;
                    Reader sub = {s, r->pos, r->end, 0};
                    QualType spec = read_specifiers(&sub);
                    bool named = false;
                    one.trailing = spec != 0 ? read_declarator(&sub, spec, &named) : type_unresolved(s, Why::Syntax, q);
                    r->pos = sub.pos;
                } else {
                    break;
                }
            }
            suffixes[count++] = one;
            continue;
        }
        if (tok.kind == Tok::LSquare || kw_of(tok) == Kw::declspec || kw_of(tok) == Kw::attribute) {
            r->pos = skip_attribute(s, t, r->end);
            continue;
        }
        break;
    }
    for (u32 i = count; i-- > 0;) {
        const Suffix& one = suffixes[i];
        if (tok_is(s, one.open, Tok::LSquare)) {
            const u32* node = s->p->bounds.find(one.open);
            if (node == nullptr) {
                if (one.close == one.open + 2) {
                    base = type_array(s, base, 0, true);
                } else {
                    base = type_unresolved(s, Why::Constant, one.open);
                }
                continue;
            }
            Value v = {};
            if (!eval_node(s, *node, &v)) {
                base = type_unresolved(s, Why::Constant, one.open);
                continue;
            }
            base = type_array(s, base, v.bits, false);
        } else {
            QualType ret = one.trailing != 0 ? one.trailing : base;
            base = read_function(r, one.open, one.close - 1, ret, one.flags);
        }
    }
    if (inner_first != 0) {
        Reader inner = {s, inner_first, inner_end, r->name_tok};
        base = read_declarator(&inner, base, has_name);
    }
    return base;
}

}  // namespace

QualType read_type_id(Sema* s, u32 first, u32 end) {
    Reader r = {s, first, end, 0};
    QualType spec = read_specifiers(&r);
    if (spec == 0) return 0;
    bool named = false;
    return read_declarator(&r, spec, &named);
}

QualType read_type_name_at(Sema* s, u32* pos, u32 end) {
    Reader r = {s, *pos, end, 0};
    if (r.pos < end && kw_at(s, r.pos) == Kw::typename_) ++r.pos;
    QualType t = read_name_type(&r);
    *pos = r.pos;
    return t;
}

QualType sema_decl_type(Sema* s, u32 decl) {
    if (decl == 0 || decl >= s->info.count) return 0;
    DeclInfo* info = info_of(s, decl);
    if (info->state & kInfoTypeDone) return info->type;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (info->state & kInfoTypeBusy) return type_unresolved(s, Why::Cycle, d.tok);
    info->state |= kInfoTypeBusy;
    QualType result = 0;
    u32 align = 0;
    const DeclSyntax* syntax = syntax_or_null(s, decl);
    switch (d.kind) {
        case DeclKind::Class:
            if ((d.flags & kDeclHidden) && d.target != 0) {
                result = sema_decl_type(s, d.target);
            } else if (decl_is_dependent(s, decl)) {
                result = type_unresolved(s, (d.flags & kDeclTemplated) ? Why::Template : Why::Dependent, d.tok);
            } else {
                result = type_record(s, tag_key(s, decl));
            }
            break;
        case DeclKind::Enum:
            if (syntax != nullptr && syntax->spec_first != 0) {
                Reader r = {s, syntax->spec_first, syntax->spec_end, 0};
                result = read_specifiers(&r);
                if (result == 0) result = type_unresolved(s, Why::Syntax, syntax->spec_first);
            } else {
                // Without a fixed type, Microsoft's enums are int.
                result = type_builtin(s, Builtin::Int);
            }
            break;
        case DeclKind::Var:
        case DeclKind::Field:
        case DeclKind::Function:
        case DeclKind::Typedef: {
            if (decl_is_dependent(s, decl)) {
                result = type_unresolved(s, (d.flags & kDeclTemplated) ? Why::Template : Why::Dependent, d.tok);
                break;
            }
            if (syntax == nullptr || (syntax->spec_first == 0 && syntax->decl_end == 0)) {
                result = type_unresolved(s, Why::Syntax, d.tok);
                break;
            }
            Reader r = {s, syntax->spec_first, syntax->spec_end, 0};
            QualType base = read_specifiers(&r);
            if (base == 0) {
                if (d.kind != DeclKind::Function) {
                    result = type_unresolved(s, Why::Syntax, syntax->spec_first);
                    break;
                }
                base = type_builtin(s, Builtin::Void);  // a constructor, destructor or conversion
            }
            bool no_unique_address = false;
            align = read_align_attributes(s, syntax->spec_first, syntax->spec_end, &no_unique_address);
            align = max_of(align, read_align_attributes(s, syntax->decl_first, syntax->decl_end, &no_unique_address));
            if (no_unique_address) info_of(s, decl)->facts |= kFactNoUniqueAddress;
            Reader dr = {s, syntax->decl_first, syntax->decl_end, d.name != 0 ? d.tok : 0};
            bool named = false;
            result = read_declarator(&dr, base, &named);
            if (d.kind == DeclKind::Typedef) {
                u32 size = 0;
                bool elements = false;
                if (read_vector_attribute(s, syntax->spec_first, syntax->spec_end, &size, &elements) ||
                    read_vector_attribute(s, syntax->decl_first, syntax->decl_end, &size, &elements)) {
                    u32 bytes = size;
                    if (elements) {
                        u64 element = 0;
                        u32 element_align = 0;
                        Why why = Why::None;
                        bytes = sema_size_align(s, result, &element, &element_align, &why) ? static_cast<u32>(element * size) : 0;
                    }
                    result = bytes != 0 ? type_vector(s, result, bytes) : type_unresolved(s, Why::Syntax, d.tok);
                }
            }
            break;
        }
        default: break;
    }
    info = info_of(s, decl);
    info->type = result;
    info->align = max_of(info->align, align);
    info->state = static_cast<u8>((info->state & ~kInfoTypeBusy) | kInfoTypeDone);
    return result;
}

}  // namespace uc
