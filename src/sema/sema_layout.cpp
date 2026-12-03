// Record layout, Microsoft ABI.
//
// Follows clang's MicrosoftRecordLayoutBuilder (clang/lib/AST/RecordLayoutBuilder.cpp), which
// matches cl.exe: bases with a vfptr are laid out first, the vfptr and vbptr are injected after
// the fields and push everything after them back, #pragma pack and /Zp cap field alignment,
// __declspec(align) sets a required alignment that pack cannot lower, and an empty class has
// size 1 but contributes no size as a base.
#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

namespace {

struct BaseSpec {
    u32 decl;  // the base's definition
    bool is_virtual;
};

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
};

struct Facts {
    BaseSpec bases[64];
    u32 base_count;
    bool polymorphic;
    bool new_slot;       // a virtual function that overrides nothing
    bool user_ctor_dtor;
};

bool fail(Why* out, Why why) {
    *out = why;
    return false;
}

// ---- bases ----------------------------------------------------------------------------------

// The direct bases of class definition `def`, read from its base clause.
bool read_bases(Sema* s, u32 def, BaseSpec* out, u32 cap, u32* count, Why* why) {
    *count = 0;
    const DeclSyntax* sx = syntax_or_null(s, def);
    if (sx == nullptr || sx->spec_end == 0) return fail(why, Why::Syntax);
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
    while (t < end) {
        bool is_virtual = false;
        for (;;) {
            Kw k = kw_at(s, t);
            if (k == Kw::virtual_) {
                is_virtual = true;
                ++t;
            } else if (k == Kw::public_ || k == Kw::protected_ || k == Kw::private_) {
                ++t;
            } else if (tok_is(s, t, Tok::LSquare) || k == Kw::declspec || k == Kw::attribute) {
                t = skip_attribute(s, t, end);
            } else {
                break;
            }
        }
        QualType type = read_type_name_at(s, &t, end);
        if (t < end && tok_is(s, t, Tok::Ellipsis)) return fail(why, Why::Dependent);
        if (is_unresolved(s, type)) return fail(why, unresolved_why(s, type));
        const Type& c = canonical_type(s, type);
        if (c.kind != TypeKind::Record) return fail(why, Why::Syntax);
        u32 base_def = tag_definition(s, c.a);
        if (base_def == 0) return fail(why, Why::Incomplete);
        if (*count >= cap) return fail(why, Why::Syntax);
        out[(*count)++] = BaseSpec{base_def, is_virtual};
        if (t < end && tok_is(s, t, Tok::Comma)) {
            ++t;
            continue;
        }
        break;
    }
    return true;
}

// ---- virtual functions ----------------------------------------------------------------------

bool same_signature(Sema* s, u32 a, u32 b, bool* unknown) {
    QualType ta = sema_decl_type(s, a);
    QualType tb = sema_decl_type(s, b);
    if (ta == 0 || tb == 0) {
        *unknown = true;
        return false;
    }
    const Type& fa = canonical_type(s, ta);
    const Type& fb = canonical_type(s, tb);
    if (fa.kind != TypeKind::Function || fb.kind != TypeKind::Function) {
        if (fa.kind == TypeKind::Unresolved || fb.kind == TypeKind::Unresolved) *unknown = true;
        return false;
    }
    u16 mask = kTypeVariadic | kTypeConst | kTypeVolatile | kTypeRefLValue | kTypeRefRValue;
    if ((fa.flags & mask) != (fb.flags & mask) || fa.c != fb.c) return false;
    for (u32 i = 0; i < fa.c; ++i) {
        QualType pa = s->type_lists.data[fa.b + i];
        QualType pb = s->type_lists.data[fb.b + i];
        if (pa == pb) continue;
        if (!is_unresolved(s, pa) || !is_unresolved(s, pb)) return false;
        if (!same_type_as_written(s, pa, pb, 0)) {
            // Two spellings of types not instantiated yet may still be the same type.
            *unknown = true;
            return false;
        }
    }
    // A conversion function converts to its return type, which is part of its name.
    if (s->p->decls.data[a].name == kNameConversion && fa.a != fb.a && !same_type_as_written(s, fa.a, fb.a, 0)) return false;
    return true;
}

u8 method_facts(Sema* s, u32 fn, bool* unknown);

// Adds to `out` the methods of the bases of `cls` that `fn` overrides: on each path up, the
// first class that declares a matching virtual function.
void find_overridden(Sema* s, u32 cls, u32 fn, Array<u32>* out, bool* unknown, u32 depth) {
    if (depth > 64) return;
    BaseSpec bases[64];  // plain-data-ok: read_bases fills `count`
    u32 count = 0;
    Why why = Why::None;
    if (!read_bases(s, cls, bases, 64, &count, &why)) {
        *unknown = true;
        return;
    }
    const Parser* p = s->p;
    u32 name = p->decls.data[fn].name;
    for (u32 i = 0; i < count; ++i) {
        u32 base = bases[i].decl;
        bool found = false;
        for (u32 m = p->decls.data[base].first_child; m != 0; m = p->decls.data[m].next) {
            const Decl& md = p->decls.data[m];
            if (md.kind != DeclKind::Function || md.name != name || (md.flags & kDeclFriend)) continue;
            if (name == kNameDestructor || same_signature(s, fn, m, unknown)) {
                if (method_facts(s, m, unknown) & kFactVirtual) {
                    out->push(m);
                    found = true;
                }
            }
        }
        if (!found) {
            if (name == kNameDestructor) {
                // An implicit destructor is virtual if a base's is.
                bool declared = false;
                for (u32 m = p->decls.data[base].first_child; m != 0; m = p->decls.data[m].next) {
                    if (p->decls.data[m].kind == DeclKind::Function && p->decls.data[m].name == kNameDestructor) declared = true;
                }
                if (declared) continue;
            }
            find_overridden(s, base, fn, out, unknown, depth + 1);
        }
    }
}

u8 method_facts(Sema* s, u32 fn, bool* unknown) {
    DeclInfo* info = info_of(s, fn);
    if (info->state & kInfoVirtualDone) return info->facts & (kFactVirtual | kFactOverrides);
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    u8 facts = 0;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    u32 extra = sx != nullptr ? sx->extra : 0;
    bool is_method = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::Class && !(d.flags & kDeclFriend);
    if (is_method && ((extra & kSyntaxOverride) || ((extra & kSyntaxFinal) && !(extra & kSyntaxVirtual)))) {
        // "override", or "final" without "virtual": it overrides something, or the program is wrong.
        facts = kFactVirtual | kFactOverrides;
    } else if (is_method && !(extra & kSyntaxStatic) && d.name != kNameConstructor) {
        if (extra & kSyntaxVirtual) facts |= kFactVirtual;
        Temp temp = temp_begin(&s->scratch);
        Array<u32> overridden = {};
        overridden.init(&s->scratch);
        bool unsure = false;
        find_overridden(s, d.parent, fn, &overridden, &unsure, 0);
        if (overridden.count != 0) facts |= kFactVirtual | kFactOverrides;
        temp_end(temp);
        if (unsure) *unknown = true;
    }
    info = info_of(s, fn);
    info->facts = static_cast<u8>(info->facts | facts);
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

// The alignment a field's type requires (a typedef or class with an alignment attribute), or 0.
u32 required_by_type(Sema* s, QualType t) {
    for (u32 steps = 0; t != 0 && steps < 64; ++steps) {
        const Type& ty = type_of(s, t);
        switch (ty.kind) {
            case TypeKind::Typedef: {
                // An alignment attribute on a typedef sets the alignment, lower or higher.
                u32 own = info_of(s, ty.a)->align;
                if (own != 0) return own;
                t = ty.b;
                break;
            }
            case TypeKind::Written: t = ty.a; break;
            case TypeKind::Array: t = ty.a; break;
            case TypeKind::Record: {
                u32 def = tag_definition(s, ty.a);
                if (def == 0) return 0;
                Why why = Why::None;
                const RecordLayout* layout = sema_layout(s, def, &why);
                // AlignedAttr on the class: its declared alignment.
                if (layout != nullptr && info_of(s, def)->align != 0) return layout->align;
                return 0;
            }
            default: return 0;
        }
    }
    return 0;
}

const RecordLayout* record_of(Sema* s, QualType t, Why* why) {
    const Type* c = &canonical_type(s, t);
    while (c->kind == TypeKind::Array) c = &canonical_type(s, c->a);
    if (c->kind != TypeKind::Record) return nullptr;
    return sema_layout(s, c->a, why);
}

bool is_bitfield(const Sema* s, u32 field) {
    const Decl& d = s->p->decls.data[field];
    const DeclSyntax* sx = syntax_or_null(s, field);
    return d.kind == DeclKind::Field && sx != nullptr && sx->extra != 0;
}

struct Builder {
    Sema* s;
    u32 def;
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
    u32 primary_base;
    u32 shared_vbptr_base;
    u32 remaining_bits;
    bool is_union;
    bool last_nonzero_bitfield;
    bool has_own_vfptr;
    bool has_vbptr;
    bool ends_zero;
    bool leads_zero;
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

void place_base(Builder* b, u32 decl, const RecordLayout* layout, const RecordLayout** previous) {
    if (*previous != nullptr && ((*previous)->flags & kLayoutEndsWithZeroSized) && (layout->flags & kLayoutLeadsWithZeroSized)) ++b->size;
    Element e = base_element(b, layout);
    u64 offset = b->size = align_to(b->size, e.align);
    b->places[b->place_count++] = BasePlace{decl, static_cast<u32>(offset), 0, 0, 0};
    b->size += layout->nv_size;
    b->data_size = b->size;
    *previous = layout;
}

u64 base_offset(const Builder* b, u32 decl) {
    for (u32 i = 0; i < b->place_count; ++i) {
        if (b->places[i].decl == decl && !b->places[i].is_virtual) return b->places[i].offset;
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

// Whether a virtual base (or one of its non-virtual bases) is among `marked`.
bool requires_vtordisp(Sema* s, u32 base, const Array<u32>& marked, u32 depth) {
    for (u32 m : marked) {
        if (m == base) return true;
    }
    if (depth > 64) return false;
    BaseSpec bases[64];  // plain-data-ok: read_bases fills `count`
    u32 count = 0;
    Why why = Why::None;
    if (!read_bases(s, base, bases, 64, &count, &why)) return false;
    for (u32 i = 0; i < count; ++i) {
        if (!bases[i].is_virtual && requires_vtordisp(s, bases[i].decl, marked, depth + 1)) return true;
    }
    return false;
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

// Inside an explicit specialization of a class template: clang names it with the template's
// arguments, which this stage does not print.
bool in_specialization(const Sema* s, u32 decl) {
    const Parser* p = s->p;
    for (u32 sc = p->decls.data[decl].scope; sc > 1; sc = p->scopes.data[sc].parent) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind == ScopeKind::Class && (p->decls.data[scope.owner].flags & kDeclSpecialization)) return true;
    }
    return false;
}

bool build(Sema* s, u32 def, RecordLayout* out, Why* why) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[def];
    if (decl_is_dependent(s, def)) return fail(why, (d.flags & kDeclTemplated) ? Why::Template : Why::Dependent);
    if ((d.flags & kDeclSpecialization) || in_specialization(s, def)) return fail(why, Why::Template);
    const DeclSyntax* sx = syntax_or_null(s, def);
    if (sx == nullptr || sx->spec_end == 0) return fail(why, Why::Syntax);

    Temp temp = temp_begin(&s->scratch);
    bool ok = true;
    Facts* facts = push_struct_zero<Facts>(&s->scratch);
    // ---- what the class is made of ----
    if (!read_bases(s, def, facts->bases, 64, &facts->base_count, why)) ok = false;
    const RecordLayout* base_layouts[64] = {};
    for (u32 i = 0; ok && i < facts->base_count; ++i) {
        base_layouts[i] = sema_layout(s, facts->bases[i].decl, why);
        if (base_layouts[i] == nullptr) ok = false;
        if (ok && (base_layouts[i]->flags & kLayoutPolymorphic)) facts->polymorphic = true;
    }
    Array<FieldInfo> fields = {};
    fields.init(&s->scratch);
    bool unknown_override = false;
    for (u32 c = d.first_child; ok && c != 0; c = p->decls.data[c].next) {
        const Decl& member = p->decls.data[c];
        if (member.kind == DeclKind::Field || (member.kind == DeclKind::Class && member.reserved == kClassAnonymousMember)) {
            FieldInfo f = {};
            f.decl = c;
            f.type = member.kind == DeclKind::Field ? sema_decl_type(s, c) : type_record(s, tag_key(s, c));
            if (f.type == 0) {
                ok = fail(why, Why::Syntax);
                break;
            }
            if (is_unresolved(s, f.type)) {
                ok = fail(why, unresolved_why(s, f.type));
                break;
            }
            if (member.kind == DeclKind::Field && (info_of(s, c)->facts & kFactNoUniqueAddress)) {
                ok = fail(why, Why::NoUniqueAddress);
                break;
            }
            if (!sema_size_align(s, f.type, &f.size, &f.align, why)) {
                ok = false;
                break;
            }
            if (member.kind == DeclKind::Field) f.own_align = info_of(s, c)->align;
            f.type_required = required_by_type(s, f.type);
            f.record = record_of(s, f.type, why);
            f.is_bitfield = member.kind == DeclKind::Field && is_bitfield(s, c);
            if (f.is_bitfield) {
                Value v = {};
                if (!eval_node(s, syntax_or_null(s, c)->extra, &v)) {
                    ok = fail(why, Why::Constant);
                    break;
                }
                f.width = static_cast<u32>(v.bits);
            }
            fields.push(f);
        } else if (member.kind == DeclKind::Function && !(member.flags & kDeclFriend)) {
            if (member.name == kNameConstructor || member.name == kNameDestructor) facts->user_ctor_dtor = true;
            u8 m = method_facts(s, c, &unknown_override);
            if (m & kFactVirtual) facts->polymorphic = true;
            if ((m & kFactVirtual) && !(m & kFactOverrides)) facts->new_slot = true;
        } else if (member.kind == DeclKind::FunctionTemplate && (member.name == kNameConstructor || member.name == kNameDestructor)) {
            facts->user_ctor_dtor = true;
        }
    }
    if (ok && unknown_override) ok = fail(why, Why::Override);
    if (!ok) {
        temp_end(temp);
        return false;
    }

    // ---- the virtual bases, in clang's order ----
    Array<u32> vbases = {};
    vbases.init(&s->scratch);
    for (u32 i = 0; i < facts->base_count; ++i) {
        const RecordLayout* bl = base_layouts[i];
        for (u32 v = 0; v < bl->vbase_count; ++v) {
            u32 vb = s->bases.data[bl->first_base + bl->base_count - bl->vbase_count + v].decl;
            bool seen = false;
            for (u32 x : vbases) seen = seen || x == vb;
            if (!seen) vbases.push(vb);
        }
        if (facts->bases[i].is_virtual) {
            bool seen = false;
            for (u32 x : vbases) seen = seen || x == facts->bases[i].decl;
            if (!seen) vbases.push(facts->bases[i].decl);
        }
    }

    // ---- MicrosoftRecordLayoutBuilder::cxxLayout ----
    Builder b = {};
    b.s = s;
    b.def = def;
    b.is_union = (d.flags & kDeclUnion) != 0;
    b.alignment = 1;
    b.required_align = 1;  // 64-bit: always aligned after the virtual bases
    b.max_field_align = s->options.default_pack;
    u32 pack = pack_at(s, sx->spec_first);
    if (pack != 0 && pack <= 8) b.max_field_align = pack;
    b.pointer_size = 8;
    b.pointer_align = b.max_field_align != 0 ? min_of<u64>(8, b.max_field_align) : 8;
    b.field_offsets = push_array_zero<u64>(&s->scratch, fields.count + 1);
    b.field_count = fields.count;
    b.places = push_array_zero<BasePlace>(&s->scratch, facts->base_count + vbases.count + 1);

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
        if (b.shared_vbptr_base == 0 && (bl->flags & kLayoutVbptr)) {
            b.shared_vbptr_base = facts->bases[i].decl;
            b.has_vbptr = true;
        }
        bool extendable = (bl->flags & kLayoutOwnVfptr) || bl->primary_base != 0;
        if (!extendable) continue;
        if (b.primary_base == 0) {
            b.primary_base = facts->bases[i].decl;
            b.leads_zero = (bl->flags & kLayoutLeadsWithZeroSized) != 0;
        }
        place_base(&b, facts->bases[i].decl, bl, &previous);
    }
    if (facts->polymorphic) {
        if (!polymorphic_base) {
            b.has_own_vfptr = true;
        } else if (b.primary_base == 0 && facts->new_slot) {
            b.has_own_vfptr = true;
        }
    }
    bool check_leading = b.primary_base == 0;
    for (u32 i = 0; i < facts->base_count; ++i) {
        if (facts->bases[i].is_virtual) continue;
        const RecordLayout* bl = base_layouts[i];
        bool extendable = (bl->flags & kLayoutOwnVfptr) || bl->primary_base != 0;
        if (extendable) {
            b.vbptr_offset = base_offset(&b, facts->bases[i].decl) + bl->nv_size;
            continue;
        }
        if (check_leading) {
            check_leading = false;
            b.leads_zero = (bl->flags & kLayoutLeadsWithZeroSized) != 0;
        }
        place_base(&b, facts->bases[i].decl, bl, &previous);
        b.vbptr_offset = base_offset(&b, facts->bases[i].decl) + bl->nv_size;
    }
    if (!b.has_vbptr) {
        b.vbptr_offset = ~0ull;
    } else if (b.shared_vbptr_base != 0) {
        Why w = Why::None;
        const RecordLayout* shared = sema_layout(s, b.shared_vbptr_base, &w);
        b.vbptr_offset = base_offset(&b, b.shared_vbptr_base) + shared->vbptr_offset;
    }

    // layoutFields
    for (u32 i = 0; i < fields.count; ++i) layout_field(&b, fields.data[i], i);

    // injectVBPtr
    if (b.has_vbptr && b.shared_vbptr_base == 0) {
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
    if (b.has_own_vfptr || (b.has_vbptr && b.shared_vbptr_base == 0)) b.alignment = max_of(b.alignment, b.pointer_align);
    u64 rounding = b.alignment;
    if (b.max_field_align != 0) rounding = min_of(rounding, b.max_field_align);
    b.size = align_to(b.size, rounding);
    b.nv_size = b.size;
    u32 own_align = read_align_attributes(s, sx->spec_first, sx->spec_end, nullptr);
    own_align = max_of(own_align, read_align_attributes(s, leading_attributes(s, sx->spec_first), sx->spec_first, nullptr));
    info_of(s, def)->align = own_align;
    b.required_align = max_of<u64>(b.required_align, own_align);

    // layoutVirtualBases
    u32 nv_places = b.place_count;
    if (b.has_vbptr) {
        u64 vtordisp_size = 4;
        u64 vtordisp_align = vtordisp_size;
        if (b.max_field_align != 0) vtordisp_align = min_of(vtordisp_align, b.max_field_align);
        for (u32 vb : vbases) {
            Why w = Why::None;
            const RecordLayout* bl = sema_layout(s, vb, &w);
            b.required_align = max_of<u64>(b.required_align, bl->required_align);
        }
        vtordisp_align = max_of(vtordisp_align, b.required_align);
        // computeVtorDispSet
        Array<u32> with_vtordisp = {};
        with_vtordisp.init(&s->scratch);
        for (u32 i = 0; i < facts->base_count; ++i) {
            const RecordLayout* bl = base_layouts[i];
            for (u32 v = 0; v < bl->vbase_count; ++v) {
                const BasePlace& place = s->bases.data[bl->first_base + bl->base_count - bl->vbase_count + v];
                if (place.vtordisp) with_vtordisp.push(place.decl);
            }
        }
        if (facts->user_ctor_dtor) {
            Array<u32> marked = {};
            marked.init(&s->scratch);
            Array<u32> work = {};
            work.init(&s->scratch);
            for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
                const Decl& member = p->decls.data[c];
                if (member.kind != DeclKind::Function || (member.flags & kDeclFriend) || member.name == kNameDestructor) continue;
                const DeclSyntax* msx = syntax_or_null(s, c);
                if (msx != nullptr && (msx->extra & kSyntaxPure)) continue;
                bool unknown = false;
                if (method_facts(s, c, &unknown) & kFactVirtual) work.push(c);
            }
            for (u32 guard = 0; work.count != 0 && guard < 100000; ++guard) {
                u32 md = work.pop();
                Array<u32> overridden = {};
                overridden.init(&s->scratch);
                bool unknown = false;
                u32 parent = p->decls.data[md].parent;
                find_overridden(s, parent, md, &overridden, &unknown, 0);
                if (overridden.count == 0) {
                    marked.push(parent);
                } else {
                    for (u32 o : overridden) work.push(o);
                }
            }
            for (u32 vb : vbases) {
                bool already = false;
                for (u32 x : with_vtordisp) already = already || x == vb;
                if (!already && requires_vtordisp(s, vb, marked, 0)) with_vtordisp.push(vb);
            }
        }
        const RecordLayout* prev = nullptr;
        for (u32 vb : vbases) {
            Why w = Why::None;
            const RecordLayout* bl = sema_layout(s, vb, &w);
            bool vtordisp = false;
            for (u32 x : with_vtordisp) vtordisp = vtordisp || x == vb;
            if ((prev != nullptr && (prev->flags & kLayoutEndsWithZeroSized) && (bl->flags & kLayoutLeadsWithZeroSized)) || vtordisp) {
                b.size = align_to(b.size, vtordisp_align) + vtordisp_size;
                b.alignment = max_of(vtordisp_align, b.alignment);
            }
            Element e = base_element(&b, bl);
            u64 offset = align_to(b.size, e.align);
            b.places[b.place_count++] = BasePlace{vb, static_cast<u32>(offset), 1, static_cast<u8>(vtordisp ? 1 : 0), 0};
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
        b.ends_zero = true;
        b.leads_zero = true;
        b.size = b.required_align >= 1 ? b.alignment : 1;
    }

    // ---- results ----
    bool empty = !facts->polymorphic && vbases.count == 0;
    for (u32 i = 0; empty && i < fields.count; ++i) {
        if (!(fields.data[i].is_bitfield && fields.data[i].width == 0)) empty = false;
    }
    for (u32 i = 0; empty && i < facts->base_count; ++i) {
        if (!(base_layouts[i]->flags & kLayoutEmpty)) empty = false;
    }
    *out = {};
    out->decl = def;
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
            if (b.places[j].decl == facts->bases[i].decl) {
                s->bases.push(b.places[j]);
                break;
            }
        }
    }
    for (u32 j = nv_places; j < b.place_count; ++j) s->bases.push(b.places[j]);
    out->base_count = s->bases.count - out->first_base;
    out->vbase_count = b.place_count - nv_places;
    temp_end(temp);
    return true;
}

}  // namespace

const RecordLayout* sema_layout(Sema* s, u32 class_decl, Why* why) {
    u32 def = tag_definition(s, class_decl);
    if (def == 0) {
        *why = Why::Incomplete;
        return nullptr;
    }
    DeclInfo* info = info_of(s, def);
    if (info->state & kInfoLayoutDone) {
        *why = info->why;
        return info->layout != 0 ? &s->layouts.data[info->layout - 1] : nullptr;
    }
    if (info->state & kInfoLayoutBusy) {
        *why = Why::Cycle;
        return nullptr;
    }
    info->state |= kInfoLayoutBusy;
    RecordLayout layout = {};
    Why reason = Why::None;
    bool ok = build(s, def, &layout, &reason);
    info = info_of(s, def);
    info->state = static_cast<u8>((info->state & ~kInfoLayoutBusy) | kInfoLayoutDone);
    if (!ok) {
        info->why = reason == Why::None ? Why::Syntax : reason;
        *why = info->why;
        return nullptr;
    }
    info->layout = s->layouts.push(layout) + 1;
    info->why = Why::None;
    return &s->layouts.data[info->layout - 1];
}

}  // namespace uc
