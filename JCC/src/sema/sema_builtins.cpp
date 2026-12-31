// The arguments of the compiler's own functions, which have no declaration to check them by:
// how many there are, what kind each is, and which of them are constants and of what values.
// A call that clang rejects is an error; what cannot be told (a dependent type, a constant
// the evaluator does not follow) is left alone.

#include "sema_internal.h"

#include <cstring>

namespace uc {
namespace {

enum class Takes : u8 {
    Any,
    // Those the builtin declares a type for: whatever converts to it, a class by its conversion function too.
    ToPointer,     // "const void*"
    ToInteger,     // a whole number's
    ToDouble,      // "double"
    // Those checked by their own kind.
    RealPointer,   // the same, but not "0"
    Integer,       // a whole number or an enumeration
    Arithmetic,    // a number
    Floating,      // a floating-point number
    Scalar,        // a number, converted: not a pointer or a class
    Unsigned,      // an unsigned whole number (bool too)
    IntExactly,    // what promotes to "int"
    Result,        // a pointer to a whole number that is not const
    Constant,      // a whole number known when compiling, within [low, high]
    Alignment,     // the same, and a power of two
    Probability,   // a floating-point constant within [0, 1]
};

struct Arg {
    Takes takes;
    u64 low;
    u64 high;
};

constexpr u32 kMaxChecked = 6;

struct Row {
    const char* name;  // after "__builtin_"
    u8 least;
    u8 most;
    Arg args[kMaxChecked];
};

constexpr Arg kAny = {Takes::Any, 0, 0};
constexpr Arg kPtr = {Takes::ToPointer, 0, 0};
constexpr Arg kToInt = {Takes::ToInteger, 0, 0};
constexpr Arg kToDouble = {Takes::ToDouble, 0, 0};
constexpr Arg kRealPtr = {Takes::RealPointer, 0, 0};
constexpr Arg kInt = {Takes::Integer, 0, 0};
constexpr Arg kNum = {Takes::Arithmetic, 0, 0};
constexpr Arg kFlt = {Takes::Floating, 0, 0};
constexpr Arg kSca = {Takes::Scalar, 0, 0};
constexpr Arg kUns = {Takes::Unsigned, 0, 0};
constexpr Arg kIntX = {Takes::IntExactly, 0, 0};
constexpr Arg kOut = {Takes::Result, 0, 0};
constexpr Arg kSize = {Takes::Constant, 0, 0xFFFFFFFFu};

constexpr Row kRows[] = {
    {"prefetch", 1, 3, {kPtr, {Takes::Constant, 0, 1}, {Takes::Constant, 0, 3}}},
    {"return_address", 1, 1, {{Takes::Constant, 0, 0xFFFF}}},
    {"frame_address", 1, 1, {{Takes::Constant, 0, 0xFFFF}}},
    {"alloca_with_align", 2, 2, {kToInt, {Takes::Alignment, 8, 0x80000000u}}},
    {"alloca_with_align_uninitialized", 2, 2, {kToInt, {Takes::Alignment, 8, 0x80000000u}}},
    {"assume_aligned", 2, 3, {kRealPtr, {Takes::Alignment, 1, ~u64{0}}, kToInt}},
    {"object_size", 2, 2, {kPtr, {Takes::Constant, 0, 3}}},
    {"dynamic_object_size", 2, 2, {kPtr, {Takes::Constant, 0, 3}}},
    {"assume_separate_storage", 2, 2, {kPtr, kPtr}},
    {"call_with_static_chain", 2, 2, {kAny, kAny}},
    {"preserve_access_index", 1, 1, {kAny}},
    {"ia32_palignr", 3, 3, {kAny, kAny, kSize}},
    {"ia32_palignr128", 3, 3, {kAny, kAny, kSize}},
    {"ia32_psrldqi128_byteshift", 2, 2, {kAny, kSize}},
    {"isnan", 1, 1, {kFlt}},
    {"isinf", 1, 1, {kFlt}},
    {"isinf_sign", 1, 1, {kFlt}},
    {"isfinite", 1, 1, {kFlt}},
    {"isnormal", 1, 1, {kFlt}},
    {"signbit", 1, 1, {kFlt}},
    {"issubnormal", 1, 1, {kFlt}},
    {"iszero", 1, 1, {kFlt}},
    {"issignaling", 1, 1, {kFlt}},
    {"fpclassify", 6, 6, {kSca, kSca, kSca, kSca, kSca, kFlt}},
    {"isgreater", 2, 2, {kNum, kNum}},
    {"isgreaterequal", 2, 2, {kNum, kNum}},
    {"isless", 2, 2, {kNum, kNum}},
    {"islessequal", 2, 2, {kNum, kNum}},
    {"islessgreater", 2, 2, {kNum, kNum}},
    {"isunordered", 2, 2, {kNum, kNum}},
    {"add_overflow", 3, 3, {kInt, kInt, kOut}},
    {"sub_overflow", 3, 3, {kInt, kInt, kOut}},
    {"mul_overflow", 3, 3, {kInt, kInt, kOut}},
    {"popcountg", 1, 1, {kUns}},
    {"clzg", 1, 2, {kUns, kIntX}},
    {"ctzg", 1, 2, {kUns, kIntX}},
    {"memcpy_inline", 3, 3, {kPtr, kPtr, kSize}},
    {"memset_inline", 3, 3, {kPtr, kToInt, kSize}},
    {"expect_with_probability", 3, 3, {kToInt, kToInt, {Takes::Probability, 0, 1}}},
    {"fmin", 2, 2, {kToDouble, kToDouble}},
    {"fminf", 2, 2, {kToDouble, kToDouble}},
    {"fminl", 2, 2, {kToDouble, kToDouble}},
    {"fmax", 2, 2, {kToDouble, kToDouble}},
    {"fmaxf", 2, 2, {kToDouble, kToDouble}},
    {"fmaxl", 2, 2, {kToDouble, kToDouble}},
    {"copysign", 2, 2, {kToDouble, kToDouble}},
    {"copysignf", 2, 2, {kToDouble, kToDouble}},
    {"fabs", 1, 1, {kToDouble}},
    {"fabsf", 1, 1, {kToDouble}},
    {"va_start", 2, 2, {kAny, kAny}},
    {"ms_va_start", 2, 2, {kAny, kAny}},
    {"va_end", 1, 1, {kAny}},
    {"va_copy", 2, 2, {kAny, kAny}},
    {"isfpclass", 2, 2, {kFlt, kSize}},
};

// What an argument is, for the rows above; Unknown where it cannot be told.
enum class Is : u8 { Unknown, Integer, Floating, Pointer, Other };

Is kind_of(Sema* s, QualType type, Builtin* builtin) {
    if (type == 0 || is_unresolved(s, type)) return Is::Unknown;
    const Type& t = canonical_type(s, type);
    switch (t.kind) {
        case TypeKind::Builtin:
            *builtin = t.builtin;
            if (t.builtin == Builtin::NullPtr) return Is::Pointer;
            if (builtin_is_integer(t.builtin)) return Is::Integer;
            return t.builtin == Builtin::Void ? Is::Other : Is::Floating;
        case TypeKind::Enum: return Is::Integer;
        case TypeKind::Pointer: case TypeKind::Array: case TypeKind::Function: return Is::Pointer;
        case TypeKind::Record: case TypeKind::Vector: return Is::Other;
        default: return Is::Unknown;
    }
}

// Whether `node` is plainly no constant: a variable or a parameter that is not const, or
// arithmetic on one.
bool plainly_a_variable(Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 16) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Paren) return plainly_a_variable(s, n.first, depth + 1);
    if (n.kind == NodeKind::Binary) {
        return plainly_a_variable(s, n.first, depth + 1) || (n.first != 0 && plainly_a_variable(s, p->nodes.data[n.first].next, depth + 1));
    }
    if (n.kind != NodeKind::Name || n.ref == 0 || n.extra != n.tok) return false;
    const Decl& d = p->decls.data[n.ref];
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Param) || (d.flags & (kDeclTemplated | kDeclSpecialization)) || has_specifier(s, n.ref, Kw::constexpr_)) return false;
    const QualType type = decl_type(s, n.ref, 0);
    if (type == 0 || is_unresolved(s, type)) return false;
    if (d.kind == DeclKind::Var && (canonical(s, type) & kQualConst)) return false;
    const TypeKind kind = canonical_type(s, type).kind;
    return kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer;
}

void reject(Sema* s, u32 tok, Str name) { sema_report_more(s, tok, DiagSeverity::Error, DiagCode::BuiltinArgument, 0, name); }

void check_argument(Typer* t, const Arg& want, u32 node, Str name, u32 depth) {
    Sema* s = t->s;
    if (want.takes == Takes::Any) return;
    const Expr given = builtin_argument(t, node, depth + 1);
    Builtin builtin = Builtin::Void;
    const Is is = kind_of(s, given.type, &builtin);
    if (is == Is::Unknown) return;
    const u32 tok = s->p->nodes.data[node].tok;
    Value value = {};
    Why why = Why::None;
    switch (want.takes) {
        case Takes::Any: return;
        case Takes::ToPointer:
            if (is == Is::Pointer) return;
            // ("0" is a null pointer.)
            if (is == Is::Integer && eval_node(s, node, t->env, &value, &why) && value.object == 0 && value.bits == 0) return;
            if (is == Is::Integer || expr_converts(s, given, type_pointer(s, type_builtin(s, Builtin::Void) | kQualConst)) == 0) reject(s, tok, name);
            return;
        case Takes::ToInteger: case Takes::ToDouble:
            if (is == Is::Integer || is == Is::Floating) return;
            if (expr_converts(s, given, type_builtin(s, want.takes == Takes::ToDouble ? Builtin::Double : Builtin::ULongLong)) == 0) reject(s, tok, name);
            return;
        case Takes::RealPointer:
            if (is != Is::Pointer) reject(s, tok, name);
            return;
        case Takes::Integer: if (is != Is::Integer) reject(s, tok, name); return;
        case Takes::Arithmetic: case Takes::Scalar: if (is != Is::Integer && is != Is::Floating) reject(s, tok, name); return;
        case Takes::Floating: {
            // ("__fp16" is no type here: what a pointer to one leads to reads as a whole number.)
            const Node& written = s->p->nodes.data[node];
            if (is != Is::Floating && !(written.kind == NodeKind::Unary && static_cast<Tok>(written.op) == Tok::Star)) reject(s, tok, name);
            return;
        }
        case Takes::Unsigned: {
            const bool plain_unsigned = is == Is::Integer && canonical_type(s, given.type).kind == TypeKind::Builtin &&
                                        (builtin == Builtin::Bool || builtin == Builtin::UChar || builtin == Builtin::UShort || builtin == Builtin::UInt ||
                                         builtin == Builtin::ULong || builtin == Builtin::ULongLong || builtin == Builtin::Char8 || builtin == Builtin::Char16 ||
                                         builtin == Builtin::Char32);
            if (is != Is::Integer || (!plain_unsigned && canonical_type(s, given.type).kind == TypeKind::Enum)) return reject(s, tok, name);
            if (builtin == Builtin::Char || builtin == Builtin::SChar || builtin == Builtin::Short || builtin == Builtin::Int || builtin == Builtin::Long || builtin == Builtin::LongLong ||
                builtin == Builtin::Int128 || builtin == Builtin::BitInt) reject(s, tok, name);
            return;
        }
        case Takes::IntExactly:
            if (is != Is::Integer || builtin == Builtin::UInt || builtin == Builtin::Long || builtin == Builtin::ULong || builtin == Builtin::LongLong || builtin == Builtin::ULongLong || builtin == Builtin::Int128 || builtin == Builtin::UInt128 || builtin == Builtin::BitInt || builtin == Builtin::UBitInt) reject(s, tok, name);
            return;
        case Takes::Result: {
            const Type& pointer = canonical_type(s, given.type);
            if (pointer.kind != TypeKind::Pointer && pointer.kind != TypeKind::Array) return reject(s, tok, name);
            Builtin of = Builtin::Void;
            const Is to = kind_of(s, pointer.a, &of);
            if (to == Is::Unknown) return;
            if (to != Is::Integer || (canonical(s, pointer.a) & kQualConst)) reject(s, tok, name);
            return;
        }
        case Takes::Constant: case Takes::Alignment: {
            if (is != Is::Integer || plainly_a_variable(s, node, 0)) return reject(s, tok, name);
            if (!eval_node(s, node, t->env, &value, &why) || value.object != 0) return;
            const bool negative = !value.is_unsigned && value_signed(value) < 0;
            if (negative || value.bits < want.low || value.bits > want.high) return reject(s, tok, name);
            if (want.takes == Takes::Alignment && (value.bits & (value.bits - 1)) != 0) reject(s, tok, name);
            return;
        }
        case Takes::Probability: {
            if ((is != Is::Integer && is != Is::Floating) || plainly_a_variable(s, node, 0)) return reject(s, tok, name);
            double p = 0;
            if (eval_floating_node(s, node, t->env, &p) && !(p >= 0.0 && p <= 1.0)) reject(s, tok, name);
            return;
        }
    }
}

}  // namespace

// "__builtin_convertvector(x, T)": a vector made of a vector with as many elements. (A "T" that is no vector is told where its type is.)
static void check_convertvector(Typer* t, u32 tok, u32 first_arg, u32 depth) {
    Sema* s = t->s;
    const u32 second = first_arg != 0 ? s->p->nodes.data[first_arg].next : 0;
    if (second == 0) return;
    const QualType from = builtin_argument(t, first_arg, depth + 1).type;
    const QualType to = builtin_type_argument(t, second);
    if (from == 0 || to == 0 || is_unresolved(s, from) || is_unresolved(s, to)) return;
    const Type a = canonical_type(s, from);
    const Type b = canonical_type(s, to);
    if (b.kind != TypeKind::Vector) return;
    u64 from_element = 0, to_element = 0;
    u32 align = 0;
    Why why = Why::None;
    if (a.kind == TypeKind::Vector) {
        if (!sema_size_align(s, a.a, &from_element, &align, &why) || !sema_size_align(s, b.a, &to_element, &align, &why) || from_element == 0 || to_element == 0) return;
        if (a.b / from_element == b.b / to_element) return;
        // (Code written where "long" is 8 bytes counts its lanes so: taken as it is, as before.)
        const QualType lanes[] = {a.a, b.a};
        for (QualType one : lanes) {
            const Type lane = canonical_type(s, one);
            if (lane.kind == TypeKind::Builtin && (lane.builtin == Builtin::Long || lane.builtin == Builtin::ULong)) return;
        }
    }
    reject(s, tok, str_lit("__builtin_convertvector"));
}

// "__annotation(L\"a\", L\"b\")": one wide string literal or more.
static void check_annotation(Typer* t, u32 tok, u32 first_arg) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (first_arg == 0) return reject(s, tok, str_lit("__annotation"));
    for (u32 arg = first_arg; arg != 0; arg = p->nodes.data[arg].next) {
        const Node& n = p->nodes.data[arg];
        QualType type = 0;
        if (n.kind == NodeKind::String) type = builtin_argument(t, arg, 1).type;
        Builtin of = Builtin::Void;
        if (type != 0 && !is_unresolved(s, type)) {
            const Type& c = canonical_type(s, type);
            const Type element = c.kind == TypeKind::Array || c.kind == TypeKind::Pointer ? canonical_type(s, c.a) : Type{};
            if (element.kind == TypeKind::Builtin) of = element.builtin;
        }
        // ("wchar_t" is "unsigned short" in C.)
        if (n.kind != NodeKind::String || (of != Builtin::WChar && of != Builtin::UShort)) reject(s, n.tok, str_lit("__annotation"));
    }
}

void check_builtin_call(Typer* t, u32 tok, u32 first_arg, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (t->judging || t->in_template || t->body_inst != 0) return;
    const PpToken& token = tok_at(s, tok);
    if (token.kind != Tok::Identifier) return;
    const Str text = ident_text(s, token.ident);
    if (str_eq(text, str_lit("__annotation"))) return check_annotation(t, tok, first_arg);
    if (str_eq(text, str_lit("__builtin_convertvector"))) return check_convertvector(t, tok, first_arg, depth);
    if (text.len <= 10 || std::memcmp(text.data, "__builtin_", 10) != 0) return;
    const Str rest = Str{text.data + 10, text.len - 10};
    const Row* row = nullptr;
    for (const Row& one : kRows) {
        if (one.name[0] == rest.data[0] && str_eq(rest, str_from_cstr(one.name))) {
            row = &one;
            break;
        }
    }
    if (row == nullptr) return;
    u32 args[kMaxChecked] = {};
    u32 count = 0;
    for (u32 arg = first_arg; arg != 0; arg = p->nodes.data[arg].next, ++count) {
        // (How many a pack makes is not known.)
        if (p->nodes.data[arg].kind == NodeKind::Pack) return;
        if (count < kMaxChecked) args[count] = arg;
    }
    if (count < row->least || count > row->most) return reject(s, tok, text);
    for (u32 i = 0; i < count; ++i) check_argument(t, row->args[i], args[i], text, depth);
    if (str_eq(rest, str_lit("call_with_static_chain"))) {
        // (A call that names no member and none of the compiler's own, and a pointer for the chain.)
        const Node& call = p->nodes.data[args[0]];
        const Node* callee = call.kind == NodeKind::Call && call.first != 0 ? &p->nodes.data[call.first] : nullptr;
        bool builtin = false;
        if (callee != nullptr && callee->kind == NodeKind::Name && tok_at(s, callee->tok).kind == Tok::Identifier) {
            const Str called = ident_text(s, tok_at(s, callee->tok).ident);
            builtin = called.len > 10 && std::memcmp(called.data, "__builtin_", 10) == 0;
        }
        const Expr chain = builtin_argument(t, args[1], depth + 1);
        if (callee == nullptr || callee->kind == NodeKind::Member || builtin) reject(s, tok, text);
        // (A function or an array becomes a pointer.)
        const TypeKind given = chain.type != 0 && !is_unresolved(s, chain.type) ? canonical_type(s, chain.type).kind : TypeKind::None;
        if (given == TypeKind::Builtin || given == TypeKind::Record || given == TypeKind::Enum) reject(s, tok, text);
    }
    if (str_eq(rest, str_lit("va_start")) || str_eq(rest, str_lit("ms_va_start"))) {
        // Only in a function that takes more arguments than it names. (A lambda's own "..." is not looked for.)
        if (t->function == 0 || t->lambda_count != 0) return;
        const QualType type = decl_type(s, t->function, 0);
        if (type == 0 || is_unresolved(s, type)) return;
        const Type& function = canonical_type(s, type);
        if (function.kind == TypeKind::Function && !(function.flags & kTypeVariadic)) reject(s, tok, text);
    }
    // (One of the two is a floating-point number.)
    if (row->args[0].takes == Takes::Arithmetic && count == 2) {
        Builtin builtin = Builtin::Void;
        const Is a = kind_of(s, builtin_argument(t, args[0], depth + 1).type, &builtin);
        const Is b = kind_of(s, builtin_argument(t, args[1], depth + 1).type, &builtin);
        if (a == Is::Integer && b == Is::Integer) reject(s, tok, text);
    }
}

}  // namespace uc
