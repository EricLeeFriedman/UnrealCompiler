// Record layout, Microsoft ABI.
//
// Follows clang's MicrosoftRecordLayoutBuilder (clang/lib/AST/RecordLayoutBuilder.cpp), which
// matches cl.exe: bases with a vfptr are laid out first, the vfptr and vbptr are injected after
// the fields and push everything after them back, #pragma pack and /Zp cap field alignment,
// __declspec(align) sets a required alignment that pack cannot lower, and an empty class has
// size 1 but contributes no size as a base.
//
// A class is laid out in an instance: its definition's tokens are read with the template
// parameters around it standing for that instance's arguments, so one definition gives a
// layout for each specialization that needs one.
#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

bool lambda_captures_something(const Sema* s, u32 lambda) {
    const u32 open = s->p->nodes.data[lambda].tok;
    if (tok_is(s, open + 1, Tok::RSquare)) return false;
    if ((tok_is(s, open + 1, Tok::Amp) || tok_is(s, open + 1, Tok::Equal)) && tok_is(s, open + 2, Tok::RSquare)) return false;
    u32 depth = 0;
    for (u32 t = open; t < s->p->toks.count; ++t) {
        const Tok kind = tok_at(s, t).kind;
        if (kind == Tok::Ellipsis) return false;
        if (kind == Tok::LSquare || kind == Tok::LParen || kind == Tok::LBrace) ++depth;
        if ((kind == Tok::RSquare || kind == Tok::RParen || kind == Tok::RBrace) && --depth == 0) return true;
    }
    return false;
}

bool closure_is_empty(Sema* s, QualType closure) {
    const Type c = canonical_type(s, closure);
    if (lambda_captures_nothing(s, c.a)) return true;
    const u64* known = s->closure_sizes.find(closure_key(c.a, c.d, c.b));
    return known != nullptr && (*known & kClosureHoldsNothing);
}


namespace {

struct FieldInfo {
    u32 decl;         // a Field, or an anonymous member's Class
    QualType type;
    u64 size;
    u32 align;        // natural alignment of the type
    u32 own_align;    // alignas / __declspec(align) on the field
    u32 type_required;  // the type's own alignment if alignment is required by it, else 0
    u32 width;        // a bit-field's width
    bool is_bitfield;
    const RecordLayout* record;  // the layout of the field's (element) record type, if any
    bool is_record;       // the type is a class, not an array of one
    bool no_unique_address;  // [[msvc::no_unique_address]] on a class or an array of one
    bool overlapping;     // ... and the class is empty with no fields: the field takes no room
};

struct Facts {
    const BaseSpec* bases;
    u32 base_count;
    bool polymorphic;
    bool new_slot;       // a virtual function that overrides nothing
    bool user_ctor_dtor;
    bool user_ctor;
};

bool fail(Why* out, Why why) {
    *out = why;
    return false;
}

bool same_entity(Entity a, Entity b) { return a.decl == b.decl && a.inst == b.inst; }
Entity entity_of(const BaseSpec& base) { return Entity{base.decl, base.inst}; }
Entity entity_of(const BasePlace& base) { return Entity{base.decl, base.inst}; }

// ---- bases ----------------------------------------------------------------------------------

// The direct bases of class definition `def` in `inst`, read from its base clause.
static bool read_bases_bound(Sema* s, u32 def, u32 inst, BaseSpec* out, u32 cap, u32* count, Why* why, bool known_only);
bool read_bases(Sema* s, u32 def, u32 inst, BaseSpec* out, u32 cap, u32* count, Why* why) {
    // (Of a class of a generic lambda's body, "struct S : Tag<decltype(x)>... {}": with the types of its call.)
    const u32 call_subs = bind_call_subs(s, inst);
    const bool read = read_bases_bound(s, def, inst, out, cap, count, why, false);
    s->pack_subs.truncate(s->pack_subs.count - call_subs);
    return read;
}
// With `known_only`, without the bases whose types are not known.
static bool read_bases_bound(Sema* s, u32 def, u32 inst, BaseSpec* out, u32 cap, u32* count, Why* why, bool known_only) {
    *count = 0;
    const DeclSyntax* sx = syntax_or_null(s, def);
    if (sx == nullptr || sx->spec_end == 0) return fail(why, Why::Syntax);
    Env env = {inst, def};
    u32 end = sx->spec_end;
    u32 t = sx->spec_first + 1;
    while (t < end && !tok_is(s, t, Tok::Colon)) {
        const PpToken& tok = tok_at(s, t);
        Kw k = kw_of(tok);
        if (tok.kind == Tok::Less) {
            u32 after = skip_template_args(s, t);
            t = after != 0 ? after : t + 1;
        } else if ((tok.kind == Tok::LSquare && t + 1 < end && tok_is(s, t + 1, Tok::LSquare)) || k == Kw::declspec || k == Kw::attribute ||
                   k == Kw::alignas_) {
            t = skip_attribute(s, t, end);
        } else {
            ++t;
        }
    }
    if (t >= end) return true;
    ++t;
    // (A base's access: as written, or a class's private and a struct's public.)
    u8 default_access = kw_at(s, sx->spec_first) == Kw::class_ ? kBaseSpecPrivate : kBaseSpecPublic;
    while (t < end) {
        bool is_virtual = false;
        u8 access = default_access;
        for (;;) {
            Kw k = kw_at(s, t);
            if (k == Kw::virtual_) {
                is_virtual = true;
                ++t;
            } else if (k == Kw::public_ || k == Kw::protected_ || k == Kw::private_) {
                access = k == Kw::public_ ? kBaseSpecPublic : k == Kw::protected_ ? kBaseSpecProtected : kBaseSpecPrivate;
                ++t;
            } else if (tok_is(s, t, Tok::LSquare) || k == Kw::declspec || k == Kw::attribute) {
                t = skip_attribute(s, t, end);
            } else {
                break;
            }
        }
        u32 name_first = t;
        QualType type = 0;
        if (kw_at(s, t) == Kw::decltype_ && t + 1 < end && tok_is(s, t + 1, Tok::LParen) && !tok_is(s, skip_group(s, t + 1, end), Tok::ColonColon)) {
            // "struct has_load : decltype(test<T>(0)) {}": the type of that expression.
            u32 close = skip_group(s, t + 1, end);
            type = read_type_id(s, t, close, env);
            t = close;
        } else {
            type = read_type_name_at(s, &t, end, env);
        }
        u32 name_end = t;
        u32 packs[8] = {};
        u32 found = 0;
        u32 elements = 1;
        bool expands = t < end && tok_is(s, t, Tok::Ellipsis);
        if (expands) {
            // "Bases...": one base for each element of the pack.
            ++t;
            if (!find_base_packs(s, name_first, name_end, env, packs, 8, &found, &elements)) return fail(why, Why::Dependent);
        }
        for (u32 i = 0; i < elements; ++i) {
            if (expands) {
                pack_begin(s, packs, found, env, i);
                u32 at = name_first;
                type = read_type_name_at(s, &at, name_end, env);
                pack_end(s, found);
            }
            if (known_only && (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record)) continue;
            if (is_unresolved(s, type)) return fail(why, unresolved_why(s, type));
            const Type c = canonical_type(s, type);
            if (c.kind == TypeKind::Closure && !is_virtual) {
                // A lambda's closure, "template <class... Ts> struct TOverloaded : Ts... {}".
                if (*count >= cap) return fail(why, Why::Syntax);
                BaseSpec spec = {};
                spec.inst = canonical(s, type) & ~kQualMask;
                spec.access = access;
                out[(*count)++] = spec;
                continue;
            }
            if (c.kind != TypeKind::Record) return fail(why, Why::Substitution);
            u32 base_def = 0;
            u32 base_env = 0;
            if (!class_pattern(s, c.a, c.d, &base_def, &base_env, why)) return false;
            if (*count >= cap) return fail(why, Why::Syntax);
            BaseSpec spec = {};
            spec.decl = c.a;
            spec.inst = c.d;
            spec.is_virtual = is_virtual ? 1 : 0;
            spec.access = access;
            spec.at = name_first - sx->spec_first <= 0xffff ? static_cast<u16>(name_first - sx->spec_first) : 0;
            out[(*count)++] = spec;
        }
        if (t < end && tok_is(s, t, Tok::Comma)) {
            ++t;
            continue;
        }
        break;
    }
    return true;
}

// ---- virtual functions ----------------------------------------------------------------------

bool same_signature(Sema* s, Entity a, Entity b, bool* unknown) {
    QualType ta = decl_type(s, a.decl, a.inst);
    QualType tb = decl_type(s, b.decl, b.inst);
    if (ta == 0 || tb == 0) {
        *unknown = true;
        return false;
    }
    const Type fa = canonical_type(s, ta);
    const Type fb = canonical_type(s, tb);
    if (fa.kind != TypeKind::Function || fb.kind != TypeKind::Function) {
        if (fa.kind == TypeKind::Unresolved || fb.kind == TypeKind::Unresolved) *unknown = true;
        return false;
    }
    u16 mask = kTypeVariadic | kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue;
    if ((fa.flags & mask) != (fb.flags & mask) || fa.c != fb.c) return false;
    bool unsure = false;
    for (u32 i = 0; i < fa.c; ++i) {
        QualType pa = s->type_lists.data[fa.b + i];
        QualType pb = s->type_lists.data[fb.b + i];
        if (pa == pb) continue;
        if (!is_unresolved(s, pa) && !is_unresolved(s, pb)) return false;
        // (One that is not known, or two spelled otherwise, may still be the same type: not told, unless another parameter differs.)
        if (!is_unresolved(s, pa) || !is_unresolved(s, pb) || !same_type_as_written(s, pa, pb, 0)) unsure = true;
    }
    if (unsure) {
        *unknown = true;
        return false;
    }
    // What a conversion function converts to is its name (which its type does not say).
    if (s->p->decls.data[a.decl].name == kNameConversion) {
        QualType ca = conversion_target(s, a.decl, a.inst);
        QualType cb = conversion_target(s, b.decl, b.inst);
        if (ca == 0 || cb == 0) {
            *unknown = true;
            return false;
        }
        if (canonical(s, ca) != canonical(s, cb) && !same_type_as_written(s, ca, cb, 0)) return false;
    }
    return true;
}

u8 method_facts(Sema* s, u32 fn, u32 inst, bool* unknown);

}  // namespace

// The first of the functions named `name` that class definition `cls` declares, in
// Sema::member_fn_list, + 1; 0 if it declares none. (Listed once for each class: a class with
// hundreds of members is asked about for each function of each class derived from it.)
u32 member_functions(Sema* s, u32 cls, u32 name) {
    const Parser* p = s->p;
    bool added = false;
    s->member_fns_listed.find_or_add(cls, 1, &added);
    if (added) {
        // (Each name's list is made from the last declared back, so that it starts with the first.)
        u32 count = 0;
        for (u32 m = p->decls.data[cls].first_child; m != 0; m = p->decls.data[m].next) {
            if (p->decls.data[m].kind == DeclKind::Function) ++count;
        }
        Temp temp = temp_begin(&s->scratch);
        u32* fns = push_array<u32>(&s->scratch, count);
        u32 at = 0;
        for (u32 m = p->decls.data[cls].first_child; m != 0; m = p->decls.data[m].next) {
            if (p->decls.data[m].kind == DeclKind::Function) fns[at++] = m;
        }
        while (at > 0) {
            u32 m = fns[--at];
            u32* head = s->member_fns.find_or_add((u64{cls} << 32) | p->decls.data[m].name, 0);
            MemberFn one = {};
            one.decl = m;
            one.next = *head;
            *head = s->member_fn_list.push(one) + 1;
        }
        temp_end(temp);
    }
    const u32* head = s->member_fns.find((u64{cls} << 32) | name);
    return head != nullptr ? *head : 0;
}

// Adds to `out` the methods of the bases of class definition `cls` (in `inst`) that `fn`
// overrides: on each path up, the first class that declares a matching virtual function.
void find_overridden(Sema* s, u32 cls, u32 inst, Entity fn, Array<Entity>* out, bool* unknown, u32 depth) {
    if (depth > 64) return;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    if (!class_bases(s, cls, inst, &bases, &count, &why)) {
        *unknown = true;
        return;
    }
    const Parser* p = s->p;
    u32 name = p->decls.data[fn.decl].name;
    for (u32 i = 0; i < count; ++i) {
        if (bases[i].decl == 0) continue;  // (a lambda's closure: no virtual functions)
        u32 base = 0;
        u32 base_inst = 0;
        if (!class_pattern(s, bases[i].decl, bases[i].inst, &base, &base_inst, &why)) {
            *unknown = true;
            continue;
        }
        if (base == cls && base_inst == inst) continue;  // ("class Q : Q", an error)
        bool found = false;
        u32 first = member_functions(s, base, name);
        for (u32 at = first; at != 0; at = s->member_fn_list.data[at - 1].next) {
            u32 m = s->member_fn_list.data[at - 1].decl;
            if (p->decls.data[m].flags & kDeclFriend) continue;
            Entity method = {m, base_inst};
            // (A function that is not virtual is not overridden, so its signature is not asked:
            // that of a defaulted "auto operator<=>" needs this class laid out.)
            bool unsure = false;
            if (name != kNameDestructor && !(method_facts(s, m, base_inst, &unsure) & kFactVirtual) && !unsure) continue;
            if (name == kNameDestructor || same_signature(s, fn, method, unknown)) {
                if (method_facts(s, m, base_inst, unknown) & kFactVirtual) {
                    out->push(method);
                    found = true;
                }
            }
        }
        if (!found) {
            if (name == kNameDestructor) {
                // An implicit destructor is virtual if a base's is.
                if (first != 0) continue;  // (one declared)
            }
            find_overridden(s, base, base_inst, fn, out, unknown, depth + 1);
        }
    }
}

// same_signature of a member of a class template, by its type as written: unknown where a parameter's type is not told.
static bool same_written_signature(Sema* s, u32 a, u32 b, bool* unknown) {
    const QualType ta = decl_type_written(s, a);
    const QualType tb = decl_type_written(s, b);
    if (ta == 0 || tb == 0 || canonical_type(s, ta).kind != TypeKind::Function || canonical_type(s, tb).kind != TypeKind::Function) {
        *unknown = true;
        return false;
    }
    const Type fa = canonical_type(s, ta);
    const Type fb = canonical_type(s, tb);
    const u16 mask = kTypeVariadic | kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue;
    if ((fa.flags & mask) != (fb.flags & mask) || fa.c != fb.c) return false;
    for (u32 i = 0; i < fa.c; ++i) {
        const QualType pa = s->type_lists.data[fa.b + i];
        const QualType pb = s->type_lists.data[fb.b + i];
        if (is_unresolved(s, pa) || is_unresolved(s, pb)) {
            *unknown = true;
            return false;
        }
        if (canonical(s, pa) != canonical(s, pb)) return false;
    }
    return true;
}

void find_overridden_of_templated(Sema* s, Entity fn, Array<Entity>* out, bool* unknown) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[fn.decl];
    for (u32 link = p->scopes.data[d.scope].first_link, steps = 0; link != 0 && steps < 64 && !*unknown; link = p->links.data[link].next, ++steps) {
        const ScopeLink& l = p->links.data[link];
        const u32 base = p->scopes.data[l.scope].owner;
        if (l.dependent || base == 0 || p->decls.data[base].kind != DeclKind::Class || (p->scopes.data[l.scope].flags & kScopeTemplated)) {
            *unknown = true;
            return;
        }
        bool found = false;
        for (u32 at = member_functions(s, base, d.name); at != 0; at = s->member_fn_list.data[at - 1].next) {
            const u32 m = s->member_fn_list.data[at - 1].decl;
            bool unsure = false;
            if ((p->decls.data[m].flags & kDeclFriend) || !(method_facts(s, m, 0, &unsure) & kFactVirtual) || !same_written_signature(s, fn.decl, m, unknown)) continue;
            out->push(Entity{m, 0});
            found = true;
        }
        if (!found) find_overridden(s, base, 0, fn, out, unknown, 0);
    }
}

namespace {

// The virtual functions named as `method` that the bases of class definition `cls` show: on each way up, those of the first
// class that declares the name. The first one that no function of that name in `own` overrides; 0 if there is none.
u32 finds_hidden(Sema* s, u32 cls, u32 inst, u32 own, u32 name, u32 depth) {
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    if (depth > 64 || !class_bases(s, cls, inst, &bases, &count, &why)) return 0;
    for (u32 i = 0; i < count; ++i) {
        u32 base = 0;
        u32 base_inst = 0;
        if (bases[i].decl == 0 || !class_pattern(s, bases[i].decl, bases[i].inst, &base, &base_inst, &why) || base == cls) continue;
        const u32 first = member_functions(s, base, name);
        if (first == 0) {
            if (const u32 hidden = finds_hidden(s, base, base_inst, own, name, depth + 1)) return hidden;
            continue;
        }
        for (u32 at = first; at != 0; at = s->member_fn_list.data[at - 1].next) {
            const u32 m = s->member_fn_list.data[at - 1].decl;
            bool unknown = false;
            if (!(method_facts(s, m, base_inst, &unknown) & kFactVirtual) || unknown) continue;
            bool overridden = false;
            for (u32 mine = member_functions(s, own, name); mine != 0 && !overridden && !unknown; mine = s->member_fn_list.data[mine - 1].next) {
                overridden = same_signature(s, Entity{s->member_fn_list.data[mine - 1].decl, 0}, Entity{m, base_inst}, &unknown);
            }
            if (!overridden && !unknown) return m;
        }
    }
    return 0;
}

}  // namespace

u32 hides_virtual(Sema* s, u32 cls, u32 method) {
    const u32 name = s->p->decls.data[method].name;
    // ("using Base::f;" brings the hidden ones back.)
    for (u32 m = s->p->decls.data[cls].first_child; m != 0; m = s->p->decls.data[m].next) {
        if (s->p->decls.data[m].name == name && s->p->decls.data[m].kind != DeclKind::Function) return 0;
    }
    // (One that overrides something itself is meant, as clang takes it.)
    Temp temp = temp_begin(&s->scratch);
    Array<Entity> overridden = {};
    overridden.init(&s->scratch);
    bool unknown = false;
    find_overridden(s, cls, 0, Entity{method, 0}, &overridden, &unknown, 0);
    const bool overrides = overridden.count != 0 || unknown;
    temp_end(temp);
    return overrides ? 0 : finds_hidden(s, cls, 0, cls, name, 0);
}

namespace {

u8 method_facts(Sema* s, u32 fn, u32 inst, bool* unknown) {
    {
        DeclInfo* info = info_of(s, fn, inst);
        if (info->state & kInfoVirtualDone) {
            if (info->facts & kFactOverrideUnknown) *unknown = true;
            return info->facts & (kFactVirtual | kFactOverrides);
        }
    }
    const Parser* p = s->p;
    const Decl d = p->decls.data[fn];
    u8 facts = 0;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    u32 extra = sx != nullptr ? sx->extra : 0;
    bool is_method = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::Class && !(d.flags & kDeclFriend);
    bool unsure = false;
    if (is_method && ((extra & kSyntaxOverride) || ((extra & kSyntaxFinal) && !(extra & kSyntaxVirtual)))) {
        // "override", or "final" without "virtual": it overrides something, or the program is wrong.
        facts = kFactVirtual | kFactOverrides;
    } else if (is_method && !(extra & kSyntaxStatic) && d.name != kNameConstructor) {
        if (extra & kSyntaxVirtual) facts |= kFactVirtual;
        Temp temp = temp_begin(&s->scratch);
        Array<Entity> overridden = {};
        overridden.init(&s->scratch);
        Entity self = {fn, inst};
        find_overridden(s, d.parent, inst, self, &overridden, &unsure, 0);
        if (overridden.count != 0) facts |= kFactVirtual | kFactOverrides;
        temp_end(temp);
        if (unsure) *unknown = true;
    }
    DeclInfo* info = info_of(s, fn, inst);
    info->facts = static_cast<u8>(info->facts | facts | (unsure ? kFactOverrideUnknown : 0));
    info->state |= kInfoVirtualDone;
    return facts;
}

// ---- the layout of one class ----------------------------------------------------------------

u32 pack_at(const Sema* s, u32 tok) {
    const Array<PackChange>& packs = s->p->packs;
    u32 lo = 0;
    u32 hi = packs.count;
    while (lo < hi) {
        u32 mid = (lo + hi) / 2;
        if (packs.data[mid].tok <= tok) {
            lo = mid + 1;
        } else {
            hi = mid;
        }
    }
    return lo == 0 ? 0 : packs.data[lo - 1].value;
}

// #pragma vtordisp from token `tok` on: 0, 1 or 2 (the default: /vd's, else 1).
u32 vtordisp_mode_at(const Sema* s, u32 tok) {
    const Array<PackChange>& changes = s->p->vtordisps;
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
    u32 value = lo == 0 ? 0 : changes.data[lo - 1].value;
    if (value == 0) value = s->options.vtordisp;
    return value == 0 ? 1 : value - 1;
}

// The alignment a field's type requires (a typedef or class with an alignment attribute), or 0.
u32 required_by_type(Sema* s, QualType t) {
    for (u32 steps = 0; t != 0 && steps < 64; ++steps) {
        const Type ty = type_of(s, t);
        switch (ty.kind) {
            case TypeKind::Typedef: {
                // An alignment attribute on a typedef sets the alignment, lower or higher.
                if (info_of(s, ty.a, ty.d)->facts & kFactAlignUnknown) return ~0u;
                u32 own = info_of(s, ty.a, ty.d)->align;
                if (own != 0) return own;
                t = ty.b;
                break;
            }
            case TypeKind::Written: t = ty.a; break;
            case TypeKind::Array: t = ty.a; break;
            case TypeKind::Closure: {
                // What its captures require, as the generator laid it out.
                const u64* known = s->closure_sizes.find(closure_key(ty.a, ty.d, ty.b));
                u32 required = known != nullptr ? static_cast<u32>((*known & ~(kClosureHasObjects | kClosureEndsObjects | kClosureHoldsNothing)) >> kClosureRequiredShift) : 0;
                return required > 1 ? required : 0;
            }
            case TypeKind::Record: {
                Why why = Why::None;
                const RecordLayout* layout = layout_of(s, ty.a, ty.d, &why);
                // AlignedAttr on the class: its declared alignment.
                if (layout != nullptr && info_of(s, layout->decl, layout->inst)->align != 0) return layout->align;
                return 0;
            }
            case TypeKind::Enum: {
                Why why = Why::None;
                return enum_written_align(s, ty.a, ty.d, &why);
            }
            default: return 0;
        }
    }
    return 0;
}

const RecordLayout* record_of(Sema* s, QualType t, Why* why) {
    Type c = canonical_type(s, t);
    while (c.kind == TypeKind::Array) c = canonical_type(s, c.a);
    if (c.kind != TypeKind::Record) return nullptr;
    return layout_of(s, c.a, c.d, why);
}

bool is_bitfield(const Sema* s, u32 field) {
    const Decl& d = s->p->decls.data[field];
    const DeclSyntax* sx = syntax_or_null(s, field);
    return d.kind == DeclKind::Field && sx != nullptr && sx->extra != 0;
}

struct Builder {
    u64 size;
    u64 nv_size;
    u64 data_size;
    u64 alignment;
    u64 max_field_align;
    u64 required_align;
    u64 current_bitfield_size;
    u64 vbptr_offset;
    u64 pointer_size;
    u64 pointer_align;
    Entity primary_base;
    Entity shared_vbptr_base;
    u32 remaining_bits;
    bool is_union;
    bool last_nonzero_bitfield;
    bool has_own_vfptr;
    bool has_vbptr;
    bool ends_zero;
    bool leads_zero;
    bool uses_ebo;       // "class __declspec(empty_bases) X": its empty bases take no room
    u64* field_offsets;  // bits
    u32 field_count;
    BasePlace* places;   // non-virtual bases, then virtual
    u32 place_count;
};

u64 align_to(u64 x, u64 a) { return a == 0 ? x : (x + a - 1) / a * a; }

struct Element {
    u64 size;
    u64 align;
};

// Whether the class `def` says "__declspec(<word>)" between its class-key and its name,
// "struct __declspec(empty_bases) X : A, B" (before the class-key it says nothing of the class).
bool says_after_class_key(const Sema* s, u32 def, Str word) {
    u32 name_tok = s->p->decls.data[def].tok;
    for (u32 tok = name_tok, steps = 0; tok > 0 && steps < 64; ++steps) {
        --tok;
        Kw k = kw_at(s, tok);
        if (k == Kw::class_ || k == Kw::struct_ || k == Kw::union_ || k == Kw::enum_) return false;
        const PpToken& at = tok_at(s, tok);
        if (at.kind == Tok::Semi || at.kind == Tok::LBrace || at.kind == Tok::RBrace) return false;
        if (at.kind == Tok::Identifier && str_eq(ident_text(s, at.ident), word)) return true;
    }
    return false;
}

// Whether the field `field` says "__attribute__((packed))", among its specifiers or after its
// declarator.
bool field_says_packed(const Sema* s, u32 field) {
    const DeclSyntax* sx = syntax_or_null(s, field);
    if (sx == nullptr) return false;
    u32 end = max_of(sx->spec_end, sx->decl_end);
    for (u32 tok = sx->spec_first; tok < end; ++tok) {
        if (tok == sx->spec_end && sx->decl_first > tok) tok = sx->decl_first;
        const PpToken& at = tok_at(s, tok);
        if (at.kind != Tok::Identifier || tok == 0 || !(tok_is(s, tok - 1, Tok::LParen) || tok_is(s, tok - 1, Tok::Comma))) continue;
        Str word = ident_text(s, at.ident);
        if (str_eq(word, str_lit("packed")) || str_eq(word, str_lit("__packed__"))) return true;
    }
    return false;
}

// Whether the class or enumeration `def` says "__attribute__((packed))" between its class-key and its name, or
// just after its body, "union u { int a; } __attribute__((__packed__));": its fields are
// aligned to 1, as #pragma pack(1) has them. Or another attribute, `word` or `spelled` with underscores.
static bool class_says(const Sema* s, u32 def, Str word, Str spelled) {
    if (says_after_class_key(s, def, word) || says_after_class_key(s, def, spelled)) return true;
    const Parser* p = s->p;
    u32 tok = p->decls.data[def].tok;
    u32 count = p->toks.count;
    // (One with no name is at its class-key, "typedef struct __attribute__((packed)) { ... } S;", with the attribute after it.)
    const Kw key = kw_at(s, tok);
    const bool unnamed = key == Kw::struct_ || key == Kw::class_ || key == Kw::union_ || key == Kw::enum_;
    while (tok < count && !tok_is(s, tok, Tok::LBrace)) {
        if (tok_is(s, tok, Tok::Semi)) return false;
        if (unnamed && tok != 0 && tok_at(s, tok).kind == Tok::Identifier && (tok_is(s, tok - 1, Tok::LParen) || tok_is(s, tok - 1, Tok::Comma) || tok_is(s, tok - 1, Tok::ColonColon))) {
            const Str said = ident_text(s, tok_at(s, tok).ident);
            if (str_eq(said, word) || str_eq(said, spelled)) return true;
        }
        ++tok;
    }
    u32 depth = 0;
    for (; tok < count; ++tok) {
        if (tok_is(s, tok, Tok::LBrace)) ++depth;
        if (tok_is(s, tok, Tok::RBrace) && --depth == 0) break;
    }
    ++tok;
    while (tok + 1 < count && kw_at(s, tok) == Kw::attribute && tok_is(s, tok + 1, Tok::LParen)) {
        u32 parens = 0;
        for (++tok; tok < count; ++tok) {
            if (tok_is(s, tok, Tok::LParen)) ++parens;
            if (tok_is(s, tok, Tok::RParen) && --parens == 0) break;
            const PpToken& at = tok_at(s, tok);
            if (at.kind == Tok::Identifier && parens == 2) {
                const Str said = ident_text(s, at.ident);
                if (str_eq(said, word) || str_eq(said, spelled)) return true;
            }
        }
        ++tok;
    }
    return false;
}

}  // namespace

// (Asked for each instance of a class template, and it goes over the whole class.)
bool says_packed(Sema* s, u32 def) {
    u32* known = s->class_words.find_or_add(def, 0);
    if ((*known & kClassWordsPackedAsked) == 0)
        *known |= kClassWordsPackedAsked | (class_says(s, def, str_lit("packed"), str_lit("__packed__")) ? kClassWordsPacked : 0);
    return (*known & kClassWordsPacked) != 0;
}

// The class the vbptr of an object of `layout`'s class was made for: the class itself, or the base it shares it with, whose own
// place for it is what the vbtable's entry 0 says. Null if that base's layout is not known.
const RecordLayout* vbptr_maker(Sema* s, const RecordLayout* layout) {
    for (u32 steps = 0; layout != nullptr && layout->shared_vbptr_base.decl != 0; ++steps) {
        Why why = Why::None;
        layout = steps == 300 ? nullptr : layout_of(s, layout->shared_vbptr_base.decl, layout->shared_vbptr_base.inst, &why);
    }
    return layout;
}

// How far into an object of class `cls`, of the virtual inheritance model, entry 0 of its vbtable leads: to the class its vbptr
// was made for, not to the object's start. A pointer to a member that is in no virtual base is kept from there.
bool vbptr_maker_place(Sema* s, QualType cls, u32* at) {
    const Type c = canonical_type(s, cls);
    Why why = Why::None;
    const RecordLayout* layout = c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : nullptr;
    if (layout == nullptr || !(layout->flags & kLayoutVbptr)) return false;
    const RecordLayout* maker = vbptr_maker(s, layout);
    if (maker == nullptr || maker->vbptr_offset > layout->vbptr_offset) return false;
    *at = static_cast<u32>(layout->vbptr_offset - maker->vbptr_offset);
    return true;
}

constexpr u32 kVbaseDepth = 1100;  // (clang goes 1024 instances deep)

// The virtual bases of `layout`'s class in the order clang's CXXRecordDecl::vbases() has them:
// for each direct base, its own virtual bases, then the base itself if it is virtual. Each
// class once, as its layout. False if the bases are not known or there are more than `cap`.
bool collect_vbases(Sema* s, const RecordLayout* layout, const RecordLayout** out, u32* count, u32 cap, u32 depth) {
    if (depth > kVbaseDepth) return false;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, layout->decl, layout->inst, &def, &env, &why)) return false;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
    for (u32 i = 0; i < base_count; ++i) {
        const BaseSpec b = bases[i];
        const RecordLayout* inner = layout_of_base(s, BasePlace{b.decl, b.inst});
        if (inner == nullptr) return false;
        const RecordLayout* own[kMaxVbases] = {};
        u32 own_count = 0;
        if (inner->vbase_count != 0 && !collect_vbases(s, inner, own, &own_count, kMaxVbases, depth + 1)) return false;
        if (b.is_virtual) {
            if (own_count == kMaxVbases) return false;
            own[own_count++] = inner;
        }
        for (u32 k = 0; k < own_count; ++k) {
            bool have = false;
            for (u32 j = 0; j < *count && !have; ++j) have = out[j] == own[k];
            if (have) continue;
            if (*count == cap) return false;
            out[(*count)++] = own[k];
        }
    }
    return true;
}

// The entry of virtual base `vbase` in the vbtable of an object of `layout`'s class, as clang
// numbers them: 0 is the vbptr's own place, then those of the base the vbptr is shared with,
// then the rest in vbases() order. False if that cannot be told.
bool vbtable_index(Sema* s, const RecordLayout* layout, const RecordLayout* vbase, u32* index, u32 depth) {
    if (depth > kVbaseDepth) return false;
    const RecordLayout* order[kMaxVbases] = {};
    u32 count = 0;
    if (layout->shared_vbptr_base.decl != 0) {
        Why why = Why::None;
        const RecordLayout* shared = layout_of(s, layout->shared_vbptr_base.decl, layout->shared_vbptr_base.inst, &why);
        if (shared == nullptr || !collect_vbases(s, shared, order, &count, kMaxVbases, 0)) return false;
        // (The shared base's own numbering, which this class keeps: worked out the same way.)
        for (u32 i = 0; i < count; ++i) {
            if (order[i] == vbase) return vbtable_index(s, shared, vbase, index, depth + 1);
        }
    }
    const RecordLayout* all[kMaxVbases] = {};
    u32 all_count = 0;
    if (!collect_vbases(s, layout, all, &all_count, kMaxVbases, 0)) return false;
    u32 next = 1 + count;
    for (u32 i = 0; i < all_count; ++i) {
        bool before = false;
        for (u32 j = 0; j < count && !before; ++j) before = order[j] == all[i];
        if (before) continue;
        if (all[i] == vbase) {
            *index = next;
            return true;
        }
        ++next;
    }
    return false;
}

// Whether class `def` is written with clang's attribute trivial_abi, "struct [[clang::trivial_abi]] P".
bool says_trivial_abi(const Sema* s, u32 def) { return class_says(s, def, str_lit("trivial_abi"), str_lit("__trivial_abi__")); }

namespace {

Element base_element(Builder* b, const RecordLayout* layout) {
    Element e = {layout->nv_size, layout->align};
    if (b->max_field_align != 0) e.align = min_of<u64>(e.align, b->max_field_align);
    b->ends_zero = (layout->flags & kLayoutEndsWithZeroSized) != 0;
    b->alignment = max_of<u64>(b->alignment, e.align);
    b->required_align = max_of<u64>(b->required_align, layout->required_align);
    e.align = max_of<u64>(e.align, layout->required_align);
    return e;
}

Element field_element(Builder* b, const FieldInfo& f) {
    Element e = {f.size, f.align};
    u64 field_required = f.own_align;
    if (f.type_required != 0) field_required = max_of<u64>(field_required, f.type_required);
    if (f.is_bitfield) {
        e.align = max_of<u64>(e.align, field_required);
    } else {
        if (f.record != nullptr) {
            b->ends_zero = (f.record->flags & kLayoutEndsWithZeroSized) != 0;
            field_required = max_of<u64>(field_required, f.record->required_align);
        }
        b->required_align = max_of<u64>(b->required_align, field_required);
    }
    if (b->max_field_align != 0) e.align = min_of<u64>(e.align, b->max_field_align);
    e.align = max_of<u64>(e.align, field_required);
    return e;
}

void place_base(Builder* b, Entity base, const RecordLayout* layout, const RecordLayout** previous) {
    if (*previous != nullptr && ((*previous)->flags & kLayoutEndsWithZeroSized) && (layout->flags & kLayoutLeadsWithZeroSized) && !b->uses_ebo) ++b->size;
    Element e = base_element(b, layout);
    // (An empty base of a class declared with empty_bases is at its start.)
    u64 offset = b->uses_ebo && (layout->flags & kLayoutEmpty) && layout->nv_size == 0 ? 0 : (b->size = align_to(b->size, e.align));
    b->places[b->place_count++] = BasePlace{base.decl, base.inst, static_cast<u32>(offset), 0, 0, 0};
    b->size += layout->nv_size;
    b->data_size = b->size;
    *previous = layout;
}

u64 base_offset(const Builder* b, Entity base) {
    for (u32 i = 0; i < b->place_count; ++i) {
        if (same_entity(entity_of(b->places[i]), base) && !b->places[i].is_virtual) return b->places[i].offset;
    }
    return 0;
}

void layout_field(Builder* b, const FieldInfo& f, u32 index) {
    if (f.is_bitfield) {
        u32 width = f.width;
        if (width == 0) {
            if (!b->last_nonzero_bitfield) {
                b->field_offsets[index] = (b->is_union ? 0 : b->size) * 8;
                return;
            }
            b->last_nonzero_bitfield = false;
            Element e = field_element(b, f);
            if (b->is_union) {
                b->field_offsets[index] = 0;
                b->size = max_of<u64>(b->size, e.size);
            } else {
                u64 offset = align_to(b->size, e.align);
                b->field_offsets[index] = offset * 8;
                b->size = offset;
                b->alignment = max_of<u64>(b->alignment, e.align);
            }
            b->data_size = b->size;
            return;
        }
        Element e = field_element(b, f);
        if (width > e.size * 8) width = static_cast<u32>(e.size * 8);
        if (!b->is_union && b->last_nonzero_bitfield && b->current_bitfield_size == e.size && width <= b->remaining_bits) {
            b->field_offsets[index] = b->size * 8 - b->remaining_bits;
            b->remaining_bits -= width;
            return;
        }
        b->last_nonzero_bitfield = true;
        b->current_bitfield_size = e.size;
        if (b->is_union) {
            b->field_offsets[index] = 0;
            b->size = max_of<u64>(b->size, e.size);
        } else {
            u64 offset = align_to(b->size, e.align);
            b->field_offsets[index] = offset * 8;
            b->size = offset + e.size;
            b->alignment = max_of<u64>(b->alignment, e.align);
            b->remaining_bits = static_cast<u32>(e.size * 8 - width);
        }
        b->data_size = b->size;
        return;
    }
    b->last_nonzero_bitfield = false;
    Element e = field_element(b, f);
    b->alignment = max_of<u64>(b->alignment, e.align);
    u64 offset = b->is_union ? 0 : align_to(b->data_size, e.align);
    b->field_offsets[index] = offset * 8;
    b->data_size = max_of<u64>(b->data_size, offset + e.size);
    b->size = max_of<u64>(b->size, offset + e.size);
}

// ---- [[msvc::no_unique_address]] ------------------------------------------------------------
//
// clang's EmptySubobjectMap, as its Microsoft layout uses it: the empty classes inside the
// fields placed so far, by offset. A field is not placed where it would put an empty class at
// the offset of another object of the same class. Only fields are entered, not bases.

struct EmptyAt {
    const RecordLayout* cls;
    u64 offset;
};

struct EmptyMap {
    Sema* s;
    Array<EmptyAt> entries;
    u64 largest;     // the size of the largest empty class among the direct bases and field types
    u64 max_offset;  // the highest offset entered
};

const RecordLayout* layout_of_entity(Sema* s, u32 decl, u32 inst) {
    Why why = Why::None;
    return layout_of(s, decl, inst, &why);
}

const RecordLayout* closure_base_layout(Sema* s, QualType closure, Why* why);

}  // namespace

void capture_ends_empty(Sema* s, QualType type, bool* ends) {
    if (type == 0 || is_unresolved(s, type)) return;
    Type c = canonical_type(s, type);
    while (c.kind == TypeKind::Array) c = canonical_type(s, c.a);
    if (c.kind != TypeKind::Record && c.kind != TypeKind::Closure) return;
    Why why = Why::None;
    const RecordLayout* layout =
        c.kind == TypeKind::Record ? layout_of(s, c.a, c.d, &why) : closure_base_layout(s, type_closure(s, c.a, c.d, c.b), &why);
    if (layout != nullptr) *ends = (layout->flags & kLayoutEndsWithZeroSized) != 0;
}

// The layout of a base, a lambda's closure among them.
const RecordLayout* layout_of_base(Sema* s, const BasePlace& base) {
    Why why = Why::None;
    return base.decl != 0 ? layout_of(s, base.decl, base.inst, &why) : closure_base_layout(s, base.inst, &why);
}

namespace {

// The class of a field of `layout` if its type is a class or an array of one, with the number
// of elements (1 for a class) and the size of each.
const RecordLayout* field_class(Sema* s, const RecordLayout* layout, u32 index, u64* count, u64* element_size) {
    u32 field = s->field_decls.data[layout->first_field + index];
    const Decl& fd = s->p->decls.data[field];
    QualType type = fd.kind == DeclKind::Field ? decl_type(s, field, layout->inst) : type_record(s, tag_key(s, field), layout->inst);
    const DeclSyntax* sx = syntax_or_null(s, field);
    if (fd.kind == DeclKind::Field && sx != nullptr && sx->extra != 0) return nullptr;  // a bit-field
    Type c = canonical_type(s, type);
    u64 elements = 1;
    while (c.kind == TypeKind::Array) {
        elements *= c.b;
        c = canonical_type(s, c.a);
    }
    if (c.kind != TypeKind::Record && c.kind != TypeKind::Closure) return nullptr;
    Why why = Why::None;
    const RecordLayout* cls = c.kind == TypeKind::Record ? layout_of_entity(s, c.a, c.d) : closure_base_layout(s, type_closure(s, c.a, c.d, c.b), &why);
    if (cls == nullptr) return nullptr;
    *count = elements;
    *element_size = cls->size;
    return cls;
}

bool empty_map_can_place(EmptyMap* map, const RecordLayout* cls, u64 offset, bool most_derived, u32 depth) {
    Sema* s = map->s;
    if (depth > 64 || offset > map->max_offset || map->entries.count == 0) return true;
    if (cls->flags & kLayoutEmpty) {
        for (const EmptyAt& e : map->entries) {
            if (e.offset == offset && e.cls == cls) return false;
        }
    }
    u32 base_count = most_derived ? cls->base_count : cls->base_count - cls->vbase_count;
    for (u32 i = 0; i < base_count; ++i) {
        const BasePlace base = s->bases.data[cls->first_base + i];
        const RecordLayout* base_layout = layout_of_base(s, base);
        if (base_layout != nullptr && !empty_map_can_place(map, base_layout, offset + base.offset, false, depth + 1)) return false;
    }
    for (u32 i = 0; i < cls->field_count; ++i) {
        u64 count = 0;
        u64 element_size = 0;
        const RecordLayout* field = field_class(s, cls, i, &count, &element_size);
        if (field == nullptr) continue;
        u64 at = offset + s->field_offsets.data[cls->first_field + i] / 8;
        for (u64 k = 0; k < count; ++k, at += element_size) {
            if (at > map->max_offset) break;
            if (!empty_map_can_place(map, field, at, true, depth + 1)) return false;
        }
    }
    return true;
}

void empty_map_add(EmptyMap* map, const RecordLayout* cls, u64 offset, bool overlapping, bool most_derived, u32 depth) {
    Sema* s = map->s;
    // What a field that is not overlapping holds can only meet an empty object near the start.
    if (depth > 64 || (!overlapping && offset >= map->largest)) return;
    if (cls->flags & kLayoutEmpty) {
        map->entries.push(EmptyAt{cls, offset});
        map->max_offset = max_of(map->max_offset, offset);
    }
    u32 base_count = most_derived ? cls->base_count : cls->base_count - cls->vbase_count;
    for (u32 i = 0; i < base_count; ++i) {
        const BasePlace base = s->bases.data[cls->first_base + i];
        const RecordLayout* base_layout = layout_of_base(s, base);
        if (base_layout != nullptr) empty_map_add(map, base_layout, offset + base.offset, overlapping, false, depth + 1);
    }
    for (u32 i = 0; i < cls->field_count; ++i) {
        u64 count = 0;
        u64 element_size = 0;
        const RecordLayout* field = field_class(s, cls, i, &count, &element_size);
        if (field == nullptr) continue;
        u64 at = offset + s->field_offsets.data[cls->first_field + i] / 8;
        for (u64 k = 0; k < count && k < 65536; ++k, at += element_size) {
            if (!overlapping && at >= map->largest) break;
            empty_map_add(map, field, at, overlapping, true, depth + 1);
        }
    }
}

// The elements of a field that is a class or an array of one: how many, and the size of each.
u64 field_elements(const FieldInfo& f, u64* element_size) {
    *element_size = f.record->size;
    return f.is_record || f.record->size == 0 ? 1 : f.size / f.record->size;
}

bool empty_map_can_place_field(EmptyMap* map, const FieldInfo& f, u64 offset) {
    u64 element_size = 0;
    u64 count = field_elements(f, &element_size);
    for (u64 k = 0; k < count; ++k, offset += element_size) {
        if (offset > map->max_offset || map->entries.count == 0) return true;
        if (!empty_map_can_place(map, f.record, offset, true, 0)) return false;
    }
    return true;
}

void empty_map_add_field(EmptyMap* map, const FieldInfo& f, u64 offset) {
    u64 element_size = 0;
    u64 count = field_elements(f, &element_size);
    for (u64 k = 0; k < count && k < 65536; ++k, offset += element_size) {
        if (!f.no_unique_address && offset >= map->largest) return;
        empty_map_add(map, f.record, offset, f.no_unique_address, true, 0);
    }
}

// Whether a virtual base (or one of its non-virtual bases) is among `marked`, which holds
// class definitions with the instance their members are in.
bool requires_vtordisp(Sema* s, Entity base, const Array<Entity>& marked, u32 depth) {
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (depth > 64 || !class_pattern(s, base.decl, base.inst, &def, &env, &why)) return false;
    for (Entity m : marked) {
        if (m.decl == def && m.inst == env) return true;
    }
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, &why)) return false;
    for (u32 i = 0; i < count; ++i) {
        if (!bases[i].is_virtual && requires_vtordisp(s, entity_of(bases[i]), marked, depth + 1)) return true;
    }
    return false;
}

}  // namespace

// The alignment written for the enumeration `decl` of instance `inst`, "enum __declspec(align(16)) E { a };", where it is defined or at
// the declaration that names it; 0 if none.
u32 enum_written_align(Sema* s, u32 decl, u32 inst, Why* why) {
    const Parser* p = s->p;
    u32 align = 0;
    const u32 defined = enum_definition_in(s, decl, inst);
    for (u32 each = 0; each < (defined != decl ? 2u : 1u); ++each) {
        const u32 at = each == 0 ? decl : defined;
        const u32 tok = at != 0 ? p->decls.data[at].tok : 0;
        if (tok == 0) continue;
        // (Between "enum" and its name, or after "enum" where it has none.)
        u32 key = tok;
        for (u32 steps = 0; kw_at(s, key) != Kw::enum_ && key > 0 && steps < 256 && !tok_is(s, key, Tok::Semi) && !tok_is(s, key, Tok::RBrace); ++steps) --key;
        if (kw_at(s, key) != Kw::enum_) continue;
        u32 end = tok;
        if (key == tok) {
            for (end = key + 1; kw_at(s, end) == Kw::declspec || kw_at(s, end) == Kw::attribute;) end = skip_attribute(s, end, p->toks.count);
        }
        if (end > key + 2) align = max_of(align, read_align_attributes(s, key + 1, end, Env{inst, at}, nullptr, why));
        // (And GNU attributes after its closing brace.)
        const u32* closed = p->closers.find(key);
        if (closed == nullptr) continue;
        u32 after = *closed;
        while (after < p->toks.count && kw_at(s, after) == Kw::attribute) after = skip_attribute(s, after, p->toks.count);
        if (after > *closed) align = max_of(align, read_align_attributes(s, *closed, after, Env{inst, at}, nullptr, why));
    }
    return align;
}

u32 sema_required_align(Sema* s, QualType t) { return required_by_type(s, t); }

u32 sema_typedef_align(Sema* s, QualType t) {
    for (u32 steps = 0; t != 0 && steps < 64; ++steps) {
        const Type ty = type_of(s, t);
        if (ty.kind == TypeKind::Typedef) {
            const u32 own = info_of(s, ty.a, ty.d)->align;
            if (own != 0) return own;
            t = ty.b;
        } else if (ty.kind == TypeKind::Written || ty.kind == TypeKind::Array) {
            t = ty.a;
        } else {
            break;
        }
    }
    return 0;
}

bool sema_alignas_written(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr || sx->spec_end == 0) return false;
    const bool tag = d.kind == DeclKind::Class || d.kind == DeclKind::Enum;
    const u32 first = tag ? sx->spec_first : leading_attributes(s, sx->spec_first);
    const u32 end = tag ? d.tok : sx->spec_end;
    u32 braces = 0;  // a class defined among the specifiers: its members' are theirs
    u32 parens = 0;
    for (u32 t = first; t < end && t < p->toks.count; ++t) {
        if (tok_is(s, t, Tok::LBrace)) ++braces;
        else if (tok_is(s, t, Tok::RBrace) && braces != 0) --braces;
        else if (tok_is(s, t, Tok::LParen)) ++parens;
        else if (tok_is(s, t, Tok::RParen) && parens != 0) --parens;
        else if (braces == 0 && parens == 0 && kw_at(s, t) == Kw::alignas_) return true;
    }
    return false;
}

bool sema_alignas_too_small(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr || sx->spec_end == 0) return false;
    const bool is_class = d.kind == DeclKind::Class;
    const u32 first = is_class ? sx->spec_first : leading_attributes(s, sx->spec_first);
    const u32 end = is_class ? d.tok : sx->spec_end;
    if (!sema_alignas_written(s, decl) || decl_is_dependent(s, decl)) return false;
    Why why = Why::None;
    QualType type = is_class ? 0 : decl_type(s, decl, 0);
    if (!is_class && type == 0) return false;
    // A typedef declared with less ("__attribute__((aligned(1)))") lowers what its type needs.
    u32 asked = is_class ? 0 : sema_decl_align(s, decl, 0);
    if (is_class) {
        asked = read_align_attributes(s, first, end, Env{0, decl}, nullptr, &why);
        type = decl_type(s, decl, 0);
    }
    u64 size = 0;
    u32 natural = 0;
    if (asked == 0 || type == 0 || !sema_size_align(s, type, &size, &natural, &why) || asked >= natural) return false;
    const u32 required = is_class ? 0 : sema_required_align(s, type);
    return required == 0 || required == ~0u || required >= natural;
}

// The first of the attributes and specifier keywords written just before the class-key at
// `key`: "MS_ALIGN(16) struct X" puts __declspec(align(16)) there, and it applies to X.
u32 leading_attributes(const Sema* s, u32 key) {
    u32 t = key;
    while (t > 0) {
        u32 prev = t - 1;
        const PpToken& tok = tok_at(s, prev);
        if (tok.kind == Tok::RParen) {
            u32 depth = 0;
            u32 open = prev;
            for (;; --open) {
                Tok k = tok_at(s, open).kind;
                if (k == Tok::RParen) ++depth;
                if (k == Tok::LParen && --depth == 0) break;
                if (open == 0) return t;
            }
            if (open == 0) return t;
            Kw k = kw_at(s, open - 1);
            if (k != Kw::declspec && k != Kw::attribute && k != Kw::alignas_) return t;
            t = open - 1;
            continue;
        }
        if (tok.kind == Tok::RSquare && prev > 0 && tok_is(s, prev - 1, Tok::RSquare)) {
            u32 depth = 0;
            u32 open = prev;
            for (;; --open) {
                Tok k = tok_at(s, open).kind;
                if (k == Tok::RSquare) ++depth;
                if (k == Tok::LSquare && --depth == 0) break;
                if (open == 0) return t;
            }
            t = open;
            continue;
        }
        switch (kw_of(tok)) {
            case Kw::typedef_: case Kw::static_: case Kw::extern_: case Kw::inline_: case Kw::const_: case Kw::volatile_:
            case Kw::constexpr_: case Kw::friend_: case Kw::thread_local_: case Kw::mutable_:
                t = prev;
                continue;
            default: return t;
        }
    }
    return t;
}

namespace {

// Inside an explicit specialization of a class template.
bool in_specialization(const Sema* s, u32 decl) {
    const Parser* p = s->p;
    for (u32 sc = p->decls.data[decl].scope; sc > 1; sc = p->scopes.data[sc].parent) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind == ScopeKind::Class && (p->decls.data[scope.owner].flags & kDeclSpecialization)) return true;
    }
    return false;
}

// The layout of a lambda's closure `closure` as a base, one for each closure: none until the
// generator has laid the closure out.
const RecordLayout* closure_base_layout(Sema* s, QualType closure, Why* why) {
    const QualType type = canonical(s, closure) & ~kQualMask;
    if (const u32* known = s->closure_layouts.find(type)) return &s->layouts.data[*known - 1];
    u64 size = 0;
    u32 align = 0;
    if (!sema_size_align(s, closure, &size, &align, why)) return nullptr;
    bool empty = closure_is_empty(s, closure);
    RecordLayout made = {};
    made.size = static_cast<u32>(size);
    made.align = align;
    u32 required = required_by_type(s, closure);
    made.required_align = required > 1 ? required : 1;
    made.nv_size = empty ? 0 : static_cast<u32>(size);
    made.data_size = made.nv_size;
    made.vbptr_offset = ~0u;
    made.inst = type;
    if (empty) made.flags = kLayoutEmpty | kLayoutEndsWithZeroSized | kLayoutLeadsWithZeroSized;
    // (One that captures an object of an empty class last is as a class with such a member: an empty base after it is not at its end.)
    const Type c = canonical_type(s, closure);
    if (!empty && s->closure_ends_empty.find(closure_key(c.a, c.d, c.b)) != nullptr) made.flags = kLayoutEndsWithZeroSized;
    const u32 index = s->layouts.push(made);
    s->closure_layouts.put(type, index + 1);
    return &s->layouts.data[index];
}

bool build(Sema* s, u32 def, u32 inst, u32 name_decl, RecordLayout* out, Why* why) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[def];
    if (inst == 0) {
        if (decl_is_dependent(s, def)) return fail(why, (d.flags & kDeclTemplated) ? Why::Template : Why::Dependent);
        // An explicit specialization and what is inside it are laid out as that instance.
        if ((d.flags & kDeclSpecialization) || in_specialization(s, def)) return fail(why, Why::Template);
    }
    const DeclSyntax* sx = syntax_or_null(s, def);
    if (sx == nullptr || sx->spec_end == 0) return fail(why, Why::Syntax);
    if (s->depth > kMostLevels) {
        if (inst != 0) instance_too_deep(s, def);
        return fail(why, Why::Cycle);
    }
    ++s->depth;

    Temp temp = temp_begin(&s->scratch);
    bool ok = true;
    Facts* facts = push_struct_zero<Facts>(&s->scratch);
    // ---- what the class is made of ----
    if (!class_bases(s, def, inst, &facts->bases, &facts->base_count, why)) ok = false;
    const RecordLayout** base_layouts = push_array_zero<const RecordLayout*>(&s->scratch, u64{facts->base_count} + 1);
    for (u32 i = 0; ok && i < facts->base_count; ++i) {
        if (facts->bases[i].decl == 0) {
            // A lambda's closure: as large as the generator lays it out, and empty where it
            // captures nothing.
            base_layouts[i] = closure_base_layout(s, facts->bases[i].inst, why);
            if (base_layouts[i] == nullptr) ok = false;
            continue;
        }
        base_layouts[i] = layout_of(s, facts->bases[i].decl, facts->bases[i].inst, why);
        if (base_layouts[i] == nullptr) ok = false;
        if (ok && (base_layouts[i]->flags & kLayoutPolymorphic)) facts->polymorphic = true;
    }
    if (!ok && s->options.trace != nullptr) trace_not_laid_out(s, def, inst, 0, *why);
    u32 culprit = 0;
    Array<FieldInfo> fields = {};
    fields.init(&s->scratch);
    bool unknown_override = false;
    bool any_no_unique_address = false;
    for (u32 c = d.first_child; ok && c != 0; c = p->decls.data[c].next) {
        const Decl member = p->decls.data[c];
        culprit = c;
        if (member.kind == DeclKind::Field || (member.kind == DeclKind::Class && (member.reserved & kClassAnonymousMember))) {
            FieldInfo f = {};
            f.decl = c;
            f.type = member.kind == DeclKind::Field ? decl_type(s, c, inst) : type_record(s, tag_key(s, c), inst);
            if (f.type == 0) {
                ok = fail(why, Why::Syntax);
                break;
            }
            if (is_unresolved(s, f.type)) {
                ok = fail(why, unresolved_why(s, f.type));
                break;
            }
            if (member.kind == DeclKind::Field && (info_of(s, c, inst)->facts & kFactAlignUnknown)) {
                ok = fail(why, info_of(s, c, inst)->why);
                break;
            }
            if (!sema_size_align(s, f.type, &f.size, &f.align, why)) {
                ok = false;
                break;
            }
            if (member.kind == DeclKind::Field) f.own_align = info_of(s, c, inst)->align;
            // ("int i __attribute__((packed));": aligned to 1, whatever its type.)
            if (member.kind == DeclKind::Field && field_says_packed(s, c)) f.align = 1;
            f.type_required = required_by_type(s, f.type);
            if (f.type_required == ~0u) {
                ok = fail(why, Why::Constant);
                break;
            }
            f.record = record_of(s, f.type, why);
            // (A lambda's closure is a class like any other.)
            if (f.record == nullptr) {
                QualType element = canonical(s, f.type) & ~kQualMask;
                while (canonical_type(s, element).kind == TypeKind::Array) element = canonical(s, canonical_type(s, element).a) & ~kQualMask;
                if (canonical_type(s, element).kind == TypeKind::Closure) f.record = closure_base_layout(s, element, why);
            }
            f.is_record = f.record != nullptr && canonical_type(s, f.type).kind != TypeKind::Array;
            if (member.kind == DeclKind::Field && f.record != nullptr && (info_of(s, c, inst)->facts & kFactNoUniqueAddress)) {
                f.no_unique_address = true;
                // clang's FieldDecl::isPotentiallyOverlapping, and what its Microsoft layout asks
                // on top: an empty class that has no fields of its own.
                f.overlapping = f.is_record && (f.record->flags & kLayoutEmpty) && f.record->field_count == 0;
                any_no_unique_address = true;
            }
            f.is_bitfield = member.kind == DeclKind::Field && is_bitfield(s, c);
            if (f.is_bitfield) {
                Value v = {};
                Why reason = Why::None;
                if (!eval_number_node(s, syntax_or_null(s, c)->extra, Env{inst, c}, &v, &reason)) {
                    ok = fail(why, reason);
                    break;
                }
                f.width = static_cast<u32>(v.bits);
            }
            fields.push(f);
        } else if (member.kind == DeclKind::Function && !(member.flags & kDeclFriend)) {
            if (member.name == kNameConstructor || member.name == kNameDestructor) facts->user_ctor_dtor = true;
            if (member.name == kNameConstructor && !constructor_keeps_aggregate(s, c)) facts->user_ctor = true;
            u8 m = method_facts(s, c, inst, &unknown_override);
            if (m & kFactVirtual) facts->polymorphic = true;
            if ((m & kFactVirtual) && !(m & kFactOverrides)) facts->new_slot = true;
        } else if (member.kind == DeclKind::FunctionTemplate && (member.name == kNameConstructor || member.name == kNameDestructor)) {
            facts->user_ctor_dtor = true;
            if (member.name == kNameConstructor && !constructor_keeps_aggregate(s, member.target)) facts->user_ctor = true;
        }
    }
    if (ok && unknown_override) {
        culprit = 0;
        ok = fail(why, Why::Override);
    }
    if (!ok) {
        if (s->options.trace != nullptr && (culprit != 0 || *why == Why::Override)) trace_not_laid_out(s, def, inst, culprit, *why);
        temp_end(temp);
        --s->depth;
        return false;
    }

    // The class's own alignment: if it is written and cannot be evaluated, there is no layout.
    Env env = {inst, def};
    Why align_why = Why::None;
    u32 own_align = read_align_attributes(s, sx->spec_first, sx->spec_end, env, nullptr, &align_why);
    own_align = max_of(own_align, read_align_attributes(s, leading_attributes(s, sx->spec_first), sx->spec_first, env, nullptr, &align_why));
    // (GNU attributes after the closing brace, "struct C { char c; } __attribute__((aligned(8)));": the class's too.)
    if (sx->decl_end != 0) {
        u32 after = sx->decl_end;
        while (after < s->p->toks.count && kw_at(s, after) == Kw::attribute) after = skip_attribute(s, after, s->p->toks.count);
        if (after > sx->decl_end) own_align = max_of(own_align, read_align_attributes(s, sx->decl_end, after, env, nullptr, &align_why));
    }
    if (align_why != Why::None) {
        if (s->options.trace != nullptr) trace_not_laid_out(s, def, inst, 0, align_why);
        *why = align_why;
        temp_end(temp);
        --s->depth;
        return false;
    }

    // ---- the virtual bases, in clang's order ----
    Array<Entity> vbases = {};
    vbases.init(&s->scratch);
    for (u32 i = 0; i < facts->base_count; ++i) {
        const RecordLayout* bl = base_layouts[i];
        for (u32 v = 0; v < bl->vbase_count; ++v) {
            Entity vb = entity_of(s->bases.data[bl->first_base + bl->base_count - bl->vbase_count + v]);
            bool seen = false;
            for (Entity x : vbases) seen = seen || same_entity(x, vb);
            if (!seen) vbases.push(vb);
        }
        if (facts->bases[i].is_virtual) {
            bool seen = false;
            for (Entity x : vbases) seen = seen || same_entity(x, entity_of(facts->bases[i]));
            if (!seen) vbases.push(entity_of(facts->bases[i]));
        }
    }

    // ---- MicrosoftRecordLayoutBuilder::cxxLayout ----
    Builder b = {};
    b.is_union = (d.flags & kDeclUnion) != 0;
    b.alignment = 1;
    b.required_align = 1;  // 64-bit: always aligned after the virtual bases
    b.max_field_align = s->options.default_pack;
    u32 pack = pack_at(s, sx->spec_first);
    if (pack != 0 && pack <= 8) b.max_field_align = pack;
    if (says_packed(s, def)) b.max_field_align = 1;
    b.pointer_size = 8;
    b.pointer_align = b.max_field_align != 0 ? min_of<u64>(8, b.max_field_align) : 8;
    b.field_offsets = push_array_zero<u64>(&s->scratch, fields.count + 1);
    b.field_count = fields.count;
    b.places = push_array_zero<BasePlace>(&s->scratch, facts->base_count + vbases.count + 1);
    b.uses_ebo = says_after_class_key(s, def, str_lit("empty_bases"));

    // layoutNonVirtualBases
    const RecordLayout* previous = nullptr;
    bool polymorphic_base = false;
    for (u32 i = 0; i < facts->base_count; ++i) {
        const RecordLayout* bl = base_layouts[i];
        if (bl->flags & kLayoutPolymorphic) polymorphic_base = true;
        if (facts->bases[i].is_virtual) {
            b.has_vbptr = true;
            continue;
        }
        if (b.shared_vbptr_base.decl == 0 && (bl->flags & kLayoutVbptr)) {
            b.shared_vbptr_base = entity_of(facts->bases[i]);
            b.has_vbptr = true;
        }
        bool extendable = (bl->flags & kLayoutOwnVfptr) || bl->primary_base.decl != 0;
        if (!extendable) continue;
        if (b.primary_base.decl == 0) {
            b.primary_base = entity_of(facts->bases[i]);
            b.leads_zero = (bl->flags & kLayoutLeadsWithZeroSized) != 0;
        }
        place_base(&b, entity_of(facts->bases[i]), bl, &previous);
    }
    if (facts->polymorphic) {
        if (!polymorphic_base) {
            b.has_own_vfptr = true;
        } else if (b.primary_base.decl == 0 && facts->new_slot) {
            b.has_own_vfptr = true;
        }
    }
    bool check_leading = b.primary_base.decl == 0;
    for (u32 i = 0; i < facts->base_count; ++i) {
        if (facts->bases[i].is_virtual) continue;
        const RecordLayout* bl = base_layouts[i];
        bool extendable = (bl->flags & kLayoutOwnVfptr) || bl->primary_base.decl != 0;
        if (extendable) {
            b.vbptr_offset = base_offset(&b, entity_of(facts->bases[i])) + bl->nv_size;
            continue;
        }
        if (check_leading) {
            check_leading = false;
            b.leads_zero = (bl->flags & kLayoutLeadsWithZeroSized) != 0;
        }
        place_base(&b, entity_of(facts->bases[i]), bl, &previous);
        b.vbptr_offset = base_offset(&b, entity_of(facts->bases[i])) + bl->nv_size;
    }
    if (!b.has_vbptr) {
        b.vbptr_offset = ~0ull;
    } else if (b.shared_vbptr_base.decl != 0) {
        Why w = Why::None;
        const RecordLayout* shared = layout_of(s, b.shared_vbptr_base.decl, b.shared_vbptr_base.inst, &w);
        b.vbptr_offset = base_offset(&b, b.shared_vbptr_base) + shared->vbptr_offset;
    }

    // layoutFields
    u64 largest_empty = 0;
    for (u32 i = 0; i < facts->base_count; ++i) {
        if (base_layouts[i]->flags & kLayoutEmpty) largest_empty = max_of<u64>(largest_empty, base_layouts[i]->size);
    }
    for (u32 i = 0; i < fields.count; ++i) {
        const RecordLayout* record = fields.data[i].record;
        if (record != nullptr && (record->flags & kLayoutEmpty)) largest_empty = max_of<u64>(largest_empty, record->size);
    }
    if (!any_no_unique_address && largest_empty <= 1) {
        for (u32 i = 0; i < fields.count; ++i) layout_field(&b, fields.data[i], i);
    } else {
        // With [[msvc::no_unique_address]] fields can share an offset, and clang keeps a map of
        // where empty classes sit so that two of one type never do (EmptySubobjectMap). Without it too one
        // can be past the end of its class, the second base of "struct E : A, B {}" of one byte, which matters beside
        // an empty class of more than a byte: the map ends where the largest does.
        EmptyMap map = {};
        map.s = s;
        map.entries.init(&s->scratch);
        map.largest = largest_empty;
        for (u32 i = 0; i < fields.count; ++i) {
            const FieldInfo& f = fields.data[i];
            if (f.is_bitfield || b.is_union || f.record == nullptr) {
                layout_field(&b, f, i);
                continue;
            }
            b.last_nonzero_bitfield = false;
            Element e = field_element(&b, f);
            b.alignment = max_of<u64>(b.alignment, e.align);
            u64 offset = f.overlapping ? 0 : align_to(b.data_size, e.align);
            for (u32 guard = 0; guard < 4096 && !empty_map_can_place_field(&map, f, offset); ++guard) {
                // MSVC goes to the end of the data only when there are base classes; otherwise
                // it steps on by the alignment.
                if (offset == 0 && b.data_size != 0 && facts->base_count != 0) {
                    offset = align_to(b.data_size, e.align);
                } else {
                    offset += e.align;
                }
            }
            empty_map_add_field(&map, f, offset);
            b.field_offsets[i] = offset * 8;
            if (!f.overlapping) b.data_size = max_of<u64>(b.data_size, offset + e.size);
            b.size = max_of<u64>(b.size, offset + e.size);
        }
    }

    // injectVBPtr
    if (b.has_vbptr && b.shared_vbptr_base.decl == 0) {
        u64 site = b.vbptr_offset;
        b.vbptr_offset = align_to(b.vbptr_offset, b.pointer_align);
        u64 field_start = b.vbptr_offset + b.pointer_size;
        u64 shift = align_to(field_start - site, max_of(b.required_align, b.alignment));
        b.size += shift;
        for (u32 i = 0; i < b.field_count; ++i) b.field_offsets[i] += shift * 8;
        for (u32 i = 0; i < b.place_count; ++i) {
            if (b.places[i].offset >= site) b.places[i].offset += static_cast<u32>(shift);
        }
    }
    // injectVFPtr
    if (b.has_own_vfptr) {
        u64 shift = align_to(b.pointer_size, max_of(b.required_align, b.alignment));
        if (b.has_vbptr) b.vbptr_offset += shift;
        b.size += shift;
        for (u32 i = 0; i < b.field_count; ++i) b.field_offsets[i] += shift * 8;
        for (u32 i = 0; i < b.place_count; ++i) b.places[i].offset += static_cast<u32>(shift);
    }
    if (b.has_own_vfptr || (b.has_vbptr && b.shared_vbptr_base.decl == 0)) b.alignment = max_of(b.alignment, b.pointer_align);
    u64 rounding = b.alignment;
    if (b.max_field_align != 0) rounding = min_of(rounding, b.max_field_align);
    b.size = align_to(b.size, rounding);
    b.nv_size = b.size;
    info_of(s, def, inst)->align = own_align;
    b.required_align = max_of<u64>(b.required_align, own_align);

    // layoutVirtualBases
    u32 nv_places = b.place_count;
    if (b.has_vbptr) {
        u64 vtordisp_size = 4;
        u64 vtordisp_align = vtordisp_size;
        if (b.max_field_align != 0) vtordisp_align = min_of(vtordisp_align, b.max_field_align);
        for (Entity vb : vbases) {
            Why w = Why::None;
            const RecordLayout* bl = layout_of(s, vb.decl, vb.inst, &w);
            b.required_align = max_of<u64>(b.required_align, bl->required_align);
        }
        vtordisp_align = max_of(vtordisp_align, b.required_align);
        // computeVtorDispSet
        Array<Entity> with_vtordisp = {};
        with_vtordisp.init(&s->scratch);
        for (u32 i = 0; i < facts->base_count; ++i) {
            const RecordLayout* bl = base_layouts[i];
            for (u32 v = 0; v < bl->vbase_count; ++v) {
                const BasePlace& place = s->bases.data[bl->first_base + bl->base_count - bl->vbase_count + v];
                if (place.vtordisp) with_vtordisp.push(entity_of(place));
            }
        }
        u32 vtordisp_mode = vtordisp_mode_at(s, sx->spec_first);
        if (vtordisp_mode == 2) {
            // "#pragma vtordisp(2)" (MSVC's <istream>): every virtual base with a vfptr of its own
            // or a primary base's has one.
            for (Entity vb : vbases) {
                Why w = Why::None;
                const RecordLayout* bl = layout_of(s, vb.decl, vb.inst, &w);
                bool extendable = bl != nullptr && ((bl->flags & kLayoutOwnVfptr) || bl->primary_base.decl != 0);
                bool already = false;
                for (Entity x : with_vtordisp) already = already || same_entity(x, vb);
                if (extendable && !already) with_vtordisp.push(vb);
            }
        } else if (facts->user_ctor_dtor && vtordisp_mode == 1) {
            // The classes whose virtual functions this class overrides: definitions, with the
            // instance their members are in.
            Array<Entity> marked = {};
            marked.init(&s->scratch);
            Array<Entity> work = {};
            work.init(&s->scratch);
            for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
                const Decl& member = p->decls.data[c];
                if (member.kind != DeclKind::Function || (member.flags & kDeclFriend) || member.name == kNameDestructor) continue;
                const DeclSyntax* msx = syntax_or_null(s, c);
                if (msx != nullptr && (msx->extra & kSyntaxPure)) continue;
                bool unknown = false;
                if (method_facts(s, c, inst, &unknown) & kFactVirtual) work.push(Entity{c, inst});
            }
            for (u32 guard = 0; work.count != 0 && guard < 100000; ++guard) {
                Entity md = work.pop();
                Array<Entity> overridden = {};
                overridden.init(&s->scratch);
                bool unknown = false;
                u32 parent = p->decls.data[md.decl].parent;
                find_overridden(s, parent, md.inst, md, &overridden, &unknown, 0);
                if (overridden.count == 0) {
                    marked.push(Entity{parent, md.inst});
                } else {
                    for (Entity o : overridden) work.push(o);
                }
            }
            for (Entity vb : vbases) {
                bool already = false;
                for (Entity x : with_vtordisp) already = already || same_entity(x, vb);
                if (!already && requires_vtordisp(s, vb, marked, 0)) with_vtordisp.push(vb);
            }
        }
        const RecordLayout* prev = nullptr;
        for (Entity vb : vbases) {
            Why w = Why::None;
            const RecordLayout* bl = layout_of(s, vb.decl, vb.inst, &w);
            bool vtordisp = false;
            for (Entity x : with_vtordisp) vtordisp = vtordisp || same_entity(x, vb);
            if ((prev != nullptr && (prev->flags & kLayoutEndsWithZeroSized) && (bl->flags & kLayoutLeadsWithZeroSized) && !b.uses_ebo) || vtordisp) {
                b.size = align_to(b.size, vtordisp_align) + vtordisp_size;
                b.alignment = max_of(vtordisp_align, b.alignment);
            }
            Element e = base_element(&b, bl);
            u64 offset = align_to(b.size, e.align);
            b.places[b.place_count++] = BasePlace{vb.decl, vb.inst, static_cast<u32>(offset), 1, static_cast<u8>(vtordisp ? 1 : 0), 0};
            b.size = offset + bl->nv_size;
            prev = bl;
        }
    }

    // finalizeLayout
    b.data_size = b.size;
    if (b.required_align != 0) {
        b.alignment = max_of(b.alignment, b.required_align);
        u64 round = b.alignment;
        if (b.max_field_align != 0) round = min_of(round, b.max_field_align);
        round = max_of(round, b.required_align);
        b.size = align_to(b.size, round);
    }
    if (b.size == 0) {
        // (An empty class declared with empty_bases says neither of itself: beside it no byte keeps two empty bases apart.)
        if (!b.uses_ebo) {
            b.ends_zero = true;
            b.leads_zero = true;
        }
        // (Microsoft's C gives an empty struct 4 bytes, its C++ 1; a __declspec(align) at least
        // that big gives it its alignment.)
        u64 least = s->p->lang_c ? 4 : 1;
        b.size = b.required_align >= least ? b.alignment : least;
    }

    // ---- results ----
    bool empty = !facts->polymorphic && vbases.count == 0;
    for (u32 i = 0; empty && i < fields.count; ++i) {
        // A field of no size: a bit-field of no width, or under the Microsoft rules a
        // no_unique_address field of an empty class that has no class for a field.
        const FieldInfo& f = fields.data[i];
        bool zero_size = f.is_bitfield && f.width == 0;
        if (f.no_unique_address && f.is_record && (f.record->flags & kLayoutEmpty) && !(f.record->flags & kLayoutRecordField)) zero_size = true;
        if (!zero_size) empty = false;
    }
    for (u32 i = 0; empty && i < facts->base_count; ++i) {
        if (!(base_layouts[i]->flags & kLayoutEmpty)) empty = false;
    }
    *out = {};
    out->decl = def;
    out->inst = inst;
    out->name_decl = name_decl;
    out->size = static_cast<u32>(b.size);
    out->align = static_cast<u32>(b.alignment);
    out->nv_size = static_cast<u32>(b.nv_size);
    out->required_align = static_cast<u32>(b.required_align);
    out->data_size = static_cast<u32>(b.data_size);
    out->vbptr_offset = static_cast<u32>(b.vbptr_offset);
    out->primary_base = b.primary_base;
    out->shared_vbptr_base = b.shared_vbptr_base;
    u16 flags = 0;
    if (b.has_own_vfptr) flags |= kLayoutOwnVfptr;
    if (b.has_vbptr) flags |= kLayoutVbptr;
    if (b.ends_zero) flags |= kLayoutEndsWithZeroSized;
    if (b.leads_zero) flags |= kLayoutLeadsWithZeroSized;
    if (empty) flags |= kLayoutEmpty;
    if (facts->polymorphic) flags |= kLayoutPolymorphic;
    if (b.is_union) flags |= kLayoutUnion;
    if (facts->user_ctor_dtor) flags |= kLayoutUserCtorDtor;
    if (facts->user_ctor) flags |= kLayoutUserCtor;
    for (u32 i = 0; i < fields.count; ++i) {
        if (fields.data[i].is_record) flags |= kLayoutRecordField;
    }
    out->flags = flags;
    out->first_field = s->field_decls.count;
    out->field_count = fields.count;
    for (u32 i = 0; i < fields.count; ++i) {
        s->field_decls.push(fields.data[i].decl);
        s->field_offsets.push(b.field_offsets[i]);
    }
    out->first_base = s->bases.count;
    // Direct non-virtual bases in declaration order, then all virtual bases.
    for (u32 i = 0; i < facts->base_count; ++i) {
        if (facts->bases[i].is_virtual) continue;
        for (u32 j = 0; j < nv_places; ++j) {
            if (same_entity(entity_of(b.places[j]), entity_of(facts->bases[i]))) {
                s->bases.push(b.places[j]);
                break;
            }
        }
    }
    for (u32 j = nv_places; j < b.place_count; ++j) s->bases.push(b.places[j]);
    out->base_count = s->bases.count - out->first_base;
    out->vbase_count = b.place_count - nv_places;
    // (Only packing puts a part where its alignment is not kept: its copy must claim none then.)
    for (u32 i = 0; i < out->field_count + out->base_count && !s->parts_under_aligned; ++i) {
        const RecordLayout* part = nullptr;
        u64 at = 0;
        if (i < out->field_count) {
            u64 count = 0;
            u64 element_size = 0;
            part = field_class(s, out, i, &count, &element_size);
            at = s->field_offsets.data[out->first_field + i] / 8;
        } else {
            const BasePlace base = s->bases.data[out->first_base + (i - out->field_count)];
            part = layout_of_base(s, base);
            at = base.offset;
        }
        if (part != nullptr && part->align >= 16 && (at % part->align != 0 || out->align < part->align)) s->parts_under_aligned = true;
    }
    temp_end(temp);
    --s->depth;
    return true;
}

}  // namespace

u32 independent_bases(Sema* s, u32 def, BaseSpec* out, u32 cap) {
    u32 count = 0;
    Why why = Why::None;
    read_bases_bound(s, def, 0, out, cap, &count, &why, true);
    return count;
}

u8 function_facts(Sema* s, u32 fn, u32 inst, bool* unknown) { return method_facts(s, fn, inst, unknown); }

bool class_bases(Sema* s, u32 def, u32 inst, const BaseSpec** out, u32* count, Why* why) {
    {
        DeclInfo* info = info_of(s, def, inst);
        if (info->state & kInfoBasesDone) {
            *out = s->base_specs.data + info->first_base;
            *count = info->base_count;
            *why = info->base_why;
            return info->base_why == Why::None;
        }
        if (info->state & kInfoBasesBusy) {
            *why = Why::Cycle;
            return false;
        }
        info->state |= kInfoBasesBusy;
    }
    // (A std::variant's overload set has a base for each alternative.)
    enum : u32 { kMostBases = 512 };
    Temp temp = temp_begin(&s->scratch);
    BaseSpec* list = static_cast<BaseSpec*>(arena_push(&s->scratch, sizeof(BaseSpec) * kMostBases, alignof(BaseSpec)));
    u32 n = 0;
    Why reason = Why::None;
    const u32 cuts = s->depth_cuts;
    bool ok = false;
    if (inst == 0) {
        ok = read_bases(s, def, inst, list, kMostBases, &n, &reason);
    } else if (instance_begin(s, def)) {
        ok = read_bases(s, def, inst, list, kMostBases, &n, &reason);
        instance_end(s);
    }
    // ("template <int I> struct A : A<I - 1> {};" with no end: each class's bases are known, and whoever goes up through them would
    // not come back.)
    for (u32 i = 0; ok && inst != 0 && inst < s->insts.count && i < n; ++i) {
        if (list[i].inst == 0 || list[i].inst >= s->insts.count) continue;  // (a closure's is none of a template)
        const u32 level = s->insts.data[inst].base_level + 1;
        if (level > s->insts.data[list[i].inst].base_level) s->insts.data[list[i].inst].base_level = level;
        if (level <= kMostLevels) continue;
        instance_too_deep(s, def);
        ok = false;
    }
    DeclInfo* info = info_of(s, def, inst);
    if (!ok && cut_short(s, cuts)) {
        // (Cut short by the limit on judged operands: not recorded, asked again from a shallower depth.)
        info->state = static_cast<u16>(info->state & ~kInfoBasesBusy);
        *out = s->base_specs.data;
        *count = 0;
        *why = reason == Why::None ? Why::Syntax : reason;
        temp_end(temp);
        return false;
    }
    info->first_base = s->base_specs.count;
    info->base_count = ok ? n : 0;
    if (ok && n != 0) s->base_specs.append(list, n);
    temp_end(temp);
    info->base_why = ok ? Why::None : (reason == Why::None ? Why::Syntax : reason);
    info->state = static_cast<u16>((info->state & ~kInfoBasesBusy) | kInfoBasesDone);
    *out = s->base_specs.data + info->first_base;
    *count = info->base_count;
    *why = info->base_why;
    return ok;
}

bool is_base_of(Sema* s, Entity base, Entity derived, bool* result, Why* why, u32 depth) {
    // (One class, by whichever of its declarations each names it: a forward declaration before the definition.)
    if (base.inst == derived.inst && (base.decl == derived.decl || (base.decl != 0 && derived.decl != 0 && tag_key(s, base.decl) == tag_key(s, derived.decl)))) {
        *result = true;
        return true;
    }
    *result = false;
    if (depth > kMostLevels) return fail(why, Why::Cycle);
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, derived.decl, derived.inst, &def, &env, why)) return false;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_bases(s, def, env, &bases, &count, why)) return false;
    for (u32 i = 0; i < count; ++i) {
        if (bases[i].decl == 0) continue;  // (a lambda's closure: no class is its base, nor is it one)
        if (!is_base_of(s, base, Entity{bases[i].decl, bases[i].inst}, result, why, depth + 1)) return false;
        if (*result) return true;
    }
    return true;
}

const RecordLayout* layout_of(Sema* s, u32 class_decl, u32 inst, Why* why) {
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, class_decl, inst, &def, &env, why)) return nullptr;
    DeclInfo* info = info_of(s, def, env);
    if (info->state & kInfoLayoutDone) {
        *why = info->why;
        if (info->layout == 0) return nullptr;
        RecordLayout* known = &s->layouts.data[info->layout - 1];
        if ((known->flags & kLayoutDescribed) && !s->describing) known->flags = static_cast<u16>(known->flags & ~kLayoutDescribed);
        return known;
    }
    if (info->state & kInfoLayoutBusy) {
        *why = Why::Cycle;
        return nullptr;
    }
    info->state |= kInfoLayoutBusy;
    RecordLayout layout = {};
    Why reason = Why::None;
    const u32 cuts = s->depth_cuts;
    // (An instance is called by its template, whoever asks first: by the partial specialization it is made from too, as a call of a
    // member written in that one does.)
    u32 name_decl = class_decl;
    if (env != 0 && s->insts.data[env].pattern == def) {
        const u32 tmpl = s->insts.data[env].tmpl;
        if (tmpl != 0 && s->p->decls.data[tmpl].kind == DeclKind::ClassTemplate && s->p->decls.data[tmpl].target != 0) name_decl = s->p->decls.data[tmpl].target;
    }
    bool ok = false;
    if (env == 0) {
        ok = build(s, def, env, name_decl, &layout, &reason);
    } else if (instance_begin(s, def)) {
        ok = build(s, def, env, name_decl, &layout, &reason);
        instance_end(s);
    }
    info = info_of(s, def, env);
    info->state = static_cast<u16>((info->state & ~kInfoLayoutBusy) | kInfoLayoutDone);
    if (!ok) {
        info->why = reason == Why::None ? Why::Syntax : reason;
        *why = info->why;
        // (A closure the generator has not laid out yet: asked again, it may be known.)
        // (Or one the limit on judged operands cut short.)
        if (reason == Why::Closure || cut_short(s, cuts)) info->state = static_cast<u16>(info->state & ~kInfoLayoutDone);
        return nullptr;
    }
    if (s->describing) layout.flags |= kLayoutDescribed;
    info->layout = s->layouts.push(layout) + 1;
    info->why = Why::None;
    return &s->layouts.data[info->layout - 1];
}

const RecordLayout* sema_layout(Sema* s, u32 class_decl, Why* why) {
    const Decl& d = s->p->decls.data[class_decl];
    if (is_explicit_specialization(s, class_decl)) {
        // An explicit specialization: the instance its arguments name.
        u32 inst = specialization_inst(s, class_decl);
        if (inst == 0) {
            *why = Why::Template;
            return nullptr;
        }
        return layout_of(s, s->p->decls.data[s->insts.data[inst].tmpl].target, inst, why);
    }
    bool outside = false;
    u32 inst = owner_inst(s, class_decl, 0, &outside);
    if (outside) {
        *why = (d.flags & kDeclTemplated) ? Why::Template : Why::Dependent;
        return nullptr;
    }
    return layout_of(s, tag_key(s, class_decl), inst, why);
}

const RecordLayout* sema_type_layout(Sema* s, QualType record, Why* why) {
    const Type c = canonical_type(s, record);
    if (c.kind != TypeKind::Record) {
        *why = is_unresolved(s, record) ? unresolved_why(s, record) : Why::Syntax;
        return nullptr;
    }
    return layout_of(s, c.a, c.d, why);
}

// Where field `field` is in an object of `layout`'s class, in bytes: among its own fields,
// those of its unnamed members, and those of its bases.
bool field_place(Sema* s, const RecordLayout* layout, u32 field, u64* offset, u32 depth, u32* bit, u32* owner_inst) {
    const Parser* p = s->p;
    if (depth > kMostLevels) return false;
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 decl = s->field_decls.data[layout->first_field + i];
        u64 bits = s->field_offsets.data[layout->first_field + i];
        if (decl == field) {
            *offset = bits / 8;
            // (`owner_inst`: the instance of the class the field is declared in, a base's
            // perhaps, which is the one its type is read in.)
            if (owner_inst != nullptr) *owner_inst = layout->inst;
            // (`bit`: for a bit-field, how far into that byte it begins.)
            if (bit != nullptr) {
                *bit = static_cast<u32>(bits % 8);
                return true;
            }
            return bits % 8 == 0;
        }
        if (p->decls.data[decl].kind != DeclKind::Class) continue;
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, decl, layout->inst, &why);
        u64 within = 0;
        if (inner != nullptr && field_place(s, inner, field, &within, depth + 1, bit, owner_inst)) {
            *offset = bits / 8 + within;
            return bits % 8 == 0;
        }
    }
    for (u32 i = 0; i + layout->vbase_count < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        Why why = Why::None;
        const RecordLayout* inner = layout_of(s, base.decl, base.inst, &why);
        u64 within = 0;
        if (inner != nullptr && field_place(s, inner, field, &within, depth + 1, bit, owner_inst)) {
            *offset = base.offset + within;
            return true;
        }
    }
    return false;
}

const RecordLayout* sema_layout_if_done(Sema* s, QualType record) {
    const Type c = canonical_type(s, record);
    if (c.kind != TypeKind::Record) return nullptr;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return nullptr;
    const DeclInfo* info = info_of(s, def, env);
    return (info->state & kInfoLayoutDone) && info->layout != 0 ? &s->layouts.data[info->layout - 1] : nullptr;
}

// ---- tables of virtual functions ---------------------------------------------------------------

// The virtual functions class definition `def` declares, in the order the Microsoft table has
// them: the functions of one name are together, where the first thing of that name is declared
// (a function, virtual or not, or anything else: "using IAnalyticsProvider::StartSession;" puts
// IAnalyticsProviderET's new StartSession before its new RecordEvents, whose overrides come
// first), and among themselves in the reverse of the order they are declared in. (Conversion
// functions to different types have different names.)
static void ordered_virtuals(Sema* s, u32 def, u32 inst, Array<u32>* out, bool* unknown) {
    const Parser* p = s->p;
    Temp temp = temp_begin(&s->scratch);
    // The declarations of each name in one pass over the class, each name's in a chain: a pass over
    // the class for each of its names is quadratic in what an engine class declares.
    struct Name {
        QualType target;  // what a conversion function converts to
        u32 first;        // its functions: indices + 1 into `functions`
        u32 last;
    };
    struct Function {
        u32 decl;
        u32 next;
    };
    Array<Name> names = {};
    names.init(&s->scratch);
    Array<Function> functions = {};
    functions.init(&s->scratch);
    HashMap<u64, u32> by_name = {};
    by_name.init(&s->scratch, 64);
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& d = p->decls.data[c];
        if (d.name == 0 || d.kind == DeclKind::Enumerator || (d.flags & kDeclFriend)) continue;
        QualType target = 0;
        if (d.name == kNameConversion) {
            if (d.kind != DeclKind::Function) continue;
            target = canonical(s, conversion_target(s, c, inst));
        }
        bool added = false;
        const u32* at = by_name.find_or_add(d.name | (u64{target} << 32), names.count, &added);
        if (added) names.push(Name{target, 0, 0});
        if (d.kind != DeclKind::Function || d.parent != def) continue;
        Name& name = names.data[*at];
        functions.push(Function{c, 0});
        if (name.last != 0) functions.data[name.last - 1].next = functions.count;
        else name.first = functions.count;
        name.last = functions.count;
    }
    for (const Name& name : names) {
        u32 group_at = out->count;
        for (u32 f = name.first; f != 0; f = functions.data[f - 1].next) {
            const u32 c = functions.data[f - 1].decl;
            if (p->decls.data[c].name == kNameConversion && canonical(s, conversion_target(s, c, inst)) != name.target) continue;
            if (method_facts(s, c, inst, unknown) & kFactVirtual) out->push(c);
        }
        for (u32 x = group_at, y = out->count; x + 1 < y; ++x, --y) {
            u32 swap = out->data[x];
            out->data[x] = out->data[y - 1];
            out->data[y - 1] = swap;
        }
    }
    // (`out` may be on the scratch arena too: what was pushed stays, the names go.)
    if (out->arena != &s->scratch) temp_end(temp);
}

// Where the part of `target`'s class is in an object of `layout`'s class, outside its virtual
// bases.
static bool nv_part_place(Sema* s, const RecordLayout* layout, const RecordLayout* target, u64* offset, u32 depth) {
    if (layout == target) {
        *offset = 0;
        return true;
    }
    if (depth > kMostLevels) return false;
    for (u32 i = 0; i + layout->vbase_count < layout->base_count; ++i) {
        const BasePlace base = s->bases.data[layout->first_base + i];
        const RecordLayout* inner = layout_of_base(s, base);
        u64 within = 0;
        if (inner != nullptr && nv_part_place(s, inner, target, &within, depth + 1)) {
            *offset = base.offset + within;
            return true;
        }
    }
    return false;
}

// Whether virtual function `f` (in `f_inst`), overriding `o`, returns a pointer or reference to a
// class whose part of the class `o` returns one to is not at its start, or is in a virtual base:
// what it returns must be moved to be what `o` returns. (Where a class is not laid out, it is
// taken as not moved.)
static bool moves_result(Sema* s, u32 f, u32 f_inst, u32 o, u32 o_inst) {
    QualType tf = decl_type(s, f, f_inst);
    QualType to = decl_type(s, o, o_inst);
    if (tf == 0 || to == 0 || is_unresolved(s, tf) || is_unresolved(s, to)) return false;
    const Type ff = canonical_type(s, tf);
    const Type fo = canonical_type(s, to);
    if (ff.kind != TypeKind::Function || fo.kind != TypeKind::Function || ff.a == 0 || fo.a == 0) return false;
    const Type rf = canonical_type(s, ff.a);
    const Type ro = canonical_type(s, fo.a);
    bool indirect = rf.kind == TypeKind::Pointer || rf.kind == TypeKind::LValueRef || rf.kind == TypeKind::RValueRef;
    if (!indirect || rf.kind != ro.kind || rf.a == 0 || ro.a == 0) return false;
    QualType cf = canonical(s, rf.a) & ~kQualMask;
    QualType co = canonical(s, ro.a) & ~kQualMask;
    if (cf == co || canonical_type(s, cf).kind != TypeKind::Record || canonical_type(s, co).kind != TypeKind::Record) return false;
    Why why = Why::None;
    const RecordLayout* lf = sema_type_layout(s, cf, &why);
    const RecordLayout* lo = lf != nullptr ? sema_type_layout(s, co, &why) : nullptr;
    if (lf == nullptr || lo == nullptr) return false;
    // (A base of the class's own before the same class inside another base, as MSVC chooses.)
    for (u32 i = 0; i < lf->base_count; ++i) {
        const BasePlace base = s->bases.data[lf->first_base + i];
        if (layout_of_base(s, base) == lo) return i + lf->vbase_count >= lf->base_count || base.offset != 0;
    }
    u64 offset = 0;
    if (nv_part_place(s, lf, lo, &offset, 0)) return offset != 0;
    for (u32 i = lf->base_count - lf->vbase_count; i < lf->base_count; ++i) {
        const BasePlace base = s->bases.data[lf->first_base + i];
        const RecordLayout* inner = layout_of_base(s, base);
        if (inner != nullptr && nv_part_place(s, inner, lo, &offset, 0)) return true;
    }
    return false;
}

// `slot` (a virtual function of a class) in place of what it overrides among out[from..]: the
// functions in `overridden`. Where it moves the result of what it overrides, or overrides a slot
// added that way, that slot keeps its own function's signature (kSlotShadowed: called through a
// thunk) and the function gets a slot of its own, after the others (kSlotExtra), as MSVC does.
static void override_slots(Sema* s, Array<VSlot>* out, u32 from, VSlot slot, const Array<Entity>& overridden) {
    bool added = false;
    u32 end = out->count;
    for (Entity o : overridden) {
        for (u32 k = from; k < end; ++k) {
            VSlot was = out->data[k];
            if (was.kind == kSlotDestructor || was.decl != o.decl || was.inst != o.inst) continue;
            if (was.sig_decl == 0) {
                was.sig_decl = was.decl;
                was.sig_inst = was.inst;
            }
            bool shadow = !(was.flags & kSlotShadowed) && ((was.flags & kSlotExtra) || moves_result(s, slot.decl, slot.inst, was.decl, was.inst));
            VSlot next = slot;
            next.sig_decl = was.sig_decl;
            next.sig_inst = was.sig_inst;
            next.flags = static_cast<u8>(was.flags | (shadow ? kSlotShadowed : 0));
            out->data[k] = next;
            if (shadow && !added) {
                added = true;
                VSlot own = slot;
                own.flags = kSlotExtra;
                own.sig_decl = 0;
                own.sig_inst = 0;
                out->push(own);
            }
        }
    }
}

static bool vtable_at(Sema* s, u32 class_decl, u32 inst, u64 offset, Array<VSlot>* out, u32 depth);

// The table at `offset` in an object of the class, worked out once: each slot's function is
// looked for in the tables of its own class, for every virtual function of every class whose
// objects are copied ("plain_class" in the generator), which is otherwise the most of the time a
// unity file with many UObject classes takes. (Only a table that is known is kept: one that is
// not may be known once more is.)
static bool kept_vtable_at(Sema* s, u32 class_decl, u32 inst, u64 offset, Array<VSlot>* out, u32 depth) {
    u64 key = (u64{inst} << 32) | class_decl;
    const u32* head = s->vtables_kept.find(key);
    for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->vtables_kept_list.data[at - 1].next) {
        const VTableKept kept = s->vtables_kept_list.data[at - 1];
        if (kept.offset != offset) continue;
        for (u32 i = 0; i < kept.count; ++i) out->push(s->vtable_slots.data[kept.first + i]);
        return true;
    }
    u32 before = out->count;
    if (!vtable_at(s, class_decl, inst, offset, out, depth)) return false;
    VTableKept kept = {};
    kept.offset = offset;
    kept.first = s->vtable_slots.count;
    kept.count = out->count - before;
    kept.next = head != nullptr ? *head : 0;
    for (u32 i = before; i < out->count; ++i) s->vtable_slots.push(out->data[i]);
    s->vtables_kept_list.push(kept);
    s->vtables_kept.put(key, s->vtables_kept_list.count);
    return true;
}

// A base's virtual "operator=" that takes a reference to this class, which the class does not
// declare: its implicit assignment overrides it. No such table is made here yet, so the file
// is left to clang-cl rather than given the base's function.
static bool implicit_assignment_overrides(Sema* s, u32 def, u32 env, const Array<VSlot>& out, u32 start) {
    const Parser* p = s->p;
    for (u32 i = start; i < out.count; ++i) {
        const VSlot slot = out.data[i];
        if (slot.decl == 0 || slot.kind == kSlotDestructor || p->decls.data[slot.decl].name != kNameOperatorTok + static_cast<u32>(Tok::Equal)) continue;
        if (p->scopes.data[p->decls.data[slot.decl].scope].owner == def && slot.inst == env) continue;
        const QualType signature = decl_type(s, slot.decl, slot.inst);
        if (signature == 0 || is_unresolved(s, signature)) continue;
        const Type fn = canonical_type(s, signature);
        if (fn.kind != TypeKind::Function || fn.c != 1) continue;
        const Type reference = canonical_type(s, s->type_lists.data[fn.b]);
        if (reference.kind != TypeKind::LValueRef && reference.kind != TypeKind::RValueRef) continue;
        const Type referred = canonical_type(s, reference.a);
        u32 of = 0;
        u32 of_env = 0;
        Why why = Why::None;
        if (referred.kind == TypeKind::Record && class_pattern(s, referred.a, referred.d, &of, &of_env, &why) && of == def && of_env == env) return true;
    }
    return false;
}

static bool vtable_of(Sema* s, u32 class_decl, u32 inst, Array<VSlot>* out, u32 depth) {
    const Parser* p = s->p;
    Why why = Why::None;
    const RecordLayout* layout = depth < 64 ? layout_of(s, class_decl, inst, &why) : nullptr;
    if (layout == nullptr) return false;
    if (!(layout->flags & kLayoutPolymorphic)) return true;
    // (With virtual bases, a class whose functions are all in its virtual bases' tables has no
    // table at its start.)
    if (layout->vbase_count != 0 && layout->primary_base.decl == 0 && !(layout->flags & kLayoutOwnVfptr)) return false;
    u32 def = layout->decl;
    u32 env = layout->inst;
    Entity primary = layout->primary_base;
    if (primary.decl != 0 && !kept_vtable_at(s, primary.decl, primary.inst, 0, out, depth + 1)) return false;
    bool unknown = false;
    Temp temp = temp_begin(&s->scratch);
    Array<u32> virtuals = {};
    virtuals.init(&s->scratch);
    ordered_virtuals(s, def, env, &virtuals, &unknown);
    bool declares_destructor = false;
    for (u32 c = p->decls.data[def].first_child; c != 0; c = p->decls.data[c].next) {
        declares_destructor = declares_destructor || (p->decls.data[c].kind == DeclKind::Function && p->decls.data[c].name == kNameDestructor);
    }
    // A destructor's slot is its class's own, whether the class declares one or not.
    if (!declares_destructor) {
        for (u32 i = 0; i < out->count; ++i) {
            if (out->data[i].kind == kSlotDestructor) out->data[i] = VSlot{def, env, kSlotDestructor, {}};
        }
    }
    bool ok = true;
    for (u32 i = 0; i < virtuals.count && ok; ++i) {
        u32 fn = virtuals.data[i];
        const DeclSyntax* sx = syntax_or_null(s, fn);
        bool pure = sx != nullptr && (sx->extra & kSyntaxPure) != 0;
        if (p->decls.data[fn].name == kNameDestructor) {
            bool replaced = false;
            for (u32 k = 0; k < out->count; ++k) {
                if (out->data[k].kind != kSlotDestructor) continue;
                out->data[k] = VSlot{def, env, kSlotDestructor, {}};
                replaced = true;
            }
            // (One that overrides the destructor of a base other than the primary one, virtual or
            // not, has its slot in that base's table: "class FAssetEditorToolkit :
            // IAssetEditorInstance, FBaseToolkit", whose first base's destructor is not virtual.)
            Array<Entity> overridden = {};
            overridden.init(&s->scratch);
            if (!replaced) find_overridden(s, def, env, Entity{fn, env}, &overridden, &unknown, 0);
            if (!replaced && overridden.count == 0) out->push(VSlot{def, env, kSlotDestructor, {}});
            continue;
        }
        VSlot slot = {fn, env, static_cast<u8>(pure ? kSlotPure : kSlotFunction), {}};
        Array<Entity> overridden = {};
        overridden.init(&s->scratch);
        find_overridden(s, def, env, Entity{fn, env}, &overridden, &unknown, 0);
        if (overridden.count == 0) {
            out->push(slot);
            continue;
        }
        // In place of what it overrides, where that is in this table; what it overrides in
        // another base's table is not here.
        override_slots(s, out, 0, slot, overridden);
    }
    unknown = unknown || implicit_assignment_overrides(s, def, env, *out, 0);
    if (out->arena != &s->scratch) temp_end(temp);
    return ok && !unknown;
}

// The tables in the part of an object of the class that is not its virtual bases, `at` bytes
// into the whole object.
static bool nv_vtables_of(Sema* s, u32 class_decl, u32 inst, u64 at, Array<VTableAt>* out, u32 depth) {
    const RecordLayout* found = depth < 64 ? layout_of_base(s, BasePlace{class_decl, inst}) : nullptr;
    if (found == nullptr) return false;
    const RecordLayout layout = *found;
    if (!(layout.flags & kLayoutPolymorphic)) return true;
    // The table at its start: its primary base's (and that one's other tables), or its own.
    if (layout.primary_base.decl != 0) {
        if (!nv_vtables_of(s, layout.primary_base.decl, layout.primary_base.inst, at, out, depth + 1)) return false;
    } else if (layout.vbase_count == 0 || (layout.flags & kLayoutOwnVfptr)) {
        out->push(VTableAt{at, 0, 0, {}});
    }
    // Then each other base's, where that base is.
    for (u32 i = 0; i + layout.vbase_count < layout.base_count; ++i) {
        const BasePlace base = s->bases.data[layout.first_base + i];
        if (base.decl == layout.primary_base.decl && base.inst == layout.primary_base.inst && base.offset == 0) continue;
        if (!nv_vtables_of(s, base.decl, base.inst, at + base.offset, out, depth + 1)) return false;
    }
    return true;
}

// The tables of an object of the class.
static bool vtables_of(Sema* s, u32 class_decl, u32 inst, Array<VTableAt>* out) {
    const RecordLayout* found = layout_of_base(s, BasePlace{class_decl, inst});
    if (found == nullptr) return false;
    const RecordLayout layout = *found;
    if (!(layout.flags & kLayoutPolymorphic)) return true;
    if (!nv_vtables_of(s, class_decl, inst, 0, out, 0)) return false;
    // Then each virtual base's, where the whole object has it.
    for (u32 i = layout.base_count - layout.vbase_count; i < layout.base_count; ++i) {
        const BasePlace base = s->bases.data[layout.first_base + i];
        if (!nv_vtables_of(s, base.decl, base.inst, base.offset, out, 1)) return false;
    }
    return true;
}

// ---- the names of the tables ----
//
// Microsoft tells a class's tables apart in their names by bases on the way to each pointer
// (MicrosoftVTableContext::computeVTablePaths): each class's pointers are its own, if it has
// one, then those of its bases in order (a virtual base's once); a pointer whose path of names
// is the same as another's is extended by the next base out, until none are the same.

struct VPtrPath {
    u64 nv_offset;      // from the start of the innermost virtual base it is in, or of the object
    Entity vbases[8];   // the virtual bases it is in, innermost first
    u32 vbase_count;
    u32 path_len;
    Entity path[3];     // the classes of its name
    Entity next;        // the base its path is extended by if that is ambiguous
    Entity introducer;  // the class whose own pointer it is
};
UC_ASSERT_PLAIN_DATA(VPtrPath);

static bool vptr_paths(Sema* s, u32 class_decl, u32 inst, bool vb, Array<VPtrPath>* out, u32 depth) {
    Why why = Why::None;
    const RecordLayout* found = depth < 32 ? layout_of(s, class_decl, inst, &why) : nullptr;
    if (found == nullptr) return false;
    const RecordLayout layout = *found;
    Entity self = {layout.decl, layout.inst};
    u32 start = out->count;
    bool own = vb ? (layout.flags & kLayoutVbptr) && layout.shared_vbptr_base.decl == 0 : (layout.flags & kLayoutOwnVfptr) != 0;
    if (own) {
        VPtrPath mine = {};
        mine.next = self;
        mine.introducer = self;
        out->push(mine);
    }
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_pattern(s, layout.decl, layout.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return false;
    Entity seen[64] = {};
    u32 seen_count = 0;
    auto was_seen = [&](Entity x) {
        for (u32 i = 0; i < seen_count; ++i) {
            if (same_entity(seen[i], x)) return true;
        }
        return false;
    };
    for (u32 b = 0; b < count; ++b) {
        const BaseSpec spec = bases[b];
        const RecordLayout* bl = layout_of_base(s, BasePlace{spec.decl, spec.inst});
        if (bl == nullptr) return false;
        const RecordLayout base = *bl;
        Entity be = {base.decl, base.inst};
        if (spec.is_virtual && was_seen(be)) continue;
        if ((base.flags & kLayoutPolymorphic) || base.vbase_count != 0) {
            u64 base_offset = 0;
            bool placed = spec.is_virtual;
            for (u32 i = 0; i + layout.vbase_count < layout.base_count && !placed; ++i) {
                const BasePlace bp = s->bases.data[layout.first_base + i];
                const RecordLayout* pl = layout_of_base(s, bp);
                if (pl == nullptr || pl->decl != base.decl || pl->inst != base.inst) continue;
                base_offset = bp.offset;
                placed = true;
            }
            if (!placed) return false;
            u32 from = out->count;
            if (!vptr_paths(s, base.decl, base.inst, vb, out, depth + 1)) return false;
            u32 kept = from;
            for (u32 k = from; k < out->count; ++k) {
                VPtrPath path = out->data[k];
                bool shared = false;
                for (u32 v = 0; v < path.vbase_count && !shared; ++v) shared = was_seen(path.vbases[v]);
                if (shared) continue;
                if (path.path_len == 0 || !same_entity(path.path[path.path_len - 1], be)) path.next = be;
                if (spec.is_virtual) {
                    if (path.vbase_count == 8) return false;
                    path.vbases[path.vbase_count++] = be;
                } else if (path.vbase_count == 0) {
                    path.nv_offset += base_offset;
                }
                out->data[kept++] = path;
            }
            out->count = kept;
        }
        if (spec.is_virtual && seen_count < 64) seen[seen_count++] = be;
        // (Past a base, its virtual bases are seen too.)
        for (u32 i = base.base_count - base.vbase_count; i < base.base_count && seen_count < 64; ++i) {
            const BasePlace& vbp = s->bases.data[base.first_base + i];
            const RecordLayout* vl = layout_of_base(s, vbp);
            if (vl != nullptr && !was_seen(Entity{vl->decl, vl->inst})) seen[seen_count++] = Entity{vl->decl, vl->inst};
        }
    }
    // Ambiguous names extended until there are none.
    for (u32 round = 0; round < 8; ++round) {
        bool changed = false;
        bool ambiguous[256] = {};
        u32 n = out->count - start;
        if (n > 256) return false;
        for (u32 i = 0; i < n; ++i) {
            for (u32 j = i + 1; j < n; ++j) {
                const VPtrPath& a = out->data[start + i];
                const VPtrPath& c = out->data[start + j];
                bool same = a.path_len == c.path_len;
                for (u32 k = 0; k < a.path_len && same; ++k) same = same_entity(a.path[k], c.path[k]);
                if (same) ambiguous[i] = ambiguous[j] = true;
            }
        }
        for (u32 i = 0; i < n; ++i) {
            VPtrPath& a = out->data[start + i];
            if (!ambiguous[i] || a.next.decl == 0) continue;
            if (a.path_len == 3) return false;
            a.path[a.path_len++] = a.next;
            a.next = Entity{};
            changed = true;
        }
        if (!changed) break;
    }
    return true;
}

// The pointers of a whole object of the class, each where it is in it, named.
static bool named_pointers(Sema* s, u32 class_decl, u32 inst, bool vb, Array<VTableAt>* out) {
    Why why = Why::None;
    const RecordLayout* found = layout_of(s, class_decl, inst, &why);
    if (found == nullptr) return false;
    const RecordLayout layout = *found;
    Temp temp = temp_begin(&s->scratch);
    Array<VPtrPath> paths = {};
    paths.init(&s->scratch);
    bool ok = vptr_paths(s, class_decl, inst, vb, &paths, 0);
    Array<VTableAt> made = {};
    made.init(&s->scratch);
    for (u32 i = 0; i < paths.count && ok; ++i) {
        const VPtrPath path = paths.data[i];
        u64 offset = path.nv_offset;
        if (path.vbase_count != 0) {
            bool placed = false;
            for (u32 k = layout.base_count - layout.vbase_count; k < layout.base_count && !placed; ++k) {
                const BasePlace bp = s->bases.data[layout.first_base + k];
                const RecordLayout* pl = layout_of_base(s, bp);
                if (pl == nullptr || pl->decl != path.vbases[0].decl || pl->inst != path.vbases[0].inst) continue;
                offset += bp.offset;
                placed = true;
            }
            ok = placed;
        }
        if (vb && ok) {
            const RecordLayout* il = layout_of(s, path.introducer.decl, path.introducer.inst, &why);
            ok = il != nullptr;
            if (ok) offset += il->vbptr_offset;
        }
        VTableAt at = {offset, path.path_len, 0, {}};
        for (u32 k = 0; k < path.path_len && ok; ++k) {
            // (Named as the class's type is: a specialization by its template's name.)
            const RecordLayout* nl = layout_of(s, path.path[k].decl, path.path[k].inst, &why);
            ok = nl != nullptr;
            if (ok) at.path[k] = Entity{nl->name_decl != 0 ? nl->name_decl : nl->decl, nl->inst};
        }
        made.push(at);
    }
    // (Copied out once the scratch work is over: `out` may be on the same arena.)
    VTableAt copies[64] = {};
    u32 copy_count = ok && made.count <= 64 ? made.count : 0;
    ok = ok && made.count <= 64;
    for (u32 i = 0; i < copy_count; ++i) copies[i] = made.data[i];
    temp_end(temp);
    for (u32 i = 0; i < copy_count; ++i) out->push(copies[i]);
    return ok;
}

bool sema_vtables(Sema* s, u32 class_decl, u32 inst, Array<VTableAt>* out) {
    u32 start = out->count;
    if (!vtables_of(s, class_decl, inst, out)) return false;
    if (out->count - start <= 1) return true;
    // (Several: each named as its pointer is.)
    VTableAt named[64] = {};
    u32 count = 0;
    {
        Temp temp = temp_begin(&s->scratch);
        Array<VTableAt> list = {};
        list.init(&s->scratch);
        bool ok = named_pointers(s, class_decl, inst, false, &list) && list.count <= 64;
        for (u32 i = 0; ok && i < list.count; ++i) named[count++] = list.data[i];
        temp_end(temp);
        if (!ok) return false;
    }
    for (u32 t = start; t < out->count; ++t) {
        bool matched = false;
        for (u32 i = 0; i < count && !matched; ++i) {
            if (named[i].offset != out->data[t].offset) continue;
            out->data[t] = named[i];
            matched = true;
        }
        if (!matched) return false;
    }
    return true;
}

bool sema_vbtables(Sema* s, u32 class_decl, u32 inst, Array<VTableAt>* out) { return named_pointers(s, class_decl, inst, true, out); }

static bool vtable_at(Sema* s, u32 class_decl, u32 inst, u64 offset, Array<VSlot>* out, u32 depth);

// Whether `target` is one of the virtual bases of the class of `layout`.
static bool has_virtual_base(Sema* s, const RecordLayout* layout, const RecordLayout* target) {
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count; ++i) {
        const BasePlace& base = s->bases.data[layout->first_base + i];
        if (layout_of_base(s, base) == target) return true;
    }
    return false;
}

// Whether `base` is a virtual base of `derived` or a base of one. False where a class is not laid out.
static bool in_virtual_base_of(Sema* s, Entity base, Entity derived, bool* result) {
    Why why = Why::None;
    const RecordLayout* target = layout_of(s, base.decl, base.inst, &why);
    const RecordLayout* layout = target != nullptr ? layout_of(s, derived.decl, derived.inst, &why) : nullptr;
    *result = false;
    if (layout == nullptr) return false;
    for (u32 i = layout->base_count - layout->vbase_count; i < layout->base_count && !*result; ++i) {
        const BasePlace place = s->bases.data[layout->first_base + i];
        const RecordLayout* inner = layout_of_base(s, place);
        u64 at = 0;
        *result = inner != nullptr && nv_part_place(s, inner, target, &at, 0);
    }
    return true;
}

// The class's own overriders in place of what they override in `out`, and its destructor in
// place of the destructor.
static bool apply_overriders(Sema* s, u32 def, u32 env, Array<VSlot>* out, u32 start) {
    const Parser* p = s->p;
    bool unknown = false;
    for (u32 i = start; i < out->count; ++i) {
        if (out->data[i].kind == kSlotDestructor) out->data[i] = VSlot{def, env, kSlotDestructor, {}};
    }
    Temp temp = temp_begin(&s->scratch);
    Array<u32> virtuals = {};
    virtuals.init(&s->scratch);
    ordered_virtuals(s, def, env, &virtuals, &unknown);
    for (u32 i = 0; i < virtuals.count; ++i) {
        u32 fn = virtuals.data[i];
        if (p->decls.data[fn].name == kNameDestructor) continue;
        const DeclSyntax* sx = syntax_or_null(s, fn);
        bool pure = sx != nullptr && (sx->extra & kSyntaxPure) != 0;
        VSlot slot = {fn, env, static_cast<u8>(pure ? kSlotPure : kSlotFunction), {}};
        Array<Entity> overridden = {};
        overridden.init(&s->scratch);
        find_overridden(s, def, env, Entity{fn, env}, &overridden, &unknown, 0);
        override_slots(s, out, start, slot, overridden);
    }
    unknown = unknown || implicit_assignment_overrides(s, def, env, *out, start);
    if (out->arena != &s->scratch) temp_end(temp);
    return !unknown;
}

// The class whose function, or destructor, stands in slot `slot`.
static Entity slot_class(const Sema* s, const VSlot& slot) {
    if (slot.decl == 0 || slot.kind == kSlotDestructor) return Entity{slot.decl, slot.inst};
    return Entity{s->p->scopes.data[s->p->decls.data[slot.decl].scope].owner, slot.inst};
}

// Whether a function of a virtual base of class definition `cls` has no one final overrider in it: two bases override it, neither
// derived from the other, and the class itself does not. False where that is not told.
bool lacks_final_overrider(Sema* s, u32 cls) {
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, cls, 0, &why);
    if (layout == nullptr || layout->vbase_count == 0) return false;
    enum : u32 { kClasses = 32, kRoots = 64 };
    // (The class itself, then every class it derives from.)
    Entity classes[kClasses] = {{cls, 0}};
    u32 class_count = 1;
    for (u32 i = 0; i < class_count; ++i) {
        u32 def = classes[i].decl;
        u32 env = classes[i].inst;
        const BaseSpec* bases = nullptr;
        u32 count = 0;
        if (!class_bases(s, def, env, &bases, &count, &why)) return false;
        for (u32 b = 0; b < count; ++b) {
            u32 base = 0;
            u32 base_env = 0;
            if (bases[b].decl == 0 || !class_pattern(s, bases[b].decl, bases[b].inst, &base, &base_env, &why)) return false;
            u32 at = 0;
            while (at < class_count && !(classes[at].decl == base && classes[at].inst == base_env)) ++at;
            if (at < class_count) continue;
            if (class_count == kClasses) return false;
            classes[class_count++] = Entity{base, base_env};
        }
    }
    // Which class overrides which function of a virtual base, the first declaration of it.
    Entity roots[kRoots] = {};
    u32 by[kRoots] = {};
    u32 found = 0;
    Temp temp = temp_begin(&s->scratch);
    bool unknown = false;
    for (u32 i = 0; i < class_count && !unknown; ++i) {
        const RecordLayout* own = layout_of(s, classes[i].decl, classes[i].inst, &why);
        unknown = own == nullptr;
        if (unknown || own->vbase_count == 0) continue;
        Array<u32> virtuals = {};
        virtuals.init(&s->scratch);
        ordered_virtuals(s, classes[i].decl, classes[i].inst, &virtuals, &unknown);
        for (u32 v = 0; v < virtuals.count && !unknown; ++v) {
            if (s->p->decls.data[virtuals.data[v]].name == kNameDestructor) continue;
            Array<Entity> up = {};
            up.init(&s->scratch);
            find_overridden(s, classes[i].decl, classes[i].inst, Entity{virtuals.data[v], classes[i].inst}, &up, &unknown, 0);
            // (On up to what overrides nothing.)
            for (u32 k = 0; k < up.count && k < kRoots && !unknown; ++k) {
                const Entity method = up.data[k];
                const u32 owner = s->p->scopes.data[s->p->decls.data[method.decl].scope].owner;
                const u32 before = up.count;
                find_overridden(s, owner, method.inst, method, &up, &unknown, 0);
                if (up.count != before) continue;
                const RecordLayout* shared = layout_of(s, owner, method.inst, &why);
                if (shared == nullptr || !has_virtual_base(s, own, shared)) continue;
                if (found == kRoots) {
                    unknown = true;
                    break;
                }
                roots[found] = method;
                by[found++] = i;
            }
        }
    }
    temp_end(temp);
    if (unknown) return false;
    for (u32 a = 0; a < found; ++a) {
        u32 finals = 0;
        u32 last = 0;
        bool mine = false;
        for (u32 b = 0; b < found; ++b) {
            if (roots[b].decl != roots[a].decl || roots[b].inst != roots[a].inst) continue;
            mine = mine || by[b] == 0;
            bool dominated = false;
            for (u32 c = 0; c < found && !dominated; ++c) {
                if (roots[c].decl != roots[a].decl || roots[c].inst != roots[a].inst || by[c] == by[b]) continue;
                bool is_base = false;
                if (!is_base_of(s, classes[by[b]], classes[by[c]], &is_base, &why, 0)) return false;
                dominated = is_base;
            }
            if (!dominated && (finals == 0 || by[b] != last)) {
                ++finals;
                last = by[b];
            }
        }
        if (!mine && finals > 1) return true;
    }
    return false;
}

// The table `offset` bytes into virtual base `vbase` (outside its own virtual bases) of an object
// of `layout`'s class: the base's own, with what the class and the bases between override in it.
// Where bases on two ways to it override different slots, each overrider is kept.
static bool vbase_vtable(Sema* s, const RecordLayout* layout, const RecordLayout* vbase, u64 offset, Array<VSlot>* out, u32 depth) {
    if (depth > 64) return false;
    if (layout == vbase) return vtable_at(s, vbase->decl, vbase->inst, offset, out, depth + 1);
    const RecordLayout copy = *layout;
    u32 start = out->count;
    if (!vtable_at(s, vbase->decl, vbase->inst, offset, out, depth + 1)) return false;
    u32 count = out->count - start;
    for (u32 i = 0; i < copy.base_count; ++i) {
        const BasePlace base = s->bases.data[copy.first_base + i];
        const RecordLayout* bl = layout_of_base(s, base);
        // (Only a base that has this virtual base overrides in it: one derived from the same class
        // without "virtual" has a part of its own.)
        if (bl == nullptr || bl == vbase || !has_virtual_base(s, bl, vbase)) continue;
        // (What a virtual base overrides is taken through a base derived from it, which may
        // override it in turn.)
        bool dominated = false;
        for (u32 k = 0; i + copy.vbase_count >= copy.base_count && k < copy.base_count && !dominated; ++k) {
            const BasePlace other = s->bases.data[copy.first_base + k];
            const RecordLayout* ol = layout_of_base(s, other);
            dominated = ol != nullptr && ol != bl && has_virtual_base(s, ol, bl);
        }
        if (dominated) continue;
        Temp temp = temp_begin(&s->scratch);
        Array<VSlot> theirs = {};
        theirs.init(&s->scratch);
        bool ok = vbase_vtable(s, bl, vbase, offset, &theirs, depth + 1) && theirs.count >= count;
        Array<VSlot> plain = {};
        plain.init(&s->scratch);
        ok = ok && vtable_at(s, vbase->decl, vbase->inst, offset, &plain, depth + 1) && plain.count == count;
        for (u32 k = 0; k < count && ok; ++k) {
            const VSlot a = theirs.data[k];
            const VSlot b = plain.data[k];
            if (a.decl == b.decl && a.inst == b.inst && a.kind == b.kind && a.flags == b.flags) continue;
            // (Not where one found on another way overrides this one too, in a virtual base of its class.)
            const VSlot had = out->data[start + k];
            bool overridden = false;
            const Entity by = slot_class(s, had);
            const Entity of = slot_class(s, a);
            if (had.decl != b.decl && had.decl != a.decl && by.decl != 0 && of.decl != 0 && !in_virtual_base_of(s, of, by, &overridden)) ok = false;
            if (!overridden) out->data[start + k] = a;
        }
        // (The slots a base on the way adds, for results it moves, after the base's: the
        // same ones, where several bases on the way add some.)
        if (ok && theirs.count > count) {
            const bool first = out->count == start + count;
            ok = first || out->count == start + theirs.count;
            for (u32 k = count; k < theirs.count && ok; ++k) {
                const VSlot a = theirs.data[k];
                if (first) {
                    out->push(a);
                } else {
                    const VSlot b = out->data[start + k];
                    ok = a.decl == b.decl && a.inst == b.inst && a.kind == b.kind && a.flags == b.flags && a.sig_decl == b.sig_decl && a.sig_inst == b.sig_inst;
                }
            }
        }
        if (out->arena != &s->scratch) temp_end(temp);
        if (!ok) return false;
    }
    return apply_overriders(s, copy.decl, copy.inst, out, start);
}

// A way from a class to a virtual base of it: the direct base it starts with, and so on to that virtual base.
struct BaseWay {
    Entity classes[16];
    u32 count;
    bool dropped;  // every class of it is on another way
};
UC_ASSERT_PLAIN_DATA(BaseWay);

static bool on_way(const BaseWay& way, Entity cls) {
    for (u32 i = 0; i < way.count; ++i) {
        if (same_entity(way.classes[i], cls)) return true;
    }
    return false;
}

// The ways from `cls` to `vbase`, in the order the bases are written. False where there are too many.
static bool ways_to_base(Sema* s, const RecordLayout* cls, const RecordLayout* vbase, BaseWay* way, Array<BaseWay>* out) {
    if (cls == vbase) {
        if (out->count == 64) return false;
        out->push(*way);
        return true;
    }
    const RecordLayout layout = *cls;
    Why why = Why::None;
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    if (!class_pattern(s, layout.decl, layout.inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return false;
    for (u32 b = 0; b < count; ++b) {
        const RecordLayout* bl = layout_of_base(s, BasePlace{bases[b].decl, bases[b].inst});
        if (bl == nullptr) return false;
        if (bl != vbase && !has_virtual_base(s, bl, vbase)) continue;
        if (way->count == sizeof(way->classes) / sizeof(way->classes[0])) return false;
        way->classes[way->count++] = Entity{bl->decl, bl->inst};
        const bool ok = ways_to_base(s, bl, vbase, way, out);
        --way->count;
        if (!ok) return false;
    }
    return true;
}

// Of the table `offset` bytes into virtual base `vbase` of `layout`'s class, out[start..]: the slots added for results that are moved
// (kSlotExtra) that are not of a class on the way to that base that clang-cl takes, left out. It takes the first way on which the
// overriders of the way's first class move the most results; a class on another way adds none.
static void keep_slots_of_one_way(Sema* s, const RecordLayout* layout, const RecordLayout* vbase, u64 offset, Array<VSlot>* out, u32 start, u32 depth) {
    bool added = false;
    for (u32 i = start; i < out->count; ++i) added = added || (out->data[i].flags & kSlotExtra) != 0;
    if (!added || layout->base_count < 2) return;
    const RecordLayout* introducer = vbase;
    for (u64 at = offset; at != 0 || !(introducer->flags & kLayoutOwnVfptr);) {
        const RecordLayout one = *introducer;
        const RecordLayout* inner = nullptr;
        for (u32 i = 0; i + one.vbase_count < one.base_count && inner == nullptr; ++i) {
            const BasePlace base = s->bases.data[one.first_base + i];
            const RecordLayout* bl = layout_of_base(s, base);
            if (bl == nullptr || !(bl->flags & kLayoutPolymorphic) || base.offset > at || at - base.offset >= (bl->vbase_count != 0 ? bl->nv_size : bl->size)) continue;
            inner = bl;
            at -= base.offset;
        }
        if (inner == nullptr) return;
        introducer = inner;
    }
    const Entity root = {introducer->decl, introducer->inst};
    Temp temp = temp_begin(&s->scratch);
    Array<BaseWay> ways = {};
    ways.init(&s->scratch);
    BaseWay way = {};
    if (!ways_to_base(s, layout, vbase, &way, &ways) || ways.count < 2) {
        if (out->arena != &s->scratch) temp_end(temp);
        return;
    }
    for (u32 i = 0; i < ways.count; ++i) {
        for (u32 k = 0; k < ways.count && !ways.data[i].dropped; ++k) {
            if (k == i || ways.data[k].dropped) continue;
            bool all = true;
            for (u32 c = 0; c < ways.data[i].count && all; ++c) all = on_way(ways.data[k], ways.data[i].classes[c]);
            ways.data[i].dropped = all;
        }
    }
    u32 best = ways.count;
    Entity last[64] = {};  // what moves results on the best way so far
    u32 last_count = 0;
    bool known = true;
    for (u32 i = 0; i < ways.count && known; ++i) {
        if (ways.data[i].dropped) continue;
        if (best == ways.count) best = i;
        const RecordLayout* top = layout_of_base(s, BasePlace{ways.data[i].classes[0].decl, ways.data[i].classes[0].inst});
        Array<VSlot> slots = {};
        slots.init(&s->scratch);
        known = top != nullptr && vbase_vtable(s, top, vbase, offset, &slots, depth + 1);
        Entity moving[64] = {};
        u32 count = 0;
        for (u32 k = 0; k < slots.count && known; ++k) {
            const VSlot slot = slots.data[k];
            if (slot.kind == kSlotDestructor || (slot.flags & kSlotExtra) || slot.sig_decl == 0) continue;
            const Entity of = Entity{s->p->scopes.data[s->p->decls.data[slot.sig_decl].scope].owner, slot.sig_inst};
            if (!same_entity(of, root) || !moves_result(s, slot.decl, slot.inst, slot.sig_decl, slot.sig_inst) || !on_way(ways.data[i], slot_class(s, slot))) continue;
            if (count == 64) known = false;
            else moving[count++] = Entity{slot.decl, slot.inst};
        }
        const auto has = [](const Entity* list, u32 n, Entity x) {
            for (u32 k = 0; k < n; ++k) {
                if (same_entity(list[k], x)) return true;
            }
            return false;
        };
        bool gains = false;
        bool loses = false;
        for (u32 k = 0; k < count; ++k) gains = gains || !has(last, last_count, moving[k]);
        for (u32 k = 0; k < last_count; ++k) loses = loses || !has(moving, count, last[k]);
        if (!known || !gains || loses) continue;
        best = i;
        last_count = count;
        for (u32 k = 0; k < count; ++k) last[k] = moving[k];
    }
    if (known && best < ways.count) {
        const BaseWay taken = ways.data[best];
        u32 kept = start;
        for (u32 i = start; i < out->count; ++i) {
            const VSlot slot = out->data[i];
            const Entity of = slot.sig_decl != 0 ? Entity{s->p->scopes.data[s->p->decls.data[slot.sig_decl].scope].owner, slot.sig_inst} : slot_class(s, slot);
            bool elsewhere = false;
            for (u32 k = 0; k < ways.count && (slot.flags & kSlotExtra); ++k) elsewhere = elsewhere || on_way(ways.data[k], of);
            if (elsewhere && !on_way(taken, of)) continue;
            out->data[kept++] = slot;
        }
        out->count = kept;
    }
    if (out->arena != &s->scratch) temp_end(temp);
}

static bool vtable_at(Sema* s, u32 class_decl, u32 inst, u64 offset, Array<VSlot>* out, u32 depth) {
    const Parser* p = s->p;
    if (offset == 0) return vtable_of(s, class_decl, inst, out, depth);
    const RecordLayout* found = depth < 64 ? layout_of_base(s, BasePlace{class_decl, inst}) : nullptr;
    if (found == nullptr) return false;
    const RecordLayout layout = *found;
    for (u32 i = layout.base_count - layout.vbase_count; i < layout.base_count; ++i) {
        // In a virtual base: that base's table, as the class and its bases override it.
        const BasePlace base = s->bases.data[layout.first_base + i];
        const RecordLayout* bl = layout_of_base(s, base);
        if (bl == nullptr || !(bl->flags & kLayoutPolymorphic) || base.offset > offset || offset - base.offset >= bl->nv_size) continue;
        const u32 from = out->count;
        if (!vbase_vtable(s, found, bl, offset - base.offset, out, depth + 1)) return false;
        keep_slots_of_one_way(s, found, bl, offset - base.offset, out, from, depth);
        return true;
    }
    // The base the table is in: the one that has a table that far into it.
    u32 start = out->count;
    bool placed = false;
    for (u32 i = 0; i + layout.vbase_count < layout.base_count && !placed; ++i) {
        const BasePlace base = s->bases.data[layout.first_base + i];
        if (base.offset > offset) continue;
        const RecordLayout* bl = layout_of_base(s, base);
        // (Not in the base's virtual bases: those are elsewhere in this object.)
        if (bl == nullptr || !(bl->flags & kLayoutPolymorphic) || offset - base.offset >= (bl->vbase_count != 0 ? bl->nv_size : bl->size)) continue;
        u32 before = out->count;
        if (kept_vtable_at(s, base.decl, base.inst, offset - base.offset, out, depth + 1)) {
            placed = true;
        } else {
            out->count = before;
        }
    }
    if (!placed) return false;
    // The class's own overriders in place of what they override; its destructor in place of
    // the base's, whether it declares one or not.
    u32 def = layout.decl;
    u32 env = layout.inst;
    (void)p;
    return apply_overriders(s, def, env, out, start);
}

bool sema_vtable_at(Sema* s, u32 class_decl, u32 inst, u64 offset, Array<VSlot>* out) { return kept_vtable_at(s, class_decl, inst, offset, out, 0); }

bool sema_vtable_place(Sema* s, u32 fn, u32 inst, u64* offset, u32* index) {
    const Parser* p = s->p;
    u32 cls = p->decls.data[fn].parent;
    if (cls == 0 || p->decls.data[cls].kind != DeclKind::Class) return false;
    u64 place_key = (u64{inst} << 32) | fn;
    if (const u64* known = s->vtable_places.find(place_key)) {
        *offset = *known >> 21;
        *index = static_cast<u32>((*known >> 1) & 0xFFFFF);
        return true;
    }
    Temp temp = temp_begin(&s->scratch);
    Array<VTableAt> tables = {};
    tables.init(&s->scratch);
    bool found = false;
    if (vtables_of(s, cls, inst, &tables)) {
        bool destructor = p->decls.data[fn].name == kNameDestructor;
        for (u32 t = 0; t < tables.count && !found; ++t) {
            Array<VSlot> slots = {};
            slots.init(&s->scratch);
            if (!sema_vtable_at(s, cls, inst, tables.data[t].offset, &slots)) break;
            for (u32 i = 0; i < slots.count && !found; ++i) {
                const VSlot& slot = slots.data[i];
                bool same = destructor ? slot.kind == kSlotDestructor : slot.kind != kSlotDestructor && !(slot.flags & kSlotShadowed) && slot.decl == fn && slot.inst == inst;
                if (same) {
                    *offset = tables.data[t].offset;
                    *index = i;
                    found = true;
                }
            }
        }
    }
    temp_end(temp);
    if (found && *offset < (u64{1} << 43) && *index < (1u << 20)) s->vtable_places.put(place_key, (*offset << 21) | (u64{*index} << 1) | 1);
    return found;
}

bool sema_class_has_in_vtable(Sema* s, u32 cls, u32 cls_inst, u32 fn, u32 inst) {
    Temp temp = temp_begin(&s->scratch);
    Array<VTableAt> tables = {};
    tables.init(&s->scratch);
    bool found = false;
    if (sema_vtables(s, cls, cls_inst, &tables)) {
        for (u32 t = 0; t < tables.count && !found; ++t) {
            Array<VSlot> slots = {};
            slots.init(&s->scratch);
            if (!sema_vtable_at(s, cls, cls_inst, tables.data[t].offset, &slots)) break;
            for (u32 i = 0; i < slots.count && !found; ++i) {
                const VSlot& slot = slots.data[i];
                found = slot.kind == kSlotFunction && !(slot.flags & kSlotShadowed) && slot.decl == fn && slot.inst == inst;
            }
        }
    }
    temp_end(temp);
    return found;
}

Str sema_print_vtables(Sema* s, Arena* arena) {
    const Parser* p = s->p;
    u64 start = arena->pos;
    // Every record laid out first; what that writes is dropped.
    sema_print_layouts(s, arena);
    arena->pos = start;
    for (u32 i = 0; i < s->layouts.count; ++i) {
        const RecordLayout layout = s->layouts.data[i];
        if (!(layout.flags & kLayoutPolymorphic) || layout.vbase_count != 0) continue;
        if (decl_is_dependent(s, layout.decl) && layout.inst == 0) continue;
        // One table only: no base but the first has one.
        bool one = true;
        Entity primary = {};
        if (layout.primary_base.decl != 0) {
            Why why = Why::None;
            const RecordLayout* pl = layout_of(s, layout.primary_base.decl, layout.primary_base.inst, &why);
            if (pl != nullptr) primary = Entity{pl->decl, pl->inst};
        }
        for (u32 b = 0; b < layout.base_count && one; ++b) {
            const BasePlace base = s->bases.data[layout.first_base + b];
            const RecordLayout* bl = layout_of_base(s, base);
            if (bl == nullptr) {
                one = false;
            } else if ((bl->flags & kLayoutPolymorphic) && !(base.offset == 0 && bl->decl == primary.decl && bl->inst == primary.inst)) {
                one = false;
            }
        }
        if (!one) continue;
        Temp temp = temp_begin(&s->scratch);
        Array<VSlot> slots = {};
        slots.init(&s->scratch);
        QualType type = type_record(s, tag_key(s, layout.name_decl != 0 ? layout.name_decl : layout.decl), layout.inst);
        u64 line = arena->pos;
        bool ok = vtable_of(s, layout.decl, layout.inst, &slots, 0) && slots.count != 0;
        if (ok) {
            std::memcpy(arena_push(arena, 4, 1), "??_7", 4);
            ok = sema_mangle_class(s, type, arena);
            std::memcpy(arena_push(arena, 3, 1), "6B@", 3);
        }
        for (u32 k = 0; ok && k < slots.count; ++k) {
            const VSlot& slot = slots.data[k];
            *static_cast<char*>(arena_push(arena, 1, 1)) = '\t';
            if (slot.kind == kSlotPure) {
                std::memcpy(arena_push(arena, 9, 1), "_purecall", 9);
            } else if (slot.kind == kSlotDestructor) {
                // The destructor "delete" calls: "??_G", the class, and how a public virtual
                // member function that takes an unsigned int and returns a pointer is written.
                u32 declared = 0;
                for (u32 c = p->decls.data[slot.decl].first_child; c != 0; c = p->decls.data[c].next) {
                    if (p->decls.data[c].kind == DeclKind::Function && p->decls.data[c].name == kNameDestructor) declared = c;
                }
                u8 access = declared != 0 ? p->decls.data[declared].reserved & kDeclAccessMask : kDeclPublic;
                std::memcpy(arena_push(arena, 4, 1), "??_G", 4);
                // (The class as its layout names it: a specialization by its template.)
                Why slot_why = Why::None;
                const RecordLayout* sl = layout_of(s, slot.decl, slot.inst, &slot_why);
                u32 named = sl != nullptr && sl->name_decl != 0 ? sl->name_decl : slot.decl;
                QualType of = type_record(s, tag_key(s, named), slot.inst);
                if (!sema_mangle_class(s, of, arena)) *static_cast<char*>(arena_push(arena, 1, 1)) = '?';
                *static_cast<char*>(arena_push(arena, 1, 1)) = access == kDeclPrivate ? 'E' : access == kDeclProtected ? 'M' : 'U';
                std::memcpy(arena_push(arena, 10, 1), "EAAPEAXI@Z", 10);
            } else if (!sema_mangle(s, slot.decl, slot.inst, arena)) {
                *static_cast<char*>(arena_push(arena, 1, 1)) = '?';
            }
        }
        temp_end(temp);
        if (ok) {
            *static_cast<char*>(arena_push(arena, 1, 1)) = '\n';
        } else {
            arena->pos = line;
        }
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

}  // namespace uc
