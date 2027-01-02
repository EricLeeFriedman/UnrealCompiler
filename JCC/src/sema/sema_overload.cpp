// Overload resolution.
//
// Given the functions a name or an operator could mean and the types of the arguments, finds the
// one the language chooses: each argument's implicit conversion sequence to each candidate's
// parameter is ranked, and the candidate that is no worse on every argument and better on one
// wins. What is not modelled is never guessed at: a conversion this cannot judge, or a function
// template that could take the arguments (its parameters are not deduced here yet), makes the
// candidate a "maybe", and with a maybe in play the answer is given only if it does not depend
// on it: a candidate that fits every argument exactly cannot be beaten, and if every candidate
// that could be chosen returns the same type, that type is the answer whichever is.
//
// See docs/frontend.md.
#include <cstddef>
#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

// What scalar_conversion looks at (see there).
constexpr u8 kConvertAny = 0;
constexpr u8 kConvertPointers = 1;
constexpr u8 kConvertNumbers = 2;
constexpr u8 kConvertIntegers = 3;
constexpr u8 kConvertTruth = 4;  // as kConvertAny, but by an explicit one to bool alone
static int scalar_conversion(Sema* s, QualType object, bool explicit_too, u8 only, u32* fn, u32* inst, bool* by_closure = nullptr);
// Where the qualifier of a using-declaration's name at `tok` begins, "Base<int>::" of "using typename A::f, Base<int>::g;": after the
// "using", a "typename" or the comma before it. `tok` itself where that is not found.
u32 using_qualifier_start(const Sema* s, u32 tok) {
    u32 nested = 0;  // closing brackets passed, of template arguments or decltype(...)
    for (u32 first = tok; first > 0 && tok - first < 4096; --first) {
        const Kw word = kw_at(s, first - 1);
        const Tok kind = tok_at(s, first - 1).kind;
        if (word == Kw::using_ || word == Kw::typename_ || (kind == Tok::Comma && nested == 0)) return first;
        if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::RBrace) return tok;
        nested += kind == Tok::RParen ? 1 : angles_closed(tok_at(s, first - 1));
        if ((kind == Tok::Less || kind == Tok::LParen) && nested > 0) --nested;
    }
    return tok;
}

namespace {
struct Conv;
}
static int value_conversion_after(Sema* s, QualType from, QualType to, bool direct, u32* fn_out, u32* inst_out, QualType* holder_out, Conv* second_out, bool* refused = nullptr);

// A conversion function that may convert an object: gather_conversions, pick_conversion.
struct ConversionChoice {
    Entity cls;     // the class it is a member of
    u32 fn;
    u32 inst;
    u32 env;        // its class's instance, which `inst` of a template is deduced in
    u32 flags;      // what it binds the object by
    QualType gives;
    bool is_template;
    bool is_explicit;
    bool deleted;
    bool visible;   // told that no other hides it
};
UC_ASSERT_PLAIN_DATA(ConversionChoice);
constexpr u32 kMostConversions = 64;

static bool gather_conversions(Sema* s, const Type& fc, QualType to, bool direct, ConversionChoice* list, u32* count_out, bool* templates = nullptr,
                               QualType object = 0);

enum class Weighed : u8;
static OverloadResult constructors_in(Sema* s, QualType cls, const Expr* args, u32 argc, bool copy_init, bool braces, bool sure, bool standard_only, Weighed weighed = Weighed{});

namespace {

enum class Rank : u8 {
    None,        // no conversion: the candidate is not viable
    Exact,
    Promotion,
    Conversion,
    User,        // through a constructor or a conversion function
    Ellipsis,
    Unknown,     // not judged here
};

// (Clang tells no two aggregates a list makes apart: no function makes either, "Pair&&" is then before "const Other&".)
constexpr QualType kListAggregate = ~QualType{0};

// An implicit conversion sequence, as far as two of them need comparing.
struct Conv {
    Rank rank;
    bool user_several;  // through one of several conversion functions, which is not told: an ambiguous sequence, [over.best.ics]/10
    bool deleted_copy;  // a class made from its own lvalue by a copy constructor that is deleted: chosen, then ill-formed
    bool to_bit_field;  // a bit-field for a reference that could change it, "int&": chosen as any, then ill-formed, [over.ics.ref]/5
    bool perfect;    // nothing at all is converted, and no other binding of the argument would be better
    bool is_ref;     // binds a reference
    bool rref;       // an rvalue reference
    bool ref_made;   // the reference is to what the argument was converted to, "int* const&" of an array: not to the argument itself
    bool implicit_object;  // the implicit object parameter of a member declared with no ref-qualifier
    u8 ref_quals;    // the qualifiers of the type the reference is to
    bool qualifies;  // a qualification conversion ("T*" to "const T*")
    bool pointee_told;  // that one of a pointer: `pointee_quals` are what its pointee gets, and four bits up what that one's does, to four levels
    u16 pointee_quals;
    bool function;   // binds a reference to a function lvalue
    u8 depth;        // derived-to-base: how many classes up, 0 if none
    bool to_bool;    // a pointer to bool
    bool to_void;    // a pointer to "void*"
    bool drops_const;  // a string literal to "char*", which C++11 has no more: accepted, and worse than any other conversion
    bool from_null;  // a null pointer constant to a pointer (set by convert_value alone: only two conversion functions' results differ in it)
    bool to_initializer_list;  // a list in braces made a std::initializer_list: it beats any other conversion of the list, [over.ics.rank]/3.1
    QualType maker_class;       // of rank User, the class whose own constructor makes the object, or 0 (not told)
    QualType list_class;        // the class whose constructor a list in braces is given to, kListAggregate for an aggregate, or 0
    bool list_not_judged;       // ... from elements whose conversions are not all known: its rank is a guess
    bool list_told;             // ... and it certainly makes one
    bool writable_string;       // an aggregate or an array a list makes with a "char*" of a string literal in it: as drops_const once it is chosen
    bool user_at_best;  // rank Unknown: if there is a conversion, it is through a constructor or a
                        // conversion function, so any standard conversion is better
    // Rank User through the one conversion function that can do it (`user_fn`, else 0): the
    // standard conversion after it, which tells two such conversions apart ([over.ics.rank]).
    u32 user_fn;
    bool from_closure;  // Rank User by a lambda's conversion to a pointer to its function: one conversion function too
    Rank second_rank;
    bool second_qualifies;
    bool second_pointee_told;  // `pointee_told` and `pointee_quals` of it
    u16 second_pointee_quals;
    bool second_to_bool;
    u8 second_depth;     // derived-to-base after it: how many classes up, 0 if none
    bool second_to_void;
    // A promotion of an enum with a fixed underlying type to that type itself, which is better
    // than its promotion to what the underlying type promotes to (DR 1601).
    bool promotes_to_underlying;
    // A list in braces made an array of this many elements (255 at most): of two such conversions
    // of the same rank, the one to the smaller array is better, [over.ics.rank]/3.1.
    u8 list_array_count;
    bool list_unknown;  // ... of an array of unknown bound, whose bound the list gives: of the same size, one of a known bound is better
    QualType list_element;  // the array's element type, unqualified: only arrays of one element type are compared by their size
};
UC_ASSERT_PLAIN_DATA(Conv);

Conv conv_of(Rank rank) {
    Conv c = {};
    c.rank = rank;
    return c;
}

// Conv `c` (Rank::User) goes through the one conversion function `fn` (0 or ~0u: none was told),
// and `after` is the standard conversion after it.
void note_user_function(Conv* c, u32 fn, const Conv& after) {
    if (fn == 0 || fn == ~0u) return;
    c->user_fn = fn;
    c->second_rank = after.rank;
    c->promotes_to_underlying = after.promotes_to_underlying;
    c->second_qualifies = after.qualifies;
    c->second_pointee_told = after.pointee_told;
    c->second_pointee_quals = after.pointee_quals;
    c->second_to_bool = after.to_bool;
    c->second_depth = after.depth;
    c->second_to_void = after.to_void;
}

// Whether two conversions through a constructor or a conversion function are both told which
// one, so that alike (compare_conv 0) they are certainly neither better: by different functions,
// or by one conversion function template made for different types, FVariant's "template <class T>
// operator T()" to a "const FName&" and to a "const FString&" ([over.ics.rank]/3.3).
static bool told_user(const Conv& a, const Conv& b) {
    if (a.rank != Rank::User || b.rank != Rank::User) return false;
    // (Or an object of one class, made of one list or by its constructors.)
    // (Or of two classes, one list each: compare_conv tells those never.)
    if (a.list_class != 0 && b.list_class != 0 && (a.list_class != b.list_class || a.list_class != kListAggregate)) return true;
    if (a.maker_class != 0 && a.maker_class == b.maker_class) return true;
    return (a.user_fn != 0 || a.from_closure || a.user_several) && (b.user_fn != 0 || b.from_closure || b.user_several);
}

// -1 if `a` is the better conversion, 1 if `b` is, 0 if neither.
int compare_conv(const Conv& a, const Conv& b) {
    // (Even than the "..." of a function, as clang has it.)
    if (a.drops_const != b.drops_const && a.rank != Rank::Unknown && b.rank != Rank::Unknown) return a.drops_const ? 1 : -1;
    // (Of two standard conversions of a list, the one that makes a std::initializer_list is
    // better whatever their ranks, [over.ics.rank]/3.1.)
    if (a.to_initializer_list != b.to_initializer_list && a.rank <= Rank::Conversion && b.rank <= Rank::Conversion) return a.to_initializer_list ? -1 : 1;
    if (a.rank != b.rank) return a.rank < b.rank ? -1 : 1;
    // (Not told from a class that two conversions make alike, "{1}" for a class with "F(bool)" and "F(long)".)
    if (a.to_initializer_list != b.to_initializer_list && a.rank == Rank::User && a.user_several != b.user_several) return 0;
    if (a.to_initializer_list != b.to_initializer_list) return a.to_initializer_list ? -1 : 1;
    // (Arrays of one element type: the smaller one, or of the same size the one of a known bound, whatever how a
    // reference binds them would say, [over.ics.rank]/3.1: "const int (&)[2]" before "const int (&&)[]".)
    if (a.list_array_count != 0 && b.list_array_count != 0 && a.list_element == b.list_element) {
        if (a.list_array_count != b.list_array_count) return a.list_array_count < b.list_array_count ? -1 : 1;
        if (a.list_unknown != b.list_unknown) return a.list_unknown ? 1 : -1;
    }
    if (a.rank == Rank::Promotion && a.promotes_to_underlying != b.promotes_to_underlying) return a.promotes_to_underlying ? -1 : 1;
    // (Through a constructor or a conversion function: what it makes is a value, which an
    // rvalue reference takes before an lvalue reference does. That is the move constructor
    // before the copy constructor for "T x = y" where y's class converts itself to T.)
    // (Unless one is through one of several conversion functions: an ambiguous conversion sequence is
    // indistinguishable from any other user-defined one, [over.best.ics]/10.)
    if (a.rank == Rank::User && b.rank == Rank::User && (a.user_several || b.user_several) && !(a.user_fn != 0 && a.user_fn == b.user_fn)) return 0;
    // (Nor are objects of two classes a list makes, or one of those and what a conversion function gives: "const Pair&" and "int&&"
    // of "{Number}".)
    if (a.rank == Rank::User && b.rank == Rank::User && a.list_class != b.list_class) return 0;
    // (Nor what the constructors of two classes make, one derived from the other or not.)
    if (a.maker_class != 0 && b.maker_class != 0 && a.maker_class != b.maker_class && a.rank == b.rank && a.rank == Rank::User) return 0;
    // (Nor is one through a conversion function told from one through another, whatever each binds.)
    if (a.rank == Rank::User && b.rank == Rank::User && a.user_fn != 0 && b.user_fn != 0 && a.user_fn != b.user_fn) return 0;
    const bool one_function = a.rank == Rank::User && b.rank == Rank::User && ((a.user_fn != 0 && a.user_fn == b.user_fn) || (a.from_closure && b.from_closure));
    // (What the conversion after it makes comes before that too, as for an object given itself: a pointer before bool, the nearer of two bases,
    // a base before void*, and a "void*" before a "const void*".)
    const bool nearer = one_function && (a.second_rank != b.second_rank || a.second_to_bool != b.second_to_bool || a.second_qualifies != b.second_qualifies ||
                                         (a.second_depth != 0 && b.second_depth != 0 && a.second_depth != b.second_depth) ||
                                         (a.second_to_void != b.second_to_void && (a.second_depth != 0 || b.second_depth != 0)));
    if (a.rank == Rank::User && a.is_ref && b.is_ref && a.rref != b.rref && !nearer) return a.rref ? -1 : 1;
    if (one_function) {
        // (One conversion function for both: the conversion after it, "operator void*()" to a
        // void* before to a const void*.)
        if (a.second_rank != b.second_rank) return a.second_rank < b.second_rank ? -1 : 1;
        if (a.second_rank == Rank::Promotion && a.promotes_to_underlying != b.promotes_to_underlying) return a.promotes_to_underlying ? -1 : 1;
        if (a.second_to_bool != b.second_to_bool) return a.second_to_bool ? 1 : -1;
        // (To the nearer of two bases, "operator T*()" of a TObjectPtr<T> to a
        // UInteractiveToolPropertySet* before a UObject*; and to a base before void*.)
        if (a.second_depth != 0 && b.second_depth != 0 && a.second_depth != b.second_depth) return a.second_depth < b.second_depth ? -1 : 1;
        if (a.second_to_void != b.second_to_void && (a.second_depth != 0 || b.second_depth != 0)) return a.second_to_void ? 1 : -1;
        if (a.second_qualifies != b.second_qualifies) return a.second_qualifies ? 1 : -1;
        // (Both bind a reference to what it gives, the one that is to the less qualified type
        // first, [over.ics.rank]/3.2.6: "const T&" before "const volatile T&".)
        if (a.is_ref && b.is_ref && a.rref == b.rref && a.ref_quals != b.ref_quals) {
            if ((a.ref_quals | b.ref_quals) == b.ref_quals) return -1;
            if ((a.ref_quals | b.ref_quals) == a.ref_quals) return 1;
        }
        // (Two that qualify what a pointer points to: "const void*" before "const volatile void*", [over.ics.rank]/3.2.5.)
        if (a.second_qualifies && a.second_pointee_told && b.second_pointee_told && a.second_pointee_quals != b.second_pointee_quals) {
            if ((a.second_pointee_quals | b.second_pointee_quals) == b.second_pointee_quals) return -1;
            if ((a.second_pointee_quals | b.second_pointee_quals) == a.second_pointee_quals) return 1;
        }
        return 0;
    }
    // (Both binding a reference to what a class converts itself to: the less qualified, as the
    // standard conversions after the conversion function compare, [over.ics.rank]/3.2.6. A proxy
    // reference to "const pair&" before to "const volatile pair&".)
    // (Not an array and a class one list makes.)
    if (a.rank == Rank::User && a.is_ref && b.is_ref && a.rref == b.rref && a.ref_quals != b.ref_quals &&
        (a.list_array_count != 0) == (b.list_array_count != 0)) {
        if ((a.ref_quals | b.ref_quals) == b.ref_quals) return -1;
        if ((a.ref_quals | b.ref_quals) == a.ref_quals) return 1;
    }
    if (a.rank == Rank::User || a.rank == Rank::Ellipsis) return 0;
    // What the conversion makes comes before the qualifiers it adds and what a reference binds to,
    // [over.ics.rank]/4: an "int*" to "const void*" before to bool, a "Derived*" to "const Base*"
    // before to "void*", and to the nearer of two bases.
    if (a.to_bool != b.to_bool) return a.to_bool ? 1 : -1;
    if (a.depth != 0 && b.depth != 0 && a.depth != b.depth) return a.depth < b.depth ? -1 : 1;
    if (a.to_void != b.to_void && (a.depth != 0 || b.depth != 0 || a.from_null || b.from_null)) return a.to_void ? 1 : -1;
    // An identity conversion is a proper subsequence of a qualification conversion, which
    // comes before what the references bind to ([over.ics.rank]/3.2.1): "FSlateBrush*" to
    // "const OtherType&" with OtherType = FSlateBrush* before to "const FSlateBrush*&&".
    // (And "int*" to "void* const&" before to "const void*&&".)
    if (a.qualifies != b.qualifies) return a.qualifies ? 1 : -1;
    if (a.is_ref && b.is_ref) {
        // An rvalue reference bound to an rvalue beats an lvalue reference bound to it; an
        // lvalue reference bound to a function beats an rvalue reference bound to it
        // ([over.ics.rank]/3.2.4: Forward<F&>'s "T& Forward(T&)" for a function F).
        // (Neither's the implicit object parameter of a member with no ref-qualifier, [over.ics.rank]/3.2.3.)
        if (a.rref != b.rref && !a.implicit_object && !b.implicit_object &&
            // (Nor is a function bound itself told from the pointer it becomes, where the reference to the function is the rvalue one.)
            !(a.rref ? a.function && !b.function : b.function && !a.function)) return a.rref != (a.function && b.function) ? -1 : 1;
        // (Of references to one type but for these: an array itself and the pointer it becomes are not.)
        // (Nor an array and something else that one list makes, but for the one initializer itself: by the qualifiers of the elements then.)
        const bool alike = (a.rank != Rank::Exact || a.ref_made == b.ref_made) &&
                           ((a.list_array_count != 0) == (b.list_array_count != 0) || (a.rank == Rank::Exact && !a.ref_made && !b.ref_made && a.rref == b.rref));
        // (Nor two arrays of different elements.)
        const bool arrays_apart = a.list_array_count != 0 && b.list_array_count != 0 && a.list_element != b.list_element;
        if (a.depth == b.depth && a.ref_quals != b.ref_quals && alike && !arrays_apart) {
            if ((a.ref_quals | b.ref_quals) == b.ref_quals) return -1;  // the less qualified
            if ((a.ref_quals | b.ref_quals) == a.ref_quals) return 1;
        }
    }
    // Two qualification conversions of one pointer: the one to the less qualified pointee, if
    // the other's qualifiers include all of its own ([over.ics.rank]/3.2.5): "At<T>*" to
    // "const At<T>*" before to "const volatile At<T>*".
    // (Not of a reference bound to the pointer itself, "const int* const&", and a pointer made of its value: as clang has it.)
    if (a.qualifies && a.pointee_told && b.pointee_told && a.pointee_quals != b.pointee_quals && (a.is_ref && !a.ref_made) == (b.is_ref && !b.ref_made)) {
        if ((a.pointee_quals | b.pointee_quals) == b.pointee_quals) return -1;
        if ((a.pointee_quals | b.pointee_quals) == a.pointee_quals) return 1;
    }
    return 0;
}

bool has_keyword(Sema* s, u32 decl, Kw kw) {
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        Tok kind = tok_at(s, tok).kind;
        // (Past "__declspec(dllimport)", "__attribute__((...))" and "alignas(...)":
        // "CORE_API explicit FText(FString&&)".)
        Kw before = tok > sx->spec_first ? kw_at(s, tok - 1) : Kw::none;
        if (kind == Tok::LParen && (before == Kw::declspec || before == Kw::attribute || before == Kw::alignas_)) {
            u32 after = skip_group(s, tok, sx->spec_end);
            if (after <= tok) return false;
            tok = after - 1;
            continue;
        }
        // (And past "[[deprecated("...")]]": "UE_DEPRECATED(5.5, "...") explicit TSoftObjectPtr(const FString&)".)
        if (kind == Tok::LSquare && tok + 1 < sx->spec_end && tok_is(s, tok + 1, Tok::LSquare)) {
            u32 after = skip_group(s, tok, sx->spec_end);
            if (after <= tok) return false;
            tok = after - 1;
            continue;
        }
        if (kind == Tok::LBrace) {
            // (The body of a class defined with it: its members' keywords.)
            u32 after = skip_group(s, tok, sx->spec_end);
            if (after <= tok) return false;
            tok = after - 1;
            continue;
        }
        if (kind == Tok::Less || kind == Tok::LParen) return false;
        if (kw_at(s, tok) == kw) return true;
    }
    return false;
}

// Whether constructor or conversion function `fn` is explicit in `inst`: 1, 0, or -1 for
// "explicit(condition)" whose condition has no value there.
// The "explicit" among the declaration specifiers of `fn`, or 0. (What stands in parentheses
// or angle brackets is passed over: a requires-clause may come first.)
u32 explicit_token(Sema* s, u32 fn) {
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return 0;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        if (kw_at(s, tok) == Kw::explicit_) return tok;
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::LParen) {
            u32 after = skip_group(s, tok, sx->spec_end);
            if (after <= tok) return 0;
            tok = after - 1;
        } else if (kind == Tok::Less) {
            u32 after = skip_template_args(s, tok);
            if (after != 0 && after <= sx->spec_end) tok = after - 1;
        }
    }
    return 0;
}

// Whether `fn` is explicit in `inst`: 1, 0, or -1 if its condition has no value; -2 if the arguments do not fit the condition, or make
// it no constant.
int explicit_in(Sema* s, u32 fn, u32 inst) {
    {
        u32 tok = explicit_token(s, fn);
        if (tok == 0) return 0;
        if (!tok_is(s, tok + 1, Tok::LParen)) return 1;
        const u32* condition = s->p->requires_clauses.find(tok);
        Value v = {};
        Why why = Why::None;
        if (condition == nullptr || *condition == 0) return -1;
        // (Of a template, what is ill-formed with its arguments in it is a failure to substitute them: "explicit(noexcept(T()))".)
        if (inst != 0) ++s->judged_operands;
        const bool told = eval_truth_node(s, *condition, Env{inst, fn}, &v, &why);
        if (inst != 0) --s->judged_operands;
        if (!told) return why == Why::Substitution || never_constant_node(s, *condition, Env{inst, fn}) == kNeverConstant ? -2 : -1;
        return v.bits != 0 ? 1 : 0;
    }
}

// Whether `fn` is written "explicit(condition)".
bool explicit_is_conditional(Sema* s, u32 fn) {
    u32 tok = explicit_token(s, fn);
    return tok != 0 && tok_is(s, tok + 1, Tok::LParen);
}

// Whether `fn` makes no implicit conversion in `inst`: it is explicit, or that is not known.
static bool never_implicit(Sema* s, u32 fn, u32 inst) { return has_keyword(s, fn, Kw::explicit_) && explicit_in(s, fn, inst) != 0; }

// How many classes up from `derived` its base `base` is: 0 if they are the same class, -1 if
// it is not a base, -2 if that cannot be told.
int base_distance(Sema* s, Entity derived, Entity base, u32 depth) {
    if (derived.decl == base.decl && derived.inst == base.inst) return 0;
    // (One class by two of its declarations: a base named where only "struct FElementID;" was
    // seen, and a member function's class, its definition.)
    const Parser* p = s->p;
    if (derived.inst == base.inst && derived.decl != 0 && base.decl != 0 && p->decls.data[derived.decl].name == p->decls.data[base.decl].name &&
        p->decls.data[derived.decl].scope == p->decls.data[base.decl].scope && tag_key(s, derived.decl) == tag_key(s, base.decl)) {
        return 0;
    }
    if (derived.decl == 0) return -1;  // (a lambda's closure: `inst` is its type, and it has no bases)
    if (depth > kMostLevels) return -2;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, derived.decl, derived.inst, &def, &env, &why)) return why == Why::Incomplete ? -1 : -2;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why)) return -2;
    int best = -1;
    for (u32 i = 0; i < count; ++i) {
        BaseSpec b = bases[i];
        int d = base_distance(s, Entity{b.decl, b.inst}, base, depth + 1);
        if (d == -2) return -2;
        if (d >= 0 && (best < 0 || d + 1 < best)) best = d + 1;
    }
    return best;
}

bool is_floating_builtin(Builtin b) {
    return b == Builtin::Float || b == Builtin::Double || b == Builtin::LongDouble || b == Builtin::Float16 || b == Builtin::Float128 ||
           b == Builtin::BFloat16;
}

bool is_number(const Type& c) { return c.kind == TypeKind::Builtin && (builtin_is_integer(c.builtin) || is_floating_builtin(c.builtin)); }

Conv convert(Sema* s, const Expr& arg, QualType to, bool user_ok, bool contextual, u32 depth);

// The class of type `type` (`of` its Type), or the lambda's closure, as one that may be a base of a class.
static Entity as_base(Sema* s, const Type& of, QualType type) {
    return of.kind == TypeKind::Closure ? Entity{0, canonical(s, type) & ~kQualMask} : Entity{of.a, of.d};
}

// `Sema::param_needs`: required_params' answer, the parameters needed in the low 14 bits and those declared in the 14 above.
constexpr u32 kParamNeedsPack = 1u << 28;
constexpr u32 kParamNeedsKnown = 1u << 29;

// required_params, worked out; `*sure` is cleared where it may be found to be less once more types are known.
static u32 find_required_params(Sema* s, u32 fn, u32* count, bool* pack, bool* sure) {
    const Parser* p = s->p;
    u32 params = 0;
    u32 needed = 0;
    *pack = false;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& pd = p->decls.data[c];
        if (pd.kind != DeclKind::Param) continue;
        const Scope& ps = p->scopes.data[pd.scope];
        if (ps.kind != ScopeKind::Function || ps.owner != fn) continue;
        if (pd.flags & kDeclPack) {
            *pack = true;
            continue;
        }
        ++params;
        if (pd.init == 0) needed = params;
    }
    *count = params;
    // (Only a member declared in its class, or a function of a namespace that is defined by a qualified name, "int N::f(int a, int b
    // = 5) {...}": one declared again within the namespace is a candidate of its own there.)
    const Decl& fd = p->decls.data[fn];
    // (A namespace may be opened again, each time by a declaration of its own.)
    const Scope& home = p->scopes.data[fd.scope];
    const bool within = fd.parent == home.owner || (home.kind == ScopeKind::Namespace && fd.parent != 0 && p->decls.data[fd.parent].own_scope == fd.scope);
    if (needed == 0 || needed > 64 || fd.kind != DeclKind::Function || !within) return needed;
    if (home.kind == ScopeKind::Namespace) {
        outside_definitions(s);
        if (s->outside_defs.find((u64{fd.scope} << 32) | fd.name) == nullptr) return needed;
    } else if (home.kind != ScopeKind::Class) {
        return needed;
    }
    // (A default argument its definition outside the class adds, "inline T* C::Create(P&&
    // Particle, UObject* InOwner = nullptr)": the parameters before it are all that is needed. One
    // with its body in the class has no other definition.)
    if (fd.init != 0 && p->nodes.data[fd.init].kind == NodeKind::Body) return needed;
    u32 def = definition_of(s, fn, 0);
    if (def == fn || def == 0) {
        // (One of its name is defined outside the class, but not found to be this one: its type may not be known yet.)
        outside_definitions(s);
        const u32* head = s->outside_defs.find((u64{fd.scope} << 32) | fd.name);
        const QualType own = head != nullptr ? decl_type(s, fn, 0) : 0;
        *sure = head == nullptr || (own != 0 && !is_unresolved(s, own));
        for (u32 at = head != nullptr ? *head : 0; at != 0 && *sure; at = s->outside_list.data[at - 1].inst) {
            const QualType other = decl_type(s, s->outside_list.data[at - 1].decl, 0);
            *sure = other != 0 && !is_unresolved(s, other);
        }
        return needed;
    }
    u64 defaulted = 0;
    u32 index = 0;
    for (u32 c = p->decls.data[def].first_child; c != 0 && index < 64; c = p->decls.data[c].next) {
        const Decl& pd = p->decls.data[c];
        const Scope& ps = p->scopes.data[pd.scope];
        if (pd.kind != DeclKind::Param || ps.kind != ScopeKind::Function || ps.owner != def || (pd.flags & kDeclPack)) continue;
        if (pd.init != 0) defaulted |= u64{1} << index;
        ++index;
    }
    while (needed != 0 && (defaulted >> (needed - 1) & 1)) --needed;
    return needed;
}

// The parameters a function declaration must be given: those before its last one without a
// default argument. *count is how many it declares, *pack whether one is a parameter pack.
u32 required_params(Sema* s, u32 fn, u32* count, bool* pack) {
    // (Asked of every constructor and overload considered, each time: kept by declaration.)
    const u32 known = s->param_needs.data[fn];
    if (known != 0) {
        *count = (known >> 14) & 0x3FFF;
        *pack = (known & kParamNeedsPack) != 0;
        return known & 0x3FFF;
    }
    bool sure = true;
    const u32 needed = find_required_params(s, fn, count, pack, &sure);
    if (sure && *count < 0x4000) s->param_needs.data[fn] = kParamNeedsKnown | (*pack ? kParamNeedsPack : 0) | *count << 14 | needed;
    return needed;
}

// Whether `arg` can be made into class `to` (a Record type) by one of its constructors.
// Whether class definition `def` has a using-declaration that inherits a base's constructors:
// "using Base::Base;", or through a typedef of the base, "using Super::Super;".
// the first of them after its member `after` (0: of all its members), or 0.
u32 inheriting_using(Sema* s, u32 def, u32 after = 0) {
    const Parser* p = s->p;
    for (u32 child = after != 0 ? p->decls.data[after].next : p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& u = p->decls.data[child];
        if (u.kind != DeclKind::UsingDecl) continue;
        const PpToken& last = tok_at(s, u.tok);
        if (u.flags & kDeclInheriting) return child;
        if (u.tok >= 2 && last.kind == Tok::Identifier && tok_is(s, u.tok - 1, Tok::ColonColon)) {
            // "Base::Base", or "TBase<T>::TBase": the name before the template arguments.
            u32 at = u.tok - 2;
            if (tok_is(s, at, Tok::Greater)) {
                u32 depth = 0;
                for (u32 steps = 0; at > 0 && steps < 256; --at, ++steps) {
                    if (tok_is(s, at, Tok::Greater)) ++depth;
                    if (tok_is(s, at, Tok::Less) && --depth == 0) break;
                }
                if (at > 0) --at;
            }
            const PpToken& before = tok_at(s, at);
            if (before.kind == Tok::Identifier && before.ident == last.ident) return child;
            // (Through an alias of the base, "using Base = ConstArrayView<char>; using
            // Base::ArrayView;": a base of that name, in a class that is no template's.)
            const BaseSpec* bases = nullptr;
            u32 base_count = 0;
            Why why = Why::None;
            if (before.kind == Tok::Identifier && !(u.flags & kDeclTypename) && !(p->decls.data[def].flags & (kDeclTemplated | kDeclSpecialization)) &&
                class_bases(s, def, 0, &bases, &base_count, &why)) {
                for (u32 i = 0; i < base_count; ++i) {
                    if (p->decls.data[bases[i].decl].name == last.ident) return child;
                }
            }
        }
    }
    return 0;
}

bool inherits_constructors(Sema* s, u32 def) { return inheriting_using(s, def) != 0; }

// A base whose constructors a class inherits.
struct InheritedBase {
    u32 def;
    u32 env;
    QualType self;
    u32 through;  // the entry of the base that inherits them in turn, + 1; 0: the class itself does
};
UC_ASSERT_PLAIN_DATA(InheritedBase);
enum : u32 { kMaxInheritedBases = 16 };

static bool inherited_from(Sema* s, const BaseSpec& base, InheritedBase* out, Why* why) {
    const BaseSpec of = base;
    if (!class_pattern(s, of.decl, of.inst, &out->def, &out->env, why)) return false;
    out->self = canonical(s, type_record(s, of.decl, of.inst)) & ~kQualMask;
    return s->p->decls.data[out->def].own_scope != 0;
}

// The base that using-declaration `use` of class definition `def` (of `env`) inherits the constructors of: its one
// base, or of several the one the declaration names. False where that is not known.
static bool inherited_base(Sema* s, u32 def, u32 env, u32 use, InheritedBase* out, Why* why) {
    const Parser* p = s->p;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, why) || base_count == 0) return false;
    u32 which = 0;
    if (base_count != 1) {
        // "using TSlotBase<SlotType>::TSlotBase;": the last name tells which.
        const u32 at = p->decls.data[use].tok;
        const PpToken& last = tok_at(s, at);
        u32 matches = 0;
        for (u32 i = 0; i < base_count && last.kind == Tok::Identifier; ++i) {
            if (p->decls.data[bases[i].decl].name == last.ident) {
                which = i;
                ++matches;
            }
        }
        if (matches != 1) {
            // (Two of one template, or a base named through an alias: the class the qualifier names.)
            const u32 head = using_qualifier_start(s, at);
            QualType named = 0;
            bool is_namespace = false;
            if (at < 2 || head >= at || tok_is(s, at + 1, Tok::Ellipsis) || !read_qualifier(s, head, at - 1, Env{env, use}, &named, &is_namespace, why) || named == 0 ||
                is_unresolved(s, named)) {
                return false;
            }
            const Type nt = canonical_type(s, named);
            // (Read again: reading the name may have read other classes' bases.)
            if (nt.kind != TypeKind::Record || !class_bases(s, def, env, &bases, &base_count, why)) return false;
            matches = 0;
            for (u32 i = 0; i < base_count; ++i) {
                if (bases[i].decl == nt.a && bases[i].inst == nt.d) {
                    which = i;
                    ++matches;
                }
            }
            if (matches != 1) return false;
        }
    }
    return inherited_from(s, bases[which], out, why);
}

static bool pack_names_base(Sema* s, u32 first, u32 end, Env env, const BaseSpec& base);

// Whether the class whose scope is `scope` (of `env`) declares a constructor, no template, of function type `type`.
static bool declares_constructor(Sema* s, u32 scope, u32 env, QualType type) {
    const Parser* p = s->p;
    const u32* found = p->names.find((u64{scope} << 32) | kNameConstructor);
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function) continue;
        const QualType own = decl_type(s, x, env);
        if (own != 0 && !is_unresolved(s, own) && type_without_noexcept(s, own) == type_without_noexcept(s, type)) return true;
    }
    return false;
}

// Whether an inherited constructor of `base` whose first parameter is of type `first` is no candidate for an object of
// class `self` made from one argument, [over.match.funcs]/8: a reference to the base, to the class or to one between.
static bool copies_the_class(Sema* s, QualType first, QualType base, QualType self) {
    const Type ref = canonical_type(s, first);
    if (ref.kind != TypeKind::LValueRef && ref.kind != TypeKind::RValueRef) return false;
    const QualType taken = canonical(s, ref.a) & ~kQualMask;
    if (taken == base || taken == self) return true;
    const Type t = type_of(s, taken);
    const Type b = type_of(s, base);
    const Type c = type_of(s, self);
    if (t.kind != TypeKind::Record || b.kind != TypeKind::Record || c.kind != TypeKind::Record) return false;
    bool above = false;
    bool below = false;
    Why why = Why::None;
    return is_base_of(s, Entity{t.a, t.d}, Entity{c.a, c.d}, &below, &why, 0) && below && is_base_of(s, Entity{b.a, b.d}, Entity{t.a, t.d}, &above, &why, 0) && above;
}

// The bases whose constructors class definition `def` (of `env`) inherits, and the ones those inherit in turn, each
// after the one it is inherited through. False where they are not all known.
static bool inherited_bases(Sema* s, u32 def, u32 env, InheritedBase* out, u32* count, Why* why) {
    *count = 0;
    for (u32 from = 0; from <= *count; ++from) {
        const u32 of = from == 0 ? def : out[from - 1].def;
        const u32 of_env = from == 0 ? env : out[from - 1].env;
        for (u32 use = inheriting_using(s, of); use != 0; use = inheriting_using(s, of, use)) {
            // ("using B<T>::B...;": each base the pack names.)
            const bool pack = using_is_pack(s, use);
            const u32 at = s->p->decls.data[use].tok;
            const BaseSpec* bases = nullptr;
            u32 base_count = 1;
            if (pack && !class_bases(s, of, of_env, &bases, &base_count, why)) return false;
            for (u32 k = 0; k < base_count; ++k) {
                InheritedBase base = {};
                if (*count == kMaxInheritedBases) return false;
                if (pack) {
                    // (Read again: reading a name may have read other classes' bases.)
                    if (!class_bases(s, of, of_env, &bases, &base_count, why)) return false;
                    const BaseSpec one = bases[k];
                    if (!pack_names_base(s, using_qualifier_start(s, at), at - 1, Env{of_env, use}, one)) continue;
                    if (!inherited_from(s, one, &base, why)) return false;
                } else if (!inherited_base(s, of, of_env, use, &base, why)) {
                    return false;
                }
                base.through = from;
                // (One base written twice, or a base two bases have in common: its constructors are the same ones.)
                bool again = false;
                for (u32 i = 0; i < *count && !again; ++i) again = out[i].def == base.def && out[i].env == base.env;
                if (!again) out[(*count)++] = base;
            }
        }
    }
    return true;
}

}  // namespace

bool using_is_pack(const Sema* s, u32 decl) {
    const u32 at = s->p->decls.data[decl].tok + 1;
    // (Of an operator, "using Bases::operator()...;", the "..." is not the token after the name, but the last of the declaration.)
    for (u32 look = at; look < at + 7 && !tok_is(s, look, Tok::Semi) && !tok_is(s, look, Tok::Comma); ++look) {
        if (tok_is(s, look, Tok::Ellipsis) && (tok_is(s, look + 1, Tok::Semi) || tok_is(s, look + 1, Tok::Comma))) return true;
    }
    return false;
}

Entity class_as_named(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    if (decl == 0) return Entity{0, inst};
    Entity named = Entity{tag_key(s, decl), inst};
    if (inst != 0) {
        const Inst& in = s->insts.data[inst];
        const Decl& td = p->decls.data[in.tmpl];
        if (in.tmpl != 0 && td.kind == DeclKind::ClassTemplate && td.target != 0 && in.pattern == decl) named.decl = tag_key(s, td.target);
    }
    return named;
}

u32 params_needed(Sema* s, u32 fn, u32* count, bool* pack) { return required_params(s, fn, count, pack); }

u32 inherited_constructor_path(Sema* s, QualType type, u32 home, u32 inst, QualType* path, u32 cap) {
    const Type c = canonical_type(s, type);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return 0;
    InheritedBase bases[kMaxInheritedBases];  // plain-data-ok: inherited_bases fills `count`
    u32 count = 0;
    if (!inherited_bases(s, def, env, bases, &count, &why)) return 0;
    for (u32 i = 0; i < count; ++i) {
        // (Of a constructor template: the instance its own is inside.)
        if (tag_key(s, bases[i].def) != home || (bases[i].env != inst && (inst == 0 || bases[i].env != s->insts.data[inst].parent))) continue;
        u32 length = 0;
        for (u32 up = i + 1; up != 0; up = bases[up - 1].through) ++length;
        if (length > cap) return 0;
        u32 at = length;
        for (u32 up = i + 1; up != 0; up = bases[up - 1].through) path[--at] = bases[up - 1].self;
        return length;
    }
    return 0;
}

namespace {

// Whether class definition `def` (of `env`) declares a constructor with the parameters of `inherited`, which hides that one of
// a base, explicit or not ([namespace.udecl]).
static bool own_constructor_takes_the_same(Sema* s, u32 def, u32 env, const Type& inherited) {
    const u32 scope = s->p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? s->p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 128; x = s->p->decls.data[x].prev_named, ++steps) {
        const Decl& d = s->p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function) continue;
        const QualType type = decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) continue;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function || ft.c != inherited.c || (ft.flags & kTypeVariadic) != (inherited.flags & kTypeVariadic)) continue;
        bool same = true;
        for (u32 i = 0; i < ft.c && same; ++i) same = canonical(s, s->type_lists.data[ft.b + i]) == canonical(s, s->type_lists.data[inherited.b + i]);
        if (same) return true;
    }
    return false;
}

// The same for constructor template `brought` of a base (of `inst`).
static bool own_template_takes_the_same(Sema* s, u32 def, u32 env, u32 brought, u32 inst) {
    const u32 scope = s->p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? s->p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 128; x = s->p->decls.data[x].prev_named, ++steps) {
        const Decl& d = s->p->decls.data[x];
        if (d.scope == scope && d.kind == DeclKind::FunctionTemplate && template_hides_brought(s, x, env, brought, inst) == 1) return true;
    }
    return false;
}

Rank constructor_conversion(Sema* s, const Expr& arg, const Type& to, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, to.a, to.d, &def, &env, &why)) {
        // (A class declared and not defined, not a template's: no constructor to convert by.)
        if (why == Why::Incomplete && to.d == 0 && !(p->decls.data[to.a].flags & (kDeclTemplated | kDeclSpecialization))) return Rank::None;
        return Rank::Unknown;
    }
    bool unknown = false;
    bool any = false;
    u32 steps = 0;
    InheritedBase inherited[kMaxInheritedBases];  // plain-data-ok: inherited_bases fills those it counts
    u32 through = 0;                              // the entry of them that the one looked at is inherited through, + 1
    // The constructors of class definition `of` (in `of_env`) that the one argument converts to.
    // (Of a base whose constructors are inherited, `base_self`: not the ones that copy or move it.)
    auto scan = [&](u32 of, u32 of_env, QualType base_self) {
        u32 scope = p->decls.data[of].own_scope;
        const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
        for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
            const Decl& d = p->decls.data[x];
            if (d.scope != scope) continue;
            if (++steps > 128) {
                unknown = true;
                return;
            }
            if (d.kind == DeclKind::FunctionTemplate && d.target != 0 && p->decls.data[d.target].kind == DeclKind::Function && depth < 4) {
                // A constructor template: with its arguments deduced from the one argument, a
                // constructor like any other.
                u32 fn = d.target;
                bool hidden = base_self != 0 && own_template_takes_the_same(s, def, env, x, of_env);
                for (u32 up = through; up != 0 && !hidden; up = inherited[up - 1].through)
                    hidden = own_template_takes_the_same(s, inherited[up - 1].def, inherited[up - 1].env, x, of_env);
                if (hidden) continue;
                bool conditional = explicit_is_conditional(s, fn);
                if (!conditional && (has_keyword(s, x, Kw::explicit_) || has_keyword(s, fn, Kw::explicit_))) continue;
                {
                    // (A first parameter of a type the template's parameters are not in, that the
                    // argument does not convert to without another constructor: not this one.
                    // FCbAttachment's "TInPlaceType<FBinaryValue>, ArgTypes&&...".)
                    QualType written = decl_type_written(s, fn);
                    const Type wt = written != 0 ? type_of(s, type_of(s, written).canonical) : Type{};
                    QualType first = wt.kind == TypeKind::Function && wt.c != 0 ? s->type_lists.data[wt.b] : 0;
                    if (first != 0 && !is_unresolved(s, first) && convert(s, arg, first, false, false, depth + 1).rank == Rank::None) continue;
                }
                u32 made = 0;
                int deduced = deduce_call(s, x, of_env, nullptr, 0, &arg, 1, &made);
                if (deduced == 0) continue;
                if (conditional) {
                    // "explicit(condition)": asked with the arguments deduced.
                    int is_explicit = deduced == 1 ? explicit_in(s, fn, made) : -1;
                    if (is_explicit == 1 || is_explicit == -2) continue;
                    if (is_explicit < 0) {
                        unknown = true;
                        continue;
                    }
                }
                QualType type = deduced == 1 ? decl_type(s, fn, made) : 0;
                const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                // (Its parameters after the first given by default: "FPCGAttributeIdentifier(const
                // T& InName, FPCGMetadataDomainID InMetadataDomainID = Default)".)
                u32 declared = 0;
                bool pack = false;
                u32 needed = ft.kind == TypeKind::Function ? required_params(s, fn, &declared, &pack) : 0;
                // (One that needs more arguments takes not one: "pair(_Other1&&, _Other2&&)".)
                if (ft.kind == TypeKind::Function && !pack && declared == ft.c && needed > 1) continue;
                if (ft.kind != TypeKind::Function || ft.c == 0 || (ft.c != 1 && (pack || declared != ft.c))) {
                    unknown = true;
                    continue;
                }
                if (base_self != 0 && copies_the_class(s, s->type_lists.data[ft.b], base_self, type_record(s, to.a, to.d))) continue;
                Conv c = convert(s, arg, s->type_lists.data[ft.b], false, false, depth + 1);
                if (c.rank == Rank::Unknown) unknown = true;
                if (c.rank != Rank::None && c.rank != Rank::Unknown) any = true;
                continue;
            }
            if (d.kind != DeclKind::Function) {
                unknown = true;  // a constructor template: what it takes is deduced
                continue;
            }
            if (never_implicit(s, x, of_env)) continue;
            QualType type = decl_type(s, x, of_env);
            if (type == 0 || is_unresolved(s, type)) {
                unknown = true;
                continue;
            }
            const Type ft = canonical_type(s, type);
            u32 count = 0;
            bool pack = false;
            u32 needed = required_params(s, x, &count, &pack);
            if (ft.kind == TypeKind::Function && pack && ft.c >= count && needed + (ft.c - count) > 1) {
                // (A parameter pack of the class's, expanded here, "TMultiComponentData(T... InData)":
                // its elements each needed too, more than one argument in all.)
                continue;
            }
            // (A pack that has one element here, or none: the parameters are those of the function's type.)
            if (ft.kind != TypeKind::Function || (pack ? ft.c < count : count != ft.c)) {
                unknown = true;
                continue;
            }
            const bool ellipsis = ft.c == 0 && (ft.flags & kTypeVariadic) != 0;  // ("Any(...)" takes whatever there is)
            if ((ft.c == 0 && !ellipsis) || needed > 1) continue;
            // (One whose requires-clause does not hold is none of the instance's: the iterator's
            // "It(It<!C>) requires C" of a non-const one. Asked only of one that takes one
            // argument: TTuple's "TTuple() requires (std::is_default_constructible_v<Types> && ...)"
            // takes none, whatever its clause says.)
            if (has_trailing_requires(s, x)) {
                int holds = trailing_clause_holds(s, x, of_env);
                if (holds == 0) continue;
                if (holds < 0) {
                    unknown = true;
                    continue;
                }
            }
            if (ellipsis) {
                any = true;
                continue;
            }
            QualType first = s->type_lists.data[ft.b];
            if (base_self != 0) {
                if (copies_the_class(s, first, base_self, type_record(s, to.a, to.d))) continue;
                bool hidden = own_constructor_takes_the_same(s, def, env, ft);
                for (u32 up = through; up != 0 && !hidden; up = inherited[up - 1].through)
                    hidden = own_constructor_takes_the_same(s, inherited[up - 1].def, inherited[up - 1].env, ft);
                if (hidden) continue;
            }
            Conv c = convert(s, arg, first, false, false, depth + 1);
            if (c.rank == Rank::Unknown) unknown = true;
            if (c.rank != Rank::None && c.rank != Rank::Unknown) any = true;
        }
    };
    scan(def, env, 0);
    // A using-declaration that inherits a base's constructors: the base's, and its own base's if
    // it inherits them in turn.
    if (!unknown && !any && inherits_constructors(s, def)) {
        u32 inherited_count = 0;
        const bool all = inherited_bases(s, def, env, inherited, &inherited_count, &why);
        for (u32 i = 0; i < inherited_count && !unknown && !any; ++i) {
            through = inherited[i].through;
            scan(inherited[i].def, inherited[i].env, inherited[i].self);
        }
        if (!all && !any) unknown = true;
    }
    // One constructor that takes it is enough for a conversion by a constructor: if others may
    // too, the conversion is ambiguous, which ranks as one by a constructor all the same
    // ([over.best.ics]); which constructor makes the object is decided where it is made.
    return any ? Rank::User : unknown ? Rank::Unknown : Rank::None;
}

// `arg`'s category as conversion_functions takes it, where 0 is one that is not told: a prvalue is an rvalue object.
static u8 object_category(const Expr& arg) { return arg.category == kPrvalue ? u8{kXvalue} : arg.category; }

// A conversion function of a class or of a base of it, one that a derived class does not hide.
struct ConversionFound {
    Entity cls;       // the class it is a member of
    u32 decl;
    u32 inst;
    QualType target;  // what it converts to, canonical
    u32 quals;        // what it takes the object as, kTypeConst, kTypeVolatile, kTypeRefLValue and kTypeRefRValue
    bool is_explicit;
    bool repeated;    // of a base that the class has twice
    bool in_virtual;  // found on a way through a virtual base only
    bool is_template; // `inst` is of a template, deduced in `env`: conversions_with_templates
    u32 env;
};
UC_ASSERT_PLAIN_DATA(ConversionFound);
const u32 kConversionsKept = 16;

// Those of virtual bases that a class on one of the ways to them hides.
struct ConversionsHidden {
    u32 decls[kConversionsKept];
    u32 insts[kConversionsKept];
    u32 count;
};
UC_ASSERT_PLAIN_DATA(ConversionsHidden);

// Whether class `cls` or a base of it declares a conversion function, or may.
static bool may_convert(Sema* s, Entity cls, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    u32 count = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    if (depth > 64 || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return true;
    const u32 scope = s->p->decls.data[def].own_scope;
    if (scope == 0 || s->p->names.find((u64{scope} << 32) | kNameConversion) != nullptr) return true;
    for (u32 i = 0; i < count; ++i) {
        if (bases[i].decl == 0 || may_convert(s, Entity{bases[i].decl, bases[i].inst}, depth + 1)) return true;
    }
    return false;
}

// Whether "using Base::operator int;" in class `cls` changes nothing about which functions convert it: its bases that have any stand in
// one line, so it chooses between none of theirs, and those are looked at with the bases.
static bool brings_the_only_ones(Sema* s, Entity cls) {
    for (u32 steps = 0; steps < 64; ++steps) {
        u32 def = 0;
        u32 env = 0;
        u32 count = 0;
        Why why = Why::None;
        const BaseSpec* bases = nullptr;
        if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return false;
        Entity next = {};
        u32 converting = 0;
        for (u32 i = 0; i < count; ++i) {
            if (bases[i].decl == 0) return false;
            const Entity base = {bases[i].decl, bases[i].inst};
            if (count > 1 && !may_convert(s, base, 0)) continue;
            next = base;
            ++converting;
        }
        if (converting > 1) return false;
        if (converting == 0) return true;
        cls = next;
    }
    return false;
}

// Beside the flags of a function type, what object_flags tells of an explicit object parameter: it takes the object by value, or it is of a
// class the object's is derived from.
constexpr u32 kObjectByValue = 1u << 30;
constexpr u32 kObjectPart = 1u << 29;

static u32 object_flags(Sema* s, u32 fn, const Type& ft, QualType object = 0);

// The conversion functions of class `from` and of its bases, [class.conv.fct]/5: one of a base is hidden by one of
// the derived class that converts to the same type. `hiding` of those in `out` are of classes derived from this one. False where
// the whole set is not told, for a template too unless `without_templates` says that those are no matter. With
// `hiding_alone` the set only says what is hidden, so a "&", "&&" or deleted one is in it like any other.
static bool conversion_functions_from(Sema* s, Entity from, bool without_templates, bool hiding_alone, bool in_virtual, ConversionFound* out, u32* count, ConversionsHidden* unseen, const u32* hiding, u32 hiding_count, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > 64 || !class_pattern(s, from.decl, from.inst, &def, &env, &why)) return false;
    u32 scope = p->decls.data[def].own_scope;
    if (scope == 0) return false;
    u32 below[kConversionsKept] = {};  // those that hide a base's: the ones passed in and the class's own
    u32 below_count = hiding_count;
    for (u32 i = 0; i < hiding_count; ++i) below[i] = hiding[i];
    const u32* found = p->names.find((u64{scope} << 32) | kNameConversion);
    u32 first_own = *count;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (d.kind == DeclKind::FunctionTemplate && without_templates) continue;
        if (d.kind == DeclKind::Function && (d.flags & kDeclTemplated) && without_templates) continue;
        if (d.kind == DeclKind::UsingDecl && brings_the_only_ones(s, from)) continue;
        if (d.kind != DeclKind::Function || (d.flags & kDeclTemplated) || has_trailing_requires(s, x)) return false;
        const DeclSyntax* syntax = syntax_or_null(s, x);
        if (syntax == nullptr || (!hiding_alone && (syntax->extra & kSyntaxDeleted))) return false;
        QualType type = decl_type(s, x, env);
        QualType target = conversion_target(s, x, env);
        int is_explicit = explicit_in(s, x, env);
        if (type == 0 || target == 0 || is_unresolved(s, type) || is_unresolved(s, target) || is_explicit < 0) return false;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function) return false;
        const u32 part = depth != 0 && has_explicit_object_param(p, x) ? kObjectPart : 0u;
        const u32 binds = object_flags(s, x, ft) & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue | kObjectByValue);
        ConversionFound one = {from, x, env, canonical(s, target), binds | part, is_explicit != 0, false, in_virtual};
        // (Declared in the class and again where it is defined: one function.)
        bool again = false;
        for (u32 i = first_own; i < *count; ++i) again = again || (out[i].target == one.target && out[i].quals == one.quals);
        if (again) continue;
        bool hidden = false;
        for (u32 i = 0; i < hiding_count; ++i) hidden = hidden || out[hiding[i]].target == one.target;
        if (hidden && in_virtual) {
            if (unseen->count == kConversionsKept) return false;
            unseen->decls[unseen->count] = x;
            unseen->insts[unseen->count++] = env;
        }
        if (hidden) continue;
        if (*count == kConversionsKept || below_count == kConversionsKept) return false;
        for (u32 i = 0; i < first_own; ++i) {
            if (out[i].decl == x && out[i].inst == env) one.repeated = true;
        }
        below[below_count++] = *count;
        out[(*count)++] = one;
    }
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
    for (u32 i = 0; i < base_count; ++i) {
        BaseSpec base = bases[i];
        if (base.decl == 0) return false;
        if (!conversion_functions_from(s, Entity{base.decl, base.inst}, without_templates, hiding_alone, in_virtual || base.is_virtual, out, count, unseen, below, below_count, depth + 1)) return false;
    }
    return true;
}

// What Sema::no_conversions says of a class: neither it nor a base of it has a conversion function, or none but, maybe, templates.
enum : u32 { kNoConversions = 1, kOnlyConversionTemplates = 2 };

// The same for the whole class. One of a virtual base is hidden if it is on any way there, and is there once however many lead to it.
static bool all_conversion_functions(Sema* s, Entity from, bool without_templates, ConversionFound* out, u32* count, bool hiding_alone = false) {
    // (Most classes have none, nor has any of their bases.)
    const u64 key = (u64{from.inst} << 32) | from.decl;
    const u32* none = s->no_conversions.find(key);
    if (none != nullptr && (*none == kNoConversions || without_templates)) return true;
    ConversionsHidden unseen = {};
    const u32 before = *count;
    if (!conversion_functions_from(s, from, without_templates, hiding_alone, false, out, count, &unseen, nullptr, 0, 0)) return false;
    if (*count == before) {
        s->no_conversions.put(key, without_templates ? kOnlyConversionTemplates : kNoConversions);
        return true;
    }
    u32 kept = 0;
    for (u32 i = 0; i < *count; ++i) {
        ConversionFound one = out[i];
        bool drop = false;
        for (u32 k = 0; k < unseen.count && one.in_virtual; ++k) drop = drop || (unseen.decls[k] == one.decl && unseen.insts[k] == one.inst);
        if (drop) continue;
        for (u32 k = 0; k < kept && one.repeated && !drop; ++k) {
            if (out[k].decl != one.decl || out[k].inst != one.inst) continue;
            u32 subobjects = 0;
            bool is_virtual = false;
            if (!base_subobjects(s, one.cls, from, &subobjects, &is_virtual)) return false;
            out[k].repeated = subobjects > 1 && !is_direct_base(s, from, one.cls);  // (cl.exe and clang-cl take the direct base's)
            drop = true;
        }
        one.repeated = false;
        if (!drop) out[kept++] = one;
    }
    *count = kept;
    return true;
}

// Whether class `cls` is known whole and each conversion function it or a base has is to something that is no class, nor a reference to one.
// (With `part`, a class: that is not that one, nor one derived from it.)
static bool never_converts_to_class(Sema* s, Entity cls, QualType part = 0) {
    if (cls.inst != 0 && (s->insts.data[cls.inst].flags & (kInstDependent | kInstRaw))) return false;
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (!all_conversion_functions(s, cls, false, found, &count)) return false;
    for (u32 i = 0; i < count; ++i) {
        if (found[i].target == 0 || is_unresolved(s, found[i].target) || (s->p->decls.data[found[i].decl].flags & kDeclTemplated)) return false;
        Type to = canonical_type(s, found[i].target);
        if (to.kind == TypeKind::LValueRef || to.kind == TypeKind::RValueRef) to = canonical_type(s, to.a);
        if (to.kind != TypeKind::Record) continue;
        if (part == 0) return false;
        const Type pc = canonical_type(s, part);
        bool derived = false;
        Why why = Why::None;
        if (pc.kind != TypeKind::Record || (tag_key(s, to.a) == tag_key(s, pc.a) && to.d == pc.d)) return false;
        if (is_base_of(s, Entity{pc.a, pc.d}, Entity{to.a, to.d}, &derived, &why, 0) ? derived : why != Why::Incomplete) return false;
    }
    return true;
}

const u8 kCategoryUntold = 3;  // (of an object given as a type alone)

// Whether one of them has a ref-qualifier.
static bool any_ref_qualified(const ConversionFound* found, u32 count) {
    for (u32 i = 0; i < count; ++i) {
        if (found[i].quals & (kTypeRefLValue | kTypeRefRValue)) return true;
    }
    return false;
}

// Whether an object of value category `category` with the qualifiers `quals` can be converted by it.
static bool takes_object(const ConversionFound& one, u32 quals, u8 category) {
    if (category == kLvalue ? (one.quals & kTypeRefRValue) != 0 : (one.quals & kTypeRefLValue) && (one.quals & (kTypeConst | kTypeVolatile)) != kTypeConst) return false;
    return (!(quals & kQualConst) || (one.quals & kTypeConst)) && (!(quals & kQualVolatile) || (one.quals & kTypeVolatile));
}

// Which of two conversion functions binds the object better, by the flags of object_flags: -1 the first, 1 the second, 0 neither.
// (A "&&" one before a "const&" one for an rvalue, but not before one with no "&" or "&&", [over.ics.rank]/3.2.3; then the less
// qualified, for any two.)
static int compare_object(u32 a, u32 b) {
    const u32 refs = kTypeRefLValue | kTypeRefRValue;
    if (((a ^ b) & kObjectPart) != 0) return (a & kObjectPart) != 0 ? 1 : -1;
    if (((a | b) & kObjectByValue) != 0) return 0;
    if ((a & refs) != 0 && (b & refs) != 0 && ((a ^ b) & kTypeRefRValue) != 0) return (a & kTypeRefRValue) != 0 ? -1 : 1;
    const u32 quals = kTypeConst | kTypeVolatile;
    if (((a ^ b) & quals) == 0) return 0;
    return (a & quals & ~b) == 0 ? -1 : (b & quals & ~a) == 0 ? 1 : 0;
}

// What a conversion function `fn` of type `ft` binds its object by, as the flags of a function type: its qualifiers, or those of the
// parameter "this const D& self" where it is declared with one (an object by value: as a const one). `object`: the type of the
// object, or a reference to it that tells its category, for which `ft` is the type of the instance where the function is a template.
static u32 object_flags(Sema* s, u32 fn, const Type& ft, QualType object) {
    if (!has_explicit_object_param(s->p, fn) || ft.c == 0) return ft.flags;
    const Type oc = object != 0 ? canonical_type(s, object) : Type{};
    const bool category_told = oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef;
    const QualType whole = object == 0 ? 0 : canonical(s, category_told ? oc.a : object) & ~kQualMask;
    const QualType self = canonical(s, s->type_lists.data[ft.b]);
    const Type sc = type_of(s, self);
    const bool refers = sc.kind == TypeKind::LValueRef || sc.kind == TypeKind::RValueRef;
    const QualType bound = canonical(s, refers ? sc.a : self);
    if (!category_told && (s->p->decls.data[fn].flags & kDeclTemplated) != 0) {
        // (One the template deduces: "this S&& s" is any object, "this S& s" a named one, const or not.)
        const QualType written = decl_type_written(s, fn);
        const Type wt = written != 0 ? canonical_type(s, written) : Type{};
        const Type rt = wt.kind == TypeKind::Function && wt.c != 0 ? canonical_type(s, s->type_lists.data[wt.b]) : Type{};
        if ((rt.kind == TypeKind::LValueRef || rt.kind == TypeKind::RValueRef) && canonical_type(s, rt.a).kind == TypeKind::Param) {
            if (rt.kind == TypeKind::LValueRef) return kTypeRefLValue | kTypeConst;
            return qt_quals(canonical(s, rt.a)) == 0 ? kTypeConst : kTypeRefRValue | kTypeConst;
        }
    }
    const u32 part = whole != 0 && (bound & ~kQualMask) != whole ? kObjectPart : 0u;
    if (!refers) return kTypeConst | kTypeVolatile | kObjectByValue | part;
    const u32 quals = qt_quals(bound);
    u32 flags = (sc.kind == TypeKind::LValueRef ? kTypeRefLValue : kTypeRefRValue) | part;
    if (quals & kQualConst) flags |= kTypeConst;
    if (quals & kQualVolatile) flags |= kTypeVolatile;
    return flags;
}

// Whether conversion function `x`, no template, of instance `env` is out of the question by constraints: its requires-clause does not
// hold, or another of the class, alike in what it converts and to what, holds and is more constrained, [over.match.best]/2.
static bool constraints_leave_out(Sema* s, u32 x, u32 env) {
    const Parser* p = s->p;
    const bool constrained = has_trailing_requires(s, x);
    if (constrained && trailing_clause_holds(s, x, env) == 0) return true;
    const u32 scope = p->decls.data[x].scope;
    const u32* named = p->names.find((u64{scope} << 32) | kNameConversion);
    u32 flags = 0;
    QualType target = 0;
    for (u32 other = named != nullptr ? *named : 0, steps = 0; other != 0 && steps < 128; other = p->decls.data[other].prev_named, ++steps) {
        const Decl& d = p->decls.data[other];
        if (other == x || d.scope != scope || d.kind != DeclKind::Function || (d.flags & kDeclTemplated) || !has_trailing_requires(s, other)) continue;
        if (target == 0) {
            const QualType type = decl_type(s, x, env);
            target = conversion_target(s, x, env);
            if (type == 0 || target == 0 || is_unresolved(s, type) || is_unresolved(s, target)) return false;
            flags = object_flags(s, x, canonical_type(s, type));
        }
        const QualType other_type = decl_type(s, other, env);
        const QualType other_target = conversion_target(s, other, env);
        if (other_type == 0 || other_target == 0 || is_unresolved(s, other_type) || is_unresolved(s, other_target)) continue;
        if (canonical(s, other_target) != canonical(s, target) || object_flags(s, other, canonical_type(s, other_type)) != flags) continue;
        if (trailing_clause_holds(s, other, env) == 1 && (!constrained || trailing_clause_order(s, other, x) < 0)) return true;
    }
    return false;
}

// Whether conversion function `x` of instance `env` is one of `found`, or is one of them declared again.
static bool conversion_is_among(Sema* s, const ConversionFound* found, u32 count, u32 x, u32 env) {
    for (u32 i = 0; i < count; ++i) {
        if (found[i].inst != env) continue;
        if (found[i].decl == x) return true;
        if (s->p->decls.data[found[i].decl].scope == s->p->decls.data[x].scope && canonical(s, conversion_target(s, x, env)) == found[i].target) return true;
    }
    return false;
}

// Whether an object of class `from` can be made into `to` by one of its conversion functions,
// its bases' included.
// The conversion function that converts, where it is the only one: *pick_fn (0 if none was
// told, ~0u once two may, or a template that may not), and the conversion after it in *pick.
void conversion_functions(Sema* s, Entity from, QualType to, bool contextual, u32 depth, bool* any, bool* unknown, u32* pick_fn, Conv* pick,
                          QualType* pick_target, u8 category = 0, u32 object_quals = 0, const ConversionFound* visible = nullptr,
                          u32 visible_count = 0, const Entity* whole = nullptr) {
    const Parser* p = s->p;
    if (depth > 16) {
        *unknown = true;
        return;
    }
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, from.decl, from.inst, &def, &env, &why)) {
        // (A class that is never defined, or a template's that is not, converts to nothing.)
        if (why != Why::Incomplete || from.decl == 0) *unknown = true;
        return;
    }
    if (whole == nullptr) whole = &from;  // (the object's own class, of which this is a base)
    // The object's type for a function that takes it as a parameter, once one is seen.
    QualType object = 0;
    u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
    QualType picked_to = 0;  // what the template in *pick_fn converts to
    u32 steps = 0;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || (d.kind == DeclKind::UsingDecl && brings_the_only_ones(s, from))) continue;
        if (++steps > 128 || (d.kind != DeclKind::Function && d.kind != DeclKind::FunctionTemplate)) {
            *unknown = true;
            continue;
        }
        if (d.kind == DeclKind::Function && (d.flags & kDeclTemplated)) continue;  // the template's own function
        if (visible != nullptr && d.kind == DeclKind::Function && !conversion_is_among(s, visible, visible_count, x, env)) continue;  // (hidden)
        const bool by_parameter = category != 0 && has_explicit_object_param(p, d.kind == DeclKind::FunctionTemplate ? d.target : x);
        if (by_parameter && object == 0)
            object = type_reference(s, type_record(s, tag_key(s, whole->decl), whole->inst) | object_quals, category != kLvalue);
        if (d.kind == DeclKind::FunctionTemplate) {
            // A template: to the class wanted, if its arguments are deduced from that.
            const Type wanted = canonical_type(s, to);
            if (wanted.kind == TypeKind::LValueRef && d.target != 0) {
                // (A reference that only an lvalue binds to, "int64&": a function that is not
                // written to return a reference gives none, whatever is deduced.)
                u32 referent_quals = qt_quals(canonical(s, wanted.a));
                bool const_ref = (referent_quals & kQualConst) != 0 && (referent_quals & kQualVolatile) == 0;
                QualType pattern = conversion_target(s, d.target, env);
                TypeKind pattern_kind = pattern != 0 ? canonical_type(s, pattern).kind : TypeKind::Unresolved;
                if (!const_ref && pattern_kind != TypeKind::LValueRef && pattern_kind != TypeKind::Unresolved) continue;
            }
            if (wanted.kind == TypeKind::RValueRef && d.target != 0) {
                // (An rvalue reference: a function written to return an lvalue reference is no
                // candidate, [over.match.ref]/1.1. TArray<TObjectPtr<T>>'s "operator
                // TArray<T*>&()" for TSet's "TSet(TArray<T*>&&)".)
                QualType pattern = conversion_target(s, d.target, env);
                if (pattern != 0 && canonical_type(s, pattern).kind == TypeKind::LValueRef) continue;
            }
            u32 made = 0;
            int fits = !contextual && d.target != 0 && has_keyword(s, d.target, Kw::explicit_) && !explicit_is_conditional(s, d.target)
                           ? 0
                           : deduce_conversion(s, x, env, wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef ? wanted.a : to,
                                               &made, by_parameter ? object : 0);
            if (fits == 1 && !contextual && never_implicit(s, d.target, made)) fits = 0;
            if (fits == 1 && wanted.kind == TypeKind::LValueRef) {
                // (An lvalue more qualified than the reference is no object of it, "operator const T&()" for an "A&"; and a "const A&" is
                // bound to a copy at most, which a "volatile" one is not for.)
                const Type gives = canonical_type(s, conversion_target(s, d.target, made));
                const u32 wanted_quals = qt_quals(canonical(s, wanted.a));
                if (gives.kind == TypeKind::LValueRef && (qt_quals(canonical(s, gives.a)) & ~wanted_quals) != 0 && wanted_quals != kQualConst) fits = 0;
            }
            const QualType made_type = fits == 1 && (category != 0 || object_quals != 0) ? decl_type(s, d.target, made) : 0;
            const Type made_function = made_type != 0 && !is_unresolved(s, made_type) ? canonical_type(s, made_type) : Type{};
            const u32 made_flags =
                by_parameter && made_function.kind == TypeKind::Function ? object_flags(s, d.target, made_function, object) : made_function.flags;
            if (made_function.kind == TypeKind::Function && (by_parameter || !has_explicit_object_param(p, d.target))) {
                // (As for a function that is no template, below: by what its qualifiers let the object be.)
                const bool any_object = (made_flags & kTypeConst) != 0 && (made_flags & kTypeVolatile) == 0;
                if (category == kLvalue && (made_flags & kTypeRefRValue)) continue;
                if (category != 0 && category != kLvalue && (made_flags & kTypeRefLValue) && !any_object) continue;
                if ((object_quals & kQualConst) && !(made_flags & kTypeConst)) continue;
            }
            if (fits < 0) *unknown = true;
            if (fits == 1) *any = true;
            if (fits == 1 && pick_fn != nullptr && *pick_fn != 0 && *pick_fn != ~0u && p->decls.data[*pick_fn].kind == DeclKind::FunctionTemplate && category != 0 &&
                category != kLvalue && (made_flags & (kTypeRefLValue | kTypeRefRValue)) && picked_to != 0 && picked_to == canonical(s, conversion_target(s, d.target, made))) {
                // ("operator T() const&" beside "operator T() &&", of an rvalue: the second, and what follows is the same.)
                if (made_flags & kTypeRefRValue) *pick_fn = x;
                continue;
            }
            if (fits != 0 && pick_fn != nullptr) {
                // (The only one, made for the type wanted: that template, nothing converted after
                // it. Made for two types, FVariant's "operator T()" to an FName and to an FString,
                // it is two functions, which tell two conversions apart no better.)
                bool only = fits == 1 && *pick_fn == 0;
                *pick_fn = only ? x : ~0u;
                if (only && made_type != 0) picked_to = canonical(s, conversion_target(s, d.target, made));
                if (only) *pick = conv_of(Rank::Exact);
                if (only) *pick_target = 0;
            }
            continue;
        }
        // ("explicit(condition)" as the condition is in the class: "explicit(false)" converts.)
        int is_explicit = contextual ? 0 : explicit_in(s, x, env);
        if (is_explicit < 0) *unknown = true;
        if (is_explicit != 0) continue;
        // ("operator bool() const requires (Select != 0)": a function whose clause does not hold
        // is no candidate.)
        if (constraints_leave_out(s, x, env)) continue;
        QualType target = conversion_target(s, x, env);
        if (target == 0 || is_unresolved(s, target)) {
            *unknown = true;
            continue;
        }
        if (contextual && has_keyword(s, x, Kw::explicit_)) {
            // (An explicit one gives the number or enumeration it is declared with and no other, [over.match.conv]/1: no bool is made of its double.)
            const auto held = [&](QualType type) {
                const Type c = canonical_type(s, type);
                return canonical(s, c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef ? c.a : type) & ~kQualMask;
            };
            const QualType wanted = held(to);
            const QualType given = held(target);
            const TypeKind kind = canonical_type(s, wanted).kind;
            const TypeKind from_kind = canonical_type(s, given).kind;
            const bool counted = kind == TypeKind::Builtin || kind == TypeKind::Enum || from_kind == TypeKind::Builtin || from_kind == TypeKind::Enum;
            if (counted && from_kind != TypeKind::Record && wanted != given && explicit_in(s, x, env) == 1) continue;
        }
        if (category != 0) {
            // (A function declared "&&" is no candidate for an lvalue, one declared "&" none for an rvalue,
            // [over.match.funcs]/5: "operator It() &&" of a class an lvalue of which is converted.)
            QualType declared = decl_type(s, x, env);
            Type dt = declared != 0 && !is_unresolved(s, declared) ? canonical_type(s, declared) : Type{};
            if (by_parameter && dt.kind == TypeKind::Function) dt.flags = static_cast<decltype(dt.flags)>(object_flags(s, x, dt, object) & 0xffff);
            const bool any_object = (dt.flags & kTypeConst) != 0 && (dt.flags & kTypeVolatile) == 0;  // ("const &": an rvalue too)
            if (dt.kind == TypeKind::Function && (((dt.flags & kTypeRefRValue) && category == kLvalue) || ((dt.flags & kTypeRefLValue) && category != kLvalue && !any_object))) continue;
        }
        if (object_quals != 0 && (by_parameter || !has_explicit_object_param(p, x))) {
            // (A function that is not const is no candidate for a const object, nor one that is not volatile for a volatile
            // one, [over.match.funcs]/4: "const C" to int, of "operator int()" without const.)
            QualType declared = decl_type(s, x, env);
            Type dt = declared != 0 && !is_unresolved(s, declared) ? canonical_type(s, declared) : Type{};
            if (by_parameter && dt.kind == TypeKind::Function) dt.flags = static_cast<decltype(dt.flags)>(object_flags(s, x, dt, object) & 0xffff);
            if (dt.kind == TypeKind::Function) {
                u32 have = ((dt.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((dt.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u);
                if ((object_quals & ~have) != 0) continue;
            }
        }
        // (An rvalue reference wanted: a function that returns an lvalue reference is no candidate,
        // [over.match.ref]/1.1, "const int&&" from a class with "operator int&()".)
        if (canonical_type(s, to).kind == TypeKind::RValueRef && canonical_type(s, target).kind == TypeKind::LValueRef) continue;
        Conv c = convert(s, expr_of_declared(s, target, false), to, false, false, depth + 1);
        if (c.rank == Rank::Unknown) *unknown = true;
        if (c.rank != Rank::None && c.rank != Rank::Unknown) *any = true;
        if (c.rank != Rank::None && pick_fn != nullptr) {
            // (Several to one type, "operator T() const" and "operator T() const volatile" of
            // std::atomic: what follows is the same whichever makes it.)
            bool same = *pick_fn != 0 && *pick_fn != ~0u && *pick_target == canonical(s, target);
            if (!same) {
                *pick_fn = *pick_fn == 0 && c.rank != Rank::Unknown ? x : ~0u;
                *pick = c;
                *pick_target = canonical(s, target);
            } else if (p->decls.data[*pick_fn].scope == d.scope) {
                // (The one that binds the object better: another conversion of it is through that one too.)
                const Type one = canonical_type(s, decl_type_written(s, x));
                const Type other = canonical_type(s, decl_type_written(s, *pick_fn));
                if (one.kind == TypeKind::Function && other.kind == TypeKind::Function && compare_object(object_flags(s, x, one), object_flags(s, *pick_fn, other)) < 0) *pick_fn = x;
            }
        }
    }
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why)) {
        *unknown = true;
        return;
    }
    ConversionFound own_visible[kConversionsKept] = {};
    if (visible == nullptr && (count > 1 || (count != 0 && found != nullptr))) {
        // (Of several classes: those that no other hides, where they are told.)
        u32 told = 0;
        if (all_conversion_functions(s, from, true, own_visible, &told, true)) {
            visible = own_visible;
            visible_count = told;
        }
    }
    for (u32 i = 0; i < count; ++i) {
        BaseSpec b = bases[i];
        if (b.decl == 0) {
            // A lambda's closure: a conversion to a pointer to its function where it captures
            // nothing, which makes no class ("struct proxy : Continuation" to function2's
            // function) and no other pointer.
            const Type wanted = canonical_type(s, to);
            const Type plain = wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef ? canonical_type(s, wanted.a) : wanted;
            const Type cc = canonical_type(s, b.inst);
            if (plain.kind == TypeKind::Record || cc.kind != TypeKind::Closure || !tok_is(s, p->nodes.data[cc.a].tok + 1, Tok::RSquare)) continue;
            int to_bool = closure_converts(s, b.inst, to);
            if (plain.kind == TypeKind::Builtin && plain.builtin == Builtin::Bool && to_bool != -1) {
                // (To bool: by its conversion to a pointer to its function, if it is no template.)
                if (to_bool == 1) {
                    *any = true;
                    if (pick_fn != nullptr) *pick_fn = ~0u;
                }
                continue;
            }
            // (To another number, or a pointer to an object: none.)
            const bool refers = wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef;
            if (closure_converts(s, b.inst, refers ? wanted.a : to) == 0) continue;
            *unknown = true;
            continue;
        }
        conversion_functions(s, Entity{b.decl, b.inst}, to, contextual, depth + 1, any, unknown, pick_fn, pick, pick_target, category, object_quals,
                             visible, visible_count, whole);
    }
}

// `arg` to a type that is not a reference, its top-level qualifiers aside.
}  // namespace

// Whether a lambda is generic, a template: "auto" parameters or "[]<class T>". 1 if it is, 0 if
// not, -1 if its parameters are not known yet. (`env` the instance its parameters are read in.)
int lambda_generic(Sema* s, u32 lambda, u32 env) {
    const Parser* p = s->p;
    const Node& ln = p->nodes.data[lambda];
    u32 written_less = skip_group(s, ln.tok, p->toks.count);
    if (written_less < p->toks.count && tok_is(s, written_less, Tok::Less)) return 1;
    u32 count = 0;
    for (u32 param = ln.ref; param != 0 && count < ln.op; param = p->decls.data[param].next, ++count) {
        QualType declared = expr_decl_type(s, param, env);
        if (declared != 0 && !is_unresolved(s, declared)) continue;
        const DeclSyntax* sx = syntax_or_null(s, param);
        bool generic = false;
        for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end && !generic; ++tok) generic = kw_at(s, tok) == Kw::auto_;
        if (generic) return 1;
        // (A pack of the template around it, "[](int, Args...)" in an instance: as many parameters as that has arguments, which
        // has no one type to read.)
        if (env == 0 || !(p->decls.data[param].flags & kDeclPack)) return -1;
    }
    return 0;
}

// Whether a lambda's closure type converts to `to`, a number or a pointer: 1 if it does, 0 if
// not, -1 if that is not known. One that captures nothing converts to a pointer to its function,
// which is never null; a generic one's conversion is a template, which deduces nothing for bool.
int closure_converts(Sema* s, QualType closure, QualType to) {
    const Type cc = canonical_type(s, closure);
    const Type t = canonical_type(s, to);
    if (cc.kind != TypeKind::Closure) return -1;
    if (!tok_is(s, s->p->nodes.data[cc.a].tok + 1, Tok::RSquare)) return 0;  // (one that captures has none)
    if (t.kind == TypeKind::Builtin && t.builtin == Builtin::Bool) {
        int generic = lambda_generic(s, cc.a, cc.d);
        return generic == 1 ? 0 : generic == 0 ? 1 : -1;
    }
    // (To a pointer to a function, which one: its own or a template's instance; to "void*", as
    // MSVC converts a pointer to a function. To any other number or pointer, none.)
    if (t.kind == TypeKind::Pointer) {
        const Type pointee = canonical_type(s, t.a);
        const int generic = lambda_generic(s, cc.a, cc.d);
        if (pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void) return generic == 1 ? 0 : generic == 0 ? 1 : -1;
        if (pointee.kind == TypeKind::Function) {
            if (generic == 1) return generic_lambda_gives(s, closure, t.a);
            const QualType fn =
                generic == 0 && !(pointee.flags & (kTypeNoexcept | kTypeVectorcall | kTypeVariadic)) ? closure_function_type(s, closure) : 0;
            return fn == 0 ? -1 : (canonical(s, fn) & ~kQualMask) == (canonical(s, t.a) & ~kQualMask) ? 1 : 0;
        }
    }
    return 0;
}

// Whether an object of class `cls` converts to `to`, a number or a pointer, by the conversion
// of a lambda's closure it derives from (function2's "bool(std::declval<T>())" of continuable's
// "struct proxy_continuable : Continuation"): 1 if it does, 0 if no base of it is such a closure
// that converts, -1 if that is not known.
int closure_base_converts(Sema* s, QualType cls, QualType to, u32 depth) {
    const Type c = canonical_type(s, cls);
    if (c.kind != TypeKind::Record || depth > 16) return -1;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return -1;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why)) return -1;
    int answer = 0;
    for (u32 i = 0; i < count && answer != 1; ++i) {
        int here = bases[i].decl != 0 ? closure_base_converts(s, type_record(s, tag_key(s, bases[i].decl), bases[i].inst), to, depth + 1)
                                       : closure_converts(s, bases[i].inst, to);
        if (here != 0) answer = here;
    }
    return answer;
}

// The function type a lambda's closure type converts to a pointer to: its function's, for a
// lambda that captures nothing and whose result and parameters are known (no pack). 0 if not.
QualType closure_function_type(Sema* s, QualType closure) {
    const Parser* p = s->p;
    if (closure == 0 || is_unresolved(s, closure)) return 0;
    const Type f = canonical_type(s, closure);
    if (f.kind != TypeKind::Closure) return 0;
    const Node& n = p->nodes.data[f.a];
    if (!tok_is(s, n.tok + 1, Tok::RSquare)) return 0;
    const QualType* result = s->closure_results.find(closure_key(f.a, f.d, f.b));
    QualType params[kMaxCallArgs] = {};
    u32 count = 0;
    bool known = result != nullptr && *result != 0 && !is_unresolved(s, *result) && n.op <= kMaxCallArgs;
    for (u32 param = n.ref; known && param != 0 && count < n.op; param = p->decls.data[param].next) {
        if (p->decls.data[param].flags & kDeclPack) known = false;
        QualType type = known ? expr_decl_type(s, param, f.d) : 0;
        known = known && type != 0 && !is_unresolved(s, type);
        if (known) params[count++] = canonical(s, type) & ~kQualMask;
    }
    return known ? type_function(s, *result, params, count, 0) : 0;
}

int closure_noexcept(Sema* s, QualType closure) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, closure);
    const int says = lambda_noexcept(s, c.a);
    if (says >= 0 || lambda_generic(s, c.a, c.d) != 0) return says;
    // "noexcept(condition)", which names the parameters' types at most.
    const Node& n = p->nodes.data[c.a];
    const u32 body = n.last != 0 ? p->nodes.data[n.last].tok : 0;
    for (u32 tok = n.tok; tok < body; ++tok) {
        if (tok_is(s, tok, Tok::LParen) || tok_is(s, tok, Tok::LSquare)) {
            const u32 after = skip_group(s, tok, body);
            if (after <= tok) return says;
            tok = after - 1;
            continue;
        }
        const u32* condition = kw_at(s, tok) == Kw::noexcept_ ? p->noexcepts.find(tok) : nullptr;
        if (condition == nullptr) continue;
        Env env = {};
        env.inst = c.d;
        Value value = {};
        Why why = Why::None;
        return *condition != 0 && !unevaluated_too_deep(s) && eval_truth_node(s, *condition, env, &value, &why) ? value.bits != 0 : says;
    }
    return says;
}

QualType closure_pointed_function(Sema* s, QualType closure) {
    const QualType function = closure_function_type(s, closure);
    if (function == 0 || closure_noexcept(s, closure) != 1) return function;
    const Type made = canonical_type(s, function);
    return type_function(s, made.a, s->type_lists.data + made.b, made.c, static_cast<u16>(made.flags | kTypeNoexcept));
}

namespace {

// Whether function type `from` is `to` made not to throw: a pointer to it converts to one to `to`,
// [conv.fctptr].
bool noexcept_dropped(Sema* s, QualType from, QualType to) {
    const Type f = type_of(s, canonical(s, from));
    const Type t = type_of(s, canonical(s, to));
    if (f.kind != TypeKind::Function || t.kind != TypeKind::Function || !(f.flags & kTypeNoexcept) || (t.flags & kTypeNoexcept)) return false;
    if ((f.flags | t.flags) & kTypeUnresolvedPart) return false;
    return canonical(s, type_function(s, f.a, s->type_lists.data + f.b, f.c, static_cast<u16>(f.flags & ~kTypeNoexcept))) == (canonical(s, to) & ~kQualMask);
}

// What the conversion functions of a class make of an object of it, where another class, or a reference to one, is wanted and no
// constructor of that class takes the object.
enum class Giver : u8 {
    Untold,   // no such function, or not all is known: not judged here
    None,
    One,
    Several,  // none is the best
};

// A conversion function that gives an object of the class wanted, or of one derived from it.
struct ClassGiver {
    u32 found;     // which one of the ConversionFound list
    Entity gives;  // the class
    u32 quals;     // the qualifiers of what it gives
    int depth;     // how many classes the wanted one is up, 0 for itself
    TypeKind refers;  // LValueRef, RValueRef, or None: an object
};
UC_ASSERT_PLAIN_DATA(ClassGiver);

// The conversion functions of class `from`, where some are templates, as they convert to class `wanted`. Not told, where one of a base may be
// hidden or a template returns a reference.
static bool conversions_with_templates(Sema* s, const Type& from, QualType wanted, ConversionFound* out, u32* count) {
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 all = 0;
    bool told = gather_conversions(s, from, wanted & ~kQualMask, false, list, &all) && all <= kConversionsKept;
    *count = 0;
    for (u32 i = 0; i < all && told; ++i) {
        const ConversionChoice& f = list[i];
        const TypeKind gives = canonical_type(s, f.gives).kind;
        const TypeKind object =
            gives == TypeKind::LValueRef || gives == TypeKind::RValueRef ? canonical_type(s, canonical_type(s, f.gives).a).kind : gives;
        if (f.deleted && object != TypeKind::Record) continue;  // (one that makes no class: "operator bool() = delete")
        bool hidden = false;
        for (u32 k = 0; k < i && !f.is_template; ++k) hidden = hidden || (!list[k].is_template && canonical(s, list[k].gives) == canonical(s, f.gives) && (list[k].cls.decl != f.cls.decl || list[k].cls.inst != f.cls.inst));
        told = !f.deleted && !hidden &&
               (!f.is_template || (gives != TypeKind::LValueRef && gives != TypeKind::RValueRef));
        ConversionFound one = {};
        one.cls = f.cls;
        one.decl = f.fn;
        one.inst = f.inst;
        one.target = canonical(s, f.gives);
        one.quals = f.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue | kObjectByValue | kObjectPart);
        one.is_explicit = f.is_explicit;
        one.is_template = f.is_template;
        one.env = f.env;
        out[(*count)++] = one;
    }
    temp_end(temp);
    return told;
}

// The best of those `takes` takes: by how it takes the object, then by the conversion of what it gives to the class.
template <typename Takes>
static Giver best_giver(Sema* s, const ConversionFound* found, const ClassGiver* givers, u32 count, const Takes& takes, u32* best) {
    const auto order = [&](const ClassGiver& a, const ClassGiver& b) {
        const int by_object = compare_object(found[a.found].quals, found[b.found].quals);
        if (by_object != 0) return by_object;
        if (a.depth == 0 && b.depth == 0) {
            const ConversionFound& one = found[a.found];
            const ConversionFound& other = found[b.found];
            if (one.is_template != other.is_template) return one.is_template ? 1 : -1;
            return one.is_template ? conversion_template_order(s, s->p->decls.data[one.decl].parent, one.env, s->p->decls.data[other.decl].parent, other.env) : 0;
        }
        if (a.depth == b.depth) return 0;
        if (a.depth == 0 || b.depth == 0) return a.depth == 0 ? -1 : 1;
        // (Of two classes derived from it the nearer, where the other is derived from that one.)
        const ClassGiver& near_one = a.depth < b.depth ? a : b;
        const ClassGiver& far_one = a.depth < b.depth ? b : a;
        if (base_distance(s, far_one.gives, near_one.gives, 0) <= 0) return 0;
        return a.depth < b.depth ? -1 : 1;
    };
    *best = count;
    for (u32 i = 0; i < count; ++i) {
        if (takes(givers[i]) && (*best == count || order(givers[i], givers[*best]) < 0)) *best = i;
    }
    if (*best == count) return Giver::None;
    for (u32 i = 0; i < count; ++i) {
        if (i != *best && takes(givers[i]) && order(givers[*best], givers[i]) >= 0) return Giver::Several;
    }
    return Giver::One;
}

// What `arg` becomes where `to` is wanted, a class or a reference to one. `made`: as the object is made or the reference bound,
// [dcl.init.ref]/5; else as overload choice sees it, [over.ics.ref], where the two differ in clang-cl: a reference is not bound there to
// an object of a derived class that is returned, and a T made for "T&&" of what gives a "const T" counts. *chosen is the function, and *after
// what follows it. `explicit_too`: not judged where an explicit function would be one of them, or `explicit_weighed` with the others.
static Giver class_giver(Sema* s, const Expr& arg, QualType to, bool made, bool explicit_too, u32 depth, ConversionFound* chosen, Conv* after,
                         bool explicit_weighed = false) {
    const Type tc = canonical_type(s, to);
    const bool refers = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef;
    const QualType wanted = refers ? canonical(s, tc.a) : canonical(s, to);
    const u32 quals = qt_quals(wanted);
    const u32 object = qt_quals(canonical(s, arg.type));
    const Type wt = type_of(s, wanted);
    const Type ft = canonical_type(s, arg.type);
    if (wt.kind != TypeKind::Record || ft.kind != TypeKind::Record || (quals & kQualVolatile) || (object & kQualVolatile)) return Giver::Untold;
    const bool lvalue_only = tc.kind == TypeKind::LValueRef && !(quals & kQualConst);
    if (base_distance(s, Entity{ft.a, ft.d}, Entity{wt.a, wt.d}, 0) != -1) return Giver::Untold;
    ConversionFound found[kConversionsKept] = {};
    u32 found_count = 0;
    if (!all_conversion_functions(s, Entity{ft.a, ft.d}, false, found, &found_count) &&
        (made || depth != 0 || !conversions_with_templates(s, ft, wanted, found, &found_count))) {
        return Giver::Untold;
    }
    if (arg.category == kCategoryUntold && any_ref_qualified(found, found_count)) return Giver::Untold;
    ClassGiver givers[kConversionsKept] = {};
    u32 count = 0;
    for (u32 i = 0; i < found_count; ++i) {
        if ((found[i].is_explicit && !explicit_too) || !takes_object(found[i], object, arg.category)) continue;
        const Type gives = canonical_type(s, found[i].target);
        const bool reference = gives.kind == TypeKind::LValueRef || gives.kind == TypeKind::RValueRef;
        const QualType given = reference ? canonical(s, gives.a) : found[i].target;
        const Type gc = type_of(s, given);
        if (gc.kind != TypeKind::Record) continue;
        const int up = gc.a == wt.a && gc.d == wt.d ? 0 : base_distance(s, Entity{gc.a, gc.d}, Entity{wt.a, wt.d}, 0);
        if (up == -1 || (up > 0 && found[i].is_explicit)) continue;  // (an explicit one gives the class itself or nothing)
        if (up < 0 || found[i].repeated || (found[i].is_explicit && !explicit_weighed) || (qt_quals(given) & kQualVolatile)) return Giver::Untold;
        givers[count++] = {i, Entity{gc.a, gc.d}, qt_quals(given), up, reference ? gives.kind : TypeKind::None};
    }
    if (count == 0) {
        // (Every function there is wants another object, "operator T&() &" of a temporary: none gives one, unless a constructor takes it.)
        bool any = false;
        for (u32 i = 0; i < found_count && !any; ++i) any = takes_object(found[i], object, arg.category);
        return found_count != 0 && !any && constructor_conversion(s, arg, wt, depth) == Rank::None ? Giver::None : Giver::Untold;
    }
    const auto fits = [&](const ClassGiver& g) { return (g.quals & ~quals) == 0; };
    u32 best = 0;
    Giver one = Giver::None;
    // (A reference to const is first bound to what is returned as an lvalue, whatever the class's constructors take.)
    if (tc.kind == TypeKind::LValueRef) one = best_giver(s, found, givers, count, [&](const ClassGiver& g) { return g.refers == TypeKind::LValueRef && fits(g); }, &best);
    // (Then, where overloads are compared, to an object that is returned, whatever the constructors take.)
    if (one == Giver::None && refers && !made && !lvalue_only) {
        one = best_giver(s, found, givers, count, [&](const ClassGiver& g) { return (tc.kind == TypeKind::LValueRef || g.refers != TypeKind::LValueRef) && fits(g) && g.depth == 0; }, &best);
    }
    if (one == Giver::None && constructor_conversion(s, arg, wt, depth) != Rank::None) {
        // (Beside a constructor that takes it the function may still be the better, "operator const A&()" before "template <class T> A(T)".)
        if (made || explicit_too || depth != 0) return Giver::Untold;
        if (s->makers_judged) {
            ++s->copied_cut;  // (not told within: not to be kept)
            return Giver::Untold;
        }
        s->makers_judged = true;
        const OverloadResult best_way = resolve_constructor(s, wanted & ~kQualMask, &arg, 1, true, false);
        s->makers_judged = false;
        u32 at = count;
        for (u32 i = 0; i < count && at == count; ++i) at = best_way.converter != 0 && found[givers[i].found].decl == best_way.converter && found[givers[i].found].inst == best_way.converter_inst ? i : count;
        if (at == count) return Giver::Untold;
        if (tc.kind == TypeKind::RValueRef && givers[at].refers == TypeKind::LValueRef) {
            ++s->copied_cut;  // (not so for a variable: see expr_converts)
            return Giver::None;
        }
        *chosen = found[givers[at].found];
        *after = conv_of(givers[at].depth == 0 ? Rank::Exact : Rank::Conversion);
        after->depth = static_cast<u8>(min_of(givers[at].depth, 255));
        return Giver::One;
    }
    if (refers && one == Giver::None && made && !lvalue_only) {
        const bool lvalues = tc.kind == TypeKind::LValueRef;
        one = best_giver(s, found, givers, count, [&](const ClassGiver& g) { return (lvalues || g.refers != TypeKind::LValueRef) && fits(g); }, &best);
    }
    if (!refers || (one == Giver::None && !made && !lvalue_only)) {
        one = best_giver(s, found, givers, count, [](const ClassGiver&) { return true; }, &best);
        if (one == Giver::One && tc.kind == TypeKind::RValueRef && givers[best].refers == TypeKind::LValueRef) one = Giver::None;
    }
    if (one == Giver::One) {
        *chosen = found[givers[best].found];
        *after = conv_of(givers[best].depth == 0 ? Rank::Exact : Rank::Conversion);
        after->depth = static_cast<u8>(min_of(givers[best].depth, 255));
    }
    return one;
}

// The conversion for that, *out, as overload choice sees it. False where it is not judged so.
static bool convert_by_giver(Sema* s, const Expr& arg, QualType to, u32 depth, Conv* out) {
    ConversionFound chosen = {};
    Conv after = {};
    const Giver one = class_giver(s, arg, to, false, false, depth, &chosen, &after);
    if (one == Giver::Untold) return false;
    *out = conv_of(one == Giver::None ? Rank::None : Rank::User);
    out->user_several = one == Giver::Several;
    note_user_function(out, chosen.decl, after);
    return true;
}

Conv convert_value_cxx(Sema* s, const Expr& arg, QualType from, Type f, QualType to, Type t, bool contextual);

// Whether a token from `tok` to the ';' that ends the declaration, outside braces, says
// "transparent_union".
static bool transparent_union_before_semicolon(const Sema* s, u32 tok) {
    const Parser* p = s->p;
    for (u32 depth = 0, steps = 0; tok < p->toks.count && steps < 512; ++tok, ++steps) {
        if (tok_is(s, tok, Tok::Semi) && depth == 0) break;
        if (tok_is(s, tok, Tok::LParen)) ++depth;
        if (tok_is(s, tok, Tok::RParen) && depth != 0) --depth;
        const PpToken& at = tok_at(s, tok);
        if (at.kind != Tok::Identifier || depth != 2) continue;
        const Str word = ident_text(s, at.ident);
        if (str_eq(word, str_lit("transparent_union")) || str_eq(word, str_lit("__transparent_union__"))) return true;
    }
    return false;
}

// Whether the union declared at `def` is a transparent one: the attribute after its key or its
// body, or on a typedef of it.
static bool says_transparent(Sema* s, u32 def) {
    const Parser* p = s->p;
    // (After the key, "union __attribute__((transparent_union)) u".)
    for (u32 before = p->decls.data[def].tok, steps = 0; before > 0 && steps < 64; ++steps) {
        --before;
        if (kw_at(s, before) == Kw::union_ || tok_is(s, before, Tok::Semi) || tok_is(s, before, Tok::LBrace) || tok_is(s, before, Tok::RBrace)) break;
        const PpToken& at = tok_at(s, before);
        if (at.kind != Tok::Identifier) continue;
        const Str word = ident_text(s, at.ident);
        if (str_eq(word, str_lit("transparent_union")) || str_eq(word, str_lit("__transparent_union__"))) return true;
    }
    u32 tok = p->decls.data[def].tok;
    while (tok < p->toks.count && !tok_is(s, tok, Tok::LBrace) && !tok_is(s, tok, Tok::Semi)) ++tok;
    for (u32 depth = 0; tok < p->toks.count && tok_is(s, tok, Tok::LBrace) | (depth != 0); ++tok) {
        if (tok_is(s, tok, Tok::LBrace)) ++depth;
        if (tok_is(s, tok, Tok::RBrace) && --depth == 0) {
            if (transparent_union_before_semicolon(s, tok + 1)) return true;
            break;
        }
    }
    // ("typedef union u U __attribute__((transparent_union));".)
    for (u32 d = 1; d < p->decls.count; ++d) {
        if (p->decls.data[d].kind != DeclKind::Typedef) continue;
        const QualType named = decl_type(s, d, 0);
        if (named == 0 || is_unresolved(s, named)) continue;
        const Type& t = canonical_type(s, named);
        if (t.kind == TypeKind::Record && t.a == def && transparent_union_before_semicolon(s, p->decls.data[d].tok + 1)) return true;
    }
    return false;
}

}  // namespace

// Whether the union `to` is transparent and clang keeps the attribute: its first member is not
// floating, and no other is of another size or more strictly aligned.
bool union_takes_member(Sema* s, QualType to) {
    const Type& u = canonical_type(s, to);
    if (u.kind != TypeKind::Record || !(s->p->decls.data[u.a].flags & kDeclUnion)) return false;
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, to, &why);
    if (layout == nullptr || layout->field_count == 0 || !says_transparent(s, u.a)) return false;
    u64 size = 0;
    u32 align = 0;
    for (u32 i = 0; i < layout->field_count; ++i) {
        const QualType member = decl_type(s, s->field_decls.data[layout->first_field + i], layout->inst);
        u64 member_size = 0;
        u32 member_align = 0;
        if (member == 0 || is_unresolved(s, member) || !sema_size_align(s, member, &member_size, &member_align, &why)) return false;
        if (i == 0) {
            if (floating_type(s, member)) return false;
            size = member_size;
            align = member_align;
        } else if (member_size != size || member_align > align) {
            return false;
        }
    }
    return true;
}

namespace {

// GNU C's transparent union: a parameter of one takes a value of a member's type, or for a
// pointer member any pointer.
static bool member_of_union(Sema* s, const Type& from, QualType to, QualType given, bool null) {
    if (!union_takes_member(s, to)) return false;
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, to, &why);
    for (u32 i = 0; i < layout->field_count; ++i) {
        const QualType member = decl_type(s, s->field_decls.data[layout->first_field + i], layout->inst);
        if (member == 0 || is_unresolved(s, member)) continue;
        // (Any pointer, and a null pointer constant, for a pointer member.)
        if ((from.kind == TypeKind::Pointer || null) && canonical_type(s, member).kind == TypeKind::Pointer) return true;
        if ((canonical(s, member) & ~kQualMask) == given) return true;
    }
    return false;
}

// Whether `arg`, of class `to` (`decl`, `inst`), is an lvalue or const, and the copy that would take it is deleted by the class's members, as
// "T(const T&) = default" of a class holding a reference to an rvalue is.
static bool copy_never_made(Sema* s, const Expr& arg, u32 decl, u32 inst, QualType to) {
    return arg.category != kPrvalue && (arg.category == kLvalue || (qt_quals(canonical(s, arg.type)) & kQualConst)) && class_copy_deleted_by_members(s, decl, inst) &&
           !copied_from_non_const(s, to, arg);
}

Conv convert_value(Sema* s, const Expr& arg, QualType to, bool user_ok, bool contextual, u32 depth) {
    QualType from = canonical(s, arg.type) & ~kQualMask;
    to = canonical(s, to) & ~kQualMask;
    Type f = type_of(s, from);
    const Type t = type_of(s, to);
    // An array or a function is first a pointer, which costs nothing.
    if (f.kind == TypeKind::Array && t.kind != TypeKind::Array) {
        from = type_pointer(s, f.a);
        f = type_of(s, from);
    } else if (f.kind == TypeKind::Function) {
        from = type_pointer(s, from);
        f = type_of(s, from);
    }
    if (from == to) {
        Conv c = conv_of(Rank::Exact);
        c.perfect = true;
        // (The same class from an lvalue or an rvalue that is not a temporary, by a copy or move constructor it has deleted
        // or none that fits: the conversion is still the exact one, which overload resolution takes over a user conversion
        // beside it; the call is then ill-formed.)
        if (f.kind == TypeKind::Record && arg.category != kPrvalue && user_ok && !contextual && s->copy_probe == 0) {
            ++s->copy_probe;
            OverloadResult made = resolve_constructor(s, to, &arg, 1, false, false);
            const DeclSyntax* chosen = made.kind == Overload::Chosen ? syntax_or_null(s, made.decl) : nullptr;
            if (chosen != nullptr && (chosen->extra & kSyntaxDeleted) && made.decl != 0 && constructor_is_explicit(s, made.decl, made.inst) == 1) {
                // (An explicit one is no candidate where an argument is passed: another constructor may take the object.)
                made = resolve_constructor(s, to, &arg, 1, true, false);
                chosen = made.kind == Overload::Chosen ? syntax_or_null(s, made.decl) : nullptr;
            }
            if ((chosen != nullptr && (chosen->extra & kSyntaxDeleted)) || (made.kind == Overload::None && made.surely_none)) c.deleted_copy = true;
            // (A copy the class does not declare, deleted by the move it does: taken for an lvalue or a const object.)
            if (!c.deleted_copy && copy_never_made(s, arg, f.a, f.d, to)) c.deleted_copy = true;
            if (!c.deleted_copy && (arg.category == kLvalue || (qt_quals(canonical(s, arg.type)) & kQualConst)) && class_implicit_copy_deleted(s, f.a, f.d) && !copied_from_non_const(s, to, arg)) c.deleted_copy = true;
            --s->copy_probe;
        }
        return c;
    }
    if (s->p->lang_c && t.kind == TypeKind::Record && (f.kind == TypeKind::Pointer || f.kind == TypeKind::Enum || is_number(f)) && member_of_union(s, f, to, from, arg.is_null)) {
        return conv_of(Rank::Conversion);
    }
    if (f.kind == TypeKind::Closure && t.kind != TypeKind::Record) {
        // A lambda that captures nothing converts to a pointer to function; whether this one
        // does, and to which, is not worked out. It is a conversion function's doing if so:
        // none where no conversion function may be used (the parameter of a constructor that
        // converts), and none to anything but a pointer or a bool (a nullptr_t).
        bool may = user_ok && (t.kind == TypeKind::Pointer || (t.kind == TypeKind::Builtin && t.builtin == Builtin::Bool));
        // (Its conversion function makes a pointer to a function, which converts to no pointer
        // to an object, "TFunctionRef<F>*"; and one that captures something has none.)
        if (may && t.kind == TypeKind::Pointer && type_of(s, canonical(s, t.a)).kind != TypeKind::Function &&
            !(type_of(s, canonical(s, t.a)).kind == TypeKind::Builtin && type_of(s, canonical(s, t.a)).builtin == Builtin::Void)) {
            return conv_of(Rank::None);
        }
        if (may && !tok_is(s, s->p->nodes.data[f.a].tok + 1, Tok::RSquare)) return conv_of(Rank::None);
        if (may && t.kind == TypeKind::Builtin) {
            // To bool: by its conversion to a pointer to its function, which a generic lambda's
            // template deduces nothing for.
            int generic = lambda_generic(s, f.a, f.d);
            if (generic == 1) return conv_of(Rank::None);
            if (generic == 0) {
                Conv c = conv_of(Rank::User);
                c.second_rank = Rank::Conversion;
                c.second_to_bool = true;
                c.from_closure = true;
                return c;
            }
        }
        if (may && t.kind == TypeKind::Pointer && type_of(s, canonical(s, t.a)).kind == TypeKind::Function) {
            // To a pointer to a function: one that captures nothing and is not generic, whose
            // function has that type exactly, converts (through its conversion function); one
            // that captures something does not.
            QualType fn = closure_function_type(s, from);
            if (fn != 0) {
                // (A lambda converts to a pointer to a __vectorcall function too, [expr.prim.lambda.closure] as MSVC has it.)
                if (type_of(s, canonical(s, t.a)).flags & kTypeVectorcall) {
                    const Type made = type_of(s, canonical(s, fn));
                    fn = type_function(s, made.a, s->type_lists.data + made.b, made.c, static_cast<u16>(made.flags | kTypeVectorcall));
                }
                if (type_of(s, canonical(s, t.a)).flags & kTypeNoexcept) {
                    // (To one that does not throw: only from a lambda that says so.)
                    const int says = closure_noexcept(s, from);
                    if (says <= 0) return conv_of(says == 0 ? Rank::None : Rank::Unknown);
                    const Type made = type_of(s, canonical(s, fn));
                    fn = type_function(s, made.a, s->type_lists.data + made.b, made.c, static_cast<u16>(made.flags | kTypeNoexcept));
                }
                if (canonical(s, fn) == canonical(s, t.a)) {
                    Conv c = conv_of(Rank::User);
                    // (The pointer of the lambda's own calling convention first, as clang has it.)
                    c.second_rank = type_of(s, canonical(s, t.a)).flags & kTypeVectorcall ? Rank::Promotion : Rank::Exact;
                    c.from_closure = true;
                    return c;
                }
                // (Another function type: one that differs in its parameters or result is not
                // converted to.)
                const Type pointee = type_of(s, canonical(s, t.a));
                if (!(pointee.flags & kTypeVariadic)) return conv_of(Rank::None);
            } else if (lambda_generic(s, f.a, f.d) == 1 && lambda_pack_param(s, f.a) == 0 && !(type_of(s, canonical(s, t.a)).flags & kTypeVariadic) &&
                       type_of(s, canonical(s, t.a)).c != s->p->nodes.data[f.a].op) {
                // (A generic one makes a pointer to a function of as many parameters as it has.)
                return conv_of(Rank::None);
            } else if (const int made = generic_lambda_gives(s, from, t.a); made >= 0) {
                Conv c = conv_of(made != 0 ? Rank::User : Rank::None);
                c.second_rank = made != 0 ? Rank::Exact : Rank::None;
                c.from_closure = made != 0;
                return c;
            }
        }
        const bool to_void = may && t.kind == TypeKind::Pointer && type_of(s, canonical(s, t.a)).kind == TypeKind::Builtin;
        // (A generic one's conversion is a template, which deduces nothing for a "void*".)
        if (to_void && lambda_generic(s, f.a, f.d) == 1) return conv_of(Rank::None);
        if (to_void && lambda_generic(s, f.a, f.d) == 0) {
            // To "void*", from the pointer to its function, before to "const void*".
            Conv c = conv_of(Rank::User);
            c.second_rank = Rank::Conversion;
            c.second_to_void = true;
            c.second_qualifies = (qt_quals(canonical(s, t.a)) & kQualMask) != 0;
            c.from_closure = true;
            return c;
        }
        Conv c = conv_of(may ? Rank::Unknown : Rank::None);
        c.user_at_best = true;
        return c;
    }
    if (t.kind == TypeKind::Closure && f.kind != TypeKind::Record) return conv_of(Rank::None);
    if (t.kind == TypeKind::Record || t.kind == TypeKind::Closure) {
        if (f.kind == TypeKind::Record) {
            int d = base_distance(s, Entity{f.a, f.d}, as_base(s, t, to), 0);
            if (d == -2) return conv_of(Rank::Unknown);
            if (d > 0) {
                Conv c = conv_of(Rank::Conversion);
                c.depth = static_cast<u8>(min_of(d, 255));
                return c;
            }
        }
        // (A lambda's object is made of nothing but another, and of what a conversion function gives that is a template.)
        if (!user_ok || (t.kind == TypeKind::Closure && !may_convert_by_template(s, arg.type, true))) return conv_of(Rank::None);
        if (depth > 4) return conv_of(Rank::Unknown);
        Conv given = {};
        if (f.kind == TypeKind::Record && !contextual && convert_by_giver(s, arg, to, depth, &given)) return given;
        Rank by_constructor = t.kind == TypeKind::Closure ? Rank::None : constructor_conversion(s, arg, t, depth);
        bool any = by_constructor == Rank::User;
        bool unknown = by_constructor == Rank::Unknown;
        u32 pick_fn = 0;
        Conv pick = {};
        QualType pick_target = 0;
        if (f.kind == TypeKind::Record) conversion_functions(s, Entity{f.a, f.d}, to, contextual, depth, &any, &unknown, &pick_fn, &pick, &pick_target, object_category(arg), qt_quals(canonical(s, arg.type)));
        Conv made = conv_of(unknown ? Rank::Unknown : any ? Rank::User : Rank::None);
        made.user_at_best = unknown;
        if (made.rank == Rank::User && pick_fn == ~0u) made.user_several = true;
        // (By one conversion function and no constructor: what follows it tells two such apart, "q(C2)" before "q(const C1&)"
        // of the "const C2&" it gives, [over.ics.rank]/3.3.)
        if (made.rank == Rank::User && by_constructor == Rank::None) note_user_function(&made, pick_fn, pick);
        if (made.rank == Rank::User && arg.is_string) {
            // (By a constructor that takes a "char*" alone: no better than that.)
            Expr plain = arg;
            plain.is_string = false;
            made.drops_const = constructor_conversion(s, plain, t, depth) == Rank::None;
        }
        return made;
    }
    if (f.kind == TypeKind::Record) {
        if (!user_ok) return conv_of(Rank::None);
        if (depth > 4) return conv_of(Rank::Unknown);
        bool any = false;
        bool unknown = false;
        u32 pick_fn = 0;
        Conv pick = {};
        QualType pick_target = 0;
        conversion_functions(s, Entity{f.a, f.d}, to, contextual, depth, &any, &unknown, &pick_fn, &pick, &pick_target, object_category(arg), qt_quals(canonical(s, arg.type)));
        Conv made = conv_of(unknown ? Rank::Unknown : any ? Rank::User : Rank::None);
        made.user_at_best = unknown;
        // (Of several, the one [over.match.conv] chooses.)
        u32 told = 0;
        u32 told_inst = 0;
        QualType holder = 0;
        if (made.rank == Rank::User && pick_fn == ~0u &&
            value_conversion_after(s, type_reference(s, arg.type, arg.category != kLvalue), to, contextual, &told, &told_inst, &holder, &pick) == 1) {
            pick_fn = told;
        }
        if (made.rank == Rank::User) note_user_function(&made, pick_fn, pick);
        if (made.rank == Rank::User && pick_fn == ~0u) made.user_several = true;
        return made;
    }
    if (s->p->lang_c) {
        bool from_number = is_number(f);
        // C converts more without a cast (C17 6.5.16.1, which clang only warns about): a number
        // to an enum, and any pointer to an object or a function to any other ("void*" to
        // "T*", "char*" to "unsigned char*", "const T*" to "T*").
        if (t.kind == TypeKind::Enum && (from_number || f.kind == TypeKind::Enum)) return conv_of(Rank::Conversion);
        // (A complex number from a real one or another complex one, and a real number or a
        // bool from a complex one, its real part.)
        bool to_number = is_number(t);
        if ((t.kind == TypeKind::Complex && (from_number || f.kind == TypeKind::Enum || f.kind == TypeKind::Complex)) || (f.kind == TypeKind::Complex && to_number)) {
            return conv_of(Rank::Conversion);
        }
        if (t.kind == TypeKind::Pointer && f.kind == TypeKind::Pointer) {
            Conv c = convert_value_cxx(s, arg, from, f, to, t, contextual);
            return c.rank == Rank::None || c.rank == Rank::Unknown ? conv_of(Rank::Conversion) : c;
        }
    }
    // (A complex number from a real or another complex one, and a real one from a complex one, as
    // GCC takes them in C++: a conversion, so "f(1)" prefers "f(double)" to "f(_Complex int)".)
    if ((t.kind == TypeKind::Complex && (is_number(f) || f.kind == TypeKind::Enum || f.kind == TypeKind::Complex)) || (f.kind == TypeKind::Complex && is_number(t))) {
        // (To a complex number from a real one, worse than any standard conversion.)
        return conv_of(t.kind == TypeKind::Complex && f.kind != TypeKind::Complex ? Rank::User : Rank::Conversion);
    }
    return convert_value_cxx(s, arg, from, f, to, t, contextual);
}

// Whether the enumeration of type `f` is one of a fixed underlying type, and that is `to` (canonical, no qualifiers).
static bool underlying_is(Sema* s, const Type& f, QualType to) {
    const u32 def = enum_definition_in(s, f.a, f.d);
    const QualType under = decl_type(s, def != 0 ? def : f.a, f.d);
    if (!enum_type_is_fixed(s, def != 0 ? def : f.a, f.d)) return false;
    return under != 0 && !is_unresolved(s, under) && (canonical(s, under) & ~kQualMask) == to;
}

// convert_value's conversions as C++ has them, after an array or a function has become a pointer.
Conv convert_value_cxx(Sema* s, const Expr& arg, QualType from, Type f, QualType to, Type t, bool contextual) {
    bool from_number = is_number(f);
    bool from_unscoped = f.kind == TypeKind::Enum && !expr_is_scoped_enum(s, f);
    bool from_null = arg.is_null || (f.kind == TypeKind::Builtin && f.builtin == Builtin::NullPtr);
    // (Counted, for a call to ask whether the number is a null pointer by its value: null_by_value.)
    if (from_number && !from_null && (t.kind == TypeKind::Pointer || t.kind == TypeKind::MemberPointer || (t.kind == TypeKind::Builtin && t.builtin == Builtin::NullPtr))) ++s->numbers_to_pointers;
    switch (t.kind) {
        case TypeKind::Builtin: {
            if (t.builtin == Builtin::Bool) {
                if (from_number || from_unscoped) {
                    const bool promotes = from_unscoped && underlying_is(s, f, to);
                    Conv c = conv_of(promotes ? Rank::Promotion : Rank::Conversion);
                    c.promotes_to_underlying = promotes;
                    return c;
                }
                if (f.kind == TypeKind::Pointer || f.kind == TypeKind::MemberPointer || (contextual && from_null)) {
                    Conv c = conv_of(Rank::Conversion);
                    c.to_bool = f.kind != TypeKind::Builtin;  // (a null pointer's to bool is no worse than another, to clang)
                    return c;
                }
                return conv_of(Rank::None);
            }
            if (t.builtin == Builtin::NullPtr) return conv_of(from_null ? Rank::Conversion : Rank::None);
            if (!is_number(t)) return conv_of(Rank::None);  // void
            if (!from_number && !from_unscoped) return conv_of(Rank::None);
            // A promotion: to the type the integral promotions give, or float to double.
            Expr plain = arg;
            plain.type = from;
            Builtin promoted = expr_promoted(s, plain);
            bool to_underlying = false;
            bool promotes = promoted == t.builtin && !(f.kind == TypeKind::Builtin && f.builtin == t.builtin) && !is_floating_builtin(promoted);
            if (f.kind == TypeKind::Builtin && f.builtin == Builtin::Float && t.builtin == Builtin::Double) promotes = true;
            if (from_unscoped && !promotes) {
                // An enum with a fixed underlying type also promotes to that type.
                promotes = to_underlying = underlying_is(s, f, to);
            }
            Conv result = conv_of(promotes ? Rank::Promotion : Rank::Conversion);
            result.promotes_to_underlying = to_underlying;
            return result;
        }
        case TypeKind::Enum: return conv_of(Rank::None);  // only from itself
        case TypeKind::Pointer: {
            if (f.kind != TypeKind::Pointer) {
                Conv c = conv_of(from_null ? Rank::Conversion : Rank::None);
                c.from_null = from_null;
                return c;
            }
            QualType fp = canonical(s, f.a);
            QualType tp = canonical(s, t.a);
            u32 fq = qt_quals(fp);
            u32 tq = qt_quals(tp);
            bool adds = (fq | tq) == tq;  // the pointee only gains qualifiers
            const Type fpt = type_of(s, fp);
            const Type tpt = type_of(s, tp);
            if ((fp & ~kQualMask) == (tp & ~kQualMask)) {
                // A string literal also converts to "char*", worse than all else.
                if (!adds) {
                    Conv c = conv_of(arg.is_string && !(tq & kQualConst) && fq == kQualConst ? Rank::Conversion : Rank::None);
                    c.drops_const = true;
                    ++s->strings_to_writable;
                    return c;
                }
                Conv c = conv_of(Rank::Exact);
                c.qualifies = true;
                c.pointee_told = true;
                c.pointee_quals = static_cast<u16>(tq);
                return c;
            }
            if (tpt.kind == TypeKind::Builtin && tpt.builtin == Builtin::Void) {
                // (From a pointer to a function too, as cl.exe has it: Windows code keeps functions in "void*".)
                // (An array's qualifiers are its elements'.)
                for (Type at = fpt; at.kind == TypeKind::Array; at = canonical_type(s, at.a)) fq |= qt_quals(canonical(s, at.a));
                // (Not the address of a template's function, which clang looks for one of a type like the pointer's among.)
                if (arg.takes_address && canonical_type(s, fp).kind == TypeKind::Function) return conv_of(Rank::None);
                if ((fq & ~tq) != 0) return conv_of(Rank::None);
                Conv c = conv_of(Rank::Conversion);
                c.to_void = true;
                // (To "const void*" from a pointer to what is not const: worse than to "void*".)
                c.qualifies = fq != tq;
                c.pointee_told = true;
                c.pointee_quals = static_cast<u8>(tq);
                return c;
            }
            if (fpt.kind == TypeKind::Record && (tpt.kind == TypeKind::Record || tpt.kind == TypeKind::Closure)) {
                int d = base_distance(s, Entity{fpt.a, fpt.d}, as_base(s, tpt, tp), 0);
                if (d == -2) return conv_of(Rank::Unknown);
                if (d <= 0 || !adds) return conv_of(Rank::None);
                Conv c = conv_of(Rank::Conversion);
                c.depth = static_cast<u8>(min_of(d, 255));
                // (To a base that is more qualified as well: worse than to the base as it is.)
                c.qualifies = fq != tq;
                c.pointee_told = true;
                c.pointee_quals = static_cast<u8>(tq);
                return c;
            }
            if (fpt.kind == tpt.kind && (fpt.kind == TypeKind::Pointer || fpt.kind == TypeKind::MemberPointer)) {
                // Pointers to pointers that differ further in, "T**" to "const T* const*": a
                // conversion of qualifiers, if what is pointed to at the end is one type, each
                // level only gains qualifiers, and every level above one that gains some
                // (but the first) is const.
                QualType a = fp;
                QualType b = tp;
                bool ok = adds;
                bool all_const = true;  // of the levels gone through, in the target
                u32 levels = 0;
                bool deeper = false;
                for (u32 level = 0; level < 16 && ok; ++level) {
                    u32 qa = qt_quals(a);
                    u32 qb = qt_quals(b);
                    if ((qa | qb) != qb) ok = false;
                    if (qa != qb && !all_const) ok = false;
                    if (!(qb & kQualConst)) all_const = false;
                    if (level < 4) levels |= qb << (4 * level);
                    else deeper = true;
                    const Type ta = type_of(s, a);
                    const Type tb = type_of(s, b);
                    // (A pointer to a member is a level as well, of the same class.)
                    const bool members = ta.kind == TypeKind::MemberPointer && tb.kind == TypeKind::MemberPointer &&
                                         (canonical(s, ta.b) & ~kQualMask) == (canonical(s, tb.b) & ~kQualMask);
                    if (!members && (ta.kind != TypeKind::Pointer || tb.kind != TypeKind::Pointer)) {
                        if ((a & ~kQualMask) != (b & ~kQualMask)) return conv_of(ta.kind == tb.kind && (ta.kind == TypeKind::Function || ta.kind == TypeKind::Array) ? Rank::Unknown : Rank::None);
                        break;
                    }
                    a = canonical(s, ta.a);
                    b = canonical(s, tb.a);
                }
                if (!ok) return conv_of(Rank::None);
                Conv c = conv_of(Rank::Exact);
                c.qualifies = true;
                c.pointee_told = !deeper;
                c.pointee_quals = static_cast<u16>(levels);
                return c;
            }
            // A pointer to a function that does not throw converts to one to the same function that
            // may ([conv.fctptr]); the other way, not.
            if (noexcept_dropped(s, fp, tp)) {
                // (A conversion, so the pointer that needs none is the better one.)
                Conv c = conv_of(Rank::Exact);
                c.qualifies = true;
                return c;
            }
            // Pointers to functions of different types: none.
            if (fpt.kind == TypeKind::Function && tpt.kind == TypeKind::Function && !(fpt.flags & kTypeUnresolvedPart) && !(tpt.flags & kTypeUnresolvedPart)) {
                return conv_of(Rank::None);
            }
            if (fpt.kind == TypeKind::Array && tpt.kind == TypeKind::Array && !(fpt.flags & kTypeUnresolvedPart) && !(tpt.flags & kTypeUnresolvedPart)) {
                // Pointers to arrays of one element type that only gains qualifiers, of the same
                // bound or to one of unknown bound: a qualification conversion ([conv.qual]),
                // "int (*)[3]" to "const int (*)[3]" or to "const int (*)[]", and further in,
                // "int* (*)[]" to "const int* const (*)[]".
                QualType x = fp;
                QualType y = tp;
                bool ok = true;
                bool all_const = true;
                bool gained = false;
                bool known = true;
                for (u32 level = 0; level < 16 && ok && known; ++level) {
                    const Type tx = type_of(s, x);
                    const Type ty = type_of(s, y);
                    if (tx.kind == TypeKind::Array && ty.kind == TypeKind::Array) {
                        if ((tx.flags | ty.flags) & kTypeUnresolvedPart) known = false;
                        bool from_open = (tx.flags & kTypeIncomplete) != 0;
                        bool to_open = (ty.flags & kTypeIncomplete) != 0;
                        if (from_open && !to_open) ok = false;
                        if (!from_open && !to_open && tx.b != ty.b) ok = false;
                        if (!from_open && to_open) gained = true;
                        x = canonical(s, tx.a);
                        y = canonical(s, ty.a);
                        continue;
                    }
                    u32 qx = qt_quals(x);
                    u32 qy = qt_quals(y);
                    if ((qx | qy) != qy) ok = false;
                    if (qx != qy) {
                        gained = true;
                        if (!all_const) ok = false;
                    }
                    if (!(qy & kQualConst)) all_const = false;
                    if (tx.kind == TypeKind::Pointer && ty.kind == TypeKind::Pointer) {
                        x = canonical(s, tx.a);
                        y = canonical(s, ty.a);
                        continue;
                    }
                    if ((x & ~kQualMask) != (y & ~kQualMask)) {
                        const bool simple = tx.kind != ty.kind || tx.kind == TypeKind::Builtin || tx.kind == TypeKind::Record || tx.kind == TypeKind::Enum;
                        if (!simple) known = false;
                        ok = false;
                    }
                    break;
                }
                if (known) {
                    if (!ok) return conv_of(Rank::None);
                    Conv c = conv_of(Rank::Exact);
                    c.qualifies = gained;
                    return c;
                }
            }
            // Pointers to arrays that differ otherwise, and to functions: not judged.
            if (fpt.kind == tpt.kind && (fpt.kind == TypeKind::Function || fpt.kind == TypeKind::Array)) {
                return conv_of(Rank::Unknown);
            }
            return conv_of(Rank::None);
        }
        case TypeKind::MemberPointer: {
            if (f.kind != TypeKind::MemberPointer) return conv_of(from_null ? Rank::Conversion : Rank::None);
            // To a member of the same type, perhaps more qualified (of a data member), of the
            // same class or one derived from it. (A member function's const, its reference
            // qualifier and its parameters are its type's: "int (W::*)() const" is not an
            // "int (W::*)()".)
            QualType fm = canonical(s, f.a);
            QualType tm = canonical(s, t.a);
            bool deep_gained = false;
            if (is_unresolved(s, fm) || is_unresolved(s, tm) || is_unresolved(s, f.b) || is_unresolved(s, t.b)) return conv_of(Rank::Unknown);
            if ((fm & ~kQualMask) != (tm & ~kQualMask) && !noexcept_dropped(s, fm, tm)) {
                // (A member of a member pointer, "int A::* A::*" to "int const A::* const A::*": the
                // qualifiers go in at each level, which is not worked out here.)
                TypeKind fk = canonical_type(s, fm).kind;
                TypeKind tk = canonical_type(s, tm).kind;
                bool deeper = (fk == TypeKind::MemberPointer || fk == TypeKind::Pointer || fk == TypeKind::Array) && fk == tk;
                if (!deeper) return conv_of(Rank::None);
                // ([conv.qual]: a qualifier added at one level needs "const" at every level before it, down to the member's type.)
                QualType x = fm;
                QualType y = tm;
                bool all_const = true;
                bool gained = false;
                for (u32 level = 0; level < 16; ++level) {
                    const Type tx = type_of(s, x);
                    const Type ty = type_of(s, y);
                    if (((tx.flags | ty.flags) & kTypeUnresolvedPart) || is_unresolved(s, x) || is_unresolved(s, y)) return conv_of(Rank::Unknown);
                    if (tx.kind == TypeKind::Array && ty.kind == TypeKind::Array) {
                        // ("int (S::*)[3]" to "const int (S::*)[3]": an array's qualifiers are its element's.)
                        if ((tx.flags | ty.flags) & kTypeIncomplete) return conv_of(Rank::Unknown);
                        if (tx.b != ty.b) return conv_of(Rank::None);
                        x = canonical(s, tx.a);
                        y = canonical(s, ty.a);
                        continue;
                    }
                    u32 qx = qt_quals(x);
                    u32 qy = qt_quals(y);
                    if ((qx | qy) != qy) return conv_of(Rank::None);
                    if (qx != qy) {
                        gained = true;
                        if (!all_const) return conv_of(Rank::None);
                    }
                    if (!(qy & kQualConst)) all_const = false;
                    if (tx.kind == TypeKind::Pointer && ty.kind == TypeKind::Pointer) {
                        x = canonical(s, tx.a);
                        y = canonical(s, ty.a);
                        continue;
                    }
                    if (tx.kind == TypeKind::MemberPointer && ty.kind == TypeKind::MemberPointer) {
                        if (is_unresolved(s, tx.b) || is_unresolved(s, ty.b)) return conv_of(Rank::Unknown);
                        if (canonical(s, tx.b) != canonical(s, ty.b)) return conv_of(Rank::None);
                        x = canonical(s, tx.a);
                        y = canonical(s, ty.a);
                        continue;
                    }
                    if ((x & ~kQualMask) != (y & ~kQualMask)) {
                        const bool simple = tx.kind != ty.kind || tx.kind == TypeKind::Builtin || tx.kind == TypeKind::Record || tx.kind == TypeKind::Enum;
                        return conv_of(simple ? Rank::None : Rank::Unknown);
                    }
                    break;
                }
                // (The class at the outer level may be a derived one: that is judged below, as for one level.)
                deep_gained = gained;
            }
            if ((qt_quals(fm) | qt_quals(tm)) != qt_quals(tm)) return conv_of(Rank::None);
            const Type fc = canonical_type(s, f.b);
            const Type tc = canonical_type(s, t.b);
            if (fc.kind != TypeKind::Record || tc.kind != TypeKind::Record) return conv_of(Rank::Unknown);
            Conv c = conv_of(Rank::Exact);
            if (fc.a != tc.a || fc.d != tc.d) {
                int d = base_distance(s, Entity{tc.a, tc.d}, Entity{fc.a, fc.d}, 0);
                if (d == -2) return conv_of(Rank::Unknown);
                if (d <= 0) return conv_of(Rank::None);
                c = conv_of(Rank::Conversion);
                c.depth = static_cast<u8>(min_of(d, 255));
            }
            // (Dropping noexcept is a conversion too: the pointer that needs none is the better one.)
            c.qualifies = qt_quals(fm) != qt_quals(tm) || deep_gained || noexcept_dropped(s, fm, tm);
            return c;
        }
        case TypeKind::Array:
        case TypeKind::Function: return conv_of(Rank::None);
        // A vector of numbers ("__m128"): not from a number, an enum or a pointer. From another
        // vector, only one of integers the same size from one of integers, as clang's
        // -flax-vector-conversions=integer allows: not "__m128i" from "__m128".
        case TypeKind::Vector: {
            if (f.kind != TypeKind::Vector) return conv_of(Rank::None);
            const Type fe = canonical_type(s, f.a);
            const Type te = canonical_type(s, t.a);
            if (fe.kind != TypeKind::Builtin || te.kind != TypeKind::Builtin) return conv_of(Rank::Unknown);
            if (f.b == t.b && fe.builtin == te.builtin) return conv_of(Rank::Exact);
            return conv_of(f.b == t.b && builtin_is_integer(fe.builtin) && builtin_is_integer(te.builtin) ? Rank::Conversion : Rank::None);
        }
        default: return conv_of(Rank::Unknown);
    }
}

// Whether an object of class `cls`, which one of its constructors makes of `arg`, is rather made by a conversion function of arg's class that
// returns an lvalue reference (One), or by either (Several): a "cls&&" is not bound to what that one returns, and overload choice looks no
// further, [over.ics.ref]/3, "operator A&()" beside "template <class T> A(T)". Else Untold.
static Giver made_by_lvalue(Sema* s, const Expr& arg, QualType cls) {
    const Type from = canonical_type(s, arg.type);
    const Type wanted = canonical_type(s, cls);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (!all_conversion_functions(s, Entity{from.a, from.d}, false, found, &count)) return Giver::Untold;
    bool gives = false;
    for (u32 i = 0; i < count && !gives; ++i) {
        const Type reference = canonical_type(s, found[i].target);
        const Type given = reference.kind == TypeKind::LValueRef && !found[i].is_explicit ? canonical_type(s, reference.a) : Type{};
        if (given.kind == TypeKind::Record) gives = (given.a == wanted.a && given.d == wanted.d) || base_distance(s, Entity{given.a, given.d}, Entity{wanted.a, wanted.d}, 0) > 0;
    }
    if (!gives) return Giver::Untold;
    if (s->makers_judged) {
        ++s->copied_cut;  // (its own move constructor takes a "cls&&" too: not told of that one)
        return Giver::Untold;
    }
    s->makers_judged = true;
    const OverloadResult made = resolve_constructor(s, cls, &arg, 1, true, false);
    s->makers_judged = false;
    if (made.converter == 0) return made.kind != Overload::Chosen && made.why == kWhyAmbiguous && made.surely_ambiguous ? Giver::Several : Giver::Untold;
    const QualType target = conversion_target(s, made.converter, made.converter_inst);
    return target != 0 && !is_unresolved(s, target) && canonical_type(s, target).kind == TypeKind::LValueRef ? Giver::One : Giver::Untold;
}

// Whether a conversion function of class `from`, a template's too, gives an object of the very class `to` refers to, an rvalue reference:
// that is bound directly, whichever function the object would pick of them all.
static bool returns_the_class(Sema* s, const Type& from, QualType to, u32 object_quals, bool lvalue) {
    const QualType wanted = canonical(s, canonical_type(s, to).a);
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 count = 0;
    bool returned = false;
    if (gather_conversions(s, from, to, false, list, &count)) {
        for (u32 i = 0; i < count && !returned; ++i) {
            const ConversionChoice& f = list[i];
            const Type gives = canonical_type(s, f.gives);
            ConversionFound one = {};
            one.quals = f.flags;
            if (f.is_explicit || gives.kind == TypeKind::LValueRef || !takes_object(one, object_quals, lvalue ? kLvalue : kXvalue)) continue;
            const QualType given = canonical(s, gives.kind == TypeKind::RValueRef ? gives.a : f.gives);
            returned = (given & ~kQualMask) == (wanted & ~kQualMask) && (qt_quals(given) & ~qt_quals(wanted)) == 0;
        }
    }
    temp_end(temp);
    return returned;
}

// The implicit conversion sequence from `arg` to a parameter of type `to`.
Conv convert(Sema* s, const Expr& arg, QualType to, bool user_ok, bool contextual, u32 depth) {
    if (arg.address_set == kUnsettledSet) return conv_of(Rank::Exact);
    if (arg.address_set == kFunctionSet) {
        if (to == 0 || is_unresolved(s, to)) return conv_of(Rank::Unknown);
        const Type tc = canonical_type(s, to);
        const bool refers = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef;
        if ((refers ? canonical_type(s, tc.a) : tc).kind == TypeKind::Record) {
            // (A class made from one of them, by the constructor that takes it.)
            if (!user_ok || depth > 4 || (tc.kind == TypeKind::LValueRef && (qt_quals(canonical(s, tc.a)) & kQualMask) != kQualConst)) return conv_of(Rank::None);
            Conv made = conv_of(constructor_conversion(s, arg, refers ? canonical_type(s, tc.a) : tc, depth));
            made.is_ref = refers;
            made.rref = tc.kind == TypeKind::RValueRef;
            return made;
        }
        // (The address of one is no function that a reference is bound to.)
        if (refers && arg.takes_address && canonical_type(s, tc.a).kind == TypeKind::Function) return conv_of(Rank::None);
        const u32 one = function_of_set(s, arg, to);
        if (one == 0) return conv_of(Rank::None);
        const Type found = canonical_type(s, s->type_lists.data[arg.address_inst + one]);
        if ((refers && canonical_type(s, tc.a).kind == TypeKind::Function) || (!arg.takes_address && found.kind == TypeKind::Pointer)) {
            // (The function itself: bound by an lvalue reference before an rvalue one, or made a pointer as one that goes by its name alone.)
            Expr function = {};
            function.type = found.a;
            function.category = kLvalue;
            return convert(s, function, to, false, false, depth);
        }
        Expr pointer = {};
        pointer.type = s->type_lists.data[arg.address_inst + one];
        return convert(s, pointer, to, false, false, depth);
    }
    if (arg.address_count != 0 && to != 0 && canonical_type(s, arg.type).kind != TypeKind::Builtin && !is_unresolved(s, to) && function_wanted(s, to) == 0) {
        // ("&f<int>" to what is no function's address, the "F&&" of a template: the one function its arguments say all of.)
        const Type tc = canonical_type(s, to);
        const Type bare = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef ? canonical_type(s, tc.a) : tc;
        const Type pointee = bare.kind == TypeKind::Pointer ? canonical_type(s, bare.a) : Type{};
        // (Nor is the address of a template's function a "void*", as that of any other function is.)
        if (pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void) return conv_of(Rank::None);
        // (A class's constructor may take another of them, below, but clang binds no reference to what it makes of it.)
        if (tc.kind != TypeKind::Record || !user_ok) {
            Expr one = arg;
            one.address_set = 0;
            one.address_count = 0;
            return convert(s, one, to, user_ok, contextual, depth);
        }
    }
    if (arg.address_set != 0 && to != 0 && !is_unresolved(s, to)) {
        // "&f" of function templates: to a pointer to a function, or to a member, of a type
        // one of them deduces, exactly; to nothing else.
        const Type tc = canonical_type(s, to);
        const bool refers = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef;
        if (user_ok && depth <= 4 && (refers ? canonical_type(s, tc.a) : tc).kind == TypeKind::Record && (tc.kind != TypeKind::LValueRef || (qt_quals(canonical(s, tc.a)) & kQualMask) == kQualConst)) {
            // (Or to a class, by a constructor that takes it.)
            Conv made = conv_of(constructor_conversion(s, arg, refers ? canonical_type(s, tc.a) : tc, depth));
            made.is_ref = refers;
            made.rref = tc.kind == TypeKind::RValueRef;
            return made;
        }
        // (Or to a reference to a function, [over.over]: "x * f" of "operator*(X, int (&)(int))".)
        const QualType function = function_wanted(s, to);
        u32 decl = 0;
        u32 inst = 0;
        // (Nor of the address of one.)
        if (refers && arg.takes_address && canonical_type(s, tc.a).kind == TypeKind::Function) return conv_of(Rank::None);
        if (function == 0 || !template_argument_for(s, arg, function, &decl, &inst)) return conv_of(Rank::None);
        // (A pointer to one that is noexcept is converted to one that need not be, which is the worse of two.)
        // (One bound to a reference, "F&&", likewise, after which that is made.)
        const TypeKind made = refers ? canonical_type(s, tc.a).kind : tc.kind;
        const QualType given =
            made == TypeKind::Pointer || made == TypeKind::MemberPointer || made == TypeKind::Function ? expr_decl_type(s, decl, inst) : 0;
        if (given == 0 || is_unresolved(s, given)) return conv_of(Rank::Exact);
        if (made == TypeKind::Function) {
            // (The function itself, which an lvalue reference binds before an rvalue one.)
            Expr named = {};
            named.type = canonical(s, given) & ~kQualMask;
            named.category = kLvalue;
            return convert(s, named, to, false, false, depth);
        }
        Expr pointer = {};
        pointer.type = type_pointer(s, canonical(s, given) & ~kQualMask);
        if (made == TypeKind::MemberPointer) {
            // (Of the class that declares it, which the pointer's is or is derived from.)
            const u32 owner = s->p->scopes.data[s->p->decls.data[decl].scope].owner;
            bool outside = false;
            const u32 of = owner != 0 ? owner_inst(s, decl, inst, &outside) : 0;
            if (owner == 0 || outside) return conv_of(Rank::Exact);
            pointer.type = type_member_pointer(s, canonical(s, given) & ~kQualMask, type_record(s, class_key_in(s, owner, of), of));
        }
        pointer.category = kPrvalue;
        return refers ? convert(s, pointer, to, false, false, depth) : convert_value(s, pointer, to, false, false, depth);
    }
    if (arg.type == 0 || to == 0 || is_unresolved(s, to) || is_unresolved(s, arg.type)) return conv_of(Rank::Unknown);
    const Type tc = canonical_type(s, to);
    if (tc.kind != TypeKind::LValueRef && tc.kind != TypeKind::RValueRef) return convert_value(s, arg, to, user_ok, contextual, depth);
    QualType target = canonical(s, tc.a);
    QualType from = canonical(s, arg.type);
    u32 tq = qt_quals(target);
    u32 fq = qt_quals(from);
    const Type tt = type_of(s, target);
    const Type ft = type_of(s, from);
    // Whether the reference could bind to the argument itself: the same type or a base of it.
    int distance = -1;
    // (An array's qualifiers are its elements': "const T (&)[N]" binds to an array of T.)
    // (And a reference to one of unknown bound to an array of any, "int (&)[]" to an int[3], as [dcl.init.ref]/4 lets it.)
    bool same_array = false;
    const bool loses_bound = tt.kind == TypeKind::Array && ft.kind == TypeKind::Array && (tt.flags & kTypeIncomplete) && !(ft.flags & kTypeIncomplete);
    if (tt.kind == TypeKind::Array && ft.kind == TypeKind::Array && (loses_bound || (tt.b == ft.b && ((tt.flags ^ ft.flags) & kTypeIncomplete) == 0))) {
        QualType target_element = canonical(s, tt.a);
        QualType from_element = canonical(s, ft.a);
        u32 target_quals = qt_quals(target_element);
        u32 from_quals = qt_quals(from_element);
        // (Through arrays of arrays, whose qualifiers are their innermost elements': "const T&"
        // with T a "const TCHAR* [][2]".)
        for (u32 steps = 0; steps < 8 && (target_element & ~kQualMask) != (from_element & ~kQualMask); ++steps) {
            const Type te = type_of(s, target_element);
            const Type fe = type_of(s, from_element);
            if (te.kind != TypeKind::Array || fe.kind != TypeKind::Array || te.b != fe.b || ((te.flags ^ fe.flags) & kTypeIncomplete) != 0) break;
            target_element = canonical(s, te.a);
            from_element = canonical(s, fe.a);
            target_quals |= qt_quals(target_element);
            from_quals |= qt_quals(from_element);
        }
        // (Or elements that are pointers and gain qualifiers further in, "const int* const (&)[2]"
        // of an array of "int*", which the elements' own const allows, [conv.qual].)
        bool qualified_further = false;
        if ((target_element & ~kQualMask) != (from_element & ~kQualMask) && (target_quals & kQualConst) &&
            (type_of(s, target_element).kind == TypeKind::Pointer || type_of(s, target_element).kind == TypeKind::MemberPointer) && similar_types(s, from_element, target_element)) {
            Expr element = arg;
            element.type = from_element & ~kQualMask;
            element.category = kPrvalue;
            const Conv c = convert_value(s, element, target_element & ~kQualMask, false, false, depth);
            qualified_further = c.rank == Rank::Exact;
        }
        if ((target_element & ~kQualMask) == (from_element & ~kQualMask) || qualified_further) {
            same_array = true;
            tq |= target_quals;
            fq |= from_quals;
        }
    }
    if ((target & ~kQualMask) == (from & ~kQualMask) || same_array) {
        distance = 0;
    } else if ((tt.kind == TypeKind::Record || tt.kind == TypeKind::Closure) && ft.kind == TypeKind::Record) {
        distance = base_distance(s, Entity{ft.a, ft.d}, as_base(s, tt, target), 0);
        if (distance == -2) return conv_of(Rank::Unknown);
    }
    // A reference to a function that may throw binds to one that does not, [dcl.init.ref]/4.
    bool throws_dropped = distance < 0 && noexcept_dropped(s, from, target);
    if (throws_dropped) distance = 0;
    bool qualified_enough = (fq | tq) == tq;
    bool lvalue = arg.category == kLvalue;
    bool is_function = ft.kind == TypeKind::Function;
    Conv bound = conv_of(distance > 0 ? Rank::Conversion : Rank::Exact);
    bound.is_ref = true;
    bound.ref_quals = static_cast<u8>(tq);
    bound.depth = static_cast<u8>(distance > 0 ? min_of(distance, 255) : 0);
    bound.function = is_function;
    if (tc.kind == TypeKind::LValueRef) {
        bool const_ref = (tq & kQualConst) != 0 && (tq & kQualVolatile) == 0;
        if (distance >= 0 && qualified_enough && (lvalue || is_function) && (arg.bit_width == 0 || const_ref)) {
            bound.perfect = distance == 0 && fq == tq && !throws_dropped && !loses_bound;
            return bound;
        }
        if (!const_ref) {
            // Only an lvalue will do; a class might still give one through a conversion function
            // of its own or of a base ("operator T&()").
            if (ft.kind == TypeKind::Record && distance < 0 && user_ok) {
                bool any = false;
                bool unknown = false;
                u32 pick_fn = 0;
                Conv pick = {};
                QualType pick_target = 0;
                conversion_functions(s, Entity{ft.a, ft.d}, to, contextual, depth, &any, &unknown, &pick_fn, &pick, &pick_target, object_category(arg), fq);
                if (unknown) return conv_of(Rank::Unknown);
                if (any) {
                    Conv through = conv_of(Rank::User);
                    through.is_ref = true;
                    through.ref_quals = static_cast<u8>(tq);
                    // (Through the one function that does it, as another reference to the same
                    // class is bound by, so that the two can be told apart by the qualifiers they
                    // bind to, "const volatile T&" after "const T&".)
                    note_user_function(&through, pick_fn, pick);
                    return through;
                }
            }
            return conv_of(Rank::None);
        }
        if (distance >= 0) return qualified_enough ? bound : conv_of(Rank::None);
        Conv given = {};
        if (ft.kind == TypeKind::Record && tt.kind == TypeKind::Record && user_ok && !contextual && depth <= 4 && convert_by_giver(s, arg, to, depth, &given)) {
            given.is_ref = true;
            given.ref_made = true;
            given.ref_quals = static_cast<u8>(tq);
            return given;
        }
        Conv c = convert_value(s, arg, target, user_ok, contextual, depth);
        if (c.rank == Rank::None && ft.kind == TypeKind::Record && tt.kind == TypeKind::Record && user_ok && depth <= 4) {
            // (No object of the class can be made of it, as one that cannot be copied: the reference may still bind directly to
            // the lvalue a conversion function gives, [dcl.init.ref]/5.1.2.)
            bool any = false;
            bool unknown = false;
            u32 pick_fn = 0;
            Conv pick = {};
            QualType pick_target = 0;
            conversion_functions(s, Entity{ft.a, ft.d}, to, contextual, depth, &any, &unknown, &pick_fn, &pick, &pick_target, object_category(arg), fq);
            if (unknown) c.rank = Rank::Unknown;
            if (any && !unknown) c.rank = Rank::User;
        }
        u32 told = 0;
        u32 told_inst = 0;
        QualType holder = 0;
        Conv after = {};
        if (c.rank == Rank::User && ft.kind == TypeKind::Record && tt.kind != TypeKind::Record &&
            value_conversion_after(s, type_reference(s, arg.type, !lvalue), to, contextual, &told, &told_inst, &holder, &after) == 1) {
            note_user_function(&c, told, after);
        }
        c.is_ref = true;
        // (A "const int* const&" is bound to an "int*" itself.)
        c.ref_made = !(c.rank == Rank::Exact && c.qualifies && arg.category != kPrvalue && (ft.kind == TypeKind::Pointer || ft.kind == TypeKind::MemberPointer));
        c.ref_quals = static_cast<u8>(tq);
        c.perfect = false;
        if (c.rank == Rank::User && c.user_fn == 0 && ft.kind == TypeKind::Record && depth <= 4) {
            // (A conversion function that gives an lvalue, bound by the reference directly: the one
            // function, as a reference to a less qualified type is bound by.)
            bool any = false;
            bool unknown = false;
            u32 pick_fn = 0;
            Conv pick = {};
            QualType pick_target = 0;
            conversion_functions(s, Entity{ft.a, ft.d}, to, contextual, depth, &any, &unknown, &pick_fn, &pick, &pick_target, object_category(arg), fq);
            if (any && !unknown) note_user_function(&c, pick_fn, pick);
        }
        return c;
    }
    bound.rref = true;
    if (distance >= 0) {
        if (lvalue && !is_function) return conv_of(Rank::None);
        if (!qualified_enough) return conv_of(Rank::None);
        bound.perfect = distance == 0 && !is_function && !loses_bound;  // (an lvalue reference takes a function first)
        return bound;
    }
    if (tt.kind == TypeKind::Record && ft.kind == TypeKind::Record && user_ok && depth <= 4) {
        // A class to an rvalue reference to another: by a constructor of that class, or by a
        // conversion function that gives an rvalue; not by one that gives an lvalue reference
        // ([over.match.ref]/1.1), TArray<TObjectPtr<T>>'s "operator TArray<T*>&()" for
        // TSet's "TSet(TArray<T*>&&)".
        Conv given = {};
        if (!contextual && convert_by_giver(s, arg, to, depth, &given)) {
            given.is_ref = true;
            given.rref = true;
            given.ref_quals = static_cast<u8>(tq);
            return given;
        }
        Rank by_constructor = constructor_conversion(s, arg, tt, depth);
        const Giver maker = by_constructor == Rank::User && !contextual ? made_by_lvalue(s, arg, target & ~kQualMask) : Giver::Untold;
        if (maker != Giver::Untold) ++s->copied_cut;  // (not so for a variable: see expr_converts)
        if (maker == Giver::One) return conv_of(Rank::None);
        bool any = by_constructor == Rank::User;
        bool unknown = by_constructor == Rank::Unknown;
        u32 pick_fn = 0;
        Conv pick = {};
        QualType pick_target = 0;
        conversion_functions(s, Entity{ft.a, ft.d}, to, contextual, depth, &any, &unknown, &pick_fn, &pick, &pick_target, object_category(arg), fq);
        Conv made = conv_of(unknown ? Rank::Unknown : any ? Rank::User : Rank::None);
        made.user_at_best = unknown;
        if (made.rank == Rank::User && by_constructor != Rank::User && !returns_the_class(s, ft, to, fq, lvalue)) {
            // (Not where the function the object picks of them all gives an lvalue, "operator D&()" before "operator D()
            // const" for an argument to "B&&": as clang has it.)
            u32 inst = 0;
            const u32 part = class_conversion_to_part(s, canonical(s, from) & ~kQualMask, canonical(s, target) & ~kQualMask, (fq & kQualConst) != 0, arg.category != kLvalue, &inst);
            const QualType gives = part != 0 ? conversion_target(s, part, inst) : 0;
            if (gives != 0 && !is_unresolved(s, gives) && canonical_type(s, gives).kind == TypeKind::LValueRef) return conv_of(Rank::None);
        }
        if (made.rank == Rank::User && (pick_fn == ~0u || maker == Giver::Several)) made.user_several = true;
        made.is_ref = true;
        made.rref = true;
        made.ref_quals = static_cast<u8>(tq);
        return made;
    }
    if (ft.kind == TypeKind::Record && tt.kind != TypeKind::Record && user_ok && depth <= 4) {
        // A class to an rvalue reference to a number: not by a conversion function that gives an
        // lvalue reference ([over.match.ref]/1.1), "const int&&" from a class with "operator int&()".
        bool any = false;
        bool unknown = false;
        conversion_functions(s, Entity{ft.a, ft.d}, to, contextual, depth, &any, &unknown, nullptr, nullptr, nullptr, object_category(arg), fq);
        if (!any && !unknown) return conv_of(Rank::None);
        // (Of several the one that is chosen may give one.)
        u32 told = 0;
        u32 told_inst = 0;
        QualType holder = 0;
        Conv after = {};
        const int chosen = unknown ? -1 : value_conversion_after(s, type_reference(s, arg.type, !lvalue), to, contextual, &told, &told_inst, &holder, &after);
        if (chosen == 0) return conv_of(Rank::None);
        if (chosen == 1) {
            Conv through = conv_of(Rank::User);
            through.is_ref = true;
            through.rref = true;
            through.ref_made = true;
            through.ref_quals = static_cast<u8>(tq);
            note_user_function(&through, told, after);
            return through;
        }
    }
    // (An lvalue pointer that differs in the qualifiers below alone, "const T*&&" given an "int*" variable: a related type,
    // so no temporary is made of it, [dcl.init.ref]/5.4.4 as clang has it.)
    // (Nor of one about to end that is const where the reference's own type is not.)
    if ((lvalue || (arg.category == kXvalue && (fq & ~tq & (kQualConst | kQualVolatile)) != 0)) && ft.kind == tt.kind && (tt.kind == TypeKind::Pointer || tt.kind == TypeKind::MemberPointer) && similar_types(s, from, target)) return conv_of(Rank::None);
    Conv c = convert_value(s, arg, target, user_ok, contextual, depth);
    c.is_ref = true;
    c.rref = true;
    c.ref_made = true;
    c.ref_quals = static_cast<u8>(tq);
    c.perfect = false;
    return c;
}

// Whether a parameter of (canonical) type `c` is a reference that no list makes what it refers to for: "T&", or a volatile one.
static bool takes_lvalues_alone(Sema* s, const Type& c) {
    return c.kind == TypeKind::LValueRef && (qt_quals(canonical(s, c.a)) & (kQualConst | kQualVolatile)) != kQualConst;
}

// convert for an argument to a candidate's parameter, remembered: the same few argument types
// meet the same parameters of the same operators over and over (every operator== there is,
// for each comparison of a class).

// Whether class `target` may be made from a list of `n` initializers, n of two or more: false
// only where it certainly is not, an aggregate of fewer members that each hold one value, or a
// class none of whose constructors takes that many ("FNullOpt" or "EInPlace" given two).
// `lists`: where every initializer is itself a list of two or more, how many the shortest has;
// 0 otherwise.
// `all_lists`: every initializer is a list, of any number, "{{1}, {2}}".
bool list_not_deduced(Sema* s, u32 tmpl, const Type& wt, u32 index, bool empty);
static bool lists_not_deduced(Sema* s, u32 tmpl, const Type& wt, u32 n);

// (`inherited`: only the constructors a class declares, as one that inherits them has them.)
static bool list_may_make(Sema* s, QualType target, u32 n, u32 lists, bool all_lists, bool inherited = false, u32 depth = 0) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, target);
    if (c.kind != TypeKind::Record) return true;
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr) return true;
    if (!inherited && plain_aggregate(s, target)) {
        for (u32 i = 0; i < layout->field_count; ++i) {
            QualType ft = decl_type(s, s->field_decls.data[layout->first_field + i], layout->inst);
            if (ft == 0 || is_unresolved(s, ft)) return true;
            TypeKind kind = canonical_type(s, ft).kind;
            if (kind == TypeKind::Array || kind == TypeKind::Record) return true;  // (braces elided: not counted)
        }
        return n <= ((layout->flags & kLayoutUnion) ? 1u : layout->field_count);
    }
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return true;
    bool inherits = inherits_constructors(s, def);
    if (inherits) {
        // (A class that inherits its bases' constructors: may be made by one of theirs, "using
        // TJson::TJson" of "TJson(const BaseType&)", which a list of nine numbers is not.)
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        if (depth > 8 || !class_bases(s, def, c.d, &bases, &base_count, &why)) return true;
        for (u32 i = 0; i < base_count; ++i) {
            if (list_may_make(s, type_record(s, tag_key(s, bases[i].decl), bases[i].inst), n, lists, all_lists, true, depth + 1)) return true;
        }
    }
    u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    // (No constructor of its own: perhaps an aggregate with bases. Not one that inherits its
    // bases', nor, for the class that does, such a base.)
    if (found == nullptr) return !inherits && !inherited;
    u32 steps = 0;
    for (u32 x = *found; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 256) return true;
        u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : d.kind == DeclKind::Function ? x : 0;
        if (fn == 0) return true;
        // (An explicit one makes no parameter of a list, as clang has it: "Opt = {{...}, {}}"
        // is not Opt's operator=(Opt&&) by "explicit Opt(EInPlace, Args&&...)".)
        if (explicit_token(s, fn) != 0 && !explicit_is_conditional(s, fn)) continue;
        u32 count = 0;
        bool pack = false;
        u32 needed = required_params(s, fn, &count, &pack);
        // ("Va(int, ...)": any number of them.)
        const QualType written = needed > n || n <= count || pack ? 0
                                 : d.kind == DeclKind::Function   ? decl_type(s, fn, env)
                                                                  : decl_type_written(s, fn);
        if (written != 0 && (type_of(s, type_of(s, written).canonical).flags & kTypeVariadic)) return true;
        if (needed <= n && (n <= count || pack)) {
            if (all_lists && !pack && d.kind == DeclKind::FunctionTemplate) {
                // (Nor does a template whose arguments no list tells, std::stack's "stack(InputIt, InputIt)".)
                QualType there = decl_type(s, fn, env);
                const Type tt = there != 0 ? type_of(s, type_of(s, there).canonical) : Type{};
                if (tt.kind == TypeKind::Function && tt.c >= n && lists_not_deduced(s, x, tt, n)) continue;
            }
            // (Of initializers that are all lists of two or more, a constructor with a number,
            // a pointer or an enum among the parameters they are given to takes none.)
            if (lists == 0 || pack) return true;
            // (Of a template, its parameters as written: one that names its parameters may be
            // anything.)
            // (Its class's own types as the class's instance has them, "SizeType ExtraSlack" in
            // TArray's "TArray(TArray<OtherElementType, AllocatorType>&& Other, SizeType ExtraSlack)".)
            QualType type = d.kind == DeclKind::Function ? decl_type(s, x, env) : decl_type(s, fn, env);
            if (type == 0 && d.kind != DeclKind::Function) type = decl_type_written(s, fn);
            if (type == 0 || (d.kind == DeclKind::Function && is_unresolved(s, type))) return true;
            const Type ft = type_of(s, type_of(s, type).canonical);
            if (ft.kind != TypeKind::Function || ft.c < n) return true;
            bool scalar = false;
            for (u32 i = 0; i < n && !scalar; ++i) {
                if (is_unresolved(s, s->type_lists.data[ft.b + i])) continue;
                QualType param = canonical(s, s->type_lists.data[ft.b + i]);
                const Type pt = type_of(s, param);
                QualType held = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef ? canonical(s, pt.a) : param;
                TypeKind kind = type_of(s, held).kind;
                scalar = kind == TypeKind::Builtin || kind == TypeKind::Pointer || kind == TypeKind::MemberPointer || kind == TypeKind::Enum;
            }
            if (!scalar) return true;
            continue;
        }
        if (needed > 1 || count == 0) continue;
        // (One from a std::initializer_list, which takes the list whole: "TArray({&A, &B})".
        // A template's parameter that is one of its own, "T&&", takes no list at all.)
        if (d.kind != DeclKind::Function) {
            QualType written_type = decl_type_written(s, fn);
            const Type wt = written_type != 0 ? type_of(s, type_of(s, written_type).canonical) : Type{};
            if (wt.kind == TypeKind::Function && wt.c != 0 && list_not_deduced(s, x, wt, 0, false)) continue;
            return true;
        }
        QualType type = decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) return true;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function || ft.c == 0) return true;
        const Type first = canonical_type(s, s->type_lists.data[ft.b]);
        const Type held = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical_type(s, first.a) : first;
        if (held.kind != TypeKind::Record || held.d == 0 || takes_lvalues_alone(s, first)) continue;
        u32 tmpl = s->insts.data[held.d].tmpl;
        Str name = tmpl != 0 && p->decls.data[tmpl].name != 0 && p->decls.data[tmpl].name < kNameSpecial ? ident_text(s, p->decls.data[tmpl].name) : Str{};
        if (name.len == 16 && std::memcmp(name.data, "initializer_list", 16) == 0) {
            // (Of initializers that are all lists of two or more, an element of a class made of
            // none of them: "TArray<FFormatArgumentValue>" from "{{Key, Text}, {Key, Text}}",
            // which is a map's.)
            const TArg element = s->insts.data[held.d].arg_count == 1 ? s->targs.data[s->insts.data[held.d].first_arg] : TArg{};
            if (lists != 0 && element.kind == ArgKind::Type && element.type != 0 && !is_unresolved(s, element.type) &&
                canonical_type(s, element.type).kind == TypeKind::Record && !list_may_make(s, element.type, lists, 0, false)) continue;
            return true;
        }
    }
    return false;
}

// Whether something of type `held` in a list with a string literal in it is taken as that literal: an array of const elements.
static bool may_be_string(Sema* s, QualType held) {
    const Type t = canonical_type(s, held);
    const Type a = t.kind == TypeKind::LValueRef ? canonical_type(s, t.a) : t;
    return a.kind == TypeKind::Array && (canonical(s, a.a) & kQualConst) != 0;
}

// Whether a class may be made from a list whose only initializer is a list of two or more,
// "{{TEXT("Name"), Value}}": by a constructor that takes one argument made from the inner list.
// Not its copy or move constructor, [over.best.ics]/4, nor one taking a number, a pointer or an
// enum, which several initializers never make. False only where every constructor was seen.
static bool list_in_list_may_make(Sema* s, QualType target, u32 inner, QualType inner_first) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, target);
    if (c.kind != TypeKind::Record || plain_aggregate(s, target)) return true;
    Why why = Why::None;
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why) || inherits_constructors(s, def)) return true;
    u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    if (found == nullptr) return true;
    QualType self = canonical(s, target) & ~kQualMask;
    u32 steps = 0;
    for (u32 x = *found; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 256) return true;
        u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : d.kind == DeclKind::Function ? x : 0;
        if (fn == 0) return true;
        if (d.kind == DeclKind::Function && (d.flags & kDeclTemplated)) continue;  // a template's own function, looked at with it
        // (Nor an explicit one, as list_may_make has it: "explicit TArray(ElementAllocatorType&&)".)
        if (explicit_token(s, fn) != 0 && !explicit_is_conditional(s, fn)) continue;
        u32 count = 0;
        bool pack = false;
        u32 needed = required_params(s, fn, &count, &pack);
        if (needed > 1 || (count == 0 && !pack)) continue;
        // Its first parameter, as declared.
        u32 param = p->decls.data[fn].first_child;
        while (param != 0 && p->decls.data[param].kind != DeclKind::Param) param = p->decls.data[param].next;
        if (param == 0) return true;
        QualType first = 0;
        if (d.kind == DeclKind::Function && (p->decls.data[param].flags & kDeclPack)) {
            // ("P(const Params&... ps)" of a class template's own pack: as many parameters as this class has.)
            const QualType whole = decl_type(s, fn, env);
            const Type ft = whole != 0 && !is_unresolved(s, whole) ? canonical_type(s, whole) : Type{};
            if (ft.kind != TypeKind::Function) return true;
            if (ft.c != 1) continue;
            first = s->type_lists.data[ft.b];
        } else {
            first = decl_type(s, param, env);
        }
        if (first == 0) return true;
        first = canonical(s, first);
        const Type rt = type_of(s, first);
        QualType held = rt.kind == TypeKind::LValueRef || rt.kind == TypeKind::RValueRef ? canonical(s, rt.a) : first;
        TypeKind kind = type_of(s, held).kind;
        if (d.kind == DeclKind::FunctionTemplate) {
            // (Of a template, one of its own type parameters, "T&&" or a pack of them: nothing
            // is deduced from a list for it, so it takes none.)
            if (p->decls.data[param].flags & kDeclPack) continue;
            QualType written_type = decl_type_written(s, fn);
            const Type wt = written_type != 0 ? type_of(s, type_of(s, written_type).canonical) : Type{};
            if (wt.kind == TypeKind::Function && wt.c != 0 && list_not_deduced(s, x, wt, 0, false)) continue;
            return true;
        }
        if (is_unresolved(s, first)) return true;
        if (kind == TypeKind::Builtin || kind == TypeKind::Pointer || kind == TypeKind::MemberPointer || kind == TypeKind::Enum) continue;
        if ((held & ~kQualMask) == self) continue;  // the copy or the move, [over.best.ics]/4
        if (kind == TypeKind::Record) {
            // (A std::initializer_list takes the inner list whole.)
            const Type ht = type_of(s, held);
            u32 of = ht.d != 0 ? s->insts.data[ht.d].tmpl : 0;
            Str name = of != 0 && p->decls.data[of].name != 0 && p->decls.data[of].name < kNameSpecial ? ident_text(s, p->decls.data[of].name) : Str{};
            if (name.len == 16 && std::memcmp(name.data, "initializer_list", 16) == 0) {
                // (It is given the inner list itself, whose first initializer must make an element:
                // not "TArray<int64>" from "{{DomainID, Keys}}", whose DomainID is no number.)
                const TArg element = ht.d != 0 && s->insts.data[ht.d].arg_count == 1 ? s->targs.data[s->insts.data[ht.d].first_arg] : TArg{};
                if (inner_first != 0 && element.kind == ArgKind::Type && element.type != 0 && !is_unresolved(s, element.type)) {
                    TypeKind element_kind = canonical_type(s, element.type).kind;
                    bool scalar = element_kind == TypeKind::Builtin || element_kind == TypeKind::Pointer || element_kind == TypeKind::Enum;
                    Expr one = expr_of_declared(s, inner_first, false);
                    one.is_string = may_be_string(s, inner_first);
                    if (scalar && convert(s, one, element.type, true, false, 0).rank == Rank::None) continue;
                    // (Of a class element, one made of the inner list's initializers, or made of
                    // its first, the inner list being the std::initializer_list itself: not
                    // "TArray<FFormatArgumentValue>" from "{{TEXT("A"), Text}}", which is a map's.)
                    if (element_kind == TypeKind::Record && inner >= 2 && !list_may_make(s, element.type, inner, 0, false) &&
                        convert(s, one, element.type, true, false, 0).rank == Rank::None) continue;
                }
                return true;
            }
            if (!list_may_make(s, held, inner, 0, false)) continue;
        }
        return true;
    }
    return false;
}

}  // namespace

u32 function_of_set(Sema* s, const Expr& arg, QualType to) {
    const Type tc = canonical_type(s, to);
    QualType wanted = canonical(s, to) & ~kQualMask;
    if (tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef) {
        wanted = canonical(s, tc.a) & ~kQualMask;
        if (type_of(s, wanted).kind == TypeKind::Function) wanted = type_pointer(s, wanted);
    }
    const Type wt = type_of(s, wanted);
    if (wt.kind == TypeKind::Record) {
        // (The one the class's constructor takes, "use(f)" of "use(X)" and "X(int (*)(int))".)
        const OverloadResult made = resolve_constructor(s, wanted, &arg, 1, true, false);
        const QualType type = made.kind == Overload::Chosen && made.implicit == kImplicitNone ? decl_type(s, made.decl, made.inst) : 0;
        const Type ct = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ct.kind != TypeKind::Function || ct.c == 0) return 0;
        const QualType first = s->type_lists.data[ct.b];
        const Type ft = canonical_type(s, first);
        const bool refers = ft.kind == TypeKind::LValueRef || ft.kind == TypeKind::RValueRef;
        return (refers ? canonical_type(s, ft.a) : ft).kind == TypeKind::Record ? 0 : function_of_set(s, arg, first);
    }
    if ((wt.kind != TypeKind::Pointer && wt.kind != TypeKind::MemberPointer) || canonical_type(s, wt.a).kind != TypeKind::Function) return 0;
    const u32 count = s->type_lists.data[arg.address_inst];
    u32 found = 0;
    bool exact = false;
    for (u32 i = 0; i < count; ++i) {
        const QualType pointer = canonical(s, s->type_lists.data[arg.address_inst + 1 + i]);
        if (pointer == wanted) {
            // (Two functions of that type, of two namespaces: neither is meant, [over.over]/5.)
            if (exact || (found != 0 && wt.kind == TypeKind::Pointer)) return 0;
            exact = true;
            found = i + 1;
            continue;
        }
        if (exact && wt.kind != TypeKind::Pointer) continue;
        // (A function that does not throw for a pointer to one that may, and a member of a base for a pointer to the derived class's.)
        const Type pt = type_of(s, pointer);
        if (pt.kind != wt.kind || !function_given_to(s, pt.a, canonical(s, wt.a))) continue;
        Expr one = {};
        one.type = pointer;
        const Rank rank = convert_value(s, one, wanted, false, false, 1).rank;
        if (rank == Rank::None || rank == Rank::Unknown) continue;
        if (found != 0 && wt.kind == TypeKind::Pointer) return 0;
        found = i + 1;
    }
    return found;
}

// Whether `c` is a type of character, whose arrays a string literal makes.
bool is_character(const Type& c) {
    return c.kind == TypeKind::Builtin && (c.builtin == Builtin::Char || c.builtin == Builtin::SChar || c.builtin == Builtin::UChar || c.builtin == Builtin::WChar || c.builtin == Builtin::Char8 ||
                                           c.builtin == Builtin::Char16 || c.builtin == Builtin::Char32);
}

// E, if `type` is std::initializer_list<E>; else 0.
QualType std_list_element(Sema* s, QualType type) {
    const Type c = canonical_type(s, type);
    u32 tmpl = c.kind == TypeKind::Record && c.d != 0 ? s->insts.data[c.d].tmpl : 0;
    if (tmpl == 0 || s->insts.data[c.d].arg_count != 1 || s->p->decls.data[tmpl].name == 0 || s->p->decls.data[tmpl].name >= kNameSpecial) return 0;
    Str name = ident_text(s, s->p->decls.data[tmpl].name);
    const TArg element = s->targs.data[s->insts.data[c.d].first_arg];
    if (name.len != 16 || std::memcmp(name.data, "initializer_list", 16) != 0 || element.kind != ArgKind::Type || element.type == 0 || is_unresolved(s, element.type)) return 0;
    return element.type;
}

// An initializer of a list whose initializers are all alike. (An object is const, or about to end, as it is given: that says which
// conversion functions of its class there are, "{x}" of a const x beside "operator int()".)
static Expr listed_alike(Sema* s, const Expr& list) {
    Expr element = expr_of_declared(s, list.type, false);
    if (canonical_type(s, list.type).kind != TypeKind::Record) return element;
    element.category = list.list_category;
    element.type |= list.list_quals;
    return element;
}

// The one initializer of a list, "{x}", as an argument itself.
Expr list_element(Sema* s, const Expr& list) {
    Expr element = expr_of_declared(s, list.type, false);
    element.category = list.list_category;
    // (A number's prvalue has none.)
    if (list.list_category != kPrvalue || canonical_type(s, list.type).kind == TypeKind::Record) element.type |= list.list_quals;
    element.is_null = list.list_zero;
    element.is_string = (list.list_strings & 1u) != 0;
    element.bit_width = list.list_count == 1 ? list.list_bits : u8{0};
    return element;
}

namespace {

// (A list of more lists than this is not judged by a class's constructors that take each as an argument.)
constexpr u32 kMaxListRows = 32;

// Whether initializer `index` of a list is a string literal, which also makes a "char*".
static bool list_string(const Expr& list, u32 index) { return index < 16 && ((list.list_strings >> index) & 1u) != 0; }

// The list "{}", as an argument.
static Expr empty_list(Sema* s) {
    Expr list = {};
    list.type = type_builtin(s, Builtin::Void);
    list.category = kPrvalue;
    list.is_list = true;
    return list;
}

// Initializer `index` of a list whose initializers are recorded one by one, some of them lists (Expr::list_elems, Expr::list_deep_elems),
// as an argument itself. False where it is not known (what a list of several holds).
static bool list_item(Sema* s, const Expr& list, u32 index, Expr* out) {
    const bool deep = list.list_elems == 0;
    if (deep && list.list_deep_elems == 0) return false;
    const u32 first = (deep ? list.list_deep_elems : list.list_elems) - 1;
    const bool null = ((list.list_nulls >> index) & 1u) != 0;
    const QualType held = s->type_lists.data[first + index];
    if (held != 0) {
        *out = expr_of_declared(s, held, false);
        out->is_null = null;
        out->is_string = list_string(list, index);
        return !is_unresolved(s, held) && canonical_type(s, held).builtin != Builtin::Void;
    }
    *out = empty_list(s);
    if (!deep || s->type_lists.data[first + list.list_count + index] == 0) return true;
    out->list_count = static_cast<u8>(min_of<u32>(s->type_lists.data[first + list.list_count + index], 255));
    const QualType alone = s->type_lists.data[first + 2 * u32{list.list_count} + index];
    if (alone == 0) return false;
    const Type t = type_of(s, alone);
    const bool by_ref = t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef;
    const QualType plain = by_ref ? canonical(s, t.a) : alone;
    out->type = plain & ~kQualMask;
    out->list_uniform = true;
    out->list_quals = static_cast<u8>(qt_quals(plain));
    out->list_category = !by_ref ? kPrvalue : t.kind == TypeKind::LValueRef ? kLvalue : kXvalue;
    out->list_zero = null && canonical_type(s, plain).kind == TypeKind::Builtin;
    out->list_strings = list_string(list, index) && may_be_string(s, alone) ? 1 : 0;
    return true;
}

Conv convert_argument(Sema* s, const Expr& arg, QualType to);

static bool starts_aggregate(Sema* s, const Expr& item, QualType type);
static bool takes_constructors_of_base(Sema* s, QualType cls);
static bool only_explicit_list_constructors(Sema* s, QualType cls, const Expr& given, u32 argc);

// Whether an initializer that is no list may make a member that is an array or an aggregate, whole or its first part.
static bool may_make_part(Sema* s, const Expr& item, QualType member) {
    const TypeKind kind = canonical_type(s, member).kind;
    return (kind == TypeKind::Array && item.is_string) || convert(s, item, member, true, false, 0).rank != Rank::None || starts_aggregate(s, item, member);
}

// Whether one of the members of aggregate `target` from number `from` on certainly cannot be made of "{}", as those past a list's
// initializers are: a reference, or an object of a class without a default constructor. (Not one with an initializer of its own.)
static bool rest_not_made(Sema* s, QualType target, u32 from) {
    const Type c = type_of(s, target);
    Why why = Why::None;
    const RecordLayout* found = layout_of(s, c.a, c.d, &why);
    if (found == nullptr || (found->flags & kLayoutUnion) || found->base_count != 0) return false;
    const RecordLayout layout = *found;
    for (u32 i = from; i < layout.field_count; ++i) {
        const u32 field = s->field_decls.data[layout.first_field + i];
        const QualType member = s->p->decls.data[field].init == 0 ? decl_type(s, field, layout.inst) : 0;
        if (member == 0 || is_unresolved(s, member)) continue;
        const TypeKind kind = canonical_type(s, member).kind;
        if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return true;
        if (kind == TypeKind::Record && convert_argument(s, empty_list(s), canonical(s, member) & ~kQualMask).rank == Rank::None) return true;
    }
    return false;
}

// How a number or a pointer that is a member of an aggregate is made of a list: of its one initializer, whatever the braces around it, which
// clang only warns of.
static Conv convert_braced_scalar(Sema* s, Expr one, QualType to) {
    for (u32 depth = 0; depth < 32 && one.is_list; ++depth) {
        if (one.list_count == 0) return conv_of(Rank::Exact);
        if (one.list_count > 1) return conv_of(depth == 0 ? Rank::None : Rank::Unknown);  // (with braces around it, "{{1, 2}}", clang takes it)
        one = one.list_items != 0 ? Expr{s->list_items.data[one.list_items - 1]} : one.list_nested != 0 ? Expr{} : list_element(s, one);
    }
    return one.type == 0 || is_unresolved(s, one.type) || canonical_type(s, one.type).builtin == Builtin::Void ? conv_of(Rank::Unknown) : convert(s, one, to, true, false, 0);
}

// The initializers of a list in braces, for what they are given to one after another.
struct ListPlace {
    const Expr* items;
    u32 count;
    u32 at;  // the next one
};
UC_ASSERT_PLAIN_DATA(ListPlace);

// The initializers of `list`, each as an argument itself, in `out`, which holds kMaxNestedItems. False where one is not told.
static bool told_items(Sema* s, const Expr& list, Expr* out) {
    if (list.designated != 0 || list.list_count > kMaxNestedItems) return false;
    if (list.list_items != 0) {
        for (u32 i = 0; i < list.list_count; ++i) out[i] = s->list_items.data[list.list_items - 1 + i];
        return true;
    }
    if (list.list_count == 0) return true;
    if (list.list_count == 1) {
        if (list.list_lists != 0 || list.type == 0 || is_unresolved(s, list.type) || canonical_type(s, list.type).builtin == Builtin::Void) return false;
        out[0] = list_element(s, list);
        return true;
    }
    if (list.list_elems == 0) return false;
    for (u32 i = 0; i < list.list_count; ++i) {
        if (!list_item(s, list, i, &out[i])) return false;
    }
    return true;
}

static Rank aggregate_rank(Sema* s, QualType cls, ListPlace* in, u32 depth);

// What a conversion found, where a member takes it: None, Unknown, or Exact for any other.
static Rank rank_told(const Conv& c) { return c.rank == Rank::None ? Rank::None : c.rank == Rank::Unknown || c.list_not_judged ? Rank::Unknown : Rank::Exact; }

// Whether a base, member or element of type `type` is made from the initializers at `in`, of which it takes its own, as clang's InitListChecker
// does it: Exact, None or Unknown. `has_init`: it has an initializer of its own. (That one narrows does not matter here.)
static Rank part_rank(Sema* s, QualType type, bool has_init, ListPlace* in, u32 depth) {
    if (type == 0 || is_unresolved(s, type) || depth > 16) return Rank::Unknown;
    const Type c = canonical_type(s, type);
    const bool reference = c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef;
    const QualType plain = canonical(s, type) & ~kQualMask;
    if (in->at == in->count) {
        if (has_init) return Rank::Exact;
        if (reference) return Rank::None;
        if (c.kind == TypeKind::Array) return c.b == 0 ? Rank::Exact : part_rank(s, c.a, false, in, depth + 1);
        return c.kind == TypeKind::Record ? rank_told(convert_argument(s, empty_list(s), plain)) : Rank::Exact;
    }
    const Expr one = in->items[in->at];
    if (c.kind == TypeKind::Array) {
        if ((c.flags & kTypeIncomplete) || c.b == 0) return Rank::Unknown;
        Expr inner[kMaxNestedItems] = {};
        ListPlace own = {inner, one.list_count, 0};
        if (one.is_list && !told_items(s, one, inner)) return Rank::Unknown;
        ListPlace* from = one.is_list ? &own : in;
        if (one.is_list) ++in->at;
        if (from->at < from->count && from->items[from->at].is_string && is_character(canonical_type(s, c.a))) {
            // (A string literal that fits.)
            const Type text = canonical_type(s, from->items[from->at].type);
            if (text.kind != TypeKind::Array) return Rank::Unknown;
            if ((canonical(s, text.a) & ~kQualMask) != (canonical(s, c.a) & ~kQualMask)) {
                // (No array takes a string of another width: "char16_t a[4]" none of "abc", "char a[4]" none of u"abc" [dcl.init.string].)
                const auto wide = [s](QualType t) {
                    const Type b = canonical_type(s, t);
                    return b.kind == TypeKind::Builtin && (b.builtin == Builtin::Char16 || b.builtin == Builtin::Char32 || b.builtin == Builtin::WChar);
                };
                return wide(text.a) || wide(c.a) ? Rank::None : Rank::Unknown;
            }
            ++from->at;
            return text.b > c.b || (one.is_list && own.at < own.count) ? Rank::None : Rank::Exact;
        }
        Rank all = Rank::Exact;
        for (u32 i = 0; i < c.b; ++i) {
            const bool last = from->at == from->count;  // (the elements left are made of nothing, each as this one is)
            const Rank element = part_rank(s, c.a, false, from, depth + 1);
            if (element == Rank::None) return element;
            if (element == Rank::Unknown) all = element;
            if (element == Rank::Unknown && canonical_type(s, c.a).kind == TypeKind::Record) return element;
            if (last) break;
        }
        return one.is_list && own.at < own.count ? Rank::None : all;
    }
    if (c.kind == TypeKind::Builtin || c.kind == TypeKind::Enum || c.kind == TypeKind::Pointer || c.kind == TypeKind::MemberPointer) {
        ++in->at;
        return rank_told(convert_braced_scalar(s, one, type));
    }
    if (one.is_list || reference) {
        ++in->at;
        return rank_told(one.is_list ? convert_argument(s, one, reference ? type : plain) : convert(s, one, type, true, false, 0));
    }
    if (c.kind != TypeKind::Record) return Rank::Unknown;
    const bool aggregate = class_is_aggregate(s, plain) && !class_not_aggregate(s, plain);
    // (A string literal makes no aggregate, only its first member.)
    const Rank whole = one.is_string && aggregate ? Rank::None : rank_told(convert(s, one, plain, true, false, 0));
    if (whole == Rank::None && aggregate) {
        const u32 first = in->at;
        const Rank members = aggregate_rank(s, plain, in, depth + 1);
        return members == Rank::Exact && in->at == first ? Rank::None : members;
    }
    ++in->at;
    return whole;
}

// The same of the bases and members of aggregate `cls`, in order.
static Rank aggregate_rank(Sema* s, QualType cls, ListPlace* in, u32 depth) {
    const Type c = canonical_type(s, cls);
    Why why = Why::None;
    const RecordLayout* found = layout_of(s, c.a, c.d, &why);
    if (found == nullptr || found->vbase_count != 0 || takes_constructors_of_base(s, cls)) return Rank::Unknown;
    const RecordLayout layout = *found;
    for (u32 i = 0; i < layout.base_count; ++i) {
        const BasePlace base = s->bases.data[layout.first_base + i];
        const Rank one = part_rank(s, type_record(s, base.decl, base.inst), false, in, depth + 1);
        if (one != Rank::Exact) return one;
    }
    Rank all = Rank::Exact;
    for (u32 i = 0; i < layout.field_count; ++i) {
        const u32 field = s->field_decls.data[layout.first_field + i];
        const Decl d = s->p->decls.data[field];
        if (d.kind != DeclKind::Field) {
            // (An unnamed struct or union takes its own, as a member with a name does. One of a named type, "struct A;" in Microsoft's mode, is not
            // told.)
            if (d.kind != DeclKind::Class || !(d.reserved & kClassAnonymousMember) || d.name != 0) return Rank::Unknown;
            if (in->at == in->count) continue;
            const Rank inner = part_rank(s, type_record(s, tag_key(s, field), layout.inst), true, in, depth + 1);
            if (inner != Rank::Exact) return inner;
            if (layout.flags & kLayoutUnion) break;
            continue;
        }
        const QualType member = decl_type(s, field, layout.inst);
        if (d.name == 0) continue;  // ("int : 8;")
        const Rank one = part_rank(s, member, d.init != 0, in, depth + 1);
        if (one == Rank::None) return one;
        if (one == Rank::Unknown) {
            const TypeKind kind = member != 0 && !is_unresolved(s, member) ? canonical_type(s, member).kind : TypeKind::None;
            if (kind == TypeKind::None || kind == TypeKind::Record || kind == TypeKind::Array) return one;  // (how many it takes is not told)
            all = one;
        }
        if (layout.flags & kLayoutUnion) break;
    }
    return all;
}

// The conversion of `list` to the aggregate `cls`, member by member: User, None, or Unknown where that is not told.
static Conv convert_to_aggregate(Sema* s, const Expr& list, QualType cls) {
    Expr items[kMaxNestedItems] = {};
    if (!told_items(s, list, items)) return conv_of(Rank::Unknown);
    ListPlace in = {items, list.list_count, 0};
    const Rank made = aggregate_rank(s, canonical(s, cls) & ~kQualMask, &in, 0);
    return conv_of(made != Rank::Exact ? made : in.at < in.count ? Rank::None : Rank::User);
}

// The conversion of a list whose initializers are all told (Expr::list_items) to an array, a std::initializer_list or a class, [over.ics.list]/4
// to /8: Unknown where that is not told. `target` is the type without a reference, `element` that of the array's or the list's elements, 0
// for a class.
static Conv convert_told_list(Sema* s, const Expr& list, QualType target, QualType element) {
    const auto item = [&](u32 i, QualType to) {
        const Expr one = s->list_items.data[list.list_items - 1 + i];
        return one.is_list ? convert_argument(s, one, to) : convert(s, one, to, true, false, 0);
    };
    if (element != 0) {
        const Type at = type_of(s, target);
        const u32 past = at.kind == TypeKind::Array && list.list_count < at.b ? 1 : 0;  // (one more, made from "{}")
        Conv worst = conv_of(Rank::Exact);
        for (u32 i = 0; i < list.list_count + past; ++i) {
            const Conv c = i < list.list_count ? item(i, element) : convert_argument(s, empty_list(s), element);
            if (c.rank == Rank::None || c.rank == Rank::Unknown) return conv_of(c.rank);
            if (c.list_not_judged) return conv_of(Rank::Unknown);
            if (i == 0 || compare_conv(c, worst) > 0) worst = c;
        }
        worst.perfect = false;
        worst.list_array_count = 0;
        worst.to_initializer_list = false;
        return worst;
    }
    if (!class_is_aggregate(s, target) || class_not_aggregate(s, target) || takes_constructors_of_base(s, target)) {
        Expr items[kMaxNestedItems] = {};
        for (u32 i = 0; i < list.list_count; ++i) items[i] = s->list_items.data[list.list_items - 1 + i];
        const OverloadResult made = constructors_in(s, target & ~kQualMask, items, list.list_count, true, true, true, false);
        if (made.to_bit_field) {
            // (A conversion like another, and an error where it is the one chosen.)
            Conv by_reference = conv_of(Rank::User);
            by_reference.to_bit_field = true;
            return by_reference;
        }
        // (An explicit constructor from a std::initializer_list makes no conversion.)
        if (made.kind == Overload::Chosen && made.list_element != 0 && explicit_in(s, made.decl, made.inst) == 1 && only_explicit_list_constructors(s, target, items[0], list.list_count)) return conv_of(Rank::None);
        if (made.kind != Overload::Chosen && made.surely_ambiguous) {
            // (By two of them alike: a conversion as good as any other by a constructor, and an error where it is the one chosen.)
            Conv by_several = conv_of(Rank::User);
            by_several.user_several = true;
            return by_several;
        }
        return conv_of(made.kind == Overload::Chosen ? Rank::User : made.kind == Overload::None ? Rank::None : Rank::Unknown);
    }
    return convert_to_aggregate(s, list, target);
}

// The list `arg` for parameter type `to` of a function that is called by its name alone, no other being of that name, where clang converts nothing
// but initializes the parameter: an array is then made of a list that leaves out braces, "{1, 2, 3, 4}" for a "Pair (&&)[2]".
static Conv convert_as_initialized(Sema* s, const Expr& arg, QualType to) {
    const Type tc = canonical_type(s, to);
    const bool reference = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef;
    const Type held = reference ? canonical_type(s, tc.a) : Type{};
    Expr items[kMaxNestedItems] = {};
    if (held.kind != TypeKind::Array || (held.flags & kTypeIncomplete) || held.b == 0 || arg.designated != 0 || !told_items(s, arg, items))
        return conv_of(Rank::None);
    u32 quals = 0;
    for (QualType level = tc.a; canonical_type(s, level).kind == TypeKind::Array; level = canonical_type(s, level).a)
        quals |= qt_quals(canonical(s, level)) | qt_quals(canonical(s, canonical_type(s, level).a));
    if (tc.kind == TypeKind::LValueRef && (quals & (kQualConst | kQualVolatile)) != kQualConst) return conv_of(Rank::None);
    ListPlace in = {items, arg.list_count, 0};
    const Rank made = part_rank(s, canonical(s, tc.a) & ~kQualMask, false, &in, 0);
    Conv c = conv_of(made != Rank::Exact || in.at < in.count ? Rank::None : Rank::User);
    c.is_ref = true;
    c.rref = tc.kind == TypeKind::RValueRef;
    return c;
}

// How that initializer converts to `element`: Unknown where it is not known.
static Conv convert_item(Sema* s, const Expr& list, u32 index, QualType element) {
    Expr item = {};
    if (list_item(s, list, index, &item)) return item.is_list ? convert_argument(s, item, element) : convert(s, item, element, true, false, 0);
    // (No number or pointer is made of several.)
    const TypeKind kind = canonical_type(s, element).kind;
    return conv_of(item.is_list && item.list_count >= 2 && (kind == TypeKind::Builtin || kind == TypeKind::Pointer || kind == TypeKind::Enum) ? Rank::None : Rank::Unknown);
}

// The inner list `index` of a list of lists (Expr::list_row_elems), as an argument itself.
static Expr list_row(Sema* s, const Expr& list, u32 index) {
    const u32 first = list.list_row_elems + index * list.list_row_size;
    const QualType* held = s->type_lists.data + (first - 1);
    Expr row = {};
    row.category = kPrvalue;
    row.is_list = true;
    row.list_count = list.list_row_size;
    row.list_uniform = true;
    row.list_nulls = static_cast<u8>((list.list_row_nulls >> (index * list.list_row_size)) & ((1u << list.list_row_size) - 1u));
    if (row.list_count >= 2) row.list_elems = first;
    for (u32 i = 0; i < row.list_count; ++i) {
        const Type t = type_of(s, held[i]);
        const bool by_ref = t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef;
        const QualType plain = by_ref ? canonical(s, t.a) : held[i];
        if (i == 0) {
            row.type = plain & ~kQualMask;
            row.list_quals = static_cast<u8>(qt_quals(plain));
            row.list_category = !by_ref ? kPrvalue : t.kind == TypeKind::LValueRef ? kLvalue : kXvalue;
        }
        row.list_uniform = row.list_uniform && row.type == (plain & ~kQualMask);
        if (list_string(list, index) && may_be_string(s, held[i])) row.list_strings |= static_cast<u16>(1u << i);
    }
    row.list_zero = row.list_count == 1 && (row.list_nulls & 1u) != 0 && canonical_type(s, row.type).kind == TypeKind::Builtin;
    return row;
}

// Whether the one initializer of a list may start aggregate `type`: it converts to the first member, or to the first element of an array, or
// starts that one without braces of its own, "{1}" for "struct { int Rows[4]; }". True where that is not told.
static bool starts_aggregate(Sema* s, const Expr& item, QualType type) {
    for (u32 depth = 0; depth < 8; ++depth) {
        const Type c = canonical_type(s, type);
        if (c.kind == TypeKind::Array) {
            type = c.a;
        } else {
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
            if (layout == nullptr || layout->base_count != 0) return true;
            if (layout->field_count == 0) return depth != 0;
            type = decl_type(s, s->field_decls.data[layout->first_field], layout->inst);
        }
        if (type == 0 || is_unresolved(s, type) || convert(s, item, type, true, false, 0).rank != Rank::None) return true;
        const Type member = canonical_type(s, type);
        // (An array of characters may be made from a string.)
        if (member.kind == TypeKind::Array ? canonical_type(s, member.a).kind == TypeKind::Builtin && canonical_type(s, item.type).kind != TypeKind::Record
                                           : member.kind != TypeKind::Record || !plain_aggregate(s, type)) {
            return member.kind == TypeKind::Array;
        }
    }
    return true;
}

// Whether the one initializer of a list starts the first base of aggregate `cls`, itself an aggregate, without braces of its own: "{1}" for a
// "struct D : S { }" of a "struct S { int m; }".
static bool starts_base(Sema* s, const Expr& item, QualType cls) {
    for (u32 depth = 0; depth < 8 && class_is_aggregate(s, cls) && !takes_constructors_of_base(s, cls); ++depth) {
        const Type c = canonical_type(s, cls);
        Why why = Why::None;
        const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
        if (layout == nullptr) return false;
        if (layout->base_count == 0) return depth != 0 && layout->field_count != 0 && starts_aggregate(s, item, cls);
        const BasePlace& base = s->bases.data[layout->first_base];
        cls = type_record(s, base.decl, base.inst);
    }
    return false;
}

// Asked of its validity, "f<T>({std::declval<U>()})": whether the constructor that makes the parameter's class from the list's one
// initializer is deleted, or not there. The list is still converted to it, and the call is then ill-formed.
static bool list_not_constructed(Sema* s, const Expr& arg, QualType target, bool is_ref) {
    if (s->unevaluated != 0 && s->copy_probe == 0 && arg.list_count > 1 && arg.designated == 0 &&
        canonical_type(s, target).kind == TypeKind::Record && takes_constructors_of_base(s, target)) {
        // (By a constructor of a base's that is deleted here.)
        Expr items[kMaxNestedItems];  // plain-data-ok: told_items fills list_count of them
        if (!told_items(s, arg, items)) return false;
        ++s->copy_probe;
        const OverloadResult made = resolve_constructor(s, target & ~kQualMask, items, arg.list_count, true, true);
        --s->copy_probe;
        return made.kind == Overload::Chosen && made.decl != 0 && made.implicit == kImplicitNone &&
               inherited_constructor_deleted(s, target & ~kQualMask, made.decl, made.inst);
    }
    if (s->unevaluated == 0 || s->copy_probe != 0 || arg.list_count != 1 || arg.list_inner != 0 || arg.designated != 0 || is_ref || arg.type == 0 || is_unresolved(s, arg.type)) return false;
    if (canonical_type(s, arg.type).builtin == Builtin::Void || canonical_type(s, target).kind != TypeKind::Record) return false;
    const QualType made_class = target & ~kQualMask;
    Expr element = list_element(s, arg);
    if (starts_base(s, element, made_class)) return false;
    // (An object of the class made there is the parameter itself.)
    if (element.category == kPrvalue && (canonical(s, element.type) & ~kQualMask) == made_class) return false;
    element.is_null = arg.list_zero;
    // (An aggregate is made of its members, and a std::initializer_list of its elements, by no constructor.)
    const bool of_members = canonical_type(s, element.type).kind != TypeKind::Record && class_is_aggregate(s, made_class) && !class_not_aggregate(s, made_class);
    if (of_members || std_list_element(s, made_class) != 0) return false;
    ++s->copy_probe;
    // (The zero of "{0}" may be a null pointer, which its type does not say.)
    bool none = !arg.list_zero && class_constructible_from(s, made_class, element) == 0;
    // (Of an object of another class: no explicit function converts it here, which beside another would be ambiguous.)
    // (Nor do constructors asked by the type alone tell what a bit-field converts to without loss.)
    if (none && (element.bit_width != 0 || canonical_type(s, element.type).kind == TypeKind::Record))
        none = constructors_for(s, made_class, &element, 1, true, true, false).kind != Overload::Chosen;
    // (A constructor that takes the list itself, "X(std::initializer_list<T>)", makes it whatever the others do. An explicit one that is
    // chosen, [over.match.list], is ill-formed.)
    const OverloadResult made = constructors_for(s, made_class, &element, 1, false, true, false);
    if (made.kind == Overload::Chosen && made.implicit == kImplicitNone)
        none = (none && made.list_element == 0) || explicit_in(s, made.decl, made.inst) == 1;
    --s->copy_probe;
    return none || (arg.list_zero && made.kind == Overload::None);
}

static bool list_deduces_nothing(Sema* s, QualType param, bool empty);

// Whether the function template `d` may take `argc` arguments, by how many parameters it has.
static bool template_may_take(Sema* s, const Decl& d, u32 argc) {
    const u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : 0;
    if (fn == 0) return true;
    u32 params = 0;
    for (u32 c = s->p->decls.data[fn].first_child; c != 0; c = s->p->decls.data[c].next) {
        if (s->p->decls.data[c].kind != DeclKind::Param) continue;
        ++params;
        if (s->p->decls.data[c].flags & kDeclPack) return true;
    }
    if (params >= argc) return true;
    const QualType written = decl_type_written(s, fn);
    return written != 0 && (type_of(s, type_of(s, written).canonical).flags & kTypeVariadic) != 0;
}

// Whether `cls` has constructors from a std::initializer_list, its own and those it takes from its bases, all of them
// explicit, and no other that is not and could take `argc` arguments but to copy or move it: an argument in braces is then made by none.
static bool only_explicit_list_constructors(Sema* s, QualType cls, const Expr& given, u32 argc) {
    const Type c = canonical_type(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    // (An object that converts itself to the class, or to one derived from it, is then copied or moved.)
    if (argc == 1 && canonical_type(s, given.type).kind == TypeKind::Record && expr_converts(s, given, canonical(s, cls) & ~kQualMask) != 0) return false;
    InheritedBase bases[kMaxInheritedBases] = {};
    u32 levels = 0;
    if (inherits_constructors(s, def) && !inherited_bases(s, def, env, bases, &levels, &why)) return false;
    enum : u32 { kMost = 8 };
    QualType own[kMost] = {};  // the element types of the class's own, which hide a base's of the same
    u32 count = 0;
    bool any = false;
    for (u32 level = 0; level <= levels; ++level) {
        const u32 of = level == 0 ? def : bases[level - 1].def;
        const u32 of_env = level == 0 ? env : bases[level - 1].env;
        const u32 scope = s->p->decls.data[of].own_scope;
        const u32* found = scope != 0 ? s->p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
        for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 64; x = s->p->decls.data[x].prev_named, ++steps) {
            const Decl& d = s->p->decls.data[x];
            if (d.scope != scope) continue;
            // (An explicit template makes no argument either, whatever it takes.)
            if (d.kind == DeclKind::FunctionTemplate && d.target != 0 && has_specifier(s, d.target, Kw::explicit_) &&
                explicit_in(s, d.target, of_env) == 1)
                continue;
            // (Nor does one of too few parameters, unless it is deduced from the list itself, "X(std::initializer_list<T>)".)
            if (d.kind == DeclKind::FunctionTemplate && !template_may_take(s, d, argc)) {
                const QualType written = decl_type_written(s, d.target);
                const Type wt = written != 0 ? type_of(s, type_of(s, written).canonical) : Type{};
                if (wt.kind == TypeKind::Function && wt.c != 0 && list_deduces_nothing(s, s->type_lists.data[wt.b], false)) continue;
            }
            if (d.kind != DeclKind::Function) return false;
            const QualType type = decl_type(s, x, of_env);
            if (type == 0 || is_unresolved(s, type)) return false;
            const Type ft = canonical_type(s, type);
            // ("X(...)" takes them, too.)
            if (ft.kind == TypeKind::Function && ft.c == 0 && (ft.flags & kTypeVariadic) && !never_implicit(s, x, of_env)) return false;
            if (ft.kind != TypeKind::Function || ft.c == 0) continue;
            const Type first = canonical_type(s, s->type_lists.data[ft.b]);
            const QualType held = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical(s, first.a) : canonical(s, s->type_lists.data[ft.b]);
            const QualType element = std_list_element(s, held);
            if (element == 0) {
                // (Another may take them: not an explicit one, which makes no argument, nor where the one element
                // converts to its first parameter by nothing.)
                if (!never_implicit(s, x, of_env) && (canonical(s, held) & ~kQualMask) != (canonical(s, cls) & ~kQualMask) && (ft.c >= argc || (ft.flags & kTypeVariadic)) &&
                    (argc != 1 || expr_converts(s, given, canonical(s, s->type_lists.data[ft.b])) != 0)) {
                    return false;
                }
                continue;
            }
            bool hidden = false;
            for (u32 i = 0; level != 0 && i < count; ++i) hidden = hidden || own[i] == element;
            if (hidden) continue;
            if (!never_implicit(s, x, of_env)) return false;
            if (level == 0) {
                if (count == kMost) return false;
                own[count++] = element;
            }
            any = true;
        }
    }
    return any;
}

// Whether `cls` takes its base's constructors, "using B::B": no aggregate to a conversion.
static bool takes_constructors_of_base(Sema* s, QualType cls) {
    const Type c = canonical_type(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    return c.kind == TypeKind::Record && class_pattern(s, c.a, c.d, &def, &env, &why) && inherits_constructors(s, def);
}

Conv convert_argument(Sema* s, const Expr& arg, QualType to) {
    if (arg.is_list) {
        // A list in braces: an object of the parameter's class, made by a constructor or
        // member by member, which whoever typed the call checks once the function is chosen.
        // To anything else it is not judged.
        if (to == 0 || is_unresolved(s, to)) return conv_of(Rank::Unknown);
        const Type tc = canonical_type(s, to);
        bool is_ref = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef;
        QualType target = is_ref ? canonical(s, tc.a) : canonical(s, to);
        // (One initializer of the type a reference is to: the reference is bound to it, as to that
        // initializer itself, [dcl.init.list]/3.10. "Wait({Task})" for "Wait(FTask&)".
        // Or of a class derived from it: "f({d})" for a "Base&".)
        bool related = is_ref && arg.list_count == 1 && arg.type != 0 && !is_unresolved(s, arg.type);
        if (related && (canonical(s, arg.type) & ~kQualMask) != (target & ~kQualMask)) {
            const Type et = canonical_type(s, arg.type);
            const Type rt = type_of(s, target);
            bool derived = false;
            Why why = Why::None;
            // (Or an array of the same elements, whose const is theirs, of that bound or the reference of none.)
            const bool sized = et.b == rt.b || (rt.flags & kTypeIncomplete);
            related = et.kind == TypeKind::Record ? rt.kind == TypeKind::Record && is_base_of(s, Entity{rt.a, rt.d}, Entity{et.a, et.d}, &derived, &why, 0) && derived
                                                  : et.kind == TypeKind::Array && rt.kind == TypeKind::Array && sized && without_quals(s, canonical(s, et.a), kQualMask) == without_quals(s, canonical(s, rt.a), kQualMask);
        }
        // (And a std::initializer_list from another alone in the braces, "f({list})": a copy of it.)
        related = related || (!is_ref && arg.list_count == 1 && arg.list_lists == 0 && arg.type != 0 && !is_unresolved(s, arg.type) && (canonical(s, arg.type) & ~kQualMask) == (target & ~kQualMask) &&
                              std_list_element(s, target) != 0);
        if (related) {
            Expr element = list_element(s, arg);
            // (A reference that could change a bit-field is judged as beside any object, and is an error once chosen.)
            if (tc.kind == TypeKind::LValueRef && (qt_quals(target) & kQualConst) == 0) element.bit_width = 0;
            return convert(s, element, to, false, false, 0);
        }
        if (const TypeKind kind = type_of(s, target).kind;
            arg.list_count == 1 && arg.list_items != 0 && kind != TypeKind::Record && kind != TypeKind::Array) {
            // (The name of several functions: that name's own conversion.)
            const Expr one = s->list_items.data[arg.list_items - 1];
            if (one.address_set != 0) return convert(s, one, to, false, false, 0);
        }
        if (const Type closure = type_of(s, target); closure.kind == TypeKind::Closure) {
            // (A lambda's object is made of no list but "{}", where it captures nothing, and "{f}" of another such object.)
            bool copied = arg.list_count == 1 && arg.designated == 0;
            if (copied && arg.list_nested != 0) {
                // ("{{f}}" too, and no other list in one.)
                Type of = arg.list_inner != 0 ? canonical_type(s, arg.list_inner) : Type{};
                if (of.kind == TypeKind::LValueRef || of.kind == TypeKind::RValueRef) of = canonical_type(s, of.a);
                copied = arg.list_nested == 2 && of.kind == TypeKind::Closure;
            } else if (copied && arg.type != 0) {
                const Type from = canonical_type(s, arg.type);
                copied = from.kind == TypeKind::Closure || (from.kind == TypeKind::Record && may_convert_by_template(s, arg.type, true));
            }
            if (arg.list_count != 0 ? !copied : !lambda_captures_nothing(s, closure.a) || s->p->before_cxx20) return conv_of(Rank::None);
            if (arg.list_count == 0) {
                if (tc.kind == TypeKind::LValueRef && !(qt_quals(target) & kQualConst)) return conv_of(Rank::None);
                Conv c = conv_of(Rank::User);
                c.is_ref = is_ref;
                c.rref = tc.kind == TypeKind::RValueRef;
                c.list_class = target & ~kQualMask;
                return c;
            }
        }
        // (To an array of unknown bound, "int (&&)[]": the list's own count of elements the array has, [dcl.init.list]/4.)
        if (type_of(s, target).kind == TypeKind::Array && type_of(s, target).b == 0 && (type_of(s, target).flags & kTypeIncomplete) && arg.list_count != 0 &&
            arg.designated == 0 && arg.list_count < 255) {  // (255 is "255 or more": longer ones are not judged.)
            const Type at = type_of(s, target);
            QualType bounded = type_array(s, at.a, arg.list_count, false);
            bounded |= qt_quals(target);
            Conv c = convert_argument(s, arg, is_ref ? type_reference(s, bounded, tc.kind == TypeKind::RValueRef) : bounded);
            if (c.rank != Rank::None && c.rank != Rank::Unknown) c.list_unknown = true;
            return c;
        }
        // (An array of const elements is itself const, [basic.type.qualifier]/3: "const T (&)[N]".)
        u32 target_quals = qt_quals(target);
        if (type_of(s, target).kind == TypeKind::Array) target_quals |= qt_quals(canonical(s, type_of(s, target).a));
        // (An array of arrays, given lists of lists or "{}": the elements' const is a level further in.)
        QualType level = arg.list_lists != 0 || arg.list_count == 0 ? target : 0;
        for (u32 depth = 0; depth < 8 && level != 0 && type_of(s, level).kind == TypeKind::Array; ++depth) {
            level = canonical(s, type_of(s, level).a);
            target_quals |= qt_quals(level);
        }
        // (A reference to what is volatile too is bound to no object made for it.)
        if (tc.kind == TypeKind::LValueRef && (target_quals & (kQualConst | kQualVolatile)) != kQualConst) return conv_of(Rank::None);
        // (A number or a pointer is made of one initializer or none, never of several. Of none,
        // "{}", it is a zero: no conversion at all, [over.ics.list]. "LockWrite({})" given a
        // pointer or a TArrayView.)
        TypeKind target_kind = type_of(s, target).kind;
        if (arg.designated != 0) {
            // "{.X = 1}" makes only an object of a class that has a member X, [dcl.init.aggr]/3.1:
            // no number, pointer or array, and no class without one.
            if (target_kind != TypeKind::Record) return conv_of(Rank::None);
            const Type rc = type_of(s, target);
            u32 member = 0;
            u32 member_inst = 0;
            Why why = Why::None;
            Found found = lookup_in_class(s, rc.a, rc.d, arg.designated, &member, &member_inst, &why, 0);
            if (found == Found::No || (found == Found::Yes && s->p->decls.data[member].kind != DeclKind::Field)) return conv_of(Rank::None);
            if (!class_is_aggregate(s, target)) return conv_of(Rank::None);
        }
        if (arg.list_items != 0 && (target_kind == TypeKind::Array || target_kind == TypeKind::Record)) {
            const Type held = type_of(s, target);
            const QualType listed = target_kind == TypeKind::Record ? std_list_element(s, target) : 0;
            const bool bounded = target_kind == TypeKind::Array && held.b != 0 && !(held.flags & kTypeIncomplete);
            if (bounded && arg.list_count > held.b) return conv_of(Rank::None);
            const QualType element = target_kind == TypeKind::Record ? listed : canonical(s, held.a) & ~kQualMask;
            if ((target_kind == TypeKind::Record || bounded) && !(element != 0 && is_unresolved(s, element))) {
                Conv c = convert_told_list(s, arg, target, element);
                if (c.rank == Rank::None) return c;
                if (c.rank != Rank::Unknown) {
                    c.is_ref = is_ref;
                    c.rref = tc.kind == TypeKind::RValueRef;
                    if (bounded) {
                        c.list_array_count = static_cast<u8>(min_of<u64>(held.b, 255));
                        c.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                        c.list_element = element;
                    }
                    if (listed != 0) c.to_initializer_list = true;
                    if (target_kind == TypeKind::Record && listed == 0) c.list_class = class_is_aggregate(s, target) && !takes_constructors_of_base(s, target) ? kListAggregate : target & ~kQualMask;
                    c.list_told = c.list_class != 0;
                    if (c.list_told) c.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                    return c;
                }
            }
        }
        // ("B (&&)[1]" given "{make_a()}": objects of one class, each converted to the element's as a parameter of that class is.)
        if (arg.list_items == 0 && arg.list_count != 0 && arg.list_nested == 0 && arg.list_lists == 0 && arg.designated == 0 && target_kind == TypeKind::Array &&
            !(type_of(s, target).flags & kTypeIncomplete) && arg.list_count <= type_of(s, target).b && arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).kind == TypeKind::Record) {
            const QualType element = canonical(s, type_of(s, target).a) & ~kQualMask;
            if (!is_unresolved(s, element) && canonical_type(s, element).kind == TypeKind::Record) {
                const Conv one = convert_argument(s, list_element(s, arg), element);
                if (one.rank == Rank::None) return one;
                if (one.rank != Rank::Unknown && !one.list_not_judged && arg.list_count == type_of(s, target).b) {
                    Conv c = one;
                    c.perfect = false;
                    c.is_ref = is_ref;
                    c.rref = tc.kind == TypeKind::RValueRef;
                    c.list_array_count = static_cast<u8>(min_of<u64>(type_of(s, target).b, 255));
                    c.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                    c.list_element = element;
                    c.to_initializer_list = false;
                    return c;
                }
            }
        }
        if (arg.list_count == 0 && (target_kind == TypeKind::Builtin || target_kind == TypeKind::Pointer || target_kind == TypeKind::MemberPointer || target_kind == TypeKind::Enum)) {
            Conv c = conv_of(Rank::Exact);
            c.is_ref = is_ref;
            c.ref_made = is_ref;
            c.rref = tc.kind == TypeKind::RValueRef;
            c.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
            return c;
        }
        if (target_kind == TypeKind::Function && arg.list_count == 0 && tc.kind == TypeKind::RValueRef) {
            // (Clang takes "{}" for an rvalue reference to a function as for one to a number, and then finds that nothing makes one.)
            Conv c = conv_of(Rank::Exact);
            c.is_ref = true;
            c.ref_made = true;
            c.rref = true;
            c.deleted_copy = true;
            return c;
        }
        // (No function is made of a list: a reference to one is bound to the one initializer that is a function, above.)
        if (target_kind == TypeKind::Function &&
            (arg.list_count != 1 || arg.list_nested != 0 ||
             (arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).builtin != Builtin::Void))) {
            return conv_of(Rank::None);
        }
        // (Nor is an array of no elements made, "int (&&)[]" given "{}".)
        if (arg.list_count == 0 && target_kind == TypeKind::Array && type_of(s, target).b == 0 && (type_of(s, target).flags & kTypeIncomplete)) return conv_of(Rank::None);
        if (arg.list_count == 0 && target_kind == TypeKind::Array && type_of(s, target).b != 0 && arg.designated == 0 && !(type_of(s, target).flags & kTypeIncomplete)) {
            // "{}" to an array of a known bound: each element made from nothing.
            QualType element = canonical(s, type_of(s, target).a);
            while (type_of(s, element).kind == TypeKind::Array && type_of(s, element).b != 0) element = canonical(s, type_of(s, element).a);
            const Type et = canonical_type(s, element);
            const bool objects = et.kind == TypeKind::Record || et.kind == TypeKind::Closure;
            if (!is_unresolved(s, element) && (objects || et.kind == TypeKind::Builtin || et.kind == TypeKind::Pointer ||
                                               et.kind == TypeKind::MemberPointer || et.kind == TypeKind::Enum)) {
                const Conv one = objects ? convert_argument(s, arg, element & ~kQualMask) : Conv{};
                if (objects && one.rank == Rank::None) return one;
                Conv c = conv_of(objects ? Rank::User : Rank::Exact);
                c.list_class = one.list_class;
                c.list_not_judged = objects && (one.rank != Rank::User || one.list_class == 0 || one.list_not_judged);  // (see below)
                c.is_ref = is_ref;
                c.rref = tc.kind == TypeKind::RValueRef;
                c.list_array_count = static_cast<u8>(min_of<u64>(type_of(s, target).b, 255));
                c.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                c.list_element = canonical(s, type_of(s, target).a) & ~kQualMask;
                return c;
            }
        }
        if (arg.list_count == 1 && arg.list_nested != 0 && arg.list_nested < 255 &&
            (target_kind == TypeKind::Builtin || target_kind == TypeKind::Pointer || target_kind == TypeKind::MemberPointer || target_kind == TypeKind::Enum)) {
            // (A list holding a list, "{{a, b}}" or "{{}}": nothing that is not a class or an array is made of it, [over.ics.list]/10.)
            return conv_of(Rank::None);
        }
        if (arg.list_count == 1 && target_kind == TypeKind::Builtin && arg.type != 0 && !is_unresolved(s, arg.type) && type_of(s, target).builtin != Builtin::Void &&
            ((canonical_type(s, arg.type).kind == TypeKind::Builtin && canonical_type(s, arg.type).builtin != Builtin::Void) || canonical_type(s, arg.type).kind == TypeKind::Enum)) {
            // One number, or an enumerator, for a number: its own conversion, or the reference binds
            // to it, [over.ics.list]/9 and /10. (That it narrows is no part of the conversion: the
            // function is chosen, and the call is then an error.)
            Expr element = list_element(s, arg);
            element.is_null = arg.list_zero;
            // (A bit-field is promoted by its width; a reference that could change it is judged as beside any object, and is an error once chosen.)
            if (tc.kind == TypeKind::LValueRef && (target_quals & kQualConst) == 0) element.bit_width = 0;
            return convert(s, element, to, false, false, 0);
        }
        if (arg.list_count == 1 && arg.list_nested == 0 && arg.designated == 0 && arg.type != 0 && !is_unresolved(s, arg.type) &&
            (canonical_type(s, arg.type).kind == TypeKind::Record || canonical_type(s, arg.type).kind == TypeKind::Closure) &&
            (target_kind == TypeKind::Builtin || target_kind == TypeKind::Pointer || target_kind == TypeKind::MemberPointer ||
             target_kind == TypeKind::Enum)) {
            // One object of a class, or a lambda, for a number, a pointer or an enumeration, or for a reference
            // to one: the conversion of that object, by a conversion function of its class, [over.ics.list].
            Conv c = convert(s, list_element(s, arg), target & ~kQualMask, true, false, 0);
            if (c.rank != Rank::None) {
                c.is_ref = is_ref;
                c.rref = tc.kind == TypeKind::RValueRef;
            }
            return c;
        }
        if (arg.list_count == 1 && !is_ref && arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).builtin != Builtin::Void &&
            (target_kind == TypeKind::Builtin || target_kind == TypeKind::Pointer || target_kind == TypeKind::MemberPointer)) {
            // One initializer of a number or a pointer: its own conversion, [over.ics.list]. (One
            // that narrows is not allowed: a pointer is not made a bool.)
            Expr element = listed_alike(s, arg);
            element.is_string = list_string(arg, 0);
            element.is_null = arg.list_zero;
            if (target_kind == TypeKind::Builtin) {
                if ((canonical(s, arg.type) & ~kQualMask) == (target & ~kQualMask)) return conv_of(Rank::Exact);
                // (A pointer makes no number but a bool: "uint64" given {StaticStruct()}.)
                TypeKind from_kind = canonical_type(s, arg.type).kind;
                if ((from_kind == TypeKind::Pointer || from_kind == TypeKind::MemberPointer || from_kind == TypeKind::Array) && type_of(s, target).builtin != Builtin::Bool) return conv_of(Rank::None);
                // (An object of a class with no conversion function to a number or a pointer
                // makes none, "bool" given {FName}.)
                if (canonical_type(s, arg.type).kind == TypeKind::Record) {
                    u32 fn = 0;
                    u32 fn_inst = 0;
                    int converts = scalar_conversion(s, canonical(s, arg.type) & ~kQualMask, false, kConvertAny, &fn, &fn_inst);
                    if (converts == 0) return conv_of(Rank::None);
                    // (One whose one conversion function makes that very type: that conversion,
                    // which does not narrow, "unsigned" given {Counter} of a class with an
                    // "operator uint32", beside a std::initializer_list<Counter>.)
                    if (converts == 1 && fn != 0) {
                        QualType made = conversion_target(s, fn, fn_inst);
                        const Type mc = made != 0 && !is_unresolved(s, made) ? type_of(s, made) : Type{};
                        QualType plain = mc.kind == TypeKind::LValueRef || mc.kind == TypeKind::RValueRef ? canonical(s, mc.a) : made != 0 ? canonical(s, made) : 0;
                        // (Or another integer type that holds every value of the one it makes, which
                        // does not narrow either, [dcl.init.list]/7.4: "size_type" given {Variant}
                        // of a class with an "operator bool", beside a std::initializer_list<Variant>.)
                        const Type pc = plain != 0 ? type_of(s, plain) : Type{};
                        const Type tt = type_of(s, target);
                        bool integers = pc.kind == TypeKind::Builtin && builtin_is_integer(pc.builtin) && builtin_is_integer(tt.builtin) && tt.builtin != Builtin::Bool;
                        bool holds = integers && (pc.builtin == Builtin::Bool ||
                                                  (builtin_is_signed(pc.builtin) == builtin_is_signed(tt.builtin) && builtin_size(tt.builtin) >= builtin_size(pc.builtin)) ||
                                                  (!builtin_is_signed(pc.builtin) && builtin_is_signed(tt.builtin) && builtin_size(tt.builtin) > builtin_size(pc.builtin)));
                        if (plain != 0 && ((plain & ~kQualMask) == (target & ~kQualMask) || holds)) {
                            Conv c = convert(s, element, target, true, false, 0);
                            if (c.rank == Rank::User) return c;
                        }
                    }
                }
                return convert(s, list_element(s, arg), target, true, false, 0);
            }
            // (By a conversion function of its class too.)
            const bool object = canonical_type(s, arg.type).kind == TypeKind::Record;
            Conv c = convert(s, object ? list_element(s, arg) : element, target, object, false, 0);
            if (c.to_bool) return conv_of(Rank::Unknown);
            return c;
        }
        if (arg.list_count == 1 && !is_ref && target_kind == TypeKind::Enum && arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).kind == TypeKind::Record) {
            return convert(s, list_element(s, arg), target, true, false, 0);
        }
        if (arg.list_count == 1 && is_ref && target_kind == TypeKind::Pointer && arg.type != 0 && !is_unresolved(s, arg.type) &&
            canonical_type(s, arg.type).kind == TypeKind::Pointer) {
            // (One that differs in the qualifiers below alone is what the reference is bound to, as if it stood without the braces.)
            if (similar_types(s, arg.type, target)) return convert(s, list_element(s, arg), to, false, false, 0);
            // One pointer of another type, for a reference to a pointer it converts to: a
            // temporary pointer made from it, [dcl.init.list]/3.10, "{ Derived }" given to
            // "const FBase* const&".
            Expr element = listed_alike(s, arg);
            Conv c = convert(s, element, target & ~kQualMask, false, false, 0);
            if (c.to_bool) return conv_of(Rank::None);
            if (c.rank == Rank::Unknown || c.rank == Rank::None) return c;
            c.is_ref = true;
            c.ref_made = true;
            c.rref = tc.kind == TypeKind::RValueRef;
            c.ref_quals = static_cast<u8>(target_quals);
            c.perfect = false;
            return c;
        }
        if (arg.list_count == 1 && arg.list_nested == 0 && is_ref && arg.type != 0 && !is_unresolved(s, arg.type) &&
            canonical_type(s, arg.type).kind == TypeKind::Array &&
            (target_kind == TypeKind::Builtin || target_kind == TypeKind::Pointer || target_kind == TypeKind::MemberPointer ||
             target_kind == TypeKind::Enum)) {
            // (An array, "{"abc"}", for a reference to a pointer or a number: to what it converts to.)
            Conv c = convert_argument(s, arg, target & ~kQualMask);
            if (c.rank == Rank::Unknown || c.rank == Rank::None) return c;
            c.is_ref = true;
            c.ref_made = true;
            c.rref = tc.kind == TypeKind::RValueRef;
            c.ref_quals = static_cast<u8>(target_quals);
            c.perfect = false;
            return c;
        }
        if (arg.list_count == 1 && !is_ref && arg.type != 0 && !is_unresolved(s, arg.type) && target_kind == TypeKind::Enum) {
            // (An enum from one initializer: only from that enum, "ReadOnly({T::StaticStruct()})"
            // beside "ReadOnly(EOptional)". An object of a class might convert itself to it.)
            QualType from = canonical(s, arg.type) & ~kQualMask;
            if (from == (target & ~kQualMask)) return conv_of(Rank::Exact);
            if (type_of(s, from).kind != TypeKind::Record) return conv_of(Rank::None);
            // (Nor from an object of a class with no conversion function to a number or an enum:
            // "TArray({MakeTuple(a, b)})" beside TArray(EConstEval).)
            u32 fn = 0;
            u32 fn_inst = 0;
            int converts = scalar_conversion(s, from, false, kConvertAny, &fn, &fn_inst);
            if (converts == 0) return conv_of(Rank::None);
            // (Nor where its one conversion is to something that is not an enumeration: a
            // number or a pointer does not become one implicitly, "TArray<UEdGraph*>({BoundGraph})"
            // of a TObjectPtr beside TArray(EConstEval).)
            if (converts == 1 && fn != 0) {
                QualType made = conversion_target(s, fn, fn_inst);
                if (made != 0 && !is_unresolved(s, made)) {
                    const Type mc = type_of(s, made);
                    const Type plain = mc.kind == TypeKind::LValueRef || mc.kind == TypeKind::RValueRef ? type_of(s, canonical(s, mc.a)) : mc;
                    if (plain.kind != TypeKind::Enum) return conv_of(Rank::None);
                }
            }
        }
        if (target_kind == TypeKind::Array && arg.list_uniform && arg.list_count != 0 && arg.type != 0 && !is_unresolved(s, arg.type)) {
            // An array of a known bound from initializers all of its element type: an identity
            // conversion, [over.ics.list]/6; from more of them than it holds, none.
            const Type at = type_of(s, target);
            if (at.b != 0 && arg.list_count > at.b) return conv_of(Rank::None);
            if (at.b != 0 && (canonical(s, arg.type) & ~kQualMask) == (canonical(s, at.a) & ~kQualMask)) {
                // (Objects of a class for the elements past the list's are made of "{}": a user-defined conversion, where that makes one.)
                const TypeKind of = canonical_type(s, at.a).kind;
                const bool made = arg.list_count < at.b && (of == TypeKind::Record || of == TypeKind::Closure);
                const Conv rest = made ? convert_argument(s, empty_list(s), canonical(s, at.a) & ~kQualMask) : Conv{};
                if (made && rest.rank == Rank::None) return rest;
                Conv c = conv_of(made ? Rank::User : Rank::Exact);
                c.list_class = rest.list_class;
                c.is_ref = is_ref;
                c.rref = tc.kind == TypeKind::RValueRef;
                c.list_array_count = static_cast<u8>(min_of<u64>(at.b, 255));
                c.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                c.list_element = canonical(s, at.a) & ~kQualMask;
                return c;
            }
            const Type from_elem = canonical_type(s, arg.type);
            const Type to_elem = canonical_type(s, at.a);
            if (at.b != 0 && from_elem.kind == TypeKind::Function && to_elem.kind == TypeKind::Pointer &&
                (canonical(s, to_elem.a) & ~kQualMask) == (canonical(s, arg.type) & ~kQualMask)) {
                // (Functions, to an array of pointers to such functions: each decays, an identity
                // conversion as a function's name is, "{a, b, c}" for "void (*const (&)[N])()".)
                Conv c = conv_of(Rank::Exact);
                c.is_ref = is_ref;
                c.rref = tc.kind == TypeKind::RValueRef;
                return c;
            }
            if (at.b != 0 && from_elem.kind == TypeKind::Builtin && to_elem.kind == TypeKind::Builtin && from_elem.builtin != Builtin::Void && to_elem.builtin != Builtin::Void) {
                // (Numbers all of another type: the conversion of each, [over.ics.list]/6, "{v, v,
                // v, v}" of uint32 given to "const float (&)[4]" beside "const uint32 (&)[4]".)
                Expr element = listed_alike(s, arg);
                element.is_string = arg.list_strings != 0;
                element.is_null = arg.list_count == 1 && arg.list_zero;
                element.bit_width = arg.list_bits;
                Conv c = convert(s, element, canonical(s, at.a) & ~kQualMask, false, false, 0);
                if (c.rank != Rank::Unknown && c.rank != Rank::None) {
                    c.is_ref = is_ref;
                    c.rref = tc.kind == TypeKind::RValueRef;
                    c.list_array_count = static_cast<u8>(min_of<u64>(at.b, 255));
                    c.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                    c.list_element = canonical(s, at.a) & ~kQualMask;
                }
                return c;
            }
        }
        if (target_kind == TypeKind::Array && arg.list_widest != 0) {
            // "{{1, 2}, {3}}" to rows of numbers or enumerators: an inner list with more initializers than the row
            // has elements converts to no row, "int[2][1]".
            const Type at = type_of(s, target);
            const Type row = canonical_type(s, at.a);
            // (Nor does one of two make a number or a pointer, "{{'a', 'b'}, {'c'}}" to "const char* const (&)[2]".)
            if (arg.list_widest >= 2 && at.b != 0 && (row.kind == TypeKind::Builtin || row.kind == TypeKind::Enum || row.kind == TypeKind::Pointer)) return conv_of(Rank::None);
            const bool rows = row.kind == TypeKind::Array && row.b != 0 && !(row.flags & kTypeIncomplete) &&
                              (canonical_type(s, row.a).kind == TypeKind::Builtin || canonical_type(s, row.a).kind == TypeKind::Enum);
            if (rows && arg.list_widest > row.b) return conv_of(Rank::None);
            // (Rows of numbers, each no longer than the row: the worst conversion of one to the row's type, [over.ics.list]/6. Rows
            // of one, "{{1}, {3}}", to numbers: of what is in them.)
            const bool singles = is_number(row) && arg.list_widest == 1 && arg.list_lists == 2;
            const QualType held[2] = {arg.list_rows != 0 ? arg.list_rows : arg.list_mixed[0], arg.list_mixed[1]};
            if ((rows || singles) && held[0] != 0 && at.b != 0 && arg.list_count <= at.b) {
                Rank worst = Rank::Exact;
                for (u32 i = 0; i < 2 && held[i] != 0 && worst != Rank::Unknown; ++i) {
                    const TypeKind kind = canonical_type(s, held[i]).kind;
                    if (kind != TypeKind::Builtin && kind != TypeKind::Enum) {
                        worst = Rank::Unknown;
                        break;
                    }
                    Conv c = convert(s, expr_of_declared(s, held[i], false), canonical(s, rows ? row.a : at.a) & ~kQualMask, false, false, 0);
                    if (c.rank == Rank::None) return c;
                    if (c.rank == Rank::Unknown || c.rank > worst) worst = c.rank;
                }
                if (worst != Rank::Unknown) {
                    Conv made = conv_of(worst);
                    made.is_ref = is_ref;
                    made.rref = tc.kind == TypeKind::RValueRef;
                    made.list_array_count = static_cast<u8>(min_of<u64>(at.b, 255));
                    made.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                    made.list_element = canonical(s, at.a) & ~kQualMask;
                    return made;
                }
            }
        }
        if (target_kind == TypeKind::Array && arg.list_count == 1 && arg.list_nested == 0 && arg.designated == 0 && list_string(arg, 0) && may_be_string(s, arg.type) &&
            type_of(s, target).b != 0 && !(type_of(s, target).flags & kTypeIncomplete) && is_character(canonical_type(s, type_of(s, target).a))) {
            // (A string literal for an array of characters it fits in, "{"ab"}" for "const char (&)[6]".)
            const Type at = type_of(s, target);
            const Type text = canonical_type(s, arg.type);
            const Builtin letter = canonical_type(s, text.a).builtin;
            const Builtin element = canonical_type(s, at.a).builtin;
            const bool fits = text.b <= at.b && (letter == element || (letter == Builtin::Char && (element == Builtin::SChar || element == Builtin::UChar)));
            Conv made = conv_of(fits ? Rank::Exact : Rank::None);
            if (!fits) return made;
            made.is_ref = is_ref;
            made.rref = tc.kind == TypeKind::RValueRef;
            made.list_array_count = static_cast<u8>(min_of<u64>(at.b, 255));
            made.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
            made.list_element = canonical(s, at.a) & ~kQualMask;
            return made;
        }
        if (target_kind == TypeKind::Array && arg.list_count != 0 && arg.list_count <= kMaxListElems && arg.designated == 0) {
            // An array of a known bound from initializers whose types are known, each converting to
            // its element, whatever its type: "make_shared<string[10][2]>({"Meow!", "Purr"})", the
            // worst of the conversions, [over.ics.list]/6; from none that converts, none.
            const Type at = type_of(s, target);
            if (at.b != 0 && arg.list_count > at.b) return conv_of(Rank::None);
            QualType element = canonical(s, at.a) & ~kQualMask;
            bool known = at.b != 0 && !(at.flags & kTypeIncomplete) && !is_unresolved(s, element);
            Conv worst = conv_of(Rank::Exact);
            const bool rows = type_of(s, element).kind == TypeKind::Array;
            for (u32 i = 0; known && i < arg.list_count; ++i) {
                QualType held = arg.list_count == 1 || arg.list_elems == 0 ? arg.type : s->type_lists.data[arg.list_elems - 1 + i];
                const bool deep = arg.list_elems == 0 && arg.list_deep_elems != 0;
                if (deep || (held == 0 && arg.list_elems != 0)) {  // ("{}", or lists and others)
                    const Conv made = convert_item(s, arg, i, element);
                    if (made.rank == Rank::None) return conv_of(Rank::None);
                    known = made.rank != Rank::Unknown;
                    if (known && (i == 0 || compare_conv(made, worst) > 0)) worst = made;
                    continue;
                }
                if (held == 0 || is_unresolved(s, held) || canonical_type(s, held).builtin == Builtin::Void || (arg.list_count > 1 && arg.list_elems == 0 && !arg.list_uniform)) {
                    known = false;
                    break;
                }
                // (No array is made of what is no list, but one of characters of a string literal.)
                if (rows && !(list_string(arg, i) && may_be_string(s, held))) return conv_of(Rank::None);
                Expr one = expr_of_declared(s, held, false);
                one.category = kLvalue;
                one.is_null = arg.list_count == 1 ? arg.list_zero : arg.list_elems != 0 && ((arg.list_nulls >> i) & 1u) != 0;
                one.bit_width = arg.list_bits;
                one.is_string = list_string(arg, i);
                Conv c = convert(s, one, element, true, false, 0);
                if (c.rank == Rank::None) return conv_of(Rank::None);
                if (c.rank == Rank::Unknown) {
                    known = false;
                    break;
                }
                if (i == 0 || compare_conv(c, worst) > 0) worst = c;
            }
            if (known) {
                if (arg.list_count < at.b && type_of(s, element).kind == TypeKind::Record) worst = conv_of(Rank::User);
                Conv made = worst;
                made.perfect = false;
                made.to_initializer_list = false;
                made.list_not_judged = worst.rank == Rank::User && worst.user_fn == 0 && worst.list_class == 0;  // (through which constructor is not told: it may tell the array from an object of the class)
                made.is_ref = is_ref;
                made.rref = tc.kind == TypeKind::RValueRef;
                made.list_array_count = static_cast<u8>(min_of<u64>(at.b, 255));
                made.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                made.list_element = canonical(s, at.a) & ~kQualMask;
                return made;
            }
        }
        if (target_kind == TypeKind::Array && arg.list_lists != 0 && arg.designated == 0 && type_of(s, target).b != 0 && !(type_of(s, target).flags & kTypeIncomplete)) {
            // (Lists that are all told, or all "{}", "{{1}}" to "int[1]": the worst of what they convert by, [over.ics.list]/6.)
            const Type at = type_of(s, target);
            const bool all_empty = arg.list_elems != 0 || (arg.list_count == 1 && arg.list_nested == 1);
            const u32 rows = all_empty ? 1 : arg.list_row_count;
            const TypeKind element_kind = canonical_type(s, at.a).kind;
            const bool scalar = element_kind == TypeKind::Builtin || element_kind == TypeKind::Pointer || element_kind == TypeKind::Enum;
            const bool judged = scalar || element_kind == TypeKind::Array;
            if (arg.list_count > at.b) return conv_of(Rank::None);
            Rank worst = judged && (all_empty || rows == arg.list_count) ? Rank::Exact : Rank::Unknown;
            for (u32 i = 0; i < rows && worst != Rank::Unknown; ++i) {
                const Conv c = convert_argument(s, all_empty ? empty_list(s) : list_row(s, arg, i), canonical(s, at.a) & ~kQualMask);
                if (c.rank == Rank::None) return c;
                worst = c.rank == Rank::Unknown || c.rank > worst ? c.rank : worst;
            }
            if (worst != Rank::Unknown) {
                Conv made = conv_of(worst);
                made.is_ref = is_ref;
                made.rref = tc.kind == TypeKind::RValueRef;
                made.list_array_count = static_cast<u8>(min_of<u64>(at.b, 255));
                made.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                made.list_element = canonical(s, at.a) & ~kQualMask;
                return made;
            }
        }
        if (target_kind == TypeKind::Array && !arg.list_uniform && arg.list_count != 0) {
            // (An array of a known bound of objects of a class, from initializers that are lists
            // themselves, "{{1, 3}, {3, 5}}" given to "tuple<int, int> (&&)[2]": each element
            // made by list-initialization, a user-defined conversion, [over.ics.list]/6 and /8.
            // From more of them than it holds, none.)
            const Type at = type_of(s, target);
            const Type et = at.b != 0 ? canonical_type(s, at.a) : Type{};
            if (at.b != 0 && arg.list_count > at.b) return conv_of(Rank::None);
            for (u32 i = 0; et.kind == TypeKind::Record && i < arg.list_row_count; ++i) {
                if (convert_argument(s, list_row(s, arg, i), at.a).rank == Rank::None) return conv_of(Rank::None);
            }
            if (et.kind == TypeKind::Record) {
                Conv c = conv_of(Rank::User);
                c.is_ref = is_ref;
                c.rref = tc.kind == TypeKind::RValueRef;
                return c;
            }
        }
        if (arg.list_count == 1 && arg.list_nested == 0 && arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).builtin != Builtin::Void &&
            (target_kind == TypeKind::Builtin || target_kind == TypeKind::Pointer || target_kind == TypeKind::MemberPointer || target_kind == TypeKind::Enum)) {
            // One initializer of another type, "{1.5}" for a "const char* const&" or "{b}" for a "float&&": what it converts to by
            // itself, bound to the reference. (Not told here for an object that has conversion functions.)
            const QualType from = canonical(s, arg.type) & ~kQualMask;
            const Type ft = type_of(s, from);
            u32 fn = 0;
            u32 fn_inst = 0;
            if (ft.kind == TypeKind::Record && scalar_conversion(s, from, false, kConvertAny, &fn, &fn_inst) == 0) return conv_of(Rank::None);
            if (ft.kind == TypeKind::Builtin || ft.kind == TypeKind::Enum || ft.kind == TypeKind::Pointer || ft.kind == TypeKind::MemberPointer || ft.kind == TypeKind::Array || ft.kind == TypeKind::Function) {
                Expr element = list_element(s, arg);
                element.is_null = arg.list_zero;
                Conv c = convert(s, element, target & ~kQualMask, false, false, 0);
                // (Not told here that it is a string literal, which converts to "char*" too.)
                if (c.rank == Rank::None && ft.kind == TypeKind::Array && target_kind == TypeKind::Pointer) return conv_of(Rank::Unknown);
                c.is_ref = is_ref;
                c.rref = tc.kind == TypeKind::RValueRef;
                return c;
            }
        }
        if (type_of(s, target).kind != TypeKind::Record) return conv_of(arg.list_count > 1 && type_of(s, target).kind != TypeKind::Array ? Rank::None : Rank::Unknown);
        // A std::initializer_list is made from the list with no constructor: better than a
        // class made from it by one. (Its elements are checked once the function is chosen.)
        const Type rc = type_of(s, target);
        u32 tmpl = rc.d != 0 ? s->insts.data[rc.d].tmpl : 0;
        Str name = tmpl != 0 && s->p->decls.data[tmpl].name != 0 && s->p->decls.data[tmpl].name < kNameSpecial ? ident_text(s, s->p->decls.data[tmpl].name) : Str{};
        bool to_list = name.len == 16 && std::memcmp(name.data, "initializer_list", 16) == 0;
        if (to_list) {
            // The conversion is the worst one of an element to the list's element type, or none of
            // an empty list, [over.ics.list]/5: "{1, 2}" is a list of int before one of long.
            // (And it is none where an element does not convert: "insert({Key, {}})" is not
            // "insert(std::initializer_list<Pair>)", nor is "insert({OldIndex, NewIndex})" of two numbers.)
            Conv worst = conv_of(Rank::Exact);
            const TArg element_arg = s->insts.data[rc.d].arg_count == 1 ? s->targs.data[s->insts.data[rc.d].first_arg] : TArg{};
            bool known = element_arg.kind == ArgKind::Type && element_arg.type != 0 && !is_unresolved(s, element_arg.type) && arg.designated == 0;
            if (known && arg.list_lists != 0) {
                // (Lists of lists: a number or a pointer is made of none that has several
                // initializers, and an inner std::initializer_list of what they all are.)
                const Type inner = canonical_type(s, element_arg.type);
                if (arg.list_widest >= 2 && inner.kind != TypeKind::Record && inner.kind != TypeKind::Array) return conv_of(Rank::None);
                // (More braces around each initializer than there are lists to make: "{{{1, 2}, {3}}, {{4}}}" is
                // no "initializer_list<initializer_list<int>>". One pair may be around a number that is alone.)
                if (arg.list_depth != 0) {
                    QualType held_in = element_arg.type;
                    u32 lists = 1;
                    for (QualType next = 0; lists < 8 && (next = std_list_element(s, held_in)) != 0; ++lists) held_in = next;
                    const TypeKind innermost = canonical_type(s, held_in).kind;
                    const bool scalar = innermost == TypeKind::Builtin || innermost == TypeKind::Enum || innermost == TypeKind::Pointer;
                    if (scalar && (arg.list_depth > lists + 1u || (arg.list_depth == lists + 1u && arg.list_deep_widest > 1))) return conv_of(Rank::None);
                }
                QualType held = arg.list_rows != 0 ? std_list_element(s, element_arg.type) : 0;
                if (held != 0) {
                    Expr one = expr_of_declared(s, arg.list_rows, false);
                    one.is_string = arg.list_strings != 0 && may_be_string(s, arg.list_rows);
                    worst = convert(s, one, held, true, false, 0);
                    if (worst.rank == Rank::None) return worst;
                    worst.list_not_judged = worst.rank == Rank::Unknown;
                } else {
                    // (Inner lists of known types, "{{a, b}}": none, where no element is made of one, so that
                    // "f(initializer_list<T>)" leaves the call to "f(initializer_list<pair<T, T>>)".)
                    // (All of them told, or all "{}": the worst of what they convert by.)
                    const bool all_empty = arg.list_elems != 0 || (arg.list_count == 1 && arg.list_nested == 1);
                    const u32 rows = all_empty ? 1 : arg.list_row_count;
                    worst.list_not_judged = !all_empty && arg.list_row_count != arg.list_count;
                    for (u32 i = 0; i < rows; ++i) {
                        Conv c = convert_argument(s, all_empty ? empty_list(s) : list_row(s, arg, i), element_arg.type);
                        if (c.rank == Rank::None) return conv_of(Rank::None);
                        if (c.rank == Rank::Unknown || c.list_not_judged) {
                            worst.list_not_judged = true;
                        } else if (compare_conv(c, worst) > 0) {
                            c.list_not_judged = worst.list_not_judged;
                            worst = c;
                        }
                    }
                }
                known = !worst.list_not_judged;
            }
            // (Up to kMaxListElems elements are recorded, or all are alike.)
            bool each = arg.list_elems != 0 && arg.list_count > 1;
            // (Some of them lists and some not, "{{a, b}, 3}": those that are not may rule it out.)
            const bool mixed = known && arg.list_deep_elems != 0;
            for (u32 i = 0; mixed && i < arg.list_count; ++i) {
                const Conv c = convert_item(s, arg, i, element_arg.type);
                if (c.rank == Rank::None) return conv_of(Rank::None);
                if (c.rank == Rank::Unknown || c.list_not_judged) {
                    worst.list_not_judged = true;
                } else if (compare_conv(c, worst) > 0) {
                    const bool guessed = worst.list_not_judged;
                    worst = c;
                    worst.list_not_judged = guessed;
                }
            }
            for (u32 i = 0; known && !mixed && arg.list_lists == 0 && i < (each ? arg.list_count : min_of<u32>(arg.list_count, 1)); ++i) {
                QualType held = each ? s->type_lists.data[arg.list_elems - 1 + i] : arg.type;
                const bool is_empty = each && held == 0;  // ("{}")
                if (!is_empty && (held == 0 || is_unresolved(s, held) || canonical_type(s, held).builtin == Builtin::Void)) {
                    worst.list_not_judged = true;
                    continue;
                }
                Expr one = is_empty ? empty_list(s) : each ? expr_of_declared(s, held, false) : listed_alike(s, arg);
                if (!each) one.category = arg.list_category;
                one.is_null = each ? ((arg.list_nulls >> i) & 1u) != 0 : arg.list_zero;
                one.bit_width = arg.list_bits;
                one.is_string = !is_empty && list_string(arg, i);
                Conv c = is_empty ? convert_argument(s, one, element_arg.type) : convert(s, one, element_arg.type, true, false, 0);
                if (c.rank == Rank::None) return c;
                if (c.rank == Rank::Unknown || c.list_not_judged) {
                    worst.list_not_judged = true;
                } else if (compare_conv(c, worst) > 0) {
                    c.list_not_judged = worst.list_not_judged;
                    worst = c;
                }
            }
            if (!known || (!each && !mixed && arg.list_lists == 0 && arg.list_count > 1 && !arg.list_uniform)) worst.list_not_judged = true;
            if (worst.list_not_judged) {
                worst = conv_of(Rank::Conversion);
                worst.list_not_judged = true;
            }
            worst.perfect = false;
            worst.to_initializer_list = true;
            worst.is_ref = is_ref;
            worst.rref = tc.kind == TypeKind::RValueRef;
            return worst;
        }
        if (arg.list_count == 1 && arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).kind == TypeKind::Record) {
            // One initializer of the class itself: the conversion is that initializer's own,
            // [over.ics.list] ("FAssetCategoryPath({Basic})" by the copy constructor, not the
            // move constructor, Basic being an lvalue). Of a class derived from it too.
            const Type et = canonical_type(s, arg.type);
            bool derived = false;
            Why why = Why::None;
            if ((et.a == rc.a && et.d == rc.d) || (is_base_of(s, Entity{rc.a, rc.d}, Entity{et.a, et.d}, &derived, &why, 0) && derived)) {
                Expr element = list_element(s, arg);
                Conv c = convert(s, element, to, false, false, 0);
                if (c.rank != Rank::None && list_not_constructed(s, arg, target, is_ref)) c.deleted_copy = true;
                return c;
            }
        }
        // (A class only declared is made of no list: QVariant's "QVariant(QUuid)" where no header defines QUuid.)
        if (never_defined_class(s, target)) return conv_of(Rank::None);
        if (arg.designated == 0 && arg.list_items == 0 && class_is_aggregate(s, target & ~kQualMask) &&
            !class_not_aggregate(s, target & ~kQualMask)) {
            Conv c = convert_to_aggregate(s, arg, target);
            if (c.rank == Rank::None) return c;
            if (c.rank == Rank::User) {
                c.is_ref = is_ref;
                c.rref = tc.kind == TypeKind::RValueRef;
                c.list_class = kListAggregate;
                c.list_told = true;
                c.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
                return c;
            }
        }
        if (arg.list_count == 1 && arg.list_lists == 0 && arg.list_nested == 0 && arg.designated == 0 && arg.type != 0 && !is_unresolved(s, arg.type) &&
            canonical_type(s, arg.type).builtin != Builtin::Void && plain_aggregate(s, target & ~kQualMask) && !starts_aggregate(s, list_element(s, arg), target & ~kQualMask)) {
            return conv_of(Rank::None);
        }
        if (arg.designated == 0 && plain_aggregate(s, target & ~kQualMask) && rest_not_made(s, target, arg.list_count) &&
            (arg.list_count != 1 || arg.list_lists != 0 || (arg.type != 0 && !is_unresolved(s, arg.type)))) {
            return conv_of(Rank::None);
        }
        if (arg.list_count > 1 && !list_may_make(s, target, arg.list_count, arg.list_lists >= 3 && arg.list_lists < 255 ? arg.list_lists - 1u : 0u, arg.list_lists != 0)) return conv_of(Rank::None);
        if (arg.list_count != 0 && arg.list_count <= kMaxListRows && arg.list_row_count == arg.list_count) {
            // (Lists of known types, "{{1, Set}, {2, Set}}", of a class none of whose constructors can take
            // them: one from a std::initializer_list of pairs of something else.)
            Expr rows[kMaxListRows] = {};
            for (u32 i = 0; i < arg.list_count; ++i) rows[i] = list_row(s, arg, i);
            if (constructors_in(s, target & ~kQualMask, rows, arg.list_count, true, true, true, false).kind == Overload::None) return conv_of(Rank::None);
        }
        bool elided = false;  // one initializer or more may make an aggregate's member without braces of its own: not looked into further
        const u32 told_elems = arg.list_elems != 0 ? arg.list_elems : arg.list_deep_elems;
        if (arg.list_count > 1 && told_elems != 0) {
            // (Initializers whose types are known, of a class none of whose constructors can take
            // them: "Add({Key, Value})" is not "Add(const FString&)", whose class has no
            // constructor from an FString and a pointer.)
            Expr elems[kMaxListElems] = {};
            for (u32 i = 0; i < arg.list_count; ++i) {
                QualType held = s->type_lists.data[told_elems - 1 + i];
                if (held != 0) {
                    elems[i] = expr_of_declared(s, held, false);
                    elems[i].is_null = ((arg.list_nulls >> i) & 1u) != 0;
                    elems[i].is_string = list_string(arg, i);
                } else {
                    elems[i] = expr_of_declared(s, type_builtin(s, Builtin::Void), false);
                    elems[i].is_list = true;
                    if (arg.list_elems == 0) {
                        const u32 length = s->type_lists.data[told_elems - 1 + arg.list_count + i];
                        elems[i].list_count = static_cast<u8>(length < 255 ? length : 255);
                    }
                }
            }
            OverloadResult made = constructors_in(s, target & ~kQualMask, elems, arg.list_count, true, true, true, false);
            if (made.kind == Overload::None) return conv_of(Rank::None);
            if (arg.designated == 0 && plain_aggregate(s, target & ~kQualMask)) {
                // (An aggregate, member by member: not where an initializer does not convert to
                // its member, "SendMessage({FGenericMessage::EType::X, Guid})" beside
                // SendMessage(FChunkSourceEvent), whose first member is another enum; nor from
                // more initializers than it has members. Up to a member that is an array or an
                // aggregate, which may take several without braces of their own.)
                Why why = Why::None;
                const RecordLayout* layout = layout_of(s, rc.a, rc.d, &why);
                for (u32 i = 0; layout != nullptr && !(layout->flags & kLayoutUnion) && i < arg.list_count; ++i) {
                    if (i >= layout->field_count) return conv_of(Rank::None);
                    QualType member = decl_type(s, s->field_decls.data[layout->first_field + i], layout->inst);
                    if (member == 0 || is_unresolved(s, member)) break;
                    const Type mc = canonical_type(s, member);
                    if (mc.kind == TypeKind::Array || (mc.kind == TypeKind::Record && plain_aggregate(s, member))) {
                        if (!elems[i].is_list && !may_make_part(s, elems[i], member)) return conv_of(Rank::None);
                        elided = true;
                        break;
                    }
                    if (elems[i].is_list) continue;
                    if (convert(s, elems[i], member, true, false, 0).rank == Rank::None) return conv_of(Rank::None);
                }
            }
        }
        if (arg.list_count == 1 && arg.list_nested >= 3 && arg.list_nested < 255 && arg.designated == 0 && plain_aggregate(s, target & ~kQualMask)) {
            // (Several in one list, "{{1, 2}}", for an aggregate whose first member is a number or a pointer.)
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, rc.a, rc.d, &why);
            const QualType member = layout != nullptr && layout->field_count != 0 ? decl_type(s, s->field_decls.data[layout->first_field], layout->inst) : 0;
            const TypeKind kind = member != 0 && !is_unresolved(s, member) ? canonical_type(s, member).kind : TypeKind::None;
            if (kind == TypeKind::Builtin || kind == TypeKind::Pointer || kind == TypeKind::Enum) return conv_of(Rank::None);
        }
        if (arg.list_count == 1 && arg.list_nested >= 3 && arg.list_nested < 255 && !list_in_list_may_make(s, target, arg.list_nested - 1u, arg.list_inner_first)) return conv_of(Rank::None);
        if (arg.list_count > 1 && arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).builtin != Builtin::Void) {
            // (Several initializers of one class, for a class that is made of them only by a
            // std::initializer_list<E> constructor: not, where they do not convert to E,
            // "TMap" given a list of FStringFormatArg.)
            u32 def = 0;
            u32 env = 0;
            Why why = Why::None;
            if (class_pattern(s, rc.a, rc.d, &def, &env, &why)) {
                u32 scope = s->p->decls.data[def].own_scope;
                const u32* found = scope != 0 ? s->p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
                bool other = false;
                bool list_fits = false;
                bool list_seen = false;
                for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 64; x = s->p->decls.data[x].prev_named, ++steps) {
                    const Decl& d = s->p->decls.data[x];
                    if (d.scope != scope) continue;
                    if (d.kind != DeclKind::Function) {
                        // (A constructor template: one that may take that many, not judged here.)
                        other = other || template_may_take(s, d, arg.list_count);
                        continue;
                    }
                    QualType ct = decl_type(s, x, env);
                    const Type cf = ct != 0 && !is_unresolved(s, ct) ? canonical_type(s, ct) : Type{};
                    if (cf.kind == TypeKind::Function && (cf.flags & kTypeVariadic)) other = true;  // ("X(...)" takes them, too)
                    if (cf.kind != TypeKind::Function || cf.c == 0) continue;
                    QualType first = canonical(s, s->type_lists.data[cf.b]);
                    const Type ff = type_of(s, first);
                    QualType held = ff.kind == TypeKind::LValueRef || ff.kind == TypeKind::RValueRef ? canonical(s, ff.a) : first;
                    const Type ht = type_of(s, held);
                    u32 htmpl = ht.kind == TypeKind::Record && ht.d != 0 ? s->insts.data[ht.d].tmpl : 0;
                    Str hname = htmpl != 0 && s->p->decls.data[htmpl].name != 0 && s->p->decls.data[htmpl].name < kNameSpecial ? ident_text(s, s->p->decls.data[htmpl].name) : Str{};
                    if (cf.c == 1 && hname.len == 16 && std::memcmp(hname.data, "initializer_list", 16) == 0) {
                        const Inst& li = s->insts.data[ht.d];
                        if (li.arg_count != 1 || s->targs.data[li.first_arg].kind != ArgKind::Type) {
                            other = true;
                            continue;
                        }
                        list_seen = true;
                        Expr element = expr_of_declared(s, arg.type, false);
                        element.is_string = arg.list_strings != 0;
                        int fits = expr_converts(s, element, s->targs.data[li.first_arg].type);
                        if (fits != 0) list_fits = true;
                        if (fits < 0) other = true;
                        continue;
                    }
                    // (Another constructor that may take that many: not judged.)
                    if (cf.c >= arg.list_count) other = true;
                }
                if (list_seen && !list_fits && !other && !inherits_constructors(s, def)) return conv_of(Rank::None);  // (nor by one of a base's)
            }
        }
        if (arg.list_count > 1 && arg.list_uniform && plain_aggregate(s, target)) {
            // (Several initializers of one type, for an aggregate: not, where one of its members
            // that holds one value is not made of that type, "FDynamicColumnDescription" given
            // two UScriptStruct pointers. A member that is an aggregate or an array itself may
            // take several of them: not followed past one.)
            const Type c = type_of(s, target);
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
            if (layout != nullptr && !(layout->flags & kLayoutUnion)) {
                bool decided = true;
                for (u32 i = 0; i < arg.list_count && decided; ++i) {
                    if (i >= layout->field_count) return conv_of(Rank::None);
                    QualType ft = decl_type(s, s->field_decls.data[layout->first_field + i], layout->inst);
                    if (ft == 0 || is_unresolved(s, ft)) break;
                    const Type fc = canonical_type(s, ft);
                    if (fc.kind == TypeKind::Array || (fc.kind == TypeKind::Record && plain_aggregate(s, ft))) break;
                    Expr element = expr_of_declared(s, arg.type, false);
                    element.category = kLvalue;
                    // (The literal 0 makes a null pointer.)
                    element.is_null = arg.list_elems != 0 && ((arg.list_nulls >> i) & 1u) != 0;
                    element.is_string = list_string(arg, i);
                    if (expr_converts(s, element, ft) != 0) continue;
                    element.category = kPrvalue;
                    if (expr_converts(s, element, ft) == 0) return conv_of(Rank::None);
                }
            }
        }
        if (arg.list_count > 1 && arg.list_count <= kMaxListElems && arg.list_uniform && !plain_aggregate(s, target)) {
            // (Several initializers of one type: not, where no constructor of the class takes
            // them in braces, an FName or a UEnum given two UScriptStruct pointers.)
            // (Each of them may be another one's reference, "{1, i}" for "A(int&&, int&)": all of one kind only where that is not told.)
            Expr elements[kMaxListElems] = {};
            bool told = arg.list_elems != 0;
            for (u32 i = 0; i < arg.list_count && told; ++i) told = list_item(s, arg, i, &elements[i]);
            for (u32 i = 0; i < arg.list_count && !told; ++i) {
                elements[i] = expr_of_declared(s, arg.type, false);
                elements[i].category = kLvalue;
                elements[i].is_string = list_string(arg, i);
                // (The literal 0 makes a null pointer, "{0, 0}" for a pair<const void*, nullptr_t>.)
                elements[i].is_null = arg.list_elems != 0 && ((arg.list_nulls >> i) & 1u) != 0;
            }
            if (constructors_for(s, target, elements, arg.list_count, false, true, true).kind == Overload::None) {
                if (told) return conv_of(Rank::None);
                for (u32 i = 0; i < arg.list_count; ++i) elements[i].category = kPrvalue;
                if (constructors_for(s, target, elements, arg.list_count, false, true, true).kind == Overload::None) return conv_of(Rank::None);
            }
        }
        bool several = false;
        const OverloadResult of_none = arg.list_count == 0 ? constructors_for(s, target, nullptr, 0, true, true, true) : OverloadResult{};
        // (Nor by an explicit constructor that takes an empty std::initializer_list, the class having no default constructor.)
        if (arg.list_count == 0 && of_none.kind == Overload::Chosen && of_none.list_element != 0 && explicit_in(s, of_none.decl, of_none.inst) == 1)
            return conv_of(Rank::None);
        if (arg.list_count == 0 && of_none.kind == Overload::None) {
            // (No initializer: not for a class that nothing makes from "{}", one with no default
            // constructor, "FChaosDDFrameWriter({})" by its copy constructor. An argument is
            // copy-list-initialized: a default constructor that is explicit makes no conversion,
            // "in_place_t" given "{}" beside "_Uty&&" of std::expected.)
            return conv_of(Rank::None);
        }
        if (arg.list_count == 1 && arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).builtin != Builtin::Void) {
            // (One initializer, whose type is known: not, where no constructor of the class takes
            // it in braces, "TMap" of FStringFormatArg given {uint32} beside a TArray of them.
            // An argument is copy-list-initialized: an explicit constructor makes no conversion
            // of it, "FLinkerInstancingContext({Tag})" by its copy constructor beside its
            // explicit one from a TSet<FName>.)
            const Expr element = list_element(s, arg);
            const OverloadResult made = constructors_for(s, target, &element, 1, true, true, true);
            if (made.kind == Overload::None && !starts_base(s, element, target & ~kQualMask)) return conv_of(Rank::None);
            // (By two constructors alike: as good as any other conversion through a function.)
            several = made.kind != Overload::Chosen && made.surely_ambiguous;
        }
        if (arg.list_count == 1 && arg.list_inner != 0) {
            // (One initializer that is a list of one, "{{i}}": not, where no constructor of the
            // class takes that inner list, "Format(Fmt, {{i}})" not of a TMap, whose
            // std::initializer_list of pairs is not made of one number.)
            const Type inner_ref = type_of(s, arg.list_inner);
            bool by_ref = inner_ref.kind == TypeKind::LValueRef || inner_ref.kind == TypeKind::RValueRef;
            Expr inner = {};
            inner.category = kPrvalue;
            inner.is_list = true;
            inner.list_count = 1;
            inner.type = by_ref ? canonical(s, inner_ref.a) & ~kQualMask : arg.list_inner & ~kQualMask;
            inner.list_uniform = canonical_type(s, inner.type).builtin != Builtin::Void;
            inner.list_strings = list_string(arg, 0) && may_be_string(s, arg.list_inner) ? 1 : 0;
            inner.list_category = !by_ref ? kPrvalue : inner_ref.kind == TypeKind::LValueRef ? kLvalue : kXvalue;
            if (constructors_for(s, target, &inner, 1, true, true, true).kind == Overload::None) return conv_of(Rank::None);
        }
        if (arg.list_count != 0 && (arg.list_count == 1 || arg.list_uniform) && arg.type != 0 && !is_unresolved(s, arg.type) && canonical_type(s, arg.type).builtin != Builtin::Void &&
            arg.list_inner == 0 && (canonical(s, arg.type) & ~kQualMask) != (target & ~kQualMask) && only_explicit_list_constructors(s, target, list_element(s, arg), arg.list_count)) {
            return conv_of(Rank::None);
        }
        // (Several initializers, of an aggregate with bases: none, where there are more than it
        // has bases and members, and none of those may take several without braces of its own.)
        if (arg.list_count > 1 && arg.designated == 0 && !takes_constructors_of_base(s, target) && class_is_aggregate(s, target)) {
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, rc.a, rc.d, &why);
            if (layout != nullptr && layout->base_count != 0 && layout->vbase_count == 0 && arg.list_count > layout->base_count + layout->field_count) {
                bool takes_several = false;
                for (u32 i = 0; i < layout->base_count && !takes_several; ++i) {
                    const BasePlace& base = s->bases.data[layout->first_base + i];
                    takes_several = class_is_aggregate(s, type_record(s, base.decl, base.inst));
                }
                for (u32 i = 0; i < layout->field_count && !takes_several; ++i) {
                    const u32 field = s->field_decls.data[layout->first_field + i];
                    const QualType member = s->p->decls.data[field].kind == DeclKind::Field ? decl_type(s, field, layout->inst) : 0;
                    takes_several = member == 0 || is_unresolved(s, member) || canonical_type(s, member).kind == TypeKind::Array || canonical_type(s, member).kind == TypeKind::Record;
                }
                if (!takes_several) return conv_of(Rank::None);
            }
        }
        Conv c = conv_of(Rank::User);
        c.is_ref = is_ref;
        c.rref = tc.kind == TypeKind::RValueRef;
        c.list_class = class_is_aggregate(s, target) && !takes_constructors_of_base(s, target) ? kListAggregate : target & ~kQualMask;
        c.ref_quals = static_cast<u8>(is_ref ? target_quals : 0);
        // (Lists among its initializers: whether they fit was not looked into past their number.)
        c.list_not_judged = arg.list_items != 0 || (arg.list_count > 1 && arg.list_lists != 0) || elided;
        c.user_several = several;
        if (list_not_constructed(s, arg, target, is_ref)) c.deleted_copy = true;
        return c;
    }
    if (arg.type == 0 || to == 0 || arg.is_null || arg.bit_width != 0 || arg.category > kXvalue || arg.address_set != 0 || arg.takes_address)
        return convert(s, arg, to, true, false, 0);
    // (A string literal converts to "char*", or by a constructor that takes one, where another array of its type does not.)
    HashMap<u64, u64>* cache = &s->conversions[arg.is_string ? 3 : arg.category];
    u64 key = (u64{arg.type} << 32) | to;
    if (const u64* known = cache->find(key)) {
        u64 bits = *known;
        s->numbers_to_pointers += (bits >> 62 & 1) != 0 ? 1 : 0;
        Conv c = {};
        c.rank = static_cast<Rank>(bits & 0xFF);
        c.ref_quals = static_cast<u8>((bits >> 8) & 0xFF);
        c.depth = static_cast<u8>((bits >> 16) & 0xFF);
        c.perfect = (bits >> 24 & 1) != 0;
        c.is_ref = (bits >> 25 & 1) != 0;
        c.rref = (bits >> 26 & 1) != 0;
        c.qualifies = (bits >> 27 & 1) != 0;
        c.to_bool = (bits >> 28 & 1) != 0;
        c.to_void = (bits >> 29 & 1) != 0;
        c.user_at_best = (bits >> 30 & 1) != 0;
        c.function = (bits >> 31 & 1) != 0;
        c.pointee_told = (bits >> 32 & 1) != 0;
        c.ref_made = (bits >> 60 & 1) != 0;
        c.drops_const = (bits >> 61 & 1) != 0;
        c.pointee_quals = static_cast<u16>((bits >> 43) & 0xFFFF);
        c.promotes_to_underlying = (bits >> 40 & 1) != 0;
        c.deleted_copy = (bits >> 41 & 1) != 0;
        c.user_several = (bits >> 42 & 1) != 0;
        return c;
    }
    const u32 pointers_before = s->numbers_to_pointers;
    const u32 cut_before = s->copied_cut;
    const u32 values_before = s->value_cuts;
    Conv c = convert(s, arg, to, true, false, 0);
    if (c.user_fn != 0 || c.from_closure || s->copied_cut != cut_before || s->value_cuts != values_before)
        return c;  // (what tells it from another is more than is kept)
    u64 bits = static_cast<u64>(c.rank) | (u64{c.ref_quals} << 8) | (u64{c.depth} << 16) | (u64{c.perfect} << 24) | (u64{c.is_ref} << 25) |
               (u64{c.rref} << 26) | (u64{c.qualifies} << 27) | (u64{c.to_bool} << 28) | (u64{c.to_void} << 29) | (u64{c.user_at_best} << 30) |
               (u64{c.function} << 31) | (u64{c.pointee_told} << 32) | (u64{c.pointee_quals} << 43) | (u64{c.promotes_to_underlying} << 40) | (u64{c.deleted_copy} << 41) | (u64{c.user_several} << 42) | (u64{c.ref_made} << 60) |
               (u64{c.drops_const} << 61) | (u64{s->numbers_to_pointers != pointers_before} << 62);
    s->conversions[arg.is_string ? 3 : arg.category].put(key, bits);
    return c;
}

// ---- candidates -----------------------------------------------------------------------------

enum : u32 { kMaxArgs = kMaxCallArgs, kMaxCandidates = 256 };
enum : u8 { kViable, kMaybe };

struct Candidate {
    u32 decl;
    u32 inst;
    u32 tmpl;          // the function template it is an instance of; else 0
    bool only_initialized;  // it takes a list only as convert_as_initialized says
    bool tmpl_of_instance;  // that template is a member of a class template's instance
    u32 tmpl_owner;    // then: that instance
    bool inherited;    // found through a using-declaration in a class: a base's function
    bool maybe_hidden; // then: not known whether a function of that class hides it
    QualType result;   // what it returns, 0 if that is not known
    u8 state;
    bool is_template;
    u8 written;        // then: how many of its arguments the call writes, "f<int>(x)"
    bool reversed;     // an operator== tried with its operands swapped
    bool rewritten;    // an operator== that "!=" is rewritten to, beside operator!= (operator_fits alone tells)
    bool built_in;     // a built-in operator, `decl` 0: a candidate for operator_fits alone
    bool uncounted;    // a built-in one that counts a pointer on by an operand that stays a floating number: chosen, it is ill-formed
    u8 implicit;       // a constructor the class does not declare: kImplicit, and `decl` is 0
    bool loses_ties;   // a conversion function beside constructors: one of those is chosen where they tie
    bool has_object;   // the first conversion is the object's a member is called on, not an argument's
    bool clause_untold;  // a template, its arguments deduced, whose constraints are not told
    bool static_object;  // and the member is static: that conversion is neither better nor worse than any
    QualType called;     // the function's type, for a lambda's, where `decl` is 0
    u32 conv_count;
    Conv conv[kMaxArgs + 1];  // last, and read only below conv_count: add_candidate leaves it unzeroed
};
UC_ASSERT_PLAIN_DATA(Candidate);

// The candidates that can take the arguments, or may.
struct Set {
    Sema* s;
    Array<Candidate> list;
    u32 declared;      // how many declarations were looked at, whether or not they can take the arguments
    u32 visible;       // and how many of those are not friends found through their class alone: what unqualified lookup stops at
    const TArg* written;  // the template arguments the call writes, "f<int>(x)"
    u32 written_count;
    Str suffix;        // for a literal operator: the suffix it must be declared with
    bool of_literal;   // and it is a literal that calls it, whose type its parameter must have
    bool template_seen;  // a function template (for a literal operator: of the suffix) is among those looked at
    u32 using_depth;   // how many using-declarations deep the declarations being added are
    Entity using_class;  // while using_depth is not 0: the class the outermost one is in, if in a class
    u32 before;        // a token: what is declared from it on is not found by unqualified lookup; 0 for no limit
    u32 until;         // with `before`: up to where the names of namespaces are found, parse_names_until of it
    u32 directives_at; // an operator's token, where `before` is 0: the using-directives of blocks open there count
    bool shifted;      // the explicit object function being added is given its object as its first argument
    u8 phase;          // which declarations are added now: 0 all, 1 those before `before`, 2 those from it on
    bool adl_all;      // the arguments' namespaces are looked in whole, whatever `before` is
    bool alone;        // of the declarations of a member's name only the one given: who asks looks at each
    bool not_overloaded;  // the function is named as a member, with a qualifier or in parentheses: overloads are weighed only if there are several
    bool no_adl;       // a name in parentheses, "(f)(x)": the arguments' namespaces are not looked in
    u32 block_using;   // the using-declaration in the function's body that unqualified lookup stops at, 0 for none
    u32 latest;        // while `before` is 0: OverloadResult::latest
    u32 latest_far;    //   and latest_far of what is added
    bool overflow;     // more candidates than are looked at: nothing is decided
    bool copy_init;    // constructors for "T x = a": one that is explicit is not a candidate
    bool reversed_equal;  // operator== functions are being added with their operands swapped
    bool no_class;     // an operator none of whose operands is of a class (takes_enumeration)
    bool no_user;      // the arguments convert by standard conversions only ([over.best.ics]/4)
    bool contrived;    // there is no "this" at all, "T::f(x)" from outside every member: a member function
                       // that takes an object fits the contrived one ([over.call.func]/3)
    const Entity* friend_classes;  // while the arguments' classes' friends are found: those classes, as `friend_defs` has their definitions
};

}  // namespace

// A literal's suffix with its universal character names as the characters they name, "_\\u0153" as "_œ": the one suffix both
// are [lex.name].
static Str cooked_suffix(Sema* s, Str raw) {
    char* out = static_cast<char*>(arena_push(&s->scratch, 256, 1));
    return ucn_identifier(raw, out, 256);
}

// Whether `decl`, a literal operator or a template of one, is declared with `suffix`:
// operator""_x, where the suffix is part of the string's token, or operator"" _x.
bool has_literal_suffix(Sema* s, u32 decl, Str suffix) {
    const Parser* p = s->p;
    u32 fn = p->decls.data[decl].kind == DeclKind::FunctionTemplate ? p->decls.data[decl].target : decl;
    u32 tok = fn != 0 ? p->decls.data[fn].tok : 0;
    if (tok == 0 || tok + 2 >= p->toks.count || p->decls.data[fn].name != kNameLiteralOperator) return false;
    const PpToken& literal = p->toks.data[tok + 1];
    if (literal.kind != Tok::StringLiteral) return false;
    Temp temp = temp_begin(&s->scratch);
    Str spelling = pp_spelling(p->pp, &s->scratch, literal);
    bool same = false;
    if (spelling.len > 2) {
        same = str_eq(cooked_suffix(s, Str{spelling.data + 2, spelling.len - 2}), suffix);
    } else {
        const PpToken& name = p->toks.data[tok + 2];
        same = name.kind == Tok::Identifier && str_eq(ident_text(s, name.ident), suffix);
    }
    temp_end(temp);
    return same;
}

namespace {

// Whether literal operator `fn` has the parameters a literal of these types calls it with: the
// very types, "operator\"\"_x(long double)" is not one for 5_x ([lex.ext]/3).
bool takes_literal(Sema* s, u32 fn, const Expr* args, u32 argc) {
    QualType type = decl_type(s, fn, 0);
    if (type == 0 || is_unresolved(s, type)) return true;
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function || ft.c != argc) return false;
    for (u32 i = 0; i < argc; ++i) {
        if ((canonical(s, s->type_lists.data[ft.b + i]) & ~kQualMask) != (canonical(s, args[i].type) & ~kQualMask)) return false;
    }
    return true;
}

// Whether literal operator template `tmpl` is one that a literal with the template arguments `written` calls, by its parameters alone
// ([lex.ext], [over.literal]/5): "template <char...>" for a number, "template <Fixed S>" for a string as an object, and "template <class C, C...>",
// GNU's, for a string's characters. (A one-digit number, 5_x, is no argument for the second.)
bool template_takes_literal(const Sema* s, u32 tmpl, const TArg* written, u32 written_count) {
    if (written_count == 0) return false;  // (a function's arguments, "operator\"\"_x(const char*)")
    const Parser* p = s->p;
    u32 count = 0;
    u32 packs = 0;
    bool type_first = false;
    for (u32 c = p->decls.data[tmpl].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& d = p->decls.data[c];
        if (d.kind != DeclKind::TemplateTypeParam && d.kind != DeclKind::TemplateValueParam && d.kind != DeclKind::TemplateTemplateParam) continue;
        if (count++ == 0) type_first = d.kind == DeclKind::TemplateTypeParam;
        packs += (d.flags & kDeclPack) != 0 ? 1u : 0u;
    }
    if (written[0].kind == ArgKind::Type) return count == 2 && packs == 1 && type_first;
    return count == 1 && !type_first && packs == (written[0].reserved == kArgObject ? 0u : 1u);
}

}  // namespace

bool is_static_member(Sema* s, u32 fn) {
    // (A class's allocation and deallocation functions are static whether or not they say so.)
    u32 name = s->p->decls.data[fn].name;
    if (name == kNameOperatorNew || name == kNameOperatorNewArray || name == kNameOperatorDelete || name == kNameOperatorDeleteArray) return true;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    return sx != nullptr && (sx->extra & kSyntaxStatic) != 0;
}

// Whether function `fn` is declared with an explicit object parameter, "f(this S self)": the
// same type as a static member's of the same parameters, and not a redeclaration of it.
bool has_explicit_object_param(const Parser* p, u32 fn) {
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::Param || p->scopes.data[p->decls.data[c].scope].owner != fn) continue;
        return (p->decls.data[c].reserved & kParamExplicitObject) != 0;
    }
    return false;
}

// deduce_call, remembered by the template and the arguments' types: the same calls come again and again (every operator== template for
// each comparison, a call in a loop of a constant), and each deduction makes an instance. The key is a 64-bit hash of them. Where it is not
// told (below 0), *made is 1 if a requires-clause is why.
int deduce_call_remembered(Sema* s, u32 decl, u32 inst, const TArg* written, u32 written_count, const Expr* args, u32 argc, u32* made) {
    u64 key = hash_u64((u64{decl} << 32) | inst);
    for (u32 i = 0; i < argc; ++i) {
        key = hash_u64(key ^ ((u64{args[i].type} << 8) | (u64{args[i].category} << 1) | u64{args[i].is_null} | (u64{args[i].takes_address} << 62)) ^
                       (u64{args[i].address_set} << 40) ^ (u64{args[i].address_args} << 24) ^ args[i].address_inst);
        // (A list's shape too: "const C (&)[N]" given "{a, b}" and then "{a, b, c}" deduces
        // another N from the same element type.)
        if (args[i].is_list) {
            key = hash_u64(key ^ (u64{1} << 63) ^ (u64{args[i].list_count} << 8) ^ (u64{args[i].list_uniform} << 16) ^ (u64{args[i].list_category} << 17) ^ (u64{args[i].list_quals} << 19) ^
                           (u64{args[i].list_nested} << 24) ^ (u64{args[i].list_lists} << 32) ^ (u64{args[i].list_inner} << 40) ^ (u64{args[i].list_widest} << 56));
            key = hash_u64(key ^ args[i].list_rows ^ (u64{args[i].list_strings} << 32));
            // (What nested lists hold: their place says which list this is.)
            if (args[i].list_items != 0) key = hash_u64(key ^ args[i].list_items);
            const u32 told = args[i].list_elems != 0 ? args[i].list_elems : args[i].list_deep_elems;
            for (u32 k = 0; told != 0 && k < args[i].list_count; ++k) key = hash_u64(key ^ s->type_lists.data[told - 1 + k]);
            if (args[i].list_row_elems != 0) {
                key = hash_u64(key ^ args[i].list_row_nulls ^ (u64{args[i].list_row_size} << 56));
                for (u32 k = 0; k < u32{args[i].list_row_count} * args[i].list_row_size; ++k) key = hash_u64(key ^ s->type_lists.data[args[i].list_row_elems - 1 + k]);
            }
            if (args[i].list_mixed[1] != 0) key = hash_u64(key ^ args[i].list_mixed[0] ^ (u64{args[i].list_mixed[1]} << 32));
        }
    }
    const u64* known = written_count == 0 ? s->deductions.find(key) : nullptr;
    if (known != nullptr) {
        *made = static_cast<u32>(*known >> 2);
        return static_cast<int>(*known & 3) - 1;
    }
    // (Not one that failed because a concept it asks about was being worked out further
    // out, the same as resolve_operator's answers: outside that question it may hold.)
    u32 cut_before = s->models_cut;
    s->clause_untold = false;
    const int r = deduce_call(s, decl, inst, written, written_count, args, argc, made);
    if (r < 0) *made = s->clause_untold ? 1 : 0;  // (kept with the answer)
    if (written_count == 0 && s->models_cut == cut_before) s->deductions.put(key, (u64{*made} << 2) | static_cast<u64>(r + 1));
    return r;
}

namespace {

bool is_member_function(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.flags & kDeclFriend) return false;
    return p->scopes.data[d.scope].kind == ScopeKind::Class;
}

// Whether type `t`, written with a template's parameters, names one where an argument's type
// would be matched against it to deduce the parameter: "T", "const T*", "TFoo<T>". Not in
// "TIdentity<T>::Type", where the parameter is only used.
bool type_names_deducible(Sema* s, QualType t, u32 depth);

bool arg_names_deducible(Sema* s, TArg arg, u32 depth) {
    if (depth > 16) return true;
    if (arg.kind == ArgKind::Expansion) return arg_names_deducible(s, s->targs.data[arg.value], depth + 1);  // "pattern..."
    if (arg.kind == ArgKind::Pack) {
        u32 first = static_cast<u32>(arg.value >> 32);
        u32 count = static_cast<u32>(arg.value);
        for (u32 i = 0; i < count; ++i) {
            if (arg_names_deducible(s, s->targs.data[first + i], depth + 1)) return true;
        }
        return false;
    }
    if (arg.kind == ArgKind::Value || arg.kind == ArgKind::Template) return false;  // nothing of the template's in it
    // (An expression of the parameters, "Spec<Conv<A>()>", "Spec<N + 1>": a context nothing is deduced from,
    // [temp.deduct.type]/5. A bare value parameter, "Spec<N>", is deduced.)
    if (arg.kind == ArgKind::Dependent) return false;
    if (arg.kind != ArgKind::Type) return true;
    return is_unresolved(s, arg.type) && type_names_deducible(s, arg.type, depth + 1);
}

bool type_names_deducible(Sema* s, QualType t, u32 depth) {
    if (t == 0 || depth > 16) return true;
    const Type c = type_of(s, type_of(s, t).canonical);
    switch (c.kind) {
        case TypeKind::Param: return true;
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: case TypeKind::Array:
        case TypeKind::DependentArray: case TypeKind::DependentVector: case TypeKind::PackExpansion:
            return type_names_deducible(s, c.a, depth + 1);
        case TypeKind::Unresolved: return false;
        case TypeKind::Record: {
            if (c.d == 0) return false;
            const Inst& in = s->insts.data[c.d];
            for (u32 i = 0; i < in.arg_count; ++i) {
                if (arg_names_deducible(s, s->targs.data[in.first_arg + i], depth + 1)) return true;
            }
            return false;
        }
        case TypeKind::Function: {
            // "void(const typename M::Key&, int)": deducible if the result or any parameter is.
            if (is_unresolved(s, c.a) && type_names_deducible(s, c.a, depth + 1)) return true;
            for (u32 i = 0; i < c.c; ++i) {
                QualType param = s->type_lists.data[c.b + i];
                if (is_unresolved(s, param) && type_names_deducible(s, param, depth + 1)) return true;
            }
            return false;
        }
        default: return true;
    }
}

bool type_expands_pack(Sema* s, QualType t, u32 depth);

// Whether template argument `arg` is or names the expansion of a pack.
static bool arg_expands_pack(Sema* s, const TArg& arg, u32 depth) {
    if (arg.kind == ArgKind::Expansion) return true;
    if (arg.kind == ArgKind::Type) return type_expands_pack(s, arg.type, depth);
    if (arg.kind != ArgKind::Pack) return false;
    bool expands = false;
    for (u32 i = 0; i < pack_count(arg) && !expands; ++i) expands = arg_expands_pack(s, s->targs.data[pack_first(arg) + i], depth);
    return expands;
}

// Whether a pack is expanded somewhere in a parameter's type, "void (*)(Ts...)" or "tuple<Ts...>": deduction from its
// argument says what the pack is.
bool type_expands_pack(Sema* s, QualType t, u32 depth) {
    if (t == 0 || depth > 16 || !is_unresolved(s, t)) return false;
    const Type c = type_of(s, type_of(s, t).canonical);
    switch (c.kind) {
        case TypeKind::PackExpansion: return true;
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: case TypeKind::Array: case TypeKind::DependentArray: case TypeKind::DependentVector:
            return type_expands_pack(s, c.a, depth + 1);
        case TypeKind::MemberPointer: return type_expands_pack(s, c.a, depth + 1) || type_expands_pack(s, c.b, depth + 1);
        case TypeKind::Record: {
            if (c.d == 0) return false;
            const Inst& in = s->insts.data[c.d];
            for (u32 i = 0; i < in.arg_count; ++i) {
                if (arg_expands_pack(s, s->targs.data[in.first_arg + i], depth + 1)) return true;
            }
            return false;
        }
        case TypeKind::Function: {
            if (type_expands_pack(s, c.a, depth + 1)) return true;
            for (u32 i = 0; i < c.c; ++i) {
                if (type_expands_pack(s, s->type_lists.data[c.b + i], depth + 1)) return true;
            }
            return false;
        }
        default: return false;
    }
}

}  // namespace

// A function template's parameter against an argument, without deducing: whether the argument
// could not possibly be taken. A parameter that does not depend on the template's parameters
// is judged as any other; one that is a specialization of a class template, "const TFoo<T>&",
// takes only a class that is such a specialization or is derived from one.
bool template_param_rejects(Sema* s, QualType param, const Expr& arg) {
    if (!is_unresolved(s, param)) {
        // (A bit-field is chosen for "int&", and the call is ill-formed then: see Conv::to_bit_field.)
        Expr whole = arg;
        if (canonical_type(s, param).kind == TypeKind::LValueRef) whole.bit_width = 0;
        return convert_argument(s, whole, param).rank == Rank::None;
    }
    if (arg.is_list || arg.address_set == kFunctionSet) return false;  // (neither has a type of its own)
    Type pt = type_of(s, type_of(s, param).canonical);
    bool by_reference = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef;
    if (by_reference) pt = type_of(s, type_of(s, pt.a).canonical);
    Type at = canonical_type(s, arg.type);
    if (by_reference && (pt.kind == TypeKind::Array || pt.kind == TypeKind::DependentArray)) {
        // "T (&)[3]" and "T (&)[N]" take an array, of the bound where it is written, and one whose
        // bound is known where a parameter deduces it: not a number, a pointer, or an array of
        // unknown bound. (A class may convert to an array reference by a conversion function.)
        if (at.kind == TypeKind::LValueRef || at.kind == TypeKind::RValueRef) at = canonical_type(s, at.a);
        if (at.kind == TypeKind::Record) return false;
        if (at.kind != TypeKind::Array) return true;
        bool unknown_bound = (at.flags & kTypeIncomplete) != 0;
        if (pt.kind == TypeKind::DependentArray) return unknown_bound;
        return !(pt.flags & kTypeIncomplete) && (unknown_bound || at.b != pt.b);
    }
    if (pt.kind == TypeKind::Pointer) {
        // "T*" takes a pointer or an array, or a null pointer constant if T is given.
        if (at.kind == TypeKind::Pointer || at.kind == TypeKind::Array || at.kind == TypeKind::Function || arg.is_null) return false;
        if (at.kind == TypeKind::Builtin && at.builtin == Builtin::NullPtr) return false;
        // A class may convert to a pointer where T is not deduced; a lambda to a pointer to a function, "int (*)(const typename I<T>::type*)".
        if (at.kind == TypeKind::Closure) return type_names_deducible(s, param, 0);
        return at.kind != TypeKind::Record;
    }
    if (pt.kind == TypeKind::MemberPointer) {
        // "ReturnType (ObjectType::*)(Args...)" takes only a pointer to a member, where it
        // deduces from it: a function's pointer, a class or a null pointer deduces nothing.
        return type_names_deducible(s, param, 0) && at.kind != TypeKind::MemberPointer;
    }
    if (pt.kind != TypeKind::Record) return false;
    // "TFoo<TIdentity<T>::Type>": nothing is deduced from the argument, which may then be
    // anything that converts to the class once T is known.
    if (!type_names_deducible(s, param, 0)) return false;
    if (at.kind != TypeKind::Record) return true;
    // ("C<T>" with C a template template parameter: a specialization of any class template
    // may be one, deduction tells.)
    if (pt.d != 0 && s->p->decls.data[s->insts.data[pt.d].tmpl].kind == DeclKind::TemplateTemplateParam) return false;
    // The argument's class and its bases: is any a specialization of the parameter's template?
    Entity stack[64] = {};
    u32 count = 0;
    stack[count++] = Entity{at.a, at.d};
    for (u32 next = 0; next < count; ++next) {
        Entity e = stack[next];
        if (e.decl == pt.a) return false;
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        if (!class_pattern(s, e.decl, e.inst, &def, &env, &why)) {
            if (why == Why::Incomplete) continue;
            return false;
        }
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
        for (u32 i = 0; i < base_count; ++i) {
            if (count == 64) return false;
            stack[count++] = Entity{bases[i].decl, bases[i].inst};
        }
    }
    return true;
}

namespace {

// Whether a braced list given to a parameter of this type deduces nothing: one that is not a
// std::initializer_list or an array, "C&&" or "const TPagedArray<E, N, A>&", or, `empty`, an array given "{}".
static bool list_deduces_nothing(Sema* s, QualType param, bool empty) {
    const Parser* p = s->p;
    Type pt = type_of(s, type_of(s, param).canonical);
    const bool of_lvalues = takes_lvalues_alone(s, pt);
    if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) pt = type_of(s, type_of(s, pt.a).canonical);
    if (pt.kind == TypeKind::Record) {
        if (of_lvalues) return true;
        u32 of = pt.d != 0 ? s->insts.data[pt.d].tmpl : 0;
        Str name = of != 0 && p->decls.data[of].name != 0 && p->decls.data[of].name < kNameSpecial ? ident_text(s, p->decls.data[of].name) : Str{};
        return !(name.len == 16 && std::memcmp(name.data, "initializer_list", 16) == 0);
    }
    return pt.kind == TypeKind::Param || pt.kind == TypeKind::Pointer || pt.kind == TypeKind::MemberPointer || pt.kind == TypeKind::Function ||
           (empty && (pt.kind == TypeKind::Array || pt.kind == TypeKind::DependentArray));
}

// Whether function template `tmpl` has a parameter, no pack, without a default argument.
static bool has_param_without_default(Sema* s, u32 tmpl) {
    const Parser* p = s->p;
    u32 params[64] = {};
    u32 n = template_params(s, tmpl, params, 64);
    for (u32 i = 0; i < n; ++i) {
        const Decl& pd = p->decls.data[params[i]];
        if (pd.flags & kDeclPack) continue;
        bool has_default = false;
        if (pd.kind == DeclKind::TemplateValueParam) {
            has_default = pd.init != 0;
        } else {
            const DeclSyntax* sx = syntax_or_null(s, params[i]);
            has_default = sx != nullptr && sx->spec_first < sx->spec_end;
        }
        if (!has_default) return true;
    }
    return false;
}

// A braced list given to parameter `index` of function template `tmpl` (written type `wt`):
// whether deduction must fail. Where the list deduces nothing, no other parameter depends on the
// template's and one of its parameters has no default, that one is left without an argument.
bool list_not_deduced(Sema* s, u32 tmpl, const Type& wt, u32 index, bool empty) {
    QualType param = s->type_lists.data[wt.b + index];
    if (!is_unresolved(s, param) || !list_deduces_nothing(s, param, empty)) return false;
    for (u32 i = 0; i < wt.c; ++i) {
        if (i != index && is_unresolved(s, s->type_lists.data[wt.b + i])) return false;
    }
    return has_param_without_default(s, tmpl);
}

// The same for a template whose first `n` parameters are each given a list, the rest left to
// their default arguments, which deduce nothing.
static bool lists_not_deduced(Sema* s, u32 tmpl, const Type& wt, u32 n) {
    for (u32 i = 0; i < n; ++i) {
        QualType param = s->type_lists.data[wt.b + i];
        if (is_unresolved(s, param) && !list_deduces_nothing(s, param, false)) return false;
    }
    return has_param_without_default(s, tmpl);
}

// A null pointer, "nullptr" or "0", given to a function template's parameter "const T*" whose
// T is deduced from it: nothing is, and deduction fails (TStringView's constructor from a
// pointer to some other character type).
bool null_not_deduced(Sema* s, QualType param, const Expr& arg) {
    if (!is_unresolved(s, param) || arg.type == 0 || is_unresolved(s, arg.type)) return false;
    const Type at = canonical_type(s, arg.type);
    bool null = (at.kind == TypeKind::Builtin && at.builtin == Builtin::NullPtr) || (arg.is_null && at.kind == TypeKind::Builtin);
    if (!null) return false;
    Type pt = type_of(s, type_of(s, param).canonical);
    if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) return false;
    return pt.kind == TypeKind::Pointer && type_names_deducible(s, param, 0);
}

// Whether operator function `ft` takes one of its operands, of an enumeration, as that
// enumeration or a reference to it. (`swapped`: the operands are given the other way round.)
static bool takes_enumeration(Sema* s, const Type& ft, const Expr* operands, u32 count, bool swapped) {
    for (u32 k = 0; k < count && k < ft.c; ++k) {
        const u32 operand = swapped && count == 2 ? 1 - k : k;
        const QualType enumeration = canonical(s, operands[operand].type) & ~kQualMask;
        if (type_of(s, enumeration).kind != TypeKind::Enum) continue;
        QualType param = canonical(s, s->type_lists.data[ft.b + k]);
        const Type pt = type_of(s, param);
        if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) param = canonical(s, pt.a);
        if ((param & ~kQualMask) == enumeration) return true;
    }
    return false;
}

// Whether an operator== has an operator!= of the same parameters beside it, in the class of the object it is a member for or in its
// namespace: then it is not tried with its operands swapped, [over.match.oper]/4 (P2468).
static bool unequal_beside(Sema* s, u32 equal, u32 inst, const Expr* object) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[equal];
    const u32 name = kNameOperatorTok + static_cast<u32>(Tok::ExclaimEqual);
    const bool is_friend = (d.flags & kDeclFriend) != 0;
    u32 scope = d.scope;
    u32 first = 0;
    u32 first_inst = 0;
    if (p->scopes.data[scope].kind == ScopeKind::Class && !is_friend) {
        const Type c = object != nullptr && object->type != 0 ? canonical_type(s, object->type) : Type{};
        Why why = Why::None;
        if (c.kind != TypeKind::Record || lookup_in_class(s, c.a, c.d, name, &first, &first_inst, &why, 0) != Found::Yes) return false;
        scope = p->decls.data[first].scope;
    } else {
        while (scope != 0 && p->scopes.data[scope].kind != ScopeKind::Namespace) scope = p->scopes.data[scope].parent;
        const u32* found = p->names.find((u64{scope} << 32) | name);
        first = found != nullptr ? *found : 0;
        // (A namespace has many of them, "std" some thirty, and each comparison asks about each operator== there.)
        if (const u32* told = s->unequal_told.find((u64{inst} << 32) | equal)) return *told != 0;
    }
    const u32 waits = s->closure_waits;
    bool beside = false;
    for (u32 x = first; x != 0 && !beside; x = p->decls.data[x].prev_named) {
        const Decl& other = p->decls.data[x];
        // (A friend is not declared in the namespace for this.)
        if (other.scope != scope || (other.flags & kDeclFriend) || (other.kind != DeclKind::Function && other.kind != DeclKind::FunctionTemplate)) continue;
        beside = takes_alike(s, equal, inst, x, first_inst);
    }
    if (p->scopes.data[scope].kind == ScopeKind::Namespace && s->closure_waits == waits) s->unequal_told.put((u64{inst} << 32) | equal, beside ? 1 : 0);
    return beside;
}

// The class of parameter type `param`, an object of it or a reference to one, where `arg`, of no class or of one that converts to none
// of that class, is made one by a constructor: the class that declares the one that does, its own or a base's
// that it inherits; 0 where it is none or not told. `*several` where two of them do alike: an ambiguous conversion, no better or
// worse than any other, [over.best.ics]/10.
static QualType made_by_constructor_of(Sema* s, const Expr& arg, QualType param, bool* several) {
    if (arg.type == 0 || arg.is_list || is_unresolved(s, arg.type) || is_unresolved(s, param)) return 0;
    const Type from = canonical_type(s, arg.type);
    if (from.kind == TypeKind::Closure) return 0;
    Type to = canonical_type(s, param);
    QualType held = canonical(s, param);
    if (to.kind == TypeKind::LValueRef || to.kind == TypeKind::RValueRef) {
        held = canonical(s, to.a);
        to = canonical_type(s, held);
    }
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (to.kind != TypeKind::Record || !class_pattern(s, to.a, to.d, &def, &env, &why)) return 0;
    if (from.kind == TypeKind::Record) {
        ConversionFound found[kConversionsKept] = {};
        u32 count = 0;
        if (!all_conversion_functions(s, Entity{from.a, from.d}, false, found, &count)) return 0;
        for (u32 i = 0; i < count; ++i) {
            if (found[i].is_explicit) continue;
            const Type gives = canonical_type(s, found[i].target);
            const Type given = gives.kind == TypeKind::LValueRef || gives.kind == TypeKind::RValueRef ? canonical_type(s, gives.a) : gives;
            if (given.kind == TypeKind::Record && ((given.a == to.a && given.d == to.d) || base_distance(s, Entity{given.a, given.d}, Entity{to.a, to.d}, 0) != -1)) return 0;
        }
    }
    if (inherits_constructors(s, def)) {
        // (Its own, where that is the one chosen.)
        if (s->makers_judged) {
            ++s->copied_cut;  // (not told within)
            return 0;
        }
        s->makers_judged = true;
        const OverloadResult made = resolve_constructor(s, held & ~kQualMask, &arg, 1, true, false);
        s->makers_judged = false;
        if (made.kind != Overload::Chosen && made.kind != Overload::None && made.surely_ambiguous) *several = true;
        if (made.kind != Overload::Chosen || made.decl == 0 || made.implicit != kImplicitNone || made.converter != 0) return 0;
        if (s->p->decls.data[made.decl].scope != s->p->decls.data[def].own_scope) {
            // (Or a base's: of that base.)
            QualType path[8] = {};
            const u32 length = inherited_constructor_path(s, held & ~kQualMask,
                                                          tag_key(s, s->p->scopes.data[s->p->decls.data[made.decl].scope].owner), made.inst, path, 8);
            return length != 0 && length <= 8 ? canonical(s, path[length - 1]) & ~kQualMask : 0;
        }
    }
    return held & ~kQualMask;
}

// The scope of the constructor that makes a `cls` of the initializers of `list`; 0 where it is not told.
UC_OUT_OF_LINE static u32 list_constructor_scope(Sema* s, QualType cls, const Expr& list) {
    Expr items[kMaxNestedItems];  // plain-data-ok: told_items fills list_count of them
    if (list.list_count == 0 || !told_items(s, list, items)) return 0;
    const OverloadResult made = resolve_constructor(s, cls, items, list.list_count, true, true);
    return made.kind == Overload::Chosen && made.decl != 0 && made.implicit == kImplicitNone ? s->p->decls.data[made.decl].scope : 0;
}

// Whether the first parameter of the function template `decl` is of a type parameter's own type, "template <class T> C(T t)" and "C(const T& t)":
// no such template deduces a std::initializer_list from a list.
static bool takes_any_type_first(Sema* s, u32 decl) {
    const Parser* p = s->p;
    if (p->decls.data[decl].kind != DeclKind::FunctionTemplate) return false;
    for (u32 c = p->decls.data[p->decls.data[decl].target].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::Param) continue;
        const DeclSyntax* sx = syntax_or_null(s, c);
        if (sx == nullptr || sx->spec_end <= sx->spec_first) return false;
        const u32 at = sx->spec_first + (sx->spec_end - sx->spec_first == 2 && kw_at(s, sx->spec_first) == Kw::const_ ? 1 : 0);
        const u32 named = at + 1 == sx->spec_end ? p->tok_ref.data[at] : 0;
        return named != 0 && p->decls.data[named].kind == DeclKind::TemplateTypeParam;
    }
    return false;
}

// The class whose constructor makes a `given` of `list`, where that is a base's and `given` inherits it: of two classes that inherit one
// constructor, the conversions are by the same function. `given` otherwise.
static QualType list_constructor_class(Sema* s, QualType given, const Expr& list) {
    QualType cls = given;
    u32 scope = 0;  // the constructor's, where that is told
    for (u32 steps = 0; steps < 8; ++steps) {
        const Type c = canonical_type(s, cls);
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return given;
        if (scope != 0 && s->p->decls.data[def].own_scope == scope) return cls;
        if (!inherits_constructors(s, def)) return given;
        if (steps == 0) scope = list_constructor_scope(s, given, list);
        if (scope != 0) {
            const BaseSpec* only = nullptr;
            u32 bases = 0;
            if (s->p->decls.data[def].own_scope == scope || !class_bases(s, def, env, &only, &bases, &why) || bases != 1) return given;
            cls = canonical(s, type_record(s, only[0].decl, only[0].inst)) & ~kQualMask;
            continue;
        }
        const u32* own = s->p->names.find((u64{s->p->decls.data[def].own_scope} << 32) | kNameConstructor);
        for (u32 x = own != nullptr ? *own : 0; x != 0; x = s->p->decls.data[x].prev_named) {
            if (takes_any_type_first(s, x)) continue;
            const QualType type = decl_type(s, x, c.d);
            if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function) return given;
            const Type ft = canonical_type(s, type);
            if (ft.c == 0) continue;
            QualType first = canonical(s, s->type_lists.data[ft.b]);
            if (type_of(s, first).kind == TypeKind::LValueRef || type_of(s, first).kind == TypeKind::RValueRef) first = canonical(s, type_of(s, first).a);
            if (std_list_element(s, first & ~kQualMask) != 0) return given;
        }
        const BaseSpec* bases = nullptr;
        u32 count = 0;
        if (!class_bases(s, def, env, &bases, &count, &why) || count != 1) return given;
        const QualType base = type_record(s, bases[0].decl, bases[0].inst);
        const OverloadResult made = best_list_constructor(s, base, list, true);
        cls = canonical(s, base) & ~kQualMask;
        const Type bc = canonical_type(s, cls);
        // (One that the base inherits in its turn is looked for in the next.)
        if (made.kind == Overload::Chosen && made.list_element != 0 && class_pattern(s, bc.a, bc.d, &def, &env, &why) && s->p->decls.data[made.decl].scope == s->p->decls.data[def].own_scope) return cls;
    }
    return given;
}

void add_candidate(Set* set, u32 decl, u32 inst, const Expr* object, const Expr* args, u32 argc, bool reversed);

// An explicit object function, "f(this Self&& self, ...)", given `object` as its first argument. (Apart from add_candidate, which
// recurses through the instances of templates.)
UC_OUT_OF_LINE static void add_shifted_candidate(Set* set, u32 decl, u32 inst, const Expr& object, const Expr* args, u32 argc, bool reversed) {
    Expr shifted[kMaxArgs];  // plain-data-ok: filled below, up to argc + 1
    shifted[0] = object;
    for (u32 i = 0; i < argc; ++i) shifted[i + 1] = args[i];
    u32 before = set->list.count;
    set->shifted = true;
    add_candidate(set, decl, inst, nullptr, shifted, argc + 1, reversed);
    set->shifted = false;
    if (set->list.count > before) set->list.data[before].has_object = true;
}

// Adds `c`, of whose conversions only the first conv_count are there: a Candidate has room for kMaxArgs, some kilobytes.
static void push_candidate(Set* set, const Candidate& c) {
    std::memcpy(static_cast<void*>(set->list.push_n(1)), &c, offsetof(Candidate, conv) + c.conv_count * sizeof(Conv));
}

// Adds function `fn` (or the function a template declares) as a candidate for the arguments.
// `object` is what a member function is called on, or null.
void add_candidate(Set* set, u32 decl, u32 inst, const Expr* object, const Expr* args, u32 argc, bool reversed) {
    Sema* s = set->s;
    const Parser* p = s->p;
    if (set->list.count >= kMaxCandidates || argc > kMaxArgs) {
        set->overflow = true;
        return;
    }
    // (An operator== tried swapped is none beside its operator!=. One a using-declaration brings in stays with clang-cl.
    // Of a template it is asked once its arguments are deduced: few of the many operator== templates get that far.)
    const bool may_be_none = reversed && set->reversed_equal && set->using_depth == 0;
    if (may_be_none && p->decls.data[decl].kind == DeclKind::Function && unequal_beside(s, decl, inst, object)) return;
    // (Most of a Candidate is its conversions, read only below conv_count: zeroing them all took
    // about 4% of the frontend's instructions on large unity files.)
    Candidate c;  // plain-data-ok: all but `conv` is zeroed on the next line, and conv is read only below conv_count
    std::memset(static_cast<void*>(&c), 0, offsetof(Candidate, conv));
    c.inst = inst;
    c.reversed = reversed;
    c.state = kMaybe;
    u32 owner_inst = inst;  // (a member's: the instance of its class, before a template's own arguments are deduced)
    u32 fn = decl;
    if (p->decls.data[decl].kind == DeclKind::FunctionTemplate) {
        c.is_template = true;
        fn = p->decls.data[decl].target;
        if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) {
            c.decl = decl;
            push_candidate(set, c);
            return;
        }
    } else if (p->decls.data[decl].kind != DeclKind::Function) {
        c.decl = decl;  // a using-declaration: not followed
        push_candidate(set, c);
        return;
    } else if (p->decls.data[decl].flags & kDeclSpecialization) {
        // "template <> float Abs(float);": not a function to choose, but what the template's
        // instance for those arguments is (function_definition).
        return;
    }
    // (An lvalue it does not take in any case.)
    if (!c.is_template && argc == 1 && (args[0].is_list || args[0].category != kLvalue) && defaulted_move_deleted(s, fn, inst)) return;
    c.decl = fn;
    // "obj.f(args)" of a function declared "f(this Self&& self, ...)": the object is its first
    // argument, which is not judged here: the call is not known.
    bool explicit_object = false;
    for (u32 child = p->decls.data[fn].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Param || p->scopes.data[p->decls.data[child].scope].owner != fn) continue;
        explicit_object = (p->decls.data[child].reserved & kParamExplicitObject) != 0;
        break;
    }
    if (explicit_object && !set->shifted && object != nullptr && object->type != 0 && argc < kMaxArgs) {
        // The object is the first argument, converted to the "this" parameter, which is the
        // function's first: the call is of a function that takes it as any other argument.
        add_shifted_candidate(set, decl, inst, *object, args, argc, reversed);
        return;
    }
    // (Named by its class, "S::f(s, 1)", it has no object to take as its first argument: no call, as
    // for any member that is not static.)
    if (explicit_object && !set->shifted) return;
    bool deduced = false;
    if (c.is_template) {
        // First what is cheap to see: a parameter that could not take its argument whatever
        // the template's arguments are.
        QualType written_type = decl_type_written(s, fn);
        const Type wt = written_type != 0 ? type_of(s, type_of(s, written_type).canonical) : Type{};
        // (Not with template arguments written, "f<T>(x)": a parameter they settle takes
        // whatever converts to it.)
        // (Its parameters in the class's instance too, for whether a list deduces anything: the
        // class's own types are known there, "const SizeType InIndex" beside "TArray<ElementType,
        // OtherAllocator>&& Items" in TArray<T>::Insert.)
        Type in_inst = wt;
        bool any_list = false;
        // (And with a null pointer, given to "A*" of the class's A: nothing is deduced from it there.)
        bool any_null = false;
        for (u32 i = 0; inst != 0 && i < argc; ++i) {
            any_list = any_list || args[i].is_list;
            any_null = any_null || args[i].is_null || (args[i].type != 0 && canonical_type(s, args[i].type).kind == TypeKind::Builtin && canonical_type(s, args[i].type).builtin == Builtin::NullPtr);
        }
        if ((any_list || any_null) && inst != 0 && wt.kind == TypeKind::Function) {
            QualType there = decl_type(s, fn, inst);
            const Type tt = there != 0 ? type_of(s, type_of(s, there).canonical) : Type{};
            if (tt.kind == TypeKind::Function && tt.c == wt.c) in_inst = tt;
        }
        for (u32 i = 0; wt.kind == TypeKind::Function && i < argc && i < wt.c && set->written_count == 0; ++i) {
            // (A member template of a class template's instance: its written parameters name the
            // class's parameters too, which are not deduced but given, "const TSharedPtr<U, M>&"
            // in a constructor template of TInst<U, M>, given a TSharedRef<U> to convert.)
            QualType written_param = s->type_lists.data[wt.b + i];
            // (After a pack that is not last, arguments stand for other parameters.)
            if (i + 1 < wt.c && type_of(s, canonical(s, written_param)).kind == TypeKind::PackExpansion) break;
            if (args[i].address_set == 0 && !(inst != 0 && is_unresolved(s, written_param)) && template_param_rejects(s, written_param, args[i])) return;
            if (args[i].is_list && list_not_deduced(s, decl, in_inst, i, args[i].list_count == 0)) return;
            if (!args[i].is_list && args[i].address_set == 0 && null_not_deduced(s, s->type_lists.data[in_inst.b + i], args[i])) return;
        }
        if (wt.kind == TypeKind::Function && wt.c != 0 && set->written_count == 0) {
            // A braced list given to a function parameter pack "TArgs&&... Args": nothing is
            // deduced from it, the pack is left empty, and the list has no parameter
            // ([temp.deduct.call]/1; TInstancedStruct::Make({}) beside Make(const T&)).
            Type last = type_of(s, type_of(s, s->type_lists.data[wt.b + wt.c - 1]).canonical);
            if (last.kind == TypeKind::PackExpansion) {
                Type pattern = type_of(s, type_of(s, last.a).canonical);
                if (pattern.kind == TypeKind::LValueRef || pattern.kind == TypeKind::RValueRef) pattern = type_of(s, type_of(s, pattern.a).canonical);
                // (A pack of the template's own, not one of the class's, "const R&..." of a
                // constructor template in an instance of "S<T, R...>": that one is given, and each
                // of its parameters takes its argument.)
                bool own = false;
                if (pattern.kind == TypeKind::Param) {
                    u32 own_params[32];  // plain-data-ok: template_params fills `n`
                    u32 n = template_params(s, decl, own_params, 32);
                    for (u32 k = 0; k < n; ++k) own = own || own_params[k] == pattern.a;
                    for (u32 k = 0; k + 1 < wt.c && own; ++k) own = !type_expands_pack(s, s->type_lists.data[wt.b + k], 0);
                }
                if (own) {
                    for (u32 i = wt.c - 1; i < argc; ++i) {
                        if (args[i].is_list) return;
                    }
                }
            }
        }
        // With its arguments deduced from the call, a template is a function like any other.
        u32 made = 0;
        const int r = deduce_call_remembered(s, decl, inst, set->written, set->written_count, args, argc, &made);
        if (r == 0 || (may_be_none && unequal_beside(s, decl, inst, object))) return;
        c.clause_untold = r < 0 && made == 1;
        if (r == 1) {
            // (A member template of a class template's instance too: two of one class are
            // ordered by their own parameters, the class's standing for themselves.)
            c.tmpl = decl;
            c.tmpl_of_instance = inst != 0;
            c.tmpl_owner = inst;
            c.written = static_cast<u8>(min_of<u32>(set->written_count, 255));
            inst = made;
            c.inst = made;
            deduced = true;
        }
    } else if (set->written != nullptr) {
        // "f<int>(x)" is not a function that is not a template, and neither is "f<>(x)" (UE's
        // FPropertyBindingPath::ResolveIndirectionsWithValue, which calls the template of its name
        // so: not itself, forever).
        return;
    }
    // A function that is not a template, with a requires-clause of its own (a member of a
    // class template, constrained by the class's arguments): not a candidate where it fails.
    if (!c.is_template && trailing_clause_holds(s, fn, inst) == 0) return;
    if ((set->copy_init || deduced) && explicit_is_conditional(s, fn)) {
        // "explicit(condition)", for "T x = a": not a candidate where the condition holds
        // with the arguments deduced. (Nor anywhere, where they do not fit it.)
        int is_explicit = !c.is_template || deduced ? explicit_in(s, fn, inst) : -1;
        if ((is_explicit == 1 && set->copy_init) || (is_explicit == -2 && deduced)) return;
        if (is_explicit < 0 && set->copy_init) {
            push_candidate(set, c);
            return;
        }
    }
    QualType type = c.is_template && !deduced ? decl_type_written(s, fn) : expr_decl_type(s, fn, inst);
    const Type ft = type != 0 ? type_of(s, type_of(s, type).canonical) : Type{};
    // (A deduced instance whose result is not known, but whose parameters are: "decltype(auto)
    // f(...)" whose body is not typed, which another candidate may still beat; it is chosen
    // with no result. So is a member of a class template's instance: elements_view's iterator's
    // unconstrained "decltype(auto) operator*() const", whose body is ill-formed where the
    // constrained one is chosen.)
    bool params_known = ft.kind == TypeKind::Function && (deduced || !c.is_template) && is_unresolved(s, ft.a);
    for (u32 i = 0; params_known && i < ft.c; ++i) params_known = !is_unresolved(s, s->type_lists.data[ft.b + i]);
    if (ft.kind != TypeKind::Function || ((!c.is_template || deduced) && is_unresolved(s, type) && !params_known)) {
        // (One whose "auto" is being worked out further out, "auto m() { return m(X()); }" beside a template m: how many arguments it
        // takes is known all the same.)
        const u32 open = p->decls.data[fn].tok + 1;
        const u32 end = tok_is(s, open, Tok::LParen) ? skip_group(s, open, p->toks.count) : 0;
        if (end > open + 1 && !tok_is(s, end - 2, Tok::Ellipsis) && (!c.is_template || deduced) && type != 0 && (unresolved_why(s, type) == Why::Auto || unresolved_why(s, type) == Why::Cycle)) {
            u32 takes = 0;
            bool packed = false;
            const u32 fewest = required_params(s, fn, &takes, &packed);
            if (argc < fewest || (argc > takes && !packed)) return;
        }
        push_candidate(set, c);
        return;
    }
    // (Which keep_enum_operators would leave out: before any conversion is looked at.)
    if (set->no_class && !c.is_template && object == nullptr && !is_unresolved(s, type) && !takes_enumeration(s, ft, args, argc, false)) return;
    if (!is_unresolved(s, ft.a)) c.result = ft.a;
    u32 declared = 0;
    bool pack = false;
    u32 needed = required_params(s, fn, &declared, &pack);
    // (A C function with no prototype takes any arguments, as the variadic part of one does.)
    bool variadic = (ft.flags & (kTypeVariadic | kTypeNoProto)) != 0;
    if (!pack && declared != ft.c) {
        push_candidate(set, c);  // "(void)" through a typedef and the like
        return;
    }
    if (argc < needed || (argc > declared && !variadic && !pack)) {
        return;
    }
    // A parameter pack of the class's own, "R operator()(Params... params)" in an instance: the
    // function's type has one parameter for each of the pack's, and takes exactly that many.
    // (The parameters after it may have defaults, "f(int a, T... b, int c = 1)": the pack's elements are each given, and not the defaulted ones.)
    if (pack && (!c.is_template || deduced) && ((argc > ft.c && !variadic) || ft.c < declared || argc < needed + (ft.c - declared))) {
        return;
    }
    // The object a member function is called on.
    bool takes_object = !explicit_object && is_member_function(s, fn) && !is_static_member(s, fn) && p->decls.data[fn].name != kNameConstructor;
    if (takes_object && (object == nullptr || object->type == 0)) {
        // No object, "FChannel::Toggle(Name, b)" outside the class: a contrived one, which is
        // not judged here; but an argument the function cannot take still rules it out (beside
        // a static member that takes them).
        // (Where there is no "this" at all, the contrived object fits it: then the call is no
        // call if that function is chosen.)
        c.conv[c.conv_count++] = conv_of(set->contrived ? Rank::Exact : Rank::Unknown);
        c.has_object = true;
    } else if (takes_object) {
        u32 oq = qt_quals(canonical(s, object->type));
        u32 fq = ((ft.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((ft.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u);
        bool lvalue = object->category == kLvalue;
        // (One declared "const&" takes an rvalue too, as a const lvalue reference binds one:
        // "Pin() const&" of the const TWeakPtr a function returns.)
        bool const_ref = fq == kQualConst;
        if ((oq | fq) != fq || ((ft.flags & kTypeRefLValue) && !lvalue && !const_ref) || ((ft.flags & kTypeRefRValue) && lvalue)) {
            return;
        }
        Conv oc = conv_of(Rank::Exact);
        oc.is_ref = true;
        oc.rref = (ft.flags & kTypeRefRValue) != 0;
        oc.implicit_object = (ft.flags & (kTypeRefLValue | kTypeRefRValue)) == 0;
        oc.ref_quals = static_cast<u8>(fq);
        oc.perfect = oq == fq;
        // An object of a class derived from the function's: bound as a reference to the base is,
        // a conversion ranked by how far up the base is. (For a function a using-declaration
        // brings in, the class is the one the declaration is in.)
        const Type ot = canonical_type(s, object->type);
        u32 member_class = p->decls.data[fn].parent;
        if (member_class != 0 && p->decls.data[member_class].kind == DeclKind::FunctionTemplate) member_class = p->decls.data[member_class].parent;
        Entity owner = set->using_depth != 0 ? set->using_class : class_as_named(s, member_class, owner_inst);
        if (ot.kind == TypeKind::Record && owner.decl != 0 && !(ot.a == owner.decl && ot.d == owner.inst)) {
            int distance = base_distance(s, Entity{ot.a, ot.d}, owner, 0);
            if (distance == -1) {
                if (s->unrelated_object == 2) return;
                s->unrelated_object = 1;
            }
            if (distance > 0) {
                oc.rank = Rank::Conversion;
                oc.depth = static_cast<u8>(min_of(distance, 255));
                oc.perfect = false;
            }
            // (Whether the function's class is a base is not known: nor is how the object binds.)
            if (distance == -2) {
                oc.rank = Rank::Unknown;
                oc.perfect = false;
            }
        }
        c.conv[c.conv_count++] = oc;
        c.has_object = true;
    } else if (object != nullptr) {
        c.conv[c.conv_count++] = conv_of(Rank::Exact);  // a static member: the object does not matter
        c.conv[0].perfect = true;
        c.has_object = true;
        c.static_object = true;
    }
    bool maybe = (c.is_template && !deduced) || (c.has_object && c.conv[0].rank == Rank::Unknown);
    // (A template whose arguments are not deduced: a parameter whose type names none of them,
    // in the instance of the class it is a member of, takes its argument as any function's
    // does, or not at all: "basic_string(const _Elem*, const _Alloc&)" beside a uint32.)
    QualType owned = c.is_template && !deduced && owner_inst != 0 ? expr_decl_type(s, fn, owner_inst) : 0;
    const Type ot2 = owned != 0 ? type_of(s, type_of(s, owned).canonical) : Type{};
    for (u32 i = 0; i < argc; ++i) {
        Conv conv = conv_of(Rank::Ellipsis);
        if (i < ft.c) {
            QualType param = s->type_lists.data[ft.b + i];
            if (c.is_template && !deduced) {
                QualType known = !is_unresolved(s, param) ? param : ot2.kind == TypeKind::Function && ot2.c == ft.c ? s->type_lists.data[ot2.b + i] : 0;
                if (known != 0 && is_unresolved(s, known)) known = 0;
                // (One known there is judged below: "void (A::*)()" of the class's A takes a null pointer.)
                if ((known == 0 || known == param) && template_param_rejects(s, param, args[i])) return;
                conv = known != 0 && !args[i].is_list ? (set->no_user ? convert(s, args[i], known, false, false, 0) : convert_argument(s, args[i], known)) : conv_of(Rank::Unknown);
            } else {
                conv = set->no_user ? convert(s, args[i], param, false, false, 0) : convert_argument(s, args[i], param);
            }
        } else if (pack && c.is_template && !deduced) {
            conv = conv_of(Rank::Unknown);  // (else the pack's elements are among the parameters, and this is for the "...")
        }
        if (conv.rank == Rank::None && args[i].bit_width != 0 && i < ft.c &&
            canonical_type(s, s->type_lists.data[ft.b + i]).kind == TypeKind::LValueRef) {
            Expr whole = args[i];
            whole.bit_width = 0;
            conv = set->no_user ? convert(s, whole, s->type_lists.data[ft.b + i], false, false, 0)
                                : convert_argument(s, whole, s->type_lists.data[ft.b + i]);
            conv.to_bit_field = true;
        }
        if (conv.rank == Rank::None && set->not_overloaded && args[i].is_list && !c.is_template && i < ft.c &&
            !has_explicit_object_param(s->p, c.decl)) {
            conv = convert_as_initialized(s, args[i], s->type_lists.data[ft.b + i]);
            c.only_initialized = true;
        }
        if (conv.rank == Rank::None) {
            return;
        }
        if (args[i].is_list && args[i].list_count == 1 && args[i].list_bits != 0 && i < ft.c) {
            // (One in a list as well, "f({s.bits})".)
            const Type bound = canonical_type(s, s->type_lists.data[ft.b + i]);
            const TypeKind of = bound.kind == TypeKind::LValueRef ? canonical_type(s, bound.a).kind : TypeKind::None;
            conv.to_bit_field = conv.to_bit_field || (of != TypeKind::None && !(qt_quals(canonical(s, bound.a)) & kQualConst) &&
                                                      of != TypeKind::Record && of != TypeKind::Array);
        }
        if (args[i].is_list && (args[i].list_strings != 0 || args[i].list_items != 0) && i < ft.c && conv.rank != Rank::Unknown &&
            (conv.list_class == kListAggregate || conv.list_array_count != 0)) {
            const u32 before = s->strings_to_writable;
            convert_argument(s, args[i], s->type_lists.data[ft.b + i]);
            conv.writable_string = s->strings_to_writable != before;
        }
        if (conv.rank == Rank::User && conv.list_class != 0 && conv.list_class != kListAggregate && args[i].is_list) conv.list_class = list_constructor_class(s, conv.list_class, args[i]);
        if (conv.rank == Rank::User && conv.list_class == 0 && i < ft.c)
            conv.maker_class = made_by_constructor_of(s, args[i], s->type_lists.data[ft.b + i], &conv.user_several);
        if (conv.rank == Rank::Unknown) maybe = true;
        c.conv[c.conv_count++] = conv;
    }
    c.state = maybe ? kMaybe : kViable;
    push_candidate(set, c);
}

// Whether the class a friend `decl` is declared in, or one that class is written in, is written around token `tok`: a member's body
// finds the friends of a class nested further down too.
static bool friend_class_encloses(Sema* s, u32 decl, u32 tok) {
    const Parser* p = s->p;
    for (u32 cls = p->decls.data[decl].parent; cls != 0; cls = p->decls.data[cls].parent) {
        if (p->decls.data[cls].kind != DeclKind::Class) continue;
        const DeclSyntax* sx = syntax_or_null(s, cls);
        if (sx != nullptr && sx->spec_end != 0 && sx->spec_end < tok && tok < sx->decl_end) return true;
    }
    return false;
}

// Whether token `tok` is in the declarator of the friend `decl`, after its name and before its body: it is not declared yet there,
// "friend auto f(number<decltype(f(number<0>{}))::value + 1>)" names the f declared before.
static bool in_own_declarator(Sema* s, u32 decl, u32 tok) {
    const Parser* p = s->p;
    u32 at = p->decls.data[decl].tok;
    if (tok <= at) return false;
    while (at < tok && !tok_is(s, at, Tok::LBrace) && !tok_is(s, at, Tok::Semi) && !tok_is(s, at, Tok::Eof)) {
        at = tok_is(s, at, Tok::LParen) ? skip_group(s, at, p->toks.count) : at + 1;
    }
    return at >= tok;
}

// The declarations of `name` in one scope, each function once: a function declared again has
// the same type, and its default arguments may be on either declaration, so the one with the
// fewest required parameters is kept.
// `friend_defs` are the definitions of the classes whose friends are found.

// Whether base `base` of a class is one of those that "using Q::f...;" names, Q being the tokens [first, end): not one that is
// written beside the pack, "struct A : B, Ts... { using Ts::operator()...; };". True too where the pack cannot be read here.
static bool pack_names_base(Sema* s, u32 first, u32 end, Env env, const BaseSpec& base) {
    u32 packs[8] = {};
    u32 found = 0;
    u32 elements = 0;
    if (first >= end || !find_base_packs(s, first, end, env, packs, 8, &found, &elements)) return true;
    for (u32 i = 0; i < elements; ++i) {
        pack_begin(s, packs, found, env, i);
        u32 at = first;
        const QualType type = read_type_name_at(s, &at, end, env);
        pack_end(s, found);
        if (type == 0 || at != end || is_unresolved(s, type)) return true;
        const Type c = canonical_type(s, type);
        if (c.kind == TypeKind::Record ? c.a == base.decl && c.d == base.inst : base.decl == 0 && (canonical(s, type) & ~kQualMask) == base.inst) return true;
    }
    return false;
}

// Whether a function declared in class scope `scope` (in `inst`) itself, `first` the latest of that name, hides `brought`, a function, or a
// template of one where `is_template`, of a base (in `brought_inst`) that a using-declaration there brings in: 1, 0, or -1 where that is not known.
// (Also one that cannot be called here, "f() &" on a temporary.)
static int hides_brought(Sema* s, u32 first, u32 scope, u32 inst, u32 brought, u32 brought_inst, bool is_template) {
    const Parser* p = s->p;
    if (brought == 0) return -1;
    const QualType type = is_template ? 0 : expr_decl_type(s, brought, brought_inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    int hides = !is_template && ft.kind != TypeKind::Function ? -1 : 0;
    for (u32 x = first; x != 0 && hides <= 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != (is_template ? DeclKind::FunctionTemplate : DeclKind::Function) || (d.flags & kDeclFriend)) continue;
        if (is_template) {
            const int one = template_hides_brought(s, x, inst, brought, brought_inst);
            if (one != 0) hides = one;
            continue;
        }
        if ((d.flags & kDeclTemplated) || ft.kind != TypeKind::Function) continue;
        const QualType other = expr_decl_type(s, x, inst);
        const Type of = other != 0 && !is_unresolved(s, other) ? canonical_type(s, other) : Type{};
        if (of.kind != TypeKind::Function) {
            hides = -1;
            continue;
        }
        if (of.c != ft.c || !qualifiers_hide(of.flags, ft.flags, is_static_member(s, x) != is_static_member(s, brought))) continue;
        bool same = same_trailing_clause_read(s, x, inst, brought, brought_inst);
        for (u32 i = 0; i < ft.c && same; ++i) same = canonical(s, s->type_lists.data[ft.b + i]) == canonical(s, s->type_lists.data[of.b + i]);
        if (same) hides = 1;
    }
    return hides;
}

// Whether function `fn` is written with a result that depends on more than its class's arguments say at once: "auto", "decltype(auto)" or a decltype.
static bool result_not_written(Sema* s, u32 fn) {
    const QualType written = decl_type_written(s, fn);
    const Type ft = written != 0 ? type_of(s, type_of(s, written).canonical) : Type{};
    if (ft.kind != TypeKind::Function || ft.a == 0 || !is_unresolved(s, ft.a)) return false;
    const Why why = unresolved_why(s, ft.a);
    return why == Why::Auto || why == Why::Decltype;
}

void add_scope_candidates(Set* set, u32 first, u32 inst, const Expr* object, const Expr* args, u32 argc, bool reversed, bool friends_too,
                          const u32* friend_defs, u32 friend_def_count) {
    Sema* s = set->s;
    const Parser* p = s->p;
    if (first == 0) return;
    u32 scope = p->decls.data[first].scope;
    // (__attribute__((overloadable)) gives C functions of one name apart from each other, as C++ has them.)
    const bool c_overloads = p->lang_c && expr_says_overloadable(s, first);
    if (p->lang_c && !c_overloads && set->phase != 2) {
        // C has one function of a name: its declarations, "void abort();" after "void
        // abort(void);", are of it. Called as the latest with a prototype declares it (C17
        // 6.2.7p3, the composite type), else as the latest. (Those lookup found from `first`
        // on are declared before the call: one the call itself declares, implicit_c_declaration,
        // at its own name.)
        u32 chosen = 0;
        for (u32 x = first, steps = 0; x != 0 && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& d = p->decls.data[x];
            if (d.scope != scope || d.kind != DeclKind::Function) continue;
            if (chosen == 0) chosen = x;
            QualType type = expr_decl_type(s, x, 0);
            if (type != 0 && !(canonical_type(s, type).flags & kTypeNoProto)) {
                chosen = x;
                break;
            }
        }
        if (chosen != 0) add_candidate(set, chosen, inst, object, args, argc, reversed);
        return;
    }
    if (p->lang_c && !c_overloads) return;
    u32 from = set->list.count;
    u32 steps = 0;
    bool any_inherited = false;
    for (u32 x = first; x != 0; x = set->alone ? 0 : p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 4096) {
            set->overflow = true;
            return;
        }
        if (d.kind != DeclKind::Function && d.kind != DeclKind::FunctionTemplate && d.kind != DeclKind::UsingDecl) continue;
        // The function a template declares is the template's, not a candidate of its own.
        if (d.kind == DeclKind::Function && (d.flags & kDeclTemplated)) continue;
        if (set->suffix.len != 0 && !has_literal_suffix(s, x, set->suffix)) continue;
        u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : x;
        bool is_friend = (d.flags & kDeclFriend) != 0 || (fn != 0 && (p->decls.data[fn].flags & kDeclFriend) != 0);
        // (A friend declared further down the class whose member function the call is in: the
        // class is complete there, "GetTypeHash(*this)" before "friend uint32 GetTypeHash(const
        // FMassArchetypeSharedFragmentValues&)", so it counts as declared before.)
        bool declared_before = d.tok < set->until || (is_friend && set->before != 0 && friend_class_encloses(s, x, set->before));
        if (set->phase == 1 && !declared_before) continue;
        if (set->phase == 2 && declared_before) continue;
        // A function declared only as a friend is found through its class alone: by argument-dependent lookup, if the class is one of the
        // arguments' classes. (Asked before what follows, which reads tokens: an engine file has thousands of operators that are friends.)
        u32 cls = 0;
        if (is_friend && !friends_too) {
            bool through_class = false;
            cls = d.parent;
            while (cls != 0 && p->decls.data[cls].kind != DeclKind::Class) cls = p->decls.data[cls].parent;
            for (u32 i = 0; i < friend_def_count && !through_class && cls != 0; ++i) through_class = friend_defs[i] == cls;
            if (!through_class) continue;
        }
        // (Nor, there, is one declared further down: the class is not complete in a declarator.)
        bool too_soon = is_friend && set->before != 0 && in_own_declarator(s, x, set->before);
        for (u32 earlier = is_friend && d.tok > set->before ? d.prev_named : 0, hops = 0; earlier != 0 && !too_soon && hops < 64; earlier = p->decls.data[earlier].prev_named, ++hops) {
            too_soon = (p->decls.data[earlier].flags & kDeclFriend) != 0 && in_own_declarator(s, earlier, set->before);
        }
        if (too_soon) continue;
        if (is_friend && !friends_too) {
            // (A class written inside a class template too: it is one of each instance's.)
            if (inst == 0 && set->friend_classes != nullptr && ((p->decls.data[cls].flags & (kDeclTemplated | kDeclSpecialization)) || decl_is_dependent(s, cls))) {
                // A friend written in a class template is a function of each instance of
                // the class: of each of the arguments' classes that is one, here.
                // (Each instance once, however many of the classes name it: Eigen's operands
                // bring in a dozen instances of MatrixBase, each with its "scalar * matrix".)
                ++set->declared;
                for (u32 i = 0; i < friend_def_count; ++i) {
                    u32 of = set->friend_classes[i].inst;
                    if (friend_defs[i] != cls || of == 0) continue;
                    bool have = false;
                    for (u32 k = 0; k < i && !have; ++k) have = friend_defs[k] == cls && set->friend_classes[k].inst == of;
                    // (The instance's friend defined in the namespace too, "operator<<(FArchive&,
                    // TVolumeLightingSample<2>&)" beside "friend ... operator<<(FArchive&,
                    // TVolumeLightingSample<SHOrder>&)": one function, found there already.)
                    QualType type = have ? 0 : expr_decl_type(s, x, of);
                    for (u32 k = from; k < set->list.count && !have && type != 0 && !is_unresolved(s, type); ++k) {
                        const Candidate& c = set->list.data[k];
                        if (c.is_template || p->decls.data[c.decl].kind != DeclKind::Function) continue;
                        QualType other = expr_decl_type(s, c.decl, c.inst);
                        have = other != 0 && type_without_noexcept(s, other) == type_without_noexcept(s, type) && same_trailing_clause(s, x, c.decl);
                    }
                    if (!have) add_candidate(set, x, of, object, args, argc, reversed);
                }
                continue;
            }
        }
        if (d.kind == DeclKind::Function && inst != 0 && result_not_written(s, x) && has_trailing_requires(s, x) && trailing_clause_holds(s, x, inst) == 0) {
            // (No candidate, and its body is not read for what it returns: that may be wrong where the clause does not hold.)
            ++set->declared;
            if (!is_friend || friends_too) ++set->visible;
            continue;
        }
        if (d.kind == DeclKind::Function) {
            // Declared before in this scope with the same type? (Not a base's function a
            // using-declaration written further down brought in: the one declared here hides
            // that, below, rather than being taken for a redeclaration of it.)
            QualType type = expr_decl_type(s, x, inst);
            bool again = false;
            // (An extern "C" function is one function whatever namespace declares it, [dcl.link]/6: "f" of two
            // namespaces a using-directive brings together.)
            bool c_function = (d.reserved & kDeclCLinkage) != 0;
            for (u32 i = c_function ? 0 : from; i < set->list.count && type != 0 && !is_unresolved(s, type); ++i) {
                const Candidate& have = set->list.data[i];
                if (have.inherited || have.is_template || p->decls.data[have.decl].kind != DeclKind::Function) continue;
                if (i < from && (!c_function || (p->decls.data[have.decl].reserved & kDeclCLinkage) == 0)) continue;
                QualType other = expr_decl_type(s, have.decl, have.inst);
                // (Not one with another requires-clause: another function, "B& operator=(const B&)
                // requires copyable<T> && trivial<T> = default;" beside one that copies by hand.)
                if (other != 0 && type_without_noexcept(s, other) == type_without_noexcept(s, type) && same_trailing_clause(s, x, have.decl) && has_explicit_object_param(p, x) == has_explicit_object_param(p, have.decl)) again = true;
            }
            if (again) continue;
        }
        ++set->declared;
        if (!is_friend || friends_too) ++set->visible;
        if (d.kind == DeclKind::UsingDecl && set->using_depth < 64) {
            // "using Base::f;" in a class: the base's functions of that name are candidates
            // here, called on this class's object. The first base that has the name is taken
            // for the one written. In a namespace: the functions the declaration names.
            u32 found = 0;
            u32 found_inst = 0;
            bool follow = false;
            QualType copied_only = 0;  // the base that declares no assignment of its own
            if (p->scopes.data[scope].kind == ScopeKind::Class && p->scopes.data[scope].owner != 0) {
                const BaseSpec* bases = nullptr;
                u32 count = 0;
                Why why = Why::None;
                // The base the declaration names, "using TBase<T, 1>::f;", where its qualifier
                // can be read here.
                const u32 head = using_qualifier_start(s, d.tok);
                QualType named_base = 0;
                bool is_namespace = false;
                const bool pack = using_is_pack(s, x);
                if (!pack && head < d.tok && tok_is(s, d.tok - 1, Tok::ColonColon) && read_qualifier(s, head, d.tok - 1, Env{inst, x}, &named_base, &is_namespace, &why) &&
                    named_base != 0 && !is_unresolved(s, named_base) && canonical_type(s, named_base).kind == TypeKind::Record) {
                    const Type nb = canonical_type(s, named_base);
                    const Found in_named = lookup_in_class(s, nb.a, nb.d, d.name, &found, &found_inst, &why, 0);
                    follow = in_named == Found::Yes;
                    if (d.name == kNameOperatorTok + static_cast<u32>(Tok::Equal)) {
                        // (Every class has an operator= of its own, which hides those its bases declare.)
                        u32 def = 0;
                        u32 env = 0;
                        if (follow && class_pattern(s, nb.a, nb.d, &def, &env, &why) && p->decls.data[found].scope != p->decls.data[def].own_scope) follow = false;
                        if (!follow && in_named != Found::Unknown) copied_only = canonical(s, named_base) & ~kQualMask;
                    }
                } else if (class_bases(s, p->scopes.data[scope].owner, inst, &bases, &count, &why)) {
                    Found in_base = Found::No;
                    for (u32 i = 0; i < count && in_base == Found::No; ++i) {
                        in_base = lookup_in_class(s, bases[i].decl, bases[i].inst, d.name, &found, &found_inst, &why, 0);
                    }
                    follow = in_base == Found::Yes;
                    if (follow && pack) {
                        // "using TBase<Ts>::f...;": each base's functions of that name.
                        u32 before = set->list.count;
                        if (set->using_depth == 0) set->using_class = class_as_named(s, p->scopes.data[scope].owner, inst);
                        ++set->using_depth;
                        for (u32 i = 0; i < count; ++i) {
                            if (!pack_names_base(s, head, d.tok - 1, Env{inst, x}, bases[i])) continue;
                            u32 one = 0;
                            u32 one_inst = 0;
                            if (lookup_in_class(s, bases[i].decl, bases[i].inst, d.name, &one, &one_inst, &why, 0) != Found::Yes) continue;
                            DeclKind one_kind = p->decls.data[one].kind;
                            if (one_kind != DeclKind::Function && one_kind != DeclKind::FunctionTemplate) continue;
                            add_scope_candidates(set, one, one_inst, object, args, argc, reversed, true, nullptr, 0);
                        }
                        --set->using_depth;
                        for (u32 i = before; i < set->list.count; ++i) set->list.data[i].inherited = true;
                        any_inherited = any_inherited || set->list.count != before;
                        continue;
                    }
                }
            } else if (d.target != 0 && (p->scopes.data[p->decls.data[d.target].scope].kind == ScopeKind::Namespace || !decl_is_dependent(s, x))) {
                // (One in a function template's body too, of a namespace's function.)
                found = d.target;
                follow = true;
            }
            // ("using Base::operator=;" of a base that declares none names the assignments every
            // class has: no candidates for what the base is not made from.)
            if (!follow && copied_only != 0 && argc == 1 && expr_converts(s, args[0], copied_only) == 0) continue;
            if (!follow && d.target == 0 && d.name >= kNameOperatorTok && p->scopes.data[scope].kind == ScopeKind::Namespace && d.tok >= 2 &&
                tok_is(s, d.tok - 1, Tok::ColonColon) && kw_at(s, d.tok - 2) == Kw::using_) {
                // "using ::operator==;" in a namespace, which is how Unreal lets its global
                // comparison operators be found from inside one that has operators of its
                // own: the parser names no declaration for an operator, so the global scope's.
                u32 global = scope;
                while (p->scopes.data[global].parent != 0) global = p->scopes.data[global].parent;
                const u32* named_there = p->names.find((u64{global} << 32) | d.name);
                if (named_there != nullptr && *named_there != 0 && global != scope) {
                    found = *named_there;
                    follow = true;
                }
            }
            DeclKind named = follow ? p->decls.data[found].kind : DeclKind::None;
            if (named == DeclKind::Function || named == DeclKind::FunctionTemplate || named == DeclKind::UsingDecl) {
                u32 before = set->list.count;
                if (set->using_depth == 0) {
                    bool in_a_class = p->scopes.data[scope].kind == ScopeKind::Class;
                    set->using_class = in_a_class ? class_as_named(s, p->scopes.data[scope].owner, inst) : Entity{};
                }
                ++set->using_depth;
                // (One after the call, looked for in the arguments' namespaces: what it names may be declared before the call.)
                const u8 phase = set->phase;
                if (phase == 2) set->phase = 0;
                // (What a using-declaration in a namespace names is found as it would be
                // there: a function declared only as a friend, still through its class alone.)
                bool in_class = p->scopes.data[scope].kind == ScopeKind::Class;
                // (What it names in a namespace is all that "foo::f" finds there.)
                u32 all[kMostNamespaces] = {};
                const bool of_namespace = !in_class && d.target != 0 && p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Namespace;
                const u32 all_count = of_namespace ? qualified_functions(s, d.tok, d.name, found, all) : 0;
                for (u32 i = 0; i < all_count; ++i) {
                    add_scope_candidates(set, all[i], 0, object, args, argc, reversed, friends_too, friend_defs, friend_def_count);
                }
                if (all_count == 0) {
                    add_scope_candidates(set, found, found_inst, object, args, argc, reversed, in_class || friends_too, in_class ? nullptr : friend_defs,
                                         in_class ? 0 : friend_def_count);
                }
                --set->using_depth;
                set->phase = phase;
                if (p->scopes.data[scope].kind == ScopeKind::Class) {
                    for (u32 i = before; i < set->list.count; ++i) set->list.data[i].inherited = true;
                    any_inherited = any_inherited || set->list.count != before;
                }
                continue;
            }
        }
        if (d.kind == DeclKind::FunctionTemplate) set->template_seen = true;
        if (set->of_literal && d.kind == DeclKind::FunctionTemplate && !template_takes_literal(s, x, set->written, set->written_count)) continue;
        if (set->of_literal && d.kind == DeclKind::Function && !takes_literal(s, x, args, argc)) continue;
        add_candidate(set, x, inst, object, args, argc, reversed);
    }
    // A base's function brought in by a using-declaration is hidden by a function this class
    // declares with the same parameters: "using Base::f;" beside "int f(int)".
    if (!any_inherited) return;
    u32 kept = from;
    for (u32 i = from; i < set->list.count; ++i) {
        Candidate& c = set->list.data[i];
        const int hidden = c.inherited && c.decl != 0 ? hides_brought(s, first, scope, inst, c.is_template ? c.tmpl : c.decl,
                                                                      c.is_template ? c.tmpl_owner : c.inst, c.is_template)
                           : c.inherited              ? -1
                                                      : 0;
        c.maybe_hidden = c.maybe_hidden || hidden < 0;
        if (hidden <= 0) set->list.data[kept++] = c;
    }
    set->list.count = kept;
}

// The scopes of `scope` and of the namespaces its using-directives and inline namespaces
// bring into it, appended to `out`. With `inline_only`, of its inline namespaces alone: an
// associated namespace's using-directives, an unnamed namespace's among them, are not followed
// by argument-dependent lookup ([basic.lookup.argdep]/4: "DoesBufferHasZeroVector" of an
// unnamed namespace in another file of the unity file is not found for a TArray argument).
void linked_scopes(const Parser* p, u32 scope, u32* out, u32* count, u32 cap, bool inline_only) {
    for (u32 i = 0; i < *count; ++i) {
        if (out[i] == scope) return;
    }
    if (*count == cap) return;
    out[(*count)++] = scope;
    for (u32 l = p->scopes.data[scope].first_link; l != 0; l = p->links.data[l].next) {
        u32 linked = p->links.data[l].scope;
        if (p->scopes.data[linked].kind != ScopeKind::Namespace) continue;
        u32 owner = p->scopes.data[linked].owner;
        // (Its own: one that a using-directive names, "using namespace std::literals;", is not.)
        if (inline_only && (p->scopes.data[linked].parent != scope || owner == 0 || !(p->decls.data[owner].flags & kDeclInline))) continue;
        linked_scopes(p, linked, out, count, cap, inline_only);
    }
}

// The scope of the namespace a name is qualified with, "foo" for the name at `name_tok` in
// "foo::f" (through a namespace alias), 0 if it is not qualified by a namespace.
static u32 qualifier_scope(Sema* s, u32 name_tok) {
    const Parser* p = s->p;
    if (name_tok < 2 || !tok_is(s, name_tok - 1, Tok::ColonColon)) return 0;
    u32 d = p->tok_ref.data[name_tok - 2];
    // ("::f": the global one. Not "T::f", "A<int>::f", "decltype(x)::f" or "__super::f"; "(int)::f(1)" and "a > ::f(1)" are not told from those.) (The global scope is the first.)
    const PpToken& before = p->toks.data[name_tok - 2];
    if (d == 0 && (before.kind != Tok::Identifier || (kw_at(s, name_tok - 2) != Kw::none && kw_at(s, name_tok - 2) != Kw::super)) && before.kind != Tok::RParen &&
        before.kind != Tok::Greater && before.kind != Tok::GreaterGreater) {
        return 1;
    }
    for (u32 steps = 0; d != 0 && steps < 4 && p->decls.data[d].kind == DeclKind::NamespaceAlias; ++steps) d = p->decls.data[d].target;
    return d != 0 && p->decls.data[d].kind == DeclKind::Namespace ? p->decls.data[d].own_scope : 0;
}

// The latest declaration of `name` in namespace scope `scope` that is written before token `before` and is not a function
// declared only as a friend, 0 if there is none.
static u32 declared_there(const Parser* p, u32 scope, u32 name, u32 before) {
    const u32* found = p->names.find((u64{scope} << 32) | name);
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.tok >= before) continue;
        if ((d.flags & kDeclFriend) && (d.kind == DeclKind::Function || d.kind == DeclKind::FunctionTemplate)) continue;
        return x;
    }
    return 0;
}

// Qualified lookup of `name` in the namespace of scope `scope`, [namespace.qual]/2: the latest declaration in each namespace that
// has one, of the namespace and its inline namespaces, and only where none of them has, of those their using-directives name, each
// looked in the same way. Appended to `out`; `visited` are the namespaces looked in.
static void lookup_in_namespace(const Parser* p, u32 scope, u32 name, u32 before, u32* visited, u32* visited_count, u32* out, u32* count) {
    for (u32 i = 0; i < *visited_count; ++i) {
        if (visited[i] == scope) return;
    }
    const u32 from = *visited_count;
    linked_scopes(p, scope, visited, visited_count, kMostNamespaces, true);
    const u32 to = *visited_count;
    const u32 had = *count;
    for (u32 i = from; i < to && *count < kMostNamespaces; ++i) {
        if (u32 found = declared_there(p, visited[i], name, before)) out[(*count)++] = found;
    }
    if (*count != had) return;
    for (u32 i = from; i < to; ++i) {
        for (u32 l = p->scopes.data[visited[i]].first_link; l != 0; l = p->links.data[l].next) {
            const u32 linked = p->links.data[l].scope;
            if (p->scopes.data[linked].kind != ScopeKind::Namespace || p->links.data[l].tok >= before) continue;
            lookup_in_namespace(p, linked, name, before, visited, visited_count, out, count);
        }
    }
}

// The namespaces of an unqualified lookup as it goes outwards: those it has come to, and those using-directives further in name, which
// are as if declared in the nearest namespace around both ([namespace.udir]/2).
struct NamespaceLevels {
    u32 level[32];  // the scopes looked in at the present one
    u32 level_count;
    Entity later[32];  // `decl` a namespace's scope, `inst` the scope of the namespace its names are looked up in
    u32 later_count;
    bool blocks_seen;  // whether the using-directives of the function's blocks are among them
};
UC_ASSERT_PLAIN_DATA(NamespaceLevels);

// Adds namespace `scope`, named by a using-directive in namespace `from` or that itself, and those its using-directives and inline
// and unnamed namespaces bring in, as if each of those directives were written in `from` too ([namespace.udir]/4): to the present
// level what is inside `from`, to `later` the others. ("using namespace BlueprintDslTest;" in namespace Scope, beside Scope's
// unnamed namespace's PrintOf: BlueprintDslTest::PrintOf is as if global, hidden by the unnamed one's.) Not by a directive
// written after token `before`, unless that is 0.
static void add_namespace(const Parser* p, u32 from, u32 scope, NamespaceLevels* n, u32 before) {
    u32 around = from;
    for (; around != 0; around = p->scopes.data[around].parent) {
        u32 in = scope;
        while (in != 0 && in != around) in = p->scopes.data[in].parent;
        if (in == around) break;
    }
    if (around == from || around == 0) {
        for (u32 i = 0; i < n->level_count; ++i) {
            if (n->level[i] == scope) return;
        }
        if (n->level_count == 32) return;
        n->level[n->level_count++] = scope;
    } else {
        for (u32 i = 0; i < n->later_count; ++i) {
            if (n->later[i].decl == scope) return;
        }
        if (n->later_count == 32) return;
        n->later[n->later_count++] = Entity{scope, around};
    }
    for (u32 l = p->scopes.data[scope].first_link; l != 0; l = p->links.data[l].next) {
        const u32 linked = p->links.data[l].scope;
        if (p->scopes.data[linked].kind != ScopeKind::Namespace) continue;
        if (before != 0 && p->links.data[l].tok >= before) continue;
        add_namespace(p, from, linked, n, before);
    }
}

// The lookup comes to namespace `sc`: n->level is what is looked in there. `blocks` are the namespaces that using-directives in the
// function's blocks name.
static void next_level(const Parser* p, u32 sc, const u32* blocks, u32 block_count, NamespaceLevels* n, u32 before) {
    n->level_count = 0;
    add_namespace(p, sc, sc, n, before);
    for (u32 i = 0; i < block_count && !n->blocks_seen; ++i) add_namespace(p, sc, blocks[i], n, before);
    n->blocks_seen = true;
    for (u32 i = 0; i < n->later_count; ++i) {
        if (n->later[i].inst != sc) continue;
        bool known = false;
        for (u32 k = 0; k < n->level_count && !known; ++k) known = n->level[k] == n->later[i].decl;
        if (!known && n->level_count < 32) n->level[n->level_count++] = n->later[i].decl;
    }
}

// The classes and namespaces argument-dependent lookup looks in for an argument of type `type`.
// (Eigen's expressions reach past 64 classes: a product of blocks of blocks, each with its
// chain of bases, and those of each template argument.)
constexpr u32 kMaxAssociated = 256;
struct Associated {
    Entity classes[kMaxAssociated];
    u32 defs[kMaxAssociated];      // their definitions, 0 for one that has none
    bool with_args[kMaxAssociated];  // whether its template arguments were associated too
    bool alone[kMaxAssociated];      // whether only the class itself is: found for its member enumeration
    u32 class_count;
    u32 scopes[64];
    u32 scope_count;
    bool unknown;
};

void associate_class(Sema* s, Associated* a, Entity cls, u32 depth, bool base);

// Whether the template arguments of class `cls`'s instance are its own: not a member class's of
// a class template's instance, whose instance is the one it is written in ("Outer<test::T>::Inner"
// has no argument of namespace test to find an operator in).
bool has_own_template_args(Sema* s, Entity cls) {
    const Parser* p = s->p;
    if (cls.inst == 0) return false;
    const Inst& in = s->insts.data[cls.inst];
    if (in.tmpl == 0 || p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate) return true;
    if (p->scopes.data[p->decls.data[cls.decl].scope].kind != ScopeKind::Class) return true;
    return tag_key(s, p->decls.data[in.tmpl].target) == tag_key(s, cls.decl);
}

// The innermost namespace around scope `sc`, with those inline in it, and where it is inline itself the one around it.
static void associate_namespace(const Parser* p, Associated* a, u32 sc) {
    while (sc > 1 && p->scopes.data[sc].kind != ScopeKind::Namespace) sc = p->scopes.data[sc].parent;
    while (sc != 0) {
        linked_scopes(p, sc, a->scopes, &a->scope_count, 64, true);
        const u32 owner = p->scopes.data[sc].owner;
        if (sc == 1 || owner == 0 || !(p->decls.data[owner].flags & kDeclInline)) break;
        sc = p->scopes.data[sc].parent;
    }
}

static void associate_alone(Sema* s, Associated* a, Entity cls);

// The class `owner` an enumeration or a template is a member of, in instance `inst`: that class alone ([basic.lookup.argdep]/3).
static void associate_member_of(Sema* s, Associated* a, u32 owner, u32 inst) {
    const Parser* p = s->p;
    if (inst == 0 && decl_is_dependent(s, owner)) return;
    Entity cls = Entity{tag_key(s, owner), inst};
    if (inst != 0) {
        // (A partial specialization's: the class is named by its template.)
        const Inst& in = s->insts.data[inst];
        if (in.tmpl != 0 && in.pattern == owner && p->decls.data[in.tmpl].kind == DeclKind::ClassTemplate) cls.decl = p->decls.data[in.tmpl].target;
    }
    associate_alone(s, a, cls);
}

// Class `cls`, which an enumeration, a class or a template that is associated is a member of: its own friends, not its bases' or its
// template arguments'.
static void associate_alone(Sema* s, Associated* a, Entity cls) {
    for (u32 i = 0; i < a->class_count; ++i) {
        if (a->classes[i].decl == cls.decl && a->classes[i].inst == cls.inst) return;
    }
    if (a->class_count == kMaxAssociated) {
        a->unknown = true;
        return;
    }
    u32 env = 0;
    u32 def = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) def = 0;
    a->classes[a->class_count] = cls;
    a->defs[a->class_count] = def;
    a->alone[a->class_count] = true;
    a->with_args[a->class_count++] = false;
}

void associate_type(Sema* s, Associated* a, QualType type, u32 depth) {
    if (type == 0 || depth > 64) return;
    const Parser* p = s->p;
    const Type c = canonical_type(s, type);
    switch (c.kind) {
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: case TypeKind::Array:
        case TypeKind::Vector: case TypeKind::Complex:  // (a vector or a complex number: nothing is associated)
            associate_type(s, a, c.a, depth + 1);
            break;
        case TypeKind::MemberPointer:
            associate_type(s, a, c.a, depth + 1);
            associate_type(s, a, c.b, depth + 1);
            break;
        case TypeKind::Function:
            associate_type(s, a, c.a, depth + 1);
            for (u32 i = 0; i < c.c; ++i) associate_type(s, a, s->type_lists.data[c.b + i], depth + 1);
            break;
        case TypeKind::Record: associate_class(s, a, Entity{c.a, c.d}, depth + 1, false); break;
        case TypeKind::Enum: {
            u32 sc = p->decls.data[c.a].scope;
            // An enum in a class: the class is associated, and its namespace with it.
            if (p->scopes.data[sc].kind == ScopeKind::Class && p->scopes.data[sc].owner != 0) associate_member_of(s, a, p->scopes.data[sc].owner, c.d);
            associate_namespace(p, a, sc);
            break;
        }
        case TypeKind::Builtin: break;
        case TypeKind::Closure: {
            // The innermost namespace around the lambda's class: the function or variable it is
            // written in tells where that is. (One whose place is not known adds none.)
            const u64* fn = s->lambda_functions.find(c.a);
            u32 written_in = fn != nullptr ? static_cast<u32>(*fn & 0xFFFFFFFFu) : 0;
            if (written_in == 0) {
                // (One in a template's parameters, "template <char C = f([] {})>": from the scope its captures are in.)
                for (u32 scope = 1; scope < p->scopes.count; ++scope) {
                    const u32* lambda = p->lambda_scopes.find(scope);
                    if (lambda == nullptr || *lambda != c.a) continue;
                    associate_namespace(p, a, scope);
                    break;
                }
                break;
            }
            u32 sc = p->decls.data[written_in].scope;
            associate_namespace(p, a, sc);
            break;
        }
        default: a->unknown = true; break;
    }
}

// A template given as an argument: its namespace, and the class it is a member of alone.
static void associate_template(Sema* s, Associated* a, const TArg& arg) {
    const Parser* p = s->p;
    const u32 scope = p->decls.data[static_cast<u32>(arg.value)].scope;
    const u32 inst = static_cast<u32>(arg.value >> 32);
    associate_namespace(p, a, scope);
    if (p->scopes.data[scope].kind == ScopeKind::Class && p->scopes.data[scope].owner != 0) associate_member_of(s, a, p->scopes.data[scope].owner, inst);
}

// The arguments of a template's specialization: the types and templates among them, with what is associated
// with each.
void associate_template_args(Sema* s, Associated* a, u32 inst, u32 depth) {
    const Inst& in = s->insts.data[inst];
    for (u32 i = 0; i < in.arg_count; ++i) {
        const TArg& arg = s->targs.data[in.first_arg + i];
        if (arg.kind == ArgKind::Type) {
            associate_type(s, a, arg.type, depth + 1);
        } else if (arg.kind == ArgKind::Template) {
            associate_template(s, a, arg);
        } else if (arg.kind == ArgKind::Pack) {
            for (u32 k = 0; k < pack_count(arg); ++k) {
                const TArg& element = s->targs.data[pack_first(arg) + k];
                if (element.kind == ArgKind::Type) associate_type(s, a, element.type, depth + 1);
                if (element.kind == ArgKind::Template) associate_template(s, a, element);
            }
        }
    }
}

// The class that `cls`, defined at `def`, is a member of, alone ([basic.lookup.argdep]/3.2).
static void associate_outer_class(Sema* s, Associated* a, Entity cls, u32 def) {
    const Parser* p = s->p;
    const u32 outer = p->decls.data[def].scope;
    // (Of a member class template's instance too, where the class around it is no template:
    // "TRewritable<uint32>" in FOodleNetworkArchiveBase, whose friend operator<< it finds.)
    if (p->scopes.data[outer].kind == ScopeKind::Class && p->scopes.data[outer].owner != 0 &&
        (cls.inst == 0 || !(p->decls.data[p->scopes.data[outer].owner].flags & (kDeclTemplated | kDeclSpecialization))) &&
        !decl_is_dependent(s, p->scopes.data[outer].owner)) {
        associate_alone(s, a, Entity{tag_key(s, p->scopes.data[outer].owner), 0});
    }
    // (A class written inside a class template, in an instance of it: that instance, not its template arguments: those are associated with the class
    // that is a specialization itself, "ranges::filter_view<test::R>::_Iterator" finds nothing in
    // namespace test.)
    if (p->scopes.data[outer].kind == ScopeKind::Class && p->scopes.data[outer].owner != 0 && cls.inst != 0) {
        const Inst& in = s->insts.data[cls.inst];
        u32 owner = p->scopes.data[outer].owner;
        if (in.tmpl != 0 && p->decls.data[in.tmpl].kind == DeclKind::ClassTemplate && (in.pattern == owner || tag_key(s, p->decls.data[in.tmpl].target) == tag_key(s, owner))) {
            associate_alone(s, a, Entity{p->decls.data[in.tmpl].target, cls.inst});
        }
    }
}

// `base`: the class is associated as a base of another, which brings in neither its template
// arguments nor the class it is a member of (a friend of Weak<Ext> is not found for a class
// deriving from SetBase<Sel, Weak<Ext>>, Sequencer's FOutlinerSelection).
void associate_class(Sema* s, Associated* a, Entity cls, u32 depth, bool base) {
    const Parser* p = s->p;
    u32 slot = a->class_count;
    for (u32 i = 0; i < a->class_count; ++i) {
        if (a->classes[i].decl != cls.decl || a->classes[i].inst != cls.inst) continue;
        if (a->alone[i]) {
            // (Found first for its enumeration: what comes with the class itself is still to be found.)
            slot = i;
            break;
        }
        // (Found first as a base, and now as the type of an argument: its arguments too, and the class it is a member of.)
        if (!base && !a->with_args[i] && depth <= 64) {
            a->with_args[i] = true;
            if (has_own_template_args(s, cls)) associate_template_args(s, a, cls.inst, depth);
            if (a->defs[i] != 0) associate_outer_class(s, a, cls, a->defs[i]);
        }
        return;
    }
    if (slot == kMaxAssociated || depth > 64) {
        a->unknown = true;
        return;
    }
    if (slot == a->class_count) ++a->class_count;
    a->classes[slot] = cls;
    a->defs[slot] = 0;
    a->alone[slot] = false;
    a->with_args[slot] = !base;
    // Its namespace: the innermost one around it, with those inline in it or it is inline in.
    associate_namespace(p, a, p->decls.data[cls.decl].scope);
    // The arguments of a template's specialization.
    if (!base && has_own_template_args(s, cls)) associate_template_args(s, a, cls.inst, depth);
    // Its bases.
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) {
        if (why != Why::Incomplete) a->unknown = true;
        return;
    }
    a->defs[slot] = def;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why)) {
        a->unknown = true;
        return;
    }
    for (u32 i = 0; i < count; ++i) {
        BaseSpec b = bases[i];
        associate_class(s, a, Entity{b.decl, b.inst}, depth + 1, true);
    }
    if (!base) associate_outer_class(s, a, cls, def);
}

// Whether the block `u` is written in is still open at token `before`, after it. Each token is read once,
// however often it is asked: a directive outside any block would have the rest of the file read each time.
static bool using_reaches(Sema* s, BlockUsing* u, u32 before) {
    u32 tok = u->read_to != 0 ? u->read_to : s->p->decls.data[u->decl].tok;
    for (; tok < before && u->closed == 0; ++tok) {
        if (tok_is(s, tok, Tok::LBrace)) ++u->depth;
        if (!tok_is(s, tok, Tok::RBrace)) continue;
        if (u->depth == 0) u->closed = tok;
        else --u->depth;
    }
    u->read_to = tok;
    return u->closed == 0 || u->closed >= before;
}

// The functions named `name` that are not members: those unqualified lookup finds from
// function `from` (the nearest namespace around it that declares the name, classes being
// passed over as the rule for operators has it), and those in the namespaces of the arguments.
// The namespaces using-directives in function `from`'s body name, written before token
// `before` in a block that is still open there, appended to `out`: how many. None where the
// call's token is not known.
static u32 block_directives(Sema* s, u32 from, u32 before, u32* out, u32 cap) {
    const Parser* p = s->p;
    if (s->local_directives == 0) {
        // (The prefix's are listed in its image. One outside every block reaches to the end of the file, or of its namespace:
        // lookup in the namespaces follows it, and what comes after it is not read here to find where it ends.)
        for (u32 x : p->look_directives) {
            if (p->decls.data[x].flags & kDeclLocal) s->using_directives.push(BlockUsing{x, 0, 0, 0});
        }
        for (u32 x = max_of(p->looked_over, 1u); x < p->decls.count; ++x) {
            if (p->decls.data[x].kind == DeclKind::UsingDirective && (p->decls.data[x].flags & kDeclLocal)) s->using_directives.push(BlockUsing{x, 0, 0, 0});
        }
        s->local_directives = s->using_directives.count != 0 ? 2 : 1;
    }
    if (s->local_directives != 2 || from == 0 || before == 0) return 0;
    u32 count = 0;
    // (Few, where `from` may have the whole translation unit's declarations.)
    for (u32 i = 0; i < s->using_directives.count && count < cap; ++i) {
        const Decl& d = p->decls.data[s->using_directives.data[i].decl];
        // (Not asked whose body it is in, a lambda's in the function or its own: the block it is written in tells where it reaches.)
        if (d.target == 0 || d.tok >= before) continue;
        if (using_reaches(s, &s->using_directives.data[i], before)) out[count++] = d.target;
    }
    return count;
}

// Whether block-scope function declaration `fn` declares a function a namespace around it declares, before token `limit` unless that is 0.
static bool redeclares_namespace_function(Sema* s, u32 fn, u32 limit) {
    const Parser* p = s->p;
    const QualType type = decl_type(s, fn, 0);
    u32 scope = p->decls.data[fn].scope;
    while (scope != 0) {
        if (p->scopes.data[scope].kind == ScopeKind::Namespace) {
            const u32* found = p->names.find((u64{scope} << 32) | p->decls.data[fn].name);
            for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
                if (x == fn || p->decls.data[x].kind != DeclKind::Function || p->decls.data[x].scope != scope || (limit != 0 && p->decls.data[x].tok >= limit)) continue;
                const QualType other = decl_type(s, x, 0);
                if (type != 0 && other != 0 && canonical(s, other) == canonical(s, type)) return true;
            }
        }
        scope = p->scopes.data[scope].parent;
    }
    return false;
}

// The declarations named by the using-declarations of operator `name` written in function `from`'s
// body before token `before`, in a block still open there ("using N::operator<<; os << value;"),
// appended to `out`: how many. (`limit`: the namespaces' declarations looked at are those before it, all if it is 0.)
static u32 block_operator_usings(Sema* s, u32 from, u32 before, u32 limit, u32 name, Str suffix, u32* out, u32 cap) {
    const Parser* p = s->p;
    if (s->local_operator_usings == 0) {
        s->local_operator_usings = 1;
        for (u32 x = 1; x < p->decls.count; ++x) {
            const Decl& d = p->decls.data[x];
            // (And the operator functions declared in a body, "extern void operator!(T);".)
            const bool declared = d.kind == DeclKind::Function && d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::Function;
            if ((!declared && (d.kind != DeclKind::UsingDecl || !(d.flags & kDeclLocal) || d.target == 0)) || d.name < kNameSpecial) continue;
            s->operator_usings.push(BlockUsing{x, 0, 0, 0});
            s->local_operator_usings = 2;
        }
    }
    if (s->local_operator_usings != 2 || from == 0 || before == 0 || name < kNameSpecial) return 0;
    u32 count = 0;
    for (u32 i = 0; i < s->operator_usings.count && count < cap; ++i) {
        const Decl& d = p->decls.data[s->operator_usings.data[i].decl];
        if (d.name != name || d.tok >= before) continue;
        if (suffix.len != 0 && !has_literal_suffix(s, s->operator_usings.data[i].decl, suffix)) continue;
        if (!using_reaches(s, &s->operator_usings.data[i], before)) continue;
        if (d.kind != DeclKind::Function) {
            // (One that names another using-declaration, "using io::operator<<;" where "io" has "using out::operator<<;".)
            u32 named = d.target;
            for (u32 steps = 0; steps < 8 && p->decls.data[named].kind == DeclKind::UsingDecl && p->decls.data[named].target != 0; ++steps) named = p->decls.data[named].target;
            out[count++] = named;
        } else if (!redeclares_namespace_function(s, s->operator_usings.data[i].decl, limit)) {
            out[count++] = s->operator_usings.data[i].decl;
        }
    }
    return count;
}

// Notes how late the candidates from `first` on are declared (Set::latest). `far`: in a namespace that is none of the arguments'.
static void note_latest(Set* set, u32 first, bool far) {
    const Parser* p = set->s->p;
    for (u32 i = first; i < set->list.count; ++i) {
        const Candidate& c = set->list.data[i];
        const u32 decl = c.tmpl != 0 ? c.tmpl : c.decl;
        const u32 tok = decl != 0 ? p->decls.data[decl].tok : 0;
        if (tok > set->latest) set->latest = tok;
        if (far && tok > set->latest_far) set->latest_far = tok;
    }
}

void add_nonmember_candidates(Set* set, u32 from, u32 name, const Expr* args, u32 argc, bool reversed) {
    Sema* s = set->s;
    const Parser* p = s->p;
    // (On the scratch arena: too big for the stack the evaluator's calls nest on. Its arrays
    // are filled as they are counted.)
    Temp temp = temp_begin(&s->scratch);
    const Candidate* const list = set->list.data;
    Associated& assoc = *push_struct<Associated>(&s->scratch);
    assoc.class_count = 0;
    assoc.scope_count = 0;
    assoc.unknown = false;
    for (u32 i = 0; i < argc && !set->no_adl; ++i) associate_type(s, &assoc, args[i].type, 0);
    // (An overloaded name given as an argument brings in the namespaces of every function it names.)
    for (u32 i = 0; i < s->adl_extra_count && !set->no_adl; ++i) associate_type(s, &assoc, s->adl_extra[i], 0);
    s->adl_extra_count = 0;
    if (assoc.unknown) set->overflow = true;
    set->friend_classes = assoc.classes;
    u32 seen[96] = {};
    u32 seen_count = 0;
    u32 local[16] = {};
    u32 local_count = block_directives(s, from, set->before != 0 ? set->before : set->directives_at, local, 16);
    // Unqualified lookup: of what is declared before the call, where that is known.
    set->phase = set->before != 0 ? 1 : 0;
    // (For an instance's calls too: only their arguments' namespaces are looked in where it is made, [temp.dep.candidate].)
    const u32 limit = set->until;
    NamespaceLevels levels = {};
    // A using-declaration of the operator in the function's body: unqualified lookup finds what it
    // names in the block and goes no further, so the namespaces' own declarations are hidden.
    u32 named[8] = {};
    u32 named_count = block_operator_usings(s, from, set->before != 0 ? set->before : set->directives_at, limit, name, set->suffix, named, 8);
    // (Or of a function called by its name: all those of that block.)
    if (named_count == 0 && set->block_using != 0) {
        add_scope_candidates(set, set->block_using, 0, nullptr, args, argc, reversed, false, assoc.defs, assoc.class_count);
    }
    for (u32 i = 0; i < named_count; ++i) {
        if (p->decls.data[named[i]].kind == DeclKind::UsingDecl) continue;
        add_scope_candidates(set, named[i], 0, nullptr, args, argc, reversed, false, assoc.defs, assoc.class_count);
    }
    // (From a namespace itself, for what is written in it outside every function, a static_assert's condition: its own scope.)
    const bool in_namespace = from != 0 && (from == p->global_decl || p->decls.data[from].kind == DeclKind::Namespace);
    const u32 innermost = in_namespace ? p->decls.data[from].own_scope : from != 0 ? p->decls.data[from].scope : 0;
    for (u32 sc = named_count == 0 && set->block_using == 0 ? innermost : 0; sc != 0; sc = p->scopes.data[sc].parent) {
        if (p->scopes.data[sc].kind != ScopeKind::Namespace) continue;
        next_level(p, sc, local, local_count, &levels, limit);
        bool any = false;
        u32 earliest = 0;
        for (u32 i = 0; i < levels.level_count; ++i) {
            const u32* found = p->names.find((u64{levels.level[i]} << 32) | name);
            if (found == nullptr || *found == 0) continue;
            const u32 before = set->visible;
            const u32 added = set->list.count;
            add_scope_candidates(set, *found, 0, nullptr, args, argc, reversed, false, assoc.defs, assoc.class_count);
            if (set->visible != before) any = true;
            if (seen_count < 96) seen[seen_count++] = levels.level[i];
            if (set->before != 0) continue;
            bool far = true;
            for (u32 k = 0; k < assoc.scope_count && far; ++k) far = assoc.scopes[k] != levels.level[i];
            note_latest(set, added, far);
            for (u32 x = set->visible != before && p->scopes.data[sc].parent != 0 ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
                const Decl& d = p->decls.data[x];
                if (d.scope == levels.level[i] && !(d.flags & kDeclFriend) && (earliest == 0 || d.tok < earliest)) earliest = d.tok;
            }
        }
        if (any) {
            // (Before the first of these, lookup goes on to the namespaces around this one.)
            if (earliest > set->latest) set->latest = earliest;
            if (earliest > set->latest_far) set->latest_far = earliest;
            break;
        }
    }
    // The arguments' namespaces: for a call in a template's instance, all that is declared in
    // them, since the instance is made after the template is written.
    for (u32 i = 0; i < assoc.scope_count; ++i) {
        bool done = false;
        for (u32 k = 0; k < seen_count; ++k) done = done || seen[k] == assoc.scopes[i];
        if (done && !(set->before != 0 && set->adl_all)) continue;
        // One looked in already: what the limit left out.
        set->phase = done ? 2 : set->before != 0 && !set->adl_all ? 1 : 0;
        const u32* found = p->names.find((u64{assoc.scopes[i]} << 32) | name);
        if (found == nullptr || *found == 0) continue;
        const u32 added = set->list.count;
        add_scope_candidates(set, *found, 0, nullptr, args, argc, reversed, false, assoc.defs, assoc.class_count);
        if (set->before == 0) note_latest(set, added, false);
        if (!done && seen_count < 96) seen[seen_count++] = assoc.scopes[i];
    }
    set->phase = 0;
    set->friend_classes = nullptr;
    // (Not where the list of candidates grew: it is above `temp` then, and lives until the caller is done with the set.)
    if (set->list.data == list) temp_end(temp);
}

// The members named `name` of the class `object` is.
void add_member_candidates(Set* set, u32 name, const Expr* object, const Expr* args, u32 argc, bool reversed) {
    Sema* s = set->s;
    const Type c = canonical_type(s, object->type);
    if (c.kind != TypeKind::Record) return;
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    Found r = lookup_in_class(s, c.a, c.d, name, &found, &inst, &why, 0);
    if (r == Found::Unknown) set->overflow = true;
    if (r != Found::Yes) return;
    // (A base's operator== is hidden by the one that a defaulted operator<=> gives the class, or a base nearer to it.)
    if (name == kNameOperatorTok + static_cast<u32>(Tok::EqualEqual) && tag_key(s, class_around(s, found)) != tag_key(s, c.a) && base_given_equality(s, object->type, 1) != 0) return;
    add_scope_candidates(set, found, inst, object, args, argc, reversed, true, nullptr, 0);
}

// Adds each operator<=> `x` of the class `def` (in `env`) that is defaulted and so gives the class an operator== ([class.compare.default]/4):
// the members, or the friends. It has the operator<=>'s parameters, and is a bool.
static void add_given_of_class(Set* set, u32 def, u32 env, bool friends, const Expr* operands, bool reversed) {
    const Parser* p = set->s->p;
    u32 scope = p->decls.data[def].own_scope;
    // (A friend is declared in the namespace around the class.)
    while (friends && scope != 0 && p->scopes.data[scope].kind != ScopeKind::Namespace) scope = p->scopes.data[scope].parent;
    const u32* three = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Spaceship)));
    for (u32 x = three != nullptr ? *three : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function || ((d.flags & kDeclFriend) != 0) != friends || (friends && class_around(set->s, x) != def)) continue;
        const DeclSyntax* sx = syntax_or_null(set->s, x);
        if (sx == nullptr || (sx->extra & (kSyntaxDefaulted | kSyntaxDeleted)) != kSyntaxDefaulted || declares_equality(set->s, def)) continue;
        // (A friend of a class that both operands are of or have for a base: once.)
        bool have = false;
        for (const Candidate& c : set->list) have = have || (c.decl == x && c.inst == env && c.reversed == reversed);
        if (have) continue;
        const u32 before = set->list.count;
        add_candidate(set, x, env, friends ? nullptr : operands, friends ? operands : operands + 1, friends ? 2 : 1, reversed);
        for (u32 i = before; i < set->list.count; ++i) set->list.data[i].result = type_builtin(set->s, Builtin::Bool);
    }
}

// The friends of the class `type` and of its bases that add_given_of_class adds.
static void add_given_friends(Set* set, QualType type, const Expr* operands, bool reversed, u32 depth) {
    Sema* s = set->s;
    const Type c = canonical_type(s, type);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > 16 || c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why) || def == 0) return;
    add_given_of_class(set, def, env, true, operands, reversed);
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    for (u32 i = 0; class_bases(s, def, env, &bases, &count, &why) && i < count; ++i) {  // (read again: asking may move the list)
        if (bases[i].decl != 0) add_given_friends(set, type_record(s, bases[i].decl, bases[i].inst), operands, reversed, depth + 1);
    }
}

// The operator== functions that a defaulted operator<=> gives the operands' classes, for "operands[0] == operands[1]".
static void add_given_equality(Set* set, const Expr* operands, bool reversed) {
    Sema* s = set->s;
    const QualType member = canonical_type(s, operands[0].type).kind == TypeKind::Record ? base_given_equality(s, canonical(s, operands[0].type) & ~kQualMask, 1) : 0;
    if (member != 0) {
        const Type c = canonical_type(s, member);
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        if (class_pattern(s, c.a, c.d, &def, &env, &why) && def != 0) add_given_of_class(set, def, env, false, operands, reversed);
    }
    const QualType left = canonical(s, operands[0].type) & ~kQualMask;
    const QualType right = canonical(s, operands[1].type) & ~kQualMask;
    add_given_friends(set, left, operands, reversed, 0);
    if (right != left) add_given_friends(set, right, operands, reversed, 0);
}

// Of two function templates that take the arguments alike: -1 where `b` ends in a pack that `a` has no parameter for, 1 the other way,
// "f(T)" and "f(T, X...)", [temp.deduct.partial]/11. 0 where neither does, or one is not deduced from the other.
static int pack_order(Sema* s, const Candidate& a, const Candidate& b) {
    const bool a_pack = function_ends_in_pack(s, a.tmpl);
    if (a_pack == function_ends_in_pack(s, b.tmpl)) return 0;
    const u32 a_fn = s->p->decls.data[a.tmpl].target;
    const u32 b_fn = s->p->decls.data[b.tmpl].target;
    if (a_fn != 0 && b_fn != 0) {
        const u32 a_count = canonical_type(s, decl_type_written(s, a_fn)).c;
        const u32 b_count = canonical_type(s, decl_type_written(s, b_fn)).c;
        if (a_pack ? a_count <= b_count : b_count <= a_count) return 0;
    }
    if (!function_templates_alike(s, a.tmpl, b.tmpl, a.conv_count - (a.has_object ? 1u : 0u), a.tmpl_owner, b.tmpl_owner)) return 0;
    return a_pack ? 1 : -1;
}

// The parameters of a function template's function, up to `cap`: how many.
static u32 template_params_of(Sema* s, u32 tmpl, u32* out, u32 cap) {
    const Parser* p = s->p;
    u32 fn = p->decls.data[tmpl].kind == DeclKind::FunctionTemplate ? p->decls.data[tmpl].target : tmpl;
    u32 count = 0;
    for (u32 c = fn != 0 ? p->decls.data[fn].first_child : 0; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::Param) continue;
        if (count == cap) return cap + 1;
        out[count++] = c;
    }
    return count;
}

// Whether two parameters are written alike, their names aside.
static bool params_written_alike(Sema* s, u32 x, u32 y) {
    const DeclSyntax* sx = syntax_or_null(s, x);
    const DeclSyntax* sy = syntax_or_null(s, y);
    if (sx == nullptr || sy == nullptr || (s->p->decls.data[x].flags & kDeclPack) || (s->p->decls.data[y].flags & kDeclPack)) return false;
    u32 tx[64] = {};
    u32 ty[64] = {};
    u32 nx = 0;
    u32 ny = 0;
    auto list = [&](const DeclSyntax* sd, u32 name_tok, u32* out, u32* n) {
        for (u32 t = sd->spec_first; t < sd->spec_end && *n < 64; ++t) out[(*n)++] = t;
        for (u32 t = sd->decl_first; t < sd->decl_end && *n < 64; ++t) {
            if (t != name_tok) out[(*n)++] = t;
        }
        return *n < 64;
    };
    if (!list(sx, s->p->decls.data[x].name != 0 ? s->p->decls.data[x].tok : 0, tx, &nx) || !list(sy, s->p->decls.data[y].name != 0 ? s->p->decls.data[y].tok : 0, ty, &ny) || nx != ny || nx == 0) {
        return false;
    }
    for (u32 i = 0; i < nx; ++i) {
        const PpToken& a = tok_at(s, tx[i]);
        const PpToken& b = tok_at(s, ty[i]);
        if (a.kind != b.kind) return false;
        if (a.kind == Tok::Identifier && a.ident != b.ident) return false;
        if (a.kind != Tok::Identifier && is_ident(a) != is_ident(b)) return false;
        if (a.kind == Tok::Number) return false;  // (a value written in the type: not compared)
    }
    return true;
}

// A member template of a class template's instance and a friend template defined in that class,
// one taken with the operands swapped ("o == a" read as "a == o") and the other as written:
// whether the friend's parameters are the member's, written alike, with the class itself after
// them as the object ("friend bool operator==(Arr<T, A>&, const Obs&)" beside
// "bool operator==(Arr<T, A>&) const"). Then neither is more specialized than the other
// ([temp.func.order]/3), and the one as written is the better ([over.match.best]/2.8).
static bool member_mirrors_friend(Sema* s, const Candidate& member, const Candidate& other) {
    if (member.reversed == other.reversed || !member.has_object || other.has_object || !member.tmpl_of_instance || !other.tmpl_of_instance) return false;
    if (member.tmpl_owner == 0 || member.tmpl_owner != other.tmpl_owner) return false;
    u32 mp[2] = {};
    u32 fp[3] = {};
    if (template_params_of(s, member.tmpl, mp, 1) != 1 || template_params_of(s, other.tmpl, fp, 2) != 2) return false;
    // (Swapped, the one or the other, the member's object is the friend's second operand.)
    if (!params_written_alike(s, mp[0], fp[0])) return false;
    QualType object = decl_type(s, fp[1], member.tmpl_owner);
    if (object == 0 || is_unresolved(s, object)) return false;
    const Type rt = canonical_type(s, object);
    if (rt.kind != TypeKind::LValueRef || !(qt_quals(canonical(s, rt.a)) & kQualConst)) return false;
    const Type cls = canonical_type(s, rt.a);
    return cls.kind == TypeKind::Record && cls.d == member.tmpl_owner;
}

// Whether two instances are of one template with the same arguments: a member template's
// instance deduced once for the operator as written and once for it swapped.
static bool same_instance(const Sema* s, u32 x, u32 y) {
    if (x == y) return true;
    if (x == 0 || y == 0) return false;
    const Inst& a = s->insts.data[x];
    const Inst& b = s->insts.data[y];
    if (a.tmpl != b.tmpl || a.parent != b.parent || a.bind_count != b.bind_count || a.bind_count == 0 || a.pattern != b.pattern) return false;
    for (u32 i = 0; i < a.bind_count; ++i) {
        const TArg& p = s->targs.data[a.first_bind + i];
        const TArg& q = s->targs.data[b.first_bind + i];
        if (p.kind != q.kind || p.reserved != q.reserved || p.type != q.type || p.value != q.value) return false;
    }
    return true;
}

// Whether two functions that are not templates take alike parameters, and, as members, are
// alike in const and volatile: what they return aside.
static bool same_params(Sema* s, const Candidate& a, const Candidate& b) {
    const Parser* p = s->p;
    if (p->decls.data[a.decl].scope != p->decls.data[b.decl].scope) return false;
    QualType at = expr_decl_type(s, a.decl, a.inst);
    QualType bt = expr_decl_type(s, b.decl, b.inst);
    if (at == 0 || bt == 0) return false;
    const Type fa = canonical_type(s, at);
    const Type fb = canonical_type(s, bt);
    if (fa.kind != TypeKind::Function || fb.kind != TypeKind::Function || fa.c != fb.c) return false;
    // (clang takes "g(T) requires C" and "g(T) &&" for two of one object parameter, and does not compare that of a static one.)
    const bool one_is_static = has_specifier(s, a.decl, Kw::static_) || has_specifier(s, b.decl, Kw::static_);
    const u32 quals = (one_is_static ? 0u : u32{kTypeConst | kTypeVolatile}) | kTypeVariadic;
    if ((fa.flags & quals) != (fb.flags & quals)) return false;
    for (u32 i = 0; i < fa.c; ++i) {
        QualType x = s->type_lists.data[fa.b + i];
        QualType y = s->type_lists.data[fb.b + i];
        if (is_unresolved(s, x) || canonical(s, x) != canonical(s, y)) return false;
    }
    return true;
}

// Of two constructors a class has, one of them inherited through the class (or base) the other is of: that other one,
// where neither is better by the arguments, [over.match.best]/2. (The standard asks for parameters of the same types too,
// which clang does not look at.) -1 if `a`, 1 if `b`, 0 if neither.
static bool better_crosswise(Sema* s, const Candidate& a, const Candidate& b);
static int inheriting_constructor_order(Sema* s, const Candidate& a, const Candidate& b) {
    const Parser* p = s->p;
    if (a.decl == 0 || b.decl == 0 || a.conv_count != b.conv_count || p->decls.data[a.decl].name != kNameConstructor || p->decls.data[b.decl].name != kNameConstructor) return 0;
    const Entity ac = class_as_named(s, p->scopes.data[p->decls.data[a.decl].scope].owner, a.tmpl != 0 ? a.tmpl_owner : a.inst);
    const Entity bc = class_as_named(s, p->scopes.data[p->decls.data[b.decl].scope].owner, b.tmpl != 0 ? b.tmpl_owner : b.inst);
    if (ac.decl == bc.decl && ac.inst == bc.inst) return 0;
    bool is_base = false;
    Why why = Why::None;
    if (is_base_of(s, bc, ac, &is_base, &why, 0) && is_base) return -1;
    if (is_base_of(s, ac, bc, &is_base, &why, 0) && is_base) return 1;
    return 0;
}

static int compare_candidates_as_functions(Sema* s, const Candidate& a, const Candidate& b);

static bool named_at(Sema* s, u32 tok, const char* text) {
    const PpToken& t = tok_at(s, tok);
    return t.kind == Tok::Identifier && str_eq(ident_text(s, t.ident), str_from_cstr(text));
}

// Whether a parameter of the function `decl` is written with GNU's "__attribute__((pass_object_size(N)))".
static bool passes_object_size(Sema* s, u32 decl) {
    StrId word = {};
    // (Hardly any file has the word at all.)
    if (!strtab_find(&s->p->pp->session->idents, str_lit("pass_object_size"), &word) && !strtab_find(&s->p->pp->session->idents, str_lit("__pass_object_size__"), &word)) return false;
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    for (u32 tok = sx->decl_first; tok < sx->decl_end; ++tok) {
        if (named_at(s, tok, "pass_object_size") || named_at(s, tok, "__pass_object_size__")) return true;
    }
    return false;
}

// Whether two functions that are not templates take alike parameters after the object, one of them
// declared with an explicit object ("int f(this S&) requires C" beside "static int f()" or the
// member "int f() &"): the object, however it is written, is not a parameter to compare.
static bool same_params_after_object(Sema* s, const Candidate& a, const Candidate& b) {
    const Parser* p = s->p;
    if (p->decls.data[a.decl].scope != p->decls.data[b.decl].scope) return false;
    QualType at = expr_decl_type(s, a.decl, a.inst);
    QualType bt = expr_decl_type(s, b.decl, b.inst);
    if (at == 0 || bt == 0) return false;
    const Type fa = canonical_type(s, at);
    const Type fb = canonical_type(s, bt);
    if (fa.kind != TypeKind::Function || fb.kind != TypeKind::Function) return false;
    u32 skip_a = has_explicit_object_param(p, a.decl) ? 1u : 0u;
    u32 skip_b = has_explicit_object_param(p, b.decl) ? 1u : 0u;
    if (fa.c < skip_a || fb.c < skip_b || fa.c - skip_a != fb.c - skip_b) return false;
    for (u32 i = 0; i + skip_a < fa.c; ++i) {
        QualType x = s->type_lists.data[fa.b + skip_a + i];
        QualType y = s->type_lists.data[fb.b + skip_b + i];
        if (is_unresolved(s, x) || canonical(s, x) != canonical(s, y)) return false;
    }
    return true;
}

static bool converted_alike(const Candidate& a, const Candidate& b);
static bool made_apart(Sema* s, const Candidate& a, u32 i, const Candidate& b, u32 j);
static QualType converted_to(Sema* s, const Candidate& c, u32 i);

// compare_conv of two standard conversions of one rank, `i` of `a` and `j` of `b`: the qualifiers of what references are bound to tell only
// two references to one type apart, [over.ics.rank]/3.2.6 (not "const V&" and "B&" for an object derived from both, nor "int (&)[]" and
// "const int (&)[3]"), and those a pointer adds only two similar pointers, 3.2.1 and 3.2.5 (not "const V*" and "B*").
static int compare_standard(Sema* s, const Candidate& a, u32 i, const Conv& x, const Candidate& b, u32 j, const Conv& y) {
    // (What a list in braces makes: compare_conv.)
    const bool references = x.is_ref && y.is_ref && x.ref_quals != y.ref_quals && x.list_array_count == 0 && y.list_array_count == 0;
    const bool pointers = x.rank == Rank::Conversion && (x.qualifies != y.qualifies || (x.qualifies && x.pointee_quals != y.pointee_quals));
    if ((!references && !pointers) || x.implicit_object || y.implicit_object) return compare_conv(x, y);
    const QualType one = converted_to(s, a, i);
    const QualType other = converted_to(s, b, j);
    if (one == 0 || other == 0 || one == other || is_unresolved(s, one) || is_unresolved(s, other)) return compare_conv(x, y);
    Conv alike = y;
    if (references && without_quals(s, one, kQualMask) != without_quals(s, other, kQualMask)) alike.ref_quals = x.ref_quals;
    if (pointers && !similar_types(s, one, other)) {
        alike.qualifies = x.qualifies;
        alike.pointee_told = false;
    }
    return compare_conv(x, alike);
}

// How far the bases are that conversions `i` of `a` and `j` of `b` go to, made to tell which is better: the one derived from the other is
// the nearer, [over.ics.rank]/4.4, and two that are not derived from each other are as near, however many classes are between. (A class with
// a base twice, directly and through another, "struct D : B1, B2" with B2 : B1, has both one class up.)
static void compare_bases(Sema* s, const Candidate& a, u32 i, const Candidate& b, u32 j, u8* x_depth, u8* y_depth) {
    // (Of a list in braces that makes a std::initializer_list or an array: its elements are what is converted.)
    const auto converted = [s](const Candidate& c, u32 at) {
        const QualType whole = converted_to(s, c, at);
        if (whole == 0 || (!c.conv[at].to_initializer_list && c.conv[at].list_array_count == 0)) return whole;
        const Type array = canonical_type(s, whole);
        return array.kind == TypeKind::Array ? canonical(s, array.a) : std_list_element(s, whole);
    };
    const QualType one = converted(a, i);
    const QualType other = converted(b, j);
    if (one == 0 || other == 0 || one == other) return;
    Type of = canonical_type(s, one);
    Type to = canonical_type(s, other);
    if (of.kind != to.kind) return;
    // (To a pointer to a member, "int D::*", the class goes the other way: the base is the nearer.)
    const bool member = of.kind == TypeKind::MemberPointer;
    if (of.kind == TypeKind::Pointer || member) {
        of = canonical_type(s, member ? of.b : of.a);
        to = canonical_type(s, member ? to.b : to.a);
    }
    if (of.kind != TypeKind::Record || to.kind != TypeKind::Record || (of.a == to.a && of.d == to.d)) return;
    const int down = base_distance(s, Entity{of.a, of.d}, Entity{to.a, to.d}, 0);
    const int up = down == -1 ? base_distance(s, Entity{to.a, to.d}, Entity{of.a, of.d}, 0) : -1;
    if (down == -2 || up == -2) return;
    *x_depth = (member ? down : up) > 0 ? 2 : 1;
    *y_depth = (member ? up : down) > 0 ? 2 : 1;
}

// The same of `i` of `a` and `j` of `b` as they are, but for how near the bases are.
static int compare_standard(Sema* s, const Candidate& a, u32 i, const Candidate& b, u32 j) {
    if (a.conv[i].depth != 0 && b.conv[j].depth != 0 && !a.conv[i].implicit_object && !b.conv[j].implicit_object) {
        Conv x = a.conv[i];
        Conv y = b.conv[j];
        compare_bases(s, a, i, b, j, &x.depth, &y.depth);
        return compare_standard(s, a, i, x, b, j, y);
    }
    return compare_standard(s, a, i, a.conv[i], b, j, b.conv[j]);
}

// compare_conv of two conversions through functions, or of different ranks.
static int compare_through_function(Sema* s, const Candidate& a, u32 i, const Candidate& b, u32 j) {
    if (a.conv[i].rank == Rank::User && b.conv[j].rank == Rank::User && a.conv[i].user_fn != 0 && a.conv[i].user_fn == b.conv[j].user_fn &&
        a.conv[i].is_ref && b.conv[j].is_ref && a.conv[i].ref_quals != b.conv[j].ref_quals && a.conv[i].second_rank == b.conv[j].second_rank &&
        a.conv[i].second_depth == 0 && b.conv[j].second_depth == 0) {
        // (The qualifiers of what the references are to tell only two to one type apart, as in compare_standard.)
        const QualType one = converted_to(s, a, i);
        const QualType other = converted_to(s, b, j);
        Conv alike = b.conv[j];
        if (one != 0 && other != 0 && without_quals(s, one, kQualMask) != without_quals(s, other, kQualMask)) alike.ref_quals = a.conv[i].ref_quals;
        return compare_conv(a.conv[i], alike);
    }
    if (a.conv[i].rank != Rank::User || b.conv[j].rank != Rank::User || a.conv[i].second_depth == 0 || b.conv[j].second_depth == 0 || a.conv[i].user_fn != b.conv[j].user_fn) {
        return compare_conv(a.conv[i], b.conv[j]);
    }
    Conv x = a.conv[i];
    Conv y = b.conv[j];
    compare_bases(s, a, i, b, j, &x.second_depth, &y.second_depth);
    return compare_conv(x, y);
}

// compare_conv of conversion `i` of `a` and `j` of `b`: two that make objects by different functions are not told by how the references
// bind them, "f(A&&)" by a constructor of A beside "f(const B&)" by one of B.
static int compare_conversions(Sema* s, const Candidate& a, u32 i, const Candidate& b, u32 j) {
    const Conv& x = a.conv[i];
    const Conv& y = b.conv[j];
    const bool x_array = x.list_array_count != 0;
    if (x_array != (y.list_array_count != 0) && x.is_ref && y.is_ref && x.rref == y.rref && x.rank == y.rank && x.ref_quals != y.ref_quals &&
        (x.rank != Rank::Exact || (x_array ? y : x).ref_made)) {
        // (An array and one of its elements, "const int (&&)[3]" and "int&&" of "{e}", or both of "{}": as references to that element.)
        const QualType other = x_array ? converted_to(s, b, j) : converted_to(s, a, i);
        const QualType element = x_array ? x.list_element : y.list_element;
        if (other != 0 && element != 0 && without_quals(s, other, kQualMask) == without_quals(s, element, kQualMask)) {
            Conv left = x;
            Conv right = y;
            left.list_array_count = 0;
            right.list_array_count = 0;
            left.ref_made = right.ref_made;
            return compare_conv(left, right);
        }
    }
    const int order = x.rank == y.rank && x.rank <= Rank::Conversion ? compare_standard(s, a, i, b, j) : compare_through_function(s, a, i, b, j);
    if (x.rank == Rank::User && y.rank == Rank::User && x.to_initializer_list == y.to_initializer_list && x.user_fn != 0 && x.user_fn == y.user_fn &&
        x.user_fn != ~0u && s->p->decls.data[s->p->decls.data[x.user_fn].parent].kind == DeclKind::FunctionTemplate) {
        // (A template made for two types is two functions. A std::initializer_list a list makes comes first all the same.)
        const QualType one = converted_to(s, a, i);
        const QualType other = converted_to(s, b, j);
        if (one != 0 && other != 0 && one != other) return 0;
    }
    if (order != 0 && x.rank == Rank::User && y.rank == Rank::User && x.list_class == kListAggregate && y.list_class == kListAggregate && x.is_ref &&
        y.is_ref && x.rref == y.rref && !(x.list_array_count != 0 && y.list_array_count != 0 && x.list_element == y.list_element)) {
        // (Two aggregates one list makes, "const A&&" and "B&&" of "{1}". Two arrays of one element are told apart by their sizes.)
        const QualType one = converted_to(s, a, i);
        const QualType other = converted_to(s, b, j);
        if (one != 0 && other != 0 && without_quals(s, one, kQualMask) != without_quals(s, other, kQualMask)) return 0;
    }
    if (order == 0 || x.rank != Rank::User || y.rank != Rank::User || !x.is_ref || !y.is_ref || x.drops_const != y.drops_const || x.list_class != 0 || y.list_class != 0 ||
        x.to_initializer_list || y.to_initializer_list || (x.user_fn != 0 && x.user_fn == y.user_fn) || (x.from_closure && y.from_closure)) {
        return order;
    }
    if (made_apart(s, a, i, b, j)) return 0;
    return order;
}

// Of two conversion functions that take the object alike, which gives the better object for a class made from it: one of that class (void
// here), then one of the nearer of two classes derived from it, where the farther is derived from the nearer.
static int nearer_conversion(Sema* s, QualType a, QualType b) {
    const Type ac = canonical_type(s, a);
    const Type bc = canonical_type(s, b);
    if (ac.kind != TypeKind::Record || bc.kind != TypeKind::Record) return ac.kind != TypeKind::Record ? -1 : 1;
    if (base_distance(s, Entity{bc.a, bc.d}, Entity{ac.a, ac.d}, 0) > 0) return -1;
    return base_distance(s, Entity{ac.a, ac.d}, Entity{bc.a, bc.d}, 0) > 0 ? 1 : 0;
}

// How many parameters the order of two function templates is told by, where the call gives `given`. Clang compares one more of allocation and
// deallocation functions: "operator new(size_t, P*...)" is before "operator new(size_t, P...)" for "new T", as "f(size_t, P*...)" is not for "f(n)".
// 0 where one has a parameter there and the other has none, which leaves them unordered: "(size_t, T*)" and "(size_t, T, int = 0)".
static u32 compared_parameters(Sema* s, const Candidate& a, const Candidate& b, u32 given) {
    const u32 name = s->p->decls.data[a.tmpl].name;
    if (name < kNameOperatorNew || name > kNameOperatorDeleteArray) return given;
    bool ends[2] = {};
    bool packs[2] = {};
    for (u32 i = 0; i < 2; ++i) {
        const Candidate& c = i == 0 ? a : b;
        const QualType type = templated_type(s, c.tmpl, c.tmpl_owner);
        const Type f = type != 0 ? canonical_type(s, type) : Type{};
        if (f.kind != TypeKind::Function) return given;
        // (A pack that began before goes on there: "(size_t, W<P>...)" beside "(size_t, W<T>, P*...)" for one argument.)
        const bool goes_on = f.c != 0 && f.c <= given && type_of(s, canonical(s, s->type_lists.data[f.b + f.c - 1])).kind == TypeKind::PackExpansion;
        ends[i] = f.c <= given && !goes_on;
        packs[i] = goes_on || (!ends[i] && type_of(s, canonical(s, s->type_lists.data[f.b + given])).kind == TypeKind::PackExpansion);
    }
    if (!ends[0] && !ends[1]) return given + 1;
    return (ends[0] || packs[0]) && (ends[1] || packs[1]) ? given : 0;
}

int compare_candidates(Sema* s, const Candidate& a, const Candidate& b) {
    const int order = compare_candidates_as_functions(s, a, b);
    if (order == 0 && a.rewritten != b.rewritten && converted_alike(a, b)) return a.rewritten ? 1 : -1;
    if (order != 0) return order;
    // (A conversion function beside a constructor the class inherits: as beside any that is not its own, in clang-cl. Not where both are templates.)
    if (a.implicit != b.implicit && a.is_template && b.is_template && (a.implicit == kImplicitConversion || b.implicit == kImplicitConversion)) return 0;
    if ((a.implicit == kImplicitConversion && b.inherited) || (b.implicit == kImplicitConversion && a.inherited)) return b.inherited ? -1 : 1;
    // (The class's own implicit copy or move constructor beside an inherited one, "T({})": not an assignment beside one a base brings in.)
    if (!a.has_object && (a.implicit == kImplicitCopy || a.implicit == kImplicitMove) && b.inherited && b.decl != 0) return -1;
    if (!b.has_object && (b.implicit == kImplicitCopy || b.implicit == kImplicitMove) && a.inherited && a.decl != 0) return 1;
    // (Each better for another argument: neither is taken, whichever class each is of.)
    const int nearer = inheriting_constructor_order(s, a, b);
    return nearer != 0 && better_crosswise(s, a, b) ? 0 : nearer;
}

// Whether neither of two candidates converts an argument better than the other.
static bool converted_alike(const Candidate& a, const Candidate& b) {
    bool alike = a.conv_count == b.conv_count;
    for (u32 i = 0; i < a.conv_count && alike; ++i) {
        alike = compare_conv(a.conv[a.reversed && a.conv_count == 2 ? 1 - i : i], b.conv[b.reversed && b.conv_count == 2 ? 1 - i : i]) == 0;
    }
    return alike;
}

// Whether what was deduced for a function template's parameters matches_by_pack.
static bool deduced_by_pack(Sema* s, const Candidate& c) {
    if (c.tmpl == 0 || c.inst == 0) return false;
    const Inst in = s->insts.data[c.inst];
    return in.tmpl == c.tmpl && matches_by_pack(s, c.tmpl, c.written, s->targs.data + in.first_bind, in.bind_count);
}

static int compare_candidates_as_functions(Sema* s, const Candidate& a, const Candidate& b) {
    bool a_better = false;
    bool b_better = false;
    bool a_drops = false;
    bool b_drops = false;
    u32 n = min_of(a.conv_count, b.conv_count);
    for (u32 i = 0; i < n; ++i) {
        // (The object of a call of a static member is compared with nothing, [over.match.best]/2:
        // a static member of a base beside a member of the class itself ties there.)
        // (But with a surrogate call function: a static operator() is the better there, as clang has it.)
        if (i == 0 && a.has_object && b.has_object && (a.static_object || b.static_object) &&
            !(a.decl != 0 && s->p->decls.data[a.decl].name == kNameConversion) && !(b.decl != 0 && s->p->decls.data[b.decl].name == kNameConversion)) continue;
        // A reversed candidate's conversions are in the other order.
        const u32 ia = a.reversed && n == 2 ? 1 - i : i;
        const u32 ib = b.reversed && n == 2 ? 1 - i : i;
        const Conv& ca = a.conv[ia];
        const Conv& cb = b.conv[ib];
        int c = compare_conversions(s, a, ia, b, ib);
        if (c < 0) a_better = true;
        if (c > 0) b_better = true;
        if (ca.drops_const && !cb.drops_const) a_drops = true;
        if (cb.drops_const && !ca.drops_const) b_drops = true;
    }
    // (One that takes a string literal as a "char*", which C++11 has no more, loses to one that does not, whatever their other arguments.)
    if (a_drops != b_drops) return a_drops ? 1 : -1;
    if (a_better != b_better) return a_better ? -1 : 1;
    // One function, as written and with its operands swapped ("a == b" by a base's member
    // operator==, where each operand becomes the base once as the object and once as the
    // argument), neither the better for every operand: the operator as written. (Of a member template, the instance deduced alike
    // both ways, "template <bool O> bool operator==(const TMVVMFieldVariant<O>&) const".)
    if (a.decl != 0 && a.decl == b.decl && same_instance(s, a.inst, b.inst) && a.reversed != b.reversed && a.implicit == b.implicit) return a.reversed ? 1 : -1;
    if (a_better) return 0;
    if (a.implicit == kImplicitConversion && b.implicit == kImplicitConversion && a.result != b.result) {
        const int nearer = nearer_conversion(s, a.result, b.result);
        if (nearer != 0) return nearer;
    }
    // (Where an object is made "T x(s)" or "T{s}", a constructor before a conversion function of s's class, whichever is a template: as
    // cl.exe and clang-cl have it, CWG 2327.)
    if (a.loses_ties != b.loses_ties) return a.loses_ties ? 1 : -1;
    // (One given "template <class...> struct Tup" for its "template <class> class TT" comes after one that is not, whichever is a template.)
    if (a.is_template || b.is_template) {
        const bool a_by_pack = deduced_by_pack(s, a);
        if (a_by_pack != deduced_by_pack(s, b)) return a_by_pack ? 1 : -1;
    }
    // A function that is not a template before one that is; of two templates, the more
    // specialized, where that can be told.
    if (a.is_template != b.is_template) return a.is_template ? 1 : -1;
    // (Two conversion function templates by what they return alone, [temp.deduct.partial]/3.)
    if (a.is_template && a.implicit == kImplicitConversion && b.implicit == kImplicitConversion && a.decl != 0 && b.decl != 0) {
        return conversion_template_order(s, s->p->decls.data[a.decl].parent, a.tmpl_owner, s->p->decls.data[b.decl].parent, b.tmpl_owner);
    }
    // Of two functions that are not templates, alike in what they take, one with a
    // requires-clause (which holds, or it is no candidate) and one with none: the constrained
    // one, [over.match.best]/2.6 ("operator--() & requires at_least<bidi>" beside an
    // unconstrained one that fails if used).
    if (!a.is_template && a.decl != 0 && b.decl != 0 && a.decl != b.decl && !a.reversed && !b.reversed && a.has_object == b.has_object) {
        bool a_constrained = has_trailing_requires(s, a.decl);
        if (a_constrained != has_trailing_requires(s, b.decl) && same_params(s, a, b)) return a_constrained ? -1 : 1;
        // (Both, one's subsuming the other's: that one, elements_view's iterator's two operator[].)
        if (a_constrained && has_trailing_requires(s, b.decl) && same_params(s, a, b)) {
            int order = trailing_clause_order(s, a.decl, b.decl);
            if (order != 0) return order;
        }
    }
    if (!a.is_template && !b.is_template && a.decl != 0 && b.decl != 0 && a.decl != b.decl && !a.reversed && !b.reversed &&
        (has_explicit_object_param(s->p, a.decl) || has_explicit_object_param(s->p, b.decl)) && same_params_after_object(s, a, b)) {
        // (One takes its object explicitly, "int f(this S) requires C" beside "static int f()": alike in
        // the rest, the more constrained.)
        bool a_constrained = has_trailing_requires(s, a.decl);
        bool b_constrained = has_trailing_requires(s, b.decl);
        if (a_constrained != b_constrained) return a_constrained ? -1 : 1;
        if (a_constrained) {
            int order = trailing_clause_order(s, a.decl, b.decl);
            if (order != 0) return order;
        }
    }
    if (a.is_template) {
        if (a.tmpl == 0 || b.tmpl == 0 || a.conv_count != b.conv_count) return 0;
        // One template, as written and with its operands swapped ("a == b" where both are the
        // template's own kind): the operator as written.
        // (Or one template declared twice, in its namespace and as a friend in a class.)
        if (a.reversed != b.reversed && (a.tmpl == b.tmpl || function_template_again(s, a.tmpl, b.tmpl))) return a.reversed ? 1 : -1;
        // One as written and one swapped, neither a member: ordered with the swapped one's
        // parameters swapped back, and if that tells neither, the one as written.
        // (A friend declared in a class template's instance too, the class's parameters in it
        // taken as types of their own: "operator==(const L*, const TWeakFieldPtr<R>&)" swapped,
        // beside the namespace's "operator==(const TWeakFieldPtr<L>&, const R*)".)
        if (a.reversed != b.reversed && !a.has_object && !b.has_object && a.conv_count == 2) {
            int order = function_template_order(s, a.tmpl, b.tmpl, 2, true);
            if (order != 0) return order;
            return a.reversed ? 1 : -1;
        }
        if (member_mirrors_friend(s, a, b) || member_mirrors_friend(s, b, a)) return a.reversed ? 1 : -1;
        // Members of two classes, one as written and one swapped ("a == b" by A's
        // "template <class O> operator==(const O&)" and by B's): with the object as a first
        // parameter of its class, neither's parameters are deduced from the other's (the class
        // is not the other's invented type), so neither is the more specialized: the one as
        // written, [over.match.best]/2.
        if (a.reversed != b.reversed && a.has_object && b.has_object && a.conv_count == 2 && b.conv_count == 2 &&
            s->p->decls.data[a.tmpl].scope != s->p->decls.data[b.tmpl].scope) {
            return a.reversed ? 1 : -1;
        }
        const bool swapped = a.reversed != b.reversed;
        if (swapped && (a.has_object == b.has_object || a.conv_count != 2)) return 0;
        if (a.has_object != b.has_object) {
            // ("Q<R>() * a" by Q's own "template <class T> int operator*(T&) &&" beside "template <class T, class U> int operator*(T&&, U&)".)
            const Candidate& member = a.has_object ? a : b;
            const Candidate& free = a.has_object ? b : a;
            if (member.static_object || member.decl == 0 || has_explicit_object_param(s->p, member.decl)) return 0;
            const Entity cls = class_as_named(s, s->p->scopes.data[s->p->decls.data[member.decl].scope].owner, member.tmpl_owner);
            const int order = member_beside_free_order(s, member.tmpl, member.tmpl_owner, type_record(s, cls.decl, cls.inst), free.tmpl, free.tmpl_owner, a.conv_count, swapped);
            // (The operands of one of them swapped: its parameters too, and if that tells neither, the operator as written.)
            if (order == 0 && swapped) return a.reversed ? 1 : -1;
            return a.has_object ? order : -order;
        }
        // (Members of a class template's instance: only two templates of the one class.)
        // A friend template defined in a class template, beside a template of a namespace: the
        // class template's own parameters in the friend's are taken as types of their own.
        bool friend_beside_free = a.tmpl_of_instance != b.tmpl_of_instance && !a.has_object;
        // A base's member template brought in by a using-declaration, beside the class's own:
        // the base's parameters read in the instance it is a member of.
        // (Or two brought from two bases.)
        if ((a.tmpl_of_instance || b.tmpl_of_instance) && a.has_object && (a.inherited || b.inherited) &&
            s->p->decls.data[a.tmpl].scope != s->p->decls.data[b.tmpl].scope) {
            const u32 argc = compared_parameters(s, a, b, a.conv_count - 1u);
            if (argc == 0 && a.conv_count > 1) return 0;
            const int order = function_template_order_in(s, a.tmpl, a.tmpl_owner, b.tmpl, b.tmpl_owner, argc);
            if (order != 0 || !function_templates_alike(s, a.tmpl, b.tmpl, argc, a.tmpl_owner, b.tmpl_owner)) return order;
            // (Alike but for a pack one ends in, or for what constrains them: as below.)
            const int packs = pack_order(s, a, b);
            return packs != 0 ? packs : function_template_constraint_order(s, a.tmpl, b.tmpl, argc, a.tmpl_owner, b.tmpl_owner);
        }
        const bool apart = (a.tmpl_of_instance || b.tmpl_of_instance) && !friend_beside_free && s->p->decls.data[a.tmpl].scope != s->p->decls.data[b.tmpl].scope;
        if (apart && a.has_object) return 0;
        // (An explicit object parameter is one of the function type's: compared as the others are.)
        const bool a_object = a.has_object && has_explicit_object_param(s->p, s->p->decls.data[a.tmpl].target);
        const bool b_object = b.has_object && has_explicit_object_param(s->p, s->p->decls.data[b.tmpl].target);
        if (a_object != b_object) {
            const Candidate& member = b_object ? a : b;
            const Candidate& other = b_object ? b : a;
            if (member.static_object || member.decl == 0) return 0;
            const Entity cls = class_as_named(s, s->p->scopes.data[s->p->decls.data[member.decl].scope].owner, member.tmpl_owner);
            const int order = member_beside_free_order(s, member.tmpl, member.tmpl_owner, type_record(s, cls.decl, cls.inst), other.tmpl,
                                                       other.tmpl_owner, a.conv_count, false);
            return b_object ? order : -order;
        }
        const u32 given = compared_parameters(s, a, b, a.conv_count - (a.has_object && !a_object ? 1u : 0u));
        if (given == 0 && a.conv_count > 1) return 0;
        // (Two of one class template's instance: read in the instance, where what the class names is told, "typedef pair<T*, bool> nb;
        // template <class S> int f(const nb&, S&)" beside "template <class A, class S> int f(const pair<T*, A>&, S&)", and a parameter's
        // type the class gives is one type, "const AssignOpType&" of Eigen's Assignment beside "const AssignFunc&", the more general.)
        const bool one_instance = a.tmpl_of_instance && b.tmpl_of_instance && a.tmpl_owner != 0 && a.tmpl_owner == b.tmpl_owner;
        // (Friends defined in two class templates, "friend int g(T)" of each: read in their instances.)
        int order = apart || one_instance ? function_template_order_in(s, a.tmpl, a.tmpl_owner, b.tmpl, b.tmpl_owner, given)
                                          : function_template_order(s, a.tmpl, b.tmpl, given);
        if (order != 0) return order;
        // (A friend template that names its class, "friend T conv(const W<Elem>&)", beside a
        // namespace's "template <class T, class E> T conv(const W<E>&)": the class's own
        // parameters, as types of their own, leave the friend's "W<Elem>" the class template
        // itself, which the namespace's "W<E>" is not deduced from. Read in the instance, the
        // friend takes "W<wchar_t>" and is the more specialized.)
        if (friend_beside_free) {
            order = function_template_order_in(s, a.tmpl, a.tmpl_owner, b.tmpl, b.tmpl_owner, a.conv_count);
            if (order != 0) return order;
        }
        // (Of two that take the call alike, one whose parameters end in a pack, given nothing for
        // it, is the less specialized: "Logf(const F&)" before "Logf(const F&, Types...)",
        // whatever constrains them: only parameters of the same types are compared by that, [temp.func.order]/6.)
        order = pack_order(s, a, b);
        if (order != 0) return order;
        // (Alike but that one is constrained and the other is not: the constrained one.)
        // (Of two classes, a base's brought by a using-declaration: each read in its instance.)
        order = function_template_constraint_order(s, a.tmpl, b.tmpl, given, apart ? a.tmpl_owner : 0, apart ? b.tmpl_owner : 0);
        if (order != 0) return order;
        return 0;
    }
    if (a.reversed != b.reversed) return a.reversed ? 1 : -1;  // the operator as written, before the rewritten one
    // Last, as clang has it: one with a "pass_object_size" parameter before one with none.
    if (a.decl != 0 && b.decl != 0 && a.decl != b.decl) {
        const bool a_sized = passes_object_size(s, a.decl);
        // (Taken by address, "(&f)(x)", it is no candidate: clang gives such a function no address.)
        if (a_sized != passes_object_size(s, b.decl)) return a_sized != (s->p->decls.data[a.decl].name == s->addressed_name) ? -1 : 1;
    }
    return 0;
}

bool all_perfect(const Candidate& c) {
    for (u32 i = 0; i < c.conv_count; ++i) {
        if (!c.conv[i].perfect) return false;
    }
    return true;
}

// Whether the function template `tmpl` is written with a return type deduced from its body
// ("auto", "decltype(auto)").
static bool deduced_result(Sema* s, u32 tmpl) {
    u32 fn = s->p->decls.data[tmpl].target;
    QualType written = fn != 0 ? decl_type_written(s, fn) : 0;
    const Type ft = written != 0 ? type_of(s, type_of(s, written).canonical) : Type{};
    return ft.kind == TypeKind::Function && ft.a != 0 && is_unresolved(s, ft.a) && unresolved_why(s, ft.a) == Why::Auto;
}

// The class or other type, without a reference, of the parameter that conversion `i` of candidate `c` is to; 0 if not known.
// The type of the parameter that conversion `i` of `c` is to, 0 where it is none or not known.
static QualType parameter_of(Sema* s, const Candidate& c, u32 i) {
    if ((c.decl == 0 && c.called == 0) || (c.has_object && i == 0)) return 0;
    if (c.has_object) --i;
    const QualType type = c.called != 0 ? c.called : decl_type(s, c.decl, c.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    return ft.kind == TypeKind::Function && i < ft.c ? s->type_lists.data[ft.b + i] : 0;
}

static QualType converted_to(Sema* s, const Candidate& c, u32 i) {
    if (c.has_object && i == 1 && c.decl == 0 && (c.implicit == kImplicitCopy || c.implicit == kImplicitMove)) {
        return canonical(s, canonical_type(s, c.result).a) & ~kQualMask;  // (an assignment the class is given)
    }
    const QualType to_param = parameter_of(s, c, i);
    if (to_param == 0) return 0;
    const Type param = canonical_type(s, to_param);
    const bool reference = param.kind == TypeKind::LValueRef || param.kind == TypeKind::RValueRef;
    const QualType to = reference ? param.a : to_param;
    return is_unresolved(s, to) ? 0 : canonical(s, to) & ~kQualMask;
}

// Whether the object two candidates are called on is compared: not where one is a static member, [over.match.best]/2.
static bool object_compared(const Candidate& a, const Candidate& b) {
    return !(a.has_object && b.has_object && (a.static_object || b.static_object));
}

// Whether a member template and one that is no member are certainly neither the more specialized, the member's object a first
// parameter of its class: neither's parameters are deduced from the other's, or each's are and nothing else orders them.
static bool member_and_free_apart(Sema* s, const Candidate& a, const Candidate& b) {
    const Candidate& member = a.has_object ? a : b;
    const Candidate& free = a.has_object ? b : a;
    if (member.static_object || member.decl == 0 || has_explicit_object_param(s->p, member.decl)) return false;
    const Entity cls = class_as_named(s, s->p->scopes.data[s->p->decls.data[member.decl].scope].owner, member.tmpl_owner);
    bool apart = false;
    member_beside_free_order(s, member.tmpl, member.tmpl_owner, type_record(s, cls.decl, cls.inst), free.tmpl, free.tmpl_owner, a.conv_count, false, &apart);
    return apart && function_template_constraint_order(s, a.tmpl, b.tmpl, a.conv_count - 1) == 0;
}

// Whether conversion `i` of `a` and `j` of `b`, each by a constructor or a conversion function, are certainly by different functions:
// to classes neither of which is a base of the other, or to a class and to what is no class. Neither is better then,
// [over.ics.rank]/3.3.
static bool made_apart(Sema* s, const Candidate& a, u32 i, const Candidate& b, u32 j) {
    if (a.conv[i].rank != Rank::User || b.conv[j].rank != Rank::User) return false;
    if (a.conv[i].maker_class != 0 && b.conv[j].maker_class != 0 && a.conv[i].maker_class != b.conv[j].maker_class) return true;
    const QualType x = converted_to(s, a, i);
    const QualType y = converted_to(s, b, j);
    // (A built-in operator's operand is a number or a pointer, made by a conversion function: not what makes an object.)
    if (a.built_in != b.built_in) {
        const QualType made = a.built_in ? y : x;
        return made != 0 && canonical_type(s, made).kind == TypeKind::Record;
    }
    if (x == 0 || y == 0) return false;
    const Type cx = canonical_type(s, x);
    const Type cy = canonical_type(s, y);
    if (cx.kind != TypeKind::Record || cy.kind != TypeKind::Record) return (cx.kind == TypeKind::Record) != (cy.kind == TypeKind::Record);
    const Entity ex = Entity{cx.a, cx.d};
    const Entity ey = Entity{cy.a, cy.d};
    if (tag_key(s, cx.a) == tag_key(s, cy.a) && cx.d == cy.d) return false;
    bool x_base = true;
    bool y_base = true;
    Why why = Why::None;
    if (!is_base_of(s, ex, ey, &x_base, &why, 0) || !is_base_of(s, ey, ex, &y_base, &why, 0)) return false;
    // (Made by a constructor of the one's own: not one that the other class inherits, unless from there.)
    if (a.conv[i].maker_class == x && b.conv[j].maker_class == 0 && !x_base) return true;
    if (b.conv[j].maker_class == y && a.conv[i].maker_class == 0 && !y_base) return true;
    // (One told to be by a conversion function that gives a class, and one to a class derived from that: by another.)
    return (x_base && a.conv[i].user_fn != 0 && b.conv[j].user_fn == 0) || (y_base && b.conv[j].user_fn != 0 && a.conv[i].user_fn == 0) || (!x_base && !y_base);
}

// Whether conversion `i` of `a` and of `b` make an object of one class for a parameter of it, by value or a reference: by the
// one constructor or conversion function then, after which neither is better where compare_conv tells neither.
static bool made_alike(Sema* s, const Candidate& a, const Candidate& b, u32 i) {
    if (a.conv[i].rank != Rank::User || b.conv[i].rank != Rank::User) return false;
    const QualType x = converted_to(s, a, i);
    return x != 0 && x == converted_to(s, b, i) && canonical_type(s, x).kind == TypeKind::Record;
}

// Whether neither of two functions converts argument `i` better than the other, for certain.
static bool argument_tied(Sema* s, const Candidate& a, const Candidate& b, u32 i) {
    const Conv& x = a.conv[i];
    const Conv& y = b.conv[i];
    const bool known = x.rank == Rank::Exact || x.rank == Rank::Promotion || x.rank == Rank::Conversion || x.rank == Rank::Ellipsis ||
                       told_user(x, y) || made_apart(s, a, i, b, i) || made_alike(s, a, b, i) || (x.list_told && y.list_told) ||
                       (x.rank == Rank::User && y.rank == Rank::User && (x.user_several || y.user_several));
    return known && !x.list_not_judged && !y.list_not_judged && compare_conversions(s, a, i, b, i) == 0;
}

// Whether two candidates are one member template of a class template, each of another instance of that.
static bool of_two_instances(const Sema* s, const Candidate& a, const Candidate& b) {
    if (a.tmpl == 0 || a.tmpl != b.tmpl || a.tmpl_owner == b.tmpl_owner || a.decl == 0) return false;
    const Decl& fn = s->p->decls.data[a.decl];
    return s->p->scopes.data[fn.scope].kind == ScopeKind::Class && (fn.flags & kDeclFriend) == 0;
}

// Whether two candidates, each a function template, are certainly as good as each other for the arguments and as specialized.
static bool templates_tied(Sema* s, const Candidate& a, const Candidate& b) {
    const u32 compared = a.conv_count - (a.has_object ? 1u : 0u);
    const u32 given = a.tmpl != 0 && b.tmpl != 0 ? compared_parameters(s, a, b, compared) : compared;
    // (Members of a class template's instance: of the one class, and with nothing of the class's own parameters in theirs.)
    const bool own_alone = a.has_object == b.has_object && (!a.tmpl_of_instance && !b.tmpl_of_instance);
    // (Static ones named with no object too, as a class's "operator new" is.)
    const auto of_class = [&](const Candidate& c) {
        const Decl& d = s->p->decls.data[c.tmpl];
        return c.has_object || (s->p->scopes.data[d.scope].kind == ScopeKind::Class && (d.flags & kDeclFriend) == 0 && c.decl != 0 &&
                                (s->p->decls.data[c.decl].flags & kDeclFriend) == 0);
    };
    const bool of_instance = !own_alone && a.has_object == b.has_object && a.tmpl != 0 && b.tmpl != 0 && a.tmpl_owner == b.tmpl_owner &&
                             s->p->decls.data[a.tmpl].scope == s->p->decls.data[b.tmpl].scope && of_class(a) && of_class(b);
    // (Members that using-declarations bring from two classes, or one of them.)
    const bool of_bases = !own_alone && !of_instance && (a.inherited || b.inherited) &&
                          ((a.has_object && b.has_object) || (!a.has_object && !b.has_object && of_class(a) && of_class(b)));
    // (Friends defined in a class template, of its instance: the same of their parameters.)
    const bool of_friend = !own_alone && !of_instance && !of_bases && !a.has_object && !b.has_object && a.tmpl != 0 && b.tmpl != 0;
    bool tied = a.is_template && b.is_template && a.tmpl != 0 && b.tmpl != 0 && a.reversed == b.reversed &&
                (!a.has_object || !b.has_object || a.inherited || b.inherited || s->p->decls.data[a.tmpl].scope == s->p->decls.data[b.tmpl].scope) &&
                (a.has_object != b.has_object || own_alone || of_instance || of_friend || of_bases) && !a.maybe_hidden && !b.maybe_hidden &&
                a.implicit == kImplicitNone && b.implicit == kImplicitNone && a.conv_count == b.conv_count && pack_order(s, a, b) == 0;
    for (u32 i = object_compared(a, b) ? 0 : 1; i < a.conv_count && tied; ++i) {
        tied = argument_tied(s, a, b, i);
    }
    const bool one_instance = a.tmpl_of_instance && b.tmpl_of_instance && a.tmpl_owner == b.tmpl_owner;
    const u32 beside_a = one_instance ? b.tmpl : 0;
    const u32 beside_b = one_instance ? a.tmpl : 0;
    if (tied && of_friend &&
        ((a.tmpl_of_instance && !names_own_parameters_alone(s, a.tmpl, given, beside_a)) ||
         (b.tmpl_of_instance && !names_own_parameters_alone(s, b.tmpl, given, beside_b))))
        return false;
    if (tied && of_bases) {
        if (of_two_instances(s, a, b)) return true;
        if (!names_own_parameters_alone(s, a.tmpl, given) || !names_own_parameters_alone(s, b.tmpl, given))
            return member_templates_surely_tied(s, a.tmpl, a.tmpl_owner, b.tmpl, b.tmpl_owner, given);
    }
    if (!tied) return false;
    if (given == 0 && compared != 0) return true;
    if (of_instance && (!names_own_parameters_alone(s, a.tmpl, given, beside_a) || !names_own_parameters_alone(s, b.tmpl, given, beside_b)))
        return member_templates_surely_tied(s, a.tmpl, a.tmpl_owner, b.tmpl, b.tmpl_owner, given);
    if (a.has_object != b.has_object) return member_and_free_apart(s, a, b);
    return function_templates_surely_tied(s, a.tmpl, b.tmpl, given);
}

// Whether each of two functions is better for a different argument, "f(T&, const U&)" and "f(const T&, U&)" of two ints, or
// "f(void*, int)" and "f(T*, long)": the conversions decide before whether one is a template, or the more specialized, is asked,
// [over.match.best]/2.
static bool better_crosswise(Sema* s, const Candidate& a, const Candidate& b) {
    if (a.reversed || b.reversed || a.maybe_hidden || b.maybe_hidden) return false;
    if (a.implicit != kImplicitNone || b.implicit != kImplicitNone || a.conv_count != b.conv_count) return false;
    bool a_better = false;
    bool b_better = false;
    for (u32 i = object_compared(a, b) ? 0 : 1; i < a.conv_count; ++i) {
        // (By a constructor or conversion function for one of them: worse than any standard conversion, whichever it is.)
        // (Nor is any worse than passing it to "...".)
        const Rank low = min_of(a.conv[i].rank, b.conv[i].rank);
        const Rank high = max_of(a.conv[i].rank, b.conv[i].rank);
        if (low == Rank::Unknown || high == Rank::Unknown ||
            (low == Rank::User && high == Rank::User && !(a.conv[i].list_told && b.conv[i].list_told) && !told_user(a.conv[i], b.conv[i])) ||
            a.conv[i].list_not_judged || b.conv[i].list_not_judged)
            return false;
        const int order = compare_conversions(s, a, i, b, i);
        a_better = a_better || order < 0;
        b_better = b_better || order > 0;
    }
    return a_better && b_better;
}

// Whether two functions that are no templates convert each argument alike: a stream's member "operator<<(unsigned long long)" and a
// namespace's "operator<<(std::ostream&, unsigned long long)", as abseil's detect_specialization means to be.
static bool functions_tied(Sema* s, const Candidate& a, const Candidate& b) {
    // (The copy and move constructors that the language gives a class too: "F({{1}})" beside "F(W)" and "F(M)".)
    const auto declared = [](const Candidate& c) {
        return c.implicit == kImplicitNone ? c.decl != 0 || c.built_in
                                           : (c.implicit == kImplicitCopy || c.implicit == kImplicitMove) && !c.has_object;
    };
    bool tied = !a.is_template && !b.is_template && a.tmpl == 0 && b.tmpl == 0 && a.reversed == b.reversed && !a.maybe_hidden && !b.maybe_hidden &&
                declared(a) && declared(b) && a.conv_count == b.conv_count;
    // (Which of the two is the better otherwise, "operator=" of the class beside one that a base brings, is no matter of conversions.)
    if (tied && (a.implicit != kImplicitNone || b.implicit != kImplicitNone)) tied = compare_candidates(s, a, b) == 0;
    for (u32 i = object_compared(a, b) ? 0 : 1; i < a.conv_count && tied; ++i) {
        tied = argument_tied(s, a, b, i);
    }
    return tied;
}

// Whether a conversion function that gives an object of a class and a constructor of the class, or another such function, take an object of
// another class alike, "X::operator Y()" beside "Y(X&&)": neither is better, where both are templates or neither is.
static bool function_and_maker_tied(Sema* s, const Candidate& a, const Candidate& b) {
    const bool conversions = a.implicit == kImplicitConversion && b.implicit == kImplicitConversion;
    const auto taken = [conversions](const Candidate& c) {
        return (c.implicit == kImplicitConversion || (c.implicit == kImplicitNone && c.decl != 0)) && (!c.loses_ties || conversions) &&
               c.conv_count == 1 && c.conv[0].rank == Rank::Exact;
    };
    if (!taken(a) || !taken(b) || a.is_template != b.is_template || compare_conv(a.conv[0], b.conv[0]) != 0) return false;
    if (a.implicit != b.implicit) return true;
    if (!conversions || a.decl == 0 || b.decl == 0) return false;
    QualType gives[2] = {conversion_target(s, a.decl, a.inst), conversion_target(s, b.decl, b.inst)};
    for (QualType& given : gives) {
        if (given == 0 || is_unresolved(s, given)) return false;
        const Type refers = canonical_type(s, given);
        given = canonical(s, refers.kind == TypeKind::LValueRef || refers.kind == TypeKind::RValueRef ? refers.a : given) & ~kQualMask;
    }
    return gives[0] == gives[1];
}

// Whether of two candidates neither is certainly better than the other.
static bool surely_tied(Sema* s, const Candidate& a, const Candidate& b) {
    // (The copy and the move a class is given, each from what one of several conversion functions gives.)
    const auto given = [](const Candidate& c) {
        return (c.implicit == kImplicitCopy || c.implicit == kImplicitMove) && c.conv_count == 1 && c.conv[0].rank == Rank::User && c.conv[0].user_several;
    };
    return compare_candidates(s, a, b) == 0 && ((given(a) && given(b)) || templates_tied(s, a, b) || functions_tied(s, a, b) || function_and_maker_tied(s, a, b) || better_crosswise(s, a, b));
}

// Whether two candidates are one function, found twice: by its name through "using ::operator==;" and among the arguments' namespaces.
static bool found_twice(const Candidate& a, const Candidate& b) {
    return a.decl == b.decl && a.inst == b.inst && a.reversed == b.reversed && a.implicit == b.implicit && (a.implicit == kImplicitNone || a.result == b.result);
}

OverloadResult choose(Set* set) {
    Sema* s = set->s;
    OverloadResult out = {};
    if (set->not_overloaded && set->declared != 1 && set->list.count != 0) {
        // (Several of the name after all.)
        u32 kept = 0;
        for (u32 i = 0; i < set->list.count; ++i) {
            if (!set->list.data[i].only_initialized) set->list.data[kept++] = set->list.data[i];
        }
        set->list.truncate(kept);
    }
    out.kind = Overload::Unknown;
    out.why = kWhyTooMany;
    if (set->overflow) return out;
    u32 viable = 0;
    u32 maybe = 0;
    out.why = kWhyAmbiguous;
    for (const Candidate& c : set->list) {
        viable += c.state == kViable;
        maybe += c.state == kMaybe;
        if (c.state == kMaybe && out.why != kWhyTemplate) out.why = c.clause_untold ? kWhyClause : c.is_template && c.inst == 0 ? kWhyTemplate : out.why == kWhyClause ? kWhyClause : kWhyConversion;
    }
    // (Whether every candidate is far: the built-in operator, which takes operands that are not
    // classes exactly or by a promotion, beats each then.)
    out.all_far = true;
    out.each_user = true;
    for (const Candidate& c : set->list) {
        if (c.state != kViable && c.state != kMaybe) continue;
        if (c.conv_count == 0 || (c.state == kMaybe && c.is_template)) out.all_far = false;
        bool user = false;
        for (u32 i = 0; i < c.conv_count; ++i) {
            Rank rank = c.conv[i].rank;
            if (rank == Rank::Exact || rank == Rank::Promotion || (rank == Rank::Unknown && !c.conv[i].user_at_best)) out.all_far = false;
            if (rank == Rank::User) user = true;
        }
        if (!user || (c.state == kMaybe && c.is_template)) out.each_user = false;
    }
    if (viable == 0 && maybe == 0) {
        out.kind = Overload::None;
        out.why = kWhyNoCandidate;
        return out;
    }
    // The viable candidate that is better than every other one.
    u32 best = ~0u;
    for (u32 i = 0; i < set->list.count && viable != 0; ++i) {
        const Candidate& c = set->list.data[i];
        if (c.state != kViable) continue;
        bool wins = true;
        for (u32 k = 0; k < set->list.count && wins; ++k) {
            const Candidate& other = set->list.data[k];
            if (k == i || other.state != kViable) continue;
            // (Two assignments that are given, of the class and of a base, are told apart by what they return.)
            if (found_twice(c, other)) continue;
            // A function declared twice (found once by its name and once among the arguments'
            // namespaces, where a later declaration is seen too): one function.
            // (Two conversion functions, surrogate call functions, are two whatever their types say.)
            if (c.decl != 0 && other.decl != 0 && c.tmpl == 0 && other.tmpl == 0 && c.inst == other.inst && c.reversed == other.reversed &&
                s->p->decls.data[c.decl].name != kNameConversion && s->p->decls.data[c.decl].scope == s->p->decls.data[other.decl].scope && s->p->decls.data[c.decl].name == s->p->decls.data[other.decl].name) {
                QualType mine = decl_type(s, c.decl, c.inst);
                QualType theirs = decl_type(s, other.decl, other.inst);
                // (Not two members that differ in their requires-clauses only: overloads.)
                // (Two with clauses in one class, neither of which is the stricter, are two as well: ambiguous.)
                bool tied = false;
                const bool constrained = has_trailing_requires(s, c.decl);
                const bool clauses_differ = constrained != has_trailing_requires(s, other.decl) ||
                                            (constrained && (trailing_clause_order(s, c.decl, other.decl, &tied) != 0 || tied));
                if (mine != 0 && theirs != 0 && !is_unresolved(s, mine) && canonical(s, mine) == canonical(s, theirs) && !clauses_differ) continue;
            }
            // A template declared twice: the declaration found first, the later one, stands for both.
            // (Of a result deduced from the body, "constexpr auto f(...)" declared and then defined,
            // each declaration's instance has a result of its own, a local class's among them: one
            // template all the same.)
            // (Not a member template brought from two instances of a class template: one of each.)
            const bool two_classes = of_two_instances(s, c, other);
            if (k > i && !two_classes && c.tmpl != 0 && other.tmpl != 0 && c.reversed == other.reversed && c.result != 0 && other.result != 0 &&
                (canonical(s, c.result) == canonical(s, other.result) || (deduced_result(s, c.tmpl) && deduced_result(s, other.tmpl))) &&
                function_template_again(s, c.tmpl, other.tmpl)) {
                continue;
            }
            wins = compare_candidates(s, c, other) < 0;
        }
        if (wins) {
            best = i;
            break;
        }
    }
    if (best != ~0u) {
        const Candidate& c = set->list.data[best];
        // With a maybe in play, only a candidate nothing could beat is chosen: one that fits
        // exactly, or one that beats each maybe even if the maybe's conversions that are not
        // judged turn out as well as they can (through a constructor or conversion function).
        bool beats_maybes = maybe == 0 || all_perfect(c);
        if (!beats_maybes) {
            beats_maybes = true;
            for (u32 k = 0; k < set->list.count && beats_maybes; ++k) {
                if (set->list.data[k].state != kMaybe) continue;
                Candidate best_case = set->list.data[k];
                if (best_case.conv_count != c.conv_count) beats_maybes = false;
                for (u32 i = 0; i < best_case.conv_count && beats_maybes; ++i) {
                    if (best_case.conv[i].rank != Rank::Unknown) continue;
                    if (!best_case.conv[i].user_at_best) {
                        beats_maybes = false;
                    } else {
                        best_case.conv[i].rank = Rank::User;
                    }
                }
                if (beats_maybes) beats_maybes = compare_candidates(s, c, best_case) < 0;
            }
        }
        // (Not a function declared "= delete" with a maybe in play: the catch-all "void operator()(auto&&) const = delete;"
        // is beaten by a constrained template whose constraints are not yet known, the more constrained of the two.)
        if (beats_maybes && maybe != 0 && c.decl != 0) {
            const DeclSyntax* cx = syntax_or_null(s, c.decl);
            if (cx != nullptr && (cx->extra & kSyntaxDeleted)) beats_maybes = false;
        }
        bool to_bit_field = false;
        for (u32 i = 0; i < c.conv_count && beats_maybes; ++i) to_bit_field = to_bit_field || c.conv[i].to_bit_field;
        if (to_bit_field) {
            // (No other is looked for: the call is an error.)
            out.kind = Overload::None;
            out.why = kWhyNoCandidate;
            out.to_bit_field = true;
            return out;
        }
        if (beats_maybes && c.result == 0 && maybe == 0 && c.inst != 0 && c.decl != 0 && s->report_muted == 0) want_undeduced_body(s, c.decl, c.inst);
        if (beats_maybes && c.result != 0) {
            out.kind = Overload::Chosen;
            out.why = kWhyNone;
            out.worst = 1;
            out.far = c.conv_count != 0;
            for (u32 i = 0; i < c.conv_count; ++i) {
                u8 level = c.conv[i].rank == Rank::Exact ? 1 : c.conv[i].rank == Rank::User || c.conv[i].rank == Rank::Ellipsis ? 3 : 2;
                out.worst = max_of(out.worst, level);
                if (c.conv[i].rank == Rank::Exact || c.conv[i].rank == Rank::Promotion) out.far = false;
                // (A string literal for a "char*", too: accepted with a warning, but in "requires" it is no valid call.)
                if (c.conv[i].deleted_copy || c.conv[i].drops_const || c.conv[i].writable_string) out.deleted_arg = true;
                u32 operand = c.reversed && c.conv_count == 2 ? 1 - i : i;
                if (level == 3 && operand < 8) out.user_operands |= u8(1u << operand);
                if (operand < 4) out.levels |= u8(level << (2 * operand));
            }
            out.value = expr_of_declared(s, c.result, false);
            out.decl = c.decl;
            out.inst = c.inst;
            out.implicit = c.implicit;
            out.reversed = c.reversed;
            if (out.value.type == 0) out.kind = Overload::Unknown;
            return out;
        }
    }
    if (maybe == 0 && viable >= 2 && viable <= 64) {
        // Two templates of a namespace, alike for these arguments, better than every other
        // candidate and certainly as specialized as each other: "CoerceToPointer<T>(Other)" of
        // two "(const U&)" ones (ObjectPtr.h).
        u32 pair[8] = {};  // those none beats
        u32 found = 0;
        bool two = true;
        for (u32 i = 0; i < set->list.count && two; ++i) {
            if (set->list.data[i].state != kViable) continue;
            bool beaten = false;
            for (u32 k = 0; k < set->list.count && !beaten; ++k) {
                if (k != i && set->list.data[k].state == kViable) beaten = compare_candidates(s, set->list.data[k], set->list.data[i]) < 0;
            }
            if (beaten) continue;
            if (found == 8) two = false;
            if (two) pair[found++] = i;
        }
        // (None is the best where each is beaten or as good as another one.)
        bool each_tied = two;
        for (u32 i = 0; i < found && each_tied; ++i) {
            // (One that may be hidden is no matter where it is, and tied with one that is not hidden where it is not.)
            Candidate one = set->list.data[pair[i]];
            one.maybe_hidden = false;
            bool tied = false;
            for (u32 k = 0; k < set->list.count && !tied; ++k) {
                tied = k != pair[i] && set->list.data[k].state == kViable && surely_tied(s, one, set->list.data[k]);
            }
            each_tied = tied;
        }
        if (each_tied) out.surely_ambiguous = true;
    }
    // (Not where one is the best and only its result is not known yet: "auto size()" beside "auto size() const".)
    if (maybe == 0 && viable > 1 && best == ~0u && !out.surely_ambiguous) {
        // (One argument that two of them take through one conversion function template, made
        // for a different type for each, nothing converted after it: no other conversion of that
        // argument by a constructor or conversion function can beat those, FVariant's "operator
        // T()" to GetTypeHash's FName, FString and the rest, [over.ics.rank]/3.3.)
        u32 made_alike = 0;
        for (const Candidate& c : set->list) {
            if (c.state != kViable || c.conv_count != 1 || c.conv[0].rank != Rank::User || c.conv[0].user_fn == 0) continue;
            if (s->p->decls.data[c.conv[0].user_fn].kind == DeclKind::FunctionTemplate && c.conv[0].second_rank == Rank::Exact) ++made_alike;
        }
        out.surely_ambiguous = true;
        for (const Candidate& c : set->list) {
            if (c.state != kViable) continue;
            if (c.is_template || c.tmpl != 0 || c.reversed || c.implicit != kImplicitNone || c.maybe_hidden || c.decl == 0) out.surely_ambiguous = false;
            for (u32 i = 0; i < c.conv_count; ++i) {
                Rank rank = c.conv[i].rank;
                bool user_told = rank == Rank::User && (c.conv[i].user_fn != 0 || c.conv[i].from_closure || made_alike >= 2 || c.conv[i].user_several);
                if (c.conv[i].list_not_judged || (rank != Rank::Exact && rank != Rank::Promotion && rank != Rank::Conversion && !user_told)) out.surely_ambiguous = false;
            }
        }
    }
    // Whichever is chosen: do they all return the same type?
    QualType result = 0;
    for (const Candidate& c : set->list) {
        if (c.result == 0) return out;
        if (result == 0) result = canonical(s, c.result);
        if (canonical(s, c.result) != result) return out;
    }
    out.value = expr_of_declared(s, result, false);
    if (out.value.type != 0) out.kind = Overload::AllReturn;
    return out;
}

}  // namespace

bool object_size_twin(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const u32* latest = d.name != 0 ? p->names.find((u64{d.scope} << 32) | d.name) : nullptr;
    QualType type = 0;
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& other = p->decls.data[x];
        if (x == decl || other.scope != d.scope || other.kind != DeclKind::Function || passes_object_size(s, x) == passes_object_size(s, decl)) continue;
        if (type == 0) type = decl_type(s, decl, 0);
        const QualType again = decl_type(s, x, 0);
        if (type != 0 && again != 0 && !is_unresolved(s, type) && !is_unresolved(s, again) && canonical(s, type) == canonical(s, again)) return true;
    }
    return false;
}

// What using-declaration `decl` of a class (in `inst`) names: the member of the base its qualifier names, "using H<double>::v;", or
// where that is not read, of the first base that has the name.
Found used_base_member(Sema* s, u32 decl, u32 inst, u32* found, u32* found_inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, p->scopes.data[d.scope].owner, inst, &bases, &count, &why)) return Found::Unknown;
    if (count != 0 && tok_is(s, d.tok - 1, Tok::ColonColon) && !tok_is(s, d.tok + 1, Tok::Ellipsis)) {
        const u32 head = using_qualifier_start(s, d.tok);
        QualType base = 0;
        bool is_namespace = false;
        if (head < d.tok && read_qualifier(s, head, d.tok - 1, Env{inst, decl}, &base, &is_namespace, &why) && !is_namespace && base != 0 && !is_unresolved(s, base)) {
            const Type b = canonical_type(s, base);
            if (b.kind == TypeKind::Record && lookup_in_class(s, b.a, b.d, d.name, found, found_inst, &why, 0) == Found::Yes) return Found::Yes;
        }
        if (!class_bases(s, p->scopes.data[d.scope].owner, inst, &bases, &count, &why)) return Found::Unknown;
    }
    Found in_base = Found::No;
    for (u32 i = 0; i < count && in_base == Found::No; ++i) in_base = lookup_in_class(s, bases[i].decl, bases[i].inst, d.name, found, found_inst, &why, 0);
    return in_base;
}

// "using Base::x;" in a class, where x is not a function: *decl and *inst become the base's
// member itself. Functions are left to overload resolution, which follows the declaration
// (add_scope_candidates). Unchanged if the bases do not have the name.
void through_using(Sema* s, u32* decl, u32* inst) {
    const Parser* p = s->p;
    u32 at = *decl;
    u32 at_inst = *inst;
    for (u32 steps = 0; steps < 64; ++steps) {
        const Decl& d = p->decls.data[at];
        if (d.kind != DeclKind::UsingDecl || p->scopes.data[d.scope].kind != ScopeKind::Class || p->scopes.data[d.scope].owner == 0) break;
        u32 found = 0;
        u32 found_inst = 0;
        if (used_base_member(s, at, at_inst, &found, &found_inst) != Found::Yes) break;
        DeclKind kind = p->decls.data[found].kind;
        // (Functions, at the end of however many using-declarations: the name stays this class's,
        // whose own functions hide what it brings in.)
        if (kind == DeclKind::Function || kind == DeclKind::FunctionTemplate) return;
        at = found;
        at_inst = found_inst;
    }
    *decl = at;
    *inst = at_inst;
}

bool using_base_function(Sema* s, u32* decl, u32* inst) {
    const Parser* p = s->p;
    const Decl& u = p->decls.data[*decl];
    if (u.kind != DeclKind::UsingDecl || p->scopes.data[u.scope].kind != ScopeKind::Class || p->scopes.data[u.scope].owner == 0) return true;
    u32 found = 0;
    u32 found_inst = 0;
    if (used_base_member(s, *decl, *inst, &found, &found_inst) != Found::Yes || p->decls.data[found].kind != DeclKind::Function) return false;
    *decl = found;
    *inst = found_inst;
    return true;
}

bool using_member_function(Sema* s, u32* decl, u32* inst) {
    const Parser* p = s->p;
    if (p->decls.data[*decl].kind != DeclKind::UsingDecl) return true;
    if (p->scopes.data[p->decls.data[*decl].scope].kind != ScopeKind::Class) return true;
    // One function: the class's own first, which hides one of its type that a using-declaration brings. Of several, which is meant is not chosen
    // here.
    u32 heads[kMostNamespaces] = {};
    u32 insts[kMostNamespaces] = {};
    const u32 count = member_chains(s, *decl, *inst, heads, insts);
    u32 found = 0;
    u32 found_inst = 0;
    QualType type = 0;
    for (u32 h = 0; h < count; ++h) {
        const u32 scope = p->decls.data[heads[h]].scope;
        for (u32 x = heads[h], steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& d = p->decls.data[x];
            if (d.scope != scope || d.kind == DeclKind::UsingDecl || d.kind == DeclKind::Class || d.kind == DeclKind::Enum) continue;
            if (d.kind != DeclKind::Function) return false;
            const QualType own = found != 0 && type == 0 ? decl_type(s, found, found_inst) : type;
            if (found != 0) {
                const QualType other = decl_type(s, x, insts[h]);
                if (own == 0 || other == 0 || is_unresolved(s, own) || is_unresolved(s, other) ||
                    type_without_noexcept(s, own) != type_without_noexcept(s, other))
                    return false;
                type = own;
                continue;
            }
            found = x;
            found_inst = insts[h];
        }
    }
    if (found == 0) return false;
    *decl = found;
    *inst = found_inst;
    return true;
}

bool brought_functions_need_object(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    u32 heads[kMostNamespaces] = {};
    u32 insts[kMostNamespaces] = {};
    const u32 count = member_chains(s, decl, inst, heads, insts);
    u32 found = 0;
    for (u32 h = 0; h < count; ++h) {
        const u32 scope = p->decls.data[heads[h]].scope;
        u32 steps = 0;
        for (u32 x = heads[h]; x != 0; x = p->decls.data[x].prev_named) {
            const Decl& d = p->decls.data[x];
            if (++steps > 64) return false;
            if (d.scope != scope || d.kind == DeclKind::UsingDecl) continue;
            if (d.kind != DeclKind::Function || is_static_member(s, x)) return false;
            ++found;
        }
    }
    return found != 0;
}

const char* overload_why_name(u8 why) {
    switch (why) {
        case kWhyArgument: return "argument";
        case kWhyTooMany: return "too-many";
        case kWhyTemplate: return "template";
        case kWhyClause: return "clause";
        case kWhyConversion: return "conversion";
        case kWhyAmbiguous: return "ambiguous";
        case kWhyNoCandidate: return "no-candidate";
        case kWhyInherited: return "inherited-constructors";
        case kWhyList: return "initializer-list";
        case kWhyClass: return "class";
        default: return "other";
    }
}

namespace {

// With no operand of a class, an operator function is a candidate only if it takes an operand
// of an enumeration as that enumeration or a reference to it ([over.match.oper]/3):
// operator+(const FbxString&, int), brought in by "using namespace fbxsdk;", is none for
// "A::Shift + B::StartShift". (A template not deduced yet is kept.)
void keep_enum_operators(Set* set, const Expr* operands, u32 count) {
    Sema* s = set->s;
    u32 kept = 0;
    for (u32 i = 0; i < set->list.count; ++i) {
        const Candidate& c = set->list.data[i];
        QualType function = c.decl != 0 ? decl_type(s, c.decl, c.inst) : 0;
        bool keep = true;
        if (function != 0 && !is_unresolved(s, function) && canonical_type(s, function).kind == TypeKind::Function) {
            keep = takes_enumeration(s, canonical_type(s, function), operands, count, c.reversed);
        }
        if (keep) set->list.data[kept++] = c;
    }
    set->list.count = kept;
}

}  // namespace

// The conversion functions of class `cls` and its bases that give a function `object` can be called as, each a
// candidate taking the object and then the function's parameters. False where one of them cannot be told.
// `hidden`: what the conversion functions of the classes derived from `cls` on the way to it convert to, which hide
// those of it that convert to the same, [class.conv.fct].
static bool add_surrogates(Set* set, Entity cls, const Expr& object, const Expr* args, u32 argc, u32 base_depth, const QualType* hidden = nullptr,
                           u32 hidden_count = 0) {
    Sema* s = set->s;
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (base_depth > 256 || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    const u32 oq = qt_quals(canonical(s, object.type)) & (kQualConst | kQualVolatile);
    const u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
    QualType declared_here[32] = {};
    u32 declared_count = 0;
    for (u32 i = 0; i < hidden_count; ++i) declared_here[declared_count++] = hidden[i];
    for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) continue;  // (a template names no surrogate)
        const QualType gives = conversion_target(s, x, env);
        if (gives == 0 || is_unresolved(s, gives)) return false;
        bool is_hidden = false;
        for (u32 i = 0; i < hidden_count; ++i) is_hidden = is_hidden || hidden[i] == canonical(s, gives);
        if (declared_count == 32) return false;
        declared_here[declared_count++] = canonical(s, gives);
        if (is_hidden || explicit_in(s, x, env) > 0) continue;  // (an explicit one makes no surrogate)
        Type g = canonical_type(s, gives);
        if (g.kind == TypeKind::LValueRef || g.kind == TypeKind::RValueRef) g = canonical_type(s, g.a);
        if (g.kind == TypeKind::Pointer) g = canonical_type(s, g.a);
        if (g.kind != TypeKind::Function || argc < g.c || (argc > g.c && !(g.flags & (kTypeVariadic | kTypeNoProto)))) continue;
        const QualType own = decl_type(s, x, env);
        if (own == 0 || is_unresolved(s, own)) return false;
        const Type ot = canonical_type(s, own);
        const u32 fq = ((ot.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((ot.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u);
        if ((oq | fq) != fq) continue;
        if (set->list.count >= kMaxCandidates) return false;
        Candidate c;  // plain-data-ok: all but `conv` is zeroed on the next line, and conv is read only below conv_count
        std::memset(static_cast<void*>(&c), 0, offsetof(Candidate, conv));
        c.decl = x;
        c.inst = env;
        c.has_object = true;
        c.result = g.a;
        // (The object is converted to the pointer by the conversion function, a user-defined conversion: an
        // operator() takes it by a standard one, which is better, and between surrogates none is better,
        // [over.ics.rank].)
        c.conv[c.conv_count++] = conv_of(Rank::User);
        bool viable = true;
        bool maybe = false;
        for (u32 i = 0; i < argc && viable; ++i) {
            const Conv conv = i < g.c ? convert_argument(s, args[i], s->type_lists.data[g.b + i]) : conv_of(Rank::Ellipsis);
            viable = conv.rank != Rank::None;
            maybe = maybe || conv.rank == Rank::Unknown;
            c.conv[c.conv_count++] = conv;
        }
        if (!viable) continue;
        c.state = maybe ? kMaybe : kViable;
        set->list.push(c);
    }
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
    for (u32 i = 0; i < base_count; ++i) {
        if (bases[i].decl != 0 &&
            !add_surrogates(set, Entity{bases[i].decl, bases[i].inst}, object, args, argc, base_depth + 1, declared_here, declared_count)) {
            return false;
        }
    }
    return true;
}

// Whether the surrogates of `set`, of which none was chosen, are certainly two of the best: no function is in it twice
// (of a base that is one through two ways), and none depends on a constraint or the object's value category.
static bool surrogates_tied(const Set* set, const OverloadResult& r) {
    Sema* s = set->s;
    if (r.kind == Overload::Chosen || r.why != kWhyAmbiguous || set->list.count < 2) return false;
    for (u32 i = 0; i < set->list.count; ++i) {
        const Candidate& c = set->list.data[i];
        if (c.state != kViable || has_trailing_requires(s, c.decl)) return false;
        const QualType own = decl_type(s, c.decl, c.inst);
        if (own == 0 || (canonical_type(s, own).flags & (kTypeRefLValue | kTypeRefRValue))) return false;
        for (u32 j = 0; j < i; ++j) {
            if (set->list.data[j].decl == c.decl) return false;
        }
    }
    return true;
}

u32 surrogate_function(Sema* s, const Expr& object, const Expr* args, u32 argc, u32* inst, Surrogates* told) {
    if (object.type == 0 || argc >= kMaxArgs) return 0;
    const Type c = canonical_type(s, object.type);
    if (c.kind != TypeKind::Record) return 0;
    for (u32 i = 0; i < argc; ++i) {
        if (args[i].type == 0 || is_unresolved(s, args[i].type)) return 0;
    }
    Temp temp = temp_begin(&s->scratch);
    Set set = {};
    set.s = s;
    set.list.init(&s->scratch, 8);
    u32 found = 0;
    const bool all = add_surrogates(&set, Entity{c.a, c.d}, object, args, argc, 0);
    if (all && set.list.count == 0 && told != nullptr) *told = Surrogates::None;
    if (all && set.list.count != 0) {
        const OverloadResult r = choose(&set);
        if (r.kind == Overload::Chosen) {
            found = r.decl;
            *inst = r.inst;
        }
        if (told != nullptr && surrogates_tied(&set, r)) *told = Surrogates::Tied;
    }
    temp_end(temp);
    return found;
}

static void find_makers(Sema* s, OverloadResult* chosen, const Expr* args, u32 argc, u32 skip);

// resolve_operator's answer for an operator at token `operator_at` (0: not known), of what is declared before `before` where that is
// not 0. `adl_all`: and of all the operands' namespaces declare.
static OverloadResult operator_result(Sema* s, u32 function, u32 name, const Expr* operands, u32 count, bool with_reversed, u32 operator_at, u32 before, bool adl_all) {
    OverloadResult out = {};
    out.kind = Overload::Unknown;
    out.why = kWhyArgument;
    if (count == 0 || count > 2) return out;
    for (u32 i = 0; i < count; ++i) {
        if (operands[i].type == 0 || is_unresolved(s, operands[i].type)) return out;
    }
    if (s->p->before_cxx20) with_reversed = false;
    // Remembered: the same operator meets the same operand types over and over, and each time
    // every operator function of that name in sight is a candidate. The answer depends on the
    // operands and on the namespace the expression is in, which is where lookup starts.
    const Parser* p = s->p;
    u32 scope = function != 0 ? p->decls.data[function].scope : 0;
    while (scope != 0 && p->scopes.data[scope].kind != ScopeKind::Namespace) scope = p->scopes.data[scope].parent;
    u64 key = hash_u64((u64{name} << 32) | scope) ^ (with_reversed ? 0x9E3779B97F4A7C15ull : 0);
    if (before != 0) key = hash_u64(key ^ (u64{before} << 1) ^ (adl_all ? 1 : 0) ^ 0xB5297A4D3F84D5B5ull);
    // (And on the using-directives of the blocks around it: gtest's "using namespace
    // ::testing::internal2; *os << value;".)
    u32 local[16] = {};
    u32 local_count = block_directives(s, function, operator_at, local, 16);
    for (u32 i = 0; i < local_count; ++i) key = hash_u64(key ^ (u64{local[i]} << 24) ^ 0xD6E8FEB86659FD93ull);
    u32 using_named[8] = {};
    u32 using_count = block_operator_usings(s, function, operator_at, parse_names_until(p, before), name, Str{}, using_named, 8);
    for (u32 i = 0; i < using_count; ++i) key = hash_u64(key ^ (u64{using_named[i]} << 20) ^ 0x7C0F3A5B91D2E864ull);
    for (u32 i = 0; i < count; ++i) {
        u64 operand = (u64{canonical(s, operands[i].type)} << 16) | (u64{operands[i].bit_width} << 4) | (u64{operands[i].category} << 1) | u64{operands[i].is_null};
        key = hash_u64(key ^ operand ^ (u64{i} << 60));
    }
    // (Not one with a list in braces, "v -= {1, 2}", or a set of templates "&f", which the key
    // does not tell from an operand of the type it has.)
    bool remembered = true;
    for (u32 i = 0; i < count; ++i) remembered = remembered && !operands[i].is_list && operands[i].address_set == 0 && !operands[i].takes_address;
    const u32 words = (sizeof(OverloadResult) + 7) / 8;
    if (const u32* known = remembered ? s->operator_results.find(key) : nullptr) {
        std::memcpy(static_cast<void*>(&out), s->operator_result_words.data + *known, sizeof(OverloadResult));
        return out;
    }
    const u32 pointers_before = s->numbers_to_pointers;
    u32 cut_before = s->models_cut;
    Temp temp = temp_begin(&s->scratch);
    Set set = {};
    set.s = s;
    set.list.init(&s->scratch, 32);
    set.directives_at = local_count != 0 || using_count != 0 ? operator_at : 0;
    set.before = before;
    set.until = parse_names_until(p, before);
    set.adl_all = adl_all;
    bool members_only = name == kNameOperatorCall || name == kNameOperatorSubscript || name == kNameOperatorTok + static_cast<u32>(Tok::Equal) ||
                        name == kNameOperatorTok + static_cast<u32>(Tok::Arrow);
    bool any_class = false;
    for (u32 i = 0; i < count; ++i) {
        const TypeKind kind = canonical_type(s, operands[i].type).kind;
        any_class = any_class || kind == TypeKind::Record || kind == TypeKind::Closure;
    }
    set.no_class = !any_class;
    add_member_candidates(&set, name, &operands[0], operands + 1, count - 1, false);
    if (!members_only) add_nonmember_candidates(&set, function, name, operands, count, false);
    if (with_reversed && count == 2) {
        Expr swapped[2] = {operands[1], operands[0]};
        set.reversed_equal = name == kNameOperatorTok + static_cast<u32>(Tok::EqualEqual);
        add_member_candidates(&set, name, &swapped[0], swapped + 1, 1, true);
        add_nonmember_candidates(&set, function, name, swapped, 2, true);
    }
    const bool gives = any_class && count == 2 && name == kNameOperatorTok + static_cast<u32>(Tok::EqualEqual) && !s->p->before_cxx20;
    if (gives) {
        const Expr swapped[2] = {operands[1], operands[0]};
        add_given_equality(&set, operands, false);
        if (with_reversed) add_given_equality(&set, swapped, true);
    }
    if (!any_class) keep_enum_operators(&set, operands, count);
    out = choose(&set);
    out.given = gives && out.kind == Overload::Chosen && out.decl != 0 && s->p->decls.data[out.decl].name != name;
    out.number_to_pointer = s->numbers_to_pointers != pointers_before;
    find_makers(s, &out, operands, count, out.decl != 0 && s->p->scopes.data[s->p->decls.data[out.decl].scope].kind == ScopeKind::Class && !has_explicit_object_param(s->p, out.decl) ? 1 : 0);
    out.latest = set.latest;
    out.latest_far = set.latest_far;
    temp_end(temp);
    // Not an answer that is unknown inside a concept's question, where depth can cut one short.
    // Nor one for which a candidate was left out because its own concept was being asked about
    // (Unreal's two adapters between FArchive and structured archives each ask whether the
    // other applies): outside that question the candidate is there.
    if (remembered && (s->unevaluated == 0 || out.kind != Overload::Unknown) && s->models_cut == cut_before) {
        u32 at = s->operator_result_words.count;
        for (u32 i = 0; i < words; ++i) s->operator_result_words.push(0);
        std::memcpy(static_cast<void*>(s->operator_result_words.data + at), &out, sizeof(OverloadResult));
        s->operator_results.put(key, at);
    }
    return out;
}

// Whether a value of class type is made a `to` by two conversion functions alike, neither the better, [over.match.conv].
bool converts_by_several(Sema* s, const Expr& value, QualType to) {
    const Type c = canonical_type(s, value.type);
    if (c.kind != TypeKind::Record) return false;
    const Conv made = convert_argument(s, value, to);
    return made.rank == Rank::User && made.user_several;
}

// Whether a constructor of the class is declared "explicit", or "explicit(...)" which may be.
static bool has_explicit_constructor(Sema* s, QualType self) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, self);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return true;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        if (p->decls.data[x].scope == scope && has_keyword(s, x, Kw::explicit_)) return true;
    }
    return false;
}

// Whether class `self` (canonical) declares an operator= that takes exactly `param`.
static bool declares_assignment_from(Sema* s, QualType self, QualType param) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, self);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal))) : nullptr;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        if (p->decls.data[x].scope != scope || p->decls.data[x].kind != DeclKind::Function) continue;
        const QualType type = decl_type(s, x, env);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind == TypeKind::Function && ft.c == 1 && canonical(s, s->type_lists.data[ft.b]) == canonical(s, param)) return true;
    }
    return false;
}

// Whether class `self` declares a copy or move assignment whose requires-clause does not hold: it is given none all the same, though
// that one takes nothing, "C& operator=(const C&) requires (N != 3);".
static bool declares_refused_assignment(Sema* s, QualType self) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, self);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why) || p->decls.data[def].own_scope == 0) return false;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* found = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function || (d.flags & kDeclTemplated) || !has_trailing_requires(s, x)) continue;
        // (One that takes another type, "operator=(int)", leaves the class what it is given.)
        const QualType type = decl_type(s, x, env);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != 1) continue;
        const QualType param = s->type_lists.data[ft.b];
        const Type taken = canonical_type(s, param);
        const QualType of = taken.kind == TypeKind::LValueRef || taken.kind == TypeKind::RValueRef ? taken.a : param;
        if ((canonical(s, of) & ~kQualMask) == (canonical(s, self) & ~kQualMask) && trailing_clause_holds(s, x, env) == 0) return true;
    }
    return false;
}

// Whether an object of class `cls` would be made of `value`, which is of no class, by two of its constructors alike.
bool made_by_several(Sema* s, QualType cls, const Expr& value) {
    if (canonical_type(s, cls).kind != TypeKind::Record || value.type == 0 || is_unresolved(s, value.type) ||
        canonical_type(s, value.type).kind == TypeKind::Record)
        return false;
    const OverloadResult made = resolve_constructor(s, cls, &value, 1, true, false);
    return made.kind != Overload::Chosen && made.kind != Overload::None && made.surely_ambiguous;
}

// "a = b" of a class that declares operator= but not its copy or move assignment, or none where a base does: what is weighed
// is what the class declares and the assignments it is given, a base's being hidden by those, [class.copy.assign]. `*told`
// is Nothing for any other class, and where that is not told. `operands[0]` is of the class.
// (`outside`: asked for one that is no member or friend, to which a base that is not public is none. Where one that is given is
// chosen, `implicit` says whether it is the copy or the move, and the value is of the class it is of. operands[1] may be a list in
// braces, but not for one from outside.)
OverloadResult assignment_with_implicit(Sema* s, const Expr* operands, bool outside, AssignmentTold* told) {
    OverloadResult out = {};
    out.kind = Overload::Unknown;
    *told = AssignmentTold::Nothing;
    const Type c = canonical_type(s, operands[0].type);
    const QualType self = canonical(s, operands[0].type) & ~kQualMask;
    bool can_move = false;
    bool templates = false;
    BroughtBases brought = {};
    const bool list = operands[1].is_list && !outside;
    if (c.kind == TypeKind::Record && !operands[1].is_list && operands[1].type != 0 && !is_unresolved(s, operands[1].type) && operands[1].address_set == 0 && declares_refused_assignment(s, self) &&
        resolve_operator(s, 0, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false).kind == Overload::None) {
        out.kind = Overload::None;
        *told = AssignmentTold::Refusal;
        return out;
    }
    if (c.kind != TypeKind::Record || (!list && (operands[1].type == 0 || is_unresolved(s, operands[1].type) || operands[1].is_list)) || operands[1].address_set != 0 ||
        (qt_quals(canonical(s, operands[0].type)) & kQualVolatile) || !weighs_given_assignments(s, self, &can_move, &templates, &brought)) {
        return out;
    }
    // (A copy deleted by a member that can still be moved leaves the move to be told: not judged here.)
    // (A const object takes none of those it is given.)
    const bool constant = (qt_quals(canonical(s, operands[0].type)) & kQualConst) != 0;
    can_move = can_move && ((!list && operands[1].category == kLvalue) || !move_deleted_by_parts(s, self, true));
    int deleted = constant ? 0 : implicit_assignment_deleted(s, self);
    // (A class that declares a move assignment has a copy assignment all the same, a deleted one, which is weighed.)
    const bool own_deleted = brought.declares_own && deleted == 3;
    if (deleted == 3) deleted = 1;
    if (brought.declares_own && !own_deleted && deleted > 0) deleted = 0;
    // (Of an expression it is: the move is there, and where the copy is chosen all the same nothing is told.)
    const bool moves_only = deleted == 1 && can_move && !own_deleted;
    // (An object of the class that is no rvalue, or is const, is copied whether the move is there or not.)
    // (Of the class or of one derived from it, and alone in braces too.)
    const bool alone =
        list && operands[1].list_count == 1 && operands[1].list_items == 0 && operands[1].list_inner == 0 && operands[1].designated == 0;
    const Expr source = alone ? list_element(s, operands[1]) : list ? Expr{} : operands[1];
    const Type sc = source.type != 0 && !source.is_list && !is_unresolved(s, source.type) ? canonical_type(s, source.type) : Type{};
    bool of_class = sc.kind == TypeKind::Record && (canonical(s, source.type) & ~kQualMask) == self;
    Why source_why = Why::None;
    if (sc.kind == TypeKind::Record && !of_class && !is_base_of(s, Entity{c.a, c.d}, Entity{sc.a, sc.d}, &of_class, &source_why, 0)) of_class = false;
    const bool copied = of_class && (source.category == kLvalue || (qt_quals(canonical(s, source.type)) & kQualConst) != 0);
    if (deleted < 0) return out;
    if (moves_only) deleted = 0;
    bool brought_deleted[kBroughtBases] = {};
    for (u32 i = 0; i < brought.count && !constant; ++i) {
        const int state = implicit_assignment_deleted(s, brought.types[i]);
        if (state != 0 && state != 1 && state != 3) return out;
        brought_deleted[i] = state != 0;
    }
    Temp temp = temp_begin(&s->scratch);
    Set set = {};
    set.s = s;
    set.list.init(&s->scratch, 32);
    if (templates) add_member_candidates(&set, kNameOperatorTok + static_cast<u32>(Tok::Equal), &operands[0], operands + 1, 1, false);
    // (A using-declaration of a base that declares none stands for those given alone, which are added below: not the
    // one it is otherwise told as, which takes nothing that is known.)
    if (brought.count != 0) {
        u32 kept = 0;
        for (const Candidate& one : set.list) {
            if (one.conv_count != 0 || one.is_template) set.list.data[kept++] = one;
        }
        set.list.count = kept;
    }
    // (The object, of an assignment with no ref-qualifier: an rvalue binds as an lvalue does.)
    Expr object = operands[0];
    object.category = kLvalue;
    Conv bound = convert_argument(s, object, type_reference(s, self, false));
    // (So "operator=(U) &&" is no better for an rvalue.)
    bound.implicit_object = true;
    // (A move that is defaulted and deleted is no candidate, [class.copy.assign]. The class's own, then those of the base.)
    const u32 own_count = constant ? 0u : brought.declares_own ? (own_deleted ? 1u : 0u) : can_move && deleted == 0 ? 2u : 1u;
    for (u32 i = 0; i < own_count + (constant ? 0u : brought.count * 2); ++i) {
        const u32 from = i < own_count ? 0 : (i - own_count) / 2;
        const u32 move = i < own_count ? i : (i - own_count) % 2;
        if (i >= own_count && move != 0 && !brought.moves[from]) continue;
        const QualType taken = i < own_count ? self : brought.types[from];
        if (outside && base_is_not_public(s, operands[1].type, taken)) continue;
        // (What the class declares itself hides one brought in that takes the same, [namespace.udecl]/14.)
        const QualType param = type_reference(s, move != 0 ? taken : taken | kQualConst, move != 0);
        if (i >= own_count && declares_assignment_from(s, self, param)) continue;
        if (move != 0 && i >= own_count && move_deleted_by_parts(s, taken, true)) continue;
        const Conv given = convert_argument(s, operands[1], param);
        if (given.rank == Rank::None) continue;
        Candidate made = {};
        made.implicit = move != 0 ? kImplicitMove : kImplicitCopy;
        made.result = type_reference(s, taken, false);
        made.state = given.rank == Rank::Unknown ? kMaybe : kViable;
        made.has_object = true;
        made.conv[made.conv_count++] = bound;
        made.conv[made.conv_count++] = given;
        if (given.rank == Rank::User) made.conv[1].maker_class = made_by_constructor_of(s, operands[1], param, &made.conv[1].user_several);
        // (A constructor of a base that both inherit makes either from a list, as from a value.)
        if (list && given.rank == Rank::User && given.list_class != 0 && given.list_class != kListAggregate) {
            made.conv[1].list_class = list_constructor_class(s, given.list_class, operands[1]);
        }
        set.list.push(made);
    }
    out = choose(&set);
    // (One that may not be named from outside, chosen: no assignment to be had.)
    const QualType of = out.kind == Overload::Chosen && out.implicit != kImplicitNone ? canonical(s, out.value.type) & ~kQualMask : 0;
    for (u32 i = 0; i < brought.count && outside && of != 0 && of != self; ++i) {
        if (brought.types[i] == of && brought.hidden[i]) out.kind = Overload::None;
    }
    // (Each declared one and each one given the better for one operand: an assignment it is given is compared as any function is.)
    if (out.kind != Overload::Chosen) {
        u32 pairs = 0;
        bool all = true;
        for (const Candidate& d : set.list) {
            if (d.implicit != kImplicitNone) continue;
            for (const Candidate& given : set.list) {
                if (given.implicit == kImplicitNone) continue;
                Candidate as_any = given;
                as_any.implicit = kImplicitNone;
                ++pairs;
                all = all && d.state == kViable && given.state == kViable && better_crosswise(s, d, as_any);
            }
        }
        if (pairs != 0 && all) out.surely_ambiguous = true;
        // (Each takes the value through a conversion function or a constructor, not all through one, and the object alike:
        // none is the better, [over.ics.rank]/3.3.)
        bool made = set.list.count >= 2;
        bool apart = false;
        for (const Candidate& one : set.list) {
            made = made && one.state == kViable && one.conv[1].rank == Rank::User && compare_conv(one.conv[0], set.list.data[0].conv[0]) == 0;
            // (Nor are objects that a list in braces makes of two classes told apart.)
            apart = apart || (made && list && one.conv[1].list_class != set.list.data[0].conv[1].list_class && one.conv[1].list_class != 0 && set.list.data[0].conv[1].list_class != 0);
            apart = apart || (made && (one.conv[1].user_several || one.conv[1].user_fn != set.list.data[0].conv[1].user_fn || made_apart(s, one, 1, set.list.data[0], 1)));
        }
        // (Or two through the one constructor of a base, which both classes inherit: "C&&" and "Base&&" of a number.)
        for (u32 i = 0; made && !apart && i < set.list.count; ++i) {
            for (u32 k = 0; k < i && !apart; ++k) {
                const Conv& x = set.list.data[i].conv[1];
                const Conv& y = set.list.data[k].conv[1];
                const bool of_one = (x.maker_class != 0 && x.maker_class == y.maker_class) ||
                                    (list && x.list_class != 0 && x.list_class != kListAggregate && x.list_class == y.list_class);
                apart = of_one && x.rref == y.rref && compare_conversions(s, set.list.data[i], 1, set.list.data[k], 1) == 0;
            }
        }
        // (Or the class of each by two of its constructors alike.)
        for (u32 i = 0; made && !apart && !list && i < set.list.count && (i == 0 || made); ++i) {
            const Candidate& one = set.list.data[i];
            const QualType to = one.implicit != kImplicitNone ? canonical_type(s, one.result).a : converted_to(s, one, 1);
            made = to != 0 && made_by_several(s, canonical(s, to) & ~kQualMask, operands[1]);
            if (made && i + 1 == set.list.count) apart = true;
        }
        if (made && apart) out.surely_ambiguous = true;
    }
    // (All there is told of each, and none takes the value.)
    bool all_told = !set.overflow;
    for (const Candidate& one : set.list) all_told = all_told && one.state == kViable;
    const bool empty = set.list.count == 0;
    temp_end(temp);
    if (moves_only && of == self && out.implicit == kImplicitCopy) {
        const u8 worst = out.worst;
        out = {};
        out.kind = Overload::Unknown;
        // (Deleted, whether the move is there or not.)
        out.surely_none = all_told;
        if (copied && all_told) {
            out.kind = Overload::None;
            *told = AssignmentTold::Refusal;
        }
        out.implicit = kImplicitCopy;
        out.worst = worst;
        return out;
    }
    // (Where the class declares no operator=, an assignment it is given may yet be deleted by what is not looked at here, or
    // take only what is not const.)
    *told = templates ? AssignmentTold::All : AssignmentTold::Refusal;
    if (out.kind == Overload::Chosen && out.implicit == kImplicitCopy && of == self && deleted != 0) out.kind = Overload::None;
    bool gone = out.kind == Overload::None && out.implicit == kImplicitCopy && of == self;
    for (u32 i = 0; i < brought.count && of != self; ++i)
        gone = gone || (brought_deleted[i] && out.implicit == kImplicitCopy && brought.types[i] == of);
    if (gone) out.kind = Overload::None;
    out.surely_none = all_told && (empty || gone);
    // (Chosen for an object that two constructors make, neither the better: weighed as any conversion is, and ill-formed then.)
    // (An explicit constructor makes no operand, and is weighed there all the same: not told where the class has one.)
    if (out.kind == Overload::Chosen && of == self && !list && canonical_type(s, operands[1].type).kind != TypeKind::Record &&
        !has_explicit_constructor(s, self) &&
        (operands[1].is_null ? expr_converts(s, operands[1], self) : class_constructible_from(s, self, operands[1])) == 0) {
        out.kind = Overload::None;
    }
    return out;
}

Assigns what_assigns(Sema* s, const Expr* operands) {
    AssignmentTold told = AssignmentTold::Nothing;
    const OverloadResult r = assignment_with_implicit(s, operands, false, &told);
    // (Where only a refusal is told and none is chosen, what the class declares is asked below: one of them written "= delete" for
    // other arguments, "requires"-ed away, does not make the rest untold.)
    if (r.surely_none || (told != AssignmentTold::Nothing && !(told == AssignmentTold::Refusal && r.kind == Overload::None))) {
        if (!r.surely_none) return Assigns::Untold;
        // (The copy of a class that declares its move: chosen, and deleted whatever its members are.)
        const QualType self = canonical(s, operands[0].type) & ~kQualMask;
        if (r.implicit == kImplicitCopy && r.value.type != 0 && (canonical(s, r.value.type) & ~kQualMask) == self && implicit_assignment_deleted(s, self) == 3) return Assigns::DeclaredDeleted;
        if (r.implicit != kImplicitNone) return r.worst == 3 ? Assigns::DeletedOfMade : Assigns::Deleted;
        return told == AssignmentTold::All ? Assigns::Nothing : Assigns::Untold;
    }
    // (A class that declares its copy or move assignment, or one not told above: what it declares, all of it seen.)
    const Type c = canonical_type(s, operands[0].type);
    bool declares = false;
    bool can_move = false;
    bool templates = false;
    if (c.kind != TypeKind::Record || operands[1].type == 0 || is_unresolved(s, operands[1].type) || operands[1].is_list || operands[1].address_set != 0 ||
        (qt_quals(canonical(s, operands[0].type)) & (kQualConst | kQualVolatile)) || !assignment_members(s, canonical(s, operands[0].type) & ~kQualMask, &declares, &can_move, &templates) ||
        !declares || class_uses_base_assignment(s, canonical(s, operands[0].type) & ~kQualMask)) {
        return Assigns::Untold;
    }
    const u32 name = kNameOperatorTok + static_cast<u32>(Tok::Equal);
    const OverloadResult declared = resolve_operator(s, 0, name, operands, 2, false);
    const DeclSyntax* syntax = declared.kind == Overload::Chosen && declared.decl != 0 ? syntax_or_null(s, declared.decl) : nullptr;
    if (syntax != nullptr && (syntax->extra & kSyntaxDeleted)) return Assigns::DeclaredDeleted;
    if (declared.kind == Overload::Chosen && declared.decl != 0 && declared.worst == 3 && canonical_type(s, operands[1].type).kind == TypeKind::Builtin) {
        // (Chosen for an object that two constructors make of a number: ill-formed then.)
        const QualType type = decl_type(s, declared.decl, declared.inst);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind == TypeKind::Function && ft.c == 1 && class_made_two_ways(s, operands[1], s->type_lists.data[ft.b])) return Assigns::OperandTied;
    }
    if (declared.kind != Overload::None) return declared.kind != Overload::Chosen && declared.why == kWhyAmbiguous && declared.surely_ambiguous ? Assigns::Several : Assigns::Untold;
    Temp temp = temp_begin(&s->scratch);
    Set set = {};
    set.s = s;
    set.list.init(&s->scratch, 32);
    add_member_candidates(&set, name, &operands[0], operands + 1, 1, false);
    const bool none = set.list.count == 0 && !set.overflow;
    temp_end(temp);
    return none ? Assigns::Nothing : Assigns::Untold;
}

// The declarations of `name` unqualified lookup finds from namespace scope `scope` outwards, its using-directives
// followed: the head of each namespace's chain of them at the first level that has any. How many, up to `cap`.
u32 namespace_overload_heads(Sema* s, u32 scope, u32 name, u32* heads, u32 cap) {
    const Parser* p = s->p;
    // (Named in a function's body: from the namespace around the function, with what its blocks' directives bring. Only
    // where that finds what is in `scope`: the name asked of may not be the last one typed.)
    for (u32 from = s->name_from;; from = 0) {
        u32 local[16] = {};
        const u32 local_count = from != 0 ? block_directives(s, from, s->name_before, local, 16) : 0;
        NamespaceLevels levels = {};
        for (u32 sc = from != 0 ? p->decls.data[from].scope : scope; sc != 0; sc = p->scopes.data[sc].parent) {
            if (p->scopes.data[sc].kind != ScopeKind::Namespace) continue;
            next_level(p, sc, local, local_count, &levels, 0);
            u32 count = 0;
            bool holds_scope = false;
            for (u32 i = 0; i < levels.level_count && count < cap; ++i) {
                const u32* found = p->names.find((u64{levels.level[i]} << 32) | name);
                if (found == nullptr || *found == 0) continue;
                heads[count++] = *found;
                holds_scope = holds_scope || levels.level[i] == scope;
            }
            if (count == 0) continue;
            if (holds_scope || from == 0) return count;
            break;
        }
        if (from == 0) return 0;
    }
}

static OverloadResult resolve_operator_functions(Sema* s, u32 function, u32 name, const Expr* operands, u32 count, bool with_reversed) {
    const u32 operator_at = s->operator_tok;
    const bool adl_all = s->operator_adl_all;
    s->operator_tok = 0;
    s->operator_adl_all = false;
    const u32 node = s->operator_node;
    s->operator_node = 0;
    // (The answer all declarations give is the one remembered for every place. Only where a later one took part in it are
    // those declared before the operator asked by themselves.)
    const OverloadResult all = operator_result(s, function, name, operands, count, with_reversed, operator_at, 0, false);
    if (operator_at == 0 || operator_at >= all.latest) return all;
    // (In a template's instance, one that does not depend on the template is settled where it is written, [temp.nondep].)
    const bool in_whole = adl_all && (node == 0 || !surely_independent(s, node, 0));
    if (in_whole && operator_at >= all.latest_far) return all;
    const OverloadResult settled = operator_result(s, function, name, operands, count, with_reversed, operator_at, operator_at, in_whole);
    // (Where no operator function is chosen there, clang-cl looks again in the instance.)
    if (in_whole || !adl_all || settled.kind != Overload::None) return settled;
    return operator_result(s, function, name, operands, count, with_reversed, operator_at, operator_at, true);
}

OverloadResult resolve_operator(Sema* s, u32 function, u32 name, const Expr* operands, u32 count, bool with_reversed) {
    const OverloadResult r = resolve_operator_functions(s, function, name, operands, count, with_reversed);
    // Two values of one enumeration compared: the built-in operator, which is no template, is better than a function template
    // that takes them as they are ([over.match.best], [over.built]). So "a == b" of an enumeration beside a "template <class T>
    // bool operator==(const T&, const T&)" of its namespace is the built-in one.
    if (r.kind != Overload::Chosen || count != 2 || r.worst != 1 || r.decl == 0 || name < kNameOperatorTok ||
        s->p->decls.data[s->p->decls.data[r.decl].parent].kind != DeclKind::FunctionTemplate) {
        return r;
    }
    const Tok op = static_cast<Tok>(name - kNameOperatorTok);
    if (op != Tok::EqualEqual && op != Tok::ExclaimEqual && op != Tok::Less && op != Tok::Greater && op != Tok::LessEqual && op != Tok::GreaterEqual && op != Tok::Spaceship) return r;
    if (canonical_type(s, operands[0].type).kind != TypeKind::Enum || (canonical(s, operands[0].type) & ~kQualMask) != (canonical(s, operands[1].type) & ~kQualMask)) return r;
    OverloadResult none = {};
    none.kind = Overload::None;
    return none;
}

static bool add_surrogates(Set* set, Entity cls, const Expr& object, const Expr* args, u32 argc, u32 base_depth, const QualType* hidden,
                           u32 hidden_count);

// The types an operand of a built-in operator may be taken as: its own, or those the conversion functions of its class give.
struct OperandTypes {
    QualType types[2 * kConversionsKept + 2];
    u32 count;
};
UC_ASSERT_PLAIN_DATA(OperandTypes);

// The arithmetic types an operand is taken as by the built-in operators.
static const Builtin kPromoted[] = {Builtin::Int,       Builtin::Long,  Builtin::LongLong, Builtin::UInt,      Builtin::ULong,
                                    Builtin::ULongLong, Builtin::Float, Builtin::Double,   Builtin::LongDouble};

static bool has_operand_type(const OperandTypes& list, QualType type) {
    for (u32 i = 0; i < list.count; ++i) {
        if (list.types[i] == type) return true;
    }
    return false;
}

static void add_operand_type(OperandTypes* out, QualType type) {
    if (has_operand_type(*out, type)) return;
    out->types[out->count++] = type;
}

// The conversion function templates of class `cls` and its bases: how many are written "operator T()" of any type, into `*to_any`, and
// "operator T*()", into `*to_pointer`. False where one is written another way or has more than its one plain parameter. An explicit one
// is left out, or with `contextual` counts where it may give a bool. *to_lvalue is set where one returns an lvalue. With `not_to_class`,
// one to a class that names no parameter, "template <class S> operator Other(this S&&)", is left out too: no number or pointer is made of it.
// With `some` one written "operator T()" that takes only some types, by a constraint, a default argument or an explicit that asks of its type,
// is counted there; else false where there is one. One that is deleted counts as another with `deleted_too`, else false where there is one.
static bool conversion_templates(Sema* s, Entity cls, bool contextual, u32* to_any, u32* to_pointer, u32 depth, bool* to_lvalue = nullptr,
                                 bool not_to_class = false, u32* some = nullptr, bool deleted_too = false) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > 64 || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::FunctionTemplate) continue;
        if (d.target == 0 || p->decls.data[d.target].kind != DeclKind::Function) return false;
        const int is_explicit = explicit_in(s, d.target, env);
        bool limited = has_trailing_requires(s, d.target) || is_explicit < 0;
        if (limited && some == nullptr) return false;
        if (is_explicit == 1 && !contextual) continue;
        const DeclSyntax* syntax = syntax_or_null(s, d.target);
        if (syntax == nullptr || (!deleted_too && (syntax->extra & kSyntaxDeleted))) return false;
        const QualType target = conversion_target(s, d.target, env);
        if (target == 0) return false;
        Type written = canonical_type(s, target);
        if (written.kind == TypeKind::LValueRef || written.kind == TypeKind::RValueRef) written = canonical_type(s, written.a);
        const bool lvalue = canonical_type(s, target).kind == TypeKind::LValueRef;
        const bool pointer = written.kind == TypeKind::Pointer;
        if (pointer) written = canonical_type(s, written.a);
        if (not_to_class && written.kind == TypeKind::Record && !is_unresolved(s, target)) continue;
        if (written.kind != TypeKind::Param) return false;
        if (lvalue && to_lvalue != nullptr) *to_lvalue = true;
        // ("<class T>": no other parameter, no default argument and no constraint.)
        const u32 named = p->decls.data[written.a].tok;
        limited = limited || named < 2 || !tok_is(s, named - 2, Tok::Less) || !tok_is(s, named + 1, Tok::Greater) ||
                  kw_at(s, named + 2) == Kw::requires_ || (kw_at(s, named - 1) != Kw::class_ && kw_at(s, named - 1) != Kw::typename_);
        if (limited) {
            if (some == nullptr || pointer) return false;
            ++*some;
            continue;
        }
        // (An explicit one counts for a condition only as it gives the bool itself.)
        if (is_explicit == 1 && pointer) continue;
        ++*(pointer ? to_pointer : to_any);
    }
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
    for (u32 i = 0; i < base_count; ++i) {
        const Entity base = {bases[i].decl, bases[i].inst};
        if (base.decl == 0 || !conversion_templates(s, base, contextual, to_any, to_pointer, depth + 1, to_lvalue, not_to_class, some, deleted_too))
            return false;
    }
    return true;
}

bool may_convert_by_template(Sema* s, QualType type, bool some_too) {
    const Type c = canonical_type(s, type);
    u32 to_any = 0;
    u32 to_pointer = 0;
    u32 some = 0;
    return c.kind == TypeKind::Record &&
           (!conversion_templates(s, Entity{c.a, c.d}, false, &to_any, &to_pointer, 0, nullptr, false, some_too ? nullptr : &some) ||
            to_any + to_pointer != 0);
}

// False where they are not all known. *to_any_type is set where its class has a template "operator T()", *to_some where that takes only some.
static bool operand_types(Sema* s, const Expr& operand, OperandTypes* out, bool* to_any_type, bool* to_some) {
    const Type c = canonical_type(s, operand.type);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (c.kind == TypeKind::Record) {
        u32 to_any = 0;
        u32 to_pointer = 0;
        // (A class that is never defined, or a template's that is not, converts to nothing.)
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        if (c.a != 0 && !class_pattern(s, c.a, c.d, &def, &env, &why) && why == Why::Incomplete) return true;
        u32 some = 0;
        if (!conversion_templates(s, Entity{c.a, c.d}, false, &to_any, &to_pointer, 0, nullptr, true, &some, true) || to_any + to_pointer > 1)
            return false;
        *to_some = some != 0;
        if (!all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count)) return false;
        *to_any_type = to_any != 0;
    } else if (c.kind == TypeKind::Closure) {
        // (A lambda: a pointer to its function. None of one that captures something, nor of a generic one, whose conversion function is a template.)
        if (!tok_is(s, s->p->nodes.data[c.a].tok + 1, Tok::RSquare)) return true;
        const QualType function = closure_pointed_function(s, canonical(s, operand.type) & ~kQualMask);
        if (function == 0) return lambda_generic(s, c.a, c.d) == 1;
        found[count++].target = type_pointer(s, function);
    } else {
        found[count++].target = canonical(s, operand.type);
    }
    for (u32 i = 0; i < count; ++i) {
        if (found[i].is_explicit) continue;
        Type t = canonical_type(s, found[i].target);
        QualType type = canonical(s, found[i].target);
        if (t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef) {
            type = canonical(s, t.a);
            t = canonical_type(s, type);
        }
        if (t.kind == TypeKind::Array) type = type_pointer(s, t.a);
        if (t.kind == TypeKind::Function) type = type_pointer(s, type & ~kQualMask);
        type = canonical(s, type) & ~kQualMask;
        switch (t.kind) {
            case TypeKind::Record: continue;
            case TypeKind::Array: case TypeKind::Function: case TypeKind::Pointer: case TypeKind::MemberPointer: add_operand_type(out, type); break;
            case TypeKind::Enum: case TypeKind::Builtin: {
                if (t.kind == TypeKind::Enum || t.builtin == Builtin::NullPtr) add_operand_type(out, type);
                Expr value = {};
                value.type = type;
                const Builtin number = expr_promoted(s, value);
                if (number != Builtin::None) add_operand_type(out, canonical(s, type_builtin(s, number)));
                if (number == Builtin::None && t.kind == TypeKind::Builtin && t.builtin != Builtin::NullPtr && t.builtin != Builtin::Void) return false;
                break;
            }
            default: return false;
        }
    }
    return true;
}

// Whether what `operand`, of a class, is made by its conversion function `fn` is a whole number, or an enumeration that is one.
static bool gives_whole_number(Sema* s, const Expr& operand, u32 fn) {
    const Type c = canonical_type(s, operand.type);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    // (A template among them gives the whole number that is wanted.)
    if (c.kind != TypeKind::Record || fn == 0 || !all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count)) return true;
    for (u32 i = 0; i < count; ++i) {
        if (found[i].decl != fn) continue;
        const Expr given = expr_of_declared(s, found[i].target, false);
        const Type t = given.type != 0 ? canonical_type(s, given.type) : Type{};
        if (t.kind == TypeKind::Builtin && !builtin_is_integer(t.builtin)) return false;
    }
    return true;
}

// Whether what `operand`, of a class, is made by its conversion function `fn` is a pointer to a function.
static bool gives_function(Sema* s, const Expr& operand, u32 fn) {
    const Type c = canonical_type(s, operand.type);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (c.kind != TypeKind::Record || !all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count)) return false;
    for (u32 i = 0; i < count; ++i) {
        if (found[i].decl != fn) continue;
        const Expr given = expr_of_declared(s, found[i].target, false);
        const Type t = given.type != 0 ? canonical_type(s, given.type) : Type{};
        return t.kind == TypeKind::Function || (t.kind == TypeKind::Pointer && canonical_type(s, t.a).kind == TypeKind::Function);
    }
    return false;
}

// Adds the built-in operator `op` that takes `a` and `b` (0: one operand).
static void add_built_in(Set* set, const Expr* operands, QualType a, QualType b, bool to_bool) {
    Sema* s = set->s;
    Candidate made = {};
    made.built_in = true;
    made.result = type_builtin(s, Builtin::Bool);
    made.state = kViable;
    const QualType types[2] = {a, b};
    // (Not one with the parameters of an operator function that is no member and no template, [over.match.oper]/3.3.)
    for (const Candidate& c : set->list) {
        if (c.built_in || c.is_template || c.has_object || c.decl == 0) continue;
        const QualType type = decl_type(s, c.decl, c.inst);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != (b != 0 ? 2u : 1u)) continue;
        bool same = true;
        for (u32 i = 0; i < ft.c; ++i) same = same && canonical(s, s->type_lists.data[ft.b + i]) == canonical(s, types[c.reversed ? ft.c - 1 - i : i]);
        if (same) return;
    }
    for (u32 i = 0; i < 2 && types[i] != 0; ++i) {
        Conv conv = to_bool ? convert(s, operands[i], types[i], true, true, 0) : convert_argument(s, operands[i], types[i]);
        // (What a class is made for a pointer to be counted on by is not converted further, [over.match.oper]/7: no double.)
        const Type other = types[1 - i] != 0 ? canonical_type(s, types[1 - i]) : Type{};
        const bool counts = canonical_type(s, types[i]).kind == TypeKind::Builtin && (other.kind == TypeKind::Pointer || (other.kind == TypeKind::LValueRef && canonical_type(s, other.a).kind == TypeKind::Pointer));
        if (counts && conv.rank == Rank::User && !gives_whole_number(s, operands[i], conv.user_fn)) conv.user_several = true;
        if (conv.rank == Rank::None) return;
        if (conv.rank == Rank::Unknown) made.state = kMaybe;
        made.conv[made.conv_count++] = conv;
    }
    if (set->list.count >= kMaxCandidates) set->overflow = true;
    else set->list.push(made);
}

// The operator that "op=" assigns the result of, or None for another operator.
static Tok assigned_operator(Tok op) {
    const Tok plain = compound_operator(op);
    return plain != Tok::Eof ? plain : Tok::None;
}

// The types the built-in "op=" and "++" may assign to: the operand's own, or those its class converts to an lvalue of. Not a const one.
// False where they are not all known.
static bool assigned_types(Sema* s, const Expr& operand, OperandTypes* out) {
    const Type c = canonical_type(s, operand.type);
    if (c.kind == TypeKind::Closure) return true;
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (c.kind == TypeKind::Record) {
        u32 to_any = 0;
        u32 to_pointer = 0;
        bool to_lvalue = false;
        if (!conversion_templates(s, Entity{c.a, c.d}, false, &to_any, &to_pointer, 0, &to_lvalue, true) || to_lvalue) return false;
        if (!all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count)) return false;
    } else if (operand.category == kLvalue) {
        found[count++].target = type_reference(s, canonical(s, operand.type), false);
    }
    for (u32 i = 0; i < count; ++i) {
        const Type t = canonical_type(s, found[i].target);
        if (found[i].is_explicit || t.kind != TypeKind::LValueRef) continue;
        const QualType type = canonical(s, t.a);
        if (qt_quals(type) & kQualConst) continue;
        const Type to = canonical_type(s, type);
        if (to.kind == TypeKind::Builtin || to.kind == TypeKind::Pointer) add_operand_type(out, type);
        else if (to.kind == TypeKind::Unresolved || to.kind == TypeKind::Vector || to.kind == TypeKind::Complex) return false;
    }
    return true;
}

// Whether a function that is no template, among the candidates, compares two of enumeration `type`: the built-in operator that does so is
// then no candidate, [over.match.oper]/3.
static bool compared_by_function(const Set* set, QualType type) {
    const Sema* s = set->s;
    for (const Candidate& c : set->list) {
        if (c.state != kViable || c.built_in || c.is_template || c.decl == 0 || c.conv_count != 2) continue;
        const QualType function = decl_type(set->s, c.decl, c.inst);
        const Type ft = function != 0 && !is_unresolved(s, function) ? canonical_type(s, function) : Type{};
        if (ft.kind != TypeKind::Function || ft.c != 2) continue;
        bool same = true;
        for (u32 i = 0; i < 2; ++i) {
            const QualType param = s->type_lists.data[ft.b + i];
            if (is_unresolved(s, param)) return false;
            same = same && ((canonical(s, param) ^ type) & ~kQualMask) == 0;  // (by value: one that takes references is beside it)
        }
        if (same) return true;
    }
    return false;
}

// The built-in operators `op` that may take the operands, [over.built], of each kind those that no other of the kind beats: they take a
// number as it is promoted, and a class as what one of its conversion functions gives. False where they are not all known.
static bool add_built_ins(Set* set, Tok op, const Expr* operands, u32 count) {
    Sema* s = set->s;
    const QualType truth = type_builtin(s, Builtin::Bool);
    if (op == Tok::Exclaim || op == Tok::AmpAmp || op == Tok::PipePipe) {
        for (u32 i = 0; i < count; ++i) {
            if (expr_is_scoped_enum(s, canonical_type(s, operands[i].type))) return true;  // (no bool is made of one)
        }
        for (u32 i = 0; i < count; ++i) {
            const Type c = canonical_type(s, operands[i].type);
            if (c.kind != TypeKind::Record) continue;
            // (An explicit conversion function counts here only if it gives a bool, [over.match.conv]/1.)
            ConversionFound found[kConversionsKept] = {};
            u32 found_count = 0;
            u32 to_any = 0;
            u32 to_pointer = 0;
            u32 some = 0;
            if (!conversion_templates(s, Entity{c.a, c.d}, true, &to_any, &to_pointer, 0, nullptr, true, &some, true) || to_any + to_pointer > 1)
                return false;
            if (!all_conversion_functions(s, Entity{c.a, c.d}, true, found, &found_count)) return false;
            bool usable = to_any != 0 || some != 0;  // (whether one gives a bool is then asked of it)
            for (u32 k = 0; k < found_count; ++k) {
                const Type to = canonical_type(s, found[k].target);
                const Type given = to.kind == TypeKind::LValueRef || to.kind == TypeKind::RValueRef ? canonical_type(s, to.a) : to;
                if (!takes_object(found[k], qt_quals(canonical(s, operands[i].type)), operands[i].category)) continue;
                usable = usable || (!found[k].is_explicit && given.kind != TypeKind::Record && !expr_is_scoped_enum(s, given)) ||
                         (given.kind == TypeKind::Builtin && given.builtin == Builtin::Bool);
            }
            if (!usable) return true;
        }
        add_built_in(set, operands, truth, count == 2 ? truth : 0, true);
        return true;
    }
    const Tok assigned = count == 2 ? assigned_operator(op) : Tok::None;
    const bool steps_by_one = op == Tok::PlusPlus || op == Tok::MinusMinus;
    // (The postfix "++" has a second operand, the int that the language gives it.)
    const QualType step_operand = steps_by_one && count == 2 ? type_builtin(s, Builtin::Int) : 0;
    if (steps_by_one) count = 1;
    const bool assigns = assigned != Tok::None || steps_by_one;
    if (assigned != Tok::None) op = assigned;
    OperandTypes sides[2] = {};
    bool to_any[2] = {};
    bool to_some[2] = {};
    bool any_number = false;
    for (u32 i = 0; i < count; ++i) {
        if (!(i == 0 && assigns ? assigned_types(s, operands[i], &sides[i]) : operand_types(s, operands[i], &sides[i], &to_any[i], &to_some[i])))
            return false;
        if (i == 0 && assigns && sides[0].count == 0) return true;
        for (u32 k = 0; k < sides[i].count; ++k) {
            const Type t = type_of(s, sides[i].types[k]);
            any_number = any_number || t.kind == TypeKind::Enum || (t.kind == TypeKind::Builtin && t.builtin != Builtin::NullPtr);
        }
    }
    // (One to any type gives each number alike, for which two stand, but the operators on numbers are there only where an operand is a number or
    // an enumeration, or has a conversion function to one that is no template. The pointers and enumerations it is asked for are the other
    // operand's.)
    for (u32 i = 0; i < count && any_number; ++i) {
        // (One that takes only some types: each is asked for.)
        for (Builtin type : kPromoted) {
            if (!to_some[i]) break;
            if (sides[i].count == sizeof(sides[i].types) / sizeof(sides[i].types[0])) return false;
            add_operand_type(&sides[i], canonical(s, type_builtin(s, type)));
        }
        if (!to_any[i]) continue;
        add_operand_type(&sides[i], canonical(s, type_builtin(s, Builtin::Int)));
        add_operand_type(&sides[i], canonical(s, type_builtin(s, Builtin::Long)));
    }
    const bool equal = op == Tok::EqualEqual || op == Tok::ExclaimEqual;
    const bool compares = equal || op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual || op == Tok::GreaterEqual || op == Tok::Spaceship;
    const bool steps = op == Tok::Plus || op == Tok::Minus || op == Tok::LSquare;
    const bool whole = op == Tok::Percent || op == Tok::Amp || op == Tok::Pipe || op == Tok::Caret || op == Tok::LessLess || op == Tok::GreaterGreater || op == Tok::Tilde;
    const bool floats = compares || op == Tok::Plus || op == Tok::Minus || op == Tok::Star || op == Tok::Slash;
    if (!whole && !floats && !steps && !steps_by_one) return false;
    // (Of a floating type where integers are wanted: converted to each integer type alike, for which two stand.)
    for (u32 i = assigns ? 1 : 0; i < count && whole; ++i) {
        const u32 own = sides[i].count;
        for (u32 k = 0; k < own; ++k) {
            const Type t = type_of(s, sides[i].types[k]);
            if (t.kind != TypeKind::Builtin || t.builtin == Builtin::NullPtr || builtin_is_integer(t.builtin)) continue;
            if (sides[i].count + 2 > sizeof(sides[i].types) / sizeof(sides[i].types[0])) return false;
            add_operand_type(&sides[i], canonical(s, type_builtin(s, Builtin::Int)));
            add_operand_type(&sides[i], canonical(s, type_builtin(s, Builtin::Long)));
        }
    }
    const auto number = [&](QualType type) {
        const Type t = type_of(s, type);
        return t.kind == TypeKind::Builtin && t.builtin != Builtin::NullPtr && (!whole || builtin_is_integer(t.builtin));
    };
    // (A class that two of its conversion functions make one arithmetic type of, neither the better: the built-in of that type
    // ties with whichever is best elsewhere, "c == 0" of "operator int" beside "operator long". One such type stands for them.)
    const QualType widest = canonical(s, type_builtin(s, whole ? Builtin::LongLong : Builtin::LongDouble));
    for (u32 i = assigns ? 1 : 0; i < count && count == 2; ++i) {
        bool numbers = false;
        for (u32 k = 0; k < sides[i].count; ++k) numbers = numbers || number(sides[i].types[k]);
        if (!numbers || canonical_type(s, operands[i].type).kind != TypeKind::Record) continue;
        const Conv made = convert_argument(s, operands[i], widest);
        if (made.rank == Rank::User && made.user_several && sides[i].count < sizeof(sides[i].types) / sizeof(sides[i].types[0])) add_operand_type(&sides[i], widest);
    }
    const auto objects = [&](QualType type) {
        const Type t = type_of(s, type);
        const Type to = t.kind == TypeKind::Pointer ? canonical_type(s, t.a) : Type{};
        return t.kind == TypeKind::Pointer && to.kind != TypeKind::Function && !(to.kind == TypeKind::Builtin && to.builtin == Builtin::Void);
    };
    // (A number of no class keeps its type when the built-in operator is chosen, [over.match.oper]/11: a floating one counts
    // no pointer on, though the candidate is weighed. What a class gives is converted.)
    const auto counts = [&](u32 i) {
        const Type c = canonical_type(s, operands[i].type);
        return c.kind != TypeKind::Builtin || c.builtin == Builtin::NullPtr || builtin_is_integer(c.builtin);
    };
    const QualType distance = type_builtin(s, Builtin::LongLong);
    if (assigns) {
        // (A bit-field is assigned to as itself, which no reference is bound to.)
        Expr assigned_to[2] = {operands[0], count == 2 || step_operand != 0 ? operands[1] : Expr{}};
        assigned_to[0].bit_width = 0;
        operands = assigned_to;
        for (u32 i = 0; i < sides[0].count; ++i) {
            const QualType type = sides[0].types[i];
            const QualType object = type_reference(s, type, false);
            const Type t = type_of(s, type);
            const bool truth_value = t.kind == TypeKind::Builtin && t.builtin == Builtin::Bool;
            if (steps_by_one) {
                if ((number(type) && !truth_value) || objects(type)) add_built_in(set, operands, object, step_operand, false);
                continue;
            }
            for (u32 k = 0; k < sides[1].count && number(type); ++k) {
                if (number(sides[1].types[k])) add_built_in(set, operands, object, sides[1].types[k], false);
            }
            const u32 before = set->list.count;
            if (steps && objects(type)) add_built_in(set, operands, object, distance, false);
            if (set->list.count != before && !counts(1)) set->list.data[set->list.count - 1].uncounted = true;
        }
        return true;
    }
    if (count == 1) {
        for (u32 i = 0; i < sides[0].count; ++i) {
            const QualType type = sides[0].types[i];
            const TypeKind kind = type_of(s, type).kind;
            const bool pointer = kind == TypeKind::Pointer && (op == Tok::Plus || (op == Tok::Star && (objects(type) || canonical_type(s, type_of(s, type).a).kind == TypeKind::Function)));
            if (pointer || (op != Tok::Star && number(type))) add_built_in(set, operands, type, 0, false);
        }
        return true;
    }
    for (u32 i = 0; i < sides[0].count && op != Tok::LSquare; ++i) {
        for (u32 k = 0; k < sides[1].count; ++k) {
            if (number(sides[0].types[i]) && number(sides[1].types[k])) add_built_in(set, operands, sides[0].types[i], sides[1].types[k], false);
        }
    }
    OperandTypes all = sides[0];
    for (u32 i = 0; i < sides[1].count; ++i) {
        if (all.count == sizeof(all.types) / sizeof(all.types[0])) return false;
        add_operand_type(&all, sides[1].types[i]);
    }
    // (A pointer to "const T" too where one to T is on one side and one to a const type on the other: "const void*" for a "void*" and a class
    // that gives a "const char*".)
    u32 pointee_quals = 0;
    for (u32 i = 0; i < all.count; ++i) {
        const Type t = type_of(s, all.types[i]);
        if (t.kind == TypeKind::Pointer) pointee_quals |= qt_quals(canonical(s, t.a));
    }
    for (u32 i = 0, own = all.count; i < own && pointee_quals != 0; ++i) {
        const Type t = type_of(s, all.types[i]);
        if (t.kind != TypeKind::Pointer || canonical_type(s, t.a).kind == TypeKind::Function) continue;
        if (all.count == sizeof(all.types) / sizeof(all.types[0])) return false;
        add_operand_type(&all, canonical(s, type_pointer(s, canonical(s, t.a) | pointee_quals)));
    }
    // (No order of a pointer and a std::nullptr_t or 0: the built-in operator is weighed, and is no valid one where it is chosen.)
    const auto only_null = [&](const OperandTypes& side) { return side.count == 1 && type_of(s, side.types[0]).kind == TypeKind::Builtin && type_of(s, side.types[0]).builtin == Builtin::NullPtr; };
    const bool no_order = compares && !equal && (only_null(sides[0]) || only_null(sides[1]) || operands[0].is_null || operands[1].is_null);
    for (u32 i = 0; i < all.count; ++i) {
        const QualType type = all.types[i];
        const Type t = type_of(s, type);
        const bool null = t.kind == TypeKind::Builtin && t.builtin == Builtin::NullPtr;
        // (A pointer to void does not take a class that gives a pointer to a function.)
        const Type to = t.kind == TypeKind::Pointer ? canonical_type(s, t.a) : Type{};
        bool only_functions = false;
        for (const OperandTypes& side : sides) {
            u32 functions = 0;
            for (u32 k = 0; k < side.count; ++k) {
                const Type own = type_of(s, side.types[k]);
                functions += own.kind == TypeKind::Pointer && canonical_type(s, own.a).kind == TypeKind::Function;
            }
            only_functions = only_functions || (functions != 0 && functions == side.count);
        }
        if (only_functions && to.kind == TypeKind::Builtin && to.builtin == Builtin::Void) continue;
        if (compares && t.kind == TypeKind::Enum && compared_by_function(set, type)) continue;
        const u32 first = set->list.count;
        if (compares && (t.kind == TypeKind::Pointer || t.kind == TypeKind::Enum || (equal && (null || t.kind == TypeKind::MemberPointer))))
            add_built_in(set, operands, type, type, false);
        if (set->list.count != first && no_order && t.kind == TypeKind::Pointer) set->list.data[set->list.count - 1].uncounted = true;
        // (Nor is a pointer to a function compared as one to void, as cl.exe has it, where a template asks: a class is that converts to one.)
        for (u32 k = 0; k < 2 && set->list.count != first && to.kind == TypeKind::Builtin && to.builtin == Builtin::Void; ++k) {
            Candidate& added = set->list.data[set->list.count - 1];
            const u32 fn = added.conv[k].rank == Rank::User && !added.conv[k].user_several ? added.conv[k].user_fn : 0;
            added.uncounted = added.uncounted || (fn != 0 && gives_function(s, operands[k], fn));
        }
        if (op == Tok::Minus && objects(type)) add_built_in(set, operands, type, type, false);
        // (A pointer that the operand itself is or is made, as clang-cl has it: not the 0 of "k[0]".)
        const u32 before = set->list.count;
        if (steps && objects(type) && has_operand_type(sides[0], type)) add_built_in(set, operands, type, distance, false);
        if (set->list.count != before && !counts(1)) set->list.data[set->list.count - 1].uncounted = true;
        const u32 between = set->list.count;
        if (steps && op != Tok::Minus && objects(type) && has_operand_type(sides[1], type)) add_built_in(set, operands, distance, type, false);
        if (set->list.count != between && !counts(0)) set->list.data[set->list.count - 1].uncounted = true;
    }
    return true;
}

// Whether each of two candidates for an operator is better for a different operand, one that takes them swapped or a built-in one too: also
// a function and the same one with the operands swapped, which clang-cl takes as written with a warning and refuses where a template asks.
static bool better_for_each_operand(const Candidate& a, const Candidate& b) {
    if (a.conv_count != 2 || b.conv_count != 2) return false;
    int orders[2] = {};
    for (u32 i = 0; i < 2; ++i) {
        const u32 ia = a.reversed ? 1 - i : i;
        const u32 ib = b.reversed ? 1 - i : i;
        if ((ia == 0 && a.static_object) || (ib == 0 && b.static_object)) continue;
        orders[i] = compare_conv(a.conv[ia], b.conv[ib]);
    }
    return orders[0] * orders[1] < 0;
}

int operator_fits(Sema* s, u32 function, Tok op, u32 name, const Expr* operands, u32 count, BestOperator* chosen) {
    if (count == 0 || count > 2 || (count == 1 && op == Tok::Amp) || s->p->before_cxx20) return -1;
    for (u32 i = 0; i < count; ++i) {
        if (operands[i].type == 0 || is_unresolved(s, operands[i].type) || operands[i].is_list || operands[i].address_set != 0) return -1;
    }
    const bool equal = op == Tok::EqualEqual || op == Tok::ExclaimEqual;
    const bool ordered = op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual || op == Tok::GreaterEqual;
    Temp temp = temp_begin(&s->scratch);
    Set set = {};
    set.s = s;
    set.list.init(&s->scratch, 64);
    set.adl_all = true;
    bool any_class = false;
    for (u32 i = 0; i < count; ++i) {
        const TypeKind kind = canonical_type(s, operands[i].type).kind;
        any_class = any_class || kind == TypeKind::Record || kind == TypeKind::Closure;
    }
    set.no_class = !any_class;
    const bool members_only = op == Tok::LSquare;
    // ("a != b" by an operator== too, "a < b" by an operator<=>, each with its operands either way round.)
    const u32 names = count == 2 && (op == Tok::ExclaimEqual || ordered) ? 2 : 1;
    const Tok stands = ordered ? Tok::Spaceship : Tok::EqualEqual;
    for (u32 which = 0; which < names; ++which) {
        const u32 before = set.list.count;
        const u32 one = which == 0 ? name : kNameOperatorTok + static_cast<u32>(stands);
        add_member_candidates(&set, one, &operands[0], operands + 1, count - 1, false);
        if (!members_only) add_nonmember_candidates(&set, function, one, operands, count, false);
        if (count == 2 && (op == Tok::EqualEqual || op == Tok::Spaceship || which == 1)) {
            Expr swapped[2] = {operands[1], operands[0]};
            set.reversed_equal = equal;
            add_member_candidates(&set, one, &swapped[0], swapped + 1, 1, true);
            add_nonmember_candidates(&set, function, one, swapped, 2, true);
            if (equal && any_class) {
                add_given_equality(&set, operands, false);
                add_given_equality(&set, swapped, true);
            }
        }
        for (u32 i = before; i < set.list.count && which == 1; ++i) set.list.data[i].rewritten = true;
    }
    if (!any_class) keep_enum_operators(&set, operands, count);
    int fits = add_built_ins(&set, op, operands, count) && !set.overflow ? 1 : -1;
    for (const Candidate& c : set.list) {
        if (c.state != kViable) fits = -1;
    }
    if (fits == 1 && set.list.count == 0) fits = 0;
    if (fits == 1) {
        const auto same_function = [](const Candidate& a, const Candidate& b) { return !a.built_in && a.decl != 0 && found_twice(a, b); };
        const Candidate* best = nullptr;
        bool known = true;
        for (const Candidate& c : set.list) {
            bool wins = true;
            for (const Candidate& other : set.list) wins = wins && (&c == &other || same_function(c, other) || compare_candidates(s, c, other) < 0);
            if (wins) best = &c;
        }
        // (None that is best: known where each is worse than another or no better than it.)
        for (u32 i = 0; i < set.list.count && best == nullptr; ++i) {
            const Candidate& c = set.list.data[i];
            bool passed = false;
            for (u32 k = 0; k < set.list.count && !passed; ++k) {
                const Candidate& other = set.list.data[k];
                passed = i != k && !same_function(c, other) && (compare_candidates(s, c, other) > 0 || better_for_each_operand(c, other) || surely_tied(s, c, other));
            }
            if (!passed) known = false;
        }
        if (best == nullptr) fits = known ? 0 : -1;
        if (best != nullptr && chosen != nullptr) *chosen = {best->decl, best->inst, best->rewritten, best->built_in, false};
        if (best != nullptr && best->uncounted) fits = 0;
        for (const Candidate& c : set.list) {
            if (best == nullptr || c.decl != best->decl || c.inst != best->inst || c.reversed == best->reversed || !better_for_each_operand(*best, c))
                continue;
            if (fits == 1 && chosen != nullptr) chosen->against_itself = true;
            fits = 0;
        }
        for (u32 i = 0; best != nullptr && i < best->conv_count; ++i) {
            if (best->conv[i].to_bit_field) fits = 0;
            const u32 by = best->conv[i].user_fn;
            const DeclSyntax* maker =
                by != 0 ? syntax_or_null(s, s->p->decls.data[by].kind == DeclKind::FunctionTemplate ? s->p->decls.data[by].target : by) : nullptr;
            if (maker != nullptr && (maker->extra & kSyntaxDeleted)) fits = 0;
            if (!best->conv[i].user_several) continue;
            // (A "const char&" of an object with an "operator int&" and an "operator E": weighed as two conversions, and bound by the first.)
            const QualType to = best->built_in ? 0 : parameter_of(s, *best, i);
            const Type bound = to != 0 && !is_unresolved(s, to) ? canonical_type(s, to) : Type{};
            const bool refers = (bound.kind == TypeKind::LValueRef || bound.kind == TypeKind::RValueRef) && canonical_type(s, bound.a).kind != TypeKind::Record;
            const Expr& operand = operands[best->reversed ? count - 1 - i : i];
            // (A "B&&" takes no lvalue that a conversion function returns: a constructor beside such a one is the only way, "B(const A&)".)
            if (bound.kind == TypeKind::RValueRef && canonical_type(s, bound.a).kind == TypeKind::Record && !class_made_two_ways(s, operand, to)) continue;
            if (!refers || class_conversion_tied(s, operand, to, false)) fits = 0;
        }
    }
    temp_end(temp);
    return fits;
}

// Of the function chosen for `args`: whether one of them is converted to its parameter by a constructor or conversion function that is
// deleted, or by one that is not public. (`skip`: how many of `args` are no arguments of a parameter, the object of a member operator.)
static void find_makers(Sema* s, OverloadResult* chosen, const Expr* args, u32 argc, u32 skip) {
    if (chosen->kind != Overload::Chosen || chosen->worst != 3 || chosen->deleted_arg || chosen->reversed) return;
    if (chosen->decl == 0) return;
    const QualType type = decl_type(s, chosen->decl, chosen->inst);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type ft = canonical_type(s, type);
    for (u32 i = skip; i < argc && i - skip < ft.c && ft.kind == TypeKind::Function; ++i) {
        bool ambiguous = false;
        const u32 maker = conversion_maker(s, args[i], s->type_lists.data[ft.b + i - skip], false, &chosen->deleted_arg, &ambiguous);
        if (ambiguous) chosen->deleted_arg = true;
        if (chosen->deleted_arg) return;
        if (maker == 0 || !member_not_public(s, maker, args[i].type)) continue;
        chosen->hidden_maker = maker;
        chosen->hidden_from = args[i].type;
    }
}

bool qualified_name_missing(Sema* s, u32 name_tok) {
    const Parser* p = s->p;
    const u32 name = tok_at(s, name_tok).ident;
    // ("Base::Base", which names the constructors, of an alias too.)
    if (name_tok < 3 || !tok_is(s, name_tok - 1, Tok::ColonColon) || tok_at(s, name_tok - 2).ident == name) return false;
    u32 d = p->tok_ref.data[name_tok - 2];
    for (u32 steps = 0; d != 0 && steps < 4 && p->decls.data[d].kind == DeclKind::NamespaceAlias; ++steps) d = p->decls.data[d].target;
    if (d == 0) return false;
    const Decl& q = p->decls.data[d];
    if (q.kind == DeclKind::Enum) {
        // ("R::Handle" of no enumerator "Handle".)
        if (q.own_scope == 0 || scope_is_templated(p, q.own_scope) || (q.flags & (kDeclTemplated | kDeclSpecialization | kDeclDependent))) return false;
        return declared_there(p, q.own_scope, name, p->toks.count) == 0;
    }
    if (q.kind == DeclKind::Class || q.kind == DeclKind::Typedef) {
        if (q.flags & (kDeclTemplated | kDeclSpecialization | kDeclDependent) || decl_is_dependent(s, d) || (q.scope != 0 && scope_is_templated(p, q.scope))) return false;
        const QualType type = decl_type(s, d, 0);
        if (type == 0 || is_unresolved(s, type)) return false;
        const Type c = canonical_type(s, type);
        // ("uint32::Consumed": a number has no members.)
        if (c.kind == TypeKind::Builtin) return q.kind == DeclKind::Typedef;
        if (c.kind != TypeKind::Record || c.a == 0) return false;
        // (The class's own name, "S::S".)
        const Decl& cls = p->decls.data[c.a];
        if (cls.name == name || (cls.own_scope != 0 && scope_is_templated(p, cls.own_scope)) || class_uses_enum(s, Entity{c.a, c.d}, 0)) return false;
        u32 found = 0;
        u32 found_inst = 0;
        Why why = Why::None;
        return lookup_in_class(s, c.a, c.d, name, &found, &found_inst, &why, 0) == Found::No;
    }
    if (q.kind != DeclKind::Namespace || q.own_scope == 0 || p->module_unit != 0 || p->module_imported) return false;
    u32 visited[kMostNamespaces] = {};
    u32 visited_count = 0;
    u32 out[kMostNamespaces] = {};
    u32 count = 0;
    lookup_in_namespace(p, q.own_scope, name, p->toks.count, visited, &visited_count, out, &count);
    if (count == 0) {
        // (The name of a declaration, "int N::f() {}", is judged where definitions are.)
        for (u32 i = 1; i < p->decls.count; ++i) {
            if (p->decls.data[i].tok == name_tok) return false;
        }
        return true;
    }
    // ("N::f::x" of a function f: what stands before "::" names a namespace or a type.)
    if (!tok_is(s, name_tok + 1, Tok::ColonColon)) return false;
    for (u32 i = 0; i < count; ++i) {
        const DeclKind kind = p->decls.data[out[i]].kind;
        if (kind != DeclKind::Function && kind != DeclKind::Var) return false;
    }
    return true;
}

u32 qualified_functions(Sema* s, u32 name_tok, u32 name, u32 first, u32* out) {
    const u32 qualifier = qualifier_scope(s, name_tok);
    if (qualifier == 0) return 0;
    u32 visited[kMostNamespaces] = {};
    u32 visited_count = 0;
    u32 count = 0;
    lookup_in_namespace(s->p, qualifier, name, parse_names_until(s->p, name_tok), visited, &visited_count, out, &count);
    // (Where what the parser found is none of them, or what a using-declaration among them names: nothing known here.)
    for (u32 i = 0; i < count; ++i) {
        u32 named = out[i];
        for (u32 steps = 0; steps < 8 && named != 0; ++steps) {
            const Decl& d = s->p->decls.data[named];
            if (d.scope == s->p->decls.data[first].scope) return count;
            named = d.kind == DeclKind::UsingDecl ? d.target : 0;
        }
    }
    return 0;
}

u32 brought_function(const Parser* p, u32 decl) {
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::UsingDecl || p->scopes.data[d.scope].kind == ScopeKind::Class) return 0;
    u32 named = d.target;
    for (u32 steps = 0; steps < 8 && named != 0 && p->decls.data[named].kind == DeclKind::UsingDecl; ++steps) named = p->decls.data[named].target;
    return named != 0 && (p->decls.data[named].kind == DeclKind::Function || p->decls.data[named].kind == DeclKind::FunctionTemplate) ? named : 0;
}

bool brings_functions(const Parser* p, u32 decl) { return brought_function(p, decl) != 0; }

u32 function_chains(Sema* s, u32 decl, u32 place, u32* heads) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (decl == 0 || d.name == 0 || d.scope == 0) return 0;
    const ScopeKind kind = p->scopes.data[d.scope].kind;
    // ("using N::f;" in a block: what the using-declarations there name.)
    const bool in_block = (kind == ScopeKind::Block || kind == ScopeKind::Function) && d.kind == DeclKind::UsingDecl;
    if (kind != ScopeKind::Namespace && kind != ScopeKind::Class && !in_block) return 0;
    u32 count = 0;
    if (kind == ScopeKind::Namespace) {
        count = place != 0 && !(place & kPlaceUnqualified) ? qualified_functions(s, place, d.name, decl, heads) : 0;
        if (count == 0) count = namespace_overload_heads(s, d.scope, d.name, heads, kMostNamespaces);
    }
    if (count == 0) {
        const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
        if (latest != nullptr && *latest != 0) heads[count++] = *latest;
    }
    if (place != 0 && kind != ScopeKind::Class) {
        const u32 before = in_block ? place & ~kPlaceUnqualified : parse_names_until(p, place & ~kPlaceUnqualified);
        u32 kept = 0;
        for (u32 i = 0; i < count; ++i) {
            const u32 scope = p->decls.data[heads[i]].scope;
            u32 x = heads[i];
            while (x != 0 && (p->decls.data[x].tok >= before || p->decls.data[x].scope != scope)) x = p->decls.data[x].prev_named;
            if (x != 0) heads[kept++] = x;
        }
        count = kept;
    }
    for (u32 i = 0; i < count; ++i) {
        const u32 scope = p->decls.data[heads[i]].scope;
        for (u32 x = heads[i], steps = 0; x != 0 && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& u = p->decls.data[x];
            if (u.scope != scope || u.kind != DeclKind::UsingDecl || u.target == 0 || p->decls.data[u.target].name != d.name) continue;
            // (Of a namespace: those of its inline namespaces too, as lookup in it finds them.)
            const u32 from = p->decls.data[u.target].scope;
            u32 named[kMostNamespaces] = {};
            u32 named_count = 0;
            if ((kind == ScopeKind::Namespace || in_block) && p->scopes.data[from].kind == ScopeKind::Namespace) {
                u32 visited[kMostNamespaces] = {};
                u32 visited_count = 0;
                const u32 written = qualifier_scope(s, u.tok);
                lookup_in_namespace(p, written != 0 ? written : from, d.name, u.tok, visited, &visited_count, named, &named_count);
            }
            if (named_count == 0) {
                const u32* latest = p->names.find((u64{from} << 32) | d.name);
                if (latest != nullptr && *latest != 0) named[named_count++] = *latest;
            }
            for (u32 j = 0; j < named_count; ++j) {
                bool have = false;
                for (u32 k = 0; k < count && !have; ++k) have = p->decls.data[heads[k]].scope == p->decls.data[named[j]].scope;
                if (!have && count < kMostNamespaces) heads[count++] = named[j];
            }
        }
    }
    return count;
}

u32 member_chains(Sema* s, u32 decl, u32 inst, u32* heads, u32* insts) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (decl == 0 || d.name == 0 || d.scope == 0) return 0;
    const u32* own = p->names.find((u64{d.scope} << 32) | d.name);
    if (own == nullptr || *own == 0) return 0;
    heads[0] = *own;
    insts[0] = inst;
    u32 count = 1;
    for (u32 h = 0; h < count; ++h) {
        const u32 scope = p->decls.data[heads[h]].scope;
        for (u32 x = heads[h], steps = 0; x != 0 && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
            if (p->decls.data[x].scope != scope || p->decls.data[x].kind != DeclKind::UsingDecl) continue;
            // ("using T::f...;": what each base that the pack names has of that name.)
            const bool pack = using_is_pack(s, x);
            const u32 tok = p->decls.data[x].tok;
            const BaseSpec* bases = nullptr;
            u32 base_count = 1;
            Why why = Why::None;
            if (pack && !class_bases(s, p->scopes.data[scope].owner, insts[h], &bases, &base_count, &why)) return 0;
            for (u32 b = 0; b < base_count; ++b) {
                u32 found = 0;
                u32 found_inst = 0;
                if (pack) {
                    // (Read again: reading a name may have read other classes' bases.)
                    if (!class_bases(s, p->scopes.data[scope].owner, insts[h], &bases, &base_count, &why)) return 0;
                    const BaseSpec one = bases[b];
                    if (!pack_names_base(s, using_qualifier_start(s, tok), tok - 1, Env{insts[h], x}, one)) continue;
                    if (lookup_in_class(s, one.decl, one.inst, d.name, &found, &found_inst, &why, 0) != Found::Yes) return 0;
                } else if (used_base_member(s, x, insts[h], &found, &found_inst) != Found::Yes) {
                    return 0;
                }
                const u32* latest = p->names.find((u64{p->decls.data[found].scope} << 32) | d.name);
                bool have = latest == nullptr || *latest == 0;
                for (u32 k = 0; k < count && !have; ++k) have = heads[k] == *latest && insts[k] == found_inst;
                if (have) continue;
                if (count == kMostNamespaces) return 0;
                heads[count] = *latest;
                insts[count++] = found_inst;
            }
        }
    }
    return count;
}

bool chain_hides(Sema* s, const u32* heads, const u32* insts, u32 head, u32 x) {
    const Parser* p = s->p;
    if (head == 0 || p->scopes.data[p->decls.data[x].scope].kind != ScopeKind::Class) return false;
    const bool is_template = p->decls.data[x].kind == DeclKind::FunctionTemplate;
    // (Each class on the way from the one named to that base: the one whose using-declaration names the next.)
    for (u32 at = head; at != 0;) {
        u32 from = at;
        for (u32 k = 0; k < at && from == at; ++k) {
            const u32 scope = p->decls.data[heads[k]].scope;
            for (u32 u = heads[k], steps = 0; u != 0 && steps < 4096 && from == at; u = p->decls.data[u].prev_named, ++steps) {
                if (p->decls.data[u].scope != scope || p->decls.data[u].kind != DeclKind::UsingDecl) continue;
                u32 found = 0;
                u32 found_inst = 0;
                if (used_base_member(s, u, insts[k], &found, &found_inst) != Found::Yes) return false;
                if (found_inst == insts[at] && p->decls.data[found].scope == p->decls.data[heads[at]].scope) from = k;
            }
        }
        if (from == at) return false;
        if (hides_brought(s, heads[from], p->decls.data[heads[from]].scope, insts[from], x, insts[head], is_template) > 0) return true;
        at = from;
    }
    return false;
}

u32 named_chains(Sema* s, u32 decl, u32 inst, u32 place, u32* heads, u32* insts) {
    const Parser* p = s->p;
    if (p->scopes.data[p->decls.data[decl].scope].kind == ScopeKind::Class) return member_chains(s, decl, inst, heads, insts);
    const u32 count = function_chains(s, decl, place, heads);
    for (u32 h = 0; h < count; ++h) insts[h] = inst;
    return count;
}

OverloadResult resolve_call(Sema* s, u32 function, u32 first, u32 name, u32 inst, const Expr* object, const Expr* args, u32 argc,
                            bool unqualified, const TArg* written, u32 written_count) {
    OverloadResult out = {};
    out.kind = Overload::Unknown;
    out.why = kWhyArgument;
    // (For this call only: not for those the candidates' deduction may resolve.)
    bool contrived = s->contrived_object;
    s->contrived_object = false;
    for (u32 i = 0; i < argc; ++i) {
        if (args[i].type == 0 || is_unresolved(s, args[i].type)) return out;
    }
    out.why = kWhyTooMany;
    if (argc > kMaxArgs) return out;
    const Parser* p = s->p;
    Temp temp = temp_begin(&s->scratch);
    Set set = {};
    set.s = s;
    set.list.init(&s->scratch, 32);
    set.written = written;
    set.written_count = written_count;
    set.before = s->lookup_before;
    set.until = parse_names_until(p, set.before);
    set.adl_all = s->lookup_adl_all;
    set.contrived = contrived;
    set.block_using = s->lookup_block_using;
    set.no_adl = s->lookup_no_adl;
    set.not_overloaded = name != kNameOperatorCall && name != kNameOperatorSubscript && (!unqualified || set.no_adl);
    const bool settled = s->lookup_settled;
    s->lookup_settled = false;
    const u32 extra_count = s->adl_extra_count;
    s->lookup_no_adl = false;
    s->lookup_before = 0;
    s->lookup_block_using = 0;
    set.alone = s->lookup_alone;
    s->lookup_alone = false;
    if (unqualified) {
        // The name is looked up again from the function the call is in: the parser's lookup
        // takes a function declared only as a friend for visible, which it is not, and stops
        // at it. Then the arguments' namespaces.
        add_nonmember_candidates(&set, function, name, args, argc, false);
        // Nothing declared in the namespaces around the function or the arguments': the
        // parser found the name some other way, through a using-directive or a
        // using-declaration inside the function. What it found, then.
        u32 named = first;
        if (named != 0 && p->decls.data[named].kind == DeclKind::UsingDecl) {
            ScopeKind where = p->scopes.data[p->decls.data[named].scope].kind;
            named = where == ScopeKind::Block || where == ScopeKind::Function ? p->decls.data[named].target : 0;
        }
        if (set.declared == 0 && !set.overflow && named != 0 && p->scopes.data[p->decls.data[named].scope].kind == ScopeKind::Namespace) {
            add_scope_candidates(&set, named, 0, nullptr, args, argc, false, false, nullptr, 0);
        }
    } else {
        // A member, or a qualified name: the declarations where lookup found it. A friend
        // declared in a namespace is not found by a qualified name.
        bool is_member = first != 0 && p->scopes.data[p->decls.data[first].scope].kind == ScopeKind::Class;
        // (A literal operator, "std::operator\"\"s(p, n)": of those there, the ones with that suffix.)
        if (name == kNameLiteralOperator && s->lookup_name_tok != 0) set.suffix = named_suffix(s, s->lookup_name_tok);
        const Env super_env = {s->lookup_super_inst, s->lookup_super_of};
        s->lookup_super_of = 0;
        // (Of a namespace: all that qualified lookup finds, in its inline namespaces or through its using-directives.)
        u32 all[kMostNamespaces] = {};
        const bool of_namespace = first != 0 && !is_member && s->lookup_name_tok != 0 && p->scopes.data[p->decls.data[first].scope].kind == ScopeKind::Namespace;
        const u32 all_count = of_namespace ? qualified_functions(s, s->lookup_name_tok, p->decls.data[first].name, first, all) : 0;
        s->lookup_name_tok = 0;
        for (u32 i = 0; i < all_count; ++i) add_scope_candidates(&set, all[i], 0, object, args, argc, false, false, nullptr, 0);
        if (all_count == 0) add_scope_candidates(&set, first, inst, object, args, argc, false, is_member, nullptr, 0);
        // (A call of an object: its surrogate call functions are in the one set with its operator(), [over.call.object].)
        if (name == kNameOperatorCall && object != nullptr && object->type != 0) {
            const Type oc = canonical_type(s, object->type);
            if (oc.kind == TypeKind::Record && !add_surrogates(&set, Entity{oc.a, oc.d}, *object, args, argc, 0)) set.overflow = true;
        }
        if (super_env.of != 0) {
            Entity others[kMostSuperBases] = {};
            u32 count = 0;
            Why why = Why::None;
            if (lookup_super(s, super_env, name, others, kMostSuperBases, &count, &why) == Found::Unknown) count = 0;
            for (u32 i = 0; i < count; ++i) {
                if (others[i].decl != first || others[i].inst != inst) add_scope_candidates(&set, others[i].decl, others[i].inst, object, args, argc, false, is_member, nullptr, 0);
            }
        }
        if (all_count == 0 && first != 0 && !is_member && p->scopes.data[p->decls.data[first].scope].kind == ScopeKind::Namespace) {
            // The functions of that name in the namespace's inline namespaces are its own too:
            // "std::hypot" with "hypot(double, double, double)" declared in std and the
            // two-argument ones in the inline namespace that "using ::hypot;" is in.
            u32 level[32] = {};
            u32 level_count = 0;
            linked_scopes(p, p->decls.data[first].scope, level, &level_count, 32, true);
            for (u32 i = 1; i < level_count; ++i) {
                const u32* found = p->names.find((u64{level[i]} << 32) | p->decls.data[first].name);
                if (found != nullptr && *found != 0) add_scope_candidates(&set, *found, 0, nullptr, args, argc, false, false, nullptr, 0);
            }
        }
    }
    out = choose(&set);
    // (A concept keeps the answer from before a function was declared that makes the call ambiguous.)
    if (unqualified && out.kind != Overload::Chosen && out.why == kWhyAmbiguous && set.adl_all && set.before != 0) {
        for (const Candidate& c : set.list) {
            const u32 of = c.tmpl != 0 ? c.tmpl : c.decl;
            if ((c.state == kViable || c.state == kMaybe) && (of == 0 || s->p->decls.data[of].tok >= set.until)) s->unsure = true;
        }
    }
    if (s->unevaluated != 0 && !has_explicit_object_param(s->p, out.decl)) find_makers(s, &out, args, argc, 0);
    out.template_seen = set.template_seen;
    temp_end(temp);
    if (settled && unqualified && out.kind == Overload::None) {
        s->lookup_before = set.before;
        s->lookup_adl_all = true;
        s->lookup_block_using = set.block_using;
        s->lookup_no_adl = set.no_adl;
        s->contrived_object = contrived;
        s->adl_extra_count = extra_count;
        return resolve_call(s, function, first, name, inst, object, args, argc, unqualified, written, written_count);
    }
    return out;
}

// Whether the types are the same apart from the qualifiers at each level of pointers, arrays and pointers to members
// ("similar", [conv.qual]); an array of unknown bound is similar to one of any.
bool similar_types(Sema* s, QualType a, QualType b) {
    for (u32 depth = 0; depth < 32; ++depth) {
        a = canonical(s, a) & ~kQualMask;
        b = canonical(s, b) & ~kQualMask;
        const Type at = canonical_type(s, a);
        const Type bt = canonical_type(s, b);
        if (at.kind != bt.kind) return a == b;
        if (at.kind == TypeKind::Array) {
            if (at.b != bt.b && !((at.flags | bt.flags) & kTypeIncomplete)) return false;
        } else if (at.kind == TypeKind::MemberPointer) {
            if ((canonical(s, at.b) & ~kQualMask) != (canonical(s, bt.b) & ~kQualMask)) return false;
        } else if (at.kind != TypeKind::Pointer) {
            return a == b;
        }
        a = at.a;
        b = bt.a;
    }
    return true;
}

bool names_deducible(Sema* s, QualType t, u32 depth) { return type_names_deducible(s, t, depth); }
bool param_expands_pack(Sema* s, QualType t) { return type_expands_pack(s, t, 0); }

int converts_by_function(Sema* s, QualType cls, QualType to) {
    const Type c = cls != 0 && !is_unresolved(s, cls) ? canonical_type(s, cls) : Type{};
    if (c.kind != TypeKind::Record || to == 0 || is_unresolved(s, to)) return -1;
    bool any = false;
    bool unknown = false;
    conversion_functions(s, Entity{c.a, c.d}, to, false, 0, &any, &unknown, nullptr, nullptr, nullptr);
    return any ? 1 : unknown ? -1 : 0;
}

int expr_converts(Sema* s, const Expr& value, QualType to) {
    // (What a "T&&" is bound to, once it is known that it is, no conversion function that returns an lvalue reference makes, [over.match.ref]:
    // that one does not bar the constructors here.)
    const bool judged = s->makers_judged;
    s->makers_judged = true;
    Conv c = convert_argument(s, value, to);
    s->makers_judged = judged;
    // (An rvalue reference that is bound, not an overload that is compared: see value_conversion_after.)
    if (c.rank == Rank::None && value.type != 0 && !value.is_list && canonical_type(s, to).kind == TypeKind::RValueRef && canonical_type(s, value.type).kind == TypeKind::Record) {
        u32 fn = 0;
        u32 inst = 0;
        QualType holder = 0;
        if (value_conversion(s, type_reference(s, value.type, value.category != kLvalue), to, false, &fn, &inst, &holder) == 1 &&
            canonical_type(s, conversion_target(s, fn, inst)).kind != TypeKind::LValueRef) {
            return 1;
        }
    }
    if (c.deleted_copy && value.type != 0 && !value.is_list) {
        const Type from = canonical_type(s, value.type);
        if (from.kind == TypeKind::Record && copy_never_made(s, value, from.a, from.d, canonical(s, to) & ~kQualMask)) return 0;
    }
    return c.rank == Rank::None ? 0 : c.rank == Rank::Unknown ? -1 : 1;
}

int called_functions_order(Sema* s, const Expr& object, const Expr* args, u32 argc, const CalledFunction& a, const CalledFunction& b, bool* crossed) {
    Temp temp = temp_begin(&s->scratch);
    Candidate* two = push_array<Candidate>(&s->scratch, 2);
    const CalledFunction* of[2] = {&a, &b};
    for (u32 i = 0; i < 2; ++i) {
        Candidate& c = two[i];
        c = Candidate{};
        c.called = of[i]->type;
        c.has_object = true;
        c.conv_count = argc + 1;
        const Type ft = canonical_type(s, of[i]->type);
        const u32 takes = of[i]->takes_object ? 1 : 0;
        if (takes != 0) {
            c.conv[0] = convert_argument(s, object, s->type_lists.data[ft.b]);
        } else {
            c.conv[0] = conv_of(of[i]->by_pointer ? Rank::User : Rank::Exact);
            c.conv[0].is_ref = !of[i]->by_pointer;
            c.conv[0].rref = (ft.flags & kTypeRefRValue) != 0;
            c.conv[0].implicit_object = (ft.flags & (kTypeRefLValue | kTypeRefRValue)) == 0;
            c.conv[0].ref_quals = static_cast<u8>(of[i]->object_quals);
        }
        for (u32 k = 0; k < argc; ++k) {
            c.conv[k + 1] = takes + k >= ft.c   ? conv_of(Rank::Ellipsis)
                            : args[k].type != 0 ? convert_argument(s, args[k], s->type_lists.data[ft.b + takes + k])
                                                : conv_of(Rank::Exact);
        }
        // (The object is no parameter of the type `converted_to` reads.)
        if (takes != 0) c.called = type_function(s, ft.a, s->type_lists.data + ft.b + 1, ft.c - 1, 0);
    }
    bool better[2] = {};
    for (u32 k = 0; k <= argc; ++k) {
        const int order = compare_conversions(s, two[0], k, two[1], k);
        if (order != 0) better[order < 0 ? 0 : 1] = true;
    }
    temp_end(temp);
    *crossed = better[0] && better[1];
    return better[0] == better[1] ? 0 : better[0] ? -1 : 1;
}

int expr_conversion_order(Sema* s, const Expr& value, QualType a, QualType b) {
    const Conv to_a = convert_argument(s, value, a);
    const Conv to_b = convert_argument(s, value, b);
    if (to_a.rank == Rank::None || to_b.rank == Rank::None || to_a.rank == Rank::Unknown || to_b.rank == Rank::Unknown) return 0;
    return -compare_conv(to_a, to_b);
}

// Whether `value` is a class made by value from its own lvalue that its copy constructor, deleted, cannot make.
bool expr_copy_deleted(Sema* s, const Expr& value, QualType to) { return convert_argument(s, value, to).deleted_copy; }

OverloadResult resolve_literal_operator(Sema* s, u32 function, u32 at, Str suffix, const Expr* args, u32 argc, const TArg* written, u32 written_count, bool of_literal) {
    OverloadResult out = {};
    out.kind = Overload::Unknown;
    out.why = kWhyArgument;
    if (suffix.len == 0 || function == 0) return out;
    Temp temp = temp_begin(&s->scratch);
    Set set = {};
    set.s = s;
    set.written = written;
    set.written_count = written_count;
    set.suffix = suffix;
    set.of_literal = of_literal;
    // (A using-directive in a block the literal is in, "using namespace tdm::ang_literals;".)
    set.directives_at = at;
    // (A literal names what is declared before it, in a template too: nothing in it is dependent.)
    if (of_literal) set.before = at;
    if (of_literal) set.until = parse_names_until(s->p, at);
    set.list.init(&s->scratch, 16);
    add_nonmember_candidates(&set, function, kNameLiteralOperator, args, argc, false);
    out = choose(&set);
    out.template_seen = set.template_seen;
    temp_end(temp);
    return out;
}

Str named_suffix(Sema* s, u32 tok) {
    if (kw_at(s, tok) != Kw::operator_ || tok_at(s, tok + 1).kind != Tok::StringLiteral) return Str{};
    const Str spelling = pp_spelling(s->p->pp, &s->scratch, tok_at(s, tok + 1));
    if (spelling.len > 2) return cooked_suffix(s, Str{spelling.data + 2, spelling.len - 2});
    return tok_at(s, tok + 2).kind == Tok::Identifier ? ident_text(s, tok_at(s, tok + 2).ident) : Str{};
}

Str literal_suffix(Sema* s, u32 tok) {
    Str text = pp_spelling(s->p->pp, &s->scratch, tok_at(s, tok));
    u64 at = text.len;
    while (at != 0 && text.data[at - 1] != '"' && text.data[at - 1] != '\'') --at;
    return cooked_suffix(s, Str{text.data + at, text.len - at});
}

LiteralCall number_literal_call(Sema* s, u32 function, u32 tok) {
    LiteralCall out = {};
    out.r.kind = Overload::Unknown;
    out.r.why = kWhyArgument;
    if (function == 0) return out;
    Temp temp = temp_begin(&s->scratch);
    Str text = pp_spelling(s->p->pp, &s->scratch, tok_at(s, tok));
    bool floating = false;
    u64 at = number_user_suffix(text, &floating);
    if (at == 0) {
        temp_end(temp);
        return out;
    }
    Str suffix = Str{text.data + at, text.len - at};
    Expr number = {};
    number.type = type_builtin(s, floating ? Builtin::LongDouble : Builtin::ULongLong);
    number.category = kPrvalue;
    out.r = resolve_literal_operator(s, function, tok, suffix, &number, 1, nullptr, 0, true);
    if (out.r.kind != Overload::None) {
        temp_end(temp);
        return out;
    }
    // None takes the number: "operator\"\"_x(const char*)", given its characters (its digit
    // separators among them), or "template <char... Cs> operator\"\"_x()", whose arguments they
    // are. A program that has both is wrong.
    Expr characters = {};
    characters.type = type_pointer(s, type_builtin(s, Builtin::Char) | kQualConst);
    characters.category = kPrvalue;
    OverloadResult raw = resolve_literal_operator(s, function, tok, suffix, &characters, 1, nullptr, 0, true);
    TArg* chars = push_array<TArg>(&s->scratch, at);
    for (u64 i = 0; i < at; ++i) {
        chars[i] = TArg{};
        chars[i].kind = ArgKind::Value;
        chars[i].type = type_builtin(s, Builtin::Char);
        chars[i].value = static_cast<u8>(text.data[i]);
    }
    OverloadResult made = resolve_literal_operator(s, function, tok, suffix, nullptr, 0, chars, static_cast<u32>(at), true);
    temp_end(temp);
    if (made.kind == Overload::None) {
        out.r = raw;
        out.form = LiteralForm::Text;
    } else if (raw.kind == Overload::None) {
        out.r = made;
        out.form = LiteralForm::Arguments;
    } else {
        out.r.kind = Overload::Unknown;
        out.r.why = kWhyAmbiguous;
        out.r.surely_ambiguous = raw.kind == Overload::Chosen && made.kind == Overload::Chosen;
    }
    return out;
}

LiteralCall character_literal_call(Sema* s, u32 function, u32 tok, QualType type) {
    Temp temp = temp_begin(&s->scratch);
    Expr character = {};
    character.type = type;
    character.category = kPrvalue;
    LiteralCall out = {};
    out.r = resolve_literal_operator(s, function, tok, literal_suffix(s, tok), &character, 1, nullptr, 0, true);
    temp_end(temp);
    return out;
}

LiteralCall string_literal_call(Sema* s, u32 function, const Node& n, u32 suffixed, QualType element) {
    Temp temp = temp_begin(&s->scratch);
    Str suffix = literal_suffix(s, suffixed);
    Expr args[2] = {};
    args[0].type = type_pointer(s, (canonical(s, element) & ~kQualMask) | kQualConst);
    args[0].category = kPrvalue;
    args[1].type = type_builtin(s, Builtin::ULongLong);
    args[1].category = kPrvalue;
    LiteralCall out = {};
    out.r = resolve_literal_operator(s, function, suffixed, suffix, args, 2, nullptr, 0, true);
    if (!out.r.template_seen) {
        temp_end(temp);
        return out;
    }
    // "template <Fixed S> operator\"\"_x()", whose argument is the string: called where it can
    // be, even if the function that takes the characters is there too ([lex.ext]/5). And GNU's
    // "template <class C, C... Cs>", whose arguments are the characters.
    TArg string = {};
    if (string_arg(s, n, Env{}, true, &string)) {
        OverloadResult made = resolve_literal_operator(s, function, suffixed, suffix, nullptr, 0, &string, 1, true);
        const u32 length = static_cast<u32>(type_of(s, string.type).b) - 1;
        if (made.kind == Overload::None && out.r.kind == Overload::None && length < 1024) {
            TArg* chars = push_array<TArg>(&s->scratch, length + 1);
            chars[0] = TArg{};
            chars[0].kind = ArgKind::Type;
            chars[0].type = canonical(s, element) & ~kQualMask;
            bool ok = true;
            for (u32 i = 0; i < length && ok; ++i) {
                chars[i + 1] = TArg{};
                chars[i + 1].kind = ArgKind::Value;
                chars[i + 1].type = chars[0].type;
                u64 unit = 0;
                ok = string_arg_unit(s, string, i, &unit);
                chars[i + 1].value = unit;
            }
            if (ok) made = resolve_literal_operator(s, function, suffixed, suffix, nullptr, 0, chars, length + 1, true);
        }
        if (made.kind != Overload::None) {
            out.r = made;
            out.form = LiteralForm::Arguments;
        }
    }
    // (Whether the string can be the template's argument is not certain where that object is not made here.)
    if (out.r.kind == Overload::None) {
        out.r.kind = Overload::Unknown;
        out.r.why = kWhyTemplate;
    }
    temp_end(temp);
    return out;
}

// Whether constructor template `tmpl` takes a "std::initializer_list<...>" alone (any other
// parameter has a default), its element type one the list deduces.
static bool template_takes_list(Sema* s, u32 tmpl) {
    const Parser* p = s->p;
    u32 fn = p->decls.data[tmpl].target;
    if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) return false;
    u32 count = 0;
    bool pack = false;
    if (required_params(s, fn, &count, &pack) > 1 || count == 0 || pack) return false;  // (a pack is no parameter with a default)
    QualType written = decl_type_written(s, fn);
    const Type wt = written != 0 ? type_of(s, type_of(s, written).canonical) : Type{};
    if (wt.kind != TypeKind::Function || wt.c == 0) return false;
    Type pt = type_of(s, type_of(s, s->type_lists.data[wt.b]).canonical);
    if (takes_lvalues_alone(s, pt)) return false;
    if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) pt = type_of(s, type_of(s, pt.a).canonical);
    if (pt.kind != TypeKind::Record || pt.d == 0) return false;
    u32 of = s->insts.data[pt.d].tmpl;
    Str name = of != 0 && p->decls.data[of].name != 0 && p->decls.data[of].name < kNameSpecial ? ident_text(s, p->decls.data[of].name) : Str{};
    return name.len == 16 && std::memcmp(name.data, "initializer_list", 16) == 0;
}

// The list in braces that `args` are the initializers of. False for what is not kept of one.
static bool list_of_arguments(Sema* s, const Expr* args, u32 argc, Expr* list) {
    list->type = canonical(s, args[0].type) & ~kQualMask;
    list->category = kPrvalue;
    list->is_list = true;
    list->list_count = static_cast<u8>(argc);
    list->list_category = args[0].category;
    list->list_quals = args[0].type != 0 ? static_cast<u8>(qt_quals(canonical(s, args[0].type))) : u8{0};
    bool any_list = false;
    for (u32 i = 0; i < argc; ++i) any_list = any_list || args[i].is_list;
    if (any_list) {
        // (Lists among them, "{{}, a}": each is kept whole, as list_argument does it.)
        if (argc > kMaxNestedItems) return false;
        if (args[0].is_list) list->type = type_builtin(s, Builtin::Void);
        for (u32 i = 0; i < argc; ++i) {
            if (!args[i].is_list && (args[i].type == 0 || args[i].address_set != 0)) return false;
            const u8 held = args[i].is_list ? static_cast<u8>(min_of<u32>(args[i].list_count + 1u, 255)) : u8{0};
            if (held == 0 || i == 0 || (list->list_lists != 0 && held < list->list_lists)) list->list_lists = held;
        }
        list->list_nested = argc == 1 ? list->list_lists : u8{0};
        if (s->list_items.arena == nullptr) s->list_items.init(&s->arena);
        list->list_items = s->list_items.count + 1;
        for (u32 i = 0; i < argc; ++i) s->list_items.push(args[i]);
        return true;
    }
    bool uniform = true;
    for (u32 i = 0; i < argc; ++i) {
        if ((args[i].is_null && argc > 8) || args[i].address_set != 0) return false;
        if (args[i].is_null && argc > 1) list->list_nulls |= u64{1} << i;
        uniform = uniform && (canonical(s, args[i].type) & ~kQualMask) == list->type;
    }
    list->list_uniform = uniform && canonical_type(s, list->type).builtin != Builtin::Void;
    list->list_zero = argc == 1 && args[0].is_null && canonical_type(s, list->type).builtin != Builtin::NullPtr;
    list->list_bits = argc == 1 ? args[0].bit_width : u8{0};
    // (Each one's type for no more than 8, as list_argument records them: "Out = {X, Y, Z, ...}"
    // of nine numbers is given whole too.)
    if (argc >= 2 && argc <= 8) {
        list->list_elems = s->type_lists.count + 1;
        for (u32 i = 0; i < argc; ++i) {
            QualType held = canonical(s, args[i].type);
            s->type_lists.push(args[i].category != kPrvalue ? type_reference(s, held, args[i].category == kXvalue) : held);
        }
    }
    return true;
}

// A constructor from a std::initializer_list, `alone`: alone or with defaults after it.
struct ListConstructor {
    u32 fn;
    u32 env;
    QualType element;  // ~0 where it is not known
    bool alone;
};
UC_ASSERT_PLAIN_DATA(ListConstructor);
constexpr u32 kListConstructors = 8;

// Which of the class's constructors from lists, of several element types, "T{args}" calls: None where certainly none takes them, and the
// others are looked at then ([over.match.list]).
static OverloadResult among_list_constructors(Sema* s, QualType cls, const Expr* args, u32 argc, bool copy_init, const ListConstructor* lists,
                                              u32 count) {
    OverloadResult out = {};
    out.kind = Overload::Unknown;
    out.why = kWhyList;
    const ListConstructor* only = nullptr;
    u32 may = 0;
    bool sure = false;
    for (u32 k = 0; k < count; ++k) {
        if (!lists[k].alone) continue;
        if (lists[k].element == ~QualType{0}) return out;
        bool none = false;
        bool all = true;
        for (u32 i = 0; i < argc && !none; ++i) {
            const int fits = expr_converts(s, args[i], lists[k].element);
            none = fits == 0;
            all = all && fits == 1;
        }
        if (none) continue;
        ++may;
        only = &lists[k];
        sure = all;
    }
    if (may == 0) out.kind = Overload::None;
    if (may > 1) {
        Expr list = {};
        if (argc <= 254 && list_of_arguments(s, args, argc, &list)) return best_list_constructor(s, cls, list, copy_init);
        if (argc != 1) return out;
        // (A list in the braces, "T{{x}}": the one whose element it is converted to best.)
        Conv convs[kListConstructors] = {};
        bool known = true;
        for (u32 k = 0; k < count; ++k) {
            if (lists[k].alone) convs[k] = convert_argument(s, args[0], lists[k].element);
            known = known && convs[k].rank != Rank::Unknown && !convs[k].user_several;
        }
        only = nullptr;
        for (u32 k = 0; k < count && known && only == nullptr; ++k) {
            bool best = convs[k].rank != Rank::None;
            for (u32 other = 0; other < count && best; ++other)
                best = other == k || convs[other].rank == Rank::None || compare_conv(convs[k], convs[other]) < 0;
            if (best) only = &lists[k];
        }
        if (!known) return out;
        if (only == nullptr) {
            out.why = kWhyAmbiguous;
            out.surely_ambiguous = true;
            return out;
        }
        may = 1;
        sure = true;
    }
    if (may != 1 || !sure) return out;
    out.kind = Overload::Chosen;
    out.why = kWhyNone;
    out.worst = 3;
    out.value.type = canonical(s, cls) & ~kQualMask;
    out.value.category = kPrvalue;
    out.decl = only->fn;
    out.inst = only->env;
    out.list_element = only->element;
    return out;
}

// The braces `list` given whole to the class's constructors: Chosen only where the one chosen takes a std::initializer_list, its
// element type then `list_element`. None where certainly none that takes one does.
OverloadResult whole_list_constructor(Sema* s, QualType cls, const Expr& list, bool copy_init) {
    OverloadResult out = {};
    out.kind = Overload::Unknown;
    if (s->list_whole) return out;
    // (Not inside itself: the class's copy constructor, given the list, would make its argument
    // from the same braces.)
    s->list_whole = true;
    OverloadResult whole = constructors_in(s, cls, &list, 1, copy_init, false, false, false);
    s->list_whole = false;
    if (whole.kind == Overload::None) out.kind = Overload::None;
    // (The class made of the braces first, for its copy or move constructor: worse than any std::initializer_list of them.)
    if (whole.kind == Overload::Chosen && (whole.implicit == kImplicitCopy || whole.implicit == kImplicitMove)) out.kind = Overload::None;
    if (whole.kind != Overload::Chosen || whole.decl == 0) return out;
    QualType type = decl_type(s, whole.decl, whole.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c == 0) return out;
    Type first = canonical_type(s, s->type_lists.data[ft.b]);
    if (first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) first = canonical_type(s, first.a);
    const Type own = canonical_type(s, cls);
    if (first.kind == TypeKind::Record && first.a == own.a && first.d == own.d) out.kind = Overload::None;
    if (first.kind != TypeKind::Record || first.d == 0) return out;
    const Inst& li = s->insts.data[first.d];
    u32 of = li.tmpl;
    Str name = of != 0 && s->p->decls.data[of].name != 0 && s->p->decls.data[of].name < kNameSpecial ? ident_text(s, s->p->decls.data[of].name) : Str{};
    if (!(name.len == 16 && std::memcmp(name.data, "initializer_list", 16) == 0) || li.arg_count != 1) return out;
    const TArg element = s->targs.data[li.first_arg];
    if (element.kind != ArgKind::Type || element.type == 0 || is_unresolved(s, element.type)) return out;
    whole.list_element = element.type;
    return whole;
}

// The same of the initializers `args`.
static OverloadResult list_template_constructor(Sema* s, QualType cls, const Expr* args, u32 argc, bool copy_init) {
    Expr list = {};
    if (argc <= 254 && !s->list_whole && list_of_arguments(s, args, argc, &list)) return whole_list_constructor(s, cls, list, copy_init);
    OverloadResult out = {};
    out.kind = Overload::Unknown;
    return out;
}

OverloadResult best_list_constructor(Sema* s, QualType cls, const Expr& list, bool copy_init) {
    const Parser* p = s->p;
    OverloadResult out = {};
    out.kind = Overload::Unknown;
    out.why = kWhyList;
    const Type c = canonical_type(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!list.is_list || list.type == 0 || c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return out;
    // (Those that a using-declaration inherits are candidates beside the class's own.)
    InheritedBase bases[kMaxInheritedBases];  // plain-data-ok: inherited_bases fills `levels`
    u32 levels = 0;
    if (inherits_constructors(s, def) && !inherited_bases(s, def, env, bases, &levels, &why)) return out;
    constexpr u32 kMost = 16;
    Conv convs[kMost] = {};
    u32 fns[kMost] = {};
    u32 envs[kMost] = {};
    QualType elements[kMost] = {};
    u32 fitting = 0;
    u32 steps = 0;
    const u32 own_env = env;
    u32 level = 0;  // (0 the class itself, then bases[level - 1])
    u32 scope = p->decls.data[def].own_scope;
    const u32* found = p->names.find((u64{scope} << 32) | kNameConstructor);
    for (u32 x = found != nullptr ? *found : 0;; x = p->decls.data[x].prev_named) {
        while (x == 0 && level < levels) {
            scope = p->decls.data[bases[level].def].own_scope;
            env = bases[level++].env;
            found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
            x = found != nullptr ? *found : 0;
        }
        if (x == 0) break;
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 256) return out;
        if (d.kind == DeclKind::FunctionTemplate && !template_takes_list(s, x)) continue;
        if (level != 0 && copy_init && d.kind == DeclKind::Function && never_implicit(s, x, env)) continue;  // (as constructors_for has it)
        const QualType type = d.kind == DeclKind::Function ? decl_type(s, x, env) : 0;
        if (type == 0 || is_unresolved(s, type)) return out;
        const Type ft = canonical_type(s, type);
        u32 count = 0;
        bool pack = false;
        if (ft.kind != TypeKind::Function || ft.c == 0 || required_params(s, x, &count, &pack) > 1) continue;
        const QualType param = s->type_lists.data[ft.b];
        const Type first = canonical_type(s, param);
        const QualType element = std_list_element(s, first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical(s, first.a) : param);
        if (element == 0 || takes_lvalues_alone(s, first)) continue;
        if (has_trailing_requires(s, x) && trailing_clause_holds(s, x, env) == 0) continue;
        if (has_trailing_requires(s, x) || fitting == kMost) return out;
        bool again = level != 0 && own_constructor_takes_the_same(s, def, own_env, ft);  // (hidden by the class's own, or one it is inherited through)
        for (u32 up = level != 0 ? bases[level - 1].through : 0; up != 0 && !again; up = bases[up - 1].through) again = own_constructor_takes_the_same(s, bases[up - 1].def, bases[up - 1].env, ft);
        // (Declared again where it is defined: one constructor.)
        for (u32 i = 0; i < fitting && !again; ++i) again = envs[i] == env && canonical(s, decl_type(s, fns[i], env)) == canonical(s, type);
        if (again) continue;
        const Conv conv = convert_argument(s, list, param);
        if (conv.rank == Rank::Unknown) return out;
        if (conv.rank == Rank::None) continue;
        convs[fitting] = conv;
        fns[fitting] = x;
        envs[fitting] = env;
        elements[fitting++] = element;
    }
    for (u32 i = 0; i < fitting && out.decl == 0; ++i) {
        bool best = true;
        for (u32 k = 0; k < fitting && best; ++k) best = k == i || compare_conv(convs[i], convs[k]) < 0;
        if (!best) continue;
        out.decl = fns[i];
        out.inst = envs[i];
        out.list_element = elements[i];
    }
    if (fitting == 0) out.kind = Overload::None;
    if (fitting > 1 && out.decl == 0) {
        out.why = kWhyAmbiguous;
        out.surely_ambiguous = true;
    }
    if (out.decl == 0) return out;
    if (copy_init && explicit_in(s, out.decl, out.inst) != 0) {
        out.decl = 0;
        out.inst = 0;
        out.list_element = 0;
        return out;
    }
    out.kind = Overload::Chosen;
    out.why = kWhyNone;
    out.worst = 3;
    out.value.type = canonical(s, cls) & ~kQualMask;
    out.value.category = kPrvalue;
    return out;
}

// Whether constructor `fn` of instance `inst` is explicit: 1, 0, or -1 if its condition has no value.
int constructor_is_explicit(Sema* s, u32 fn, u32 inst) { return explicit_in(s, fn, inst); }

// Whether the class defined by `def` declares a constructor that may be called with nothing, one that none chooses or a template among them,
// "template <class... P> T(P...)": the class is given no default constructor then.
static bool declares_a_default_constructor(Sema* s, u32 def) {
    const u32 scope = s->p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? s->p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = s->p->decls.data[x].prev_named) {
        const Decl& d = s->p->decls.data[x];
        const u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : x;
        u32 count = 0;
        bool pack = false;
        if (d.scope == scope && fn != 0 && required_params(s, fn, &count, &pack) == 0) return true;
    }
    return false;
}

// The same of `fn`, which makes a `cls` from nothing. (A base's that is inherited is not taken itself: the class is given a default constructor
// of its own for it, which is never explicit, where it declares none.)
int default_constructor_is_explicit(Sema* s, QualType cls, u32 fn, u32 inst) {
    const Type c = canonical_type(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const bool found = c.kind == TypeKind::Record && class_pattern(s, c.a, c.d, &def, &env, &why);
    const bool given = found && s->p->decls.data[fn].scope != s->p->decls.data[def].own_scope && class_inherits_constructors(s, def) &&
                       !declares_a_default_constructor(s, def);
    return given ? 0 : explicit_in(s, fn, inst);
}

// Whether the constructor that "{a, b}" chooses for a `cls` copied from it is an explicit one: that is ill-formed once the function is
// chosen, [over.match.list]. (To rank the functions they are left out: the conversion is by another, or there is none.)
bool copied_list_takes_explicit(Sema* s, QualType cls, const Expr* args, u32 argc) {
    const Type c = canonical_type(s, cls);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    InheritedBase bases[kMaxInheritedBases];  // plain-data-ok: inherited_bases fills `count`
    u32 count = 0;
    bool any_explicit = inherits_constructors(s, def) && !inherited_bases(s, def, env, bases, &count, &why);
    for (u32 i = 0; i <= count && !any_explicit; ++i) {
        const u32 scope = s->p->decls.data[i == 0 ? def : bases[i - 1].def].own_scope;
        const u32* found = s->p->names.find((u64{scope} << 32) | kNameConstructor);
        for (u32 x = scope != 0 && found != nullptr ? *found : 0; x != 0 && !any_explicit; x = s->p->decls.data[x].prev_named) {
            const Decl& d = s->p->decls.data[x];
            const u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : x;
            any_explicit = d.scope == scope && fn != 0 && has_keyword(s, fn, Kw::explicit_);
        }
    }
    if (!any_explicit) return false;
    const OverloadResult best = constructors_in(s, cls, args, argc, false, true, true, false);
    // (Nor is one made where the explicit ones leave none the best.)
    return best.surely_ambiguous ||
           (best.kind == Overload::Chosen && best.implicit == kImplicitNone && best.decl != 0 && explicit_in(s, best.decl, best.inst) == 1);
}

OverloadResult resolve_constructor(Sema* s, QualType cls, const Expr* args, u32 argc, bool copy_init, bool braces) {
    const OverloadResult out = constructors_for(s, cls, args, argc, copy_init, braces, false);
    // (Kept for the notes of the error, "why each was not taken".)
    s->refused_cls = 0;
    if (out.kind == Overload::None || (out.kind != Overload::Chosen && out.surely_none)) {
        s->refused_cls = cls;
        s->refused_argc = argc;
        for (u32 i = 0; i < argc && i < kRefusedArgs; ++i) s->refused_args[i] = args[i];
    }
    return out;
}

// Whether constructor `cand` of class `self` is a copy or a move constructor: it takes a reference to one.
static bool takes_the_class(Sema* s, const Candidate& cand, QualType self) {
    if (cand.implicit == kImplicitCopy || cand.implicit == kImplicitMove) return true;
    if (cand.implicit != kImplicitNone || cand.decl == 0) return false;
    const QualType type = decl_type(s, cand.decl, cand.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c == 0) return false;
    const Type first = canonical_type(s, s->type_lists.data[ft.b]);
    return (first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) && (canonical(s, first.a) & ~kQualMask) == self;
}

// How the conversion functions of an object's class are weighed against the constructors of the class it is made into.
enum class Weighed : u8 {
    Value,         // an object is made
    Not,           // they are not candidates
    LRefOnly,      // an lvalue reference is bound, [over.match.ref]: those that return an lvalue reference, and no constructor
    LRef,          // a const lvalue reference that none of those binds: any function, or a constructor of a temporary
    RRef,          // an rvalue reference: the same, but no function that returns an lvalue reference
    RRefExplicit,  // ... with "explicit" functions too, "static_cast<T&&>(x)"; and so the next
    LRefExplicit,
    LRefOnlyExplicit,
    RRefToConstExplicit,
    RRefToConst,  // a "const T&&", which a "const T" that is returned is bound to as well
};
static bool binds_rvalue(Weighed w) {
    return w == Weighed::RRef || w == Weighed::RRefExplicit || w == Weighed::RRefToConst || w == Weighed::RRefToConstExplicit;
}
static Weighed weighed_for_rvalue(QualType referred, bool explicit_too) {
    if (qt_quals(referred) & kQualConst) return explicit_too ? Weighed::RRefToConstExplicit : Weighed::RRefToConst;
    return explicit_too ? Weighed::RRefExplicit : Weighed::RRef;
}

// Whether "T({x})" is made two ways: a copy constructor and a move constructor both take the object that the list makes, and where that object is
// made by the constructors of T alone, "const T&" and "T&&" each take x by a function of its class of their own, or two are as good for one of them.
// `out` is the one of the two that was chosen.
static bool copied_list_made_two_ways(Sema* s, const Array<Candidate>& list, const OverloadResult& out, const Expr& given, QualType self) {
    if (given.list_count != 1 || given.list_nested != 0 || given.type == 0 || is_unresolved(s, given.type)) return false;
    const Type from = canonical_type(s, given.type);
    const Type to = canonical_type(s, self);
    if (from.kind != TypeKind::Record || to.kind != TypeKind::Record || base_distance(s, Entity{from.a, from.d}, Entity{to.a, to.d}, 0) != -1)
        return false;
    u32 copies = 0;
    u32 moves = 0;
    bool chosen = false;
    for (const Candidate& c : list) {
        if (c.conv_count != 1 || !takes_the_class(s, c, self)) continue;
        if (c.state != kViable || c.conv[0].rank != Rank::User) return false;
        chosen = chosen || (c.decl == out.decl && c.inst == out.inst && c.implicit == out.implicit);
        const QualType type = c.implicit == kImplicitNone ? decl_type(s, c.decl, c.inst) : 0;
        const bool by_move =
            type != 0 ? canonical_type(s, s->type_lists.data[canonical_type(s, type).b]).kind == TypeKind::RValueRef : c.implicit == kImplicitMove;
        ++(by_move ? moves : copies);
    }
    if (!chosen || copies != 1 || moves != 1) return false;
    Expr x = expr_of_declared(s, given.type | given.list_quals, false);
    x.category = given.list_category;
    // (One that takes x itself, "template <class U> T(U&&)", makes the object, whichever functions the class of x has.)
    const OverloadResult taken = constructors_in(s, self, &x, 1, true, false, false, true, Weighed::Not);
    if (taken.kind == Overload::Chosen && taken.implicit == kImplicitNone && taken.worst < 3) return false;
    ConversionFound copied_by = {};
    ConversionFound moved_by = {};
    Conv after = {};
    const Giver copied = class_giver(s, x, type_reference(s, self | kQualConst, false), false, false, 0, &copied_by, &after);
    if (copied != Giver::One && copied != Giver::Several) return false;
    const Giver moved = class_giver(s, x, type_reference(s, self, true), false, false, 0, &moved_by, &after);
    if (copied == Giver::Several || moved == Giver::Several) return moved != Giver::Untold;
    return moved == Giver::One && (copied_by.decl != moved_by.decl || copied_by.inst != moved_by.inst);
}

// Adds the conversion functions of `arg`'s class that make a `self` to the candidates, in the place of the copy and the move constructor,
// which take what a function makes ([over.match.copy]). For direct-initialization and a list they are candidates too, as cl.exe and
// clang-cl have it (CWG 2327), but not those that return a reference: the copy or the move constructor takes what they refer to. What is
// taken out is put in `stand_ins`. Their number, or -1, with nothing changed, where that is not told.
static int add_conversions(Set* set, const Expr& arg, QualType self, bool copy_init, bool braces, Weighed weighed, Array<Candidate>* stand_ins) {
    Sema* s = set->s;
    const Type from = canonical_type(s, arg.type);
    const Type to = canonical_type(s, self);
    if (arg.is_list || from.kind != TypeKind::Record) return -1;
    const int up = base_distance(s, Entity{from.a, from.d}, Entity{to.a, to.d}, 0);
    if (up > 0) return 0;  // (one to the object's own base is never used, [class.conv.fct]/4)
    if (up != -1) return -1;
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 count = 0;
    const bool explicit_too = !copy_init || (weighed >= Weighed::RRefExplicit && weighed != Weighed::RRefToConst);
    const bool lvalue_only = weighed == Weighed::LRefOnly || weighed == Weighed::LRefOnlyExplicit;
    const bool value_only = weighed == Weighed::Value && (!copy_init || braces);
    const bool to_const = weighed == Weighed::RRefToConst || weighed == Weighed::RRefToConstExplicit;
    const bool rvalue_only = binds_rvalue(weighed);
    const bool part_too = !value_only && !lvalue_only;
    if (!gather_conversions(s, from, self, explicit_too, list, &count, nullptr, type_reference(s, arg.type, arg.category != kLvalue))) return -1;
    const u32 quals = qt_quals(canonical(s, arg.type));
    const bool lvalue = arg.category == kLvalue;
    u32 kept = 0;
    for (u32 i = 0; i < count; ++i) {
        const ConversionChoice& f = list[i];
        const Type gives = canonical_type(s, f.gives);
        const bool refers = gives.kind == TypeKind::LValueRef || gives.kind == TypeKind::RValueRef;
        const QualType whole = canonical(s, refers ? gives.a : f.gives);
        if (f.is_explicit && !explicit_too) continue;
        if ((whole & ~kQualMask) != self) {
            // (An object is made of one of a derived class too, by the constructor that takes that.)
            const Type wc = part_too ? type_of(s, whole) : Type{};
            const int above = wc.kind == TypeKind::Record ? base_distance(s, Entity{wc.a, wc.d}, Entity{to.a, to.d}, 0) : -1;
            if (above == -1 || f.is_explicit) continue;  // (an explicit one gives the class itself or nothing)
            if (above < 0 || (qt_quals(whole) & kQualVolatile)) return -1;
        }
        if (value_only && refers) continue;
        // (A "const T" is not what a "T&&" is bound to.)
        if (rvalue_only && (gives.kind == TypeKind::LValueRef || (!to_const && (qt_quals(canonical(s, refers ? gives.a : f.gives)) & kQualConst))))
            continue;
        if (lvalue_only && gives.kind != TypeKind::LValueRef) continue;
        const u32 takes = ((f.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((f.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u);
        if ((quals & ~takes) != 0 || ((f.flags & kTypeRefLValue) && !lvalue && takes != kQualConst) || ((f.flags & kTypeRefRValue) && lvalue)) continue;
        if (f.deleted) {
            // (A template that is deleted, "template <class T> operator T() const = delete;", loses to a function that gives the same of the same
            // object.)
            bool loses = false;
            for (u32 k = 0; k < count && !loses; ++k) {
                const ConversionChoice& other = k < i && k >= kept ? f : list[k];
                loses = f.is_template && !other.is_template && !other.deleted && other.flags == f.flags && (explicit_too || !other.is_explicit) &&
                        canonical(s, other.gives) == canonical(s, f.gives);
            }
            if (!loses) return -1;
            continue;
        }
        list[kept++] = f;
    }
    if (kept == 0) return 0;
    u32 left = 0;
    for (u32 i = 0; i < set->list.count; ++i) {
        const Candidate cand = set->list.data[i];
        const bool made = cand.conv_count != 0 && (cand.conv[0].rank == Rank::User || cand.conv[0].rank == Rank::Unknown);
        if (made && takes_the_class(s, cand, self)) {
            stand_ins->push(cand);
        } else if (!lvalue_only) {
            set->list.data[left++] = cand;
        }
    }
    set->list.count = left;
    for (u32 i = 0; i < kept; ++i) {
        const ConversionChoice& f = list[i];
        const u32 takes = ((f.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((f.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u);
        Candidate made = {};
        made.implicit = kImplicitConversion;
        made.loses_ties = value_only;
        made.decl = f.fn;
        made.inst = conversion_for_object(s, f.fn, f.inst, type_reference(s, arg.type, !lvalue));
        made.is_template = f.is_template;
        made.tmpl_owner = f.env;
        const Type gives = canonical_type(s, f.gives);
        const QualType whole = canonical(s, gives.kind == TypeKind::LValueRef || gives.kind == TypeKind::RValueRef ? gives.a : f.gives) & ~kQualMask;
        made.result = whole == self ? type_builtin(s, Builtin::Void) : whole;  // (what nearer_conversion compares)
        made.state = kViable;
        const bool by_value = (f.flags & kObjectByValue) != 0;
        Conv object = conv_of((f.flags & kObjectPart) != 0 ? Rank::Conversion : Rank::Exact);
        object.is_ref = !by_value;
        object.rref = (f.flags & kTypeRefRValue) != 0;
        object.implicit_object = !by_value && !has_explicit_object_param(s->p, f.fn) && (f.flags & (kTypeRefLValue | kTypeRefRValue)) == 0;
        object.ref_quals = by_value ? u8{0} : static_cast<u8>(takes);
        object.perfect = by_value ? (f.flags & kObjectPart) == 0 : quals == takes && (f.flags & kObjectPart) == 0;
        made.conv[made.conv_count++] = object;
        set->list.push(made);
    }
    return static_cast<int>(kept);
}

// resolve_constructor, but with `sure`, None only where the class's constructors were all seen
// and none can take the arguments (not for an aggregate made member by member from braces).
// (`standard_only`: for "T x = a", see converts_itself.)
// Whether an object of class `cls`, which has no constructor of its own, is certainly not made by "T(x)" from the elements in the
// parentheses: it is no aggregate, has none, or x does not convert to the first, its first base or member.
static bool no_element_takes(Sema* s, Entity cls, const Expr& x) {
    const Parser* p = s->p;
    if (cls.inst != 0 && (s->insts.data[cls.inst].flags & (kInstDependent | kInstRaw))) return false;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (x.is_list || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    // (Nor from any, where it is no aggregate.)
    if (class_not_aggregate(s, type_record(s, cls.decl, cls.inst))) return true;
    if (!class_bases(s, def, env, &bases, &count, &why)) return false;
    QualType element = count != 0 ? type_record(s, bases[0].decl, bases[0].inst) : 0;
    for (u32 c = p->decls.data[def].first_child; c != 0 && element == 0; c = p->decls.data[c].next) {
        const Decl& d = p->decls.data[c];
        if (d.kind == DeclKind::Class && (d.reserved & kClassAnonymousMember)) return false;
        if (d.kind != DeclKind::Field || d.name == 0) continue;
        element = decl_type(s, c, env);
        if (element == 0) return false;
    }
    if (element == 0) return true;
    const Type first = is_unresolved(s, element) ? Type{} : canonical_type(s, element);
    // (Nothing is told of one with a member of a class that is not defined, an error of its own.)
    if (first.kind == TypeKind::Record && layout_of(s, first.a, first.d, &why) == nullptr) return false;
    return first.kind != TypeKind::None && first.kind != TypeKind::Array && expr_converts(s, x, element) == 0;
}

// Whether, of the constructors that take one list in braces, "T a({1});", each is given an object of a class that the list makes, or what an object
// in it is converted to, and two are given objects of different classes: no such conversion is better than another.
static bool lists_made_two_ways(Sema* s, const Array<Candidate>& list) {
    const Candidate* one = nullptr;
    bool two = false;
    for (const Candidate& c : list) {
        const bool copies = c.implicit == kImplicitCopy || c.implicit == kImplicitMove;
        if (c.state == kViable && c.conv_count == 1 && c.conv[0].rank == Rank::Ellipsis) continue;
        if (c.state != kViable || c.conv_count != 1 || c.conv[0].rank != Rank::User || c.conv[0].list_not_judged) return false;
        if (!copies && (c.is_template || c.tmpl != 0 || c.implicit != kImplicitNone || c.maybe_hidden || c.decl == 0)) return false;
        if (c.conv[0].list_class == 0) {
            // ("T(int)" given "{x}" of an x that converts to a number.)
            const QualType type = copies ? 0 : decl_type(s, c.decl, c.inst);
            const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
            if (ft.kind != TypeKind::Function || ft.c == 0) return false;
            Type param = canonical_type(s, s->type_lists.data[ft.b]);
            if (param.kind == TypeKind::LValueRef || param.kind == TypeKind::RValueRef) param = canonical_type(s, param.a);
            if (param.kind != TypeKind::Builtin && param.kind != TypeKind::Enum && param.kind != TypeKind::Pointer) return false;
        }
        if (one == nullptr) one = &c;
        two = two || c.conv[0].list_class != one->conv[0].list_class;
    }
    return two;
}

// The constructor of class `self`, its scope `scope`, chosen in "T(x)" where x is converted for one and "T(...)" makes a T of it for the copy or the
// move, as `set` has them. No better than that copy is a constructor of T, and one of a base's is worse, [over.match.best]: then it is "T(...)".
static OverloadResult made_beside_ellipsis(Sema* s, Set* set, QualType self, u32 scope) {
    OverloadResult out = choose(set);
    if (out.kind == Overload::Chosen && out.worst < 3) return out;
    u32 kept = 0;
    for (u32 i = 0; i < set->list.count; ++i) {
        if (!takes_the_class(s, set->list.data[i], self)) set->list.data[kept++] = set->list.data[i];
    }
    set->list.count = kept;
    out = choose(set);
    // (Also where two of a base's are as good as each other.)
    bool of_base = (out.kind == Overload::Chosen && out.decl != 0) || out.surely_ambiguous;
    for (u32 i = 0; i < set->list.count && of_base; ++i) {
        const Candidate& c = set->list.data[i];
        if (c.decl == 0 || c.conv_count != 1 || c.conv[0].rank != Rank::User) continue;
        for (u32 around = s->p->decls.data[c.decl].scope; around != 0 && of_base; around = s->p->scopes.data[around].parent)
            of_base = around != scope;
    }
    if (!of_base) {
        out = {};
        out.kind = Overload::Unknown;
        out.why = kWhyAmbiguous;
        out.surely_ambiguous = true;
        return out;
    }
    kept = 0;
    for (u32 i = 0; i < set->list.count; ++i) {
        if (set->list.data[i].conv[0].rank == Rank::Ellipsis) set->list.data[kept++] = set->list.data[i];
    }
    set->list.count = kept;
    return choose(set);
}

// Whether one of the conversion functions of `arg`'s class returns an object of class `cls`, or with `derived_too` of one derived from it, no reference.
static bool returns_object(Sema* s, const Expr& arg, QualType cls, bool derived_too) {
    const Type c = arg.is_list || arg.type == 0 ? Type{} : canonical_type(s, arg.type);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (c.kind != TypeKind::Record || !all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count)) return false;
    for (u32 i = 0; i < count; ++i) {
        const Type given = canonical_type(s, found[i].target);
        const Type wanted = canonical_type(s, cls);
        if (given.kind != TypeKind::Record) continue;
        const bool gives = (found[i].target & ~kQualMask) == cls || (derived_too && base_distance(s, Entity{given.a, given.d}, Entity{wanted.a, wanted.d}, 0) != -1);
        if (gives && takes_object(found[i], qt_quals(canonical(s, arg.type)), arg.category)) return true;
    }
    return false;
}

// Whether an object of type `given` is one of the class `cls` or of a class derived from it.
static bool of_the_class(Sema* s, QualType given, QualType cls) {
    const Type from = canonical_type(s, given);
    const Type to = canonical_type(s, cls);
    return from.kind == TypeKind::Record && to.kind == TypeKind::Record && base_distance(s, Entity{from.a, from.d}, Entity{to.a, to.d}, 0) != -1;
}

// Whether a conversion function of `arg`'s class may make a `self` of it, or refer to one: one that is explicit only where `explicit_too`, and then
// the class itself and none derived from it. `explicit_objects`: and, where not, one that is explicit and returns an object.
static bool may_give_class(Sema* s, const Expr& arg, QualType self, bool explicit_too, bool explicit_objects) {
    const Type from = canonical_type(s, arg.type);
    if (never_converts_to_class(s, Entity{from.a, from.d})) return false;
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 count = 0;
    bool may = !gather_conversions(s, from, self, explicit_too || explicit_objects, list, &count, nullptr,
                                   type_reference(s, arg.type, arg.category != kLvalue));
    for (u32 i = 0; i < count && !may; ++i) {
        ConversionFound one = {};
        one.quals = list[i].flags;
        const Type gives = canonical_type(s, list[i].gives);
        const bool refers = gives.kind == TypeKind::LValueRef || gives.kind == TypeKind::RValueRef;
        const bool considered = !list[i].is_explicit || explicit_too || (explicit_objects && !refers);
        if (!considered || !takes_object(one, qt_quals(canonical(s, arg.type)), arg.category)) continue;
        const QualType whole = canonical(s, refers ? gives.a : list[i].gives) & ~kQualMask;
        may = whole == self || (!list[i].is_explicit && of_the_class(s, whole, self));
    }
    temp_end(temp);
    return may;
}

// "T(x)" by "explicit operator const T&()" of x's class: the copy and the move constructor are given what an explicit function refers to as
// well, [over.match.copy]/1.2. Those that are not in the set already are added, and the others converted so; `given`: the class declares neither.
// Whether any was, in which case two of them by two functions, or by one and a constructor, are ambiguous.
static bool add_explicitly_converted(Set* set, u32 scope, u32 env, const Expr& arg, QualType self, bool explicit_too, bool given) {
    Sema* s = set->s;
    const Parser* p = s->p;
    if (!explicit_too || explicit_reference_conversions(s, arg, type_reference(s, self | kQualConst, false)) == 0) {
        // (Or by two functions that are not: "operator T&()" and "operator T&&() const".)
        ConversionFound to_copy = {};
        ConversionFound to_move = {};
        Conv after = {};
        if (class_giver(s, arg, type_reference(s, self | kQualConst, false), false, false, 0, &to_copy, &after) != Giver::One) return false;
        if (class_giver(s, arg, type_reference(s, self, true), false, false, 0, &to_move, &after) != Giver::One || to_move.decl == to_copy.decl)
            return false;
    }
    bool changed = false;
    const auto add = [&](Candidate* made, QualType param, bool there) {
        ConversionFound chosen = {};
        Conv after = {};
        const Giver one = class_giver(s, arg, param, false, explicit_too, 0, &chosen, &after, true);
        if (one == Giver::None) return;
        if (one == Giver::Untold) {
            // (By a constructor, where it is given the object at all.)
            if (there && made->conv[0].rank == Rank::User) made->conv[0].user_several = true;
            return;
        }
        Conv conv = conv_of(Rank::User);
        conv.is_ref = true;
        conv.rref = canonical_type(s, param).kind == TypeKind::RValueRef;
        conv.ref_quals = static_cast<u8>(qt_quals(canonical(s, canonical_type(s, param).a)));
        conv.user_several = one == Giver::Several;
        note_user_function(&conv, chosen.decl, after);
        made->conv[0] = conv;
        made->conv_count = 1;
        made->state = kViable;
        made->result = type_builtin(s, Builtin::Void);
        changed = true;
        if (!there) set->list.push(*made);
    };
    const u32 before = set->list.count;
    const auto parameter = [&](const Candidate& c) {
        if (c.implicit == kImplicitCopy) return type_reference(s, self | kQualConst, false);
        if (c.implicit == kImplicitMove) return type_reference(s, self, true);
        return s->type_lists.data[canonical_type(s, decl_type(s, c.decl, c.inst)).b];
    };
    bool copies = false;
    bool moves = false;
    for (u32 i = 0; i < before; ++i) {
        Candidate& c = set->list.data[i];
        if (c.conv_count != 1 || !takes_the_class(s, c, self)) continue;
        copies = copies || c.implicit == kImplicitCopy;
        moves = moves || c.implicit == kImplicitMove;
        add(&c, parameter(c), true);
    }
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        if (p->decls.data[x].scope != scope || p->decls.data[x].kind != DeclKind::Function || has_trailing_requires(s, x)) continue;
        Candidate one = {};
        one.decl = x;
        one.inst = env;
        u32 count = 0;
        bool pack = false;
        if (!takes_the_class(s, one, self) || required_params(s, x, &count, &pack) > 1) continue;
        bool there = false;
        for (u32 i = 0; i < before && !there; ++i) there = set->list.data[i].decl == x;
        if (!there) add(&one, parameter(one), false);
    }
    if (!given) return changed;
    Candidate copy = {};
    Candidate move = {};
    copy.implicit = kImplicitCopy;
    move.implicit = kImplicitMove;
    if (!copies) add(&copy, parameter(copy), false);
    if (!moves) add(&move, parameter(move), false);
    return changed;
}

static OverloadResult constructors_in(Sema* s, QualType cls, const Expr* args, u32 argc, bool copy_init, bool braces, bool sure, bool standard_only, Weighed weighed) {
    const bool direct_list = s->direct_list;
    s->direct_list = false;
    // (A list makes an aggregate member by member before any constructor is looked at, [dcl.init.list]/3: under C++17 one
    // may declare constructors, "C(int) = delete; C c{3};". One object of the class itself, or of one derived, copies it.)
    if (braces && cls != 0 && aggregate_declaring_constructors(s, cls) && !(argc == 1 && !args[0].is_list && args[0].type != 0 && of_the_class(s, args[0].type, cls))) {
        OverloadResult none = {};
        none.kind = sure ? Overload::Unknown : Overload::None;
        return none;
    }
    OverloadResult out = {};
    out.kind = Overload::Unknown;
    out.why = kWhyArgument;
    const Parser* p = s->p;
    if (argc > kMaxArgs || cls == 0 || is_unresolved(s, cls)) return out;
    for (u32 i = 0; i < argc; ++i) {
        if (args[i].type == 0 || is_unresolved(s, args[i].type)) return out;
    }
    out.why = kWhyClass;
    const Type c = canonical_type(s, cls);
    if (c.kind != TypeKind::Record) return out;
    QualType self = canonical(s, cls) & ~kQualMask;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return out;
    u32 scope = p->decls.data[def].own_scope;
    if (scope == 0) return out;
    out.why = kWhyTooMany;
    // What the class declares: which of the constructors it is given without declaring them
    // depends on it.
    bool any_declared = false;
    bool no_aggregate = false;  // (asked only of a list)
    bool declares_copy = false;
    bool declares_move = false;
    bool takes_list = false;
    u32 list_constructor = 0;   // the one that takes a list by value, alone or with defaults after it
    QualType list_element = 0;
    u32 list_constructors = 0;
    u32 list_alone = 0;           // how many of them take the list alone, the others' defaults left
    u32 list_any_alone = 0;       // the same, of any element type, known or not
    QualType any_element = 0;     // the element type every constructor from a list takes, or kAnyElements if they differ
    const QualType kAnyElements = ~QualType{0};
    bool own_template = false;  // the class's own constructor template
    ListConstructor lists[kListConstructors];  // plain-data-ok: the first list_constructors of them are written
    bool default_ctor = false;  // one that takes no arguments, or a template that may
    bool default_plain = false;  // ... that is no template
    bool default_told = false;  // one that certainly does
    bool template_lists = false;  // a constructor template from "std::initializer_list<E>", E deduced
    bool list_untold = false;     // and whether it takes the braces is not told
    const bool refused = s->lists_refused;  // (told before)
    s->lists_refused = false;
    bool lists_refuse = refused;  // or told that none of them, templates or not, does
    const u32* found = p->names.find((u64{scope} << 32) | kNameConstructor);
    u32 steps = 0;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 256) return out;
        any_declared = true;
        own_template = own_template || d.kind == DeclKind::FunctionTemplate;
        if (d.kind != DeclKind::Function) {
            u32 taken = 0;
            bool rest = false;
            default_plain = default_plain || d.kind != DeclKind::FunctionTemplate || d.target == 0;
            default_ctor = default_ctor || default_plain || required_params(s, d.target, &taken, &rest) == 0;
            template_lists = template_lists || (d.kind == DeclKind::FunctionTemplate && template_takes_list(s, x));
            continue;
        }
        QualType type = decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) {
            default_ctor = default_plain = true;
            continue;
        }
        const Type ft = canonical_type(s, type);
        if (ft.kind == TypeKind::Function && ft.c == 0) {
            default_ctor = default_plain = true;
            default_told = default_told || !has_trailing_requires(s, x);
        }
        if (ft.kind != TypeKind::Function || ft.c == 0) continue;
        const Type first = canonical_type(s, s->type_lists.data[ft.b]);
        u32 count = 0;
        bool pack = false;
        u32 needed = required_params(s, x, &count, &pack);
        if (needed == 0) default_ctor = default_plain = true;
        if ((first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) && (canonical(s, first.a) & ~kQualMask) == self && needed <= 1) {
            declares_copy = declares_copy || first.kind == TypeKind::LValueRef;
            declares_move = declares_move || first.kind == TypeKind::RValueRef;
        }
        // "T(std::initializer_list<U>)": braces prefer it, by rules not followed here.
        const Type by_value = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical_type(s, first.a) : first;
        if (by_value.kind == TypeKind::Record && by_value.d != 0 && !takes_lvalues_alone(s, first)) {
            u32 tmpl = s->insts.data[by_value.d].tmpl;
            Str name = tmpl != 0 && p->decls.data[tmpl].name != 0 && p->decls.data[tmpl].name < kNameSpecial ? ident_text(s, p->decls.data[tmpl].name) : Str{};
            if (name.len == 16 && std::memcmp(name.data, "initializer_list", 16) == 0) {
                if (has_trailing_requires(s, x) && trailing_clause_holds(s, x, env) == 0) continue;  // (no candidate for these arguments of the class's)
                takes_list = true;
                const Inst& list = s->insts.data[by_value.d];
                const TArg element = list.arg_count == 1 ? s->targs.data[list.first_arg] : TArg{};
                bool defined = false;
                for (u32 other = found != nullptr ? *found : 0; other != 0 && !defined; other = p->decls.data[other].prev_named) {
                    defined = other != x && p->decls.data[other].scope == scope && p->decls.data[other].kind == DeclKind::Function &&
                              decl_type(s, other, env) != 0 && canonical(s, decl_type(s, other, env)) == canonical(s, type) && other > x;
                }
                if (defined) continue;  // (declared again where it is defined: counted there)
                QualType element_type = element.kind == ArgKind::Type && element.type != 0 && !is_unresolved(s, element.type) ? canonical(s, element.type) : kAnyElements;
                if (list_constructors < kListConstructors) lists[list_constructors] = {x, env, element_type, needed <= 1};
                ++list_constructors;
                any_element = any_element == 0 || any_element == element_type ? element_type : kAnyElements;
                if (needed <= 1) ++list_any_alone;
                if (element.kind == ArgKind::Type && element.type != 0 && !is_unresolved(s, element.type) && needed <= 1) {
                    ++list_alone;
                    list_constructor = x;
                    list_element = element.type;
                }
            }
        }
    }
    // A using-declaration that inherits a base's constructors: they are candidates too, and the
    // ones that base inherits in the same way.
    bool inherits = inherits_constructors(s, def);
    // (A lambda's closure has only the copy and move it was given: beside a constructor template of
    // the class's own they are not looked at, folly's "inheritable_inherit_<F>".)
    if (inherits && own_template) {
        const BaseSpec* own = nullptr;
        u32 own_count = 0;
        Why told = Why::None;
        if (class_bases(s, def, env, &own, &own_count, &told) && own_count == 1 && own[0].decl == 0) inherits = false;
    }
    InheritedBase bases[kMaxInheritedBases];  // plain-data-ok: inherited_bases fills `levels`
    u32 levels = 0;
    if (inherits) {
        out.why = kWhyInherited;
        if (!inherited_bases(s, def, env, bases, &levels, &why)) return out;
        out.why = kWhyTooMany;
    }
    u32 list_env = env;
    if (braces && inherits) {
        // (Inherited, a base's constructor from a std::initializer_list: braces mean it as they
        // would the class's own, "FGLTFMaterialArray({ Material })" of "using TArray::TArray".)
        for (u32 level = 0; level < levels; ++level) {
            u32 base_scope = p->decls.data[bases[level].def].own_scope;
            const u32* base_found = base_scope != 0 ? p->names.find((u64{base_scope} << 32) | kNameConstructor) : nullptr;
            u32 base_steps = 0;
            for (u32 x = base_found != nullptr ? *base_found : 0; x != 0 && base_steps < 256; x = p->decls.data[x].prev_named) {
                const Decl& d = p->decls.data[x];
                if (d.scope != base_scope) continue;
                ++base_steps;
                // (A base's that takes nothing gives the class a default constructor.)
                const u32 function = d.kind == DeclKind::FunctionTemplate ? d.target : x;
                u32 taken = 0;
                bool rest = false;
                default_ctor = default_ctor || (argc == 0 && (function == 0 || required_params(s, function, &taken, &rest) == 0));
                template_lists = template_lists || (d.kind == DeclKind::FunctionTemplate && template_takes_list(s, x));
                if (d.kind != DeclKind::Function) continue;
                // (An explicit one makes no argument's conversion, "explicit TStructTypeBitSet(
                // std::initializer_list<...>)" beside a TConstArrayView.)
                if (copy_init && never_implicit(s, x, bases[level].env)) continue;
                QualType type = decl_type(s, x, bases[level].env);
                if (type == 0 || is_unresolved(s, type)) continue;
                const Type ft = canonical_type(s, type);
                if (ft.kind != TypeKind::Function || ft.c == 0) continue;
                const Type first = canonical_type(s, s->type_lists.data[ft.b]);
                const Type by_value = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical_type(s, first.a) : first;
                if (by_value.kind != TypeKind::Record || by_value.d == 0 || takes_lvalues_alone(s, first)) continue;
                u32 tmpl = s->insts.data[by_value.d].tmpl;
                Str name = tmpl != 0 && p->decls.data[tmpl].name != 0 && p->decls.data[tmpl].name < kNameSpecial ? ident_text(s, p->decls.data[tmpl].name) : Str{};
                if (name.len != 16 || std::memcmp(name.data, "initializer_list", 16) != 0) continue;
                // (Hidden by one of the same parameters in a class it is inherited through, [namespace.udecl].)
                bool hidden = own_constructor_takes_the_same(s, def, env, ft);
                for (u32 up = bases[level].through; up != 0 && !hidden; up = bases[up - 1].through) {
                    hidden = own_constructor_takes_the_same(s, bases[up - 1].def, bases[up - 1].env, ft);
                }
                if (hidden || (has_trailing_requires(s, x) && trailing_clause_holds(s, x, bases[level].env) == 0)) continue;
                takes_list = true;
                const Inst& list = s->insts.data[by_value.d];
                const TArg element = list.arg_count == 1 ? s->targs.data[list.first_arg] : TArg{};
                QualType element_type = element.kind == ArgKind::Type && element.type != 0 && !is_unresolved(s, element.type) ? canonical(s, element.type) : kAnyElements;
                any_element = any_element == 0 || any_element == element_type ? element_type : kAnyElements;
                u32 count = 0;
                bool pack = false;
                u32 needed = required_params(s, x, &count, &pack);
                if (list_constructors < kListConstructors) lists[list_constructors] = {x, bases[level].env, element_type, needed <= 1};
                ++list_constructors;
                if (needed <= 1) ++list_any_alone;
                if (element.kind == ArgKind::Type && element.type != 0 && !is_unresolved(s, element.type) && needed <= 1) {
                    ++list_alone;
                    list_constructor = x;
                    list_element = element.type;
                    list_env = bases[level].env;
                }
            }
        }
    }
    bool same_class_argument = argc == 1 && (canonical(s, args[0].type) & ~kQualMask) == self;
    if (braces) {
        // (A template whose parameters are not deduced, or one with a requires-clause that does not hold, takes no arguments either.)
        if (takes_list && argc == 0 && default_ctor && !default_told && !inherits && list_any_alone == 1 && list_constructor != 0) {
            const OverloadResult plain = resolve_constructor(s, cls, nullptr, 0, copy_init, false);
            default_ctor = plain.kind != Overload::None && !(plain.kind == Overload::Unknown && plain.why == kWhyNoCandidate);
        }
        if (takes_list && argc == 0 && !default_ctor && (!inherits || any_declared) && list_any_alone == 1 && list_constructor != 0) {
            // "T{}" of a class with no default constructor: the one that takes a list alone, given an
            // empty one ([over.match.list]).
            out.kind = Overload::Chosen;
            out.why = kWhyNone;
            out.worst = 3;
            out.value = Expr{};
            out.value.type = self;
            out.value.category = kPrvalue;
            out.decl = list_constructor;
            out.inst = list_env;
            out.list_element = list_element;
            return out;
        }
        if (template_lists && list_constructors != 0 && argc != 0 && !refused) {
            // (A template from a "std::initializer_list<U>" beside one from a "std::initializer_list<long long>": the better for the list.)
            const OverloadResult whole = list_template_constructor(s, cls, args, argc, copy_init);
            if (whole.kind == Overload::Chosen) return whole;
            lists_refuse = whole.kind == Overload::None;
            for (u32 i = 0; i < argc && whole.kind == Overload::Unknown; ++i) {
                if (!args[i].is_list || s->list_whole) continue;
                out.why = kWhyList;  // (as below)
                return out;
            }
        }
        if (takes_list && argc != 0 && !lists_refuse && (list_any_alone != 0 || template_lists)) {
            // (Where every constructor from a list takes more than it, "RView(std::initializer_list<u64>,
            // EFlags)", none takes the braces alone ([over.match.list]): the others are looked at.)
            // The one constructor from a list, if every argument is something an element is
            // made from: braces mean it before any other. (With an argument that certainly is
            // not, the others are looked at as for parentheses; which of several constructors
            // from lists, or one that is a template, is not followed.)
            out.why = kWhyList;
            if (list_constructors != 1 || list_constructor == 0) {
                // (Several, all from lists of one element type, "unordered_set{memRes}": an
                // argument that certainly makes no element leaves them all out.)
                bool none = false;
                bool all = any_element != 0 && any_element != kAnyElements;
                for (u32 i = 0; i < argc && all && !none; ++i) {
                    int fits = expr_converts(s, args[i], any_element);
                    none = fits == 0;
                    all = fits == 1;
                }
                if (all && list_alone == 1 && list_constructor != 0) {
                    // (Every argument makes an element: the one of them that takes the list
                    // alone, "unordered_set<uint16> s{1, 2}"; the others take more.)
                    out.kind = Overload::Chosen;
                    out.why = kWhyNone;
                    out.worst = 3;
                    out.value = Expr{};
                    out.value.type = self;
                    out.value.category = kPrvalue;
                    out.decl = list_constructor;
                    out.inst = list_env;
                    out.list_element = list_element;
                    return out;
                }
                if (all && inherits && list_alone == 2 && list_constructors == 2) {
                    // (The same one of two bases, neither a base of the other: ambiguous.)
                    Candidate one = {};
                    Candidate other = {};
                    one.decl = lists[0].fn;
                    one.inst = lists[0].env;
                    other.decl = lists[1].fn;
                    other.inst = lists[1].env;
                    if (p->decls.data[one.decl].scope != p->decls.data[other.decl].scope && inheriting_constructor_order(s, one, other) == 0) {
                        out.why = kWhyAmbiguous;
                        out.surely_ambiguous = true;
                        return out;
                    }
                }
                if (!none && list_constructors > 1 && list_constructors <= kListConstructors && any_element == kAnyElements && !template_lists) {
                    // (Of several element types: the one of them that can take the arguments, or the better of those that can.)
                    const OverloadResult best = among_list_constructors(s, cls, args, argc, copy_init, lists, list_constructors);
                    if (best.kind == Overload::Chosen || best.surely_ambiguous) return best;
                    none = best.kind == Overload::None;
                }
                if (!none) return out;
            } else {
                bool all = true;
                bool none = false;
                for (u32 i = 0; i < argc; ++i) {
                    int fits = expr_converts(s, args[i], list_element);
                    all = all && fits == 1;
                    none = none || fits == 0;
                }
                if (all) {
                    out.kind = Overload::Chosen;
                    out.why = kWhyNone;
                    out.worst = 3;
                    out.value = Expr{};
                    out.value.type = self;
                    out.value.category = kPrvalue;
                    out.decl = list_constructor;
                    out.inst = list_env;
                    out.list_element = list_element;
                    return out;
                }
                if (!none) return out;
            }
        }
        if (template_lists && list_constructors == 0 && argc != 0 && !refused) {
            // A constructor template from "std::initializer_list<E>", E deduced from the list's
            // initializers ("TMultiChannelValue(std::initializer_list<OtherType>)", given
            // "Out = { In }"): braces mean it before any other where it can take the list
            // whole, [over.match.list]. Otherwise the others, as for parentheses.
            OverloadResult whole = list_template_constructor(s, cls, args, argc, copy_init);
            if (whole.kind == Overload::Chosen) return whole;
            list_untold = whole.kind != Overload::None;
            lists_refuse = !list_untold;
            for (u32 i = 0; i < argc && list_untold; ++i) {
                if (!args[i].is_list || s->list_whole) continue;
                out.why = kWhyList;  // ("T{{}, a}": whole_list_constructor tells, of the list as written.)
                return out;
            }
        }
        // (A class with a private member and no constructor of its own is no aggregate: "T{a}" copies it, or is an error.)
        no_aggregate = argc != 0 && !any_declared && !inherits && class_not_aggregate(s, self);
        if (!any_declared && !inherits && !same_class_argument && !no_aggregate) {
            // An aggregate, or "T{}" of a class with no constructor of its own: its members are
            // initialized, no constructor is called. (One that inherits its base's constructors
            // is not an aggregate.)
            out.kind = sure ? Overload::Unknown : Overload::None;
            return out;
        }
    }
    // A copy assignment operator or a destructor the class declares takes its move constructor away.
    // (Only one that takes the class itself: an assignment operator template, counted_iterator's
    // "operator=(const counted_iterator<_Other>&)", is never a copy assignment, [class.copy.assign]/1.)
    bool declares_assignment = false;
    const u32* assignments = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
    for (u32 x = assignments != nullptr ? *assignments : 0, looked = 0; x != 0 && !declares_assignment; x = p->decls.data[x].prev_named, ++looked) {
        const Decl& ad = p->decls.data[x];
        if (looked == 64) {
            declares_assignment = true;
            break;
        }
        if (ad.scope != scope || ad.kind == DeclKind::FunctionTemplate || (ad.flags & kDeclTemplated)) continue;
        // (Nor is a base's that a using-declaration names the class's own, "using Base::operator=;", [class.copy.assign]/8.)
        if (ad.kind == DeclKind::UsingDecl) continue;
        if (ad.kind != DeclKind::Function) {
            declares_assignment = true;
            break;
        }
        QualType at = decl_type(s, x, env);
        const Type aft = at != 0 && !is_unresolved(s, at) ? canonical_type(s, at) : Type{};
        if (aft.kind != TypeKind::Function || aft.c != 1) {
            declares_assignment = aft.kind != TypeKind::Function;
            continue;
        }
        const Type pt = canonical_type(s, s->type_lists.data[aft.b]);
        QualType taken = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef ? canonical(s, pt.a) : canonical(s, s->type_lists.data[aft.b]);
        if ((taken & ~kQualMask) == self) declares_assignment = true;
    }
    bool declares_destructor = p->names.find((u64{scope} << 32) | kNameDestructor) != nullptr;

    Temp temp = temp_begin(&s->scratch);
    Set set = {};
    set.s = s;
    set.list.init(&s->scratch, 16);
    set.copy_init = copy_init;
    // (The arguments by standard conversions only, and so not the copy or the move made of one.)
    bool by_conversion = standard_only;
    // ("T x = v;" and a parameter that v is converted to: the constructor takes v itself, not what another conversion of the program makes
    // of it, [over.best.ics]/4. Of an object of a class that is said where the functions that convert it are weighed.)
    const bool of_no_class = copy_init && !braces && argc == 1 && !args[0].is_list && args[0].type != 0 && canonical_type(s, args[0].type).kind != TypeKind::Record;
    set.no_user = by_conversion || of_no_class;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : x;
        if (copy_init && fn != 0 && has_keyword(s, fn, Kw::explicit_) && !explicit_is_conditional(s, fn)) continue;
        // A constructor defined after it was declared is one constructor. (Not one with another
        // requires-clause: another constructor, "H(const H&) requires C = default;" beside "H(const
        // H&) = delete;".)
        bool again = false;
        if (d.kind == DeclKind::Function) {
            QualType type = decl_type(s, x, env);
            for (u32 i = 0; i < set.list.count && type != 0 && !is_unresolved(s, type); ++i) {
                const Candidate& have = set.list.data[i];
                if (have.is_template || have.decl == 0) continue;
                QualType other = decl_type(s, have.decl, env);
                if (other != 0 && type_without_noexcept(s, other) == type_without_noexcept(s, type) && same_trailing_clause(s, x, have.decl)) again = true;
            }
        }
        if (!again) add_candidate(&set, x, env, nullptr, args, argc, false);
    }
    bool base_given = false;
    // (A base that declares no constructor has its default one inherited too, which makes the object as an implicit one would.)
    // (Beside a template of the class's own that may take nothing too, and is preferred to it by nothing. Not beside its own default constructor.)
    if (argc == 0 && any_declared && !default_plain && (levels == 1 || (levels > 1 && bases[1].through != 0))) {
        const u32 base_scope = p->decls.data[bases[0].def].own_scope;
        if (base_scope == 0 || p->names.find((u64{base_scope} << 32) | kNameConstructor) == nullptr) {
            Candidate made = {};
            made.implicit = kImplicitDefault;
            made.result = type_builtin(s, Builtin::Void);
            made.state = kViable;
            set.list.push(made);
            base_given = true;
        }
    }
    // (Of several bases, those of two would be ambiguous: clang gives the class one of its own where any of them has one. So it does where
    // the one base is given its own in this way.)
    if (argc == 0 && any_declared && !default_plain && !base_given) {
        bool several = false;
        for (u32 i = 1; i < levels; ++i) several = several || bases[i].through == 0;
        for (u32 level = 0; level < levels && !base_given; ++level) {
            if (bases[level].through != 0) continue;
            base_given = several && class_has_default_constructor(s, bases[level].self);
            if (base_given) break;
            const OverloadResult of_base = constructors_for(s, bases[level].self, nullptr, 0, false, false, true);
            base_given = of_base.kind == Overload::Chosen && (several || of_base.implicit == kImplicitDefault);
        }
        if (base_given) {
            Candidate made = {};
            made.implicit = kImplicitDefault;
            made.result = type_builtin(s, Builtin::Void);
            made.state = kViable;
            set.list.push(made);
        }
    }
    // The base's constructors it inherits: all but the ones that copy or move the base.
    const u32 own_count = set.list.count;
    for (u32 level = 0; level < levels; ++level) {
        u32 base_env = bases[level].env;
        QualType base_self = bases[level].self;
        u32 base_scope = p->decls.data[bases[level].def].own_scope;
        const u32* base_found = p->names.find((u64{base_scope} << 32) | kNameConstructor);
        u32 base_steps = 0;
        for (u32 x = base_found != nullptr ? *base_found : 0; x != 0; x = p->decls.data[x].prev_named) {
            const Decl& d = p->decls.data[x];
            if (d.scope != base_scope) continue;
            if (++base_steps > 256) {
                set.overflow = true;
                break;
            }
            u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : x;
            if (copy_init && argc != 0 && fn != 0 && has_keyword(s, fn, Kw::explicit_) && !explicit_is_conditional(s, fn)) continue;
            bool again = false;
            if (d.kind == DeclKind::Function) {
                QualType type = decl_type(s, x, base_env);
                if (type == 0 || is_unresolved(s, type)) {
                    set.overflow = true;
                    break;
                }
                const Type ft = canonical_type(s, type);
                if (ft.kind == TypeKind::Function && ft.c != 0) {
                    u32 count = 0;
                    bool pack = false;
                    u32 needed = required_params(s, x, &count, &pack);
                    if (needed <= 1 && argc == 1 && copies_the_class(s, s->type_lists.data[ft.b], base_self, self)) continue;
                    // (Nor its default constructor where the class is given its own.)
                    if (needed == 0 && argc == 0 && (!any_declared || base_given)) continue;
                }
                if (ft.kind == TypeKind::Function && ft.c == 0 && (!any_declared || base_given) && (argc == 0 || !(ft.flags & kTypeVariadic)))
                    continue;
                // (Hidden by one with the same parameters of the class, or of a base it is inherited through. Two
                // bases side by side each give theirs.)
                // (Also by one that is no candidate here: explicit, deleted, or with fewer default arguments.)
                again = declares_constructor(s, scope, env, type);
                for (u32 up = bases[level].through; up != 0 && !again; up = bases[up - 1].through) {
                    again = declares_constructor(s, p->decls.data[bases[up - 1].def].own_scope, bases[up - 1].env, type);
                }
                for (u32 i = 0; i < set.list.count && !again; ++i) {
                    const Candidate& have = set.list.data[i];
                    if (have.is_template || have.decl == 0 || p->decls.data[have.decl].scope != base_scope) continue;
                    QualType other = decl_type(s, have.decl, have.inst);
                    if (other != 0 && type_without_noexcept(s, other) == type_without_noexcept(s, type)) again = true;
                }
            }
            if (d.kind == DeclKind::FunctionTemplate) {
                again = own_template_takes_the_same(s, def, env, x, base_env);
                for (u32 up = bases[level].through; up != 0 && !again; up = bases[up - 1].through) {
                    again = own_template_takes_the_same(s, bases[up - 1].def, bases[up - 1].env, x, base_env);
                }
            }
            if (again) continue;
            u32 before = set.list.count;
            add_candidate(&set, x, base_env, nullptr, args, argc, false);
            if (d.kind == DeclKind::FunctionTemplate && argc == 1 && set.list.count == before + 1) {
                // (Nor one of its constructor templates whose instance takes a reference to the
                // base ([over.match.funcs]/9): "TGLTFSharedArray<T> x = MakeShared<TArray<T>>()" of
                // a TSharedRef's "TSharedRef(const TSharedRef<OtherType, Mode>&)".)
                const Candidate& added = set.list.data[before];
                QualType type = added.decl != 0 && added.inst != 0 ? decl_type(s, added.decl, added.inst) : 0;
                const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                if (ft.kind == TypeKind::Function && ft.c != 0 && copies_the_class(s, s->type_lists.data[ft.b], base_self, self)) {
                    --set.list.count;
                }
            }
        }
    }
    for (u32 i = own_count; i < set.list.count; ++i) set.list.data[i].inherited = true;
    // The constructors the class is given.
    QualType nothing = type_builtin(s, Builtin::Void);
    if (!any_declared && argc == 0) {
        Candidate made = {};
        made.implicit = kImplicitDefault;
        made.result = nothing;
        made.state = kViable;
        set.list.push(made);
    }
    // (From something that is not a class, the copy and the move take it only through a
    // constructor: no better than a conversion by one, which another candidate may beat.)
    bool from_scalar = argc == 1 && args[0].type != 0 && canonical_type(s, args[0].type).kind != TypeKind::Record &&
                       canonical_type(s, args[0].type).kind != TypeKind::LValueRef && canonical_type(s, args[0].type).kind != TypeKind::RValueRef;
    if (argc == 1 && !declares_copy && !declares_move && !by_conversion) {
        // (It takes "T&" where a base or a member is copied by nothing but one that does, [class.copy.ctor]/7.)
        const bool from_any = !args[0].is_list && args[0].category == kLvalue && copied_from_nonconst(s, self, false);
        Conv conv = convert_argument(s, args[0], type_reference(s, from_any ? self : self | kQualConst, false));
        if (conv.rank == Rank::Unknown && from_scalar) conv.user_at_best = true;
        if (conv.rank != Rank::None) {
            Candidate made = {};
            made.implicit = kImplicitCopy;
            made.result = nothing;
            made.state = conv.rank == Rank::Unknown ? kMaybe : kViable;
            made.conv[made.conv_count++] = conv;
            set.list.push(made);
        }
    }
    bool copy_deleted = false;  // the class declares a move alone, and has a copy that is deleted: weighed as any other
    if (argc == 1 && !declares_copy && declares_move && !by_conversion && !args[0].is_list) {
        const Conv conv = convert_argument(s, args[0], type_reference(s, self | kQualConst, false));
        copy_deleted = conv.rank != Rank::None && conv.rank <= Rank::Conversion;
        if (copy_deleted) {
            Candidate made = {};
            made.implicit = kImplicitCopy;
            made.result = nothing;
            made.state = kViable;
            made.conv[made.conv_count++] = conv;
            set.list.push(made);
        }
    }
    if (argc == 1 && !declares_copy && !declares_move && !declares_assignment && !declares_destructor && !by_conversion) {
        Conv conv = convert_argument(s, args[0], type_reference(s, self, true));
        if (conv.rank == Rank::Unknown && from_scalar) conv.user_at_best = true;
        if (conv.rank != Rank::None && !move_deleted_by_parts(s, self, false)) {
            Candidate made = {};
            made.implicit = kImplicitMove;
            made.result = nothing;
            made.state = conv.rank == Rank::Unknown ? kMaybe : kViable;
            made.conv[made.conv_count++] = conv;
            set.list.push(made);
        }
    }
    const bool explicit_too = !copy_init && (!braces || direct_list);
    bool by_explicit = false;  // the copy and move constructors are given what an explicit conversion function returns
    if ((!copy_init || braces) && !standard_only && argc == 1 && !args[0].is_list && !same_class_argument && weighed == Weighed::Value &&
        canonical_type(s, args[0].type).kind == TypeKind::Record) {
        by_explicit = add_explicitly_converted(&set, scope, env, args[0], self, explicit_too, !declares_copy && !declares_move);
    }
    Array<Candidate> stand_ins = {};
    stand_ins.init(&s->scratch, 4);
    const bool weigh = argc == 1 && !same_class_argument && weighed != Weighed::Not && (!standard_only || weighed != Weighed::Value) &&
                       (!braces || any_declared || inherits || no_aggregate);
    const int functions = weigh ? add_conversions(&set, args[0], self, copy_init, braces, weighed, &stand_ins) : -1;
    const bool told = functions > 0;
    if (told && copy_init && !braces) {
        // (A constructor is given the object itself, not what it converts itself to, [over.best.ics]/4.)
        u32 kept = 0;
        for (u32 i = 0; i < set.list.count; ++i) {
            const Candidate cand = set.list.data[i];
            if (cand.implicit != kImplicitConversion && cand.conv_count != 0 && cand.conv[0].rank == Rank::User) continue;
            set.list.data[kept++] = cand;
        }
        set.list.count = kept;
    }
    if (!told && copy_init && !braces && argc == 1 && !args[0].is_list && !same_class_argument && args[0].type != 0 && canonical_type(s, args[0].type).kind == TypeKind::Record) {
        // "T x = s;" with s of another class: a constructor of T is given s itself, not what
        // s converts itself to ([over.best.ics]/4); that is the conversion functions' part,
        // which the copy and the move stand for here. ("return FIoStatusBuilder(..) << ..;"
        // for a TIoStatusOr, by the builder's operator TIoStatusOr<T>, not TIoStatusOr(FIoStatus).)
        // The conversion function they stand for, if one that is no template: it is set against
        // each constructor by how s binds to its object, "Fmt&" for one that is not const.
        u32 converter_inst = 0;
        u32 converter = functions == 0 ? 0 : class_conversion_to(s, args[0].type, self, &converter_inst, false);  // (0: that there is none is told)
        if (converter != 0 && (s->p->decls.data[converter].flags & kDeclTemplated)) converter = 0;
        // (Asked for the constructor alone: no function is set against it.)
        if (standard_only) converter = 0;
        // (Nor one that returns an lvalue reference, for the temporary an rvalue reference is bound to, [over.match.ref]/1.1.)
        if (converter != 0 && binds_rvalue(weighed) &&
            canonical_type(s, conversion_target(s, converter, converter_inst)).kind == TypeKind::LValueRef) {
            converter = 0;
        }
        // (Where the one the object picks gives an lvalue of a class derived from this one, "operator D&()" before "operator D()
        // const": the copy constructor takes that, not the move.)
        bool lvalue_given = false;
        if (converter == 0 && functions != 0) {
            u32 part_inst = 0;
            const u32 part = class_conversion_to_part(s, canonical(s, args[0].type) & ~kQualMask, self, (qt_quals(canonical(s, args[0].type)) & kQualConst) != 0, args[0].category != kLvalue, &part_inst);
            const QualType gives = part != 0 ? conversion_target(s, part, part_inst) : 0;
            lvalue_given = gives != 0 && !is_unresolved(s, gives) && canonical_type(s, gives).kind == TypeKind::LValueRef;
        }
        u32 kept = 0;
        for (u32 i = 0; i < set.list.count; ++i) {
            const Candidate& cand = set.list.data[i];
            bool to_self = cand.implicit == kImplicitCopy || cand.implicit == kImplicitMove;
            if (cand.implicit == kImplicitNone && cand.decl != 0) {
                QualType type = decl_type(s, cand.decl, cand.inst);
                const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                if (ft.kind == TypeKind::Function && ft.c != 0) {
                    const Type first = canonical_type(s, s->type_lists.data[ft.b]);
                    to_self = (first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) && (canonical(s, first.a) & ~kQualMask) == self;
                }
            }
            if ((!to_self || functions == 0) && cand.conv_count != 0 && cand.conv[0].rank == Rank::User) continue;
            if (lvalue_given && to_self && cand.conv_count != 0 && cand.conv[0].rank == Rank::User && cand.conv[0].rref) continue;
            if (!to_self && converter != 0 && cand.is_template && cand.state == kViable && cand.conv_count != 0) {
                // (A constructor template no better for s than the conversion function, a
                // function that is no template, loses to it: "TAttribute(const OtherType&)"
                // beside FTextAttributeFormatted's "operator TAttribute<FText>()".)
                QualType conv_type = decl_type(s, converter, converter_inst);
                const Type ct = conv_type != 0 && !is_unresolved(s, conv_type) ? canonical_type(s, conv_type) : Type{};
                if (ct.kind == TypeKind::Function && args[0].category == kLvalue) {
                    Conv object = conv_of(Rank::Exact);
                    object.is_ref = true;
                    object.ref_quals = static_cast<u8>((ct.flags & kTypeConst) ? static_cast<u32>(kQualConst) : 0u);
                    if (compare_conv(cand.conv[0], object) >= 0) continue;
                }
            }
            set.list.data[kept++] = cand;
        }
        set.list.count = kept;
    }
    if (braces && argc == 1 && args[0].is_list) {
        // "T{{a, b}}": the copy and the move are not made from the inner list by a constructor,
        // [over.best.ics]/4 (no conversion of the user's own to a T, or a reference to one, for
        // a constructor's first parameter). "return {{ ClientInfo, ServerSession }};" of a TOptional.
        u32 kept = 0;
        for (u32 i = 0; i < set.list.count; ++i) {
            const Candidate& cand = set.list.data[i];
            bool to_self = cand.implicit == kImplicitCopy || cand.implicit == kImplicitMove;
            if (cand.implicit == kImplicitNone && cand.decl != 0) {
                QualType type = decl_type(s, cand.decl, cand.inst);
                const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                if (ft.kind == TypeKind::Function && ft.c != 0) {
                    const Type first = canonical_type(s, s->type_lists.data[ft.b]);
                    QualType held = first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef ? canonical(s, first.a) : canonical(s, s->type_lists.data[ft.b]);
                    to_self = (held & ~kQualMask) == self;
                }
            }
            if (to_self && cand.conv_count != 0 && cand.conv[0].rank == Rank::User) continue;
            set.list.data[kept++] = cand;
        }
        set.list.count = kept;
    }
    bool made_two_ways = false;
    if (argc == 1 && !args[0].is_list && !same_class_argument && args[0].type != 0) {
        // "T(x)" by "T(...)": not the copy or move of the T that this constructor would make of x, though a conversion by a constructor
        // ranks before an ellipsis. (But beside a "T(int)" that x is converted for, by a function of its class, they are as good: ambiguous.)
        bool ellipsis = false;
        bool converted = false;
        for (const Candidate& cand : set.list) {
            ellipsis = ellipsis || (cand.conv_count == 1 && cand.conv[0].rank == Rank::Ellipsis);
            converted = converted || (cand.conv_count == 1 && cand.conv[0].rank == Rank::User && !takes_the_class(s, cand, self));
        }
        const Type given = ellipsis ? canonical_type(s, args[0].type) : Type{};
        if (ellipsis && (given.kind != TypeKind::Record || !may_give_class(s, args[0], self, explicit_too, !copy_init))) {
            u32 kept = 0;
            for (u32 i = 0; i < set.list.count; ++i) {
                const Candidate& cand = set.list.data[i];
                const bool copies = cand.conv_count == 1 && cand.conv[0].rank == Rank::User && takes_the_class(s, cand, self);
                made_two_ways = made_two_ways || (copies && converted);
                if (copies && !converted) continue;
                set.list.data[kept++] = cand;
            }
            set.list.count = kept;
        }
    }
    if (made_two_ways) out = made_beside_ellipsis(s, &set, self, scope);
    if (!made_two_ways) out = choose(&set);
    if (by_explicit && out.kind != Overload::Chosen && out.why == kWhyAmbiguous) {
        // (None converts the object better than by a function or a constructor of the program's.)
        bool sure_of_all = true;
        for (const Candidate& cand : set.list) {
            sure_of_all = sure_of_all && cand.state == kViable && cand.conv_count == 1 &&
                          (cand.conv[0].rank == Rank::User || cand.conv[0].rank == Rank::Ellipsis);
        }
        out.surely_ambiguous = out.surely_ambiguous || sure_of_all;
    }
    bool both_ways = false;
    for (const Candidate& cand : set.list) {
        // (By an explicit function and one that is not, each as good: better than a "T(...)" all the same, and ambiguous.)
        both_ways = both_ways || (by_explicit && out.kind == Overload::Chosen && cand.conv_count == 1 && cand.conv[0].user_several &&
                                  cand.implicit == out.implicit && cand.decl == out.decl);
    }
    if (both_ways) {
        out = {};
        out.kind = Overload::Unknown;
        out.why = kWhyAmbiguous;
        out.surely_ambiguous = true;
    }
    if (argc == 1 && args[0].is_list && out.kind != Overload::Chosen && out.why == kWhyAmbiguous && !out.surely_ambiguous)
        out.surely_ambiguous = lists_made_two_ways(s, set.list);
    if (argc == 1 && args[0].is_list && out.kind == Overload::Chosen && out.worst == 3 &&
        copied_list_made_two_ways(s, set.list, out, args[0], self)) {
        out = {};
        out.kind = Overload::Unknown;
        out.why = kWhyAmbiguous;
        out.surely_ambiguous = true;
    }
    if (!copy_init) find_makers(s, &out, args, argc, 0);
    if (!copy_init && argc == 1 && out.kind == Overload::Chosen && out.worst == 3 && (out.implicit == kImplicitCopy || out.implicit == kImplicitMove)) {
        // (The same of the copy or the move constructor that the class does not declare.)
        const bool moves = out.implicit == kImplicitMove;
        bool ambiguous = false;
        conversion_maker(s, args[0], type_reference(s, moves ? self : self | kQualConst, moves), false, &out.deleted_arg, &ambiguous);
        if (ambiguous) out.deleted_arg = true;
    }
    // (A function that returns an object of the class is a candidate itself in direct-initialization, as clang has it, CWG 2327.)
    if (!told && !copy_init && argc == 1 && out.surely_ambiguous && returns_object(s, args[0], self, !any_declared)) out.surely_ambiguous = false;
    if (out.kind == Overload::AllReturn) out.kind = Overload::Unknown;  // they all return nothing: which one is the question
    if (told && out.kind != Overload::Chosen && !out.surely_ambiguous) {
        // (Not decided so: by the constructors alone, and what makes the object looks at the functions then.)
        temp_end(temp);
        out = constructors_in(s, cls, args, argc, copy_init, braces, sure, standard_only, Weighed::Not);
        out.tied = true;
        return out;
    }
    if (told) {
        const bool converts = out.kind == Overload::Chosen && out.implicit == kImplicitConversion;
        const u32 converter = converts ? out.decl : 0;
        const u32 converter_inst = converts ? out.inst : 0;
        const QualType gives = converts ? conversion_target(s, converter, converter_inst) : 0;
        const bool whole = gives != 0 && canonical_type(s, gives).kind == TypeKind::Record && (canonical(s, gives) & ~kQualMask) == self;
        if (converts && !whole && weighed == Weighed::Value && copy_init && !braces) {
            // (A reference, or an object of a derived class: the constructor that takes that, directly, [dcl.init]/17.6.3: an explicit one too.)
            temp_end(temp);
            const Expr given = expr_of_declared(s, gives, false);
            out = constructors_in(s, cls, &given, 1, false, false, sure, false, Weighed::Not);
            out.weighed = true;
            out.converter = converter;
            out.converter_inst = converter_inst;
            return out;
        }
        if (converts) {
            // The constructor that would take what the function makes, and is not called.
            set.list.count = 0;
            for (const Candidate& cand : stand_ins) set.list.push(cand);
            out = choose(&set);
            if (out.kind != Overload::Chosen) {
                out.kind = Overload::Unknown;
                out.why = kWhyNoCandidate;
                const TypeKind given = canonical_type(s, conversion_target(s, converter, converter_inst)).kind;
                if (given != TypeKind::LValueRef && given != TypeKind::RValueRef) {
                    // (None is wanted for an object that the function returns: that is the one made.)
                    out = OverloadResult{};
                    out.kind = Overload::Chosen;
                    out.implicit = kImplicitMove;
                    out.worst = 3;
                    out.value.type = self;
                    out.value.category = kPrvalue;
                }
            }
        }
        out.weighed = true;
        out.surely_none = false;
        out.converter = converter;
        out.converter_inst = converter_inst;
        temp_end(temp);
        return out;
    }
    if (copy_deleted && out.kind == Overload::Chosen && out.implicit == kImplicitCopy) {
        temp_end(temp);
        out = {};
        out.kind = Overload::None;
        out.why = kWhyNoCandidate;
        out.surely_none = true;
        return out;
    }
    // (No function is one to weigh, and the constructor takes the object itself, or two do.)
    // (Or by "T(...)", for an rvalue reference: nothing that returns an lvalue is thought of where a constructor makes a temporary.)
    const bool temporary = standard_only && copy_init && binds_rvalue(weighed);
    if (functions == 0 && (out.kind == Overload::Chosen ? out.worst != 3 || temporary : out.surely_ambiguous)) out.weighed = true;
    if (functions == 0 && out.kind == Overload::Chosen && out.worst == 3 && !copy_init) {
        // (The copy or the move constructor, given what a function's reference refers to: the one that reference is bound by, an
        // explicit one too, [over.match.copy]/1.2.)
        for (const Candidate& cand : set.list) {
            if (cand.decl != out.decl || cand.inst != out.inst || cand.implicit != out.implicit || !takes_the_class(s, cand, self)) continue;
            const QualType object = type_reference(s, canonical(s, args[0].type), args[0].category != kLvalue);
            const QualType declared = cand.implicit == kImplicitNone ? decl_type(s, cand.decl, cand.inst) : 0;
            const QualType taken = declared != 0 ? canonical(s, canonical_type(s, s->type_lists.data[canonical_type(s, declared).b]).a) : cand.implicit == kImplicitCopy ? self | kQualConst : self;
            const Bound bound = cand.conv[0].rref ? Bound::RRef : Bound::LRef;
            out.converter = class_or_derived_converter(s, object, taken, &out.converter_inst, explicit_too, bound);
            if (out.converter == 0 && !explicit_too) out.converter = class_or_derived_converter(s, object, taken, &out.converter_inst, true, bound);
            out.weighed = out.converter != 0;
            break;
        }
    }
    // ("T(o)" by an explicit conversion function of o's class to T, which the copy and the move take in direct-initialization,
    // [over.match.copy]: whoever asks makes the object with it, where no constructor takes the arguments.)
    u32 explicit_inst = 0;
    const bool explicitly = out.kind == Overload::None && argc == 1 && !args[0].is_list && args[0].type != 0 && canonical_type(s, args[0].type).kind == TypeKind::Record &&
                            class_conversion_to(s, args[0].type, self, &explicit_inst, true) != 0;
    const bool no_element = out.kind == Overload::None && !explicitly && !any_declared && !inherits && !braces && !copy_init && argc != 0 &&
                            (s->p->before_cxx20 || (argc == 1 && no_element_takes(s, Entity{c.a, c.d}, args[0])));  // (nor from any before C++20)
    if (out.kind == Overload::None && !explicitly && !any_declared && !inherits && !braces && !copy_init && argc != 0 && !no_element && !class_not_aggregate(s, self)) {
        // "T(a, b)" of a class with no constructor of its own that none of the ones it is given
        // takes: an aggregate's members made from the arguments.
        out.kind = Overload::Chosen;
        out.why = kWhyNone;
        out.implicit = kImplicitAggregate;
        out.worst = 1;
        out.value = expr_of_declared(s, nothing, false);
    }
    if (out.kind == Overload::None) {
        // (Not where the one argument is of a class with a conversion function to a class, which may be this one: that is not a
        // candidate here, "FBox(Element.Bounds)" of a Bounds that converts to an FBox. The constructors that take the braces whole as a
        // std::initializer_list were ruled out above.)
        const Type given = argc == 1 ? canonical_type(s, args[0].type) : Type{};
        const bool class_argument = given.kind == TypeKind::Record && !never_converts_to_class(s, Entity{given.a, given.d}, self);
        out.surely_none = (any_declared || inherits || no_element || no_aggregate) && !copy_init && !class_argument &&
                          !(braces && ((template_lists && !lists_refuse) || std_list_element(s, self) != 0));
    }
    if (out.kind == Overload::None && (!sure || list_untold)) out.kind = Overload::Unknown;  // some constructor is meant: one this did not see
    temp_end(temp);
    return out;
}

bool bases_doubtful(Sema* s, Entity cls, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    u32 count = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    if (depth > 16 || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return false;
    if (count > 1) return true;
    return count == 1 && bases[0].decl != 0 && (bases[0].access != kBaseSpecPublic || bases_doubtful(s, Entity{bases[0].decl, bases[0].inst}, depth + 1));
}

bool base_given(Sema* s, const Expr& value, QualType to, bool direct, Entity* from, Entity* base, u32 depth) {
    if (depth > 4 || value.type == 0 || value.is_list || to == 0 || is_unresolved(s, value.type) || is_unresolved(s, to)) return false;
    const Type vc = canonical_type(s, value.type);
    const Type tc = canonical_type(s, to);
    const bool refers = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef;
    const Type member = vc.kind == TypeKind::MemberPointer ? (refers ? canonical_type(s, tc.a) : tc) : Type{};
    if (member.kind == TypeKind::MemberPointer) {
        // (A member of the base is one of the derived class: the class of the type converted to is the one whose base is taken.)
        if (is_unresolved(s, member.b) || is_unresolved(s, vc.b) || canonical(s, member.b) == canonical(s, vc.b)) return false;
        const Type derived = canonical_type(s, member.b);
        const Type of = canonical_type(s, vc.b);
        if (derived.kind != TypeKind::Record || of.kind != TypeKind::Record ||
            base_distance(s, Entity{derived.a, derived.d}, Entity{of.a, of.d}, 0) <= 0)
            return false;
        *from = Entity{derived.a, derived.d};
        *base = Entity{of.a, of.d};
        u32 count = 0;
        bool is_virtual = false;
        return base_conversion_barred(s, *from, *base) || (base_subobjects(s, *base, *from, &count, &is_virtual) && is_virtual);
    }
    const Type given = vc.kind == TypeKind::Pointer ? canonical_type(s, vc.a) : vc;
    if (vc.kind != TypeKind::MemberPointer && (given.kind != TypeKind::Record || !bases_doubtful(s, Entity{given.a, given.d}))) return false;
    const Type object = refers || (tc.kind == TypeKind::Pointer && vc.kind == TypeKind::Pointer) ? canonical_type(s, tc.a) : tc;
    if (object.kind != TypeKind::Record) return false;
    const bool same = object.a == given.a && object.d == given.d;
    if ((vc.kind == TypeKind::Record && refers) || (vc.kind == TypeKind::Pointer && tc.kind == TypeKind::Pointer)) {
        if (same) return false;
        if (base_distance(s, Entity{given.a, given.d}, Entity{object.a, object.d}, 0) > 0) {
            *from = Entity{given.a, given.d};
            *base = Entity{object.a, object.d};
            return base_conversion_barred(s, *from, *base);
        }
        if (tc.kind == TypeKind::Pointer) return false;
    }
    if (same && vc.kind == TypeKind::Record) return false;
    const OverloadResult made = resolve_constructor(s, type_record(s, object.a, object.d), &value, 1, !direct, false);
    if (made.kind != Overload::Chosen || made_by_conversion(s, made) || made.base_from.decl == 0) return false;
    *from = made.base_from;
    *base = made.base_to;
    return true;
}

// Of the constructor of class `cls` chosen for `args`: OverloadResult::base_from. (With `copy_init` no argument is converted by a
// constructor again, [over.best.ics]/4: only the arguments themselves are looked at.)
static void note_barred_bases(Sema* s, OverloadResult* chosen, QualType cls, const Expr* args, u32 argc, bool copy_init) {
    if (chosen->kind != Overload::Chosen || chosen->converter != 0) return;
    const bool copies = chosen->implicit == kImplicitCopy || chosen->implicit == kImplicitMove;
    if (!copies && (chosen->implicit != kImplicitNone || chosen->decl == 0)) return;
    for (u32 i = 0; i < argc && chosen->base_from.decl == 0; ++i) {
        // (Most arguments are of no class, or of one whose bases are all told.)
        if (args[i].type == 0 || args[i].is_list || is_unresolved(s, args[i].type)) continue;
        Type given = canonical_type(s, args[i].type);
        const bool member = given.kind == TypeKind::MemberPointer;
        if (given.kind == TypeKind::Pointer) given = canonical_type(s, given.a);
        if (!member && (given.kind != TypeKind::Record || !bases_doubtful(s, Entity{given.a, given.d}))) continue;
        QualType param = copies ? type_reference(s, (canonical(s, cls) & ~kQualMask) | kQualConst, false) : 0;
        if (!copies) {
            const QualType type = decl_type(s, chosen->decl, chosen->inst);
            const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
            if (ft.kind != TypeKind::Function || i >= ft.c) return;
            param = s->type_lists.data[ft.b + i];
        }
        const Type pc = canonical_type(s, param);
        const Type object = pc.kind == TypeKind::Record ? pc : canonical_type(s, pc.a);
        if (!member && object.kind != TypeKind::Record) continue;
        const bool own = !member && type_record(s, object.a, object.d) == (canonical(s, cls) & ~kQualMask);
        if (!member && (copy_init || own) && base_distance(s, Entity{given.a, given.d}, Entity{object.a, object.d}, 0) <= 0) continue;
        Entity from = {};
        Entity base = {};
        if (!base_given(s, args[i], param, false, &from, &base)) continue;
        chosen->base_from = from;
        chosen->base_to = base;
        chosen->base_of_member = member;
    }
}

OverloadResult constructors_for(Sema* s, QualType cls, const Expr* args, u32 argc, bool copy_init, bool braces, bool sure) {
    // Remembered, as an operator's answer is (resolve_operator): the same classes are made of the
    // same types over and over. Only a constructor that was chosen, with no argument that is a list
    // or a set of templates, which the key does not tell from another of its type.
    bool remembered = cls != 0;
    u64 key = hash_u64((u64{cls} << 32) | (u64{argc} << 3) | (u64{copy_init} << 2) | (u64{braces} << 1) | u64{sure});
    if (s->direct_list) key = hash_u64(key);
    // (Within a list that is weighed whole no template takes one: another answer, that of its copy constructor's argument.)
    if (s->list_whole) key = hash_u64(~key);
    for (u32 i = 0; i < argc && remembered; ++i) {
        const Expr& a = args[i];
        remembered = !a.is_list && a.address_set == 0 && !a.takes_address;
        key = hash_u64(key ^ ((u64{a.type} << 32) | (u64{a.bit_width} << 8) | (u64{a.category} << 2) | (u64{a.is_string} << 1) | u64{a.is_null}));
    }
    if (!remembered) return constructors_in(s, cls, args, argc, copy_init, braces, sure, false);
    if (const u32* known = s->constructor_results.find(key)) {
        OverloadResult out = {};
        std::memcpy(static_cast<void*>(&out), s->operator_result_words.data + *known, sizeof(OverloadResult));
        s->numbers_to_pointers += out.number_to_pointer ? 1 : 0;
        s->direct_list = false;
        return out;
    }
    const u32 cut_before = s->models_cut;
    const u32 pointers_before = s->numbers_to_pointers;
    OverloadResult out = constructors_in(s, cls, args, argc, copy_init, braces, sure, false);
    out.number_to_pointer = s->numbers_to_pointers != pointers_before;
    note_barred_bases(s, &out, cls, args, argc, copy_init);
    if (out.kind == Overload::Chosen && s->models_cut == cut_before) {
        const u32 words = (sizeof(OverloadResult) + 7) / 8;
        const u32 at = s->operator_result_words.count;
        for (u32 i = 0; i < words; ++i) s->operator_result_words.push(0);
        std::memcpy(static_cast<void*>(s->operator_result_words.data + at), &out, sizeof(OverloadResult));
        s->constructor_results.put(key, at);
    }
    return out;
}

OverloadResult constructors_by_standard(Sema* s, QualType cls, const Expr& arg) { return constructors_in(s, cls, &arg, 1, true, false, false, true); }

bool converts_itself(Sema* s, QualType cls, const Expr& arg) {
    if (cls == 0 || is_unresolved(s, cls) || arg.type == 0 || arg.is_list || is_unresolved(s, arg.type)) return false;
    const Type to = canonical_type(s, cls);
    const Type from = canonical_type(s, arg.type);
    if (to.kind != TypeKind::Record || from.kind != TypeKind::Record) return false;
    if (base_distance(s, Entity{from.a, from.d}, Entity{to.a, to.d}, 0) != -1) return false;
    QualType self = canonical(s, cls) & ~kQualMask;
    u32 conversion_inst = 0;
    if (class_conversion_to(s, arg.type, self, &conversion_inst, false) == 0) return false;
    bool any = false;
    bool unknown = false;
    conversion_functions(s, Entity{from.a, from.d}, self, false, 0, &any, &unknown, nullptr, nullptr, nullptr);
    if (unknown) return false;
    return constructors_in(s, self, &arg, 1, true, false, true, true).kind == Overload::None;
}

// The conversion function an object of type `object` (a class, with its qualifiers) is made a
// number or a pointer by: 1 with the function and the instance it is a member in, 0 if the
// class and its bases have none to such a type, -1 if that is not decided. Where the
// functions are to several types, a condition (`explicit_too`) takes the one to bool, which is
// what a condition wants and so the better of any two; elsewhere what is wanted is not
// known here, and nothing is chosen. A function that is not const is none of a const
// object's; one of a derived class hides a base's to the same type. `only`: kConvertAny, or
// kConvertPointers for those to pointers alone, or kConvertNumbers for those to what converts to
// a number (not a scoped enumeration), or kConvertIntegers for those to an integer or an enumeration. `object` an rvalue reference to the class: the object is
// an rvalue, "static_cast<int>(std::move(Index))", which "operator int() &&" converts before
// "operator int() const&", and "operator int() &" not at all; an lvalue reference to it: the
// object is an lvalue, which "operator int() &&" does not convert. (The class itself: which it
// is, is not known.)
// Whether conversion template `tmpl` ("template <class T> operator T()") may give a number or a
// pointer: false only where its constraints reject every number and the plain pointers, each
// tried.
static bool converts_to_some_scalar(Sema* s, u32 tmpl, u32 parent) {
    const Builtin tried[] = {Builtin::Bool, Builtin::Char, Builtin::SChar, Builtin::UChar, Builtin::WChar, Builtin::Char8, Builtin::Char16,
                                     Builtin::Char32, Builtin::Short, Builtin::UShort, Builtin::Int, Builtin::UInt, Builtin::Long, Builtin::ULong,
                                     Builtin::LongLong, Builtin::ULongLong, Builtin::Float, Builtin::Double, Builtin::LongDouble};
    for (Builtin b : tried) {
        u32 made = 0;
        if (deduce_conversion(s, tmpl, parent, type_builtin(s, b), &made) != 0) return true;
    }
    QualType void_type = type_builtin(s, Builtin::Void);
    QualType char_type = type_builtin(s, Builtin::Char);
    const QualType pointees[] = {void_type, void_type | kQualConst, char_type, char_type | kQualConst};
    for (QualType pointee : pointees) {
        u32 made = 0;
        if (deduce_conversion(s, tmpl, parent, type_pointer(s, pointee), &made) != 0) return true;
    }
    return false;
}

// Whether of two conversion functions to one type, their types' flags `a` and `b`, the first binds the object better: for an rvalue
// the "&&" one, else (a named object, or one whose category is not told) the one that is not; then the one with no "const", for an
// object that is not const.
static bool converts_better(u32 a, u32 b, bool is_const, bool rvalue) {
    if (((a | b) & (kObjectByValue | kObjectPart)) != 0) return compare_object(a, b) < 0;
    const bool a_rvalue = (a & kTypeRefRValue) != 0;
    if (a_rvalue != ((b & kTypeRefRValue) != 0)) return a_rvalue == rvalue;
    if (!is_const && !(a & kTypeConst) && (b & kTypeConst)) return true;
    return !(a & kTypeVolatile) && (b & kTypeVolatile) && ((a ^ b) & kTypeConst) == 0;
}

// The class among `classes` that hides the conversion to `target` that classes[at] declares, or -1: one derived from that
// class that declares one to the same type, [class.member.lookup]/6 (which a virtual base's other path does not undo).
static int conversion_hider(Sema* s, const Entity* classes, u32 count, u32 at, QualType target) {
    const Parser* p = s->p;
    for (u32 i = 0; i < count; ++i) {
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        bool derived = false;
        if ((classes[i].decl == classes[at].decl && classes[i].inst == classes[at].inst) || !class_pattern(s, classes[i].decl, classes[i].inst, &def, &env, &why)) continue;
        if (!is_base_of(s, classes[at], classes[i], &derived, &why, 0) || !derived) continue;
        u32 scope = p->decls.data[def].own_scope;
        const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
        for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 128; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& d = p->decls.data[x];
            if (d.scope != scope || d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) continue;
            const QualType other = conversion_target(s, x, env);
            if (other != 0 && !is_unresolved(s, other) && canonical(s, other) == canonical(s, target)) return static_cast<int>(i);
        }
    }
    return -1;
}

static int scalar_conversion(Sema* s, QualType object, bool explicit_too, u8 only, u32* fn, u32* inst, bool* by_closure) {
    const bool truth = only == kConvertTruth;
    if (truth) only = kConvertAny;
    const Parser* p = s->p;
    const QualType whole = object;
    TypeKind category = canonical_type(s, object).kind;
    bool rvalue = category == TypeKind::RValueRef;
    bool lvalue = category == TypeKind::LValueRef;
    if (rvalue || lvalue) object = canonical_type(s, object).a;
    const Type c = canonical_type(s, object);
    if (c.kind != TypeKind::Record) return -1;
    // (A class that is only declared, "raw_ostream& dbgs();", converts to nothing: "dbgs() << x" by the one operator<< there is.)
    if (never_defined_class(s, object)) return 0;
    bool is_const = (qt_quals(canonical(s, object)) & kQualConst) != 0;
    const bool is_volatile = (qt_quals(canonical(s, object)) & kQualVolatile) != 0;
    Entity stack[32] = {};
    u32 count = 0;
    stack[count++] = Entity{c.a, c.d};
    u32 chosen = 0;
    u32 chosen_inst = 0;
    QualType chosen_type = 0;
    u32 chosen_flags = 0;
    u32 chosen_level = 0;
    bool chosen_template = false;
    u32 to_bool = 0;
    u32 to_bool_inst = 0;
    u32 to_bool_level = 0;
    u32 to_bool_flags = 0;
    bool to_bool_explicit = false;
    bool to_bool_template = false;
    bool to_bool_ambiguous = false;  // an explicit and an implicit "operator bool" the object binds alike
    bool several = false;
    bool templates = false;
    bool closure = false;  // a base is a lambda's closure that may convert
    u32 own = 0;
    u32 own_inst = 0;
    QualType own_type = 0;
    bool own_explicit = false;
    bool own_several = false;
    u32 implicit = 0;  // the one that is not explicit, if one alone is
    u32 implicit_inst = 0;
    QualType implicit_type = 0;
    bool implicit_several = false;
    QualType bool_type = type_builtin(s, Builtin::Bool);
    // The class and its bases, breadth first.
    bool virtual_seen = false;
    for (u32 next = 0; next < count; ++next) {
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        if (!class_pattern(s, stack[next].decl, stack[next].inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return -1;
        for (u32 i = 0; i < base_count; ++i) {
            if (bases[i].decl == 0) {
                // A lambda's closure: one that captures nothing converts to a pointer to a
                // function, which of them is for the target to say; one that captures has none.
                const Type cc = canonical_type(s, bases[i].inst);
                if (cc.kind != TypeKind::Closure || tok_is(s, p->nodes.data[cc.a].tok + 1, Tok::RSquare)) closure = true;
                continue;
            }
            if (count == 32) return -1;
            virtual_seen |= bases[i].is_virtual != 0;
            stack[count++] = Entity{bases[i].decl, bases[i].inst};
        }
    }
    // (Of a class that more than one class has some for: those that no other hides, where they are told.)
    ConversionFound visible[kConversionsKept] = {};
    u32 visible_count = 0;
    bool looked = false;
    bool visible_known = false;
    bool some_before = false;
    for (u32 next = 0; next < count; ++next) {
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        if (!class_pattern(s, stack[next].decl, stack[next].inst, &def, &env, &why)) return -1;
        u32 scope = p->decls.data[def].own_scope;
        const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
        u32 steps = 0;
        if (next != 0 && found != nullptr && !looked && (some_before || count > next + 1)) {
            visible_known = all_conversion_functions(s, Entity{c.a, c.d}, true, visible, &visible_count, true);
            looked = true;
        }
        some_before = some_before || found != nullptr;
        for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
            const Decl& d = p->decls.data[x];
            if (d.scope != scope) continue;
            if (++steps > 64) return -1;
            if (visible_known && next != 0 && d.kind == DeclKind::Function && !(d.flags & kDeclTemplated) && !conversion_is_among(s, visible, visible_count, x, env)) continue;
            // The conversion function looked at, and the instance it is read in.
            u32 fn_decl = x;
            u32 fn_env = env;
            if (d.kind == DeclKind::FunctionTemplate) {
                // A template: what it converts to is deduced from what is wanted. One that is
                // explicit is no part of an implicit conversion.
                // Nor is one written to convert to a class ("operator TArray<U, A>&()").
                QualType pattern = d.target != 0 ? conversion_target(s, d.target, env) : 0;
                Type written = pattern != 0 ? canonical_type(s, pattern) : Type{};
                if (written.kind == TypeKind::LValueRef || written.kind == TypeKind::RValueRef) written = canonical_type(s, written.a);
                if (written.kind == TypeKind::Record) continue;
                // ("template <class U> operator U*()": only a pointer type that is wanted by name deduces it, so it gives
                // no operator or condition a number or a pointer, [temp.deduct.conv].)
                if (written.kind == TypeKind::Pointer && canonical_type(s, written.a).kind == TypeKind::Param && (explicit_too || only == kConvertNumbers || only == kConvertIntegers)) continue;
                // (One written to convert to a type of its own, not of the template's parameters,
                // "template <class = void> operator bool() const": that type is what it converts
                // to, as a function that is no template does.)
                u32 made = 0;
                if (pattern != 0 && !is_unresolved(s, pattern) && written.kind != TypeKind::Param &&
                    deduce_conversion(s, x, env, pattern, &made, whole) == 1) {
                    fn_decl = d.target;
                    fn_env = made;
                } else {
                    // ("template <class T> operator T()" whose constraints no number and no plain
                    // pointer satisfy, basic_const_iterator's "operator _Other()" of a constant
                    // iterator: none to a number or a pointer.)
                    if (written.kind == TypeKind::Param && !converts_to_some_scalar(s, x, env)) continue;
                    if (d.target == 0 || explicit_too || !has_keyword(s, d.target, Kw::explicit_) || explicit_is_conditional(s, d.target)) templates = true;
                    continue;
                }
            } else {
                // ("using Super::operator bool;": the base's, which is looked at with the bases.)
                if (d.kind == DeclKind::UsingDecl) continue;
                if (d.kind != DeclKind::Function) return -1;
                if (d.flags & kDeclTemplated) continue;  // the template's own function
            }
            // ("explicit(condition)" as the condition is in the class: "explicit(false)" is not.)
            bool is_explicit = explicit_in(s, fn_decl, fn_env) != 0;
            if (!explicit_too && is_explicit) continue;
            // (A deleted one is never what a program that compiles converts by: TNotNull's
            // "operator bool() const = delete".)
            const DeclSyntax* fx = syntax_or_null(s, fn_decl);
            if (fx != nullptr && (fx->extra & kSyntaxDeleted)) continue;
            QualType type = decl_type(s, fn_decl, fn_env);
            if (type == 0 || is_unresolved(s, type)) return -1;
            const Type ft = canonical_type(s, type);
            if (ft.kind != TypeKind::Function) return -1;
            const u32 flags = object_flags(s, fn_decl, ft, whole);
            if ((is_const && !(flags & kTypeConst)) || (is_volatile && !(flags & kTypeVolatile))) continue;
            if (rvalue && (flags & kTypeRefLValue) && (!(flags & kTypeConst) || (flags & kTypeVolatile))) continue;
            if (lvalue && (flags & kTypeRefRValue)) continue;
            // (Nor one whose requires-clause does not hold: view_interface's "operator bool()
            // const requires _Can_empty<const _Derived>" of a view that is empty only unconst.)
            if (constraints_leave_out(s, fn_decl, fn_env)) continue;
            QualType target = conversion_target(s, fn_decl, fn_env);
            if (target == 0 || is_unresolved(s, target)) return -1;
            if (virtual_seen && !visible_known && conversion_hider(s, stack, count, next, target) >= 0) continue;
            Expr value = expr_of_declared(s, target, false);
            if (value.type == 0) return -1;
            if (canonical_type(s, value.type).kind == TypeKind::Record) continue;  // to another class: no built-in operator takes it
            const Type vc = canonical_type(s, value.type);
            // (What an explicit one gives that is no bool is no operand of "!", "&&" and "||", [over.match.conv]/1.)
            if (truth && is_explicit && !(vc.kind == TypeKind::Builtin && vc.builtin == Builtin::Bool)) continue;
            // (A nullptr_t from a conversion function is made no bool.)
            if (explicit_too && only == kConvertAny && vc.kind == TypeKind::Builtin && vc.builtin == Builtin::NullPtr) continue;
            // (Nor is a scoped enumeration.)
            if (explicit_too && only == kConvertAny && vc.kind == TypeKind::Enum && expr_is_scoped_enum(s, vc)) continue;
            // (A reference to a function is one too: what it gives is called, or read through, as a pointer is.)
            if (only == kConvertPointers && vc.kind != TypeKind::Pointer && vc.kind != TypeKind::Function) continue;
            if (only == kConvertIntegers && vc.kind != TypeKind::Enum && !(vc.kind == TypeKind::Builtin && builtin_is_integer(vc.builtin))) continue;
            // (A static_cast to int32 of PCG's FPCGDataTypeIdentifier, by its "operator uint32()"
            // beside "operator EPCGDataType()", a scoped enumeration.)
            if (only == kConvertNumbers && (vc.kind != TypeKind::Builtin && (vc.kind != TypeKind::Enum || expr_is_scoped_enum(s, vc)))) continue;
            QualType plain = canonical(s, value.type) & ~kQualMask;
            // (Of "operator bool()" and "operator bool() const" of one class, the first for an
            // object that is not const: it binds the object better.)
            const bool is_template = fn_decl != x;
            if (plain == bool_type) {
                const u32 binds = flags & (kTypeConst | kTypeRefLValue | kTypeRefRValue | kObjectByValue | kObjectPart);
                const bool beside = to_bool != 0 && (to_bool_level == next || visible_known);
                bool better = to_bool == 0 || (beside && converts_better(binds, to_bool_flags, is_const, rvalue));
                if (beside && !better && !converts_better(to_bool_flags, binds, is_const, rvalue)) {
                    // (Alike in what they bind: one that is no template before one that is. An explicit one and one that is not:
                    // direct-initialization from the object finds both, [over.match.conv], and neither is better.)
                    better = to_bool_template && !is_template;
                    const bool told = to_bool_template != is_template || (to_bool_level != next && (binds & kObjectByValue) == 0);
                    if (!told && (to_bool_explicit != is_explicit || ((binds ^ to_bool_flags) & kObjectByValue) != 0)) to_bool_ambiguous = true;
                }
                if (better) {
                    to_bool_ambiguous = false;
                    to_bool = fn_decl;
                    to_bool_inst = fn_env;
                    to_bool_level = next;
                    to_bool_flags = binds;
                    to_bool_explicit = is_explicit;
                    to_bool_template = is_template;
                }
            }
            // (Of the object's own constness only, for an object that is not const: those bind
            // the object better than any "const" one, "operator T*()" before "operator const T*()
            // const".)
            if (!is_const && !(flags & kTypeConst)) {
                if (own != 0 && plain != own_type) own_several = true;
                if (own == 0) {
                    own_explicit = is_explicit;
                    own = fn_decl;
                    own_inst = fn_env;
                    own_type = plain;
                }
            }
            if (chosen != 0 && plain != chosen_type) several = true;
            if (!is_explicit) {
                if (implicit != 0 && plain != implicit_type) implicit_several = true;
                if (implicit == 0) {
                    implicit = fn_decl;
                    implicit_inst = fn_env;
                    implicit_type = plain;
                }
            }
            // (Of "operator T() const&" and "operator T() &&", the first for an object that is
            // named, the second for an rvalue.)
            const bool again = chosen != 0 && plain == chosen_type && (chosen_level == next || visible_known);
            const bool alike =
                again && !converts_better(flags, chosen_flags, is_const, rvalue) && !converts_better(chosen_flags, flags, is_const, rvalue);
            if (alike && chosen_template == is_template && ((flags ^ chosen_flags) & kObjectByValue) != 0) several = true;
            if (chosen == 0 || (alike && chosen_template && !is_template) || (again && converts_better(flags, chosen_flags, is_const, rvalue))) {
                chosen_template = is_template;
                chosen = fn_decl;
                chosen_inst = fn_env;
                chosen_type = plain;
                chosen_flags = flags;
                chosen_level = next;
            }
        }
    }
    if (closure) {
        // (Not known here: what it converts to is for the target to say, closure_base_converts.)
        if (by_closure != nullptr) *by_closure = chosen == 0 && !templates;
        return -1;
    }
    if (explicit_too && to_bool != 0) {
        if (to_bool_ambiguous) return 0;
        // ("operator T*()" beside "operator bool() const", for an object that is not const: the first binds it better, which is told
        // before what follows the conversion.)
        if ((to_bool_flags & kTypeConst) != 0 && own != 0 && !own_several && !own_explicit && !templates) {
            *fn = own;
            *inst = own_inst;
            return 1;
        }
        *fn = to_bool;
        *inst = to_bool_inst;
        return 1;
    }
    if (chosen == 0) return templates ? -1 : 0;
    if (several && !templates && own != 0 && !own_several) {
        *fn = own;
        *inst = own_inst;
        return 1;
    }
    if (several && !templates && explicit_too && implicit != 0 && !implicit_several) {
        // (A condition: an explicit one to a type that is not bool is no candidate, [over.match.conv],
        // "explicit operator UPTRINT()" beside "operator T*()".)
        *fn = implicit;
        *inst = implicit_inst;
        return 1;
    }
    if (several || templates) return -1;
    *fn = chosen;
    *inst = chosen_inst;
    return 1;
}

u32 conversion_named(Sema* s, u32 found, u32 inst, u32 quals, bool rvalue) {
    const Parser* p = s->p;
    const u32 scope = p->decls.data[found].scope;
    const QualType gives = conversion_target(s, found, inst);
    const u32* named = p->names.find((u64{scope} << 32) | kNameConversion);
    if (gives == 0 || is_unresolved(s, gives) || named == nullptr) return found;
    u32 best = 0;
    u32 best_flags = 0;
    for (u32 x = *named, steps = 0; x != 0 && steps < 128; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) continue;
        const QualType target = x == found ? gives : conversion_target(s, x, inst);
        const QualType type = decl_type(s, x, inst);
        if (target == 0 || is_unresolved(s, target) || canonical(s, target) != canonical(s, gives)) continue;
        if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function || (has_trailing_requires(s, x) && trailing_clause_holds(s, x, inst) < 0)) return found;
        if (constraints_leave_out(s, x, inst)) continue;
        const u32 flags = object_flags(s, x, canonical_type(s, type));
        if ((quals & kQualConst) != 0 && !(flags & kTypeConst)) continue;
        if ((quals & kQualVolatile) != 0 && !(flags & kTypeVolatile)) continue;
        if (rvalue ? (flags & kTypeRefLValue) != 0 && !(flags & kTypeConst) : (flags & kTypeRefRValue) != 0) continue;
        const int order = best != 0 ? compare_object(flags, best_flags) : -1;
        if (order < 0 || (order == 0 && x == found)) {
            best = x;
            best_flags = flags;
        }
    }
    return best != 0 ? best : found;
}

// The conversion functions of the class and its bases in `list`. A template is there as made for `to`; for 0 (whatever is wanted)
// the templates that are not explicit are left out, and *templates says so. False where they are not told.
static bool gather_conversions(Sema* s, const Type& fc, QualType to, bool direct, ConversionChoice* list, u32* count_out, bool* templates,
                               QualType object) {
    const Parser* p = s->p;
    *count_out = 0;
    if (fc.d == 0 && never_defined_class(s, type_record(s, tag_key(s, fc.a), 0))) return true;  // (only declared: it has none)
    const u32 kMostClasses = 64;
    Entity classes[kMostClasses] = {};
    u32 count = 0;
    u32 class_count = 1;
    bool known = true;
    classes[0] = Entity{fc.a, fc.d};
    for (u32 next = 0; next < class_count && known; ++next) {
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        if (!class_pattern(s, classes[next].decl, classes[next].inst, &def, &env, &why)) {
            known = false;
            break;
        }
        const u32 scope = p->decls.data[def].own_scope;
        const u32* named = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
        const u32 first_here = count;
        for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0 && known; x = p->decls.data[x].prev_named) {
            const Decl& d = p->decls.data[x];
            if (d.scope != scope || (d.kind == DeclKind::Function && (d.flags & kDeclTemplated)) || (d.kind == DeclKind::UsingDecl && brings_the_only_ones(s, classes[next]))) continue;
            if (++steps > 128 || count == kMostConversions || (d.kind != DeclKind::Function && d.kind != DeclKind::FunctionTemplate)) {
                known = false;
                break;
            }
            ConversionChoice one = {};
            one.cls = classes[next];
            one.fn = x;
            one.inst = env;
            one.env = env;
            one.is_template = d.kind == DeclKind::FunctionTemplate;
            // (A template of a base is hidden by one of a class derived from it that converts to the same, as any of them is.)
            bool hidden = false;
            for (u32 k = 0; k < next && one.is_template && !hidden && known; ++k) {
                bool derived = false;
                u32 other_def = 0;
                u32 other_env = 0;
                if (!is_base_of(s, classes[next], classes[k], &derived, &why, 0) || !derived || !class_pattern(s, classes[k].decl, classes[k].inst, &other_def, &other_env, &why)) continue;
                const u32 other_scope = p->decls.data[other_def].own_scope;
                const u32* others = other_scope != 0 ? p->names.find((u64{other_scope} << 32) | kNameConversion) : nullptr;
                for (u32 y = others != nullptr ? *others : 0, seen = 0; y != 0 && seen < 128 && !hidden; y = p->decls.data[y].prev_named, ++seen) {
                    hidden = p->decls.data[y].scope == other_scope && p->decls.data[y].kind == DeclKind::FunctionTemplate && conversion_template_hides(s, y, other_env, x, env);
                }
            }
            if (hidden) continue;
            if (one.is_template) {
                one.fn = d.target;
                if (one.fn == 0) {
                    known = false;
                    break;
                }
                if (!direct && explicit_in(s, one.fn, env) == 1) continue;
                if (to == 0) {
                    *templates = true;
                    continue;
                }
                const int made = deduce_conversion(s, x, env, to, &one.inst, object);
                if (made < 0) {
                    known = false;
                    break;
                }
                if (made == 0) continue;
            } else if (has_trailing_requires(s, x)) {
                const int holds = trailing_clause_holds(s, x, env);
                if (holds == 0) continue;
                if (holds < 0) known = false;
            }
            if (!one.is_template && constraints_leave_out(s, x, env)) continue;
            const DeclSyntax* syntax = syntax_or_null(s, one.fn);
            one.deleted = syntax != nullptr && (syntax->extra & kSyntaxDeleted);
            const int is_explicit = explicit_in(s, one.fn, one.inst);
            one.is_explicit = is_explicit != 0;
            const QualType type = decl_type(s, one.fn, one.inst);
            one.gives = conversion_target(s, one.fn, one.inst);
            if (is_explicit < 0 || type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function || one.gives == 0 || is_unresolved(s, one.gives)) {
                known = false;
                break;
            }
            one.flags = object_flags(s, one.fn, canonical_type(s, type), object);
            // (Declared again where it is defined: one function, explicit if either says so.)
            bool again = false;
            for (u32 i = first_here; i < count && !again && !one.is_template && !has_trailing_requires(s, x); ++i) {
                again = !list[i].is_template && list[i].flags == one.flags && canonical(s, list[i].gives) == canonical(s, one.gives) && !has_trailing_requires(s, list[i].fn);
                if (again) {
                    list[i].is_explicit = list[i].is_explicit || one.is_explicit;
                    list[i].deleted = list[i].deleted || one.deleted;
                }
            }
            if (!again) list[count++] = one;
        }
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        if (known && !class_bases(s, def, env, &bases, &base_count, &why)) known = false;
        for (u32 i = 0; i < base_count && known; ++i) {
            // (A lambda's closure: what it converts to is for closure_base_converts.)
            if (bases[i].decl == 0 || class_count == kMostClasses) {
                known = false;
                break;
            }
            bool seen = false;
            for (u32 k = 0; k < class_count && !seen; ++k) seen = tag_key(s, classes[k].decl) == tag_key(s, bases[i].decl) && classes[k].inst == bases[i].inst;
            if (!seen) classes[class_count++] = Entity{bases[i].decl, bases[i].inst};
        }
    }
    ConversionFound visible[kConversionsKept] = {};
    u32 visible_count = 0;
    if (known && class_count > 1 && count > 1 && all_conversion_functions(s, Entity{fc.a, fc.d}, true, visible, &visible_count, true)) {
        u32 kept = 0;
        for (u32 i = 0; i < count; ++i) {
            if (!list[i].is_template && !conversion_is_among(s, visible, visible_count, list[i].fn, list[i].inst)) continue;
            list[kept] = list[i];
            list[kept++].visible = true;
        }
        count = kept;
    }
    *count_out = count;
    return known;
}

// What a reference to a number, an enumeration or a pointer may bind to directly, for pick_conversion: those functions alone are
// looked at.
enum class Binds : u8 {
    No,       // (a value is wanted)
    LValue,   // an lvalue of a type the reference refers to
    RValue,   // a value, but no lvalue of the very type an rvalue reference refers to
    OfLValue,  // a value of an lvalue that a function returns
    OfRValue,  // a value of what is returned otherwise
    Itself,    // an object of the very type, returned as a "T&&"
};

// Of two conversion functions whose pointers, of types `a` and `b`, are made a "void*": the one of the base's is better, [over.ics.rank]/4.
static int nearer_to_void(Sema* s, QualType a, QualType b) {
    Type to[2] = {canonical_type(s, a), canonical_type(s, b)};
    for (Type& one : to) {
        if (one.kind == TypeKind::LValueRef || one.kind == TypeKind::RValueRef) one = canonical_type(s, one.a);
        if (one.kind != TypeKind::Pointer) return 0;
        one = canonical_type(s, one.a);
        if (one.kind != TypeKind::Record) return 0;
    }
    if (base_distance(s, Entity{to[1].a, to[1].d}, Entity{to[0].a, to[0].d}, 0) > 0) return -1;
    return base_distance(s, Entity{to[0].a, to[0].d}, Entity{to[1].a, to[1].d}, 0) > 0 ? 1 : 0;
}

// Of those in `list`, the one that converts the object to `to` ([over.match.conv]; for `binds`, `to` the type referred to with its
// qualifiers, [over.match.ref]), and what follows it in *second: its place, ~0u
// where two are as good, kMostConversions where none does. *known false where that is not told.
static u32 pick_conversion(Sema* s, const ConversionChoice* list, u32 count, QualType object, bool rvalue, bool lvalue, QualType to, bool direct, bool* known_out, Conv* second, Binds binds = Binds::No) {
    const u32 to_quals = qt_quals(to);
    if (binds != Binds::No) to &= ~kQualMask;
    const Type tc = canonical_type(s, to);
    const bool to_bool = tc.kind == TypeKind::Builtin && tc.builtin == Builtin::Bool;
    const u32 object_quals = qt_quals(canonical(s, object));
    bool known = true;
    Conv after[kMostConversions] = {};
    // Which can be called and give what is wanted.
    for (u32 i = 0; i < count && known; ++i) {
        const ConversionChoice& f = list[i];
        // (One of a base is hidden by one to the same type of a class derived from it.)
        bool hidden = false;
        for (u32 k = 0; k < i && !hidden && !f.is_template && !f.visible; ++k) {
            if (list[k].is_template || canonical(s, list[k].gives) != canonical(s, f.gives) || (list[k].cls.decl == f.cls.decl && list[k].cls.inst == f.cls.inst)) continue;
            bool derived = false;
            Why why = Why::None;
            if (!is_base_of(s, f.cls, list[k].cls, &derived, &why, 0)) known = false;
            hidden = derived;
        }
        after[i] = conv_of(Rank::None);
        if (hidden || (f.is_explicit && !direct)) continue;
        if (((object_quals & kQualConst) && !(f.flags & kTypeConst)) || ((object_quals & kQualVolatile) && !(f.flags & kTypeVolatile))) continue;
        if (rvalue && (f.flags & kTypeRefLValue) && (!(f.flags & kTypeConst) || (f.flags & kTypeVolatile))) continue;
        if (lvalue && (f.flags & kTypeRefRValue)) continue;
        if (!rvalue && !lvalue && (f.flags & (kTypeRefLValue | kTypeRefRValue))) known = false;
        const Expr value = expr_of_declared(s, f.gives, false);
        if (value.type == 0) known = false;
        if (!known || canonical_type(s, value.type).kind == TypeKind::Record || canonical_type(s, value.type).kind == TypeKind::Closure) continue;
        const QualType plain = canonical(s, value.type) & ~kQualMask;
        if (to_bool && canonical_type(s, plain).builtin == Builtin::NullPtr && canonical_type(s, plain).kind == TypeKind::Builtin) continue;
        const Type gc = canonical_type(s, f.gives);
        if (binds == Binds::RValue && plain == to && gc.kind == TypeKind::LValueRef) continue;
        if (binds == Binds::OfLValue && gc.kind != TypeKind::LValueRef) continue;
        if (binds == Binds::Itself && (plain != to || gc.kind != TypeKind::RValueRef)) continue;
        if (binds == Binds::OfRValue && gc.kind == TypeKind::LValueRef) continue;
        if (binds == Binds::LValue) {
            const u32 quals = gc.kind == TypeKind::LValueRef ? qt_quals(canonical(s, gc.a)) : 0;
            if (plain != to || gc.kind != TypeKind::LValueRef || (quals & ~to_quals) != 0) continue;
            after[i] = conv_of(Rank::Exact);
            after[i].is_ref = true;
            // ("operator T&" for a "const int&": T is const int.)
            const bool any = f.is_template && quals != to_quals && converts_to_any(s, s->p->decls.data[f.fn].parent, f.env);
            after[i].ref_quals = static_cast<u8>(any ? to_quals : quals);
            continue;
        }
        after[i] = plain == to ? conv_of(Rank::Exact) : convert_value(s, value, to, false, to_bool && direct, 0);
        if (after[i].rank == Rank::Unknown) known = false;
        // (An explicit one takes part only if it gives the type itself, or one a qualification conversion makes it.)
        if (f.is_explicit && plain != to && !(after[i].rank == Rank::Exact && after[i].qualifies)) after[i] = conv_of(Rank::None);
        if (after[i].rank == Rank::User) after[i] = conv_of(Rank::None);
    }
    u32 best = kMostConversions;
    for (u32 i = 0; i < count && known && (best == ~0u || best == kMostConversions); ++i) {
        if (after[i].rank == Rank::None) continue;
        best = ~0u;
        bool wins = true;
        for (u32 k = 0; k < count && wins; ++k) {
            if (k == i || after[k].rank == Rank::None) continue;
            int order = compare_object(list[i].flags, list[k].flags);
            if (order == 0) order = compare_conv(after[i], after[k]);
            if (order == 0 && after[i].to_void && after[k].to_void) order = nearer_to_void(s, list[i].gives, list[k].gives);
            // (Of references to one type, the less qualified.)
            if (order == 0 && after[i].ref_quals != after[k].ref_quals) order = (after[i].ref_quals & ~after[k].ref_quals) == 0 ? -1 : 1;
            if (order == 0 && list[i].is_template != list[k].is_template) order = list[i].is_template ? 1 : -1;
            if (order == 0 && list[i].is_template) {
                order = conversion_template_order(s, s->p->decls.data[list[i].fn].parent, list[i].env, s->p->decls.data[list[k].fn].parent, list[k].env);
            }
            wins = order < 0;
        }
        if (wins) best = i;
    }
    *known_out = known;
    if (best < count) *second = after[best];
    return best;
}

// The instance of conversion function `fn`, `inst` where it is chosen for the type a reference refers to: of a template, as it is
// deduced for the `reference` itself, with the qualifiers.
static u32 deduced_for_reference(Sema* s, u32 fn, u32 inst, QualType reference) {
    const Parser* p = s->p;
    const Type rc = canonical_type(s, reference);
    if (inst == 0 || !(p->decls.data[fn].flags & kDeclTemplated) || (rc.kind != TypeKind::LValueRef && rc.kind != TypeKind::RValueRef) || qt_quals(canonical(s, rc.a)) == 0) return inst;
    const u32 parent = s->insts.data[inst].parent;
    const u32* named = p->names.find((u64{p->decls.data[s->insts.data[inst].tmpl].scope} << 32) | kNameConversion);
    for (u32 x = named != nullptr ? *named : 0; x != 0; x = p->decls.data[x].prev_named) {
        u32 made = 0;
        if (p->decls.data[x].kind == DeclKind::FunctionTemplate && p->decls.data[x].target == fn) return deduce_conversion(s, x, parent, reference, &made) == 1 ? made : inst;
    }
    return inst;
}

// value_conversion, with the conversion after the function in *second_out. `to` may be a reference: what [dcl.init.ref]/5 binds it by.
// (*refused, where given: whether it is certain that none converts it: there is none, two are as good, or the one is deleted.)
static int value_conversion_after(Sema* s, QualType from, QualType to, bool direct, u32* fn_out, u32* inst_out, QualType* holder_out, Conv* second_out, bool* refused) {
    const TypeKind to_kind = canonical_type(s, to).kind;
    const bool lvalue_wanted = to_kind == TypeKind::LValueRef;
    const bool reference = lvalue_wanted || to_kind == TypeKind::RValueRef;
    if (reference) to = canonical_type(s, to).a;
    const u32 to_quals = reference ? qt_quals(canonical(s, to)) : 0;
    const QualType bound = to;
    const TypeKind category = canonical_type(s, from).kind;
    const bool rvalue = category == TypeKind::RValueRef;
    const bool lvalue = category == TypeKind::LValueRef;
    if (rvalue || lvalue) from = canonical_type(s, from).a;
    const Type fc = canonical_type(s, from);
    if (fc.kind != TypeKind::Record || to == 0 || is_unresolved(s, to)) return -1;
    to = canonical(s, to) & ~kQualMask;
    const Type tc = canonical_type(s, to);
    if (tc.kind != TypeKind::Builtin && tc.kind != TypeKind::Enum && tc.kind != TypeKind::Pointer && tc.kind != TypeKind::MemberPointer) return -1;
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 count = 0;
    bool known = gather_conversions(s, fc, to, direct, list, &count, nullptr, rvalue || lvalue ? type_reference(s, from, rvalue) : 0);
    Conv after = {};
    // (An lvalue reference: an lvalue it binds to, before a temporary of the value.)
    u32 best = kMostConversions;
    if (lvalue_wanted && known) best = pick_conversion(s, list, count, from, rvalue, lvalue, to | to_quals, direct, &known, &after, Binds::LValue);
    // (A temporary of a value: clang-cl looks first at the functions that return a "T&" for a "const T&", and at the others for a "T&&",
    // whatever is converted better. Where overloads are compared, an rvalue reference is bound to an object of its type that a
    // function returns a "T&&" to, else to a temporary made as a value is, but not by a function that returns a "T&", [over.ics.ref]/3.)
    const bool compared = second_out != nullptr;
    if (reference && (!lvalue_wanted || to_quals == kQualConst) && known && best == kMostConversions && !(compared && lvalue_wanted)) {
        best = pick_conversion(s, list, count, from, rvalue, lvalue, to, direct, &known, &after, lvalue_wanted ? Binds::OfLValue : compared ? Binds::Itself : Binds::OfRValue);
    }
    if ((!lvalue_wanted || to_quals == kQualConst) && known && best == kMostConversions) {
        best = pick_conversion(s, list, count, from, rvalue, lvalue, to, direct, &known, &after, reference && !lvalue_wanted && !compared ? Binds::RValue : Binds::No);
        if (best < count && compared && reference && !lvalue_wanted && canonical_type(s, list[best].gives).kind == TypeKind::LValueRef) best = kMostConversions;
    }
    int answer = !known ? -1 : best == kMostConversions ? 0 : best == ~0u || list[best].deleted ? -1 : 1;
    if (refused != nullptr) *refused = known && answer != 1;
    if (answer == 1) {
        *fn_out = list[best].fn;
        *inst_out = reference ? deduced_for_reference(s, list[best].fn, list[best].inst, type_reference(s, bound, !lvalue_wanted)) : list[best].inst;
        if (rvalue || lvalue) *inst_out = conversion_for_object(s, *fn_out, *inst_out, type_reference(s, from, rvalue));
        *holder_out = type_record(s, tag_key(s, list[best].cls.decl), list[best].cls.inst);
        if (second_out != nullptr) *second_out = after;
    }
    temp_end(temp);
    return answer;
}

int value_conversion(Sema* s, QualType from, QualType to, bool direct, u32* fn, u32* inst, QualType* holder) {
    return value_conversion_after(s, from, to, direct, fn, inst, holder, nullptr);
}

bool class_shares_no_scalar(Sema* s, const Expr& object, const Expr& other) {
    const QualType from = type_reference(s, object.type, object.category != kLvalue);
    const QualType own = canonical(s, other.type) & ~kQualMask;
    const Type oc = canonical_type(s, own);
    const bool null = oc.kind == TypeKind::Builtin && oc.builtin == Builtin::NullPtr;
    if ((!is_number(oc) && oc.kind != TypeKind::Enum && !null) || (other.is_null && !null)) return false;
    const auto gives = [&](QualType type) {
        u32 fn = 0;
        u32 inst = 0;
        QualType holder = 0;
        return value_conversion(s, from, type, false, &fn, &inst, &holder) != 0;
    };
    if (gives(own)) return false;
    if (null) {
        // (The pointers that a function of the class, no template, converts to.)
        const Type c = canonical_type(s, object.type);
        ConversionFound found[kConversionsKept] = {};
        u32 count = 0;
        u32 to_any = 0;
        u32 to_pointer = 0;
        u32 some = 0;
        if (!conversion_templates(s, Entity{c.a, c.d}, false, &to_any, &to_pointer, 0, nullptr, true, &some) || to_any + to_pointer != 0)
            return false;
        if (!all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count)) return false;
        for (u32 i = 0; i < count; ++i) {
            const Expr given = expr_of_declared(s, found[i].target, false);
            if (found[i].is_explicit) continue;
            if (given.type == 0) return false;
            const Type gc = canonical_type(s, given.type);
            if (gc.kind != TypeKind::Record && gc.kind != TypeKind::Enum && !is_number(gc)) return false;
        }
        return true;
    }
    for (Builtin number : kPromoted) {
        if (!expr_is_scoped_enum(s, oc) && gives(type_builtin(s, number))) return false;
    }
    return true;
}

int class_makes_value(Sema* s, const Expr& object, QualType to, bool direct, Expr* value) {
    u32 fn = 0;
    u32 inst = 0;
    QualType holder = 0;
    bool refused = false;
    if (value_conversion_after(s, type_reference(s, object.type, object.category != kLvalue), to, direct, &fn, &inst, &holder, nullptr, &refused) != 1) return refused ? 0 : -1;
    *value = expr_of_declared(s, conversion_target(s, fn, inst), false);
    return value->type != 0 ? 1 : -1;
}

bool class_refers_to(Sema* s, const Expr& object, QualType to, bool to_lvalue) {
    const TypeKind category = object.category == kLvalue ? TypeKind::LValueRef : TypeKind::RValueRef;
    const Type fc = canonical_type(s, object.type);
    const TypeKind kind = canonical_type(s, to).kind;
    if (fc.kind != TypeKind::Record || (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer && kind != TypeKind::MemberPointer)) return false;
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 count = 0;
    Conv after = {};
    bool known = gather_conversions(s, fc, canonical(s, to) & ~kQualMask, false, list, &count, nullptr,
                                    type_reference(s, object.type, object.category != kLvalue));
    u32 best = kMostConversions;
    if (known && count != 0) {
        const bool rvalue = category == TypeKind::RValueRef;
        best = pick_conversion(s, list, count, object.type, rvalue, !rvalue, canonical(s, to), false, &known, &after, to_lvalue ? Binds::LValue : Binds::Itself);
    }
    const bool refers = known && best < count && !list[best].deleted;
    temp_end(temp);
    return refers;
}

bool class_converts_to_no(Sema* s, const Expr& object, QualType to, bool direct) {
    u32 fn = 0;
    u32 inst = 0;
    QualType holder = 0;
    return value_conversion(s, type_reference(s, object.type, object.category != kLvalue), to, direct, &fn, &inst, &holder) == 0;
}

// The conversion function an operand of class type is given to a built-in operator by ([over.built]), whose other operand settles
// the type among those the operator takes: to a number, or for `wanted.pointer` to a pointer. 1 with *fn_out, 0 if the class
// has none, -1 if that is not told or is ambiguous.
static int operand_conversion(Sema* s, QualType from, OperandWanted wanted_as, u32* fn_out, u32* inst_out) {
    const TypeKind category = canonical_type(s, from).kind;
    const bool rvalue = category == TypeKind::RValueRef;
    const bool lvalue = category == TypeKind::LValueRef;
    if (rvalue || lvalue) from = canonical_type(s, from).a;
    const Type fc = canonical_type(s, from);
    if (fc.kind != TypeKind::Record) return -1;
    if (wanted_as.beside != 0) {
        // (To the other operand's own type first, which that operand needs no conversion for.)
        QualType holder = 0;
        const int own = value_conversion(s, type_reference(s, from, !lvalue), wanted_as.beside, false, fn_out, inst_out, &holder);
        if (own != 0) return own;
    }
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    QualType* targets = push_array<QualType>(&s->scratch, kMostConversions);
    u32 count = 0;
    bool templates = false;
    bool known = gather_conversions(s, fc, 0, false, list, &count, &templates, rvalue || lvalue ? type_reference(s, from, rvalue) : 0);
    ConversionChoice chosen = {};
    // (The types the built-in operator takes: the promoted arithmetic types, or the pointers the class converts to.)
    const Builtin numbers[] = {Builtin::Int, Builtin::UInt, Builtin::Long, Builtin::ULong, Builtin::LongLong, Builtin::ULongLong, Builtin::Float, Builtin::Double, Builtin::LongDouble};
    u32 wanted = 0;
    if (wanted_as.pointer || wanted_as.member) {
        // (A template says nothing of what pointers there are.)
        for (u32 i = 0; i < count && known; ++i) {
            if (list[i].is_explicit) continue;
            const Expr value = expr_of_declared(s, list[i].gives, false);
            const Type vc = value.type != 0 ? canonical_type(s, value.type) : Type{};
            if (vc.kind != (wanted_as.member ? TypeKind::MemberPointer : TypeKind::Pointer)) continue;
            // (Nothing of a void is taken by "*x" and "x[i]".)
            const Type pc = canonical_type(s, vc.a);
            if (wanted_as.pointer && !wanted_as.any_pointer && pc.kind == TypeKind::Builtin && pc.builtin == Builtin::Void) continue;
            targets[wanted++] = canonical(s, value.type) & ~kQualMask;
        }
    } else {
        for (Builtin number : numbers) targets[wanted++] = type_builtin(s, number);
    }
    for (u32 i = 0; i < wanted && known; ++i) {
        if (templates) {
            count = 0;
            known = gather_conversions(s, fc, targets[i], false, list, &count, nullptr, rvalue || lvalue ? type_reference(s, from, rvalue) : 0);
            if (!known) break;
        }
        Conv after = {};
        const u32 one = pick_conversion(s, list, count, from, rvalue, lvalue, targets[i], false, &known, &after);
        if (one == kMostConversions) continue;
        if (one == ~0u || list[one].deleted || (chosen.fn != 0 && (chosen.fn != list[one].fn || chosen.inst != list[one].inst))) {
            known = false;
            break;
        }
        chosen = list[one];
    }
    const int answer = !known ? -1 : chosen.fn == 0 ? 0 : 1;
    if (answer == 1) {
        *fn_out = chosen.fn;
        *inst_out = chosen.inst;
    }
    temp_end(temp);
    return answer;
}

// The conversion function whose reference a built-in "++x" or "x += y" changes, for an operand of class type: 1 with *fn_out, 0 if
// the class has none, -1 if that is not told or is ambiguous.
static int place_conversion(Sema* s, QualType from, u32* fn_out, u32* inst_out) {
    const TypeKind category = canonical_type(s, from).kind;
    const bool rvalue = category == TypeKind::RValueRef;
    const bool lvalue = category == TypeKind::LValueRef;
    if (rvalue || lvalue) from = canonical_type(s, from).a;
    const Type fc = canonical_type(s, from);
    if (fc.kind != TypeKind::Record) return -1;
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 count = 0;
    bool templates = false;
    bool known = gather_conversions(s, fc, 0, false, list, &count, &templates, rvalue || lvalue ? type_reference(s, from, rvalue) : 0);
    if (known && templates) {
        // (A template that returns no lvalue, "operator T*()", gives nothing that can be changed.)
        u32 to_any = 0;
        u32 to_pointer = 0;
        bool to_lvalue = false;
        known = conversion_templates(s, Entity{fc.a, fc.d}, false, &to_any, &to_pointer, 0, &to_lvalue) && !to_lvalue;
    }
    u32 chosen = kMostConversions;
    for (u32 i = 0; i < count && known; ++i) {
        const Type gc = canonical_type(s, list[i].gives);
        if (gc.kind != TypeKind::LValueRef || (qt_quals(canonical(s, gc.a)) & (kQualConst | kQualVolatile))) continue;
        const Type held = canonical_type(s, gc.a);
        if (!is_number(held) && held.kind != TypeKind::Pointer) continue;
        // (No arithmetic changes a pointer to void or to a function.)
        const Type pointee = held.kind == TypeKind::Pointer ? canonical_type(s, held.a) : Type{};
        if (pointee.kind == TypeKind::Function || (pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void)) continue;
        Conv after = {};
        const u32 one = pick_conversion(s, list, count, from, rvalue, lvalue, canonical(s, gc.a), false, &known, &after, Binds::LValue);
        if (one == kMostConversions || one == chosen) continue;
        if (one == ~0u || list[one].deleted || chosen != kMostConversions) known = false;
        chosen = one;
    }
    const int answer = !known ? -1 : chosen == kMostConversions ? 0 : 1;
    if (answer == 1) {
        *fn_out = list[chosen].fn;
        *inst_out = list[chosen].inst;
    }
    temp_end(temp);
    return answer;
}

bool conversion_binds_better(Sema* s, QualType cls, u32 a, u32 a_inst, u32 b, u32 b_inst) {
    const Type c = canonical_type(s, cls);
    const bool rvalue = c.kind == TypeKind::RValueRef;
    const QualType object = rvalue || c.kind == TypeKind::LValueRef ? canonical(s, c.a) : canonical(s, cls);
    const QualType at = decl_type(s, a, a_inst);
    const QualType bt = decl_type(s, b, b_inst);
    if (at == 0 || bt == 0 || is_unresolved(s, at) || is_unresolved(s, bt)) return false;
    return converts_better(object_flags(s, a, canonical_type(s, at), cls), object_flags(s, b, canonical_type(s, bt), cls),
                           (qt_quals(object) & kQualConst) != 0, rvalue);
}

int class_scalar_conversion_to(Sema* s, const Expr& object, QualType to) {
    // (To a scoped enumeration, only by a conversion function to itself.)
    const Type wanted = canonical_type(s, to);
    Expr value = {};
    if (wanted.kind == TypeKind::Enum && expr_is_scoped_enum(s, wanted)) return class_makes_value(s, object, to, true, &value);
    u32 fn = 0;
    u32 inst = 0;
    bool by_closure = false;
    int found = scalar_conversion(s, type_reference(s, object.type, object.category != kLvalue), true, kConvertAny, &fn, &inst, &by_closure);
    if (found == -1 && by_closure) return closure_base_converts(s, object.type, to, 0);
    return found;
}

// Whether `op` changes its left operand, "+=" and the like, or the postfix "++".
static bool changes_left(Tok op) { return compound_operator(op) != Tok::Eof || op == Tok::PlusPlus || op == Tok::MinusMinus; }

QualType class_function_pointer(Sema* s, const Expr& object) {
    const Type c = canonical_type(s, object.type);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    QualType only = 0;
    if (c.kind != TypeKind::Record || !all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count)) return 0;
    for (u32 i = 0; i < count; ++i) {
        if (found[i].is_explicit || !takes_object(found[i], qt_quals(canonical(s, object.type)), object.category)) continue;
        const QualType type = expr_of_declared(s, found[i].target, false).type;
        const Type t = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (t.kind != TypeKind::Pointer || canonical_type(s, t.a).kind != TypeKind::Function) continue;
        if (only != 0 && only != (canonical(s, type) & ~kQualMask)) return 0;
        only = canonical(s, type) & ~kQualMask;
    }
    return only;
}

OperandWanted operand_wanted(Sema* s, Tok op, const Expr& object, const Expr& beside, bool first) {
    OperandWanted wanted = {};
    // (A lambda beside it as the pointer to a function that it converts to.)
    Expr other = beside;
    if (const Type lambda = beside.type != 0 ? canonical_type(s, beside.type) : Type{}; lambda.kind == TypeKind::Closure && beside.address_set == 0) {
        const QualType function =
            lambda_generic(s, lambda.a, lambda.d) == 0 ? closure_pointed_function(s, canonical(s, beside.type) & ~kQualMask) : 0;
        const QualType pointer = function != 0 ? type_pointer(s, function) : class_function_pointer(s, object);
        if (pointer != 0) other = expr_of_declared(s, pointer, false);
    }
    if (object.type != 0 && !is_unresolved(s, object.type) && canonical_type(s, object.type).kind == TypeKind::Record) {
        // (Of several conversions, the one the best of the built-in operators takes.)
        Expr operands[2] = {object, other};
        if (!first) {
            operands[0] = other;
            operands[1] = object;
        }
        const BuiltInChoice chosen = built_in_choice(s, op, operands, other.type != 0 ? 2 : 1);
        wanted.by = chosen.by[first ? 0 : 1];
        if (wanted.by.decl != 0) return wanted;
    }
    wanted.truth = op == Tok::Exclaim || op == Tok::AmpAmp || op == Tok::PipePipe;
    if (wanted.truth) return wanted;
    if (other.type == 0) {
        wanted.pointer = op == Tok::Star;
        wanted.place = op == Tok::PlusPlus || op == Tok::MinusMinus;
        return wanted;
    }
    if (first && changes_left(op)) {
        wanted.place = true;
        return wanted;
    }
    const bool compares = op == Tok::EqualEqual || op == Tok::ExclaimEqual || op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual || op == Tok::GreaterEqual || op == Tok::Spaceship;
    if ((!compares && !(op == Tok::Minus && first)) || is_unresolved(s, other.type)) return wanted;
    Type oc = canonical_type(s, other.type);
    if (oc.kind == TypeKind::Record) {
        // (An object that converts to a pointer alone is as one, "x - end" of an iterator's class.)
        Expr given = {};
        if (class_scalar_conversion(s, other, false, &given) != 1 || canonical_type(s, given.type).kind != TypeKind::Pointer) return wanted;
        oc = canonical_type(s, given.type);
        wanted.beside = canonical(s, given.type) & ~kQualMask;
    }
    if (oc.kind == TypeKind::Pointer && wanted.beside == 0) wanted.beside = canonical(s, other.type) & ~kQualMask;
    if (oc.kind == TypeKind::Array) wanted.beside = type_pointer(s, canonical(s, oc.a) | (qt_quals(canonical(s, other.type)) & kQualMask));
    if (oc.kind == TypeKind::Function) wanted.beside = type_pointer(s, canonical(s, other.type) & ~kQualMask);
    // (An enumeration, scoped or not, is compared as itself, "x == E::a", and so is a pointer to a member.)
    if ((oc.kind == TypeKind::Enum || oc.kind == TypeKind::MemberPointer) && compares) {
        wanted.beside = canonical(s, other.type) & ~kQualMask;
        return wanted;
    }
    wanted.pointer = wanted.beside != 0 || (compares && oc.kind == TypeKind::Builtin && oc.builtin == Builtin::NullPtr);
    wanted.any_pointer = compares;
    return wanted;
}

// scalar_conversion for an operand of a built-in operator, which wants a number before a pointer, or for `wanted.pointer` the other
// way round: where that is not what it gives, of several, what operand_conversion does.
static int operand_function(Sema* s, QualType cls, bool explicit_too, OperandWanted wanted, u32* fn, u32* inst) {
    if (wanted.by.decl != 0) {
        *fn = wanted.by.decl;
        *inst = wanted.by.inst;
        return 1;
    }
    if (wanted.member) return operand_conversion(s, cls, wanted, fn, inst);
    if (wanted.integer) return scalar_conversion(s, cls, false, kConvertIntegers, fn, inst);
    if (wanted.place && place_conversion(s, cls, fn, inst) == 1) return 1;
    const int found = scalar_conversion(s, cls, explicit_too, wanted.truth ? kConvertTruth : kConvertAny, fn, inst);
    if (explicit_too || found == 0) return found;
    if (found == 1) {
        const Expr value = expr_of_declared(s, conversion_target(s, *fn, *inst), false);
        if (value.type == 0) return 1;
        const bool enumeration = wanted.beside != 0 && !wanted.pointer;
        const Type vc = canonical_type(s, value.type);
        const Type pointee = vc.kind == TypeKind::Pointer ? canonical_type(s, vc.a) : Type{};
        const bool nothing = wanted.pointer && !wanted.any_pointer && pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void;
        if (nothing) {
            // ("*x" and "x[i]" take none to void: another there may be.)
        } else if (vc.kind == TypeKind::MemberPointer && wanted.beside == 0 && !wanted.pointer) {
            // ("x * 2" takes no pointer to a member.)
        } else if (enumeration ? (canonical(s, value.type) & ~kQualMask) == wanted.beside : (vc.kind == TypeKind::Pointer) == wanted.pointer) {
            return 1;
        }
    }
    u32 better = 0;
    u32 better_inst = 0;
    int told = operand_conversion(s, cls, wanted, &better, &better_inst);
    if (told == 0 && found == -1) {
        wanted.pointer = !wanted.pointer;
        told = operand_conversion(s, cls, wanted, &better, &better_inst);
    }
    if (told != 1) return found;
    *fn = better;
    *inst = better_inst;
    return 1;
}

int class_scalar_conversion(Sema* s, const Expr& object, bool explicit_too, Expr* out) {
    u32 fn = 0;
    u32 inst = 0;
    bool known = canonical_type(s, object.type).kind == TypeKind::Record;
    int found = scalar_conversion(s, known ? type_reference(s, object.type, object.category != kLvalue) : object.type, explicit_too, kConvertAny, &fn, &inst);
    if (found != 1) return found;
    Expr value = expr_of_declared(s, conversion_target(s, fn, inst), false);
    if (value.type == 0) return -1;
    *out = value;
    return 1;
}

int class_operand_conversion(Sema* s, const Expr& object, bool explicit_too, Expr* out, OperandWanted wanted) {
    u32 fn = 0;
    u32 inst = 0;
    bool known = canonical_type(s, object.type).kind == TypeKind::Record;
    int found = operand_function(s, known ? type_reference(s, object.type, object.category != kLvalue) : object.type, explicit_too, wanted, &fn, &inst);
    if (found != 1) return found;
    Expr value = expr_of_declared(s, conversion_target(s, fn, inst), false);
    if (value.type == 0) return -1;
    *out = value;
    return 1;
}

u32 class_operand_function(Sema* s, const Expr& object, bool explicit_too, OperandWanted wanted) {
    u32 fn = 0;
    u32 inst = 0;
    const bool known = canonical_type(s, object.type).kind == TypeKind::Record;
    return operand_function(s, known ? type_reference(s, object.type, object.category != kLvalue) : object.type, explicit_too, wanted, &fn, &inst) == 1 ? fn : 0;
}

// The conversion function class_scalar_conversion's answer is by, with the instance it is a
// member in; 0 if there is none, or which is not decided.
u32 class_scalar_function(Sema* s, QualType cls, bool explicit_too, u32* inst) {
    u32 fn = 0;
    return scalar_conversion(s, cls, explicit_too, kConvertAny, &fn, inst) == 1 ? fn : 0;
}

u32 class_operand_function(Sema* s, QualType cls, bool explicit_too, u32* inst, OperandWanted wanted) {
    u32 fn = 0;
    return operand_function(s, cls, explicit_too, wanted, &fn, inst) == 1 ? fn : 0;
}

u32 class_number_function(Sema* s, QualType cls, bool explicit_too, u32* inst) {
    u32 fn = 0;
    return scalar_conversion(s, cls, explicit_too, kConvertNumbers, &fn, inst) == 1 ? fn : 0;
}

bool class_converts_to_no_pointer(Sema* s, QualType cls) {
    u32 fn = 0;
    u32 inst = 0;
    return scalar_conversion(s, cls, false, kConvertPointers, &fn, &inst) == 0;
}

bool class_converts_to_no_number(Sema* s, QualType cls) {
    u32 fn = 0;
    u32 inst = 0;
    return scalar_conversion(s, cls, false, kConvertNumbers, &fn, &inst) == 0;
}

// The one class whose conversion functions class `cls` has, where that is a base of it: the declaration of that class, or 0.
u32 class_converts_from_base(Sema* s, QualType cls) {
    ConversionChoice list[kMostConversions] = {};
    u32 count = 0;
    bool templates = false;
    const Type c = canonical_type(s, cls);
    if (c.kind != TypeKind::Record || !gather_conversions(s, c, 0, false, list, &count, &templates) || templates || count == 0) return 0;
    for (u32 i = 0; i < count; ++i) {
        if (list[i].cls.decl != list[0].cls.decl || list[i].cls.inst != 0 || list[i].cls.decl == c.a) return 0;
    }
    return list[0].cls.decl;
}

bool class_converts_by_templates_only(Sema* s, QualType cls) {
    ConversionChoice list[kMostConversions] = {};
    u32 count = 0;
    bool templates = false;
    const Type c = canonical_type(s, cls);
    return c.kind == TypeKind::Record && gather_conversions(s, c, 0, false, list, &count, &templates) && templates && count == 0;
}

// Whether each conversion function that class `cls` or a base of it has, templates too, gives a value: no reference to an lvalue,
// through which a built-in "+=" or "++" would change something. False where that is not told.
static bool converts_to_values(Sema* s, Entity cls, u32 depth) {
    const Parser* p = s->p;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > 64 || !class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* named = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
    for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        const u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : x;
        if (++steps > 128 || fn == 0 || (d.kind != DeclKind::Function && d.kind != DeclKind::FunctionTemplate)) return false;
        const QualType to = conversion_target(s, fn, env);
        if (to == 0 || canonical_type(s, to).kind == TypeKind::LValueRef) return false;
    }
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why)) return false;
    for (u32 i = 0; i < count; ++i) {
        if (bases[i].decl == 0 || !converts_to_values(s, Entity{bases[i].decl, bases[i].inst}, depth + 1)) return false;
    }
    return true;
}

bool class_converts_to_values_only(Sema* s, QualType cls) {
    const Type c = canonical_type(s, cls);
    return c.kind == TypeKind::Record && converts_to_values(s, Entity{c.a, c.d}, 0);
}

u32 class_pointer_function(Sema* s, QualType cls, u32* inst) {
    u32 fn = 0;
    return scalar_conversion(s, cls, false, kConvertPointers, &fn, inst) == 1 ? fn : 0;
}

// The type a conversion function converts to: what is written after "operator".
// (`from` a reference to the class: the object is an rvalue or an lvalue, as for
// scalar_conversion.)
static u32 conversion_search(Sema* s, QualType from, QualType to, u32* inst, bool explicit_too, bool* ambiguous_out, QualType object) {
    const Parser* p = s->p;
    const QualType whole = object != 0 ? object : from;
    TypeKind category = canonical_type(s, from).kind;
    bool rvalue = category == TypeKind::RValueRef;
    bool lvalue = category == TypeKind::LValueRef;
    if (rvalue || lvalue) from = canonical_type(s, from).a;
    const bool is_const = (qt_quals(canonical(s, from)) & kQualConst) != 0;
    const Type fc = canonical_type(s, from);
    if (fc.kind != TypeKind::Record) return 0;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, fc.a, fc.d, &def, &env, &why)) return 0;
    u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
    QualType wanted = canonical(s, to) & ~kQualMask;
    u32 chosen = 0;
    u32 deleted = 0;
    bool chosen_explicit = false;
    bool ambiguous = false;
    u32 chosen_flags = 0;
    u32 for_lvalues = 0;  // a template's "operator T() const&", for an rvalue where nothing else is
    u32 for_lvalues_inst = 0;
    u32 by_template = 0;
    u32 by_template_inst = 0;
    u32 by_template_flags = 0;
    u32 deleted_template = 0;  // taken only where no other converts to the type
    u32 deleted_template_inst = 0;
    bool hides = false;
    for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 128; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (d.kind == DeclKind::FunctionTemplate && d.target != 0 && (explicit_too || !has_keyword(s, d.target, Kw::explicit_) || explicit_is_conditional(s, d.target))) {
            u32 made = 0;
            // (A deleted one is no conversion, and a function that is not a template is chosen
            // before it: "explicit operator Order()" beside "template <class O> explicit
            // operator O() const = delete".)
            const DeclSyntax* template_syntax = syntax_or_null(s, d.target);
            if (template_syntax != nullptr && (template_syntax->extra & kSyntaxDeleted)) {
                if (deleted_template == 0 && deduce_conversion(s, x, env, to, &made, whole) == 1 &&
                    (explicit_too || !never_implicit(s, d.target, made))) {
                    deleted_template = d.target;
                    deleted_template_inst = made;
                }
                continue;
            }
            if (chosen == 0 && deduce_conversion(s, x, env, to, &made, whole) == 1 && (explicit_too || !never_implicit(s, d.target, made))) {
                // (For an rvalue, not "operator T() &" and for an lvalue, not "operator T() &&",
                // as the functions that are not templates are chosen: the instance's own type
                // holds the qualifier.)
                QualType made_type = decl_type(s, d.target, made);
                const Type made_function = made_type != 0 && !is_unresolved(s, made_type) ? canonical_type(s, made_type) : Type{};
                const u32 made_flags = made_function.kind == TypeKind::Function ? object_flags(s, d.target, made_function, whole) : 0;
                if (rvalue && (made_flags & kTypeRefLValue) && (!(made_flags & kTypeConst) || (made_flags & kTypeVolatile))) continue;
                if (lvalue && (made_flags & kTypeRefRValue)) continue;
                if (is_const && made_function.kind == TypeKind::Function && !(made_flags & kTypeConst) && !has_explicit_object_param(p, d.target)) continue;
                // (For an rvalue "operator T() &&" before "operator T() const&", whichever is declared first.)
                if (rvalue && (made_flags & kTypeRefLValue)) {
                    if (for_lvalues == 0) {
                        for_lvalues = d.target;
                        for_lvalues_inst = made;
                    }
                    continue;
                }
                // (Of two, the one that binds the object better: "operator T()" before "operator T() const" for an object that is not const.)
                // (Else the more specialized or the more constrained.)
                if (by_template == 0 || converts_better(made_flags, by_template_flags, is_const, rvalue) ||
                    (!converts_better(by_template_flags, made_flags, is_const, rvalue) &&
                     conversion_template_order(s, x, env, p->decls.data[by_template].parent, env) < 0)) {
                    by_template = d.target;
                    by_template_inst = made;
                    by_template_flags = made_flags;
                }
            }
            continue;
        }
        if (d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) continue;
        const bool skipped = !explicit_too && never_implicit(s, x, env);
        QualType target = conversion_target(s, x, env);
        if (target == 0 || is_unresolved(s, target)) {
            if (skipped) continue;
            return 0;
        }
        Type tc = canonical_type(s, target);
        QualType made = canonical(s, target);
        if (tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef) made = canonical(s, tc.a);
        // (An array or a function referred to is the pointer it becomes, where one is wanted.)
        const Type mc = type_of(s, made);
        if ((mc.kind == TypeKind::Array || mc.kind == TypeKind::Function) && type_of(s, wanted).kind == TypeKind::Pointer) {
            made = canonical(s, type_pointer(s, mc.kind == TypeKind::Array ? mc.a : made));
        }
        if ((made & ~kQualMask) != wanted) continue;
        if (skipped) {
            hides = true;  // (no part of the conversion, but it hides a base's to the same type)
            continue;
        }
        // (Not one whose constraints the class does not satisfy, "explicit operator bool()
        // requires requires { ranges::empty(_Cast()); }" of view_interface.)
        if (constraints_leave_out(s, x, env)) continue;
        // (For an rvalue, of "operator T() const&" and "operator T() &&" the second, and
        // "operator T() &" not at all; for an lvalue, not "operator T() &&".)
        QualType type = decl_type(s, x, env);
        const u32 flags = type != 0 && !is_unresolved(s, type) ? object_flags(s, x, canonical_type(s, type), whole) : 0;
        if (rvalue && (flags & kTypeRefLValue) && (!(flags & kTypeConst) || (flags & kTypeVolatile))) continue;
        if (lvalue && (flags & kTypeRefRValue)) continue;
        // (A deleted one only where nothing else is: with the object's category not given, of
        // "operator T() const&" and "operator T() const&& = delete" the first, which is the one
        // a program that compiles calls.)
        const DeclSyntax* syntax = syntax_or_null(s, x);
        if (syntax != nullptr && (syntax->extra & kSyntaxDeleted)) {
            if (deleted == 0) deleted = x;
            continue;
        }
        // (An explicit one and one that is not, alike in what they bind: both are found and neither is better.)
        const bool x_explicit = explicit_in(s, x, env) != 0;
        if (chosen != 0 && explicit_too && chosen_flags == (flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue)) && chosen_explicit != x_explicit) {
            ambiguous = true;
        }
        // (Declared again, in the class and where it is defined: the latest stands for it. One a const object cannot be converted by
        // hides a base's all the same.)
        const bool fits = !is_const || (flags & kTypeConst);
        const bool chosen_fits = !is_const || (chosen_flags & kTypeConst);
        if (chosen == 0 || (fits && !chosen_fits) || (fits == chosen_fits && converts_better(flags, chosen_flags, is_const, rvalue))) {
            chosen = x;
            chosen_explicit = x_explicit;
            chosen_flags = flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue);
        }
    }
    *inst = env;
    if (ambiguous) {
        *ambiguous_out = true;
        return 0;
    }
    if (chosen == 0 && by_template != 0) {
        *inst = by_template_inst;
        return by_template;
    }
    if (chosen == 0 && for_lvalues != 0) {
        *inst = for_lvalues_inst;
        return for_lvalues;
    }
    if (chosen == 0) chosen = deleted;
    if (chosen != 0) return is_const && chosen != deleted && !(chosen_flags & kTypeConst) ? 0 : chosen;
    if (hides) return 0;
    // (Or a base's: "struct TAuto : TID<T> {}" converts as TID<T> does.)
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return 0;
    ConversionFound visible[kConversionsKept] = {};
    u32 visible_count = 0;
    if (base_count > 1 && all_conversion_functions(s, Entity{fc.a, fc.d}, false, visible, &visible_count) &&
        (rvalue || lvalue || !any_ref_qualified(visible, visible_count))) {
        // (Of several bases': the one that takes the object best.)
        const u32 quals = qt_quals(canonical(s, from));
        const ConversionFound* best = nullptr;
        bool tied = false;
        for (u32 i = 0; i < visible_count; ++i) {
            const ConversionFound& one = visible[i];
            const Type tc = canonical_type(s, one.target);
            const QualType made = tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef ? canonical(s, tc.a) : one.target;
            if ((made & ~kQualMask) != wanted || (one.is_explicit && !explicit_too) || !takes_object(one, quals, rvalue ? kXvalue : kLvalue)) continue;
            const int order = best != nullptr ? compare_object(one.quals, best->quals) : -1;
            if (order < 0) best = &one;
            tied = order == 0 || (tied && order > 0);
        }
        if (best != nullptr && !tied) {
            *inst = best->inst;
            return best->decl;
        }
    }
    for (u32 i = 0; i < base_count; ++i) {
        if (bases[i].decl == def || bases[i].decl == 0) continue;  // (a lambda's closure: to a pointer to a function only)
        u32 base_inst = 0;
        QualType base = type_record(s, tag_key(s, bases[i].decl), bases[i].inst) | (is_const ? kQualConst : 0u);
        u32 found_in_base =
            conversion_search(s, rvalue || lvalue ? type_reference(s, base, rvalue) : base, to, &base_inst, explicit_too, ambiguous_out, whole);
        if (found_in_base != 0) {
            *inst = base_inst;
            return found_in_base;
        }
    }
    if (deleted_template != 0) *inst = deleted_template_inst;
    return deleted_template;
}

const u8 kGivesLRef = 1;
const u8 kGivesRRef = 2;
const u8 kGivesValue = 4;

// A conversion function of class `from` that gives a reference to an object of a class derived
// from `to` (Eigen's sparse evaluator, "operator const Derived&() const", bound to a
// "const SparseCompressedBase<Derived>&"): one const-qualified for a const object, else the
// one that is not, if the class has it. 0 if there is none.
// `gives`: which of them by what they return, kGives... of one or more.
static u32 conversion_to_base(Sema* s, QualType from, QualType to, bool from_const, bool rvalue, u8 gives, u32* inst) {
    const Parser* p = s->p;
    const Type fc = canonical_type(s, from);
    const Type tc = canonical_type(s, to);
    if (fc.kind != TypeKind::Record || tc.kind != TypeKind::Record) return 0;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, fc.a, fc.d, &def, &env, &why)) return 0;
    u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
    u32 chosen = 0;
    u32 chosen_flags = 0;
    Entity chosen_gives = {};
    for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 128; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function || (d.flags & kDeclTemplated) || never_implicit(s, x, env)) continue;
        QualType type = decl_type(s, x, env);
        QualType target = conversion_target(s, x, env);
        if (type == 0 || target == 0 || is_unresolved(s, type) || is_unresolved(s, target)) continue;
        const Type ft = canonical_type(s, type);
        const Type rt = canonical_type(s, target);
        // (A reference to a class derived from `to`, or the class itself returned.)
        const u8 given = rt.kind == TypeKind::LValueRef ? kGivesLRef : rt.kind == TypeKind::RValueRef ? kGivesRRef : rt.kind == TypeKind::Record ? kGivesValue : u8{0};
        if (ft.kind != TypeKind::Function || !(gives & given)) continue;
        const bool by_value = given == kGivesValue;
        // ("operator D() const &" for an lvalue, "operator D() &&" for an rvalue, which a "const &" one takes too.)
        const u32 flags = object_flags(s, x, ft);
        if (from_const && !(flags & kTypeConst)) continue;
        if (rvalue ? (flags & kTypeRefLValue) != 0 && !(flags & kTypeConst) : (flags & kTypeRefRValue) != 0) continue;
        const Type held = by_value ? rt : canonical_type(s, rt.a);
        bool derived = false;
        // (Not one that returns a `to` itself: class_conversion_to and class_converter judge those.)
        if (by_value && held.kind == TypeKind::Record && tag_key(s, held.a) == tag_key(s, tc.a) && held.d == tc.d) continue;
        if (held.kind != TypeKind::Record || !is_base_of(s, Entity{tc.a, tc.d}, Entity{held.a, held.d}, &derived, &why, 0) || !derived) continue;
        // (Declared again where it is defined: the latest stands for it.)
        // (Of two that take the object alike, the one that gives the nearer class: its base, where the other's is derived from that.)
        const int order = chosen != 0 ? compare_object(flags, chosen_flags) : -1;
        const bool nearer = order == 0 && base_distance(s, chosen_gives, Entity{held.a, held.d}, 0) > 0;
        if (order > 0 || (order == 0 && !nearer)) continue;
        chosen = x;
        chosen_flags = flags;
        chosen_gives = Entity{held.a, held.d};
    }
    *inst = env;
    if (chosen != 0) return chosen;
    // (Or a base's: evaluator<SparseMatrix> converts as evaluator<SparseCompressedBase<...>>.)
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return 0;
    for (u32 i = 0; i < base_count; ++i) {
        if (bases[i].decl == def) continue;
        u32 base_inst = 0;
        u32 in_base = conversion_to_base(s, type_record(s, tag_key(s, bases[i].decl), bases[i].inst), to, from_const, rvalue, gives, &base_inst);
        if (in_base != 0) {
            *inst = base_inst;
            return in_base;
        }
    }
    return 0;
}

// What conversion_search found depth first in a virtual base, where a class on another path hides it: that class's.
static u32 unhidden_conversion(Sema* s, QualType from, u32 found, QualType to, u32* inst, bool explicit_too) {
    const Parser* p = s->p;
    const Type outer = canonical_type(s, from);
    const bool reference = outer.kind == TypeKind::LValueRef || outer.kind == TypeKind::RValueRef;
    const QualType object = reference ? outer.a : canonical(s, from);
    const Type c = canonical_type(s, object);
    if (c.kind != TypeKind::Record) return found;
    Entity classes[32] = {};
    u32 count = 0;
    u32 at = 32;  // the class that declares `found`
    bool virtual_seen = false;
    classes[count++] = Entity{c.a, c.d};
    for (u32 next = 0; next < count; ++next) {
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        if (!class_pattern(s, classes[next].decl, classes[next].inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return found;
        if (p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Class && p->decls.data[found].scope == p->decls.data[def].own_scope && env == *inst) at = next;
        for (u32 i = 0; i < base_count; ++i) {
            if (bases[i].decl == 0) continue;
            if (count == 32) return found;
            virtual_seen |= bases[i].is_virtual != 0;
            classes[count++] = Entity{bases[i].decl, bases[i].inst};
        }
    }
    if (!virtual_seen || at == 32) return found;
    const QualType target = conversion_target(s, found, *inst);
    if (target == 0 || is_unresolved(s, target)) return found;
    const int hider = conversion_hider(s, classes, count, at, target);
    if (hider < 0) return found;
    QualType record = type_record(s, tag_key(s, classes[hider].decl), classes[hider].inst) | (qt_quals(canonical(s, object)) & kQualConst);
    bool ambiguous = false;
    u32 other_inst = 0;
    const u32 other = conversion_search(s, reference ? type_reference(s, record, outer.kind == TypeKind::RValueRef) : record, to, &other_inst,
                                        explicit_too, &ambiguous, from);
    if (other == 0) return found;
    *inst = other_inst;
    // (That one may be hidden in turn, but not by one the search of its class passed over.)
    return other;
}

bool class_inherits_constructors(Sema* s, u32 def) { return inherits_constructors(s, def); }

u32 class_conversion_to(Sema* s, QualType from, QualType to, u32* inst, bool explicit_too) {
    bool ambiguous = false;
    const u32 found = conversion_search(s, from, to, inst, explicit_too, &ambiguous, 0);
    return found != 0 ? unhidden_conversion(s, from, found, to, inst, explicit_too) : 0;
}

// Whether "static_cast<T&>(value)", or one to "const T&" or "T&&", finds several conversion functions, explicit ones too, none the best.
bool cast_to_reference_tied(Sema* s, const Expr& value, QualType to) {
    ConversionFound chosen = {};
    Conv after = {};
    return class_giver(s, value, to, true, true, 0, &chosen, &after, true) == Giver::Several;
}

// The conversion function of `value`'s class, or the instance of a template of one, whose lvalue a "T&" for `to`, not const, is bound to
// ([dcl.init.ref]/5.1.2): those that give a "T&" or a "D&" with D derived from T, and no others. Untold where none is certainly the best.
static Giver giver_of_mutable(Sema* s, const Expr& value, QualType to, bool explicit_too, ConversionFound* chosen, bool* derived) {
    if (value.category == kCategoryUntold) return Giver::Untold;
    const Type wanted = canonical_type(s, to);
    const Type from = canonical_type(s, value.type);
    if (base_distance(s, Entity{from.a, from.d}, Entity{wanted.a, wanted.d}, 0) != -1) return Giver::Untold;
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    ConversionChoice* fit = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    int* ups = push_array<int>(&s->scratch, kMostConversions);
    u32 count = 0;
    u32 fits = 0;
    bool known = gather_conversions(s, from, canonical(s, to) & ~kQualMask, explicit_too, list, &count, nullptr,
                                    type_reference(s, value.type, value.category != kLvalue));
    for (u32 i = 0; i < count && known; ++i) {
        const ConversionChoice& f = list[i];
        ConversionFound one = {};
        one.quals = f.flags;
        const Type gives = canonical_type(s, f.gives);
        if (gives.kind != TypeKind::LValueRef || !takes_object(one, qt_quals(canonical(s, value.type)), value.category)) continue;
        const QualType given = canonical(s, gives.a);
        const Type gc = type_of(s, given);
        if (gc.kind != TypeKind::Record || (qt_quals(given) & ~qt_quals(canonical(s, to))) != 0) continue;
        const int up = gc.a == wanted.a && gc.d == wanted.d ? 0 : base_distance(s, Entity{gc.a, gc.d}, Entity{wanted.a, wanted.d}, 0);
        if (up == -1 || (up != 0 && f.is_explicit)) continue;
        // (One of a base may be hidden by one to the same type.)
        for (u32 k = 0; k < i && !f.is_template; ++k) known = known && (list[k].is_template || canonical(s, list[k].gives) != canonical(s, f.gives) || (list[k].cls.decl == f.cls.decl && list[k].cls.inst == f.cls.inst));
        known = known && up >= 0 && !f.deleted;
        ups[fits] = up;
        fit[fits++] = f;
    }
    u32 best = kMostConversions;
    for (u32 i = 0; i < fits && known && best == kMostConversions; ++i) {
        bool wins = true;
        for (u32 k = 0; k < fits && wins; ++k) {
            if (k == i) continue;
            int order = compare_object(fit[i].flags, fit[k].flags);
            if (order == 0) order = ups[i] - ups[k];
            if (order == 0 && fit[i].is_template != fit[k].is_template) order = fit[i].is_template ? 1 : -1;
            wins = order < 0;
        }
        if (wins) best = i;
    }
    if (best != kMostConversions) {
        chosen->cls = fit[best].cls;
        chosen->decl = fit[best].fn;
        chosen->inst = conversion_for_object(s, fit[best].fn, fit[best].inst, type_reference(s, value.type, value.category != kLvalue));
        chosen->target = canonical(s, fit[best].gives);
        *derived = ups[best] != 0;
    }
    temp_end(temp);
    return best != kMostConversions ? Giver::One : Giver::Untold;
}

// What class_giver chooses for `value` where `to`, a class, is made or bound to as `bound` says.
static Giver giver_for(Sema* s, const Expr& value, QualType to, bool explicit_too, Bound bound, ConversionFound* chosen, bool* derived) {
    if (canonical_type(s, value.type).kind != TypeKind::Record || canonical_type(s, to).kind != TypeKind::Record) return Giver::Untold;
    const QualType wanted = canonical(s, to);
    Conv after = {};
    const QualType as = bound == Bound::Value ? wanted & ~kQualMask : type_reference(s, wanted, bound == Bound::RRef);
    const Giver one = class_giver(s, value, as, true, explicit_too, 0, chosen, &after);
    *derived = after.depth != 0;
    if (one == Giver::Untold && bound == Bound::LRefToMutable) return giver_of_mutable(s, value, wanted, explicit_too, chosen, derived);
    // (The qualifiers may not have been known: "T&" may be for a "const T&", which more is bound to.)
    if (one != Giver::One && bound == Bound::LRef && !(qt_quals(wanted) & kQualConst)) return Giver::Untold;
    return one;
}

// (*derived: it gives an object of a class derived from `to`. *constructed: 0, because a constructor of `to` is the better.)
static u32 converter_for(Sema* s, QualType from, QualType to, u32* inst, bool explicit_too, Bound bound, bool* derived, bool* constructed) {
    *constructed = false;
    const Type ft = canonical_type(s, from);
    Expr value = {};
    value.type = ft.kind == TypeKind::LValueRef || ft.kind == TypeKind::RValueRef ? canonical(s, ft.a) : canonical(s, from);
    value.category = ft.kind == TypeKind::RValueRef ? u8{kXvalue} : ft.kind == TypeKind::LValueRef ? u8{kLvalue} : kCategoryUntold;
    ConversionFound chosen = {};
    *derived = false;
    const Giver one = giver_for(s, value, to, explicit_too, bound, &chosen, derived);
    if (one != Giver::Untold) {
        *inst = chosen.inst;
        return chosen.decl;
    }
    if (bound == Bound::LRefToMutable) bound = Bound::LRef;
    *derived = false;
    if (value.category == kCategoryUntold) value.category = kLvalue;
    if (const TypeKind kind = canonical_type(s, to).kind; bound != Bound::Value && (kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer || kind == TypeKind::MemberPointer)) {
        // (A reference to a number or a pointer: [dcl.init.ref]/5.)
        u32 fn = 0;
        QualType holder = 0;
        if (value_conversion(s, type_reference(s, value.type, value.category != kLvalue), type_reference(s, canonical(s, to), bound == Bound::RRef), explicit_too, &fn, inst, &holder) == 1) return fn;
    }
    const Weighed as_rvalue = weighed_for_rvalue(canonical(s, to), explicit_too);
    to = canonical(s, to) & ~kQualMask;
    if (canonical_type(s, value.type).kind == TypeKind::Record && canonical_type(s, to).kind == TypeKind::Record) {
        OverloadResult r = {};
        if (bound == Bound::Value) {
            r = constructors_for(s, to, &value, 1, !explicit_too, false, false);
        } else if (bound == Bound::RRef) {
            r = constructors_in(s, to, &value, 1, true, false, false, true, as_rvalue);
            // (None: an object made as "T t = x;" makes it, by a function that returns a "T&" too.)
            if (!r.weighed) r = constructors_for(s, to, &value, 1, true, false, false);
        } else {
            r = constructors_in(s, to, &value, 1, true, false, false, true, explicit_too ? Weighed::LRefOnlyExplicit : Weighed::LRefOnly);
            if (!r.weighed || r.converter == 0) {
                // (A reference to a derived class is bound directly, before any temporary.)
                const u32 direct = conversion_to_base(s, value.type, to, (qt_quals(canonical(s, value.type)) & kQualConst) != 0, value.category != kLvalue, kGivesLRef, inst);
                *derived = direct != 0;
                if (direct != 0) return direct;
            }
            if (!r.weighed || r.converter == 0) r = constructors_in(s, to, &value, 1, true, false, false, true, explicit_too ? Weighed::LRefExplicit : Weighed::LRef);
        }
        if (r.weighed && (r.converter != 0 || r.kind == Overload::Chosen)) {
            const QualType target = r.converter != 0 ? conversion_target(s, r.converter, r.converter_inst) : 0;
            const Type gives = target != 0 ? canonical_type(s, target) : Type{};
            const bool refers = gives.kind == TypeKind::LValueRef || gives.kind == TypeKind::RValueRef;
            *inst = r.converter_inst;
            *derived = target != 0 && (canonical(s, refers ? gives.a : target) & ~kQualMask) != to;
            *constructed = r.converter == 0;
            return r.converter;
        }
    }
    return class_conversion_to(s, from, to, inst, explicit_too);
}

u32 class_converter(Sema* s, QualType from, QualType to, u32* inst, bool explicit_too, Bound bound) {
    bool derived = false;
    bool constructed = false;
    const u32 fn = converter_for(s, from, to, inst, explicit_too, bound, &derived, &constructed);
    if (derived) return 0;
    if (fn != 0 && bound != Bound::Value) *inst = deduced_for_reference(s, fn, *inst, type_reference(s, canonical(s, to), bound == Bound::RRef));
    return fn;
}

// Whether the one thing a class converts to without being asked is "bool", which "++" no longer takes: "b++" of it has nothing.
bool class_gives_only_bool(Sema* s, QualType type) {
    const Type c = canonical_type(s, type);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (c.kind != TypeKind::Record || may_convert_by_template(s, type, true) || !all_conversion_functions(s, Entity{c.a, c.d}, false, found, &count)) return false;
    u32 bools = 0;
    for (u32 i = 0; i < count; ++i) {
        if (found[i].is_explicit) continue;
        Type target = canonical_type(s, found[i].target);
        if (target.kind == TypeKind::LValueRef || target.kind == TypeKind::RValueRef) target = canonical_type(s, target.a);
        if (target.kind != TypeKind::Builtin || target.builtin != Builtin::Bool) return false;
        ++bools;
    }
    return bools != 0;
}

int class_gives_scalars(Sema* s, QualType type, TypeKind only) {
    const Type c = canonical_type(s, type);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (c.kind != TypeKind::Record || may_convert_by_template(s, type, true) || !all_conversion_functions(s, Entity{c.a, c.d}, false, found, &count))
        return -1;
    int scalars = 0;
    for (u32 i = 0; i < count; ++i) {
        if (found[i].is_explicit) continue;
        Type target = canonical_type(s, found[i].target);
        if (target.kind == TypeKind::LValueRef || target.kind == TypeKind::RValueRef) target = canonical_type(s, target.a);
        if (target.kind == TypeKind::Closure) return -1;
        scalars += target.kind != TypeKind::Record && (only == TypeKind::None || target.kind == only) ? 1 : 0;
    }
    return scalars;
}

// Whether `reference`, to a class or to anything else, is bound to `value` itself or to what a conversion function returns a reference
// to, no temporary made, as clang-cl has it: a "const T&" to an xvalue too, which it then still is (*xvalue), but not the part of one.
static Unified binds_directly(Sema* s, const Expr& value, QualType reference, bool* xvalue) {
    const Type rc = canonical_type(s, reference);
    const bool rvalue = rc.kind == TypeKind::RValueRef;
    const QualType wanted = canonical(s, rc.a);
    const Type from = canonical_type(s, value.type);
    const Type to = type_of(s, wanted);
    if (from.kind != TypeKind::Record) return Unified::No;  // (a class is only made from it)
    if (to.kind == TypeKind::Record) {
        const int up = from.a == to.a && from.d == to.d ? 0 : base_distance(s, Entity{from.a, from.d}, Entity{to.a, to.d}, 0);
        if (up == -2) return Unified::Untold;
        if (up >= 0) {
            *xvalue = rvalue || (value.category == kXvalue && up == 0);
            const bool takes = rvalue ? value.category == kXvalue : value.category == kLvalue || (value.category == kXvalue && qt_quals(wanted) == kQualConst);
            return takes && (qt_quals(canonical(s, value.type)) & ~qt_quals(wanted)) == 0 ? Unified::Yes : Unified::No;
        }
    } else if (to.kind == TypeKind::Array || to.kind == TypeKind::Function) {
        return class_gives_scalars(s, value.type, to.kind) != 0 ? Unified::Untold : Unified::No;
    }
    *xvalue = rvalue;
    const Conv bound = convert_argument(s, value, reference);
    if (bound.rank == Rank::Unknown) return Unified::Untold;
    if (bound.user_several) return Unified::Several;
    if (bound.rank == Rank::None) return Unified::No;  // (by an explicit function alone, "explicit operator T&()")
    if (to.kind != TypeKind::Record) return class_refers_to(s, value, wanted, !rvalue) ? Unified::Yes : Unified::No;
    u32 inst = 0;
    const u32 fn = class_or_derived_converter(s, type_reference(s, value.type, value.category != kLvalue), wanted, &inst, false, bound_to(s, wanted, rvalue));
    if (fn == 0) return Unified::No;
    const QualType target = conversion_target(s, fn, inst);
    if (target == 0 || is_unresolved(s, target)) return Unified::Untold;
    const Type given = canonical_type(s, target);
    // (The part of what is given for a "const T&" is an lvalue, as the part of any xvalue is.)
    *xvalue = given.kind == TypeKind::RValueRef && (rvalue || (canonical(s, given.a) & ~kQualMask) == (wanted & ~kQualMask));
    const bool direct = given.kind == TypeKind::LValueRef ? !rvalue : given.kind == TypeKind::RValueRef && (rvalue || qt_quals(wanted) == kQualConst);
    return direct && (qt_quals(canonical(s, given.a)) & ~qt_quals(wanted)) == 0 ? Unified::Yes : Unified::No;
}

Unified operand_unified(Sema* s, const Expr& from, const Expr& to, Expr* made) {
    const QualType own = canonical(s, to.type);
    const Type fc = canonical_type(s, from.type);
    const Type tc = type_of(s, own);
    if (to.category != kPrvalue) {
        bool xvalue = false;
        const Unified bound = binds_directly(s, from, type_reference(s, own, to.category == kXvalue), &xvalue);
        if (bound == Unified::Yes) {
            *made = Expr{};
            made->type = own;
            made->category = xvalue ? kXvalue : kLvalue;
        }
        if (bound != Unified::No) return bound;
    }
    QualType value = tc.kind == TypeKind::Record ? own : own & ~kQualMask;
    if (fc.kind == TypeKind::Record && tc.kind == TypeKind::Record) {
        const bool same = fc.a == tc.a && fc.d == tc.d;
        const int up = same ? 0 : base_distance(s, Entity{fc.a, fc.d}, Entity{tc.a, tc.d}, 0);
        const int down = same ? 0 : base_distance(s, Entity{tc.a, tc.d}, Entity{fc.a, fc.d}, 0);
        if (up == -2 || down == -2) return Unified::Untold;
        if (up >= 0 ? (qt_quals(canonical(s, from.type)) & ~qt_quals(own)) != 0 : down >= 0) return Unified::No;
        // (A value of its own class is there already.)
        if (same && from.category == kPrvalue) {
            *made = Expr{};
            made->type = value;
            made->category = kPrvalue;
            return Unified::Yes;
        }
    } else if (tc.kind == TypeKind::Array || tc.kind == TypeKind::Function) {
        return Unified::No;
    }
    const Conv c = convert_argument(s, from, value);
    if (c.rank == Rank::Unknown) return Unified::Untold;
    if (c.rank == Rank::None || c.deleted_copy) return Unified::No;
    if (c.user_several) return Unified::Several;
    // (By a function that is deleted: not converted.)
    Expr given = {};
    if (fc.kind == TypeKind::Record && tc.kind != TypeKind::Record && class_makes_value(s, from, value, false, &given) == 0) return Unified::No;
    *made = Expr{};
    made->type = value;
    made->category = kPrvalue;
    return Unified::Yes;
}

u32 class_or_derived_converter(Sema* s, QualType from, QualType to, u32* inst, bool explicit_too, Bound bound) {
    bool derived = false;
    bool constructed = false;
    const u32 fn = converter_for(s, from, to, inst, explicit_too, bound, &derived, &constructed);
    return derived ? fn : class_converter(s, from, to, inst, explicit_too, bound);
}

// ---- an object of a class converted to a number, an enumeration or a pointer: certainly ambiguous ----

bool block_directives_open(Sema* s, u32 from, u32 before) {
    u32 one = 0;
    return block_directives(s, from, before, &one, 1) != 0;
}

// Whether those of `list` are all templates of which none is better than another: each gives its own parameter, "operator T()", bound to the
// object alike, and none has constraints.
static bool templates_alike(Sema* s, const ConversionChoice* list, u32 count) {
    if (count < 2) return false;
    for (u32 i = 0; i < count; ++i) {
        const ConversionChoice& one = list[i];
        const QualType written = one.is_template ? conversion_target(s, one.fn, 0) : 0;
        if (written == 0 || type_of(s, canonical(s, written)).kind != TypeKind::Param || (qt_quals(canonical(s, written)) & kQualMask) != 0) return false;
        if (one.flags != list[0].flags || one.cls.decl != list[0].cls.decl || one.cls.inst != list[0].cls.inst) return false;
        if (function_template_constrained(s, s->p->decls.data[one.fn].parent)) return false;
    }
    return true;
}

// The same for a value of a class: where two such templates make it, no constructor that takes one is told which is meant.
bool conversion_templates_tied(Sema* s, const Expr& object, QualType to) {
    if (object.type == 0 || is_unresolved(s, object.type) || canonical_type(s, object.type).kind != TypeKind::Record) return false;
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 count = 0;
    const bool tied = gather_conversions(s, canonical_type(s, object.type), canonical(s, to) & ~kQualMask, true, list, &count, nullptr,
                                         type_reference(s, object.type, object.category != kLvalue)) &&
                      templates_alike(s, list, count);
    temp_end(temp);
    return tied;
}

// Whether the conversion functions of `object`'s class, at least one of them a template, certainly have no best one for a value of type `to`.
static bool conversions_with_template_tied(Sema* s, const Expr& object, QualType to, bool direct) {
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 count = 0;
    bool known = gather_conversions(s, canonical_type(s, object.type), canonical(s, to) & ~kQualMask, direct, list, &count, nullptr,
                                    type_reference(s, object.type, object.category != kLvalue));
    u32 templates = 0;
    bool constrained = false;  // (which the more constrained is, is not looked at)
    for (u32 i = 0; i < count && known; ++i) {
        templates += list[i].is_template;
        constrained = constrained || (list[i].is_template && function_template_constrained(s, s->p->decls.data[list[i].fn].parent));
    }
    Conv after = {};
    const bool lvalue = object.category == kLvalue;
    const bool tied =
        known && (templates <= 1 || !constrained)
            ? pick_conversion(s, list, count, object.type, !lvalue, lvalue, canonical(s, to) & ~kQualMask, direct, &known, &after) == ~0u && known
            : known && templates_alike(s, list, count);
    temp_end(temp);
    return tied;
}

bool closure_is_no_base(Sema* s, const Type& cls, QualType closure) { return base_distance(s, Entity{cls.a, cls.d}, Entity{0, canonical(s, closure) & ~kQualMask}, 0) == -1; }

int closure_is_base(Sema* s, const Type& cls, QualType closure) {
    const int d = base_distance(s, Entity{cls.a, cls.d}, Entity{0, canonical(s, closure) & ~kQualMask}, 0);
    return d > 0 ? 1 : d == -1 ? 0 : -1;
}

// class_conversion_tied, and *chosen the one that is best, where none is tied with it (its `decl` 0 where that is not told).
static bool conversion_tied(Sema* s, const Expr& object, QualType to, bool direct, ConversionFound* chosen) {
    const Type c = canonical_type(s, object.type);
    const u32 quals = qt_quals(canonical(s, object.type));
    if (c.kind != TypeKind::Record) return false;
    const Type wanted = canonical_type(s, to);
    const bool refers = wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef;
    const Type value = refers ? canonical_type(s, wanted.a) : wanted;
    if (value.kind != TypeKind::Builtin && value.kind != TypeKind::Enum && value.kind != TypeKind::Pointer) return false;
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (!all_conversion_functions(s, Entity{c.a, c.d}, false, found, &count)) {
        // (One that is deleted is chosen among the others all the same.)
        count = 0;
        if (!all_conversion_functions(s, Entity{c.a, c.d}, false, found, &count, true))
            return !refers && conversions_with_template_tied(s, object, to, direct);
    }
    // (A reference that none gives an object of its type for is bound to a value made of it, "const long long& r = a;".)
    bool binds = false;
    if (refers) {
        const QualType held = canonical(s, wanted.a);
        for (u32 i = 0; i < count; ++i) {
            if ((found[i].is_explicit && !direct) || !takes_object(found[i], quals, object.category)) continue;
            const Expr given = expr_of_declared(s, found[i].target, false);
            if (given.type == 0) return false;
            binds = binds || ((canonical(s, given.type) ^ held) & ~kQualMask) == 0;
        }
        if (!binds && wanted.kind == TypeKind::LValueRef && (qt_quals(held) & (kQualConst | kQualVolatile)) != kQualConst) return false;
        if (!binds) to = held & ~kQualMask;
    }
    Conv after[kConversionsKept] = {};
    u32 kept = 0;
    u32 lvalues = 0;  // of those a reference is bound by
    for (u32 i = 0; i < count; ++i) {
        const ConversionFound one = found[i];
        if (!takes_object(one, quals, object.category)) continue;
        Expr given = expr_of_declared(s, one.target, false);
        if (given.type == 0) return false;
        const Type gt = canonical_type(s, given.type);
        if (gt.kind == TypeKind::Record) continue;
        // (A nullptr_t it makes is no bool.)
        if (gt.kind == TypeKind::Builtin && gt.builtin == Builtin::NullPtr && value.kind == TypeKind::Builtin && value.builtin == Builtin::Bool) continue;
        // (Only what an explicit one converts to itself, for direct-initialization, [over.match.conv]/1.)
        if (one.is_explicit && !(direct && (canonical(s, given.type) & ~kQualMask) == (canonical(s, to) & ~kQualMask))) continue;
        Conv conv = {};
        if (binds) {
            // (A reference: told where each that could be meant gives an lvalue of its type, or each an rvalue of it.)
            conv = convert_value(s, given, canonical(s, wanted.a) & ~kQualMask, false, false, 1);
            if (conv.rank == Rank::None) continue;
            const Type reference = canonical_type(s, one.target);
            const bool refers_too = reference.kind == TypeKind::LValueRef || reference.kind == TypeKind::RValueRef;
            const QualType gives = canonical(s, refers_too ? reference.a : one.target);
            const QualType held = canonical(s, wanted.a);
            if (((gives ^ held) & ~kQualMask) != 0) continue;  // (not what it is bound to where another gives that)
            if (refers_too && (qt_quals(gives) & ~qt_quals(held)) != 0) return false;
            lvalues += reference.kind == TypeKind::LValueRef;
            if (lvalues != (wanted.kind == TypeKind::LValueRef && reference.kind == TypeKind::LValueRef ? kept + 1 : 0)) return false;
        } else {
            conv = convert_value(s, given, to, false, direct, 1);
        }
        if (conv.rank == Rank::Unknown) return false;
        if (conv.rank == Rank::None) continue;
        found[kept] = one;
        after[kept] = conv;
        ++kept;
    }
    if (kept == 0) return false;
    // (A temporary for a reference: as value_conversion_after chooses, from those that return an lvalue first for a "const T&", and from the
    // others for a "T&&".)
    u32 first = 0;
    for (u32 i = 0; i < kept && refers && !binds; ++i) {
        if ((type_of(s, found[i].target).kind == TypeKind::LValueRef) != (wanted.kind == TypeKind::LValueRef)) continue;
        found[first] = found[i];
        after[first++] = after[i];
    }
    if (first != 0) kept = first;
    // The best: no worse in what it binds the object to, and better in that or in the conversion after it.
    for (u32 i = 0; i < kept; ++i) {
        bool best = true;
        for (u32 j = 0; j < kept && best; ++j) {
            if (i == j) continue;
            int order = compare_object(found[i].quals, found[j].quals);
            if (order == 0) order = compare_conv(after[i], after[j]);
            if (order == 0 && after[i].to_void && after[j].to_void) order = nearer_to_void(s, found[i].target, found[j].target);
            best = order < 0;
        }
        if (best) {
            *chosen = found[i];
            return found[i].repeated;
        }
    }
    return true;
}

bool class_conversion_tied(Sema* s, const Expr& object, QualType to, bool direct) {
    ConversionFound chosen = {};
    return conversion_tied(s, object, to, direct, &chosen);
}

u32 explicit_reference_conversions(Sema* s, const Expr& object, QualType to) {
    const Type c = canonical_type(s, object.type);
    const Type wanted = canonical_type(s, to);
    if (c.kind != TypeKind::Record || (wanted.kind != TypeKind::LValueRef && wanted.kind != TypeKind::RValueRef)) return 0;
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    const QualType held = canonical(s, wanted.a);
    u32 fits = 0;
    if (!all_conversion_functions(s, Entity{c.a, c.d}, false, found, &count)) {
        // (Templates among them: as they are where the class itself is wanted.)
        count = 0;
        if (canonical_type(s, held).kind != TypeKind::Record) return 0;
        Temp temp = temp_begin(&s->scratch);
        ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
        u32 all = 0;
        if (gather_conversions(s, c, held & ~kQualMask, true, list, &all, nullptr, type_reference(s, object.type, object.category != kLvalue)) &&
            all <= kConversionsKept) {
            for (u32 i = 0; i < all; ++i) {
                if (list[i].is_template) continue;
                found[count].target = canonical(s, list[i].gives);
                found[count].quals = list[i].flags;
                found[count++].is_explicit = list[i].is_explicit;
            }
        }
        temp_end(temp);
    }
    for (u32 i = 0; i < count; ++i) {
        const Type given = canonical_type(s, found[i].target);
        if (given.kind != TypeKind::LValueRef && given.kind != TypeKind::RValueRef) continue;
        // (A reference to const binds what a "T&&" gives too.)
        const bool binds = given.kind == wanted.kind || (given.kind == TypeKind::RValueRef && (qt_quals(held) & (kQualConst | kQualVolatile)) == kQualConst);
        if (!found[i].is_explicit || !binds || !takes_object(found[i], qt_quals(canonical(s, object.type)), object.category)) continue;
        const QualType referred = canonical(s, given.a);
        if (((referred ^ held) & ~kQualMask) == 0 && (qt_quals(referred) & ~qt_quals(held)) == 0) ++fits;
    }
    return fits;
}

// "__declspec(property(get=f, put=g)) int x;": a field that is none, whose uses are calls.
bool field_is_property(Sema* s, u32 decl) {
    const DeclSyntax* x = syntax_or_null(s, decl);
    for (u32 t = x != nullptr ? x->spec_first : 0; x != nullptr && t + 2 < x->decl_end; ++t) {
        if (kw_at(s, t) == Kw::declspec && tok_at(s, t + 2).kind == Tok::Identifier && str_eq(ident_text(s, tok_at(s, t + 2).ident), str_lit("property"))) return true;
    }
    return false;
}

bool class_gives_no(Sema* s, const Expr& object, QualType to) {
    const Type c = canonical_type(s, object.type);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (c.kind != TypeKind::Record || !all_conversion_functions(s, Entity{c.a, c.d}, false, found, &count)) return false;
    for (u32 i = 0; i < count; ++i) {
        const Expr given = expr_of_declared(s, found[i].target, false);
        if (given.type == 0 || ((canonical(s, given.type) ^ canonical(s, to)) & ~kQualMask) == 0) return false;
    }
    return true;
}

bool class_shares_no_type(Sema* s, const Expr& object, const Type& other) {
    const Type c = canonical_type(s, object.type);
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (c.kind != TypeKind::Record || !all_conversion_functions(s, Entity{c.a, c.d}, false, found, &count)) return false;
    const auto scoped = [&](const Type& t) { return t.kind == TypeKind::Enum && expr_is_scoped_enum(s, t); };
    const auto null = [](const Type& t) { return t.kind == TypeKind::Builtin && t.builtin == Builtin::NullPtr; };
    const auto numeric = [&](const Type& t) { return (t.kind == TypeKind::Builtin && !null(t)) || (t.kind == TypeKind::Enum && !scoped(t)); };
    for (u32 i = 0; i < count; ++i) {
        if (found[i].is_explicit || !takes_object(found[i], qt_quals(canonical(s, object.type)), object.category)) continue;
        const QualType target = expr_of_declared(s, found[i].target, false).type;
        if (is_unresolved(s, target)) return false;
        const Type given = canonical_type(s, target);
        if (given.kind == TypeKind::Record) continue;
        if (scoped(given) && !scoped(other)) continue;
        if ((given.kind == TypeKind::MemberPointer && other.kind == TypeKind::Pointer) ||
            (given.kind == TypeKind::Pointer && other.kind == TypeKind::MemberPointer))
            continue;
        if (scoped(other) ? scoped(given) && given.a == other.a && given.d == other.d : numeric(given) == numeric(other)) return false;
    }
    return true;
}

// The conversion of an operand to a parameter of a built-in operator, for built_in_choice.
struct BuiltInConv {
    bool viable;
    bool by_function;  // of a class, by its conversion function `function`; ~0: by several that are equally good
    u32 function;
    Conv conv;         // for an operand of a class, what follows the function
};
UC_ASSERT_PLAIN_DATA(BuiltInConv);

const u32 kBuiltInNumbers = 9;
const u32 kBuiltInTypes = 32;    // the types an operand may be taken as: the promoted numbers, then the pointers and enumerations there are
const u32 kBuiltInPlaces = 8;    // the types of what an operator changes
const u32 kBuiltInChoices = 256;

// The types the built-in operators are candidates with, for one expression ([over.built]).
struct BuiltInTypes {
    QualType types[kBuiltInTypes];
    u8 of[kBuiltInTypes];  // bit i: operand i is of the type or converts to it
    u32 count;
    QualType places[kBuiltInPlaces];
    u32 place_count;
};
UC_ASSERT_PLAIN_DATA(BuiltInTypes);

// (False where there are more than fit.)
static bool built_in_type(QualType* list, u32* count, u32 most, QualType type) {
    type &= ~kQualMask;
    for (u32 i = 0; i < *count; ++i) {
        if (list[i] == type) return true;
    }
    if (*count == most) return false;
    list[(*count)++] = type;
    return true;
}

// How `operand`, whose class has the `count` conversion functions `found`, is made a value of type `to` (`place`: the object of that type
// that an operator changes). False where that is not certain.
static bool built_in_conversion(Sema* s, const Expr& operand, const ConversionFound* found, u32 count, QualType to, bool place, BuiltInConv* out) {
    *out = {};
    const QualType own = canonical(s, operand.type);
    if (type_of(s, own).kind != TypeKind::Record) {
        if (place) {
            out->viable = operand.category == kLvalue && own == to;
            return true;
        }
        // (An array as the pointer to its first element: a string is none to what is not const here.)
        const Type c = type_of(s, own);
        Expr value = operand;
        if (c.kind == TypeKind::Array) {
            value = {};
            value.type = type_pointer(s, canonical(s, c.a) | (own & kQualMask));
        }
        out->conv = convert_value(s, value, to, false, false, 1);
        out->viable = out->conv.rank != Rank::None;
        return out->conv.rank != Rank::Unknown;
    }
    u32 best_quals = 0;
    out->by_function = true;
    for (u32 i = 0; i < count; ++i) {
        const ConversionFound& one = found[i];
        if (one.is_explicit || !takes_object(one, qt_quals(own), operand.category)) continue;
        Conv conv = {};
        if (place) {
            const Type reference = type_of(s, one.target);
            if (reference.kind != TypeKind::LValueRef || canonical(s, reference.a) != to) continue;
        } else {
            const Expr given = expr_of_declared(s, one.target, false);
            if (given.type == 0) return false;
            if (canonical_type(s, given.type).kind == TypeKind::Record) continue;
            conv = convert_value(s, given, to, false, false, 1);
            if (conv.rank == Rank::Unknown) return false;
            if (conv.rank == Rank::None) continue;
        }
        if (one.repeated) return false;
        // (The object first: the function that takes it with fewer qualifiers is the better.)
        const int by_object = out->viable ? compare_object(one.quals, best_quals) : -1;
        const int better = by_object != 0 ? by_object : place ? 0 : compare_conv(conv, out->conv);
        if (better == 0) out->function = ~0u;
        if (better >= 0) continue;
        out->viable = true;
        out->function = i;
        out->conv = conv;
        best_quals = one.quals;
    }
    return true;
}

// Which of two conversions of one operand is the better, as compare_conv.
static int compare_built_in(const BuiltInConv& a, const BuiltInConv& b) {
    // (By two functions, or by one that is not told from another: neither is.)
    if (a.by_function && (a.function != b.function || a.function == ~0u)) return 0;
    return compare_conv(a.conv, b.conv);
}

BuiltInChoice built_in_choice(Sema* s, Tok op, const Expr* operands, u32 count) {
    BuiltInChoice none = {};
    bool changes = false;   // "x += y" and "++x": the left operand is a reference
    bool numbers = true;    // takes numbers
    bool integers = false;  // those that are integers alone
    bool compares = false;
    bool counts = false;    // takes a pointer and a number, on the left or for "+" and "[]" either way
    bool either = false;
    bool alike = false;     // takes two pointers of one type
    switch (op) {
        case Tok::Plus: counts = either = true; break;
        case Tok::Minus: counts = alike = true; break;
        case Tok::Star: case Tok::Slash: break;
        case Tok::Percent: case Tok::Amp: case Tok::Pipe: case Tok::Caret: case Tok::LessLess: case Tok::GreaterGreater: case Tok::Tilde: integers = true; break;
        case Tok::EqualEqual: case Tok::ExclaimEqual: case Tok::Less: case Tok::Greater: case Tok::LessEqual: case Tok::GreaterEqual: case Tok::Spaceship: compares = alike = true; break;
        case Tok::PlusEqual: case Tok::MinusEqual: changes = counts = true; break;
        case Tok::StarEqual: case Tok::SlashEqual: changes = true; break;
        case Tok::PercentEqual: case Tok::AmpEqual: case Tok::PipeEqual: case Tok::CaretEqual: case Tok::LessLessEqual: case Tok::GreaterGreaterEqual: changes = integers = true; break;
        case Tok::PlusPlus: case Tok::MinusMinus: changes = true; count = 1; break;
        case Tok::LSquare: numbers = false; counts = either = true; break;
        case Tok::Question: alike = true; break;
        default: return none;
    }
    if (op == Tok::Amp && count == 1) return none;
    ConversionFound found[2][kConversionsKept] = {};
    u32 found_count[2] = {};
    BuiltInTypes held = {};
    bool to_pointers = false;  // an operand's class has a template "operator T*()"
    bool by_template[2] = {};  // it has a template that may give any type
    const Builtin promoted_numbers[kBuiltInNumbers] = {Builtin::Int, Builtin::UInt, Builtin::Long, Builtin::ULong, Builtin::LongLong, Builtin::ULongLong, Builtin::Float, Builtin::Double, Builtin::LongDouble};
    const u32 counted = 4;  // (long long, the type a pointer is counted on by)
    for (Builtin number : promoted_numbers) held.types[held.count++] = type_builtin(s, number);
    // The pointers and enumerations that the operands are or are converted to.
    for (u32 i = 0; i < count; ++i) {
        if (operands[i].type == 0 || operands[i].is_list || is_unresolved(s, operands[i].type)) return none;
        const QualType own = canonical(s, operands[i].type);
        const Type c = type_of(s, own);
        const bool is_class = c.kind == TypeKind::Record;
        if (!is_class && (qt_quals(own) & kQualVolatile)) return none;
        u32 to_any = 0;
        u32 to_some = 0;
        u32 to_pointer = 0;
        // (A template that is explicit is no matter, nor is "operator T*()" where only numbers are taken.)
        if (is_class && !conversion_templates(s, Entity{c.a, c.d}, false, &to_any, &to_pointer, 0, nullptr, true, &to_some)) return none;
        by_template[i] = to_any + to_some != 0;
        to_pointers = to_pointers || to_pointer != 0;
        if (is_class && !all_conversion_functions(s, Entity{c.a, c.d}, true, found[i], &found_count[i])) return none;
        for (u32 k = 0; k < (is_class ? found_count[i] : 1); ++k) {
            if (is_class && found[i][k].is_explicit) continue;
            const Expr given = is_class ? expr_of_declared(s, found[i][k].target, false) : operands[i];
            if (given.type == 0) return none;
            const QualType type = canonical(s, given.type);
            const Type gc = type_of(s, type);
            if (gc.kind == TypeKind::Record) continue;
            if (qt_quals(type) & kQualVolatile) return none;
            const bool number = is_number(gc) || gc.kind == TypeKind::Enum;
            if (!number && gc.kind != TypeKind::Pointer && gc.kind != TypeKind::Array && gc.kind != TypeKind::Function &&
                !(gc.kind == TypeKind::Builtin && gc.builtin == Builtin::NullPtr) &&
                !(gc.kind == TypeKind::MemberPointer && (op == Tok::Question || op == Tok::EqualEqual || op == Tok::ExclaimEqual)))
                return none;
            if (changes && i == 0) {
                if (given.category != kLvalue || (qt_quals(type) & kQualConst) || gc.kind == TypeKind::Enum) continue;
                if (gc.kind == TypeKind::Builtin && ((count == 1 && gc.builtin == Builtin::Bool) || (integers && !builtin_is_integer(gc.builtin)))) continue;
                if (gc.kind == TypeKind::Pointer && count == 2 && !counts) continue;
                if ((is_number(gc) || gc.kind == TypeKind::Pointer) && !built_in_type(held.places, &held.place_count, kBuiltInPlaces, type)) return none;
            } else if (!is_number(gc) && !(gc.kind == TypeKind::Builtin && gc.builtin == Builtin::NullPtr && op != Tok::EqualEqual && op != Tok::ExclaimEqual)) {
                const QualType value = gc.kind == TypeKind::Array ? type_pointer(s, canonical(s, gc.a) | (type & kQualMask)) : gc.kind == TypeKind::Function ? type_pointer(s, type) : type;
                if (!built_in_type(held.types, &held.count, kBuiltInTypes, canonical(s, value))) return none;
                for (u32 at = kBuiltInNumbers; at < held.count; ++at) {
                    if (held.types[at] == (canonical(s, value) & ~kQualMask)) held.of[at] |= static_cast<u8>(1u << i);
                }
            }
        }
    }
    for (u32 i = kBuiltInNumbers; i < held.count && to_pointers; ++i) {
        if (type_of(s, held.types[i]).kind == TypeKind::Pointer) return none;
    }
    for (u32 i = 0; i < held.place_count && to_pointers; ++i) {
        if (type_of(s, held.places[i]).kind == TypeKind::Pointer) return none;
    }
    // (Two pointers are compared, subtracted and chosen from as "const T*" too where one is to T and another to something const: "const void*" for a
    // "void*" and what a class gives as a "const int*".)
    u32 pointee_quals = 0;
    for (u32 i = kBuiltInNumbers; i < held.count && alike; ++i) {
        const Type c = type_of(s, held.types[i]);
        if (c.kind == TypeKind::Pointer) pointee_quals |= qt_quals(canonical(s, c.a));
    }
    for (u32 i = kBuiltInNumbers, own = held.count; i < own && pointee_quals != 0; ++i) {
        const Type c = type_of(s, held.types[i]);
        if (c.kind != TypeKind::Pointer || canonical_type(s, c.a).kind == TypeKind::Function) continue;
        if (!built_in_type(held.types, &held.count, kBuiltInTypes, canonical(s, type_pointer(s, canonical(s, c.a) | pointee_quals)))) return none;
    }
    // (A template is no matter where it gives none of these types, "template <class T> requires (sizeof(T) == 2) operator T()".)
    for (u32 i = 0; i < count; ++i) {
        const QualType from = type_reference(s, operands[i].type, operands[i].category != kLvalue);
        for (u32 k = 0; k < held.count && by_template[i]; ++k) {
            u32 fn = 0;
            u32 inst = 0;
            QualType holder = 0;
            const int made = value_conversion(s, from, held.types[k], false, &fn, &inst, &holder);
            bool listed = made == 0;
            for (u32 n = 0; n < found_count[i] && made == 1; ++n) listed = listed || found[i][n].decl == fn;
            if (!listed) return none;
        }
    }
    // (Of one conversion each, nothing is chosen here.)
    u32 several = 0;
    for (u32 i = 0; i < count; ++i) {
        u32 implicit = 0;
        for (u32 k = 0; k < found_count[i]; ++k) implicit += found[i][k].is_explicit ? 0 : 1;
        several = implicit > several ? implicit : several;
    }
    if (several < 2) return none;
    // Each candidate by the numbers of the types it takes the operands as.
    u8 first[kBuiltInChoices] = {};
    u8 second[kBuiltInChoices] = {};
    u32 choices = 0;
    BuiltInConv to[2][kBuiltInTypes] = {};
    for (u32 i = changes ? 1 : 0; i < count; ++i) {
        for (u32 k = 0; k < held.count; ++k) {
            if (!built_in_conversion(s, operands[i], found[i], found_count[i], held.types[k], false, &to[i][k])) return none;
        }
    }
    for (u32 k = 0; changes && k < held.place_count; ++k) {
        if (!built_in_conversion(s, operands[0], found[0], found_count[0], held.places[k], true, &to[0][k])) return none;
    }
    const u32 most = integers ? 6 : kBuiltInNumbers;
    auto add = [&](u32 a, u32 b) {
        if (!to[0][a].viable || (count == 2 && !to[1][b].viable)) return true;
        if (choices == kBuiltInChoices) return false;
        first[choices] = static_cast<u8>(a);
        second[choices++] = static_cast<u8>(b);
        return true;
    };
    for (u32 a = 0; a < (changes ? held.place_count : held.count); ++a) {
        const Type c = type_of(s, changes ? held.places[a] : held.types[a]);
        const Type pointee = c.kind == TypeKind::Pointer ? canonical_type(s, c.a) : Type{};
        const bool object = c.kind == TypeKind::Pointer && pointee.kind != TypeKind::Function && !(pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void);
        if (count == 1) {
            const bool takes = changes ? c.kind != TypeKind::Pointer || object : op == Tok::Star ? c.kind == TypeKind::Pointer && (object || pointee.kind == TypeKind::Function) : a < most || (op == Tok::Plus && c.kind == TypeKind::Pointer);
            if (takes && !add(a, 0)) return none;
            continue;
        }
        if (numbers && (changes ? c.kind != TypeKind::Pointer : a < most)) {
            for (u32 b = 0; b < most; ++b) {
                if (!add(a, b)) return none;
            }
        }
        // (A pointer that the other operand is or is made: "k[0]" of an object that converts to one is not the 0 made a pointer.)
        if (counts && object && (changes || (held.of[a] & 1)) && !add(a, counted)) return none;
        if (either && object && (held.of[a] & 2) && !add(counted, a)) return none;
        if (alike && a >= kBuiltInNumbers &&
            (c.kind == TypeKind::Pointer ? object || op != Tok::Minus
                                         : compares || (op == Tok::Question && (c.kind == TypeKind::MemberPointer || expr_is_scoped_enum(s, c)))) &&
            !add(a, a))
            return none;
    }
    // The best takes each operand no worse than each other one does, and one of them better.
    auto beats = [&](u32 a, u32 b) {
        const int x = compare_built_in(to[0][first[a]], to[0][first[b]]);
        const int y = count == 2 ? compare_built_in(to[1][second[a]], to[1][second[b]]) : 0;
        return x <= 0 && y <= 0 && (x < 0 || y < 0);
    };
    u32 best = 0;
    for (u32 i = 1; i < choices; ++i) {
        if (beats(i, best)) best = i;
    }
    for (u32 i = 0; i < choices; ++i) {
        if (i != best && !beats(best, i)) {
            none.tied = true;
            return none;
        }
    }
    if (choices == 0) return none;
    BuiltInChoice made = {};
    for (u32 i = 0; i < count; ++i) {
        const BuiltInConv& one = to[i][i == 0 ? first[best] : second[best]];
        if (!one.by_function) continue;
        if (one.function == ~0u) {
            none.tied = true;
            return none;
        }
        made.by[i] = Entity{found[i][one.function].decl, found[i][one.function].inst};
    }
    return made;
}

bool class_given(Sema* s, const Expr& object, QualType to) {
    ConversionFound chosen = {};
    Conv after = {};
    if (object.type == 0 || object.is_list || is_unresolved(s, object.type) || is_unresolved(s, to)) return false;
    if (class_giver(s, object, to, true, false, 0, &chosen, &after) != Giver::One) return false;
    const u8 access = s->p->decls.data[chosen.decl].reserved & kDeclAccessMask;
    return access != kDeclPrivate && access != kDeclProtected;
}

// Whether the constructors of class `made` and the conversion functions of `object`'s, weighed together with their templates, have certainly
// no best one: as an object is made, or a reference bound to one where `bound` says so.
static bool class_makers_tied(Sema* s, const Expr& object, QualType made, Bound bound) {
    const QualType self = canonical(s, made) & ~kQualMask;
    const auto tied = [](const OverloadResult& r) { return r.weighed && r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous; };
    if (bound == Bound::Value) return tied(constructors_for(s, self, &object, 1, true, false, false));
    if (bound == Bound::LRef) {
        // (First by a function that returns an lvalue, a derived class's too.)
        const OverloadResult direct = constructors_in(s, self, &object, 1, true, false, false, true, Weighed::LRefOnly);
        if (direct.weighed && direct.converter != 0) return false;
        u32 inst = 0;
        if (conversion_to_base(s, object.type, self, (qt_quals(canonical(s, object.type)) & kQualConst) != 0, object.category != kLvalue, kGivesLRef, &inst) != 0) return false;
    }
    return tied(constructors_in(s, self, &object, 1, true, false, false, true,
                                bound == Bound::RRef ? weighed_for_rvalue(canonical(s, made), false) : Weighed::LRef));
}

bool class_made_two_ways(Sema* s, const Expr& object, QualType to) {
    const Parser* p = s->p;
    if (object.type == 0 || object.is_list || is_unresolved(s, object.type)) return false;
    const Type from = canonical_type(s, object.type);
    const Type wanted = canonical_type(s, to);
    const QualType wanted_type = to;
    // (A reference is bound to an object made alike, unless a conversion function returns what it can refer to.)
    const bool binds = wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef;
    if (binds) to = canonical(s, wanted.a);
    if (wanted.kind == TypeKind::LValueRef && (qt_quals(to) & (kQualConst | kQualVolatile)) != kQualConst) return false;
    const Type made = binds ? type_of(s, to) : wanted;
    const u32 quals = qt_quals(canonical(s, object.type));
    if (from.kind != TypeKind::Record && made.kind == TypeKind::Record) {
        // (What is no class has only the constructors of the other.)
        const OverloadResult r = resolve_constructor(s, canonical(s, to) & ~kQualMask, &object, 1, true, false);
        return r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous;
    }
    if (from.kind != TypeKind::Record || made.kind != TypeKind::Record || (quals & kQualVolatile)) return false;
    if (from.a == made.a && from.d == made.d) return false;
    bool derived = false;
    Why why = Why::None;
    if (!is_base_of(s, Entity{made.a, made.d}, Entity{from.a, from.d}, &derived, &why, 0)) return false;
    // (An object of a class derived from it is copied, where no two templates take it as it is.)
    if (derived) return !binds && class_makers_tied(s, object, to, Bound::Value);
    // (By two conversion functions, neither the better.)
    ConversionFound chosen = {};
    Conv after = {};
    const Giver one = class_giver(s, object, wanted_type, true, false, 0, &chosen, &after);
    if (one != Giver::Untold) return one != Giver::One;
    if (class_makers_tied(s, object, to, !binds ? Bound::Value : wanted.kind == TypeKind::RValueRef ? Bound::RRef : Bound::LRef)) return true;
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (!all_conversion_functions(s, Entity{from.a, from.d}, false, found, &count)) return false;
    const ConversionFound* only = nullptr;
    for (u32 i = 0; i < count; ++i) {
        if (found[i].is_explicit || !takes_object(found[i], quals, object.category)) continue;
        const Expr given = expr_of_declared(s, found[i].target, false);
        if (given.type == 0) return false;
        const Type gt = canonical_type(s, given.type);
        if (gt.kind != TypeKind::Record) continue;
        if (binds && canonical_type(s, found[i].target).kind == TypeKind::LValueRef) {
            if (wanted.kind == TypeKind::RValueRef) continue;
            return false;
        }
        // (Beside the constructors a "D&&" is offered only what it binds to: not a "const D".)
        if (wanted.kind == TypeKind::RValueRef && (qt_quals(canonical(s, given.type)) & ~qt_quals(to) & kQualConst) != 0) continue;
        if (gt.a != made.a || gt.d != made.d || only != nullptr || found[i].repeated) return false;
        only = &found[i];
    }
    if (only == nullptr) return false;
    const OverloadResult r = resolve_constructor(s, canonical(s, to) & ~kQualMask, &object, 1, true, false);
    if (!binds && r.kind != Overload::Chosen && r.weighed && r.why == kWhyAmbiguous && r.surely_ambiguous) return true;
    if (r.kind != Overload::Chosen || r.decl == 0 || r.implicit != kImplicitNone || r.inst != made.d || (p->decls.data[r.decl].flags & kDeclTemplated)) return false;
    const QualType type = decl_type(s, r.decl, r.inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c == 0) return false;
    const QualType param = canonical(s, s->type_lists.data[ft.b]);
    const Type pc = type_of(s, param);
    const bool refers = pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef;
    const QualType taken = refers ? canonical(s, pc.a) : param;
    const Type tc = type_of(s, taken);
    if (tc.kind != TypeKind::Record || tc.a != from.a || tc.d != from.d || (qt_quals(taken) & kQualVolatile)) return false;
    // (Two references to the object: the one that is not to const is the better.)
    return !refers || ((qt_quals(taken) & kQualConst) != 0) == ((only->quals & kTypeConst) != 0);
}

bool class_conversion_several_integers(Sema* s, const Expr& object) {
    const Type c = canonical_type(s, object.type);
    if (c.kind != TypeKind::Record || (qt_quals(canonical(s, object.type)) & kQualVolatile)) return false;
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (!all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count)) return false;
    QualType only = 0;
    for (u32 i = 0; i < count; ++i) {
        if (found[i].is_explicit || !takes_object(found[i], qt_quals(canonical(s, object.type)), object.category)) continue;
        const Expr given = expr_of_declared(s, found[i].target, false);
        if (given.type == 0) return false;
        const Type gt = canonical_type(s, given.type);
        if (gt.kind != TypeKind::Enum && !(gt.kind == TypeKind::Builtin && builtin_is_integer(gt.builtin))) continue;
        const QualType plain = canonical(s, given.type) & ~kQualMask;
        if (only != 0 && plain != only) return true;
        only = plain;
    }
    return false;
}

bool class_converts_to_nothing(Sema* s, const Type& c) {
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    u32 to_any = 0;
    u32 to_pointer = 0;
    if (!all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count) || !conversion_templates(s, Entity{c.a, c.d}, false, &to_any, &to_pointer, 0) || to_any + to_pointer != 0) return false;
    // ("delete" uses no explicit one.)
    for (u32 i = 0; i < count; ++i) {
        if (found[i].is_explicit) continue;
        const QualType to = expr_of_declared(s, found[i].target, false).type;
        if (to == 0 || is_unresolved(s, to) || canonical_type(s, to).kind == TypeKind::Pointer) return false;
    }
    return true;
}

bool class_has_no_conversions(Sema* s, const Type& c) {
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    u32 to_any = 0;
    u32 to_pointer = 0;
    return all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count) && conversion_templates(s, Entity{c.a, c.d}, false, &to_any, &to_pointer, 0) && count + to_any + to_pointer == 0;
}

bool class_conversion_several(Sema* s, const Expr& object) {
    const Type c = canonical_type(s, object.type);
    if (c.kind != TypeKind::Record) return false;
    ConversionFound found[kConversionsKept] = {};
    u32 count = 0;
    if (!all_conversion_functions(s, Entity{c.a, c.d}, true, found, &count)) return false;
    QualType only = 0;
    for (u32 i = 0; i < count; ++i) {
        if (found[i].is_explicit || !takes_object(found[i], qt_quals(canonical(s, object.type)), object.category)) continue;
        Expr given = expr_of_declared(s, found[i].target, false);
        if (given.type == 0) return false;
        const Type gt = canonical_type(s, given.type);
        if (gt.kind != TypeKind::Pointer) continue;
        const QualType plain = canonical(s, given.type) & ~kQualMask;
        if (only != 0 && plain != only) return true;
        only = plain;
    }
    return only != 0 && class_conversion_tied(s, object, only, false);
}

// Whether the conversion function of the class itself that converts an `object` to `to`, a type and no reference, is one that is
// deleted: those of that type compared by how they take the object alone, else a template. Not told, false, where one has a ref-qualifier or a
// requires-clause.
bool class_conversion_deleted(Sema* s, QualType object, QualType to, bool explicit_too) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, object);
    const u32 quals = qt_quals(canonical(s, object));
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
    bool best_deleted = false;
    u32 best = 0;
    u32 best_quals = 0;
    u32 templates = 0;  // how many give the type, and whether the last is deleted
    bool template_deleted = false;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope == scope && d.kind == DeclKind::FunctionTemplate && d.target != 0 && (explicit_too || explicit_in(s, d.target, env) == 0)) {
            u32 made = 0;
            const DeclSyntax* written = syntax_or_null(s, d.target);
            if (written == nullptr || deduce_conversion(s, x, env, to, &made, object) != 1) continue;
            ++templates;
            template_deleted = (written->extra & kSyntaxDeleted) != 0;
            continue;
        }
        if (d.scope != scope || d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) continue;
        const DeclSyntax* syntax = syntax_or_null(s, x);
        const QualType type = decl_type(s, x, env);
        const QualType target = conversion_target(s, x, env);
        if (syntax == nullptr || type == 0 || target == 0 || is_unresolved(s, type) || is_unresolved(s, target)) return false;
        const Type given = canonical_type(s, target);
        const QualType made = given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef ? canonical(s, given.a) : canonical(s, target);
        if (((made ^ canonical(s, to)) & ~kQualMask) != 0) continue;
        const u32 flags = canonical_type(s, type).flags;
        if ((flags & (kTypeRefLValue | kTypeRefRValue)) != 0 || has_trailing_requires(s, x) || has_explicit_object_param(p, x)) return false;
        if (((quals & kQualConst) && !(flags & kTypeConst)) || ((quals & kQualVolatile) && !(flags & kTypeVolatile))) continue;
        if (!explicit_too && explicit_in(s, x, env) != 0) continue;
        if (best != 0 && compare_object(flags, best_quals) >= 0) continue;
        best = x;
        best_quals = flags;
        best_deleted = (syntax->extra & kSyntaxDeleted) != 0;
    }
    return best != 0 ? best_deleted : templates == 1 && template_deleted;
}

// Whether the constructor chosen in `r` for one argument takes it for its "...", "T(...)".
static bool takes_by_ellipsis(Sema* s, const OverloadResult& r) {
    const QualType type = r.decl != 0 ? decl_type(s, r.decl, r.inst) : 0;
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    return ft.kind == TypeKind::Function && ft.c == 0 && (ft.flags & kTypeVariadic) != 0;
}

u32 conversion_maker(Sema* s, const Expr& value, QualType to, bool explicit_too, bool* deleted, bool* ambiguous) {
    *deleted = false;
    *ambiguous = false;
    if (value.address_set != 0 && to != 0 && !is_unresolved(s, to)) {
        // (Of the name of several functions, by a constructor that one of them is picked for.)
        const Type given = canonical_type(s, to);
        const QualType cls = canonical(s, given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef ? given.a : to) & ~kQualMask;
        if (type_of(s, cls).kind != TypeKind::Record) return 0;
        const OverloadResult made = constructors_for(s, cls, &value, 1, !explicit_too, false, true);
        *ambiguous = made.kind != Overload::Chosen && made.why == kWhyAmbiguous && made.surely_ambiguous;
        if (made.kind != Overload::Chosen || made.implicit != kImplicitNone || made.decl == 0) return 0;
        const DeclSyntax* syntax = syntax_or_null(s, made.decl);
        *deleted = syntax != nullptr && (syntax->extra & kSyntaxDeleted) != 0;
        return made.decl;
    }
    if (value.type == 0 || value.is_list || is_unresolved(s, value.type) || to == 0 || is_unresolved(s, to)) return 0;
    const QualType object = canonical(s, value.type);
    const Type tt = canonical_type(s, to);
    const QualType target = (tt.kind == TypeKind::LValueRef || tt.kind == TypeKind::RValueRef ? canonical(s, tt.a) : canonical(s, to)) & ~kQualMask;
    const Type oc = type_of(s, object);
    const Type tc = type_of(s, target);
    if (tc.kind != TypeKind::Record && oc.kind != TypeKind::Record) return 0;
    u32 maker = 0;
    if (tc.kind == TypeKind::Record) {
        if (oc.kind == TypeKind::Record) {
            bool derived = false;
            Why why = Why::None;
            if ((oc.a == tc.a && oc.d == tc.d) || !is_base_of(s, Entity{tc.a, tc.d}, Entity{oc.a, oc.d}, &derived, &why, 0) || derived) return 0;
        }
        // (By one of several conversion functions.)
        ConversionFound chosen = {};
        Conv after = {};
        // (Not of "T x(object)", which a constructor of T makes.)
        const bool refers = tt.kind == TypeKind::LValueRef || tt.kind == TypeKind::RValueRef;
        const Giver one = oc.kind == TypeKind::Record && (refers || !explicit_too) ? class_giver(s, value, to, true, explicit_too, 0, &chosen, &after) : Giver::Untold;
        if (one == Giver::One) {
            // (An object is made of what a reference refers to, or of the part of a derived class: "f(x)" of "void f(S);" and "operator S&()".)
            const Type gives = canonical_type(s, chosen.target);
            const bool same = gives.kind == TypeKind::Record && gives.a == tc.a && gives.d == tc.d;
            if (!refers && !same && class_constructible_from(s, target, expr_of_declared(s, chosen.target, false)) == 0) *deleted = true;
            return chosen.decl;
        }
        if (one != Giver::Untold) {
            *ambiguous = true;
            return 0;
        }
        // (By a constructor and a conversion function that take it alike: chosen, then ill-formed.)
        if (!explicit_too && class_made_two_ways(s, value, to)) {
            *ambiguous = true;
            return 0;
        }
        const OverloadResult made = constructors_for(s, target, &value, 1, !explicit_too, false, false);
        if (made.to_bit_field && oc.kind != TypeKind::Record) {
            *deleted = true;  // (By a constructor chosen for a bit-field and taking a reference to it: as ill-formed as one that is deleted.)
            return 0;
        }
        if (made.kind != Overload::Chosen && made.why == kWhyAmbiguous && made.surely_ambiguous) {
            // (A reference is bound to what a function that returns a "T&" gives, or not by it at all: the constructor then.)
            u32 inst = 0;
            const u32 function = refers ? class_conversion_to(s, type_reference(s, object, value.category != kLvalue), target, &inst, explicit_too) : 0;
            const QualType gives = function != 0 ? conversion_target(s, function, inst) : 0;
            // ("operator const T&()" beside "operator T&&()": a T is made of the object two ways, and either reference is bound one.)
            // (Nor are functions that return a "T&" weighed for a "T&&": the one best of the others, where that is told.)
            if (refers && oc.kind == TypeKind::Record && !explicit_too) {
                const OverloadResult best =
                    constructors_in(s, target, &value, 1, true, false, false, true,
                                    tt.kind == TypeKind::RValueRef ? weighed_for_rvalue(canonical(s, tt.a), false) : Weighed::LRef);
                if (best.weighed && best.kind == Overload::Chosen) return 0;
            }
            *ambiguous = (gives == 0 || canonical_type(s, gives).kind != TypeKind::LValueRef) && !(refers && oc.kind == TypeKind::Record && reference_from_temporary(s, value, to, explicit_too) == 0);
            return 0;
        }
        // (Its copy constructor, by a conversion function to it: that one is looked for below.)
        // (Nor does a constructor make anything where a reference is bound to what a conversion function refers to: "T&" of a T that is not copied.)
        bool bound = refers && oc.kind == TypeKind::Record && reference_from_temporary(s, value, to, explicit_too) == 0;
        if (bound && made.kind == Overload::Chosen && !made.tied && made.implicit == kImplicitNone && made.converter == 0 && made.worst != 3) {
            // (But beside a function that returns a "T&&" the constructors are weighed too: "template <class U> T(U&&)" of an object that is not
            // const is better than an "operator T&&() const".)
            u32 inst = 0;
            const u32 function = class_conversion_to(s, type_reference(s, object, value.category != kLvalue), target, &inst, explicit_too);
            const QualType gives = function != 0 ? conversion_target(s, function, inst) : 0;
            bound = gives == 0 || canonical_type(s, gives).kind != TypeKind::RValueRef;
        }
        if (made.kind == Overload::Chosen && !made.tied && made.implicit == kImplicitNone && !bound &&
            (made.worst != 3 || takes_by_ellipsis(s, made)))
            maker = made.decl;
        // (Whatever constructor it is by: no object of an abstract class is made.)
        if (made.kind == Overload::Chosen && !bound && class_is_abstract(s, target)) {
            *deleted = true;
            return made.decl;
        }
    }
    if (maker == 0) {
        if (oc.kind != TypeKind::Record) return 0;
        // (To a number, an enumeration or a pointer, by two conversion functions that are equally good.)
        ConversionFound chosen = {};
        if (tc.kind != TypeKind::Record && conversion_tied(s, value, to, explicit_too, &chosen)) {
            *ambiguous = true;
            return 0;
        }
        if (chosen.decl == 0 && class_conversion_deleted(s, object, target, explicit_too)) {
            *deleted = true;
            return 0;
        }
        u32 inst = 0;
        const QualType given = type_reference(s, object, value.category != kLvalue);
        if (chosen.decl != 0) {
            maker = chosen.decl;
        } else if (tc.kind == TypeKind::Record) {
            maker = class_converter(s, given, target, &inst, explicit_too, Bound::Value);
        } else {
            maker = class_conversion_to(s, given, target, &inst, explicit_too);
            QualType holder = 0;
            if (maker == 0 && value_conversion(s, given, target, explicit_too, &maker, &inst, &holder) != 1) maker = 0;
            if (maker == 0) maker = class_scalar_function(s, object, false, &inst);
        }
        if (maker == 0) return 0;
    }
    const DeclSyntax* syntax = syntax_or_null(s, maker);
    *deleted = syntax != nullptr && (syntax->extra & kSyntaxDeleted) != 0;
    return maker;
}

// Whether a class has an explicit and an implicit conversion function to `to` that its object binds alike, so that
// converting it to `to` directly finds both and neither is better.
bool class_conversion_ambiguous(Sema* s, QualType from, QualType to) {
    u32 inst = 0;
    bool ambiguous = false;
    conversion_search(s, from, to, &inst, true, &ambiguous, 0);
    return ambiguous;
}

int reference_from_temporary(Sema* s, const Expr& value, QualType to, bool explicit_too) {
    const Type reference = canonical_type(s, to);
    const Type from = canonical_type(s, value.type);
    if (from.kind != TypeKind::Record || (reference.kind != TypeKind::LValueRef && reference.kind != TypeKind::RValueRef)) return -1;
    const QualType wanted = canonical(s, reference.a);
    const Type wt = canonical_type(s, wanted);
    Temp temp = temp_begin(&s->scratch);
    ConversionChoice* list = push_array<ConversionChoice>(&s->scratch, kMostConversions);
    u32 count = 0;
    if (!gather_conversions(s, from, to, explicit_too, list, &count, nullptr, type_reference(s, value.type, value.category != kLvalue))) {
        temp_end(temp);
        return -1;
    }
    const u32 quals = qt_quals(canonical(s, value.type));
    const bool lvalue = value.category == kLvalue;
    int result = 1;
    // (An lvalue reference is first bound to what a function returns as an lvalue. An rvalue reference, or one to const where there is none
    // such, to what is returned as an rvalue, by reference or as an object: [dcl.init.ref]/5.)
    for (u32 pass = reference.kind == TypeKind::LValueRef ? 0 : 1; pass < 2; ++pass) {
        u32 best = kMostConversions;
        bool several = false;
        for (u32 i = 0; i < count; ++i) {
            const ConversionChoice& f = list[i];
            const Type gives = canonical_type(s, f.gives);
            const bool refers = gives.kind == TypeKind::LValueRef || gives.kind == TypeKind::RValueRef;
            const QualType given = canonical(s, refers ? gives.a : f.gives);
            const Type gt = canonical_type(s, given);
            const bool as_lvalue = gives.kind == TypeKind::LValueRef || (refers && gt.kind == TypeKind::Function);
            if (as_lvalue != (pass == 0) || (f.is_explicit && !explicit_too)) continue;
            // (Of the type wanted or a class derived from it, with no more qualifiers. A number returned has none.)
            const u32 given_quals = refers || gt.kind == TypeKind::Record ? qt_quals(given) : 0;
            if ((given_quals & ~qt_quals(wanted)) != 0) continue;
            bool related = (given & ~kQualMask) == (wanted & ~kQualMask);
            if (!related && gt.kind == TypeKind::Record && wt.kind == TypeKind::Record) related = base_distance(s, Entity{gt.a, gt.d}, Entity{wt.a, wt.d}, 0) > 0;
            if (!related) continue;
            const u32 takes = ((f.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((f.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u);
            if ((quals & ~takes) != 0 || ((f.flags & kTypeRefLValue) && !lvalue && takes != kQualConst) || ((f.flags & kTypeRefRValue) && lvalue)) continue;
            // (A base's to the same type is hidden.)
            bool hidden = false;
            for (u32 k = 0; k < i; ++k) hidden = hidden || (canonical(s, list[k].gives) == canonical(s, f.gives) && (list[k].cls.decl != f.cls.decl || list[k].cls.inst != f.cls.inst));
            if (hidden) continue;
            const int order = best == kMostConversions ? -1 : compare_object(f.flags, list[best].flags);
            if (order < 0) {
                best = i;
                several = false;
            } else if (order == 0) {
                const Type other = canonical_type(s, list[best].gives);
                several = several || refers != (other.kind == TypeKind::LValueRef || other.kind == TypeKind::RValueRef);
            }
        }
        if (best == kMostConversions) continue;
        const Type gives = canonical_type(s, list[best].gives);
        result = several ? -1 : gives.kind == TypeKind::LValueRef || gives.kind == TypeKind::RValueRef ? 0 : 1;
        break;
    }
    temp_end(temp);
    return result;
}

// Whether an object of class `from` has a part of class `to` or is one: a reference to `to` is bound to that, [dcl.init.ref]/5.1, and
// never by a conversion function ("const FInfo& i = *this;" in FImage's own "operator FView()", both derived from FInfo).
static bool holds_part(Sema* s, QualType from, QualType to) {
    const Type fc = canonical_type(s, from);
    const Type tc = canonical_type(s, to);
    if (fc.kind != TypeKind::Record || tc.kind != TypeKind::Record) return false;
    if (tag_key(s, fc.a) == tag_key(s, tc.a) && fc.d == tc.d) return true;
    bool derived = false;
    Why why = Why::None;
    return is_base_of(s, Entity{tc.a, tc.d}, Entity{fc.a, fc.d}, &derived, &why, 0) && derived;
}

// The one of the two below: `by_value`, or by reference. (`weigh`: against the constructors of `to`, which ask this in turn.)
static u32 conversion_to_derived(Sema* s, QualType from, QualType to, bool from_const, bool rvalue, bool by_value, u32* inst, bool explicit_too, Bound bound, bool weigh = true) {
    if (holds_part(s, from, to)) return 0;
    if (by_value && bound == Bound::LRefToMutable) return 0;
    // (One that gives an lvalue of a derived class binds an lvalue reference directly, before one that makes a temporary,
    // [dcl.init.ref]/5.1.2.)
    if (!by_value && bound == Bound::LRef) {
        const u32 direct = conversion_to_base(s, from, to, from_const, rvalue, kGivesLRef, inst);
        if (direct != 0) return direct;
    }
    Expr value = {};
    value.type = (canonical(s, from) & ~kQualMask) | (from_const ? QualType{kQualConst} : QualType{0});
    value.category = rvalue ? kXvalue : kLvalue;
    ConversionFound chosen = {};
    bool derived = false;
    const Giver one = giver_for(s, value, to, explicit_too, bound, &chosen, &derived);
    if (one == Giver::Untold) {
        if (bound == Bound::LRefToMutable) bound = Bound::LRef;
        // (By how it is weighed against the class's constructors, where one gives an object of a derived class then.)
        u32 weighed_inst = 0;
        bool constructed = false;
        const u32 weighed = weigh ? converter_for(s, type_reference(s, value.type, rvalue), to, &weighed_inst, explicit_too, bound, &derived, &constructed) : 0;
        if (constructed) return 0;
        if (derived && weighed != 0) {
            *inst = weighed_inst;
            return by_value == (canonical_type(s, conversion_target(s, weighed, weighed_inst)).kind == TypeKind::Record) ? weighed : 0;
        }
        const u8 gives = by_value ? kGivesValue : bound == Bound::RRef ? kGivesRRef : bound == Bound::LRef ? kGivesLRef : kGivesLRef | kGivesRRef;
        const u32 fn = conversion_to_base(s, from, to, from_const, rvalue, gives, inst);
        return fn == 0 && !by_value && bound == Bound::LRef ? conversion_to_base(s, from, to, from_const, rvalue, kGivesRRef, inst) : fn;
    }
    *inst = chosen.inst;
    const bool object = one == Giver::One && canonical_type(s, chosen.target).kind == TypeKind::Record;
    // (By reference one to a `to` itself too.)
    return by_value == object && (derived || !by_value) ? chosen.decl : 0;
}

u32 class_conversion_to_base(Sema* s, QualType from, QualType to, bool from_const, bool rvalue, u32* inst, bool explicit_too, Bound bound) {
    return conversion_to_derived(s, from, to, from_const, rvalue, false, inst, explicit_too, bound);
}

// The conversion function of `from` that returns an object of a class derived from `to`, by value.
u32 class_conversion_to_derived_value(Sema* s, QualType from, QualType to, bool from_const, bool rvalue, u32* inst, bool explicit_too, Bound bound) {
    return conversion_to_derived(s, from, to, from_const, rvalue, true, inst, explicit_too, bound);
}

// Either of them, for an object that is made, by the functions alone.
u32 class_conversion_to_part(Sema* s, QualType from, QualType to, bool from_const, bool rvalue, u32* inst) {
    const u32 fn = conversion_to_derived(s, from, to, from_const, rvalue, false, inst, false, Bound::Value, false);
    return fn != 0 ? fn : conversion_to_derived(s, from, to, from_const, rvalue, true, inst, false, Bound::Value, false);
}

QualType conversion_target(Sema* s, u32 fn, u32 inst) {
    u32 tok = s->p->decls.data[fn].tok;
    if (kw_at(s, tok) != Kw::operator_) return 0;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    u32 end = tok + 1;
    u32 limit = sx != nullptr && sx->decl_end > end ? sx->decl_end : end;
    while (end < limit && !tok_is(s, end, Tok::LParen)) {
        u32 after = tok_is(s, end, Tok::Less) ? skip_template_args(s, end) : 0;
        // ("operator __attribute__((vector_size(16))) short ()": the attribute's parentheses
        // are part of the type.)
        if (after == 0 &&
            (kw_at(s, end) == Kw::attribute || kw_at(s, end) == Kw::declspec || kw_at(s, end) == Kw::decltype_ || kw_at(s, end) == Kw::typeof_ ||
             kw_at(s, end) == Kw::underlying_type) &&
            tok_is(s, end + 1, Tok::LParen)) {
            u32 close = skip_group(s, end + 1, limit);
            after = close > end + 1 ? close : 0;
        }
        end = after != 0 ? after : end + 1;
    }
    if (end >= limit) return 0;
    QualType written = read_type_id(s, tok + 1, end, Env{inst, fn});
    if (written == 0 || !is_unresolved(s, written)) return written;
    // ("operator auto() const", "operator std::integral auto() const", "operator const auto&()",
    // "operator decltype(auto)()": what the body returns.)
    Type placeholder = type_of(s, written);
    if (placeholder.kind == TypeKind::LValueRef || placeholder.kind == TypeKind::RValueRef || placeholder.kind == TypeKind::Pointer) placeholder = type_of(s, placeholder.a);
    if (placeholder.kind != TypeKind::Unresolved) return written;
    Why why = static_cast<Why>(placeholder.a);
    bool as_decltype = why == Why::Decltype && kw_at(s, placeholder.b) == Kw::decltype_ && tok_is(s, placeholder.b + 1, Tok::LParen) &&
                       kw_at(s, placeholder.b + 2) == Kw::auto_ && tok_is(s, placeholder.b + 3, Tok::RParen);
    if (why != Why::Auto && !as_decltype) return written;
    // (One only declared in its class is what its definition outside it returns, "A::operator auto() {...}".)
    u32 body = fn;
    const auto written_here = [&](u32 x) {
        const u32 init = s->p->decls.data[x].init;
        return init != 0 && s->p->nodes.data[init].kind == NodeKind::Body;
    };
    if (!written_here(fn)) {
        const Decl& own = s->p->decls.data[fn];
        // (A definition outside the class is in no chain of names: looked for among all, as one so written is rare.)
        for (u32 x = fn + 1; x < s->p->decls.count && body == fn; ++x) {
            const Decl& d = s->p->decls.data[x];
            if (d.kind == DeclKind::Function && d.name == own.name && d.scope == own.scope && written_here(x) && decl_type(s, x, inst) == decl_type(s, fn, inst)) body = x;
        }
    }
    QualType deduced = deduced_return(s, body, inst, as_decltype, written);
    return deduced != 0 && !is_unresolved(s, deduced) ? deduced : written;
}

bool another_found_by_arguments(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const Decl& own = p->decls.data[fn];
    if (inst == 0 || own.scope == 0 || p->scopes.data[own.scope].kind != ScopeKind::Namespace) return false;
    Temp temp = temp_begin(&s->scratch);
    Associated& assoc = *push_struct<Associated>(&s->scratch);
    assoc.class_count = 0;
    assoc.scope_count = 0;
    assoc.unknown = false;
    // (The arguments of the call are not at hand: the template arguments, which are deduced from them, stand for them.)
    const Inst& in = s->insts.data[inst];
    for (u32 i = 0; i < in.arg_count + in.bind_count; ++i) {
        const TArg& arg = s->targs.data[i < in.arg_count ? in.first_arg + i : in.first_bind + i - in.arg_count];
        if (arg.kind == ArgKind::Type && arg.type != 0 && !is_unresolved(s, arg.type)) associate_type(s, &assoc, arg.type, 0);
    }
    const auto another = [&](u32 x) {
        const DeclKind kind = p->decls.data[x].kind;
        return x != fn && x != own.parent && (kind == DeclKind::Function || kind == DeclKind::FunctionTemplate || kind == DeclKind::UsingDecl);
    };
    bool found = false;
    for (u32 i = 0; i < assoc.scope_count && !found; ++i) {
        const u32* at = p->names.find((u64{assoc.scopes[i]} << 32) | own.name);
        for (u32 x = at != nullptr ? *at : 0; x != 0 && !found; x = p->decls.data[x].prev_named) {
            found = p->decls.data[x].scope == assoc.scopes[i] && !(p->decls.data[x].flags & kDeclFriend) && another(x);
        }
    }
    // (Friends, which only this lookup finds.)
    for (u32 i = 0; i < assoc.class_count && !found; ++i) {
        if (assoc.defs[i] == 0) continue;
        for (u32 x = p->decls.data[assoc.defs[i]].first_child; x != 0 && !found; x = p->decls.data[x].next) {
            found = p->decls.data[x].name == own.name && (p->decls.data[x].flags & kDeclFriend) && another(x);
        }
    }
    temp_end(temp);
    return found;
}

}  // namespace uc
