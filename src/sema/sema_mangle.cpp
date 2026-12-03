// Microsoft C++ name mangling for x64, as cl.exe and clang-cl write the names of functions and
// variables in object files: "?f@S@N@@QEBAHH@Z" for "int N::S::f(int) const".
//
// A name is "?", the entity's own name, the names of what it is inside from the innermost out,
// "@", and then what it is: for a function its kind, calling convention, return type and
// parameter types; for a variable its storage and type. A name or a parameter type written
// before is written again as one digit, its place among the first ten.
//
// What is mangled so far: functions and variables that are not templates and are not inside
// one, with built-in types, pointers, references, classes, enums and pointers to functions.
// Anything else (a template's specialization, an array type, an unnamed namespace, a member
// pointer) is not mangled: sema_mangle says so, and nothing is guessed.
#include "sema/sema_internal.h"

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

// The names of what `decl` is declared inside, innermost first, and the "@" that ends them.
// False for anything inside a function, a template or an unnamed namespace.
bool put_scope(Mangler* m, u32 decl) {
    const Parser* p = m->s->p;
    u32 sc = p->decls.data[decl].scope;
    for (u32 steps = 0; sc != 0 && p->scopes.data[sc].parent != 0; ++steps) {
        const Scope& scope = p->scopes.data[sc];
        if (steps > 64 || scope.owner == 0) return false;
        if (scope.kind != ScopeKind::Namespace && scope.kind != ScopeKind::Class) return false;
        const Decl& owner = p->decls.data[scope.owner];
        if (owner.name == 0 || owner.name >= kNameSpecial) return false;
        if (scope.kind == ScopeKind::Class && (owner.flags & (kDeclTemplated | kDeclSpecialization))) return false;
        put_name(m, ident_text(m->s, owner.name));
        sc = owner.scope;
    }
    put(m, '@');
    return true;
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

// A function type after "P6" or the function's kind: calling convention, return type, the
// parameters and "Z". `special` for a constructor or destructor, which returns nothing: "@".
// `fn` is the declaration, where there is one: a parameter that is a pointer keeps the
// qualifiers it is declared with ("T* const p" is "Q"), which the function's type does not hold.
bool put_function(Mangler* m, const Type& ft, bool special, u32 fn = 0) {
    Sema* s = m->s;
    put(m, 'A');  // __cdecl, the only convention on x64
    if (special) {
        put(m, '@');
    } else {
        QualType result = canonical(s, ft.a);
        const Type rc = type_of(s, result);
        // A class or an enum returned by value is written with its qualifiers before it.
        if (rc.kind == TypeKind::Record || rc.kind == TypeKind::Enum) {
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
            if (declared != 0) {
                QualType written = decl_type(s, declared, 0);
                if (written != 0 && !is_unresolved(s, written)) own = qt_quals(canonical(s, written)) & (kQualConst | kQualVolatile);
                declared = p->decls.data[declared].next;
            }
            // A parameter's own qualifiers are dropped, but for a pointer's, which the name
            // keeps ("T* const p" is "Q"); an array is a pointer to its element and a function
            // a pointer to it.
            QualType param = canonical(s, s->type_lists.data[ft.b + i]) & ~kQualMask;
            const Type pc = type_of(s, param);
            if (pc.kind == TypeKind::Array) param = canonical(s, type_pointer(s, pc.a));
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
            if (!put_type(m, type_of(s, param).kind == TypeKind::Pointer ? key : param, false)) return false;
            if (m->out->pos - before > 1 && m->type_count < 10) m->types[m->type_count++] = key;
        }
        put(m, (ft.flags & kTypeVariadic) ? 'Z' : '@');
    }
    put(m, 'Z');
    return true;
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
            if (pc.kind == TypeKind::Array || pc.kind == TypeKind::MemberPointer) return false;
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
                return put_function(m, pc, false);
            }
            put(m, 'E');  // a 64-bit pointer
            put(m, qualifier_code(qt_quals(pointee)));
            return put_type(m, pointee & ~kQualMask, false);
        }
        case TypeKind::Record:
        case TypeKind::Enum: {
            if (c.d != 0) return false;  // a template's specialization, or a member of one
            const Decl& d = p->decls.data[c.a];
            if (d.name == 0 || d.name >= kNameSpecial || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal))) return false;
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
            put_name(m, ident_text(s, d.name));
            return put_scope(m, c.a);
        }
        default: return false;
    }
}

// The declaration of member function `fn` inside its class: itself, or for a definition
// written outside the class, the declaration there with the same type.
u32 in_class_declaration(Sema* s, u32 fn, u32 cls) {
    const Parser* p = s->p;
    if (p->decls.data[fn].parent == cls) return fn;
    QualType type = decl_type(s, fn, 0);
    if (type == 0 || is_unresolved(s, type)) return 0;
    const u32* latest = p->names.find((u64{p->decls.data[fn].scope} << 32) | p->decls.data[fn].name);
    for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (x == fn || d.kind != DeclKind::Function || d.parent != cls) continue;
        QualType other = decl_type(s, x, 0);
        if (other != 0 && !is_unresolved(s, other) && canonical(s, other) == canonical(s, type)) return x;
    }
    return 0;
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
    // (A conversion function is "B" and the type it converts to, which its declared type does
    // not hold here: not mangled yet.)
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

bool mangle_function(Mangler* m, u32 fn) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    QualType type = decl_type(s, fn, 0);
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function) return false;
    const Scope& scope = p->scopes.data[d.scope];
    bool is_member = scope.kind == ScopeKind::Class;
    if (d.flags & kDeclFriend) return false;  // a member of the namespace around its class: not followed
    put(m, '?');
    if (d.name != 0 && d.name < kNameSpecial) {
        put_name(m, ident_text(s, d.name));
    } else {
        const char* code = operator_code(d.name);
        if (code == nullptr) return false;
        put(m, '?');
        put(m, str_from_cstr(code));
    }
    if (!put_scope(m, fn)) return false;
    bool special = d.name == kNameConstructor || d.name == kNameDestructor;
    if (!is_member) {
        put(m, 'Y');
        return put_function(m, ft, false, fn);
    }
    // A member: by its access, and whether it is static or virtual.
    u32 declared = in_class_declaration(s, fn, scope.owner);
    if (declared == 0) return false;
    const DeclSyntax* sx = syntax_or_null(s, declared);
    u32 extra = sx != nullptr ? sx->extra : 0;
    u8 access = p->decls.data[declared].reserved & kDeclAccessMask;
    if (access == 0) return false;
    char code = access == kDeclPrivate ? 'A' : access == kDeclProtected ? 'I' : 'Q';
    bool is_static = (extra & kSyntaxStatic) != 0 || d.name == kNameOperatorNew || d.name == kNameOperatorDelete ||
                     d.name == kNameOperatorNewArray || d.name == kNameOperatorDeleteArray;
    bool is_virtual = (extra & (kSyntaxVirtual | kSyntaxOverride | kSyntaxFinal)) != 0;
    if (is_static) code = static_cast<char>(code + 2);
    if (is_virtual) code = static_cast<char>(code + 4);
    put(m, code);
    if (!is_static) {
        if (ft.flags & (kTypeRefLValue | kTypeRefRValue)) return false;
        put(m, 'E');
        put(m, qualifier_code(((ft.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((ft.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u)));
    }
    return put_function(m, ft, special, fn);
}

bool mangle_variable(Mangler* m, u32 var) {
    Sema* s = m->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[var];
    if (d.name == 0 || d.name >= kNameSpecial) return false;
    QualType type = decl_type(s, var, 0);
    if (type == 0 || is_unresolved(s, type)) return false;
    QualType q = canonical(s, type);
    const Type c = type_of(s, q);
    // A const variable of a namespace is the translation unit's own: its name is not mangled
    // for anyone else, and is not written here.
    bool own_const = c.kind == TypeKind::Pointer ? (qt_quals(q) & kQualConst) != 0 : (qt_quals(q) & kQualConst) != 0;
    if (p->scopes.data[d.scope].kind != ScopeKind::Class && own_const) return false;
    put(m, '?');
    put_name(m, ident_text(s, d.name));
    if (!put_scope(m, var)) return false;
    if (p->scopes.data[d.scope].kind == ScopeKind::Class) {
        u8 access = d.reserved & kDeclAccessMask;
        if (access == 0) return false;
        put(m, access == kDeclPrivate ? '0' : access == kDeclProtected ? '1' : '2');
    } else {
        put(m, '3');
    }
    if (c.kind == TypeKind::Array || c.kind == TypeKind::Function) return false;
    if (!put_type(m, q, false)) return false;
    // After the type: for a pointer or a reference, that it is a 64-bit one and the qualifiers
    // of what it points to; for anything else, the variable's own.
    bool pointer = c.kind == TypeKind::Pointer || c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef;
    if (pointer) put(m, 'E');
    put(m, qualifier_code(pointer ? qt_quals(canonical(s, c.a)) : qt_quals(q)));
    return true;
}

}  // namespace

bool sema_mangle(Sema* s, u32 decl, Arena* out) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function && d.kind != DeclKind::Var) return false;
    if (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclLocal | kDeclHidden | kDeclLambda)) return false;
    if (decl_is_dependent(s, decl)) return false;
    Mangler m = {};
    m.s = s;
    m.out = out;
    u64 start = out->pos;
    bool ok = false;
    // A function declared static is the translation unit's own, and is mangled whatever
    // linkage is asked for around it.
    const DeclSyntax* sx = syntax_or_null(s, decl);
    bool internal = d.kind == DeclKind::Function && sx != nullptr && (sx->extra & kSyntaxStatic) != 0;
    if ((d.reserved & kDeclCLinkage) && !internal) {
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
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Function && d.kind != DeclKind::Var) continue;
        ScopeKind where = p->scopes.data[d.scope].kind;
        if (where != ScopeKind::Namespace && where != ScopeKind::Class) continue;
        if (sema_mangle(s, decl, arena)) *static_cast<char*>(arena_push(arena, 1, 1)) = '\n';
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

}  // namespace uc
