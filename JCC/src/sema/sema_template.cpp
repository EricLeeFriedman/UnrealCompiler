// Templates: instances, their arguments, and what an instance is made from.
//
// An Inst is a template with one list of arguments. Nothing is copied when it is made: the
// template's tokens are read again with the parameters standing for the arguments (find_binding),
// so a declaration inside a template is known by the pair (declaration, instance).
//
// A template parameter is found by position, not by declaration: its depth (how many templates
// are around its own) and its index in its list. A template declared twice has two sets of
// parameter declarations, and an instance holds the arguments of its definition's parameters in
// order, so position is what the two have in common.
//
// A class template's instance gets its definition when something needs it (inst_complete): the
// partial and explicit specializations are matched against the arguments by deduction, the most
// specialized one that fits is taken, and otherwise the template's own definition.
#include <cstring>

#include "base/hash.h"
#include "sema/sema_internal.h"

namespace uc {

static u32 member_class_template_specialization(Sema* s, u32 tmpl, u32 parent);

namespace {

// (128: boost::mp11's append_111_impl has 111, which "mp_append" of more than 11 lists uses, as "mp_copy_if" of that many
// elements does. What is kept by slot in a u64 looks no further than the first 64.)
const u32 kMaxParams = 128;

TemplateInfo* info_for(Sema* s, u32 key) {
    bool added = false;
    u32* slot = s->template_index.find_or_add(key, 0, &added);
    if (added) {
        TemplateInfo ti = {};
        ti.key = key;
        *slot = s->templates.push(ti);
    }
    return &s->templates.data[*slot];
}

const TemplateInfo* info_or_null(const Sema* s, u32 key) {
    const u32* slot = s->template_index.find(key);
    return slot != nullptr ? &s->templates.data[*slot] : nullptr;
}

}  // namespace

u32 template_definition(const Sema* s, u32 tmpl) {
    const TemplateInfo* ti = info_or_null(s, tmpl);
    return ti != nullptr && ti->definition != 0 && s->p->decls.data[ti->definition].kind == s->p->decls.data[tmpl].kind ? ti->definition : tmpl;
}

// Whether a specialization's class, or a variable's, has template parameters of its own: it
// is partial, not explicit.
bool has_own_params(const Sema* s, u32 decl) {
    const Parser* p = s->p;
    for (u32 c = p->decls.data[decl].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& child = p->decls.data[c];
        if (!is_template_param(child.kind)) continue;
        const Scope& scope = p->scopes.data[child.scope];
        if (scope.owner == decl && scope.reserved == 0) return true;
    }
    return false;
}

namespace {

// Whether explicit specialization `cls` lends its scope to its class template, which is only
// declared: "A<T>::" qualifiers then lead into it, for the partial specializations' members too.
static bool lends_scope(Sema* s, u32 cls) {
    const Parser* p = s->p;
    u32 tmpl = p->decls.data[cls].target;
    u32 primary = tmpl != 0 && p->decls.data[tmpl].kind == DeclKind::ClassTemplate ? p->decls.data[tmpl].target : 0;
    return primary != 0 && primary != cls && p->decls.data[cls].own_scope != 0 && p->decls.data[primary].own_scope == p->decls.data[cls].own_scope;
}

// Whether template parameter scope `heads` is the own head of the template whose parameters it
// holds: not a head written for the classes around it, which has the template's own head inside
// it (made right after it).
// (A function that is not a template has none: its head is its class's, "template <class...
// T, int... I> R Impl<Seq<I...>, T...>::Tag(int)".)
static bool own_head(const Parser* p, u32 heads) {
    u32 owner = p->scopes.data[heads].owner;
    if (owner != 0 && p->decls.data[owner].kind == DeclKind::Function &&
        !(p->decls.data[owner].parent != 0 && p->decls.data[p->decls.data[owner].parent].kind == DeclKind::FunctionTemplate)) {
        return false;
    }
    return heads + 1 >= p->scopes.count || p->scopes.data[heads + 1].kind != ScopeKind::TemplateParams || p->scopes.data[heads + 1].parent != heads;
}

u32 param_depth(Sema* s, u32 param) {
    u32 pos = s->param_pos.data[param];
    if ((pos >> 16) != 0) return (pos >> 16) - 1;
    const Parser* p = s->p;
    u32 depth = 0;
    u32 heads = p->decls.data[param].scope;
    u32 owner = p->scopes.data[heads].owner;
    u32 home = owner != 0 ? p->decls.data[owner].scope : 0;
    bool through_home = false;
    for (u32 sc = p->scopes.data[heads].parent; sc > 1; sc = p->scopes.data[sc].parent) {
        const Scope& scope = p->scopes.data[sc];
        through_home |= sc == home;
        if (scope.kind == ScopeKind::TemplateParams) {
            ++depth;
        } else if (scope.kind == ScopeKind::Function && scope.owner != 0 && (p->decls.data[scope.owner].flags & kDeclTemplated) &&
                   !(p->scopes.data[scope.parent].kind == ScopeKind::TemplateParams && p->scopes.data[scope.parent].owner == scope.owner)) {
            // (A function template defined outside its class, "template <class V> void
            // S::F(V&&) { []<class T>(...) {...}; }": its body's scope is in the class's, not
            // in its head's, which is a level.)
            ++depth;
        } else if (scope.kind == ScopeKind::Class && scope.owner != 0) {
            // An explicit specialization is a level with no parameters.
            if ((p->decls.data[scope.owner].flags & kDeclSpecialization) && !has_own_params(s, scope.owner)) ++depth;
            // (A class template's class defined outside where it is declared, "template <class
            // A> class N::C { ... }": its scope is in N's, not in its head's, which is a level.)
            const Decl& cls = p->decls.data[scope.owner];
            if ((cls.flags & kDeclTemplated) && !(cls.flags & kDeclSpecialization) && cls.parent != 0 &&
                p->decls.data[cls.parent].kind == DeclKind::ClassTemplate && p->scopes.data[scope.parent].kind != ScopeKind::TemplateParams) {
                ++depth;
            }
            // (So is a partial specialization written outside its namespace, "template <class T>
            // struct N::C<A<T>> { template <class U> struct B; };": its scope is in N's too.)
            if ((cls.flags & kDeclSpecialization) && has_own_params(s, scope.owner) && p->scopes.data[scope.parent].kind != ScopeKind::TemplateParams) ++depth;
        }
    }
    // A member template defined outside a class the program specializes itself,
    // "template <class U> void A<int>::f(U)": that class is a level too, which no head names.
    // (A plain class in it, the N of "template <class U> void A<int>::N::f(U)", is none.)
    u32 level = home;
    bool for_instance = false;
    while (!through_home && level > 1 && p->scopes.data[level].kind == ScopeKind::Class && p->scopes.data[level].owner != 0 &&
           !(p->decls.data[p->scopes.data[level].owner].flags & (kDeclSpecialization | kDeclTemplated))) {
        for_instance = for_instance || (p->decls.data[p->scopes.data[level].owner].reserved & kClassForInstance) != 0;
        level = p->decls.data[p->scopes.data[level].owner].scope;
    }
    // (Of one defined for an instance, "template <> struct A<int>::N { ... };", each template around it is one.)
    for (u32 sc = for_instance && depth == 0 ? level : 0; sc > 1 && p->scopes.data[sc].kind == ScopeKind::Class; sc = p->decls.data[p->scopes.data[sc].owner].scope) {
        depth += (p->decls.data[p->scopes.data[sc].owner].flags & (kDeclTemplated | kDeclSpecialization)) != 0 ? 1 : 0;
    }
    if (for_instance) through_home = true;
    // (Past the templates in it, which have heads: "template <class U> void A<int>::B<U>::f()".)
    for (u32 steps = 0; !through_home && level > 1 && steps < 64 && p->scopes.data[level].kind == ScopeKind::Class; ++steps) {
        const u32 cls = p->scopes.data[level].owner;
        if (cls == 0 || p->scopes.data[p->decls.data[cls].scope].kind != ScopeKind::Class || lends_scope(s, cls)) break;
        const bool partial = (p->decls.data[cls].flags & kDeclSpecialization) != 0 && has_own_params(s, cls);
        if (!partial && (p->decls.data[cls].flags & (kDeclTemplated | kDeclSpecialization)) != kDeclTemplated) break;
        level = p->decls.data[cls].scope;
    }
    for (u32 sc = level; !through_home && sc > 1 && p->scopes.data[sc].kind == ScopeKind::Class; sc = p->scopes.data[sc].parent) {
        u32 cls = p->scopes.data[sc].owner;
        // (Not one whose scope only stands in for a template that is never defined, reached by
        // a partial specialization's member, "template <class... T, int... I> template <class
        // U> R Impl<Seq<I...>, T...>::Add(U)" beside "template <> struct Impl<Seq<>>": its
        // first head is the class's level.)
        if (cls == 0 || !(p->decls.data[cls].flags & kDeclSpecialization) || has_own_params(s, cls) || ((depth != 0 || !own_head(p, heads)) && lends_scope(s, cls))) break;
        ++depth;
    }
    // (So is each "template <>" written before the head, for the classes around a member
    // template the program specializes for one of their instances, "template <> template <int
    // N> int TA<S>::init()": such a head has no scope.)
    if (!through_home && depth == 0) {
        u32 t = p->decls.data[param].tok;
        u32 nested = 0;
        for (u32 steps = 0; t > 0 && steps < 4096; --t, ++steps) {
            nested += angles_closed(tok_at(s, t));
            if (tok_is(s, t, Tok::Less) && nested-- == 0) break;
        }
        // (t is at the head's '<'.)
        for (; t >= 4 && kw_at(s, t - 1) == Kw::template_ && tok_is(s, t - 2, Tok::Greater) && tok_is(s, t - 3, Tok::Less) && kw_at(s, t - 4) == Kw::template_; t -= 3) ++depth;
    }
    s->param_pos.data[param] = (pos & 0xFFFF) | ((depth + 1) << 16);
    return depth;
}

// ---- argument lists -------------------------------------------------------------------------

u64 hash_args(const Sema* s, const TArg* args, u32 count, u64 h) {
    for (u32 i = 0; i < count; ++i) {
        const TArg& a = args[i];
        h = hash_u64(h ^ (u64{static_cast<u8>(a.kind)} << 56) ^ (u64{a.kind == ArgKind::Value ? a.reserved : u8{0}} << 48) ^ a.type);
        if (a.kind == ArgKind::Pack) {
            h = hash_args(s, s->targs.data + pack_first(a), pack_count(a), h ^ pack_count(a));
        } else if (a.kind == ArgKind::Expansion) {
            h = hash_args(s, s->targs.data + a.value, 1, h);
        } else {
            h = hash_u64(h ^ a.value);
        }
    }
    return h;
}

TArg type_arg(QualType type) {
    TArg a = {};
    a.kind = ArgKind::Type;
    a.type = type;
    return a;
}

TArg dependent_arg(Why why) {
    TArg a = {};
    a.kind = ArgKind::Dependent;
    a.value = static_cast<u64>(why);
    return a;
}

// The reason the first argument that is not known gives.
Why args_why(const Sema* s, const TArg* args, u32 count) {
    for (u32 i = 0; i < count; ++i) {
        const TArg& a = args[i];
        Why why = Why::None;
        switch (a.kind) {
            case ArgKind::Type:
                if (is_unresolved(s, a.type)) why = unresolved_why(s, a.type);
                break;
            case ArgKind::Dependent: why = static_cast<Why>(a.value); break;
            case ArgKind::ValueParam: why = Why::Dependent; break;
            case ArgKind::Expansion: why = Why::Dependent; break;
            case ArgKind::Pack: why = args_why(s, s->targs.data + pack_first(a), pack_count(a)); break;
            case ArgKind::Template:
                if (s->p->decls.data[static_cast<u32>(a.value)].kind == DeclKind::TemplateTemplateParam) why = Why::Dependent;
                break;
            default: break;
        }
        if (why != Why::None) return why;
    }
    return Why::None;
}

u32 inst_depth(const Sema* s, u32 parent) { return parent != 0 ? s->insts.data[parent].depth + 1u : 0u; }

// An instance nothing else can find: its bindings are for reading tokens once.
u32 temp_inst(Sema* s, u32 tmpl, u32 parent, const TArg* binds, u32 count) {
    Inst in = {};
    in.tmpl = tmpl;
    in.parent = parent;
    in.depth = static_cast<u16>(inst_depth(s, parent));
    in.first_bind = s->targs.count;
    in.bind_count = count;
    in.flags = kInstChosen;
    if (count != 0) s->targs.append(binds, count);
    return s->insts.push(in);
}

// temp_inst for a function template's arguments that are all known: one instance for each such
// list, so that what is worked out for it (its type, its constraints, its body's types) is
// worked out once. Arguments still dependent get one of their own each time, as their meaning
// depends on what is bound around them.
u32 shared_temp_inst(Sema* s, u32 tmpl, u32 parent, const TArg* binds, u32 count) {
    for (u32 i = 0; i < count; ++i) {
        if (binds[i].kind == ArgKind::None) return temp_inst(s, tmpl, parent, binds, count);
    }
    if (args_why(s, binds, count) != Why::None) return temp_inst(s, tmpl, parent, binds, count);
    u64 key = hash_args(s, binds, count, hash_u64((u64{tmpl} << 32) ^ parent ^ 0x46554e4354494f4eull));
    if (key == ~0ull) key = 0;
    u32* head = s->inst_hash.find(key);
    if (head != nullptr) {
        for (u32 i = *head; i != 0; i = s->insts.data[i].next) {
            const Inst& one = s->insts.data[i];
            if (one.tmpl == tmpl && one.parent == parent && one.arg_count == 0 && args_equal(s, s->targs.data + one.first_bind, one.bind_count, binds, count)) return i;
        }
    }
    // The same list written another way, "F<Item>" where Item is found through a using-directive and where it is the class's own name: one
    // function, whose lambdas are then of one type in every call of it. (The first instance of such lists, by the types they mean.)
    u64 meant = hash_u64((u64{tmpl} << 32) ^ parent ^ 0x43414e4f4e494341ull);
    for (u32 i = 0; i < count; ++i) {
        TArg a = binds[i];
        if (a.kind == ArgKind::Type) a.type = canonical(s, a.type);
        meant = hash_args(s, &a, 1, meant);
    }
    if (meant == ~0ull) meant = 0;
    if (const u32* first = s->inst_hash.find(meant)) {
        const Inst& one = s->insts.data[*first];
        if (one.tmpl == tmpl && one.parent == parent && one.arg_count == 0 && same_args(s, s->targs.data + one.first_bind, one.bind_count, binds, count)) return *first;
    }
    u32 index = temp_inst(s, tmpl, parent, binds, count);
    s->insts.data[index].next = head != nullptr ? *head : 0;
    s->inst_hash.put(key, index);
    s->inst_hash.put(meant, index);
    return index;
}

u32 intern_inst(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count, u8 flags, u32 written) {
    u64 key = hash_args(s, args, count, hash_u64((u64{tmpl} << 32) | parent));
    if (key == ~0ull) key = 0;
    u32* head = s->inst_hash.find(key);
    if (head != nullptr) {
        for (u32 i = *head; i != 0; i = s->insts.data[i].next) {
            const Inst& one = s->insts.data[i];
            if (one.tmpl == tmpl && one.parent == parent && args_equal(s, s->targs.data + one.first_arg, one.arg_count, args, count)) return i;
        }
    }
    Inst in = {};
    in.tmpl = tmpl;
    in.parent = parent;
    in.depth = static_cast<u16>(inst_depth(s, parent));
    in.first_arg = s->targs.count;
    in.arg_count = count;
    in.flags = flags;
    in.written = static_cast<u8>(min_of<u32>(written, 254) + 1);
    in.next = head != nullptr ? *head : 0;
    if (count != 0) s->targs.append(args, count);
    DeclKind kind = s->p->decls.data[tmpl].kind;
    if (kind == DeclKind::AliasTemplate) {
        // An alias has one definition, and its parameters are the template's.
        in.pattern = s->p->decls.data[tmpl].target;
        in.first_bind = in.first_arg;
        in.bind_count = count;
        in.flags |= kInstChosen;
    }
    u32 index = s->insts.push(in);
    s->inst_hash.put(key, index);
    ++s->stats.instances;
    return index;
}

// ---- binding arguments to parameters --------------------------------------------------------

// Whether pointers to members `a` and `b` are of one class and member type, where the class is
// named two ways: a partial specialization's own name inside it ("TDeleter<ThisType,
// &ThisType::Finish>" in TPromise<void, C>) is a record of the specialization's declaration, and
// the class the argument names is one of the primary template's, of the same instance.
static bool same_member_pointer(Sema* s, QualType a, QualType b) {
    if (a == 0 || b == 0 || is_unresolved(s, a) || is_unresolved(s, b)) return false;
    const Type ta = canonical_type(s, a);
    const Type tb = canonical_type(s, b);
    if (ta.kind != TypeKind::MemberPointer || tb.kind != TypeKind::MemberPointer) return false;
    if ((canonical(s, ta.a) & ~kQualMask) != (canonical(s, tb.a) & ~kQualMask)) return false;
    const Type ca = canonical_type(s, ta.b);
    const Type cb = canonical_type(s, tb.b);
    return ca.kind == TypeKind::Record && cb.kind == TypeKind::Record && ca.d != 0 && ca.d == cb.d;
}

// Whether a pointer to a function or to a member function, an argument of type `given`, is certainly none for a parameter of type `to`:
// it is converted by dropping its "noexcept" alone, [temp.arg.nontype]/2.
static bool function_does_not_fit(Sema* s, QualType to, QualType given) {
    if (given == 0 || is_unresolved(s, given)) return false;
    const Type tt = canonical_type(s, to);
    const Type gt = canonical_type(s, given);
    if (tt.kind == TypeKind::MemberPointer) {
        if (gt.kind != TypeKind::MemberPointer) return (gt.kind == TypeKind::Pointer || gt.kind == TypeKind::Function) && canonical_type(s, tt.a).kind == TypeKind::Function;
        if ((canonical(s, to) & ~kQualMask) == (canonical(s, given) & ~kQualMask) || same_member_pointer(s, to, given)) return false;
        const QualType quiet = type_member_pointer(s, type_without_noexcept(s, gt.a), gt.b);
        return (canonical(s, to) & ~kQualMask) != (canonical(s, quiet) & ~kQualMask) && !same_member_pointer(s, to, quiet);
    }
    const bool points = tt.kind == TypeKind::Pointer || tt.kind == TypeKind::LValueRef || tt.kind == TypeKind::RValueRef;
    const QualType wanted = points ? canonical(s, tt.a) : canonical(s, to);
    const Type wf = canonical_type(s, wanted);
    if (gt.kind == TypeKind::MemberPointer && (points || wf.kind == TypeKind::Function)) return true;
    if (wf.kind != TypeKind::Function) return false;
    const QualType has = gt.kind == TypeKind::Pointer || gt.kind == TypeKind::LValueRef || gt.kind == TypeKind::RValueRef ? canonical(s, gt.a) : canonical(s, given);
    const Type hf = canonical_type(s, has);
    if (hf.kind != TypeKind::Function || wanted == has) return false;
    // (One that may throw, for a parameter that may not.)
    if (type_without_noexcept(s, wanted) == has) return true;
    // (Of another type: told where a number or a pointer is another. A class may be named two ways.)
    if (wf.c != hf.c || ((wf.flags ^ hf.flags) & kTypeVariadic) != 0) return true;
    for (u32 i = 0; i <= wf.c; ++i) {
        const QualType a = i == wf.c ? wf.a : s->type_lists.data[wf.b + i];
        const QualType b = i == wf.c ? hf.a : s->type_lists.data[hf.b + i];
        if (is_unresolved(s, a) || is_unresolved(s, b)) return false;
        const Type ta = canonical_type(s, a);
        const Type tb = canonical_type(s, b);
        if (ta.kind != tb.kind || (ta.kind == TypeKind::Builtin && canonical(s, a) != canonical(s, b))) return true;
    }
    return false;
}

// A value as a template value parameter of type `param_type` holds it. False if the type is one
// whose values this stage does not carry (a pointer, a class).
bool convert_value(Sema* s, QualType param_type, const TArg& in, TArg* out) {
    *out = in;
    if (param_type == 0 || is_unresolved(s, param_type)) return true;  // auto, or not known: as the expression has it
    const Type& ct = canonical_type(s, param_type);
    u64 bits = in.value;
    if (in.reserved == kArgFloating) return floating_arg(s, param_type, in, out);
    if (wide_arg(s, param_type, in, out)) return true;
    // A function's address for a parameter that is a pointer to a function, a data member's for
    // one that is a pointer to a member: as given.
    // (A parameter written as a function type, "void g(const int&)", is a pointer to it: [temp.param]/8.)
    if ((in.reserved == kArgFunction && (ct.kind == TypeKind::Pointer || ct.kind == TypeKind::Function)) || (in.reserved == kArgMember && ct.kind == TypeKind::MemberPointer)) return true;
    // (Or one that is a reference to a function, "void (&F)(T*)".)
    if (in.reserved == kArgFunction && ct.kind == TypeKind::LValueRef && canonical_type(s, ct.a).kind == TypeKind::Function) return true;
    // A member function's for a parameter that is a pointer to a member function of that type
    // (of another type, convert_arg tells the arguments do not fit).
    if (in.reserved == kArgFunction && ct.kind == TypeKind::MemberPointer) return true;
    // The null pointer, "nullptr", for a parameter that is a pointer: that pointer's null.
    if ((ct.kind == TypeKind::Pointer || ct.kind == TypeKind::MemberPointer) && in.reserved == 0 && in.type != 0) {
        const Type& given = canonical_type(s, in.type);
        // (Or a constant that is null of the parameter's own type, "constexpr int C::* None = nullptr;".)
        const bool same = given.kind == ct.kind && (canonical(s, given.a) & ~kQualMask) == (canonical(s, ct.a) & ~kQualMask) && (ct.kind == TypeKind::Pointer || given.b == ct.b);
        if (!same && !(given.kind == TypeKind::Builtin && given.builtin == Builtin::NullPtr)) return false;
        if (same && in.value != 0 && in.value != kNullDataMember) return false;
        out->type = type_of(s, param_type).canonical;
        // (A null pointer to a data member is -1, not the offset zero of the first member.)
        out->value = ct.kind == TypeKind::MemberPointer && canonical_type(s, ct.a).kind != TypeKind::Function ? ~u64{0} : 0;
        return true;
    }
    if (ct.kind == TypeKind::Builtin) {
        if (ct.builtin == Builtin::NullPtr) {
            // "template <decltype(nullptr)>" given "nullptr": its one value.
            if (in.reserved != 0 || in.type == 0) return false;
            const Type& given = canonical_type(s, in.type);
            if (!(given.kind == TypeKind::Builtin && given.builtin == Builtin::NullPtr)) return false;
            bits = 0;
        } else if (ct.builtin == Builtin::Bool) {
            bits = bits != 0 ? 1 : 0;
        } else if (builtin_is_integer(ct.builtin)) {
            u32 size = builtin_size(ct.builtin);
            if (size < 8) {
                u64 mask = (1ull << (size * 8)) - 1;
                bits &= mask;
                if (builtin_is_signed(ct.builtin) && ((bits >> (size * 8 - 1)) & 1)) bits |= ~mask;
            }
        } else {
            return false;
        }
    } else if (ct.kind != TypeKind::Enum) {
        return false;
    }
    out->type = type_of(s, param_type).canonical;
    out->value = bits;
    return true;
}

// Whether integer `in`, written for a template value parameter of type `param_type`, is certainly not a converted constant expression of
// it, [temp.arg.nontype]: a value the type does not hold, "f<-1>" of an unsigned N or "f<5>" of a bool, or a number for an enumeration.
static bool value_does_not_fit(Sema* s, QualType param_type, const TArg& in) {
    if (param_type == 0 || is_unresolved(s, param_type) || (s->options.warnings.words[0] & kWarnNarrowingOff)) return false;
    const Type to = canonical_type(s, param_type);
    Type from = in.type != 0 && !is_unresolved(s, in.type) ? canonical_type(s, in.type) : Type{};
    if (in.type == 0 && in.reserved2 >= 1 && in.reserved2 <= 4) {
        const Builtin plain[4] = {Builtin::Int, Builtin::UInt, Builtin::LongLong, Builtin::ULongLong};
        from.kind = TypeKind::Builtin;
        from.builtin = plain[in.reserved2 - 1];
    }
    if (from.kind != TypeKind::Builtin || !builtin_is_integer(from.builtin)) return false;
    if (to.kind == TypeKind::Enum) return true;
    if (to.kind != TypeKind::Builtin || !builtin_is_integer(to.builtin)) return false;
    if (to.builtin == Builtin::BitInt || to.builtin == Builtin::UBitInt || from.builtin == Builtin::BitInt || from.builtin == Builtin::UBitInt) return false;
    const u32 bits = to.builtin == Builtin::Bool ? 1 : builtin_size(to.builtin) * 8;
    // (One that only both halves say is past any 64 bits, but a positive one of a signed type for an unsigned 64.)
    if (in.reserved == kArgWide) return bits < 64 || (bits == 64 && (builtin_is_signed(to.builtin) || s->wide_args.data[3 * in.value + 1] != 0));
    if (bits > 64) return to.builtin == Builtin::UInt128 && builtin_is_signed(from.builtin) && static_cast<i64>(in.value) < 0;
    const bool negative = builtin_is_signed(from.builtin) && static_cast<i64>(in.value) < 0;
    if (negative) return !builtin_is_signed(to.builtin) || (bits < 64 && static_cast<i64>(in.value) < -(i64{1} << (bits - 1)));
    const u32 value_bits = builtin_is_signed(to.builtin) ? bits - 1 : bits;
    return value_bits < 64 && (in.value >> value_bits) != 0;
}

static u32 auto_part(const Sema* s, u32 param);

// Whether argument `in`, written for template value parameter `param` of type `want`, is certainly none of its values for the kind of its
// type: a number for a pointer (0 too) or a reference, a pointer for a number, an address of something else, [temp.arg.nontype]/2.
static bool value_of_another_kind(Sema* s, u32 param, QualType want, const TArg& in) {
    if (in.kind != ArgKind::Value || in.reserved == kArgParamObject || in.reserved == kArgBraced || (in.type != 0 && is_unresolved(s, in.type))) return false;
    Type from = in.type != 0 ? canonical_type(s, in.type) : Type{};
    if (from.kind == TypeKind::LValueRef) from = canonical_type(s, from.a);  // (a pointer variable, as itself)
    if (in.type == 0) {
        from.kind = TypeKind::Builtin;
        from.builtin = Builtin::Int;
    }
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (auto_part(s, param) != 0) {
        const bool pointer = auto_part(s, param) == 1 && sx->decl_first < sx->decl_end && tok_at(s, sx->decl_first).kind == Tok::Star;
        return pointer && (from.kind == TypeKind::Builtin || from.kind == TypeKind::Enum || from.kind == TypeKind::MemberPointer || (from.kind == TypeKind::Record && in.reserved == kArgObject));
    }
    if (want == 0 || is_unresolved(s, want)) return false;
    const Type to = canonical_type(s, want);
    // (The object of a parameter of class type may be given to a reference or, by its address, to a pointer.)
    const bool to_object = to.kind == TypeKind::LValueRef || (to.kind == TypeKind::Pointer && canonical_type(s, to.a).kind == TypeKind::Record);
    if (in.reserved == kArgObject && (from.kind != TypeKind::Record || to_object)) return false;
    if ((from.kind == TypeKind::Record && to.kind != TypeKind::LValueRef) || to.kind == TypeKind::Record) {
        // (An object of a class may convert, and one be made of another value.)
        if (from.kind == to.kind || in.type == 0) return false;
        Expr given = {};
        given.type = in.type;
        given.category = in.reserved == kArgVariable ? kLvalue : kPrvalue;
        return expr_converts(s, given, want) == 0;
    }
    const auto floating = [](Builtin b) { return b == Builtin::Float || b == Builtin::Double || b == Builtin::LongDouble; };
    const bool null = from.kind == TypeKind::Builtin && from.builtin == Builtin::NullPtr;
    switch (to.kind) {
        case TypeKind::LValueRef: {
            const Type of = canonical_type(s, to.a);
            if (in.reserved == kArgFunction) return of.kind != TypeKind::Function;
            if (in.reserved != kArgVariable && in.reserved != kArgSubobject) return true;
            return from.kind != of.kind || (from.kind == TypeKind::Builtin && from.builtin != of.builtin);
        }
        case TypeKind::Pointer: {
            if (null) return false;
            if (from.kind != TypeKind::Pointer && from.kind != TypeKind::Array && from.kind != TypeKind::Function) return true;
            const Type of = canonical_type(s, to.a);
            const Type at = from.kind == TypeKind::Function ? from : canonical_type(s, from.a);
            return at.kind != of.kind || (at.kind == TypeKind::Builtin && at.builtin != of.builtin);
        }
        case TypeKind::MemberPointer: return !null && from.kind != TypeKind::MemberPointer;
        case TypeKind::Enum: return from.kind != TypeKind::Enum || tag_key(s, from.a) != tag_key(s, to.a);
        case TypeKind::Builtin:
            if (to.builtin == Builtin::NullPtr) return !null;
            if (floating(to.builtin)) return from.kind != TypeKind::Builtin || !floating(from.builtin);
            if (!builtin_is_integer(to.builtin)) return false;
            return from.kind == TypeKind::Enum ? expr_is_scoped_enum(s, from) : from.kind != TypeKind::Builtin || !builtin_is_integer(from.builtin);
        default: return false;
    }
}

// The declared type of template value parameter `param`, read with the arguments before it.
QualType value_param_type(Sema* s, u32 tmpl, u32 parent, u32 param, const TArg* bound, u32 count) {
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr || sx->spec_first == 0) return 0;
    // Mostly "int N" or "bool B": nothing to look up.
    bool plain = true;
    for (u32 t = sx->spec_first; t < sx->spec_end && plain; ++t) plain = tok_at(s, t).kind == Tok::Identifier && tok_at(s, t).reserved != 0;
    for (u32 t = sx->decl_first; t < sx->decl_end && plain; ++t) plain = tok_at(s, t).kind == Tok::Identifier && tok_at(s, t).reserved == 0;
    if (plain) return read_type_id(s, sx->spec_first, sx->spec_end, Env{0, param});
    u32 temp = temp_inst(s, tmpl, parent, bound, count);
    return decl_type(s, param, temp);
}

// Whether the name of a template of this kind with no arguments may stand for the class they are deduced for.
static bool names_deduced_class(DeclKind kind) { return kind == DeclKind::ClassTemplate || kind == DeclKind::AliasTemplate; }

// The class type of template value parameter `param`, declared as `type`, for an object given
// to it: that class, or for a class template's name with no arguments ("template <TCharArray
// S>") the class deduced from the object as a constructor's argument. 0 if neither.
QualType class_param_type(Sema* s, u32 param, QualType type, const TArg& in, u32 parent) {
    const Parser* p = s->p;
    if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Record) return type;
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr || sx->spec_end <= sx->spec_first) return 0;
    // "template <auto V>" (or "template <C auto V>") given an object of a class: of the object's
    // class, [temp.arg.nontype]/1.
    if (kw_at(s, sx->spec_end - 1) == Kw::auto_) {
        bool record = in.type != 0 && !is_unresolved(s, in.type) && canonical_type(s, in.type).kind == TypeKind::Record;
        return record ? canonical(s, in.type) & ~kQualMask : 0;
    }
    u32 name_tok = sx->spec_end - 1;
    if (kw_at(s, name_tok) == Kw::auto_ && in.type != 0 && !is_unresolved(s, in.type) && canonical_type(s, in.type).kind == TypeKind::Record) {
        // "template <auto D>", "template <CErrorDeclaration auto D>": the object's own class.
        return canonical(s, in.type) & ~kQualMask;
    }
    u32 named = name_tok < p->tok_ref.count && tok_at(s, name_tok).kind == Tok::Identifier ? p->tok_ref.data[name_tok] : 0;
    if (named == 0 || !names_deduced_class(p->decls.data[named].kind)) return 0;
    bool outside = false;
    u32 owner = owner_inst(s, named, parent, &outside);
    if (outside) return 0;
    if (in.reserved == kArgBraced) {
        // "{}" for "template <A V>": made of no arguments, as "A{}" is, [temp.arg.nontype]/1.
        u32 list = static_cast<u32>(in.value & 0xFFFFFFFFu);
        if (list == 0 || p->nodes.data[list].kind != NodeKind::InitList || p->nodes.data[list].first != 0) return 0;
        // (Nothing is deduced from no argument: the class with its parameters' defaults and packs empty, where that is valid.)
        if (class_deduction_fails(s, template_key(s, named), owner, nullptr, 0, false)) return 0;
        QualType made = apply_template(s, template_key(s, named), owner, nullptr, 0, name_tok);
        return made != 0 && !is_unresolved(s, made) ? made : 0;
    }
    Expr arg = {};
    const bool number = in.reserved == 0 || in.reserved == kArgFloating || address_arg(in);
    static const Builtin written[4] = {Builtin::Int, Builtin::UInt, Builtin::LongLong, Builtin::ULongLong};
    arg.type = in.type != 0 || !number ? in.type : type_builtin(s, in.reserved2 != 0 ? written[(in.reserved2 - 1) & 3] : Builtin::Int);
    arg.category = number ? kPrvalue : kLvalue;
    return deduce_class_arguments(s, template_key(s, named), owner, &arg, 1, name_tok);
}

// Whether template value parameter `param` is declared "auto", or "C auto" with a concept.
static bool declared_auto(const Sema* s, u32 param) {
    const DeclSyntax* sx = syntax_or_null(s, param);
    return sx != nullptr && sx->spec_end > sx->spec_first && kw_at(s, sx->spec_end - 1) == Kw::auto_ && (sx->decl_first >= sx->decl_end || !(tok_is(s, sx->decl_first, Tok::Star) || tok_is(s, sx->decl_first, Tok::Amp) || tok_is(s, sx->decl_first, Tok::AmpAmp)));
}

static bool declared_decltype_auto(const Sema* s, u32 param) {
    const DeclSyntax* sx = syntax_or_null(s, param);
    return sx != nullptr && sx->spec_end > sx->spec_first + 2 && tok_is(s, sx->spec_end - 1, Tok::RParen) && kw_at(s, sx->spec_end - 2) == Kw::auto_;
}

// Whether template value parameter `param` is declared a reference, "auto& E", "const T& R".
static bool declared_reference(Sema* s, u32 param, QualType type) {
    if (type != 0 && !is_unresolved(s, type)) return canonical_type(s, type).kind == TypeKind::LValueRef || canonical_type(s, type).kind == TypeKind::RValueRef;
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr) return false;
    for (u32 t = sx->decl_first; t < sx->decl_end; ++t) {
        if (tok_is(s, t, Tok::Amp) || tok_is(s, t, Tok::AmpAmp)) return true;
        if (tok_at(s, t).kind == Tok::Identifier) break;
    }
    return false;
}

bool convert_arg(Sema* s, u32 tmpl, u32 parent, u32 param, const TArg* bound, u32 count, const TArg& in, TArg* out, Why* why);

bool static_variable_arg(Sema* s, u32 node, Env env, TArg* out, bool any_type = false);
static bool subobject_arg(Sema* s, u32 node, Env env, bool references, TArg* out);
static bool constexpr_pointer_arg(Sema* s, u32 decl, TArg* out);

// The place (its header in Sema::targs) of the element or member `steps` lead to in variable `var`: one for each such, so that two
// arguments that name it are equal.
static u32 subobject_place(Sema* s, u64 var, QualType type, u64 offset, u64 written, const TArg* steps, u32 count) {
    for (u32 at = 0; at < s->subobject_places.count; ++at) {
        const u32 i = s->subobject_places.data[at];
        const TArg& head = s->targs.data[i];
        if (head.reserved2 != count || head.value != var) continue;
        u32 k = 0;
        while (k < count && s->targs.data[i + 3 + k].value == steps[k].value && s->targs.data[i + 3 + k].reserved2 == steps[k].reserved2) ++k;
        if (k == count) return i;
    }
    TArg head = {};
    head.kind = ArgKind::Value;
    head.reserved = kArgPlace;
    head.reserved2 = static_cast<u16>(count);
    head.type = type;
    head.value = var;
    const u32 at = s->targs.push(head);
    head.reserved2 = 0;
    head.value = offset;
    s->targs.push(head);
    head.value = written;
    s->targs.push(head);
    s->targs.append(steps, count);
    s->subobject_places.push(at);
    return at;
}

constexpr u32 kMaxPlaceSteps = 8;

struct Subobject {
    u64 var;  // the variable | its instance << 32
    QualType type;
    u64 offset;
    TArg steps[kMaxPlaceSteps];
    u32 count;
};
UC_ASSERT_PLAIN_DATA(Subobject);

static bool add_element_step(Sema* s, Subobject* at, i64 index, bool past_end) {
    const Type array = canonical_type(s, at->type);
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    if (array.kind != TypeKind::Array || (array.flags & kTypeIncomplete) != 0 || at->count == kMaxPlaceSteps || index < 0 ||
        index > static_cast<i64>(array.b) - (past_end ? 0 : 1) || !sema_size_align(s, array.a, &size, &align, &why)) {
        return false;
    }
    TArg& step = at->steps[at->count++];
    step = {};
    step.kind = ArgKind::Value;
    step.reserved = kArgPlacePart;
    step.value = static_cast<u64>(index);
    at->type = canonical(s, array.a) | qt_quals(at->type);  // (an element of a const array is const)
    at->offset += size * static_cast<u64>(index);
    return true;
}

// Whether `field` is declared in the class of `layout` itself.
static bool own_field(const Sema* s, const RecordLayout* layout, u32 field) {
    for (u32 i = 0; i < layout->field_count; ++i) {
        if (s->field_decls.data[layout->first_field + i] == field) return true;
    }
    return false;
}

// The pointer's operand and the number's of the "+" at `node`: "1 + arr" is "arr + 1".
static void sum_operands(Sema* s, u32 node, Env env, u32* pointer, u32* number) {
    const Parser* p = s->p;
    *pointer = p->nodes.data[node].first;
    *number = p->nodes.data[*pointer].next;
    Value value = {};
    Why why = Why::None;
    if (eval_number_node(s, *pointer, env, &value, &why) && value.object == 0) {
        *number = *pointer;
        *pointer = p->nodes.data[*number].next;
    }
}

// Steps `at`, an object that is no array, past its end, "&n + 1". Its offset is all that is kept of how it got there.
static bool add_past_step(Sema* s, Subobject* at, i64 count) {
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    if (count != 1 || at->count == kMaxPlaceSteps || canonical_type(s, at->type).kind == TypeKind::Array || !sema_size_align(s, at->type, &size, &align, &why)) return false;
    TArg& step = at->steps[at->count++];
    step = {};
    step.kind = ArgKind::Value;
    step.reserved = kArgPlacePart;
    step.reserved2 = 3;
    at->offset += size;
    return true;
}

// Steps `at`, a class, into the base of its that declares `field`: each base on the way is a step.
static bool add_base_steps(Sema* s, Subobject* at, u32 field, u32 inst, u32 depth) {
    Why why = Why::None;
    const RecordLayout* layout = sema_type_layout(s, at->type, &why);
    if (layout == nullptr || depth > kMaxPlaceSteps) return false;
    if (layout->inst == inst && own_field(s, layout, field)) return true;
    for (u32 i = 0; i + layout->vbase_count < layout->base_count; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        if (at->count == kMaxPlaceSteps) return false;
        Subobject in = *at;
        TArg& step = in.steps[in.count++];
        step = {};
        step.kind = ArgKind::Value;
        step.reserved = kArgPlacePart;
        step.reserved2 = 2;
        step.value = base.decl | (u64{base.inst} << 32);
        in.type = type_record(s, tag_key(s, base.decl), base.inst) | qt_quals(at->type);
        in.offset += base.offset;
        if (add_base_steps(s, &in, field, inst, depth + 1)) {
            *at = in;
            return true;
        }
    }
    return false;
}

// Steps `at`, a variable, to the object of class or type `wanted` that is `offset` bytes into it: false where that names none, or more than one.
static bool step_to_offset(Sema* s, Subobject* at, u64 offset, QualType wanted) {
    for (u32 steps = 0; steps <= kMaxPlaceSteps; ++steps) {
        if (offset == 0 && (canonical(s, at->type) & ~kQualMask) == wanted) return true;
        const Type held = canonical_type(s, at->type);
        u64 size = 0;
        u32 align = 0;
        Why why = Why::None;
        if (held.kind == TypeKind::Array) {
            if (!sema_size_align(s, held.a, &size, &align, &why) || size == 0) return false;
            const bool last = (canonical(s, held.a) & ~kQualMask) == wanted;
            if ((last && offset % size != 0) || !add_element_step(s, at, static_cast<i64>(offset / size), last)) return false;
            if (last) return true;
            offset %= size;
            continue;
        }
        const RecordLayout* layout = held.kind == TypeKind::Record ? sema_type_layout(s, at->type, &why) : nullptr;
        if (layout == nullptr || at->count == kMaxPlaceSteps) return false;
        const u32 before = at->count;
        const Subobject from = *at;
        u64 inside = 0;
        for (u32 i = 0; i + layout->vbase_count < layout->base_count; ++i) {
            const BasePlace base = s->bases.data[layout->first_base + i];
            const QualType type = type_record(s, tag_key(s, base.decl), base.inst);
            if (!sema_size_align(s, type, &size, &align, &why) || offset < base.offset || offset >= base.offset + size) continue;
            if (at->count != before) return false;
            TArg& step = at->steps[at->count++];
            step = {};
            step.kind = ArgKind::Value;
            step.reserved = kArgPlacePart;
            step.reserved2 = 2;
            step.value = base.decl | (u64{base.inst} << 32);
            at->type = type | qt_quals(from.type);
            at->offset = from.offset + base.offset;
            inside = offset - base.offset;
        }
        for (u32 i = 0; i < layout->field_count; ++i) {
            const u32 field = s->field_decls.data[layout->first_field + i];
            const QualType type = decl_type(s, field, layout->inst);
            u64 place = 0;
            bool bit_field = false;
            field_bit_width(s, field, layout->inst, &bit_field);
            if (bit_field || type == 0 || is_unresolved(s, type) || !field_place(s, layout, field, &place, 0) ||
                !sema_size_align(s, type, &size, &align, &why) || offset < place || offset >= place + size) {
                continue;
            }
            const TypeKind kind = canonical_type(s, type).kind;
            if (at->count != before || kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return false;
            TArg& step = at->steps[at->count++];
            step = {};
            step.kind = ArgKind::Value;
            step.reserved = kArgPlacePart;
            step.reserved2 = 1;
            step.value = field;
            at->type = canonical(s, type) | (has_specifier(s, field, Kw::mutable_) ? 0u : qt_quals(from.type));
            at->offset = from.offset + place;
            inside = offset - place;
        }
        if (at->count == before) return false;
        offset = inside;
    }
    return false;
}

// The object of type `pointee` at the constant address `place`, `index` of them on: a variable, or an element or a member of one.
static bool place_at_address(Sema* s, const ConstString& place, QualType pointee, i64 index, Subobject* at) {
    if (place.variable == 0) return false;
    const QualType held = decl_type(s, place.variable, place.variable_inst);
    if (held == 0 || is_unresolved(s, held)) return false;
    u64 offset = place.element * place.unit;
    if (index != 0) {
        u64 size = 0;
        u32 align = 0;
        Why why = Why::None;
        if (!sema_size_align(s, pointee, &size, &align, &why)) return false;
        const i64 moved = static_cast<i64>(offset) + index * static_cast<i64>(size);
        if (moved < 0) return false;
        offset = static_cast<u64>(moved);
    }
    *at = {};
    at->var = u64{place.variable} | (u64{place.variable_inst} << 32);
    at->type = canonical(s, held) | (has_specifier(s, place.variable, Kw::constexpr_) ? u32{kQualConst} : 0u);
    return step_to_offset(s, at, offset, pointee);
}

// The type of a template argument, an address or a reference. It is typed in a function's own declaration too, "void f(A<r(1)>)", where nothing
// needs that function's type.
static Expr argument_expr(Sema* s, u32 node, Env env, bool* invalid) {
    const bool around = s->types_default_argument;
    s->types_default_argument = true;
    const Expr e = unevaluated_expr(s, node, env, invalid);
    s->types_default_argument = around;
    return e;
}

// The place such an argument of type `type` points to; or refers to, where `type` is a pointer to what it refers to.
static bool address_of_argument(Sema* s, u32 node, Env env, QualType type, bool reference, ConstString* place) {
    const bool around = s->types_default_argument;
    s->types_default_argument = true;
    const bool known = reference ? constant_reference_given(s, node, env, type, place) : constant_address_given(s, node, env, type, place);
    s->types_default_argument = around;
    return known;
}

// What the pointer `node`, a constant, points to, `index` elements on: a variable, or an element or a member of one. *type: the pointer's type, where
// it is known (else 0).
static bool pointed_place(Sema* s, u32 node, Env env, i64 index, Subobject* at, QualType* type) {
    bool invalid = false;
    if (*type == 0) *type = argument_expr(s, node, env, &invalid).type;
    if (*type != 0 && !invalid && !is_unresolved(s, *type) && canonical_type(s, *type).kind == TypeKind::Array)
        *type = type_pointer(s, canonical(s, canonical_type(s, *type).a) | qt_quals(canonical(s, *type)));  // (an array: its first element)
    if (*type == 0 || invalid || is_unresolved(s, *type) || canonical_type(s, *type).kind != TypeKind::Pointer) return false;
    ConstString place = {};
    const QualType pointee = canonical(s, canonical_type(s, *type).a) & ~kQualMask;
    return canonical_type(s, pointee).kind != TypeKind::Function && address_of_argument(s, node, env, *type, false, &place) &&
           place_at_address(s, place, pointee, index, at);
}

// What the expression `node` refers to, a constant one that is no name of it: a call of a function that returns a reference, or a cast to one.
static bool referred_place(Sema* s, u32 node, Env env, Subobject* at) {
    const NodeKind kind = s->p->nodes.data[node].kind;
    if (kind != NodeKind::Call && kind != NodeKind::NamedCast && kind != NodeKind::CStyleCast && kind != NodeKind::Conditional) return false;
    bool invalid = false;
    const Expr named = argument_expr(s, node, env, &invalid);
    if (invalid || named.type == 0 || named.category != kLvalue || is_unresolved(s, named.type)) return false;
    ConstString place = {};
    const QualType referred = canonical(s, named.type) & ~kQualMask;
    return canonical_type(s, referred).kind != TypeKind::Function &&
           address_of_argument(s, node, env, type_pointer(s, canonical(s, named.type)), true, &place) && place_at_address(s, place, referred, 0, at);
}

// The object expression `node` names: a variable of static storage, or an element or member of one, "arr[1]", "om.y".
static bool subobject_of(Sema* s, u32 node, Env env, Subobject* at, u32 depth, bool past_end = false) {
    const Parser* p = s->p;
    while (p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
    const Node& n = p->nodes.data[node];
    if (node == 0 || depth > kMaxPlaceSteps) return false;
    if (n.kind == NodeKind::Name) {
        TArg root = {};
        // ("&A[2]" of a parameter that is a reference: in what it was given.)
        if (n.ref != 0 && p->decls.data[n.ref].kind == DeclKind::TemplateValueParam && n.extra == n.tok && find_binding(s, env.inst, n.ref, &root) &&
            root.kind == ArgKind::Value && declared_reference(s, n.ref, 0) && (root.reserved == kArgVariable || root.reserved == kArgSubobject) &&
            canonical_type(s, root.type).kind != TypeKind::Pointer) {
            *at = {};
            if (root.reserved == kArgSubobject) {
                const u32 head = static_cast<u32>(root.value);
                at->var = s->targs.data[head].value;
                at->type = s->targs.data[head].type;
                at->offset = s->targs.data[head + 1].value;
                at->count = s->targs.data[head].reserved2;
                for (u32 i = 0; i < at->count; ++i) at->steps[i] = s->targs.data[head + 3 + i];
                return true;
            }
            at->var = root.value;
            at->type = canonical_type(s, root.type).kind == TypeKind::LValueRef ? canonical_type(s, root.type).a : root.type;
            if (has_specifier(s, static_cast<u32>(root.value), Kw::constexpr_)) at->type |= kQualConst;
            return true;
        }
        root = {};
        if (!static_variable_arg(s, node, env, &root, true) || root.reserved != kArgVariable) return false;
        *at = {};
        at->var = root.value;
        at->type = root.type;
        if (has_specifier(s, static_cast<u32>(root.value), Kw::constexpr_)) at->type |= kQualConst;
        return true;
    }
    if (n.kind == NodeKind::Subscript) {
        if (n.first == 0 || p->nodes.data[n.first].next == 0 || p->nodes.data[p->nodes.data[n.first].next].next != 0) return false;
        Value index = {};
        Why why = Why::None;
        u32 array = n.first;
        u32 subscript = p->nodes.data[n.first].next;
        if (p->nodes.data[array].kind == NodeKind::Number) {  // ("1[arr]" is "arr[1]")
            array = subscript;
            subscript = n.first;
        }
        if (!eval_number_node(s, subscript, env, &index, &why) || index.object != 0) return false;
        const i64 by = static_cast<i64>(arg_of_value(s, index).value);
        // (Or of a pointer, "&P[N]".)
        QualType type = 0;
        return (subobject_of(s, array, env, at, depth + 1) && add_element_step(s, at, by, past_end)) || pointed_place(s, array, env, by, at, &type);
    }
    if (n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Star && n.first != 0) {
        // ("*arr" is "arr[0]", "*(arr + 2)" is "arr[2]".)
        u32 operand = n.first;
        while (p->nodes.data[operand].kind == NodeKind::Paren && p->nodes.data[operand].first != 0) operand = p->nodes.data[operand].first;
        const Node& sum = p->nodes.data[operand];
        Value index = {};
        Why why = Why::None;
        if (sum.kind != NodeKind::Binary || static_cast<Tok>(sum.op) != Tok::Plus || sum.first == 0) {
            QualType type = 0;
            return (subobject_of(s, operand, env, at, depth + 1) && add_element_step(s, at, 0, past_end)) ||
                   pointed_place(s, operand, env, 0, at, &type);
        }
        u32 pointer = 0;
        u32 number = 0;
        sum_operands(s, operand, env, &pointer, &number);
        QualType type = 0;
        return (subobject_of(s, pointer, env, at, depth + 1) && eval_number_node(s, number, env, &index, &why) && index.object == 0 &&
                add_element_step(s, at, static_cast<i64>(arg_of_value(s, index).value), past_end)) ||
               pointed_place(s, operand, env, 0, at, &type);
    }
    if (n.kind != NodeKind::Member || n.first == 0) return referred_place(s, node, env, at);
    QualType pointer = 0;
    if (static_cast<Tok>(n.op) == Tok::Arrow ? !pointed_place(s, n.first, env, 0, at, &pointer)
                                             : static_cast<Tok>(n.op) != Tok::Period || !subobject_of(s, n.first, env, at, depth + 1))
        return false;
    const PpToken& word = tok_at(s, n.tok);
    u32 field = 0;
    u32 inst = 0;
    u64 offset = 0;
    Why why = Why::None;
    if (word.kind != Tok::Identifier || at->count == kMaxPlaceSteps || canonical_type(s, at->type).kind != TypeKind::Record ||
        !class_member(s, at->type, ident_text(s, word.ident), &field, &inst)) {
        return false;
    }
    if (p->decls.data[field].kind == DeclKind::Var) {
        // ("om.count" of a static one: that variable, whatever object it is named through.)
        const QualType held = decl_type(s, field, inst);
        if (held == 0 || is_unresolved(s, held)) return false;
        *at = {};
        at->var = field | (u64{inst} << 32);
        at->type = canonical(s, held) | (has_specifier(s, field, Kw::constexpr_) ? u32{kQualConst} : 0u);
        return true;
    }
    if (p->decls.data[field].kind != DeclKind::Field) return false;
    bool bit_field = false;
    field_bit_width(s, field, inst, &bit_field);
    const QualType type = decl_type(s, field, inst);
    const RecordLayout* layout = sema_type_layout(s, at->type, &why);
    if (bit_field || type == 0 || is_unresolved(s, type) || layout == nullptr) return false;
    // (A base's member has the base as a step of its own.)
    if (layout->base_count != 0 && (layout->inst != inst || !own_field(s, layout, field))) {
        if (!add_base_steps(s, at, field, inst, 0) || at->count == kMaxPlaceSteps) return false;
        layout = sema_type_layout(s, at->type, &why);
        if (layout == nullptr) return false;
    }
    if (!field_place(s, layout, field, &offset, 0)) return false;
    const TypeKind kind = canonical_type(s, type).kind;
    if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return false;
    TArg& step = at->steps[at->count++];
    step = {};
    step.kind = ArgKind::Value;
    step.reserved = kArgPlacePart;
    step.reserved2 = 1;
    step.value = field;
    // (A member of a const object is const, but not a mutable one.)
    at->type = canonical(s, type) | (has_specifier(s, field, Kw::mutable_) ? 0u : qt_quals(at->type));
    at->offset += offset;
    return true;
}

// An element or a member given as a template's argument: "arr[1]", "om.y", "&arr[2]", "&om.x", "arr + 3". `references`: whether
// the program has a parameter that is a reference, which alone takes one with no "&" and no array.
static bool subobject_arg(Sema* s, u32 node, Env env, bool references, TArg* out) {
    const Parser* p = s->p;
    while (p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
    const Node& n = p->nodes.data[node];
    const bool address = n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Amp && n.first != 0;
    const bool sum = n.kind == NodeKind::Binary && static_cast<Tok>(n.op) == Tok::Plus && n.first != 0 && p->nodes.data[n.first].next != 0;
    u32 operand = address ? n.first : node;
    u32 number = 0;
    if (sum) sum_operands(s, node, env, &operand, &number);
    // ("&om.x + 1": the address of the object, and past it.)
    bool object = false;
    if (sum) {
        while (p->nodes.data[operand].kind == NodeKind::Paren && p->nodes.data[operand].first != 0) operand = p->nodes.data[operand].first;
        const Node& taken = p->nodes.data[operand];
        object = taken.kind == NodeKind::Unary && static_cast<Tok>(taken.op) == Tok::Amp && taken.first != 0;
        if (object) operand = taken.first;
    }
    // ("&arr[1] + 2" goes on in the array the element is of.)
    i64 more = 0;
    if (object && p->nodes.data[operand].kind == NodeKind::Subscript) {
        u32 array = p->nodes.data[operand].first;
        if (array == 0 || p->nodes.data[array].next == 0 || p->nodes.data[p->nodes.data[array].next].next != 0) return false;
        u32 subscript = p->nodes.data[array].next;
        if (p->nodes.data[array].kind == NodeKind::Number) {
            array = subscript;
            subscript = p->nodes.data[operand].first;
        }
        Value index = {};
        Why why = Why::None;
        if (!eval_number_node(s, subscript, env, &index, &why) || index.object != 0) return false;
        more = static_cast<i64>(arg_of_value(s, index).value);
        operand = array;
        object = false;
    }
    const NodeKind kind = p->nodes.data[operand].kind;
    const bool star = kind == NodeKind::Unary && static_cast<Tok>(p->nodes.data[operand].op) == Tok::Star;
    const bool refers = kind == NodeKind::Call || kind == NodeKind::NamedCast || kind == NodeKind::CStyleCast || kind == NodeKind::Conditional;
    if (refers && !address && !references) return false;
    if (!sum && !star && !refers && kind != NodeKind::Subscript && kind != NodeKind::Member && kind != NodeKind::Paren) return false;
    Subobject at = {};
    // ("&arr[N]", one past the end, is an address as any.)
    if (!subobject_of(s, operand, env, &at, 0, address)) return false;
    if (sum) {
        Value index = {};
        Why why = Why::None;
        if (!eval_number_node(s, number, env, &index, &why) || index.object != 0) return false;
        const i64 by = more + static_cast<i64>(arg_of_value(s, index).value);
        if (object && by == 0 && at.count == 0) {
            *out = {};
            out->kind = ArgKind::Value;
            out->reserved = kArgVariable;
            out->type = type_pointer(s, at.type);
            out->value = at.var;
            return true;
        }
        if (object ? !add_past_step(s, &at, by) : !add_element_step(s, &at, by, true)) return false;
    }
    if (at.count == 0 && !sum && (references || address)) {
        // ("*P" and "P[0]": the variable P points to. "&*P" and "&P[0]": its address. So "om.count" of a static member and "f()" of a
        // function that returns a reference to it.)
        *out = {};
        out->kind = ArgKind::Value;
        out->reserved = kArgVariable;
        out->type = address ? type_pointer(s, at.type) : at.type & ~kQualMask;
        out->value = at.var;
        return true;
    }
    if (at.count == 0 || (!address && !sum && !references && canonical_type(s, at.type).kind != TypeKind::Array)) return false;
    // ("&arr[0]" and "arr + 0" are what "arr" is to a pointer: one argument.)
    if ((address || sum) && at.count == 1 && at.steps[0].reserved2 == 0 && at.steps[0].value == 0) {
        *out = {};
        out->kind = ArgKind::Value;
        out->reserved = kArgVariable;
        out->type = type_pointer(s, at.type);
        out->value = at.var;
        return true;
    }
    // ("arr + 3" is the address of an element.)
    // (An element or a member that is itself a pointer, "t[1]", is a reference to one: it is no address of the place.)
    const bool holds_pointer = !address && !sum && canonical_type(s, at.type).kind == TypeKind::Pointer;
    const QualType given = address || sum ? type_pointer(s, at.type) : holds_pointer ? type_reference(s, at.type, false) : at.type;
    const u64 written = (sum ? node | kWrittenAddress : operand) | (u64{env.inst} << 32);
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgSubobject;
    out->type = given;
    out->value = subobject_place(s, at.var, at.type, at.offset, written, at.steps, at.count);
    return true;
}

// The address of a variable, or of an element or a member of one, that an expression works out, "ap<find(1)>", "ap<P + N>".
static bool computed_address_arg(Sema* s, u32 node, Env env, TArg* out, QualType type = 0) {
    const NodeKind kind = s->p->nodes.data[node].kind;
    if (kind != NodeKind::Call && kind != NodeKind::Binary && kind != NodeKind::Unary && kind != NodeKind::Conditional &&
        kind != NodeKind::NamedCast && kind != NodeKind::CStyleCast && kind != NodeKind::Member && kind != NodeKind::Subscript &&
        kind != NodeKind::Name)
        return false;
    if (kind == NodeKind::Name) {
        // ("constexpr const int* p = &om.x;" in a function: a pointer, that is, and no array of the function's own.)
        const u32 decl = s->p->nodes.data[node].ref;
        const QualType named = decl != 0 && s->p->decls.data[decl].kind == DeclKind::Var ? decl_type(s, decl, env.inst) : 0;
        if (named == 0 || is_unresolved(s, named) || canonical_type(s, named).kind != TypeKind::Pointer) return false;
    }
    Subobject at = {};
    if (!pointed_place(s, node, env, 0, &at, &type)) return false;
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgVariable;
    out->type = canonical(s, type) & ~kQualMask;
    out->value = at.var;
    // ("&arr[0]" is what "arr" is to a pointer: one argument.)
    if (at.count == 0 || (at.count == 1 && at.steps[0].reserved2 == 0 && at.steps[0].value == 0)) return true;
    out->reserved = kArgSubobject;
    out->value = subobject_place(s, at.var, at.type, at.offset, node | kWrittenAddress | (u64{env.inst} << 32), at.steps, at.count);
    return true;
}

// A constexpr pointer, "constexpr int* cp = &g;" and "r<cp>": the address it was made of, "&g", "&arr[1]", "arr + 1" or
// an array.
static bool constexpr_pointer_arg(Sema* s, u32 decl, TArg* out) {
    const Parser* p = s->p;
    u32 init = p->decls.data[decl].init;
    if (init == 0 || !has_specifier(s, decl, Kw::constexpr_)) return false;
    while (p->nodes.data[init].kind == NodeKind::Paren && p->nodes.data[init].first != 0) init = p->nodes.data[init].first;
    const Env env = Env{0, decl};
    // (The type is the pointer's own, "const int*" of one made from an "int" array's element.)
    const QualType own = decl_type(s, decl, 0);
    if (own == 0 || is_unresolved(s, own) || canonical_type(s, own).kind != TypeKind::Pointer) return false;
    if (static_variable_arg(s, init, env, out, true)) {
        const Type made = canonical_type(s, out->type);
        // ("constexpr const Base* b = &d;": the base's part of d, which may be some way into it.)
        const Type part = canonical_type(s, canonical_type(s, own).a);
        if (made.kind == TypeKind::Pointer && part.kind == TypeKind::Record && canonical_type(s, made.a).kind == TypeKind::Record &&
            tag_key(s, part.a) != tag_key(s, canonical_type(s, made.a).a))
            return computed_address_arg(s, init, env, out, canonical(s, own) & ~kQualMask);
        // (Another such pointer, "constexpr int* p = &a[1].x;" and "constexpr int* q = p;".)
        if (made.kind == TypeKind::LValueRef) return computed_address_arg(s, init, env, out, canonical(s, own) & ~kQualMask);
        if (out->reserved != kArgVariable || (made.kind != TypeKind::Pointer && !(made.kind == TypeKind::Array && p->nodes.data[init].kind == NodeKind::Name))) return false;
    } else if ((!subobject_arg(s, init, env, false, out) || canonical_type(s, out->type).kind != TypeKind::Pointer) &&
               !computed_address_arg(s, init, env, out)) {
        return false;
    }
    out->type = canonical(s, own) & ~kQualMask;
    return true;
}

// The pointer to what `given`, the variable, element or member a reference parameter was given, names: as
// "&x", "&om.y" and "&arr[0]" (which is "arr") are given.
static TArg address_of_given(Sema* s, const TArg& given) {
    TArg out = given;
    out.type = type_pointer(s, canonical(s, given.type));
    if (given.reserved == kArgSubobject) {
        const u32 head = static_cast<u32>(given.value);
        if (s->targs.data[head].reserved2 == 1 && s->targs.data[head + 3].reserved2 == 0 && s->targs.data[head + 3].value == 0) {
            out.reserved = kArgVariable;
            out.value = s->targs.data[head].value;
        }
    }
    return out;
}

static bool variable_arg(Sema* s, u32 tmpl, u32 parent, u32 param, const TArg* bound, u32 count, QualType type, const TArg& in, TArg* out, Why* why);

// A kArgSubobject given to template value parameter `param` of type `type`, as variable_arg takes a variable.
static bool subobject_variable_arg(Sema* s, u32 tmpl, u32 parent, u32 param, const TArg* bound, u32 count, QualType type, const TArg& in, TArg* out, Why* why) {
    *out = in;
    const u32 head = static_cast<u32>(in.value);
    const QualType held = s->targs.data[head].type;
    const bool pointer = canonical_type(s, in.type).kind == TypeKind::Pointer;
    if (declared_reference(s, param, type)) {
        if (pointer) *out = dependent_arg(Why::Constant);
        return true;
    }
    if (canonical_type(s, in.type).kind == TypeKind::LValueRef) {
        // (A pointer for a parameter that is no reference: the pointer it holds.)
        const u64 place = s->targs.data[head + 2].value;
        const u32 node = static_cast<u32>(place & ~kWrittenAddress);
        const Env there = Env{static_cast<u32>(place >> 32), static_cast<u32>(s->targs.data[head].value)};
        TArg held_pointer = {};
        if (!(place & kWrittenAddress) && computed_address_arg(s, node, there, &held_pointer, canonical(s, canonical_type(s, in.type).a))) {
            if (held_pointer.reserved == kArgSubobject)
                return subobject_variable_arg(s, tmpl, parent, param, bound, count, type, held_pointer, out, why);
            return variable_arg(s, tmpl, parent, param, bound, count, type, held_pointer, out, why);
        }
        Value v = {};
        Why unknown = Why::None;
        TArg value = {};
        if (!(place & kWrittenAddress) && eval_arg_node(s, node, there, &v, &unknown)) value = arg_of_value(s, v);
        if (value.kind != ArgKind::Value || (v.object != 0 && value.reserved != kArgLambda)) {
            *out = dependent_arg(unknown == Why::None ? Why::Constant : unknown);
            return true;
        }
        if (value.reserved == 0) value.type = canonical(s, canonical_type(s, in.type).a) & ~kQualMask;
        return convert_arg(s, tmpl, parent, param, bound, count, value, out, why);
    }
    const bool known = type != 0 && !is_unresolved(s, type);
    const bool array = !pointer && canonical_type(s, held).kind == TypeKind::Array;
    // ("template <auto P>" given an array that is a member or an element decays as any array does.)
    if (array && (!known || canonical_type(s, type).kind == TypeKind::Pointer)) type = known ? type : type_pointer(s, canonical(s, canonical_type(s, held).a));
    if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Pointer) {
        if (!pointer && !array) {
            *why = Why::Substitution;
            return false;
        }
        // (An array, to a pointer to its first element.)
        if (array) {
            Subobject at = {};
            at.var = s->targs.data[head].value;
            at.type = held;
            at.offset = s->targs.data[head + 1].value;
            at.count = s->targs.data[head].reserved2;
            for (u32 i = 0; i < at.count; ++i) at.steps[i] = s->targs.data[head + 3 + i];
            const u64 written = s->targs.data[head + 2].value;
            if (!add_element_step(s, &at, 0, false)) return false;
            out->value = subobject_place(s, at.var, at.type, at.offset, written, at.steps, at.count);
        }
        out->type = canonical(s, type) & ~kQualMask;
        return true;
    }
    if (pointer) {
        if (known) {
            *why = Why::Substitution;
            return false;
        }
        return true;  // ("template <auto P>" given "&om.x")
    }
    // Its value.
    Value v = {};
    Why w = Why::None;
    if (!value_of_place(s, in, &v, &w) || v.object != 0) {
        *out = dependent_arg(w == Why::None ? Why::Constant : w);
        return true;
    }
    return convert_arg(s, tmpl, parent, param, bound, count, arg_of_value(s, v), out, why);
}

// A constant that is a pointer to a member function, "constexpr void (C::*F)() = &C::f;", given by
// name: the function its initializer names, which the evaluator does not hold.
static bool member_function_variable_arg(Sema* s, const TArg& in, TArg* out) {
    const Parser* p = s->p;
    const Type held = canonical_type(s, in.type);
    const QualType value = held.kind == TypeKind::LValueRef ? held.a : in.type;
    const Type member = canonical_type(s, value);
    if (member.kind != TypeKind::MemberPointer || !(qt_quals(canonical(s, value)) & kQualConst) || canonical_type(s, member.a).kind != TypeKind::Function) return false;
    const u32 var = static_cast<u32>(in.value);
    const Decl& d = p->decls.data[var];
    if (d.kind != DeclKind::Var || d.init == 0) return false;
    u32 init = d.init;
    const Node& n = p->nodes.data[init];
    if (n.kind == NodeKind::InitList && n.first != 0 && p->nodes.data[n.first].next == 0) init = n.first;
    if (!function_address_to(s, init, Env{static_cast<u32>(in.value >> 32), var}, canonical(s, member.a) & ~kQualMask, out, 0) || out->kind != ArgKind::Value ||
        out->reserved != kArgFunction) {
        // (Any other expression, "static_cast<int (B::*)() const>(&D::g)": the function its value is.)
        Value v = {};
        Why why = Why::None;
        if (!decl_value_any(s, var, static_cast<u32>(in.value >> 32), &v, &why)) return false;
        *out = arg_of_value(s, v);
        if (out->reserved != kArgFunction) return false;
    }
    // (The variable's type: "int (D::*F)() const = &B::g" holds B's function as a pointer into D.)
    out->type = canonical(s, value) & ~kQualMask;
    return true;
}

// A variable given to template value parameter `param` of type `type` (a kArgVariable): itself
// for a reference or a pointer ("template <int* P>" given an array, "&a[0]"); for anything else
// its value, as the expression that names it has.
// The variable the reference variable `var` was bound to by name, or `var` itself.
static u32 referred_variable(Sema* s, u32 var) {
    const Parser* p = s->p;
    for (u32 steps = 0; steps < 8; ++steps) {
        const Decl& d = p->decls.data[var];
        const QualType type = d.kind == DeclKind::Var && d.init != 0 ? decl_type(s, var, 0) : 0;
        if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::LValueRef) return var;
        u32 node = d.init;
        while (p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
        const u32 named = p->nodes.data[node].kind == NodeKind::Name ? p->nodes.data[node].ref : 0;
        if (named == 0 || named >= p->decls.count || p->decls.data[named].kind != DeclKind::Var) return var;
        var = named;
    }
    return var;
}

static bool variable_arg(Sema* s, u32 tmpl, u32 parent, u32 param, const TArg* bound, u32 count, QualType type, const TArg& in, TArg* out, Why* why) {
    *out = in;
    TArg function = {};
    if (!declared_reference(s, param, type) && member_function_variable_arg(s, in, &function)) {
        return convert_arg(s, tmpl, parent, param, bound, count, function, out, why);
    }
    bool pointer = canonical_type(s, in.type).kind == TypeKind::Pointer;
    if (declared_reference(s, param, type)) {
        if (pointer) *out = dependent_arg(Why::Constant);  // (a reference to a pointer: not held)
        // ("constexpr S& sr = s; SP<sr>": the object a reference names is what is given.)
        else if ((in.value >> 32) == 0) out->value = referred_variable(s, static_cast<u32>(in.value));
        return true;
    }
    if (canonical_type(s, in.type).kind == TypeKind::LValueRef) {
        // (A pointer variable for a parameter that is no reference: the pointer it holds.)
        TArg made = {};
        const u32 var = static_cast<u32>(in.value);
        if ((in.value >> 32) == 0 && constexpr_pointer_arg(s, var, &made)) {
            if (made.reserved == kArgSubobject) return subobject_variable_arg(s, tmpl, parent, param, bound, count, type, made, out, why);
            return variable_arg(s, tmpl, parent, param, bound, count, type, made, out, why);
        }
        Value held = {};
        Why unknown = Why::None;
        // (Or a lambda's function, "constexpr int (*f)() = [] { ... };".)
        if (decl_value_any(s, var, static_cast<u32>(in.value >> 32), &held, &unknown)) {
            const TArg lambda = arg_of_value(s, held);
            if (lambda.reserved == kArgLambda) return convert_arg(s, tmpl, parent, param, bound, count, lambda, out, why);
        }
        held = {};
        unknown = Why::None;
        if (!decl_value(s, static_cast<u32>(in.value), static_cast<u32>(in.value >> 32), &held, &unknown) || held.object != 0) {
            *out = dependent_arg(unknown == Why::None ? Why::Constant : unknown);
            return true;
        }
        return convert_arg(s, tmpl, parent, param, bound, count, arg_of_value(s, held), out, why);
    }
    bool known = type != 0 && !is_unresolved(s, type);
    if (known && canonical_type(s, type).kind == TypeKind::Pointer) {
        // (An array, to a pointer to its first element: the same address.)
        if (!pointer && canonical_type(s, in.type).kind != TypeKind::Array) {
            *why = Why::Substitution;
            return false;
        }
        out->type = canonical(s, type) & ~kQualMask;
        return true;
    }
    if (pointer) {
        if (known) {
            *why = Why::Substitution;
            return false;
        }
        return true;  // ("template <auto P>" given "&x")
    }
    if (!known && canonical_type(s, in.type).kind == TypeKind::Array) {
        out->type = type_pointer(s, canonical(s, canonical_type(s, in.type).a));  // ("template <auto P>" given an array)
        return true;
    }
    Value v = {};
    Why w = Why::None;
    TArg value = {};
    if (!decl_value_any(s, static_cast<u32>(in.value), static_cast<u32>(in.value >> 32), &v, &w)) {
        // (A variable that is not const, of a class that holds nothing, "E g; W<g>": its value is the one any object of it has.)
        TArg empty = {};
        if (empty_object_arg(s, canonical(s, in.type) & ~kQualMask, &empty)) return convert_arg(s, tmpl, parent, param, bound, count, empty, out, why);
        *out = dependent_arg(w == Why::None ? Why::Constant : w);
        return true;
    }
    if (v.object == 0) return convert_arg(s, tmpl, parent, param, bound, count, arg_of_value(s, v), out, why);
    if (!(v.object & kValuePersist) || v.bits != 0 || v.type == 0) {
        *out = dependent_arg(Why::Constant);
        return true;
    }
    value.kind = ArgKind::Value;
    value.reserved = kArgObject;
    value.type = v.type;
    value.value = v.object;
    return convert_arg(s, tmpl, parent, param, bound, count, value, out, why);
}

// The object that a parameter of class type is, given to a reference or a pointer parameter of type `type` that is
// to a const of that class: the template parameter object, a kArgParamObject. False if `type` is not that.
static bool parameter_object_arg(Sema* s, const TArg& in, QualType type, TArg* out) {
    if (in.reserved != kArgObject || type == 0 || is_unresolved(s, type) || in.type == 0 || is_unresolved(s, in.type)) return false;
    const Type pt = canonical_type(s, type);
    if ((pt.kind != TypeKind::LValueRef && pt.kind != TypeKind::Pointer) || (canonical(s, pt.a) & ~kQualMask) != (canonical(s, in.type) & ~kQualMask) ||
        (qt_quals(canonical(s, pt.a)) & kQualConst) == 0) {
        return false;
    }
    *out = in;
    out->reserved = kArgParamObject;
    out->reserved2 = pt.kind == TypeKind::Pointer ? 1 : 0;
    return true;
}

// Whether `in` is a string that no constructor of class `record` takes, "ab" for "struct S { S(const char (&)[4]); };": the
// parameter is not filled by it.
static bool string_does_not_fit(Sema* s, QualType record, const TArg& in) {
    if (record == 0 || in.type == 0 || is_unresolved(s, record) || is_unresolved(s, in.type) || canonical_type(s, record).kind != TypeKind::Record ||
        canonical_type(s, in.type).kind != TypeKind::Array) {
        return false;
    }
    Expr string = {};
    string.type = in.type;
    string.category = kLvalue;
    return resolve_constructor(s, record, &string, 1, false, false).surely_none;
}

// Whether template value parameter `param`, declared by a class template's name alone ("template <Str S>"), is surely not filled by `in`, a string
// or a number: no arguments of the template are deduced from it, L"ab" for "template <int N> struct Str { Str(const char (&)[N]); };".
static bool placeholder_not_deduced(Sema* s, u32 param, QualType type, const TArg& in, u32 parent) {
    if (type != 0 && !is_unresolved(s, type)) return false;
    if (in.reserved == kArgObject ? in.type == 0 || is_unresolved(s, in.type) || canonical_type(s, in.type).kind != TypeKind::Array : in.reserved != 0) return false;
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr || sx->spec_end <= sx->spec_first || (sx->decl_first < sx->decl_end && tok_at(s, sx->decl_first).kind != Tok::Identifier)) return false;
    const u32 name_tok = sx->spec_end - 1;
    const u32 named = name_tok < p->tok_ref.count && tok_at(s, name_tok).kind == Tok::Identifier ? p->tok_ref.data[name_tok] : 0;
    if (named == 0 || !names_deduced_class(p->decls.data[named].kind)) return false;
    bool outside = false;
    const u32 owner = owner_inst(s, named, parent, &outside);
    if (outside) return false;
    Expr arg = {};
    arg.type = in.type != 0 ? in.type : type_builtin(s, Builtin::Int);
    arg.category = in.reserved == kArgObject ? kLvalue : kPrvalue;
    return class_deduction_fails(s, template_key(s, named), owner, &arg, 1, false);
}

// Whether template value parameter `param` is declared by a class template's name alone, "Wr V": its type is deduced from what fills it.
static bool declared_by_template_name(Sema* s, u32 param) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr || sx->spec_end <= sx->spec_first) return false;
    // (Nothing but "..." and a name after it: "Wr* P" and "Wr& R" deduce nothing this way.)
    if (sx->decl_first < sx->decl_end && (tok_is(s, sx->decl_first, Tok::Star) || tok_is(s, sx->decl_first, Tok::Amp) || tok_is(s, sx->decl_first, Tok::AmpAmp))) return false;
    const u32 name_tok = sx->spec_end - 1;
    const u32 named = name_tok < p->tok_ref.count && tok_at(s, name_tok).kind == Tok::Identifier ? p->tok_ref.data[name_tok] : 0;
    return named != 0 && names_deduced_class(p->decls.data[named].kind);
}

// A number given to a value parameter declared "auto" has the type it was written with: val<0> and val<0u> are two types, and f<0>
// and f<0LL> two functions. (Marked, so that args_equal compares the types; for any other parameter they are the parameter's.)
static void keep_auto_type(Sema* s, u32 param, TArg* arg) {
    if (arg->kind != ArgKind::Value || (arg->reserved != 0 && arg->reserved != kArgFloating) || s->p->decls.data[param].kind != DeclKind::TemplateValueParam) return;
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr || sx->spec_end <= sx->spec_first || (kw_at(s, sx->spec_end - 1) != Kw::auto_ && !(tok_is(s, sx->spec_end - 1, Tok::RParen) && kw_at(s, sx->spec_end - 2) == Kw::auto_))) return;
    static const Builtin written[4] = {Builtin::Int, Builtin::UInt, Builtin::LongLong, Builtin::ULongLong};
    if (arg->type == 0 && arg->reserved2 != 0) arg->type = type_builtin(s, written[(arg->reserved2 - 1) & 3]);
    if (arg->type != 0 && !is_unresolved(s, arg->type)) {
        arg->type = canonical(s, arg->type) & ~kQualMask;
        arg->reserved2 = kArgAutoType;
    }
}

// The address of a variable or of part of one given to "template <S V>" of a class template S: the object made of it, of the S whose
// arguments are deduced from it. Any other argument is left as it is. False where no arguments of S are deduced.
static bool object_of_address(Sema* s, u32 param, QualType type, u32 parent, TArg* arg) {
    if (arg->kind != ArgKind::Value || !address_arg(*arg) || (type != 0 && !is_unresolved(s, type)) || !declared_by_template_name(s, param)) return true;
    const QualType record = class_param_type(s, param, type, *arg, parent);
    if (record == 0) return false;
    TArg made = {};
    *arg = object_arg(s, record, *arg, &made) ? made : dependent_arg(Why::Constant);
    return true;
}

// How one argument fills one parameter. False with *why if it cannot.
bool convert_arg(Sema* s, u32 tmpl, u32 parent, u32 param, const TArg* bound, u32 count, const TArg& in, TArg* out, Why* why) {
    *out = in;
    if (in.kind == ArgKind::Dependent && in.reserved == kArgOverloads && s->p->decls.data[param].kind == DeclKind::TemplateValueParam) {
        // Functions of several types by one name, for a parameter of a pointer to a function or to a member: the one of that
        // type ("F<f>" of a class's static f(int) beside its f(); "M<&C::begin>" beside a begin that is const).
        QualType want = value_param_type(s, tmpl, parent, param, bound, count);
        const Type wt = want != 0 && !is_unresolved(s, want) ? canonical_type(s, want) : Type{};
        if (declared_auto(s, param) && overload_alone(s, in, out)) return true;
        const bool refers = wt.kind == TypeKind::LValueRef && canonical_type(s, wt.a).kind == TypeKind::Function;
        if (wt.kind == TypeKind::Pointer || wt.kind == TypeKind::Function || wt.kind == TypeKind::MemberPointer || refers) {
            TArg chosen = in;
            if (overload_of_type(s, in, wt.kind == TypeKind::Function ? canonical(s, want) & ~kQualMask : canonical(s, wt.a) & ~kQualMask, wt.kind == TypeKind::MemberPointer, &chosen)) {
                if (wt.kind == TypeKind::MemberPointer && function_does_not_fit(s, want, chosen.type)) {
                    // (A base's member that a using-declaration brings, of the base's type: not converted here.)
                    *why = Why::Substitution;
                    return false;
                }
                *out = chosen;
                return true;
            }
            if (chosen.kind == ArgKind::Dependent && chosen.reserved != kArgOverloads && static_cast<Why>(chosen.value) == Why::Substitution) {
                *why = Why::Substitution;
                return false;
            }
        }
    }
    if (in.kind == ArgKind::Dependent || in.kind == ArgKind::Expansion) return true;
    switch (s->p->decls.data[param].kind) {
        case DeclKind::TemplateTypeParam:
            if (in.kind != ArgKind::Type) {
                *why = Why::Substitution;
                return false;
            }
            out->type = canonical(s, in.type);
            out->reserved = 0;
            out->value = 0;
            return true;
        case DeclKind::TemplateValueParam: {
            if (in.kind == ArgKind::ValueParam) return true;
            if (in.kind != ArgKind::Value) {
                *why = Why::Substitution;
                return false;
            }
            QualType type = value_param_type(s, tmpl, parent, param, bound, count);
            if (in.reserved == kArgSubobject || in.reserved == kArgVariable || in.reserved == kArgUuid) {
                if (!(in.reserved == kArgSubobject ? subobject_variable_arg(s, tmpl, parent, param, bound, count, type, in, out, why)
                                                   : variable_arg(s, tmpl, parent, param, bound, count, type, in, out, why)))
                    return false;
                if (object_of_address(s, param, type, parent, out)) return true;
                *why = Why::Substitution;
                return false;
            }
            if (const TypeKind scalar =
                    in.reserved == kArgBraced && type != 0 && !is_unresolved(s, type) ? canonical_type(s, type).kind : TypeKind::None;
                scalar == TypeKind::Builtin || scalar == TypeKind::Enum || scalar == TypeKind::Pointer) {
                // ("X<{}>" and "X<{7}>" for a number: 0 and that value.)
                const u32 only = s->p->nodes.data[static_cast<u32>(in.value & 0xFFFFFFFFu)].first;
                if (only != 0 && s->p->nodes.data[only].next != 0) {
                    *why = Why::Substitution;
                    return false;
                }
                TArg one = {};
                one.kind = ArgKind::Value;
                one.type = canonical(s, type) & ~kQualMask;
                if (only != 0 && !read_one_arg(s, 0, 0, Env{static_cast<u32>(in.value >> 32), 0}, &one, why, only)) return false;
                if (only == 0) {
                    *out = one;
                    return true;
                }
                return convert_arg(s, tmpl, parent, param, bound, count, one, out, why);
            }
            if (in.reserved == kArgBraced) {
                // A list in braces for a parameter of class type: the object its constructor makes of the elements.
                TArg made = {};
                QualType record = type == 0 || is_unresolved(s, type) ? class_param_type(s, param, type, in, parent) : type;
                *out = braced_object_arg(s, record, in, &made) ? made : dependent_arg(Why::Constant);
                return true;
            }
            if (in.reserved == kArgObject && parameter_object_arg(s, in, type, out)) return true;
            if (in.reserved == kArgObject && object_arg_converted(s, in, type, out)) return true;
            if (in.reserved == kArgLambda) {
                if (type == 0 || is_unresolved(s, type)) return true;
                if ((canonical(s, type) & ~kQualMask) == in.type) return true;
                if (canonical_type(s, type).kind == TypeKind::Pointer && noexcept_narrows(s, canonical_type(s, in.type).a, canonical_type(s, type).a)) {
                    // ("+[]() noexcept {}" for a "void (*)()".)
                    out->type = canonical(s, type) & ~kQualMask;
                    return true;
                }
                *why = Why::Substitution;
                return false;
            }
            if (in.reserved == kArgObject && type != 0 && !is_unresolved(s, type) && canonical_type(s, in.type).kind == TypeKind::Closure &&
                canonical_type(s, type).kind == TypeKind::Pointer) {
                // (A lambda for a parameter that is a pointer to a function: the function it converts to.)
                if (lambda_pointer_arg(s, in, type, out)) return true;
                *out = dependent_arg(Why::Constant);
                return true;
            }
            if (in.reserved == kArgObject) {
                if (canonical_type(s, in.type).kind == TypeKind::Closure && declared_auto(s, param)) return true;  // (the closure itself)
                // An object for a parameter of class type: the class's object made from it.
                QualType record = class_param_type(s, param, type, in, parent);
                TArg made = {};
                const bool ok = record != 0 && object_arg(s, record, in, &made);
                if (!ok && (record == 0 ? placeholder_not_deduced(s, param, type, in, parent) : string_does_not_fit(s, record, in))) {
                    *why = Why::Substitution;
                    return false;
                }
                *out = ok ? made : dependent_arg(Why::Constant);
                return true;
            }
            if (in.reserved == kArgFunction && type != 0 && !is_unresolved(s, type) && function_does_not_fit(s, type, in.type)) {
                *why = Why::Substitution;
                return false;
            }
            if (in.reserved == kArgMember && type != 0 && in.type != 0 && !is_unresolved(s, type) && !is_unresolved(s, in.type) &&
                canonical_type(s, type).kind == TypeKind::MemberPointer && canonical_type(s, in.type).kind == TypeKind::MemberPointer &&
                ((canonical(s, canonical_type(s, type).a) & ~kQualMask) != (canonical(s, canonical_type(s, in.type).a) & ~kQualMask) ||
                 (qt_quals(canonical(s, canonical_type(s, in.type).a)) & ~qt_quals(canonical(s, canonical_type(s, type).a)) &
                  (kQualConst | kQualVolatile)) != 0)) {
                // A data member of another type than the parameter's pointer to a member
                // ("int (T::*)" given "&Y::p" with p a char*), or a const one for a pointer to one that is not: it does not fit.
                *why = Why::Substitution;
                return false;
            }
            if (in.reserved == kArgMember && type != 0 && in.type != 0 && !is_unresolved(s, type) && !is_unresolved(s, in.type) &&
                canonical_type(s, type).kind == TypeKind::MemberPointer && canonical_type(s, in.type).kind == TypeKind::MemberPointer &&
                (canonical(s, canonical_type(s, type).b) & ~kQualMask) != (canonical(s, canonical_type(s, in.type).b) & ~kQualMask) && !same_member_pointer(s, type, in.type)) {
                // One class's member for another's: a converted constant expression does not convert it, "&A::m" of a base A
                // for "int D::*" ([expr.const]).
                *why = Why::Substitution;
                return false;
            }
            // (A number for "template <S V>" of a class template S: of the S whose arguments are deduced from it, [temp.arg.nontype]/1.)
            if ((in.reserved == 0 || in.reserved == kArgFloating || (address_arg(in) && declared_by_template_name(s, param))) && (type == 0 || is_unresolved(s, type))) {
                if (const QualType record = class_param_type(s, param, type, in, parent); record != 0) type = record;
                else if (placeholder_not_deduced(s, param, type, in, parent)) {
                    *why = Why::Substitution;
                    return false;
                }
            }
            if ((in.reserved == 0 || in.reserved == kArgFloating || address_arg(in)) && type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Record) {
                // A number for a parameter of class type: the object its constructor makes of it.
                TArg made = {};
                *out = object_arg(s, type, in, &made) ? made : dependent_arg(Why::Constant);
                return true;
            }
            if (in.reserved == kArgMember && type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Pointer) {
                // A data member's address for a parameter that is a pointer to an object, "X<const bool*, &C::flow>" of a flow that is not static.
                *why = Why::Substitution;
                return false;
            }
            if (!convert_value(s, type, in, out)) *out = dependent_arg(Why::Constant);
            keep_auto_type(s, param, out);
            return true;
        }
        case DeclKind::TemplateTemplateParam:
            if (in.kind == ArgKind::Template) return true;
            if (in.kind == ArgKind::Type && in.reserved == 1) {
                // A class template's own name inside itself, given where a template is wanted.
                *out = {};
                out->kind = ArgKind::Template;
                out->value = in.value;
                return true;
            }
            *why = Why::Substitution;
            return false;
        default:
            *why = Why::Syntax;
            return false;
    }
}

// The default argument of the template's parameter `index`, read with the arguments before it.
bool default_arg(Sema* s, const TemplateInfo* ti, u32 parent, u32 index, const TArg* bound, u32 count, TArg* out, Why* why) {
    const Parser* p = s->p;
    for (u32 decl = ti->first_decl; decl != 0; decl = s->link.data[decl]) {
        u32 params[kMaxParams];  // plain-data-ok: template_params fills `n`
        u32 n = template_params(s, decl, params, kMaxParams);
        if (index >= n) continue;
        u32 param = params[index];
        const Decl& pd = p->decls.data[param];
        const DeclSyntax* sx = syntax_or_null(s, param);
        if (pd.kind == DeclKind::TemplateValueParam) {
            if (pd.init == 0) continue;
            u32 temp = temp_inst(s, ti->key, parent, bound, count);
            TArg variable = {};
            if (declared_reference(s, param, 0) && static_variable_arg(s, pd.init, Env{temp, param}, &variable, true)) {
                return convert_arg(s, ti->key, parent, param, bound, count, variable, out, why);
            }
            // ("int* P = &T::s", "int (*F)() = T::f", "auto M = &T::m": as an argument written there.)
            const QualType value_type = value_param_type(s, ti->key, parent, param, bound, count);
            const TypeKind value_kind = value_type != 0 && !is_unresolved(s, value_type) ? canonical_type(s, value_type).kind : TypeKind::None;
            const bool of_auto = declared_auto(s, param);
            // ("Pt V = {}", and "Str V = "y"" of a class template Str: the object made of what is written, as of an argument.)
            if (!of_auto && value_kind != TypeKind::LValueRef) {
                TArg written = {};
                // ("X V = {}" of any type; with no type yet, "Wr V = 7" and "decltype(auto) V = &v" too.)
                if (default_as_written(s, pd.init, Env{temp, param}, &written) && written.kind == ArgKind::Value &&
                    (written.reserved == kArgBraced || (value_kind == TypeKind::None && (written.reserved == 0 || written.reserved == kArgObject || address_arg(written)))))
                    return convert_arg(s, ti->key, parent, param, bound, count, written, out, why);
            }
            if (of_auto || value_kind == TypeKind::Pointer || value_kind == TypeKind::MemberPointer || value_kind == TypeKind::LValueRef) {
                TArg written = {};
                if (default_as_written(s, pd.init, Env{temp, param}, &written) && written.kind == ArgKind::Value && written.reserved != 0)
                    return convert_arg(s, ti->key, parent, param, bound, count, written, out, why);
                if (written.kind == ArgKind::Dependent && written.reserved != 0 && !of_auto)
                    return convert_arg(s, ti->key, parent, param, bound, count, written, out, why);
            }
            Value v = {};
            Why w = Why::None;
            bool evaluated = eval_arg_node(s, pd.init, Env{temp, param}, &v, &w);
            // (The address of something, which is not told here.)
            if (evaluated && v.object != 0 && value_kind == TypeKind::Pointer) {
                *out = dependent_arg(Why::Constant);
                return true;
            }
            TArg object = {};
            const bool made = evaluated && (v.object != 0 || (v.type != 0 && canonical_type(s, v.type).kind == TypeKind::Record));
            if (((!evaluated || made) && w != Why::Dependent && object_value_arg(s, pd.init, Env{temp, param}, &object)) || closure_value_arg(s, pd.init, Env{temp, param}, &object)) {
                // An object of a class, "V Id = V{3}".
                return convert_arg(s, ti->key, parent, param, bound, count, object, out, why);
            }
            if (!evaluated && w != Why::Dependent) {
                // A function the parameter's type picks, "int (*cmp)(T, T) = cmp1" of a function template cmp1.
                QualType want = value_param_type(s, ti->key, parent, param, bound, count);
                const Type wt = want != 0 && !is_unresolved(s, want) ? canonical_type(s, want) : Type{};
                TArg chosen = {};
                if (wt.kind == TypeKind::Pointer && canonical_type(s, wt.a).kind == TypeKind::Function &&
                    function_address_to(s, pd.init, Env{temp, param}, canonical(s, wt.a) & ~kQualMask, &chosen, 0) && chosen.kind == ArgKind::Value) {
                    return convert_arg(s, ti->key, parent, param, bound, count, chosen, out, why);
                }
            }
            if (!evaluated) {
                const Node& n0 = p->nodes.data[pd.init];
                if (w == Why::Dependent && n0.kind == NodeKind::Name && n0.ref != 0 && p->decls.data[n0.ref].kind == DeclKind::TemplateValueParam) {
                    // (An earlier parameter of this template, "int MaxRows = Rows": the argument
                    // given for it, itself another template's parameter, as Eigen::Matrix's
                    // defaults are in "TDenseMatrix<ScalarType, Rows, Cols>".)
                    for (u32 j = 0; j < index && j < count; ++j) {
                        if (params[j] == n0.ref && bound[j].kind != ArgKind::None) {
                            *out = bound[j];
                            return true;
                        }
                    }
                    *out = {};
                    out->kind = ArgKind::ValueParam;
                    out->value = n0.ref;
                } else {
                    *out = dependent_arg(w);
                }
                return true;
            }
            return convert_arg(s, ti->key, parent, param, bound, count, arg_of_value(s, v), out, why);
        }
        if (sx == nullptr || sx->spec_first == 0) continue;
        u32 temp = temp_inst(s, ti->key, parent, bound, count);
        Env env = {temp, param};
        if (pd.kind == DeclKind::TemplateTemplateParam) {
            u32 tmpl = 0;
            u32 tmpl_parent = 0;
            if (!read_template_name(s, sx->spec_first, sx->spec_end, env, &tmpl, &tmpl_parent)) {
                *why = Why::Syntax;
                return false;
            }
            *out = {};
            out->kind = ArgKind::Template;
            out->value = (u64{tmpl_parent} << 32) | tmpl;
            return true;
        }
        QualType type = read_type_id(s, sx->spec_first, sx->spec_end, env);
        if (type == 0) {
            *why = Why::Syntax;
            return false;
        }
        *out = type_arg(canonical(s, type));
        return true;
    }
    *why = Why::Substitution;  // too few arguments
    return false;
}

// The declaration whose parameters a template's arguments are matched to.
u32 params_decl(const TemplateInfo* ti) { return ti->definition != 0 ? ti->definition : ti->key; }

// Matches arguments as written to the template's parameters: packs are gathered, default
// arguments filled in, values converted to their parameters' types. `out` gets one argument for
// each parameter; a pack's elements go to Sema::targs. *raw is set, and the arguments are left
// as they are, where a pack expansion that is not known yet stands for more than one parameter.
bool bind_args(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count, Array<TArg>* out, bool* raw, Why* why) {
    *raw = false;
    const TemplateInfo* ti = info_or_null(s, tmpl);
    if (ti == nullptr) {
        *why = Why::Template;
        return false;
    }
    u32 params[kMaxParams];  // plain-data-ok: template_params fills `n`
    u32 n = template_params(s, params_decl(ti), params, kMaxParams);
    u32 base = out->count;
    u32 next = 0;
    for (u32 i = 0; i < n; ++i) {
        u32 param = params[i];
        const TArg* bound = out->data + base;
        u32 bound_count = out->count - base;
        if (s->p->decls.data[param].flags & kDeclPack) {
            Temp temp = temp_begin(&s->scratch);
            u32 elements = count - next;
            TArg* list = push_array<TArg>(&s->scratch, elements + 1);
            bool ok = true;
            for (u32 k = 0; k < elements && ok; ++k) ok = convert_arg(s, tmpl, parent, param, bound, bound_count, args[next + k], &list[k], why);
            TArg pack = {};
            pack.kind = ArgKind::Pack;
            pack.value = (u64{s->targs.count} << 32) | elements;
            if (ok && elements != 0) s->targs.append(list, elements);
            temp_end(temp);
            if (!ok) return false;
            out->push(pack);
            next = count;
            continue;
        }
        TArg one = {};
        if (next < count) {
            if (args[next].kind == ArgKind::Expansion) {
                // "A<Ts...>" before Ts is known: which parameters it covers is not known either.
                out->truncate(base);
                out->append(args, count);
                *raw = true;
                return true;
            }
            if (!convert_arg(s, tmpl, parent, param, bound, bound_count, args[next], &one, why)) return false;
            ++next;
        } else if (!default_arg(s, ti, parent, i, bound, bound_count, &one, why)) {
            return false;
        }
        out->push(one);
    }
    if (next < count) {
        *why = Why::Substitution;  // too many arguments
        return false;
    }
    return true;
}

// ---- deduction ------------------------------------------------------------------------------

// Matching a partial specialization's arguments (the pattern, written with its own parameters)
// against an instance's arguments, to find what the parameters stand for.
struct Deduction {
    Sema* s;
    u32 params[kMaxParams];  // the specialization's own parameters
    TArg slots[kMaxParams];  // what each stands for; ArgKind::None until deduced
    u32 count;
    u32 depth;               // the parameters' depth
    bool collapse;           // "T&&" takes an lvalue reference, T being that reference: from the
                             //   type a function's address is given to, as reference collapsing
                             //   makes "T&&" of an lvalue reference
    bool ambiguous_base;     // a class argument has two bases that are specializations of the parameter's template and give different arguments
    u32 rests[kMaxParams];   // `ordering`, for a template template parameter that is deduced: the first of the arguments its template
    u32 rest_counts[kMaxParams];  //   has for its last parameters whatever is written, in targs, and how many. Set where the slot is
    u32 other_base;          // the instance of the one base an argument that did not match has of the parameter's template
    bool class_params;       // the parameters are a class template's, deduced from its constructors:
                             //   "T&&" of one is not a forwarding reference, [temp.deduct.call]/3
    u64 written_packs;       // the packs (by slot) whose first elements are written, "f<int>(t)":
                             //   a longer pack deduced that starts with them extends them
    u64 written;             // the parameters (by slot) that arguments are written for
    u64 written_types;       // the type parameters (by slot) whose argument is written, "f<const int>(x)"
    u64 from_bound;          // the type parameters (by slot) that were given size_t by an array bound, "T n" of "int (&)[n]":
                             //   another argument's type for them wins
    bool ordering;           // two templates are ordered: the other's parameters are unique
                             //   invented values, which no expression of this one's stands for
    bool function;           // the parameters are a function template's, not a partial specialization's
};

int slot_of(Deduction* d, u32 param) {
    for (u32 i = 0; i < d->count; ++i) {
        if (d->params[i] == param) return static_cast<int>(i);
    }
    u32 pos = d->s->param_pos.data[param];
    if (pos == 0 || param_depth(d->s, param) != d->depth) return -1;
    u32 index = (pos & 0xFFFF) - 1;
    return index < d->count ? static_cast<int>(index) : -1;
}

// The type written for the parameter of `slot`, "f<int>(x)", with nothing in it left to say; else 0.
static QualType written_type(const Deduction& d, int slot) {
    if (slot < 0 || slot >= 64 || ((d.written_types >> slot) & 1) == 0 || d.slots[slot].kind != ArgKind::Type) return 0;
    const QualType type = d.slots[slot].type;
    return type != 0 && !is_unresolved(d.s, type) ? type : 0;
}

// `type` with the types written for the template's parameters in their place, as far as what an argument may be converted to goes: through
// references, pointers and arrays. (Within a function's type and a class's arguments nothing is converted: deduce_type looks there.)
static QualType with_written(Deduction* d, QualType type, u32 depth) {
    Sema* s = d->s;
    if (depth > 16 || !is_unresolved(s, type)) return type;
    const QualType whole = canonical(s, type);
    const Type t = type_of(s, whole);
    const u32 quals = qt_quals(whole);
    if (t.kind == TypeKind::Param) {
        const QualType written = written_type(*d, slot_of(d, t.a));
        return written != 0 ? add_quals(s, written, quals) : whole;
    }
    const bool through = t.kind == TypeKind::Pointer || t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef || t.kind == TypeKind::Array || t.kind == TypeKind::DependentArray ||
                         t.kind == TypeKind::DependentVector || t.kind == TypeKind::MemberPointer;
    const QualType inner = through ? with_written(d, t.a, depth + 1) : t.a;
    if (!through || inner == canonical(s, t.a)) return whole;
    const Type to = canonical_type(s, inner);
    const bool refers = to.kind == TypeKind::LValueRef || to.kind == TypeKind::RValueRef;
    switch (t.kind) {
        case TypeKind::LValueRef: case TypeKind::RValueRef: return type_reference(s, inner, t.kind == TypeKind::RValueRef);
        // (To a reference: no type, which the function's own says once it is made.)
        case TypeKind::Pointer:
            return refers ? whole : type_pointer(s, inner, t.flags & kPointerWidth) | quals;
        case TypeKind::Array: return refers ? whole : type_array(s, inner, t.b, (t.flags & kTypeIncomplete) != 0) | quals;
        case TypeKind::DependentArray: return refers ? whole : type_dependent_array(s, inner, t.b) | quals;
        case TypeKind::DependentVector: return refers ? whole : type_dependent_vector(s, inner, t.b, (t.flags & kTypeCountsBytes) != 0) | quals;
        case TypeKind::MemberPointer: return refers ? whole : type_member_pointer(s, inner, t.b) | quals;
        default: return whole;
    }
}

// Whether "X&&" is `written` for a parameter T whose "T&&" gave X: the "X&&" of a function whose address is taken is what both make.
static bool written_as_rvalue_ref(Sema* s, const TArg& written, const TArg& deduced) {
    if (written.kind != ArgKind::Type || deduced.kind != ArgKind::Type) return false;
    const Type wt = canonical_type(s, written.type);
    return wt.kind == TypeKind::RValueRef && canonical(s, wt.a) == canonical(s, deduced.type);
}

bool bind_slot(Deduction* d, int slot, const TArg& arg) {
    TArg* have = &d->slots[slot];
    if (have->kind == ArgKind::None) {
        *have = arg;
        return true;
    }
    // (A type written for the parameter, "f<C>(x)", may be as written, not its canonical form:
    // the same type all the same.)
    if (have->kind == ArgKind::Type && arg.kind == ArgKind::Type && slot < 64 && ((d->from_bound >> slot) & 1) != 0 && canonical(d->s, have->type) != canonical(d->s, arg.type)) {
        *have = arg;
        d->from_bound &= ~(u64{1} << slot);
        return true;
    }
    if (have->kind == ArgKind::Type && arg.kind == ArgKind::Type && have->type != arg.type) return canonical(d->s, have->type) == canonical(d->s, arg.type);
    // (A pack whose first elements are written, "accept_tuple<int>(t3)" of a tuple<int, float,
    // double>: the deduced pack, if it starts with them, [temp.arg.explicit]/9.)
    if (slot < 64 && (d->written_packs & (u64{1} << slot)) && have->kind == ArgKind::Pack && arg.kind == ArgKind::Pack && pack_count(arg) >= pack_count(*have)) {
        const u32 kept = pack_count(*have);
        for (u32 i = 0; d->collapse && i < kept; ++i) {
            const TArg& written = d->s->targs.data[pack_first(*have) + i];
            TArg& deduced = d->s->targs.data[pack_first(arg) + i];
            if (written_as_rvalue_ref(d->s, written, deduced)) deduced = written;
        }
        if (!same_args(d->s, d->s->targs.data + pack_first(*have), kept, d->s->targs.data + pack_first(arg), kept)) return false;
        *have = arg;
        d->written_packs &= ~(u64{1} << slot);
        return true;
    }
    return args_equal(d->s, have, 1, &arg, 1);
}

bool deduce_arg(Deduction* d, const TArg& pattern, const TArg& arg);
bool deduce_list(Deduction* d, const TArg* pattern, u32 np, const TArg* args, u32 na);
bool deduce_type(Deduction* d, QualType pattern, QualType arg, u32 depth);

// Whether template `tmpl`'s parameter `param`, its `index`th, has a default argument on any of the template's declarations.
static bool param_has_default(Sema* s, u32 tmpl, u32 param, u32 index) {
    const Parser* p = s->p;
    const TemplateInfo* ti = p->decls.data[tmpl].kind == DeclKind::ClassTemplate ? info_or_null(s, tmpl) : nullptr;
    u32 decl = ti != nullptr ? ti->first_decl : 0;
    for (;;) {
        const Decl& pd = p->decls.data[param];
        const DeclSyntax* sx = syntax_or_null(s, param);
        if (pd.kind == DeclKind::TemplateValueParam ? pd.init != 0 : sx != nullptr && sx->spec_first != 0) return true;
        if (decl == 0) return false;
        u32 params[kMaxParams] = {};
        if (index < template_params(s, decl, params, kMaxParams)) param = params[index];
        decl = s->link.data[decl];
    }
}

// Whether a value parameter of type `give` certainly takes no value of a parameter of type `want`, a constant of that type whose number is
// not known: a "short" takes not every "int", and an "int" every "short".
static bool never_takes_value_of(Sema* s, QualType give, QualType want) {
    if (give == 0 || want == 0 || is_unresolved(s, give) || is_unresolved(s, want)) return false;
    give = canonical(s, give) & ~kQualMask;
    want = canonical(s, want) & ~kQualMask;
    if (give == want) return false;
    const Type to = type_of(s, give);
    Type from = type_of(s, want);
    const bool to_ref = to.kind == TypeKind::LValueRef || to.kind == TypeKind::RValueRef;
    const bool from_ref = from.kind == TypeKind::LValueRef || from.kind == TypeKind::RValueRef;
    if (to_ref) return !from_ref || ((canonical(s, to.a) ^ canonical(s, from.a)) & ~kQualMask) != 0 || (qt_quals(canonical(s, from.a)) & ~qt_quals(canonical(s, to.a))) != 0;
    if (from_ref) from = type_of(s, canonical(s, from.a));
    // (A class may convert, or be made of another value.)
    if (to.kind == TypeKind::Record || from.kind == TypeKind::Record) {
        Expr given = {};
        given.type = want;
        given.category = kPrvalue;
        return expr_converts(s, given, give) == 0;
    }
    if (to.kind == TypeKind::Enum) return from.kind != TypeKind::Enum || from.a != to.a;
    if (to.kind == TypeKind::Pointer) {
        if (from.kind != TypeKind::Pointer) return from.kind == TypeKind::Builtin || from.kind == TypeKind::Enum || from.kind == TypeKind::MemberPointer;
        const Type a = type_of(s, canonical(s, to.a));
        const Type b = type_of(s, canonical(s, from.a));
        return a.kind != b.kind || (qt_quals(canonical(s, from.a)) & ~qt_quals(canonical(s, to.a))) != 0 || (a.kind == TypeKind::Builtin && a.builtin != b.builtin);
    }
    if (to.kind == TypeKind::MemberPointer) return from.kind != TypeKind::MemberPointer;
    if (to.kind != TypeKind::Builtin) return false;
    if (!builtin_is_integer(to.builtin)) return from.kind != TypeKind::Builtin || builtin_is_integer(from.builtin) || (to.builtin == Builtin::NullPtr) != (from.builtin == Builtin::NullPtr);
    if (from.kind == TypeKind::Enum && !expr_is_scoped_enum(s, from)) {
        // (As the type its values are of: "int" where none is written.)
        const QualType under = decl_type(s, from.a, 0);
        from = under != 0 && !is_unresolved(s, under) ? canonical_type(s, under) : from;
    }
    if (from.kind != TypeKind::Builtin) return from.kind == TypeKind::Pointer || from.kind == TypeKind::MemberPointer || (from.kind == TypeKind::Enum && expr_is_scoped_enum(s, from));
    if (!builtin_is_integer(from.builtin)) return true;
    if (to.builtin == Builtin::BitInt || to.builtin == Builtin::UBitInt || from.builtin == Builtin::BitInt || from.builtin == Builtin::UBitInt) return false;
    if (to.builtin == Builtin::Bool || from.builtin == Builtin::Bool) return to.builtin == Builtin::Bool;
    const bool to_signed = builtin_is_signed(to.builtin);
    const bool from_signed = builtin_is_signed(from.builtin);
    const u32 to_bits = builtin_size(to.builtin) * 8 - (to_signed ? 1 : 0);
    const u32 from_bits = builtin_size(from.builtin) * 8 - (from_signed ? 1 : 0);
    return (from_signed && !to_signed) || from_bits > to_bits;
}

// Whether value parameter `own[at]` of the template given, whose own parameters are the first `own_count` of `own`, never takes one of the type
// of `wanted[w]` of a template template parameter, whose parameters are the first `wanted_count` of `wanted`: "template <class T, T V>" for
// "template <class, auto>" or "template <class, int>", whose value is of no type T may be there, or an "unsigned V" for an int.
static bool never_takes_param(Sema* s, const u32* own, u32 own_count, u32 at, const u32* wanted, u32 wanted_count, u32 w) {
    const Parser* p = s->p;
    if (p->decls.data[own[at]].kind != DeclKind::TemplateValueParam || auto_part(s, own[at]) != 0) return false;
    const QualType give = decl_type_written(s, own[at]);
    if (give == 0) return false;
    const auto place = [&](QualType type, const u32* params, u32 count) -> u32 {
        const Type c = type_of(s, canonical(s, type));
        for (u32 i = 0; i < count; ++i) {
            if (c.kind == TypeKind::Param && params[i] == c.a) return i;
        }
        return ~0u;
    };
    const QualType want = auto_part(s, wanted[w]) != 0 ? 0 : decl_type_written(s, wanted[w]);
    if (!is_unresolved(s, give)) return never_takes_value_of(s, give, want);
    // ("T V" and "T* V" of its own parameter T.)
    QualType named = give;
    const TypeKind kind = type_of(s, canonical(s, give)).kind;
    if (kind == TypeKind::Pointer || kind == TypeKind::LValueRef) named = type_of(s, canonical(s, give)).a;
    const u32 own_place = place(named, own, own_count);
    if (own_place == ~0u) return false;
    if (auto_part(s, wanted[w]) != 0) return true;
    if (want == 0) return false;
    if (!is_unresolved(s, want)) return true;
    const u32 wanted_place = place(want, wanted, wanted_count);
    return wanted_place != ~0u && (named != give || wanted_place != own_place);
}

// The template that template template parameters are of whose types depend on it, with the arguments so far.
struct OuterArgs {
    u32 tmpl;
    u32 parent;
    const TArg* bound;
    u32 count;
};
UC_ASSERT_PLAIN_DATA(OuterArgs);

// Whether template `given` is an argument for template template parameter `param`, going by their parameter lists as clang does,
// [temp.arg.template]/4: a value for a value, a type for a type, and no parameter of `param` left over. `by_pack`, if not null, is set
// where a pack of `given` takes a parameter that is no pack.
// `ordering`: two templates are ordered, one written "param<...>" and the other "given<...>" with the arguments `rest` from its
// argument `first` on, which stand for the defaults of `given`'s parameters there. A pack of `given` then takes a pack alone.
// `outer`, if not null: `given` is written for the parameter in a call, and a type of `param`'s own parameters depends on these
// arguments in "template <class T, template <T> class C>".
static bool template_takes(Sema* s, u32 param, u32 given, bool ordering, u32 first, const TArg* rest, u32 rest_count, bool* by_pack, const OuterArgs* outer = nullptr) {
    const Parser* p = s->p;
    u32 wanted[kMaxParams] = {};
    u32 own[kMaxParams] = {};
    const u32 wanted_count = template_params(s, param, wanted, kMaxParams);
    const u32 own_count = template_params(s, given, own, kMaxParams);
    u32 at = 0;
    for (u32 w = 0; w < wanted_count; ++w) {
        const Decl& to = p->decls.data[wanted[w]];
        if (to.flags & kDeclPack) {
            // (Each parameter left takes the pack's pattern. Where none is left the pack may be empty, but not for an order.)
            if (ordering && at == own_count) return false;
            for (; at < own_count; ++at) {
                if (p->decls.data[own[at]].kind != to.kind || (!ordering && never_takes_param(s, own, own_count, at, wanted, wanted_count, w)))
                    return false;
            }
            return true;
        }
        if (at == own_count || p->decls.data[own[at]].kind != to.kind) return false;
        if (!ordering && never_takes_param(s, own, own_count, at, wanted, wanted_count, w)) return false;
        if (to.kind == DeclKind::TemplateValueParam && outer != nullptr && auto_part(s, wanted[w]) == 0 && auto_part(s, own[at]) == 0) {
            QualType want = decl_type_written(s, wanted[w]);
            if (want != 0 && is_unresolved(s, want)) want = value_param_type(s, outer->tmpl, outer->parent, wanted[w], outer->bound, outer->count);
            if (never_takes_value_of(s, decl_type_written(s, own[at]), want)) return false;
        }
        if (!(p->decls.data[own[at]].flags & kDeclPack)) {
            ++at;
        } else if (ordering) {
            return false;
        } else if (by_pack != nullptr) {
            *by_pack = true;
        }
    }
    // (What stands for a pack of `given` is a pack too. The arguments may be written one by one, or those for the pack as one.)
    for (u32 i = 0; i < rest_count; ++i) {
        const bool in_pack = own_count != 0 && first + i + 1 >= own_count && (p->decls.data[own[own_count - 1]].flags & kDeclPack) != 0;
        if (rest[i].kind != ArgKind::Pack) {
            if (in_pack && rest[i].kind != ArgKind::Expansion) return false;
            continue;
        }
        for (u32 k = 0; k < pack_count(rest[i]); ++k) {
            if (s->targs.data[pack_first(rest[i]) + k].kind != ArgKind::Expansion) return false;
        }
    }
    if (rest_count != 0) at = max_of(at, first + rest_count);
    for (; at < own_count; ++at) {
        if (!(p->decls.data[own[at]].flags & kDeclPack) && !param_has_default(s, given, own[at], at)) return false;
    }
    return true;
}

// Whether template template parameter `param` does not take the template written for it, "g<Box>(x)" of a
// "template <template <class, class> class C> int g(int)": then the call is of another "g".
static bool written_template_refused(Sema* s, u32 param, const TArg& written, const OuterArgs& outer) {
    if (written.kind != ArgKind::Template || written.value == 0) return false;
    const DeclKind kind = s->p->decls.data[static_cast<u32>(written.value)].kind;
    if (kind != DeclKind::ClassTemplate && kind != DeclKind::AliasTemplate) return false;
    return !template_takes(s, param, static_cast<u32>(written.value), false, 0, nullptr, 0, nullptr, &outer);
}

}  // namespace

bool param_without_argument(Sema* s, u32 param, u32 inst) { return param_depth(s, param) >= inst_depth(s, inst); }

// Whether, of the arguments `binds` deduced for the parameters of `decl` (a function template or a partial specialization) from its
// `first`th on, or given to those of a class template, a template has a pack where the template template parameter it is given for has a
// parameter that is no pack: clang 20 takes such a match only where there is no other.
bool matches_by_pack(Sema* s, u32 decl, u32 first, const TArg* binds, u32 count) {
    u32 params[kMaxParams];  // plain-data-ok: template_params fills `n`
    const u32 n = template_params(s, decl, params, kMaxParams);
    bool by_pack = false;
    for (u32 i = first; i < n && i < count && !by_pack; ++i) {
        if (s->p->decls.data[params[i]].kind != DeclKind::TemplateTemplateParam) continue;
        const bool pack = binds[i].kind == ArgKind::Pack;
        for (u32 k = 0; k < (pack ? pack_count(binds[i]) : 1) && !by_pack; ++k) {
            const TArg given = pack ? s->targs.data[pack_first(binds[i]) + k] : binds[i];
            if (given.kind == ArgKind::Template) template_takes(s, params[i], static_cast<u32>(given.value), false, 0, nullptr, 0, &by_pack);
        }
    }
    return by_pack;
}

namespace {

// Marks the parameter packs of `d` that a type names.
void mark_packs_type(Deduction* d, QualType t, bool* marks, u32 depth);

void mark_packs_arg(Deduction* d, const TArg& a, bool* marks, u32 depth) {
    Sema* s = d->s;
    if (depth > 32) return;
    switch (a.kind) {
        case ArgKind::Type: mark_packs_type(d, a.type, marks, depth + 1); break;
        case ArgKind::ValueParam:
        case ArgKind::Template: {
            int slot = slot_of(d, static_cast<u32>(a.value));
            if (slot >= 0) marks[slot] = true;
            break;
        }
        case ArgKind::Pack:
            for (u32 i = 0; i < pack_count(a); ++i) mark_packs_arg(d, s->targs.data[pack_first(a) + i], marks, depth + 1);
            break;
        case ArgKind::Expansion: mark_packs_arg(d, s->targs.data[a.value], marks, depth + 1); break;
        default: break;
    }
}

void mark_packs_type(Deduction* d, QualType t, bool* marks, u32 depth) {
    Sema* s = d->s;
    if (depth > 32 || t == 0 || !is_unresolved(s, t)) return;
    const Type& ty = canonical_type(s, t);
    switch (ty.kind) {
        case TypeKind::Param: {
            int slot = slot_of(d, ty.a);
            if (slot >= 0) marks[slot] = true;
            break;
        }
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: case TypeKind::Array: case TypeKind::PackExpansion:
            mark_packs_type(d, ty.a, marks, depth + 1);
            break;
        case TypeKind::DependentArray: case TypeKind::DependentVector: {
            mark_packs_type(d, ty.a, marks, depth + 1);
            int slot = ty.b != 0 ? slot_of(d, ty.b) : -1;
            if (slot >= 0) marks[slot] = true;
            break;
        }
        case TypeKind::MemberPointer:
            mark_packs_type(d, ty.a, marks, depth + 1);
            mark_packs_type(d, ty.b, marks, depth + 1);
            break;
        case TypeKind::Function:
            mark_packs_type(d, ty.a, marks, depth + 1);
            for (u32 i = 0; i < ty.c; ++i) mark_packs_type(d, s->type_lists.data[ty.b + i], marks, depth + 1);
            break;
        case TypeKind::Record:
            for (u32 i = ty.d; i != 0; i = s->insts.data[i].parent) {
                const Inst& in = s->insts.data[i];
                int slot = slot_of(d, in.tmpl);
                if (slot >= 0) marks[slot] = true;
                for (u32 k = 0; k < in.arg_count; ++k) mark_packs_arg(d, s->targs.data[in.first_arg + k], marks, depth + 1);
            }
            break;
        default: break;
    }
}

// "pattern..." against the arguments left: each is matched on its own, and what the pattern's
// packs stood for each time becomes their elements.
bool deduce_expansion(Deduction* d, const TArg& pattern, const TArg* args, u32 count) {
    Sema* s = d->s;
    bool marks[kMaxParams] = {};
    mark_packs_arg(d, pattern, marks, 0);
    // (Only packs: a parameter that is not one, named in the pattern beside them, is one
    // argument for every element, "_List<integral_constant<_Ty, _Idxs>...>".)
    for (u32 k = 0; k < d->count; ++k) {
        if (marks[k] && !(s->p->decls.data[d->params[k]].flags & kDeclPack)) marks[k] = false;
    }
    Temp temp = temp_begin(&s->scratch);
    TArg* table = push_array_zero<TArg>(&s->scratch, u64{count} * d->count + 1);
    Deduction* element = push_struct<Deduction>(&s->scratch);
    bool ok = true;
    for (u32 j = 0; j < count && ok; ++j) {
        *element = *d;
        for (u32 k = 0; k < d->count; ++k) {
            if (marks[k]) element->slots[k] = {};
        }
        // (An argument that says nothing, see deduce_call_in: the element is the one the pack has already.)
        if (args[j].kind == ArgKind::None) {
            for (u32 k = 0; k < d->count && ok; ++k) {
                if (!marks[k]) continue;
                ok = d->slots[k].kind == ArgKind::Pack && pack_count(d->slots[k]) == count;
                if (ok) table[u64{j} * d->count + k] = s->targs.data[pack_first(d->slots[k]) + j];
            }
            continue;
        }
        // An argument that is itself an expansion, "Us..." (as when ordering two partial
        // specializations), gives each pack the expansion of what the pattern took from it.
        bool expansion = args[j].kind == ArgKind::Expansion;
        ok = deduce_arg(element, pattern, expansion ? s->targs.data[args[j].value] : args[j]);
        for (u32 k = 0; k < d->count && ok; ++k) {
            if (marks[k]) {
                TArg got = element->slots[k];
                if (got.kind == ArgKind::None) ok = false;
                if (expansion && ok) {
                    got.kind = ArgKind::Expansion;
                    got.value = s->targs.count;
                    s->targs.push(element->slots[k]);
                }
                table[u64{j} * d->count + k] = got;
            } else {
                d->slots[k] = element->slots[k];
            }
        }
    }
    for (u32 k = 0; k < d->count && ok; ++k) {
        if (!marks[k]) continue;
        TArg pack = {};
        pack.kind = ArgKind::Pack;
        pack.value = (u64{s->targs.count} << 32) | count;
        for (u32 j = 0; j < count; ++j) s->targs.push(table[u64{j} * d->count + k]);
        ok = bind_slot(d, static_cast<int>(k), pack);
    }
    temp_end(temp);
    return ok;
}

// An instance's arguments one after the other, packs opened up.
void flatten_args(Sema* s, const TArg* args, u32 count, Array<TArg>* out) {
    for (u32 i = 0; i < count; ++i) {
        if (args[i].kind == ArgKind::Pack) {
            flatten_args(s, s->targs.data + pack_first(args[i]), pack_count(args[i]), out);
        } else {
            out->push(args[i]);
        }
    }
}

// The array "a", another template's "U[N]" too, with the qualifiers "remove" taken off its innermost element (through arrays of
// arrays); *all gets every qualifier on the way.
static QualType array_without(Sema* s, QualType a, u32 remove, u32* all) {
    QualType element = canonical(s, type_of(s, a).a);
    const Type et = type_of(s, element);
    *all |= qt_quals(element);
    QualType inner = et.kind == TypeKind::Array || et.kind == TypeKind::DependentArray ? array_without(s, element, remove, all)
                                                                                       : (element & ~kQualMask) | (qt_quals(element) & ~remove);
    const Type at = type_of(s, a);
    return at.kind == TypeKind::DependentArray ? type_dependent_array(s, inner, at.b) : type_array(s, inner, at.b, (at.flags & kTypeIncomplete) != 0);
}

// The template's parameter `bound_param` is the bound of an array, "T (&)[N]", that is given one of `count` elements. (0, or another
// template's: nothing to deduce.)
static bool deduce_bound(Deduction* d, u32 bound_param, u64 count) {
    Sema* s = d->s;
    const int slot = bound_param != 0 ? slot_of(d, bound_param) : -1;
    if (slot < 0) return true;
    TArg bound = {};
    bound.kind = ArgKind::Value;
    bound.value = count;
    TArg converted = {};
    const DeclSyntax* sx = syntax_or_null(s, bound_param);
    QualType type = sx != nullptr && sx->spec_first != 0 ? read_type_id(s, sx->spec_first, sx->spec_end, Env{0, bound_param}) : 0;
    if (type == 0 || is_unresolved(s, type)) {
        // (A bound whose parameter is typed by another, "template <class T, T n> void h(int (&)[n])":
        // that one is the type of a bound, size_t, [temp.deduct.type]/17.)
        const Type declared = type != 0 ? type_of(s, canonical(s, type)) : Type{};
        int type_slot = declared.kind == TypeKind::Param ? slot_of(d, declared.a) : -1;
        if (type_slot >= 0 && d->slots[type_slot].kind == ArgKind::Type) {
            type = d->slots[type_slot].type;  // (deduced from another argument: any integer type takes a bound)
        } else {
            type = type_builtin(s, Builtin::ULongLong);
            if (type_slot >= 0 && !bind_slot(d, type_slot, type_arg(type))) return false;
            if (type_slot >= 0 && type_slot < 64) d->from_bound |= u64{1} << type_slot;
        }
    }
    if (!convert_value(s, type, bound, &converted)) converted = bound;
    return bind_slot(d, slot, converted);
}

// How much of a value parameter's type is left to what it is given: 2 of "auto V", 1 of "auto* V", 0 of "int V".
static u32 auto_part(const Sema* s, u32 param) {
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr) return 0;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        if (kw_at(s, tok) != Kw::auto_) continue;
        const Tok next = sx->decl_first < sx->decl_end ? tok_at(s, sx->decl_first).kind : Tok::None;
        return next == Tok::Star || next == Tok::Amp || next == Tok::AmpAmp || next == Tok::LParen ? 1 : 2;
    }
    return 0;
}

// Whether two templates' parameters certainly differ in number, kind or type: "template <class T, int N>" and "template <class T, auto N>".
static bool parameter_lists_differ(Sema* s, const Deduction* da, const Deduction* db) {
    const Parser* p = s->p;
    if (da->count != db->count) return true;
    for (u32 i = 0; i < da->count; ++i) {
        const Decl& x = p->decls.data[da->params[i]];
        const Decl& y = p->decls.data[db->params[i]];
        if (x.kind != y.kind || (x.flags & kDeclPack) != (y.flags & kDeclPack)) return true;
        if (x.kind != DeclKind::TemplateValueParam) continue;
        const QualType x_type = decl_type_written(s, da->params[i]);
        const QualType y_type = decl_type_written(s, db->params[i]);
        if (x_type != 0 && y_type != 0 && !is_unresolved(s, x_type) && !is_unresolved(s, y_type) && canonical(s, x_type) != canonical(s, y_type)) return true;
        if (auto_part(s, da->params[i]) != auto_part(s, db->params[i])) return true;
    }
    return false;
}

// Whether the value `arg` has a type that value parameter `param` takes, where that type is told of both. `exact`: only its own, as among
// the arguments of a template-id, [temp.deduct.type]/19: "K<V>" of "template <char V>" is not made K<1>. (A specialization's own
// argument, "template <long L> struct P<L>", is converted, as clang has it.)
static bool value_type_fits(Sema* s, u32 param, const TArg& arg, bool exact) {
    if (arg.kind != ArgKind::Value || arg.type == 0 || is_unresolved(s, arg.type)) return true;
    const Type given = canonical_type(s, arg.type);
    const bool address = given.kind == TypeKind::Pointer || given.kind == TypeKind::MemberPointer;
    // (A number's type is told only where a parameter declared "auto" has it.)
    const bool made = arg.reserved == kArgObject || arg.reserved == kArgFloating;
    if (!address && !made && (arg.reserved2 != kArgAutoType || arg.reserved != 0)) return true;
    const QualType own = decl_type_written(s, param);
    if (made && auto_part(s, param) == 1) return own == 0 || canonical_type(s, own).kind != TypeKind::Pointer;  // ("auto* P")
    if (own == 0 || is_unresolved(s, own)) return true;
    const Type wanted = canonical_type(s, own);
    if (made) {
        const bool floating = arg.reserved == kArgFloating && wanted.kind == TypeKind::Builtin && (wanted.builtin == Builtin::Float || wanted.builtin == Builtin::Double || wanted.builtin == Builtin::LongDouble);
        return wanted.kind == TypeKind::LValueRef || (canonical(s, own) & ~kQualMask) == (canonical(s, arg.type) & ~kQualMask) || (!exact && floating);
    }
    const bool number = wanted.kind == TypeKind::Enum || (wanted.kind == TypeKind::Builtin && wanted.builtin != Builtin::NullPtr);
    if (address) {
        // (A function that is noexcept is one for a parameter that does not say so.)
        const bool functions = given.kind == wanted.kind && canonical_type(s, given.a).kind == TypeKind::Function && canonical_type(s, wanted.a).kind == TypeKind::Function;
        if (functions && !exact) return true;
        if (wanted.kind == TypeKind::Pointer || wanted.kind == TypeKind::MemberPointer) return exact ? (canonical(s, own) & ~kQualMask) == (canonical(s, arg.type) & ~kQualMask) : similar_types(s, own, arg.type);
        return !number && wanted.kind != TypeKind::Record && (wanted.kind != TypeKind::Builtin || (arg.reserved == 0 && arg.value == 0));
    }
    if (wanted.kind == TypeKind::Pointer || wanted.kind == TypeKind::MemberPointer || wanted.kind == TypeKind::Record) return false;
    if (!number) return wanted.kind != TypeKind::Builtin || (given.kind == TypeKind::Builtin && given.builtin == Builtin::NullPtr);
    if (given.kind == TypeKind::Builtin && given.builtin == Builtin::NullPtr) return false;
    return !exact || (canonical(s, own) & ~kQualMask) == (canonical(s, arg.type) & ~kQualMask);
}

// Whether the type of value parameter `param` holds the number `arg`, where both are told: "bool V" is not made what I<2> has.
static bool number_kept(Sema* s, u32 param, const TArg& arg) {
    const QualType own = decl_type_written(s, param);
    if (arg.kind != ArgKind::Value || arg.reserved != 0 || own == 0 || is_unresolved(s, own)) return true;
    const Type wanted = canonical_type(s, own);
    if (wanted.kind != TypeKind::Builtin || !builtin_is_integer(wanted.builtin)) return true;
    const u32 bits = wanted.builtin == Builtin::Bool ? 1 : static_cast<u32>(builtin_size(wanted.builtin)) * 8;
    if (bits >= 64) return true;
    if (!builtin_is_signed(wanted.builtin)) return (arg.value >> bits) == 0;
    const i64 value = static_cast<i64>(arg.value);
    return value >= -(i64{1} << (bits - 1)) && value < (i64{1} << (bits - 1));
}

// Whether of two partial specializations being ordered value parameter `param` of the one is deduced from `given` of the other, where they
// stand for a parameter `place` of some template, or for the bound of an array, 0. As clang has it: what stands there has the type of the
// place, so that a parameter of another type is not deduced, "long N" of an "Iv<N>" that takes an int; but one that is "auto" always
// is. In a place that is "auto" itself, a value of any type is none of "int N", nor of "auto* P": "W<Av<N>>" is the more specialized
// beside "W<Av<V>>" of "auto V".
static bool value_param_from(Sema* s, u32 param, u32 given, u32 place) {
    const u32 part = auto_part(s, param);
    if (place != 0 && auto_part(s, place) != 0) return auto_part(s, given) <= part;
    if (part != 0) return true;
    if (place == 0 && auto_part(s, given) != 0) return false;
    const QualType own = decl_type_written(s, param);
    const QualType its = decl_type_written(s, given);
    const QualType there = place != 0 ? decl_type_written(s, place) : 0;
    const auto differs = [&](QualType t) { return t != 0 && !is_unresolved(s, t) && (canonical(s, t) & ~kQualMask) != (canonical(s, own) & ~kQualMask); };
    if (own == 0 || is_unresolved(s, own)) return true;
    // (Clang does not deduce it from one of its own type there either, but one of the two is written for the other then.)
    return place != 0 ? !differs(there) || (auto_part(s, given) == 0 && !differs(its)) : !differs(its);
}

// Whether value parameter `param` takes `arg`, an argument of a template-id that is for the parameter `given` of its template: of the
// type the value has where `given` is "auto", or else of the type of `given`. (An address keeps its own type there, "&S::k" for a
// "const int S::*". And for a partial specialization clang takes a number of another type, if it is the same number.)
static bool argument_fits(Deduction* d, int slot, u32 param, const TArg& arg, u32 given) {
    Sema* s = d->s;
    const bool any = given == 0 || auto_part(s, given) != 0;
    if (d->ordering && given != 0) {
        const TArg each = arg.kind == ArgKind::Expansion ? s->targs.data[arg.value] : arg;
        if (each.kind == ArgKind::ValueParam && !value_param_from(s, param, static_cast<u32>(each.value), given)) return false;
        if (each.kind == ArgKind::ValueParam && auto_part(s, given) != 0 && auto_part(s, param) == 0) {
            // (In a place that is "auto" the type of the value is deduced too: "R (C::*V)(A...)" is more specialized than "T C::*V".)
            const QualType own = decl_type_written(s, param);
            const QualType its = decl_type_written(s, static_cast<u32>(each.value));
            if (own != 0 && its != 0 && is_unresolved(s, own) && type_is_told(s, own, 0) && type_is_told(s, its, 0) && !deduce_type(d, own, its, 0)) return false;
        }
    }
    if (arg.kind != ArgKind::Value) return true;
    if (!value_type_fits(s, param, arg, true) && (any || arg.reserved2 == kArgAutoType)) return false;
    // (A value written for the parameter is not deduced again.)
    if (any || arg.reserved2 == kArgAutoType || slot < 0 || d->slots[slot].kind != ArgKind::None) return true;
    const QualType own = decl_type_written(s, param);
    const QualType its = decl_type_written(s, given);
    if (own != 0 && its != 0 && !is_unresolved(s, own) && !is_unresolved(s, its)) {
        const Type x = canonical_type(s, own);
        const Type y = canonical_type(s, its);
        const bool number = (x.kind == TypeKind::Builtin && x.builtin != Builtin::NullPtr) || x.kind == TypeKind::Enum;
        if (number != ((y.kind == TypeKind::Builtin && y.builtin != Builtin::NullPtr) || y.kind == TypeKind::Enum)) return false;
        if (number && (d->function || x.kind == TypeKind::Enum) && (canonical(s, own) & ~kQualMask) != (canonical(s, its) & ~kQualMask)) return false;
    }
    return number_kept(s, param, arg);
}

// Whether each value among the arguments of a template-id of `tmpl`, the first of them its argument `first`, fits the value parameter
// that stands in its place in `pattern`.
static bool value_types_fit(Deduction* d, u32 tmpl, u32 first, const TArg* pattern, u32 np, const TArg* args, u32 na) {
    Sema* s = d->s;
    u32 params[kMaxParams];  // plain-data-ok: template_params fills `count`
    u32 count = kMaxParams + 1;
    for (u32 i = 0; i < np && i < na; ++i) {
        if (pattern[i].kind == ArgKind::Pack && args[i].kind == ArgKind::Pack) {
            if (!value_types_fit(d, tmpl, first + i, s->targs.data + pack_first(pattern[i]), pack_count(pattern[i]), s->targs.data + pack_first(args[i]), pack_count(args[i]))) return false;
            continue;
        }
        const bool expansion = pattern[i].kind == ArgKind::Expansion;
        const TArg each = expansion ? s->targs.data[pattern[i].value] : pattern[i];
        if (each.kind == ArgKind::ValueParam) {
            const u32 param = static_cast<u32>(each.value);
            const int slot = slot_of(d, param);
            if (count > kMaxParams) count = template_params(s, tmpl, params, kMaxParams);
            for (u32 k = i; k < (expansion ? na : i + 1); ++k) {
                if (!argument_fits(d, slot, param, args[k], count == 0 ? 0 : params[first + k < count ? first + k : count - 1])) return false;
            }
        }
        if (expansion) return true;
    }
    return true;
}

bool deduce_type(Deduction* d, QualType pattern, QualType arg, u32 depth) {
    Sema* s = d->s;
    if (depth > 64) return false;
    QualType cp = canonical(s, pattern);
    QualType ca = canonical(s, arg);
    if (!is_unresolved(s, cp)) return cp == ca;
    u32 pq = qt_quals(cp);
    u32 aq = qt_quals(ca);
    const Type pt = type_of(s, cp);
    const Type at = type_of(s, ca);
    switch (pt.kind) {
        case TypeKind::Param: {
            int slot = slot_of(d, pt.a);
            // Someone else's parameter: nothing to deduce here. (But while two templates are
            // ordered, a parameter of the class a friend template is defined in is one type,
            // which another's invented type is not: "conv<T>(const W<E>&)" of class W<E> beside
            // the namespace's "conv<T, E>(const W<E>&)" is the more specialized.)
            if (slot < 0) return !d->ordering || cp == ca;
            // (One that is written stands for what is written: "const T" for "const int" where T is that already.)
            if (QualType type = written_type(*d, slot); type != 0) {
                const auto elements_qualified = [&](QualType t) { return canonical(s, add_quals(s, t & ~kQualMask, qt_quals(t))); };
                return elements_qualified(canonical(s, add_quals(s, type, pq))) == elements_qualified(ca);
            }
            if (pq != 0 && (at.kind == TypeKind::Array || (at.kind == TypeKind::DependentArray && at.b != 0))) {
                // An array's qualifiers are its elements': "const T" takes an array of const
                // elements, and T is then the array of elements without it (whether the
                // qualifier is written on the array as well or not: "const T&" given a
                // "const double M[4]" makes T double[4], and given a "const int M[2][2]" makes
                // T int[2][2]: the qualifier is on the innermost element).
                u32 all = aq;
                QualType bare = array_without(s, ca, pq, &all);
                if ((pq & ~all) != 0) return false;
                return bind_slot(d, slot, type_arg(bare | (aq & ~pq)));
            }
            if ((pq & ~aq) != 0) return false;
            return bind_slot(d, slot, type_arg((ca & ~kQualMask) | (aq & ~pq)));
        }
        case TypeKind::Unresolved: return true;  // "typename T::X": deduced elsewhere, checked afterwards
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef:
            if (d->collapse && pt.kind == TypeKind::RValueRef && at.kind == TypeKind::LValueRef && pq == aq) {
                QualType inner = canonical(s, pt.a);
                if (type_of(s, inner).kind == TypeKind::Param && qt_quals(inner) == 0 && slot_of(d, type_of(s, inner).a) >= 0) return deduce_type(d, inner, ca, depth + 1);
            }
            if (pt.kind != TypeKind::Pointer && at.kind == pt.kind) {
                // (And where a reference is written for T, "T&" and "T&&" are what it makes of them: "f<X&&>" takes an "X&&".)
                const Type of = canonical_type(s, pt.a);
                const QualType written = of.kind == TypeKind::Param ? written_type(*d, slot_of(d, of.a)) : 0;
                const TypeKind kind = written != 0 ? canonical_type(s, written).kind : TypeKind::Param;
                if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return type_reference(s, canonical(s, written), pt.kind == TypeKind::RValueRef) == ca;
            }
            // ("T*" takes a pointer of 32 bits too, "T* __ptr32" that alone.)
            return at.kind == pt.kind && pq == aq && (pt.flags & ~at.flags & kPointerWidth) == 0 && deduce_type(d, pt.a, at.a, depth + 1);
        case TypeKind::Array:
            return at.kind == TypeKind::Array && at.b == pt.b && ((at.flags ^ pt.flags) & kTypeIncomplete) == 0 && deduce_type(d, add_quals(s, pt.a, pq), add_quals(s, at.a, aq), depth + 1);
        case TypeKind::DependentArray: {
            // "T (&)[N]" from another template's "T (&)[M]" (partial ordering, or one template
            // declared twice): N stands for M.
            if (at.kind == TypeKind::DependentArray) {
                if (pt.b == 0 || at.b == 0) return false;
                int slot = slot_of(d, pt.b);
                if (slot < 0) {
                    if (pt.b != at.b) return false;
                } else {
                    if (d->ordering && !value_param_from(s, pt.b, at.b, 0)) return false;
                    TArg bound = {};
                    bound.kind = ArgKind::ValueParam;
                    bound.value = at.b;
                    if (!bind_slot(d, slot, bound)) return false;
                }
                return deduce_type(d, pt.a, at.a, depth + 1);
            }
            // (An array of no elements, "char[0]", is an extension: a "T[N]" with N 0 is no type where arguments are deduced.)
            if (at.kind != TypeKind::Array || (at.flags & kTypeIncomplete) || at.b == 0) return false;
            if (!deduce_bound(d, pt.b, at.b)) return false;
            // (The array's own qualifiers are its elements': "const Array<T, N>&" of an alias for "T[N]".)
            return deduce_type(d, add_quals(s, pt.a, pq), add_quals(s, at.a, aq), depth + 1);
        }
        case TypeKind::DependentVector: {
            // ("sz<Vec<T, N>>" against a vector: its element and how many it has. Against another template's: N stands for M.)
            if (pq != aq || pt.b == 0) return false;
            if (at.kind == TypeKind::DependentVector) {
                if (at.b == 0 || ((pt.flags ^ at.flags) & kTypeCountsBytes)) return false;
                int slot = slot_of(d, pt.b);
                if (slot < 0) {
                    if (pt.b != at.b) return false;
                } else {
                    if (d->ordering && !value_param_from(s, pt.b, at.b, 0)) return false;
                    TArg bound = {};
                    bound.kind = ArgKind::ValueParam;
                    bound.value = at.b;
                    if (!bind_slot(d, slot, bound)) return false;
                }
                return deduce_type(d, pt.a, at.a, depth + 1);
            }
            if (at.kind != TypeKind::Vector) return false;
            u64 size = 0;
            u32 align = 0;
            Why why = Why::None;
            if (!sema_size_align(s, at.a, &size, &align, &why) || size == 0) return false;
            // (Of bool, the count is of lanes and is what is kept.)
            const Type element = canonical_type(s, at.a);
            const bool lanes = element.kind == TypeKind::Builtin && element.builtin == Builtin::Bool;
            // ("vector_size(N)": clang takes N for the number of elements, which only a vector of bytes has as many of.)
            if ((pt.flags & kTypeCountsBytes) && size != 1) return false;
            const u64 count = lanes ? at.b : at.b / size;
            return deduce_bound(d, pt.b, static_cast<u32>(count)) && deduce_type(d, pt.a, at.a, depth + 1);
        }
        case TypeKind::MemberPointer:
            return at.kind == TypeKind::MemberPointer && pq == aq && deduce_type(d, pt.a, at.a, depth + 1) && deduce_type(d, pt.b & ~kQualMask, at.b, depth + 1);
        case TypeKind::Function: {
            const u16 mask = kTypeVariadic | kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue;
            if (at.kind != TypeKind::Function || ((at.flags ^ pt.flags) & mask) != 0) return false;
            if (pt.flags & kTypeNoexceptParam) {
                // "noexcept(E)": E is whether the argument does not throw.
                int slot = slot_of(d, pt.d);
                if (slot >= 0) {
                    TArg bound = {};
                    if (at.flags & kTypeNoexceptParam) {
                        bound.kind = ArgKind::ValueParam;
                        bound.value = at.d;
                    } else {
                        bound.kind = ArgKind::Value;
                        bound.value = (at.flags & kTypeNoexcept) ? 1 : 0;
                        TArg converted = {};
                        const DeclSyntax* sx = syntax_or_null(s, pt.d);
                        QualType type = sx != nullptr && sx->spec_first != 0 ? read_type_id(s, sx->spec_first, sx->spec_end, Env{0, pt.d}) : 0;
                        // (Only a parameter of type bool is deduced, [temp.deduct.type]/12: any other leaves it for the call to fail.)
                        const Type declared = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                        if (declared.kind == TypeKind::Builtin && declared.builtin == Builtin::Bool && convert_value(s, type, bound, &converted)) {
                            bound = converted;
                        } else {
                            slot = -1;
                        }
                    }
                    if (slot >= 0 && !bind_slot(d, slot, bound)) return false;
                }
            } else if (at.flags & kTypeNoexceptParam) {
                // (One of a template it is compared with, "noexcept(Z)", is taken by neither, as clang 20 has it; clang 18 has both take it.)
                return false;
            }
            // (A pattern that does not throw takes only a function type that does not; one that may, either.)
            if ((pt.flags & kTypeNoexcept) && !(at.flags & kTypeNoexcept)) return false;
            // (The calling convention is part of the type: "R __vectorcall(A...)" and "R(A...)".)
            if ((pt.flags ^ at.flags) & kTypeVectorcall) return false;
            if (!deduce_type(d, pt.a, at.a, depth + 1)) return false;
            for (u32 i = 0; i < pt.c; ++i) {
                QualType pp = s->type_lists.data[pt.b + i];
                const Type ppt = type_of(s, canonical(s, pp));
                if (ppt.kind == TypeKind::PackExpansion) {
                    if (i + 1 != pt.c || at.c < i) return i + 1 != pt.c;
                    Temp temp = temp_begin(&s->scratch);
                    u32 rest = at.c - i;
                    TArg* list = push_array<TArg>(&s->scratch, rest + 1);
                    for (u32 k = 0; k < rest; ++k) list[k] = type_arg(s->type_lists.data[at.b + i + k]);
                    bool ok = deduce_expansion(d, type_arg(ppt.a), list, rest);
                    temp_end(temp);
                    return ok;
                }
                // (One parameter is not deduced from a pack of them, [temp.deduct.type]/10: "R(A)" is more specialized than "R(A...)".)
                if (i >= at.c || type_of(s, canonical(s, s->type_lists.data[at.b + i])).kind == TypeKind::PackExpansion) return false;
                // (A type written for the parameter is adjusted as one's is, [dcl.fct]/5: "R (*)(T)" of "f<const int>" is "R (*)(int)".)
                if (QualType type = ppt.kind == TypeKind::Param ? written_type(*d, slot_of(d, ppt.a)) : 0; type != 0) {
                    type = canonical(s, type) & ~kQualMask;
                    const Type written = type_of(s, type);
                    if (written.kind == TypeKind::Array) type = type_pointer(s, written.a);
                    if (written.kind == TypeKind::Function) type = type_pointer(s, type);
                    if (canonical(s, type) != canonical(s, s->type_lists.data[at.b + i])) return false;
                    continue;
                }
                if (!deduce_type(d, pp, s->type_lists.data[at.b + i], depth + 1)) return false;
            }
            return pt.c == at.c;
        }
        case TypeKind::Record: {
            // A specialization written with parameters: "A<T, 3>".
            if (at.kind != TypeKind::Record || pq != aq || pt.d == 0 || at.d == 0) return false;
            const Inst pin = s->insts.data[pt.d];
            const Inst ain = s->insts.data[at.d];
            if (!(pin.flags & kInstDependent)) {
                // The class is a member of a specialization written with parameters.
                return pt.a == at.a && deduce_type(d, type_record(s, s->p->decls.data[pin.tmpl].target, pt.d),
                                                   type_record(s, s->p->decls.data[ain.tmpl].target, at.d), depth + 1);
            }
            bool template_param = s->p->decls.data[pin.tmpl].kind == DeclKind::TemplateTemplateParam;
            u32 defaults = 0;
            if (template_param) {
                // (Ordering two partial specializations, the other's template template parameter
                // is a template of its own: "_List1<_List2<_Items...>>" beside
                // "_List1<_List2<_Items...>, _Lists...>".)
                const Decl& given = s->p->decls.data[ain.tmpl];
                const bool given_param = d->ordering && given.kind == DeclKind::TemplateTemplateParam;
                if (!given_param && (given.kind != DeclKind::ClassTemplate || given.target != at.a)) return false;
                if (d->ordering) {
                    // (The arguments beyond those the parameter has a place for are its defaults, but where it has a pack: as clang has it,
                    // P0522 and CWG 2398.)
                    u32 own[kMaxParams] = {};
                    const u32 own_count = template_params(s, pin.tmpl, own, kMaxParams);
                    bool any_pack = false;
                    for (u32 k = 0; k < own_count && k < ain.arg_count; ++k) any_pack = any_pack || (s->p->decls.data[own[k]].flags & kDeclPack);
                    if (!any_pack && own_count < ain.arg_count) defaults = ain.arg_count - own_count;
                }
                if (!template_takes(s, pin.tmpl, ain.tmpl, d->ordering, ain.arg_count - defaults, s->targs.data + ain.first_arg + (ain.arg_count - defaults), defaults, nullptr)) return false;
                int slot = slot_of(d, pin.tmpl);
                if (slot >= 0) {
                    TArg bound = {};
                    bound.kind = ArgKind::Template;
                    bound.value = (u64{ain.parent} << 32) | ain.tmpl;
                    // (Two templates with other arguments for the parameters left are not one, "TT<T>, TT<U>" beside "UU<T, V>, UU<U, W>".)
                    const u32 rest = ain.first_arg + (ain.arg_count - defaults);
                    if (d->slots[slot].kind == ArgKind::None) {
                        d->rests[slot] = rest;
                        d->rest_counts[slot] = defaults;
                    } else if (d->ordering && !args_equal(s, s->targs.data + d->rests[slot], d->rest_counts[slot], s->targs.data + rest, defaults)) {
                        return false;
                    }
                    if (!bind_slot(d, slot, bound)) return false;
                }
            } else {
                if (pin.tmpl != ain.tmpl || pt.a != at.a) return false;
                if (pin.parent != ain.parent) {
                    if (pin.parent == 0 || ain.parent == 0) return false;
                    const Inst pp = s->insts.data[pin.parent];
                    const Inst ap = s->insts.data[ain.parent];
                    if (!deduce_type(d, type_record(s, s->p->decls.data[pp.tmpl].target, pin.parent),
                                     type_record(s, s->p->decls.data[ap.tmpl].target, ain.parent), depth + 1)) {
                        return false;
                    }
                }
            }
            if (template_param || (pin.flags & kInstRaw)) {
                Temp temp = temp_begin(&s->scratch);
                Array<TArg> flat = {};
                flat.init(&s->scratch, 8);
                flatten_args(s, s->targs.data + ain.first_arg, ain.arg_count, &flat);
                u32 matched = flat.count;
                if (defaults != 0) {
                    matched = min_of(ain.arg_count - defaults, flat.count);
                } else if (template_param && pin.arg_count < flat.count) {
                    // ("C<V>" for a template template parameter of "typename..." given "set<int>" of
                    // "template <class T, class U = void> struct set": the arguments after those
                    // written are the template's defaults, which C<V> then has as well.)
                    bool pack_free = true;
                    for (u32 k = 0; k < pin.arg_count; ++k) pack_free = pack_free && s->targs.data[pin.first_arg + k].kind != ArgKind::Expansion;
                    u32 own[kMaxParams] = {};
                    u32 own_count = pack_free ? template_params(s, ain.tmpl, own, kMaxParams) : 0;
                    bool defaulted = own_count == flat.count;
                    for (u32 k = pin.arg_count; k < own_count && defaulted; ++k) {
                        const Decl& od = s->p->decls.data[own[k]];
                        const DeclSyntax* osx = syntax_or_null(s, own[k]);
                        // (The default is what the argument is: a "set<int, char>" is not what "C<int>" makes.)
                        if (od.kind == DeclKind::TemplateValueParam) {
                            const TemplateInfo* ti = (od.flags & kDeclPack) || flat.data[k].kind != ArgKind::Value ? nullptr : info_or_null(s, ain.tmpl);
                            TArg def = {};
                            Why why = Why::None;
                            defaulted = ti != nullptr && default_arg(s, ti, ain.parent, k, flat.data, k, &def, &why) && def.kind == ArgKind::Value && args_equal(s, &def, 1, &flat.data[k], 1);
                            continue;
                        }
                        defaulted = od.kind == DeclKind::TemplateTypeParam && !(od.flags & kDeclPack) && osx != nullptr && osx->spec_first != 0 &&
                                    flat.data[k].kind == ArgKind::Type && flat.data[k].type != 0 && !is_unresolved(s, flat.data[k].type);
                        if (!defaulted) break;
                        u32 temp_owner = temp_inst(s, ain.tmpl, ain.parent, flat.data, k);
                        QualType def = read_type_id(s, osx->spec_first, osx->spec_end, Env{temp_owner, own[k]});
                        defaulted = def != 0 && !is_unresolved(s, def) && canonical(s, def) == canonical(s, flat.data[k].type);
                    }
                    if (defaulted) matched = pin.arg_count;
                }
                const bool ok = value_types_fit(d, ain.tmpl, 0, s->targs.data + pin.first_arg, pin.arg_count, flat.data, matched) &&
                                deduce_list(d, s->targs.data + pin.first_arg, pin.arg_count, flat.data, matched);
                temp_end(temp);
                return ok;
            }
            return value_types_fit(d, pin.tmpl, 0, s->targs.data + pin.first_arg, pin.arg_count, s->targs.data + ain.first_arg, ain.arg_count) &&
                   deduce_list(d, s->targs.data + pin.first_arg, pin.arg_count, s->targs.data + ain.first_arg, ain.arg_count);
        }
        default: return false;
    }
}

bool deduce_arg(Deduction* d, const TArg& pattern, const TArg& arg) {
    Sema* s = d->s;
    switch (pattern.kind) {
        case ArgKind::Type: return arg.kind == ArgKind::Type && deduce_type(d, pattern.type, arg.type, 0);
        case ArgKind::Value: return args_equal(s, &pattern, 1, &arg, 1);
        case ArgKind::ValueParam: {
            int slot = slot_of(d, static_cast<u32>(pattern.value));
            if (slot < 0) return true;
            // (A pointer for "int N": no value of it, "A<&S::m>" is no "A<N>".)
            // (Nor a number that its type does not hold, "R<300, 2>" beside "template <char N> struct R<N, 2>".)
            if (!value_type_fits(s, static_cast<u32>(pattern.value), arg, false) || !number_kept(s, static_cast<u32>(pattern.value), arg)) return false;
            // (Ordering two partial specializations, an expression of the other's parameters,
            // "H<-N>" against "H<M>": M stands for it, as a value of its own.)
            if (arg.kind != ArgKind::Value && arg.kind != ArgKind::ValueParam && !(d->ordering && arg.kind == ArgKind::Dependent)) return false;
            if (!bind_slot(d, slot, arg)) return false;
            if (arg.kind == ArgKind::Value && arg.reserved == kArgObject && arg.type != 0 && !is_unresolved(s, arg.type)) {
                // (The type of a parameter of class type that names others, "template <class T, A<T> V>"
                // given an object of "A<int>": T is int, [temp.deduct.type]/9.)
                const DeclSyntax* sx = syntax_or_null(s, static_cast<u32>(pattern.value));
                QualType declared = sx != nullptr && sx->spec_first != 0 ? read_type_id(s, sx->spec_first, sx->spec_end, Env{0, static_cast<u32>(pattern.value)}) : 0;
                if (declared != 0 && is_unresolved(s, declared) && canonical_type(s, declared).kind == TypeKind::Record) {
                    return deduce_type(d, declared, canonical(s, arg.type) & ~kQualMask, 0);
                }
            }
            if (arg.kind == ArgKind::Value && arg.reserved != kArgObject && arg.type != 0 && !is_unresolved(s, arg.type)) {
                // (An address given to "R (*F)(A...)" or "T C::*V": R and A, or T and C, are those of its
                // type, [temp.deduct.type]/9. A value of another kind of type, "S<0>", matches neither.)
                QualType declared = decl_type_written(s, static_cast<u32>(pattern.value));
                const TypeKind kind = declared != 0 && is_unresolved(s, declared) ? canonical_type(s, declared).kind : TypeKind::Builtin;
                if (kind == TypeKind::Pointer || kind == TypeKind::MemberPointer) return deduce_type(d, declared & ~kQualMask, canonical(s, arg.type) & ~kQualMask, 0);  // ("T* const P": its own "const" says nothing)
                // (And "template <class T, T V>" given the number of a parameter declared "auto", whose type is its
                // own: T is that type.)
                if (kind == TypeKind::Param) {
                    // (A variable itself, "template <class T, T A> struct S<0, T, A>" given "int&" and i: T is the reference.)
                    const TypeKind given = canonical_type(s, arg.type).kind;
                    const bool refers = (arg.reserved == kArgVariable || arg.reserved == kArgSubobject) && given != TypeKind::Pointer && given != TypeKind::LValueRef;
                    return deduce_type(d, declared, refers ? type_reference(s, canonical(s, arg.type), false) : canonical(s, arg.type) & ~kQualMask, 0);
                }
            }
            return true;
        }
        case ArgKind::Template: {
            u32 tmpl = static_cast<u32>(pattern.value);
            if (s->p->decls.data[tmpl].kind == DeclKind::TemplateTemplateParam) {
                int slot = slot_of(d, tmpl);
                if (slot < 0) return true;
                if (arg.kind != ArgKind::Template || !template_takes(s, tmpl, static_cast<u32>(arg.value), d->ordering, 0, nullptr, 0, nullptr)) return false;
                if (d->slots[slot].kind == ArgKind::None) {
                    d->rest_counts[slot] = 0;
                } else if (d->ordering && d->rest_counts[slot] != 0) {
                    return false;
                }
                return bind_slot(d, slot, arg);
            }
            return arg.kind == ArgKind::Template && arg.value == pattern.value;
        }
        case ArgKind::Pack:
            return arg.kind == ArgKind::Pack &&
                   deduce_list(d, s->targs.data + pack_first(pattern), pack_count(pattern), s->targs.data + pack_first(arg), pack_count(arg));
        case ArgKind::Dependent:
            // (Ordering two templates, an expression against the other's parameter, a unique value
            // of its own: not deduced, "span<T, _Rank_dynamic>" beside "span<T, _Size>",
            // [temp.deduct.partial]/12.)
            if (d->ordering && arg.kind == ArgKind::ValueParam) return false;
            return true;  // checked after the others are known
        case ArgKind::Expansion: return true;  // checked after the others are known
        default: return false;
    }
}

bool deduce_list(Deduction* d, const TArg* pattern, u32 np, const TArg* args, u32 na) {
    for (u32 i = 0; i < np; ++i) {
        if (pattern[i].kind == ArgKind::Expansion) {
            if (i + 1 != np) return true;  // not at the end: nothing is deduced from the list
            if (i > na) return false;
            return deduce_expansion(d, d->s->targs.data[pattern[i].value], args + i, na - i);
        }
        if (i >= na || !deduce_arg(d, pattern[i], args[i])) return false;
    }
    return np == na;
}

void deduction_begin(Sema* s, Deduction* d, u32 spec) {
    d->s = s;
    d->count = template_params(s, spec, d->params, kMaxParams);
    std::memset(static_cast<void*>(d->slots), 0, sizeof(d->slots));
    d->depth = d->count != 0 ? param_depth(s, d->params[0]) : 0;
    d->collapse = false;
    // (Each field: a Deduction may be in scratch memory that is not zeroed.)
    d->class_params = false;
    d->written_packs = 0;
    d->written = 0;
    d->written_types = 0;
    d->from_bound = 0;
    d->ordering = false;
    d->function = s->p->decls.data[spec].kind == DeclKind::FunctionTemplate;
    d->ambiguous_base = false;
    d->other_base = 0;
}

// ---- choosing a definition ------------------------------------------------------------------

struct SpecPattern {
    u32 first;  // the specialization's arguments, matched to the template's parameters: Sema::targs
    u32 count;
    bool raw;
};

// A requires-clause between "template <...>" and the declaration of `decl`.
u32 leading_requires(const Sema* s, u32 decl);
int clause_holds(Sema* s, u32 tok, Env env);

// Steps back over a requires-expression's braces, "requires(T x) { x.f(); }", from its "}" at
// *tok to its "{": what is inside is no end of the declaration.
static bool skip_braces_back(const Sema* s, u32* tok) {
    u32 depth = 0;
    for (u32 steps = 0; *tok > 0 && steps < 4096; ++steps, --*tok) {
        Tok k = tok_at(s, *tok).kind;
        if (k == Tok::RBrace) ++depth;
        if (k == Tok::LBrace && --depth == 0) return true;
    }
    return false;
}

// A walk back over the tokens of a requires-clause: at the token `*tok`, with `*parens` the
// parentheses it is inside, true if a braced initializer within them, "requires (v == V{0, 0})",
// or within a template's arguments ended there, which is passed over (false also where its "{"
// is not found, with *tok 0).
static bool passed_braced_initializer(const Sema* s, u32* tok, u32* parens) {
    Tok kind = tok_at(s, *tok).kind;
    if (kind == Tok::RParen) ++*parens;
    if (kind == Tok::LParen && *parens != 0) --*parens;
    if (kind != Tok::RBrace) return false;
    // (Or in a template's arguments, "requires less<v, V{3}>": no declaration ends before a ">" or a ",".)
    const Tok next = tok_at(s, *tok + 1).kind;
    if (*parens == 0 && next != Tok::Greater && next != Tok::GreaterGreater && next != Tok::Comma) return false;
    if (!skip_braces_back(s, tok)) *tok = 0;
    return true;
}

// Whether the "}" at `tok` ends a requires-expression's braces: its "{" follows "requires" or
// the parameters of one, "requires(T x)".
static bool within_requires(const Sema* s, u32 tok) {
    u32 at = tok;
    if (!skip_braces_back(s, &at) || at == 0) return false;
    u32 before = at - 1;
    if (tok_is(s, before, Tok::RParen)) {
        u32 depth = 0;
        for (u32 steps = 0; before > 0 && steps < 4096; ++steps, --before) {
            Tok k = tok_at(s, before).kind;
            if (k == Tok::RParen) ++depth;
            if (k == Tok::LParen && --depth == 0) break;
        }
        if (before == 0) return false;
        --before;
    }
    return kw_at(s, before) == Kw::requires_;
}

bool has_requires(const Sema* s, u32 decl) {
    u32 tok = s->p->decls.data[decl].tok;
    u32 parens = 0;  // how deep in parentheses the walk back is
    for (u32 steps = 0; tok > 0 && steps < 512; ++steps) {
        if (s->p->requires_ends.count != 0 && s->p->requires_ends.find(tok) != nullptr) return true;
        --tok;
        if (tok_at(s, tok).kind == Tok::RBrace && within_requires(s, tok)) {
            if (!skip_braces_back(s, &tok)) return false;
            continue;
        }
        if (passed_braced_initializer(s, &tok, &parens)) continue;
        const PpToken& t = tok_at(s, tok);
        if (t.kind == Tok::Semi || t.kind == Tok::LBrace || t.kind == Tok::RBrace) return false;
        Kw k = kw_of(t);
        if (k == Kw::requires_) return true;
        if (k == Kw::template_) return false;
    }
    return false;
}

// The arguments a specialization is declared with ("A<T*, int>" has T* and int).
bool spec_pattern(Sema* s, u32 tmpl, u32 spec, u32 parent, SpecPattern* out, Why* why) {
    if (parent == 0) {
        const u64* cached = s->spec_args.find(spec);
        if (cached != nullptr) {
            out->first = static_cast<u32>(*cached >> 32);
            out->count = static_cast<u32>(*cached) & 0x7FFFFFFFu;
            out->raw = (*cached & 0x80000000u) != 0;
            return true;
        }
    }
    u32 less = s->p->decls.data[spec].tok + 1;
    if (!tok_is(s, less, Tok::Less) || skip_template_args(s, less) == 0) {
        *why = Why::Syntax;
        return false;
    }
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> raw_args = {};
    raw_args.init(&s->scratch, 8);
    Array<TArg> bound = {};
    bound.init(&s->scratch, 8);
    bool raw = false;
    bool ok = read_template_args(s, less, Env{parent, spec}, &raw_args, why) && bind_args(s, tmpl, parent, raw_args.data, raw_args.count, &bound, &raw, why);
    if (ok) {
        out->first = s->targs.count;
        out->count = bound.count;
        out->raw = raw;
        if (bound.count != 0) s->targs.append(bound.data, bound.count);
        if (parent == 0) s->spec_args.put(spec, (u64{out->first} << 32) | out->count | (raw ? 0x80000000u : 0));
    }
    temp_end(temp);
    return ok;
}

struct Match {
    u32 tmpl;
    u32 spec;
    u32 first_bind;
    u32 bind_count;
    SpecPattern pattern;
};

// Whether specialization `spec` of `tmpl` is what the arguments select.
bool is_constrained_param(const Sema* s, u32 param);
int spec_constraint_order(Sema* s, u32 a_spec, u32 b_spec);
bool specs_never_ordered(Sema* s, u32 a_spec, u32 b_spec);

// Whether the constrained parameters of a specialization ("template <C T>") take what was
// deduced for them: 1, 0, or -1 if a concept is not evaluated.
static int spec_params_fit(Sema* s, const Deduction* d, Env env) {
    int all = 1;
    for (u32 i = 0; i < d->count && all != 0; ++i) {
        if (!is_constrained_param(s, d->params[i])) continue;
        int fits = param_constraint_holds(s, d->params[i], d->slots[i], env);
        if (fits == 0) return 0;
        if (fits < 0) all = -1;
    }
    return all;
}

Found match_spec(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count, u32 spec, Match* out, Why* why) {
    SpecPattern pattern = {};
    if (!spec_pattern(s, tmpl, spec, parent, &pattern, why)) return *why == Why::Substitution ? Found::No : Found::Unknown;
    *out = {};
    out->tmpl = tmpl;
    out->spec = spec;
    out->pattern = pattern;
    Temp temp = temp_begin(&s->scratch);
    Deduction* d = push_struct<Deduction>(&s->scratch);
    deduction_begin(s, d, spec);
    Found result = Found::No;
    if (d->count == 0) {
        // An explicit specialization: its arguments are the instance's, or it is another's.
        Why unknown = args_why(s, s->targs.data + pattern.first, pattern.count);
        if (unknown != Why::None && unknown != Why::Substitution) {
            *why = unknown;
            result = Found::Unknown;
        } else if (args_equal(s, s->targs.data + pattern.first, pattern.count, args, count)) {
            result = Found::Yes;
        }
        temp_end(temp);
        return result;
    }
    if (pattern.raw) {
        // Its arguments are not matched one by one ("TIs<TFoo<Ts...>>"). But one that is a
        // specialization of some class template is not matched by a type that is no
        // specialization of that template: then it is another's, whatever the rest.
        bool other = false;
        for (u32 i = 0; i < pattern.count && i < count && pattern.count == count && !other; ++i) {
            const TArg& want = s->targs.data[pattern.first + i];
            if (want.kind != ArgKind::Type || args[i].kind != ArgKind::Type || want.type == 0 || args[i].type == 0 || is_unresolved(s, args[i].type)) continue;
            const Type wc = type_of(s, canonical(s, want.type));
            if (wc.kind != TypeKind::Record || wc.d == 0 || s->insts.data[wc.d].tmpl == 0) continue;
            const Type gc = canonical_type(s, args[i].type);
            other = gc.kind != TypeKind::Record || gc.d == 0 || s->insts.data[gc.d].tmpl != s->insts.data[wc.d].tmpl;
        }
        temp_end(temp);
        if (other) return Found::No;
        *why = Why::Template;
        return Found::Unknown;
    }
    bool deduced = deduce_list(d, s->targs.data + pattern.first, pattern.count, args, count);
    for (u32 i = 0; i < d->count && deduced; ++i) {
        if (d->slots[i].kind == ArgKind::None) {
            // A pack nothing was left for is empty; any other parameter must be deduced.
            if (s->p->decls.data[d->params[i]].flags & kDeclPack) {
                d->slots[i].kind = ArgKind::Pack;
                d->slots[i].value = u64{s->targs.count} << 32;
            } else {
                deduced = false;
            }
        }
    }
    if (deduced) {
        // What was deduced, put back into the specialization's arguments, must give the
        // instance's: that also covers what deduction skips ("typename T::X", "sizeof(T) == 4").
        out->bind_count = d->count;
        u32 temp_id = temp_inst(s, tmpl, parent, d->slots, d->count);
        out->first_bind = s->insts.data[temp_id].first_bind;
        s->insts.data[temp_id].pattern = spec;
        Array<TArg> raw_args = {};
        raw_args.init(&s->scratch, 8);
        Array<TArg> bound = {};
        bound.init(&s->scratch, 8);
        bool raw = false;
        u32 less = s->p->decls.data[spec].tok + 1;
        Why w = Why::None;
        if (!read_template_args(s, less, Env{temp_id, spec}, &raw_args, &w) || !bind_args(s, tmpl, parent, raw_args.data, raw_args.count, &bound, &raw, &w)) {
            *why = w;
            result = w == Why::Substitution ? Found::No : Found::Unknown;
        } else {
            Why unknown = raw ? Why::Dependent : args_why(s, bound.data, bound.count);
            if (unknown == Why::Substitution || unknown == Why::Dependent) {
                result = Found::No;
            } else if (unknown != Why::None) {
                *why = unknown;
                result = Found::Unknown;
            } else if (!args_equal(s, bound.data, bound.count, args, count)) {
                result = Found::No;
            } else if (int fits = spec_params_fit(s, d, Env{temp_id, spec}); fits <= 0) {
                // ("template <_Has_member_value_type T> struct X<T>": each constrained
                // parameter's concept, with what was deduced for it.)
                if (fits < 0) *why = Why::Constraint;
                result = fits < 0 ? Found::Unknown : Found::No;
            } else if (has_requires(s, spec)) {
                // "template <...> requires C struct A<...>": the clause, with what was deduced.
                int holds = clause_holds(s, leading_requires(s, spec), Env{temp_id, spec});
                if (holds < 0) {
                    *why = Why::Constraint;
                    result = Found::Unknown;
                } else {
                    result = holds != 0 ? Found::Yes : Found::No;
                }
            } else {
                result = Found::Yes;
            }
        }
    }
    temp_end(temp);
    return result;
}

// Whether the arguments of specialization `a` end with a pack, "X<T*, A...>", where those of `b` have ended, "X<T*>".
static bool pack_beyond(const Sema* s, const Match& a, const Match& b) {
    if (a.pattern.count == 0 || a.pattern.count != b.pattern.count) return false;
    const TArg longer = s->targs.data[a.pattern.first + a.pattern.count - 1];
    const TArg shorter = s->targs.data[b.pattern.first + b.pattern.count - 1];
    return longer.kind == ArgKind::Pack && shorter.kind == ArgKind::Pack && pack_count(longer) == pack_count(shorter) + 1 &&
           s->targs.data[pack_first(longer) + pack_count(shorter)].kind == ArgKind::Expansion &&
           (pack_count(shorter) == 0 || s->targs.data[pack_first(shorter) + pack_count(shorter) - 1].kind != ArgKind::Expansion);
}

// Whether specialization `a` fits everything specialization `b` fits.
bool at_least_as_specialized(Sema* s, const Match& a, const Match& b) {
    Temp temp = temp_begin(&s->scratch);
    Deduction* d = push_struct<Deduction>(&s->scratch);
    deduction_begin(s, d, b.spec);
    d->ordering = true;
    bool ok = false;
    if (pack_beyond(s, a, b)) {
        // (That pack is left out, [temp.deduct.type]/10.)
        const u32 last = b.pattern.count - 1;
        const TArg shorter = s->targs.data[b.pattern.first + last];
        const TArg longer = s->targs.data[a.pattern.first + last];
        ok = deduce_list(d, s->targs.data + b.pattern.first, last, s->targs.data + a.pattern.first, last) &&
             deduce_list(d, s->targs.data + pack_first(shorter), pack_count(shorter), s->targs.data + pack_first(longer), pack_count(shorter));
    } else {
        ok = deduce_list(d, s->targs.data + b.pattern.first, b.pattern.count, s->targs.data + a.pattern.first, a.pattern.count);
    }
    ok = ok && value_types_fit(d, b.tmpl, 0, s->targs.data + b.pattern.first, b.pattern.count, s->targs.data + a.pattern.first, a.pattern.count);
    temp_end(temp);
    return ok;
}

// Whether a partial specialization's arguments are written with "noexcept" in them.
bool spec_written_noexcept(Sema* s, u32 spec) {
    u32 less = s->p->decls.data[spec].tok + 1;
    if (!tok_is(s, less, Tok::Less)) return false;
    u32 end = template_args_end(s, less);
    for (u32 tok = less + 1; tok < end; ++tok) {
        if (kw_at(s, tok) == Kw::noexcept_) return true;
    }
    return false;
}

// Whether specialization match `m` is to be chosen over `best`, both matching the arguments.
bool better_spec(Sema* s, const Match& m, const Match& best) {
    const Parser* p = s->p;
    bool better = at_least_as_specialized(s, m, best);
    bool worse = at_least_as_specialized(s, best, m);
    if (better && !worse) return true;
    if (!better || !worse) return false;
    // (Alike but for a pack at the end: the one without, [temp.deduct.partial]/11.)
    if (pack_beyond(s, best, m)) return true;
    if (pack_beyond(s, m, best)) return false;
    // Alike in their arguments: the more constrained, "template <C1 T>" over "template <C2 T>"
    // where C1 is C2 and more ([temp.constr.order]).
    if (int order = spec_constraint_order(s, m.spec, best.spec); order != 0) return order < 0;
    // The same specialization declared again: the one with a definition.
    bool defined = (p->decls.data[m.spec].flags & kDeclDefinition) != 0 || p->decls.data[m.spec].init != 0;
    bool best_defined = (p->decls.data[best.spec].flags & kDeclDefinition) != 0 || p->decls.data[best.spec].init != 0;
    if (defined && !best_defined) return true;
    // (Or two that differ only in "noexcept" on a function type in their arguments,
    // "G<R(A...)>" and "G<R(A...) noexcept>", which the types here do not tell apart:
    // the one without, as an argument is a function type that is not noexcept.)
    return defined == best_defined && spec_written_noexcept(s, best.spec) && !spec_written_noexcept(s, m.spec);
}

// Whether nothing in a template argument is an expression or a member of a parameter, so that a deduction from it, or of it, that fails has
// really failed.
static bool arg_is_told(Sema* s, TArg arg, u32 depth) {
    switch (arg.kind) {
        case ArgKind::Type: return type_is_told(s, arg.type, depth + 1);
        case ArgKind::Value: case ArgKind::ValueParam: case ArgKind::Template: return true;
        case ArgKind::Expansion: return arg_is_told(s, s->targs.data[arg.value], depth + 1);
        case ArgKind::Pack: {
            bool told = depth <= 32;
            for (u32 i = 0; i < pack_count(arg) && told; ++i) told = arg_is_told(s, s->targs.data[pack_first(arg) + i], depth + 1);
            return told;
        }
        default: return false;
    }
}

}  // namespace

bool type_is_told(Sema* s, QualType type, u32 depth) {
    if (type == 0 || depth > 32) return false;
    if (!is_unresolved(s, type)) return true;
    const Type t = canonical_type(s, type);
    switch (t.kind) {
        case TypeKind::Param: return true;
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: case TypeKind::Array: case TypeKind::PackExpansion: return type_is_told(s, t.a, depth + 1);
        case TypeKind::DependentArray: case TypeKind::DependentVector: return t.b != 0 && type_is_told(s, t.a, depth + 1);
        case TypeKind::MemberPointer: return type_is_told(s, t.a, depth + 1) && type_is_told(s, t.b, depth + 1);
        case TypeKind::Function: {
            bool told = type_is_told(s, t.a, depth + 1);
            for (u32 i = 0; i < t.c && told; ++i) told = type_is_told(s, s->type_lists.data[t.b + i], depth + 1);
            return told;
        }
        case TypeKind::Record: {
            if (t.d == 0) return false;
            const Inst in = s->insts.data[t.d];
            bool told = in.parent == 0;
            for (u32 i = 0; i < in.arg_count && told; ++i) told = arg_is_told(s, s->targs.data[in.first_arg + i], depth + 1);
            return told;
        }
        default: return false;
    }
}

namespace {

// Whether a partial specialization's arguments are all told.
static bool spec_is_told(Sema* s, const Match& m) {
    bool told = true;
    for (u32 i = 0; i < m.pattern.count && told; ++i) told = arg_is_told(s, s->targs.data[m.pattern.first + i], 0);
    return told;
}

// Whether of two specializations that match neither is certainly the more specialized: neither can be deduced from
// the other, which decides before their constraints do, or each can, and what they ask of their parameters does not order them.
static bool specs_surely_tied(Sema* s, const Match& a, const Match& b) {
    if (!spec_is_told(s, a) || !spec_is_told(s, b)) return false;
    const bool from_b = at_least_as_specialized(s, a, b);
    if (from_b != at_least_as_specialized(s, b, a)) return false;
    if (!from_b) return true;
    if (pack_beyond(s, a, b) || pack_beyond(s, b, a) || spec_written_noexcept(s, a.spec) != spec_written_noexcept(s, b.spec)) return false;
    return specs_never_ordered(s, a.spec, b.spec);
}

// The instance the qualifier of `member`, "template <> struct A<int>::N", names; 0 if it names none.
static u32 member_class_qualifier(Sema* s, u32 member) {
    // The qualifier is written between the "struct" and the name: "A<int>::".
    const u32 name = s->p->decls.data[member].tok;
    if (name < 3 || !tok_is(s, name - 1, Tok::ColonColon)) return 0;
    u32 head = name - 1;
    for (u32 back = 0; head > 0 && back < 64; ++back) {
        const Kw k = kw_at(s, head - 1);
        if (k == Kw::class_ || k == Kw::struct_ || k == Kw::union_ || k == Kw::enum_) break;
        --head;
    }
    if (head == 0) return 0;
    // ("struct alignas(16) A<int>::B": past its attributes.)
    while (head < name && (tok_is(s, head, Tok::LSquare) || kw_at(s, head) == Kw::alignas_ || kw_at(s, head) == Kw::declspec || kw_at(s, head) == Kw::attribute)) {
        head = skip_attribute(s, head, name);
    }
    if (head >= name - 1) return 0;
    QualType type = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, head, name - 1, Env{0, member}, &type, &is_namespace, &why) || is_namespace || type == 0 || is_unresolved(s, type)) return 0;
    const Type c = canonical_type(s, type);
    return c.kind == TypeKind::Record ? c.d : 0;
}

// Whether the program writes the member template `ti`, of classes or of variables by `kind`, anew for instance `parent` of the class around
// it: "template <> template <class U> struct A<int>::B {...};".
static bool written_anew(Sema* s, const TemplateInfo* ti, u32 parent, DeclKind kind) {
    if (kind == DeclKind::Class) return member_class_template_specialization(s, ti->key, parent) != 0;
    const Parser* p = s->p;
    for (u32 x = ti->first_decl; x != 0; x = s->link.data[x]) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != DeclKind::VarTemplate || xd.target == 0 || p->scopes.data[xd.scope].kind != ScopeKind::Class ||
            xd.parent == p->scopes.data[xd.scope].owner)
            continue;
        if (member_template_specialization_inst(s, xd.target) == parent) return true;
    }
    return false;
}

// choose_spec, with no pack element bound.
static Found choose_spec_here(Sema* s, const TemplateInfo* ti, u32 parent, const TArg* args, u32 count, DeclKind kind, Match* chosen, bool* ambiguous, Why* why) {
    const Parser* p = s->p;
    // The best match so far: each match is weighed against it as it is found, so there is no
    // limit on how many match (gtest's Types<T1, ..., T50> has 49 that match Types<A>).
    // (Class templates: those that match by a pack, matches_by_pack, apart: they count only where nothing else matches, and the arguments
    // of the template itself are given so too. That is clang 20's rule.)
    Match best[2] = {};
    Match rival[2] = {};  // one that ties with it, where `tied`
    bool tied[2] = {};
    u32 found[2] = {};
    u32 n = 0;
    Why unknown = Why::None;
    *chosen = {};
    *ambiguous = false;
    // An explicit specialization for exactly these arguments is the definition, and the partial
    // specializations are then not looked at: matching one can instantiate other templates,
    // which must not happen for a specialization that is written out.
    bool anew = false;
    bool anew_asked = false;
    for (u32 pass = 0; pass < 2 && n == 0; ++pass) {
        for (u32 spec = ti->first_spec; spec != 0; spec = s->link.data[spec]) {
            if (p->decls.data[spec].kind != kind || has_own_params(s, spec) != (pass == 1)) continue;
            // (An explicit instantiation, "template class X<int>;", is X<int> as it would be
            // made anyway: what it names, not what it is made from. clang spells X<int> as it
            // writes it, which is why it is on the list.)
            if (kind == DeclKind::Class && (p->decls.data[spec].reserved & kClassInstantiation)) continue;
            // A specialization declared inside a class template belongs to that template's instances.
            bool outside = false;
            u32 owner = owner_inst(s, spec, parent, &outside);
            if (outside || owner != parent) continue;
            // (One written outside the class for one instance, "template <> template <> int S<long>::v<int>", is
            // that instance's alone.)
            const Decl& sd = p->decls.data[spec];
            u32 named = 0;
            if (parent != 0 && p->scopes.data[sd.scope].kind == ScopeKind::Class && sd.parent != p->scopes.data[sd.scope].owner) {
                named = kind == DeclKind::Class ? member_class_qualifier(s, spec) : specialized_member_inst(s, spec);
                if (named != 0 && named != parent) continue;
            }
            // (The general template's partial specializations are not those of one written anew for this instance, [temp.spec.partial.member]/2.)
            if (parent != 0 && pass == 1 && named == 0) {
                if (!anew_asked) anew = written_anew(s, ti, parent, kind);
                anew_asked = true;
                if (anew) continue;
            }
            Match m = {};
            Why w = Why::None;
            switch (match_spec(s, ti->key, parent, args, count, spec, &m, &w)) {
                case Found::Yes: {
                    const u32 at = pass == 1 && kind == DeclKind::Class && matches_by_pack(s, spec, 0, s->targs.data + m.first_bind, m.bind_count) ? 1 : 0;
                    ++n;
                    if (found[at]++ == 0) {
                        best[at] = m;
                    } else if (better_spec(s, m, best[at])) {
                        best[at] = m;
                        tied[at] = tied[at] && specs_surely_tied(s, best[at], rival[at]);
                    } else if (pass == 1 && !tied[at] && specs_surely_tied(s, best[at], m)) {
                        rival[at] = m;
                        tied[at] = true;
                    }
                    break;
                }
                case Found::Unknown:
                    if (unknown == Why::None) unknown = w == Why::None ? Why::Template : w;
                    break;
                default: break;
            }
        }
        if (unknown != Why::None) {
            *why = unknown;
            return Found::Unknown;
        }
    }
    const u32 at = found[0] == 0 && found[1] != 0 && matches_by_pack(s, ti->key, 0, args, count) ? 1 : 0;
    if (found[at] != 0) *chosen = best[at];
    *ambiguous = tied[at];
    return Found::Yes;
}

// Among the specializations of `ti` (classes or variables, by `kind`), the one the arguments
// select: 0 with Found::Yes if it is the template's own definition.
// `*ambiguous`: another matches that is certainly neither more nor less specialized than it, [temp.spec.partial.match]/1.
// (Not with an element of a pack bound for an expansion around it: the pack may be the specialization's own, "tup<typename
// E<A, P>::type...>" in E<A, tup<P...>>, where E<A, P> is chosen for an element that is a tup.)
Found choose_spec(Sema* s, const TemplateInfo* ti, u32 parent, const TArg* args, u32 count, DeclKind kind, Match* chosen, bool* ambiguous, Why* why) {
    if (s->pack_subs.count == 0 || ti->first_spec == 0) return choose_spec_here(s, ti, parent, args, count, kind, chosen, ambiguous, why);
    PacksAside aside = packs_aside_begin(s);
    Found found = choose_spec_here(s, ti, parent, args, count, kind, chosen, ambiguous, why);
    packs_aside_end(s, aside);
    return found;
}

bool fail_inst(Sema* s, u32 inst, Why reason, Why* why) {
    Inst* in = &s->insts.data[inst];
    in->why = reason;
    in->flags = static_cast<u8>((in->flags & ~kInstBusy) | kInstChosen);
    *why = reason;
    return false;
}

// __make_integer_seq<S, T, N> is S<T, 0, ..., N-1>; __type_pack_element<I, Ts...> is Ts[I].
QualType builtin_template(Sema* s, u32 tmpl, const TArg* args, u32 count, u32 tok) {
    const u32* words = s->p->keywords->words;
    u32 name = s->p->decls.data[tmpl].name;
    Why unknown = args_why(s, args, count);
    if (unknown != Why::None) return type_unresolved(s, unknown, tok);
    if (name == words[kWord_make_integer_seq]) {
        if (count != 3 || args[0].kind != ArgKind::Template || args[1].kind != ArgKind::Type || args[2].kind != ArgKind::Value) {
            return type_unresolved(s, Why::Substitution, tok);
        }
        u64 n = args[2].value;
        if (n > 4096) return type_unresolved(s, Why::Constant, tok);
        Temp temp = temp_begin(&s->scratch);
        TArg* list = push_array_zero<TArg>(&s->scratch, n + 1);
        list[0] = type_arg(canonical(s, args[1].type));
        for (u64 i = 0; i < n; ++i) {
            list[i + 1].kind = ArgKind::Value;
            list[i + 1].type = canonical(s, args[1].type) & ~kQualMask;
            list[i + 1].value = i;
        }
        QualType result = apply_template(s, static_cast<u32>(args[0].value), static_cast<u32>(args[0].value >> 32), list, static_cast<u32>(n + 1), tok);
        temp_end(temp);
        return result;
    }
    if (name == words[kWord_type_pack_element]) {
        if (count < 1 || args[0].kind != ArgKind::Value || args[0].value + 1 >= count || args[args[0].value + 1].kind != ArgKind::Type) {
            return type_unresolved(s, Why::Substitution, tok);
        }
        return args[args[0].value + 1].type;
    }
    return type_unresolved(s, Why::Template, tok);
}

}  // namespace

// ---- deducing a function template's arguments from a call ------------------------------------

namespace {

// The base of class `cls` (first found, nearest first) that is a specialization of the class
// whose declaration is `decl`: its type, or 0 if it has none.
static QualType base_of_template(Sema* s, Entity cls, u32 decl) {
    Entity stack[64] = {};
    u32 count = 0;
    stack[count++] = cls;
    for (u32 next = 0; next < count; ++next) {
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        if (!class_pattern(s, stack[next].decl, stack[next].inst, &def, &env, &why)) continue;
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        if (!class_bases(s, def, env, &bases, &base_count, &why)) return 0;
        for (u32 i = 0; i < base_count; ++i) {
            if (bases[i].decl == decl) return type_record(s, bases[i].decl, bases[i].inst);
            if (count < 64) stack[count++] = Entity{bases[i].decl, bases[i].inst};
        }
    }
    return 0;
}

// One parameter type of the function against one argument of the call. What the language
// allows beyond an exact match is tried in turn: a reference or a pointer to a more qualified
// type than the argument's, and a specialization "TFoo<T>" for an argument derived from one.
// An argument's pointer type `from` with the qualifiers the pattern's pointee has added to its
// own pointee, "const B*" for "B*" given to "const Cs*... cs": a qualification conversion, as
// [temp.deduct.call]/4.2 allows, for an element of a pack deduced from several arguments.
static QualType with_pattern_pointee_quals(Sema* s, QualType pattern, QualType from) {
    const Type pt = type_of(s, canonical(s, pattern));
    const Type ft = type_of(s, from);
    if (pt.kind != TypeKind::Pointer || ft.kind != TypeKind::Pointer) return from;
    u32 more = qt_quals(canonical(s, pt.a));
    if (more == 0) return from;
    return type_pointer(s, canonical(s, ft.a) | more) | qt_quals(from);
}

// `from` with the qualifiers `pattern` has added, level by level through pointers, [conv.qual]:
// below a level that gains one, each level above must be const. 0 where that does not hold. (An array is no level: its qualifiers
// are its elements'. A function has none.)
static QualType with_pattern_quals(Sema* s, QualType from, QualType pattern, u32 depth) {
    const Type ft = canonical_type(s, from);
    const Type pt = canonical_type(s, pattern);
    u32 quals = qt_quals(canonical(s, pattern)) | qt_quals(canonical(s, from));
    if (ft.kind == TypeKind::Function) return canonical(s, from);
    if (depth <= 8 && ft.kind == TypeKind::Array && (pt.kind == TypeKind::Array || pt.kind == TypeKind::DependentArray)) {
        const QualType element = with_pattern_quals(s, add_quals(s, ft.a, quals), add_quals(s, pt.a, quals), depth + 1);
        return element != 0 ? type_array(s, element, ft.b, (ft.flags & kTypeIncomplete) != 0) : 0;
    }
    if (depth > 8 || ft.kind != TypeKind::Pointer || pt.kind != TypeKind::Pointer) return canonical(s, from) | quals;
    QualType inner = with_pattern_quals(s, ft.a, pt.a, depth + 1);
    if (inner == 0 || (inner != canonical(s, ft.a) && !(quals & kQualConst))) return 0;
    return type_pointer(s, inner) | quals;
}

// The array `from` with the qualifiers the elements of the array `pattern` have added to its own, through arrays of arrays, and with
// `more`.
static QualType elements_with_quals(Sema* s, QualType from, QualType pattern, u32 more, u32 depth) {
    const Type ft = type_of(s, canonical(s, from));
    const Type pt = type_of(s, canonical(s, pattern));
    more |= qt_quals(canonical(s, pattern));
    if (ft.kind != TypeKind::Array || (ft.flags & kTypeIncomplete) || depth > 16) return canonical(s, from) | (depth != 0 ? more : 0);
    // (An element of the pattern that is no array, "const T (&)[N]" given rows: T is the array of the elements without that.)
    if (pt.kind != TypeKind::Array && pt.kind != TypeKind::DependentArray) return canonical(s, from) | (depth != 0 ? more : 0);
    return type_array(s, elements_with_quals(s, ft.a, pt.a, more, depth + 1), ft.b, false);
}

// Whether a pack that has elements written for it, `written`, was deduced with others after those that are not the same again: clang 20
// compares the two where it tries each of several functions, "template <class... P> int h(void (*)(P...))" with "h<int>(f)" takes
// "void f(int, int)" of them and not "void f(int, char)".
static bool written_elements_differ(Deduction* d, const TArg* written) {
    bool differ = false;
    for (u32 i = 0; i < d->count && !differ; ++i) {
        if (written[i].kind != ArgKind::Pack || d->slots[i].kind != ArgKind::Pack) continue;
        const u32 n = pack_count(written[i]);
        const TArg* const elements = d->s->targs.data + pack_first(d->slots[i]);
        for (u32 k = n; k < 2 * n && k < pack_count(d->slots[i]) && !differ; ++k) differ = !args_equal(d->s, elements + k, 1, elements + k - n, 1);
    }
    return differ;
}

bool deduce_from_argument(Deduction* d, QualType param, const Expr& arg) {
    Sema* s = d->s;
    // ("&f" of function templates: the parameter is not deduced from it, [temp.deduct.call]/6.)
    const Type to = canonical_type(s, param);
    const Type meant = to.kind == TypeKind::LValueRef || to.kind == TypeKind::RValueRef ? canonical_type(s, to.a) : to;
    const bool of_function = meant.kind == TypeKind::Pointer || meant.kind == TypeKind::MemberPointer || meant.kind == TypeKind::Function;
    if (arg.address_set == kFunctionSet || (arg.address_count != 0 && of_function)) {
        // (Of functions: from the one that fits, or where several do nothing is deduced, [temp.deduct.call]/6.2. Each is asked with the
        // arguments written alone, whatever the call's other arguments say: "R (*)(T)" fits both "int g(int)" and "char g(char)".)
        const Type rt = canonical_type(s, param);
        const bool refers = (rt.kind == TypeKind::LValueRef || rt.kind == TypeKind::RValueRef) && canonical_type(s, rt.a).kind == TypeKind::Function;
        TArg before[kMaxParams];  // plain-data-ok: copied from the slots on the next line
        std::memcpy(static_cast<void*>(before), d->slots, sizeof(before));
        TArg alone[kMaxParams] = {};
        for (u32 i = 0; i < d->count && i < 64; ++i) {
            if ((d->written >> i) & 1) alone[i] = before[i];
        }
        const u64 written_packs = d->written_packs;
        const u32 list = arg.address_count != 0 ? static_cast<u32>(s->targs.data[arg.address_args - 1].value) : arg.address_inst;
        const u32 count = s->type_lists.data[list];
        u32 fits = 0;
        Expr fitting = {};
        // (A "T*" is no pointer to a function, nor is "T C::*" one to a member function: nothing is deduced from several for it.)
        const bool of_param =
            (meant.kind == TypeKind::Pointer || meant.kind == TypeKind::MemberPointer) && canonical_type(s, meant.a).kind == TypeKind::Param;
        if (count > 1 && arg.address_count == 0 && (of_param || meant.kind == TypeKind::Param)) return true;
        for (u32 i = 0; i < count; ++i) {
            const QualType pointer = s->type_lists.data[list + 1 + i];
            // (A reference to a function is to no non-static member.)
            if (refers && canonical_type(s, pointer).kind == TypeKind::MemberPointer) continue;
            Expr one = {};
            one.type = refers ? canonical_type(s, pointer).a : pointer;
            one.category = refers ? kLvalue : kPrvalue;
            std::memcpy(static_cast<void*>(d->slots), alone, sizeof(alone));
            if (deduce_from_argument(d, param, one) && !written_elements_differ(d, alone) && ++fits == 1) fitting = one;
            d->written_packs = written_packs;
        }
        std::memcpy(static_cast<void*>(d->slots), before, sizeof(before));
        if (fits == 1 && !deduce_from_argument(d, param, fitting) && arg.address_count == 0) return false;
        // (Of templates, "f<int>", another that is not told may be the one.)
        return fits != 0 || arg.address_count != 0;
    }
    if (arg.address_set != 0 && (arg.address_count == 0 || canonical_type(s, arg.type).kind == TypeKind::Builtin)) return true;
    QualType pattern = canonical(s, param);
    QualType from = canonical(s, arg.type);
    const Type pt = type_of(s, pattern);
    bool is_ref = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef;
    if (is_ref) {
        pattern = canonical(s, pt.a);
        const Type inner = type_of(s, pattern);
        // "T&&" with T the template's own: an lvalue argument makes T a reference to it.
        bool forwarding = pt.kind == TypeKind::RValueRef && inner.kind == TypeKind::Param && qt_quals(pattern) == 0 && slot_of(d, inner.a) >= 0 && !d->class_params;
        if (forwarding && arg.category == kLvalue) from = type_reference(s, from, false);
        // (A class template's "T&&" in a guide made from a constructor, given an lvalue: T is
        // deduced as the argument's type, and an rvalue reference to it does not bind to an
        // lvalue, "TOptional(*Found)" by "TOptional(OptionalType&&)".)
        if (d->class_params && pt.kind == TypeKind::RValueRef && inner.kind == TypeKind::Param && slot_of(d, inner.a) >= 0 && arg.category == kLvalue &&
            type_of(s, from).kind != TypeKind::Function) {
            return false;
        }
        // A reference to a more qualified type binds too.
        if (!forwarding) from |= qt_quals(pattern);
        // (To an array of more qualified elements, "const T (&)[N]", likewise: an array's
        // qualifiers are its elements'.)
        if (!forwarding && type_of(s, from).kind == TypeKind::Array) from = elements_with_quals(s, from, pattern, 0, 0);
    } else {
        // By value: an array or a function is a pointer, and qualifiers do not count.
        const Type ft = type_of(s, from);
        if (ft.kind == TypeKind::Array) from = type_pointer(s, ft.a);
        if (ft.kind == TypeKind::Function) from = type_pointer(s, from & ~kQualMask);
        from &= ~kQualMask;
        pattern &= ~kQualMask;
    }
    TArg saved[kMaxParams];  // plain-data-ok: copied from the slots on the next line
    std::memcpy(static_cast<void*>(saved), d->slots, sizeof(saved));
    const u64 written_packs = d->written_packs;
    if (deduce_type(d, pattern, from, 0)) return true;
    std::memcpy(static_cast<void*>(d->slots), saved, sizeof(saved));
    d->written_packs = written_packs;
    const Type ppt = type_of(s, pattern);
    const Type fpt = type_of(s, from);
    if (ppt.kind == TypeKind::Pointer && fpt.kind == TypeKind::Pointer) {
        // "const T*" from "int*", "const T* const*" from "int**" and "const T (*)[3]" from "int (*)[3]". (Not from a pointer to a
        // function, whose type takes no "const", CWG 1584.)
        const QualType pointee = with_pattern_quals(s, fpt.a, ppt.a, 0);
        if (pointee != 0 && deduce_type(d, pattern, type_pointer(s, pointee) | qt_quals(from), 0)) return true;
        std::memcpy(static_cast<void*>(d->slots), saved, sizeof(saved));
        d->written_packs = written_packs;
    }
    if (ppt.kind == TypeKind::MemberPointer && fpt.kind == TypeKind::MemberPointer && qt_quals(canonical(s, ppt.a)) != 0) {
        // "const E S::*" from "V C::*": likewise, a qualification added to the member's type, and
        // below its pointers where each level above is const, "const int* const S::*" from "int* C::*".
        QualType member = with_pattern_quals(s, fpt.a, ppt.a, 0);
        if (member != 0 && deduce_type(d, pattern, type_member_pointer(s, member, fpt.b) | qt_quals(from), 0)) return true;
        std::memcpy(static_cast<void*>(d->slots), saved, sizeof(saved));
        d->written_packs = written_packs;
    }
    // "void (T::*)()" from "&C::f" of a noexcept function: the function pointer conversion, to members too, [temp.deduct.call]/4.
    if (ppt.kind == TypeKind::MemberPointer && fpt.kind == TypeKind::MemberPointer) {
        const Type wanted = canonical_type(s, ppt.a);
        const Type given = canonical_type(s, fpt.a);
        if (wanted.kind == TypeKind::Function && given.kind == TypeKind::Function && !(wanted.flags & (kTypeNoexcept | kTypeNoexceptParam)) && (given.flags & kTypeNoexcept)) {
            return deduce_type(d, pattern, type_member_pointer(s, type_without_noexcept(s, canonical(s, fpt.a)), fpt.b) | qt_quals(from), 0);
        }
    }
    // (Through a pointer too: "const TArray<T, A>*" from a pointer to a class derived from a TArray.)
    bool pointers = ppt.kind == TypeKind::Pointer && fpt.kind == TypeKind::Pointer;
    const Type pct = pointers ? type_of(s, canonical(s, ppt.a)) : ppt;
    const Type fct = pointers ? type_of(s, canonical(s, fpt.a)) : fpt;
    if (pct.kind == TypeKind::Record && fct.kind == TypeKind::Record) {
        // A base of the argument's class that is a specialization of the parameter's template.
        u32 quals = pointers ? (qt_quals(canonical(s, fpt.a)) | qt_quals(canonical(s, ppt.a))) : qt_quals(from);
        // ("C<T>" with C a template template parameter: a base that is a specialization of any
        // class template.)
        bool any_template = pct.d != 0 && s->p->decls.data[s->insts.data[pct.d].tmpl].kind == DeclKind::TemplateTemplateParam;
        TArg first[kMaxParams];  // plain-data-ok: copied from the slots when a base gives a deduction
        bool found = false;
        u32 unmatched = 0;  // the bases that are specializations of that template and do not match
        d->other_base = 0;
        Entity first_base = {};
        Entity stack[64] = {};
        u32 count = 0;
        stack[count++] = Entity{fct.a, fct.d};
        for (u32 next = 0; next < count; ++next) {
            u32 def = 0;
            u32 env = 0;
            Why why = Why::None;
            if (!class_pattern(s, stack[next].decl, stack[next].inst, &def, &env, &why)) continue;
            const BaseSpec* bases = nullptr;
            u32 base_count = 0;
            if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
            for (u32 i = 0; i < base_count; ++i) {
                if (bases[i].decl == pct.a || (any_template && bases[i].inst != 0)) {
                    QualType base = type_record(s, bases[i].decl, bases[i].inst) | quals;
                    if (deduce_type(d, pattern, pointers ? type_pointer(s, base) | qt_quals(from) : base, 0)) {
                        // (Two bases that give different arguments: no deduction, [temp.deduct.call]/4.3.)
                        if (!found) {
                            std::memcpy(static_cast<void*>(first), d->slots, sizeof(first));
                            first_base = Entity{bases[i].decl, bases[i].inst};
                            found = true;
                        } else if (std::memcmp(first, d->slots, sizeof(first)) != 0) {
                            // (Of two that are bases of one another the more derived one is deduced from, [temp.deduct.call]/4.3, CWG 2303.)
                            bool is_base = false;
                            Why base_why = Why::None;
                            const Entity here = Entity{bases[i].decl, bases[i].inst};
                            if (is_base_of(s, here, first_base, &is_base, &base_why, 0) && is_base) {
                                // (the one kept is the more derived: nothing to change)
                            } else if (is_base_of(s, first_base, here, &is_base, &base_why, 0) && is_base) {
                                std::memcpy(static_cast<void*>(first), d->slots, sizeof(first));
                                first_base = here;
                            } else {
                                std::memcpy(static_cast<void*>(d->slots), saved, sizeof(saved));
                                d->written_packs = written_packs;
                                d->ambiguous_base = true;
                                return false;
                            }
                        }
                    } else {
                        ++unmatched;
                        d->other_base = bases[i].inst;
                    }
                    std::memcpy(static_cast<void*>(d->slots), saved, sizeof(saved));
                    d->written_packs = written_packs;
                }
                if (count < 64) stack[count++] = Entity{bases[i].decl, bases[i].inst};
            }
        }
        if (found) {
            std::memcpy(static_cast<void*>(d->slots), first, sizeof(first));
            return true;
        }
        if (unmatched != 1) d->other_base = 0;
    }
    return false;
}

// E of "std::initializer_list<E>", 0 for any other type.
static QualType initializer_list_element(Sema* s, QualType type) {
    const Type t = type_of(s, type);
    if (t.kind != TypeKind::Record || t.d == 0) return 0;
    const Parser* p = s->p;
    const Inst& li = s->insts.data[t.d];
    if (li.tmpl == 0 || li.arg_count != 1 || s->targs.data[li.first_arg].kind != ArgKind::Type) return 0;
    const Decl& ld = p->decls.data[li.tmpl];
    if (ld.name == 0 || ld.name >= kNameSpecial || !str_eq(ident_text(s, ld.name), str_lit("initializer_list"))) return 0;
    const Scope& lscope = p->scopes.data[ld.scope];
    const Decl& lns = p->decls.data[lscope.owner];
    if (lscope.kind != ScopeKind::Namespace || lscope.owner == 0 || lns.name == 0 || lns.name >= kNameSpecial || !str_eq(ident_text(s, lns.name), str_lit("std"))) return 0;
    return s->targs.data[li.first_arg].type;
}

// "std::initializer_list<E>" given a list of initializers that are not all of one type, as
// "{TEXT(\"bytes\"), TEXT(\"KiB\")}" (arrays of different bounds): E from each, as an argument
// by value, [temp.deduct.call]/1, each agreeing. False if any is not known or they disagree.
static bool deduce_from_list_elements(Deduction* d, QualType element_param, const Expr& list) {
    Sema* s = d->s;
    if (list.list_elems == 0 || list.list_count < 2) return false;
    for (u32 k = 0; k < list.list_count; ++k) {
        QualType held = s->type_lists.data[list.list_elems - 1 + k];
        if (held == 0) return false;
        Expr element = expr_of_declared(s, held, false);
        if (element.type == 0 || !deduce_from_argument(d, element_param, element)) return false;
    }
    return true;
}

// Whether the type of each initializer of `list` is known, and none is a list.
static bool list_elements_typed(Sema* s, const Expr& list) {
    if (list.list_elems == 0) return false;
    for (u32 k = 0; k < list.list_count; ++k) {
        const QualType held = s->type_lists.data[list.list_elems - 1 + k];
        if (held == 0 || is_unresolved(s, held)) return false;
    }
    return true;
}

// Whether element type `of` of a parameter, naming parameters to deduce, deduces nothing that takes an initializer of type `held`:
// "W<T>" or a row "T[2]" given a number or a pointer, "const T*" given a number or an object, and "W<T>" given an object of a class
// that is no W and has no bases ([temp.deduct.call]/4: no conversion is looked at).
static bool element_refuses(Sema* s, QualType of, QualType held) {
    const Type want = type_of(s, canonical(s, of));
    Type given = canonical_type(s, held);
    if (given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef) given = canonical_type(s, given.a);
    const bool number = given.kind == TypeKind::Builtin || given.kind == TypeKind::Enum;
    if (given.kind == TypeKind::Record && want.kind == TypeKind::Record && want.d != 0) {
        const u32 of_template = given.d != 0 ? s->insts.data[given.d].tmpl : 0;
        Why why = Why::None;
        const RecordLayout* layout = of_template != s->insts.data[want.d].tmpl ? layout_of(s, given.a, given.d, &why) : nullptr;
        return layout != nullptr && layout->base_count == 0 && layout->vbase_count == 0;
    }
    if (given.kind == TypeKind::Record) return want.kind == TypeKind::Pointer || want.kind == TypeKind::Array || want.kind == TypeKind::DependentArray;
    // (An array and a function are pointers here.)
    if (given.kind == TypeKind::Array || given.kind == TypeKind::Function) return want.kind != TypeKind::Param && want.kind != TypeKind::Pointer && want.kind != TypeKind::Unresolved;
    if (want.kind == TypeKind::Pointer) return number;
    if ((want.kind == TypeKind::Record && want.d != 0) || want.kind == TypeKind::Array || want.kind == TypeKind::DependentArray) return number || given.kind == TypeKind::Pointer;
    return false;
}

// What element type `of` deduces from an initializer of type `held` that is no list: 1 if it does, 0 if deduction fails, -1 if not told.
static int deduce_list_element(Deduction* d, QualType of, QualType held) {
    Sema* s = d->s;
    if (is_unresolved(s, held)) return -1;
    if (element_refuses(s, of, held)) return 0;
    const Type want = type_of(s, canonical(s, of));
    const int slot = want.kind == TypeKind::Param ? slot_of(d, want.a) : -1;
    const bool known = slot >= 0 && d->slots[slot].kind == ArgKind::Type && !is_unresolved(s, d->slots[slot].type);
    const Expr element = expr_of_declared(s, held, false);
    if (element.type != 0 && deduce_from_argument(d, of, element)) return 1;
    return known ? 0 : -1;
}

// The element type `of` of a std::initializer_list or an array, deduced from each initializer of `list` that is no list itself; one
// that is deduces nothing but for a list or an array ([temp.deduct.call]/1). 1 if that is done, 0 if deduction fails, -1 if not told.
static int deduce_list_elements(Deduction* d, QualType of, const Expr& list) {
    Sema* s = d->s;
    const Type want = type_of(s, canonical(s, of));
    const bool takes_lists = initializer_list_element(s, canonical(s, of)) != 0 || want.kind == TypeKind::Array || want.kind == TypeKind::DependentArray;
    if (list.list_count == 0) return 1;
    if (list.list_lists != 0 && !takes_lists) return 1;
    if (list.list_items != 0) {
        // (Each initializer is told, whatever the lists in them: a list in one deduces the element of the element.)
        if (!names_deducible(s, of, 0)) return -1;
        const QualType listed = initializer_list_element(s, canonical(s, of));
        const QualType inner = listed != 0 ? listed : takes_lists ? canonical(s, want.a) : 0;
        bool all = true;
        for (u32 i = 0; i < list.list_count; ++i) {
            const Expr one = s->list_items.data[list.list_items - 1 + i];
            if (one.is_list && (inner == 0 || one.list_count == 0)) continue;
            if (one.address_set != 0) {
                // (The name of several functions: from the one that fits, or nothing.)
                if (!deduce_from_argument(d, of, one)) return 0;
                continue;
            }
            const QualType held = one.is_list ? 0 : one.category != kPrvalue ? type_reference(s, canonical(s, one.type), one.category == kXvalue) : canonical(s, one.type);
            const int made = one.is_list ? deduce_list_elements(d, inner, one) : deduce_list_element(d, of, held);
            if (made == 0) return 0;
            if (one.is_list && want.kind == TypeKind::DependentArray && !deduce_bound(d, want.b, one.list_count)) return 0;
            all = all && made > 0;
        }
        return all ? 1 : -1;
    }
    if (list.list_lists != 0) {
        // (Lists in a list, "{{a, b}, {c, d}}" for "const T (&)[N][2]": of each what the inner element type deduces. "{}" says nothing.)
        if (list.list_elems != 0 || (list.list_count == 1 && list.list_nested == 1)) return 1;
        const QualType listed = initializer_list_element(s, canonical(s, of));
        const QualType inner = listed != 0 ? listed : canonical(s, want.a);
        if (list.list_row_count != list.list_count || !names_deducible(s, inner, 0)) return -1;
        bool all = true;
        for (u32 k = 0; k < u32{list.list_row_count} * list.list_row_size; ++k) {
            const int made = deduce_list_element(d, inner, s->type_lists.data[list.list_row_elems - 1 + k]);
            if (made == 0) return 0;
            all = all && made > 0;
        }
        if (want.kind == TypeKind::DependentArray && !deduce_bound(d, want.b, list.list_row_size)) return 0;
        return all ? 1 : -1;
    }
    const u32 types = list.list_elems != 0 ? list.list_elems : list.list_deep_elems;
    const bool uniform = types == 0 && list.list_uniform && list.type != 0 && !is_unresolved(s, list.type);
    if ((types == 0 && !uniform) || !names_deducible(s, of, 0)) return -1;
    bool told = true;
    for (u32 k = 0; k < (uniform ? 1u : u32{list.list_count}); ++k) {
        const QualType held = uniform ? list.type : s->type_lists.data[types - 1 + k];
        if (held == 0) {
            told = told && !takes_lists;
            continue;
        }
        const int made = deduce_list_element(d, of, held);
        if (made == 0) return 0;
        told = told && made > 0;
    }
    return told ? 1 : -1;
}

// The type each initializer of `list` has as an argument by value, where they are all of one. 0 if they are not, or that is not told.
static QualType element_of_list(Sema* s, const Expr& list) {
    if (list.list_count == 0 || (list.list_uniform ? list.type == 0 : list.list_elems == 0)) return 0;
    QualType all = 0;
    for (u32 i = 0; i < (list.list_uniform ? 1u : list.list_count); ++i) {
        QualType held = canonical(s, list.list_uniform ? list.type : s->type_lists.data[list.list_elems - 1 + i]);
        if (held == 0 || is_unresolved(s, held)) return 0;
        if (const Type given = type_of(s, held); given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef) held = canonical(s, given.a);
        const Type of = type_of(s, held);
        if (of.kind == TypeKind::Array) held = type_pointer(s, canonical(s, of.a) | qt_quals(held));
        held = of.kind == TypeKind::Function ? type_pointer(s, held & ~kQualMask) : held & ~kQualMask;
        if (all != 0 && held != all) return 0;
        all = held;
    }
    return all;
}

// The array that `list` is for an element of a pack of references to arrays, "int (&&...rows)[N]" of the pattern `row` "int[N]":
// of as many elements as there are initializers, of the type written or else of theirs. 0 if not told.
static QualType array_of_list(Sema* s, QualType row, const Expr& list) {
    const Type rt = type_of(s, row);
    const bool bounded = rt.kind == TypeKind::Array && !(rt.flags & kTypeIncomplete);
    if ((rt.kind != TypeKind::DependentArray && !bounded) || list.list_count == 0 || (bounded && list.list_count > rt.b)) return 0;
    QualType element = canonical(s, rt.a);
    if (is_unresolved(s, element)) {
        const QualType held = element_of_list(s, list);
        if (held == 0) return 0;
        element = held | qt_quals(element);
    }
    return type_array(s, element, bounded ? rt.b : list.list_count, false) | qt_quals(row);
}

// A reference to an array, "const T (&)[N]", given a list in braces: N from how many initializers there are, and T from
// them where they say it, [temp.deduct.call]/1. 1 if that is deduced, 0 if nothing is, -1 if the list does not fit.
static int deduce_array_from_list(Deduction* d, QualType param, const Expr& list, u32 written_count) {
    Sema* s = d->s;
    const Type ht = type_of(s, canonical(s, param));
    // (A list of initializers all of one type given to a reference to an array whose bound
    // is a parameter, "const T (&)[N]": T from them as from an array's elements, N from how
    // many there are, [temp.deduct.call]/1. "MakeStaticArray<E>({A, B, C})".)
    if ((ht.kind == TypeKind::LValueRef || ht.kind == TypeKind::RValueRef) && list.list_uniform && list.list_count != 0 && list.type != 0 &&
        !is_unresolved(s, list.type)) {
        QualType referred = canonical(s, ht.a);
        const Type rt = type_of(s, referred);
        const bool bounded = rt.kind == TypeKind::Array && !(rt.flags & kTypeIncomplete);  // ("const T (&)[3]": T alone)
        const TypeKind row = rt.kind == TypeKind::DependentArray || bounded ? canonical_type(s, rt.a).kind : TypeKind::None;
        const TypeKind given = canonical_type(s, list.type).kind;
        // (Rows, "const T (&)[N][M]", are not deduced from numbers, "{1, 2, 3}".)
        if ((row == TypeKind::Array || row == TypeKind::DependentArray) && given != TypeKind::Array) return -1;
        if (rt.kind == TypeKind::DependentArray || bounded) {
            // (Where the element is written out, "const fn_t (&)[N]", each initializer is
            // converted to it and only N comes from how many there are: not their own
            // type, which may be a function's.)
            QualType spelled = canonical(s, rt.a);
            const Type element_type = type_of(s, spelled);
            QualType held = canonical(s, list.type) & ~kQualMask;
            // (Each is an argument by value, unless the list is a class's whole initializer: an array or a function is a pointer, "{"a", "b"}" for "const T (&)[N]".)
            const Type held_type = type_of(s, held);
            if (element_type.kind == TypeKind::Param && !list.list_whole && held_type.kind == TypeKind::Array) held = type_pointer(s, canonical(s, held_type.a) | qt_quals(canonical(s, list.type)));
            if (element_type.kind == TypeKind::Param && !list.list_whole && held_type.kind == TypeKind::Function) held = type_pointer(s, held);
            QualType element = !is_unresolved(s, spelled) ? spelled : held | qt_quals(spelled);
            // (Where the element is a parameter already given a type, "f<wchar_t>({..})",
            // each initializer is converted to that type.)
            if (element_type.kind == TypeKind::Param) {
                int element_slot = slot_of(d, element_type.a);
                if (element_slot >= 0 && d->slots[element_slot].kind == ArgKind::Type) {
                    const QualType known = canonical(s, d->slots[element_slot].type) & ~kQualMask;
                    // (By an argument before this one, "f({1}, {'a'})": the two must agree.)
                    if (written_count == 0 && !list.list_whole && known != held) return -1;
                    element = known | qt_quals(spelled);
                }
            }
            QualType made = type_array(s, element, bounded ? rt.b : list.list_count, false) | qt_quals(referred);
            if (deduce_type(d, referred, made, 0)) return 1;
        }
    }
    // (Of no initializers, "{}" for "const T (&)[3]": nothing is deduced.)
    if ((ht.kind == TypeKind::LValueRef || ht.kind == TypeKind::RValueRef) && list.list_count == 0 && list.designated == 0) {
        const Type rt = type_of(s, canonical(s, ht.a));
        if (rt.kind == TypeKind::Array && !(rt.flags & kTypeIncomplete)) return 1;
    }
    if ((ht.kind == TypeKind::LValueRef || ht.kind == TypeKind::RValueRef) && !list.list_uniform && list.list_count != 0) {
        // (Of initializers that are lists themselves, to an array whose element is a
        // parameter written, "to_array<tuple<int, int>>({{1, 3}, {3, 5}})": N from how
        // many there are, each made an element as the call converts it.)
        QualType referred = canonical(s, ht.a);
        const Type rt = type_of(s, referred);
        const Type et = rt.kind == TypeKind::DependentArray ? type_of(s, canonical(s, rt.a)) : Type{};
        int slot = et.kind == TypeKind::Param ? slot_of(d, et.a) : -1;
        QualType known = slot >= 0 && d->slots[slot].kind == ArgKind::Type ? d->slots[slot].type : 0;
        // (Or that each initializer deduces alike, "{"ab", "cde"}".)
        if (slot >= 0 && d->slots[slot].kind == ArgKind::None && !list.list_whole) {
            if (deduce_from_list_elements(d, canonical(s, rt.a) & ~kQualMask, list) && d->slots[slot].kind == ArgKind::Type) known = d->slots[slot].type;
            else d->slots[slot] = TArg{};
        } else if (known != 0 && written_count == 0 && !list.list_whole && deduce_list_elements(d, canonical(s, rt.a) & ~kQualMask, list) == 0) {
            return -1;  // (one of another type than an argument before says)
        }
        // (Or one that names no parameter, "P (&&)[N]".)
        if (rt.kind == TypeKind::DependentArray && slot < 0 && !is_unresolved(s, rt.a) && et.kind != TypeKind::Param) known = rt.a;
        if (known != 0) {
            QualType element = (canonical(s, known) & ~kQualMask) | qt_quals(canonical(s, rt.a));
            QualType made = type_array(s, element, list.list_count, false) | qt_quals(referred);
            if (deduce_type(d, referred, made, 0)) return 1;
        }
    }
    if ((ht.kind == TypeKind::LValueRef || ht.kind == TypeKind::RValueRef) && list.list_lists != 0 && list.list_count != 0) {
        // (Lists in a list: to rows, "const T (&)[N][M]" given "{{1, 2}, {3, 4}}", T and M from the inner ones, which must
        // agree; to "const T (&)[N]", N alone: T is not deduced from a list.)
        const QualType referred = canonical(s, ht.a);
        const Type rt = type_of(s, referred);
        const bool bounded = rt.kind == TypeKind::Array && !(rt.flags & kTypeIncomplete);
        const QualType row = canonical(s, rt.a);
        const Type wt = rt.kind == TypeKind::DependentArray || bounded ? type_of(s, row) : Type{};
        if ((wt.kind == TypeKind::DependentArray || (wt.kind == TypeKind::Array && !(wt.flags & kTypeIncomplete))) && list.list_widest != 0) {
            const u32 shortest = list.list_lists - 1u;
            if (wt.kind == TypeKind::DependentArray && shortest != list.list_widest) return -1;
            const QualType spelled = canonical(s, wt.a);
            const Type of = type_of(s, spelled);
            const int slot = of.kind == TypeKind::Param ? slot_of(d, of.a) : -1;
            // (An array or a function is a pointer there, "{{"a", "b"}}": left to deduce_list_elements.)
            const TypeKind given = list.list_rows != 0 ? canonical_type(s, list.list_rows).kind : TypeKind::None;
            const bool by_pointer = given == TypeKind::Array || given == TypeKind::Function;
            QualType element = !is_unresolved(s, spelled) ? spelled : list.list_rows != 0 && !by_pointer ? (canonical(s, list.list_rows) & ~kQualMask) | qt_quals(spelled) : 0;
            if (slot >= 0 && d->slots[slot].kind == ArgKind::Type) element = (canonical(s, d->slots[slot].type) & ~kQualMask) | qt_quals(spelled);
            const QualType made_row = element == 0 ? 0 : type_array(s, element, wt.kind == TypeKind::Array ? wt.b : shortest, false) | qt_quals(row);
            const QualType made = element == 0 ? 0 : type_array(s, made_row, bounded ? rt.b : list.list_count, false) | qt_quals(referred);
            if (element != 0 && deduce_type(d, referred, made, 0)) return 1;
        }
        if (wt.kind == TypeKind::Param && slot_of(d, wt.a) >= 0) {
            if (rt.kind == TypeKind::DependentArray && !deduce_bound(d, rt.b, list.list_count)) return -1;
            return 1;
        }
    }
    return 0;
}

// The "requires" token of a clause after the declarator of function `fn`, or 0.
u32 trailing_requires(const Sema* s, u32 fn) {
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return 0;
    for (u32 tok = sx->decl_end, steps = 0; tok < s->p->toks.count && steps < 16; ++tok, ++steps) {
        const PpToken& t = tok_at(s, tok);
        if (t.kind == Tok::Semi || t.kind == Tok::LBrace || t.kind == Tok::Equal || t.kind == Tok::Colon) return 0;
        if (kw_of(t) == Kw::requires_) return tok;
    }
    return 0;
}

// The "requires" token of a clause between "template <...>" and the declaration of `decl`, or 0.
u32 leading_requires(const Sema* s, u32 decl) {
    // (None where no head is written, "void f(auto x)": its first parameter is one invented for an "auto". What stands before it
    // may be the end of another function, "requires (C) { ... }".)
    const u32 tmpl = s->p->decls.data[decl].parent;
    if (tmpl != 0 && s->p->decls.data[tmpl].kind == DeclKind::FunctionTemplate) {
        for (u32 c = s->p->decls.data[tmpl].first_child; c != 0; c = s->p->decls.data[c].next) {
            const Decl& cd = s->p->decls.data[c];
            if (!is_template_param(cd.kind)) continue;
            if (cd.name == 0 && kw_at(s, cd.tok) == Kw::auto_) return 0;
            break;
        }
    }
    u32 tok = s->p->decls.data[decl].tok;
    u32 first_seen = 0;
    u32 parens = 0;  // how deep in parentheses the walk back is
    for (u32 steps = 0; tok > 0 && steps < 512; ++steps) {
        if (const u32* clause = s->p->requires_ends.count != 0 ? s->p->requires_ends.find(tok) : nullptr; clause != nullptr) return *clause;
        --tok;
        if (tok_at(s, tok).kind == Tok::RBrace && within_requires(s, tok)) {
            if (!skip_braces_back(s, &tok)) return first_seen;
            continue;
        }
        if (passed_braced_initializer(s, &tok, &parens)) continue;
        const PpToken& t = tok_at(s, tok);
        // (An empty braced initializer in the clause, "requires (T{} + T{})": passed over.)
        if (t.kind == Tok::RBrace && tok >= 2 && tok_at(s, tok - 1).kind == Tok::LBrace && (tok_at(s, tok - 2).kind == Tok::Identifier || tok_at(s, tok - 2).kind == Tok::Greater)) {
            tok -= 2;
            continue;
        }
        if (t.kind == Tok::Semi || t.kind == Tok::LBrace || t.kind == Tok::RBrace) return first_seen;
        Kw k = kw_of(t);
        if (k == Kw::requires_) {
            // ("requires requires(T x) { ... }": the clause is at the first. A requires-expression
            // in parentheses, "requires (requires { ... })", has a keyword of its own inside the
            // clause: passed over, for the clause's.)
            u32 at = tok > 0 && kw_at(s, tok - 1) == Kw::requires_ ? tok - 1 : tok;
            if (s->p->requires_clauses.find(at) != nullptr) return at;
            // (After "=", "(" or an operator it begins an expression, "template <class T, bool B = requires { T{}; }>", and no clause.)
            const Tok before = at > 0 ? tok_at(s, at - 1).kind : Tok::None;
            const bool in_expression = before == Tok::Equal || before == Tok::LParen || before == Tok::AmpAmp || before == Tok::PipePipe || before == Tok::Exclaim || before == Tok::Comma;
            if (first_seen == 0 && !in_expression) first_seen = at;
            tok = at;
            continue;
        }
        // ("typename OL::template mapping<OE>" in the clause is no "template <...>" that begins it.)
        if (k == Kw::template_ && !(tok > 0 && tok_at(s, tok - 1).kind == Tok::ColonColon)) return first_seen;
    }
    return first_seen;
}

// The last token of the concept written before the "auto" at `tok`, "C auto" or "C<A> auto": 0 if none is.
static u32 auto_constraint_end(const Sema* s, u32 tok) {
    if (tok == 0) return 0;
    const PpToken& before = tok_at(s, tok - 1);
    const bool name = before.kind == Tok::Identifier && before.reserved == 0;
    return name || before.kind == Tok::Greater || before.kind == Tok::GreaterGreater ? tok - 1 : 0;
}

// Whether the constraint at `node` holds in `env`: 1, 0, or -1 if it is not evaluated. The operands of "&&" and "||" are
// constraints themselves, [temp.constr.normal]: "sizeof(T) > 2 || T::value" holds for a double, which has no value.
static int constraint_holds(Sema* s, u32 node, Env env, u32 depth) {
    const Node& n = s->p->nodes.data[node];
    if (depth < 64 && n.kind == NodeKind::Paren && n.first != 0) return constraint_holds(s, n.first, env, depth + 1);
    const Tok op = n.kind == NodeKind::Binary ? static_cast<Tok>(n.op) : Tok::None;
    const u32 right = n.first != 0 ? s->p->nodes.data[n.first].next : 0;
    if (depth < 64 && (op == Tok::AmpAmp || op == Tok::PipePipe) && right != 0) {
        const int decides = op == Tok::PipePipe ? 1 : 0;
        const int a = constraint_holds(s, n.first, env, depth + 1);
        if (a == decides) return a;
        const int b = constraint_holds(s, right, env, depth + 1);
        return b == decides || a >= 0 ? b : -1;
    }
    Value v = {};
    Why why = Why::None;
    if (!eval_truth_node(s, node, env, &v, &why)) {
        // (An expression that cannot be formed with these arguments, "T{} + T{}" of a class with no "operator+", is not satisfied.)
        if (why == Why::Substitution || unevaluated_invalid(s, node, env)) return 0;
        // (Nor one with a "decltype" that cannot, of a call with too many arguments.)
        ++s->judged_operands;
        const bool told = eval_truth_node(s, node, env, &v, &why);
        --s->judged_operands;
        if (!told) return why == Why::Substitution || value_refused(s, node, env, 0, 0) ? 0 : -1;
    }
    return v.bits != 0 ? 1 : 0;
}

// Whether the requires-clause at `tok` holds in `env`: 1, 0, or -1 if it is not evaluated (a
// requires-expression, a concept this does not follow). 1 if there is no clause.
int clause_holds(Sema* s, u32 tok, Env env) {
    if (tok == 0) return 1;
    const u32* node = s->p->requires_clauses.find(tok);
    return node == nullptr || *node == 0 ? -1 : constraint_holds(s, *node, env, 0);
}

// What was kept of constraints of `tmpl` that were not met is no longer so.
static void forget_unmet(Sema* s, u32 tmpl) {
    for (u32 i = 0; i < kUnmetKept; ++i) {
        if (s->unmet[i].tmpl == tmpl) s->unmet[i].tmpl = 0;
    }
}

// Keeps a constraint of `tmpl` found not met, for a note: its clause's expression `node`, or 0 and parameter `param`.
static void keep_unmet(Sema* s, u32 tmpl, u32 parent, u32 of, u32 node, u32 param, const TArg* args, u32 count) {
    if (count > 6) return;
    Unmet& u = s->unmet[s->unmet_next++ % kUnmetKept];
    u = {};
    u.tmpl = tmpl;
    u.parent = parent;
    u.of = of;
    u.node = node;
    u.param = param;
    u.count = count;
    for (u32 i = 0; i < count; ++i) u.args[i] = args[i];
}

// The same for the requires-clause at `tok`.
static void keep_unmet_clause(Sema* s, u32 tok, u32 tmpl, u32 parent, u32 of, const TArg* args, u32 count) {
    const u32* node = s->p->requires_clauses.find(tok);
    if (node != nullptr && *node != 0) keep_unmet(s, tmpl, parent, of, *node, 0, args, count);
}

// The token after the expression that starts at `first`: at what closes the brackets around it, or joins it to another.
static u32 atom_end(const Sema* s, u32 first) {
    const u32 count = s->p->toks.count;
    u32 depth = 0;
    u32 end = first;
    for (; end < count && end < first + 40; ++end) {
        const Tok kind = tok_at(s, end).kind;
        if (kind == Tok::LParen || kind == Tok::LSquare || kind == Tok::LBrace) ++depth;
        else if (kind == Tok::RParen || kind == Tok::RSquare || kind == Tok::RBrace) {
            if (depth == 0) break;
            --depth;
        } else if (depth == 0 && (kind == Tok::Semi || kind == Tok::AmpAmp || kind == Tok::PipePipe || kind == Tok::Arrow)) {
            break;
        }
    }
    return end;
}

// The part of the constraint at `node`, which does not hold in `env`, that is false: down through "&&", "||", concepts
// and requires-expressions.
static UnmetText false_part(Sema* s, u32 node, Env env, u32 depth) {
    const Node& n = s->p->nodes.data[node];
    if (depth < 32 && n.kind == NodeKind::Paren && n.first != 0) return false_part(s, n.first, env, depth + 1);
    const Tok op = n.kind == NodeKind::Binary ? static_cast<Tok>(n.op) : Tok::None;
    const u32 right = n.first != 0 ? s->p->nodes.data[n.first].next : 0;
    if (depth < 32 && (op == Tok::AmpAmp || op == Tok::PipePipe) && right != 0) {
        const bool second = op == Tok::AmpAmp && constraint_holds(s, n.first, env, 0) != 0;
        return false_part(s, second ? right : n.first, env, depth + 1);
    }
    const u32 concept_decl = n.kind == NodeKind::Name ? named_concept(s->p, n.ref) : 0;
    if (depth < 8 && concept_decl != 0 && tok_is(s, n.tok + 1, Tok::Less) && s->p->decls.data[concept_decl].init != 0) {
        Temp temp = temp_begin(&s->scratch);
        Array<TArg> args = {};
        args.init(&s->scratch, 8);
        Why why = Why::None;
        Env inner = {};
        if (read_template_args(s, n.tok + 1, env, &args, &why)) inner = Env{function_template_inst(s, concept_decl, 0, args.data, args.count), concept_decl};
        temp_end(temp);
        const u32 body = s->p->decls.data[concept_decl].init;
        if (inner.of != 0 && constraint_holds(s, body, inner, 0) == 0) return false_part(s, body, inner, depth + 1);
    }
    if (depth < 32 && n.kind == NodeKind::Requires) {
        for (u32 child = n.first; child != 0; child = s->p->nodes.data[child].next) {
            const Node r = s->p->nodes.data[child];
            if (r.kind != NodeKind::Requirement || !requirement_fails(s, child, env)) continue;
            if (r.op == 1) return UnmetText{r.tok, r.extra, UnmetPart::NoType};
            if (r.first == 0) break;
            if (r.op == 3) return false_part(s, r.first, env, depth + 1);
            const u32 first = first_token(s->p, r.first, 0);
            return UnmetText{first, atom_end(s, first), r.op == 2 ? UnmetPart::NotMet : UnmetPart::Invalid};
        }
    }
    const u32 first = first_token(s->p, node, 0);
    u32 end = 0;
    if (n.kind == NodeKind::Name) {
        end = n.tok + 1;
        if (tok_is(s, end, Tok::Less) && skip_template_args(s, end) != 0) end = skip_template_args(s, end);
    } else {
        end = atom_end(s, first);
    }
    return UnmetText{first, end, UnmetPart::False};
}

// The part of kept constraint `u` that is false, for a note.
static UnmetText explain_kept(Sema* s, const Unmet& u) {
    Temp temp = temp_begin(&s->scratch);
    TArg* args = push_array<TArg>(&s->scratch, u.count + 1);
    for (u32 i = 0; i < u.count; ++i) args[i] = u.args[i];
    u32 node = u.node;
    Env env = {};
    if (node != 0) {
        const u32 inst = temp_inst(s, u.tmpl, u.parent, args, u.count);
        s->insts.data[inst].pattern = u.of;
        env = Env{inst, u.of};
    } else {
        u32 params[64] = {};
        const u32 count = template_params(s, u.tmpl, params, 64);
        const u32 concept_decl = u.param < count && u.param < u.count ? param_concept(s, params[u.param]) : 0;
        if (concept_decl != 0 && s->p->decls.data[concept_decl].init != 0) {
            node = s->p->decls.data[concept_decl].init;
            env = Env{function_template_inst(s, concept_decl, 0, args + u.param, 1), concept_decl};
        }
    }
    UnmetText out = {};
    // (What is worked out for a note says nothing of its own.)
    ++s->report_muted;
    ++s->judged_operands;
    const bool fails = node != 0 && constraint_holds(s, node, env, 0) == 0;
    --s->judged_operands;
    if (fails) out = false_part(s, node, env, 0);
    --s->report_muted;
    temp_end(temp);
    return out;
}

}  // namespace

// The part that is false of the constraint of `tmpl` last found not met, none where none is kept.
UnmetText unmet_of(Sema* s, u32 tmpl) {
    for (u32 back = 1; back <= kUnmetKept; ++back) {
        const Unmet& u = s->unmet[(s->unmet_next - back) % kUnmetKept];
        if (u.tmpl == tmpl) return explain_kept(s, u);
    }
    return UnmetText{};
}

// The same for the class template last kept that goes by the name at `tok`.
UnmetText unmet_of_class_at(Sema* s, u32 tok) {
    const PpToken& name = tok_at(s, tok);
    for (u32 back = 1; name.kind == Tok::Identifier && back <= kUnmetKept; ++back) {
        const Unmet& u = s->unmet[(s->unmet_next - back) % kUnmetKept];
        if (u.tmpl != 0 && s->p->decls.data[u.tmpl].kind == DeclKind::ClassTemplate && s->p->decls.data[u.tmpl].name == name.ident) return explain_kept(s, u);
    }
    return UnmetText{};
}

namespace {

// Whether value parameter `param` is declared with a concept, "C auto V".
static bool is_constrained_value(const Sema* s, u32 param) {
    if (s->p->decls.data[param].kind != DeclKind::TemplateValueParam) return false;
    const DeclSyntax* sx = syntax_or_null(s, param);
    return sx != nullptr && sx->spec_end > sx->spec_first && kw_at(s, sx->spec_end - 1) == Kw::auto_ && auto_constraint_end(s, sx->spec_end - 1) != 0;
}

// The "auto" in the type of a parameter of a lambda, which stands for a template parameter of its own; 0 if it has none.
static u32 lambda_param_auto(const Sema* s, u32 param) {
    const DeclSyntax* sx = syntax_or_null(s, param);
    for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end; ++tok) {
        if (kw_at(s, tok) == Kw::auto_) return tok;
    }
    return 0;
}

// A type parameter written with a concept, "template <std::integral T>": the constraint is not
// evaluated. (Or a lambda's parameter, for its "auto".)
bool is_constrained_param(const Sema* s, u32 param) {
    const Decl& d = s->p->decls.data[param];
    if (d.kind == DeclKind::Param) return auto_constraint_end(s, lambda_param_auto(s, param)) != 0;
    if (d.kind != DeclKind::TemplateTypeParam) return is_constrained_value(s, param);
    u32 tok = d.tok;
    // (Invented for "auto" of an abbreviated function template: constrained where a concept is
    // written before it, "C auto x" or "same_as<int> auto x".)
    if (d.name == 0 && kw_at(s, tok) == Kw::auto_) return tok > 0 && auto_constraint_end(s, tok) != 0;
    // (A pack's declaration is at the token after its name: back to the name first.)
    for (u32 steps = 0; d.name != 0 && steps < 2 && tok > 0 && !(tok_at(s, tok).kind == Tok::Identifier && tok_at(s, tok).ident == d.name); ++steps) --tok;
    if (d.name != 0 && tok > 0) --tok;
    if (tok > 0 && tok_is(s, tok, Tok::Ellipsis)) --tok;
    Kw k = kw_at(s, tok);
    return k != Kw::class_ && k != Kw::typename_;
}

}  // namespace

// A value given to concept `decl` for its parameter at `i`, "D<1, X>" with X a char where the
// parameter is an int: converted to that type, [temp.arg.nontype], as the arguments before it
// give it ("template <auto T, decltype(T) U>"). Only between integral types.
void convert_concept_arg(Sema* s, u32 decl, u32 param, TArg* args, u32 i) {
    if (s->p->decls.data[param].kind != DeclKind::TemplateValueParam || args[i].kind != ArgKind::Value || args[i].reserved != 0) return;
    QualType type = value_param_type(s, decl, 0, param, args, i);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type& to = canonical_type(s, type);
    if (to.kind != TypeKind::Builtin || !builtin_is_integer(to.builtin)) return;
    TArg converted = {};
    if (convert_value(s, type, args[i], &converted)) args[i] = converted;
}

u32 param_constraint_word(const Sema* s, u32 param, u32* args, u32* args_end) {
    if (args != nullptr) *args = 0;
    if (args_end != nullptr) *args_end = 0;
    const bool value = is_constrained_value(s, param);
    if (!is_constrained_param(s, param)) return 0;
    const Decl& d = s->p->decls.data[param];
    u32 tok = d.tok;
    for (u32 steps = 0; d.name != 0 && steps < 2 && tok > 0 && !(tok_at(s, tok).kind == Tok::Identifier && tok_at(s, tok).ident == d.name); ++steps) --tok;
    if (tok > 0 && (d.name != 0 || kw_at(s, tok) == Kw::auto_)) --tok;
    if (tok > 0 && tok_is(s, tok, Tok::Ellipsis)) --tok;
    if (value) tok = syntax_or_null(s, param)->spec_end - 2;
    const bool of_lambda = d.kind == DeclKind::Param;
    if (of_lambda) tok = lambda_param_auto(s, param) - 1;
    // (A concept given arguments, "_No_throw_sentinel_for<_It> _Se": back over them to its name.)
    Tok last = tok_at(s, tok).kind;
    if (last == Tok::Greater || last == Tok::GreaterGreater) {
        u32 end = tok + 1;
        // (The last '>' of "template <C<A>>", where the parameter has no name, closes the head too.)
        const Tok after = tok_at(s, end).kind;
        int depth = d.name == 0 && !of_lambda && tok == d.tok && after != Tok::Comma && after != Tok::Equal && after != Tok::Ellipsis &&
                            angles_closed(tok_at(s, end)) == 0
                        ? -1
                        : 0;
        for (u32 steps = 0; tok > 0 && steps < 256; ++steps, --tok) {
            Tok k = tok_at(s, tok).kind;
            depth += static_cast<int>(angles_closed(tok_at(s, tok)));
            if (k == Tok::Less) depth -= 1;
            if (depth == 0) break;
        }
        if (depth != 0 || tok == 0) return ~0u;
        if (args != nullptr) *args = tok;
        if (args_end != nullptr) *args_end = end;
        --tok;
    }
    const PpToken& word = tok_at(s, tok);
    return word.kind == Tok::Identifier ? word.ident : ~0u;
}

int deduce_defaults(Sema* s, Deduction* d, u32 tmpl, u32 parent);

// Whether a parameter of type `param`, a std::initializer_list or a reference to an array of a type that is to be deduced, certainly
// deduces nothing from `list`: its initializers are of several types, or are more than the array has elements, [temp.deduct.call]/1.
bool list_refused(Sema* s, QualType param, const Expr& list) {
    QualType row = canonical(s, param);
    Type rt = type_of(s, row);
    if (rt.kind == TypeKind::LValueRef || rt.kind == TypeKind::RValueRef) rt = type_of(s, row = canonical(s, rt.a));
    const bool array = rt.kind == TypeKind::Array || rt.kind == TypeKind::DependentArray;
    const QualType element = array ? canonical(s, rt.a) : initializer_list_element(s, row & ~kQualMask);
    if (element == 0 || list.list_count == 0) return false;
    if (rt.kind == TypeKind::Array && !(rt.flags & kTypeIncomplete) && list.list_count > rt.b) return true;
    return type_of(s, canonical(s, element)).kind == TypeKind::Param && element_of_list(s, list) == 0 && list_elements_typed(s, list);
}

bool deduce_own_params(Sema* s, const u32* params, u32 count, QualType pattern, const Expr& arg, TArg* slots) {
    if (count == 0 || count > kMaxParams) return false;
    Deduction d = {};
    d.s = s;
    d.count = count;
    d.depth = param_depth(s, params[0]);
    for (u32 i = 0; i < count; ++i) {
        d.params[i] = params[i];
        d.slots[i] = slots[i];
    }
    bool ok = false;
    if (arg.is_list) {
        // (A list in braces: given to a reference to an array, "[]<int N>(int (&&row)[N]) {...}({1, 2})", or to a std::initializer_list.)
        QualType to = canonical(s, pattern);
        const Type reference = type_of(s, to);
        const bool refers = reference.kind == TypeKind::LValueRef || reference.kind == TypeKind::RValueRef;
        if (refers) to = canonical(s, reference.a);
        const QualType listed = refers ? array_of_list(s, to, arg) : 0;
        const QualType element = initializer_list_element(s, to & ~kQualMask);
        ok = listed != 0 ? deduce_type(&d, to, listed, 0) : element != 0 && arg.list_count != 0 && deduce_list_elements(&d, element, arg) > 0;
    } else {
        ok = deduce_from_argument(&d, pattern, arg);
    }
    if (!ok) return false;
    for (u32 i = 0; i < count; ++i) slots[i] = d.slots[i];
    return true;
}

// The specialization of class template `tmpl` that `type` is, or that it is derived from (only
// one): the class its copy makes, [over.match.class.deduct]. 0 if none.
QualType copied_specialization(Sema* s, u32 tmpl, QualType type) {
    {
        const Type only = canonical_type(s, type);
        if (only.kind == TypeKind::Record && only.d != 0 && s->insts.data[only.d].tmpl != 0 && template_key(s, s->insts.data[only.d].tmpl) == template_key(s, tmpl)) return canonical(s, type) & ~kQualMask;
        // (Or of a class derived from one specialization of it, "TRange(GetViewRange())" of an
        // FAnimatedRange: the copy's guide takes it as that base, [over.match.class.deduct].)
        if (only.kind == TypeKind::Record) {
            Entity stack[32] = {};
            u32 count = 0;
            stack[count++] = Entity{only.a, only.d};
            QualType found = 0;
            bool several = false;
            for (u32 steps = 0; count != 0 && steps < 64; ++steps) {
                Entity at = stack[--count];
                const BaseSpec* bases = nullptr;
                u32 base_count = 0;
                Why why = Why::None;
                // (The class's definition, where the type names a declaration before it.)
                u32 def = 0;
                u32 env = 0;
                if (!class_pattern(s, at.decl, at.inst, &def, &env, &why)) break;
                if (!class_bases(s, def, env, &bases, &base_count, &why)) break;
                for (u32 i = 0; i < base_count; ++i) {
                    if (bases[i].decl == 0) continue;  // (a lambda's closure: no template's instance)
                    u32 inst = bases[i].inst;
                    if (inst != 0 && s->insts.data[inst].tmpl != 0 && template_key(s, s->insts.data[inst].tmpl) == template_key(s, tmpl)) {
                        QualType base = canonical(s, type_record(s, bases[i].decl, inst)) & ~kQualMask;
                        if (found != 0 && found != base) several = true;
                        found = base;
                    } else if (count < 32) {
                        stack[count++] = Entity{bases[i].decl, inst};
                    }
                }
            }
            if (found != 0 && !several) return found;
        }
    }
    return 0;
}

// Of two constructors' guides both taking the arguments, whether the first is the more
// specialized over its first `argc` parameters, [temp.func.order]: a parameter that is a
// class's parameter itself ("LockType&", "const T&") takes what any other form takes, so the
// other form ("LockType*") is the more specialized there. 1 if `a` is, -1 if `b` is, else 0.
// Of two parameters, which is the more specialized: -1 if `x`, 1 if `y`, 0 if neither is
// seen to be. A bare template parameter is less so than anything else, and of two that are one
// below a pointer, the less cv-qualified is ("O*" beside "const O*"). Specializations of one
// class template compare by their arguments, where a parameter's qualifiers count:
// "initializer_list<pair<const K, V>>" is more specialized than "initializer_list<pair<K, V>>".
static int param_order_below(Sema* s, QualType x, QualType y, u32 depth);

static int param_order(Sema* s, QualType x, QualType y) {
    x = canonical(s, x);
    y = canonical(s, y);
    const Type xr = type_of(s, x);
    if (xr.kind == TypeKind::LValueRef || xr.kind == TypeKind::RValueRef) x = canonical(s, xr.a);
    const Type yr = type_of(s, y);
    if (yr.kind == TypeKind::LValueRef || yr.kind == TypeKind::RValueRef) y = canonical(s, yr.a);
    // (Two references to a template parameter: the lvalue reference is the more specialized, else the one more
    // qualified, [temp.deduct.partial]/9, "const T&" over "T&".)
    const bool x_ref = xr.kind == TypeKind::LValueRef || xr.kind == TypeKind::RValueRef;
    const bool y_ref = yr.kind == TypeKind::LValueRef || yr.kind == TypeKind::RValueRef;
    if (x_ref && y_ref && type_of(s, x).kind == TypeKind::Param && type_of(s, y).kind == TypeKind::Param) {
        if (xr.kind != yr.kind) return xr.kind == TypeKind::LValueRef ? -1 : 1;
        const u32 xq = qt_quals(x);
        const u32 yq = qt_quals(y);
        if (xq != yq) return (xq & yq) == yq ? -1 : (xq & yq) == xq ? 1 : 0;
    }
    return param_order_below(s, x, y, 0);
}

static int param_order_below(Sema* s, QualType x, QualType y, u32 depth) {
    for (; depth < 8; ++depth) {
        const Type xt = type_of(s, x);
        const Type yt = type_of(s, y);
        bool x_bare = xt.kind == TypeKind::Param;
        bool y_bare = yt.kind == TypeKind::Param;
        if (x_bare && !y_bare) return 1;
        if (y_bare && !x_bare) return -1;
        if (x_bare && y_bare) {
            if (depth == 0) return 0;
            u32 xq = qt_quals(x);
            u32 yq = qt_quals(y);
            if (xq == yq) return 0;
            if ((xq & yq) == yq) return -1;
            if ((xq & yq) == xq) return 1;
            return 0;
        }
        if (xt.kind == TypeKind::Record && yt.kind == TypeKind::Record && xt.d != 0 && yt.d != 0 && xt.d != yt.d) {
            const Inst& xi = s->insts.data[xt.d];
            const Inst& yi = s->insts.data[yt.d];
            if (xi.tmpl == 0 || yi.tmpl == 0 || template_key(s, xi.tmpl) != template_key(s, yi.tmpl) || xi.arg_count != yi.arg_count) return 0;
            int order = 0;
            for (u32 i = 0; i < xi.arg_count; ++i) {
                const TArg xa = s->targs.data[xi.first_arg + i];
                const TArg ya = s->targs.data[yi.first_arg + i];
                if (xa.kind != ArgKind::Type || ya.kind != ArgKind::Type) {
                    if (xa.kind != ya.kind || xa.value != ya.value || xa.type != ya.type) return 0;
                    continue;
                }
                int one = param_order_below(s, canonical(s, xa.type), canonical(s, ya.type), depth + 1);
                if (one != 0 && order != 0 && one != order) return 0;
                if (one != 0) order = one;
            }
            return order;
        }
        if (xt.kind != TypeKind::Pointer || yt.kind != TypeKind::Pointer) return 0;
        x = canonical(s, xt.a);
        y = canonical(s, yt.a);
    }
    return 0;
}

// The parameter of function type `f` that argument `i` meets: a trailing pack's pattern for each
// argument from it on. 0 past the end. `in_pack` says whether it was the pack's.
static QualType param_for_arg(Sema* s, Type f, u32 i, bool* in_pack) {
    *in_pack = false;
    if (f.c == 0) return 0;
    QualType last = s->type_lists.data[f.b + f.c - 1];
    const Type lt = canonical_type(s, last);
    bool pack = lt.kind == TypeKind::PackExpansion;
    if (pack && i >= f.c - 1) {
        *in_pack = true;
        return lt.a;
    }
    return i < f.c ? s->type_lists.data[f.b + i] : 0;
}

// A parameter's type as deduction meets it: what a reference refers to, unqualified.
static QualType deduced_form(Sema* s, QualType t) {
    t = canonical(s, t);
    const Type tr = type_of(s, t);
    if (tr.kind == TypeKind::LValueRef || tr.kind == TypeKind::RValueRef) t = canonical(s, tr.a);
    return t & ~kQualMask;
}

// Whether, over the first `argc` arguments, each bare template parameter of `general` is met by
// one type of `special`'s: "(I, I)" from "(const E*, const A&)" is not.
static bool deduced_alike(Sema* s, Type general, Type special, u32 argc) {
    for (u32 i = 0; i < argc; ++i) {
        bool in = false;
        bool special_in = false;
        QualType yi = param_for_arg(s, general, i, &in);
        QualType xi = param_for_arg(s, special, i, &special_in);
        if (yi == 0 || xi == 0) break;
        if (in) continue;  // (a pack's pattern takes each element on its own)
        yi = deduced_form(s, yi);
        if (type_of(s, yi).kind != TypeKind::Param) continue;
        for (u32 j = i + 1; j < argc; ++j) {
            QualType yj = param_for_arg(s, general, j, &in);
            QualType xj = param_for_arg(s, special, j, &special_in);
            if (yj == 0 || xj == 0 || in) break;
            if (deduced_form(s, yj) == yi && deduced_form(s, xj) != deduced_form(s, xi)) return false;
        }
    }
    return true;
}

static int guide_order(Sema* s, Type a, Type b, u32 argc) {
    bool a_better = false;
    bool b_better = false;
    bool a_packed = false;
    bool b_packed = false;
    for (u32 i = 0; i < argc; ++i) {
        bool a_in = false;
        bool b_in = false;
        QualType x = param_for_arg(s, a, i, &a_in);
        QualType y = param_for_arg(s, b, i, &b_in);
        if (x == 0 || y == 0) break;
        a_packed = a_packed || a_in;
        b_packed = b_packed || b_in;
        int order = param_order(s, x, y);
        if (order < 0) a_better = true;
        if (order > 0) b_better = true;
    }
    // (One is more specialized only if the other's parameters are deduced from its own with one
    // type for each template parameter: "(const E*, const A&)" is not more specialized than
    // "(I, I)", whose I would be both "const E*" and "A".)
    if (a_better && !deduced_alike(s, b, a, argc)) a_better = false;
    if (b_better && !deduced_alike(s, a, b, argc)) b_better = false;
    // (Alike so far: one whose arguments all met parameters of their own over one that took some
    // into a pack, [temp.deduct.partial]/11, "Lock(adopt_t, Ms&...)" over "Lock(Ms&...)" for
    // "Lock(adopt)".)
    if (a_better == b_better && a_packed != b_packed) return a_packed ? -1 : 1;
    if (a_better == b_better) return 0;
    return a_better ? 1 : -1;
}

// Parameter type `param` as deduction from `arg` makes it where it is still a member template's own parameter, "T",
// "T&", "const T&" or "T&&": the argument's type so referred to. `param` itself where it is resolved; 0 where it is
// unresolved some other way.
static QualType as_deduced(Sema* s, QualType param, const Expr& arg) {
    if (!is_unresolved(s, param)) return param;
    const Type pt = canonical_type(s, param);
    const bool ref = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef;
    const QualType bare = ref ? canonical(s, pt.a) : canonical(s, param);
    if (type_of(s, bare).kind != TypeKind::Param || arg.type == 0 || is_unresolved(s, arg.type) || arg.is_list) return 0;
    QualType from = canonical(s, arg.type);
    if (!ref) {
        const Type at = type_of(s, from);
        if (at.kind == TypeKind::Array) from = type_pointer(s, at.a);
        if (at.kind == TypeKind::Function) from = type_pointer(s, from);
        return from & ~kQualMask;
    }
    return type_reference(s, from | qt_quals(bare), pt.kind == TypeKind::RValueRef && arg.category != kLvalue);
}

// Of two guides with their parameters deduced, which takes the arguments by better conversions, [over.match.best]/2.1: 1 if `a` does
// ("span(array<T, N>&)" before "span(const array<T, N>&)" for an array that is not const; "G(T)" before "G(char)" for a double), -1 if
// `b` does, else 0.
static int binding_order(Sema* s, const Type& a, const Type& b, const Expr* args, u32 argc) {
    bool a_better = false;
    bool b_better = false;
    const bool a_any = (a.flags & kTypeVariadic) != 0;
    const bool b_any = (b.flags & kTypeVariadic) != 0;
    for (u32 i = 0; i < argc; ++i) {
        // (An argument that only "..." takes is taken by the worst conversion of all, [over.ics.rank]/2.1.)
        const bool a_ellipsis = i >= a.c && a_any;
        const bool b_ellipsis = i >= b.c && b_any;
        if (a_ellipsis || b_ellipsis) {
            a_better = a_better || (!a_ellipsis && i < a.c);
            b_better = b_better || (!b_ellipsis && i < b.c);
            continue;
        }
        if (i >= a.c || i >= b.c) break;
        const QualType x = as_deduced(s, s->type_lists.data[a.b + i], args[i]);
        const QualType y = as_deduced(s, s->type_lists.data[b.b + i], args[i]);
        if (x == 0 || y == 0) return 0;
        const int order = expr_conversion_order(s, args[i], x, y);
        a_better = a_better || order > 0;
        b_better = b_better || order < 0;
    }
    if (a_better == b_better) return 0;
    return a_better ? 1 : -1;
}

// The template parameter that type `type` is, with any pointers, a reference and qualifiers around it; 0 if it is
// anything else.
static u32 plain_parameter_of(Sema* s, QualType type) {
    Type t = canonical_type(s, type);
    for (u32 steps = 0; steps < 32 && (t.kind == TypeKind::Pointer || t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef); ++steps) t = canonical_type(s, t.a);
    return t.kind == TypeKind::Param ? t.a : 0;
}

// Whether every parameter type of function type `ft` is a template parameter or builtin type with any pointers, a
// reference and qualifiers around it, and `ft` takes no other arguments.
static bool takes_only_plain_types(Sema* s, const Type& ft) {
    if (ft.flags & kTypeVariadic) return false;
    for (u32 i = 0; i < ft.c; ++i) {
        Type t = canonical_type(s, s->type_lists.data[ft.b + i]);
        for (u32 steps = 0; steps < 32 && (t.kind == TypeKind::Pointer || t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef); ++steps) t = canonical_type(s, t.a);
        if (t.kind != TypeKind::Param && t.kind != TypeKind::Builtin) return false;
    }
    return true;
}

// Whether constructor template `tmpl`, of function type `ft` as written, has a parameter no argument can tell: neither
// a pack nor given a default, and none of its function's parameter types, all plain ones, names it.
static bool has_untold_parameter(Sema* s, u32 tmpl, const Type& ft) {
    if (!takes_only_plain_types(s, ft)) return false;
    Deduction own = {};
    deduction_begin(s, &own, tmpl);
    for (u32 i = 0; i < own.count; ++i) {
        const Decl& pd = s->p->decls.data[own.params[i]];
        const DeclSyntax* sx = syntax_or_null(s, own.params[i]);
        const bool given = pd.init != 0 || (pd.flags & kDeclPack) || (pd.kind != DeclKind::TemplateValueParam && sx != nullptr && sx->spec_first != 0);
        bool told = false;
        for (u32 k = 0; k < ft.c && !told; ++k) told = plain_parameter_of(s, s->type_lists.data[ft.b + k]) == own.params[i];
        if (!given && !told) return true;
    }
    return false;
}

// Whether deduction guide `guide` says "explicit". (Not "explicit(condition)", which is not followed here.)
static bool says_explicit(Sema* s, u32 guide) {
    const DeclSyntax* sx = syntax_or_null(s, guide);
    for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end; ++tok) {
        if (kw_at(s, tok) == Kw::explicit_) return !tok_is(s, tok + 1, Tok::LParen);
    }
    return false;
}

static QualType deduce_alias_arguments(Sema* s, u32 alias, u32 parent, const Expr* args, u32 argc, u32 tok, u32 guides_before);

// Whether a deduction guide is written for class template `tmpl`, before token `before` where that is not 0: then its members, if it is an
// aggregate, are none, [over.match.class.deduct]/1.
static bool has_written_guide(Sema* s, u32 tmpl, u32 before) {
    const Parser* p = s->p;
    const Decl& td = p->decls.data[tmpl];
    const u32* latest = p->names.find((u64{td.scope} << 32) | kNameDeductionGuide);
    for (u32 g = latest != nullptr ? *latest : 0, steps = 0; g != 0 && steps < 4096; g = p->decls.data[g].prev_named, ++steps) {
        const Decl& gd = p->decls.data[g];
        if (gd.target == td.name && gd.scope == td.scope && (before == 0 || gd.tok <= before)) return true;
    }
    return false;
}

// The function that function template `tmpl` declares.
static u32 template_function(const Parser* p, u32 tmpl) {
    u32 fn = 0;
    for (u32 c = p->decls.data[tmpl].first_child; c != 0 && fn == 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Function) fn = c;
    }
    return fn;
}

// What a deduction guide written for class template `tmpl` makes of `arg`, an object of a specialization of it, where the guide takes
// just those, "A(A<T>) -> A<A<T>>": it is chosen over the copy, [over.match.best]/2.10. 0 where no guide does.
// (One that takes any type, "A(T) -> A<T>", is less specialized than the copy.)
static QualType guided_by_own_class(Sema* s, u32 tmpl, u32 parent, const Expr& arg, u32 before) {
    const Parser* p = s->p;
    const Decl& td = p->decls.data[tmpl];
    const u32* latest = p->names.find((u64{td.scope} << 32) | kNameDeductionGuide);
    for (u32 g = latest != nullptr ? *latest : 0, steps = 0; g != 0 && steps < 4096; g = p->decls.data[g].prev_named, ++steps) {
        const Decl& gd = p->decls.data[g];
        if (gd.target != td.name || gd.scope != td.scope || (before != 0 && gd.tok > before)) continue;
        const bool is_template = gd.kind == DeclKind::FunctionTemplate;
        const u32 fn = is_template ? template_function(p, g) : gd.kind == DeclKind::Function ? g : 0;
        const QualType written = fn != 0 ? decl_type_written(s, fn) : 0;
        const Type wt = written != 0 ? canonical_type(s, written) : Type{};
        if (wt.kind != TypeKind::Function || wt.c == 0 || (wt.c != 1 && !is_template) || (s->deducing_copy && says_explicit(s, fn))) continue;
        Type taken = canonical_type(s, s->type_lists.data[wt.b]);
        if (taken.kind == TypeKind::LValueRef || taken.kind == TypeKind::RValueRef) taken = canonical_type(s, taken.a);
        if (taken.kind != TypeKind::Record || taken.d == 0 || s->insts.data[taken.d].tmpl != tmpl) continue;
        u32 inst = parent;
        if (is_template && deduce_call(s, g, parent, nullptr, 0, &arg, 1, &inst) <= 0) continue;
        const QualType type = decl_type(s, fn, inst);
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || canonical_type(s, ft.a).kind != TypeKind::Record || expr_converts(s, arg, s->type_lists.data[ft.b]) == 0) continue;
        return canonical(s, ft.a) & ~kQualMask;
    }
    return 0;
}

// A deduction guide of a class template that takes the arguments: one written for it, or one a constructor of it makes.
struct ClassGuide {
    QualType made;     // the class it makes
    QualType written;  // its function type as written
    QualType bound;    // and with its parameters deduced; 0 where not known
    u32 fn;            // the function: the guide or the constructor
    u32 tmpl;          // its template, or 0
    bool constructor;
};
UC_ASSERT_PLAIN_DATA(ClassGuide);

namespace {
bool type_deducible_from(Sema* s, u32 general, QualType general_type, QualType special_type, u32 argc, bool swap, u32 first = 0, u32 beside = 0);
int type_reference_order(Sema* s, QualType a, QualType b, u32 argc, bool swap, u32 first = 0, u32 a_tmpl = 0, u32 b_tmpl = 0);
}  // namespace
static int class_guide_constraint_order(Sema* s, const ClassGuide& a, const ClassGuide& b, u32 params);

// Whether function type `type`, as written, has a pack for its last parameter. One that has is no "initializer-list constructor", whose
// other parameters all have defaults, [dcl.init.list]/2: a class's whole initializer is not given to it as one list.
static bool ends_in_pack(Sema* s, QualType type) {
    const Type t = canonical_type(s, type);
    return t.kind == TypeKind::Function && t.c != 0 && canonical_type(s, s->type_lists.data[t.b + t.c - 1]).kind == TypeKind::PackExpansion;
}

// The guides written for class template `tmpl` (a member of instance `parent`) that take the arguments, added to `out`. False where
// that is not known of one.
static bool written_guides(Sema* s, u32 tmpl, u32 parent, const Expr* args, u32 argc, u32 guides_before, bool converting_only, Array<ClassGuide>* out) {
    const Parser* p = s->p;
    const Decl& td = p->decls.data[tmpl];
    const u32* latest = p->names.find((u64{td.scope} << 32) | kNameDeductionGuide);
    // (The guides of every class template in the namespace are in one list: only this one's
    // count, std::forward_list's beyond the queue's and the rest a later header declares.)
    for (u32 g = latest != nullptr ? *latest : 0, count = 0, steps = 0; g != 0 && count < 64 && steps < 4096; g = p->decls.data[g].prev_named, ++steps) {
        const Decl& gd = p->decls.data[g];
        if ((guides_before != 0 && gd.tok > guides_before) || gd.target != td.name || gd.scope != td.scope) continue;
        ++count;
        if (gd.kind != DeclKind::Function && gd.kind != DeclKind::FunctionTemplate) continue;
        const bool is_template = gd.kind == DeclKind::FunctionTemplate;
        u32 inst = parent;
        if (is_template) {
            inst = 0;
            const int deduced = deduce_call(s, g, parent, nullptr, 0, args, argc, &inst);
            if (deduced < 0) return false;
            if (deduced == 0) continue;
        }
        const u32 fn = is_template ? template_function(p, g) : g;
        if (converting_only && fn != 0 && says_explicit(s, fn)) continue;
        const QualType type = fn != 0 ? decl_type(s, fn, inst) : 0;
        const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (ft.kind != TypeKind::Function || canonical_type(s, ft.a).kind != TypeKind::Record) return false;
        // (A guide whose arguments do not convert to its parameters does not take them:
        // "tuple(allocator_arg_t, Alloc, Types...)" given an int first. Nor one with too few:
        // "scoped_lock(typename Tag::allow...)", whose pack is told by nothing, so of no element.)
        // (Nor does "..." take a class's whole initializer, "S s{x};" taken first as a list.)
        bool converts = argc == ft.c || (is_template && argc < ft.c) || (argc > ft.c && (ft.flags & kTypeVariadic) != 0 && !(argc == 1 && args[0].list_whole));
        for (u32 i = 0; i < argc && i < ft.c && converts; ++i) {
            if (args[i].type == 0 && !is_template) return false;
            const QualType param = s->type_lists.data[ft.b + i];
            converts = expr_converts(s, args[i], param) != 0;
            // (The whole initializer, "S s{x};" taken first as a list: only for a std::initializer_list,
            // [over.match.list].)
            if (converts && args[i].list_whole) {
                const Type pt = canonical_type(s, param);
                converts = initializer_list_element(s, pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef ? canonical(s, pt.a) : canonical(s, param)) != 0;
            }
        }
        if (!converts || (argc != 0 && args[0].list_whole && is_template && ends_in_pack(s, decl_type_written(s, fn)))) continue;
        ClassGuide guide = {};
        guide.made = canonical(s, ft.a) & ~kQualMask;
        guide.written = is_template ? decl_type_written(s, fn) : type;
        guide.bound = type;
        guide.fn = fn;
        guide.tmpl = is_template ? g : 0;
        out->push(guide);
    }
    return true;
}

// Which of two guides that take the arguments is the better, [over.match.best]: 1 for `a`, -1 for `b`, 0 where neither is. `params` is
// the declaration of the class template whose parameters its constructors are written with.
static int class_guide_order(Sema* s, const ClassGuide& a, const ClassGuide& b, u32 params, const Expr* args, u32 argc) {
    // (How the arguments bind comes first: "S(T)" is better than a guide "S(const T*)" for an int*.)
    if (a.bound != 0 && b.bound != 0) {
        const int binds = binding_order(s, canonical_type(s, a.bound), canonical_type(s, b.bound), args, argc);
        if (binds != 0) return binds;
    }
    // (Then one that is no template, "G(char, int) -> G<int>". A constructor's always is one.)
    const bool a_plain = !a.constructor && a.tmpl == 0;
    const bool b_plain = !b.constructor && b.tmpl == 0;
    if (a_plain || b_plain) return a_plain == b_plain ? 0 : a_plain ? 1 : -1;
    // (Then the more specialized: "M(initializer_list<value_type>)", of "pair<const K, V>", over
    // "M(initializer_list<pair<K, V>>) -> M<K, V>".)
    if (a.written != 0 && b.written != 0) {
        const bool a_from_b = type_deducible_from(s, a.constructor ? params : a.tmpl, a.written, b.written, argc, false, 0, a.constructor ? a.tmpl : 0);
        const bool b_from_a = type_deducible_from(s, b.constructor ? params : b.tmpl, b.written, a.written, argc, false, 0, b.constructor ? b.tmpl : 0);
        if (a_from_b != b_from_a) return b_from_a ? 1 : -1;
        const int refers = a_from_b ? type_reference_order(s, a.written, b.written, argc, false) : 0;
        if (refers == 1 || refers == -1) return -refers;
        const Type at = canonical_type(s, a.written);
        const Type bt = canonical_type(s, b.written);
        const bool a_packs = at.c != 0 && canonical_type(s, s->type_lists.data[at.b + at.c - 1]).kind == TypeKind::PackExpansion;
        const bool b_packs = bt.c != 0 && canonical_type(s, s->type_lists.data[bt.b + bt.c - 1]).kind == TypeKind::PackExpansion;
        // (A pack that the other has no parameter for: "S(T)" is better than "S(const V&, X...)", and "S(T, int = 4)" is not.)
        if (a_from_b && refers == 0 && a_packs != b_packs && (b_packs ? at.c < bt.c : bt.c < at.c)) return b_packs ? 1 : -1;
        // (And the more constrained of two alike.)
        if (const int constrained = a_from_b && refers == 0 ? class_guide_constraint_order(s, a, b, params) : 0; constrained != 0) return -constrained;
    }
    // (Then one that is written, over a constructor's.)
    if (a.constructor != b.constructor) return b.constructor ? 1 : -1;
    // (And of two constructors', that of the one that is no template.)
    if (a.constructor && (a.tmpl != 0) != (b.tmpl != 0)) return b.tmpl != 0 ? 1 : -1;
    return a.written != 0 && b.written != 0 ? guide_order(s, canonical_type(s, a.written), canonical_type(s, b.written), argc) : 0;
}

// Whether parameter `index` of constructor `fn` of class `cls`, `tmpl`'s, is of the class's own name with no arguments, a reference or not.
static bool parameter_of_own_class(Sema* s, u32 tmpl, u32 cls, u32 fn, u32 index) {
    const Parser* p = s->p;
    u32 param = 0;
    for (u32 c = p->decls.data[fn].first_child, at = 0; c != 0 && param == 0; c = p->decls.data[c].next) {
        const Decl& d = p->decls.data[c];
        if (d.kind == DeclKind::Param && p->scopes.data[d.scope].kind == ScopeKind::Function && p->scopes.data[d.scope].owner == fn && at++ == index) param = c;
    }
    const DeclSyntax* sx = param != 0 ? syntax_or_null(s, param) : nullptr;
    u32 inside = 0;  // (Not one inside template arguments, "basic_format_args<basic_format_context>".)
    for (u32 k = sx != nullptr ? sx->spec_first : 0; sx != nullptr && k < sx->spec_end; ++k) {
        const Tok kind = tok_at(s, k).kind;
        if (kind == Tok::Less) ++inside;
        if (kind == Tok::Greater || kind == Tok::GreaterGreater) inside -= min_of(inside, kind == Tok::Greater ? 1u : 2u);
        if (inside != 0 || kind != Tok::Identifier || k >= p->tok_ref.count) continue;
        const u32 named = p->tok_ref.data[k];
        const bool own = named != 0 && (named == cls || named == tmpl || (p->decls.data[named].name == p->decls.data[tmpl].name && p->decls.data[named].kind == DeclKind::Class));
        if (own && !(k + 1 < p->toks.count && (tok_is(s, k + 1, Tok::Less) || tok_is(s, k + 1, Tok::ColonColon)))) return true;
    }
    return false;
}

// The guides that the constructors declared in class scope `scope` of `tmpl` make, those that take the arguments, added to `out`. False
// where that is not known of one. `*declared_count` is how many constructors there are. (`params`: the declaration of the template
// whose parameters they are written with.)
static bool constructor_guides(Sema* s, u32 tmpl, u32 parent, u32 cls, u32 scope, u32 params, const Expr* args, u32 argc, u32 tok, const TArg* preset, u32 preset_count,
                               bool converting_only, Array<ClassGuide>* out, u32* declared_count) {
    const Parser* p = s->p;
    // (A template with no definition of its own, "template <class> struct F; template <class R, class... A> struct F<R(A...)> {...};":
    // the scope found for it is a specialization's, whose constructors say nothing of the template's arguments.)
    const u32 owner = p->scopes.data[scope].owner;
    if (owner != 0 && owner != cls && (p->decls.data[owner].flags & kDeclSpecialization)) return true;
    const u32* constructors = p->names.find((u64{scope} << 32) | kNameConstructor);
    for (u32 x = constructors != nullptr ? *constructors : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++*declared_count > 64 || (d.kind != DeclKind::Function && d.kind != DeclKind::FunctionTemplate)) return false;
        // (A constructor template, "template <class U> TView(const U* Data, int32 Size)", is a
        // guide too; one whose parameters do not tell the class's arguments takes none.)
        u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : x;
        if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) return false;
        if (converting_only && says_explicit(s, fn)) continue;
        QualType written = decl_type_written(s, fn);
        {
            // (Read again with the class's typedefs that are its parameters seen through.)
            u32 before = s->own_pattern;
            s->own_pattern = p->scopes.data[scope].owner;
            QualType seen = decl_type_fresh(s, fn, 0);
            s->own_pattern = before;
            if (seen != 0 && type_of(s, type_of(s, seen).canonical).kind == TypeKind::Function) written = seen;
        }
        const Type ft = written != 0 ? type_of(s, type_of(s, written).canonical) : Type{};
        if (ft.kind != TypeKind::Function) return false;
        if (d.kind == DeclKind::FunctionTemplate && has_untold_parameter(s, x, ft)) continue;
        // How many arguments it needs: up to the last parameter with no default.
        u32 declared = 0;
        u32 needed = 0;
        bool pack = false;
        for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
            const Decl& pd = p->decls.data[c];
            if (pd.kind != DeclKind::Param || p->scopes.data[pd.scope].kind != ScopeKind::Function || p->scopes.data[pd.scope].owner != fn) continue;
            if (pd.flags & kDeclPack) pack = true;
            ++declared;
            if (pd.init == 0) needed = declared;
        }
        if (pack && argc != 0 && ft.c >= 2) {
            // (A constructor template taking a pack after a first parameter of a class or an enum the
            // first argument does not convert to, "TOptional(EInPlace, ArgTypes&&...)": not this guide.)
            QualType first = s->type_lists.data[ft.b];
            TypeKind first_kind = !is_unresolved(s, first) ? canonical_type(s, first).kind : TypeKind::Param;
            if ((first_kind == TypeKind::Record || first_kind == TypeKind::Enum) && args[0].type != 0 && !is_unresolved(s, args[0].type) &&
                expr_converts(s, args[0], first) == 0) {
                continue;
            }
        }
        if (declared != ft.c) return false;
        if (ft.c == 1 && !pack) {
            // (A copy or move constructor, "scoped_lock(const scoped_lock&)": its guide is the copy
            // of a specialization, made above, and takes nothing else. Its parameter is written
            // as the class's own name with no arguments.)
            if (parameter_of_own_class(s, tmpl, cls, fn, 0)) continue;
        }
        // "Combo(const Vs&... v)": a last parameter that is a pack of one of the class's packs
        // takes every argument left, each against its pattern.
        QualType expansion = pack ? canonical(s, s->type_lists.data[ft.b + ft.c - 1]) : 0;
        if (pack && type_of(s, expansion).kind != TypeKind::PackExpansion) return false;
        u32 fixed = pack ? ft.c - 1 : ft.c;
        if (pack && needed > fixed) needed = fixed;
        if (pack && argc != 0 && args[0].list_whole) continue;
        if (argc < needed || (!pack && argc > ft.c && (!(ft.flags & kTypeVariadic) || args[0].list_whole))) continue;
        Deduction deduction = {};
        deduction_begin(s, &deduction, params);
        if (deduction.count == 0 || deduction.count >= kMaxParams) return false;
        deduction.class_params = true;
        for (u32 i = 0; i < preset_count && i < deduction.count; ++i) deduction.slots[i] = preset[i];
        bool fits = true;
        for (u32 i = 0; i < argc && i < fixed && fits; ++i) {
            QualType param = s->type_lists.data[ft.b + i];
            if (args[i].type == 0 && !args[i].is_list) return false;
            if (args[i].is_list) {
                // A list in braces, its elements all of one type: deduces only through a
                // "std::initializer_list<E>" (by value, by const reference or by "&&"), E from each
                // element, [temp.deduct.call]/1.
                QualType held = canonical(s, param);
                const Type ht = type_of(s, held);
                QualType refers = ht.kind == TypeKind::LValueRef ? canonical(s, ht.a) : 0;
                while (refers != 0 && (type_of(s, refers).kind == TypeKind::Array || type_of(s, refers).kind == TypeKind::DependentArray)) refers = canonical(s, type_of(s, refers).a);
                if (refers != 0 && !(qt_quals(refers) & kQualConst)) {
                    fits = false;  // (no list is an lvalue)
                    continue;
                }
                if (ht.kind == TypeKind::RValueRef || (ht.kind == TypeKind::LValueRef && (qt_quals(canonical(s, ht.a)) & kQualConst)))
                    held = canonical(s, ht.a);
                if (!args[i].list_whole && !is_unresolved(s, param)) {
                    // (A parameter that names none of the class's own: the list is converted to it.)
                    fits = expr_converts(s, args[i], param) != 0;
                    continue;
                }
                if (!args[i].list_whole && deduce_array_from_list(&deduction, param, args[i], 0) > 0) continue;
                // (For any other parameter the list tells nothing, "S({1, 2}, 1.5)" of "S(S<T>, T)", [temp.deduct.type]/5.6: judged below.)
                fits = !args[i].list_whole;
                if (const QualType of = initializer_list_element(s, held); of != 0) {
                    if (args[i].list_uniform && args[i].type != 0) {
                        Expr element = expr_of_declared(s, args[i].type, false);
                        element.category = kLvalue;
                        fits = deduce_from_argument(&deduction, of, element);
                    } else {
                        fits = deduce_list_elements(&deduction, of, args[i]) > 0;
                    }
                }
                continue;
            }
            if (!is_unresolved(s, param)) {
                // (A guide whose parameter the argument certainly does not convert to does not
                // take it: "TAutoConsoleVariable(uint32 Flags, const TCHAR* Name, const T&, ...)"
                // given a name first, beside "(const TCHAR* Name, const T&, ...)".)
                if (expr_converts(s, args[i], param) == 0) fits = false;
                continue;
            }
            fits = deduce_from_argument(&deduction, param, args[i]);
            // (The class itself, "S(A, S&&)", is deduced from an object of a class alone: nothing else is converted to it, [temp.deduct.call]/4.)
            if (fits && !is_unresolved(s, args[i].type) && parameter_of_own_class(s, tmpl, cls, fn, i) &&
                (canonical_type(s, args[i].type).kind != TypeKind::Record || copied_specialization(s, tmpl, args[i].type) == 0)) {
                fits = false;
            }
        }
        if (pack && fits) {
            // (As deduce_call deduces a function's pack; "Vs&&" of the class's own is not a
            // forwarding reference, and takes no lvalue.)
            QualType pattern = canonical(s, type_of(s, expansion).a);
            const Type pt = type_of(s, pattern);
            bool is_ref = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef;
            bool rvalue_ref = pt.kind == TypeKind::RValueRef;
            pattern = is_ref ? canonical(s, pt.a) : pattern & ~kQualMask;
            u32 rest = argc > fixed ? argc - fixed : 0;
            Temp temp = temp_begin(&s->scratch);
            TArg* list = push_array_zero<TArg>(&s->scratch, rest + 1);
            for (u32 k = 0; k < rest && fits; ++k) {
                const Expr& arg = args[fixed + k];
                if (const QualType listed = arg.is_list && is_ref && !arg.list_whole ? array_of_list(s, pattern, arg) : 0; listed != 0) {
                    list[k] = type_arg(listed);
                    continue;
                }
                if (arg.type == 0) {
                    temp_end(temp);
                    return false;
                }
                // (A list in braces deduces no element of a pack, [temp.deduct.call]/1.)
                if (arg.is_list) fits = false;
                if (rvalue_ref && arg.category == kLvalue && canonical_type(s, arg.type).kind != TypeKind::Function) fits = false;
                QualType from = canonical(s, arg.type);
                if (is_ref) {
                    from |= qt_quals(pattern);
                } else {
                    const Type at = type_of(s, from);
                    if (at.kind == TypeKind::Array) from = type_pointer(s, at.a);
                    if (at.kind == TypeKind::Function) from = type_pointer(s, from & ~kQualMask);
                    from &= ~kQualMask;
                    from = with_pattern_pointee_quals(s, pattern, from);
                }
                // (An object of a class derived from the "W<U>" of "W<U>...": as that base.)
                const Type of = type_of(s, pattern);
                if (of.kind == TypeKind::Record && of.d != 0 && s->insts.data[of.d].tmpl != 0 && canonical_type(s, from).kind == TypeKind::Record) {
                    if (const QualType base = copied_specialization(s, s->insts.data[of.d].tmpl, from); base != 0) from = base | qt_quals(from);
                }
                list[k] = type_arg(from);
            }
            if (fits) fits = deduce_expansion(&deduction, type_arg(pattern), list, rest);
            temp_end(temp);
        }
        // (Parameters the arguments do not tell take their defaults: "TLess()" for
        // "template <typename T = void> struct TLess".)
        if (fits) {
            int defaults = deduce_defaults(s, &deduction, tmpl, parent);
            if (defaults < 0) return false;
            fits = defaults != 0;
        }
        for (u32 i = 0; i < deduction.count && fits; ++i) fits = deduction.slots[i].kind != ArgKind::None;
        if (!fits) continue;
        QualType made = 0;
        bool any_pack = pack;
        for (u32 i = 0; i < deduction.count; ++i) any_pack = any_pack || deduction.slots[i].kind == ArgKind::Pack;
        if (any_pack) {
            // (The arguments as they would be written, the pack's elements in its place: a pack
            // deduced by its own constructor parameter, or inside another, "S(R(*)(Args...))".)
            Temp temp = temp_begin(&s->scratch);
            Array<TArg> flat = {};
            flat.init(&s->scratch, 8);
            flatten_args(s, deduction.slots, deduction.count, &flat);
            made = apply_template(s, tmpl, parent, flat.data, flat.count, tok);
            temp_end(temp);
        } else {
            made = apply_template(s, tmpl, parent, deduction.slots, deduction.count, tok);
        }
        if (made == 0 || is_unresolved(s, made)) return false;
        ClassGuide guide = {};
        QualType own_bound = 0;  // of a constructor template, with its own parameters deduced
        if (d.kind == DeclKind::FunctionTemplate && argc != 0) {
            // (A constructor template whose own parameters fail for that class, "template <enable_if_t<is_allocator<A>, int> = 0>
            // list(size_type, const T&, const A&)", is no guide; nor one with a parameter an argument certainly does not convert to.)
            // (Asked before the parameters are read in that class: "typename traits<A>::size_type" of an A that is no allocator is an error there.)
            const Type mt = canonical_type(s, made);
            u32 def = 0;
            u32 member_inst = 0;
            u32 deduced = 0;
            Why why = Why::None;
            if (mt.kind == TypeKind::Record && class_pattern(s, mt.a, mt.d, &def, &member_inst, &why) && def == p->scopes.data[scope].owner) {
                const int taken = deduce_call(s, x, member_inst, nullptr, 0, args, argc, &deduced);
                const QualType type = taken == 1 ? decl_type(s, fn, deduced) : 0;
                const Type it = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
                bool refused = taken == 0;
                for (u32 i = 0; it.kind == TypeKind::Function && i < argc && i < it.c && !refused; ++i) {
                    refused = expr_converts(s, args[i], s->type_lists.data[it.b + i]) == 0;
                }
                if (refused) continue;
                if (it.kind == TypeKind::Function) own_bound = type;
            }
        }
        if (!pack && argc != 0) {
            // (A parameter the arguments deduce nothing for, "const size_type _Count" of a
            // vector's, judged once the class's arguments are known: not this guide if an
            // argument certainly does not convert to it.)
            bool unjudged = false;
            for (u32 i = 0; i < argc && i < ft.c && !unjudged; ++i) unjudged = is_unresolved(s, s->type_lists.data[ft.b + i]);
            const Type mt = canonical_type(s, made);
            u32 def = 0;
            u32 member_inst = 0;
            Why why = Why::None;
            if (unjudged && mt.kind == TypeKind::Record && class_pattern(s, mt.a, mt.d, &def, &member_inst, &why) && def == p->scopes.data[scope].owner) {
                QualType in_instance = decl_type(s, fn, member_inst);
                const Type it = in_instance != 0 && !is_unresolved(s, in_instance) ? canonical_type(s, in_instance) : Type{};
                bool refused = false;
                for (u32 i = 0; it.kind == TypeKind::Function && i < argc && i < it.c && !refused; ++i) {
                    QualType param = s->type_lists.data[it.b + i];
                    refused = !is_unresolved(s, param) && expr_converts(s, args[i], param) == 0;
                }
                if (refused) continue;
            }
        }
        // (Its parameters as the class made has them, for which binds the arguments better.)
        const Type made_type = canonical_type(s, made);
        u32 made_def = 0;
        u32 made_inst = 0;
        Why made_why = Why::None;
        if (made_type.kind == TypeKind::Record && class_pattern(s, made_type.a, made_type.d, &made_def, &made_inst, &made_why) && made_def == p->scopes.data[scope].owner) {
            if (d.kind == DeclKind::Function && has_trailing_requires(s, fn) && trailing_clause_holds(s, fn, made_inst) == 0) continue;
            const QualType in_instance = own_bound != 0 ? own_bound : decl_type(s, fn, made_inst);
            if (in_instance != 0 && (d.kind == DeclKind::FunctionTemplate || !is_unresolved(s, in_instance))) guide.bound = in_instance;
        }
        guide.made = made;
        guide.written = written;
        guide.fn = fn;
        guide.tmpl = d.kind == DeclKind::FunctionTemplate ? x : 0;
        guide.constructor = true;
        out->push(guide);
    }
    return true;
}

// The class of template `tmpl` whose arguments are all defaults (of a pack, none), its parameters those of the declaration `params`. 0 where
// one has no default or it is not known.
static QualType class_of_defaults(Sema* s, u32 tmpl, u32 parent, u32 params, u32 tok) {
    Deduction deduction = {};
    deduction_begin(s, &deduction, params);
    if (deduction.count == 0 || deduction.count >= kMaxParams || deduce_defaults(s, &deduction, tmpl, parent) != 1) return 0;
    for (u32 i = 0; i < deduction.count; ++i) {
        if (deduction.slots[i].kind == ArgKind::None) return 0;
    }
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> flat = {};
    flat.init(&s->scratch, 8);
    flatten_args(s, deduction.slots, deduction.count, &flat);
    const QualType made = apply_template(s, tmpl, parent, flat.data, flat.count, tok);
    temp_end(temp);
    return made != 0 && !is_unresolved(s, made) ? made : 0;
}

// Whether alias template `alias`, which stands for `pattern`, names class `made` for some arguments that its requires-clause takes.
static bool alias_names(Sema* s, u32 alias, u32 parent, QualType pattern, QualType made, u32 tok) {
    Deduction d = {};
    deduction_begin(s, &d, alias);
    if (made == 0 || is_unresolved(s, made) || d.count == 0 || !deduce_type(&d, pattern, made, 0)) return false;
    for (u32 i = 0; i < d.count; ++i) {
        if (d.slots[i].kind == ArgKind::None) return false;
    }
    const QualType named = apply_template(s, alias, parent, d.slots, d.count, tok);
    return named != 0 && !is_unresolved(s, named) && ((canonical(s, named) ^ canonical(s, made)) & ~kQualMask) == 0;
}

// (`preset`: arguments already given for some of the template's parameters, by position, the
// rest ArgKind::None; nullptr for none.)
// (`taken_by`: the copy of a specialization is left out, and this set to the type of the guide or constructor chosen, as deduced.)
// `alias`: the alias template that names the class, a member of `alias_parent`, `pattern` the class as it names it: only a guide that makes one it can name is a candidate.
static QualType deduce_class_with(Sema* s, u32 tmpl, u32 parent, const Expr* args, u32 argc, u32 tok, const TArg* preset, u32 preset_count,
                                  u32 guides_before, const u32* names = nullptr, Type* taken_by = nullptr, u32 alias = 0, u32 alias_parent = 0, QualType pattern = 0) {
    const Parser* p = s->p;
    u32 cls = p->decls.data[tmpl].target;
    if (p->decls.data[tmpl].kind != DeclKind::ClassTemplate || cls == 0 || p->decls.data[cls].kind != DeclKind::Class) return 0;
    // An argument that is already the template's specialization: a copy of it. (Not a braced
    // list whose first element is one, "_Pipeline{pipe, all}": its type is that element's.)
    if (argc == 1 && args[0].type != 0 && args[0].list_count == 0 && taken_by == nullptr) {
        if (QualType copied = copied_specialization(s, tmpl, args[0].type); copied != 0) {
            if (names != nullptr) return copied;
            const QualType given = canonical(s, args[0].type) & ~kQualMask;
            if (copied != given) {
                // (One derived from a specialization: a guide that takes the derived class itself is better, "A(T)" of an A<T>.)
                const bool deducing_copy = s->deducing_copy;
                Type by = {};
                const QualType whole = deduce_class_with(s, tmpl, parent, args, argc, tok, preset, preset_count, guides_before, nullptr, &by);
                s->deducing_copy = deducing_copy;
                QualType param = whole != 0 && by.kind == TypeKind::Function && by.c != 0 ? canonical(s, s->type_lists.data[by.b]) : 0;
                const Type pt = param != 0 ? type_of(s, param) : Type{};
                if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) param = canonical(s, pt.a);
                if ((param & ~kQualMask) == given) return whole;
            }
            const QualType wrapped = guided_by_own_class(s, tmpl, parent, args[0], guides_before);
            return wrapped != 0 ? wrapped : copied;
        }
    }
    // (The template's definition, if this declaration of it is not the one. Its parameters are
    // the ones its constructors are written with: not a friend declaration's ahead of it, inside
    // a class template, "template <class T2> friend class FConsoleVariable;".)
    const TemplateInfo* ti = info_or_null(s, tmpl);
    u32 defined = ti != nullptr ? ti->definition : 0;
    u32 guide_params = defined != 0 && p->decls.data[defined].kind == DeclKind::ClassTemplate ? defined : tmpl;
    if (defined != 0 && p->decls.data[defined].kind == DeclKind::ClassTemplate) defined = p->decls.data[defined].target;
    u32 scope = p->decls.data[defined != 0 ? defined : cls].own_scope;
    // (A template declared and never defined, "template <class> class delegate;" with specializations, has the written guides alone.)
    if (scope == 0 && (names != nullptr || !has_written_guide(s, tmpl, guides_before))) return 0;
    const u32* constructors = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    if (names != nullptr && constructors != nullptr && *constructors != 0) return 0;
    // (A member template's guides are beside it in its class, read with the arguments of the instance it is taken from.)
    u32 steps = 0;
    if (names == nullptr) {
        const bool converting_only = s->deducing_copy;
        s->deducing_copy = false;
        // (A class made only to see whether a guide takes the arguments, the basic_string<int, ..., int> of "basic_string(sv, 1, 2)", is none
        // the program uses.)
        ++s->deducing;
        Temp temp = temp_begin(&s->scratch);
        Array<ClassGuide> guides = {};
        guides.init(&s->scratch, 16);
        bool known = written_guides(s, tmpl, parent, args, argc, guides_before, converting_only, &guides);
        if (known) {
            // (Where a constructor's guide is not known, the written ones that take the arguments decide.)
            const u32 written = guides.count;
            known = scope == 0 || constructor_guides(s, tmpl, parent, cls, scope, guide_params, args, argc, tok, preset, preset_count, converting_only, &guides, &steps);
            // ("S s = x;" where only an explicit constructor takes x, which is then said of it.)
            if (known && scope != 0 && guides.count == 0 && converting_only && taken_by == nullptr) known = constructor_guides(s, tmpl, parent, cls, scope, guide_params, args, argc, tok, preset, preset_count, false, &guides, &steps);
            if (!known && written != 0) {
                guides.truncate(written);
                known = true;
            }
        }
        const u32 all = guides.count;
        if (alias != 0 && known) {
            guides.count = 0;
            for (u32 i = 0; i < all; ++i) {
                const ClassGuide guide = guides.data[i];
                if (alias_names(s, alias, alias_parent, pattern, guide.made, tok)) guides.data[guides.count++] = guide;
            }
        }
        // The one better than each other one. (Two that make one class need no choice between them.)
        QualType made = 0;
        for (u32 i = 0; i < guides.count && known && made == 0; ++i) {
            bool best = true;
            for (u32 k = 0; k < guides.count && best; ++k) {
                const bool same = canonical(s, guides.data[k].made) == canonical(s, guides.data[i].made);
                if (k == i || (same && taken_by == nullptr)) continue;
                const int order = class_guide_order(s, guides.data[i], guides.data[k], guide_params, args, argc);
                best = order > 0 || (order == 0 && same);
            }
            if (!best) continue;
            made = guides.data[i].made;
            if (taken_by != nullptr && guides.data[i].bound != 0) *taken_by = canonical_type(s, guides.data[i].bound);
        }
        --s->deducing;
        temp_end(temp);
        if (!known || all != 0) return made;
    }
    QualType result = 0;
    if (argc == 1 && args[0].is_list && !args[0].list_whole && names == nullptr && (steps != 0 || has_written_guide(s, tmpl, guides_before))) {
        // "K v{{1}};": the guide of a copy, "K(K<T...>)", where nothing is to be deduced: the class of the defaults, which the list makes.
        const QualType made = class_of_defaults(s, tmpl, parent, guide_params, tok);
        return made != 0 && expr_converts(s, args[0], made) != 0 ? made : 0;
    }
    if (argc != 0 && steps == 0 && !has_written_guide(s, tmpl, guides_before)) {
        // No constructor declared: an aggregate's guide takes its bases and then its fields in
        // order, "TRangeTuple{ TTuple<...>(...) }", [over.match.class.deduct]/1.5. (A base that is
        // a pack, "overload{ f, g }" of "struct overload : Ts... {}", takes the arguments left,
        // which no field follows.)
        u32 aggregate = defined != 0 ? defined : cls;
        Deduction deduction = {};
        deduction_begin(s, &deduction, guide_params);
        if (deduction.count == 0 || deduction.count >= kMaxParams) return 0;
        deduction.class_params = true;
        u32 i = 0;
        bool fits = true;
        bool packed = false;
        if (const DeclSyntax* sx = syntax_or_null(s, aggregate); names == nullptr && sx != nullptr && sx->spec_end != 0) {
            // (The bases as written: up to the ":" that begins them, then each separated by ",".)
            u32 end = sx->spec_end;
            u32 t = sx->spec_first + 1;
            while (t < end && !tok_is(s, t, Tok::Colon) && !tok_is(s, t, Tok::LBrace)) {
                if (tok_is(s, t, Tok::Less)) {
                    u32 after = skip_template_args(s, t);
                    t = after != 0 ? after : t + 1;
                } else if (tok_is(s, t, Tok::LSquare) && t + 1 < end && tok_is(s, t + 1, Tok::LSquare)) {
                    t = skip_attribute(s, t, end);
                } else {
                    ++t;
                }
            }
            if (t < end && tok_is(s, t, Tok::Colon)) {
                ++t;
                while (t < end && fits && !packed) {
                    Kw k = kw_at(s, t);
                    while (k == Kw::public_ || k == Kw::protected_ || k == Kw::private_) k = kw_at(s, ++t);
                    if (k == Kw::virtual_ || k == Kw::decltype_ || args[i < argc ? i : 0].is_list) return 0;
                    u32 first = t;
                    QualType base = read_type_name_at(s, &t, end, Env{0, aggregate});
                    if (base == 0 || t == first) return 0;
                    if (t < end && tok_is(s, t, Tok::Ellipsis)) {
                        // ("Ts...": one for each argument left.)
                        ++t;
                        const Type bt = type_of(s, canonical(s, base));
                        if (bt.kind != TypeKind::Param || slot_of(&deduction, bt.a) < 0) return 0;
                        Temp temp = temp_begin(&s->scratch);
                        TArg* list = push_array_zero<TArg>(&s->scratch, u64{argc - i} + 1);
                        for (u32 m = i; m < argc; ++m) {
                            if (args[m].type == 0 || args[m].is_list) {
                                temp_end(temp);
                                return 0;
                            }
                            QualType from = canonical(s, args[m].type);
                            const Type at = type_of(s, from);
                            if (at.kind == TypeKind::Array) from = type_pointer(s, at.a);
                            if (at.kind == TypeKind::Function) from = type_pointer(s, from & ~kQualMask);
                            list[m - i] = type_arg(from & ~kQualMask);
                        }
                        fits = deduce_expansion(&deduction, type_arg(canonical(s, base) & ~kQualMask), list, argc - i);
                        temp_end(temp);
                        i = argc;
                        packed = true;
                    } else {
                        if (i >= argc || args[i].type == 0) return 0;
                        if (is_unresolved(s, base)) fits = deduce_from_argument(&deduction, base, args[i]);
                        ++i;
                    }
                    if (t < end && tok_is(s, t, Tok::Comma)) ++t;
                    else break;
                }
            }
        }
        for (u32 c = p->decls.data[aggregate].first_child; c != 0 && i < argc && fits; c = p->decls.data[c].next) {
            const Decl& fd = p->decls.data[c];
            if (fd.kind == DeclKind::Class && (fd.reserved & kClassAnonymousMember)) return 0;
            if (fd.kind != DeclKind::Field) continue;
            // (A designated list names its fields, in their order; one not named deduces nothing.)
            if (names != nullptr && fd.name != names[i]) continue;
            if (fd.flags & kDeclPack) return 0;
            QualType param = decl_type_written(s, c);
            if (param == 0) return 0;
            if (args[i].is_list) {
                // (The class's whole initializer, "array a{f, g};", is for a constructor from a std::initializer_list, and no
                // member's: the values in it are the members'.)
                if (args[i].list_whole) return 0;
                // (A list in braces for a member that is no array initializes it whole and deduces
                // nothing from it, "Out{{1, 2}, 3}" of "struct Out { In<T> in; T c; }".)
                const TypeKind kind = type_of(s, canonical(s, param)).kind;
                if (kind == TypeKind::Array || kind == TypeKind::DependentArray) {
                    // (For an array member, its element and bound are deduced from the list as a
                    // parameter "T (&&)[N]" would, "O{{1, 2, 3}, 9}".)
                    if (is_unresolved(s, param)) fits = deduce_array_from_list(&deduction, type_reference(s, canonical(s, param), true), args[i], 0) != -1;
                }
                ++i;
                continue;
            }
            if (args[i].type == 0) return 0;
            const TypeKind member_kind = type_of(s, canonical(s, param)).kind;
            // (One of a told number of T is initialized element by element, by a string literal too: "K{"ab", "cd"}" of "T b[2];" has T = const
            // char*.)
            const Type member = canonical_type(s, param);
            const bool holds_text =
                member_kind == TypeKind::DependentArray || (member_kind == TypeKind::Array && canonical_type(s, member.a).kind == TypeKind::Builtin);
            if (holds_text && args[i].is_string) {
                // (A string literal for a member of an untold number is deduced as for "const T (&)[N]".)
                param = type_reference(s, canonical(s, param) | kQualConst, false);
            } else if (member_kind == TypeKind::Array) {
                // (Without braces of its own, an array takes an argument for each element, "K{1, 2, 3}" of "T a; T b[2];".)
                u64 elements = 1;
                for (Type at = type_of(s, canonical(s, param)); at.kind == TypeKind::Array; at = type_of(s, param)) {
                    if (args[i].is_string && canonical_type(s, at.a).kind == TypeKind::Builtin) break;  // (a row of text: one literal)
                    elements *= at.b != 0 ? at.b : 1;
                    param = canonical(s, at.a);
                }
                for (; elements != 0 && i < argc && fits; --elements, ++i) {
                    if (args[i].type == 0 || args[i].is_list) return 0;
                    if (is_unresolved(s, param)) fits = deduce_from_argument(&deduction, param, args[i]);
                }
                continue;
            }
            if (is_unresolved(s, param)) fits = deduce_from_argument(&deduction, param, args[i]);
            ++i;
        }
        if (i != argc || !fits) return 0;
        if (deduce_defaults(s, &deduction, tmpl, parent) != 1) return 0;
        for (u32 k = 0; k < deduction.count; ++k) {
            if (deduction.slots[k].kind == ArgKind::None) return 0;
        }
        Temp temp = temp_begin(&s->scratch);
        Array<TArg> flat = {};
        flat.init(&s->scratch, 8);
        flatten_args(s, deduction.slots, deduction.count, &flat);
        result = apply_template(s, tmpl, parent, flat.data, flat.count, tok);
        temp_end(temp);
        if (result == 0 || is_unresolved(s, result)) return 0;
        return result;
    }
    if (result == 0 && argc == 0 && steps == 0) {
        // No constructor declared: the one the class is given, which takes nothing, is a guide
        // whose parameters all take their defaults ("TLess()", "Box{}").
        result = class_of_defaults(s, tmpl, parent, guide_params, tok);
    }
    return result;
}

bool class_arguments_not_deducible_from_nothing(Sema* s, u32 tmpl) {
    const Parser* p = s->p;
    const Decl& td = p->decls.data[tmpl];
    if (td.kind != DeclKind::ClassTemplate) return false;
    // (Any deduction guide in its scope: not followed.)
    const u32* latest = p->names.find((u64{td.scope} << 32) | kNameDeductionGuide);
    for (u32 g = latest != nullptr ? *latest : 0, steps = 0; g != 0 && steps < 4096; g = p->decls.data[g].prev_named, ++steps) {
        if (p->decls.data[g].target == td.name) return false;
    }
    u32 params[kMaxParams] = {};
    u32 count = template_params(s, tmpl, params, kMaxParams);
    if (count == 0 || count >= kMaxParams) return false;
    for (u32 i = 0; i < count; ++i) {
        const Decl& pd = p->decls.data[params[i]];
        if ((pd.kind == DeclKind::TemplateTypeParam || pd.kind == DeclKind::TemplateValueParam) && !(pd.flags & kDeclPack) && pd.init == 0) return true;
        if (pd.kind != DeclKind::TemplateTypeParam && pd.kind != DeclKind::TemplateValueParam) return false;
    }
    return false;
}

QualType deduce_designated_class(Sema* s, u32 tmpl, u32 parent, const Expr* args, const u32* names, u32 argc, u32 tok) {
    if (s->p->decls.data[tmpl].kind != DeclKind::ClassTemplate || argc == 0) return 0;
    return deduce_class_with(s, tmpl, parent, args, argc, tok, nullptr, 0, 0, names);
}

QualType deduce_class_arguments(Sema* s, u32 tmpl, u32 parent, const Expr* args, u32 argc, u32 tok, u32 guides_before) {
    if (s->p->decls.data[tmpl].kind == DeclKind::AliasTemplate) return deduce_alias_arguments(s, tmpl, parent, args, argc, tok, guides_before);
    return deduce_class_with(s, tmpl, parent, args, argc, tok, nullptr, 0, guides_before);
}

// "P x(a)" of an alias template, "template <class T> using P = R<long, T*>;" (C++20,
// [over.match.class.deduct]/3): the class template it names deduces its arguments with the ones
// the alias gives that name none of its parameters already bound, and the class made must be
// one the alias names, its own parameters deduced from it. (Not the guides the standard forms,
// which can also reject a class the arguments convert to.)
static QualType deduce_alias_arguments(Sema* s, u32 alias, u32 parent, const Expr* args, u32 argc, u32 tok, u32 guides_before) {
    const Parser* p = s->p;
    // The type it stands for, of its own parameters: "R<long, T*>". (Type parameters only.)
    u32 params[kMaxParams] = {};
    u32 count = template_params(s, alias, params, kMaxParams);
    if (count == 0 || count >= kMaxParams) return 0;
    TArg own[kMaxParams] = {};
    for (u32 i = 0; i < count; ++i) {
        const DeclKind kind = p->decls.data[params[i]].kind;
        if ((kind != DeclKind::TemplateTypeParam && kind != DeclKind::TemplateValueParam) || (p->decls.data[params[i]].flags & kDeclPack)) return 0;
        if (kind == DeclKind::TemplateTypeParam) {
            own[i] = type_arg(type_param(s, params[i]));
        } else {
            own[i].kind = ArgKind::ValueParam;
            own[i].value = params[i];
        }
    }
    QualType pattern = apply_template(s, alias, parent, own, count, tok);
    const Type pt = pattern != 0 ? canonical_type(s, pattern) : Type{};
    if (pt.kind != TypeKind::Record || pt.d == 0 || qt_quals(canonical(s, pattern)) != 0) return 0;
    const Inst in = s->insts.data[pt.d];
    // (A member template's class is known by now: "A<int>::B<L, R>", not "A<L>::B<L, R>", which no argument tells.)
    if (in.parent != 0 && (s->insts.data[in.parent].flags & kInstDependent)) return 0;
    if (p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate || in.arg_count >= kMaxParams) return 0;
    TArg preset[kMaxParams] = {};
    for (u32 i = 0; i < in.arg_count; ++i) {
        const TArg& given = s->targs.data[in.first_arg + i];
        if (given.kind == ArgKind::Type && given.type != 0 && !is_unresolved(s, given.type)) preset[i] = given;
        if (given.kind == ArgKind::Value) preset[i] = given;
    }
    QualType made = deduce_class_with(s, in.tmpl, in.parent, args, argc, tok, preset, in.arg_count, guides_before, nullptr, nullptr, alias, parent, pattern);
    return made != 0 && !is_unresolved(s, made) && alias_names(s, alias, parent, pattern, made, tok) ? made : 0;
}

// Whether class `decl` of instance `inst` may derive from a specialization of class template
// `tmpl`: true where one of its bases (at any depth) is one, or its bases are not known.
static bool derives_from_instance_of(Sema* s, u32 decl, u32 inst, u32 tmpl, u32 depth) {
    if (depth > 16) return true;
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    Why why = Why::None;
    if (!class_pattern(s, decl, inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return true;
    for (u32 i = 0; i < base_count; ++i) {
        const BaseSpec base = bases[i];
        if (base.inst != 0 && s->insts.data[base.inst].tmpl == tmpl) return true;
        if (derives_from_instance_of(s, base.decl, base.inst, tmpl, depth + 1)) return true;
    }
    return false;
}

// Whether the first parameter of function type `ft` is a std::initializer_list or a reference to one, or a type that is
// not known to be none: it may take all the elements of a list in braces as one argument.
static bool may_take_a_list(Sema* s, const Type& ft) {
    if (ft.c == 0) return false;
    Type t = canonical_type(s, s->type_lists.data[ft.b]);
    if (t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef) t = canonical_type(s, t.a);
    if (t.kind == TypeKind::Param || t.kind == TypeKind::Builtin || t.kind == TypeKind::Pointer || t.kind == TypeKind::Enum) return false;
    if (t.kind != TypeKind::Record) return t.kind == TypeKind::Unresolved || t.kind == TypeKind::None;
    if (t.d == 0 || s->insts.data[t.d].tmpl == 0) return false;
    const u32 name = s->p->decls.data[s->insts.data[t.d].tmpl].name;
    return name == 0 || name >= kNameSpecial || str_eq(ident_text(s, name), str_lit("initializer_list"));
}

// Whether class `cls` of template `tmpl`, which declares no constructor, certainly makes no aggregate of the
// arguments: it has no bases, and its fields, each of a plain type, are too few or tell one parameter two types.
static bool aggregate_deduction_fails(Sema* s, u32 tmpl, u32 cls, const Expr* args, u32 argc) {
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, cls);
    if (sx == nullptr) return false;
    for (u32 t = sx->spec_first; t < sx->spec_end && !tok_is(s, t, Tok::LBrace); ++t) {
        if (tok_is(s, t, Tok::Colon)) return false;
    }
    Deduction d = {};
    deduction_begin(s, &d, tmpl);
    d.class_params = true;
    u32 at = 0;
    for (u32 c = p->decls.data[cls].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& fd = p->decls.data[c];
        if (fd.kind == DeclKind::UsingDecl || fd.kind == DeclKind::Class) return false;
        if (fd.kind != DeclKind::Field) continue;
        const QualType type = decl_type_written(s, c);
        const TypeKind kind = type != 0 ? canonical_type(s, type).kind : TypeKind::None;
        // (An array may take several of the arguments, or a class one for each of its members.)
        if ((fd.flags & kDeclPack) || kind == TypeKind::None || kind == TypeKind::Array || kind == TypeKind::DependentArray) return false;
        if (!is_unresolved(s, type)) {
            if (kind == TypeKind::Record) return false;
            if (at < argc && expr_converts(s, args[at], type) == 0) return true;
        } else if (at < argc && !deduce_from_argument(&d, type, args[at]) && type_is_told(s, type, 0)) {
            return true;
        }
        ++at;
    }
    if (argc > at) return true;
    // (Nor is a parameter told that no member given an argument names.)
    for (u32 i = 0; i < d.count; ++i) {
        const Decl& pd = p->decls.data[d.params[i]];
        if (d.slots[i].kind == ArgKind::None && !(pd.flags & kDeclPack) && pd.init == 0) return true;
    }
    return false;
}

// Whether alias template `alias` has a parameter that is neither a pack nor given a default and that its type does not
// name: no deduction tells it, whatever the arguments, [over.match.class.deduct]/3.
static bool alias_has_untold_parameter(Sema* s, u32 alias) {
    const Parser* p = s->p;
    const DeclSyntax* sx = p->decls.data[alias].target != 0 ? syntax_or_null(s, p->decls.data[alias].target) : nullptr;
    if (sx == nullptr || sx->spec_first == 0 || sx->spec_end <= sx->spec_first) return false;
    u32 params[kMaxParams] = {};
    const u32 count = template_params(s, alias, params, kMaxParams);
    if (count >= kMaxParams) return false;
    for (u32 i = 0; i < count; ++i) {
        const Decl& pd = p->decls.data[params[i]];
        const DeclSyntax* px = syntax_or_null(s, params[i]);
        if (pd.kind != DeclKind::TemplateValueParam && (pd.kind != DeclKind::TemplateTypeParam || px == nullptr || px->spec_first != 0)) continue;
        if (pd.init != 0 || (pd.flags & kDeclPack)) continue;
        bool named = false;
        for (u32 t = sx->spec_first; t < sx->spec_end && !named; ++t) named = pd.name != 0 && tok_at(s, t).kind == Tok::Identifier && tok_at(s, t).ident == pd.name;
        if (!named) return true;
    }
    return false;
}

// Whether every guide of class template `tmpl`, those written for it and those its constructors make, is known not to take the arguments:
// also where what the guide asks, "requires" or an enable_if, does not hold for what is deduced. Not judged of a class with no constructor.
static bool no_guide_takes(Sema* s, u32 tmpl, const Expr* args, u32 argc, u32 guides_before) {
    const Parser* p = s->p;
    const TemplateInfo* ti = info_or_null(s, tmpl);
    u32 params = ti != nullptr ? ti->definition : 0;
    if (params == 0 || p->decls.data[params].kind != DeclKind::ClassTemplate) params = tmpl;
    const u32 cls = p->decls.data[params].target;
    const u32 scope = cls != 0 ? p->decls.data[cls].own_scope : 0;
    if (scope == 0) return false;
    Temp temp = temp_begin(&s->scratch);
    Array<ClassGuide> guides = {};
    guides.init(&s->scratch, 16);
    u32 constructors = 0;
    ++s->deducing;
    const bool known =
        written_guides(s, tmpl, 0, args, argc, guides_before, false, &guides) && guides.count == 0 &&
        constructor_guides(s, tmpl, 0, cls, scope, params, args, argc, p->decls.data[tmpl].tok, nullptr, 0, false, &guides, &constructors);
    --s->deducing;
    const bool none = known && constructors != 0 && guides.count == 0;
    temp_end(temp);
    return none;
}

bool class_deduction_fails(Sema* s, u32 tmpl, u32 parent, const Expr* args, u32 argc, bool from_list, u32 guides_before) {
    const Parser* p = s->p;
    const bool converting_only = s->deducing_copy;  // ("X x = a;", which takes no explicit guide)
    s->deducing_copy = false;
    if (parent == 0 && p->decls.data[tmpl].kind == DeclKind::AliasTemplate) return alias_has_untold_parameter(s, tmpl);
    u32 cls = p->decls.data[tmpl].target;
    if (parent != 0 || p->decls.data[tmpl].kind != DeclKind::ClassTemplate || cls == 0 || p->decls.data[cls].kind != DeclKind::Class) return false;
    if (argc == 0) {
        // "vector()": nothing is deduced from no argument, so it fails where a parameter that is no pack has no
        // default. (Not where a guide is written for it, or the class is an alias's: those are not judged.)
        const Decl& td0 = p->decls.data[tmpl];
        const u32* written = p->names.find((u64{td0.scope} << 32) | kNameDeductionGuide);
        // (A guide takes no argument where each of its parameters has a default or is a pack.)
        for (u32 g = written != nullptr ? *written : 0, steps = 0; g != 0; g = p->decls.data[g].prev_named) {
            const Decl& gd = p->decls.data[g];
            if (gd.target != td0.name || gd.scope != td0.scope || (guides_before != 0 && gd.tok > guides_before)) continue;
            if (++steps > 64) return false;
            u32 fn = g;
            if (gd.kind == DeclKind::FunctionTemplate) {
                fn = 0;
                for (u32 c = gd.first_child; c != 0 && fn == 0; c = p->decls.data[c].next) {
                    if (p->decls.data[c].kind == DeclKind::Function) fn = c;
                }
                if (fn == 0) return false;
            }
            bool needs_one = false;
            for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
                const Decl& param = p->decls.data[c];
                needs_one |= param.kind == DeclKind::Param && param.init == 0 && !(param.flags & kDeclPack);
            }
            if (!needs_one) return false;
        }
        Deduction none = {};
        deduction_begin(s, &none, tmpl);
        if (none.count == 0 || none.count >= kMaxParams) return false;
        for (u32 i = 0; i < none.count; ++i) {
            const Decl& pd = p->decls.data[none.params[i]];
            if (!(pd.flags & kDeclPack) && pd.init == 0) return true;
        }
        return false;
    }
    // (Nor is a list in braces among the arguments, unless each of its initializers is a list too, "{ {1, 1L}, {2, 2L} }":
    // that tells no parameter anything, whatever a parameter is made of.)
    for (u32 i = 0; i < argc; ++i) {
        if (args[i].list_count != 0 && args[i].list_lists != 0) continue;
        if (args[i].type == 0 || is_unresolved(s, args[i].type) || args[i].list_count != 0) return false;
    }
    // (An argument that is a specialization of it is copied, and one derived from a class may be
    // one derived from a specialization of it: neither is judged. A specialization of another
    // template with no bases, "TStringView(TPascalCase<C>{})", is.)
    if (argc == 1) {
        const Type only = canonical_type(s, args[0].type);
        if (only.kind == TypeKind::Record && only.d != 0 && s->insts.data[only.d].tmpl == tmpl) return false;
        if (only.kind == TypeKind::Record && derives_from_instance_of(s, only.a, only.d, tmpl, 0)) return false;
    }
    // Every parameter of the class template must be deduced or have a default (map's _Pr and
    // _Alloc): none is a pack.
    Deduction probe = {};
    deduction_begin(s, &probe, tmpl);
    if (probe.count == 0 || probe.count >= kMaxParams) return false;
    for (u32 i = 0; i < probe.count; ++i) {
        if (p->decls.data[probe.params[i]].flags & kDeclPack) return false;
    }
    // No guide written for it takes the arguments.
    const Decl& td = p->decls.data[tmpl];
    const u32* latest = p->names.find((u64{td.scope} << 32) | kNameDeductionGuide);
    for (u32 g = latest != nullptr ? *latest : 0, count = 0; g != 0; g = p->decls.data[g].prev_named) {
        const Decl& gd = p->decls.data[g];
        if (guides_before != 0 && gd.tok > guides_before) continue;
        if (gd.kind == DeclKind::Function && gd.target == td.name && gd.scope == td.scope) {
            if (converting_only && says_explicit(s, g)) continue;
            // (One that is no template, "X(int) -> X<short>".)
            const QualType type = decl_type(s, g, 0);
            const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
            if (ft.kind != TypeKind::Function || (from_list && may_take_a_list(s, ft))) return false;
            u32 needed = 0;
            for (u32 c = gd.first_child, at = 0; c != 0; c = p->decls.data[c].next) {
                if (p->decls.data[c].kind != DeclKind::Param) continue;
                ++at;
                if (p->decls.data[c].init == 0) needed = at;
            }
            bool viable = argc >= needed && (argc <= ft.c || (ft.flags & kTypeVariadic) != 0);
            for (u32 i = 0; i < argc && i < ft.c && viable; ++i) viable = expr_converts(s, args[i], s->type_lists.data[ft.b + i]) != 0;
            if (viable) return false;
            continue;
        }
        if (gd.kind != DeclKind::FunctionTemplate || gd.target != td.name || gd.scope != td.scope) continue;
        if (++count > 64) return false;
        u32 fn = 0;
        for (u32 c = gd.first_child; c != 0 && fn == 0; c = p->decls.data[c].next) {
            if (p->decls.data[c].kind == DeclKind::Function) fn = c;
        }
        if (converting_only && fn != 0 && says_explicit(s, fn)) continue;
        // (The elements of a list are one argument to a parameter that is a std::initializer_list.)
        if (from_list) {
            const QualType written = fn != 0 ? decl_type_written(s, fn) : 0;
            const Type wt = written != 0 ? canonical_type(s, written) : Type{};
            if (wt.kind != TypeKind::Function || may_take_a_list(s, wt)) return false;
        }
        u32 inst = 0;
        int deduced = deduce_call(s, g, 0, nullptr, 0, args, argc, &inst);
        if (deduced < 0) return false;
        if (deduced == 0) continue;
        // (Deduced, and still not viable: an argument that does not convert to its parameter,
        // "ref_view(R&) -> ref_view<R>" given a temporary.)
        QualType guide = fn != 0 ? decl_type(s, fn, inst) : 0;
        const Type ft = guide != 0 && !is_unresolved(s, guide) ? canonical_type(s, guide) : Type{};
        if (ft.kind != TypeKind::Function || ft.c < argc) return false;
        bool viable = true;
        for (u32 i = 0; i < argc && viable; ++i) viable = expr_converts(s, args[i], s->type_lists.data[ft.b + i]) != 0;
        if (viable) return false;
    }
    if (!from_list && no_guide_takes(s, tmpl, args, argc, guides_before)) return true;
    // Nor does any constructor deduce all of them (an aggregate, with none, is not judged).
    // (The class's definition: the template may be declared before it.)
    u32 scope = 0;
    const u32* named = p->names.find((u64{td.scope} << 32) | td.name);
    for (u32 x = named != nullptr ? *named : 0, count = 0; x != 0 && scope == 0 && count < 64; x = p->decls.data[x].prev_named, ++count) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != DeclKind::ClassTemplate || xd.scope != td.scope || xd.target == 0) continue;
        scope = p->decls.data[xd.target].own_scope;
    }
    const u32* constructors = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConstructor) : nullptr;
    if (constructors == nullptr || *constructors == 0) return scope != 0 && (has_written_guide(s, tmpl, guides_before) || aggregate_deduction_fails(s, tmpl, p->scopes.data[scope].owner, args, argc));
    u32 steps = 0;
    for (u32 x = *constructors; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 64) return false;
        u32 fn = d.kind == DeclKind::FunctionTemplate ? d.target : d.kind == DeclKind::Function && !(d.flags & kDeclTemplated) ? x : 0;
        if (d.kind == DeclKind::Function && (d.flags & kDeclTemplated)) continue;  // (a template's own function: its template is looked at)
        if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) return false;
        QualType written = decl_type_written(s, fn);
        const Type ft = written != 0 ? type_of(s, type_of(s, written).canonical) : Type{};
        if (ft.kind != TypeKind::Function || (from_list && may_take_a_list(s, ft))) return false;
        if (d.kind == DeclKind::FunctionTemplate && has_untold_parameter(s, x, ft)) continue;
        u32 declared = 0;
        u32 needed = 0;
        bool pack = false;
        for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
            const Decl& pd = p->decls.data[c];
            if (pd.kind != DeclKind::Param || p->scopes.data[pd.scope].kind != ScopeKind::Function || p->scopes.data[pd.scope].owner != fn) continue;
            if (pd.flags & kDeclPack) {
                pack = true;
                continue;
            }
            ++declared;
            if (pd.init == 0) needed = declared;
        }
        // (A parameter pack takes any number: too few arguments for the parameters before it are judged, "C(T1&&, T2&&, Ts&&...)" given
        // one, and those that one of these does not take.)
        const u32 fixed = pack ? declared : ft.c;
        if (declared != fixed || fixed > ft.c) return false;
        if (argc < needed || (!pack && argc > ft.c && !(ft.flags & kTypeVariadic))) continue;
        // (A parameter whose type is not followed, the class's own name in "C(const C&, const A&)", given a specialization of the
        // class: what it tells is not known here.)
        for (u32 i = 0; i < argc && i < fixed; ++i) {
            Type t = canonical_type(s, s->type_lists.data[ft.b + i]);
            for (u32 n = 0; n < 32 && (t.kind == TypeKind::Pointer || t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef); ++n) t = canonical_type(s, t.a);
            if (t.kind != TypeKind::Unresolved) continue;
            const Type given = canonical_type(s, args[i].type);
            if (given.kind == TypeKind::Record && ((given.d != 0 && s->insts.data[given.d].tmpl == tmpl) || derives_from_instance_of(s, given.a, given.d, tmpl, 0))) return false;
        }
        Deduction deduction = {};
        deduction_begin(s, &deduction, tmpl);
        deduction.class_params = true;
        // (A parameter told two types by arguments of plain types, "C(T, T)" given an int and a double, is told none.)
        bool all = true;
        for (u32 i = 0; i < argc && i < fixed; ++i) {
            const QualType param = s->type_lists.data[ft.b + i];
            if (!is_unresolved(s, param)) {
                if (expr_converts(s, args[i], param) == 0) all = false;
                continue;
            }
            const u32 plain = plain_parameter_of(s, param);
            const bool told = type_is_told(s, param, 0) || (plain != 0 && slot_of(&deduction, plain) >= 0);
            if (!deduce_from_argument(&deduction, param, args[i]) && told) all = false;
        }
        for (u32 i = 0; i < deduction.count && all && !pack; ++i) all = deduction.slots[i].kind != ArgKind::None || p->decls.data[deduction.params[i]].init != 0;
        if (all) return false;
    }
    return true;
}

int requires_clause_holds(Sema* s, u32 tok, Env env) { return clause_holds(s, tok, env); }
int trailing_clause_holds(Sema* s, u32 fn, u32 inst) { return clause_holds(s, trailing_requires(s, fn), Env{inst, fn}); }
bool has_trailing_requires(const Sema* s, u32 fn) { return trailing_requires(s, fn) != 0; }

// Whether a function template has constraints: a concept for a parameter, or a requires-clause in its head or after its declarator.
bool function_template_constrained(const Sema* s, u32 tmpl) {
    const Parser* p = s->p;
    if (has_requires(s, tmpl) || (p->decls.data[tmpl].target != 0 && has_trailing_requires(s, p->decls.data[tmpl].target))) return true;
    for (u32 c = p->decls.data[tmpl].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::TemplateTypeParam && is_constrained_param(s, c)) return true;
    }
    return false;
}

// Whether the tokens from `a` and from `b`, `n` of each, are the same.
static bool same_tokens(Sema* s, u32 a, u32 b, u32 n) {
    for (u32 i = 0; i < n; ++i) {
        const PpToken& x = tok_at(s, a + i);
        const PpToken& y = tok_at(s, b + i);
        if (x.kind != y.kind) return false;
        if (x.kind == Tok::Identifier && x.ident != y.ident) return false;
        if (x.kind >= Tok::Number && x.kind <= Tok::Utf32StringLiteral) {
            Temp temp = temp_begin(&s->scratch);
            bool same = str_eq(pp_spelling(s->p->pp, &s->scratch, x), pp_spelling(s->p->pp, &s->scratch, y));
            temp_end(temp);
            if (!same) return false;
        }
    }
    return true;
}

// The token after the constraint-expression of the requires-clause at `req`, primaries joined by "&&" and "||", or 0 if it is
// not read so.
u32 clause_expression_end(const Sema* s, u32 req) {
    const u32 count = s->p->toks.count;
    u32 tok = req + 1;
    while (tok < count) {
        // A primary: a group, a requires-expression, a literal, or a name with its qualifiers and template arguments.
        if (kw_at(s, tok) == Kw::requires_) {
            ++tok;
            if (tok_is(s, tok, Tok::LParen)) tok = skip_group(s, tok, count);
            if (!tok_is(s, tok, Tok::LBrace)) return 0;
            tok = skip_group(s, tok, count);
        } else if (tok_is(s, tok, Tok::LParen)) {
            tok = skip_group(s, tok, count);
        } else if (kw_at(s, tok) == Kw::true_ || kw_at(s, tok) == Kw::false_ || tok_is(s, tok, Tok::Number)) {
            ++tok;
        } else {
            for (;;) {
                if (tok_is(s, tok, Tok::ColonColon)) ++tok;
                if (kw_at(s, tok) == Kw::template_) ++tok;
                if (tok >= count || tok_at(s, tok).kind != Tok::Identifier) return 0;
                ++tok;
                if (tok_is(s, tok, Tok::Less)) tok = skip_template_args(s, tok);
                if (tok == 0) return 0;
                if (!tok_is(s, tok, Tok::ColonColon)) break;
            }
        }
        if (!tok_is(s, tok, Tok::AmpAmp) && !tok_is(s, tok, Tok::PipePipe)) return tok;
        ++tok;
    }
    return 0;
}

// The place of function parameter `param` among its function's, from 1.
static u32 function_param_place(const Parser* p, u32 param) {
    u32 place = 1;
    for (u32 c = p->decls.data[p->decls.data[param].parent].first_child; c != 0 && c != param; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Param) ++place;
    }
    return place;
}

// Whether the requires-clauses at `a` and `b` are written alike, token for token, a parameter of a template (the function's own or
// one around it) or of the function in each standing for the one at its place in the other. Two of one function are.
static bool same_clause(Sema* s, u32 a, u32 b) {
    const Parser* p = s->p;
    const u32 a_end = clause_expression_end(s, a);
    const u32 b_end = clause_expression_end(s, b);
    if (a_end == 0 || b_end == 0 || a_end - a != b_end - b) return false;
    for (u32 i = 1; a + i < a_end; ++i) {
        const PpToken& x = tok_at(s, a + i);
        if (x.kind == Tok::Identifier && tok_at(s, b + i).kind == Tok::Identifier) {
            const u32 u = p->tok_ref.data[a + i];
            const u32 v = p->tok_ref.data[b + i];
            const DeclKind uk = p->decls.data[u].kind;
            const DeclKind vk = p->decls.data[v].kind;
            const bool u_param = u != 0 && is_template_param(uk);
            const bool v_param = v != 0 && is_template_param(vk);
            if (u_param != v_param) return false;
            if (u_param) {
                if (uk != vk || param_depth(s, u) != param_depth(s, v) || (s->param_pos.data[u] & 0xFFFF) != (s->param_pos.data[v] & 0xFFFF)) return false;
                continue;
            }
            if (u != 0 && v != 0 && uk == DeclKind::Param && vk == DeclKind::Param) {
                if (function_param_place(p, u) != function_param_place(p, v)) return false;
                continue;
            }
        }
        if (!same_tokens(s, a + i, b + i, 1)) return false;
    }
    return true;
}

bool same_trailing_clause(Sema* s, u32 a_fn, u32 b_fn) {
    const u32 a = trailing_requires(s, a_fn);
    const u32 b = trailing_requires(s, b_fn);
    return a == 0 || b == 0 ? a == b : same_clause(s, a, b);
}

// The clause of function `fn`'s own "template <...>". What stands before a member of a class template that is defined outside
// it, "template <class T> requires C<T> int A<T>::f()", is the class's.
static u32 own_leading_requires(const Sema* s, u32 fn) {
    const u32 tmpl = s->p->decls.data[fn].parent;
    return tmpl != 0 && s->p->decls.data[tmpl].kind == DeclKind::FunctionTemplate ? leading_requires(s, fn) : 0;
}

ClauseMatch compare_clauses(Sema* s, u32 a_fn, u32 b_fn) {
    const u32 a_trailing = trailing_requires(s, a_fn);
    const u32 b_trailing = trailing_requires(s, b_fn);
    const u32 a_leading = own_leading_requires(s, a_fn);
    const u32 b_leading = own_leading_requires(s, b_fn);
    if ((a_trailing != 0) != (b_trailing != 0) || (a_leading != 0) != (b_leading != 0)) return ClauseMatch::Differ;
    if (a_trailing != 0 && !same_clause(s, a_trailing, b_trailing)) return ClauseMatch::Unsure;
    if (a_leading != 0 && !same_clause(s, a_leading, b_leading)) return ClauseMatch::Unsure;
    return ClauseMatch::Same;
}

namespace {

// A constraint normalized, [temp.constr.normal]: the atomic constraints a conjunction of
// concept-ids and other expressions comes to, each concept-id replaced by its concept's
// constraint-expression with the arguments in place of the parameters. Each atom is a run of
// token indices in `toks` (several may be one token, where a parameter stood).
constexpr u32 kMostAtoms = 1024;
// A concept that was followed: its constraint-expression with the arguments in place.
struct FollowedConcept {
    u32 decl;
    u32 count;
    const u32* toks;
};
UC_ASSERT_PLAIN_DATA(FollowedConcept);
struct Normalized {
    u32* toks;
    u32 tok_count;
    u32 tok_cap;
    // Of each atom, kMostAtoms of them:
    u32* starts;
    u32* counts;
    u32* scopes;    // where the names of the atom are looked up
    bool* written;  // the atom stands in the clause itself, not in a concept that it names
    u32* origins;   // else: the concept whose expression it is, 0 where that is not one declaration
    u32 count;
    FollowedConcept* followed;  // the concepts whose atoms are all here, or being put here
    u32 followed_count;
    u32 in_concept;  // how many concepts are being followed
    u32 origin;      // the concept being followed
    bool failed;  // too many atoms or tokens, or brackets that do not match
    const u32* params;  // the tokens of the parameters of a function of another level than the other constraint's: no atom with one of these
    u32 param_count;    // is the same as one of the other's
};

// The concept `name` names from `scope` outward: the innermost scope that declares one by it.
static u32 concept_named(const Sema* s, u32 scope, u32 name) {
    const Parser* p = s->p;
    for (u32 sc = scope, steps = 0; sc != 0 && steps < 64; sc = p->scopes.data[sc].parent, ++steps) {
        const u32* found = p->names.find((u64{sc} << 32) | name);
        for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
            if (p->decls.data[x].kind == DeclKind::Concept) return x;
        }
    }
    const u32* top = p->names.find(name);
    for (u32 x = top != nullptr ? *top : 0; x != 0; x = p->decls.data[x].prev_named) {
        if (p->decls.data[x].kind == DeclKind::Concept) return x;
    }
    return 0;
}

// In how many brackets each of the `n` tokens at `seq` stands, one that closes a bracket still inside it. A '<' is a bracket where
// the parser read template arguments after it, and a '>' closes only such a one: others compare. Null if the brackets do not match.
static const u32* bracket_levels(Sema* s, const u32* seq, u32 n) {
    u32* levels = push_array<u32>(&s->scratch, n);
    bool angle[64] = {};
    u32 open = 0;
    for (u32 i = 0; i < n; ++i) {
        const PpToken& t = tok_at(s, seq[i]);
        levels[i] = open;
        const bool less = t.kind == Tok::Less && s->p->closers.find(seq[i]) != nullptr;
        if (less || t.kind == Tok::LParen || t.kind == Tok::LSquare || t.kind == Tok::LBrace) {
            if (open == 64) return nullptr;
            angle[open++] = less;
        } else if (t.kind == Tok::RParen || t.kind == Tok::RSquare || t.kind == Tok::RBrace) {
            if (open == 0 || angle[open - 1]) return nullptr;
            --open;
        } else {
            for (u32 closed = angles_closed(t); closed != 0 && open != 0 && angle[open - 1]; --closed) --open;
        }
    }
    return open == 0 ? levels : nullptr;
}

// A token that is a '>' alone, the nearest one before the name of concept `decl` (as a rule the one that ends its head); 0 if there is none near.
static u32 lone_greater(const Sema* s, u32 decl) {
    u32 tok = s->p->decls.data[decl].tok;
    for (u32 steps = 0; steps < 4096 && tok != 0 && angles_closed(tok_at(s, tok)) != 1; ++steps) --tok;
    return angles_closed(tok_at(s, tok)) == 1 ? tok : 0;
}

// The arguments of a concept: the tokens given for each of its parameters.
struct ConceptArgs {
    u32 params[8];
    const u32* toks[8];
    u32 counts[8];
    u32 count;
};
UC_ASSERT_PLAIN_DATA(ConceptArgs);

// Adds the default argument of each parameter of the `param_count` of concept `decl` that nothing is given for, those before it replaced in it.
// False if one is not a type's or has none.
static bool add_default_arguments(Sema* s, u32 decl, ConceptArgs* args, u32 param_count) {
    const Parser* p = s->p;
    for (; args->count < param_count; ++args->count) {
        const u32 param = args->params[args->count];
        const DeclSyntax* sx = p->decls.data[param].kind == DeclKind::TemplateTypeParam ? syntax_or_null(s, param) : nullptr;
        if (sx == nullptr || sx->spec_end <= sx->spec_first) return false;
        // (The first '>' of a ">>" that ends the head too is its own.)
        const u32 greater = angles_closed(tok_at(s, sx->spec_end)) == 2 ? lone_greater(s, decl) : 0;
        u32 most = sx->spec_end - sx->spec_first + 1;
        for (u32 i = 0; i < args->count; ++i) most += (sx->spec_end - sx->spec_first) * args->counts[i];
        if (most > 4096) return false;
        u32* toks = push_array<u32>(&s->scratch, most);
        u32 n = 0;
        for (u32 t = sx->spec_first; t < sx->spec_end; ++t) {
            u32 which = args->count;
            for (u32 i = 0; i < args->count && tok_at(s, t).kind == Tok::Identifier; ++i) {
                if (p->decls.data[args->params[i]].name == tok_at(s, t).ident) which = i;
            }
            if (which == args->count) toks[n++] = t;
            for (u32 i = 0; which < args->count && i < args->counts[which]; ++i) toks[n++] = args->toks[which][i];
        }
        if (greater != 0) toks[n++] = greater;
        args->toks[args->count] = toks;
        args->counts[args->count] = n;
    }
    return true;
}

// Whether the constraint-expression of concept `decl`, the `n` tokens at `toks` with the arguments in place, was put in `out` before.
static bool was_followed(Sema* s, const Normalized* out, u32 decl, const u32* toks, u32 n) {
    for (u32 i = 0; i < out->followed_count; ++i) {
        const FollowedConcept& f = out->followed[i];
        if (f.decl != decl || f.count != n) continue;
        bool same = true;
        for (u32 k = 0; k < n && same; ++k) same = f.toks[k] == toks[k] || (kw_at(s, toks[k]) != Kw::auto_ && same_tokens(s, f.toks[k], toks[k], 1));
        if (same) return true;
    }
    return false;
}

static bool joins_constraints(const Sema* s, u32 tok) { return tok_is(s, tok, Tok::AmpAmp) || tok_is(s, tok, Tok::PipePipe); }

// The tokens from `begin` to `end` of a concept's constraint-expression, each of its `param_count` parameters replaced by what is given for it,
// put at `dest`: how many, ~0 where there is no place for them in `cap`. A pack, the last parameter where `pack`, is given the whole rest of
// the arguments: "T..." becomes their list, and the T of what is repeated, "Int<T> && ...", the one pack expanded there, or that list.
static u32 put_concept_arguments(Sema* s, u32 begin, u32 end, const ConceptArgs& args, u32 param_count, bool pack, u32* dest, u32 cap) {
    const Parser* p = s->p;
    u32 len = 0;
    for (u32 t = begin; t < end; ++t) {
        const PpToken& tt = tok_at(s, t);
        u32 which = param_count;
        for (u32 k = 0; k < param_count && tt.kind == Tok::Identifier; ++k) {
            if (p->decls.data[args.params[k]].name == tt.ident) which = k;
        }
        u32 count = which < param_count ? args.counts[which] : 1;
        if (pack && which + 1 == param_count) {
            const u32* given = args.toks[which];
            if (tok_is(s, t + 1, Tok::Ellipsis)) {
                ++t;
                // (Of nothing the comma before it goes too, or the one after it.)
                if (count == 0 && len != 0 && tok_is(s, dest[len - 1], Tok::Comma))
                    --len;
                else if (count == 0 && tok_is(s, t + 1, Tok::Comma))
                    ++t;
            } else if (count > 1 && tok_is(s, given[count - 1], Tok::Ellipsis)) {
                Temp temp = temp_begin(&s->scratch);
                const u32* levels = bracket_levels(s, given, count);
                bool one = levels != nullptr;
                for (u32 i = 0; i < count && one; ++i) one = levels[i] != 0 || !tok_is(s, given[i], Tok::Comma);
                temp_end(temp);
                if (one) --count;
            }
        }
        if (count > cap - len) return ~0u;
        for (u32 i = 0; i < count; ++i) dest[len++] = which < param_count ? args.toks[which][i] : t;
    }
    return len;
}

// Whether the `n` tokens at `seq`, whose bracket depths are `levels`, are a fold, "Int<T> && ..." or "... || C<T>", which is one constraint
// before C++26.
static bool is_fold(const Sema* s, const u32* seq, const u32* levels, u32 n) {
    const auto joins = [&](u32 i) { return levels[i] == 0 && joins_constraints(s, seq[i]); };
    bool found = false;
    for (u32 i = 0; i < n && !found; ++i)
        found = levels[i] == 0 && tok_is(s, seq[i], Tok::Ellipsis) && ((i != 0 && joins(i - 1)) || (i + 1 < n && joins(i + 1)));
    return found;
}

static void normalize_into(Sema* s, u32 scope, const u32* seq, u32 n, Normalized* out, u32 depth) {
    if (out->failed) return;
    // (A concept within another is two deeper, or three: "random_access_range" is some fifteen concepts deep.)
    if (n == 0 || depth > 128) {
        out->failed = true;
        return;
    }
    // (Wholly in parentheses: what is inside.)
    if (n >= 2 && tok_is(s, seq[0], Tok::LParen) && tok_is(s, seq[n - 1], Tok::RParen)) {
        int level = 0;
        u32 close = 0;
        for (u32 i = 0; i < n && close == 0; ++i) {
            Tok k = tok_at(s, seq[i]).kind;
            if (k == Tok::LParen) ++level;
            if (k == Tok::RParen && --level == 0) close = i;
        }
        if (close == n - 1) {
            normalize_into(s, scope, seq + 1, n - 2, out, depth + 1);
            return;
        }
    }
    // A conjunction: each operand in turn. (A disjunction is taken whole, as one atom, which `subsumes` takes apart.)
    const u32* levels = bracket_levels(s, seq, n);
    if (levels == nullptr) {
        out->failed = true;
        return;
    }
    u32 cuts[32] = {};
    u32 cut_count = 0;
    bool disjunction = false;
    for (u32 i = 0; i < n; ++i) {
        const Tok k = tok_at(s, seq[i]).kind;
        if (levels[i] != 0) continue;
        if (k == Tok::PipePipe) disjunction = true;
        if (k == Tok::AmpAmp) {
            if (cut_count == 32) {
                out->failed = true;
                return;
            }
            cuts[cut_count++] = i;
        }
    }
    // (A fold, "(C<T> && ...)", is one constraint. From C++26 on two are ordered by what each repeats.)
    const bool whole = cut_count == 1 && ((cuts[0] == n - 2 && tok_is(s, seq[n - 1], Tok::Ellipsis)) || (cuts[0] == 1 && tok_is(s, seq[0], Tok::Ellipsis)));
    const bool fold = s->p->cxx26 ? whole : is_fold(s, seq, levels, n);
    if (cut_count != 0 && !disjunction && !fold) {
        u32 from = 0;
        for (u32 c = 0; c <= cut_count; ++c) {
            u32 to = c < cut_count ? cuts[c] : n;
            normalize_into(s, scope, seq + from, to - from, out, depth + 1);
            from = to + 1;
        }
        return;
    }
    // A concept-id, "C<A, B>" (its name qualified or not): its concept's constraint-expression,
    // each parameter replaced by its argument.
    u32 at = 0;
    if (at < n && tok_is(s, seq[at], Tok::ColonColon)) ++at;
    while (at + 2 < n && tok_at(s, seq[at]).kind == Tok::Identifier && tok_is(s, seq[at + 1], Tok::ColonColon)) at += 2;
    u32 concept_decl = 0;
    if (!disjunction && !fold && at + 2 < n && tok_at(s, seq[at]).kind == Tok::Identifier && tok_is(s, seq[at + 1], Tok::Less) &&
        angles_closed(tok_at(s, seq[n - 1])) != 0) {
        // (The one the parser found: "X::C<T>", and a "C<T>" that a using-directive or a using-declaration brings in.)
        concept_decl = named_concept(s->p, seq[at] < s->p->tok_ref.count ? s->p->tok_ref.data[seq[at]] : 0);
        if (concept_decl == 0 && at == 0) concept_decl = concept_named(s, scope, tok_at(s, seq[at]).ident);
    }
    const Parser* p = s->p;
    ConceptArgs args = {};
    u32 param_count = 0;
    bool usable = concept_decl != 0;
    bool pack = false;  // (of the last parameter)
    for (u32 c = usable ? p->decls.data[concept_decl].first_child : 0; c != 0 && usable; c = p->decls.data[c].next) {
        DeclKind k = p->decls.data[c].kind;
        if (k != DeclKind::TemplateTypeParam && k != DeclKind::TemplateValueParam && k != DeclKind::TemplateTemplateParam) continue;
        if (param_count == 8 || pack) usable = false;
        pack = pack || (p->decls.data[c].flags & kDeclPack) != 0;
        if (usable) args.params[param_count++] = c;
    }
    // (A ">>" that closes an inner list and this one is written as two tokens.)
    const u32 greater = usable ? lone_greater(s, concept_decl) : 0;
    if (greater != 0 && levels[n - 1] == 2 && angles_closed(tok_at(s, seq[n - 1])) == 2) {
        u32* split = push_array<u32>(&s->scratch, n + 1);
        for (u32 i = 0; i + 1 < n; ++i) split[i] = seq[i];
        split[n - 1] = greater;
        split[n] = greater;
        normalize_into(s, scope, split, n + 1, out, depth + 1);
        return;
    }
    // The arguments, split at the commas between them; the list closes on the last token.
    if (usable && param_count != 0) {
        u32 from = at + 2;
        for (u32 i = at + 2; i < n && usable; ++i) {
            const bool closes_list = i == n - 1;
            if (levels[i] == 0) {  // (closed before the end: "C<T> == D<U>")
                usable = false;
                break;
            }
            if ((levels[i] == 1 && tok_is(s, seq[i], Tok::Comma) && !(pack && args.count + 1 == param_count)) || closes_list) {
                if (args.count == 8 || (closes_list && levels[i] != 1)) {
                    usable = false;
                    break;
                }
                args.toks[args.count] = seq + from;
                args.counts[args.count++] = i - from;
                from = i + 1;
            }
        }
    }
    if (usable && pack && args.count < param_count) {
        // (Nothing is given for the pack.)
        usable = add_default_arguments(s, concept_decl, &args, param_count - 1);
        args.toks[param_count - 1] = seq;
        args.count = param_count;
    }
    if (usable && param_count != 0 && args.count <= param_count && add_default_arguments(s, concept_decl, &args, param_count)) {
        // The constraint-expression's tokens: from after "=" to the ";".
        const Decl& cd = p->decls.data[concept_decl];
        u32 begin = 0;
        for (u32 t = cd.tok + 1; t < cd.tok + 8 && t < p->toks.count && begin == 0; ++t) {
            if (tok_is(s, t, Tok::Equal)) begin = t + 1;
        }
        u32 end = 0;
        int nest = 0;
        for (u32 t = begin; begin != 0 && t < p->toks.count && t < begin + 4096 && end == 0; ++t) {
            Tok k = tok_at(s, t).kind;
            if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) ++nest;
            if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) --nest;
            if (nest == 0 && k == Tok::Semi) end = t;
        }
        if (end > begin) {
            u32 first = out->tok_count;
            const u32 put = put_concept_arguments(s, begin, end, args, param_count, pack, out->toks + first, out->tok_cap - first);
            if (put == ~0u) out->failed = true;
            if (!out->failed) {
                // (The concept's own scope for the names inside it.)
                u32 inner_scope = p->decls.data[concept_decl].scope;
                const u32 len = put;
                // Copied out first: what it expands to is put after it.
                u32* copy = push_array<u32>(&s->scratch, len);
                for (u32 i = 0; i < len; ++i) copy[i] = out->toks[first + i];
                // (Asked again with the same arguments, it adds nothing. The iterator concepts of a standard library ask for the simple ones
                // some thousand times.)
                if (was_followed(s, out, concept_decl, copy, len)) return;
                if (out->followed_count < kMostAtoms) out->followed[out->followed_count++] = FollowedConcept{concept_decl, len, copy};
                ++out->in_concept;
                const u32 outer = out->origin;
                out->origin = concept_decl;
                normalize_into(s, inner_scope, copy, len, out, depth + 1);
                out->origin = outer;
                --out->in_concept;
            }
            return;
        }
    }
    // An atom.
    if (out->count == kMostAtoms || out->tok_count + n > out->tok_cap) {
        out->failed = true;
        return;
    }
    out->starts[out->count] = out->tok_count;
    out->counts[out->count] = n;
    out->scopes[out->count] = scope;
    out->written[out->count] = out->in_concept == 0;
    out->origins[out->count] = out->origin;
    ++out->count;
    const Array<u32>& refs = s->p->tok_ref;
    const auto named = [&](u32 tok) { return tok < refs.count && tok_at(s, tok).kind == Tok::Identifier ? refs.data[tok] : 0; };
    for (u32 i = 0; i < n; ++i) {
        // (Without the namespaces a name is qualified with: "std::less" in a clause is the "less" of the library's own concept.)
        const bool first = i == 0 || (tok_at(s, seq[i - 1]).kind != Tok::Identifier && angles_closed(tok_at(s, seq[i - 1])) == 0);
        if (first && i + 1 < n && tok_is(s, seq[i], Tok::ColonColon) && named(seq[i + 1]) != 0) continue;  // ("::std::less")
        const u32 space = i + 2 < n && tok_is(s, seq[i + 1], Tok::ColonColon) ? named(seq[i]) : 0;
        if (space != 0 && s->p->decls.data[space].kind == DeclKind::Namespace && named(seq[i + 2]) != 0) {
            ++i;
            continue;
        }
        out->toks[out->tok_count++] = seq[i];
    }
    out->counts[out->count - 1] = out->tok_count - out->starts[out->count - 1];
}

// Whether the names at tokens `x` and `y`, which are spelled alike, are certainly those of two namespaces, "a::less" and "b::less".
static bool of_two_namespaces(const Sema* s, u32 x, u32 y) {
    const Parser* p = s->p;
    const u32 one = x < p->tok_ref.count ? p->tok_ref.data[x] : 0;
    const u32 other = y < p->tok_ref.count ? p->tok_ref.data[y] : 0;
    if (one == 0 || other == 0 || one == other) return false;
    const Decl& a = p->decls.data[one];
    const Decl& b = p->decls.data[other];
    if (a.scope == b.scope || a.kind == DeclKind::UsingDecl || b.kind == DeclKind::UsingDecl) return false;
    return p->scopes.data[a.scope].kind == ScopeKind::Namespace && p->scopes.data[b.scope].kind == ScopeKind::Namespace;
}

// Whether the atom of the `n` tokens at `toks` may hold constraints that are not told apart in it: a disjunction, or one that ends in
// template arguments and may be a concept that was not followed, "C<T>". Not "is_x_v<T>", a variable that the parser found.
static bool may_hold_more(const Sema* s, const u32* toks, u32 n) {
    // (One inside brackets, "requires { requires A<T> || B<T>; }", is of an expression that is one atom.)
    u32 open = 0;
    bool joined = false;
    for (u32 i = 0; i < n; ++i) {
        const Tok k = tok_at(s, toks[i]).kind;
        if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) ++open;
        if (open != 0 && (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace)) --open;
        if (open != 0) continue;
        // (A fold is one atom before C++26.)
        if (!s->p->cxx26 && k == Tok::Ellipsis && ((i != 0 && joins_constraints(s, toks[i - 1])) || (i + 1 < n && joins_constraints(s, toks[i + 1]))))
            return false;
        joined = joined || k == Tok::PipePipe;
    }
    if (joined) return true;
    if (n == 0 || angles_closed(tok_at(s, toks[n - 1])) == 0 || tok_is(s, toks[0], Tok::Exclaim)) return false;  // ("!C<T>" is one atom)
    u32 at = tok_is(s, toks[0], Tok::ColonColon) ? 1 : 0;
    while (at + 2 < n && tok_at(s, toks[at]).kind == Tok::Identifier && tok_is(s, toks[at + 1], Tok::ColonColon)) at += 2;
    if (at + 1 >= n || tok_at(s, toks[at]).kind != Tok::Identifier || !tok_is(s, toks[at + 1], Tok::Less)) return true;
    const u32 named = toks[at] < s->p->tok_ref.count ? s->p->tok_ref.data[toks[at]] : 0;
    return named == 0 || (s->p->decls.data[named].kind != DeclKind::VarTemplate && s->p->decls.data[named].kind != DeclKind::Var);
}

// Whether token `tok` stands in the constraint-expression of concept `decl`, not in an argument put in place of a parameter.
static bool in_concept_body(const Sema* s, u32 decl, u32 tok) {
    const u32 from = s->p->decls.data[decl].tok;
    if (tok <= from || tok - from > 4096) return false;
    int nest = 0;
    for (u32 t = from; t < tok; ++t) {
        const Tok k = tok_at(s, t).kind;
        if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) ++nest;
        if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) --nest;
        if (nest == 0 && k == Tok::Semi) return false;
    }
    return true;
}

// Whether atom `j` of `a` and atom `i` of `b` are written alike. One that stands in a clause itself is
// an expression of its own, no constraint of the other's, [temp.constr.atomic]/2, "requires (sizeof(T) >= 4)" twice; but not told so of
// one that may_hold_more.
static bool same_atom(Sema* s, const Normalized* a, u32 j, const Normalized* b, u32 i) {
    const u32 n = b->counts[i];
    if (a->counts[j] != n) return false;
    // (Two concepts' expressions are two, however alike they read: "A = true" and the "true" of "B = A<T> && true".)
    if (a->origins[j] != 0 && b->origins[i] != 0 && a->origins[j] != b->origins[i]) return false;
    const u32* x = a->toks + a->starts[j];
    const u32* y = b->toks + b->starts[i];
    const Normalized* levelled = a->params != nullptr ? a : b;
    for (u32 k = 0; k < n && levelled->params != nullptr; ++k) {
        if (kw_at(s, x[k]) == Kw::auto_) return false;
        for (u32 i2 = 0; i2 < levelled->param_count; ++i2) {
            if (x[k] == levelled->params[i2] || y[k] == levelled->params[i2]) return false;
        }
    }
    bool shared = (!a->written[j] && !b->written[i]) || may_hold_more(s, x, n);
    for (u32 k = 0; k < n; ++k) {
        // (An "auto" stands for the parameter it was invented for: the same token, not one written alike.)
        if (x[k] != y[k] && (kw_at(s, x[k]) == Kw::auto_ || !same_tokens(s, x[k], y[k], 1))) return false;
        if (x[k] != y[k] && tok_at(s, x[k]).kind == Tok::Identifier && of_two_namespaces(s, x[k], y[k])) return false;
        // (Written twice in one concept, "A<T> && true && true": two. Not told by a '>', which may be one that lone_greater found.)
        if (x[k] != y[k] && angles_closed(tok_at(s, x[k])) == 0 && a->origins[j] != 0 && a->origins[j] == b->origins[i] &&
            in_concept_body(s, a->origins[j], x[k]))
            return false;
        shared = shared || (x[k] == y[k] && tok_at(s, x[k]).kind != Tok::Identifier);
    }
    return shared;
}

// The operands of the atom at `at` of `from`, if it is a disjunction: where each begins in its tokens and ends. 0 if it is none, or a
// fold, "(C<T> || ...)", which is one constraint.
static u32 disjunction_operands(Sema* s, const Normalized* from, u32 at, u32* begins, u32* ends, u32 max) {
    const u32* toks = from->toks + from->starts[at];
    const u32 n = from->counts[at];
    Temp temp = temp_begin(&s->scratch);
    const u32* levels = bracket_levels(s, toks, n);
    u32 count = 0;
    u32 begin = 0;
    bool read = levels != nullptr;
    for (u32 i = 0; i <= n && read; ++i) {
        if (i < n && (levels[i] != 0 || !tok_is(s, toks[i], Tok::PipePipe))) continue;
        if (count == max || i == begin || (i == begin + 1 && tok_is(s, toks[begin], Tok::Ellipsis))) {
            read = false;
            break;
        }
        begins[count] = begin;
        ends[count++] = i;
        begin = i + 1;
    }
    temp_end(temp);
    return read && count > 1 ? count : 0;
}

// Atom `at` of `from`, or of that its tokens from `begin` to `end`, normalized onto the end of `out`.
static void append_normalized(Sema* s, const Normalized* from, u32 at, u32 begin, u32 end, Normalized* out) {
    out->in_concept = from->written[at] ? 0 : 1;
    out->origin = from->origins[at];
    if (from->params != nullptr) {
        out->params = from->params;
        out->param_count = from->param_count;
    }
    normalize_into(s, from->scopes[at], from->toks + from->starts[at] + begin, end - begin, out, 0);
}

static Normalized normalized_begin(Sema* s) {
    Normalized out = {};
    out.tok_cap = 32768;
    out.toks = push_array<u32>(&s->scratch, out.tok_cap);
    out.starts = push_array<u32>(&s->scratch, kMostAtoms);
    out.counts = push_array<u32>(&s->scratch, kMostAtoms);
    out.scopes = push_array<u32>(&s->scratch, kMostAtoms);
    out.written = push_array<bool>(&s->scratch, kMostAtoms);
    out.origins = push_array<u32>(&s->scratch, kMostAtoms);
    out.followed = push_array<FollowedConcept>(&s->scratch, kMostAtoms);
    return out;
}

// Whether atom `at` of `from` is "(P op ...)" or "(... op P)" of `op`, "&&" or "||": where the tokens of P are among its own.
static bool repeated_by_fold(Sema* s, const Normalized* from, u32 at, Tok op, u32* begin, u32* end) {
    const u32* toks = from->toks + from->starts[at];
    const u32 n = from->counts[at];
    if (n < 3) return false;
    const bool right = tok_is(s, toks[n - 1], Tok::Ellipsis) && tok_is(s, toks[n - 2], op);
    const bool left = tok_is(s, toks[0], Tok::Ellipsis) && tok_is(s, toks[1], op);
    *begin = left ? 2 : 0;
    *end = right ? n - 2 : n;
    if (right == left) return false;
    Temp temp = temp_begin(&s->scratch);
    const u32* levels = bracket_levels(s, toks, n);
    bool alone = levels != nullptr;
    for (u32 i = *begin; i < *end && alone; ++i) alone = levels[i] != 0 || !tok_is(s, toks[i], op);
    temp_end(temp);
    return alone;
}

static int subsumes(Sema* s, const Normalized* a, const Normalized* b, u32* steps);

// Whether atom `j` of `a` and atom `i` of `b` are folds by the same operator and what the first repeats subsumes what the second does, as it is from
// C++26 on. -1 if that is not told.
static int fold_subsumes(Sema* s, const Normalized* a, u32 j, const Normalized* b, u32 i, u32* steps) {
    u32 begins[2] = {};
    u32 ends[2] = {};
    bool found = false;
    for (u32 k = 0; k < 2 && !found; ++k) {
        const Tok op = k == 0 ? Tok::AmpAmp : Tok::PipePipe;
        found = repeated_by_fold(s, a, j, op, &begins[0], &ends[0]) && repeated_by_fold(s, b, i, op, &begins[1], &ends[1]);
    }
    if (!found) return 0;
    Temp temp = temp_begin(&s->scratch);
    Normalized x = normalized_begin(s);
    Normalized y = normalized_begin(s);
    append_normalized(s, a, j, begins[0], ends[0], &x);
    append_normalized(s, b, i, begins[1], ends[1], &y);
    const int one = x.failed || y.failed ? -1 : subsumes(s, &x, &y, steps);
    temp_end(temp);
    return one;
}

constexpr u32 kMostSubsumptionSteps = 65536;  // (each disjunction doubles them, or more)

// Whether the constraint `a` subsumes `b`, [temp.constr.order]: whichever operand holds of each disjunction in `a`, every atom of `b` is
// one of `a`'s, or is a disjunction with an operand of which that is so. -1 if that takes more than `*steps`, or a part is not read.
static int subsumes(Sema* s, const Normalized* a, const Normalized* b, u32* steps) {
    if (*steps == 0) return -1;
    --*steps;
    constexpr u32 kMostOperands = 16;
    u32 begins[kMostOperands] = {};
    u32 ends[kMostOperands] = {};
    // (What of `b` a concept of `a` says as it stands, a whole disjunction too, needs no operand looked at: each disjunction of `a` taken
    // apart for the sake of those would double the steps.)
    bool splits = false;
    for (u32 j = 0; j < a->count && !splits; ++j) splits = disjunction_operands(s, a, j, begins, ends, kMostOperands) != 0;
    if (splits) {
        Temp temp = temp_begin(&s->scratch);
        Normalized rest = normalized_begin(s);
        for (u32 i = 0; i < b->count; ++i) {
            bool said = false;
            for (u32 j = 0; j < a->count && !said && !b->written[i]; ++j) said = !a->written[j] && same_atom(s, a, j, b, i);
            if (!said) append_normalized(s, b, i, 0, b->counts[i], &rest);
        }
        const bool fewer = !rest.failed && rest.count < b->count;
        const int told = fewer && rest.count != 0 ? subsumes(s, a, &rest, steps) : 1;
        temp_end(temp);
        if (fewer) return told;
    }
    for (u32 j = 0; j < a->count; ++j) {
        const u32 operands = disjunction_operands(s, a, j, begins, ends, kMostOperands);
        if (operands == 0) continue;
        int all = 1;
        for (u32 o = 0; o < operands && all == 1; ++o) {
            Temp temp = temp_begin(&s->scratch);
            Normalized with = normalized_begin(s);
            for (u32 k = 0; k < a->count; ++k) append_normalized(s, a, k, k == j ? begins[o] : 0, k == j ? ends[o] : a->counts[k], &with);
            all = with.failed ? -1 : subsumes(s, &with, b, steps);
            temp_end(temp);
        }
        return all;
    }
    for (u32 i = 0; i < b->count; ++i) {
        const u32 operands = disjunction_operands(s, b, i, begins, ends, kMostOperands);
        int found = 0;
        for (u32 j = 0; j < a->count && operands == 0 && found == 0; ++j) {
            found = same_atom(s, a, j, b, i) ? 1 : 0;
            if (found == 0 && s->p->cxx26) found = fold_subsumes(s, a, j, b, i, steps);
        }
        for (u32 o = 0; o < operands && found != 1; ++o) {
            Temp temp = temp_begin(&s->scratch);
            Normalized operand = normalized_begin(s);
            append_normalized(s, b, i, begins[o], ends[o], &operand);
            const int one = operand.failed ? -1 : subsumes(s, a, &operand, steps);
            if (one != 0) found = one;
            temp_end(temp);
        }
        if (found != 1) return found;
    }
    return 1;
}

// Whether each atom of `c`, and of the operands of a disjunction in it, is one that may_hold_more is not said of.
static bool atoms_are_told(Sema* s, const Normalized* c, u32 depth) {
    constexpr u32 kMostOperands = 16;
    u32 begins[kMostOperands] = {};
    u32 ends[kMostOperands] = {};
    bool told = !c->failed && depth < 8;
    for (u32 i = 0; i < c->count && told; ++i) {
        const u32 operands = disjunction_operands(s, c, i, begins, ends, kMostOperands);
        if (operands == 0) told = !may_hold_more(s, c->toks + c->starts[i], c->counts[i]);
        for (u32 o = 0; o < operands && told; ++o) {
            Temp temp = temp_begin(&s->scratch);
            Normalized operand = normalized_begin(s);
            append_normalized(s, c, i, begins[o], ends[o], &operand);
            told = atoms_are_told(s, &operand, depth + 1);
            temp_end(temp);
        }
    }
    return told;
}

// Which of two normalized constraints subsumes the other: -1 if `a`, 1 if `b`, 0 if neither, both or not told.
static int subsumption_order(Sema* s, const Normalized* a, const Normalized* b) {
    if (a->failed || b->failed) return 0;
    u32 steps = kMostSubsumptionSteps;
    const int a_over_b = subsumes(s, a, b, &steps);
    const int b_over_a = a_over_b >= 0 ? subsumes(s, b, a, &steps) : -1;
    if (b_over_a < 0 || a_over_b == b_over_a) return 0;
    return a_over_b == 1 ? -1 : 1;
}

// Function `fn`'s trailing requires-clause normalized, into `out`.
static void normalize_trailing(Sema* s, u32 fn, Normalized* out) {
    const u32 req = trailing_requires(s, fn);
    const u32 end = req != 0 ? clause_expression_end(s, req) : 0;
    if (end <= req + 1) {
        out->failed = true;
        return;
    }
    const u32 n = end - (req + 1);
    u32* seq = push_array<u32>(&s->scratch, n);
    for (u32 i = 0; i < n; ++i) seq[i] = req + 1 + i;
    normalize_into(s, s->p->decls.data[fn].scope, seq, n, out, 0);
}

// Specialization `spec`'s constrained type parameters ("template <C T>"), each as its concept's
// constraint-expression with the parameter standing for itself, normalized into `out`.
static void normalize_param_constraints(Sema* s, u32 spec, Normalized* out) {
    const Parser* p = s->p;
    bool any = false;
    for (u32 c = p->decls.data[spec].first_child; c != 0 && !out->failed; c = p->decls.data[c].next) {
        const Decl& d = p->decls.data[c];
        if (d.kind != DeclKind::TemplateTypeParam || d.name == 0 || !is_constrained_param(s, c)) continue;
        // The concept's name stands just before the parameter's, with no arguments written.
        u32 name_tok = d.tok;
        for (u32 steps = 0; steps < 2 && name_tok > 0 && !(tok_at(s, name_tok).kind == Tok::Identifier && tok_at(s, name_tok).ident == d.name); ++steps) --name_tok;
        if (name_tok < 2 || tok_at(s, name_tok).kind != Tok::Identifier || tok_at(s, name_tok).ident != d.name) {
            out->failed = true;
            return;
        }
        u32 concept_tok = name_tok - 1;
        u32 concept_decl = named_concept(p, concept_tok < p->tok_ref.count ? p->tok_ref.data[concept_tok] : 0);
        if (concept_decl == 0 || tok_is(s, concept_tok, Tok::Greater)) {
            out->failed = true;
            return;
        }
        // Its first parameter's name, and the expression after "=" up to the ";".
        u32 first_param = 0;
        for (u32 k = p->decls.data[concept_decl].first_child; k != 0 && first_param == 0; k = p->decls.data[k].next) {
            DeclKind kind = p->decls.data[k].kind;
            if (kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam) first_param = p->decls.data[k].name;
        }
        u32 begin = 0;
        for (u32 t = p->decls.data[concept_decl].tok + 1; t < p->decls.data[concept_decl].tok + 8 && t < p->toks.count && begin == 0; ++t) {
            if (tok_is(s, t, Tok::Equal)) begin = t + 1;
        }
        u32 end = 0;
        int nest = 0;
        for (u32 t = begin; begin != 0 && t < p->toks.count && t < begin + 4096 && end == 0; ++t) {
            Tok k = tok_at(s, t).kind;
            if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) ++nest;
            if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) --nest;
            if (nest == 0 && k == Tok::Semi) end = t;
        }
        if (first_param == 0 || end <= begin || end - begin > 4096) {
            out->failed = true;
            return;
        }
        u32 len = end - begin;
        u32* copy = push_array<u32>(&s->scratch, len);
        for (u32 i = 0; i < len; ++i) {
            const PpToken& tt = tok_at(s, begin + i);
            copy[i] = tt.kind == Tok::Identifier && tt.ident == first_param ? name_tok : begin + i;
        }
        normalize_into(s, p->decls.data[concept_decl].scope, copy, len, out, 1);
        any = true;
    }
    if (!any) out->failed = true;
}

// The token that stands for template parameter `param` in a normalized constraint: its name, or the "auto" it was invented for.
// 0 for a parameter with neither.
static u32 param_token(const Sema* s, u32 param) {
    const Decl& d = s->p->decls.data[param];
    if (d.kind == DeclKind::Param) return lambda_param_auto(s, param);
    if (d.name == 0) return kw_at(s, d.tok) == Kw::auto_ ? d.tok : 0;
    // (A pack's declaration is at the token after its name.)
    u32 tok = d.tok;
    for (u32 steps = 0; steps < 2 && tok > 0 && !(tok_at(s, tok).kind == Tok::Identifier && tok_at(s, tok).ident == d.name); ++steps) --tok;
    return tok_at(s, tok).kind == Tok::Identifier && tok_at(s, tok).ident == d.name ? tok : 0;
}

// The tokens from `begin` to `end`, each that names a parameter of `own` replaced by the token at its place in `stand`.
static u32* tokens_with_params(Sema* s, u32 begin, u32 end, const Deduction* own, const u32* stand) {
    u32* seq = push_array<u32>(&s->scratch, end - begin);
    for (u32 t = begin; t < end; ++t) {
        seq[t - begin] = t;
        const PpToken& tt = tok_at(s, t);
        for (u32 i = 0; tt.kind == Tok::Identifier && i < own->count; ++i) {
            const Decl& param = s->p->decls.data[own->params[i]];
            if (param.name == tt.ident && param.kind != DeclKind::Param) seq[t - begin] = stand[i];
        }
    }
    return seq;
}

// The constraints of a function template of the parameters `own`, normalized into `out`: the concept each type parameter is written
// with ("template <C T>", "C<A> auto x"), and its requires-clauses. `stand` holds the token that stands for each parameter.
// (`cls`: the class template whose constructor it is, where its constraints are those of a deduction guide, which are the class's too.)
// (`lambda`: the lambda whose call operator it is, where that is no declaration.)
static void normalize_function_constraints(Sema* s, u32 fn, const Deduction* own, const u32* stand, Normalized* out, u32 cls = 0, u32 lambda = 0) {
    const Parser* p = s->p;
    for (u32 i = 0; i < own->count && !out->failed; ++i) {
        const u32 param = own->params[i];
        // (A pack's constraint, "C... T", is a fold over it, and two such are compared by what they repeat. Not followed beside a clause,
        // which may write the fold out.)
        const bool clause = leading_requires(s, fn) != 0 || trailing_requires(s, fn) != 0 || (cls != 0 && leading_requires(s, cls) != 0);
        if (stand[i] == 0 || ((p->decls.data[param].flags & kDeclPack) && is_constrained_param(s, param) && (clause || lambda != 0)))
            out->failed = true;
        if (out->failed || !is_constrained_param(s, param)) continue;
        u32 less = 0;
        u32 args_end = 0;
        const u32 word = param_constraint_word(s, param, &less, &args_end);
        u32 concept_tok = less != 0 ? less - 1 : p->decls.data[param].name != 0 ? param_token(s, param) - 1 : p->decls.data[param].tok - (kw_at(s, p->decls.data[param].tok) == Kw::auto_ ? 1 : 0);
        if (less == 0 && tok_is(s, concept_tok, Tok::Ellipsis)) --concept_tok;
        if (less == 0 && p->decls.data[param].kind == DeclKind::Param) concept_tok = lambda_param_auto(s, param) - 1;
        if (less == 0 && p->decls.data[param].kind == DeclKind::TemplateValueParam) concept_tok = syntax_or_null(s, param)->spec_end - 2;
        const u32 concept_decl = word != ~0u ? named_concept(p, concept_tok < p->tok_ref.count ? p->tok_ref.data[concept_tok] : 0) : 0;
        if (concept_decl == 0) {
            out->failed = true;
            return;
        }
        // The concept's parameters, and what is given for each: the parameter itself, then the arguments written.
        ConceptArgs args = {};
        u32 name_count = 0;
        bool pack = false;  // (of the last)
        for (u32 k = p->decls.data[concept_decl].first_child; k != 0; k = p->decls.data[k].next) {
            if (!is_template_param(p->decls.data[k].kind)) continue;
            if (name_count == 8 || pack) {
                out->failed = true;
                return;
            }
            pack = (p->decls.data[k].flags & kDeclPack) != 0;
            args.params[name_count++] = k;
        }
        // (One that begins the pack itself, with others after it, is not followed, nor is a pack of such.)
        if (pack && ((name_count == 1 && less != 0) || (p->decls.data[param].flags & kDeclPack))) {
            out->failed = true;
            return;
        }
        args.toks[0] = &stand[i];
        args.counts[0] = 1;
        u32 have = 1;
        u32 from = less + 1;
        int nest = 0;
        for (u32 t = less + 1; less != 0 && t < args_end; ++t) {
            const Tok k = tok_at(s, t).kind;
            const bool last = t + 1 == args_end;
            if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace || k == Tok::Less) ++nest;
            const int closed = static_cast<int>(angles_closed(tok_at(s, t)));
            if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) --nest;
            // (A ">>" closes two lists: of the last, the first '>' is the argument's.)
            const u32 greater = last && nest == 1 && closed == 2 ? lone_greater(s, concept_decl) : 0;
            nest -= greater != 0 ? 1 : last && closed == 1 ? 0 : closed;
            if (nest < 0 || (last && nest != 0) || have > 8) break;
            if (!last && (nest != 0 || k != Tok::Comma || (pack && have + 1 == name_count))) continue;
            if (have == 8) {
                have = 9;
                break;
            }
            u32* arg = tokens_with_params(s, from, greater != 0 ? t + 1 : t, own, stand);
            if (greater != 0) arg[t - from] = greater;
            args.toks[have] = arg;
            args.counts[have++] = (greater != 0 ? t + 1 : t) - from;
            from = t + 1;
        }
        // Its constraint-expression: from after "=" to the ";".
        u32 begin = 0;
        for (u32 t = p->decls.data[concept_decl].tok + 1; t < p->decls.data[concept_decl].tok + 8 && t < p->toks.count && begin == 0; ++t) {
            if (tok_is(s, t, Tok::Equal)) begin = t + 1;
        }
        u32 end = 0;
        nest = 0;
        for (u32 t = begin; begin != 0 && t < p->toks.count && t < begin + 4096 && end == 0; ++t) {
            const Tok k = tok_at(s, t).kind;
            if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) ++nest;
            if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) --nest;
            if (nest == 0 && k == Tok::Semi) end = t;
        }
        args.count = have;
        if (pack && have < name_count && add_default_arguments(s, concept_decl, &args, name_count - 1)) {
            args.toks[name_count - 1] = args.toks[0];
            args.count = name_count;
        }
        if (have > name_count || end <= begin || !add_default_arguments(s, concept_decl, &args, name_count)) {
            out->failed = true;
            return;
        }
        u32* seq = push_array<u32>(&s->scratch, out->tok_cap);
        const u32 len = put_concept_arguments(s, begin, end, args, name_count, pack, seq, out->tok_cap);
        out->failed = out->failed || len == ~0u;
        ++out->in_concept;
        out->origin = concept_decl;
        if (!out->failed) normalize_into(s, p->decls.data[concept_decl].scope, seq, len, out, 1);
        out->origin = 0;
        --out->in_concept;
    }
    // Then the clause after the template's head and the one after the declarator.
    u32 clauses[3] = {};
    if (lambda != 0) {
        lambda_clauses(s, lambda, clauses);
    } else {
        clauses[0] = cls != 0 ? leading_requires(s, cls) : 0;
        clauses[1] = leading_requires(s, fn);
        clauses[2] = p->decls.data[fn].kind == DeclKind::Function ? trailing_requires(s, fn) : 0;
    }
    const u32 scope = lambda == 0 ? p->decls.data[fn].scope : p->nodes.data[lambda].ref != 0 ? p->decls.data[p->nodes.data[lambda].ref].scope : 0;
    for (u32 clause : clauses) {
        if (clause == 0 || out->failed) continue;
        const u32 end = clause_expression_end(s, clause);
        if (end == 0) {
            out->failed = true;
            return;
        }
        normalize_into(s, scope, tokens_with_params(s, clause + 1, end, own, stand), end - (clause + 1), out, 0);
    }
}

// Whether the clause at `clause` asks for a fold written in it, "requires (Int<P> && ...) && X".
static bool clause_folds(Sema* s, u32 clause) {
    const u32 end = clause != 0 ? clause_expression_end(s, clause) : 0;
    u32 open = 0;
    bool found = false;
    for (u32 t = clause + 1; t < end; ++t) {
        const Tok k = tok_at(s, t).kind;
        if (k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) ++open;
        if (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) --open;
        if (open == 0 && k == Tok::PipePipe) return false;  // (one of two, then)
        found = found || (open == 1 && k == Tok::Ellipsis && (joins_constraints(s, t - 1) || joins_constraints(s, t + 1)));
    }
    return found;
}

// Whether each of two templates has a pack written with a concept, "template <C... P>", or asks for a fold: clang finds neither then to be the
// more constrained, whatever the concepts are and whatever else is asked, as either has a constraint that is its own.
static bool packs_constrained(Sema* s, u32 a_fn, const Deduction& a, u32 b_fn, const Deduction& b) {
    const auto any = [s](u32 fn, const Deduction& own) {
        bool found = clause_folds(s, leading_requires(s, fn)) ||
                     (s->p->decls.data[fn].kind == DeclKind::Function && clause_folds(s, trailing_requires(s, fn)));
        for (u32 i = 0; i < own.count && !found; ++i)
            found = (s->p->decls.data[own.params[i]].flags & kDeclPack) != 0 && is_constrained_param(s, own.params[i]);
        return found;
    };
    return !s->p->cxx26 && any(a_fn, a) && any(b_fn, b);
}

// What the function template `tmpl` is written in, as a member or a friend: a number that two templates have in common where as many classes of
// the same kinds are around them. where that differs, a parameter of the one is of another level than the other's for clang, and no constraint
// on it the same: one that names no parameter still is.
static u32 classes_around(const Sema* s, u32 tmpl) {
    const Parser* p = s->p;
    u32 told = 0;
    u32 plain = 0;
    u32 shift = 0;
    for (u32 at = p->decls.data[tmpl].parent; at != 0 && shift < 32; at = p->decls.data[at].parent) {
        const Decl& d = p->decls.data[at];
        if (d.kind != DeclKind::Class) continue;
        if (p->decls.data[d.parent].kind == DeclKind::ClassTemplate || (d.flags & kDeclSpecialization)) {
            told |= plain | (is_explicit_specialization(s, at) ? 2u : 1u) << shift;
        } else {
            plain |= 3u << shift;  // (a class that is no template counts only where one is around it)
        }
        shift += 2;
    }
    return told;
}

// Of two function templates of like parameters, both constrained, the one whose constraints subsume the other's
// ([temp.constr.order]): -1 if `a_fn`'s, 1 if `b_fn`'s, 0 if neither, both or not told.
static int function_constraints_order(Sema* s, u32 a_fn, const Deduction* a_own, u32 b_fn, const Deduction* b_own, u32 a_cls = 0, u32 b_cls = 0,
                                      bool levels_differ = false) {
    if (packs_constrained(s, a_fn, *a_own, b_fn, *b_own)) return 0;
    Temp temp = temp_begin(&s->scratch);
    Normalized a = normalized_begin(s);
    Normalized b = normalized_begin(s);
    // (The parameters of both are `a`'s, place by place.)
    u32* stand = push_array<u32>(&s->scratch, a_own->count + 1);
    for (u32 i = 0; i < a_own->count; ++i) {
        stand[i] = param_token(s, a_own->params[i]);
        if (stand[i] == 0) stand[i] = param_token(s, b_own->params[i]);
    }
    if (levels_differ) {
        a.params = stand;
        a.param_count = a_own->count;
    }
    normalize_function_constraints(s, a_fn, a_own, stand, &a, a_cls);
    if (!a.failed) normalize_function_constraints(s, b_fn, b_own, stand, &b, b_cls);
    const int order = subsumption_order(s, &a, &b);
    temp_end(temp);
    return order;
}

// Whether `a` has an atom that certainly is none of `b`'s and that nothing in `b` implies: one that is no disjunction and no concept
// that was not looked into, and that is not written alike or at one place with any of `b`'s, but for the parameters in `stand`.
static bool has_own_atom(Sema* s, const Normalized* a, const Normalized* b, const u32* stand, u32 stand_count) {
    // (Or a parameter's "auto", the token it was invented for.)
    const auto is_parameter = [&](u32 tok) {
        bool found = kw_at(s, tok) == Kw::auto_;
        for (u32 x = 0; x < stand_count && !found; ++x) found = stand[x] == tok;
        return found;
    };
    for (u32 i = 0; i < a->count; ++i) {
        const u32* atom = a->toks + a->starts[i];
        const u32 n = a->counts[i];
        bool own = n != 0 && !may_hold_more(s, atom, n);
        for (u32 j = 0; j < b->count && own; ++j) {
            const u32* other = b->toks + b->starts[j];
            if (may_hold_more(s, other, b->counts[j])) own = false;
            // (One constraint of two parameters, "C<T>" and "C<U>", is two.)
            bool of_another = b->counts[j] == n;
            bool another = false;
            for (u32 k = 0; k < n && of_another; ++k) {
                if (atom[k] == other[k]) continue;
                of_another = is_parameter(atom[k]) && is_parameter(other[k]);
                another = true;
            }
            if (of_another && another) continue;
            for (u32 k = 0; k < n && own; ++k) {
                if (is_parameter(atom[k])) continue;
                for (u32 x = 0; x < b->counts[j] && own; ++x) own = other[x] != atom[k];
            }
            if (same_atom(s, a, i, b, j)) own = false;
        }
        if (own) return true;
    }
    return false;
}

// Whether certainly neither of two normalized constraints is the stricter: neither implies the other, or both do.
static bool normalized_apart(Sema* s, const Normalized* a, const Normalized* b, const u32* stand, u32 stand_count) {
    if (a->failed || b->failed) return false;
    if (has_own_atom(s, a, b, stand, stand_count) && has_own_atom(s, b, a, stand, stand_count)) return true;
    if (!atoms_are_told(s, a, 0) || !atoms_are_told(s, b, 0)) return false;
    u32 steps = kMostSubsumptionSteps;
    const int over = subsumes(s, a, b, &steps);
    return over >= 0 && subsumes(s, b, a, &steps) == over;
}

// Whether two constrained function templates of like parameters have constraints that certainly make neither the more constrained: neither
// side's imply the other's, or both do.
static bool function_constraints_apart(Sema* s, u32 a_fn, const Deduction* a_own, u32 b_fn, const Deduction* b_own) {
    const Parser* p = s->p;
    if (a_own->count != b_own->count) return false;
    for (u32 i = 0; i < a_own->count; ++i) {
        const Decl& x = p->decls.data[a_own->params[i]];
        const Decl& y = p->decls.data[b_own->params[i]];
        if (x.kind != y.kind || (x.flags & kDeclPack) != (y.flags & kDeclPack)) return false;
    }
    if (packs_constrained(s, a_fn, *a_own, b_fn, *b_own)) return true;
    Temp temp = temp_begin(&s->scratch);
    Normalized a = normalized_begin(s);
    Normalized b = normalized_begin(s);
    u32* stand = push_array<u32>(&s->scratch, a_own->count + 1);
    for (u32 i = 0; i < a_own->count; ++i) {
        stand[i] = param_token(s, a_own->params[i]);
        if (stand[i] == 0) stand[i] = param_token(s, b_own->params[i]);
    }
    normalize_function_constraints(s, a_fn, a_own, stand, &a);
    if (!a.failed) normalize_function_constraints(s, b_fn, b_own, stand, &b);
    const bool apart = normalized_apart(s, &a, &b, stand, a_own->count);
    temp_end(temp);
    return apart;
}

// Whether partial specialization `spec`, whose parameters are `own`, has a requires-clause or a parameter written with a concept.
static bool spec_is_constrained(Sema* s, u32 spec, const Deduction* own) {
    bool constrained = has_requires(s, spec);
    for (u32 i = 0; i < own->count && !constrained; ++i) constrained = is_constrained_param(s, own->params[i]);
    return constrained;
}

// Of two partial specializations alike in their arguments, which is the more constrained, by
// the concepts of their type parameters: -1 if `a_spec`, 1 if `b_spec`, 0 if neither or not told.
int spec_constraint_order(Sema* s, u32 a_spec, u32 b_spec) {
    Temp temp = temp_begin(&s->scratch);
    Deduction* a_own = push_struct<Deduction>(&s->scratch);
    Deduction* b_own = push_struct<Deduction>(&s->scratch);
    deduction_begin(s, a_own, a_spec);
    deduction_begin(s, b_own, b_spec);
    if (parameter_lists_differ(s, a_own, b_own)) {  // (Not compared, [temp.func.order]/6.)
        temp_end(temp);
        return 0;
    }
    const bool a_told = spec_is_constrained(s, a_spec, a_own);
    const bool b_told = spec_is_constrained(s, b_spec, b_own);
    if (!a_told || !b_told) {
        temp_end(temp);
        return a_told == b_told ? 0 : a_told ? -1 : 1;  // (No constraint is implied by any.)
    }
    if (const int by_clauses = function_constraints_order(s, a_spec, a_own, b_spec, b_own); by_clauses != 0) {
        temp_end(temp);
        return by_clauses;
    }
    // (What only the parameters are written with does not order two that have requires-clauses as well.)
    if (has_requires(s, a_spec) || has_requires(s, b_spec) || function_constraints_apart(s, a_spec, a_own, b_spec, b_own)) {
        temp_end(temp);
        return 0;
    }
    Normalized a = normalized_begin(s);
    Normalized b = normalized_begin(s);
    normalize_param_constraints(s, a_spec, &a);
    normalize_param_constraints(s, b_spec, &b);
    const int order = subsumption_order(s, &a, &b);
    temp_end(temp);
    return order;
}

}  // namespace

int trailing_clause_order(Sema* s, u32 a_fn, u32 b_fn, bool* tied) {
    Temp temp = temp_begin(&s->scratch);
    Normalized a = normalized_begin(s);
    Normalized b = normalized_begin(s);
    normalize_trailing(s, a_fn, &a);
    normalize_trailing(s, b_fn, &b);
    const int order = subsumption_order(s, &a, &b);
    if (tied != nullptr) *tied = order == 0 && normalized_apart(s, &a, &b, nullptr, 0);
    temp_end(temp);
    return order;
}

static bool same_by_position(Sema* s, QualType x, QualType y, const Deduction& da, const Deduction& db, u32 depth);

namespace {

// Whether function template `general`'s first `argc` parameter types can be deduced from
// `special`'s: then `special` is at least as specialized. References and top-level qualifiers
// are taken off both sides first, as the language has it for this comparison.
// `swap`: two parameters, each paired with the other's other one (an operator tried with its
// operands swapped).
// `general_inst`, `special_inst`: the class instance each is a member of, if it is to be read in
// one (a base's member template beside the derived class's own).
// The function a function template declares. (A deduction guide's names its class in `target`:
// its function is its child.)
static u32 templated_function(const Parser* p, u32 tmpl) {
    const Decl& d = p->decls.data[tmpl];
    if (d.name != kNameDeductionGuide) return d.target;
    for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Function) return c;
    }
    return 0;
}

}  // namespace

// The type of the function that function template `tmpl` declares, in instance `inst` of its class; for 0 as it is written.
QualType templated_type(Sema* s, u32 tmpl, u32 inst) {
    const u32 fn = templated_function(s->p, tmpl);
    return fn == 0 ? 0 : inst != 0 ? decl_type(s, fn, inst) : decl_type_written(s, fn);
}

namespace {

// Whether one of the first `argc` parameters of function `fn` is written with the template parameter `param`.
static bool named_by_parameters(const Sema* s, u32 fn, u32 argc, u32 param) {
    const Parser* p = s->p;
    u32 at = 0;
    for (u32 c = fn != 0 ? p->decls.data[fn].first_child : 0; c != 0 && at < argc; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::Param) continue;
        ++at;
        const DeclSyntax* sx = syntax_or_null(s, c);
        if (sx == nullptr) return true;
        for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
            if (tok_at(s, tok).kind == Tok::Identifier && p->tok_ref.data[tok] == param) return true;
        }
        for (u32 tok = sx->decl_first; tok < sx->decl_end; ++tok) {
            if (tok_at(s, tok).kind == Tok::Identifier && p->tok_ref.data[tok] == param) return true;
        }
    }
    return false;
}

// deducible_from, of the function types `general_type` (template `general`'s) and `special_type`.
// (`beside`: a template whose parameters are deduced with those of `general`, a constructor template of that class template.)
static bool type_deducible_with(Sema* s, Deduction* with, u32 general, QualType general_type, QualType special_type, u32 argc, bool swap, u32 first);

bool type_deducible_from(Sema* s, u32 general, QualType general_type, QualType special_type, u32 argc, bool swap, u32 first, u32 beside) {
    Deduction d = {};
    deduction_begin(s, &d, general);
    if (beside != 0 && d.count < kMaxParams) d.count += template_params(s, beside, d.params + d.count, kMaxParams - d.count);
    return type_deducible_with(s, &d, general, general_type, special_type, argc, swap, first);
}

// Whether the pack `param`, where a parameter before says what it is, "void (*)(P...)", is what the function's parameters from `first` on
// give it too: true where it is not said, or not told.
static bool pack_agrees(Deduction* d, u32 param, const Type& fn, u32 first) {
    Sema* s = d->s;
    const int slot = slot_of(d, param);
    if (slot < 0 || d->slots[slot].kind != ArgKind::Pack) return true;
    const TArg said = d->slots[slot];
    u32 at = 0;
    for (u32 i = first; i < fn.c; ++i, ++at) {
        QualType given = canonical(s, s->type_lists.data[fn.b + i]);
        const bool pack = type_of(s, given).kind == TypeKind::PackExpansion;
        if (pack) given = canonical(s, type_of(s, given).a);
        const Type of = type_of(s, given);
        if (of.kind == TypeKind::LValueRef || of.kind == TypeKind::RValueRef) given = canonical(s, of.a);
        if (at >= pack_count(said)) return false;
        const TArg one = s->targs.data[pack_first(said) + at];
        if (one.kind != ArgKind::Type || one.type == 0) return true;
        const Type was = type_of(s, canonical(s, one.type));
        if ((was.kind == TypeKind::PackExpansion) != pack) return false;
        const QualType type = pack ? canonical(s, was.a) : canonical(s, one.type);
        if ((type & ~kQualMask) != (given & ~kQualMask)) return false;
    }
    return at == pack_count(said);
}

// type_deducible_from, with the parameters that are deduced in `with`, where nothing is deduced yet. (`general` is 0 for a lambda's.)
static bool type_deducible_with(Sema* s, Deduction* with, u32 general, QualType general_type, QualType special_type, u32 argc, bool swap, u32 first) {
    const Parser* p = s->p;
    Deduction& d = *with;
    const Type gt = general_type != 0 ? type_of(s, type_of(s, general_type).canonical) : Type{};
    const Type st = special_type != 0 ? type_of(s, type_of(s, special_type).canonical) : Type{};
    if (gt.kind != TypeKind::Function || st.kind != TypeKind::Function) return false;
    if (d.count == 0 || d.count >= kMaxParams) return false;
    d.ordering = true;
    bool non_deduced = false;
    bool pack_nested = false;
    u32 named = argc;  // how many of the function's parameters are compared
    // (One parameter asked for by itself: the pack at the end, where it is of that.)
    const auto place_in = [&](const Type& of, u32 i) {
        const bool packed =
            first != 0 && i >= of.c && of.c != 0 && type_of(s, canonical(s, s->type_lists.data[of.b + of.c - 1])).kind == TypeKind::PackExpansion;
        return packed ? of.c - 1 : i;
    };
    for (u32 i = first; i < argc; ++i) {
        // (Arguments that both take by "..." tell nothing: "f(const A<T>&, ...)" is ordered with "f(const U&, ...)" by the others.)
        if (i >= gt.c && gt.c == st.c && (gt.flags & st.flags & kTypeVariadic)) {
            named = i;
            break;
        }
        const u32 to_at = place_in(gt, i);
        const u32 from_at = place_in(st, i);
        if (to_at >= gt.c || from_at >= st.c || (swap && st.c != 2)) return false;
        QualType pattern = canonical(s, s->type_lists.data[gt.b + to_at]);
        QualType from = canonical(s, s->type_lists.data[st.b + (swap ? 1 - i : from_at)]);
        const Type pt = type_of(s, pattern);
        const Type ft = type_of(s, from);
        // A parameter pack takes whatever is left, and nothing but a pack is deduced from one:
        // so of two templates alike up to here, the one without the pack is the more specialized.
        if (pt.kind == TypeKind::PackExpansion) {
            // (Of the parameters compared the last: "(P..., T)" given one argument.)
            if (to_at + 1 != min_of(gt.c, argc)) return false;
            QualType element = canonical(s, pt.a);
            const Type et = type_of(s, element);
            if (et.kind == TypeKind::LValueRef || et.kind == TypeKind::RValueRef) element = canonical(s, et.a);
            element &= ~kQualMask;
            // ("typename Id<P>::type...": nothing is deduced from it.)
            if (type_of(s, element).kind == TypeKind::Unresolved) {
                non_deduced = true;
                pack_nested = true;
                break;
            }
            if (!is_unresolved(s, element)) break;
            if (type_of(s, element).kind == TypeKind::Param) {
                if (!pack_agrees(&d, type_of(s, element).a, st, from_at)) return false;
                break;
            }
            // (What the special one has there, or its pack repeats, must each give what the general one's pack does: "const wrap<Args>&..." is
            // not deducible from "const Args&...", nor "Ts*..." from "T (&)[N]".)
            TArg before[kMaxParams] = {};
            for (u32 k = 0; k < d.count; ++k) before[k] = d.slots[k];
            for (u32 j = from_at; j < argc && j < st.c; ++j) {
                QualType given = canonical(s, s->type_lists.data[st.b + j]);
                const bool pack = type_of(s, given).kind == TypeKind::PackExpansion;
                if (pack) given = canonical(s, type_of(s, given).a);
                const Type of = type_of(s, given);
                if (of.kind == TypeKind::LValueRef || of.kind == TypeKind::RValueRef) given = canonical(s, of.a);
                for (u32 k = 0; k < d.count; ++k) {
                    if (p->decls.data[d.params[k]].flags & kDeclPack) d.slots[k] = before[k];
                }
                if (!deduce_type(&d, element, given & ~kQualMask, 0)) return false;
                if (pack) break;
            }
            break;
        }
        if (ft.kind == TypeKind::PackExpansion) return false;
        if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) pattern = canonical(s, pt.a);
        if (ft.kind == TypeKind::LValueRef || ft.kind == TypeKind::RValueRef) from = canonical(s, ft.a);
        // (An array's qualifiers are its elements': "const T[N]" and "T[3]".)
        pattern = without_quals(s, pattern, kQualMask);
        from = without_quals(s, from, kQualMask);
        if (!is_unresolved(s, pattern)) {
            if (pattern != from) return false;
            continue;
        }
        if (type_of(s, pattern).kind == TypeKind::Unresolved && pattern != from) non_deduced = true;
        // (Or a parameter of the function whose address that is, see as_one_parameter.)
        const Type of = type_of(s, pattern).kind == TypeKind::Pointer ? type_of(s, canonical(s, type_of(s, pattern).a)) : Type{};
        for (u32 k = 0; of.kind == TypeKind::Function && k < of.c; ++k) {
            if (type_of(s, canonical(s, s->type_lists.data[of.b + k])).kind != TypeKind::Unresolved || pattern == from) continue;
            non_deduced = true;
            named = of.c;
        }
        // (A parameter of the class the templates are members of is not deduced: it is one type,
        // taken only by itself. So "template <class Tag> Op(T&, Tag)" is the more specialized
        // beside "template <class Ts, class Tag> Op(Ts&, Tag)".)
        if (type_of(s, pattern).kind == TypeKind::Param && slot_of(&d, type_of(s, pattern).a) < 0) {
            if (pattern != from) return false;
            continue;
        }
        if (!deduce_type(&d, pattern, from, 0)) return false;
    }
    // (A parameter named only where nothing is deduced, "typename TI::FValueType", left without a
    // value: `special` is not at least as specialized, [temp.deduct.partial]/12. So
    // "Add<TI>(typename TI::FValueType)" beats "Add<TI, TV>(TV)".)
    if (non_deduced) {
        for (u32 i = 0; i < d.count; ++i) {
            // (Not one that these parameters do not name: "template <class _Dx2 = _Dx, ...> unique_ptr(pointer)".)
            if (p->decls.data[d.params[i]].kind == DeclKind::TemplateTypeParam && (pack_nested || !(p->decls.data[d.params[i]].flags & kDeclPack)) &&
                d.slots[i].kind == ArgKind::None && named_by_parameters(s, templated_function(p, general), named, d.params[i])) {
                return false;
            }
        }
    }
    return true;
}

bool deducible_from(Sema* s, u32 general, u32 special, u32 argc, bool swap = false, u32 general_inst = 0, u32 special_inst = 0, u32 first = 0) {
    return type_deducible_from(s, general, templated_type(s, general, general_inst), templated_type(s, special, special_inst), argc, swap, first);
}

// For two function templates each deducible from the other: which has the more qualifiers
// under its reference parameters, where both parameters are references (or which has an lvalue
// reference where the other has an rvalue one). -1 if `a` has more
// somewhere and fewer nowhere, which makes it the more specialized (`const volatile T&` takes
// less than `const T&` does); 1 if `b`; 0 if they are alike; 2 if each has more somewhere.
// (`a_tmpl` and `b_tmpl`, where given: a bare parameter of each is compared only where it is the same one of its list, the first or the
// second, as clang has it: it asks whether the two are one type.)
int type_reference_order(Sema* s, QualType a, QualType b, u32 argc, bool swap, u32 first, u32 a_tmpl, u32 b_tmpl) {
    u32 a_params[kMaxParams];  // plain-data-ok: filled below where it is read
    u32 b_params[kMaxParams];  // plain-data-ok: the same
    const u32 a_count = a_tmpl != 0 && b_tmpl != 0 ? template_params(s, a_tmpl, a_params, kMaxParams) : 0;
    const u32 b_count = a_count != 0 ? template_params(s, b_tmpl, b_params, kMaxParams) : 0;
    const Type at = type_of(s, type_of(s, a).canonical);
    const Type bt = type_of(s, type_of(s, b).canonical);
    bool a_fewer = false;
    bool b_fewer = false;
    // (A pack at the end stands for each parameter beside it: "U&..." and "const U&...", "const T&" and "U&&...".)
    const auto param_at = [&](const Type& of, u32 i) {
        if (of.c == 0) return Type{};
        const Type param = type_of(s, canonical(s, s->type_lists.data[of.b + min_of<u32>(i, of.c - 1)]));
        if (param.kind == TypeKind::PackExpansion) return type_of(s, canonical(s, param.a));
        return i < of.c ? param : Type{};
    };
    for (u32 i = first; i < argc && (i < at.c || i < bt.c); ++i) {
        const Type ap = param_at(at, i);
        const Type bp = param_at(bt, swap && bt.c == 2 ? 1 - i : i);
        bool a_ref = ap.kind == TypeKind::LValueRef || ap.kind == TypeKind::RValueRef;
        bool b_ref = bp.kind == TypeKind::LValueRef || bp.kind == TypeKind::RValueRef;
        if (!a_ref || !b_ref) continue;
        const Type a_to = type_of(s, canonical(s, ap.a));
        const Type b_to = type_of(s, canonical(s, bp.a));
        if (a_to.kind == TypeKind::Param && b_to.kind == TypeKind::Param && a_count != 0 && b_count != 0) {
            u32 a_at = 0;
            u32 b_at = 0;
            while (a_at < a_count && a_params[a_at] != a_to.a) ++a_at;
            while (b_at < b_count && b_params[b_at] != b_to.a) ++b_at;
            if (a_at < a_count && b_at < b_count && a_at != b_at) continue;
        }
        // (An array's length too, "template <class T, int N> f(const T (&)[N])" beside "template <class T, class U, int N> f(T (&)[N], U*)".)
        if (a_to.kind == TypeKind::DependentArray && b_to.kind == TypeKind::DependentArray && a_count != 0 && b_count != 0) {
            Deduction da = {};
            Deduction db = {};
            deduction_begin(s, &da, a_tmpl);
            deduction_begin(s, &db, b_tmpl);
            if (!same_by_position(s, without_quals(s, canonical(s, ap.a), kQualMask), without_quals(s, canonical(s, bp.a), kQualMask), da, db, 0))
                continue;
        }
        // (An lvalue reference beside an rvalue one, "T&" and "T&&": the lvalue reference is the
        // more specialized, [temp.deduct.partial]/9.)
        if (ap.kind != bp.kind) {
            if (ap.kind == TypeKind::LValueRef) {
                b_fewer = true;
            } else {
                a_fewer = true;
            }
            continue;
        }
        const auto quals_of = [&](QualType type) {
            while (type_of(s, type).kind == TypeKind::Array || type_of(s, type).kind == TypeKind::DependentArray) type = canonical(s, type_of(s, type).a);
            return qt_quals(type);
        };
        const u32 aq = quals_of(canonical(s, ap.a));
        const u32 bq = quals_of(canonical(s, bp.a));
        if (aq == bq) continue;
        if ((aq & bq) == aq) {
            a_fewer = true;
        } else if ((aq & bq) == bq) {
            b_fewer = true;
        } else {
            return 2;
        }
    }
    if (a_fewer && b_fewer) return 2;
    return a_fewer ? 1 : b_fewer ? -1 : 0;
}

int reference_qualifier_order(Sema* s, u32 a, u32 b, u32 argc, bool swap = false, u32 first = 0) {
    return type_reference_order(s, templated_type(s, a, 0), templated_type(s, b, 0), argc, swap, first, a, b);
}

}  // namespace

// Whether two requires-clauses written before declarations, from token `a_tok` to `a_end` (the
// declaration's name) and from `b_tok` to `b_end`, are written alike: token for token, a
// template parameter of each standing for the one at its place in the other ("template <typename
// N> requires (std::is_integral_v<N>)" declared and then defined).
static bool clauses_alike(Sema* s, u32 a_tok, u32 a_end, const Deduction& da, u32 b_tok, u32 b_end, const Deduction& db,
                          const u32* a_own = nullptr, const u32* b_own = nullptr, u32 own_count = 0) {
    const Parser* p = s->p;
    if (a_end <= a_tok || b_end <= b_tok || a_end - a_tok > 1024 || b_end - b_tok > 1024) return false;
    // (What may be written between the clause and the name in one declaration and not in
    // another is passed over: "friend", "inline", "static", "constexpr".)
    auto passed = [&](u32 tok) {
        Kw k = kw_at(s, tok);
        return k == Kw::friend_ || k == Kw::inline_ || k == Kw::forceinline || k == Kw::static_ || k == Kw::constexpr_;
    };
    for (u32 i = a_tok, j = b_tok;; ++i, ++j) {
        while (i < a_end && passed(i)) ++i;
        while (j < b_end && passed(j)) ++j;
        if (i == a_end || j == b_end) return i == a_end && j == b_end;
        const PpToken& x = tok_at(s, i);
        const PpToken& y = tok_at(s, j);
        if (x.kind != y.kind) return false;
        if (x.kind == Tok::Identifier) {
            if (x.ident == y.ident) continue;
            // (A name after "::" is another scope's, no parameter: "std::deque<T>& deque" and "std::list<T>& list".)
            if (tok_is(s, i - 1, Tok::ColonColon) || tok_is(s, j - 1, Tok::ColonColon)) return false;
            bool matched = false;
            for (u32 k = 0; k < da.count && !matched; ++k) {
                matched = p->decls.data[da.params[k]].name == x.ident && p->decls.data[db.params[k]].name == y.ident;
            }
            // (The names of the function's own parameters, which a declaration may spell
            // differently from its definition: the one at that place in the other.)
            // (From where each is declared on: "deque<T>& deque" and "list<T>& list" differ in their types.)
            for (u32 k = 0; k < own_count && !matched; ++k) {
                const Decl& own_x = p->decls.data[a_own[k]];
                const Decl& own_y = p->decls.data[b_own[k]];
                matched = own_x.name == x.ident && own_y.name == y.ident && i >= own_x.tok && j >= own_y.tok;
            }
            if (!matched) return false;
        } else if (x.kind >= Tok::Number && x.kind <= Tok::Utf32StringLiteral) {
            Temp temp = temp_begin(&s->scratch);
            bool same = str_eq(pp_spelling(p->pp, &s->scratch, x), pp_spelling(p->pp, &s->scratch, y));
            temp_end(temp);
            if (!same) return false;
        }
    }
}

// The scope a function template is a member of: for a friend declared in a class, the
// namespace around the class.
static u32 template_home_scope(const Parser* p, u32 tmpl) {
    u32 scope = p->decls.data[tmpl].scope;
    u32 fn = p->decls.data[tmpl].target;
    bool is_friend = (p->decls.data[tmpl].flags & kDeclFriend) || (fn != 0 && (p->decls.data[fn].flags & kDeclFriend));
    for (u32 steps = 0; is_friend && scope > 1 && p->scopes.data[scope].kind != ScopeKind::Namespace && steps < 64; ++steps) scope = p->scopes.data[scope].parent;
    return scope;
}

// Whether the parameters of functions `a_fn` and `b_fn`, of two templates, are written alike, token
// for token but for the parameters' own names: "idt<T&>" beside "idt<T&&>" (a parameter named
// through a template says too little in its type) is not. Of lists that are not as long, which
// a declaration and its definition may be, `untold`.
static bool params_written_alike(Sema* s, u32 a_fn, u32 b_fn, const Deduction& da, const Deduction& db, bool untold = true) {
    const Parser* p = s->p;
    u32 a_open = p->decls.data[a_fn].tok + 1;
    u32 b_open = p->decls.data[b_fn].tok + 1;
    if (!tok_is(s, a_open, Tok::LParen) || !tok_is(s, b_open, Tok::LParen)) return untold;
    u32 a_close = skip_group(s, a_open, a_open + 1024);
    u32 b_close = skip_group(s, b_open, b_open + 1024);
    if (a_close <= a_open || b_close <= b_open) return untold;
    if (a_close - a_open != b_close - b_open) {
        // (A parameter named in one and not in the other, "in(Q0, A& a)" beside "in(Q1, A&)": certainly not alike where one's type
        // is as many tokens as the other's and not the same ones.)
        for (u32 ca = p->decls.data[a_fn].first_child, cb = p->decls.data[b_fn].first_child; ca != 0 && cb != 0;) {
            if (p->decls.data[ca].kind != DeclKind::Param) {
                ca = p->decls.data[ca].next;
            } else if (p->decls.data[cb].kind != DeclKind::Param) {
                cb = p->decls.data[cb].next;
            } else {
                const DeclSyntax* x = syntax_or_null(s, ca);
                const DeclSyntax* y = syntax_or_null(s, cb);
                if (x == nullptr || y == nullptr) return untold;
                if (x->spec_end > x->spec_first && x->spec_end - x->spec_first == y->spec_end - y->spec_first &&
                    !clauses_alike(s, x->spec_first, x->spec_end, da, y->spec_first, y->spec_end, db)) {
                    return false;
                }
                ca = p->decls.data[ca].next;
                cb = p->decls.data[cb].next;
            }
        }
        return untold;
    }
    u32 a_own[32] = {};
    u32 b_own[32] = {};
    u32 own_count = 0;
    for (u32 ca = p->decls.data[a_fn].first_child, cb = p->decls.data[b_fn].first_child; ca != 0 && cb != 0 && own_count < 32;) {
        if (p->decls.data[ca].kind != DeclKind::Param) {
            ca = p->decls.data[ca].next;
        } else if (p->decls.data[cb].kind != DeclKind::Param) {
            cb = p->decls.data[cb].next;
        } else {
            a_own[own_count] = ca;
            b_own[own_count++] = cb;
            ca = p->decls.data[ca].next;
            cb = p->decls.data[cb].next;
        }
    }
    return clauses_alike(s, a_open, a_close, da, b_open, b_close, db, a_own, b_own, own_count);
}

static bool same_by_position(Sema* s, QualType x, QualType y, const Deduction& da, const Deduction& db, u32 depth);

// Whether results `x` and `y` of two function templates are certainly different types: each is told and they are not alike by position, or what is
// not told of them is in a place beside one where they differ, "W<decltype(p)>" and "int", "R<1, decltype(p)>" and "R<2, T>".
static bool certainly_other(Sema* s, QualType x, QualType y, const Deduction& da, const Deduction& db, u32 depth = 0) {
    if (x == 0 || y == 0 || depth > 16) return false;
    // (No type of the two names a parameter.)
    if (!is_unresolved(s, x) && !is_unresolved(s, y)) return canonical(s, x) != canonical(s, y);
    if (type_is_told(s, x, 0) && type_is_told(s, y, 0)) return !same_by_position(s, canonical(s, x), canonical(s, y), da, db, 0);
    const Type xc = canonical_type(s, x);
    const Type yc = canonical_type(s, y);
    const auto plain = [](TypeKind kind) {
        return kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Record || kind == TypeKind::Param ||
               kind == TypeKind::Pointer || kind == TypeKind::LValueRef || kind == TypeKind::RValueRef;
    };
    if (!plain(xc.kind) || !plain(yc.kind)) return false;
    if (xc.kind != yc.kind) return true;
    if (xc.kind == TypeKind::Pointer || xc.kind == TypeKind::LValueRef || xc.kind == TypeKind::RValueRef)
        return certainly_other(s, xc.a, yc.a, da, db, depth + 1);
    if (xc.kind != TypeKind::Record) return false;
    if (tag_key(s, xc.a) != tag_key(s, yc.a)) return true;
    if (xc.d == 0 || yc.d == 0) return false;
    const Inst one = s->insts.data[xc.d];
    const Inst other = s->insts.data[yc.d];
    for (u32 i = 0; i < one.arg_count && i < other.arg_count; ++i) {
        const TArg p = s->targs.data[one.first_arg + i];
        const TArg q = s->targs.data[other.first_arg + i];
        if (p.kind == ArgKind::Type && q.kind == ArgKind::Type && certainly_other(s, p.type, q.type, da, db, depth + 1)) return true;
        if (p.kind == ArgKind::Value && q.kind == ArgKind::Value && p.value != q.value) return true;
    }
    return false;
}

// Where the words of two types, those of function templates' results or of alias templates, are compared: [x, x_end) in terms of the parameters
// `xp` and [y, y_end) in terms of `yp`, `count` of each.
struct TypeWords {
    u32 x;
    u32 x_end;
    u32 y;
    u32 y_end;
    const u32* xp;
    const u32* yp;
    u32 count;
};

// The first token from `tok` on that tells types apart: the names of namespaces before others are passed over, "typename", and what is said of the
// function.
static u32 next_type_word(const Sema* s, u32 tok, u32 end) {
    const Parser* p = s->p;
    bool after = false;  // a namespace's name was passed over, or nothing that a "::" could belong to
    for (; tok < end; ++tok) {
        const Kw k = kw_at(s, tok);
        const u32 named = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (k == Kw::inline_ || k == Kw::forceinline || k == Kw::static_ || k == Kw::constexpr_ || k == Kw::extern_ || k == Kw::typename_ ||
            k == Kw::template_ || (named != 0 && (p->decls.data[named].kind == DeclKind::Namespace || p->decls.data[named].kind == DeclKind::NamespaceAlias))) {
            after = true;
        } else if (tok_is(s, tok, Tok::LSquare) && tok_is(s, tok + 1, Tok::LSquare)) {
            tok = skip_attribute(s, tok, end) - 1;
        } else if ((k == Kw::declspec || k == Kw::attribute) && tok_is(s, tok + 1, Tok::LParen)) {
            tok = skip_group(s, tok + 1, end) - 1;
        } else if (tok_is(s, tok, Tok::ColonColon) && (after || (tok_at(s, tok - 1).kind != Tok::Identifier && tok_at(s, tok - 1).kind != Tok::Greater))) {
            after = false;
        } else {
            break;
        }
    }
    return tok;
}

// Whether the type that alias template `alias` stands for has all of its arguments in it: not "template <class...> using void_t = void;".
static bool alias_keeps_arguments(const Sema* s, u32 alias, u32 depth) {
    const Parser* p = s->p;
    const DeclSyntax* x = syntax_or_null(s, p->decls.data[alias].target);
    u32 params[kMaxParams];  // plain-data-ok: template_params fills what it counts
    const u32 count = template_params(s, alias, params, kMaxParams);
    if (x == nullptr || count > kMaxParams || x->decl_end > x->spec_first + 1024 || depth > 8) return false;
    const u32 end = max_of(x->spec_end, x->decl_end);
    for (u32 i = 0; i < count; ++i) {
        bool named = false;
        for (u32 tok = x->spec_first; tok < end && !named; ++tok)
            named = tok_at(s, tok).kind == Tok::Identifier && p->decls.data[params[i]].name == tok_at(s, tok).ident;
        if (!named) return false;
    }
    for (u32 tok = x->spec_first; tok < end; ++tok) {
        const u32 named = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (named != 0 && p->decls.data[named].kind == DeclKind::AliasTemplate && !alias_keeps_arguments(s, named, depth + 1)) return false;
    }
    return true;
}

// Whether the first words that differ are of two templates that no type is named by both of: two class templates, or two variable templates,
// each with arguments; or two alias templates of types that are so in turn. Any other two may name one type, in other words: "X<T>" and
// "X<T, Default<T>>", "X<4>" and "X<kFour>", "Alias<T>" and what it stands for.
static bool words_apart(Sema* s, const TypeWords& w, u32 depth) {
    const Parser* p = s->p;
    if (w.x_end - w.x > 1024 || w.y_end - w.y > 1024 || depth > 8) return false;
    u32 i = next_type_word(s, w.x, w.x_end);
    u32 j = next_type_word(s, w.y, w.y_end);
    for (; i < w.x_end && j < w.y_end; i = next_type_word(s, i + 1, w.x_end), j = next_type_word(s, j + 1, w.y_end)) {
        const PpToken& one = tok_at(s, i);
        const PpToken& other = tok_at(s, j);
        if (one.kind != other.kind || kw_at(s, i) != kw_at(s, j)) return false;
        if (one.kind != Tok::Identifier) continue;
        if (one.ident == other.ident && p->tok_ref.data[i] == p->tok_ref.data[j]) {
            const u32 named = p->tok_ref.data[i];
            if (named != 0 && p->decls.data[named].kind == DeclKind::AliasTemplate && !alias_keeps_arguments(s, named, 0)) return false;
            continue;
        }
        bool same = one.ident == other.ident;
        for (u32 k = 0; k < w.count && !same; ++k) {
            same = p->decls.data[w.xp[k]].name == one.ident && p->decls.data[w.yp[k]].name == other.ident;
        }
        if (!same) break;
    }
    if (i >= w.x_end || j >= w.y_end || !tok_is(s, i + 1, Tok::Less) || !tok_is(s, j + 1, Tok::Less)) return false;
    const u32 a = p->tok_ref.data[i];
    const u32 b = p->tok_ref.data[j];
    if (a == 0 || b == 0 || a == b || p->decls.data[a].kind != p->decls.data[b].kind) return false;
    // ("C<U>::Node<T>" beside "Node<T>")
    const u32 a_after = skip_template_args(s, i + 1);
    const u32 b_after = skip_template_args(s, j + 1);
    if (a_after == 0 || b_after == 0 || tok_is(s, a_after, Tok::ColonColon) != tok_is(s, b_after, Tok::ColonColon)) return false;
    const DeclKind kind = p->decls.data[a].kind;
    if (kind == DeclKind::ClassTemplate || kind == DeclKind::VarTemplate) return true;
    if (kind != DeclKind::AliasTemplate) return false;
    const DeclSyntax* x = syntax_or_null(s, p->decls.data[a].target);
    const DeclSyntax* y = syntax_or_null(s, p->decls.data[b].target);
    u32 xp[kMaxParams];  // plain-data-ok: template_params fills what it counts
    u32 yp[kMaxParams];  // plain-data-ok: template_params fills what it counts
    const u32 count = template_params(s, a, xp, kMaxParams);
    // (What differs in the types they stand for differs in all that the two name: neither is given by an argument.)
    if (x == nullptr || y == nullptr || count != template_params(s, b, yp, kMaxParams) || count > kMaxParams) return false;
    return words_apart(s, TypeWords{x->spec_first, x->spec_end, y->spec_first, y->spec_end, xp, yp, count}, depth + 1);
}

// Whether the results of the functions of two templates of one scope are certainly of other types by their words: "ToIter<C, O>" beside
// "ToRange<C, O>", "enable_if_t<A<T>, int>" beside "enable_if_t<B<T>, int>". Two templates then, [temp.over.link]/4, though their parameters
// are alike.
static bool results_written_apart(Sema* s, u32 a_fn, u32 b_fn, const Deduction& da, const Deduction& db) {
    const Parser* p = s->p;
    const DeclSyntax* x = syntax_or_null(s, a_fn);
    const DeclSyntax* y = syntax_or_null(s, b_fn);
    if (x == nullptr || y == nullptr || da.count != db.count || p->decls.data[a_fn].scope != p->decls.data[b_fn].scope) return false;
    if (kw_at(s, x->spec_first) == Kw::friend_ || kw_at(s, y->spec_first) == Kw::friend_) return false;
    return words_apart(s, TypeWords{x->spec_first, x->spec_end, y->spec_first, y->spec_end, da.params, db.params, da.count}, 0);
}

namespace {

// Whether of two partial specializations alike in their arguments certainly neither is the more constrained, and they are not one declared twice.
bool specs_never_ordered(Sema* s, u32 a_spec, u32 b_spec) {
    Temp temp = temp_begin(&s->scratch);
    Deduction* a_own = push_struct<Deduction>(&s->scratch);
    Deduction* b_own = push_struct<Deduction>(&s->scratch);
    deduction_begin(s, a_own, a_spec);
    deduction_begin(s, b_own, b_spec);
    const bool constrained = spec_is_constrained(s, a_spec, a_own) && spec_is_constrained(s, b_spec, b_own);
    const bool other = parameter_lists_differ(s, a_own, b_own);
    // (Constrained in the same words: one that is declared and then defined.)
    const u32 a_clause = leading_requires(s, a_spec);
    const u32 b_clause = leading_requires(s, b_spec);
    bool again = !other && (a_clause != 0) == (b_clause != 0);
    for (u32 i = 0; i < a_own->count && again; ++i) {
        u32 a_less = 0;
        u32 a_end = 0;
        u32 b_less = 0;
        u32 b_end = 0;
        again = param_constraint_word(s, a_own->params[i], &a_less, &a_end) == param_constraint_word(s, b_own->params[i], &b_less, &b_end) &&
                (a_less != 0) == (b_less != 0);
        // (With other arguments, "C<T> U" beside "C<Box<T>> U", it is another.)
        if (again && a_less != 0) again = clauses_alike(s, a_less, a_end, *a_own, b_less, b_end, *b_own);
    }
    if (again && a_clause != 0) again = clauses_alike(s, a_clause, s->p->decls.data[a_spec].tok, *a_own, b_clause, s->p->decls.data[b_spec].tok, *b_own);
    const bool never = other || (constrained && !again && function_constraints_apart(s, a_spec, a_own, b_spec, b_own));
    temp_end(temp);
    return never;
}

}  // namespace

static bool same_by_position(Sema* s, QualType x, QualType y, const Deduction& da, const Deduction& db, u32 depth);

bool function_template_again(Sema* s, u32 a, u32 b) {
    const Parser* p = s->p;
    u32 a_fn = p->decls.data[a].target;
    u32 b_fn = p->decls.data[b].target;
    if (a_fn == 0 || b_fn == 0 || template_home_scope(p, a) != template_home_scope(p, b)) return false;
    u32 a_trailing = trailing_requires(s, a_fn);
    u32 b_trailing = trailing_requires(s, b_fn);
    if ((a_trailing != 0) != (b_trailing != 0)) return false;
    u32 a_clause = leading_requires(s, a_fn);
    u32 b_clause = leading_requires(s, b_fn);
    if ((a_clause != 0) != (b_clause != 0)) return false;
    QualType a_type = decl_type_written(s, a_fn);
    QualType b_type = decl_type_written(s, b_fn);
    const Type at = a_type != 0 ? type_of(s, type_of(s, a_type).canonical) : Type{};
    const Type bt = b_type != 0 ? type_of(s, type_of(s, b_type).canonical) : Type{};
    if (at.kind != TypeKind::Function || bt.kind != TypeKind::Function || at.c != bt.c) return false;
    // (Value parameters of types written differently make different templates:
    // FSharedBuffer::TakeOwnership's two, whose functions have one type.)
    if (!same_template_params(s, a, b)) return false;
    // (Member function templates that differ in "const", "volatile", "&" or "&&" after their
    // parameters are overloads, not one template declared twice.)
    const u16 qualifiers = kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue | kTypeVariadic;
    if ((at.flags & qualifiers) != (bt.flags & qualifiers)) return false;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, a);
    deduction_begin(s, &db, b);
    if (da.count != db.count) return false;
    for (u32 i = 0; i < da.count; ++i) {
        // (Each constrained alike, "template <_Standard_unsigned_integral _Ty>" declared and
        // then defined: one template, where the concept's names are the same.)
        u32 wa = param_constraint_word(s, da.params[i]);
        u32 wb = param_constraint_word(s, db.params[i]);
        if (wa != wb || wa == ~0u) return false;
    }
    if (a_clause != 0 && !clauses_alike(s, a_clause, p->decls.data[a_fn].tok, da, b_clause, p->decls.data[b_fn].tok, db)) return false;
    if (a_trailing != 0 &&
        !clauses_alike(s, a_trailing, clause_expression_end(s, a_trailing), da, b_trailing, clause_expression_end(s, b_trailing), db))
        return false;
    if (at.c == 0) return !certainly_other(s, at.a, bt.a, da, db) && !results_written_apart(s, a_fn, b_fn, da, db);
    bool nested = false;  // a parameter of each is a type nested in one that depends, which nothing is deduced from
    // (A parameter "T&" in one and "T&&" in the other: overloads, "Forward(RemoveRef<T>&)" and
    // "Forward(RemoveRef<T>&&)", each deducible from the other.)
    for (u32 i = 0; i < at.c; ++i) {
        TypeKind ak = canonical_type(s, s->type_lists.data[at.b + i]).kind;
        TypeKind bk = canonical_type(s, s->type_lists.data[bt.b + i]).kind;
        if ((ak == TypeKind::LValueRef || ak == TypeKind::RValueRef || bk == TypeKind::LValueRef || bk == TypeKind::RValueRef) && ak != bk) return false;
        if ((ak == TypeKind::Unresolved || bk == TypeKind::Unresolved) && !params_written_alike(s, a_fn, b_fn, da, db)) return false;
        // ("const typename A<T>::B&" too says nothing of T.)
        if (ak == TypeKind::LValueRef || ak == TypeKind::RValueRef) {
            ak = canonical_type(s, canonical_type(s, s->type_lists.data[at.b + i]).a).kind;
            bk = canonical_type(s, canonical_type(s, s->type_lists.data[bt.b + i]).a).kind;
        }
        nested = nested || (ak == TypeKind::Unresolved && bk == TypeKind::Unresolved);
        if (ak == TypeKind::PackExpansion && bk == TypeKind::PackExpansion) {
            // ("typename Id<P>::type..." is no "P...".)
            const Type ae = canonical_type(s, canonical_type(s, s->type_lists.data[at.b + i]).a);
            const Type be = canonical_type(s, canonical_type(s, s->type_lists.data[bt.b + i]).a);
            if ((ae.kind == TypeKind::Param && be.kind == TypeKind::Unresolved) || (ae.kind == TypeKind::Unresolved && be.kind == TypeKind::Param))
                return false;
        }
        // (Of other parameters of the template, "f(T&, U)" and "f(const U&, T)", which partial ordering tells nothing of.)
        const QualType x = canonical(s, s->type_lists.data[at.b + i]);
        const QualType y = canonical(s, s->type_lists.data[bt.b + i]);
        if (x != y && type_is_told(s, x, 0) && type_is_told(s, y, 0) && !same_by_position(s, x, y, da, db, 0)) return false;
    }
    // (Results that certainly differ, "template <int N> int f(int)" and "template <int N> long f(int)": overloads.)
    if (certainly_other(s, at.a, bt.a, da, db) || results_written_apart(s, a_fn, b_fn, da, db)) return false;
    if (nested) return params_written_alike(s, a_fn, b_fn, da, db) && reference_qualifier_order(s, a, b, at.c) == 0;
    return deducible_from(s, a, b, at.c) && deducible_from(s, b, a, at.c) && reference_qualifier_order(s, a, b, at.c) == 0;
}

// The place of `param` among a template's parameters; their count if it is none of them.
static u32 param_place(const Deduction& d, u32 param) {
    u32 i = 0;
    while (i < d.count && d.params[i] != param) ++i;
    return i;
}

// The same as same_by_position of two template arguments.
static bool same_arg_by_position(Sema* s, TArg x, TArg y, const Deduction& da, const Deduction& db, u32 depth) {
    if (x.kind != y.kind || depth > 16) return false;
    switch (x.kind) {
        case ArgKind::Type: return same_by_position(s, canonical(s, x.type), canonical(s, y.type), da, db, depth + 1);
        case ArgKind::Value: return same_args(s, &x, 1, &y, 1);
        case ArgKind::Template: {
            const u32 place = param_place(da, static_cast<u32>(x.value));
            return x.value == y.value || (place < da.count && place == param_place(db, static_cast<u32>(y.value)));
        }
        case ArgKind::ValueParam: {
            const u32 place = param_place(da, static_cast<u32>(x.value));
            return place < da.count && place == param_place(db, static_cast<u32>(y.value));
        }
        case ArgKind::Expansion: return same_arg_by_position(s, s->targs.data[x.value], s->targs.data[y.value], da, db, depth + 1);
        case ArgKind::Pack: {
            bool same = pack_count(x) == pack_count(y);
            for (u32 i = 0; i < pack_count(x) && same; ++i) {
                same = same_arg_by_position(s, s->targs.data[pack_first(x) + i], s->targs.data[pack_first(y) + i], da, db, depth + 1);
            }
            return same;
        }
        default: return false;
    }
}

// Whether type `x` (of the first template) and `y` (of the second) are the same type with the
// templates' parameters standing for each other by position: only the plain forms, anything
// else is "not known to be".
static bool same_by_position(Sema* s, QualType x, QualType y, const Deduction& da, const Deduction& db, u32 depth) {
    if (x == 0 || y == 0 || depth > 16) return false;
    if ((qt_quals(x) & kQualMask) != (qt_quals(y) & kQualMask)) return false;
    const Type& tx = type_of(s, x & ~kQualMask);
    const Type& ty = type_of(s, y & ~kQualMask);
    if (tx.kind != ty.kind || tx.flags != ty.flags) return false;
    switch (tx.kind) {
        case TypeKind::Builtin: return tx.builtin == ty.builtin;
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: return same_by_position(s, tx.a, ty.a, da, db, depth + 1);
        case TypeKind::Array: return tx.b == ty.b && same_by_position(s, tx.a, ty.a, da, db, depth + 1);
        case TypeKind::DependentVector:
            if ((tx.flags ^ ty.flags) & kTypeCountsBytes) return false;
            [[fallthrough]];
        case TypeKind::DependentArray: return param_place(da, tx.b) < da.count && param_place(da, tx.b) == param_place(db, ty.b) && same_by_position(s, tx.a, ty.a, da, db, depth + 1);
        case TypeKind::MemberPointer: return same_by_position(s, tx.a, ty.a, da, db, depth + 1) && same_by_position(s, tx.b, ty.b, da, db, depth + 1);
        case TypeKind::PackExpansion: return same_by_position(s, tx.a, ty.a, da, db, depth + 1);
        case TypeKind::Function: {
            const Type fx = tx;
            const Type fy = ty;
            bool same = fx.c == fy.c && !(fx.flags & kTypeNoexceptParam) && same_by_position(s, fx.a, fy.a, da, db, depth + 1);
            for (u32 i = 0; i < fx.c && same; ++i) same = same_by_position(s, s->type_lists.data[fx.b + i], s->type_lists.data[fy.b + i], da, db, depth + 1);
            return same;
        }
        case TypeKind::Enum: return tx.a == ty.a && tx.d == 0 && ty.d == 0 && !(s->p->decls.data[tx.a].flags & (kDeclTemplated | kDeclSpecialization));
        case TypeKind::Record: {
            if (tx.d == 0 || ty.d == 0) return tx.a == ty.a && tx.d == ty.d && !(s->p->decls.data[tx.a].flags & (kDeclTemplated | kDeclSpecialization));
            const Inst x_inst = s->insts.data[tx.d];
            const Inst y_inst = s->insts.data[ty.d];
            // ("TT<int>" of a template template parameter: the one at the same place.)
            const u32 place = param_place(da, x_inst.tmpl);
            const bool one_template = tag_key(s, tx.a) == tag_key(s, ty.a) || (place < da.count && place == param_place(db, y_inst.tmpl));
            bool same = one_template && x_inst.parent == 0 && y_inst.parent == 0 && x_inst.arg_count == y_inst.arg_count;
            for (u32 i = 0; i < x_inst.arg_count && same; ++i) {
                same = same_arg_by_position(s, s->targs.data[x_inst.first_arg + i], s->targs.data[y_inst.first_arg + i], da, db, depth + 1);
            }
            return same;
        }
        case TypeKind::Param: return param_place(da, tx.a) < da.count && param_place(da, tx.a) == param_place(db, ty.a);
        default: return false;
    }
}

// Whether "const", "volatile", "&" and "&&" after the parameters of two member functions, and a "..." at their end, let the one a class
// declares hide the other, a base's: the same, but one with a "&" or "&&" beside one with neither is hidden too, [basic.scope.scope]/3. Where only
// `one_static` of the two is a static function, which has none of them, they are not compared.
bool qualifiers_hide(u32 own, u32 brought, bool one_static) {
    if (one_static) return ((own ^ brought) & kTypeVariadic) == 0;
    constexpr u32 kRefs = kTypeRefLValue | kTypeRefRValue;
    constexpr u32 kCompared = kTypeConst | kTypeVolatile | kTypeVariadic;
    return ((own ^ brought) & kCompared) == 0 && ((own & kRefs) == 0 || (brought & kRefs) == 0 || (own & kRefs) == (brought & kRefs));
}

static bool nested_in_own(Sema* s, u32 fn, u32 at);

// Whether the constraint-expressions of the requires-clauses at `a` and `b` are the same, each read in the instance of its class
// (`a_env`, `b_env`): "requires C<T>" of D<int> beside that of its base B<char> is another, and "requires C<U>" where U is int the same.
// A parameter of their own templates (`da`, `db`) or of the functions stands for the one at its place in the other.
static bool clauses_read_alike(Sema* s, u32 a, Env a_env, const Deduction& da, u32 b, Env b_env, const Deduction& db) {
    const Parser* p = s->p;
    const u32 a_end = clause_expression_end(s, a);
    const u32 b_end = clause_expression_end(s, b);
    if (a_end == 0 || b_end == 0) return false;
    // (Where the argument that starts at `tok` ends: at a "," or what closes the list.)
    const auto argument_end = [&](u32 tok, u32 end) {
        while (tok < end && !tok_is(s, tok, Tok::Comma) && !tok_is(s, tok, Tok::RParen) && !tok_is(s, tok, Tok::Greater) &&
               !tok_is(s, tok, Tok::GreaterGreater)) {
            if (tok_is(s, tok, Tok::Less)) {
                tok = skip_template_args(s, tok);
                if (tok == 0) return end;
            } else {
                tok = tok_is(s, tok, Tok::LParen) || tok_is(s, tok, Tok::LSquare) || tok_is(s, tok, Tok::LBrace) ? skip_group(s, tok, end) : tok + 1;
            }
        }
        return tok;
    };
    const auto own_place = [&](const Deduction& own, u32 param) {
        u32 k = 0;
        while (k < own.count && own.params[k] != param) ++k;
        return k;
    };
    u32 i = a + 1;
    u32 j = b + 1;
    while (i < a_end && j < b_end) {
        const Tok before = tok_at(s, i - 1).kind;
        if (before == Tok::Less || before == Tok::Comma || before == Tok::LParen) {
            const u32 x_end = argument_end(i, a_end);
            const u32 y_end = argument_end(j, b_end);
            const QualType x = x_end > i && x_end < a_end ? read_type_id(s, i, x_end, a_env) : 0;
            const QualType y = x != 0 && !is_unresolved(s, x) && y_end > j && y_end < b_end ? read_type_id(s, j, y_end, b_env) : 0;
            if (y != 0 && !is_unresolved(s, y)) {
                if (canonical(s, x) != canonical(s, y)) return false;
                i = x_end;
                j = y_end;
                continue;
            }
        }
        const u32 u = tok_at(s, i).kind == Tok::Identifier ? p->tok_ref.data[i] : 0;
        const u32 v = tok_at(s, j).kind == Tok::Identifier ? p->tok_ref.data[j] : 0;
        const DeclKind uk = p->decls.data[u].kind;
        const DeclKind vk = p->decls.data[v].kind;
        if (u != 0 && v != 0 && is_template_param(uk) && is_template_param(vk)) {
            const u32 x = own_place(da, u);
            const u32 y = own_place(db, v);
            if ((x < da.count) != (y < db.count)) return false;
            if (x < da.count) {
                if (x != y) return false;
            } else {
                TArg of_u = {};
                TArg of_v = {};
                if (!find_whole_binding(s, a_env.inst, u, &of_u) || !find_whole_binding(s, b_env.inst, v, &of_v)) return false;
                if (!same_args(s, &of_u, 1, &of_v, 1)) return false;
            }
        } else if (u != 0 && v != 0 && uk == DeclKind::Param && vk == DeclKind::Param) {
            if (function_param_place(p, u) != function_param_place(p, v)) return false;
        } else if (!same_tokens(s, i, j, 1)) {
            return false;
        }
        ++i;
        ++j;
    }
    return i == a_end && j == b_end;
}

bool same_trailing_clause_read(Sema* s, u32 a_fn, u32 a_inst, u32 b_fn, u32 b_inst) {
    const u32 a = trailing_requires(s, a_fn);
    const u32 b = trailing_requires(s, b_fn);
    return a == 0 || b == 0 ? a == b : clauses_read_alike(s, a, Env{a_inst, a_fn}, Deduction{}, b, Env{b_inst, b_fn}, Deduction{});
}

// Whether a function template `own` of a class (in instance `own_inst`) has the parameters and qualifiers of `brought`, a base's
// (in `inst`) that a using-declaration of the class names, and so hides it, [namespace.udecl]/14: 1, 0, or -1 where that is not known.
// (What the two return is not compared, nor the template parameters except where one is constrained, as clang-cl has it.)
int template_hides_brought(Sema* s, u32 own, u32 own_inst, u32 brought, u32 inst) {
    const Parser* p = s->p;
    const u32 a_fn = p->decls.data[own].target;
    const u32 b_fn = p->decls.data[brought].target;
    if (a_fn == 0 || b_fn == 0) return -1;
    const QualType a_type = expr_decl_type(s, a_fn, own_inst);
    const QualType b_type = expr_decl_type(s, b_fn, inst);
    if (a_type == 0 || b_type == 0) return -1;
    const Type at = canonical_type(s, a_type);
    const Type bt = canonical_type(s, b_type);
    if (at.kind != TypeKind::Function || bt.kind != TypeKind::Function) return -1;
    if (at.c != bt.c || !qualifiers_hide(at.flags, bt.flags, is_static_member(s, a_fn) != is_static_member(s, b_fn))) return 0;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, own);
    deduction_begin(s, &db, brought);
    bool told = true;
    for (u32 i = 0; i < at.c; ++i) {
        const QualType x = canonical(s, s->type_lists.data[at.b + i]);
        const QualType y = canonical(s, s->type_lists.data[bt.b + i]);
        if (same_by_position(s, x, y, da, db, 0)) continue;
        const bool x_told = type_is_told(s, x, 0);
        const bool y_told = type_is_told(s, y, 0);
        if (x_told && y_told) return 0;
        // (Nor is "typename Id<T>::type" a type that is written otherwise, whatever it turns out to be.)
        if ((x_told && nested_in_own(s, b_fn, i)) || (y_told && nested_in_own(s, a_fn, i))) return 0;
        told = false;
    }
    if (!told) return -1;
    bool constrained = false;
    for (u32 i = 0; i < da.count; ++i) constrained = constrained || param_constraint_word(s, da.params[i]) != 0;
    for (u32 i = 0; i < db.count; ++i) constrained = constrained || param_constraint_word(s, db.params[i]) != 0;
    const u32 a_clause = leading_requires(s, a_fn);
    const u32 b_clause = leading_requires(s, b_fn);
    const u32 a_trailing = trailing_requires(s, a_fn);
    const u32 b_trailing = trailing_requires(s, b_fn);
    if ((a_trailing != 0) != (b_trailing != 0)) return 0;
    const Env a_env = Env{own_inst, a_fn};
    const Env b_env = Env{inst, b_fn};
    if (a_trailing != 0 && !clauses_read_alike(s, a_trailing, a_env, da, b_trailing, b_env, db)) return 0;
    if (!constrained && a_clause == 0 && b_clause == 0) return 1;
    if ((a_clause != 0) != (b_clause != 0) || da.count != db.count) return 0;
    if (!same_template_params(s, own, brought)) return 0;
    if (a_clause != 0 && !clauses_read_alike(s, a_clause, a_env, da, b_clause, b_env, db)) return 0;
    return 1;
}

// The type conversion function template `tmpl` converts to, as written, a function type's one parameter for deduction: no reference
// and no top qualifiers, [temp.deduct.partial]/5 and /7 where `ordered`. 0 if not told.
static QualType converts_to_of(Sema* s, u32 tmpl, u32 env, bool ordered) {
    const u32 fn = s->p->decls.data[tmpl].target;
    QualType to = fn != 0 ? conversion_target(s, fn, env) : 0;
    if (to == 0) return 0;
    if (ordered) {
        const Type c = canonical_type(s, to);
        if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) to = c.a;
        to = canonical(s, to) & ~kQualMask;
    }
    return to;
}

bool conversion_template_hides(Sema* s, u32 own, u32 own_inst, u32 brought, u32 inst) {
    const QualType a = converts_to_of(s, own, own_inst, false);
    const QualType b = converts_to_of(s, brought, inst, false);
    if (a == 0 || b == 0) return false;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, own);
    deduction_begin(s, &db, brought);
    return same_by_position(s, canonical(s, a), canonical(s, b), da, db, 0);
}

int conversion_template_order(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst) {
    const QualType x = converts_to_of(s, a, a_inst, true);
    const QualType y = converts_to_of(s, b, b_inst, true);
    if (x == 0 || y == 0) return 0;
    const QualType nothing = type_builtin(s, Builtin::Void);
    const QualType first = type_function(s, nothing, &x, 1, 0);
    const QualType second = type_function(s, nothing, &y, 1, 0);
    const bool a_from_b = type_deducible_from(s, a, first, second, 1, false);
    const bool b_from_a = type_deducible_from(s, b, second, first, 1, false);
    if (a_from_b != b_from_a) return b_from_a ? -1 : 1;
    const Type ac = canonical_type(s, converts_to_of(s, a, a_inst, false));
    const Type bc = canonical_type(s, converts_to_of(s, b, b_inst, false));
    const bool a_lvalue = ac.kind == TypeKind::LValueRef;
    const bool b_lvalue = bc.kind == TypeKind::LValueRef;
    const bool a_refers = a_lvalue || ac.kind == TypeKind::RValueRef;
    const bool b_refers = b_lvalue || bc.kind == TypeKind::RValueRef;
    // (Two that return the same: the one whose constraints subsume the other's, [temp.func.order]/6.)
    if (a_from_b && !a_refers && !b_refers) return function_template_constraint_order(s, a, b, 0);
    if (!a_from_b || !a_refers || !b_refers) return 0;
    // (Of two references alike: the one to an lvalue, then the more qualified, "const T&" before "T&", [temp.deduct.partial]/9.)
    if (a_lvalue != b_lvalue) return a_lvalue ? -1 : 1;
    const u32 a_quals = qt_quals(canonical(s, ac.a));
    const u32 b_quals = qt_quals(canonical(s, bc.a));
    if (a_quals == b_quals) return function_template_constraint_order(s, a, b, 0);
    return (b_quals & ~a_quals) == 0 ? -1 : (a_quals & ~b_quals) == 0 ? 1 : 0;
}

bool converts_to_any(Sema* s, u32 tmpl, u32 inst) {
    const QualType to = converts_to_of(s, tmpl, inst, true);
    return to != 0 && type_of(s, to).kind == TypeKind::Param;
}

bool takes_alike(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst) {
    const Parser* p = s->p;
    const bool templates = p->decls.data[a].kind == DeclKind::FunctionTemplate;
    if (templates != (p->decls.data[b].kind == DeclKind::FunctionTemplate)) return false;
    const u32 a_fn = templates ? p->decls.data[a].target : a;
    const u32 b_fn = templates ? p->decls.data[b].target : b;
    if (a_fn == 0 || b_fn == 0 || p->decls.data[a_fn].kind != DeclKind::Function || p->decls.data[b_fn].kind != DeclKind::Function) return false;
    const QualType a_type = expr_decl_type(s, a_fn, a_inst);
    const QualType b_type = expr_decl_type(s, b_fn, b_inst);
    if (a_type == 0 || b_type == 0) return false;
    const Type at = canonical_type(s, a_type);
    const Type bt = canonical_type(s, b_type);
    if (at.kind != TypeKind::Function || bt.kind != TypeKind::Function || at.c != bt.c) return false;
    if (!templates) {
        for (u32 i = 0; i < at.c; ++i) {
            const QualType x = s->type_lists.data[at.b + i];
            const QualType y = s->type_lists.data[bt.b + i];
            if (is_unresolved(s, x) || is_unresolved(s, y) || (canonical(s, x) & ~kQualMask) != (canonical(s, y) & ~kQualMask)) return false;
        }
        return true;
    }
    if (!same_template_params(s, a, b)) return false;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, a);
    deduction_begin(s, &db, b);
    for (u32 i = 0; i < at.c; ++i) {
        const QualType x = canonical(s, s->type_lists.data[at.b + i]);
        const QualType y = canonical(s, s->type_lists.data[bt.b + i]);
        if (!same_by_position(s, x & ~kQualMask, y & ~kQualMask, da, db, 0)) return false;
    }
    const u32 a_clause = leading_requires(s, a_fn);
    const u32 b_clause = leading_requires(s, b_fn);
    if ((a_clause != 0) != (b_clause != 0)) return false;
    return a_clause == 0 || clauses_alike(s, a_clause, p->decls.data[a_fn].tok, da, b_clause, p->decls.data[b_fn].tok, db);
}

// Whether functions `a` and `b`, of two templates or two members of one class template, with the template's parameters in `da`
// and `db`, are certainly one function: written alike from the specifiers to the end of the declarator, each template parameter
// standing for the one at its place in the other.
static bool certainly_written_alike(Sema* s, u32 a, u32 b, const Deduction& da, const Deduction& db) {
    const Parser* p = s->p;
    const DeclSyntax* found_a = syntax_or_null(s, a);
    const DeclSyntax* found_b = syntax_or_null(s, b);
    if (found_a == nullptr || found_b == nullptr || da.count != db.count || trailing_requires(s, a) != 0 || trailing_requires(s, b) != 0) return false;
    const DeclSyntax x = *found_a;
    const DeclSyntax y = *found_b;
    for (u32 i = 0; i < da.count; ++i) {
        // (One name for parameters at two places: which is meant is not looked at below.)
        for (u32 k = 0; k < db.count; ++k) {
            if (k != i && p->decls.data[da.params[i]].name != 0 && p->decls.data[da.params[i]].name == p->decls.data[db.params[k]].name) return false;
        }
    }
    for (u32 which = 0; which < 2; ++which) {
        const DeclSyntax& of = which == 0 ? x : y;
        for (u32 tok = of.spec_first; tok < of.decl_end; ++tok) {
            const Kw k = kw_at(s, tok);
            // (Each lambda is a type of its own; attributes may tell two functions apart; "auto" may be a parameter of the template.)
            const bool lambda = tok_is(s, tok, Tok::LSquare) && tok > 0 && tok_at(s, tok - 1).kind != Tok::Identifier && !tok_is(s, tok - 1, Tok::RSquare) && !tok_is(s, tok - 1, Tok::RParen);
            if (lambda || k == Kw::attribute || k == Kw::declspec || k == Kw::auto_) return false;
        }
    }
    const auto alike = [&](u32 a_from, u32 a_to, u32 b_from, u32 b_to) {
        if (a_from >= a_to || b_from >= b_to) return a_from >= a_to && b_from >= b_to;
        return clauses_alike(s, a_from, a_to, da, b_from, b_to, db);
    };
    const u32 a_open = p->decls.data[a].tok + 1;
    const u32 b_open = p->decls.data[b].tok + 1;
    if (!params_written_alike(s, a, b, da, db, false)) return false;
    return alike(x.spec_first, x.spec_end, y.spec_first, y.spec_end) && alike(x.decl_first, a_open, y.decl_first, b_open) &&
           alike(skip_group(s, a_open, x.decl_end), x.decl_end, skip_group(s, b_open, y.decl_end), y.decl_end);
}

bool class_template_member_redefined(Sema* s, u32 a, u32 b) {
    const Parser* p = s->p;
    Deduction of[2] = {};
    for (u32 which = 0; which < 2; ++which) {
        const u32 member = which == 0 ? a : b;
        u32 first = 0;
        u32 end = 0;
        if (!qualifier_args(s, member, &first, &end) || !qualifier_is_primary(s, member) || leading_requires(s, member) != 0) return false;
        for (u32 tok = first; tok < end; ++tok) {
            if (tok_at(s, tok).kind != Tok::Identifier) continue;
            if (of[which].count == kMaxParams) return false;
            of[which].params[of[which].count++] = p->tok_ref.data[tok];
        }
    }
    if (p->decls.data[a].kind == DeclKind::Var) {
        const DeclSyntax* x = syntax_or_null(s, a);
        const DeclSyntax* y = syntax_or_null(s, b);
        return x != nullptr && y != nullptr && of[0].count == of[1].count && clauses_alike(s, x->decl_first, p->decls.data[a].tok, of[0], y->decl_first, p->decls.data[b].tok, of[1]);
    }
    return certainly_written_alike(s, a, b, of[0], of[1]);
}

// Whether a definition outside a class template, "template <class T> void A<T>::f() {}", is of the template's own member, with no
// condition of its own.
bool defines_primary_member(Sema* s, u32 decl) {
    u32 first = 0;
    u32 end = 0;
    return qualifier_args(s, decl, &first, &end) && qualifier_is_primary(s, decl) && leading_requires(s, decl) == 0 && trailing_requires(s, decl) == 0;
}

// Whether two function templates are the same one declared twice, so that defining both is a
// redefinition: function_template_again, and the parameter and return types are the same with
// the template parameters in the same places (not "f(T, U)" and "f(U, T)"). Only the plain
// forms of types are known to be the same.
static bool function_template_same_types(Sema* s, u32 a, u32 b) {
    if (!function_template_again(s, a, b)) return false;
    const Parser* p = s->p;
    QualType a_type = decl_type_written(s, p->decls.data[a].target);
    QualType b_type = decl_type_written(s, p->decls.data[b].target);
    if (a_type == 0 || b_type == 0) return false;
    const Type at = type_of(s, type_of(s, a_type).canonical);
    const Type bt = type_of(s, type_of(s, b_type).canonical);
    if (at.kind != TypeKind::Function || bt.kind != TypeKind::Function || at.c != bt.c) return false;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, a);
    deduction_begin(s, &db, b);
    if (da.count != db.count || ((at.flags ^ bt.flags) & kTypeVariadic)) return false;
    // (A parameter declared "auto", or "True auto": a parameter of the template that is not in its list, possibly constrained.)
    for (u32 which = 0; which < 2; ++which) {
        u32 fn = p->decls.data[which == 0 ? a : b].target;
        u32 open = p->decls.data[fn].tok + 1;
        if (!tok_is(s, open, Tok::LParen)) return false;
        u32 close = skip_group(s, open, p->toks.count);
        for (u32 tok = open; tok < close; ++tok) {
            if (kw_at(s, tok) == Kw::auto_) return false;
        }
    }
    // (Constraints are compared by their concept's name alone: not known to be the same here, "same_as<bool>" and "same_as<int>".)
    for (u32 i = 0; i < da.count; ++i) {
        if (param_constraint_word(s, da.params[i]) != 0 || param_constraint_word(s, db.params[i]) != 0) return false;
    }
    if (leading_requires(s, p->decls.data[a].target) != 0 || leading_requires(s, p->decls.data[b].target) != 0) return false;
    if (trailing_requires(s, p->decls.data[a].target) != 0) return false;
    if (!same_by_position(s, at.a, bt.a, da, db, 0)) return false;
    for (u32 i = 0; i < at.c; ++i) {
        if (!same_by_position(s, s->type_lists.data[at.b + i], s->type_lists.data[bt.b + i], da, db, 0)) return false;
    }
    return true;
}

bool function_template_redefined(Sema* s, u32 a, u32 b) { return function_template_same_types(s, a, b) || function_template_written_again(s, a, b); }

bool function_template_written_again(Sema* s, u32 a, u32 b) {
    const Parser* p = s->p;
    const u32 a_fn = p->decls.data[a].target;
    const u32 b_fn = p->decls.data[b].target;
    if (a_fn == 0 || b_fn == 0 || template_home_scope(p, a) != template_home_scope(p, b) || leading_requires(s, a_fn) != 0 || leading_requires(s, b_fn) != 0) return false;
    if (!same_template_params(s, a, b)) return false;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, a);
    deduction_begin(s, &db, b);
    for (u32 i = 0; i < da.count && i < db.count; ++i) {
        if (param_constraint_word(s, da.params[i]) != 0 || param_constraint_word(s, db.params[i]) != 0) return false;
    }
    return certainly_written_alike(s, a_fn, b_fn, da, db);
}

// Whether the constraint at `node` has, among the parts it is a conjunction of, an atomic one
// of its own: not a concept's name ("C<T>" is the concept's own constraint, which another
// template's may share). Such a part is in no other template's constraints, so they cannot
// subsume this one's ([temp.constr.order]).
static bool constraint_has_own_atom(const Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 32) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Paren) return constraint_has_own_atom(s, n.first, depth + 1);
    if (n.kind == NodeKind::Binary && static_cast<Tok>(n.op) == Tok::AmpAmp) {
        return constraint_has_own_atom(s, n.first, depth + 1) || constraint_has_own_atom(s, n.last, depth + 1);
    }
    if (n.kind == NodeKind::Binary && static_cast<Tok>(n.op) == Tok::PipePipe) return false;
    if (n.kind == NodeKind::Name && named_concept(p, n.ref) != 0) return false;
    return n.kind != NodeKind::Name;
}

// Whether the parameter of function `fn` at `at` is "typename X<T>::type" or a reference to it, T a parameter of the function's own template: a type
// that nothing is deduced from and that is deduced from nothing, whatever it turns out to be.
static bool nested_in_own(Sema* s, u32 fn, u32 at) {
    const Parser* p = s->p;
    const u32 tmpl = p->decls.data[fn].parent;
    u32 c = p->decls.data[fn].first_child;
    for (; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Param && at-- == 0) break;
    }
    const DeclSyntax* sx = c != 0 ? syntax_or_null(s, c) : nullptr;
    u32 first = sx != nullptr ? sx->spec_first : 0;
    while (sx != nullptr && first < sx->spec_end && (kw_at(s, first) == Kw::const_ || kw_at(s, first) == Kw::volatile_)) ++first;
    if (sx == nullptr || p->decls.data[tmpl].kind != DeclKind::FunctionTemplate || kw_at(s, first) != Kw::typename_) return false;
    Deduction own = {};
    deduction_begin(s, &own, tmpl);
    bool named = false;
    bool nested = false;  // (after a "::" that follows the name of one)
    for (u32 tok = first + 1; tok < sx->spec_end; ++tok) {
        if (tok_is(s, tok, Tok::ColonColon)) nested = nested || named;
        if (tok_at(s, tok).kind != Tok::Identifier) continue;
        // (Not a template template parameter's: clang takes "typename P<T>::type" for the more specialized beside "typename P<T, U...>::type".)
        for (u32 i = 0; i < own.count; ++i) {
            if (p->tok_ref.data[tok] != own.params[i]) continue;
            if (p->decls.data[own.params[i]].kind == DeclKind::TemplateTemplateParam) return false;
            named = true;
        }
    }
    return nested;
}

// Whether the first `argc` parameter types of function `fn`, as written, are each told: see type_is_told.
// (`read`, if not 0: its type as read in the instance of its class.)
static bool parameters_are_told(Sema* s, u32 fn, u32 argc, QualType read = 0) {
    const QualType written = read != 0 ? read : decl_type_written(s, fn);
    const Type ft = written != 0 ? canonical_type(s, written) : Type{};
    // (A pack that is the last takes the arguments from its place on.)
    const bool rest =
        ft.kind == TypeKind::Function && ft.c != 0 && canonical_type(s, s->type_lists.data[ft.b + ft.c - 1]).kind == TypeKind::PackExpansion;
    bool told = ft.kind == TypeKind::Function && (ft.c >= argc || rest);
    for (u32 i = 0; i < argc && i < ft.c && told; ++i) {
        const QualType type = s->type_lists.data[ft.b + i];
        const Type of = canonical_type(s, type);
        const bool within = of.kind == TypeKind::PackExpansion || of.kind == TypeKind::LValueRef || of.kind == TypeKind::RValueRef;
        const TypeKind nested = within ? canonical_type(s, of.a).kind : of.kind;
        told = type_is_told(s, type, 0) || (nested == TypeKind::Unresolved && nested_in_own(s, fn, i));
    }
    return told;
}

bool names_undeduced(Deduction* d, QualType t, u32 depth);

// Whether two types written in one class are the same. (The class's own name, in it as a template, is only a name there, "const F&".)
static bool same_in_one_class(Sema* s, QualType x, QualType y) {
    x = canonical(s, x);
    y = canonical(s, y);
    // (By value or by reference is no matter, [temp.deduct.partial]/5 to /7.)
    const auto referred = [s](QualType t) {
        const Type of = type_of(s, t & ~kQualMask);
        return (of.kind == TypeKind::LValueRef || of.kind == TypeKind::RValueRef ? canonical(s, of.a) : t) & ~kQualMask;
    };
    x = referred(x);
    y = referred(y);
    for (u32 depth = 0; depth < 8 && x != y; ++depth) {
        const Type a = type_of(s, x & ~kQualMask);
        const Type b = type_of(s, y & ~kQualMask);
        if (a.kind != b.kind || a.flags != b.flags || (x & kQualMask) != (y & kQualMask)) return false;
        if (a.kind == TypeKind::Unresolved) {
            if (a.b == 0 || b.b == 0 || tok_at(s, a.b).kind != Tok::Identifier || tok_at(s, b.b).kind != Tok::Identifier ||
                tok_at(s, a.b).ident != tok_at(s, b.b).ident)
                return false;
            const auto alone = [s](u32 tok) {
                return !tok_is(s, tok + 1, Tok::ColonColon) && !tok_is(s, tok + 1, Tok::Less) && !tok_is(s, tok - 1, Tok::ColonColon);
            };
            return alone(a.b) && alone(b.b);
        }
        if (a.kind != TypeKind::Pointer && a.kind != TypeKind::LValueRef && a.kind != TypeKind::RValueRef) return false;
        x = canonical(s, a.a);
        y = canonical(s, b.a);
    }
    return x == y;
}

// Whether one of the first `argc` parameters of the function type `ft` names the template's parameter `at`.
// (Those that `same`, not null, has the same are left out.)
static bool parameters_name(Sema* s, Deduction* d, u32 at, const Type& ft, u32 argc, const Type* same = nullptr) {
    for (u32 k = 0; k < d->count; ++k) {
        const DeclKind kind = s->p->decls.data[d->params[k]].kind;
        d->slots[k].kind = k == at ? ArgKind::None : kind == DeclKind::TemplateTypeParam ? ArgKind::Type : ArgKind::Value;
    }
    for (u32 k = 0; k < argc && k < ft.c; ++k) {
        if (same != nullptr && k < same->c && same_in_one_class(s, s->type_lists.data[ft.b + k], s->type_lists.data[same->b + k])) continue;
        // (A pack by its pattern, "T&&...".)
        const Type of = canonical_type(s, s->type_lists.data[ft.b + k]);
        if (names_undeduced(d, of.kind == TypeKind::PackExpansion ? of.a : s->type_lists.data[ft.b + k], 0)) return true;
    }
    return false;
}

// Whether a parameter of `d`'s template is a value whose type names another parameter, "template <class T, T V>": a
// value of a type that is written out orders it, [temp.func.order], which deducing one from the other does not show.
// Not one with a default that none of the first `argc` parameters of function `fn` names, "template <class T,
// enable_if_t<B, int> = 0> void swap(T&, T&)": nothing is deduced for it, so it orders nothing.
static bool value_type_may_order(Sema* s, Deduction* d, u32 fn, u32 argc) {
    const QualType written = decl_type_written(s, fn);
    const Type ft = written != 0 ? canonical_type(s, written) : Type{};
    if (ft.kind != TypeKind::Function) return true;
    argc = min_of(argc, ft.c);
    for (u32 i = 0; i < d->count; ++i) {
        const u32 param = d->params[i];
        if (s->p->decls.data[param].kind != DeclKind::TemplateValueParam) continue;
        // (Written in keywords, "int N" or "auto V": of no parameter's type.)
        const DeclSyntax* sx = syntax_or_null(s, param);
        bool builtin = sx != nullptr && sx->spec_first < sx->spec_end;
        for (u32 k = builtin ? sx->spec_first : 0; builtin && k < sx->spec_end; ++k) {
            builtin = tok_at(s, k).kind == Tok::Identifier && tok_at(s, k).reserved != 0 && kw_at(s, k) != Kw::decltype_;
        }
        if (builtin) continue;
        const QualType type = decl_type(s, param, 0);
        if (type != 0 && !is_unresolved(s, type)) continue;
        if (s->p->decls.data[param].init == 0 || parameters_name(s, d, i, ft, argc)) return true;
    }
    return false;
}

// Whether the parameters of two function types written in templates certainly differ, in number or one of them in its type.
static bool functions_take_apart(Sema* s, const Type& at, const Deduction* da, const Type& bt, const Deduction* db) {
    if (at.c != bt.c) return true;
    for (u32 i = 0; i < at.c; ++i) {
        const QualType x = canonical(s, s->type_lists.data[at.b + i]);
        const QualType y = canonical(s, s->type_lists.data[bt.b + i]);
        if (x == y) continue;
        if (!is_unresolved(s, x) || !is_unresolved(s, y)) return true;
        const Type xt = type_of(s, x);
        const Type yt = type_of(s, y);
        const bool x_refers = xt.kind == TypeKind::LValueRef || xt.kind == TypeKind::RValueRef;
        const bool y_refers = yt.kind == TypeKind::LValueRef || yt.kind == TypeKind::RValueRef;
        if ((x_refers || y_refers) && (xt.kind != yt.kind || qt_quals(canonical(s, xt.a)) != qt_quals(canonical(s, yt.a)))) return true;
        if (type_is_told(s, x, 0) && type_is_told(s, y, 0) && !same_by_position(s, x, y, *da, *db, 0)) return true;
    }
    return false;
}

// Whether two function templates are not compared by their constraints, [temp.func.order]/6: their parameters, the template's or the
// function's, differ in number, kind or type ("f(T)" and "f(T&&)"), so that neither is the more specialized whatever is required.
// (`a_read` and `b_read`, if not 0: their types as read in the instances of their classes.)
static bool constraints_not_compared(Sema* s, u32 a_fn, const Deduction* da, u32 b_fn, const Deduction* db, QualType a_read = 0,
                                     QualType b_read = 0) {
    // ("g(T) const" beside "g(T) volatile": the object is a parameter of another type in each.)
    const QualType a_type = decl_type_written(s, a_fn);
    const QualType b_type = decl_type_written(s, b_fn);
    if (a_type != 0 && b_type != 0) {
        const u32 a_quals = canonical_type(s, a_type).flags & (kTypeConst | kTypeVolatile);
        const u32 b_quals = canonical_type(s, b_type).flags & (kTypeConst | kTypeVolatile);
        if ((a_quals & ~b_quals) != 0 && (b_quals & ~a_quals) != 0) return true;
    }
    if (parameter_lists_differ(s, da, db)) return true;
    if (a_read == 0) a_read = decl_type_written(s, a_fn);
    if (b_read == 0) b_read = decl_type_written(s, b_fn);
    return functions_take_apart(s, canonical_type(s, a_read), da, canonical_type(s, b_read), db);
}

bool names_own_parameters_alone(Sema* s, u32 tmpl, u32 argc, u32 beside) {
    const u32 fn = s->p->decls.data[tmpl].target;
    const QualType written = fn != 0 ? decl_type_written(s, fn) : 0;
    const Type ft = written != 0 ? canonical_type(s, written) : Type{};
    // (A pack takes the arguments from its place on.)
    if (ft.kind != TypeKind::Function || (ft.c < argc && !function_ends_in_pack(s, tmpl))) return false;
    Deduction d = {};
    deduction_begin(s, &d, tmpl);
    const u32 other = beside != 0 && s->p->decls.data[beside].parent == s->p->decls.data[tmpl].parent ? s->p->decls.data[beside].target : 0;
    const QualType other_written = other != 0 ? decl_type_written(s, other) : 0;
    const Type of = other_written != 0 ? canonical_type(s, other_written) : Type{};
    return !parameters_name(s, &d, d.count, ft, min_of(argc, ft.c), of.kind == TypeKind::Function ? &of : nullptr);
}

// Whether function template `tmpl`'s function has a parameter pack among its parameters.
bool function_ends_in_pack(Sema* s, u32 tmpl) {
    const Parser* p = s->p;
    u32 fn = tmpl != 0 ? p->decls.data[tmpl].target : 0;
    if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) return false;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Param && (p->decls.data[c].flags & kDeclPack)) return true;
    }
    return false;
}

// Whether the type of value parameter `x` is "auto" and nothing else.
static bool written_auto(Sema* s, const DeclSyntax& x) { return x.spec_end == x.spec_first + 1 && kw_at(s, x.spec_first) == Kw::auto_; }

// Whether function `fn`, whose template's parameters `own` has, is constrained at all.
static bool has_constraints(Sema* s, u32 fn, const Deduction& own) {
    bool any = leading_requires(s, fn) != 0 || trailing_requires(s, fn) != 0;
    for (u32 i = 0; i < own.count && !any; ++i) any = is_constrained_param(s, own.params[i]);
    return any;
}

bool function_templates_surely_tied(Sema* s, u32 a, u32 b, u32 argc) {
    const Parser* p = s->p;
    u32 a_fn = p->decls.data[a].target;
    u32 b_fn = p->decls.data[b].target;
    if (a == b || a_fn == 0 || b_fn == 0 || function_template_again(s, a, b)) return false;
    const u32 fns[2] = {a_fn, b_fn};
    if (function_ends_in_pack(s, a) && function_ends_in_pack(s, b)) {
        // (A pack takes the arguments from its place on: "f(T...)" beside "f(U...)" given three.)
        const u32 a_count = canonical_type(s, decl_type_written(s, a_fn)).c;
        if (a_count == canonical_type(s, decl_type_written(s, b_fn)).c) argc = min_of(argc, a_count);
    }
    const bool from_b = deducible_from(s, a, b, argc);
    const bool from_a = deducible_from(s, b, a, argc);
    // (Each deducible from the other, or neither: "f(T*, U)" and "f(T, U*)". Neither is only told where every
    // parameter type is told, so that a deduction that fails has really failed.)
    // (Or one is, but for a parameter whose reference is the more qualified in the other: see function_template_order. The one that is not is
    // told by the other's parameters.)
    if (from_a != from_b) {
        if (function_template_order(s, a, b, argc) != 0 || !parameters_are_told(s, from_b ? a_fn : b_fn, argc)) return false;
    } else if (from_a) {
        const int order = reference_qualifier_order(s, a, b, argc);
        // (Of each the references of one parameter are the nearer, "f(const T&, U&&)" and "f(T&, const U&)": neither is the more specialized.)
        if (order != 0 && (order != 2 || !parameters_are_told(s, a_fn, argc) || !parameters_are_told(s, b_fn, argc))) return false;
    }
    if (!from_a && !from_b && (!parameters_are_told(s, a_fn, argc) || !parameters_are_told(s, b_fn, argc))) return false;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, a);
    deduction_begin(s, &db, b);
    bool constrained = trailing_requires(s, a_fn) != 0 || trailing_requires(s, b_fn) != 0;
    for (u32 i = 0; i < da.count; ++i) constrained = constrained || is_constrained_param(s, da.params[i]);
    for (u32 i = 0; i < db.count; ++i) constrained = constrained || is_constrained_param(s, db.params[i]);
    // (Not where a parameter the call gives nothing for is of a type an expression says, "decltype(T{.x = 1}) = {}": whether that is
    // well-formed for these arguments is not always told.)
    for (const u32 fn : fns) {
        const Type ft = canonical_type(s, decl_type_written(s, fn));
        for (u32 i = argc; i < ft.c; ++i) {
            if (canonical_type(s, s->type_lists.data[ft.b + i]).kind == TypeKind::Unresolved) return false;
        }
    }
    // (Nor where value parameters of two types are deduced, "template <int N> int f(I<N>)" and "template <long N> int f(I<N>)": the value
    // has one type, and the other is not deduced from it, [temp.deduct.type]/17.)
    // (Where neither is deduced from the other, whatever those say, there is nothing to tell.)
    for (u32 i = 0; (from_a || from_b) && argc != 0 && i < da.count && i < db.count; ++i) {
        const DeclSyntax* x = syntax_or_null(s, da.params[i]);
        const DeclSyntax* y = syntax_or_null(s, db.params[i]);
        if (p->decls.data[da.params[i]].kind != DeclKind::TemplateValueParam || p->decls.data[db.params[i]].kind != DeclKind::TemplateValueParam) continue;
        if (!parameters_name(s, &da, i, canonical_type(s, decl_type_written(s, a_fn)), argc) && !parameters_name(s, &db, i, canonical_type(s, decl_type_written(s, b_fn)), argc)) continue;
        // ("auto" takes a value of any type, and what is of its type is taken for any other: neither side is told apart by it.)
        if (x != nullptr && y != nullptr && (written_auto(s, *x) || written_auto(s, *y))) continue;
        if (x == nullptr || y == nullptr || x->spec_end - x->spec_first != y->spec_end - y->spec_first) return false;
        for (u32 k = 0; k < x->spec_end - x->spec_first; ++k) {
            if (tok_at(s, x->spec_first + k).kind != Tok::Identifier || tok_at(s, x->spec_first + k).ident != tok_at(s, y->spec_first + k).ident) return false;
        }
    }
    // (Unless the parameters are the same ones: "template <auto... V> f(const C<V...>&)" beside "f(const C<V...>&, int = 0)".)
    const Type at = canonical_type(s, decl_type_written(s, a_fn));
    const Type bt = canonical_type(s, decl_type_written(s, b_fn));
    bool same = from_a && from_b && argc <= at.c && argc <= bt.c && same_template_params(s, a, b);
    for (u32 i = 0; i < argc && same; ++i) same = same_by_position(s, canonical(s, s->type_lists.data[at.b + i]), canonical(s, s->type_lists.data[bt.b + i]), da, db, 0);
    if (!same && (from_a || from_b) && (value_type_may_order(s, &da, a_fn, argc) || value_type_may_order(s, &db, b_fn, argc))) return false;
    if (!(from_a && from_b) || constraints_not_compared(s, a_fn, &da, b_fn, &db)) return true;
    if (has_constraints(s, a_fn, da) && has_constraints(s, b_fn, db) && classes_around(s, a) != classes_around(s, b))
        return function_constraints_order(s, a_fn, &da, b_fn, &db, 0, 0, true) == 0;
    if (constrained) return function_constraints_apart(s, a_fn, &da, b_fn, &db);
    // Neither constrained, or each by a requires-clause with a part of its own, which the
    // other's does not imply.
    u32 a_clause = leading_requires(s, a_fn);
    u32 b_clause = leading_requires(s, b_fn);
    if ((a_clause == 0) != (b_clause == 0)) return false;
    if (a_clause == 0) return true;
    const u32* a_node = p->requires_clauses.find(a_clause);
    const u32* b_node = p->requires_clauses.find(b_clause);
    if (a_node != nullptr && b_node != nullptr && constraint_has_own_atom(s, *a_node, 0) && constraint_has_own_atom(s, *b_node, 0)) return true;
    return function_constraints_apart(s, a_fn, &da, b_fn, &db);
}

bool member_templates_surely_tied(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst, u32 argc) {
    const Parser* p = s->p;
    const u32 a_fn = p->decls.data[a].target;
    const u32 b_fn = p->decls.data[b].target;
    if (a == b || a_fn == 0 || b_fn == 0) return false;
    const QualType a_read = templated_type(s, a, a_inst);
    const QualType b_read = templated_type(s, b, b_inst);
    if (!parameters_are_told(s, a_fn, argc, a_read) || !parameters_are_told(s, b_fn, argc, b_read)) return false;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, a);
    deduction_begin(s, &db, b);
    // (A value's type may order them: see function_templates_surely_tied.)
    // (Where both have values, and not all of one type.)
    QualType value_type = 0;
    bool values_in[2] = {};
    bool several_types = false;
    const Deduction* const both[2] = {&da, &db};
    for (const Deduction* d : both) {
        for (u32 i = 0; i < d->count; ++i) {
            const DeclKind kind = p->decls.data[d->params[i]].kind;
            if (kind == DeclKind::TemplateTypeParam) continue;
            // (One with no name, "typename If<(sizeof(T) > 1), int>::type = 0", is deduced from none of the parameters.)
            if (kind == DeclKind::TemplateValueParam && p->decls.data[d->params[i]].name == 0 && p->decls.data[d->params[i]].init != 0) continue;
            const QualType type = kind == DeclKind::TemplateValueParam ? decl_type_written(s, d->params[i]) : 0;
            if (type == 0 || is_unresolved(s, type)) return false;
            values_in[d == &db] = true;
            several_types = several_types || (value_type != 0 && canonical(s, type) != value_type);
            value_type = canonical(s, type);
        }
    }
    if (values_in[0] && values_in[1] && several_types) return false;
    if (function_template_order_in(s, a, a_inst, b, b_inst, argc) != 0) return false;
    if (!function_templates_alike(s, a, b, argc, a_inst, b_inst)) return true;
    const bool a_constrained = has_constraints(s, a_fn, da);
    const bool b_constrained = has_constraints(s, b_fn, db);
    return (!a_constrained && !b_constrained) || (a_constrained && b_constrained && classes_around(s, a) != classes_around(s, b)) ||
           constraints_not_compared(s, a_fn, &da, b_fn, &db, a_read, b_read);
}

int function_template_constraint_order(Sema* s, u32 a, u32 b, u32 argc, u32 a_inst, u32 b_inst) {
    const Parser* p = s->p;
    u32 a_fn = p->decls.data[a].target;
    u32 b_fn = p->decls.data[b].target;
    if (a_fn == 0 || b_fn == 0) return 0;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, a);
    deduction_begin(s, &db, b);
    if (constraints_not_compared(s, a_fn, &da, b_fn, &db, a_inst != 0 ? templated_type(s, a, a_inst) : 0,
                                 b_inst != 0 ? templated_type(s, b, b_inst) : 0))
        return 0;
    const bool a_constrained = has_constraints(s, a_fn, da);
    const bool b_constrained = has_constraints(s, b_fn, db);
    if (!a_constrained && !b_constrained) return 0;
    if (!function_templates_alike(s, a, b, argc, a_inst, b_inst)) return 0;
    if (a_constrained && b_constrained) return function_constraints_order(s, a_fn, &da, b_fn, &db, 0, 0, classes_around(s, a) != classes_around(s, b));
    return a_constrained ? -1 : 1;
}

// Of two guides that are equally specialized, the one whose constraints subsume the other's: -1 for `a`, 1 for `b`, 0 where neither is
// or they are not compared. (A constructor's guide has the parameters and the constraints of its class template, `params`, before its own.)
static int class_guide_constraint_order(Sema* s, const ClassGuide& a, const ClassGuide& b, u32 params) {
    const Parser* p = s->p;
    const ClassGuide* guides[2] = {&a, &b};
    Deduction own[2] = {};
    u32 cls[2] = {};
    bool constrained[2] = {};
    for (u32 i = 0; i < 2; ++i) {
        const ClassGuide& g = *guides[i];
        deduction_begin(s, &own[i], g.constructor ? params : g.tmpl);
        if (g.constructor) {
            cls[i] = p->decls.data[params].target;
            if (own[i].count > kMaxParams) return 0;
            if (g.tmpl != 0) own[i].count += template_params(s, g.tmpl, own[i].params + own[i].count, kMaxParams - own[i].count);
        }
        if (own[i].count > kMaxParams) return 0;
        constrained[i] = leading_requires(s, g.fn) != 0 || trailing_requires(s, g.fn) != 0 || (cls[i] != 0 && leading_requires(s, cls[i]) != 0);
        for (u32 k = 0; k < own[i].count; ++k) constrained[i] = constrained[i] || is_constrained_param(s, own[i].params[k]);
    }
    if ((!constrained[0] && !constrained[1]) || constraints_not_compared(s, a.fn, &own[0], b.fn, &own[1])) return 0;
    if (constrained[0] && constrained[1]) return function_constraints_order(s, a.fn, &own[0], b.fn, &own[1], cls[0], cls[1]);
    return constrained[0] ? -1 : 1;
}

bool function_templates_alike(Sema* s, u32 a, u32 b, u32 argc, u32 a_inst, u32 b_inst) {
    return deducible_from(s, a, b, argc, false, a_inst, b_inst) && deducible_from(s, b, a, argc, false, b_inst, a_inst) &&
           type_reference_order(s, templated_type(s, a, a_inst), templated_type(s, b, b_inst), argc, false, 0, a, b) == 0;
}

int function_template_order(Sema* s, u32 a, u32 b, u32 argc, bool swap) {
    bool a_from_b = deducible_from(s, a, b, argc, swap);  // b is at least as specialized as a
    bool b_from_a = deducible_from(s, b, a, argc, swap);
    if (a_from_b != b_from_a) {
        // (Not where a parameter that each is deduced from the other's has the more qualified reference in the other one, "f(T&, U)" and
        // "f(T&&, A<U>)": neither is at least as specialized in all, [temp.deduct.partial]/9 to /11.)
        const int better = b_from_a ? -1 : 1;
        for (u32 i = 0; i < argc && argc > 1 && (!swap || argc == 2); ++i) {
            const u32 other = swap ? 1 - i : i;  // (the parameter of `b` beside that of `a`)
            if (reference_qualifier_order(s, a, b, i + 1, swap, i) == -better && deducible_from(s, a, b, i + 1, swap, 0, 0, i) &&
                deducible_from(s, b, a, other + 1, swap, 0, 0, other))
                return 0;
        }
        return better;
    }
    if (!a_from_b) return 0;
    int order = reference_qualifier_order(s, a, b, argc, swap);
    return order == 2 ? 0 : order;
}

int function_template_order_in(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst, u32 argc) {
    bool a_from_b = deducible_from(s, a, b, argc, false, a_inst, b_inst);
    bool b_from_a = deducible_from(s, b, a, argc, false, b_inst, a_inst);
    if (a_from_b != b_from_a) {
        // (As function_template_order has it.)
        const int better = b_from_a ? -1 : 1;
        for (u32 i = 0; i < argc && argc > 1; ++i) {
            if (type_reference_order(s, templated_type(s, a, a_inst), templated_type(s, b, b_inst), i + 1, false, i, a, b) == -better &&
                deducible_from(s, a, b, i + 1, false, a_inst, b_inst, i) && deducible_from(s, b, a, i + 1, false, b_inst, a_inst, i))
                return 0;
        }
        return better;
    }
    if (!a_from_b) return 0;
    const int order = type_reference_order(s, templated_type(s, a, a_inst), templated_type(s, b, b_inst), argc, false, 0, a, b);
    return order == 2 ? 0 : order;
}

// A lambda's call operator as a template: its parameters, those written in "<...>" and then one for each "auto", which the lambda's
// parameter of that type stands for, and its function's type with them in it.
struct LambdaTemplate {
    Deduction own;
    QualType type;  // 0 where it is not told
    bool packed;    // its last parameter is a pack
    bool constrained;
};

// `type`, of a parameter of a lambda, with `named` for the "auto" in it.
QualType with_auto_named(Sema* s, QualType type, QualType named, u32 depth) {
    type = canonical(s, type);
    const u32 quals = qt_quals(type) & kQualMask;
    const Type t = type_of(s, type);
    if (depth > 16) return type;
    if (t.kind == TypeKind::Unresolved && static_cast<Why>(t.a) == Why::Auto) return named | quals;
    if (!is_unresolved(s, type)) return type;
    const bool refers = t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef;
    const bool inner = t.kind == TypeKind::Pointer || t.kind == TypeKind::PackExpansion || t.kind == TypeKind::MemberPointer ||
                       t.kind == TypeKind::Array || t.kind == TypeKind::Function;
    if (!inner && !refers) return type;
    const QualType to = with_auto_named(s, t.a, named, depth + 1);
    if (t.kind == TypeKind::Array) return type_array(s, to, t.b, (t.flags & kTypeIncomplete) != 0);
    if (t.kind == TypeKind::Function) return type_function(s, to, s->type_lists.data + t.b, t.c, static_cast<u16>(t.flags & ~kTypeUnresolvedPart));
    if (refers) return type_reference(s, to, t.kind == TypeKind::RValueRef);
    if (t.kind == TypeKind::PackExpansion) return type_pack_expansion(s, to);
    return (t.kind == TypeKind::Pointer ? type_pointer(s, to) : type_member_pointer(s, to, t.b)) | quals;
}

static void lambda_template_begin(Sema* s, const CallTemplate& of, LambdaTemplate* out) {
    const Parser* p = s->p;
    if (of.closure == 0) {
        deduction_begin(s, &out->own, of.tmpl);
        out->type = templated_type(s, of.tmpl, of.inst);
        out->constrained = function_template_constrained(s, of.tmpl);
        const Type f = out->type != 0 ? canonical_type(s, out->type) : Type{};
        out->packed =
            f.kind == TypeKind::Function && f.c != 0 && type_of(s, canonical(s, s->type_lists.data[f.b + f.c - 1])).kind == TypeKind::PackExpansion;
        return;
    }
    const Type c = canonical_type(s, of.closure);
    const Node n = p->nodes.data[c.a];
    Deduction* d = &out->own;
    d->s = s;
    d->function = true;
    d->count = lambda_template_params(s, c.a, d->params, kMaxParams);
    u32 clauses[3] = {};
    lambda_clauses(s, c.a, clauses);
    out->constrained = clauses[1] != 0 || clauses[2] != 0;
    Temp temp = temp_begin(&s->scratch);
    QualType* params = push_array<QualType>(&s->scratch, n.op + 1u);
    bool told = true;
    u32 count = 0;
    for (u32 param = n.ref; param != 0 && count < n.op && told; param = p->decls.data[param].next, ++count) {
        QualType type = expr_decl_type(s, param, c.d);
        told = type != 0 && d->count < kMaxParams;
        if (!told) break;
        if (lambda_param_auto(s, param) != 0) {
            d->params[d->count++] = param;
            type = with_auto_named(s, type, type_param(s, param), 0);
        }
        out->packed = (p->decls.data[param].flags & kDeclPack) != 0;
        if (out->packed && type_of(s, canonical(s, type)).kind != TypeKind::PackExpansion) type = type_pack_expansion(s, type);
        params[count] = type;
    }
    if (told) out->type = type_function(s, type_builtin(s, Builtin::Void), params, count, 0);
    d->depth = d->count != 0 ? param_depth(s, d->params[0]) : 0;
    for (u32 i = 0; i < d->count; ++i) out->constrained = out->constrained || is_constrained_param(s, d->params[i]);
    temp_end(temp);
}

// Whether `general`'s parameters from the one at `first` up to `argc` are deduced from `special`'s.
static bool lambda_deducible(Sema* s, LambdaTemplate* general, const LambdaTemplate& special, u32 argc, u32 first) {
    std::memset(static_cast<void*>(general->own.slots), 0, sizeof(general->own.slots));
    general->own.ordering = true;
    general->own.from_bound = 0;
    return type_deducible_with(s, &general->own, 0, general->type, special.type, argc, false, first);
}

// Whether two lambdas' templates have the same parameters, those of the template ("auto" as "class T") and those of the function, which is
// where their constraints are compared, [temp.func.order]/6.
static bool lambda_heads_alike(Sema* s, const LambdaTemplate& a, const LambdaTemplate& b) {
    const Parser* p = s->p;
    const Type at = canonical_type(s, a.type);
    const Type bt = canonical_type(s, b.type);
    bool alike = a.own.count == b.own.count && at.c == bt.c;
    for (u32 i = 0; i < a.own.count && alike; ++i) {
        const Decl& x = p->decls.data[a.own.params[i]];
        const Decl& y = p->decls.data[b.own.params[i]];
        alike =
            (x.kind == DeclKind::TemplateValueParam) == (y.kind == DeclKind::TemplateValueParam) && (x.flags & kDeclPack) == (y.flags & kDeclPack);
    }
    for (u32 i = 0; i < at.c && alike; ++i) {
        const QualType x = canonical(s, s->type_lists.data[at.b + i]);
        const QualType y = canonical(s, s->type_lists.data[bt.b + i]);
        alike = x == y || same_by_position(s, x, y, a.own, b.own, 0);
    }
    return alike;
}

int call_template_order(Sema* s, const CallTemplate& a_of, const CallTemplate& b_of, u32 argc) {
    Temp temp = temp_begin(&s->scratch);
    LambdaTemplate* a = push_struct<LambdaTemplate>(&s->scratch);
    LambdaTemplate* b = push_struct<LambdaTemplate>(&s->scratch);
    *a = LambdaTemplate{};
    *b = LambdaTemplate{};
    lambda_template_begin(s, a_of, a);
    lambda_template_begin(s, b_of, b);
    int order = 0;
    // (A pack that the other has a parameter for, "(T, U...)" and "(T, int = 7)", tells neither.)
    const auto ends_beyond = [&](QualType with, QualType without) { return canonical_type(s, with).c > canonical_type(s, without).c; };
    if (a->type != 0 && b->type != 0) {
        const bool a_from_b = lambda_deducible(s, a, *b, argc, 0);
        const bool b_from_a = lambda_deducible(s, b, *a, argc, 0);
        if (a_from_b != b_from_a) {
            // (As function_template_order has it.)
            order = b_from_a ? -1 : 1;
            for (u32 i = 0; i < argc && argc > 1 && order != 0; ++i) {
                if (type_reference_order(s, a->type, b->type, i + 1, false, i) == -order && lambda_deducible(s, a, *b, i + 1, i) &&
                    lambda_deducible(s, b, *a, i + 1, i))
                    order = 0;
            }
        } else if (a_from_b) {
            order = type_reference_order(s, a->type, b->type, argc, false);
            if (order == 2) {
                order = 0;
            } else if (order == 0 && a->packed != b->packed && ends_beyond(a->packed ? a->type : b->type, a->packed ? b->type : a->type)) {
                order = a->packed ? 1 : -1;
            } else if (order == 0 && (a->constrained || b->constrained) && lambda_heads_alike(s, *a, *b)) {
                order = a->constrained ? -1 : 1;
                if (a->constrained && b->constrained) {
                    Normalized x = normalized_begin(s);
                    Normalized y = normalized_begin(s);
                    u32* stand = push_array<u32>(&s->scratch, a->own.count + 1);
                    for (u32 i = 0; i < a->own.count; ++i) stand[i] = param_token(s, a->own.params[i]);
                    const auto normalize = [&](const CallTemplate& of, const Deduction* with, Normalized* out) {
                        normalize_function_constraints(s, of.closure != 0 ? 0 : templated_function(s->p, of.tmpl), with, stand, out, 0,
                                                       of.closure != 0 ? canonical_type(s, of.closure).a : 0);
                    };
                    normalize(a_of, &a->own, &x);
                    if (!x.failed) normalize(b_of, &b->own, &y);
                    order = subsumption_order(s, &x, &y);
                }
            }
        }
    }
    temp_end(temp);
    return order;
}

// The function type `f` as the one parameter of another function's type, a pointer to it, without a noexcept. Less its last parameter if
// `shorter`.
static QualType as_one_parameter(Sema* s, const Type& f, bool shorter) {
    const u16 flags = static_cast<u16>(f.flags & ~(kTypeNoexcept | kTypeNoexceptParam | kTypeUnresolvedPart));
    const QualType pointer = type_pointer(s, type_function(s, f.a, s->type_lists.data + f.b, shorter ? f.c - 1 : f.c, flags));
    return type_function(s, type_builtin(s, Builtin::Void), &pointer, 1, 0);
}

int function_address_order(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst, u32 argc) {
    const QualType types[2] = {templated_type(s, a, a_inst), templated_type(s, b, b_inst)};
    Type fns[2] = {};
    bool packs[2] = {};  // whether the last parameter is a pack
    for (u32 i = 0; i < 2; ++i) {
        fns[i] = types[i] != 0 ? type_of(s, type_of(s, types[i]).canonical) : Type{};
        if (fns[i].kind != TypeKind::Function) return 0;
        packs[i] = fns[i].c != 0 && type_of(s, canonical(s, s->type_lists.data[fns[i].b + fns[i].c - 1])).kind == TypeKind::PackExpansion;
    }
    bool from_other[2] = {};  // each is deducible from the other
    // ("T&&" is deduced as "T" from a parameter that is an lvalue reference, [temp.deduct.type]/10: "f(T&&)" from "f(const U&)", which is the
    // more specialized.)
    const auto from = [&](u32 to, bool ignored) {
        Deduction d = {};
        deduction_begin(s, &d, to == 0 ? a : b);
        const Type& other = fns[1 - to];
        Type taken = fns[to];
        Temp temp = temp_begin(&s->scratch);
        Array<QualType> params = {};
        params.init(&s->scratch, taken.c + 1);
        for (u32 i = 0; i < taken.c; ++i) {
            QualType one = s->type_lists.data[taken.b + i];
            const Type c = type_of(s, canonical(s, one));
            if (i < other.c && c.kind == TypeKind::RValueRef &&
                type_of(s, canonical(s, s->type_lists.data[other.b + i])).kind == TypeKind::LValueRef) {
                const Type of = type_of(s, canonical(s, c.a) & ~kQualMask);
                if (qt_quals(canonical(s, c.a)) == 0 && of.kind == TypeKind::Param && param_place(d, of.a) < d.count) one = c.a;
            }
            params.push(one);
        }
        const u16 flags = static_cast<u16>(taken.flags & ~(kTypeNoexcept | kTypeNoexceptParam | kTypeUnresolvedPart));
        const QualType pointer = type_pointer(s, type_function(s, taken.a, params.data, params.count, flags));
        temp_end(temp);
        return type_deducible_from(s, to == 0 ? a : b, type_function(s, type_builtin(s, Builtin::Void), &pointer, 1, 0),
                                   as_one_parameter(s, other, ignored), 1, false);
    };
    for (u32 i = 0; i < 2; ++i) {
        // (A pack of the other's that nothing here corresponds to is ignored, [temp.deduct.type]/10.)
        const bool ignored = packs[1 - i] && !packs[i] && fns[1 - i].c == fns[i].c + 1;
        from_other[i] = from(i, ignored);
    }
    if (from_other[0] != from_other[1]) return from_other[1] ? -1 : 1;
    if (!from_other[0]) return 0;
    if (packs[0] != packs[1]) return packs[1] ? -1 : 1;
    return function_template_constraint_order(s, a, b, argc);
}

// Of two function templates, `a` and `b`, as functions of the types `at` and `bt`, which the constraints prefer where they take the same:
// -1 for `a`, 1 for `b`, 0 for neither.
static int constraints_of_alike(Sema* s, u32 a, const Type& at, u32 b, const Type& bt) {
    const u32 a_fn = s->p->decls.data[a].target;
    const u32 b_fn = s->p->decls.data[b].target;
    if (a_fn == 0 || b_fn == 0) return 0;
    Deduction da = {};
    Deduction db = {};
    deduction_begin(s, &da, a);
    deduction_begin(s, &db, b);
    if (da.count != db.count || parameter_lists_differ(s, &da, &db) || functions_take_apart(s, at, &da, bt, &db)) return 0;
    const bool a_constrained = has_constraints(s, a_fn, da);
    const bool b_constrained = has_constraints(s, b_fn, db);
    if (a_constrained && b_constrained) return function_constraints_order(s, a_fn, &da, b_fn, &db);
    return a_constrained == b_constrained ? 0 : a_constrained ? -1 : 1;
}

int member_beside_free_order(Sema* s, u32 member, u32 member_inst, QualType cls, u32 free, u32 free_inst, u32 argc, bool swap, bool* apart) {
    const QualType member_type = templated_type(s, member, member_inst);
    const QualType free_type = templated_type(s, free, free_inst);
    if (member_type == 0 || free_type == 0 || cls == 0) return 0;
    const Type mt = type_of(s, type_of(s, member_type).canonical);
    const Type ft = type_of(s, type_of(s, free_type).canonical);
    if (mt.kind != TypeKind::Function || ft.kind != TypeKind::Function || ft.c == 0 || mt.c + 1 > kMaxCallArgs || (swap && (mt.c != 1 || ft.c != 2))) return 0;
    // (The object first: "&&" for a function so qualified, or for one with no "&" beside a parameter that is "&&", [temp.func.order]/3.)
    const Type first = type_of(s, canonical(s, s->type_lists.data[ft.b + (swap ? 1u : 0u)]));
    const bool rvalue = (mt.flags & kTypeRefRValue) || (!(mt.flags & kTypeRefLValue) && first.kind == TypeKind::RValueRef);
    const u32 quals = ((mt.flags & kTypeConst) ? u32{kQualConst} : 0u) | ((mt.flags & kTypeVolatile) ? u32{kQualVolatile} : 0u);
    QualType params[kMaxCallArgs] = {};
    params[0] = type_reference(s, cls | quals, rvalue);
    for (u32 i = 0; i < mt.c; ++i) params[i + 1] = s->type_lists.data[mt.b + i];
    if (swap) {
        params[1] = params[0];
        params[0] = s->type_lists.data[mt.b];
    }
    const QualType with_object = type_function(s, mt.a, params, mt.c + 1, static_cast<u16>(mt.flags & kTypeVariadic));
    const bool member_from_free = type_deducible_from(s, member, with_object, free_type, argc, false);
    const bool free_from_member = type_deducible_from(s, free, free_type, with_object, argc, false);
    // (Unless, the operands swapped, the other one is the more specialized for an operand each takes anything for: a "const T&" where
    // the member takes a "U&" or "U&&". Then each is for one, and neither is, [temp.deduct.partial]/9.)
    if (member_from_free != free_from_member) {
        const int better = free_from_member ? -1 : 1;
        for (u32 i = 0; swap && i < 2; ++i) {
            const Type given = type_of(s, canonical(s, params[i]));
            const Type taken = type_of(s, canonical(s, s->type_lists.data[ft.b + i]));
            if ((given.kind != TypeKind::LValueRef && given.kind != TypeKind::RValueRef) || type_of(s, canonical(s, given.a) & ~kQualMask).kind != TypeKind::Param) continue;
            if ((taken.kind != TypeKind::LValueRef && taken.kind != TypeKind::RValueRef) || type_of(s, canonical(s, taken.a) & ~kQualMask).kind != TypeKind::Param) continue;
            const int order = type_reference_order(s, with_object, free_type, i + 1, false, i);
            if (order != 0 && order != better) return 0;
        }
        return better;
    }
    if (apart != nullptr) *apart = true;
    if (!member_from_free) return 0;
    int order = type_reference_order(s, with_object, free_type, argc, false);
    // (Alike in all they take: the one that is constrained, or whose constraints subsume the other's, [temp.func.order]/6. Not with the operands
    // swapped.)
    if (order == 0 && !swap) order = constraints_of_alike(s, member, type_of(s, canonical(s, with_object)), free, ft);
    // (Neither is the more specialized where the references decide nothing either.)
    if (apart != nullptr) *apart = order == 0 || order == 2;
    return order == 2 ? 0 : order;
}

// Whether the type `t` names a parameter of the template being deduced other than its first
// `written` ones, or something whose parameters are not told here.
bool names_beyond_written(Deduction* d, QualType t, u32 written, u32 depth);

// Whether the type `t` names a parameter of the template being deduced that nothing has been
// deduced for yet, or something whose parameters are not told here.
bool names_undeduced(Deduction* d, QualType t, u32 depth);

bool arg_names_undeduced(Deduction* d, TArg arg, u32 depth) {
    Sema* s = d->s;
    if (depth > 16) return true;
    if (arg.kind == ArgKind::Pack) {
        for (u32 i = 0; i < pack_count(arg); ++i) {
            if (arg_names_undeduced(d, s->targs.data[pack_first(arg) + i], depth + 1)) return true;
        }
        return false;
    }
    if (arg.kind == ArgKind::Value || arg.kind == ArgKind::Template) return false;
    if (arg.kind == ArgKind::ValueParam) {
        int slot = slot_of(d, static_cast<u32>(arg.value));
        return slot < 0 || d->slots[slot].kind == ArgKind::None;
    }
    if (arg.kind != ArgKind::Type) return true;
    return is_unresolved(s, arg.type) && names_undeduced(d, arg.type, depth + 1);
}

bool names_undeduced(Deduction* d, QualType t, u32 depth) {
    Sema* s = d->s;
    if (t == 0 || depth > 16) return true;
    const Type c = type_of(s, type_of(s, t).canonical);
    switch (c.kind) {
        case TypeKind::Param: {
            int slot = slot_of(d, c.a);
            return slot < 0 || d->slots[slot].kind != ArgKind::Type;
        }
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: case TypeKind::Array:
            return names_undeduced(d, c.a, depth + 1);
        case TypeKind::MemberPointer:
            return names_undeduced(d, c.a, depth + 1) || names_undeduced(d, c.b, depth + 1);
        case TypeKind::Function: {
            // ("TFunction<void(T&)>": its result and each parameter.)
            if (names_undeduced(d, c.a, depth + 1)) return true;
            for (u32 i = 0; i < c.c; ++i) {
                if (names_undeduced(d, s->type_lists.data[c.b + i], depth + 1)) return true;
            }
            return false;
        }
        case TypeKind::Record: {
            if (c.d == 0) return false;
            const Inst& in = s->insts.data[c.d];
            for (u32 i = 0; i < in.arg_count; ++i) {
                if (arg_names_undeduced(d, s->targs.data[in.first_arg + i], depth + 1)) return true;
            }
            return false;
        }
        case TypeKind::Builtin: case TypeKind::Enum: return false;
        default: return true;
    }
}

bool arg_names_beyond_written(Deduction* d, TArg arg, u32 written, u32 depth) {
    Sema* s = d->s;
    if (depth > 16) return true;
    if (arg.kind == ArgKind::Pack) {
        for (u32 i = 0; i < pack_count(arg); ++i) {
            if (arg_names_beyond_written(d, s->targs.data[pack_first(arg) + i], written, depth + 1)) return true;
        }
        return false;
    }
    if (arg.kind == ArgKind::Value || arg.kind == ArgKind::Template) return false;
    // (A value parameter: "const TRef<float, N>&" for "f<3>(x)".)
    if (arg.kind == ArgKind::ValueParam) {
        int slot = slot_of(d, static_cast<u32>(arg.value));
        return slot < 0 || static_cast<u32>(slot) >= written;
    }
    if (arg.kind != ArgKind::Type) return true;
    return is_unresolved(s, arg.type) && names_beyond_written(d, arg.type, written, depth + 1);
}

bool names_beyond_written(Deduction* d, QualType t, u32 written, u32 depth) {
    Sema* s = d->s;
    if (t == 0 || depth > 16) return true;
    const Type c = type_of(s, type_of(s, t).canonical);
    switch (c.kind) {
        case TypeKind::Param: {
            int slot = slot_of(d, c.a);
            return slot < 0 || static_cast<u32>(slot) >= written;
        }
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: case TypeKind::Array:
            return names_beyond_written(d, c.a, written, depth + 1);
        case TypeKind::DependentArray: case TypeKind::DependentVector: {
            // ("float[N]" for "f<1>(...)": its element, and the parameter that is its bound.)
            int slot = c.b != 0 ? slot_of(d, c.b) : -1;
            return slot < 0 || static_cast<u32>(slot) >= written || names_beyond_written(d, c.a, written, depth + 1);
        }
        case TypeKind::MemberPointer:
            return names_beyond_written(d, c.a, written, depth + 1) || names_beyond_written(d, c.b, written, depth + 1);
        case TypeKind::Function: {
            // ("f<T>(lambda)" for "TFunction<void(T&)>&&": its result and each parameter.)
            if (names_beyond_written(d, c.a, written, depth + 1)) return true;
            for (u32 i = 0; i < c.c; ++i) {
                if (names_beyond_written(d, s->type_lists.data[c.b + i], written, depth + 1)) return true;
            }
            return false;
        }
        case TypeKind::Record: {
            if (c.d == 0) return false;
            const Inst& in = s->insts.data[c.d];
            for (u32 i = 0; i < in.arg_count; ++i) {
                if (arg_names_beyond_written(d, s->targs.data[in.first_arg + i], written, depth + 1)) return true;
            }
            return false;
        }
        case TypeKind::Builtin: case TypeKind::Enum: return false;
        default: return true;
    }
}

// Whether `node`, an unnamed parameter's default, is "sizeof(T)" of a class that is defined: written to ask whether it is
// ("template <class T, int = sizeof(T)>"), which laying the class out, with all it has as members, is not needed to tell.
static bool whole_class_asked(Sema* s, u32 node, Env env) {
    const Node& n = s->p->nodes.data[node];
    if (n.kind != NodeKind::Sizeof || n.first == 0 || s->p->nodes.data[n.first].kind != NodeKind::Type) return false;
    const Node& written = s->p->nodes.data[n.first];
    const QualType type = read_type_id(s, written.tok, written.extra, env);
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    u32 def = 0;
    u32 member_inst = 0;
    Why why = Why::None;
    return c.kind == TypeKind::Record && class_pattern(s, c.a, c.d, &def, &member_inst, &why) && def != 0;
}

bool template_name_refused(Sema* s, u32 first, u32 end, Env env);

// A parameter's default at `node`, which stands for a variable, a function or a member, as an argument. False where it is not told.
bool default_as_written(Sema* s, u32 node, Env env, TArg* out) {
    Why why = Why::None;
    *out = {};
    if (!read_one_arg(s, 0, 0, env, out, &why, node)) return false;
    if (out->kind == ArgKind::Dependent) {
        TArg set = {};
        if (overloads_arg(s, node, env, false, &set)) *out = set;
    }
    return out->kind == ArgKind::Value || out->kind == ArgKind::Dependent;
}

// Whether the default argument of the value parameter `param`, whose type is `type` here, certainly gives no value of it: "T = 1" of
// a T that is void, a class or a pointer.
static bool default_value_refused(Sema* s, u32 param, QualType type, Env env) {
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Builtin && c.builtin == Builtin::Void) return true;
    const u32 init = s->p->decls.data[param].init;
    if (value_refused(s, init, env, type, 0)) return true;
    // (A number for a number: number_fits.)
    if (c.kind == TypeKind::Builtin || s->p->nodes.data[init].kind == NodeKind::InitList) return false;
    bool invalid = false;
    const Expr given = unevaluated_expr(s, init, env, &invalid);
    return invalid || (given.type != 0 && !is_unresolved(s, given.type) && expr_converts(s, given, type) == 0);
}

// The default arguments of the template's parameters nothing was deduced for (a pack nothing
// was deduced for is empty): 1, or 0 where one has none or its substitution fails, -1 where it
// is not known.
int deduce_defaults(Sema* s, Deduction* d, u32 tmpl, u32 parent) {
    const Parser* p = s->p;
    for (u32 i = 0; i < d->count; ++i) {
        if (d->slots[i].kind != ArgKind::None) continue;
        u32 param = d->params[i];
        const Decl& pd = p->decls.data[param];
        if (pd.flags & kDeclPack) {
            // A pack nothing was deduced for is empty. Its type is substituted all the same: "template <int I, enable_if_t<I != 0, int>...>".
            if (pd.kind == DeclKind::TemplateValueParam && !declared_auto(s, param)) {
                const QualType type = decl_type(s, param, temp_inst(s, tmpl, parent, d->slots, i));
                if (type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Substitution) return 0;
                if (type != 0 && cannot_be_formed(s, type)) return 0;  // ("T&... N" of a T that is void)
            }
            TArg empty = {};
            empty.kind = ArgKind::Pack;
            empty.value = u64{s->targs.count} << 32;
            d->slots[i] = empty;
            continue;
        }
        const DeclSyntax* sx = syntax_or_null(s, param);
        bool own_default = pd.kind == DeclKind::TemplateValueParam ? pd.init != 0 : sx != nullptr && sx->spec_first != 0;
        if (!own_default && p->decls.data[tmpl].kind == DeclKind::ClassTemplate) {
            // (Its default written on another declaration of the template, "template <typename
            // Allocator = FDefaultBitArrayAllocator> class TBitArray;" after one with none.)
            const TemplateInfo* ti = info_or_null(s, tmpl);
            TArg given = {};
            Why why = Why::None;
            if (ti == nullptr || !default_arg(s, ti, parent, i, d->slots, i, &given, &why)) return why == Why::Substitution ? 0 : -1;
            if (arg_is_dependent(s, given)) return -1;
            d->slots[i] = given;
            continue;
        }
        u32 temp = temp_inst(s, tmpl, parent, d->slots, i);
        Env env = {temp, param};
        if (pd.kind == DeclKind::TemplateTypeParam) {
            if (sx == nullptr || sx->spec_first == 0) return 0;
            QualType def = read_type_id(s, sx->spec_first, sx->spec_end, env);
            if (def == 0) return -1;
            if (is_unresolved(s, def)) return unresolved_why(s, def) == Why::Substitution ? 0 : -1;
            d->slots[i] = type_arg(canonical(s, def));
        } else if (pd.kind == DeclKind::TemplateValueParam) {
            if (pd.init == 0) return 0;
            // Its type first: "std::enable_if_t<C, int> = 0" takes the template away if C is false.
            QualType value_type = decl_type(s, param, temp);
            if (value_type == 0) return -1;
            if (declared_reference(s, param, value_type) && static_variable_arg(s, pd.init, env, &d->slots[i], true)) continue;
            const bool braced = p->nodes.data[pd.init].kind == NodeKind::InitList;
            if (declared_auto(s, param) || (is_unresolved(s, value_type) ? declared_by_template_name(s, param) || declared_decltype_auto(s, param) : braced || canonical_type(s, value_type).kind == TypeKind::Record)) {
                // (A value of a type of its own, "auto N = 3", "auto F = [](int v) { return v; }", or an object, "C V = C{5}".)
                TArg raw = {};
                Value v = {};
                Why w = Why::None;
                if (braced) {
                    raw.kind = ArgKind::Value;
                    raw.reserved = kArgBraced;
                    raw.value = u64{pd.init} | (u64{env.inst} << 32);
                } else if (!closure_value_arg(s, pd.init, env, &raw) && !object_value_arg(s, pd.init, env, &raw)) {
                    if (is_unresolved(s, value_type) ? value_refused(s, pd.init, env, 0, 0) : default_value_refused(s, param, value_type, env))
                        return 0;
                    if (!eval_arg_node(s, pd.init, env, &v, &w) || v.object != 0) {
                        if (!default_as_written(s, pd.init, env, &raw)) return w == Why::Substitution ? 0 : -1;
                    } else {
                        raw = arg_of_value(s, v);
                    }
                }
                TArg given = {};
                if (!convert_arg(s, tmpl, parent, param, d->slots, i, raw, &given, &w)) return w == Why::Substitution ? 0 : -1;
                if (arg_is_dependent(s, given)) return -1;
                d->slots[i] = given;
                continue;
            }
            if (is_unresolved(s, value_type)) return unresolved_why(s, value_type) == Why::Substitution ? 0 : -1;
            if (default_value_refused(s, param, value_type, env)) return 0;
            const TypeKind value_kind = canonical_type(s, value_type).kind;
            if ((value_kind == TypeKind::Pointer || value_kind == TypeKind::MemberPointer || value_kind == TypeKind::LValueRef) &&
                (p->nodes.data[pd.init].kind != NodeKind::Nullptr || value_kind == TypeKind::MemberPointer)) {
                // ("int* P = &T::s", "int (*F)() = T::f", "int T::*M = &T::m": as an argument written there.)
                TArg given = {};
                Why w = Why::None;
                const bool written = default_as_written(s, pd.init, env, &given);
                if (written && given.kind == ArgKind::Dependent && given.reserved == 0 && given.value == static_cast<u64>(Why::Substitution))
                    return 0;
                if (written && convert_arg(s, tmpl, parent, param, d->slots, i, given, &given, &w) && !arg_is_dependent(s, given)) {
                    d->slots[i] = given;
                    continue;
                }
                if (w == Why::Substitution) return 0;
            }
            Value v = {};
            Why w = Why::None;
            if (s->only_checking && pd.name == 0 && whole_class_asked(s, pd.init, env)) {
                v.width = 64;  // (Whatever the class's size is, nothing names it.)
                v.bits = 1;
            } else if (p->nodes.data[pd.init].kind == NodeKind::Nullptr) {
                v.width = 64;  // "T* = nullptr": a null pointer is the value 0
                v.is_unsigned = true;
            } else if (floating_type(s, value_type)) {
                if (!eval_arg_node(s, pd.init, env, &v, &w)) return w == Why::Substitution ? 0 : -1;
                if (!floating_arg(s, value_type, arg_of_value(s, v), &d->slots[i])) return -1;
                continue;
            } else if (!(canonical_type(s, value_type).kind == TypeKind::Record ? eval_node(s, pd.init, env, &v, &w) : eval_number_node(s, pd.init, env, &v, &w))) {
                // (Nor is one that needs the whole of a class defined nowhere, "size_t N = sizeof(std::tuple_size<T>)".)
                if (w == Why::Substitution || w == Why::Incomplete || (w != Why::Dependent && never_constant_node(s, pd.init, env, 0) != 0)) return 0;
                s->unsure = s->unsure || w == Why::Call;  // (no constant perhaps, "int = deref(P)" of a null P)
                return -1;
            }
            if (v.object != 0 && value_kind == TypeKind::Pointer) return -1;  // (the address of something, which is not told here)
            if (!number_fits(s, v, value_type)) return 0;
            TArg value = {};
            value.kind = ArgKind::Value;
            value.type = canonical(s, value_type);
            value.value = v.width >= 64 || v.is_unsigned ? v.bits : static_cast<u64>(value_signed(v));
            if (is_function_address(s, v)) value.reserved = kArgFunction;  // (a function's address)
            d->slots[i] = value;
        } else if (pd.kind == DeclKind::TemplateTemplateParam) {
            // "template <typename> class RowT = SObjectTableRow": the template named.
            if (sx == nullptr || sx->spec_first == 0) return 0;
            u32 named = 0;
            u32 named_parent = 0;
            if (!read_template_name(s, sx->spec_first, sx->spec_end, env, &named, &named_parent))
                return template_name_refused(s, sx->spec_first, sx->spec_end, env) ? 0 : -1;
            TArg given = {};
            given.kind = ArgKind::Template;
            given.value = (u64{named_parent} << 32) | named;
            d->slots[i] = given;
        } else {
            return -1;
        }
    }
    return 1;
}

// Whether the class `given` (a reference to it taken as the class) certainly neither is nor
// derives from a specialization of the template `wanted` is a specialization of, with
// arguments that could be its. `not_deduced`: deduction found no template for a template template
// parameter among the class and its bases, so none that is known is one.
static bool class_certainly_unrelated(Sema* s, QualType wanted, QualType given_type, bool not_deduced = false) {
    const Type w = type_of(s, canonical(s, wanted));
    const Type g0 = canonical_type(s, given_type);
    const Type given = g0.kind == TypeKind::LValueRef || g0.kind == TypeKind::RValueRef ? canonical_type(s, g0.a) : g0;
    if (w.kind != TypeKind::Record || w.d == 0 || s->insts.data[w.d].tmpl == 0) return false;
    // (A number, an enumeration or a pointer is no specialization of a template, and deduction does not convert: "const wrap<Args>&" given an int.)
    const bool no_class = given.kind == TypeKind::Builtin || given.kind == TypeKind::Enum || given.kind == TypeKind::Pointer ||
                          given.kind == TypeKind::MemberPointer || given.kind == TypeKind::Array || given.kind == TypeKind::Function ||
                          given.kind == TypeKind::Closure;
    if (no_class && is_unresolved(s, canonical(s, wanted))) return true;
    if (given.kind != TypeKind::Record) return false;
    u32 tmpl_wanted = s->insts.data[w.d].tmpl;
    // (A template template parameter's "T<N>": any template's instance is one it may be.)
    if (!not_deduced && s->p->decls.data[tmpl_wanted].kind == DeclKind::TemplateTemplateParam) return false;
    Entity stack[32] = {};
    u32 count = 0;
    stack[count++] = Entity{given.a, given.d};
    for (u32 next = 0; next < count; ++next) {
        if (stack[next].inst != 0 && s->insts.data[stack[next].inst].tmpl == tmpl_wanted &&
            !certainly_differs(s, canonical(s, wanted) & ~kQualMask, canonical(s, type_record(s, stack[next].decl, stack[next].inst)) & ~kQualMask, 0)) {
            return false;
        }
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        // (A class only ever declared has no base that is known: "f(Redeclarable<T>*)" is not deduced from a pointer to it.)
        if (stack[next].inst == 0 && never_defined_class(s, type_record(s, stack[next].decl, 0))) continue;
        if (!class_pattern(s, stack[next].decl, stack[next].inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return false;
        for (u32 b = 0; b < base_count; ++b) {
            if (count == 32) return false;
            if (bases[b].decl == 0) continue;  // (a lambda's closure: no template's instance)
            stack[count++] = Entity{bases[b].decl, bases[b].inst};
        }
    }
    return true;
}

// Whether the type `made` of a function has an array of no elements where the type `written` it is made from has one whose
// bound a template argument gives, "int (*)[M]" with M = 0: such an array is refused where arguments are put in,
// [temp.deduct.general]/11, though it is taken elsewhere.
static bool empty_array_made(Sema* s, QualType written, QualType made, u32 depth) {
    if (written == 0 || made == 0 || depth > 16 || !is_unresolved(s, written)) return false;
    const Type w = canonical_type(s, written);
    const Type m = canonical_type(s, made);
    if (m.kind == TypeKind::Array) {
        const bool bound_given = w.kind == TypeKind::DependentArray || (w.kind == TypeKind::Unresolved && tok_is(s, w.b, Tok::LSquare));
        if (bound_given && m.b == 0 && !(m.flags & kTypeIncomplete)) return true;
        return w.kind == TypeKind::DependentArray && empty_array_made(s, w.a, m.a, depth + 1);
    }
    if (w.kind != m.kind) return false;
    if (m.kind == TypeKind::Pointer || m.kind == TypeKind::LValueRef || m.kind == TypeKind::RValueRef) return empty_array_made(s, w.a, m.a, depth + 1);
    if (m.kind != TypeKind::Function || w.c != m.c) return false;
    for (u32 i = 0; i < m.c; ++i) {
        if (empty_array_made(s, s->type_lists.data[w.b + i], s->type_lists.data[m.b + i], depth + 1)) return true;
    }
    return empty_array_made(s, w.a, m.a, depth + 1);
}

// Whether no template parameter can be of the class `type`: one that is not structural, or no literal type.
static bool no_parameter_class(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return false;
    return certainly_not_structural(s, type, 0) || certainly_no_literal_type(s, type);
}

// "f<\"text\">()", "f<v>()" or "f<5>()": what is written for a value parameter, where the parameter
// takes an object of a class made from it, in *out (else *out is left as it is). 1, or 0 where it
// does not fit, -1 where that cannot be told.
static int explicit_class_arg(Sema* s, u32 tmpl, u32 parent, u32 param, TArg* bound, u32 count, const TArg& in, TArg* out) {
    if (in.kind != ArgKind::Value || (in.reserved != kArgObject && in.reserved != 0 && in.reserved != kArgFloating && !address_arg(in))) return 1;
    // ("f<&v>()" for "template <int* P>" is the address itself.)
    if (address_arg(in) && !declared_by_template_name(s, param)) return 1;
    QualType type = value_param_type(s, tmpl, parent, param, bound, count);
    if (in.reserved != kArgObject) {
        // A number or an address: the object the class's constructor makes of it.
        if (placeholder_not_deduced(s, param, type, in, parent)) return 0;
        if (type == 0 || is_unresolved(s, type)) {
            // (A class template's name, "template <TS V>": no parameter is of a class deduced for it that is not structural.)
            const QualType deduced = class_param_type(s, param, type, in, parent);
            if (no_parameter_class(s, deduced)) return 0;
            if (deduced == 0) return 1;
        } else if (canonical_type(s, type).kind != TypeKind::Record) {
            return 1;
        }
        Why why = Why::None;
        if (!convert_arg(s, tmpl, parent, param, bound, count, in, out, &why)) return 0;
        return out->kind == ArgKind::Dependent ? -1 : 1;
    }
    const QualType taken = class_param_type(s, param, type, in, parent);
    if (no_parameter_class(s, taken)) return 0;
    if (parameter_object_arg(s, in, type, out) || object_arg_converted(s, in, type, out)) return 1;
    // An object for a parameter of class type: the class's object made from it.
    const QualType record = taken;
    if (record != 0 && object_arg(s, record, in, out)) return 1;
    return (record != 0 ? string_does_not_fit(s, record, in) : placeholder_not_deduced(s, param, type, in, parent)) ? 0 : -1;
}

// Functions of several types by one name written for a parameter that is a pointer to a function, or is declared as a function: *out the
// one of that type ("Default<I::Deserialize, I::Free>" of overloaded Frees). 1 if there is one, 0 if none is, -1 if that is not told.
static int explicit_overloads_arg(Sema* s, u32 tmpl, u32 parent, u32 param, TArg* bound, u32 count, const TArg& in, TArg* out) {
    const QualType type = value_param_type(s, tmpl, parent, param, bound, count);
    const Type pt = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    const bool refers = (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) && canonical_type(s, pt.a).kind == TypeKind::Function;
    if (declared_auto(s, param)) return overload_alone(s, in, out) ? 1 : -1;
    if (pt.kind != TypeKind::Pointer && pt.kind != TypeKind::MemberPointer && pt.kind != TypeKind::Function && !refers) return -1;
    const QualType target = canonical(s, pt.kind == TypeKind::Function ? type : pt.a) & ~kQualMask;
    TArg chosen = in;
    if (!overload_of_type(s, in, target, pt.kind == TypeKind::MemberPointer, &chosen)) {
        return chosen.kind == ArgKind::Dependent && chosen.reserved != kArgOverloads && static_cast<Why>(chosen.value) == Why::Substitution ? 0 : -1;
    }
    *out = chosen;
    return 1;
}

// "f<nullptr>()": the null pointer of the parameter's type. "f<5>()" of a char N, or of "template <class T, T... N>": a value of the
// parameter's type, which "decltype(N)" and the "auto" parameter it is passed on to say.
static void number_as_parameter(Sema* s, u32 tmpl, u32 parent, u32 param, const TArg* bound, u32 count, const TArg& in, TArg* out) {
    if (in.kind != ArgKind::Value || in.reserved != 0) return;
    const Type given = in.type != 0 ? canonical_type(s, in.type) : Type{};
    if (in.type != 0 && (given.kind != TypeKind::Builtin || (given.builtin != Builtin::NullPtr && !builtin_is_integer(given.builtin)))) return;
    const QualType type = value_param_type(s, tmpl, parent, param, bound, count);
    TArg converted = {};
    if (type != 0 && !is_unresolved(s, type) && convert_value(s, type, in, &converted)) *out = converted;
}

// Whether "template <class T> X(T)" as `made` would be "X(X)", with any further parameters defaulted: no member template is
// ever that constructor, [class.copy.ctor]/5, so a class is not copied by one, its own or inherited.
static bool copies_by_value(Sema* s, u32 fn, u32 parent, QualType made) {
    const u32 scope = s->p->decls.data[fn].scope;
    if (s->p->decls.data[fn].name != kNameConstructor || s->p->scopes.data[scope].kind != ScopeKind::Class) return false;
    const Type ft = canonical_type(s, made);
    if (ft.kind != TypeKind::Function || ft.c == 0) return false;
    const QualType first = canonical(s, s->type_lists.data[ft.b]);
    const Type pc = type_of(s, first);
    if (pc.kind != TypeKind::Record) return false;
    // (Each parameter after the first has a default argument, or is a pack of none.)
    u32 index = 0;
    for (u32 c = s->p->decls.data[fn].first_child; c != 0; c = s->p->decls.data[c].next) {
        const Decl& pd = s->p->decls.data[c];
        if (pd.kind != DeclKind::Param || s->p->scopes.data[pd.scope].owner != fn) continue;
        if (index++ != 0 && pd.init == 0 && !(pd.flags & kDeclPack)) return false;
    }
    return pc.d == parent && tag_key(s, pc.a) == tag_key(s, s->p->scopes.data[scope].owner);
}

// Whether template value parameter `param`, of type `type`, certainly does not take the argument written for it: then the call is of
// another function template. (A variable that is a constant stands for its value, but for a reference.)
static bool written_value_refused(Sema* s, u32 param, QualType type, const TArg& in) {
    if (in.kind != ArgKind::Value) return false;
    if (value_of_another_kind(s, param, type, in)) return true;
    if (in.reserved == 0) return value_does_not_fit(s, type, in);
    Value number = {};
    Why unknown = Why::None;
    return in.reserved == kArgVariable && !declared_reference(s, param, type) && canonical_type(s, in.type).kind != TypeKind::Pointer &&
           decl_value(s, static_cast<u32>(in.value), static_cast<u32>(in.value >> 32), &number, &unknown) && number.object == 0 && value_does_not_fit(s, type, arg_of_value(s, number));
}

// Whether a value argument written for class template `tmpl`, whose arguments are all known, is certainly none of its parameter's
// values, "C<-1>" of an unsigned N or "C<1.5>" of an int.
bool template_value_refused(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count) {
    u32 params[32];  // plain-data-ok: template_params fills `known`
    const u32 known = template_params(s, tmpl, params, 32);
    for (u32 i = 0, at = 0; i < count && at < known; ++i) {
        const u32 param = params[at];
        const bool pack = s->p->decls.data[param].flags & kDeclPack;
        at += pack ? 0 : 1;
        if (s->p->decls.data[param].kind != DeclKind::TemplateValueParam || args[i].kind != ArgKind::Value) continue;
        // (A number, or a constant variable's: of another argument even asking for the parameter's type may make something.)
        if (args[i].reserved == kArgObject &&
            no_parameter_class(s, class_param_type(s, param, value_param_type(s, tmpl, parent, param, args, i), args[i], parent)))
            return true;
        if (args[i].reserved != 0 && args[i].reserved != kArgVariable) continue;
        const TypeKind written = args[i].type != 0 && !is_unresolved(s, args[i].type) ? canonical_type(s, args[i].type).kind : TypeKind::Builtin;
        if (written != TypeKind::Builtin && written != TypeKind::Enum) continue;
        const QualType type = value_param_type(s, tmpl, parent, param, args, i);
        if (written_value_refused(s, param, type, args[i])) return true;
    }
    return false;
}

// The type of `fn`, the function of template `tmpl`, a member of instance `parent` where that is not 0, with the template's own parameters still in it
// and the instance's arguments in place.
static QualType type_to_deduce(Sema* s, u32 tmpl, u32 fn, u32 parent) {
    if (parent == 0) return decl_type_written(s, fn);
    const u64 key = (u64{tmpl} << 32) | parent;
    const u32* known = s->deduction_insts.find(key);
    const u32 open = known != nullptr ? *known : temp_inst(s, tmpl, parent, nullptr, 0);
    if (known == nullptr) s->deduction_insts.put(key, open);
    return decl_type(s, fn, open);
}

static int deduce_call_in(Sema* s, u32 tmpl, u32 parent, const TArg* written, u32 written_count, const Expr* args, u32 argc, u32* inst_out);

// Whether function template `tmpl`, given `written` arguments, has a parameter past those that none of the function's names and that has no
// default: no call deduces it.
static bool never_deduced(Sema* s, u32 tmpl, u32 written) {
    const Parser* p = s->p;
    const u32 fn = p->decls.data[tmpl].target;
    if (p->decls.data[tmpl].name == kNameDeductionGuide || fn == 0 || p->decls.data[fn].kind != DeclKind::Function) return false;
    u32 params[32];  // plain-data-ok: template_params fills `count`
    const u32 count = template_params(s, tmpl, params, 32);
    for (u32 i = 0; i < count && i < 32; ++i) {
        const Decl& param = p->decls.data[params[i]];
        if (param.flags & kDeclPack) {
            if (written > i) return false;  // (it takes all that is written from there on)
            continue;
        }
        if (i < written || param.name == 0 || param_has_default(s, tmpl, params[i], i)) continue;
        bool named = false;
        for (u32 c = p->decls.data[fn].first_child; c != 0 && !named; c = p->decls.data[c].next) {
            if (p->decls.data[c].kind != DeclKind::Param) continue;
            const DeclSyntax* sx = syntax_or_null(s, c);
            if (sx == nullptr || sx->spec_first >= sx->decl_end) return false;
            for (u32 tok = sx->spec_first; tok < sx->decl_end && !named; ++tok)
                named = tok_is(s, tok, Tok::Identifier) && p->tok_ref.data[tok] == params[i];
        }
        if (!named) return true;
    }
    return false;
}

int deduce_call(Sema* s, u32 tmpl, u32 parent, const TArg* written, u32 written_count, const Expr* args, u32 argc, u32* inst) {
    ++s->deducing;
    int deduced = deduce_call_in(s, tmpl, parent, written, written_count, args, argc, inst);
    if (deduced == -1 && argc != kDeduceAddress && never_deduced(s, tmpl, written_count)) deduced = 0;
    --s->deducing;
    return deduced;
}

// Whether an argument of class type certainly does not convert to its parameter's class type, a class that no template parameter
// is in, of a function declared to return "auto". `ft` is the template's function type.
static bool class_argument_refused(Sema* s, u32 fn, const Type& ft, const Expr* args, u32 count) {
    const QualType written = decl_type_written(s, fn);
    const Type wt = written != 0 ? type_of(s, type_of(s, written).canonical) : Type{};
    if (wt.kind != TypeKind::Function || wt.a == 0 || !is_unresolved(s, wt.a) || unresolved_why(s, wt.a) != Why::Auto) return false;
    for (u32 i = 0; i < count && i < ft.c; ++i) {
        const QualType param = s->type_lists.data[ft.b + i];
        if (type_of(s, canonical(s, param)).kind == TypeKind::PackExpansion) break;
        if (is_unresolved(s, param) || args[i].type == 0 || is_unresolved(s, args[i].type)) continue;
        Type pt = canonical_type(s, param);
        if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) pt = canonical_type(s, pt.a);
        const Type at = canonical_type(s, args[i].type);
        if (pt.kind != TypeKind::Record || at.kind != TypeKind::Record) continue;
        if (expr_converts(s, args[i], param) == 0) return true;
    }
    return false;
}

// A type argument written for a function template, where it leads to a function's type: without the qualifiers its parameters are
// written with, "f<void (*)(int* const)>", which a function's name keeps and an argument is told apart without.
static void drop_parameter_qualifiers(Sema* s, TArg* arg) {
    if (arg->kind != ArgKind::Type || arg->type == 0 || is_unresolved(s, arg->type)) return;
    const QualType plain = canonical(s, arg->type);
    if (plain == arg->type) return;
    Type c = type_of(s, plain);
    while (c.kind == TypeKind::Pointer || c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef || c.kind == TypeKind::MemberPointer ||
           c.kind == TypeKind::Array)
        c = canonical_type(s, c.a);
    if (c.kind == TypeKind::Function) arg->type = plain;
}

// Whether `pattern` is a function, or a pointer to one, of which each part is a template's parameter or names none.
static bool simple_function(Sema* s, QualType pattern) {
    const Type to = canonical_type(s, pattern);
    const Type of = to.kind == TypeKind::Pointer ? canonical_type(s, to.a) : to;
    if (of.kind != TypeKind::Function) return false;
    bool simple = !is_unresolved(s, of.a) || canonical_type(s, of.a).kind == TypeKind::Param;
    for (u32 i = 0; i < of.c && simple; ++i) {
        const QualType param = s->type_lists.data[of.b + i];
        simple = !is_unresolved(s, param) || canonical_type(s, param).kind == TypeKind::Param;
    }
    return simple;
}

// Of the functions `arg` names, the one whose pointer alone `pattern`, a pack's, may be: its type, 0 for none or several.
static QualType only_fitting(Deduction* d, QualType pattern, const Expr& arg) {
    Sema* s = d->s;
    TArg before[kMaxParams];  // plain-data-ok: copied from the slots on the next line
    std::memcpy(static_cast<void*>(before), d->slots, sizeof(before));
    QualType fitting = 0;
    u32 fits = 0;
    // (Of templates whose arguments are written, "f<int>", those that these say whole.)
    const u32 list = arg.address_count != 0 ? static_cast<u32>(s->targs.data[arg.address_args - 1].value) : arg.address_inst;
    // (A "P*" is no pointer to a function: as deduce_from_argument has it.)
    const Type to = canonical_type(s, pattern);
    const bool of_param = (to.kind == TypeKind::Pointer || to.kind == TypeKind::MemberPointer) && canonical_type(s, to.a).kind == TypeKind::Param;
    if ((of_param || to.kind == TypeKind::Param) && s->type_lists.data[list] > 1) return 0;
    for (u32 i = 0; i < s->type_lists.data[list]; ++i) {
        const QualType pointer = canonical(s, s->type_lists.data[list + 1 + i]) & ~kQualMask;
        if (deduce_type(d, pattern & ~kQualMask, pointer, 0) && ++fits == 1) fitting = pointer;
        std::memcpy(static_cast<void*>(d->slots), before, sizeof(before));
    }
    return fits == 1 ? fitting : 0;
}

// A call of a template with function type `ft`, `expansions` of whose parameters are packs, where parameters before the first of these say what
// their packs are, "f(tuple<Ts...>, Ts..., int)": each such expansion takes as many arguments, [temp.deduct.general]/3. Sets counts[i] for
// expansion i. 1, 0 where that makes it no call, or -1 where nothing is told so. (*last_open: the last parameter is an expansion that is not
// told, and takes what is left.)
static int count_told_packs(Sema* s, const Deduction& d, const Type& ft, u32 expansions, const Expr* args, u32 argc, u8* counts, bool* last_open) {
    const Parser* p = s->p;
    u32 first = 0;
    while (first < ft.c && type_of(s, canonical(s, s->type_lists.data[ft.b + first])).kind != TypeKind::PackExpansion) ++first;
    if (first == 0 || first >= argc || ft.c > 64 || expansions > 64 || (expansions == 1 && first + 1 == ft.c)) return -1;
    bool says = false;
    for (u32 k = 0; k < first && !says; ++k) says = param_expands_pack(s, s->type_lists.data[ft.b + k]);
    if (!says) return -1;
    Deduction told = d;
    for (u32 k = 0; k < first; ++k) {
        if (args[k].is_list || args[k].type == 0) continue;
        if (!deduce_from_argument(&told, s->type_lists.data[ft.b + k], args[k])) return -1;
    }
    u32 only_pack = kMaxParams;
    u32 packs = 0;
    for (u32 k = 0; k < d.count; ++k) {
        if (!(p->decls.data[d.params[k]].flags & kDeclPack)) continue;
        only_pack = k;
        ++packs;
    }
    u32 at = 0;
    for (u32 k = 0, seen = 0; k < ft.c; ++k) {
        const Type param = type_of(s, canonical(s, s->type_lists.data[ft.b + k]));
        if (param.kind != TypeKind::PackExpansion) {
            ++at;
            continue;
        }
        bool marks[kMaxParams] = {};
        mark_packs_arg(&told, type_arg(param.a), marks, 0);
        bool named = false;
        for (u32 i = 0; i < d.count; ++i) {
            marks[i] = marks[i] && (p->decls.data[d.params[i]].flags & kDeclPack) != 0;
            named = named || marks[i];
        }
        // (One in "typename Id<Ts>::type" is not seen there.)
        if (!named && packs != 1) return -1;
        if (!named) marks[only_pack] = true;
        u32 count = 0;
        bool open = false;
        for (u32 i = 0, n = 0; i < d.count; ++i) {
            if (!marks[i]) continue;
            // (The elements written for one may not be all: such a pack is not told, [temp.arg.explicit]/9.)
            open = open || d.slots[i].kind != ArgKind::None || told.slots[i].kind != ArgKind::Pack;
            const u32 elements = open ? 0 : pack_count(told.slots[i]);
            if (n++ != 0 && elements != count) return -1;
            count = elements;
        }
        if (open && (seen + 1 != expansions || k + 1 != ft.c || expansions == 1)) return -1;
        *last_open = open;
        counts[seen++] = static_cast<u8>(count);
        if (open) break;
        if (count > 64 || at + count > argc) return 0;
        // (What each argument says of its element is what the pack has there.)
        for (u32 j = 0; j < count && named; ++j) {
            if (args[at + j].is_list || args[at + j].type == 0) continue;
            Deduction element = told;
            for (u32 i = 0; i < d.count; ++i) {
                if (marks[i]) element.slots[i] = {};
            }
            if (!deduce_from_argument(&element, param.a, args[at + j])) return canonical_type(s, param.a).kind == TypeKind::Param ? 0 : -1;
            for (u32 i = 0; i < d.count; ++i) {
                if (marks[i] && element.slots[i].kind != ArgKind::None &&
                    !args_equal(s, &element.slots[i], 1, s->targs.data + pack_first(told.slots[i]) + j, 1))
                    return 0;
            }
        }
        at += count;
    }
    return 1;
}

static int deduce_call_in(Sema* s, u32 tmpl, u32 parent, const TArg* written, u32 written_count, const Expr* args, u32 argc, u32* inst_out) {
    const Parser* p = s->p;
    // (kDeduceAddress: the function's address is taken, "&f<A>": nothing is deduced from a call,
    // and its parameters take nothing.)
    bool address = argc == kDeduceAddress;
    if (address) argc = 0;
    u32 fn = p->decls.data[tmpl].target;
    if (p->decls.data[tmpl].name == kNameDeductionGuide) {
        // A deduction guide: its target names the class, and its function is its child.
        fn = 0;
        for (u32 c = p->decls.data[tmpl].first_child; c != 0 && fn == 0; c = p->decls.data[c].next) {
            if (p->decls.data[c].kind == DeclKind::Function) fn = c;
        }
    }
    if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) return -1;
    // (Not "= {}": deduction_begin sets every field that is read before it is written, and this is
    // asked of every template a call names.)
    Deduction d;  // plain-data-ok: deduction_begin sets it
    deduction_begin(s, &d, tmpl);
    if (d.count == 0 || d.count >= kMaxParams) return -1;
    for (u32 i = 0; i < written_count && i < d.count && i < 64; ++i) {
        const Decl& written_for = p->decls.data[d.params[i]];
        d.written |= u64{1} << i;
        if (written_for.kind == DeclKind::TemplateTypeParam && !(written_for.flags & kDeclPack)) d.written_types |= u64{1} << i;
    }
    for (u32 i = 0; i < written_count; ++i) {
        // (More arguments written than it has parameters, none of them a pack: not this
        // template, "GetStructPtr<T, BaseStructT>(...)" beside a "template <typename T>" one.)
        if (i >= d.count) return 0;
        if (p->decls.data[d.params[i]].flags & kDeclPack) {
            // Arguments written for a parameter pack: all that are left, where the pack is the
            // template's last parameter ("f<A, Ts...>(args)"), or where only packs follow it, which
            // the call deduces ("template <class... Es, class... Ts> f(Ts&&...)", MakeTupleImpl).
            // (Or followed by others, which then are all deduced: a pack takes every argument
            // written from its place on, "shuffle<1, 0>(v)" for "template <int... Ix, int N,
            // typename T>". Where what is written is not all of the pack's kind, that is not
            // followed.)
            const DeclKind pack_kind = p->decls.data[d.params[i]].kind;
            bool others = false;
            for (u32 k = i + 1; k < d.count; ++k) others |= !(p->decls.data[d.params[k]].flags & kDeclPack);
            if (others) {
                for (u32 k = i; k < written_count; ++k) {
                    bool fits =
                        (pack_kind == DeclKind::TemplateTypeParam && written[k].kind == ArgKind::Type) ||
                        (pack_kind == DeclKind::TemplateValueParam &&
                         (written[k].kind == ArgKind::Value || (written[k].kind == ArgKind::Dependent && written[k].reserved == kArgOverloads))) ||
                        (pack_kind == DeclKind::TemplateTemplateParam && written[k].kind == ArgKind::Template);
                    if (!fits) return -1;
                }
            }
            if (i + 1 == written_count && written[i].kind == ArgKind::Pack) {
                d.slots[i] = written[i];
                break;
            }
            const QualType pack_type = pack_kind == DeclKind::TemplateValueParam ? value_param_type(s, tmpl, parent, d.params[i], d.slots, i) : 0;
            for (u32 k = i; k < written_count; ++k) {
                const bool overloads = written[k].kind == ArgKind::Dependent && written[k].reserved == kArgOverloads && pack_kind == DeclKind::TemplateValueParam;
                if (written[k].kind != ArgKind::Type && written[k].kind != ArgKind::Value && written[k].kind != ArgKind::Template && !overloads) return -1;
                // (A value for a pack of types, "g<7>(x)" of "template <class... T> int g(T...)", or a type for one of values: not this template.)
                if ((pack_kind != DeclKind::TemplateValueParam && written[k].kind == ArgKind::Value) || (pack_kind == DeclKind::TemplateValueParam && written[k].kind == ArgKind::Type) ||
                    (pack_kind != DeclKind::TemplateTemplateParam && written[k].kind == ArgKind::Template)) {
                    return 0;
                }
                if (pack_kind == DeclKind::TemplateValueParam && written_value_refused(s, d.params[i], pack_type, written[k])) return 0;
                if (pack_kind == DeclKind::TemplateTemplateParam && written_template_refused(s, d.params[i], written[k], OuterArgs{tmpl, parent, d.slots, i})) return 0;
            }
            // (The elements first: making a class's object, "total<\"a\", \"bb\">()", adds to targs too.)
            Temp temp = temp_begin(&s->scratch);
            TArg* elements = push_array<TArg>(&s->scratch, written_count - i);
            int fits = 1;
            for (u32 k = i; k < written_count && fits == 1; ++k) {
                TArg& element = elements[k - i];
                element = written[k];
                const TypeKind scalar = pack_type != 0 && !is_unresolved(s, pack_type) ? canonical_type(s, pack_type).kind : TypeKind::None;
                if (pack_kind == DeclKind::TemplateValueParam && written[k].reserved == kArgBraced && (scalar == TypeKind::Builtin || scalar == TypeKind::Enum || scalar == TypeKind::Pointer)) {
                    Why why = Why::None;
                    fits = convert_arg(s, tmpl, parent, d.params[i], d.slots, i, written[k], &element, &why) ? 1 : 0;
                    if (fits == 1 && element.kind == ArgKind::Dependent) fits = -1;
                } else if (pack_kind == DeclKind::TemplateValueParam && written[k].reserved == kArgBraced) {
                    // ("f<{1}, {2}>()": each list the object of the pack's class that its constructor makes of it.)
                    const QualType record =
                        pack_type == 0 || is_unresolved(s, pack_type) ? class_param_type(s, d.params[i], pack_type, written[k], parent) : pack_type;
                    fits = braced_object_arg(s, record, written[k], &element) ? 1 : -1;
                } else if (pack_kind == DeclKind::TemplateValueParam && written[k].kind == ArgKind::Value &&
                           (written[k].reserved == kArgVariable || written[k].reserved == kArgSubobject || written[k].reserved == kArgUuid)) {
                    // (A variable: itself for a reference or a pointer, else its value.)
                    Why why = Why::None;
                    fits = (written[k].reserved == kArgSubobject
                                ? subobject_variable_arg(s, tmpl, parent, d.params[i], d.slots, i, pack_type, written[k], &element, &why)
                                : variable_arg(s, tmpl, parent, d.params[i], d.slots, i, pack_type, written[k], &element, &why))
                               ? 1
                               : 0;
                    if (fits == 1 && !object_of_address(s, d.params[i], pack_type, parent, &element)) fits = 0;
                    if (fits == 1 && element.kind == ArgKind::Dependent) fits = -1;
                } else if (pack_kind == DeclKind::TemplateValueParam && written[k].kind == ArgKind::Value &&
                           (written[k].reserved == kArgLambda || written[k].reserved == kArgMember || written[k].reserved == kArgFunction ||
                            (written[k].reserved == kArgObject && canonical_type(s, written[k].type).kind == TypeKind::Closure))) {
                    Why why = Why::None;
                    fits = convert_arg(s, tmpl, parent, d.params[i], d.slots, i, written[k], &element, &why) ? 1 : 0;
                    if (fits == 1 && element.kind == ArgKind::Dependent) fits = -1;
                } else if (pack_kind == DeclKind::TemplateValueParam) {
                    fits = written[k].kind == ArgKind::Dependent ? explicit_overloads_arg(s, tmpl, parent, d.params[i], d.slots, i, written[k], &element)
                                                                 : explicit_class_arg(s, tmpl, parent, d.params[i], d.slots, i, written[k], &element);
                    if (fits == 1) number_as_parameter(s, tmpl, parent, d.params[i], d.slots, i, written[k], &element);
                }
                keep_auto_type(s, d.params[i], &element);
                drop_parameter_qualifiers(s, &element);
            }
            TArg pack = {};
            pack.kind = ArgKind::Pack;
            pack.value = (u64{s->targs.count} << 32) | (written_count - i);
            for (u32 k = i; k < written_count && fits == 1; ++k) s->targs.push(elements[k - i]);
            temp_end(temp);
            if (fits != 1) return fits;
            d.slots[i] = pack;
            if (i < 64) d.written_packs |= u64{1} << i;
            break;
        }
        if (written[i].kind == ArgKind::Dependent && written[i].reserved == kArgOverloads && p->decls.data[d.params[i]].kind == DeclKind::TemplateValueParam) {
            const int fits = explicit_overloads_arg(s, tmpl, parent, d.params[i], d.slots, i, written[i], &d.slots[i]);
            if (fits != 1) return fits;
            continue;
        }
        if (written[i].kind != ArgKind::Type && written[i].kind != ArgKind::Value && written[i].kind != ArgKind::Template) return -1;
        // A value for a type parameter or a type for a value parameter: not this template
        // ("get<0>(t)" and the "template <class T, class... Ts> get(tuple<Ts...>&)" beside it).
        DeclKind param_kind = p->decls.data[d.params[i]].kind;
        // (Likewise a class or a value for a template template parameter, and a template
        // for any other: "makeScoped<T, TCreator, TDestroyer>" beside a "template <class T,
        // template <class...> class TCreatorTemplate, ...>" one.)
        if ((param_kind == DeclKind::TemplateTypeParam && written[i].kind == ArgKind::Value) ||
            (param_kind == DeclKind::TemplateValueParam && written[i].kind == ArgKind::Type) ||
            (param_kind == DeclKind::TemplateTemplateParam && written[i].kind == ArgKind::Value) ||
            (param_kind != DeclKind::TemplateTemplateParam && written[i].kind == ArgKind::Template) ||
            (param_kind == DeclKind::TemplateTemplateParam && written_template_refused(s, d.params[i], written[i], OuterArgs{tmpl, parent, d.slots, i}))) {
            return 0;
        }
        if (param_kind == DeclKind::TemplateTemplateParam && written[i].kind == ArgKind::Type) {
            // (A class template's own name inside it stands for the template too, there as a
            // specialization that depends on its parameters: left unanswered.)
            const Type wt = written[i].type != 0 && !is_unresolved(s, written[i].type) ? canonical_type(s, written[i].type) : Type{};
            if (wt.kind == TypeKind::None) return -1;
            if (wt.kind == TypeKind::Record && wt.d != 0 && (s->insts.data[wt.d].flags & (kInstDependent | kInstRaw))) return -1;
            return 0;
        }
        d.slots[i] = written[i];
        keep_auto_type(s, d.params[i], &d.slots[i]);
        drop_parameter_qualifiers(s, &d.slots[i]);
        if (written[i].reserved == kArgBraced) {
            // A list in braces, "f<{10, 20}>()": the object of the parameter's class its constructor makes of it.
            QualType record = param_kind == DeclKind::TemplateValueParam ? value_param_type(s, tmpl, parent, d.params[i], d.slots, i) : 0;
            const TypeKind scalar = record != 0 && !is_unresolved(s, record) ? canonical_type(s, record).kind : TypeKind::None;
            if (scalar == TypeKind::Builtin || scalar == TypeKind::Enum || scalar == TypeKind::Pointer) {
                // ("f<{}>()" and "f<{7}>()" for a number: 0 and that value.)
                Why why_not = Why::None;
                if (!convert_arg(s, tmpl, parent, d.params[i], d.slots, i, written[i], &d.slots[i], &why_not)) return 0;
                if (d.slots[i].kind == ArgKind::Dependent) return -1;
                continue;
            }
            if (param_kind == DeclKind::TemplateValueParam && (record == 0 || is_unresolved(s, record))) record = class_param_type(s, d.params[i], record, written[i], parent);
            TArg made = {};
            if (!braced_object_arg(s, record, written[i], &made)) return -1;
            d.slots[i] = made;
            continue;
        }
        if ((written[i].reserved == kArgVariable || written[i].reserved == kArgSubobject || written[i].reserved == kArgUuid) && param_kind == DeclKind::TemplateValueParam) {
            // A variable: itself for a reference or a pointer, else its value.
            Why why = Why::None;
            const QualType type = value_param_type(s, tmpl, parent, d.params[i], d.slots, i);
            if (written_value_refused(s, d.params[i], type, written[i])) return 0;
            const bool subobject = written[i].reserved == kArgSubobject;
            if (!(subobject ? subobject_variable_arg(s, tmpl, parent, d.params[i], d.slots, i, type, written[i], &d.slots[i], &why)
                            : variable_arg(s, tmpl, parent, d.params[i], d.slots, i, type, written[i], &d.slots[i], &why))) {
                return 0;
            }
            if (!object_of_address(s, d.params[i], type, parent, &d.slots[i])) return 0;
            if (d.slots[i].kind == ArgKind::Dependent) return -1;
            continue;
        }
        if (written[i].kind == ArgKind::Value && param_kind == DeclKind::TemplateValueParam) {
            const QualType type = value_param_type(s, tmpl, parent, d.params[i], d.slots, i);
            if (written_value_refused(s, d.params[i], type, written[i])) return 0;
        }
        // (One for "template <S V>" of a class template S: the object made of it, below.)
        if (written[i].kind == ArgKind::Value && written[i].reserved == kArgFloating && param_kind == DeclKind::TemplateValueParam &&
            !is_unresolved(s, value_param_type(s, tmpl, parent, d.params[i], d.slots, i)) && value_param_type(s, tmpl, parent, d.params[i], d.slots, i) != 0) {
            Why why_not = Why::None;
            if (!convert_arg(s, tmpl, parent, d.params[i], d.slots, i, written[i], &d.slots[i], &why_not)) return 0;
            if (d.slots[i].kind == ArgKind::Dependent) return -1;
            continue;
        }
        if (param_kind == DeclKind::TemplateValueParam) number_as_parameter(s, tmpl, parent, d.params[i], d.slots, i, written[i], &d.slots[i]);
        if (param_kind == DeclKind::TemplateValueParam && written[i].kind == ArgKind::Value &&
            (written[i].reserved == kArgLambda || written[i].reserved == kArgMember || written[i].reserved == kArgFunction || (written[i].reserved == kArgObject && canonical_type(s, written[i].type).kind == TypeKind::Closure))) {
            // A lambda's closure, or the pointer to a function it converts to, a function's address and a member's: as the
            // parameter's type has it.
            Why why = Why::None;
            if (!convert_arg(s, tmpl, parent, d.params[i], d.slots, i, written[i], &d.slots[i], &why)) return 0;
            if (d.slots[i].kind == ArgKind::Dependent) return -1;
            continue;
        }
        if (param_kind == DeclKind::TemplateValueParam) {
            int fits = explicit_class_arg(s, tmpl, parent, d.params[i], d.slots, i, written[i], &d.slots[i]);
            if (fits != 1) return fits;
        }
    }
    // (From here on: how many parameters have what is written. All that is left is the first pack's, "f<int, char>" of "template <class... A,
    // class... B>".)
    for (u32 i = 0; i < written_count && i < d.count; ++i) {
        if (p->decls.data[d.params[i]].flags & kDeclPack) written_count = i + 1;
    }
    const QualType type = type_to_deduce(s, tmpl, fn, parent);
    const Type ft = type != 0 ? type_of(s, type_of(s, type).canonical) : Type{};
    if (ft.kind != TypeKind::Function) return -1;
    bool from_target = address && args != nullptr && args[0].type != 0 && !is_unresolved(s, args[0].type);
    if (from_target) {
        // (The address given to a pointer to a function of args[0]'s type: the arguments not
        // written are deduced from that, "InvokeFn P = &Apply<E, Is...>;", its packs too.)
        d.collapse = true;
        const QualType given = canonical(s, args[0].type) & ~kQualMask;
        // (A function that does not throw converts to a pointer to one that may.)
        const Type made = canonical_type(s, type);
        QualType pattern = type;
        // (So does "noexcept(N)" where the N written is true.)
        const int throws_not = (made.flags & kTypeNoexceptParam) != 0 ? slot_of(&d, made.d) : -1;
        const bool told = throws_not >= 0 && d.slots[throws_not].kind == ArgKind::Value && d.slots[throws_not].value != 0;
        if (made.kind == TypeKind::Function && ((made.flags & kTypeNoexcept) || told) && !(canonical_type(s, given).flags & (kTypeNoexcept | kTypeNoexceptParam))) {
            // (Not type_without_noexcept, which leaves a type that names parameters as it is.)
            pattern = type_function(s, made.a, s->type_lists.data + made.b, made.c, static_cast<u16>(made.flags & ~(kTypeNoexcept | kTypeNoexceptParam | kTypeUnresolvedPart)));
        }
        bool deduced = deduce_type(&d, pattern, given, 0);
        d.collapse = false;
        if (!deduced) return 0;
    }
    u32 declared = 0;
    u32 needed = 0;
    bool has_pack = false;  // "Args&&... args": the last parameter takes all the arguments left
    bool mid_pack = false;  // "Args&&... args, const A& a": a pack with parameters after it
    u32 pack_at = 0;        // (the parameters before it)
    bool two_packs = false;  // "A... a, B... b": a second pack, right after the first and last
    // (In an instance of a class, a function's parameter pack of the class's own pack has a parameter
    // for each element already, "f(B... bs, C... cs)": the packs the function type holds fewer
    // expansions of than the declaration names are those, the first ones.)
    u32 pack_decls = 0;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& pd = p->decls.data[c];
        if (pd.kind == DeclKind::Param && (pd.flags & kDeclPack) && p->scopes.data[pd.scope].kind == ScopeKind::Function && p->scopes.data[pd.scope].owner == fn) ++pack_decls;
    }
    u32 expansions = 0;
    for (u32 k = 0; k < ft.c; ++k) expansions += type_of(s, canonical(s, s->type_lists.data[ft.b + k])).kind == TypeKind::PackExpansion ? 1u : 0u;
    u32 expanded_packs = pack_decls > expansions ? pack_decls - expansions : 0;
    u32 expanded_seen = 0;
    // (The template has one pack and no argument is written for it: expanded at two places it has no element, or the call too few arguments.)
    bool only_pack_open = expansions == 2 && !address && !from_target;
    for (u32 k = 0, packs = 0; k < d.count && only_pack_open; ++k) {
        if (p->decls.data[d.params[k]].flags & kDeclPack) only_pack_open = ++packs == 1 && d.slots[k].kind == ArgKind::None;
    }
    bool spread = false;       // the one pack, expanded more than once, has the elements written for it: the other parameters and their arguments
    u8 spread_param[64] = {};  // are at these places
    u8 spread_arg[64] = {};
    u8 spread_count[64] = {};  // (and how many elements each expansion has)
    u32 skipped = 0;           // (the elements of a written pack that is not last: parameter i after it takes argument i + skipped)
    bool tail_pack = false;    // the second of them is the last parameter, and others are between them
    if (expansions > 1 && pack_decls == expansions && !address && !from_target) {
        // (The template's one pack expanded more than once, "void v(T..., int, T...)": an argument more than there are parameters, with the
        // elements written for each, gives each of them an element, and then there are fewer arguments than parameters. Not where another
        // parameter says what the pack is.)
        u32 packs = 0;
        u32 elements = 0;
        for (u32 k = 0; k < d.count; ++k) {
            if (!(p->decls.data[d.params[k]].flags & kDeclPack)) continue;
            ++packs;
            if (d.slots[k].kind == ArgKind::Pack) elements = pack_count(d.slots[k]);
        }
        bool told = packs != 1;
        for (u32 k = 0; k < ft.c && !told; ++k) {
            const QualType param = s->type_lists.data[ft.b + k];
            told = type_of(s, canonical(s, param)).kind != TypeKind::PackExpansion && param_expands_pack(s, param);
        }
        const bool ends_in_pack = type_of(s, canonical(s, s->type_lists.data[ft.b + ft.c - 1])).kind == TypeKind::PackExpansion;
        const bool takes_more = (ft.flags & kTypeVariadic) != 0 && !ends_in_pack;
        if (!told && ((argc > ft.c - expansions + expansions * elements && !takes_more) || argc < expansions * elements)) return 0;
        spread = !told;
        for (u32 k = 0; k < expansions && k < 64; ++k) spread_count[k] = static_cast<u8>(elements);
        for (u32 k = 0; k < argc && k < ft.c; ++k) {
            // (A parameter before them that none of the functions named fits.)
            const QualType param = s->type_lists.data[ft.b + k];
            if (type_of(s, canonical(s, param)).kind == TypeKind::PackExpansion) break;
            if (args[k].address_set != kFunctionSet || !names_deducible(s, param, 0)) continue;
            Deduction alone = d;
            if (!deduce_from_argument(&alone, param, args[k])) return 0;
        }
    }
    bool last_open = false;
    if (!spread && expansions != 0 && pack_decls == expansions && !address && !from_target) {
        const int told = count_told_packs(s, d, ft, expansions, args, argc, spread_count, &last_open);
        if (told == 0) return 0;
        spread = told == 1;
    }
    for (u32 c = p->decls.data[fn].first_child; c != 0 && spread; c = p->decls.data[c].next) {
        // (With default arguments these are not counted so.)
        if (p->decls.data[c].kind == DeclKind::Param && p->decls.data[c].init != 0) spread = false;
    }
    if (spread) {
        // (Each expansion takes as many arguments as its pack has elements, and each other parameter the one it then stands in line with.)
        declared = ft.c - expansions;
        needed = declared;
        u32 next = 0;
        u32 own = 0;
        for (u32 k = 0, seen = 0; k < ft.c && own < 64; ++k) {
            if (type_of(s, canonical(s, s->type_lists.data[ft.b + k])).kind == TypeKind::PackExpansion) {
                next += spread_count[seen++];
                skipped = next - own;
                continue;
            }
            spread_param[own] = static_cast<u8>(k);
            spread_arg[own++] = static_cast<u8>(next++);
        }
        if (argc < next || own != declared) return 0;
        argc -= skipped;
        has_pack = last_open;
        only_pack_open = false;
    }
    for (u32 c = spread ? 0 : p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& pd = p->decls.data[c];
        if (pd.kind != DeclKind::Param) continue;
        const Scope& ps = p->scopes.data[pd.scope];
        if (ps.kind != ScopeKind::Function || ps.owner != fn) continue;
        if ((pd.flags & kDeclPack) && expanded_seen < expanded_packs && expanded_packs != 0 && expansions <= 1) {
            ++expanded_seen;
            continue;
        }
        if (two_packs || tail_pack) return -1;
        if (has_pack && mid_pack && only_pack_open && (pd.flags & kDeclPack)) {
            tail_pack = true;
            continue;
        }
        if (has_pack && !mid_pack && (pd.flags & kDeclPack)) {
            two_packs = true;
            continue;
        }
        if (has_pack) mid_pack = true;  // a pack that is not last: not deduced, left empty
        if (pd.flags & kDeclPack) {
            if (has_pack) return -1;
            has_pack = true;
            pack_at = declared;
            continue;
        }
        ++declared;
        if (pd.init == 0) needed = declared;
    }
    if (expanded_seen != 0) {
        // (Those parameters stand before the pack; none of them has a default argument to leave out.)
        if (needed != 0 && needed != declared) return -1;
        declared = ft.c - expansions;
        needed = declared;
        // (Unless the template's own pack is before the class's, "g(U&&... u, T&&... t)": a pack that is not last.)
        for (u32 k = 0; k + 1 < ft.c; ++k) {
            if (type_of(s, canonical(s, s->type_lists.data[ft.b + k])).kind != TypeKind::PackExpansion) continue;
            mid_pack = true;
            pack_at = k;
        }
    }
    if (mid_pack) {
        // ([temp.deduct.type]/10: a pack that is not last takes no part in deduction, and is empty
        // unless it is written: each argument is then for the parameter it stands in line with.)
        // (Template arguments written for the parameters before its packs are no matter, "fk<int>(0)"
        // of "template <class S, class... Es> void fk(Es..., int)": Es is empty.)
        bool pack_written = false;
        for (u32 k = 0; k < written_count && k < d.count; ++k) pack_written |= (p->decls.data[d.params[k]].flags & kDeclPack) != 0;
        if (from_target || ft.c != declared + 1 + (tail_pack ? 1u : 0u) || pack_at >= declared) return -1;
        if (type_of(s, canonical(s, s->type_lists.data[ft.b + pack_at])).kind != TypeKind::PackExpansion) return -1;
        if (pack_written) {
            // (The one template pack, written: the function's pack has that many elements, whose
            // arguments are converted and deduce nothing, "CreateMetric<int, const char*>(n, f, b)"
            // of "void CreateMetric(const char*, typename Fixed<Fields>::name..., const Base&)".)
            u32 packs = 0;
            u32 elements = 0;
            for (u32 k = 0; k < d.count; ++k) {
                if (!(p->decls.data[d.params[k]].flags & kDeclPack)) continue;
                ++packs;
                if (d.slots[k].kind != ArgKind::Pack) return -1;
                elements = pack_count(d.slots[k]);
            }
            if (packs != 1) return -1;
            // (Not where only the address is taken, "&g<int, char>": there are no arguments.)
            if (!address) {
                if (argc < pack_at + elements) return 0;
                skipped = elements;
                argc -= elements;
            }
        }
        has_pack = false;
    } else if (two_packs) {
        // (The first is not last, so it is what is written for it, "g<int, long>(1, 2, 3)" of
        // "template <class... A, class... B> g(A..., B...)": only the second is deduced, from the
        // arguments after it.)
        if (ft.c != declared + 2) return -1;
        for (u32 k = declared; k < ft.c; ++k) {
            if (type_of(s, canonical(s, s->type_lists.data[ft.b + k])).kind != TypeKind::PackExpansion) return -1;
        }
        if (only_pack_open) has_pack = false;
        if (!only_pack_open) {
            // (The one pack in the first one's pattern, "A", "const A&" or "Box<A>": with nothing written for it it is empty.)
            bool marks[kMaxParams] = {};
            mark_packs_arg(&d, type_arg(type_of(s, canonical(s, s->type_lists.data[ft.b + declared])).a), marks, 0);
            int slot = -1;
            u32 named = 0;
            for (u32 k = 0; k < d.count; ++k) {
                if (!marks[k] || !(p->decls.data[d.params[k]].flags & kDeclPack)) continue;
                slot = static_cast<int>(k);
                ++named;
            }
            if (from_target || address || named != 1) return -1;
            if (d.slots[slot].kind == ArgKind::None) {
                d.slots[slot].kind = ArgKind::Pack;
                d.slots[slot].value = u64{s->targs.count} << 32;
            }
            if (d.slots[slot].kind != ArgKind::Pack) return -1;
            skipped = pack_count(d.slots[slot]);
            if (argc < declared + skipped) return 0;
            argc -= skipped;
            pack_at = declared;
        }
    } else if (!spread && has_pack && ft.c >= declared &&
               !(ft.c == declared + 1 && type_of(s, canonical(s, s->type_lists.data[ft.b + declared])).kind == TypeKind::PackExpansion)) {
        // A parameter pack of the class's own pack, "static R f(const D&, Ps... ps)" in an
        // instance of the class: its parameters are there already, one for each element.
        if (ft.c != declared) needed = ft.c;
        declared = ft.c;
        has_pack = false;
    }
    const u32 lead = spread ? expansions - 1 : two_packs ? (only_pack_open ? 2u : 1u) : tail_pack ? 1u : 0u;  // (expansions beside the one deduced)
    if (!spread && ft.c != declared + lead + (has_pack || mid_pack ? 1u : 0u)) return -1;
    if ((argc < needed && !address) || (argc > declared && !has_pack && !(ft.flags & kTypeVariadic))) return 0;
    QualType late_pattern = 0;
    u32 late_first = 0;
    u32 late_count = 0;
    TArg late_prefix = {};  // (the elements written for the pack in `late_slot`)
    int late_slot = -1;
    if (has_pack && !from_target) {
        // Each argument from the pack's place on against the pack's pattern, adjusted as a
        // single parameter's would be; the pattern's packs get one element for each.
        QualType expansion = canonical(s, s->type_lists.data[ft.b + declared + lead]);
        const Type et = type_of(s, expansion);
        if (et.kind != TypeKind::PackExpansion) return -1;
        QualType pattern = canonical(s, et.a);
        const Type pt = type_of(s, pattern);
        bool is_ref = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef;
        bool forwarding = false;
        if (is_ref) {
            pattern = canonical(s, pt.a);
            const Type inner = type_of(s, pattern);
            forwarding = pt.kind == TypeKind::RValueRef && inner.kind == TypeKind::Param && qt_quals(pattern) == 0 && slot_of(&d, inner.a) >= 0;
        } else {
            pattern &= ~kQualMask;
        }
        u32 rest = argc > declared ? argc - declared : 0;
        // (Of std::initializer_lists, each given a list of initializers of one type: what the elements deduce, [temp.deduct.call]/1.)
        const QualType element_of_lists = written_count == 0 && !(pt.kind == TypeKind::RValueRef) ? initializer_list_element(s, pattern) : 0;
        bool lists_alone = element_of_lists != 0 && rest != 0;
        for (u32 k = 0; k < rest && lists_alone; ++k) {
            const Expr& arg = args[declared + skipped + k];
            lists_alone = arg.is_list && element_of_list(s, arg) != 0;
        }
        for (u32 k = 0; k < rest && element_of_lists != 0; ++k) {
            // (A number among them is no std::initializer_list.)
            const Expr& arg = args[declared + skipped + k];
            const TypeKind kind = !arg.is_list && arg.type != 0 && !is_unresolved(s, arg.type) ? canonical_type(s, arg.type).kind : TypeKind::None;
            if (kind == TypeKind::Builtin || kind == TypeKind::Pointer || kind == TypeKind::Enum) return 0;
        }
        if (lists_alone) pattern = canonical(s, element_of_lists);
        // (A pack whose elements are all written, one for each argument left, "f<A, Ts...>(xs...)":
        // they are what is written, and each argument is converted to its parameter.)
        const Type named = type_of(s, pattern);
        int pack_slot = named.kind == TypeKind::Param ? slot_of(&d, named.a) : -1;
        // (Or a type made of them, "f<int, char>(nullptr, nullptr)" of "f(Ts*...)", where it names nothing that is not written.)
        for (u32 w = 0; w < written_count && w < d.count && pack_slot < 0; ++w) {
            if (d.slots[w].kind == ArgKind::Pack && !names_beyond_written(&d, pattern, written_count, 0)) pack_slot = static_cast<int>(w);
        }
        bool pack_written = written_count != 0 && pack_slot >= 0 && static_cast<u32>(pack_slot) < written_count && d.slots[pack_slot].kind == ArgKind::Pack;
        // (The address taken with no target type, "nc<int, int>" of "template <class R, class... Ts> R nc(void*, Ts&&...)": the elements written are all the pack has.)
        bool as_written = pack_written && (address || pack_count(d.slots[pack_slot]) == rest);
        // (More elements written than arguments are left for them, "f<A>(row)" of "template <class...
        // Cs> f(int, const Cs&... cs)": each one written is a parameter with no argument. Not this
        // template.)
        if (pack_written && !address && pack_count(d.slots[pack_slot]) > rest) return 0;
        // (Fewer written than there are arguments left, "Construct<const FDelegate&>(D, Id,
        // Thread)": the first ones are what is written, and the others are deduced from their
        // arguments, after them.)
        TArg prefix = {};
        if (pack_written && !as_written) {
            prefix = d.slots[pack_slot];
            d.slots[pack_slot] = TArg{};
        }
        u32 skip = prefix.kind == ArgKind::Pack ? pack_count(prefix) : 0;
        Temp temp = temp_begin(&s->scratch);
        TArg* list = push_array_zero<TArg>(&s->scratch, rest + 1);
        bool typed = true;
        bool silent = false;  // (an argument says nothing of its element, and its place in `list` is empty)
        // Whether another parameter may say what the pack is, "f(void (*)(Ts...), Ts...)".
        auto pack_told_elsewhere = [&]() -> bool {
            bool told = false;
            for (u32 i = 0; i < declared && !told; ++i) told = param_expands_pack(s, s->type_lists.data[ft.b + i]);
            return told;
        };
        for (u32 k = 0; k < rest - skip && !as_written; ++k) {
            const Expr& arg = args[declared + skipped + skip + k];
            // (A list in braces deduces no element of a pack, [temp.deduct.call]/1: not this
            // template, "zip_view(R&&...)" for "zip_view{a, b}" taken first as one list.)
            // (Unless each is an array, "int (&&...rows)[N]", or a std::initializer_list, "std::initializer_list<Ts>... Lists".)
            const QualType listed = lists_alone                              ? element_of_list(s, arg)
                                    : arg.is_list && is_ref && !pack_written ? array_of_list(s, pattern, arg)
                                                                             : 0;
            if (listed != 0) {
                list[k] = type_arg(listed);
                continue;
            }
            if (arg.is_list) {
                temp_end(temp);
                const Type row = type_of(s, pattern);
                // ("{}" says nothing of an array, and so nothing of this element of the pack.)
                const bool array = is_ref && (row.kind == TypeKind::DependentArray || row.kind == TypeKind::Array);
                if (!pack_written && (list_refused(s, pattern, arg) || (array && arg.list_count == 0))) return 0;
                const u32 of = row.kind == TypeKind::Record && row.d != 0 ? s->insts.data[row.d].tmpl : 0;
                const u32 name = of != 0 ? p->decls.data[of].name : 0;
                bool from_others = pack_told_elsewhere();
                for (u32 w = 0; w < written_count && w < d.count; ++w)
                    from_others = from_others || (p->decls.data[d.params[w]].flags & kDeclPack) != 0;
                const bool takes_lists = from_others || row.kind == TypeKind::Array || row.kind == TypeKind::DependentArray ||
                                         (name != 0 && name < kNameSpecial && str_eq(ident_text(s, name), str_lit("initializer_list")));
                return takes_lists ? -1 : 0;
            }
            // (Several functions or a function template deduce no element, [temp.deduct.call]/6, unless one of the functions fits the pointer that
            // the parameter is: where nothing else says what the pack is, this is no call, and else the element is what that says.)
            const bool named_set = arg.address_set != 0 && (arg.address_count == 0 || canonical_type(s, arg.type).kind == TypeKind::Builtin);
            if (named_set) {
                const bool tried = named.kind == TypeKind::Pointer || named.kind == TypeKind::MemberPointer;
                const QualType one =
                    !is_ref && (arg.address_count != 0 ? tried : arg.address_set == kFunctionSet && named.kind != TypeKind::Unresolved)
                        ? only_fitting(&d, pattern, arg)
                        : 0;
                // (Of "typename Id<P>::type..." the elements written may be all.)
                bool some_written = false;
                for (u32 w = 0; w < written_count && w < d.count && named.kind == TypeKind::Unresolved; ++w)
                    some_written = some_written || d.slots[w].kind == ArgKind::Pack;
                if (one == 0 && !some_written && !pack_told_elsewhere()) {
                    temp_end(temp);
                    return 0;
                }
                if (one != 0) list[k] = type_arg(one);
                silent = silent || one == 0;
                continue;
            }
            if (arg.type == 0 || named_set) {
                typed = false;
                break;
            }
            QualType from = canonical(s, arg.type);
            if (forwarding) {
                if (arg.category == kLvalue) from = type_reference(s, from, false);
            } else if (is_ref) {
                from |= qt_quals(pattern);
                // (To an array of more qualified elements, "const T (&... rows)[N]": as one parameter's.)
                if (type_of(s, from).kind == TypeKind::Array) from = elements_with_quals(s, from, pattern, 0, 0);
            } else {
                const Type at = type_of(s, from);
                if (at.kind == TypeKind::Array) from = type_pointer(s, at.a);
                if (at.kind == TypeKind::Function) from = type_pointer(s, from & ~kQualMask);
                from &= ~kQualMask;
                from = with_pattern_pointee_quals(s, pattern, from);
            }
            list[k] = type_arg(from);
        }
        // (An argument of a class that neither is nor derives from a specialization of the
        // pattern's template, "const vec<C, Us>&... vs" given a mat: not this template.)
        bool unrelated = false;
        for (u32 k = 0; k < rest - skip && !as_written && typed && !unrelated; ++k) unrelated = class_certainly_unrelated(s, pattern & ~kQualMask, list[k].type);
        // (Nor does a pointer's pattern take what is none, "Cs*... cs" given an object of a class: no conversion is considered, [temp.deduct.call]/4.)
        const bool points = (named.kind == TypeKind::Pointer || named.kind == TypeKind::MemberPointer) && names_undeduced(&d, pattern, 0);
        // (Nor an array or a std::initializer_list what is neither that, an object of a class nor a list.)
        const bool rows = is_ref && (named.kind == TypeKind::DependentArray || named.kind == TypeKind::Array);
        const bool lists = !lists_alone && initializer_list_element(s, pattern) != 0;
        for (u32 k = 0; k < rest - skip && !as_written && !pack_written && typed && !unrelated && (rows || lists); ++k) {
            const Type given = canonical_type(s, list[k].type);
            const TypeKind kind =
                given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef ? canonical_type(s, given.a).kind : given.kind;
            unrelated = kind != (rows ? TypeKind::Array : TypeKind::Record);
        }
        for (u32 k = 0; k < rest - skip && !as_written && typed && !unrelated && points; ++k) {
            const Type given = canonical_type(s, list[k].type);
            const TypeKind kind = given.kind == TypeKind::LValueRef || given.kind == TypeKind::RValueRef ? canonical_type(s, given.a).kind : given.kind;
            unrelated = kind == TypeKind::Record || kind == TypeKind::Closure || kind == TypeKind::Enum || kind == TypeKind::Builtin;
            // (Nor is a pointer to a member a pointer, or a pointer one to a member.)
            unrelated = unrelated || (named.kind == TypeKind::Pointer ? kind == TypeKind::MemberPointer : kind == TypeKind::Pointer);
        }
        if (unrelated) {
            temp_end(temp);
            return 0;
        }
        // (An argument of a class derived from a specialization of the pattern's template,
        // "TComponentPtr<const Cs>... Keys" given TRead<T>s: as that base, as one parameter's
        // argument would be.)
        const Type pattern_class = type_of(s, pattern);
        for (u32 k = 0; k < rest - skip && !as_written && typed && pattern_class.kind == TypeKind::Record && pattern_class.d != 0; ++k) {
            QualType from = list[k].type;
            bool as_ref = type_of(s, from).kind == TypeKind::LValueRef;
            QualType object = as_ref ? canonical(s, type_of(s, from).a) : from;
            const Type given = type_of(s, object);
            if (given.kind != TypeKind::Record || given.a == pattern_class.a) continue;
            QualType base = base_of_template(s, Entity{given.a, given.d}, pattern_class.a);
            if (base == 0) continue;
            base |= qt_quals(object);
            list[k] = type_arg(as_ref ? type_reference(s, base, false) : base);
        }
        // (A function, or a pointer to one, whose parts are each a parameter of the template or told, given what is told as well: what does not
        // match is none, and not one that is not followed here.)
        bool followed_mismatch = simple_function(s, pattern);
        const bool may_throw = named.kind == TypeKind::Pointer && !(canonical_type(s, named.a).flags & (kTypeNoexcept | kTypeNoexceptParam));
        for (u32 k = 0; k < rest - skip && followed_mismatch; ++k) {
            const Type at = list[k].kind == ArgKind::Type ? canonical_type(s, list[k].type) : Type{};
            followed_mismatch = list[k].kind == ArgKind::None || (at.kind != TypeKind::None && !is_unresolved(s, list[k].type));
            // (One that does not throw is given as one that may.)
            if (followed_mismatch && may_throw && at.kind == TypeKind::Pointer && !is_ref &&
                (canonical_type(s, at.a).flags & (kTypeNoexcept | kTypeNoexceptParam))) {
                list[k] = type_arg(type_pointer(s, type_without_noexcept(s, at.a)));
            }
        }
        // (What another parameter says is known after those: the elements wait for it.)
        if (silent && typed) {
            late_pattern = pattern;
            late_first = s->targs.count;
            late_count = rest;
            late_prefix = prefix;
            late_slot = pack_slot;
            for (u32 k = 0; k < rest; ++k) s->targs.push(k < skip ? TArg{} : list[k - skip]);
        }
        bool matched = as_written || late_pattern != 0 || (typed && deduce_expansion(&d, type_arg(pattern), list, rest - skip));
        temp_end(temp);
        // (Lists of what makes one parameter two types, "{1}, {1.5}" of "const T (&...a)[N]".)
        bool only_lists = rows && written_count == 0 && rest != 0;
        for (u32 k = 0; k < rest && only_lists; ++k) only_lists = args[declared + skipped + k].is_list;
        if (!matched) return only_lists || (typed && followed_mismatch) ? 0 : -1;
        if (skip != 0 && late_pattern == 0) {
            const TArg deduced = d.slots[pack_slot];
            if (deduced.kind != ArgKind::Pack || pack_count(deduced) != rest - skip) return -1;
            TArg whole = {};
            whole.kind = ArgKind::Pack;
            whole.value = (u64{s->targs.count} << 32) | rest;
            for (u32 k = 0; k < rest; ++k) {
                TArg one = k < skip ? s->targs.data[pack_first(prefix) + k] : s->targs.data[pack_first(deduced) + k - skip];
                s->targs.push(one);
            }
            d.slots[pack_slot] = whole;
        }
    }
    for (u32 i = 0; i < argc && i < declared; ++i) {
        const Expr& actual = args[spread ? spread_arg[i] : skipped != 0 && i >= pack_at ? i + skipped : i];
        QualType param = s->type_lists.data[ft.b + (spread ? spread_param[i] : i + (mid_pack && i >= pack_at ? 1u : 0u))];
        // (A list in braces is converted to a parameter that names none of the template's
        // parameters, "std::initializer_list<FRDGResourceRef>"; what else it may be given to,
        // and deduce, is not followed here.)
        if (!is_unresolved(s, param)) continue;
        // (Unless every parameter is written, "MakeMemoryView<uint8>({1, 2})": nothing is deduced.)
        if (actual.is_list) {
            if (written_count >= d.count) continue;
            // (A list of initializers all of one type, for "std::initializer_list<E>", by value,
            // by const reference or by "&&": E is deduced from them, each as an argument by value is,
            // [temp.deduct.call]. "MakeArrayView({Info})".)
            QualType held = canonical(s, param);
            const Type ht = type_of(s, held);
            if (ht.kind == TypeKind::RValueRef || (ht.kind == TypeKind::LValueRef && (qt_quals(canonical(s, ht.a)) & kQualConst)))
                held = canonical(s, ht.a);
            const Type lt = type_of(s, held);
            if (actual.designated != 0) {
                // ("{.a = 1}" makes an aggregate only: neither a std::initializer_list nor an array, [over.ics.list]/2.)
                const TypeKind made = type_of(s, ht.kind == TypeKind::RValueRef || ht.kind == TypeKind::LValueRef ? canonical(s, ht.a) : held).kind;
                if (initializer_list_element(s, held) != 0 || made == TypeKind::Array || made == TypeKind::DependentArray) return 0;
            }
            if (const QualType of = initializer_list_element(s, held); of != 0) {
                // ("{}" says nothing of E: "operator=(std::initializer_list<U>)" for "a = {}".)
                if (actual.list_count == 0) continue;
                if (actual.list_uniform && actual.type != 0 && !is_unresolved(s, actual.type)) {
                    Expr element = expr_of_declared(s, actual.type, false);
                    element.category = kLvalue;
                    if (deduce_from_argument(&d, of, element)) continue;
                }
                // (Of several types, each an argument by value: "is_contained({"small", "tiny"}, x)", char pointers all.)
                if (!actual.list_uniform && actual.list_elems != 0) {
                    if (deduce_from_list_elements(&d, of, actual)) continue;
                    // (Or of types that make E two things, "{Data, Size}": no E, not this template.)
                    if (written_count == 0 && canonical_type(s, of).kind == TypeKind::Param && slot_of(&d, canonical_type(s, of).a) >= 0 && list_elements_typed(s, actual)) return 0;
                }
                // (Lists in a list, "{{1, 2}, {3}}" for "initializer_list<initializer_list<T>>": T from
                // the innermost initializers, where they are all of one type.)
                if (const QualType inner = initializer_list_element(s, of); inner != 0 && actual.list_lists != 0 && actual.list_rows != 0 && !is_unresolved(s, actual.list_rows)) {
                    Expr element = expr_of_declared(s, actual.list_rows, false);
                    element.category = kLvalue;
                    if (deduce_from_argument(&d, inner, element)) continue;
                }
                // (Three deep and more: as many std::initializer_list as there are braces.)
                if (actual.list_deep != 0) {
                    QualType innermost = of;
                    u32 braces = 1;
                    for (QualType next = 0; braces < 8 && (next = initializer_list_element(s, innermost)) != 0; ++braces) innermost = next;
                    if (braces == actual.list_depth) {
                        Expr element = expr_of_declared(s, actual.list_deep, false);
                        element.category = kLvalue;
                        if (deduce_from_argument(&d, innermost, element)) continue;
                    }
                }
                if (written_count == 0) {
                    const int made = deduce_list_elements(&d, of, actual);
                    if (made == 0) return 0;
                    if (made > 0) continue;
                }
            }
            // ("{}" says nothing of an array either.)
            if (const TypeKind array = type_of(s, ht.kind == TypeKind::LValueRef || ht.kind == TypeKind::RValueRef ? canonical(s, ht.a) : held).kind;
                actual.list_count == 0 && (array == TypeKind::Array || array == TypeKind::DependentArray)) {
                continue;
            }
            if (const int made = deduce_array_from_list(&d, param, actual, written_count); made != 0) {
                if (made < 0) return 0;
                continue;
            }
            if (const Type at = ht.kind == TypeKind::LValueRef || ht.kind == TypeKind::RValueRef ? type_of(s, canonical(s, ht.a)) : Type{};
                at.kind == TypeKind::Array || at.kind == TypeKind::DependentArray) {
                // (Of "const pair<K, V> (&)[N]" with K and V written, and of "const typename M<K>::type (&)[N]", N alone: each
                // initializer is converted to the element.)
                const bool settled = !names_deducible(s, at.a, 0) || (written_count != 0 && !names_beyond_written(&d, at.a, written_count, 0));
                if (settled && at.kind == TypeKind::DependentArray) {
                    if (!deduce_bound(&d, at.b, actual.list_count)) return 0;
                    continue;
                }
                const int made = deduce_list_elements(&d, at.a, actual);
                if (made == 0 || (made > 0 && at.kind == TypeKind::DependentArray && !deduce_bound(&d, at.b, actual.list_count))) return 0;
                if (made > 0) continue;
            }
            // (Given to a pointer, a template's parameter itself, or a specialization of a class
            // template that is not std::initializer_list: nothing is deduced from the list,
            // [temp.deduct.call]/1. A parameter nothing else deduces then has no argument.)
            // (Through a reference too: "IV&&" given "{q, 1}", where IV's default then says what
            // the list makes, TMap::Emplace; and "TTuple<OtherTypes...>&&" given "{-1, -1}".)
            const Type bare_type = ht.kind == TypeKind::LValueRef || ht.kind == TypeKind::RValueRef ? canonical_type(s, ht.a) : lt;
            TypeKind bare = bare_type.kind;
            u32 list_tmpl = bare_type.kind == TypeKind::Record && bare_type.d != 0 ? s->insts.data[bare_type.d].tmpl : 0;
            bool not_a_list = lt.kind == TypeKind::Pointer || lt.kind == TypeKind::MemberPointer || lt.kind == TypeKind::Param ||
                              bare == TypeKind::Param || bare == TypeKind::Pointer || bare == TypeKind::MemberPointer || bare == TypeKind::Function ||
                              (list_tmpl != 0 && p->decls.data[list_tmpl].name != 0 && p->decls.data[list_tmpl].name < kNameSpecial &&
                               !str_eq(ident_text(s, p->decls.data[list_tmpl].name), str_lit("initializer_list")));
            // (Or a type named through a parameter, "const typename TReg<T>::RealType&": a context
            // nothing is deduced from, [temp.deduct.type]/5.1.)
            if (lt.kind == TypeKind::Unresolved && static_cast<Why>(lt.a) == Why::Dependent) not_a_list = true;
            if (not_a_list) continue;
            // (Or "std::initializer_list<typename C::value_type>", whose element names nothing that
            // is deduced from it: the list is converted once C is known from the other arguments.)
            if (!names_deducible(s, param, 0)) continue;
            return -1;
        }
        if (actual.type == 0) return -1;
        {
            // (A parameter declared as an array is a pointer to its element, whatever its bound
            // says: "int Map[TNum<T>::Value]" takes part in deduction as an "int*".)
            const Type at = type_of(s, canonical(s, param));
            if (at.kind == TypeKind::Array || at.kind == TypeKind::DependentArray) param = type_pointer(s, at.a);
        }
        {
            // (A void given to a reference parameter, "f(g())" for "f(T&&)" and a g that returns
            // void: T would be void and "void&&" is a reference to void, a failed substitution.
            // No reference binds a void either.)
            const Type rp = canonical_type(s, param);
            const Type vt = canonical_type(s, actual.type);
            if ((rp.kind == TypeKind::LValueRef || rp.kind == TypeKind::RValueRef) && vt.kind == TypeKind::Builtin && vt.builtin == Builtin::Void &&
                actual.category == kPrvalue) {
                return 0;
            }
        }
        if (d.written_types != 0 && names_beyond_written(&d, param, written_count, 0)) param = with_written(&d, param, 0);
        d.other_base = 0;
        if (deduce_from_argument(&d, param, actual)) continue;
        const u32 other_base = d.other_base;
        if (d.ambiguous_base) return 0;
        // Not matched, where nothing is deduced: the argument is converted to the parameter's
        // type once the other arguments have said what that is.
        if (!names_deducible(s, param, 0)) continue;
        // (A parameter the written arguments settle: "f<T>(x)" for "const TBox<T>&" takes
        // whatever converts to that.)
        // (All of them where every parameter is written and none is a pack, which arguments may add to: whatever the parameter names.)
        u32 settled = 0;
        while (settled < d.count && settled < written_count && (p->decls.data[d.params[settled]].flags & kDeclPack) == 0) ++settled;
        if (settled == d.count || (settled != 0 && !names_beyond_written(&d, param, settled, 0))) continue;
        if (actual.address_set == kFunctionSet) return 0;
        {
            // (A pointer or a pointer to a member that names parameters still to deduce, given an
            // object of a class: deduction fails, [temp.deduct.call]/4. No conversion is
            // considered, "Invoke(ReturnType ObjType::*pdm, ...)" given a lambda.)
            const Type pt = canonical_type(s, param);
            const Type want = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef ? canonical_type(s, pt.a) : pt;
            const Type gt = canonical_type(s, actual.type);
            const Type given = gt.kind == TypeKind::LValueRef || gt.kind == TypeKind::RValueRef ? canonical_type(s, gt.a) : gt;
            if ((want.kind == TypeKind::MemberPointer || want.kind == TypeKind::Pointer) && (given.kind == TypeKind::Record || given.kind == TypeKind::Closure) &&
                names_undeduced(&d, param, 0)) {
                return 0;
            }
            // (Nor from a number, and between pointers to a function and to anything else nothing is: "void (*)(T)" given an int*, "const T*"
            // given a function's name.)
            // (Not where arguments are written, which may say all there is to deduce: "f<X>(0)".)
            if ((want.kind == TypeKind::MemberPointer || want.kind == TypeKind::Pointer) && written_count == 0 && names_undeduced(&d, param, 0)) {
                // (Nor from an array for a reference to a pointer, "T* const&" given a "char[8]": an array decays only for a parameter that is
                // no reference, [temp.deduct.call]/2.)
                if (want.kind == TypeKind::Pointer && given.kind == TypeKind::Array && pt.kind != want.kind) return 0;
                if (want.kind == TypeKind::Pointer ? given.kind == TypeKind::MemberPointer : given.kind == TypeKind::Pointer || given.kind == TypeKind::Array) return 0;
                const Type wanted_to = canonical_type(s, want.a);
                const bool simple = want.kind == TypeKind::MemberPointer || wanted_to.kind == TypeKind::Param || wanted_to.kind == TypeKind::Function;
                if (simple && (given.kind == TypeKind::Builtin || given.kind == TypeKind::Enum)) return 0;
                const bool to_function = given.kind == TypeKind::Function || (given.kind == TypeKind::Pointer && canonical_type(s, given.a).kind == TypeKind::Function);
                const bool to_object = given.kind == TypeKind::Array || (given.kind == TypeKind::Pointer && !to_function && !is_unresolved(s, given.a));
                if (want.kind == TypeKind::Pointer && wanted_to.kind == TypeKind::Function && to_object) return 0;
                if (want.kind == TypeKind::Pointer && wanted_to.kind == TypeKind::Param && qt_quals(canonical(s, want.a)) != 0 && to_function) return 0;
            }
            // (An array whose element is deduced already, "T (&)[N]" given a "const int[5]" after T took int from the argument
            // before: the elements differ, no call. An array converts to no other.)
            if ((want.kind == TypeKind::DependentArray || want.kind == TypeKind::Array) && given.kind == TypeKind::Array) {
                const Type element = type_of(s, canonical(s, want.a));
                int element_slot = element.kind == TypeKind::Param ? slot_of(&d, element.a) : -1;
                if (element_slot >= 0 && d.slots[element_slot].kind == ArgKind::Type && !is_unresolved(s, d.slots[element_slot].type) &&
                    canonical(s, d.slots[element_slot].type) != (canonical(s, given.a) | qt_quals(canonical(s, actual.type)))) {
                    return 0;
                }
            }
        }
        // (Every parameter it names deduced already, from the arguments before it, as types:
        // "operator*(T, const TVector<T, 3>&)" given a float and a TVector<double, 3>. The
        // argument does not match what they make, by a rule that is followed: no call.)
        if (!names_undeduced(&d, param, 0)) {
            QualType wanted = canonical(s, param);
            const Type wt = type_of(s, wanted);
            if (wt.kind == TypeKind::LValueRef || wt.kind == TypeKind::RValueRef) wanted = canonical(s, wt.a);
            const Type given = canonical_type(s, actual.type);
            // (Only between two specializations of one class template: a conversion to a
            // class may take the argument once the type is known, but not to a template's
            // specialization from that template's other one.)
            const Type want = type_of(s, wanted);
            // (Or the parameter is the template's parameter itself, "const T", deduced as another
            // type from an argument before: "Clamp(int, int, EnumValue)".)
            if (want.kind == TypeKind::Param && actual.type != 0) return 0;
            // (Likewise through a pointer: "const E*" given an int*, after E took a char from
            // "basic_ostream<E, T>&". Only a qualification is added to what a pointer points to.)
            // (A function is a pointer to it here: "const E*" given a manipulator like "hex".)
            if (want.kind == TypeKind::Pointer && (given.kind == TypeKind::Pointer || given.kind == TypeKind::Function)) {
                QualType pointee = canonical(s, want.a);
                const Type named = type_of(s, pointee);
                int slot = named.kind == TypeKind::Param ? slot_of(&d, named.a) : -1;
                QualType known = slot >= 0 && d.slots[slot].kind == ArgKind::Type ? d.slots[slot].type : 0;
                QualType given_pointee = given.kind == TypeKind::Function ? canonical(s, actual.type) : canonical(s, given.a);
                if (known != 0 && !is_unresolved(s, known) && !is_unresolved(s, given_pointee) &&
                    (canonical(s, known) & ~kQualMask) != (given_pointee & ~kQualMask)) {
                    return 0;
                }
            }
            if (want.kind == TypeKind::Record && given.kind == TypeKind::Record && want.d != 0 && given.d != 0 &&
                s->insts.data[want.d].tmpl == s->insts.data[given.d].tmpl && s->insts.data[want.d].tmpl != 0) {
                return 0;
            }
        }
        if (written_count == 0) {
            // (Some of the parameters it names not deduced yet, but one that is, or a type
            // written in it, is not what the argument has in its place: "const basic_string<E, T,
            // A>&" given a std::string, after "const E" took a "const char*". No call.)
            QualType wanted = canonical(s, param);
            const Type wt = type_of(s, wanted);
            if (wt.kind == TypeKind::LValueRef || wt.kind == TypeKind::RValueRef) wanted = canonical(s, wt.a);
            const Type want = type_of(s, wanted);
            const Type given = canonical_type(s, actual.type);
            // (A pointer to a bare parameter, "const E*" or "E*", given a function, a pointer or an
            // array: E is what that points to or holds, which another parameter took as something
            // else, "operator<<(basic_ostream<E, T>&, const E*)" of a stream and "std::hex", or
            // "operator>>(basic_istream<E, T>&, E*)" of a stream of char and an unsigned char
            // array. No call.)
            if (want.kind == TypeKind::Pointer && actual.type != 0 && !is_unresolved(s, actual.type)) {
                const Type pointee = canonical_type(s, want.a);
                QualType held = given.kind == TypeKind::Function                             ? canonical(s, actual.type)
                                : given.kind == TypeKind::Pointer || given.kind == TypeKind::Array ? canonical(s, given.a)
                                                                                                   : 0;
                int slot = pointee.kind == TypeKind::Param ? slot_of(&d, pointee.a) : -1;
                if (held != 0 && !is_unresolved(s, held) && slot >= 0 && d.slots[slot].kind == ArgKind::Type && d.slots[slot].type != 0 &&
                    !is_unresolved(s, d.slots[slot].type) && (canonical(s, d.slots[slot].type) & ~kQualMask) != (held & ~kQualMask)) {
                    return 0;
                }
            }
            // (Or as its base has in its place, given a class derived from a std::string.)
            const u32 given_inst = other_base != 0 ? other_base : given.d;
            if (want.kind == TypeKind::Record && given.kind == TypeKind::Record && want.d != 0 && given_inst != 0 &&
                s->insts.data[want.d].tmpl == s->insts.data[given_inst].tmpl && s->insts.data[want.d].tmpl != 0 &&
                s->insts.data[want.d].arg_count == s->insts.data[given_inst].arg_count) {
                const Inst& wi = s->insts.data[want.d];
                const Inst& gi = s->insts.data[given_inst];
                for (u32 k = 0; k < wi.arg_count; ++k) {
                    const TArg wa = s->targs.data[wi.first_arg + k];
                    const TArg ga = s->targs.data[gi.first_arg + k];
                    if (wa.kind == ArgKind::Pack && ga.kind == ArgKind::Pack && pack_count(wa) == 1) {
                        // A pack the parameter passes on, "S<O2, I...>", where another argument took "I..." already as
                        // other types: no call.
                        const TArg expansion = s->targs.data[pack_first(wa)];
                        const TArg pattern = expansion.kind == ArgKind::Expansion ? s->targs.data[expansion.value] : TArg{};
                        const Type named = pattern.kind == ArgKind::Type && pattern.type != 0 ? type_of(s, canonical(s, pattern.type)) : Type{};
                        int slot = named.kind == TypeKind::Param && qt_quals(canonical(s, pattern.type)) == 0 ? slot_of(&d, named.a) : -1;
                        if (slot >= 0 && d.slots[slot].kind == ArgKind::Pack) {
                            const TArg bound = d.slots[slot];
                            bool resolved = true;
                            for (u32 e = 0; e < pack_count(ga) && resolved; ++e) {
                                const TArg x = s->targs.data[pack_first(ga) + e];
                                resolved = x.kind == ArgKind::Type && x.type != 0 && !is_unresolved(s, x.type);
                            }
                            for (u32 e = 0; e < pack_count(bound) && resolved; ++e) {
                                const TArg x = s->targs.data[pack_first(bound) + e];
                                resolved = x.kind == ArgKind::Type && x.type != 0 && !is_unresolved(s, x.type);
                            }
                            if (resolved && (pack_count(bound) != pack_count(ga) ||
                                             !args_equal(s, s->targs.data + pack_first(bound), pack_count(bound), s->targs.data + pack_first(ga), pack_count(ga)))) {
                                return 0;
                            }
                        }
                        continue;
                    }
                    if (wa.kind != ArgKind::Type || ga.kind != ArgKind::Type || wa.type == 0 || ga.type == 0 || is_unresolved(s, ga.type)) continue;
                    QualType written_arg = canonical(s, wa.type);
                    const Type named = type_of(s, written_arg);
                    QualType known = 0;
                    if (named.kind == TypeKind::Param && qt_quals(written_arg) == 0) {
                        int slot = slot_of(&d, named.a);
                        if (slot >= 0 && d.slots[slot].kind == ArgKind::Type && d.slots[slot].type != 0 && !is_unresolved(s, d.slots[slot].type)) known = d.slots[slot].type;
                    } else if (!is_unresolved(s, written_arg)) {
                        known = written_arg;
                    }
                    if (known != 0 && canonical(s, known) != canonical(s, ga.type)) return 0;
                }
            }
        }
        {
            // A reference to a less qualified type than the argument's, "TArray<T, A>&&" given a
            // const TArray: deduction fails, if it would succeed but for the qualifiers.
            const Type rt = canonical_type(s, param);
            QualType referred = rt.kind == TypeKind::LValueRef || rt.kind == TypeKind::RValueRef ? canonical(s, rt.a) : 0;
            u32 extra = referred != 0 ? qt_quals(canonical(s, actual.type)) & ~qt_quals(referred) & (kQualConst | kQualVolatile) : 0;
            bool forwarding = rt.kind == TypeKind::RValueRef && type_of(s, referred).kind == TypeKind::Param;
            if (extra != 0 && !forwarding) {
                Expr plain = actual;
                plain.type = canonical(s, actual.type) & ~extra;
                if (deduce_from_argument(&d, param, plain)) return 0;
            }
        }
        // Not matched. A parameter whose template arguments are all written takes no part in
        // deduction: the argument is converted to it, which is checked once the function's type
        // is made. Otherwise the match may fail by a rule not followed here, so the template
        // is not ruled out.
        // (But a class template's specialization is never deduced from what is not an object
        // of a class: "const TNotNull<U>&" given a pointer does not take the call.)
        {
            QualType wanted = canonical(s, param);
            const Type wt = type_of(s, wanted);
            if (wt.kind == TypeKind::LValueRef || wt.kind == TypeKind::RValueRef) wanted = canonical(s, wt.a);
            TypeKind wanted_kind = type_of(s, wanted).kind;
            TypeKind given_kind = canonical_type(s, actual.type).kind;
            if (wanted_kind == TypeKind::Record && given_kind != TypeKind::Record) return 0;
            // (Nor is a pointer or a pointer to a member deduced from what is neither: "W<int, T>*" given an "int B::*".)
            if ((wanted_kind == TypeKind::Pointer || wanted_kind == TypeKind::MemberPointer) && written_count == 0 && names_undeduced(&d, param, 0)) {
                const bool points = given_kind == wanted_kind || (wanted_kind == TypeKind::Pointer && (given_kind == TypeKind::Array || given_kind == TypeKind::Function));
                const bool taken_elsewhere = given_kind == TypeKind::Record || given_kind == TypeKind::Closure || given_kind == TypeKind::LValueRef || given_kind == TypeKind::RValueRef;
                if (!points && !taken_elsewhere && actual.type != 0 && !is_unresolved(s, actual.type)) return 0;
                // (Nor a pointer to a pointer, to a member pointer, to an array or to a function from a pointer to
                // another kind of thing: "U**" or "T C::**" given an "int (*)[3]".)
                if (given_kind == wanted_kind) {
                    const TypeKind inner_wanted = canonical_type(s, type_of(s, wanted).a).kind;
                    const TypeKind inner_given = canonical_type(s, canonical_type(s, actual.type).a).kind;
                    const bool compound = inner_wanted == TypeKind::Pointer || inner_wanted == TypeKind::MemberPointer || inner_wanted == TypeKind::Array ||
                                          inner_wanted == TypeKind::Function;
                    const bool concrete = inner_given == TypeKind::Builtin || inner_given == TypeKind::Enum || inner_given == TypeKind::Record ||
                                          inner_given == TypeKind::Pointer || inner_given == TypeKind::MemberPointer || inner_given == TypeKind::Array ||
                                          inner_given == TypeKind::Function;
                    if (compound && concrete && inner_wanted != inner_given) return 0;
                }
                // (Or a pointer to a function from one to a function that is certainly another: "W<U, U> (*)(T)" given an
                // "int (*)(char)".)
                if (wanted_kind == TypeKind::Pointer && given_kind == TypeKind::Pointer && canonical_type(s, type_of(s, wanted).a).kind == TypeKind::Function &&
                    canonical_type(s, canonical_type(s, actual.type).a).kind == TypeKind::Function && certainly_differs(s, type_of(s, wanted).a, canonical_type(s, actual.type).a, 0)) {
                    return 0;
                }
                // (Or what points to a class from a pointer to what is none: "W<int, T>*" given an "int**".)
                if (wanted_kind == TypeKind::Pointer && (given_kind == TypeKind::Pointer || given_kind == TypeKind::Array) && type_of(s, canonical(s, type_of(s, wanted).a)).kind == TypeKind::Record) {
                    const TypeKind to = canonical_type(s, canonical_type(s, actual.type).a).kind;
                    if (to == TypeKind::Builtin || to == TypeKind::Enum || to == TypeKind::Pointer || to == TypeKind::MemberPointer || to == TypeKind::Array || to == TypeKind::Function) return 0;
                }
            }
            // (A function, or a pointer to one or to a member that is one, from one that takes another number of parameters: "R (*)()"
            // given "int f(int*)". Neither with a pack, nor variadic.)
            {
                const Type given = canonical_type(s, actual.type);
                const bool points = wanted_kind == TypeKind::Pointer || wanted_kind == TypeKind::MemberPointer;
                const Type to = points ? canonical_type(s, type_of(s, wanted).a) : type_of(s, wanted);
                const Type from = given.kind == TypeKind::Pointer || given.kind == TypeKind::MemberPointer ? canonical_type(s, given.a) : given;
                if (to.kind == TypeKind::Function && from.kind == TypeKind::Function && to.c != from.c && !((to.flags | from.flags) & (kTypeVariadic | kTypeNoProto))) {
                    bool pack = false;
                    for (u32 k = 0; k < to.c && !pack; ++k) pack = type_of(s, canonical(s, s->type_lists.data[to.b + k])).kind == TypeKind::PackExpansion;
                    if (!pack) return 0;
                }
            }
            // (A pointer to a function of one calling convention from a function of another:
            // "R (__vectorcall *)(A...)" given a function that is not __vectorcall, or the other way.)
            if (wanted_kind == TypeKind::Pointer && (given_kind == TypeKind::Function || given_kind == TypeKind::Pointer)) {
                const Type pointee = canonical_type(s, type_of(s, wanted).a);
                const Type given = canonical_type(s, args[i].type);
                const Type function = given.kind == TypeKind::Pointer ? canonical_type(s, given.a) : given;
                if (pointee.kind == TypeKind::Function && function.kind == TypeKind::Function && ((pointee.flags ^ function.flags) & kTypeVectorcall)) return 0;
            }
            // (Nor a pointer to a member of a type written out from one to a member of another:
            // "FText C::*" given an "FString FColumn::*".)
            if (wanted_kind == TypeKind::MemberPointer && given_kind == TypeKind::MemberPointer) {
                QualType member = type_of(s, wanted).a;
                QualType given_member = canonical_type(s, actual.type).a;
                // (A member's type that names no parameter at all: "int T::*" given a "UObject* C::*".)
                if (member != 0 && given_member != 0 && !is_unresolved(s, member) &&
                    canonical_type(s, member).kind != TypeKind::Function && (canonical(s, member) & ~kQualMask) != (canonical(s, given_member) & ~kQualMask)) {
                    return 0;
                }
                // (Nor one written out down to something the given member's type is not:
                // "TArray<R> T::*" given a "UObject* C::*".)
                if (member != 0 && given_member != 0 && is_unresolved(s, member) && certainly_differs(s, member, given_member, 0)) return 0;
                // (Nor a member function of another type, "R (C::*)() const" given an "int
                // (C::*)(int) const": no conversion makes one of the other.)
                if (member != 0 && given_member != 0 && canonical_type(s, member).kind == TypeKind::Function && certainly_differs(s, member, given_member, 0)) return 0;
            }
            // (Nor an array's element and bound from what is not an array: "T (&)[N]" given an object.)
            if ((wanted_kind == TypeKind::Array || wanted_kind == TypeKind::DependentArray) && given_kind != TypeKind::Array) return 0;
            // (Nor from an array of elements of another type than the one written, "const
            // char8_t (&)[N]" given a "const char[5]".)
            if ((wanted_kind == TypeKind::Array || wanted_kind == TypeKind::DependentArray) && given_kind == TypeKind::Array) {
                QualType element = canonical(s, type_of(s, wanted).a);
                QualType given_element = canonical(s, canonical_type(s, actual.type).a);
                if (element != 0 && given_element != 0 && !is_unresolved(s, element) && !is_unresolved(s, given_element) &&
                    (element & ~kQualMask) != (given_element & ~kQualMask)) {
                    return 0;
                }
                // (Or of a bound another argument fixed to another one: "T (&)[N], T (&)[N]" given a
                // "char[3]" and a "char[4]".)
                const Type wanted_array = type_of(s, wanted);
                const Type given_array = canonical_type(s, actual.type);
                if (wanted_array.kind == TypeKind::DependentArray && wanted_array.b != 0 && !(given_array.flags & kTypeIncomplete)) {
                    int bound_slot = slot_of(&d, wanted_array.b);
                    if (bound_slot >= 0 && d.slots[bound_slot].kind == ArgKind::Value && d.slots[bound_slot].value != given_array.b) return 0;
                }
                // (Or of a bare parameter another argument fixed to something else: "_Elem (&)[N]"
                // of a stream of char and an unsigned char array.)
                const Type named_element = element != 0 ? type_of(s, element) : Type{};
                int element_slot = named_element.kind == TypeKind::Param ? slot_of(&d, named_element.a) : -1;
                if (element_slot >= 0 && given_element != 0 && !is_unresolved(s, given_element) && d.slots[element_slot].kind == ArgKind::Type &&
                    d.slots[element_slot].type != 0 && !is_unresolved(s, d.slots[element_slot].type) &&
                    (canonical(s, d.slots[element_slot].type) & ~kQualMask) != (given_element & ~kQualMask)) {
                    return 0;
                }
            }
            // (Nor from an object of a class that neither is a specialization of that
            // template nor has one among its bases: "TTuple<Others...>&&" given a
            // TPairInitializer.)
            // (The same of what pointers point to: "const TPlane<T>*" given a "const TVector4<float>*",
            // or a "const float*".)
            QualType wanted_class = wanted;
            Type given = canonical_type(s, actual.type);
            // (An array given to a pointer by value is a pointer to its first element: "const TQuat<T>*"
            // given a "double[4]".)
            bool by_value = wt.kind != TypeKind::LValueRef && wt.kind != TypeKind::RValueRef;
            if (by_value && wanted_kind == TypeKind::Pointer && given_kind == TypeKind::Array) {
                given = canonical_type(s, type_pointer(s, given.a));
                given_kind = TypeKind::Pointer;
            }
            if (wanted_kind == TypeKind::Pointer && given_kind == TypeKind::Pointer) {
                wanted_class = canonical(s, type_of(s, wanted).a);
                // (Not what points to more qualified than what the parameter points to, which a
                // conversion would drop: "const A<T>*" given a "volatile A<int>*", beside the
                // "const volatile A<T>*" that takes it. A bare "const T*" takes any: T is made
                // to hold the rest.)
                if (type_of(s, wanted_class).kind != TypeKind::Param && type_of(s, wanted_class).kind != TypeKind::Unresolved &&
                    (qt_quals(canonical(s, given.a)) & ~qt_quals(wanted_class) & (kQualConst | kQualVolatile)) != 0) {
                    return 0;
                }
                given = canonical_type(s, given.a);
                bool to_specialization = type_of(s, wanted_class).kind == TypeKind::Record && type_of(s, wanted_class).d != 0 &&
                                         s->insts.data[type_of(s, wanted_class).d].tmpl != 0;
                // (Or a pointer to an array, a function or a vector: "const volatile TArray<E, A>*"
                // given a "const char (*)[6]", "const TQuat<T>*" given a "VectorRegister4Float*".)
                if (to_specialization && (given.kind == TypeKind::Builtin || given.kind == TypeKind::Enum || given.kind == TypeKind::Pointer ||
                                          given.kind == TypeKind::Array || given.kind == TypeKind::Function || given.kind == TypeKind::Vector)) {
                    return 0;
                }
                // (Nor a pointer to a pointer from a pointer to what is not a pointer: "T**"
                // given an "int*".)
                bool to_pointer = type_of(s, wanted_class).kind == TypeKind::Pointer;
                if (to_pointer && (given.kind == TypeKind::Builtin || given.kind == TypeKind::Enum || given.kind == TypeKind::Record || given.kind == TypeKind::Vector)) return 0;
            }
            if (type_of(s, wanted_class).kind == TypeKind::Record && given.kind == TypeKind::Record && type_of(s, wanted_class).d != 0 &&
                s->insts.data[type_of(s, wanted_class).d].tmpl != 0) {
                if (class_certainly_unrelated(s, wanted_class & ~kQualMask, type_record(s, given.a, given.d), true)) return 0;
            }
            // (Nor, for an object of that very template, where an argument of the specialization
            // is written as what the object's certainly is not: "TArray<T*, A>&" given a
            // TArray<FVector>.)
            if (type_of(s, wanted_class).kind == TypeKind::Record && given.kind == TypeKind::Record && type_of(s, wanted_class).d != 0 && given.d != 0 &&
                s->insts.data[type_of(s, wanted_class).d].tmpl != 0 && s->insts.data[given.d].tmpl == s->insts.data[type_of(s, wanted_class).d].tmpl) {
                QualType given_class = canonical(s, actual.type) & ~kQualMask;
                if (wanted_kind == TypeKind::Pointer && given_kind == TypeKind::Pointer) given_class = canonical(s, canonical_type(s, actual.type).a) & ~kQualMask;
                if (certainly_differs(s, wanted_class, given_class, 0)) return 0;
            }
            // (Nor is what a pointer points to deduced from an object or a number: "const C*"
            // given a string view.)
            // (A null pointer is any pointer: "f<int>(nullptr)".)
            bool null = actual.is_null || (given_kind == TypeKind::Builtin && canonical_type(s, actual.type).builtin == Builtin::NullPtr);
            if (wanted_kind == TypeKind::Pointer && !null && (given_kind == TypeKind::Record || given_kind == TypeKind::Enum || given_kind == TypeKind::Builtin)) return 0;
        }
        if (written_count == 0 || type_is_told(s, param, 0)) return is_unresolved(s, actual.type) ? -1 : 0;
    }
    if (late_pattern != 0) {
        // (With the elements that arguments say nothing of, which the other parameters have said by now. Said by none, the pack is empty or
        // lacks one: no call, as for another number of them.)
        const Type at = type_of(s, late_pattern);
        if (late_prefix.kind == ArgKind::Pack) {
            const TArg said = d.slots[late_slot];
            const u32 n = pack_count(late_prefix);
            if (said.kind != ArgKind::Pack || pack_count(said) != late_count ||
                !args_equal(s, s->targs.data + pack_first(said), n, s->targs.data + pack_first(late_prefix), n))
                return 0;
        }
        if (at.kind != TypeKind::Unresolved) {
            bool marks[kMaxParams] = {};
            mark_packs_arg(&d, type_arg(late_pattern), marks, 0);
            for (u32 k = 0; k < d.count; ++k) {
                if (!marks[k] || !(p->decls.data[d.params[k]].flags & kDeclPack)) continue;
                if (d.slots[k].kind != ArgKind::Pack || pack_count(d.slots[k]) != late_count) return 0;
            }
            Temp temp = temp_begin(&s->scratch);
            TArg* late = push_array<TArg>(&s->scratch, late_count);
            for (u32 k = 0; k < late_count; ++k) late[k] = s->targs.data[late_first + k];
            const bool matched = deduce_expansion(&d, type_arg(late_pattern), late, late_count);
            temp_end(temp);
            if (!matched) return at.kind == TypeKind::Param ? 0 : -1;
        }
    }
    // A parameter nothing was deduced for takes its default argument; one that has none
    // cannot be deduced, and the template does not take the call.
    if (int filled = deduce_defaults(s, &d, tmpl, parent); filled != 1) {
        // (Not where a parameter is of a type that is not worked out, "__simd_vector<T, N>" of a
        // vector-extension alias: the argument may well deduce what is left.)
        if (filled == 0) {
            for (u32 i = 0; i < argc && i < ft.c; ++i) {
                const Expr& actual = args[skipped != 0 && i >= pack_at ? i + skipped : i];
                if (is_unresolved(s, s->type_lists.data[ft.b + i]) && actual.type != 0 && !is_unresolved(s, actual.type) &&
                    canonical_type(s, actual.type).kind == TypeKind::Vector) {
                    return -1;
                }
            }
        }
        return filled;
    }
    // (A parameter that names none of the template's, "move(epsilon, Stack)" of a pop_input: refused before the body is looked at for
    // the result, which may need this very call without end, [temp.deduct.call]/10.)
    if (ft.a != 0 && is_unresolved(s, ft.a) && !has_explicit_object_param(s->p, fn)) {
        for (u32 i = 0; i < argc && i < ft.c && ((skipped == 0 && !mid_pack) || i < pack_at); ++i) {
            const QualType param = s->type_lists.data[ft.b + i];
            if (param == 0 || is_unresolved(s, param) || args[i].is_list || args[i].type == 0 || is_unresolved(s, args[i].type)) continue;
            // (A bit-field is chosen for "int&", and the call is ill-formed then: as template_param_rejects has it.)
            if (args[i].bit_width != 0 ? template_param_rejects(s, param, args[i]) : expr_converts(s, args[i], param) == 0) return 0;
        }
    }
    u32 inst = shared_temp_inst(s, tmpl, parent, d.slots, d.count);
    // Its constraints, with the arguments in place: a parameter written with a concept,
    // "template <C T>", then the requires-clauses.
    forget_unmet(s, tmpl);
    for (u32 i = 0; i < d.count; ++i) {
        if (!is_constrained_param(s, d.params[i])) continue;
        int fits = param_constraint_holds(s, d.params[i], d.slots[i], Env{inst, fn});
        if (fits < 0) s->clause_untold = true;
        if (fits == 0) keep_unmet(s, tmpl, parent, fn, 0, i, d.slots, d.count);
        if (fits != 1) return fits;
    }
    u32 clause = leading_requires(s, fn);
    int holds = clause_holds(s, clause, Env{inst, fn});
    if (holds == 1) {
        clause = trailing_requires(s, fn);
        holds = clause_holds(s, clause, Env{inst, fn});
    }
    s->clause_untold = holds < 0;
    if (holds == 0) keep_unmet_clause(s, clause, tmpl, parent, fn, d.slots, d.count);
    if (holds != 1) return holds;
    // (Before an "auto" return type is worked out, which looks into the body: clang does not where an argument cannot be
    // converted, "move(epsilon, T)" given a pop_input, whose body would call what called it, without end.)
    if (class_argument_refused(s, fn, ft, args, argc)) return 0;
    QualType made = decl_type(s, fn, inst);
    if (made == 0) return -1;
    if (!is_unresolved(s, made) && !s->p->lang_c && empty_array_made(s, templated_type(s, tmpl, parent), made, 0)) return 0;
    if (const Type mt = canonical_type(s, made); mt.kind == TypeKind::Function && mt.a != 0 && !is_unresolved(s, mt.a)) {
        // (No function returns an array or a function, "T f()" with a T that is one.)
        const TypeKind returned = canonical_type(s, mt.a).kind;
        if (returned == TypeKind::Array || returned == TypeKind::Function) return 0;
    }
    if (is_unresolved(s, made)) {
        // (A result the body says, "decltype(auto)", which is not worked out, where the
        // parameters are: the instance takes the call, and is chosen or not by them.)
        const Type mt = type_of(s, type_of(s, made).canonical);
        // (A member function too: which of its overloads by "this" takes the object is told by
        // the qualifiers its type keeps, "decltype(auto) ApplyAfter(...) volatile&" beside
        // the "&" one.)
        bool params_known = mt.kind == TypeKind::Function && mt.a != 0 && is_unresolved(s, mt.a) && unresolved_why(s, mt.a) != Why::Substitution;
        // (Nor where its type as written is not a function's, "-> decltype(...)": it would not
        // be ordered against the others.)
        QualType as_written = params_known ? decl_type_written(s, fn) : 0;
        if (as_written == 0 || type_of(s, type_of(s, as_written).canonical).kind != TypeKind::Function) params_known = false;
        for (u32 i = 0; params_known && i < mt.c; ++i) params_known = !is_unresolved(s, s->type_lists.data[mt.b + i]);
        // (A parameter no type can be made for rules it out whatever its result is: "auto size(R&& r,
        // enable_if_t<...>* = nullptr)", whose "auto" is not worked out for that very reason.)
        for (u32 i = 0; !params_known && mt.kind == TypeKind::Function && i < mt.c; ++i) {
            if (unresolved_why(s, s->type_lists.data[mt.b + i]) == Why::Substitution) return 0;
        }
        if (!params_known) return unresolved_why(s, made) == Why::Substitution ? 0 : -1;
    }
    // (From one value alone: "C(W... w)" takes a C and an int as any other two.)
    if (argc == 1 && copies_by_value(s, fn, parent, made)) return 0;
    *inst_out = inst;
    return 1;
}

int deduce_conversion(Sema* s, u32 tmpl, u32 parent, QualType to, u32* inst_out, QualType object) {
    const Parser* p = s->p;
    u32 fn = p->decls.data[tmpl].target;
    if (p->decls.data[tmpl].kind != DeclKind::FunctionTemplate || fn == 0) return -1;
    // (Not the first conversion template of the class, which template_key stands for all by their
    // one name: "template <class L, enable_if_t<...>> operator L()" beside "template <class T,
    // enable_if_t<...>> operator T()" are two templates, with their own parameters.)
    QualType pattern = conversion_target(s, fn, parent);
    if (pattern == 0) return -1;
    Deduction d = {};
    deduction_begin(s, &d, tmpl);
    if (d.count == 0 || d.count >= kMaxParams) return -1;
    Expr wanted = {};
    // (Of a reference, what it refers to: with its qualifiers where the function returns a reference to a parameter of the template,
    // "operator T&()" for a "const int&" is one that returns a "const int&".)
    const Type refers = canonical_type(s, to);
    const bool reference = refers.kind == TypeKind::LValueRef || refers.kind == TypeKind::RValueRef;
    if (reference) to = refers.a;
    wanted.type = canonical(s, to) & ~kQualMask;
    wanted.category = kPrvalue;
    if (canonical_type(s, wanted.type).kind != TypeKind::Record) {
        // Not a class that is wanted. A function written to convert to a class, or to a
        // pointer where no pointer is wanted, does not give it, whatever is deduced.
        QualType plain = pattern;
        Type written = canonical_type(s, pattern);
        if (written.kind == TypeKind::LValueRef || written.kind == TypeKind::RValueRef) {
            plain = written.a;
            written = canonical_type(s, plain);
        }
        TypeKind wanted_kind = canonical_type(s, wanted.type).kind;
        if (written.kind == TypeKind::Record) return 0;
        if (written.kind == TypeKind::Pointer && wanted_kind != TypeKind::Pointer && !(wanted_kind == TypeKind::Builtin && canonical_type(s, wanted.type).builtin == Builtin::Bool)) return 0;
        // ("template <class T> operator T()" to a number, a pointer or a vector, "__m128i": T is that type.)
        if (wanted_kind != TypeKind::Builtin && wanted_kind != TypeKind::Enum && wanted_kind != TypeKind::Pointer &&
            wanted_kind != TypeKind::MemberPointer && wanted_kind != TypeKind::Vector && wanted_kind != TypeKind::Function &&
            wanted_kind != TypeKind::Closure && wanted_kind != TypeKind::Array) {
            return -1;
        }
        // ("template <class = void> operator bool()" to bool: the type it is written to give,
        // with what is not deduced from it taken from the defaults.)
        // (Not one that names the template's parameters, "operator T*()": deduced below.)
        // (Another type than the one wanted is not deduced from it, "template <bool = true> operator bool()" to
        // a long, [temp.deduct.conv]/4: a pointer may differ in its qualifiers.)
        if (written.kind != TypeKind::Param && !is_unresolved(s, plain) && (canonical(s, plain) & ~kQualMask) != wanted.type) {
            return written.kind == TypeKind::Pointer || wanted_kind == TypeKind::Pointer ? -1 : 0;
        }
    }
    // ([temp.deduct.conv]: where the function type's return is a reference the type referred to is
    // used, and a cv-qualified one is deduced without them, "operator T&()", "operator T* const()".)
    QualType deduced_from = pattern;
    if (canonical_type(s, wanted.type).kind != TypeKind::Record) {
        const Type pc = canonical_type(s, deduced_from);
        if (pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef) deduced_from = pc.a;
        deduced_from = canonical(s, deduced_from) & ~kQualMask;
        // (CWG 976: where no reference is wanted, an array or a function referred to is the pointer it becomes, "operator T(&)[]()"
        // for an "int*".)
        const Type dc = canonical_type(s, deduced_from);
        if (!reference && canonical_type(s, wanted.type).kind == TypeKind::Pointer && (dc.kind == TypeKind::Array || dc.kind == TypeKind::Function)) deduced_from = type_pointer(s, dc.kind == TypeKind::Array ? dc.a : deduced_from);
    }
    // (A reference to a function is wanted: as an argument the function is its address, and so is what the template gives.)
    if (canonical_type(s, wanted.type).kind == TypeKind::Function && canonical_type(s, deduced_from).kind == TypeKind::Function) deduced_from = type_pointer(s, deduced_from);
    // (To an array it is an array as it is, not the pointer an argument becomes.)
    const bool to_array = canonical_type(s, wanted.type).kind == TypeKind::Array;
    if (to_array ? !deduce_type(&d, deduced_from, wanted.type, 0) : !deduce_from_argument(&d, deduced_from, wanted)) return 0;
    if (const Type pc = canonical_type(s, pattern); reference && (pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef)) {
        const QualType referred = canonical(s, pc.a);
        const Type named = type_of(s, referred);
        const int slot = named.kind == TypeKind::Param ? slot_of(&d, named.a) : -1;
        if (slot >= 0 && d.slots[slot].kind == ArgKind::Type) d.slots[slot].type = canonical(s, d.slots[slot].type) | (qt_quals(canonical(s, to)) & ~qt_quals(referred));
    }
    if (has_explicit_object_param(p, fn)) {
        // ("template <class S> operator int(this S&& s)": S by the object, the class's own named one where it is not told.)
        const QualType declared = type_to_deduce(s, tmpl, fn, parent);
        const Type ft = declared != 0 ? canonical_type(s, declared) : Type{};
        if (ft.kind != TypeKind::Function || ft.c == 0) return -1;
        const QualType self = s->type_lists.data[ft.b];
        if (object == 0) object = type_record(s, tag_key(s, p->scopes.data[p->decls.data[tmpl].scope].owner), parent);
        const Type oc = canonical_type(s, object);
        const bool refers_to_it = oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef;
        Expr given = {};
        given.type = refers_to_it ? oc.a : object;
        given.category = oc.kind == TypeKind::RValueRef ? kXvalue : kLvalue;
        if (is_unresolved(s, self) && !deduce_from_argument(&d, self, given)) return 0;
    }
    // (A parameter only a non-deduced context names, "TArray<typename T::Type>&": its default.)
    if (int filled = deduce_defaults(s, &d, tmpl, parent); filled != 1) return filled;
    u32 inst = shared_temp_inst(s, tmpl, parent, d.slots, d.count);
    for (u32 i = 0; i < d.count; ++i) {
        if (!is_constrained_param(s, d.params[i])) continue;
        int fits = param_constraint_holds(s, d.params[i], d.slots[i], Env{inst, fn});
        if (fits != 1) return fits;
    }
    int holds = clause_holds(s, leading_requires(s, fn), Env{inst, fn});
    if (holds == 1) holds = clause_holds(s, trailing_requires(s, fn), Env{inst, fn});
    if (holds != 1) return holds;
    QualType made = conversion_target(s, fn, inst);
    // (None is made of an array of functions, "T (&)[]" with a T that is one.)
    if (made == 0 || is_unresolved(s, made)) return made != 0 && unresolved_why(s, made) == Why::Substitution ? 0 : -1;
    // (No function returns an object of an abstract class: that is deduced for none.)
    if (canonical_type(s, made).kind == TypeKind::Record && class_is_abstract(s, canonical(s, made) & ~kQualMask)) return 0;
    // What it gives, a reference to it or not: the class wanted, or (not followed) one derived
    // from it.
    const Type mt = canonical_type(s, made);
    QualType gives = canonical(s, mt.kind == TypeKind::LValueRef || mt.kind == TypeKind::RValueRef ? mt.a : made) & ~kQualMask;
    if (const Type gc = canonical_type(s, gives); !reference && (gc.kind == TypeKind::Array || gc.kind == TypeKind::Function) && canonical_type(s, wanted.type).kind == TypeKind::Pointer) {
        gives = canonical(s, type_pointer(s, gc.kind == TypeKind::Array ? gc.a : gives)) & ~kQualMask;
    }
    if (gives != wanted.type) {
        const Type gc = type_of(s, gives);
        const Type wc = type_of(s, wanted.type);
        bool derived = false;
        Why base_why = Why::None;
        if (gc.kind != TypeKind::Record) return 0;
        if (!is_base_of(s, Entity{wc.a, wc.d}, Entity{gc.a, gc.d}, &derived, &base_why, 0) || derived) return -1;
        return 0;
    }
    *inst_out = inst;
    return 1;
}

// The instance of conversion function `fn`, `inst` as it is chosen for any object of its class, that `object` (its type, or a reference to
// it that tells its category) is given to: another where the function is a template that deduces its object, "operator int(this S&& s)".
u32 conversion_for_object(Sema* s, u32 fn, u32 inst, QualType object) {
    const Parser* p = s->p;
    if (inst == 0 || !(p->decls.data[fn].flags & kDeclTemplated) || !has_explicit_object_param(p, fn)) return inst;
    const Inst& in = s->insts.data[inst];
    if (p->decls.data[in.tmpl].kind != DeclKind::FunctionTemplate || p->decls.data[in.tmpl].target != fn) return inst;
    const QualType gives = conversion_target(s, fn, inst);
    u32 made = 0;
    return gives != 0 && deduce_conversion(s, in.tmpl, in.parent, gives, &made, object) == 1 ? made : inst;
}

// ---- the tables -----------------------------------------------------------------------------

u32 template_key(Sema* s, u32 decl) {
    if (u32 known = s->key_of.data[decl]) return known;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    u32 key = decl;
    if (d.name != 0 && !(d.flags & kDeclHidden)) {
        const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
        u32 steps = 0;
        for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& one = p->decls.data[x];
            if (one.kind == d.kind && one.scope == d.scope && !(one.flags & kDeclHidden)) key = x;
        }
    }
    s->key_of.data[decl] = key;
    return key;
}

// Whether what two function templates return is one type, or written alike where a type is not told: "enable_if_t<A<T>, int> f()" and
// "enable_if_t<!A<T>, int> f()" are two, though function_template_again does not say so.
static bool results_alike(Sema* s, u32 a, u32 b) {
    const u32 fns[2] = {s->p->decls.data[a].target, s->p->decls.data[b].target};
    Deduction params[2] = {};
    deduction_begin(s, &params[0], a);
    deduction_begin(s, &params[1], b);
    u32 first[2] = {};
    u32 end[2] = {};
    u32 told = 0;
    for (u32 i = 0; i < 2; ++i) {
        const QualType type = decl_type_written(s, fns[i]);
        const Type ft = type != 0 ? type_of(s, type_of(s, type).canonical) : Type{};
        const DeclSyntax* sx = syntax_or_null(s, fns[i]);
        if (ft.kind != TypeKind::Function || sx == nullptr) return false;
        told += type_is_told(s, canonical(s, ft.a), 0) ? 1 : 0;
        first[i] = sx->spec_first;
        end[i] = sx->spec_end;
        for (; first[i] < end[i]; ++first[i]) {
            const Kw word = tok_at(s, first[i]).kind == Tok::Identifier ? kw_at(s, first[i]) : Kw::auto_;
            if (word != Kw::static_ && word != Kw::inline_ && word != Kw::constexpr_ && word != Kw::friend_ && word != Kw::extern_ &&
                word != Kw::forceinline)
                break;
        }
    }
    // (Told of both: function_template_again has compared them.)
    return told == 2 || (told == 0 && clauses_alike(s, first[0], end[0], params[0], first[1], end[1], params[1]));
}

u32 newest_declaration(Sema* s, u32 tmpl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[tmpl];
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && x != tmpl && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
        if (p->decls.data[x].kind == d.kind && p->decls.data[x].scope == d.scope && p->decls.data[x].target != 0 &&
            function_template_again(s, x, tmpl) && results_alike(s, x, tmpl))
            return x;
    }
    return tmpl;
}

u32 template_of_class(Sema* s, u32 class_decl) {
    const Parser* p = s->p;
    u32 decl = class_decl;
    for (u32 steps = 0; decl != 0 && steps < 16; ++steps) {
        const Decl& d = p->decls.data[decl];
        if (d.kind == DeclKind::ClassTemplate) return template_key(s, decl);
        if (d.kind != DeclKind::Class) return 0;
        if ((d.flags & kDeclHidden) || (d.flags & kDeclSpecialization)) {
            decl = d.target;
        } else if (d.flags & kDeclTemplated) {
            decl = d.parent;
        } else {
            return 0;
        }
    }
    return 0;
}

u32 template_params(const Sema* s, u32 decl, u32* out, u32 cap) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    bool is_template = d.kind == DeclKind::ClassTemplate || d.kind == DeclKind::AliasTemplate || d.kind == DeclKind::VarTemplate ||
                       d.kind == DeclKind::FunctionTemplate;
    u32 count = 0;
    for (u32 c = d.first_child; c != 0 && count < cap; c = p->decls.data[c].next) {
        const Decl& child = p->decls.data[c];
        if (!is_template_param(child.kind)) continue;
        if (!is_template) {
            // A specialization also holds the parameters written for the classes around it.
            const Scope& scope = p->scopes.data[child.scope];
            if (scope.owner != decl || scope.reserved != 0) continue;
        }
        out[count++] = c;
    }
    return count;
}

void templates_begin(Sema* s) {
    const Parser* p = s->p;
    u32 count = p->decls.count;
    s->key_of.init_zero(&s->arena, count);
    s->link.init_zero(&s->arena, count);
    s->param_pos.init_zero(&s->arena, count);
    s->templates.init(&s->arena, 1 << 10);
    TemplateInfo none = {};
    s->templates.push(none);
    s->template_index.init(&s->arena, 1 << 10);

    Temp temp = temp_begin(&s->scratch);
    HashMap<u32, u32> counts = {};
    counts.init(&s->scratch, 1 << 12);
    for (u32 decl = 1; decl < count; ++decl) {
        const Decl& d = p->decls.data[decl];
        switch (d.kind) {
            case DeclKind::TemplateTypeParam:
            case DeclKind::TemplateValueParam:
            case DeclKind::TemplateTemplateParam: {
                u32* seen = counts.find_or_add(d.scope, 0);
                s->param_pos.data[decl] = ++*seen;
                break;
            }
            case DeclKind::ClassTemplate:
            case DeclKind::AliasTemplate:
            case DeclKind::VarTemplate: {
                if (d.flags & kDeclHidden) break;
                TemplateInfo* ti = info_for(s, template_key(s, decl));
                s->link.data[decl] = ti->first_decl;
                ti->first_decl = decl;
                bool defines = d.kind == DeclKind::AliasTemplate;
                if (d.target != 0 && d.kind == DeclKind::ClassTemplate) defines = (p->decls.data[d.target].flags & kDeclDefinition) != 0;
                if (d.target != 0 && d.kind == DeclKind::VarTemplate) {
                    const Decl& var = p->decls.data[d.target];
                    defines = var.init != 0;
                    // (Or with no initializer, outside a class and not extern: "template <uint32 I>
                    // inline constexpr TGetElementByIndex<I> GetElementByIndex;".)
                    const DeclSyntax* sx = !defines && p->scopes.data[var.scope].kind != ScopeKind::Class ? syntax_or_null(s, d.target) : nullptr;
                    defines = defines || sx != nullptr;
                    for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end && defines; ++tok) defines = kw_at(s, tok) != Kw::extern_;
                }
                if (defines && ti->definition == 0) ti->definition = decl;
                break;
            }
            case DeclKind::Class: {
                if (!(d.flags & kDeclSpecialization) || d.target == 0 || (d.flags & kDeclHidden)) break;
                u32 key = template_of_class(s, decl);
                if (key == 0) break;
                TemplateInfo* ti = info_for(s, key);
                s->link.data[decl] = ti->first_spec;
                ti->first_spec = decl;
                break;
            }
            case DeclKind::Var: {
                if (d.target == 0 || p->decls.data[d.target].kind != DeclKind::VarTemplate) break;
                TemplateInfo* ti = info_for(s, template_key(s, d.target));
                s->link.data[decl] = ti->first_spec;
                ti->first_spec = decl;
                break;
            }
            default: break;
        }
    }
    temp_end(temp);
}

// ---- bindings -------------------------------------------------------------------------------

// The argument a parameter of a generic lambda has in the instance of its body among `inst` and those around it (`holder`).
static bool find_call_binding(Sema* s, u32 inst, u32 param, TArg* out, u32* holder = nullptr) {
    for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
        const Inst& in = s->insts.data[i];
        for (u32 k = 0; in.call_params != 0 && k < in.bind_count; ++k) {
            if (s->call_params.data[in.call_params - 1 + k] != param) continue;
            *out = s->targs.data[in.first_bind + k];
            if (holder != nullptr) *holder = i;
            return true;
        }
    }
    return false;
}

u32 bind_call_subs(Sema* s, u32 inst) {
    if (s->call_params.count == 0) return 0;
    const u32 before = s->pack_subs.count;
    for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
        const Inst& in = s->insts.data[i];
        for (u32 k = 0; in.call_params != 0 && k < in.bind_count; ++k) {
            PackSub sub = {};
            sub.param = s->call_params.data[in.call_params - 1 + k];
            sub.arg = s->targs.data[in.first_bind + k];
            // (A pack that an expansion being read has at one element stays so.)
            bool at_element = false;
            for (u32 j = 0; j < before && sub.arg.kind == ArgKind::Pack; ++j) at_element = at_element || (s->pack_subs.data[j].param == sub.param && s->pack_subs.data[j].arg.kind != ArgKind::Pack);
            if (!at_element) s->pack_subs.push(sub);
        }
    }
    return s->pack_subs.count - before;
}

bool find_binding(Sema* s, u32 inst, u32 param, TArg* out) {
    // (A class of a generic lambda's body keeps the types of its own call, whatever call is being read.)
    // (Of a pack, the element that an expansion being read is at.)
    const bool of_call = s->call_params.count != 0 && find_call_binding(s, inst, param, out);
    if (of_call && out->kind != ArgKind::Pack) return true;
    for (u32 i = s->pack_subs.count; i-- > 0;) {
        if (s->pack_subs.data[i].param == param && (!of_call || s->pack_subs.data[i].arg.kind != ArgKind::Pack)) {
            *out = s->pack_subs.data[i].arg;
            return true;
        }
    }
    return of_call || find_whole_binding(s, inst, param, out);
}

// The elements that the pack `param` of a lambda's own template parameters is given in the call being made, "[]<int... I>(...) { ... }": bound
// whole below the element that an expansion being stepped binds.
static bool lambda_whole_binding(const Sema* s, u32 param, TArg* out) {
    if (!(s->p->decls.data[param].flags & kDeclPack)) return false;
    for (u32 i = s->pack_subs.count; i-- > 0;) {
        const PackSub& sub = s->pack_subs.data[i];
        if (sub.param != param || sub.arg.kind != ArgKind::Pack) continue;
        *out = sub.arg;
        return true;
    }
    return false;
}

bool find_whole_binding(Sema* s, u32 inst, u32 param, TArg* out) {
    if (inst == 0) return lambda_whole_binding(s, param, out);
    // (Not the element that a class in a lambda of an expansion is made for.)
    if (s->call_params.count != 0 && find_call_binding(s, inst, param, out) && (out->kind == ArgKind::Pack || !(s->p->decls.data[param].flags & kDeclPack))) return true;
    u32 pos = s->param_pos.data[param];
    if (pos == 0) return lambda_whole_binding(s, param, out);  // (a lambda's own "auto... a")
    u32 index = (pos & 0xFFFF) - 1;
    u32 depth = param_depth(s, param);
    for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
        const Inst& in = s->insts.data[i];
        if (in.depth > depth) continue;
        if (in.depth < depth || index >= in.bind_count) break;
        *out = s->targs.data[in.first_bind + index];
        return out->kind != ArgKind::None;
    }
    return lambda_whole_binding(s, param, out);
}

// Whether declaration `decl` is written in a function's body, a member of a class declared
// there too.
static bool in_function_body(const Parser* p, u32 decl) {
    for (u32 sc = p->decls.data[decl].scope, steps = 0; sc > 1 && steps < 64; sc = p->scopes.data[sc].parent, ++steps) {
        ScopeKind kind = p->scopes.data[sc].kind;
        if (kind == ScopeKind::Function || kind == ScopeKind::Block) return true;
        if (kind == ScopeKind::Namespace) return false;
    }
    return false;
}

// A hash of arguments that are alike as args_equal has it: a value's type is not told everywhere.
static u64 hash_call_args(const Sema* s, const TArg* args, u32 count, u64 h) {
    for (u32 i = 0; i < count; ++i) {
        const TArg& a = args[i];
        h = hash_u64(h ^ (u64{static_cast<u8>(a.kind)} << 56));
        h = a.kind == ArgKind::Pack ? hash_call_args(s, s->targs.data + pack_first(a), pack_count(a), h ^ pack_count(a)) : hash_u64(h ^ (a.kind == ArgKind::Type ? a.type : a.value));
    }
    return h;
}

// `arg` with its types as canonical() has them, a pack's too: one call's are the same however they are written.
static TArg canonical_call_arg(Sema* s, TArg arg) {
    if (arg.kind == ArgKind::Type && arg.type != 0) arg.type = canonical(s, arg.type);
    if (arg.kind != ArgKind::Pack) return arg;
    const u32 count = pack_count(arg);
    bool same = true;
    for (u32 i = 0; i < count && same; ++i) {
        const TArg one = s->targs.data[pack_first(arg) + i];
        same = one.kind != ArgKind::Type || one.type == 0 || one.type == canonical(s, one.type);
    }
    if (same) return arg;
    const u32 first = s->targs.count;
    for (u32 i = 0; i < count; ++i) {
        TArg one = s->targs.data[pack_first(arg) + i];
        if (one.kind == ArgKind::Type && one.type != 0) one.type = canonical(s, one.type);
        s->targs.push(one);
    }
    arg.value = (u64{first} << 32) | count;
    return arg;
}

// What the body of a generic lambda declares, `decl`, where the types of one call are known: they are bound by pack_subs
// (bind_auto_subs), or by an instance among `inst` and those around it. The instance of the body for those types, inside `inst`,
// that a class declared there is made in: each call has a class of its own. (Inside that of a lambda around the lambda, if that
// is generic too.) That of the lambda `decl` is
// in where one among them has it. 0 if no such lambda is
// around it, or its call is not known (`*unknown`).
enum : u32 { kMaxCallAround = 8 };

// The instance of the bodies of the lambdas `around` (innermost first) for the calls being typed: see lambda_call_inst.
static u32 lambda_bodies_inst(Sema* s, const u32* around, u32 around_count, u32 inst, bool type, bool* unknown) {
    enum : u32 { kMaxBound = 16 };
    const Parser* p = s->p;
    bool expanding = false;  // some pack is at one element
    for (const PackSub& sub : s->pack_subs) expanding = expanding || ((p->decls.data[sub.param].flags & kDeclPack) && sub.arg.kind != ArgKind::Pack);
    bool generic = false;
    u32 at = inst;
    // (Outermost first: the instance of a lambda's body is inside that of the one around it.)
    while (around_count-- > 0) {
        const Node n = p->nodes.data[around[around_count]];
        u32 params[kMaxBound] = {};
        TArg args[kMaxBound] = {};
        u32 count = 0;
        auto bind = [&](u32 param) {
            generic = true;
            TArg arg = {};
            if (s->call_params.count != 0 && find_call_binding(s, inst, param, &arg, &at)) return true;
            for (u32 i = 0; i < s->pack_subs.count; ++i) {
                // (The whole pack, not the element an expansion is at.)
                const PackSub& sub = s->pack_subs.data[i];
                if (sub.param != param || ((p->decls.data[param].flags & kDeclPack) && sub.arg.kind != ArgKind::Pack)) continue;
                if (count == kMaxBound) return false;
                params[count] = param;
                args[count] = canonical_call_arg(s, sub.arg);
                ++count;
                return true;
            }
            return false;
        };
        // (A pack of the template around it, at the element that is being read or that `inst` was made for.)
        const auto bind_element = [&](u32 param) {
            TArg arg = {};
            if (s->call_params.count != 0 && find_call_binding(s, inst, param, &arg, &at)) return true;
            for (u32 i = s->pack_subs.count; i-- > 0 && count < kMaxBound;) {
                const PackSub& sub = s->pack_subs.data[i];
                if (sub.param != param || sub.arg.kind == ArgKind::Pack || sub.arg.kind == ArgKind::None) continue;
                params[count] = param;
                args[count] = canonical_call_arg(s, sub.arg);
                ++count;
                return true;
            }
            return false;
        };
        bool known = true;
        for (u32 param = n.ref, i = 0; param != 0 && i < n.op && known; param = p->decls.data[param].next, ++i) {
            // (As written where no template is around: "int b" of "[]<class T>(T a, int b)" is no parameter of a type to be bound.)
            const QualType declared = inst == 0 ? decl_type_written(s, param) : decl_type(s, param, inst);
            if (declared == 0 || is_unresolved(s, declared)) known = bind(param);
        }
        u32 own[8] = {};
        const u32 own_count = lambda_template_params(s, around[around_count], own, 8);
        for (u32 i = 0; i < own_count && known; ++i) known = bind(own[i]);
        if (!known) {
            *unknown = type;
            return 0;
        }
        // (A lambda that "pattern..." repeats is another for each element: so is what its body declares, "([&] { struct S { T a; }; }(), ...)".)
        u32 packs[8] = {};
        const u32 pack_count_named = expanding || s->call_params.count != 0 ? lambda_unexpanded_packs(s, around[around_count], packs, 8) : 0;
        for (u32 i = 0; i < pack_count_named; ++i) generic = bind_element(packs[i]) || generic;
        if (count == 0) continue;
        if (!type) return 0;
        u64 key = hash_u64((u64{around[around_count]} << 32) ^ at ^ 0x4c414d4244414341ull);
        for (u32 i = 0; i < count; ++i) key = hash_u64(key ^ params[i]);
        key = hash_call_args(s, args, count, key);
        if (key == ~0ull) key = 0;
        u32* head = s->inst_hash.find(key);
        u32 made = 0;
        for (u32 i = head != nullptr ? *head : 0; i != 0 && made == 0; i = s->insts.data[i].next) {
            const Inst& one = s->insts.data[i];
            if (one.call_params == 0 || one.parent != at || !args_equal(s, s->targs.data + one.first_bind, one.bind_count, args, count)) continue;
            bool same = true;
            for (u32 k = 0; k < count && same; ++k) same = s->call_params.data[one.call_params - 1 + k] == params[k];
            if (same) made = i;
        }
        if (made == 0) {
            made = temp_inst(s, params[0], at, args, count);
            s->insts.data[made].call_params = s->call_params.count + 1;
            s->insts.data[made].next = head != nullptr ? *head : 0;
            for (u32 i = 0; i < count; ++i) s->call_params.push(params[i]);
            s->inst_hash.put(key, made);
        }
        at = made;
    }
    return generic ? at : 0;
}

static u32 lambda_call_inst(Sema* s, u32 decl, u32 inst, bool* unknown, bool make = false) {
    const Parser* p = s->p;
    const DeclKind kind = p->decls.data[decl].kind;
    const bool type = make || kind == DeclKind::Class || kind == DeclKind::Enum || kind == DeclKind::Enumerator;
    if (!type && s->call_params.count == 0) return 0;
    u32 around[kMaxCallAround] = {};
    u32 around_count = 0;
    for (u32 sc = p->decls.data[decl].scope; sc > 1 && p->scopes.data[sc].kind != ScopeKind::Namespace; sc = p->scopes.data[sc].parent) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind != ScopeKind::Function || (scope.reserved != kScopeOfLambda && scope.owner != 0)) continue;
        const u32* lambda = p->lambda_scopes.find(sc);
        if (lambda == nullptr) continue;
        if (around_count == kMaxCallAround) return 0;
        around[around_count++] = *lambda;
    }
    return lambda_bodies_inst(s, around, around_count, inst, type, unknown);
}

u32 lambda_written_inst(Sema* s, u32 lambda, u32 inst) {
    if (s->pack_subs.count == 0 && s->call_params.count == 0) return inst;
    u32 found[kMaxLambdaDepth] = {};
    const u32 count = lambdas_around(s, s->p->nodes.data[lambda].tok, found);
    if (count == 0 || count > kMaxCallAround) return inst;
    u32 around[kMaxCallAround] = {};
    for (u32 i = 0; i < count; ++i) around[i] = found[count - 1 - i];
    bool unknown = false;
    const u32 call = lambda_bodies_inst(s, around, count, inst, true, &unknown);
    return call != 0 && !unknown ? call : inst;
}

u32 lambda_call_instance(Sema* s, u32 decl, u32 inst) {
    bool unknown = false;
    const u32 call = lambda_call_inst(s, decl, inst, &unknown, true);
    return unknown ? 0 : call;
}

u32 owner_inst(Sema* s, u32 decl, u32 inst, bool* outside) {
    const Parser* p = s->p;
    *outside = false;
    // (Most are of a namespace, or of a class in one, so in no lambda. What is no type has an instance only where one was made.)
    const DeclKind kind = p->decls.data[decl].kind;
    const Scope& around = p->scopes.data[p->decls.data[decl].scope];
    const bool plain = around.kind == ScopeKind::Namespace || (around.kind == ScopeKind::Class && p->scopes.data[around.parent].kind == ScopeKind::Namespace);
    if (!plain && (s->call_params.count != 0 || kind == DeclKind::Class || kind == DeclKind::Enum || kind == DeclKind::Enumerator)) {
        if (const u32 call = lambda_call_inst(s, decl, inst, outside); call != 0 || *outside) return call;
    }
    u32 cls = 0;
    for (u32 sc = p->decls.data[decl].scope; sc > 1; sc = p->scopes.data[sc].parent) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind != ScopeKind::Class || scope.owner == 0) continue;
        if (p->decls.data[scope.owner].flags & (kDeclTemplated | kDeclSpecialization)) {
            cls = scope.owner;
            break;
        }
    }
    // (What a function template's body declares is read in the function's instance.)
    // (So is what a class its body declares has, "struct FStat_X { typedef FStatGroup_Y TGroup; };"
    // of DECLARE_SCOPE_CYCLE_COUNTER.)
    if (cls == 0) return (p->decls.data[decl].flags & kDeclLocal || in_function_body(p, decl)) && inst != 0 && decl_is_dependent(s, decl) ? inst : 0;
    // (What a function's body declares is read in the function's own instance, which for a
    // member template is inside the class's: "using N = decltype(n);" names the body's n.)
    // (So is what the body of a partial specialization's member defined outside it declares:
    // that body is placed among the class template's own, "C<T, void>::f() { enum {...}; }",
    // and its instance's class was made from the partial specialization.)
    // (And a member of a class the body declares, "struct L { R x; };" with R of the member template it is in.)
    if (inst != 0 && ((p->decls.data[decl].flags & kDeclLocal) || (!plain && in_function_body(p, decl)))) {
        u32 lender = scope_lent_by(s, cls);
        u32 primary = lender != 0 ? lender : (p->decls.data[cls].flags & kDeclSpecialization) ? 0 : cls;
        for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
            const Inst& in = s->insts.data[i];
            if (in.pattern == cls) return inst;
            if (primary != 0 && in.pattern != 0 && in.tmpl != 0 && p->decls.data[in.tmpl].kind == DeclKind::ClassTemplate &&
                p->decls.data[in.pattern].kind == DeclKind::Class && (p->decls.data[in.pattern].flags & kDeclSpecialization) &&
                tag_key(s, p->decls.data[in.tmpl].target) == tag_key(s, primary)) {
                return inst;
            }
        }
    }
    for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
        if (s->insts.data[i].pattern == cls) return i;
    }
    // (In a member class defined for one instance of a partial specialization, "template <> struct C<int *>::N", which
    // is placed among the template's own: that instance.)
    for (u32 sc = p->decls.data[decl].scope; sc > 1; sc = p->scopes.data[sc].parent) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind != ScopeKind::Class || scope.owner == 0 || scope.owner == cls) continue;
        const Decl& od = p->decls.data[scope.owner];
        if (p->scopes.data[od.scope].kind != ScopeKind::Class || od.parent == p->scopes.data[od.scope].owner) continue;
        for (u32 i = inst; i != 0; i = s->insts.data[i].parent) {
            const Inst& in = s->insts.data[i];
            if (in.tmpl != 0 && p->decls.data[in.tmpl].kind == DeclKind::ClassTemplate && tag_key(s, p->decls.data[in.tmpl].target) == tag_key(s, cls)) return i;
        }
    }
    if (is_explicit_specialization(s, cls)) {
        if (u32 found = specialization_inst(s, cls)) return found;
    }
    *outside = true;
    return 0;
}

u32 specialization_inst(Sema* s, u32 class_decl) {
    if (const u32* known = s->spec_insts.find(class_decl)) return *known;
    s->spec_insts.put(class_decl, 0);
    u32 tmpl = template_of_class(s, class_decl);
    u32 less = s->p->decls.data[class_decl].tok + 1;
    u32 result = 0;
    if (tmpl != 0 && tok_is(s, less, Tok::Less) && skip_template_args(s, less) != 0) {
        bool outside = false;
        u32 parent = owner_inst(s, class_decl, 0, &outside);
        if (!outside) {
            Temp temp = temp_begin(&s->scratch);
            Array<TArg> raw_args = {};
            raw_args.init(&s->scratch, 8);
            Array<TArg> bound = {};
            bound.init(&s->scratch, 8);
            bool raw = false;
            Why why = Why::None;
            if (read_template_args(s, less, Env{parent, class_decl}, &raw_args, &why) &&
                bind_args(s, tmpl, parent, raw_args.data, raw_args.count, &bound, &raw, &why) && !raw &&
                args_why(s, bound.data, bound.count) == Why::None) {
                result = intern_inst(s, tmpl, parent, bound.data, bound.count, 0, raw_args.count);
            }
            temp_end(temp);
        }
    }
    s->spec_insts.put(class_decl, result);
    return result;
}

// Whether two template parameters are values of one type, said in keywords alone: "int N", "bool... B", "const char* P".
static bool one_plain_type(const Sema* s, u32 a, u32 b) {
    const DeclSyntax* x = syntax_or_null(s, a);
    const DeclSyntax* y = syntax_or_null(s, b);
    if (x == nullptr || y == nullptr) return false;
    for (u32 i = x->spec_first, j = y->spec_first;; ++i, ++j) {
        if (i < x->decl_end && i == s->p->decls.data[a].tok && s->p->decls.data[a].name != 0) ++i;
        if (j < y->decl_end && j == s->p->decls.data[b].tok && s->p->decls.data[b].name != 0) ++j;
        if (i >= x->decl_end || j >= y->decl_end) return i >= x->decl_end && j >= y->decl_end;
        const PpToken& m = tok_at(s, i);
        const PpToken& n = tok_at(s, j);
        if (m.kind != n.kind || (m.kind == Tok::Identifier && (m.ident != n.ident || m.reserved == 0))) return false;
        // ("auto" and "decltype(auto)" are the same where both say so; "decltype(x)" of a value is not told.)
        if (kw_at(s, i) == Kw::decltype_ && kw_at(s, i + 2) != Kw::auto_) return false;
        if (m.kind == Tok::Number) return false;
    }
}

bool specializes_nothing(Sema* s, u32 class_decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[class_decl];
    if (d.kind != DeclKind::Class || !(d.flags & kDeclSpecialization) || d.target == 0 || p->decls.data[d.target].kind != DeclKind::ClassTemplate || is_explicit_specialization(s, class_decl)) return false;
    const u32 less = d.tok + 1;
    const u32 end = tok_is(s, less, Tok::Less) ? skip_template_args(s, less) : 0;
    if (end == 0 || leading_requires(s, class_decl) != 0) return false;
    Deduction primary = {};
    deduction_begin(s, &primary, d.target);
    // A pack expansion, "A<T..., U...>", is the last argument and stands for a pack: "template <class> struct A;
    // template <class... T> struct A<T*...>" is not more specialized. (The "<" inside an argument are counted, and one
    // token may close two of them.)
    const bool in_template = (p->scopes.data[p->decls.data[d.target].scope].flags & kScopeTemplated) != 0;  // (told in an instance)
    for (u32 tok = less + 1, index = 0, depth = 0; tok + 1 < end; ++tok) {
        const Tok mark = tok_at(s, tok).kind;
        if (mark == Tok::LParen || mark == Tok::LBrace || mark == Tok::LSquare) {
            tok = skip_group(s, tok, end) - 1;
        } else if (mark == Tok::Less) {
            ++depth;
        } else if (mark == Tok::Greater) {
            depth -= depth != 0;
        } else if (mark == Tok::GreaterGreater) {
            depth = depth >= 2 ? depth - 2 : 0;
        } else if (mark == Tok::Comma && depth == 0) {
            if (tok_is(s, tok - 1, Tok::Ellipsis)) return true;
            ++index;
        } else if (mark == Tok::Ellipsis && depth == 0 && tok + 2 == end && !in_template && index < primary.count && !(p->decls.data[primary.params[index]].flags & kDeclPack)) {
            return true;
        }
    }
    u32 count = 0;
    u32 last = d.target;  // (A parameter declared before the template is one of a template around it.)
    for (u32 tok = less + 1; tok + 1 < end; ++count) {
        const u32 param = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        const DeclKind kind = param != 0 ? p->decls.data[param].kind : DeclKind::None;
        if ((kind != DeclKind::TemplateTypeParam && kind != DeclKind::TemplateValueParam && kind != DeclKind::TemplateTemplateParam) || param <= last || count == primary.count) return false;
        // (A constraint of its own makes it more specialized.)
        if (param_constraint_word(s, param) != 0 || ((p->decls.data[param].flags ^ p->decls.data[primary.params[count]].flags) & kDeclPack)) return false;
        // ("template <auto V> struct A; template <int* V> struct A<V>" takes fewer values.)
        if (kind == DeclKind::TemplateValueParam && !one_plain_type(s, param, primary.params[count])) return false;
        // ("template <template <class...> class TT> struct A; template <template <class> class TT> struct A<TT>" takes fewer templates.)
        if (kind == DeclKind::TemplateTemplateParam && !same_template_params(s, param, primary.params[count])) return false;
        last = param;
        ++tok;
        if (tok_is(s, tok, Tok::Ellipsis) != ((p->decls.data[param].flags & kDeclPack) != 0)) return false;
        if (tok_is(s, tok, Tok::Ellipsis)) ++tok;
        if (tok + 1 < end && !tok_is(s, tok++, Tok::Comma)) return false;
    }
    return count != 0 && count == primary.count;
}

bool is_explicit_specialization(const Sema* s, u32 class_decl) {
    return (s->p->decls.data[class_decl].flags & kDeclSpecialization) && !has_own_params(s, class_decl) && !decl_is_dependent(s, class_decl);
}

u32 scope_lent_by(const Sema* s, u32 class_decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[class_decl];
    // (An explicit specialization lends it too, defined first: "template <> struct Impl<Seq<>>"
    // before "template <class... T, int... I> struct Impl<Seq<I...>, T...>".)
    if (d.kind != DeclKind::Class || !(d.flags & kDeclSpecialization) || d.own_scope == 0) return 0;
    u32 tmpl = d.target;
    u32 primary = tmpl != 0 && p->decls.data[tmpl].kind == DeclKind::ClassTemplate ? p->decls.data[tmpl].target : 0;
    return primary != 0 && primary != class_decl && p->decls.data[primary].own_scope == d.own_scope ? primary : 0;
}

// Whether two explicit specializations ("template <> struct A<int>") of one class template name the
// same arguments, each of them a plain type or value known now. False when that is not certain.
bool same_explicit_specialization(Sema* s, u32 a, u32 b) {
    const Parser* p = s->p;
    const Decl& da = p->decls.data[a];
    const Decl& db = p->decls.data[b];
    if (da.target == 0 || da.target != db.target || p->decls.data[da.target].kind != DeclKind::ClassTemplate) return false;
    if (has_own_params(s, a) || has_own_params(s, b)) return false;
    SpecPattern pa = {};
    SpecPattern pb = {};
    Why why = Why::None;
    if (!spec_pattern(s, da.target, a, 0, &pa, &why) || !spec_pattern(s, db.target, b, 0, &pb, &why)) return false;
    if (pa.raw || pb.raw || pa.count != pb.count) return false;
    for (u32 i = 0; i < pa.count; ++i) {
        const TArg& x = s->targs.data[pa.first + i];
        const TArg& y = s->targs.data[pb.first + i];
        if (x.kind != y.kind || (x.kind != ArgKind::Type && x.kind != ArgKind::Value) || arg_is_dependent(s, x) || arg_is_dependent(s, y)) return false;
        if (x.kind == ArgKind::Type ? canonical(s, x.type) != canonical(s, y.type) : (x.value != y.value || canonical(s, x.type) != canonical(s, y.type))) return false;
    }
    return true;
}

u32 function_template_inst(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count) { return shared_temp_inst(s, tmpl, parent, args, count); }

bool arg_is_dependent(const Sema* s, const TArg& a) { return args_why(s, &a, 1) != Why::None; }

// Which of an instance's arguments clang prints in its name. Trailing arguments that are their
// parameters' defaults are left out: a type or a template whenever it is the default, a value
// only if clang's copy of the specialization was first made from a mention that did not write
// it (clang compares a written value with the default's expression, which is never the same
// thing), unless the default is another parameter with that value. Which mention came first is
// not something this stage reproduces, so the answer has two parts: *base arguments are always
// printed, and each entry of `cuts` is a longer count clang prints if the value argument that
// ends it was written. Returns how many cuts there are.
u32 shown_args(Sema* s, u32 inst, u32* base, u32* cuts, u32 cap) {
    const Inst in = s->insts.data[inst];
    if (in.shown != 0 && !(in.flags & kInstOptionalArgs)) {
        *base = in.shown - 1u;
        return 0;
    }
    u32 shown = in.arg_count;
    u32 count = 0;
    const TemplateInfo* ti = info_or_null(s, in.tmpl);
    while (ti != nullptr && shown > 0) {
        const TArg last = s->targs.data[in.first_arg + shown - 1];
        if (last.kind == ArgKind::Pack) break;
        if (last.kind == ArgKind::Value) {
            // Left out for certain if the default is "= OtherParam" and they agree.
            u32 params[kMaxParams];  // plain-data-ok: template_params fills `n`
            bool same = false;
            bool literal = true;
            for (u32 decl = ti->first_decl; decl != 0; decl = s->link.data[decl]) {
                u32 n = template_params(s, decl, params, kMaxParams);
                if (shown - 1 >= n) continue;
                u32 init = s->p->decls.data[params[shown - 1]].init;
                if (init == 0) continue;
                const Node& node = s->p->nodes.data[init];
                if (node.kind != NodeKind::Name || node.ref == 0 || s->p->decls.data[node.ref].kind != DeclKind::TemplateValueParam) break;
                literal = false;
                u32 pos = s->param_pos.data[node.ref];
                u32 other = pos != 0 ? (pos & 0xFFFF) - 1 : shown;
                same = other < shown - 1 && s->targs.data[in.first_arg + other].kind == ArgKind::Value &&
                       s->targs.data[in.first_arg + other].value == last.value;
                break;
            }
            if (!literal) {
                if (!same) break;
                --shown;
                continue;
            }
        }
        TArg def = {};
        Why why = Why::None;
        // (The program need not have what a default says for the class to be named: "int N = trait<T>::value" where N is written.)
        const bool described = s->describing;
        s->describing = true;
        const bool told = default_arg(s, ti, in.parent, shown - 1, s->targs.data + in.first_arg, shown - 1, &def, &why);
        s->describing = described;
        if (!told || arg_is_dependent(s, def) || !args_equal(s, &def, 1, &last, 1)) break;
        if (last.kind == ArgKind::Value && count < cap) cuts[count++] = shown;
        --shown;
    }
    // The cuts were found from the end: put them in increasing order.
    for (u32 i = 0; i < count / 2; ++i) {
        u32 swap = cuts[i];
        cuts[i] = cuts[count - 1 - i];
        cuts[count - 1 - i] = swap;
    }
    Inst* live = &s->insts.data[inst];
    live->shown = static_cast<u16>(shown + 1);
    if (count != 0) live->flags |= kInstOptionalArgs;
    *base = shown;
    return count;
}

// Whether explicit instantiation `spec` is declared extern: "extern template struct X<int>;".
static bool declared_extern(Sema* s, u32 spec) {
    // (A function's: "extern template CORE_API void f<int>(int);", before its specifiers.)
    if (s->p->decls.data[spec].kind == DeclKind::Function) {
        const DeclSyntax* sx = syntax_or_null(s, spec);
        u32 first = sx != nullptr && sx->spec_first != 0 ? sx->spec_first : sx != nullptr ? sx->decl_first : 0;
        return first >= 2 && kw_at(s, first - 1) == Kw::template_ && kw_at(s, first - 2) == Kw::extern_;
    }
    // (Past what is between "class" and the name: "extern template class
    // __declspec(dllexport) X<float, 1>;", UE_EXTERN_TEMPLATE_API.)
    for (u32 t = s->p->decls.data[spec].tok, steps = 0; t > 1 && steps < 32; ++steps) {
        --t;
        Tok kind = tok_at(s, t).kind;
        if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::RBrace) return false;
        if (kw_at(s, t) != Kw::template_) continue;
        return kw_at(s, t - 1) == Kw::extern_;
    }
    return false;
}

// The member function explicit instantiation `decl` names, with its instance in *inst, extern or
// not (sema_instantiated_member); else 0.
static u32 instantiated_member(Sema* s, u32 decl, u32* inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    *inst = 0;
    if (d.kind != DeclKind::Function || !(d.reserved & kFunctionInstantiation)) return 0;
    u32 cls_inst = specialized_member_inst(s, decl);
    u32 owner = p->scopes.data[d.scope].owner;
    if (cls_inst == 0 || owner == 0) return 0;
    QualType type = decl_type(s, decl, cls_inst);
    if (type == 0 || is_unresolved(s, type)) return 0;
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (x == decl || o.kind != DeclKind::Function || o.scope != d.scope || o.parent != owner || (o.flags & (kDeclTemplated | kDeclSpecialization))) continue;
        QualType member = decl_type(s, x, cls_inst);
        if (member == 0 || is_unresolved(s, member) || canonical(s, member) != canonical(s, type)) continue;
        *inst = cls_inst;
        return x;
    }
    return 0;
}

u32 sema_instantiated_static(Sema* s, u32 decl, u32* inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    *inst = 0;
    if (d.kind != DeclKind::Function || !(d.reserved & kFunctionInstantiation) || declared_extern(s, decl)) return 0;
    const u32 cls_inst = specialized_member_inst(s, decl);
    const u32 owner = p->scopes.data[d.scope].owner;
    if (cls_inst == 0 || owner == 0) return 0;
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (o.kind != DeclKind::Var || o.scope != d.scope || o.parent != owner || (o.flags & (kDeclTemplated | kDeclSpecialization))) continue;
        *inst = cls_inst;
        return x;
    }
    return 0;
}

u32 sema_instantiated_variable(Sema* s, u32 decl, u32* inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    *inst = 0;
    if (d.kind != DeclKind::Function || !(d.reserved & kFunctionInstantiation) || !tok_is(s, d.tok + 1, Tok::Less) || declared_extern(s, decl)) return 0;
    u32 tmpl = 0;
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 256 && tmpl == 0; x = p->decls.data[x].prev_named, ++steps) {
        if (p->decls.data[x].kind == DeclKind::VarTemplate) tmpl = x;
    }
    if (tmpl == 0) return 0;
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> written = {};
    written.init(&s->scratch, 8);
    Why why = Why::None;
    u32 pattern = 0;
    const bool made = read_template_args(s, d.tok + 1, Env{0, decl}, &written, &why) &&
                      variable_template_instance(s, template_key(s, tmpl), 0, written.data, written.count, &pattern, inst, &why);
    temp_end(temp);
    // (One the program specializes, "template <> int vt<int>;", is defined by that.)
    if (!made || ((p->decls.data[pattern].flags & kDeclSpecialization) && !(p->decls.data[pattern].flags & kDeclTemplated))) return 0;
    return pattern;
}

u32 sema_instantiated_member(Sema* s, u32 decl, u32* inst) {
    *inst = 0;
    return declared_extern(s, decl) ? 0 : instantiated_member(s, decl, inst);
}

// Whether explicit instantiation `decl` says "__declspec(dllimport)" before its name.
static bool instantiation_imports(Sema* s, u32 decl) {
    for (u32 t = s->p->decls.data[decl].tok, steps = 0; t > 1 && steps < 64; ++steps) {
        --t;
        const PpToken& word = tok_at(s, t);
        if (word.kind == Tok::Semi || word.kind == Tok::LBrace || word.kind == Tok::RBrace) return false;
        if (word.kind == Tok::Identifier && str_eq(ident_text(s, word.ident), str_lit("dllimport"))) return true;
    }
    return false;
}

bool sema_member_imported(Sema* s, u32 definition, u32 inst) {
    const Parser* p = s->p;
    if (inst == 0) return false;
    if (!s->imported_members_built) {
        s->imported_members_built = true;
        for (u32 x : noted_decls(s)) {
            const Decl& d = p->decls.data[x];
            if (d.kind != DeclKind::Function || !(d.reserved & kFunctionInstantiation) || !instantiation_imports(s, x)) continue;
            u32 made = 0;
            u32 member = instantiated_member(s, x, &made);
            u32 defined = member != 0 ? definition_of(s, member, made) : 0;
            if (defined != 0) s->imported_members.push(Entity{defined, made});
        }
    }
    for (u32 i = 0; i < s->imported_members.count; ++i) {
        if (s->imported_members.data[i].decl == definition && s->imported_members.data[i].inst == inst) return true;
    }
    return false;
}

u32 sema_instantiated_here(Sema* s, u32 inst) {
    const Parser* p = s->p;
    if (inst == 0) return 0;
    if (!s->instantiated_here_built) {
        s->instantiated_here_built = true;
        for (u32 x : noted_decls(s)) {
            const Decl& d = p->decls.data[x];
            if (d.kind == DeclKind::Function && (d.reserved & kFunctionInstantiation) && !declared_extern(s, x)) {
                // A function template's instance: "template void f<int>(int);".
                u32 made = 0;
                if (specialized_template(s, x, &made) != 0 && made != 0) s->instantiated_here.push(Entity{x, made});
                // (Or a member template's of a class template's instance: "template float
                // G<double, 3>::Lerp<float>(const float&, const double&) const;".)
                else if (u32 owner = specialized_member_inst(s, x); owner != 0 && specialized_member_template(s, x, owner, &made) != 0 && made != 0) {
                    s->instantiated_here.push(Entity{x, made});
                }
                continue;
            }
            if (d.kind != DeclKind::Class || !(d.reserved & kClassInstantiation) || declared_extern(s, x)) continue;
            if (u32 made = specialization_inst(s, x)) s->instantiated_here.push(Entity{x, made});
        }
    }
    for (u32 i = 0; i < s->instantiated_here.count; ++i) {
        if (s->instantiated_here.data[i].inst == inst) return s->instantiated_here.data[i].decl;
    }
    return 0;
}

u32 sema_instantiated_extern(Sema* s, u32 inst) {
    const Parser* p = s->p;
    if (inst == 0) return 0;
    if (!s->extern_instances_built) {
        s->extern_instances_built = true;
        for (u32 x : noted_decls(s)) {
            const Decl& d = p->decls.data[x];
            if (d.kind != DeclKind::Class || !(d.reserved & kClassInstantiation) || !declared_extern(s, x)) continue;
            if (u32 made = specialization_inst(s, x)) s->extern_instances.push(Entity{x, made});
        }
    }
    for (u32 i = 0; i < s->extern_instances.count; ++i) {
        if (s->extern_instances.data[i].inst == inst) return s->extern_instances.data[i].decl;
    }
    return 0;
}

bool sema_body_made_elsewhere(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (inst == 0 || d.kind != DeclKind::Function || (d.flags & kDeclSpecialization) || d.parent == 0 || p->decls.data[d.parent].kind == DeclKind::FunctionTemplate) return false;
    const Scope& home = p->scopes.data[d.scope];
    if (home.owner != s->insts.data[inst].pattern || d.parent == home.owner || sema_instantiated_extern(s, inst) == 0 || sema_instantiated_here(s, inst) != 0) return false;
    u32 all[16] = {};  // plain-data-ok: a function's redeclarations
    const u32 count = sema_redeclarations(s, decl, all, 16);
    for (u32 i = 0; i < count; ++i) {
        if (has_specifier(s, all[i], Kw::inline_) || has_specifier(s, all[i], Kw::forceinline) || has_specifier(s, all[i], Kw::consteval_) || has_specifier(s, all[i], Kw::constexpr_) || has_specifier(s, all[i], Kw::auto_)) return false;
    }
    return !expr_says_instantiated_anyway(s, decl);
}

u32 sema_friend_definition(Sema* s, u32 fn, u32* inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    *inst = 0;
    if (d.kind != DeclKind::Function || d.name == 0 || (d.flags & (kDeclTemplated | kDeclSpecialization))) return 0;
    if (d.init != 0 && p->nodes.data[d.init].kind == NodeKind::Body) return 0;
    ScopeKind home = p->scopes.data[d.scope].kind;
    if (home != ScopeKind::Namespace && !(home == ScopeKind::Class && (d.flags & kDeclFriend))) return 0;
    sema_instantiated_here(s, ~0u);  // (gathers them)
    QualType type = 0;
    for (u32 i = 0; i < s->instantiated_here.count; ++i) {
        u32 cls_inst = s->instantiated_here.data[i].inst;
        Why why = Why::None;
        if (p->decls.data[s->instantiated_here.data[i].decl].kind != DeclKind::Class || !inst_complete(s, cls_inst, &why)) continue;
        const Inst& in = s->insts.data[cls_inst];
        if (p->decls.data[in.pattern].kind != DeclKind::Class) continue;
        for (u32 c = p->decls.data[in.pattern].first_child; c != 0; c = p->decls.data[c].next) {
            const Decl& cd = p->decls.data[c];
            if (cd.kind != DeclKind::Function || cd.name != d.name || !(cd.flags & kDeclFriend) || (cd.flags & kDeclTemplated)) continue;
            if (cd.init == 0 || p->nodes.data[cd.init].kind != NodeKind::Body) continue;
            if (type == 0) type = decl_type(s, fn, 0);
            if (type == 0 || is_unresolved(s, type)) return 0;
            QualType made = decl_type(s, c, cls_inst);
            if (made == 0 || is_unresolved(s, made) || canonical(s, made) != canonical(s, type)) continue;
            *inst = cls_inst;
            return c;
        }
    }
    return 0;
}

u32 sema_friend_template_definition(Sema* s, u32 fn, u32 inst, u32* out) {
    const Parser* p = s->p;
    *out = 0;
    if (inst == 0 || fn == 0) return 0;
    const Decl& d = p->decls.data[fn];
    u32 tmpl = d.parent;
    if (d.kind != DeclKind::Function || d.name == 0 || tmpl == 0 || p->decls.data[tmpl].kind != DeclKind::FunctionTemplate) return 0;
    if (!((d.flags | p->decls.data[tmpl].flags) & kDeclFriend)) return 0;
    if (d.init != 0 && p->nodes.data[d.init].kind == NodeKind::Body) return 0;
    const Inst in = s->insts.data[inst];
    if (in.tmpl != tmpl || in.arg_count != 0 || (in.flags & (kInstDependent | kInstRaw))) return 0;
    u32 home = template_home_scope(p, tmpl);
    if (p->scopes.data[home].kind != ScopeKind::Namespace) return 0;
    QualType type = decl_type(s, fn, inst);
    if (type == 0 || is_unresolved(s, type)) return 0;
    const u32* latest = p->names.find((u64{home} << 32) | d.name);
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& xd = p->decls.data[x];
        if (x == tmpl || xd.kind != DeclKind::FunctionTemplate || xd.target == 0 || xd.scope != home || ((xd.flags | p->decls.data[xd.target].flags) & kDeclFriend)) continue;
        u32 body = p->decls.data[xd.target].init;
        if (body == 0 || p->nodes.data[body].kind != NodeKind::Body || !same_template_params(s, tmpl, x)) continue;
        u32 made = function_template_inst(s, x, 0, s->targs.data + in.first_bind, in.bind_count);
        QualType other = decl_type(s, xd.target, made);
        if (other == 0 || is_unresolved(s, other) || type_without_noexcept(s, other) != type_without_noexcept(s, type)) continue;
        *out = made;
        return xd.target;
    }
    return 0;
}

// Whether the template of instance `inst` has any specialization.
bool template_has_specializations(Sema* s, u32 inst) {
    const TemplateInfo* ti = info_or_null(s, s->insts.data[inst].tmpl);
    return ti != nullptr && ti->first_spec != 0;
}

// The explicit specialization ("template <> struct A<int>") that declares an instance, or 0:
// clang prints such an instance's arguments the way that declaration writes them.
u32 explicit_specialization_of(Sema* s, u32 inst) {
    const Inst in = s->insts.data[inst];
    // What it was instantiated from, if that is a specialization with no parameters of its own:
    // also one written inside a class template, for each of that template's instances.
    if (in.pattern != 0 && s->p->decls.data[in.pattern].kind == DeclKind::Class && (s->p->decls.data[in.pattern].flags & kDeclSpecialization) &&
        !has_own_params(s, in.pattern)) {
        return in.pattern;
    }
    if (const u32* known = s->inst_specs.find(inst)) return *known;
    s->inst_specs.put(inst, 0);
    u32 result = 0;
    const TemplateInfo* ti = (in.flags & (kInstDependent | kInstRaw)) ? nullptr : info_or_null(s, in.tmpl);
    for (u32 spec = ti != nullptr ? ti->first_spec : 0; spec != 0; spec = s->link.data[spec]) {
        if (s->p->decls.data[spec].kind != DeclKind::Class || !is_explicit_specialization(s, spec)) continue;
        if (s->p->decls.data[spec].reserved & kClassInstantiation) {
            // An explicit instantiation's spelling is clang's where it makes the instance: one
            // declared extern, before the instance is used, as Unreal writes them in headers. A
            // definition, "template class X<int>;", comes after (fbxsdk's), and is not taken.
            if (!declared_extern(s, spec)) continue;
        }
        if (specialization_inst(s, spec) != inst) continue;
        // The definition's spelling, if it has one.
        if (result == 0 || (s->p->decls.data[spec].flags & kDeclDefinition)) result = spec;
    }
    s->inst_specs.put(inst, result);
    return result;
}

bool args_equal(const Sema* s, const TArg* a, u32 na, const TArg* b, u32 nb) {
    if (na != nb) return false;
    for (u32 i = 0; i < na; ++i) {
        if (a[i].kind != b[i].kind) return false;
        switch (a[i].kind) {
            case ArgKind::Type:
                if (a[i].type != b[i].type) return false;
                break;
            case ArgKind::Pack:
                if (!args_equal(s, s->targs.data + pack_first(a[i]), pack_count(a[i]), s->targs.data + pack_first(b[i]), pack_count(b[i]))) return false;
                break;
            case ArgKind::Expansion:
                if (!args_equal(s, s->targs.data + a[i].value, 1, s->targs.data + b[i].value, 1)) return false;
                break;
            case ArgKind::Value:
                // The types are the parameter's on both sides, or not known on one. (But a parameter declared "auto" has the value's.)
                // (What `value` is depends on `reserved`: a variable's declaration and an element's place may be one number.)
                if (a[i].value != b[i].value || a[i].reserved != b[i].reserved) return false;
                if ((a[i].reserved == 0 || a[i].reserved == kArgFloating || a[i].reserved == kArgWide) &&
                    (b[i].reserved == 0 || b[i].reserved == kArgFloating || b[i].reserved == kArgWide) && a[i].reserved2 == kArgAutoType &&
                    b[i].reserved2 == kArgAutoType && a[i].type != b[i].type) {
                    return false;
                }
                break;
            default:
                if (a[i].value != b[i].value) return false;
                break;
        }
    }
    return true;
}

// Whether two lists of template arguments are the same, a type however it was written: the
// arguments written for a function template keep their spelling, and are a new type each time.
bool same_args(Sema* s, const TArg* a, u32 na, const TArg* b, u32 nb) {
    if (na != nb) return false;
    for (u32 i = 0; i < na; ++i) {
        if (a[i].kind == ArgKind::Type && b[i].kind == ArgKind::Type && a[i].type != 0 && b[i].type != 0) {
            if (canonical(s, a[i].type) != canonical(s, b[i].type)) return false;
        } else if (!args_equal(s, a + i, 1, b + i, 1)) {
            return false;
        }
    }
    return true;
}

// ---- reading arguments ----------------------------------------------------------------------

// Whether the name at token `t`, in [first, end), is inside a template argument (or a function
// parameter) of that range that ends with "..." of its own: a pack that expansion opens, not
// the one around the range, "FlatTupleElemBase<FlatTuple<T...>, Idx>...".
static bool expanded_within(Sema* s, u32 t, u32 end) {
    i32 depth = 0;
    bool checked = false;  // the argument at the level being walked out of was looked at
    for (u32 x = t + 1; x < end; ++x) {
        Tok k = tok_at(s, x).kind;
        if (k == Tok::Less || k == Tok::LParen || k == Tok::LSquare || k == Tok::LBrace) {
            ++depth;
            continue;
        }
        u32 closes = (k == Tok::RParen || k == Tok::RSquare || k == Tok::RBrace) ? 1 : angles_closed(tok_at(s, x));
        if (closes == 0 && !(k == Tok::Comma && depth == 0)) continue;
        if (k == Tok::Comma) {
            if (!checked && tok_is(s, x - 1, Tok::Ellipsis)) return true;
            checked = true;
            continue;
        }
        for (u32 i = 0; i < closes; ++i) {
            if (depth > 0) {
                --depth;
                continue;
            }
            // (The end of the argument the name is in, at this level: then the level around it.)
            if (!checked && i == 0 && tok_is(s, x - 1, Tok::Ellipsis)) return true;
            checked = false;
        }
    }
    return false;
}

// Whether `decl` is a parameter pack of a function template (not a lambda's).
static bool is_function_template_pack(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Param || !(d.flags & kDeclPack) || p->scopes.data[d.scope].kind != ScopeKind::Function) return false;
    u32 owner = p->scopes.data[d.scope].owner;
    return owner != 0 && (p->decls.data[owner].flags & kDeclTemplated) && !(p->decls.data[owner].flags & (kDeclLambda | kDeclLocal));
}

// Whether token `t` is written inside a decltype's parentheses ("decltype(ts)...").
static bool expanded_by_decltype(Sema* s, u32 t) {
    for (u32 x = t; x > 0 && t - x < 8; --x) {
        if (kw_at(s, x) == Kw::decltype_) return true;
        if (tok_is(s, x, Tok::Semi) || tok_is(s, x, Tok::LBrace)) break;
    }
    return false;
}

// `whole`: the pack's own arguments are read, past the element an expansion around this one has
// it bound to. `values`: of a template's arguments, where a call may be given the function's own parameters, "size_of(ts)...".
static bool find_packs_in(Sema* s, u32 first, u32 end, Env env, u32* out, u32 cap, u32* found, u32* count, bool skip_inner, bool whole = false,
                          bool values = false) {
    const Parser* p = s->p;
    *found = 0;
    *count = 0;
    bool ok = true;
    bool bound_to_element = false;
    for (u32 t = first; t < end; ++t) {
        const PpToken& tok = tok_at(s, t);
        // (Or "auto" of an abbreviated function template's pack, "auto... xs": its invented parameter.)
        if ((tok.kind != Tok::Identifier || tok.reserved != 0) && kw_at(s, t) != Kw::auto_) continue;
        u32 decl = p->tok_ref.data[t];
        if (decl == 0) continue;
        // ("sizeof...(Ts)" names a pack and expands none: "(b + sizeof...(Ts))..." is as long as b's.)
        if (t >= 3 && tok_is(s, t - 1, Tok::LParen) && tok_is(s, t - 2, Tok::Ellipsis) && kw_at(s, t - 3) == Kw::sizeof_) continue;
        const Decl& d = p->decls.data[decl];
        // (Nor does one that a lambda written there declares, "[]<int... I>(Num<I>...) {}": its own calls bind it.)
        if (tok.reserved == 0 && is_template_param(d.kind) && d.tok >= first && d.tok < end) continue;
        // (Or a lambda's "auto&&... Values", bound for this reading as a pack.)
        bool bound_pack = false;
        if (d.kind == DeclKind::Param && (d.flags & kDeclPack)) {
            for (u32 i = 0; i < s->pack_subs.count; ++i) bound_pack = bound_pack || (s->pack_subs.data[i].param == decl && s->pack_subs.data[i].arg.kind == ArgKind::Pack);
        }
        // (Or a function's own parameter pack, in an instance whose type is made: "decltype(ts)..." names
        // each of its parameters' types.)
        bool function_pack = false;
        // (And "sizeof(ts)", whose element's type is all that is read.)
        const bool sized = t >= 2 && kw_at(s, t - 2) == Kw::sizeof_ && tok_is(s, t - 1, Tok::LParen) && tok_is(s, t + 1, Tok::RParen);
        if (!bound_pack && env.inst != 0 && is_function_template_pack(s, decl) && (sized || values || expanded_by_decltype(s, t))) {
            u32 at = 0;
            u32 types = 0;
            u32 length = 0;
            function_pack = param_pack_range(s, decl, env.inst, &at, &length, &types);
            // (Or where the function's type is being made, its trailing result's: the packs its declared type names.)
            if (!function_pack) function_pack = param_pack_count(s, decl, env.inst, &length);
            if (!function_pack) continue;
        }
        if ((!is_template_param(d.kind) && !bound_pack && !function_pack) || !(d.flags & kDeclPack)) continue;
        // ("Ts...[I]..." expands I: Ts is named whole, for one of its elements.)
        if (d.kind == DeclKind::TemplateTypeParam && t + 2 < s->p->toks.count && tok_is(s, t + 1, Tok::Ellipsis) && tok_is(s, t + 2, Tok::LSquare)) continue;
        if (skip_inner && expanded_within(s, t, end)) continue;
        bool seen = false;
        for (u32 i = 0; i < *found; ++i) seen = seen || out[i] == decl;
        // (Bound to one element by the expansion being read, unless bound again as the whole pack
        // after it, for a local alias that expands it: see read_decl_type.)
        for (u32 i = s->pack_subs.count; i-- > 0;) {
            if (s->pack_subs.data[i].param != decl) continue;
            if (s->pack_subs.data[i].arg.kind != ArgKind::Pack && !function_pack) {
                bound_to_element = true;
                seen = seen || !whole;
            }
            break;
        }
        if (seen) continue;
        TArg arg = {};
        if (function_pack) {
            u32 at = 0;
            u32 types = 0;
            u32 length = 0;
            if (!param_pack_range(s, decl, env.inst, &at, &length, &types)) param_pack_count(s, decl, env.inst, &length);
            if (*found != 0 && ok && length != *count) ok = false;
            *count = length;
            if (*found < cap) out[(*found)++] = decl;
            continue;
        }
        if (!(whole ? find_whole_binding(s, env.inst, decl, &arg) : find_binding(s, env.inst, decl, &arg)) || arg.kind != ArgKind::Pack) {
            ok = false;
            if (*found < cap) out[(*found)++] = decl;
            continue;
        }
        // A pack whose own elements are not known yet cannot be opened.
        for (u32 i = 0; i < pack_count(arg); ++i) {
            if (s->targs.data[pack_first(arg) + i].kind == ArgKind::Expansion) ok = false;
        }
        if (*found != 0 && ok && pack_count(arg) != *count) ok = false;
        *count = pack_count(arg);
        if (*found < cap) out[(*found)++] = decl;
    }
    // ("p<T, list<T...>>...": the inner expansion names only a pack the outer one has bound to
    // an element, and expands the whole of it.)
    if (*found == 0 && bound_to_element && !whole) return find_packs_in(s, first, end, env, out, cap, found, count, skip_inner, true, values);
    return ok && *found != 0;
}

bool find_packs(Sema* s, u32 first, u32 end, Env env, u32* out, u32 cap, u32* found, u32* count) {
    if (find_packs_in(s, first, end, env, out, cap, found, count, false)) return true;
    // ("typename tuple_element<I, tuple<Args...>>::type..." of I and Args of different lengths: Args is the inner expansion's.)
    if (*found < 2) return false;
    u32 outer[8] = {};
    u32 outer_found = 0;
    u32 outer_count = 0;
    if (cap > 8 || !find_packs_in(s, first, end, env, outer, cap, &outer_found, &outer_count, true)) return false;
    for (u32 i = 0; i < outer_found; ++i) out[i] = outer[i];
    *found = outer_found;
    *count = outer_count;
    return true;
}

bool find_base_packs(Sema* s, u32 first, u32 end, Env env, u32* out, u32 cap, u32* found, u32* count) {
    return find_packs_in(s, first, end, env, out, cap, found, count, true);
}

void pack_begin(Sema* s, const u32* packs, u32 found, Env env, u32 index) {
    for (u32 i = 0; i < found; ++i) {
        TArg arg = {};
        PackSub sub = {};
        sub.param = packs[i];
        if (is_function_template_pack(s, packs[i])) {
            // (A function's own parameter pack: the element's parameter type.)
            u32 at = 0;
            u32 length = 0;
            u32 types = 0;
            if (param_pack_range(s, packs[i], env.inst, &at, &length, &types)) {
                if (index < length) {
                    sub.arg.kind = ArgKind::Type;
                    sub.arg.type = s->type_lists.data[types + at + index];
                }
            } else {
                // (The function's type is being made: its parameter as its declared type gives it, with the template
                // packs that type names at this element.)
                const DeclSyntax* sx = syntax_or_null(s, packs[i]);
                u32 inner[8] = {};
                u32 inner_found = 0;
                u32 inner_count = 0;
                if (sx != nullptr && sx->spec_first < sx->decl_end && find_packs(s, sx->spec_first, sx->decl_end, env, inner, 8, &inner_found, &inner_count) && index < inner_count) {
                    pack_begin(s, inner, inner_found, env, index);
                    QualType element = decl_type_fresh(s, packs[i], env.inst);
                    pack_end(s, inner_found);
                    if (element != 0 && !is_unresolved(s, element)) {
                        sub.arg.kind = ArgKind::Type;
                        sub.arg.type = element;
                    }
                }
            }
        } else if (((find_binding(s, env.inst, packs[i], &arg) && arg.kind == ArgKind::Pack) ||
                    (find_whole_binding(s, env.inst, packs[i], &arg) && arg.kind == ArgKind::Pack)) &&
                   index < pack_count(arg)) {
            sub.arg = s->targs.data[pack_first(arg) + index];
        }
        s->pack_subs.push(sub);
    }
}

void pack_end(Sema* s, u32 found) { s->pack_subs.truncate(s->pack_subs.count - found); }

bool packs_forwarded(Sema* s, const u32* packs, u32 found, Env env, u32* leading) {
    bool forwarded = found != 0 && found <= 8;
    *leading = 0;
    for (u32 i = 0; i < found && forwarded; ++i) {
        TArg bound = {};
        forwarded = find_binding(s, env.inst, packs[i], &bound) && bound.kind == ArgKind::Pack && pack_count(bound) >= 1 &&
                    s->targs.data[pack_first(bound) + pack_count(bound) - 1].kind == ArgKind::Expansion && (i == 0 || pack_count(bound) - 1 == *leading);
        *leading = forwarded ? pack_count(bound) - 1 : 0;
        for (u32 k = 0; k + 1 < pack_count(bound) && forwarded; ++k) forwarded = s->targs.data[pack_first(bound) + k].kind != ArgKind::Expansion;
    }
    return forwarded;
}

void forwarded_begin(Sema* s, const u32* packs, u32 found, Env env) {
    for (u32 i = 0; i < found; ++i) {
        TArg bound = {};
        find_binding(s, env.inst, packs[i], &bound);
        PackSub sub = {};
        sub.param = packs[i];
        sub.arg = s->targs.data[s->targs.data[pack_first(bound) + pack_count(bound) - 1].value];
        s->pack_subs.push(sub);
    }
}

PacksAside packs_aside_begin(Sema* s) {
    PacksAside aside = {};
    aside.temp = temp_begin(&s->scratch);
    aside.count = s->pack_subs.count;
    if (aside.count == 0) return aside;
    aside.subs = push_array<PackSub>(&s->scratch, aside.count);
    for (u32 i = 0; i < aside.count; ++i) aside.subs[i] = s->pack_subs.data[i];
    s->pack_subs.truncate(0);
    return aside;
}

void packs_aside_end(Sema* s, const PacksAside& aside) {
    s->pack_subs.truncate(0);
    for (u32 i = 0; i < aside.count; ++i) s->pack_subs.push(aside.subs[i]);
    temp_end(aside.temp);
}

namespace {

// resolve_name_node for the name of a class's member: the member itself where a using-declaration brings it from a base.
bool resolve_static_member(Sema* s, u32 node, Env env, u32* decl, u32* inst) {
    if (!resolve_name_node(s, node, env, decl, inst) || *decl == 0) return false;
    if (s->p->decls.data[*decl].kind != DeclKind::UsingDecl) return true;
    u32 found = 0;
    u32 found_inst = 0;
    if (used_base_member(s, *decl, *inst, &found, &found_inst) != Found::Yes) return false;
    *decl = found;
    *inst = found_inst;
    return true;
}

// The variable of static storage that expression `node` names, "perm4", or whose address it
// takes, "&x" (*address set): as a kArgVariable argument. False if it is neither. (A named
// variable is taken so only where its type is an array or a class: a number named is its value.)
bool static_variable_arg(Sema* s, u32 node, Env env, TArg* out, bool any_type) {
    const Parser* p = s->p;
    while (p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
    bool address = p->nodes.data[node].kind == NodeKind::Unary && p->nodes.data[node].op == static_cast<u16>(Tok::Amp);
    if (address) node = p->nodes.data[node].first;
    while (address && p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;  // ("&(v)")
    const Node& n = p->nodes.data[node];
    if (node == 0 || n.kind != NodeKind::Name) return false;
    u32 decl = n.ref;
    u32 inst = 0;
    if (decl == 0) {
        // "&C::flow" of a parameter C, where the class it is here has a static data member of that name.
        // ("C::flow" itself where a parameter that is a reference may take it.)
        if ((!address && !any_type) || n.extra == 0 || n.extra == n.tok || !resolve_static_member(s, node, env, &decl, &inst)) return false;
        if (p->decls.data[decl].kind != DeclKind::Var || p->scopes.data[p->decls.data[decl].scope].kind != ScopeKind::Class) return false;
    }
    const Decl& d = p->decls.data[decl];
    if (d.kind == DeclKind::VarTemplate) {
        // A variable template's instance, "vt<int>": the declaration that defines it.
        if (!tok_is(s, n.tok + 1, Tok::Less)) return false;
        // (A member of a class template, "at<index_of<T>>()": the instance below would be of no class. Its value is read as any
        // expression's.)
        if (!address && p->scopes.data[d.scope].kind == ScopeKind::Class && (p->scopes.data[d.scope].flags & kScopeTemplated)) return false;
        Temp temp = temp_begin(&s->scratch);
        Array<TArg> written = {};
        written.init(&s->scratch, 8);
        Why why = Why::None;
        const bool made = read_template_args(s, n.tok + 1, env, &written, &why) &&
                          variable_template_instance(s, template_key(s, n.ref), 0, written.data, written.count, &decl, &inst, &why);
        temp_end(temp);
        if (!made) return false;
    } else if ((d.kind == DeclKind::Var || d.kind == DeclKind::UsingDecl) && !(d.flags & kDeclLocal) && p->scopes.data[d.scope].kind == ScopeKind::Class) {
        // A static data member, "S::c" or "D<int>::c": in the instance of its class the name says.
        if (!resolve_static_member(s, node, env, &decl, &inst) || p->decls.data[decl].kind != DeclKind::Var) return false;
    } else if (d.kind == DeclKind::Var && (d.flags & kDeclLocal) && !(d.flags & (kDeclTemplated | kDeclSpecialization)) && has_specifier(s, decl, Kw::static_) &&
               !has_specifier(s, decl, Kw::thread_local_)) {
        // A function's static local, "static constexpr Foo foo; X<foo> x;": in the instance of the
        // function the template argument is written in.
        inst = env.inst;
    } else if (d.kind != DeclKind::Var || (d.flags & (kDeclLocal | kDeclTemplated | kDeclSpecialization)) || p->scopes.data[d.scope].kind != ScopeKind::Namespace) {
        return false;
    }
    QualType type = decl_type(s, decl, inst);
    if (type != 0 && (d.flags & kDeclLocal) && unresolved_why(s, type) == Why::Auto && !declared_reference(s, decl, 0)) {
        // ("static constexpr auto key = keys[1]; X<key>": the type it is deduced to.)
        bool invalid = false;
        const Expr named = unevaluated_expr(s, node, env, &invalid);
        if (!invalid && named.type != 0) type = named.type;
    }
    if (type == 0 || is_unresolved(s, type)) return false;
    TypeKind kind = canonical_type(s, type).kind;
    if (!address && kind == TypeKind::Pointer && !any_type) return inst == 0 && constexpr_pointer_arg(s, decl, out);
    if (!address && !any_type && kind != TypeKind::Array && kind != TypeKind::Record) return false;
    // (The pointer variable itself, for a parameter that is a reference: its type written as a reference to it, which a pointer
    // given as an address is not. variable_arg makes it the pointer's value for any other parameter.)
    if (!address && kind == TypeKind::Pointer) type = type_reference(s, canonical(s, type), false);
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgVariable;
    out->type = address ? type_pointer(s, canonical(s, type)) : canonical(s, type);
    out->value = decl | (u64{inst} << 32);
    return true;
}

// "&__uuidof(C)" of a class that has a GUID: as a kArgUuid argument. False if it is not that.
bool uuid_arg(Sema* s, u32 node, Env env, TArg* out) {
    const Parser* p = s->p;
    while (p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
    if (p->nodes.data[node].kind != NodeKind::Unary || p->nodes.data[node].op != static_cast<u16>(Tok::Amp)) return false;
    node = p->nodes.data[node].first;
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Typeid || kw_at(s, p->nodes.data[node].tok) != Kw::uuidof) return false;
    u32 operand = p->nodes.data[node].first;
    if (operand == 0 || p->nodes.data[operand].kind != NodeKind::Type) return false;
    QualType type = read_type_id(s, p->nodes.data[operand].tok, p->nodes.data[operand].extra, env);
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return false;
    u32 cls = canonical_type(s, type).a;
    u8 guid[16] = {};
    QualType guid_class = guid_type(s);
    if (guid_class == 0 || !class_uuid(s, cls, guid)) return false;
    *out = {};
    out->kind = ArgKind::Value;
    out->reserved = kArgUuid;
    out->type = type_pointer(s, guid_class | kQualConst);
    out->value = cls;
    return true;
}

// Whether the name `n`, "T::m" or, where `address`, "&T::m", is no argument of a template for this T: a member the code may not name, one
// that two bases have, one that is no static one named without its address, or a reference or a bit-field with it.
static bool member_refused_as_arg(Sema* s, const Node& n, bool address, Env env) {
    const Parser* p = s->p;
    const u32 of_operator = n.kind == NodeKind::Name ? operator_name_at(s, n.tok) : 0;
    if (n.kind != NodeKind::Name || n.extra == 0 || n.tok < n.extra + 2 || (!tok_is(s, n.tok, Tok::Identifier) && of_operator == 0) ||
        !tok_is(s, n.tok - 1, Tok::ColonColon))
        return false;
    QualType qualifier = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, n.extra, n.tok - 1, env, &qualifier, &is_namespace, &why) || is_namespace || qualifier == 0 || is_unresolved(s, qualifier))
        return false;
    const Type cls = canonical_type(s, qualifier);
    const u32 name = of_operator != 0 ? of_operator : tok_at(s, n.tok).ident;
    u32 member = 0;
    u32 inst = 0;
    // ("T::value" of a T that is no class: no such member, [temp.deduct]/11.)
    if (cls.kind == TypeKind::Builtin || cls.kind == TypeKind::Pointer || cls.kind == TypeKind::LValueRef || cls.kind == TypeKind::RValueRef ||
        cls.kind == TypeKind::Array)
        return true;
    if (cls.kind != TypeKind::Record) return false;
    if (member_in_unrelated_bases(s, cls.a, cls.d, name)) return true;
    if (lookup_in_class(s, cls.a, cls.d, name, &member, &inst, &why, 0) != Found::Yes) return false;
    const Decl& d = p->decls.data[member];
    if (d.kind == DeclKind::Enumerator) return address;
    if (d.kind == DeclKind::Field) {
        if (!address) return true;
        bool bits = false;
        field_bit_width(s, member, inst, &bits);
        const QualType type = decl_type(s, member, inst);
        const TypeKind kind = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type).kind : TypeKind::None;
        if (bits || kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return true;
    }
    if (d.kind != DeclKind::Field && d.kind != DeclKind::Function && d.kind != DeclKind::Var) return false;
    // (Of several functions, where all are so.)
    bool hidden = true;
    bool on_object = !address && d.kind == DeclKind::Function;
    for (u32 x = member; x != 0; x = p->decls.data[x].prev_named) {
        if (p->decls.data[x].scope != d.scope) continue;
        hidden = hidden && member_type_hidden(s, env.of, x, Entity{cls.a, cls.d});
        on_object = on_object && p->decls.data[x].kind == DeclKind::Function && !is_static_member(s, x);
    }
    return hidden || on_object;
}

// What the class or enumeration before the "::" of the name `n` declares of that name; 0 if that is not told.
static u32 qualified_decl(Sema* s, const Node& n, Env env) {
    const Parser* p = s->p;
    if (n.kind != NodeKind::Name || n.extra == 0 || n.tok < n.extra + 2 || !tok_is(s, n.tok, Tok::Identifier) ||
        !tok_is(s, n.tok - 1, Tok::ColonColon))
        return 0;
    QualType qualifier = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, n.extra, n.tok - 1, env, &qualifier, &is_namespace, &why) || is_namespace || qualifier == 0 || is_unresolved(s, qualifier))
        return 0;
    const Type cls = canonical_type(s, qualifier);
    u32 member = 0;
    u32 inst = 0;
    if (cls.kind != TypeKind::Record || lookup_in_class(s, cls.a, cls.d, tok_at(s, n.tok).ident, &member, &inst, &why, 0) != Found::Yes) return 0;
    u32 brought = 0;
    u32 brought_inst = 0;
    return p->decls.data[member].kind == DeclKind::UsingDecl && used_base_member(s, member, inst, &brought, &brought_inst) == Found::Yes ? brought
                                                                                                                                         : member;
}

}  // namespace

// Whether the expression at `node`, whose value a template asks for, certainly has none with env's arguments: it names a data member without
// an object, a type or a template ("T::x" of an x that is one). `want`, unless 0: the type the value is for.
bool value_refused(Sema* s, u32 node, Env env, QualType want, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 16 || env.inst == 0) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Paren:
            return value_refused(s, n.first, env, want, depth + 1);
        case NodeKind::Binary:
        case NodeKind::Comma:
        case NodeKind::Conditional:
        case NodeKind::Unary: {
            const bool address = n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Amp;
            if (address && member_refused_as_arg(s, p->nodes.data[n.first], true, env)) return true;
            if (address) {
                const u32 named = qualified_decl(s, p->nodes.data[n.first], env);
                if (named == 0) return false;
                const Decl& d = p->decls.data[named];
                const bool untold = want == 0 || is_unresolved(s, want);  // ("auto": of several functions, none is meant)
                if (d.kind == DeclKind::FunctionTemplate) return untold && !tok_is(s, p->nodes.data[n.first].tok + 1, Tok::Less);
                if (d.kind != DeclKind::Function)
                    return d.kind == DeclKind::VarTemplate ? !tok_is(s, p->nodes.data[n.first].tok + 1, Tok::Less)
                                                           : d.kind != DeclKind::Var && d.kind != DeclKind::Field && d.kind != DeclKind::UsingDecl;
                const QualType own = decl_type(s, named, env.inst);
                for (u32 x = d.prev_named, steps = 0; untold && x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
                    const Decl& other = p->decls.data[x];
                    if (other.scope != d.scope) continue;
                    if (other.kind == DeclKind::FunctionTemplate) return true;
                    const QualType type = other.kind == DeclKind::Function ? decl_type(s, x, env.inst) : 0;
                    if (type != 0 && own != 0 && !is_unresolved(s, type) && !is_unresolved(s, own) && canonical(s, type) != canonical(s, own))
                        return true;
                }
                return false;
            }
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (value_refused(s, child, env, 0, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::Name: {
            if (member_refused_as_arg(s, n, false, env)) return true;
            const u32 named = qualified_decl(s, n, env);
            if (named == 0) return false;
            const DeclKind kind = p->decls.data[named].kind;
            if (kind == DeclKind::Class || kind == DeclKind::Enum || kind == DeclKind::Typedef || kind == DeclKind::ClassTemplate ||
                kind == DeclKind::AliasTemplate)
                return true;
            if (kind == DeclKind::VarTemplate) return !tok_is(s, n.tok + 1, Tok::Less);
            // (A function is no number.)
            const TypeKind wanted = want != 0 && !is_unresolved(s, want) ? canonical_type(s, want).kind : TypeKind::None;
            return (kind == DeclKind::Function || kind == DeclKind::FunctionTemplate) && (wanted == TypeKind::Builtin || wanted == TypeKind::Enum);
        }
        default:
            return false;
    }
}

// Whether "T::template x" at `first` to `end`, which stands for a template, certainly names none.
bool template_name_refused(Sema* s, u32 first, u32 end, Env env) {
    if (env.inst == 0 || end < first + 3 || !tok_is(s, end - 1, Tok::Identifier)) return false;
    const u32 before = kw_at(s, end - 2) == Kw::template_ ? end - 2 : end - 1;
    if (before < first + 2 || !tok_is(s, before - 1, Tok::ColonColon)) return false;
    QualType qualifier = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, first, before - 1, env, &qualifier, &is_namespace, &why)) return why == Why::Substitution;
    if (is_namespace || qualifier == 0 || is_unresolved(s, qualifier)) return false;
    const Type cls = canonical_type(s, qualifier);
    if (cls.kind != TypeKind::Record)
        return cls.kind == TypeKind::Builtin || cls.kind == TypeKind::Pointer || cls.kind == TypeKind::Enum || cls.kind == TypeKind::Array;
    u32 member = 0;
    u32 inst = 0;
    const Found found = lookup_in_class(s, cls.a, cls.d, tok_at(s, end - 1).ident, &member, &inst, &why, 0);
    if (found != Found::Yes) return found == Found::No;
    u32 brought = 0;
    u32 brought_inst = 0;
    if (s->p->decls.data[member].kind == DeclKind::UsingDecl && used_base_member(s, member, inst, &brought, &brought_inst) == Found::Yes)
        member = brought;
    const DeclKind kind = s->p->decls.data[member].kind;
    if (kind == DeclKind::UsingDecl) return false;
    return kind != DeclKind::ClassTemplate && kind != DeclKind::AliasTemplate &&
           !(kind == DeclKind::Class && (s->p->decls.data[member].flags & kDeclHidden));
}

// Whether `node` is "&T::m" where m is an enumerator or a type: nothing that has an address.
static bool address_of_no_object(Sema* s, u32 node, Env env) {
    const Parser* p = s->p;
    while (p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
    if (p->nodes.data[node].kind != NodeKind::Unary || static_cast<Tok>(p->nodes.data[node].op) != Tok::Amp) return false;
    node = p->nodes.data[node].first;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    u32 named = 0;
    u32 named_inst = 0;
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Name || !resolve_name_node(s, node, env, &named, &named_inst) || named == 0) return false;
    const DeclKind kind = p->decls.data[named].kind;
    return kind == DeclKind::Enumerator || kind == DeclKind::Typedef || kind == DeclKind::Class || kind == DeclKind::Enum;
}

// The expression whose address or function the one at `node` gives in more words: "static_cast<int*>(&v)" of an int v, "&*p" and
// "true ? &v : nullptr". 0 where it is none of these.
static u32 address_in_other_words(Sema* s, u32 node, Env env) {
    const Parser* p = s->p;
    while (p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
    const Node& n = p->nodes.data[node];
    if (n.first == 0) return 0;
    const u32 second = p->nodes.data[n.first].next;
    if (n.kind == NodeKind::Unary) {
        u32 inside = n.first;
        while (p->nodes.data[inside].kind == NodeKind::Paren && p->nodes.data[inside].first != 0) inside = p->nodes.data[inside].first;
        const Node& operand = p->nodes.data[inside];
        return static_cast<Tok>(n.op) == Tok::Amp && operand.kind == NodeKind::Unary && static_cast<Tok>(operand.op) == Tok::Star ? operand.first : 0;
    }
    if (n.kind == NodeKind::Conditional && second != 0) {
        Value v = {};
        Why why = Why::None;
        if (!eval_truth_node(s, n.first, env, &v, &why)) return 0;
        return v.bits != 0 ? second : p->nodes.data[second].next;
    }
    if ((n.kind != NodeKind::NamedCast && n.kind != NodeKind::CStyleCast) || second == 0) return 0;
    const Node& type = p->nodes.data[n.first];
    if (type.kind != NodeKind::Type) return 0;
    const QualType to = read_type_id(s, type.tok, type.extra, env);
    if (to == 0 || is_unresolved(s, to) || canonical_type(s, to).kind != TypeKind::Pointer) return 0;
    bool invalid = false;
    const Expr given = unevaluated_expr(s, second, env, &invalid);
    if (invalid || given.type == 0 || is_unresolved(s, given.type)) return 0;
    const bool same = (canonical(s, given.type) & ~kQualMask) == (canonical(s, to) & ~kQualMask) ||
                      canonical(s, canonical_type(s, to).a) == canonical(s, given.type);  // (or a function given by name)
    return same ? second : 0;
}

// One argument written in tokens [first, end). `given_node`, unless 0: the expression itself, a parameter's default, which has no such
// tokens.
bool read_one_arg(Sema* s, u32 first, u32 end, Env env, TArg* out, Why* why, u32 given_node) {
    const Parser* p = s->p;
    *out = {};
    if (given_node == 0 && first >= end) {
        *why = Why::Syntax;
        return false;
    }
    const u32* node = given_node != 0 ? &given_node : p->targ_nodes.find(first);
    if (node != nullptr) {
        // An expression.
        if (*node == 0) {
            *out = dependent_arg(Why::Syntax);
            return true;
        }
        {
            // A parameter that stands for a function or a data member here, passed on: that.
            const Node& passed = p->nodes.data[*node];
            TArg given = {};
            if (passed.kind == NodeKind::Name && passed.ref != 0 && p->decls.data[passed.ref].kind == DeclKind::TemplateValueParam && passed.extra == passed.tok &&
                find_binding(s, env.inst, passed.ref, &given) && given.kind == ArgKind::Value && (given.reserved == kArgFunction || given.reserved == kArgMember || given.reserved == kArgVariable || given.reserved == kArgSubobject || given.reserved == kArgUuid)) {
                *out = given;
                return true;
            }
        }
        {
            // "&X" of a parameter of class type: the object itself here, for a pointer parameter (convert_arg).
            const Node& address = p->nodes.data[*node];
            const Node& operand = address.kind == NodeKind::Unary && static_cast<Tok>(address.op) == Tok::Amp && address.first != 0 ? p->nodes.data[address.first] : address;
            TArg given = {};
            if (&operand != &address && operand.kind == NodeKind::Name && operand.ref != 0 && p->decls.data[operand.ref].kind == DeclKind::TemplateValueParam &&
                operand.extra == operand.tok && find_binding(s, env.inst, operand.ref, &given) && given.kind == ArgKind::Value && given.reserved == kArgObject) {
                *out = given;
                return true;
            }
            // ("&R" of a parameter that is a reference: the address of what it was given.)
            if (&operand != &address && operand.kind == NodeKind::Name && operand.ref != 0 && p->decls.data[operand.ref].kind == DeclKind::TemplateValueParam &&
                operand.extra == operand.tok && find_binding(s, env.inst, operand.ref, &given) && given.kind == ArgKind::Value &&
                (given.reserved == kArgVariable || given.reserved == kArgSubobject) && canonical_type(s, given.type).kind != TypeKind::Pointer &&
                canonical_type(s, given.type).kind != TypeKind::LValueRef) {
                *out = address_of_given(s, given);
                return true;
            }
        }
        if (env.inst != 0) {
            const Node& at = p->nodes.data[*node];
            const bool address = at.kind == NodeKind::Unary && static_cast<Tok>(at.op) == Tok::Amp && at.first != 0;
            if (member_refused_as_arg(s, address ? p->nodes.data[at.first] : at, address, env)) {
                *out = dependent_arg(Why::Substitution);
                return true;
            }
        }
        // "Tester::template Apply", a template the qualifier's class has: given where a template is wanted.
        if (end - first >= 3 && kw_at(s, end - 2) == Kw::template_) {
            u32 tmpl = 0;
            u32 parent = 0;
            if (read_template_name(s, first, end, env, &tmpl, &parent)) {
                out->kind = ArgKind::Template;
                out->value = (u64{parent} << 32) | tmpl;
                return true;
            }
            if (template_name_refused(s, first, end, env)) {
                *out = dependent_arg(Why::Substitution);
                return true;
            }
        }
        // A list in braces, "X<{1, 2}>": made into the parameter's class once that is known (convert_arg).
        if (p->nodes.data[*node].kind == NodeKind::InitList) {
            *out = {};
            out->kind = ArgKind::Value;
            out->reserved = kArgBraced;
            out->value = u64{*node} | (u64{env.inst} << 32);
            return true;
        }
        if (closure_value_arg(s, *node, env, out)) return true;
        // A string literal, for a parameter of a class type made from one.
        if (string_arg(s, p->nodes.data[*node], env, false, out)) return true;
        // A variable, for a parameter that is a reference or a pointer (convert_arg makes it its
        // value for one that is not).
        // (One of a number is its value but for a reference, which few programs have as a parameter.)
        if (static_variable_arg(s, *node, env, out, p->has_reference_parameters != 0)) return true;
        if (subobject_arg(s, *node, env, p->has_reference_parameters != 0, out)) return true;
        if (uuid_arg(s, *node, env, out)) return true;
        Value v = {};
        Why w = Why::None;
        bool evaluated = eval_arg_node(s, *node, env, &v, &w);
        if ((!evaluated && w != Why::Dependent) || (evaluated && v.object != 0)) {
            const u32 same = address_in_other_words(s, *node, env);
            if (same != 0) return read_one_arg(s, first, end, env, out, why, same);
        }
        if (evaluated && v.object != 0) {
            if (computed_address_arg(s, *node, env, out)) return true;
            // An object of a class kept in Sema::const_cells: a parameter's argument passed on.
            if ((v.object & kValuePersist) && v.bits == 0 && v.type != 0) {
                out->kind = ArgKind::Value;
                out->reserved = kArgObject;
                out->type = v.type;
                out->value = v.object;
                note_lambdas_of_object(s, v.object, env, first, end);
            } else {
                *out = dependent_arg(Why::Constant);
            }
            return true;
        }
        const bool null = v.bits == 0 && v.width == 64 && v.is_unsigned;
        if (evaluated && v.type == 0 && (null || may_be_narrow(p, *node))) {
            // (A null pointer that a function gives, "ap<pick(0)>", is no number: of the type the expression has. And so is a number that was
            // written to a member or an element, "ap<made().s>" of a short, for a parameter declared "auto".)
            bool invalid = false;
            const QualType type = unevaluated_type(s, *node, env, &invalid);
            const TypeKind kind = type != 0 && !invalid && !is_unresolved(s, type) ? canonical_type(s, type).kind : TypeKind::None;
            if (v.bits == 0 && kind == TypeKind::Pointer) {
                v.type = canonical(s, type) & ~kQualMask;
                v.width = 64;  // (of a member no initializer names it is a plain 0)
                v.is_unsigned = true;
            }
            if (kind == TypeKind::Builtin || kind == TypeKind::Enum) number_as(s, canonical(s, type) & ~kQualMask, &v);
        }
        if (evaluated) {
            *out = arg_of_value(s, v);
            return true;
        }
        if (given_node == 0 && kw_at(s, first) == Kw::decltype_) {
            // "decltype(x)::ElementType", read as an expression where the parser could not
            // tell that the name is a type: the type, when it names one.
            QualType named = read_type_id(s, first, end, env);
            if (named != 0 && !is_unresolved(s, named)) {
                *out = type_arg(named);
                return true;
            }
        }
        if (given_node == 0 && w != Why::Dependent && p->nodes.data[*node].kind == NodeKind::Name) {
            // A qualified name of a specialization that is written out, where the parser could
            // not tell that the name is a type (a member the specialization takes from a base
            // that is a template's own specialization): "allocator_traits<allocator<int>>::pointer".
            QualType named = read_type_id(s, first, end, env);
            if (named != 0 && !is_unresolved(s, named)) {
                *out = type_arg(named);
                return true;
            }
        }
        // A variable or parameter of a class that converts to a number, "get<Idx>(t)" of an
        // std::integral_constant: what it converts to.
        Why converted_why = Why::None;
        if (w != Why::Dependent && p->nodes.data[*node].kind == NodeKind::Name && eval_node_converted(s, *node, env, &v, &converted_why)) {
            *out = arg_of_value(s, v);
            return true;
        }
        // A variable of a number that is no constant, for a parameter that is a reference to one,
        // "A<n>" of "template <int& V>": the variable itself.
        if (w != Why::Dependent && static_variable_arg(s, *node, env, out, true)) return true;
        if (w != Why::Dependent && computed_address_arg(s, *node, env, out)) return true;
        // An object of a class made here, "V{3}": kept in Sema::const_cells.
        if (w != Why::Dependent && object_value_arg(s, *node, env, out)) {
            note_lambdas_of_object(s, static_cast<u32>(out->value), env, first, end);
            return true;
        }
        const Node& n = p->nodes.data[*node];
        if (w == Why::Dependent && n.kind == NodeKind::Name && n.ref != 0 && p->decls.data[n.ref].kind == DeclKind::TemplateValueParam &&
            n.extra == n.tok) {
            // (Bound to another template's parameter, as an alias's is in a partial
            // specialization's arguments, "A<N, index_sequence<Seq...>>": that parameter. Or to an
            // expression that names one, "A<T, bool_constant<is_x<T>::value>>": that expression,
            // which the alias's own parameter would be taken for a parameter of the specialization's in place of.)
            TArg bound = {};
            if (find_binding(s, env.inst, n.ref, &bound) && (bound.kind == ArgKind::ValueParam || bound.kind == ArgKind::Dependent)) {
                *out = bound;
                return true;
            }
            out->kind = ArgKind::ValueParam;
            out->value = n.ref;
            return true;
        }
        {
            // A function's name, "f" or "&f": its address. The one function of that name
            // where it is declared, not a template's and not a member that needs an object.
            u32 named = *node;
            for (u32 steps = 0; steps < 4; ++steps) {
                const Node& at = p->nodes.data[named];
                bool around = (at.kind == NodeKind::Paren || (at.kind == NodeKind::Unary && static_cast<Tok>(at.op) == Tok::Amp)) && at.first != 0;
                if (!around) break;
                named = at.first;
            }
            const Node& fn_node = p->nodes.data[named];
            u32 fn = fn_node.kind == NodeKind::Name ? fn_node.ref : 0;
            // (Or a static member of a class template's instance, named alone in that instance:
            // "Release<StaticDestroyMixin>()" in TRefCountingMixin<T>.)
            u32 owner = 0;
            if (fn != 0 && p->decls.data[fn].kind == DeclKind::Function && !(p->decls.data[fn].flags & (kDeclTemplated | kDeclSpecialization)) &&
                decl_is_dependent(s, fn) && fn_node.extra == fn_node.tok && env.inst != 0 && p->scopes.data[p->decls.data[fn].scope].kind == ScopeKind::Class) {
                bool outside = false;
                owner = owner_inst(s, fn, env.inst, &outside);
                if (outside || (s->insts.data[owner].flags & (kInstDependent | kInstRaw))) owner = 0;
                if (owner == 0) fn = 0;
            }
            if (fn != 0 && p->decls.data[fn].kind == DeclKind::Function && !(p->decls.data[fn].flags & (kDeclTemplated | kDeclSpecialization)) &&
                (owner != 0 || !decl_is_dependent(s, fn))) {
                const Decl& fd = p->decls.data[fn];
                bool alone = true;
                QualType type = decl_type(s, fn, owner);
                const u32* latest = p->names.find((u64{fd.scope} << 32) | fd.name);
                for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && alone; x = p->decls.data[x].prev_named) {
                    const Decl& other = p->decls.data[x];
                    if (x == fn || other.scope != fd.scope) continue;
                    if (++steps > 16 || (other.kind != DeclKind::Function && other.kind != DeclKind::FunctionTemplate)) alone = false;
                    if (alone && other.kind == DeclKind::FunctionTemplate) alone = false;
                    // (Declared again, with the same type, is the same function.)
                    QualType again = alone ? decl_type(s, x, owner) : 0;
                    if (alone && (again == 0 || type == 0 || is_unresolved(s, again) || is_unresolved(s, type) || canonical(s, again) != canonical(s, type))) alone = false;
                }
                bool is_member = p->scopes.data[fd.scope].kind == ScopeKind::Class;
                bool is_static = false;
                if (is_member) {
                    const DeclSyntax* sx = syntax_or_null(s, member_declaration(s, fn, 0));
                    is_static = sx != nullptr && (sx->extra & kSyntaxStatic) != 0;
                }
                if (alone && type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Function && (!is_member || is_static)) {
                    out->kind = ArgKind::Value;
                    out->reserved = kArgFunction;
                    out->type = type_pointer(s, canonical(s, type) & ~kQualMask);
                    out->value = (u64{owner} << 32) | fn;
                    return true;
                }
            }
            if (function_address_arg(s, *node, env, out, 0)) return true;
        }
        if (w != Why::Dependent && p->nodes.data[*node].kind == NodeKind::Name) {
            // A non-static data member named with no object, "A<T::value>" of a T whose value is
            // one: not a constant, so a failed substitution here.
            u32 named = 0;
            u32 named_inst = 0;
            if (resolve_name_node(s, *node, env, &named, &named_inst) && named != 0 && p->decls.data[named].kind == DeclKind::Field) {
                *out = dependent_arg(Why::Substitution);
                return true;
            }
        }
        if (env.inst != 0 && w != Why::Dependent && address_of_no_object(s, *node, env)) w = Why::Substitution;
        // (A call of a function that is not constexpr, "e<d(T{}, T{})>", or a variable that is no
        // constant: where a template's arguments are substituted, they do not fit.)
        if (env.inst != 0 && w != Why::Dependent && (calls_runtime_function(s, *node, env) || never_constant_node(s, *node, env) == kNeverConstant)) w = Why::Substitution;
        *out = dependent_arg(w == Why::None ? Why::Constant : w);
        return true;
    }
    u32 tmpl = 0;
    u32 parent = 0;
    bool is_template = read_template_name(s, first, end, env, &tmpl, &parent);
    if (is_template) {
        u32 found = p->tok_ref.data[end - 1];
        bool injected = found != 0 && p->decls.data[found].kind == DeclKind::Class;
        if (!injected) {
            out->kind = ArgKind::Template;
            out->value = (u64{parent} << 32) | tmpl;
            return true;
        }
    }
    if (!is_template && end - first >= 3 && kw_at(s, end - 2) == Kw::template_ && template_name_refused(s, first, end, env)) {
        *out = dependent_arg(Why::Substitution);
        return true;
    }
    QualType type = read_type_id(s, first, end, env);
    if (type == 0) {
        *why = Why::Syntax;
        return false;
    }
    *out = type_arg(type);
    if (is_template) {
        // A class template's own name: the class, unless the parameter wants a template.
        out->reserved = 1;
        out->value = (u64{parent} << 32) | tmpl;
    }
    return true;
}

// "I<const int&, n>" of "template <class T, T X>": a constant after a type that is a reference, whose argument at token `first` was
// read as its value: the variable itself (convert_arg makes it its value for a parameter that is not a reference).
static void reference_given_before(Sema* s, u32 first, Env env, u32 first_out, const Array<TArg>& args, TArg* one) {
    bool given = false;
    for (u32 i = first_out; i < args.count && !given; ++i) {
        const TArg& before = args.data[i];
        if (before.kind != ArgKind::Type || before.type == 0 || is_unresolved(s, before.type)) continue;
        const TypeKind kind = canonical_type(s, before.type).kind;
        given = kind == TypeKind::LValueRef || kind == TypeKind::RValueRef;
    }
    const u32* node = given ? s->p->targ_nodes.find(first) : nullptr;
    if (node == nullptr || *node == 0) return;
    TArg variable = {};
    if (static_variable_arg(s, *node, env, &variable, true) || subobject_arg(s, *node, env, true, &variable)) *one = variable;
}

bool read_template_args(Sema* s, u32 less, Env env, Array<TArg>* out, Why* why) {
    u32 end = template_args_end(s, less);
    if (end == 0 || end <= less) {
        *why = Why::Syntax;
        return false;
    }
    u32 t = less + 1;
    u32 first_out = out->count;
    while (t < end) {
        u32 first = t;
        u32 inner_until = 0;  // the tokens before this are inside an argument's own "<...>"
        for (; t < end; ++t) {
            Tok kind = tok_at(s, t).kind;
            if (kind == Tok::Comma) break;
            if (kind == Tok::LParen || kind == Tok::LSquare || kind == Tok::LBrace) {
                t = skip_group(s, t, end) - 1;
            } else if (kind == Tok::Less) {
                u32 after = skip_template_args(s, t);
                if (after != 0 && after <= end + 1 && after > t) {
                    // (Closed by half of a ">>": its last argument's tokens run up to that token.)
                    if (!tok_is(s, after - 1, Tok::Greater)) inner_until = after;
                    t = after - 1;
                }
            }
        }
        u32 stop = min_of(t, end);
        t = stop + 1;
        // ("A<B<Ts...>>": the "..." is B's argument's, not this one's.)
        bool expansion = stop > first && tok_is(s, stop - 1, Tok::Ellipsis) && stop - 1 >= inner_until;
        if (!expansion) {
            TArg one = {};
            if (!read_one_arg(s, first, stop, env, &one, why)) return false;
            if (one.kind == ArgKind::Value && one.reserved == 0 && s->p->has_reference_parameters == 0) reference_given_before(s, first, env, first_out, *out, &one);
            // (One function was read where an inline namespace gives another of the name: several too.)
            if (one.kind == ArgKind::Dependent || (one.kind == ArgKind::Value && one.reserved == kArgFunction)) {
                // (Functions of several types by one name: kept, for the parameter given them.)
                const u32* named = s->p->targ_nodes.find(first);
                TArg set = {};
                if (named != nullptr && *named != 0 && !(stop - first >= 3 && kw_at(s, stop - 2) == Kw::template_) &&
                    overloads_arg(s, *named, env, one.kind == ArgKind::Value, &set))
                    one = set;
            }
            if (one.kind == ArgKind::Dependent && out->count > first_out && out->data[out->count - 1].kind == ArgKind::Type) {
                // ("template <typename T, T> struct Helper;" given "Helper<void (C::*)(int), &C::f>":
                // the member function of the type before it, of those of that name.)
                QualType before = out->data[out->count - 1].type;
                const Type bt = before != 0 && !is_unresolved(s, before) ? canonical_type(s, before) : Type{};
                const u32* node = s->p->targ_nodes.find(first);
                TArg chosen = {};
                // (Or "Helper<void (*)(int), &C::f>" of a static member function, or a function of a
                // namespace: the one of the pointer's function type.)
                if ((bt.kind == TypeKind::MemberPointer || bt.kind == TypeKind::Pointer) && canonical_type(s, bt.a).kind == TypeKind::Function && node != nullptr && *node != 0) {
                    bool found = function_address_to(s, *node, env, canonical(s, bt.a) & ~kQualMask, &chosen, 0);
                    // (Or none of them is of that type: the arguments do not fit.)
                    if ((found && chosen.kind == ArgKind::Value) || (!found && chosen.kind == ArgKind::Dependent && chosen.value == static_cast<u64>(Why::Substitution))) one = chosen;
                }
            }
            out->push(one);
            continue;
        }
        --stop;
        u32 packs[8] = {};
        u32 found = 0;
        u32 count = 0;
        // (Not the packs an expansion inside opens: "_Meta_push_front<_List1<_Lists...>, _Items>..."
        // expands _Items alone.)
        if (find_packs_in(s, first, stop, env, packs, 8, &found, &count, true, false, true)) {
            for (u32 i = 0; i < count; ++i) {
                pack_begin(s, packs, found, env, i);
                TArg one = {};
                bool ok = read_one_arg(s, first, stop, env, &one, why);
                pack_end(s, found);
                if (!ok) return false;
                out->push(one);
            }
        } else {
            // Packs with elements of their own that are not as many: the expansion is ill-formed, a substitution failure,
            // [temp.variadic]/7 ("void_t<pair<Ts, Us>...>" with three Ts and two Us).
            if (found >= 2 && found <= 8) {
                bool known = true;
                u32 length = 0;
                bool differ = false;
                for (u32 i = 0; i < found && known; ++i) {
                    TArg bound = {};
                    known = find_binding(s, env.inst, packs[i], &bound) && bound.kind == ArgKind::Pack;
                    for (u32 k = 0; k < (known ? pack_count(bound) : 0); ++k) known = known && s->targs.data[pack_first(bound) + k].kind != ArgKind::Expansion;
                    if (!known) break;
                    if (i != 0 && pack_count(bound) != length) differ = true;
                    length = pack_count(bound);
                }
                if (known && differ) {
                    *why = Why::Substitution;
                    return false;
                }
            }
            // The packs have no arguments yet: the pattern is kept, for deduction. A pack that
            // is bound to another's expansion ("Seq..." given to an alias's "V...") is read as
            // that pattern, so the expansion names the other's parameters and not this one's.
            // (Or to arguments before that expansion, "F, R..." given to "Vs..." of "template
            // <size_t... Vs> using XS = IS<size_t, Vs...>": the pattern for each of them first.)
            u32 leading = 0;
            const bool forwarded = packs_forwarded(s, packs, found, env, &leading);
            for (u32 k = 0; k < leading && forwarded; ++k) {
                pack_begin(s, packs, found, env, k);
                TArg one = {};
                bool ok = read_one_arg(s, first, stop, env, &one, why);
                pack_end(s, found);
                if (!ok) return false;
                out->push(one);
            }
            if (forwarded) forwarded_begin(s, packs, found, env);
            TArg pattern = {};
            bool read = read_one_arg(s, first, stop, env, &pattern, why);
            if (forwarded) pack_end(s, found);
            if (!read) return false;
            TArg one = {};
            one.kind = ArgKind::Expansion;
            one.value = s->targs.push(pattern);
            out->push(one);
        }
    }
    return true;
}

// Whether a parameter of `tmpl` written with a concept, "template <C T>", is known not to take what instance `inst` has for it.
static bool params_refuse(Sema* s, u32 tmpl, u32 inst, Env env) {
    u32 params[kMaxParams] = {};
    const u32 count = template_params(s, tmpl, params, kMaxParams);
    const Inst in = s->insts.data[inst];
    for (u32 i = 0; i < count && i < in.arg_count; ++i) {
        if (is_constrained_param(s, params[i]) && param_constraint_holds(s, params[i], s->targs.data[in.first_arg + i], env) == 0) return true;
    }
    return false;
}

// Whether the requires-clause of variable template `tmpl`, or a concept its parameters are written with, is known not to hold for instance `inst`.
static bool variable_clause_fails(Sema* s, u32 tmpl, u32 inst) {
    const u32 clause = leading_requires(s, tmpl);
    u32 params[kMaxParams] = {};
    const u32 count = template_params(s, tmpl, params, kMaxParams);
    bool constrained = clause != 0;
    for (u32 i = 0; i < count && !constrained; ++i) constrained = is_constrained_param(s, params[i]);
    if (!constrained) return false;
    const Inst in = s->insts.data[inst];
    Temp temp = temp_begin(&s->scratch);
    TArg* binds = push_array<TArg>(&s->scratch, in.arg_count + 1);
    for (u32 i = 0; i < in.arg_count; ++i) binds[i] = s->targs.data[in.first_arg + i];
    const u32 bound = temp_inst(s, tmpl, in.parent, binds, in.arg_count);
    temp_end(temp);
    const Env env = {bound, s->p->decls.data[tmpl].target};
    s->insts.data[bound].pattern = env.of;
    return (clause != 0 && clause_holds(s, clause, env) == 0) || params_refuse(s, tmpl, inst, env);
}

// Whether the requires-clause of alias template `tmpl` is known not to hold for instance `inst`
// (one with known arguments). Checked once for each instance.
static bool alias_clause_fails(Sema* s, u32 tmpl, u32 inst) {
    u8 flags = s->insts.data[inst].flags;
    if (flags & kInstDependent) return false;
    if (!(flags & kInstClauseDone)) {
        s->insts.data[inst].flags |= kInstClauseDone;
        u32 clause = leading_requires(s, tmpl);
        const Env env = {inst, s->insts.data[inst].pattern};
        if ((clause != 0 && clause_holds(s, clause, env) == 0) || params_refuse(s, tmpl, inst, env)) s->insts.data[inst].why = Why::Substitution;
    }
    return s->insts.data[inst].why == Why::Substitution;
}

// Whether the requires-clause of class template `tmpl` is known not to hold for instance `inst`
// (one with known arguments): such a specialization is not formed, [temp.names]/8. Checked once
// for each instance.
static bool class_clause_fails(Sema* s, u32 tmpl, u32 inst) {
    u8 flags = s->insts.data[inst].flags;
    if (flags & (kInstDependent | kInstRaw)) return false;
    if (!(flags & kInstClauseDone)) {
        s->insts.data[inst].flags |= kInstClauseDone;
        u32 clause = leading_requires(s, tmpl);
        u32 params[64] = {};
        u32 param_count = template_params(s, tmpl, params, 64);
        bool constrained = false;
        for (u32 i = 0; i < param_count; ++i) constrained = constrained || is_constrained_param(s, params[i]);
        if (clause != 0 || constrained) {
            // (With the primary template's parameters bound to the arguments, as a partial
            // specialization's clause is read: the instance's own definition is not chosen yet.)
            const Inst in = s->insts.data[inst];
            Temp temp = temp_begin(&s->scratch);
            TArg* binds = push_array<TArg>(&s->scratch, in.arg_count + 1);
            for (u32 i = 0; i < in.arg_count; ++i) binds[i] = s->targs.data[in.first_arg + i];
            u32 bound = temp_inst(s, tmpl, in.parent, binds, in.arg_count);
            u32 pattern = s->p->decls.data[tmpl].target;
            s->insts.data[bound].pattern = pattern;
            temp_end(temp);
            if (clause_holds(s, clause, Env{bound, pattern}) == 0) {
                s->insts.data[inst].flags |= kInstClauseFails;
                keep_unmet_clause(s, clause, tmpl, in.parent, pattern, s->targs.data + in.first_arg, in.arg_count);
            }
            // ("template <std::semiregular S> class move_sentinel": each parameter written with a
            // concept takes what it is given.)
            for (u32 i = 0; i < param_count && i < in.arg_count; ++i) {
                if (!is_constrained_param(s, params[i])) continue;
                if (param_constraint_holds(s, params[i], s->targs.data[in.first_arg + i], Env{bound, pattern}) == 0) {
                    s->insts.data[inst].flags |= kInstClauseFails;
                    keep_unmet(s, tmpl, in.parent, pattern, 0, i, s->targs.data + in.first_arg, in.arg_count);
                }
            }
        }
    }
    return (s->insts.data[inst].flags & kInstClauseFails) != 0;
}

// The arguments written for a template template parameter's template, then the defaults its own
// parameters declare for the ones left out: false where one has none, or is not a type that
// names no parameter.
bool ttp_default_args(Sema* s, u32 ttp, u32 inst, const TArg* args, u32 count, Array<TArg>* out) {
    const Parser* p = s->p;
    u32 params[kMaxParams];  // plain-data-ok: template_params fills `n`
    u32 n = template_params(s, ttp, params, kMaxParams);
    if (n <= count) return false;
    for (u32 i = 0; i < n; ++i) {
        if (i < count) {
            out->push(args[i]);
            continue;
        }
        const Decl& pd = p->decls.data[params[i]];
        const DeclSyntax* sx = syntax_or_null(s, params[i]);
        if ((pd.kind != DeclKind::TemplateTypeParam && pd.kind != DeclKind::TemplateTemplateParam) || (pd.flags & kDeclPack) || sx == nullptr || sx->spec_first == 0) return false;
        // (Read with the earlier parameters bound to what they were given: "class = T *".)
        Env env = {temp_inst(s, ttp, inst, out->data, out->count), params[i]};
        if (pd.kind == DeclKind::TemplateTemplateParam) {
            u32 tmpl = 0;
            u32 tmpl_parent = 0;
            if (!read_template_name(s, sx->spec_first, sx->spec_end, env, &tmpl, &tmpl_parent)) return false;
            TArg made = {};
            made.kind = ArgKind::Template;
            made.value = (u64{tmpl_parent} << 32) | tmpl;
            out->push(made);
            continue;
        }
        QualType type = read_type_id(s, sx->spec_first, sx->spec_end, env);
        if (type == 0 || is_unresolved(s, type)) return false;
        out->push(type_arg(canonical(s, type)));
    }
    return true;
}

QualType apply_template(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count, u32 tok) {
    const Parser* p = s->p;
    DeclKind kind = p->decls.data[tmpl].kind;
    if (kind == DeclKind::ClassTemplate && (p->decls.data[tmpl].flags & kDeclHidden)) return builtin_template(s, tmpl, args, count, tok);
    if (kind == DeclKind::TemplateTemplateParam) {
        // A template parameter with no argument: only a name for deduction to match.
        u32 inst = intern_inst(s, tmpl, 0, args, count, kInstDependent | kInstRaw, count);
        return type_record(s, tmpl, inst);
    }
    if (kind != DeclKind::ClassTemplate && kind != DeclKind::AliasTemplate) return type_unresolved(s, Why::Template, tok);
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> bound = {};
    bound.init(&s->scratch, 8);
    bool raw = false;
    Why why = Why::None;
    QualType result = 0;
    if (!bind_args(s, tmpl, parent, args, count, &bound, &raw, &why)) {
        result = type_unresolved(s, why == Why::None ? Why::Template : why, tok);
    } else {
        Why unknown = raw ? Why::Dependent : args_why(s, bound.data, bound.count);
        if (parent != 0 && (s->insts.data[parent].flags & kInstDependent) && unknown == Why::None) unknown = Why::Dependent;
        u8 flags = static_cast<u8>((unknown != Why::None ? kInstDependent : 0) | (raw ? kInstRaw : 0));
        if (unknown == Why::Substitution) {
            // An argument that cannot be formed: so is what names it.
            result = type_unresolved(s, Why::Substitution, tok);
        } else if (kind == DeclKind::AliasTemplate) {
            if (raw) {
                result = type_unresolved(s, Why::Dependent, tok);
            } else {
                // An alias stands for its type: read with the arguments, known or not.
                u32 inst = intern_inst(s, tmpl, parent, bound.data, bound.count, flags, count);
                u32 alias = s->insts.data[inst].pattern;
                if (alias_clause_fails(s, tmpl, inst)) {
                    // "template <class T> requires C<T> using A = T;": no type where C<T> does
                    // not hold, [temp.alias]/2 by way of [temp.names]/9.
                    result = type_unresolved(s, Why::Substitution, tok);
                } else {
                    result = alias != 0 ? decl_type(s, alias, inst) : 0;
                    if (result == 0) result = type_unresolved(s, Why::Syntax, tok);
                }
            }
        } else {
            u32 inst = intern_inst(s, tmpl, parent, bound.data, bound.count, flags, count);
            // ("template <class V, size_t N> requires (N > 0) class adjacent_view": no
            // adjacent_view<V, 0>.)
            if (class_clause_fails(s, tmpl, inst)) {
                result = type_unresolved(s, Why::Substitution, tok);
            } else {
                result = type_record(s, p->decls.data[tmpl].target, inst);
            }
        }
    }
    temp_end(temp);
    return result;
}

// Fills Sema::outside_templates the first time: the member class templates declared outside their
// class with a definition, and the classes that specialize a member class of a template for one
// instance, "template <> struct A<int>::B { ... };".
static void gather_outside_templates(Sema* s) {
    if (s->outside_templates_built) return;
    s->outside_templates_built = true;
    const Parser* p = s->p;
    for (u32 x : noted_decls(s)) {
        const Decl& xd = p->decls.data[x];
        if (xd.target == 0 || xd.scope == 0 || p->scopes.data[xd.scope].kind != ScopeKind::Class || (xd.flags & (kDeclHidden | kDeclFriend))) continue;
        if (xd.kind != DeclKind::ClassTemplate || xd.parent == p->scopes.data[xd.scope].owner || !(p->decls.data[xd.target].flags & kDeclDefinition)) continue;
        s->outside_templates.push(x);
    }
}

// Whether the class or class template `x`, declared outside its class, names the instance `parent`
// in its qualifier, the "A<int>::" of "struct A<int>::B".
static bool declared_for_instance(Sema* s, u32 x, u32 parent) {
    // The qualifier is written between the "struct" and the name.
    const u32 name = s->p->decls.data[x].tok;
    if (name < 3 || !tok_is(s, name - 1, Tok::ColonColon)) return false;
    u32 head = name - 1;
    for (u32 back = 0; head > 0 && back < 64; ++back) {
        Kw k = kw_at(s, head - 1);
        if (k == Kw::class_ || k == Kw::struct_ || k == Kw::union_) break;
        --head;
    }
    // ("struct __declspec(dllexport) A<int>::B": the qualifier follows the attributes.)
    while (head < name - 1 && (kw_at(s, head) == Kw::declspec || kw_at(s, head) == Kw::attribute || kw_at(s, head) == Kw::alignas_ || tok_is(s, head, Tok::LSquare))) {
        head = skip_attribute(s, head, name - 1);
    }
    if (head == 0 || head >= name - 1) return false;
    QualType type = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, head, name - 1, Env{0, x}, &type, &is_namespace, &why) || is_namespace || type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    return c.kind == TypeKind::Record && c.d == parent;
}

// For a member class template `tmpl` of a class template's instance `parent`: the template the
// program writes for that instance alone, "template <> template <class U> struct A<int>::B
// { ... };" (a ClassTemplate declared outside the class, whose qualifier names `parent`), with a
// definition. 0 if there is none.
static u32 member_class_template_specialization(Sema* s, u32 tmpl, u32 parent) {
    const Parser* p = s->p;
    if (parent == 0 || p->decls.data[tmpl].kind != DeclKind::ClassTemplate) return 0;
    const Decl& primary = p->decls.data[tmpl];
    if (primary.scope == 0 || p->scopes.data[primary.scope].kind != ScopeKind::Class) return 0;
    gather_outside_templates(s);
    for (u32 x : s->outside_templates) {
        const Decl& xd = p->decls.data[x];
        if (x == tmpl || xd.kind != DeclKind::ClassTemplate || xd.name != primary.name) continue;
        // (A partial specialization's, "template <> template <class U> struct A<int*>::B { ... };", is filed with the template's own.)
        if (xd.scope != primary.scope && p->decls.data[p->scopes.data[xd.scope].owner].name != p->decls.data[p->scopes.data[primary.scope].owner].name) continue;
        if (declared_for_instance(s, x, parent)) return x;
    }
    return 0;
}

bool inst_complete(Sema* s, u32 inst, Why* why) {
    const Parser* p = s->p;
    {
        Inst* in = &s->insts.data[inst];
        if (in->flags & kInstChosen) {
            *why = in->why;
            return in->pattern != 0;
        }
        if (in->flags & kInstDependent) {
            *why = Why::Dependent;
            return false;
        }
        if (in->flags & kInstBusy) {
            *why = Why::Cycle;
            return false;
        }
        in->flags |= kInstBusy;
    }
    if (s->depth > kMostLevels) {
        instance_too_deep(s, s->insts.data[inst].tmpl);
        return fail_inst(s, inst, Why::Cycle, why);
    }
    const Inst copy = s->insts.data[inst];
    const TemplateInfo* ti = info_or_null(s, copy.tmpl);
    if (ti == nullptr) return fail_inst(s, inst, Why::Template, why);
    ++s->depth;
    Match chosen = {};
    Why reason = Why::None;
    bool ambiguous = false;
    Found found = choose_spec(s, ti, copy.parent, s->targs.data + copy.first_arg, copy.arg_count, DeclKind::Class, &chosen, &ambiguous, &reason);
    --s->depth;
    if (found != Found::Yes) return fail_inst(s, inst, reason == Why::None ? Why::Template : reason, why);
    u32 pattern = 0;
    u32 first_bind = copy.first_arg;
    u32 bind_count = copy.arg_count;
    if (chosen.spec != 0) {
        pattern = tag_definition(s, chosen.spec);
        if (pattern != 0 && !(p->decls.data[pattern].flags & kDeclSpecialization)) pattern = 0;
        if (pattern == 0 && (p->decls.data[chosen.spec].flags & kDeclDefinition)) pattern = chosen.spec;
        if (pattern == 0) {
            // Declared here, defined in another declaration of the same specialization.
            for (u32 spec = ti->first_spec; spec != 0 && pattern == 0; spec = s->link.data[spec]) {
                if (!(p->decls.data[spec].flags & kDeclDefinition) || p->decls.data[spec].kind != DeclKind::Class) continue;
                Match other = {};
                Why w = Why::None;
                if (match_spec(s, ti->key, copy.parent, s->targs.data + copy.first_arg, copy.arg_count, spec, &other, &w) == Found::Yes &&
                    at_least_as_specialized(s, other, chosen) && at_least_as_specialized(s, chosen, other)) {
                    pattern = spec;
                    chosen = other;
                }
            }
        }
        first_bind = chosen.first_bind;
        bind_count = chosen.bind_count;
    } else if (u32 own = member_class_template_specialization(s, copy.tmpl, copy.parent); own != 0) {
        // A member class template the program defines for one instance of the class around it,
        // "template <> template <class U> struct A<int>::B { ... }": that definition.
        pattern = p->decls.data[own].target;
    } else if (ti->definition != 0) {
        pattern = p->decls.data[ti->definition].target;
        // (Another instance's is not this one's: the one written for none.)
        for (u32 x = ti->first_decl; x != 0 && (p->decls.data[pattern].reserved & kClassTemplateForInstance); x = s->link.data[x]) {
            const u32 target = p->decls.data[x].kind == DeclKind::ClassTemplate ? p->decls.data[x].target : 0;
            if (target != 0 && (p->decls.data[target].flags & kDeclDefinition) && !(p->decls.data[target].reserved & kClassTemplateForInstance)) pattern = target;
        }
        if (p->decls.data[pattern].reserved & kClassTemplateForInstance) pattern = 0;
    }
    if (pattern == 0) return fail_inst(s, inst, Why::Incomplete, why);
    Inst* in = &s->insts.data[inst];
    in->pattern = pattern;
    in->first_bind = first_bind;
    in->bind_count = bind_count;
    in->flags = static_cast<u8>((in->flags & ~kInstBusy) | kInstChosen | (ambiguous ? kInstAmbiguous : 0));
    Entity made = {p->decls.data[in->tmpl].target, inst};
    s->completed.push(made);
    info_of(s, pattern, inst)->state |= kInfoListed;
    return true;
}

// Member class `cls` of instance `inst` as a key: by its name and those of the classes between it and the template's, so that
// "A<int>::N" and "A<int>::C::N" are two. (Not by its scope: "A<int*>::N" is found in the general template's, where a
// partial specialization declares its own.)
static u64 member_class_key(const Sema* s, u32 cls, u32 inst) {
    const Parser* p = s->p;
    u64 key = hash_u64((u64{inst} << 32) | p->decls.data[cls].name);
    for (u32 scope = p->decls.data[cls].scope; p->scopes.data[scope].kind == ScopeKind::Class;) {
        const u32 owner = p->scopes.data[scope].owner;
        const Decl& od = p->decls.data[owner];
        if (owner == 0 || (od.flags & (kDeclTemplated | kDeclSpecialization))) break;
        key = hash_u64(key ^ od.name);
        scope = od.scope;
    }
    return key;
}

// For member class `cls` of a class template's instance `inst`: the definition the program writes for that instance
// alone, "template <> struct A<int>::N { ... };". 0 if there is none.
static u32 member_class_specialization(Sema* s, u32 cls, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[cls];
    if (d.name == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class || d.parent != p->scopes.data[d.scope].owner) return 0;
    if (!s->member_classes_built) {
        // (Gathered once, by name: they are asked for with every member class of every instance.)
        s->member_classes_built = true;
        for (u32 x : noted_decls(s)) {
            const Decl& xd = p->decls.data[x];
            if ((xd.kind != DeclKind::Class && xd.kind != DeclKind::Enum) || xd.name == 0 || !(xd.flags & kDeclDefinition) || (xd.flags & (kDeclHidden | kDeclFriend))) continue;
            if (p->scopes.data[xd.scope].kind != ScopeKind::Class || xd.parent == p->scopes.data[xd.scope].owner) continue;
            u32* head = s->member_class_next.find_or_add(xd.name, 0);
            s->outside_list.push(Entity{x, *head});
            *head = static_cast<u32>(s->outside_list.count);
            s->member_class_next_all.put(xd.name, *head);
        }
    }
    const u64 key = member_class_key(s, cls, inst);
    for (;;) {
        if (const u32* known = s->member_class_insts.find(key)) return *known != cls ? *known : 0;
        const u32* next = s->member_class_next.find(d.name);
        if (next == nullptr || *next == 0) return 0;
        const Entity one = s->outside_list.data[*next - 1];
        // (Passed before its qualifier is read, which may ask here again.)
        s->member_class_next.put(d.name, one.inst);
        if (const u32 named = member_class_qualifier(s, one.decl); named != 0) s->member_class_insts.put(member_class_key(s, one.decl, named), one.decl);
    }
}

// The definition of member class or enum `decl` that instance `inst` has, where `found` is one of that name: one the program writes for
// another instance alone is not. Then the one written for none, "template <class T> enum class A<T>::E : int { a };", or 0.
static u32 definition_of_no_other(Sema* s, u32 decl, u32 found) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (found == 0 || d.name == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class) return found;
    const Decl& fd = p->decls.data[found];
    if (fd.parent == p->scopes.data[fd.scope].owner || member_class_qualifier(s, found) == 0) return found;
    const u32* head = s->member_class_next_all.find(d.name);
    for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
        const u32 x = s->outside_list.data[at - 1].decl;
        const Decl& xd = p->decls.data[x];
        if (xd.kind == d.kind && xd.scope == d.scope && member_class_qualifier(s, x) == 0) return x;
    }
    return 0;
}

u32 enum_definition_in(Sema* s, u32 decl, u32 inst) {
    const u32 found = tag_definition(s, decl);
    if (inst == 0 || (s->insts.data[inst].flags & (kInstDependent | kInstRaw))) return found;
    if (const u32 own = member_class_specialization(s, decl, inst); own != 0) return own;
    const u32 general = definition_of_no_other(s, decl, found);
    return general != 0 || found == 0 ? general : decl;
}

bool instance_of_no_definition(Sema* s, u32 inst) {
    const Inst& in = s->insts.data[inst];
    if ((in.flags & (kInstDependent | kInstRaw)) || in.tmpl == 0 || s->p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate) return false;
    const TemplateInfo* ti = info_or_null(s, in.tmpl);
    if (ti == nullptr) return false;
    if (ti->definition != 0) {
        // ("template <> class X<int>;" and nothing more: X<int> has no definition, though X has one. Asked only where
        // some specialization is declared and not defined, so that no other class is made by asking.)
        bool declared_only = false;
        for (u32 spec = ti->first_spec; spec != 0 && !declared_only; spec = s->link.data[spec]) {
            // (A full specialization's: a partial one may have been chosen here because a substitution that should fail did not.)
            u32 own[1];  // plain-data-ok: template_params fills what it counts
            declared_only = s->p->decls.data[spec].kind == DeclKind::Class && !(s->p->decls.data[spec].flags & kDeclDefinition) && tag_definition(s, spec) == 0 &&
                            template_params(s, spec, own, 1) == 0;
        }
        Why why = Why::None;
        return declared_only && !inst_complete(s, inst, &why) && why == Why::Incomplete;
    }
    // (The definition found for the name may be a partial specialization's.)
    const u32 defined = tag_definition(s, s->p->decls.data[in.tmpl].target);
    if (defined != 0 && !(s->p->decls.data[defined].flags & kDeclSpecialization)) return false;
    if (ti->first_spec == 0) return true;
    // ("template <class T> struct Only; template <class T> struct Only<T*> {}; Only<int> b;": no specialization takes these.)
    Why why = Why::None;
    return !inst_complete(s, inst, &why) && why == Why::Incomplete;
}

bool class_pattern(Sema* s, u32 decl, u32 inst, u32* def, u32* member_inst, Why* why) {
    const Parser* p = s->p;
    if (decl == 0) {
        // (A lambda's closure as a base, which has no class: BaseSpec.)
        *why = Why::Incomplete;
        return false;
    }
    if (inst != 0) {
        const Inst& in = s->insts.data[inst];
        if (in.flags & kInstDependent) {
            *why = Why::Dependent;
            return false;
        }
        if (in.tmpl != 0 && p->decls.data[in.tmpl].kind == DeclKind::ClassTemplate && p->decls.data[in.tmpl].target == decl) {
            if (!inst_complete(s, inst, why)) return false;
            *def = s->insts.data[inst].pattern;
            *member_inst = inst;
            return true;
        }
    }
    u32 found = tag_definition(s, decl);
    if (inst != 0 && !(s->insts.data[inst].flags & (kInstDependent | kInstRaw))) {
        const u32 own = member_class_specialization(s, decl, inst);
        if (own != 0) {
            found = own;
        } else if (found != decl) {
            found = definition_of_no_other(s, decl, found);
        }
    }
    if (found == 0) {
        *why = Why::Incomplete;
        return false;
    }
    *def = found;
    *member_inst = inst;
    if (inst != 0) {
        // A class inside an instance: its definition is needed now, which is when clang makes it.
        DeclInfo* info = info_of(s, found, inst);
        if (!(info->state & kInfoListed)) {
            info->state |= kInfoListed;
            Entity made = {decl, inst};
            s->completed.push(made);
        }
    }
    return true;
}

// Unreal's TModels_V<Concept, Args...>, the variable template at namespace scope: whether the
// concept's Requires<Args...> can be named, which the template asks by overload resolution on
// the address of that member. Answered directly: 1 with *out, 0 with *why, -1 if `tmpl` is not
// that template.
static int models_value(Sema* s, u32 tmpl, const TArg* args, u32 count, Value* out, Why* why) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[tmpl];
    if (d.name == 0 || d.name >= kNameSpecial || count == 0 || args[0].kind != ArgKind::Type) return -1;
    if (p->scopes.data[d.scope].kind != ScopeKind::Namespace || p->scopes.data[d.scope].parent != 0) return -1;
    if (!str_eq(ident_text(s, d.name), str_lit("TModels_V"))) return -1;
    u64 key = hash_u64(canonical(s, args[0].type));
    for (u32 i = 1; i < count; ++i) {
        if (args[i].kind != ArgKind::Type) return -1;
        key = hash_u64(key ^ (u64{canonical(s, args[i].type)} << 8) ^ i);
    }
    int holds = 0;
    if (const u64* known = s->models.find(key)) {
        if (*known == 3) {
            // Asked about while it is being worked out: a variable is not a constant inside its
            // own initializer, so whatever asks (a template's enable_if, as a rule) fails to
            // substitute, and the question is answered without it.
            *why = Why::Substitution;
            ++s->models_cut;
            return 0;
        }
        holds = static_cast<int>(*known) - 1;
    } else {
        // One many concepts deep gets no answer.
        if (unevaluated_too_deep(s)) {
            *why = Why::Constraint;
            return 0;
        }
        s->models.put(key, 3);
        holds = requires_member_models(s, args[0].type, args + 1, count - 1);
        s->models.put(key, static_cast<u64>(holds + 1));
    }
    if (holds < 0) {
        *why = Why::Constraint;
        return 0;
    }
    *out = {};
    out->bits = static_cast<u64>(holds);
    out->width = 32;
    out->type = type_builtin(s, Builtin::Bool);
    return 1;
}

// Whether the parameter type `pattern`, which names template parameters, certainly cannot be
// made the type `given` whatever those parameters are: where both are written out the same way
// down to something that differs in kind. "TArray<T*, A>" is not "TArray<FVector, B>";
// "TVector<double, d>" is not "TVector<float, 3>". Inside a specialization's arguments the
// types must be the very ones (no base stands for a class there).
// `exact`: inside a specialization's arguments, where the qualifiers must be the very ones too
// ("TArray<V*, A>&" given a TArray<const V*>): a type that is not a template parameter, written
// with other qualifiers than the given type's, differs, and so does one written with a
// qualifier the given type lacks.
static bool differs_in(Sema* s, QualType pattern, QualType given, u32 depth, bool exact) {
    if (depth > 6 || pattern == 0 || given == 0 || is_unresolved(s, given)) return false;
    const Type pc = type_of(s, canonical(s, pattern));
    const Type gc = canonical_type(s, given);
    if (exact) {
        u32 pq = qt_quals(canonical(s, pattern)) & (kQualConst | kQualVolatile);
        u32 gq = qt_quals(canonical(s, given)) & (kQualConst | kQualVolatile);
        if ((pq & ~gq) != 0) return true;
        bool concrete = pc.kind == TypeKind::Builtin || pc.kind == TypeKind::Enum || pc.kind == TypeKind::Pointer || pc.kind == TypeKind::Record;
        if (pq != gq && concrete) return true;
    }
    switch (pc.kind) {
        case TypeKind::Pointer:
            if (gc.kind != TypeKind::Pointer) return true;
            return differs_in(s, pc.a, gc.a, depth + 1, exact);
        case TypeKind::LValueRef:
        case TypeKind::RValueRef: {
            // (A template's argument is the reference itself: "elements_of<G&, U>" given an
            // elements_of<G&&, A>. Not "T&&" given an lvalue reference, which T may make.)
            if (!exact) return false;
            if (gc.kind != TypeKind::LValueRef && gc.kind != TypeKind::RValueRef) return true;
            if (gc.kind != pc.kind) return pc.kind == TypeKind::LValueRef || type_of(s, canonical(s, pc.a)).kind != TypeKind::Param;
            return differs_in(s, pc.a, gc.a, depth + 1, true);
        }
        case TypeKind::Function: {
            // (A member function's type, "R (C::*)() const" given an "int (C::*)(int) const":
            // as many parameters, each and the result not certainly another type.)
            if (gc.kind != TypeKind::Function) return true;
            // (Its cv- and ref-qualifiers are part of it, and one that does not throw is not made of one that may.)
            if ((pc.flags ^ gc.flags) & (kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue)) return true;
            if ((pc.flags & kTypeNoexcept) && !(gc.flags & (kTypeNoexcept | kTypeNoexceptParam))) return true;
            if ((pc.flags & kTypeVariadic) != (gc.flags & kTypeVariadic)) return false;
            for (u32 i = 0; i < pc.c; ++i) {
                if (type_of(s, canonical(s, s->type_lists.data[pc.b + i])).kind == TypeKind::PackExpansion) return false;
            }
            if (pc.c != gc.c) return true;
            if (differs_in(s, pc.a, gc.a, depth + 1, false)) return true;
            for (u32 i = 0; i < pc.c; ++i) {
                if (differs_in(s, s->type_lists.data[pc.b + i], s->type_lists.data[gc.b + i], depth + 1, false)) return true;
            }
            return false;
        }
        case TypeKind::Builtin:
            return gc.kind != TypeKind::Builtin || gc.builtin != pc.builtin;
        case TypeKind::Enum:
            return gc.kind != TypeKind::Enum || gc.a != pc.a;
        case TypeKind::Record: {
            if (gc.kind != TypeKind::Record) return true;
            if (pc.d == 0) return gc.d != 0 || gc.a != pc.a;
            const Inst& pi = s->insts.data[pc.d];
            if (pi.tmpl == 0) return false;
            if (gc.d == 0 || s->insts.data[gc.d].tmpl != pi.tmpl) return true;
            const Inst& gi = s->insts.data[gc.d];
            if ((pi.flags & kInstRaw) && !(gi.flags & kInstRaw)) {
                // "A<T, Ts...>" as written, given an A with fewer arguments than are written
                // before the pack ("A<>"): no T it could be.
                u32 least = 0;
                for (u32 i = 0; i < pi.arg_count; ++i) least += s->targs.data[pi.first_arg + i].kind != ArgKind::Expansion;
                u32 has = 0;
                for (u32 i = 0; i < gi.arg_count; ++i) {
                    const TArg& ga = s->targs.data[gi.first_arg + i];
                    has += ga.kind == ArgKind::Pack ? static_cast<u32>(ga.value) : 1u;
                }
                if (has < least) return true;
                // (And each argument written before the pack, against the one in its place:
                // "TArray<const E, Args...>" given a TArray<int, FAlloc> has no E.)
                bool flat = true;
                for (u32 i = 0; i < gi.arg_count && flat; ++i) flat = s->targs.data[gi.first_arg + i].kind != ArgKind::Pack;
                for (u32 i = 0; flat && i < pi.arg_count && i < gi.arg_count; ++i) {
                    const TArg& pa = s->targs.data[pi.first_arg + i];
                    const TArg& ga = s->targs.data[gi.first_arg + i];
                    if (pa.kind == ArgKind::Expansion) break;
                    if (pa.kind == ArgKind::Type && ga.kind == ArgKind::Type && differs_in(s, pa.type, ga.type, depth + 1, true)) return true;
                }
            }
            if ((pi.flags & kInstRaw) || (gi.flags & kInstRaw) || pi.arg_count != gi.arg_count) return false;
            for (u32 i = 0; i < pi.arg_count; ++i) {
                const TArg& pa = s->targs.data[pi.first_arg + i];
                const TArg& ga = s->targs.data[gi.first_arg + i];
                if (pa.kind == ArgKind::Pack && ga.kind == ArgKind::Pack) {
                    // A pack's arguments, "T, Ts...", against the ones given: as many as are
                    // written before "Ts..." at least, or exactly as many if there is none.
                    u32 written = static_cast<u32>(pa.value);
                    u32 has = static_cast<u32>(ga.value);
                    u32 least = 0;
                    for (u32 k = 0; k < written; ++k) least += s->targs.data[(pa.value >> 32) + k].kind != ArgKind::Expansion;
                    if (has < least || (least == written && has != written)) return true;
                    // (And each written before the first "Ts...", against the one in its place: "V<W<T, T>>" given a
                    // V<int>.)
                    for (u32 k = 0; k < written && k < has; ++k) {
                        const TArg& pe = s->targs.data[(pa.value >> 32) + k];
                        const TArg& ge = s->targs.data[(ga.value >> 32) + k];
                        if (pe.kind == ArgKind::Expansion) break;
                        if (pe.kind == ArgKind::Type && ge.kind == ArgKind::Type && differs_in(s, pe.type, ge.type, depth + 1, true)) return true;
                    }
                    continue;
                }
                // (Two numbers, "Vec<1, T>" given a Vec<2, float>: where both are small and not
                // negative, however each was typed, they are the same number only if equal.)
                if (pa.kind == ArgKind::Value && ga.kind == ArgKind::Value && pa.reserved == 0 && ga.reserved == 0 && pa.value < (u64{1} << 31) &&
                    ga.value < (u64{1} << 31) && pa.value != ga.value) {
                    return true;
                }
                if (pa.kind != ArgKind::Type || ga.kind != ArgKind::Type) continue;
                if (differs_in(s, pa.type, ga.type, depth + 1, true)) return true;
            }
            return false;
        }
        default: return false;
    }
}

bool certainly_differs(Sema* s, QualType pattern, QualType given, u32 depth) {
    return differs_in(s, pattern, given, depth, false);
}

bool variable_template_value(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count, Value* out, Why* why) {
    if (int known = models_value(s, tmpl, args, count, out, why); known >= 0) return known == 1;
    u32 pattern = 0;
    u32 inst = 0;
    if (!variable_template_instance(s, tmpl, parent, args, count, &pattern, &inst, why)) return false;
    return decl_value_any(s, pattern, inst, out, why);
}

bool variable_template_instance(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count, u32* pattern, u32* inst_out, Why* why) {
    const Parser* p = s->p;
    const TemplateInfo* ti = info_or_null(s, tmpl);
    if (ti == nullptr) {
        *why = Why::Template;
        return false;
    }
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> bound = {};
    bound.init(&s->scratch, 8);
    bool raw = false;
    bool ok = bind_args(s, tmpl, parent, args, count, &bound, &raw, why);
    u32 inst = 0;
    if (ok) {
        Why unknown = raw ? Why::Dependent : args_why(s, bound.data, bound.count);
        if (unknown != Why::None) {
            *why = unknown;
            ok = false;
        } else {
            inst = intern_inst(s, tmpl, parent, bound.data, bound.count, 0, count);
        }
    }
    temp_end(temp);
    if (!ok) return false;
    if (!(s->insts.data[inst].flags & kInstChosen)) {
        if (s->insts.data[inst].flags & kInstBusy) {
            *why = Why::Cycle;
            return false;
        }
        s->insts.data[inst].flags |= kInstBusy;
        if (variable_clause_fails(s, tmpl, inst)) return fail_inst(s, inst, Why::Substitution, why);
        const Inst copy = s->insts.data[inst];
        Match chosen = {};
        Why reason = Why::None;
        ++s->depth;
        bool ambiguous = false;
        Found found = s->depth > kMostLevels ? Found::Unknown : choose_spec(s, ti, parent, s->targs.data + copy.first_arg, copy.arg_count, DeclKind::Var, &chosen, &ambiguous, &reason);
        --s->depth;
        if (found != Found::Yes) return fail_inst(s, inst, reason == Why::None ? Why::Template : reason, why);
        // (Naming it is an error wherever it is, not only where its value is wanted, so it fails as its own requires-clause does.)
        if (ambiguous) return fail_inst(s, inst, Why::Substitution, why);
        // (The member template's definition written for the class instance `parent` alone, if there is one, is that
        // instance's; no other instance's.)
        u32 own = 0;
        u32 general = 0;
        // (For a member of a partial specialization it is filed with the template's own member of that name.)
        const TemplateInfo* filed = nullptr;
        const u32 around = parent != 0 ? s->insts.data[parent].pattern : 0;
        if (around != 0 && (p->decls.data[around].flags & kDeclSpecialization) && p->decls.data[around].target != 0 && !is_explicit_specialization(s, around)) {
            const u32 primary = p->decls.data[p->decls.data[around].target].target;
            const u32 scope = primary != 0 ? p->decls.data[primary].own_scope : 0;
            const u32* named = scope != 0 ? p->names.find((u64{scope} << 32) | p->decls.data[tmpl].name) : nullptr;
            if (named != nullptr && p->decls.data[*named].kind == DeclKind::VarTemplate) filed = info_or_null(s, template_key(s, *named));
        }
        for (u32 x = parent != 0 ? ti->first_decl : 0, rest = filed != nullptr ? filed->first_decl : 0; x != 0 || rest != 0; x = x != 0 ? s->link.data[x] : 0) {
            if (x == 0) {
                x = rest;
                rest = 0;
            }
            const u32 target = p->decls.data[x].kind == DeclKind::VarTemplate ? p->decls.data[x].target : 0;
            if (target == 0 || p->decls.data[target].init == 0) continue;
            const u32 alone = member_template_specialization_inst(s, target);
            if (alone == parent) own = target;
            if (alone == 0 && general == 0) general = target;
        }
        Inst* in = &s->insts.data[inst];
        if (own != 0 && chosen.spec == 0) {
            in->pattern = own;
            in->first_bind = in->first_arg;
            in->bind_count = in->arg_count;
        } else if (chosen.spec != 0) {
            in->pattern = chosen.spec;
            in->first_bind = chosen.first_bind;
            in->bind_count = chosen.bind_count;
        } else if (ti->definition != 0) {
            in->pattern = general != 0 && member_template_specialization_inst(s, p->decls.data[ti->definition].target) != 0 ? general : p->decls.data[ti->definition].target;
            in->first_bind = in->first_arg;
            in->bind_count = in->arg_count;
        } else if (p->decls.data[tmpl].kind == DeclKind::VarTemplate && p->decls.data[tmpl].target != 0) {
            // (Only declared, "template <class T> extern T pi;": the declaration is the pattern, and the
            // variable is one that is defined elsewhere.)
            in->pattern = p->decls.data[tmpl].target;
            in->first_bind = in->first_arg;
            in->bind_count = in->arg_count;
        } else {
            return fail_inst(s, inst, Why::Incomplete, why);
        }
        in->flags = static_cast<u8>((in->flags & ~kInstBusy) | kInstChosen);
    }
    const Inst& in = s->insts.data[inst];
    if (in.pattern == 0) {
        *why = in.why;
        return false;
    }
    *pattern = in.pattern;
    *inst_out = inst;
    return true;
}

// ---- members --------------------------------------------------------------------------------

// A member `name` of the anonymous structs and unions that are members of class definition
// `def`: their members are named as if they were the class's own.
static u32 lookup_anonymous(const Parser* p, u32 def, u32 name, u32 depth) {
    if (depth > 8) return 0;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.kind != DeclKind::Class || !(d.reserved & kClassAnonymousMember) || d.own_scope == 0) continue;
        const u32* found = p->names.find((u64{d.own_scope} << 32) | name);
        if (found != nullptr && *found != 0) return *found;
        if (u32 inner = lookup_anonymous(p, child, name, depth + 1)) return inner;
    }
    return 0;
}

// The enumerator `name` that a "using enum E;" makes a member of the class defined at `def`; 0 if none does. *known says
// whether every such E is told, and none is a template's.
static u32 enumerator_used(const Parser* p, u32 def, u32 name, bool* known) {
    *known = true;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind != DeclKind::UsingEnum) continue;
        const u32 e = p->decls.data[c].target;
        if (e == 0 || p->decls.data[e].own_scope == 0 || (p->scopes.data[p->decls.data[e].scope].flags & kScopeTemplated)) {
            *known = false;
            continue;
        }
        const u32* one = p->names.find((u64{p->decls.data[e].own_scope} << 32) | name);
        if (one != nullptr && *one != 0) return *one;
    }
    return 0;
}

static void take_unhidden(Sema* s, Entity cls, u32 name, u32* decl, u32* member_inst);

// Depth first, the first base that declares the name winning. Where a virtual base was gone through to reach it, another path's
// class may hide it: s->through_virtual, looked at by the outermost call.
// The enumerator `found`, of a member enumeration of instance `inst`, as that instance has it: an enumeration defined
// for one instance, "template <> enum A<char>::E : int { a };", gives that instance its enumerators and no other.
u32 enumerator_for_instance(Sema* s, u32 found, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[found];
    if (inst == 0 || d.kind != DeclKind::Enumerator || d.name == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class) return found;
    const u32 owner = p->scopes.data[d.scope].owner;
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    u32 general = 0;
    bool several = false;
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != DeclKind::Enumerator || xd.scope != d.scope || xd.parent == 0) continue;
        const bool outside = p->decls.data[xd.parent].parent != owner;
        const u32 named = outside ? member_class_qualifier(s, xd.parent) : 0;
        if (named == inst) return x;
        if (named == 0) general = x;
        several = several || named != 0;
    }
    return several && general != 0 ? general : found;
}

Found lookup_in_class(Sema* s, u32 class_decl, u32 inst, u32 name, u32* decl, u32* member_inst, Why* why, u32 depth) {
    const Parser* p = s->p;
    if (depth > kMostLevels) {
        if (inst != 0) instance_too_deep(s, class_decl);
        *why = Why::Cycle;
        return Found::Unknown;
    }
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, class_decl, inst, &def, &env, why)) return *why == Why::Incomplete ? Found::No : Found::Unknown;
    if (inst != 0) needs_whole(s, class_decl, inst);
    u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | name) : nullptr;
    u32 member = found != nullptr ? *found : 0;
    for (u32 i = 0; i < s->incomplete_count && member != 0; ++i) {
        // (Inside a class, where a type alias is written, "using InternalBaseType = typename
        // TGetBaseTypeHelper<T>::Type;": only the members declared before it are its own yet, and
        // a name declared after it is a base's, "T::DerivedType" the base's DerivedType.)
        const IncompleteClass& open = s->incomplete[i];
        if (def != open.decl || env != open.inst) continue;
        for (u32 steps = 0; member != 0 && steps < 256 && (p->decls.data[member].scope != scope || p->decls.data[member].tok >= open.before); ++steps) {
            member = p->decls.data[member].prev_named;
        }
        if (member != 0 && (p->decls.data[member].scope != scope || p->decls.data[member].tok >= open.before)) member = 0;
    }
    if (member != 0) {
        *decl = enumerator_for_instance(s, member, env);
        *member_inst = env;
        return Found::Yes;
    }
    if (u32 inner = lookup_anonymous(p, def, name, 0)) {
        *decl = inner;
        *member_inst = env;
        return Found::Yes;
    }
    if (p->scopes.data[scope].flags & kScopeUsingEnum) {
        // "using enum E;": E's enumerators are members.
        bool known = false;
        if (const u32 one = enumerator_used(p, def, name, &known)) {
            *decl = one;
            *member_inst = 0;
            return Found::Yes;
        }
    }
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, why)) return Found::Unknown;
    for (u32 i = 0; i < count; ++i) {
        BaseSpec base = bases[i];
        Found r = lookup_in_class(s, base.decl, base.inst, name, decl, member_inst, why, depth + 1);
        if (r == Found::No) continue;
        if (r == Found::Yes && base.is_virtual) s->through_virtual = true;
        if (depth == 0 && s->through_virtual) {
            s->through_virtual = false;
            if (r == Found::Yes && s->incomplete_count == 0) take_unhidden(s, Entity{class_decl, inst}, name, decl, member_inst);
        }
        return r;
    }
    return Found::No;
}

// The member `name` of a base of the class whose scope is `scope`, for an unqualified name written in it: of a class template as it is
// written, of a base that does not depend on its parameters. 0 if there is none, or it is not known.
static u32 base_member_named(Sema* s, u32 scope, u32 name) {
    const u32 cls = s->p->scopes.data[scope].owner;
    if (cls == 0) return 0;
    BaseSpec known[16] = {};
    const BaseSpec* bases = known;
    u32 count = 0;
    Why why = Why::None;
    if (decl_is_dependent(s, cls)) count = independent_bases(s, cls, known, 16);
    else if (!class_bases(s, cls, 0, &bases, &count, &why)) return 0;
    for (u32 i = 0; i < count; ++i) {
        u32 found = 0;
        u32 found_inst = 0;
        const Found r = lookup_in_class(s, bases[i].decl, bases[i].inst, name, &found, &found_inst, &why, 0);
        if (r != Found::No) return r == Found::Yes ? found : 0;
    }
    return 0;
}

void find_base_names(Sema* s) {
    Parser* p = s->p;
    if (p->outside_names.count == 0) return;
    Temp temp = temp_begin(&s->scratch);
    HashMap<u64, u32> known = {};    // a class's scope << 32 | a name, to the member found
    HashMap<u32, u32> changed = {};  // a token to what its name was
    known.init(&s->scratch, 1 << 10);
    changed.init(&s->scratch, 1 << 6);
    for (u32 i = 0; i < p->outside_names.count; ++i) {
        const OutsideName& at = p->outside_names.data[i];
        const u32 was = p->tok_ref.data[at.tok];
        if (was == 0 || changed.find(at.tok) != nullptr) continue;
        const u32 name = tok_at(s, at.tok).ident;
        const NameKind kind = classify(p, was);
        for (u32 scope = at.cls; scope != 0 && scope != p->decls.data[was].scope; scope = p->scopes.data[scope].parent) {
            const Scope& in = p->scopes.data[scope];
            if (in.kind != ScopeKind::Class || !(in.reserved & kScopeUnseenMember)) continue;
            const u64 key = (u64{scope} << 32) | name;
            const u32* asked = known.find(key);
            const u32 found = asked != nullptr ? *asked : base_member_named(s, scope, name);
            if (asked == nullptr) known.put(key, found);
            if (found == 0) continue;
            // (The class itself, by the name it has in its own scope, is what was found. One of another kind would have been read
            // as something else: left as it is.)
            const Decl& d = p->decls.data[found];
            const bool same = (d.flags & kDeclHidden) && d.target == was;
            const NameKind now = classify(p, found);
            const bool values = (now == NameKind::Value || now == NameKind::FuncTemplate) && (kind == NameKind::Value || kind == NameKind::FuncTemplate);
            if (!same && found != was && (now == kind || (values && !tok_is(s, at.tok + 1, Tok::Less)))) {
                changed.put(at.tok, was);
                p->tok_ref.data[at.tok] = found;
                // ("X::y", "X<int>::y::z": what the parser found in the other X. Looked up when it is asked for.)
                for (u32 t = at.tok;;) {
                    const u32 after = tok_is(s, t + 1, Tok::Less) ? skip_template_args(s, t + 1) : t + 1;
                    if (after == 0 || !tok_is(s, after, Tok::ColonColon)) break;
                    t = after + (kw_at(s, after + 1) == Kw::template_ ? 2 : 1);
                    if (tok_at(s, t).kind != Tok::Identifier || p->tok_ref.data[t] == 0) break;
                    changed.put(t, p->tok_ref.data[t]);
                    p->tok_ref.data[t] = 0;
                }
            }
            break;
        }
    }
    p->outside_names.truncate(0);
    for (u32 n = 1; n < p->nodes.count && changed.count != 0; ++n) {
        Node& node = p->nodes.data[n];
        if (node.ref == 0) continue;
        const u32* was = changed.find(node.tok);
        if (was != nullptr && *was == node.ref) node.ref = p->tok_ref.data[node.tok];
    }
    temp_end(temp);
}

namespace {

// Where the search for a member name through a class's bases found it: a base subobject whose class declares it.
struct MemberPlace {
    Entity cls;        // the class
    u32 decl;          // the latest declaration of the name in it; 0 for the operator() of a lambda, whose type `cls.inst` is
    u32 decl_inst;     // and the instance it is in
    u32 virtual_first; // the virtual bases gone through to get there, itself among them: MemberPlaces::virtuals
    u32 virtual_count;
};
UC_ASSERT_PLAIN_DATA(MemberPlace);

struct MemberPlaces {
    MemberPlace list[8];
    u32 count;
    Entity seen[32];      // the virtual bases gone into: each is one subobject however many paths lead to it
    u32 seen_count;
    Entity virtuals[64];
    u32 virtual_count;
    Entity path[32];      // the virtual bases on the way to where the search is
    u32 path_count;
};
UC_ASSERT_PLAIN_DATA(MemberPlaces);

// Whether class `decl` (of instance `inst`) is known whole: not a template's pattern, nor an instance made of arguments not known.
bool class_known_whole(const Sema* s, u32 decl, u32 inst) {
    if (inst != 0) return !(s->insts.data[inst].flags & (kInstDependent | kInstRaw));
    return !(s->p->decls.data[decl].flags & (kDeclTemplated | kDeclSpecialization));
}

// The subobjects of `cls` whose classes declare `name` with no class nearer to `cls` on the way declaring it,
// [class.member.lookup]/4. False where that cannot be told.
bool member_places(Sema* s, Entity cls, u32 name, MemberPlaces* out, u32 depth) {
    const Parser* p = s->p;
    if (depth > 64 || cls.decl == 0 || !class_known_whole(s, cls.decl, cls.inst)) return false;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, cls.decl, cls.inst, &def, &env, &why)) return false;
    const u32 scope = p->decls.data[def].own_scope;
    const u32* own = scope != 0 ? p->names.find((u64{scope} << 32) | name) : nullptr;
    u32 decl = own != nullptr ? *own : 0;
    if (decl == 0) decl = lookup_anonymous(p, def, name, 0);
    if (decl == 0 && scope != 0 && (p->scopes.data[scope].flags & kScopeUsingEnum)) {
        bool known = false;
        decl = enumerator_used(p, def, name, &known);
        if (decl == 0 && !known) return false;
        if (decl != 0) env = 0;
    }
    if (decl != 0) {
        if (out->count == 8 || out->virtual_count + out->path_count > 64) return false;
        MemberPlace place = {cls, decl, env, out->virtual_count, out->path_count};
        for (u32 i = 0; i < out->path_count; ++i) out->virtuals[out->virtual_count++] = out->path[i];
        out->list[out->count++] = place;
        return true;
    }
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why)) return false;
    const u32 first = count != 0 ? static_cast<u32>(bases - s->base_specs.data) : 0;
    for (u32 i = 0; i < count; ++i) {
        const BaseSpec base = s->base_specs.data[first + i];  // (the list may move while the classes below are read)
        if (base.is_virtual) {
            bool again = false;
            for (u32 k = 0; k < out->seen_count && !again; ++k) again = out->seen[k].decl == base.decl && out->seen[k].inst == base.inst;
            if (again) continue;
            if (out->seen_count == 32 || out->path_count == 32) return false;
            out->seen[out->seen_count++] = Entity{base.decl, base.inst};
            out->path[out->path_count++] = Entity{base.decl, base.inst};
        }
        if (base.decl == 0 && name != kNameOperatorCall && name != kNameConversion) {
            // (A lambda's class: no other names are in it.)
        } else if (base.decl == 0 && name == kNameOperatorCall) {
            if (out->count == 8 || out->virtual_count + out->path_count > 64) return false;
            const MemberPlace place = {Entity{0, base.inst}, 0, 0, out->virtual_count, out->path_count};
            for (u32 k = 0; k < out->path_count; ++k) out->virtuals[out->virtual_count++] = out->path[k];
            out->list[out->count++] = place;
        } else if (!member_places(s, Entity{base.decl, base.inst}, name, out, depth + 1)) {
            return false;
        }
        if (base.is_virtual) --out->path_count;
    }
    return true;
}

// The places of `places` that no other hides: one in a virtual base that another's class has too is hidden by it,
// [class.member.lookup]/6. False where that cannot be told.
bool visible_places(Sema* s, const MemberPlaces& places, MemberPlace (&left)[8], u32* count) {
    *count = 0;
    for (u32 i = 0; i < places.count; ++i) {
        const MemberPlace& a = places.list[i];
        bool hidden = false;
        for (u32 k = 0; k < places.count && !hidden; ++k) {
            const Entity other = places.list[k].cls;
            for (u32 v = 0; v < a.virtual_count && k != i && !hidden; ++v) {
                const Entity base = places.virtuals[a.virtual_first + v];
                if (base.decl == other.decl && base.inst == other.inst) continue;
                Why why = Why::None;
                if (!is_virtual_base_of(s, base, other, &hidden, &why, 0)) return false;
            }
        }
        if (!hidden) left[(*count)++] = a;
    }
    return true;
}

// Whether every function (or the field) that `decl` is the latest declaration of in its class is not static; *kind_known
// is false where it declares something else, or some are static and some not.
bool member_not_static(Sema* s, u32 decl, bool* kind_known) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    *kind_known = true;
    if (d.kind == DeclKind::Field) return true;
    if (d.kind == DeclKind::Var) return false;
    u32 with = 0;
    u32 without = 0;
    for (u32 x = decl; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& xd = p->decls.data[x];
        if (xd.scope != d.scope) continue;
        const u32 fn = xd.kind == DeclKind::FunctionTemplate ? xd.target : x;
        if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function || (xd.flags & kDeclFriend)) {
            *kind_known = false;
            return false;
        }
        if (is_static_member(s, fn)) ++with; else ++without;
    }
    *kind_known = with == 0 || without == 0;
    return with == 0;
}

}  // namespace

// A name of a virtual base is hidden by a class derived from it on another path, [class.member.lookup]/6: the first
// declaration of `name` in `cls` that none hides, where that can be told.
static void take_unhidden(Sema* s, Entity cls, u32 name, u32* decl, u32* member_inst) {
    MemberPlaces places;  // plain-data-ok: the counts are set on the next line, and the lists read only below them
    places.count = places.seen_count = places.virtual_count = places.path_count = 0;
    MemberPlace left[8] = {};
    u32 count = 0;
    if (member_places(s, cls, name, &places, 0) && visible_places(s, places, left, &count) && count != 0 && left[0].decl != 0) {
        *decl = left[0].decl;
        *member_inst = left[0].decl_inst;
    }
}

QualType closure_called_by(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return 0;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::Closure) return canonical(s, type) & ~kQualMask;
    if (c.kind != TypeKind::Record) return 0;
    MemberPlaces places;  // plain-data-ok: the counts are set on the next line, and the lists read only below them
    places.count = places.seen_count = places.virtual_count = places.path_count = 0;
    if (!member_places(s, Entity{c.a, c.d}, kNameOperatorCall, &places, 0) || places.count != 1) return 0;
    return places.list[0].decl == 0 ? places.list[0].cls.inst : 0;
}

bool member_in_unrelated_bases(Sema* s, u32 class_decl, u32 inst, u32 name) {
    const Parser* p = s->p;
    MemberPlaces places;  // plain-data-ok: the counts are set on the next line, and the lists read only below them
    places.count = places.seen_count = places.virtual_count = places.path_count = 0;
    if (!member_places(s, Entity{class_decl, inst}, name, &places, 0) || places.count < 2) return false;
    MemberPlace left[8] = {};
    u32 count = 0;
    if (!visible_places(s, places, left, &count) || count < 2) return false;
    // (A lambda's operator() is another function than any other.)
    for (u32 i = 0; i < count; ++i) {
        if (left[i].decl == 0) return true;
    }
    // What each place declares: a using-declaration, the base's function it names.
    u32 types = 0;
    u32 several = 0;           // one of the functions a using-declaration brings, where it is not one alone
    u32 mixed = 0;             // in how many places others are with them
    bool sets_differ = false;  // two using-declarations bring those of different classes
    bool by_using = false;
    for (u32 i = 0; i < count; ++i) {
        MemberPlace& a = left[i];
        if (p->decls.data[a.decl].kind == DeclKind::UsingDecl) {
            const u32 before = p->decls.data[a.decl].prev_named;
            if ((before != 0 && p->decls.data[before].scope == p->decls.data[a.decl].scope) || !using_member_function(s, &a.decl, &a.decl_inst)) {
                // (Several functions: all of that name in a base, or with others that the class itself has or brings from another base.)
                u32 brought = 0;
                u32 brought_inst = 0;
                Found found = used_base_member(s, a.decl, a.decl_inst, &brought, &brought_inst);
                // (What that brings may be brought from a base of it in turn.)
                for (u32 steps = 0; steps < 8 && found == Found::Yes && p->decls.data[brought].kind == DeclKind::UsingDecl; ++steps)
                    found = used_base_member(s, brought, brought_inst, &brought, &brought_inst);
                if (found != Found::Yes ||
                    (p->decls.data[brought].kind != DeclKind::Function && p->decls.data[brought].kind != DeclKind::FunctionTemplate))
                    return false;
                const bool more = before != 0 && p->decls.data[before].scope == p->decls.data[a.decl].scope;
                if (more) ++mixed;
                sets_differ = sets_differ || (several != 0 && p->decls.data[several].scope != p->decls.data[brought].scope);
                several = brought;
                continue;
            }
            by_using = true;
        }
        const Decl& d = p->decls.data[a.decl];
        if (d.flags & (kDeclFriend | kDeclHidden | kDeclPack)) return false;
        switch (d.kind) {
            case DeclKind::Class: case DeclKind::Enum: case DeclKind::Typedef: ++types; break;
            case DeclKind::Field: case DeclKind::Function: case DeclKind::Var: case DeclKind::FunctionTemplate: case DeclKind::Enumerator:
            case DeclKind::ClassTemplate: case DeclKind::AliasTemplate: case DeclKind::VarTemplate: break;
            default: return false;
        }
    }
    if (several != 0) {
        if (by_using || types != 0 || mixed == count) return false;
        for (u32 i = 0; i < count; ++i) {
            if (p->decls.data[left[i].decl].kind != DeclKind::UsingDecl && p->decls.data[left[i].decl].scope != p->decls.data[several].scope)
                sets_differ = true;
        }
        if (mixed != 0 || sets_differ) return true;
        // (The same functions in each place, of an object the class has more than one of.)
        bool known = false;
        return member_not_static(s, several, &known) && known;
    }
    if (types == count) {
        // (One type under the name in each: no error, whichever declaration is meant.)
        QualType first = 0;
        bool differ = false;
        for (u32 i = 0; i < count; ++i) {
            const DeclKind kind = p->decls.data[left[i].decl].kind;
            const QualType type = kind == DeclKind::Class  ? type_record(s, tag_key(s, left[i].decl), left[i].decl_inst)
                                  : kind == DeclKind::Enum ? type_enum(s, tag_key(s, left[i].decl), left[i].decl_inst)
                                                           : decl_type(s, left[i].decl, left[i].decl_inst);
            if (type == 0 || is_unresolved(s, type)) return false;
            if (first == 0) first = canonical(s, type);
            differ = differ || canonical(s, type) != first;
        }
        return differ;
    }
    for (u32 i = 1; i < count; ++i) {
        // Two classes' own declarations of the name.
        if (left[i].decl != left[0].decl || left[i].decl_inst != left[0].decl_inst) return true;
    }
    // One declaration, of a class the object has more than one of: which is meant matters unless it is static.
    bool known = false;
    return member_not_static(s, left[0].decl, &known) && known;
}

bool in_other_specialization(const Sema* s, u32 decl, u32 of) {
    const Parser* p = s->p;
    for (u32 sc = p->decls.data[decl].scope; sc > 1 && (p->scopes.data[sc].kind == ScopeKind::Class || p->scopes.data[sc].kind == ScopeKind::Enum); sc = p->scopes.data[sc].parent) {
        const u32 cls = p->scopes.data[sc].owner;
        if (cls == 0 || !(p->decls.data[cls].flags & kDeclSpecialization) || !is_explicit_specialization(s, cls)) continue;
        // (`of` may be that class itself, or a friend defined in it, whose scope is the namespace.)
        const u32 parent = p->decls.data[of].parent;
        if (p->decls.data[of].own_scope == sc || (parent != 0 && p->decls.data[parent].own_scope == sc)) return false;
        for (u32 at = p->decls.data[of].scope; at > 1; at = p->scopes.data[at].parent) {
            if (at == sc) return false;
        }
        return true;
    }
    return false;
}

// The scope from which the classes around `env` are looked for: 0 where it is of no declaration.
static u32 scope_around(Sema* s, Env env) {
    const Parser* p = s->p;
    if (env.of == 0) return 0;
    u32 start = p->decls.data[env.of].scope;
    // (A friend defined in a class is looked up as the class's members are, "friend It operator+(const iterator&, difference_type)":
    // its scope is the namespace, its parent the class.)
    const Decl& of = p->decls.data[env.of];
    if (of.kind == DeclKind::Function && of.parent != 0 && p->decls.data[of.parent].kind == DeclKind::Class && p->decls.data[of.parent].own_scope != 0 &&
        p->scopes.data[start].kind == ScopeKind::Namespace) {
        start = p->decls.data[of.parent].own_scope;
    }
    return start;
}

// The instance that class `cls` around `env` is in. False where that is not told: inside its template.
static bool instance_around(Sema* s, Env env, u32 cls, u32* inst) {
    const Parser* p = s->p;
    *inst = 0;
    if (p->decls.data[cls].flags & (kDeclTemplated | kDeclSpecialization)) {
        for (u32 i = env.inst; i != 0 && *inst == 0; i = s->insts.data[i].parent) {
            if (s->insts.data[i].pattern == cls) *inst = i;
        }
        if (*inst == 0 && is_explicit_specialization(s, cls)) *inst = specialization_inst(s, cls);
        return *inst != 0;
    }
    bool outside = false;
    *inst = owner_inst(s, cls, env.inst, &outside);
    return !outside && (*inst != 0 || !decl_is_dependent(s, cls));
}

Found lookup_inherited(Sema* s, Env env, u32 name, u32* decl, u32* member_inst, Why* why) {
    const Parser* p = s->p;
    for (u32 sc = scope_around(s, env); sc > 1; sc = p->scopes.data[sc].parent) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind != ScopeKind::Class || scope.owner == 0) continue;
        u32 cls = scope.owner;
        u32 cls_inst = 0;
        if (!instance_around(s, env, cls, &cls_inst)) {
            *why = Why::Dependent;
            return Found::Unknown;
        }
        if (info_of(s, cls, cls_inst)->state & kInfoBasesBusy) continue;  // inside its own base clause
        const BaseSpec* bases = nullptr;
        u32 count = 0;
        if (!class_bases(s, cls, cls_inst, &bases, &count, why)) return Found::Unknown;
        for (u32 i = 0; i < count; ++i) {
            BaseSpec base = bases[i];
            Found r = lookup_in_class(s, base.decl, base.inst, name, decl, member_inst, why, 1);
            if (r == Found::No) continue;
            if (r == Found::Yes && (base.is_virtual || s->through_virtual) && s->incomplete_count == 0) take_unhidden(s, Entity{cls, cls_inst}, name, decl, member_inst);
            s->through_virtual = false;
            return r;
        }
    }
    return Found::No;
}

bool super_bases(Sema* s, Env env, const BaseSpec** bases, u32* count, Why* why) {
    const Parser* p = s->p;
    *count = 0;
    u32 sc = scope_around(s, env);
    while (sc > 1 && (p->scopes.data[sc].kind != ScopeKind::Class || p->scopes.data[sc].owner == 0)) sc = p->scopes.data[sc].parent;
    if (sc <= 1) return true;
    const u32 cls = p->scopes.data[sc].owner;
    u32 inst = 0;
    *why = Why::Dependent;
    return instance_around(s, env, cls, &inst) && class_bases(s, cls, inst, bases, count, why);
}

Found lookup_super(Sema* s, Env env, u32 name, Entity* found, u32 cap, u32* count, Why* why) {
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    *count = 0;
    if (!super_bases(s, env, &bases, &base_count, why)) return Found::Unknown;
    for (u32 i = 0; i < base_count; ++i) {
        const BaseSpec base = bases[i];
        Entity e = {};
        const Found r = lookup_in_class(s, base.decl, base.inst, name, &e.decl, &e.inst, why, 1);
        s->through_virtual = false;
        if (r == Found::Unknown) return r;
        if (r == Found::No) continue;
        // (The same member by two of the bases, of a base of both.)
        bool had = false;
        for (u32 k = 0; k < *count; ++k) had = had || (found[k].decl == e.decl && found[k].inst == e.inst);
        if (had) continue;
        if (*count == cap) return Found::Unknown;
        found[(*count)++] = e;
    }
    return *count != 0 ? Found::Yes : Found::No;
}

bool template_args_known(const Sema* s, const TArg* args, u32 count) {
    for (u32 i = 0; i < count; ++i) {
        if (args[i].kind == ArgKind::Expansion) return false;
    }
    return args_why(s, args, count) == Why::None;
}

namespace {

bool parameter_has_default(const Sema* s, u32 param) {
    const Decl& d = s->p->decls.data[param];
    if (d.kind == DeclKind::TemplateValueParam) return d.init != 0;
    const DeclSyntax* x = syntax_or_null(s, param);
    return x != nullptr && x->spec_first != 0;
}

// The token that opens the '<' closed at `close`, or 0.
u32 angle_opened_at(const Sema* s, u32 close) {
    u32 depth = 0;
    u32 parens = 0;
    for (u32 t = close; t > 0; --t) {
        const Tok k = s->p->toks.data[t].kind;
        if (k == Tok::RParen) ++parens;
        if (k == Tok::LParen && parens != 0) --parens;
        if (parens != 0) continue;
        if (k == Tok::Semi || k == Tok::LBrace || k == Tok::RBrace) return 0;
        if (k == Tok::Greater) ++depth;
        if (k == Tok::Less && --depth == 0) return t;
    }
    return 0;
}

// Whether the identifier `name` is written between the '<' at `open` and its '>'.
bool named_in_angles(const Sema* s, u32 open, u32 name) {
    u32 depth = 0;
    u32 parens = 0;
    for (u32 t = open; t < s->p->toks.count; ++t) {
        const PpToken& word = tok_at(s, t);
        // (Not where it only qualifies, "typename T::type", which deduces nothing; "R T::*" does.)
        if (word.kind == Tok::Identifier && word.ident == name && !(tok_is(s, t + 1, Tok::ColonColon) && !tok_is(s, t + 2, Tok::Star))) return true;
        // (In parentheses or braces, "A<decltype(f({T()})), U>", a '>' may be an operator.)
        if (word.kind == Tok::LParen || word.kind == Tok::LBrace) ++parens;
        if ((word.kind == Tok::RParen || word.kind == Tok::RBrace) && parens != 0) --parens;
        if (parens != 0) continue;
        if (word.kind == Tok::Semi) return false;
        if (word.kind == Tok::Less) ++depth;
        const u32 closed = angles_closed(word);
        if (closed >= depth) return false;
        depth -= closed;
    }
    return false;
}

// A primary class, alias or variable template: its parameters, and beside its earlier declarations'.
void check_template_parameters(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    u32 params[64];  // plain-data-ok: template_params fills what it counts
    const u32 n = template_params(s, decl, params, 64);
    if (n == 0 || n == 64) return;
    u64 defaulted = 0;
    u32 other[64];  // plain-data-ok: template_params fills what it counts
    bool differs = false;
    u32 earlier = d.prev_named;
    for (u32 steps = 0; earlier != 0 && steps < 64; earlier = p->decls.data[earlier].prev_named, ++steps) {
        const Decl& e = p->decls.data[earlier];
        if (e.scope != d.scope || e.kind != d.kind || (e.target != 0 && (p->decls.data[e.target].flags & kDeclFriend))) continue;
        const u32 count = template_params(s, earlier, other, 64);
        differs = differs || count != n;
        for (u32 i = 0; i < count && i < n; ++i) {
            differs = differs || p->decls.data[other[i]].kind != p->decls.data[params[i]].kind;
            if (i < 64 && parameter_has_default(s, other[i])) defaulted |= u64{1} << i;
        }
    }
    if (differs && d.kind == DeclKind::ClassTemplate) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::TemplateParamsDiffer);
        return;
    }
    bool after_default = false;
    for (u32 i = 0; i < n; ++i) {
        const Decl& param = p->decls.data[params[i]];
        const bool here = parameter_has_default(s, params[i]);
        const bool before = (defaulted >> i) & 1;
        // (A value or template pack may be the expansion of an outer one, "template <T... t, class U>": types alone are told.)
        if ((param.flags & kDeclPack) && param.kind == DeclKind::TemplateTypeParam && i + 1 < n && d.kind != DeclKind::VarTemplate) {
            sema_report(s, param.tok, DiagSeverity::Error, DiagCode::TemplatePackNotLast);
            return;
        }
        if (here && before) {
            sema_report(s, param.tok, DiagSeverity::Error, DiagCode::TemplateDefaultRepeated);
            return;
        }
        if (!here && !before && after_default && !(param.flags & kDeclPack)) {
            sema_report(s, param.tok, DiagSeverity::Error, DiagCode::TemplateDefaultMissing);
            return;
        }
        after_default = after_default || here || before;
    }
}

// A member of a class template defined outside it: "void A::f() {}", and heads that are not the template's.
void check_member_of_template(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const u32 owner = p->scopes.data[d.scope].owner;
    if (owner == 0 || d.parent == owner || d.tok < 3 || !tok_is(s, d.tok - 1, Tok::ColonColon)) return;
    const Decl& c = p->decls.data[owner];
    if (!(c.flags & kDeclTemplated) || (c.flags & kDeclSpecialization) || c.name == 0 || c.parent == 0 || p->decls.data[c.parent].kind != DeclKind::ClassTemplate ||
        (p->scopes.data[c.scope].flags & kScopeTemplated && p->scopes.data[c.scope].kind == ScopeKind::Class)) {
        return;
    }
    if (tok_at(s, d.tok - 2).kind == Tok::Identifier) {
        // (The class may name itself again, "A<T>::A::f".)
        const bool again = d.tok >= 4 && tok_is(s, d.tok - 3, Tok::ColonColon) && tok_is(s, d.tok - 4, Tok::Greater);
        if (tok_at(s, d.tok - 2).ident == c.name && !again) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::MemberWithoutTemplateArguments);
        return;
    }
    if (!tok_is(s, d.tok - 2, Tok::Greater)) return;
    const u32 open = angle_opened_at(s, d.tok - 2);
    if (open < 2 || tok_at(s, open - 1).kind != Tok::Identifier || tok_at(s, open - 1).ident != c.name) return;
    u32 count = 0;
    bool defaulted = false;
    for (u32 child = d.first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& param = p->decls.data[child];
        if (!is_template_param(param.kind) || p->scopes.data[param.scope].reserved == 0) continue;
        ++count;
        defaulted = defaulted || parameter_has_default(s, child);
    }
    u32 wanted[64];  // plain-data-ok: template_params fills what it counts
    const u32 n = count != 0 ? template_params(s, c.parent, wanted, 64) : 0;
    bool differs = count != 0 && (defaulted || count != n);
    // ("template<int N> void C<N>::f()" of a "template<class T> struct C": each argument that is one of the head's own names,
    // of the kind the template has in that place.)
    u32 at = open + 1;
    for (u32 i = 0; i < n && !differs; ++i, at += 2) {
        if (tok_at(s, at).kind != Tok::Identifier || !(tok_is(s, at + 1, Tok::Comma) || tok_is(s, at + 1, Tok::Greater))) break;
        for (u32 child = d.first_child; child != 0; child = p->decls.data[child].next) {
            const Decl& param = p->decls.data[child];
            if (is_template_param(param.kind) && param.name == tok_at(s, at).ident) differs = param.kind != p->decls.data[wanted[i]].kind;
        }
        if (tok_is(s, at + 1, Tok::Greater)) break;
    }
    if (differs) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::MemberHeadDiffers);
}

// A partial specialization's parameters: none with a default argument, and each one named in its arguments.
void check_partial_parameters(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    u32 params[64];  // plain-data-ok: template_params fills what it counts
    const u32 n = template_params(s, decl, params, 64);
    if (n == 0 || n == 64 || !tok_is(s, d.tok + 1, Tok::Less)) return;
    for (u32 i = 0; i < n; ++i) {
        const Decl& param = p->decls.data[params[i]];
        if (parameter_has_default(s, params[i])) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::PartialDefaultArgument);
            return;
        }
        // (In the type of another parameter, "class R, R (*F)()", it is deduced from the argument for that one.)
        bool used = param.name != 0 && named_in_angles(s, d.tok + 1, param.name);
        for (u32 k = 0; k < n && !used && param.name != 0; ++k) {
            const DeclSyntax* x = k != i && p->decls.data[params[k]].kind == DeclKind::TemplateValueParam ? syntax_or_null(s, params[k]) : nullptr;
            for (u32 t = x != nullptr ? x->spec_first : 0; x != nullptr && t < x->decl_end && !used; ++t) {
                used = tok_at(s, t).kind == Tok::Identifier && tok_at(s, t).ident == param.name;
            }
        }
        if (!used) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::PartialParameterUnused);
            return;
        }
    }
}

// Whether `alias` is an alias template whose type names none of its own parameters: the same type whatever it is given.
static bool alias_names_no_parameter(Sema* s, u32 alias) {
    const Decl& d = s->p->decls.data[alias];
    const DeclSyntax* sx = d.kind == DeclKind::AliasTemplate && d.target != 0 ? syntax_or_null(s, d.target) : nullptr;
    if (sx == nullptr || sx->spec_first == 0 || sx->spec_end <= sx->spec_first) return false;
    u32 params[kMaxParams] = {};
    const u32 count = template_params(s, alias, params, kMaxParams);
    if (count >= kMaxParams) return false;
    const u32 end = sx->decl_end > sx->spec_end ? sx->decl_end : sx->spec_end;
    for (u32 t = sx->spec_first; t < end; ++t) {
        for (u32 i = 0; i < count; ++i) {
            const u32 name = s->p->decls.data[params[i]].name;
            if (name != 0 && tok_at(s, t).kind == Tok::Identifier && tok_at(s, t).ident == name) return false;
        }
    }
    return true;
}

// The arguments a partial specialization is written with: a value for a type parameter ("A<B{}>"), and a value whose parameter's
// type still depends on the specialization's parameters ("template <class T> struct A<T, 0>;" of "template <class U, U V> struct A;").
static void check_partial_arguments(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.target == 0 || !tok_is(s, d.tok + 1, Tok::Less)) return;
    u32 primary[64];  // plain-data-ok: template_params fills what it counts
    const u32 n = template_params(s, d.target, primary, 64);
    u32 own[64];  // plain-data-ok: template_params fills what it counts
    const u32 m = template_params(s, decl, own, 64);
    if (n == 0 || n == 64 || m == 0 || m == 64) return;
    // Where each argument begins and ends.
    u32 first[64];  // plain-data-ok: the first `count` are written
    u32 end[64];    // plain-data-ok: as first
    u32 count = 0;
    u32 angles = 0;
    u32 nested = 0;
    u32 begin = d.tok + 2;
    for (u32 t = begin; count < 64 && t < p->toks.count; ++t) {
        const Tok kind = tok_at(s, t).kind;
        if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) ++nested;
        else if ((kind == Tok::RParen || kind == Tok::RBrace || kind == Tok::RSquare) && nested != 0) --nested;
        if (nested != 0) continue;
        if (kind == Tok::Semi) return;
        if (kind == Tok::Less) ++angles;
        const u32 closed = angles_closed(tok_at(s, t));
        const bool closes = closed > angles;
        if (closed != 0 && !closes) angles -= closed;
        if (!closes && !(kind == Tok::Comma && angles == 0)) continue;
        first[count] = begin;
        end[count++] = closed == 2 && angles == 1 ? t + 1 : t;
        begin = t + 1;
        if (closes) break;
    }
    const auto names_own = [&](u32 from, u32 to) {
        for (u32 t = from; t < to; ++t) {
            for (u32 k = 0; k < m; ++k) {
                if (tok_at(s, t).kind == Tok::Identifier && tok_at(s, t).ident == p->decls.data[own[k]].name) return true;
            }
        }
        return false;
    };
    for (u32 i = 0; i < count && i < n; ++i) {
        const Decl& param = p->decls.data[primary[i]];
        if (first[i] >= end[i]) return;
        const Tok last = tok_at(s, end[i] - 1).kind;
        if (param.kind == DeclKind::TemplateTypeParam) {
            if (last == Tok::RBrace || (end[i] == first[i] + 1 && last == Tok::Number)) return sema_report(s, first[i], DiagSeverity::Error, DiagCode::TemplateArguments);
            continue;
        }
        const DeclSyntax* x = param.kind == DeclKind::TemplateValueParam ? syntax_or_null(s, primary[i]) : nullptr;
        if (x == nullptr) continue;
        // (A parameter of the specialization given as it is, "V" or "V...", specializes nothing.)
        const bool plain = tok_at(s, first[i]).kind == Tok::Identifier && names_own(first[i], first[i] + 1) && (end[i] == first[i] + 1 || (end[i] == first[i] + 2 && last == Tok::Ellipsis));
        if (plain) continue;
        for (u32 t = x->spec_first; t < x->decl_end; ++t) {
            for (u32 j = 0; j < i && j < count; ++j) {
                if (tok_at(s, t).kind == Tok::Identifier && tok_at(s, t).ident == p->decls.data[primary[j]].name && names_own(first[j], end[j])) {
                    // (An alias may not depend on what it is given: "I<T> N" of "template <class> using I = int;" is an int.)
                    bool fixed = false;
                    for (u32 k = x->spec_first; k < t && k < p->tok_ref.count && !fixed; ++k) {
                        fixed = tok_at(s, k).kind == Tok::Identifier && p->tok_ref.data[k] != 0 && alias_names_no_parameter(s, p->tok_ref.data[k]);
                    }
                    if (fixed) return;
                    return sema_report(s, first[i], DiagSeverity::Error, DiagCode::PartialArgumentDependentType);
                }
            }
        }
    }
}

// A defaulted comparison or assignment declared in a form that cannot be defaulted: what a comparison takes and gives, and what an
// assignment gives.
void check_defaulted_operator(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const u32 first = kNameOperatorTok;
    const bool equality = d.name == first + static_cast<u32>(Tok::EqualEqual);
    const bool three_way = d.name == first + static_cast<u32>(Tok::Spaceship);
    const bool other = d.name == first + static_cast<u32>(Tok::ExclaimEqual) || d.name == first + static_cast<u32>(Tok::Less) || d.name == first + static_cast<u32>(Tok::Greater) ||
                       d.name == first + static_cast<u32>(Tok::LessEqual) || d.name == first + static_cast<u32>(Tok::GreaterEqual);
    const bool assigns = d.name == first + static_cast<u32>(Tok::Equal);
    if (!equality && !three_way && !other && !assigns) return;
    const DeclSyntax* x = syntax_or_null(s, decl);
    if (x == nullptr || !(x->extra & kSyntaxDefaulted) || decl_is_dependent(s, decl) || has_explicit_object_param(p, decl)) return;
    const Scope& home = p->scopes.data[d.scope];
    const bool member = home.kind == ScopeKind::Class && !(d.flags & kDeclFriend);
    const u32 owner = home.kind == ScopeKind::Class ? home.owner : 0;
    if (owner != 0 && (p->decls.data[owner].flags & (kDeclTemplated | kDeclSpecialization))) return;
    const QualType own = decl_type(s, decl, 0);
    if (own == 0 || is_unresolved(s, own)) return;
    const Type f = canonical_type(s, own);
    if (f.kind != TypeKind::Function) return;
    const QualType result = f.a;
    if (result == 0 || is_unresolved(s, result)) return;
    if (assigns) {
        const Type r = canonical_type(s, result);
        if (member && f.c == 1 && !(r.kind == TypeKind::LValueRef && qt_quals(canonical(s, r.a)) == 0 && canonical_type(s, r.a).kind == TypeKind::Record)) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DefaultedForm);
        } else if (member && f.c == 1) {
            // (A copy or a move assignment takes a reference to the class: "operator=(A)" and "operator=(int)" are neither.)
            const QualType given = s->type_lists.data[f.b];
            const Type ref = is_unresolved(s, given) ? Type{} : canonical_type(s, given);
            if (ref.kind != TypeKind::None && !((ref.kind == TypeKind::LValueRef || ref.kind == TypeKind::RValueRef) && canonical_type(s, ref.a).kind == TypeKind::Record))
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DefaultedForm);
        }
        return;
    }
    bool wrong = f.c != (member ? 1u : 2u);
    if (member) wrong = wrong || !(f.flags & kTypeConst) || (f.flags & kTypeVolatile);
    const Type r = canonical_type(s, result);
    if (!three_way) wrong = wrong || !(r.kind == TypeKind::Builtin && r.builtin == Builtin::Bool);
    bool by_value = false;
    bool by_reference = false;
    for (u32 i = 0; !wrong && i < f.c; ++i) {
        QualType given = s->type_lists.data[f.b + i];
        if (is_unresolved(s, given)) return;
        const Type ref = canonical_type(s, given);
        if (ref.kind == TypeKind::LValueRef) {
            wrong = qt_quals(canonical(s, ref.a)) != kQualConst;
            given = ref.a;
            by_reference = true;
        } else {
            by_value = true;
        }
        wrong = wrong || canonical_type(s, given).kind != TypeKind::Record;
    }
    if (wrong || (by_value && by_reference)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DefaultedForm);
}

static void check_specializes_something(Sema* s, u32 decl, bool variable);
static void check_requires_agrees(Sema* s, u32 decl);
static void check_instantiated_member(Sema* s, u32 decl);
static void check_default_added_to_member(Sema* s, u32 decl);
static void check_guide(Sema* s, u32 decl);
static bool written_alike(Sema* s, u32 a, u32 a_end, u32 b, u32 b_end);
static bool specializes_no_member(Sema* s, u32 decl, u32 owner);

// "template struct A<int>;" where A is only declared.
void check_instantiation_defined(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.tok < 3 || kw_at(s, d.tok - 2) != Kw::template_) return;
    const Decl& primary = p->decls.data[d.target];
    // (A partial specialization may be what defines it.)
    if (primary.reserved & kTemplateSpecialized) return;
    const u32* latest = p->names.find((u64{primary.scope} << 32) | primary.name);
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& t = p->decls.data[x];
        if (t.kind == DeclKind::ClassTemplate && t.target != 0 && (p->decls.data[t.target].flags & kDeclDefinition) && p->decls.data[t.target].tok < d.tok) return;
    }
    if (primary.target == 0 || ((p->decls.data[primary.target].flags & kDeclDefinition) && p->decls.data[primary.target].tok < d.tok)) return;
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::InstantiationUndefined);
}

// An explicit specialization or instantiation of a template by its name alone, "template<> struct A<int>" or
// "template void f(int);", in a namespace that is not the template's: an error. (Other specializations of classes elsewhere are a warning of MSVC's mode.)
void check_specialized_where_declared(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (!(d.flags & kDeclSpecialization) || d.scope == 0 || d.tok == 0 || d.name == 0 || p->scopes.data[d.scope].kind != ScopeKind::Namespace) return;
    const bool qualified = tok_is(s, d.tok - 1, Tok::ColonColon);
    const bool instantiation = (d.reserved & kClassInstantiation) != 0;
    // (The namespaces an inline one's names are declared in too.)
    const auto seen_from = [p](u32 scope, u32 outer) {
        for (u32 steps = 0; scope != 0 && steps < 64; ++steps) {
            if (scope == outer) return true;
            const Scope& at = p->scopes.data[scope];
            if (!(at.owner != 0 && (p->decls.data[at.owner].flags & kDeclInline))) return false;
            scope = at.parent;
        }
        return false;
    };
    if (d.kind == DeclKind::Function) {
        // (Its template is one of the functions of the name declared here, or in an inline namespace here.)
        if (qualified || d.name >= kNameSpecial) return;
        u32 homes[16] = {};
        const u32 home_count = with_inline_namespaces(p, d.scope, homes, 16);
        for (u32 i = 0; i < home_count; ++i) {
            const u32* latest = p->names.find((u64{homes[i]} << 32) | d.name);
            for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
                if (p->decls.data[x].kind == DeclKind::FunctionTemplate) return;
            }
        }
        // (Rare: a template that is elsewhere, or no function template at all.)
        const u32 count = p->decls.count;
        bool templates = false;
        for (u32 x = 1; x < count && x < decl; ++x) {
            const Decl& e = p->decls.data[x];
            if (e.name != d.name || e.kind != DeclKind::FunctionTemplate) continue;
            if (seen_from(e.scope, d.scope)) return;
            templates = true;
        }
        if (templates) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecializedElsewhere);
        return;
    }
    if (d.kind != DeclKind::Class && d.kind != DeclKind::ClassTemplate) return;
    if (d.target == 0 || p->decls.data[d.target].kind != DeclKind::ClassTemplate) return;
    const u32 home = p->decls.data[d.target].scope;
    if (p->scopes.data[home].kind != ScopeKind::Namespace) return;
    // (A specialization of a template of a named namespace is taken anywhere, a Microsoft extension: only a global one's is not.)
    // (A qualified instantiation from elsewhere is not told: its scope here is the template's.)
    if (qualified || (!instantiation && p->scopes.data[home].parent != 0)) return;
    if (!seen_from(home, d.scope)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::SpecializedElsewhere);
    }
}

// A specialization, explicit or partial, of a template that says it may have none of a program's: "[[clang::no_specializations]]".
static void check_may_be_specialized(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    // (A deduction guide is a specialization of no template's: its target is its class's name, no declaration.)
    if (d.name == kNameDeductionGuide) return;
    if (!(d.flags & kDeclSpecialization) || (d.reserved & kClassInstantiation) || d.name == 0 || d.tok >= p->toks.count || pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) return;
    if ((s->options.warnings.words[2] & kThirdInvalidSpecializationOff) || (parse_warnings_off_at(p, d.tok).words[2] & kThirdInvalidSpecialization)) return;
    const bool function = d.kind == DeclKind::Function && !(d.reserved & kFunctionInstantiation);
    if (d.kind != DeclKind::Class && d.kind != DeclKind::ClassTemplate && d.kind != DeclKind::Var && d.kind != DeclKind::VarTemplate && !function)
        return;
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    if (function) {
        // (Of several templates of the name, the one it is of may be another: told where all of them say so.)
        bool says = false;
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& t = p->decls.data[x];
            if (t.kind != DeclKind::FunctionTemplate) continue;
            if (t.target == 0 || !expr_says_unspecializable(s, t.target)) return;
            says = true;
        }
        if (says) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::CannotBeSpecialized);
        return;
    }
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& t = p->decls.data[x];
        if (x != decl && (t.kind == DeclKind::ClassTemplate || t.kind == DeclKind::VarTemplate) && t.target != 0 && !(p->decls.data[t.target].flags & kDeclSpecialization) &&
            expr_says_unspecializable(s, t.target)) {
            return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::CannotBeSpecialized);
        }
    }
}

// The template headers written before the declaration whose name is at `name`: how many, the parameters of the first, and
// whether an empty "template<>" comes after one with parameters.
struct Headers {
    u32 count;
    u32 first_params;
    bool empty_after;
};

static Headers headers_before(Sema* s, u32 name) {
    u32 start = name;
    for (u32 walked = 0; start > 1 && walked < 512; --start, ++walked) {
        if (tok_is(s, start - 1, Tok::Semi) || tok_is(s, start - 1, Tok::LBrace) || tok_is(s, start - 1, Tok::RBrace)) break;
    }
    Headers out = {};
    bool parameters = false;
    for (u32 tok = start; tok + 2 < name && kw_at(s, tok) == Kw::template_ && tok_is(s, tok + 1, Tok::Less);) {
        u32 after = 0;
        for (u32 at = tok + 1, depth = 0; at < name && after == 0; ++at) {
            if (tok_is(s, at, Tok::LParen)) at = skip_group(s, at, name) - 1;
            else if (tok_is(s, at, Tok::Less)) ++depth;
            else if (tok_is(s, at, Tok::Greater) && --depth == 0) after = at + 1;
            else if (tok_is(s, at, Tok::GreaterGreater) && (depth -= 2) == 0) after = at + 1;
        }
        if (after == 0) break;
        const bool empty = after == tok + 3;
        if (out.count == 0 && !empty) {
            out.first_params = 1;
            u32 depth = 0;
            for (u32 at = tok + 2; at + 1 < after; ++at) {
                if (tok_is(s, at, Tok::Less)) ++depth;
                else if (tok_is(s, at, Tok::Greater) && depth != 0) --depth;
                else if (tok_is(s, at, Tok::GreaterGreater) && depth > 1) depth -= 2;
                else if (tok_is(s, at, Tok::LParen)) at = skip_group(s, at, after) - 1;
                else if (depth == 0 && tok_is(s, at, Tok::Comma)) ++out.first_params;
            }
        }
        out.empty_after = out.empty_after || (empty && parameters);
        parameters = parameters || !empty;
        ++out.count;
        tok = after;
    }
    return out;
}

// "template <class T> struct A<T*> {}; template <class U> struct A<U*> {};": a partial specialization defined twice.
// Whether the tokens from `a` to `a_end` and from `b` to `b_end` are the same ones.
static bool written_alike(Sema* s, u32 a, u32 a_end, u32 b, u32 b_end) {
    if (a_end - a != b_end - b || a_end - a > 256) return false;
    const Parser* p = s->p;
    for (u32 i = 0; i < a_end - a; ++i) {
        const PpToken& x = tok_at(s, a + i);
        const PpToken& y = tok_at(s, b + i);
        if (x.kind != y.kind || (x.kind == Tok::Identifier && x.ident != y.ident)) return false;
        if (x.kind >= Tok::Number && x.kind <= Tok::Utf32StringLiteral) {
            Temp temp = temp_begin(&s->scratch);
            const bool same = str_eq(pp_spelling(p->pp, &s->scratch, x), pp_spelling(p->pp, &s->scratch, y));
            temp_end(temp);
            if (!same) return false;
        }
    }
    return true;
}

static bool same_value_type(Sema* s, u32 a, u32 b);

static void check_partial_defined_again(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const bool variable = d.kind == DeclKind::Var || d.kind == DeclKind::VarTemplate;
    if (!((d.flags & kDeclDefinition) || (variable && (d.init != 0 || !(has_specifier(s, decl, Kw::extern_) || has_specifier(s, decl, Kw::declspec))))) || d.target == 0 || !tok_is(s, d.tok + 1, Tok::Less) || leading_requires(s, decl) != 0) return;
    const u32 end = skip_template_args(s, d.tok + 1);
    const u32 home = template_home_scope(p, decl);
    Deduction mine = {};
    Deduction theirs = {};
    deduction_begin(s, &mine, decl);
    if (end <= d.tok + 3 || p->scopes.data[home].kind != ScopeKind::Namespace) return;
    const bool explicit_one = mine.count == 0;
    if (explicit_one && d.kind != DeclKind::Var && d.kind != DeclKind::VarTemplate) return;
    // (Of "class" parameters, and values whose type is one word, "int N": other types may tell specializations apart.)
    const auto plain = [&](u32 param) {
        const DeclKind kind = p->decls.data[param].kind;
        return (kind == DeclKind::TemplateTypeParam || (kind == DeclKind::TemplateValueParam && same_value_type(s, param, param))) && param_constraint_word(s, param) == 0;
    };
    for (u32 i = 0; i < mine.count; ++i) {
        if (!plain(mine.params[i])) return;
    }
    // (Filed with the explicit specializations of its template, which have no parameters of their own.)
    const u32* last = s->spec_last.find(d.target);
    const u32 first = last != nullptr ? *last : 0;
    s->spec_last.put(d.target, decl);
    if (first != 0) s->spec_prev.put(decl, first);
    for (u32 x = first, steps = 0; x != 0 && steps < 256; ++steps) {
        const Decl& o = p->decls.data[x];
        if (template_home_scope(p, x) == home && tok_is(s, o.tok + 1, Tok::Less) && leading_requires(s, x) == 0) {
            deduction_begin(s, &theirs, x);
            // ("template<> int v<char> = 1;" twice.)
            if (explicit_one && theirs.count == 0 && written_alike(s, d.tok + 1, end, o.tok + 1, skip_template_args(s, o.tok + 1))) {
                return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VariableRedefined);
            }
            bool same = !explicit_one && theirs.count == mine.count;
            for (u32 i = 0; i < theirs.count && same; ++i) {
                same = plain(theirs.params[i]) && p->decls.data[theirs.params[i]].kind == p->decls.data[mine.params[i]].kind &&
                       (p->decls.data[mine.params[i]].kind != DeclKind::TemplateValueParam || same_value_type(s, mine.params[i], theirs.params[i]));
                // (One name at two places: "template <class T, class U> struct A<T*, U>" and "template <class U, class T> struct A<T*, U>" are two.)
                for (u32 k = 0; k < mine.count && same; ++k) same = k == i || p->decls.data[mine.params[k]].name != p->decls.data[theirs.params[i]].name || p->decls.data[mine.params[k]].name == 0;
            }
            if (same && clauses_alike(s, d.tok + 2, end - 1, mine, o.tok + 2, skip_template_args(s, o.tok + 1) - 1, theirs)) {
                sema_report(s, d.tok, DiagSeverity::Error, d.kind == DeclKind::Class || d.kind == DeclKind::ClassTemplate ? DiagCode::ClassRedefined : DiagCode::VariableRedefined);
                return;
            }
        }
        const u32* prev = s->spec_prev.find(x);
        x = prev != nullptr ? *prev : 0;
    }
}

// Whether a function template that explicit instantiation `decl` may name writes a parameter or its result with "decltype",
// "throw" or "noexcept", whose types are not compared with what is written there, "template<class... T> void g(int()
// throw(T...));", or has a template parameter written with parentheses, "template <void F() = f>", which is not deduced here.
static bool instantiated_by_what_it_says(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (o.kind != DeclKind::FunctionTemplate || o.target == 0) continue;
        u32 params[64];  // plain-data-ok: template_params fills what it counts
        const u32 count = template_params(s, x, params, 64);
        for (u32 i = 0; i < count && i < 64; ++i) {
            const DeclSyntax* of = syntax_or_null(s, params[i]);
            for (u32 t = of != nullptr ? of->spec_first : 0; of != nullptr && t < max_of(of->spec_end, of->decl_end); ++t) {
                if (tok_is(s, t, Tok::LParen)) return true;
            }
        }
        u32 tok = p->decls.data[o.target].tok;
        const DeclSyntax* sx = syntax_or_null(s, o.target);
        const u32 first = sx != nullptr && sx->spec_first != 0 && sx->spec_first < tok ? sx->spec_first : tok;
        while (tok < p->toks.count && !tok_is(s, tok, Tok::LParen)) ++tok;
        const u32 end = tok < p->toks.count ? skip_group(s, tok, p->toks.count) : tok;
        for (u32 t = first; t < end; ++t) {
            const Kw kw = kw_at(s, t);
            if (kw == Kw::decltype_ || kw == Kw::throw_ || kw == Kw::noexcept_) return true;
        }
    }
    return false;
}

// "template<> void A<int>::f() {}" where "A<int>" is a class the program wrote out, whose members are no specializations;
// "template<class T> template<> void A<T>::f()", nothing specialized inside what is not; and a member of a partial
// specialization defined under another number of parameters than it has.
// "template <class T> void f(T); template void f(int);": no function template of the name here is defined anywhere.
static void check_instantiated_undefined(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || !(d.reserved & kFunctionInstantiation) || d.name == 0 || d.name >= kNameSpecial || d.tok == 0 || p->scopes.data[d.scope].kind != ScopeKind::Namespace ||
        tok_is(s, d.tok - 1, Tok::ColonColon) || p->module_unit != 0 || p->module_imported || declared_extern(s, decl)) {
        return;
    }
    u32 homes[16] = {};
    const u32 home_count = with_inline_namespaces(p, d.scope, homes, 16);
    u32 templates = 0;
    for (u32 i = 0; i < home_count; ++i) {
        const u32* latest = p->names.find((u64{homes[i]} << 32) | d.name);
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& o = p->decls.data[x];
            if (steps == 64 || (o.scope == homes[i] && o.kind == DeclKind::UsingDecl)) return;
            if (o.scope != homes[i] || o.kind != DeclKind::FunctionTemplate || o.target == 0) continue;
            const Decl& fn = p->decls.data[o.target];
            const DeclSyntax* written = syntax_or_null(s, o.target);
            // ("= delete" defines it too.)
            if (fn.init != 0 || (fn.flags & kDeclDefinition) || (written != nullptr && (written->extra & kSyntaxDeleted))) return;
            ++templates;
        }
    }
    if (templates == 0) return;
    special_definitions(s);
    for (u32 i = 0; i < home_count; ++i) {
        // (An explicit specialization of the name is defined for itself: it may be what is instantiated.)
        if (s->special_defs.find((u64{homes[i]} << 32) | d.name) != nullptr) return;
    }
    // (Or it is defined by a qualified name, "template <class T> void N::f(T) {}".)
    outside_definitions(s);
    for (u32 i = 0; i < home_count; ++i) {
        const u32* head = s->outside_defs.find((u64{homes[i]} << 32) | d.name);
        for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
            if (p->decls.data[s->outside_list.data[at - 1].decl].kind == DeclKind::FunctionTemplate) return;
        }
    }
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::InstantiatedUndefined);
}

// "template <class T> bool a = false; template <class T> bool a<T> = true;": the arguments are the parameters as they are,
// and nothing asks more of them.
// Whether two value parameters are written with one type, a single word such as "int".
static bool same_value_type(Sema* s, u32 a, u32 b) {
    const DeclSyntax* x = syntax_or_null(s, a);
    const DeclSyntax* y = syntax_or_null(s, b);
    return x != nullptr && y != nullptr && x->spec_end == x->spec_first + 1 && y->spec_end == y->spec_first + 1 && x->decl_end <= x->spec_end + 1 && y->decl_end <= y->spec_end + 1 &&
           kw_at(s, x->spec_first) != Kw::auto_ && kw_at(s, x->spec_first) != Kw::none && kw_at(s, x->spec_first) == kw_at(s, y->spec_first);
}

// "template <class T> bool a<T> = true;", "template <class T, class U> struct S<U, T> {};": each argument is one of the
// specialization's own parameters as it is, so it takes all that the template takes. In the template's own order, more may
// be asked of them than the template asks. In another order that is no help, where the template itself asks nothing.
static void check_specializes_something(Sema* s, u32 decl, bool variable) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.target == 0 || !tok_is(s, d.tok + 1, Tok::Less)) return;
    u32 primary[64];  // plain-data-ok: template_params fills what it counts
    u32 own[64];      // plain-data-ok: as primary
    const u32 n = template_params(s, d.target, primary, 64);
    const u32 m = template_params(s, decl, own, 64);
    if (n == 0 || n >= 64 || m != n) return;
    u32 at = d.tok + 2;
    u64 taken = 0;
    bool in_order = true;
    bool constrained = leading_requires(s, decl) != 0;
    bool primary_constrained = leading_requires(s, d.target) != 0;
    for (u32 i = 0; i < n; ++i) {
        const Decl& theirs = p->decls.data[primary[i]];
        if (tok_at(s, at).kind != Tok::Identifier) return;
        u32 which = m;
        for (u32 k = 0; k < m; ++k) {
            if (p->decls.data[own[k]].name == tok_at(s, at).ident) which = k;
        }
        if (which == m || (taken & (u64{1} << which))) return;
        taken |= u64{1} << which;
        in_order = in_order && which == i;
        const Decl& mine = p->decls.data[own[which]];
        if (mine.kind != theirs.kind || (mine.flags & kDeclPack) != (theirs.flags & kDeclPack) || mine.name == 0) return;
        if (mine.kind == DeclKind::TemplateValueParam ? !same_value_type(s, own[which], primary[i]) : mine.kind != DeclKind::TemplateTypeParam) return;
        constrained = constrained || param_constraint_word(s, own[which]) != 0;
        primary_constrained = primary_constrained || param_constraint_word(s, primary[i]) != 0;
        ++at;
        if (mine.flags & kDeclPack) {
            if (!tok_is(s, at, Tok::Ellipsis)) return;
            ++at;
        }
        if (!tok_is(s, at, i + 1 == n ? Tok::Greater : Tok::Comma)) return;
        ++at;
    }
    // (A class template's own arguments in their order are told where the specialization is read.)
    if (in_order ? !variable || constrained : constrained && primary_constrained) return;
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::PartialSpecializesNothing);
}

// "template <class T> requires C<T> struct I; template <class T> struct I {};": one declaration of a class template has a
// requires clause and another has no constraint at all.
// Whether two declarations of one template are constrained in other words: one of its parameters names another
// concept than the other's, or their requires-clauses do not read alike. (A clause that qualifies a name may name one
// thing in two ways, and a requires-expression's own parameters may have other names: not told apart.)
static bool constraints_written_apart(Sema* s, u32 a, u32 b) {
    Temp temp = temp_begin(&s->scratch);
    Deduction* da = push_struct<Deduction>(&s->scratch);
    Deduction* db = push_struct<Deduction>(&s->scratch);
    deduction_begin(s, da, a);
    deduction_begin(s, db, b);
    bool apart = false;
    for (u32 i = 0; i < da->count && da->count == db->count && !apart; ++i) {
        const u32 wa = param_constraint_word(s, da->params[i]);
        const u32 wb = param_constraint_word(s, db->params[i]);
        apart = wa != ~0u && wb != ~0u && wa != wb;
    }
    const u32 a_clause = leading_requires(s, a);
    const u32 b_clause = leading_requires(s, b);
    if (!apart && a_clause != 0 && b_clause != 0 && da->count == db->count) {
        const u32 a_end = clause_expression_end(s, a_clause);
        const u32 b_end = clause_expression_end(s, b_clause);
        bool qualified = false;
        for (u32 t = a_clause; t < a_end; ++t) qualified = qualified || tok_is(s, t, Tok::ColonColon) || (t != a_clause && kw_at(s, t) == Kw::requires_);
        for (u32 t = b_clause; t < b_end; ++t) qualified = qualified || tok_is(s, t, Tok::ColonColon) || (t != b_clause && kw_at(s, t) == Kw::requires_);
        apart = !qualified && !clauses_alike(s, a_clause, a_end, *da, b_clause, b_end, *db);
    }
    temp_end(temp);
    return apart;
}

static void check_requires_agrees(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.flags & kDeclSpecialization) || d.name == 0 || d.name >= kNameSpecial) return;
    const auto constrained = [&](u32 tmpl, bool* by_parameter) {
        u32 params[64];  // plain-data-ok: template_params fills what it counts
        const u32 n = template_params(s, tmpl, params, 64);
        for (u32 i = 0; i < n && i < 64; ++i) *by_parameter = *by_parameter || param_constraint_word(s, params[i]) != 0;
        return leading_requires(s, tmpl) != 0;
    };
    for (u32 x = d.prev_named, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& e = p->decls.data[x];
        if (e.scope != d.scope || e.kind != d.kind) continue;
        if ((e.flags & (kDeclSpecialization | kDeclFriend | kDeclHidden)) || (e.target != 0 && (p->decls.data[e.target].flags & (kDeclFriend | kDeclSpecialization)))) continue;
        bool mine_by_parameter = false;
        bool theirs_by_parameter = false;
        const bool mine = constrained(decl, &mine_by_parameter);
        const bool theirs = constrained(x, &theirs_by_parameter);
        if ((mine != theirs && !mine_by_parameter && !theirs_by_parameter) || constraints_written_apart(s, decl, x)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::RequiresClauseDiffers);
        return;
    }
}

// "template<class T> template<class U = int> struct A<T>::B {};": a member template of a class template is given its
// default arguments where the class declares it.
static void check_default_added_to_member(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.kind != DeclKind::ClassTemplate && d.kind != DeclKind::FunctionTemplate) || (d.flags & kDeclSpecialization) || d.tok < 2 || !tok_is(s, d.tok - 1, Tok::ColonColon) ||
        p->scopes.data[d.scope].kind != ScopeKind::Class || !scope_is_templated(p, d.scope)) {
        return;
    }
    // (Of an explicit specialization, "template<> template<class U = int> void A<char>::f() {}", they are its own.)
    for (u32 t = d.tok, steps = 0; t > 2 && steps < 256 && !tok_is(s, t, Tok::Semi) && !tok_is(s, t, Tok::RBrace); --t, ++steps) {
        if (kw_at(s, t - 2) == Kw::template_ && tok_is(s, t - 1, Tok::Less) && tok_is(s, t, Tok::Greater)) return;
    }
    u32 params[64];  // plain-data-ok: template_params fills what it counts
    const u32 n = template_params(s, decl, params, 64);
    for (u32 i = 0; i < n && i < 64; ++i) {
        if (p->decls.data[params[i]].parent == decl && parameter_has_default(s, params[i])) {
            return sema_report(s, p->decls.data[params[i]].tok, DiagSeverity::Error, DiagCode::DefaultArgumentAddedOutside);
        }
    }
}

// "template<class T> void f(T); template<class T> void f(T a = T()) {}": a function template is given the default arguments of its
// function where it is first declared.
static void check_default_added_to_template(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::FunctionTemplate || d.target == 0 || d.name == 0 || d.name >= kNameSpecial || (d.flags & (kDeclSpecialization | kDeclFriend | kDeclHidden)) ||
        p->scopes.data[d.scope].kind == ScopeKind::Class || p->module_unit != 0 || p->module_imported) {
        return;
    }
    u32 given = 0;
    for (u32 c = p->decls.data[d.target].first_child; c != 0 && given == 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Param && p->decls.data[c].init != 0) given = c;
    }
    for (u32 x = d.prev_named, steps = 0; given != 0 && x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& other = p->decls.data[x];
        if (other.kind != DeclKind::FunctionTemplate || other.scope != d.scope || other.target == 0 || (other.flags & (kDeclSpecialization | kDeclFriend | kDeclHidden))) continue;
        if (function_template_redefined(s, decl, x)) return sema_report(s, p->decls.data[given].tok, DiagSeverity::Error, DiagCode::DefaultArgumentAddedToTemplate);
    }
}

// A deduction guide, "A(int) -> A<int>;": what it returns, where it stands, its template parameters, and that it is
// written once.
static void check_guide(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.name != kNameDeductionGuide || tok_at(s, d.tok).kind != Tok::Identifier || !tok_is(s, d.tok + 1, Tok::LParen)) return;
    const u32 named = tok_at(s, d.tok).ident;
    u32 close = skip_group(s, d.tok + 1, p->toks.count);
    u32 end = close;
    while (end < p->toks.count && end < d.tok + 512 && !tok_is(s, end, Tok::Semi)) ++end;
    // "template <...> explicit A(T) -> A<T>": where it begins.
    u32 head = d.tok;
    for (u32 steps = 0; head > 1 && steps < 128 && !tok_is(s, head - 1, Tok::Semi) && !tok_is(s, head - 1, Tok::RBrace) && !tok_is(s, head - 1, Tok::LBrace) && !tok_is(s, head - 1, Tok::Colon); ++steps) --head;
    // ("template<> A(char) -> A<char>;": a guide is not specialized.)
    for (u32 t = head; t + 2 < d.tok; ++t) {
        if (kw_at(s, t) == Kw::template_ && tok_is(s, t + 1, Tok::Less) && tok_is(s, t + 2, Tok::Greater)) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::GuideForm);
    }
    // Its class template is declared in the same scope.
    const u32 home = p->scopes.data[d.scope].kind == ScopeKind::TemplateParams ? p->scopes.data[d.scope].parent : d.scope;
    const u32* found = p->names.find((u64{home} << 32) | named);
    bool here = false;
    for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        here = here || p->decls.data[x].kind == DeclKind::ClassTemplate || p->decls.data[x].kind == DeclKind::UsingDecl;
    }
    if (!here) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::GuideForm);
    u32 arrow = close;
    while (arrow < end && !tok_is(s, arrow, Tok::Arrow)) ++arrow;
    if (arrow + 2 < end) {
        // (A qualified result, "N::A<int>", is left alone.)
        const bool qualified = tok_is(s, arrow + 2, Tok::ColonColon) || tok_is(s, arrow + 1, Tok::ColonColon);
        if (!qualified && !(tok_at(s, arrow + 1).kind == Tok::Identifier && tok_at(s, arrow + 1).ident == named && tok_is(s, arrow + 2, Tok::Less))) {
            return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::GuideResult);
        }
    }
    // (Every parameter of its head stands in its parameters' types, or has a default.)
    if (d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate) {
        u32 params[64];  // plain-data-ok: template_params fills what it counts
        const u32 n = template_params(s, d.parent, params, 64);
        for (u32 i = 0; i < n && i < 64; ++i) {
            const Decl& param = p->decls.data[params[i]];
            if (param.name == 0 || param.name >= kNameSpecial || (param.flags & kDeclPack) || parameter_has_default(s, params[i])) continue;
            bool used = false;
            for (u32 t = d.tok + 2; t < close && !used; ++t) used = tok_at(s, t).kind == Tok::Identifier && tok_at(s, t).ident == param.name;
            // (Or in the head beside its own declaration: "template <class M, class T, M T::*F>", where F's type tells M and T.)
            for (u32 t = head; t < d.tok && !used; ++t) used = t != param.tok && tok_at(s, t).kind == Tok::Identifier && tok_at(s, t).ident == param.name;
            if (!used) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::GuideForm);
        }
    }
    // (A template's guide is listed by the template.)
    const u32 self = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate ? d.parent : decl;
    for (u32 x = p->decls.data[self].prev_named, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        const bool templated = p->decls.data[x].kind == DeclKind::FunctionTemplate;
        if (templated != (self != decl) || p->decls.data[x].scope != p->decls.data[self].scope || p->decls.data[x].name != d.name) continue;
        // (The function a template declares follows it.)
        u32 function = x;
        for (u32 next = x + 1; templated && next < decl && next < x + 128; ++next) {
            if (p->decls.data[next].kind == DeclKind::Function && p->decls.data[next].parent == x) {
                function = next;
                break;
            }
        }
        if (templated && function == x) continue;
        const Decl& o = p->decls.data[function];
        u32 other_head = o.tok;
        for (u32 k = 0; other_head > 1 && k < 128 && !tok_is(s, other_head - 1, Tok::Semi) && !tok_is(s, other_head - 1, Tok::RBrace) && !tok_is(s, other_head - 1, Tok::LBrace) &&
                        !tok_is(s, other_head - 1, Tok::Colon); ++k) --other_head;
        u32 other = o.tok;
        while (other < p->toks.count && other < o.tok + 512 && !tok_is(s, other, Tok::Semi)) ++other;
        if (written_alike(s, head, end, other_head, other)) return sema_report_more(s, d.tok, DiagSeverity::Error, DiagCode::FunctionRedefined, o.tok, Str{});
    }
}

// "template void A<int>::nope();": an explicit instantiation of a member that the class does not declare.
static void check_instantiated_member(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const Scope& home = p->scopes.data[d.scope];
    if (d.kind != DeclKind::Function || !(d.reserved & kFunctionInstantiation) || home.kind != ScopeKind::Class || home.owner == 0 || d.parent == home.owner || d.name == 0 ||
        d.name >= kNameSpecial || d.tok < 3 || !tok_is(s, d.tok - 1, Tok::ColonColon)) {
        return;
    }
    // Where the qualifier begins: "N::A<int*>::f".
    u32 first = d.tok - 1;
    for (u32 steps = 0; steps < 16 && first > 1 && tok_is(s, first, Tok::ColonColon); ++steps) {
        u32 name = first - 1;
        if (tok_is(s, name, Tok::Greater) || tok_is(s, name, Tok::GreaterGreater)) {
            u32 depth = 0;
            for (; name > 1; --name) {
                if (tok_is(s, name, Tok::Greater)) ++depth;
                else if (tok_is(s, name, Tok::GreaterGreater)) depth += 2;
                else if (tok_is(s, name, Tok::Less) && --depth == 0) break;
                else if (tok_is(s, name, Tok::Semi) || tok_is(s, name, Tok::LBrace) || tok_is(s, name, Tok::RBrace)) return;
            }
            --name;
        }
        if (tok_at(s, name).kind != Tok::Identifier) return;
        first = name;
        if (!tok_is(s, first - 1, Tok::ColonColon)) break;
        --first;
    }
    // The class its arguments make, and what that is made from: the template, or a specialization of it.
    QualType type = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, first, d.tok - 1, Env{0, decl}, &type, &is_namespace, &why) || is_namespace || type == 0 || is_unresolved(s, type)) return;
    const Type named = canonical_type(s, type);
    u32 def = 0;
    u32 env = 0;
    if (named.kind != TypeKind::Record || named.a == 0 || !class_pattern(s, named.a, named.d, &def, &env, &why) || def == 0 || !(p->decls.data[def].flags & kDeclDefinition)) return;
    // (Whatever it declares by the name: a member template is filed here too, and a static member's instantiation reads as
    // a function's.)
    const u32 inside = p->decls.data[def].own_scope;
    if (inside == 0) return;
    bool brought = false;
    bool declared = false;
    bool defined = false;
    bool templates_alone = true;  // all that is declared by the name is a member template
    const u32* found = p->names.find((u64{inside} << 32) | d.name);
    for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (steps == 64) return;
        if (x != decl && o.scope == inside && !(o.flags & kDeclFriend) && !(o.reserved & kFunctionInstantiation) && o.kind != DeclKind::UsingDecl) {
            declared = true;
            templates_alone = templates_alone && o.kind == DeclKind::FunctionTemplate;
            // (A static data member is defined by what gives it a value for good, or outside; a member template by a body.)
            if (o.kind == DeclKind::Var) {
                defined = defined || has_specifier(s, x, Kw::constexpr_) || has_specifier(s, x, Kw::inline_);
                continue;
            }
            if (o.kind == DeclKind::FunctionTemplate && o.target != 0) {
                const Decl& fn = p->decls.data[o.target];
                const DeclSyntax* written = syntax_or_null(s, o.target);
                defined = defined || fn.init != 0 || (fn.flags & kDeclDefinition) || (written != nullptr && (written->extra & (kSyntaxPure | kSyntaxDefaulted | kSyntaxDeleted)));
                continue;
            }
            const DeclSyntax* ox = o.kind == DeclKind::Function ? syntax_or_null(s, x) : nullptr;
            // (A body, "= 0" and the like, or what may be a template or no function: one of these may be what is meant.)
            defined = defined || ox == nullptr || o.init != 0 || (ox->extra & (kSyntaxPure | kSyntaxDefaulted | kSyntaxDeleted)) || p->scopes.data[inside].owner != def;
        }
        brought = brought || (o.scope == inside && o.kind == DeclKind::UsingDecl);
    }
    if (declared) {
        // "template void S<int>::f();" of an "f" that has no body: there is nothing to instantiate.
        bool external = false;
        for (u32 t = first, steps = 0; t > 0 && steps < 16 && !external; --t, ++steps) {
            if (tok_is(s, t - 1, Tok::Semi) || tok_is(s, t - 1, Tok::RBrace) || tok_is(s, t - 1, Tok::LBrace)) break;
            external = kw_at(s, t - 1) == Kw::extern_;
        }
        // (A body written outside the class, or a specialization's, is in no chain of the name. Of a specialization that is declared
        // alone clang only warns.)
        if (!defined && !external) {
            outside_definitions(s);
            const u32* head = s->outside_defs.find((u64{inside} << 32) | d.name);
            defined = head != nullptr && *head != 0;
        }
        if (!defined && !external && (named.d != 0 || templates_alone) && !pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::InstantiationUndefined);
        return;
    }
    // ("template void D::f(int);" of a base's f is that one's, but not where D names it with "using".)
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!brought && !class_bases(s, def, env, &bases, &base_count, &why)) return;
    for (u32 i = 0; i < base_count; ++i) {
        const BaseSpec base = bases[i];
        u32 member = 0;
        u32 member_inst = 0;
        const Found in_base = lookup_in_class(s, base.decl, base.inst, d.name, &member, &member_inst, &why, 1);
        s->through_virtual = false;
        if (in_base != Found::No) return;
    }
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DefinesNoMember);
}

// Whether class `owner`, written out in namespace scope, declares functions of `decl`'s name and no template among them.
static bool specializes_no_member(Sema* s, u32 decl, u32 owner) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    // (Neither the class nor one around it is made from a template.)
    for (u32 around = owner, steps = 0;; ++steps) {
        const u32 scope = p->decls.data[around].scope;
        if (steps == 16 || (p->decls.data[around].flags & (kDeclTemplated | kDeclSpecialization)) || (p->scopes.data[scope].flags & kScopeTemplated)) return false;
        if (p->scopes.data[scope].kind == ScopeKind::Namespace) break;
        if (p->scopes.data[scope].kind != ScopeKind::Class) return false;
        around = p->scopes.data[scope].owner;
    }
    bool member = false;
    const u32* named = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (steps == 64 || (o.scope == d.scope && (o.kind == DeclKind::UsingDecl || o.kind == DeclKind::FunctionTemplate || o.kind == DeclKind::VarTemplate))) return false;
        if (o.scope == d.scope && o.parent != 0 && o.parent != owner && p->decls.data[o.parent].parent == owner) return false;
        member = member || (o.scope == d.scope && o.parent == owner && (o.kind == d.kind || (o.kind == DeclKind::Field && d.kind == DeclKind::Var)));
    }
    return member;
}

// Whether `owner` is the class of a template that has specializations: a member written outside one of them, "template <> A<int*>::x",
// may be one that only the specialization declares.
static bool of_specialized_template(const Parser* p, u32 owner) {
    const u32 tmpl = p->decls.data[owner].parent;
    return tmpl != 0 && p->decls.data[tmpl].kind == DeclKind::ClassTemplate && (p->decls.data[tmpl].reserved & kTemplateSpecialized);
}

// "template <class T> class A<T>::C {};" where A declares no C.
static void check_defined_member_class(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const Scope& home = p->scopes.data[d.scope];
    if ((d.kind != DeclKind::Class && d.kind != DeclKind::ClassTemplate) || home.kind != ScopeKind::Class || home.owner == 0 || !(d.flags & kDeclDefinition) || (d.flags & kDeclSpecialization) ||
        !(p->decls.data[home.owner].flags & kDeclTemplated) || d.parent == home.owner || d.name == 0 || d.name >= kNameSpecial || d.tok == 0 || !tok_is(s, d.tok - 1, Tok::ColonColon) ||
        of_specialized_template(p, home.owner)) {
        return;
    }
    const u32* named = p->names.find((u64{d.scope} << 32) | d.name);
    for (u32 x = named != nullptr ? *named : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& o = p->decls.data[x];
        if (steps == 64 || (o.scope == d.scope && (o.parent == home.owner || o.kind == DeclKind::UsingDecl))) return;
        // (A member template's class is under its parameters.)
        if (o.scope == d.scope && o.parent != 0 && p->decls.data[o.parent].parent == home.owner) return;
    }
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DefinesNoMember);
}

static void check_member_headers(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.kind != DeclKind::Function && d.kind != DeclKind::Var) || d.tok < 4 || !tok_is(s, d.tok - 1, Tok::ColonColon)) return;
    const Headers h = headers_before(s, d.tok);
    if (h.empty_after) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::MemberTemplateHeaders);
    const Scope& home = p->scopes.data[d.scope];
    if (home.kind != ScopeKind::Class || home.owner == 0 || h.count != 1) return;
    const Decl& owner = p->decls.data[home.owner];
    if (owner.kind != DeclKind::Class) return;
    if (h.first_params == 0) {
        // ("template<> struct A<int> { void f(); };" is written out: "void A<int>::f() {}" defines its member. But a member
        // template of it has specializations: "template<> void A<int>::g<char>() {}".)
        if (tok_is(s, d.tok + 1, Tok::Less)) return;
        for (u32 x = owner.first_child; x != 0; x = p->decls.data[x].next) {
            const Decl& e = p->decls.data[x];
            if (e.name == d.name && (e.kind == DeclKind::FunctionTemplate || e.kind == DeclKind::VarTemplate)) return;
        }
        if ((owner.flags & kDeclSpecialization) && !(owner.reserved & kClassInstantiation) && headers_before(s, owner.tok).first_params == 0 &&
            headers_before(s, owner.tok).count == 1) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::MemberTemplateHeaders);
        }
        return;
    }
    if (owner.flags & kDeclSpecialization) {
        const Headers theirs = headers_before(s, owner.tok);
        if (theirs.count == 1 && theirs.first_params != 0 && theirs.first_params != h.first_params) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::MemberTemplateHeaders);
    }
}

}  // namespace

void check_template_declaration(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (p->lang_c || d.scope == 0 || (d.flags & (kDeclHidden | kDeclLambda)) || pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) return;
    if (d.kind == DeclKind::Function) check_defaulted_operator(s, decl);
    // ("D(const D& = D()) = default;".)
    if (d.kind == DeclKind::Function && d.first_child != 0) {
        const DeclSyntax* written = syntax_or_null(s, decl);
        if (written != nullptr && (written->extra & kSyntaxDefaulted)) {
            for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
                if (p->decls.data[c].kind == DeclKind::Param && p->decls.data[c].parent == decl && p->decls.data[c].init != 0) {
                    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DefaultedForm);
                    break;
                }
            }
        }
    }
    // ("template <class T = int> friend void f();", [temp.param]/12: only a friend's definition may give one.)
    // (Read again: what is asked above may have moved the list of declarations.)
    if (const Decl now = p->decls.data[decl]; now.kind == DeclKind::FunctionTemplate && now.target != 0 && now.target < p->decls.count && p->decls.data[now.target].kind == DeclKind::Function) {
        const u32 flags = now.flags | p->decls.data[now.target].flags;
        if ((flags & kDeclFriend) && !(flags & kDeclDefinition)) {
            u32 params[64];  // plain-data-ok: template_params fills what it counts
            const u32 n = template_params(s, decl, params, 64);
            for (u32 i = 0; i < n && i < 64; ++i) {
                if (!parameter_has_default(s, params[i])) continue;
                sema_report(s, p->decls.data[params[i]].tok, DiagSeverity::Error, DiagCode::FriendTemplateDefault);
                break;
            }
        }
    }
    if (d.flags & kDeclFriend) return;
    if (d.kind == DeclKind::Var && p->scopes.data[d.scope].kind == ScopeKind::Class && has_specifier(s, decl, Kw::static_)) {
        // (Nor may a class inside an unnamed one have one.)
        for (u32 scope = d.scope, steps = 0; scope != 0 && p->scopes.data[scope].kind == ScopeKind::Class && steps < 16; ++steps) {
            const u32 around = p->scopes.data[scope].owner;
            if (around == 0 || (p->decls.data[around].flags & kDeclLambda)) break;
            if (p->decls.data[around].name == 0 || (p->decls.data[around].flags & kDeclTypedefName)) return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::StaticInAnonymousUnion);
            scope = p->decls.data[around].scope;
        }
    }
    if (d.kind == DeclKind::FunctionTemplate && d.name == kNameDestructor && p->scopes.data[d.scope].kind == ScopeKind::Class) {
        return sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DestructorTemplate);
    }
    check_instantiated_member(s, decl);
    check_default_added_to_member(s, decl);
    check_default_added_to_template(s, decl);
    check_guide(s, decl);
    check_specialized_where_declared(s, decl);
    check_may_be_specialized(s, decl);
    check_member_headers(s, decl);
    check_defined_member_class(s, decl);
    check_instantiated_undefined(s, decl);
    const Scope& home = p->scopes.data[d.scope];
    // ("template void g<int>(int&);" of "template <class T> void g(const T&);", a function no template here makes. Of a
    // namespace's or an ordinary class's templates.)
    if (d.kind == DeclKind::Function && (d.reserved & kFunctionInstantiation) && d.name != 0 && d.name < kNameSpecial && d.tok != 0 && tok_is(s, d.tok + 1, Tok::Less) &&
        !(home.flags & kScopeTemplated) && (home.kind == ScopeKind::Namespace || (home.kind == ScopeKind::Class && home.owner != 0 && !(p->decls.data[home.owner].flags & (kDeclTemplated | kDeclSpecialization)))) &&
        p->module_unit == 0 && !p->module_imported && specializes_no_template(s, decl) && !instantiated_by_what_it_says(s, decl)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NoTemplateToSpecialize);
        return;
    }
    if (d.kind == DeclKind::Function && (d.flags & kDeclSpecialization) && !(d.flags & kDeclTemplated) && !(d.reserved & kFunctionInstantiation) && home.kind == ScopeKind::Namespace &&
        !(home.flags & kScopeTemplated) && d.name != 0 && (d.name < kNameSpecial || d.name >= kNameOperatorTok) && d.tok != 0 && specializes_no_template(s, decl)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NoTemplateToSpecialize);
        return;
    }
    const u32 owner = home.kind == ScopeKind::Class ? home.owner : 0;
    // ("template<> void A::f() {}" where A is no template, nor a member of one, and has no member template "f".)
    if (owner != 0 && (d.kind == DeclKind::Function || d.kind == DeclKind::Var) && (d.flags & kDeclSpecialization) && !(d.flags & kDeclTemplated) && !(d.reserved & kFunctionInstantiation) && d.parent != owner &&
        d.name != 0 && (d.name < kNameSpecial || d.name >= kNameOperatorTok || d.name == kNameConstructor || d.name == kNameDestructor || d.name == kNameConversion) && d.tok != 0 &&
        !(home.flags & kScopeTemplated) &&
        !(p->decls.data[owner].flags & (kDeclTemplated | kDeclSpecialization)) && !decl_is_dependent(s, owner) && specializes_no_member(s, decl, owner)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NoTemplateToSpecialize);
        return;
    }
    // ("enum { e }; int e;": a member and an enumerator of one name.)
    if (owner != 0 && d.name != 0 && d.name < kNameSpecial && (d.kind == DeclKind::Enumerator || d.kind == DeclKind::Field || d.kind == DeclKind::Var || d.kind == DeclKind::Function)) {
        for (u32 x = d.prev_named, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& e = p->decls.data[x];
            if (e.scope != d.scope || (e.flags & (kDeclFriend | kDeclHidden))) continue;
            const bool value = e.kind == DeclKind::Field || e.kind == DeclKind::Var || e.kind == DeclKind::Function;
            if (d.kind == DeclKind::Enumerator ? value : e.kind == DeclKind::Enumerator) {
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::EnumeratorAndMember);
                return;
            }
        }
    }
    if ((d.kind == DeclKind::VarTemplate || d.kind == DeclKind::Var) && (d.flags & kDeclSpecialization) && d.target != 0 && p->decls.data[d.target].kind == DeclKind::VarTemplate) {
        check_partial_parameters(s, decl);
        check_partial_arguments(s, decl);
        check_specializes_something(s, decl, true);
        check_partial_defined_again(s, decl);
        return;
    }
    if (d.kind == DeclKind::ClassTemplate || (d.kind == DeclKind::VarTemplate && !(d.flags & kDeclSpecialization))) check_requires_agrees(s, decl);
    if (d.kind == DeclKind::ClassTemplate || d.kind == DeclKind::AliasTemplate || d.kind == DeclKind::VarTemplate) {
        if ((d.flags & kDeclSpecialization) || (d.target != 0 && (p->decls.data[d.target].flags & (kDeclFriend | kDeclSpecialization)))) return;
        check_template_parameters(s, decl);
    }
    if (d.kind == DeclKind::ClassTemplate || (d.kind == DeclKind::Class && !(d.flags & (kDeclTemplated | kDeclSpecialization)))) {
        if (d.name == 0 || d.name >= kNameSpecial || home.kind == ScopeKind::Block || home.kind == ScopeKind::TemplateParams) return;
        if (d.kind == DeclKind::Class && !(tok_is(s, d.tok + 1, Tok::Semi) || (d.flags & kDeclDefinition))) return;
        const DeclKind other = d.kind == DeclKind::Class ? DeclKind::ClassTemplate : DeclKind::Class;
        for (u32 x = d.prev_named, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& e = p->decls.data[x];
            if (e.scope != d.scope || e.kind != other || (e.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden))) continue;
            // ("class C;" declares it too; an elaborated name elsewhere, "friend class C;", is not looked at.)
            const bool forward = e.kind == DeclKind::Class && !(e.flags & kDeclDefinition) && tok_is(s, e.tok + 1, Tok::Semi) && e.tok >= 2 &&
                                 (kw_at(s, e.tok - 1) == Kw::class_ || kw_at(s, e.tok - 1) == Kw::struct_) && (tok_is(s, e.tok - 2, Tok::Semi) || tok_is(s, e.tok - 2, Tok::LBrace) || tok_is(s, e.tok - 2, Tok::RBrace));
            if (e.kind == DeclKind::Class && !(e.flags & kDeclDefinition) && !forward) continue;
            if (e.kind == DeclKind::ClassTemplate && e.target != 0 && (p->decls.data[e.target].flags & kDeclFriend)) continue;
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::TemplateKindRedeclared);
            return;
        }
    }
    if (d.kind == DeclKind::Class && (d.flags & kDeclSpecialization) && d.target != 0 && p->decls.data[d.target].kind == DeclKind::ClassTemplate) {
        if (d.reserved & kClassInstantiation) {
            check_instantiation_defined(s, decl);
            return;
        }
        check_partial_parameters(s, decl);
        check_partial_arguments(s, decl);
        check_specializes_something(s, decl, false);
        check_partial_defined_again(s, decl);
        return;
    }
    if (d.kind == DeclKind::Concept) {
        for (u32 x = d.prev_named, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            if (p->decls.data[x].kind == DeclKind::Concept && p->decls.data[x].scope == d.scope) {
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ConceptRedefined);
                return;
            }
        }
        return;
    }
    if (d.kind == DeclKind::Function && d.tok + 1 < p->toks.count && tok_is(s, d.tok + 1, Tok::Less) && d.name != 0 && d.name < kNameSpecial) {
        u32 params[64];  // plain-data-ok: template_params fills what it counts
        if (template_params(s, decl, params, 64) != 0) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionPartialSpecialization);
            return;
        }
    }
    if (owner == 0) return;
    const Decl& c = p->decls.data[owner];
    if (d.kind == DeclKind::Function && d.name == kNameDestructor && d.parent == owner && c.name != 0 && d.tok > 0 && tok_is(s, d.tok - 1, Tok::Tilde) &&
        tok_at(s, d.tok).kind == Tok::Identifier && tok_at(s, d.tok).ident != c.name) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DestructorName);
        return;
    }
    if (d.kind == DeclKind::Function && !(d.flags & kDeclSpecialization) && d.parent != owner && d.tok >= 3 && tok_is(s, d.tok - 1, Tok::ColonColon) &&
        tok_at(s, d.tok - 2).kind == Tok::Identifier && tok_at(s, d.tok - 2).ident == c.name && tok_is(s, d.tok + 1, Tok::LParen)) {
        const DeclSyntax* x = syntax_or_null(s, decl);
        if (x != nullptr && (x->extra & kSyntaxDeleted)) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::DeletedNotFirst);
            return;
        }
    }
    if (d.kind == DeclKind::Function || d.kind == DeclKind::FunctionTemplate || d.kind == DeclKind::Var) check_member_of_template(s, decl);
}

bool template_param_has_default(Sema* s, u32 tmpl, u32 param, u32 index) { return param_has_default(s, tmpl, param, index); }

}  // namespace uc
