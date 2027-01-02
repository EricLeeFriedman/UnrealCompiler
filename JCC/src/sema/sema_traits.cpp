// The compiler's type traits: __is_enum(T), __is_base_of(B, D), __is_trivially_copyable(T) and
// the rest, as constants.
//
// The ones that ask what kind of type something is are answered from the type. The ones that
// ask about a class's special member functions (is it trivial, is it a POD) are answered from
// the class's declarations, following clang's CXXRecordDecl; those that need overload resolution
// (is this constructible from that) are answered only for the cases that need none. Where the
// answer is not known the trait fails with Why::Trait, and whatever needed it is not laid out:
// a wrong answer would pick the wrong specialization.
#include "sema/sema_internal.h"

namespace uc {

// How deep classes that hold classes are followed: std::variant keeps its alternatives one within another, a level for each.
constexpr u32 kClassDepth = 300;

// The concept that `decl` names: itself, or the concept a using-declaration brings in ("using
// std::derived_from;"). 0 when it names no concept.
u32 named_concept(const Parser* p, u32 decl) {
    for (u32 steps = 0; decl != 0 && steps < 8; ++steps) {
        const Decl& d = p->decls.data[decl];
        if (d.kind == DeclKind::Concept) return decl;
        if (d.kind != DeclKind::UsingDecl) return 0;
        decl = d.target;
    }
    return 0;
}

// Whether function `fn` is declared not to throw: 1 for "noexcept" or "noexcept(true)", 0 for
// neither (or "noexcept(false)"), -1 for a condition not read here.
int declared_noexcept(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return -1;
    u32 tok = p->decls.data[fn].tok;
    while (tok < sx->decl_end && !tok_is(s, tok, Tok::LParen)) ++tok;
    if (tok >= sx->decl_end) return -1;
    u32 after = skip_group(s, tok, sx->decl_end);
    if (after == 0) return -1;
    for (u32 t = after; t < sx->decl_end; ++t) {
        if (kw_at(s, t) != Kw::noexcept_) continue;
        if (!tok_is(s, t + 1, Tok::LParen)) return 1;
        if (tok_is(s, t + 3, Tok::RParen) && kw_at(s, t + 2) == Kw::true_) return 1;
        if (tok_is(s, t + 3, Tok::RParen) && kw_at(s, t + 2) == Kw::false_) return 0;
        return -1;
    }
    return 0;
}

// Whether function `fn` says it does not throw in a way that "noexcept(f())" counts but that is not a
// noexcept function: "throw()" and "__attribute__((nothrow))", "__declspec(nothrow)", "[[gnu::nothrow]]"
// (on the Microsoft ABI nothing enforces these, so no code is made for them).
bool declared_nothrow_spec(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return false;
    // (The attributes are before its type too, "__declspec(nothrow) int f();", or after it. Any other group is passed over: "nothrow"
    // is an ordinary name there, "enable_if_t<T::nothrow> f();", "f() noexcept(N == nothrow::yes)".)
    bool says = false;
    u32 from = sx->spec_first != 0 && sx->spec_first < sx->decl_first ? sx->spec_first : sx->decl_first;
    if (sx->spec_first == 0 && sx->decl_first < 32) {
        // (Not said of the translation unit's first declaration, whose first token is number 0.)
        u32 t = 0;
        while (t < sx->decl_first && !tok_is(s, t, Tok::Semi) && !tok_is(s, t, Tok::LBrace) && !tok_is(s, t, Tok::RBrace)) ++t;
        if (t == sx->decl_first) from = 0;
    }
    for (u32 t = from; t < sx->decl_end; ++t) {
        const Kw kw = kw_at(s, t);
        const bool attribute = kw == Kw::declspec || kw == Kw::attribute;
        const u32 open = attribute ? t + 1 : t;
        if (!tok_is(s, open, Tok::LParen) && !tok_is(s, open, Tok::LSquare)) continue;
        const u32 end = skip_group(s, open, sx->decl_end);
        if (end <= open) break;
        if (attribute || (tok_is(s, open, Tok::LSquare) && tok_is(s, open + 1, Tok::LSquare))) {
            for (u32 a = open; a < end; ++a) {
                const PpToken& at = tok_at(s, a);
                if (at.kind == Tok::Identifier && (str_eq(ident_text(s, at.ident), str_lit("nothrow")) || str_eq(ident_text(s, at.ident), str_lit("__nothrow__")))) says = true;
            }
        }
        t = end - 1;
    }
    u32 tok = p->decls.data[fn].tok;
    while (tok < sx->decl_end && !tok_is(s, tok, Tok::LParen)) ++tok;
    u32 after = tok < sx->decl_end ? skip_group(s, tok, sx->decl_end) : 0;
    for (u32 t = after; t != 0 && t + 2 < sx->decl_end; ++t) {
        if (kw_at(s, t) == Kw::throw_) return tok_is(s, t + 1, Tok::LParen) && tok_is(s, t + 2, Tok::RParen);
        if (kw_at(s, t) == Kw::noexcept_) return false;  // (Beside a noexcept the attribute says nothing: "noexcept(false)" may throw.)
    }
    return says;
}

bool declared_throws_nothing(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return false;
    u32 tok = p->decls.data[fn].tok;
    while (tok < sx->decl_end && !tok_is(s, tok, Tok::LParen)) ++tok;
    u32 after = tok < sx->decl_end ? skip_group(s, tok, sx->decl_end) : 0;
    for (u32 t = after; t != 0 && t + 2 < sx->decl_end; ++t) {
        if (kw_at(s, t) == Kw::throw_) return tok_is(s, t + 1, Tok::LParen) && tok_is(s, t + 2, Tok::RParen);
    }
    return false;
}

bool declared_may_throw(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return false;
    u32 tok = p->decls.data[fn].tok;
    while (tok < sx->decl_end && !tok_is(s, tok, Tok::LParen)) ++tok;
    u32 after = tok < sx->decl_end ? skip_group(s, tok, sx->decl_end) : 0;
    for (u32 t = after; t != 0 && t + 3 < sx->decl_end; ++t) {
        if (kw_at(s, t) == Kw::noexcept_) return tok_is(s, t + 1, Tok::LParen) && kw_at(s, t + 2) == Kw::false_ && tok_is(s, t + 3, Tok::RParen);
        if (kw_at(s, t) == Kw::throw_ && tok_is(s, t + 1, Tok::LParen)) return !tok_is(s, t + 2, Tok::RParen);  // ("throw(...)", or a list of types.)
    }
    return false;
}

// Whether the "new" or "delete" at `node` is written "::new": the allocation functions of the class are not looked at.
bool allocation_is_global(const Sema* s, u32 node) {
    const u32 tok = s->p->nodes.data[node].tok;
    return tok != 0 && tok_is(s, tok - 1, Tok::ColonColon);
}

u32 noexcept_condition(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return 0;
    u32 tok = p->decls.data[fn].tok;
    while (tok < sx->decl_end && !tok_is(s, tok, Tok::LParen)) ++tok;
    u32 after = tok < sx->decl_end ? skip_group(s, tok, sx->decl_end) : 0;
    for (u32 t = after; t != 0 && t < sx->decl_end; ++t) {
        if (kw_at(s, t) != Kw::noexcept_) continue;
        const u32* kept = p->noexcepts.find(t);
        return kept != nullptr ? *kept : 0;
    }
    return 0;
}

// Whether function `fn`, in instance `inst`, is declared not to throw: as declared_noexcept, with
// a "noexcept(condition)" told by the condition, in that instance, where it has a value.
int noexcept_in(Sema* s, u32 fn, u32 inst) {
    int declared = declared_noexcept(s, fn);
    if (declared >= 0) return declared;
    u32 condition = noexcept_condition(s, fn);
    if (condition == 0 || unevaluated_too_deep(s)) return -1;
    Value value = {};
    Why why = Why::None;
    if (!eval_noexcept(s, condition, Env{inst, fn}, &value, &why)) return -1;
    return value.bits != 0 ? 1 : 0;
}

// The same as a noexcept operand and the "nothrow" traits count it: "throw()" and "__declspec(nothrow)" say so too.
static int nothrow_in(Sema* s, u32 fn, u32 inst) {
    const int declared = noexcept_in(s, fn, inst);
    return declared == 0 && declared_nothrow_spec(s, fn) ? 1 : declared;
}

static bool implicit_copy_deleted(Sema* s, u32 decl, u32 inst);

// Whether class `cls` has a base or a member whose only constructors from its own class take a
// non-const reference: a move constructor it defaults is then deleted.
static bool base_lets_derived(Sema* s, QualType base, QualType source, bool assign);
static bool holds_what_never_moves(Sema* s, Entity cls);

// What a class declares that bears on how an object of its own is moved.
struct MoveDeclared {
    bool copy_or_move_ctor;  // a constructor taking the class by reference, or a constructor template
    bool anything;           // one of those, an operator= or a destructor: it is not given the plain ones
    bool no_move;            // a copy or move constructor (never a template, [class.copy.ctor]/5), an operator= or a destructor: it is given no move
    bool hidden_ctor;        // a copy or move constructor that is private or protected
    bool hidden_assign;      // such an operator=
    bool nobodys;            // one of these is private, in a class with no friend and no class in it
};

static bool move_declared(Sema* s, u32 decl, u32 inst, MoveDeclared* out);

// Whether a base or a member of the class defined at `def` is of a class that declares a constructor template.
static bool holds_constructor_template(Sema* s, u32 def, u32 inst);
static bool declares_constructor_template(Sema* s, Entity cls);

// Whether the default constructor that class `cls` declares is private or protected, and the class `user` may not use it for a member.
static bool default_hidden(Sema* s, Entity cls, u32 user, bool as_base = false);
static bool default_ambiguous(Sema* s, Entity cls);

// What a class declares of one of the four that copy and move it.
enum class Special : u8 { NotDeclared, Defaulted, Written, Deleted };

// The four of a class, each constructor then assignment.
struct OwnSpecials {
    Special copy[2];
    Special move[2];
    bool by_template[2];  // a template may be chosen for an object of the class
    bool destructor;      // it declares one
    bool by_value[2];     // what makes it odd is one that takes a C, "C& operator=(C)"
    bool odd[2];          // one takes something else than "const C&" or "C&&", is not public, or has a requires-clause
};

static bool own_specials(Sema* s, Entity cls, OwnSpecials* out);
static bool class_mentions_volatile(Sema* s, u32 def);

namespace {
static bool chosen_deleted(Sema* s, u32 fn);
static bool own_member_keeps_value(Sema* s, Entity cls);

enum class Trait : u32 {
    None,
    IsVoid,
    IsIntegral,
    IsFloatingPoint,
    IsArithmetic,
    IsFundamental,
    IsPointer,
    IsLValueReference,
    IsRValueReference,
    IsReference,
    IsArray,
    IsBoundedArray,
    IsUnboundedArray,
    IsFunction,
    IsMemberPointer,
    IsMemberObjectPointer,
    IsMemberFunctionPointer,
    IsEnum,
    IsScopedEnum,
    IsUnion,
    IsClass,
    IsConst,
    IsVolatile,
    IsSigned,
    IsUnsigned,
    IsObject,
    IsScalar,
    IsCompound,
    IsNullPointer,
    IsSame,
    IsBaseOf,
    IsEmpty,
    IsPolymorphic,
    IsFinal,
    IsAbstract,
    IsTriviallyDestructible,
    HasTrivialDestructor,
    IsTriviallyCopyable,
    IsTrivial,
    IsPod,
    IsStandardLayout,
    HasTrivialConstructor,
    HasTrivialCopy,
    HasTrivialAssign,
    IsTriviallyConstructible,
    IsConstructible,
    IsNothrowConstructible,
    IsConvertibleTo,
    IsDestructible,
    IsNothrowDestructible,
    HasVirtualDestructor,
    IsTriviallyAssignable,
    IsAssignable,
    IsNothrowAssignable,
    IsCompleteType,
    IsBitwiseCloneable,
    IsLiteral,
    IsAggregate,
    HasUniqueObjectRepresentations,
    IsTriviallyEqualityComparable,
    ReferenceConstructsFromTemporary,
    ReferenceConvertsFromTemporary,
    ReferenceBindsToTemporary,
    IsNothrowConvertibleTo,
    IsLayoutCompatible,
    IsPointerInterconvertibleBaseOf,
    IsVirtualBaseOf,
    IsImplicitLifetime,
    IsReferenceable,
    IsInterfaceClass,
    HasTrivialMoveConstructor,
    HasTrivialMoveAssign,
    HasNothrowConstructor,
    HasNothrowCopy,
    HasNothrowAssign,
    IsTriviallyRelocatable,
    ArrayRank,
    ArrayExtent,  // a size_t
    IsLvalueExpr,
    IsRvalueExpr,  // of an expression
};

struct TraitName {
    const char* text;
    Trait trait;
};

const TraitName kTraits[] = {
    {"__is_void", Trait::IsVoid},
    {"__is_integral", Trait::IsIntegral},
    {"__is_floating_point", Trait::IsFloatingPoint},
    {"__is_arithmetic", Trait::IsArithmetic},
    {"__is_fundamental", Trait::IsFundamental},
    {"__is_pointer", Trait::IsPointer},
    {"__is_lvalue_reference", Trait::IsLValueReference},
    {"__is_rvalue_reference", Trait::IsRValueReference},
    {"__is_reference", Trait::IsReference},
    {"__is_array", Trait::IsArray},
    {"__is_bounded_array", Trait::IsBoundedArray},
    {"__is_unbounded_array", Trait::IsUnboundedArray},
    {"__is_function", Trait::IsFunction},
    {"__is_member_pointer", Trait::IsMemberPointer},
    {"__is_member_object_pointer", Trait::IsMemberObjectPointer},
    {"__is_member_function_pointer", Trait::IsMemberFunctionPointer},
    {"__is_enum", Trait::IsEnum},
    {"__is_scoped_enum", Trait::IsScopedEnum},
    {"__is_union", Trait::IsUnion},
    {"__is_class", Trait::IsClass},
    {"__is_const", Trait::IsConst},
    {"__is_volatile", Trait::IsVolatile},
    {"__is_signed", Trait::IsSigned},
    {"__is_unsigned", Trait::IsUnsigned},
    {"__is_object", Trait::IsObject},
    {"__is_scalar", Trait::IsScalar},
    {"__is_compound", Trait::IsCompound},
    {"__is_nullptr", Trait::IsNullPointer},
    {"__is_same", Trait::IsSame},
    {"__is_same_as", Trait::IsSame},
    {"__is_base_of", Trait::IsBaseOf},
    {"__is_layout_compatible", Trait::IsLayoutCompatible},
    {"__is_pointer_interconvertible_base_of", Trait::IsPointerInterconvertibleBaseOf},
    {"__is_empty", Trait::IsEmpty},
    {"__is_polymorphic", Trait::IsPolymorphic},
    {"__is_final", Trait::IsFinal},
    {"__is_sealed", Trait::IsFinal},
    {"__is_abstract", Trait::IsAbstract},
    {"__is_trivially_destructible", Trait::IsTriviallyDestructible},
    {"__has_trivial_destructor", Trait::HasTrivialDestructor},
    {"__is_trivially_copyable", Trait::IsTriviallyCopyable},
    {"__is_trivial", Trait::IsTrivial},
    {"__is_pod", Trait::IsPod},
    {"__is_standard_layout", Trait::IsStandardLayout},
    {"__has_trivial_constructor", Trait::HasTrivialConstructor},
    {"__has_trivial_copy", Trait::HasTrivialCopy},
    {"__has_trivial_assign", Trait::HasTrivialAssign},
    {"__is_trivially_constructible", Trait::IsTriviallyConstructible},
    {"__is_constructible", Trait::IsConstructible},
    {"__is_nothrow_constructible", Trait::IsNothrowConstructible},
    {"__is_convertible_to", Trait::IsConvertibleTo},
    {"__is_convertible", Trait::IsConvertibleTo},
    {"__is_nothrow_convertible", Trait::IsNothrowConvertibleTo},
    {"__is_destructible", Trait::IsDestructible},
    {"__is_nothrow_destructible", Trait::IsNothrowDestructible},
    {"__has_virtual_destructor", Trait::HasVirtualDestructor},
    {"__is_trivially_assignable", Trait::IsTriviallyAssignable},
    {"__is_assignable", Trait::IsAssignable},
    {"__is_nothrow_assignable", Trait::IsNothrowAssignable},
    {"__is_complete_type", Trait::IsCompleteType},
    {"__is_bitwise_cloneable", Trait::IsBitwiseCloneable},
    {"__is_referenceable", Trait::IsReferenceable},
    {"__is_interface_class", Trait::IsInterfaceClass},
    {"__has_trivial_move_constructor", Trait::HasTrivialMoveConstructor},
    {"__has_trivial_move_assign", Trait::HasTrivialMoveAssign},
    {"__has_nothrow_constructor", Trait::HasNothrowConstructor},
    {"__has_nothrow_copy", Trait::HasNothrowCopy},
    {"__has_nothrow_assign", Trait::HasNothrowAssign},
    {"__array_rank", Trait::ArrayRank},
    {"__array_extent", Trait::ArrayExtent},
    {"__is_lvalue_expr", Trait::IsLvalueExpr},
    {"__is_rvalue_expr", Trait::IsRvalueExpr},
    {"__is_literal", Trait::IsLiteral},
    {"__is_literal_type", Trait::IsLiteral},
    {"__is_aggregate", Trait::IsAggregate},
    {"__is_virtual_base_of", Trait::IsVirtualBaseOf},
    {"__builtin_is_virtual_base_of", Trait::IsVirtualBaseOf},
    {"__is_implicit_lifetime", Trait::IsImplicitLifetime},
    {"__builtin_is_implicit_lifetime", Trait::IsImplicitLifetime},
    {"__has_unique_object_representations", Trait::HasUniqueObjectRepresentations},
    {"__is_trivially_equality_comparable", Trait::IsTriviallyEqualityComparable},
    {"__is_trivially_relocatable", Trait::IsTriviallyRelocatable},
    {"__reference_constructs_from_temporary", Trait::ReferenceConstructsFromTemporary},
    {"__reference_binds_to_temporary", Trait::ReferenceBindsToTemporary},
    {"__reference_converts_from_temporary", Trait::ReferenceConvertsFromTemporary},
};

Trait trait_of(Sema* s, u32 ident) {
    if (const u32* known = s->trait_ids.find(ident)) return static_cast<Trait>(*known);
    Str text = ident_text(s, ident);
    Trait found = Trait::None;
    for (const TraitName& one : kTraits) {
        if (str_eq(text, str_from_cstr(one.text))) found = one.trait;
    }
    s->trait_ids.put(ident, static_cast<u32>(found));
    return found;
}

// ---- what a class's special member functions are --------------------------------------------

enum : u32 {
    kClassUnknown = 1 << 0,              // something about it could not be decided
    kClassUserCtor = 1 << 1,             // a constructor is declared
    kClassDefaultCtor = 1 << 2,          // a default constructor is declared
    kClassNonTrivialDefault = 1 << 3,
    kClassNonTrivialCopy = 1 << 4,
    kClassNonTrivialMove = 1 << 5,
    kClassNonTrivialCopyAssign = 1 << 6,
    kClassNonTrivialMoveAssign = 1 << 7,
    kClassNonTrivialDtor = 1 << 8,
    kClassDeletedDtor = 1 << 9,
    kClassVirtualDtor = 1 << 10,
    kClassPolymorphic = 1 << 11,
    kClassVirtualBases = 1 << 12,
    kClassPure = 1 << 13,                // declares a pure virtual function
    kClassFinal = 1 << 14,
    kClassNotStandardLayout = 1 << 15,
    kClassHasFields = 1 << 16,           // it or a base has a non-static data member
    kClassDeletedDefault = 1 << 17,      // the default constructor is deleted, or may be
    kClassReferenceOrConst = 1 << 18,    // a reference member, or a const one with no initializer
    kClassDeletedCopy = 1 << 19,
    kClassPureInBase = 1 << 20,          // a base declares a pure virtual function
    kClassPrivateDtor = 1 << 21,         // its destructor is declared private
    kClassProtectedDtor = 1 << 22,       // its destructor is declared protected
    kClassThrowingDtor = 1 << 23,        // its destructor, or a member's or base's, is noexcept(false)
    kClassThrowingCopy = 1 << 24,        // it, a member or a base declares a copy constructor that may throw
    kClassMoveNoCopy = 1 << 25,          // it declares a move constructor or assignment and no copy
                                         // constructor: the copy it would be given is deleted
    kClassMoveNoCopyAssign = 1 << 26,    // ... and no copy assignment: the one it would be given is deleted
    kClassMoveCtorOnly = 1 << 27,        // ... a move constructor and no assignment: none takes an rvalue either
    kClassDefaultedMove = 1 << 28,       // it declares its move constructor "= default" (not inherited)
    kClassDefaultedMoveAssign = 1 << 29, // ... its move assignment "= default"
    kClassDeletedCopyAssign = 1 << 30,   // its copy assignment is declared "= delete"
    kClassCopyNonConst = 1u << 31,       // its copy constructors all take a non-const reference, "T(T&)"
};

// Whether an object of a class of these facts, made in an expression, may throw when it ends: a trivial destructor is not called,
// "~D() noexcept(false) = default;".
static bool throws_when_ended(const Sema* s, u32 facts) { return !s->ending_ignored && (facts & kClassThrowingDtor) != 0 && (facts & kClassNonTrivialDtor) != 0; }

// DeclInfo::reserved of a class that declares a copy constructor for an object that is const beside one for an object that is not, "B(const
// B&) = default; B(B&) {}": what its facts say of its copies is of the second alone. What holds a B copies it as a const one.
enum : u8 {
    kConstCopyTrivial = 1,     // the first is trivial
    kConstCopyQuiet = 2,       // ... is not declared to be one that may throw
    kConstCopyDeleted = 4,     // ... is deleted, as a base's or member's is
    kConstAssignTrivial = 8,   // the same of its copy assignments, "B& operator=(const B&) = default; B& operator=(B&) {}": the first is trivial
    kConstAssignDeleted = 16,  // ... is deleted, as a base's or member's is
    // (Of any class: no one else may call its copy constructor, "class A { A(const A&) = default; };", or only a class derived from it.)
    kCopyPrivate = 32,
    kCopyProtected = 64,
    kObjectMade = 128,  // (of any class: what an object of it uses was asked for, first_object)
};

const u32 kClassInherited = kClassUnknown | kClassNonTrivialDefault | kClassNonTrivialCopy | kClassNonTrivialMove |
                            kClassNonTrivialCopyAssign | kClassNonTrivialMoveAssign | kClassNonTrivialDtor | kClassDeletedDtor |
                            kClassDeletedDefault | kClassDeletedCopy | kClassDeletedCopyAssign | kClassThrowingDtor | kClassThrowingCopy;

bool class_facts(Sema* s, u32 decl, u32 inst, u32* out, Why* why, u32 depth);

// The facts `facts` of class `cls` as they are where a const object of it is assigned.
static u32 facts_assigned_const(Sema* s, Entity cls, u32 facts) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!(facts & kClassNonTrivialCopyAssign) || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return facts;
    const u8 first = info_of(s, def, env)->reserved;
    if (first & kConstAssignDeleted) facts |= kClassDeletedCopyAssign;
    return (first & kConstAssignTrivial) ? facts & ~kClassNonTrivialCopyAssign : facts;
}

// Whether class `cls` declares a template named `name`, a constructor or its operator=, whose first parameter is a reference, or with `rvalue`
// "U&&" or "X<U>&&": the only ones that take an object about to end better than a copy, "const C&", does.
static bool template_by_reference(Sema* s, Entity cls, u32 name, bool rvalue = false) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.name != name || d.kind != DeclKind::FunctionTemplate || (d.flags & kDeclFriend) || d.target == 0) continue;
        u32 param = p->decls.data[d.target].first_child;
        while (param != 0 && p->decls.data[param].kind != DeclKind::Param) param = p->decls.data[param].next;
        const DeclSyntax* sx = param != 0 ? syntax_or_null(s, param) : nullptr;
        if (sx == nullptr) continue;
        for (u32 t = sx->spec_first; t < sx->decl_end; ++t) {
            if (tok_is(s, t, Tok::AmpAmp) || (!rvalue && tok_is(s, t, Tok::Amp))) return true;
        }
    }
    return false;
}

// Whether an object of class `cls` about to end is taken by a constructor template of it, "template <class U> B(U&&)", or with `assign` by
// such an operator=: where it declares a copy, and so is given no move that would take it as well, `of_const`, the object is const, or `no_move`:
// the one it is given is deleted. Not by one that what holds the object, or with `as_base` is derived from its class, may not use: the move of that
// is deleted then, and it is copied.
static bool template_takes_ending(Sema* s, Entity cls, bool assign, bool of_const, bool no_move, bool as_base) {
    const QualType self = type_record(s, cls.decl, cls.inst);
    if (!template_by_reference(s, cls, assign ? kNameOperatorTok + static_cast<u32>(Tok::Equal) : u32{kNameConstructor}, true)) return false;
    MoveDeclared declared = {};
    if (!of_const && !no_move && (!move_declared(s, cls.decl, cls.inst, &declared) || !declared.no_move)) return false;
    Expr operands[2] = {};
    operands[0].type = operands[1].type = self;
    operands[0].category = kLvalue;
    operands[1].category = kXvalue;
    if (of_const) operands[1].type |= kQualConst;
    const OverloadResult r = assign ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false) : resolve_constructor(s, self, &operands[1], 1, false, false);
    if (r.kind != Overload::Chosen || r.implicit != kImplicitNone || r.decl == 0 || s->p->decls.data[s->p->decls.data[r.decl].parent].kind != DeclKind::FunctionTemplate) return false;
    const u8 access = s->p->decls.data[r.decl].reserved & kDeclAccessMask;
    // (Where the one it is given is deleted for a const member, that one counts all the same.)
    if (!no_move && (chosen_deleted(s, r.decl) || access == kDeclPrivate || (access == kDeclProtected && !as_base))) return false;
    // (A base's operator= is hidden by the one the class has.)
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    return class_pattern(s, cls.decl, cls.inst, &def, &env, &why) && s->p->decls.data[s->p->decls.data[r.decl].parent].parent == def;
}

// What copying and assigning a mutable member of class `cls`, which is no const object, adds to the facts of what holds it: by a template of the
// class, "template <class U> M(U&&)" or such an operator=, it is not trivial, and with one that is deleted or private there is none.
static u32 facts_of_mutable(Sema* s, Entity cls) {
    const u32 names[2] = {kNameConstructor, kNameOperatorTok + static_cast<u32>(Tok::Equal)};
    const QualType self = type_record(s, cls.decl, cls.inst);
    u32 facts = 0;
    for (u32 k = 0; k < 2; ++k) {
        if (!template_by_reference(s, cls, names[k])) continue;
        Expr operands[2] = {};
        operands[0].type = operands[1].type = self;
        operands[0].category = operands[1].category = kLvalue;
        if (k != 0) {
            // (The assignment it is given is better than a template of "const U&".)
            AssignmentTold told = AssignmentTold::Nothing;
            const OverloadResult with = assignment_with_implicit(s, operands, false, &told);
            if (told == AssignmentTold::All && with.kind == Overload::Chosen && with.implicit != kImplicitNone) continue;
        }
        const OverloadResult r =
            k != 0 ? resolve_operator(s, 0, names[k], operands, 2, false) : resolve_constructor(s, self, &operands[1], 1, false, false);
        if (r.kind != Overload::Chosen || r.implicit != kImplicitNone || r.decl == 0 ||
            s->p->decls.data[s->p->decls.data[r.decl].parent].kind != DeclKind::FunctionTemplate)
            continue;
        const u8 access = s->p->decls.data[r.decl].reserved & kDeclAccessMask;
        facts |= k != 0 ? kClassNonTrivialCopyAssign : kClassNonTrivialCopy;
        if (chosen_deleted(s, r.decl) || access == kDeclPrivate || access == kDeclProtected)
            facts |= k != 0 ? kClassDeletedCopyAssign : kClassDeletedCopy;
    }
    return facts;
}

// The facts `facts` of class `cls` as they are where a const object of it is copied, and one about to end moved, as what holds it does.
// (`const_part`: it holds a const one, which it moves as such. `as_base`: it is derived from the class.)
static u32 facts_from_const(Sema* s, Entity cls, u32 facts, bool const_part = false, bool as_base = false) {
    facts = facts_assigned_const(s, cls, facts);
    OwnSpecials own = {};
    // (The move a class is given is deleted where its destructor is, and counts for nothing.)
    if ((facts & kClassDeletedDtor) && (facts & kClassNonTrivialMove) && own_specials(s, cls, &own) && own.move[0] == Special::NotDeclared &&
        !own.odd[0])
        facts &= ~kClassNonTrivialMove;
    // (So with a move assignment a base's template made non-trivial, in a class that is left with none to choose: what holds it has a
    // deleted one, which is trivial, though clang says no of the class itself. "struct D : C0 { C0& m; };".)
    if ((facts & kClassDeletedCopyAssign) && (facts & kClassNonTrivialMoveAssign) && own_specials(s, cls, &own) &&
        own.move[1] == Special::NotDeclared && own.copy[1] == Special::NotDeclared && !own.odd[1] && own_member_keeps_value(s, cls))
        facts &= ~kClassNonTrivialMoveAssign;
    if ((facts & (kClassUserCtor | kClassNonTrivialMove)) == kClassUserCtor && template_takes_ending(s, cls, false, const_part, false, as_base))
        facts |= kClassNonTrivialMove;
    if (!(facts & kClassNonTrivialMoveAssign) && template_takes_ending(s, cls, true, false, (facts & kClassReferenceOrConst) != 0, as_base))
        facts |= kClassNonTrivialMoveAssign;
    if (!(facts & (kClassNonTrivialCopy | kClassThrowingCopy))) return facts;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return facts;
    const u8 first = info_of(s, def, env)->reserved;
    if (first & kConstCopyTrivial) facts &= ~kClassNonTrivialCopy;
    if (first & kConstCopyQuiet) facts &= ~kClassThrowingCopy;
    if (first & kConstCopyDeleted) facts |= kClassDeletedCopy;
    return facts;
}

// Whether class `user`, which holds one of class `cls` or is derived from it (`as_base`), may not call the copy constructor of that one, so
// that the copy it is given is deleted, [class.copy.ctor]/10. (class_facts of `cls` has been asked for.)
static bool copy_hidden(Sema* s, Entity cls, u32 user, bool as_base) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    const u32 hidden = info_of(s, def, env)->reserved & (as_base ? kCopyPrivate : kCopyPrivate | kCopyProtected);
    return hidden != 0 && !class_may_use(s, cls, user);
}

// Whether member `field` is a bit-field with no name, which is padding.
static bool unnamed_bit_field(Sema* s, u32 field) {
    bool bits = false;
    return s->p->decls.data[field].kind == DeclKind::Field && s->p->decls.data[field].name == 0 && (field_bit_width(s, field, 0, &bits), bits);
}

Type element_type(Sema* s, QualType t, u32* quals);

// Whether a member of the class's own is a reference, or const and no object of a class.
static bool own_member_keeps_value(Sema* s, Entity cls) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    for (u32 c = s->p->decls.data[def].first_child; c != 0; c = s->p->decls.data[c].next) {
        if (s->p->decls.data[c].kind != DeclKind::Field) continue;
        const QualType type = decl_type(s, c, env);
        if (type == 0 || is_unresolved(s, type)) continue;
        const TypeKind kind = canonical_type(s, type).kind;
        if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return true;
        u32 quals = 0;
        if (element_type(s, type, &quals).kind != TypeKind::Record && (quals & kQualConst)) return true;
    }
    return false;
}

// Whether an object of type `type`, a member's, is const, or an array whose elements are.
static bool const_throughout(Sema* s, QualType type) {
    u32 quals = 0;
    element_type(s, type, &quals);
    return (quals & kQualConst) != 0;
}

// A copy or move assignment operator a class declares whose requires-clause holds, and the facts
// it adds if it is eligible.
struct AssignSeen {
    u32 decl;
    u32 adds;
    QualType takes;  // its parameter's type
    bool constrained;
};
UC_ASSERT_PLAIN_DATA(AssignSeen);
const u32 kAssignsKept = 8;

}  // namespace

// Whether constructor `x` of instance `inst`, of type `type`, is not eligible, [class.prop]/1, [special]/6: another of the class with the same
// parameters has a requires-clause that holds and is more constrained ("O(const O&) {}" beside "O(const O&) requires C<T> = default;").
bool constructor_beaten(Sema* s, u32 x, const Type& type, u32 inst) {
    const Parser* p = s->p;
    const bool constrained = has_trailing_requires(s, x);
    const u32 scope = p->decls.data[x].scope;
    const u32* named = p->names.find((u64{scope} << 32) | kNameConstructor);
    for (u32 other = named != nullptr ? *named : 0, steps = 0; other != 0 && steps < 128; other = p->decls.data[other].prev_named, ++steps) {
        const Decl& d = p->decls.data[other];
        if (other == x || d.scope != scope || d.kind != DeclKind::Function || !has_trailing_requires(s, other)) continue;
        const QualType other_type = decl_type(s, other, inst);
        if (other_type == 0 || is_unresolved(s, other_type)) continue;
        const Type ot = canonical_type(s, other_type);
        if (ot.kind != TypeKind::Function || ot.c != type.c) continue;
        bool same = true;
        for (u32 i = 0; i < type.c && same; ++i) same = canonical(s, s->type_lists.data[ot.b + i]) == canonical(s, s->type_lists.data[type.b + i]);
        if (same && trailing_clause_holds(s, other, inst) == 1 && (!constrained || trailing_clause_order(s, other, x) < 0)) return true;
    }
    return false;
}

namespace {

// The access of each field of `def` in order: 0 public, 1 protected, 2 private. Returns whether
// they all have the same.
static bool same_access_in_text(const Sema* s, u32 def) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, def);
    if (sx == nullptr || sx->spec_end == 0) return true;
    u32 access = kw_at(s, sx->spec_first) == Kw::class_ ? 2 : 0;
    u32 t = sx->spec_end + 1;
    u32 end = sx->decl_end;
    int first = -1;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind != DeclKind::Field && !(member.kind == DeclKind::Class && (member.reserved & kClassAnonymousMember))) continue;
        const DeclSyntax* fx = syntax_or_null(s, c);
        u32 at = fx != nullptr && fx->spec_first != 0 ? fx->spec_first : member.tok;
        // The access specifiers written before the field, at the class's own level.
        while (t < at && t < end) {
            Tok kind = tok_at(s, t).kind;
            if (kind == Tok::LBrace || kind == Tok::LParen || kind == Tok::LSquare) {
                u32 after = skip_group(s, t, end);
                t = after > at ? at : after;
                continue;
            }
            Kw k = kw_at(s, t);
            if ((k == Kw::public_ || k == Kw::protected_ || k == Kw::private_) && t + 1 < end && tok_is(s, t + 1, Tok::Colon)) {
                access = k == Kw::public_ ? 0 : k == Kw::protected_ ? 1 : 2;
            }
            ++t;
        }
        // (An unnamed bit-field is no member.)
        if (member.kind == DeclKind::Field && member.name == 0) continue;
        if (first < 0) first = static_cast<int>(access);
        if (static_cast<int>(access) != first) return false;
    }
    return true;
}

// (Asked for each instance of a class template, and it goes over the whole class.)
bool fields_same_access(Sema* s, u32 def) {
    u32* known = s->class_words.find_or_add(def, 0);
    if ((*known & kClassWordsAccessAsked) == 0) *known |= kClassWordsAccessAsked | (same_access_in_text(s, def) ? kClassWordsOneAccess : 0);
    return (*known & kClassWordsOneAccess) != 0;
}

// The class of a member's type, arrays taken off, if it is one.
bool member_class(Sema* s, QualType type, Entity* out) {
    Type c = canonical_type(s, type);
    while (c.kind == TypeKind::Array) c = canonical_type(s, c.a);
    if (c.kind != TypeKind::Record) return false;
    *out = Entity{c.a, c.d};
    return true;
}

// The type of a base: a class, or a lambda's closure.
static QualType type_of_base(Sema* s, const BaseSpec& base) { return base.decl != 0 ? type_record(s, tag_key(s, base.decl), base.inst) : base.inst; }

// The facts of the class of a lambda's closure, [expr.prim.lambda.closure]: how it is copied, moved and ended is as the objects it
// holds copies of are. One that captures has no default constructor and no assignment.
Answer class_trait(Sema* s, Trait trait, QualType type, Why* why);
static u32 closure_facts(Sema* s, QualType closure, u32 depth) {
    const Type c = canonical_type(s, closure);
    if (lambda_captures_nothing(s, c.a)) return 0;
    u32 facts = kClassDeletedDefault | kClassNonTrivialDefault | kClassDeletedCopyAssign;
    const u64* known = s->closure_sizes.find(closure_key(c.a, c.d, c.b));
    QualType held[16] = {};
    u32 count = 0;
    if (depth > 16 || !body_closure_copies(s, closure, held, 16, &count)) {
        if (known != nullptr && !(*known & kClosureHasObjects)) return facts;
        if (known != nullptr) return facts | kClassNonTrivialCopy | kClassNonTrivialMove | kClassNonTrivialDtor;
        ++s->closure_waits;
        return facts | kClassUnknown;
    }
    for (u32 i = 0; i < count; ++i) {
        Type hc = canonical_type(s, held[i]);
        while (hc.kind == TypeKind::Array) hc = canonical_type(s, hc.a);
        u32 inner = 0;
        Why why = Why::None;
        if (hc.kind == TypeKind::Closure) {
            inner = closure_facts(s, type_closure(s, hc.a, hc.d, hc.b), depth + 1);
        } else if (hc.kind == TypeKind::Record && !class_facts(s, hc.a, hc.d, &inner, &why, depth + 1)) {
            inner = kClassUnknown;
        } else if (hc.kind == TypeKind::Record) {
            inner = facts_from_const(s, Entity{hc.a, hc.d}, inner);
        }
        if (inner & kClassMoveNoCopy) inner |= kClassDeletedCopy;
        facts |= inner & (kClassUnknown | kClassNonTrivialCopy | kClassNonTrivialMove | kClassNonTrivialCopyAssign | kClassNonTrivialMoveAssign |
                          kClassNonTrivialDtor | kClassDeletedDtor | kClassDeletedCopy | kClassThrowingDtor | kClassThrowingCopy);
    }
    return facts;
}

// Whether ending a closure calls nothing that is not constexpr: as the objects it holds copies of are ended.
static Answer constexpr_end(Sema* s, Entity cls, u32 depth);
static Answer closure_ends(Sema* s, QualType closure, u32 depth) {
    if (!(closure_facts(s, closure, 0) & (kClassNonTrivialDtor | kClassUnknown | kClassDeletedDtor))) return Answer::Yes;
    QualType held[16] = {};
    u32 count = 0;
    if (depth > 16 || !body_closure_copies(s, closure, held, 16, &count)) return Answer::Unknown;
    Answer result = Answer::Yes;
    for (u32 i = 0; i < count; ++i) {
        u32 quals = 0;
        const Type c = element_type(s, held[i], &quals);
        if (c.kind != TypeKind::Record && c.kind != TypeKind::Closure) continue;
        const Answer one = c.kind == TypeKind::Record ? constexpr_end(s, Entity{c.a, c.d}, depth + 1) : closure_ends(s, type_closure(s, c.a, c.d, c.b), depth + 1);
        if (one == Answer::No) return one;
        if (one == Answer::Unknown) result = one;
    }
    return result;
}

// Whether class `base` (a definition) declares the class whose key is `key` its friend, "friend
// class FArchive;" in FArchiveState, whose destructor is private: what the base keeps private,
// the friend may use.
static bool befriends(Sema* s, u32 base, u32 key, u32 derived) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, base);
    if (sx == nullptr || sx->spec_end == 0 || !tok_is(s, sx->spec_end, Tok::LBrace)) return false;
    for (u32 t = sx->spec_end + 1; t + 2 < sx->decl_end; ++t) {
        if (kw_at(s, t) != Kw::friend_) continue;
        Kw k = kw_at(s, t + 1);
        if (k != Kw::class_ && k != Kw::struct_) continue;
        u32 name = tok_is(s, t + 2, Tok::ColonColon) ? t + 3 : t + 2;
        while (name + 2 < sx->decl_end && tok_is(s, name + 1, Tok::ColonColon)) name += 2;
        u32 named = name < p->tok_ref.count ? p->tok_ref.data[name] : 0;
        // (A class this declaration is the first to name: the one it declares, kept at "class".)
        if (named == 0 && t + 1 < p->tok_ref.count) named = p->tok_ref.data[t + 1];
        if (named != 0 && p->decls.data[named].kind == DeclKind::Class && tag_key(s, named) == key) return true;
        // ("template <class A, class B> friend struct pair;": every instance of that template, which the parser has no
        // declaration for: by its name.)
        // (Or one the parser found: the template declared before "struct pair;", a friend declaration of it names that declaration, which is not the
        // definition's: the same template by its name.)
        bool template_friend = t > sx->spec_end + 1 && tok_is(s, t - 1, Tok::Greater) && tok_at(s, name).kind == Tok::Identifier && p->decls.data[derived].name != 0 &&
                               p->decls.data[derived].name == tok_at(s, name).ident;
        if (template_friend && (named == 0 || p->decls.data[named].name == p->decls.data[derived].name)) return true;
    }
    return false;
}

// Whether a class is a base class subobject twice under `bases`, at any depth: `seen` holds the `*count` looked at so far.
// (Where there are more than fit, or bases that are not known, no.)
static bool repeated_base(Sema* s, const BaseSpec* bases, u32 base_count, Entity* seen, u32* count, u32 depth) {
    for (u32 i = 0; i < base_count && depth <= 16; ++i) {
        const Entity base = {bases[i].decl, bases[i].inst};
        if (base.decl == 0) continue;  // (a lambda's closure)
        for (u32 k = 0; k < *count; ++k) {
            if (seen[k].decl == base.decl && seen[k].inst == base.inst) return true;
        }
        if (*count == 64) return false;
        seen[(*count)++] = base;
        u32 def = 0;
        u32 env = 0;
        const BaseSpec* theirs = nullptr;
        u32 their_count = 0;
        Why why = Why::None;
        if (class_pattern(s, base.decl, base.inst, &def, &env, &why) && class_bases(s, def, env, &theirs, &their_count, &why) &&
            repeated_base(s, theirs, their_count, seen, count, depth + 1)) {
            return true;
        }
    }
    return false;
}

// Whether the first member of class `at`, or that member's own first one, or for a union any, is of a class that `cls` is derived from:
// `cls` is then of no standard layout, [class.prop]/3.7. So too a later member of no size, a [[msvc::no_unique_address]] one of an empty class
// that has no class for a member, as clang has it under Microsoft's rules. (What `at` inherits is not looked at, as clang has it.)
static bool begins_with_base(Sema* s, Entity cls, Entity at, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > 16 || !class_pattern(s, at.decl, at.inst, &def, &env, &why)) return false;
    const bool is_union = (p->decls.data[def].flags & kDeclUnion) != 0;
    bool past_first = false;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        const bool unnamed = member.kind == DeclKind::Class && (member.reserved & kClassAnonymousMember) != 0;
        if (!unnamed && (member.kind != DeclKind::Field || member.name == 0)) continue;
        if (past_first) {
            const DeclSyntax* sx = unnamed ? nullptr : syntax_or_null(s, c);
            if (sx == nullptr || sx->spec_first == 0 || !tok_is(s, sx->spec_first, Tok::LSquare)) continue;  // (no attribute)
        }
        const QualType type = unnamed ? type_record(s, tag_key(s, c), env) : decl_type(s, c, env);
        Entity held = {};
        if (past_first && (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record ||
                           !(info_of(s, c, env)->facts & kFactNoUniqueAddress)))
            continue;
        if (type != 0 && !is_unresolved(s, type) && member_class(s, type, &held)) {
            const RecordLayout* layout = past_first ? layout_of(s, held.decl, held.inst, &why) : nullptr;
            if (past_first && (layout == nullptr || (layout->flags & (kLayoutEmpty | kLayoutRecordField)) != kLayoutEmpty)) continue;
            bool derived = false;
            if (is_base_of(s, held, cls, &derived, &why, 0) && derived) return true;
            if (begins_with_base(s, cls, held, depth + 1)) return true;
        }
        past_first = !is_union;
    }
    return false;
}

// Whether the anonymous struct or union at `c`, a member of a class, keeps that from being copied by an assignment: one with a member of a
// class that has none, or none that is trivial.
static bool anonymous_not_assigned(Sema* s, u32 c, u32 inst, u32 depth) {
    const Parser* p = s->p;
    for (u32 m = p->decls.data[c].first_child; m != 0; m = p->decls.data[m].next) {
        if (p->decls.data[m].kind != DeclKind::Field) continue;
        const QualType type = decl_type(s, m, inst);
        Entity cls = {};
        u32 inner = 0;
        Why why = Why::None;
        if (type == 0 || is_unresolved(s, type)) return true;
        if (!member_class(s, type, &cls)) continue;
        if (const_throughout(s, type) || !class_facts(s, cls.decl, cls.inst, &inner, &why, depth) ||
            (inner & (kClassNonTrivialCopyAssign | kClassDeletedCopyAssign | kClassMoveNoCopyAssign)))
            return true;
    }
    return false;
}

// What the virtual bases of class `decl` in `inst`, and of its bases, take from a class derived from it, which makes and copies them itself:
// its default constructor or its copy.
static u32 virtual_base_facts(Sema* s, u32 decl, u32 inst, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    u32 of_class = 0;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (depth > kClassDepth || !class_facts(s, decl, inst, &of_class, &why, depth) || !(of_class & kClassVirtualBases)) return 0;
    if (!class_pattern(s, decl, inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return 0;
    u32 taken = 0;
    for (u32 i = 0; i < count; ++i) {
        u32 base = 0;
        if (bases[i].decl == 0) continue;
        taken |= virtual_base_facts(s, bases[i].decl, bases[i].inst, depth + 1);
        if (!bases[i].is_virtual || !class_facts(s, bases[i].decl, bases[i].inst, &base, &why, depth + 1)) continue;
        if (base & (kClassDeletedDefault | kClassDeletedDtor)) taken |= kClassDeletedDefault;
        if ((base & kClassUserCtor) && !(base & kClassDefaultCtor)) taken |= kClassDeletedDefault;
        if (base & (kClassDeletedCopy | kClassMoveNoCopy | kClassDeletedDtor)) taken |= kClassDeletedCopy;
    }
    return taken;
}

// Whether member `c` of a class gives an initializer: a field its own, an unnamed struct or union that of a member of it.
static bool gives_initializer(const Parser* p, u32 c) {
    const Decl& member = p->decls.data[c];
    if (member.kind == DeclKind::Field) return member.init != 0;
    if (member.kind != DeclKind::Class || !(member.reserved & kClassAnonymousMember)) return false;
    for (u32 m = member.first_child; m != 0; m = p->decls.data[m].next) {
        if (gives_initializer(p, m)) return true;
    }
    return false;
}

u32 compute_facts(Sema* s, u32 def, u32 inst, u32 depth) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[def];
    u32 facts = 0;
    const DeclSyntax* sx = syntax_or_null(s, def);
    const u32* words = p->keywords->words;
    if (sx != nullptr) {
        for (u32 t = sx->spec_first + 1; t < sx->spec_end && !tok_is(s, t, Tok::Colon); ++t) {
            const PpToken& tok = tok_at(s, t);
            if (tok.kind == Tok::Less) {
                u32 after = skip_template_args(s, t);
                if (after != 0) t = after - 1;
                continue;
            }
            if (tok.kind == Tok::Identifier && tok.reserved == 0 && (tok.ident == words[kWord_final_] || tok.ident == words[kWord_sealed])) {
                // The class's name may be "final" too; the keyword comes after a name.
                if (t > sx->spec_first + 1) facts |= kClassFinal;
            }
        }
    }
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    Why why = Why::None;
    if (!class_bases(s, def, inst, &bases, &base_count, &why)) return kClassUnknown;
    u32 bases_with_fields = 0;
    u32 parts_copied = 0;  // of the copies of its bases and members, for an object that is not const too
    for (u32 i = 0; i < base_count; ++i) {
        u32 base = 0;
        if (bases[i].decl == 0) {
            // (A lambda's closure, "template <class C> struct Thread : C": it is made, copied and ended as its captures are.)
            base = closure_facts(s, bases[i].inst, depth + 1);
            facts |= base;
            parts_copied |= base & (kClassNonTrivialCopy | kClassThrowingCopy);
            if (!lambda_captures_nothing(s, canonical_type(s, bases[i].inst).a)) {
                facts |= kClassHasFields;
                ++bases_with_fields;
            }
            continue;
        }
        if (!class_facts(s, bases[i].decl, bases[i].inst, &base, &why, depth + 1)) return kClassUnknown;
        parts_copied |= base & (kClassNonTrivialCopy | kClassThrowingCopy);
        base = facts_from_const(s, Entity{bases[i].decl, bases[i].inst}, base, false, true);
        facts |= base & kClassInherited;
        // (Copied only from a non-const object: so is the class derived from it.)
        facts |= base & kClassCopyNonConst;
        // (A base with no copy assignment leaves the class none.)
        if (base & kClassMoveNoCopyAssign) facts |= kClassDeletedCopyAssign;
        // A base that declares a move and no copy has its copy deleted, and so has the class's.
        if (base & kClassMoveNoCopy) facts |= kClassDeletedCopy;
        if ((base & kClassUserCtor) && copy_hidden(s, Entity{bases[i].decl, bases[i].inst}, def, true)) facts |= kClassDeletedCopy;
        // (One that cannot be ended is not made either, whatever destructor the class itself has. One with a reference or a const
        // member may not be made from nothing.)
        if (base & kClassDeletedDtor) facts |= kClassDeletedDefault | kClassDeletedCopy;
        if (base & kClassReferenceOrConst) facts |= kClassDeletedDefault;
        // (One no constructor of which takes no arguments, as a member of such a class: implicit_default_by_members says.)
        if ((base & kClassUserCtor) && !(base & kClassDefaultCtor)) facts |= kClassDeletedDefault | kClassNonTrivialDefault;
        // (Or its private one, "class B { B() = default; };", or two that nothing tells apart.)
        const Entity base_class = {bases[i].decl, bases[i].inst};
        if ((base & kClassDefaultCtor) && (default_hidden(s, base_class, def, true) || default_ambiguous(s, base_class)))
            facts |= kClassDeletedDefault;
        // A base's private destructor deletes the class's own, unless the base befriends it.
        if (base & kClassPrivateDtor) {
            u32 base_def = 0;
            u32 base_env = 0;
            Why base_why = Why::None;
            bool befriended = class_pattern(s, bases[i].decl, bases[i].inst, &base_def, &base_env, &base_why) && befriends(s, base_def, tag_key(s, def), def);
            if (!befriended) facts |= kClassDeletedDtor | kClassDeletedDefault | kClassDeletedCopy;
        }
        if (base & (kClassPolymorphic)) facts |= kClassPolymorphic | kClassNonTrivialDefault | kClassNonTrivialCopy | kClassNonTrivialMove |
                                                  kClassNonTrivialCopyAssign | kClassNonTrivialMoveAssign;
        if (base & kClassVirtualDtor) facts |= kClassVirtualDtor | kClassNonTrivialDtor;
        if (base & (kClassPure | kClassPureInBase)) facts |= kClassPureInBase;
        if (base & kClassNotStandardLayout) facts |= kClassNotStandardLayout;
        if (base & kClassHasFields) {
            facts |= kClassHasFields;
            ++bases_with_fields;
        }
        if ((base & kClassVirtualBases) || bases[i].is_virtual) {
            facts |= kClassVirtualBases | kClassNonTrivialDefault | kClassNonTrivialCopy | kClassNonTrivialMove | kClassNonTrivialCopyAssign |
                     kClassNonTrivialMoveAssign | kClassNotStandardLayout;
        }
    }
    if (bases_with_fields > 1) facts |= kClassNotStandardLayout;
    // (Nor has it standard layout where two of its base class subobjects are of one class, [class.prop]/3.)
    if (base_count > 1) {
        Entity seen[64] = {};
        u32 seen_count = 0;
        if (repeated_base(s, bases, base_count, seen, &seen_count, 0)) facts |= kClassNotStandardLayout;
    }
    bool own_fields = false;
    bool own_default = false;
    bool declares_move = false;
    bool declares_move_assign = false;
    bool declares_move_ctor = false;
    bool declares_dtor = false;
    bool declares_copy = false;
    bool copy_non_const = false;
    bool copy_const = false;
    bool copy_usable = false;         // a copy constructor that is not deleted, whose requires-clause holds
    bool private_copy = false;        // a copy constructor that holds is private, protected, or neither
    bool protected_copy = false;
    bool public_copy = false;
    bool const_copy_seen = false;     // ... and takes a const object
    bool copy_eligible = false;       // ... or is
    bool move_eligible = false;       // a move constructor whose requires-clause holds
    bool constrained_copy = false;    // one of those with a requires-clause
    bool deleted_volatile = false;    // a deleted one for a volatile object
    bool plain_deleted_copy = false;  // a deleted copy constructor with no requires-clause
    bool constrained_deleted_copy = false;  // a deleted one whose requires-clause holds
    bool provided_copy = false;       // a copy constructor of its own with a body, not deleted
    bool provided_const_copy = false; // ... that takes a const object
    bool throwing_copy = false;       // ... that may throw
    u32 non_const_copy = 0;           // the facts of the copy constructors it declares for an object that is not const, "T(T&)"
    bool given_non_const = false;     // one of those is defaulted
    bool provided_copy_assign = false;  // a copy assignment of its own with a body
    bool assigned_by_value = false;
    bool copy_assign_usable = false;  // one whose requires-clause, if any, holds
    bool const_assign_usable = false;  // one declared const, which takes an object that is not const too
    bool constrained_dtor = false;    // a destructor whose requires-clause holds
    bool keeps_value = false;         // a member of its own is a reference or const
    const bool is_union = (p->decls.data[def].flags & kDeclUnion) != 0;
    bool some_given = false;          // a member has an initializer
    bool some_not_const = false;      // a member is not const
    bool some_made = false;           // a member is of a class whose default constructor is not trivial
    u32 plain_dtor = 0;               // the facts of its destructor with no requires-clause
    bool plain_quiet = false;         // that says itself it does not throw, whatever its bases' and members' do
    bool provided_dtor = false;
    bool provided_constrained = false;
    u32 constrained_decl = 0;  // the most constrained of those whose requires-clause holds
    u32 chosen_dtor = 0;       // and what it adds
    bool chosen_quiet = false;
    bool declares_copy_assign = false;
    AssignSeen assigns[kAssignsKept] = {};  // its copy and move assignments whose clauses hold
    u32 assign_count = 0;
    Entity self = {def, inst};
    for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
        const Decl member = p->decls.data[c];
        if (member.kind == DeclKind::Field || (member.kind == DeclKind::Class && (member.reserved & kClassAnonymousMember))) {
            own_fields = true;
            QualType type = member.kind == DeclKind::Field ? decl_type(s, c, inst) : type_record(s, tag_key(s, c), inst);
            if (type == 0 || is_unresolved(s, type)) {
                facts |= kClassUnknown;
                continue;
            }
            if (member.kind == DeclKind::Field && member.init != 0) facts |= kClassNonTrivialDefault;
            const Type ct = canonical_type(s, type);
            some_given = some_given || gives_initializer(p, c);
            some_not_const = some_not_const || (!const_throughout(s, type) && !unnamed_bit_field(s, c));
            if (ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef) {
                facts |= kClassReferenceOrConst | kClassDeletedDefault;
                // (A reference to an rvalue cannot be copied: the implicit copy is deleted.)
                if (ct.kind == TypeKind::RValueRef) facts |= kClassDeletedCopy;
                keeps_value = true;
                facts |= kClassNotStandardLayout;
            } else if (const_throughout(s, type)) {
                // (An array of const objects of a class: as that class is made.)
                u32 quals = 0;
                // (Nor is an initializer missed by one of a lambda that captures nothing, which has nothing to be made.)
                const Type held = element_type(s, type, &quals);
                const bool empty = held.kind == TypeKind::Closure && lambda_captures_nothing(s, held.a);
                if (member.init == 0 && !is_union && !empty && (ct.kind != TypeKind::Array || held.kind != TypeKind::Record))
                    facts |= kClassReferenceOrConst;
                keeps_value = true;
            }
            // (A lambda that captures, or an array of them, has a deleted copy assignment, [expr.prim.lambda.closure]/13, so
            // the class's defaulted one is deleted too. Nor has it a default constructor.)
            QualType element = type;
            while (canonical_type(s, element).kind == TypeKind::Array) element = canonical_type(s, element).a;
            if (canonical_type(s, element).kind == TypeKind::Closure) {
                facts |= closure_facts(s, element, depth + 1) & ~(member.init == 0 ? 0u : kClassDeletedDefault);
                if (class_trait(s, Trait::IsStandardLayout, element, &why) == Answer::No) facts |= kClassNotStandardLayout;
            }
            Entity cls = {};
            if (member_class(s, type, &cls)) {
                u32 inner = 0;
                if (!class_facts(s, cls.decl, cls.inst, &inner, &why, depth + 1)) {
                    facts |= kClassUnknown;
                    continue;
                }
                parts_copied |= inner & (kClassNonTrivialCopy | kClassThrowingCopy);
                // (A mutable member is copied from one that is not const.)
                if (has_specifier(s, c, Kw::mutable_)) facts |= (inner & (kClassNonTrivialCopy | kClassThrowingCopy)) | facts_of_mutable(s, cls);
                inner = facts_from_const(s, cls, inner, const_throughout(s, type));
                // (clang does not ask whether an anonymous struct or union has an assignment of its own: only for its classes'.)
                if (member.kind == DeclKind::Class && (inner & kClassDeletedCopyAssign) && !anonymous_not_assigned(s, c, inst, depth + 1))
                    inner &= ~kClassDeletedCopyAssign;
                facts |= inner & kClassInherited;
                u32 member_quals = 0;
                element_type(s, type, &member_quals);
                u32 part = 0;
                u32 part_env = 0;
                if ((member_quals & kQualVolatile) && class_pattern(s, cls.decl, cls.inst, &part, &part_env, &why) &&
                    !class_mentions_volatile(s, part)) {
                    // (A volatile one, which no "const T&" takes: it can be neither copied nor assigned.)
                    facts |= kClassNonTrivialCopy | kClassNonTrivialMove | kClassNonTrivialCopyAssign | kClassNonTrivialMoveAssign |
                             kClassDeletedCopy | kClassDeletedCopyAssign;
                }
                if (inner & kClassMoveNoCopy) facts |= kClassDeletedCopy;
                if ((inner & kClassUserCtor) && copy_hidden(s, cls, def, false)) facts |= kClassDeletedCopy;
                // (Copied only from a non-const object: so is what holds it.)
                facts |= inner & kClassCopyNonConst;
                if (inner & kClassMoveNoCopyAssign) facts |= kClassDeletedCopyAssign;
                // (A union cannot tell which member it holds: one not copied trivially deletes its copy.)
                if (is_union) {
                    some_made = some_made || (inner & kClassNonTrivialDefault) || (inner & (kClassUserCtor | kClassDefaultCtor)) == kClassUserCtor;
                    if (inner & kClassNonTrivialCopy) facts |= kClassDeletedCopy;
                    if (inner & (kClassNonTrivialCopyAssign | kClassMoveNoCopyAssign)) facts |= kClassDeletedCopyAssign;
                    // (Nor which one to end: one whose destructor is not trivial deletes its destructor, [class.dtor]/7.)
                    if (inner & (kClassNonTrivialDtor | kClassDeletedDtor)) facts |= kClassDeletedDtor;
                }
                // So does a member's that is not public.
                if ((inner & (kClassPrivateDtor | kClassProtectedDtor)) && !class_may_use(s, cls, def))
                    facts |= kClassDeletedDtor | kClassDeletedDefault | kClassDeletedCopy;
                if (inner & kClassNotStandardLayout) facts |= kClassNotStandardLayout;
                // A member with no usable default constructor takes the class's away.
                // (Not one given an initializer where it is declared, "W A{TEXTVIEW(...)};": that makes it.)
                if ((inner & kClassUserCtor) && !(inner & kClassDefaultCtor)) facts |= member.init == 0 ? kClassDeletedDefault | kClassNonTrivialDefault : kClassNonTrivialDefault;
                // (Nor does one it may not call, or of a class with a reference or a const member; nor is the class made or copied where the
                // member cannot be ended.)
                if (inner & kClassDeletedDtor) facts |= kClassDeletedDefault | kClassDeletedCopy;
                if ((inner & kClassReferenceOrConst) && member.init == 0) facts |= kClassDeletedDefault;
                if ((inner & kClassDefaultCtor) && member.init == 0 && (default_hidden(s, cls, def) || default_ambiguous(s, cls)))
                    facts |= kClassDeletedDefault;
            }
        } else if (member.kind == DeclKind::Function && !(member.flags & kDeclFriend)) {
            const DeclSyntax* fx = syntax_or_null(s, c);
            u32 extra = fx != nullptr ? fx->extra : 0;
            bool provided = !(extra & (kSyntaxDefaulted | kSyntaxDeleted));
            if (extra & kSyntaxPure) facts |= kClassPure;
            if (member.name == kNameDestructor) {
                declares_dtor = true;
                // (Of several destructors, the one whose requires-clause holds is chosen over one
                // with none, the more constrained, and one whose clause does not hold is none:
                // std::expected's "~expected() requires trivially destructible = default;" beside
                // the one that destroys what it holds.)
                bool constrained = has_trailing_requires(s, c);
                int holds = constrained ? trailing_clause_holds(s, c, inst) : 1;
                if (holds < 0) facts |= kClassUnknown;
                if (holds == 0) continue;
                u32 dtor = 0;
                if (extra & kSyntaxDeleted) dtor |= kClassDeletedDtor;
                if ((member.reserved & kDeclAccessMask) == kDeclPrivate) dtor |= kClassPrivateDtor;
                for (u32 t = member.tok, end = fx != nullptr ? fx->decl_end : 0; t + 2 < end; ++t) {
                    if (kw_at(s, t) == Kw::noexcept_ && tok_is(s, t + 1, Tok::LParen) && kw_at(s, t + 2) == Kw::false_) dtor |= kClassThrowingDtor;
                    if (kw_at(s, t) == Kw::throw_ && tok_is(s, t + 1, Tok::LParen) && !tok_is(s, t + 2, Tok::RParen)) dtor |= kClassThrowingDtor;  // ("throw(int)")
                }
                // (By a condition, "~scope_exit() noexcept(is_nothrow_invocable_v<F>)": where it is told and says so.)
                if (noexcept_condition(s, c) != 0 && noexcept_in(s, c, inst) == 0) dtor |= kClassThrowingDtor;
                const bool quiet = !(dtor & kClassThrowingDtor) && nothrow_in(s, c, inst) == 1;
                if ((member.reserved & kDeclAccessMask) == kDeclProtected) dtor |= kClassProtectedDtor;
                if (provided) dtor |= kClassNonTrivialDtor;
                if (extra & kSyntaxVirtual) dtor |= kClassVirtualDtor | kClassNonTrivialDtor | kClassPolymorphic;
                if (constrained) {
                    if (constrained_decl != 0 && trailing_clause_order(s, c, constrained_decl) >= 0) continue;
                    constrained_decl = c;
                    chosen_dtor = dtor;
                    chosen_quiet = quiet;
                    provided_constrained = provided;
                    constrained_dtor = true;
                } else {
                    plain_dtor = dtor;
                    plain_quiet = quiet;
                    provided_dtor = provided;
                }
                continue;
            }
            bool is_ctor = member.name == kNameConstructor;
            bool is_assign = member.name == kNameOperatorTok + static_cast<u32>(Tok::Equal);
            if (!is_ctor && !is_assign) {
                if (extra & kSyntaxVirtual) facts |= kClassPolymorphic;
                continue;
            }
            if (is_ctor) facts |= kClassUserCtor;
            // Which special member it is, from its parameters.
            bool beaten = false;
            QualType type = decl_type(s, c, inst);
            if (type == 0 || canonical_type(s, type).kind != TypeKind::Function) {
                facts |= kClassUnknown;
                continue;
            }
            const Type ft = canonical_type(s, type);
            u32 required = 0;
            u32 index = 0;
            for (u32 param = member.first_child; param != 0; param = p->decls.data[param].next) {
                if (p->decls.data[param].kind != DeclKind::Param) continue;
                if (p->decls.data[param].init == 0 && !(p->decls.data[param].flags & kDeclPack)) required = index + 1;
                ++index;
            }
            if (is_ctor && required <= 1 && constructor_beaten(s, c, ft, inst)) {
                provided = false;
                extra &= ~kSyntaxDeleted;
                beaten = true;
            }
            // (A default constructor whose requires-clause does not hold in this instance is none, "S() requires false = default;".)
            const int default_holds = is_ctor && required == 0 && has_trailing_requires(s, c) ? trailing_clause_holds(s, c, inst) : 1;
            if (default_holds < 0) facts |= kClassUnknown;
            if (is_ctor && required == 0 && default_holds != 0) {
                facts |= kClassDefaultCtor;
                if (provided) facts |= kClassNonTrivialDefault;
                if (provided) own_default = true;
                if (extra & kSyntaxDeleted) facts |= kClassDeletedDefault;
                // ("A(...) = delete;", "A(int = 0) = delete;": one with parameters is not trivial, though "A() = delete;" is.)
                if (!beaten && (index != 0 || (ft.flags & kTypeVariadic))) facts |= kClassNonTrivialDefault;
            }
            if (ft.c >= 1 && required <= 1) {
                QualType first = s->type_lists.data[ft.b];
                if (is_unresolved(s, first)) {
                    facts |= kClassUnknown;
                    continue;
                }
                const Type pt = canonical_type(s, first);
                bool by_ref = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef;
                const Type target = by_ref ? canonical_type(s, pt.a) : pt;
                bool same = target.kind == TypeKind::Record && target.a == tag_key(s, self.decl) && target.d == self.inst;
                if (!same && target.kind == TypeKind::Record && inst != 0) {
                    // The class itself, named as the specialization it is.
                    const Inst& in = s->insts.data[inst];
                    same = in.pattern == def && target.d == inst && target.a == p->decls.data[in.tmpl].target;
                }
                if (!same) continue;
                bool move = pt.kind == TypeKind::RValueRef;
                if (by_ref && move && (is_ctor || is_assign)) declares_move = true;
                if (by_ref && move && is_assign) declares_move_assign = true;
                if (by_ref && move && is_ctor) declares_move_ctor = true;
                if (by_ref && !move && is_ctor) declares_copy = true;
                if (by_ref && !move && is_ctor) {
                    if (qt_quals(pt.a) & kQualConst) copy_const = true;
                    else copy_non_const = true;
                }
                if (by_ref && !move && is_assign) declares_copy_assign = true;
                // (One that takes the class by value is a copy assignment too, [class.copy.assign]/1:
                // "generator& operator=(generator)" of a class that only moves.)
                if (!by_ref && is_assign) declares_copy_assign = true;
                if (is_ctor && by_ref) {
                    // (A copy or move constructor whose requires-clause does not hold in this
                    // instance is none: nothing of it counts, though it still keeps the class from
                    // being given one, "iterator(iterator const&) requires (to_bool(Eq)) = default;".)
                    bool constrained = has_trailing_requires(s, c);
                    int holds = constrained ? trailing_clause_holds(s, c, inst) : 1;
                    if (holds < 0) facts |= kClassUnknown;
                    if (holds == 0 || beaten) continue;
                    // (Nor does "C(const volatile C&) = delete;" say anything of how one that is not volatile is copied.)
                    if (!move && (extra & kSyntaxDeleted) && (qt_quals(canonical(s, pt.a)) & kQualVolatile)) {
                        deleted_volatile = true;
                        continue;
                    }
                    const bool takes_const = move || (qt_quals(canonical(s, pt.a)) & kQualConst) != 0;
                    if (!takes_const && (extra & (kSyntaxDefaulted | kSyntaxDeleted)) == kSyntaxDefaulted) given_non_const = true;
                    if (provided && takes_const) facts |= move ? kClassNonTrivialMove : kClassNonTrivialCopy;
                    if (provided && !takes_const) non_const_copy |= kClassNonTrivialCopy;
                    const bool quiet = move || !provided || declared_nothrow_spec(s, c);
                    const int says = quiet ? 1 : declared_noexcept(s, c);
                    if (takes_const && says != 1) throwing_copy = true;
                    if (says == 0) (takes_const ? facts : non_const_copy) |= kClassThrowingCopy;
                    if (provided && !move && takes_const) provided_const_copy = true;
                    if ((extra & kSyntaxDefaulted) && !(extra & kSyntaxDeleted) && move) facts |= kClassDefaultedMove;
                    if (move) move_eligible = true;
                    if (!move) {
                        copy_eligible = true;
                        // (What holds one copies it as a const object, by one that takes that where there is any.)
                        if (takes_const && !const_copy_seen) private_copy = protected_copy = public_copy = false;
                        const_copy_seen = const_copy_seen || takes_const;
                        if (takes_const || !const_copy_seen) {
                            const u32 access = member.reserved & kDeclAccessMask;
                            (access == kDeclPrivate ? private_copy : access == kDeclProtected ? protected_copy : public_copy) = true;
                        }
                        // (A deleted one with no requires-clause loses to one whose clause holds,
                        // the more constrained, [over.match.best]: std::expected's three copies.)
                        if (!(extra & kSyntaxDeleted)) copy_usable = true;
                        if (!(extra & kSyntaxDeleted) && provided) provided_copy = true;
                        if ((extra & kSyntaxDeleted) && constrained) constrained_deleted_copy = true;
                        if ((extra & kSyntaxDeleted) && !constrained) plain_deleted_copy = true;
                        if (!(extra & kSyntaxDeleted) && constrained) constrained_copy = true;
                    }
                } else if (is_assign) {
                    // (One declared const, "const tuple& operator=(const tuple&) const", is taken by
                    // a const object only: it makes no plain assignment less trivial.)
                    if (ft.flags & kTypeConst) {
                        const_assign_usable = const_assign_usable || (!move && !(extra & kSyntaxDeleted) && !has_trailing_requires(s, c));
                        continue;
                    }
                    // (One whose requires-clause does not hold is none; of those that hold, one
                    // that a more constrained one beats is not eligible, [class.prop]/1, so what
                    // they add waits for all of them, below.)
                    bool constrained = has_trailing_requires(s, c);
                    int holds = constrained ? trailing_clause_holds(s, c, inst) : 1;
                    if (holds < 0) facts |= kClassUnknown;
                    if (holds == 0) continue;
                    u32 adds = 0;
                    if (provided && !move) provided_copy_assign = true;
                    if (provided && !by_ref) assigned_by_value = true;
                    if (!move) copy_assign_usable = true;
                    if (provided) adds |= move ? kClassNonTrivialMoveAssign : kClassNonTrivialCopyAssign;
                    if ((extra & kSyntaxDefaulted) && !(extra & kSyntaxDeleted) && move) adds |= kClassDefaultedMoveAssign;
                    // (Not "operator=(const volatile T&) = delete": a volatile source is no copy of the usual kind.)
                    if ((extra & kSyntaxDeleted) && !move && !(by_ref && (qt_quals(canonical(s, pt.a)) & kQualVolatile))) adds |= kClassDeletedCopyAssign;
                    if (assign_count < kAssignsKept) {
                        assigns[assign_count] = AssignSeen{c, adds, canonical(s, first), constrained};
                        ++assign_count;
                    } else {
                        facts |= adds;
                    }
                }
            }
        } else if (member.kind == DeclKind::FunctionTemplate && member.name == kNameConstructor) {
            facts |= kClassUserCtor;
        }
    }
    // (A union is given no default constructor where one of its members would have to be made and none says which, or all are const,
    // [class.default.ctor]/2.)
    if (is_union && own_fields && ((some_made && !some_given) || !some_not_const)) facts |= kClassDeletedDefault;
    // (A copy assignment with a body assigns as it says: a base's or member's deleted one deletes
    // only the one the class would be given.)
    // (A member that is a reference or const, whether it has an initializer or not, deletes the assignments the class is given or
    // defaults, [class.copy.assign]/7.)
    if (keeps_value) facts |= kClassDeletedCopyAssign;
    const u32 assign_parts = facts;  // what its bases and members say
    if (provided_copy_assign) facts &= ~kClassDeletedCopyAssign;
    // (Copy assignments it declares, none of which holds: it is given none beside them, "C& operator=(const C&) requires (N != 3);".)
    // (One that is const alone is the class's copy assignment, "int operator=(const A&) const": it is not trivial, and none is deleted.)
    if (declares_copy_assign && !copy_assign_usable) facts |= (const_assign_usable ? 0u : static_cast<u32>(kClassDeletedCopyAssign)) | kClassNonTrivialCopyAssign;
    bool const_assign_given = false;    // the one that takes a const object is defaulted
    bool other_assign = false;          // one takes an object that is not const, and is not trivial
    for (u32 i = 0; i < assign_count; ++i) {
        const AssignSeen& a = assigns[i];
        bool beaten = false;
        for (u32 j = 0; j < assign_count && !beaten; ++j) {
            const AssignSeen& b = assigns[j];
            beaten = j != i && b.takes == a.takes && b.constrained && (!a.constrained || trailing_clause_order(s, b.decl, a.decl) < 0);
        }
        if (beaten) continue;
        facts |= a.adds;
        const Type takes = type_of(s, a.takes);
        if (takes.kind != TypeKind::LValueRef) continue;
        if (qt_quals(canonical(s, takes.a)) & kQualConst) const_assign_given = !(a.adds & (kClassNonTrivialCopyAssign | kClassDeletedCopyAssign));
        else if (a.adds & kClassNonTrivialCopyAssign) other_assign = true;
    }
    // (The class makes and copies its virtual bases itself, those of a base too. An abstract one makes none.)
    if ((facts & kClassVirtualBases) && !(facts & (kClassPure | kClassPureInBase))) {
        for (u32 i = 0; i < base_count; ++i) {
            if (bases[i].decl != 0) facts |= virtual_base_facts(s, bases[i].decl, bases[i].inst, depth + 1);
        }
    }
    // A default constructor of its own that it provides is not deleted by a base's or member's
    // (std::vector's, whose _Compressed_pair has none).
    if (own_default) facts &= ~kClassDeletedDefault;
    // (A destructor of its own with a body is not deleted by a base's or member's that others cannot call: LLVM's
    // MachineRegionInfo, a friend of the base whose destructor is private.)
    if (constrained_dtor ? provided_constrained : provided_dtor) facts &= ~kClassDeletedDtor;
    facts |= constrained_dtor ? chosen_dtor : plain_dtor;
    // (A deleted copy constructor counts where no constrained one that holds is chosen over it, and
    // copy constructors it declares none of which holds leave it none, deleted.)
    // (A copy constructor of its own with a body copies as it says: a base's or member's deleted
    // copy deletes only the one it would be given, TArray's beside its allocator's, which moves.)
    const bool const_copy_deleted = copy_const && !provided_const_copy && (facts & kClassDeletedCopy);
    if (provided_copy) facts &= ~kClassDeletedCopy;
    if (copy_const ? provided_const_copy && !throwing_copy : provided_copy) facts &= ~kClassThrowingCopy;
    if (constrained_deleted_copy) facts |= kClassDeletedCopy;
    if (plain_deleted_copy && !constrained_copy) facts |= kClassDeletedCopy;
    copy_eligible = copy_eligible || deleted_volatile;
    if (declares_copy && !copy_usable && !plain_deleted_copy) facts |= kClassDeletedCopy;
    // (Where a requires-clause refuses each copy it declares, clang counts the class, and what holds it, as not trivially copied.)
    if (declares_copy && !copy_eligible) facts |= kClassNonTrivialCopy;
    // (A move it declares, and no copy: the copy constructor it is given is deleted,
    // [class.copy.ctor]/6.)
    // ("C(const C&) = default;" where a base or member is copied only from an object that is not const: deleted, [dcl.fct.def.default]/2.)
    if (copy_const && !provided_const_copy && !constrained_copy && (facts & kClassCopyNonConst)) facts |= kClassDeletedCopy;
    if (declares_copy) facts &= ~kClassCopyNonConst;  // (its own say what they take)
    // (Not given a move constructor or a move assignment, for what else it declares, [class.copy.ctor]/8,
    // [class.copy.assign]/4: that a base or member moves in a way of its own is then nothing of it.)
    if (!declares_move_ctor && (declares_copy || declares_copy_assign || declares_move_assign || declares_dtor)) facts &= ~kClassNonTrivialMove;
    if (!declares_move_assign && (declares_copy || declares_copy_assign || declares_move_ctor || declares_dtor)) facts &= ~kClassNonTrivialMoveAssign;
    // ("C& operator=(C)" takes what is about to end too.)
    if (assigned_by_value) facts |= kClassNonTrivialMoveAssign;
    if (copy_non_const && !copy_const) facts |= kClassCopyNonConst;
    if (given_non_const) non_const_copy |= parts_copied;
    // ("C(C&) = default;" copies each base and member from one that is not const, which a constructor template of it may take where its
    // own copy is deleted.)
    if (copy_non_const && !copy_const && !provided_copy && copy_usable && (facts & kClassDeletedCopy) && holds_constructor_template(s, def, inst)) facts &= ~kClassDeletedCopy;
    if (declares_move && !declares_copy) facts |= kClassMoveNoCopy;
    if (declares_move_ctor && !move_eligible && !declares_copy) facts |= kClassDeletedCopy;  // (nor is there a move)
    if (declares_move && !declares_copy_assign) facts |= kClassMoveNoCopyAssign;
    if (declares_move && !declares_copy_assign && !declares_move_assign) facts |= kClassMoveCtorOnly;
    // Virtual functions that are not written with "virtual": they override a base's.
    if (!(facts & kClassPolymorphic)) {
        Why layout_why = Why::None;
        bool is_spec = inst != 0 && s->insts.data[inst].pattern == def;
        const RecordLayout* layout = layout_of(s, is_spec ? p->decls.data[s->insts.data[inst].tmpl].target : tag_key(s, def), inst, &layout_why);
        if (layout == nullptr) {
            // (Only waiting for the size of a lambda's closure: no base has a virtual function, and it declares none.)
            if (layout_why != Why::Closure) facts |= kClassUnknown;
        } else if (layout->flags & kLayoutPolymorphic) {
            facts |= kClassPolymorphic;
        }
    }
    if (facts & kClassPolymorphic) {
        facts |= kClassNonTrivialDefault | kClassNonTrivialCopy | kClassNonTrivialMove | kClassNonTrivialCopyAssign | kClassNonTrivialMoveAssign |
                 kClassNotStandardLayout;
    }
    if (own_fields) {
        if (facts & kClassHasFields) facts |= kClassNotStandardLayout;  // fields in it and in a base
        facts |= kClassHasFields;
        if (!fields_same_access(s, def)) facts |= kClassNotStandardLayout;
        if (base_count != 0 && !(facts & (kClassNotStandardLayout | kClassUnknown)) && begins_with_base(s, self, self, 0)) facts |= kClassNotStandardLayout;
    }
    const bool two_copies = copy_const && non_const_copy != 0;
    const bool two_assigns = const_assign_given && other_assign;
    if (!public_copy && private_copy != protected_copy) info_of(s, def, inst)->reserved |= private_copy ? kCopyPrivate : kCopyProtected;
    if (two_copies || two_assigns) {
        u8& kept = info_of(s, def, inst)->reserved;
        kept &= kObjectMade | kCopyPrivate | kCopyProtected;
        if (two_copies) {
            kept = static_cast<u8>(kept | ((facts & kClassNonTrivialCopy) ? 0 : kConstCopyTrivial) | ((facts & kClassThrowingCopy) ? 0 : kConstCopyQuiet) | (const_copy_deleted ? kConstCopyDeleted : 0));
        }
        if (two_assigns && (assign_parts & kClassDeletedCopyAssign)) kept |= kConstAssignDeleted;
        if (two_assigns && !(assign_parts & (kClassNonTrivialCopyAssign | kClassDeletedCopyAssign)) && !(facts & (kClassPolymorphic | kClassVirtualBases))) kept |= kConstAssignTrivial;
    }
    if (constrained_dtor ? chosen_quiet : plain_quiet) facts &= ~kClassThrowingDtor;
    return facts | non_const_copy;
}

// The facts of a record type (declaration, instance).
// Whether the class itself declares its move constructor (or its move assignment, `assign`) "= delete":
// from an rvalue of itself it is the one chosen, and nothing then makes the object.
static bool declares_deleted_move(Sema* s, Entity cls, bool assign) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind != DeclKind::Function) continue;
        if (member.name != (assign ? kNameOperatorTok + static_cast<u32>(Tok::Equal) : kNameConstructor)) continue;
        const DeclSyntax* sx = syntax_or_null(s, c);
        if (sx == nullptr || !(sx->extra & kSyntaxDeleted)) continue;
        // (One whose requires-clause does not hold in this instance is none, "operator=(TOptional&&) requires (!movable<T>) = delete;".)
        if (has_trailing_requires(s, c) && trailing_clause_holds(s, c, env) != 1) continue;
        QualType type = decl_type(s, c, env);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c < 1) continue;
        QualType first = s->type_lists.data[ft.b];
        if (is_unresolved(s, first)) continue;
        const Type pt = canonical_type(s, first);
        if (pt.kind != TypeKind::RValueRef || qt_quals(canonical(s, pt.a)) != 0) continue;  // ("T&&", not "const T&&")
        const Type target = canonical_type(s, pt.a);
        if (target.kind == TypeKind::Record && target.a == tag_key(s, cls.decl) && (target.d == cls.inst || target.d == env)) return true;
    }
    return false;
}

// Whether every copy constructor (or copy assignment operator, `assign`) class `cls` declares is declared to throw nothing, as the
// "__has_nothrow_copy" and "__has_nothrow_assign" traits ask: templates are none of them. -1 where it declares none, or one of them is
// not told by its declaration alone (defaulted, deleted or constrained).
static int declared_copies_quiet(Sema* s, Entity cls, bool assign) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return -1;
    int quiet = -1;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind != DeclKind::Function) continue;
        if (member.name != (assign ? kNameOperatorTok + static_cast<u32>(Tok::Equal) : kNameConstructor)) continue;
        u32 required = 0;
        u32 count = 0;
        for (u32 param = member.first_child; param != 0; param = p->decls.data[param].next) {
            if (p->decls.data[param].kind != DeclKind::Param) continue;
            ++count;
            if (p->decls.data[param].init == 0) required = count;
        }
        if (count == 0 || required > 1) continue;
        QualType type = decl_type(s, c, env);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c < 1) return -1;
        QualType first = s->type_lists.data[ft.b];
        if (is_unresolved(s, first)) return -1;
        const Type pt = canonical_type(s, first);
        if (pt.kind == TypeKind::RValueRef || (pt.kind != TypeKind::LValueRef && !assign)) continue;
        const Type target = pt.kind == TypeKind::LValueRef ? canonical_type(s, pt.a) : pt;
        if (target.kind != TypeKind::Record || target.a != tag_key(s, cls.decl) || (target.d != cls.inst && target.d != env)) continue;
        const DeclSyntax* sx = syntax_or_null(s, c);
        if ((sx != nullptr && (sx->extra & (kSyntaxDeleted | kSyntaxDefaulted))) || has_trailing_requires(s, c)) return -1;
        const int says = nothrow_in(s, c, env);
        if (says < 0) return -1;
        if (says == 0) return 0;
        quiet = 1;
    }
    return quiet;
}

// Whether class `cls` declares a constructor template that may be called with nothing, "template <class... Ts> A(Ts&&...)": clang counts
// it as a default constructor that is not trivial, whatever its requires-clause says, where the class itself is asked about.
static bool default_constructor_template(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, decl, inst, &def, &env, &why)) return false;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind != DeclKind::FunctionTemplate || member.name != kNameConstructor || member.target == 0) continue;
        bool needs = false;
        for (u32 param = p->decls.data[member.target].first_child; param != 0 && !needs; param = p->decls.data[param].next) {
            const Decl& d = p->decls.data[param];
            needs = d.kind == DeclKind::Param && d.init == 0 && !(d.flags & kDeclPack);
        }
        if (!needs) return true;
    }
    return false;
}

bool class_facts(Sema* s, u32 decl, u32 inst, u32* out, Why* why, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    if (depth > kClassDepth) {
        *why = Why::Cycle;
        return false;
    }
    if (!class_pattern(s, decl, inst, &def, &env, why)) return false;
    {
        DeclInfo* info = info_of(s, def, env);
        if (info->state & kInfoFactsDone) {
            *out = info->class_facts;
            return true;
        }
        if (info->state & kInfoFactsBusy) {
            *why = Why::Cycle;
            return false;
        }
        info->state |= kInfoFactsBusy;
    }
    const u32 waits = s->closure_waits;
    u32 facts = compute_facts(s, def, env, depth);
    DeclInfo* info = info_of(s, def, env);
    if ((facts & kClassUnknown) && s->closure_waits != waits) {
        info->state = static_cast<u16>(info->state & ~kInfoFactsBusy);
        *out = facts;
        return true;
    }
    info->class_facts = facts;
    info->state = static_cast<u16>((info->state & ~kInfoFactsBusy) | kInfoFactsDone);
    *out = facts;
    return true;
}

// ---- the traits -----------------------------------------------------------------------------


Answer answer(bool b) { return b ? Answer::Yes : Answer::No; }

bool is_floating(Builtin b) {
    switch (b) {
        case Builtin::Float16: case Builtin::Float: case Builtin::Double: case Builtin::LongDouble: case Builtin::Float128:
        case Builtin::BFloat16: return true;
        default: return false;
    }
}

bool is_scalar_type(const Type& c) {
    switch (c.kind) {
        case TypeKind::Builtin: return c.builtin != Builtin::Void;
        case TypeKind::Pointer: case TypeKind::MemberPointer: case TypeKind::Enum: return true;
        default: return false;
    }
}

// The type with arrays taken off.
Type element_type(Sema* s, QualType t, u32* quals) {
    QualType c = canonical(s, t);
    Type ty = type_of(s, c);
    *quals = qt_quals(c);
    while (ty.kind == TypeKind::Array) {
        *quals = qt_quals(ty.a);
        ty = canonical_type(s, ty.a);
    }
    return ty;
}

// Whether function `fn` is written constexpr or consteval.
bool written_constexpr(const Sema* s, u32 fn) {
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return false;
    for (u32 t = sx->spec_first; t < sx->spec_end; ++t) {
        Kw k = kw_at(s, t);
        if (k == Kw::constexpr_ || k == Kw::consteval_) return true;
    }
    return false;
}

// Whether a class written with a volatile-qualified member function of any name (rare enough that
// one that has any is not judged).
static bool has_volatile_member_function(Sema* s, const Type& c) {
    const Parser* p = s->p;
    u32 cls = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &cls, &env, &why)) return true;
    u32 scope = p->decls.data[cls].own_scope;
    if (scope == 0) return true;
    const u32* assigns = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
    u32 steps = 0;
    for (u32 x = assigns != nullptr ? *assigns : 0; x != 0; x = p->decls.data[x].prev_named) {
        if (++steps > 256) return true;
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        const DeclSyntax* fx = syntax_or_null(s, d.kind == DeclKind::FunctionTemplate ? d.target : x);
        if (fx == nullptr) return true;
        for (u32 t = d.tok; t < fx->decl_end; ++t) {
            if (kw_at(s, t) == Kw::volatile_) return true;
        }
    }
    return false;
}

}  // namespace
bool trait_value(Sema* s, Trait trait, const QualType* types, u32 count, Value* out, Why* why);
namespace {

// Whether the class defined at `def` declares a default constructor "= default" in itself. (As clang has it, one whose requires-clause does
// not hold counts for what makes the class a literal type.)
static bool defaulted_default(Sema* s, u32 def) {
    const Parser* p = s->p;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind != DeclKind::Function || member.name != kNameConstructor || (member.flags & kDeclFriend)) continue;
        const DeclSyntax* sx = syntax_or_null(s, c);
        bool takes = false;
        for (u32 param = member.first_child; param != 0 && !takes; param = p->decls.data[param].next) takes = p->decls.data[param].kind == DeclKind::Param;
        if (!takes && sx != nullptr && (sx->extra & kSyntaxDefaulted)) return true;
    }
    return false;
}

// Whether the program gives class `cls` a destructor with a body, not "= default" or "= delete": 1 if so, 0 if not, -1 if it is
// not told (one of several by a requires-clause).
static int provides_destructor(Sema* s, Entity cls) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || p->decls.data[def].kind != DeclKind::Class || p->decls.data[def].own_scope == 0) return -1;
    const u32* found = p->names.find((u64{p->decls.data[def].own_scope} << 32) | kNameDestructor);
    if (found == nullptr) return 0;
    const DeclSyntax* sx = syntax_or_null(s, *found);
    if (sx == nullptr || has_trailing_requires(s, *found)) return -1;
    return (sx->extra & (kSyntaxDefaulted | kSyntaxDeleted)) ? 0 : 1;
}

// Whether `ask` holds for the class of a base (of `bases`) or of a member of class definition `def` in `env`, the unnamed structs and unions
// in it among the members. Passed over: a base that is a lambda's closure, a member of no class, and one whose type is not told.
template <typename Ask>
static bool any_class_held(Sema* s, u32 def, u32 env, const BaseSpec* bases, u32 base_count, const Ask& ask) {
    const Parser* p = s->p;
    for (u32 i = 0; i < base_count; ++i) {
        if (bases[i].decl != 0 && ask(Entity{bases[i].decl, bases[i].inst})) return true;
    }
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        const bool unnamed = d.kind == DeclKind::Class && (d.reserved & kClassAnonymousMember) != 0;
        if (d.kind != DeclKind::Field && !unnamed) continue;
        const QualType type = unnamed ? type_record(s, tag_key(s, child), env) : decl_type(s, child, env);
        Entity held = {};
        if (type != 0 && !is_unresolved(s, type) && member_class(s, type, &held) && ask(held)) return true;
    }
    return false;
}

// Whether a member or a base of the class defined by `def`, or a part of one, is of a class whose destructor is written
// "= delete" and not constexpr, or that has a virtual base and is given its destructor.
static bool holds_deleted_end(Sema* s, u32 def, u32 env, u32 depth);

static bool class_end_deleted(Sema* s, Entity cls, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > kClassDepth || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || p->decls.data[def].own_scope == 0) return false;
    const u32* found = p->names.find((u64{p->decls.data[def].own_scope} << 32) | kNameDestructor);
    const DeclSyntax* sx = found != nullptr ? syntax_or_null(s, *found) : nullptr;
    if (sx != nullptr && (sx->extra & kSyntaxDeleted) && !written_constexpr(s, *found)) return true;
    if (sx == nullptr || (sx->extra & kSyntaxDefaulted)) {
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        if (class_bases(s, def, env, &bases, &base_count, &why)) {
            for (u32 i = 0; i < base_count; ++i) {
                if (bases[i].is_virtual) return true;
            }
        }
    }
    return holds_deleted_end(s, def, env, depth);
}

static bool holds_deleted_end(Sema* s, u32 def, u32 env, u32 depth) {
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    Why why = Why::None;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) base_count = 0;
    return any_class_held(s, def, env, bases, base_count, [&](Entity held) { return class_end_deleted(s, held, depth + 1); });
}

// Whether the destructor of class `cls` is constexpr, or would be if it were not trivial, [dcl.constexpr]/5: it is written so, or it is
// given or "= default" and those of each base and member are.
static Answer constexpr_end(Sema* s, Entity cls, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > kClassDepth || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || p->decls.data[def].kind != DeclKind::Class) return Answer::Unknown;
    const u32 scope = p->decls.data[def].own_scope;
    if (scope == 0) return Answer::Unknown;
    const u32* found = p->names.find((u64{scope} << 32) | kNameDestructor);
    if (found != nullptr) {
        const DeclSyntax* sx = syntax_or_null(s, *found);
        if (written_constexpr(s, *found)) return Answer::Yes;
        if (sx == nullptr || !(sx->extra & kSyntaxDefaulted)) return Answer::No;
    }
    // (That of a union ends no member, and is constexpr whatever theirs are: clang 20, where clang 18 asks them. Not where
    // one of them is of a class whose destructor is written deleted.)
    const DeclSyntax* written = syntax_or_null(s, def);
    if (written != nullptr && kw_at(s, written->spec_first) == Kw::union_) return answer(!holds_deleted_end(s, def, env, depth));
    Answer result = Answer::Yes;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    for (u32 i = 0; i < base_count; ++i) {
        // (None is where a base is virtual.)
        const Answer one = bases[i].is_virtual ? Answer::No : bases[i].decl == 0 ? closure_ends(s, bases[i].inst, depth + 1) : constexpr_end(s, Entity{bases[i].decl, bases[i].inst}, depth + 1);
        if (one == Answer::No) return one;
        if (one == Answer::Unknown) result = one;
    }
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        const bool unnamed = member.kind == DeclKind::Class && (member.reserved & kClassAnonymousMember) != 0;
        if (member.kind != DeclKind::Field && !unnamed) continue;
        const QualType type = unnamed ? type_record(s, tag_key(s, c), env) : decl_type(s, c, env);
        if (type == 0 || is_unresolved(s, type)) {
            result = Answer::Unknown;
            continue;
        }
        Entity held = {};
        if (!member_class(s, type, &held)) continue;
        const Answer one = constexpr_end(s, held, depth + 1);
        if (one == Answer::No) return one;
        if (one == Answer::Unknown) result = one;
    }
    return result;
}

// Whether class `cls` declares a constructor that is written constexpr and is no copy or move.
static Answer constexpr_constructor(Sema* s, Entity cls, u32 depth = 0) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || p->decls.data[def].kind != DeclKind::Class) return Answer::Unknown;
    const u32 scope = p->decls.data[def].own_scope;
    if (scope == 0) return Answer::Unknown;
    const u32* ctors = p->names.find((u64{scope} << 32) | kNameConstructor);
    u32 steps = 0;
    for (u32 x = ctors != nullptr ? *ctors : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || (d.kind != DeclKind::Function && d.kind != DeclKind::FunctionTemplate)) continue;
        if (++steps > 256) return Answer::Unknown;
        // (A constructor template is never a copy or a move.)
        if (d.kind == DeclKind::FunctionTemplate) {
            if (d.target != 0 && written_constexpr(s, d.target)) return Answer::Yes;
            continue;
        }
        if (!written_constexpr(s, x)) continue;
        // (Not a copy or a move: whose first parameter is a reference to the class.)
        const QualType type = decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function) return Answer::Unknown;
        if (ft.c == 0) return Answer::Yes;
        const Type first = canonical_type(s, s->type_lists.data[ft.b]);
        const Type target = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical_type(s, first.a) : Type{};
        if (target.kind != TypeKind::Record || target.a != cls.decl || target.d != cls.inst) return Answer::Yes;
    }
    // (One it inherits, "using B::B;", is constexpr where the base's is.)
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (class_inherits_constructors(s, def) && class_bases(s, def, env, &bases, &base_count, &why)) {
        for (u32 i = 0; i < base_count; ++i) {
            if (bases[i].decl != 0 && depth < kClassDepth && constexpr_constructor(s, Entity{bases[i].decl, bases[i].inst}, depth + 1) == Answer::Yes) return Answer::Yes;
        }
    }
    return Answer::No;
}

// Whether the default constructor of class `cls` is constexpr, one it is given or defaults, or one it declares so: that is where
// those of its bases and of the members with no initializer are, and no base is virtual, [dcl.constexpr]/4.
static Answer constexpr_default(Sema* s, Entity cls, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    u32 facts = 0;
    if (depth > kClassDepth || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || !class_facts(s, cls.decl, cls.inst, &facts, &why, depth)) return Answer::Unknown;
    if ((facts & kClassUserCtor) && !defaulted_default(s, def)) {
        for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
            const Decl& member = p->decls.data[c];
            if (member.kind != DeclKind::Function || member.name != kNameConstructor || (member.flags & kDeclFriend) || !written_constexpr(s, c)) continue;
            bool takes = false;
            for (u32 param = member.first_child; param != 0 && !takes; param = p->decls.data[param].next) {
                takes = p->decls.data[param].kind == DeclKind::Param && p->decls.data[param].init == 0 && !(p->decls.data[param].flags & kDeclPack);
            }
            if (!takes) return Answer::Yes;
        }
        return Answer::No;
    }
    if (facts & kClassVirtualBases) return Answer::No;
    Answer result = Answer::Yes;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    for (u32 i = 0; i < base_count; ++i) {
        const Answer one = bases[i].decl == 0 ? answer(lambda_captures_nothing(s, canonical_type(s, bases[i].inst).a)) : constexpr_default(s, Entity{bases[i].decl, bases[i].inst}, depth + 1);
        if (one == Answer::No) return one;
        if (one == Answer::Unknown) result = one;
    }
    if (p->decls.data[def].flags & kDeclUnion) return result;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        const bool unnamed = member.kind == DeclKind::Class && (member.reserved & kClassAnonymousMember) != 0;
        if ((member.kind != DeclKind::Field || member.init != 0) && !unnamed) continue;
        const QualType type = unnamed ? type_record(s, tag_key(s, c), env) : decl_type(s, c, env);
        if (type == 0 || is_unresolved(s, type)) {
            result = Answer::Unknown;
            continue;
        }
        u32 quals = 0;
        const Type element = element_type(s, type, &quals);
        if (element.kind == TypeKind::Closure && !lambda_captures_nothing(s, element.a)) return Answer::No;
        Entity held = {};
        if (!member_class(s, type, &held)) continue;
        const Answer one = constexpr_default(s, held, depth + 1);
        if (one == Answer::No) return one;
        if (one == Answer::Unknown) result = one;
    }
    return result;
}

// The answers about classes that are asked again and again (Sema::class_answers): classes share members and bases, and walking
// each as a tree takes time exponential in the depth. One that could not be told is asked again once anything more has been
// instantiated, and none is kept that was reached inside a question about itself.
// The questions that are no trait of trait_value's, beside those that are (Trait << 2 | the count of types).
enum : u32 { kAskUniqueBits = 1u << 16, kAskDefaultByMembers = kAskUniqueBits + 2, kAskAbstract = kAskUniqueBits + 3, kAskNoPure = kAskUniqueBits + 4,
             kAskComparison = kAskUniqueBits + 5, kAskGivenEquality = kAskUniqueBits + 6 };

static u64 class_answer_key(Sema* s, u32 question, QualType a, QualType b) {
    const u32 parts[4] = {question, a, b, (s->access_inside != 0 ? 1u : 0u) | (s->end_let != 0 && a == s->end_let ? 2u : 0u) |
                          (s->ending_ignored != 0 ? 4u : 0u)};  // (whether making it throws is another question with its ending left out)
    return hash_bytes(parts, sizeof(parts));
}

static const u64* class_answer(Sema* s, u64 key) {
    const u64* known = s->class_answers.find(key);
    return known != nullptr && ((*known & 3) != static_cast<u64>(Answer::Unknown) + 1 || (*known >> 2) == s->insts.count) ? known : nullptr;
}

// (`number`: what a yes comes with.)
static void keep_class_answer(Sema* s, u64 key, Answer result, u32 cut_before, u64 number = 0) {
    if (s->models_cut != cut_before) return;
    s->class_answers.put(key, (static_cast<u64>(result) + 1) | (result == Answer::Unknown ? u64{s->insts.count} : number) << 2);
}

// How many bits of an object of `type` its value is made of, if every one of its bytes is
// part of its value and two objects of one value are the same bytes (__has_unique_object_representations):
// -1 if not, -2 if not known.
// (With `any_copy`, of a class that need not be trivially copyable, as
// __is_trivially_equality_comparable asks it.)
static i64 record_unique_bits(Sema* s, QualType type, const Type& c, Why* why, u32 depth, bool any_copy);

static i64 unique_bits(Sema* s, QualType type, Why* why, u32 depth, bool any_copy = false) {
    if (type == 0 || is_unresolved(s, type) || depth > kClassDepth) return -2;
    const Type c = canonical_type(s, type);
    switch (c.kind) {
        case TypeKind::Builtin:
            switch (c.builtin) {
                case Builtin::Bool: case Builtin::Char: case Builtin::SChar: case Builtin::UChar: case Builtin::Char8: return 8;
                case Builtin::WChar: case Builtin::Char16: case Builtin::Short: case Builtin::UShort: return 16;
                case Builtin::Char32: case Builtin::Int: case Builtin::UInt: case Builtin::Long: case Builtin::ULong: return 32;
                case Builtin::LongLong: case Builtin::ULongLong: return 64;
                case Builtin::Int128: case Builtin::UInt128: return 128;
                case Builtin::Float16: case Builtin::Float: case Builtin::Double: case Builtin::LongDouble: case Builtin::Float128: case Builtin::BFloat16:
                    return -1;  // (+0 and -0 are equal, and NaNs of other bits)
                case Builtin::BitInt: case Builtin::UBitInt: {
                    // (Its bits, unless it is padded.)
                    u64 size = 0;
                    u32 align = 0;
                    if (!sema_size_align(s, type, &size, &align, why)) return -2;
                    return size * 8 == c.a ? static_cast<i64>(c.a) : -1;
                }
                default: return -1;
            }
        case TypeKind::Enum: {
            u64 size = 0;
            u32 align = 0;
            if (!sema_size_align(s, type, &size, &align, why)) return -2;
            return static_cast<i64>(size * 8);
        }
        case TypeKind::Pointer:
            return c.flags & kTypePointer32 ? 32 : 64;
        case TypeKind::LValueRef: case TypeKind::RValueRef: return depth == 0 ? -1 : 64;  // (a member; no reference alone)
        case TypeKind::Array: {
            // (Of unknown bound: its elements' answer, remove_all_extents as the library asks.)
            if ((c.flags & kTypeIncomplete) && c.b == 0) return unique_bits(s, c.a, why, depth + 1, any_copy);
            if ((c.flags & kTypeIncomplete) || c.b == 0) return -1;
            i64 one = unique_bits(s, c.a, why, depth + 1, any_copy);
            return one < 0 ? one : one * static_cast<i64>(c.b);
        }
        case TypeKind::Record: break;
        case TypeKind::Closure: {
            // (A lambda's: as a class with a member for each capture.)
            u64 size = 0;
            u32 align = 0;
            QualType held[16] = {};
            u32 count = 0;
            if (lambda_captures_nothing(s, c.a)) return depth == 0 ? -1 : 0;
            const Answer copyable = class_trait(s, Trait::IsTriviallyCopyable, type, why);
            if (copyable != Answer::Yes) return copyable == Answer::No ? -1 : -2;
            if (!body_closure_members(s, type_closure(s, c.a, c.d, c.b), held, 16, &count) || !sema_size_align(s, type, &size, &align, why))
                return -2;
            i64 total = 0;
            for (u32 i = 0; i < count; ++i) {
                const i64 bits = unique_bits(s, held[i], why, depth + 1, any_copy);
                if (bits < 0) return bits;
                total += bits;
            }
            return total == static_cast<i64>(size) * 8 ? total : -1;
        }
        case TypeKind::MemberPointer: {
            // (Its slots, but for a member function's of a class of multiple inheritance: a
            // pointer and an int, padded to 16 bytes, as clang's MicrosoftCXXABI has it.)
            u32 model = 0;
            if (!inheritance_model(s, c.b, &model)) return -2;
            bool function = canonical_type(s, c.a).kind == TypeKind::Function;
            if (function && (model == 1 || model == 3)) return -1;
            u64 size = 0;
            u32 align = 0;
            if (!sema_size_align(s, type, &size, &align, why)) return -2;
            return static_cast<i64>(size * 8);
        }
        default: return -1;
    }
    const u64 key = class_answer_key(s, kAskUniqueBits + (any_copy ? 1u : 0u), canonical(s, type) & ~kQualMask, 0);
    if (const u64* known = class_answer(s, key)) {
        const Answer kept = static_cast<Answer>((*known & 3) - 1);
        return kept == Answer::Yes ? static_cast<i64>(*known >> 2) : kept == Answer::No ? -1 : -2;
    }
    const u32 cut_before = s->models_cut;
    const i64 bits = record_unique_bits(s, type, c, why, depth, any_copy);
    keep_class_answer(s, key, bits == -2 ? Answer::Unknown : answer(bits >= 0), cut_before, bits > 0 ? static_cast<u64>(bits) : 0);
    return bits;
}

// The same of a class, `c` being its type.
static i64 record_unique_bits(Sema* s, QualType type, const Type& c, Why* why, u32 depth, bool any_copy) {
    if (!any_copy) {
        Answer copyable = class_trait(s, Trait::IsTriviallyCopyable, type, why);
        if (copyable == Answer::No) return -1;
        if (copyable != Answer::Yes) return -2;
    }
    const RecordLayout* layout = layout_of(s, c.a, c.d, why);
    if (layout == nullptr) return -2;
    if (layout->vbase_count != 0) return -1;
    const Parser* p = s->p;
    if (layout->flags & kLayoutUnion) {
        // (A union: when each member's bits are all of it, [meta.unary.prop]'s rule as clang
        // has it.)
        if (layout->field_count == 0) return -1;
        for (u32 i = 0; i < layout->field_count; ++i) {
            u32 field = s->field_decls.data[layout->first_field + i];
            // (As the type of a bit-field has it, not its width.)
            QualType member = p->decls.data[field].kind == DeclKind::Field ? decl_type(s, field, layout->inst) : type_record(s, tag_key(s, field), layout->inst);
            i64 bits = unique_bits(s, member, why, depth + 1, any_copy);
            if (bits < 0) return bits;
            if (bits != static_cast<i64>(layout->size) * 8) return -1;
        }
        return static_cast<i64>(layout->size) * 8;
    }
    bool holds_any = false;  // a member that is no padding
    i64 total = 0;
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        if (base.decl == 0) {  // (a lambda's closure)
            if (closure_is_empty(s, base.inst)) continue;
            const i64 bits = unique_bits(s, base.inst, why, depth + 1, any_copy);
            if (bits < 0) return bits;
            total += bits;
            continue;
        }
        i64 bits = unique_bits(s, type_record(s, base.decl, base.inst), why, depth + 1, any_copy);
        if (bits < 0) return bits;
        total += bits;
    }
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        const Decl& fd = p->decls.data[field];
        if (fd.kind != DeclKind::Field) {
            i64 bits = unique_bits(s, type_record(s, tag_key(s, field), layout->inst), why, depth + 1, any_copy);
            if (bits < 0) return bits;
            total += bits;
            holds_any = true;
            continue;
        }
        bool is_bit_field = false;
        u32 width = field_bit_width(s, field, layout->inst, &is_bit_field);
        if (is_bit_field && fd.name == 0) continue;  // (padding)
        holds_any = true;
        if (is_bit_field) {
            // (One wider than its type: the rest is padding.)
            const Type bc = canonical_type(s, decl_type(s, field, layout->inst));
            if (bc.kind == TypeKind::Builtin && (bc.builtin == Builtin::BitInt || bc.builtin == Builtin::UBitInt) && width > bc.a) return -1;
            total += width;
            continue;
        }
        i64 bits = unique_bits(s, decl_type(s, field, layout->inst), why, depth + 1, any_copy);
        if (bits < 0) return bits;
        total += bits;
    }
    // (An empty class is one byte that is no part of its value.)
    return total == static_cast<i64>(layout->size) * 8 ? total : (total == 0 && !holds_any ? 0 : -1);
}

// Whether "a == b" of a class compares as a defaulted operator== of its own does, all the way
// down (clang's HasNonDeletedDefaultedEqualityComparison): it declares one that is defaulted,
// each base does too, and each member is no reference or enum and, of a class, does too.
static Answer defaulted_equality(Sema* s, QualType type, u32 depth) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, type);
    if (depth > kClassDepth || c.kind != TypeKind::Record) return Answer::Unknown;
    if (p->decls.data[c.a].flags & kDeclUnion) return Answer::No;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why) || p->decls.data[def].own_scope == 0) return Answer::Unknown;
    u32 scope = p->decls.data[def].own_scope;
    const u32* equals = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::EqualEqual)));
    bool defaulted = false;
    bool declared = false;
    bool hidden = false;
    // (Or as a friend of two of its objects.)
    for (u32 x = p->decls.data[def].first_child; x != 0; x = p->decls.data[x].next) {
        const Decl& d = p->decls.data[x];
        if (!(d.flags & kDeclFriend) || d.kind != DeclKind::Function || d.name != kNameOperatorTok + static_cast<u32>(Tok::EqualEqual)) continue;
        const DeclSyntax* fx = syntax_or_null(s, x);
        if (fx != nullptr && (fx->extra & kSyntaxDefaulted) && !(fx->extra & kSyntaxDeleted)) defaulted = declared = true;
    }
    if (equals == nullptr && !defaulted) return Answer::No;
    for (u32 x = equals != nullptr ? *equals : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function) continue;
        declared = true;
        const DeclSyntax* fx = syntax_or_null(s, x);
        if (fx == nullptr || ((fx->extra & kSyntaxDefaulted) && !(fx->extra & kSyntaxDeleted))) defaulted = true;
        // (One that is not public compares nothing for who asks here, nor for a class that holds one.)
        const u8 access = d.reserved & kDeclAccessMask;
        hidden = hidden || access == kDeclPrivate || access == kDeclProtected;
    }
    if (!declared) return Answer::Unknown;  // (a template of it: not judged)
    if (!defaulted || hidden) return Answer::No;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    Answer result = Answer::Yes;
    for (u32 i = 0; i < base_count; ++i) {
        Answer one = defaulted_equality(s, type_of_base(s, bases[i]), depth + 1);
        if (one == Answer::No) return Answer::No;
        if (one == Answer::Unknown) result = Answer::Unknown;
    }
    for (u32 x = p->decls.data[def].first_child; x != 0; x = p->decls.data[x].next) {
        if (p->decls.data[x].kind != DeclKind::Field) continue;
        QualType member = decl_type(s, x, env);
        if (member == 0 || is_unresolved(s, member)) return Answer::Unknown;
        Type mc = canonical_type(s, member);
        while (mc.kind == TypeKind::Array) mc = canonical_type(s, mc.a);
        if (mc.kind == TypeKind::LValueRef || mc.kind == TypeKind::RValueRef || mc.kind == TypeKind::Enum) return Answer::No;
        if (mc.kind != TypeKind::Record) continue;
        Answer one = defaulted_equality(s, type_record(s, mc.a, mc.d), depth + 1);
        if (one == Answer::No) return Answer::No;
        if (one == Answer::Unknown) result = Answer::Unknown;
    }
    return result;
}

// Whether part `part` of a class, a base or a member, keeps its defaulted comparison `fn` from being one ([class.compare.default],
// [class.spaceship]). `ordering`: for operator<=>, the type it is declared to return, 0 for "auto".
static Answer part_deletes_comparison(Sema* s, u32 fn, u32 inst, Tok op, QualType part, QualType ordering) {
    if (part == 0 || is_unresolved(s, part)) return Answer::Unknown;
    Type c = canonical_type(s, part);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) return Answer::Yes;
    while (c.kind == TypeKind::Array && !is_unresolved(s, c.a)) c = canonical_type(s, part = c.a);
    QualType gives = 0;
    int usable = op == Tok::Spaceship && (c.kind == TypeKind::MemberPointer || (c.kind == TypeKind::Builtin && c.builtin == Builtin::NullPtr)) ? 0 : part_compares(s, fn, inst, op, part, &gives);
    if (usable < 0) return Answer::Unknown;
    if (op != Tok::Spaceship) return answer(usable == 0);
    const QualType categories[3] = {std_ordering(s, str_lit("strong_ordering")), std_ordering(s, str_lit("weak_ordering")), std_ordering(s, str_lit("partial_ordering"))};
    const auto category = [&](QualType type) {
        for (QualType one : categories) {
            if (one != 0 && (canonical(s, one) & ~kQualMask) == (canonical(s, type) & ~kQualMask)) return true;
        }
        return false;
    };
    if (ordering == 0) return answer(usable == 0 || !category(gives));
    if (usable == 1) {
        Expr made = {};
        made.type = gives;
        made.category = kPrvalue;
        const int converts = expr_converts(s, made, ordering);
        return converts < 0 ? Answer::Unknown : answer(converts == 0);
    }
    if (!category(ordering)) return Answer::Yes;
    if (c.kind == TypeKind::Record) {
        // (A "<=>" that is chosen and may not be used, or two that are equally good: none at all is another matter.)
        Expr operands[2] = {};
        operands[0].type = operands[1].type = canonical(s, part) | kQualConst;
        operands[0].category = operands[1].category = kLvalue;
        const OverloadResult r = resolve_operator(s, fn, kNameOperatorTok + static_cast<u32>(Tok::Spaceship), operands, 2, false);
        if (r.kind == Overload::Chosen || (r.why == kWhyAmbiguous && r.surely_ambiguous)) return Answer::Yes;
    }
    // (Made of its "==" and its "<".)
    usable = part_compares(s, fn, inst, Tok::EqualEqual, part, &gives);
    if (usable == 1) usable = part_compares(s, fn, inst, Tok::Less, part, &gives);
    return usable < 0 ? Answer::Unknown : answer(usable == 0);
}

// part_deletes_comparison of each base and member of the class laid out as `layout`, those of an unnamed struct in it too.
static Answer comparison_deleted_parts(Sema* s, u32 fn, u32 inst, Tok op, QualType ordering, const RecordLayout& layout, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (depth > 16 || !class_pattern(s, layout.decl, layout.inst, &def, &env, &why)) return Answer::Unknown;
    Answer result = Answer::No;
    for (u32 i = 0; i == 0 || i < count; ++i) {
        if (!class_bases(s, def, env, &bases, &count, &why)) return Answer::Unknown;  // (read again: asking may move the list)
        if (i >= count) break;
        const Answer one = part_deletes_comparison(s, fn, inst, op, type_of_base(s, bases[i]), ordering);
        if (one == Answer::Yes) return one;
        if (one == Answer::Unknown) result = one;
    }
    for (u32 i = 0; i < layout.field_count; ++i) {
        const u32 field = s->field_decls.data[layout.first_field + i];
        Answer one = Answer::Unknown;
        if (p->decls.data[field].kind != DeclKind::Field) {
            if (p->decls.data[field].flags & kDeclUnion) return Answer::Yes;  // (an unnamed union: its members may not be there)
            const RecordLayout* inner = layout_of(s, field, layout.inst, &why);
            if (inner != nullptr) {
                const RecordLayout own = *inner;  // (a copy: what is asked below may move them)
                one = comparison_deleted_parts(s, fn, inst, op, ordering, own, depth + 1);
            }
        } else {
            bool bit_field = false;
            field_bit_width(s, field, layout.inst, &bit_field);
            if (bit_field && p->decls.data[field].name == 0) continue;
            one = part_deletes_comparison(s, fn, inst, op, decl_type(s, field, layout.inst), ordering);
        }
        if (one == Answer::Yes) return one;
        if (one == Answer::Unknown) result = one;
    }
    return result;
}

static Answer comparison_deleted_walk(Sema* s, u32 fn, u32 inst, Tok op) {
    const QualType type = decl_type(s, fn, inst);
    const Type ft = type != 0 ? canonical_type(s, type) : Type{};
    const u32 around = class_around(s, fn);
    const QualType self = around != 0 ? type_record(s, tag_key(s, around), inst) : 0;
    if (self == 0 || is_unresolved(s, self) || canonical_type(s, self).kind != TypeKind::Record) return Answer::Unknown;
    if (op != Tok::EqualEqual && op != Tok::Spaceship) {
        // ("!=" is by the class's "==", and "<" and the like by its "<=>".)
        QualType gives = 0;
        const int usable = part_compares(s, fn, inst, op == Tok::ExclaimEqual ? Tok::EqualEqual : Tok::Spaceship, self, &gives);
        return usable < 0 ? Answer::Unknown : answer(usable == 0);
    }
    QualType ordering = 0;
    if (op == Tok::Spaceship) {
        if (std_ordering(s, str_lit("strong_ordering")) == 0 || std_ordering(s, str_lit("partial_ordering")) == 0) return Answer::Unknown;
        const DeclSyntax* sx = syntax_or_null(s, fn);
        bool deduced = false;
        for (u32 t = sx->spec_first; t < sx->spec_end; ++t) deduced = deduced || kw_at(s, t) == Kw::auto_;
        if (!deduced) {
            if (ft.kind != TypeKind::Function || is_unresolved(s, ft.a)) return Answer::Unknown;
            ordering = canonical(s, ft.a) & ~kQualMask;
        }
    }
    Why why = Why::None;
    const Type c = canonical_type(s, self);
    const RecordLayout* found = layout_of(s, c.a, c.d, &why);
    if (found == nullptr) return Answer::Unknown;
    const RecordLayout layout = *found;  // (a copy: what is asked below may move them)
    if ((layout.flags & kLayoutUnion) && layout.field_count != 0) return Answer::Yes;  // (of a union with no members it is made)
    return comparison_deleted_parts(s, fn, inst, op, ordering, layout, 0);
}

}  // namespace

Answer comparison_deleted(Sema* s, u32 fn, u32 inst, bool given) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.kind != DeclKind::Function || d.name < kNameOperatorTok) return Answer::No;
    const Tok op = given ? Tok::EqualEqual : static_cast<Tok>(d.name - kNameOperatorTok);
    if (op != Tok::EqualEqual && op != Tok::ExclaimEqual && op != Tok::Spaceship && op != Tok::Less && op != Tok::Greater && op != Tok::LessEqual && op != Tok::GreaterEqual) return Answer::No;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr || (sx->extra & (kSyntaxDefaulted | kSyntaxDeleted)) != kSyntaxDefaulted) return Answer::No;
    if ((inst == 0 && decl_is_dependent(s, fn)) || s->comparison_depth > kClassDepth) return Answer::Unknown;
    const u64 key = class_answer_key(s, given ? kAskGivenEquality : kAskComparison, fn, inst);
    if (const u64* known = class_answer(s, key)) return static_cast<Answer>((*known & 3) - 1);
    const u32 cut_before = s->models_cut;
    ++s->comparison_depth;
    const Answer result = comparison_deleted_walk(s, fn, inst, op);
    --s->comparison_depth;
    keep_class_answer(s, key, result, cut_before);
    return result;
}

namespace {

// Whether each pure function of the bases of a class (`decl` in `inst`) that declares none itself is overridden. (`unknown`: not all of
// the class's facts are.) Where each base overrides those of its own there is none left; else a table of the class with a slot left pure
// says it is not.
static Answer abstract_by_bases_walk(Sema* s, u32 decl, u32 inst, bool unknown) {
    Why why = Why::None;
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (class_pattern(s, decl, inst, &def, &env, &why) && class_bases(s, def, env, &bases, &count, &why)) {
        // (A copy of the list: what is asked below may move it.)
        Temp temp = temp_begin(&s->scratch);
        Array<QualType> types = {};
        types.init(&s->scratch, count + 1);
        for (u32 i = 0; i < count; ++i) types.push(type_of_base(s, bases[i]));
        bool none = true;
        for (u32 i = 0; i < count && none; ++i) none = types.data[i] != 0 && class_trait(s, Trait::IsAbstract, types.data[i], &why) == Answer::No;
        temp_end(temp);
        if (none) return unknown ? Answer::Unknown : Answer::No;
    }
    const RecordLayout* layout = layout_of(s, decl, inst, &why);
    if (layout == nullptr) return Answer::Unknown;
    u32 cls = layout->decl;
    u32 cls_inst = layout->inst;
    Temp temp = temp_begin(&s->scratch);
    Array<VTableAt> tables = {};
    tables.init(&s->scratch);
    Answer found = sema_vtables(s, cls, cls_inst, &tables) ? Answer::No : Answer::Unknown;
    for (u32 t = 0; t < tables.count && found == Answer::No; ++t) {
        Array<VSlot> slots = {};
        slots.init(&s->scratch);
        if (!sema_vtable_at(s, cls, cls_inst, tables.data[t].offset, &slots)) {
            found = Answer::Unknown;
            break;
        }
        for (u32 i = 0; i < slots.count; ++i) {
            if (slots.data[i].kind == kSlotPure) found = Answer::Yes;
            if (slots.data[i].kind != kSlotDestructor) continue;
            // (Or a pure destructor, "virtual ~X() = 0;", of the class it is for.)
            const Parser* sp = s->p;
            for (u32 child = sp->decls.data[slots.data[i].decl].first_child; child != 0; child = sp->decls.data[child].next) {
                if (sp->decls.data[child].kind != DeclKind::Function || sp->decls.data[child].name != kNameDestructor) continue;
                const DeclSyntax* sx = syntax_or_null(s, child);
                if (sx != nullptr && (sx->extra & kSyntaxPure) != 0) found = Answer::Yes;
            }
        }
    }
    temp_end(temp);
    return found;
}

static Answer abstract_by_bases(Sema* s, u32 decl, u32 inst, bool unknown) {
    const u64 key = class_answer_key(s, kAskAbstract, decl, inst);
    if (const u64* known = class_answer(s, key)) return static_cast<Answer>((*known & 3) - 1);
    const u32 cut_before = s->models_cut;
    const Answer result = abstract_by_bases_walk(s, decl, inst, unknown);
    keep_class_answer(s, key, result, cut_before);
    return result;
}

static bool has_const_assignment(Sema* s, Entity cls);

// Whether the class, which declares constructors and none that takes nothing, has the one that a base whose constructors it inherits is given.
static bool inherits_given_default(Sema* s, u32 decl, u32 inst) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, decl, inst, &def, &env, &why) || !class_inherits_constructors(s, def)) return false;
    const OverloadResult r = constructors_for(s, type_record(s, decl, inst), nullptr, 0, false, false, true);
    return r.kind == Overload::Chosen && r.decl == 0 && r.implicit == kImplicitDefault;
}

// Whether class `cls` holds a const object of a class and has a move assignment, implicit or defaulted: no operator= of that object's class can be
// called on it, and clang does not take the class for a trivially copyable one then.
static bool const_part_not_moved(Sema* s, Entity cls) {
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, cls.decl, cls.inst, &why);
    if (layout == nullptr) return false;
    bool holds = false;
    for (u32 i = 0; i < layout->field_count && !holds; ++i) {
        const u32 field = s->field_decls.data[layout->first_field + i];
        const Decl& fd = s->p->decls.data[field];
        const QualType type = fd.kind == DeclKind::Field ? decl_type(s, field, layout->inst) : type_record(s, tag_key(s, field), layout->inst);
        if (type == 0 || is_unresolved(s, type)) continue;
        u32 quals = 0;
        const Type c = element_type(s, type, &quals);
        if (fd.kind != DeclKind::Field) {
            holds = const_part_not_moved(s, Entity{c.a, c.d});
        } else if (quals & kQualConst) {
            holds = c.kind == TypeKind::Closure || (c.kind == TypeKind::Record && !has_const_assignment(s, Entity{c.a, c.d}));
        }
    }
    if (!holds) return false;
    MoveDeclared declared = {};
    OwnSpecials own = {};
    if (move_declared(s, cls.decl, cls.inst, &declared) && !declared.no_move) return true;
    return own_specials(s, cls, &own) && (own.move[1] == Special::Defaulted || own.move[1] == Special::Deleted);
}

// A trait of a class's special members: `needs_complete` ones are of the element type.
Answer class_trait(Sema* s, Trait trait, QualType type, Why* why);


Answer class_trait(Sema* s, Trait trait, QualType type, Why* why);

Answer class_trait(Sema* s, Trait trait, QualType type, Why* why) {
    u32 quals = 0;
    const Type whole = canonical_type(s, type);
    const Type c = element_type(s, type, &quals);
    bool is_ref = whole.kind == TypeKind::LValueRef || whole.kind == TypeKind::RValueRef;
    if (c.kind == TypeKind::Closure && !is_ref) {
        // A lambda's closure: a class with a public destructor that does not throw (its captures
        // are copies the lambda made, which it can destroy), no virtual members and no bases. It
        // is trivial where every object it holds a copy of is, and one that captures nothing as
        // "struct {}" is.
        const u32 facts = closure_facts(s, type_closure(s, c.a, c.d, c.b), 0);
        const Answer trivial_dtor = (facts & kClassNonTrivialDtor) ? Answer::No : (facts & kClassUnknown) ? Answer::Unknown : Answer::Yes;
        const Answer trivial = (facts & (kClassNonTrivialCopy | kClassNonTrivialMove)) ? Answer::No : trivial_dtor;
        bool unbounded = whole.kind == TypeKind::Array && (whole.flags & kTypeIncomplete);
        switch (trait) {
            case Trait::IsPolymorphic: case Trait::IsAbstract: case Trait::HasVirtualDestructor: case Trait::IsFinal: return Answer::No;
            case Trait::IsDestructible: case Trait::IsNothrowDestructible: return answer(!unbounded);
            case Trait::IsEmpty: {
                // (What "[&]" and "[=]" capture is known with the closure's size.)
                u64 size = 0;
                u32 align = 0;
                if (whole.kind == TypeKind::Array) return Answer::No;
                if (lambda_captures_nothing(s, c.a)) return Answer::Yes;
                if (lambda_captures_something(s, c.a)) return Answer::No;
                return sema_size_align(s, type_closure(s, c.a, c.d, c.b), &size, &align, why) ? answer(closure_is_empty(s, type_closure(s, c.a, c.d, c.b))) : Answer::Unknown;
            }
            case Trait::IsTriviallyDestructible:
                return unbounded ? Answer::No : trivial_dtor;
            case Trait::HasTrivialDestructor:
                return trivial_dtor;
            case Trait::IsTriviallyCopyable: return trivial;
            case Trait::HasTrivialCopy:
                // (Of an array, as clang has it: only of plain old data.)
                if (whole.kind == TypeKind::Array && !lambda_captures_nothing(s, c.a))
                    return lambda_captures_something(s, c.a) ? Answer::No : Answer::Unknown;
                return (facts & kClassNonTrivialCopy) ? Answer::No : (facts & kClassUnknown) ? Answer::Unknown : Answer::Yes;
            case Trait::IsTrivial: case Trait::IsPod: case Trait::IsStandardLayout: case Trait::HasTrivialConstructor: case Trait::HasTrivialAssign: case Trait::HasTrivialMoveAssign:
                if (lambda_captures_nothing(s, c.a)) return answer(!(quals & kQualConst) || (trait != Trait::HasTrivialAssign && trait != Trait::HasTrivialMoveAssign));
                if (trait == Trait::HasTrivialAssign && whole.kind == TypeKind::Array && lambda_captures_something(s, c.a)) return Answer::No;
                if (trait == Trait::IsStandardLayout) {
                    // (Its members are all private: where each is of standard layout, and none a reference.)
                    QualType held[16] = {};
                    u32 count = 0;
                    if (!body_closure_members(s, type_closure(s, c.a, c.d, c.b), held, 16, &count)) return Answer::Unknown;
                    Answer all = Answer::Yes;
                    for (u32 i = 0; i < count && all != Answer::No; ++i) {
                        const Answer one = class_trait(s, trait, held[i], why);
                        if (one != Answer::Yes) all = one;
                    }
                    return all;
                }
                // (Its assignments are deleted, not such as do more than copy bytes; it has no default constructor.)
                if (trait == Trait::HasTrivialAssign)
                    return (quals & kQualConst) || (facts & kClassNonTrivialCopyAssign) ? Answer::No
                           : (facts & kClassUnknown)                                    ? Answer::Unknown
                                                                                        : Answer::Yes;
                if (trait == Trait::IsTrivial || trait == Trait::IsPod || trait == Trait::HasTrivialConstructor) return Answer::No;
                break;
            default: break;
        }
    }
    if (c.kind != TypeKind::Record) {
        // (A vector is copied, made and ended as a number is.)
        bool scalar = is_scalar_type(c) || c.kind == TypeKind::Vector;
        bool unbounded = whole.kind == TypeKind::Array && (whole.flags & kTypeIncomplete);
        switch (trait) {
            case Trait::IsEmpty: case Trait::IsPolymorphic: case Trait::IsFinal: case Trait::IsAbstract: case Trait::HasVirtualDestructor:
                return Answer::No;
            case Trait::IsTriviallyDestructible: return answer((scalar || is_ref) && !unbounded);
            case Trait::IsDestructible:
            case Trait::IsNothrowDestructible: return answer((scalar || is_ref) && !unbounded);
            case Trait::HasTrivialDestructor: return answer(scalar || is_ref);
            case Trait::IsTriviallyCopyable: return answer(scalar && !is_ref);
            case Trait::IsTrivial: case Trait::IsPod: case Trait::IsStandardLayout: return answer(scalar && !is_ref);
            // (A literal type: void, a scalar, a reference, an array of one; not a function.)
            case Trait::IsLiteral: return answer(is_ref || c.kind != TypeKind::Function);
            case Trait::HasTrivialConstructor: return answer(scalar && !is_ref);
            case Trait::HasTrivialCopy: return answer(scalar || is_ref);
            case Trait::HasTrivialMoveConstructor:
            case Trait::HasTrivialMoveAssign: return answer(scalar && !is_ref);
            case Trait::HasTrivialAssign: return answer(scalar && !is_ref && !(quals & kQualConst));
            default: return Answer::Unknown;
        }
    }
    u32 facts = 0;
    if (!class_facts(s, c.a, c.d, &facts, why, 0)) return Answer::Unknown;
    Why layout_why = Why::None;
    // (One whose destructor is deleted may be copied by its bytes all the same, as clang has it.)
    bool copyable = !(facts & (kClassNonTrivialCopy | kClassNonTrivialMove | kClassNonTrivialCopyAssign | kClassNonTrivialMoveAssign | kClassNonTrivialDtor));
    bool has_default = !(facts & kClassUserCtor) || (facts & kClassDefaultCtor);
    const bool asks_default = trait == Trait::IsTrivial || trait == Trait::IsPod || trait == Trait::HasTrivialConstructor;
    has_default = has_default || (asks_default && !(facts & (kClassNonTrivialDefault | kClassUnknown)) &&
                                  !default_constructor_template(s, c.a, c.d) && inherits_given_default(s, c.a, c.d));
    bool trivial_default = has_default && !(facts & kClassNonTrivialDefault);
    // (A template that takes nothing too: only __is_trivial asks for one way to make it from nothing, as clang has it.)
    if (trivial_default && trait == Trait::IsTrivial) trivial_default = !default_constructor_template(s, c.a, c.d);
    bool unknown = (facts & kClassUnknown) != 0;
    // (An array of a class is not itself polymorphic or abstract, and has no destructor of its own to be virtual.)
    if (whole.kind == TypeKind::Array && (trait == Trait::IsPolymorphic || trait == Trait::IsAbstract || trait == Trait::HasVirtualDestructor || trait == Trait::IsFinal)) {
        return Answer::No;
    }
    switch (trait) {
        case Trait::IsEmpty: {
            if (whole.kind != TypeKind::Record) return Answer::No;
            const RecordLayout* layout = layout_of(s, c.a, c.d, &layout_why);
            if (layout == nullptr) {
                *why = layout_why;
                return Answer::Unknown;
            }
            return answer((layout->flags & kLayoutEmpty) && !(layout->flags & kLayoutUnion));
        }
        case Trait::IsPolymorphic: {
            const RecordLayout* layout = layout_of(s, c.a, c.d, &layout_why);
            if (layout == nullptr) {
                *why = layout_why;
                return Answer::Unknown;
            }
            return answer((layout->flags & kLayoutPolymorphic) != 0);
        }
        case Trait::IsFinal: return answer((facts & kClassFinal) != 0);
        case Trait::IsAbstract:
            if (facts & kClassPure) return Answer::Yes;
            if (facts & kClassPureInBase) return abstract_by_bases(s, c.a, c.d, unknown);
            return unknown ? Answer::Unknown : Answer::No;
        case Trait::HasVirtualDestructor: return unknown ? Answer::Unknown : answer((facts & kClassVirtualDtor) != 0);
        case Trait::HasTrivialDestructor:
            // (One that is deleted or not public is trivial all the same.)
            if (facts & (kClassNonTrivialDtor)) return Answer::No;
            return unknown ? Answer::Unknown : Answer::Yes;
        case Trait::IsTriviallyDestructible:
        case Trait::IsDestructible:
        case Trait::IsNothrowDestructible:
            // (Of an array of unknown bound no object is ended.)
            if (whole.kind == TypeKind::Array && (whole.flags & kTypeIncomplete)) return Answer::No;
            if (trait == Trait::IsTriviallyDestructible && (facts & kClassNonTrivialDtor)) return Answer::No;
            // (A destructor that is not public is not called from outside, friends aside. One
            // that throws is written "noexcept(false)".)
            if (facts & (kClassDeletedDtor | kClassPrivateDtor | kClassProtectedDtor)) return Answer::No;
            if (trait == Trait::IsNothrowDestructible && (facts & kClassThrowingDtor)) return unknown ? Answer::Unknown : Answer::No;
            return unknown ? Answer::Unknown : Answer::Yes;
        case Trait::IsTriviallyCopyable:
            if (!copyable || const_part_not_moved(s, Entity{c.a, c.d})) return Answer::No;
            // (Copied only from a non-const object because of what it holds: as clang has it, not.)
            if (!unknown && (facts & kClassCopyNonConst)) {
                MoveDeclared declared = {};
                if (!move_declared(s, c.a, c.d, &declared)) return Answer::Unknown;
                if (!declared.copy_or_move_ctor) {
                    // (Unless its move is there, and trivial.)
                    const QualType moved[2] = {type_record(s, c.a, c.d), type_reference(s, type_record(s, c.a, c.d), true)};
                    Value trivially = {};
                    if (!trait_value(s, Trait::IsTriviallyConstructible, moved, 2, &trivially, why)) return Answer::Unknown;
                    if (trivially.bits == 0) return Answer::No;
                }
            }
            return unknown ? Answer::Unknown : Answer::Yes;
        case Trait::IsTrivial:
            if (!copyable || !trivial_default || const_part_not_moved(s, Entity{c.a, c.d})) return Answer::No;
            return unknown ? Answer::Unknown : Answer::Yes;
        case Trait::IsStandardLayout:
            if (facts & kClassNotStandardLayout) return Answer::No;
            return unknown ? Answer::Unknown : Answer::Yes;
        case Trait::IsPod:
            if (!copyable || !trivial_default || (facts & kClassNotStandardLayout) || const_part_not_moved(s, Entity{c.a, c.d})) return Answer::No;
            return unknown ? Answer::Unknown : Answer::Yes;
        case Trait::HasTrivialConstructor:
            if (!trivial_default) return Answer::No;
            // (Beside a template that takes nothing too it is asked of plain old data alone, as clang has it.)
            if ((!copyable || (facts & kClassNotStandardLayout)) && default_constructor_template(s, c.a, c.d)) return Answer::No;
            return unknown ? Answer::Unknown : Answer::Yes;
        case Trait::HasTrivialCopy:
            if (facts & kClassNonTrivialCopy) return Answer::No;
            // (Of an array, as clang has it: only of plain old data.)
            if (whole.kind == TypeKind::Array) return class_trait(s, Trait::IsPod, type, why);
            return unknown ? Answer::Unknown : Answer::Yes;
        case Trait::HasTrivialAssign:
            if ((facts & kClassNonTrivialCopyAssign) || (quals & kQualConst)) return Answer::No;
            if (whole.kind == TypeKind::Array) return class_trait(s, Trait::IsPod, type, why);
            return unknown ? Answer::Unknown : Answer::Yes;
        default: return Answer::Unknown;
    }
}

// Whether a value of type `from` converts to `to` without a user-defined conversion; Unknown
// where one could be involved.
// Whether a pointer to `a` converts to a pointer to `b` by qualification conversions alone
// ([conv.qual]): through pointers and arrays (an array's qualifiers are its elements', one of
// unknown bound is the target of an array of known bound), const added at any level and every
// level above it const too. No where a type differs, Unknown where a member pointer is met.
}  // namespace

// Whether `from` is a function type that does not throw, and `to` the same function type that may
// ([conv.fctptr]: what a pointer to the one converts to a pointer to the other by).
bool noexcept_narrows(Sema* s, QualType from, QualType to) {
    const Type f = canonical_type(s, from);
    const Type t = canonical_type(s, to);
    if (f.kind != TypeKind::Function || t.kind != TypeKind::Function || !(f.flags & kTypeNoexcept) || (t.flags & kTypeNoexcept)) return false;
    return type_without_noexcept(s, from & ~kQualMask) == (canonical(s, to) & ~kQualMask);
}

namespace {

Answer qualification_conversion(Sema* s, QualType a, QualType b) {
    bool consts_above = true;
    for (u32 depth = 0; depth < 32; ++depth) {
        a = canonical(s, a);
        b = canonical(s, b);
        // (An array's element is the same level: "const int [3]" is an array of const int.)
        u32 qa = qt_quals(a);
        u32 qb = qt_quals(b);
        Type at = type_of(s, a);
        Type bt = type_of(s, b);
        if ((at.kind == TypeKind::Array) != (bt.kind == TypeKind::Array)) return Answer::No;
        if (at.kind == TypeKind::Array && bt.kind == TypeKind::Array) {
            bool a_unknown = (at.flags & kTypeIncomplete) != 0;
            bool b_unknown = (bt.flags & kTypeIncomplete) != 0;
            if (!b_unknown && (a_unknown || at.b != bt.b)) return Answer::No;
        }
        while (at.kind == TypeKind::Array) {
            a = canonical(s, at.a);
            qa |= qt_quals(a);
            at = type_of(s, a);
        }
        while (bt.kind == TypeKind::Array) {
            b = canonical(s, bt.a);
            qb |= qt_quals(b);
            bt = type_of(s, b);
        }
        if ((qa & ~qb) != 0) return Answer::No;
        if (qa != qb && !consts_above) return Answer::No;
        consts_above = consts_above && (qb & kQualConst) != 0;
        if (at.kind == TypeKind::Pointer && bt.kind == TypeKind::Pointer) {
            a = at.a;
            b = bt.a;
            continue;
        }
        if (at.kind == TypeKind::MemberPointer || bt.kind == TypeKind::MemberPointer) return Answer::Unknown;
        return answer((a & ~kQualMask) == (b & ~kQualMask));
    }
    return Answer::Unknown;
}

// The subobjects of class `base` in a `derived`, and whether any path to one has a base that is
// not public: for how many classes up the conversion goes, and whether it is unique and public.
// `seen` holds the virtual bases met (each is one subobject however many paths lead to it).
// False if it cannot be told.
static bool base_subobjects(Sema* s, Entity derived, Entity base, u32 depth, u32* count, bool* hidden, Entity* seen, u32* seen_count, bool on_hidden) {
    if (depth > kClassDepth) return false;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_pattern(s, derived.decl, derived.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return false;
    for (u32 i = 0; i < base_count; ++i) {
        const BaseSpec b = bases[i];
        bool not_public = on_hidden || b.access != kBaseSpecPublic;
        if (b.is_virtual) {
            bool again = false;
            for (u32 k = 0; k < *seen_count && !again; ++k) again = seen[k].decl == b.decl && seen[k].inst == b.inst;
            if (again) continue;
            if (*seen_count == 32) return false;
            seen[(*seen_count)++] = Entity{b.decl, b.inst};
        }
        if (b.decl == base.decl && b.inst == base.inst) {
            ++*count;
            *hidden = *hidden || not_public;
        }
        if (!base_subobjects(s, Entity{b.decl, b.inst}, base, depth + 1, count, hidden, seen, seen_count, not_public)) return false;
    }
    return true;
}

}  // namespace

// Whether `base` is a base of `derived` by public ones alone.
static bool publicly_derives(Sema* s, Entity derived, Entity base, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    for (u32 i = 0; depth <= kClassDepth; ++i) {
        // (Asked again each time: looking into a base may move them.)
        if (!class_pattern(s, derived.decl, derived.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why) || i >= base_count) return false;
        const BaseSpec b = bases[i];
        if (b.access != kBaseSpecPublic) continue;
        if ((b.decl == base.decl && b.inst == base.inst) || publicly_derives(s, Entity{b.decl, b.inst}, base, depth + 1)) return true;
    }
    return false;
}

// Whether a class is certainly not converted to its base `base` from outside the classes: the base
// is not public, or `derived` has more than one subobject of it and names none of them itself.
bool base_conversion_barred(Sema* s, Entity derived, Entity base) {
    u32 count = 0;
    bool hidden = false;
    Entity seen[32] = {};
    u32 seen_count = 0;
    if (!base_subobjects(s, derived, base, 0, &count, &hidden, seen, &seen_count, false)) return false;
    if (count < 2) return count == 1 && hidden && !publicly_derives(s, derived, base, 0);  // (a virtual base may be reached another way)
    // (One the class itself names is taken before those further away, as cl does and clang when it is compatible with cl.
    // Where no way to the base is public, it is converted to by none.)
    return !is_direct_base(s, derived, base) || !publicly_derives(s, derived, base, 0);
}

static bool inherited_deleted(Sema* s, QualType made, u32 fn, u32 inst);
static bool members_refuse_copy_assign(Sema* s, Entity cls);

namespace {
Answer class_assignable(Sema* s, QualType cls, QualType source, bool rvalue, bool object, u32 depth, bool as_base, u32 holder = 0);
static bool chosen_deleted(Sema* s, u32 fn);
static Answer converts(Sema* s, QualType from, QualType to, Why* why);

// Whether constructor `fn` takes one of the `count` values by a parameter of another class (or a reference to one) that the value is
// made into by a constructor of that class which is private or protected.
static bool parameter_made_by_hidden(Sema* s, u32 fn, u32 inst, const Expr* values, u32 count) {
    const QualType type = decl_type(s, fn, inst);
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function) return false;
    for (u32 i = 0; i < count && i < ft.c; ++i) {
        QualType param = s->type_lists.data[ft.b + i];
        Type pt = canonical_type(s, param);
        if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) {
            param = pt.a;
            pt = canonical_type(s, param);
        }
        if (pt.kind != TypeKind::Record || is_unresolved(s, param)) continue;
        const Type vt = canonical_type(s, values[i].type);
        bool derived = false;
        Why why = Why::None;
        if (vt.kind == TypeKind::Record &&
            ((vt.a == pt.a && vt.d == pt.d) || !is_base_of(s, Entity{pt.a, pt.d}, Entity{vt.a, vt.d}, &derived, &why, 0) || derived))
            continue;
        const OverloadResult made = resolve_constructor(s, canonical(s, param) & ~kQualMask, &values[i], 1, true, false);
        if (made.kind != Overload::Chosen || made.decl == 0 || made.implicit != kImplicitNone) continue;
        // (By a copy or a move, the object is what a conversion function of the value gives: no constructor is called for it.)
        const QualType made_type = decl_type(s, made.decl, made.inst);
        const Type mt = made_type != 0 && !is_unresolved(s, made_type) ? canonical_type(s, made_type) : Type{};
        Type taken = mt.kind == TypeKind::Function && mt.c != 0 ? canonical_type(s, s->type_lists.data[mt.b]) : Type{};
        if (taken.kind == TypeKind::LValueRef || taken.kind == TypeKind::RValueRef) taken = canonical_type(s, taken.a);
        if (taken.kind == TypeKind::Record && taken.a == pt.a && taken.d == pt.d) continue;
        const u8 access = s->p->decls.data[made.decl].reserved & kDeclAccessMask;
        if (access == kDeclPrivate || access == kDeclProtected) return true;
    }
    return false;
}

// The layout of class `c` or, where it has no members of its own, of the base that has: a class of
// standard layout has its members in one class. Null where one is not known.
static const RecordLayout* layout_with_members(Sema* s, const Type& c, Why* why) {
    const RecordLayout* layout = layout_of(s, c.a, c.d, why);
    for (u32 depth = 0; layout != nullptr && layout->field_count == 0 && layout->base_count != 0; ++depth) {
        const RecordLayout* next = nullptr;
        for (u32 i = 0; i < layout->base_count; ++i) {
            const BasePlace base = s->bases.data[layout->first_base + i];
            const RecordLayout* bl = layout_of(s, base.decl, base.inst, why);
            if (bl == nullptr || depth > kClassDepth) return nullptr;
            if (!(bl->flags & kLayoutEmpty)) next = bl;
        }
        if (next == nullptr) break;
        layout = next;
    }
    return layout;
}

// Whether two types are layout-compatible, [basic.types.general]/11: the same ignoring cv, two enumerations of one underlying
// type, two classes of standard layout whose members are so in order, or two unions whose members are so in some order.
static Answer layout_compatible(Sema* s, QualType a, QualType b, Why* why, u32 depth) {
    const Type ca = canonical_type(s, a);
    const Type cb = canonical_type(s, b);
    if ((canonical(s, a) & ~kQualMask) == (canonical(s, b) & ~kQualMask)) return Answer::Yes;
    // (The class of a lambda that captures nothing is an empty one: as any class with no member.)
    const bool empty_a = ca.kind == TypeKind::Closure && lambda_captures_nothing(s, ca.a);
    const bool empty_b = cb.kind == TypeKind::Closure && lambda_captures_nothing(s, cb.a);
    if (empty_a && empty_b) return Answer::Yes;
    if ((empty_a && cb.kind == TypeKind::Record) || (empty_b && ca.kind == TypeKind::Record)) {
        const Answer standard = class_trait(s, Trait::IsStandardLayout, empty_a ? b : a, why);
        if (standard != Answer::Yes) return standard;
        const RecordLayout* found = layout_with_members(s, empty_a ? cb : ca, why);
        return found == nullptr ? Answer::Unknown : answer(!(found->flags & kLayoutUnion) && found->field_count == 0);
    }
    if ((ca.kind == TypeKind::Closure && cb.kind == TypeKind::Record) || (ca.kind == TypeKind::Record && cb.kind == TypeKind::Closure)) {
        // (A lambda's class that holds something beside another class: as two classes with those members.)
        const Type& closure = ca.kind == TypeKind::Closure ? ca : cb;
        const Type& record = ca.kind == TypeKind::Closure ? cb : ca;
        const Answer standard = class_trait(s, Trait::IsStandardLayout, a, why);
        const Answer standard_too = class_trait(s, Trait::IsStandardLayout, b, why);
        if (standard == Answer::No || standard_too == Answer::No) return Answer::No;
        QualType held[16] = {};
        u32 count = 0;
        if (standard != Answer::Yes || standard_too != Answer::Yes || depth > kClassDepth) return Answer::Unknown;
        if (!body_closure_members(s, type_closure(s, closure.a, closure.d, closure.b), held, 16, &count)) return Answer::No;
        const RecordLayout* found = layout_with_members(s, record, why);
        const RecordLayout layout = found != nullptr ? *found : RecordLayout{};
        if (found == nullptr) return Answer::Unknown;
        if ((layout.flags & kLayoutUnion) || layout.field_count != count) return Answer::No;
        Answer all = Answer::Yes;
        for (u32 i = 0; i < count && all != Answer::No; ++i) {
            const u32 field = s->field_decls.data[layout.first_field + i];
            bool is_bits = false;
            field_bit_width(s, field, layout.inst, &is_bits);
            if (is_bits || (info_of(s, field, layout.inst)->facts & kFactNoUniqueAddress) || info_of(s, field, layout.inst)->align != 0)
                return Answer::No;
            const QualType type = decl_type(s, field, layout.inst);
            const Answer one = type == 0 || is_unresolved(s, type) ? Answer::Unknown : layout_compatible(s, held[i], type, why, depth + 1);
            if (one != Answer::Yes) all = one;
        }
        return all;
    }
    if (ca.kind != cb.kind) return Answer::No;
    if (ca.kind == TypeKind::Array) {
        // (An array's qualifiers are its elements'.)
        QualType ea = a;
        QualType eb = b;
        while (canonical_type(s, ea).kind == TypeKind::Array && canonical_type(s, eb).kind == TypeKind::Array) {
            const Type aa = canonical_type(s, ea);
            const Type ab = canonical_type(s, eb);
            if (aa.b != ab.b || ((aa.flags ^ ab.flags) & kTypeIncomplete) != 0) return Answer::No;
            ea = aa.a;
            eb = ab.a;
        }
        return answer((canonical(s, ea) & ~kQualMask) == (canonical(s, eb) & ~kQualMask));
    }
    if (ca.kind == TypeKind::Enum) {
        const u32 da = tag_definition(s, ca.a);
        const u32 db = tag_definition(s, cb.a);
        const QualType ua = decl_type(s, da != 0 ? da : ca.a, ca.d);
        const QualType ub = decl_type(s, db != 0 ? db : cb.a, cb.d);
        if (ua == 0 || ub == 0 || is_unresolved(s, ua) || is_unresolved(s, ub)) return Answer::Unknown;
        return answer((canonical(s, ua) & ~kQualMask) == (canonical(s, ub) & ~kQualMask));
    }
    // (Two lambdas' classes are alike where what each holds is, one by one.)
    if (ca.kind == TypeKind::Closure) {
        const Answer standard = class_trait(s, Trait::IsStandardLayout, a, why);
        const Answer standard_too = class_trait(s, Trait::IsStandardLayout, b, why);
        if (standard == Answer::No || standard_too == Answer::No) return Answer::No;
        QualType held_a[16] = {};
        QualType held_b[16] = {};
        u32 count_a = 0;
        u32 count_b = 0;
        if (standard != Answer::Yes || standard_too != Answer::Yes || depth > kClassDepth) return Answer::Unknown;
        // (What "[=]" and "[&]" capture is not listed here: no, as for any two whose members are not known.)
        if (!body_closure_members(s, type_closure(s, ca.a, ca.d, ca.b), held_a, 16, &count_a) ||
            !body_closure_members(s, type_closure(s, cb.a, cb.d, cb.b), held_b, 16, &count_b)) {
            return Answer::No;
        }
        if (count_a != count_b) return Answer::No;
        Answer held = Answer::Yes;
        for (u32 i = 0; i < count_a && held != Answer::No; ++i) {
            const Answer one = layout_compatible(s, held_a[i], held_b[i], why, depth + 1);
            if (one != Answer::Yes) held = one;
        }
        return held;
    }
    if (ca.kind != TypeKind::Record) return Answer::No;
    const Answer standard_a = class_trait(s, Trait::IsStandardLayout, a, why);
    const Answer standard_b = class_trait(s, Trait::IsStandardLayout, b, why);
    if (standard_a == Answer::No || standard_b == Answer::No) return Answer::No;
    if (standard_a == Answer::Unknown || standard_b == Answer::Unknown || depth > kClassDepth) return Answer::Unknown;
    // (Copied: laying out another class may move the list of layouts.)
    const RecordLayout* found_a = layout_with_members(s, ca, why);
    const RecordLayout la = found_a != nullptr ? *found_a : RecordLayout{};
    const RecordLayout* found_b = layout_with_members(s, cb, why);
    const RecordLayout lb = found_b != nullptr ? *found_b : RecordLayout{};
    if (found_a == nullptr || found_b == nullptr) return Answer::Unknown;
    const bool is_union = (la.flags & kLayoutUnion) != 0;
    if (is_union != ((lb.flags & kLayoutUnion) != 0) || la.field_count != lb.field_count) return Answer::No;
    const u32 count = la.field_count;
    if (is_union && count > 64) return Answer::Unknown;
    u64 taken = 0;
    Answer all = Answer::Yes;
    for (u32 i = 0; i < count && all != Answer::No; ++i) {
        Answer found = Answer::No;
        for (u32 j = is_union ? 0 : i; j < (is_union ? count : i + 1) && found != Answer::Yes; ++j) {
            if (is_union && ((taken >> j) & 1) != 0) continue;
            const u32 fa = s->field_decls.data[la.first_field + i];
            const u32 fb = s->field_decls.data[lb.first_field + j];
            bool bits_a = false;
            bool bits_b = false;
            // (A member whose place may be shared ends the initial sequence the two have in common.)
            if (((info_of(s, fa, la.inst)->facts | info_of(s, fb, lb.inst)->facts) & kFactNoUniqueAddress) != 0) return Answer::No;
            // (Nor are two members alike whose declarations say other alignments, as clang has it.)
            if (!is_union && info_of(s, fa, la.inst)->align != info_of(s, fb, lb.inst)->align) return Answer::No;
            const u32 width_a = field_bit_width(s, fa, la.inst, &bits_a);
            const u32 width_b = field_bit_width(s, fb, lb.inst, &bits_b);
            if (bits_a != bits_b || width_a != width_b) continue;
            const QualType ta = decl_type(s, fa, la.inst);
            const QualType tb = decl_type(s, fb, lb.inst);
            const Answer one = ta == 0 || tb == 0 || is_unresolved(s, ta) || is_unresolved(s, tb) ? Answer::Unknown : layout_compatible(s, ta, tb, why, depth + 1);
            if (one != Answer::No) found = one;
            if (one == Answer::Yes && is_union) taken |= u64{1} << j;
        }
        if (found != Answer::Yes) all = found;
    }
    return all;
}

// Whether a value of type `from`, of another class, makes an object of class `cls` only through a conversion function that gives a
// reference to such an object, one the class cannot be copied or moved from: then none is made. (`direct`: "T x(v)", for which an
// explicit constructor or conversion function may be chosen too.)
static bool converted_object_not_copied(Sema* s, QualType cls, QualType from, bool direct, Why* why) {
    // (An object of a derived class has one: no function converts it to that, [class.conv.fct]/4.)
    const Type fc = canonical_type(s, from);
    const Type object = fc.kind == TypeKind::LValueRef || fc.kind == TypeKind::RValueRef ? canonical_type(s, fc.a) : fc;
    const Type wanted = canonical_type(s, cls);
    bool derived = false;
    if (object.kind == TypeKind::Record && is_base_of(s, Entity{wanted.a, wanted.d}, Entity{object.a, object.d}, &derived, why, 0) && derived) return false;
    u32 converter_inst = 0;
    const u32 converter = class_conversion_to(s, from, cls, &converter_inst, direct);
    const QualType gives = converter != 0 ? conversion_target(s, converter, converter_inst) : 0;
    const Type given = gives != 0 && !is_unresolved(s, gives) ? canonical_type(s, gives) : Type{};
    if (given.kind != TypeKind::LValueRef && given.kind != TypeKind::RValueRef) return false;
    if ((canonical(s, given.a) & ~kQualMask) != cls || converts(s, gives, cls, why) != Answer::No) return false;
    // (A constructor of the class's own that takes the value itself: that one makes it.)
    const Expr value = expr_of_declared(s, from, false);
    const OverloadResult r = value.type != 0 ? resolve_constructor(s, cls, &value, 1, !direct, false) : OverloadResult{};
    if (r.kind != Overload::Chosen || r.decl == 0 || r.implicit != kImplicitNone) return true;
    const QualType type = decl_type(s, r.decl, r.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c == 0) return false;
    const Type first = canonical_type(s, s->type_lists.data[ft.b]);
    return (first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) && (canonical(s, first.a) & ~kQualMask) == cls;
}

// Whether class `c` itself declares a conversion function.
static bool declares_conversion(Sema* s, const Type& c) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    return class_pattern(s, c.a, c.d, &def, &env, &why) && s->p->names.find((u64{s->p->decls.data[def].own_scope} << 32) | kNameConversion) != nullptr;
}

// Whether an object of type `from` is made a `to` by a conversion function of its class that is deleted or, asked from outside the class,
// not public: overload resolution takes it, and the conversion is then ill-formed.
static bool converted_by_unusable(Sema* s, QualType from, QualType to, bool explicit_too) {
    // (A reference binds a temporary made of what has no conversion function, which no explicit constructor makes, [dcl.init.ref].)
    if (const Type target = canonical_type(s, to); explicit_too && (target.kind == TypeKind::LValueRef || target.kind == TypeKind::RValueRef)) {
        Type source = canonical_type(s, from);
        if (source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef) source = canonical_type(s, source.a);
        explicit_too = source.kind == TypeKind::Record && declares_conversion(s, source);
    }
    const Expr value = expr_of_declared(s, from, false);
    if (value.type == 0) return false;
    bool deleted = false;
    bool ambiguous = false;
    const u32 maker = conversion_maker(s, value, to, explicit_too, &deleted, &ambiguous);
    if (deleted || maker == 0) return deleted || ambiguous;
    return s->access_inside == 0 && member_not_public(s, maker, from);
}

// Whether a value of type `from` is made a `to` by a function that is not public, asked from outside.
static bool converted_by_hidden(Sema* s, QualType from, QualType to) {
    const Expr value = expr_of_declared(s, from, false);
    if (value.type == 0 || s->access_inside != 0) return false;
    bool deleted = false;
    bool ambiguous = false;
    const u32 maker = conversion_maker(s, value, to, false, &deleted, &ambiguous);
    return maker != 0 && !deleted && !ambiguous && s->p->decls.data[maker].name != kNameConstructor && member_not_public(s, maker, from);
}

static Answer converts_unchecked(Sema* s, QualType from, QualType to, Why* why);

// Whether a base that is taken for the class derived from it certainly may not be, asked from where a trait asks.
static bool base_barred_here(Sema* s, Entity from, Entity base) {
    u32 count = 0;
    bool is_virtual = false;
    return s->access_inside == 0 || (base_subobjects(s, base, from, &count, &is_virtual) && count > 1 && !is_direct_base(s, from, base));
}

// Whether a value of type `from` is made a `to` by way of such a base.
static bool base_barred(Sema* s, QualType from, QualType to) {
    const Expr value = expr_of_declared(s, from, false);
    Entity derived = {};
    Entity base = {};
    return base_given(s, value, to, false, &derived, &base) && base_barred_here(s, derived, base);
}

static bool chosen_unusable(Sema* s, u32 fn, QualType cls);

// Whether the object of a class that a value of type `from`, of no such class, is made for `to`, which is the class or a reference that binds to
// it, is made by a constructor nobody outside may call ("private: C(...);"), or could not be ended.
static bool object_made_barred(Sema* s, QualType from, QualType to) {
    const Type whole = canonical_type(s, to);
    const bool refers =
        whole.kind == TypeKind::RValueRef || (whole.kind == TypeKind::LValueRef && (qt_quals(canonical(s, whole.a)) & kQualMask) == kQualConst);
    const QualType cls = (refers ? canonical(s, whole.a) : canonical(s, to)) & ~kQualMask;
    const Type c = type_of(s, cls);
    const Expr value = expr_of_declared(s, from, false);
    if (s->access_inside != 0 || c.kind != TypeKind::Record || value.type == 0 || is_unresolved(s, value.type)) return false;
    // (An object of the class or of one derived from it is bound to or copied, and what a conversion function returns may be a reference.)
    const Type fc = canonical_type(s, value.type);
    bool derived = false;
    Why why = Why::None;
    if (fc.kind == TypeKind::Record) {
        if ((fc.a == c.a && fc.d == c.d) || !is_base_of(s, Entity{c.a, c.d}, Entity{fc.a, fc.d}, &derived, &why, 0) || derived) return false;
        u32 inst = 0;
        if (class_or_derived_converter(s, value.type, cls, &inst, true, Bound::Value) != 0) return false;
    }
    if (class_end_barred(s, cls, 0)) return true;
    // (The value is about to end, std::declval's: one taken by value is moved.)
    Expr given = value;
    if (given.category == kPrvalue) given.category = kXvalue;
    const OverloadResult r = constructors_for(s, cls, &given, 1, true, false, true);
    return r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0 && !made_by_conversion(s, r) &&
           (chosen_unusable(s, r.decl, cls) || by_value_copy_impossible(s, r, &given, 1, 0));
}

Answer converts(Sema* s, QualType from, QualType to, Why* why) {
    Answer result = converts_unchecked(s, from, to, why);
    if (result == Answer::Unknown) {
        // (To a pointer to a function from a class that derives from a lambda's closure: by that one's conversion function.)
        // (Or to a reference that binds to the pointer made: a const one, or an rvalue one.)
        const Type whole = canonical_type(s, to);
        const bool refers =
            whole.kind == TypeKind::RValueRef || (whole.kind == TypeKind::LValueRef && (qt_quals(canonical(s, whole.a)) & kQualMask) == kQualConst);
        const QualType wanted = refers ? canonical(s, whole.a) & ~kQualMask : to;
        const Type tc = canonical_type(s, wanted);
        const Type fc = canonical_type(s, from);
        const QualType object = fc.kind == TypeKind::LValueRef || fc.kind == TypeKind::RValueRef ? fc.a : from;
        if (tc.kind == TypeKind::Pointer && canonical_type(s, tc.a).kind == TypeKind::Function &&
            canonical_type(s, object).kind == TypeKind::Record) {
            const int made = closure_base_converts(s, object, wanted, 0);
            if (made >= 0) result = answer(made == 1);
        }
    }
    if (result == Answer::Yes && (converted_by_unusable(s, from, to, false) || base_barred(s, from, to) || object_made_barred(s, from, to)))
        return Answer::No;
    return result;
}

static Answer converts_unchecked(Sema* s, QualType from, QualType to, Why* why) {
    QualType cf = canonical(s, from);
    QualType ct = canonical(s, to);
    const Type ft = type_of(s, cf);
    const Type tt = type_of(s, ct);
    if (tt.kind == TypeKind::Builtin && tt.builtin == Builtin::Void) return answer(ft.kind == TypeKind::Builtin && ft.builtin == Builtin::Void);
    if (ft.kind == TypeKind::Builtin && ft.builtin == Builtin::Void) return Answer::No;
    if (tt.kind == TypeKind::Array || tt.kind == TypeKind::Function) return Answer::No;
    const Type held = ft.kind == TypeKind::LValueRef || ft.kind == TypeKind::RValueRef ? type_of(s, canonical(s, ft.a)) : ft;
    if (held.kind == TypeKind::Pointer && tt.kind == TypeKind::Pointer) {
        // Pointer to pointer, or a reference to one, as an argument given to a parameter is judged:
        // qualifiers gained at any level, a base for a derived class, void.
        Expr value = expr_of_declared(s, cf, false);
        int judged = value.type != 0 ? expr_converts(s, value, ct) : -1;
        if (judged == 1) {
            // (Not to a base that is private or protected, or that the class has more than one of.)
            QualType pf = canonical(s, held.a) & ~kQualMask;
            QualType pt = canonical(s, tt.a) & ~kQualMask;
            const Type rf = type_of(s, pf);
            const Type rt = type_of(s, pt);
            if (pf != pt && rf.kind == TypeKind::Record && rt.kind == TypeKind::Record && base_conversion_barred(s, Entity{rf.a, rf.d}, Entity{rt.a, rt.d})) return Answer::No;
        }
        if (judged >= 0) return answer(judged == 1);
    }
    // What the source is as an expression: std::declval<From>().
    // (A function: std::declval<F>() is F&&, which for a function is an lvalue.)
    bool from_lvalue = ft.kind == TypeKind::LValueRef || ft.kind == TypeKind::Function;
    QualType source = ft.kind == TypeKind::LValueRef || ft.kind == TypeKind::RValueRef ? canonical(s, ft.a) : cf;
    const Type st = type_of(s, source);
    // (A reference to a function is an lvalue, however it is declared: "void (&&)()".)
    if (ft.kind == TypeKind::RValueRef && st.kind == TypeKind::Function) from_lvalue = true;
    if (tt.kind == TypeKind::LValueRef || tt.kind == TypeKind::RValueRef) {
        QualType target = canonical(s, tt.a);
        const Type rt = type_of(s, target);
        u32 source_quals = qt_quals(source);
        u32 target_quals = qt_quals(target);
        bool same = (source & ~kQualMask) == (target & ~kQualMask);
        // (A function that does not throw for one that may, "void (&)()"; an array for one of unknown bound, "int (&)[]", in C++20.)
        same = same || noexcept_narrows(s, source, target);
        const bool loses_bound = (rt.flags & kTypeIncomplete) && !(st.flags & kTypeIncomplete) && !s->p->before_cxx20;
        if (!same && st.kind == TypeKind::Array && rt.kind == TypeKind::Array && (loses_bound || (st.b == rt.b && ((st.flags ^ rt.flags) & kTypeIncomplete) == 0))) {
            // (An array's qualifiers are its elements': "const int (&)[3]" from an int[3]; of an
            // array of arrays, its innermost elements', "const int (&)[2][2]" from an int[2][2].)
            QualType source_element = canonical(s, st.a);
            QualType target_element = canonical(s, rt.a);
            u32 element_source_quals = qt_quals(source_element);
            u32 element_target_quals = qt_quals(target_element);
            for (u32 steps = 0; steps < 8 && (source_element & ~kQualMask) != (target_element & ~kQualMask); ++steps) {
                const Type se = type_of(s, source_element);
                const Type te = type_of(s, target_element);
                if (se.kind != TypeKind::Array || te.kind != TypeKind::Array || se.b != te.b || ((se.flags ^ te.flags) & kTypeIncomplete) != 0) break;
                source_element = canonical(s, se.a);
                target_element = canonical(s, te.a);
                element_source_quals |= qt_quals(source_element);
                element_target_quals |= qt_quals(target_element);
            }
            if ((source_element & ~kQualMask) == (target_element & ~kQualMask)) {
                same = true;
                source_quals |= element_source_quals;
                target_quals |= element_target_quals;
            }
        }
        if (same && st.kind == TypeKind::Array && rt.kind == TypeKind::Array) {
            // (The same array: its qualifiers are its elements', "const char[3]" to "const char(&)[3]".)
            QualType se = canonical(s, st.a);
            QualType te = canonical(s, rt.a);
            for (u32 steps = 0; steps < 8; ++steps) {
                source_quals |= qt_quals(se);
                target_quals |= qt_quals(te);
                const Type sx = type_of(s, se);
                const Type tx = type_of(s, te);
                if (sx.kind != TypeKind::Array || tx.kind != TypeKind::Array) break;
                se = canonical(s, sx.a);
                te = canonical(s, tx.a);
            }
        }
        bool const_ref = tt.kind == TypeKind::LValueRef && (target_quals & kQualConst) && !(target_quals & kQualVolatile);
        bool quals_ok = (source_quals & ~target_quals) == 0;
        bool derived = false;
        if (!same && st.kind == TypeKind::Record && rt.kind == TypeKind::Record) {
            if (!is_base_of(s, Entity{rt.a, rt.d}, Entity{st.a, st.d}, &derived, why, 0)) return Answer::Unknown;
        }
        if (derived && base_conversion_barred(s, Entity{st.a, st.d}, Entity{rt.a, rt.d})) return Answer::No;
        if (same || derived) {
            if (!quals_ok) return Answer::No;
            if (tt.kind == TypeKind::LValueRef) return answer(from_lvalue || const_ref);
            // (An rvalue reference to a function binds to a function, an lvalue, [dcl.init.ref]/5.4.1.)
            return answer(!from_lvalue || rt.kind == TypeKind::Function);
        }
        if (st.kind == TypeKind::Record || rt.kind == TypeKind::Record) {
            // A conversion function or a constructor: as an argument given to a parameter of
            // that reference type is judged.
            Expr value = expr_of_declared(s, from, false);
            int judged = value.type != 0 ? expr_converts(s, value, ct) : -1;
            if (judged == 1 && class_made_two_ways(s, value, ct)) return Answer::No;
            // (Bound to an object of a derived class that a function returns, which overload choice does not see.)
            if (judged == 0 && value.type != 0 && class_given(s, value, ct)) return Answer::Yes;
            return judged < 0 ? Answer::Unknown : answer(judged == 1);
        }
        if (st.kind == rt.kind && (st.kind == TypeKind::Pointer || st.kind == TypeKind::MemberPointer || st.kind == TypeKind::Array) && similar_types(s, source, target)) {
            // (Two pointers, or arrays of them, that differ in the qualifiers further in: as an argument given to a parameter.)
            Expr value = expr_of_declared(s, from, false);
            if (!from_lvalue) {
                value.type = source;
                value.category = kXvalue;
            }
            const int judged = value.type != 0 ? expr_converts(s, value, ct) : -1;
            if (judged >= 0) return answer(judged == 1);
        }
        if (tt.kind == TypeKind::LValueRef && !const_ref) return Answer::No;
        // A temporary of the target's type, if the source converts to it.
        return converts(s, source & ~kQualMask, target & ~kQualMask, why);
    }
    QualType plain_from = source & ~kQualMask;
    QualType plain_to = ct & ~kQualMask;
    // Arrays and functions decay.
    if (st.kind == TypeKind::Array) {
        plain_from = type_pointer(s, st.a);
    } else if (st.kind == TypeKind::Function) {
        plain_from = type_pointer(s, source);
    }
    // (A lambda's closure has no constructor that takes a volatile one.)
    if (st.kind == TypeKind::Closure && plain_from == plain_to && (qt_quals(source) & kQualVolatile)) return Answer::No;
    const Type pf = type_of(s, plain_from);
    if (pf.kind == TypeKind::Record || tt.kind == TypeKind::Record) {
        if (pf.kind == TypeKind::Record && tt.kind == TypeKind::Record) {
            bool derived = false;
            if (!is_base_of(s, Entity{tt.a, tt.d}, Entity{pf.a, pf.d}, &derived, why, 0)) return Answer::Unknown;
            if (!derived) {
                // A converting constructor of the target or a conversion function of the source,
                // as an argument given to a parameter of that class is judged.
                Expr value = expr_of_declared(s, from, false);
                int judged = value.type != 0 ? expr_converts(s, value, ct) : -1;
                if (judged == 1 && converted_object_not_copied(s, plain_to, from, false, why)) return Answer::No;
                if (judged == 1 && !class_given(s, value, ct)) {
                    // (A constructor and a conversion function that take it alike: neither is chosen.)
                    const OverloadResult r = resolve_constructor(s, plain_to, &value, 1, true, false);
                    if (r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous) return Answer::No;
                    if (value.category == kPrvalue) value.category = kXvalue;
                    if (by_value_copy_impossible(s, r, &value, 1, 0)) return Answer::No;
                }
                return judged < 0 ? Answer::Unknown : answer(judged == 1);
            }
        }
        if (tt.kind == TypeKind::Record) {
            // Copy-initialization of a class: yes if a constructor that is not explicit is
            // chosen for a value of that type. (That none is, is not told from here.)
            u32 facts = 0;
            Expr given = expr_of_declared(s, from, false);
            bool known = given.type != 0 && class_facts(s, tt.a, tt.d, &facts, why, 0) && !(facts & (kClassUnknown | kClassDeletedDtor));
            // (What is no object of a class is given to the constructor by standard conversions only: a constructor that would need one of
            // another class's first makes nothing of it, [over.best.ics]/4, "struct C { C(std::string); };" and a const char*.)
            OverloadResult made = !known                          ? OverloadResult{}
                                  : pf.kind == TypeKind::Record ? resolve_constructor(s, plain_to & ~kQualMask, &given, 1, true, false)
                                                                : constructors_by_standard(s, plain_to & ~kQualMask, given);
            // (The copy it does not declare, chosen for an object of the class itself or of one derived from it, is
            // deleted where it declares a move and no copy or a base or field cannot be copied.)
            if (made.kind == Overload::Chosen && made.implicit == kImplicitCopy && pf.kind == TypeKind::Record &&
                implicit_copy_deleted(s, tt.a, tt.d)) {
                return Answer::No;
            }
            // (The one chosen "= delete": the conversion is ill-formed, "Immobile" from "Immobile".)
            // (Or one that is not public, asked from outside the class.)
            if (made.kind == Overload::Chosen && made.decl != 0 && made.implicit == kImplicitNone) {
                const u8 access = s->p->decls.data[made.decl].reserved & kDeclAccessMask;
                if (chosen_deleted(s, made.decl) || (s->access_inside == 0 && (access == kDeclPrivate || access == kDeclProtected))) return Answer::No;
                // (So is one whose parameter is of another class, made from the value by a constructor that is not public.)
                if (s->access_inside == 0 && parameter_made_by_hidden(s, made.decl, made.inst, &given, 1)) return Answer::No;
            }
            Expr moved = given;
            if (moved.category == kPrvalue) moved.category = kXvalue;
            if (made.kind == Overload::Chosen && (inherited_deleted(s, plain_to, made.decl, made.inst) || by_value_copy_impossible(s, made, &moved, 1, 0))) return Answer::No;
            if (made.kind == Overload::Chosen) return Answer::Yes;
            // (From an object of the class or one derived from it only its constructors are
            // candidates, [dcl.init]/16.6.2: none takes it where every one was seen, as of a
            // class whose copy constructor's requires-clause does not hold.)
            if (known && pf.kind == TypeKind::Record && made.why == kWhyNoCandidate && made.kind != Overload::Chosen &&
                constructors_for(s, plain_to & ~kQualMask, &given, 1, true, false, true).kind == Overload::None) {
                return Answer::No;
            }
            // (That none takes it, as an argument given to a parameter of the class is judged.)
            int judged = given.type != 0 ? expr_converts(s, given, ct) : -1;
            if (judged == 0) return Answer::No;
        }
        if (pf.kind == TypeKind::Record && tt.kind != TypeKind::Record) {
            // An object to a number or a pointer: by a conversion function of its class, as
            // an argument given to a parameter of that type is judged.
            Expr value = expr_of_declared(s, from, false);
            int judged = value.type != 0 ? expr_converts(s, value, ct) : -1;
            u32 fn = 0;
            u32 inst = 0;
            QualType holder = 0;
            if (judged < 0 && value_conversion(s, from, ct, false, &fn, &inst, &holder) == 1) judged = 1;
            if (judged >= 0) return answer(judged == 1);
        }
        return Answer::Unknown;  // (or a conversion function decides)
    }
    if (plain_from == plain_to) return Answer::Yes;
    bool from_arith = pf.kind == TypeKind::Builtin && pf.builtin != Builtin::NullPtr;
    bool to_arith = tt.kind == TypeKind::Builtin && tt.builtin != Builtin::NullPtr;
    bool to_bool = tt.kind == TypeKind::Builtin && tt.builtin == Builtin::Bool;
    switch (pf.kind) {
        case TypeKind::Builtin:
            if (pf.builtin == Builtin::NullPtr) return answer(tt.kind == TypeKind::Pointer || tt.kind == TypeKind::MemberPointer || (tt.kind == TypeKind::Builtin && tt.builtin == Builtin::NullPtr));
            return answer(from_arith && to_arith);
        case TypeKind::Enum: {
            if (tt.kind == TypeKind::Enum) return Answer::No;
            u32 def = tag_definition(s, pf.a);
            bool scoped = (s->p->decls.data[def != 0 ? def : pf.a].flags & kDeclScoped) != 0;
            return answer(!scoped && to_arith);
        }
        case TypeKind::Pointer: {
            if (to_bool) return Answer::Yes;
            if (tt.kind != TypeKind::Pointer) return Answer::No;
            QualType a = canonical(s, pf.a);
            QualType b = canonical(s, tt.a);
            if ((qt_quals(a) & ~qt_quals(b)) != 0) return Answer::No;
            const Type at = type_of(s, a);
            const Type bt = type_of(s, b);
            if ((a & ~kQualMask) == (b & ~kQualMask)) return Answer::Yes;
            if (noexcept_narrows(s, a, b)) return Answer::Yes;
            // (A pointer to a function too, as the Microsoft compiler and clang-cl have it.)
            if (bt.kind == TypeKind::Builtin && bt.builtin == Builtin::Void) {
                // (An array's qualifiers are its elements', "const int (*)[3]".)
                u32 quals = 0;
                element_type(s, a, &quals);
                return answer((quals & ~qt_quals(b) & (kQualConst | kQualVolatile)) == 0);
            }
            if (at.kind == TypeKind::Record && bt.kind == TypeKind::Record) {
                bool derived = false;
                if (!is_base_of(s, Entity{bt.a, bt.d}, Entity{at.a, at.d}, &derived, why, 0)) return Answer::Unknown;
                return answer(derived);
            }
            if ((at.kind == TypeKind::Pointer || at.kind == TypeKind::Array) && (bt.kind == TypeKind::Pointer || bt.kind == TypeKind::Array)) {
                return qualification_conversion(s, a, b);
            }
            return Answer::No;
        }
        case TypeKind::MemberPointer:
            if (to_bool) return Answer::Yes;
            if (tt.kind != TypeKind::MemberPointer) return Answer::No;
            if (canonical(s, pf.b) == canonical(s, tt.b)) {
                // Of one class, what they point to the same but for qualifiers: a qualification
                // conversion, which adds them and takes none away ([conv.qual]).
                QualType a = canonical(s, pf.a);
                QualType b = canonical(s, tt.a);
                if ((a & ~kQualMask) == (b & ~kQualMask)) return answer((qt_quals(a) & ~qt_quals(b)) == 0);
                if (noexcept_narrows(s, a, b)) return Answer::Yes;
                // (The other way, a function that may throw to one that does not: no conversion.)
                if (type_without_noexcept(s, a & ~kQualMask) == type_without_noexcept(s, b & ~kQualMask)) return Answer::No;
                // (Qualifiers further in, "int (S::*)[3]" to "const int (S::*)[3]": as an argument is judged.)
                const Expr value = expr_of_declared(s, from, false);
                const int judged = value.type != 0 ? expr_converts(s, value, ct) : -1;
                return judged < 0 ? Answer::Unknown : answer(judged == 1);
            }
            {
                // Of another class: a member of a base for one of a class derived from it, "&Derived::f" of an f that Base declares.
                // As an argument is judged; and no virtual base's, nor one the class has twice or that is not public.
                const Expr value = expr_of_declared(s, from, false);
                const int judged = value.type != 0 ? expr_converts(s, value, ct) : -1;
                if (judged < 0) return Answer::Unknown;
                if (judged == 0) return Answer::No;
                const Type base = canonical_type(s, pf.b);
                const Type derived = canonical_type(s, tt.b);
                if (base.kind != TypeKind::Record || derived.kind != TypeKind::Record) return Answer::Unknown;
                u32 count = 0;
                bool hidden = false;
                Entity seen[32] = {};
                u32 seen_count = 0;
                if (!base_subobjects(s, Entity{derived.a, derived.d}, Entity{base.a, base.d}, 0, &count, &hidden, seen, &seen_count, false)) return Answer::Unknown;
                // (A virtual base on the way to it, or elsewhere in the class.)
                u32 paths = 0;
                bool is_virtual = false;
                if (seen_count != 0 && !base_subobjects(s, Entity{base.a, base.d}, Entity{derived.a, derived.d}, &paths, &is_virtual))
                    return Answer::Unknown;
                return answer(count == 1 && !hidden && !is_virtual);
            }
        case TypeKind::Closure: {
            // A lambda's closure to a pointer to a function, by the conversion a lambda that
            // captures nothing has: as an argument given to a parameter of that type is judged.
            Expr value = expr_of_declared(s, from, false);
            int judged = value.type != 0 ? expr_converts(s, value, ct) : -1;
            return judged < 0 ? Answer::Unknown : answer(judged == 1);
        }
        default: return Answer::Unknown;
    }
}


// For an assignment to class `cls` (canonical, no qualifiers) from a value of type `given`:
// whether that is an object of the class or of a class derived from it (*from that class, 0 for
// the class itself), and whether it is about to end (*rvalue: not an lvalue reference).
bool assigned_from(Sema* s, QualType cls, QualType given, QualType* from, bool* rvalue) {
    const Type g = canonical_type(s, given);
    *rvalue = g.kind != TypeKind::LValueRef;
    QualType plain = canonical(s, g.kind == TypeKind::LValueRef || g.kind == TypeKind::RValueRef ? g.a : given) & ~kQualMask;
    const Type pc = type_of(s, plain);
    const Type cc = type_of(s, canonical(s, cls) & ~kQualMask);
    if (pc.kind != TypeKind::Record || cc.kind != TypeKind::Record) return false;
    *from = 0;
    if (pc.a == cc.a && pc.d == cc.d) return true;
    bool derived = false;
    Why why = Why::None;
    if (!is_base_of(s, Entity{cc.a, cc.d}, Entity{pc.a, pc.d}, &derived, &why, 0) || !derived) return false;
    *from = plain;
    return true;
}

static bool chosen_deleted(Sema* s, u32 fn);
static bool assignment_refused(Sema* s, const OverloadResult& r, const Expr& value, QualType cls);

// Whether function `fn` is declared "= default".
static bool declared_default(Sema* s, u32 fn) {
    const DeclSyntax* fx = syntax_or_null(s, fn);
    return fx != nullptr && (fx->extra & kSyntaxDefaulted) != 0;
}

// Whether an object that an implicit conversion of a `source` makes is assigned to a `cls`, as an rvalue of the class is: the copy of it may be
// deleted ("struct N { N(int); N(const N&) = delete; }"), its assignment not. No only where the object is made and cannot be assigned.
static Answer assigned_as_made(Sema* s, QualType cls, QualType source) {
    Why why = Why::None;
    if (converts(s, source, cls, &why) != Answer::Yes) return Answer::Unknown;
    return class_assignable(s, cls, 0, true, false, 0, false);
}

// Whether an lvalue of class `cls` (canonical), or with `rvalue` an xvalue, can be assigned a
// value of the type `source`, which is no class (or with `rvalue`, an unrelated one): Yes where
// an operator= the class declares takes it; No where none does and nothing else could (no
// constructor but the copy, the move and the default one). Its operator= templates, and for an
// xvalue all of them, as overload resolution chooses.
Answer assignable_from_scalar(Sema* s, QualType cls, QualType source, bool rvalue, Why* why) {
    const Parser* p = s->p;
    // (A const object, "const_cast<const iter_reference_t<It>&&>(*o) = v": by the operator= that
    // overload resolution chooses, a const one.)
    u32 quals = qt_quals(cls);
    cls &= ~kQualMask;
    const Type c = type_of(s, cls);
    u32 def = 0;
    u32 env = 0;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, why)) return Answer::Unknown;
    u32 scope = p->decls.data[def].own_scope;
    if (scope == 0) return Answer::Unknown;
    bool unknown = false;
    bool templates = false;
    bool foreign = false;  // an operator= that takes something that is not an object of the class
    bool taken_by_one = false;
    bool any_deleted = false;  // or not public (then only what overload resolution chooses tells: "operator=(double) = delete; operator=(int);")
    bool any_hidden = false;   // not public, its copy or its move too
    const u32* assigns = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
    for (u32 x = assigns != nullptr ? *assigns : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        // (The copy or the move deleted alone is told below, by what the class is.)
        if (d.kind == DeclKind::FunctionTemplate ? chosen_deleted(s, d.target) || chosen_unusable(s, x, cls) : chosen_unusable(s, x, cls)) any_deleted = true;
        if (chosen_unusable(s, x, cls) && !chosen_deleted(s, x)) any_hidden = true;
        if (d.kind == DeclKind::FunctionTemplate || rvalue || quals != 0) {
            templates = true;
            continue;
        }
        if (d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) {
            unknown = true;
            foreign = true;
            continue;
        }
        QualType type = decl_type(s, x, env);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != 1) {
            unknown = true;
            foreign = true;
            continue;
        }
        QualType taken = canonical(s, s->type_lists.data[ft.b]);
        const Type tc = type_of(s, taken);
        if (tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef) taken = canonical(s, tc.a);
        if (type_of(s, taken).kind == TypeKind::Record) {
            if ((taken & ~kQualMask) != cls) {
                unknown = true;
                foreign = true;
            }
            continue;
        }
        foreign = true;
        // (A reference to a function or an array, or one that does not take every value: whether it binds is told by overload resolution.)
        const bool refers = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef;
        const TypeKind held = type_of(s, taken).kind;
        if (refers &&
            (tc.kind == TypeKind::RValueRef || (taken & kQualMask) != kQualConst || held == TypeKind::Function || held == TypeKind::Array)) {
            templates = true;
            continue;
        }
        Answer fits = converts(s, source, taken & ~kQualMask, why);
        if (fits == Answer::Yes) taken_by_one = true;
        if (fits == Answer::Unknown) unknown = true;
    }
    if (taken_by_one && !any_deleted) return Answer::Yes;
    if ((any_deleted && foreign) || any_hidden) templates = true;
    if (templates) {
        // (An operator= template, "template <class T> requires C<T> void operator=(T&&) const",
        // or any operator= of an xvalue, whose "&" may rule it out: whether overload resolution
        // chooses one for the value.)
        Expr operands[2] = {expr_of_declared(s, type_reference(s, cls | quals, rvalue), false), expr_of_declared(s, source, false)};
        OverloadResult r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
        if (r.kind == Overload::Chosen) return r.decl != 0 && assignment_refused(s, r, operands[1], cls) ? Answer::No : Answer::Yes;
        if (r.why == kWhyAmbiguous && r.surely_ambiguous) return Answer::No;
        if (r.kind != Overload::None) unknown = true;
        // (None of the templates takes it, "optional<int> = int" where the scalar one is left out: where the class declares
        // no copy or move assignment, the ones it is given take an object made from the value, by a constructor that is not
        // explicit.)
        if (r.kind == Overload::None && quals == 0 && !rvalue) {
            bool declares_own = false;
            bool can_move = false;
            bool declares_templates = false;
            if (assignment_members(s, cls, &declares_own, &can_move, &declares_templates) && !declares_own && assigned_as_made(s, cls, source) == Answer::Yes) return Answer::Yes;
        }
        // (Of a const object, none: the assignments a class is given are not const.)
        if (r.kind == Overload::None && (quals & kQualConst) && !unknown) return Answer::No;
    }
    if (unknown) return Answer::Unknown;
    if (!templates && (quals & kQualConst)) return Answer::No;  // (It declares none, and what it is given assigns to no const object.)
    if (!templates && quals == 0) {
        // Only the copy and move assignments, its own or the ones it is given, take it: an object made from the value, by a constructor
        // that is not explicit ("optional<W> = 42" asks "W& = const int&").
        const Answer made = assigned_as_made(s, cls, source);
        if (made != Answer::Unknown) return made;
        u32 facts = 0;
        if (!foreign && converts(s, source, cls, why) == Answer::Yes && class_facts(s, c.a, c.d, &facts, why, 0) &&
            !(facts & (kClassUnknown | kClassDeletedCopy | kClassReferenceOrConst | kClassMoveNoCopyAssign))) {
            return Answer::Yes;
        }
    }
    // (A constructor that takes the value would make an object to assign from.)
    const u32* constructors = p->names.find((u64{scope} << 32) | kNameConstructor);
    for (u32 x = constructors != nullptr ? *constructors : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (d.kind != DeclKind::Function) return Answer::Unknown;
        QualType type = decl_type(s, x, env);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function) return Answer::Unknown;
        if (ft.c == 0) continue;
        const Type first = canonical_type(s, s->type_lists.data[ft.b]);
        bool own = (first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) && (canonical(s, first.a) & ~kQualMask) == cls;
        if (!own) return Answer::Unknown;
    }
    return Answer::No;
}

// Whether a function overload resolution chose is declared "= delete": the call is ill-formed.
static bool chosen_deleted(Sema* s, u32 fn) {
    const DeclSyntax* fx = syntax_or_null(s, fn);
    return fx != nullptr && (fx->extra & kSyntaxDeleted);
}

// Whether the operator= that overload resolution chose is one that nobody outside its class can use: deleted, private or protected. (A trait
// asks from outside, even one written in a friend of the class.)
static bool chosen_unusable(Sema* s, u32 fn, QualType cls) {
    if (chosen_deleted(s, fn)) return true;
    if (s->access_inside != 0) return false;
    const Parser* p = s->p;
    u32 named = fn;
    const Type c = canonical_type(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind == TypeKind::Record && class_pattern(s, c.a, c.d, &def, &env, &why) && p->decls.data[fn].scope != p->decls.data[def].own_scope) {
        // (One of a base's has the access of the class's "using Base::operator=;".)
        const u32* own = p->names.find((u64{p->decls.data[def].own_scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
        for (u32 x = own != nullptr ? *own : 0; x != 0; x = p->decls.data[x].prev_named) {
            if (p->decls.data[x].kind == DeclKind::UsingDecl) named = x;
        }
    }
    const u8 access = p->decls.data[named].reserved & kDeclAccessMask;
    return access == kDeclPrivate || access == kDeclProtected;
}

static Answer members_assignable(Sema* s, u32 def, u32 env, bool rvalue, bool others, u32 depth);

// Whether the operator= `r` chose for an object of class `cls` cannot be called with `value`: it is not to be used from here, or it
// takes an object by value that nothing makes of that one.
static bool assignment_refused(Sema* s, const OverloadResult& r, const Expr& value, QualType cls) {
    // (The value is about to end, std::declval's: one taken by value is moved.)
    Expr given = value;
    if (given.category == kPrvalue) given.category = kXvalue;
    if (chosen_unusable(s, r.decl, cls) || by_value_copy_impossible(s, r, &given, 1, 0)) return true;
    // (A copy declared "= default", the class's own or a base's, is deleted for what that class holds.)
    const QualType type = declared_default(s, r.decl) ? decl_type(s, r.decl, r.inst) : 0;
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    const Type param = ft.kind == TypeKind::Function && ft.c == 1 ? canonical_type(s, s->type_lists.data[ft.b]) : Type{};
    const Type held = param.kind == TypeKind::LValueRef || param.kind == TypeKind::RValueRef ? canonical_type(s, param.a) : Type{};
    if (held.kind != TypeKind::Record) return false;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const Entity self = {held.a, held.d};
    if (param.kind == TypeKind::LValueRef) {
        if (members_refuse_copy_assign(s, self)) return true;
        return (qt_quals(canonical(s, param.a)) & kQualConst) != 0 && class_pattern(s, self.decl, self.inst, &def, &env, &why) &&
               members_assignable(s, def, env, false, false, 0) == Answer::No;
    }
    // (A move that is deleted for it is ignored, and the copy taken: one that the class declares, or else a deleted one.)
    if (!class_pattern(s, self.decl, self.inst, &def, &env, &why) || members_assignable(s, def, env, true, false, 0) != Answer::No) return false;
    const QualType copied[2] = {canonical(s, cls) & ~kQualMask, (canonical(s, param.a) & ~kQualMask) | kQualConst};
    const Expr operands[2] = {expr_of_declared(s, copied[0], false), expr_of_declared(s, type_reference(s, copied[1], false), false)};
    return resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false).kind == Overload::None;
}

// Whether class `cls` (canonical) declares an operator= that is a template or brought in from a base, which may take an object of the
// class better than the one it is given does.
static bool assignment_templates(Sema* s, QualType cls) {
    const Parser* p = s->p;
    const Type c = type_of(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return true;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.name == kNameOperatorTok + static_cast<u32>(Tok::Equal) && !(d.flags & kDeclFriend) && d.kind != DeclKind::Function) return true;
    }
    return false;
}

// Whether each function of class `cls` named `name`, its constructors or its operator=, that takes something takes an object of the
// class itself by a reference that is not const, "A& operator=(A&) = default;": none of them takes a const object or one about to
// end. With `of_const`, which asks of a const object alone, "A& operator=(A&&)" is such a one too. No where it declares none.
static bool takes_non_const_alone(Sema* s, Entity cls, u32 name, bool of_const) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
    bool any = false;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.name != name || (d.flags & kDeclFriend)) continue;
        const QualType type = d.kind == DeclKind::Function ? decl_type(s, child, env) : 0;
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || (ft.flags & kTypeVariadic) || has_trailing_requires(s, child)) return false;
        if (ft.c == 0) continue;
        const Type first = canonical_type(s, s->type_lists.data[ft.b]);
        // (A number or a pointer, which a class with no base and no conversion function does not become.)
        if (name != kNameConstructor && is_scalar_type(first) && (p->decls.data[def].flags & kDeclUnion) == 0 && base_count == 0 &&
            p->names.find((u64{p->decls.data[def].own_scope} << 32) | kNameConversion) == nullptr) {
            continue;
        }
        const QualType taken = first.kind == TypeKind::LValueRef || (of_const && first.kind == TypeKind::RValueRef) ? canonical(s, first.a) : 0;
        const Type tc = taken != 0 ? type_of(s, taken) : Type{};
        if (tc.kind != TypeKind::Record || tc.a != tag_key(s, cls.decl) || tc.d != cls.inst || (qt_quals(taken) & kQualConst) != 0) return false;
        any = true;
    }
    return any;
}

// Whether class `cls` has, among its functions named `name`, its constructors or its operator=, one that may take a const object
// about to end in a way it does not take a const lvalue: a template, one brought in from a base, or "A(const A&&)".
static bool tells_const_rvalue(Sema* s, Entity cls, u32 name) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return true;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.name != name || (d.flags & kDeclFriend)) continue;
        if (d.kind == DeclKind::FunctionTemplate) {
            // (One that takes an lvalue reference, "template <class U> A& operator=(const U&)", takes both alike.)
            const QualType written = d.target != 0 ? decl_type(s, d.target, env) : 0;
            const Type pattern = written != 0 ? canonical_type(s, written) : Type{};
            if (pattern.kind != TypeKind::Function || pattern.c == 0 || canonical_type(s, s->type_lists.data[pattern.b]).kind != TypeKind::LValueRef) return true;
            continue;
        }
        const QualType type = d.kind == DeclKind::Function ? decl_type(s, child, env) : 0;
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function) return true;
        const Type first = ft.c != 0 ? canonical_type(s, s->type_lists.data[ft.b]) : Type{};
        if (first.kind == TypeKind::RValueRef && (qt_quals(canonical(s, first.a)) & kQualConst)) return true;
    }
    return false;
}

// The key in Sema::moved_members of a question about a class.
static u64 moved_key(Entity cls, u32 question) { return (u64{cls.decl} << 32) | (u64{cls.inst} << 6) | question; }

// Whether the copy assignment of class `cls`, declared or given, takes "T&" and none takes "const T&" or "T", [class.copy.assign]/2:
// only what it declares as a copy assignment counts, no template and none that takes "T&&".
static bool copy_assigned_from_non_const_walk(Sema* s, Entity cls, u32 depth);

static bool copy_assigned_from_non_const(Sema* s, Entity cls, u32 depth) {
    const u64 key = moved_key(cls, 7);
    if (const u32* known = s->moved_members.find(key)) return *known == 2;
    const bool result = copy_assigned_from_non_const_walk(s, cls, depth);
    s->moved_members.put(key, result ? 2u : 1u);
    return result;
}

static bool copy_assigned_from_non_const_walk(Sema* s, Entity cls, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (depth > kClassDepth || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return false;
    bool any = false;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind != DeclKind::Function || d.name != kNameOperatorTok + static_cast<u32>(Tok::Equal) || (d.flags & (kDeclFriend | kDeclTemplated))) continue;
        const QualType type = decl_type(s, child, env);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || has_trailing_requires(s, child)) return false;
        if (ft.c == 0) continue;
        const QualType first = canonical(s, s->type_lists.data[ft.b]);
        const Type fc = type_of(s, first);
        if (fc.kind == TypeKind::RValueRef) continue;
        const QualType taken = fc.kind == TypeKind::LValueRef ? canonical(s, fc.a) : first;
        const Type tc = type_of(s, taken);
        if (tc.kind != TypeKind::Record || tc.a != tag_key(s, cls.decl) || tc.d != cls.inst) continue;
        if (fc.kind != TypeKind::LValueRef || (qt_quals(taken) & kQualConst) != 0) return false;
        any = true;
    }
    if (any) return true;
    return any_class_held(s, def, env, bases, base_count, [&](Entity held) { return copy_assigned_from_non_const(s, held, depth + 1); });
}

// Whether class `cls` is assigned by nothing but "operator=(T&)", declared or, for one of its bases or members, given.
static bool assigned_from_non_const_alone_walk(Sema* s, Entity cls, bool of_const, u32 depth);

static bool assigned_from_non_const_alone(Sema* s, Entity cls, bool of_const, u32 depth) {
    const u64 key = moved_key(cls, of_const ? 6u : 5u);
    if (const u32* known = s->moved_members.find(key)) return *known == 2;
    const bool result = assigned_from_non_const_alone_walk(s, cls, of_const, depth);
    s->moved_members.put(key, result ? 2u : 1u);
    return result;
}

static bool assigned_from_non_const_alone_walk(Sema* s, Entity cls, bool of_const, u32 depth) {
    if (depth > kClassDepth) return false;
    const u32 name = kNameOperatorTok + static_cast<u32>(Tok::Equal);
    if (takes_non_const_alone(s, cls, name, of_const)) return true;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    bool declares = false;
    bool can_move = false;
    bool others = false;
    const QualType self = type_record(s, cls.decl, cls.inst);
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || !assignment_members(s, self, &declares, &can_move, &others) || declares ||
        (others && assignment_templates(s, self)) || !class_bases(s, def, env, &bases, &base_count, &why)) {
        return false;
    }
    if (of_const) return copy_assigned_from_non_const(s, cls, depth);
    return any_class_held(s, def, env, bases, base_count, [&](Entity held) { return assigned_from_non_const_alone(s, held, of_const, depth + 1); });
}

// Whether class `cls` may have an operator= that a const object can be assigned by: no where each it declares is a function that is
// not const, and none is brought in from a base.
static bool has_const_assignment(Sema* s, Entity cls) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return true;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.name != kNameOperatorTok + static_cast<u32>(Tok::Equal)) continue;
        // (A template too: whether it is const is told without its arguments.)
        const u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : child;
        const QualType type = d.kind == DeclKind::Function ? decl_type(s, child, env) : d.kind == DeclKind::FunctionTemplate && fn != 0 ? decl_type_written(s, fn) : 0;
        const Type ft = type != 0 ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || (ft.flags & kTypeConst) || has_explicit_object_param(p, fn)) return true;
    }
    return false;
}

// Whether each member of the union `def` that is a class is assigned its own kind trivially.
static bool union_assigned_by_bytes(Sema* s, u32 def, u32 env, bool rvalue) {
    const Parser* p = s->p;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Field) continue;
        const QualType member = decl_type(s, child, env);
        if (member == 0 || is_unresolved(s, member)) return false;
        u32 quals = 0;
        const Type m = element_type(s, member, &quals);
        if (quals & kQualConst) return false;
        if (m.kind != TypeKind::Record) {
            if (!is_scalar_type(m)) return false;
            continue;
        }
        const QualType part = type_record(s, m.a, m.d);
        const QualType types[2] = {type_reference(s, part, false), type_reference(s, rvalue ? part : part | kQualConst, rvalue)};
        Value plain = {};
        Why why = Why::None;
        if (!trait_value(s, Trait::IsTriviallyAssignable, types, 2, &plain, &why) || plain.bits == 0) return false;
    }
    return true;
}


// Whether every base and member of class `def` is assigned, from an rvalue or an lvalue, as the
// copy or move assignment a class is given or defaults does it. `others`: it declares an operator= that
// something else may choose.
static Answer members_assignable_walk(Sema* s, u32 def, u32 env, bool rvalue, bool others, u32 depth) {
    const Parser* p = s->p;
    Why why = Why::None;
    Answer no = others ? Answer::Unknown : Answer::No;
    if (p->decls.data[def].flags & kDeclUnion) {
        // A union is assigned bit for bit, where all it holds is.
        u32 facts = 0;
        if (!class_facts(s, def, env, &facts, &why, 0)) return Answer::Unknown;
        if (facts & kClassUnknown) return Answer::Unknown;
        // (One it holds that is not: its own is deleted.)
        if (facts & (rvalue ? kClassNonTrivialMoveAssign : kClassNonTrivialCopyAssign | kClassDeletedCopyAssign)) return no;
        if (facts & kClassReferenceOrConst) return no;
        // (From an rvalue where the copy is deleted, or would be: each member says whether it has a move, bit for bit.)
        // (Where it cannot be copied too, by a copy constructor whose requires-clause does not hold or a member's, its members say as well.)
        if (!(rvalue && (facts & (kClassDeletedCopyAssign | kClassNonTrivialCopyAssign))) && !(facts & kClassDeletedCopy))
            return facts & kClassNonTrivialCopyAssign ? Answer::Unknown : Answer::Yes;
    }
    Answer result = Answer::Yes;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    for (u32 i = 0; i < base_count; ++i) {
        if (bases[i].decl == 0) {
            // (A lambda's class: assigned where the lambda captures nothing.)
            if (!lambda_captures_nothing(s, canonical_type(s, bases[i].inst).a)) return no;
            continue;
        }
        Answer base = class_assignable(s, canonical(s, type_of_base(s, bases[i])) & ~kQualMask, 0, rvalue, false, depth + 1, true, def);
        if (base == Answer::No) return no;
        if (base == Answer::Unknown) result = Answer::Unknown;
    }
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind == DeclKind::Class && (d.reserved & kClassAnonymousMember)) {
            // An anonymous union or struct: assigned bit for bit where all it holds is, as
            // TObjectPtr's "union { FObjectPtr ObjectPtr; T* DebugPtr; };" is.
            QualType inner = type_record(s, tag_key(s, child), env);
            Entity held = {};
            u32 facts = 0;
            if (inner == 0 || is_unresolved(s, inner) || !member_class(s, inner, &held) || !class_facts(s, held.decl, held.inst, &facts, &why, 0)) return Answer::Unknown;
            if (!(d.flags & kDeclUnion) && (facts & (kClassNonTrivialCopyAssign | kClassNonTrivialMoveAssign | kClassDeletedCopy)) &&
                !(facts & kClassUnknown)) {
                // (A struct: each of its members as one of the class itself.)
                const Answer each = members_assignable(s, held.decl, held.inst, rvalue, others, depth + 1);
                if (each == Answer::No) return no;
                if (each == Answer::Unknown) result = Answer::Unknown;
                continue;
            }
            // (A copy needs only what it holds to copy bit for bit: an iterator's own move
            // assignment does not keep common_iterator's _Variantish from being copied.)
            u32 against = kClassUnknown | kClassNonTrivialCopyAssign | kClassDeletedCopy | (rvalue ? kClassNonTrivialMoveAssign : 0u);
            // (A union with a deleted copy constructor, by a member that declares a move constructor, is assigned all the same
            // where each member is by a copy of its bytes, as tl::optional's "union { char m_dummy; T m_value; };".)
            const bool by_bytes = (facts & against) == kClassDeletedCopy && (d.flags & kDeclUnion) && union_assigned_by_bytes(s, child, env, rvalue);
            if ((facts & against) && !by_bytes) return Answer::Unknown;
            continue;
        }
        if (d.kind != DeclKind::Field) continue;
        QualType member = decl_type(s, child, env);
        if (member == 0 || is_unresolved(s, member)) return Answer::Unknown;
        u32 quals = 0;
        Type m = element_type(s, member, &quals);
        QualType whole = canonical(s, member);
        const Type mc = type_of(s, whole);
        if (mc.kind == TypeKind::LValueRef || mc.kind == TypeKind::RValueRef) return no;
        if (m.kind == TypeKind::Record) {
            if (quals & kQualConst) {
                // (Only a const operator= of its own takes it.)
                if (!has_const_assignment(s, Entity{m.a, m.d})) return no;
                return Answer::Unknown;
            }
            QualType inner = whole;
            while (type_of(s, inner).kind == TypeKind::Array) inner = canonical(s, type_of(s, inner).a);
            Answer a = class_assignable(s, inner & ~kQualMask, 0, rvalue, false, depth + 1, false, def);
            if ((p->decls.data[def].flags & kDeclUnion) && a != Answer::No) {
                const QualType types[2] = {type_reference(s, inner & ~kQualMask, false), type_reference(s, inner & ~kQualMask, true)};
                Value plain = {};
                a = trait_value(s, Trait::IsTriviallyAssignable, types, 2, &plain, &why) ? answer(plain.bits != 0) : Answer::Unknown;
            }
            if (a == Answer::No) return no;
            if (a == Answer::Unknown) result = Answer::Unknown;
            continue;
        }
        if (quals & kQualConst) return no;
        // (A lambda's closure: by the assignment it is given, defaulted where it captures nothing
        // and deleted where it captures, [expr.prim.lambda.closure]/13.)
        if (m.kind == TypeKind::Closure) {
            if (!lambda_captures_nothing(s, m.a)) return no;
            continue;
        }
        if (!is_scalar_type(m) && m.kind != TypeKind::Vector) result = Answer::Unknown;
    }
    return result;
}

// (Remembered by the class and how it is assigned: classes share members, and walking each as a tree
// takes time exponential in the depth. A class met again while it is being worked out is not known.)
static Answer members_assignable(Sema* s, u32 def, u32 env, bool rvalue, bool others, u32 depth) {
    u64 key = (u64{def} << 32) | (u64{env} << 2) | (rvalue ? 1u : 0u) | (others ? 2u : 0u);
    if (const u32* known = s->assignable_members.find(key)) return *known == 4 ? Answer::Unknown : static_cast<Answer>(*known - 1);
    s->assignable_members.put(key, 4);
    Answer result = members_assignable_walk(s, def, env, rvalue, others, depth);
    s->assignable_members.put(key, static_cast<u32>(result) + 1);
    return result;
}

// Whether an lvalue of class `cls` (canonical, no qualifiers) can be assigned an object of
// itself, or of `source` (0: itself), a class derived from it: a const lvalue of it, or with
// `rvalue` one about to end. (`object`: what is assigned to is not an lvalue, which only an
// operator= with no "&" takes: answered only for a class that declares none.) Answered only where that is
// certain: by the operator= the class declares, or by the one it is given, which is deleted
// where it declares a move constructor or a member or base cannot be assigned in the same way.
// (`holder`: the definition of the class whose member or base it is, whose own operator= assigns it.)
static bool assigned_by_base_alone(Sema* s, QualType cls, QualType* base);
Answer class_assignable(Sema* s, QualType cls, QualType source, bool rvalue, bool object, u32 depth, bool as_base, u32 holder) {
    const Parser* p = s->p;
    const Type c = type_of(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > kClassDepth || c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return Answer::Unknown;
    u32 scope = p->decls.data[def].own_scope;
    if (scope == 0 || p->decls.data[def].kind != DeclKind::Class) return Answer::Unknown;
    // What it declares: an operator= that takes itself, any other operator=, a copy or a move
    // constructor, a destructor.
    bool declares = false;
    bool others = false;
    bool copy_assign_ok = false;  // it declares a copy assignment that is not deleted
    bool copy_provided = false;   // ... nor defaulted
    bool templates = false;       // one that is a template, or brought in from a base
    u32 by_value = 0;             // one that takes it by value
    u32 takers = 0;               // how many take it in this way, but for templates
    const u32* assigns = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
    for (u32 x = assigns != nullptr ? *assigns : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (d.kind != DeclKind::Function) {
            others = true;
            templates = true;
            continue;
        }
        QualType type = decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function || ft.c != 1) return Answer::Unknown;
        QualType taken = canonical(s, s->type_lists.data[ft.b]);
        const Type tc = type_of(s, taken);
        if (tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef) taken = canonical(s, tc.a);
        if ((taken & ~kQualMask) == cls) {
            declares = true;
            const bool takes_const = tc.kind != TypeKind::LValueRef || (qt_quals(canonical(s, tc.a)) & kQualConst) != 0;
            if (tc.kind == TypeKind::Record) by_value = x;
            if (takes_const && (rvalue || tc.kind != TypeKind::RValueRef)) ++takers;
            const DeclSyntax* sx = syntax_or_null(s, x);
            if (tc.kind == TypeKind::LValueRef && !(sx != nullptr && (sx->extra & kSyntaxDeleted))) {
                copy_assign_ok = true;
                if (!(sx != nullptr && (sx->extra & kSyntaxDefaulted)) && (qt_quals(canonical(s, tc.a)) & kQualMask) == kQualConst && !has_trailing_requires(s, x)) copy_provided = true;
            }
        } else {
            others = true;
        }
    }
    bool copy_ctor = false;
    bool move_ctor = false;
    const u32* constructors = p->names.find((u64{scope} << 32) | kNameConstructor);
    u32 steps = 0;
    for (u32 x = constructors != nullptr ? *constructors : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function) continue;
        if (++steps > 256) return Answer::Unknown;
        QualType type = decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function || ft.c == 0) continue;
        // (A copy or move constructor takes one argument: any other parameter has a default,
        // [class.copy.ctor]/1. "match_results(match_results&&, const Alloc&)" is neither.)
        u32 required = 0;
        u32 index = 0;
        for (u32 param = d.first_child; param != 0; param = p->decls.data[param].next) {
            if (p->decls.data[param].kind != DeclKind::Param) continue;
            if (p->decls.data[param].init == 0 && !(p->decls.data[param].flags & kDeclPack)) required = index + 1;
            ++index;
        }
        if (required > 1) continue;
        const Type first = canonical_type(s, s->type_lists.data[ft.b]);
        if ((first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) && (canonical(s, first.a) & ~kQualMask) == cls) {
            if (first.kind == TypeKind::RValueRef) move_ctor = true;
            else copy_ctor = true;
        }
    }
    bool destructor = p->names.find((u64{scope} << 32) | kNameDestructor) != nullptr;
    if (object && (declares || others)) return Answer::Unknown;
    if (declares) {
        // Overload resolution among what it declares: it is given no other copy or move.
        Expr operands[2] = {};
        operands[0].type = cls;
        operands[0].category = kLvalue;
        operands[1].type = (source != 0 ? source : cls) | (rvalue ? 0u : static_cast<u32>(kQualConst));
        operands[1].category = rvalue ? kXvalue : kLvalue;
        OverloadResult r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
        if (r.kind == Overload::None && depth != 0 && by_value != 0 && takers == 1) {
            // (A part whose one operator= takes it by value: chosen all the same where the object that takes cannot be made, as clang has it.)
            r.kind = Overload::Chosen;
            r.decl = by_value;
            r.inst = env;
        }
        if (r.kind == Overload::None || (r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous)) return Answer::No;
        if (r.kind != Overload::Chosen || r.decl == 0) {
            // (Undecided where "using Base::operator=;" brings in a base's, which that base may
            // only be given: from a const lvalue, its copy assignment, if it has one and takes
            // nothing but what these do not take.)
            bool inherits = false;
            for (u32 child = p->decls.data[def].first_child; child != 0 && !inherits; child = p->decls.data[child].next) {
                const Decl& u = p->decls.data[child];
                inherits = u.kind == DeclKind::UsingDecl && u.name == kNameOperatorTok + static_cast<u32>(Tok::Equal);
            }
            const BaseSpec* using_bases = nullptr;
            u32 using_count = 0;
            if (!inherits || !class_bases(s, def, env, &using_bases, &using_count, &why) || using_count != 1 || using_bases[0].is_virtual) return Answer::Unknown;
            return class_assignable(s, canonical(s, type_record(s, using_bases[0].decl, using_bases[0].inst)) & ~kQualMask, 0, rvalue, false, depth + 1, true);
        }
        const Decl& d = p->decls.data[r.decl];
        u32 owner = p->scopes.data[d.scope].owner;
        if (owner == 0 || tag_key(s, owner) != tag_key(s, def)) return Answer::Unknown;
        u8 access = d.reserved & kDeclAccessMask;
        // (A base's protected one is the derived class's to call, as its own operator= does:
        // TDelegate's defaulted move beside TDelegateRegistration's protected one.)
        // (Asked from outside the class, as a trait asks: none. Of a member or base: its holder's to call where it is a friend.)
        if (access == kDeclPrivate || (access == kDeclProtected && !as_base)) {
            if (depth == 0) return s->access_inside == 0 ? Answer::No : Answer::Unknown;
            if (holder == 0) return Answer::Unknown;
            if (!class_may_use(s, Entity{c.a, c.d}, holder)) return Answer::No;
        }
        const DeclSyntax* fx = syntax_or_null(s, r.decl);
        if (fx != nullptr && (fx->extra & kSyntaxDeleted)) return Answer::No;
        if (!(fx != nullptr && (fx->extra & kSyntaxDefaulted))) return depth == 0 && by_value_copy_impossible(s, r, &operands[1], 1, 0) ? Answer::No : Answer::Yes;
        // ("= default": as the one it would be given, the copy or the move it is.)
        QualType type = decl_type(s, r.decl, r.inst);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != 1) return Answer::Unknown;
        rvalue = canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef;
        others = false;
        if (rvalue && copy_assign_ok) {
            // (A move assignment defaulted that would be deleted, a member's move deleted, is
            // ignored by overload resolution: the copy assignment is chosen, [class.copy.assign]/10.)
            Answer moved = members_assignable(s, def, env, true, false, depth);
            if (moved != Answer::No) return moved;
            if (copy_provided) return Answer::Yes;
            rvalue = false;
        }
    } else {
        // The one it is given: one that moves where it declares no copy constructor, move
        // constructor or destructor, else one that copies, which is deleted where it declares
        // a move constructor. (Beside a template it declares, only a yes: that might be chosen
        // over a deleted one, as one that takes a derived class might for an object of that. Any
        // other takes an object of the class itself less well than the one it is given.)
        if (source == 0) others = templates;
        QualType base = 0;
        bool base_declares = false;
        bool base_moves = false;
        bool base_templates = false;
        if (depth == 0 && others && assigned_by_base_alone(s, cls, &base) &&
            assignment_members(s, base, &base_declares, &base_moves, &base_templates) && !base_declares && !base_templates &&
            class_assignable(s, base, 0, rvalue, false, depth + 1, true) == Answer::No &&
            members_assignable(s, def, env, false, false, depth) == Answer::No &&
            (!rvalue || members_assignable(s, def, env, true, false, depth) == Answer::No)) {
            // ("using Base::operator=;" of a base that is given one it deletes, as the class is.)
            return Answer::No;
        }
        bool moves = rvalue && !copy_ctor && !move_ctor && !destructor;
        if (!moves && move_ctor) return others ? Answer::Unknown : Answer::No;
        rvalue = moves;
        if (moves && !others) {
            // (Ignored where it would be deleted, as one defaulted above.)
            const Answer moved = members_assignable(s, def, env, true, false, depth);
            if (moved != Answer::No) return moved;
            rvalue = false;
        }
    }
    // Given or defaulted: every base and member assigned in the same way.
    return members_assignable(s, def, env, rvalue, others, depth);
}

// Whether class `cls` (canonical, no qualifiers) takes assignments only from "using Base::operator=;"
// of its one base, every operator= it declares itself being deleted: then it is the base that is
// assigned to, and `*base` is its type.
static bool assigned_by_base_alone(Sema* s, QualType cls, QualType* base) {
    const Parser* p = s->p;
    const Type c = type_of(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    u32 scope = p->decls.data[def].own_scope;
    if (scope == 0) return false;
    bool inherits = false;
    for (u32 child = p->decls.data[def].first_child; child != 0 && !inherits; child = p->decls.data[child].next) {
        const Decl& u = p->decls.data[child];
        inherits = u.kind == DeclKind::UsingDecl && u.name == kNameOperatorTok + static_cast<u32>(Tok::Equal);
    }
    if (!inherits) return false;
    const u32* assigns = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
    u32 steps = 0;
    for (u32 x = assigns != nullptr ? *assigns : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind == DeclKind::UsingDecl) continue;
        if (++steps > 64 || d.kind != DeclKind::Function) return false;
        const DeclSyntax* fx = syntax_or_null(s, x);
        if (fx == nullptr || !(fx->extra & kSyntaxDeleted)) return false;
    }
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why) || count != 1 || bases[0].is_virtual) return false;
    *base = canonical(s, type_record(s, bases[0].decl, bases[0].inst)) & ~kQualMask;
    return true;
}

// Whether class `cls` (canonical, no qualifiers) declares a copy or move assignment operator (one
// that takes the class by value or by reference) and no operator= that is defaulted: then it has no
// other, and whichever assigns it is one the program provides, so not trivial
// (nlohmann::json's "operator=(basic_json other)").
static bool assignments_all_provided(Sema* s, QualType cls) {
    const Parser* p = s->p;
    const Type c = type_of(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    u32 scope = p->decls.data[def].own_scope;
    if (scope == 0) return false;
    bool copies = false;
    const u32* assigns = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
    for (u32 x = assigns != nullptr ? *assigns : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 64) return false;
        if (d.kind != DeclKind::Function) continue;  // (a template: provided too)
        if (d.flags & kDeclTemplated) continue;
        const DeclSyntax* fx = syntax_or_null(s, x);
        if (fx == nullptr || (fx->extra & kSyntaxDefaulted)) return false;
        QualType type = decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) return false;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function || ft.c != 1) continue;
        const Type taken = canonical_type(s, s->type_lists.data[ft.b]);
        QualType plain = taken.kind == TypeKind::LValueRef || taken.kind == TypeKind::RValueRef ? canonical(s, taken.a) : canonical(s, s->type_lists.data[ft.b]);
        if ((plain & ~kQualMask) == cls) copies = true;
    }
    return copies;
}

// Whether class `cls` (definition `def` read in `env`) declares an operator= that copies it and
// no other but ones that take an object of it, none a template: then it is given no other, and
// those are all an assignment to it can choose from.
static bool declares_copy_assignment_alone(Sema* s, QualType cls, u32 def, u32 env) {
    const Parser* p = s->p;
    u32 scope = p->decls.data[def].own_scope;
    if (scope == 0) return false;
    bool copies = false;
    const u32* assigns = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
    for (u32 x = assigns != nullptr ? *assigns : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 64 || d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) return false;
        QualType type = decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) return false;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function || ft.c != 1) return false;
        const Type taken = canonical_type(s, s->type_lists.data[ft.b]);
        if ((taken.kind != TypeKind::LValueRef && taken.kind != TypeKind::RValueRef) || (canonical(s, taken.a) & ~kQualMask) != cls) return false;
        if (taken.kind == TypeKind::LValueRef) copies = true;
    }
    return copies;
}

// Whether an lvalue of class `cls` (canonical, no qualifiers) can be assigned a value of the
// type `source`, an object of another class not derived from it: by the operator= overload
// resolution chooses, the source converted ("string_view = string", by string's conversion to
// string_view). No only where none is chosen from what the class declares, which is all it has.
Answer assignable_by_conversion(Sema* s, QualType cls, QualType source) {
    const Parser* p = s->p;
    const Type c = type_of(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return Answer::Unknown;
    const Type st = canonical_type(s, source);
    Expr operands[2] = {};
    operands[0].type = cls;
    operands[0].category = kLvalue;
    operands[1].type = st.kind == TypeKind::LValueRef || st.kind == TypeKind::RValueRef ? canonical(s, st.a) : canonical(s, source);
    operands[1].category = st.kind == TypeKind::LValueRef ? kLvalue : kXvalue;
    OverloadResult r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
    if (r.kind == Overload::None && declares_copy_assignment_alone(s, cls, def, env)) return Answer::No;
    if (r.kind == Overload::None) {
        // No operator= of its own takes it: the copy and move assignments it is given
        // take an object made from the value, so it is assignable where it converts ("Val =
        // RRef&&" by "Val(const RRef&)"), and not where it does not.
        bool declares = false;
        bool can_move = false;
        bool templates = false;
        u32 facts = 0;
        if (assignment_members(s, cls, &declares, &can_move, &templates) && !declares) {
            if (class_made_two_ways(s, operands[1], type_reference(s, cls | kQualConst, false))) return Answer::No;
            if (expr_converts(s, operands[1], cls) == 1) return class_assignable(s, cls, 0, true, false, 0, false) == Answer::Yes ? Answer::Yes : Answer::Unknown;
            if (class_facts(s, c.a, c.d, &facts, &why, 0) && !(facts & kClassUnknown) && converts(s, source, cls, &why) == Answer::No) {
                return Answer::No;
            }
        }
        // (Nor where it declares some, none of which takes it: one it may be given beside them would want it converted to the class.
        // "is_assignable_v<string&, optional<const char*>>".)
        if (declares && converts(s, source, cls, &why) == Answer::No) return Answer::No;
    }
    if (r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous) return Answer::No;
    if (r.kind != Overload::Chosen || r.decl == 0) return Answer::Unknown;
    const Decl& d = p->decls.data[r.decl];
    u32 owner = p->scopes.data[d.scope].owner;
    if (owner == 0 || tag_key(s, owner) != tag_key(s, def)) return Answer::Unknown;
    u8 access = d.reserved & kDeclAccessMask;
    // (One that takes the value as it is comes before any the class is given, for which it would be converted.)
    const bool alone = r.worst == 1 || converts(s, source, cls, &why) == Answer::No;
    if (access == kDeclPrivate || access == kDeclProtected) return s->access_inside == 0 && alone ? Answer::No : Answer::Unknown;
    const DeclSyntax* fx = syntax_or_null(s, r.decl);
    if (fx != nullptr && (fx->extra & kSyntaxDeleted)) return alone ? Answer::No : Answer::Unknown;
    if (!(fx != nullptr && (fx->extra & kSyntaxDefaulted))) return by_value_copy_impossible(s, r, &operands[1], 1, 0) ? Answer::No : Answer::Yes;
    // ("= default": as the copy or the move it is, of an object converted to the class.)
    QualType type = decl_type(s, r.decl, r.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c != 1) return Answer::Unknown;
    bool rvalue = canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef;
    Answer own = class_assignable(s, cls, 0, rvalue, false, 0, false);
    return own == Answer::Yes ? Answer::Yes : Answer::Unknown;
}
}  // namespace

bool has_virtual_destructor(Sema* s, u32 decl, u32 inst) {
    u32 facts = 0;
    Why why = Why::None;
    return class_facts(s, decl, inst, &facts, &why, 0) && !(facts & kClassUnknown) && (facts & kClassVirtualDtor) != 0;
}

// Whether the class has virtual functions and a destructor that is not virtual, and is not final: deleting a pointer to
// it does not destroy what a derived class adds. Not where that cannot be told.
bool class_deletes_without_virtual_destructor(Sema* s, u32 decl, u32 inst) {
    u32 facts = 0;
    Why why = Why::None;
    if (!class_facts(s, decl, inst, &facts, &why, 0) || (facts & (kClassUnknown | kClassVirtualDtor | kClassFinal))) return false;
    return (facts & kClassPolymorphic) != 0;
}

bool class_is_dynamic(Sema* s, u32 decl, u32 inst) {
    u32 facts = 0;
    Why why = Why::None;
    return class_facts(s, decl, inst, &facts, &why, 0) && !(facts & kClassUnknown) && (facts & (kClassPolymorphic | kClassVirtualBases)) != 0;
}

// Whether `base` is a virtual base of `derived`: named virtual somewhere on the way down to it.
// False where the bases are not known, with `why` said.
bool is_virtual_base_of(Sema* s, Entity base, Entity derived, bool* result, Why* why, u32 depth) {
    *result = false;
    if (depth > kClassDepth) return false;
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, derived.decl, derived.inst, &def, &env, why)) return false;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, why)) return false;
    for (u32 i = 0; i < count; ++i) {
        if (bases[i].is_virtual && bases[i].decl == base.decl && bases[i].inst == base.inst) {
            *result = true;
            return true;
        }
        if (!is_virtual_base_of(s, base, Entity{bases[i].decl, bases[i].inst}, result, why, depth + 1)) return false;
        if (*result) return true;
    }
    return true;
}

// How many base class subobjects of class `base` an object of class `derived` has, counting a
// virtual base once however many ways it is reached; false if that is not known. `virtual_seen`: one of
// those ways has a virtual base in it. `walked` holds the virtual bases that have been looked into.
struct BaseCount {
    Entity walked[64];
    u32 walked_count;
    u32 count;
    bool virtual_seen;
};

UC_ASSERT_PLAIN_DATA(BaseCount);

static bool count_base_subobjects(Sema* s, Entity base, Entity derived, BaseCount* c, u32 depth) {
    if (base.decl == derived.decl && base.inst == derived.inst) {
        ++c->count;
        return true;
    }
    if (depth > kMostLevels) return false;
    Why why = Why::None;
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 n = 0;
    if (!class_pattern(s, derived.decl, derived.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &n, &why)) return false;
    for (u32 i = 0; i < n; ++i) {
        if (bases[i].decl == 0) return false;
        const Entity b = {bases[i].decl, bases[i].inst};
        if (bases[i].is_virtual) {
            bool again = false;
            for (u32 k = 0; k < c->walked_count && !again; ++k) again = c->walked[k].decl == b.decl && c->walked[k].inst == b.inst;
            if (again) continue;  // (one object, with all that is in it)
            if (c->walked_count == 64) return false;
            c->walked[c->walked_count++] = b;
        }
        const u32 before = c->count;
        if (!count_base_subobjects(s, base, b, c, depth + 1)) return false;
        if (bases[i].is_virtual && c->count > before) c->virtual_seen = true;
    }
    return true;
}

bool base_subobjects(Sema* s, Entity base, Entity derived, u32* count, bool* virtual_seen) {
    BaseCount c = {};
    if (!count_base_subobjects(s, base, derived, &c, 0)) return false;
    *count = c.count;
    *virtual_seen = c.virtual_seen;
    return true;
}

bool is_direct_base(Sema* s, Entity derived, Entity base) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_pattern(s, derived.decl, derived.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return false;
    for (u32 i = 0; i < count; ++i) {
        if (bases[i].decl == base.decl && bases[i].inst == base.inst) return true;
    }
    return false;
}

// The base of `derived`, however far up, that the class `owner` in `env` defines: a template, or a partial specialization with its arguments.
static bool base_defined_by(Sema* s, Entity derived, u32 owner, u32 env, u32 depth, Entity* base) {
    u32 def = 0;
    u32 own_env = 0;
    Why why = Why::None;
    const BaseSpec* listed = nullptr;
    u32 count = 0;
    if (depth > kClassDepth || !class_pattern(s, derived.decl, derived.inst, &def, &own_env, &why)) return false;
    if (depth != 0 && own_env == env && tag_key(s, def) == tag_key(s, owner)) {
        *base = derived;
        return true;
    }
    if (!class_bases(s, def, own_env, &listed, &count, &why)) return false;
    for (u32 i = 0; i < count; ++i) {
        // (A copy: what is asked further up may move the list.)
        const Entity next = {listed[i].decl, listed[i].inst};
        if (base_defined_by(s, next, owner, env, depth + 1, base)) return true;
        if (!class_bases(s, def, own_env, &listed, &count, &why)) return false;
    }
    return false;
}

bool member_of_repeated_base(Sema* s, Entity cls, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (cls.decl == 0 || d.scope == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class || p->scopes.data[d.scope].owner == 0 ||
        !bases_doubtful(s, cls))
        return false;
    // (Of a function template's instance, the class's is the one around it.)
    const u32 maker = inst != 0 ? s->insts.data[inst].tmpl : 0;
    const u32 env = maker != 0 && p->decls.data[maker].kind == DeclKind::FunctionTemplate ? s->insts.data[inst].parent : inst;
    Entity base = {};
    if (!base_defined_by(s, cls, p->scopes.data[d.scope].owner, env, 0, &base)) return false;
    return base_is_repeated(s, cls, base) && !is_direct_base(s, cls, base);
}

bool base_is_repeated(Sema* s, Entity derived, Entity base) {
    u32 count = 0;
    bool hidden = false;
    Entity seen[32] = {};
    u32 seen_count = 0;
    return base_subobjects(s, derived, base, 0, &count, &hidden, seen, &seen_count, false) && count > 1;
}

// Whether certainly neither the class `decl` in `inst` nor a base of it declares a pure function: told without the class's other facts,
// which look into each of its members.
static bool declares_none_pure(Sema* s, u32 decl, u32 inst, u32 depth) {
    const Parser* p = s->p;
    const u64 key = class_answer_key(s, kAskNoPure, decl, inst);
    if (const u64* known = class_answer(s, key)) return static_cast<Answer>((*known & 3) - 1) == Answer::Yes;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* listed = nullptr;
    u32 count = 0;
    if (depth > kClassDepth || !class_pattern(s, decl, inst, &def, &env, &why) || !class_bases(s, def, env, &listed, &count, &why)) return false;
    const u32 cut_before = s->models_cut;
    bool none = true;
    for (u32 child = p->decls.data[def].first_child; child != 0 && none; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind != DeclKind::Function || (d.flags & kDeclFriend)) continue;
        const DeclSyntax* sx = syntax_or_null(s, child);
        none = sx == nullptr || !(sx->extra & kSyntaxPure);
    }
    // (A copy of the list: what is asked below may move it.)
    Temp temp = temp_begin(&s->scratch);
    Array<BaseSpec> bases = {};
    bases.init(&s->scratch, count + 1);
    for (u32 i = 0; i < count; ++i) bases.push(listed[i]);
    for (u32 i = 0; i < count && none; ++i) none = bases.data[i].decl != 0 && declares_none_pure(s, bases.data[i].decl, bases.data[i].inst, depth + 1);
    temp_end(temp);
    keep_class_answer(s, key, none ? Answer::Yes : Answer::No, cut_before);
    return none;
}

// Whether class `type` has a pure virtual function that is not overridden.
bool class_is_abstract(Sema* s, QualType type) {
    Why why = Why::None;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Record && c.a != 0 && declares_none_pure(s, c.a, c.d, 0)) return false;
    return class_trait(s, Trait::IsAbstract, type, &why) == Answer::Yes;
}

bool made_by_conversion(Sema* s, const OverloadResult& r) {
    const QualType given = r.converter != 0 ? conversion_target(s, r.converter, r.converter_inst) : 0;
    return given != 0 && !is_unresolved(s, given) && canonical_type(s, given).kind == TypeKind::Record;
}

static Answer aggregate_rest_made(Sema* s, QualType type, u32 count, QualType left_out = 0);
static Answer made_from_nothing(Sema* s, QualType type, u32 user, bool as_base = false);
static bool member_blocks_default(Sema* s, u32 cls, u32 inst);
static Answer implicit_default_by_members(Sema* s, u32 decl, u32 inst, Why* why);

// Whether a virtual base of class `decl` in `inst`, which the class makes itself and is none of the `left` classes `left_out`, cannot be made of
// nothing.
// (`user`: the class whose constructor makes it.)
static bool virtual_base_not_made(Sema* s, u32 decl, u32 inst, const QualType* left_out, u32 left, u32 user, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (depth > kClassDepth || !class_pattern(s, decl, inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return false;
    bool refused = false;
    for (u32 i = 0; i < count && !refused; ++i) {
        const QualType type = type_of_base(s, bases[i]);
        if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) continue;
        bool made = bases[i].is_virtual;
        for (u32 k = 0; k < left && made; ++k) made = (canonical(s, type) & ~kQualMask) != (canonical(s, left_out[k]) & ~kQualMask);
        if (made) refused = made_from_nothing(s, type, user, true) == Answer::No;
        const Type t = canonical_type(s, type);
        if (!refused) refused = virtual_base_not_made(s, t.a, t.d, left_out, left, user, depth + 1);
    }
    return refused;
}

// Whether constructor `fn` (in `inst`), which class `made` inherits, is deleted in it: another base, or a member with no initializer, of it or
// of a class on the way cannot be made of nothing, [class.inhctor.init]/1.
static bool inherited_deleted(Sema* s, QualType made, u32 fn, u32 inst) {
    const Decl& d = s->p->decls.data[fn];
    if (fn == 0 || d.name != kNameConstructor || d.scope == 0 || s->p->scopes.data[d.scope].kind != ScopeKind::Class) return false;
    const u32 home = tag_key(s, s->p->scopes.data[d.scope].owner);
    made = canonical(s, made) & ~kQualMask;
    if (canonical_type(s, made).kind != TypeKind::Record || tag_key(s, canonical_type(s, made).a) == home) return false;
    const Type of = canonical_type(s, made);
    QualType path[8] = {};
    const u32 length = inherited_constructor_path(s, made, home, inst, path, 8);
    if (length == 0) return false;
    // (Which steps go on to a virtual base, and the last that does. As clang has it, only the first step's base and that last one inherit
    // the constructor: a virtual one between is made as with nothing written.)
    u32 virtual_steps = 0;
    u32 last = 0;
    for (u32 i = 0; i < length; ++i) {
        const Type c = canonical_type(s, i == 0 ? made : path[i - 1]);
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        const BaseSpec* bases = nullptr;
        u32 count = 0;
        if (!class_pattern(s, c.a, c.d, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return false;
        for (u32 b = 0; b < count; ++b) {
            if (!bases[b].is_virtual || (canonical(s, type_of_base(s, bases[b])) & ~kQualMask) != (canonical(s, path[i]) & ~kQualMask)) continue;
            virtual_steps |= 1u << i;
            last = i;
        }
    }
    bool between = false;
    for (u32 i = 0; i < length; ++i) {
        const QualType base = canonical(s, path[i]) & ~kQualMask;
        if (!between && aggregate_rest_made(s, made, 0, base) == Answer::No) return true;
        if (virtual_steps >> i & 1) between = i != 0 && i != last;
        made = base;
    }
    const QualType inherits[2] = {path[0], path[virtual_steps != 0 ? last : length - 1]};
    // (Or a virtual base further up. Or it is written "= default", and deleted in its own class.)
    const Type base = canonical_type(s, made);
    Why why = Why::None;
    if (d.first_child == 0 && declared_default(s, fn) &&
        (member_blocks_default(s, base.a, base.d) || implicit_default_by_members(s, base.a, base.d, &why) == Answer::No))
        return true;
    return virtual_base_not_made(s, of.a, of.d, inherits, 2, tag_key(s, of.a), 0);
}

bool inherited_constructor_deleted(Sema* s, QualType made, u32 fn, u32 inst) { return inherited_deleted(s, made, fn, inst); }

// What the constructor chosen for some arguments says of making the class from them: no where
// none takes them or the one chosen is deleted, or, asked from `outside` the class (a trait), is
// not public; yes where it is one the class declares. (One it does not declare: not told here,
// since whether that is deleted is in the facts. Not public, asked from where it may be a
// member or friend: not told.)
static Answer chosen_constructor(Sema* s, const OverloadResult& r, bool outside) {
    if (made_by_conversion(s, r)) {
        const DeclSyntax* cx = syntax_or_null(s, r.converter);
        if (cx != nullptr && (cx->extra & kSyntaxDeleted)) return Answer::No;
        const u8 access = s->p->decls.data[r.converter].reserved & kDeclAccessMask;
        if (access == kDeclPrivate || access == kDeclProtected) return outside ? Answer::No : s->access_inside != 0 ? Answer::Yes : Answer::Unknown;
        return Answer::Yes;
    }
    if (r.kind == Overload::None || (r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous)) return Answer::No;
    if (r.kind != Overload::Chosen || r.decl == 0 || r.implicit != kImplicitNone) return Answer::Unknown;
    const DeclSyntax* fx = syntax_or_null(s, r.decl);
    if ((fx != nullptr && (fx->extra & kSyntaxDeleted)) || r.deleted_arg) return Answer::No;
    u8 access = s->p->decls.data[r.decl].reserved & kDeclAccessMask;
    if (access == kDeclPrivate || access == kDeclProtected) return outside ? Answer::No : s->access_inside != 0 ? Answer::Yes : Answer::Unknown;
    return Answer::Yes;
}

// Whether a class (t0, its element `element` if an array) is value-initialized, "T()", for the
// constructible traits (`trait` which of them).
static Answer implicit_default_nothrow(Sema* s, u32 decl, u32 inst, u32 depth, QualType left_out = 0);
static bool defaulted_may_throw(Sema* s, QualType type, QualType from, u32 name);

static Answer class_value_init(Sema* s, QualType t0, const Type& element, Trait trait, Why* why, bool outside);
static bool converts_by_another(Sema* s, QualType to, QualType from, Answer* no_throw);

// What the implicit default constructor of a class (`decl` in `inst`) that declares none says
// of making it: no where a field with no initializer is a reference or of a class that no
// constructor makes from no arguments; yes where each base and each such field of a class is
// made from no arguments, and every other field is a number, pointer or enum, or is given an
// initializer. (Unknown otherwise.)
static Answer implicit_default_by_members_walk(Sema* s, u32 decl, u32 inst, Why* why);

static bool class_end_refused(Sema* s, QualType type, bool outside);
static Answer implicit_default_by_members(Sema* s, u32 decl, u32 inst, Why* why) {
    const u64 key = class_answer_key(s, kAskDefaultByMembers, decl, inst);
    if (const u64* known = class_answer(s, key)) return static_cast<Answer>((*known & 3) - 1);
    const u32 cut_before = s->models_cut;
    // (Asked from where the class's own may be used: that says nothing of what the class may use of its bases and members.)
    const u32 inside = s->access_inside;
    s->access_inside = 0;
    const Answer result = implicit_default_by_members_walk(s, decl, inst, why);
    s->access_inside = inside;
    keep_class_answer(s, key, result, cut_before);
    return result;
}

// Whether class `cls` has a constructor with a requires-clause.
static bool constrains_constructor(Sema* s, Entity cls) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind == DeclKind::Function && member.name == kNameConstructor && !(member.flags & kDeclFriend) && has_trailing_requires(s, c))
            return true;
    }
    return false;
}

// Whether class `cls`, a base (`as_base`) or a member of class `user`, is made from no arguments by a constructor that this one may not call, a
// template's or a constrained one too. (`user` 0: made by nobody the class knows.)
static bool default_barred(Sema* s, Entity cls, u32 user, bool as_base) {
    if (default_hidden(s, cls, user, as_base)) return true;
    if (!declares_constructor_template(s, cls) && !constrains_constructor(s, cls)) return false;
    const OverloadResult r = constructors_for(s, type_record(s, cls.decl, cls.inst), nullptr, 0, false, false, true);
    if (r.kind != Overload::Chosen || r.implicit != kImplicitNone || r.decl == 0) return false;
    const u8 access = s->p->decls.data[r.decl].reserved & kDeclAccessMask;
    return (access == kDeclPrivate || (access == kDeclProtected && !as_base)) && (user == 0 || !class_may_use(s, cls, user));
}

static Answer implicit_default_by_members_walk(Sema* s, u32 decl, u32 inst, Why* why) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, decl, inst, &def, &env, why)) return Answer::Unknown;
    Answer result = Answer::Yes;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, why)) result = Answer::Unknown;
    for (u32 i = 0; i < base_count && result != Answer::No; ++i) {
        QualType base = type_of_base(s, bases[i]);
        // (An abstract class never makes its virtual bases, which delete nothing of it then, [class.default.ctor]/2.)
        if (bases[i].is_virtual && class_is_abstract(s, type_record(s, decl, inst))) {
            result = Answer::Unknown;
            continue;
        }
        if (bases[i].decl == 0) {
            if (!lambda_captures_nothing(s, canonical_type(s, base).a)) return Answer::No;
            continue;
        }
        // (By a constructor the base has protected too.)
        const bool usable = base != 0 && !default_barred(s, Entity{bases[i].decl, bases[i].inst}, def, true);
        s->access_inside += usable ? 1 : 0;
        Answer made = base != 0 ? class_value_init(s, base, canonical_type(s, base), Trait::IsConstructible, why, !usable) : Answer::Unknown;
        s->access_inside -= usable ? 1 : 0;
        // (A base no constructor makes from no arguments deletes it: "B() = delete;".)
        if (made == Answer::No || (base != 0 && class_end_refused(s, base, false))) return Answer::No;
        if (made != Answer::Yes) result = Answer::Unknown;
    }
    // (In a union, only a member of a class whose default constructor is not trivial stands in the way, where no member has an
    // initializer, and so does that all are const.)
    const bool is_union = (p->decls.data[def].flags & kDeclUnion) != 0;
    bool some_given = false;
    if (is_union) {
        u32 facts = 0;
        if (!class_facts(s, decl, inst, &facts, why, 0) || (facts & kClassUnknown)) return Answer::Unknown;
        bool some = false;
        bool some_not_const = false;
        bool some_made = false;
        for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
            const bool field = p->decls.data[c].kind == DeclKind::Field;
            if (!field && !(p->decls.data[c].kind == DeclKind::Class && (p->decls.data[c].reserved & kClassAnonymousMember))) continue;
            const QualType type = field ? decl_type(s, c, env) : type_record(s, tag_key(s, c), env);
            if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
            some = some || !unnamed_bit_field(s, c);
            some_given = some_given || gives_initializer(p, c);
            some_not_const = some_not_const || (!const_throughout(s, type) && !unnamed_bit_field(s, c));
            // (A lambda's closure: only one that captures nothing has a default constructor.)
            u32 quals = 0;
            const Type held = element_type(s, type, &quals);
            if (held.kind == TypeKind::Closure && !lambda_captures_nothing(s, held.a)) {
                if (!lambda_captures_something(s, held.a)) return Answer::Unknown;
                some_made = true;
            }
            Entity cls = {};
            u32 inner = 0;
            if (!member_class(s, type, &cls)) continue;
            if (!class_facts(s, cls.decl, cls.inst, &inner, why, 0) || (inner & kClassUnknown)) return Answer::Unknown;
            some_made = some_made || (inner & kClassNonTrivialDefault) || (inner & (kClassUserCtor | kClassDefaultCtor)) == kClassUserCtor;
        }
        if (some && ((some_made && !some_given) || !some_not_const)) return Answer::No;
    }
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind == DeclKind::Class && (member.reserved & kClassAnonymousMember)) {
            const Answer made = implicit_default_by_members(s, tag_key(s, c), env, why);
            u32 inner = 0;
            if (made == Answer::No || !class_facts(s, tag_key(s, c), env, &inner, why, 0)) return made == Answer::No ? made : Answer::Unknown;
            // (One with a const member that has no initializer has none.)
            if ((inner & (kClassReferenceOrConst | kClassUnknown)) == kClassReferenceOrConst) return Answer::No;
            if (made != Answer::Yes) result = Answer::Unknown;
        }
        if (member.kind != DeclKind::Field) continue;
        QualType type = decl_type(s, c, env);
        // (One that cannot be ended deletes it too.)
        QualType ended = type;
        while (ended != 0 && !is_unresolved(s, ended) && canonical_type(s, ended).kind == TypeKind::Array) ended = canonical_type(s, ended).a;
        if (ended != 0 && !is_unresolved(s, ended) && class_end_barred(s, ended, def)) return Answer::No;
        // (Of a union with an initializer that member alone is made: MSVC's std::basic_format_arg. Clang 20 has one of a class that nothing
        // makes from no arguments delete it all the same, later ones follow CWG 2084 as we do: the <format> of MSVC 14.52 needs it.)
        if (member.init != 0 || some_given) continue;
        if (type == 0 || is_unresolved(s, type)) {
            result = Answer::Unknown;
            continue;
        }
        Type ct = canonical_type(s, type);
        if (ct.kind == TypeKind::LValueRef || ct.kind == TypeKind::RValueRef) return Answer::No;
        u32 quals = 0;
        if (ct.kind == TypeKind::Array) ct = element_type(s, type, &quals);
        if (ct.kind == TypeKind::Record) {
            Answer made = class_value_init(s, type_record(s, ct.a, ct.d) | quals, ct, Trait::IsConstructible, why,
                                           default_barred(s, Entity{ct.a, ct.d}, def, false));
            if (made == Answer::No) return Answer::No;
            if (made != Answer::Yes) result = Answer::Unknown;
        } else if (ct.kind == TypeKind::Closure) {
            if (lambda_captures_nothing(s, ct.a)) continue;
            if (!is_union && lambda_captures_something(s, ct.a)) return Answer::No;
            result = Answer::Unknown;
        } else if (is_union && ((quals | qt_quals(canonical(s, type))) & kQualConst)) {
            continue;
        } else if (((quals | qt_quals(canonical(s, type))) & kQualConst) || (ct.kind != TypeKind::Builtin && ct.kind != TypeKind::Pointer &&
                                                                             ct.kind != TypeKind::MemberPointer && ct.kind != TypeKind::Enum)) {
            result = Answer::Unknown;
        }
    }
    return result;
}

// (`as_base`: of a base, whose protected one the class derived from it may use.)
static bool default_hidden(Sema* s, Entity cls, u32 user, bool as_base) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    bool hidden = false;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        const bool is_template = member.kind == DeclKind::FunctionTemplate;
        if ((member.kind != DeclKind::Function && !is_template) || member.name != kNameConstructor || (member.flags & kDeclFriend)) continue;
        // (A template that takes nothing too is not called where one that is no template is.)
        if (is_template) continue;
        bool takes = false;
        for (u32 param = member.first_child; param != 0 && !takes; param = p->decls.data[param].next) {
            const Decl& taken = p->decls.data[param];
            takes = taken.kind == DeclKind::Param && taken.init == 0 && !(taken.flags & kDeclPack);
        }
        if (takes) continue;
        const u32 access = member.reserved & kDeclAccessMask;
        if ((access != kDeclPrivate && access != kDeclProtected) || (as_base && access == kDeclProtected) || has_trailing_requires(s, c)) return false;
        hidden = true;
    }
    return hidden && (user == 0 || !class_may_use(s, cls, user));
}

// Whether class `cls` has two constructors that take nothing, neither the better: two that their constraints alone tell apart,
// "K() requires A<T> = default; K() requires B<T> = default;", or "K(int = 0); K(const char* = 0);". Nothing makes one from no arguments.
static bool default_ambiguous(Sema* s, Entity cls) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    u32 constrained = 0;
    u32 plain = 0;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind != DeclKind::Function || member.name != kNameConstructor || (member.flags & kDeclFriend)) continue;
        bool takes = false;
        for (u32 param = member.first_child; param != 0 && !takes; param = p->decls.data[param].next) {
            const Decl& taken = p->decls.data[param];
            takes = taken.kind == DeclKind::Param && taken.init == 0 && !(taken.flags & kDeclPack);
        }
        if (!takes) ++(has_trailing_requires(s, c) ? constrained : plain);
    }
    if (constrained < 2 && plain < 2) return false;
    const OverloadResult r = constructors_for(s, type_record(s, cls.decl, cls.inst), nullptr, 0, false, false, true);
    return r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous;
}

// Whether class `cls` (of `inst`, not a union) has a member that its implicit default constructor
// cannot make, which deletes it ([class.default.ctor]/2): a reference, or a const one of a type that
// is not a class ("const int32 ModelIndex;"), with no initializer, or a lambda that captures.
static bool member_blocks_default(Sema* s, u32 cls, u32 inst) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls, inst, &def, &env, &why) || (p->decls.data[def].flags & kDeclUnion)) return false;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind != DeclKind::Field || member.init != 0 || has_specifier(s, c, Kw::static_)) continue;
        QualType type = decl_type(s, c, env);
        if (type == 0 || is_unresolved(s, type)) continue;
        Type element = canonical_type(s, type);
        if (element.kind == TypeKind::LValueRef || element.kind == TypeKind::RValueRef) return true;
        QualType at = canonical(s, type);
        while (element.kind == TypeKind::Array) {
            at = canonical(s, element.a);
            element = canonical_type(s, at);
        }
        // (Or of a class that provides none, with a member that nothing gives a value.)
        if ((qt_quals(at) & kQualConst) && element.kind != TypeKind::Closure &&
            (element.kind != TypeKind::Record || const_default_inits(s, at, 0) == 0))
            return true;
        // (A lambda that captures has no default constructor, [expr.prim.lambda.closure]/13.)
        if (element.kind == TypeKind::Closure && !lambda_captures_nothing(s, element.a)) return true;
    }
    // (Or a virtual base of a base, which the class makes itself. An abstract class makes none.)
    u32 facts = 0;
    return class_facts(s, cls, inst, &facts, &why, 0) && (facts & kClassVirtualBases) &&
           !class_is_abstract(s, type_record(s, tag_key(s, cls), inst)) && virtual_base_not_made(s, cls, inst, nullptr, 0, def, 0);
}

// Whether the default constructor chosen for class `cls` (of `inst`), "T() = default;", is deleted by what the class holds,
// [class.default.ctor]/2: a reference with no initializer, or a base or member that nothing makes from no arguments.
static bool defaulted_default_deleted(Sema* s, const OverloadResult& r, u32 cls, u32 inst, Why* why) {
    if (r.kind != Overload::Chosen || r.decl == 0 || r.implicit != kImplicitNone) return false;
    const DeclSyntax* fx = syntax_or_null(s, r.decl);
    if (fx == nullptr || !(fx->extra & kSyntaxDefaulted)) return false;
    return member_blocks_default(s, cls, inst) || implicit_default_by_members(s, cls, inst, why) == Answer::No;
}

static Answer class_value_init(Sema* s, QualType t0, const Type& element, Trait trait, Why* why, bool outside) {
    Answer result = Answer::Unknown;
    u32 facts = 0;
    if (!class_facts(s, element.a, element.d, &facts, why, 0)) return Answer::Unknown;
    if (s->end_let != 0 && (t0 & ~kQualMask) == s->end_let) facts &= ~kClassDeletedDtor;
    if (!(facts & (kClassUserCtor | kClassDefaultCtor)) && member_blocks_default(s, element.a, element.d)) return Answer::No;
    // (Its const members are of classes that make them from nothing, "const std::string s;": as others are then.)
    if ((facts & (kClassUserCtor | kClassDefaultCtor | kClassReferenceOrConst)) == kClassReferenceOrConst) facts &= ~kClassReferenceOrConst;
    if ((facts & kClassUserCtor) && !(facts & kClassDefaultCtor)) {
        // No default constructor declared, but perhaps a template that takes no
        // arguments: "template <class... A> explicit TUniqueObj(A&&...)".
        // (No only where every constructor was seen and none takes no arguments, or the
        // object could not be ended.)
        const OverloadResult r = constructors_for(s, t0 & ~kQualMask, nullptr, 0, false, false, true);
        const Decl& taken = s->p->decls.data[r.decl];
        // (A base's protected one that the class inherits makes it from nothing for all, as clang has it.)
        const bool of_base = r.kind == Overload::Chosen && r.decl != 0 && (taken.reserved & kDeclAccessMask) == kDeclProtected &&
                             taken.kind == DeclKind::Function && tag_key(s, s->p->scopes.data[taken.scope].owner) != tag_key(s, element.a);
        s->access_inside += of_base ? 1 : 0;
        Answer made = chosen_constructor(s, r, outside && !of_base);
        s->access_inside -= of_base ? 1 : 0;
        // (One of a base's that the class inherits, where another base or a member is not made from nothing.)
        if (made == Answer::Yes && inherited_deleted(s, t0, r.decl, r.inst)) made = Answer::No;
        bool chosen = !(facts & kClassDeletedDtor) && made == Answer::Yes;
        if (chosen) result = trait == Trait::IsConstructible ? Answer::Yes : Answer::Unknown;
        if (chosen && trait != Trait::IsConstructible) {
            // (One that a template of no arguments written provides: never trivial, and not
            // throwing where it says so, std::pair's.)
            const DeclSyntax* fx = r.kind == Overload::Chosen && r.decl != 0 ? syntax_or_null(s, r.decl) : nullptr;
            if (fx != nullptr && !(fx->extra & (kSyntaxDefaulted | kSyntaxDeleted))) {
                if (trait == Trait::IsTriviallyConstructible) {
                    result = Answer::No;
                } else if (trait == Trait::IsNothrowConstructible) {
                    int no_throw = made_without_throwing(s, t0, r.decl, r.inst);
                    if (no_throw >= 0) result = answer(no_throw == 1);
                }
            }
        }
        if (chosen && trait != Trait::IsConstructible && result == Answer::Unknown && r.decl != 0 && declared_default(s, r.decl) &&
            noexcept_condition(s, r.decl) == 0) {
            // (Or the one it declares "= default".)
            result = trait == Trait::IsNothrowConstructible ? implicit_default_nothrow(s, element.a, element.d, 0)
                                                            : answer(!(facts & (kClassNonTrivialDefault | kClassNonTrivialDtor)));
        }
        if (made == Answer::Unknown && r.kind == Overload::Chosen && r.decl == 0 && inherits_given_default(s, element.a, element.d)) {
            // (The one a base is given, "struct B : A { using A::A; B(int); };": each base and member is made as by the class's own.)
            const Answer by_members =
                member_blocks_default(s, element.a, element.d) ? Answer::No : implicit_default_by_members(s, element.a, element.d, why);
            if (by_members == Answer::No || trait == Trait::IsConstructible) {
                result = by_members;
            } else if (trait == Trait::IsNothrowConstructible) {
                result = throws_when_ended(s, facts) ? Answer::No : implicit_default_nothrow(s, element.a, element.d, 0);
            } else {
                // (Beside a template that takes nothing too, clang counts it as no trivial one.)
                result =
                    answer(!(facts & (kClassNonTrivialDefault | kClassNonTrivialDtor)) && !default_constructor_template(s, element.a, element.d));
            }
        }
        if ((facts & kClassDeletedDtor) || made == Answer::No) result = Answer::No;
    } else if (!(facts & (kClassUnknown | kClassDeletedDefault | kClassDeletedDtor | kClassUserCtor | kClassReferenceOrConst))) {
        // No constructor declared and nothing in the way: the implicit one, which
        // is trivial unless the facts say otherwise.
        bool trivial = !(facts & (kClassNonTrivialDefault | kClassNonTrivialDtor));
        result = trait == Trait::IsTriviallyConstructible ? answer(trivial) : (trait == Trait::IsConstructible ? Answer::Yes : Answer::Unknown);
    } else if (trait == Trait::IsTriviallyConstructible && ((facts & kClassNonTrivialDefault) || (facts & (kClassNonTrivialDtor | kClassUnknown)) == kClassNonTrivialDtor)) {
        result = Answer::No;
    } else if (trait == Trait::IsTriviallyConstructible && (facts & kClassDefaultCtor) &&
               !(facts & (kClassUnknown | kClassDeletedDefault | kClassDeletedDtor))) {
        // A default constructor of its own that is not provided, "TVector2() = default;"
        // among others: trivial where the implicit one would be. (Not one that is not public.)
        // (Deleted where a member is not made from nothing, "const int x;".)
        result = answer(!(facts & kClassNonTrivialDtor) && (!(facts & kClassReferenceOrConst) || !member_blocks_default(s, element.a, element.d)));
        if (outside && result == Answer::Yes && default_barred(s, Entity{element.a, element.d}, 0, false)) result = Answer::No;
        if (result == Answer::Yes && default_ambiguous(s, Entity{element.a, element.d})) result = Answer::No;
    } else if (trait == Trait::IsTriviallyConstructible && (facts & kClassDefaultCtor) && (facts & kClassDeletedDefault) &&
               !(facts & (kClassUnknown | kClassDeletedDtor | kClassNonTrivialDtor)) && !default_barred(s, Entity{element.a, element.d}, 0, false) &&
               !member_blocks_default(s, element.a, element.d) && implicit_default_by_members(s, element.a, element.d, why) == Answer::Yes) {
        // (One declared "= default" that may be deleted for a member's sake and is not, "const C m;" of a class that holds nothing.)
        const OverloadResult r = constructors_for(s, t0 & ~kQualMask, nullptr, 0, false, false, true);
        if (r.kind == Overload::Chosen && r.decl != 0 && declared_default(s, r.decl)) result = Answer::Yes;
    } else if (trait == Trait::IsConstructible && (facts & kClassDefaultCtor) && !(facts & (kClassUnknown | kClassDeletedDefault | kClassDeletedDtor))) {
        // A default constructor of its own, "T() = default;" among others, unless it is not
        // public ("private: T();").
        // (Not public, asked from where it may be a member or friend: not told.)
        OverloadResult r = constructors_for(s, t0 & ~kQualMask, nullptr, 0, false, false, true);
        Answer made = chosen_constructor(s, r, outside);
        if (made == Answer::Yes && defaulted_default_deleted(s, r, element.a, element.d, why)) made = Answer::No;
        bool hidden = made == Answer::Unknown && r.kind == Overload::Chosen && r.decl != 0 && r.implicit == kImplicitNone;
        result = made == Answer::No ? Answer::No : hidden ? Answer::Unknown : Answer::Yes;
    }
    if (result == Answer::Unknown && trait == Trait::IsNothrowConstructible && !(facts & (kClassUnknown | kClassDeletedDtor)) && !throws_when_ended(s, facts)) {
        // Without throwing: the implicit one where it is trivial; one the class declares where
        // it is declared noexcept ("constexpr allocator() noexcept {}").
        if (!(facts & (kClassUserCtor | kClassDefaultCtor | kClassDeletedDefault | kClassReferenceOrConst | kClassNonTrivialDefault | kClassNonTrivialDtor))) {
            result = Answer::Yes;
        } else if (!(facts & (kClassUserCtor | kClassDefaultCtor | kClassReferenceOrConst))) {
            // The implicit one that is not trivial: where each base and member is made without
            // throwing (std::array<std::vector<int>, 4>), and the class can be made at all.
            Answer quiet = implicit_default_nothrow(s, element.a, element.d, 0);
            if (quiet == Answer::No) result = Answer::No;
            if (quiet == Answer::Yes) result = (facts & kClassDeletedDefault) ? class_value_init(s, t0, element, Trait::IsConstructible, why, outside) : Answer::Yes;
        } else if (facts & kClassDefaultCtor) {
            OverloadResult r = constructors_for(s, t0 & ~kQualMask, nullptr, 0, false, false, true);
            Answer made = chosen_constructor(s, r, outside);
            if (made == Answer::Yes && defaulted_default_deleted(s, r, element.a, element.d, why)) made = Answer::No;
            if (made == Answer::No) result = Answer::No;
            if (made == Answer::Yes && r.kind == Overload::Chosen && r.decl != 0) {
                int no_throw = nothrow_in(s, r.decl, r.inst);
                // ("T() = default;" with no noexcept written: as the implicit one would be,
                // [except.spec]/8.)
                const DeclSyntax* fx = syntax_or_null(s, r.decl);
                if (no_throw == 0 && fx != nullptr && (fx->extra & kSyntaxDefaulted) && noexcept_condition(s, r.decl) == 0) {
                    bool written = false;
                    for (u32 t = s->p->decls.data[r.decl].tok; t < fx->decl_end && !written; ++t) written = kw_at(s, t) == Kw::noexcept_;
                    Answer quiet = written ? Answer::No : implicit_default_nothrow(s, element.a, element.d, 0);
                    no_throw = quiet == Answer::Yes ? 1 : quiet == Answer::No ? 0 : -1;
                }
                if (no_throw >= 0) result = answer(no_throw == 1);
            }
        }
    }
    if (result == Answer::Unknown && (facts & kClassDeletedDefault) && !(facts & (kClassUnknown | kClassUserCtor | kClassDefaultCtor))) {
        // The implicit one, which a member with no initializer whose class cannot be made from
        // no arguments deletes: "struct FCachePutRequest { FCacheRecord Record; };" whose
        // FCacheRecord takes a key (DerivedDataCacheReplay.cpp).
        // (Or made, where every base and member is.)
        Answer by_members = implicit_default_by_members(s, element.a, element.d, why);
        if (by_members == Answer::No || (by_members == Answer::Yes && !(facts & (kClassDeletedDtor | kClassReferenceOrConst)) && trait == Trait::IsConstructible)) result = by_members;
    }
    if (result == Answer::Unknown && trait == Trait::IsTriviallyConstructible &&
        !(facts & (kClassUnknown | kClassUserCtor | kClassDefaultCtor | kClassNonTrivialDefault | kClassNonTrivialDtor))) {
        // (A const member of a class of nothing, "const std::less<> order;", is made from nothing, and trivially.)
        return class_value_init(s, t0, element, Trait::IsConstructible, why, outside);
    }
    if (result == Answer::Unknown && trait == Trait::IsConstructible && !(facts & (kClassUnknown | kClassDeletedDtor))) {
        // One chosen for no arguments that the class declares: a template's, "template <class...
        // A> T(A&&...)"; no where that one is deleted ("T() = delete;") or not public.
        OverloadResult r = constructors_for(s, t0 & ~kQualMask, nullptr, 0, false, false, true);
        result = chosen_constructor(s, r, outside);
        if (result == Answer::Yes && defaulted_default_deleted(s, r, element.a, element.d, why)) result = Answer::No;
    }
    if (result == Answer::Unknown && trait != Trait::IsConstructible && !(facts & kClassUnknown) && (facts & (kClassDeletedDefault | kClassReferenceOrConst))) {
        // (Neither trivially nor without throwing where not at all.)
        if (class_value_init(s, t0, element, Trait::IsConstructible, why, outside) == Answer::No) result = Answer::No;
    }
    return result;
}

// Whether the virtual bases of a class, its own and its bases', are made of nothing without throwing, but for the `length` classes of `path`,
// which an inherited constructor makes.
static Answer virtual_bases_nothrow(Sema* s, u32 decl, u32 inst, const QualType* path, u32 length, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (depth > kClassDepth || !class_pattern(s, decl, inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why))
        return Answer::Unknown;
    Answer result = Answer::Yes;
    for (u32 i = 0; i < count; ++i) {
        const QualType type = type_of_base(s, bases[i]);
        if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
        const Type t = canonical_type(s, type);
        if (t.kind != TypeKind::Record) continue;
        Answer told = virtual_bases_nothrow(s, t.a, t.d, path, length, depth + 1);
        bool made = false;
        for (u32 k = 0; k < length && !made; ++k) made = (canonical(s, path[k]) & ~kQualMask) == (canonical(s, type) & ~kQualMask);
        if (told == Answer::Yes && bases[i].is_virtual && !made) {
            const QualType whole = type_record(s, t.a, t.d);
            told = defaulted_may_throw(s, whole, 0, kNameConstructor) ? Answer::No
                                                                      : class_value_init(s, whole, t, Trait::IsNothrowConstructible, &why, false);
        }
        if (told == Answer::No) return told;
        if (told == Answer::Unknown) result = told;
    }
    return result;
}

// Whether constructor `fn` (in `inst`) makes an object of class `made` without throwing, 1 or 0, or -1 where that is not known. One that is
// inherited makes the base it is of, and the other bases and the members of each class on the way as a default constructor
// would, [class.inhctor.init]: it throws where one of those does.
int made_without_throwing(Sema* s, QualType made, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const int declared = nothrow_in(s, fn, inst);
    const Decl& d = p->decls.data[fn];
    const bool takes_nothing = declared == 0 && d.first_child == 0;
    if ((declared != 1 && !takes_nothing) || d.name != kNameConstructor || d.scope == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class)
        return declared;
    const u32 home = tag_key(s, p->scopes.data[d.scope].owner);
    made = canonical(s, made) & ~kQualMask;
    if (canonical_type(s, made).kind != TypeKind::Record || canonical_type(s, made).a == home) return declared;
    QualType path[8] = {};
    const u32 length = inherited_constructor_path(s, made, home, inst, path, 8);
    if (takes_nothing) {
        // ("B(...)" is a default constructor, and clang has what it throws as of one that is given: as the base's own, which is none where
        // "B()" beside it is as good.)
        const OverloadResult own =
            length != 0 ? constructors_for(s, canonical(s, path[length - 1]) & ~kQualMask, nullptr, 0, false, false, true) : OverloadResult{};
        if (own.kind == Overload::Chosen || !own.surely_ambiguous) return declared;
    }
    u32 facts = 0;
    Why why = Why::None;
    int result = class_facts(s, canonical_type(s, made).a, canonical_type(s, made).d, &facts, &why, 0) ? 1 : -1;
    if (result == 1 && length != 0 && (facts & kClassVirtualBases)) {
        // (Those further up are made by the class too.)
        const Answer above = virtual_bases_nothrow(s, canonical_type(s, made).a, canonical_type(s, made).d, path, length, 0);
        if (above == Answer::No) return 0;
        if (above == Answer::Unknown) result = -1;
    }
    for (u32 i = 0; i < length; ++i) {
        const Type c = canonical_type(s, made);
        const Answer rest = implicit_default_nothrow(s, c.a, c.d, 0, canonical(s, path[i]) & ~kQualMask);
        if (rest == Answer::No) return 0;
        if (rest == Answer::Unknown) result = -1;
        made = path[i];
    }
    return result;
}

// Whether parameter type `param` is made of a value of type `source` without throwing, 1 or 0, or -1 where that is not known: by the constructor or
// the conversion function that makes what it takes, if one does.
static int all_taken_without_throwing(Sema* s, u32 fn, u32 inst, const QualType* sources, u32 count);

constexpr int kNotAsked = 2;
// Whether `value`, no object of the class or of one derived from it, is made the class `to`, or what the reference `to` to a class is bound to, by
// copy-initialization without throwing: 1 or 0, by the function that it calls, never an explicit one; -1 if that is not known. kNotAsked where `to`
// is no class, or where it is told by what "T x(value)" calls.
static int copied_without_throwing(Sema* s, const Expr& value, QualType to) {
    if (value.type == 0 || value.is_list || is_unresolved(s, value.type) || is_unresolved(s, to) || s->taken_depth >= 8) return kNotAsked;
    const Type tc = canonical_type(s, to);
    const bool refers = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef;
    const QualType wanted = refers ? canonical(s, tc.a) : canonical(s, to);
    const QualType cls = wanted & ~kQualMask;
    const Type made = type_of(s, cls);
    const Type from = canonical_type(s, value.type);
    if (made.kind != TypeKind::Record) return kNotAsked;
    const QualType given = type_reference(s, canonical(s, value.type), value.category != kLvalue);
    if (from.kind == TypeKind::Record) {
        bool derived = false;
        Why why = Why::None;
        if ((from.a == made.a && from.d == made.d) || !is_base_of(s, Entity{made.a, made.d}, Entity{from.a, from.d}, &derived, &why, 0) || derived)
            return kNotAsked;
        u32 inst = 0;
        const u32 fn = class_converter(s, given, wanted, &inst, false, refers ? bound_by(s, to) : Bound::Value);
        if (fn != 0) {
            const QualType gives = conversion_target(s, fn, inst);
            if (gives == 0 || is_unresolved(s, gives)) return -1;
            const int quiet = nothrow_in(s, fn, inst);
            if (quiet == 0 || refers || (canonical(s, gives) & ~kQualMask) == cls) return quiet;
            // (Then copied or moved from what that refers to.)
            const QualType copied[2] = {cls, gives};
            Value one = {};
            ++s->taken_depth;
            const bool told = trait_value(s, Trait::IsNothrowConstructible, copied, 2, &one, &why);
            --s->taken_depth;
            return !told ? -1 : one.bits == 0 ? 0 : quiet;
        }
    }
    OverloadResult by = constructors_for(s, cls, &value, 1, true, false, true);
    // (No conversion function gives what the reference is bound to, though one may give an object to copy: a constructor makes it.)
    if (refers && (by.converter != 0 || by.kind != Overload::Chosen)) by = constructors_by_standard(s, cls, value);
    if (by.kind != Overload::Chosen || by.implicit != kImplicitNone || by.decl == 0 || by.converter != 0) return kNotAsked;
    ++s->taken_depth;
    int quiet = made_without_throwing(s, cls, by.decl, by.inst);
    if (quiet == 1) quiet = all_taken_without_throwing(s, by.decl, by.inst, &given, 1);
    --s->taken_depth;
    if (quiet == 1 && default_arguments_throw(s, by.decl, by.inst, 1) == 1) quiet = 0;
    return quiet;
}

static int taken_without_throwing(Sema* s, QualType param, QualType source) {
    if (is_unresolved(s, canonical(s, param))) return -1;
    QualType taken = canonical(s, param);
    const Type reference = type_of(s, taken);
    const bool by_reference = reference.kind == TypeKind::LValueRef || reference.kind == TypeKind::RValueRef;
    if (by_reference) taken = canonical(s, reference.a);
    taken &= ~kQualMask;
    const Type given = canonical_type(s, source);
    const QualType from = canonical(s, given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef ? given.a : source) & ~kQualMask;
    // (Nothing is called for a number that is made of a number.)
    if (type_of(s, taken).kind != TypeKind::Record && type_of(s, from).kind != TypeKind::Record) return 1;
    if (by_reference && from == taken) return 1;
    if (const Type f = type_of(s, from); by_reference && f.kind == TypeKind::Record && type_of(s, taken).kind == TypeKind::Record) {
        const Type p = type_of(s, taken);
        bool derived = false;
        Why why = Why::None;
        if (!is_base_of(s, Entity{p.a, p.d}, Entity{f.a, f.d}, &derived, &why, 0)) return -1;
        if (derived) return 1;
    }
    const QualType types[2] = {taken, source};
    Value made = {};
    Why why = Why::None;
    if (s->taken_depth >= 8) return -1;
    // (That is copy-initialization: an explicit constructor takes no part in it, though it would take the value better.)
    const int copied = copied_without_throwing(s, expr_of_declared(s, source, false), param);
    if (copied != kNotAsked) {
        u32 facts = 0;
        const Type of = type_of(s, taken);
        return copied == 1 && class_facts(s, of.a, of.d, &facts, &why, 0) && throws_when_ended(s, facts) ? 0 : copied;
    }
    ++s->taken_depth;
    const bool told = trait_value(s, Trait::IsNothrowConstructible, types, 2, &made, &why);
    --s->taken_depth;
    return !told ? -1 : made.bits != 0 ? 1 : 0;
}

// Whether the function that overload resolution chose takes each of the `count` values, of types `sources`, without throwing.
static int all_taken_without_throwing(Sema* s, u32 fn, u32 inst, const QualType* sources, u32 count) {
    const QualType type = decl_type(s, fn, inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    int all = 1;
    for (u32 i = 0; i < count && i < ft.c && ft.kind == TypeKind::Function; ++i) {
        const int one = taken_without_throwing(s, s->type_lists.data[ft.b + i], sources[i]);
        if (one == 0) return 0;
        if (one < 0) all = -1;
    }
    return all;
}

// Whether the operator= that overload resolution chose for a value of type `source` assigns it without throwing, 1 or 0: it is declared so,
// and so is the constructor that makes the object it takes from the value, if one is made. -1 where that is not known.
static int assigned_without_throwing(Sema* s, const OverloadResult& r, QualType source) {
    const int no_throw = nothrow_in(s, r.decl, r.inst);
    const QualType type = no_throw == 1 ? decl_type(s, r.decl, r.inst) : 0;
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    return ft.kind != TypeKind::Function || ft.c != 1 ? no_throw : taken_without_throwing(s, s->type_lists.data[ft.b], source);
}

// Whether "a = b", `types` of each, assigns an object of class `cls` one that is of another class or of none, without throwing or trivially
// (`trait`): by the operator= the class declares, or the one it is given, which takes an object made of the value or its base part.
static Answer assigned_from_another(Sema* s, Trait trait, const QualType* types, QualType cls) {
    Value one = {};
    Why why = Why::None;
    if (!trait_value(s, Trait::IsAssignable, types, 2, &one, &why)) return Answer::Unknown;
    if (one.bits == 0) return Answer::No;
    const Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
    if (operands[0].type == 0 || operands[1].type == 0) return Answer::Unknown;
    QualType derived = 0;
    bool rvalue = false;
    bool of_base = assigned_from(s, cls, types[1], &derived, &rvalue);
    AssignmentTold told = AssignmentTold::Nothing;
    OverloadResult r = assignment_with_implicit(s, operands, true, &told);
    bool declares = false;
    bool can_move = false;
    bool templates = false;
    if (told != AssignmentTold::All) {
        r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
        const u32 owner = r.kind == Overload::Chosen && r.decl != 0 ? s->p->scopes.data[s->p->decls.data[r.decl].scope].owner : 0;
        const bool own = owner != 0 && tag_key(s, owner) == tag_key(s, type_of(s, cls).a);
        const bool plain = assignment_members(s, cls, &declares, &can_move, &templates) && !declares && !templates;
        if (plain) {
            r = {};
            r.kind = Overload::Chosen;
            r.implicit = kImplicitMove;
        } else if (!own) {
            return Answer::Unknown;
        }
    }
    if (r.kind != Overload::Chosen) return Answer::Unknown;
    // (One that a base is given, which "using Base::operator=;" brings in: it is the base that is assigned.)
    QualType object = types[0];
    if (told == AssignmentTold::All && r.implicit != kImplicitNone && r.value.type != 0) {
        const QualType of = canonical(s, r.value.type) & ~kQualMask;
        if (of != cls && type_of(s, of).kind == TypeKind::Record) {
            cls = of;
            object = type_reference(s, cls, false);
            of_base = assigned_from(s, cls, types[1], &derived, &rvalue);
        }
    }
    bool moves = rvalue || !of_base;
    if (r.implicit == kImplicitNone) {
        if (r.decl == 0) return Answer::Unknown;
        const DeclSyntax* sx = syntax_or_null(s, r.decl);
        if (sx == nullptr) return Answer::Unknown;
        if (!(sx->extra & kSyntaxDefaulted)) {
            if (trait == Trait::IsTriviallyAssignable) return Answer::No;
            const int no_throw = assigned_without_throwing(s, r, types[1]);
            return no_throw < 0 ? Answer::Unknown : answer(no_throw == 1);
        }
        const QualType type = decl_type(s, r.decl, r.inst);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != 1) return Answer::Unknown;
        moves = canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef;
    } else if (r.implicit == kImplicitCopy) {
        moves = false;
    }
    if (!of_base) {
        // (An object of the class is made of the value first, by a call.)
        if (trait == Trait::IsTriviallyAssignable) return Answer::No;
        const int made = taken_without_throwing(s, cls, types[1]);
        if (made != 1) return made == 0 ? Answer::No : Answer::Unknown;
    }
    const QualType itself[2] = {object, type_reference(s, moves ? cls : cls | kQualConst, moves)};
    if (!trait_value(s, trait, itself, 2, &one, &why)) return Answer::Unknown;
    return answer(one.bits != 0);
}

static bool first_of_own_class(Sema* s, u32 fn, QualType cls, u32 env);

// Whether the operator= chosen for `types`, a reference to a class and what it is assigned, is declared to throw nothing. The assignment a class
// is given asks this of its parts, and not whether an object that such a function takes by value is made without throwing.
static bool own_assignment_quiet(Sema* s, const QualType* types) {
    Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
    if (operands[0].type == 0 || operands[1].type == 0) return false;
    const OverloadResult r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
    if (r.kind != Overload::Chosen || r.decl == 0) return false;
    // (Not one of a base's: the class is given its own, which hides that.)
    const Type c = canonical_type(s, operands[0].type);
    const u32 owner = s->p->scopes.data[s->p->decls.data[r.decl].scope].owner;
    if (owner != 0 && c.kind == TypeKind::Record && tag_key(s, owner) != tag_key(s, c.a) &&
        first_of_own_class(s, r.decl, type_record(s, tag_key(s, owner), r.inst), r.inst))
        return false;
    return !chosen_unusable(s, r.decl, operands[0].type) && nothrow_in(s, r.decl, r.inst) == 1;
}

static Answer part_assigned_by_value(Sema* s, Trait trait, QualType part, bool rvalue);
static Answer parts_taken(Sema* s, Trait trait, u32 def, u32 env, bool rvalue, bool from_non_const = false);

// Whether the assignment a class is given (it declares none) throws nothing: where each base and
// member that is a class is assigned from its own kind without throwing. One whose assignment is
// no plain copy only for a virtual function or base ("class D { virtual ~D(); };") is still given
// one that does not throw. No for a union is not told here.
static Answer given_assignment_nothrow(Sema* s, const Type& tt, QualType target, bool rvalue, Why* why) {
    bool declares = false;
    bool can_move = false;
    bool templates = false;
    Why layout_why = Why::None;
    const RecordLayout* layout = layout_of(s, tt.a, tt.d, &layout_why);
    if (layout == nullptr || !assignment_members(s, target & ~kQualMask, &declares, &can_move, &templates) || declares || templates ||
        (layout->flags & kLayoutUnion)) {
        return Answer::Unknown;
    }
    // (The members of an anonymous union are not asked here, those of an anonymous struct as the class's own.)
    bool structs = false;
    u32 def = 0;
    u32 env = 0;
    Why def_why = Why::None;
    if (!class_pattern(s, tt.a, tt.d, &def, &env, &def_why)) return Answer::Unknown;
    for (u32 c = s->p->decls.data[def].first_child; c != 0; c = s->p->decls.data[c].next) {
        const Decl& member = s->p->decls.data[c];
        if (member.kind != DeclKind::Class || !(member.reserved & kClassAnonymousMember)) continue;
        if (member.flags & kDeclUnion) return Answer::Unknown;
        structs = true;
    }
    if (structs) return parts_taken(s, Trait::IsNothrowAssignable, def, env, rvalue);
    for (u32 i = 0; i < layout->base_count + layout->field_count; ++i) {
        QualType part = 0;
        if (i < layout->base_count) {
            const BasePlace bp = s->bases.data[layout->first_base + i];
            const RecordLayout* bl = layout_of(s, bp.decl, bp.inst, &layout_why);
            if (bl == nullptr) return Answer::Unknown;
            part = type_record(s, tag_key(s, bl->name_decl != 0 ? bl->name_decl : bl->decl), bl->inst);
        } else {
            u32 field = s->field_decls.data[layout->first_field + (i - layout->base_count)];
            if (s->p->decls.data[field].kind != DeclKind::Field) continue;
            part = decl_type(s, field, layout->inst);
            if (part == 0 || is_unresolved(s, part)) return Answer::Unknown;
            // (An array member is assigned element by element.)
            while (type_of(s, canonical(s, part)).kind == TypeKind::Array) part = type_of(s, canonical(s, part)).a;
            if (type_of(s, canonical(s, part)).kind != TypeKind::Record) continue;
        }
        QualType plain_part = canonical(s, part) & ~kQualMask;
        QualType types2[2] = {type_reference(s, plain_part, false), rvalue ? type_reference(s, plain_part, true) : type_reference(s, plain_part | kQualConst, false)};
        Value one = {};
        if (own_assignment_quiet(s, types2)) continue;
        const Answer by_value = part_assigned_by_value(s, Trait::IsNothrowAssignable, plain_part, rvalue);
        if (by_value == Answer::No) return Answer::No;
        if (by_value == Answer::Yes) continue;
        // (What a base has protected the class may use.)
        const bool inside = i < layout->base_count && base_lets_derived(s, plain_part, types2[1], true);
        s->access_inside += inside ? 1 : 0;
        const bool told = trait_value(s, Trait::IsNothrowAssignable, types2, 2, &one, why);
        s->access_inside -= inside ? 1 : 0;
        if (!told) return Answer::Unknown;
        // (One that may throw, or none at all, which leaves the class none either.)
        if (one.bits == 0) return Answer::No;
    }
    return Answer::Yes;
}

// Whether each base and member of class `def` is made or assigned (`trait`) as that says from its own kind, a const lvalue, with
// `rvalue` one about to end, or with `from_non_const` an lvalue that is not const.
static Answer parts_taken(Sema* s, Trait trait, u32 def, u32 env, bool rvalue, bool from_non_const) {
    const Parser* p = s->p;
    const bool assign = trait == Trait::IsTriviallyAssignable || trait == Trait::IsNothrowAssignable || trait == Trait::IsAssignable;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    Answer result = Answer::Yes;
    u32 field = p->decls.data[def].first_child;
    for (u32 i = 0; i < base_count || field != 0;) {
        QualType part = 0;
        const bool is_base = i < base_count;
        if (is_base) {
            // (Each base is assigned by the class that names it, a virtual one too.)
            if (bases[i].is_virtual && (trait == Trait::IsTriviallyAssignable || trait == Trait::IsTriviallyConstructible)) return Answer::No;
            part = type_of_base(s, bases[i]);
            ++i;
            // (Made as a part of the class where no object of it may be, which is what is asked below.)
            if (!assign && (has_hidden_special(s, part, 0) || has_hidden_special(s, part, 4) || class_is_abstract(s, part))) {
                result = Answer::Unknown;
                continue;
            }
        } else {
            const u32 at = field;
            field = p->decls.data[field].next;
            const bool anonymous = p->decls.data[at].kind == DeclKind::Class && (p->decls.data[at].reserved & kClassAnonymousMember);
            // (An anonymous union of a class that can be assigned has a trivial assignment, which throws nothing: one with a member
            // that is assigned by more than a copy of its bytes would be deleted.)
            if (anonymous && assign && trait != Trait::IsAssignable && (p->decls.data[at].flags & kDeclUnion)) continue;
            if (anonymous && trait != Trait::IsTriviallyConstructible && trait != Trait::IsAssignable && trait != Trait::IsNothrowAssignable)
                return Answer::Unknown;
            if (anonymous && trait == Trait::IsNothrowAssignable) {
                // (A struct: each of its members as one of the class itself.)
                const Entity inner = {type_of(s, canonical(s, type_record(s, tag_key(s, at), env))).a,
                                      type_of(s, canonical(s, type_record(s, tag_key(s, at), env))).d};
                u32 inner_def = 0;
                u32 inner_env = 0;
                const Answer each = class_pattern(s, inner.decl, inner.inst, &inner_def, &inner_env, &why)
                                        ? parts_taken(s, trait, inner_def, inner_env, rvalue, from_non_const)
                                        : Answer::Unknown;
                if (each == Answer::No) return each;
                if (each == Answer::Unknown) result = each;
                continue;
            }
            if (!anonymous && p->decls.data[at].kind != DeclKind::Field) continue;
            part = anonymous ? type_record(s, tag_key(s, at), env) : decl_type(s, at, env);
            if (part == 0 || is_unresolved(s, part)) return Answer::Unknown;
            u32 quals = 0;
            const Type element = element_type(s, part, &quals);
            if (element.kind == TypeKind::Closure || (element.kind == TypeKind::Record && (quals & kQualVolatile))) return Answer::Unknown;
            if (element.kind != TypeKind::Record) {
                if (assign && (element.kind == TypeKind::LValueRef || element.kind == TypeKind::RValueRef || (quals & kQualConst))) return Answer::No;
                continue;
            }
            if (assign && (quals & kQualConst)) return Answer::Unknown;
            part = type_record(s, element.a, element.d) | (quals & kQualConst);
        }
        QualType types[2] = {assign ? type_reference(s, part, false) : part, rvalue ? type_reference(s, part, true) : type_reference(s, from_non_const ? part : part | kQualConst, false)};
        Value one = {};
        if (trait == Trait::IsNothrowAssignable && own_assignment_quiet(s, types)) continue;
        const Type of = canonical_type(s, part);
        const Answer by_value = assign ? part_assigned_by_value(s, trait, part, rvalue) : Answer::Unknown;
        if (by_value == Answer::No) return Answer::No;
        if (by_value == Answer::Yes) continue;
        const bool inside = (is_base && assign && base_lets_derived(s, part, types[1], true)) ||
                            (of.kind == TypeKind::Record && class_may_use(s, Entity{of.a, of.d}, def));
        s->access_inside += inside ? 1 : 0;
        const bool told = trait_value(s, trait, types, 2, &one, &why);
        s->access_inside -= inside ? 1 : 0;
        if (!told) result = Answer::Unknown;
        else if (one.bits == 0) return Answer::No;
    }
    return result;
}

// Whether an object of class `cls` is assigned one of its own kind, a const lvalue or with `rvalue` one about to end, trivially or
// without throwing (`trait`), where it is known to be assignable: by the operator= chosen, and one that is given or defaulted as
// each base and member is assigned.
static Answer own_assignment(Sema* s, Trait trait, QualType cls, bool rvalue) {
    const Parser* p = s->p;
    const Type c = type_of(s, cls);
    const bool trivially = trait == Trait::IsTriviallyAssignable;
    u32 facts = 0;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    MoveDeclared declared = {};
    if (!class_facts(s, c.a, c.d, &facts, &why, 0) || (facts & kClassUnknown) || !class_pattern(s, c.a, c.d, &def, &env, &why) || !move_declared(s, c.a, c.d, &declared)) {
        return Answer::Unknown;
    }
    if (trivially && (facts & (kClassPolymorphic | kClassVirtualBases))) return Answer::No;
    bool declares = false;
    bool can_move = false;
    bool templates = false;
    if (!assignment_members(s, cls, &declares, &can_move, &templates) || (!declares && templates && assignment_templates(s, cls))) return Answer::Unknown;
    if (declares) {
        Expr operands[2] = {};
        operands[0].type = cls;
        operands[0].category = kLvalue;
        operands[1].type = cls | (rvalue ? 0u : static_cast<u32>(kQualConst));
        operands[1].category = rvalue ? kXvalue : kLvalue;
        for (u32 tries = 0; tries < 2; ++tries) {
            const OverloadResult r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
            if (r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous) return Answer::No;
            const QualType type = r.kind == Overload::Chosen && r.decl != 0 ? decl_type(s, r.decl, r.inst) : 0;
            const DeclSyntax* fx = type != 0 ? syntax_or_null(s, r.decl) : nullptr;
            if (fx == nullptr || is_unresolved(s, type) || (fx->extra & kSyntaxDeleted) || p->scopes.data[p->decls.data[r.decl].scope].owner != def) return Answer::Unknown;
            bool written = false;
            for (u32 tok = p->decls.data[r.decl].tok; tok < fx->decl_end && !written; ++tok) written = kw_at(s, tok) == Kw::noexcept_;
            const Type ft = canonical_type(s, type);
            const bool moves = ft.kind == TypeKind::Function && ft.c == 1 && canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef;
            if (!(fx->extra & kSyntaxDefaulted) || (written && !trivially)) {
                if (trivially) return Answer::No;
                const int no_throw = nothrow_in(s, r.decl, r.inst);
                return no_throw < 0 ? Answer::Unknown : answer(no_throw == 1);
            }
            rvalue = moves;
            if (!moves || tries != 0) break;
            const Answer moved = members_assignable(s, def, env, true, false, 0);
            if (moved == Answer::Unknown) return Answer::Unknown;
            if (moved == Answer::Yes) break;
            // (A move assignment that is defaulted and deleted is ignored: the copy is chosen, [class.copy.assign]/10.)
            operands[1].type = cls | static_cast<u32>(kQualConst);
            operands[1].category = kLvalue;
        }
    } else if (declared.no_move) {
        rvalue = false;
    }
    // (One of a union that is not deleted is trivial.)
    if (p->decls.data[def].flags & kDeclUnion) return class_assignable(s, cls, 0, rvalue, false, 0, false) == Answer::Yes ? Answer::Yes : Answer::Unknown;
    return parts_taken(s, trait, def, env, rvalue);
}

// How implicit_move_nothrow makes each part.
enum : u32 { kPartsMoved, kPartsCopied, kPartsCopiedNonConst };

static Answer implicit_move_nothrow(Sema* s, u32 decl, u32 inst, u32 depth, u32 copy = kPartsMoved);

// trait_value of a base or member of a class whose constructor is asked: what ends the part is no part of what that constructor is said to throw.
static bool part_told(Sema* s, Trait trait, const QualType* types, u32 count, Value* out, Why* why) {
    ++s->ending_ignored;
    const bool told = trait_value(s, trait, types, count, out, why);
    --s->ending_ignored;
    return told;
}

// ... where a constructor that is defaulted takes `param`.
static u32 parts_made_by(Sema* s, const Type& param) {
    return param.kind == TypeKind::RValueRef ? kPartsMoved : (qt_quals(canonical(s, param.a)) & kQualConst) ? kPartsCopied : kPartsCopiedNonConst;
}

// The same of a base, which is made as a part of the class though no object of its own may be, abstract or with its constructors
// protected: by the constructor it declares for `from`, or by the one it is given.
static Answer base_nothrow(Sema* s, const Type& base, QualType whole, QualType from, u32 depth, u32 copy) {
    MoveDeclared declared = {};
    if (!move_declared(s, base.a, base.d, &declared)) return Answer::Unknown;
    if (!declared.copy_or_move_ctor) return implicit_move_nothrow(s, base.a, base.d, depth + 1, copy == kPartsMoved && declared.anything ? kPartsCopied : copy);
    const Expr given = expr_of_declared(s, from, false);
    const OverloadResult r = given.type != 0 ? constructors_for(s, whole, &given, 1, false, false, true) : OverloadResult{};
    // (The one it is given, beside a template of its own.)
    if (r.kind == Overload::Chosen && (r.implicit == kImplicitCopy || r.implicit == kImplicitMove))
        return implicit_move_nothrow(s, base.a, base.d, depth + 1,
                                     r.implicit == kImplicitMove ? kPartsMoved
                                     : copy == kPartsMoved       ? kPartsCopied
                                                                 : copy);
    if (r.kind != Overload::Chosen || r.decl == 0) return Answer::Unknown;
    if (function_never_throws(s, r.decl, r.inst)) return Answer::Yes;
    // ("= default" on its first declaration throws nothing where the one it would be given does not.)
    const DeclSyntax* sx = syntax_or_null(s, r.decl);
    if (sx == nullptr || !(sx->extra & kSyntaxDefaulted) || (sx->extra & kSyntaxDeleted)) return Answer::Unknown;
    const QualType type = decl_type(s, r.decl, r.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c == 0) return Answer::Unknown;
    const Type taken = canonical_type(s, s->type_lists.data[ft.b]);
    return implicit_move_nothrow(s, base.a, base.d, depth + 1, parts_made_by(s, taken));
}

// Whether the move constructor a class is given (it declares none) throws nothing: where each
// base and member is moved without throwing, a number or a pointer or a class whose own move does
// not throw. (With `copy`, the copy constructor it is given, from a const lvalue of each, or one it
// defaults that takes one that is not const.)
static Answer implicit_move_nothrow(Sema* s, u32 decl, u32 inst, u32 depth, u32 copy) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > kClassDepth || !class_pattern(s, decl, inst, &def, &env, &why)) return Answer::Unknown;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    Answer result = Answer::Yes;
    for (u32 i = 0; i <= base_count; ++i) {
        // The bases, then the fields.
        u32 c = i < base_count ? 0 : p->decls.data[def].first_child;
        for (bool first = true; first || c != 0; first = false) {
            QualType type = 0;
            if (i < base_count) {
                type = type_of_base(s, bases[i]);
            } else {
                while (c != 0 && p->decls.data[c].kind != DeclKind::Field) c = p->decls.data[c].next;
                if (c == 0) break;
                type = decl_type(s, c, env);
                c = p->decls.data[c].next;
            }
            if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
            u32 quals = 0;
            const Type t = element_type(s, type, &quals);
            const bool closure = t.kind == TypeKind::Closure;
            if (t.kind != TypeKind::Record && !closure) continue;
            QualType whole = (closure ? type_closure(s, t.a, t.d, t.b) : type_record(s, t.a, t.d)) | (quals & kQualConst);
            QualType operands[2] = {whole, copy != kPartsMoved ? type_reference(s, copy == kPartsCopied ? whole | kQualConst : whole, false) : type_reference(s, whole, true)};
            if (i < base_count && !closure && class_is_abstract(s, whole)) {
                const Answer part = base_nothrow(s, t, whole, operands[1], depth, copy);
                if (part == Answer::No) return part;
                if (part == Answer::Unknown) result = part;
                break;
            }
            Value v = {};
            Why inner = Why::None;
            const bool known = part_told(s, Trait::IsNothrowConstructible, operands, 2, &v, &inner);
            if (i < base_count && !closure && !(known && v.bits != 0)) {
                // (No, or not told: its constructor may be one that only a class derived from it may call.)
                const Answer part = base_nothrow(s, t, whole, operands[1], depth, copy);
                if (part == Answer::Yes) break;
            }
            if (!known) {
                result = Answer::Unknown;
            } else if (v.bits == 0) {
                return Answer::No;
            }
            if (i < base_count) break;
        }
    }
    return result;
}

// Whether the default constructor a class is given (it declares no constructor) throws nothing:
// where each base and member is made without throwing, and each default member initializer is
// a constant.
// (`left_out`: a base of the class that is made another way.)
static Answer implicit_default_nothrow(Sema* s, u32 decl, u32 inst, u32 depth, QualType left_out) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > kClassDepth || !class_pattern(s, decl, inst, &def, &env, &why)) return Answer::Unknown;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    Answer result = Answer::Yes;
    for (u32 i = 0; i <= base_count; ++i) {
        // The bases, then the fields.
        u32 c = i < base_count ? 0 : p->decls.data[def].first_child;
        for (bool first = true; first || c != 0; first = false) {
            QualType type = 0;
            u32 init = 0;
            u32 field = 0;
            if (i < base_count) {
                type = type_of_base(s, bases[i]);
                if (type != 0 && canonical(s, type) == left_out) break;
            } else {
                while (c != 0 && p->decls.data[c].kind != DeclKind::Field) c = p->decls.data[c].next;
                if (c == 0) break;
                type = decl_type(s, c, env);
                init = p->decls.data[c].init;
                field = c;
                c = p->decls.data[c].next;
            }
            if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
            Type t = canonical_type(s, type);
            // ("C c = {};", "void* p{};": made from nothing, as with no initializer.)
            const bool from_nothing = init != 0 && p->nodes.data[init].kind == NodeKind::InitList && p->nodes.data[init].first == 0;
            if (init != 0 && !from_nothing) {
                // (A number or a pointer from a constant throws nothing.)
                Value known = {};
                Why known_why = Why::None;
                const bool object = t.kind == TypeKind::Record || t.kind == TypeKind::Array;
                if (!object && eval_node(s, init, Env{env, def}, &known, &known_why)) continue;
                // (Else as "noexcept(initializer)" has it, but for what makes an object of its value.)
                const int throws = noexcept_operand(s, init, Env{env, field});
                if (throws == 1) return Answer::No;
                // (What makes the object is told too, but for an array's without braces.)
                const bool braced = p->nodes.data[init].kind == NodeKind::InitList;
                if ((t.kind == TypeKind::Array && !braced) || throws != 0) result = Answer::Unknown;
                continue;
            }
            while (t.kind == TypeKind::Array) t = canonical_type(s, t.a);
            if (t.kind != TypeKind::Record) continue;
            QualType whole = type_record(s, t.a, t.d);
            Why inner = Why::None;
            if (i < base_count) {
                // (A base is made as a part of the class, abstract or with constructors only a derived class may call.)
                ++s->ending_ignored;  // (what ends it is no part of that)
                Answer part = defaulted_may_throw(s, whole, 0, kNameConstructor) ? Answer::No : class_value_init(s, whole, t, Trait::IsNothrowConstructible, &inner, false);
                --s->ending_ignored;
                if (part == Answer::Unknown) {
                    // (By a protected one, as that says.)
                    const OverloadResult r = constructors_for(s, whole, nullptr, 0, false, false, true);
                    const DeclSyntax* fx = r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0 ? syntax_or_null(s, r.decl) : nullptr;
                    const int quiet = fx != nullptr && !(fx->extra & (kSyntaxDefaulted | kSyntaxDeleted)) ? nothrow_in(s, r.decl, r.inst) : -1;
                    if (quiet == 0) part = Answer::No;
                    // (One that is defaulted, as the one it would be given.)
                    if (fx != nullptr && (fx->extra & (kSyntaxDefaulted | kSyntaxDeleted)) == kSyntaxDefaulted) {
                        const int written = nothrow_in(s, r.decl, r.inst);
                        part = written == 1                                         ? Answer::Yes
                               : written == 0 && noexcept_condition(s, r.decl) == 0 ? implicit_default_nothrow(s, t.a, t.d, depth + 1, 0)
                                                                                    : Answer::Unknown;
                    }
                    // (With no parameters, whose defaults might throw.)
                    const QualType made_by = quiet == 1 ? decl_type(s, r.decl, r.inst) : 0;
                    if (made_by != 0 && !is_unresolved(s, made_by) && canonical_type(s, made_by).c == 0) part = Answer::Yes;
                }
                if (part == Answer::No) return part;
                if (part == Answer::Unknown) result = part;
                break;
            }
            Value v = {};
            if (!part_told(s, Trait::IsNothrowConstructible, &whole, 1, &v, &inner)) {
                result = Answer::Unknown;
            } else if (v.bits == 0) {
                return Answer::No;
            }
        }
    }
    return result;
}

// Whether the copy of a class takes a "const C&" as it is: where each member can be copied from a const one, by a deleted
// constructor too, [class.copy.ctor]/7.
static bool copied_as_const(Sema* s, Entity cls) {
    u32 facts = 0;
    Why why = Why::None;
    return class_facts(s, cls.decl, cls.inst, &facts, &why, 0) && !(facts & kClassCopyNonConst);
}

enum : u32 { kBasesMade = 16 };

// The virtual bases of class `decl` in `inst`, and of its bases, put after the `count` of `room` where they are not there. False where they do not
// fit.
static bool add_virtual_bases(Sema* s, u32 decl, u32 inst, BaseSpec* room, u32* count, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (depth > kClassDepth || !class_pattern(s, decl, inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return false;
    for (u32 i = 0; i < base_count; ++i) {
        if (bases[i].decl == 0) continue;
        bool there = !bases[i].is_virtual;
        for (u32 j = 0; j < *count && !there; ++j) there = room[j].decl == bases[i].decl && room[j].inst == bases[i].inst;
        if (!there) {
            if (*count == kBasesMade) return false;
            room[(*count)++] = bases[i];
        }
        if (!add_virtual_bases(s, bases[i].decl, bases[i].inst, room, count, depth + 1)) return false;
    }
    return true;
}

// The bases that class `decl` in `inst` makes or copies itself: its own, `bases`, and the virtual ones of those, in `room` where there are any. (An
// abstract class makes no virtual ones.)
static void bases_made(Sema* s, u32 decl, u32 inst, const BaseSpec** bases, u32* count, BaseSpec* room) {
    u32 facts = 0;
    Why why = Why::None;
    if (*count == 0 || *count > kBasesMade || !class_facts(s, decl, inst, &facts, &why, 0) || !(facts & kClassVirtualBases) ||
        class_is_abstract(s, type_record(s, tag_key(s, decl), inst))) {
        return;
    }
    u32 all = 0;
    for (; all < *count; ++all) room[all] = (*bases)[all];
    if (!add_virtual_bases(s, decl, inst, room, &all, 0)) return;
    *bases = room;
    *count = all;
}

// Whether the copy constructor a class does not declare can copy each base and field from an
// lvalue of it, const where the copy takes "const C&": No if one cannot be ("Off(const Off&) = delete" in a member makes the
// class's own copy deleted), Unknown where one is not told.
static Answer implicit_copy_members(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, decl, inst, &def, &env, &why)) return Answer::Unknown;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    BaseSpec room[kBasesMade];  // plain-data-ok: bases_made fills what is read
    bases_made(s, decl, inst, &bases, &base_count, room);
    // (A class with a part copied only from one that is not const takes "C&", and copies every part from such a one.)
    const u32 given = copied_as_const(s, Entity{decl, inst}) ? u32{kQualConst} : 0u;
    Answer result = Answer::Yes;
    for (u32 i = 0; i <= base_count; ++i) {
        // The bases, then the fields.
        u32 c = i < base_count ? 0 : p->decls.data[def].first_child;
        for (bool first = true; first || c != 0; first = false) {
            QualType type = 0;
            bool mutable_field = false;
            if (i < base_count) {
                type = type_of_base(s, bases[i]);
            } else {
                while (c != 0 && p->decls.data[c].kind != DeclKind::Field &&
                       !(p->decls.data[c].kind == DeclKind::Class && (p->decls.data[c].reserved & kClassAnonymousMember))) {
                    c = p->decls.data[c].next;
                }
                if (c == 0) break;
                type = p->decls.data[c].kind == DeclKind::Field ? decl_type(s, c, env) : type_record(s, tag_key(s, c), env);
                mutable_field = has_specifier(s, c, Kw::mutable_);
                c = p->decls.data[c].next;
            }
            if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
            Type t = canonical_type(s, type);
            if (t.kind == TypeKind::RValueRef) return Answer::No;  // (it cannot be copied)
            while (t.kind == TypeKind::Array) t = canonical_type(s, t.a);
            if (t.kind == TypeKind::Closure) {
                // (A lambda's closure cannot be copied where it holds a copy of what cannot.)
                const u32 held = closure_facts(s, type_closure(s, t.a, t.d, t.b), 0);
                if (held & kClassDeletedCopy) return Answer::No;
                if (held & kClassUnknown) result = Answer::Unknown;
            }
            if (t.kind != TypeKind::Record) continue;
            // (One that declares a move and no copy: its deleted copy is the best for a const object, before any constructor template.
            // A mutable member is no const object, nor is any part of one copied from a "C&": a template may copy it.)
            u32 part_facts = 0;
            Why part_why = Why::None;
            u32 part_quals = given;
            element_type(s, type, &part_quals);
            if (!mutable_field && (part_quals & kQualConst) && class_facts(s, t.a, t.d, &part_facts, &part_why, 0) &&
                (part_facts & kClassMoveNoCopy) && !(part_facts & kClassUnknown))
                return Answer::No;
            // (Nor by a private one, "class A { A(const A&) = default; };", unless the class is a friend of its class.)
            if (!mutable_field && class_facts(s, t.a, t.d, &part_facts, &part_why, 0) &&
                ((part_quals & kQualConst) || (part_facts & kClassCopyNonConst)) && copy_hidden(s, Entity{t.a, t.d}, def, i < base_count))
                return Answer::No;
            // (One copied only from an object that is not const: "C(const C&) = default;" is deleted, whatever template would copy it.)
            if (given != 0 && class_facts(s, t.a, t.d, &part_facts, &part_why, 0) && (part_facts & (kClassCopyNonConst | kClassUnknown)) == kClassCopyNonConst) return Answer::No;
            // (A base that cannot be ended leaves it none either, [class.copy.ctor]/10.)
            if (i < base_count && class_facts(s, t.a, t.d, &part_facts, &part_why, 0) && (part_facts & (kClassDeletedDtor | kClassUnknown)) == kClassDeletedDtor) return Answer::No;
            QualType whole = type_record(s, t.a, t.d);
            // (A member of a union not copied trivially, and an anonymous union that holds one.)
            const bool anonymous = i >= base_count && (p->decls.data[t.a].flags & kDeclUnion) && p->decls.data[t.a].name == 0;
            if (i >= base_count && ((p->decls.data[def].flags & kDeclUnion) || anonymous)) {
                u32 held = 0;
                Why held_why = Why::None;
                if (!class_facts(s, t.a, t.d, &held, &held_why, 0)) return Answer::Unknown;
                if (held & ((anonymous ? 0u : kClassNonTrivialCopy) | kClassDeletedCopy | kClassMoveNoCopy)) return Answer::No;
                if (anonymous) continue;
            }
            if (i < base_count) {
                // (A base's copy constructor declared protected, and its destructor, are the
                // derived class's to call: TSharedFromThis's. Only a deleted one, or none that
                // takes the base, says no.)
                Expr from = expr_of_declared(s, type_reference(s, whole | given, false), false);
                OverloadResult copy = from.type != 0 ? constructors_for(s, whole, &from, 1, false, false, true) : OverloadResult{};
                Answer made = from.type != 0 ? chosen_constructor(s, copy, false) : Answer::Unknown;
                u8 access = made == Answer::Unknown && copy.kind == Overload::Chosen && copy.decl != 0 && copy.implicit == kImplicitNone
                                ? s->p->decls.data[copy.decl].reserved & kDeclAccessMask
                                : 0;
                if (made == Answer::No) return Answer::No;
                // (A copy the base defaults, deleted by what it holds: "Leaf(const Leaf&) = default" of a reference to an rvalue.)
                if (made == Answer::Yes && copy.kind == Overload::Chosen && copy.decl != 0) {
                    const DeclSyntax* bx = syntax_or_null(s, copy.decl);
                    u32 base_facts = 0;
                    Why base_why = Why::None;
                    if (bx != nullptr && (bx->extra & kSyntaxDefaulted) && class_facts(s, t.a, t.d, &base_facts, &base_why, 0) && (base_facts & kClassDeletedCopy) &&
                        implicit_copy_members(s, t.a, t.d) == Answer::No) {
                        return Answer::No;
                    }
                }
                if (made == Answer::Yes || access == kDeclProtected) break;
                // (A private one is its friends' alone.)
                if (access == kDeclPrivate && !class_may_use(s, Entity{t.a, t.d}, def)) return Answer::No;
            }
            // (A mutable member is copied from one that is not const: see moved_by_members.)
            QualType held = canonical(s, type);
            while (canonical_type(s, held).kind == TypeKind::Array) held = canonical(s, canonical_type(s, held).a);
            const u32 own = qt_quals(held) & kQualConst;
            QualType operands[2] = {whole, type_reference(s, mutable_field && copied_as_const(s, Entity{t.a, t.d}) ? whole : whole | given | own, false)};
            Value v = {};
            Why inner = Why::None;
            u32 base_facts = 0;
            if (!trait_value(s, Trait::IsConstructible, operands, 2, &v, &inner)) {
                result = Answer::Unknown;
            } else if (v.bits == 0 && i < base_count && !(class_facts(s, t.a, t.d, &base_facts, &inner, 0) && (base_facts & (kClassDeletedCopy | kClassMoveNoCopy)))) {
                // (A base's copy constructor may be protected, which the class's own copy may
                // call though is_constructible from outside says no: TSharedFromThis's. Only
                // one the base deletes, or inherits deleted, is certainly no copy.)
                result = Answer::Unknown;
            } else if (v.bits == 0) {
                return Answer::No;
            }
            if (i < base_count) break;
        }
    }
    return result;
}

// Whether the copy constructor a class does not declare is certainly deleted: it declares a
// move and no copy, or a base or field cannot be copied.
static bool implicit_copy_deleted(Sema* s, u32 decl, u32 inst) {
    u32 facts = 0;
    Why why = Why::None;
    if (!class_facts(s, decl, inst, &facts, &why, 0)) return false;
    return (facts & kClassMoveNoCopy) || ((facts & kClassDeletedCopy) && implicit_copy_members(s, decl, inst) == Answer::No);
}

// Whether class `a` is certainly neither class `b` nor a base of it.
static bool base_apart(Sema* s, const Type& a, const Type& b) {
    bool is_base = true;
    Why why = Why::None;
    return is_base_of(s, Entity{a.a, a.d}, Entity{b.a, b.d}, &is_base, &why, 0) && !is_base;
}

// Whether class `b` is certainly a base of class `a`.
static bool derived_from(Sema* s, const Type& a, const Type& b) {
    bool is_base = false;
    Why why = Why::None;
    return (a.a != b.a || a.d != b.d) && is_base_of(s, Entity{b.a, b.d}, Entity{a.a, a.d}, &is_base, &why, 0) && is_base;
}

// Whether the copy constructor of a class is certainly deleted by what it holds, a reference to
// an rvalue in it or in a base or field (std::tuple<T&&>); not one declared "= delete", which is
// not told here.
bool class_copy_deleted_by_members(Sema* s, u32 decl, u32 inst) {
    u32 facts = 0;
    Why why = Why::None;
    if (!class_facts(s, decl, inst, &facts, &why, 0)) return false;
    return (facts & kClassDeletedCopy) && !(facts & kClassUnknown) && implicit_copy_members(s, decl, inst) == Answer::No;
}


static bool declares_constructor_template(Sema* s, Entity cls) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.name == kNameConstructor && d.kind == DeclKind::FunctionTemplate && !(d.flags & kDeclFriend)) return true;
    }
    return false;
}

static bool holds_constructor_template(Sema* s, u32 def, u32 inst) {
    const Parser* p = s->p;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    if (!class_bases(s, def, inst, &bases, &count, &why)) return false;
    for (u32 i = 0; i < count; ++i) {
        if (bases[i].decl != 0 && declares_constructor_template(s, Entity{bases[i].decl, bases[i].inst})) return true;
    }
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Field) continue;
        const QualType type = decl_type(s, child, inst);
        Entity member = {};
        if (type != 0 && !is_unresolved(s, type) && member_class(s, type, &member) && declares_constructor_template(s, member)) return true;
    }
    return false;
}

static bool holds_what_never_moves(Sema* s, Entity cls) {
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, cls.decl, cls.inst, &why);
    if (layout == nullptr) return false;
    for (u32 i = 0; i < layout->base_count + layout->field_count; ++i) {
        Entity part = {};
        u32 quals = 0;
        if (i < layout->base_count) {
            const BasePlace base = s->bases.data[layout->first_base + i];
            part = Entity{base.decl, base.inst};
        } else {
            const u32 field = s->field_decls.data[layout->first_field + (i - layout->base_count)];
            // (An unnamed struct or union is a member as any other is.)
            const QualType type = s->p->decls.data[field].kind == DeclKind::Field ? decl_type(s, field, layout->inst) : type_record(s, tag_key(s, field), layout->inst);
            if (type == 0 || is_unresolved(s, type) || !member_class(s, type, &part)) continue;
            element_type(s, type, &quals);
        }
        u32 facts = 0;
        if (!class_facts(s, part.decl, part.inst, &facts, &why, 0)) continue;
        // (A union moves no member that its own class says how to move or copy.)
        if ((layout->flags & kLayoutUnion) && !(facts & kClassUnknown) && (facts & (kClassNonTrivialMove | kClassNonTrivialCopy))) {
            // (But one that is moved trivially beside a copy of its own: "A(const A&); A(A&&) = default;".)
            const QualType held = type_record(s, part.decl, part.inst) | (quals & kQualConst);
            QualType moved[2] = {held, type_reference(s, held, true)};
            Value trivially = {};
            if (!trait_value(s, Trait::IsTriviallyConstructible, moved, 2, &trivially, &why) || trivially.bits == 0) return true;
            continue;
        }
        // (One it is not given a move for its destructor or its operator= has none, whatever its members do. A template may take the rvalue.)
        MoveDeclared theirs = {};
        const bool told = !(facts & kClassUnknown) && move_declared(s, part.decl, part.inst, &theirs);
        if (told && (facts & kClassCopyNonConst) && (!(facts & (kClassNonTrivialMove | kClassDefaultedMove)) || (theirs.anything && !theirs.copy_or_move_ctor)) &&
            !declares_constructor_template(s, part)) {
            return true;
        }
        // (Or that no constructor makes from an rvalue, its own move deleted. One that is not public may be the holder's to call.)
        if (!told || (facts & (kClassPrivateDtor | kClassProtectedDtor)) || theirs.hidden_ctor) continue;
        const QualType whole = type_record(s, part.decl, part.inst) | (quals & kQualConst);
        // (An abstract base is made and moved as a part of the class, though no object of its own is.)
        if (i < layout->base_count && class_is_abstract(s, whole)) continue;
        QualType types[2] = {whole, type_reference(s, whole, true)};
        Value one = {};
        if (trait_value(s, Trait::IsConstructible, types, 2, &one, &why) && one.bits == 0) return true;
    }
    return false;
}

// Whether operator= `fn` of the instance `env` may be a copy or move assignment of its class `cls`: not "C& operator=(int)".
static bool takes_own_class(Sema* s, u32 fn, QualType cls, u32 env) {
    const QualType type = decl_type(s, fn, env);
    if (type == 0 || is_unresolved(s, type)) return true;
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function || ft.c != 1 || is_unresolved(s, s->type_lists.data[ft.b])) return true;
    const Type first = canonical_type(s, s->type_lists.data[ft.b]);
    const Type taken = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical_type(s, first.a) : first;
    const Type own = canonical_type(s, cls);
    return taken.kind == TypeKind::Record && taken.a == own.a;
}

// Whether the first parameter of constructor `fn` of the instance `env` is of its class `cls`, or a reference to it.
static bool first_of_own_class(Sema* s, u32 fn, QualType cls, u32 env) {
    const QualType type = decl_type(s, fn, env);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c == 0) return false;
    const Type first = canonical_type(s, s->type_lists.data[ft.b]);
    const Type taken = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical_type(s, first.a) : first;
    const Type own = canonical_type(s, cls);
    return taken.kind == TypeKind::Record && taken.a == own.a && taken.d == own.d;
}

// Whether constructor template `tmpl` of the instance `env` may be chosen for an object of its class `cls`: not one that needs more than
// that object, nor "C(tag, Args&&...)", whose tag an object would have to be converted to.
static bool template_may_copy(Sema* s, u32 tmpl, Entity cls, u32 env) {
    const Parser* p = s->p;
    const u32 fn = p->decls.data[tmpl].target;
    if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) return true;
    u32 count = 0;
    bool pack = false;
    if (params_needed(s, fn, &count, &pack) > 1 || (count == 0 && !pack)) return false;
    const u32 first = p->decls.data[fn].first_child;
    if (first == 0 || p->decls.data[first].kind != DeclKind::Param || (p->decls.data[first].flags & kDeclPack)) return true;
    const QualType type = decl_type(s, first, env);
    // (One that takes any object by value, "template <class U> C(U)", is never made for one of the class, [class.copy.ctor]/5.)
    if (type != 0 && type_of(s, canonical(s, type)).kind == TypeKind::Param) return false;
    if (type == 0 || is_unresolved(s, type)) return true;
    const Type given = canonical_type(s, type);
    const Type taken = given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef ? canonical_type(s, given.a) : given;
    return taken.kind == TypeKind::Record && (taken.a == cls.decl || derived_from(s, type_of(s, type_record(s, cls.decl, cls.inst)), taken));
}

static bool move_declared(Sema* s, u32 decl, u32 inst, MoveDeclared* out) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, decl, inst, &def, &env, &why)) return false;
    *out = MoveDeclared{};
    // Whether something other than a derived class may name the class's private members: a friend, or a class in it.
    bool others = false;
    for (u32 c = p->decls.data[def].first_child; c != 0 && !others; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        others = (member.flags & kDeclFriend) != 0 || member.kind == DeclKind::ClassTemplate || (member.kind == DeclKind::Class && !(member.flags & kDeclHidden));
    }
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        // ("using Base::operator=;": a base's, which declares none of its own.)
        if ((member.flags & kDeclFriend) || member.kind == DeclKind::UsingDecl) continue;
        const u8 access = member.reserved & kDeclAccessMask;
        // (One deleted is no more there for a friend than for the rest: "private: Entry(const Entry&) = delete;".)
        if (member.name == kNameOperatorTok + static_cast<u32>(Tok::Equal) && member.kind == DeclKind::Function && !takes_own_class(s, c, type_record(s, decl, inst), env)) continue;
        const DeclSyntax* sx = syntax_or_null(s, c);
        const bool deleted = sx != nullptr && (sx->extra & kSyntaxDeleted) != 0;
        const bool nobodys = access == kDeclPrivate && !others;
        const bool hidden = !deleted && (access == kDeclProtected || access == kDeclPrivate) && !nobodys;
        if (member.name == kNameOperatorTok + static_cast<u32>(Tok::Equal) && hidden) out->hidden_assign = true;
        if (member.name == kNameOperatorTok + static_cast<u32>(Tok::Equal) && nobodys) out->nobodys = true;
        if (member.name == kNameDestructor || member.name == kNameOperatorTok + static_cast<u32>(Tok::Equal)) {
            out->anything = true;
            if (member.kind == DeclKind::Function) out->no_move = true;
        }
        if (member.name != kNameConstructor) continue;
        if (member.kind == DeclKind::FunctionTemplate && template_may_copy(s, c, Entity{tag_key(s, decl), inst}, env)) out->copy_or_move_ctor = true;
        if (member.kind != DeclKind::Function) continue;
        QualType type = decl_type(s, c, env);
        if (type == 0 || is_unresolved(s, type)) return false;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function || ft.c == 0) continue;
        QualType first = s->type_lists.data[ft.b];
        if (is_unresolved(s, first)) return false;
        const Type pt = canonical_type(s, first);
        if (pt.kind != TypeKind::LValueRef && pt.kind != TypeKind::RValueRef) continue;
        const Type target = canonical_type(s, pt.a);
        if (target.kind == TypeKind::Record && target.a == tag_key(s, decl) && (target.d == inst || target.d == env)) {
            out->copy_or_move_ctor = out->no_move = true;
            if (hidden) out->hidden_ctor = true;
            if (nobodys) out->nobodys = true;
        }
    }
    if (out->copy_or_move_ctor) out->anything = true;
    return true;
}

// Whether moving an object of a class may not be what its copy and move usually are: it declares a
// move and no copy, or one of them deleted, or it holds (and declares nothing) what is so.
static bool move_restricted_walk(Sema* s, Entity cls, u32 depth);

// The fields of class definition `def`, those of its anonymous members among them, into `fields`,
// each a union's where `variant` says so. False where there are too many.
struct MovedFields {
    u32 field[64];
    bool variant[64];
    bool nested[64];  // in an anonymous member
    u32 count;
};

static bool moved_fields(const Parser* p, u32 def, bool variant, MovedFields* out, u32 depth) {
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind == DeclKind::Class && (member.reserved & kClassAnonymousMember)) {
            if (depth > 4 || !moved_fields(p, c, variant || (member.flags & kDeclUnion) != 0, out, depth + 1)) return false;
        } else if (member.kind == DeclKind::Field) {
            if (out->count == 64) return false;
            out->field[out->count] = c;
            out->variant[out->count] = variant;
            out->nested[out->count] = depth != 0;
            ++out->count;
        }
    }
    return true;
}

static bool own_specials(Sema* s, Entity cls, OwnSpecials* out) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    *out = {};
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        const bool assign = member.name == kNameOperatorTok + static_cast<u32>(Tok::Equal);
        if (member.flags & kDeclFriend) continue;
        if (member.name == kNameDestructor) out->destructor = true;
        if (!assign && member.name != kNameConstructor) continue;
        // ("using Base::operator=;" brings what an object of the class may be given to.)
        if (member.kind == DeclKind::UsingDecl) out->by_template[assign] = out->by_template[assign] || assign;
        if (member.kind == DeclKind::FunctionTemplate && (assign || template_may_copy(s, c, cls, env))) out->by_template[assign] = true;
        if (member.kind != DeclKind::Function) continue;
        const QualType type = decl_type(s, c, env);
        if (type == 0 || is_unresolved(s, type)) return false;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function || ft.c == 0) continue;
        u32 count = 0;
        bool pack = false;
        if (ft.c != 1 && params_needed(s, c, &count, &pack) > 1) continue;
        const QualType first = s->type_lists.data[ft.b];
        if (is_unresolved(s, first)) return false;
        const Type given = canonical_type(s, first);
        const bool refers = given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef;
        const Type taken = refers ? canonical_type(s, given.a) : given;
        if (taken.kind != TypeKind::Record || taken.a != tag_key(s, cls.decl) || (taken.d != cls.inst && taken.d != env)) continue;
        const u32 quals = refers ? qt_quals(canonical(s, given.a)) & kQualMask : 0;
        const bool moves = given.kind == TypeKind::RValueRef;
        const u8 access = member.reserved & kDeclAccessMask;
        Special* const at = moves ? &out->move[assign] : &out->copy[assign];
        const DeclSyntax* sx = syntax_or_null(s, c);
        if (!refers || quals != (moves ? 0u : static_cast<u32>(kQualConst)) || *at != Special::NotDeclared || sx == nullptr || has_trailing_requires(s, c)) {
            out->by_value[assign] = !refers && !has_trailing_requires(s, c) && (!out->odd[assign] || out->by_value[assign]);
            out->odd[assign] = true;
            continue;
        }
        *at = (sx->extra & kSyntaxDeleted) ? Special::Deleted : (sx->extra & kSyntaxDefaulted) ? Special::Defaulted : Special::Written;
        if (*at != Special::Deleted && (access == kDeclPrivate || access == kDeclProtected)) {
            out->odd[assign] = true;
            out->by_value[assign] = false;
        }
    }
    return true;
}

// (Both remembered in one map by the class and the question: classes share members, as
// members_assignable's do. One met again while it is being worked out is not one.)

static bool move_restricted(Sema* s, Entity cls, u32 depth) {
    const u64 key = moved_key(cls, 0);
    if (const u32* known = s->moved_members.find(key)) return *known == 2;
    s->moved_members.put(key, 1);
    const bool result = move_restricted_walk(s, cls, depth);
    s->moved_members.put(key, result ? 2u : 1u);
    return result;
}

static bool move_restricted_walk(Sema* s, Entity cls, u32 depth) {
    u32 facts = 0;
    Why why = Why::None;
    if (depth > kClassDepth || !class_facts(s, cls.decl, cls.inst, &facts, &why, 0)) return false;
    if (facts & (kClassMoveNoCopy | kClassDeletedCopy | kClassDeletedCopyAssign | kClassCopyNonConst)) return true;
    if (declares_deleted_move(s, cls, false) || declares_deleted_move(s, cls, true)) return true;
    MoveDeclared declared = {};
    if (!move_declared(s, cls.decl, cls.inst, &declared)) return declared.nobodys;
    if (declared.no_move) {
        // (Those it declares "= default" are what its parts let them be.)
        OwnSpecials own = {};
        if (declared.nobodys || !own_specials(s, cls, &own) || (own.odd[0] && !own.by_value[0]) || (own.odd[1] && !own.by_value[1])) return declared.nobodys || declared.hidden_ctor || declared.hidden_assign;
        // ("C& operator=(C)" beside one that takes a reference: an object about to end, or any, is given to neither.)
        if (own.by_value[1] && (own.copy[1] != Special::NotDeclared || own.move[1] != Special::NotDeclared)) return true;
    }
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
    for (u32 i = 0; i < base_count; ++i) {
        if (bases[i].decl != 0 && move_restricted(s, Entity{bases[i].decl, bases[i].inst}, depth + 1)) return true;
    }
    MovedFields fields = {};
    if (!moved_fields(s->p, def, (s->p->decls.data[def].flags & kDeclUnion) != 0, &fields, 0)) return false;
    for (u32 i = 0; i < fields.count; ++i) {
        QualType type = decl_type(s, fields.field[i], env);
        Entity member = {};
        if (type == 0 || is_unresolved(s, type) || !member_class(s, type, &member)) continue;
        if (move_restricted(s, member, depth + 1)) return true;
        // (A union's own is deleted where a member's is not trivial.)
        u32 theirs = 0;
        if (fields.variant[i] && class_facts(s, member.decl, member.inst, &theirs, &why, 0) &&
            (theirs & (kClassNonTrivialMove | kClassNonTrivialCopy | kClassNonTrivialMoveAssign | kClassNonTrivialCopyAssign))) return true;
    }
    return false;
}

// is_constructible(C, C&&), is_assignable(C&, C&&) and their trivial forms, where a move of C is not
// the usual one. A class that declares a move assignment and no copy or move constructor cannot be
// constructed from an rvalue of itself. One that declares nothing moves each member; where one
// cannot be moved, its move is deleted, which overload resolution passes over, so it copies each.
// Unknown where this says nothing. `from_const` asks the same of a const lvalue of C, which each member is copied from.
static Answer moved_by_members_walk(Sema* s, Trait trait, Entity cls, bool from_const, bool itself);

// (`itself`: of the copy the class is given or declares "= default", whatever else would take the object.)
static Answer moved_by_members(Sema* s, Trait trait, Entity cls, bool from_const, bool itself) {
    const u32 which = trait == Trait::IsConstructible ? 1u : trait == Trait::IsTriviallyConstructible ? 2u : trait == Trait::IsAssignable ? 3u : 4u;
    const u64 key = moved_key(cls, which | (s->access_inside != 0 ? 8u : 0u) | (from_const ? 16u : 0u) | (itself ? 32u : 0u));
    if (const u32* known = s->moved_members.find(key)) return *known == 4 ? Answer::Unknown : static_cast<Answer>(*known - 1);
    s->moved_members.put(key, 4);
    // (Asked from where the class's own may be used: that says nothing of what the class may use of its bases and members.)
    const u32 inside = s->access_inside;
    s->access_inside = 0;
    const Answer result = moved_by_members_walk(s, trait, cls, from_const, itself);
    s->access_inside = inside;
    s->moved_members.put(key, static_cast<u32>(result) + 1);
    return result;
}

// Whether the one operator= that takes a const object of class `cls`, or with `rvalue` one about to end, is "C& operator=(C)", which anybody may
// call: *taken is that one.
static bool assigned_by_value_alone(Sema* s, Entity cls, bool rvalue, u32* taken) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    OwnSpecials own = {};
    *taken = 0;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || !own_specials(s, cls, &own) || !own.by_value[1]) return false;
    for (u32 m = p->decls.data[def].first_child; m != 0; m = p->decls.data[m].next) {
        const Decl& d = p->decls.data[m];
        if (d.name != kNameOperatorTok + static_cast<u32>(Tok::Equal)) continue;
        const DeclSyntax* sx = d.kind == DeclKind::Function ? syntax_or_null(s, m) : nullptr;
        const QualType type = sx != nullptr ? decl_type(s, m, env) : 0;
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != 1) return false;
        const QualType first = canonical(s, s->type_lists.data[ft.b]);
        const Type fc = type_of(s, first);
        const bool refers = fc.kind == TypeKind::LValueRef || fc.kind == TypeKind::RValueRef;
        const Type of = refers ? canonical_type(s, fc.a) : fc;
        // (Not "C&&" for what is not about to end, nor "C&" for what is const. One for another class or a number is no matter.)
        if (of.kind != TypeKind::Record || of.a != tag_key(s, cls.decl) || of.d != cls.inst) continue;
        if ((fc.kind == TypeKind::RValueRef && !rvalue) || (fc.kind == TypeKind::LValueRef && !(qt_quals(canonical(s, fc.a)) & kQualConst))) continue;
        const u8 access = d.reserved & kDeclAccessMask;
        if (*taken != 0 || refers || (sx->extra & kSyntaxDeleted) || access == kDeclPrivate || access == kDeclProtected) return false;
        *taken = m;
    }
    return *taken != 0;
}

// Whether `part`, the type of a base or member, is a class assigned by "C& operator=(C)" of its class, which is chosen where the object it takes
// cannot be made too, as clang has it: in the way `trait` asks.
static Answer part_assigned_by_value(Sema* s, Trait trait, QualType part, bool rvalue) {
    // (A base may be a lambda's closure too, which is assigned by no function of its own.)
    const Type pt = canonical_type(s, part);
    if (pt.kind != TypeKind::Record) return Answer::Unknown;
    const Entity cls = {pt.a, pt.d};
    u32 taken = 0;
    if (!assigned_by_value_alone(s, cls, rvalue, &taken)) return Answer::Unknown;
    if (trait == Trait::IsAssignable) return Answer::Yes;
    const int no_throw = trait == Trait::IsNothrowAssignable ? nothrow_in(s, taken, cls.inst) : 0;
    return no_throw < 0 ? Answer::Unknown : answer(no_throw == 1);
}

static Answer moved_by_members_walk(Sema* s, Trait trait, Entity cls, bool from_const, bool itself) {
    const Parser* p = s->p;
    const bool assign = trait == Trait::IsAssignable || trait == Trait::IsTriviallyAssignable;
    const bool trivially = trait == Trait::IsTriviallyAssignable || trait == Trait::IsTriviallyConstructible;
    u32 facts = 0;
    Why why = Why::None;
    MoveDeclared declared = {};
    if (!class_facts(s, cls.decl, cls.inst, &facts, &why, 0) || !move_declared(s, cls.decl, cls.inst, &declared)) return Answer::Unknown;
    OwnSpecials own = {};
    // ("C& operator=(C)", a copy assignment: of the constructors that says only that no move is given.)
    if (declared.anything && (!own_specials(s, cls, &own) || own.odd[assign] || (own.odd[!assign] && !own.by_value[!assign]) || (own.destructor && !assign && (facts & (kClassPrivateDtor | kClassProtectedDtor))))) {
        return !from_const && !assign && (facts & kClassMoveNoCopy) && !declared.copy_or_move_ctor ? Answer::No : Answer::Unknown;
    }
    const bool declares_copy = own.copy[0] != Special::NotDeclared || own.copy[1] != Special::NotDeclared || own.by_value[!assign];
    const bool declares_move = own.move[0] != Special::NotDeclared || own.move[1] != Special::NotDeclared;
    const Special copy = own.copy[assign] == Special::NotDeclared && declares_move ? Special::Deleted : own.copy[assign];
    const Special move = own.move[assign];
    const bool no_move = move == Special::NotDeclared && (declares_copy || declares_move || own.destructor);
    // (A template is not preferred to what takes the object as it is, but to the copy for an object about to end.)
    const bool by_template = own.by_template[assign] && !itself;
    if (facts & (kClassUnknown | kClassDeletedDtor)) return Answer::Unknown;
    if (trivially && (facts & (kClassPolymorphic | kClassVirtualBases))) return Answer::Unknown;
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why) ||
        !move_restricted(s, cls, 0)) {
        return Answer::Unknown;
    }
    BaseSpec room[kBasesMade];  // plain-data-ok: bases_made fills what is read
    if (!assign) bases_made(s, cls.decl, cls.inst, &bases, &base_count, room);
    MovedFields fields = {};
    if (!moved_fields(p, def, (p->decls.data[def].flags & kDeclUnion) != 0, &fields, 0)) return Answer::Unknown;
    // (From an rvalue of each member, then, where one cannot be, from a const lvalue of each.)
    for (u32 copying = from_const || no_move ? 1 : 0; copying < 2; ++copying) {
        const Special with = copying != 0 ? copy : move;
        if (copying != 0 && !from_const && by_template) {
            // (Whether one is: where the move that was passed over is among those asked, as for a const object about to end, which that
            // does not take. One by "const C&" is not, beside the copy.)
            Expr operands[2] = {};
            operands[0].type = type_record(s, cls.decl, cls.inst);
            operands[0].category = kLvalue;
            operands[1].type = operands[0].type | (!assign || move != Special::NotDeclared ? static_cast<u32>(kQualConst) : 0u);
            operands[1].category = kXvalue;
            const OverloadResult r = assign ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false)
                                            : constructors_for(s, operands[0].type, &operands[1], 1, false, false, true);
            if (r.kind != Overload::None && r.kind != Overload::Chosen) return Answer::Unknown;
            if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0 && p->decls.data[p->decls.data[r.decl].parent].kind == DeclKind::FunctionTemplate) {
                const QualType type = decl_type(s, r.decl, r.inst);
                const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                if (ft.kind != TypeKind::Function || ft.c == 0) return Answer::Unknown;
                if (canonical_type(s, s->type_lists.data[ft.b]).kind != TypeKind::LValueRef) return trivially ? Answer::No : Answer::Unknown;
            }
        }
        if (with == Special::Deleted) break;
        // (The copy it is given takes "C&" for what a base or member takes: no const object, and none about to end.)
        if (copying != 0 && !assign && own.copy[0] == Special::NotDeclared && (facts & kClassCopyNonConst)) break;
        if (with == Special::Written) return answer(!trivially);
        // (A reference or const member: both assignments are deleted.)
        bool all = !assign || !(facts & kClassReferenceOrConst);
        bool all_trivial = assign || !(facts & kClassNonTrivialDtor);
        // (The bases, then the fields.)
        for (u32 i = 0; i < base_count + fields.count && all; ++i) {
            const bool base = i < base_count;
            const u32 c = base ? 0 : fields.field[i - base_count];
            // (A union's member must be made trivially, else the union's own is deleted.)
            const bool variant = !base && fields.variant[i - base_count];
            const Trait plain = assign ? Trait::IsTriviallyAssignable : Trait::IsTriviallyConstructible;
            QualType type = base ? type_of_base(s, bases[i]) : decl_type(s, c, env);
            Entity held = {};
            if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
            if (base && bases[i].decl != 0) {
                // (A base's protected destructor is the derived class's to call, which a
                // question about the base from outside would not tell.)
                u32 theirs = 0;
                if (!class_facts(s, bases[i].decl, bases[i].inst, &theirs, &why, 0)) return Answer::Unknown;
                // (Nor is an object made that has a base whose destructor is private: that base could not be ended.)
                if (!assign && (theirs & kClassPrivateDtor) && !class_may_use(s, Entity{bases[i].decl, bases[i].inst}, def)) {
                    all = false;
                    break;
                }
                if (!assign && (theirs & (kClassPrivateDtor | kClassProtectedDtor))) return Answer::Unknown;
            }
            const Type written = canonical_type(s, type);
            // (A member "T&&" is moved as any reference is, and cannot be copied.)
            if (copying != 0 && !assign && written.kind == TypeKind::RValueRef) all = false;
            if (!member_class(s, type, &held)) {
                // (A lambda that captures is not assigned, [expr.prim.lambda.closure]/13.)
                // (In an anonymous struct or union, whose own assignment clang does not ask for, nor counts as deleted, it is let be.)
                if (assign && (base || !fields.nested[i - base_count]) &&
                    (written.kind == TypeKind::LValueRef || written.kind == TypeKind::RValueRef || const_throughout(s, type)))
                    all = false;
                Type element = written;
                while (element.kind == TypeKind::Array) element = canonical_type(s, element.a);
                if (assign && element.kind == TypeKind::Closure && !lambda_captures_nothing(s, element.a)) all = false;
                if (!assign && element.kind == TypeKind::Closure) {
                    // (Copied and moved as what it holds copies of is.)
                    const u32 closure = closure_facts(s, type_closure(s, element.a, element.d, element.b), 0);
                    if (closure & kClassUnknown) return Answer::Unknown;
                    const bool as_const = copying != 0 || (qt_quals(canonical(s, type)) & kQualConst) != 0;
                    if (as_const && (closure & kClassDeletedCopy)) all = false;
                    if (closure & ((as_const ? kClassNonTrivialCopy : kClassNonTrivialMove) | kClassNonTrivialDtor)) all_trivial = false;
                }
                continue;
            }
            // (With the member's own qualifiers: a const member is moved as "const T&&".)
            u32 quals = 0;
            element_type(s, type, &quals);
            quals &= kQualMask;
            QualType whole = type_record(s, held.decl, held.inst) | quals;
            // ("C(const C&) = default;" is deleted for one copied only from an object that is not const, whatever template would copy it.)
            u32 held_facts = 0;
            if (copying != 0 && !assign && class_facts(s, held.decl, held.inst, &held_facts, &why, 0) && (held_facts & (kClassCopyNonConst | kClassUnknown)) == kClassCopyNonConst) {
                all = false;
                break;
            }
            if (copying != 0 && assign && copy == Special::Defaulted && copy_assigned_from_non_const(s, held, 0)) {
                all = false;
                break;
            }
            // (A mutable member is copied from one that is not const, where the class's copy takes a "const C&" as it is.)
            const bool as_is = !base && has_specifier(s, c, Kw::mutable_) && copied_as_const(s, held);
            QualType types[2] = {assign ? type_reference(s, whole, false) : whole,
                                 copying != 0 ? type_reference(s, as_is ? whole : whole | kQualConst, false) : type_reference(s, whole, true)};
            Value one = {};
            if (!trait_value(s, variant ? plain : assign ? Trait::IsAssignable : Trait::IsConstructible, types, 2, &one, &why)) return Answer::Unknown;
            all = one.bits != 0;
            // (What a base has protected its derived class may use.)
            const bool inside = class_may_use(s, held, def) || (base && base_lets_derived(s, whole, types[1], assign));
            if (!all && inside) {
                // (Asked from outside: the class itself may use what is not public.)
                ++s->access_inside;
                const bool told = trait_value(s, variant ? plain : assign ? Trait::IsAssignable : Trait::IsConstructible, types, 2, &one, &why);
                --s->access_inside;
                if (!told) return Answer::Unknown;
                all = one.bits != 0;
            }
            if (!all && base && !assign && class_is_abstract(s, whole)) {
                // (An abstract base is made as a part of the class, though no object of its own is: by the constructor that takes it.)
                const Expr from = expr_of_declared(s, types[1], false);
                const Answer made = from.type != 0 ? chosen_constructor(s, constructors_for(s, whole, &from, 1, false, false, true), false) : Answer::Unknown;
                if (made == Answer::Unknown || trivially) return Answer::Unknown;
                all = made == Answer::Yes;
            }
            // (The assignment is chosen whether its parameter, a C, can be made or not: that is found only where it is called.)
            if (!all && assign && !trivially && !variant && part_assigned_by_value(s, Trait::IsAssignable, whole, copying == 0) == Answer::Yes)
                all = true;
            if (!all) {
                // (A no that rests on access alone is not told: the holder may be a friend.)
                MoveDeclared theirs = {};
                const bool hidden = !move_declared(s, held.decl, held.inst, &theirs) || (assign ? theirs.hidden_assign : theirs.hidden_ctor);
                if (hidden && inside) return Answer::Unknown;
            }
            if (all && trivially) {
                s->access_inside += inside ? 1 : 0;
                const bool told = trait_value(s, trait, types, 2, &one, &why);
                s->access_inside -= inside ? 1 : 0;
                if (!told) return Answer::Unknown;
                all_trivial = all_trivial && one.bits != 0;
            }
        }
        if (all) return answer(!trivially || all_trivial);
    }
    return by_template ? Answer::Unknown : Answer::No;
}

// Of an object of class `cls` made of `value`, one of the class, where direct-initialization would choose an explicit constructor: whether
// an argument may be passed so all the same, by another that is not explicit: 1 or 0. -1 where the one chosen is not explicit.
static int copied_past_explicit(Sema* s, QualType cls, const Expr& value) {
    const OverloadResult direct = resolve_constructor(s, cls, &value, 1, false, false);
    if (direct.kind != Overload::Chosen || direct.implicit != kImplicitNone || direct.decl == 0 || constructor_is_explicit(s, direct.decl, direct.inst) != 1) return -1;
    const OverloadResult copied = resolve_constructor(s, cls, &value, 1, true, false);
    return copied.kind == Overload::Chosen && copied.implicit == kImplicitNone && copied.decl != 0 && !chosen_unusable(s, copied.decl, cls) ? 1 : 0;
}

// Whether the constructor or function `r` chose takes, by value, an object of its own class that
// the class's copy cannot make: an lvalue of a move-only class given to a parameter of that class.
// From inside `user`, a function or a class (0 for neither), which may be the class's friend.
bool by_value_copy_impossible(Sema* s, const OverloadResult& r, const Expr* args, u32 argc, u32 user) {
    if (r.kind != Overload::Chosen || r.decl == 0 || r.implicit != kImplicitNone) return false;
    const QualType chosen_type = decl_type(s, r.decl, r.inst);
    return chosen_type != 0 && !is_unresolved(s, chosen_type) && by_value_copy_impossible_to(s, canonical_type(s, chosen_type), args, argc, user);
}

bool copy_impossible(Sema* s, QualType param_type, const Expr& arg, u32 user, bool let_end) {
    if (arg.is_list && arg.list_count == 1 && arg.list_items == 0 && arg.list_inner == 0 && arg.designated == 0) {
        // (An object of the class or of one derived from it, alone in braces: copied as by itself.)
        const Expr one = list_element(s, arg);
        const Type taken = canonical_type(s, param_type);
        const Type given = one.type != 0 && !one.is_list && !is_unresolved(s, one.type) ? canonical_type(s, one.type) : Type{};
        bool of_class = taken.kind == TypeKind::Record && given.kind == TypeKind::Record && taken.a == given.a && taken.d == given.d;
        Why one_why = Why::None;
        if (taken.kind != TypeKind::Record || given.kind != TypeKind::Record ||
            (!of_class && (!is_base_of(s, Entity{taken.a, taken.d}, Entity{given.a, given.d}, &of_class, &one_why, 0) || !of_class))) {
            return false;
        }
        return copy_impossible(s, param_type, one, user, let_end);
    }
    if (arg.type == 0 || is_unresolved(s, arg.type) || arg.is_list) return false;
    const QualType param = canonical(s, param_type);
    const Type pc = type_of(s, param);
    if (arg.category == kPrvalue) {
        // (A temporary is the parameter itself; one of a class derived from the parameter's is moved from.)
        const Type given = canonical_type(s, arg.type);
        bool derived = false;
        Why derived_why = Why::None;
        if (pc.kind != TypeKind::Record || given.kind != TypeKind::Record || (pc.a == given.a && pc.d == given.d) ||
            !is_base_of(s, Entity{pc.a, pc.d}, Entity{given.a, given.d}, &derived, &derived_why, 0) || !derived) {
            return false;
        }
        Expr moved = arg;
        moved.category = kXvalue;
        return copy_impossible(s, param_type, moved, user, let_end);
    }
    const Type ac = canonical_type(s, arg.type);
    if (ac.kind != TypeKind::Record) return false;
    const bool refers = pc.kind == TypeKind::RValueRef || (pc.kind == TypeKind::LValueRef && (qt_quals(canonical(s, pc.a)) & kQualMask) == kQualConst);
    const QualType made_type = (refers ? canonical(s, pc.a) : param) & ~kQualMask;
    const Type mc = refers ? type_of(s, made_type) : pc;
    if (mc.kind != TypeKind::Record) return false;
    bool of_class = mc.a == ac.a && mc.d == ac.d;
    const bool of_itself = of_class;
    if (!of_class && base_apart(s, mc, ac)) {
        // (Asked of such an object in turn: a constructor is given the argument itself.)
        if (s->value_copied != 0 || class_given(s, arg, param)) return false;
        // (An object of another class, made by a constructor that takes this one by value, "template <class T> A(T)".)
        const OverloadResult made = resolve_constructor(s, made_type, &arg, 1, true, false);
        // (Or a function gives an lvalue of what cannot be copied.)
        if (!refers && made.weighed && made.converter != 0 && made.surely_none && made.kind == Overload::None) return true;
        s->value_copied = made_type;
        const bool impossible = made.kind == Overload::Chosen && made.converter == 0 && by_value_copy_impossible(s, made, &arg, 1, user);
        s->value_copied = 0;
        return impossible;
    }
    if (refers) return false;
    Why base_why = Why::None;
    // (Or of a class derived from it, whose part of that class is copied.)
    if (!of_class && (!is_base_of(s, Entity{pc.a, pc.d}, Entity{ac.a, ac.d}, &of_class, &base_why, 0) || !of_class)) return false;
    // (To make that object the class would use a constructor that takes one, such as "template <class T> B(T)" of a base inherited: never made.)
    const QualType object = param & ~kQualMask;
    if (s->value_copied == object) return true;
    const QualType outer = s->value_copied;
    s->value_copied = object;
    const bool inside = user != 0 && class_may_use(s, Entity{pc.a, pc.d}, user);
    if (inside) ++s->access_inside;
    // (An xvalue is moved, not copied: the class's constructors say.)
    bool impossible = (arg.category != kXvalue && class_copy_deleted_by_members(s, pc.a, pc.d) && !copied_from_non_const(s, param & ~kQualMask, arg)) || class_constructible_from(s, object, arg, let_end) == 0;
    // (That is direct-initialization: an explicit constructor may be the one that cannot make it, and is none here.)
    if (impossible && !of_itself) {
        const OverloadResult copied = resolve_constructor(s, object, &arg, 1, true, false);
        const OverloadResult direct = resolve_constructor(s, object, &arg, 1, false, false);
        // (Nor is a class's deleted copy what makes it where another constructor takes the object by reference.)
        const QualType maker = copied.kind == Overload::Chosen && copied.implicit == kImplicitNone && copied.decl != 0 ? decl_type(s, copied.decl, copied.inst) : 0;
        const Type mt = maker != 0 && !is_unresolved(s, maker) ? canonical_type(s, maker) : Type{};
        const TypeKind taken = mt.kind == TypeKind::Function && mt.c != 0 ? type_of(s, canonical(s, s->type_lists.data[mt.b])).kind : TypeKind::None;
        impossible = copied.kind != Overload::Chosen || (direct.kind != Overload::Chosen && !direct.surely_ambiguous) ||
                     (taken == TypeKind::LValueRef || taken == TypeKind::RValueRef
                          ? chosen_unusable(s, copied.decl, object) || (copied.decl == direct.decl && declared_default(s, copied.decl))
                          : copied.decl == direct.decl && copied.inst == direct.inst) ||
                     by_value_copy_impossible(s, copied, &arg, 1, user);
    }
    // (Nor of the class itself: where the copy that is deleted is explicit, another constructor may take the object.)
    if ((impossible || let_end) && of_itself) {
        const int copied = copied_past_explicit(s, object, arg);
        if (copied >= 0) impossible = copied == 0;
    }
    // (A parameter is copy-initialized: not by an explicit copy constructor.)
    if (!impossible) {
        Why why = Why::None;
        impossible = converts(s, type_reference(s, arg.type, arg.category == kXvalue), param & ~kQualMask, &why) == Answer::No;
    }
    if (inside) --s->access_inside;
    s->value_copied = outer;
    return impossible;
}

bool by_value_copy_impossible_to(Sema* s, const Type ft, const Expr* args, u32 argc, u32 user, bool let_end) {
    if (ft.kind != TypeKind::Function) return false;
    for (u32 i = 0; i < argc && i < ft.c; ++i) {
        if (copy_impossible(s, s->type_lists.data[ft.b + i], args[i], user, let_end)) return true;
    }
    return false;
}

// Whether the copy constructor a class does not declare is certainly deleted (it declares a move and no copy, or
// something it holds cannot be copied).
// Which copy constructors and copy assignments class `def` declares, as bits 1 (constructor) and 2 (assignment): those any class
// may call, and in `hidden` those that are private (or, but `as_base`, protected).
static u32 declared_copies(Sema* s, u32 def, bool as_base, u32* hidden) {
    const Parser* p = s->p;
    u32 open = 0;
    *hidden = 0;
    for (u32 m = p->decls.data[def].first_child; m != 0; m = p->decls.data[m].next) {
        const Decl& member = p->decls.data[m];
        const bool assigns = member.name == kNameOperatorTok + static_cast<u32>(Tok::Equal);
        if (member.kind != DeclKind::Function || (member.flags & kDeclFriend) || (member.name != kNameConstructor && !assigns)) continue;
        // (One parameter of the class, by value or "&". Told by the tokens: reading the type could make instances.)
        u32 param = 0;
        u32 count = 0;
        for (u32 c = member.first_child; c != 0; c = p->decls.data[c].next) {
            if (p->decls.data[c].kind != DeclKind::Param) continue;
            param = c;
            ++count;
        }
        const DeclSyntax* x = count == 1 ? syntax_or_null(s, param) : nullptr;
        if (x == nullptr) continue;
        bool named = false;
        bool other = false;
        for (u32 t = x->spec_first; t < x->decl_end; ++t) {
            const PpToken& at = tok_at(s, t);
            named = named || (at.kind == Tok::Identifier && at.ident == p->decls.data[def].name);
            // (Nor "C* parent" or "Handle<C>", which are other types.)
            other = other || at.kind == Tok::AmpAmp || at.kind == Tok::Star || at.kind == Tok::LParen || at.kind == Tok::LSquare || (at.kind == Tok::Less && !named);
        }
        if (!named || other) continue;
        const u32 access = member.reserved & kDeclAccessMask;
        const u32 bit = assigns ? 2u : 1u;
        if (access == kDeclPrivate || (access == kDeclProtected && !as_base)) *hidden |= bit;
        else open |= bit;
    }
    return open;
}

// Whether class `cls` writes "volatile": it may have a copy constructor or assignment that takes a volatile object.
static bool class_mentions_volatile(Sema* s, u32 def) {
    const DeclSyntax* x = syntax_or_null(s, def);
    if (x == nullptr) return true;
    for (u32 t = x->spec_end; t < x->decl_end; ++t) {
        if (kw_at(s, t) == Kw::volatile_) return true;
    }
    return false;
}

// The class, as written, that a member of type `type` holds objects of, arrays taken off; 0 if it holds none ("int i;", "T a[0];") or
// is not told.
static QualType class_held(Sema* s, QualType type) {
    for (u32 steps = 0; type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Array && steps < 16; ++steps) {
        const Type a = canonical_type(s, type);
        if (a.b == 0 && !(a.flags & kTypeIncomplete)) return 0;
        type = a.a;
    }
    return type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Record ? type : 0;
}

// Whether the copy constructor (or, `assign`, copy assignment) that class (`decl`, `inst`) is given cannot be made: the class
// declares none, and a base or member declares only ones it may not call, or a member is volatile, which "const T&" does not take.
// What the errors are told from; no trait asks this. Not of a template's instance or a union.
bool class_copy_never_made(Sema* s, u32 decl, u32 inst, bool assign, u32 depth, bool moving) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (inst != 0 || depth > 8 || !class_pattern(s, decl, inst, &def, &env, &why)) return false;
    const Decl& d = p->decls.data[def];
    if ((d.flags & (kDeclUnion | kDeclTemplated | kDeclSpecialization | kDeclLambda)) || d.name == 0) return false;
    const u32 bit = assign ? 2u : 1u;
    u32 hidden = 0;
    if ((declared_copies(s, def, false, &hidden) | hidden) & bit) return false;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why)) return false;
    Entity parts[32] = {};
    bool volatiles[32] = {};
    u32 n = 0;
    for (u32 i = 0; i < count && n < 32; ++i) {
        if (bases[i].decl == 0) continue;
        parts[n] = Entity{bases[i].decl, bases[i].inst};
        volatiles[n++] = false;
    }
    const u32 base_parts = n;
    for (u32 m = d.first_child; m != 0 && n < 32; m = p->decls.data[m].next) {
        if (p->decls.data[m].kind != DeclKind::Field) continue;
        const QualType type = class_held(s, decl_type(s, m, env));
        if (type == 0) continue;
        const Type t = canonical_type(s, type);
        parts[n] = Entity{t.a, t.d};
        volatiles[n++] = (qt_quals(canonical(s, type)) & kQualVolatile) != 0;
    }
    for (u32 i = 0; i < n; ++i) {
        u32 part = 0;
        u32 part_env = 0;
        if (parts[i].inst != 0 || !class_pattern(s, parts[i].decl, parts[i].inst, &part, &part_env, &why) || part == def || p->decls.data[part].name == 0) continue;
        u32 part_hidden = 0;
        const u32 open = declared_copies(s, part, i < base_parts, &part_hidden);
        // (`moving`: a part whose copy is hidden may still be moved, by a move it declares; only a volatile one is told.)
        if (!moving && (part_hidden & ~open & bit) && !class_may_use(s, parts[i], def)) return true;
        if (volatiles[i] && !class_mentions_volatile(s, part)) return true;
        if (class_copy_never_made(s, parts[i].decl, parts[i].inst, assign, depth + 1, moving)) return true;
    }
    return false;
}

// The destructor class `def` declares, the one of them if it declares several by constraints; 0 if it declares none.
static u32 declared_destructor(Sema* s, u32 def) {
    const Parser* p = s->p;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* named = scope != 0 ? p->names.find((u64{scope} << 32) | kNameDestructor) : nullptr;
    return named != nullptr && p->decls.data[*named].scope == scope ? *named : 0;
}

// Whether the destructor class (`decl`, `inst`) is given is certainly deleted: it declares none, and a base's or a member's is
// deleted or one it may not call. As class_copy_never_made: what errors are told from, not of an instance or a union.
bool class_destructor_never_made(Sema* s, u32 decl, u32 inst, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (inst != 0 || depth > 8 || !class_pattern(s, decl, inst, &def, &env, &why)) return false;
    const Decl& d = p->decls.data[def];
    if ((d.flags & (kDeclUnion | kDeclTemplated | kDeclSpecialization | kDeclLambda)) || declared_destructor(s, def) != 0) return false;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why)) return false;
    Entity parts[32] = {};
    u32 n = 0;
    for (u32 i = 0; i < count && n < 32; ++i) {
        // (A virtual base is destroyed by the class of the whole object, which may have access where this one has none.)
        if (bases[i].decl != 0 && !bases[i].is_virtual) parts[n++] = Entity{bases[i].decl, bases[i].inst};
    }
    const u32 base_parts = n;
    for (u32 m = d.first_child; m != 0 && n < 32; m = p->decls.data[m].next) {
        if (p->decls.data[m].kind != DeclKind::Field) continue;
        const QualType type = class_held(s, decl_type(s, m, env));
        if (type == 0) continue;
        const Type t = canonical_type(s, type);
        parts[n++] = Entity{t.a, t.d};
    }
    for (u32 i = 0; i < n; ++i) {
        u32 part = 0;
        u32 part_env = 0;
        if (parts[i].inst != 0 || !class_pattern(s, parts[i].decl, parts[i].inst, &part, &part_env, &why) || part == def) continue;
        const u32 destructor = declared_destructor(s, part);
        if (destructor != 0) {
            const DeclSyntax* x = syntax_or_null(s, destructor);
            if (x != nullptr && (x->extra & kSyntaxDeleted)) return true;
            const u32 access = p->decls.data[destructor].reserved & kDeclAccessMask;
            if ((access == kDeclPrivate || (access == kDeclProtected && i >= base_parts)) && !class_may_use(s, parts[i], def)) return true;
        }
        if (class_destructor_never_made(s, parts[i].decl, parts[i].inst, depth + 1)) return true;
    }
    return false;
}

bool class_implicit_copy_deleted(Sema* s, u32 decl, u32 inst) { return implicit_copy_deleted(s, decl, inst); }

int class_constructible_from(Sema* s, QualType cls, const Expr& arg, bool let_end) {
    if (arg.type == 0 || is_unresolved(s, arg.type)) return -1;
    QualType given = arg.type;
    if (arg.category == kLvalue) given = type_reference(s, given, false);
    else if (arg.category == kXvalue) given = type_reference(s, given, true);
    QualType types[2] = {cls, given};
    Value value = {};
    Why why = Why::None;
    const QualType outer = s->end_let;
    s->end_let = let_end ? canonical(s, cls) : 0;
    const bool told = trait_value(s, Trait::IsConstructible, types, 2, &value, &why);
    s->end_let = outer;
    if (!told) return -1;
    return value.bits != 0 ? 1 : 0;
}

bool copied_from_non_const(Sema* s, QualType cls, const Expr& arg) {
    // (Or from a const object about to end, by a "template <class T> C(T&&)".)
    const u32 quals = qt_quals(canonical(s, arg.type)) & (kQualConst | kQualVolatile);
    if (arg.category == kLvalue ? quals != 0 : quals != kQualConst) return false;
    if (s->copied_class == cls || s->copied_depth > 8) {
        ++s->copied_cut;
        return false;
    }
    const QualType before = s->copied_class;
    s->copied_class = cls;
    ++s->copied_depth;
    const bool made = class_constructible_from(s, cls, arg) == 1;
    --s->copied_depth;
    s->copied_class = before;
    return made;
}

bool trait_is_a_number(Sema* s, u32 tok) {
    Trait trait = trait_of(s, tok_at(s, tok).ident);
    return trait == Trait::ArrayRank || trait == Trait::ArrayExtent;
}

// A trait given more or fewer operands than it takes ("__is_same(T)"), in a template too. One with a "..." is not
// judged: how many it has is the instance's to say.
void check_trait_operands(Sema* s) {
    const Parser* p = s->p;
    const u32 begin = checks_begin_nodes(s);
    for (u32 i = 0; i < p->trait_nodes.count; ++i) {
        const u32 node = p->trait_nodes.data[i];
        const Node& n = p->nodes.data[node];
        if (node < begin || n.op == 0xFFFF) continue;
        u32 least = 1;
        u32 most = 1;
        switch (trait_of(s, tok_at(s, n.tok).ident)) {
            case Trait::None: case Trait::IsLvalueExpr: case Trait::IsRvalueExpr: continue;  // (clang takes "__is_rvalue_expr(3, 0)")
            case Trait::IsSame: case Trait::IsBaseOf: case Trait::IsLayoutCompatible: case Trait::IsPointerInterconvertibleBaseOf:
            case Trait::IsConvertibleTo: case Trait::IsTriviallyAssignable: case Trait::IsAssignable: case Trait::IsNothrowAssignable:
            case Trait::ArrayExtent: case Trait::IsVirtualBaseOf: case Trait::ReferenceConstructsFromTemporary: case Trait::ReferenceConvertsFromTemporary:
            case Trait::ReferenceBindsToTemporary: case Trait::IsNothrowConvertibleTo:
                least = 2;
                most = 2;
                break;
            case Trait::IsTriviallyConstructible: case Trait::IsConstructible: case Trait::IsNothrowConstructible:
                most = 0xFFFF;
                break;
            default: break;
        }
        if (n.op >= least && n.op <= most) continue;
        // (Looking ahead may have read the same tokens before.)
        bool said = false;
        for (u32 j = 0; j < i && !said; ++j) said = p->nodes.data[p->trait_nodes.data[j]].tok == n.tok;
        if (!said) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::TypeTraitArguments);
    }
}

// Whether the constructor that makes a types[0] of the arguments types[1..count) has more parameters, whose default arguments may throw.
static bool defaults_throw(Sema* s, const QualType* types, u32 count) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, types[0]);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || count > 9 || !class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    bool any = class_inherits_constructors(s, def);  // (the bases' are not looked through)
    for (u32 m = p->decls.data[def].first_child; m != 0 && !any; m = p->decls.data[m].next) {
        const u32 fn = p->decls.data[m].kind == DeclKind::FunctionTemplate ? p->decls.data[m].target : m;
        const Decl& d = p->decls.data[fn];
        if (d.name != kNameConstructor || d.kind != DeclKind::Function) continue;
        u32 index = 0;
        for (u32 x = d.first_child; x != 0 && !any; x = p->decls.data[x].next) {
            if (p->decls.data[x].kind == DeclKind::Param) any = index++ + 1 >= count && p->decls.data[x].init != 0;
        }
    }
    if (!any) return false;
    Expr args[8] = {};
    for (u32 i = 1; i < count; ++i) args[i - 1] = expr_of_declared(s, types[i], false);
    const OverloadResult made = resolve_constructor(s, types[0], args, count - 1, false, false);
    return made.kind == Overload::Chosen && made.decl != 0 && default_arguments_throw(s, made.decl, made.inst, count - 1) == 1;
}

bool eval_type_trait(Sema* s, u32 node, Env env, Value* out, Why* why) {
    const Parser* p = s->p;
    const Node n = p->nodes.data[node];
    Trait trait = trait_of(s, tok_at(s, n.tok).ident);
    if (trait == Trait::None) {
        *why = Why::Trait;
        return false;
    }
    if (trait == Trait::IsLvalueExpr || trait == Trait::IsRvalueExpr) {
        // (Of an expression. An xvalue is neither.)
        const u32 operand = n.first;
        int category = operand != 0 && p->nodes.data[operand].kind != NodeKind::Type ? unevaluated_category(s, operand, env) : -1;
        if (category < 0) {
            *why = Why::Trait;
            return false;
        }
        *out = {};
        out->bits = category == (trait == Trait::IsLvalueExpr ? kLvalue : kPrvalue) ? 1 : 0;
        out->width = 32;
        out->type = type_builtin(s, Builtin::Bool);
        return true;
    }
    // The operands: types, a pack expansion opened up. "__array_extent(T, dimension)"'s second is a number.
    u64 dimension = 0;
    QualType types[16] = {};
    u32 count = 0;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        const Node c = p->nodes.data[child];
        if (trait == Trait::ArrayExtent && count == 1) {
            Value index = {};
            if (!eval_number_node(s, child, env, &index, why)) return false;
            dimension = index.bits;
            break;
        }
        if (c.kind != NodeKind::Type) {
            *why = Why::Trait;
            return false;
        }
        // ("A..." may be written inside the type's tokens, or just after them.)
        u32 type_end = c.extra > c.tok && tok_is(s, c.extra - 1, Tok::Ellipsis) ? c.extra - 1 : c.extra;
        bool expands = type_end != c.extra || tok_is(s, c.extra, Tok::Ellipsis);
        u32 packs[8] = {};
        u32 found = 0;
        u32 elements = 1;
        if (expands && !find_packs(s, c.tok, type_end, env, packs, 8, &found, &elements)) {
            *why = Why::Dependent;
            return false;
        }
        for (u32 i = 0; i < elements; ++i) {
            if (expands) pack_begin(s, packs, found, env, i);
            QualType type = read_type_id(s, c.tok, type_end, env);
            if (expands) pack_end(s, found);
            if (type == 0) {
                *why = Why::Syntax;
                return false;
            }
            if (is_unresolved(s, type)) {
                *why = unresolved_why(s, type);
                return false;
            }
            if (count >= 16) {
                *why = Why::Trait;
                return false;
            }
            types[count++] = type;
        }
    }
    if (count == 0) {
        *why = Why::Trait;
        return false;
    }
    if (trait == Trait::ArrayRank || trait == Trait::ArrayExtent) {
        u64 rank = 0;
        u64 extent = 0;
        for (Type c = canonical_type(s, types[0]); c.kind == TypeKind::Array; c = canonical_type(s, c.a)) {
            if (rank == dimension && !(c.flags & kTypeIncomplete)) extent = c.b;
            ++rank;
        }
        *out = {};
        out->bits = trait == Trait::ArrayRank ? rank : extent;
        out->width = 64;
        out->is_unsigned = true;
        return true;
    }
    const bool told = trait_value(s, trait, types, count, out, why);
    // (The default arguments of the constructor it takes are evaluated too.)
    if (told && trait == Trait::IsNothrowConstructible && out->bits != 0 && defaults_throw(s, types, count)) out->bits = 0;
    if (told && trait == Trait::IsNothrowConvertibleTo && out->bits != 0) {
        const QualType made[2] = {types[1], types[0]};
        if (defaults_throw(s, made, 2)) out->bits = 0;
    }
    return told;
}

// Whether class `type` has a private or protected special member of the kind `what` (part_refuses_special's) that is not deleted,
// which a friend of it may use.
bool has_hidden_special(Sema* s, QualType type, u32 what, bool private_only) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record) return false;
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return true;
    const u32 name = what == 4 ? kNameDestructor : what == 2 || what == 3 ? kNameOperatorTok + static_cast<u32>(Tok::Equal) : kNameConstructor;
    for (u32 m = p->decls.data[def].first_child; m != 0; m = p->decls.data[m].next) {
        const Decl& member = p->decls.data[m];
        const u8 access = member.reserved & kDeclAccessMask;
        if (member.name != name || (access != kDeclPrivate && (private_only || access != kDeclProtected))) continue;
        const DeclSyntax* x = syntax_or_null(s, m);
        if (x == nullptr || !(x->extra & kSyntaxDeleted)) return true;
    }
    return false;
}

// Whether a part (a base, or a member that is not static) of type `type` keeps a class from having the special member `what`
// of its own: 0 the copy constructor, 1 the move constructor, 2 and 3 the copy and move assignments, 4 the destructor. (`source_quals`: of what
// is copied or moved from, kQualConst for "S(const S&)".)
bool part_refuses_special(Sema* s, QualType type, u32 what, u32 source_quals) {
    if (type == 0 || is_unresolved(s, type)) return false;
    Type c = canonical_type(s, type);
    const bool assigns = what == 2 || what == 3;
    if (c.kind == TypeKind::LValueRef) return assigns;
    if (c.kind == TypeKind::RValueRef) return assigns || what == 0;
    bool constant = (canonical(s, type) & kQualConst) != 0;
    while (c.kind == TypeKind::Array) {
        constant = constant || (canonical(s, c.a) & kQualConst);
        type = c.a;
        c = canonical_type(s, c.a);
    }
    if (c.kind != TypeKind::Record) return assigns && constant;
    const QualType element = canonical(s, type);
    // (Asked of every member of each constructor written "= default": a class whose destructor is not deleted, its own or for
    // what it holds, is not asked the long way.)
    if (what == 4) {
        u32 facts = 0;
        Why unused = Why::None;
        if (!class_facts(s, c.a, c.d, &facts, &unused, 0) || !(facts & kClassDeletedDtor)) return false;
    }
    QualType types[2] = {element, 0};
    Trait trait = Trait::IsDestructible;
    if (assigns) {
        trait = Trait::IsAssignable;
        types[0] = type_reference(s, element, false);
        types[1] = type_reference(s, element | source_quals, what == 3);
    } else if (what != 4) {
        trait = Trait::IsConstructible;
        types[0] = element & ~kQualMask;
        types[1] = type_reference(s, element | source_quals, what == 1);
    }
    Value v = {};
    Why why = Why::None;
    // (What is private is not told apart from what a friend may use: only what is deleted or missing.)
    ++s->access_inside;
    const bool known = trait_value(s, trait, types, trait == Trait::IsDestructible ? 1u : 2u, &v, &why);
    --s->access_inside;
    if (!known || v.bits != 0) return false;
    // Where the part's class has a private or protected one that is not deleted, its friend or derived class may use that; and
    // an abstract class is a base all the same: nothing is said of either.
    if (has_hidden_special(s, element, what)) return false;
    QualType one[1] = {element & ~kQualMask};
    Value abstract = {};
    return what == 4 || (trait_value(s, Trait::IsAbstract, one, 1, &abstract, &why) && abstract.bits == 0);
}

// Whether a lambda's closure has the special member `kind`, a trivial one with `trivial` (not asked of the destructor).
bool closure_has_special(Sema* s, QualType closure, u32 kind, bool trivial) {
    const QualType self = canonical(s, closure) & ~kQualMask;
    const bool assign = kind == kSpecialCopyAssign || kind == kSpecialMoveAssign;
    const bool moves = kind == kSpecialMove || kind == kSpecialMoveAssign;
    QualType types[2] = {assign ? type_reference(s, self, false) : self, 0};
    u32 count = 1;
    if (assign || kind == kSpecialCopy || kind == kSpecialMove) types[count++] = type_reference(s, moves ? self : self | kQualConst, moves);
    Trait trait = assign    ? (trivial ? Trait::IsTriviallyAssignable : Trait::IsAssignable)
                  : trivial ? Trait::IsTriviallyConstructible
                            : Trait::IsConstructible;
    if (kind == kSpecialDestructor) trait = Trait::IsDestructible;
    Value v = {};
    Why why = Why::None;
    return trait_value(s, trait, types, count, &v, &why) && v.bits != 0;
}

// Whether a member of a union of class type `type` is moved (assigned, with `assign`) by something that is not trivial, which leaves the
// union none of its own.
static bool variant_not_trivially_moved(Sema* s, QualType type, bool assign) {
    if (type == 0 || is_unresolved(s, type)) return false;
    QualType element = canonical(s, type);
    while (canonical_type(s, element).kind == TypeKind::Array) element = canonical(s, canonical_type(s, element).a);
    if (canonical_type(s, element).kind != TypeKind::Record) return false;
    const QualType types[2] = {assign ? type_reference(s, element, false) : element & ~kQualMask, type_reference(s, element, true)};
    Value v = {};
    Why why = Why::None;
    ++s->access_inside;
    const bool known = trait_value(s, assign ? Trait::IsTriviallyAssignable : Trait::IsTriviallyConstructible, types, 2, &v, &why);
    --s->access_inside;
    return known && v.bits == 0;
}

// The access of what copies or moves (assigns, with `assign`) an object of class type `element` from one of type `source`, an rvalue with
// `rvalue`: kDeclPrivate, kDeclProtected or another, which is also the answer where none of those that are declared is chosen.
static u32 chosen_special_access(Sema* s, QualType element, QualType source, bool rvalue, bool assign) {
    Expr given[2] = {};
    given[0].type = element;
    given[0].category = kLvalue;
    given[1].type = source;
    given[1].category = rvalue ? kXvalue : kLvalue;
    if (assign) {
        // (The assignment it is given is better than a template it declares.)
        AssignmentTold told = AssignmentTold::Nothing;
        const OverloadResult with = assignment_with_implicit(s, given, false, &told);
        if (told == AssignmentTold::All && with.kind == Overload::Chosen && with.implicit != kImplicitNone) return 0;
    }
    const OverloadResult r = assign ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), given, 2, false)
                                    : resolve_constructor(s, element & ~kQualMask, given + 1, 1, false, false);
    if (r.kind != Overload::Chosen || r.implicit != kImplicitNone || r.decl == 0) return 0;
    // (Of a template, what it is declared with.)
    const Decl& d = s->p->decls.data[r.decl];
    const u32 of = d.parent != 0 && s->p->decls.data[d.parent].kind == DeclKind::FunctionTemplate ? d.parent : r.decl;
    return s->p->decls.data[of].reserved & kDeclAccessMask;
}

// Whether a class made of a base of class type `base` may use what copies or moves (assigns, with `assign`) that from `source`, a reference:
// all but a private one. Of several, "B(B&&)" protected beside a private "B(const B&)", the one that is chosen counts.
static bool base_lets_derived(Sema* s, QualType base, QualType source, bool assign) {
    if (!has_hidden_special(s, base, assign ? 2 : 0, true)) return true;
    const Type from = canonical_type(s, source);
    const bool reference = from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef;
    const u32 access = chosen_special_access(s, base, reference ? from.a : source, from.kind != TypeKind::LValueRef, assign);
    return access == kDeclProtected;
}

// Whether what moves (assigns, with `assign`) a base or, without `as_base`, a member of class type `type` is private or protected and not to
// be used by the class defined at `user`, which holds it.
static bool part_move_hidden(Sema* s, QualType type, bool assign, bool as_base, u32 user) {
    if (type == 0 || is_unresolved(s, type)) return false;
    QualType element = canonical(s, type);
    while (canonical_type(s, element).kind == TypeKind::Array) element = canonical(s, canonical_type(s, element).a);
    const Type c = canonical_type(s, element);
    if (c.kind != TypeKind::Record || !has_hidden_special(s, element, assign ? 3 : 1)) return false;
    const u32 access = chosen_special_access(s, element, element, true, assign);
    return (access == kDeclPrivate || (access == kDeclProtected && !as_base)) && !class_may_use(s, Entity{c.a, c.d}, user);
}

static bool move_deleted_by_parts_walk(Sema* s, Entity cls, bool assign) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    // (Not one it writes itself, nor where it has none because of what else it declares.)
    OwnSpecials own = {};
    if (!own_specials(s, cls, &own)) return false;
    const bool others = own.copy[0] != Special::NotDeclared || own.copy[1] != Special::NotDeclared || own.move[!assign] != Special::NotDeclared || own.destructor || own.odd[0] || own.odd[1];
    if (own.move[assign] != Special::Defaulted && (own.move[assign] != Special::NotDeclared || others)) return false;
    const u32 what = assign ? 3 : 1;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    for (u32 i = 0; class_bases(s, def, env, &bases, &count, &why) && i < count; ++i) {  // (read again: asking may move the list)
        if (bases[i].decl == 0) {
            // (A lambda that captures is not assigned.)
            if (assign && !lambda_captures_nothing(s, canonical_type(s, bases[i].inst).a)) return true;
            continue;
        }
        const QualType base = type_of_base(s, bases[i]);
        if (part_refuses_special(s, base, what, 0) || (!assign && part_refuses_special(s, base, 4, 0)) || part_move_hidden(s, base, assign, true, def)) return true;
    }
    MovedFields fields = {};
    if (!moved_fields(p, def, (p->decls.data[def].flags & kDeclUnion) != 0, &fields, 0)) return false;
    for (u32 i = 0; i < fields.count; ++i) {
        const QualType type = decl_type(s, fields.field[i], env);
        Type element = assign && type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        while (element.kind == TypeKind::Array) element = canonical_type(s, element.a);
        if (element.kind == TypeKind::Closure && !lambda_captures_nothing(s, element.a)) return true;
        if (part_refuses_special(s, type, what, 0) || (!assign && part_refuses_special(s, type, 4, 0)) || part_move_hidden(s, type, assign, false, def)) return true;
        if (fields.variant[i] && variant_not_trivially_moved(s, type, assign)) return true;
    }
    return false;
}

// Whether the move constructor (the move assignment, with `assign`) that class `self` is given, or declares "= default", is deleted for what
// its bases and members are. It is no candidate then ([over.match.funcs]/8): an rvalue is copied, if anything takes it.
bool move_deleted_by_parts(Sema* s, QualType self, bool assign) {
    const Type c = self != 0 && !is_unresolved(s, self) ? canonical_type(s, self) : Type{};
    if (c.kind != TypeKind::Record) return false;
    const u64 key = moved_key(Entity{c.a, c.d}, assign ? 14u : 13u);
    if (const u32* known = s->moved_members.find(key)) return *known == 2;
    s->moved_members.put(key, 1);  // (met again while it is being worked out: not deleted for that)
    const bool result = move_deleted_by_parts_walk(s, Entity{c.a, c.d}, assign);
    s->moved_members.put(key, result ? 2u : 1u);
    return result;
}

// Whether `fn` of the instance `inst` is a move constructor or move assignment written "= default" that is deleted all the same.
bool defaulted_move_deleted(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    const bool assign = d.name == kNameOperatorTok + static_cast<u32>(Tok::Equal);
    if ((d.name != kNameConstructor && !assign) || d.scope == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class) return false;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr || (sx->extra & (kSyntaxDefaulted | kSyntaxDeleted)) != kSyntaxDefaulted) return false;
    const QualType type = decl_type(s, fn, inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c != 1) return false;
    const Type taken = canonical_type(s, s->type_lists.data[ft.b]);
    if (taken.kind != TypeKind::RValueRef) return false;
    return move_deleted_by_parts(s, canonical(s, taken.a) & ~kQualMask, assign);
}

int implicit_assignment_deleted(Sema* s, QualType self) {
    const Type c = canonical_type(s, self);
    u32 facts = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_facts(s, c.a, c.d, &facts, &why, 0) || (facts & kClassUnknown)) return -1;
    if (facts & kClassMoveNoCopyAssign) return 3;
    if (facts & kClassReferenceOrConst) return 2;
    return (facts & kClassDeletedCopyAssign) != 0 || members_refuse_copy_assign(s, Entity{c.a, c.d}) ? 1 : 0;
}

int assignable_types(Sema* s, QualType target, QualType source) {
    QualType types[2] = {target, source};
    Value v = {};
    Why why = Why::None;
    if (!trait_value(s, Trait::IsAssignable, types, 2, &v, &why)) return -1;
    return v.bits != 0 ? 1 : 0;
}

// Whether making a `types[0]` from arguments of types[1..count) ("T(a, b)") may throw: 0 if the
// constructor it takes, and the copies into its parameters, certainly throw nothing, 1 if not, -1
// if not told. (Not the ending of what is made.)
int constructing_throws(Sema* s, const QualType* types, u32 count) {
    Value v = {};
    Why why = Why::None;
    // (A noexcept operand is written where its constructor may be reachable, a class's own or a friend's: "noexcept(It{t})"
    // of a private constructor that zip_view befriends. Not told, then, of one that is not public.)
    ++s->access_inside;
    bool known = trait_value(s, Trait::IsNothrowConstructible, types, count, &v, &why);
    --s->access_inside;
    if (!known) return -1;
    return v.bits != 0 && !defaults_throw(s, types, count) ? 0 : 1;
}

int closure_copy_throws(Sema* s, QualType closure, bool move) {
    const u32 facts = closure_facts(s, closure, 0);
    if (facts & (kClassUnknown | (move ? 0u : kClassDeletedCopy))) return -1;
    if (!move || !(facts & (kClassNonTrivialMove | kClassNonTrivialDtor))) return !move && (facts & kClassThrowingCopy) ? 1 : 0;
    // (Each object it holds is moved: one that is const, or has no move of its own, is copied.)
    QualType held[16] = {};
    u32 count = 0;
    if (!body_closure_copies(s, closure, held, 16, &count)) return -1;
    int throws = 0;
    for (u32 i = 0; i < count; ++i) {
        u32 quals = 0;
        const Type c = element_type(s, held[i], &quals);
        if (c.kind != TypeKind::Record && c.kind != TypeKind::Closure) continue;
        const QualType whole = (c.kind == TypeKind::Record ? type_record(s, c.a, c.d) : type_closure(s, c.a, c.d, c.b)) | (quals & kQualMask);
        const QualType types[2] = {whole, type_reference(s, whole, true)};
        const int one = constructing_throws(s, types, 2);
        if (one > 0) return 1;
        if (one < 0) throws = -1;
    }
    return throws;
}

int assigning_throws(Sema* s, const Expr& to, const Expr& from) {
    if (to.type == 0 || from.type == 0 || is_unresolved(s, to.type) || is_unresolved(s, from.type) || to.is_list || from.is_list) return -1;
    const Type into = canonical_type(s, to.type);
    const Type given = canonical_type(s, from.type);
    if (into.kind != TypeKind::Record) return -1;
    if (into.a != given.a || into.d != given.d || given.kind != TypeKind::Record) {
        // (From one of a class derived from it, or, with "using Base::operator=;", of its base.)
        if (given.kind != TypeKind::Record || (!derived_from(s, into, given) && !derived_from(s, given, into))) return -1;
    }
    const QualType types[2] = {type_reference(s, canonical(s, to.type), to.category != kLvalue), type_reference(s, canonical(s, from.type), from.category != kLvalue)};
    Value quiet = {};
    Why why = Why::None;
    ++s->access_inside;
    const bool told = trait_value(s, Trait::IsNothrowAssignable, types, 2, &quiet, &why);
    --s->access_inside;
    if (!told) return -1;
    if (quiet.bits != 0) return 0;
    // (Or it cannot be assigned at all, as far as is told from outside its class.)
    Value possible = {};
    return trait_value(s, Trait::IsAssignable, types, 2, &possible, &why) && possible.bits != 0 ? 1 : -1;
}

int copying_by_another_throws(Sema* s, QualType to, QualType from) {
    Answer quiet = Answer::Unknown;
    if (!converts_by_another(s, to, from, &quiet)) return 2;
    return quiet == Answer::Unknown ? -1 : quiet == Answer::Yes ? 0 : 1;
}

int making_throws(Sema* s, const Expr& from, QualType to) {
    if (from.type == 0 || is_unresolved(s, from.type) || is_unresolved(s, to) || from.is_list) return -1;
    // (A literal 0 is a null pointer too, which its type does not say.)
    Type made = canonical_type(s, to);
    if (made.kind == TypeKind::LValueRef || made.kind == TypeKind::RValueRef) made = canonical_type(s, made.a);
    if (const int copied = copied_without_throwing(s, from, to); copied != kNotAsked) return copied < 0 ? -1 : 1 - copied;
    if (const Type tc = canonical_type(s, to); tc.kind == TypeKind::Record && from.category != kPrvalue) {
        const int other = copying_by_another_throws(s, canonical(s, to), type_reference(s, canonical(s, from.type), from.category != kLvalue));
        if (other != 2) return other;
    }
    if (from.is_null && made.kind == TypeKind::Record) {
        const OverloadResult by = resolve_constructor(s, type_record(s, made.a, made.d), &from, 1, true, false);
        if (by.kind == Overload::Chosen && by.decl != 0) return function_never_throws(s, by.decl, by.inst) ? 0 : 1;
    }
    const QualType types[2] = {to, type_reference(s, canonical(s, from.type), from.category != kLvalue)};
    // (This is copy-initialization: no explicit constructor is among them, though is_constructible's "T t(a)" may find one the better match.)
    // (A reference to a class binds a temporary made the same way, where the value is not of the class or of one derived from it.)
    const Type bound = canonical_type(s, to);
    const QualType target = bound.kind == TypeKind::LValueRef || bound.kind == TypeKind::RValueRef ? bound.a : to;
    const Type source = canonical_type(s, from.type);
    bool base = false;
    Why derived_why = Why::None;
    if (made.kind == TypeKind::Record && !(source.kind == TypeKind::Record &&
                                          ((source.a == made.a && source.d == made.d) || (is_base_of(s, Entity{made.a, made.d}, Entity{source.a, source.d}, &base, &derived_why, 0) && base)))) {
        const OverloadResult r = resolve_constructor(s, canonical(s, target) & ~kQualMask, &from, 1, true, false);
        if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.converter == 0 && r.decl != 0 && constructor_is_explicit(s, r.decl, r.inst) == 0) {
            const int throws = function_throws(s, r.decl, r.inst, 0);
            if (throws >= 0) return throws == 1 || defaults_throw(s, types, 2) ? 1 : 0;
        }
    }
    Value quiet = {};
    Why why = Why::None;
    if (!trait_value(s, Trait::IsNothrowConstructible, types, 2, &quiet, &why)) return -1;
    if (quiet.bits != 0) return defaults_throw(s, types, 2) ? 1 : 0;
    // (Or it cannot be made at all, as far as is told here.)
    Value possible = {};
    return trait_value(s, Trait::IsConstructible, types, 2, &possible, &why) && possible.bits != 0 ? 1 : -1;
}

// Whether a member or a base of `type` is value-initialized, as those are that an aggregate in parentheses is given no value for,
// [dcl.init.general]/16.6.2.2: not a reference, and a class only by a default constructor that `user` may call.
// (`as_base`: as a base of `user`, which may use what is protected too, however far up the base is.)
static Answer made_from_nothing(Sema* s, QualType type, u32 user, bool as_base) {
    if (type == 0 || is_unresolved(s, type)) return Answer::Unknown;
    u32 quals = 0;
    const Type c = element_type(s, type, &quals);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) return Answer::No;
    if (c.kind == TypeKind::Closure) return answer(lambda_captures_nothing(s, c.a));
    if (c.kind != TypeKind::Record) return is_scalar_type(c) ? Answer::Yes : Answer::Unknown;
    Why why = Why::None;
    u32 facts = 0;
    const bool open_end = as_base && class_facts(s, c.a, c.d, &facts, &why, 0) && !(facts & kClassPrivateDtor);
    if (open_end ? class_end_refused(s, type, false) : class_end_barred(s, type, user)) return Answer::No;
    return class_value_init(s, type_record(s, c.a, c.d), c, Trait::IsConstructible, &why, default_hidden(s, Entity{c.a, c.d}, user, as_base));
}

// Whether the bases and members of the aggregate `type` past the first `count` are value-initialized, but for the base `left_out`. (Of a union none is.)
static Answer aggregate_rest_made(Sema* s, QualType type, u32 count, QualType left_out) {
    const Type c = canonical_type(s, type);
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    const Parser* p = s->p;
    if (p->decls.data[def].flags & kDeclUnion) return Answer::Yes;
    Answer all = Answer::Yes;
    u32 at = 0;
    for (u32 i = 0; i < base_count; ++i, ++at) {
        const QualType base = type_of_base(s, bases[i]);
        if (at < count || base == left_out) continue;
        const Answer one = made_from_nothing(s, base, def);
        if (one == Answer::No) return one;
        if (one == Answer::Unknown) all = one;
    }
    for (u32 m = p->decls.data[def].first_child; m != 0; m = p->decls.data[m].next) {
        const Decl& member = p->decls.data[m];
        const bool unnamed = member.kind == DeclKind::Class && (member.reserved & kClassAnonymousMember) != 0;
        if ((member.kind != DeclKind::Field || member.name == 0) && !unnamed) continue;
        ++at;
        if (at <= count || member.init != 0) continue;
        const Answer one = made_from_nothing(s, unnamed ? type_record(s, tag_key(s, m), env) : decl_type(s, m, env), def);
        if (one == Answer::No) return one;
        if (one == Answer::Unknown) all = one;
    }
    return all;
}

// The members of a class laid out as `layout` that an initializer is given to, but for its first `skipped`: not a bit-field without a name, which is
// no member. The declaration of the next one (0 where there is none), `*at` its place among the fields and then the one after it.
static u32 next_element(Sema* s, const RecordLayout* layout, u32* at) {
    while (*at < layout->field_count) {
        const u32 field = s->field_decls.data[layout->first_field + (*at)++];
        const Decl& d = s->p->decls.data[field];
        if (d.kind != DeclKind::Field || d.name != 0) return field;
    }
    return 0;
}

// Whether an aggregate is made from values of the types `given` in parentheses (C++20, [dcl.init.general]/17.6.2.2):
// each base and then each member copy-initialized from one. Unknown for any other class, and for a value of the class itself.
static Answer aggregate_from(Sema* s, QualType type, const QualType* given, u32 count) {
    const Type c = canonical_type(s, type);
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr || layout->vbase_count != 0) return Answer::Unknown;
    const QualType self = canonical(s, type) & ~kQualMask;
    const Type first = canonical_type(s, given[0]);
    const QualType value = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical(s, first.a) : canonical(s, given[0]);
    if (count == 1 && (value & ~kQualMask) == self) return Answer::Unknown;
    Value aggregate = {};
    if (!trait_value(s, Trait::IsAggregate, &self, 1, &aggregate, &why) || aggregate.bits == 0) return Answer::Unknown;
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return Answer::Unknown;
    // (Of a union, its first member alone.)
    if ((layout->flags & kLayoutUnion) && count != 1) return Answer::No;
    Answer all = Answer::Yes;
    u32 at = 0;
    for (u32 i = 0; i < count; ++i) {
        QualType part = 0;
        if (i < base_count) {
            part = type_of_base(s, bases[i]);
        } else {
            const u32 field = next_element(s, layout, &at);
            // (More values than members, or one for an anonymous union or struct, which nothing given in parentheses becomes.)
            if (field == 0 || s->p->decls.data[field].kind != DeclKind::Field) return Answer::No;
            part = decl_type(s, field, layout->inst);
        }
        const Answer each = part != 0 && !is_unresolved(s, part) ? converts(s, given[i], part, &why) : Answer::Unknown;
        if (each == Answer::No) return Answer::No;
        if (each == Answer::Unknown) all = Answer::Unknown;
    }
    return aggregate_rest_made(s, self, count) == Answer::No ? Answer::No : all;
}

// Whether the aggregate `type` made from values of the types `given` in parentheses calls nothing, or nothing that may throw (`trait`): each base and
// member is made so from its value, or from nothing past the last one. Unknown for any other class, for a value of the class itself, and where a member past the
// values has an initializer that is no number.
static Answer aggregate_plainly_from(Sema* s, Trait trait, QualType type, const QualType* given, u32 count) {
    const Type c = canonical_type(s, type);
    const QualType self = canonical(s, type) & ~kQualMask;
    const Type first = canonical_type(s, given[0]);
    const QualType value = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical(s, first.a) : canonical(s, given[0]);
    if (count == 1 && (value & ~kQualMask) == self) return Answer::Unknown;
    Why why = Why::None;
    Value told = {};
    if (!trait_value(s, Trait::IsAggregate, &self, 1, &told, &why) || told.bits == 0) return Answer::Unknown;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    const bool of_union = layout != nullptr && (layout->flags & kLayoutUnion) != 0;
    if (layout == nullptr || (of_union && count != 1) || layout->vbase_count != 0 || !class_pattern(s, c.a, c.d, &def, &env, &why) ||
        !class_bases(s, def, env, &bases, &base_count, &why)) {
        return Answer::Unknown;
    }
    if (trait == Trait::IsTriviallyConstructible && class_trait(s, Trait::IsTriviallyDestructible, self, &why) != Answer::Yes) return Answer::No;
    Answer all = Answer::Yes;
    u32 at = 0;
    for (u32 i = 0; i < count || (!of_union && i < base_count + layout->field_count); ++i) {
        QualType operands[2] = {0, i < count ? given[i] : 0};
        u32 init = 0;
        if (i < base_count) {
            operands[0] = type_of_base(s, bases[i]);
        } else {
            const u32 field = next_element(s, layout, &at);
            const bool unnamed = field != 0 && s->p->decls.data[field].kind != DeclKind::Field;
            if (i < count && (field == 0 || unnamed)) return Answer::No;
            if (field == 0) break;
            operands[0] = unnamed ? type_record(s, tag_key(s, field), env) : decl_type(s, field, layout->inst);
            init = i >= count ? s->p->decls.data[field].init : 0;
        }
        const bool known = operands[0] != 0 && !is_unresolved(s, operands[0]);
        // (A flexible array has no elements to make.)
        if (known && i >= count && canonical_type(s, operands[0]).kind == TypeKind::Array && (canonical_type(s, operands[0]).flags & kTypeIncomplete)) continue;
        if (init != 0) {
            const NodeKind kind = s->p->nodes.data[init].kind;
            if (known && is_scalar_type(canonical_type(s, operands[0])) && (kind == NodeKind::Number || kind == NodeKind::Bool || kind == NodeKind::Nullptr || kind == NodeKind::Char)) continue;
            all = Answer::Unknown;
            continue;
        }
        // (What a base has protected the class may use.)
        s->access_inside += i < base_count ? 1 : 0;
        // (An object of a class from a value is copy-initialized: not by an explicit constructor.)
        const bool copied = known && i < count && trait == Trait::IsNothrowConstructible && canonical_type(s, operands[0]).kind == TypeKind::Record;
        const int quiet = copied ? taken_without_throwing(s, operands[0], given[i]) : -1;
        const bool asked = quiet >= 0 || (known && !copied && trait_value(s, trait, operands, i < count ? 2 : 1, &told, &why));
        if (quiet >= 0) told.bits = static_cast<u64>(quiet);
        s->access_inside -= i < base_count ? 1 : 0;
        if (!asked) {
            all = Answer::Unknown;
        } else if (told.bits == 0 || (i < count && converts(s, given[i], operands[0], &why) == Answer::No)) {
            return Answer::No;
        }
    }
    return all;
}

// Whether an object of `type`, or an array of them, certainly cannot be ended: its class's destructor is deleted or, asked from
// `outside` the class, not public.
static bool class_end_refused(Sema* s, QualType type, bool outside) {
    u32 quals = 0;
    const Type c = element_type(s, type, &quals);
    u32 facts = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_facts(s, c.a, c.d, &facts, &why, 0)) return false;
    // (An abstract class's own destructor is not deleted by a virtual base's, which it never ends, [class.dtor]/7: not told then.)
    if ((facts & kClassDeletedDtor) && (facts & kClassVirtualBases) && class_is_abstract(s, canonical(s, type) & ~kQualMask)) return false;
    return (facts & kClassDeletedDtor) != 0 || (outside && (facts & (kClassPrivateDtor | kClassProtectedDtor)) != 0);
}

// Whether an implicit conversion of a `from` to class `to` calls another constructor than "T x(a)" does, as it does not look at the explicit
// ones; and in *no_throw whether that one throws nothing.
static bool converts_by_another(Sema* s, QualType to, QualType from, Answer* no_throw) {
    const Expr given = expr_of_declared(s, from, false);
    if (given.type == 0) return false;
    const OverloadResult direct = constructors_for(s, to & ~kQualMask, &given, 1, false, false, true);
    if (direct.kind != Overload::Chosen ? !direct.surely_ambiguous : direct.implicit != kImplicitNone) return false;
    const OverloadResult copied = constructors_for(s, to & ~kQualMask, &given, 1, true, false, true);
    if (copied.kind != Overload::Chosen ||
        (copied.implicit == kImplicitNone && direct.kind == Overload::Chosen && copied.decl == direct.decl && copied.inst == direct.inst))
        return false;
    if (copied.implicit != kImplicitNone) {
        // (The copy or the move of a base of what is given.)
        if (copied.implicit != kImplicitCopy && copied.implicit != kImplicitMove) return false;
        const QualType object = type_reference(s, copied.implicit == kImplicitMove ? to & ~kQualMask : (to & ~kQualMask) | kQualConst, copied.implicit == kImplicitMove);
        const QualType made[2] = {to, object};
        Value one = {};
        Why why = Why::None;
        if (copied.worst == 3 || !trait_value(s, Trait::IsNothrowConstructible, made, 2, &one, &why)) return false;
        *no_throw = one.bits != 0 ? Answer::Yes : Answer::No;
        return true;
    }
    int quiet = made_without_throwing(s, to, copied.decl, copied.inst);
    if (quiet == 1) quiet = all_taken_without_throwing(s, copied.decl, copied.inst, &from, 1);
    if (quiet < 0) return false;
    *no_throw = quiet == 1 ? Answer::Yes : Answer::No;
    return true;
}

// Whether what makes or assigns (`name`) an object of class `type` from `from`, one of its class or 0 for nothing, is declared
// "= default" with "noexcept(false)": it may throw then, whatever the members' do.
static bool defaulted_may_throw(Sema* s, QualType type, QualType from, u32 name) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record) return false;
    bool rvalue = true;
    if (from != 0) {
        const Type fc = canonical_type(s, from);
        const bool refers = fc.kind == TypeKind::LValueRef || fc.kind == TypeKind::RValueRef;
        const QualType object = refers ? canonical(s, fc.a) : canonical(s, from);
        const Type oc = type_of(s, object);
        if (oc.kind != TypeKind::Record || oc.a != c.a || oc.d != c.d) return false;
        rvalue = fc.kind != TypeKind::LValueRef && !(qt_quals(object) & kQualConst);
    }
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* named = scope != 0 ? p->names.find((u64{scope} << 32) | name) : nullptr;
    u32 copy = 0;
    u32 move = 0;
    u32 nothing = 0;
    for (u32 x = named != nullptr ? *named : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function) continue;
        const DeclSyntax* sx = syntax_or_null(s, x);
        if (sx == nullptr || !(sx->extra & kSyntaxDefaulted)) continue;
        const QualType fn = decl_type(s, x, env);
        if (fn == 0 || is_unresolved(s, fn)) return false;
        const Type ft = canonical_type(s, fn);
        if (ft.c == 0) nothing = x;
        if (ft.c != 1) continue;
        (canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef ? move : copy) = x;
    }
    const u32 chosen = from == 0 ? nothing : rvalue && move != 0 ? move : copy;
    return chosen != 0 && declared_may_throw(s, chosen);
}

// Whether an rvalue of class `self`, `cls`, is copied (assigned as a copy is, with `assign`): it declares no template that could take it, and has no
// move, as it declares a copy, an assignment or a destructor alone, or one that is deleted for what the class holds.
static bool copied_when_moved(Sema* s, QualType self, Entity cls, bool assign) {
    OwnSpecials own = {};
    if (!own_specials(s, cls, &own) || own.odd[assign] || own.by_template[assign] || own.copy[assign] == Special::Deleted) return false;
    if (own.move[assign] == Special::Defaulted) return own.copy[assign] != Special::NotDeclared && move_deleted_by_parts(s, self, assign);
    if (own.move[0] != Special::NotDeclared || own.move[1] != Special::NotDeclared) return false;
    if (own.copy[0] != Special::NotDeclared || own.copy[1] != Special::NotDeclared || own.destructor || own.odd[!assign]) return true;
    return move_deleted_by_parts(s, self, assign);
}

// Whether a `types[0]` is certainly made from a `types[1]`.
// `type` as a trait gives it: an object of a class is an rvalue, which a conversion function declared "&" does not take.
static QualType as_given(Sema* s, QualType type) { return canonical_type(s, type).kind == TypeKind::Record ? type_reference(s, type, true) : type; }

static bool constructible_as(Sema* s, const QualType* types) {
    Value one = {};
    Why why = Why::None;
    return trait_value(s, Trait::IsConstructible, types, 2, &one, &why) && one.bits != 0;
}

// Whether the copy assignment class `cls` is given, from a const object, is certainly deleted for what a base or member does not do.
static bool members_refuse_copy_assign(Sema* s, Entity cls) {
    return !copy_assigned_from_non_const(s, cls, 0) && moved_by_members(s, Trait::IsAssignable, cls, true, true) == Answer::No;
}

// Whether class `cls` declares a constructor template that is deleted, "template <class T> C(T&&) = delete;".
static bool deletes_constructor_template(Sema* s, Entity cls) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    for (u32 m = p->decls.data[def].first_child; m != 0; m = p->decls.data[m].next) {
        const Decl& d = p->decls.data[m];
        if (d.name != kNameConstructor || d.kind != DeclKind::FunctionTemplate || d.target == 0) continue;
        const DeclSyntax* x = syntax_or_null(s, d.target);
        if (x != nullptr && (x->extra & kSyntaxDeleted)) return true;
    }
    return false;
}

// Whether a class is made of an object of itself, or assigned one, by a constructor or an operator= of its own that is private or protected,
// "protected: Base(const Base&) = default;" too: nobody outside does.
static bool by_hidden_special(Sema* s, Trait trait, const QualType* types) {
    const bool assigns = trait == Trait::IsAssignable || trait == Trait::IsNothrowAssignable || trait == Trait::IsTriviallyAssignable;
    if (!assigns && trait != Trait::IsConstructible && trait != Trait::IsNothrowConstructible && trait != Trait::IsTriviallyConstructible) return false;
    const Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
    if (operands[0].type == 0 || operands[1].type == 0 || is_unresolved(s, operands[0].type) || is_unresolved(s, operands[1].type)) return false;
    const QualType self = canonical(s, operands[0].type) & ~kQualMask;
    if ((canonical(s, operands[1].type) & ~kQualMask) != self || type_of(s, self).kind != TypeKind::Record) return false;
    // (A reference is bound to the object.)
    if (!assigns && canonical_type(s, types[0]).kind != TypeKind::Record) return false;
    const Entity cls = {type_of(s, self).a, type_of(s, self).d};
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    // (A class that writes "volatile" may take only what is an lvalue, by "C(const volatile C&)".)
    const bool volatiles = !assigns && class_pattern(s, cls.decl, cls.inst, &def, &env, &why) && class_mentions_volatile(s, def);
    if (!volatiles && !has_hidden_special(s, self, assigns ? 2 : 0) && (assigns || !deletes_constructor_template(s, cls))) return false;
    if (assigns) {
        // (An assignment it is given is preferred to a template that takes the object alike, private or not.)
        AssignmentTold told = AssignmentTold::Nothing;
        const OverloadResult weighed = assignment_with_implicit(s, operands, true, &told);
        if (told == AssignmentTold::All && weighed.kind == Overload::Chosen && weighed.implicit != kImplicitNone) return false;
    }
    const OverloadResult r = assigns ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false)
                                     : constructors_for(s, self, &operands[1], 1, false, false, true);
    if (volatiles && r.kind == Overload::None) return true;
    return r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0 && chosen_unusable(s, r.decl, self);
}

// Whether an object of a class, types[0], is made of one of another class, types[1], without throwing or trivially (`trait`): not where it is not
// made at all. One of a class derived from it is given to its copy or move, as its base part would be; for any other a function is called.
static Answer made_of_another_class(Sema* s, Trait trait, const QualType* types) {
    const QualType self = canonical(s, types[0]) & ~kQualMask;
    const Type given = canonical_type(s, types[1]);
    const bool refers = given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef;
    const Type to = canonical_type(s, self);
    const Type from = refers ? canonical_type(s, given.a) : given;
    if (to.kind != TypeKind::Record || from.kind != TypeKind::Record || (to.a == from.a && to.d == from.d)) return Answer::Unknown;
    Value one = {};
    Why why = Why::None;
    if (!trait_value(s, Trait::IsConstructible, types, 2, &one, &why)) return Answer::Unknown;
    if (one.bits == 0) return Answer::No;
    const Expr value = expr_of_declared(s, types[1], false);
    const OverloadResult r = value.type != 0 ? constructors_for(s, self, &value, 1, false, false, true) : OverloadResult{};
    if (r.kind == Overload::None && trait == Trait::IsTriviallyConstructible) {
        // (By a conversion function, or an aggregate from its values.)
        return trait_value(s, Trait::IsAggregate, &self, 1, &one, &why) && one.bits == 0 ? Answer::No : Answer::Unknown;
    }
    if (r.kind != Overload::Chosen) return Answer::Unknown;
    bool moves = r.implicit == kImplicitMove;
    if (r.implicit == kImplicitNone) {
        const DeclSyntax* sx = r.decl != 0 ? syntax_or_null(s, r.decl) : nullptr;
        const QualType type = sx != nullptr ? decl_type(s, r.decl, r.inst) : 0;
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function) return Answer::Unknown;
        if (!(sx->extra & kSyntaxDefaulted) || ft.c == 0) return trait == Trait::IsTriviallyConstructible ? Answer::No : Answer::Unknown;
        moves = canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef;
    }
    if (!derived_from(s, from, to)) return trait == Trait::IsTriviallyConstructible ? Answer::No : Answer::Unknown;
    const QualType itself[2] = {types[0], type_reference(s, moves ? self : self | kQualConst, moves)};
    return trait_value(s, trait, itself, 2, &one, &why) ? answer(one.bits != 0) : Answer::Unknown;
}

// Whether an object is assigned to one of its class, both of `types`, without throwing by an operator= that the class declares "= default" and that
// says nothing of it: as its bases and members are. Unknown for any other.
static Answer defaulted_assignment_nothrow(Sema* s, const QualType* types) {
    const Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
    if (operands[0].type == 0 || operands[1].type == 0 || is_unresolved(s, operands[0].type) || is_unresolved(s, operands[1].type))
        return Answer::Unknown;
    const Type cls = canonical_type(s, operands[0].type);
    if (cls.kind != TypeKind::Record || (canonical(s, operands[0].type) & ~kQualMask) != (canonical(s, operands[1].type) & ~kQualMask))
        return Answer::Unknown;
    const OverloadResult r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
    if (r.kind != Overload::Chosen || r.decl == 0 || !declared_default(s, r.decl) || noexcept_condition(s, r.decl) != 0 ||
        declared_may_throw(s, r.decl))
        return Answer::Unknown;
    u32 own = 0;
    u32 own_env = 0;
    Why own_why = Why::None;
    // (A base's is hidden by the one the class is given.)
    if (!class_pattern(s, cls.a, cls.d, &own, &own_env, &own_why) || (s->p->decls.data[r.decl].scope != s->p->decls.data[own].own_scope &&
                                                                      !class_uses_base_assignment(s, canonical(s, operands[0].type) & ~kQualMask))) {
        return Answer::Unknown;
    }
    if (assignment_refused(s, r, operands[1], operands[0].type)) return Answer::No;
    if (nothrow_in(s, r.decl, r.inst) == 1) return Answer::Yes;
    const QualType type = decl_type(s, r.decl, r.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    // (Not one of a base's, brought in with "using".)
    if (ft.kind != TypeKind::Function || ft.c != 1 || !class_pattern(s, cls.a, cls.d, &def, &env, &why) ||
        s->p->decls.data[r.decl].scope != s->p->decls.data[def].own_scope || (s->p->decls.data[def].flags & kDeclUnion)) {
        return Answer::Unknown;
    }
    return parts_taken(s, Trait::IsNothrowAssignable, def, env, canonical_type(s, s->type_lists.data[ft.b]).kind == TypeKind::RValueRef);
}

// Whether a `source` is a base of `target` whose one assignment the target declares nothing beside but "using Base::operator=;", and that one
// is deleted for a reference or a const member: it is the one chosen.
static bool assigned_by_deleted_of_base(Sema* s, QualType target, QualType source) {
    const Parser* p = s->p;
    const Type t = canonical_type(s, target);
    Type from = canonical_type(s, source);
    if (from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef) from = canonical_type(s, from.a);
    if (t.kind != TypeKind::Record || from.kind != TypeKind::Record || (qt_quals(canonical(s, target)) & kQualMask) != 0) return false;
    u32 def = 0;
    u32 env = 0;
    u32 base_def = 0;
    u32 base_env = 0;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    Why why = Why::None;
    if (!class_pattern(s, t.a, t.d, &def, &env, &why) || !class_pattern(s, from.a, from.d, &base_def, &base_env, &why) ||
        !class_bases(s, def, env, &bases, &base_count, &why) || base_count != 1 || bases[0].is_virtual) {
        return false;
    }
    const Type base = canonical_type(s, type_of_base(s, bases[0]));
    if (base.kind != TypeKind::Record || base.a != from.a || base.d != from.d) return false;
    const u32 name = kNameOperatorTok + static_cast<u32>(Tok::Equal);
    const u32 scope = p->decls.data[def].own_scope;
    const u32 base_scope = p->decls.data[base_def].own_scope;
    if (scope == 0 || base_scope == 0 || p->names.find((u64{base_scope} << 32) | name) != nullptr) return false;
    bool brought = false;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.name != name) continue;
        if (d.kind != DeclKind::UsingDecl) return false;
        brought = true;
    }
    u32 facts = 0;
    return brought && class_facts(s, base.a, base.d, &facts, &why, 0) && (facts & (kClassReferenceOrConst | kClassUnknown)) == kClassReferenceOrConst;
}

// Whether class `cls`, or a base whose operator= it brings in, may declare an operator= with "&&" after it, or a template of one.
static bool assigned_when_ending(Sema* s, QualType cls, u32 depth) {
    const Parser* p = s->p;
    const Type c = type_of(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > 8 || c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return true;
    for (u32 m = p->decls.data[def].first_child; m != 0; m = p->decls.data[m].next) {
        const Decl& d = p->decls.data[m];
        if (d.name != kNameOperatorTok + static_cast<u32>(Tok::Equal) || (d.flags & kDeclFriend)) continue;
        if (d.kind == DeclKind::UsingDecl) {
            const BaseSpec* bases = nullptr;
            u32 count = 0;
            if (!class_bases(s, def, env, &bases, &count, &why)) return true;
            for (u32 i = 0; i < count; ++i) {
                if (assigned_when_ending(s, canonical(s, type_of_base(s, bases[i])) & ~kQualMask, depth + 1)) return true;
            }
            continue;
        }
        const QualType type = d.kind == DeclKind::Function ? decl_type(s, m, env) : 0;
        if (type == 0 || is_unresolved(s, type) || (canonical_type(s, type).flags & kTypeRefRValue)) return true;
    }
    return false;
}

static bool trait_value_walk(Sema* s, Trait trait, const QualType* types, u32 count, Value* out, Why* why) {
    const Parser* p = s->p;
    QualType t0 = canonical(s, types[0]);
    const Type c0 = type_of(s, t0);
    u32 q0 = qt_quals(t0);
    const bool makes = trait == Trait::IsConstructible || trait == Trait::IsNothrowConstructible || trait == Trait::IsTriviallyConstructible;
    // (No object of an abstract class is made, [class.abstract]/3, whatever is given for it.)
    if (count == 2 && makes && c0.kind == TypeKind::Record && class_is_abstract(s, t0)) {
        out->bits = 0;
        return true;
    }
    // (A lambda given for what is no lambda is converted by a call of its conversion function: nothing trivial.)
    if (count == 2 && (trait == Trait::IsTriviallyConstructible || trait == Trait::IsTriviallyAssignable) && !is_unresolved(s, types[1])) {
        Type from = canonical_type(s, types[1]);
        if (from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef) from = canonical_type(s, from.a);
        const Type to = c0.kind == TypeKind::LValueRef || c0.kind == TypeKind::RValueRef ? canonical_type(s, c0.a) : c0;
        // (An aggregate made in parentheses may only bind a member to it, which the members below tell.)
        Value aggregate = {};
        Why aggregate_why = Why::None;
        const bool filled = trait == Trait::IsTriviallyConstructible && c0.kind == TypeKind::Record && !s->p->before_cxx20 &&
                            trait_value(s, Trait::IsAggregate, types, 1, &aggregate, &aggregate_why) && aggregate.bits != 0;
        if (from.kind == TypeKind::Closure && to.kind != TypeKind::Closure && !filled) {
            out->bits = 0;
            return true;
        }
    }
    if (count == 2 && s->access_inside == 0 && by_hidden_special(s, trait, types)) {
        out->bits = 0;
        return true;
    }
    // (A class that declares an operator= beside the assignments it is given.)
    const bool assigned = trait == Trait::IsAssignable || trait == Trait::IsNothrowAssignable || trait == Trait::IsTriviallyAssignable;
    if (assigned && count == 2 && (c0.kind == TypeKind::LValueRef || c0.kind == TypeKind::RValueRef || c0.kind == TypeKind::Record)) {
        const Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
        if (operands[0].type != 0 && operands[1].type != 0) {
            AssignmentTold told = AssignmentTold::Nothing;
            const OverloadResult r = assignment_with_implicit(s, operands, true, &told);
            const bool none = r.kind == Overload::None || r.surely_ambiguous;
            const bool given = told == AssignmentTold::All && r.kind == Overload::Chosen && r.implicit != kImplicitNone;
            // (Given an object of a class that has this one as a base more than once.)
            const Type whole = type_of(s, canonical(s, operands[1].type));
            const Type part = type_of(s, canonical(s, operands[0].type));
            OwnSpecials own = {};
            if (whole.kind == TypeKind::Record && part.kind == TypeKind::Record && (whole.a != part.a || whole.d != part.d)) {
                const Entity derived = {whole.a, whole.d};
                const Entity base = {part.a, part.d};
                if (base_is_repeated(s, derived, base) && !is_direct_base(s, derived, base) &&
                    (given || (told != AssignmentTold::All && own_specials(s, base, &own) && !own.odd[1] && !own.by_template[1]))) {
                    out->bits = 0;
                    return true;
                }
            }
            // (The copy it is given is chosen where it is deleted too, for what a base or member does not do.)
            // (Where a part takes only what is not const, so does that copy; a move that is deleted is passed over.)
            const bool changeable = operands[1].category == kLvalue && (qt_quals(canonical(s, operands[1].type)) & kQualConst) == 0;
            bool from_non_const = false;
            if (given) {
                // (Of the class, or of the base whose it is.)
                const Type of = canonical_type(s, r.value.type);
                const Entity whose = {of.a, of.d};
                u32 def = 0;
                u32 env = 0;
                if (of.kind == TypeKind::Record) from_non_const = copy_assigned_from_non_const(s, whose, 0);
                if (of.kind == TypeKind::Record &&
                    (from_non_const
                         ? !changeable &&
                               resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false).kind == Overload::None
                         : members_refuse_copy_assign(s, whose)) &&
                    (r.implicit == kImplicitCopy ||
                     (class_pattern(s, of.a, of.d, &def, &env, why) && members_assignable(s, def, env, true, false, 0) == Answer::No))) {
                    out->bits = 0;
                    return true;
                }
            }
            // (By the move or the copy it is given, where that is trivial, whatever else it declares.)
            if (given && trait != Trait::IsAssignable && whole.kind == TypeKind::Record && whole.a == part.a && whole.d == part.d) {
                u32 facts = 0;
                const bool moves = r.implicit == kImplicitMove;
                if (class_facts(s, part.a, part.d, &facts, why, 0)) {
                    if (!moves && (qt_quals(canonical(s, operands[1].type)) & kQualConst))
                        facts = facts_assigned_const(s, Entity{part.a, part.d}, facts);
                    const u32 against = kClassUnknown | kClassReferenceOrConst | kClassNonTrivialCopyAssign |
                                        (moves ? kClassNonTrivialMoveAssign : kClassDeletedCopyAssign);
                    if (!(facts & against)) {
                        out->bits = 1;
                        return true;
                    }
                }
            }
            if (told != AssignmentTold::Nothing && (none || (given && trait == Trait::IsAssignable))) {
                // (Or by an object made of the value, by a constructor that may be called.)
                out->bits = none || object_made_barred(s, types[1], type_reference(s, canonical(s, r.value.type) | kQualConst, false)) ? 0 : 1;
                return true;
            }
            // (One the class declares or brings in from a base, chosen beside those: whether it may be called and is not deleted.)
            const QualType assigned_to = c0.kind != TypeKind::Record ? canonical(s, c0.a) : canonical(s, types[0]);
            if (told == AssignmentTold::All && trait == Trait::IsAssignable && r.kind == Overload::Chosen && r.implicit == kImplicitNone &&
                r.decl != 0 && class_uses_base_assignment(s, assigned_to & ~kQualMask)) {
                out->bits = assignment_refused(s, r, operands[1], assigned_to) ? 0 : 1;
                return true;
            }
            // (The one it is given, chosen beside the templates it declares: as each base and member is assigned.)
            u32 facts = 0;
            u32 def = 0;
            u32 env = 0;
            const Type cls = c0.kind != TypeKind::Record ? canonical_type(s, c0.a) : c0;
            const Type value = canonical_type(s, operands[1].type);
            if (given && cls.kind == TypeKind::Record && value.kind == TypeKind::Record && value.a == cls.a && value.d == cls.d && class_facts(s, cls.a, cls.d, &facts, why, 0) && !(facts & kClassUnknown) && class_pattern(s, cls.a, cls.d, &def, &env, why) &&
                !(p->decls.data[def].flags & kDeclUnion)) {
                const Answer told_by_parts =
                    trait == Trait::IsTriviallyAssignable && (facts & (kClassPolymorphic | kClassVirtualBases))
                        ? Answer::No
                        : parts_taken(s, trait, def, env, r.implicit == kImplicitMove, r.implicit == kImplicitCopy && changeable && from_non_const);
                if (told_by_parts != Answer::Unknown) {
                    out->bits = told_by_parts == Answer::Yes ? 1 : 0;
                    return true;
                }
            }
            // (By a template it declares, which takes an object of the class better than the assignments it is given.)
            const Type target = c0.kind != TypeKind::Record ? canonical_type(s, c0.a) : c0;
            const Type source = operands[1].type != 0 && !is_unresolved(s, operands[1].type) ? canonical_type(s, operands[1].type) : Type{};
            const DeclSyntax* written = r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0 ? syntax_or_null(s, r.decl) : nullptr;
            if (told == AssignmentTold::All && written != nullptr && !(written->extra & kSyntaxDefaulted) && source.kind == TypeKind::Record && source.a == target.a && source.d == target.d) {
                const bool refused = assignment_refused(s, r, operands[1], operands[0].type);
                const int no_throw = refused || trait != Trait::IsNothrowAssignable ? 1 : assigned_without_throwing(s, r, types[1]);
                if (no_throw >= 0) {
                    out->bits = !refused && trait != Trait::IsTriviallyAssignable && no_throw == 1 ? 1 : 0;
                    return true;
                }
            }
        }
    }
    // (From an rvalue of a class that is given no move, or one that is deleted: by its copy, "const T&", and as quietly as that.)
    if ((trait == Trait::IsNothrowConstructible || trait == Trait::IsNothrowAssignable) && count == 2 && (c0.kind == TypeKind::Record || c0.kind == TypeKind::LValueRef)) {
        const Type c1 = canonical_type(s, types[1]);
        const QualType self = c0.kind == TypeKind::Record ? t0 : canonical(s, c0.a);
        const QualType source = c1.kind == TypeKind::RValueRef ? canonical(s, c1.a) : canonical(s, types[1]);
        const Type of = canonical_type(s, self);
        if (of.kind == TypeKind::Record && self == source && c1.kind != TypeKind::LValueRef && !(qt_quals(self) & kQualMask) && copied_when_moved(s, self, Entity{of.a, of.d}, trait == Trait::IsNothrowAssignable)) {
            const QualType copied[2] = {types[0], type_reference(s, self | kQualConst, false)};
            return trait_value(s, trait, copied, 2, out, why);
        }
    }
    // (From an lvalue of itself that is not const, which a constructor template may take better than its copy: as that one says.)
    if (trait == Trait::IsNothrowConstructible && count == 2 && c0.kind == TypeKind::Record) {
        const Type c1 = canonical_type(s, types[1]);
        if (c1.kind == TypeKind::LValueRef && canonical(s, c1.a) == (t0 & ~kQualMask) && declares_constructor_template(s, Entity{c0.a, c0.d})) {
            const Expr given = expr_of_declared(s, types[1], false);
            const OverloadResult r = constructors_for(s, t0 & ~kQualMask, &given, 1, false, false, true);
            if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0 && p->decls.data[p->decls.data[r.decl].parent].kind == DeclKind::FunctionTemplate &&
                nothrow_in(s, r.decl, r.inst) == 0) {
                out->bits = 0;
                return true;
            }
        }
    }
    if (c0.kind == TypeKind::Array) {
        u32 element_quals = 0;
        element_type(s, t0, &element_quals);
        q0 |= element_quals;
    }
    bool is_ref = c0.kind == TypeKind::LValueRef || c0.kind == TypeKind::RValueRef;
    bool is_void = c0.kind == TypeKind::Builtin && c0.builtin == Builtin::Void;
    bool is_null = c0.kind == TypeKind::Builtin && c0.builtin == Builtin::NullPtr;
    bool integral = c0.kind == TypeKind::Builtin && builtin_is_integer(c0.builtin);
    bool floating = c0.kind == TypeKind::Builtin && is_floating(c0.builtin);
    // Whether a class is a union is known from any declaration of it: asking does not need its
    // definition, and must not instantiate a template for it.
    bool is_union = c0.kind == TypeKind::Record && (p->decls.data[c0.a].flags & kDeclUnion) != 0;
    Answer result = Answer::Unknown;
    // (A class from a non-const rvalue of itself, where its move is not the usual one.)
    if (count == 2 && (trait == Trait::IsConstructible || trait == Trait::IsTriviallyConstructible || trait == Trait::IsAssignable ||
                       trait == Trait::IsTriviallyAssignable)) {
        const bool assign = trait == Trait::IsAssignable || trait == Trait::IsTriviallyAssignable;
        const Type target = assign && c0.kind == TypeKind::LValueRef ? canonical_type(s, c0.a) : c0;
        const Type source = canonical_type(s, types[1]);
        const bool rvalue = source.kind != TypeKind::LValueRef;
        const Type plain = source.kind == TypeKind::RValueRef ? canonical_type(s, source.a) : source;
        const u32 source_quals = qt_quals(source.kind == TypeKind::RValueRef ? canonical(s, source.a) : canonical(s, types[1]));
        // (Assigned to an object about to end, "__is_trivially_assignable(T, T&&)", as to another: where the class declares no operator=, one
        // for lvalues alone among them.)
        bool takes = assign == (c0.kind == TypeKind::LValueRef);
        if (!takes && assign && rvalue && c0.kind == TypeKind::Record && plain.kind == TypeKind::Record && target.a == plain.a &&
            target.d == plain.d) {
            bool declares = true;
            bool can_move = false;
            bool others = false;
            takes = assignment_members(s, t0 & ~kQualMask, &declares, &can_move, &others) && !declares && !others;
        }
        const u32 target_quals = assign ? qt_quals(c0.kind == TypeKind::LValueRef ? canonical(s, c0.a) : t0) : 0;
        if (rvalue && !(source_quals & kQualMask) && takes && target.kind == TypeKind::Record && plain.kind == TypeKind::Record &&
            target.a == plain.a && target.d == plain.d && !(target_quals & kQualMask)) {
            result = moved_by_members(s, trait, Entity{target.a, target.d}, false, false);
        }
        // (Nor from an lvalue of itself, where a base or member cannot be copied: "class Base { Base(const Base&); };".)
        if (!rvalue && assign == (c0.kind == TypeKind::LValueRef) && target.kind == TypeKind::Record) {
            const QualType referred = canonical(s, source.a);
            const Type from = type_of(s, referred);
            u32 facts = 0;
            if (from.kind == TypeKind::Record && target.a == from.a && target.d == from.d && !(qt_quals(referred) & kQualVolatile) &&
                !(assign && (qt_quals(canonical(s, c0.a)) & kQualMask)) && class_facts(s, target.a, target.d, &facts, why, 0) &&
                ((qt_quals(referred) & kQualConst) || !(facts & (kClassUnknown | kClassCopyNonConst))) &&
                moved_by_members(s, trait, Entity{target.a, target.d}, true, false) == Answer::No &&
                // (Nor one that a base or member makes "C& operator=(C&)", which takes the lvalue that is not const.)
                ((qt_quals(referred) & kQualConst) || !assign || !copy_assigned_from_non_const(s, Entity{target.a, target.d}, 0))) {
                result = Answer::No;
            }
            // ("template <class U> C& operator=(U&&)" is preferred to the copy for an lvalue that is not const.)
            if (trait == Trait::IsTriviallyAssignable && result == Answer::Unknown && referred == (canonical(s, c0.a) & ~kQualMask) && assignment_templates(s, referred)) {
                Expr operands[2] = {};
                operands[0].type = operands[1].type = referred;
                operands[0].category = operands[1].category = kLvalue;
                if (template_takes_better(s, 0, operands, referred, false)) result = Answer::No;
            }
        }
    }
    // (From an object of itself, two that are taken as a const lvalue is: a const one about to end, by a class whose functions do not
    // tell the two apart; and an lvalue that is not const, by the assignment a class is given, "C& operator=(const C&)".)
    const bool making = trait == Trait::IsConstructible || trait == Trait::IsTriviallyConstructible || trait == Trait::IsNothrowConstructible;
    // (Nothing is made of a void.)
    for (u32 i = 1; i < count && making; ++i) {
        const Type given = canonical_type(s, types[i]);
        if (given.kind == TypeKind::Builtin && given.builtin == Builtin::Void) result = Answer::No;
    }
    if (result == Answer::Unknown && count == 2 && (making || trait == Trait::IsAssignable || trait == Trait::IsTriviallyAssignable || trait == Trait::IsNothrowAssignable) &&
        c0.kind == (making ? TypeKind::Record : TypeKind::LValueRef)) {
        const Type target = making ? c0 : canonical_type(s, c0.a);
        const Type source = canonical_type(s, types[1]);
        const QualType referred = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? canonical(s, source.a) : canonical(s, types[1]);
        const Type plain = type_of(s, referred);
        // (From a volatile one, only by a constructor that says it takes one: "C(const volatile C&)".)
        if (making && target.kind == TypeKind::Record && plain.kind == TypeKind::Record && target.a == plain.a && target.d == plain.d && (qt_quals(referred) & kQualVolatile)) {
            const Expr given = expr_of_declared(s, types[1], false);
            const OverloadResult chosen = given.type != 0 ? constructors_for(s, types[0] & ~kQualMask, &given, 1, false, false, true) : OverloadResult{};
            if (chosen.kind == Overload::None || (chosen.kind == Overload::Chosen && (chosen.implicit != kImplicitNone || trait == Trait::IsTriviallyConstructible))) result = Answer::No;
        }
        if (target.kind == TypeKind::Record && plain.kind == TypeKind::Record && target.a == plain.a && target.d == plain.d && !(qt_quals(referred) & kQualVolatile)) {
            const Entity cls = {target.a, target.d};
            const u32 name = making ? u32{kNameConstructor} : kNameOperatorTok + static_cast<u32>(Tok::Equal);
            u32 def = 0;
            u32 env = 0;
            bool as_const = false;
            if (source.kind != TypeKind::LValueRef) {
                as_const = (qt_quals(referred) & kQualConst) && !tells_const_rvalue(s, cls, name);
            } else if (!making && !(qt_quals(referred) & kQualConst) && !(qt_quals(canonical(s, c0.a)) & kQualMask) && class_pattern(s, cls.decl, cls.inst, &def, &env, why) &&
                       !(p->decls.data[def].flags & kDeclUnion)) {
                const QualType self = type_record(s, cls.decl, cls.inst);
                bool declares = true;
                bool can_move = false;
                bool others = false;
                if (assignment_members(s, self, &declares, &can_move, &others) && others && assignment_templates(s, self)) declares = true;
                const bool non_const = !declares && copy_assigned_from_non_const(s, cls, 0);
                as_const = !declares && !non_const;
                u32 facts = 0;
                MoveDeclared declared = {};
                if (!declares && non_const && class_facts(s, cls.decl, cls.inst, &facts, why, 0) && !(facts & kClassUnknown) && move_declared(s, cls.decl, cls.inst, &declared) &&
                    !declared.copy_or_move_ctor) {
                    // (By the "C& operator=(C&)" it is given, which takes each base and member as it is.)
                    result = trait == Trait::IsTriviallyAssignable && (facts & (kClassPolymorphic | kClassVirtualBases)) ? Answer::No : parts_taken(s, trait, def, env, false, true);
                }
            }
            if (as_const) {
                const QualType same[2] = {types[0], type_reference(s, referred | kQualConst, false)};
                if (trait_value(s, trait, same, 2, out, why)) return true;
            }
        }
    }
    // (And from an lvalue of itself, where it declares no operator= and the one it would be given is deleted.)
    if (result == Answer::Unknown && count == 2 && (trait == Trait::IsAssignable || trait == Trait::IsTriviallyAssignable) && c0.kind == TypeKind::LValueRef &&
        !(qt_quals(canonical(s, c0.a)) & kQualMask)) {
        const Type target = canonical_type(s, c0.a);
        const Type source = canonical_type(s, types[1]);
        const Type plain = source.kind == TypeKind::LValueRef ? canonical_type(s, source.a) : source;
        u32 facts = 0;
        MoveDeclared declared = {};
        if (source.kind == TypeKind::LValueRef && target.kind == TypeKind::Record && plain.kind == TypeKind::Record && target.a == plain.a && target.d == plain.d &&
            class_facts(s, target.a, target.d, &facts, why, 0) && (facts & kClassDeletedCopyAssign) && !(facts & kClassUnknown) &&
            move_declared(s, target.a, target.d, &declared) && !declared.anything) {
            result = Answer::No;
        }
    }
    // (Nor from a const or an rvalue of itself where "operator=(T&)" is all that assigns it.)
    if (result == Answer::Unknown && count == 2 && (trait == Trait::IsAssignable || trait == Trait::IsTriviallyAssignable || trait == Trait::IsNothrowAssignable)) {
        const Type target = c0.kind == TypeKind::LValueRef || c0.kind == TypeKind::RValueRef ? canonical_type(s, c0.a) : c0;
        const Type source = canonical_type(s, types[1]);
        const QualType referred = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? canonical(s, source.a) : canonical(s, types[1]);
        const Type plain = type_of(s, referred);
        if (target.kind == TypeKind::Record && plain.kind == TypeKind::Record && target.a == plain.a && target.d == plain.d &&
            (source.kind != TypeKind::LValueRef || (qt_quals(referred) & kQualConst)) && assigned_from_non_const_alone(s, Entity{target.a, target.d}, (qt_quals(referred) & kQualConst) != 0, 0)) {
            result = Answer::No;
        }
    }
    // (Nor from a const or an rvalue of itself, where it declares no copy or move and what it
    // holds is copied only from a non-const object: its own copy takes "T&".)
    if (result == Answer::Unknown && count == 2 && c0.kind == TypeKind::Record &&
        (trait == Trait::IsConstructible || trait == Trait::IsTriviallyConstructible || trait == Trait::IsNothrowConstructible)) {
        const Type source = canonical_type(s, types[1]);
        const Type plain = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? canonical_type(s, source.a) : source;
        const bool non_const_lvalue = source.kind == TypeKind::LValueRef && !(qt_quals(canonical(s, source.a)) & kQualConst);
        u32 facts = 0;
        MoveDeclared declared = {};
        const bool rvalue = source.kind != TypeKind::LValueRef;
        const bool itself = plain.kind == TypeKind::Record && plain.a == c0.a && plain.d == c0.d && !non_const_lvalue && class_facts(s, c0.a, c0.d, &facts, why, 0);
        if (itself && (facts & kClassCopyNonConst) && !(facts & kClassUnknown) && !(rvalue && trait == Trait::IsNothrowConstructible && constructible_as(s, types)) &&
            // (An rvalue may be what a member's or base's move takes.)
            ((!(rvalue && (facts & (kClassNonTrivialMove | kClassDefaultedMove))) && move_declared(s, c0.a, c0.d, &declared) && !declared.copy_or_move_ctor) ||
             takes_non_const_alone(s, Entity{c0.a, c0.d}, kNameConstructor, (qt_quals(canonical(s, plain.kind != source.kind ? source.a : types[1])) & kQualConst) != 0))) {
            result = Answer::No;
        }
        // (From an object that is not const, by the "T(T&)" it is given: each base and member from one that is not const either.)
        u32 def = 0;
        u32 env = 0;
        if (non_const_lvalue && trait == Trait::IsConstructible && plain.kind == TypeKind::Record && plain.a == c0.a && plain.d == c0.d && class_facts(s, c0.a, c0.d, &facts, why, 0) &&
            (facts & kClassCopyNonConst) && !(facts & kClassUnknown) && move_declared(s, c0.a, c0.d, &declared) && !declared.copy_or_move_ctor &&
            class_pattern(s, c0.a, c0.d, &def, &env, why) && !(p->decls.data[def].flags & kDeclUnion)) {
            // (A class that declares a move, an assignment too, is given a copy that is deleted.)
            result = (facts & kClassMoveNoCopy) ? Answer::No : parts_taken(s, trait, def, env, false, true);
        }
        // (Its one move defaulted, and deleted for what a base or member does not do: ignored, which leaves the copy, deleted for the
        // move it declares or as it says.)
        if (rvalue && !(qt_quals(canonical(s, source.kind == TypeKind::RValueRef ? source.a : types[1])) & kQualConst) && itself &&
            (facts & (kClassUnknown | kClassDefaultedMove)) == kClassDefaultedMove && (facts & (kClassMoveNoCopy | kClassDeletedCopy)) && holds_what_never_moves(s, Entity{c0.a, c0.d})) {
            result = Answer::No;
            // (Unless a template takes the object: "template <class U> C(U&&)".)
            if (declares_constructor_template(s, Entity{c0.a, c0.d})) {
                const Expr given = expr_of_declared(s, types[1], false);
                const OverloadResult r = given.type != 0 ? constructors_for(s, t0, &given, 1, false, false, true) : OverloadResult{};
                if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0 && p->decls.data[p->decls.data[r.decl].parent].kind == DeclKind::FunctionTemplate &&
                    !chosen_unusable(s, r.decl, t0)) {
                    result = trait == Trait::IsConstructible ? Answer::Yes : trait == Trait::IsTriviallyConstructible ? Answer::No : Answer::Unknown;
                }
            }
        }
    }
    if (result == Answer::Unknown) switch (trait) {
        case Trait::IsVoid: result = answer(is_void); break;
        case Trait::IsIntegral: result = answer(integral); break;
        case Trait::IsFloatingPoint: result = answer(floating); break;
        case Trait::IsArithmetic: result = answer(integral || floating); break;
        case Trait::IsFundamental: result = answer(c0.kind == TypeKind::Builtin); break;
        case Trait::IsPointer: result = answer(c0.kind == TypeKind::Pointer); break;
        case Trait::IsLValueReference: result = answer(c0.kind == TypeKind::LValueRef); break;
        case Trait::IsRValueReference: result = answer(c0.kind == TypeKind::RValueRef); break;
        case Trait::IsReference: result = answer(is_ref); break;
        case Trait::IsArray: result = answer(c0.kind == TypeKind::Array); break;
        case Trait::IsBoundedArray: result = answer(c0.kind == TypeKind::Array && !(c0.flags & kTypeIncomplete)); break;
        case Trait::IsUnboundedArray: result = answer(c0.kind == TypeKind::Array && (c0.flags & kTypeIncomplete)); break;
        case Trait::IsFunction: result = answer(c0.kind == TypeKind::Function); break;
        case Trait::IsMemberPointer: result = answer(c0.kind == TypeKind::MemberPointer); break;
        case Trait::IsMemberObjectPointer:
            result = answer(c0.kind == TypeKind::MemberPointer && canonical_type(s, c0.a).kind != TypeKind::Function);
            break;
        case Trait::IsMemberFunctionPointer:
            result = answer(c0.kind == TypeKind::MemberPointer && canonical_type(s, c0.a).kind == TypeKind::Function);
            break;
        case Trait::IsEnum: result = answer(c0.kind == TypeKind::Enum); break;
        case Trait::IsScopedEnum: {
            u32 def = c0.kind == TypeKind::Enum ? tag_definition(s, c0.a) : 0;
            result = answer(c0.kind == TypeKind::Enum && (p->decls.data[def != 0 ? def : c0.a].flags & kDeclScoped) != 0);
            break;
        }
        case Trait::IsUnion: result = answer(c0.kind == TypeKind::Record && is_union); break;
        case Trait::IsClass:
            result = answer((c0.kind == TypeKind::Record && !is_union) || c0.kind == TypeKind::Closure);
            break;
        case Trait::IsConst: result = answer((q0 & kQualConst) != 0); break;
        case Trait::IsVolatile: result = answer((q0 & kQualVolatile) != 0); break;
        case Trait::IsSigned: result = answer(floating || (integral && builtin_is_signed(c0.builtin))); break;
        case Trait::IsUnsigned: result = answer(integral && !builtin_is_signed(c0.builtin)); break;
        case Trait::IsObject: result = answer(!is_ref && !is_void && c0.kind != TypeKind::Function); break;
        case Trait::IsScalar: result = answer(is_scalar_type(c0)); break;
        case Trait::IsCompound: result = answer(c0.kind != TypeKind::Builtin && c0.kind != TypeKind::Vector); break;
        case Trait::IsNullPointer: result = answer(is_null); break;
        case Trait::IsSame: result = count == 2 ? answer(t0 == canonical(s, types[1])) : Answer::Unknown; break;
        case Trait::IsBaseOf: {
            if (count != 2) break;
            const Type c1 = canonical_type(s, types[1]);
            if (c0.kind == TypeKind::Closure && (c1.kind == TypeKind::Closure || c1.kind == TypeKind::Record)) {
                // (A lambda's closure is a class: a base of itself, and of a class that derives from it.)
                const int base = c1.kind == TypeKind::Record                                                ? closure_is_base(s, c1, t0)
                                 : (canonical(s, t0) & ~kQualMask) == (canonical(s, types[1]) & ~kQualMask) ? 1
                                                                                                            : 0;
                if (base >= 0) result = answer(base == 1);
                break;
            }
            if (c0.kind != TypeKind::Record || c1.kind != TypeKind::Record) {
                result = Answer::No;
                break;
            }
            if (c0.a == c1.a && c0.d == c1.d) {
                result = answer(!is_union);
                break;
            }
            bool derived = false;
            if (is_base_of(s, Entity{c0.a, c0.d}, Entity{c1.a, c1.d}, &derived, why, 0)) result = answer(derived);
            break;
        }
        case Trait::IsPointerInterconvertibleBaseOf: {
            // Of two classes (not unions): the same one, or a base of a standard-layout class
            // ([basic.compound]/4).
            if (count != 2) break;
            const Type c1 = canonical_type(s, types[1]);
            // (A lambda's closure is a class too, which nothing but itself is a base of.)
            if (c0.kind == TypeKind::Closure && (canonical(s, t0) & ~kQualMask) == (canonical(s, types[1]) & ~kQualMask)) {
                result = Answer::Yes;
                break;
            }
            if (c0.kind == TypeKind::Closure && c1.kind == TypeKind::Record) {
                const int base = closure_is_base(s, c1, t0);
                result = base == 0 ? Answer::No : base < 0 ? Answer::Unknown : class_trait(s, Trait::IsStandardLayout, types[1], why);
                break;
            }
            if (c0.kind != TypeKind::Record || c1.kind != TypeKind::Record || is_union || (p->decls.data[c1.a].flags & kDeclUnion)) {
                result = Answer::No;
                break;
            }
            if (c0.a == c1.a && c0.d == c1.d) {
                result = Answer::Yes;
                break;
            }
            bool derived = false;
            if (!is_base_of(s, Entity{c0.a, c0.d}, Entity{c1.a, c1.d}, &derived, why, 0)) break;
            result = derived ? class_trait(s, Trait::IsStandardLayout, types[1], why) : Answer::No;
            break;
        }
        case Trait::IsVirtualBaseOf: {
            if (count != 2) break;
            const Type c1 = canonical_type(s, types[1]);
            if (c0.kind != TypeKind::Record || c1.kind != TypeKind::Record || (c0.a == c1.a && c0.d == c1.d)) {
                result = Answer::No;
                break;
            }
            bool virtual_base = false;
            if (is_virtual_base_of(s, Entity{c0.a, c0.d}, Entity{c1.a, c1.d}, &virtual_base, why, 0)) result = answer(virtual_base);
            break;
        }
        case Trait::IsImplicitLifetime: {
            // A number, pointer or enumeration, an array, or a class that is an aggregate with no destructor of the program's,
            // or has a trivial constructor (default, copy or move) and a trivial destructor.
            if (c0.kind == TypeKind::Unresolved) break;
            if (c0.kind != TypeKind::Record) {
                result = answer(is_scalar_type(c0) || c0.kind == TypeKind::Array);
                break;
            }
            u32 facts = 0;
            if (!class_facts(s, c0.a, c0.d, &facts, why, 0) || (facts & kClassUnknown)) break;
            // (An aggregate whose destructor is not written out, whatever that destructor is.)
            Value aggregate = {};
            QualType self = types[0];
            const int written_out = provides_destructor(s, Entity{c0.a, c0.d});
            const bool told = trait_value(s, Trait::IsAggregate, &self, 1, &aggregate, why);
            if (told && aggregate.bits != 0 && written_out >= 0) {
                result = answer(written_out == 0);
                break;
            }
            if (facts & (kClassNonTrivialDtor | kClassDeletedDtor)) {
                result = Answer::No;
                break;
            }
            bool has_default = !(facts & kClassUserCtor) || (facts & kClassDefaultCtor);
            // (A deleted one is none, nor is there a move where only the copy is written.)
            const bool copies = !(facts & (kClassNonTrivialCopy | kClassDeletedCopy));
            MoveDeclared own = {};
            if (!move_declared(s, c0.a, c0.d, &own)) break;
            bool moves = !(facts & kClassNonTrivialMove) && (!own.no_move || (facts & kClassDefaultedMove));
            if (moves && !copies) {
                // (What a member with no move of its own is copied by counts.)
                const QualType moved[2] = {t0 & ~kQualMask, type_reference(s, t0 & ~kQualMask, true)};
                Value trivially = {};
                if (!trait_value(s, Trait::IsTriviallyConstructible, moved, 2, &trivially, why)) break;
                moves = trivially.bits != 0;
            }
            if ((has_default && !(facts & (kClassNonTrivialDefault | kClassDeletedDefault))) || copies || moves) {
                result = Answer::Yes;
                break;
            }
            if (told) result = answer(aggregate.bits != 0);
            break;
        }
        case Trait::IsLayoutCompatible: {
            if (count == 2) result = layout_compatible(s, t0, types[1], why, 0);
            break;
        }
        case Trait::IsConvertibleTo:
            if (count == 2) result = converts(s, types[0], types[1], why);
            // (Two constructors that take it alike make none.)
            if (count == 2 && result == Answer::Unknown &&
                made_by_several(s, canonical(s, types[1]) & ~kQualMask, expr_of_declared(s, types[0], false)))
                result = Answer::No;
            // (An object of the class itself: by the constructor that would make it, which may be deleted.)
            if (count == 2 && result == Answer::Yes) {
                const Type from = canonical_type(s, types[0]);
                const QualType object = from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef ? canonical(s, from.a) : canonical(s, types[0]);
                const QualType to = canonical(s, types[1]);
                QualType pair[2] = {to & ~kQualMask, types[0]};
                Value made = {};
                Why untold = Why::None;
                if (canonical_type(s, to).kind == TypeKind::Record && (object & ~kQualMask) == (to & ~kQualMask) && trait_value(s, Trait::IsConstructible, pair, 2, &made, &untold) && made.bits == 0 &&
                    copied_past_explicit(s, to & ~kQualMask, expr_of_declared(s, types[0], false)) != 1) {
                    result = Answer::No;
                }
            }
            // (What is made is ended too.)
            if (count == 2 && result != Answer::No && class_end_refused(s, types[1], true)) result = Answer::No;
            // (Nor is an object of an abstract class made at all.)
            if (count == 2 && result != Answer::No && canonical_type(s, types[1]).kind == TypeKind::Record && class_is_abstract(s, types[1])) result = Answer::No;
            break;
        case Trait::IsNothrowConvertibleTo: {
            Value one = {};
            if (count != 2 || !trait_value(s, Trait::IsConvertibleTo, types, 2, &one, why)) break;
            const QualType to = canonical(s, types[1]);
            const QualType made[2] = {to, types[0]};
            const Type tc = type_of(s, to);
            if (one.bits == 0 || (tc.kind == TypeKind::Builtin && tc.builtin == Builtin::Void)) {
                result = answer(one.bits != 0);
            } else if (const int copied = copied_without_throwing(s, expr_of_declared(s, types[0], false), to); copied != kNotAsked) {
                result = copied < 0 ? Answer::Unknown : answer(copied == 1);
            } else if (tc.kind == TypeKind::Record && converts_by_another(s, to, types[0], &result)) {
                // (as said there)
            } else if (trait_value(s, Trait::IsNothrowConstructible, made, 2, &one, why)) {
                result = answer(one.bits != 0);
            }
            if (result == Answer::Yes) {
                // (The object that is made of another type's is ended as well, one that a reference is bound to too.)
                const bool refers = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef;
                const Type object = refers ? canonical_type(s, tc.a) : tc;
                const Expr value = expr_of_declared(s, types[0], false);
                const Type given = value.type != 0 ? canonical_type(s, value.type) : Type{};
                u32 facts = 0;
                Why facts_why = Why::None;
                if (object.kind == TypeKind::Record && class_facts(s, object.a, object.d, &facts, &facts_why, 0) && throws_when_ended(s, facts) &&
                    !(given.kind == TypeKind::Record && ((given.a == object.a && given.d == object.d) || derived_from(s, given, object))) &&
                    !(refers && given.kind == TypeKind::Record && reference_from_temporary(s, value, to, false) == 0))
                    result = Answer::No;
            }
            break;
        }
        case Trait::IsConstructible:
        case Trait::IsNothrowConstructible:
        case Trait::IsTriviallyConstructible: {
            if (is_void || c0.kind == TypeKind::Function || (c0.kind == TypeKind::Array && (c0.flags & kTypeIncomplete))) {
                result = Answer::No;
                break;
            }
            if (c0.kind == TypeKind::Record && !is_ref && class_trait(s, Trait::IsAbstract, t0, why) == Answer::Yes) {
                // An abstract class: no object of it is made, from anything ([class.abstract]/3).
                result = Answer::No;
                break;
            }
            // (Nor of one that cannot be ended from here: the object is a variable's, [meta.unary.prop]/9.)
            if ((s->end_let == 0 || canonical(s, t0) != s->end_let) && class_end_refused(s, t0, s->access_inside == 0)) {
                result = Answer::No;
                break;
            }
            if (trait == Trait::IsNothrowConstructible && count <= 2 && !is_ref && defaulted_may_throw(s, t0, count == 2 ? types[1] : 0, kNameConstructor)) {
                result = Answer::No;
                break;
            }
            u32 quals = 0;
            const Type element = element_type(s, t0, &quals);
            if (count == 1) {
                // Value-initialization.
                if (is_ref) {
                    result = Answer::No;
                } else if (element.kind == TypeKind::Closure) {
                    // (A lambda's closure: made of nothing where it captures nothing, [expr.prim.lambda.closure]/13.)
                    result = answer(lambda_captures_nothing(s, element.a));
                } else if (element.kind != TypeKind::Record) {
                    result = Answer::Yes;
                } else {
                    // (Of an array, its element's: std::vector<int>[4].)
                    result = class_value_init(s, c0.kind == TypeKind::Array ? type_record(s, element.a, element.d) : t0, element, trait, why, s->access_inside == 0);
                }
                break;
            }
            const QualType to_closure = count != 2 ? 0 : is_ref ? canonical(s, c0.a) : t0;
            if (to_closure != 0 && canonical_type(s, to_closure).kind == TypeKind::Closure) {
                const Type source = canonical_type(s, types[1]);
                const bool refers = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef;
                const QualType object = refers ? canonical(s, source.a) : canonical(s, types[1]);
                const Type plain = canonical_type(s, object);
                if (plain.kind == TypeKind::Record && closure_is_base(s, plain, to_closure) == 1) {
                    // A lambda's closure, or a reference to one, from an object of a class that derives from it: as from that part of it.
                    const QualType part = (canonical(s, to_closure) & ~kQualMask) | (qt_quals(object) & kQualMask);
                    const QualType same[2] = {types[0], type_reference(s, part, source.kind != TypeKind::LValueRef)};
                    Value one = {};
                    if (trait_value(s, trait, same, 2, &one, why)) result = answer(one.bits != 0);
                    break;
                }
            }
            if (count == 2 && is_ref) {
                // A reference from one argument: it binds as it would be given the argument.
                result = converts(s, types[1], types[0], why);
                if (result == Answer::Yes && trait == Trait::IsTriviallyConstructible) {
                    // (Trivially: not by a function of the class it is given, which gives what it binds to.)
                    const Type from = canonical_type(s, types[1]);
                    const Type given = from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef ? canonical_type(s, from.a) : from;
                    const Type referred = canonical_type(s, c0.a);
                    bool derived = false;
                    Why base_why = Why::None;
                    // (Nor by a constructor that makes an object for it.)
                    if (given.kind != TypeKind::Record && referred.kind == TypeKind::Record) result = Answer::No;
                    if (given.kind == TypeKind::Record && (referred.kind != TypeKind::Record || referred.a != given.a || referred.d != given.d)) {
                        if (referred.kind != TypeKind::Record) {
                            result = Answer::No;
                        } else if (!is_base_of(s, Entity{referred.a, referred.d}, Entity{given.a, given.d}, &derived, &base_why, 0)) {
                            result = Answer::Unknown;
                        } else if (!derived) {
                            result = Answer::No;
                        }
                    }
                }
                if (result == Answer::No && trait != Trait::IsTriviallyConstructible) {
                    // (Direct initialization also uses an explicit conversion function whose result
                    // binds the reference, "explicit operator int&() const", [over.match.ref].)
                    const Type from = canonical_type(s, types[1]);
                    QualType class_type = from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef ? canonical(s, from.a) : canonical(s, types[1]);
                    u32 converter_inst = 0;
                    const Type given = canonical_type(s, class_type);
                    const Type bound = canonical_type(s, canonical_type(s, types[0]).a);
                    // (None makes a base of its class, [class.conv.fct]/4.)
                    u32 converter = given.kind == TypeKind::Record && !(bound.kind == TypeKind::Record && derived_from(s, given, bound))
                                        ? class_conversion_to(s, as_given(s, types[1]), canonical_type(s, types[0]).a, &converter_inst, true)
                                        : 0;
                    // (Not a template's: "operator T()" deduces T from the referee and makes a value, no reference.)
                    const bool of_template = converter != 0 && (s->p->decls.data[converter].kind == DeclKind::FunctionTemplate ||
                                                                (converter_inst != 0 && s->insts.data[converter_inst].pattern == converter));
                    if (converter != 0 && !of_template) {
                        QualType made = conversion_target(s, converter, converter_inst);
                        if (made != 0 && !is_unresolved(s, made) && (canonical_type(s, made).kind == TypeKind::LValueRef || canonical_type(s, made).kind == TypeKind::RValueRef)) {
                            // (It binds where it gives no more qualified object, and a reference of the kind that binds:
                            // an rvalue reference takes no lvalue, an lvalue reference to a non-const takes no rvalue.)
                            const Type got = canonical_type(s, made);
                            const Type want = canonical_type(s, types[0]);
                            const bool const_target = (qt_quals(canonical(s, want.a)) & kQualMask) == kQualConst;
                            bool kind_ok = want.kind == TypeKind::RValueRef ? got.kind == TypeKind::RValueRef : (got.kind == TypeKind::LValueRef || const_target);
                            if (kind_ok && (qt_quals(canonical(s, got.a)) & ~qt_quals(canonical(s, want.a))) == 0) result = Answer::Yes;
                        }
                        // (Or it binds to the value one makes of the very type referred to, "std::is_constructible_v<const int&, X>" by
                        // "explicit operator int()".)
                        const Type want = canonical_type(s, types[0]);
                        const QualType referred = canonical(s, want.a);
                        const u32 want_quals = qt_quals(referred);
                        if (result == Answer::No && made != 0 && (want.kind == TypeKind::RValueRef || ((want_quals & kQualConst) && !(want_quals & kQualVolatile))) &&
                            (canonical(s, made) & ~kQualMask) == (referred & ~kQualMask) && (qt_quals(canonical(s, made)) & ~want_quals) == 0) {
                            result = Answer::Yes;
                        }
                    }
                }
                if (result == Answer::Yes && trait == Trait::IsNothrowConstructible) {
                    // (Without throwing: by the conversion function of the class it is given, where one makes what it binds to.)
                    const Type from = canonical_type(s, types[1]);
                    const QualType class_type = from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef ? canonical(s, from.a) : canonical(s, types[1]);
                    const QualType target = canonical(s, c0.a) & ~kQualMask;
                    if (canonical_type(s, class_type).kind == TypeKind::Record && type_of(s, target).kind != TypeKind::Record) {
                        u32 converter_inst = 0;
                        u32 converter = 0;
                        QualType holder = 0;
                        if (value_conversion(s, types[1], types[0], true, &converter, &converter_inst, &holder) != 1)
                            converter = class_conversion_to(s, as_given(s, types[1]), target, &converter_inst, true);
                        if (converter == 0) converter = class_scalar_function(s, class_type, false, &converter_inst);
                        const int no_throw = converter != 0 ? nothrow_in(s, converter, converter_inst) : -1;
                        if (no_throw != 1) result = no_throw == 0 ? Answer::No : Answer::Unknown;
                    }
                    if (type_of(s, target).kind == TypeKind::Record && !is_unresolved(s, class_type)) {
                        // (Or bound to an object of a class made of what it is given, "const T&" from an int: as that is made.)
                        const Type made = type_of(s, target);
                        const Type given = canonical_type(s, class_type);
                        bool derived = false;
                        Why base_why = Why::None;
                        const bool binds = given.kind == TypeKind::Record && ((given.a == made.a && given.d == made.d) ||
                                                                              !is_base_of(s, Entity{made.a, made.d}, Entity{given.a, given.d}, &derived, &base_why, 0) || derived);
                        // (Or to what a conversion function gives a reference to: no object is made, none ends.)
                        u32 giver = 0;
                        u32 giver_inst = 0;
                        if (!binds && given.kind == TypeKind::Record)
                            giver = class_conversion_to(s, as_given(s, types[1]), target, &giver_inst, true);
                        const QualType gives = giver != 0 ? conversion_target(s, giver, giver_inst) : 0;
                        const TypeKind form = gives != 0 && !is_unresolved(s, gives) ? canonical_type(s, gives).kind : TypeKind::None;
                        if (form == c0.kind || (form == TypeKind::RValueRef && (qt_quals(canonical(s, c0.a)) & kQualConst) != 0)) {
                            const int no_throw = nothrow_in(s, giver, giver_inst);
                            if (no_throw != 1) result = no_throw == 0 ? Answer::No : Answer::Unknown;
                        } else if (!binds) {
                            const QualType object[2] = {target, types[1]};
                            Value quiet = {};
                            result = !trait_value(s, Trait::IsNothrowConstructible, object, 2, &quiet, why) ? Answer::Unknown : answer(quiet.bits != 0);
                        }
                    }
                }
                break;
            }
            if (c0.kind == TypeKind::Array) {
                // An array from values in parentheses (C++20, [dcl.init.general]/16.5): each of its first elements copy-initialized from one,
                // the rest of nothing. No array is copied, and one array is not an element of another (std::movable<int[3]>), but a
                // pointer that it holds may point to one, "const void* p[1](a)".
                const QualType one_element = canonical(s, c0.a);
                if (s->p->before_cxx20 || count - 1 > c0.b) {
                    result = Answer::No;
                    break;
                }
                result = Answer::Yes;
                for (u32 i = 1; i <= count && result != Answer::No; ++i) {
                    if (i == count && count - 1 == c0.b) break;
                    const QualType made[2] = {one_element, i < count ? types[i] : 0};
                    const Answer each = i < count ? converts(s, types[i], one_element & ~kQualMask, why) : Answer::Yes;
                    Value one = {};
                    const bool told = each != Answer::No && trait_value(s, trait, made, i < count ? 2 : 1, &one, why);
                    if (each == Answer::No || (told && one.bits == 0)) {
                        result = Answer::No;
                    } else if (!told || each == Answer::Unknown) {
                        result = Answer::Unknown;
                    }
                }
                break;
            }
            if (count == 2 && element.kind != TypeKind::Record) {
                // A scalar or a reference from one argument: an implicit conversion, or for a
                // scalar an explicit one between arithmetic types, which the first covers.
                const Type source = canonical_type(s, types[1]);
                const Type plain = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? canonical_type(s, source.a) : source;
                if (c0.kind == TypeKind::Closure && plain.kind == TypeKind::Closure && plain.a == c0.a && plain.b == c0.b && plain.d == c0.d) {
                    // A lambda's closure from one of its own: by the copy or the move constructor it is given, which copies or
                    // moves what it holds.
                    const u32 facts = closure_facts(s, type_closure(s, c0.a, c0.d, c0.b), 0);
                    const QualType object = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? source.a : types[1];
                    const bool copies = source.kind == TypeKind::LValueRef || (qt_quals(canonical(s, object)) & kQualConst) != 0;
                    const u32 not_trivial = (copies ? kClassNonTrivialCopy : kClassNonTrivialMove) | kClassNonTrivialDtor;
                    if (qt_quals(canonical(s, object)) & kQualVolatile) {
                        // (No constructor it has takes a volatile one.)
                        result = Answer::No;
                        break;
                    }
                    if (copies && (facts & kClassDeletedCopy)) {
                        result = Answer::No;
                        break;
                    }
                    if (trait == Trait::IsTriviallyConstructible && (facts & (not_trivial | kClassUnknown))) {
                        result = (facts & not_trivial) ? Answer::No : Answer::Unknown;
                        break;
                    }
                    if (trait == Trait::IsNothrowConstructible) {
                        const int throws = closure_copy_throws(s, type_closure(s, c0.a, c0.d, c0.b), !copies);
                        result = throws < 0 ? Answer::Unknown : answer(throws == 0);
                        break;
                    }
                }
                if (plain.kind == TypeKind::Record) {
                    // A conversion function: yes where one converts implicitly (an explicit one
                    // may also, which is not told from here).
                    // (No where the class and its bases have no conversion function to a number,
                    // an enum or a pointer that its object's constness lets be called at all,
                    // explicit ones counted.)
                    Expr object = expr_of_declared(s, types[1], false);
                    Expr scalar = {};
                    u32 explicit_inst = 0;
                    // (Where explicit ones are counted, those to a scoped enumeration or std::nullptr_t, which are no condition, are
                    // not: for these the implicit ones and then the type itself tell.)
                    const Type made = is_ref ? canonical_type(s, c0.a) : c0;
                    const bool no_condition = made.kind == TypeKind::Enum || (made.kind == TypeKind::Builtin && made.builtin == Builtin::NullPtr);
                    Why implicit_why = Why::None;
                    u32 direct_fn = 0;
                    QualType holder = 0;
                    if (converted_by_unusable(s, types[1], types[0], true) || (object.type != 0 && !is_ref && conversion_templates_tied(s, object, types[0]))) {
                        result = Answer::No;
                    } else if (trait == Trait::IsTriviallyConstructible) {
                        result = Answer::No;  // (A function is called, or there is none.)
                    } else if (trait == Trait::IsConstructible && value_conversion(s, types[1], types[0], true, &direct_fn, &explicit_inst, &holder) == 1) {
                        result = Answer::Yes;
                    } else if (object.type != 0 && class_scalar_conversion(s, object, true, &scalar) == 0 &&
                               (!no_condition || (class_scalar_conversion(s, object, false, &scalar) == 0 &&
                                                  class_conversion_to(s, as_given(s, types[1]), types[0], &explicit_inst, true) == 0))) {
                        result = Answer::No;
                    } else if (trait == Trait::IsConstructible && object.type != 0 && class_scalar_conversion(s, object, false, &scalar) == 0) {
                        // (None that converts implicitly: an explicit one is used only where it
                        // gives the type itself, [over.match.conv]; "explicit operator bool" makes
                        // a bool, never a float.)
                        // (Asked of the object as it is given: a "&&" one is not called on an lvalue, nor a "&" one on "E(T())".)
                        u32 converter_inst = 0;
                        result = answer(class_conversion_to(s, as_given(s, types[1]), types[0], &converter_inst, true) != 0);
                    } else if (trait == Trait::IsConstructible && converts(s, types[1], types[0], why) == Answer::Yes) {
                        result = Answer::Yes;
                    } else if (trait == Trait::IsConstructible && object.type != 0 &&
                               class_conversion_to(s, as_given(s, types[1]), types[0], &explicit_inst, true) != 0) {
                        // (Or an explicit one that gives the type itself: TObjectPtr's "template
                        // <typename U> explicit operator U*() const" for
                        // "std::is_constructible_v<const FProperty*, TObjectPtr<UScriptStruct>&>",
                        // [over.match.conv].)
                        result = Answer::Yes;
                    } else if (object.type != 0 && class_scalar_conversion(s, object, true, &scalar) == 1 && scalar.type != 0 &&
                               !is_unresolved(s, scalar.type) && canonical_type(s, types[0]).kind == TypeKind::Pointer &&
                               canonical_type(s, scalar.type).kind == TypeKind::Pointer) {
                        // (Its one conversion function makes a pointer that does not become this
                        // one: "std::is_constructible_v<const UObject*, TNonNullPtr<FProperty>>".)
                        Why scalar_why = Why::None;
                        if (converts(s, canonical(s, scalar.type) & ~kQualMask, types[0], &scalar_why) == Answer::No) result = Answer::No;
                    }
                    if (trait == Trait::IsConstructible && result == Answer::Unknown && object.type != 0 &&
                        converts(s, types[1], types[0], &implicit_why) == Answer::No &&
                        class_conversion_to(s, as_given(s, types[1]), types[0], &explicit_inst, true) == 0) {
                        result = Answer::No;
                    }
                    if (trait == Trait::IsNothrowConstructible && result == Answer::Unknown && object.type != 0) {
                        // (Without throwing: as the conversion function that makes it is declared,
                        // test::proxy_reference's "operator Element&() const" that may throw.)
                        u32 converter_inst = 0;
                        QualType class_type = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? canonical(s, source.a) : canonical(s, types[1]);
                        // (The best of several, "operator long() noexcept" beside "operator const char*()", for an int.)
                        u32 converter = 0;
                        QualType best_holder = 0;
                        if (value_conversion(s, types[1], types[0], true, &converter, &converter_inst, &best_holder) != 1)
                            converter = class_conversion_to(s, as_given(s, types[1]), types[0], &converter_inst, true);
                        // (Or, none to that very type, the one that makes a number to convert from:
                        // "is_nothrow_constructible_v<long long, Conv>" by "operator int() noexcept".)
                        if (converter == 0) converter = class_scalar_function(s, class_type, false, &converter_inst);
                        Why inner = Why::None;
                        // ("noexcept(condition)" as the condition is in the class.)
                        int no_throw = converter != 0 ? nothrow_in(s, converter, converter_inst) : -1;
                        if (no_throw == 0) result = Answer::No;
                        if (no_throw == 1 && converts(s, types[1], types[0], &inner) == Answer::Yes) result = Answer::Yes;
                        Value one = {};
                        if (result == Answer::Unknown && trait_value(s, Trait::IsConstructible, types, 2, &one, &inner) && one.bits == 0) result = Answer::No;
                    }
                    break;
                }
                Answer implicit = converts(s, types[1], types[0], why);
                if (implicit == Answer::Yes) {
                    result = Answer::Yes;
                } else if (!is_ref && c0.kind == TypeKind::Builtin && c0.builtin == Builtin::Bool && plain.kind == TypeKind::Builtin && plain.builtin == Builtin::NullPtr) {
                    // ("bool b(nullptr)" is false, which "bool b = nullptr" is not, [dcl.init.general]/17.8.)
                    result = Answer::Yes;
                } else if (implicit == Answer::No) {
                    // ("T x(v)" is not a cast, it converts v as "T x = v" does: std::is_constructible_v<EZ, EForceInit>.)
                    result = Answer::No;
                }
                break;
            }
            // (An object of another class whose conversion function makes the aggregate is given to its copy
            // or move constructor first, [dcl.init.general]/17.6.2.1: parentheses fill its members only where no
            // constructor takes the value, and that is told below.)
            bool by_conversion_function = false;
            if (count == 2 && c0.kind == TypeKind::Record && !is_ref) {
                const Type given = canonical_type(s, types[1]);
                const Type given_plain = given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef ? canonical_type(s, given.a) : given;
                if (given_plain.kind == TypeKind::Record && (given_plain.a != c0.a || given_plain.d != c0.d)) {
                    u32 converter_inst = 0;
                    QualType given_class = given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef ? canonical(s, given.a) : canonical(s, types[1]);
                    by_conversion_function = class_conversion_to(s, type_reference(s, given_class, given.kind != TypeKind::LValueRef),
                                                                 t0 & ~kQualMask, &converter_inst, true) != 0;
                    // (Or an object of a class derived from it.)
                    if (!by_conversion_function) {
                        by_conversion_function = expr_converts(s, expr_of_declared(s, types[1], false), type_reference(s, canonical(s, t0) | kQualConst, false)) == 1;
                    }
                    // (Or one derived from it: its copy or move constructor binds the base part.)
                    bool derived = false;
                    Why base_why = Why::None;
                    if (!by_conversion_function && is_base_of(s, Entity{c0.a, c0.d}, Entity{given_plain.a, given_plain.d}, &derived, &base_why, 0) && derived) {
                        by_conversion_function = true;
                    }
                }
            }
            if (count >= 2 && c0.kind == TypeKind::Record && !is_ref && (trait == Trait::IsConstructible || trait == Trait::IsNothrowConstructible) && !by_conversion_function) {
                // (Its bases are made from the first values, its members from those after.)
                const Answer made = aggregate_from(s, t0, types + 1, count - 1);
                if (made == Answer::No || (made == Answer::Yes && trait == Trait::IsConstructible)) {
                    result = made;
                    break;
                }
            }
            if (count >= 2 && c0.kind == TypeKind::Record && !is_ref && trait != Trait::IsConstructible && !by_conversion_function && !s->p->before_cxx20) {
                const Answer made = aggregate_plainly_from(s, trait, t0, types + 1, count - 1);
                if (made != Answer::Unknown) {
                    result = made;
                    break;
                }
            }
            if (count >= 3 && c0.kind != TypeKind::Array && (is_ref || element.kind != TypeKind::Record)) {
                // A number, a pointer, an enum or a reference from several arguments: never.
                result = Answer::No;
                break;
            }
            if (count >= 3 && c0.kind == TypeKind::Record && !is_ref && trait == Trait::IsTriviallyConstructible) {
                // (By a constructor of two parameters, which is none of the trivial ones: only an aggregate's members may be made so, above.)
                Value aggregate = {};
                if (trait_value(s, Trait::IsAggregate, &t0, 1, &aggregate, why) && aggregate.bits == 0) result = Answer::No;
                // (Nor trivially where not at all.)
                if (result == Answer::Unknown && trait_value(s, Trait::IsConstructible, types, count, &aggregate, why) && aggregate.bits == 0)
                    result = Answer::No;
                break;
            }
            if (count >= 3 && count <= 17 && c0.kind == TypeKind::Record && !is_ref && (trait == Trait::IsConstructible || trait == Trait::IsNothrowConstructible)) {
                // A class from several arguments: yes if one of its constructors is chosen
                // for values of those types, no if every constructor was seen and none takes them. Without
                // throwing: where that constructor is declared noexcept, and its class's
                // destructor does not throw.
                Expr given[16] = {};
                bool typed = true;
                for (u32 i = 1; i < count && typed; ++i) {
                    given[i - 1] = expr_of_declared(s, types[i], false);
                    typed = given[i - 1].type != 0;
                }
                OverloadResult chosen = typed ? constructors_for(s, t0 & ~kQualMask, given, count - 1, false, false, true) : OverloadResult{};
                // (None where every constructor was seen and none takes them, or the one chosen
                // is deleted or not public: no.)
                Answer usable = chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone ? Answer::Yes : chosen_constructor(s, chosen, s->access_inside == 0);
                // (Two constructors that take them alike, surely: none is chosen.)
                if (chosen.kind == Overload::Unknown && chosen.why == kWhyAmbiguous && chosen.surely_ambiguous) usable = Answer::No;
                // (Each value is about to end, std::declval's: one taken by value is moved.)
                for (u32 i = 0; i < count - 1; ++i) {
                    if (given[i].category == kPrvalue) given[i].category = kXvalue;
                }
                if (usable == Answer::Yes && by_value_copy_impossible(s, chosen, given, count - 1, 0)) usable = Answer::No;
                if (usable == Answer::Yes && inherited_deleted(s, t0, chosen.decl, chosen.inst)) usable = Answer::No;
                if (usable == Answer::Yes && s->access_inside == 0 && chosen.kind == Overload::Chosen && chosen.decl != 0 && chosen.implicit == kImplicitNone &&
                    parameter_made_by_hidden(s, chosen.decl, chosen.inst, given, count - 1))
                    usable = Answer::No;
                if (usable == Answer::No) result = Answer::No;
                if (usable == Answer::Yes && trait == Trait::IsConstructible) result = Answer::Yes;
                if (usable != Answer::Yes) break;
                if (chosen.kind == Overload::Chosen && trait == Trait::IsNothrowConstructible && chosen.decl != 0) {
                    int no_throw = made_without_throwing(s, t0, chosen.decl, chosen.inst);
                    if (no_throw == 1) no_throw = all_taken_without_throwing(s, chosen.decl, chosen.inst, types + 1, count - 1);
                    if (no_throw == 0) result = Answer::No;
                    // (Destructors do not throw unless declared to.)
                    if (no_throw == 1) result = Answer::Yes;
                }
                break;
            }
            if (count == 2 && c0.kind == TypeKind::Record && trait != Trait::IsTriviallyConstructible) {
                // From itself, where the copy and the move are the plain ones (nothing
                // declared, nothing deleted, every member and base the same): yes, and no throw.
                const Type source = canonical_type(s, types[1]);
                const Type plain = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? canonical_type(s, source.a) : source;
                if (plain.kind == TypeKind::Record && plain.a == c0.a && plain.d == c0.d) {
                    u32 facts = 0;
                    if (!class_facts(s, c0.a, c0.d, &facts, why, 0)) break;
                    if (source.kind != TypeKind::LValueRef || (qt_quals(canonical(s, source.a)) & kQualConst)) facts = facts_from_const(s, Entity{c0.a, c0.d}, facts);
                    // (Not from an lvalue where it declares a move and no copy: that copy is deleted.)
                    u32 against = kClassUnknown | kClassNonTrivialCopy | kClassNonTrivialMove | kClassDeletedCopy | kClassDeletedDtor | kClassNonTrivialDtor;
                    // (From an lvalue the copy is chosen, never the move, which is then not in the way.)
                    // (A const rvalue likewise: the move takes no const, so the copy is chosen.)
                    bool copied = source.kind == TypeKind::LValueRef || (qt_quals(source.kind == TypeKind::RValueRef ? canonical(s, source.a) : canonical(s, types[1])) & kQualConst) != 0;
                    if (copied) against = (against & ~kClassNonTrivialMove) | kClassMoveNoCopy;
                    // (Nor one that is const or about to end by "C(C&)" alone.)
                    if (source.kind != TypeKind::LValueRef || (qt_quals(canonical(s, source.a)) & kQualConst)) against |= kClassCopyNonConst;
                    // (But a constructor that takes a const rvalue, "T(const T&&) = delete;", which takes one that is not const too.)
                    if (!(facts & against) && !(!copied && declares_deleted_move(s, Entity{c0.a, c0.d}, false)) &&
                        (source.kind == TypeKind::LValueRef || !tells_const_rvalue(s, Entity{c0.a, c0.d}, kNameConstructor))) {
                        result = Answer::Yes;
                    }
                }
                if (result == Answer::Unknown && (trait == Trait::IsConstructible || trait == Trait::IsNothrowConstructible) && !is_ref) {
                    // From anything else, or by a copy or a move the class declares: yes if a
                    // constructor is chosen for a value of that type, and the object can be
                    // ended; no if every constructor was seen and none takes it.
                    u32 facts = 0;
                    Expr given = expr_of_declared(s, types[1], false);
                    OverloadResult chosen = given.type != 0 ? constructors_for(s, t0 & ~kQualMask, &given, 1, false, false, true) : OverloadResult{};
                    // (None where every constructor was seen and none takes it, or the one chosen
                    // is deleted or not public: no.)
                    Answer usable = chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone ? answer(!chosen.deleted_arg) : chosen_constructor(s, chosen, s->access_inside == 0);
                    // (Two constructors that take it alike, surely: none is chosen.)
                    if (chosen.kind == Overload::Unknown && chosen.why == kWhyAmbiguous && chosen.surely_ambiguous) usable = Answer::No;
                    if (usable == Answer::Yes && s->access_inside == 0 && chosen.kind == Overload::Chosen && chosen.decl != 0 && chosen.implicit == kImplicitNone &&
                        parameter_made_by_hidden(s, chosen.decl, chosen.inst, &given, 1))
                        usable = Answer::No;
                    // (An object of another class whose conversion function makes one, an explicit one
                    // too: "T x(v)" gives the copy or move constructor what it makes,
                    // [over.match.copy]/1.2. std::is_constructible_v<FName, FPCGAttributePropertySelector>.)
                    u32 converter_inst = 0;
                    u32 converter_fn = 0;
                    if (usable == Answer::No && chosen.kind == Overload::None && plain.kind == TypeKind::Record && (plain.a != c0.a || plain.d != c0.d) && base_apart(s, c0, plain)) {
                        converter_fn = class_conversion_to(s, as_given(s, types[1]), t0 & ~kQualMask, &converter_inst, true);
                        if (converter_fn != 0) usable = Answer::Yes;
                    }
                    // (Of another class that two templates convert alike, "operator T() &&" beside an explicit one: to neither parameter of the copy and
                    // the move, and another constructor is not looked at.)
                    if (usable == Answer::Yes && plain.kind == TypeKind::Record && (plain.a != c0.a || plain.d != c0.d) && conversion_templates_tied(s, given, t0)) {
                        usable = chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone ? Answer::No : Answer::Unknown;
                    }
                    // (Of another class whose conversion function gives a reference to an object that cannot be copied or moved.)
                    if (usable == Answer::Yes && plain.kind == TypeKind::Record && (plain.a != c0.a || plain.d != c0.d) &&
                        converted_object_not_copied(s, t0 & ~kQualMask, types[1], true, why)) {
                        usable = Answer::No;
                    }
                    const bool of_class = plain.kind == TypeKind::Record && ((plain.a == c0.a && plain.d == c0.d) || derived_from(s, plain, c0));
                    // (The copy the class does not declare, from an lvalue of itself, where a base
                    // or field has a deleted copy: deleted too if that one cannot copy, terse's
                    // ArchiveOffset in dna::Index.)
                    // (From a const rvalue too, which the move does not take: the copy is chosen.)
                    if (usable == Answer::Yes && chosen.kind == Overload::Chosen &&
                        (chosen.implicit == kImplicitCopy || (chosen.implicit != kImplicitNone && source.kind == TypeKind::LValueRef)) && of_class && implicit_copy_deleted(s, c0.a, c0.d)) {
                        usable = Answer::No;
                    }
                    // (Nor from an rvalue where a requires-clause refuses the move it declares, or a member's, which leaves no copy either.)
                    if (usable == Answer::Yes && chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone && source.kind != TypeKind::LValueRef && plain.a == c0.a &&
                        plain.d == c0.d && class_facts(s, c0.a, c0.d, &facts, why, 0) && (facts & (kClassMoveNoCopy | kClassDeletedCopy))) {
                        u32 def = 0;
                        u32 env = 0;
                        Why parts_why = Why::None;
                        if ((facts & kClassMoveNoCopy) || (!is_union && class_pattern(s, c0.a, c0.d, &def, &env, &parts_why) && parts_taken(s, Trait::IsConstructible, def, env, true) == Answer::No)) usable = Answer::No;
                    }
                    // (A by-value parameter of a class given an lvalue of it: the copy the class cannot make.)
                    // (The value is about to end, std::declval's: one taken by value is moved.)
                    Expr moved_value = given;
                    if (moved_value.category == kPrvalue) moved_value.category = kXvalue;
                    if (usable == Answer::Yes && by_value_copy_impossible(s, chosen, &moved_value, 1, 0)) usable = Answer::No;
                    if (usable == Answer::Yes && chosen.kind == Overload::Chosen && inherited_deleted(s, t0, chosen.decl, chosen.inst)) usable = Answer::No;
                    if (usable == Answer::Yes && !of_class && converter_fn == 0 && chosen.kind == Overload::Chosen &&
                        chosen.implicit == kImplicitNone && chosen.decl != 0) {
                        // ("C(...)" makes an object that the copy or the move would take, which is chosen before it: that may not be deleted or
                        // hidden, though nothing is copied.)
                        const QualType type = decl_type(s, chosen.decl, chosen.inst);
                        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                        const QualType made[2] = {t0 & ~kQualMask, type_reference(s, t0 & ~kQualMask, true)};
                        Value one = {};
                        Why made_why = Why::None;
                        if (ft.kind == TypeKind::Function && ft.c == 0 && (ft.flags & kTypeVariadic) &&
                            trait_value(s, Trait::IsConstructible, made, 2, &one, &made_why) && one.bits == 0)
                            usable = Answer::No;
                    }
                    // (The implicit copy, from an lvalue of the class, is none where it is deleted.)
                    if (usable == Answer::Yes && chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone && source.kind == TypeKind::LValueRef &&
                        of_class && implicit_copy_deleted(s, c0.a, c0.d)) {
                        usable = Answer::No;
                    }
                    // (A copy constructor it defaults, "T(const T&) = default", is deleted as the
                    // implicit one is where a base or field cannot be copied: a class with a
                    // reference to an rvalue, libc++'s tuple<T&&>.)
                    if (usable == Answer::Yes && chosen.kind == Overload::Chosen && chosen.implicit == kImplicitNone && chosen.decl != 0 &&
                        of_class) {
                        const DeclSyntax* dx = syntax_or_null(s, chosen.decl);
                        if (dx != nullptr && (dx->extra & kSyntaxDefaulted)) {
                            QualType ctor_type = decl_type(s, chosen.decl, c0.d);
                            const Type ct = ctor_type != 0 && !is_unresolved(s, ctor_type) ? canonical_type(s, ctor_type) : Type{};
                            const Type first = ct.kind == TypeKind::Function && ct.c != 0 ? canonical_type(s, s->type_lists.data[ct.b]) : Type{};
                            if (first.kind == TypeKind::LValueRef && implicit_copy_members(s, c0.a, c0.d) == Answer::No) usable = Answer::No;
                        }
                    }
                    // (The copy or move it does not declare, given what a conversion function that is not public makes, one a base has
                    // "protected:".)
                    if (usable == Answer::Yes && chosen.kind == Overload::Chosen && chosen.decl == 0 && plain.kind == TypeKind::Record &&
                        (chosen.implicit == kImplicitCopy || chosen.implicit == kImplicitMove) && (plain.a != c0.a || plain.d != c0.d) &&
                        converted_by_hidden(s, types[1], type_reference(s, (t0 & ~kQualMask) | kQualConst, false))) {
                        usable = Answer::No;
                    }
                    // (The copy or the move from a number, a pointer or an enum: it would be
                    // given what a constructor makes of it, and that constructor would take the
                    // value itself and be chosen. So none takes it, unless the class is an
                    // aggregate made from it in parentheses (C++20), its first base from it.)
                    if (usable == Answer::Yes && chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone && plain.kind != TypeKind::Record &&
                        plain.kind != TypeKind::Unresolved) {
                        Why layout_why = Why::None;
                        const RecordLayout* layout = layout_of(s, c0.a, c0.d, &layout_why);
                        if (layout == nullptr) {
                            usable = Answer::Unknown;
                        } else if (layout->base_count == 0 || layout->vbase_count != 0 || (layout->flags & (kLayoutUserCtor | kLayoutPolymorphic | kLayoutVbptr))) {
                            usable = Answer::No;
                        } else {
                            u32 def = 0;
                            u32 env = 0;
                            const BaseSpec* bases = nullptr;
                            u32 base_count = 0;
                            if (!class_pattern(s, c0.a, c0.d, &def, &env, why) || !class_bases(s, def, env, &bases, &base_count, why) || base_count == 0) {
                                usable = Answer::Unknown;
                            } else {
                                bool hidden = false;
                                for (u32 i = 0; i < base_count; ++i) hidden = hidden || bases[i].access != kBaseSpecPublic;
                                for (u32 i = 0; i < layout->field_count; ++i) {
                                    u8 access = s->p->decls.data[s->field_decls.data[layout->first_field + i]].reserved & kDeclAccessMask;
                                    if (access == kDeclPrivate || access == kDeclProtected) hidden = true;
                                }
                                QualType base = type_record(s, tag_key(s, bases[0].decl), bases[0].inst);
                                usable = hidden ? Answer::No : base == 0 ? Answer::Unknown : converts(s, types[1], base, why);
                            }
                        }
                    }
                    // (A copy or move the class does not declare is taken as usable: a member's
                    // deleted copy may be one a requires-clause rules out, TOptional's.)
                    if (usable == Answer::Yes && class_facts(s, c0.a, c0.d, &facts, why, 0) && !(facts & (kClassUnknown | kClassDeletedDtor))) {
                        result = Answer::Yes;
                        if (trait == Trait::IsNothrowConstructible) {
                            // Without throwing: where the constructor chosen is declared noexcept
                            // (one the class does not declare is not followed here, but for the
                            // copy it is given from a const object of itself, which throws where
                            // a member's or base's copy may).
                            int no_throw = chosen.kind == Overload::Chosen && chosen.decl != 0 ? made_without_throwing(s, t0, chosen.decl, chosen.inst) : -1;
                            if (no_throw == 1 && !first_of_own_class(s, chosen.decl, canonical(s, t0) & ~kQualMask, chosen.inst)) no_throw = all_taken_without_throwing(s, chosen.decl, chosen.inst, types + 1, 1);
                            // (Made by the other class's conversion function: the object is the
                            // function's result itself, nothing is copied or moved, so it throws
                            // as that function is declared, "strong_ordering::operator
                            // weak_ordering() const noexcept".)
                            if (converter_fn == 0 && chosen.kind == Overload::Chosen && plain.kind == TypeKind::Record && (plain.a != c0.a || plain.d != c0.d) &&
                                !derived_from(s, plain, c0) &&
                                (chosen.implicit != kImplicitNone || (chosen.decl != 0 && takes_own_class(s, chosen.decl, canonical(s, t0) & ~kQualMask, chosen.inst)))) {
                                // (Or the copy or move it has or is given, of what the other class's conversion function makes.)
                                converter_fn = class_conversion_to(s, as_given(s, types[1]), t0 & ~kQualMask, &converter_inst, true);
                            }
                            if (chosen.kind == Overload::Chosen && chosen.weighed && chosen.converter != 0) {
                                // (The one that was chosen with the constructor; beside a constructor that the class declares one that returns the
                                // object itself goes before it.)
                                const QualType other = converter_fn != 0 ? conversion_target(s, converter_fn, converter_inst) : 0;
                                if (chosen.implicit != kImplicitNone || other == 0 ||
                                    (canonical(s, other) & ~kQualMask) != (canonical(s, t0) & ~kQualMask)) {
                                    converter_fn = chosen.converter;
                                    converter_inst = chosen.converter_inst;
                                }
                            } else if (converter_fn != 0) {
                                // (The one for the object's category, "operator T() &&" beside "operator T() const&".)
                                const bool reference = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef;
                                u32 other_inst = 0;
                                const u32 other = class_conversion_to(s, reference ? types[1] : type_reference(s, types[1], true), t0 & ~kQualMask, &other_inst, true);
                                if (other != 0) {
                                    converter_fn = other;
                                    converter_inst = other_inst;
                                }
                            }
                            if (converter_fn != 0 && !throws_when_ended(s, facts)) {
                                // (And what a reference refers to is copied or moved by the constructor, one that the class declares.)
                                const QualType gives = conversion_target(s, converter_fn, converter_inst);
                                const bool copied = gives != 0 && (canonical(s, gives) & ~kQualMask) != (canonical(s, t0) & ~kQualMask);
                                const DeclSyntax* maker = copied && chosen.kind == Overload::Chosen && chosen.implicit == kImplicitNone
                                                              ? syntax_or_null(s, chosen.decl)
                                                              : nullptr;
                                const bool may_throw =
                                    maker != nullptr && !(maker->extra & kSyntaxDefaulted) && nothrow_in(s, chosen.decl, chosen.inst) == 0;
                                no_throw = may_throw ? 0 : nothrow_in(s, converter_fn, converter_inst);
                            }
                            // ("T(const T&) = default;" or "T(T&&) = default;" with no noexcept
                            // written: as the one it would be given, [except.spec]/8. Which of the
                            // two by its parameter.)
                            const DeclSyntax* fx = no_throw == 0 ? syntax_or_null(s, chosen.decl) : nullptr;
                            if (fx != nullptr && (fx->extra & kSyntaxDefaulted) && !(fx->extra & kSyntaxDeleted) && noexcept_condition(s, chosen.decl) == 0 &&
                                !throws_when_ended(s, facts)) {
                                bool written = false;
                                for (u32 tok = s->p->decls.data[chosen.decl].tok; tok < fx->decl_end && !written; ++tok) written = kw_at(s, tok) == Kw::noexcept_;
                                QualType ctor = decl_type(s, chosen.decl, chosen.inst);
                                const Type ct = ctor != 0 && !is_unresolved(s, ctor) ? canonical_type(s, ctor) : Type{};
                                const Type param = ct.kind == TypeKind::Function && ct.c != 0 ? canonical_type(s, s->type_lists.data[ct.b]) : Type{};
                                if (!written && (param.kind == TypeKind::LValueRef || param.kind == TypeKind::RValueRef)) {
                                    Answer quiet = implicit_move_nothrow(s, c0.a, c0.d, 0, parts_made_by(s, param));
                                    no_throw = quiet == Answer::Yes ? 1 : quiet == Answer::No ? 0 : -1;
                                }
                            }
                            // (From an lvalue of itself, const or not: the copy it is given takes either.
                            // And from a const rvalue, which only the copy takes: vector's
                            // "is_nothrow_constructible<_Ty, const _Ty>" of emplace_back.)
                            QualType referred = source.kind == TypeKind::RValueRef ? canonical(s, source.a) : canonical(s, types[1]);
                            bool const_rvalue = source.kind != TypeKind::LValueRef && (qt_quals(referred) & kQualConst) != 0;
                            // (Or of a class derived from it, whose base part the same copy or move takes.)
                            const bool itself_or_derived = plain.kind == TypeKind::Record && ((plain.a == c0.a && plain.d == c0.d) || (converter_fn == 0 && derived_from(s, plain, c0)));
                            bool const_copy = (source.kind == TypeKind::LValueRef || const_rvalue) && itself_or_derived;
                            if (no_throw < 0 && chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone && const_copy && (facts & kClassThrowingCopy)) no_throw = 0;
                            // (Else that copy throws nothing where each base's and member's copy
                            // does not: a base with a copy constructor of its own declared noexcept,
                            // _Iterator_base12 of MSVC's iterators.)
                            if (no_throw < 0 && chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone && const_copy && !throws_when_ended(s, facts)) {
                                Answer quiet = implicit_move_nothrow(s, c0.a, c0.d, 0, kPartsCopied);
                                if (quiet != Answer::Unknown) no_throw = quiet == Answer::Yes ? 1 : 0;
                            }
                            // (The move it is given, from an rvalue of itself.)
                            bool moved = source.kind != TypeKind::LValueRef && !(qt_quals(canonical(s, types[1])) & kQualConst) && itself_or_derived;
                            if (no_throw < 0 && chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone && moved && !throws_when_ended(s, facts)) {
                                // (By its copy, where it is given no move. One whose parts are all copied and moved plainly throws nothing either
                                // way.)
                                MoveDeclared declared = {};
                                const bool copies = move_declared(s, c0.a, c0.d, &declared) && declared.no_move;
                                const bool plain_parts = !(facts & (kClassUnknown | kClassNonTrivialCopy | kClassNonTrivialMove | kClassDeletedCopy));
                                Answer quiet =
                                    plain_parts ? Answer::Yes : implicit_move_nothrow(s, c0.a, c0.d, 0, copies ? kPartsCopied : kPartsMoved);
                                if (quiet != Answer::Unknown) no_throw = quiet == Answer::Yes ? 1 : 0;
                            }
                            result = no_throw == 1 ? Answer::Yes : no_throw == 0 ? Answer::No : Answer::Unknown;
                        }
                    }
                    if (usable == Answer::No) result = Answer::No;
                }
                break;
            }
            if (count == 2 && c0.kind == TypeKind::Record && trait == Trait::IsTriviallyConstructible) {
                // From itself: the copy or move constructor.
                const Type source = canonical_type(s, types[1]);
                const Type plain = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? canonical_type(s, source.a) : source;
                if (plain.kind == TypeKind::Record && plain.a == c0.a && plain.d == c0.d) {
                    u32 facts = 0;
                    if (!class_facts(s, c0.a, c0.d, &facts, why, 0)) break;
                    bool move = source.kind != TypeKind::LValueRef;
                    if (move || (qt_quals(canonical(s, source.a)) & kQualConst)) facts = facts_from_const(s, Entity{c0.a, c0.d}, facts);
                    if (facts & (move ? (kClassNonTrivialMove | kClassNonTrivialCopy) : (kClassNonTrivialCopy | kClassMoveNoCopy))) result = Answer::No;
                    u32 def = 0;
                    u32 env = 0;
                    MoveDeclared own = {};
                    if (result == Answer::No && move && !(facts & (kClassNonTrivialMove | kClassPolymorphic | kClassVirtualBases | kClassUnknown)) &&
                        ((facts & kClassDefaultedMove) || (move_declared(s, c0.a, c0.d, &own) && !own.no_move)) &&
                        !(qt_quals(canonical(s, source.kind == TypeKind::RValueRef ? source.a : types[1])) & kQualConst) && class_pattern(s, c0.a, c0.d, &def, &env, why)) {
                        // (By a move it defaults or is given, whatever copy it has.)
                        result = parts_taken(s, trait, def, env, true);
                    }
                    if (result == Answer::No && move && is_union && (facts & kClassDefaultedMove) && holds_what_never_moves(s, Entity{c0.a, c0.d}) &&
                        !(facts & (kClassNonTrivialCopy | kClassDeletedCopy | kClassMoveNoCopy | kClassCopyNonConst | kClassNonTrivialDtor | kClassDeletedDtor | kClassUnknown))) {
                        // (Its move defaulted, and deleted for a member's own: ignored, for the plain copy.)
                        result = Answer::Yes;
                    }
                    if (move && !(qt_quals(canonical(s, source.kind == TypeKind::RValueRef ? source.a : types[1])) & kQualConst) &&
                        declares_deleted_move(s, Entity{c0.a, c0.d}, false)) {
                        result = Answer::No;
                    }
                    if (move && result != Answer::No && tells_const_rvalue(s, Entity{c0.a, c0.d}, kNameConstructor)) {
                        // ("T(const T&&) = delete;" is chosen before the copy.)
                        Value one = {};
                        Why made_why = Why::None;
                        if (trait_value(s, Trait::IsConstructible, types, 2, &one, &made_why) && one.bits == 0) result = Answer::No;
                    }
                    if (facts & kClassNonTrivialDtor) result = Answer::No;
                    // (A copy that takes a non-const reference, "T(T&)", is of a non-const lvalue alone.)
                    if ((facts & kClassCopyNonConst) && !(facts & kClassMoveNoCopy) &&
                        (move ? !(facts & (kClassNonTrivialMove | kClassDefaultedMove)) : (qt_quals(source.a) & kQualConst) != 0)) {
                        result = Answer::No;
                    }
                    // (A copy it deletes, or a base's deleted copy that deletes its own: no copy
                    // at all, "struct is_odd : no_copy" of a function object that must not be copied.)
                    if (!move && (facts & kClassDeletedCopy) && !(facts & kClassUnknown)) result = Answer::No;
                    // The plain ones (nothing declared, nothing deleted, every member and base
                    // the same): trivial.
                    // (Not from an lvalue where it declares a move and no copy: that copy is deleted.)
                    u32 against = kClassUnknown | kClassNonTrivialCopy | kClassNonTrivialMove | kClassDeletedCopy | kClassDeletedDtor | kClassNonTrivialDtor;
                    // (From an lvalue the copy is chosen, never the move: a move constructor of its
                    // own beside a copy it defaults leaves that copy trivial, as of an iterator
                    // that is "T(T&&)" and "T(const T&) = default".)
                    if (source.kind == TypeKind::LValueRef) against = (against & ~kClassNonTrivialMove) | kClassMoveNoCopy;
                    // (Moved by a move constructor it defaults, its copy deleted: the move is the
                    // plain one where nothing else is in the way, "M(const M&) = delete; M(M&&) =
                    // default;" of a move-only type.)
                    if (move && (facts & kClassDefaultedMove)) against &= ~kClassDeletedCopy;
                    if (result != Answer::No && !(facts & against)) result = Answer::Yes;
                    if (result == Answer::Yes && declares_constructor_template(s, Entity{c0.a, c0.d})) {
                        // ("template <class A> C(A&&)" is preferred to the copy for an lvalue that is not const.)
                        const Expr given = expr_of_declared(s, types[1], false);
                        const OverloadResult r = given.type != 0 ? constructors_for(s, t0, &given, 1, false, false, true) : OverloadResult{};
                        if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0 && p->decls.data[p->decls.data[r.decl].parent].kind == DeclKind::FunctionTemplate) result = Answer::No;
                    }
                    if (result == Answer::Unknown || (result == Answer::Yes && !move && (facts & kClassCopyNonConst)) || (result == Answer::Yes && move && (facts & (kClassMoveNoCopy | kClassDefaultedMove)) == kClassMoveNoCopy)) {
                        // (Not made from it at all, by a constructor that is deleted or that its requires-clause refuses: so not trivially.)
                        Value one = {};
                        Why made_why = Why::None;
                        if (trait_value(s, Trait::IsConstructible, types, 2, &one, &made_why) && one.bits == 0) result = Answer::No;
                    }
                } else if (plain.kind != TypeKind::Record) {
                    // From a number or a pointer: by a constructor of the class that takes it,
                    // never one of the trivial three ("string from const char*").
                    result = Answer::No;
                }
            }
            break;
        }
        case Trait::IsAssignable:
        case Trait::IsNothrowAssignable:
        case Trait::IsTriviallyAssignable: {
            if (count != 2) break;
            if (trait == Trait::IsNothrowAssignable && defaulted_may_throw(s, is_ref ? c0.a : t0, types[1], kNameOperatorTok + static_cast<u32>(Tok::Equal))) {
                result = Answer::No;
                break;
            }
            if (trait == Trait::IsNothrowAssignable) result = defaulted_assignment_nothrow(s, types);
            if (result != Answer::Unknown) break;
            // Only an lvalue of a scalar type from a scalar is answered. (A lambda's closure is a class: no lvalue either.)
            const bool closure =
                c0.kind == TypeKind::Closure || (c0.kind == TypeKind::RValueRef && canonical_type(s, c0.a).kind == TypeKind::Closure);
            if (c0.kind != TypeKind::LValueRef && !closure) {
                if (c0.kind != TypeKind::Record && c0.kind != TypeKind::RValueRef) result = Answer::No;
                if (c0.kind == TypeKind::RValueRef) {
                    // (A number, a pointer or an enumeration that is not an lvalue is assigned
                    // to by nothing: the built-in assignment wants an lvalue, and no operator
                    // function is declared for these.)
                    TypeKind target_kind = type_of(s, canonical(s, c0.a)).kind;
                    if (target_kind == TypeKind::Builtin || target_kind == TypeKind::Pointer || target_kind == TypeKind::Enum ||
                        target_kind == TypeKind::MemberPointer || target_kind == TypeKind::Array || target_kind == TypeKind::Function) {
                        result = Answer::No;
                    }
                }
                if ((c0.kind == TypeKind::RValueRef || c0.kind == TypeKind::Record) && result != Answer::No && (qt_quals(c0.kind == TypeKind::Record ? canonical(s, t0) : canonical(s, c0.a)) & kQualVolatile)) {
                    // (A volatile object about to end, of a class with no operator= declared volatile:
                    // none can be called on it.)
                    const Type volatile_target = type_of(s, c0.kind == TypeKind::Record ? canonical(s, t0) : canonical(s, c0.a));
                    if (volatile_target.kind == TypeKind::Record && !has_volatile_member_function(s, volatile_target)) result = Answer::No;
                }
                if ((c0.kind == TypeKind::RValueRef || c0.kind == TypeKind::Record) && trait == Trait::IsAssignable && result != Answer::No) {
                    // An object about to end, of a class, from a number, a pointer or an object
                    // of an unrelated class ("*it = v" of an iterator whose operator* returns a
                    // proxy).
                    QualType target = c0.kind == TypeKind::Record ? canonical(s, t0) : canonical(s, c0.a);
                    QualType derived = 0;
                    bool rvalue = false;
                    if (type_of(s, target).kind == TypeKind::Record && !assigned_from(s, target & ~kQualMask, types[1], &derived, &rvalue)) {
                        result = assignable_from_scalar(s, target, types[1], true, why);
                        // (From an object of a class, whose conversion functions are not looked
                        // at: not "No".)
                        const Type from = canonical_type(s, types[1]);
                        const Type from_plain = from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef ? canonical_type(s, from.a) : from;
                        if (result == Answer::No && from_plain.kind == TypeKind::Record) result = Answer::Unknown;
                        if (result == Answer::Unknown) {
                            // (Else by the operator= overload resolution chooses: none from an
                            // unrelated class that converts to nothing it takes, or from a number
                            // that makes nothing it takes.)
                            Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
                            OverloadResult r = operands[0].type != 0 && operands[1].type != 0
                                                   ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false)
                                                   : OverloadResult{};
                            if (r.kind == Overload::None) result = Answer::No;
                            if (r.kind == Overload::Chosen && r.decl != 0) result = assignment_refused(s, r, operands[1], target) ? Answer::No : Answer::Yes;
                        }
                    } else if (type_of(s, target).kind == TypeKind::Record) {
                        // (From one of its class or a class derived from it: by the operator= it is
                        // given, as of a class object that is not an lvalue below. To a const one,
                        // only a const operator= of its own can be chosen.)
                        if (!(qt_quals(target) & kQualConst)) result = class_assignable(s, target & ~kQualMask, derived, rvalue, true, 0, false);
                        if (result == Answer::Unknown) {
                            // (Or by the operator= overload resolution chooses, one of its own:
                            // "const T& operator=(const T&) const" of a proxy.)
                            Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
                            OverloadResult r = operands[0].type != 0 && operands[1].type != 0
                                                   ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false)
                                                   : OverloadResult{};
                            if (r.kind == Overload::None) result = Answer::No;
                            if (r.kind == Overload::Chosen && r.decl != 0) result = assignment_refused(s, r, operands[1], target) ? Answer::No : Answer::Yes;
                        }
                    }
                }
                if (result == Answer::Unknown && trait == Trait::IsAssignable && (c0.kind == TypeKind::RValueRef || c0.kind == TypeKind::Record)) {
                    // (Not what cannot be assigned as an lvalue either, where no operator= is for what is about to end alone.)
                    const QualType target = c0.kind == TypeKind::Record ? canonical(s, t0) : canonical(s, c0.a);
                    const QualType lvalue[2] = {type_reference(s, target, false), types[1]};
                    Value one = {};
                    if (type_of(s, target).kind == TypeKind::Record && !assigned_when_ending(s, target & ~kQualMask, 0) &&
                        trait_value(s, trait, lvalue, 2, &one, why) && one.bits == 0)
                        result = Answer::No;
                }
                // (Whether it is trivial or throws, of a class object that is not an lvalue: as it
                // is for the object itself, which its operator= take as well, below.)
                bool xvalue_class = c0.kind == TypeKind::RValueRef && type_of(s, canonical(s, c0.a)).kind == TypeKind::Record;
                if (!((c0.kind == TypeKind::Record || xvalue_class) && (trait != Trait::IsAssignable || (qt_quals(t0) & kQualConst)) && result == Answer::Unknown)) break;
            }
            QualType target = c0.kind == TypeKind::LValueRef || c0.kind == TypeKind::RValueRef ? canonical(s, c0.a) : canonical(s, t0);
            const Type tt = type_of(s, target);
            if (tt.kind == TypeKind::Record) {
                // An object from one of its class, where the assignments are the plain ones.
                const Type from = canonical_type(s, types[1]);
                const Type from_plain = from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef ? canonical_type(s, from.a) : from;
                if (trait != Trait::IsAssignable && (from_plain.kind != TypeKind::Record || from_plain.a != tt.a || from_plain.d != tt.d)) {
                    result = assigned_from_another(s, trait, types, target & ~kQualMask);
                    if (result != Answer::Unknown) break;
                }
                // (A volatile object assigned, or one assigned from: by an operator= declared
                // volatile only, which the library's classes have none of; the plain ones and
                // the ones written take a const reference that a volatile object does not bind to.)
                if (((qt_quals(target) & kQualVolatile) || (from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef ? (qt_quals(canonical(s, from.a)) & kQualVolatile) : (qt_quals(canonical(s, types[1])) & kQualVolatile))) &&
                    from_plain.kind == TypeKind::Record && !has_volatile_member_function(s, tt)) {
                    result = Answer::No;
                    break;
                }
                if (qt_quals(target) & kQualConst) {
                    // (Trivially: never, an operator= that is const is one written.)
                    if (trait == Trait::IsTriviallyAssignable) {
                        result = Answer::No;
                        break;
                    }
                    if (from_plain.kind != TypeKind::Record && trait == Trait::IsAssignable) result = assignable_from_scalar(s, target, types[1], false, why);
                    if (from_plain.kind != TypeKind::Record && trait == Trait::IsNothrowAssignable && assignable_from_scalar(s, target, types[1], false, why) == Answer::No) result = Answer::No;
                    // (From an object of a class, to one whose only operator= are the ones it is
                    // given, which are not const: none takes it.)
                    bool declares = false;
                    bool can_move = false;
                    bool templates = false;
                    if (from_plain.kind == TypeKind::Record && assignment_members(s, target & ~kQualMask, &declares, &can_move, &templates) && !declares && !templates) {
                        result = Answer::No;
                    } else if (from_plain.kind == TypeKind::Record && trait != Trait::IsTriviallyAssignable && (declares || templates)) {
                        // (Else by the operator= overload resolution chooses, which only a const
                        // one can be: "const T& operator=(const T&) const" of a proxy, as
                        // std::indirectly_writable asks for. Without throwing where that one is
                        // declared noexcept.)
                        Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
                        OverloadResult r = operands[0].type != 0 && operands[1].type != 0
                                               ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false)
                                               : OverloadResult{};
                        if (r.kind == Overload::None || (r.kind == Overload::Chosen && r.decl != 0 && assignment_refused(s, r, operands[1], target))) result = Answer::No;
                        if (r.kind == Overload::Chosen && r.decl != 0 && trait == Trait::IsAssignable && result != Answer::No) result = Answer::Yes;
                        if (r.kind == Overload::Chosen && r.decl != 0 && trait == Trait::IsNothrowAssignable && result != Answer::No) {
                            const int no_throw = assigned_without_throwing(s, r, types[1]);
                            if (no_throw >= 0) result = answer(no_throw == 1);
                        }
                    }
                    break;
                }
                if (from_plain.kind == TypeKind::Record && (from_plain.a != tt.a || from_plain.d != tt.d)) {
                    // From a class derived from it: by the operator= chosen, or the one it is given.
                    QualType derived = 0;
                    bool rvalue = false;
                    if (trait == Trait::IsAssignable && assigned_from(s, target & ~kQualMask, types[1], &derived, &rvalue)) {
                        // (One that is const stays const: "const D&&" is moved by no "B& operator=(B&&)".)
                        const Type given = canonical_type(s, types[1]);
                        const bool refers = given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef;
                        const u32 fixed = qt_quals(canonical(s, refers ? given.a : types[1])) & kQualConst;
                        result = class_assignable(s, target & ~kQualMask, derived != 0 && rvalue ? derived | fixed : derived, rvalue, false, 0, false);
                    } else if (trait == Trait::IsAssignable) {
                        result = assignable_by_conversion(s, target & ~kQualMask, types[1]);
                    } else if (assigned_from(s, target & ~kQualMask, types[1], &derived, &rvalue)) {
                        // (Not assignable at all, "F = C" of a base that F is derived from: neither
                        // without throwing nor trivially; and not trivially where it is, by a
                        // constructor or a conversion.)
                        if (class_assignable(s, target & ~kQualMask, derived, rvalue, false, 0, false) == Answer::No) result = Answer::No;
                    } else if (assignable_by_conversion(s, target & ~kQualMask, types[1]) == Answer::No) {
                        result = Answer::No;
                    }
                    break;
                }
                if (from_plain.kind != TypeKind::Record) {
                    // From a number or a pointer: by an operator= the class declares that takes
                    // it, which is no plain assignment ("back_insert_iterator = 'c'").
                    if (trait == Trait::IsTriviallyAssignable) {
                        result = Answer::No;
                    } else if (trait == Trait::IsAssignable) {
                        result = assignable_from_scalar(s, target & ~kQualMask, types[1], false, why);
                        if (result == Answer::Unknown) {
                            // (Else by the operator= overload resolution chooses: none that takes a
                            // number, "vector<int>& = 1", whose constructor from a size is explicit.)
                            Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
                            OverloadResult r = operands[0].type != 0 && operands[1].type != 0
                                                   ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false)
                                                   : OverloadResult{};
                            if (r.kind == Overload::None) result = Answer::No;
                            if (r.kind == Overload::Chosen && r.decl != 0) result = assignment_refused(s, r, operands[1], target) ? Answer::No : Answer::Yes;
                        }
                    } else {
                        // Without throwing: by the operator= overload resolution chooses, as it is
                        // declared (std::string from "const char*", which may throw).
                        Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
                        OverloadResult r = operands[0].type != 0 && operands[1].type != 0
                                               ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false)
                                               : OverloadResult{};
                        if (r.kind == Overload::None) result = Answer::No;
                        if (r.kind == Overload::Chosen && r.decl != 0) {
                            if (assignment_refused(s, r, operands[1], target)) {
                                result = Answer::No;
                            } else if (const DeclSyntax* fx = syntax_or_null(s, r.decl); fx != nullptr && !(fx->extra & kSyntaxDefaulted)) {
                                const int no_throw = assigned_without_throwing(s, r, types[1]);
                                if (no_throw >= 0) result = answer(no_throw == 1);
                            }
                        }
                    }
                    break;
                }
                if (trait == Trait::IsTriviallyAssignable) {
                    // A class that declares no operator= with a base or member of the kind above: as
                    // the defaulted one it is given is, each base and member assigned in turn.
                    bool declares = false;
                    bool can_move = false;
                    bool templates = false;
                    Why layout_why = Why::None;
                    const RecordLayout* layout = layout_of(s, tt.a, tt.d, &layout_why);
                    if (layout != nullptr && assignment_members(s, target & ~kQualMask, &declares, &can_move, &templates) && !declares && !templates &&
                        !(layout->flags & kLayoutUnion)) {
                        bool special = false;
                        bool all = true;
                        bool refused = false;  // a base or member is certainly not assigned trivially
                        // (By its copy, from an rvalue too, where it is given no move assignment.)
                        MoveDeclared given = {};
                        const bool copies = from.kind == TypeKind::LValueRef || (move_declared(s, tt.a, tt.d, &given) && given.no_move);
                        for (u32 i = 0; i < layout->base_count + layout->field_count && all; ++i) {
                            QualType part = 0;
                            if (i < layout->base_count) {
                                const BasePlace bp = s->bases.data[layout->first_base + i];
                                const RecordLayout* bl = layout_of(s, bp.decl, bp.inst, &layout_why);
                                if (bl == nullptr || bp.is_virtual) {
                                    all = false;
                                    break;
                                }
                                part = type_record(s, tag_key(s, bl->name_decl != 0 ? bl->name_decl : bl->decl), bl->inst);
                            } else {
                                u32 field = s->field_decls.data[layout->first_field + (i - layout->base_count)];
                                if (s->p->decls.data[field].kind != DeclKind::Field) continue;
                                part = decl_type(s, field, layout->inst);
                                if (part == 0 || is_unresolved(s, part)) {
                                    all = false;
                                    break;
                                }
                                if (type_of(s, canonical(s, part)).kind != TypeKind::Record) continue;
                            }
                            QualType plain_part = canonical(s, part) & ~kQualMask;
                            QualType alone = 0;
                            if (assigned_by_base_alone(s, plain_part, &alone)) special = true;
                            QualType types2[2] = {type_reference(s, plain_part, false), copies ? type_reference(s, plain_part | kQualConst, false) : type_reference(s, plain_part, true)};
                            Value one = {};
                            // (By what the class may use of it: a base's protected one, or what makes the class a friend.)
                            const Type pc = type_of(s, plain_part);
                            const bool inside = (i < layout->base_count && base_lets_derived(s, plain_part, types2[1], true)) ||
                                                (pc.kind == TypeKind::Record && class_may_use(s, Entity{pc.a, pc.d}, layout->decl));
                            s->access_inside += inside ? 1 : 0;
                            bool told = trait_value(s, trait, types2, 2, &one, why);
                            s->access_inside -= inside ? 1 : 0;
                            if (!told || one.bits == 0) all = false;
                            if (told && one.bits == 0) refused = true;
                        }
                        if (refused) {
                            result = Answer::No;
                            break;
                        }
                        if (special) {
                            result = answer(all);
                            if (!all) result = Answer::Unknown;
                            break;
                        }
                    }
                }
                if (trait != Trait::IsAssignable) {
                    QualType base = 0;
                    if (assigned_by_base_alone(s, target & ~kQualMask, &base)) {
                        // (An object of the class given to its base: the base's own assignment.)
                        QualType to_base = type_reference(s, base, false);
                        QualType from_base = from.kind == TypeKind::LValueRef ? type_reference(s, base | kQualConst, false) : type_reference(s, base, true);
                        QualType pair_types[2] = {to_base, from_base};
                        Value one = {};
                        if (trait_value(s, trait, pair_types, 2, &one, why)) result = answer(one.bits != 0);
                        break;
                    }
                }
                if (trait == Trait::IsTriviallyAssignable && assignments_all_provided(s, target & ~kQualMask)) {
                    result = Answer::No;
                    break;
                }
                u32 facts = 0;
                if (!class_facts(s, tt.a, tt.d, &facts, why, 0)) break;
                u32 other = kClassUnknown | kClassNonTrivialCopyAssign | kClassNonTrivialMoveAssign | kClassDeletedCopyAssign;
                // (A move assignment it defaults is deleted where a base or member is not assigned
                // from an rvalue, one with a move constructor alone.)
                if (from.kind != TypeKind::LValueRef && (facts & kClassDefaultedMoveAssign) && (facts & (kClassDeletedCopy | kClassDeletedCopyAssign)) && !(facts & kClassUnknown) &&
                    from_plain.kind == TypeKind::Record && from_plain.a == tt.a && from_plain.d == tt.d && class_assignable(s, target & ~kQualMask, 0, true, false, 0, false) == Answer::No) {
                    result = Answer::No;
                    break;
                }
                // (From an rvalue, by a move assignment it defaults: its deleted copy is no matter.)
                if (from.kind != TypeKind::LValueRef && (facts & kClassDefaultedMoveAssign)) other &= ~kClassDeletedCopyAssign;
                // (From an lvalue the copy assignment is chosen, never the move, which is then not
                // in the way: "T& operator=(T&&)" beside "T& operator=(const T&) = default".)
                if (from.kind == TypeKind::LValueRef) other &= ~kClassNonTrivialMoveAssign;
                if (!(facts & (other | kClassReferenceOrConst))) result = Answer::Yes;
                // (A const or reference member, and no assignment of the class's own: none.)
                if ((facts & kClassReferenceOrConst) && !(facts & other & ~kClassDeletedCopyAssign)) {
                    // (Not where it declares an operator= of its own, a template: std::pair of
                    // references has them, and the one chosen decides.)
                    bool declares = false;
                    bool can_move = false;
                    bool templates = false;
                    if (!assignment_members(s, target & ~kQualMask, &declares, &can_move, &templates) || !(declares || templates)) result = Answer::No;
                }
                // (A move it declares and no copy assignment: that one is deleted, and takes an
                // lvalue of the class; an rvalue too where no move assignment is declared.)
                if (from_plain.kind == TypeKind::Record && (facts & (from.kind == TypeKind::LValueRef ? kClassMoveNoCopyAssign : kClassMoveCtorOnly))) result = Answer::No;
                // (A move assignment it declares "= delete": from an rvalue of itself that one is chosen.)
                if (from_plain.kind == TypeKind::Record && from.kind != TypeKind::LValueRef && from_plain.a == tt.a && from_plain.d == tt.d &&
                    !(qt_quals(canonical(s, from.kind == TypeKind::RValueRef ? from.a : types[1])) & kQualConst) && declares_deleted_move(s, Entity{tt.a, tt.d}, true))
                    result = Answer::No;
                if (trait == Trait::IsTriviallyAssignable && !(facts & kClassUnknown)) {
                    // Trivially: not where the assignment taken from it is not the plain one
                    // (std::vector's own move, which _Iter_move_cat asks about).
                    bool rvalue = from.kind != TypeKind::LValueRef;
                    const bool of_const = !rvalue && (qt_quals(canonical(s, from.a)) & kQualConst) != 0;
                    if ((of_const ? facts_assigned_const(s, Entity{tt.a, tt.d}, facts) : facts) & (rvalue ? kClassNonTrivialMoveAssign : kClassNonTrivialCopyAssign)) result = Answer::No;
                }
                // (From a non-const lvalue or a const rvalue of its class, which the plain copy and
                // move are not the exact match for: an operator= declared for it may be chosen,
                // "T& operator=(T&) = delete" beside "T& operator=(const T&)".)
                bool exact_source = from.kind == TypeKind::LValueRef ? (qt_quals(canonical(s, from.a)) & kQualConst) != 0 : (qt_quals(canonical(s, from.kind == TypeKind::RValueRef ? from.a : types[1])) & kQualConst) == 0;
                const bool usual_source = exact_source;
                exact_source = exact_source && (from.kind == TypeKind::LValueRef || !tells_const_rvalue(s, Entity{tt.a, tt.d}, kNameOperatorTok + static_cast<u32>(Tok::Equal)));
                bool declares_assign = false;
                bool assign_can_move = false;
                bool assign_templates = false;
                if (!exact_source && result != Answer::No &&
                    assignment_members(s, target & ~kQualMask, &declares_assign, &assign_can_move, &assign_templates) && (declares_assign || assign_templates)) {
                    Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
                    OverloadResult r = operands[0].type != 0 && operands[1].type != 0
                                           ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false)
                                           : OverloadResult{};
                    if (r.kind == Overload::Chosen && r.decl != 0 && chosen_unusable(s, r.decl, target)) result = Answer::No;
                    u32 def = 0;
                    u32 env = 0;
                    // (By a template, "template <class U> X& operator=(U&&)" for an rvalue where it declares no "X&&".)
                    // (Its own: a base's is no matter to the ones it is given.)
                    if (r.kind == Overload::Chosen && r.decl != 0 && result != Answer::No && trait != Trait::IsAssignable && assign_templates && class_pattern(s, tt.a, tt.d, &def, &env, why) &&
                        p->decls.data[p->decls.data[r.decl].parent].parent == def && declares_assign && p->decls.data[p->decls.data[r.decl].parent].kind == DeclKind::FunctionTemplate) {
                        const int no_throw = trait == Trait::IsNothrowAssignable ? assigned_without_throwing(s, r, types[1]) : 0;
                        if (no_throw >= 0) result = answer(no_throw == 1);
                    }
                    // (By one that takes an object that is not const, "X& operator=(X&)": the class's own, open to all.)
                    if (from.kind == TypeKind::LValueRef && r.kind == Overload::Chosen && r.decl != 0 && result == Answer::Unknown && class_pattern(s, tt.a, tt.d, &def, &env, why) &&
                        p->scopes.data[p->decls.data[r.decl].scope].owner == def && p->decls.data[r.decl].kind == DeclKind::Function) {
                        const Decl& own = p->decls.data[r.decl];
                        const u8 access = own.reserved & kDeclAccessMask;
                        const QualType type = decl_type(s, r.decl, r.inst);
                        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                        const Type first = ft.kind == TypeKind::Function && ft.c == 1 ? canonical_type(s, s->type_lists.data[ft.b]) : Type{};
                        const DeclSyntax* fx = syntax_or_null(s, r.decl);
                        if (fx != nullptr && access != kDeclPrivate && access != kDeclProtected && first.kind == TypeKind::Record &&
                            first.a == tt.a && first.d == tt.d) {
                            // (Or by value, "X& operator=(X)": the object is copied as what is not const is, by "X(X&)" or "template <class U>
                            // X(U&&)".)
                            const bool refused = assignment_refused(s, r, operands[1], operands[0].type);
                            const int no_throw = trait == Trait::IsNothrowAssignable && !refused ? assigned_without_throwing(s, r, types[1]) : -1;
                            result = refused || trait == Trait::IsTriviallyAssignable ? Answer::No
                                     : trait == Trait::IsAssignable                   ? Answer::Yes
                                     : no_throw >= 0                                  ? answer(no_throw == 1)
                                                                                      : Answer::Unknown;
                        }
                        if (fx != nullptr && access != kDeclPrivate && access != kDeclProtected && first.kind == TypeKind::LValueRef && !(qt_quals(canonical(s, first.a)) & kQualConst)) {
                            const int no_throw = trait == Trait::IsNothrowAssignable ? nothrow_in(s, r.decl, r.inst) : -1;
                            if (!(fx->extra & kSyntaxDefaulted)) {
                                result = trait == Trait::IsAssignable ? Answer::Yes : trait == Trait::IsTriviallyAssignable ? Answer::No : no_throw >= 0 ? answer(no_throw == 1) : Answer::Unknown;
                            } else if (trait == Trait::IsTriviallyAssignable && (facts & (kClassPolymorphic | kClassVirtualBases))) {
                                result = Answer::No;
                            } else if (no_throw == 1 || (no_throw == 0 && noexcept_condition(s, r.decl) != 0)) {
                                result = answer(no_throw == 1);
                            } else if (!(p->decls.data[def].flags & kDeclUnion) && noexcept_condition(s, r.decl) == 0) {
                                result = parts_taken(s, trait, def, env, false, true);
                            }
                        }
                    }
                }
                // (A const object about to end is not taken by the move assignment: by the copy or a template, as overload resolution chooses.)
                if (result == Answer::Unknown && trait == Trait::IsAssignable && from.kind != TypeKind::LValueRef && from_plain.kind == TypeKind::Record &&
                    (qt_quals(canonical(s, from.kind == TypeKind::RValueRef ? from.a : types[1])) & kQualConst)) {
                    const Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
                    const OverloadResult r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
                    if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0) {
                        result = answer(!assignment_refused(s, r, operands[1], operands[0].type));
                        // (By the copy it defaults, which may be deleted for what it holds.)
                        const DeclSyntax* fx = syntax_or_null(s, r.decl);
                        if (result == Answer::Yes && fx != nullptr && (fx->extra & kSyntaxDefaulted) && from_plain.a == tt.a && from_plain.d == tt.d) {
                            const QualType copied[2] = {types[0], type_reference(s, target | kQualConst, false)};
                            Value one = {};
                            Why copy_why = Why::None;
                            if (trait_value(s, trait, copied, 2, &one, &copy_why) && one.bits == 0) result = Answer::No;
                        }
                    }
                }
                // An assignment of its own, or one it is given that is not the plain one: by
                // the one chosen, or the members and bases it assigns.
                // (Not of the "C& operator=(C&)" it is given where a base or member takes no const object, which that does not look at.)
                if (result == Answer::Unknown && trait == Trait::IsAssignable &&
                    !(from.kind == TypeKind::LValueRef && !(qt_quals(canonical(s, from.a)) & kQualConst) && copy_assigned_from_non_const(s, Entity{tt.a, tt.d}, 0))) {
                    result = class_assignable(s, target & ~kQualMask, 0, from.kind != TypeKind::LValueRef, false, 0, false);
                }
                // (Nothrow: by the operator= overload resolution chooses, where that is one the
                // class wrote, and whether it is declared noexcept: "N& operator=(const N&)
                // noexcept" of a class with no move, which std::swap asks about.)
                if (result == Answer::Unknown && trait == Trait::IsNothrowAssignable && from_plain.kind == TypeKind::Record && from_plain.a == tt.a && from_plain.d == tt.d &&
                    // (A deleted copy is no matter to an rvalue: its move may be given.)
                    !(facts & (kClassUnknown | (from.kind == TypeKind::LValueRef ? kClassDeletedCopy | kClassDeletedCopyAssign : 0u)))) {
                    // (One that declares a destructor or a constructor that copies is given none that moves.)
                    MoveDeclared declared = {};
                    const bool copies = move_declared(s, tt.a, tt.d, &declared) && declared.no_move;
                    result = given_assignment_nothrow(s, tt, target, from.kind != TypeKind::LValueRef && !copies, why);
                }
                if (result == Answer::Unknown && trait == Trait::IsNothrowAssignable) {
                    QualType source_base = 0;
                    Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
                    OverloadResult r = operands[0].type != 0 && operands[1].type != 0
                                           ? resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false)
                                           : OverloadResult{};
                    const DeclSyntax* fx = r.kind == Overload::Chosen && r.decl != 0 ? syntax_or_null(s, r.decl) : nullptr;
                    // (An object of its own kind to a class that declares none: the one it is given, not the base's that is found.)
                    const bool itself = from_plain.kind == TypeKind::Record && from_plain.a == tt.a && from_plain.d == tt.d;
                    const u32 owner = fx != nullptr ? s->p->scopes.data[s->p->decls.data[r.decl].scope].owner : 0;
                    const bool given = itself && owner != 0 && tag_key(s, owner) != tag_key(s, tt.a) && !assigned_by_base_alone(s, target & ~kQualMask, &source_base);
                    if (fx != nullptr && !given && !(fx->extra & (kSyntaxDeleted | kSyntaxDefaulted))) {
                        const int no_throw = assigned_without_throwing(s, r, types[1]);
                        if (no_throw >= 0) result = answer(no_throw == 1);
                    }
                }
                if (trait != Trait::IsAssignable && result == Answer::Unknown && usual_source && from_plain.kind == TypeKind::Record && from_plain.a == tt.a && from_plain.d == tt.d && !(qt_quals(target) & kQualConst)) {
                    result = own_assignment(s, trait, target & ~kQualMask, from.kind != TypeKind::LValueRef);
                }
                if (trait != Trait::IsAssignable && result != Answer::No) {
                    // (Not at all, by an operator= that is deleted or private: so neither trivially nor without throwing.)
                    Value one = {};
                    Why assign_why = Why::None;
                    if (trait_value(s, Trait::IsAssignable, types, 2, &one, &assign_why) && one.bits == 0) result = Answer::No;
                }
                break;
            }
            if (qt_quals(target) & kQualConst) {
                result = Answer::No;
                break;
            }
            const Type source = canonical_type(s, types[1]);
            if (tt.kind == TypeKind::Closure) {
                // A lambda's closure from one of its own: by the copy and move assignment it is
                // given, which are defaulted (trivial, not throwing) where it captures nothing,
                // and deleted where it captures, [expr.prim.lambda.closure]/13.
                const Type plain = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? canonical_type(s, source.a) : source;
                if ((plain.kind == TypeKind::Closure && plain.a == tt.a && plain.b == tt.b && plain.d == tt.d) ||
                    (plain.kind == TypeKind::Record && closure_is_base(s, plain, target) == 1)) {
                    // (Nor from a volatile one.)
                    const QualType object = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? source.a : types[1];
                    result = answer(lambda_captures_nothing(s, tt.a) && (qt_quals(canonical(s, object)) & kQualVolatile) == 0);
                    break;
                }
            }
            const Type plain = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef ? canonical_type(s, source.a) : source;
            // (From an object of a class: as it converts, by a conversion function of its own.)
            result = converts(s, types[1], target & ~kQualMask, why);
            if ((plain.kind == TypeKind::Record || plain.kind == TypeKind::Closure) && trait == Trait::IsTriviallyAssignable && result == Answer::Yes)
                result = Answer::No;
            if (plain.kind == TypeKind::Record && trait == Trait::IsNothrowAssignable && result == Answer::Yes) {
                const int no_throw = taken_without_throwing(s, target & ~kQualMask, types[1]);
                result = no_throw < 0 ? Answer::Unknown : answer(no_throw == 1);
            }
            break;
        }
        case Trait::IsTriviallyEqualityComparable: {
            // Whether "a == b" compares the bytes, as clang's builtin answers it (MSVC's
            // std::equal asks, for memcmp): integers and pointers yes; floating point (-0.0,
            // NaN) and enums (which may have an operator== of their own) no; a class that declares
            // no operator== no.
            if (count != 1) break;
            const Type c = canonical_type(s, types[0]);
            if (c.kind == TypeKind::Array || c.kind == TypeKind::Closure) {
                result = Answer::No;
            } else if (c.kind == TypeKind::Builtin) {
                result = answer(c.builtin != Builtin::Void && c.builtin != Builtin::NullPtr && !is_floating(c.builtin));
            } else if (c.kind == TypeKind::Pointer) {
                result = Answer::Yes;
            } else if (c.kind == TypeKind::MemberPointer) {
                // (As its object representation is unique: not one with padding.)
                i64 bits = unique_bits(s, types[0], why, 0);
                if (bits > 0) result = Answer::Yes;
                if (bits == -1) result = Answer::No;
            } else if (c.kind == TypeKind::Enum || c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef || c.kind == TypeKind::Function) {
                result = Answer::No;
            } else if (c.kind == TypeKind::Record) {
                // A class: where its operator== is defaulted, all the way down, and its value is
                // all of its bytes (not of an empty class, whose one byte is none of its value;
                // trivially copyable or not), as clang has it.
                Answer equality = defaulted_equality(s, types[0], 0);
                if (equality == Answer::No) result = Answer::No;
                if (equality == Answer::Yes) {
                    i64 bits = unique_bits(s, types[0], why, 0, true);
                    if (bits > 0) result = Answer::Yes;
                    if (bits == -1 || bits == 0) result = Answer::No;
                }
            }
            break;
        }
        case Trait::IsTriviallyRelocatable: {
            // As clang has it for this target: a class that a call would be given in registers but for its size. Its copy is trivial and not deleted,
            // and so is its destructor, or it takes no more than 8 bytes.
            if (count != 1) break;
            const Type element = element_type(s, types[0], &q0);
            if (element.kind == TypeKind::Closure) {
                // (Of an array: of each of them.)
                QualType one = t0;
                while (type_of(s, one).kind == TypeKind::Array) one = canonical(s, type_of(s, one).a);
                result = class_trait(s, Trait::HasTrivialCopy, one, why);
                break;
            }
            if (element.kind != TypeKind::Record) {
                result = answer(!is_ref && !is_void && element.kind != TypeKind::Function);
                break;
            }
            u32 facts = 0;
            if (!class_facts(s, element.a, element.d, &facts, why, 0)) break;
            u64 size = 0;
            u32 align = 0;
            if (facts & (kClassNonTrivialCopy | kClassDeletedCopy | kClassMoveNoCopy)) {
                result = Answer::No;
            } else if (facts & (kClassNonTrivialDtor | kClassDeletedDtor)) {
                if (sema_size_align(s, type_record(s, element.a, element.d), &size, &align, why)) result = answer(size <= 8);
            } else if (!(facts & kClassUnknown)) {
                result = Answer::Yes;
            }
            break;
        }
        case Trait::HasUniqueObjectRepresentations: {
            if (count != 1) break;
            i64 bits = unique_bits(s, types[0], why, 0);
            // (Not of an empty class: its one byte is no part of its value.)
            if (bits > 0) result = Answer::Yes;
            if (bits == -1 || bits == 0) result = Answer::No;
            break;
        }
        case Trait::IsAggregate: {
            // An array, or a class with no constructor declared, nothing virtual, and no
            // private or protected member or base, nor a virtual one ([dcl.init.aggr]/1).
            const Type whole = canonical_type(s, types[0]);
            if (whole.kind == TypeKind::Array) {
                result = Answer::Yes;
                break;
            }
            if (whole.kind == TypeKind::Unresolved) break;
            if (whole.kind != TypeKind::Record) {
                result = answer(whole.kind == TypeKind::Vector);
                break;
            }
            u32 facts = 0;
            if (!class_facts(s, whole.a, whole.d, &facts, why, 0) || (facts & kClassUnknown)) break;
            if ((facts & (kClassPolymorphic | kClassVirtualBases)) || ((facts & kClassUserCtor) && !(s->p->before_cxx20 && constructors_keep_aggregate(s, whole.a, whole.d, why)))) {
                result = Answer::No;
                break;
            }
            u32 def = 0;
            u32 env = 0;
            const BaseSpec* bases = nullptr;
            u32 base_count = 0;
            Why layout_why = Why::None;
            const RecordLayout* layout = layout_of(s, whole.a, whole.d, &layout_why);
            if (layout == nullptr || !class_pattern(s, whole.a, whole.d, &def, &env, why) || !class_bases(s, def, env, &bases, &base_count, why)) break;
            bool hidden = base_count != 0 && class_inherits_constructors(s, def);
            for (u32 i = 0; i < base_count; ++i) hidden = hidden || bases[i].is_virtual || bases[i].access != kBaseSpecPublic;
            for (u32 i = 0; i < layout->field_count; ++i) {
                const Decl& fd = s->p->decls.data[s->field_decls.data[layout->first_field + i]];
                const u8 access = fd.reserved & kDeclAccessMask;
                // (An unnamed bit-field is no member.)
                if ((access == kDeclPrivate || access == kDeclProtected) && !(fd.kind == DeclKind::Field && fd.name == 0)) hidden = true;
            }
            result = answer(!hidden);
            break;
        }
        case Trait::ReferenceConstructsFromTemporary:
        case Trait::ReferenceConvertsFromTemporary:
        case Trait::ReferenceBindsToTemporary: {
            // Whether a reference made from a types[1] binds to a temporary object, not to the
            // argument itself ([meta.unary.prop]): no where it is not a reference or is not made.
            if (count != 2) break;
            if (!is_ref) {
                result = Answer::No;
                break;
            }
            const Type source = canonical_type(s, types[1]);
            // (A function is an lvalue, as what std::declval gives for one is.)
            const bool function = source.kind == TypeKind::Function;
            const bool glvalue = source.kind == TypeKind::LValueRef || source.kind == TypeKind::RValueRef || function;
            const QualType object = function || !glvalue ? types[1] : source.a;
            const Type from = canonical_type(s, object);
            // (A value of a type that is no class has no qualifiers of its own, [expr.type]/2: "const int&&" binds to a "volatile int" given.)
            const bool plain_value = !glvalue && from.kind != TypeKind::Record && from.kind != TypeKind::Array;
            const QualType given = plain_value ? canonical(s, types[1]) & ~kQualMask : types[1];
            Answer made = converts(s, given, types[0], why);
            const bool constructs = trait != Trait::ReferenceConvertsFromTemporary;
            // (clang's older __reference_binds_to_temporary: whether the value is converted to another first, not where it is a prvalue itself.)
            const bool itself = !glvalue && trait != Trait::ReferenceBindsToTemporary;
            if (made == Answer::No && from.kind == TypeKind::Record && constructs) {
                // (An explicit conversion function may still make it, where it is not made at all.)
                Value made_at_all = {};
                if (!trait_value(s, Trait::IsConstructible, types, 2, &made_at_all, why)) break;
                if (made_at_all.bits != 0) made = Answer::Yes;
            }
            if (made != Answer::Yes) {
                result = made;
                break;
            }
            const Type to = canonical_type(s, c0.a);
            const QualType from_plain = canonical(s, object) & ~kQualMask;
            const QualType to_plain = canonical(s, c0.a) & ~kQualMask;
            bool derived = false;
            if (from_plain == to_plain) {
                // (A prvalue: the reference binds to the object it materializes. Not to a lambda's with a qualifier that the reference's has not.)
                result = answer(itself && (from.kind != TypeKind::Closure || (qt_quals(canonical(s, object)) & ~qt_quals(canonical(s, c0.a))) == 0));
            } else if (from.kind == TypeKind::Array && to.kind == TypeKind::Array) {
                // (An array for one of unknown bound, "const int(&)[]" to an int[3]: the array itself.)
                result = answer(itself);
            } else if (from.kind == TypeKind::Record && to.kind == TypeKind::Record &&
                       is_base_of(s, Entity{to.a, to.d}, Entity{from.a, from.d}, &derived, why, 0) && derived) {
                // To a base of the argument's class: bound to the argument's base part.
                result = answer(itself);
            } else if (from.kind == TypeKind::Record) {
                Expr value = expr_of_declared(s, canonical(s, object), false);
                value.category = source.kind == TypeKind::LValueRef ? kLvalue : kXvalue;
                const int temporary = value.type != 0 ? reference_from_temporary(s, value, types[0], constructs) : -1;
                if (temporary >= 0) result = answer(temporary != 0);
            } else {
                // Converted from one type to another: the reference binds to what was made.
                result = Answer::Yes;
            }
            break;
        }
        // (__is_bitwise_cloneable, as clang has it: any object memcpy can copy, one with a vptr too,
        // so whether its type is complete. A reference is, and an array of unknown bound of what is.)
        case Trait::IsCompleteType:
        case Trait::IsBitwiseCloneable: {
            const Type element = element_type(s, t0, &q0);
            const bool cloned = trait == Trait::IsBitwiseCloneable;
            if (cloned && is_ref) {
                result = Answer::Yes;
            } else if (is_void || (!cloned && c0.kind == TypeKind::Array && (c0.flags & kTypeIncomplete))) {
                result = Answer::No;
            } else if (element.kind != TypeKind::Record) {
                result = Answer::Yes;
            } else {
                u32 def = 0;
                u32 env = 0;
                Why pattern_why = Why::None;
                bool defined = class_pattern(s, element.a, element.d, &def, &env, &pattern_why) && p->decls.data[def].kind == DeclKind::Class;
                if (defined || pattern_why == Why::Incomplete) result = answer(defined);
            }
            break;
        }
        case Trait::IsReferenceable:
            // (Whatever a reference can be made to: not void, nor a member function's type, "void() const".)
            result = answer(!is_void && !(c0.kind == TypeKind::Function && (c0.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue))));
            break;
        case Trait::IsInterfaceClass: result = Answer::No; break;  // (C++/CLI's "interface class", which there is none of here: not "__interface".)
        case Trait::HasTrivialMoveConstructor:
        case Trait::HasTrivialMoveAssign: {
            result = class_trait(s, trait, types[0], why);
            const Type element = element_type(s, t0, &q0);
            if (is_ref || element.kind != TypeKind::Record) break;
            QualType cls = type_record(s, element.a, element.d);
            bool assigns = trait == Trait::HasTrivialMoveAssign;
            QualType operands[2] = {assigns ? type_reference(s, cls, false) : cls, type_reference(s, cls, true)};
            Value one = {};
            ++s->access_inside;
            bool known = trait_value(s, assigns ? Trait::IsTriviallyAssignable : Trait::IsTriviallyConstructible, operands, 2, &one, why);
            --s->access_inside;
            result = known ? answer(one.bits != 0) : Answer::Unknown;
            break;
        }
        case Trait::HasNothrowConstructor:
        case Trait::HasNothrowCopy:
        case Trait::HasNothrowAssign: {
            // (The old spelling of three questions that ask of the class's own function whether it may throw,
            // whatever its access is: a trivial one does not.)
            bool assigns = trait == Trait::HasNothrowAssign;
            Trait trivially = assigns ? Trait::HasTrivialAssign : trait == Trait::HasNothrowCopy ? Trait::HasTrivialCopy : Trait::HasTrivialConstructor;
            result = class_trait(s, trivially, types[0], why);
            const Type element = element_type(s, t0, &q0);
            if (element.kind == TypeKind::Closure && !is_ref && c0.kind != TypeKind::Array && trait == Trait::HasNothrowCopy &&
                result == Answer::No) {
                result = answer((closure_facts(s, type_closure(s, element.a, element.d, element.b), 0) & kClassThrowingCopy) == 0);
            }
            if (result == Answer::Yes || is_ref || element.kind != TypeKind::Record) break;
            // (Of an array of classes, only the constructor is asked about.)
            if ((assigns && (q0 & kQualConst)) || (trait != Trait::HasNothrowConstructor && c0.kind == TypeKind::Array)) break;
            if (trait != Trait::HasNothrowConstructor) {
                const int own = declared_copies_quiet(s, Entity{element.a, element.d}, assigns);
                if (own >= 0) {
                    result = answer(own == 1);
                    break;
                }
            }
            QualType cls = type_record(s, element.a, element.d);
            QualType from = type_reference(s, cls | kQualConst, false);
            QualType operands[2] = {assigns ? type_reference(s, cls, false) : cls, from};
            Value one = {};
            ++s->access_inside;
            if (assigns && own_assignment_quiet(s, operands)) {
                --s->access_inside;
                result = Answer::Yes;
                break;
            }
            u32 facts = 0;
            if (!assigns && class_facts(s, element.a, element.d, &facts, why, 0) && (facts & kClassThrowingDtor)) {
                // (The question above asks of the destructor too.)
                const Expr given = expr_of_declared(s, from, false);
                const OverloadResult r = constructors_for(s, cls, &given, trait == Trait::HasNothrowCopy ? 1 : 0, false, false, true);
                if (r.kind == Overload::Chosen && r.decl != 0 && nothrow_in(s, r.decl, r.inst) == 1) result = Answer::Yes;
                --s->access_inside;
                break;
            }
            bool known = trait_value(s, assigns ? Trait::IsNothrowAssignable : Trait::IsNothrowConstructible, operands, trait == Trait::HasNothrowConstructor ? 1 : 2, &one, why);
            --s->access_inside;
            result = known ? answer(one.bits != 0) : Answer::Unknown;
            break;
        }
        case Trait::IsLiteral: {
            if (count != 1) break;
            result = class_trait(s, trait, types[0], why);
            const Type element = element_type(s, t0, &q0);
            if (element.kind == TypeKind::Closure && !is_ref) {
                // (A lambda's closure: where each object it holds a copy of is of a literal type.)
                QualType held[16] = {};
                u32 held_count = 0;
                const QualType closure = type_closure(s, element.a, element.d, element.b);
                if (lambda_captures_nothing(s, element.a) || !body_closure_copies(s, closure, held, 16, &held_count)) break;
                for (u32 i = 0; i < held_count; ++i) {
                    Value one = {};
                    if (!trait_value(s, Trait::IsLiteral, &held[i], 1, &one, why)) result = Answer::Unknown;
                    else if (one.bits == 0) result = Answer::No;
                    if (result != Answer::Yes) break;
                }
                break;
            }
            if (result != Answer::Unknown || element.kind != TypeKind::Record || is_ref) break;
            // A class: an aggregate that is trivially destroyed and whose bases and members are
            // literal types. (Others, with a constructor that is constexpr, are not judged.)
            QualType cls = type_record(s, element.a, element.d);
            Value aggregate = {};
            const bool told = trait_value(s, Trait::IsAggregate, &cls, 1, &aggregate, why);
            const bool is_aggregate = told && aggregate.bits != 0;
            u32 facts = 0;
            if (!class_facts(s, element.a, element.d, &facts, why, 0) || (facts & kClassUnknown)) break;
            // (A destructor that is trivial or constexpr, and a constructor that is constexpr and no copy or move: the library's
            // std::string and std::pair. A default constructor that is trivial does too, deleted or not.)
            const Entity self = {element.a, element.d};
            const Answer ends = constexpr_end(s, self, 0);
            if (ends != Answer::Yes) {
                result = ends;
                break;
            }
            const bool trivial_default = !(facts & kClassNonTrivialDefault) && (!(facts & kClassUserCtor) || (facts & kClassDefaultCtor) ||
                                                                                inherits_given_default(s, element.a, element.d));
            if (!is_aggregate && !trivial_default) {
                Answer made = constexpr_constructor(s, self);
                if (made == Answer::No) made = constexpr_default(s, self, 0);
                if (made != Answer::Yes) {
                    result = told ? made : Answer::Unknown;
                    break;
                }
            }
            Why layout_why = Why::None;
            const RecordLayout* layout = layout_of(s, element.a, element.d, &layout_why);
            if (layout == nullptr) break;
            bool all = true;
            for (u32 i = 0; i < layout->base_count && all; ++i) {
                const BasePlace base = s->bases.data[layout->first_base + i];
                Why base_why = Why::None;
                const RecordLayout* base_layout = base.decl != 0 ? layout_of(s, base.decl, base.inst, &base_why) : nullptr;
                if (base_layout == nullptr && base.decl != 0) {
                    all = false;
                    break;
                }
                QualType base_type = base.decl == 0 ? base.inst : type_record(s, tag_key(s, base_layout->name_decl != 0 ? base_layout->name_decl : base_layout->decl), base_layout->inst);
                Value one = {};
                all = trait_value(s, Trait::IsLiteral, &base_type, 1, &one, why);
                if (all && one.bits == 0) {
                    all = false;
                    result = Answer::No;
                }
            }
            // (Of a union's members one is enough. None that is volatile counts.)
            const bool of_union = (layout->flags & kLayoutUnion) != 0;
            bool some = false;
            for (u32 i = 0; i < layout->field_count && all; ++i) {
                u32 field = s->field_decls.data[layout->first_field + i];
                QualType member = p->decls.data[field].kind == DeclKind::Field ? decl_type(s, field, layout->inst) : type_record(s, tag_key(s, field), layout->inst);
                if (member == 0 || is_unresolved(s, member)) {
                    all = false;
                    break;
                }
                Value one = {};
                all = trait_value(s, Trait::IsLiteral, &member, 1, &one, why);
                u32 quals = 0;
                element_type(s, member, &quals);
                const bool literal = one.bits != 0 && !(quals & kQualVolatile);
                some = some || (all && literal);
                if (all && !literal && !of_union) {
                    all = false;
                    result = Answer::No;
                }
            }
            if (all) result = answer(!of_union || some || layout->field_count == 0);
            break;
        }
        default:
            if (count == 1) result = class_trait(s, trait, types[0], why);
            break;
    }
    if ((trait == Trait::IsConstructible || trait == Trait::IsNothrowConstructible) && count == 2 && result != Answer::No && converted_by_unusable(s, types[1], types[0], true)) {
        result = Answer::No;
    }
    if (trait == Trait::IsAssignable && count == 2 && result == Answer::Unknown) {
        // (Not told in a simpler way: by the assignment chosen among those the class declares, is given or brings in.)
        const Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
        if (operands[0].type != 0 && operands[1].type != 0 && canonical_type(s, operands[0].type).kind == TypeKind::Record) {
            AssignmentTold told = AssignmentTold::Nothing;
            OverloadResult r = assignment_with_implicit(s, operands, s->access_inside == 0, &told);
            if (told == AssignmentTold::Nothing) {
                // (A class that declares its copy assignment is given none.)
                const Type cls = canonical_type(s, operands[0].type);
                OwnSpecials own = {};
                if (own_specials(s, Entity{cls.a, cls.d}, &own) && own.copy[1] != Special::NotDeclared &&
                    !class_uses_base_assignment(s, canonical(s, operands[0].type) & ~kQualMask)) {
                    r = resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
                    if (r.kind == Overload::Chosen) told = AssignmentTold::All;
                }
            }
            if (told == AssignmentTold::All && (r.kind == Overload::None || r.surely_ambiguous)) result = Answer::No;
            if (told == AssignmentTold::All && r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0)
                result = answer(!assignment_refused(s, r, operands[1], operands[0].type));
            // (By one it is given: as each base and member is assigned.)
            const Type cls = canonical_type(s, operands[0].type);
            u32 def = 0;
            u32 env = 0;
            if (result == Answer::Unknown && told != AssignmentTold::Nothing && r.kind == Overload::Chosen &&
                (r.implicit == kImplicitCopy || r.implicit == kImplicitMove) &&
                (canonical(s, r.value.type) & ~kQualMask) == (canonical(s, operands[0].type) & ~kQualMask) &&
                class_pattern(s, cls.a, cls.d, &def, &env, why) && !(s->p->decls.data[def].flags & kDeclUnion)) {
                const bool moved = r.implicit == kImplicitMove;
                result = parts_taken(s, trait, def, env, moved, !moved && copy_assigned_from_non_const(s, Entity{cls.a, cls.d}, 0));
            }
        }
    }
    if ((trait == Trait::IsAssignable || trait == Trait::IsNothrowAssignable) && count == 2 && result != Answer::No) {
        // (By an operator= whose argument a deleted constructor or conversion function, or one that is not public, would make.)
        const Expr operands[2] = {expr_of_declared(s, types[0], false), expr_of_declared(s, types[1], false)};
        const Type to = canonical_type(s, operands[0].type);
        const Type from = canonical_type(s, operands[1].type);
        if (operands[1].type != 0 && to.kind == TypeKind::Record && !(from.kind == TypeKind::Record && from.a == to.a && from.d == to.d)) {
            AssignmentTold told = AssignmentTold::Nothing;
            const bool doubtful = from.kind == TypeKind::Record && bases_doubtful(s, Entity{from.a, from.d});
            const OverloadResult weighed = doubtful ? assignment_with_implicit(s, operands, false, &told) : OverloadResult{};
            const bool copies = told == AssignmentTold::All && weighed.kind == Overload::Chosen && weighed.implicit != kImplicitNone;
            OverloadResult r = copies ? weighed : resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
            // (A base's own is hidden by those the class is given.)
            if (r.kind == Overload::Chosen && r.decl != 0 && !copies) {
                u32 def = 0;
                u32 env = 0;
                Why unknown = Why::None;
                if (class_pattern(s, to.a, to.d, &def, &env, &unknown) && s->p->scopes.data[s->p->decls.data[r.decl].scope].owner != def &&
                    !class_uses_base_assignment(s, canonical(s, operands[0].type) & ~kQualMask))
                    r = {};
            }
            if (r.kind == Overload::Chosen && (r.deleted_arg || (r.hidden_maker != 0 && s->access_inside == 0))) result = Answer::No;
            // (Or by a copy declared "= default" that is deleted, given an object of a derived class or one made for it.)
            if (r.kind == Overload::Chosen && r.decl != 0 && declared_default(s, r.decl) && assignment_refused(s, r, operands[1], operands[0].type))
                result = Answer::No;
            // (Or by one that takes it for a base of it that is private, or in it twice.)
            const QualType declared = r.kind == Overload::Chosen && r.decl != 0 && r.implicit == kImplicitNone ? decl_type(s, r.decl, r.inst) : 0;
            const Type ft = declared != 0 && !is_unresolved(s, declared) ? canonical_type(s, declared) : Type{};
            const bool given = r.kind == Overload::Chosen && r.implicit != kImplicitNone;
            const QualType taken = given ? type_reference(s, (canonical(s, operands[0].type) & ~kQualMask) | kQualConst, false) : ft.kind == TypeKind::Function && ft.c == 1 ? s->type_lists.data[ft.b] : 0;
            Entity derived = {};
            Entity base = {};
            if (base_given(s, operands[1], taken, false, &derived, &base) && base_barred_here(s, derived, base)) result = Answer::No;
            // (Or, where the class declares none, that takes an object no conversion makes of the value.)
            bool declares = false;
            bool can_move = false;
            bool templates = false;
            Why made_why = Why::None;
            const QualType self = canonical(s, operands[0].type) & ~kQualMask;
            if (result == Answer::Yes && assignment_members(s, self, &declares, &can_move, &templates) && !declares && !templates &&
                r.kind != Overload::Chosen && !(from.kind == TypeKind::Record && derived_from(s, from, to)) &&
                converts(s, types[1], self, &made_why) == Answer::No) {
                result = Answer::No;
            }
        }
    }
    if ((trait == Trait::IsConstructible || trait == Trait::IsNothrowConstructible || trait == Trait::IsTriviallyConstructible) && count >= 2 && count <= 9 && result != Answer::No && c0.kind == TypeKind::Record) {
        // (By a constructor that takes some value for a base of it that is private, or in it twice, or converts it by a function that is not public.)
        Expr values[8] = {};
        bool typed = true;
        bool doubtful = false;
        for (u32 i = 1; i < count && typed; ++i) {
            values[i - 1] = expr_of_declared(s, types[i], false);
            typed = values[i - 1].type != 0 && !is_unresolved(s, values[i - 1].type);
            Type given = typed ? canonical_type(s, values[i - 1].type) : Type{};
            if (given.kind == TypeKind::Pointer) given = canonical_type(s, given.a);
            doubtful = doubtful || given.kind == TypeKind::MemberPointer ||
                       (given.kind == TypeKind::Record && (bases_doubtful(s, Entity{given.a, given.d}) || declares_conversion(s, given)));
        }
        if (typed && doubtful) {
            const OverloadResult r = constructors_for(s, t0 & ~kQualMask, values, count - 1, false, false, true);
            if (r.kind == Overload::Chosen && r.base_from.decl != 0 && base_barred_here(s, r.base_from, r.base_to)) result = Answer::No;
            if (r.kind == Overload::Chosen && r.hidden_maker != 0 && s->access_inside == 0) result = Answer::No;
        }
    }
    if ((trait == Trait::IsNothrowConstructible || trait == Trait::IsTriviallyConstructible) && count == 2 && result == Answer::Unknown) {
        result = made_of_another_class(s, trait, types);
    }
    if ((result == Answer::Unknown || (result == Answer::Yes && trait == Trait::IsNothrowAssignable)) && count >= 1) {
        // (What cannot be done at all is done neither trivially nor without throwing.)
        const Trait at_all = trait == Trait::IsTriviallyConstructible || trait == Trait::IsNothrowConstructible ? Trait::IsConstructible
                             : trait == Trait::IsTriviallyAssignable || trait == Trait::IsNothrowAssignable     ? Trait::IsAssignable
                                                                                                               : trait;
        Value done = {};
        Why done_why = Why::None;
        if (at_all != trait && trait_value(s, at_all, types, count, &done, &done_why) && done.bits == 0) result = Answer::No;
    }
    if (result == Answer::Unknown && count == 2 && (trait == Trait::IsAssignable || trait == Trait::IsTriviallyAssignable) &&
        (c0.kind == TypeKind::Record || c0.kind == TypeKind::LValueRef) && assigned_by_deleted_of_base(s, c0.kind == TypeKind::Record ? t0 : c0.a, types[1])) {
        result = Answer::No;
    }
    if (result == Answer::Unknown && count == 2 && trait == Trait::IsTriviallyAssignable && (c0.kind == TypeKind::Record || c0.kind == TypeKind::LValueRef)) {
        // (An object of a class with a virtual base is never assigned one of its own trivially, [class.copy.assign]/9.)
        const Type target = c0.kind == TypeKind::Record ? c0 : canonical_type(s, c0.a);
        Type given = canonical_type(s, types[1]);
        if (given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef) given = canonical_type(s, given.a);
        u32 facts = 0;
        Why facts_why = Why::None;
        if (target.kind == TypeKind::Record && given.kind == TypeKind::Record && target.a == given.a && target.d == given.d &&
            class_facts(s, target.a, target.d, &facts, &facts_why, 0) && (facts & (kClassVirtualBases | kClassUnknown)) == kClassVirtualBases) {
            result = Answer::No;
        }
    }
    if (trait == Trait::IsNothrowConstructible && result != Answer::No) {
        // (The object made is ended too.)
        QualType made = t0;
        while (type_of(s, made).kind == TypeKind::Array) made = canonical(s, type_of(s, made).a);
        const Type c = type_of(s, made);
        u32 facts = 0;
        Why facts_why = Why::None;
        if (c.kind == TypeKind::Record && class_facts(s, c.a, c.d, &facts, &facts_why, 0) && !(facts & kClassUnknown) && throws_when_ended(s, facts)) result = Answer::No;
    }
    if (result == Answer::Unknown) {
        if (*why == Why::None) *why = Why::Trait;
        return false;
    }
    *out = {};
    out->bits = result == Answer::Yes ? 1 : 0;
    out->width = 32;
    out->type = type_builtin(s, Builtin::Bool);
    return true;
}

// Whether `type`, what it refers to, or an argument of the template that it is an instance of, is a class defined after the
// static_assert that is looked at, where it has no size or members yet.
bool defined_later(Sema* s, QualType type, u32 depth) {
    if (type == 0 || is_unresolved(s, type) || depth > 4) return false;
    Type of = canonical_type(s, type);
    if (of.kind == TypeKind::LValueRef || of.kind == TypeKind::RValueRef) of = canonical_type(s, of.a);
    if (of.kind != TypeKind::Record) return false;
    if (of.d == 0) {
        const u32 def = tag_definition(s, of.a);
        return def != 0 && s->p->decls.data[def].tok > s->assert_at;
    }
    const Inst in = s->insts.data[of.d];
    for (u32 i = 0; i < in.arg_count; ++i) {
        const TArg arg = s->targs.data[in.first_arg + i];
        if (arg.kind == ArgKind::Type && defined_later(s, arg.type, depth + 1)) return true;
    }
    return false;
}

bool trait_value(Sema* s, Trait trait, const QualType* types, u32 count, Value* out, Why* why) {
    bool kept = false;
    for (u32 i = 0; i < count && s->assert_at != 0; ++i) s->asked_early = s->asked_early || defined_later(s, types[i], 0);
    if (count != 0 && (trait == Trait::HasTrivialCopy || trait == Trait::HasTrivialAssign || trait == Trait::IsTriviallyConstructible || trait == Trait::IsTriviallyAssignable)) {
        Type of = canonical_type(s, types[0]);
        if (of.kind == TypeKind::LValueRef || of.kind == TypeKind::RValueRef) of = canonical_type(s, of.a);
        const Entity cls = {of.a, of.d};
        const Entity last = s->trivial_asked.count != 0 ? s->trivial_asked.data[s->trivial_asked.count - 1] : Entity{};
        if (of.kind == TypeKind::Record && (last.decl != cls.decl || last.inst != cls.inst)) s->trivial_asked.push(cls);
    }
    if (count == 1 || count == 2) {
        switch (trait) {
            case Trait::IsConstructible: case Trait::IsTriviallyConstructible: case Trait::IsNothrowConstructible:
            case Trait::IsAssignable: case Trait::IsTriviallyAssignable: case Trait::IsNothrowAssignable: {
                const Type c = canonical_type(s, types[0]);
                kept = c.kind == TypeKind::Record || (c.kind == TypeKind::LValueRef && canonical_type(s, c.a).kind == TypeKind::Record);
                break;
            }
            default: break;
        }
    }
    if (!kept) return trait_value_walk(s, trait, types, count, out, why);
    const u64 key = class_answer_key(s, static_cast<u32>(trait) << 2 | count, canonical(s, types[0]), count == 2 ? canonical(s, types[1]) : 0);
    if (const u64* known = class_answer(s, key)) {
        const Answer result = static_cast<Answer>((*known & 3) - 1);
        if (result == Answer::Unknown) {
            if (*why == Why::None) *why = Why::Trait;
            return false;
        }
        *out = {};
        out->bits = result == Answer::Yes ? 1 : 0;
        out->width = 32;
        out->type = type_builtin(s, Builtin::Bool);
        return true;
    }
    const u32 cut_before = s->models_cut;
    const bool told = trait_value_walk(s, trait, types, count, out, why);
    if (trait == Trait::IsNothrowConstructible && told && out->bits != 0) {
        // (Nor without throwing where it cannot be at all: a union whose destructor a member deletes.)
        Value made = {};
        Why made_why = Why::None;
        if (trait_value(s, Trait::IsConstructible, types, count, &made, &made_why) && made.bits == 0) out->bits = 0;
    }
    keep_class_answer(s, key, !told ? Answer::Unknown : answer(out->bits != 0), cut_before);
    return told;
}

bool certainly_no_literal_type(Sema* s, QualType type) {
    // (A class with a base may inherit a constexpr constructor, which the trait does not look for.)
    const Type c = canonical_type(s, type);
    const u32 definition = c.kind == TypeKind::Record ? tag_definition(s, c.a) : 0;
    if (definition == 0 || s->p->decls.data[definition].own_scope == 0 || s->p->scopes.data[s->p->decls.data[definition].own_scope].first_link != 0) return false;
    Value literal = {};
    Why why = Why::None;
    return trait_value(s, Trait::IsLiteral, &type, 1, &literal, &why) && literal.bits == 0;
}

bool ends_trivially(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    Type c = canonical_type(s, type);
    while (c.kind == TypeKind::Array) c = canonical_type(s, c.a);
    if (c.kind == TypeKind::Closure) return false;  // (its captures: not looked into)
    if (c.kind != TypeKind::Record) return true;
    u32 facts = 0;
    Why why = Why::None;
    return class_facts(s, c.a, c.d, &facts, &why, 0) && !(facts & (kClassUnknown | kClassNonTrivialDtor | kClassDeletedDtor));
}

// Whether a closure is copied and ended as the bytes it is, and no call of it changes it.
bool closure_is_plain(Sema* s, QualType closure) {
    const Type c = canonical_type(s, closure);
    if (lambda_captures_nothing(s, c.a)) return true;
    return !lambda_is_mutable(s, c.a) &&
           !(closure_facts(s, closure, 0) & (kClassUnknown | kClassNonTrivialCopy | kClassNonTrivialMove | kClassNonTrivialDtor | kClassDeletedDtor));
}

// Whether ending an object of `type` may throw: 0 if its destructor, and its members' and bases',
// certainly throw nothing, 1 if one is noexcept(false), -1 if not told.
int ending_throws(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return -1;
    Type c = canonical_type(s, type);
    while (c.kind == TypeKind::Array) c = canonical_type(s, c.a);
    if (c.kind == TypeKind::Closure) {
        const u32 facts = closure_facts(s, type_closure(s, c.a, c.d, c.b), 0);
        if (facts & kClassThrowingDtor) return 1;
        if (!(facts & (kClassUnknown | kClassDeletedDtor))) return 0;
        // (One that holds no objects, its captures all by reference ("[&Callback]", "[&]",
        // "[this]") or none: nothing to end. Others' captures are not looked into.)
        const Parser* p = s->p;
        u32 open = p->nodes.data[c.a].tok;
        if (!tok_is(s, open, Tok::LSquare)) return -1;
        u32 close = skip_group(s, open, p->toks.count);
        if (close == 0) return -1;
        bool element_start = true;
        for (u32 t = open + 1; t + 1 < close; ++t) {
            Tok kind = tok_at(s, t).kind;
            if (kind == Tok::LParen || kind == Tok::LSquare || kind == Tok::LBrace) {
                t = skip_group(s, t, close) - 1;
                if (t + 1 == 0) return -1;
                element_start = false;
                continue;
            }
            if (element_start && kind != Tok::Amp && kw_at(s, t) != Kw::this_) return -1;
            element_start = kind == Tok::Comma;
        }
        return 0;
    }
    if (c.kind != TypeKind::Record) return 0;
    u32 facts = 0;
    Why why = Why::None;
    if (!class_facts(s, c.a, c.d, &facts, &why, 0) || (facts & kClassDeletedDtor)) return -1;
    if (facts & kClassThrowingDtor) return 1;
    return (facts & kClassUnknown) ? -1 : 0;
}

// Whether the class `type` is has one of `wanted` (kClass...).
static bool class_has(Sema* s, QualType type, u32 wanted) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    u32 facts = 0;
    Why why = Why::None;
    return c.kind == TypeKind::Record && class_facts(s, c.a, c.d, &facts, &why, 0) && (facts & wanted) != 0;
}
// Whether class `cls` or a part of it is copied, moved or assigned in ways of its own: by several move constructors (or move
// assignments), by several assignments for an object of one reference kind only, or by what a mutable
// member declares.
static bool unusual_copies(Sema* s, Entity cls, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > 4 || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    const u32 key = tag_key(s, def);
    u32 copies[2] = {};       // of the constructors, then of the assignments
    u32 moves[2] = {};
    bool referenced = false;  // one of the assignments is for an lvalue only
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& d = p->decls.data[c];
        if ((d.flags & kDeclFriend) || (d.name != kNameConstructor && d.name != kNameOperatorTok + static_cast<u32>(Tok::Equal))) continue;
        const u32 kind = d.name == kNameConstructor ? 0 : 1;
        if (d.kind != DeclKind::Function) continue;
        if (has_explicit_object_param(p, c)) return true;
        const Type ft = canonical_type(s, decl_type(s, c, env));
        if (ft.kind != TypeKind::Function || ft.c == 0) continue;
        const Type first = canonical_type(s, s->type_lists.data[ft.b]);
        if (first.kind != TypeKind::LValueRef && first.kind != TypeKind::RValueRef) continue;
        const Type of = canonical_type(s, first.a);
        if (of.kind != TypeKind::Record || tag_key(s, of.a) != key) continue;
        if (ft.flags & kTypeRefRValue) return true;
        referenced = referenced || (ft.flags & kTypeRefLValue) != 0;
        ++(first.kind == TypeKind::LValueRef ? copies : moves)[kind];
    }
    if (moves[0] > 1 || moves[1] > 1 || (referenced && (copies[1] > 1 || moves[1] != 0))) return true;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    for (u32 i = 0;; ++i) {
        // (Asked again each time: looking into a base may move them.)
        if (!class_bases(s, def, env, &bases, &count, &why) || i >= count) break;
        if (bases[i].decl != 0 && unusual_copies(s, Entity{bases[i].decl, bases[i].inst}, depth + 1)) return true;
    }
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::Field) continue;
        const QualType type = decl_type(s, c, env);
        Entity member = {};
        if (type == 0 || is_unresolved(s, type) || !member_class(s, type, &member)) continue;
        if (has_specifier(s, c, Kw::mutable_) || unusual_copies(s, member, depth + 1)) return true;
    }
    return false;
}

bool unusual_copies_asked(Sema* s, u32 first) {
    for (u32 i = first; i < s->trivial_asked.count; ++i) {
        if (unusual_copies(s, s->trivial_asked.data[i], 0)) return true;
    }
    return false;
}

bool copies_by_constructor(Sema* s, QualType type) { return class_has(s, type, kClassNonTrivialCopy | kClassNonTrivialMove); }

bool assigns_by_operator(Sema* s, QualType type) { return class_has(s, type, kClassNonTrivialCopyAssign | kClassNonTrivialMoveAssign); }

bool copies_from_const(Sema* s, QualType type) { return !class_has(s, type, kClassCopyNonConst); }

// Whether the copy constructor, or with `assign` the copy assignment, that class `type` is given takes "T&": a base or a member is
// copied by nothing but one that does.
bool copied_from_nonconst(Sema* s, QualType type, bool assign) {
    if (!assign) return class_has(s, type, kClassCopyNonConst);
    const Type c = canonical_type(s, type);
    return c.kind == TypeKind::Record && copy_assigned_from_non_const(s, Entity{c.a, c.d}, 0);
}

// Whether "return x;" with x an object of class `type`, which the function returns, copies x as the lvalue it is: no constructor takes it as
// one about to end, only "T(T&)" does ([class.copy.elision]/3 of C++20: then overload resolution is done again).
bool returned_as_lvalue(Sema* s, QualType type) {
    if (canonical_type(s, type).kind != TypeKind::Record || !class_has(s, type, kClassCopyNonConst)) return false;
    Expr given = {};
    given.type = canonical(s, type) & ~kQualMask;
    given.category = kXvalue;
    const OverloadResult r = resolve_constructor(s, given.type, &given, 1, true, false);
    if (r.kind != Overload::Chosen) return r.kind == Overload::None || (r.kind == Overload::Unknown && r.why == kWhyNoCandidate);
    // (The copy it is given takes "T&" as well.)
    // (And its move is no candidate where a base or a member takes only "T&" too: it is deleted, [class.copy.ctor]/11.)
    const Type c = canonical_type(s, type);
    const DeclSyntax* fx = r.implicit == kImplicitNone && r.decl != 0 ? syntax_or_null(s, r.decl) : nullptr;
    const bool by_parts = r.implicit == kImplicitMove || (fx != nullptr && (fx->extra & kSyntaxDefaulted) != 0);
    return r.implicit == kImplicitCopy || (by_parts && holds_what_never_moves(s, Entity{c.a, c.d}));
}

bool constructor_keeps_aggregate(Sema* s, u32 function) {
    if (!s->p->before_cxx20 || function == 0) return false;
    const DeclSyntax* sx = syntax_or_null(s, function);
    return sx != nullptr && (sx->extra & (kSyntaxDefaulted | kSyntaxDeleted)) != 0 && !has_specifier(s, function, Kw::explicit_);
}

// Whether the constructors the class declares leave it an aggregate as C++11 to 17 have it: each does, and none is inherited.
bool constructors_keep_aggregate(Sema* s, u32 decl, u32 inst, Why* why) {
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, decl, inst, &def, &env, why) || class_inherits_constructors(s, def)) return false;
    for (u32 child = s->p->decls.data[def].first_child; child != 0; child = s->p->decls.data[child].next) {
        const Decl& d = s->p->decls.data[child];
        if (d.name != kNameConstructor || (d.flags & kDeclFriend)) continue;
        if (!constructor_keeps_aggregate(s, d.kind == DeclKind::FunctionTemplate ? d.target : child)) return false;
    }
    return true;
}

bool class_not_aggregate(Sema* s, QualType type) {
    Value aggregate = {};
    Why why = Why::None;
    return trait_value(s, Trait::IsAggregate, &type, 1, &aggregate, &why) && aggregate.bits == 0;
}

bool class_is_aggregate(Sema* s, QualType type) {
    const QualType self = canonical(s, type) & ~kQualMask;
    Value aggregate = {};
    Why why = Why::None;
    if (!trait_value(s, Trait::IsAggregate, &self, 1, &aggregate, &why)) return false;
    if (aggregate.bits != 0) return true;
    // (One that takes its bases' constructors is filled as an aggregate is: the base by its constructor, the members by theirs.)
    const Type c = canonical_type(s, self);
    u32 facts = 0;
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (c.kind != TypeKind::Record || !class_facts(s, c.a, c.d, &facts, &why, 0) || (facts & (kClassUnknown | kClassUserCtor | kClassPolymorphic | kClassVirtualBases))) return false;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why) || !class_inherits_constructors(s, def) || !class_bases(s, def, env, &bases, &count, &why)) return false;
    return count == 1 && bases[0].access == kBaseSpecPublic;
}

bool copied_or_ended_by_code(Sema* s, QualType type) {
    const Type c = canonical_type(s, type);
    u32 facts = 0;
    Why why = Why::None;
    return c.kind == TypeKind::Record && class_facts(s, c.a, c.d, &facts, &why, 0) && !(facts & kClassUnknown) &&
           (facts & (kClassNonTrivialCopy | kClassNonTrivialMove | kClassNonTrivialDtor)) != 0;
}

bool copies_trivially(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record) return c.kind != TypeKind::Closure && c.kind != TypeKind::Array;
    u32 facts = 0;
    Why why = Why::None;
    return class_facts(s, c.a, c.d, &facts, &why, 0) &&
           !(facts & (kClassUnknown | kClassNonTrivialCopy | kClassNonTrivialMove | kClassDeletedCopy | kClassNonTrivialDtor | kClassDeletedDtor));
}

// Whether the class `type` has a default constructor, its own or the one it is given, deleted or not.
bool class_has_default_constructor(Sema* s, QualType type) {
    const Type c = canonical_type(s, type);
    u32 facts = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_facts(s, c.a, c.d, &facts, &why, 0) || (facts & kClassUnknown)) return false;
    return (facts & kClassDefaultCtor) || !(facts & kClassUserCtor);
}

// Whether "T()" of a class is well-formed, asked from where the class's members may be: 1 where
// it certainly is, 0 where it is not, -1 if not told.
int class_value_inits(Sema* s, QualType cls) {
    Why why = Why::None;
    QualType t0 = canonical(s, cls) & ~kQualMask;
    const Type c = type_of(s, t0);
    if (c.kind != TypeKind::Record) return -1;
    if (class_is_abstract(s, t0)) return 0;
    // (What ends the object is another matter.)
    const QualType outer = s->end_let;
    s->end_let = t0;
    const Answer a = class_value_init(s, t0, c, Trait::IsConstructible, &why, false);
    s->end_let = outer;
    return a == Answer::Yes ? 1 : a == Answer::No ? 0 : -1;
}

// The same in a decltype, which asks for no destructor: of a class whose own is deleted, by its default constructor alone.
int class_value_inits_unended(Sema* s, QualType cls) {
    const Type c = type_of(s, canonical(s, cls) & ~kQualMask);
    u32 facts = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_facts(s, c.a, c.d, &facts, &why, 0) || (facts & kClassDeletedDtor) == 0 ||
        (facts & (kClassUnknown | kClassReferenceOrConst)) != 0 || ((facts & kClassUserCtor) != 0 && (facts & kClassDefaultCtor) == 0))
        return class_value_inits(s, cls);
    return (facts & kClassDeletedDefault) != 0 ? 0 : 1;
}

// Whether a constructor chosen for "T(a, b)" makes it well-formed, asked from where the class's
// members may be: 1 where it is one the class declares, public and not deleted, 0 where none
// takes the arguments or the one chosen is deleted, -1 if not told.
int constructor_usable(Sema* s, const OverloadResult& r) {
    Answer a = chosen_constructor(s, r, false);
    return a == Answer::Yes ? 1 : a == Answer::No ? 0 : -1;
}

// Whether an object of class `type` certainly cannot be ended from inside `user`, a function or a class (0 for neither).
bool class_end_barred(Sema* s, QualType type, u32 user) {
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record) return false;
    return class_end_refused(s, type, user == 0 || !class_may_use(s, Entity{c.a, c.d}, user));
}

// Whether an object of class `cls`, defined at `*def` in `*env`, is asked about for the first time. (`*polymorphic`: it may have virtual functions.)
bool first_object(Sema* s, Entity cls, u32* def, u32* env, bool* polymorphic) {
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, def, env, &why)) return false;
    DeclInfo* info = info_of(s, *def, *env);
    if (info->reserved & kObjectMade) return false;
    info->reserved |= kObjectMade;
    u32 facts = 0;
    *polymorphic = class_facts(s, cls.decl, cls.inst, &facts, &why, 0) && (facts & (kClassPolymorphic | kClassUnknown));
    return true;
}

// Whether the implicit default constructor of the class `type` is certainly deleted: it has a reference or a const member that
// nothing gives a value, or a base or member that cannot itself be made from no arguments.
bool implicit_default_deleted(Sema* s, QualType type) {
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record) return false;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    if (s->p->decls.data[def].flags & kDeclUnion) return implicit_default_by_members(s, c.a, c.d, &why) == Answer::No;
    for (u32 m = s->p->decls.data[def].first_child; m != 0; m = s->p->decls.data[m].next) {
        const Decl& member = s->p->decls.data[m];
        if (member.kind != DeclKind::Field || member.init != 0 || member.name == 0) continue;
        const QualType mt = decl_type(s, m, env);
        if (mt != 0 && !is_unresolved(s, mt) && (canonical(s, mt) & kQualConst) && const_default_inits(s, mt, 0) == 0) return true;
    }
    // (Or a base whose constructor taking nothing is private, its class having no friends.)
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (class_bases(s, c.a, c.d, &bases, &base_count, &why)) {
        for (u32 i = 0; i < base_count; ++i) {
            const BaseSpec base = bases[i];
            if (base.decl == 0 || base.is_virtual) continue;
            const OverloadResult r = resolve_constructor(s, canonical(s, type_record(s, base.decl, base.inst)) & ~kQualMask, nullptr, 0, false, false);
            if (r.kind != Overload::Chosen || r.implicit != kImplicitNone || r.decl == 0 || (s->p->decls.data[r.decl].reserved & kDeclAccessMask) != kDeclPrivate) {
                if (!class_bases(s, c.a, c.d, &bases, &base_count, &why)) break;
                continue;
            }
            bool befriends = false;
            for (u32 m = s->p->decls.data[base.decl].first_child; m != 0 && !befriends; m = s->p->decls.data[m].next) befriends = (s->p->decls.data[m].flags & kDeclFriend) != 0;
            if (!befriends) return true;
            if (!class_bases(s, c.a, c.d, &bases, &base_count, &why)) break;
        }
    }
    return implicit_default_by_members(s, c.a, c.d, &why) == Answer::No;
}

// Whether an object of `type` that is const may be default-initialized, "new const T", [dcl.init]/7:
// each member has a default member initializer or is itself so, unless the class provides the default
// constructor. 1, 0, or -1 if not told.
int const_default_inits(Sema* s, QualType type, u32 depth) {
    if (type == 0 || is_unresolved(s, type) || depth > 8) return -1;
    Type c = canonical_type(s, type);
    while (c.kind == TypeKind::Array) c = canonical_type(s, c.a);
    if (c.kind == TypeKind::Builtin || c.kind == TypeKind::Pointer || c.kind == TypeKind::Enum) return 0;
    if (c.kind != TypeKind::Record) return -1;
    OverloadResult r = resolve_constructor(s, type_record(s, c.a, c.d), nullptr, 0, false, false);
    if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0) {
        const DeclSyntax* sx = syntax_or_null(s, r.decl);
        if (sx != nullptr && !(sx->extra & (kSyntaxDefaulted | kSyntaxDeleted))) return 1;
    }
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr) return -1;
    bool is_union = (layout->flags & kLayoutUnion) != 0;
    int all = 1;
    bool some = false;  // (a member, which a bit-field with no name is not)
    for (u32 i = 0; i < layout->base_count; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        int one = const_default_inits(s, type_record(s, base.decl, base.inst), depth + 1);
        if (one == 0) return 0;
        if (one < 0) all = -1;
    }
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        // (Of an unnamed struct or union its members are asked; one in a union gives that no value, whatever its members' initializers.)
        if (s->p->decls.data[field].kind == DeclKind::Class) {
            some = true;
            const int one = is_union ? 1 : const_default_inits(s, type_record(s, tag_key(s, field), layout->inst), depth + 1);
            if (one == 0) return 0;
            if (one < 0) all = -1;
            continue;
        }
        if (s->p->decls.data[field].kind != DeclKind::Field) return -1;
        if (s->p->decls.data[field].name == 0 && canonical_type(s, decl_type(s, field, layout->inst)).kind != TypeKind::Record) continue;  // ("int : 8;" is no member)
        some = true;
        if (s->p->decls.data[field].init != 0) {
            if (is_union) return 1;
            continue;
        }
        if (is_union || has_specifier(s, field, Kw::mutable_)) continue;  // (a mutable member may be given its value later)
        int one = const_default_inits(s, decl_type(s, field, layout->inst), depth + 1);
        if (one == 0) return 0;
        if (one < 0) all = -1;
    }
    return is_union && some ? 0 : all;
}

// Whether a member of class type `member` that no initializer reaches, "{}" of an aggregate's list,
// is well-formed: it is copy-list-initialized from "{}", [dcl.init.aggr]/5.2. 0 where a constructor
// the class declares is the only way and the default one is explicit, and for a reference, 1 where it certainly is,
// -1 if not told.
static int empty_list_member_inits(Sema* s, QualType member, u32 depth) {
    const Type mc = canonical_type(s, member);
    // (Nothing makes a reference, or a lambda that captures, from "{}".)
    if (mc.kind == TypeKind::LValueRef || mc.kind == TypeKind::RValueRef) return 0;
    if (mc.kind == TypeKind::Closure) return lambda_captures_nothing(s, mc.a) ? 1 : 0;
    if (mc.kind == TypeKind::Array && mc.b != 0 && depth <= 8) return empty_list_member_inits(s, mc.a, depth + 1);  // (each element from "{}" too)
    if (mc.kind != TypeKind::Record || depth > 8) return 1;
    // (A class with "explicit S() = default;" declares a constructor, though plain_aggregate, which
    // asks for a user-provided one, takes it.)
    OverloadResult r = resolve_constructor(s, canonical(s, member) & ~kQualMask, nullptr, 0, false, false);
    if (r.kind == Overload::Chosen && r.implicit == kImplicitNone && r.decl != 0 && default_constructor_is_explicit(s, member, r.decl, r.inst) == 1)
        return 0;
    if (!plain_aggregate(s, member)) {
        if (r.kind == Overload::Chosen) return 1;
        // (Two that are as good, "S(); S(int = 0);".)
        return constructors_for(s, canonical(s, member) & ~kQualMask, nullptr, 0, false, false, true).surely_ambiguous ? 0 : -1;
    }
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, mc.a, mc.d, &why);
    if (layout == nullptr) return -1;
    int all = 1;
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        if (s->p->decls.data[field].init != 0) continue;
        QualType type = decl_type(s, field, layout->inst);
        if (type == 0 || is_unresolved(s, type)) return -1;
        int one = empty_list_member_inits(s, type, depth + 1);
        if (one == 0) return 0;
        if (one < 0) all = -1;
    }
    return all;
}

// Whether "T{}" of a class or a lambda's closure is well-formed: 1 where it certainly is, 0 where an aggregate's member
// has only an explicit default constructor, -1 if not told.
int class_list_value_inits(Sema* s, QualType cls) {
    Why why = Why::None;
    QualType t0 = canonical(s, cls) & ~kQualMask;
    const Type c = type_of(s, t0);
    if (c.kind == TypeKind::Closure) return lambda_captures_nothing(s, c.a) ? 1 : 0;
    if (c.kind != TypeKind::Record) return -1;
    if (class_is_abstract(s, t0)) return 0;
    if (plain_aggregate(s, t0) && empty_list_member_inits(s, t0, 0) == 0) return 0;
    const Answer made = class_value_init(s, t0, c, Trait::IsConstructible, &why, false);
    // (Nor by the default constructor a base is given, inherited, where another base or a member is not made from nothing.)
    return made == Answer::Yes ? 1 : made == Answer::No && inherits_given_default(s, c.a, c.d) ? 0 : -1;
}

int type_is_trivial(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return -1;
    Why why = Why::None;
    Answer c = class_trait(s, Trait::HasTrivialConstructor, type, &why);
    Answer d = class_trait(s, Trait::HasTrivialDestructor, type, &why);
    if (c == Answer::No || d == Answer::No) return 0;
    return c == Answer::Yes && d == Answer::Yes ? 1 : -1;
}

// Whether an object of `type`, or an array of them, has a destructor that does something.
bool needs_destroying(Sema* s, QualType type) {
    for (u32 depth = 0; depth < 8 && type != 0 && !is_unresolved(s, type); ++depth) {
        const Type t = canonical_type(s, type);
        if (t.kind == TypeKind::Array) {
            type = t.a;
            continue;
        }
        Why why = Why::None;
        return t.kind == TypeKind::Record && class_trait(s, Trait::IsTriviallyDestructible, type, &why) == Answer::No;
    }
    return false;
}

// Whether `type`, which an extern "C" function returns, is a class that C has none of (-Wreturn-type-c-linkage).
bool class_c_cannot_take(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return false;
    Why why = {};
    return class_trait(s, Trait::IsPod, type, &why) == Answer::No;
}

}  // namespace uc
