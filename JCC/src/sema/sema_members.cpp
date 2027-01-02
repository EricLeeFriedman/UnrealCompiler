// What is wrong with a declaration whatever it is used for: a member declared twice in its class, the forms of constructors,
// destructors, conversion and operator functions, specifiers that do not go together, bases and overriding functions.
// A function, static data member, variable template or default argument given twice.
//
// Each check reports only what is certain. Those that read types leave alone what depends on a template parameter.
#include "sema/sema_internal.h"

namespace uc {

namespace {

// ---- specifiers ----

// The words among a declaration's specifiers, one bit for each.
enum : u32 {
    kSpecVoid = 1 << 0,
    kSpecInt = 1 << 1,
    kSpecFloating = 1 << 2,   // float, and the floating-point types that take no other word
    kSpecDouble = 1 << 3,
    kSpecChar = 1 << 4,
    kSpecOtherChar = 1 << 5,  // bool, wchar_t, char8_t, char16_t, char32_t
    kSpecSizedInt = 1 << 6,   // __int8 to __int64
    kSpecShort = 1 << 7,
    kSpecSigned = 1 << 8,
    kSpecUnsigned = 1 << 9,
    kSpecAuto = 1 << 10,
    kSpecTag = 1 << 11,       // a class, an enumeration, typename, decltype
    kSpecRepeated = 1 << 12,  // a word that names a type, twice (not "enum class", "typename decltype(a)::b")
    kSpecStatic = 1 << 13,
    kSpecExtern = 1 << 14,
    kSpecThreadLocal = 1 << 15,
    kSpecMutable = 1 << 16,
    kSpecVirtual = 1 << 17,
    kSpecExplicit = 1 << 18,
    kSpecConstexpr = 1 << 19,
    kSpecConsteval = 1 << 20,
    kSpecTypedef = 1 << 21,
    kSpecFriend = 1 << 22,
    kSpecRegister = 1 << 23,
    kSpecOther = 1 << 24,     // a word these checks do not know the rules of
};

struct Specifiers {
    u32 words;
    u32 longs;
};
UC_ASSERT_PLAIN_DATA(Specifiers);

u32 specifier_word(Kw kw) {
    switch (kw) {
        case Kw::void_: return kSpecVoid;
        case Kw::int_: return kSpecInt;
        case Kw::float_: return kSpecFloating;
        case Kw::double_: return kSpecDouble;
        case Kw::char_: return kSpecChar;
        case Kw::bool_: case Kw::wchar_t_: case Kw::char8_t_: case Kw::char16_t_: case Kw::char32_t_: return kSpecOtherChar;
        case Kw::int8: case Kw::int16: case Kw::int32: case Kw::int64: return kSpecSizedInt;
        case Kw::short_: return kSpecShort;
        case Kw::signed_: return kSpecSigned;
        case Kw::unsigned_: return kSpecUnsigned;
        case Kw::auto_: return kSpecAuto;
        case Kw::class_: case Kw::struct_: case Kw::union_: case Kw::enum_: case Kw::interface_: case Kw::typename_: case Kw::decltype_: return kSpecTag;
        case Kw::static_: return kSpecStatic;
        case Kw::extern_: return kSpecExtern;
        case Kw::thread_local_: case Kw::thread: return kSpecThreadLocal;
        case Kw::mutable_: return kSpecMutable;
        case Kw::virtual_: return kSpecVirtual;
        case Kw::explicit_: return kSpecExplicit;
        case Kw::constexpr_: return kSpecConstexpr;
        case Kw::consteval_: return kSpecConsteval;
        case Kw::typedef_: return kSpecTypedef;
        case Kw::friend_: return kSpecFriend;
        case Kw::register_: return kSpecRegister;
        case Kw::int128: case Kw::int128_t: case Kw::uint128_t: case Kw::float128: case Kw::float16: case Kw::complex_: case Kw::bitint: case Kw::bf16: case Kw::typeof_: case Kw::atomic_:
        case Kw::underlying_type: case Kw::type_transform: return kSpecOther;
        default: return 0;
    }
}

Specifiers specifiers_of(const Sema* s, const DeclSyntax& x) {
    Specifiers out = {};
    for (u32 t = x.spec_first; t < x.spec_end && t < s->p->toks.count; ++t) {
        const Tok kind = tok_at(s, t).kind;
        if (kind == Tok::LParen || kind == Tok::LSquare || kind == Tok::LBrace) {
            t = skip_group(s, t, x.spec_end) - 1;
            continue;
        }
        if (kind == Tok::Less) {
            const u32 after = skip_template_args(s, t);
            if (after == 0 || after > x.spec_end) {
                out.words |= kSpecOther;
                return out;
            }
            t = after - 1;
            continue;
        }
        const Kw kw = kw_at(s, t);
        if (kw == Kw::long_) ++out.longs;
        const u32 word = kw == Kw::auto_ && s->p->lang_c ? 0 : specifier_word(kw);  // (C's "auto int a;": a storage class)
        if ((out.words & word) != 0 && word < kSpecTag) out.words |= kSpecRepeated;
        out.words |= word;
        if (kw == Kw::class_ || kw == Kw::struct_ || kw == Kw::union_ || kw == Kw::enum_ || kw == Kw::interface_) {
            // (To the end of its body, past "enum E : unsigned char" and the bases.)
            u32 at = t + 1;
            bool colon = false;
            for (; at < x.spec_end && !tok_is(s, at, Tok::LBrace); ++at) colon = colon || tok_is(s, at, Tok::Colon);
            if (at < x.spec_end) {
                t = skip_group(s, at, x.spec_end) - 1;
            } else if (colon) {
                return out;
            }
        }
    }
    return out;
}

// Whether the words that name a type name one, "unsigned long long int" and not "short double" or "int char".
bool type_words_fit(const Specifiers& spec) {
    const u32 w = spec.words;
    if (w & kSpecOther) return true;
    const u32 names[] = {kSpecVoid, kSpecFloating, kSpecDouble, kSpecChar, kSpecOtherChar, kSpecSizedInt, kSpecAuto, kSpecTag};
    u32 named = 0;
    for (u32 i = 0; i < sizeof(names) / sizeof(names[0]); ++i) named += (w & names[i]) != 0;
    if (named > 1 || (w & kSpecRepeated) || spec.longs > 2) return false;
    if ((w & kSpecInt) && named != 0) return false;
    if ((w & kSpecShort) && (named != 0 || spec.longs != 0)) return false;
    if (spec.longs != 0 && named != 0 && !((w & kSpecDouble) && spec.longs == 1)) return false;
    if ((w & kSpecSigned) && (w & kSpecUnsigned)) return false;
    return !(w & (kSpecSigned | kSpecUnsigned)) || named == 0 || (w & (kSpecChar | kSpecSizedInt)) != 0;
}

bool specifiers_fit(Sema* s, u32 decl, const Specifiers& spec) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const u32 w = spec.words;
    if (!type_words_fit(spec)) return false;
    if ((w & kSpecConsteval) && (w & kSpecConstexpr)) return false;
    const bool in_class = d.scope != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class;
    const bool written_in_class = in_class && d.parent != 0 && p->decls.data[d.parent].kind != DeclKind::Namespace;
    if (d.kind == DeclKind::Function) {
        if (w & (kSpecMutable | kSpecThreadLocal | kSpecRegister | kSpecTypedef)) return false;
        if (p->lang_c) return true;
        if (has_specifier(s, decl, Kw::constinit_)) return false;  // (only a variable is initialized)
        if ((w & kSpecVirtual) && (!written_in_class || (w & (kSpecStatic | kSpecFriend)))) return false;
        if ((w & kSpecExplicit) && d.name != kNameDeductionGuide && (!written_in_class || (w & kSpecFriend) || (d.name != kNameConstructor && d.name != kNameConversion))) return false;
        return !((w & kSpecStatic) && (w & (kSpecExtern | kSpecFriend)));
    }
    if (w & (kSpecVirtual | kSpecExplicit | kSpecFriend | kSpecConsteval)) return false;
    if (d.kind == DeclKind::Param) return !(w & (kSpecStatic | kSpecExtern | kSpecThreadLocal | kSpecMutable | kSpecConstexpr | kSpecTypedef));
    if (w & kSpecTypedef) return !(w & (kSpecStatic | kSpecExtern | kSpecThreadLocal | kSpecMutable | kSpecConstexpr | kSpecRegister));
    if ((w & kSpecStatic) && (w & (kSpecExtern | kSpecMutable))) return false;
    // ("extern int y = 0;" in a block declares what another file defines; "thread_local int m;" is no member of each object.)
    const ScopeKind home = d.scope != 0 ? p->scopes.data[d.scope].kind : ScopeKind::Namespace;
    if ((w & kSpecExtern) && d.init != 0 && (home == ScopeKind::Block || home == ScopeKind::Function) && !p->lang_c) return false;
    if (written_in_class && (w & kSpecThreadLocal) && !(w & kSpecStatic) && !p->lang_c) return false;
    if (!in_class) return !(w & kSpecMutable);
    if (d.kind != DeclKind::Field || p->lang_c) return true;
    if (has_specifier(s, decl, Kw::constinit_)) return false;
    if (w & (kSpecExtern | kSpecRegister | kSpecThreadLocal | kSpecConstexpr)) return false;
    // ("auto (*m)(int) -> void;": "auto" stands for nothing where the result is written after the "->".)
    if (w & kSpecAuto) {
        const DeclSyntax* x = syntax_or_null(s, decl);
        bool trailing = false;
        for (u32 tok = d.tok; x != nullptr && !trailing && tok < x->decl_end && !tok_is(s, tok, Tok::Equal) && !tok_is(s, tok, Tok::LBrace); ++tok) trailing = tok_is(s, tok, Tok::Arrow);
        if (!trailing) return false;
    }
    if (!(w & kSpecMutable)) return true;
    // (A mutable member is not const. A reference may be one, as MSVC and clang for Windows have it.)
    const QualType type = decl_is_dependent(s, decl) ? 0 : decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return true;
    return !(qt_quals(canonical(s, type)) & kQualConst);
}

// ---- functions ----

bool number_of_params(Sema* s, u32 fn, Type* type) {
    // (A member of a class template: its type as the template has it, in which what depends on a parameter is not told.)
    const Decl& d = s->p->decls.data[fn];
    const bool templated = (d.flags & kDeclTemplated) || (s->p->scopes.data[d.scope].flags & kScopeTemplated);
    const QualType ft = templated ? expr_decl_type(s, fn, 0) : decl_type(s, fn, 0);
    if (ft == 0 || is_unresolved(s, ft)) return false;
    *type = canonical_type(s, ft);
    return type->kind == TypeKind::Function;
}

// Whether `c`, a child of function `fn`, is one of its parameters. (Those of a lambda in its body are children of it too.)
bool is_param_of(const Sema* s, u32 fn, u32 c) {
    const DeclSyntax* x = syntax_or_null(s, fn);
    return s->p->decls.data[c].kind == DeclKind::Param && x != nullptr && s->p->decls.data[c].tok < x->decl_end;
}

bool has_default_argument(const Sema* s, u32 fn) {
    const Parser* p = s->p;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        if (is_param_of(s, fn, c) && p->decls.data[c].init != 0) return true;
    }
    return false;
}

// "int operator+(A, A, A);": how many operands an operator function takes, where it may be declared, [over.oper].
bool operator_form_fits(Sema* s, u32 fn, const Type& type) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    const bool member = p->scopes.data[d.scope].kind == ScopeKind::Class && !(d.flags & kDeclFriend);
    if (d.name == kNameOperatorCall || d.name == kNameOperatorSubscript) return member || (d.flags & kDeclFriend) != 0;
    if (d.name < kNameOperatorTok) return true;
    const Tok op = static_cast<Tok>(d.name - kNameOperatorTok);
    if (!member && !(d.flags & kDeclFriend) && (op == Tok::Equal || op == Tok::Arrow)) return false;
    if (member && has_specifier(s, fn, Kw::static_)) return false;
    if (type.flags & kTypeVariadic) return false;
    if (has_default_argument(s, fn)) return false;
    for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
        if (is_param_of(s, fn, c) && (p->decls.data[c].flags & kDeclPack)) return true;
    }
    // (A friend may be a member of another class, "friend A& A::operator=(const A&);": its operands are not counted.)
    if (d.flags & kDeclFriend) return true;
    const u32 operands = type.c + (member && !has_explicit_object_param(p, fn) ? 1u : 0u);
    switch (op) {
        case Tok::Exclaim: case Tok::Tilde: case Tok::Arrow: return operands == 1;
        case Tok::PlusPlus: case Tok::MinusMinus: {
            if (operands != 2) return operands == 1;
            const QualType last = s->type_lists.data[type.b + type.c - 1];
            const Type c = canonical_type(s, last);
            return is_unresolved(s, last) || (c.kind == TypeKind::Builtin && c.builtin == Builtin::Int);
        }
        case Tok::Plus: case Tok::Minus: case Tok::Star: case Tok::Amp: return operands == 1 || operands == 2;
        default: return operands == 2;
    }
}

bool allocation_form_fits(Sema* s, u32 fn, const Type& type) {
    const u32 name = s->p->decls.data[fn].name;
    const bool allocates = name == kNameOperatorNew || name == kNameOperatorNewArray;
    if (!allocates && name != kNameOperatorDelete && name != kNameOperatorDeleteArray) return true;
    if (is_unresolved(s, type.a) || type.c == 0) return true;  // (with no parameter: AllocationFunctionNoParameter)
    const Type result = canonical_type(s, type.a);
    const QualType first = s->type_lists.data[type.b];
    const Type given = canonical_type(s, first);
    if (!allocates) {
        if (result.kind != TypeKind::Builtin || result.builtin != Builtin::Void) return false;
        if (is_unresolved(s, first)) return true;
        if (given.kind != TypeKind::Pointer) return false;
        // (It takes a "void*"; only C++20's destroying delete of a class takes a pointer to its class.)
        const Type freed = canonical_type(s, given.a);
        return (freed.kind == TypeKind::Builtin && freed.builtin == Builtin::Void && qt_quals(canonical(s, given.a)) == 0) || is_unresolved(s, given.a) ||
               (s->p->scopes.data[s->p->decls.data[fn].scope].kind != ScopeKind::Namespace && s->p->decls.data[fn].scope != 0 && is_destroying_delete(s, type));
    }
    const Type pointee = result.kind == TypeKind::Pointer ? canonical_type(s, result.a) : Type{};
    return pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void && (is_unresolved(s, first) || (given.kind == TypeKind::Builtin && given.builtin == Builtin::ULongLong));
}

// Whether function `fn` may be written "= default": a constructor, a destructor, an assignment or a comparison.
bool may_be_defaulted(u32 name) {
    if (name == kNameConstructor || name == kNameDestructor) return true;
    if (name < kNameOperatorTok) return false;
    switch (static_cast<Tok>(name - kNameOperatorTok)) {
        case Tok::Equal: case Tok::EqualEqual: case Tok::ExclaimEqual: case Tok::Less: case Tok::Greater: case Tok::LessEqual: case Tok::GreaterEqual: case Tok::Spaceship: return true;
        default: return false;
    }
}

// The class member function `fn` belongs to, also where it is defined outside of it.
u32 class_around(const Parser* p, u32 fn) { return p->scopes.data[p->decls.data[fn].scope].owner; }

// "S(volatile S&) = default;", "S(const S&&) = default;" and their assignments: what no copy or move is written from.
static bool defaulted_source_is_wrong(Sema* s, const Type& ref) {
    if (!s->p->before_cxx20) return false;  // (since then it is deleted)
    const u32 quals = qt_quals(canonical(s, ref.a));
    return (quals & kQualVolatile) != 0 || (ref.kind == TypeKind::RValueRef && (quals & kQualConst) != 0);
}

// A constructor that may be written "= default": one of no parameters, or that copies or moves an object of its class. (Of its name: of a specialization, which is not told apart.)
bool constructor_may_be_defaulted(Sema* s, u32 fn, const Type& type) {
    if (type.c != 1) return type.c == 0;
    const QualType given = s->type_lists.data[type.b];
    if (is_unresolved(s, given)) return true;
    const Type ref = canonical_type(s, given);
    if (ref.kind != TypeKind::LValueRef && ref.kind != TypeKind::RValueRef) return false;
    const Type cls = canonical_type(s, ref.a);
    if (!is_unresolved(s, ref.a) && defaulted_source_is_wrong(s, ref)) return false;
    return is_unresolved(s, ref.a) || (cls.kind == TypeKind::Record && s->p->decls.data[cls.a].name == s->p->decls.data[class_around(s->p, fn)].name);
}

// "S(S);": a constructor that would need a copy to make one. (With more parameters, each with a default, the same.)
bool copies_by_value(Sema* s, u32 fn, const Type& type) {
    const Parser* p = s->p;
    if (type.c == 0 || (p->decls.data[fn].flags & kDeclFriend)) return false;
    const QualType given = s->type_lists.data[type.b];
    if (is_unresolved(s, given)) return false;
    const Type cls = canonical_type(s, given);
    if (cls.kind != TypeKind::Record || tag_key(s, cls.a) != tag_key(s, class_around(p, fn)) || (p->decls.data[class_around(p, fn)].flags & kDeclSpecialization)) return false;
    u32 at = 0;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        if (is_param_of(s, fn, c) && at++ != 0 && p->decls.data[c].init == 0) return false;
    }
    return true;
}

// The same of a class template's constructor, whose types are known in no instance yet: "S(S);" and "S(S<T>);", by the tokens.
bool copies_by_value_in_template(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.kind != DeclKind::Function || d.name != kNameConstructor || (d.flags & (kDeclFriend | kDeclTemplated)) || !tok_is(s, d.tok + 1, Tok::LParen)) return false;
    const u32 cls = class_around(p, fn);
    const u32 own = p->decls.data[cls].name;
    if (own == 0 || own >= kNameSpecial) return false;
    u32 t = d.tok + 2;
    while (kw_at(s, t) == Kw::const_ || kw_at(s, t) == Kw::volatile_) ++t;
    if (tok_at(s, t).kind != Tok::Identifier || tok_at(s, t).ident != own) return false;
    ++t;
    if (tok_is(s, t, Tok::Less)) {
        // (Its parameters in their order, "<T, N, R...>": any other argument may name another class.)
        // (Of a specialization: its own arguments, word for word.)
        const bool special = (p->decls.data[cls].flags & kDeclSpecialization) != 0;
        const u32 head = p->decls.data[cls].tok + 1;
        const u32 after = special && tok_is(s, head, Tok::Less) ? skip_template_args(s, head) : 0;
        if (special && after <= head) return false;
        for (u32 i = 0; special && head + i < after; ++i) {
            const PpToken& a = tok_at(s, head + i);
            const PpToken& b = tok_at(s, t + i);
            if (a.kind != b.kind || (a.kind != Tok::Identifier && a.kind < Tok::LSquare) || (a.kind == Tok::Identifier && a.ident != b.ident))
                return false;
        }
        if (special) t += after - head;
        const u32 tmpl = p->decls.data[cls].parent;
        if (!special && (tmpl == 0 || p->decls.data[tmpl].kind != DeclKind::ClassTemplate)) return false;
        u32 params[64];  // plain-data-ok: filled by template_params
        const u32 count = special ? 0 : template_params(s, tmpl, params, 64);
        if (!special && (count == 0 || count > 64)) return false;
        for (u32 i = 0; i < count; ++i) {
            if (!tok_is(s, t, i == 0 ? Tok::Less : Tok::Comma) || tok_at(s, t + 1).kind != Tok::Identifier || tok_at(s, t + 1).ident != p->decls.data[params[i]].name) return false;
            t += 2;
            if (tok_is(s, t, Tok::Ellipsis)) ++t;
        }
        if (!special && !tok_is(s, t, Tok::Greater)) return false;
        if (!special) ++t;
    }
    while (kw_at(s, t) == Kw::const_ || kw_at(s, t) == Kw::volatile_) ++t;
    if (tok_at(s, t).kind == Tok::Identifier) ++t;
    if (!tok_is(s, t, Tok::RParen) && !tok_is(s, t, Tok::Comma) && !tok_is(s, t, Tok::Equal)) return false;
    u32 at = 0;
    for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
        if (is_param_of(s, fn, c) && at++ != 0 && p->decls.data[c].init == 0) return false;
    }
    return at != 0;
}

void check_function_form(Sema* s, u32 fn, const DeclSyntax& x, const Specifiers& spec) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[fn];
    const bool member = d.scope != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class && !(d.flags & kDeclFriend);
    Type type = {};
    if (!number_of_params(s, fn, &type)) return;
    const u32 object_flags = kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue;
    const u32 type_words = spec.words & (kSpecVoid | kSpecInt | kSpecFloating | kSpecDouble | kSpecChar | kSpecOtherChar | kSpecSizedInt | kSpecShort | kSpecSigned | kSpecUnsigned | kSpecAuto | kSpecTag);
    if (d.name == kNameConstructor || d.name == kNameDestructor || d.name == kNameConversion) {
        const bool wrong = type_words != 0 || spec.longs != 0 || (spec.words & kSpecStatic) || (d.name != kNameConversion && (type.flags & object_flags)) || (d.name != kNameConstructor && type.c != 0 && !has_explicit_object_param(p, fn)) ||
                           (d.name == kNameConstructor && (copies_by_value(s, fn, type) || ((x.extra & kSyntaxDefaulted) && !constructor_may_be_defaulted(s, fn, type))));
        if (wrong) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecialFunctionForm);
        return;
    }
    if (member && d.name == p->decls.data[p->scopes.data[d.scope].owner].name && d.name < kNameSpecial) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecialFunctionForm);  // ("int S();" in S)
        return;
    }
    if (!operator_form_fits(s, fn, type) || !allocation_form_fits(s, fn, type) || ((x.extra & kSyntaxDefaulted) && !may_be_defaulted(d.name))) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecialFunctionForm);
        return;
    }
    if ((x.extra & kSyntaxDefaulted) && d.name == kNameOperatorTok + static_cast<u32>(Tok::Equal) && type.c == 1 && !is_unresolved(s, s->type_lists.data[type.b])) {
        const Type ref = canonical_type(s, s->type_lists.data[type.b]);
        if ((ref.kind == TypeKind::LValueRef || ref.kind == TypeKind::RValueRef) && !is_unresolved(s, ref.a) && defaulted_source_is_wrong(s, ref)) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecialFunctionForm);
            return;
        }
    }
    // ("bool operator==(const A&) const && = default;": a comparison that is written for us takes no "&&".)
    if ((x.extra & kSyntaxDefaulted) && (type.flags & kTypeRefRValue) && d.name != kNameOperatorTok + static_cast<u32>(Tok::Equal)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecialFunctionForm);
        return;
    }
    // (A friend may be another class's member, "friend void A::f() const;".)
    // (A friend named with no "A::" declares a function that is no member.)
    const bool another_class = (d.flags & kDeclFriend) && d.tok > 0 && tok_is(s, d.tok - 1, Tok::ColonColon);
    if ((type.flags & object_flags) && !another_class && (!member || (x.extra & kSyntaxStatic))) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionQualifiers);
}

// Whether class `derived` has `base` as a base; so where that cannot be told.
static bool derives_from(Sema* s, const Type& derived, const Type& base) {
    bool is = false;
    Why why = Why::None;
    return !is_base_of(s, Entity{base.a, base.d}, Entity{derived.a, derived.d}, &is, &why, 0) || is;
}

// Whether the bases of class definition `cls` certainly have no virtual function that `fn` overrides.
static bool overrides_nothing(Sema* s, u32 cls, u32 inst, Entity fn) {
    Temp temp = temp_begin(&s->scratch);
    Array<Entity> overridden = {};
    overridden.init(&s->scratch);
    bool unknown = false;
    find_overridden(s, cls, inst, fn, &overridden, &unknown, 0);
    const bool none = overridden.count == 0 && !unknown;
    temp_end(temp);
    return none;
}

// The name of a function called `name` that a base of class `cls` has, for the reader to compare with; 0 if none.
static u32 base_function_named(Sema* s, u32 cls, u32 inst, u32 name) {
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    if (!class_bases(s, cls, inst, &bases, &count, &why)) return 0;
    for (u32 i = 0; i < count; ++i) {
        u32 member = 0;
        u32 member_inst = 0;
        if (lookup_in_class(s, bases[i].decl, bases[i].inst, name, &member, &member_inst, &why, 0) == Found::Yes && member != 0 && s->p->decls.data[member].kind == DeclKind::Function) return s->p->decls.data[member].tok;
    }
    return 0;
}

// "override" or "final" on function `fn` of class `cls`, which overrides nothing.
static void report_overrides_nothing(Sema* s, u32 fn, u32 cls, u32 inst) {
    const Decl& d = s->p->decls.data[fn];
    sema_report_more(s, d.tok, DiagSeverity::Error, DiagCode::OverridesNothing, base_function_named(s, cls, inst, d.name), Str{});
}

// In a class template too: a class with no base clause has nothing to override, so "override" there is wrong, and so are
// "final" on a function that does not say "virtual". (Outside templates check_virtual_function says it.)
// With one, it is judged here where the bases are told, and of each instance where they are not (check_instance_override).
static void check_override_without_base(Sema* s, u32 fn, const DeclSyntax& x) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.parent == 0 || p->decls.data[d.parent].kind != DeclKind::Class || (d.flags & kDeclFriend)) return;
    if (!(x.extra & kSyntaxOverride) && !((x.extra & kSyntaxFinal) && !(x.extra & kSyntaxVirtual))) return;
    if (!((d.flags & kDeclTemplated) || (p->scopes.data[d.scope].flags & kScopeTemplated))) return;
    // ("struct S {" and "struct S final {": no base clause.)
    u32 tok = p->decls.data[d.parent].tok + 1;
    if (tok_is(s, tok, Tok::Identifier) && tok_is(s, tok + 1, Tok::LBrace)) ++tok;  // ("final")
    if (tok_is(s, tok, Tok::LBrace)) return report_overrides_nothing(s, fn, d.parent, 0);
    // (A static member function overrides nothing, whatever the bases are.)
    if (x.extra & kSyntaxStatic) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NotVirtual);
    if (d.flags & kDeclTemplated) return;
    // (Of a type that depends on the parameters nothing is said here, as clang does, even where no base has the name: Chaos's
    // TImplicitTriangle, which nothing instantiates.)
    const QualType written = decl_type_written(s, fn);
    if (written != 0 && !is_unresolved(s, written) && depends_on_nothing(s, written, 0) && overrides_nothing(s, d.parent, 0, Entity{fn, 0})) report_overrides_nothing(s, fn, d.parent, 0);
    else s->virtual_asked.push(fn);
}

// Whether a member function of class `cls` is marked "override".
// Whether class `fn` is a member of may convert a pointer to class `def` to one to a base that others may not: a friend of `def`, as far
// as one is written there at all, a class written inside it or one derived from it.
static bool may_reach_bases(Sema* s, u32 fn, u32 def) {
    const Parser* p = s->p;
    const u32 own = p->scopes.data[p->decls.data[fn].scope].owner;
    for (u32 in = own, steps = 0; in != 0 && steps < 64; in = p->decls.data[in].parent, ++steps) {
        if (in == def) return true;
    }
    Type mine = {};
    Type theirs = {};
    mine.a = own;
    theirs.a = def;
    if (own == 0 || derives_from(s, mine, theirs)) return true;
    u32 open = p->decls.data[def].tok;
    while (open < p->toks.count && !tok_is(s, open, Tok::LBrace) && !tok_is(s, open, Tok::Semi)) ++open;
    const u32 end = tok_is(s, open, Tok::LBrace) ? skip_group(s, open, p->toks.count) : open;
    for (u32 tok = open; tok < end; ++tok) {
        if (kw_at(s, tok) == Kw::friend_) return true;
    }
    return false;
}

// "static const void n = 1;" or "void x;" in a class template: no instance has an object of type void.
static void check_templated_void_object(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (d.parent != p->scopes.data[d.scope].owner || !(p->scopes.data[d.scope].flags & kScopeTemplated) || (d.flags & kDeclSpecialization)) return;
    const QualType type = decl_type_written(s, decl);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Builtin && c.builtin == Builtin::Void) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VoidObject);
}

// Of a class template's member function whose return type, and that of a function it overrides, depend on nothing: the two
// are the same, or pointers or references to classes, whichever arguments the template is given.
static void check_templated_override_return(Sema* s, u32 fn, const DeclSyntax& x) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[fn];
    if (d.parent == 0 || p->decls.data[d.parent].kind != DeclKind::Class || d.name == kNameConstructor || d.name == kNameDestructor || (x.extra & kSyntaxStatic)) return;
    if ((d.flags & (kDeclFriend | kDeclTemplated | kDeclSpecialization)) || !(p->scopes.data[d.scope].flags & kScopeTemplated)) return;
    const QualType mine = decl_type_written(s, fn);
    if (mine == 0 || is_unresolved(s, mine) || !depends_on_nothing(s, mine, 0)) return;
    Temp temp = temp_begin(&s->scratch);
    Array<Entity> overridden = {};
    overridden.init(&s->scratch);
    bool unknown = false;
    find_overridden_of_templated(s, Entity{fn, 0}, &overridden, &unknown);
    bool wrong = false;
    for (u32 i = 0; i < overridden.count && !unknown && !wrong; ++i) {
        if (overridden.data[i].inst != 0) continue;
        const QualType theirs = decl_type_written(s, overridden.data[i].decl);
        if (theirs == 0 || is_unresolved(s, theirs) || !depends_on_nothing(s, theirs, 0)) continue;
        const QualType a = canonical(s, canonical_type(s, mine).a);
        const QualType b = canonical(s, canonical_type(s, theirs).a);
        const Type ra = canonical_type(s, a);
        const Type rb = canonical_type(s, b);
        const bool classes = ra.kind == rb.kind && (ra.kind == TypeKind::Pointer || ra.kind == TypeKind::LValueRef || ra.kind == TypeKind::RValueRef) && canonical_type(s, ra.a).kind == TypeKind::Record &&
                             canonical_type(s, rb.a).kind == TypeKind::Record;
        wrong = a != b && !classes;
    }
    temp_end(temp);
    if (wrong) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::OverridesOtherReturn);
}

static bool another_says_override(Sema* s, u32 cls) {
    const Parser* p = s->p;
    for (u32 child = p->decls.data[cls].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Function) continue;
        const DeclSyntax* x = syntax_or_null(s, child);
        if (x != nullptr && (x->extra & kSyntaxOverride)) return true;
    }
    return false;
}

// "= 0", "override" and "final" are for a virtual function, one that says so or that overrides one.
void check_virtual_function(Sema* s, u32 fn, const DeclSyntax& x) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[fn];
    const u32 asks = x.extra & (kSyntaxPure | kSyntaxOverride | kSyntaxFinal);
    const bool member = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::Class && !(d.flags & kDeclFriend);
    if (!member) {
        if (asks != 0) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NotVirtual);
        return;
    }
    if (d.name == kNameConstructor) return;
    if (x.extra & kSyntaxRepeated) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecifierRepeated);
    Temp temp = temp_begin(&s->scratch);
    Array<Entity> overridden = {};
    overridden.init(&s->scratch);
    bool unknown = false;
    find_overridden(s, d.parent, 0, Entity{fn, 0}, &overridden, &unknown, 0);
    DiagCode code = DiagCode::None;
    // ("static void f();" where a base's "f" is virtual: what overrides it is no static member.)
    if (x.extra & kSyntaxStatic) {
        const bool hides = overridden.count != 0 && !unknown;
        temp_end(temp);
        if (hides) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::StaticOverride);
        else if (x.extra & (kSyntaxOverride | kSyntaxFinal)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NotVirtual);
        return;
    }
    if (overridden.count == 0 && !unknown && ((x.extra & kSyntaxOverride) || (asks != 0 && !(x.extra & kSyntaxVirtual)))) code = DiagCode::NotVirtual;
    for (u32 i = 0; i < overridden.count && code == DiagCode::None; ++i) {
        const Entity base = overridden.data[i];
        const DeclSyntax* bx = syntax_or_null(s, base.decl);
        if (bx != nullptr && (bx->extra & kSyntaxFinal)) code = DiagCode::OverridesFinal;
        // ("void f() = delete;" over a function that is not deleted, or the other way round.)
        if (bx != nullptr && code == DiagCode::None && !((x.extra | bx->extra) & kSyntaxDefaulted) && ((x.extra ^ bx->extra) & kSyntaxDeleted)) code = DiagCode::DeletedOverride;
        // (A deleted destructor over one that is "= default".)
        if (bx != nullptr && code == DiagCode::None && d.name == kNameDestructor && (x.extra & kSyntaxDeleted) && !(bx->extra & kSyntaxDeleted)) code = DiagCode::DeletedOverride;
        const QualType mine = decl_type(s, fn, 0);
        const QualType theirs = decl_type(s, base.decl, base.inst);
        if (d.name == kNameDestructor || mine == 0 || theirs == 0 || is_unresolved(s, mine) || is_unresolved(s, theirs)) continue;
        const QualType a = canonical(s, canonical_type(s, mine).a);
        const QualType b = canonical(s, canonical_type(s, theirs).a);
        if (a == b) continue;
        // (Pointers or references to classes may differ, the overrider's class derived from the other: not looked into.)
        const Type ra = canonical_type(s, a);
        const Type rb = canonical_type(s, b);
        const bool classes = ra.kind == rb.kind && (ra.kind == TypeKind::Pointer || ra.kind == TypeKind::LValueRef || ra.kind == TypeKind::RValueRef) && canonical_type(s, ra.a).kind == TypeKind::Record &&
                             canonical_type(s, rb.a).kind == TypeKind::Record;
        if (!classes) code = DiagCode::OverridesOtherReturn;
        if (classes) {
            // (The overrider's class is the other or derived from it: "AActor* f()" is not overridden by "UObject* f()".)
            const Type mc = canonical_type(s, ra.a);
            const Type tc = canonical_type(s, rb.a);
            // (The overrider's class may be no more "const" or "volatile" than the other.)
            if (qt_quals(canonical(s, ra.a)) & ~qt_quals(canonical(s, rb.a))) code = DiagCode::OverridesOtherReturn;
            // (A class that is another than the overridden's has to be complete to be known to derive from it.)
            else if (mc.a != tc.a && mc.d == 0 && tc.d == 0 && !decl_is_dependent(s, mc.a) && !decl_is_dependent(s, tc.a) && !(p->decls.data[mc.a].flags & (kDeclDefinition | kDeclTemplated | kDeclSpecialization)) && tag_definition(s, mc.a) == 0)
                code = DiagCode::OverridesOtherReturn;
            else if ((mc.a != tc.a || mc.d != tc.d) && mc.d == 0 && tc.d == 0 && !decl_is_dependent(s, mc.a) && !decl_is_dependent(s, tc.a) &&
                (p->decls.data[mc.a].flags & kDeclDefinition) && !derives_from(s, mc, tc)) code = DiagCode::OverridesOtherReturn;
            // (And the other is one base of it, which all may convert to, [class.virtual]/8.)
            if (code == DiagCode::None && (mc.a != tc.a || mc.d != tc.d) && mc.d == 0 && tc.d == 0 && !decl_is_dependent(s, mc.a) && !decl_is_dependent(s, tc.a) && (p->decls.data[mc.a].flags & kDeclDefinition) &&
                (base_is_repeated(s, Entity{mc.a, 0}, Entity{tc.a, 0}) || (base_conversion_barred(s, Entity{mc.a, 0}, Entity{tc.a, 0}) && !may_reach_bases(s, fn, mc.a)))) code = DiagCode::OverridesOtherReturn;
        }
    }
    const bool overrides = overridden.count != 0 && !unknown;
    temp_end(temp);
    if (code == DiagCode::NotVirtual && (x.extra & (kSyntaxOverride | kSyntaxFinal))) return report_overrides_nothing(s, fn, d.parent, 0);
    if (code != DiagCode::None) return sema_report(s, d.tok, DiagSeverity::Error, code);
    if (!overrides || (x.extra & (kSyntaxOverride | kSyntaxFinal))) return;
    // (One warning where another function of the class says "override" and it is asked for, else the other. A destructor
    // is under warnings of its own.)
    const bool destructor = d.name == kNameDestructor;
    const bool inconsistent = destructor ? (s->options.warnings.words[2] & kThirdInconsistentDtorOverride) != 0 : (s->options.warnings.words[1] & kMoreMissingOverride) != 0;
    if (inconsistent && another_says_override(s, d.parent)) {
        sema_report(s, d.tok, DiagSeverity::Warning, destructor ? DiagCode::InconsistentDestructorOverride : DiagCode::MissingOverride);
    } else if (s->options.warnings.words[2] & (destructor ? kThirdSuggestDtorOverride : kThirdSuggestOverride)) {
        sema_report(s, d.tok, DiagSeverity::Warning, destructor ? DiagCode::SuggestDestructorOverride : DiagCode::SuggestOverride);
    }
}

// ---- members ----

}  // namespace

// Whether function `fn` is one of several versions for different processors, "__attribute__((target("avx2"))) int f();", which are
// declared alike.
bool is_version_for_target(const Sema* s, u32 fn) {
    const DeclSyntax* x = syntax_or_null(s, fn);
    if (x == nullptr) return false;
    for (u32 t = x->spec_first; t < x->decl_end; ++t) {
        const PpToken& at = tok_at(s, t);
        if (at.kind != Tok::Identifier || !tok_is(s, t + 1, Tok::LParen)) continue;
        const Str name = ident_text(s, at.ident);
        if (str_eq(name, str_lit("target")) || str_eq(name, str_lit("__target__")) || str_eq(name, str_lit("target_version")) || str_eq(name, str_lit("target_clones")) || str_eq(name, str_lit("cpu_specific")) ||
            str_eq(name, str_lit("cpu_dispatch"))) return true;
    }
    return false;
}

namespace {

u32 params_written(const Sema* s, u32 fn) {
    const Decl* decls = s->p->decls.data;
    const DeclSyntax* x = syntax_or_null(s, fn);
    const u32 end = x != nullptr ? x->decl_end : 0;
    u32 count = 0;
    for (u32 c = decls[fn].first_child; c != 0; c = decls[c].next) count += decls[c].kind == DeclKind::Param && decls[c].tok < end;
    return count;
}

// "int h(int); int h(this S&, int);" [over.load]: one with an explicit object parameter clashes with one without where the
// rest is the same and that parameter is what the other's object is, "S&" or "S" beside "h(int)". Two with one clash where all is.
static bool explicit_object_clash(Sema* s, u32 a, u32 b) {
    const bool of_a = has_explicit_object_param(s->p, a);
    const bool of_b = has_explicit_object_param(s->p, b);
    if (of_b && !of_a) return explicit_object_clash(s, b, a);
    // (One with an explicit object parameter counts as static.)
    if ((!of_b && is_static_member(s, b)) || has_trailing_requires(s, a) || has_trailing_requires(s, b)) return false;
    Type ta = {};
    Type tb = {};
    const u32 beside = of_b ? 0u : 1u;
    if (!number_of_params(s, a, &ta) || !number_of_params(s, b, &tb) || ta.c != tb.c + beside || ((ta.flags ^ tb.flags) & kTypeVariadic)) return false;
    for (u32 i = of_b ? 0u : 1u; i < ta.c; ++i) {
        const QualType pa = s->type_lists.data[ta.b + i];
        const QualType pb = s->type_lists.data[tb.b + i - beside];
        if (is_unresolved(s, pa) || is_unresolved(s, pb) || (i != 0 ? (canonical(s, pa) & ~kQualMask) != (canonical(s, pb) & ~kQualMask) : canonical(s, pa) != canonical(s, pb))) return false;
    }
    if (of_b) return true;
    const QualType self = s->type_lists.data[ta.b];
    if (is_unresolved(s, self)) return false;
    const Type given = canonical_type(s, self);
    const bool by_reference = given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef;
    const QualType object = by_reference ? canonical(s, given.a) : canonical(s, self);
    const Type of = canonical_type(s, object);
    if (of.kind != TypeKind::Record || of.a != s->p->scopes.data[s->p->decls.data[a].scope].owner) return false;
    const u32 cv = (qt_quals(object) & kQualConst ? static_cast<u32>(kTypeConst) : 0u) | (qt_quals(object) & kQualVolatile ? static_cast<u32>(kTypeVolatile) : 0u);
    if (cv != static_cast<u32>(tb.flags & (kTypeConst | kTypeVolatile))) return false;
    if (tb.flags & kTypeRefLValue) return given.kind == TypeKind::LValueRef;
    if (tb.flags & kTypeRefRValue) return given.kind == TypeKind::RValueRef;
    return true;
}

// Whether functions `a` and `b` of one class cannot both be declared there, [over.load]: the same parameters, and
// the same qualifiers of the object, or one of them static, or only one with a "&" or "&&".
bool functions_clash(Sema* s, u32 a, u32 b) {
    if (has_explicit_object_param(s->p, a) || has_explicit_object_param(s->p, b)) return explicit_object_clash(s, a, b);
    // (By how many parameters are written, before any type is read. "(void)" has one that is none.)
    const u32 of_a = params_written(s, a);
    const u32 of_b = params_written(s, b);
    if (of_a != of_b && (of_a > 1 || of_b > 1)) return false;
    Type ta = {};
    Type tb = {};
    if (!number_of_params(s, a, &ta) || !number_of_params(s, b, &tb) || ta.c != tb.c || ((ta.flags ^ tb.flags) & kTypeVariadic)) return false;
    for (u32 i = 0; i < ta.c; ++i) {
        const QualType pa = s->type_lists.data[ta.b + i];
        const QualType pb = s->type_lists.data[tb.b + i];
        if ((canonical(s, pa) & ~kQualMask) != (canonical(s, pb) & ~kQualMask) || is_unresolved(s, pa) || is_unresolved(s, pb)) return false;
    }
    if (has_trailing_requires(s, a) || has_trailing_requires(s, b)) return false;
    if (s->p->decls.data[a].name == kNameConversion) {
        // (What each converts to is no part of its type as it is declared.)
        const QualType to_a = conversion_target(s, a, 0);
        const QualType to_b = conversion_target(s, b, 0);
        if (to_a == 0 || to_b == 0 || is_unresolved(s, to_a) || is_unresolved(s, to_b) || canonical(s, to_a) != canonical(s, to_b)) return false;
    }
    if (is_version_for_target(s, a) || is_version_for_target(s, b)) return false;
    if (is_static_member(s, a) || is_static_member(s, b)) return true;
    const u32 refs = kTypeRefLValue | kTypeRefRValue;
    const bool same_quals = ((ta.flags ^ tb.flags) & (kTypeConst | kTypeVolatile)) == 0;
    // ("void i(); void i() const &;": with a ref-qualifier on one of them only they clash, before C++23 whatever "const" says.)
    if (!(ta.flags & refs) != !(tb.flags & refs)) return same_quals || !s->p->cxx23;
    if (!same_quals) return false;
    return (ta.flags & refs) == (tb.flags & refs);
}

bool is_data_or_type(DeclKind kind) { return kind == DeclKind::Field || kind == DeclKind::Var || kind == DeclKind::Typedef || kind == DeclKind::Enumerator; }

// A member declared again in the class it is written in, "int a; char a;", "void f(); int f();".
void check_member_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.name == 0 || d.name == kNameDeductionGuide || d.name == kNameLiteralOperator || (d.flags & (kDeclFriend | kDeclHidden | kDeclSpecialization | kDeclLambda))) return;
    if (d.kind != DeclKind::Field && d.kind != DeclKind::Var && d.kind != DeclKind::Function) return;
    u32 scope = d.scope;
    u32 owner = p->scopes.data[scope].owner;
    if (d.parent != owner) return;
    for (bool first = true; scope != 0 && p->scopes.data[scope].kind == ScopeKind::Class; first = false) {
        const u32* latest = first ? nullptr : p->names.find((u64{scope} << 32) | d.name);
        for (u32 x = first ? d.prev_named : latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
            const Decl& other = p->decls.data[x];
            if (other.scope != scope || other.parent != owner || (other.flags & (kDeclFriend | kDeclHidden | kDeclSpecialization | kDeclLambda))) continue;
            const bool both_functions = d.kind == DeclKind::Function && other.kind == DeclKind::Function;
            // ("operator auto" and "operator int" that both give an int are two functions: what is deduced is no part of the name.)
            if (both_functions && d.name == kNameConversion && kw_at(s, d.tok + 1) != kw_at(s, other.tok + 1) &&
                (kw_at(s, d.tok + 1) == Kw::auto_ || kw_at(s, d.tok + 1) == Kw::decltype_ || kw_at(s, other.tok + 1) == Kw::auto_ || kw_at(s, other.tok + 1) == Kw::decltype_)) continue;
            const bool clash = both_functions ? functions_clash(s, decl, x)
                                              : (is_data_or_type(d.kind) && (is_data_or_type(other.kind) || other.kind == DeclKind::Function || other.kind == DeclKind::FunctionTemplate)) ||
                                                    (d.kind == DeclKind::Function && is_data_or_type(other.kind));
            if (!clash || (d.kind == DeclKind::Field && other.kind == DeclKind::Field && is_placeholder_name(s, d.name))) continue;
            // (At the second of the two: for a member of an unnamed union, the class's own may come after it.)
            sema_report_more(s, x > decl ? other.tok : d.tok, DiagSeverity::Error, DiagCode::MemberRedeclared, x > decl ? d.tok : other.tok, Str{});
            return;
        }
        // (A member of an unnamed union or struct is one of the class around it too.)
        if (owner == 0 || p->decls.data[owner].name != 0 || !(p->decls.data[owner].reserved & kClassAnonymousMember)) return;
        scope = p->decls.data[owner].scope;
        owner = p->scopes.data[scope].owner;
    }
}

// The same of a member function template, "template <class T> A(T); template <class U> A(U);". Only those written alike are told.
static bool has_body(const Parser* p, const Decl& d) { return d.init != 0 && p->nodes.data[d.init].kind == NodeKind::Body; }

// "template <class T> template <class U> void A<T>::g(U) {}" where g, the one member of its name, is defined in the class.
void check_member_template_defined_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (d.name >= kNameSpecial || !has_body(p, p->decls.data[d.target])) return;
    u32 members = 0;
    u32 in_class = 0;
    const u32* named = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (o.scope != d.scope || o.parent != p->scopes.data[d.scope].owner) continue;
        ++members;
        if (o.kind == DeclKind::FunctionTemplate && o.target != 0 && has_body(p, p->decls.data[o.target]) && !(o.flags & (kDeclFriend | kDeclHidden))) in_class = x;
    }
    if (members != 1 || in_class == 0 || params_written(s, d.target) != params_written(s, p->decls.data[in_class].target)) return;
    if (!(p->decls.data[p->scopes.data[d.scope].owner].flags & (kDeclTemplated | kDeclSpecialization)) || defines_primary_member(s, d.target)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionRedefined);
}

void check_member_template_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (d.name == 0 || d.name == kNameDeductionGuide || d.target == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class) return;
    const auto passed_over = [&](const Decl& of) { return (of.flags | p->decls.data[of.target].flags) & (kDeclFriend | kDeclHidden | kDeclSpecialization | kDeclLambda); };
    if (passed_over(d)) return;
    if (p->scopes.data[d.scope].owner != d.parent) return check_member_template_defined_again(s, decl);
    const u32 count = params_written(s, d.target);
    for (u32 x = d.prev_named, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& other = p->decls.data[x];
        if (other.kind != DeclKind::FunctionTemplate || other.scope != d.scope || other.parent != d.parent || other.target == 0 || passed_over(other)) continue;
        if (params_written(s, other.target) != count || is_static_member(s, other.target) != is_static_member(s, d.target)) continue;
        if (!function_template_written_again(s, decl, x)) continue;
        sema_report_more(s, d.tok, DiagSeverity::Error, DiagCode::MemberRedeclared, other.tok, Str{});
        return;
    }
}

void check_bit_field(Sema* s, u32 decl, const DeclSyntax& x) {
    const Decl d = s->p->decls.data[decl];
    if (decl_is_dependent(s, decl) || (s->p->scopes.data[d.scope].flags & kScopeTemplated)) return;
    const QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type c = canonical_type(s, type);
    Value width = {};
    Why why = Why::None;
    bool wrong = !(c.kind == TypeKind::Enum || (c.kind == TypeKind::Builtin && builtin_is_integer(c.builtin)));
    // ("unsigned c : f;" of a function f.)
    wrong = wrong || (!s->p->lang_c && names_a_function(s, x.extra));
    // ("int b : 2.5;")
    wrong = wrong || (s->p->nodes.data[x.extra].kind == NodeKind::Number && not_a_whole_number_literal(s, s->p->nodes.data[x.extra].tok));
    if (!wrong && eval_number_node(s, x.extra, Env{0, decl}, &width, &why)) {
        u64 size = 0;
        u32 align = 0;
        wrong = (!width.is_unsigned && value_signed(width) < 0) || (width.bits == 0 && d.name != 0) || (!s->p->lang_c && sema_size_align(s, type, &size, &align, &why) && width.bits > size * 8);
    }
    if (wrong) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::BitFieldForm);
}

// "static int x = 1;" in a class: only a const number or enumeration is given its value there, or an inline variable.
void check_static_member_value(Sema* s, u32 decl, const Specifiers& spec) {
    const Decl d = s->p->decls.data[decl];
    if (spec.words & kSpecConstexpr) {
        if (d.init != 0) return;
        // (An object of a class may be made with no initializer, "static constexpr Origin zero;".)
        QualType made = decl_type(s, decl, 0);
        while (made != 0 && !is_unresolved(s, made) && canonical_type(s, made).kind == TypeKind::Array) made = canonical_type(s, made).a;
        if (made != 0 && !is_unresolved(s, made) && canonical_type(s, made).kind != TypeKind::Record) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::StaticMemberValue);
        return;
    }
    if (d.init == 0 || has_specifier(s, decl, Kw::inline_)) return;
    const QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type c = canonical_type(s, type);
    const bool number = c.kind == TypeKind::Enum || (c.kind == TypeKind::Builtin && c.builtin != Builtin::Void && c.builtin != Builtin::NullPtr);
    if (!number || !(qt_quals(canonical(s, type)) & kQualConst)) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::StaticMemberValue);
    // (A floating-point one is an error too, unless turned off: C++11 wants "constexpr". Not in a system header, as clang has it.)
    if (c.kind == TypeKind::Builtin && (c.builtin == Builtin::Float || c.builtin == Builtin::Double || c.builtin == Builtin::LongDouble) && !s->p->before_cxx20 && !(s->options.warnings.words[2] & kThirdStaticFloatInitOff) &&
        !pp_in_system_header(s->p->pp, s->p->toks.data[d.tok].loc) && !(parse_warnings_off_at(s->p, d.tok).words[2] & kThirdStaticFloatInitOff))
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::StaticMemberValue);
}

// ---- types ----

bool is_void(const Type& c) { return c.kind == TypeKind::Builtin && c.builtin == Builtin::Void; }
bool is_reference(const Type& c) { return c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef; }

// "int f(void, int);": void says that there are no parameters only as the one parameter, with no name and no qualifiers.
bool void_parameter_is_wrong(Sema* s, u32 fn, const Type& ft) {
    const Parser* p = s->p;
    const bool variadic = (ft.flags & kTypeVariadic) != 0;
    // (Its parameters' types are at hand in its own: where none is void, there is nothing to read.)
    u32 written = 0;
    bool any = false;
    for (u32 c = p->decls.data[fn].first_child; c != 0 && !any; c = p->decls.data[c].next) {
        if (!is_param_of(s, fn, c)) continue;
        const QualType of = written < ft.c ? s->type_lists.data[ft.b + written] : 0;
        any = of == 0 || is_unresolved(s, of) || is_void(canonical_type(s, of));
        ++written;
    }
    if (!any && written == ft.c) return false;
    u32 params = 0;
    bool wrong = false;
    bool found = false;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        if (!is_param_of(s, fn, c)) continue;
        ++params;
        const QualType type = decl_type(s, c, 0);
        if (type == 0 || is_unresolved(s, type) || !is_void(canonical_type(s, type))) continue;
        found = true;
        // ("this void" says nothing is taken: an explicit object parameter cannot be that.)
        wrong = wrong || qt_quals(canonical(s, type)) != 0 || p->decls.data[c].name != 0 || (p->decls.data[c].reserved & kParamExplicitObject) != 0;
    }
    return found && (wrong || variadic || params != 1);
}

// "int f(int x = 1, int y);" where nothing declared f before, which might have given y its default.
u32 parameter_without_default(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.name == 0 || d.prev_named != 0 || (d.flags & kDeclFriend) || d.parent != p->scopes.data[d.scope].owner) return 0;
    bool given = false;
    u32 index = 0;
    for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& param = p->decls.data[c];
        if (!is_param_of(s, fn, c)) continue;
        ++index;
        if (param.flags & kDeclPack) continue;
        if (given && param.init == 0) {
            // (Not one of the function that is returned a pointer to, "int (*f(int a = 1))(int);".)
            const QualType type = decl_type(s, fn, 0);
            return type != 0 && !is_unresolved(s, type) && index > canonical_type(s, type).c ? 0 : c;
        }
        given = param.init != 0;
    }
    return 0;
}

// "main" in C++: an int function of no parameters, or of an int and one or two more; not static, inline or constexpr.
bool main_is_wrong(Sema* s, u32 fn, const Type& type, const Specifiers& spec) {
    const Decl& d = s->p->decls.data[fn];
    if (d.name == 0 || d.name >= kNameSpecial || (d.flags & kDeclFriend) || d.scope == 0 || d.parent != s->p->global_decl || !str_eq(ident_text(s, d.name), str_lit("main"))) return false;
    // (C allows a static one, and only warns of other parameters and of "void main(void)".)
    const bool c = s->p->lang_c;
    if (has_specifier(s, fn, Kw::inline_) || (!c && (spec.words & (kSpecStatic | kSpecConstexpr | kSpecConsteval)))) return true;
    const Type result = canonical_type(s, type.a);
    if (is_unresolved(s, type.a)) return false;
    if (c) {
        if (result.kind != TypeKind::Builtin || result.builtin != Builtin::Int) sema_report(s, d.tok, DiagSeverity::Warning, DiagCode::MainReturnType);
        return false;
    }
    if (result.kind != TypeKind::Builtin || result.builtin != Builtin::Int || qt_quals(canonical(s, type.a)) != 0 || type.c > 3) return true;  // ("const int main()" too)
    if (type.c == 0) return false;
    const QualType first = s->type_lists.data[type.b];
    const Type count = canonical_type(s, first);
    return !is_unresolved(s, first) && (count.kind != TypeKind::Builtin || count.builtin != Builtin::Int);
}

// Whether check_type_of looks at parameter `param` itself: where its function's type, which has the parameter's, is not looked at, and
// for an array, which that type has as a pointer.
bool param_checked_alone(const Sema* s, u32 param) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[param];
    const Decl& fn = p->decls.data[d.parent];
    if (fn.kind != DeclKind::Function || (fn.flags & (kDeclHidden | kDeclLambda | kDeclTemplated | kDeclSpecialization)) || !is_param_of(s, d.parent, param)) return true;
    const DeclSyntax* x = syntax_or_null(s, param);
    for (u32 t = x != nullptr ? x->spec_end : 0; x != nullptr && t < x->decl_end; ++t) {
        const Tok kind = tok_at(s, t).kind;
        if (kind == Tok::LSquare) return true;
        if (kind == Tok::Equal) break;
    }
    return false;
}

// What is wrong with the type of a variable, a member, a parameter, a function or a typedef.
void check_type_of(Sema* s, u32 decl, const Specifiers& spec) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    const QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    if (cannot_be_formed(s, type)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::TypeCannotBe);
        return;
    }
    const Type c = canonical_type(s, type);
    if (d.kind == DeclKind::Function && c.kind == TypeKind::Function) {
        u32 at = 0;
        for (u32 param = d.first_child; param != 0 && at < c.c; param = p->decls.data[param].next) {
            if (!is_param_of(s, decl, param)) continue;
            const QualType of = s->type_lists.data[c.b + at++];
            if (!param_checked_alone(s, param) && cannot_be_formed(s, of)) sema_report(s, p->decls.data[param].tok, DiagSeverity::Error, DiagCode::TypeCannotBe);
        }
        const u32 bare = p->lang_c ? 0 : parameter_without_default(s, decl);
        if (void_parameter_is_wrong(s, decl, c)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VoidParameter);
        if (bare != 0) sema_report(s, p->decls.data[bare].tok, DiagSeverity::Error, DiagCode::DefaultArgumentMissing);
        if (main_is_wrong(s, decl, c, spec)) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::MainForm);
            // (A wrong result is said where it is written too, as clang says it, which may be a line above.)
            const DeclSyntax* x = syntax_or_null(s, decl);
            const Type result = canonical_type(s, c.a);
            if (x != nullptr && (result.kind != TypeKind::Builtin || result.builtin != Builtin::Int) && p->toks.data[x->spec_first].loc != p->toks.data[d.tok].loc) {
                sema_report(s, x->spec_first, DiagSeverity::Error, DiagCode::MainForm);
            }
        }
        return;
    }
    if (d.kind != DeclKind::Var && d.kind != DeclKind::Field) return;
    // (C lets "extern void v;" be, whose address may be taken.)
    if (is_void(c) && !(p->lang_c && (spec.words & kSpecExtern))) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VoidObject);
        return;
    }
    const bool namespace_var = d.kind == DeclKind::Var && d.parent != 0 && (d.parent == p->global_decl || p->decls.data[d.parent].kind == DeclKind::Namespace);
    const bool of_class = d.scope != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class;  // (a static member, given its value in the class)
    if (namespace_var && !of_class && !p->lang_c && d.init == 0 && !(spec.words & kSpecExtern) && !(d.reserved & kDeclCLinkage) && c.kind == TypeKind::Array && (c.flags & kTypeIncomplete)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ArrayWithoutBound);
        return;
    }
    if (d.kind != DeclKind::Field) return;
    Type element = c;
    while (element.kind == TypeKind::Array && !is_unresolved(s, element.a)) element = canonical_type(s, element.a);
    if (element.kind == TypeKind::Record && d.parent != 0 && tag_key(s, element.a) == tag_key(s, d.parent)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::MemberOfItsOwnClass);
        return;
    }
    if (c.kind != TypeKind::Array || !(c.flags & kTypeIncomplete) || (p->decls.data[d.parent].flags & kDeclUnion) || field_is_property(s, decl)) return;
    for (u32 after = d.next; after != 0; after = p->decls.data[after].next) {
        if (p->decls.data[after].kind != DeclKind::Field) continue;
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ArrayWithoutBound);
        return;
    }
}

// ---- classes ----

// Whether `ident` alone may name a class in `scope`, as a class's own name or one it takes from a base does
// ("struct D : A<int> { A* p; };"). True also where a base is not known.
static bool may_be_class_name(Sema* s, u32 cls, u32 ident, u32 depth) {
    if (s->p->decls.data[cls].name == ident) return true;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    if (depth > 64 || !class_bases(s, cls, 0, &bases, &count, &why)) return true;
    for (u32 i = 0; i < count; ++i) {
        u32 def = 0;
        u32 env = 0;
        if (bases[i].decl == 0 || !class_pattern(s, bases[i].decl, bases[i].inst, &def, &env, &why) || def == 0) return true;
        if (may_be_class_name(s, def, ident, depth + 1)) return true;
    }
    return false;
}

// Whether token `t` is a class template's name, written where it needs its arguments.
static bool is_bare_template_name(Sema* s, u32 t, u32 scope, bool qualifier = false) {
    const Parser* p = s->p;
    const PpToken& word = tok_at(s, t);
    if (word.kind != Tok::Identifier || word.reserved != 0 || tok_is(s, t + 1, Tok::Less) || tok_is(s, t + 1, Tok::ColonColon) != qualifier) return false;
    u32 named = p->tok_ref.data[t];
    // ("C::iterator" of a type parameter C: not the "iterator" that the scopes around declare.)
    if (named == 0 && t > 0 && tok_is(s, t - 1, Tok::ColonColon)) return false;
    // (A base's name is not looked up by the parser: the first scope around that declares it tells.)
    for (u32 in = scope; named == 0; in = p->scopes.data[in].parent) {
        const u32* at = p->names.find((u64{in} << 32) | word.ident);
        named = at != nullptr ? *at : 0;
        if (in == 0) break;
    }
    if (named == 0 || p->decls.data[named].name != word.ident) return false;
    // (A friend's declaration is not seen by name: one before it may be.)
    while (named != 0 && p->decls.data[named].tok >= 2 && kw_at(s, p->decls.data[named].tok - 2) == Kw::friend_) named = p->decls.data[named].prev_named;
    if (named == 0) return false;
    const DeclKind kind = p->decls.data[named].kind;
    // (An alias template is no more a type than a class template is.)
    if (kind != DeclKind::ClassTemplate && (qualifier || kind != DeclKind::AliasTemplate)) return false;
    if (t > 0 && (tok_is(s, t - 1, Tok::Tilde) || tok_is(s, t - 1, Tok::Period) || tok_is(s, t - 1, Tok::Arrow) || kw_at(s, t - 1) == Kw::template_)) return false;
    for (; scope != 0; scope = p->scopes.data[scope].parent) {
        // (In a class template its own name stands for it, and names of a dependent base may be found.)
        if ((p->scopes.data[scope].flags & kScopeTemplated) && p->scopes.data[scope].kind == ScopeKind::Class) return false;
        if (p->scopes.data[scope].kind == ScopeKind::Class && may_be_class_name(s, p->scopes.data[scope].owner, word.ident, 0)) return false;
    }
    return true;
}

// "struct D : I {};" of a class I that is only declared: its bases are not read (class_bases fails),
// so the names after the ":" and each "," of the list are read here. (A class defined anywhere
// in the file, and a template or a class made from one, say nothing.)
static void check_bases_defined(Sema* s, u32 cls) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, cls);
    const Decl d = p->decls.data[cls];
    if (p->lang_c || sx == nullptr || (d.flags & kDeclUnion) || pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) return;
    bool list = false;
    u32 depth = 0;
    for (u32 t = sx->spec_first; t < sx->spec_end;) {
        if (tok_is(s, t, Tok::Less) || tok_is(s, t, Tok::LParen)) ++depth;
        if ((tok_is(s, t, Tok::Greater) || tok_is(s, t, Tok::RParen)) && depth != 0) --depth;
        const bool starts = depth == 0 && (tok_is(s, t, Tok::Colon) || (list && tok_is(s, t, Tok::Comma)));
        list = list || starts;
        ++t;
        if (!starts) continue;
        while (t < sx->spec_end && (kw_at(s, t) == Kw::public_ || kw_at(s, t) == Kw::private_ || kw_at(s, t) == Kw::protected_ || kw_at(s, t) == Kw::virtual_)) ++t;
        u32 end = t;
        const QualType base = end < sx->spec_end ? read_type_name_at(s, &end, sx->spec_end, Env{}) : 0;
        if (end == t || base == 0 || is_unresolved(s, base)) continue;
        const Type c = canonical_type(s, base);
        const bool templated = (d.flags & kDeclTemplated) || decl_is_dependent(s, cls);
        // (In a template only a class that depends on nothing: no instance can define it.)
        if (never_defined_class(s, base) && (!templated || (c.kind == TypeKind::Record && c.d == 0 && c.a != 0 && !decl_is_dependent(s, c.a)))) sema_report(s, t, DiagSeverity::Error, DiagCode::NoBaseClass);
        if (templated) continue;
        report_ambiguous_class(s, canonical_type(s, base), t);
    }
}

// "struct B0 : A0 { };" inside "A0", and "struct B : B { };": the class named is not yet complete there, in a template too.
static void check_base_is_complete_here(Sema* s, u32 cls, u32 at) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[cls];
    const PpToken& word = tok_at(s, at);
    if (word.kind != Tok::Identifier || word.reserved != 0 || !(tok_is(s, at + 1, Tok::Comma) || tok_is(s, at + 1, Tok::LBrace))) return;
    // (One defined outside its class, "struct A::B : A", stands where "A" is complete.)
    if (d.tok == 0 || tok_is(s, d.tok - 1, Tok::ColonColon)) return;
    if (d.name == word.ident) return sema_report(s, at, DiagSeverity::Error, DiagCode::NoBaseClass);
    for (u32 scope = d.scope, steps = 0; scope > 1 && steps < 64; scope = p->scopes.data[scope].parent, ++steps) {
        const Scope& around = p->scopes.data[scope];
        if (around.kind == ScopeKind::TemplateParams) continue;
        if (around.kind != ScopeKind::Class || around.owner == 0) return;
        const Decl& owner = p->decls.data[around.owner];
        if (owner.name == word.ident) {
            if (owner.tok != 0 && !tok_is(s, owner.tok - 1, Tok::ColonColon)) sema_report(s, at, DiagSeverity::Error, DiagCode::NoBaseClass);
            return;
        }
        // (A member of the name in a class on the way out is what it means there.)
        if (p->names.find((u64{scope} << 32) | word.ident) != nullptr) return;
    }
}

static void check_bases_are_complete_here(Sema* s, u32 cls) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, cls);
    const Decl d = p->decls.data[cls];
    if (p->lang_c || sx == nullptr || (d.flags & kDeclUnion) || pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) return;
    bool list = false;
    u32 depth = 0;
    for (u32 t = sx->spec_first; t < sx->spec_end;) {
        if (tok_is(s, t, Tok::Less) || tok_is(s, t, Tok::LParen)) ++depth;
        if ((tok_is(s, t, Tok::Greater) || tok_is(s, t, Tok::RParen)) && depth != 0) --depth;
        const bool starts = depth == 0 && (tok_is(s, t, Tok::Colon) || (list && tok_is(s, t, Tok::Comma)));
        list = list || starts;
        ++t;
        if (!starts) continue;
        while (t < sx->spec_end && (kw_at(s, t) == Kw::public_ || kw_at(s, t) == Kw::private_ || kw_at(s, t) == Kw::protected_ || kw_at(s, t) == Kw::virtual_)) ++t;
        check_base_is_complete_here(s, cls, t);
    }
}

// "struct A : decltype(f()) {}" and "struct B : Int {}" where that is no class. (What is not known here is left.)
static void check_bases_are_classes(Sema* s, u32 cls) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, cls);
    const Decl d = p->decls.data[cls];
    if (p->lang_c || sx == nullptr || (d.flags & kDeclUnion) || pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) return;
    bool list = false;
    u32 depth = 0;
    for (u32 t = sx->spec_first; t < sx->spec_end;) {
        if (tok_is(s, t, Tok::Less) || tok_is(s, t, Tok::LParen)) ++depth;
        if ((tok_is(s, t, Tok::Greater) || tok_is(s, t, Tok::RParen)) && depth != 0) --depth;
        const bool starts = depth == 0 && (tok_is(s, t, Tok::Colon) || (list && tok_is(s, t, Tok::Comma)));
        list = list || starts;
        ++t;
        if (!starts) continue;
        while (t < sx->spec_end && (kw_at(s, t) == Kw::public_ || kw_at(s, t) == Kw::private_ || kw_at(s, t) == Kw::protected_ || kw_at(s, t) == Kw::virtual_)) ++t;
        u32 end = t;
        QualType base = 0;
        if (kw_at(s, t) == Kw::decltype_ && tok_is(s, t + 1, Tok::LParen)) {
            end = skip_group(s, t + 1, sx->spec_end);
            if (end <= sx->spec_end && !tok_is(s, end, Tok::ColonColon)) base = read_type_id(s, t, end, Env{});
        } else if (end < sx->spec_end) {
            base = read_type_name_at(s, &end, sx->spec_end, Env{});
            if (tok_is(s, end, Tok::Less) || tok_is(s, end, Tok::ColonColon)) base = 0;
        }
        if (end == t || base == 0 || is_unresolved(s, base)) continue;
        if (certainly_no_class(s, base)) sema_report(s, t, DiagSeverity::Error, DiagCode::NoBaseClass);
    }
}

// "friend class TA;" of a class template TA: a friend is one class of it, or all of them ("template <class T> friend class TA;").
static void check_friends_have_arguments(Sema* s, u32 cls) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, cls);
    const Decl d = p->decls.data[cls];
    if (p->lang_c || sx == nullptr || d.own_scope == 0) return;
    u32 depth = 0;
    for (u32 t = sx->spec_end; t + 3 < sx->decl_end; ++t) {
        if (tok_is(s, t, Tok::LBrace)) ++depth;
        else if (tok_is(s, t, Tok::RBrace)) --depth;
        if (depth != 1 || kw_at(s, t) != Kw::friend_ || (t > 0 && tok_is(s, t - 1, Tok::Greater))) continue;
        const Kw key = kw_at(s, t + 1);
        if ((key == Kw::class_ || key == Kw::struct_) && tok_is(s, t + 3, Tok::Semi) && is_bare_template_name(s, t + 2, d.scope)) {
            return sema_report(s, t + 2, DiagSeverity::Error, DiagCode::TemplateArgumentsNeeded);
        }
    }
}

// "struct B : TA {};": a base is written with its template arguments.
static void check_bases_have_arguments(Sema* s, u32 cls) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, cls);
    const Decl d = p->decls.data[cls];
    if (p->lang_c || sx == nullptr) return;
    bool list = false;
    u32 depth = 0;
    for (u32 t = sx->spec_first; t < sx->spec_end; ++t) {
        if (tok_is(s, t, Tok::Less) || tok_is(s, t, Tok::LParen)) ++depth;
        else if ((tok_is(s, t, Tok::Greater) || tok_is(s, t, Tok::RParen)) && depth != 0) --depth;
        else if (tok_is(s, t, Tok::GreaterGreater)) depth = depth > 2 ? depth - 2 : 0;
        list = list || (depth == 0 && tok_is(s, t, Tok::Colon));
        if (list && depth == 0 && is_bare_template_name(s, t, d.scope)) return sema_report(s, t, DiagSeverity::Error, DiagCode::TemplateArgumentsNeeded);
    }
}

void check_bases(Sema* s, u32 cls) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[cls];
    if ((d.flags & kDeclDefinition) && !(d.flags & (kDeclSpecialization | kDeclHidden))) check_bases_are_complete_here(s, cls);
    if (!p->before_cxx20 && (d.flags & kDeclDefinition) && !(d.flags & (kDeclSpecialization | kDeclHidden)) && ((d.flags & kDeclTemplated) || decl_is_dependent(s, cls))) check_bases_defined(s, cls);
    if (!(d.flags & kDeclDefinition) || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclHidden)) || decl_is_dependent(s, cls)) return;
    check_bases_have_arguments(s, cls);
    check_bases_are_classes(s, cls);
    check_friends_have_arguments(s, cls);
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    if (!class_bases(s, cls, 0, &bases, &count, &why)) {
        check_bases_defined(s, cls);
        return;
    }
    if (lacks_final_overrider(s, cls)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NoFinalOverrider);
    bool wrong = count != 0 && (d.flags & kDeclUnion);
    for (u32 i = 0; i < count && !wrong; ++i) {
        if (bases[i].decl == 0) continue;
        for (u32 k = 0; k < i; ++k) wrong = wrong || (bases[k].inst == bases[i].inst && bases[k].decl != 0 && tag_key(s, bases[k].decl) == tag_key(s, bases[i].decl));
        u32 def = 0;
        u32 env = 0;
        // (Itself, or a class only declared: not complete.)
        wrong = wrong || tag_key(s, bases[i].decl) == tag_key(s, cls);
        if (!class_pattern(s, bases[i].decl, bases[i].inst, &def, &env, &why) || def == 0) continue;
        // (Defined further on is not yet defined, except in a member function's body, which is read after its class.)
        wrong = wrong || (bases[i].inst == 0 && (!(p->decls.data[def].flags & kDeclDefinition) || (p->decls.data[def].tok > d.tok && !((d.flags | p->decls.data[def].flags) & kDeclLocal))));
        const DeclSyntax* x = syntax_or_null(s, def);
        wrong = wrong || (p->decls.data[def].flags & kDeclUnion) || (x != nullptr && (x->extra & kSyntaxFinal));
    }
    if (wrong) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NoBaseClass);
}

// ---- defined twice ----


// Whether attributes, a requires-clause or a version for one processor may make function `fn` another than one of its type.
static bool told_apart_otherwise(Sema* s, u32 fn) {
    const DeclSyntax* x = syntax_or_null(s, fn);
    if (x == nullptr || (x->extra & (kSyntaxDefaulted | kSyntaxDeleted)) || has_trailing_requires(s, fn)) return true;
    for (u32 t = x->spec_first; t < x->decl_end && t < s->p->toks.count; ++t) {
        if (kw_at(s, t) == Kw::attribute || kw_at(s, t) == Kw::declspec || (tok_is(s, t, Tok::LSquare) && tok_is(s, t + 1, Tok::LSquare))) return true;
    }
    return false;
}

// Whether two functions that no template is around have one type, parameters' own qualifiers aside.
static bool one_function_type(Sema* s, u32 a, u32 b) {
    if (s->p->decls.data[a].name == kNameConversion) {
        const QualType to_a = conversion_target(s, a, 0);
        const QualType to_b = conversion_target(s, b, 0);
        if (to_a == 0 || to_b == 0 || is_unresolved(s, to_a) || is_unresolved(s, to_b) || canonical(s, to_a) != canonical(s, to_b)) return false;
    }
    const QualType x = decl_type(s, a, 0);
    const QualType y = decl_type(s, b, 0);
    return x != 0 && y != 0 && !is_unresolved(s, x) && !is_unresolved(s, y) && canonical_type(s, x).kind == TypeKind::Function && canonical(s, x) == canonical(s, y);
}

static bool outside_templates(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    return !(d.flags & (kDeclTemplated | kDeclSpecialization)) && d.scope != 0 && !(p->scopes.data[d.scope].flags & kScopeTemplated) &&
           !(p->scopes.data[d.scope].kind == ScopeKind::Class && (p->decls.data[p->scopes.data[d.scope].owner].flags & kDeclSpecialization)) && !decl_is_dependent(s, decl);
}

// "template<> void A<int>::f() {}" twice: a member of one specialization, written out in the same words.
static void check_specialized_member_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.tok < 3 || !tok_is(s, d.tok - 1, Tok::ColonColon)) return;
    const auto body_of = [&](u32 fn) {
        const u32 open = p->nodes.data[p->decls.data[fn].init].tok;
        return open < p->toks.count && tok_is(s, open, Tok::LBrace) ? open : 0u;
    };
    const u32 open = d.init != 0 ? body_of(decl) : 0;
    if (open == 0 || open <= d.tok) return;
    outside_definitions(s);
    const u32* head = s->outside_defs.find((u64{d.scope} << 32) | d.name);
    for (u32 at = head != nullptr ? *head : 0, steps = 0; at != 0 && steps < 256; at = s->outside_list.data[at - 1].inst, ++steps) {
        const u32 x = s->outside_list.data[at - 1].decl;
        const Decl& o = p->decls.data[x];
        if (x >= decl || o.kind != d.kind || o.init == 0) continue;
        const u32 theirs = body_of(x);
        if (theirs == 0 || theirs <= o.tok || theirs - o.tok != open - d.tok || open - d.tok > 256) continue;
        // (Token for token from "template" to the body.)
        u32 back = 0;
        while (back < 32 && d.tok > back + 1 && o.tok > back + 1 && kw_at(s, d.tok - back) != Kw::template_) ++back;
        bool alike = back < 32 && kw_at(s, o.tok - back) == Kw::template_ && tok_is(s, o.tok - back + 1, Tok::Less) && tok_is(s, o.tok - back + 2, Tok::Greater);
        for (u32 i = 0; i < back + (open - d.tok) && alike; ++i) {
            const PpToken& a = tok_at(s, d.tok - back + i);
            const PpToken& b = tok_at(s, o.tok - back + i);
            alike = a.kind == b.kind && (a.kind != Tok::Identifier || a.ident == b.ident) && (a.kind < Tok::Number || a.kind > Tok::Utf32StringLiteral);
        }
        if (alike) return sema_report_more(s, d.tok, DiagSeverity::Error, DiagCode::FunctionRedefined, o.tok, Str{});
    }
}

// A function or a static data member defined outside its class, where it is defined already: outside too, or a function in the class.
static void check_member_defined_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    const bool function = d.kind == DeclKind::Function;
    if (function && (!has_body(p, d) || told_apart_otherwise(s, decl))) return;
    if (d.flags & kDeclSpecialization) return;
    check_specialized_member_again(s, decl);
    const bool plain = outside_templates(s, decl);
    const u32* named = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (o.scope != d.scope || o.kind != d.kind || o.parent != p->scopes.data[d.scope].owner) continue;
        // (One that is inline may be declared again outside, "constexpr int A::v;".)
        if (!function && (has_specifier(s, x, Kw::constexpr_) || has_specifier(s, x, Kw::inline_))) return;
        if (function && plain && has_body(p, o) && !told_apart_otherwise(s, x) && one_function_type(s, decl, x)) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionRedefined);
    }
    // (In a template, the one member of its name, defined in the class: whatever is defined outside is it again, or no member.)
    if (function && !plain && d.name < kNameSpecial) {
        u32 members = 0;
        u32 in_class = 0;
        for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& o = p->decls.data[x];
            if (o.scope != d.scope || o.parent != p->scopes.data[d.scope].owner) continue;
            ++members;
            if (o.kind == d.kind && has_body(p, o) && !(o.flags & (kDeclFriend | kDeclHidden)) && !told_apart_otherwise(s, x)) in_class = x;
        }
        if (members == 1 && in_class != 0 && defines_primary_member(s, decl)) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionRedefined);
    }
    outside_definitions(s);
    const u32* head = s->outside_defs.find((u64{d.scope} << 32) | d.name);
    for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
        const u32 x = s->outside_list.data[at - 1].decl;
        const Decl& o = p->decls.data[x];
        if (x >= decl || o.kind != d.kind || (o.flags & kDeclSpecialization) || (function && (!has_body(p, o) || told_apart_otherwise(s, x)))) continue;
        if (plain ? function && !one_function_type(s, decl, x) : !class_template_member_redefined(s, decl, x)) continue;
        return sema_report_more(s, d.tok, DiagSeverity::Error, function ? DiagCode::FunctionRedefined : DiagCode::VariableRedefined, o.tok, Str{});
    }
}

// A function defined where it is declared a friend, "friend void f(int) {}", and once more in the namespace or by another friend.
static void check_friend_defined_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (!has_body(p, d) || told_apart_otherwise(s, decl) || !outside_templates(s, decl)) return;
    for (u32 x = d.prev_named, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (o.scope != d.scope || o.kind != d.kind || !((d.flags | o.flags) & kDeclFriend) || !has_body(p, o) || told_apart_otherwise(s, x) || !outside_templates(s, x)) continue;
        if (one_function_type(s, decl, x)) return sema_report_more(s, d.tok, DiagSeverity::Error, DiagCode::FunctionRedefined, o.tok, Str{});
    }
}

// A default argument of a parameter that has one in an earlier declaration of the function.
static void check_default_argument_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (d.prev_named == 0 && p->scopes.data[d.scope].kind != ScopeKind::Class) return;
    u32 given[32] = {};
    u32 params = 0;
    bool any = false;
    for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::Param) continue;
        if (params == 32) return;
        given[params++] = p->decls.data[c].init != 0 ? c : 0;
        any = any || p->decls.data[c].init != 0;
    }
    if (!any || (d.flags & kDeclFriend) || !outside_templates(s, decl)) return;
    const u32* named = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (x >= decl || o.scope != d.scope || o.kind != d.kind || (o.flags & kDeclFriend) || !outside_templates(s, x)) continue;
        u32 again = 0;
        u32 i = 0;
        for (u32 c = o.first_child; c != 0 && again == 0; c = p->decls.data[c].next) {
            if (p->decls.data[c].kind != DeclKind::Param) continue;
            if (i < params && p->decls.data[c].init != 0) again = given[i];
            ++i;
        }
        if (again != 0 && one_function_type(s, decl, x)) return sema_report(s, p->decls.data[again].tok, DiagSeverity::Error, DiagCode::DefaultArgumentAgain);
    }
}

// A variable template of a namespace defined twice. ("__declspec(dllimport) int v;" declares one defined elsewhere.)
static void check_variable_template_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    const auto defines = [&](const Decl& t) {
        return t.target != 0 && p->decls.data[t.target].kind == DeclKind::Var && !((t.flags | p->decls.data[t.target].flags) & (kDeclSpecialization | kDeclFriend | kDeclHidden)) &&
               (p->decls.data[t.target].init != 0 || !(has_specifier(s, t.target, Kw::extern_) || has_specifier(s, t.target, Kw::declspec)));
    };
    if (p->scopes.data[d.scope].kind != ScopeKind::Namespace || !defines(d)) return;
    for (u32 x = d.prev_named, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (o.scope == d.scope && o.kind == d.kind && defines(o)) return sema_report_more(s, d.tok, DiagSeverity::Error, DiagCode::VariableRedefined, o.tok, Str{});
    }
}

// "float A::x;" of "static int x;": a static data member defined with another type than it is declared with. (Not in a template.)
static void check_member_defined_as_declared(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (!outside_templates(s, decl)) return;
    const u32 owner = p->scopes.data[d.scope].owner;
    const u32* named = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (o.scope != d.scope || o.kind != DeclKind::Var || o.parent != owner || x == decl) continue;
        const QualType declared = decl_type(s, x, 0);
        const QualType defined = decl_type(s, decl, 0);
        if (declared == 0 || defined == 0 || is_unresolved(s, declared) || is_unresolved(s, defined)) return;
        const Type a = canonical_type(s, declared);
        const Type b = canonical_type(s, defined);
        // (An array declared with no bound is defined with one; "auto" is what it is deduced to.)
        if (a.kind == TypeKind::Array && b.kind == TypeKind::Array) return;
        if (has_specifier(s, x, Kw::constexpr_) || has_specifier(s, x, Kw::auto_) || has_specifier(s, decl, Kw::auto_)) return;
        if (canonical(s, declared) != canonical(s, defined)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VariableRedefined);
        return;
    }
}

static bool is_comparison_name(u32 name) {
    const Tok ops[] = {Tok::EqualEqual, Tok::ExclaimEqual, Tok::Less, Tok::Greater, Tok::LessEqual, Tok::GreaterEqual, Tok::Spaceship};
    for (const Tok op : ops) {
        if (name == kNameOperatorTok + static_cast<u32>(op)) return true;
    }
    return false;
}

// Whether the class `cls` has no base, and each member of its own is a number, an enumerator or a pointer, which "<=>" compares.
static bool compares_numbers_alone(Sema* s, u32 cls) {
    const Parser* p = s->p;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    if (cls == 0 || (p->decls.data[cls].flags & kDeclUnion) || !class_bases(s, cls, 0, &bases, &count, &why) || count != 0) return false;
    for (u32 c = p->decls.data[cls].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Class && p->decls.data[c].name == 0) return false;  // (an unnamed struct's or union's)
        if (p->decls.data[c].kind != DeclKind::Field) continue;
        const QualType type = decl_type(s, c, 0);
        if (type == 0 || is_unresolved(s, type)) return false;
        const TypeKind kind = canonical_type(s, type).kind;
        if (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer) return false;
    }
    return true;
}

static void check_defined_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.name == 0 || d.scope == 0 || d.name == kNameDeductionGuide || d.name == kNameLiteralOperator || p->module_unit != 0 || p->module_imported) return;
    if (d.kind == DeclKind::VarTemplate) return check_variable_template_again(s, decl);
    if ((d.kind != DeclKind::Function && d.kind != DeclKind::Var) || (d.flags & kDeclLambda) || (d.reserved & kFunctionInstantiation)) return;
    const Scope& home = p->scopes.data[d.scope];
    if (d.kind == DeclKind::Function && d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate) return;
    if (d.kind == DeclKind::Function) {
        // ("auto operator<=>(const A&) const = default;" with no <compare>: there is no category for it to return.)
        const DeclSyntax* fx = d.name == kNameOperatorTok + static_cast<u32>(Tok::Spaceship) ? syntax_or_null(s, decl) : nullptr;
        // (A template's is made, and says so, only when it is used. A deleted one, as of a class with a reference, returns none.)
        if (fx != nullptr && (fx->extra & kSyntaxDefaulted) && !(d.flags & kDeclTemplated) && !(home.flags & kScopeTemplated) &&
            fx->spec_first < s->p->toks.count && has_specifier(s, decl, Kw::auto_) && std_ordering(s, str_lit("strong_ordering")) == 0 &&
            compares_numbers_alone(s, class_around(s, decl))) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NeedsCompareHeader);
        }
        if (!(d.flags & kDeclFriend)) check_default_argument_again(s, decl);
        // ("friend void g(int = 1);": only a definition may say so, which "= delete" is too.)
        const DeclSyntax* gx = (d.flags & kDeclFriend) ? syntax_or_null(s, decl) : nullptr;
        if ((d.flags & kDeclFriend) && !(d.flags & kDeclSpecialization) && !has_body(p, d) && !(gx != nullptr && (gx->extra & kSyntaxDeleted))) {
            for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
                if (p->decls.data[c].kind != DeclKind::Param || p->decls.data[c].init == 0) continue;
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FriendDefaultArgument);
                break;
            }
        }
        // ("bool operator==(const A&, const A&) = default;" of a namespace: only one that A declares a friend.)
        if (home.kind == ScopeKind::Namespace && !(d.flags & kDeclFriend) && d.name >= kNameOperatorTok && is_comparison_name(d.name)) {
            const DeclSyntax* dx = syntax_or_null(s, decl);
            if (dx != nullptr && (dx->extra & kSyntaxDefaulted)) {
                bool befriended = false;
                const QualType own = decl_type(s, decl, 0);
                const u32* named = p->names.find((u64{d.scope} << 32) | d.name);
                for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
                    if (!(p->decls.data[x].flags & kDeclFriend)) continue;
                    const QualType theirs = decl_type(s, x, 0);
                    befriended = befriended || theirs == 0 || own == 0 || is_unresolved(s, theirs) || is_unresolved(s, own) || canonical(s, theirs) == canonical(s, own);
                }
                if (!befriended) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ComparisonNotFriend);
            }
        }
        if (home.kind == ScopeKind::Namespace) check_friend_defined_again(s, decl);
    }
    if (home.kind == ScopeKind::Class && d.parent != home.owner && !(d.flags & (kDeclFriend | kDeclHidden | kDeclLocal))) {
        check_member_defined_again(s, decl);
        if (d.kind == DeclKind::Var) check_member_defined_as_declared(s, decl);
    }
}

// ---- what needs no look at its type ----

// The names of typedefs whose type a declarator may make wrong, "typedef int& R; R* p;", one byte for each identifier. Reading the type
// of each declaration of a large header costs more than everything else here, and most are written with none of these.
// The typedefs of a name are looked at when it is first asked about (odd_name): most are of names no declaration here is written with.
struct OddNames {
    u8* odd;
    u32 count;
    u32* first;          // by identifier, the last of Parser::typedefs of that name that is not looked at yet, + 1
    u32* next;           // by index in Parser::typedefs, the one before it of its name, + 1
    const u8* virtuals;  // and the names of functions written "virtual": a function with another name overrides none
};
UC_ASSERT_PLAIN_DATA(OddNames);

// What is odd of such a type.
enum : u8 {
    kOddClass = 1,      // a class not yet complete there: wrong for a member, not in a function's type
    kOddReference = 2,  // wrong where a declarator makes a pointer to it or an array of it
    kOddOther = 4,      // an array, a function, void, or a type not known
};

// What is odd of the type that typedef `decl` names; 0 if nothing is.
u8 odd_type_named(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Typedef || (d.flags & (kDeclHidden | kDeclTemplated | kDeclSpecialization)) || (d.scope != 0 && (p->scopes.data[d.scope].flags & kScopeTemplated)) || decl_is_dependent(s, decl)) return kOddOther;
    const QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return kOddOther;
    const Type c = canonical_type(s, type);
    if (is_reference(c)) return kOddReference;
    if (c.kind != TypeKind::Record) return is_void(c) || c.kind == TypeKind::Array || c.kind == TypeKind::Function ? kOddOther : 0;
    // (Of a template: no member is of its own class there, whose members are not looked at.)
    if (c.d != 0) return 0;
    const u32 def = tag_definition(s, c.a);
    return def == 0 || p->decls.data[def].tok > p->decls.data[decl].tok || d.parent == def ? kOddClass : 0;
}

// What is odd of the types that the typedefs named `name` name, 0 if nothing is. (Where one is kOddOther, the others are not looked at.)
u8 odd_name(Sema* s, const OddNames& names, u32 name) {
    u32 at = names.first[name];
    names.first[name] = 0;
    for (; at != 0 && !(names.odd[name] & kOddOther); at = names.next[at - 1]) names.odd[name] |= odd_type_named(s, s->p->typedefs.data[at - 1]);
    return names.odd[name];
}

// Whether the name at `t`, which some typedef of its name makes odd, is no trouble in a function's declaration: the typedef it is
// here names an ordinary type, or a reference that is not made anything else, "const_reference at(size_type) const;".
bool harmless_in_function(Sema* s, u32 t, u8 odd, bool special) {
    const Parser* p = s->p;
    if (odd & kOddOther) {
        const u32 ref = t < p->tok_ref.count ? p->tok_ref.data[t] : 0;
        if (ref == 0 || p->decls.data[ref].kind != DeclKind::Typedef) return false;
        odd = odd_type_named(s, ref);
    }
    if (odd & kOddOther) return false;
    if (special && (odd & kOddClass)) return false;  // ("typedef C Self; C(Self);")
    if (!(odd & kOddReference)) return true;
    const Tok next = tok_at(s, t + 1).kind;
    return next == Tok::Identifier || next == Tok::Comma || next == Tok::RParen || next == Tok::Amp || next == Tok::AmpAmp;
}

// Whether the tokens of `decl`, a function or a member, show that nothing check_type_of and check_function_form look for is wrong.
bool plainly_right(Sema* s, const Decl& d, const DeclSyntax& x, const Specifiers& spec, const OddNames& names) {
    const Parser* p = s->p;
    const bool function = d.kind == DeclKind::Function;
    if (d.name == 0 || d.scope == 0 || d.parent == 0 || (d.flags & kDeclFriend) || (function && (x.extra & kSyntaxDefaulted))) return false;
    const bool member = p->scopes.data[d.scope].kind == ScopeKind::Class;
    const u32 cls = member ? p->decls.data[p->scopes.data[d.scope].owner].name : 0;
    if (d.name >= kNameSpecial) {
        // (A constructor or destructor with nothing before its name that names a type, and no "static".)
        const u32 allowed = kSpecVirtual | kSpecExplicit | kSpecConstexpr | kSpecConsteval;
        if (!function || !member || (d.name != kNameConstructor && d.name != kNameDestructor) || (spec.words & ~allowed) != 0 || spec.longs != 0) return false;
    } else if (d.name >= names.count || odd_name(s, names, d.name) || (d.name == cls && member)) {
        return false;
    }
    // (Of these none has const, volatile, "&" or "&&" after its parameters.)
    const bool unqualified = function && (!member || (x.extra & kSyntaxStatic) || d.name >= kNameSpecial);
    bool params = false;
    bool closed = false;
    for (u32 t = x.spec_first; t < x.decl_end; ++t) {
        const PpToken& at = tok_at(s, t);
        switch (at.kind) {
            case Tok::Identifier: {
                if (t == d.tok) break;
                if (at.ident >= names.count) return false;
                if (const u8 odd = odd_name(s, names, at.ident); odd != 0 && !(function && harmless_in_function(s, t, odd, d.name >= kNameSpecial))) return false;
                if (at.ident == cls && member && (!function || d.name >= kNameSpecial)) {
                    // (A member of its own class, or a constructor that takes one by value.)
                    const Tok next = tok_at(s, t + 1).kind;
                    if (!function || next == Tok::Identifier || next == Tok::Comma || next == Tok::RParen || next == Tok::Equal) return false;
                }
                const Kw kw = kw_at(s, t);
                if (kw == Kw::none) break;
                if (closed && unqualified && (kw == Kw::const_ || kw == Kw::volatile_)) return false;
                if (kw == Kw::decltype_ || kw == Kw::typeof_ || kw == Kw::auto_ || kw == Kw::operator_ || kw == Kw::class_ || kw == Kw::struct_ || kw == Kw::union_ || kw == Kw::enum_) return false;
                if (kw == Kw::declspec || kw == Kw::attribute || kw == Kw::alignas_ || kw == Kw::noexcept_) {
                    if (tok_is(s, t + 1, Tok::LParen)) t = skip_group(s, t + 1, x.decl_end) - 1;
                    break;
                }
                // ("void*", "void f(", "(void)".)
                if (kw == Kw::void_ && !tok_is(s, t + 1, Tok::Star) && !(function && !params && t + 1 == d.tok) && !(tok_is(s, t + 1, Tok::RParen) && tok_is(s, t - 1, Tok::LParen))) return false;
                break;
            }
            case Tok::LParen:
                if (!function || params) return false;
                if (d.name == kNameDestructor && !tok_is(s, t + 1, Tok::RParen)) return false;
                params = true;
                break;
            case Tok::Equal:
                if (!function) return true;
                // (A default argument: to the next parameter, or on into its commas.)
                for (++t; t < x.decl_end && !tok_is(s, t, Tok::Comma) && !tok_is(s, t, Tok::RParen); ++t) {
                    if (tok_is(s, t, Tok::LParen) || tok_is(s, t, Tok::LBrace) || tok_is(s, t, Tok::LSquare)) t = skip_group(s, t, x.decl_end) - 1;
                }
                --t;
                break;
            case Tok::RParen: closed = true; break;
            case Tok::Amp: case Tok::AmpAmp:
                // ("int& *p".)
                if ((closed && unqualified) || tok_is(s, t + 1, Tok::Star) || tok_is(s, t + 1, Tok::Amp) || tok_is(s, t + 1, Tok::AmpAmp)) return false;
                break;
            case Tok::LSquare:
                if (!tok_is(s, t + 1, Tok::LSquare)) return false;
                t = skip_group(s, t, x.decl_end) - 1;  // ("[[nodiscard]]")
                break;
            case Tok::LBrace: case Tok::Ellipsis: return false;
            case Tok::Colon: if (!function) return true; break;
            default: break;
        }
    }
    return true;
}

// "TA::g(1);" and "sizeof(TA)" in a function's body, of a class template TA: by the tokens, so that a template which
// nothing instantiates is looked at too.
static void check_body_names_templates(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    const u32 open = p->nodes.data[d.init].tok;
    if (open >= p->toks.count || !tok_is(s, open, Tok::LBrace)) return;
    const u32 end = skip_group(s, open, p->toks.count);
    for (u32 t = open + 1; t + 1 < end; ++t) {
        const bool qualifies = tok_is(s, t + 1, Tok::ColonColon);
        if (!qualifies && !(tok_is(s, t + 1, Tok::RParen) && t >= 2 && tok_is(s, t - 1, Tok::LParen) && kw_at(s, t - 2) == Kw::sizeof_)) continue;
        if (t >= p->tok_ref.count || p->tok_ref.data[t] == 0 || p->decls.data[p->tok_ref.data[t]].kind != DeclKind::ClassTemplate) continue;
        if (is_bare_template_name(s, t, d.scope, qualifies)) sema_report(s, t, DiagSeverity::Error, DiagCode::TemplateArgumentsNeeded);
    }
}

// "TA* p;", "void f(TA x);", "TA f();", "typedef TA T;": where nothing can deduce a class template's arguments
// they are written. (A variable with an initializer, or one that stands alone, may have them deduced.)
static void check_template_without_arguments(Sema* s, u32 decl, const DeclSyntax& x) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    // (A function template's own locals are looked at, though nothing may instantiate it.)
    if (p->lang_c || (d.flags & (kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda)) || ((d.flags & kDeclTemplated) && !(d.flags & kDeclLocal))) return;
    // (A member defined outside its class is in the class's scope: there only what the parser found to be a class template at
    // the name counts, and nothing where the class is a specialization, whose own name may be written alone.)
    const u32 named = d.kind == DeclKind::Param ? (d.parent != 0 ? p->decls.data[d.parent].tok : 0) : d.tok;
    const bool outside = named > 1 && tok_is(s, named - 1, Tok::ColonColon);
    if (outside && !tok_is(s, named - 2, Tok::Identifier)) return;
    u32 depth = 0;
    for (u32 t = x.spec_first; t < x.spec_end; ++t) {
        if (tok_is(s, t, Tok::Less) || tok_is(s, t, Tok::LParen) || tok_is(s, t, Tok::LBrace)) ++depth;
        else if ((tok_is(s, t, Tok::Greater) || tok_is(s, t, Tok::RParen) || tok_is(s, t, Tok::RBrace)) && depth != 0) --depth;
        else if (tok_is(s, t, Tok::GreaterGreater)) depth = depth > 2 ? depth - 2 : 0;
        if (!is_bare_template_name(s, t, d.scope)) continue;
        if (outside && (t >= p->tok_ref.count || p->tok_ref.data[t] == 0 || p->decls.data[p->tok_ref.data[t]].kind != DeclKind::ClassTemplate)) continue;
        if (depth != 0) {
            // ("TArray<TSet*>": a template argument or a parameter that is a pointer or a reference is a type, which the name alone is not.)
            if (tok_is(s, t + 1, Tok::Star) || tok_is(s, t + 1, Tok::Amp) || tok_is(s, t + 1, Tok::AmpAmp)) return sema_report(s, t, DiagSeverity::Error, DiagCode::TemplateArgumentsNeeded);
            continue;
        }
        // (A variable's may be deduced, unless what is declared is a pointer or a reference.)
        if (d.kind == DeclKind::Var && !tok_is(s, t + 1, Tok::Star) && !tok_is(s, t + 1, Tok::Amp) && !tok_is(s, t + 1, Tok::AmpAmp)) return;
        // (A static member may have them deduced from its initializer.)
        if ((d.kind == DeclKind::Field || d.kind == DeclKind::Var) && d.scope != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class && d.kind == DeclKind::Var && tok_is(s, d.tok + 1, Tok::Equal)) return;
        // (A constructor, and a deduction guide, "TA(int) -> TA<int>;", are written with the name.)
        if (d.kind == DeclKind::Function && t + 1 == d.tok + 1) return;
        return sema_report(s, t, DiagSeverity::Error, DiagCode::TemplateArgumentsNeeded);
    }
}

// "class C* p;" where C is a class template, which an elaborated name cannot stand for without its arguments. (Inside C itself the
// name is the class's.)
void check_template_as_tag(Sema* s, u32 decl, const DeclSyntax& x) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (p->lang_c || (d.kind != DeclKind::Var && d.kind != DeclKind::Field && d.kind != DeclKind::Param)) return;
    for (u32 t = x.spec_first; t + 1 < x.spec_end; ++t) {
        if (tok_is(s, t, Tok::LBrace)) return;  // (a definition: what is in its braces is its members')
        const Kw key = kw_at(s, t);
        if (key != Kw::class_ && key != Kw::struct_ && key != Kw::union_) continue;
        const u32 name = t + 1;
        const PpToken& word = tok_at(s, name);
        if (word.kind != Tok::Identifier || word.reserved != 0 || tok_is(s, name + 1, Tok::Less) || tok_is(s, name + 1, Tok::ColonColon)) continue;
        // ("struct C { } c;" in a function is another C. Where the template is, check_template_declaration looks at it.)
        if (tok_is(s, name + 1, Tok::LBrace) || tok_is(s, name + 1, Tok::Colon) || (tok_at(s, name + 1).kind == Tok::Identifier && tok_is(s, name + 2, Tok::LBrace))) continue;
        const u32 named = p->tok_ref.data[name];
        if (named == 0 || p->decls.data[named].kind != DeclKind::ClassTemplate) continue;
        for (u32 scope = d.scope; scope != 0; scope = p->scopes.data[scope].parent) {
            const u32 owner = p->scopes.data[scope].kind == ScopeKind::Class ? p->scopes.data[scope].owner : 0;
            if (owner != 0 && p->decls.data[owner].name == word.ident) return;
        }
        return sema_report(s, name, DiagSeverity::Error, DiagCode::TemplateKindRedeclared);
    }
}

// "void f(); void f() = delete;": a function is deleted where it is first declared. (A member's definition outside its class,
// "void C::f() = delete;", is check_template_declaration's.)
void check_deleted_first(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.flags & (kDeclTemplated | kDeclFriend | kDeclHidden)) || d.scope == 0 || (p->scopes.data[d.scope].flags & kScopeTemplated) || decl_is_dependent(s, decl)) return;
    // (An explicit specialization is the one declared before where its arguments are written alike, "f<int>".)
    const bool specialization = (d.flags & kDeclSpecialization) != 0;
    if (specialization && !tok_is(s, d.tok + 1, Tok::Less)) return;
    // (Not a conversion function: what it converts to is not in its type.)
    if (d.name == kNameConversion || (d.tok > 0 && tok_is(s, d.tok - 1, Tok::ColonColon))) return;
    // (A specialization's declarations are told by their words, "f<int>();".)
    const QualType mine = specialization ? 0 : decl_type(s, decl, 0);
    if (!specialization && (mine == 0 || is_unresolved(s, mine))) return;
    // (Specializations are not listed by name: those before are looked for among all declarations.)
    for (u32 x = specialization ? decl - 1 : d.prev_named, steps = 0; x != 0 && steps < (specialization ? 20000u : 64u); x = specialization ? x - 1 : p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (o.name != d.name) continue;
        if (o.scope != d.scope || o.kind != DeclKind::Function || (o.flags & (kDeclTemplated | kDeclFriend | kDeclHidden)) || ((o.flags & kDeclSpecialization) != 0) != specialization) continue;
        if (specialization) {
            bool alike = true;
            for (u32 k = 1; k < 32 && alike; ++k) {
                const PpToken& a = tok_at(s, d.tok + k);
                const PpToken& b = tok_at(s, o.tok + k);
                alike = a.kind == b.kind && (a.kind != Tok::Identifier || a.ident == b.ident) && a.kind != Tok::Number && a.kind != Tok::CharConstant;
                if (tok_is(s, d.tok + k, Tok::RParen)) break;
            }
            if (!alike) continue;
        } else {
            const QualType theirs = decl_type(s, x, 0);
            if (theirs == 0 || canonical(s, theirs) != canonical(s, mine)) continue;
        }
        return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DeletedNotFirst);
    }
}

// "static bool v = false;" in a class template: no instance makes a number that is not const one that is. Only a type
// written with the words of a number, or "auto" of a literal, is judged: a named type, a parameter's too, may be const.
void check_templated_static_value(Sema* s, u32 decl, const Specifiers& spec) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (d.init == 0 || d.parent != p->scopes.data[d.scope].owner || !(p->scopes.data[d.scope].flags & kScopeTemplated) || (d.flags & kDeclSpecialization)) return;
    // ("static const int* p = 0;": the "const" is of what is pointed at, not of the member.)
    const bool pointer = d.tok > 0 && tok_is(s, d.tok - 1, Tok::Star);
    if (d.tok > 1 && kw_at(s, d.tok - 1) == Kw::const_ && tok_is(s, d.tok - 2, Tok::Star)) return;  // ("int* const q = 0;")
    if ((spec.words & kSpecConstexpr) || has_specifier(s, decl, Kw::inline_) || (has_specifier(s, decl, Kw::const_) && !pointer)) return;
    const NodeKind value = p->nodes.data[d.init].kind;
    const bool literal = value == NodeKind::Number || value == NodeKind::Bool;
    const bool judged = (spec.words & (kSpecInt | kSpecFloating | kSpecDouble | kSpecChar | kSpecOtherChar | kSpecSizedInt | kSpecShort | kSpecSigned | kSpecUnsigned)) != 0 || (literal && (spec.words & kSpecAuto));
    if (judged) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::StaticMemberValue);
}

void check_one(Sema* s, u32 decl, const OddNames& names) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (!p->lang_c) check_defined_again(s, decl);
    if (d.flags & (kDeclHidden | kDeclLambda)) return;
    if ((d.kind == DeclKind::Function || d.kind == DeclKind::FunctionTemplate) && d.init != 0 && !p->lang_c) check_body_names_templates(s, decl);
    if (d.kind == DeclKind::Class) {
        if (p->lang_c) return;
        // ("template <class T> struct A<T*> {};" where no template A is declared.)
        if ((d.flags & kDeclSpecialization) && d.target == 0 && tok_is(s, d.tok + 1, Tok::Less) && !tok_is(s, d.tok - 1, Tok::ColonColon)) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::UnknownTypeName);
        if (specializes_nothing(s, decl)) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecializesNothing);
        return check_bases(s, decl);
    }
    if (d.kind == DeclKind::UsingDirective && !p->lang_c && d.scope != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class) {
        return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::UsingNamespaceDeclaration);
    }
    // ("using name;": a using-declaration names a member of a namespace or a class by its qualified name.)
    if (d.kind == DeclKind::UsingDecl && !p->lang_c && d.tok > 0 && (kw_at(s, d.tok - 1) == Kw::using_ || tok_is(s, d.tok - 1, Tok::Comma)) &&
        (tok_is(s, d.tok + 1, Tok::Semi) || tok_is(s, d.tok + 1, Tok::Comma) ||
         // ("using operator=;", "using operator();")
         (kw_at(s, d.tok) == Kw::operator_ && (tok_is(s, d.tok + 2, Tok::Semi) || (tok_is(s, d.tok + 3, Tok::Semi) && (tok_is(s, d.tok + 1, Tok::LParen) || tok_is(s, d.tok + 1, Tok::LSquare))))))) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::UnqualifiedUsing);
    }
    if (d.kind == DeclKind::FunctionTemplate && !p->lang_c) return check_member_template_again(s, decl);
    // ("template <int int>": a parameter's type is written as any is.)
    if (d.kind == DeclKind::TemplateValueParam && !p->lang_c) {
        const DeclSyntax* x = syntax_or_null(s, decl);
        if (x != nullptr && !specifiers_fit(s, decl, specifiers_of(s, *x))) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecifiersDoNotFit);
        return;
    }
    if (d.kind != DeclKind::Var && d.kind != DeclKind::Field && d.kind != DeclKind::Param && d.kind != DeclKind::Function && d.kind != DeclKind::Typedef) return;
    const DeclSyntax* found = syntax_or_null(s, decl);
    if (found == nullptr) return;
    const DeclSyntax x = *found;
    const Specifiers spec = specifiers_of(s, x);
    if (!specifiers_fit(s, decl, spec)) {
        // ("_Bool unsigned x;" in C is told at the words, check_written_forms.)
        for (u32 tok = x.spec_first; p->lang_c && (spec.words & (kSpecSigned | kSpecUnsigned)) && tok < x.spec_end; ++tok) {
            if (kw_at(s, tok) == Kw::bool_) return;
        }
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecifiersDoNotFit);
        return;
    }
    if (spec.words & kSpecTag) check_template_as_tag(s, decl, x);
    else check_template_without_arguments(s, decl, x);
    const bool in_class = d.scope != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class;
    if (in_class) check_member_again(s, decl);
    if (d.kind == DeclKind::Function && (x.extra & kSyntaxDeleted) && !p->lang_c) check_deleted_first(s, decl);
    // ("typedef D5 D6; D6::~D6() {}": a destructor is written with its class's own name.)
    if (d.kind == DeclKind::Function && d.name == kNameDestructor && !p->lang_c && d.tok > 0 && in_class) {
        const u32 named = tok_is(s, d.tok, Tok::Tilde) ? d.tok + 1 : d.tok;
        const u32 before = tok_is(s, d.tok, Tok::Tilde) ? d.tok - 1 : d.tok - 2;
        const u32 own = p->decls.data[p->scopes.data[d.scope].owner].name;
        if (tok_is(s, before, Tok::ColonColon) && tok_at(s, named).kind == Tok::Identifier && own != 0 && own < kNameSpecial && tok_at(s, named).ident != own) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecialFunctionForm);
        }
    }
    if (in_class && d.kind == DeclKind::Function && !p->lang_c) check_override_without_base(s, decl, x);
    if (in_class && d.kind == DeclKind::Function && !p->lang_c && ((x.extra & kSyntaxOverride) || (d.name < names.count && names.virtuals[d.name]))) check_templated_override_return(s, decl, x);
    // (A constructor and a template are never virtual: "A() override {}", "template <class T> void f() override;".)
    if (d.kind == DeclKind::Function && !p->lang_c && (x.extra & (kSyntaxOverride | kSyntaxFinal)) && !(d.flags & kDeclFriend) && (d.name == kNameConstructor || (d.flags & kDeclTemplated))) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NotVirtual);
    }
    if (d.kind == DeclKind::Field && x.extra != 0) check_bit_field(s, decl, x);
    if (in_class && d.name == kNameConstructor && !p->lang_c &&
        ((p->scopes.data[d.scope].flags & kScopeTemplated) || (p->decls.data[p->scopes.data[d.scope].owner].flags & kDeclSpecialization)) &&
        copies_by_value_in_template(s, decl)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecialFunctionForm);
        return;
    }
    // ("template <class T> S(const T&) = default;": a template is no special member and no comparison.)
    if (d.kind == DeclKind::Function && (x.extra & kSyntaxDefaulted) && !p->lang_c && d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DefaultedForm);
    }
    // ("template<> void foo<int>(int) = default;": no function of a template is one that may be written for us.)
    if (d.kind == DeclKind::Function && (x.extra & kSyntaxDefaulted) && !p->lang_c && (d.flags & kDeclSpecialization) && !may_be_defaulted(d.name)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DefaultedForm);
    }
    // ("template<class T> void operator delete(void*);": a template of these needs a parameter more to be told from the usual one.)
    if (d.kind == DeclKind::Function && !p->lang_c && d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate &&
        (d.name == kNameOperatorNew || d.name == kNameOperatorNewArray || d.name == kNameOperatorDelete || d.name == kNameOperatorDeleteArray) && params_written(s, decl) < 2) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecialFunctionForm);
    }
    // ("auto operator delete(void*) {}": what these return is written, [basic.stc.dynamic].)
    if (d.kind == DeclKind::Function && !p->lang_c && (d.name == kNameOperatorNew || d.name == kNameOperatorNewArray || d.name == kNameOperatorDelete || d.name == kNameOperatorDeleteArray) &&
        has_specifier(s, decl, Kw::auto_)) {
        // (Not where it is written after the parameters, "auto operator new(size_t) -> void*".)
        u32 arrow = d.tok;
        while (arrow < x.decl_end && !tok_is(s, arrow, Tok::Arrow)) ++arrow;
        if (arrow >= x.decl_end) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecialFunctionForm);
    }
    if (!p->lang_c && d.kind == DeclKind::Var && in_class) check_templated_static_value(s, decl, spec);
    if (!p->lang_c && (d.kind == DeclKind::Var || d.kind == DeclKind::Field) && in_class) check_templated_void_object(s, decl);
    if ((d.flags & (kDeclTemplated | kDeclSpecialization)) || (d.scope != 0 && (p->scopes.data[d.scope].flags & kScopeTemplated)) || decl_is_dependent(s, decl)) {
        // (Where a default is written and where not does not depend on the template's parameters.)
        if (d.kind == DeclKind::Function && !p->lang_c && !(d.flags & kDeclSpecialization)) {
            const u32 bare = parameter_without_default(s, decl);
            if (bare != 0) sema_report(s, p->decls.data[bare].tok, DiagSeverity::Error, DiagCode::DefaultArgumentMissing);
        }
        return;
    }
    if (d.kind == DeclKind::Param && !param_checked_alone(s, decl)) return;
    const bool plain = (d.kind == DeclKind::Function || d.kind == DeclKind::Field) && plainly_right(s, d, x, spec, names);
    if (!plain) {
        check_type_of(s, decl, spec);
    } else if (const u32 bare = d.kind == DeclKind::Function && !p->lang_c ? parameter_without_default(s, decl) : 0; bare != 0) {
        sema_report(s, p->decls.data[bare].tok, DiagSeverity::Error, DiagCode::DefaultArgumentMissing);
    }
    if (p->lang_c) return;
    if (d.kind == DeclKind::Var && in_class && d.parent == p->scopes.data[d.scope].owner) check_static_member_value(s, decl, spec);
    if (d.kind == DeclKind::Function) {
        if (!plain) check_function_form(s, decl, x, spec);
        // (One that says "override", "final" or "= 0" is wrong where it overrides nothing.)
        if (d.name >= names.count || names.virtuals[d.name] || (x.extra & (kSyntaxPure | kSyntaxOverride | kSyntaxFinal))) check_virtual_function(s, decl, x);
    }
}

}  // namespace

void check_name_qualified_by_template(Sema* s, u32 first, u32 last, u32 scope) {
    for (u32 t = first; t < last; ++t) {
        if (is_bare_template_name(s, t, scope, true)) return sema_report(s, t, DiagSeverity::Error, DiagCode::TemplateArgumentsNeeded);
    }
}

void check_type_names_template(Sema* s, u32 first, u32 end, u32 scope) {
    for (u32 t = first; t < end; ++t) {
        if (tok_is(s, t, Tok::LParen) || tok_is(s, t, Tok::Less)) return;  // ("sizeof(decltype(...))", "sizeof(A<int>)")
        if (is_bare_template_name(s, t, scope)) return sema_report(s, t, DiagSeverity::Error, DiagCode::TemplateArgumentsNeeded);
    }
}


// The member `fn` of a class template, one of Sema::virtual_asked, in the class's instance `inst`.
void check_instance_override(Sema* s, u32 fn, u32 inst) {
    const u32 cls = s->p->decls.data[fn].parent;
    if (overrides_nothing(s, cls, inst, Entity{fn, inst})) return report_overrides_nothing(s, fn, cls, inst);
    // (And one that overrides a "final" function, or returns another number or nothing: of classes, not looked into here.)
    Temp temp = temp_begin(&s->scratch);
    Array<Entity> overridden = {};
    overridden.init(&s->scratch);
    bool unknown = false;
    find_overridden(s, cls, inst, Entity{fn, inst}, &overridden, &unknown, 0);
    DiagCode code = DiagCode::None;
    for (u32 i = 0; i < overridden.count && !unknown && code == DiagCode::None; ++i) {
        const Entity base = overridden.data[i];
        const DeclSyntax* bx = syntax_or_null(s, base.decl);
        if (bx != nullptr && (bx->extra & kSyntaxFinal)) code = DiagCode::OverridesFinal;
        const QualType mine = decl_type(s, fn, inst);
        const QualType theirs = decl_type(s, base.decl, base.inst);
        if (code != DiagCode::None || s->p->decls.data[fn].name == kNameDestructor || mine == 0 || theirs == 0 || is_unresolved(s, mine) || is_unresolved(s, theirs)) continue;
        const QualType a = canonical(s, canonical_type(s, mine).a);
        const QualType b = canonical(s, canonical_type(s, theirs).a);
        if (a != b && !is_unresolved(s, a) && !is_unresolved(s, b) && canonical_type(s, a).kind == TypeKind::Builtin && canonical_type(s, b).kind == TypeKind::Builtin) code = DiagCode::OverridesOtherReturn;
    }
    temp_end(temp);
    if (code != DiagCode::None) sema_report(s, s->p->decls.data[fn].tok, DiagSeverity::Error, code);
}

// Whether `type`, as a declaration writes it, is one that cannot be: an array of references, of functions, of void or of arrays with no
// bound, a pointer to a reference, a reference to void, a function that returns an array or a function. (What a typedef names is looked at
// where the typedef is declared.)
bool cannot_be_formed(Sema* s, QualType type) {
    for (u32 steps = 0; steps < 64 && type != 0 && !is_unresolved(s, type); ++steps) {
        const Type t = type_of(s, type);
        const bool holds = t.kind == TypeKind::Pointer || t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef || t.kind == TypeKind::Array || t.kind == TypeKind::Function;
        if (!holds || t.a == 0 || is_unresolved(s, t.a)) return false;
        const Type inner = canonical_type(s, t.a);
        switch (t.kind) {
            case TypeKind::Pointer: if (is_reference(inner)) return true; break;
            case TypeKind::Array: if (is_reference(inner) || is_void(inner) || inner.kind == TypeKind::Function || (inner.kind == TypeKind::Array && (inner.flags & kTypeIncomplete))) return true; break;
            case TypeKind::Function: if (inner.kind == TypeKind::Array || inner.kind == TypeKind::Function) return true; break;
            default: if (is_void(inner)) return true; break;
        }
        type = t.a;
    }
    return false;
}

void check_declared(Sema* s) {
    const Parser* p = s->p;
    Temp temp = temp_begin(&s->scratch);
    OddNames names = {};
    names.count = strtab_count(&s->p->pp->session->idents);
    names.odd = push_array_zero<u8>(&s->scratch, names.count);
    names.first = push_array_zero<u32>(&s->scratch, names.count);
    names.next = push_array<u32>(&s->scratch, p->typedefs.count);
    for (u32 i = 0; i < p->typedefs.count; ++i) {
        const u32 name = p->decls.data[p->typedefs.data[i]].name;
        if (name >= names.count) continue;
        names.next[i] = names.first[name];
        names.first[name] = i + 1;
    }
    u8* virtuals = push_array_zero<u8>(&s->scratch, names.count);
    for (u32 name : p->virtual_names) {
        if (name < names.count) virtuals[name] = 1;
    }
    names.virtuals = virtuals;
    const u32 begin = checks_begin(s);
    StrId main_name = {};
    if (strtab_find(&p->pp->session->idents, str_lit("main"), &main_name) && main_name.value < names.count) names.odd[main_name.value] = kOddOther;  // (its form is told by its type)
    // (The compiler's and the system's own headers are taken as right, where not everything is to be checked.)
    u32 near = 0;
    for (u32 decl = begin; decl < p->decls.count; ++decl) {
        if (s->options.source_files_only && pp_in_system_header(p->pp, p->toks.data[p->decls.data[decl].tok].loc, &near)) continue;
        check_one(s, decl, names);
    }
    temp_end(temp);
}

}  // namespace uc
