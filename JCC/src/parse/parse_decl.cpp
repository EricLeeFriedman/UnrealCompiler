// Declarations: specifiers, declarators, classes, enums, namespaces, templates.
#include "parse/parse_internal.h"

namespace uc {

bool is_builtin_type(Kw k) {
    switch (k) {
        case Kw::void_: case Kw::bool_: case Kw::char_: case Kw::char8_t_: case Kw::char16_t_: case Kw::char32_t_:
        case Kw::wchar_t_: case Kw::short_: case Kw::int_: case Kw::long_: case Kw::signed_: case Kw::unsigned_:
        case Kw::float_: case Kw::double_: case Kw::int8: case Kw::int16: case Kw::int32: case Kw::int64:
        case Kw::int128: case Kw::int128_t: case Kw::uint128_t: case Kw::float128: case Kw::float16: case Kw::complex_: case Kw::bf16: case Kw::bitint: return true;
        default: return false;
    }
}

namespace {

constexpr const char* kBracketsBeforeName = "brackets are not allowed here; to declare an array, place the brackets after the name";

bool is_qualifier(Kw k) {
    switch (k) {
        case Kw::const_: case Kw::volatile_: case Kw::restrict_: case Kw::unaligned: case Kw::ptr32: case Kw::ptr64:
        case Kw::sptr: case Kw::uptr: case Kw::w64: case Kw::cdecl_: case Kw::stdcall_: case Kw::fastcall_:
        case Kw::thiscall_: case Kw::vectorcall_: case Kw::regcall_: case Kw::pascal_: return true;
        default: return false;
    }
}

void skip_qualifiers(Parser* p) {
    for (;;) {
        if (skip_attributes(p)) continue;
        // ("int* _Atomic p": the qualifier; "_Atomic(T)" is a type.)
        if (!is_qualifier(kw(p)) && !(at_kw(p, Kw::atomic_) && peek(p).kind != Tok::LParen)) return;
        bump(p);
    }
}

u32 namespace_scope_around(const Parser* p, u32 scope) {
    while (scope > 1 && p->scopes.data[scope].kind != ScopeKind::Namespace) scope = p->scopes.data[scope].parent;
    return scope;
}

// The class, class template or enum among the declarations of a name: a function or variable
// of the same name may have been declared after it.
u32 find_tag(const Parser* p, u32 decl, bool want_enum) {
    u32 steps = 0;
    for (u32 d = decl; d != 0 && steps < 64; d = p->decls.data[d].prev_named, ++steps) {
        DeclKind kind = p->decls.data[d].kind;
        if (want_enum ? kind == DeclKind::Enum : (kind == DeclKind::Class || kind == DeclKind::ClassTemplate)) return d;
        // (A using-declaration brings in what its name stands for in the namespace it names: a function and an enum of one name, the enum too.)
        if (kind == DeclKind::UsingDecl && p->decls.data[d].target != 0 && steps < 8) {
            u32 through = find_tag(p, p->decls.data[d].target, want_enum);
            if (through != 0) return through;
        }
    }
    return 0;
}

// C: whether a typedef of the name of the tag `decl` is seen, which a tag of that name does not hide.
static bool typedef_of_tag_name(const Parser* p, u32 decl) {
    const u32 name = p->decls.data[decl].name;
    for (u32 sc = p->scope, depth = 0; sc != 0 && depth < 64; sc = sc > 1 ? p->scopes.data[sc].parent : 0, ++depth) {
        const u32* latest = p->names.find((u64{sc} << 32) | name);
        u32 steps = 0;
        for (u32 d = latest != nullptr ? *latest : 0; d != 0 && steps < 64; d = p->decls.data[d].prev_named, ++steps) {
            if (p->decls.data[d].kind == DeclKind::Typedef) return true;
        }
    }
    return false;
}

// The class or enum `name` in the bases of the class of `scope`, "struct I" where the class has a member I of its own and the base
// a class I. (A base that depends on a template parameter is not looked in, [temp.dep]/3.)
static u32 tag_in_bases(Parser* p, u32 scope, u32 name, bool want_enum, u32 depth) {
    for (u32 l = p->scopes.data[scope].first_link; l != 0 && depth < 32; l = p->links.data[l].next) {
        const u32 base = p->links.data[l].scope;
        if (p->links.data[l].dependent || p->scopes.data[base].kind != ScopeKind::Class) continue;
        const u32* latest = p->names.find((u64{base} << 32) | name);
        u32 found = latest != nullptr ? find_tag(p, *latest, want_enum) : 0;
        if (found == 0) found = tag_in_bases(p, base, name, want_enum, depth + 1);
        if (found != 0) return found;
    }
    return 0;
}

// The class or enum "struct X" names where ordinary lookup finds a function or a variable: in the scopes
// around, the bases of the classes among them, and in the namespaces their using-directives name.
static u32 tag_behind(Parser* p, u32 name, bool want_enum) {
    const u32 from = p->scope;
    u32 found = 0;
    for (u32 sc = from; sc != 0 && found == 0; sc = sc > 1 ? p->scopes.data[sc].parent : 0) {
        const u32* latest = p->names.find((u64{sc} << 32) | name);
        if (latest != nullptr) found = find_tag(p, *latest, want_enum);
        if (found == 0 && p->scopes.data[sc].kind == ScopeKind::Class) found = tag_in_bases(p, sc, name, want_enum, 0);
        if (found != 0 || p->scopes.data[sc].kind != ScopeKind::Namespace) continue;
        p->scope = sc;
        found = find_tag(p, lookup_unqualified(p, name), want_enum);
    }
    p->scope = from;
    return found;
}

// The definition read so far of the structure or union that `decl`, a declaration of it or a typedef of its type, names. 0 for none.
static u32 defined_structure(const Parser* p, u32 decl) {
    for (u32 steps = 0; decl != 0 && steps < 32 && p->decls.data[decl].kind == DeclKind::Typedef; ++steps) decl = p->decls.data[decl].target;
    if (decl == 0 || p->decls.data[decl].kind != DeclKind::Class) return 0;
    const Decl& d = p->decls.data[decl];
    const u32* latest = d.name != 0 ? p->names.find((u64{d.scope} << 32) | d.name) : nullptr;
    for (u32 at = latest != nullptr ? *latest : decl, steps = 0; at != 0 && steps < 64; at = p->decls.data[at].prev_named, ++steps) {
        const Decl& one = p->decls.data[at];
        if (one.kind == DeclKind::Class && (one.flags & kDeclDefinition) && one.own_scope != 0 && (p->scopes.data[one.own_scope].flags & kScopeComplete)) return at;
    }
    return 0;
}

// Whether `name` is one of the processor's vectors of <immintrin.h>, "__m128", "__m256i", "__m512d".
static bool is_vector_name(const Parser* p, u32 name) {
    const Str text = name != 0 && name < kNameSpecial ? strtab_get(&p->pp->session->idents, StrId{name}) : Str{};
    if (text.len < 6 || text.len > 7 || std::memcmp(text.data, "__m", 3) != 0) return false;
    if (text.len == 7 && text.data[6] != 'i' && text.data[6] != 'd') return false;
    return std::memcmp(text.data + 3, "128", 3) == 0 || std::memcmp(text.data + 3, "256", 3) == 0 || std::memcmp(text.data + 3, "512", 3) == 0;
}

// Whether the tokens [a, a_end) and [b, b_end) are the same: the same kinds, names and spellings.
static bool same_tokens(Parser* p, u32 a, u32 a_end, u32 b, u32 b_end) {
    if (a_end - a != b_end - b) return false;
    for (u32 i = 0; a + i < a_end; ++i) {
        const PpToken& x = p->toks.data[a + i];
        const PpToken& y = p->toks.data[b + i];
        if (x.kind != y.kind) return false;
        if (x.kind == Tok::Identifier) {
            if (x.ident != y.ident) return false;
            continue;
        }
        Temp temp = temp_begin(&p->arena);
        bool same = str_eq(pp_spelling(p->pp, &p->arena, x), pp_spelling(p->pp, &p->arena, y));
        temp_end(temp);
        if (!same) return false;
    }
    return true;
}

// The names of a template head's parameters, in order: the identifiers its "<...>", from the "<"
// at `open`, ends a parameter with.
struct ParameterNames {
    u32 names[16];
    u32 count;
};

static ParameterNames parameter_names(Parser* p, u32 open, u32 end) {
    ParameterNames found = {};
    u32 depth = 0;
    for (u32 t = open; t + 1 < end; ++t) {
        const Tok kind = p->toks.data[t].kind;
        if (kind == Tok::Less || kind == Tok::LParen) ++depth;
        if (kind == Tok::RParen && depth != 0) --depth;
        if (u32 closed = angles_closed(p->toks.data[t]); closed != 0) {
            if (depth <= closed) break;
            depth -= closed;
        }
        const Tok next = p->toks.data[t + 1].kind;
        if (depth == 1 && is_ident(p->toks.data[t]) && (next == Tok::Comma || next == Tok::Greater || next == Tok::GreaterGreater) && found.count < 16) {
            found.names[found.count++] = p->toks.data[t].ident;
        }
    }
    return found;
}

// Which of `names` the token is, else their count.
static u32 parameter_at(const Parser* p, const ParameterNames& names, u32 t) {
    u32 i = 0;
    while (i < names.count && !(is_ident(p->toks.data[t]) && p->toks.data[t].ident == names.names[i])) ++i;
    return i;
}

// Whether tokens `x` and `y` are the same, the parameters of one list, `a`, named for those of
// another, `b`, by their places.
static bool same_renamed(Parser* p, u32 x, u32 y, const ParameterNames& a, const ParameterNames& b) {
    const u32 i = parameter_at(p, a, x);
    const u32 j = parameter_at(p, b, y);
    if (i < a.count || j < b.count) return i < a.count && j < b.count && i == j;
    return same_tokens(p, x, x + 1, y, y + 1);
}

// Like same_tokens, but the lists may close with ">>" in one and "> >" in the other.
static bool same_written(Parser* p, u32 a, u32 a_end, u32 b, u32 b_end, const ParameterNames& a_names, const ParameterNames& b_names) {
    u32 as[256] = {};
    u32 bs[256] = {};
    u32 count = written_tokens(p->toks.data, a, a_end, as, 256);
    if (count > 256 || count != written_tokens(p->toks.data, b, b_end, bs, 256)) return false;
    for (u32 i = 0; i < count; ++i) {
        u32 x = as[i] & ~kWrittenSplit;
        u32 y = bs[i] & ~kWrittenSplit;
        if (!(as[i] & kWrittenSplit) && !(bs[i] & kWrittenSplit)) {
            if (!same_renamed(p, x, y, a_names, b_names)) return false;
            continue;
        }
        if (p->toks.data[x].kind != Tok::Greater || p->toks.data[y].kind != Tok::Greater) return false;
    }
    return true;
}

// The one token argument `t` (in [t, end)) names, through aliases of one token, "using FReal =
// FRealDouble;" and "using FRealDouble = double;": the token "double". `t` itself if it is no
// such name.
static u32 simple_alias_target(Parser* p, u32 t, u32 end) {
    if (t + 1 >= end) return t;
    Tok after = p->toks.data[t + 1].kind;
    if (after != Tok::Comma && after != Tok::Greater && after != Tok::GreaterGreater) return t;
    for (u32 steps = 0; steps < 8 && p->toks.data[t].kind == Tok::Identifier; ++steps) {
        u32 found = lookup_unqualified(p, p->toks.data[t].ident);
        if (found == 0 || p->decls.data[found].kind != DeclKind::Typedef) break;
        u32 name = p->decls.data[found].tok;
        if (name + 3 < p->toks.count && p->toks.data[name + 1].kind == Tok::Equal && p->toks.data[name + 3].kind == Tok::Semi) {
            t = name + 2;  // "using X = T;"
        } else if (name >= 2 && name + 1 < p->toks.count && p->toks.data[name + 1].kind == Tok::Semi && kw_of(p->toks.data[name - 2]) == Kw::typedef_) {
            t = name - 1;  // "typedef T X;"
        } else {
            break;
        }
    }
    return t;
}

// The declaration the name written at *at ("N::C", "::N::C" or "C") names, looked up from
// `scope`, with *at moved past it; 0 if it is not such a name or names nothing known.
// *instance: for a member of a class template, "Ints::entry" of "using Ints = List<int>;", what the name before it
// is, which says of which instance.
static u32 written_name(Parser* p, u32* at, u32 end, u32 scope, u32* instance) {
    u32 t = *at;
    bool global = t < end && p->toks.data[t].kind == Tok::ColonColon;
    if (global) ++t;
    if (t >= end || !is_ident(p->toks.data[t])) return 0;
    u32 found = 0;
    if (global) {
        found = lookup_member(p, 1, p->toks.data[t].ident);
    } else if (t + 1 < end && p->toks.data[t + 1].kind == Tok::ColonColon && p->tok_ref.data[t] != 0) {
        found = p->tok_ref.data[t];  // (as parsed: "attr::Kind" is not of a variable attr nearer by)
    } else {
        u32 saved = p->scope;
        p->scope = scope;
        found = lookup_unqualified(p, p->toks.data[t].ident);
        p->scope = saved;
    }
    for (++t; found != 0 && t + 1 < end && p->toks.data[t].kind == Tok::ColonColon && is_ident(p->toks.data[t + 1]); t += 2) {
        bool dependent = false;
        u32 inner = qualifier_scope(p, found, &dependent);
        const u32 of = found;
        found = inner != 0 ? lookup_member(p, inner, p->toks.data[t + 1].ident) : 0;
        if (*instance == 0 && found != 0 && p->scopes.data[inner].owner != 0 && (p->decls.data[p->scopes.data[inner].owner].flags & kDeclTemplated)) *instance = of;
    }
    if (found != 0) *at = t;
    return found;
}

// Whether declarations `x` and `y` are of the same entity: one class declared twice, "struct
// FAudioBuffer;" and its definition, is one.
static bool same_entity(const Parser* p, u32 x, u32 y) {
    if (x == y) return true;
    const Decl& a = p->decls.data[x];
    const Decl& b = p->decls.data[y];
    return a.kind == b.kind && a.name == b.name && a.name != 0 && a.scope == b.scope &&
           (a.kind == DeclKind::Class || a.kind == DeclKind::ClassTemplate || a.kind == DeclKind::Enum);
}

// Like same_tokens, but a "::" that begins an argument ("TB<::F>" and "TB<F>") is not compared:
// the arguments of a specialization written two ways. (Nor how a name is qualified,
// "TArray<FAudioBuffer>" in namespace Metasound and "TArray<Metasound::FAudioBuffer>" outside
// it: the declarations the names name, from where each is written, `a_scope` and `b_scope`.)
// The token that closes the list of arguments that `t` is inside (at a "," of it), or 0 if it
// closes with more lists than its own (">>").
static u32 list_close(Parser* p, u32 t, u32 end) {
    u32 level = 0;
    for (; t < end; ++t) {
        Tok kind = p->toks.data[t].kind;
        if (kind == Tok::Less) ++level;
        if (kind == Tok::GreaterGreater && level < 2) return 0;
        if (kind == Tok::Greater && level == 0) return t;
        if (kind == Tok::Greater) --level;
        if (kind == Tok::GreaterGreater) level -= 2;
    }
    return 0;
}

// Whether the tokens [t, end) stay inside the `depth` lists open at t, closing none of them.
static bool inside_lists(Parser* p, u32 t, u32 end, u32 depth) {
    for (; t < end; ++t) {
        Tok kind = p->toks.data[t].kind;
        if (kind == Tok::Less) ++depth;
        if (u32 closed = angles_closed(p->toks.data[t]); closed != 0) {
            if (depth <= closed) return false;
            depth -= closed;
        }
    }
    return true;
}

// (With `defaults`, a list inside the arguments may have more arguments in one than in the
// other, "TWeakPtr<FDetailTreeNode>" and "TWeakPtr<FDetailTreeNode, ESPMode::ThreadSafe>":
// those its template's defaults give.)
static bool same_arguments(Parser* p, u32 a, u32 a_end, u32 a_scope, u32 b, u32 b_end, u32 b_scope, bool defaults) {
    bool argument_starts = true;
    u32 depth = 0;
    for (;;) {
        // (The whole list too: "D<int>::f" of "template <> struct D<int, void>".)
        if (defaults && depth == 0 && a == a_end && b < b_end && p->toks.data[b].kind == Tok::Comma) return inside_lists(p, b, b_end, 1);
        if (defaults && depth == 0 && b == b_end && a < a_end && p->toks.data[a].kind == Tok::Comma) return inside_lists(p, a, a_end, 1);
        // (A list closed by the ">>" that closes the whole too has no token of its own here:
        // the rest of the other's is in it.)
        if (defaults && depth != 0 && a == a_end && b < b_end && p->toks.data[b].kind == Tok::Comma) return inside_lists(p, b, b_end, depth);
        if (defaults && depth != 0 && b == b_end && a < a_end && p->toks.data[a].kind == Tok::Comma) return inside_lists(p, a, a_end, depth);
        if (defaults && depth != 0 && a < a_end && b < b_end) {
            Tok ak = p->toks.data[a].kind;
            Tok bk = p->toks.data[b].kind;
            if (ak == Tok::Comma && bk == Tok::Greater) a = list_close(p, a, a_end);
            if (bk == Tok::Comma && ak == Tok::Greater) b = list_close(p, b, b_end);
            if (a == 0 || b == 0) return false;
        }
        if (argument_starts && a < a_end && p->toks.data[a].kind == Tok::ColonColon) ++a;
        if (argument_starts && b < b_end && p->toks.data[b].kind == Tok::ColonColon) ++b;
        if (a == a_end || b == b_end) return a == a_end && b == b_end;
        // (An argument that is one name may be an alias of the other's, "M<FReal, 3>" for
        // "M<FRealDouble, 3>".)
        u32 x = argument_starts ? simple_alias_target(p, a, a_end) : a;
        u32 y = argument_starts ? simple_alias_target(p, b, b_end) : b;
        if (!same_tokens(p, x, x + 1, y, y + 1)) {
            u32 a_past = a;
            u32 b_past = b;
            u32 a_instance = 0;
            u32 b_instance = 0;
            u32 named_a = is_ident(p->toks.data[a]) ? written_name(p, &a_past, a_end, a_scope, &a_instance) : 0;
            u32 named_b = named_a != 0 && is_ident(p->toks.data[b]) ? written_name(p, &b_past, b_end, b_scope, &b_instance) : 0;
            if (named_b == 0 || a_instance != b_instance || !same_entity(p, named_a, named_b)) return false;
            a = a_past;
            b = b_past;
            argument_starts = false;
            continue;
        }
        Tok kind = p->toks.data[a].kind;
        argument_starts = kind == Tok::Less || kind == Tok::Comma;
        if (kind == Tok::Less) ++depth;
        if (kind == Tok::Greater && depth != 0) --depth;
        if (kind == Tok::GreaterGreater) depth = depth < 2 ? 0 : depth - 2;
        ++a;
        ++b;
    }
}

// The "<" of the head of partial specialization `spec`, and the end of the head, its "struct"
// (which attributes may follow), given that it is `length` tokens long.
static bool head_of(Parser* p, const Decl& spec, u32 length, u32* open) {
    u32 key = spec.tok;
    for (u32 steps = 0; key > length && steps < 64; ++steps) {
        const Kw kw = kw_of(p->toks.data[--key]);
        if (kw == Kw::struct_ || kw == Kw::class_ || kw == Kw::union_) {
            *open = key - length;
            return key > length;
        }
    }
    return false;
}

// "template <class T> struct A<T>::B;": every head takes parameters, so that it is no explicit specialization, which may be
// declared so by a qualified name.
static bool heads_all_take_parameters(const Parser* p) {
    bool all = p->head_count != 0;
    for (u32 i = 0; all && i < p->head_count; ++i) all = p->heads.data[p->head_first + i].empty == 0;
    return all;
}

// Whether partial specialization `spec` is written with the arguments [first, close) and,
// `*sure`, with the head, "template <class T> requires (C<T>)", that the last of the
// `template_qualifiers` qualifiers of the definition being parsed has: specializations may be
// written alike but for that. The definition may name the parameters otherwise.
static bool written_so(Parser* p, const Decl& spec, u32 spec_end, u32 first, u32 close, u32 template_qualifiers, bool* sure) {
    *sure = false;
    ParameterNames theirs = {};
    ParameterNames mine = {};
    u32 open = 0;
    if (p->head_count != 0 && template_qualifiers != 0) {
        const TemplateHead& head = p->heads.data[p->head_first + min_of(p->head_count, template_qualifiers) - 1];
        const u32 length = head.end_tok - head.first_tok;
        mine = parameter_names(p, head.first_tok, head.end_tok);
        if (head_of(p, spec, length, &open)) {
            theirs = parameter_names(p, open, open + length);
            bool same = theirs.count == mine.count;
            for (u32 i = 0; i < length && same; ++i) same = same_renamed(p, open + i, head.first_tok + i, theirs, mine);
            *sure = same;
        }
        // (A head of another length, a constrained one: its parameters are still found, before its "struct".)
        if (!*sure) {
            u32 key = spec.tok;
            for (u32 steps = 0; key > 0 && steps < 64; ++steps) {
                const Kw kw = kw_of(p->toks.data[key]);
                if (kw == Kw::template_) {
                    theirs = parameter_names(p, key + 1, spec.tok);
                    break;
                }
                --key;
            }
        }
    }
    return same_written(p, spec.tok + 2, spec_end, first, close, theirs, mine);
}

// Whether the definition being parsed, of a member of the class whose arguments are written at [first, close), is one of the
// template itself and not of a specialization: they are the parameters of its head, in order, and nothing constrains those.
static bool names_the_template(Parser* p, u32 first, u32 close, u32 template_qualifiers) {
    if (p->head_count == 0 || template_qualifiers == 0) return false;
    const TemplateHead& head = p->heads.data[p->head_first + min_of(p->head_count, template_qualifiers) - 1];
    const ParameterNames names = parameter_names(p, head.first_tok, head.end_tok);
    for (u32 t = head.first_tok; t < head.end_tok; ++t) {
        // (A name that is no parameter may be a concept's.)
        if (kw_of(p->toks.data[t]) == Kw::requires_ || (is_ident(p->toks.data[t]) && parameter_at(p, names, t) == names.count)) return false;
    }
    u32 next = 0;
    for (u32 t = first; t < close; ++t) {
        const Tok kind = p->toks.data[t].kind;
        if (kind == Tok::Comma || kind == Tok::Ellipsis) continue;
        if (next == names.count || parameter_at(p, names, t) != next) return false;
        ++next;
    }
    return next != 0 && next == names.count;
}

// "namespace N { template <> struct C<long> { ... }; }" where C is a template of an inline namespace of N: the
// specialization `cls` is a member of the namespace of the template `found`.
static void specialize_in_template_namespace(Parser* p, u32 cls, u32 found) {
    for (u32 steps = 0; steps < 8 && found != 0 && p->decls.data[found].kind == DeclKind::UsingDecl; ++steps) found = p->decls.data[found].target;
    if (found == 0 || p->decls.data[found].kind != DeclKind::ClassTemplate) return;
    const u32 home = p->decls.data[found].scope;
    if (p->scopes.data[home].kind != ScopeKind::Namespace) return;
    // (Written in a namespace that the template's is no inline one of it is an error, and stays where it is.)
    const u32 written_in = p->decls.data[cls].scope;
    for (u32 around = home; around != written_in; around = p->scopes.data[around].parent) {
        const u32 owner = p->scopes.data[around].owner;
        if (owner == 0 || !(p->decls.data[owner].flags & kDeclInline)) return;
    }
    p->decls.data[cls].scope = home;
}

// The "<" of the template arguments that the ">" at `close` ends. 0 if there is none (a name is before it, so it is never token 0).
static u32 arguments_begin(const Parser* p, u32 close) {
    u32 depth = 0;
    for (u32 open = close; open != 0; --open) {
        depth += angles_closed(p->toks.data[open]);
        if (p->toks.data[open].kind == Tok::Less && --depth == 0) return open;
    }
    return 0;
}

// The ">" that ends the arguments the specialization `spec` is written with, from the "<" after its name on. 0 if it has none.
static u32 own_arguments_end(const Parser* p, const Decl& spec) {
    if (spec.tok + 1 >= p->toks.count || p->toks.data[spec.tok + 1].kind != Tok::Less) return 0;
    u32 level = 0;
    for (u32 end = spec.tok + 1; end < p->toks.count; ++end) {
        if (p->toks.data[end].kind == Tok::Less) ++level;
        if (const u32 closed = angles_closed(p->toks.data[end]); closed != 0) {
            level -= level < closed ? level : closed;
            if (level == 0) return end;
        }
    }
    return 0;
}

// "template <class A> class E<Twice<A>, X>::It { ... }", where "E<...>::" leads to the scope of
// one partial specialization of E, which links to the others: the class It declared in the
// specialization whose arguments are written with these tokens, and the scope it is in. 0 if
// none is (or the name is not written so).
static u32 declared_in_written_specialization(Parser* p, const NameInfo& n, bool of_enum, u32* scope) {
    u32 t = n.name_tok;
    if (t < 3 || p->toks.data[t - 1].kind != Tok::ColonColon || p->toks.data[t - 2].kind != Tok::Greater) return 0;
    u32 close = t - 2;
    const u32 open = arguments_begin(p, close);
    if (open == 0) return 0;
    u32 candidates[65] = {};
    u32 count = 0;
    candidates[count++] = n.scope;
    for (u32 l = p->scopes.data[n.scope].first_link; l != 0 && count < 65; l = p->links.data[l].next) candidates[count++] = p->links.data[l].scope;
    u32 first = 0;
    for (u32 i = 0; i < count; ++i) {
        const Scope& sc = p->scopes.data[candidates[i]];
        if (sc.kind != ScopeKind::Class || sc.owner == 0) continue;
        const Decl& spec = p->decls.data[sc.owner];
        if (!(spec.flags & kDeclSpecialization)) continue;
        const u32 end = own_arguments_end(p, spec);
        bool sure = false;
        if (end == 0 || !written_so(p, spec, end, open + 1, close, n.template_qualifiers, &sure)) continue;
        if (!sure && (first != 0 || names_the_template(p, open + 1, close, n.template_qualifiers))) continue;
        const u32 found = find_tag(p, lookup_local(p, candidates[i], n.name), of_enum);
        if (found != 0) {
            first = found;
            *scope = candidates[i];
        }
        if (sure) break;
    }
    return first;
}

// Links the scope of a specialization, `made`, from that of its template, `primary`. Where that is the first specialization's, of a
// template only declared, what that one's own bases declare still comes before what the others do.
static void link_specialization(Parser* p, u32 primary, u32 made) {
    const u32 before = p->scopes.data[primary].first_link;
    scope_link(p, primary, made, true);
    const u32 link = p->scopes.data[primary].first_link;
    const u32 owner = p->scopes.data[primary].owner;
    if (link == before || owner == 0 || !(p->decls.data[owner].flags & kDeclSpecialization)) return;
    u32 last_base = 0;
    for (u32 l = before; l != 0; l = p->links.data[l].next) {
        const u32 of = p->scopes.data[p->links.data[l].scope].owner;
        if (p->links.data[l].dependent && of != 0 && (p->decls.data[of].flags & kDeclSpecialization) && p->decls.data[of].target == p->decls.data[owner].target) break;
        last_base = l;
    }
    if (last_base == 0) return;
    p->scopes.data[primary].first_link = before;
    p->links.data[link].next = p->links.data[last_base].next;
    p->links.data[last_base].next = link;
}

// For a class scope in an explicit or partial specialization, "R<int>" or its "R<int>::In": the scope of member class `name` of the
// template's own, "R<T>::In::name". 0 if there is none.
static u32 general_member_class_scope(Parser* p, u32 scope, u32 name) {
    const Decl& owner = p->decls.data[p->scopes.data[scope].owner];
    u32 general = 0;
    if (owner.flags & kDeclSpecialization) {
        bool dependent = false;
        general = owner.target != 0 ? qualifier_scope(p, owner.target, &dependent) : 0;
        if (general == scope) general = 0;
    } else if (owner.name != 0 && p->scopes.data[owner.scope].kind == ScopeKind::Class) {
        general = general_member_class_scope(p, owner.scope, owner.name);
    }
    if (general == 0) return 0;
    const u32 member = find_tag(p, lookup_local(p, general, name), false);
    return member != 0 ? class_scope_of(p, member) : 0;
}

// The scopes of the specializations written before class template `tmpl` was defined, where it was only declared, linked from
// `scope`, the definition's: "D<int>::f" names a member of one of them after it too.
static void link_earlier_specializations(Parser* p, u32 tmpl, u32 scope) {
    const u32 home = p->decls.data[tmpl].scope;
    for (u32 x = p->decls.data[tmpl].prev_named; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.kind != DeclKind::ClassTemplate || d.scope != home || d.target == 0) continue;
        // (The first of them stands for the template's own scope, and links to the others.)
        const u32 first = p->decls.data[d.target].own_scope;
        const u32 owner = first != 0 ? p->scopes.data[first].owner : 0;
        if (owner == 0 || !(p->decls.data[owner].flags & kDeclSpecialization)) continue;
        scope_link(p, scope, first, true);
        for (u32 l = p->scopes.data[first].first_link; l != 0; l = p->links.data[l].next) {
            const u32 other = p->links.data[l].scope;
            const u32 of = p->scopes.data[other].kind == ScopeKind::Class ? p->scopes.data[other].owner : 0;
            if (of != 0 && (p->decls.data[of].flags & kDeclSpecialization) && p->decls.data[of].target == p->decls.data[owner].target) scope_link(p, scope, other, true);
        }
    }
}

// The scope a class that "R<...>::In::" was found to lead to is in, or 0 if it is not one. (In may be declared
// in several specializations, and the one found first is any of them: they are all reached from the
// template, whose scope this is then.)
static u32 scope_around_nested(Parser* p, u32 qualifier_scope) {
    const Scope& named = p->scopes.data[qualifier_scope];
    if (named.kind != ScopeKind::Class || named.owner == 0) return 0;
    const u32 outer = p->decls.data[named.owner].scope;
    const Scope& held = p->scopes.data[outer];
    if (held.kind != ScopeKind::Class || held.owner == 0 || !(p->decls.data[held.owner].flags & kDeclSpecialization)) return outer;
    const Decl& found_in = p->decls.data[held.owner];
    for (u32 other = lookup_local(p, found_in.scope, found_in.name); other != 0; other = p->decls.data[other].prev_named) {
        if (p->decls.data[other].kind != DeclKind::ClassTemplate) continue;
        bool dependent = false;
        const u32 primary = uc::qualifier_scope(p, other, &dependent);
        return primary != 0 ? primary : outer;
    }
    return outer;
}

// The scope of the explicit specialization, of the class template whose scope is `qualifier_scope`, that is written with the
// same tokens for arguments as those that end at the ">" `close`, whose names are looked up in the namespace around scope `from`. 0 if none.
static u32 specialization_scope_written(Parser* p, u32 close, u32 qualifier_scope, u32 from) {
    const u32 open = arguments_begin(p, close);
    if (open == 0) return 0;
    while (from != 0 && p->scopes.data[from].kind != ScopeKind::Namespace) from = p->scopes.data[from].parent;
    u32 by_defaults = 0;
    // (The scope itself first: that of a template that is only declared is its first specialization's.)
    u32 link = p->scopes.data[qualifier_scope].first_link;
    for (u32 candidate = qualifier_scope; candidate != 0; candidate = link != 0 ? p->links.data[link].scope : 0, link = p->links.data[link].next) {
        const Scope& sc = p->scopes.data[candidate];
        if (sc.kind != ScopeKind::Class || sc.owner == 0) continue;
        const Decl& spec = p->decls.data[sc.owner];
        if (!(spec.flags & kDeclSpecialization) || (spec.flags & kDeclTemplated)) continue;
        const u32 end = own_arguments_end(p, spec);
        if (end == 0) continue;
        // (The specialization's arguments' names are looked up in the namespace around it.)
        u32 spec_scope = sc.parent;
        while (spec_scope != 0 && p->scopes.data[spec_scope].kind != ScopeKind::Namespace) spec_scope = p->scopes.data[spec_scope].parent;
        const u32 saved = p->scope;
        p->scope = from;  // (where an argument that is an alias's name is looked up)
        bool same = same_arguments(p, spec.tok + 2, end, spec_scope, open + 1, close, from, false);
        // (Or, where no specialization is written with the same arguments, the one only whose
        // arguments differ by those defaults give.)
        if (!same && same_arguments(p, spec.tok + 2, end, spec_scope, open + 1, close, from, true)) {
            by_defaults = by_defaults == 0 ? candidate : ~0u;
        }
        p->scope = saved;
        if (same) return candidate;
    }
    return by_defaults != ~0u ? by_defaults : 0;
}

// Template arguments as they are written: the tokens between their "<" and the ">" `close`, and the scope they are looked up in.
struct WrittenArgs {
    u32 first;
    u32 close;
    u32 scope;
};
UC_ASSERT_PLAIN_DATA(WrittenArgs);

// The arguments of a qualifier whose last token is `last`, "R<int>" or an alias of one, "using RI = R<int>;", written in `scope`. False if it
// has none.
static bool written_args_of(Parser* p, u32 last, u32 scope, WrittenArgs* out) {
    while (scope != 0 && p->scopes.data[scope].kind != ScopeKind::Namespace) scope = p->scopes.data[scope].parent;
    if (p->toks.data[last].kind == Tok::Identifier) {
        const u32 saved = p->scope;
        p->scope = scope;
        const u32 named = last == 0 || p->toks.data[last - 1].kind != Tok::ColonColon ? lookup_unqualified(p, p->toks.data[last].ident) : 0;
        p->scope = saved;
        if (named == 0 || p->decls.data[named].kind != DeclKind::Typedef) return false;
        const u32 end = syntax_of(p, named)->spec_end;
        if (end < 2 || end > p->toks.count) return false;
        last = end - 1;
        scope = p->decls.data[named].scope;
    }
    if (p->toks.data[last].kind != Tok::Greater) return false;
    const u32 open = arguments_begin(p, last);
    if (open == 0) return false;
    *out = WrittenArgs{open + 1, last, scope};
    return true;
}

// "template <> class R<int>::In { ... }; int R<int>::In::f() { ... }": the scope of the In of that instance alone, where `qualifier_scope`
// is the template's In's and `outer_last` the last token of what is written before "::In::". 0 if there is none.
static u32 instance_class_scope(Parser* p, u32 outer_last, u32 qualifier_scope) {
    for (u32 l = p->scopes.data[qualifier_scope].first_link; l != 0; l = p->links.data[l].next) {
        const u32 scope = p->links.data[l].scope;
        const u32 cls = p->scopes.data[scope].kind == ScopeKind::Class ? p->scopes.data[scope].owner : 0;
        if (cls == 0 || !(p->decls.data[cls].reserved & (kClassForInstance | kClassTemplateForInstance))) continue;
        const u32 tok = p->decls.data[cls].tok;
        if (tok < 2 || p->toks.data[tok - 1].kind != Tok::ColonColon) continue;
        // (Past the member classes between, the "::N" of "R<int>::N::In".)
        u32 their_last = tok - 2;
        u32 my_last = outer_last;
        while (their_last >= 2 && my_last >= 2 && p->toks.data[their_last].kind == Tok::Identifier && p->toks.data[my_last].kind == Tok::Identifier &&
               p->toks.data[their_last].ident == p->toks.data[my_last].ident && p->toks.data[their_last - 1].kind == Tok::ColonColon &&
               p->toks.data[my_last - 1].kind == Tok::ColonColon) {
            their_last -= 2;
            my_last -= 2;
        }
        WrittenArgs theirs = {};
        WrittenArgs mine = {};
        if (!written_args_of(p, their_last, p->decls.data[cls].scope, &theirs) || !written_args_of(p, my_last, p->scope, &mine)) continue;
        const u32 saved = p->scope;
        p->scope = mine.scope;  // (where an argument that is an alias's name is looked up)
        const bool same = same_arguments(p, theirs.first, theirs.close, theirs.scope, mine.first, mine.close, mine.scope, false);
        p->scope = saved;
        if (same) return scope;
    }
    return 0;
}

// "UScriptStruct* TBaseStructure<FColor>::Get() { ... }", with no template head: a member of
// the explicit specialization "template <> struct TBaseStructure<FColor>", whose scope the
// template's links to. That scope, where its arguments are written with the same tokens as the
// qualifier's; else 0.
static u32 written_specialization_scope(Parser* p, u32 name_tok, u32 qualifier_scope) {
    u32 t = name_tok;
    if (t != 0 && p->toks.data[t - 1].kind == Tok::Tilde) --t;  // a destructor's, "D<R, V>::~D()"
    if (t < 3 || qualifier_scope == 0 || p->toks.data[t - 1].kind != Tok::ColonColon) return 0;
    if (p->toks.data[t - 2].kind == Tok::Identifier) {
        // "using RI = R<int>; int RI::f() {...}": the specialization the alias is written as.
        const u32 named = p->toks.data[t - 3].kind != Tok::ColonColon ? lookup_unqualified(p, p->toks.data[t - 2].ident) : 0;
        if (named != 0 && p->decls.data[named].kind == DeclKind::Typedef) {
            const u32 end = syntax_of(p, named)->spec_end;
            if (end < 2 || end > p->toks.count || p->toks.data[end - 1].kind != Tok::Greater) return 0;
            return specialization_scope_written(p, end - 1, qualifier_scope, p->decls.data[named].scope);
        }
        if (p->toks.data[t - 3].kind == Tok::ColonColon && t >= 4) {
            const u32 in = instance_class_scope(p, t - 4, qualifier_scope);
            if (in != 0) return in;
        }
        // "R<int>::In::f": the In of the specialization written so.
        const u32 outer = scope_around_nested(p, qualifier_scope);
        const u32 spec = outer != 0 ? written_specialization_scope(p, t - 2, outer) : 0;
        if (spec == 0) return 0;
        const u32 found = find_tag(p, lookup_local(p, spec, p->decls.data[p->scopes.data[qualifier_scope].owner].name), false);
        return found != 0 ? class_scope_of(p, found) : 0;
    }
    if (p->toks.data[t - 2].kind != Tok::Greater) return 0;
    // (The arguments' names are looked up where the definition is written: in the namespace, outside
    // the class whose member it defines.)
    return specialization_scope_written(p, t - 2, qualifier_scope, p->scope);
}

// "template <int N, class R> R D<R, V<N, R>>::f() { ... }": a member of the specialization of D
// written with these arguments (">>" or "> >"), which "D<...>::" leads to through the template's
// scope. That specialization's scope, where the rest of the definition is looked up: the
// template's own members of the same names, "Result", are not the specialization's. 0 if none is
// written so.
static u32 written_partial_specialization_scope(Parser* p, u32 name_tok, u32 qualifier_scope, u32 template_qualifiers) {
    u32 t = name_tok;
    if (t != 0 && p->toks.data[t - 1].kind == Tok::Tilde) --t;  // a destructor's, "D<R, V>::~D()"
    if (t < 3 || qualifier_scope == 0 || p->toks.data[t - 1].kind != Tok::ColonColon) return 0;
    if (p->toks.data[t - 2].kind == Tok::Identifier) {
        // "R<T*>::In::f": the In of the specialization written so.
        const u32 outer = scope_around_nested(p, qualifier_scope);
        if (outer == 0) return 0;
        const Decl& in = p->decls.data[p->scopes.data[qualifier_scope].owner];
        const u32 spec = written_partial_specialization_scope(p, t - 2, outer, template_qualifiers);
        if (spec == 0 || spec == in.scope) return 0;
        const u32 found = find_tag(p, lookup_local(p, spec, in.name), false);
        return found != 0 ? class_scope_of(p, found) : 0;
    }
    if (p->toks.data[t - 2].kind != Tok::Greater) return 0;
    u32 close = t - 2;
    const u32 open = arguments_begin(p, close);
    if (open == 0) return 0;
    if (open > 4 && p->toks.data[open - 2].kind == Tok::ColonColon) {
        // "template <> template <class U> int R<int>::In<U>::f()": in the template In of that instance alone.
        const u32 in = instance_class_scope(p, open - 3, qualifier_scope);
        if (in != 0) return in;
        // "template <class U> int R<int>::In<U>::f()" of a specialization R<int>: in its own template In.
        const u32 outer = scope_around_nested(p, qualifier_scope);
        u32 spec = outer != 0 ? written_specialization_scope(p, open - 1, outer) : 0;
        // (Or "R<T*>::In<U>::f" of a partial specialization.)
        if (spec == 0 && outer != 0 && template_qualifiers > 1) spec = written_partial_specialization_scope(p, open - 1, outer, template_qualifiers - 1);
        if (spec != 0 && spec != outer) {
            const u32 found = find_tag(p, lookup_local(p, spec, p->toks.data[open - 1].ident), false);
            const u32 own = found != 0 ? class_scope_of(p, found) : 0;
            if (own != 0 && own != qualifier_scope) return own;
        }
    }
    // (Where only specializations define the template, the qualifier leads to the first of them, which links to the others.)
    u32 first = 0;
    u32 link = p->scopes.data[qualifier_scope].first_link;
    for (u32 candidate = qualifier_scope; candidate != 0;) {
        const u32 tried = candidate;
        candidate = link != 0 ? p->links.data[link].scope : 0;
        if (link != 0) link = p->links.data[link].next;
        const Scope& sc = p->scopes.data[tried];
        if (sc.kind != ScopeKind::Class || sc.owner == 0) continue;
        const Decl& spec = p->decls.data[sc.owner];
        if (!(spec.flags & kDeclSpecialization)) continue;
        const u32 end = own_arguments_end(p, spec);
        bool sure = false;
        if (end == 0 || !written_so(p, spec, end, open + 1, close, template_qualifiers, &sure)) continue;
        if (sure) return tried;
        if (first == 0) first = tried;
    }
    return first != 0 && names_the_template(p, open + 1, close, template_qualifiers) ? 0 : first;
}

// The scope of the specialization that a member defined outside it under a template head is of, as written_partial_specialization_scope has
// it. *whole where it is a member template of a specialization for one instance, "template <> int R<int>::f(char)" or "template <class U>
// int R<int>::In::f(U)": that needs no head of its own.
static u32 specialization_member_scope(Parser* p, u32 name_tok, u32 name, u32 qualifier_scope, u32 template_qualifiers, u32 fixed_qualifiers, bool* whole) {
    const u32 written = fixed_qualifiers == template_qualifiers ? written_specialization_scope(p, name_tok, qualifier_scope) : 0;
    for (u32 x = written != 0 ? lookup_local(p, written, name) : 0; x != 0 && !*whole; x = p->decls.data[x].prev_named) *whole = p->decls.data[x].kind == DeclKind::FunctionTemplate;
    return *whole ? written : written_partial_specialization_scope(p, name_tok, qualifier_scope, template_qualifiers);
}

}  // namespace

u32 written_member_scope(Parser* p, u32 name_tok, u32 qualifier_scope, const NameInfo& n) {
    const u32 written = n.fixed_qualifiers == n.template_qualifiers ? written_specialization_scope(p, name_tok, qualifier_scope) : 0;
    return written != 0 || p->head_count == 0 ? written : written_partial_specialization_scope(p, name_tok, qualifier_scope, n.template_qualifiers);
}

namespace {

// ---- template heads -------------------------------------------------------------------------

struct Claim {
    ChildList quals;  // parameters of the lists that belong to the name's qualifiers
    ChildList own;    // parameters of the declaration's own list
    u32 first;        // the claimed heads: heads[first .. first + count)
    u32 count;
    u32 own_count;    // 1 if the last of them is the declaration's own
    bool is_template;
    bool is_specialization;
};

void append_list(Parser* p, ChildList* to, ChildList* from) {
    if (from->first == 0) return;
    if (to->last != 0) {
        p->decls.data[to->last].next = from->first;
    } else {
        to->first = from->first;
    }
    to->last = from->last;
    *from = {};
}

// Takes the template heads in front of the declaration being parsed. `template_qualifiers` of
// them belong to the name's qualifiers ("template <class T> void A<T>::f()"), `fixed_qualifiers`
// of those having arguments that name no parameter; one more is the declaration's own.
Claim claim_heads(Parser* p, u32 template_qualifiers, u32 fixed_qualifiers, bool has_args) {
    Claim c = {};
    if (p->head_count == 0 || p->tentative != 0) return c;
    c.first = p->head_first;
    c.count = p->head_count;
    TemplateHead* heads = p->heads.data + c.first;
    // A qualifier whose arguments name no parameter, "A<int>::", has an empty head of its own
    // ("template <> void A<int>::f()", a member of that instance), or none when the class is one
    // the program specializes itself: then a last head with parameters is the declaration's own,
    // "template <class U> void A<int>::f(U)".
    // (In "template <> template <class U> void A<int>::B<U>::f()" both are the qualifiers'.)
    u32 with_parameters = 0;
    for (u32 i = 0; i < c.count; ++i) with_parameters += heads[i].empty ? 0 : 1;
    // ("template <class T> template <class U> void f();": nothing in the name is there for the first of them.)
    if (template_qualifiers == 0 && c.count > 1 && with_parameters != 0) fail(p, "extraneous template parameter list");
    bool own = c.count > template_qualifiers || (!heads[c.count - 1].empty && with_parameters > template_qualifiers - fixed_qualifiers);
    c.own_count = own ? 1 : 0;
    for (u32 i = 0; i + c.own_count < c.count; ++i) append_list(p, &c.quals, &heads[i].params);
    if (c.own_count != 0) {
        TemplateHead* last = &heads[c.count - 1];
        if (last->empty) {
            c.is_specialization = true;
        } else if (has_args) {
            c.is_specialization = true;
            append_list(p, &c.own, &last->params);
        } else {
            c.is_template = true;
            append_list(p, &c.own, &last->params);
        }
    }
    p->head_first += p->head_count;
    p->head_count = 0;
    return c;
}

// The claimed parameter scopes belong to `decl` from here on.
void claim_set_owner(Parser* p, const Claim& c, u32 decl) {
    for (u32 i = 0; i < c.count; ++i) {
        u32 scope = p->heads.data[c.first + i].scope;
        if (scope == 0) continue;
        p->scopes.data[scope].owner = decl;
        p->scopes.data[scope].reserved = (i + c.own_count < c.count) ? 1 : 0;
    }
}

void note_template_name(Parser* p, u32 name) {
    if (name != 0) p->template_names.put(name, 1);
}

// ---- function bodies ------------------------------------------------------------------------

// Steps over a function's body without parsing it: [try] [: initializers] { ... } [handlers].
// At "::" after a decltype: whether "::A<...>::B" follows and then a name, as a declaration of
// that name would have it, or what no expression ends in, "SmallVector<decltype(G)::Node*, 4>".
// (Moves the position: for a look ahead.)
static bool qualified_name_then_name(Parser* p) {
    for (u32 steps = 0; steps < 16 && at(p, Tok::ColonColon); ++steps) {
        bump(p);
        if (at_kw(p, Kw::template_)) bump(p);
        if (!at(p, Tok::Identifier)) return false;
        bump(p);
        if (!at(p, Tok::Less)) continue;
        // Template arguments: to the '>' that closes them, parentheses and brackets skipped whole.
        u32 depth = 0;
        for (u32 guard = 0; guard < 4096; ++guard) {
            Tok kind = tk(p);
            if (kind == Tok::Eof || kind == Tok::Semi || kind == Tok::LBrace) return false;
            if (kind == Tok::LParen || kind == Tok::LSquare) {
                if (!skip_balanced(p)) return false;
                continue;
            }
            if (kind == Tok::Less) ++depth;
            if (u32 closed = angles_closed(p->toks.data[p->pos]); closed != 0) depth -= depth < closed ? depth : closed;
            bump(p);
            if (depth == 0) break;
        }
    }
    if (at(p, Tok::Identifier)) return true;
    bool points = false;
    for (; at(p, Tok::Star) || at(p, Tok::Amp) || at(p, Tok::AmpAmp); points = true) bump(p);
    return points && (at(p, Tok::Comma) || at(p, Tok::RParen) || angles_closed(cur(p)) != 0);
}

bool skip_function_body(Parser* p) {
    bool is_try = eat_kw(p, Kw::try_);
    if (eat(p, Tok::Colon)) {
        for (;;) {
            // The member or base: its template arguments may hold parentheses.
            const bool of_decltype = at_kw(p, Kw::decltype_);
            if (of_decltype) {
                bump(p);
                if (!at(p, Tok::LParen) || !skip_balanced(p)) return fail(p, "expected '(' after decltype");
            }
            if (!of_decltype || eat(p, Tok::ColonColon)) {
                if (!of_decltype) eat_kw(p, Kw::typename_);
                Mark mark = look_begin(p);
                NameInfo n = {};
                if (!parse_name(p, &n, of_decltype ? kNameAfterDependent | kNameWantType : kNameWantType)) {
                    look_end(p, mark);
                    return fail(p, "expected a member initializer");
                }
                // The tokens are parsed again with the body: a ">>" split here must be whole
                // again by then, so the look is undone and only its end kept.
                u32 end = p->pos;
                look_end(p, mark);
                p->pos = end;
            }
            if (!(at(p, Tok::LParen) || at(p, Tok::LBrace)) || !skip_balanced(p)) return fail(p, "expected a member initializer");
            eat(p, Tok::Ellipsis);
            if (!eat(p, Tok::Comma)) break;
        }
    }
    if (!at(p, Tok::LBrace) || !skip_balanced(p)) return fail(p, "expected a function body");
    while (is_try && at_kw(p, Kw::catch_)) {
        bump(p);
        if (!at(p, Tok::LParen) || !skip_balanced(p)) return fail(p, "expected '(' after catch");
        if (!at(p, Tok::LBrace) || !skip_balanced(p)) return fail(p, "expected a handler's block");
    }
    return true;
}

// Whether the body that starts here, of the function that `ds` and `d` declare, is read at the end of the file: a template's or a templated
// class's member's. Not one that is asked for before that: a constexpr function's, and one whose result its body says.
static bool body_read_at_end(const Parser* p, const DeclSpec& ds, const Declarator& d, u32 body_scope) {
    if (!p->templates_at_end || ds.is_constexpr || ds.is_consteval || !(p->scopes.data[body_scope].flags & kScopeTemplated)) return false;
    // (Not an explicit specialization's, "template <> int P<char>::f() {}", which is no template.)
    if (ds.first_tok > 1 && p->toks.data[ds.first_tok - 1].kind == Tok::Greater && p->toks.data[ds.first_tok - 2].kind == Tok::Less) return false;
    bool deduced = ds.is_auto;
    for (u32 tok = p->pos - 1, steps = 0; d.has_trailing_return && tok > d.first_tok && steps < 64; --tok, ++steps) {
        if (p->toks.data[tok].kind == Tok::Arrow) {
            deduced = false;
            break;
        }
        if (kw_of(p->toks.data[tok]) == Kw::auto_) break;
    }
    if (deduced) return false;
    // (A local class is read with the function it is in.)
    for (u32 scope = p->scope; scope != 0 && p->scopes.data[scope].kind != ScopeKind::Namespace; scope = p->scopes.data[scope].parent) {
        if (p->scopes.data[scope].kind == ScopeKind::Block) return false;
    }
    return true;
}

bool function_definition(Parser* p, const DeclSpec& ds, Declarator* d, u32 decl, DeclCtx ctx) {
    if (p->tentative != 0) return skip_function_body(p);
    if (p->explicit_instantiation != 0 && p->class_depth == 0) {
        // (Of a definition elsewhere: "template <>" is what a specialization begins with.)
        fail(p, "a function cannot be defined in an explicit instantiation");
        return skip_function_body(p);
    }
    refuse_star_bound(p, d);
    p->decls.data[decl].flags |= kDeclDefinition;
    u32 body_scope = d->proto_scope != 0 ? d->proto_scope : p->scope;
    if (body_read_at_end(p, ds, *d, body_scope)) {
        const u32 first = p->pos;
        const bool read = skip_function_body(p);
        const DeferredParse later = {first, body_scope, decl, kDeferredBody, p->pos};
        p->at_end.push(later);
        return read;
    }
    if (p->class_depth != 0 && ctx == DeclCtx::Class) {
        DeferredParse later = {p->pos, body_scope, decl, kDeferredBody, 0};
        p->deferred.push(later);
        return skip_function_body(p);
    }
    u32 saved_scope = p->scope;
    u32 saved_first = p->head_first;
    u32 saved_count = p->head_count;
    ParentSave saved_parent = parent_begin(p, decl);
    u32 saved_greater = nest_begin(p);
    p->head_first += p->head_count;
    p->head_count = 0;
    p->scope = body_scope;
    bool ok = parse_function_body(p);
    if (ok) p->decls.data[decl].init = p->node;
    p->scope = saved_scope;
    p->head_first = saved_first;
    p->head_count = saved_count;
    parent_end(p, saved_parent);
    nest_end(p, saved_greater);
    return ok;
}

// ---- classes and enums ----------------------------------------------------------------------

// Whether any declaration read so far makes `name` a type. (Asked only where a diagnostic is about to be given.)
static bool names_a_type(const Parser* p, u32 name) {
    for (u32 i = 1; i < p->decls.count; ++i) {
        const Decl& d = p->decls.data[i];
        if (d.name == name && d.kind != DeclKind::Var && d.kind != DeclKind::Field && d.kind != DeclKind::Param && d.kind != DeclKind::Function && d.kind != DeclKind::Enumerator &&
            d.kind != DeclKind::Namespace && d.kind != DeclKind::NamespaceAlias) {
            return true;
        }
    }
    return false;
}

bool parse_base_clause(Parser* p, u32 class_scope) {
    // The scopes of the bases read so far, linked once the whole clause is read: "struct C : A, B" names the B outside C, not a
    // member B of A.
    struct Linked {
        u32 scope;
        u32 named;  // the class the name is, written without arguments
        bool dependent;
        bool is_virtual;
    };
    Linked linked[32];  // plain-data-ok: the first `linked_count` are written
    u32 linked_count = 0;
    u32 params[16];  // plain-data-ok: the template parameters named as bases, the first `param_count` written
    u32 param_count = 0;
    for (;;) {
        bool is_virtual = false;
        bool has_access = false;
        for (;;) {
            // ("[[x]]" may only begin a base: not after its "virtual" or access specifier. And no base is "[[noreturn]]".)
            if (at(p, Tok::LSquare) && peek(p).kind == Tok::LSquare && p->tentative == 0 &&
                (has_access || is_virtual || (is_ident(peek(p, 2)) && str_eq(pp_spelling(p->pp, &p->arena, peek(p, 2)), str_lit("noreturn"))))) {
                fail(p, "an attribute list cannot appear here");  // (and read on)
            }
            if (skip_attributes(p)) continue;
            Kw k = kw(p);
            if (k != Kw::virtual_ && k != Kw::public_ && k != Kw::protected_ && k != Kw::private_) break;
            if (k == Kw::virtual_ && is_virtual) fail(p, "'virtual' is written twice for this base class");  // (and read on)
            if (k != Kw::virtual_ && has_access) fail(p, "a base class takes one access specifier");
            has_access |= k != Kw::virtual_;
            is_virtual |= k == Kw::virtual_;
            bump(p);
        }
        bool known = false;
        bool seen = false;  // its scope is found
        const u32 base_first = p->pos;
        if (at_kw(p, Kw::decltype_)) {
            // (The operand kept, for semantic analysis to type: "struct has_load : decltype(test<T>(0)) {}".)
            u32 decltype_tok = p->pos;
            bump(p);
            if (!expect(p, Tok::LParen, "expected '(' after decltype")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_expression(p);
            if (ok && p->tentative == 0 && p->node != 0) p->decltypes.put(decltype_tok, p->node);
            nest_end(p, saved);
            if (!ok || !expect(p, Tok::RParen, "expected ')' after decltype's operand")) return false;
            if (eat(p, Tok::ColonColon)) {
                NameInfo n = {};
                if (!parse_name(p, &n, kNameAfterDependent | kNameWantType)) return false;
            }
        } else {
            if (at_kw(p, Kw::typename_) && p->tentative == 0) fail(p, "'typename' is not written before a base class");  // (and read on)
            eat_kw(p, Kw::typename_);
            NameInfo n = {};
            u32 name_first = p->pos;
            if (!parse_name(p, &n, kNameWantType)) return false;
            // ("struct D : x {}", "struct D : N {}": a variable or a namespace, where no type has the name. (A type that one hides is
            // found all the same.))
            if (p->tentative == 0 && !p->lang_c && n.decl != 0 && !n.dependent_scope && n.name != 0 &&
                (p->decls.data[n.decl].kind == DeclKind::TemplateValueParam || ((n.kind == NameKind::Value || n.kind == NameKind::Namespace) && !names_a_type(p, n.name)))) {
                fail(p, "expected the name of a class to derive from");  // (and read on)
            }
            // ("template <class A> struct D : A, A {}".)
            if (p->tentative == 0 && n.decl != 0 && !(n.flags & (kNameHasTemplateArgs | kNameQualified)) && p->decls.data[n.decl].kind == DeclKind::TemplateTypeParam && !(p->decls.data[n.decl].flags & kDeclPack) && !at(p, Tok::Ellipsis)) {
                for (u32 i = 0; i < param_count; ++i) {
                    if (params[i] == n.decl) fail(p, "a class is named twice among the bases");  // (and read on)
                }
                if (param_count < 16) params[param_count++] = n.decl;
            }
            if (n.decl != 0 && class_scope != 0) {
                bool dependent = false;
                u32 base_scope = qualifier_scope(p, n.decl, &dependent);
                if (base_scope != 0) {
                    seen = true;
                    // ("A<T>::type" is whatever member the specialization it turns out to be has: not the class found by that name in one.)
                    const bool qualified_dependent = (n.flags & kNameQualified) && tokens_depend(p, name_first, p->pos);
                    const bool depends = qualified_dependent || ((n.flags & kNameHasTemplateArgs) && tokens_depend(p, name_first, p->pos));
                    // (The explicit specialization these arguments name, where there is one: the scope of the template itself
                    // finds the members of every one, the last declared first.)
                    if ((n.flags & kNameHasTemplateArgs) && !depends && p->toks.data[p->pos - 1].kind == Tok::Greater) {
                        const u32 written = specialization_scope_written(p, p->pos - 1, base_scope, p->scope);
                        if (written != 0) base_scope = written;
                    }
                    // ("struct B : A, A": one class is a direct base once.)
                    const u32 named = !(n.flags & kNameHasTemplateArgs) && !qualified_dependent && p->decls.data[n.decl].kind == DeclKind::Class ? n.decl : 0;
                    for (u32 i = 0; named != 0 && i < linked_count && p->tentative == 0; ++i) {
                        if (linked[i].named == named) fail(p, "a class is named twice among the bases");  // (and read on)
                    }
                    if (linked_count < 32) linked[linked_count++] = Linked{base_scope, named, depends, is_virtual};
                    else scope_link(p, class_scope, base_scope, depends, is_virtual);
                    // With template arguments, a specialization may be what is inherited.
                    known = !(n.flags & kNameHasTemplateArgs) && !qualified_dependent;
                }
            }
        }
        if (!known && class_scope != 0) p->scopes.data[class_scope].flags |= kScopeDependentBase;
        if (!seen && class_scope != 0) {
            p->scopes.data[class_scope].reserved |= kScopeUnseenBase;
            if (!tokens_depend(p, base_first, p->pos)) p->scopes.data[class_scope].reserved |= kScopeUnseenMember;
        }
        eat(p, Tok::Ellipsis);
        if (!eat(p, Tok::Comma)) break;
    }
    for (u32 i = 0; i < linked_count; ++i) scope_link(p, class_scope, linked[i].scope, linked[i].dependent, linked[i].is_virtual);
    return true;
}

// Whether a class named `name` is a base of the class of scope `scope`, whose name the class then has of its own.
static bool has_base_named(const Parser* p, u32 scope, u32 name, u32 depth) {
    for (u32 link = p->scopes.data[scope].first_link; link != 0 && depth < 16; link = p->links.data[link].next) {
        const u32 base = p->links.data[link].scope;
        if (p->scopes.data[base].kind != ScopeKind::Class) continue;
        const u32 owner = p->scopes.data[base].owner;
        if (p->decls.data[owner].name == name || has_base_named(p, base, name, depth + 1)) return true;
    }
    return false;
}

// "friend class B;" in a class of namespace N, where the B found is one of a namespace around N.
static void note_unqualified_friend(Parser* p, u32 found, u32 name_tok) {
    const Decl& d = p->decls.data[found];
    if (d.kind != DeclKind::Class && d.kind != DeclKind::ClassTemplate) return;
    const u32 theirs = namespace_scope_around(p, d.scope);
    const u32 own = namespace_scope_around(p, p->scope);
    if (theirs == own || p->unqualified_friend_count >= 64) return;
    u32 cls = p->scope;
    while (cls != 0 && p->scopes.data[cls].kind == ScopeKind::TemplateParams) cls = p->scopes.data[cls].parent;
    if (cls != 0 && p->scopes.data[cls].kind == ScopeKind::Class && has_base_named(p, cls, d.name, 0)) return;
    u32 around = own;
    while (around != 0 && around != theirs) around = p->scopes.data[around].parent;
    if (around == theirs) p->unqualified_friends[p->unqualified_friend_count++] = name_tok;
}

// "extern template struct __declspec(dllexport) A<int>;", of which `at` is the "extern".
static void note_exported_declaration(Parser* p, u32 at) {
    bool of_class = false;
    for (u32 tok = at + 2; tok < p->toks.count && tok < at + 16; ++tok) {
        const PpToken& word = p->toks.data[tok];
        if (word.kind == Tok::Less || word.kind == Tok::Semi) return;
        const Kw key = kw_of(word);
        of_class = of_class || key == Kw::class_ || key == Kw::struct_ || key == Kw::union_;
        if (of_class && word.kind == Tok::Identifier && str_eq(strtab_get(&p->pp->session->idents, StrId{word.ident}), str_lit("dllexport"))) {
            if (p->exported_declaration_count < 64) p->exported_declarations[p->exported_declaration_count++] = at;
            return;
        }
    }
}

// "void C::f();" written in C itself, or "void N::g();" in namespace N, under the template head of the member if it has one.
static void note_extra_qualification(Parser* p, u32 qualifier, u32 name_tok) {
    u32 scope = p->scopes.data[p->scope].kind == ScopeKind::Redirect ? p->scopes.data[p->scope].lexical : p->scope;
    while (scope != 0 && p->scopes.data[scope].kind == ScopeKind::TemplateParams) scope = p->scopes.data[scope].parent;
    const ScopeKind kind = p->scopes.data[scope].kind;
    if (scope != qualifier || (kind != ScopeKind::Class && kind != ScopeKind::Namespace)) return;
    for (u32 i = 0; i < p->extra_qualified_count; ++i) {
        if (p->extra_qualified[i] == name_tok) return;
    }
    if (p->extra_qualified_count >= 64) return;
    if (kind == ScopeKind::Namespace) p->extra_qualified_in_namespace |= u64{1} << p->extra_qualified_count;
    p->extra_qualified[p->extra_qualified_count++] = name_tok;
}

// "namespace N { void A::f() {} }" where N is not around A: a member is defined only in a namespace that encloses its own. `named` is
// what the name was found to be, 0 if nothing: "N::f" may be a member of an inline namespace of N, and then is defined there too.
static void check_qualifier_enclosed(Parser* p, u32 qualifier, u32 named) {
    u32 scope = p->scopes.data[p->scope].kind == ScopeKind::Redirect ? p->scopes.data[p->scope].lexical : p->scope;
    while (scope != 0 && p->scopes.data[scope].kind == ScopeKind::TemplateParams) scope = p->scopes.data[scope].parent;
    if (p->scopes.data[scope].kind != ScopeKind::Namespace) return;
    u32 around = qualifier;
    for (u32 steps = 0; around != 0 && steps < 64; ++steps, around = p->scopes.data[around].parent) {
        if (around == scope) return;
    }
    around = named != 0 ? p->decls.data[named].scope : 0;
    for (u32 steps = 0; around != 0 && steps < 64; ++steps, around = p->scopes.data[around].parent) {
        if (around == scope) return;
    }
    fail(p, "a member is defined in a namespace that does not enclose it");  // (and read on)
}

// In C a struct, union or enum declared inside a struct, and an enumerator, belong to the scope
// around the outermost struct ("struct Hash { struct _ht { ... } *ht; };" then "struct _ht* e"):
// they are declared there, beside any variable of the same name.
static u32 c_tag_scope(const Parser* p, u32 scope) {
    if (!p->lang_c) return scope;
    while (scope > 1 && p->scopes.data[scope].kind == ScopeKind::Class) scope = p->scopes.data[scope].parent;
    return scope;
}

// The declarations of a class's or a namespace's braces. After one fails, the next is read, past the ";" or the braces that end the
// failed one (counted from its start, and not less far than where it failed): only the failed declaration is lost, and the "}" that
// follows still closes what it did.
static bool parse_braced_declarations(Parser* p, DeclCtx ctx, const char* missing) {
    const u32 scope = p->scope, parent = p->parent, head_first = p->head_first, head_count = p->head_count, class_depth = p->class_depth;
    u32 recoveries = 0;
    while (!at(p, Tok::RBrace)) {
        if (at(p, Tok::Eof)) return fail(p, missing);
        const u32 start = p->pos, errors = p->error_count;
        if (parse_declaration(p, ctx)) continue;
        if (p->tentative != 0 || p->error_count == errors || ++recoveries > 16) return false;
        const u32 failed = p->pos;
        u32 depth = 0;
        for (p->pos = start; !at(p, Tok::Eof); bump(p)) {
            if (at(p, Tok::LBrace)) ++depth;
            else if (at(p, Tok::RBrace)) {
                if (depth == 0) break;
                if (--depth == 0 && p->pos >= failed) { bump(p); break; }
            } else if (at(p, Tok::Semi) && depth == 0 && p->pos >= failed) {
                bump(p);
                break;
            }
        }
        p->scope = scope;
        p->parent = parent;
        p->head_first = head_first;
        p->head_count = head_count;
        p->class_depth = class_depth;
        p->orphans = nullptr;
    }
    return true;
}

bool parse_class_specifier(Parser* p, DeclSpec* ds, const ParentSave& outer, bool standalone, bool in_statement) {
    u32 key_tok = p->pos;
    bool is_union = at_kw(p, Kw::union_);
    bool is_class = at_kw(p, Kw::class_);
    const bool is_struct = at_kw(p, Kw::struct_);
    bump(p);
    skip_attributes(p);
    // "struct __single_inheritance S": the model of this class's member pointers (MSVC).
    u32 model_bits = 0;
    if (at_kw(p, Kw::single_inheritance) || at_kw(p, Kw::multiple_inheritance) || at_kw(p, Kw::virtual_inheritance)) {
        model_bits = at_kw(p, Kw::single_inheritance) ? kSyntaxModelSingle : at_kw(p, Kw::multiple_inheritance) ? kSyntaxModelMultiple : kSyntaxModelVirtual;
        bump(p);
    }
    NameInfo n = {};
    bool named = false;
    if (at_ident(p) || at(p, Tok::ColonColon)) {
        if (!parse_name(p, &n, kNameWantType | kNameTag)) return false;
        named = true;
    }
    if (p->body_again) {
        p->body_again = false;
        n = NameInfo{};
        named = false;
    }
    skip_attributes(p);
    bool is_final = false;
    while ((at_word(p, kWord_final_) || at_word(p, kWord_sealed) || at_word(p, kWord_abstract)) &&
           (peek(p).kind == Tok::LBrace || peek(p).kind == Tok::Colon || is_ident(peek(p)))) {
        if (is_final && at_word(p, kWord_final_)) fail(p, "this class is marked 'final' already");  // (and read on)
        is_final = is_final || !at_word(p, kWord_abstract);
        bump(p);
    }
    ds->has_type = true;
    bool qualified = (n.flags & kNameQualified) != 0;
    bool has_args = (n.flags & kNameHasTemplateArgs) != 0;
    u16 base_flags = is_union ? kDeclUnion : 0;
    u32 tok = named ? n.name_tok : key_tok;
    ChildList* my_orphans = p->orphans;
    u32 my_parent = p->parent;

    // (A class with no name may have bases: "struct : public TArray<int> { ... } Members;".)
    if ((!at(p, Tok::LBrace) && !at(p, Tok::Colon)) || (named && key_tok + 1 == p->elaborated_only)) {
        // No body: a forward declaration, a friend, or a use of the name.
        if (!named) return fail(p, "expected a class name or '{'");
        u32 found = find_tag(p, n.decl, false);
        if (found == 0 && (n.kind == NameKind::Value || n.kind == NameKind::FuncTemplate) && !qualified && n.name != 0) {
            // A variable or function of the name hides the class from ordinary lookup but not
            // from "struct X", which looks only for classes ("struct x a = {x};" with a
            // parameter x): the scopes around are searched for one.
            found = tag_behind(p, n.name, false);
        } else if (p->lang_c && n.decl != 0 && n.name != 0) {
            found = tag_behind(p, n.name, false);  // (C: nor does a typedef, and the tag may be of a block further in)
        }
        // ("struct N::A;" declares nothing: a class is first declared by its own name.)
        if (qualified && at(p, Tok::Semi) && !has_args && !ds->is_friend && !ds->is_alias_target && ((n.template_qualifiers == 0 && p->head_count == 0) || heads_all_take_parameters(p)) && p->explicit_instantiation == 0 && !p->lang_c && p->tentative == 0) {
            fail(p, "a class cannot be declared ahead by a qualified name");  // (and read on)
        }
        // ("friend class Alias;": an elaborated name is a class's own.)
        if (ds->is_friend && !qualified && !has_args && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Typedef && n.name != 0 && tag_behind(p, n.name, false) == 0 && !p->lang_c && p->tentative == 0) {
            fail(p, "an alias cannot be named as a class");  // (and read on)
        }
        ds->type_decl = found != 0 ? found : n.decl;
        if (model_bits != 0 && found != 0 && p->tentative == 0) syntax_of(p, found)->extra |= model_bits;
        if (n.kind == NameKind::Dependent || n.dependent_scope) ds->is_dependent = true;
        // ("friend class N::C;" of a template C.)
        if (ds->is_friend && qualified && !has_args && n.kind == NameKind::ClassTemplate && ds->first_tok > 0 && p->toks.data[ds->first_tok - 1].kind != Tok::Greater && !p->lang_c && p->tentative == 0) {
            // ("template<bool B> requires B friend class ::C;": the header ends in its requires-clause.)
            bool clause = false;
            for (u32 t = ds->first_tok, steps = 0; t > 0 && steps < 64 && !clause; --t, ++steps) {
                const Tok before = p->toks.data[t - 1].kind;
                if (before == Tok::Semi || before == Tok::LBrace || before == Tok::RBrace) break;
                clause = kw_of(p->toks.data[t - 1]) == Kw::requires_;
            }
            if (!clause) fail(p, "a class template cannot be named as a class");  // (and read on)
        }
        bool declares = false;
        bool elaborated = false;
        u32 scope = scope_for_declaration(p, p->scope);
        if (ds->is_friend) {
            // "template <class T> friend class ::A;" declares the template again.
            declares = !has_args && (!qualified || p->head_count != 0);
            scope = qualified && n.scope != 0 ? n.scope : namespace_scope_around(p, p->scope);
        } else if (at(p, Tok::Semi) && standalone) {
            // "class X;" by itself; "using A = class X;" is the case below.
            declares = !qualified || has_args;
            if (qualified && n.scope != 0) scope = n.scope;
            // ("union __m128i;" after <emmintrin.h>: a union in Microsoft's header, a typedef of a vector in clang's, which it leaves as it is.)
            // (C, in a structure, "struct tagINFO;" of one defined before: a member of it with no name, see unnamed_member.)
            if (p->lang_c && found != 0 && p->scopes.data[p->scope].kind == ScopeKind::Class && defined_structure(p, found) != 0) declares = false;
            if (declares && found == 0 && !p->lang_c && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Typedef && p->decls.data[n.decl].scope == scope &&
                is_vector_name(p, n.name)) {
                declares = false;
            }
        } else {
            elaborated = true;
            // A function or variable of that name does not stand in the way.
            declares = found == 0 && !qualified && (n.kind == NameKind::Unknown || n.kind == NameKind::Dependent || n.kind == NameKind::Value || n.kind == NameKind::FuncTemplate);
            // ("class B *b;" where only a friend declares a template B: the name is the template's, which no class can take.)
            if (declares && !has_args && p->head_count == 0 && p->tentative == 0 && !p->lang_c) {
                for (u32 at_scope = p->scope; at_scope != 0; at_scope = p->scopes.data[at_scope].parent) {
                    if (p->scopes.data[at_scope].kind != ScopeKind::Namespace) continue;
                    const u32* latest = p->names.find((u64{at_scope} << 32) | n.name);
                    for (u32 one = latest != nullptr ? *latest : 0, steps = 0; one != 0 && steps < 32; one = p->decls.data[one].prev_named, ++steps) {
                        if (p->decls.data[one].kind == DeclKind::ClassTemplate && (p->decls.data[one].flags & kDeclFriend)) fail(p, "this name is a class template's");  // (and read on)
                    }
                    break;
                }
            }
            // "struct X* p" as a parameter or inside a class declares X in the namespace or
            // block around it.
            while (scope > 1 && p->scopes.data[scope].kind != ScopeKind::Namespace && p->scopes.data[scope].kind != ScopeKind::Block) {
                scope = p->scopes.data[scope].parent;
            }
        }
        // ("struct E e;" of an enumeration, "union S u;" of a class: the key names another kind of tag.)
        if (!declares && p->tentative == 0 && !p->lang_c && !has_args && (found != 0 ? p->decls.data[found].kind == DeclKind::Class && !(p->decls.data[found].flags & kDeclHidden) && ((p->decls.data[found].flags & kDeclUnion) != 0) != is_union
                                                                                    : n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Enum)) {
            fail(p, "this name was declared as another kind of tag");  // (and read on)
        }
        // ("typedef struct { int a; } B; struct B;": a typedef's name is no tag's, [dcl.typedef]/3.)
        if (!p->lang_c && p->tentative == 0 && !has_args && !qualified && p->head_count == 0 && !ds->is_friend && at(p, Tok::Semi) && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Typedef &&
            p->decls.data[n.decl].scope == p->scope && p->scopes.data[p->scope].kind == ScopeKind::Namespace) {
            const u32 aliased = p->decls.data[n.decl].target;
            if (aliased != 0 && p->decls.data[aliased].name != n.name) fail(p, "this name is a typedef's");  // (and read on; not of "__m128i" and its like, which we declare ourselves)
        }
        // ("template <class T> friend class B;" of a class B that is no template. Not "template <class T> friend struct B f(T);", a function.)
        if (ds->is_friend && !has_args && at(p, Tok::Semi) && p->head_count != 0 && n.template_qualifiers == 0 && found != 0 && p->decls.data[found].kind == DeclKind::Class &&
            !(p->decls.data[found].flags & (kDeclTemplated | kDeclSpecialization)) && !p->lang_c && p->tentative == 0 &&
            (qualified || p->decls.data[found].scope == scope || p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Class) &&
            // (Not the name of the class it is written in, "friend struct Out;" in a template Out.)
            !(p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Class && p->decls.data[p->scopes.data[p->decls.data[found].scope].owner].name == p->decls.data[found].name)) {
            fail(p, "a template is declared friend by the name of a class that is none");  // (and read on)
        }
        // A friend names a class declared before without declaring it again.
        if (ds->is_friend && found != 0 && p->head_count == 0) declares = false;
        if (ds->is_friend && !qualified && !has_args && p->head_count == 0 && found != 0 && p->tentative == 0 && !p->lang_c) note_unqualified_friend(p, found, tok);
        if (elaborated && !declares && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Typedef) p->odd_forms.push(key_tok);
        if (ds->is_friend && has_args && !qualified && p->head_count != 0) p->odd_forms.push(key_tok);
        if (elaborated && !declares && !qualified) note_name_rivals(p, n.name, tok, found, 0, NameFilter::Tag);
        const bool keyed = (is_class || is_struct) && !has_args && p->tentative == 0;
        if (keyed && !declares && found != 0) p->tag_uses.push(TagUse{key_tok, found, 0});
        if (!declares || p->tentative != 0) return true;
        p->parent = outer.parent;
        // "void f(class U* u)" declares U next to f, not among f's parameters.
        p->orphans = elaborated ? p->late_tags : outer.orphans;
        // Inside a function, clang's list has only what a declaration statement declares: U
        // of "class U* u;" but not of "sizeof(class U*)" or "A<class U> a;".
        ChildList unlisted = {};
        if (elaborated && !in_statement && p->scopes.data[scope].kind == ScopeKind::Block) p->orphans = &unlisted;
        // "template <> W<class X>& A<class X>::f();": the template heads are f's, not X's.
        Claim c = {};
        if (!elaborated) c = claim_heads(p, n.template_qualifiers, n.fixed_qualifiers, has_args);
        u32 cls = 0;
        if (c.is_template) {
            u32 tmpl = qualified ? declare_unnamed(p, DeclKind::ClassTemplate, n.name, tok, scope, 0)
                                 : declare(p, DeclKind::ClassTemplate, n.name, tok, scope, 0);
            note_template_name(p, n.name);
            ParentSave saved = parent_begin(p, tmpl);
            adopt(p, &c.own, tmpl);
            cls = declare_unnamed(p, DeclKind::Class, n.name, tok, scope, base_flags | kDeclTemplated);
            p->decls.data[tmpl].target = cls;
            parent_end(p, saved);
            adopt(p, &c.quals, cls);
        } else if (has_args || c.is_specialization) {
            cls = declare_unnamed(p, DeclKind::Class, n.name, tok, scope, base_flags | kDeclSpecialization);
            p->decls.data[cls].target = found;
            specialize_in_template_namespace(p, cls, found);
            if (p->explicit_instantiation != 0 && !c.is_specialization) {
                p->decls.data[cls].reserved |= kClassInstantiation;
            } else if (found != 0 && p->decls.data[found].kind == DeclKind::ClassTemplate) {
                p->decls.data[found].reserved |= kTemplateSpecialized;
            }
            adopt(p, &c.quals, cls);
            adopt(p, &c.own, cls);
            adopt(p, &ds->orphans, cls);
        } else {
            // A friend is not found by ordinary lookup until it is declared in its namespace,
            // but entering it does no harm here.
            cls = (ds->is_friend && found != 0) || qualified ? declare_unnamed(p, DeclKind::Class, n.name, tok, scope, base_flags)
                                                             : declare(p, DeclKind::Class, n.name, tok, scope, base_flags);
            adopt(p, &c.quals, cls);
        }
        if (ds->is_friend) p->decls.data[cls].flags |= kDeclFriend;
        // (A template first declared by a friend is not found by its name, [namespace.memdef]/3, as clang has it even for Microsoft.)
        if (ds->is_friend && c.is_template && found == 0 && !qualified) p->decls.data[p->decls.data[cls].parent].flags |= kDeclFriend;
        claim_set_owner(p, c, cls);
        if (found == 0) ds->type_decl = c.is_template ? p->decls.data[cls].parent : cls;
        if (model_bits != 0) syntax_of(p, cls)->extra |= model_bits;
        if (keyed && !(p->decls.data[cls].flags & kDeclSpecialization)) p->tag_uses.push(TagUse{key_tok, cls, 2});
        p->parent = my_parent;
        p->orphans = my_orphans;
        return true;
    }

    // A definition.
    ds->defines_tag = true;
    // ("struct A::C {};" where C is a typedef.)
    if (qualified && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Typedef && !p->lang_c && p->tentative == 0) fail(p, "a type alias cannot be defined as a class");  // (and read on)
    if (qualified && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Enum && !p->lang_c && p->tentative == 0) fail(p, "an enumeration is declared again as a class");  // (and read on)
    if (ds->is_friend) fail(p, "cannot define a type in a friend declaration");
    if (p->tentative != 0) {
        while (!at(p, Tok::LBrace) && !at(p, Tok::Eof) && !at(p, Tok::Semi)) bump(p);
        return at(p, Tok::LBrace) && skip_balanced(p);
    }
    u32 outer_scope = p->scope;
    u32 scope = c_tag_scope(p, scope_for_declaration(p, p->scope));
    u32 found = find_tag(p, n.decl, false);
    // ("template <class T> struct T::A {};": a parameter names no class whose members are defined.)
    if (qualified && !p->lang_c && n.name_tok >= 2 && p->toks.data[n.name_tok - 2].kind == Tok::Identifier && (n.name_tok == 2 || p->toks.data[n.name_tok - 3].kind != Tok::ColonColon)) {
        const u32 qualifier = lookup_unqualified(p, p->toks.data[n.name_tok - 2].ident);
        if (qualifier != 0 && p->decls.data[qualifier].kind == DeclKind::TemplateTypeParam) fail(p, "a template's parameter cannot qualify a class being defined");  // (and read on)
    }
    if (qualified && n.scope != 0) {
        scope = n.scope;
        // The class is declared, and its body looked up as if written, inside the qualifying
        // scope: the class that declares the class defined here, if that is another one the
        // scope leads to (one of the partial specializations of a template that only they
        // define, which "A<T>::" finds through the first of them).
        u32 inside = n.scope;
        if (n.template_qualifiers != 0) {
            // (Or a partial specialization of a template in it, "template <class T> template <class A> struct C<T*>::M<A*> { ... };".)
            u32 declared_in = 0;
            u32 declared = declared_in_written_specialization(p, n, false, &declared_in);
            if (declared != 0) {
                found = declared;
                inside = declared_in;
            }
        }
        scope = inside;
        // ("struct N::A {}" among the statements of a function, [class.pre].)
        if (!p->lang_c && p->scopes.data[n.scope].kind == ScopeKind::Namespace && (p->scopes.data[outer_scope].kind == ScopeKind::Block || p->scopes.data[outer_scope].kind == ScopeKind::Function))
            fail(p, "a namespace's class cannot be defined inside a function");  // (and read on)
        u32 redirect = scope_push(p, ScopeKind::Redirect, 0);
        Scope* r = &p->scopes.data[redirect];
        r->parent = inside;
        r->lexical = outer_scope;
        if (p->scopes.data[inside].flags & kScopeTemplated) r->flags |= kScopeTemplated;
        // (Of a namespace's: "struct N::S" in N itself.)
        if (p->tentative == 0 && !p->lang_c && p->scopes.data[n.scope].kind == ScopeKind::Namespace) note_extra_qualification(p, n.scope, n.name_tok);
        if (p->tentative == 0 && !p->lang_c) check_qualifier_enclosed(p, n.scope, n.decl);
        // ("struct A::B {};" where A declares no B.)
        // (One name before it only: "C::X::Y" may find Y through a base of C.)
        if (p->tentative == 0 && !p->lang_c && found == 0 && n.decl == 0 && !has_args && n.template_qualifiers == 0 && !(p->scopes.data[n.scope].flags & kScopeTemplated) &&
            n.name_tok >= 3 && p->toks.data[n.name_tok - 3].kind != Tok::ColonColon)
            fail(p, "no class of that name is declared in the scope that qualifies it");  // (and read on)
    }
    // ("class Foo::Bar {};" with no Foo anywhere.)
    if (qualified && n.scope == 0 && p->tentative == 0 && !p->lang_c && n.name_tok >= 2 && p->toks.data[n.name_tok - 1].kind == Tok::ColonColon && p->toks.data[n.name_tok - 2].kind == Tok::Identifier &&
        p->toks.data[n.name_tok - 2].reserved == 0 && (n.name_tok == 2 || p->toks.data[n.name_tok - 3].kind != Tok::ColonColon) && lookup_unqualified(p, p->toks.data[n.name_tok - 2].ident) == 0) {
        fail(p, "no namespace or class of the name before '::' is declared");  // (and read on)
    }
    p->parent = outer.parent;
    p->orphans = outer.orphans;
    Claim c = claim_heads(p, n.template_qualifiers, n.fixed_qualifiers, has_args);
    // ("template <> struct A<int>::B { ... };": the B of that instance alone. Where A<int> is
    // itself specialized, B is that class's own and no head is written.)
    // (Named through an alias, "typedef A<int> AI; template <> struct AI::B {", the head seems B's own.)
    const bool for_instance = qualified && !has_args && c.count != 0 && !c.is_template && (c.is_specialization || n.fixed_qualifiers == n.template_qualifiers) && found != 0 &&
                              p->decls.data[found].kind == DeclKind::Class;
    if (for_instance) c.is_specialization = false;
    // ("template <> template <class U> struct A<int>::B { ... };": the template B of that instance alone.)
    const bool template_for_instance = qualified && !has_args && c.is_template && c.count > 1 && c.quals.first == 0 && found != 0 && p->decls.data[found].kind == DeclKind::ClassTemplate;
    u32 cls = 0;
    u32 name = named ? n.name : 0;
    // ("template <int I> struct N::A {};" of a class N::A that is no template.)
    if (c.is_template && qualified && c.count == 1 && n.template_qualifiers == 0 && n.scope != 0 && p->scopes.data[n.scope].kind == ScopeKind::Namespace && found != 0 && p->decls.data[found].kind == DeclKind::Class && !has_args &&
        !p->lang_c && p->tentative == 0)
        fail(p, "a class is declared again as a class template");  // (and read on)
    if (c.is_template) {
        u32 tmpl = qualified ? declare_unnamed(p, DeclKind::ClassTemplate, name, tok, scope, 0)
                             : declare(p, DeclKind::ClassTemplate, name, tok, scope, 0);
        note_template_name(p, name);
        ParentSave saved = parent_begin(p, tmpl);
        adopt(p, &c.own, tmpl);
        cls = declare_unnamed(p, DeclKind::Class, name, tok, scope,
                              base_flags | kDeclTemplated | kDeclDefinition);
        p->decls.data[tmpl].target = cls;
        parent_end(p, saved);
        adopt(p, &c.quals, cls);
    } else if (has_args || c.is_specialization) {
        cls = declare_unnamed(p, DeclKind::Class, name, tok, scope, base_flags | kDeclSpecialization | kDeclDefinition);
        p->decls.data[cls].target = found;
        specialize_in_template_namespace(p, cls, found);
        if (found != 0 && p->decls.data[found].kind == DeclKind::ClassTemplate) p->decls.data[found].reserved |= kTemplateSpecialized;
        adopt(p, &c.quals, cls);
        adopt(p, &c.own, cls);
        adopt(p, &ds->orphans, cls);
    } else {
        cls = qualified ? declare_unnamed(p, DeclKind::Class, name, tok, scope, base_flags | kDeclDefinition)
                        : declare(p, DeclKind::Class, name, tok, scope, base_flags | kDeclDefinition);
        adopt(p, &c.quals, cls);
    }
    if (for_instance) {
        p->decls.data[cls].reserved |= kClassForInstance;
        p->decls.data[cls].target = found;
    }
    if (template_for_instance) p->decls.data[cls].reserved |= kClassTemplateForInstance;
    // ("struct A<int> {};" without "template <>", and "template <> struct B {};" where B is no template.)
    if (has_args && !qualified && c.count == 0 && p->explicit_instantiation == 0 && found != 0 && p->decls.data[found].kind == DeclKind::ClassTemplate) {
        fail(p, "a specialization is written after 'template <>'");
    }
    if (!has_args && !qualified && c.is_specialization) fail(p, "extraneous 'template <>': this class is no specialization");
    claim_set_owner(p, c, cls);
    ds->tag_decl = cls;
    ds->type_decl = cls;

    u32 class_scope = scope_push(p, ScopeKind::Class, cls);
    p->decls.data[cls].own_scope = class_scope;
    // A class's members are private until it says otherwise; a struct's and a union's public.
    if (class_scope != 0) p->scopes.data[class_scope].flags = static_cast<u8>(p->scopes.data[class_scope].flags | ((is_class ? kDeclPrivate : kDeclPublic) << 2));
    if (qualified && found != 0 && !has_args && !c.is_specialization) {
        // "struct A::B { ... };": the B declared inside A is this one.
        u32 declared = p->decls.data[found].kind == DeclKind::ClassTemplate ? p->decls.data[found].target : found;
        if (declared != 0 && p->decls.data[declared].kind == DeclKind::Class) {
            // (Where one instance's was defined first, "template <> struct A<int>::B { ... };", its scope stood in for this one.)
            const u32 before = p->decls.data[declared].own_scope;
            const bool replaces = before != 0 && !for_instance && !template_for_instance &&
                                  (p->decls.data[p->scopes.data[before].owner].reserved & (kClassForInstance | kClassTemplateForInstance)) != 0;
            // ("struct A::B {}; struct A::B {};": of no template, so it is one class defined twice.)
            if (before != 0 && !for_instance && !template_for_instance && !c.is_template && c.count == 0 && n.template_qualifiers == 0 && !p->lang_c && p->decls.data[found].kind == DeclKind::Class &&
                !(p->scopes.data[scope].flags & kScopeTemplated)) {
                fail(p, "a class is defined twice in one scope");  // (and read on)
            }
            if (before == 0 || replaces) p->decls.data[declared].own_scope = class_scope;
            if (replaces) link_specialization(p, class_scope, before);
        }
    }
    if (!qualified && name != 0 && p->scopes.data[scope].kind == ScopeKind::Class) {
        // In a specialization, whose template has a member class of that name too: "R<int>::In::f" is looked up in the template's first.
        const u32 general = general_member_class_scope(p, scope, name);
        if (general != 0 && general != class_scope) link_specialization(p, general, class_scope);
    }
    if (name != 0) declare_hidden(p, DeclKind::Class, name, class_scope, cls);
    if (c.is_template && !qualified && p->decls.data[cls].parent != 0) link_earlier_specializations(p, p->decls.data[cls].parent, class_scope);
    if ((has_args || c.is_specialization || for_instance || template_for_instance) && found != 0) {
        // Names looked up through the template are also looked for in its specializations.
        bool dependent = false;
        u32 primary = qualifier_scope(p, found, &dependent);
        if (primary != 0) {
            link_specialization(p, primary, class_scope);
        } else if (!dependent) {
            // A template that is only ever declared, and defined by its specializations:
            // "A<T>::" then looks in the first of those, which is better than nowhere.
            u32 primary_class = p->decls.data[found].kind == DeclKind::ClassTemplate ? p->decls.data[found].target : found;
            if (primary_class != 0 && p->decls.data[primary_class].kind == DeclKind::Class) {
                p->decls.data[primary_class].own_scope = class_scope;
            }
        }
    }
    bool ok = true;
    // What the base clause declares (the parameters of a function type among a base's template
    // arguments) is the class's.
    p->parent = cls;
    p->orphans = nullptr;
    if (eat(p, Tok::Colon)) {
        // "class X" in there declares X after everything else the clause declares.
        ChildList tags = {};
        ChildList* saved_tags = p->late_tags;
        p->late_tags = &tags;
        ok = parse_base_clause(p, class_scope);
        p->late_tags = saved_tags;
        give(p, &tags);
    }
    u32 brace_tok = p->pos;
    if (p->explicit_instantiation != 0 && has_args && at(p, Tok::LBrace) && p->class_depth == 0) fail(p, "a class cannot be defined in an explicit instantiation");
    ok = ok && expect(p, Tok::LBrace, "expected '{' to start the class");

    u32 saved_first = p->head_first;
    u32 saved_count = p->head_count;
    p->head_first += p->head_count;
    p->head_count = 0;
    p->parent = cls;
    p->orphans = nullptr;
    u32 saved_greater = nest_begin(p);
    u32 deferred_from = p->deferred.count;
    ++p->class_depth;
    ok = ok && parse_braced_declarations(p, DeclCtx::Class, "expected '}' to end the class");
    --p->class_depth;
    if (ok) {
        bump(p);
        DeclSyntax* syntax = syntax_of(p, cls);
        syntax->spec_first = key_tok;
        syntax->spec_end = brace_tok;
        if ((is_class || is_struct) && !(p->decls.data[cls].flags & kDeclSpecialization)) p->tag_uses.push(TagUse{key_tok, qualified && found != 0 ? found : cls, 1});
        syntax->decl_end = p->pos;
        if (is_final) syntax->extra |= kSyntaxFinal;
        syntax->extra |= model_bits;
        if (kw_of(p->toks.data[key_tok]) == Kw::interface_) {
            // The functions of an "__interface" are pure virtual, written so or not.
            for (u32 f = p->decls.data[cls].first_child; f != 0; f = p->decls.data[f].next) {
                if (p->decls.data[f].kind != DeclKind::Function) continue;
                syntax_of(p, f)->extra |= kSyntaxVirtual | kSyntaxPure;
                p->virtual_names.push(p->decls.data[f].name);
            }
        }
        p->scopes.data[class_scope].flags |= kScopeComplete;
        if (p->class_depth == 0) ok = run_deferred(p, deferred_from);
    } else if (p->class_depth == 0 && p->tentative == 0 && at(p, Tok::Eof) && p->deferred.count > deferred_from && p->decls.data[cls].name != 0) {
        // (The '}' was left out: the members' bodies are read all the same, or every name in them is said to be undeclared.)
        p->scopes.data[class_scope].flags |= kScopeComplete;
        const u32 end = p->pos;
        run_deferred(p, deferred_from);
        p->pos = end;
    }
    nest_end(p, saved_greater);
    p->head_first = saved_first;
    p->head_count = saved_count;
    p->scope = outer_scope;
    p->parent = my_parent;
    p->orphans = my_orphans;
    return ok;
}

bool qualifier_names_parameter(Parser* p, u32 name_tok);

bool parse_enum_specifier(Parser* p, DeclSpec* ds, const ParentSave& outer) {
    u32 key_tok = p->pos;
    bump(p);
    bool scoped = eat_kw(p, Kw::class_) || eat_kw(p, Kw::struct_);
    skip_attributes(p);
    NameInfo n = {};
    bool named = false;
    if (at_ident(p) || at(p, Tok::ColonColon)) {
        if (!parse_name(p, &n, kNameNoGuess | kNameTag)) return false;
        named = true;
    }
    skip_attributes(p);
    ds->has_type = true;
    if (scoped && !named && !p->lang_c && p->tentative == 0) fail(p, "a scoped enumeration needs a name");  // (and read on)
    // ("enum class F int;": the ':' is missing.)
    if (scoped && named && !p->lang_c && p->tentative == 0 && is_builtin_type(kw(p))) fail(p, "expected ':', '{' or ';' after the enumeration's name");
    bool qualified = (n.flags & kNameQualified) != 0;
    u32 under_first = 0;
    u32 under_end = 0;
    // (In a structure of C "enum E : 3;" is a bit-field without a name.)
    const bool bits = p->lang_c && p->scopes.data[p->scope].kind == ScopeKind::Class && (peek(p).kind == Tok::Number || peek(p).kind == Tok::LParen);
    if (at(p, Tok::Colon) && named && !bits) {
        bump(p);
        DeclSpec underlying = {};
        if (!parse_decl_specifiers(p, &underlying, DeclCtx::TypeOnly)) return false;
        if (!underlying.has_type) return fail(p, "expected the enum's underlying type");
        give(p, &underlying.orphans);
        under_first = underlying.first_tok;
        under_end = underlying.end_tok;
    } else if (at(p, Tok::Colon) && peek(p).kind == Tok::Identifier && !named) {
        bump(p);
        DeclSpec underlying = {};
        if (!parse_decl_specifiers(p, &underlying, DeclCtx::TypeOnly)) return false;
        give(p, &underlying.orphans);
        under_first = underlying.first_tok;
        under_end = underlying.end_tok;
    }
    u32 tok = named ? n.name_tok : key_tok;
    u32 name = named ? n.name : 0;
    u32 found = find_tag(p, n.decl, true);
    u32 scope = c_tag_scope(p, scope_for_declaration(p, p->scope));
    if (qualified && n.scope != 0) {
        scope = n.scope;
        if (n.template_qualifiers != 0) {
            // (Of a partial specialization's, "template <class T> enum A<T*>::E : int { a };": its enumerators are declared in it.)
            u32 declared_in = 0;
            if (const u32 declared = declared_in_written_specialization(p, n, true, &declared_in); declared != 0) {
                found = declared;
                scope = declared_in;
            } else if (found != 0 && p->decls.data[found].kind == DeclKind::Enum && p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Class) {
                scope = p->decls.data[found].scope;
            }
        }
    }
    ChildList* my_orphans = p->orphans;
    u32 my_parent = p->parent;
    u16 flags = scoped ? kDeclScoped : 0;

    if (!at(p, Tok::LBrace) || (named && key_tok + 1 == p->elaborated_only)) {
        if (!named) return fail(p, "expected an enum name or '{'");
        if (found == 0 && (n.kind == NameKind::Value || n.kind == NameKind::FuncTemplate) && !qualified && n.name != 0) {
            // ("enum E E()": a function of the name hides the enum from ordinary lookup but not from "enum E".)
            found = tag_behind(p, n.name, true);
        } else if (p->lang_c && named && n.decl != 0 && n.name != 0) {
            found = tag_behind(p, n.name, true);
        }
        // ("enum class N::E : int;": an enumeration is declared ahead by its own name, too.)
        if (qualified && at(p, Tok::Semi) && (scoped || under_first != 0) && !ds->is_friend && ((n.template_qualifiers == 0 && p->head_count == 0) || heads_all_take_parameters(p)) && p->explicit_instantiation == 0 && !p->lang_c && p->tentative == 0) {
            fail(p, "an enumeration cannot be declared ahead by a qualified name");  // (and read on)
        }
        ds->type_decl = found != 0 ? found : n.decl;
        // ("enum T::foo;", "enum T::bar {};": nothing is declared in what a parameter names. The first only from C++20 on.)
        if (qualified && !p->before_cxx20 && at(p, Tok::Semi) && (n.kind == NameKind::Dependent || n.dependent_scope) && !ds->is_friend && !p->lang_c && p->tentative == 0 && qualifier_names_parameter(p, n.name_tok)) {
            fail(p, "what a template's parameter qualifies cannot be declared");  // (and read on)
        }
        // ("enum ::T {};" where T is a typedef.)
        if (qualified && at(p, Tok::LBrace) && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Typedef && !p->lang_c && p->tentative == 0) fail(p, "a type alias cannot be defined as an enumeration");  // (and read on)
        // ("typedef int E; enum E a;": "enum" names an enumeration by its own name only.)
        const u32 named_by = found != 0 ? found : n.decl;
        if (!at(p, Tok::Semi) && !qualified && !p->lang_c && p->tentative == 0 && named_by != 0 && p->decls.data[named_by].kind == DeclKind::Typedef && tag_behind(p, n.name, true) == 0) {
            fail(p, "a type alias cannot be named with 'enum'");  // (and read on)
        }
        bool declares = at(p, Tok::Semi) ? !qualified : (found == 0 && !qualified && n.kind == NameKind::Unknown);
        // ("enum S e;" of a class.)
        if (!declares && found == 0 && p->tentative == 0 && !p->lang_c && n.decl != 0 && (p->decls.data[n.decl].kind == DeclKind::Class || p->decls.data[n.decl].kind == DeclKind::ClassTemplate)) {
            fail(p, "this name was declared as another kind of tag");  // (and read on)
        }
        if (!declares || p->tentative != 0) return true;
        p->parent = outer.parent;
        p->orphans = at(p, Tok::Semi) ? outer.orphans : nullptr;
        Claim c = claim_heads(p, n.template_qualifiers, n.fixed_qualifiers, false);
        u32 e = declare(p, DeclKind::Enum, name, tok, scope, flags);
        adopt(p, &c.quals, e);
        adopt(p, &c.own, e);
        claim_set_owner(p, c, e);
        if (found == 0) ds->type_decl = e;
        if (under_first != 0) {
            DeclSyntax* syntax = syntax_of(p, e);
            syntax->spec_first = under_first;
            syntax->spec_end = under_end;
        }
        p->parent = my_parent;
        p->orphans = my_orphans;
        return true;
    }

    ds->defines_tag = true;
    if (p->tentative != 0) return skip_balanced(p);
    if (qualified && (n.kind == NameKind::Dependent || n.dependent_scope) && !p->lang_c && qualifier_names_parameter(p, n.name_tok)) {
        fail(p, "what a template's parameter qualifies cannot be declared");  // (and read on)
    }
    // ("enum N::X {}" of a class N::X.)
    if (qualified && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Class && !p->lang_c) fail(p, "a class is declared again as an enumeration");  // (and read on)
    // ("enum N::X {}" where N declares no X.)
    if (qualified && found == 0 && n.decl == 0 && n.scope != 0 && n.template_qualifiers == 0 && !p->lang_c && !(p->scopes.data[n.scope].flags & kScopeTemplated) && n.name_tok >= 2 &&
        p->toks.data[n.name_tok - 3 < p->toks.count ? n.name_tok - 3 : 0].kind != Tok::ColonColon) {
        fail(p, "no enumeration of that name is declared in the scope that qualifies it");  // (and read on)
    }
    p->parent = outer.parent;
    p->orphans = outer.orphans;
    Claim c = claim_heads(p, n.template_qualifiers, n.fixed_qualifiers, false);
    u32 e = qualified ? declare_unnamed(p, DeclKind::Enum, name, tok, scope, flags | kDeclDefinition)
                      : declare(p, DeclKind::Enum, name, tok, scope, flags | kDeclDefinition);
    adopt(p, &c.quals, e);
    adopt(p, &c.own, e);
    claim_set_owner(p, c, e);
    ds->tag_decl = e;
    ds->type_decl = e;
    if (under_first != 0) {
        DeclSyntax* syntax = syntax_of(p, e);
        syntax->spec_first = under_first;
        syntax->spec_end = under_end;
    }

    u32 outer_scope = p->scope;
    if (qualified && n.scope != 0) {
        // (Its enumerators' values name what the qualifying scope declares first, as a class's body does, "enum class A::E : int { a = size };".)
        const u32 redirect = scope_push(p, ScopeKind::Redirect, 0);
        Scope* r = &p->scopes.data[redirect];
        r->parent = scope;
        r->lexical = outer_scope;
        if (p->scopes.data[scope].flags & kScopeTemplated) r->flags |= kScopeTemplated;
    }
    u32 enum_scope = scope_push(p, ScopeKind::Enum, e);
    p->decls.data[e].own_scope = enum_scope;
    // "enum class A::E : T { ... }" for an "enum class E : T;" declared in A: what is looked up
    // in that declaration's scope is in this one. (A definition written with a qualifier goes
    // by no name of its own.)
    if (qualified && found != 0 && found != e && p->decls.data[found].kind == DeclKind::Enum && p->decls.data[found].own_scope == 0) {
        p->decls.data[found].own_scope = enum_scope;
    }
    p->parent = e;
    p->orphans = nullptr;
    u32 saved_greater = nest_begin(p);
    bump(p);  // {
    bool ok = true;
    while (ok && !at(p, Tok::RBrace)) {
        if (!at_ident(p)) {
            ok = fail(p, "expected an enumerator");
            break;
        }
        u32 enumerator_name = cur(p).ident;
        u32 enumerator_tok = p->pos;
        bump(p);
        skip_attributes(p);
        u32 value = 0;
        if (eat(p, Tok::Equal)) {
            p->node = 0;
            ok = parse_constant_expression(p);
            value = p->node;
        }
        // It is declared after its own value: "A = A" would name an outer A.
        u32 one = declare(p, DeclKind::Enumerator, enumerator_name, enumerator_tok, scoped ? enum_scope : scope, 0);
        if (one != 0) p->decls.data[one].init = value;
        if (!scoped) {
            // Also reachable as E::A.
            u32* slot = name_slot(p, enum_scope, enumerator_name);
            *slot = one;
        }
        if (!eat(p, Tok::Comma)) break;
    }
    ok = ok && expect(p, Tok::RBrace, "expected '}' to end the enum");
    nest_end(p, saved_greater);
    p->scope = outer_scope;
    p->parent = my_parent;
    p->orphans = my_orphans;
    return ok;
}

// ---- declarators ----------------------------------------------------------------------------

// In C, "f(a, b)": an identifier list (K&R), whose parameters are typed by the declarations
// between it and the body, or are int. An identifier that names a type is a parameter's type.
static bool at_identifier_list_name(Parser* p) {
    if (!p->lang_c || !at_ident(p) || (peek(p).kind != Tok::Comma && peek(p).kind != Tok::RParen)) return false;
    u32 found = lookup_unqualified(p, cur(p).ident);
    if (found == 0) return true;
    DeclKind kind = p->decls.data[found].kind;
    return kind != DeclKind::Typedef && kind != DeclKind::Class && kind != DeclKind::Enum;
}

// Whether specifiers `ds` are the name of a type that is void itself, through typedefs that depend on no template: "typedef void V;".
static bool names_void(Parser* p, const DeclSpec& ds) {
    u32 decl = ds.type_decl;
    u32 first = ds.first_tok;
    u32 end = ds.end_tok;
    for (u32 steps = 0; steps < 8; ++steps) {
        if (first >= end || end > p->toks.count) return false;
        if (steps != 0 && end == first + 1 && kw_of(p->toks.data[first]) == Kw::void_) return true;
        for (u32 t = first; t < end; ++t) {
            if (p->toks.data[t].kind != Tok::Identifier && p->toks.data[t].kind != Tok::ColonColon) return false;
        }
        if (decl == 0 || p->decls.data[decl].kind != DeclKind::Typedef || (p->decls.data[decl].flags & kDeclDependent)) return false;
        const DeclSyntax* sx = syntax_of(p, decl);
        // (Nothing in its declarator but the name: no "typedef void *V;".)
        if (sx->decl_end > sx->decl_first + 1 || (sx->decl_end == sx->decl_first + 1 && sx->decl_first != p->decls.data[decl].tok)) return false;
        first = sx->spec_first;
        end = sx->spec_end;
        if (first < end && kw_of(p->toks.data[first]) == Kw::typedef_) ++first;
        decl = p->decls.data[decl].target;
    }
    return false;
}

// At a C parameter with no name and no declarator: an error where its type is "void" and it is not the list's only one, or is
// given a storage class.
static void check_bare_void(Parser* p, const DeclSpec& ds, bool first) {
    bool is_void = names_void(p, ds);
    bool stored = false;
    bool other = false;
    for (u32 t = ds.first_tok; t < ds.end_tok && t < p->toks.count; ++t) {
        const Kw word = kw_of(p->toks.data[t]);
        if (word == Kw::void_) is_void = true;
        else if (word == Kw::register_ || word == Kw::auto_ || word == Kw::static_ || word == Kw::extern_) stored = true;
        else if (word != Kw::const_ && word != Kw::volatile_) other = true;
    }
    if (!is_void || (other && !names_void(p, ds))) return;
    if (stored) fail(p, "a parameter of type 'void' takes no storage class");  // (and read on)
    else if (!first || !at(p, Tok::RParen)) fail(p, "'void' must be the only parameter");  // (and read on)
}

// Whether "decltype(auto)" is among the specifiers. ("C<decltype(x)> auto" and "alignas(decltype(x)) auto" are no such thing.)
static bool decltype_written(const Parser* p, const DeclSpec& ds) {
    for (u32 t = ds.first_tok; t + 2 < ds.end_tok; ++t) {
        if (kw_of(p->toks.data[t]) == Kw::decltype_ && kw_of(p->toks.data[t + 2]) == Kw::auto_) return true;
    }
    return false;
}

bool parameter_clause(Parser* p, Declarator* d, bool strict, u32* proto_out) {
    u32 open = p->pos;
    if (!expect(p, Tok::LParen, "expected '('")) return false;
    u32 saved_greater = nest_begin(p);
    u32 outer_scope = p->scope;
    u32 proto = scope_push(p, ScopeKind::Function, 0);
    if (d->proto_scope == 0) d->proto_scope = proto;
    if (proto_out != nullptr) *proto_out = proto;
    ChildList* saved_orphans = p->orphans;
    if (p->tentative == 0) p->orphans = &d->params;
    bool ok = true;
    if (at_kw(p, Kw::void_) && peek(p).kind == Tok::RParen) bump(p);  // (void): no parameters
    for (bool first = true; !at(p, Tok::RParen); first = false) {
        if (eat(p, Tok::Ellipsis)) break;
        skip_attributes(p);
        bool explicit_object = eat_kw(p, Kw::this_);
        if (at_identifier_list_name(p)) {
            // (Its type, int until a declaration says otherwise, is read from no specifiers.)
            u32 name_tok = p->pos;
            u32 param = declare(p, DeclKind::Param, cur(p).ident, name_tok, proto, 0);
            if (param != 0) {
                DeclSyntax* syntax = syntax_of(p, param);
                syntax->spec_first = name_tok;
                syntax->spec_end = name_tok;
                syntax->decl_first = name_tok + 1;
                syntax->decl_end = name_tok + 1;
            }
            d->knr_open = open;
            bump(p);
            if (!eat(p, Tok::Comma)) break;
            continue;
        }
        DeclSpec ds = {};
        if (!parse_decl_specifiers(p, &ds, strict ? DeclCtx::ParamStrict : DeclCtx::Param) || (!ds.has_type && !(p->lang_c && p->pos > ds.first_tok))) {
            ok = fail(p, "expected a parameter's type");
            break;
        }
        Declarator pd = {};
        if (!parse_declarator(p, &pd, kDeclaratorParam | (strict ? u32{kDeclaratorStrict} : 0u))) {
            ok = false;
            break;
        }
        // (One alone with no name whose type is void by another name: no parameters, [dcl.fct]/4.)
        if (at(p, Tok::RParen) && !explicit_object && !pd.has_name && pd.first_tok == pd.end_tok && ds.first_tok == open + 1 && names_void(p, ds)) break;
        // (C: "void" with no name stands alone in the list, and takes no storage class.)
        if (p->lang_c && p->tentative == 0 && !pd.has_name && pd.first_tok == pd.end_tok) check_bare_void(p, ds, first);
        // (Not those of the function a function returns a pointer to, "void (*f())(int a[*]) {...}".)
        if (pd.star_bound != 0 && d->proto_scope == proto) d->param_star = pd.star_bound;
        skip_attributes(p);
        // ("auto (*p)() -> R" is a pointer to a function that returns R: its "auto" is no placeholder for a parameter.)
        if (ds.is_auto && !pd.has_trailing_return) d->auto_params = true;
        // ("void (*x)(auto y)": only a function or a lambda takes such a parameter.)
        if (pd.auto_params && !p->lang_c && p->tentative == 0) fail(p, "'auto' is not allowed in the parameters of a parameter");  // (and read on)
        if (ds.is_auto && !pd.has_trailing_return && !p->lang_c && p->tentative == 0 && decltype_written(p, ds)) fail(p, "'decltype(auto)' is not allowed in a parameter");  // (and read on)
        u32 param = declare(p, DeclKind::Param, pd.has_name ? pd.name : 0, pd.has_name ? pd.name_tok : ds.first_tok, proto,
                            pd.is_pack ? kDeclPack : 0);
        adopt(p, &ds.orphans, param);
        adopt(p, &pd.params, param);
        if (param != 0 && explicit_object) p->decls.data[param].reserved |= kParamExplicitObject;
        if (param != 0) {
            DeclSyntax* syntax = syntax_of(p, param);
            syntax->spec_first = ds.first_tok;
            syntax->spec_end = ds.end_tok;
            syntax->decl_first = pd.first_tok;
            syntax->decl_end = pd.end_tok;
        }
        if (eat(p, Tok::Equal)) {
            ParentSave saved = parent_begin(p, param);
            ok = parse_initializer_clause(p);
            parent_end(p, saved);
            if (!ok) break;
            if (param != 0) p->decls.data[param].init = p->node;
        }
        if (at(p, Tok::Ellipsis)) {
            // "int..." without a comma: a C variadic function, which C does not allow.
            if (p->lang_c && p->tentative == 0) fail(p, "a comma is wanted before \"...\"");  // (and read on)
            bump(p);
            break;
        }
        if (!eat(p, Tok::Comma)) break;
        if (at(p, Tok::RParen)) {
            ok = fail(p, "expected a parameter after ','");
            break;
        }
    }
    p->orphans = saved_orphans;
    p->scope = outer_scope;
    nest_end(p, saved_greater);
    // ("void f(int [] p)": the brackets were read as part of a parameter with no name.)
    const bool misplaced = ok && p->pos != 0 && p->toks.data[p->pos - 1].kind == Tok::RSquare && at(p, Tok::Identifier);
    return ok && expect(p, Tok::RParen, misplaced ? kBracketsBeforeName : "expected ')' after the parameters");
}

// At "(" after a declarator's name: parameters, or the start of an initializer?
bool looks_like_parameters(Parser* p, bool strict) {
    if (peek(p).kind == Tok::RParen) return true;
    // (No expression begins with "const": what is wrong further on is wrong in a parameter list, "void f(const T& x {".)
    if (peek(p).kind == Tok::Identifier && peek(p).reserved != 0 && kw_of(peek(p)) == Kw::const_) return true;
    Mark mark = look_begin(p);
    Declarator probe = {};
    bool ok = parameter_clause(p, &probe, strict, nullptr);
    look_end(p, mark);
    // ("void f(int a;) {": a body follows, so the ';' is a slip among parameters.)
    if (!ok && peek(p).kind == Tok::Identifier && peek(p).reserved != 0 && is_builtin_type(kw_of(peek(p)))) {
        Mark body = look_begin(p);
        ok = skip_balanced(p) && at(p, Tok::LBrace) && p->toks.data[p->pos - 2].kind == Tok::Semi;
        look_end(p, body);
    }
    return ok;
}

// At "(T::x);": one qualified name alone, and nothing after the parentheses.
static bool at_lone_qualified_name(Parser* p) {
    u32 k = 1;
    u32 parts = 0;
    for (; peek(p, k).kind == Tok::Identifier; k += 2) {
        ++parts;
        if (peek(p, k + 1).kind != Tok::ColonColon) break;
    }
    return parts >= 2 && peek(p, k).kind == Tok::Identifier && peek(p, k + 1).kind == Tok::RParen && peek(p, k + 2).kind == Tok::Semi;
}

// After "throw": "(static)", a storage class where an exception specification lists types.
static bool throws_storage_class(Parser* p) {
    if (!at(p, Tok::LParen) || peek(p).kind != Tok::Identifier) return false;
    const Kw k = kw_of(peek(p));
    return k == Kw::static_ || k == Kw::extern_;
}

// At "decltype(x)::*", a pointer to a member of the class x's type is?
static bool at_decltype_member_pointer(Parser* p) {
    if (!at_kw(p, Kw::decltype_) || peek(p).kind != Tok::LParen) return false;
    Mark mark = look_begin(p);
    bump(p);
    bool result = skip_balanced(p) && at(p, Tok::ColonColon) && peek(p).kind == Tok::Star;
    look_end(p, mark);
    return result;
}

// At "(" in a declarator: parentheses around a declarator, not a parameter list?
bool is_grouping(Parser* p, u32 flags) {
    const PpToken& next = peek(p);
    switch (next.kind) {
        case Tok::Star:
        case Tok::Amp:
        case Tok::AmpAmp:
        case Tok::LParen: return true;
        case Tok::Identifier:
        case Tok::ColonColon: break;
        case Tok::LSquare: return peek(p, 2).kind == Tok::LSquare;  // attributes, then presumably a declarator
        default: return false;
    }
    if (next.kind == Tok::Identifier && next.reserved != 0) {
        switch (kw_of(next)) {
            case Kw::cdecl_: case Kw::stdcall_: case Kw::fastcall_: case Kw::thiscall_: case Kw::vectorcall_: case Kw::regcall_: case Kw::pascal_:
            case Kw::operator_: case Kw::attribute: return true;  // ("void (__attribute__((format(printf, 1, 2))) *f)(const char*, ...)")
            case Kw::decltype_: {  // ("int (decltype(x)::*f)()")
                Mark mark = look_begin(p);
                bump(p);
                bool grouping = at_decltype_member_pointer(p);
                look_end(p, mark);
                return grouping;
            }
            default: return false;
        }
    }
    Mark mark = look_begin(p);
    bump(p);
    NameInfo n = {};
    bool grouping = false;
    if (parse_name(p, &n, kNameDeclarator | kNameNoGuess)) {
        if (at(p, Tok::ColonColon) && peek(p).kind == Tok::Star) {
            grouping = true;  // a pointer to member
        } else if (n.kind == NameKind::Dependent && at(p, Tok::RParen)) {
            // "(min)(args)" in a class with a dependent base that has a min: the name alone in
            // the parentheses is the declarator's, as a type's would not be there.
            grouping = !(flags & kDeclaratorAbstract);
        } else if (n.kind == NameKind::Type && at(p, Tok::RParen) && (peek(p).kind == Tok::LParen || peek(p).kind == Tok::LSquare) &&
                   !(flags & kDeclaratorAbstract)) {
            // "foo (bar)();" with "bar" a class: it names the function, hiding the class (a
            // parameter list could not stand without a name before it).
            grouping = true;
        } else if (n.kind == NameKind::Type || n.kind == NameKind::ClassTemplate || n.kind == NameKind::Dependent) {
            grouping = false;
        } else {
            grouping = !(flags & kDeclaratorAbstract);
        }
    }
    look_end(p, mark);
    return grouping;
}

bool parse_pointer_operators(Parser* p, bool* any) {
    for (;;) {
        skip_qualifiers(p);
        Tok k = tk(p);
        if (k == Tok::Star || k == Tok::Amp || k == Tok::AmpAmp || k == Tok::Caret) {
            bump(p);
            *any = true;
            if ((k == Tok::Amp || k == Tok::AmpAmp) && p->lang_c && p->tentative == 0) fail(p, "C has no references");
            // "int& const r": only a reference's type, through a typedef or a template's argument, may be qualified.
            if ((k == Tok::Amp || k == Tok::AmpAmp) && p->tentative == 0 && (at_kw(p, Kw::const_) || at_kw(p, Kw::volatile_))) {
                fail(p, "a reference cannot be const or volatile");
            }
            continue;
        }
        if (at_kw(p, Kw::decltype_) && peek(p).kind == Tok::LParen) {
            // A pointer to a member of a class named by decltype: decltype(x)::*.
            if (!at_decltype_member_pointer(p)) return true;
            u32 decltype_tok = p->pos;
            bump(p);
            bump(p);
            u32 node = p->node;
            u32 saved = nest_begin(p);
            bool ok = parse_expression(p);
            if (ok && p->tentative == 0 && p->node != 0) p->decltypes.put(decltype_tok, p->node);
            nest_end(p, saved);
            p->node = node;
            if (!ok || !expect(p, Tok::RParen, "expected ')' after decltype's operand")) return false;
            bump(p);
            bump(p);
            *any = true;
            continue;
        }
        if (at_ident(p) || k == Tok::ColonColon) {
            // A pointer to member: X::*.
            if (k != Tok::ColonColon && peek(p).kind != Tok::ColonColon && peek(p).kind != Tok::Less) return true;
            const bool looking = p->tentative != 0;
            Mark mark = look_begin(p);
            NameInfo n = {};
            bool ok = parse_name(p, &n, kNameDeclarator | kNameWantType) && at(p, Tok::ColonColon) && peek(p).kind == Tok::Star;
            if (!ok) {
                look_end(p, mark);
                return true;
            }
            if (looking) {
                look_keep(p, mark);
            } else {
                // (Read again: looking ahead records nothing of a template argument that is an expression, "D<2>::*".)
                look_end(p, mark);
                const u32 node = p->node;
                if (!parse_name(p, &n, kNameDeclarator | kNameWantType)) return false;
                p->node = node;
            }
            // (What a pointer to a member of it is made of then depends on where one is first needed: see inheritance_model.)
            u32 cls = n.decl;
            if (cls != 0 && p->decls.data[cls].kind == DeclKind::Typedef) cls = p->decls.data[cls].target;
            // ("int N::* p;" of a namespace N.)
            if (cls != 0 && p->tentative == 0 && (p->decls.data[cls].kind == DeclKind::Namespace || p->decls.data[cls].kind == DeclKind::NamespaceAlias)) {
                fail(p, "a pointer to a member needs a class before '::*'");  // (and read on)
            }
            if (cls != 0 && p->decls.data[cls].kind == DeclKind::Class && p->decls.data[cls].own_scope == 0) p->early_members.push(PackChange{p->pos, cls});
            bump(p);
            bump(p);
            *any = true;
            continue;
        }
        return true;
    }
}

// `first`: what the name's first type operator is: 0 none yet, 1 a parameter list, 2 another.
// "int []b" and "int [5][2] b", as Java and C# write an array.
bool brackets_before_name(const Parser* p) {
    u32 i = p->pos;
    while (p->toks.data[i].kind == Tok::LSquare) {
        u32 depth = 0;
        do {
            const Tok k = p->toks.data[i].kind;
            if (k == Tok::Eof || k == Tok::Semi) return false;
            depth += k == Tok::LSquare;
            depth -= k == Tok::RSquare;
            ++i;
        } while (depth != 0);
    }
    return i != p->pos && p->toks.data[i].kind == Tok::Identifier;
}

bool declarator_level(Parser* p, Declarator* d, u32 flags, u8* first, bool top) {
    bool pointers = false;
    if (!parse_pointer_operators(p, &pointers)) return false;
    if (!(flags & (kDeclaratorConversion | kDeclaratorNew))) {
        if (eat(p, Tok::Ellipsis)) d->is_pack = true;
        // (Said, and the name read as if the brackets were not there: "int []b = {1, 2};" has no more wrong with it.)
        if (at(p, Tok::LSquare) && (flags & kDeclaratorNamed) && !d->has_name && p->toks.data[p->pos + 1].kind != Tok::LSquare && brackets_before_name(p)) {
            fail(p, kBracketsBeforeName);
            while (at(p, Tok::LSquare)) {
                if (!skip_balanced(p)) return false;
            }
        }
        if (at(p, Tok::LParen) && is_grouping(p, flags)) {
            bump(p);
            u32 saved = nest_begin(p);
            bool ok = declarator_level(p, d, flags & ~u32{kDeclaratorMaybeInit}, first, false);
            nest_end(p, saved);
            if (!ok || !expect(p, Tok::RParen, "expected ')' in the declarator")) return false;
        } else if (!(flags & kDeclaratorAbstract) && !d->has_name &&
                   (at_ident(p) || at(p, Tok::ColonColon) || at_kw(p, Kw::operator_) || at(p, Tok::Tilde) || at_kw(p, Kw::decltype_))) {
            NameInfo n = {};
            if (!parse_name(p, &n, kNameDeclarator | kNameNoGuess)) return false;
            // ("R r(T(std::begin(a)), 1);" is a variable: no parameter is named so, whatever "a" is inside std.)
            if ((flags & kDeclaratorParam) && (n.flags & kNameQualified)) return fail(p, "a parameter's name cannot be qualified");
            // ("W w(Fn(&mul<5>));" likewise: no parameter's name has template arguments.)
            if ((flags & kDeclaratorParam) && (n.flags & kNameHasTemplateArgs)) return fail(p, "a parameter's name cannot have template arguments");
            d->has_name = true;
            d->name = n.name;
            d->name_tok = n.name_tok;
            d->flags = n.flags;
            d->name_decl = n.decl;
            d->template_qualifiers = n.template_qualifiers;
            d->fixed_qualifiers = n.fixed_qualifiers;
            d->has_template_args = (n.flags & kNameHasTemplateArgs) != 0;
            d->qualifier_dependent = n.dependent_scope;
            if ((n.flags & kNameQualified) && n.scope != 0) {
                // The rest is looked up as if written inside the qualifying scope.
                d->qualifier_scope = n.scope;
                d->outer_scope = p->scope;
                u32 redirect = scope_push(p, ScopeKind::Redirect, 0);
                Scope* r = &p->scopes.data[redirect];
                r->parent = n.scope;
                r->lexical = d->outer_scope;
                if (p->scopes.data[n.scope].flags & kScopeTemplated) r->flags |= kScopeTemplated;
                d->redirect_scope = redirect;
                if (p->tentative == 0 && !p->lang_c) note_extra_qualification(p, n.scope, n.name_tok);
                if (p->tentative == 0 && !p->lang_c) check_qualifier_enclosed(p, n.scope, n.decl);
                // ("template <typename T> void O<T>::Q::f(T)" where Q is a typedef of a class that is no template's: the
                // head is the member's own, as clang takes it.)
                if (p->head_count == 1 && n.template_qualifiers == 1 && n.fixed_qualifiers == 0 && !d->has_template_args && !(p->scopes.data[n.scope].flags & kScopeTemplated) &&
                    !p->heads.data[p->head_first].empty && n.name_tok >= 2 && p->toks.data[n.name_tok - 2].kind == Tok::Identifier) {
                    d->template_qualifiers = 0;
                    n.template_qualifiers = 0;
                }
                // ("TRotation<FReal, 3>::F(...)" of an explicit specialization: inside that
                // specialization, whose bases' names the rest may use.)
                if (p->head_count == 0 && n.fixed_qualifiers == n.template_qualifiers && !d->has_template_args) {
                    u32 specialization = written_specialization_scope(p, n.name_tok, n.scope);
                    if (specialization != 0) p->scopes.data[redirect].parent = specialization;
                } else if (p->head_count != 0 && n.template_qualifiers != 0 && !d->has_template_args) {
                    bool of_whole = false;
                    const u32 specialization = specialization_member_scope(p, n.name_tok, n.name, n.scope, n.template_qualifiers, n.fixed_qualifiers, &of_whole);
                    if (specialization != 0) p->scopes.data[redirect].parent = specialization;
                } else if (p->head_count == 1 && n.template_qualifiers == 0 && !d->has_template_args) {
                    // ("using RI = R<int>; template <class T> int RI::f(T)": a member template of a specialization, its head its own.)
                    u32 specialization = written_specialization_scope(p, n.name_tok, n.scope);
                    if (specialization != 0) p->scopes.data[redirect].parent = specialization;
                } else if (n.template_qualifiers != 0 && d->has_template_args) {
                    // ("template <class A> int R<int>::w<A*> = size;": a specialization of a template that specialization declares.)
                    const u32 specialization = written_member_scope(p, n.name_tok, n.scope, n);
                    if (specialization != 0) p->scopes.data[redirect].parent = specialization;
                }
            }
            skip_attributes(p);
        } else if (flags & kDeclaratorNamed) {
            return fail(p, "expected a name in the declaration");
        }
    }
    bool after_bound = false;
    for (;;) {
        if (at(p, Tok::LParen)) {
            if (flags & (kDeclaratorConversion | kDeclaratorNew)) break;
            bool strict = (flags & kDeclaratorStrict) != 0;
            // ("template <class T> int v(T::n);" is a variable made from T::n: a declaration of
            // a namespace with an unqualified name takes a dependent name for a type only with
            // "typename". One followed by a name, "T::type x", is still read as a parameter.)
            if ((flags & kDeclaratorMaybeInit) && d->redirect_scope == 0 && p->head_count != 0 && at_lone_qualified_name(p)) strict = true;
            // ("template <class T> X C<T>::value(T::value);": the same after the name of what was declared a variable, also "(T::a, T::b)".
            // What can only be parameters, "(int)" or "(decltype(C::value))", still declares a function, which is an error.)
            // (Right after the name: of "int (*S::fp)(int);" they are its type's.)
            if ((flags & kDeclaratorMaybeInit) && top && d->redirect_scope != 0 && p->pos == d->name_tok + 1 && peek(p).kind != Tok::RParen) {
                const u32 member = lookup_member(p, p->scopes.data[d->redirect_scope].parent, d->name);
                if (member != 0 && (p->decls.data[member].kind == DeclKind::Var || p->decls.data[member].kind == DeclKind::VarTemplate)) strict = true;
            }
            // (After the parameters of a pointer to function, "void (*f)(int)(g)": an initializer too, a function returning a function being none.)
            if ((flags & kDeclaratorMaybeInit) && top && d->has_name && !looks_like_parameters(p, strict)) break;
            // (After an array's bound, "char x[](\"hello\")": an initializer, there being no arrays
            // of functions.)
            if ((flags & kDeclaratorMaybeInit) && top && d->has_name && after_bound) break;
            u32 proto = 0;
            if (!parameter_clause(p, d, strict, &proto)) return false;
            if (*first == 0) *first = 1;
            bool has_exceptions = false;
            bool has_reference = false;  // (a ref-qualifier, which only the exception specification and what follows may come after)
            for (;;) {
                if (skip_attributes(p)) continue;
                Kw k = kw(p);
                if (k == Kw::noexcept_ || k == Kw::throw_) {
                    if (has_exceptions) fail(p, "this function has an exception specification already");  // (and read on)
                    has_exceptions = true;
                }
                if (k == Kw::const_ || k == Kw::volatile_ || k == Kw::restrict_ || k == Kw::unaligned) {
                    if (has_reference && !p->lang_c && p->tentative == 0) fail(p, "nothing more may follow the ref-qualifier");  // ("const && &", "& const")
                    bump(p);
                } else if (at(p, Tok::Amp) || at(p, Tok::AmpAmp)) {
                    if (has_reference && !p->lang_c && p->tentative == 0) fail(p, "a function has one ref-qualifier");
                    has_reference = true;
                    bump(p);
                } else if (k == Kw::noexcept_) {
                    u32 noexcept_tok = p->pos;
                    bump(p);
                    if (at(p, Tok::LParen) && p->class_depth != 0 && p->tentative == 0 && proto != 0) {
                        // In a class, a complete-class context: read with the bodies, when the
                        // members declared after it are known ("noexcept(_Calculate_noexcept<_Rng>())"
                        // of ranges::distance, a private member declared below).
                        DeferredParse later = {p->pos + 1, proto, 0, kDeferredNoexcept, 0};
                        p->deferred.push(later);
                        if (!skip_balanced(p)) return fail(p, "expected ')' after noexcept's condition");
                    } else if (at(p, Tok::LParen)) {
                        bump(p);
                        u32 saved = nest_begin(p);
                        u32 saved_scope = p->scope;
                        p->scope = proto;
                        bool ok = parse_constant_expression(p);
                        if (ok && p->tentative == 0 && p->node != 0) p->noexcepts.put(noexcept_tok, p->node);
                        p->scope = saved_scope;
                        nest_end(p, saved);
                        if (!ok || !expect(p, Tok::RParen, "expected ')' after noexcept's condition")) return false;
                    }
                } else if (k == Kw::throw_) {
                    bump(p);
                    // ("throw(int)" lists types: "throw()" is "noexcept".)
                    if (p->tentative == 0 && !p->lang_c && at(p, Tok::LParen) && peek(p).kind != Tok::RParen) p->odd_forms.push(p->pos - 1);
                    if (throws_storage_class(p)) return fail(p, "expected a type");
                    // ("throw(0)": types are listed.)
                    if (p->tentative == 0 && at(p, Tok::LParen) && (peek(p).kind == Tok::Number || (peek(p).kind >= Tok::StringLiteral && peek(p).kind <= Tok::Utf32StringLiteral))) return fail(p, "expected a type");
                    if (at(p, Tok::LParen) && !skip_balanced(p)) return fail(p, "expected ')'");
                } else if (at(p, Tok::Arrow)) {
                    if (d->has_trailing_return) fail(p, "this function has a return type after '->' already");  // (and read on)
                    if (kw_of(peek(p)) == Kw::enum_) p->odd_forms.push(p->pos);
                    bump(p);
                    u32 saved_scope = p->scope;
                    p->scope = proto;
                    // What the return type declares (a function type's parameters) comes before
                    // the function's own parameters in clang's list.
                    ChildList own = d->params;
                    ChildList* saved_orphans = p->orphans;
                    if (p->tentative == 0) {
                        d->params = {};
                        p->orphans = &d->params;
                    }
                    bool ok = parse_return_type_after_arrow(p);
                    if (p->tentative == 0) {
                        p->orphans = saved_orphans;
                        append_list(p, &d->params, &own);
                    }
                    p->scope = saved_scope;
                    if (!ok) return false;
                    d->has_trailing_return = true;
                } else {
                    break;
                }
            }
        } else if (at(p, Tok::LSquare) && peek(p).kind != Tok::LSquare) {
            if (flags & kDeclaratorConversion) break;
            u32 open_tok = p->pos;
            bump(p);
            u32 saved = nest_begin(p);
            p->node = 0;
            // (C99's "int a[static const restrict n]" and "int a[*]" of a parameter.)
            if (p->lang_c) {
                bool said = false;
                bool sized = false;  // "static" asks for a size
                while (at_kw(p, Kw::static_) || at_kw(p, Kw::const_) || at_kw(p, Kw::volatile_) || at_kw(p, Kw::restrict_)) {
                    said = true;
                    sized = sized || at_kw(p, Kw::static_);
                    bump(p);
                }
                // (Only a parameter's first bound says these.)
                if (said && p->tentative == 0 && (!(flags & kDeclaratorParam) || d->bound_seen)) fail(p, "'static' and qualifiers in '[]' are for a parameter's first bound");  // (and read on)
                if (sized && p->tentative == 0 && at(p, Tok::RSquare)) fail(p, "'static' in '[]' needs a size after it");  // (and read on)
            }
            if ((p->lang_c || (flags & kDeclaratorParam)) && at(p, Tok::Star) && peek(p).kind == Tok::RSquare) {
                // ("[*]": clang has it in C++ too.)
                if (flags & kDeclaratorParam) d->star_bound = p->pos;
                bump(p);
            }
            bool ok = at(p, Tok::RSquare) || (((flags & kDeclaratorNew) && d->first_bound == 0) ? parse_expression(p) : parse_assignment_expression(p));
            nest_end(p, saved);
            if (!ok || !expect(p, Tok::RSquare, "expected ']' after the array bound")) return false;
            // ("int a[nullptr];": no bound is a null pointer.)
            if (p->tentative == 0 && !p->lang_c && p->pos == open_tok + 3 && kw_of(p->toks.data[open_tok + 1]) == Kw::nullptr_) fail(p, "an array bound is a whole number");  // (and read on)
            // (Of "new int[][2]" the first bound is left out: the 2 is no bound of the new.)
            if (d->first_bound == 0 && !((flags & kDeclaratorNew) && d->bound_seen)) d->first_bound = p->node;
            d->bound_seen = true;
            if (p->node != 0) p->bounds.put(open_tok, p->node);
            if (*first == 0) *first = 2;
            after_bound = true;
            // ("void a(void p[]())": there is no array of functions. (In C++ "int a[2](1, 2)" fills an array.))
            if ((p->lang_c || (flags & kDeclaratorParam)) && p->tentative == 0 && at(p, Tok::LParen)) fail(p, "an array of functions");  // (and read on)
        } else if (skip_attributes(p)) {
            continue;
        } else {
            break;
        }
    }
    if (pointers && *first == 0) *first = 2;
    return true;
}

bool at_decl_specifier_keyword(Kw k) {
    switch (k) {
        case Kw::typedef_: case Kw::static_: case Kw::extern_: case Kw::register_: case Kw::thread_local_: case Kw::thread:
        case Kw::constexpr_: case Kw::constinit_: case Kw::consteval_: case Kw::inline_: case Kw::friend_: case Kw::mutable_:
        case Kw::class_: case Kw::struct_: case Kw::union_: case Kw::interface_: case Kw::enum_: case Kw::forceinline:
        case Kw::virtual_: case Kw::explicit_: case Kw::const_: case Kw::volatile_: case Kw::noreturn_: case Kw::unaligned:
        case Kw::cdecl_: case Kw::stdcall_: case Kw::fastcall_: case Kw::thiscall_: case Kw::vectorcall_: case Kw::regcall_: case Kw::pascal_:
            return true;
        default: return false;
    }
}

// Whether `decl` is a typedef of a function type written "typedef R F(args);" or "typedef R (F)(args);", its name followed by "(", or
// "using F = R(args);".
static bool names_function_typedef(const Parser* p, u32 decl) {
    if (decl == 0 || p->decls.data[decl].kind != DeclKind::Typedef) return false;
    if (decl < p->syntax.count && (p->syntax.data[decl].extra & kSyntaxOfFunction)) return true;
    u32 tok = p->decls.data[decl].tok;
    if (tok == 0 || tok + 1 >= p->toks.count) return false;
    // ("typedef void (F)(int);": the name is in parentheses.)
    if (p->toks.data[tok + 1].kind == Tok::RParen && tok + 2 < p->toks.count && p->toks.data[tok - 1].kind == Tok::LParen) return p->toks.data[tok + 2].kind == Tok::LParen;
    return p->toks.data[tok + 1].kind == Tok::LParen;
}

u32 declaring_scope(const Parser* p, const Declarator* d) {
    return scope_for_declaration(p, d->redirect_scope != 0 ? d->outer_scope : p->scope);
}

// Whether the qualifier written before the name at `name_tok` mentions a template parameter.
bool qualifier_names_parameter(Parser* p, u32 name_tok) {
    u32 names[16] = {};
    if (qualifier_names(p, name_tok, names, 16) == 0) return false;
    for (u32 t = names[0]; t < name_tok; ++t) {
        if (!is_ident(p->toks.data[t])) continue;
        u32 found = lookup_unqualified(p, p->toks.data[t].ident);
        if (found == 0) continue;
        DeclKind kind = p->decls.data[found].kind;
        if (kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam) return true;
    }
    return false;
}

// The namespace that template `decl`, named in the namespace of `scope`, is declared in: an inline namespace of that one, or `scope`.
static u32 template_home(const Parser* p, u32 decl, u32 scope) {
    const u32 home = decl != 0 ? p->decls.data[decl].scope : scope;
    for (u32 at = home; at != scope; at = p->scopes.data[at].parent) {
        const u32 owner = p->scopes.data[at].owner;
        if (at <= 1 || p->scopes.data[at].kind != ScopeKind::Namespace || owner == 0 || !(p->decls.data[owner].flags & kDeclInline)) return scope;
    }
    return home;
}

// Whether "template <>" is among the heads written before the declaration that begins at `first`.
static bool specialized_head_before(const Parser* p, u32 first) {
    for (u32 t = first; t > 2 && first - t < 64; --t) {
        const Tok kind = p->toks.data[t - 1].kind;
        if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::RBrace) break;
        if (kind == Tok::Greater && p->toks.data[t - 2].kind == Tok::Less && kw_of(p->toks.data[t - 3]) == Kw::template_) return true;
    }
    return false;
}

// Declares what a declarator with its specifiers declares.
u32 declare_entity(Parser* p, DeclSpec* ds, Declarator* d, DeclCtx ctx) {
    if (p->tentative != 0) return 0;
    if (d->name == kNameLiteralOperator && d->is_function && d->auto_params && !p->lang_c && p->tentative == 0) fail(p, "a literal operator cannot have 'auto' parameters");  // (and read on)
    if (d->name == kNameLiteralOperator && d->is_function && p->c_linkage != 0 && !p->lang_c) fail(p, "a literal operator must have C++ linkage");  // (and read on)
    // ("template <char... C> int operator""_x(unsigned long long)": a template's takes its characters as arguments, and no parameter.)
    if (d->name == kNameLiteralOperator && d->is_function && p->head_count == 1 && d->params.first != 0 && !p->lang_c && ds->is_friend == false) {
        for (u32 t = ds->first_tok; t > 2 && ds->first_tok - t < 24; --t) {
            if (p->toks.data[t - 1].kind != Tok::Ellipsis) continue;
            fail(p, "a literal operator template cannot have parameters");  // (and read on)
            break;
        }
    }
    if (p->explicit_instantiation != 0 && !ds->is_typedef) {
        // "template void f<int>(int a);" declares nothing new, not even a. (It is noted, for
        // semantic analysis to find the instance it defines: no name finds it.)
        // (A static data member, "template int X<int>::m;", and a variable template's instance, "template int
        // vt<int>;", are noted as a function is.)
        // ("template int A<int>::m = 1;": an instantiation defines nothing of its own.)
        if (!d->is_function && (at(p, Tok::Equal) || at(p, Tok::LBrace))) fail(p, "a variable cannot be defined in an explicit instantiation");  // (and read on)
        // ("template void operator+;")
        if (!d->is_function && d->name >= kNameOperatorTok) fail(p, "an explicit instantiation of an operator declares a function");  // (and read on)
        // ("template constexpr int f(int);", "template inline void g();": what is instantiated says neither.)
        for (u32 tok = ds->first_tok; d->is_function && tok < d->name_tok && tok < p->toks.count; ++tok) {
            const Kw word = kw_of(p->toks.data[tok]);
            if (word == Kw::constexpr_ || word == Kw::inline_ || word == Kw::consteval_) fail(p, "an explicit instantiation cannot be declared \"inline\" or \"constexpr\"");  // (and read on)
        }
        if (d->name != 0 && (d->is_function || d->qualifier_scope != 0 || d->has_template_args)) {
            u32 scope = d->qualifier_scope != 0 ? d->qualifier_scope : declaring_scope(p, d);
            u32 noted = declare_unnamed(p, DeclKind::Function, (d->flags & kNameIsConstructor) ? kNameConstructor : d->name, d->name_tok, scope, kDeclSpecialization);
            DeclSyntax* syntax = syntax_of(p, noted);
            syntax->spec_first = ds->first_tok;
            syntax->spec_end = ds->end_tok;
            syntax->decl_first = d->first_tok;
            syntax->decl_end = d->end_tok;
            p->decls.data[noted].reserved |= kFunctionInstantiation;
        }
        d->params = {};
        ds->orphans = {};
        return 0;
    }
    DeclKind kind = DeclKind::Var;
    // ("struct S { int S::f(); };" declares S's f as "int f();" does, as cl and clang-cl take it.)
    if (ctx == DeclCtx::Class && !ds->is_friend && d->qualifier_scope != 0 && d->qualifier_scope == declaring_scope(p, d)) {
        d->qualifier_scope = 0;
        d->template_qualifiers = 0;
        d->fixed_qualifiers = 0;
        d->flags &= ~u32{kNameQualified};
    }
    bool qualified = d->qualifier_scope != 0 || (d->flags & kNameQualified);
    if (ds->is_typedef) {
        kind = DeclKind::Typedef;
    } else if (d->is_function || (d->plain && !ds->is_friend && names_function_typedef(p, ds->type_decl))) {
        // ("typedef int F(int); F f;" declares a function f.)
        kind = DeclKind::Function;
    } else if (ctx == DeclCtx::Class && !ds->is_static && !qualified && !(d->has_template_args && specialized_head_before(p, ds->first_tok))) {
        // ("template<> constexpr int x<1> = 1;" specializes a static member, and says "static" nowhere.)
        kind = p->property_clause != 0 && p->property_clause >= ds->first_tok ? DeclKind::Property : DeclKind::Field;
    }
    u32 name = d->name;
    u32 guide_for = 0;
    // ("int operator+;" and "for (auto operator new : x)": only a function has such a name. One of
    // a type by a name may be a function, "decltype(f) operator+;".)
    // ("typedef int N::X;", "typedef int operator!();".)
    if (kind == DeclKind::Typedef && !p->lang_c && p->tentative == 0 && d->name_tok > 0 &&
        (p->toks.data[d->name_tok - 1].kind == Tok::ColonColon || kw_of(p->toks.data[d->name_tok]) == Kw::operator_ || (d->flags & kNameIsDestructor))) {
        fail(p, "a typedef declares a plain name");  // (and read on)
    }
    if ((kind == DeclKind::Var || kind == DeclKind::Field) && ds->type_decl == 0 && ((name >= kNameConversion && name <= kNameOperatorCoAwait) || name >= kNameOperatorTok)) {
        fail(p, "an operator function's name cannot be the name of a variable");
        return 0;
    }
    // ("operator int();" outside a class.)
    if (kind == DeclKind::Function && (d->flags & kNameIsConversion) && !p->lang_c && p->tentative == 0 && !ds->is_friend && d->redirect_scope == 0 && d->name_tok > 0 &&
        p->toks.data[d->name_tok - 1].kind != Tok::ColonColon && p->scopes.data[declaring_scope(p, d)].kind == ScopeKind::Namespace) {
        fail(p, "a conversion function is a member of a class");  // (and read on)
    }
    // ("extern ~B();", "template<int> friend A::~A();": a destructor is a plain member of its class.)
    if (kind == DeclKind::Function && (d->flags & kNameIsDestructor) && !p->lang_c && p->tentative == 0) {
        if (ds->is_extern) fail(p, "a destructor is a member of a class");  // (and read on)
        if (ds->is_friend && ds->first_tok > 0 && p->toks.data[ds->first_tok - 1].kind == Tok::Greater) fail(p, "a destructor cannot be declared as a template");  // (and read on)
    }
    // ("~S(this S&)": neither a constructor nor a destructor takes the object explicitly.)
    if (kind == DeclKind::Function && (d->flags & (kNameIsConstructor | kNameIsDestructor)) && !ds->has_type && !p->lang_c && p->tentative == 0 && d->name_tok + 2 < p->toks.count &&
        p->toks.data[d->name_tok + 1].kind == Tok::LParen && kw_of(p->toks.data[d->name_tok + 2]) == Kw::this_) fail(p, "a constructor or destructor cannot have an explicit object parameter");  // (and read on)
    // (A data member may have its class's name, in a class that declares no constructor:
    // "struct List { Item List[4]; };". That is not a constructor. Nor is a function with a type
    // written, "void f::f()" of "typedef struct { void f(); } f;".)
    if (ds->has_type) d->flags &= ~u32{kNameIsConstructor};
    // ("const A();": a qualifier is a type written before what has none.)
    if ((d->flags & (kNameIsConstructor | kNameIsDestructor)) && !p->lang_c && p->tentative == 0) {
        u32 inside = 0;  // ("explicit(sizeof(const T) > 1)" writes no qualifier of its own.)
        for (u32 at = ds->first_tok; at < ds->end_tok; ++at) {
            const Tok mark = p->toks.data[at].kind;
            if (mark == Tok::LParen || mark == Tok::LSquare) ++inside;
            if ((mark == Tok::RParen || mark == Tok::RSquare) && inside != 0) --inside;
            const Kw word = kw_of(p->toks.data[at]);
            if (inside == 0 && (word == Kw::const_ || word == Kw::volatile_)) fail(p, "a constructor or destructor cannot have a return type");
        }
    }
    if (d->flags & kNameIsConstructor) {
        name = kNameConstructor;
    } else if (kind == DeclKind::Function && !ds->has_type && name < kNameSpecial && classify(p, d->name_decl) == NameKind::ClassTemplate) {
        guide_for = name;
        name = kNameDeductionGuide;
        if (ds->is_static && p->tentative == 0) fail(p, "a deduction guide cannot be 'static'");  // (and read on)
        // (A guide is declared in the scope of its template, and named without a qualifier, [temp.deduct.guide]/3.)
        if (p->tentative == 0 && !ds->is_friend) {
            if (d->name_tok > 0 && p->toks.data[d->name_tok - 1].kind == Tok::ColonColon) fail(p, "a deduction guide is named without a qualifier");  // (and read on)
            else {
                bool here = false;
                const u32 at_scope = declaring_scope(p, d);
                for (u32 one = lookup_local(p, at_scope, guide_for); !here && one != 0; one = p->decls.data[one].prev_named) {
                    here = p->decls.data[one].kind == DeclKind::ClassTemplate || p->decls.data[one].kind == DeclKind::AliasTemplate;
                }
                if (!here) fail(p, "a deduction guide is declared in the scope of its template");  // (and read on)
            }
        }
        // At the first guide, clang makes the class's implicit guides from its latest
        // declaration that is not a friend, and that declaration's template parameters become
        // theirs: they are listed without the class's name. (clang does the same at the first
        // use of the template without arguments, which is not followed here.)
        u32 guided = 0;
        bool already = false;
        for (u32 one = d->name_decl, steps = 0; one != 0 && steps < 64; one = p->decls.data[one].prev_named, ++steps) {
            const Decl& t = p->decls.data[one];
            if (t.kind != DeclKind::ClassTemplate) continue;
            if (t.flags & kDeclGuided) already = true;
            bool is_friend = t.target != 0 && (p->decls.data[t.target].flags & kDeclFriend);
            if (guided == 0 && !is_friend) guided = one;
        }
        if (guided != 0 && !already) {
            p->decls.data[guided].flags |= kDeclGuided;
            u32 guided_class = p->decls.data[guided].target;
            if (guided_class != 0) p->decls.data[guided_class].flags |= kDeclGuided;
        }
    }
    u32 scope = declaring_scope(p, d);
    bool enter = !qualified;
    // ("void Y::f() {}" inside another class. A class's own name before a member is taken, as MSVC takes it, and a friend names its class.)
    if (p->tentative == 0 && !p->lang_c && !ds->is_friend && !ds->is_typedef && qualified && d->qualifier_scope != 0 && ctx == DeclCtx::Class &&
        p->scopes.data[d->qualifier_scope].kind == ScopeKind::Class && d->qualifier_scope != scope && d->template_qualifiers == 0)
        fail(p, "a member that is no friend cannot be declared with a qualified name");
    if (ds->is_friend && d->qualifier_scope != 0 && p->template_depth != 0 && qualifier_names_parameter(p, d->name_tok)) {
        // "friend void A<T>::f();": which f is not known until T is, and clang lists it as the
        // befriending class's.
        enter = false;
    } else if (d->qualifier_scope != 0) {
        scope = d->qualifier_scope;
        if (p->head_count == 0 && d->fixed_qualifiers == d->template_qualifiers && !d->has_template_args) {
            u32 spec_scope = written_specialization_scope(p, d->name_tok, scope);
            if (spec_scope != 0) scope = spec_scope;
        } else if (p->head_count != 0 && d->template_qualifiers != 0 && !d->has_template_args) {
            // (A member of the partial specialization written so is declared in it, beside
            // its declaration in the class.)
            bool of_whole = false;
            const u32 spec_scope = specialization_member_scope(p, d->name_tok, d->name, scope, d->template_qualifiers, d->fixed_qualifiers, &of_whole);
            if (spec_scope != 0) scope = spec_scope;
            if (of_whole && p->heads.data[p->head_first + p->head_count - 1].empty != 0) {
                --d->template_qualifiers;
                --d->fixed_qualifiers;
            }
        } else if (p->head_count == 1 && d->template_qualifiers == 0 && !d->has_template_args) {
            u32 spec_scope = written_specialization_scope(p, d->name_tok, scope);
            if (spec_scope != 0) scope = spec_scope;
        } else if (p->head_count != 0 && d->template_qualifiers != 0 && d->fixed_qualifiers == d->template_qualifiers && d->has_template_args &&
                   (d->flags & kNameIsConstructor) == 0) {
            // ("template <> void A<char>::f<int>()" where A<char> is an explicit specialization: a member
            // of it, which needs no head of its own, so the head is this declaration's.)
            u32 spec_scope = written_specialization_scope(p, d->name_tok, scope);
            if (spec_scope != 0) {
                scope = spec_scope;
                --d->template_qualifiers;
                --d->fixed_qualifiers;
                // ("template <class A> int A<char>::v<A*> = 1;": of the v declared there, not of the class template's own.)
                const u32 of = kind == DeclKind::Var ? lookup_local(p, spec_scope, d->name) : 0;
                if (of != 0 && p->decls.data[of].kind == DeclKind::VarTemplate) d->name_decl = of;
            }
        } else if (kind == DeclKind::Var && p->head_count != 0 && d->template_qualifiers != 0 && d->has_template_args) {
            // (A partial specialization of a variable template of the class's specialization written so,
            // "template <class T> template <class A> int C<T*>::w<A*> = 3;": it is of the template declared there.)
            const u32 written = d->fixed_qualifiers == d->template_qualifiers ? written_specialization_scope(p, d->name_tok, scope) : 0;
            const u32 spec_scope = written != 0 ? written : written_partial_specialization_scope(p, d->name_tok, scope, d->template_qualifiers);
            const u32 of = spec_scope != 0 ? lookup_local(p, spec_scope, d->name) : 0;
            if (of != 0 && p->decls.data[of].kind == DeclKind::VarTemplate) {
                scope = spec_scope;
                d->name_decl = of;
            }
        }
    } else if (ds->is_friend) {
        scope = namespace_scope_around(p, scope);
    }
    // "A<T>(int);" in A is a constructor like any other.
    if (d->flags & kNameIsConstructor) d->has_template_args = false;
    if (d->has_template_args) enter = false;  // a specialization does not hide its template
    u16 flags = ds->is_friend ? kDeclFriend : 0;
    if (d->is_pack) flags |= kDeclPack;

    Claim c = claim_heads(p, d->template_qualifiers, d->fixed_qualifiers, d->has_template_args);
    // (A specialization of a template of an inline namespace, written in the namespace around it, does not hide that template either.
    // It is the template's namespace's, but clang has a function there only where it is named with a qualifier.)
    if ((c.is_specialization || d->has_template_args) && !ds->is_friend) {
        const u32 home = template_home(p, d->name_decl, scope);
        if (home != scope) {
            enter = false;
            if (qualified || kind == DeclKind::Var) scope = home;
        }
    }
    u32 decl = 0;
    bool abbreviated = kind == DeclKind::Function && d->auto_params;  // "void f(auto x)"
    // ("template<> void foo(auto);": the parameter would make a template of the specialization.)
    if (abbreviated && c.is_specialization && d->qualifier_scope == 0 && !p->lang_c && p->tentative == 0) fail(p, "'auto' is not allowed in the parameters of a specialization");  // (and read on)
    if ((c.is_template || abbreviated) && kind != DeclKind::Typedef) {
        DeclKind template_kind = kind == DeclKind::Function ? DeclKind::FunctionTemplate : DeclKind::VarTemplate;
        u32 tmpl = enter ? declare(p, template_kind, name, d->name_tok, scope, flags) : declare_unnamed(p, template_kind, name, d->name_tok, scope, flags);
        note_template_name(p, name);
        ParentSave saved = parent_begin(p, tmpl);
        adopt(p, &c.own, tmpl);
        if (abbreviated && p->tentative == 0) {
            // "void f(auto x)": a template type parameter for each "auto", after those written,
            // which the "auto" token names.
            u32 heads_scope = c.is_template ? p->heads.data[c.first + c.count - 1].scope : 0;
            if (heads_scope == 0) {
                heads_scope = scope_push(p, ScopeKind::TemplateParams, tmpl);
                scope_pop(p);
            }
            // (Its body is a template's too: a class declared there is one for each instance.)
            if (d->proto_scope != 0) p->scopes.data[d->proto_scope].flags |= kScopeTemplated;
            for (u32 param = d->params.first; param != 0; param = p->decls.data[param].next) {
                const Decl& pd = p->decls.data[param];
                if (pd.kind == DeclKind::Param) {
                    const DeclSyntax* px = syntax_of(p, param);
                    for (u32 t = px->spec_first; t < px->spec_end; ++t) {
                        if (kw_of(p->toks.data[t]) != Kw::auto_ || p->tok_ref.data[t] != 0) continue;
                        u32 invented = declare_unnamed(p, DeclKind::TemplateTypeParam, 0, t, heads_scope, (pd.flags & kDeclPack) ? kDeclPack : 0);
                        p->tok_ref.data[t] = invented;
                        break;
                    }
                }
                if (param == d->params.last) break;
            }
        }
        decl = declare_unnamed(p, kind, name, d->name_tok, scope, flags | kDeclTemplated);
        p->decls.data[tmpl].target = guide_for != 0 ? guide_for : decl;
        parent_end(p, saved);
        adopt(p, &c.quals, decl);
    } else {
        if (c.is_specialization) flags |= kDeclSpecialization;
        decl = enter ? declare(p, kind, name, d->name_tok, scope, flags) : declare_unnamed(p, kind, name, d->name_tok, scope, flags);
        adopt(p, &c.quals, decl);
        adopt(p, &c.own, decl);
    }
    claim_set_owner(p, c, decl);
    adopt(p, &ds->orphans, decl);
    adopt(p, &d->params, decl);
    DeclSyntax* syntax = syntax_of(p, decl);
    syntax->spec_first = ds->first_tok;
    syntax->spec_end = ds->end_tok;
    syntax->decl_first = d->first_tok;
    syntax->decl_end = d->end_tok;
    if (ds->is_virtual) {
        if (kind != DeclKind::Field) syntax->extra |= kSyntaxVirtual;  // (of a field, "virtual int x;", it is the node of a width)
        p->virtual_names.push(name);
    }
    // (A constructor is called by its class's name.)
    if (ds->is_consteval)
        p->consteval_names.push(
            name == kNameConstructor && p->scopes.data[scope].kind == ScopeKind::Class ? p->decls.data[p->scopes.data[scope].owner].name : name);
    if (ds->is_static) syntax->extra |= kSyntaxStatic;
    // A function whose first parameter is "this T self" takes its object as that parameter, as a
    // static member does.
    for (u32 c2 = kind == DeclKind::Function ? p->decls.data[decl].first_child : 0; c2 != 0; c2 = p->decls.data[c2].next) {
        if (p->decls.data[c2].kind != DeclKind::Param) continue;
        if (p->decls.data[c2].reserved & kParamExplicitObject) syntax->extra |= kSyntaxStatic;
        break;
    }
    Decl* made = &p->decls.data[decl];
    // "friend int f<>(int);": for parse_print_declarations.
    if (ds->is_friend && d->has_template_args && kind == DeclKind::Function) made->reserved |= 2;
    if (guide_for != 0) made->target = guide_for;
    if (kind == DeclKind::Property) made->target = p->property_clause;
    // A specialization of a variable template: semantic analysis finds it from the template.
    if (kind == DeclKind::Var && (c.is_specialization || d->has_template_args)) {
        u32 of = d->name_decl;
        // ("using impl::test;" and then "template <> bool lib::test<S> = true;": the template it names.)
        for (u32 steps = 0; of != 0 && p->decls.data[of].kind == DeclKind::UsingDecl && p->decls.data[of].target != 0 && steps < 8; ++steps) of = p->decls.data[of].target;
        made->target = of;
        // ("template <> int x;": a variable named with no arguments and no qualifier specializes nothing.)
        if (c.is_specialization && !d->has_template_args && d->redirect_scope == 0 && d->name_tok > 0 && p->toks.data[d->name_tok - 1].kind != Tok::ColonColon && p->tentative == 0) {
            fail(p, "extraneous 'template <>': this variable is no specialization");  // (and read on)
        }
    }
    if (kind == DeclKind::Typedef) {
        if (ds->is_dependent) {
            made->flags |= kDeclDependent;
            if (d->plain) made->target = ds->type_decl;
        } else if (d->plain) {
            made->target = ds->tag_decl != 0 ? ds->tag_decl : ds->type_decl;
            // "typedef struct { ... } X;": the struct is known by the typedef's name.
            Decl* tag = &p->decls.data[ds->tag_decl];
            if (ds->defines_tag && ds->tag_decl != 0 && tag->name == 0 && !(tag->flags & kDeclTypedefName) && name < kNameSpecial) {
                tag->flags |= kDeclTypedefName;
                tag->target = name;
            }
        }
    }
    if (d->proto_scope != 0 && kind == DeclKind::Function) p->scopes.data[d->proto_scope].owner = decl;
    return decl;
}

// A class's own name was read and "(" is at `open`: is this a constructor's declarator? It is
// if parameters follow; "C (name)()" declares a function returning C.
bool constructor_follows(Parser* p, u32 open) {
    const PpToken& next = p->toks.data[open + 1];
    if (next.kind == Tok::RParen || next.kind == Tok::Ellipsis) return true;
    if (next.kind == Tok::LSquare) return p->toks.data[open + 2].kind == Tok::LSquare;
    if (next.kind != Tok::Identifier && next.kind != Tok::ColonColon) return false;
    if (next.kind == Tok::Identifier && next.reserved != 0) {
        Kw k = kw_of(next);
        return is_builtin_type(k) || at_decl_specifier_keyword(k) || k == Kw::typename_ || k == Kw::decltype_ || k == Kw::auto_ ||
               k == Kw::typeof_ || k == Kw::underlying_type || k == Kw::type_transform || k == Kw::declspec || k == Kw::attribute || k == Kw::this_ || k == Kw::atomic_;
    }
    Mark mark = look_begin(p);
    p->pos = open + 1;
    NameInfo n = {};
    bool result = parse_name(p, &n, kNameWantType) &&
                  (n.kind == NameKind::Type || n.kind == NameKind::ClassTemplate || n.kind == NameKind::Dependent || n.kind == NameKind::Concept ||
                   (n.kind == NameKind::Unknown && is_ident(cur(p))));
    look_end(p, mark);
    return result;
}

bool at_binding(const Parser* p, const DeclSpec* ds) {
    if (!ds->is_auto) return false;
    u32 i = (at(p, Tok::Amp) || at(p, Tok::AmpAmp)) ? 1 : 0;
    return peek(p, i).kind == Tok::LSquare && is_ident(peek(p, i + 1));
}

// The string literal `node` is, in however many parentheses, or 0.
static u32 string_in_parentheses(const Parser* p, u32 node) {
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    return node != 0 && p->nodes.data[node].kind == NodeKind::String ? node : 0;
}

// Whether the tokens before `at` end an array's bound, "x[]" or "x[4]" (or "x[] ="), and not an
// attribute, "x [[maybe_unused]]".
static bool follows_array_bound(const Parser* p, u32 at) {
    if (at > 0 && p->toks.data[at - 1].kind == Tok::Equal) --at;
    if (at == 0 || p->toks.data[at - 1].kind != Tok::RSquare) return false;
    u32 depth = 0;
    for (u32 t = at; t-- > 0;) {
        if (p->toks.data[t].kind == Tok::RSquare) ++depth;
        if (p->toks.data[t].kind == Tok::LSquare && --depth == 0) return p->toks.data[t + 1].kind != Tok::LSquare;
    }
    return false;
}

// The token past the initializer that starts here, "= [this] { return last; }", where a lambda is written in it and it goes to the ";".
// 0 if there is none, or a comma outside brackets leaves it open where it ends.
static u32 lambda_initializer_end(const Parser* p) {
    u32 depth = 0;
    bool has_lambda = false;
    for (u32 t = p->pos; t < p->toks.count; ++t) {
        const Tok kind = p->toks.data[t].kind;
        if (depth == 0 && kind == Tok::Semi) return has_lambda ? t : 0;
        if (depth == 0 && (kind == Tok::Comma || kind == Tok::RBrace)) return 0;
        if (kind == Tok::LSquare && t > p->pos) {
            // (After a value it is a subscript.)
            const Tok before = p->toks.data[t - 1].kind;
            has_lambda = has_lambda || (before != Tok::Identifier && before != Tok::RSquare && before != Tok::RParen && before != Tok::LSquare && p->toks.data[t + 1].kind != Tok::LSquare);
        }
        if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) ++depth;
        if (kind == Tok::RParen || kind == Tok::RBrace || kind == Tok::RSquare) {
            if (depth == 0) return 0;
            --depth;
        }
    }
    return 0;
}

// After a condition's declarator: its ")" or parentheses that the condition ends after. (A declaration before the
// condition's ";" needs no initializer.)
static bool at_condition_end(const Parser* p) {
    u32 t = p->pos;
    if (p->toks.data[t].kind == Tok::LParen) {
        for (u32 depth = 0; t < p->toks.count; ++t) {
            if (p->toks.data[t].kind == Tok::LParen) ++depth;
            else if (p->toks.data[t].kind == Tok::RParen && --depth == 0) break;
        }
        ++t;
    }
    return t < p->toks.count && p->toks.data[t].kind == Tok::RParen;
}

bool parse_initializer(Parser* p, u32 decl) {
    if (decl != 0 && p->class_depth != 0 && p->decls.data[decl].kind == DeclKind::Field) {
        // (A lambda's class is made once: with the bodies, when the members declared after it are known.)
        if (const u32 end = lambda_initializer_end(p); end != 0) {
            const DeferredParse later = {p->pos, p->scope, decl, kDeferredLambda, end};
            p->deferred.push(later);
            p->pos = end;
            p->node = 0;
            return true;
        }
    }
    ParentSave saved = parent_begin(p, decl);
    const u32 first_tok = p->pos;
    const u32 first_node = p->nodes.count;
    bool ok = true;
    p->node = 0;
    bool array = follows_array_bound(p, p->pos);
    if (eat(p, Tok::Equal)) {
        ok = parse_initializer_clause(p);
    } else if (at(p, Tok::LBrace)) {
        ok = parse_braced_init_list(p);
    } else if (at(p, Tok::LParen)) {
        u32 made = node_new(p, NodeKind::ParenInit, p->pos);
        bump(p);
        u32 saved_greater = nest_begin(p);
        ok = parse_expression_list(p, Tok::RParen);
        nest_end(p, saved_greater);
        node_add(p, made, p->node);
        p->node = made;
    }
    // (An array's one string in parentheses, "char x[](\"hello\")": as "{\"hello\"}". And the
    // parentheses of one, "char x[](((\"hello\")))" or "{(\"hello\")}", say nothing: it is the
    // string that gives the bound and the characters.)
    if (ok && array && p->node != 0) {
        Node& list = p->nodes.data[p->node];
        if ((list.kind == NodeKind::ParenInit || list.kind == NodeKind::InitList) && list.first != 0 && list.first == list.last) {
            u32 string = string_in_parentheses(p, list.first);
            if (string != 0) {
                list.kind = NodeKind::InitList;
                list.first = string;
                list.last = string;
            }
        }
    }
    if (ok && decl != 0) p->decls.data[decl].init = p->node;
    if (ok && p->node != 0 && decl != 0 && p->class_depth != 0 && p->decls.data[decl].kind == DeclKind::Field) {
        // (Not one with a lambda in it, whose class would be made twice.)
        bool has_lambda = false;
        for (u32 n = first_node; n < p->nodes.count && !has_lambda; ++n) has_lambda = p->nodes.data[n].kind == NodeKind::Lambda;
        const DeferredParse later = {first_tok, p->scope, decl, kDeferredInit, p->pos};
        if (!has_lambda) p->deferred.push(later);
    }
    parent_end(p, saved);
    return ok;
}

// Whether a name in the data member's initializer `init` is one its class, or a class around it, declares after it: the initializer is read
// as if it stood at the class's end, [class.mem.general]/6.
static bool names_later_member(const Parser* p, const DeferredParse& init) {
    for (u32 t = init.tok; t < init.end; ++t) {
        const PpToken& word = p->toks.data[t];
        if (word.kind != Tok::Identifier || p->toks.data[t - 1].kind == Tok::Period || p->toks.data[t - 1].kind == Tok::Arrow || p->toks.data[t - 1].kind == Tok::ColonColon) continue;
        for (u32 scope = init.scope; scope != 0 && p->scopes.data[scope].kind == ScopeKind::Class; scope = p->scopes.data[scope].parent) {
            const u32* latest = p->names.find((u64{scope} << 32) | word.ident);
            if (latest != nullptr && *latest != 0 && p->decls.data[*latest].tok >= init.end) return true;
        }
    }
    return false;
}

// ---- namespaces, using, templates -----------------------------------------------------------

// The namespace `name` declared in one of the inline namespaces of the namespace of scope `scope`, 0 if there is none.
static u32 namespace_in_inline_one(Parser* p, u32 scope, u32 name, u32 depth) {
    for (u32 l = p->scopes.data[scope].first_link; l != 0 && depth < 64; l = p->links.data[l].next) {
        const u32 linked = p->links.data[l].scope;
        const Scope& s = p->scopes.data[linked];
        if (s.kind != ScopeKind::Namespace || s.parent != scope || s.owner == 0 || !(p->decls.data[s.owner].flags & kDeclInline)) continue;
        for (u32 d = lookup_local(p, linked, name); d != 0; d = p->decls.data[d].prev_named) {
            if (p->decls.data[d].kind == DeclKind::Namespace) return d;
        }
        const u32 inner = namespace_in_inline_one(p, linked, name, depth + 1);
        if (inner != 0) return inner;
    }
    return 0;
}

// "int x asm(L"y");" and "asm("")" after a declarator, at the "(": the name is a string of bytes, and not empty. (And read on.)
static void check_asm_label(Parser* p) {
    if (!at(p, Tok::LParen) || p->tentative != 0 || peek(p).kind < Tok::StringLiteral || peek(p).kind > Tok::Utf32StringLiteral) return;
    const Str written = pp_spelling(p->pp, &p->arena, peek(p));
    if (written.len != 0 && written.data[0] != '"' && written.data[0] != 'R') fail(p, "the name after asm is not a wide string");
    else if (written.len != 0 && written.data[written.len - 1] != '"') fail(p, "the name after asm takes no user-defined suffix");
    else if (written.len == 2 && !(p->pos + 2 < p->toks.count && p->toks.data[p->pos + 2].kind == Tok::StringLiteral)) fail(p, "the name after asm is not empty");  // (glibc: asm("" "name").)
}

bool parse_namespace(Parser* p) {
    bool is_inline = eat_kw(p, Kw::inline_);
    u32 key_tok = p->pos;
    bump(p);  // namespace
    if (at_kw(p, Kw::alignas_) && p->tentative == 0) fail(p, "'alignas' does not apply to a namespace");  // (and read on)
    bool attributed = skip_attributes(p);
    if (at_ident(p) && peek(p).kind == Tok::Equal) {
        if (attributed) fail(p, "a namespace alias cannot have attributes");
        u32 name = cur(p).ident;
        u32 name_tok = p->pos;
        bump(p);
        bump(p);
        NameInfo n = {};
        if (!parse_name(p, &n, kNameNoGuess | kNameNamespace)) return false;
        u32 alias = declare(p, DeclKind::NamespaceAlias, name, name_tok, scope_for_declaration(p, p->scope), 0);
        if (alias != 0) p->decls.data[alias].target = n.decl;
        return expect(p, Tok::Semi, "expected ';' after the namespace alias");
    }
    u32 outer_scope = p->scope;
    ParentSave outer_parent = {p->parent, p->orphans};
    p->orphans = nullptr;
    for (;;) {
        u32 name = kNameAnonNamespace;
        u32 name_tok = key_tok;
        if (at_ident(p)) {
            name = cur(p).ident;
            name_tok = p->pos;
            bump(p);
        }
        u32 scope = scope_for_declaration(p, p->scope);
        u32 existing = 0;
        for (u32 d = lookup_local(p, scope, name); d != 0; d = p->decls.data[d].prev_named) {
            if (p->decls.data[d].kind == DeclKind::Namespace) {
                existing = d;
                break;
            }
        }
        // (One in an inline namespace of this one is that namespace, opened again, [namespace.def]/2.)
        if (existing == 0 && name != kNameAnonNamespace) {
            existing = namespace_in_inline_one(p, scope, name, 0);
            if (existing != 0) p->scopes.data[p->decls.data[existing].own_scope].reserved |= kScopeOpenedAround;
        }
        if (existing != 0 && is_inline && !(p->decls.data[existing].flags & kDeclInline) && name != kNameAnonNamespace && p->tentative == 0) {
            fail(p, "a namespace that is not inline cannot be opened again as inline");  // (and read on)
        }
        if (existing != 0 && (p->decls.data[existing].flags & kDeclInline)) {
            if (!is_inline && name != kNameAnonNamespace && p->reopened_inline_namespace_count < 64) p->reopened_inline_namespaces[p->reopened_inline_namespace_count++] = name_tok;
            is_inline = true;
        }
        u32 ns = declare(p, DeclKind::Namespace, name, name_tok, scope, is_inline ? kDeclInline : 0);
        if (existing != 0) {
            p->scope = p->decls.data[existing].own_scope;
        } else {
            p->scope = scope;
            u32 made = scope_push(p, ScopeKind::Namespace, ns);
            if (is_inline || name == kNameAnonNamespace) scope_link(p, scope, made);
        }
        p->decls.data[ns].own_scope = p->scope;
        p->parent = ns;
        // (Attributes after the name are refused since clang 19 only, which we do not say.)
        if (name_tok != key_tok && at_kw(p, Kw::alignas_) && p->tentative == 0) fail(p, "'alignas' does not apply to a namespace");
        attributed = skip_attributes(p) || attributed;
        if (!at(p, Tok::ColonColon)) break;
        // "namespace [[x]] A::B" and "inline namespace A::B".
        if (attributed) fail(p, "a nested namespace definition cannot have attributes");
        if (is_inline && name_tok == key_tok + 1) fail(p, "a nested namespace definition cannot be inline");
        bump(p);
        is_inline = eat_kw(p, Kw::inline_);
        if (!at_ident(p) && p->tentative == 0) fail(p, "expected a namespace's name after '::'");  // (and read on)
    }
    bool ok = expect(p, Tok::LBrace, "expected '{' after the namespace's name");
    ok = ok && parse_braced_declarations(p, DeclCtx::Namespace, "expected '}' to end the namespace");
    if (ok) bump(p);
    p->scope = outer_scope;
    parent_end(p, outer_parent);
    return ok;
}

bool parse_using(Parser* p) {
    u32 using_tok = p->pos;
    bump(p);  // using
    u32 scope = scope_for_declaration(p, p->scope);
    if (at_kw(p, Kw::template_) && p->tentative == 0) {
        fail(p, "'template' cannot follow 'using'");  // (and read on)
        bump(p);
    }
    // ("using operator()...;" of no class: the name is written with one. And read on.)
    if (at_kw(p, Kw::operator_) && p->tentative == 0 && !p->lang_c) fail(p, "a using-declaration names a member of a class or namespace: 'using X::name'");
    if (eat_kw(p, Kw::namespace_)) {
        skip_attributes(p);
        NameInfo n = {};
        if (!parse_name(p, &n, kNameNoGuess | kNameNamespace)) return false;
        u32 directive = declare_unnamed(p, DeclKind::UsingDirective, 0, using_tok, scope, 0);
        if (n.decl != 0 && p->tentative == 0) {
            bool dependent = false;
            u32 nominated = qualifier_scope(p, n.decl, &dependent);
            scope_link(p, scope, nominated);
            if (directive != 0) p->decls.data[directive].target = nominated;
        }
        skip_attributes(p);  // (GNU's "using namespace B __attribute__((strong));")
        return expect(p, Tok::Semi, "expected ';' after the using directive");
    }
    if (at_kw(p, Kw::enum_)) {
        bump(p);
        NameInfo n = {};
        if (!parse_name(p, &n, kNameNoGuess | kNameWantType)) return false;
        u32 decl = declare_unnamed(p, DeclKind::UsingEnum, n.name, n.name_tok, scope, 0);
        // ("using enum Alias;": the enum it names, where that is known by now.)
        u32 named = n.decl;
        for (u32 steps = 0; named != 0 && steps < 32 && p->decls.data[named].kind == DeclKind::Typedef && !(p->decls.data[named].flags & kDeclDependent); ++steps) named = p->decls.data[named].target;
        u32 found = find_tag(p, named, true);
        if (named != 0 && (p->decls.data[named].kind == DeclKind::Class || p->decls.data[named].kind == DeclKind::ClassTemplate || p->decls.data[named].kind == DeclKind::Namespace) && p->tentative == 0) {
            fail(p, "'using enum' names an enumeration");  // (and read on)
        }
        if (found != 0 && p->decls.data[found].own_scope == 0) {
            // ("enum class E : int;": the definition.)
            for (u32 other = lookup_local(p, p->decls.data[found].scope, p->decls.data[found].name); other != 0; other = p->decls.data[other].prev_named) {
                if (p->decls.data[other].kind == DeclKind::Enum && p->decls.data[other].own_scope != 0) {
                    found = other;
                    break;
                }
            }
        }
        if (decl != 0) {
            p->scopes.data[scope].flags |= kScopeUsingEnum;
            p->decls.data[decl].target = found;
            if (found != 0 && p->decls.data[found].own_scope != 0) scope_link(p, scope, p->decls.data[found].own_scope);
        }
        return expect(p, Tok::Semi, "expected ';' after using enum");
    }
    if (at_ident(p)) {
        // An alias: using X = type; attributes may sit before the "=".
        u32 i = 1;
        if (peek(p).kind == Tok::LSquare || kw_of(peek(p)) == Kw::attribute || kw_of(peek(p)) == Kw::declspec) {
            Mark mark = look_begin(p);
            bump(p);
            skip_attributes(p);
            i = at(p, Tok::Equal) ? p->pos - mark.pos : 0;
            look_end(p, mark);
        }
        if (i != 0 && peek(p, i).kind == Tok::Equal) {
            u32 name = cur(p).ident;
            u32 name_tok = p->pos;
            bump(p);
            skip_attributes(p);
            bump(p);  // =
            Claim c = claim_heads(p, 0, 0, false);
            DeclSpec ds = {};
            ds.is_alias_target = true;
            if (!parse_decl_specifiers(p, &ds, DeclCtx::TypeOnly)) return false;
            if (!ds.has_type) return fail(p, "expected a type after '='");
            Declarator d = {};
            if (!parse_declarator(p, &d, kDeclaratorAbstract)) return false;
            if (p->tentative == 0) {
                if (ds.is_auto && !d.has_trailing_return && !p->lang_c) fail(p, "'auto' is not allowed in a type alias");  // (and read on)
                if (d.has_trailing_return && (!ds.is_auto || decltype_written(p, ds)) && !p->lang_c) fail(p, "a function with a return type after '->' is declared 'auto'");  // (and read on)
                u32 alias = 0;
                if (c.is_template) {
                    u32 tmpl = declare(p, DeclKind::AliasTemplate, name, name_tok, scope, 0);
                    note_template_name(p, name);
                    ParentSave saved = parent_begin(p, tmpl);
                    alias = declare_unnamed(p, DeclKind::Typedef, name, name_tok, scope, kDeclTemplated);
                    parent_end(p, saved);
                    adopt(p, &c.own, tmpl);
                    p->decls.data[tmpl].target = alias;
                } else {
                    alias = declare(p, DeclKind::Typedef, name, name_tok, scope, 0);
                    adopt(p, &c.quals, alias);
                    adopt(p, &c.own, alias);
                }
                claim_set_owner(p, c, alias);
                adopt(p, &ds.orphans, alias);
                adopt(p, &d.params, alias);
                DeclSyntax* syntax = syntax_of(p, alias);
                syntax->spec_first = ds.first_tok;
                syntax->spec_end = ds.end_tok;
                syntax->decl_first = d.first_tok;
                syntax->decl_end = d.end_tok;
                if (d.of_function) syntax->extra |= kSyntaxOfFunction;
                if (ds.is_dependent) {
                    p->decls.data[alias].flags |= kDeclDependent;
                    if (d.plain) p->decls.data[alias].target = ds.type_decl;
                } else if (d.plain) {
                    p->decls.data[alias].target = ds.tag_decl != 0 ? ds.tag_decl : ds.type_decl;
                }
            }
            return expect(p, Tok::Semi, "expected ';' after the alias");
        }
    }
    for (;;) {
        bool is_typename = eat_kw(p, Kw::typename_);
        NameInfo n = {};
        // What the name's template arguments declare (a function type's parameters) comes
        // after the using-declaration in clang's list.
        ChildList late = {};
        ChildList* saved_orphans = p->orphans;
        if (p->tentative == 0) p->orphans = &late;
        // ("using decltype(f)::operator();")
        bool name_ok = parse_name(p, &n, at_kw(p, Kw::decltype_) ? kNameNoGuess | kNameWantType : kNameNoGuess);
        if ((n.flags & kNameIsDestructor) && !p->lang_c && p->tentative == 0) fail(p, "a using-declaration cannot name a destructor");  // (and read on)
        p->orphans = saved_orphans;
        if (!name_ok) return false;
        // "using N::f<int>;"
        if (n.name_tok + 1 < p->pos && p->toks.data[n.name_tok].reserved == 0 && p->toks.data[n.name_tok].kind == Tok::Identifier && p->toks.data[n.name_tok + 1].kind == Tok::Less && p->tentative == 0) {
            fail(p, "a using-declaration cannot name a specialization");
        }
        eat(p, Tok::Ellipsis);
        // "using Base::Base;" inherits constructors: it names nothing lookup should find.
        bool constructors = (n.flags & kNameIsConstructor) != 0;
        if (n.name_tok >= 2 && p->toks.data[n.name_tok - 1].kind == Tok::ColonColon) {
            const PpToken& before = p->toks.data[n.name_tok - 2];
            if (is_ident(before) && before.ident == n.name) constructors = true;
        }
        u32 class_scope = scope_class(p, p->scope);
        if (class_scope != 0 && p->decls.data[p->scopes.data[class_scope].owner].name == n.name) constructors = true;
        u16 flags = is_typename ? kDeclTypename : 0;
        // Unless the base depends on template parameters, inherited constructors go by the name
        // of the class that inherits.
        // Inside a template, a base that is itself a template's class is taken to depend on
        // the parameters: the parser does not follow which arguments do.
        bool known_base = p->template_depth == 0;
        if (!known_base && n.scope != 0 && !n.dependent_scope && n.template_qualifiers == 0) {
            known_base = true;
            for (u32 s = n.scope; s > 1 && p->scopes.data[s].kind == ScopeKind::Class; s = p->decls.data[p->scopes.data[s].owner].scope) {
                if (p->decls.data[p->scopes.data[s].owner].flags & (kDeclTemplated | kDeclSpecialization)) known_base = false;
            }
        }
        u32 heir = constructors && known_base && class_scope != 0 ? p->decls.data[p->scopes.data[class_scope].owner].name : 0;
        u32 decl = heir != 0        ? declare_unnamed(p, DeclKind::UsingDecl, heir, n.name_tok, scope, flags)
                   : constructors ? declare_unnamed(p, DeclKind::UsingDecl, n.name, n.name_tok, scope, flags | kDeclInheriting)
                                  : declare(p, DeclKind::UsingDecl, n.name, n.name_tok, scope, flags);
        if (decl != 0) p->decls.data[decl].target = n.decl;
        if (decl != 0 && constructors) p->decls.data[decl].reserved |= 1;  // for parse_print_declarations
        if (decl != 0 && constructors && heir == 0) {
            // In a template they go by the name of the class inherited from, whatever alias named
            // it here: `target` is the class the first name stands for, if it is an alias.
            u32 names[16] = {};
            u32 named = 0;
            bool alias = false;
            if (qualifier_names(p, n.name_tok, names, 16) != 0) named = lookup_unqualified(p, p->toks.data[names[0]].ident);
            for (u32 steps = 0; named != 0 && steps < 32; ++steps) {
                const Decl& one = p->decls.data[named];
                if (one.kind != DeclKind::Typedef && one.kind != DeclKind::AliasTemplate && one.kind != DeclKind::UsingDecl) break;
                named = one.target;
                alias = true;
            }
            DeclKind kind = named != 0 ? p->decls.data[named].kind : DeclKind::Var;
            p->decls.data[decl].target = alias && (kind == DeclKind::Class || kind == DeclKind::ClassTemplate) ? named : 0;
        }
        give(p, &late);
        skip_attributes(p);  // ("using std::optional [[deprecated]];")
        if (!eat(p, Tok::Comma)) break;
    }
    return expect(p, Tok::Semi, "expected ';' after the using declaration");
}

// At "template": whether what it declares is a member of a class template defined outside it, "> ::" before the declaration's
// body, parameters or end. (Those may stand in extern "C", as clang has them.)
static bool member_of_template_follows(const Parser* p) {
    for (u32 i = p->pos + 1; i + 1 < p->toks.count && i < p->pos + 64; ++i) {
        const Tok k = p->toks.data[i].kind;
        // (Not a member that is a template itself, "template<class T> template<class U>".)
        if (k == Tok::LBrace || k == Tok::Semi || k == Tok::LParen || k == Tok::Equal || kw_of(p->toks.data[i]) == Kw::template_) return false;
        if (k == Tok::Greater && p->toks.data[i + 1].kind == Tok::ColonColon) return true;
    }
    return false;
}

// Whether the "enum" here declares an enumeration by its own name, "enum E {" or "enum class E : int;": not one of a class
// template defined outside it, "enum A<T>::E : int {", nor one a function returns, "enum E f()".
static bool enum_declared_here(Parser* p) {
    u32 i = 1;
    if (kw_of(peek(p, i)) == Kw::class_ || kw_of(peek(p, i)) == Kw::struct_) ++i;
    if (is_ident(peek(p, i))) ++i;
    const Tok next = peek(p, i).kind;
    return next == Tok::LBrace || next == Tok::Colon || next == Tok::Semi;
}

bool parse_template_declaration(Parser* p, DeclCtx ctx) {
    // ("template <class T> struct A;" and "template struct A<int>;" in a function, and the first of them with C linkage.)
    if (ctx == DeclCtx::Block && p->tentative == 0) fail(p, "a template can only be declared in namespace or class scope");
    if (ctx == DeclCtx::Namespace && p->c_linkage != 0 && p->tentative == 0 && peek(p).kind == Tok::Less && !member_of_template_follows(p)) fail(p, "templates must have C++ linkage");
    bump(p);  // template
    if (!at(p, Tok::Less)) {
        // An explicit instantiation.
        ++p->explicit_instantiation;
        bool ok = parse_declaration(p, ctx);
        --p->explicit_instantiation;
        return ok;
    }
    u32 saved_scope = p->scope;
    u32 saved_first = p->head_first;
    u32 saved_count = p->head_count;
    TemplateHead head = {};
    head.first_tok = p->pos;
    if (!parse_template_parameter_list(p, &head)) return false;
    head.end_tok = p->pos;
    if (head.scope != 0) p->scope = head.scope;
    u32 index = p->head_first + p->head_count;
    p->heads.truncate(min_of(p->heads.count, index));
    while (p->heads.count < index) {
        TemplateHead none = {};
        p->heads.push(none);
    }
    p->heads.push(head);
    ++p->head_count;
    ++p->template_depth;
    bool ok = true;
    bool had_requires = at_kw(p, Kw::requires_);
    // ("template<int> struct {};": a class template has a name.)
    if ((at_kw(p, Kw::class_) || at_kw(p, Kw::struct_) || at_kw(p, Kw::union_)) && peek(p).kind == Tok::LBrace && p->tentative == 0) {
        fail(p, "a class template cannot be declared with no name");  // (and read on)
    }
    if (at_kw(p, Kw::static_assert_) && p->tentative == 0) ok = fail(p, "a static_assert declaration cannot be a template");
    if (at_kw(p, Kw::requires_)) {
        // What the clause declares (a requires-expression's parameters) follows the template's
        // parameters, inside the template.
        ChildList* saved_orphans = p->orphans;
        if (p->tentative == 0) p->orphans = &p->heads.data[index].params;
        ok = parse_requires_clause(p);
        p->heads.data[index].end_tok = p->pos;
        p->orphans = saved_orphans;
    }
    if (ok && at_kw(p, Kw::concept_)) {
        bump(p);
        if (had_requires) fail(p, "a concept cannot have associated constraints");
        if (ctx != DeclCtx::Namespace && p->tentative == 0) fail(p, "a concept can only be declared in namespace scope");
        if (!at_ident(p)) {
            ok = fail(p, "expected the concept's name");
        } else {
            u32 name = cur(p).ident;
            u32 name_tok = p->pos;
            bump(p);
            skip_attributes(p);
            Claim c = claim_heads(p, 0, 0, false);
            u32 concept_decl = declare(p, DeclKind::Concept, name, name_tok, scope_for_declaration(p, saved_scope), 0);
            note_template_name(p, name);
            adopt(p, &c.own, concept_decl);
            claim_set_owner(p, c, concept_decl);
            ParentSave saved = parent_begin(p, concept_decl);
            ok = expect(p, Tok::Equal, "expected '=' after the concept's name");
            // (Its name is not declared in there: another scope's of that name is found, "namespace N { template <class T> concept C = C<T>; }".)
            const u64 key = concept_decl != 0 ? (u64{p->decls.data[concept_decl].scope} << 32) | name : 0;
            if (concept_decl != 0) p->names.put(key, p->decls.data[concept_decl].prev_named);
            const u32 from = p->pos;
            ok = ok && parse_assignment_expression(p);
            if (concept_decl != 0) p->names.put(key, concept_decl);
            // ("concept C = C<T*>;": the name with arguments, which names nothing else, and is not looked for in a scope or an object.)
            for (u32 t = from; ok && p->tentative == 0 && t + 1 < p->pos; ++t) {
                const PpToken& word = p->toks.data[t];
                if (word.kind != Tok::Identifier || word.ident != name || p->toks.data[t + 1].kind != Tok::Less || p->tok_ref.data[t] != 0) continue;
                const PpToken& before = p->toks.data[t - 1];
                if (before.kind == Tok::ColonColon || before.kind == Tok::Period || before.kind == Tok::Arrow || kw_of(before) == Kw::template_) continue;
                fail(p, "a concept cannot refer to itself");  // (and read on)
                if (concept_decl != 0) p->node = 0;
                break;
            }
            if (ok && concept_decl != 0) p->decls.data[concept_decl].init = p->node;
            ok = ok && expect(p, Tok::Semi, "expected ';' after the concept");
            parent_end(p, saved);
        }
    } else if (ok) {
        // (Of what "using" begins, only an alias is a template.)
        if (at_kw(p, Kw::using_) && p->tentative == 0) {
            const u32 after = p->pos + 2 < p->toks.count ? p->pos + 2 : p->pos;
            const Kw word = kw_of(p->toks.data[after]);
            const Tok kind = p->toks.data[after].kind;
            if (!is_ident(peek(p)) || (kind != Tok::Equal && kind != Tok::LSquare && word != Kw::attribute && word != Kw::declspec))
                fail(p, "a using directive or using declaration cannot be a template");
        }
        if (at_kw(p, Kw::typedef_) && p->tentative == 0) fail(p, "a typedef cannot be a template");  // (and read on)
        if (at_kw(p, Kw::enum_) && p->tentative == 0 && enum_declared_here(p)) fail(p, "an enumeration cannot be a template");  // (and read on)
        ok = parse_declaration(p, ctx);
    }
    --p->template_depth;
    // Parameters nothing claimed still belong in the tree.
    if (p->tentative == 0 && index < p->heads.count) give(p, &p->heads.data[index].params);
    p->scope = saved_scope;
    p->head_first = saved_first;
    p->head_count = saved_count;
    return ok;
}

}  // namespace

// ---- the public pieces ----------------------------------------------------------------------

bool parse_declarator(Parser* p, Declarator* d, u32 flags) {
    u8 first = 0;
    d->first_tok = p->pos;
    if (!declarator_level(p, d, flags, &first, true)) {
        declarator_leave(p, d);
        return false;
    }
    d->end_tok = p->pos;
    d->plain = first == 0;
    d->is_function = first == 1 && d->has_name;
    d->of_function = first == 1;
    return true;
}

void declarator_leave(Parser* p, Declarator* d) {
    if (d->redirect_scope != 0) {
        p->scope = d->outer_scope;
        d->redirect_scope = 0;
    }
}

void refuse_star_bound(Parser* p, const Declarator* d) {
    if (d->param_star == 0) return;
    u32 at_tok = p->pos;
    p->pos = d->param_star;
    fail(p, "variable length array must be bound in function definition");
    p->pos = at_tok;
}

bool parse_parameter_clause(Parser* p, Declarator* d, bool type_only) { return parameter_clause(p, d, !type_only, nullptr); }

u32 elaborated_only_here(const Parser* p) {
    u32 at_key = p->pos;
    while (kw_of(p->toks.data[at_key]) == Kw::const_ || kw_of(p->toks.data[at_key]) == Kw::volatile_) ++at_key;
    return at_key + 1;
}

bool parse_return_type_after_arrow(Parser* p) {
    const u32 saved = p->elaborated_only;
    p->elaborated_only = elaborated_only_here(p);
    const bool ok = parse_type_id(p, DeclCtx::TypeOnly);
    p->elaborated_only = saved;
    return ok;
}

bool parse_type_id(Parser* p, DeclCtx ctx) {
    DeclSpec ds = {};
    if (!parse_decl_specifiers(p, &ds, ctx)) return false;
    if (!ds.has_type) return fail(p, "expected a type");
    // ("sizeof(struct S { int a; })", a cast or a template argument: C++ defines no type there.)
    if (ds.defines_tag && !p->lang_c && p->tentative == 0) p->odd_forms.push(ds.first_tok);
    Declarator d = {};
    // ("sizeof(int(T::n))": a number made of a value, where T::n is no type without "typename".)
    const u32 strict = ctx == DeclCtx::TypeId && p->template_depth != 0 && at(p, Tok::LParen) ? u32{kDeclaratorStrict} : 0u;
    bool ok = parse_declarator(p, &d, kDeclaratorAbstract | strict);
    // ("sizeof(auto)", "(auto*)p", "U<auto>": nothing is there for "auto" to be told from. "F<auto(int) -> int>" tells it.)
    if (ok && ds.is_auto && !d.has_trailing_return && ctx == DeclCtx::TypeId && !p->lang_c && p->tentative == 0) fail(p, "'auto' is not allowed here");  // (and read on)
    // ("using T = int () -> decltype(auto);": "auto" alone is written before a return type after "->".)
    if (ok && d.has_trailing_return && (!ds.is_auto || decltype_written(p, ds)) && !p->lang_c && p->tentative == 0) fail(p, "a function with a return type after '->' is declared 'auto'");  // (and read on)
    // ("S<void(*)(auto)>": a type that is written alone is no template of its own.)
    if (ok && d.auto_params && !p->lang_c && p->tentative == 0) fail(p, "'auto' is not allowed in the parameters of a type");  // (and read on)
    give(p, &ds.orphans);
    give(p, &d.params);
    return ok;
}

bool peek_type_id(Parser* p, DeclCtx ctx, Tok closer) {
    Mark mark = look_begin(p);
    bool ok = parse_type_id(p, ctx) && at(p, closer);
    look_end(p, mark);
    return ok;
}

// "friend static class B;": a friend declaration takes no storage class.
static void friend_storage(Parser* p, const DeclSpec* ds) {
    if (ds->is_friend) fail(p, "a storage class is invalid in a friend declaration");
}

// Whether the keyword only starts a declaration of its own, and never goes on after a type.
static bool starts_another_declaration(Kw k) {
    return k == Kw::class_ || k == Kw::struct_ || k == Kw::union_ || k == Kw::enum_ || k == Kw::namespace_ || k == Kw::template_ ||
           k == Kw::using_ || k == Kw::auto_ || is_builtin_type(k);
}

// Whether the token at `i` names a type and a declarator's start follows it, "F& G()", "F f".
static bool type_then_declarator(Parser* p, u32 i) {
    const PpToken& name = p->toks.data[i];
    if (name.kind != Tok::Identifier || name.reserved != 0) return false;
    const Tok after = p->toks.data[i + 1].kind;
    if (after != Tok::Identifier && after != Tok::Amp && after != Tok::Star && after != Tok::AmpAmp) return false;
    if (after == Tok::Identifier && p->toks.data[i + 1].reserved != 0) return false;  // ("A __attribute__((aligned(16)))")
    const u32 found = lookup_unqualified(p, name.ident);
    if (found == 0) return false;
    const DeclKind kind = p->decls.data[found].kind;
    return kind == DeclKind::Class || kind == DeclKind::ClassTemplate || kind == DeclKind::Typedef || kind == DeclKind::Enum;
}

// Whether what follows a specifier names a type, "inline F& G()", "static struct S s".
static bool type_name_follows(Parser* p) {
    const PpToken& next = peek(p);
    if (next.kind != Tok::Identifier) return false;
    return next.reserved != 0 ? starts_another_declaration(kw_of(next)) : type_then_declarator(p, p->pos + 1);
}

// Whether the qualified name here ends in "::*": "A::B::*", "A<T>::*", a pointer to a member.
static bool at_member_pointer(const Parser* p) {
    u32 i = p->pos;
    u32 angles = 0;
    for (;; ++i) {
        Tok kind = p->toks.data[i].kind;
        if (angles == 0) {
            if (kind == Tok::ColonColon && p->toks.data[i + 1].kind == Tok::Star) return true;
            if (kind == Tok::Less) {
                ++angles;
            } else if (kind != Tok::ColonColon && kind != Tok::Identifier) {
                return false;
            }
        } else if (kind == Tok::Less) {
            ++angles;
        } else if (kind == Tok::Greater) {
            --angles;
        } else if (kind == Tok::GreaterGreater) {
            angles = angles > 2 ? angles - 2 : 0;
        } else if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::Eof) {
            return false;
        }
    }
}

static bool semicolon_missing_after(Parser* p, u32 body_close) {
    u32 saved = p->pos;
    p->pos = body_close + 1;  // (a missing ';' is reported after the token before it: the '}')
    fail(p, "expected ';' after the class or enum definition");
    p->pos = saved;
    return false;
}

// Whether the token is a specifier that says nothing of the type.
static bool is_bare_specifier(const PpToken& t) {
    if (t.kind != Tok::Identifier || t.reserved == 0) return false;
    switch (kw_of(t)) {
        case Kw::static_: case Kw::extern_: case Kw::inline_: case Kw::friend_: case Kw::constexpr_: case Kw::virtual_: case Kw::explicit_:
        case Kw::typedef_: case Kw::mutable_: case Kw::thread_local_: case Kw::const_: case Kw::volatile_: return true;
        default: return false;
    }
}

// Whether the name at `name` is written as "V<T>::name", of a template other than the classes around, with an
// argument that names a template parameter.
static bool of_another_specialization(const Parser* p, u32 name) {
    if (name < 4 || p->toks.data[name - 1].kind != Tok::ColonColon || (p->toks.data[name - 2].kind != Tok::Greater && p->toks.data[name - 2].kind != Tok::GreaterGreater)) return false;
    u32 open = name - 2;
    bool dependent = false;
    for (u32 depth = 0, steps = 0; open > 2 && steps < 64; --open, ++steps) {
        const Tok kind = p->toks.data[open].kind;
        if (kind == Tok::Greater) ++depth;
        if (kind == Tok::GreaterGreater) depth += 2;
        if (kind == Tok::Less && --depth == 0) break;
        if (kind == Tok::Semi || kind == Tok::LBrace) return false;
        const u32 ref = kind == Tok::Identifier && open < p->tok_ref.count ? p->tok_ref.data[open] : 0;
        if (ref != 0) {
            const DeclKind of = p->decls.data[ref].kind;
            dependent = dependent || of == DeclKind::TemplateTypeParam || of == DeclKind::TemplateValueParam || of == DeclKind::TemplateTemplateParam;
        }
    }
    const PpToken& of = p->toks.data[open - 1];
    if (!dependent || p->toks.data[open].kind != Tok::Less || of.kind != Tok::Identifier) return false;
    // (Only where a statement begins with the template: clang-cl reads "for (V<T>::iterator i = 0;;)" and
    // "n::V<T>::iterator it;" as declarations.)
    const Tok before = p->toks.data[open - 2].kind;
    if (before != Tok::Semi && before != Tok::LBrace && before != Tok::RBrace) return false;
    for (u32 scope = p->scope, steps = 0; scope != 0 && steps < 64; scope = p->scopes.data[scope].parent, ++steps) {
        const u32 owner = p->scopes.data[scope].owner;
        if (p->scopes.data[scope].kind == ScopeKind::Class && owner != 0 && p->decls.data[owner].name == of.ident) return false;
    }
    return true;
}

// "Unknown* p = x;", "const Unknown& r = x;" and "Unknown<T> v;" from the token `i`, of a name nothing declares: a declaration,
// with its type misspelt or its header left out. As an expression it assigns to a product or compares with no use, so it is an
// error either way.
static bool undeclared_type_of_pointer(Parser* p, u32 i) {
    if (p->lang_c) return false;
    if (p->toks.data[i].reserved != 0 && kw_of(p->toks.data[i]) == Kw::const_) ++i;
    const PpToken& type = p->toks.data[i];
    if (type.kind != Tok::Identifier || type.reserved != 0 || lookup_unqualified(p, type.ident) != 0) return false;
    bool args = false;
    if (++i < p->toks.count && p->toks.data[i].kind == Tok::Less) {
        if (p->template_depth != 0) return false;  // (in a template nothing says it then)
        u32 depth = 0;
        for (; i < p->toks.count; ++i) {
            const Tok k = p->toks.data[i].kind;
            if (k == Tok::Less) ++depth;
            else if (k == Tok::Greater && --depth == 0) break;
            else if (k == Tok::GreaterGreater && depth <= 2) { depth = 0; break; }
            else if (k == Tok::GreaterGreater) depth -= 2;
            else if (k == Tok::Semi || k == Tok::LBrace || k == Tok::RBrace || k == Tok::Eof) return false;
        }
        args = true;
        ++i;
    }
    u32 stars = 0;
    for (; i < p->toks.count && (p->toks.data[i].kind == Tok::Star || p->toks.data[i].kind == Tok::Amp || p->toks.data[i].kind == Tok::AmpAmp); ++i) ++stars;
    if ((stars == 0 && !args) || i + 1 >= p->toks.count || p->toks.data[i].kind != Tok::Identifier || p->toks.data[i].reserved != 0) return false;
    const Tok after = p->toks.data[i + 1].kind;
    return after == Tok::Equal || after == Tok::Colon || (args && stars == 0 && (after == Tok::Semi || after == Tok::LBrace));
}

bool parse_decl_specifiers(Parser* p, DeclSpec* ds, DeclCtx ctx) {
    ds->first_tok = p->pos;
    u32 body_close = 0;  // the "}" of a class or enum defined here
    ParentSave outer = {p->parent, p->orphans};
    if (p->tentative == 0) p->orphans = &ds->orphans;
    bool ok = true;
    u32 name_mode = kNameNoGuess;
    switch (ctx) {
        case DeclCtx::Namespace:
        case DeclCtx::Class:
        case DeclCtx::Param:
        case DeclCtx::TypeOnly:
        case DeclCtx::Conversion: name_mode = kNameWantType; break;
        default: break;
    }
    if (p->tentative == 0 && (at_kw(p, Kw::declspec) || at_kw(p, Kw::attribute) || at(p, Tok::LSquare))) {
        // "__declspec(x) [[y]] int f();" is an error in clang: scan the attributes ahead of the type.
        Mark mark = look_begin(p);
        bool declspec = false;
        bool bad = false;
        for (u32 guard = 0; guard < 64 && !bad; ++guard) {
            if (at_kw(p, Kw::declspec) || at_kw(p, Kw::attribute)) {
                declspec = declspec || at_kw(p, Kw::declspec);
                bump(p);
                if (!at(p, Tok::LParen) || !skip_balanced(p)) break;
            } else if (at(p, Tok::LSquare) && peek(p).kind == Tok::LSquare) {
                if (declspec) bad = true;
                else if (!skip_balanced(p)) break;
            } else {
                break;
            }
        }
        look_end(p, mark);
        if (bad) fail(p, "an attribute list cannot appear here");
    }
    for (;;) {
        // ("static [[x]] int", "friend [[x]] void": between a specifier and the type clang allows no "[[ ]]".)
        if (p->tentative == 0 && !ds->has_type && ds->tag_decl == 0 && at(p, Tok::LSquare) && peek(p).kind == Tok::LSquare && p->pos > ds->first_tok && is_bare_specifier(p->toks.data[p->pos - 1])) {
            fail(p, "an attribute list cannot appear here");
        }
        if (skip_attributes(p)) continue;
        const PpToken& t = cur(p);
        if (t.kind != Tok::ColonColon && t.kind != Tok::Identifier) break;
        // "struct A { A(); } A::A() {}": the class's own constructor cannot be declared here.
        if (body_close != 0 && p->tentative == 0 && ds->tag_decl != 0 && t.kind == Tok::Identifier && t.ident == p->decls.data[ds->tag_decl].name &&
            peek(p).kind == Tok::ColonColon && !at_member_pointer(p)) {
            ok = semicolon_missing_after(p, body_close);
            break;
        }
        // ("class A { } F f;": nor a type's name with a declarator after it.)
        if (body_close != 0 && p->tentative == 0 && !p->lang_c && ds->tag_decl != 0 && type_then_declarator(p, p->pos)) {
            ok = semicolon_missing_after(p, body_close);
            break;
        }
        if (t.kind == Tok::Identifier && t.reserved != 0) {
            Kw k = kw_of(t);
            bool done = false;
            // "struct A { } struct B { };": none of these can follow a class's or an enum's body in one
            // declaration, so the ";" after it was forgotten. Said at the "}", as clang does.
            // (In C "auto" is a storage class, and can.)
            if (body_close != 0 && p->tentative == 0 && starts_another_declaration(k) && !(p->lang_c && k == Kw::auto_)) {
                ok = semicolon_missing_after(p, body_close);
                break;
            }
            // ("struct B struct A {};": a class's name alone, and another class after it. The ";" was forgotten after the name.)
            if (body_close == 0 && p->tentative == 0 && !p->lang_c && !ds->is_friend && (k == Kw::struct_ || k == Kw::class_ || k == Kw::union_) && p->pos >= 2 &&
                p->toks.data[p->pos - 1].kind == Tok::Identifier && p->toks.data[p->pos - 1].reserved == 0 &&
                (kw_of(p->toks.data[p->pos - 2]) == Kw::struct_ || kw_of(p->toks.data[p->pos - 2]) == Kw::class_ || kw_of(p->toks.data[p->pos - 2]) == Kw::union_)) {
                ok = semicolon_missing_after(p, p->pos - 1);
                break;
            }
            // ("class A { } inline F& G();": nor a specifier that a type's name follows, as clang reads it.)
            if (body_close != 0 && p->tentative == 0 && !p->lang_c && k != Kw::friend_ && is_bare_specifier(t) && type_name_follows(p)) {
                ok = semicolon_missing_after(p, body_close);
                break;
            }
            switch (k) {
                case Kw::typedef_: ds->is_typedef = true; friend_storage(p, ds); bump(p); continue;
                case Kw::friend_:
                    if (p->pos > 1 && p->toks.data[p->pos - 1].kind == Tok::Greater && (p->toks.data[p->pos - 2].kind == Tok::Less || kw_of(peek(p)) == Kw::typename_)) p->odd_forms.push(p->pos);
                    if (ctx != DeclCtx::Class && p->tentative == 0) fail(p, "'friend' is only for a class's members");
                    ds->is_friend = true; if (ds->is_typedef || ds->is_static || ds->is_extern) fail(p, "a storage class is invalid in a friend declaration"); bump(p); continue;
                case Kw::static_: ds->is_static = true; friend_storage(p, ds); bump(p); continue;
                case Kw::extern_:
                    if (peek(p).kind == Tok::StringLiteral) {
                        done = true;
                        break;
                    }
                    ds->is_extern = true;
                    friend_storage(p, ds);
                    bump(p);
                    continue;
                case Kw::constexpr_: ds->is_constexpr = true; bump(p); continue;
                case Kw::virtual_:
                    if (ds->is_virtual && p->tentative == 0 && p->storage_on_type_count < 32) p->storage_on_type[p->storage_on_type_count++] = p->pos;  // ("virtual virtual")
                    ds->is_virtual = true; bump(p); continue;
                case Kw::consteval_:
                    ds->is_consteval = true;
                    bump(p);
                    continue;
                case Kw::mutable_: case Kw::register_: case Kw::thread_local_: case Kw::thread:
                    if (k == Kw::register_ && p->tentative == 0 && !p->lang_c) p->odd_forms.push(p->pos);
                    // ("__thread register int r;": a register variable is of no thread.)
                    if (k == Kw::register_ && p->tentative == 0 && !p->lang_c) {
                        for (u32 at_tok = ds->first_tok; at_tok < p->pos; ++at_tok) {
                            const Kw word = kw_of(p->toks.data[at_tok]);
                            if (word == Kw::thread || word == Kw::thread_local_) fail(p, "cannot combine 'register' with a thread's storage");  // (and read on)
                        }
                    }
                    friend_storage(p, ds);
                    bump(p);
                    continue;
                case Kw::inline_:
                case Kw::constinit_:
                case Kw::forceinline:
                case Kw::noreturn_:
                case Kw::extension: case Kw::const_: case Kw::volatile_: case Kw::restrict_: case Kw::unaligned:
                case Kw::w64: case Kw::ptr32: case Kw::ptr64: case Kw::sptr: case Kw::uptr:
                // (A calling convention first, "__stdcall int f();": it names the function's, as it does after the type.)
                case Kw::cdecl_: case Kw::stdcall_: case Kw::fastcall_: case Kw::thiscall_: case Kw::vectorcall_: case Kw::regcall_: case Kw::pascal_:
                    bump(p);
                    continue;
                case Kw::explicit_: {
                    // "explicit(condition)": the condition is kept as a requires-clause's
                    // expression is, by the "explicit" token.
                    u32 explicit_tok = p->pos;
                    bump(p);
                    if (at(p, Tok::LParen)) {
                        bump(p);
                        u32 saved = nest_begin(p);
                        ok = parse_constant_expression(p);
                        nest_end(p, saved);
                        if (ok && p->tentative == 0 && p->node != 0) p->requires_clauses.put(explicit_tok, p->node);
                        ok = ok && expect(p, Tok::RParen, "expected ')'");
                    }
                    if (!ok) break;
                    continue;
                }
                case Kw::auto_:
                    if (ds->has_type) {
                        done = true;
                        break;
                    }
                    if (p->lang_c) {
                        // ("auto int x;" is the storage class of C before C23, which has no effect on
                        // a local; "auto x = 1;" is C23's deduced type.)
                        Kw after = kw_of(peek(p));
                        if (is_builtin_type(after) || after == Kw::struct_ || after == Kw::union_ || after == Kw::enum_) {
                            bump(p);
                            continue;
                        }
                    }
                    ds->has_type = true;
                    ds->is_auto = true;
                    ds->is_dependent = true;
                    bump(p);
                    continue;
                case Kw::decltype_: {
                    if (ds->has_type) {
                        done = true;
                        break;
                    }
                    if (!(name_mode & kNameWantType)) {
                        // decltype(x)::name is a value here unless typename says otherwise.
                        // (But "decltype(x)::Iterator It(...)" declares It: a name follows.)
                        Mark mark = look_begin(p);
                        bump(p);
                        bool member = at(p, Tok::LParen) && skip_balanced(p) && at(p, Tok::ColonColon);
                        if (member) member = !qualified_name_then_name(p);
                        look_end(p, mark);
                        if (member) {
                            done = true;
                            break;
                        }
                    }
                    u32 decltype_tok = p->pos;
                    bump(p);
                    if (!expect(p, Tok::LParen, "expected '(' after decltype")) {
                        ok = false;
                        break;
                    }
                    u32 saved = nest_begin(p);
                    if (at_kw(p, Kw::auto_) && peek(p).kind == Tok::RParen) {
                        bump(p);
                        ds->is_auto = true;
                    } else {  // (and "decltype(auto(x))", C++23's decay-copy, is an expression)
                        ok = parse_expression(p);
                        if (ok && p->tentative == 0 && p->node != 0) p->decltypes.put(decltype_tok, p->node);
                    }
                    nest_end(p, saved);
                    ok = ok && expect(p, Tok::RParen, "expected ')' after decltype's operand");
                    if (!ok) break;
                    if (at(p, Tok::ColonColon)) {
                        bump(p);
                        NameInfo n = {};
                        ok = parse_name(p, &n, kNameAfterDependent | kNameWantType);
                        if (!ok) break;
                    }
                    ds->has_type = true;
                    ds->is_dependent = true;
                    continue;
                }
                case Kw::underlying_type:
                case Kw::type_transform: {
                    if (ds->has_type) {
                        done = true;
                        break;
                    }
                    // __underlying_type(T): the operand is a type, read so its names are looked up.
                    bump(p);
                    if (!expect(p, Tok::LParen, "expected '(' after __underlying_type")) {
                        ok = false;
                        break;
                    }
                    u32 saved = nest_begin(p);
                    ok = parse_type_id(p, DeclCtx::TypeOnly);
                    nest_end(p, saved);
                    ok = ok && expect(p, Tok::RParen, "expected ')' after __underlying_type's operand");
                    if (!ok) break;
                    ds->has_type = true;
                    ds->is_dependent = true;
                    continue;
                }
                case Kw::typeof_:
                case Kw::atomic_:
                    if (k == Kw::atomic_ && peek(p).kind != Tok::LParen) {
                        // "_Atomic T", C11's qualifier (clang's in C++): read as the type it qualifies.
                        bump(p);
                        continue;
                    }
                    if (ds->has_type) {
                        done = true;
                        break;
                    }
                    {
                        // "typeof(type)", "_Atomic(type)", or "typeof(expression)", whose
                        // expression is kept as decltype's is.
                        u32 keyword_tok = p->pos;
                        bump(p);
                        if (!at(p, Tok::LParen) && k == Kw::typeof_) {
                            // GNU's "typeof x", with the operand as "sizeof x" has it.
                            ok = parse_unary_expression(p);
                            if (ok && p->tentative == 0 && p->node != 0) {
                                p->decltypes.put(keyword_tok, p->node);
                                p->closers.put(keyword_tok, p->pos);  // (where the operand ends: no parenthesis says)
                            }
                            if (!ok) break;
                            ds->has_type = true;
                            ds->is_dependent = true;
                            continue;
                        }
                        if (!at(p, Tok::LParen)) {
                            ok = fail(p, "expected '('");
                            break;
                        }
                        bool type = k == Kw::atomic_ || paren_holds_type(p);
                        if (!type && !p->lang_c) {
                            // In C++ what follows the parentheses is the operand's too, "typeof(f)(1) x;", as in "sizeof(f)(1)".
                            Mark mark = look_begin(p);
                            bool more = skip_balanced(p) && (at(p, Tok::LParen) || at(p, Tok::LSquare) || at(p, Tok::Period) || at(p, Tok::Arrow));
                            look_end(p, mark);
                            if (more) {
                                ok = parse_unary_expression(p);
                                if (ok && p->tentative == 0 && p->node != 0) {
                                    p->decltypes.put(keyword_tok, p->node);
                                    p->closers.put(keyword_tok, p->pos);
                                }
                                if (!ok) break;
                                ds->has_type = true;
                                ds->is_dependent = true;
                                continue;
                            }
                        }
                        bump(p);
                        u32 saved = nest_begin(p);
                        if (type) {
                            ok = parse_type_id(p, DeclCtx::TypeOnly);
                        } else {
                            ok = parse_expression(p);
                            if (ok && p->tentative == 0 && p->node != 0) p->decltypes.put(keyword_tok, p->node);
                        }
                        nest_end(p, saved);
                        ok = ok && expect(p, Tok::RParen, "expected ')'");
                        if (!ok) break;
                    }
                    ds->has_type = true;
                    ds->is_dependent = true;
                    continue;
                case Kw::class_:
                case Kw::struct_:
                case Kw::union_:
                case Kw::interface_:
                    if (ds->has_type) {
                        done = true;
                        break;
                    }
                    {
                        u32 key_tok = p->pos;
                        // (A property clause of a member of the class is that member's, not this declaration's.)
                        const u32 clause = p->property_clause;
                        ok = parse_class_specifier(p, ds, outer, ctx == DeclCtx::Namespace || ctx == DeclCtx::Class || ctx == DeclCtx::Block,
                                                   ctx == DeclCtx::Block || ds->is_alias_target);
                        p->property_clause = clause;
                        if (!ok) break;
                        p->tok_ref.data[key_tok] = ds->type_decl;
                        p->closers.put(key_tok, p->pos);
                        if (ds->defines_tag && p->toks.data[p->pos - 1].kind == Tok::RBrace) body_close = p->pos - 1;
                    }
                    continue;
                case Kw::enum_:
                    if (ds->has_type) {
                        done = true;
                        break;
                    }
                    {
                        u32 key_tok = p->pos;
                        ok = parse_enum_specifier(p, ds, outer);
                        if (!ok) break;
                        p->tok_ref.data[key_tok] = ds->type_decl;
                        p->closers.put(key_tok, p->pos);
                        if (ds->defines_tag && p->toks.data[p->pos - 1].kind == Tok::RBrace) body_close = p->pos - 1;
                    }
                    continue;
                case Kw::typename_: {
                    if (ds->has_type) {
                        done = true;
                        break;
                    }
                    bump(p);
                    const bool alone = p->tentative == 0 && !p->lang_c && at_ident(p) && peek(p).kind != Tok::ColonColon && peek(p).kind != Tok::Less && peek(p).kind != Tok::Ellipsis;
                    NameInfo n = {};
                    ok = parse_name(p, &n, kNameWantType);
                    if (!ok) break;
                    ds->has_type = true;
                    if (n.kind == NameKind::Type || n.kind == NameKind::ClassTemplate) {
                        ds->type_decl = n.decl;
                    } else {
                        // ("typename x" of a name alone that is no type here. Of a type, "typename T a", clang-cl takes it, as cl.exe does. And read on.)
                        if (alone) fail(p, "expected a qualified name after 'typename'");
                        ds->is_dependent = true;
                    }
                    continue;
                }
                case Kw::super: break;  // a name
                case Kw::bitint: {
                    // C23's "_BitInt(N)": the width is a constant expression, kept as decltype's is.
                    u32 keyword_tok = p->pos;
                    bump(p);
                    if (!expect(p, Tok::LParen, "expected '(' after _BitInt")) {
                        ok = false;
                        break;
                    }
                    u32 saved = nest_begin(p);
                    ok = parse_assignment_expression(p);
                    if (ok && p->tentative == 0 && p->node != 0) p->decltypes.put(keyword_tok, p->node);
                    nest_end(p, saved);
                    ok = ok && expect(p, Tok::RParen, "expected ')' after _BitInt's width");
                    if (!ok) break;
                    ds->has_type = true;
                    continue;
                }
                default:
                    if (is_builtin_type(k)) {
                        // ("V int x;": a type named and then a type written.)
                        if (ds->named_type && !p->lang_c && p->tentative == 0) fail(p, "a type cannot follow another type");  // (and read on)
                        // ("typedef int T; T signed x;": a named type is neither signed nor unsigned.)
                        if (ds->named_type && p->lang_c && (k == Kw::signed_ || k == Kw::unsigned_)) p->odd_forms.push(p->pos);
                        if (k == Kw::bool_ || k == Kw::signed_ || k == Kw::unsigned_) {
                            const Kw after = kw_of(peek(p));
                            if (after == Kw::bool_ || after == Kw::signed_ || after == Kw::unsigned_) p->odd_forms.push(p->pos);
                        }
                        ds->has_type = true;
                        bump(p);
                        continue;
                    }
                    done = true;
                    break;
            }
            if (!ok || done) break;
        }
        // A name: the type, if there is none yet and it names one.
        if (ds->has_type) break;
        // (Looked at first, to see what follows it. While looking ahead already, the look is
        // kept where the name is taken: parsing each name twice takes time that doubles with
        // every level of template arguments inside one another.)
        NameInfo n = {};
        bool kept = p->tentative != 0;
        // (After a specifier, "const P& c", a name is the type: nothing else can come there.)
        bool after_specifier = p->pos > ds->first_tok;
        Mark name_mark = look_begin(p);
        bool named = parse_name(p, &n, name_mode);
        u32 end = p->pos;
        if (!kept || !named) {
            look_end(p, name_mark);
            kept = false;
        }
        if (!named) break;
        const PpToken& after = p->toks.data[end];
        // ("Clock::time_point const before": only a declaration goes on so, whatever the qualified name is found to be.)
        const bool east = (n.flags & kNameQualified) && (kw_of(after) == Kw::const_ || kw_of(after) == Kw::volatile_);
        bool is_type = false;
        bool guessed = false;
        // A constructor's name is its declarator, not a type.
        if ((n.flags & kNameIsConstructor) && after.kind == Tok::LParen && !ds->is_typedef &&
            ((n.flags & kNameQualified) ? (ctx == DeclCtx::Class || ctx == DeclCtx::Namespace)
                                        : (ctx == DeclCtx::Class && constructor_follows(p, end)))) {
            if (kept) look_end(p, name_mark);
            break;
        }
        switch (n.kind) {
            case NameKind::Type: is_type = true; break;
            case NameKind::ClassTemplate:
                // A deduction guide's name is its declarator.
                is_type = !(after.kind == Tok::LParen && (ctx == DeclCtx::Namespace || ctx == DeclCtx::Class));
                break;
            case NameKind::Concept:
                if (kw_of(after) == Kw::auto_ || kw_of(after) == Kw::decltype_) {
                    // A constrained placeholder: "Concept auto".
                    if (kept) {
                        look_keep(p, name_mark);
                        kept = false;
                        continue;
                    }
                    if (!parse_name(p, &n, name_mode)) ok = false;
                    if (ok) continue;
                }
                break;
            case NameKind::Dependent:
                // (Not a parameter of a function type that is a template argument in a template,
                // "conditional<bool(traits<D>::Flags), ...>": a dependent name is no type there
                // without "typename", and the argument is an expression.)
                if ((name_mode & kNameWantType) && !(ctx == DeclCtx::Param && p->targ_type != 0 && p->template_depth != 0)) {
                    is_type = true;
                    // A dependent name that is called is a constructor-like declarator only
                    // in a class; elsewhere what follows decides nothing more.
                } else if (is_ident(after) || east || (after_specifier && (after.kind == Tok::Amp || after.kind == Tok::AmpAmp || after.kind == Tok::Star)) ||
                           (ctx == DeclCtx::Block && !(n.flags & kNameQualified) && undeclared_type_of_pointer(p, n.name_tok))) {
                    // (A name from a base that is a template's specialization: "const P& c"
                    // with P a member of the base's own base, and "P* c = x;".)
                    is_type = true;
                    guessed = true;
                }
                break;
            case NameKind::Unknown:
                // (C89's implicit int: after "register" or "const" an unknown name is the declarator, "f(register m)".)
                if (p->lang_c && ctx == DeclCtx::Param && !ds->has_type && p->pos > ds->first_tok && (after.kind == Tok::Comma || after.kind == Tok::RParen)) break;
                if (is_ident(after) || east || kw_of(after) == Kw::operator_) {
                    is_type = true;
                    guessed = true;
                } else if (ctx == DeclCtx::Param && (after.kind == Tok::Star || after.kind == Tok::Amp || after.kind == Tok::AmpAmp ||
                                                     after.kind == Tok::Comma || after.kind == Tok::RParen || after.kind == Tok::Ellipsis)) {
                    is_type = true;
                    guessed = true;
                } else if (ctx == DeclCtx::Block && !(n.flags & kNameQualified) && undeclared_type_of_pointer(p, n.name_tok)) {
                    is_type = true;
                    guessed = true;
                    // (Its "<...>", if it has one, is read with the name.)
                    name_mode = kNameWantType;
                    if (kept && after.kind == Tok::Less) {
                        look_end(p, name_mark);
                        kept = false;
                    }
                } else if (p->in_type_default && ctx == DeclCtx::TypeOnly && !(n.flags & kNameQualified) && end == n.name_tok + 1 && after.kind != Tok::Less && !p->lang_c) {
                    is_type = true;
                    guessed = true;
                    if (p->tentative == 0) p->late_defaults.push(UnfoundName{n.name_tok, p->scope});
                }
                break;
            default: break;
        }
        if (ok && !is_type && type_of_base(p, n)) is_type = guessed = true;
        if (!ok || !is_type) {
            if (kept) look_end(p, name_mark);
            break;
        }
        if (kept) {
            look_keep(p, name_mark);
        } else if (!parse_name(p, &n, name_mode)) {
            ok = false;
            break;
        }
        // ("V<T>::iterator it;" in a function's body: of a member of a specialization that depends on a parameter,
        // clang-cl wants "typename". Of "T::iterator" it does not.)
        if (ctx == DeclCtx::Block && p->tentative == 0 && !p->lang_c && (n.flags & kNameQualified) && !ds->has_type && is_ident(after) && of_another_specialization(p, n.name_tok)) {
            fail(p, "a dependent name needs 'typename' to be a type");  // (and read on)
        }
        // ("B::B* p;": the qualified name is B's constructor, [class.qual], and no type. "struct B::B" is one, and "N::N" of
        // a namespace is whatever it declares.)
        if (p->tentative == 0 && !p->lang_c && (n.flags & kNameQualified) && !n.dependent_scope && (n.kind == NameKind::Type || n.kind == NameKind::ClassTemplate) &&
            n.name_tok >= 2 && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Class && p->toks.data[n.name_tok - 1].kind == Tok::ColonColon &&
            is_ident(p->toks.data[n.name_tok - 2]) && p->toks.data[n.name_tok - 2].ident == p->toks.data[n.name_tok].ident && p->pos == n.name_tok + 1 && !at(p, Tok::ColonColon) && !at(p, Tok::LParen)) {
            const u32 around = p->decls.data[n.decl].scope;
            const u32 owner = around != 0 ? p->scopes.data[around].owner : 0;
            if (owner == 0 || p->decls.data[owner].kind != DeclKind::Namespace || p->decls.data[owner].name != p->decls.data[n.decl].name) fail(p, "the qualified name is the class's constructor, not a type");  // (and read on)
        }
        if (guessed && p->tentative == 0) {
            ++p->stats.guessed_types;
            if (p->guesses.count < 64) p->guesses.push(ds->has_type ? p->pos : n.name_tok);
            if (n.kind == NameKind::Unknown && !(n.flags & kNameQualified) && !p->lang_c && p->toks.data[n.name_tok].kind == Tok::Identifier && p->toks.data[n.name_tok].reserved == 0) {
                p->unfound_names.push(UnfoundName{n.name_tok, p->scope, 1});
            }
        }
        // (A name that is not found to be a type has its own error.)
        // ("struct R {...}; R r;": C keeps a tag's name apart, and it names no type on its own.)
        if (p->lang_c && p->tentative == 0 && !guessed && n.kind == NameKind::Type && n.decl != 0 &&
            (p->decls.data[n.decl].kind == DeclKind::Class || p->decls.data[n.decl].kind == DeclKind::Enum) && !typedef_of_tag_name(p, n.decl)) {
            fail(p, p->decls.data[n.decl].kind == DeclKind::Enum ? "must use 'enum' tag to refer to the type"
                    : (p->decls.data[n.decl].flags & kDeclUnion) ? "must use 'union' tag to refer to the type"
                                                                 : "must use 'struct' tag to refer to the type");  // (and read on)
        }
        ds->named_type = !guessed && (n.kind == NameKind::Type || n.kind == NameKind::ClassTemplate);
        ds->has_type = true;
        if (n.kind == NameKind::Type || n.kind == NameKind::ClassTemplate) {
            ds->type_decl = n.decl;
            if (n.dependent_scope) ds->is_dependent = true;
        } else {
            ds->is_dependent = true;
        }
    }
    ds->end_tok = p->pos;
    p->parent = outer.parent;
    p->orphans = outer.orphans;
    return ok;
}

// "A<x>::type N = 0" with its "typename" left out, which clang-cl takes in a template's parameter list: a qualified name
// whose qualifier has template arguments, then what follows a parameter's type. The position after the type, or 0.
static u32 typename_left_out(Parser* p, u32 at_tok) {
    const u32 count = p->toks.count;
    u32 t = at_tok;
    bool arguments = false;  // a qualifier had some
    bool had = false;        // and the part just read has
    if (t >= count || p->toks.data[t].kind != Tok::Identifier || lookup_unqualified(p, p->toks.data[t].ident) == 0) return 0;  // (nothing is declared so)
    for (u32 parts = 0; t < count && p->toks.data[t].kind == Tok::Identifier; ++parts) {
        ++t;
        had = false;
        if (t < count && p->toks.data[t].kind == Tok::Less) {
            u32 angles = 0;
            u32 round = 0;
            for (; t < count; ++t) {
                const Tok k = p->toks.data[t].kind;
                if (k == Tok::Semi || k == Tok::LBrace || k == Tok::RBrace) return 0;
                if (k == Tok::LParen) ++round;
                else if (k == Tok::RParen && round != 0) --round;
                else if (round == 0 && k == Tok::Less) ++angles;
                else if (round == 0 && k == Tok::Greater && --angles == 0) break;
                else if (round == 0 && k == Tok::GreaterGreater && angles >= 2 && (angles -= 2) == 0) break;
            }
            if (t == count) return 0;
            ++t;
            had = true;
        }
        if (t + 1 < count && p->toks.data[t].kind == Tok::ColonColon) {
            arguments = arguments || had;
            ++t;
            continue;
        }
        if (parts == 0 || !arguments) return 0;
        const u32 next = t < count && p->toks.data[t].kind == Tok::Identifier ? t + 1 : t;
        const Tok k = next < count ? p->toks.data[next].kind : Tok::Semi;
        return k == Tok::Equal || k == Tok::Comma || k == Tok::Greater ? t : 0;
    }
    return 0;
}

bool parse_template_parameter_list(Parser* p, TemplateHead* head) {
    if (!expect(p, Tok::Less, "expected '<' after template")) return false;
    if (at_greater(p)) {
        head->empty = 1;
        return close_angle(p);
    }
    u32 outer_scope = p->scope;
    head->scope = scope_push(p, ScopeKind::TemplateParams, 0);
    ParentSave saved = {p->parent, p->orphans};
    if (p->tentative == 0) p->orphans = &head->params;
    u32 saved_greater = p->no_greater;
    p->no_greater = 1;
    bool ok = true;
    for (;;) {
        skip_attributes(p);
        if (at_kw(p, Kw::template_)) {
            if (p->pos >= 2 && peek(p).kind == Tok::Less) p->odd_forms.push(p->pos - 2);
            u32 first_tok = p->pos;
            bump(p);
            TemplateHead inner = {};
            ok = parse_template_parameter_list(p, &inner);
            if (!ok) break;
            if (at_kw(p, Kw::requires_)) {
                const u32 around = p->scope;
                if (inner.scope != 0) p->scope = inner.scope;
                ok = parse_requires_clause(p);
                p->scope = around;
            }
            if (!ok) break;
            if (!eat_kw(p, Kw::class_) && !eat_kw(p, Kw::typename_)) {
                ok = fail(p, "expected class or typename after a template template parameter's list");
                break;
            }
            bool pack = eat(p, Tok::Ellipsis);
            u32 name = 0;
            u32 name_tok = first_tok;
            if (at_ident(p)) {
                name = cur(p).ident;
                name_tok = p->pos;
                bump(p);
            }
            // (Its default is read before the parameter's own name is in scope, [basic.scope.pdecl]:
            // "template <template <class...> class _And = _And>" names the _And outside.)
            u32 default_first = 0;
            u32 default_end = 0;
            if (eat(p, Tok::Equal)) {
                default_first = p->pos;
                NameInfo n = {};
                ok = parse_name(p, &n, kNameWantType);
                if (!ok) break;
                default_end = p->pos;
            }
            u32 decl = declare(p, DeclKind::TemplateTemplateParam, name, name_tok, head->scope, pack ? kDeclPack : 0);
            adopt(p, &inner.params, decl);
            if (inner.scope != 0 && decl != 0) p->scopes.data[inner.scope].owner = decl;
            if (default_first != 0 && decl != 0) {
                DeclSyntax* syntax = syntax_of(p, decl);
                syntax->spec_first = default_first;
                syntax->spec_end = default_end;
            }
        } else {
            bool type_param = false;
            bool constrained = false;
            if (at_kw(p, Kw::class_) || at_kw(p, Kw::typename_)) {
                u32 i = 1;
                if (peek(p, i).kind == Tok::Ellipsis) ++i;
                if (is_ident(peek(p, i))) ++i;
                Tok k = peek(p, i).kind;
                type_param = k == Tok::Comma || k == Tok::Greater || k == Tok::GreaterGreater || k == Tok::Equal ||
                             k == Tok::GreaterEqual || k == Tok::GreaterGreaterEqual;
            } else if (at_ident(p) || at(p, Tok::ColonColon)) {
                NameInfo n = {};
                u32 end = 0;
                if (peek_name(p, &n, kNameNoGuess, &end) && n.kind == NameKind::Concept) {
                    Kw after = kw_of(p->toks.data[end]);
                    constrained = after != Kw::auto_ && after != Kw::decltype_;
                }
            }
            if (type_param || constrained) {
                u32 first_tok = p->pos;
                if (constrained) {
                    NameInfo n = {};
                    ok = parse_name(p, &n, kNameNoGuess);
                    if (!ok) break;
                    // ("template <std::same_as T>": the concept's first parameter is T; another type of its has to be written.)
                    if (p->tentative == 0 && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Concept && p->toks.data[p->pos - 1].kind != Tok::Greater && !(cur(p).flags & kPpSplitGreater)) {
                        u32 index = 0;
                        for (u32 c = p->decls.data[n.decl].first_child; c != 0; c = p->decls.data[c].next) {
                            if (p->decls.data[c].kind != DeclKind::TemplateTypeParam) break;
                            if (index++ == 0 || (p->decls.data[c].flags & kDeclPack)) continue;
                            const DeclSyntax* sx = syntax_of(p, c);
                            if (sx == nullptr || sx->spec_end > sx->spec_first) continue;
                            fail(p, "the concept needs more template arguments than the parameter gives it");  // (and read on)
                            break;
                        }
                    }
                    // (One with no name is declared at the last token of its constraint, "template <C<A>>": which is the current one
                    // where its '>' was split off a ">>".)
                    first_tok = (cur(p).flags & kPpSplitGreater) ? p->pos : p->pos - 1;
                } else {
                    bump(p);
                }
                bool pack = eat(p, Tok::Ellipsis);
                u32 name = 0;
                u32 name_tok = first_tok;
                if (at_ident(p)) {
                    name = cur(p).ident;
                    name_tok = p->pos;
                    bump(p);
                }
                u32 decl = declare(p, DeclKind::TemplateTypeParam, name, name_tok, head->scope, pack ? kDeclPack : 0);
                if (eat(p, Tok::Equal)) {
                    u32 default_first = p->pos;
                    ParentSave inner = parent_begin(p, decl);
                    // (The parameter is declared after its default: "class T = T" names another T.)
                    u64 key = (u64{head->scope} << 32) | name;
                    bool hide = decl != 0 && name != 0;
                    if (hide) p->names.put(key, p->decls.data[decl].prev_named);
                    const bool around = p->in_type_default;
                    p->in_type_default = true;
                    ok = parse_type_id(p, DeclCtx::TypeOnly);
                    p->in_type_default = around;
                    if (hide) p->names.put(key, decl);
                    parent_end(p, inner);
                    if (!ok) break;
                    if (decl != 0) {
                        DeclSyntax* syntax = syntax_of(p, decl);
                        syntax->spec_first = default_first;
                        syntax->spec_end = p->pos;
                    }
                }
            } else {
                DeclSpec ds = {};
                const u32 type_first = p->pos;
                ok = parse_decl_specifiers(p, &ds, DeclCtx::TemplateParam);
                if (ok && !ds.has_type && !p->lang_c) {
                    const u32 after = typename_left_out(p, type_first);
                    if (after != 0) {
                        p->pos = after;
                        const bool named = at_ident(p);
                        const u32 name = named ? cur(p).ident : 0;
                        const u32 name_tok = named ? p->pos : type_first;
                        if (named) bump(p);
                        u32 decl = declare(p, DeclKind::TemplateValueParam, name, name_tok, head->scope, 0);
                        if (decl != 0) {
                            DeclSyntax* syntax = syntax_of(p, decl);
                            syntax->spec_first = type_first;
                            syntax->spec_end = after;
                        }
                        if (eat(p, Tok::Equal)) {
                            ParentSave inner = parent_begin(p, decl);
                            p->node = 0;
                            ok = parse_constant_expression(p);
                            parent_end(p, inner);
                            if (!ok) break;
                            if (decl != 0) p->decls.data[decl].init = p->node;
                        }
                        if (!eat(p, Tok::Comma)) break;
                        continue;
                    }
                }
                if (ok && !ds.has_type) ok = fail(p, "expected a template parameter");
                if (!ok) break;
                if (ds.is_typedef && p->tentative == 0 && !p->lang_c) fail(p, "a template parameter cannot be declared 'typedef'");  // (and read on)
                if (p->tentative == 0 && !p->lang_c) {
                    // (Of its own words: a lambda inside "decltype(...)" may have a static variable.)
                    u32 depth = 0;
                    const Kw head_word = kw_of(p->toks.data[ds.first_tok]);
                    const bool tagged = head_word == Kw::class_ || head_word == Kw::struct_ || head_word == Kw::union_ || head_word == Kw::enum_;
                    for (u32 at_tok = ds.first_tok; at_tok < p->pos; ++at_tok) {
                        const Tok kind = p->toks.data[at_tok].kind;
                        // ("template <class D : B {}>": no type is defined in a template parameter.)
                        if (depth == 0 && tagged && kind == Tok::LBrace) {
                            const u32 past = p->pos;
                            p->pos = at_tok;  // (told where the body opens)
                            fail(p, "a type cannot be defined in a type specifier");  // (and read on)
                            p->pos = past;
                            break;
                        }
                        if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) ++depth;
                        if (depth != 0 && (kind == Tok::RParen || kind == Tok::RBrace || kind == Tok::RSquare)) --depth;
                        if (depth != 0) continue;
                        const Kw word = kw_of(p->toks.data[at_tok]);
                        if (word == Kw::thread || word == Kw::thread_local_ || word == Kw::static_ || word == Kw::extern_) {
                            fail(p, "a template parameter has no storage class");  // (and read on)
                            break;
                        }
                    }
                }
                Declarator d = {};
                ok = parse_declarator(p, &d, 0);
                if (!ok) break;
                // ("template <int &&>": a parameter is never an rvalue reference, [temp.param]/8.)
                if (p->tentative == 0 && !p->lang_c && d.first_tok < d.end_tok && p->toks.data[d.first_tok].kind == Tok::AmpAmp) {
                    const Kw word = kw_of(p->toks.data[ds.first_tok]);
                    if (word == Kw::int_ || word == Kw::char_ || word == Kw::long_ || word == Kw::bool_ || word == Kw::unsigned_) fail(p, "a template parameter cannot be an rvalue reference");  // (and read on)
                }
                u32 decl = declare(p, DeclKind::TemplateValueParam, d.has_name ? d.name : 0, d.has_name ? d.name_tok : ds.first_tok,
                                   head->scope, d.is_pack ? kDeclPack : 0);
                for (u32 t = d.first_tok; t < d.end_tok; ++t) p->has_reference_parameters |= p->toks.data[t].kind == Tok::Amp;
                adopt(p, &ds.orphans, decl);
                adopt(p, &d.params, decl);
                if (decl != 0) {
                    DeclSyntax* syntax = syntax_of(p, decl);
                    syntax->spec_first = ds.first_tok;
                    syntax->spec_end = ds.end_tok;
                    syntax->decl_first = d.first_tok;
                    syntax->decl_end = d.end_tok;
                }
                if (eat(p, Tok::Equal)) {
                    ParentSave inner = parent_begin(p, decl);
                    p->node = 0;
                    // (The parameter is declared after its default: "bool IsPrimitive = IsPrimitive"
                    // names the class's member.)
                    u64 key = (u64{head->scope} << 32) | (d.has_name ? d.name : 0);
                    bool hide = decl != 0 && d.has_name && d.name != 0;
                    if (hide) p->names.put(key, p->decls.data[decl].prev_named);
                    ok = at(p, Tok::LBrace) ? parse_braced_init_list(p) : parse_constant_expression(p);
                    if (hide) p->names.put(key, decl);
                    parent_end(p, inner);
                    if (!ok) break;
                    if (decl != 0) p->decls.data[decl].init = p->node;
                }
            }
        }
        if (!eat(p, Tok::Comma)) break;
    }
    p->no_greater = saved_greater;
    parent_end(p, saved);
    p->scope = outer_scope;
    return ok && close_angle(p);
}

bool run_deferred(Parser* p, u32 from) {
    u32 saved_pos = p->pos;
    u32 saved_scope = p->scope;
    u32 saved_first = p->head_first;
    u32 saved_count = p->head_count;
    u32 saved_greater = p->no_greater;
    ParentSave saved_parent = {p->parent, p->orphans};
    p->head_first += p->head_count;
    p->head_count = 0;
    p->no_greater = 0;
    p->orphans = nullptr;
    bool ok = true;
    for (u32 i = from; ok && i < p->deferred.count; ++i) {
        DeferredParse later = p->deferred.data[i];
        p->pos = later.tok;
        p->scope = later.scope;
        p->parent = later.parent;
        if (later.kind == kDeferredNoexcept) {
            // (Its "(" is the token before; its "noexcept" the one before that.)
            ok = parse_constant_expression(p) && at(p, Tok::RParen);
            if (ok && p->node != 0) p->noexcepts.put(later.tok - 2, p->node);
            continue;
        }
        if (later.kind == kDeferredInit) {
            if (names_later_member(p, later)) ok = parse_initializer(p, later.parent);
            continue;
        }
        if (later.kind == kDeferredLambda) {
            ok = parse_initializer(p, later.parent) && (p->pos == later.end || fail(p, "expected ';' after the data member's initializer"));
            continue;
        }
        ok = parse_function_body(p);
        if (ok && later.parent != 0) p->decls.data[later.parent].init = p->node;
        ++p->stats.deferred_bodies;
    }
    p->deferred.truncate(from);
    if (ok) p->pos = saved_pos;
    p->scope = saved_scope;
    p->head_first = saved_first;
    p->head_count = saved_count;
    p->no_greater = saved_greater;
    parent_end(p, saved_parent);
    return ok;
}

// In C, after "f(a, b)" and before the body: the declarations that type its parameters,
// "int a; char* b;" (K&R). Each gives the parameter of its name these tokens as its syntax.
static bool knr_declarations(Parser* p, u32 fn, u32 open) {
    if (p->tentative == 0) p->knr_lists.put(open, fn);
    while (!at(p, Tok::LBrace) && !at(p, Tok::Semi) && !at(p, Tok::Comma) && !at(p, Tok::Equal) && !at(p, Tok::Eof)) {
        DeclSpec ds = {};
        if (!parse_decl_specifiers(p, &ds, DeclCtx::Param)) return false;
        for (;;) {
            Declarator pd = {};
            if (!parse_declarator(p, &pd, kDeclaratorNamed | kDeclaratorParam)) return false;
            u32 param = 0;
            for (u32 c = p->decls.data[fn].first_child; c != 0 && param == 0; c = p->decls.data[c].next) {
                if (p->decls.data[c].kind == DeclKind::Param && p->decls.data[c].name == pd.name) param = c;
            }
            if (param == 0) return fail(p, "a declaration of a name that is not a parameter");
            adopt(p, &pd.params, param);
            DeclSyntax* syntax = syntax_of(p, param);
            // ("int x, x;": a declaration after the ")" has given it its type already.)
            if (p->tentative == 0 && syntax->spec_first > p->decls.data[param].tok) fail(p, "the parameter is declared twice");  // (and read on)
            syntax->spec_first = ds.first_tok;
            syntax->spec_end = ds.end_tok;
            syntax->decl_first = pd.first_tok;
            syntax->decl_end = pd.end_tok;
            if (!eat(p, Tok::Comma)) break;
        }
        if (!expect(p, Tok::Semi, "expected ';' after a parameter's declaration")) return false;
    }
    if (at(p, Tok::Semi) && p->tentative == 0 && p->pos > 0 && p->toks.data[p->pos - 1].kind == Tok::RParen) fail(p, "a list of names without types is for a function's definition");  // (and read on)
    // ("int f(x) { ... }": a name of the list that no declaration gives a type, which C99 has no "int" for.)
    for (u32 c = at(p, Tok::LBrace) && p->tentative == 0 ? p->decls.data[fn].first_child : 0; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Param && p->decls.data[c].name != 0 && syntax_of(p, c)->spec_first <= p->decls.data[c].tok) {
            if (p->knr_untyped_count < 16) p->knr_untyped[p->knr_untyped_count++] = p->decls.data[c].tok;
            break;
        }
    }
    return true;
}

// "typedef struct A {};" and "int;". (Where "class", "enum" and their like are written, something may be declared all the same.)
static void note_declaring_nothing(Parser* p, const DeclSpec& ds, bool in_class) {
    // ("static union {};": an anonymous union with nothing in it. In a class it is told elsewhere.)
    const bool empty_union = !in_class && !ds.is_typedef && ds.end_tok >= ds.first_tok + 3 && p->toks.data[ds.end_tok - 1].kind == Tok::RBrace && p->toks.data[ds.end_tok - 2].kind == Tok::LBrace &&
                             kw_of(p->toks.data[ds.end_tok - 3]) == Kw::union_ &&
                             !(ds.first_tok != 0 && is_ident(p->toks.data[ds.first_tok - 1]) && str_eq(pp_spelling(p->pp, &p->arena, p->toks.data[ds.first_tok - 1]), str_lit("export")));
    // ("enum {};" names nothing and holds nothing.)
    const bool empty_enum = !ds.is_typedef && ds.end_tok >= ds.first_tok + 3 && p->toks.data[ds.end_tok - 1].kind == Tok::RBrace && p->toks.data[ds.end_tok - 2].kind == Tok::LBrace && kw_of(p->toks.data[ds.end_tok - 3]) == Kw::enum_;
    if (!ds.is_typedef && !empty_union && !empty_enum) {
        if (ds.is_friend || ds.tag_decl != 0 || !ds.has_type || (ds.first_tok != 0 && kw_of(p->toks.data[ds.first_tok - 1]) == Kw::template_)) return;
        for (u32 tok = ds.first_tok; tok < ds.end_tok; ++tok) {
            const Kw word = kw_of(p->toks.data[tok]);
            if (word == Kw::class_ || word == Kw::struct_ || word == Kw::union_ || word == Kw::enum_) return;
        }
    }
    for (u32 i = 0; i < p->declares_nothing_count; ++i) {
        if (p->declares_nothing[i] == ds.first_tok) return;
    }
    if (p->declares_nothing_count < 64) p->declares_nothing[p->declares_nothing_count++] = ds.first_tok;
}

// "static struct S {};", "const enum E { a };": the word is of an object, and there is none. Only of a type that is named.
static void note_storage_on_type(Parser* p, const DeclSpec& ds) {
    if (ds.is_friend || ds.is_typedef) return;
    u32 said = 0;
    bool found = false;
    // (Only the words before "struct": what follows holds the name, its arguments and the members.)
    for (u32 tok = ds.first_tok; tok + 1 < ds.end_tok; ++tok) {
        const Kw kw = kw_of(p->toks.data[tok]);
        if (kw == Kw::template_) return;  // ("extern template struct A<int>;")
        if (kw == Kw::class_ || kw == Kw::struct_ || kw == Kw::union_ || kw == Kw::enum_) {
            u32 name = tok + 1;
            if (kw == Kw::enum_ && (kw_of(p->toks.data[name]) == Kw::class_ || kw_of(p->toks.data[name]) == Kw::struct_)) ++name;
            if (found && p->toks.data[name].kind == Tok::Identifier && p->storage_on_type_count < 32) p->storage_on_type[p->storage_on_type_count++] = said;
            return;
        }
        // ("extern \"C\" struct S {};" is the linkage's.)
        const bool storage = kw == Kw::static_ || kw == Kw::register_ || kw == Kw::thread_local_ || kw == Kw::const_ ||
                             (kw == Kw::extern_ && p->toks.data[tok + 1].kind != Tok::StringLiteral);
        if (storage && !found) found = true, said = tok;
    }
}

// "INFO;" or "struct tagINFO;" in a structure of C, INFO being a structure defined before (Microsoft's; "MONITORINFO;" of <winuser.h>'s
// MONITORINFOEXW): a member of that type with no name, whose members are the structure's own. As if its body were written here, "struct { ... };",
// from the tokens it was read from; the current token stays.
static bool unnamed_member(Parser* p, u32 type_decl) {
    const u32 structure = defined_structure(p, type_decl);
    if (structure == 0) return true;
    const u32 after = p->pos;
    p->pos = syntax_of(p, structure)->spec_first;
    DeclSpec again = {};
    const ParentSave outer = {p->parent, p->orphans};
    p->body_again = true;
    const bool ok = parse_class_specifier(p, &again, outer, false, false);
    p->body_again = false;
    p->pos = after;
    if (!ok || again.tag_decl == 0) return false;
    Decl* tag = &p->decls.data[again.tag_decl];
    tag->reserved |= kClassAnonymousMember;
    if (tag->own_scope != 0) scope_link(p, p->scope, tag->own_scope);
    return true;
}

bool parse_simple_declaration(Parser* p, DeclCtx ctx, u32 end, bool* range) {
    DeclSpec ds = {};
    if (!parse_decl_specifiers(p, &ds, ctx)) return false;
        // ("friend T...;" of each type of a pack: C++26's, which clang takes before it.)
        if (!p->lang_c && ds.is_friend && at(p, Tok::Ellipsis)) bump(p);
    if (at(p, Tok::Semi) && end != kEndCondition) {
        // Only a type: "struct S { ... };", "friend class X;".
        give(p, &ds.orphans);
        if (!ds.has_type && p->pos == ds.first_tok) return fail(p, "expected a declaration");
        if (p->tentative == 0 && !p->lang_c) note_declaring_nothing(p, ds, ctx == DeclCtx::Class);
        if (p->tentative == 0 && !p->lang_c && p->head_count == 0) note_storage_on_type(p, ds);
        // ("friend auto;" names no class.)
        if (p->tentative == 0 && !p->lang_c && ds.is_friend && ds.is_auto) fail(p, "'auto' is not allowed in a friend declaration");  // (and read on)
        // (C23's "constexpr" is for an object: not for a tag alone, or nothing.)
        for (u32 tok = ds.first_tok; p->tentative == 0 && p->lang_c && p->c23 && tok < p->pos; ++tok) {
            if (kw_of(p->toks.data[tok]) != Kw::constexpr_) continue;
            fail(p, "'constexpr' is only for the declaration of an object");  // (and read on)
            break;
        }
        // ("constexpr struct S {};": there is no object to be one.)
        if (p->tentative == 0 && !p->lang_c && ds.defines_tag && (ds.is_constexpr || ds.is_consteval)) fail(p, "'constexpr' is only for the declaration of an object or a function");  // (and read on)
        // ("alignas(8) struct S {};", "[[x]] union U {};": nothing is declared that the attribute could be of.)
        if (p->tentative == 0 && !p->lang_c && ds.defines_tag && ctx != DeclCtx::Class && ds.tag_decl != 0 && p->decls.data[ds.tag_decl].name != 0 && p->head_count == 0 &&
            (kw_of(p->toks.data[ds.first_tok]) == Kw::alignas_ || (p->toks.data[ds.first_tok].kind == Tok::LSquare && p->toks.data[ds.first_tok + 1].kind == Tok::LSquare) ||
             (ds.first_tok >= 2 && p->toks.data[ds.first_tok - 1].kind == Tok::RSquare && p->toks.data[ds.first_tok - 2].kind == Tok::RSquare))) fail(p, "an attribute of a class is written after its 'class', 'struct' or 'union'");  // (and read on)
        if ((ctx == DeclCtx::Class || ctx == DeclCtx::Block || (ctx == DeclCtx::Namespace && p->head_count == 0)) && ds.defines_tag && ds.tag_decl != 0 && p->tentative == 0 &&
            !(p->lang_c && ctx != DeclCtx::Class)) {  // (C: "union { int a; };" outside a structure declares nothing)
            // "union { int a; float b; };" in a class is a member object of that type. (In a
            // block, a local object of it, "union { const void* as_void; T as_T; };".)
            Decl* tag = &p->decls.data[ds.tag_decl];
            if (tag->kind == DeclKind::Class && tag->name == 0 && !(tag->flags & kDeclTypedefName)) {
                const bool one_object = ctx == DeclCtx::Namespace || (ds.is_static && !p->lang_c);  // (the program's: of a block too, "static union { ... };")
                tag->reserved |= ctx == DeclCtx::Class ? kClassAnonymousMember : one_object ? kClassAnonymousGlobal : kClassAnonymousLocal;
                // (Its members are the class's own, found by name before any outside it.)
                if (tag->own_scope != 0) scope_link(p, p->scope, tag->own_scope);
                // ("struct { int b; };" outside a class is nothing: only a union may be anonymous there.)
                for (u32 tok = ds.first_tok; !p->lang_c && ctx != DeclCtx::Class && tok < p->pos; ++tok) {
                    const Kw word = kw_of(p->toks.data[tok]);
                    if (word == Kw::typedef_ || word == Kw::union_) break;
                    if (word != Kw::struct_ && word != Kw::class_) continue;
                    fail(p, "anonymous structs and classes must be class members");  // (and read on)
                    break;
                }
                if (!p->lang_c && (tag->flags & kDeclUnion)) {
                    // (One in an unnamed namespace is the file's own without the word.)
                    bool in_unnamed = false;
                    for (u32 sc = p->scope, steps = 0; sc != 0 && p->scopes.data[sc].parent != 0 && steps < 64 && !in_unnamed; sc = p->scopes.data[sc].parent, ++steps) {
                        const u32 owner = p->scopes.data[sc].owner;
                        in_unnamed = p->scopes.data[sc].kind == ScopeKind::Namespace && owner != 0 && (p->decls.data[owner].name == 0 || p->decls.data[owner].name == kNameAnonNamespace);
                        break;  // (the namespace it is written in, not one further out)
                    }
                    if (ctx == DeclCtx::Namespace && !ds.is_static && !in_unnamed) fail(p, "anonymous unions at namespace or global scope must be declared 'static'");  // (and read on)
                    if (ctx == DeclCtx::Class && ds.is_static) fail(p, "an anonymous union in a class cannot be declared 'static'");  // (and read on)
                }
            }
        }
        if (p->lang_c && ctx == DeclCtx::Class && !ds.defines_tag && ds.type_decl != 0 && p->tentative == 0 && !unnamed_member(p, ds.type_decl)) return false;
        bump(p);
        return true;
    }
    bool after_function = false;  // the last declarator is a function's, with nothing after it
    for (;;) {
        if (at_binding(p, &ds)) {
            u32 declarator_tok = p->pos;
            if (!at(p, Tok::LSquare)) bump(p);
            u32 open_tok = p->pos;
            bump(p);
            u32 scope = scope_for_declaration(p, p->scope);
            u32 whole = declare_unnamed(p, DeclKind::Decomposition, 0, open_tok, scope, 0);
            adopt(p, &ds.orphans, whole);
            if (whole != 0) {
                // As a variable's declarator would be, with "[" standing for the name:
                // "const auto& [" has the specifiers "const auto" and the declarator "& [".
                DeclSyntax* syntax = syntax_of(p, whole);
                syntax->spec_first = ds.first_tok;
                syntax->spec_end = ds.end_tok;
                syntax->decl_first = declarator_tok;
                syntax->decl_end = open_tok + 1;
            }
            while (at_ident(p)) {
                declare(p, DeclKind::Binding, cur(p).ident, p->pos, scope, 0);
                bump(p);
                skip_attributes(p);
                if (!eat(p, Tok::Comma)) break;
            }
            if (!expect(p, Tok::RSquare, "expected ']' after the structured binding's names")) return false;
            if (end == kEndFor && at(p, Tok::Colon)) {
                *range = true;
                return true;
            }
            // ("auto [a, b] = x;" stands alone, and its type is written "auto".)
            if (p->tentative == 0) {
                if (decltype_written(p, ds)) fail(p, "a structured binding's type is written 'auto'");  // (and read on)
                if (declarator_tok > 0 && p->toks.data[declarator_tok - 1].kind == Tok::Comma) fail(p, "a structured binding is declared alone");  // (and read on)
                // ("C auto [x, y] = a;": a concept has no one type to hold to.)
                for (u32 tok = ds.first_tok + 1; tok < ds.end_tok && tok < p->toks.count; ++tok) {
                    if (kw_of(p->toks.data[tok]) != Kw::auto_) continue;
                    if (p->toks.data[tok - 1].kind == Tok::Greater || (p->toks.data[tok - 1].kind == Tok::Identifier && kw_of(p->toks.data[tok - 1]) == Kw::none)) fail(p, "a structured binding cannot be declared with a concept");  // (and read on)
                }
            }
            if (!parse_initializer(p, whole)) return false;
            if (p->tentative == 0 && at(p, Tok::Comma)) fail(p, "a structured binding is declared alone");  // (and read on)
        } else if (ctx == DeclCtx::Class && at(p, Tok::Colon)) {
            // An unnamed bit-field.
            if ((ds.is_static || ds.is_typedef) && !p->lang_c && p->tentative == 0) fail(p, "only a data member can be a bit-field");  // (and read on)
            u32 field = declare_unnamed(p, DeclKind::Field, 0, p->pos, scope_for_declaration(p, p->scope), 0);
            adopt(p, &ds.orphans, field);
            u32 colon_tok = p->pos;
            bump(p);
            p->node = 0;
            if (!parse_constant_expression(p)) return false;
            if (field != 0) {
                DeclSyntax* syntax = syntax_of(p, field);
                syntax->spec_first = ds.first_tok;
                syntax->spec_end = ds.end_tok;
                syntax->decl_first = colon_tok;
                syntax->decl_end = colon_tok;
                syntax->extra = p->node;
            }
            // (A default member initializer on it is an error that sema reports.)
            if (!parse_initializer(p, field)) return false;
        } else {
            Declarator d = {};
            u32 flags = kDeclaratorNamed;
            if (ctx != DeclCtx::Class && !ds.is_typedef && ds.has_type) {
                flags |= kDeclaratorMaybeInit;
                if (ctx != DeclCtx::Namespace) flags |= kDeclaratorStrict;
            }
            if (!parse_declarator(p, &d, flags)) return false;
            // ("int = 5;": a value given to nothing that is named.)
            if (d.name == 0 && !p->lang_c && p->tentative == 0 && ctx != DeclCtx::Condition && ds.has_type && at(p, Tok::Equal) && !at_binding(p, &ds)) fail(p, "expected a name before '='");
            if (d.qualifier_scope != 0 || (d.flags & kNameQualified)) {
                // A qualified name: dependent names in the parameters were types after all.
                // (The check above was made before the name was known to be qualified only
                // for block scope, where it cannot be.)
            }
            // (In C a declaration whose specifiers name no type has C89's implicit int: "static x;".)
            bool implicit_int = p->lang_c && ds.end_tok > ds.first_tok;
            if (!ds.has_type && !implicit_int && !(d.flags & (kNameIsConstructor | kNameIsDestructor | kNameIsConversion)) && !d.is_function) {
                declarator_leave(p, &d);
                // ("Cx& r;" and "Cx* h();" of a name that is no type: shown at the name, as clang does, not at what follows it.)
                const u32 after = p->pos;
                if (after > 0 && p->toks.data[after - 1].kind == Tok::Identifier && (at(p, Tok::Amp) || at(p, Tok::AmpAmp) || at(p, Tok::Star) || at(p, Tok::Identifier))) {
                    p->pos = after - 1;
                    fail(p, "a type name that is not declared");
                    p->pos = after;
                    return false;
                }
                return fail(p, "expected a type");
            }
            u32 decl = declare_entity(p, &ds, &d, ctx);
            // (A C++ function with no type that is no constructor, destructor, conversion or deduction guide:
            // sema reports it.)
            if (decl != 0 && !p->lang_c && !ds.has_type && !ds.is_typedef && d.is_function && ctx != DeclCtx::Block && d.name != 0 && d.name < kNameSpecial &&
                !(d.flags & (kNameIsConstructor | kNameIsDestructor | kNameIsConversion)) && !d.has_trailing_return && !(p->decls.data[decl].flags & kDeclFriend)) {
                syntax_of(p, decl)->extra |= kSyntaxNoType;
            }
            // ("void A::f();" outside class A declares nothing new.)
            if (ctx == DeclCtx::Namespace && d.is_function && !ds.is_typedef && !ds.is_friend && !p->lang_c && p->tentative == 0 && p->explicit_instantiation == 0 && decl != 0 &&
                p->scopes.data[p->decls.data[decl].scope].kind == ScopeKind::Class && d.name_tok > 0 && (p->toks.data[d.name_tok - 1].kind == Tok::ColonColon || (p->toks.data[d.name_tok - 1].kind == Tok::Tilde && p->toks.data[d.name_tok - 2].kind == Tok::ColonColon)) && (at(p, Tok::Semi) || at(p, Tok::Comma)) &&
                !(p->decls.data[decl].flags & kDeclSpecialization) && !specialized_head_before(p, ds.first_tok)) {
                fail(p, "a member declared outside its class must be defined there");  // (and read on)
            }
            // ("auto a() -> int, b() -> int;".)
            if (d.has_trailing_return && ctx != DeclCtx::Condition && !p->lang_c && p->tentative == 0 &&
                (at(p, Tok::Comma) || (d.first_tok != 0 && p->toks.data[d.first_tok - 1].kind == Tok::Comma))) {
                fail(p, "a declaration with a trailing return type declares one thing");  // (and read on)
            }
            if (d.auto_params && (!d.is_function || ds.is_typedef) && !p->lang_c && p->tentative == 0) fail(p, "'auto' is not allowed in these parameters");  // (and read on)
            // ("typedef auto T;" gives T nothing to be.)
            if (ds.is_typedef && ds.is_auto && !d.has_trailing_return && !p->lang_c && p->tentative == 0) fail(p, "'auto' cannot be what a typedef names");  // (and read on)
            if (ds.is_auto && !p->lang_c && p->tentative == 0 && ds.end_tok < p->toks.count) {
                const bool deduced = decltype_written(p, ds);
                // ("decltype(auto)* f();", "decltype(auto) f() -> int;".)
                if (deduced && (p->toks.data[ds.end_tok].kind == Tok::Star || d.has_trailing_return)) fail(p, "nothing is added to 'decltype(auto)'");  // (and read on)
                for (u32 t = ds.first_tok; d.is_function && !d.has_trailing_return && t < ds.end_tok; ++t) {
                    if (kw_of(p->toks.data[t]) == Kw::virtual_) fail(p, "a virtual function's return type cannot be deduced");  // (and read on)
                }
            }
            // ("operator int() -> int": the type converted to is the whole of it.)
            if (d.has_trailing_return && (d.flags & kNameIsConversion) && !p->lang_c && p->tentative == 0) fail(p, "a conversion function has no trailing return type");  // (and read on)
            // ("if (int f());", not what comes before the condition: "if (int f(); f())".)
            if (ctx == DeclCtx::Condition && d.is_function && at(p, Tok::RParen) && !p->lang_c && p->tentative == 0) fail(p, "a condition cannot declare a function");  // (and read on)
            // ("void N::f();" among the statements of a function.)
            // (With a body it is told as a function defined there, once.)
            // ("template<class> friend void A::f() = delete;": a friend defined is named without a qualifier, [class.friend]/6.)
            if (ds.is_friend && d.is_function && !p->lang_c && p->tentative == 0 && d.name_tok > 0 && p->toks.data[d.name_tok - 1].kind == Tok::ColonColon && at(p, Tok::Equal)) {
                fail(p, "a friend defined here cannot be named with a qualifier");  // (and read on)
            }
            if (ctx == DeclCtx::Block && d.is_function && !ds.is_typedef && !p->lang_c && p->tentative == 0 && d.name_tok > 0 && p->toks.data[d.name_tok - 1].kind == Tok::ColonColon &&
                !at(p, Tok::LBrace) && !at(p, Tok::Colon) && !at_kw(p, Kw::try_)) {
                fail(p, "a qualified function cannot be declared inside a function");  // (and read on)
            }
            if (d.is_pack && !p->lang_c && p->tentative == 0) fail(p, "only a parameter of a function or of a template can be a pack");  // (and read on)
            if (d.has_trailing_return && d.is_function && ds.has_type && !ds.is_auto && !p->lang_c && p->tentative == 0)
                fail(p, "a return type after '->' takes 'auto' as the type before the name");  // (and read on)
            if (d.knr_open != 0 && d.is_function && !ds.is_typedef && decl != 0 && !knr_declarations(p, decl, d.knr_open)) return false;
            bool ok = true;
            // ("F f = 0;" of a typedef of a function type is a pure specifier as "f(int) = 0" is.)
            bool function_like = d.is_function || (decl != 0 && p->decls.data[decl].kind == DeclKind::Function && d.plain);
            after_function = function_like;
            if (function_like && !ds.is_typedef) {
                for (;;) {
                    if (skip_attributes(p)) continue;
                    if (at_word(p, kWord_override_) || at_word(p, kWord_final_) || at_word(p, kWord_sealed) || at_word(p, kWord_abstract)) {
                        if (decl != 0 && !at_word(p, kWord_abstract)) {
                            const u32 bit = at_word(p, kWord_override_) ? kSyntaxOverride : kSyntaxFinal;
                            u32& extra = syntax_of(p, decl)->extra;
                            extra |= (extra & bit) ? bit | kSyntaxRepeated : bit;
                        }
                        bump(p);
                    } else if (at_kw(p, Kw::requires_)) {
                        u32 saved_scope = p->scope;
                        ParentSave saved_parent = parent_begin(p, decl);
                        if (d.proto_scope != 0) p->scope = d.proto_scope;
                        // (A member function is not declared yet where its clause is: "void empty() requires requires { empty(r); }" names
                        // what the namespace has.)
                        const u64 own_name = decl != 0 && p->tentative == 0 && p->scopes.data[p->decls.data[decl].scope].kind == ScopeKind::Class ? u64{p->decls.data[decl].scope} << 32 | d.name : 0;
                        u32* latest = own_name != 0 ? p->names.find(own_name) : nullptr;
                        const u32 own = latest != nullptr && (*latest == decl || p->decls.data[*latest].target == decl) ? *latest : 0;
                        if (own != 0) *latest = p->decls.data[own].prev_named;
                        ok = parse_requires_clause(p);
                        if (own != 0) *p->names.find(own_name) = own;
                        p->scope = saved_scope;
                        parent_end(p, saved_parent);
                        if (!ok) break;
                    } else if (at_kw(p, Kw::asm_)) {
                        bump(p);
                        check_asm_label(p);
                        if (!at(p, Tok::LParen) || !skip_balanced(p)) ok = fail(p, "expected '(' after asm");
                        if (!ok) break;
                    } else {
                        break;
                    }
                }
                if (ok && p->tentative == 0 && !p->lang_c && d.is_function && at(p, Tok::Equal) && peek(p).kind == Tok::Number &&
                    !str_eq(pp_spelling(p->pp, &p->arena, peek(p)), str_lit("0"))) {
                    fail(p, "only '= 0', '= default' or '= delete' can follow a function's declarator");  // (and read on)
                }
                if (ok && at(p, Tok::Equal) && (peek(p).kind == Tok::Number || kw_of(peek(p)) == Kw::default_ || kw_of(peek(p)) == Kw::delete_)) {
                    if (decl != 0) {
                        Kw what = kw_of(peek(p));
                        syntax_of(p, decl)->extra |= what == Kw::default_ ? kSyntaxDefaulted : what == Kw::delete_ ? kSyntaxDeleted : kSyntaxPure;
                    }
                    const bool pure = peek(p).kind == Tok::Number;
                    const bool deleted = kw_of(peek(p)) == Kw::delete_;
                    bump(p);
                    bump(p);
                    // ("int f() = delete, g;": one that is deleted or defaulted is a definition, and stands alone.)
                    if (!pure && p->tentative == 0 && !p->lang_c && (at(p, Tok::Comma) || (d.first_tok != 0 && p->toks.data[d.first_tok - 1].kind == Tok::Comma))) {
                        fail(p, "'= delete' or '= default' defines a function, which is declared alone");  // (and read on)
                    }
                    if (at(p, Tok::LParen) && p->tentative == 0 && (!deleted || peek(p).kind != Tok::StringLiteral)) fail(p, deleted ? "expected a message in quotes after '= delete('" : "expected ';' after this");  // (and read on)
                    if (at(p, Tok::LParen) && !skip_balanced(p)) ok = fail(p, "expected ')'");
                    // (MSVC, and clang-cl with it, lets a pure function be defined where it is declared, "virtual void F() = 0 {}".)
                    if (ok && pure && ctx == DeclCtx::Class && at(p, Tok::LBrace)) {
                        ok = function_definition(p, ds, &d, decl, ctx);
                        declarator_leave(p, &d);
                        return ok;
                    }
                } else if (ok && (at(p, Tok::LBrace) || at(p, Tok::Colon) || at_kw(p, Kw::try_))) {
                    // (Said once for a function that lost its '}', not of every definition after it, as clang does.)
                    if (ctx != DeclCtx::Block) {
                        p->nested_function_told = false;
                    } else if (p->tentative == 0 && !p->nested_function_told) {
                        p->nested_function_told = true;
                        fail(p, "a function cannot be defined inside another function");  // (and read on)
                    }
                    // ("void f() : x(0) {}": a constructor has no type written, and only it initializes members.)
                    if (at(p, Tok::Colon) && ds.has_type && !p->lang_c && p->tentative == 0) fail(p, "only a constructor takes member initializers");  // (and read on)
                    if (decl != 0 && p->decls.data[decl].name == kNameDeductionGuide && p->tentative == 0) fail(p, "a deduction guide has no body");  // (and read on)
                    ok = function_definition(p, ds, &d, decl, ctx);
                    declarator_leave(p, &d);
                    return ok;
                }
            } else {
                if (ctx == DeclCtx::Class && at(p, Tok::Colon)) {
                    if (ds.is_static && !p->lang_c && p->tentative == 0) fail(p, "a static member cannot be a bit-field");  // (and read on)
                    if (ds.is_typedef && p->tentative == 0) fail(p, "a typedef cannot be a bit-field");  // (and read on)
                    bump(p);
                    p->node = 0;
                    // (A member is not declared yet where its width is: "int x : sizeof x;" names another x.)
                    const u64 own_name = decl != 0 && p->tentative == 0 && d.name != 0 ? u64{p->decls.data[decl].scope} << 32 | d.name : 0;
                    u32* latest = own_name != 0 ? p->names.find(own_name) : nullptr;
                    const bool hide = latest != nullptr && *latest == decl;
                    if (hide) *latest = p->decls.data[decl].prev_named;
                    ok = parse_constant_expression(p);
                    if (hide) *p->names.find(own_name) = decl;
                    if (ok && decl != 0) syntax_of(p, decl)->extra = p->node;
                }
                if (ok) {
                    skip_attributes(p);
                    if (at_kw(p, Kw::asm_)) {
                        bump(p);
                        check_asm_label(p);
                        if (!at(p, Tok::LParen) || !skip_balanced(p)) ok = fail(p, "expected '(' after asm");
                        skip_attributes(p);
                    }
                }
                if (ok && end == kEndFor && at(p, Tok::Colon)) {
                    // ("for (int a, b : x)": a range declares one variable.)
                    if (p->tentative == 0 && d.first_tok != 0 && p->toks.data[d.first_tok - 1].kind == Tok::Comma) fail(p, "a range-based for declares one variable");  // (and read on)
                    declarator_leave(p, &d);
                    *range = true;
                    return true;
                }
                if (ok && ctx == DeclCtx::Condition && p->tentative == 0 && at_condition_end(p))
                    fail(p, "a variable declared in a condition needs '=' or braces before its value");  // (and read on)
                if (ok && !ds.is_typedef) {
                    const u32 outer_auto = p->auto_declaring;
                    if (ds.is_auto && !d.has_trailing_return && !p->lang_c) p->auto_declaring = decl;  // ("auto (*f)(int) -> int" has its type)
                    ok = parse_initializer(p, decl);
                    p->auto_declaring = outer_auto;
                }
                // ("if (static int x = f())". Before a ';' it is the statement's own first part, which may be static.)
                if (ok && ctx == DeclCtx::Condition && (ds.is_static || ds.is_typedef || (ds.first_tok < p->toks.count && kw_of(p->toks.data[ds.first_tok]) == Kw::thread_local_)) && !p->lang_c && p->tentative == 0 && at(p, Tok::RParen)) fail(p, "a variable declared in a condition has no storage class");  // (and read on)
            }
            declarator_leave(p, &d);
            if (!ok) return false;
        }
        if (!eat(p, Tok::Comma)) break;
        // "int a, [[x]] b;": an attribute list cannot start a later declarator of a declaration.
        if (!p->lang_c && p->tentative == 0 && at(p, Tok::LSquare) && peek(p).kind == Tok::LSquare) {
            fail(p, "an attribute list cannot appear here");
            skip_attributes(p);
        }
    }
    give(p, &ds.orphans);
    if (end == kEndCondition) return true;
    // (In C the last member of a struct or union without its ";", "struct T { int a; char b } t;": clang takes it with a
    // warning. In C++ it is an error.)
    if (p->lang_c && ctx == DeclCtx::Class && at(p, Tok::RBrace)) return true;
    // ("int main()" and a statement: a body that lost its '{', said at what is there as clang says it. Before what reads as
    // another declaration it is the ';' that is missing.)
    if (after_function && ctx == DeclCtx::Namespace && p->tentative == 0 && !at(p, Tok::Semi) && !at(p, Tok::Eof) && !starts_declaration(p)) {
        return fail(p, "expected a function body after the declarator");
    }
    return expect(p, Tok::Semi, "expected ';' after the declaration");
}

bool parse_declaration(Parser* p, DeclCtx ctx) {
    const PpToken& t = cur(p);
    if (t.kind == Tok::Semi) {
        if (p->tentative == 0 && !p->lang_c && (ctx == DeclCtx::Namespace || ctx == DeclCtx::Class)) p->extra_semis.push(p->pos * 4 + (ctx == DeclCtx::Class ? kExtraSemiClass : kExtraSemiOutside));
        bump(p);
        return true;
    }
    // Microsoft's attributes, "[uuid("...")] class C;" and "[returnvalue:SA_Post(attr=1)]", which clang-cl
    // takes and says nothing of: stepped over. (No declaration begins with one "[".)
    if (t.kind == Tok::LSquare && peek(p).kind != Tok::LSquare && !p->lang_c && (ctx == DeclCtx::Namespace || ctx == DeclCtx::Class)) {
        const u32 open = p->pos;
        if (!skip_balanced(p)) return fail(p, "expected ']'");
        // (Its words are no names of the program's: marked as looked up, for the check of names nothing declares.)
        for (u32 i = open; i < p->pos; ++i) {
            if (p->toks.data[i].kind == Tok::Identifier) p->tok_ref.data[i] = p->global_decl;
        }
        return at(p, Tok::Eof) || at(p, Tok::RBrace) || parse_declaration(p, ctx);
    }
    // "__attribute__((weak)) extern \"C\" void f();": the linkage specification is the declaration's, the
    // attributes are of what it declares. The two tokens "extern" and "C" are moved before the attributes.
    if ((at_kw(p, Kw::attribute) || at_kw(p, Kw::declspec)) && p->tentative == 0) {
        u32 i = p->pos;
        const u32 count = p->toks.count;
        while (i + 1 < count && (kw_of(p->toks.data[i]) == Kw::attribute || kw_of(p->toks.data[i]) == Kw::declspec) && p->toks.data[i + 1].kind == Tok::LParen) {
            u32 depth = 0;
            i += 1;
            for (; i < count; ++i) {
                if (p->toks.data[i].kind == Tok::LParen) ++depth;
                if (p->toks.data[i].kind == Tok::RParen && --depth == 0) {
                    ++i;
                    break;
                }
            }
        }
        if (i != p->pos && i + 2 < count && kw_of(p->toks.data[i]) == Kw::extern_ && p->toks.data[i + 1].kind == Tok::StringLiteral) {
            PpToken linkage[2] = {p->toks.data[i], p->toks.data[i + 1]};
            for (u32 k = i + 1; k >= p->pos + 2; --k) p->toks.data[k] = p->toks.data[k - 2];
            p->toks.data[p->pos] = linkage[0];
            p->toks.data[p->pos + 1] = linkage[1];
        }
    }
    // A module declaration or import, "module m;", "module;", "module :private;", "import m;",
    // "import <h>;": names nothing the code after it uses, so it is only passed over.
    if (ctx == DeclCtx::Namespace && p->tentative == 0 && !p->lang_c && (at_word(p, kWord_module_) || at_word(p, kWord_import_))) {
        const PpToken& next = peek(p);
        const bool is_module = at_word(p, kWord_module_);
        bool unit = next.kind == Tok::Semi ? is_module : (next.kind == Tok::Identifier && next.reserved == 0) || next.kind == Tok::Colon ||
                                                         (!is_module && (next.kind == Tok::Less || next.kind == Tok::StringLiteral));
        if (unit) {
            const bool private_fragment = is_module && next.kind == Tok::Colon;
            const bool exported = p->pos > 0 && kw_of(p->toks.data[p->pos - 1]) == Kw::export_;
            // (A private module fragment is only in a module interface unit, "export module M;".)
            if (private_fragment && p->module_unit == 1) return fail(p, "private module fragment in module implementation unit");
            if (is_module && next.kind != Tok::Semi && !private_fragment) p->module_unit = exported ? 2 : 1;
            if (!is_module) p->module_imported = true;
            while (!at(p, Tok::Semi) && !at(p, Tok::Eof)) bump(p);
            return expect(p, Tok::Semi, "expected ';' after the module declaration");
        }
    }
    if (t.kind == Tok::LSquare && peek(p).kind == Tok::LSquare && !p->lang_c && p->tentative == 0) {
        // "[[gnu::strong]] using namespace D;": an attribute before a using directive.
        u32 saved = p->pos;
        skip_attributes(p);
        if (at_kw(p, Kw::using_)) return parse_using(p);
        p->pos = saved;
    }
    if (t.kind == Tok::Identifier && t.reserved != 0) {
        switch (kw_of(t)) {
            case Kw::template_: return parse_template_declaration(p, ctx);
            case Kw::export_:
                bump(p);
                // ("export int x;" outside a module: there is nothing to export from. "export module M;" begins one.)
                if (p->tentative == 0 && !p->lang_c && p->module_unit == 0 && !at_word(p, kWord_module_) && !at_word(p, kWord_import_)) fail(p, "'export' is written only in a module interface unit");  // (and read on)
                if (at(p, Tok::LBrace) && ctx == DeclCtx::Namespace) {
                    // "export { ... }": the declarations inside, each exported.
                    bump(p);
                    while (!at(p, Tok::RBrace)) {
                        if (at(p, Tok::Eof)) return fail(p, "expected '}' to end the export declaration");
                        if (!parse_declaration(p, DeclCtx::Namespace)) return false;
                    }
                    bump(p);
                    return true;
                }
                return parse_declaration(p, ctx);
            case Kw::namespace_:
                // (An alias, "namespace M = N;", may stand anywhere.)
                if (ctx != DeclCtx::Namespace && !(is_ident(peek(p)) && p->pos + 2 < p->toks.count && p->toks.data[p->pos + 2].kind == Tok::Equal))
                    return fail(p, "a namespace can only be defined at file or namespace scope");
                return parse_namespace(p);
            case Kw::inline_:
                if (kw_of(peek(p)) == Kw::namespace_) return parse_namespace(p);
                if (kw_of(peek(p)) == Kw::template_ && p->toks.data[p->pos + 2].kind != Tok::Less) {  // (GNU's "inline template ...")
                    bump(p);
                    return parse_template_declaration(p, ctx);
                }
                break;
            case Kw::using_: return parse_using(p);
            case Kw::static_assert_: {
                bump(p);
                if (!expect(p, Tok::LParen, "expected '(' after static_assert")) return false;
                if (at(p, Tok::RParen) && p->tentative == 0) fail(p, "static_assert needs a condition");  // (and read on)
                const u32 condition = p->pos;
                u32 saved = nest_begin(p);
                bool ok = parse_expression_list(p, Tok::RParen);
                nest_end(p, saved);
                // ("static_assert(sizeof(A) == 4);" among A's own members: A is not complete there. Of a template only where it is made.)
                const Scope& home = p->scopes.data[p->scope];
                if (ctx == DeclCtx::Class && !p->lang_c && p->tentative == 0 && home.kind == ScopeKind::Class && home.owner != 0 && !(home.flags & kScopeTemplated)) {
                    const u32 own = p->decls.data[home.owner].name;
                    for (u32 at_tok = condition; own != 0 && at_tok + 3 < p->pos; ++at_tok) {
                        const Kw word = kw_of(p->toks.data[at_tok]);
                        if ((word != Kw::sizeof_ && word != Kw::alignof_) || p->toks.data[at_tok + 1].kind != Tok::LParen || p->toks.data[at_tok + 2].kind != Tok::Identifier ||
                            p->toks.data[at_tok + 2].ident != own || p->toks.data[at_tok + 3].kind != Tok::RParen) continue;
                        fail(p, "'sizeof' and 'alignof' need a complete class, which this one is not among its own members");  // (and read on)
                        break;
                    }
                }
                // (C++26: the message is read as text, not evaluated, and says no encoding.)
                if (ok && p->cxx26 && p->tentative == 0 && p->pos >= 3) {
                    const Tok message = p->toks.data[p->pos - 2].kind;
                    const Tok before = p->toks.data[p->pos - 3].kind;
                    if (message > Tok::StringLiteral && message <= Tok::Utf32StringLiteral && before == Tok::Comma) fail(p, "an unevaluated string literal cannot have an encoding prefix");
                }
                // (C takes a string literal alone. C++26 takes an object with size() and data() too, and clang warns only of one before it.)
                if (ok && p->tentative == 0 && p->node != 0 && p->nodes.data[p->node].next != 0) {
                    const u32 written = p->nodes.data[p->node].next;
                    u32 message = written;
                    while (p->nodes.data[message].kind == NodeKind::Paren && p->nodes.data[message].first != 0) message = p->nodes.data[message].first;
                    const NodeKind kind = p->nodes.data[message].kind;
                    const bool is_string = kind == NodeKind::String && message == written;
                    const bool no_object = kind == NodeKind::InitList || kind == NodeKind::String || kind == NodeKind::Number || kind == NodeKind::Char || kind == NodeKind::Bool || kind == NodeKind::Nullptr;
                    if (!is_string && (p->lang_c || no_object)) fail(p, "the message of static_assert is a string literal");  // (and read on)
                }
                // (The condition is the first of the list; the message after it is not kept.)
                if (ok && p->tentative == 0 && p->node != 0) {
                    StaticAssertNote note = {p->node, p->scope};
                    p->static_asserts.push(note);
                }
                return ok && expect(p, Tok::Semi, "expected ';' after static_assert");
            }
            case Kw::extern_:
                if (peek(p).kind == Tok::StringLiteral) {
                    const Str linkage = pp_spelling(p->pp, &p->arena, peek(p));
                    if (p->tentative == 0 && linkage.len != 0 && linkage.data[0] == '"' && !str_eq(linkage, str_lit("\"C\"")) && !str_eq(linkage, str_lit("\"C++\""))) fail(p, "unknown language in a linkage specification");  // (and read on)
                    if (p->tentative == 0 && ctx != DeclCtx::Namespace) fail(p, "a linkage specification can only be at file or namespace scope");
                    // extern "C" and extern "C++": what is declared inside has that linkage.
                    bool is_c = peek(p).length == 3;
                    u32 saved_linkage = p->c_linkage;
                    bump(p);
                    bump(p);
                    p->c_linkage = is_c ? 1 : 0;
                    if (!eat(p, Tok::LBrace)) {
                        bool ok = parse_declaration(p, ctx);
                        p->c_linkage = saved_linkage;
                        return ok;
                    }
                    while (!at(p, Tok::RBrace)) {
                        if (at(p, Tok::Eof) || !parse_declaration(p, ctx)) {
                            p->c_linkage = saved_linkage;
                            return at(p, Tok::Eof) ? fail(p, "expected '}' to end the linkage specification") : false;
                        }
                    }
                    p->c_linkage = saved_linkage;
                    bump(p);
                    return true;
                }
                if (kw_of(peek(p)) == Kw::template_) {
                    if (p->tentative == 0) note_exported_declaration(p, p->pos);
                    bump(p);
                    return parse_template_declaration(p, ctx);
                }
                break;
            case Kw::static_:
                // ("static template struct A<int>;": GNU's explicit instantiation.)
                if (kw_of(peek(p)) == Kw::template_ && p->toks.data[p->pos + 2].kind != Tok::Less) {
                    bump(p);
                    return parse_template_declaration(p, ctx);
                }
                break;
            case Kw::asm_:
                bump(p);
                if (!at(p, Tok::LParen) || !skip_balanced(p)) return fail(p, "expected '(' after asm");
                return expect(p, Tok::Semi, "expected ';' after asm");
            case Kw::extension:
                bump(p);
                return parse_declaration(p, ctx);
            case Kw::public_:
            case Kw::private_:
            case Kw::protected_:
                if (ctx == DeclCtx::Class) {
                    Kw access = kw(p);
                    u8 code = access == Kw::public_ ? kDeclPublic : access == Kw::protected_ ? kDeclProtected : kDeclPrivate;
                    if (p->tentative == 0 && p->scopes.data[p->scope].kind == ScopeKind::Class) {
                        Scope* sc = &p->scopes.data[p->scope];
                        sc->flags = static_cast<u8>((sc->flags & ~kScopeAccessMask) | (code << 2));
                    }
                    bump(p);
                    // ("public __attribute__((unavailable)):": only an annotation may be written there.)
                    if (p->tentative == 0 && at_kw(p, Kw::attribute) && peek(p).kind == Tok::LParen && p->toks.data[p->pos + 2].kind == Tok::LParen) {
                        const PpToken& said = p->toks.data[p->pos + 3];
                        const Str word = said.kind == Tok::Identifier ? strtab_get(&p->pp->session->idents, StrId{said.ident}) : Str{};
                        if (word.len != 0 && !str_eq(word, str_lit("annotate")) && !str_eq(word, str_lit("__annotate__"))) fail(p, "an access specifier takes only annotation attributes");  // (and read on)
                    }
                    skip_attributes(p);
                    return expect(p, Tok::Colon, "expected ':' after the access specifier");
                }
                break;
            case Kw::if_exists:
            case Kw::if_not_exists: {
                // The declarations in the braces are ones of the scope around them, where the name is declared so far (or is not).
                const NameExists wanted = kw(p) == Kw::if_exists ? NameExists::Yes : NameExists::No;
                bump(p);
                const u32 condition = p->pos;
                NameExists exists = NameExists::NotKnown;
                if (!parse_exists_condition(p, &exists)) return false;
                if (exists != wanted) return skip_exists_group(p, condition, exists != NameExists::NotKnown);
                bump(p);
                while (!at(p, Tok::RBrace)) {
                    if (at(p, Tok::Eof)) return fail(p, "expected '}'");
                    if (!parse_declaration(p, ctx)) return false;
                }
                bump(p);
                return true;
            }
            default: break;
        }
    }
    return parse_simple_declaration(p, ctx, kEndSemi, nullptr);
}

// Whether the "(" at the token is closed before an operator that no declarator, with its initializer, has
// after it: "T(a), f(x).y;" is an expression.
static bool group_is_operand(Parser* p) {
    u32 depth = 0;
    for (u32 q = p->pos; q + 1 < p->toks.count; ++q) {
        const Tok kind = p->toks.data[q].kind;
        if (kind == Tok::LParen) ++depth;
        if (kind != Tok::RParen || --depth != 0) continue;
        const Tok next = p->toks.data[q + 1].kind;
        return next == Tok::Period || next == Tok::PeriodStar || next == Tok::ArrowStar || next == Tok::PlusPlus || next == Tok::MinusMinus ||
               next == Tok::Plus || next == Tok::Minus || next == Tok::Slash || next == Tok::Percent || next == Tok::Question ||
               next == Tok::PipePipe || next == Tok::LessLess || next == Tok::EqualEqual || next == Tok::ExclaimEqual;
    }
    return false;
}

// After the first declarator of "T(a)...", at what follows it: whether the rest of the statement reads as the
// declaration's, [stmt.ambig]: each initializer is stepped over, and each "," has a declarator after it. A list of
// more than one that no ";" ends, "if (T(a), x)", is no condition's declaration. (Where an initializer has a "<",
// whose "," may be a template argument's, the rest is not looked at.)
static bool later_declarators_declare(Parser* p) {
    bool listed = false;
    for (u32 steps = 0; steps < 4096; ++steps) {
        // (Nothing follows an initializer in parentheses or braces: "T(a), f(0).b;" is an expression.)
        if (at(p, Tok::LParen) || at(p, Tok::LBrace)) {
            if (!skip_balanced(p)) return true;
            const Tok k = tk(p);
            if (k != Tok::Eof && k != Tok::Semi && k != Tok::Comma && k != Tok::RParen && k != Tok::RBrace && k != Tok::RSquare && k != Tok::Colon) return false;
        }
        // To the "," or ";" that ends this declarator's initializer.
        for (u32 depth = 0;; bump(p)) {
            const Tok k = tk(p);
            if (k == Tok::Eof) return true;
            if (depth == 0 && k == Tok::Semi) return true;
            if (depth == 0 && (k == Tok::RParen || k == Tok::RBrace || k == Tok::RSquare)) return !listed;
            if (depth == 0 && k == Tok::Comma) break;
            if (depth == 0 && k == Tok::Less) return true;
            if (k == Tok::LParen || k == Tok::LBrace || k == Tok::LSquare) ++depth;
            if (k == Tok::RParen || k == Tok::RBrace || k == Tok::RSquare) --depth;
        }
        bump(p);  // ","
        listed = true;
        Declarator d = {};
        // (No variable has template arguments of its own: "C(n), f<int>(m);" is an expression.)
        const bool parsed = parse_declarator(p, &d, kDeclaratorNamed | kDeclaratorMaybeInit) && d.has_name && !d.has_template_args;
        declarator_leave(p, &d);
        if (!parsed) return false;
        const Tok after = tk(p);
        const bool follows = after == Tok::Semi || after == Tok::Equal || after == Tok::Comma || after == Tok::LBrace || after == Tok::Colon ||
                             after == Tok::LParen || after == Tok::RParen || at_kw(p, Kw::attribute) || at_kw(p, Kw::asm_);
        if (!follows || (after == Tok::LParen && group_is_operand(p))) return false;
    }
    return true;
}

bool starts_declaration(Parser* p) {
    const PpToken& t = cur(p);
    if (t.kind == Tok::LSquare && peek(p).kind == Tok::LSquare) {
        Mark mark = look_begin(p);
        skip_attributes(p);
        bool result = starts_declaration(p);
        look_end(p, mark);
        return result;
    }
    if (t.kind != Tok::ColonColon && t.kind != Tok::Identifier) return false;
    bool cast_or_auto = false;  // "auto(": a declaration only with an initializer, or a function's
    if (t.kind == Tok::Identifier && t.reserved != 0) {
        Kw k = kw_of(t);
        if (at_decl_specifier_keyword(k)) return true;
        switch (k) {
            case Kw::using_: case Kw::namespace_: case Kw::static_assert_: case Kw::template_: case Kw::declspec:
            case Kw::attribute: case Kw::alignas_:
                return true;
            // ("_Atomic(float) x = 2.0f;": the specifier with a type. "_Atomic x" and the like read as declarations by the specifiers.)
            case Kw::atomic_:
                if (peek(p).kind == Tok::LParen) return true;
                break;
            case Kw::auto_:
                if (peek(p).kind == Tok::LBrace) return false;
                if (peek(p).kind != Tok::LParen) return true;
                // ("auto (r) = 5;" declares, "auto(x) + 1" is a cast: told by what follows the declarator.)
                cast_or_auto = true;
                break;
            case Kw::decltype_:
            case Kw::typename_:
            case Kw::typeof_:
            case Kw::underlying_type:
            case Kw::type_transform:
            case Kw::super: break;
            default:
                if (!is_builtin_type(k)) return false;
                break;
        }
    }
    if (undeclared_type_of_pointer(p, p->pos)) return true;
    Mark mark = look_begin(p);
    DeclSpec ds = {};
    bool result = false;
    if (parse_decl_specifiers(p, &ds, DeclCtx::Block) && ds.has_type) {
        Tok k = tk(p);
        if (at_ident(p) || k == Tok::Star || k == Tok::Amp || k == Tok::AmpAmp || k == Tok::Semi || at_kw(p, Kw::operator_)) {
            result = true;
        } else if (is_qualifier(kw(p)) || k == Tok::Ellipsis || at_decltype_member_pointer(p)) {
            result = true;
        } else if (k == Tok::Equal && !p->lang_c) {
            result = true;  // ("int = 5;": a declaration that names nothing, which is said where it is read)
        } else if (k == Tok::LSquare) {
            // ("int [3] x;" is a declaration written wrongly, and said as one.)
            result = ds.is_auto || (peek(p).kind != Tok::LSquare && brackets_before_name(p));
        } else if (k == Tok::LParen || k == Tok::ColonColon) {
            Declarator d = {};
            // ("T(value<0>());" makes a T: no block declares a specialization.)
            if (parse_declarator(p, &d, kDeclaratorNamed | kDeclaratorMaybeInit) && d.has_name &&
                !(d.is_function && p->toks.data[d.name_tok].kind == Tok::Identifier && p->toks.data[d.name_tok + 1].kind == Tok::Less)) {
                // "T(a)(1);" declares a, with (1) its initializer.
                Tok after = tk(p);
                result = (after == Tok::Semi && (!cast_or_auto || d.is_function)) || after == Tok::Equal || after == Tok::Comma ||
                         after == Tok::LBrace || after == Tok::Colon || after == Tok::LParen || at_kw(p, Kw::attribute);
                if (after == Tok::LParen && group_is_operand(p)) result = false;
                if (result && after == Tok::LParen) {
                    // "T(a)(1)(2);" is a call: the initializer "(1)" is not followed by another "(".
                    u32 q = p->pos, depth = 0;
                    for (; q < p->toks.count; ++q) {
                        Tok kind = p->toks.data[q].kind;
                        if (kind == Tok::LParen) ++depth;
                        else if (kind == Tok::RParen && --depth == 0) { ++q; break; }
                    }
                    if (q < p->toks.count && p->toks.data[q].kind == Tok::LParen) result = false;
                }
                // "T(a), ++a;" is an expression: each declarator of the list must be one.
                if (result && after != Tok::Semi) {
                    declarator_leave(p, &d);
                    result = later_declarators_declare(p);
                    look_end(p, mark);
                    return result;
                }
            }
            declarator_leave(p, &d);
        }
    }
    look_end(p, mark);
    return result;
}

bool parse_condition_declaration(Parser* p) { return parse_simple_declaration(p, DeclCtx::Condition, kEndCondition, nullptr); }

bool parse_translation_unit(Parser* p, Pp* pp) {
    pp_run(pp);
    parser_begin(p, pp);
    return parse_translation_unit_tokens(p);
}

bool parse_translation_unit_tokens(Parser* p) {
    // "__uptr" and "__sptr" where no pointer can follow them are names, as clang has them: glibc's
    // "union wait" has members of these names ("union wait *__uptr;"). (After a prefix: only the tokens it did
    // not go over, its last one again as something else may follow it now.)
    for (u32 i = p->pointer_words_from; i + 1 < p->toks.count; ++i) {
        PpToken& t = p->toks.data[i];
        if (t.kind != Tok::Identifier || t.reserved == 0) continue;
        Kw k = kw_of(t);
        if (k != Kw::uptr && k != Kw::sptr) continue;
        // ("(void* __ptr32 __uptr)x": of that pointer.)
        if (i != 0 && p->toks.data[i - 1].reserved != 0 && (kw_of(p->toks.data[i - 1]) == Kw::ptr32 || kw_of(p->toks.data[i - 1]) == Kw::ptr64))
            continue;
        Tok next = p->toks.data[i + 1].kind;
        if (next == Tok::Semi || next == Tok::Comma || next == Tok::RParen || next == Tok::Equal || next == Tok::Colon) t.reserved = 0;
    }
    p->pointer_words_from = p->toks.count < 2 ? 0 : p->toks.count - 2;
    u32 top_scope = p->scope;
    u32 recoveries = 0;
    while (!at(p, Tok::Eof)) {
        if (at(p, Tok::RBrace) && p->tentative == 0) {
            fail(p, "this '}' closes nothing");
            bump(p);
            continue;
        }
        if (parse_declaration(p, DeclCtx::Namespace)) continue;
        // Where a declaration failed: go on after the next ";" or the "}" that closes what it was in, so
        // that errors further down are found too.
        if (recoveries++ >= 64 || p->tentative != 0) break;
        u32 depth = 0;
        while (!at(p, Tok::Eof)) {
            Tok k = cur(p).kind;
            if (k == Tok::LBrace) ++depth;
            if (k == Tok::RBrace) {
                if (depth <= 1) { bump(p); break; }
                --depth;
            } else if (k == Tok::Semi && depth == 0) {
                bump(p);
                break;
            }
            bump(p);
        }
        p->scope = top_scope;
    }
    // The bodies of templates left for here. (A prefix that is read alone has its own read at its end.)
    for (; p->at_end_from < p->at_end.count; ++p->at_end_from) {
        const DeferredParse later = p->at_end.data[p->at_end_from];
        const u32 end = p->pos;
        p->pos = later.tok;
        p->scope = later.scope;
        const ParentSave saved = parent_begin(p, later.parent);
        if (parse_function_body(p) && later.parent != 0) p->decls.data[later.parent].init = p->node;
        parent_end(p, saved);
        ++p->stats.deferred_bodies;
        p->pos = end;
        p->scope = top_scope;
    }
    // ("template <class T = B> struct A {}; struct B {};": the type that is declared by now.)
    for (; p->late_from < p->late_defaults.count; ++p->late_from) {
        const UnfoundName late = p->late_defaults.data[p->late_from];
        const u32 around = p->scope;
        p->scope = late.scope;
        const u32 found = lookup_unqualified(p, p->toks.data[late.tok].ident);
        p->scope = around;
        const DeclKind kind = found != 0 ? p->decls.data[found].kind : DeclKind::None;
        if (kind == DeclKind::Class || kind == DeclKind::Enum || kind == DeclKind::Typedef) p->tok_ref.data[late.tok] = found;
    }
    if (at(p, Tok::Eof) && p->error_count == 0) return true;
    if (p->error_count == 0) fail(p, "the declaration could not be parsed");
    return false;
}

}  // namespace uc
