// Microsoft C++ name mangling for x64, as cl.exe and clang-cl write the names of functions and
// variables in object files: "?f@S@N@@QEBAHH@Z" for "int N::S::f(int) const".
//
// A name is "?", the entity's own name, the names of what it is inside from the innermost out,
// "@", and then what it is: for a function its kind, calling convention, return type and
// parameter types; for a variable its storage and type. A name or a parameter type written
// before is written again as one digit, its place among the first ten.
//
// What is mangled so far: functions and variables, the members of class templates'
// specializations and function templates' specializations, with built-in types, pointers,
// references, classes, enums, pointers to functions and to arrays. Anything else (a variable
// template, a member pointer, anything inside a function) is not mangled: sema_mangle says so,
// and nothing is guessed.
#include "sema/sema_internal.h"

#include <cstdio>
#include <cstring>

namespace uc {

namespace {

struct Mangler {
    Sema* s;
    Arena* out;
    Str names[10];       // the names written so far, for back-references
    u32 name_count;
    QualType types[10];  // the parameter types written so far that take more than one character
    u32 type_count;
    u32 inst;            // the instance the declaration being named is a member of, or 0
    bool auto_value;     // the template argument being written is for a parameter declared "auto"
};

void put(Mangler* m, char c) { *static_cast<char*>(arena_push(m->out, 1, 1)) = c; }

void put(Mangler* m, Str text) {
    if (text.len != 0) std::memcpy(arena_push(m->out, text.len, 1), text.data, text.len);
}

// A name: the digit of its earlier mention, or the name and "@".
void put_name(Mangler* m, Str name) {
    for (u32 i = 0; i < m->name_count; ++i) {
        if (str_eq(m->names[i], name)) {
            put(m, static_cast<char>('0' + i));
            return;
        }
    }
    if (m->name_count < 10) m->names[m->name_count++] = name;
    put(m, name);
    put(m, '@');
}

bool put_template_name(Mangler* m, u32 name, u32 inst, bool is_function);

// The name clang gives a class with no name that a declaration after it is declared with,
// "struct { ... } ParallelSetup;" in a class: "<unnamed-type-ParallelSetup>". Empty if there
// is none.
Str unnamed_type_name(Sema* s, u32 cls) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[cls];
    if (d.name != 0 || d.kind != DeclKind::Class || (d.flags & (kDeclTemplated | kDeclTypedefName))) return Str{};
    // (A class's member only: one in a namespace has no linkage, nor what is declared with it,
    // which are this file's alone, internal, as is not followed here. One in a function,
    // "struct { ... } DetermineContent;", is named by its variable too: put_local_home says where.)
    bool local = (d.flags & kDeclLocal) != 0 && p->scopes.data[d.scope].kind != ScopeKind::Class;
    if (p->scopes.data[d.scope].kind != ScopeKind::Class && !local) return Str{};
    QualType own = canonical(s, type_record(s, cls, 0)) & ~kQualMask;
    for (u32 x = d.next, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].next, ++steps) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != DeclKind::Field && xd.kind != DeclKind::Var) continue;
        if (xd.name == 0 || xd.name >= kNameSpecial) continue;
        QualType type = decl_type(s, x, 0);
        if (type == 0 || is_unresolved(s, type)) continue;
        // (Of it, or an array of it or a pointer to it: "struct { ... } Table[4];".)
        Type tc = canonical_type(s, type);
        while (tc.kind == TypeKind::Array || tc.kind == TypeKind::Pointer) tc = canonical_type(s, tc.a);
        if (tc.kind != TypeKind::Record || (canonical(s, type_record(s, tc.a, tc.d)) & ~kQualMask) != own) continue;
        Str var = ident_text(s, xd.name);
        u64 length = 14 + var.len + 1;
        char* text = static_cast<char*>(arena_push(&s->arena, length, 1));
        std::memcpy(text, "<unnamed-type-", 14);
        std::memcpy(text + 14, var.data, var.len);
        text[14 + var.len] = '>';
        return Str{text, length};
    }
    if (local) return Str{};
    // An anonymous union or struct, "union { struct { ... } Video; };": "<unnamed-type-$S" and
    // which of the class's anonymous ones it is, from 1. (Clang counts them in the order it
    // names them, through the file: the same where they are the first named, and such a
    // name is used only in this file's functions that are inline.)
    u32 owner = p->scopes.data[d.scope].owner;
    u32 number = 0;
    for (u32 x = owner != 0 ? p->decls.data[owner].first_child : 0; x != 0; x = p->decls.data[x].next) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != DeclKind::Class || xd.name != 0 || (xd.flags & kDeclTypedefName)) continue;
        bool declared = false;
        for (u32 y = xd.next, steps = 0; y != 0 && steps < 64 && !declared; y = p->decls.data[y].next, ++steps) {
            const Decl& yd = p->decls.data[y];
            if (yd.kind != DeclKind::Field || yd.name == 0) continue;
            QualType type = decl_type(s, y, 0);
            if (type == 0 || is_unresolved(s, type)) continue;
            Type tc = canonical_type(s, type);
            while (tc.kind == TypeKind::Array || tc.kind == TypeKind::Pointer) tc = canonical_type(s, tc.a);
            declared = tc.kind == TypeKind::Record && (canonical(s, type_record(s, tc.a, tc.d)) & ~kQualMask) == (canonical(s, type_record(s, x, 0)) & ~kQualMask);
        }
        if (declared) continue;
        ++number;
        if (x == cls) break;
    }
    if (number == 0) return Str{};
    char* text = static_cast<char*>(arena_push(&s->arena, 32, 1));
    int len = std::snprintf(text, 32, "<unnamed-type-$S%u>", number);
    return Str{text, static_cast<u64>(len)};
}

// The names of scope `sc` and those around it, innermost first, and the "@" that ends them.
// `inst` is the instance they are read in: a class template among the scopes is then the
// specialization that instance is of, named with its arguments. False for anything inside a
// function, an unnamed namespace, or a template that `inst` has no arguments for.
bool put_local_home(Mangler* m, u32 cls, u32 inst);

bool put_scopes(Mangler* m, u32 sc, u32 inst) {
    Sema* s = m->s;
    const Parser* p = s->p;
    for (u32 steps = 0; sc != 0 && p->scopes.data[sc].parent != 0; ++steps) {
        const Scope& scope = p->scopes.data[sc];
        if (steps > 64 || scope.owner == 0) return false;
        if (scope.kind != ScopeKind::Namespace && scope.kind != ScopeKind::Class) return false;
        const Decl& owner = p->decls.data[scope.owner];
        if (owner.name == kNameAnonNamespace && scope.kind == ScopeKind::Namespace) {
            // An unnamed namespace: "?A0x" and eight digits that tell this translation unit's
            // from another's, here from the name of its file. (clang's digits are another
            // hash of that name; nothing outside the translation unit can name what is inside,
            // so no two compilers need agree.)
            Str file = p->pp != nullptr ? p->pp->options.main_file : Str{};
            u32 digits = static_cast<u32>(hash_str(file));
            put(m, str_lit("?A0x"));
            for (u32 i = 0; i < 8; ++i) put(m, "0123456789ABCDEF"[(digits >> (28 - 4 * i)) & 15]);
            put(m, '@');
            sc = owner.scope;
            continue;
        }
        if (owner.name == 0 && scope.kind == ScopeKind::Class) {
            // A class with no name, named by what is declared with it.
            Str unnamed = unnamed_type_name(s, scope.owner);
            if (unnamed.len == 0) return false;
            put_name(m, unnamed);
            if ((owner.flags & kDeclLocal) && p->scopes.data[owner.scope].kind != ScopeKind::Class) {
                // (Declared in a function: the function's name ends the scopes.)
                if (!put_local_home(m, tag_key(s, scope.owner), inst)) return false;
                put(m, '@');
                return true;
            }
            sc = owner.scope;
            continue;
        }
        if (owner.name == 0 || owner.name >= kNameSpecial) return false;
        if (scope.kind == ScopeKind::Class && (owner.flags & kDeclLocal) && p->scopes.data[owner.scope].kind != ScopeKind::Class) {
            // A class declared in a function: its name, then the function's, which ends the scopes.
            put_name(m, ident_text(s, owner.name));
            if (!put_local_home(m, tag_key(s, scope.owner), inst)) return false;
            put(m, '@');
            return true;
        }
        if (scope.kind == ScopeKind::Class && (owner.flags & (kDeclTemplated | kDeclSpecialization))) {
            // The specialization: the instance, among `inst` and those around it, this class
            // is the pattern of.
            u32 cls_inst = 0;
            for (u32 i = inst; i != 0 && cls_inst == 0; i = s->insts.data[i].parent) {
                if (s->insts.data[i].pattern == scope.owner) cls_inst = i;
            }
            if (cls_inst == 0) return false;
            const Inst& in = s->insts.data[cls_inst];
            if (in.tmpl == 0 || p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate || in.arg_count == 0) return false;
            if (!put_template_name(m, owner.name, cls_inst, false)) return false;
            inst = in.parent;
        } else {
            put_name(m, ident_text(s, owner.name));
        }
        sc = owner.scope;
    }
    put(m, '@');
    return true;
}

// The names of what `decl` is declared inside.
bool put_scope(Mangler* m, u32 decl, u32 inst) { return put_scopes(m, m->s->p->decls.data[decl].scope, inst); }

// 1 to 10 are the digits 0 to 9; other numbers are hexadecimal in the letters A to P, then
// "@". A negative one has "?" before it.
void put_number(Mangler* m, i64 value) {
    u64 n = static_cast<u64>(value);
    if (value < 0) {
        put(m, '?');
        n = 0 - n;
    }
    if (n >= 1 && n <= 10) {
        put(m, static_cast<char>('0' + (n - 1)));
        return;
    }
    char digits[16] = {};
    u32 count = 0;
    for (; n != 0; n >>= 4) digits[count++] = static_cast<char>('A' + (n & 15));
    if (count == 0) digits[count++] = 'A';  // zero
    while (count != 0) put(m, digits[--count]);
    put(m, '@');
}

const char* builtin_code(Builtin b) {
    switch (b) {
        case Builtin::Void: return "X";
        case Builtin::Bool: return "_N";
        case Builtin::Char: return "D";
        case Builtin::SChar: return "C";
        case Builtin::UChar: return "E";
        case Builtin::WChar: return "_W";
        case Builtin::Char8: return "_Q";
        case Builtin::Char16: return "_S";
        case Builtin::Char32: return "_U";
        case Builtin::Short: return "F";
        case Builtin::UShort: return "G";
        case Builtin::Int: return "H";
        case Builtin::UInt: return "I";
        case Builtin::Long: return "J";
        case Builtin::ULong: return "K";
        case Builtin::LongLong: return "_J";
        case Builtin::ULongLong: return "_K";
        case Builtin::Float: return "M";
        case Builtin::Double: return "N";
        case Builtin::LongDouble: return "O";
        case Builtin::NullPtr: return "$$T";
        default: return nullptr;
    }
}

// "A" for no qualifiers, "B" const, "C" volatile, "D" both.
char qualifier_code(u32 quals) { return static_cast<char>('A' + ((quals & kQualConst) ? 1 : 0) + ((quals & kQualVolatile) ? 2 : 0)); }

bool put_type(Mangler* m, QualType type, bool is_parameter);
bool put_function(Mangler* m, const Type& ft, bool special, u32 fn = 0, bool templated = false);
bool mangle_function(Mangler* m, u32 fn);
bool put_array_of_arrays(Mangler* m, QualType q);
bool scope_of_local(const Parser* p, u32 node, u32 var, u32 current, u32* opened, u32* found, u32 depth);

// How many lambdas are written in the tree at `node` before the one at `lambda`, itself
// counted: *count is that when it is found. With `own`, not those inside another lambda,
// which are numbered in its body (nor the one at `lambda` if it is inside one).
bool lambda_ordinal(const Parser* p, u32 node, u32 lambda, u32* count, u32 depth, bool own = false) {
    if (depth > 256) return false;
    for (u32 at = node; at != 0; at = p->nodes.data[at].next) {
        if (p->nodes.data[at].kind == NodeKind::Lambda) ++*count;
        if (at == lambda) return true;
        if (p->nodes.data[at].kind == NodeKind::Lambda) {
            // (Its parameters' default arguments, "[](F x, TFunctionRef<...> Filter = [](...) {...})",
            // are written where the lambda is, not in its body.)
            const Node& ln = p->nodes.data[at];
            u32 param = ln.ref;
            for (u32 i = 0; i < ln.op && param != 0; ++i, param = p->decls.data[param].next) {
                if (p->decls.data[param].kind == DeclKind::Param && p->decls.data[param].init != 0 &&
                    lambda_ordinal(p, p->decls.data[param].init, lambda, count, depth + 1, own)) {
                    return true;
                }
            }
        }
        if (own && p->nodes.data[at].kind == NodeKind::Lambda) {
            if (depth == 0) break;
            continue;
        }
        if (p->nodes.data[at].kind == NodeKind::DeclStmt) {
            // The initializers of the variables a statement declares.
            const Node& n = p->nodes.data[at];
            for (u32 decl = n.ref; decl < n.extra; ++decl) {
                const Decl& d = p->decls.data[decl];
                if ((d.kind == DeclKind::Var || d.kind == DeclKind::Decomposition) && d.parent == n.last && d.init != 0 && lambda_ordinal(p, d.init, lambda, count, depth + 1, own)) return true;
            }
        }
        if (p->nodes.data[at].first != 0 && lambda_ordinal(p, p->nodes.data[at].first, lambda, count, depth + 1, own)) return true;
        if (depth == 0) break;  // (the tree at `node`, not what follows it)
    }
    return false;
}

// The innermost lambda in the tree at `node` whose body the lambda at `lambda` is written in:
// *around is that, if `lambda` is found (0 if it is in none). `outer` is the one being looked in.
bool lambda_around(const Parser* p, u32 node, u32 lambda, u32 outer, u32* around, u32 depth) {
    if (depth > 256) return false;
    for (u32 at = node; at != 0; at = p->nodes.data[at].next) {
        if (at == lambda) {
            *around = outer;
            return true;
        }
        const Node& n = p->nodes.data[at];
        if (n.kind == NodeKind::Lambda) {
            // (A lambda in its parameters' default arguments is around it, not in it.)
            u32 param = n.ref;
            for (u32 i = 0; i < n.op && param != 0; ++i, param = p->decls.data[param].next) {
                if (p->decls.data[param].kind == DeclKind::Param && p->decls.data[param].init != 0 &&
                    lambda_around(p, p->decls.data[param].init, lambda, outer, around, depth + 1)) {
                    return true;
                }
            }
            if (n.last != 0 && lambda_around(p, n.last, lambda, at, around, depth + 1)) return true;
        } else {
            if (n.kind == NodeKind::DeclStmt) {
                for (u32 decl = n.ref; decl < n.extra; ++decl) {
                    const Decl& d = p->decls.data[decl];
                    if ((d.kind == DeclKind::Var || d.kind == DeclKind::Decomposition) && d.parent == n.last && d.init != 0 &&
                        lambda_around(p, d.init, lambda, outer, around, depth + 1)) {
                        return true;
                    }
                }
            }
            if (n.first != 0 && lambda_around(p, n.first, lambda, outer, around, depth + 1)) return true;
        }
        if (depth == 0) break;
    }
    return false;
}

// One template argument: a type as it is, with "$$C" and its qualifiers before one that has
// them; a value as "$0" and the number. A pack's arguments one after another, "$$V" if it has
// none (an empty pack of values, "$S", is written by the caller, which knows the parameter).
// An object of a class given as a template argument, from its slots in Sema::const_cells,
// as clang writes it: "2", the class, each base and member in turn, "@" ("$2UV@@H02@@" for
// "V{3}"). A member of a scalar type has its type before "0" and the number; an element of an
// array does not, and has "@" after it ("3D0GB@@0A@@@" for char[2] "a"). False for what this
// does not write: a union, a pointer, a floating-point number, a bit-field.
bool put_object_value(Mangler* m, QualType type, const Value* slots, u32 length, u32* at, bool with_type, u32 depth) {
    Sema* s = m->s;
    if (depth > 16) return false;
    const Type c = canonical_type(s, type);
    switch (c.kind) {
        case TypeKind::Builtin:
        case TypeKind::Enum: {
            if (*at >= length) return false;
            const Value v = slots[(*at)++];
            if (v.object != 0) return false;
            bool is_bool = c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool;
            if (c.kind == TypeKind::Builtin && !is_bool && !builtin_is_integer(c.builtin)) return false;
            if (with_type && !put_type(m, canonical(s, type) & ~kQualMask, false)) return false;
            put(m, '0');
            if (is_bool) {
                put_number(m, v.bits != 0 ? 1 : 0);
            } else if (v.is_unsigned || v.width == 64) {
                if (v.is_unsigned && (v.bits >> 63) != 0) return false;
                put_number(m, static_cast<i64>(v.bits));
            } else {
                put_number(m, value_signed(v));
            }
            return true;
        }
        case TypeKind::Array: {
            if (c.flags & kTypeIncomplete) return false;
            put(m, '3');
            if (!put_type(m, canonical(s, c.a) & ~kQualMask, false)) return false;
            for (u32 i = 0; i < c.b; ++i) {
                if (!put_object_value(m, c.a, slots, length, at, false, depth + 1)) return false;
                put(m, '@');
            }
            put(m, '@');
            return true;
        }
        case TypeKind::Record: {
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
            if (layout == nullptr || layout->vbase_count != 0 || (layout->flags & (kLayoutPolymorphic | kLayoutVbptr | kLayoutUnion))) return false;
            put(m, '2');
            if (!put_type(m, canonical(s, type) & ~kQualMask, false)) return false;
            for (u32 i = 0; i < layout->base_count; ++i) {
                const BasePlace b = s->bases.data[layout->first_base + i];
                if (!put_object_value(m, type_record(s, b.decl, b.inst), slots, length, at, true, depth + 1)) return false;
            }
            if (layout->field_count == 0 && layout->base_count == 0) ++*at;  // (an empty class's one slot)
            for (u32 i = 0; i < layout->field_count; ++i) {
                u32 field = s->field_decls.data[layout->first_field + i];
                if (s->field_offsets.data[layout->first_field + i] % 8 != 0) return false;
                if (!put_object_value(m, decl_type(s, field, layout->inst), slots, length, at, true, depth + 1)) return false;
            }
            put(m, '@');
            return true;
        }
        default: return false;
    }
}

bool put_template_arg(Mangler* m, const TArg& arg, u32 depth) {
    Sema* s = m->s;
    if (depth > 8) return false;
    switch (arg.kind) {
        case ArgKind::Type: {
            if (arg.type == 0 || is_unresolved(s, arg.type)) return false;
            QualType q = canonical(s, arg.type);
            TypeKind kind = type_of(s, q).kind;
            if (kind == TypeKind::Array) {
                // An array: "$$BY", how many bounds it has, each bound, the element, with
                // "$$C" and its qualifiers before one that has them.
                u64 bounds[8] = {};
                u32 count = 0;
                QualType element = q;
                u32 quals = 0;
                for (;;) {
                    const Type ec = type_of(s, element);
                    if (ec.kind != TypeKind::Array) break;
                    // (Only the first bound can be left out: "T[]", written as a bound of 0.)
                    if (count == 8 || ((ec.flags & kTypeIncomplete) && count != 0)) return false;
                    quals |= qt_quals(element);
                    bounds[count++] = (ec.flags & kTypeIncomplete) ? 0 : ec.b;
                    element = canonical(s, ec.a);
                }
                quals |= qt_quals(element);
                put(m, str_lit("$$BY"));
                put_number(m, count);
                for (u32 i = 0; i < count; ++i) put_number(m, static_cast<i64>(bounds[i]));
                if (quals & (kQualConst | kQualVolatile)) {
                    put(m, str_lit("$$C"));
                    put(m, qualifier_code(quals));
                }
                return put_type(m, element & ~kQualMask, false);
            }
            if (kind == TypeKind::Function) {
                // A function type, "TFunctionRef<void (int)>": "$$A6" and the function. One
                // qualified as a member function is ("R" of "R T::*" given "&T::f" of a const f),
                // as clang writes it: "$$A8@@E", the qualifiers' letter and the function.
                const Type fc = type_of(s, q);
                if (fc.flags & (kTypeRefLValue | kTypeRefRValue)) return false;
                if (fc.flags & (kTypeConst | kTypeVolatile)) {
                    put(m, str_lit("$$A8@@E"));
                    put(m, static_cast<char>('A' + ((fc.flags & kTypeConst) ? 1 : 0) + ((fc.flags & kTypeVolatile) ? 2 : 0)));
                } else {
                    put(m, str_lit("$$A6"));
                }
                return put_function(m, fc, false, 0);
            }
            bool pointer = kind == TypeKind::Pointer || kind == TypeKind::LValueRef || kind == TypeKind::RValueRef;
            if (!pointer && (qt_quals(q) & (kQualConst | kQualVolatile))) {
                put(m, str_lit("$$C"));
                put(m, qualifier_code(qt_quals(q)));
            }
            return put_type(m, pointer ? q : q & ~kQualMask, false);
        }
        case ArgKind::Value: {
            // (A literal given for a parameter of a function template has no type here: an
            // integer.)
            const Type vt = arg.type != 0 ? canonical_type(s, arg.type) : Type{};
            if (arg.reserved == kArgMember) {
                // A pointer to a data member of a class with no virtual base: "$0" and its offset
                // (for a parameter declared "auto", "$M", the type, then "0" and the offset).
                if (m->auto_value) {
                    put(m, str_lit("$M"));
                    if (!put_type(m, canonical(s, arg.type), false)) return false;
                    put(m, '0');
                } else {
                    put(m, str_lit("$0"));
                }
                put_number(m, static_cast<i64>(arg.value));
                return true;
            }
            if (arg.reserved == kArgFunction) {
                // A function's address: "$1" and the function's whole name. For a parameter
                // declared "auto", "$M" and the type it turned out to have come first.
                if (m->auto_value) {
                    put(m, str_lit("$M"));
                    if (!put_type(m, canonical(s, arg.type), false)) return false;
                    put(m, '1');
                } else {
                    put(m, str_lit("$1"));
                }
                u32 fn = static_cast<u32>(arg.value);
                u32 fn_inst = static_cast<u32>(arg.value >> 32);
                const Decl& fd = s->p->decls.data[fn];
                if (vt.kind == TypeKind::MemberPointer && fd.kind == DeclKind::Function && s->p->scopes.data[fd.scope].kind == ScopeKind::Class) {
                    // (A virtual member function's: the function that calls what the object's
                    // table has at its slot, "??_9C@@$B", the slot's place in the table, "AA".)
                    bool outside = false;
                    u32 owner_instance = owner_inst(s, fn, fn_inst, &outside);
                    bool unknown = false;
                    bool is_virtual = !outside && (function_facts(s, fn, owner_instance, &unknown) & kFactVirtual) != 0;
                    if (is_virtual || unknown) {
                        u64 table = 0;
                        u32 slot = 0;
                        u32 owner = s->p->scopes.data[fd.scope].owner;
                        if (unknown || !sema_vtable_place(s, member_declaration(s, fn, owner_instance), owner_instance, &table, &slot) || table != 0) return false;
                        put(m, str_lit("??_9"));
                        if (!sema_mangle_class(s, type_record(s, tag_key(s, owner), owner_instance), m->out)) return false;
                        put(m, str_lit("$B"));
                        put_number(m, static_cast<i64>(slot) * 8);
                        put(m, str_lit("AA"));
                        return true;
                    }
                }
                u32 around = m->inst;
                m->inst = fn_inst;
                bool ok = mangle_function(m, fn);
                m->inst = around;
                return ok;
            }
            if (m->auto_value && (vt.kind == TypeKind::Builtin || vt.kind == TypeKind::Enum || arg.type == 0) &&
                !(vt.kind == TypeKind::Builtin && (vt.builtin == Builtin::NullPtr || vt.builtin == Builtin::Float || vt.builtin == Builtin::Double))) {
                // A number for a parameter declared "auto": "$M", its type, "0" and the number.
                put(m, str_lit("$M"));
                if (arg.type == 0) {
                    put(m, arg.reserved2 == 2 ? str_lit("I") : arg.reserved2 == 3 ? str_lit("_J") : arg.reserved2 == 4 ? str_lit("_K") : str_lit("H"));
                } else if (!put_type(m, canonical(s, arg.type) & ~kQualMask, false)) {
                    return false;
                }
                put(m, '0');
                put_number(m, static_cast<i64>(arg.value));
                return true;
            }
            if (arg.reserved == kArgObject && vt.kind == TypeKind::Record) {
                // An object of a class: "$" and its value.
                u32 length = 0;
                const Value* slots = constant_object_slots(s, static_cast<u32>(arg.value), &length);
                if (slots == nullptr) return false;
                u32 at = 0;
                put(m, '$');
                return put_object_value(m, arg.type, slots, length, &at, true, 0);
            }
            if ((vt.kind == TypeKind::Pointer && arg.value == 0) || (vt.kind == TypeKind::Builtin && vt.builtin == Builtin::NullPtr && !m->auto_value)) {
                // A null pointer, as "std::enable_if_t<...>* = nullptr" is given, or the
                // std::nullptr_t one is ("enable_if_t<..., std::nullptr_t> = nullptr"): zero.
                put(m, str_lit("$0A@"));
                return true;
            }
            if (arg.type != 0 && vt.kind != TypeKind::Builtin && vt.kind != TypeKind::Enum) return false;
            if (vt.kind == TypeKind::Builtin && (vt.builtin == Builtin::NullPtr || vt.builtin == Builtin::Float || vt.builtin == Builtin::Double)) return false;
            put(m, str_lit("$0"));
            put_number(m, static_cast<i64>(arg.value));
            return true;
        }
        case ArgKind::Pack: {
            u32 first = static_cast<u32>(arg.value >> 32);
            u32 count = static_cast<u32>(arg.value);
            if (count == 0) put(m, str_lit("$$V"));
            for (u32 i = 0; i < count; ++i) {
                if (!put_template_arg(m, s->targs.data[first + i], depth + 1)) return false;
            }
            return true;
        }
        case ArgKind::Template: {
            // A class template as the argument of a template template parameter: written as
            // its class would be, its name with no arguments ("UTLinkedListIterator@@").
            const Parser* p = s->p;
            u32 tmpl = static_cast<u32>(arg.value);
            u32 around = static_cast<u32>(arg.value >> 32);
            const Decl& td = p->decls.data[tmpl];
            if (td.kind == DeclKind::AliasTemplate && td.name != 0 && td.name < kNameSpecial) {
                // An alias template: "$$Y" and its name ("TSceneUniformBufferMemberRegistration"
                // given to TExtensibleUniformBuffer), as clang writes it.
                put(m, str_lit("$$Y"));
                put_name(m, ident_text(s, td.name));
                return put_scope(m, tmpl, around);
            }
            if (td.kind != DeclKind::ClassTemplate || td.target == 0 || td.name == 0 || td.name >= kNameSpecial) return false;
            const char* key = sema_class_keyword(s, td.target);
            put(m, key[0] == 'u' ? 'T' : key[0] == 'c' ? 'V' : 'U');
            put_name(m, ident_text(s, td.name));
            return put_scope(m, tmpl, around);
        }
        default: return false;
    }
}

const char* operator_code(u32 name);

// The name of a template's specialization: "?$", the template's name, its arguments, "@". The
// names and types inside it are numbered apart from those around it. A class template's is
// then one name there, written by its place if it comes again; a function template's is not.
bool put_template_name(Mangler* m, u32 name, u32 inst, bool is_function) {
    Sema* s = m->s;
    const Inst in = s->insts.data[inst];
    Mangler outer = *m;
    u64 start = m->out->pos;
    m->name_count = 0;
    m->type_count = 0;
    put(m, str_lit("?$"));
    bool ok = true;
    if (name != 0 && name < kNameSpecial) {
        put_name(m, ident_text(s, name));
    } else {
        const char* code = operator_code(name);
        ok = code != nullptr;
        if (ok) {
            put(m, '?');
            put(m, str_from_cstr(code));
        }
    }
    // A function template's arguments are those of its own parameters. (A variable
    // template's are its own too where a partial specialization is chosen, which binds others.)
    bool own = is_function && !(in.tmpl != 0 && s->p->decls.data[in.tmpl].kind == DeclKind::VarTemplate);
    u32 first = own ? in.first_bind : in.first_arg;
    u32 count = own ? in.bind_count : in.arg_count;
    // (Its parameters, in order: an argument is written by how its parameter is declared.)
    u32 param = in.tmpl != 0 ? s->p->decls.data[in.tmpl].first_child : 0;
    for (u32 i = 0; i < count && ok; ++i) {
        for (;;) {
            DeclKind kind = param != 0 ? s->p->decls.data[param].kind : DeclKind::TemplateTypeParam;
            if (param == 0 || kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam) break;
            param = s->p->decls.data[param].next;
        }
        m->auto_value = false;
        if (param != 0 && s->p->decls.data[param].kind == DeclKind::TemplateValueParam) {
            const DeclSyntax* sx = syntax_or_null(s, param);
            for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end && !m->auto_value; ++tok) m->auto_value = kw_at(s, tok) == Kw::auto_;
        }
        const TArg& arg = s->targs.data[first + i];
        if (arg.kind == ArgKind::Pack && static_cast<u32>(arg.value) == 0 && param != 0 && s->p->decls.data[param].kind == DeclKind::TemplateValueParam) {
            // An empty pack of values is "$S" ("$$V" is one of types or templates).
            put(m, str_lit("$S"));
        } else {
            ok = put_template_arg(m, arg, 0);
        }
        if (param != 0) param = s->p->decls.data[param].next;
    }
    m->auto_value = outer.auto_value;
    put(m, '@');
    std::memcpy(static_cast<void*>(m->names), outer.names, sizeof(outer.names));
    std::memcpy(static_cast<void*>(m->types), outer.types, sizeof(outer.types));
    m->name_count = outer.name_count;
    m->type_count = outer.type_count;
    if (!ok) return false;
    if (is_function) return true;
    Str whole = Str{reinterpret_cast<const char*>(m->out->base) + start, m->out->pos - start};
    for (u32 i = 0; i < m->name_count; ++i) {
        if (str_eq(m->names[i], whole)) {
            m->out->pos = start;
            put(m, static_cast<char>('0' + i));
            return true;
        }
    }
    if (m->name_count < 10) m->names[m->name_count++] = whole;
    return true;
}

// A result deduced from the function's body, as it is written: "auto" or "decltype(auto)", its
// qualifiers, and what the declarator puts around it ("const auto& f()", "auto* f()"). The
// function's type holds the deduced result only, so this is read from the words.
struct WrittenResult {
    u32 placeholder;  // 0: not deduced; 1: "auto"; 2: "decltype(auto)"
    u32 quals;        // of the placeholder
    u32 op_count;
    Tok ops[4];       // the declarator's "*", "&" and "&&", innermost first
    u32 op_quals[4];  // a pointer's own qualifiers ("* const")
};
UC_ASSERT_PLAIN_DATA(WrittenResult);

static WrittenResult written_result(Sema* s, u32 fn) {
    WrittenResult w = {};
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return w;
    u32 placeholder = 0;
    u32 quals = 0;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        Kw k = kw_at(s, tok);
        if (k == Kw::const_) quals |= kQualConst;
        if (k == Kw::volatile_) quals |= kQualVolatile;
        if (k == Kw::decltype_ && tok + 3 < sx->spec_end && tok_is(s, tok + 1, Tok::LParen) && kw_at(s, tok + 2) == Kw::auto_ &&
            tok_is(s, tok + 3, Tok::RParen)) {
            placeholder = 2;
            tok += 3;
        } else if (k == Kw::auto_) {
            placeholder = 1;
        } else if (tok_is(s, tok, Tok::LParen) || tok_is(s, tok, Tok::Less)) {
            return w;  // inside something else: not a placeholder result
        }
    }
    if (placeholder == 0) return w;
    // The declarator: operators before the name; and after the parameters, "->" makes the result
    // the one written there instead.
    u32 name_tok = s->p->decls.data[fn].tok;
    u32 depth = 0;
    for (u32 tok = sx->decl_first; tok < sx->decl_end; ++tok) {
        if (tok < name_tok) {
            if (tok_is(s, tok, Tok::Star) || tok_is(s, tok, Tok::Amp) || tok_is(s, tok, Tok::AmpAmp)) {
                if (w.op_count == 4) return WrittenResult{};
                w.ops[w.op_count++] = tok_at(s, tok).kind;
            } else if (kw_at(s, tok) == Kw::const_ && w.op_count != 0) {
                w.op_quals[w.op_count - 1] |= kQualConst;
            }
            continue;
        }
        if (tok_is(s, tok, Tok::LParen)) ++depth;
        if (tok_is(s, tok, Tok::RParen) && depth != 0) --depth;
        if (depth == 0 && tok_is(s, tok, Tok::Arrow)) return WrittenResult{};
    }
    w.placeholder = placeholder;
    w.quals = quals;
    return w;
}

// The written result of a function template's instance: "auto" is "_P" and "decltype(auto)"
// "_T", returned by value written as a class is, with its qualifiers first ("?A_P").
static void put_written_result(Mangler* m, const WrittenResult& w) {
    if (w.op_count == 0) {
        put(m, '?');
        put(m, qualifier_code(w.quals));
    }
    for (u32 i = w.op_count; i-- > 0;) {
        if (w.ops[i] == Tok::Star) {
            put(m, (w.op_quals[i] & kQualConst) && i + 1 < w.op_count ? 'Q' : 'P');
        } else if (w.ops[i] == Tok::Amp) {
            put(m, 'A');
        } else {
            put(m, '$');
            put(m, '$');
            put(m, 'Q');
        }
        put(m, 'E');
        put(m, qualifier_code(i == 0 ? w.quals : w.op_quals[i - 1]));
    }
    put(m, '_');
    put(m, w.placeholder == 1 ? 'P' : 'T');
}

// A function type after "P6" or the function's kind: calling convention, return type, the
// parameters and "Z". `special` for a constructor or destructor, which returns nothing: "@".
// `fn` is the declaration, where there is one: a parameter that is a pointer keeps the
// qualifiers it is declared with ("T* const p" is "Q"), which the function's type does not hold.
bool put_function(Mangler* m, const Type& ft, bool special, u32 fn, bool templated) {
    Sema* s = m->s;
    put(m, 'A');  // __cdecl, the only convention on x64
    WrittenResult deduced = fn != 0 && !special ? written_result(s, fn) : WrittenResult{};
    if (special || (deduced.placeholder != 0 && !templated)) {
        // (A function whose result is deduced, "auto f()", and is not a template's: "@" too.)
        put(m, '@');
    } else if (deduced.placeholder != 0) {
        put_written_result(m, deduced);
    } else {
        QualType result = canonical(s, ft.a);
        const Type rc = type_of(s, result);
        // A class or an enum returned by value is written with its qualifiers before it.
        // So is any other type returned with qualifiers: "const int f()" is "?BH".
        // (A const pointer says so in its own letter, "void const* const f()" is "QEBX"; and
        // "const void f()" is void's "X" alone.)
        bool own_letter = rc.kind == TypeKind::Pointer || (rc.kind == TypeKind::Builtin && rc.builtin == Builtin::Void);
        if (rc.kind == TypeKind::Record || rc.kind == TypeKind::Enum || rc.kind == TypeKind::Vector ||
            (!own_letter && (qt_quals(result) & (kQualConst | kQualVolatile)) != 0)) {
            put(m, '?');
            put(m, qualifier_code(qt_quals(result)));
        }
        if (!put_type(m, result, false)) return false;
    }
    if (ft.c == 0 && !(ft.flags & kTypeVariadic)) {
        put(m, 'X');
    } else {
        const Parser* p = s->p;
        u32 declared = fn != 0 ? p->decls.data[fn].first_child : 0;
        for (u32 i = 0; i < ft.c; ++i) {
            // The parameter's own declaration, in order, if the function has them.
            while (declared != 0 && (p->decls.data[declared].kind != DeclKind::Param || p->scopes.data[p->decls.data[declared].scope].owner != fn)) {
                declared = p->decls.data[declared].next;
            }
            u32 own = 0;
            QualType declared_type = 0;  // (the parameter's type as its declaration writes it)
            if (declared != 0) {
                QualType written = decl_type(s, declared, m->inst);
                declared_type = written != 0 && !is_unresolved(s, written) ? written : 0;
                if (written != 0 && !is_unresolved(s, written)) own = qt_quals(canonical(s, written)) & (kQualConst | kQualVolatile | kQualRestrict);
                // "T a[]" is "T* const a" in a name.
                if (written != 0 && !is_unresolved(s, written) && canonical_type(s, written).kind == TypeKind::Array) own |= kQualConst;
                // Its declared type is the pointer already: the brackets after its name say.
                const Decl& pd = p->decls.data[declared];
                // (Or after the parentheses around it, "V(Transform)[3]".)
                u32 after_name = pd.tok + 1;
                if (pd.name != 0 && pd.tok > 0 && tok_is(s, pd.tok - 1, Tok::LParen) && after_name < p->toks.count && tok_is(s, after_name, Tok::RParen)) ++after_name;
                // (Not an attribute's "[[...]]": "const RowHandle* Rows UE_LIFETIMEBOUND".)
                if (pd.name != 0 && after_name < p->toks.count && tok_is(s, after_name, Tok::LSquare) &&
                    !(after_name + 1 < p->toks.count && tok_is(s, after_name + 1, Tok::LSquare))) {
                    own |= kQualConst;
                }
                // "T& __restrict x": a reference's type keeps no qualifier, so the word is
                // looked for where the parameter is declared.
                const DeclSyntax* psx = syntax_or_null(s, declared);
                bool is_ref = written != 0 && !is_unresolved(s, written) &&
                              (canonical_type(s, written).kind == TypeKind::LValueRef || canonical_type(s, written).kind == TypeKind::RValueRef);
                for (u32 tok = psx != nullptr && is_ref ? psx->decl_first : 0; psx != nullptr && is_ref && tok < psx->decl_end; ++tok) {
                    if (kw_at(s, tok) == Kw::restrict_) own |= kQualRestrict;
                }
                declared = p->decls.data[declared].next;
            }
            // A parameter's own qualifiers are dropped, but for a pointer's, which the name
            // keeps ("T* const p" is "Q"); an array is a pointer to its element and a function
            // a pointer to it.
            // (A pointer's or a reference's __restrict stays: it is written after the "E".)
            QualType written_param = s->type_lists.data[ft.b + i];
            QualType listed = canonical(s, written_param);
            QualType param = (listed & ~kQualMask) | (qt_quals(listed) & kQualRestrict);
            // (A function type as written, a pointer to one's, keeps its parameters' own
            // qualifiers, and its name says them: "void (*)(void* const)" is "P6AXQEAX@Z".)
            if (fn == 0) own |= qt_quals(listed) & (kQualConst | kQualVolatile);
            const Type pc = type_of(s, param);
            if (pc.kind == TypeKind::Array) {
                param = canonical(s, type_pointer(s, pc.a));
                own |= kQualConst;
            }
            if (pc.kind == TypeKind::Function) param = canonical(s, type_pointer(s, param));
            // An earlier parameter of the same type is named by its place. The same type as it
            // is declared: "size_t" and "const size_t" are two, though both are written "_K".
            QualType key = param | own;
            bool seen = false;
            for (u32 k = 0; k < m->type_count && !seen; ++k) {
                if (m->types[k] == key) {
                    put(m, static_cast<char>('0' + k));
                    seen = true;
                }
            }
            if (seen) continue;
            u64 before = m->out->pos;
            // (A pointer to a function is given as written, for its parameters' qualifiers.)
            bool to_function = type_of(s, param).kind == TypeKind::Pointer && type_of(s, canonical(s, type_of(s, param).a)).kind == TypeKind::Function;
            QualType given = to_function ? (declared_type != 0 ? declared_type : written_param) | own
                                         : type_of(s, param).kind == TypeKind::Pointer ? key : param | (own & kQualRestrict);
            if (!put_type(m, given, false)) return false;
            if (m->out->pos - before > 1 && m->type_count < 10) m->types[m->type_count++] = key;
        }
        put(m, (ft.flags & kTypeVariadic) ? 'Z' : '@');
    }
    put(m, 'Z');
    return true;
}

// Whether a lambda's call operator is one whose name is followed, where "-> T" is written in it:
// `arrow` (0 for none, or for "-> auto"), and whether it is mutable.
static bool lambda_call_shape(Sema* s, u32 lambda, u32* arrow, bool* is_mutable) {
    u32 limit = s->p->toks.count;
    u32 tok = skip_group(s, s->p->nodes.data[lambda].tok, limit);
    if (tok < limit && tok_is(s, tok, Tok::LParen)) tok = skip_group(s, tok, limit);
    for (u32 steps = 0; tok < limit && steps < 256; ++tok, ++steps) {
        const PpToken& t = tok_at(s, tok);
        if (t.kind == Tok::LBrace) {
            if (*arrow != 0 && kw_at(s, *arrow + 1) == Kw::auto_ && *arrow + 2 == tok) *arrow = 0;
            return true;
        }
        if (kw_of(t) == Kw::mutable_) *is_mutable = true;
        if (t.kind == Tok::Arrow && *arrow == 0) *arrow = tok;
        if (t.kind == Tok::LParen || t.kind == Tok::LSquare) tok = skip_group(s, tok, limit) - 1;
    }
    return false;
}

// The whole name of the call operator of the lambda at `lambda` (not generic), in `inst`:
// "??R<lambda_0>@?0??f@@YAHXZ@" and its type, as clang writes it: "QEBA?A?<auto>@@" (or "QEBA@"
// for a result written; "QEAA" for a mutable one), its parameters, and "Z" ("XZ" for none).
bool put_lambda_call(Mangler* m, u32 lambda, u32 inst) {
    Sema* s = m->s;
    const Parser* p = s->p;
    u32 arrow = 0;
    bool is_mutable = false;
    if (!lambda_call_shape(s, lambda, &arrow, &is_mutable)) return false;
    put(m, str_lit("??R"));
    // (The function's name is numbered apart from what is around it.)
    Mangler outer = *m;
    m->name_count = 0;
    m->type_count = 0;
    u64 at = m->out->pos;
    if (!put_type(m, type_closure(s, lambda, inst), false) || m->out->pos <= at + 1) return false;
    // (The class's name without the "V" that makes it a type.)
    char* text = reinterpret_cast<char*>(m->out->base) + at;
    std::memmove(text, text + 1, m->out->pos - at - 1);
    --m->out->pos;
    // (What it returns, when written, is "@" as clang has it.)
    put(m, is_mutable ? str_lit("QEAA") : str_lit("QEBA"));
    put(m, arrow == 0 ? str_lit("?A?<auto>@@") : str_lit("@"));
    const Node& ln = p->nodes.data[lambda];
    u32 param = ln.ref;
    for (u32 i = 0; i < ln.op; ++i, param = p->decls.data[param].next) {
        QualType type = param != 0 ? decl_type(s, param, inst) : 0;
        if (type == 0 || is_unresolved(s, type)) return false;  // (one "auto": a generic lambda)
        // A type written before, of more than one character, is written by its place.
        QualType key = canonical(s, type);
        bool seen = false;
        for (u32 k = 0; k < m->type_count && !seen; ++k) {
            if (m->types[k] == key) {
                put(m, static_cast<char>('0' + k));
                seen = true;
            }
        }
        if (seen) continue;
        u64 before = m->out->pos;
        if (!put_type(m, key, true)) return false;
        if (m->out->pos - before > 1 && m->type_count < 10) m->types[m->type_count++] = key;
    }
    put(m, ln.op == 0 ? str_lit("XZ") : str_lit("@Z"));
    m->name_count = outer.name_count;
    m->type_count = outer.type_count;
    for (u32 i = 0; i < outer.name_count; ++i) m->names[i] = outer.names[i];
    for (u32 i = 0; i < outer.type_count; ++i) m->types[i] = outer.types[i];
    return true;
}

// What follows the name of a class declared in a function: "?", a number and "?", and the
// function's whole name. `cls` is the class, `inst` the instance it is in.
bool put_local_home(Mangler* m, u32 cls, u32 inst) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[cls];
    u32 sc = d.scope;
    while (sc > 1 && p->scopes.data[sc].kind != ScopeKind::Function) {
        if (p->scopes.data[sc].kind != ScopeKind::Block) return false;  // (in a class in the function, or a lambda)
        sc = p->scopes.data[sc].parent;
    }
    // (A lambda with no parameters has its body in its captures' scope, unmarked.)
    bool captures = sc > 1 && p->scopes.data[sc].owner == 0 && p->lambda_scopes.find(sc) != nullptr;
    if (sc > 1 && (p->scopes.data[sc].reserved == kScopeOfLambda || captures)) {
        // In a lambda's body: its call operator is the function. (The class and the lambda are
        // this file's own.)
        const u32* lambda = p->lambda_scopes.find(sc);
        if (lambda == nullptr) return false;
        u32 number = 0;
        for (u32 x = 1; x <= cls; ++x) {
            const Decl& other = p->decls.data[x];
            if (other.kind != d.kind || other.name != d.name || !(other.flags & kDeclLocal) || (other.kind == DeclKind::Class && tag_key(s, x) != x)) continue;
            u32 at = other.scope;
            while (at > 1 && p->scopes.data[at].kind == ScopeKind::Block) at = p->scopes.data[at].parent;
            if (at == sc) ++number;
        }
        put(m, '?');
        put_number(m, static_cast<i64>(number) + 1);
        put(m, '?');
        return put_lambda_call(m, *lambda, inst);
    }
    u32 function = sc > 1 ? p->scopes.data[sc].owner : 0;
    if (function == 0 || p->decls.data[function].kind != DeclKind::Function || p->decls.data[function].init == 0) return false;
    const Decl& fd = p->decls.data[function];
    const DeclSyntax* fx = syntax_or_null(s, function);
    bool shared = inst != 0 || (fd.flags & kDeclTemplated) != 0 || p->scopes.data[fd.scope].kind == ScopeKind::Class;
    for (u32 tok = fx != nullptr ? fx->spec_first : 0; fx != nullptr && tok < fx->spec_end && !shared; ++tok) {
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::Less || kind == Tok::LParen) break;
        Kw k = kw_at(s, tok);
        shared = k == Kw::inline_ || k == Kw::constexpr_ || k == Kw::forceinline;
    }
    u32 number = 0;
    // (A class with no name in a function no other object file defines, a member function
    // defined outside its class too: which of the function's classes with no name it is, as
    // clang numbers them. In one that is inline or a template's, the number of its scope, as a
    // named one's.)
    if (d.name == 0) {
        bool inline_member = p->scopes.data[fd.scope].kind == ScopeKind::Class && fd.parent == p->scopes.data[fd.scope].owner;
        bool written_inline = false;
        for (u32 tok = fx != nullptr ? fx->spec_first : 0; fx != nullptr && tok < fx->spec_end && !written_inline; ++tok) {
            Tok kind = tok_at(s, tok).kind;
            if (kind == Tok::Less || kind == Tok::LParen) break;
            Kw k = kw_at(s, tok);
            written_inline = k == Kw::inline_ || k == Kw::constexpr_ || k == Kw::forceinline;
        }
        shared = inst != 0 || (fd.flags & kDeclTemplated) || inline_member || written_inline;
    }
    if (shared) {
        u32 opened = 0;
        if (!scope_of_local(p, fd.init, cls, 0, &opened, &number, 0) || number == 0) return false;
    } else {
        for (u32 x = 1; x <= cls; ++x) {
            const Decl& other = p->decls.data[x];
            if (other.kind != d.kind || other.name != d.name || !(other.flags & kDeclLocal) || (other.kind == DeclKind::Class && tag_key(s, x) != x)) continue;
            u32 at = other.scope;
            while (at > 1 && p->scopes.data[at].kind == ScopeKind::Block) at = p->scopes.data[at].parent;
            if (at == sc) ++number;
        }
    }
    put(m, '?');
    put_number(m, static_cast<i64>(number) + 1);
    put(m, '?');
    u32 outer = m->inst;
    m->inst = inst;
    bool ok = mangle_function(m, function);
    m->inst = outer;
    return ok;
}

bool put_type(Mangler* m, QualType type, bool is_parameter) {
    Sema* s = m->s;
    const Parser* p = s->p;
    QualType q = canonical(s, type);
    const Type c = type_of(s, q);
    switch (c.kind) {
        case TypeKind::Builtin: {
            const char* code = builtin_code(c.builtin);
            if (code == nullptr) return false;
            put(m, str_from_cstr(code));
            return true;
        }
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef: {
            QualType pointee = canonical(s, c.a);
            const Type pc = type_of(s, pointee);
            if (c.kind == TypeKind::Pointer) {
                // "P" a pointer, "Q" a const one, "R" volatile, "S" both.
                u32 own = is_parameter ? 0 : qt_quals(q);
                put(m, static_cast<char>('P' + ((own & kQualConst) ? 1 : 0) + ((own & kQualVolatile) ? 2 : 0)));
            } else if (c.kind == TypeKind::LValueRef) {
                put(m, 'A');
            } else {
                put(m, str_lit("$$Q"));
            }
            if (pc.kind == TypeKind::Function) {
                if (pc.flags & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue)) return false;
                put(m, '6');
                // (The function type as written, through typedefs: its parameters' own
                // qualifiers, which the canonical type drops, are in the name.)
                QualType written = type;
                for (u32 steps = 0; steps < 16 && written != 0; ++steps) {
                    const Type wt = type_of(s, written);
                    if (wt.kind == TypeKind::Typedef || wt.kind == TypeKind::Written) {
                        written = wt.kind == TypeKind::Typedef ? wt.b : wt.a;  // (what it names)
                        continue;
                    }
                    written = wt.kind == c.kind ? wt.a : 0;
                    break;
                }
                for (u32 steps = 0; steps < 16 && written != 0; ++steps) {
                    const Type wt = type_of(s, written);
                    if (wt.kind != TypeKind::Typedef && wt.kind != TypeKind::Written) break;
                    written = wt.kind == TypeKind::Typedef ? wt.b : wt.a;
                }
                const Type wf = written != 0 ? type_of(s, written) : Type{};
                return put_function(m, wf.kind == TypeKind::Function && wf.c == pc.c ? wf : pc, false);
            }
            put(m, 'E');  // a 64-bit pointer
            if (qt_quals(q) & kQualRestrict) put(m, 'I');  // __restrict
            if (pc.kind == TypeKind::Array) {
                // An array pointed to: "AY", how many bounds it has, each bound, the element,
                // with "$$C" and its qualifiers before one that has them.
                u64 bounds[8] = {};
                u32 count = 0;
                QualType element = pointee;
                for (;;) {
                    const Type ec = type_of(s, element);
                    if (ec.kind != TypeKind::Array) break;
                    // (Only the first bound can be left out: "T (&)[]", written as a bound of 0.)
                    if (count == 8 || ((ec.flags & kTypeIncomplete) && count != 0)) return false;
                    bounds[count++] = (ec.flags & kTypeIncomplete) ? 0 : ec.b;
                    element = canonical(s, ec.a);
                }
                put(m, str_lit("AY"));
                put_number(m, count);
                for (u32 i = 0; i < count; ++i) put_number(m, static_cast<i64>(bounds[i]));
                if (qt_quals(element) & (kQualConst | kQualVolatile)) {
                    put(m, str_lit("$$C"));
                    put(m, qualifier_code(qt_quals(element)));
                }
                return put_type(m, element & ~kQualMask, false);
            }
            put(m, qualifier_code(qt_quals(pointee)));
            // A pointer pointed to says its own qualifiers again, in its letter.
            return put_type(m, pc.kind == TypeKind::Pointer || pc.kind == TypeKind::MemberPointer ? pointee : pointee & ~kQualMask, false);
        }
        case TypeKind::MemberPointer: {
            // A pointer to a member: "P" (its own qualifiers as a pointer's), then for a
            // function "8", the class, how "this" is qualified and the function; for an
            // object "E", "Q" (or what qualifies the member), the class and the type.
            QualType member = canonical(s, c.a);
            const Type mc = type_of(s, member);
            const Type cls = canonical_type(s, c.b);
            // (Of a lambda's class too: "&F::operator()" of a lambda's F.)
            if (cls.kind != TypeKind::Record && cls.kind != TypeKind::Closure) return false;
            u32 own = is_parameter ? 0 : qt_quals(q);
            put(m, static_cast<char>('P' + ((own & kQualConst) ? 1 : 0) + ((own & kQualVolatile) ? 2 : 0)));
            bool function = mc.kind == TypeKind::Function;
            if (function) {
                if (mc.flags & (kTypeRefLValue | kTypeRefRValue)) return false;
                put(m, '8');
            } else {
                put(m, 'E');
                u32 mq = qt_quals(member);
                put(m, static_cast<char>('Q' + ((mq & kQualConst) ? 1 : 0) + ((mq & kQualVolatile) ? 2 : 0)));
            }
            // (The class as a type is named with a letter for its key first, which is not written here.)
            u64 at = arena_pos(m->out);
            if (!put_type(m, canonical(s, c.b) & ~kQualMask, false)) return false;
            u64 end = arena_pos(m->out);
            if (end <= at) return false;
            char* text = reinterpret_cast<char*>(m->out->base) + at;
            std::memmove(text, text + 1, end - at - 1);
            arena_reset_to(m->out, end - 1);
            if (!function) return put_type(m, member & ~kQualMask, false);
            put(m, 'E');
            put(m, static_cast<char>('A' + ((mc.flags & kTypeConst) ? 1 : 0) + ((mc.flags & kTypeVolatile) ? 2 : 0)));
            return put_function(m, mc, false);
        }
        case TypeKind::Record:
        case TypeKind::Enum: {
            const Decl& d = p->decls.data[c.a];
            // "typedef struct { ... } X;", "typedef enum { ... } E;": it goes by the typedef's name.
            bool by_typedef = d.name == 0 && (d.flags & kDeclTypedefName) != 0 && d.target != 0 && c.d == 0;
            u32 own_name = by_typedef ? d.target : d.name;
            Str unnamed = {};
            if (own_name == 0 && c.kind == TypeKind::Enum && !by_typedef && c.d == 0 && !(d.flags & (kDeclLocal | kDeclTemplated))) {
                // An enum with no name, "enum { INDEX_NONE = -1 };": "<unnamed-enum-" and its
                // first enumerator's name, as clang names it.
                u32 def = tag_definition(s, c.a);
                u32 first = 0;
                for (u32 e = def != 0 ? p->decls.data[def].first_child : 0; e != 0 && first == 0; e = p->decls.data[e].next) {
                    if (p->decls.data[e].kind == DeclKind::Enumerator && p->decls.data[e].name != 0 && p->decls.data[e].name < kNameSpecial) first = e;
                }
                if (first == 0) return false;
                Str enumerator = ident_text(s, p->decls.data[first].name);
                u64 length = 15 + enumerator.len + 1;
                char* text = static_cast<char*>(arena_push(&s->scratch, length, 1));
                std::memcpy(text, "<unnamed-enum-", 14);
                std::memcpy(text + 14, enumerator.data, enumerator.len);
                text[14 + enumerator.len] = '>';
                unnamed = Str{text, 15 + enumerator.len};
                put(m, str_lit("W4"));
                put_name(m, unnamed);
                return put_scope(m, c.a, 0);
            }
            if (own_name == 0 && c.kind == TypeKind::Record && c.d == 0) {
                // A class with no name that a declaration after it is declared with.
                Str named = unnamed_type_name(s, c.a);
                if (named.len == 0) return false;
                const char* key = sema_class_keyword(s, c.a);
                put(m, key[0] == 'u' ? 'T' : key[0] == 'c' ? 'V' : 'U');
                put_name(m, named);
                if ((d.flags & kDeclLocal) && p->scopes.data[d.scope].kind != ScopeKind::Class) {
                    // (In a function: "?", which of its classes with no name it is, "?", and
                    // the function's whole name, as a named one's.)
                    if (!put_local_home(m, c.a, c.d)) return false;
                    put(m, '@');
                    return true;
                }
                return put_scope(m, c.a, 0);
            }
            if (own_name == 0 || own_name >= kNameSpecial) return false;
            if (d.flags & kDeclLocal) {
                // A class declared in a function: its name, "?", a number and "?", and the
                // function's whole name. The number is that of the scope it is declared in
                // (as a static local's is) where other object files may define the function
                // too; else which of the function's classes of that name it is, from 1. An
                // enum so too, after "W4".
                if (by_typedef) return false;
                if (c.kind == TypeKind::Enum) {
                    put(m, str_lit("W4"));
                } else {
                    const char* key = sema_class_keyword(s, c.a);
                    put(m, key[0] == 'u' ? 'T' : key[0] == 'c' ? 'V' : 'U');
                }
                put_name(m, ident_text(s, own_name));
                if (!put_local_home(m, c.a, c.d)) return false;
                put(m, '@');
                return true;
            }
            // A class template's specialization is named with its arguments; a class or an
            // enum inside one by its own name, with the specialization among its scopes.
            bool specialization = false;
            u32 around = 0;  // the instance its scopes are read in
            if (c.d != 0) {
                const Inst& in = s->insts.data[c.d];
                // (The class may be the partial specialization the instance was made from, or the
                // template's class as another declaration of the template declares it.)
                const Decl& td = p->decls.data[in.tmpl];
                bool own = c.kind == TypeKind::Record && in.tmpl != 0 && td.kind == DeclKind::ClassTemplate &&
                           (tag_key(s, td.target) == tag_key(s, c.a) || ((d.flags & kDeclSpecialization) && d.target == in.tmpl) ||
                            (d.name == td.name && d.scope == td.scope && !(d.flags & kDeclSpecialization)));
                if (own) {
                    specialization = true;
                    around = in.parent;
                } else {
                    around = c.d;
                }
            } else if (d.flags & (kDeclTemplated | kDeclSpecialization)) {
                return false;
            }
            if (c.kind == TypeKind::Enum) {
                put(m, str_lit("W4"));
            } else {
                // The key its definition is written with, if it has one.
                u32 def = 0;
                u32 env = 0;
                Why why = Why::None;
                const char* key = sema_class_keyword(s, class_pattern(s, c.a, 0, &def, &env, &why) ? def : c.a);
                put(m, key[0] == 'u' ? 'T' : key[0] == 'c' ? 'V' : 'U');
            }
            if (specialization) {
                if (!put_template_name(m, d.name, c.d, false)) return false;
            } else {
                put_name(m, ident_text(s, own_name));
            }
            return put_scope(m, c.a, around);
        }
        case TypeKind::Closure: {
            // A lambda's class: "<lambda_N>", inside the function its expression is written
            // in ("?0?" and the function's whole name). N counts the lambdas of that function
            // in the order they are written, from 1. (clang numbers those of a function that
            // is not inline through the whole file instead; such a name is this file's alone.)
            const u64* fn = s->lambda_functions.find(c.a);
            if (fn == nullptr || *fn == 0) return false;
            u32 function = static_cast<u32>(*fn & 0xFFFFFFFFu);
            const Decl& fd = p->decls.data[function];
            if (fd.kind == DeclKind::Var && fd.init != 0) {
                // In a variable of a namespace's initializer: "<lambda_N>" counted in that
                // initializer, then the variable's name and where it is.
                u32 number = 0;
                if (!lambda_ordinal(p, fd.init, c.a, &number, 0) || fd.name == 0 || fd.name >= kNameSpecial) return false;
                char text[24] = {};
                int len = std::snprintf(text, sizeof(text), "<lambda_%u>", number);
                char* kept = static_cast<char*>(arena_push(&s->arena, static_cast<u64>(len), 1));
                std::memcpy(kept, text, static_cast<u64>(len));
                put(m, 'V');
                put_name(m, Str{kept, static_cast<u64>(len)});
                put_name(m, ident_text(s, fd.name));
                return put_scope(m, function, 0);
            }
            if (fd.kind != DeclKind::Function && fd.kind != DeclKind::Field) return false;
            u32 number = 0;
            if (fd.kind == DeclKind::Function) {
                // In a default argument ("TFunctionRef<void(F&)> Handle = [](F&) {}"), typed in
                // the declaration that writes it. Of a class's member, clang's
                // "<lambda_P_N>": P counts the parameters from the last, N the lambdas in that
                // default from 1. Of another function, "<lambda_N>" with N counted through all
                // its defaults from 0 (clang counts those through the whole file; such a name
                // is this file's alone).
                u32 params = 0;
                for (u32 child = fd.first_child; child != 0; child = p->decls.data[child].next) params += p->decls.data[child].kind == DeclKind::Param;
                u32 index = 0;
                u32 before = 0;
                bool found = false;
                u32 in_param = 0;
                for (u32 child = fd.first_child; child != 0 && !found; child = p->decls.data[child].next) {
                    const Decl& pd = p->decls.data[child];
                    if (pd.kind != DeclKind::Param) continue;
                    in_param = 0;
                    if (pd.init != 0) found = lambda_ordinal(p, pd.init, c.a, &in_param, 0);
                    if (!found) {
                        before += in_param;
                        ++index;
                    }
                }
                if (found) {
                    bool member = p->scopes.data[fd.scope].kind == ScopeKind::Class || (fd.parent != 0 && p->decls.data[fd.parent].kind == DeclKind::FunctionTemplate && p->scopes.data[p->decls.data[fd.parent].scope].kind == ScopeKind::Class);
                    char text[32] = {};
                    int len = member ? std::snprintf(text, sizeof(text), "<lambda_%u_%u>", params - index, in_param)
                                     : std::snprintf(text, sizeof(text), "<lambda_%u>", before + in_param - 1);
                    char* kept = static_cast<char*>(arena_push(&s->arena, static_cast<u64>(len), 1));
                    std::memcpy(kept, text, static_cast<u64>(len));
                    put(m, 'V');
                    put_name(m, Str{kept, static_cast<u64>(len)});
                    put(m, str_lit("?0?"));
                    u32 outer = m->inst;
                    m->inst = c.d;
                    bool ok = mangle_function(m, function);
                    m->inst = outer;
                    if (!ok) return false;
                    put(m, '@');
                    return true;
                }
            }
            u32 around = 0;
            if (fd.kind == DeclKind::Function && fd.init != 0 && lambda_around(p, fd.init, c.a, 0, &around, 0) && around != 0 && c.b == 0) {
                // In another lambda's body: "<lambda_N>" counted in that body, from 1, and
                // "?0?" and that lambda's call operator, "??R<lambda_M>@?0??f@@YAHXZ@QEBA...Z".
                // (Inside a generic or mutable one, not written so: counted in the function, as
                // a name this file's alone.)
                Mangler before = *m;
                u64 before_pos = m->out->pos;
                if (!lambda_ordinal(p, p->nodes.data[around].last, c.a, &number, 0, true)) return false;
                char text[24] = {};
                int len = std::snprintf(text, sizeof(text), "<lambda_%u>", number);
                char* kept = static_cast<char*>(arena_push(&s->arena, static_cast<u64>(len), 1));
                std::memcpy(kept, text, static_cast<u64>(len));
                put(m, 'V');
                put_name(m, Str{kept, static_cast<u64>(len)});
                put(m, str_lit("?0?"));
                if (put_lambda_call(m, around, c.d)) {
                    put(m, '@');
                    return true;
                }
                *m = before;
                m->out->pos = before_pos;
                number = 0;
            }
            if (fd.kind == DeclKind::Field || fd.init == 0 || !lambda_ordinal(p, fd.init, c.a, &number, 0, around == 0)) {
                // In a member's default initializer, "TFunction<void()> F = [] {};", typed for a
                // constructor that uses it: "<lambda_N>" counted in that initializer, then the
                // member's name and its class. (Of a class that is not a template's.)
                u32 owner = p->scopes.data[fd.scope].owner;
                if (fd.kind == DeclKind::Field) owner = p->scopes.data[fd.scope].kind == ScopeKind::Class ? owner : 0;
                if (owner != 0 && p->decls.data[owner].kind == DeclKind::Class && ((p->decls.data[owner].flags & kDeclTemplated) || decl_is_dependent(s, owner)) &&
                    !(p->decls.data[owner].flags & kDeclSpecialization) && c.d != 0) {
                    // (Of a class template's, or of a class inside one, TMeshAABBTree3<M>'s
                    // FTreeTraversal: "<lambda_N>" counted through the initializers of all its
                    // members, then the class in its instance, as clang names it.)
                    number = 0;
                    bool found = false;
                    for (u32 child = p->decls.data[owner].first_child; child != 0 && !found; child = p->decls.data[child].next) {
                        const Decl& cd = p->decls.data[child];
                        if (cd.kind == DeclKind::Field && cd.init != 0) found = lambda_ordinal(p, cd.init, c.a, &number, 0);
                    }
                    if (!found) return false;
                    char text[24] = {};
                    int len = std::snprintf(text, sizeof(text), "<lambda_%u>", number);
                    char* kept = static_cast<char*>(arena_push(&s->arena, static_cast<u64>(len), 1));
                    std::memcpy(kept, text, static_cast<u64>(len));
                    put(m, 'V');
                    put_name(m, Str{kept, static_cast<u64>(len)});
                    return put_scopes(m, p->decls.data[owner].own_scope, c.d);
                }
                if (owner == 0 || p->decls.data[owner].kind != DeclKind::Class || (p->decls.data[owner].flags & (kDeclTemplated | kDeclSpecialization)) || c.d != 0) return false;
                u32 field = 0;
                for (u32 child = p->decls.data[owner].first_child; child != 0 && field == 0; child = p->decls.data[child].next) {
                    const Decl& cd = p->decls.data[child];
                    number = 0;
                    if (cd.kind == DeclKind::Field && cd.init != 0 && cd.name != 0 && cd.name < kNameSpecial && lambda_ordinal(p, cd.init, c.a, &number, 0)) field = child;
                }
                if (field == 0) return false;
                char text[24] = {};
                int len = std::snprintf(text, sizeof(text), "<lambda_%u>", number);
                char* kept = static_cast<char*>(arena_push(&s->arena, static_cast<u64>(len), 1));
                std::memcpy(kept, text, static_cast<u64>(len));
                put(m, 'V');
                put_name(m, Str{kept, static_cast<u64>(len)});
                put_name(m, ident_text(s, p->decls.data[field].name));
                return put_scope(m, field, 0);
            }
            // (Inside a lambda with "auto" parameters, a class for each call of that one: told
            // apart by the types it was typed with, a name this file's alone.)
            char text[32] = {};
            int len = c.b != 0 ? std::snprintf(text, sizeof(text), "<lambda_%u_%u>", number, c.b) : std::snprintf(text, sizeof(text), "<lambda_%u>", number);
            char* kept = static_cast<char*>(arena_push(&s->arena, static_cast<u64>(len), 1));
            std::memcpy(kept, text, static_cast<u64>(len));
            put(m, 'V');
            put_name(m, Str{kept, static_cast<u64>(len)});
            put(m, str_lit("?0?"));
            u32 outer = m->inst;
            m->inst = c.d;
            bool ok = mangle_function(m, function);
            m->inst = outer;
            if (!ok) return false;
            put(m, '@');
            return true;
        }
        case TypeKind::Vector: {
            // A vector is named as the union or struct the Microsoft headers have for it:
            // "__m128" for four floats, "__m128d" for two doubles, "__m128i" for two long
            // longs, and so for 256 and 512 bits; "__m64" for one long long. Any other is
            // "__vector<element, count>" in the namespace "__clang".
            const Type ec = canonical_type(s, c.a);
            if (ec.kind != TypeKind::Builtin || builtin_size(ec.builtin) == 0) return false;
            u32 bits = c.b * 8;
            u32 count = c.b / builtin_size(ec.builtin);
            const char* named = nullptr;
            bool is_struct = false;
            if (bits == 64 && ec.builtin == Builtin::LongLong) named = "__m64";
            if (ec.builtin == Builtin::Float) named = bits == 128 ? "__m128" : bits == 256 ? "__m256" : bits == 512 ? "__m512" : nullptr;
            if (ec.builtin == Builtin::LongLong && bits >= 128) named = bits == 128 ? "__m128i" : bits == 256 ? "__m256i" : bits == 512 ? "__m512i" : nullptr;
            if (ec.builtin == Builtin::Double) {
                named = bits == 128 ? "__m128d" : bits == 256 ? "__m256d" : bits == 512 ? "__m512d" : nullptr;
                is_struct = named != nullptr;
            }
            put(m, is_struct ? 'U' : 'T');
            if (named != nullptr) {
                put_name(m, str_from_cstr(named));
                put(m, '@');
                return true;
            }
            const char* element = builtin_code(ec.builtin);
            if (element == nullptr) return false;
            u64 start = m->out->pos;
            put(m, str_lit("?$__vector@"));
            put(m, str_from_cstr(element));
            put(m, str_lit("$0"));
            put_number(m, count);
            put(m, '@');
            Str whole = Str{reinterpret_cast<const char*>(m->out->base) + start, m->out->pos - start};
            bool again = false;
            for (u32 i = 0; i < m->name_count && !again; ++i) {
                if (!str_eq(m->names[i], whole)) continue;
                m->out->pos = start;
                put(m, static_cast<char>('0' + i));
                again = true;
            }
            if (!again && m->name_count < 10) m->names[m->name_count++] = whole;
            put_name(m, str_lit("__clang"));
            put(m, '@');
            return true;
        }
        default: return false;
    }
}

// The declaration of member function `fn` inside its class: itself, or for a definition
// written outside the class, the declaration there with the same type.
u32 in_class_declaration(Sema* s, u32 fn, u32 cls, u32 inst) {
    const Parser* p = s->p;
    if (p->decls.data[fn].parent == cls) return fn;
    // (A member template's function is declared as the template: only a template is its
    // declaration, not a function of the same type beside it, "I& Load(int)" and
    // "template <class T> static T& Load(int)".)
    u32 fn_parent = p->decls.data[fn].parent;
    bool fn_templated = fn_parent != 0 && p->decls.data[fn_parent].kind == DeclKind::FunctionTemplate;
    // (An explicit specialization, "template <> float G::Abs(float)", is declared as the template too.)
    bool specialization = (p->decls.data[fn].flags & kDeclSpecialization) != 0;
    if (fn_templated && p->decls.data[fn_parent].parent == cls) return fn;
    QualType type = decl_type(s, fn, inst);
    if (type == 0 || is_unresolved(s, type)) return 0;
    const u32* latest = p->names.find((u64{p->decls.data[fn].scope} << 32) | p->decls.data[fn].name);
    for (u32 named = latest != nullptr ? *latest : 0; named != 0; named = p->decls.data[named].prev_named) {
        // (A member template is declared there as the template: its function is the declaration.)
        const Decl& nd = p->decls.data[named];
        u32 x = nd.kind == DeclKind::FunctionTemplate && nd.parent == cls && nd.target != 0 ? nd.target : named;
        const Decl& d = p->decls.data[x];
        if (x == fn || d.kind != DeclKind::Function || (d.parent != cls && x == named)) continue;
        if (!specialization && (nd.kind == DeclKind::FunctionTemplate) != fn_templated) continue;
        QualType other = decl_type(s, x, inst);
        if (other == 0 || is_unresolved(s, other) || canonical(s, other) != canonical(s, type)) continue;
        // Conversion functions differ in what they convert to, which their types do not say.
        if (d.name == kNameConversion) {
            QualType a = conversion_target(s, fn, inst);
            QualType b = conversion_target(s, x, inst);
            if (a == 0 || b == 0 || canonical(s, a) != canonical(s, b)) continue;
        }
        return x;
    }
    return 0;
}

// The first declaration of function `fn` in its scope: the one with the same type declared
// earliest. A function's name is its first declaration's: the parameters as written there, and
// whether it is static.
u32 first_declaration(Sema* s, u32 fn) {
    const Parser* p = s->p;
    QualType type = decl_type(s, fn, 0);
    if (type == 0 || is_unresolved(s, type)) return fn;
    u32 first = fn;
    const u32* latest = p->names.find((u64{p->decls.data[fn].scope} << 32) | p->decls.data[fn].name);
    for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (x >= first || d.kind != DeclKind::Function || d.scope != p->decls.data[fn].scope) continue;
        if (d.flags & (kDeclTemplated | kDeclSpecialization)) continue;
        QualType other = decl_type(s, x, 0);
        if (other != 0 && !is_unresolved(s, other) && canonical(s, other) == canonical(s, type)) first = x;
    }
    return first;
}

// The function of the first declaration of function template `tmpl` (whose function is `fn`)
// in its scope: its parameters' own qualifiers are the name's. "template <class I> void
// _Fill_vbool(I, I, bool);" then "... (I _First, const I _Last, const bool _Val) {...}" is
// named as declared first.
static u32 first_template_declaration(Sema* s, u32 tmpl, u32 fn) {
    const Parser* p = s->p;
    const Decl& td = p->decls.data[tmpl];
    u32 first = fn;
    const u32* latest = p->names.find((u64{td.scope} << 32) | td.name);
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& xd = p->decls.data[x];
        if (x >= tmpl || xd.kind != DeclKind::FunctionTemplate || xd.scope != td.scope || xd.target == 0 || xd.target >= first) continue;
        if (function_template_again(s, x, tmpl)) first = xd.target;
    }
    return first;
}

// An operator function's code, after "?": "?8" is operator==.
const char* operator_code(u32 name) {
    if (name == kNameConstructor) return "0";
    if (name == kNameDestructor) return "1";
    if (name == kNameOperatorNew) return "2";
    if (name == kNameOperatorDelete) return "3";
    if (name == kNameOperatorNewArray) return "_U";
    if (name == kNameOperatorDeleteArray) return "_V";
    if (name == kNameOperatorCall) return "R";
    if (name == kNameOperatorSubscript) return "A";
    if (name == kNameConversion) return "B";  // the type it converts to is its return type
    if (name < kNameOperatorTok) return nullptr;
    switch (static_cast<Tok>(name - kNameOperatorTok)) {
        case Tok::Equal: return "4";
        case Tok::GreaterGreater: return "5";
        case Tok::LessLess: return "6";
        case Tok::Exclaim: return "7";
        case Tok::EqualEqual: return "8";
        case Tok::ExclaimEqual: return "9";
        case Tok::Arrow: return "C";
        case Tok::Star: return "D";
        case Tok::PlusPlus: return "E";
        case Tok::MinusMinus: return "F";
        case Tok::Minus: return "G";
        case Tok::Plus: return "H";
        case Tok::Amp: return "I";
        case Tok::ArrowStar: return "J";
        case Tok::Slash: return "K";
        case Tok::Percent: return "L";
        case Tok::Less: return "M";
        case Tok::LessEqual: return "N";
        case Tok::Greater: return "O";
        case Tok::GreaterEqual: return "P";
        case Tok::Comma: return "Q";
        case Tok::Tilde: return "S";
        case Tok::Caret: return "T";
        case Tok::Pipe: return "U";
        case Tok::AmpAmp: return "V";
        case Tok::PipePipe: return "W";
        case Tok::StarEqual: return "X";
        case Tok::PlusEqual: return "Y";
        case Tok::MinusEqual: return "Z";
        case Tok::SlashEqual: return "_0";
        case Tok::PercentEqual: return "_1";
        case Tok::GreaterGreaterEqual: return "_2";
        case Tok::LessLessEqual: return "_3";
        case Tok::AmpEqual: return "_4";
        case Tok::PipeEqual: return "_5";
        case Tok::CaretEqual: return "_6";
        case Tok::Spaceship: return "__M";
        default: return nullptr;
    }
}

// The type of a variable that is an array of arrays, `q`: "PA" (of const elements, "QA"), "Y",
// how many bounds follow the first and each of them, the element (after "$$CB" if it is
// const), and "A".
bool put_array_of_arrays(Mangler* m, QualType q) {
    Sema* s = m->s;
    u64 bounds[8] = {};
    u32 count = 0;
    u32 quals = qt_quals(q);
    QualType element = canonical(s, type_of(s, q).a);
    for (;;) {
        const Type ec = type_of(s, element);
        quals |= qt_quals(element);
        if (ec.kind != TypeKind::Array) break;
        if (count == 8 || (ec.flags & kTypeIncomplete)) return false;
        bounds[count++] = ec.b;
        element = canonical(s, ec.a);
    }
    if (type_of(s, element).kind == TypeKind::Function || (quals & kQualVolatile)) return false;
    put(m, (quals & kQualConst) ? str_lit("QAY") : str_lit("PAY"));
    put_number(m, count);
    for (u32 i = 0; i < count; ++i) put_number(m, static_cast<i64>(bounds[i]));
    if (quals & kQualConst) put(m, str_lit("$$CB"));
    if (!put_type(m, element & ~kQualMask, false)) return false;
    put(m, 'A');
    return true;
}

bool mangle_function(Mangler* m, u32 fn) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    QualType type = decl_type(s, fn, m->inst);
    if (type == 0 || is_unresolved(s, type)) return false;
    Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function) return false;
    if (d.name == kNameConversion) {
        // What it returns is what it converts to.
        QualType target = conversion_target(s, fn, m->inst);
        if (target == 0 || is_unresolved(s, target)) return false;
        ft.a = target;
    }
    // A function template's specialization: `fn` is the template's function, read in the
    // instance that holds its arguments. What it is inside is what the template is inside,
    // read in the instance around that one.
    u32 tmpl = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate ? d.parent : 0;
    u32 around = m->inst;
    if (tmpl != 0) {
        const Inst& own = s->insts.data[m->inst];
        if (m->inst == 0 || own.tmpl == 0 || template_key(s, own.tmpl) != template_key(s, tmpl)) return false;
        around = own.parent;
    }
    u32 placed = tmpl != 0 ? tmpl : fn;  // the declaration whose scope is the function's
    u32 placed_scope = p->decls.data[placed].scope;
    if ((d.flags | p->decls.data[placed].flags) & kDeclFriend) {
        // A friend declared in a class is a member of the namespace around the class. Not one
        // of a class template: each specialization of that declares its own. (One named with
        // its class, "friend A::A(const B&);", is that class's member.)
        u32 writer = p->decls.data[placed].parent;
        bool named_with_class = writer != 0 && p->decls.data[writer].own_scope != placed_scope && p->decls.data[writer].kind == DeclKind::Class;
        while (!named_with_class && p->scopes.data[placed_scope].kind == ScopeKind::Class) {
            u32 owner = p->scopes.data[placed_scope].owner;
            if (owner == 0 || (p->decls.data[owner].flags & (kDeclTemplated | kDeclSpecialization))) return false;
            placed_scope = p->scopes.data[placed_scope].parent;
        }
    }
    if (tmpl == 0 && (d.flags & kDeclLocal)) {
        // A function declared in a block is a member of the namespace around it (outside the
        // class too, in a member function's body, defined inside the class or outside it).
        u32 steps = 0;
        while (placed_scope != 0 && steps++ < 256 &&
               (p->scopes.data[placed_scope].kind == ScopeKind::Block || p->scopes.data[placed_scope].kind == ScopeKind::Function ||
                p->scopes.data[placed_scope].kind == ScopeKind::Class || p->scopes.data[placed_scope].kind == ScopeKind::Redirect)) {
            placed_scope = p->scopes.data[placed_scope].parent;
        }
        if (placed_scope == 0 || p->scopes.data[placed_scope].kind != ScopeKind::Namespace) return false;
    }
    const Scope& scope = p->scopes.data[placed_scope];
    bool is_member = scope.kind == ScopeKind::Class;
    put(m, '?');
    if (tmpl != 0) {
        if (!put_template_name(m, d.name, m->inst, true)) return false;
    } else if (d.name != 0 && d.name < kNameSpecial) {
        put_name(m, ident_text(s, d.name));
    } else if (d.name == kNameLiteralOperator) {
        // operator""_x is "?__K_x@": the suffix is part of the string's token, or the name
        // after it.
        if (d.tok == 0 || d.tok + 2 >= p->toks.count || p->toks.data[d.tok + 1].kind != Tok::StringLiteral) return false;
        Temp temp = temp_begin(&s->scratch);
        Str spelling = pp_spelling(p->pp, &s->scratch, p->toks.data[d.tok + 1]);
        Str suffix = {};
        if (spelling.len > 2) {
            suffix = Str{spelling.data + 2, spelling.len - 2};
        } else if (p->toks.data[d.tok + 2].kind == Tok::Identifier) {
            suffix = ident_text(s, p->toks.data[d.tok + 2].ident);
        }
        if (suffix.len != 0) {
            put(m, str_lit("?__K"));
            put_name(m, suffix);
        }
        temp_end(temp);
        if (suffix.len == 0) return false;
    } else {
        const char* code = operator_code(d.name);
        if (code == nullptr) return false;
        put(m, '?');
        put(m, str_from_cstr(code));
    }
    if (!put_scopes(m, placed_scope, around)) return false;
    bool special = d.name == kNameConstructor || d.name == kNameDestructor;
    if (!is_member) {
        put(m, 'Y');
        return put_function(m, ft, false, tmpl != 0 ? first_template_declaration(s, tmpl, fn) : first_declaration(s, fn), tmpl != 0);
    }
    // A member: by its access, and whether it is static or virtual.
    u32 declared = 0;
    if (tmpl == 0) {
        declared = in_class_declaration(s, fn, scope.owner, m->inst);
    } else if (p->decls.data[tmpl].parent == scope.owner) {
        declared = fn;
    } else {
        // A member template defined outside its class: the template's declaration in the class.
        // (Of several of that name, "f(T)" and "static f(T, int)", the one whose type it has.)
        u32 key = template_key(s, tmpl);
        QualType own = decl_type(s, fn, m->inst);
        bool typed = own != 0 && !is_unresolved(s, own);
        bool exact = false;
        for (u32 x = p->decls.data[scope.owner].first_child; x != 0 && !exact; x = p->decls.data[x].next) {
            const Decl& xd = p->decls.data[x];
            if (xd.kind != DeclKind::FunctionTemplate || xd.name != d.name || xd.target == 0 || template_key(s, x) != key) continue;
            QualType theirs = typed ? decl_type(s, xd.target, m->inst) : 0;
            exact = typed && theirs != 0 && !is_unresolved(s, theirs) && canonical(s, theirs) == canonical(s, own);
            if (declared != 0 && !exact) continue;
            declared = xd.target;
            placed = x;
        }
    }
    if (declared == 0) return false;
    const DeclSyntax* sx = syntax_or_null(s, declared);
    u32 extra = sx != nullptr ? sx->extra : 0;
    // The access the class gives it; a definition outside the class has none of its own, or
    // one that is not the class's ("protected" in the class, defined after a "public:" there).
    u8 access = p->decls.data[declared].reserved & kDeclAccessMask;
    if (access == 0) access = p->decls.data[placed].reserved & kDeclAccessMask;
    if (access == 0) return false;
    char code = access == kDeclPrivate ? 'A' : access == kDeclProtected ? 'I' : 'Q';
    bool is_static = (extra & kSyntaxStatic) != 0 || d.name == kNameOperatorNew || d.name == kNameOperatorDelete ||
                     d.name == kNameOperatorNewArray || d.name == kNameOperatorDeleteArray;
    // Virtual if it says so, or if it overrides a virtual function of a base without saying.
    bool is_virtual = (extra & (kSyntaxVirtual | kSyntaxOverride | kSyntaxFinal)) != 0;
    if (!is_virtual && !is_static && tmpl == 0 && d.name != kNameConstructor) {
        bool unknown = false;
        is_virtual = (function_facts(s, declared, around, &unknown) & kFactVirtual) != 0;
        if (!is_virtual && unknown) return false;
    }
    if (is_static) code = static_cast<char>(code + 2);
    if (is_virtual) code = static_cast<char>(code + 4);
    put(m, code);
    if (!is_static) {
        put(m, 'E');
        // ("f() &" and "f() &&": G and H, before the qualifiers.)
        if (ft.flags & kTypeRefLValue) put(m, 'G');
        if (ft.flags & kTypeRefRValue) put(m, 'H');
        put(m, qualifier_code(((ft.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((ft.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u)));
    }
    return put_function(m, ft, special, declared, tmpl != 0);
}

}  // namespace

u32 sema_first_declaration(Sema* s, u32 fn) { return first_declaration(s, fn); }

// Whether `tok` .. `end` hold "__declspec(<word>)".
static bool declspec_in(Sema* s, u32 tok, u32 end, Str word) {
    for (; tok + 1 < end; ++tok) {
        if (kw_at(s, tok) != Kw::declspec || !tok_is(s, tok + 1, Tok::LParen)) continue;
        for (u32 at = tok + 2; at < end && !tok_is(s, at, Tok::RParen); ++at) {
            const PpToken& t = tok_at(s, at);
            if (t.kind == Tok::Identifier && str_eq(ident_text(s, t.ident), word)) return true;
        }
    }
    return false;
}

bool sema_exported_base(Sema* s, u32 inst) {
    const Parser* p = s->p;
    if (inst == 0) return false;
    if (!s->exported_bases_built) {
        s->exported_bases_built = true;
        for (u32 x = 1; x < p->decls.count; ++x) {
            const Decl& d = p->decls.data[x];
            if (d.kind != DeclKind::Class || d.own_scope == 0 || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal)) || decl_is_dependent(s, x)) continue;
            if (!sema_declspec(s, x, str_lit("dllexport"))) continue;
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, tag_key(s, x), 0, &why);
            if (layout == nullptr) continue;
            for (u32 i = 0; i < layout->base_count; ++i) {
                const BasePlace base = s->bases.data[layout->first_base + i];
                if (base.inst != 0) s->exported_bases.push(Entity{base.decl, base.inst});
            }
        }
    }
    for (u32 i = 0; i < s->exported_bases.count; ++i) {
        if (s->exported_bases.data[i].inst == inst) return true;
    }
    return false;
}

// Whether function `a` of `a_inst` and `b` of `b_inst` are one function: one name for both (an
// instance a call made and one an explicit instantiation made, or a template declared and then
// defined).
static bool same_function(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst) {
    if (s->p->decls.data[a].name != s->p->decls.data[b].name) return false;
    Temp temp = temp_begin(&s->scratch);
    u64 first = s->scratch.pos;
    bool same = sema_mangle(s, a, a_inst, &s->scratch);
    u64 second = s->scratch.pos;
    same = same && sema_mangle(s, b, b_inst, &s->scratch) && s->scratch.pos - second == second - first &&
           std::memcmp(s->scratch.base + first, s->scratch.base + second, second - first) == 0;
    temp_end(temp);
    return same;
}

// Whether the tokens from `at` up to `name` are a qualifier, "A<int>::B::" or "::A::".
static bool qualifier_reaches(const Sema* s, u32 at, u32 name) {
    if (at < name && tok_is(s, at, Tok::ColonColon)) ++at;
    while (at < name) {
        if (!tok_is(s, at, Tok::Identifier)) return false;
        ++at;
        if (at < name && tok_is(s, at, Tok::Less)) {
            at = skip_template_args(s, at);
            if (at == 0) return false;
        }
        if (at >= name || !tok_is(s, at, Tok::ColonColon)) return false;
        ++at;
    }
    return at == name;
}

// One explicit instantiation, at its "template" token: what it makes, added to
// s->explicit_instances (a definition) or `declared` (one declared "extern", with dllexport).
// `templates`: the function templates of namespaces by name, each name's first in `chain` + 1,
// the rest by Entity::inst.
static void read_explicit_instance(Sema* s, u32 tmpl, u32 written_in, const HashMap<u32, u32>& classes, const HashMap<u32, u32>& templates,
                                   const Array<Entity>& chain, Array<ExplicitInstance>* declared) {
    const Parser* p = s->p;
    // (Names in it are looked up where it is written: "template CHAOS_API void
    // CalculateVolumeAndCenterOfMass(const TParticles<FRealDouble, 3>& ...);" inside namespace Chaos.)
    u32 where = written_in != 0 && p->scopes.data[written_in].owner != 0 ? p->scopes.data[written_in].owner : p->global_decl;
    bool is_extern = tmpl > 0 && kw_at(s, tmpl - 1) == Kw::extern_;
    u32 end = tmpl + 1;
    while (end < p->toks.count && !tok_is(s, end, Tok::Semi) && !tok_is(s, end, Tok::LBrace) && end < tmpl + 512) ++end;
    bool exported = declspec_in(s, tmpl, end, str_lit("dllexport"));
    Kw kw = kw_at(s, tmpl + 1);
    // (One that says dllimport, as the MSVC library's headers write "extern template class
    // _CRTIMP2_PURE_IMPORT basic_istream<char>;", makes nothing here: the DLL has it, and the
    // members of a class's are called there.)
    if (declspec_in(s, tmpl, end, str_lit("dllimport"))) {
        if (kw != Kw::class_ && kw != Kw::struct_ && kw != Kw::union_) return;
        const u32* cls = nullptr;
        for (u32 t = tmpl + 1; t < end && cls == nullptr; ++t) cls = classes.find(t);
        u32 imported = cls != nullptr ? specialization_inst(s, *cls) : 0;
        if (imported != 0) s->imported_instances.push(imported);
        return;
    }
    ExplicitInstance made = {};
    made.exported = exported;
    if (kw == Kw::class_ || kw == Kw::struct_ || kw == Kw::union_) {
        // "template class X<int>;": the class the parser declared for it.
        const u32* cls = nullptr;
        for (u32 t = tmpl + 1; t < end && cls == nullptr; ++t) cls = classes.find(t);
        if (cls == nullptr) return;
        made.inst = specialization_inst(s, *cls);
        if (made.inst == 0) return;
    } else {
        // "template void X<int>::f(int);": the member function of X<int> named f with as many
        // parameters as are written (where that is one of them); "template R C::g<true>();" the
        // instance of member function template g those arguments make.
        // (Its parameters' "(": after a qualified name, not "__declspec(...)"'s.)
        u32 open = tmpl + 1;
        u32 name = 0;
        u32 less = 0;
        for (; open < end && name == 0; ++open) {
            if (!tok_is(s, open, Tok::LParen)) continue;
            if (tok_is(s, open - 1, Tok::Identifier) && tok_is(s, open - 2, Tok::ColonColon)) {
                name = open - 1;
                break;
            }
            for (u32 t = tmpl + 1; t + 1 < open && name == 0; ++t) {
                if (tok_is(s, t, Tok::Identifier) && tok_is(s, t + 1, Tok::Less) && skip_template_args(s, t + 1) == open && t > tmpl + 1) {
                    name = t;
                    less = t + 1;
                }
            }
            if (name != 0) break;
            // (Or an operator function, "operator<<(", named by the operator after "operator".)
            if (open >= tmpl + 3 && kw_at(s, open - 2) == Kw::operator_ && sema_operator_name_at(s, open - 2) != 0) {
                name = open - 2;
                break;
            }
            // (Or a function template of the namespace with no arguments written, named alone:
            // "template TStringBuilder<64> GetVersePackageDirForAssets(FStringView Name);".)
            if (tok_is(s, open - 1, Tok::Identifier) && kw_at(s, open - 1) == Kw::none && open - 1 > tmpl + 1 && !tok_is(s, open - 2, Tok::ColonColon)) {
                name = open - 1;
                break;
            }
            open = skip_group(s, open, end) - 1;
        }
        if (name == 0 || open >= end) return;
        // A member of a class, "C<int>::f" or "C::g<true>"; or, without a class, a function template
        // of a namespace, "template void GlobalMatrices<FTransform>(...);" inside it or
        // "N::Triangulate<double>" outside, found among those of its name by its arguments.
        Why why = Why::None;
        u32 def = 0;
        u32 inst = 0;
        bool of_namespace = false;
        if (!tok_is(s, name - 1, Tok::ColonColon)) {
            of_namespace = true;
        } else {
            u32 first = 0;
            for (u32 t = tmpl + 1; t + 1 < name && first == 0; ++t) {
                if ((tok_is(s, t, Tok::Identifier) || tok_is(s, t, Tok::ColonColon)) && qualifier_reaches(s, t, name)) first = t;
            }
            if (first == 0) return;
            QualType type = 0;
            bool is_namespace = false;
            if (!read_qualifier(s, first, name - 1, Env{0, where}, &type, &is_namespace, &why)) return;
            if (is_namespace) {
                of_namespace = true;
            } else {
                if (type == 0 || is_unresolved(s, type)) return;
                const Type c = canonical_type(s, type);
                if (c.kind != TypeKind::Record) return;
                // (The class's definition, not a declaration of it before that.)
                def = tag_definition(s, c.a);
                if (def == 0) def = c.a;
                if (c.d != 0 && (!class_pattern(s, c.a, c.d, &def, &inst, &why) || inst == 0)) return;
            }
        }
        u32 after = skip_group(s, open, end);
        if (after > end || after < open + 2 || !tok_is(s, after - 1, Tok::RParen)) return;
        u32 close = after - 1;
        u32 written = 0;
        if (close > open + 2 || (close == open + 2 && kw_at(s, open + 1) != Kw::void_)) {
            written = 1;
            for (u32 t = open + 1; t < close; ++t) {
                if (tok_is(s, t, Tok::LParen) || tok_is(s, t, Tok::LSquare) || tok_is(s, t, Tok::LBrace)) {
                    t = skip_group(s, t, close) - 1;
                } else if (tok_is(s, t, Tok::Less) && skip_template_args(s, t) != 0) {
                    t = skip_template_args(s, t) - 1;
                } else if (tok_is(s, t, Tok::Comma)) {
                    ++written;
                }
            }
        }
        // (A function that takes more after its parameters, "(Record r, const FLogCategoryBase* c,
        // ...)": the "..." is none of them.)
        bool variadic = close > open + 1 && tok_is(s, close - 1, Tok::Ellipsis);
        if (variadic) {
            --written;
            close = tok_is(s, close - 2, Tok::Comma) ? close - 2 : close - 1;
        }
        u32 ident = kw_at(s, name) == Kw::operator_ ? sema_operator_name_at(s, name) : tok_at(s, name).ident;
        u32 matched = 0;
        u32 matched_inst = 0;
        u32 count = 0;
        u32 typed = 0;  // (of those, the ones whose parameters' types are the ones written)
        u32 typed_inst = 0;
        u32 typed_count = 0;
        Temp temp = temp_begin(&s->scratch);
        Array<TArg> args = {};
        args.init(&s->scratch, 8);
        if (less != 0 && !read_template_args(s, less, Env{0, where}, &args, &why)) {
            temp_end(temp);
            return;
        }
        // (With no arguments written, "template uint32 FBase64::GetDecodedDataSize(const WIDECHAR*
        // Source, uint32 Length);": the parameters' types deduce them, as a call's would.)
        // (And, written or not, the parameters' types: what tells overloads of one count apart,
        // "ConvertTraceResults<FHitSweep>(..., TArray<FHitResult>& OutHits, ...)" and "(...,
        // FHitResult& OutHit, ...)".)
        Expr params[32] = {};
        QualType param_types[32] = {};
        bool params_read = written <= 32;
        for (u32 t = open + 1, k = 0; params_read && k < written; ++k) {
            u32 stop = t;
            while (stop < close && !tok_is(s, stop, Tok::Comma)) {
                stop = tok_is(s, stop, Tok::LParen) || tok_is(s, stop, Tok::LSquare) ? skip_group(s, stop, close)
                       : tok_is(s, stop, Tok::Less) && skip_template_args(s, stop) != 0 ? skip_template_args(s, stop)
                                                                                         : stop + 1;
            }
            QualType type = read_type_id(s, t, stop, Env{0, where});
            if ((type == 0 || is_unresolved(s, type)) && stop > t + 1 && tok_is(s, stop - 1, Tok::Identifier)) {
                // (Without the parameter's name: "const WIDECHAR* Source".)
                type = read_type_id(s, t, stop - 1, Env{0, where});
            }
            params_read = type != 0 && !is_unresolved(s, type);
            if (params_read) {
                params[k] = declared_expr(s, type, false);
                param_types[k] = type;
            }
            t = stop + 1;
        }
        // (Its result as written, between "template" (and any "__declspec(...)") and its name with
        // the qualifier before it: what deduces what the parameters do not.)
        QualType result_written = 0;
        if (params_read && less == 0) {
            u32 from = tmpl + 1;
            while (from < name && kw_at(s, from) == Kw::declspec && tok_is(s, from + 1, Tok::LParen)) from = skip_group(s, from + 1, name);
            u32 to = name;
            while (to >= 2 && tok_is(s, to - 1, Tok::ColonColon)) {
                u32 before = to - 2;
                if (tok_is(s, before, Tok::Greater)) {
                    u32 opening = 0;
                    for (u32 t = before; t > from && opening == 0; --t) {
                        if (tok_is(s, t, Tok::Less) && skip_template_args(s, t) == before + 1) opening = t;
                    }
                    if (opening == 0) break;
                    before = opening - 1;
                }
                if (!tok_is(s, before, Tok::Identifier)) break;
                to = before;
            }
            if (to > from) result_written = read_type_id(s, from, to, Env{0, where});
        }
        const u32* named = of_namespace ? templates.find(ident) : nullptr;
        u32 at = named != nullptr ? *named : 0;
        for (u32 child = of_namespace ? (at != 0 ? chain.data[at - 1].decl : 0) : p->decls.data[def].first_child; child != 0;
             child = of_namespace ? (at = chain.data[at - 1].inst, at != 0 ? chain.data[at - 1].decl : 0) : p->decls.data[child].next) {
            const Decl& d = p->decls.data[child];
            u32 fn = child;
            u32 fn_inst = inst;
            if (less != 0) {
                // The instance the written arguments make of each member template of that name.
                if (d.kind != DeclKind::FunctionTemplate || d.name != ident || d.target == 0) continue;
                u32 made_inst = 0;
                // (Each template itself, as a call has them: overloads of one name are not one
                // template, "template <class M> G(...)" beside "template <class M, class T> G(...)".)
                // (The arguments not written are deduced from the parameters' types, as a call's
                // would be: "template void C::Init<FBVH>(const FSolverParticlesRange& ...)".)
                bool deduced = params_read && deduce_call(s, child, inst, args.data, args.count, params, written, &made_inst) == 1 && made_inst != 0;
                if (!deduced) {
                    made_inst = 0;
                    if (deduce_call(s, child, inst, args.data, args.count, nullptr, kDeduceAddress, &made_inst) != 1 || made_inst == 0) continue;
                }
                fn = d.target;
                fn_inst = made_inst;
            } else if (d.kind == DeclKind::FunctionTemplate) {
                if (!params_read || d.name != ident || d.target == 0) continue;
                u32 made_inst = 0;
                if (deduce_call(s, child, inst, nullptr, 0, params, written, &made_inst) != 1 || made_inst == 0) {
                    // (Or from the whole type, its result too: "template DATAFLOWENGINE_API
                    // TObjectPtr<UDataflowBaseContent> CreateNewDataflowContent(const
                    // TObjectPtr<UObject>&);", whose T only the result says.)
                    if (result_written == 0 || is_unresolved(s, result_written)) continue;
                    Expr whole = {};
                    whole.type = canonical(s, type_function(s, result_written, param_types, written, variadic ? u16{kTypeVariadic} : u16{0})) & ~kQualMask;
                    made_inst = 0;
                    if (deduce_call(s, child, inst, nullptr, 0, &whole, kDeduceAddress, &made_inst) != 1 || made_inst == 0) continue;
                }
                fn = d.target;
                fn_inst = made_inst;
            } else if (inst == 0 || d.kind != DeclKind::Function || (d.flags & (kDeclTemplated | kDeclFriend)) ||
                       // (A constructor is named by its class: "template X<int>::X();".)
                       (d.name != ident && !(d.name == kNameConstructor && !of_namespace && p->decls.data[def].name == ident))) {
                // (A member of a class that is no template's is no instance: nothing to make.)
                continue;
            }
            QualType ft = decl_type(s, fn, fn_inst);
            if (ft == 0 || is_unresolved(s, ft) || canonical_type(s, ft).kind != TypeKind::Function || canonical_type(s, ft).c != written ||
                ((canonical_type(s, ft).flags & kTypeVariadic) != 0) != variadic) {
                continue;
            }
            // (A template declared before it is defined is listed twice: one function.)
            if (matched != 0 && of_namespace && same_function(s, matched, matched_inst, fn, fn_inst)) continue;
            bool same_types = params_read;
            for (u32 k = 0; k < written && same_types; ++k) {
                QualType param = s->type_lists.data[canonical_type(s, ft).b + k];
                // (A parameter's own "const" is not its type's: "const int32 PointIndex".)
                same_types = (canonical(s, param) & ~kQualMask) == (canonical(s, param_types[k]) & ~kQualMask);
            }
            if (same_types && (typed == 0 || !same_function(s, typed, typed_inst, fn, fn_inst))) {
                typed = fn;
                typed_inst = fn_inst;
                ++typed_count;
            }
            matched = fn;
            matched_inst = fn_inst;
            ++count;
        }
        temp_end(temp);
        if (count != 1 && typed_count == 1) {
            matched = typed;
            matched_inst = typed_inst;
            count = 1;
        }
        if (count != 1) return;
        made.decl = matched;
        made.inst = matched_inst;
    }
    if (is_extern) {
        if (exported) declared->push(made);
        return;
    }
    s->explicit_instances.push(made);
}

bool sema_instance_imported(Sema* s, u32 inst) {
    if (inst == 0) return false;
    sema_explicit_instance(s, 0, 1);
    for (u32 i = 0; i < s->imported_instances.count; ++i) {
        if (s->imported_instances.data[i] == inst) return true;
    }
    return false;
}

u32 sema_explicit_instance(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    if (inst == 0) return 0;
    if (!s->explicit_instances_built) {
        s->explicit_instances_built = true;
        if (p->explicit_instantiations.count == 0) return 0;
        Temp temp = temp_begin(&s->scratch);
        HashMap<u32, u32> classes = {};
        classes.init(&s->scratch, 64);
        for (u32 x = 1; x < p->decls.count; ++x) {
            if (p->decls.data[x].kind == DeclKind::Class && (p->decls.data[x].reserved & kClassInstantiation)) classes.put(p->decls.data[x].tok, x);
        }
        Array<ExplicitInstance> declared = {};
        declared.init(&s->scratch, 16);
        HashMap<u32, u32> templates = {};
        templates.init(&s->scratch, 1 << 10);
        Array<Entity> chain = {};
        chain.init(&s->scratch, 1 << 10);
        for (u32 x = 1; x < p->decls.count; ++x) {
            const Decl& xd = p->decls.data[x];
            if (xd.kind != DeclKind::FunctionTemplate || xd.name == 0 || p->scopes.data[xd.scope].kind != ScopeKind::Namespace) continue;
            u32* head = templates.find_or_add(xd.name, 0);
            chain.push(Entity{x, *head});
            *head = static_cast<u32>(chain.count);
        }
        for (u32 i = 0; i < p->explicit_instantiations.count; ++i) {
            u32 written_in = i < p->explicit_instantiation_scopes.count ? p->explicit_instantiation_scopes.data[i] : 0;
            read_explicit_instance(s, p->explicit_instantiations.data[i], written_in, classes, templates, chain, &declared);
        }
        // (Exported where an "extern template" declaration of the same says so.)
        for (u32 i = 0; i < s->explicit_instances.count; ++i) {
            ExplicitInstance* made = &s->explicit_instances.data[i];
            for (u32 k = 0; k < declared.count && !made->exported; ++k) {
                const ExplicitInstance other = declared.data[k];
                made->exported = (other.decl == made->decl && other.inst == made->inst) ||
                                 (other.decl != 0 && made->decl != 0 && other.inst != made->inst && same_function(s, other.decl, other.inst, made->decl, made->inst));
            }
        }
        temp_end(temp);
    }
    u32 found = 0;
    for (u32 i = 0; i < s->explicit_instances.count; ++i) {
        const ExplicitInstance made = s->explicit_instances.data[i];
        if (made.inst != inst) {
            // (A member function template's instance a call made is another instance of the same
            // arguments: the same function where its name is.)
            // (Or of a declaration of the template before its definition: the same by name.)
            if (made.decl == 0 || s->insts.data[made.inst].tmpl == 0 || p->decls.data[made.decl].name != p->decls.data[decl].name) continue;
            Temp temp = temp_begin(&s->scratch);
            u64 a = s->scratch.pos;
            bool same = sema_mangle(s, made.decl, made.inst, &s->scratch);
            u64 b = s->scratch.pos;
            same = same && sema_mangle(s, decl, inst, &s->scratch) && s->scratch.pos - b == b - a &&
                   std::memcmp(s->scratch.base + a, s->scratch.base + b, b - a) == 0;
            temp_end(temp);
            if (!same) continue;
        } else if (made.decl != 0 && made.decl != decl && definition_of(s, made.decl, inst) != decl) {
            continue;
        }
        found = made.exported ? 2 : found == 0 ? 1 : found;
    }
    if (found == 1) {
        // (Or where its declaration in the class says so, "CORE_API void Extend();", which a
        // definition outside the class does not repeat.)
        u32 pattern = s->insts.data[inst].pattern;
        for (u32 child = pattern != 0 ? p->decls.data[pattern].first_child : 0; child != 0 && found == 1; child = p->decls.data[child].next) {
            // (A static data member's definition outside the class is the member of its name.)
            const Decl& cd = p->decls.data[child];
            bool same = cd.kind == DeclKind::Function ? child == decl || definition_of(s, child, inst) == decl
                                                      : cd.kind == DeclKind::Var && cd.name == p->decls.data[decl].name;
            if (!same) continue;
            if (sema_declspec(s, child, str_lit("dllexport"))) found = 2;
        }
    }
    return found;
}

// Whether the names at tokens `a` and `b` are followed by the same template arguments, as
// written, or both by none.
static bool same_written_args(Sema* s, u32 a, u32 b) {
    bool a_args = a != 0 && tok_is(s, a + 1, Tok::Less);
    bool b_args = b != 0 && tok_is(s, b + 1, Tok::Less);
    if (a_args != b_args) return false;
    if (!a_args) return true;
    u32 a_end = skip_template_args(s, a + 1);
    u32 b_end = skip_template_args(s, b + 1);
    if (a_end == 0 || b_end == 0 || a_end - a != b_end - b) return false;
    for (u32 i = 1; a + i < a_end; ++i) {
        const PpToken& x = tok_at(s, a + i);
        const PpToken& y = tok_at(s, b + i);
        if (x.kind != y.kind || x.ident != y.ident) return false;
        if (x.kind == Tok::Number && s->p->pp != nullptr) {
            Temp temp = temp_begin(&s->scratch);
            bool same = str_eq(pp_spelling(s->p->pp, &s->scratch, x), pp_spelling(s->p->pp, &s->scratch, y));
            temp_end(temp);
            if (!same) return false;
        }
    }
    return true;
}

u32 sema_redeclarations(Sema* s, u32 decl, u32* out, u32 cap) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    u32 count = 0;
    if (cap == 0) return 0;
    out[count++] = decl;
    bool is_function = d.kind == DeclKind::Function;
    QualType type = is_function ? decl_type(s, decl, 0) : 0;
    if (is_function && (type == 0 || is_unresolved(s, type))) return count;
    // (A function template's explicit specialization is declared again by those of the same
    // instance: "template <> X f<A>();", then its definition. They have its type and name the
    // same arguments, if they name them.)
    bool is_spec = is_function && (d.flags & kDeclSpecialization) != 0;
    if (is_spec) {
        special_definitions(s);
        const u32* head = s->special_defs.find((u64{d.scope} << 32) | d.name);
        for (u32 at = head != nullptr ? *head : 0; at != 0 && count < cap; at = s->special_list.data[at - 1].inst) {
            u32 x = s->special_list.data[at - 1].decl;
            if (x == decl) continue;
            QualType other = decl_type(s, x, 0);
            if (other != 0 && !is_unresolved(s, other) && canonical(s, other) == canonical(s, type) && same_written_args(s, d.tok, p->decls.data[x].tok)) out[count++] = x;
        }
        return count;
    }
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && count < cap && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (x == decl || o.kind != d.kind || o.scope != d.scope) continue;
        if (o.flags & kDeclTemplated) continue;
        if (o.flags & kDeclSpecialization) continue;
        if (is_function) {
            QualType other = decl_type(s, x, 0);
            if (other == 0 || is_unresolved(s, other) || canonical(s, other) != canonical(s, type)) continue;
            if (d.name == kNameConversion) {
                QualType a = conversion_target(s, decl, 0);
                QualType b = conversion_target(s, x, 0);
                if (a == 0 || b == 0 || canonical(s, a) != canonical(s, b)) continue;
            }
        }
        out[count++] = x;
    }
    return count;
}

bool sema_declspec(Sema* s, u32 decl, Str word) {
    const Parser* p = s->p;
    const Decl& first = p->decls.data[decl];
    // Any declaration of it (a member's in its class too).
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, decl, all, 16);
    for (u32 i = 0; i < count; ++i) {
        const DeclSyntax* sx = syntax_or_null(s, all[i]);
        if (sx != nullptr && declspec_in(s, sx->spec_first, sx->spec_end, word)) return true;
    }
    // A member of a class that says it: "class __declspec(dllexport) A". (Not a member
    // template's explicit specialization, which clang-cl exports only where it says so.)
    const Scope& scope = p->scopes.data[first.scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0) return false;
    if (first.kind == DeclKind::Function && (first.flags & kDeclSpecialization)) return false;
    u32 name = p->decls.data[scope.owner].tok;
    u32 head = name;
    for (u32 back = 0; head > 0 && back < 32; ++back) {
        Kw k = kw_at(s, head - 1);
        if (k == Kw::class_ || k == Kw::struct_ || k == Kw::union_) break;
        --head;
    }
    return head < name && declspec_in(s, head, name, word);
}

bool sema_declspec_own(Sema* s, u32 decl, Str word) {
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, decl, all, 16);
    for (u32 i = 0; i < count; ++i) {
        const DeclSyntax* sx = syntax_or_null(s, all[i]);
        if (sx != nullptr && declspec_in(s, sx->spec_first, sx->spec_end, word)) return true;
    }
    return false;
}

bool variable_is_extern(Sema* s, u32 var) {
    const Parser* p = s->p;
    // (Its declarations up to this one, a definition outside its namespace among them,
    // "const int64 NS::Offset = -1;" after "namespace NS { extern const int64 Offset; }".)
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, var, all, 16);
    for (u32 i = 0; i < count; ++i) {
        u32 x = all[i];
        const Decl& d = p->decls.data[x];
        const DeclSyntax* sx = x <= var && d.kind == DeclKind::Var ? syntax_or_null(s, x) : nullptr;
        if (sx == nullptr) continue;
        // ("extern "C" const PROPERTYKEY X = {...};", a linkage written for it alone, and not a
        // block's "extern "C" { ... }", is extern too.)
        if (sx->spec_first >= 2 && tok_at(s, sx->spec_first - 1).kind == Tok::StringLiteral && kw_at(s, sx->spec_first - 2) == Kw::extern_) return true;
        for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
            Tok kind = tok_at(s, tok).kind;
            if (kind == Tok::Less) break;
            if (kind == Tok::LParen) {
                // An attribute's or a __declspec's parentheses.
                u32 depth = 0;
                for (; tok < sx->spec_end; ++tok) {
                    Tok inner = tok_at(s, tok).kind;
                    if (inner == Tok::LParen) ++depth;
                    if (inner == Tok::RParen && --depth == 0) break;
                }
                continue;
            }
            if (kw_at(s, tok) == Kw::extern_) return true;
        }
    }
    return false;
}

namespace {

bool mangle_variable(Mangler* m, u32 var) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[var];
    if (d.name == 0 || d.name >= kNameSpecial) return false;
    QualType type = decl_type(s, var, m->inst);
    if (type == 0 || is_unresolved(s, type)) return false;
    QualType q = canonical(s, type);
    const Type c = type_of(s, q);
    // A const variable of a namespace is the translation unit's own: its name is not mangled
    // for anyone else, and is not written here.
    // (Unless it is declared extern, here or before: "extern const int n;".)
    bool own_const = c.kind == TypeKind::Pointer ? (qt_quals(q) & kQualConst) != 0 : (qt_quals(q) & kQualConst) != 0;
    // (An inline one is the program's, and an object of a class has a name, its own, that the
    // module defines it by.)
    bool inline_var = false;
    const DeclSyntax* vx = syntax_or_null(s, var);
    for (u32 tok = vx != nullptr ? vx->spec_first : 0; vx != nullptr && tok < vx->spec_end && !inline_var; ++tok) inline_var = kw_at(s, tok) == Kw::inline_;
    if (p->scopes.data[d.scope].kind != ScopeKind::Class && own_const && !variable_is_extern(s, var) && !inline_var && c.kind != TypeKind::Record &&
        c.kind != TypeKind::Closure) {
        // (But one whose value is computed when the program starts, "const int32 Id =
        // Register(...)", is a variable the module defines, named as any other.)
        Value value = {};
        Why why = Why::None;
        // (A number or an enum: what the evaluator follows. A floating number or a pointer it
        // may not, and those are computed where they are read, with no variable.)
        bool counted = c.kind == TypeKind::Enum || (c.kind == TypeKind::Builtin && c.builtin != Builtin::Float && c.builtin != Builtin::Double &&
                                                     c.builtin != Builtin::LongDouble && c.builtin != Builtin::Float16 && c.builtin != Builtin::Float128 &&
                                                     c.builtin != Builtin::BFloat16 && c.builtin != Builtin::Void && c.builtin != Builtin::NullPtr);
        bool computed = counted && d.init != 0 && p->nodes.data[d.init].kind != NodeKind::ParenInit && p->nodes.data[d.init].kind != NodeKind::InitList &&
                        (d.flags & kDeclTemplated) == 0 && !eval_node(s, d.init, Env{m->inst, 0}, &value, &why);
        if (!computed) return false;
    }
    put(m, '?');
    const Inst* in = m->inst != 0 ? &s->insts.data[m->inst] : nullptr;
    if (in != nullptr && in->tmpl != 0 && p->decls.data[in->tmpl].kind == DeclKind::VarTemplate) {
        // A variable template's specialization: named with its arguments, as a function
        // template's is; its scopes are read in the instance around it.
        u32 around = in->parent;
        if (!put_template_name(m, d.name, m->inst, true)) return false;
        if (!put_scope(m, var, around)) return false;
    } else {
        put_name(m, ident_text(s, d.name));
        u32 placed = d.scope;
        if (d.flags & kDeclLocal) {
            // (Declared extern in a block: the namespace's around it.)
            for (u32 steps = 0; placed != 0 && p->scopes.data[placed].kind != ScopeKind::Namespace && steps < 256; ++steps) placed = p->scopes.data[placed].parent;
            if (placed == 0) return false;
        }
        if (!put_scopes(m, placed, m->inst)) return false;
    }
    if (p->scopes.data[d.scope].kind == ScopeKind::Class) {
        u8 access = d.reserved & kDeclAccessMask;
        u32 owner = p->scopes.data[d.scope].owner;
        if (access == 0 || d.parent != owner) {
            // A static member's definition outside its class: its declaration in the class
            // says how it may be reached.
            const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
            u8 declared = 0;
            for (u32 x = latest != nullptr ? *latest : 0; x != 0 && declared == 0; x = p->decls.data[x].prev_named) {
                const Decl& other = p->decls.data[x];
                if (other.kind == DeclKind::Var && other.scope == d.scope && other.parent == owner) declared = other.reserved & kDeclAccessMask;
            }
            if (declared != 0) access = declared;
        }
        if (access == 0) return false;
        put(m, access == kDeclPrivate ? '0' : access == kDeclProtected ? '1' : '2');
    } else {
        put(m, '3');
    }
    if (c.kind == TypeKind::Array) {
        // An array is written as a pointer to its element would be, "PA" (to a const one,
        // "QB"), then the element, then the element's qualifiers again. An array of arrays is
        // not written yet.
        QualType element = canonical(s, c.a);
        u32 quals = qt_quals(element) | qt_quals(q);
        if (type_of(s, element).kind == TypeKind::Array) return put_array_of_arrays(m, q);
        if (type_of(s, element).kind == TypeKind::Function || (quals & kQualVolatile)) return false;
        put(m, (quals & kQualConst) ? str_lit("QB") : str_lit("PA"));
        if (!put_type(m, type_of(s, element).kind == TypeKind::Pointer ? element : element & ~kQualMask, false)) return false;
        put(m, qualifier_code(quals));
        return true;
    }
    if (c.kind == TypeKind::Function) return false;
    if (!put_type(m, q, false)) return false;
    // After the type: for a pointer or a reference, that it is a 64-bit one and the qualifiers
    // of what it points to; for anything else, the variable's own.
    bool pointer = c.kind == TypeKind::Pointer || c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef;
    if (pointer) put(m, 'E');
    put(m, qualifier_code(pointer ? qt_quals(canonical(s, c.a)) : qt_quals(q)));
    return true;
}

}  // namespace

namespace {

// Which of the function's scopes that can hold declarations the variable `var` is declared in,
// counted from 1 as clang's parser numbers them for Microsoft's names: the body, then each
// block, each "if", "while", "for", "switch" and handler, and each statement an "if", a
// "while" or a "do" governs (a block so governed counts twice: once for being governed, once
// as a block). What a "for" or a "switch" governs counts only if it is a block. The
// statements at `node` are in scope `current`; *opened is how many have been counted. True
// with *found when the variable's declaration is come to.
bool scope_of_local(const Parser* p, u32 node, u32 var, u32 current, u32* opened, u32* found, u32 depth) {
    if (node == 0 || depth > 256) return false;
    const Node& n = p->nodes.data[node];
    // A statement governed by an "if", a "while" or a "do": counted, and a block then counts itself.
    auto governed = [&](u32 child, u32 around) -> bool {
        if (child == 0) return false;
        u32 own = ++*opened;
        return scope_of_local(p, child, var, p->nodes.data[child].kind == NodeKind::Compound ? around : own, opened, found, depth + 1);
    };
    switch (n.kind) {
        case NodeKind::DeclStmt:
            if (var >= n.ref && var < n.extra) {
                *found = current;
                return true;
            }
            return false;
        case NodeKind::Body:
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (p->nodes.data[child].kind != NodeKind::MemInit && scope_of_local(p, child, var, current, opened, found, depth + 1)) return true;
            }
            return false;
        case NodeKind::Compound: {
            u32 own = ++*opened;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (scope_of_local(p, child, var, own, opened, found, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::If: {
            u32 own = ++*opened;
            // "if consteval": its blocks only. Else an initializer if it has one, the condition, then the statements.
            u32 heads = n.op >= 2 ? 0 : (n.reserved & 1) ? 2 : 1;
            u32 at = 0;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next, ++at) {
                if (at < heads ? scope_of_local(p, child, var, own, opened, found, depth + 1) : governed(child, own)) return true;
            }
            return false;
        }
        case NodeKind::While: {
            u32 own = ++*opened;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (child == n.last ? governed(child, own) : scope_of_local(p, child, var, own, opened, found, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::Switch:
        case NodeKind::For:
        case NodeKind::RangeFor: {
            u32 own = ++*opened;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (scope_of_local(p, child, var, own, opened, found, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::Do: return governed(n.first, current);
        case NodeKind::Handler:
        case NodeKind::SehExcept: {
            u32 own = ++*opened;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (scope_of_local(p, child, var, own, opened, found, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::Try:
        case NodeKind::SehTry:
        case NodeKind::SehFinally:
        case NodeKind::Label:
        case NodeKind::Case:
        case NodeKind::Default:
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (scope_of_local(p, child, var, current, opened, found, depth + 1)) return true;
            }
            return false;
        default: return false;  // an expression, or a statement with none inside (a lambda's body is another function's)
    }
}

}  // namespace

bool sema_mangle_static_local(Sema* s, u32 var, u32 fn, u32 inst, QualType type, Arena* out) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[var];
    if (d.name == 0 || d.name >= kNameSpecial) return false;
    u32 opened = 0;
    u32 scope = 0;
    if (!scope_of_local(p, p->decls.data[fn].init, var, 0, &opened, &scope, 0) || scope == 0) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    m.inst = inst;
    u64 start = out->pos;
    // The variable's name, the scope it is in (the function's own is written 1), the
    // function's whole name, then "4" and the variable's type as a variable of a namespace
    // has it.
    put(&m, '?');
    put_name(&m, ident_text(s, d.name));
    put(&m, '?');
    put_number(&m, static_cast<i64>(scope) + 1);
    put(&m, '?');
    // (In a function template's instance the program specializes itself, "template <> const
    // Desc& Get<int>() { static Desc D; ... }": the function named as that instance, as
    // sema_mangle names it.)
    u32 named = fn;
    if (p->decls.data[fn].kind == DeclKind::Function && (p->decls.data[fn].flags & kDeclSpecialization) && inst != 0) {
        u32 tmpl = s->insts.data[inst].tmpl;
        const Decl& td = p->decls.data[tmpl];
        if (tmpl != 0 && td.kind == DeclKind::FunctionTemplate && td.name == p->decls.data[fn].name && td.target != 0) named = td.target;
    }
    bool ok = mangle_function(&m, named);
    if (ok && type == 0) type = decl_type(s, var, inst);
    ok = ok && type != 0 && !is_unresolved(s, type);
    if (ok) {
        QualType q = canonical(s, type);
        const Type c = type_of(s, q);
        put(&m, str_lit("@4"));
        if (c.kind == TypeKind::Array) {
            // (An array, as a variable of a namespace that is one has it.)
            QualType element = canonical(s, c.a);
            u32 quals = qt_quals(element) | qt_quals(q);
            if (type_of(s, element).kind == TypeKind::Array) {
                ok = put_array_of_arrays(&m, q);
            } else {
                ok = type_of(s, element).kind != TypeKind::Function && !(quals & kQualVolatile);
                if (ok) put(&m, (quals & kQualConst) ? str_lit("QB") : str_lit("PA"));
                // (An element that is a const pointer is written as one, "Q".)
                ok = ok && put_type(&m, type_of(s, element).kind == TypeKind::Pointer ? element : element & ~kQualMask, false);
                if (ok) put(&m, qualifier_code(quals));
            }
        } else {
            ok = c.kind != TypeKind::Function && put_type(&m, q, false);
            bool pointer = c.kind == TypeKind::Pointer || c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef;
            if (ok && pointer) put(&m, 'E');
            if (ok) put(&m, qualifier_code(pointer ? qt_quals(canonical(s, c.a)) : qt_quals(q)));
        }
    }
    if (!ok) out->pos = start;
    return ok;
}

bool sema_mangle_class(Sema* s, QualType record, Arena* out) {
    if (record == 0 || is_unresolved(s, record) || canonical_type(s, record).kind != TypeKind::Record) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    u64 start = out->pos;
    // As a type it is its key's letter and then this.
    bool ok = put_type(&m, canonical(s, record) & ~kQualMask, false);
    if (!ok || out->pos - start < 2) {
        out->pos = start;
        return false;
    }
    u8* text = out->base + start;
    std::memmove(text, text + 1, out->pos - start - 1);
    --out->pos;
    return true;
}

bool sema_mangle_table(Sema* s, QualType record, const Entity* path, u32 path_len, bool vbtable, Arena* out) {
    if (record == 0 || is_unresolved(s, record) || canonical_type(s, record).kind != TypeKind::Record || path_len > 4) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    u64 start = out->pos;
    put(&m, vbtable ? str_lit("??_8") : str_lit("??_7"));
    // Each class as a type is its key's letter and then its name: the letters are taken out
    // once all is written (the names remembered for back-references point into the text).
    u64 letters[5] = {};
    u32 letter_count = 0;
    letters[letter_count++] = out->pos;
    bool ok = put_type(&m, canonical(s, record) & ~kQualMask, false);
    if (ok) put(&m, vbtable ? str_lit("7B") : str_lit("6B"));
    for (u32 i = 0; i < path_len && ok; ++i) {
        QualType named = type_record(s, tag_key(s, path[i].decl), path[i].inst);
        ok = named != 0 && !is_unresolved(s, named) && canonical_type(s, named).kind == TypeKind::Record;
        letters[letter_count++] = out->pos;
        ok = ok && put_type(&m, canonical(s, named) & ~kQualMask, false);
    }
    if (ok) put(&m, '@');
    if (!ok) {
        out->pos = start;
        return false;
    }
    for (u32 i = letter_count; i-- > 0;) {
        std::memmove(out->base + letters[i], out->base + letters[i] + 1, out->pos - letters[i] - 1);
        --out->pos;
    }
    return true;
}

bool sema_mangle_type(Sema* s, QualType type, Arena* out) {
    if (type == 0 || is_unresolved(s, type)) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    u64 start = out->pos;
    if (!put_type(&m, canonical(s, type), false) || out->pos == start) {
        out->pos = start;
        return false;
    }
    return true;
}

bool sema_mangle_special(Sema* s, QualType record, u32 kind, bool is_virtual, Arena* out) {
    if (record == 0 || is_unresolved(s, record) || canonical_type(s, record).kind != TypeKind::Record) return false;
    const Parser* p = s->p;
    const Type ct = canonical_type(s, record);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, ct.a, ct.d, &def, &env, &why) || p->decls.data[def].own_scope == 0) return false;
    QualType self = canonical(s, record) & ~kQualMask;
    QualType params[1] = {};
    u32 count = 0;
    QualType result = type_builtin(s, Builtin::Void);
    const char* code = "0";
    switch (kind) {
        case kSpecialDefault: break;
        case kSpecialCopy: params[count++] = type_reference(s, self | kQualConst, false); break;
        case kSpecialMove: params[count++] = type_reference(s, self, true); break;
        case kSpecialCopyAssign:
            code = "4";
            result = type_reference(s, self, false);
            params[count++] = type_reference(s, self | kQualConst, false);
            break;
        case kSpecialMoveAssign:
            code = "4";
            result = type_reference(s, self, false);
            params[count++] = type_reference(s, self, true);
            break;
        case kSpecialDestructor: code = "1"; break;
        default: return false;
    }
    bool special = kind != kSpecialCopyAssign && kind != kSpecialMoveAssign;
    Mangler m = {};
    m.s = s;
    m.out = out;
    m.inst = env;
    u64 start = out->pos;
    put(&m, str_lit("??"));
    put(&m, str_from_cstr(code));
    // The class's name and the scopes around it, as a member's.
    QualType function = type_function(s, result, params, count, 0);
    bool ok = put_scopes(&m, p->decls.data[def].own_scope, env);
    if (ok) {
        put(&m, is_virtual ? 'U' : 'Q');
        put(&m, 'E');
        put(&m, 'A');
        ok = put_function(&m, canonical_type(s, function), special, 0);
    }
    if (!ok) out->pos = start;
    return ok;
}

// A member of a class template's partial specialization defined outside it, "C<T, void>::f",
// which is placed among the class template's own: its declaration in the partial
// specialization, the one whose definition it is in `inst`. Else `fn` itself.
static u32 partial_member_declaration(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (inst == 0 || d.kind != DeclKind::Function || d.name == 0) return fn;
    u32 placed = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate ? d.parent : fn;
    const Decl& pd = p->decls.data[placed];
    const Scope& scope = p->scopes.data[pd.scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0 || pd.parent == scope.owner) return fn;
    // (A class template only ever declared, and defined by its specializations, lends the
    // first of those's scope to "A<T>::" qualifiers: the members defined outside any of them
    // are placed there.)
    // (An explicit specialization's too, when it is the first: "template <> struct
    // Impl<Seq<int>>" before "template <int... I> struct Impl<Seq<int, I...>>".)
    if ((p->decls.data[scope.owner].flags & kDeclSpecialization) && scope_lent_by_any(s, scope.owner) == 0) return fn;
    // (The partial specialization is what the instance it is a member of was made from.)
    for (u32 i = inst, depth = 0; i != 0 && depth < 4; i = s->insts.data[i].parent, ++depth) {
        u32 pattern = s->insts.data[i].pattern;
        if (pattern == 0 || p->decls.data[pattern].kind != DeclKind::Class || !(p->decls.data[pattern].flags & kDeclSpecialization) || is_explicit_specialization(s, pattern)) continue;
        u32 own = p->decls.data[pattern].own_scope;
        const u32* members = own != 0 ? p->names.find((u64{own} << 32) | pd.name) : nullptr;
        for (u32 y = members != nullptr ? *members : 0, count = 0; y != 0 && count < 64; y = p->decls.data[y].prev_named, ++count) {
            const Decl& yd = p->decls.data[y];
            if (yd.scope != own || yd.kind != pd.kind) continue;
            u32 member = yd.kind == DeclKind::FunctionTemplate ? yd.target : y;
            if (member != 0 && member != fn && definition_of(s, member, inst) == fn) return member;
        }
        break;
    }
    return fn;
}

u32 member_declaration(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const Scope& scope = p->scopes.data[p->decls.data[fn].scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0) return fn;
    u32 declared = in_class_declaration(s, fn, scope.owner, inst);
    return declared != 0 ? declared : fn;
}

// For a function or static data member defined outside an explicit specialization of a class template whose name the
// parser read as the template's ("TStaticGetTypeLayoutHelper<TIndexedPtr<FShaderType>>::Do()",
// through an alias template): the specialization's own member it defines, of its name and as
// many parameters. 0 if there is none.
static u32 specialization_member(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.kind != DeclKind::Function && d.kind != DeclKind::Var) || inst == 0 || (d.flags & kDeclSpecialization)) return 0;
    const Scope& scope = p->scopes.data[d.scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0 || !(p->decls.data[scope.owner].flags & (kDeclTemplated | kDeclSpecialization))) return 0;
    u32 def = s->insts.data[inst].pattern;
    // (Its class as the instance has it: an explicit specialization, or a partial one the parser
    // did not file the definition under.)
    if (def == 0 || def == scope.owner || p->decls.data[def].kind != DeclKind::Class || !(p->decls.data[def].flags & kDeclSpecialization)) return 0;
    if (d.kind == DeclKind::Var) {
        // (A static data member: the specialization's of its name.)
        for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
            if (p->decls.data[child].kind == DeclKind::Var && p->decls.data[child].name == d.name) return child;
        }
        return 0;
    }
    QualType type = decl_type(s, decl, inst);
    if (type == 0 || is_unresolved(s, type)) type = decl_type(s, decl, 0);  // (its count of parameters, as written)
    u32 count = type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Function ? canonical_type(s, type).c : 0xFFFFFFFFu;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& cd = p->decls.data[child];
        if (cd.kind != DeclKind::Function || cd.name != d.name || (cd.flags & (kDeclTemplated | kDeclFriend))) continue;
        QualType ct = decl_type(s, child, inst);
        if (ct == 0 || is_unresolved(s, ct)) ct = decl_type(s, child, 0);
        if (ct != 0 && !is_unresolved(s, ct) && canonical_type(s, ct).kind == TypeKind::Function && canonical_type(s, ct).c == count) return child;
    }
    return 0;
}

u32 sema_specialization_member(Sema* s, u32 decl, u32 inst) { return specialization_member(s, decl, inst); }

bool sema_mangle(Sema* s, u32 decl, u32 inst, Arena* out) {
    const Parser* p = s->p;
    // (Named as the explicit specialization's member it defines.)
    if (u32 own = specialization_member(s, decl, inst); own != 0) return sema_mangle(s, own, inst, out) || sema_mangle(s, own, 0, out);
    if (p->decls.data[decl].kind == DeclKind::Function && (p->decls.data[decl].flags & kDeclSpecialization) && inst != 0) {
        // A function template's instance the program specializes itself: named as the
        // instance, by the template's own function.
        u32 tmpl = s->insts.data[inst].tmpl;
        const Decl& td = p->decls.data[tmpl];
        if (tmpl != 0 && td.kind == DeclKind::FunctionTemplate && td.name == p->decls.data[decl].name && td.target != 0) decl = td.target;
    }
    decl = partial_member_declaration(s, decl, inst);
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function && d.kind != DeclKind::Var) return false;
    // (A member function defined for one instance of its class template, "template <> void
    // C<int>::f() {}", is that instance's member like any other.)
    // (And a static data member so defined, "template <> const FTransform3f FTransform3f::Identity(...);".)
    bool for_instance = (d.kind == DeclKind::Function || d.kind == DeclKind::Var) && (d.flags & kDeclSpecialization) && inst != 0 &&
                        specialized_member_inst(s, decl) == inst;
    // (So is a variable template's specialization chosen for an instance, "template <class T>
    // constexpr X v<T*> = ...": named as the template's instance.)
    if (d.kind == DeclKind::Var && (d.flags & kDeclSpecialization) && inst != 0 && s->insts.data[inst].pattern == decl && s->insts.data[inst].tmpl != 0 &&
        p->decls.data[s->insts.data[inst].tmpl].kind == DeclKind::VarTemplate) {
        for_instance = true;
    }
    if ((d.flags & kDeclSpecialization) && !for_instance) return false;
    // (A function declared in a block is the namespace's: named as that one.)
    bool local_function = d.kind == DeclKind::Function && (d.flags & kDeclLocal) && !(d.flags & (kDeclLambda | kDeclHidden | kDeclTemplated));
    // (So is a variable declared extern in a block.)
    bool local_extern = d.kind == DeclKind::Var && (d.flags & kDeclLocal) && !(d.flags & (kDeclHidden | kDeclLambda)) && variable_is_extern(s, decl);
    if ((d.flags & (kDeclLocal | kDeclHidden | kDeclLambda)) && !local_function && !local_extern) return false;
    // A member of a class template, or a function template's function, is named in an instance.
    if (inst == 0 && ((d.flags & kDeclTemplated) || decl_is_dependent(s, decl))) return false;
    for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
        const Inst& in = s->insts.data[i];
        if (in.flags & (kInstDependent | kInstRaw)) return false;
        for (u32 k = 0; k < in.arg_count; ++k) {
            if (arg_is_dependent(s, s->targs.data[in.first_arg + k])) return false;
        }
        for (u32 k = 0; k < in.bind_count; ++k) {
            if (arg_is_dependent(s, s->targs.data[in.first_bind + k])) return false;
        }
    }
    Mangler m = {};
    m.s = s;
    m.out = out;
    m.inst = inst;
    u64 start = out->pos;
    bool ok = false;
    // A function declared static is the translation unit's own, and is mangled whatever
    // linkage is asked for around it.
    u32 first = d.kind == DeclKind::Function ? first_declaration(s, decl) : decl;
    const DeclSyntax* sx = syntax_or_null(s, first);
    bool internal = d.kind == DeclKind::Function && sx != nullptr && (sx->extra & kSyntaxStatic) != 0;
    // (A variable declared extern "C" keeps the name where it is defined without saying so.)
    bool c_linkage = (p->decls.data[first].reserved & kDeclCLinkage) != 0;
    if (!c_linkage && d.kind == DeclKind::Var && p->scopes.data[d.scope].kind == ScopeKind::Namespace) {
        u32 all[16] = {};
        u32 count = sema_redeclarations(s, decl, all, 16);
        for (u32 i = 0; i < count && !c_linkage; ++i) c_linkage = (p->decls.data[all[i]].reserved & kDeclCLinkage) != 0;
    }
    // (An operator function's name is not one C has: it is mangled as C++'s in "extern "C"" too.)
    if (c_linkage && (d.name == 0 || d.name >= kNameSpecial)) c_linkage = false;
    if (c_linkage && !internal) {
        // C linkage: the name itself.
        if (d.name != 0 && d.name < kNameSpecial && p->scopes.data[d.scope].kind == ScopeKind::Namespace) {
            put(&m, ident_text(s, d.name));
            ok = true;
        }
    } else if (d.kind == DeclKind::Function) {
        ok = mangle_function(&m, decl);
    } else {
        ok = mangle_variable(&m, decl);
    }
    if (!ok) out->pos = start;
    return ok;
}

Str sema_dump_mangled(Sema* s, Arena* arena) {
    const Parser* p = s->p;
    u64 start = arena->pos;
    // Every record laid out first, for the specializations that instantiates: their members
    // are named below. What it writes is dropped.
    // Every body typed too, which finds the function templates' specializations that calls
    // resolved to and the classes only a body names.
    sema_dump_layouts(s, arena);
    sema_dump_expression_types(s, arena);
    arena->pos = start;
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Function && d.kind != DeclKind::Var) continue;
        ScopeKind where = p->scopes.data[d.scope].kind;
        if (where != ScopeKind::Namespace && where != ScopeKind::Class) continue;
        if (sema_mangle(s, decl, 0, arena)) *static_cast<char*>(arena_push(arena, 1, 1)) = '\n';
    }
    // The members of the class template specializations that were instantiated: the functions
    // and static variables each one's definition declares.
    for (u32 inst = 1; inst < s->insts.count; ++inst) {
        const Inst in = s->insts.data[inst];
        if (!(in.flags & kInstChosen) || (in.flags & (kInstDependent | kInstRaw)) || in.pattern == 0 || in.arg_count == 0 || in.parent != 0) continue;
        if (in.tmpl == 0 || p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate || p->decls.data[in.pattern].kind != DeclKind::Class) continue;
        bool known = true;
        for (u32 i = 0; i < in.arg_count && known; ++i) known = !arg_is_dependent(s, s->targs.data[in.first_arg + i]);
        if (!known) continue;
        for (u32 member = p->decls.data[in.pattern].first_child; member != 0; member = p->decls.data[member].next) {
            const Decl& d = p->decls.data[member];
            if (d.kind != DeclKind::Function && d.kind != DeclKind::Var) continue;
            if (p->scopes.data[d.scope].owner != in.pattern) continue;
            if (sema_mangle(s, member, inst, arena)) *static_cast<char*>(arena_push(arena, 1, 1)) = '\n';
        }
    }
    // The function templates' specializations that calls resolved to.
    for (u32 i = 0; i < s->body_insts.count; ++i) {
        Entity body = s->body_insts.data[i];
        const Inst& in = s->insts.data[body.inst];
        if (in.tmpl == 0 || p->decls.data[in.tmpl].kind != DeclKind::FunctionTemplate) continue;
        if (sema_mangle(s, body.decl, body.inst, arena)) *static_cast<char*>(arena_push(arena, 1, 1)) = '\n';
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

}  // namespace uc
