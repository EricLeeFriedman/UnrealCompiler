// The type table: types made once and named by index, each with its canonical form; and how
// clang prints them.
#include <cstring>

#include "base/hash.h"
#include "sema/sema_internal.h"

namespace uc {

namespace {

u64 type_key(TypeKind kind, Builtin builtin, u16 flags, u32 a, u32 b, u32 c, u32 d, const QualType* params, u32 count) {
    u64 h = hash_u64((u64{static_cast<u8>(kind)} << 56) | (u64{static_cast<u8>(builtin)} << 48) | (u64{flags} << 32) | a);
    h = hash_u64(h ^ ((u64{b} << 32) | c));
    if (d != 0) h = hash_u64(h ^ (u64{d} << 20));
    if (count != 0) h = hash_bytes(params, u64{count} * sizeof(QualType), h);
    return h;
}

bool same_type(const Sema* s, const Type& t, TypeKind kind, Builtin builtin, u16 flags, u32 a, u32 b, u32 c, u32 d,
               const QualType* params, u32 count) {
    if (t.kind != kind || t.builtin != builtin || (t.flags & ~kTypeUnresolvedPart) != flags || t.a != a || t.d != d) return false;
    if (kind == TypeKind::Function) {
        return t.c == c && (count == 0 || std::memcmp(s->type_lists.data + t.b, params, u64{count} * sizeof(QualType)) == 0);
    }
    return t.b == b && t.c == c;
}

bool part_unresolved(const Sema* s, QualType t) { return t != 0 && is_unresolved(s, t); }

// Finds or makes a type. `canonical` is what the type is without sugar, made by the caller;
// 0 means the type is its own canonical form.
QualType make(Sema* s, TypeKind kind, Builtin builtin, u16 flags, u32 a, u32 b, u32 c, const QualType* params, u32 count,
              QualType canonical_of, u32 d = 0) {
    u64 key = type_key(kind, builtin, flags, a, b, c, d, params, count);
    const u32 found = s->type_hash.find(key, [&](u32 i) { return same_type(s, s->types.data[i], kind, builtin, flags, a, b, c, d, params, count); });
    if (found != HashIndex::kNone) return found << 4;
    Type t = {};
    t.kind = kind;
    t.builtin = builtin;
    t.flags = flags;
    t.a = a;
    t.b = b;
    t.c = c;
    t.d = d;
    if (kind == TypeKind::Function) {
        t.b = s->type_lists.count;
        if (count != 0) s->type_lists.append(params, count);
    }
    // (A type is named by its index shifted past the four qualifier bits: past 2^28 types the name
    // would wrap and mean another type, a miscompile, so that is fatal.)
    if (s->types.count >= (u32{1} << 28)) UC_FATAL("too many types: a type's index no longer fits beside its qualifier bits");
    u32 index = s->types.push(t);
    s->type_hash.add(key, index);
    ++s->stats.types;
    Type* made = &s->types.data[index];
    made->canonical = canonical_of != 0 ? canonical_of : index << 4;
    // Whether an unresolved type is part of it.
    bool unresolved = kind == TypeKind::Unresolved;
    switch (kind) {
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: case TypeKind::Array: case TypeKind::Vector: case TypeKind::Complex:
            unresolved = part_unresolved(s, a);
            break;
        case TypeKind::Param: case TypeKind::DependentArray: case TypeKind::DependentVector: case TypeKind::PackExpansion: unresolved = true; break;
        case TypeKind::Record:
        case TypeKind::Enum: unresolved = d != 0 && (s->insts.data[d].flags & kInstDependent) != 0; break;
        case TypeKind::MemberPointer: unresolved = part_unresolved(s, a) || part_unresolved(s, b); break;
        case TypeKind::Typedef: unresolved = part_unresolved(s, b); break;
        case TypeKind::Written: unresolved = part_unresolved(s, a); break;
        case TypeKind::Function:
            unresolved = part_unresolved(s, a);
            for (u32 i = 0; i < count && !unresolved; ++i) unresolved = part_unresolved(s, params[i]);
            if (flags & kTypeNoexceptParam) unresolved = true;
            break;
        default: break;
    }
    if (unresolved && kind != TypeKind::Unresolved) s->types.data[index].flags |= kTypeUnresolvedPart;
    return index << 4;
}

}  // namespace


QualType type_builtin(Sema* s, Builtin b) { return s->builtin[static_cast<u32>(b)]; }

QualType type_pointer(Sema* s, QualType pointee, u16 width) {
    QualType canon = canonical(s, pointee);
    QualType c = canon == pointee ? 0 : type_pointer(s, canon, width);
    return make(s, TypeKind::Pointer, Builtin::None, width, pointee, 0, 0, nullptr, 0, c);
}

QualType type_reference(Sema* s, QualType referee, bool rvalue) {
    // Reference collapsing: & & is &, && & is &, & && is &, && && is &&.
    const Type& r = type_of(s, referee);
    if (r.kind == TypeKind::LValueRef || r.kind == TypeKind::RValueRef || canonical_type(s, referee).kind == TypeKind::LValueRef ||
        canonical_type(s, referee).kind == TypeKind::RValueRef) {
        const Type& inner = canonical_type(s, referee);
        bool both_rvalue = rvalue && inner.kind == TypeKind::RValueRef;
        return type_reference(s, inner.a, both_rvalue);
    }
    QualType canon = canonical(s, referee);
    QualType c = canon == referee ? 0 : type_reference(s, canon, rvalue);
    return make(s, rvalue ? TypeKind::RValueRef : TypeKind::LValueRef, Builtin::None, 0, referee, 0, 0, nullptr, 0, c);
}

QualType type_member_pointer(Sema* s, QualType pointee, QualType cls) {
    QualType canon_pointee = canonical(s, pointee);
    QualType canon_cls = canonical(s, cls);
    QualType c = canon_pointee == pointee && canon_cls == cls ? 0 : type_member_pointer(s, canon_pointee, canon_cls);
    return make(s, TypeKind::MemberPointer, Builtin::None, 0, pointee, cls, 0, nullptr, 0, c);
}

QualType type_array(Sema* s, QualType element, u64 bound, bool incomplete) {
    u32 b = incomplete ? 0 : static_cast<u32>(bound > 0xFFFFFFFFull ? 0xFFFFFFFFull : bound);
    u16 flags = incomplete ? kTypeIncomplete : 0;
    QualType canon = canonical(s, element);
    QualType c = canon == element ? 0 : type_array(s, canon, bound, incomplete);
    return make(s, TypeKind::Array, Builtin::None, flags, element, b, 0, nullptr, 0, c);
}

QualType without_quals(Sema* s, QualType type, u32 remove) {
    const QualType whole = canonical(s, type);
    const Type t = type_of(s, whole);
    if (t.kind == TypeKind::DependentArray) return type_dependent_array(s, without_quals(s, t.a, remove), t.b);
    if (t.kind != TypeKind::Array) return whole & ~remove;
    return type_array(s, without_quals(s, t.a, remove), t.b, (t.flags & kTypeIncomplete) != 0);
}

QualType type_function(Sema* s, QualType ret, const QualType* params, u32 count, u16 flags, u32 d) {
    // The canonical type has no sugar, and no top-level qualifiers on its parameters.
    bool sugared = canonical(s, ret) != ret;
    for (u32 i = 0; i < count && !sugared; ++i) sugared = (canonical(s, params[i]) & ~kQualMask) != params[i];
    QualType c = 0;
    if (sugared) {
        Temp temp = temp_begin(&s->scratch);
        QualType* canon = push_array<QualType>(&s->scratch, count + 1);
        for (u32 i = 0; i < count; ++i) canon[i] = canonical(s, params[i]) & ~kQualMask;
        c = type_function(s, canonical(s, ret), canon, count, flags, d);
        temp_end(temp);
    }
    return make(s, TypeKind::Function, Builtin::None, flags, ret, 0, count, params, count, c, d);
}

QualType type_without_noexcept(Sema* s, QualType type) {
    QualType c = canonical(s, type);
    const Type f = type_of(s, c);
    if (f.kind != TypeKind::Function || !(f.flags & (kTypeNoexcept | kTypeVectorcall)) || (f.flags & kTypeUnresolvedPart)) return c;
    return canonical(s, type_function(s, f.a, s->type_lists.data + f.b, f.c, static_cast<u16>(f.flags & ~(kTypeNoexcept | kTypeVectorcall))));
}

bool function_given_to(Sema* s, QualType given, QualType wanted) {
    const QualType has = canonical(s, given) & ~kQualMask;
    wanted = canonical(s, wanted) & ~kQualMask;
    if (has == wanted) return true;
    const bool more = (type_of(s, wanted).flags & kTypeNoexcept) != 0 && (type_of(s, has).flags & (kTypeNoexcept | kTypeUnresolvedPart)) == 0;
    return !more && type_without_noexcept(s, has) == type_without_noexcept(s, wanted);
}

QualType type_record(Sema* s, u32 class_decl, u32 inst) {
    // (A base that is a lambda's closure has no class: BaseSpec and BasePlace hold the closure's
    // type in place of the instance, which is the base's type.)
    if (class_decl == 0 && inst != 0) return inst;
    return make(s, TypeKind::Record, Builtin::None, 0, class_decl, 0, 0, nullptr, 0, 0, inst);
}

QualType type_enum(Sema* s, u32 enum_decl, u32 inst) { return make(s, TypeKind::Enum, Builtin::None, 0, enum_decl, 0, 0, nullptr, 0, 0, inst); }

QualType type_typedef(Sema* s, u32 typedef_decl, QualType underlying, u32 inst) {
    QualType c = canonical(s, underlying);
    return make(s, TypeKind::Typedef, Builtin::None, 0, typedef_decl, underlying, 0, nullptr, 0, c, inst);
}

QualType type_variable_array(Sema* s, QualType element, u32 bound_node) {
    QualType canon = canonical(s, element);
    QualType c = canon == element ? 0 : type_variable_array(s, canon, bound_node);
    return make(s, TypeKind::Array, Builtin::None, kTypeVariable, element, bound_node, 0, nullptr, 0, c);
}

QualType type_param(Sema* s, u32 param) { return make(s, TypeKind::Param, Builtin::None, 0, param, 0, 0, nullptr, 0, 0); }

QualType type_dependent_array(Sema* s, QualType element, u32 param) {
    QualType canon = canonical(s, element);
    QualType c = canon == element ? 0 : type_dependent_array(s, canon, param);
    return make(s, TypeKind::DependentArray, Builtin::None, 0, element, param, 0, nullptr, 0, c);
}

QualType type_dependent_vector(Sema* s, QualType element, u32 param, bool counts_bytes) {
    QualType canon = canonical(s, element);
    QualType c = canon == element ? 0 : type_dependent_vector(s, canon, param, counts_bytes);
    return make(s, TypeKind::DependentVector, Builtin::None, counts_bytes ? kTypeCountsBytes : 0, element, param, 0, nullptr, 0, c);
}

QualType type_pack_expansion(Sema* s, QualType pattern) {
    QualType canon = canonical(s, pattern);
    QualType c = canon == pattern ? 0 : type_pack_expansion(s, canon);
    return make(s, TypeKind::PackExpansion, Builtin::None, 0, pattern, 0, 0, nullptr, 0, c);
}

QualType type_closure(Sema* s, u32 lambda, u32 inst, u32 bind) { return make(s, TypeKind::Closure, Builtin::None, 0, lambda, bind, 0, nullptr, 0, 0, inst); }

QualType type_vector(Sema* s, QualType element, u32 bytes) {
    QualType canon = canonical(s, element);
    QualType c = canon == element ? 0 : type_vector(s, canon, bytes);
    return make(s, TypeKind::Vector, Builtin::None, 0, element, bytes, 0, nullptr, 0, c);
}

QualType type_complex(Sema* s, QualType element) {
    QualType canon = canonical(s, element) & ~kQualMask;
    QualType c = canon == element ? 0 : type_complex(s, canon);
    return make(s, TypeKind::Complex, Builtin::None, 0, element, 0, 0, nullptr, 0, c);
}

QualType type_bit_int(Sema* s, u32 width, bool is_signed) {
    return make(s, TypeKind::Builtin, is_signed ? Builtin::BitInt : Builtin::UBitInt, 0, width, 0, 0, nullptr, 0, 0);
}

QualType type_written(Sema* s, QualType type, u32 first, u32 end, u32 inst) {
    if (type == 0) return 0;
    return make(s, TypeKind::Written, Builtin::None, 0, type, first, end, nullptr, 0, canonical(s, type), inst);
}

QualType type_unresolved(Sema* s, Why why, u32 tok) {
    return make(s, TypeKind::Unresolved, Builtin::None, 0, static_cast<u32>(why), tok, 0, nullptr, 0, 0);
}

QualType add_quals(Sema* s, QualType t, u32 quals) {
    if (quals == 0 || t == 0) return t;
    const Type& ty = type_of(s, t);
    if (ty.kind == TypeKind::Array) {
        return type_array(s, add_quals(s, ty.a, quals), ty.b, (ty.flags & kTypeIncomplete) != 0) | qt_quals(t);
    }
    // (A name for an array, "typedef uint8 Hash[20]; const Hash h;": its elements are what
    // is qualified, as an array's written out are.)
    if (ty.kind != TypeKind::Unresolved && ty.canonical != 0 && type_of(s, ty.canonical).kind == TypeKind::Array) {
        const Type ac = type_of(s, ty.canonical);
        return type_array(s, add_quals(s, ac.a, quals | qt_quals(t)), ac.b, (ac.flags & kTypeIncomplete) != 0);
    }
    // (A function type or a reference qualified through a name for it, "const T" with T int():
    // the qualifiers are ignored.)
    if (ty.kind != TypeKind::Unresolved && ty.kind != TypeKind::Param) {
        TypeKind ck = ty.canonical != 0 ? type_of(s, ty.canonical).kind : ty.kind;
        if (ck == TypeKind::Function || ck == TypeKind::LValueRef || ck == TypeKind::RValueRef) return t;
    }
    return t | quals;
}

Why unresolved_why(const Sema* s, QualType t) {
    for (u32 steps = 0; t != 0 && steps < 64; ++steps) {
        const Type& ty = type_of(s, t);
        switch (ty.kind) {
            case TypeKind::Unresolved: return static_cast<Why>(ty.a);
            case TypeKind::Param: return Why::Dependent;
            case TypeKind::Record:
            case TypeKind::Enum: {
                // An instance with an argument that is not known: that argument's reason.
                if (ty.d == 0) return Why::None;
                for (u32 i = ty.d; i != 0; i = s->insts.data[i].parent) {
                    const Inst& in = s->insts.data[i];
                    if (!(in.flags & kInstDependent)) continue;
                    for (u32 k = 0; k < in.arg_count; ++k) {
                        const TArg& arg = s->targs.data[in.first_arg + k];
                        if (arg.kind == ArgKind::Type && is_unresolved(s, arg.type)) {
                            Why inner = unresolved_why(s, arg.type);
                            if (inner != Why::None) return inner;
                        }
                        if (arg.kind == ArgKind::Dependent && static_cast<Why>(arg.value) != Why::None) return static_cast<Why>(arg.value);
                    }
                    return Why::Dependent;
                }
                return Why::None;
            }
            case TypeKind::DependentArray: case TypeKind::DependentVector: case TypeKind::PackExpansion:
            case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: case TypeKind::Array: case TypeKind::Vector: case TypeKind::Complex:
                if ((ty.kind == TypeKind::DependentArray || ty.kind == TypeKind::DependentVector || ty.kind == TypeKind::PackExpansion) && !part_unresolved(s, ty.a)) return Why::Dependent;
                t = ty.a;
                break;
            case TypeKind::MemberPointer: t = part_unresolved(s, ty.a) ? ty.a : ty.b; break;
            case TypeKind::Typedef: t = ty.b; break;
            case TypeKind::Written: t = ty.a; break;
            case TypeKind::Function: {
                if (part_unresolved(s, ty.a)) {
                    t = ty.a;
                    break;
                }
                QualType next = 0;
                for (u32 i = 0; i < ty.c && next == 0; ++i) {
                    if (part_unresolved(s, s->type_lists.data[ty.b + i])) next = s->type_lists.data[ty.b + i];
                }
                t = next;
                break;
            }
            default: return Why::None;
        }
    }
    return Why::None;
}

// ---- sizes ----------------------------------------------------------------------------------

u32 builtin_size(Builtin b) {
    switch (b) {
        case Builtin::Bool: case Builtin::Char: case Builtin::SChar: case Builtin::UChar: case Builtin::Char8: return 1;
        case Builtin::WChar: case Builtin::Char16: case Builtin::Short: case Builtin::UShort: case Builtin::Float16:
        case Builtin::BFloat16: return 2;
        case Builtin::Char32: case Builtin::Int: case Builtin::UInt: case Builtin::Long: case Builtin::ULong: case Builtin::Float: return 4;
        case Builtin::LongLong: case Builtin::ULongLong: case Builtin::Double: case Builtin::LongDouble: case Builtin::NullPtr: return 8;
        case Builtin::Int128: case Builtin::UInt128: case Builtin::Float128: return 16;
        default: return 0;
    }
}

bool builtin_is_integer(Builtin b) {
    switch (b) {
        case Builtin::Bool: case Builtin::Char: case Builtin::SChar: case Builtin::UChar: case Builtin::WChar: case Builtin::Char8:
        case Builtin::Char16: case Builtin::Char32: case Builtin::Short: case Builtin::UShort: case Builtin::Int: case Builtin::UInt:
        case Builtin::Long: case Builtin::ULong: case Builtin::LongLong: case Builtin::ULongLong: case Builtin::Int128:
        case Builtin::UInt128: case Builtin::BitInt: case Builtin::UBitInt: return true;
        default: return false;
    }
}

bool builtin_is_signed(Builtin b) {
    switch (b) {
        case Builtin::Char: case Builtin::SChar: case Builtin::Short: case Builtin::Int: case Builtin::Long: case Builtin::LongLong:
        case Builtin::Int128: case Builtin::BitInt: return true;
        default: return false;
    }
}

namespace {

// The same, of a class being laid out, "typedef void (G::*Fn)(); Fn Table[8];" in G: from the
// bases it names, which are complete.
bool inheritance_model_by_bases(Sema* s, u32 decl, u32 inst, u32* model, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (depth > 64 || !class_pattern(s, decl, inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return false;
    for (u32 i = 0; i < count; ++i) {
        // (One it names "virtual", or one that a base it names has, "struct C : A, B" with "B : virtual V".)
        const RecordLayout* base = bases[i].is_virtual ? nullptr : layout_of(s, bases[i].decl, bases[i].inst, &why);
        if (bases[i].is_virtual || (base != nullptr && base->vbase_count != 0)) {
            *model = 2;
            return true;
        }
    }
    if (count > 1) {
        *model = 1;
        return true;
    }
    if (count == 0) {
        *model = 0;
        return true;
    }
    // (Its first virtual function, over a base that has none: see inheritance_model.)
    const RecordLayout* base = layout_of(s, bases[0].decl, bases[0].inst, &why);
    if (base != nullptr && !(base->flags & kLayoutPolymorphic)) {
        const Parser* p = s->p;
        for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
            const Decl& d = p->decls.data[child];
            const DeclSyntax* sx = d.kind == DeclKind::Function && !(d.flags & kDeclFriend) ? syntax_or_null(s, child) : nullptr;
            if (sx != nullptr && (sx->extra & kSyntaxVirtual) != 0) {
                *model = 1;
                return true;
            }
        }
    }
    return inheritance_model(s, type_record(s, tag_key(s, bases[0].decl), bases[0].inst), model);
}

// Whether `type` is a pointer to a member of the class `key` is the tag_key of, or an array of them.
bool points_into(Sema* s, QualType type, u32 key) {
    if (type == 0 || is_unresolved(s, type)) return false;
    Type c = canonical_type(s, type);
    while (c.kind == TypeKind::Array && c.a != 0 && !is_unresolved(s, c.a)) c = canonical_type(s, c.a);
    if (c.kind != TypeKind::MemberPointer || is_unresolved(s, c.b)) return false;
    const Type of = canonical_type(s, c.b);
    return of.kind == TypeKind::Record && of.d == 0 && tag_key(s, of.a) == key;
}

// Whether something written before the definition of class `key`, at token `defined`, needs to know what a pointer to a member of it
// is made of: an object of that type, a function that takes or returns one and has a body, "sizeof" or a cast. What a template's
// instance needs there is not looked at.
bool needed_before_definition(Sema* s, u32 key, u32 defined) {
    const Parser* p = s->p;
    u32 first = ~0u;
    for (u32 i = 0; i < p->early_members.count; ++i) {
        const PackChange& early = p->early_members.data[i];
        if (early.tok < defined && early.tok < first && tag_key(s, early.value) == key) first = early.tok;
    }
    if (first == ~0u) return false;
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.tok >= defined) continue;
        if (d.kind == DeclKind::Function) {
            // (One that is written before its class's end is one of a class that is whole there.)
            const u32 body = d.init != 0 ? p->nodes.data[d.init].tok : 0;
            if (body < first || body >= defined) continue;
            const QualType type = decl_type(s, decl, 0);
            if (type == 0 || is_unresolved(s, type)) continue;
            const Type fn = canonical_type(s, type);
            if (fn.kind != TypeKind::Function) continue;
            if (points_into(s, fn.a, key)) return true;
            for (u32 k = 0; k < fn.c; ++k) {
                if (points_into(s, s->type_lists.data[fn.b + k], key)) return true;
            }
            continue;
        }
        // (A parameter with a default argument, or a lambda's, which has a body.)
        const bool parameter = d.kind == DeclKind::Param && (d.init != 0 || p->scopes.data[d.scope].reserved == kScopeOfLambda || p->lambda_scopes.find(d.scope) != nullptr);
        if (d.tok < first || (d.kind != DeclKind::Var && d.kind != DeclKind::Field && !parameter)) continue;
        QualType type = decl_type(s, decl, 0);
        if (type == 0 || is_unresolved(s, type)) type = decl_type_written(s, decl);  // (a template's own member)
        if (!points_into(s, type, key)) continue;
        // (A declaration alone does not, but of an array.)
        const bool declares = d.kind == DeclKind::Var && d.init == 0 &&
                              (has_specifier(s, decl, Kw::extern_) || p->scopes.data[d.scope].kind == ScopeKind::Class);
        if (!declares || canonical_type(s, type).kind == TypeKind::Array) return true;
    }
    for (u32 i = 1; i < p->nodes.count; ++i) {
        const Node& n = p->nodes.data[i];
        if (n.kind != NodeKind::Sizeof && n.kind != NodeKind::Alignof && n.kind != NodeKind::CStyleCast && n.kind != NodeKind::NamedCast) continue;
        if (n.first == 0 || p->nodes.data[n.first].kind != NodeKind::Type) continue;
        const Node& written = p->nodes.data[n.first];
        if (written.tok >= defined || written.extra <= first) continue;
        if (points_into(s, read_type_id(s, written.tok, written.extra, Env{}), key)) return true;
    }
    return false;
}

}  // namespace

bool inheritance_model(Sema* s, QualType cls, u32* model) {
    const Type c = canonical_type(s, cls);
    // (A lambda's class has no base: "&F::operator()" of a lambda's F is a function's address.)
    if (c.kind == TypeKind::Closure) {
        *model = 0;
        return true;
    }
    if (c.kind != TypeKind::Record) return false;
    // "struct __single_inheritance S" and "#pragma pointers_to_members(full_generality, ...)".
    const DeclSyntax* sx = syntax_or_null(s, c.a);
    if (sx != nullptr && (sx->extra & kSyntaxModelMask) != 0) {
        *model = ((sx->extra & kSyntaxModelMask) >> 24) - 1;
        return true;
    }
    if (s->p->ptms.count != 0) {
        const Array<PackChange>& changes = s->p->ptms;
        u32 tok = s->p->decls.data[c.a].tok;
        u32 lo = 0;
        u32 hi = changes.count;
        while (lo < hi) {
            u32 mid = (lo + hi) / 2;
            if (changes.data[mid].tok <= tok) {
                lo = mid + 1;
            } else {
                hi = mid;
            }
        }
        if (lo != 0 && changes.data[lo - 1].value != 0) {
            *model = changes.data[lo - 1].value - 1;
            return true;
        }
    }
    if (s->p->early_members.count != 0 && c.d == 0) {
        // A class that was only declared where one of its members' pointers was first needed has the most general one for good.
        const u32 key = tag_key(s, c.a);
        const u32* known = s->early_models.find(key);
        u32 early = known != nullptr ? *known : 1;
        if (known == nullptr) {
            u32 def = 0;
            u32 env = 0;
            Why undefined = Why::None;
            s->early_models.put(key, 1);
            if (class_pattern(s, c.a, 0, &def, &env, &undefined) && needed_before_definition(s, key, s->p->decls.data[def].tok)) early = 2;
            s->early_models.put(key, early);
        }
        if (early == 2) {
            *model = 3;
            return true;
        }
    }
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
    if (layout == nullptr && why == Why::Cycle) return inheritance_model_by_bases(s, c.a, c.d, model, 0);
    if (layout == nullptr && why == Why::Incomplete) {
        // (A class that is only declared: the most general representation, which fits whichever
        // the class would have, MSVC's unspecified inheritance.)
        *model = 3;
        return true;
    }
    if (layout == nullptr) return false;
    if (layout->vbase_count != 0) {
        *model = 2;
        return true;
    }
    // Multiple if any class on the way up has more than one base, or a table of virtual functions where its base has none: the table comes
    // first, so the base is not at the object's start.
    *model = 0;
    for (u32 steps = 0; layout != nullptr && steps < 256; ++steps) {
        u32 count = layout->base_count - layout->vbase_count;
        if (count > 1) {
            *model = 1;
            return true;
        }
        if (count == 0) return true;
        const bool polymorphic = (layout->flags & kLayoutPolymorphic) != 0;
        BasePlace first = s->bases.data[layout->first_base];
        layout = layout_of(s, first.decl, first.inst, &why);
        if (polymorphic && layout != nullptr && !(layout->flags & kLayoutPolymorphic)) {
            *model = 1;
            return true;
        }
    }
    return true;
}

bool null_data_member_is_zero(Sema* s, QualType type) {
    const Type& c = canonical_type(s, type);
    if (c.kind != TypeKind::MemberPointer || canonical_type(s, c.a).kind == TypeKind::Function || canonical_type(s, c.b).kind != TypeKind::Record) return false;
    const QualType cls = c.b;
    u32 model = 0;
    if (!inheritance_model(s, cls, &model) || model > 1) return false;
    const Type& of = canonical_type(s, cls);
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, of.a, of.d, &why);
    return layout != nullptr && (layout->flags & kLayoutPolymorphic) != 0;
}

u32 sema_decl_align(Sema* s, u32 var, u32 inst) {
    if (decl_type(s, var, inst) == 0) return 0;  // (which reads the attributes among its specifiers)
    u32 align = info_of(s, var, inst)->align;
    // (And those before them: a local's, "__declspec(align(16)) float v[4];", are.)
    const DeclSyntax* sx = syntax_or_null(s, var);
    if (sx != nullptr && sx->spec_first != 0) {
        Why why = Why::None;
        align = max_of(align, read_align_attributes(s, leading_attributes(s, sx->spec_first), sx->spec_first, Env{inst, var}, nullptr, &why));
    }
    // (And that of a typedef it is declared with, "typedef int T __attribute__((aligned(32))); T x;".)
    u32 by_type = sema_required_align(s, decl_type(s, var, inst));
    if (by_type != ~0u) align = max_of(align, by_type);
    return align;
}

static bool size_align_unqualified(Sema* s, QualType t, u64* size, u32* align, Why* why);

// What an object takes: an _Atomic one, as clang lays it out, is a power of two bytes up to 16,
// and aligned to its whole size ("_Atomic(struct { char a, b, c; })" is 4 bytes, aligned to 4).
bool sema_size_align(Sema* s, QualType t, u64* size, u32* align, Why* why) {
    if (!size_align_unqualified(s, t, size, align, why)) return false;
    if ((qt_quals(canonical(s, t)) & kQualAtomic) != 0 && *size != 0 && *size <= 16 && canonical_type(s, t).kind != TypeKind::Array) {
        u64 rounded = 1;
        while (rounded < *size) rounded <<= 1;
        *size = rounded;
        if (*align < rounded) *align = static_cast<u32>(rounded);
    }
    return true;
}

static bool size_align_unqualified(Sema* s, QualType t, u64* size, u32* align, Why* why) {
    const Type& ty = canonical_type(s, t);
    switch (ty.kind) {
        case TypeKind::Builtin:
            if (ty.builtin == Builtin::BitInt || ty.builtin == Builtin::UBitInt) {
                // A _BitInt takes the smallest power of two bytes up to eight, then whole eight-byte words, aligned as far as eight.
                u32 width = ty.a;
                *size = width <= 8 ? 1 : width <= 16 ? 2 : width <= 32 ? 4 : width <= 64 ? 8 : (u64{width} + 63) / 64 * 8;
                *align = static_cast<u32>(*size > 8 ? 8 : *size);
                return true;
            }
            *size = builtin_size(ty.builtin);
            *align = static_cast<u32>(*size == 0 ? 1 : *size);
            if (ty.builtin == Builtin::Void) {
                *why = Why::Incomplete;
                return false;
            }
            return true;
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef:
            *size = ty.flags & kTypePointer32 ? 4 : 8;
            *align = static_cast<u32>(*size);
            return true;
        case TypeKind::MemberPointer: {
            u32 model = 0;
            if (!inheritance_model(s, ty.b, &model)) {
                *why = Why::MemberPointer;
                return false;
            }
            bool function = canonical_type(s, ty.a).kind == TypeKind::Function;
            if (function) {
                *size = model == 0 ? 8 : model == 3 ? 24 : 16;
                *align = 8;
            } else {
                *size = model == 3 ? 12 : model == 2 ? 8 : 4;
                *align = 4;
            }
            return true;
        }
        case TypeKind::Array: {
            u64 element = 0;
            if (!sema_size_align(s, ty.a, &element, align, why)) return false;
            if (ty.flags & kTypeVariable) {
                // (A variable-length array: its size is known only where it is declared.)
                *why = Why::Constant;
                return false;
            }
            *size = (ty.flags & kTypeIncomplete) ? 0 : element * ty.b;
            return true;
        }
        case TypeKind::Complex: {
            // (Two of its element, aligned as one is.)
            u64 element = 0;
            if (!sema_size_align(s, ty.a, &element, align, why)) return false;
            *size = element * 2;
            return true;
        }
        case TypeKind::Vector: {
            *size = ty.b;
            u32 a = 1;
            while (a < ty.b) a <<= 1;
            // (An ext_vector_type of bool is one bit a lane: as many bytes as hold them, a power of two. `b` counts its lanes.)
            const Type& element = type_of(s, canonical(s, ty.a));
            if (element.kind == TypeKind::Builtin && element.builtin == Builtin::Bool) {
                for (a = 1; a * 8 < ty.b; a <<= 1) {}
                *size = a;
            }
            *align = a;
            return true;
        }
        case TypeKind::Record: {
            u32 decl = ty.a;
            u32 inst = ty.d;
            const RecordLayout* layout = layout_of(s, decl, inst, why);
            if (layout == nullptr) return false;
            *size = layout->size;
            *align = layout->align;
            return true;
        }
        case TypeKind::Closure: {
            // As the generator lays it out, once it has.
            const u64* known = s->closure_sizes.find(closure_key(ty.a, ty.d, ty.b));
            if (known == nullptr && lambda_captures_nothing(s, ty.a)) {
                *size = 1;
                *align = 1;
                return true;
            }
            if (known == nullptr) {
                if (closure_told_size(s, type_closure(s, ty.a, ty.d, ty.b), size, align)) return true;
                *why = Why::Closure;
                return false;
            }
            *size = *known & 0xFFFFFFFFu;
            *align = static_cast<u32>((*known >> 32) & kClosureAlignMask);
            return true;
        }
        case TypeKind::Enum: {
            u32 decl = ty.a;
            u32 inst = ty.d;
            if (inst != 0 && (s->insts.data[inst].flags & kInstDependent)) {
                *why = Why::Dependent;
                return false;
            }
            u32 def = enum_definition_in(s, decl, inst);
            QualType under = decl_type(s, def != 0 ? def : decl, inst);
            if (under == 0) {
                *why = Why::Incomplete;
                return false;
            }
            if (!sema_size_align(s, under, size, align, why)) return false;
            Why unknown = Why::None;
            const u32 written = enum_written_align(s, decl, inst, &unknown);
            if (unknown != Why::None) {
                *why = unknown;
                return false;
            }
            if (written != 0) *align = written;  // (lower or higher than its integers')
            return true;
        }
        case TypeKind::Param:
        case TypeKind::DependentArray:
        case TypeKind::DependentVector:
        case TypeKind::PackExpansion:
            *why = Why::Dependent;
            return false;
        case TypeKind::Function:
            *why = Why::Syntax;
            return false;
        case TypeKind::Unresolved:
            *why = static_cast<Why>(ty.a);
            return false;
        default:
            *why = Why::Syntax;
            return false;
    }
}

// ---- set up ---------------------------------------------------------------------------------

bool sema_init(Sema* s) {
    if (!arena_init(&s->arena, {.reserve_size = gigabytes(8), .name = "sema"}) ||
        !arena_init(&s->scratch, {.reserve_size = gigabytes(2), .name = "sema scratch"}) ||
        !arena_init(&s->type_arena, {.reserve_size = gigabytes(4), .name = "sema types"}) ||
        !arena_init(&s->layout_arena, {.reserve_size = gigabytes(1), .name = "sema layouts"}) ||
        !arena_init(&s->info_arena, {.reserve_size = gigabytes(4), .name = "sema declarations"}) ||
        !arena_init(&s->inst_arena, {.reserve_size = gigabytes(2), .name = "sema instances"}) ||
        !arena_init(&s->targ_arena, {.reserve_size = gigabytes(2), .name = "sema template arguments"})) {
        sema_destroy(s);
        return false;
    }
    return true;
}

void sema_destroy(Sema* s) {
    if (s->arena.base) arena_destroy(&s->arena);
    if (s->scratch.base) arena_destroy(&s->scratch);
    if (s->type_arena.base) arena_destroy(&s->type_arena);
    if (s->layout_arena.base) arena_destroy(&s->layout_arena);
    if (s->info_arena.base) arena_destroy(&s->info_arena);
    if (s->inst_arena.base) arena_destroy(&s->inst_arena);
    if (s->targ_arena.base) arena_destroy(&s->targ_arena);
    *s = {};
}


// The -W flag a warning comes under, for "#pragma clang diagnostic ignored"; 0 for one that is under none.
u64 sema_more_warning_bit(DiagCode code) {
    switch (code) {
        case DiagCode::LogicalAndInOr: return kMoreLogicalOpParentheses;
        case DiagCode::EqualityParentheses: return kMoreParenthesesEquality;
        case DiagCode::VexingParse: return kMoreVexingParse;
        case DiagCode::MismatchedTags: return kMoreMismatchedTags;
        case DiagCode::DefaultedDeleted: return kMoreDefaultedDeleted;
        case DiagCode::ShiftBesideComparison: return kMoreOverloadedShiftParentheses;
        case DiagCode::DesignatorOutOfOrder: return kMoreReorderInitList;
        case DiagCode::AddressAlwaysTrue: return kMorePointerBool;
        case DiagCode::ReferenceAlwaysTrue: case DiagCode::ThisAlwaysTrue: return kMoreUndefinedBool;
        case DiagCode::LoopConditionNotModified: case DiagCode::LoopSteppedTwice: return kMoreForLoopAnalysis;
        case DiagCode::ConstantChanged: return kMoreConstantConversion;
        case DiagCode::LiteralChanged: return kMoreLiteralConversion;
        case DiagCode::LogicalOfConstant: return kMoreConstantLogicalOperand;
        case DiagCode::MissingFieldInitializer: return kMoreMissingFieldInitializers;
        case DiagCode::MissingDesignatedInitializer: return kMoreMissingDesignated;
        case DiagCode::MissingBraces: return kMoreMissingBraces;
        case DiagCode::HandlerOfBaseFirst: case DiagCode::ThrowFromNoexcept: return kMoreExceptions;
        case DiagCode::IntegerToPointer: return kMoreIntToPointerCast;
        case DiagCode::PointerToSmallerInteger: return kMorePointerToIntCast;
        case DiagCode::UnknownAttribute: return kMoreUnknownAttributes;
        case DiagCode::ExtraQualification: return kMoreExtraQualification;
        case DiagCode::ExtraNamespaceQualification: return kMoreNamespaceQualification;
        case DiagCode::BitwiseOfTruths: return kMoreBitwiseForLogical;
        case DiagCode::UnqualifiedFriend: return kMoreUnqualifiedFriend;
        case DiagCode::ExportedDeclaration: return kMoreExportedDeclaration;
        case DiagCode::InlineReopened: return kMoreInlineReopened;
        case DiagCode::ExternInitialized: return kMoreExternInitializer;
        case DiagCode::VariableNamedMain: case DiagCode::BoolFromMain: return kMoreMain;
        case DiagCode::MainReturnType: return kMoreMainReturnType;
        case DiagCode::UnevaluatedEffect: return kMoreUnevaluated;
        case DiagCode::ReservedLiteralSuffix: return kMoreUserLiteral;
        case DiagCode::WritableString: return kMoreWritableStrings;
        case DiagCode::SpecializationStorage: return kMoreSpecializationStorage;
        case DiagCode::ConstantNotExact: return kMoreConstantToFloat;
        case DiagCode::VolatileChanged: case DiagCode::VolatileValue: case DiagCode::VolatileParameter: case DiagCode::VolatileResult: return kMoreDeprecatedVolatile;
        case DiagCode::NothingDeclared: case DiagCode::DeclaresNothing: case DiagCode::TypedefNoName: case DiagCode::TypeStorageIgnored: return kMoreMissingDeclarations;
        case DiagCode::SwitchNoMatch: return kMoreSwitch;
        case DiagCode::PureVirtualCall: return kMorePureCall;
        case DiagCode::UnqualifiedStdCast: return kMoreUnqualifiedStdCast;
        case DiagCode::SwitchMissesValue: case DiagCode::SwitchValueNotListed: return kMoreSwitch;
        case DiagCode::MissingOverride: return kMoreMissingOverride;
        case DiagCode::BufferOverflow: return kMoreFortifySource;
        case DiagCode::EnumCompare: return kMoreEnumCompare;
        case DiagCode::AnonEnumConversion: return kMoreAnonEnumConversion;
        case DiagCode::EnumEnumConversion: return kMoreEnumEnumConversion;
        case DiagCode::EnumCompareConditional: return kMoreEnumCompareConditional;
        case DiagCode::EnumFloatConversion: return kMoreEnumFloatConversion;
        case DiagCode::OutOfRangeCompare: return kMoreOutOfRangeCompare;
        case DiagCode::NullToNonnull: case DiagCode::NullReturned: return kMoreNonnull;
        case DiagCode::UnusedFunction: return kMoreUnusedFunction;
        case DiagCode::PointerIntegerCompare: return kMorePointerInteger;
        case DiagCode::ConstantOverflow: return kMoreIntegerOverflow;
        case DiagCode::NullDereference: return kMoreNullDereference;
        case DiagCode::Unsequenced: return kMoreUnsequenced;
        case DiagCode::XorAsPower: return kMoreXorAsPower;
        case DiagCode::ShiftCountNegative: return kMoreShiftCountNegative;
        case DiagCode::TransposedMemset: return kMoreTransposedMemset;
        case DiagCode::AbsoluteValueWrong: return kMoreAbsoluteValue;
        default: return 0;
    }
}

WarningSet sema_warning_bits(DiagCode code) {
    return WarningSet{{sema_warning_bit(code), sema_more_warning_bit(code), sema_third_warning_bit(code)}};
}

u64 sema_third_warning_bit(DiagCode code) {
    switch (code) {
        case DiagCode::FloatPrecision: return kThirdFloatPrecision;
        case DiagCode::FloatToInteger: return kThirdFloatToInt;
        case DiagCode::VariableArrayExtension: return kThirdVlaExtension;
        case DiagCode::LibraryRedeclared: return kThirdLibraryRedeclaration;
        case DiagCode::StringPlusChar: return kThirdStringPlusChar;
        case DiagCode::MissingPrototype: return kThirdMissingPrototypes;
        case DiagCode::ShadowedField: return kThirdShadowField;
        case DiagCode::ArrayCompare: return kThirdArrayCompare;
        case DiagCode::FloatTooLarge: return kThirdLiteralRange;
        case DiagCode::FloatTooSmall: return kThirdLiteralRange;
        case DiagCode::FloatNeverEqual: return kThirdLiteralRange;
        case DiagCode::FloatAlwaysUnequal: return kThirdLiteralRange;
        case DiagCode::FreeNotHeap: return kThirdFreeNonheap;
        case DiagCode::BitCompareFalse: return kThirdBitwiseCompare;
        case DiagCode::BitCompareTrue: return kThirdBitwiseCompare;
        case DiagCode::BitOrAlwaysTrue: return kThirdBitwiseCompare;
        case DiagCode::OverlapTrue: return kThirdOverlapCompare;
        case DiagCode::OverlapFalse: return kThirdOverlapCompare;
        case DiagCode::ArrayParameter: return kThirdArrayParameter;
        case DiagCode::IntegerPrecision: return kThirdIntPrecision;
        case DiagCode::SignConversion: return kThirdSignConversion;
        case DiagCode::OldStyleCast: return kThirdOldStyleCast;
        case DiagCode::UninitializedLocal: return kThirdUninitializedLocal;
        case DiagCode::MisleadingIndentation: return kThirdMisleadingIndentation;
        case DiagCode::UnusedLambdaCapture: return kThirdUnusedLambdaCapture;
        case DiagCode::IgnoredQualifiers: return kThirdIgnoredQualifiers;
        case DiagCode::VirtualTwice: return kThirdDuplicateSpecifier;
        case DiagCode::MutableReference: return kThirdMutableReference;
        case DiagCode::UnusedLocalTypedef: return kThirdUnusedLocalTypedef;
        case DiagCode::UnusedPrivateField: return kThirdUnusedPrivateField;
        case DiagCode::UnusedConstVariable: return kThirdUnusedConstVariable;
        case DiagCode::CastDropsQualifier: return kThirdCastQual;
        case DiagCode::ExtraSemiOutside: return kThirdExtraSemiOutside;
        case DiagCode::ExtraSemiInClass: case DiagCode::ExtraSemiAfterFunction: return kThirdExtraSemi;
        case DiagCode::ExtraSemiStatement: return kThirdExtraSemiStatement;
        case DiagCode::StringConvertedToBool: return kThirdStringConversion;
        case DiagCode::GlobalConstructor: case DiagCode::GlobalDestructor: return kThirdGlobalConstructors;
        case DiagCode::ExitTimeDestructor: return kThirdExitTimeDestructors;
        case DiagCode::ZeroAsNull: return kThirdZeroNull;
        case DiagCode::SuggestOverride: return kThirdSuggestOverride;
        case DiagCode::SuggestDestructorOverride: return kThirdSuggestDtorOverride;
        case DiagCode::InconsistentDestructorOverride: return kThirdInconsistentDtorOverride;
        case DiagCode::FloatEqual: return kThirdFloatEqual;
        case DiagCode::UnknownEscape: return kThirdUnknownEscape;
        case DiagCode::MultiCharacter: return kThirdMultiCharacter;
        case DiagCode::AddressComparedToNull: return kThirdPointerCompare;
        case DiagCode::ReferenceComparedToNull: return kThirdUndefinedCompare;
        case DiagCode::ThisComparedToNull: return kThirdUndefinedCompare;
        case DiagCode::OrderedFunctionPointers: return kThirdOrderedFunctions;
        case DiagCode::CommaSubscript: return kThirdCommaSubscript;
        case DiagCode::NoreturnReturns: return kThirdInvalidNoreturn;
        case DiagCode::ClassReturnedToC: return kThirdReturnCLinkage;
        case DiagCode::DllAttributeDropped: return kThirdDllRedeclared;
        case DiagCode::DllAttributeAdded: return kThirdDllRedeclared;
        case DiagCode::ConversionNeverUsed: return kThirdClassConversion;
        case DiagCode::SwitchEnum: return kThirdSwitchEnum;
        case DiagCode::SwitchDefault: return kThirdSwitchDefault;
        case DiagCode::CoveredSwitchDefault: return kThirdCoveredSwitchDefault;
        case DiagCode::NonVirtualDestructor: return kThirdNonVirtualDtor;
        case DiagCode::Shorten64: return kThirdShorten;
        case DiagCode::IntToFloat: return kThirdIntToFloat;
        default: return 0;
    }
}

u64 sema_warning_bit(DiagCode code) {
    switch (code) {
        case DiagCode::ConditionalPrecedence: return kWarnParentheses;
        case DiagCode::UnusedVariable: return kWarnUnusedVariable;
        case DiagCode::UnusedButSetVariable: return kWarnUnusedButSetVariable;
        case DiagCode::UnusedButSetParameter: return kWarnUnusedButSetParameter;
        case DiagCode::UnusedParameter: return kWarnUnusedParameter;
        case DiagCode::UnusedLabel: return kWarnUnusedLabel;
        case DiagCode::UnusedExpressionResult: return kWarnUnusedValue;
        case DiagCode::UnusedResult: return kWarnUnusedResult;
        case DiagCode::UnusedComparison: return kWarnUnusedComparison;
        case DiagCode::SignCompare: return kWarnSignCompare;
        case DiagCode::FallsOffEnd: return kWarnReturnType;
        case DiagCode::AssignmentAsCondition: return kWarnParentheses;
        case DiagCode::DanglingElse: return kWarnParentheses;
        case DiagCode::ReorderCtor: return kWarnReorder;
        case DiagCode::DeleteNonVirtualDtor: return kWarnDeleteNonVirtualDtor;
        case DiagCode::DeleteAbstractNonVirtualDtor: return kWarnDeleteAbstractNonVirtualDtor;
        case DiagCode::ShadowedLocal: return kWarnShadow;
        case DiagCode::ShadowedMember: return kWarnShadow;
        case DiagCode::ShadowedGlobal: return kWarnShadow;
        case DiagCode::ImplicitFallthrough: return kWarnImplicitFallthrough;
        case DiagCode::BaseInaccessible: return kWarnInaccessibleBase;
        case DiagCode::IgnoredFunctionAttribute:
        case DiagCode::IgnoredAttribute: return kWarnIgnoredAttributes;
        case DiagCode::InfiniteRecursion: return kWarnInfiniteRecursion;
        case DiagCode::ReturnStackAddress: return kWarnReturnStackAddress;
        case DiagCode::SizeofPointerMemaccess: return kWarnSizeofPointerMemaccess;
        case DiagCode::DynamicClassMemaccess: return kWarnDynamicClassMemaccess;
        case DiagCode::SelfAssign: return kWarnSelfAssign;
        case DiagCode::MismatchedNewDelete: return kWarnMismatchedNewDelete;
        case DiagCode::RangeLoopConstruct: return kWarnRangeLoopConstruct;
        case DiagCode::OverloadedVirtual: return kWarnOverloadedVirtual;
        case DiagCode::ZeroDivisor: return kWarnDivisionByZero;
        case DiagCode::ShiftPastWidth: return kWarnShiftCountOverflow;
        case DiagCode::StringPlusInt: return kWarnStringPlusInt;
        case DiagCode::ClassOnlyAttribute: return kWarnIgnoredAttributes;
        case DiagCode::EmptyBody: return kWarnEmptyBody;
        case DiagCode::UnreachableCode: return kWarnUnreachableCode;
        case DiagCode::UnreachableJump: return kWarnUnreachableJump;
        case DiagCode::LogicalNotParentheses: return kWarnLogicalNotParentheses;
        case DiagCode::BitwiseParentheses: return kWarnBitwiseParentheses;
        case DiagCode::ShiftParentheses: return kWarnShiftParentheses;
        case DiagCode::ComparisonChain: return kWarnParentheses;
        case DiagCode::SizeofPointerDiv: return kWarnSizeofDiv;
        case DiagCode::SizeofArrayDiv: return kWarnSizeofDiv;
        case DiagCode::SizeofArrayArgument: return kWarnSizeofArrayArgument;
        case DiagCode::StringCompare: return kWarnStringCompare;
        case DiagCode::SwitchBool: return kWarnSwitchBool;
        case DiagCode::SelfMove: return kWarnSelfMove;
        case DiagCode::SelfAssignField: return kWarnSelfAssignField;
        case DiagCode::FormatSecurity: return kWarnFormatSecurity;
        case DiagCode::PessimizingMove: return kWarnPessimizingMove;
        case DiagCode::BitfieldTruncated: return kWarnBitfieldConstant;
        case DiagCode::DanglingTemporary: return kWarnDangling;
        case DiagCode::DanglingParameter: return kWarnDangling;
        case DiagCode::BitwiseBesideComparison: return kWarnParentheses;
        case DiagCode::SelfAssignOverloaded: return kWarnSelfAssign;
        case DiagCode::ShadowedFieldChanged: return kWarnShadow;
        case DiagCode::ArrayIndexPast: case DiagCode::ArrayIndexBefore: return kWarnArrayBounds;
        case DiagCode::UninitializedSelf: case DiagCode::UninitializedMember: return kWarnUninitialized;
        case DiagCode::BitfieldTruncatedSingle: return kWarnSingleBitfieldConstant;
        case DiagCode::BitfieldEnumUnsigned: case DiagCode::BitfieldEnumSigned: case DiagCode::BitfieldEnumNarrow: return kWarnBitfieldEnum;
        case DiagCode::RedundantMove: return kWarnRedundantMove;
        case DiagCode::CharSubscript: return kWarnCharSubscripts;
        case DiagCode::BoolNegatedBitwise: return kWarnBoolOperation;
        case DiagCode::DeleteIncomplete: return kWarnDeleteIncomplete;
        case DiagCode::DeprecatedCopy: return kWarnDeprecated;
        case DiagCode::DeprecatedDeclaration: return kWarnDeprecatedDeclarations;
        case DiagCode::FormatMissingArguments: case DiagCode::FormatExtraArguments: case DiagCode::FormatArgumentType: case DiagCode::FormatInvalidSpecifier:
        case DiagCode::FormatIncompleteSpecifier: case DiagCode::FormatMeaninglessModifier: case DiagCode::FormatStarNotInt: case DiagCode::FormatEmbeddedNul: return kWarnFormat;
        case DiagCode::SelfComparison: case DiagCode::ArrayComparison: return kWarnTautologicalCompare;
        default: return 0;
    }
}

void sema_report(Sema* s, u32 tok, DiagSeverity severity, DiagCode code) { sema_report_more(s, tok, severity, code, 0, Str{}); }

// Whether the type named at `tok` follows a "<" in the statement that `earlier` is in.
static bool read_as_less_after(const Sema* s, u32 tok, u32 earlier) {
    if (tok < 2 || s->p->toks.data[tok - 1].kind != Tok::Less) return false;
    for (u32 at = tok - 1; at > earlier; --at) {
        const Tok kind = s->p->toks.data[at].kind;
        if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::RBrace) return false;
    }
    return true;
}

void sema_report_more(Sema* s, u32 tok, DiagSeverity severity, DiagCode code, u32 note, Str detail) {
    if (s->report_muted != 0 || (s->instances_too_deep && code != DiagCode::TemplateTooDeep)) return;
    if (s->warnings_only != 0 && severity == DiagSeverity::Error) return;
    if (s->errors_only != 0 && severity != DiagSeverity::Error) return;
    // A name made by ## has no place of its own (its spelling is in scratch text): the diagnostic goes
    // where the tokens before it are.
    while (tok != 0 && tok < s->p->toks.count && s->p->toks.data[tok].loc >= kPpScratchBase) --tok;
    // A warning in a system header is not the project's to fix (clang does the same).
    // (Narrowing is a warning of clang's that is an error unless told otherwise.)
    if ((severity == DiagSeverity::Warning || code == DiagCode::NarrowingConversion) && tok < s->p->toks.count && pp_in_system_header(s->p->pp, s->p->toks.data[tok].loc)) return;
    if (severity == DiagSeverity::Warning && warnings_any(parse_warnings_off_at(s->p, tok), sema_warning_bits(code))) return;
    if (s->diags.arena == nullptr) s->diags.init(&s->arena);
    // (Counted apart: an error is not lost for the warnings before it.)
    if (severity == DiagSeverity::Error ? s->error_count >= kMaxDiags : s->diags.count - s->error_count >= kMaxWarnings) return;
    for (u32 i = 0; i < s->diags.count; ++i) {
        SemaDiag& told = s->diags.data[i];
        if (told.tok != tok) continue;
        if (told.code == static_cast<u16>(code)) return;
        // (One mistake: that nothing converts to the class says more than that the value cannot be converted.)
        if (code == DiagCode::InvalidConversion && told.code == static_cast<u16>(DiagCode::ClassNotMade)) return;
        if (code == DiagCode::ClassNotMade && told.code == static_cast<u16>(DiagCode::InvalidConversion) && severity == DiagSeverity::Error) {
            told.code = static_cast<u16>(code);
            told.detail = detail.len != 0 ? push_str(&s->arena, detail) : Str{};
            return;
        }
    }
    // ("Missing::Get()->Find<IFace>(x)": of a name that is not known, "<" is read as less than, and the type after it is no mistake of its
    // own. Which of the two is reported first depends on the expression, so each looks for the other.)
    if (severity == DiagSeverity::Error) {
        for (u32 i = 0; i < s->diags.count; ++i) {
            SemaDiag& told = s->diags.data[i];
            if (told.severity != static_cast<u8>(DiagSeverity::Error)) continue;
            if (code == DiagCode::TypeAsValue && told.tok < tok && read_as_less_after(s, tok, told.tok)) return;
            if (told.code == static_cast<u16>(DiagCode::TypeAsValue) && tok < told.tok && read_as_less_after(s, told.tok, tok)) {
                for (u32 k = i + 1; k < s->diags.count; ++k) s->diags.data[k - 1] = s->diags.data[k];
                --s->diags.count;
                --s->error_count;
                --i;
            }
        }
    }
    SemaDiag diag = {tok, static_cast<u8>(severity), static_cast<u16>(code), note, detail.len != 0 ? push_str(&s->arena, detail) : Str{}, 0, {}, {}, {}, {}};
    // (Of a long chain of asks, the two nearest and the first of all, which is in the code the reader wrote.)
    for (u32 a = severity == DiagSeverity::Error ? s->current_ask : 0, k = 0; a != 0; a = s->asks.data[a - 1].from, ++k) diag.asked[k < 2 ? k : 2] = s->asks.data[a - 1].tok;
    s->diags.push(diag);
    s->error_count += severity == DiagSeverity::Error;
}

static bool is_word_byte(char c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_'; }

// The length of the "struct ", "class ", "union " or "enum " that `text` starts with, or 0.
static u64 tag_word(Str text) {
    static const char* const kWords[] = {"struct ", "class ", "union ", "enum "};
    for (const char* word : kWords) {
        const Str tag = str_from_cstr(word);
        if (text.len >= tag.len && memcmp(text.data, tag.data, tag.len) == 0) return tag.len;
    }
    return 0;
}

void sema_report_types(Sema* s, u32 tok, DiagCode code, QualType first, QualType second) { sema_report_types_as(s, tok, DiagSeverity::Error, code, first, second); }

Str sema_type_pair(Sema* s, QualType first, QualType second, Str between) {
    char text[512];  // plain-data-ok: filled up to `length`
    u32 length = 0;
    const auto add = [&](Str part) {
        for (u64 i = 0; i < part.len && length < sizeof(text); ++i) text[length++] = part.data[i];
    };
    const QualType types[] = {first, second};
    for (u32 i = 0; i < 2; ++i) {
        if (types[i] == 0) continue;
        sema_print_type(s, types[i], &s->arena);  // (once for the types that printing it makes, which are in the arena too)
        const u64 start = arena_pos(&s->arena);
        sema_print_type(s, types[i], &s->arena);
        char* made = reinterpret_cast<char*>(s->arena.base) + start;
        Str name = {made, 0};
        // ("struct A" is told as "A".)
        const Str left = {made, arena_pos(&s->arena) - start};
        for (u64 at = 0; at < left.len;) {
            const bool word_starts = at == 0 || !is_word_byte(left.data[at - 1]);
            const u64 tag = word_starts ? tag_word(Str{left.data + at, left.len - at}) : 0;
            at += tag;
            if (tag == 0) made[name.len++] = made[at++];
        }
        // (Of a very long name the start.)
        const u64 shown = name.len < 200 ? name.len : 200;
        if (length != 0) add(between);
        add(str_lit("'"));
        add({name.data, shown});
        add(shown < name.len ? str_lit("...'") : str_lit("'"));
    }
    return push_str(&s->arena, Str{text, length});
}

void sema_report_types_as(Sema* s, u32 tok, DiagSeverity severity, DiagCode code, QualType first, QualType second) {
    if (s->report_muted != 0 || (s->warnings_only != 0 && severity == DiagSeverity::Error)) return;
    const Str text = sema_type_pair(s, first, second, code == DiagCode::InvalidOperands ? str_lit(" and ") : str_lit(" to "));
    sema_report_more(s, tok, severity, code, 0, text);
}

void instance_too_deep(Sema* s, u32 decl) {
    if (s->instances_too_deep) return;
    // (An error in code that is only judged too, as in clang: what it would be is not known.)
    s->instances_too_deep = true;
    const u32 muted = s->report_muted;
    s->report_muted = 0;
    sema_report(s, s->p->decls.data[decl].tok, DiagSeverity::Error, DiagCode::TemplateTooDeep);
    s->report_muted = muted;
}

bool instance_begin(Sema* s, u32 decl) {
    if (s->instances_too_deep) return false;
    const u64 here = UC_STACK_HERE();
    if (s->instances_nested == 0) s->instances_stack = here;
    if (s->instances_nested < kMaxNestedInstances && s->instances_stack - here <= kInstanceStackBytes) {
        ++s->instances_nested;
        return true;
    }
    instance_too_deep(s, decl);
    return false;
}

DeclWalk walk_decls(const Parser* p, u32 looked_over, const Array<u32>& list, Arena* scratch) {
    DeclWalk w = {};
    if (looked_over == 0) {
        w.from = 1;
        w.count = p->decls.count - 1;
        return w;
    }
    Array<u32> again = {};
    again.init(scratch, 64);
    HashMap<u32, u32> seen = {};  // a declaration come to in a name's chain; | kOwner, a class come to as an owner
    const u32 kOwner = 0x80000000u;
    seen.init(scratch, 64);
    for (u32 decl = looked_over; decl < p->decls.count; ++decl) {
        u32 owner = p->scopes.data[p->decls.data[decl].scope].owner;
        bool first = false;
        if (owner != 0 && owner < looked_over && p->decls.data[owner].kind == DeclKind::Class) seen.find_or_add(owner | kOwner, 1, &first);
        if (first) again.push(owner);
        u32 x = p->decls.data[decl].prev_named;
        for (; x != 0 && x < looked_over; x = p->decls.data[x].prev_named) {
            bool added = false;
            seen.find_or_add(x, 1, &added);
            if (!added) break;  // (and so were those before it)
            again.push(x);
        }
    }
    for (u32 gap = again.count / 2; gap != 0; gap /= 2) {
        for (u32 i = gap; i < again.count; ++i) {
            u32 x = again.data[i];
            u32 at = i;
            for (; at >= gap && again.data[at - gap] > x; at -= gap) again.data[at] = again.data[at - gap];
            again.data[at] = x;
        }
    }
    u32* merged = push_array<u32>(scratch, u64{list.count} + again.count);
    u32 count = 0;
    for (u32 a = 0, b = 0; a < list.count || b < again.count;) {
        u32 x = b == again.count || (a < list.count && list.data[a] <= again.data[b]) ? list.data[a] : again.data[b];
        if (a < list.count && list.data[a] == x) ++a;
        while (b < again.count && again.data[b] == x) ++b;
        merged[count++] = x;
    }
    w.listed = merged;
    w.listed_count = count;
    w.from = looked_over;
    w.count = count + (p->decls.count - looked_over);
    return w;
}

// Whether the class `decl`, or the explicit instantiation, is written "__declspec(spec)" before its name.
bool class_has_declspec(Sema* s, u32 decl, Str spec) {
    u32 name_tok = s->p->decls.data[decl].tok;
    for (u32 tok = name_tok; tok > 0 && name_tok - tok < 64;) {
        --tok;
        Kw k = kw_at(s, tok);
        if (k == Kw::class_ || k == Kw::struct_ || k == Kw::union_) return false;
        const PpToken& word = tok_at(s, tok);
        if (word.kind == Tok::Semi || word.kind == Tok::LBrace || word.kind == Tok::RBrace) return false;
        if (word.kind == Tok::Identifier && str_eq(ident_text(s, word.ident), spec)) return true;
    }
    return false;
}

// Whether one of the passes noted_decls is for may want `decl`: by its kind and where it is
// declared, which nothing later in the translation unit changes, and for a class whether it is exported.
static bool is_noted(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const Scope& scope = p->scopes.data[d.scope];
    const bool outside = d.scope != 0 && d.parent != scope.owner && (scope.kind == ScopeKind::Class || scope.kind == ScopeKind::Namespace);
    switch (d.kind) {
        case DeclKind::Function: return outside || (d.flags & kDeclSpecialization) || (d.reserved & kFunctionInstantiation);
        case DeclKind::FunctionTemplate:
        case DeclKind::ClassTemplate:
        case DeclKind::Var: return outside;
        case DeclKind::Enum: return outside && scope.kind == ScopeKind::Class;
        case DeclKind::Class:
            if ((d.flags & kDeclSpecialization) || (d.reserved & (kClassInstantiation | kClassForInstance)) || (outside && scope.kind == ScopeKind::Class)) return true;
            return class_has_declspec(s, decl, str_lit("dllexport")) || (!(d.flags & (kDeclTemplated | kDeclLocal)) && sema_declspec(s, decl, str_lit("dllexport")));
        default: return false;
    }
}

Slice<u32> noted_decls(Sema* s) {
    if (!s->noted_built) {
        s->noted_built = true;
        Temp temp = temp_begin(&s->scratch);
        const DeclWalk walk = walk_decls(s->p, s->p->looked_over, s->p->look_noted, &s->scratch);
        for (u32 i = 0; i < walk.count; ++i) {
            u32 decl = walk_decl(walk, i);
            if (is_noted(s, decl)) s->noted.push(decl);
        }
        temp_end(temp);
    }
    return Slice<u32>{s->noted.data, s->noted.count};
}

// Whether `d` is a variable or parameter of a block or function.
static bool declared_in_block(const Parser* p, const Decl& d) {
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Param) || d.scope == 0) return false;
    const ScopeKind kind = p->scopes.data[d.scope].kind;
    return kind == ScopeKind::Block || kind == ScopeKind::Function;
}

// What the declarations of `ident` that a lookup finds in the first scopes it is declared in tell: 0 if there are
// none, 2 if they are all variables and parameters of blocks and functions, else 1, as in Sema::declared_names, which
// holds every declaration and need not be made where this is enough. `*before`: whether one is at `tok` or before.
// ("enum class E { Idle }": "Idle" alone names nothing outside it, short of a "using enum".)
static bool scoped_enumerator(const Parser* p, const Decl& decl) {
    if (decl.kind != DeclKind::Enumerator || decl.scope == 0 || p->scopes.data[decl.scope].kind != ScopeKind::Enum) return false;
    return (p->decls.data[p->scopes.data[decl.scope].owner].flags & kDeclScoped) != 0;
}

static u32 declared_at_sight(const Parser* p, u32 ident, u32 tok, bool* before) {
    *before = false;
    if (ident >= p->name_scopes.count) return 0;
    const NameScopes& in = p->name_scopes.data[ident];
    u32 seen = 0;
    for (u32 i = 0; i < in.count && i < 3; ++i) {
        const u32* at = p->names.find((u64{in.scopes[i]} << 32) | ident);
        if (at == nullptr || *at == 0) continue;
        const Decl& d = p->decls.data[*at];
        if (d.name != ident) continue;
        *before = *before || d.tok <= tok;
        if (scoped_enumerator(p, d)) continue;  // (whether it counts is for the tables, which know of a "using enum")
        if (declared_in_block(p, d)) seen = seen == 0 ? 2 : seen;
        else seen = 1;
    }
    return seen;
}

// Fills Sema::declared_names and declared_first, from every declaration.
static void name_tables_begin(Sema* s) {
    if (s->declared_names_built) return;
    const Parser* p = s->p;
    s->declared_names_built = true;
    s->declared_names.init(&s->arena, 1 << 12);
    s->declared_first.init(&s->arena, 1 << 12);
    s->declared_free.init(&s->arena, 1 << 12);
    s->declared_global.init(&s->arena, 1 << 12);
    // (A "using enum" may bring a scoped enumeration's names to anywhere.)
    bool using_enum = false;
    for (u32 i = 1; i < p->scopes.count && !using_enum; ++i) using_enum = (p->scopes.data[i].flags & kScopeUsingEnum) != 0;
    for (u32 d = 1; d < p->decls.count; ++d) {
        const Decl& decl = p->decls.data[d];
        if (decl.name == 0) continue;
        const u32* first = s->declared_first.find(decl.name);
        if (first == nullptr || decl.tok < *first) s->declared_first.put(decl.name, decl.tok);
        // 2: only variables and parameters of blocks and functions, and scoped enumerators, so far; 1: anything else.
        const bool local = declared_in_block(p, decl);
        // (A friend may be found by the types of a call's arguments, from anywhere.)
        const bool scoped_name = !using_enum && scoped_enumerator(p, decl);
        if (decl.scope == 0 || (p->scopes.data[decl.scope].kind != ScopeKind::Class && !scoped_name) || (decl.flags & kDeclFriend)) s->declared_free.put(decl.name, 1);
        // (Or is declared where no "N::" is needed: at file scope, in a block, as a parameter.)
        u32 held = decl.scope;
        while (held != 0 && p->scopes.data[held].kind == ScopeKind::Enum) held = p->scopes.data[held].parent;
        if (held == 0 || p->scopes.data[held].parent == 0 || (p->scopes.data[held].kind != ScopeKind::Namespace && p->scopes.data[held].kind != ScopeKind::Class) || (decl.flags & kDeclFriend)) {
            s->declared_global.put(decl.name, 1);
        }
        const u32* have = s->declared_names.find(decl.name);
        const bool hidden = local || scoped_name;
        if (have == nullptr || (!hidden && *have == 2)) s->declared_names.put(decl.name, hidden ? 2 : 1);
    }
    // (What an __if_exists that was stepped over may declare.)
    for (u32 i = 0; i < p->skipped_groups.count; ++i) {
        u32 depth = 0;
        for (u32 t = p->skipped_groups.data[i]; t < p->toks.count; ++t) {
            const PpToken& tok = p->toks.data[t];
            depth += tok.kind == Tok::LBrace;
            if (tok.kind == Tok::RBrace && --depth == 0) break;
            if (tok.kind == Tok::Identifier && tok.reserved == 0) {
                s->declared_names.put(tok.ident, 1);
                s->declared_free.put(tok.ident, 1);
                s->declared_global.put(tok.ident, 1);
            }
        }
    }
}

bool sema_name_is_declared(Sema* s, u32 ident) {
    const Parser* p = s->p;
    bool before = false;
    if (!s->declared_names_built && declared_at_sight(p, ident, 0, &before) != 0) return true;
    name_tables_begin(s);
    if (p->module_unit != 0) return true;  // (what a module exports is not read: any name may be declared there)
    return s->declared_names.find(ident) != nullptr;
}

bool sema_name_is_declared_outside_blocks(Sema* s, u32 ident) {
    bool before = false;
    if (!s->declared_names_built && declared_at_sight(s->p, ident, 0, &before) == 1) return true;
    name_tables_begin(s);
    if (!sema_name_is_declared(s, ident)) return false;
    const u32* have = s->declared_names.find(ident);
    return have == nullptr || *have != 2;
}

bool sema_name_only_in_classes(Sema* s, u32 ident) {
    if (s->p->module_unit != 0) return false;
    name_tables_begin(s);
    return s->declared_names.find(ident) != nullptr && s->declared_free.find(ident) == nullptr;
}

// Whether every declaration of the name is a member of a class, or of a namespace that code in `from` cannot see into:
// not one around it, not one a using-directive names (or an inline or anonymous one), so that "N::" was left out.
bool sema_name_out_of_reach(Sema* s, u32 ident, u32 from) {
    const Parser* p = s->p;
    if (p->module_unit != 0) return false;
    name_tables_begin(s);
    if (s->declared_names.find(ident) == nullptr || s->declared_global.find(ident) != nullptr) return false;
    for (u32 d = 1; d < p->decls.count; ++d) {
        const Decl& decl = p->decls.data[d];
        if (decl.name != ident) continue;
        u32 scope = decl.scope;
        // (An enumerator, or a member of an unnamed union or struct, is a name of what is around it too.)
        while (p->scopes.data[scope].kind == ScopeKind::Enum || (p->scopes.data[scope].kind == ScopeKind::Class && p->decls.data[p->scopes.data[scope].owner].name == 0)) {
            scope = p->scopes.data[scope].parent;
        }
        if (scope == 0 || (p->scopes.data[scope].kind != ScopeKind::Namespace && p->scopes.data[scope].kind != ScopeKind::Class)) return false;
        for (u32 around = from; around != 0; around = p->scopes.data[around].parent) {
            if (around == scope) return false;
        }
        // (A class is seen into from itself only, as the caller has no base to look in; a namespace also through a
        // using-directive that names it, and an inline or anonymous one from around it.)
        if (p->scopes.data[scope].kind == ScopeKind::Class) continue;
        for (u32 i = 0; i < p->links.count; ++i) {
            if (p->links.data[i].scope == scope) return false;
        }
    }
    return true;
}

bool sema_name_declared_only_after(Sema* s, u32 ident, u32 tok) {
    if (s->p->module_unit != 0) return false;
    tok = parse_names_until(s->p, tok);
    bool before = false;
    if (!s->declared_names_built && declared_at_sight(s->p, ident, tok, &before) != 0 && before) return false;
    name_tables_begin(s);
    const u32* first = s->declared_first.find(ident);
    return first != nullptr && *first > tok;
}

const char* sema_diag_text(DiagCode code) {
    switch (code) {
        case DiagCode::AmbiguousOperator: return "more than one operator function fits these operands equally well";
        case DiagCode::ResultNotDeducedYet: return "this function's 'auto' result is used before a definition that says what it is";
        case DiagCode::AmbiguousCall: return "more than one function of this name fits these arguments equally well";
        case DiagCode::StaticFunctionInBlock: return "a function declared in a block cannot be static";
        case DiagCode::NeedsCompareHeader: return "operator<=> needs std::strong_ordering: include <compare>";
        case DiagCode::SpaceshipSigns: return "'<=>' of a signed and an unsigned number: convert one of them";
        case DiagCode::ComparisonNotFriend: return "a defaulted comparison has to be a member or a friend of the class";
        case DiagCode::PlaceholderConstraint: return "the type deduced for this 'auto' does not satisfy its concept";
        case DiagCode::FriendDefaultArgument: return "a friend declaration with a default argument has to define the function";
        case DiagCode::ClassForEllipsis: return "an object of a class with its own copy constructor or destructor cannot be given to \"...\"";
        case DiagCode::NoMatchingConstructor: return "no constructor of this class can take these arguments";
        case DiagCode::MemberOfNonClass: return "a member is named of something that is not a class, or through the wrong one of '.' and '->'";
        case DiagCode::NotDeletable: return "what is deleted is not a pointer";
        case DiagCode::NoDeductionGuide: return "no viable constructor or deduction guide for deduction of template arguments";
        case DiagCode::CastNotAllowed: return "this cast is not allowed between these types";
        case DiagCode::UndeclaredIdentifier: return "a name that is not declared";
        case DiagCode::OverloadedNameUnused: return "an overloaded function is named and not called";
        case DiagCode::QualifierHasNoMembers: return "what is before \"::\" is a type that has no members";
        case DiagCode::UnknownTypeName: return "a type name that is not declared";
        case DiagCode::CMemberFunction: return "C has no member functions";
        case DiagCode::CArrayOfFunctions: return "there is no array of functions";
        case DiagCode::CBlockExternInitialized: return "a block's \"extern\" declaration cannot have a value";
        case DiagCode::CArrayWithoutLength: return "an array in a block needs a length or an initializer";
        case DiagCode::CRestrictNotPointer: return "\"restrict\" is only for a pointer to an object";
        case DiagCode::CNotStaticAfterStatic: return "an object declared \"static\" is declared again without it";
        case DiagCode::NoLiteralOperator: return "no literal operator with this suffix can take this literal";
        case DiagCode::NoMatchingFunction: return "no function of this name can take these arguments";
        case DiagCode::ConstexprNotConstant: return "a constexpr variable is not given a constant value";
        case DiagCode::NotConstantExpression: return "an expression that must be a constant is not one";
        case DiagCode::NoMember: return "the class has no member of this name";
        case DiagCode::BitFieldTooWide: return "the width of a bit-field exceeds the width of its type";
        case DiagCode::AmbiguousConversion: return "the class converts to the type wanted here by two conversion functions that are equally good";
        case DiagCode::AmbiguousConstructor: return "the call of the class's constructors is ambiguous: two are equally good";
        case DiagCode::BaseInTwoPlaces: return "the class has more than one base of the class pointed to: which one is meant is ambiguous";
        case DiagCode::VirtualBaseToDerived: return "a virtual base cannot be converted to a class derived from it";
        case DiagCode::BaseInaccessible: return "this base class is also a base of another base: no conversion can name it (it is ambiguous)";
        case DiagCode::AmbiguousSpecialization: return "two partial specializations of the class template match, neither more specialized than the other";
        case DiagCode::AmbiguousReference: return "a name that is in two namespaces that using-directives make visible here";
        case DiagCode::MemberInTwoBases: return "a member of this name is in two base classes of the object's class";
        case DiagCode::OperatorInTwoBases:
            return "the operator function this looks for is in two base classes of the operand's class";
        case DiagCode::JumpOutsideLoop: return "break or continue is not in a loop (or a switch, for break)";
        case DiagCode::CaseOutsideSwitch: return "case or default is not in a switch";
        case DiagCode::TypeTraitArguments: return "this type trait does not take that number of operands";
        case DiagCode::TemplateTooDeep: return "instances of templates need one another without end, or too many levels deep";
        case DiagCode::UsingConflicts: return "a using-declaration names what the scope already declares otherwise";
        case DiagCode::UsingNotABase: return "a using-declaration in a class names a member of a class that is not its base";
        case DiagCode::UnqualifiedUsing: return "a using-declaration names its member with what it is a member of, \"using N::name;\"";
        case DiagCode::UndeclaredLabel: return "goto names a label that is not in the function";
        case DiagCode::MultipleDefaults: return "a switch with more than one default label";
        case DiagCode::LabelRedefined: return "a label of this name is already in the function";
        case DiagCode::AssignmentAsCondition: return "an assignment used as a condition: write \"==\" to compare, or put it in another pair of parentheses to keep it";
        case DiagCode::InfiniteRecursion: return "every way through this function calls it again";
        case DiagCode::ReturnStackAddress: return "the address of a local variable is returned";
        case DiagCode::SizeofPointerMemaccess: return "the size is of the pointer, not of what it points to";
        case DiagCode::DynamicClassMemaccess: return "a memory function over an object with a vtable";
        case DiagCode::SelfAssign: return "a variable assigned to itself";
        case DiagCode::MismatchedNewDelete: return "what \"new[]\" made is for \"delete[]\", and what \"new\" made for \"delete\"";
        case DiagCode::RangeLoopConstruct: return "the loop variable copies each element: a reference would not";
        case DiagCode::OverloadedVirtual: return "a function that hides a virtual function of a base";
        case DiagCode::ZeroDivisor: return "division by zero";
        case DiagCode::ShiftPastWidth: return "a shift by at least the width of the type";
        case DiagCode::StringPlusChar: return "adding a character to a pointer to characters does not append to the text";
        case DiagCode::MissingPrototype: return "this function is defined with no declaration before it: make it \"static\" if no other file calls it";
        case DiagCode::ShadowedField: return "this member has the name of one the class inherits";
        case DiagCode::FloatTooLarge: return "this floating constant is too large for its type";
        case DiagCode::FloatTooSmall: return "this floating constant is too small for its type, and is zero";
        case DiagCode::FloatNeverEqual: return "this is always false: a float cannot hold the constant exactly";
        case DiagCode::FloatAlwaysUnequal: return "this is always true: a float cannot hold the constant exactly";
        case DiagCode::FreeNotHeap: return "this frees what was not allocated";
        case DiagCode::BitCompareFalse: return "this comparison is always false: the bits compared with cannot be what is left";
        case DiagCode::BitCompareTrue: return "this comparison is always true: the bits compared with cannot be what is left";
        case DiagCode::BitOrAlwaysTrue: return "\"|\" with a constant that is not zero is always true";
        case DiagCode::OverlapTrue: return "this is true of every value";
        case DiagCode::OverlapFalse: return "this is true of no value";
        case DiagCode::ArrayCompare: return "comparing two arrays compares where they are, which C++20 deprecates: write \"+\" before them to say so";
        case DiagCode::ArrayParameter: return "this parameter's array bound is not the one the declaration before wrote";
        case DiagCode::ClassOnlyAttribute: return "this attribute only applies to classes, and is ignored";
        case DiagCode::StringPlusInt: return "adding a number to a string literal does not append to it";
        case DiagCode::UnreachableCode: return "this is never reached";
        case DiagCode::UnreachableJump: return "a \"break\" or \"return\" that is never reached";
        case DiagCode::LogicalNotParentheses: return "\"!\" is applied to the left side of the comparison alone";
        case DiagCode::BitwiseParentheses: return "an operator within \"|\" or \"^\" with no parentheses: put them around the inner operator";
        case DiagCode::ShiftParentheses: return "an addition within a shift with no parentheses: put them around the addition";
        case DiagCode::ComparisonChain: return "\"a < b < c\" does not mean what it reads as";
        case DiagCode::SizeofPointerDiv: return "the size of the pointer is divided, not of an array";
        case DiagCode::SizeofArrayDiv: return "the array is divided by the size of a type that is not its element's";
        case DiagCode::SizeofArrayArgument: return "\"sizeof\" of a parameter written as an array is that of a pointer";
        case DiagCode::StringCompare: return "a comparison with a string literal compares addresses";
        case DiagCode::SwitchBool: return "a \"switch\" over a bool";
        case DiagCode::SelfAssignField: return "a member assigned to itself";
        case DiagCode::ConstantOverflow: return "overflow in expression: the result does not fit the type";
        case DiagCode::FormatSecurity: return "a format that is not a string literal";
        case DiagCode::PessimizingMove: return "std::move here keeps the object from being built in place";
        case DiagCode::DanglingTemporary: return "this is left pointing into a temporary, which is gone at the end of the statement";
        case DiagCode::DanglingParameter: return "this member is left pointing at a parameter, which is gone when the constructor returns";
        case DiagCode::LogicalAndInOr: return "\"&&\" within \"||\" without parentheses: put them around the \"&&\"";
        case DiagCode::ConditionalPrecedence: return "\"?:\" binds less tightly than the operator before it, which is done first";
        case DiagCode::BitwiseBesideComparison: return "the comparison is made before the bitwise operator; parentheses say which is meant";
        case DiagCode::EqualityParentheses: return "a comparison in parentheses of its own: \"=\" may be what was meant";
        case DiagCode::ShiftBesideComparison: return "the overloaded shift is made before the comparison; parentheses say which is meant";
        case DiagCode::DesignatorOutOfOrder: return "this member is named out of the order the class declares it in";
        case DiagCode::AddressAlwaysTrue: return "this is an address, which is always true";
        case DiagCode::ReferenceAlwaysTrue: return "a reference is bound to something, so its address is always true";
        case DiagCode::ThisAlwaysTrue: return "\"this\" is always true";
        case DiagCode::LoopConditionNotModified: return "nothing in the loop changes what its condition reads";
        case DiagCode::LoopSteppedTwice: return "the loop's variable is stepped here and in its header";
        case DiagCode::ConstantChanged: return "this constant does not fit the type, which changes its value";
        case DiagCode::LiteralChanged: return "this number loses its fraction, or does not fit";
        case DiagCode::LogicalOfConstant: return "a logical operator with a constant operand: the bitwise one may be what was meant";
        case DiagCode::MissingFieldInitializer: case DiagCode::MissingDesignatedInitializer: return "not every member is given an initializer";
        case DiagCode::MissingBraces: return "braces are missing around the initializer of an element";
        case DiagCode::HandlerOfBaseFirst: return "an earlier handler of a base class takes this exception";
        case DiagCode::ThrowFromNoexcept: return "this throws out of a function that says it does not";
        case DiagCode::IntegerToPointer: return "this integer is smaller than the pointer it is cast to";
        case DiagCode::PointerToSmallerInteger: return "this pointer is cast to an integer that is smaller than it";
        case DiagCode::UnknownAttribute: return "this attribute is not known, and is ignored";
        case DiagCode::ExtraNamespaceQualification: return "the name of the namespace is not needed before a declaration inside it";
        case DiagCode::ExtraQualification: return "the name of the class is not needed before a declaration inside it";
        case DiagCode::NothingDeclared: return "this declaration declares nothing";
        case DiagCode::TypedefNoName: return "this typedef names nothing";
        case DiagCode::ConstantNotExact: return "this constant changes value as a floating number";
        case DiagCode::FloatPrecision: return "this conversion loses floating-point precision";
        case DiagCode::VariableArrayExtension: return "an array whose length is not known before the program runs is not standard C++";
        case DiagCode::LibraryRedeclared: return "this declares a function of the C library with another type than the library's";
        case DiagCode::FloatToInteger: return "this conversion turns a floating-point number into an integer";
        case DiagCode::IntegerPrecision: return "this conversion loses integer precision";
        case DiagCode::SignConversion: return "this conversion changes signedness";
        case DiagCode::OldStyleCast: return "use of an old-style cast";
        case DiagCode::MisleadingIndentation: return "this is indented as if the statement above had it, which it has not: only the one before is its body";
        case DiagCode::SuggestOverride: return "this function overrides a virtual one and is not marked \"override\"";
        case DiagCode::SuggestDestructorOverride: return "this destructor overrides a virtual one and is not marked \"override\"";
        case DiagCode::InconsistentDestructorOverride: return "this destructor overrides a virtual one and is not marked \"override\", as other functions of the class are";
        case DiagCode::FloatEqual: return "comparing floating point numbers with \"==\" or \"!=\" is unsafe";
        case DiagCode::SwitchEnum: return "an enumerator of this switch has no \"case\" of its own";
        case DiagCode::SwitchDefault: return "this \"switch\" has no \"default\"";
        case DiagCode::CoveredSwitchDefault: return "\"default\" in a switch that has a \"case\" for every enumerator";
        case DiagCode::NonVirtualDestructor: return "this class has virtual functions, and its destructor is public and not virtual";
        case DiagCode::Shorten64: return "this conversion loses the upper half of a 64-bit integer";
        case DiagCode::IntToFloat: return "this integer may lose precision as a floating-point number";
        case DiagCode::BitwiseOfTruths: return "both sides are evaluated: \"||\" or \"&&\" was likely meant";
        case DiagCode::UnqualifiedFriend: return "this friend is of a namespace outside, which its name should say";
        case DiagCode::InlineReopened: return "this namespace was declared inline and is opened again without \"inline\"";
        case DiagCode::ExternInitialized: return "an \"extern\" variable has an initializer";
        case DiagCode::MainReturnType: return "main returns something other than int";
        case DiagCode::VariableNamedMain: return "a variable named \"main\" that other files can see has undefined behavior";
        case DiagCode::BoolFromMain: return "a truth value is returned from \"main\"";
        case DiagCode::WritableString: return "a string literal is given to a pointer to characters that are not const";
        case DiagCode::CommaSubscript: return "a comma in a subscript is deprecated: write the expression in parentheses";
        case DiagCode::ReservedLiteralSuffix: return "a literal's suffix that does not start with \"_\" is reserved";
        case DiagCode::SpecializationStorage: return "an explicit specialization cannot have a storage class";
        case DiagCode::UnevaluatedEffect: return "what this changes is never evaluated here";
        case DiagCode::ExportedDeclaration: return "an explicit instantiation declaration should not be \"dllexport\"";
        case DiagCode::VolatileChanged: return "changing a volatile object in one step is deprecated";
        case DiagCode::VolatileValue: return "using the value of an assignment to a volatile object is deprecated";
        case DiagCode::VolatileParameter: return "a volatile parameter is deprecated";
        case DiagCode::VolatileResult: return "a volatile return type is deprecated";
        case DiagCode::BufferOverflow: return "more bytes are written than the destination holds";
        case DiagCode::EnumCompare: return "comparing two different enumerations is deprecated";
        case DiagCode::AnonEnumConversion: return "mixing an unnamed enumeration with another one is deprecated";
        case DiagCode::EnumEnumConversion: return "arithmetic on two different enumerations is deprecated";
        case DiagCode::EnumCompareConditional: return "a conditional expression of two different enumerations is deprecated";
        case DiagCode::EnumFloatConversion: return "arithmetic on an enumeration and a floating-point number is deprecated";
        case DiagCode::OutOfRangeCompare: return "the constant is outside the range of the other side, so the comparison is always the same";
        case DiagCode::NullToNonnull: return "null is passed for a parameter that must not be null";
        case DiagCode::NullReturned: return "null is returned from a function that must not return it";
        case DiagCode::UnusedFunction: return "this function is never used";
        case DiagCode::PointerIntegerCompare: return "a pointer is compared with an integer";
        case DiagCode::MissingOverride: return "this overrides a function but is not marked 'override', while others of its class are";
        case DiagCode::SwitchMissesValue: return "the switch has no case for some value of its enumeration, and no default";
        case DiagCode::SwitchValueNotListed: return "no enumerator of the switch's enumeration has this value";
        case DiagCode::UnqualifiedStdCast: return "std's move or forward is called without \"std::\"";
        case DiagCode::PureVirtualCall: return "a pure virtual function is called from a constructor or destructor of its class";
        case DiagCode::NullDereference: return "a null pointer is written or read through";
        case DiagCode::Unsequenced: return "a variable is changed and also used, in no set order";
        case DiagCode::XorAsPower: return "\"^\" is exclusive or, not a power";
        case DiagCode::ShiftCountNegative: return "shift count is negative";
        case DiagCode::TransposedMemset: return "memset of no bytes: are the last two arguments the wrong way round?";
        case DiagCode::AbsoluteValueWrong: return "this absolute value function does not take this argument's type";
        case DiagCode::SelfAssignOverloaded: return "the variable is assigned to itself";
        case DiagCode::ShadowedFieldChanged: return "the parameter is changed here, not the member it hides";
        case DiagCode::UninitializedLocal: return "this variable is uninitialized when used here: give it a value where it is declared";
        case DiagCode::UninitializedSelf: return "this is used within its own initialization, before it has a value";
        case DiagCode::UninitializedMember: return "this member is used before it has a value";
        case DiagCode::ArrayIndexPast: return "the array index is past the end of the array";
        case DiagCode::ArrayIndexBefore: return "the array index is before the beginning of the array";
        case DiagCode::BitfieldTruncated: return "the bit-field cannot hold this constant, which changes its value";
        case DiagCode::BitfieldTruncatedSingle: return "a signed bit-field of one bit cannot hold 1";
        case DiagCode::BitfieldEnumUnsigned: return "a signed enumeration's value in an unsigned bit-field: negative ones become positive";
        case DiagCode::BitfieldEnumSigned: return "a signed bit-field needs one more bit for the largest values of the enumeration";
        case DiagCode::BitfieldEnumNarrow: return "the bit-field is too narrow for all values of the enumeration";
        case DiagCode::RedundantMove: return "std::move here does what would be done without it";
        case DiagCode::CharSubscript: return "an array index of type char, which may be negative";
        case DiagCode::BoolNegatedBitwise: return "\"~\" of a bool is never false; \"!\" was likely meant";
        case DiagCode::DeleteIncomplete: return "delete of a pointer to void or to a class that is not defined";
        case DiagCode::GenericTwice: return "_Generic has two associations with compatible types";
        case DiagCode::GenericNone: return "_Generic has no association for the type of its controlling expression";
        case DiagCode::BitIntWidth: return "a _BitInt has at least 1 bit, a signed one at least 2";
        case DiagCode::Cxx26Removed: return "C++26 no longer allows an operator on enumerations of two types, on an enumeration and a floating-point number, or comparing two arrays";
        case DiagCode::SelfMove: return "a variable moved into itself";
        case DiagCode::EmptyBody: return "a \";\" alone as the body of an \"if\", \"switch\" or loop";
        case DiagCode::DanglingElse: return "an else that can be read as belonging to either of two ifs";
        case DiagCode::FallsOffEnd: return "a function that returns a value can reach its end without returning one";
        case DiagCode::ReturnWithoutValue: return "a return statement with no value in a function that does not return void";
        case DiagCode::NonStaticMemberTemplate: return "a non-static data member declared as a template";
        case DiagCode::OperatorAsParameterName: return "an operator used as the name of a parameter";
        case DiagCode::UsingNamespaceDeclaration: return "a using-declaration that names a namespace";
        case DiagCode::BaseNotAccessible: return "a conversion to or from a private or protected base where it is not accessible";
        case DiagCode::AutoWithoutInitializer: return "a variable declared 'auto' has no initializer to deduce its type from";
        case DiagCode::MissingNoexcept: return "the declaration says \"noexcept\" and this definition does not";
        case DiagCode::VariableArrayStatic: return "a static array's length must be a constant";
        case DiagCode::VariableArrayInitialized: return "an array whose length is not a constant cannot be given an initializer";
        case DiagCode::UnexpandedPack: return "a parameter pack is used without \"...\"";
        case DiagCode::IncompleteArgument: return "an argument is passed by value as an object of a class that is never defined";
        case DiagCode::DeducedFromBraces: return "no return type is deduced from a braced list";
        case DiagCode::AutoDeducedDiffers: return "\"auto\" stands for another type here than in the declarator before";
        case DiagCode::ReturnTypesDiffer: return "this 'return' deduces another type than an earlier one does";
        case DiagCode::MemberOfFunction: return "a function has no members; to use what it returns, call it";
        case DiagCode::MemberNotCalled: return "a member function is named and not called";
        case DiagCode::NoCoroutineTraits: return "a coroutine needs std::coroutine_traits; include <coroutine>";
        case DiagCode::NotACoroutine: return "this function cannot be a coroutine";
        case DiagCode::SehInCoroutine: return "\"__try\" cannot be in a coroutine while C++ exceptions are enabled";
        case DiagCode::ReturnInCoroutine: return "a coroutine cannot use 'return'; use 'co_return'";
        case DiagCode::AwaitNotAllowed: return "'co_await' and 'co_yield' cannot be used here";
        case DiagCode::CoroutineMember: return "the coroutine's promise type lacks a member";
        case DiagCode::CoroutineBothReturns: return "a promise type cannot declare both 'return_value' and 'return_void'";
        case DiagCode::CoroutineCall: return "the coroutine's promise type cannot take this";
        case DiagCode::NotAwaitable: return "what is given to 'co_await' cannot be awaited";
        case DiagCode::AwaiterMember: return "what is awaited lacks a member";
        case DiagCode::AwaiterResult: return "'await_ready' must give a bool, and 'await_suspend' nothing, a bool or a coroutine handle";
        case DiagCode::FinalSuspendThrows: return "what 'final_suspend' gives is awaited without exceptions: its calls must be 'noexcept'";
        case DiagCode::NotCaptured: return "a local variable is used in a lambda that does not capture it";
        case DiagCode::NoRange: return "there is no \"begin\" for a range-based for over this";
        case DiagCode::AutoArray: return "an array cannot be declared with 'auto'";
        case DiagCode::AutoNewValues: return "\"new auto\" takes its type from exactly one value";
        case DiagCode::ParameterHidesCapture: return "a parameter of the lambda has the name of what it captures";
        case DiagCode::BindingSplit: return "more than one of this class and its bases has members, so it cannot be decomposed";
        case DiagCode::BindingCount: return "the number of names does not match the parts of what is decomposed";
        case DiagCode::TemplateArguments: return "the template cannot take these arguments";
        case DiagCode::BadCapture: return "this cannot be captured, or is captured twice";
        case DiagCode::StaticOverride: return "a static member function cannot override a virtual one";
        case DiagCode::StaticOutsideClass: return "\"static\" is written only where the member is declared in its class";
        case DiagCode::ObjectNotAllowed: return "the member function's const, volatile, '&' or '&&' qualifiers do not allow this object";
        case DiagCode::ValueReturnedFromVoid: return "a value is returned from a function that returns none";
        case DiagCode::FieldWithoutObject: return "a member that is not static is named where there is no object";
        case DiagCode::NoValueReturned: return "\"return;\" in a function that returns a value";
        case DiagCode::CaseRepeated: return "a case of this value is in the switch already";
        case DiagCode::CaseNotConstant: return "the value of a case is not a constant";
        case DiagCode::CaseNotInteger: return "the value of a case must be an integer or an enumerator";
        case DiagCode::JumpIntoConstexprIf: return "a jump cannot enter a branch of 'if constexpr' or 'if consteval'";
        case DiagCode::CaptureOfTemporary: return "a capture by reference that is not const cannot be bound to a temporary";
        case DiagCode::TypeAsValue: return "a type is named where a value is wanted";
        case DiagCode::CaseNarrowed: return "a negative value cannot be a case of a switch on an unsigned number";
        case DiagCode::CaseBypassesVariable: return "the switch jumps to this label past the declaration of a variable that is initialized or has a non-trivial constructor or destructor";
        case DiagCode::SwitchNotOnInteger: return "a switch needs a value of an integer or enumeration type";
        case DiagCode::HandlerAfterAll: return "catch (...) must be the last handler";
        case DiagCode::ConstWithoutValue: return "a const variable is declared without a value";
        case DiagCode::MemberWithoutValue: return "the constructor gives no value to a member that is const or a reference";
        case DiagCode::MemberNotAccessible: return "a private or protected member used where it is not accessible";
        case DiagCode::StaticMemberReinitialized: return "a static data member defined with an initializer outside its class, which has one inside";
        case DiagCode::SelfComparison: return "an object compared with itself";
        case DiagCode::ArrayComparison: return "two arrays compared by their addresses";
        case DiagCode::SignCompare: return "a comparison of a signed integer that may be negative with an unsigned one";
        case DiagCode::UnusedExpressionResult: return "the result of this expression is not used";
        case DiagCode::VoidParameterNamed: return "a parameter that has a name and the type void";
        case DiagCode::CDefaultArgument: return "a default argument in C";
        case DiagCode::VirtualConstructor: return "a constructor declared virtual";
        case DiagCode::VirtualMemberTemplate: return "virtual on a member function template";
        case DiagCode::AllocationFunctionNoParameter: return "operator new or operator delete with no parameter";
        case DiagCode::EnumUnderlyingNotIntegral: return "an enumeration whose underlying type is not an integer type";
        case DiagCode::InlineNotOnFunction: return "'inline' on something that is not a function";
        case DiagCode::ThreadLocalNotGlobal: return "a thread-local variable in a block that is not static or extern";
        case DiagCode::VirtualInUnion: return "a union has a virtual function";
        case DiagCode::StaticMemberInLocalClass: return "a static data member is declared in a class defined inside a function";
        case DiagCode::TemplateInLocalClass: return "a template is declared in a class defined inside a function";
        case DiagCode::FriendDefinedInLocalClass: return "a friend function is defined in a class defined inside a function";
        case DiagCode::QualifiedFriendDefinition: return "a friend function definition is written with a qualified name";
        case DiagCode::ReferenceWithoutInitializer: return "a reference variable is declared without an initializer";
        case DiagCode::LocalOfEnclosingFunction: return "a function of a local class uses a local variable of the function around the class";
        case DiagCode::ThisOutsideMember: return "'this' used in a function that is not a non-static member function";
        case DiagCode::MemberWithoutObject: return "a member function that is not static is called without an object";
        case DiagCode::MemberInitializerName: return "a member initializer names no member or base class";
        case DiagCode::FormatMissingArguments: return "a printf format has more conversions than data arguments";
        case DiagCode::FormatExtraArguments: return "a data argument is not used by the printf format";
        case DiagCode::FormatArgumentType: return "a printf conversion does not take the type of its argument";
        case DiagCode::FormatInvalidSpecifier: return "a printf format has a conversion that is not one";
        case DiagCode::FormatIncompleteSpecifier: return "a printf format ends in the middle of a conversion";
        case DiagCode::FormatMeaninglessModifier: return "a printf conversion has a flag, precision or length that means nothing for it";
        case DiagCode::FormatStarNotInt: return "the argument for a printf width or precision is not an int";
        case DiagCode::FormatEmbeddedNul: return "a printf format has a null character before its end";
        case DiagCode::ImplicitFallthrough: return "a case label is reached by falling through from the statement before it";
        case DiagCode::UnusedLabel: return "unused label";
        case DiagCode::UnusedParameter: return "unused parameter";
        case DiagCode::UnusedButSetVariable: return "a local variable is given values that are never read";
        case DiagCode::UnusedComparison: return "the result of this comparison is thrown away";
        case DiagCode::ReorderCtor: return "a member or base is initialized after one that is declared later";
        case DiagCode::DeleteNonVirtualDtor: return "deleting a class that has virtual functions but no virtual destructor, which may be a class derived from it";
        case DiagCode::DeleteAbstractNonVirtualDtor: return "deleting an abstract class that has no virtual destructor";
        case DiagCode::ShadowedLocal: return "this declaration hides a local variable or parameter";
        case DiagCode::ShadowedMember: return "this declaration hides a member of the class";
        case DiagCode::ShadowedGlobal: return "this declaration hides a variable of a namespace";
        case DiagCode::UnusedButSetParameter: return "a parameter is given values that are never read";
        case DiagCode::BuiltinArgument: return "a function of the compiler's own cannot take these arguments";
        case DiagCode::ArrayTooLarge: return "the array is too large for any address space";
        case DiagCode::CStorageAtFileScope: return "this storage class is not for a variable outside a function";
        case DiagCode::CAtomicType: return "\"_Atomic\" is not for an array, a function or a qualified type";
        case DiagCode::DefaultedDeleted: return "written \"= default\", it is deleted for what a member or base cannot do";
        case DiagCode::MismatchedTags: return "written \"class\" where the class is \"struct\", or the other way round";
        case DiagCode::VexingParse: return "this declares a function, not a variable";
        case DiagCode::DeprecatedDeclaration: return "a function, variable or member marked deprecated is used";
        case DiagCode::UnusedVariable: return "a local variable is never used";
        case DiagCode::UnusedLambdaCapture: return "a lambda capture is not used";
        case DiagCode::IgnoredQualifiers: return "a qualifier on a return type has no effect";
        case DiagCode::TypeStorageIgnored: return "this has no effect on a type alone";
        case DiagCode::VirtualTwice: return "'virtual' is written twice";
        case DiagCode::SwitchNoMatch: return "no case matches the value of this switch";
        case DiagCode::MutableReference: return "'mutable' on a reference is Microsoft's extension";
        case DiagCode::UnusedLocalTypedef: return "a local typedef is never used";
        case DiagCode::UnusedPrivateField: return "a private field is never used";
case DiagCode::CastDropsQualifier: return "cast drops a 'const' or 'volatile' qualifier";
        case DiagCode::ExtraSemiOutside: return "extra ';' outside of a function is incompatible with C++98";
        case DiagCode::ExtraSemiInClass: return "extra ';' inside a class";
        case DiagCode::ExtraSemiAfterFunction: return "extra ';' after member function definition";
        case DiagCode::ExtraSemiStatement: return "empty statement has no effect; remove the ';'";
        case DiagCode::ZeroAsNull: return "zero as null pointer constant";
        case DiagCode::UnknownEscape: return "there is no such escape sequence, so the backslash is dropped";
        case DiagCode::MultiCharacter: return "a character literal with more than one character has a value the compiler chooses";
        case DiagCode::AddressComparedToNull: return "an address is never null, so this comparison always says the same";
        case DiagCode::ReferenceComparedToNull: return "a reference always refers to an object, so its address is never null";
        case DiagCode::ThisComparedToNull: return "'this' is never null, so a compiler may take this comparison to say the same always";
        case DiagCode::OrderedFunctionPointers: return "functions have no order: compare their pointers only with == and !=";
        case DiagCode::NoreturnReturns: return "a function declared never to return, returns";
        case DiagCode::ClassReturnedToC: return "extern \"C\" function returns a class that C code cannot take";
        case DiagCode::DllAttributeDropped: return "'%' is declared again without 'dllimport', so it is no longer only imported";
        case DiagCode::DllAttributeAdded: return "'%' was first declared with no 'dllimport' or 'dllexport', which a later declaration should not add";
        case DiagCode::ConversionNeverUsed: return "this conversion function is never used: the class itself or its base needs none";
        case DiagCode::GlobalConstructor: return "declaration requires a global constructor";
        case DiagCode::GlobalDestructor: return "declaration requires a global destructor";
        case DiagCode::ExitTimeDestructor: return "declaration requires an exit-time destructor";
        case DiagCode::StringConvertedToBool: return "a string literal converted to bool is always true";
        case DiagCode::UnusedConstVariable: return "a variable of the file is never used";
        case DiagCode::UnusedResult: return "the result is thrown away, and the function or its type says it must be used";
        case DiagCode::DeprecatedCopy: return "the implicit copy constructor of this class is deprecated: it declares a copy assignment operator or a destructor";
        case DiagCode::IncompleteObject: return "a variable or field has the type of a class that is never defined";
        case DiagCode::TemplateDefaultNotTemplate: return "the default of a template template parameter is a template";
        case DiagCode::InstantiatesNoTemplate: return "an explicit instantiation of what is not a template";
        case DiagCode::MemberHeadNotEmpty: return "a member of a specialization with no parameters of its own takes \"template<>\"";
        case DiagCode::IncompleteType: return "sizeof or alignof of a type that has no size";
        case DiagCode::IncompletePointee: return "arithmetic on a pointer to a class that is never defined";
        case DiagCode::IncompleteCast: return "a value of a class that is never defined is made";
        case DiagCode::TypedefConflicting: return "a typedef is declared again as another type";
        case DiagCode::InlineInBlock: return "a function declared in a block cannot be inline";
        case DiagCode::JumpBypassesVariable: return "a goto jumps past the declaration of a variable that is initialized or has a non-trivial constructor or destructor";
        case DiagCode::DefaultArgumentUsesParameter: return "a default argument names a parameter of its function";
        case DiagCode::DecrementOfBool: return "a bool is incremented or decremented";
        case DiagCode::StringTooLong: return "a string does not fit the array it initializes";
        case DiagCode::OperatorNeedsClassParameter: return "an operator function needs a parameter of class or enumeration type";
        case DiagCode::DeclaresNothing: return "a declaration that declares nothing";
        case DiagCode::NarrowingConversion: return "non-constant-expression cannot be narrowed in initializer list";
        case DiagCode::ExplicitInCopyList: return "the constructor chosen for this list is explicit, and no object is made by one here";
        case DiagCode::ListElementsDiffer: return "\"auto\" cannot be deduced from this list: its elements have no type or different ones";
        case DiagCode::TooManyInitializers: return "more initializers than there is something to initialize";
        case DiagCode::MemberInitializedTwice: return "a member is initialized twice";
        case DiagCode::TemplatePackNotLast: return "a template parameter pack is the last parameter of a class, alias or variable template";
        case DiagCode::TemplateParamNotStructural:
            return "a template parameter of a class whose bases and members are not all public (and not mutable): no value of it can be an argument";
        case DiagCode::UnderlyingTypeOfNoEnum:
            return "only an enumeration has an underlying type";
        case DiagCode::TemplateDefaultMissing: return "this template parameter needs a default argument, as one before it has";
        case DiagCode::TemplateDefaultRepeated: return "this template parameter's default argument is given twice";
        case DiagCode::TemplateParamsDiffer: return "the template parameters differ from those of an earlier declaration";
        case DiagCode::FloatingTemplateParameter: return "a non-type template parameter cannot be of a floating type before C++20";
        case DiagCode::TemplateParameterIncomplete: return "a non-type template parameter cannot be of void or of a class that is never defined";
        case DiagCode::ConstructorNamed: return "\"C::C\" names the constructor, which cannot be called: write \"C(...)\"";
        case DiagCode::InheritFromIndirectBase: return "only the constructors of a direct base can be inherited";
        case DiagCode::PointerDeducedFromNothing: return "\"auto*\" cannot be deduced in a function that returns nothing";
        case DiagCode::BindingInOwnInitializer: return "a structured binding cannot appear in its own initializer";
        case DiagCode::InterfaceBase: return "an __interface cannot inherit from this class";
        case DiagCode::TemplateArgumentsNeeded: return "a class template is named without its template arguments, where nothing deduces them";
        case DiagCode::TemplateKindRedeclared: return "a class and a class template cannot share one name";
        case DiagCode::PartialDefaultArgument: return "a partial specialization's parameter cannot have a default argument";
        case DiagCode::PartialArgumentDependentType: return "a specialized value argument whose type depends on the partial specialization's parameters";
        case DiagCode::UsingRepeated: return "the same using-declaration is written twice in a class";
        case DiagCode::PartialParameterUnused: return "a partial specialization's parameter that its arguments do not use can never be deduced";
        case DiagCode::FunctionPartialSpecialization: return "a function template cannot be partially specialized";
        case DiagCode::DestructorTemplate: return "a destructor cannot be a template";
        case DiagCode::DefaultedDefinitionDeleted: return "defaulting this member here would delete it, for what its bases and members are";
        case DiagCode::UsingClassMember: return "a member of a class is named by a using-declaration in a class only";
        case DiagCode::GuideResult: return "a deduction guide returns a specialization of the template it is named by";
        case DiagCode::GuideForm: return "a deduction guide is declared once, with its template, and every template parameter of it must be deducible";
        case DiagCode::PartialSpecializesNothing: return "this partial specialization takes the template's own arguments, and specializes nothing";
        case DiagCode::RequiresClauseDiffers: return "the requires clause differs from that of an earlier declaration of the template";
        case DiagCode::RequiresClauseVirtual: return "a virtual function cannot have a requires clause";
        case DiagCode::RequiresClauseNotTemplated: return "a function that is no template and in none cannot have a requires clause";
        case DiagCode::MemberTypeNotFormed:
            return "the template's argument makes no type of this declaration: a pointer to a reference, a reference, array, parameter or object of "
                   "void, "
                   "or a function that returns an array or a function";
        case DiagCode::BuiltinTemplateArgs:
            return "no such type: a sequence has no negative length, and a pack no element past its end";
        case DiagCode::OverloadsMadeAlike:
            return "two functions of this name take the same parameters with the template's arguments";
        case DiagCode::FieldOfFunctionType: return "a data member cannot have the type of a function";
        case DiagCode::UsingNotAType: return "'typename' is written for a member that is no type";
        case DiagCode::UnavailableUse: return "what is marked unavailable is used";
        case DiagCode::SpecializationNeedsHeader: return "a template's specialization, or a member of one of its instances, is defined without \"template<>\"";
        case DiagCode::MemberOfDeclaredClass: return "a member is reached in a class that is only declared";
        case DiagCode::StaticInAnonymousUnion: return "an anonymous class or union cannot have a static data member";
        case DiagCode::InstantiationUndefined: return "an explicit instantiation of a template that is not defined";
        case DiagCode::AccessRedeclared: return "a member is declared again with another access than it had";
        case DiagCode::MemberWithoutTemplateArguments: return "a member of a class template is defined with the template's parameters, \"A<T>::\"";
        case DiagCode::MemberHeadDiffers: return "the template parameters do not match the class template's";
        case DiagCode::ConceptRedefined: return "a concept is defined twice";
        case DiagCode::DeletedNotFirst: return "a function is deleted by its first declaration, not a later one";
        case DiagCode::DefaultedForm: return "this declaration has a form that cannot be written \"= default\"";
        case DiagCode::DelegationCycle: return "a constructor leaves it to itself";
        case DiagCode::SpecifierRepeated: return "\"override\" or \"final\" is written twice";
        case DiagCode::MemberAddressForm: return "a pointer to a member function is written &Class::function";
        case DiagCode::UnionInitializedTwice: return "two members of one union are initialized";
        case DiagCode::EnumeratorAndMember: return "an enumerator and a member of its class cannot share one name";
        case DiagCode::DeletedOverride: return "a deleted function and a function that is not cannot override one another";
        case DiagCode::DestructorName: return "a destructor is named after its class";
        case DiagCode::DelegatingNotAlone: return "a constructor that leaves it to another initializes nothing beside it";
        case DiagCode::UnionMembersInitialized: return "more than one member of a union has a default member initializer";
        case DiagCode::ClassRedefined: return "a class is defined twice in one scope";
        case DiagCode::AnonymousBitFieldInit: return "an unnamed bit-field cannot have a default member initializer";
        case DiagCode::TypedefRedefined: return "a typedef is declared twice in one class";
        case DiagCode::EnumeratorRedefined: return "an enumerator is declared twice in one scope";
        case DiagCode::VariableConflicting: return "a variable is declared again with a different type";
        case DiagCode::LocalRedefined: return "a variable is declared twice in one block";
        case DiagCode::DefinesNoMember: return "this defines a member that its class or namespace does not declare";
        case DiagCode::FunctionConflicting: return "a function is declared again with a different type";
        case DiagCode::FunctionOnlyAttribute: return "this attribute applies to functions only";
        case DiagCode::IgnoredFunctionAttribute: return "this attribute applies to functions only and is ignored here";
        case DiagCode::IgnoredAttribute: return "this attribute does not apply to this declaration and is ignored";
        case DiagCode::AttributeNeedsExternalName: return "this attribute needs a variable or function that other files can see";
        case DiagCode::AttributeIndexOutOfBounds: return "this attribute names a parameter that the function does not have";
        case DiagCode::AttributeArgumentCount: return "this attribute does not take that number of arguments";
        case DiagCode::ListForEllipsis: return "a list in braces cannot be passed to \"...\"";
        case DiagCode::OverloadedNameForEllipsis: return "the name of an overloaded function passed to \"...\" does not say which one";
        case DiagCode::AutoNotDeduced: return "what \"auto\" stands for cannot be told from this initializer";
        case DiagCode::NewAutoList: return "\"new auto\" takes no list in braces";
        case DiagCode::EnumNotDefinedHere: return "an enumeration with no name is declared here and not defined before";
        case DiagCode::TemplateTemplateWithoutParams: return "a template template parameter needs parameters of its own";
        case DiagCode::SpecializationInFriend: return "a friend declaration cannot be or define a specialization";
        case DiagCode::QualifiedUnnamedBitField: return "an unnamed bit-field cannot be const or volatile";
        case DiagCode::FriendTemplateDefault: return "a friend template that is not defined here takes no default argument";
        case DiagCode::ReferenceToReference: return "a reference to a reference is declared";
        case DiagCode::AutoInOwnInitializer: return "a variable declared \"auto\" is used in its own initializer";
        case DiagCode::JumpIntoHandler: return "a jump into a try block or a handler";
        case DiagCode::BoolSigned: return "\"bool\", or a type that is named, cannot be signed or unsigned";
        case DiagCode::LeaveOutsideTry: return "\"__leave\" outside a \"__try\" block";
        case DiagCode::AllocationInNamespace: return "an allocation function belongs at file scope or in a class, not in a namespace";
        case DiagCode::AllocationStatic: return "an allocation function at file scope cannot be 'static'";
        case DiagCode::DesignatorMismatch: return "'.name' initializes a member of a class and '[n]' an element of an array, and this is the other or neither";
        case DiagCode::MemberExtern: return "a member cannot be declared 'extern'";
        case DiagCode::TagDefinedInResult: return "a type cannot be defined in the result type of a function";
        case DiagCode::RegisterInCxx17: return "'register' is no longer part of C++ since C++17";
        case DiagCode::ExceptionSpecInCxx17: return "a list of types in 'throw(...)' is no longer part of C++ since C++17";
        case DiagCode::TypeDefinedInAlias: return "a class cannot be defined in an alias template";
        case DiagCode::NamespaceAsValue: return "a namespace is named where a value is needed";
        case DiagCode::PartialSpecializationFriend: return "a partial specialization cannot be a friend";
        case DiagCode::FriendTypeElaborated: return "a friend that is a type of a template needs \"class\", \"struct\" or \"union\"";
        case DiagCode::ConversionReturnType: return "a conversion function cannot write part of a return type after \"operator auto\"";
        case DiagCode::IncompleteTypeid: return "\"typeid\" of a class that is only declared";
        case DiagCode::IncompleteTrait: return "a type trait asks about a class that is only declared";
        case DiagCode::ClassDefinedInType: return "a class cannot be defined in a parameter or a result type (is a ';' missing after it?)";
        case DiagCode::TypeDefinedInExpression: return "a type cannot be defined in a cast, a template argument, \"sizeof\" or the like";
        case DiagCode::EnumDefinedInType: return "an enumeration cannot be defined in a parameter or a result type";
        case DiagCode::BindingNoValue: return "a structured binding needs an initializer";
        case DiagCode::BindingConstexpr: return "a structured binding cannot be declared \"constexpr\"";
        case DiagCode::BindingSpecifier: return "a structured binding takes only \"static\", \"thread_local\", \"const\" and \"volatile\" besides \"auto\"";
        case DiagCode::BindingMember: return "a structured binding cannot be a member of a class";
        case DiagCode::FieldOutsideClass: return "a member that is not static cannot be defined outside its class";
        case DiagCode::MemberOfTypeName: return "\".\" and \"->\" take an object; a member of a type is named with \"::\"";
        case DiagCode::SubscriptEmpty: return "there is no index between \"[\" and \"]\"";
        case DiagCode::DefaultArgumentNotOfFunction: return "a default argument is written only in a declaration of the function itself";
        case DiagCode::DefaultArgumentAddedOutside: return "a member of a class template is given its default arguments in the class";
        case DiagCode::DefaultArgumentOfSpecialization: return "an explicit specialization takes no default arguments";
        case DiagCode::DefaultArgumentUsesLocal: return "a default argument cannot use a local variable or \"this\"";
        case DiagCode::StringOfOtherCharacters: return "an array cannot be initialized by a string of characters of another type";
        case DiagCode::AutoFromEmptyList: return "\"auto\" cannot be deduced from an empty list";
        case DiagCode::ThrownIncomplete: return "a class that is never defined, or a pointer to one, cannot be thrown";
        case DiagCode::ExternOnStaticMember: return "the definition of a static data member takes no storage class";
        case DiagCode::ThreadLocalDiffers: return "one declaration of this variable is thread_local and another is not";
        case DiagCode::ThisNotCaptured: return "'this' is used in a lambda that does not capture it";
        case DiagCode::DeducedVoid: return "a variable cannot take its type from a value of type void";
        case DiagCode::TypedefTakesClassName: return "a typedef gives the name of a class to another type";
        case DiagCode::MemberWithTemplateArguments: return "a data member cannot have template arguments";
        case DiagCode::MemberIsType: return "a member that is a type cannot be named after '.' or '->'";
        case DiagCode::CatchRValueReference: return "an exception cannot be caught by rvalue reference";
        case DiagCode::NoexceptMissing: return "this function is declared again without the \"noexcept\" it was declared with";
        case DiagCode::ReferenceMemberPointer: return "there is no pointer to a member that is a reference";
        case DiagCode::QualifiedFunctionParameter: return "a parameter cannot have a function type with 'const', 'volatile' or a reference qualifier";
        case DiagCode::TypeidNeedsTypeinfo: return "include <typeinfo> before using typeid";
        case DiagCode::ConstexprForm: return "a function cannot be constexpr as it is written";
        case DiagCode::ConstexprNoLiteral: return "a constexpr variable or function uses a class that no constant expression can make";
        case DiagCode::ConstexprMismatch: return "one declaration of the function says \"constexpr\" and another does not";
        case DiagCode::ConstinitNotConstant: return "a constinit variable is not given a constant value";
        case DiagCode::ConstevalNotConstant: return "a call of a consteval function is given what is no constant";
        case DiagCode::DeclspecStorage: return "this __declspec cannot be given to a declaration of this kind";
        case DiagCode::NoreturnNotFunction: return "'noreturn' can only be written on a function";
        case DiagCode::ParameterNotDeclared: return "the parameter is not declared";
        case DiagCode::StorageClassNotHere: return "'auto' and 'register' are for a variable of a block";
        case DiagCode::NoreturnNotFirst: return "a function declared 'noreturn' must say so on its first declaration";
        case DiagCode::FallthroughOutsideSwitch: return "'fallthrough' is only allowed inside a switch";
        case DiagCode::AttributeNotOfDeclaration: return "this attribute cannot be applied where it is written";
        case DiagCode::BuiltinRedeclared: return "a name of the compiler's own is declared again";
        case DiagCode::FlexibleArrayInitialized: return "a flexible array member cannot be initialized here";
        case DiagCode::OffsetOfBitField: return "the offset of a bit-field cannot be computed";
        case DiagCode::NoPrototypeConvention: return "a function with no prototype cannot use this calling convention";
        case DiagCode::AutoCannotBeWritten: return "'auto' cannot be written here in C";
        case DiagCode::FallthroughOnDeclaration: return "'fallthrough' is written on an empty statement, not on a declaration";
        case DiagCode::AttributeBeforeFriend: return "an attribute list cannot stand before 'friend' unless the friend is defined";
        case DiagCode::AlignasCannotBeWritten: return "'alignas' cannot be written on an enumeration, a typedef, a function, a parameter, a handler's variable or a bit-field";
        case DiagCode::FallthroughNotBeforeCase: return "'fallthrough' must come right before a case or default label";
        case DiagCode::AlignasTooSmall: return "'alignas' asks for less alignment than the type has";
        case DiagCode::DllImportDefinition: return "a 'dllimport' static data member cannot be defined here";
        case DiagCode::DllLocalClass: return "a class declared 'dllexport' or 'dllimport' must have external linkage";
        case DiagCode::TypedefAsTag: return "a typedef is named after \"struct\", \"class\" or \"union\"";
        case DiagCode::LiteralOperatorParameters: return "a literal operator cannot take these parameters, or a default argument";
        case DiagCode::LiteralOperatorPlace: return "a literal operator must be declared in a namespace";
        case DiagCode::AutoCastValues: return "a cast to 'auto' takes exactly one value, which is no braced list";
        case DiagCode::MemberNamedAsItsClass: return "a member that is no constructor or data field has the name of its class";
        case DiagCode::DeclaredAsAnotherKind: return "one name is declared in one scope as two kinds of thing";
        case DiagCode::MemberRedeclared: return "a member of this name, or a function with these parameters, is already declared in the class";
        case DiagCode::SpecifiersDoNotFit: return "these specifiers do not go together, or not with this declaration";
        case DiagCode::SpecialFunctionForm: return "a constructor, destructor, conversion or operator function cannot be declared so";
        case DiagCode::FunctionQualifiers: return "only a member function that is not static takes const, volatile, & or && after its parameters";
        case DiagCode::PropertyWithoutAccessor: return "this property declares no get or put function for what is done with it";
        case DiagCode::AddressOfProperty: return "a property has no address";
        case DiagCode::OverridesNothing: return "this function says override or final, but no base class has a virtual function of its name with these parameters";
        case DiagCode::MemberOfUndefined: return "a member is looked for in a class that is only declared here, not defined: is the header that defines it included?";
        case DiagCode::NotVirtual: return "\"= 0\", override and final are for a virtual function, and override for one that overrides another";
        case DiagCode::MemberBoundToTemporary: return "a member that is a reference is bound to a temporary";
        case DiagCode::NoTemplateToSpecialize: return "no function template matches this specialization";
        case DiagCode::SpecializedAfterUse: return "a template is specialized after it is used";
        case DiagCode::InstantiatedUndefined: return "a function template that is never defined is explicitly instantiated";
        case DiagCode::MemberTemplateHeaders: return "the template parameter lists do not match those of the member being defined";
        case DiagCode::CannotBeSpecialized: return "the template cannot be specialized: its declaration says that a program may not";
        case DiagCode::SpecializedElsewhere: return "a template is specialized or instantiated in a namespace that is not its own";
        case DiagCode::NewReference: return "a reference cannot be made by 'new'";
        case DiagCode::NoFinalOverrider: return "two bases override a virtual function of a virtual base, and this class does not";
        case DiagCode::OverridesFinal: return "this function overrides one that is final";
        case DiagCode::OverridesOtherReturn: return "a virtual function returns another type than the function it overrides";
        case DiagCode::BitFieldForm: return "a bit-field needs an integer type and a width from 1 to that type's";
        case DiagCode::StaticMemberValue: return "a static member that is not inline is given a value in its class only if it is a const number, and a constexpr one always";
        case DiagCode::NoBaseClass: return "a base cannot be anything but a class, nor a union, a final class, one that is not complete or one named twice, and a union has none";
        case DiagCode::TypeCannotBe: return "there is no such type: an array of references, functions, void or arrays without a bound, a pointer to a reference, a reference to void, or a function that returns an array or a function";
        case DiagCode::SizeofNotPack: return "sizeof... names a parameter pack";
        case DiagCode::DefaultArgumentAddedToTemplate: return "a function template is given its default arguments where it is first declared";
        case DiagCode::VoidForEllipsis: return "a value of type void cannot be passed to \"...\"";
        case DiagCode::VoidParameter: return "void as a parameter means that there is none: it stands alone, with no name and no qualifiers";
        case DiagCode::DefaultArgumentMissing: return "a parameter after one with a default argument needs one too";
        case DiagCode::MainForm: return "main returns int, takes nothing or an int and one or two more, and is not static, inline or constexpr";
        case DiagCode::VoidObject: return "nothing can be declared of type void";
        case DiagCode::ArrayWithoutBound: return "this array needs a bound: it is given no value here, or is not the last member";
        case DiagCode::MemberOfItsOwnClass: return "a class cannot have a member of its own type";
        case DiagCode::FunctionWithoutType: return "a function is declared with no type";
        case DiagCode::DefaultArgumentAgain: return "the parameter has a default argument in an earlier declaration";
        case DiagCode::SpecializesNothing: return "a partial specialization for the template's own parameters";
        case DiagCode::FunctionRedefined: return "a function is defined twice with the same type";
        case DiagCode::VariableRedefined: return "a variable is defined twice with the same type";
        case DiagCode::AssignToConst: return "a const variable is assigned to";
        case DiagCode::AssignInConstFunction: return "a const member function cannot change a member of its object";
        case DiagCode::AssignToConstNamed: return "this is declared const, so it cannot be changed";
        case DiagCode::NotAnLvalue: return "the operator needs an lvalue that can be changed: a value or an array is none";
        case DiagCode::StaticAssertFailed: return "a static_assert condition is false";
        case DiagCode::NegativeArraySize: return "an array is declared with a negative size";
        case DiagCode::ArraySizeNotInteger: return "the size of an array is not a whole number";
        case DiagCode::AbstractClassObject: return "an object of an abstract class is made";
        case DiagCode::DeletedFunction: return "the function called is deleted";
        case DiagCode::NotCallable: return "a value that is not a function is called";
        case DiagCode::OverloadedNameAlone: return "the name of an overloaded function does not say which one is meant";
        case DiagCode::ArrowOnObject: return "\"->\" needs a pointer or an object with operator->";
        case DiagCode::NotACondition: return "the value cannot be a condition";
        case DiagCode::ClassNotMade: return "nothing converts the value to the class";
        case DiagCode::InvalidOperands: return "invalid operands to the operator";
        case DiagCode::InvalidConversion: return "the value cannot be converted to the type of the variable";
        case DiagCode::None:
        case DiagCode::Count: break;
    }
    return "a problem in the program";
}

void sema_begin(Sema* s, Parser* p, const SemaOptions& options) {
    Arena arena = s->arena;
    Arena scratch = s->scratch;
    Arena type_arena = s->type_arena;
    Arena layout_arena = s->layout_arena;
    Arena info_arena = s->info_arena;
    Arena inst_arena = s->inst_arena;
    Arena targ_arena = s->targ_arena;
    *s = {};
    s->arena = arena;
    s->scratch = scratch;
    s->type_arena = type_arena;
    s->layout_arena = layout_arena;
    s->info_arena = info_arena;
    s->inst_arena = inst_arena;
    s->targ_arena = targ_arena;
    arena_reset(&s->arena);
    arena_reset(&s->scratch);
    arena_reset(&s->type_arena);
    arena_reset(&s->layout_arena);
    arena_reset(&s->info_arena);
    arena_reset(&s->inst_arena);
    arena_reset(&s->targ_arena);
    s->p = p;
    s->options = options;
    s->types.init(&s->type_arena, 1 << 14);
    s->type_hash.init(&s->arena, 1 << 14);
    s->type_lists.init(&s->arena, 1 << 12);
    s->info.init_zero(&s->info_arena, p->decls.count);
    s->tag_keys.init_zero(&s->arena, p->decls.count);
    s->tag_defs.init_zero(&s->arena, p->decls.count);
    s->info_index.init(&s->arena, 1 << 12);
    s->member_fns_listed.init(&s->arena, 1 << 8);
    s->member_fns.init(&s->arena, 1 << 10);
    s->member_fn_list.init(&s->arena, 1 << 10);
    s->layouts.init(&s->layout_arena, 1 << 10);
    s->field_decls.init(&s->arena, 1 << 12);
    s->field_offsets.init(&s->arena, 1 << 12);
    s->bases.init(&s->arena, 1 << 10);
    s->base_specs.init(&s->arena, 1 << 10);
    s->work.init(&s->arena);
    s->insts.init(&s->inst_arena, 1 << 10);
    Inst no_inst = {};
    s->insts.push(no_inst);
    s->inst_hash.init(&s->arena, 1 << 12);
    s->targs.init(&s->targ_arena, 1 << 12);
    s->wide_args.init(&s->arena);
    s->subobject_places.init(&s->arena, 16);
    TArg no_arg = {};
    s->targs.push(no_arg);
    s->completed.init(&s->arena);
    s->pack_subs.init(&s->arena);
    s->closure_binds.init(&s->arena, 1 << 4);
    s->closure_bind_list.init(&s->arena);
    s->closure_elements.init(&s->arena);
    s->outer_packs.init(&s->arena);
    s->call_params.init(&s->arena);
    s->const_cells.init(&s->arena);
    s->const_blocks.init(&s->arena, 1 << 8);
    s->const_block_list.init(&s->arena);
    s->const_variable_blocks.init(&s->arena, 1 << 4);
    s->const_calls.init(&s->arena, 1 << 6);
    s->const_call_list.init(&s->arena);
    s->lambda_spans.init(&s->arena);
    s->lambdas_around_lambdas.init(&s->arena);
    s->declared_once.init_zero(&s->arena, p->decls.count);
    s->param_needs.init_zero(&s->arena, p->decls.count);
    s->local_numbers.init(&s->arena);
    s->class_words.init(&s->arena, 1 << 10);
    s->destroyed.init(&s->arena, 1 << 10);
    for (HashMap<u64, u32>& known : s->own_specials) known.init(&s->arena);
    for (HashMap<u64, u32>& known : s->special_shapes) known.init(&s->arena);
    s->trait_ids.init(&s->arena, 1 << 8);
    s->spec_insts.init(&s->arena);
    s->class_asked.init(&s->arena);
    s->asked_members.init(&s->arena, 64);
    s->written_types.init(&s->arena);
    s->overload_index.init(&s->arena, 1 << 10);
    s->overload_list.init(&s->arena);
    s->callees.init(&s->arena, 1 << 10);
    s->bad_template_ids.init(&s->arena, 64);
    s->first_called.init(&s->arena, 64);
    s->range_vars.init(&s->arena, 1 << 8);
    s->inst_exprs.init(&s->arena, 1 << 10);
    s->unequal_told.init(&s->arena, 1 << 6);
    s->no_conversions.init(&s->arena, 1 << 8);
    s->closure_results.init(&s->arena, 1 << 8);
    s->closure_sizes.init(&s->arena, 1 << 6);
    s->closure_told.init(&s->arena, 1 << 6);
    s->class_variables.init(&s->arena, 1 << 6);
    s->closure_ends_empty.init(&s->arena, 1 << 4);
    s->closure_layouts.init(&s->arena, 1 << 6);
    s->plain_classes.init(&s->arena, 1 << 8);
    s->vtables_kept.init(&s->arena, 1 << 8);
    s->vtables_kept_list.init(&s->arena);
    s->vtable_slots.init(&s->arena);
    s->vtable_places.init(&s->arena, 1 << 8);
    s->mangled.init(&s->arena, 1 << 10);
    s->mangled_text.init(&s->arena);
    s->static_closures.init(&s->arena, 1 << 8);
    s->static_templates.init(&s->arena, 1 << 8);
    s->branch_values.init(&s->arena);
    s->branches_run.init(&s->arena);
    s->immediate_names.init(&s->arena);
    s->immediate_known.init(&s->arena);
    s->moves_fine.init(&s->arena);
    s->virtual_asked.init(&s->arena, 16);
    s->looked_into.init(&s->arena, 64);
    s->named_from.init(&s->arena, 64);
    s->instantiated_whole.init(&s->arena);
    s->never_values.init(&s->arena, 4);
    s->body_insts.init(&s->arena, 64);
    s->generic_calls.init(&s->arena);
    s->asks.init(&s->arena);
    s->body_inst_asked.init(&s->arena, 64);
    s->generic_call_asked.init(&s->arena);
    s->generic_call_index.init(&s->arena, 1 << 4);
    s->body_inst_index.init(&s->arena, 1 << 8);
    s->made_by_compiler.init(&s->arena, 1 << 4);
    s->body_inst_next.init(&s->arena, 64);
    s->outside_templates.init(&s->arena);
    s->operator_usings.init(&s->arena);
    s->using_directives.init(&s->arena);
    s->outside_defs.init(&s->arena, 1 << 8);
    s->static_definitions_typed.init(&s->arena, 1 << 6);
    s->outside_list.init(&s->arena, 64);
    s->member_class_next.init(&s->arena, 1 << 4);
    s->member_class_next_all.init(&s->arena, 1 << 4);
    s->member_class_insts.init(&s->arena, 1 << 4);
    s->exported_bases.init(&s->arena, 16);
    s->trivial_asked.init(&s->arena, 64);
    s->instantiated_here.init(&s->arena, 16);
    s->imported_members.init(&s->arena, 4);
    s->extern_instances.init(&s->arena, 4);
    s->special_defs.init(&s->arena, 1 << 6);
    s->special_list.init(&s->arena, 16);
    s->noted.init(&s->arena, 1 << 10);
    s->decltype_lambdas.init(&s->arena, 16);
    s->decltype_roots.init(&s->arena, 16);
    s->deduction_insts.init(&s->arena);
    s->deductions.init(&s->arena, 1 << 10);
    s->assignable_members.init(&s->arena, 1 << 8);
    s->class_answers.init(&s->arena, 1 << 8);
    s->moved_members.init(&s->arena, 1 << 8);
    s->lambda_functions.init(&s->arena, 1 << 8);
    s->argument_lambdas.init(&s->arena, 1 << 4);
    s->models.init(&s->arena, 1 << 8);
    s->early_models.init(&s->arena, 1 << 4);
    s->operator_results.init(&s->arena, 1 << 10);
    s->operator_result_words.init(&s->arena);
    s->constructor_results.init(&s->arena, 1 << 10);
    for (HashMap<u64, u64>& cache : s->conversions) cache.init(&s->arena);
    s->inst_specs.init(&s->arena);
    s->spec_args.init(&s->arena);
    s->spec_last.init(&s->arena);
    s->spec_prev.init(&s->arena);
    s->function_spec_insts.init(&s->arena, 1 << 4);
    Type none = {};
    s->types.push(none);
    for (u32 b = 1; b <= static_cast<u32>(Builtin::NullPtr); ++b) {
        s->builtin[b] = make(s, TypeKind::Builtin, static_cast<Builtin>(b), 0, 0, 0, 0, nullptr, 0, 0);
    }
    if (p->lang_c) {
        // (C has no types of their own for these: "wchar_t" and "char16_t" name unsigned short, "char32_t" unsigned int.)
        s->builtin[static_cast<u32>(Builtin::WChar)] = s->builtin[static_cast<u32>(Builtin::Char16)] = type_builtin(s, Builtin::UShort);
        s->builtin[static_cast<u32>(Builtin::Char32)] = type_builtin(s, Builtin::UInt);
        s->builtin[static_cast<u32>(Builtin::Char8)] = type_builtin(s, Builtin::Char);
    }
    templates_begin(s);
    if (p->lang_c || p->cxx_designator_chains) c_designated_inits(s);
    find_base_names(s);
}

const char* why_name(Why why) {
    switch (why) {
        case Why::None: return "none";
        case Why::Template: return "template";
        case Why::Dependent: return "dependent";
        case Why::Decltype: return "decltype";
        case Why::Auto: return "auto";
        case Why::UnknownName: return "unknown-name";
        case Why::Syntax: return "syntax";
        case Why::Constant: return "constant";
        case Why::Incomplete: return "incomplete";
        case Why::Cycle: return "cycle";
        case Why::NoUniqueAddress: return "no-unique-address";
        case Why::MemberPointer: return "member-pointer";
        case Why::Override: return "override";
        case Why::Substitution: return "substitution";
        case Why::Trait: return "trait";
        case Why::Call: return "call";
        case Why::Constraint: return "constraint";
        case Why::Closure: return "closure";
        default: return "?";
    }
}

}  // namespace uc
