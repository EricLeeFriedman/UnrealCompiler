// C's designated initializers (C11 6.7.9), made into the lists C++ writes.
//
// C lets a list name its elements in any order, ".b = 1, .a = 2", reach inside members,
// ".a.x = 1" or "[2].y = 3", name the same element twice (the last one counts), and, as a GNU
// extension, name a range of elements, "[0 ... 7] = v". The rest of the frontend reads lists as
// C++20 writes them: positional, a designator only naming the member of a union. Before
// anything reads a C translation unit, each list with a designator in it is rewritten into
// that form: fully braced, in member order, `{}` for an element it leaves out (which C
// zero-fills, as `{}` does), and a ".m = value" designator only where it picks a union's member.
//
// The rewrite follows the standard's "current object": a stack of the aggregates being filled,
// each with the element the next value goes to. A designation sets the stack from the top; a
// value that is not a list, for an element that is an aggregate, goes to that aggregate's first
// scalar ("brace elision"), unless it is a value of the aggregate's own type or a string for an
// array of characters.

#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

namespace {

// An aggregate being filled: an array (`bound` ~0u if none was written), a struct or a union.
struct CAgg {
    QualType type;
    u32 node;   // the InitList node it is written into, or 0 for a new one
    u32 count;  // elements: the array's bound, or the record's members
    const RecordLayout* layout;
    bool is_array;
    bool is_union;
};
UC_ASSERT_PLAIN_DATA(CAgg);

// A value given to element `index` of aggregate `agg`: a node, or (agg_value) another CAgg + 1.
struct CSlot {
    u32 agg;
    u32 index;
    u32 node;
    u32 agg_value;
};
UC_ASSERT_PLAIN_DATA(CSlot);

struct CFrame {
    u32 agg;
    u32 index;
    bool filled;  // a union's member has its value
};
UC_ASSERT_PLAIN_DATA(CFrame);

const u32 kMaxCFrames = 32;

struct CInit {
    Sema* s;
    Env env;
    Array<CAgg> aggs;
    Array<CSlot> slots;
    CFrame stack[kMaxCFrames];  // plain-data-ok: the current object's path, at most 32 deep
    u32 depth;
};
UC_ASSERT_PLAIN_DATA(CInit);

bool is_char_array(Sema* s, QualType type) {
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Array) return false;
    const Type e = canonical_type(s, c.a);
    return e.kind == TypeKind::Builtin && builtin_is_integer(e.builtin) && builtin_size(e.builtin) <= 4 && e.builtin != Builtin::Bool;
}

bool is_aggregate(Sema* s, QualType type) {
    TypeKind kind = canonical_type(s, type).kind;
    return kind == TypeKind::Array || kind == TypeKind::Record;
}

// The type of member `index` of a record's layout: a field's, or an anonymous member's record.
QualType member_type(Sema* s, const RecordLayout* layout, u32 index) {
    u32 field = s->field_decls.data[layout->first_field + index];
    const Decl& d = s->p->decls.data[field];
    if (d.kind == DeclKind::Class) return type_record(s, tag_key(s, field), layout->inst);
    return decl_type(s, field, layout->inst);
}

// Whether member `index` takes no value from a list: an unnamed bit-field.
bool member_skipped(Sema* s, const RecordLayout* layout, u32 index) {
    u32 field = s->field_decls.data[layout->first_field + index];
    const Decl& d = s->p->decls.data[field];
    return d.kind == DeclKind::Field && d.name == 0;
}

u32 next_member(Sema* s, const CAgg& a, u32 index) {
    if (a.is_array) return index;
    while (index < a.count && member_skipped(s, a.layout, index)) ++index;
    return index;
}

// A new aggregate for `type`, written into `node` (0: a new InitList). ~0u if it is none.
u32 agg_new(CInit* c, QualType type, u32 node) {
    Sema* s = c->s;
    const Type t = canonical_type(s, type);
    CAgg a = {};
    a.type = type;
    a.node = node;
    if (t.kind == TypeKind::Array) {
        a.is_array = true;
        a.count = (t.flags & kTypeIncomplete) ? ~0u : static_cast<u32>(t.b);
    } else if (t.kind == TypeKind::Record) {
        Why why = Why::None;
        a.layout = layout_of(s, t.a, t.d, &why);
        if (a.layout == nullptr) return ~0u;
        a.is_union = (a.layout->flags & kLayoutUnion) != 0;
        a.count = a.layout->field_count;
    } else {
        return ~0u;
    }
    return c->aggs.push(a);
}

QualType element_type(CInit* c, u32 agg, u32 index) {
    const CAgg& a = c->aggs.data[agg];
    if (a.is_array) return canonical_type(c->s, a.type).a;
    return member_type(c->s, a.layout, index);
}

void put(CInit* c, u32 agg, u32 index, u32 node, u32 agg_value) {
    CSlot slot = {};
    slot.agg = agg;
    slot.index = index;
    slot.node = node;
    slot.agg_value = agg_value;
    c->slots.push(slot);
}

// The aggregate that element `index` of `agg` is being filled as, made if it has no value yet.
// ~0u if a value that is not a list was given to it already, or it is no aggregate.
u32 child_of(CInit* c, u32 agg, u32 index) {
    for (u32 i = c->slots.count; i-- > 0;) {
        const CSlot& slot = c->slots.data[i];
        if (slot.agg != agg || slot.index != index) continue;
        return slot.agg_value != 0 ? slot.agg_value - 1 : ~0u;
    }
    u32 made = agg_new(c, element_type(c, agg, index), 0);
    if (made != ~0u) put(c, agg, index, 0, made + 1);
    return made;
}

bool push_frame(CInit* c, u32 agg) {
    if (c->depth >= kMaxCFrames) return false;
    CFrame f = {};
    f.agg = agg;
    f.index = next_member(c->s, c->aggs.data[agg], 0);
    c->stack[c->depth++] = f;
    return true;
}

bool exhausted(CInit* c, const CFrame& f) {
    const CAgg& a = c->aggs.data[f.agg];
    if (a.is_union) return f.filled || f.index >= a.count;
    return f.index >= a.count;
}

void advance(CInit* c, CFrame* f) {
    if (c->aggs.data[f->agg].is_union) {
        f->filled = true;
        return;
    }
    f->index = next_member(c->s, c->aggs.data[f->agg], f->index + 1);
}

u32 unparen(const Parser* p, u32 node) {
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren && p->nodes.data[node].first != 0) node = p->nodes.data[node].first;
    return node;
}

bool fill_list(CInit* c, u32 agg, u32 list);

// "(T){...}" (in parentheses or not) of an aggregate of `type`: its list, which initializes an
// object of T as well as the literal does, and in static storage keeps it a constant ("x =
// ((T){.a = 1})" is GNU's way to write an initializer as an expression). Else 0.
u32 literal_list(Sema* s, u32 value, QualType type, Env env) {
    const Parser* p = s->p;
    u32 literal = unparen(p, value);
    const Node n = p->nodes.data[literal];
    if (n.kind != NodeKind::CompoundLiteral || n.first == 0 || n.last == 0 || n.first == n.last) return 0;
    if (p->nodes.data[n.last].kind != NodeKind::InitList || p->nodes.data[n.first].kind != NodeKind::Type) return 0;
    if (type == 0 || is_unresolved(s, type) || !is_aggregate(s, type)) return 0;
    const Node t = p->nodes.data[n.first];
    QualType of = read_type_id(s, t.tok, t.extra, env);
    if (of == 0 || is_unresolved(s, of)) return 0;
    const Type oc = canonical_type(s, of);
    // ("(int[]){1, 2}" has the bound its list gives it, which is the array's: clang takes no other.)
    if (oc.kind == TypeKind::Array && (oc.flags & kTypeIncomplete))
        return canonical_type(s, type).kind == TypeKind::Array && canonical(s, oc.a) == canonical(s, canonical_type(s, type).a) ? n.last : 0;
    if (oc.flags & kTypeIncomplete) return 0;
    return (canonical(s, of) & ~kQualMask) == (canonical(s, type) & ~kQualMask) ? n.last : 0;
}

// Whether an object of `type` takes one value: a number or a pointer, not a vector or a complex number.
bool takes_one_value(Sema* s, QualType type) {
    const TypeKind kind = canonical_type(s, type).kind;
    return kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer;
}

// A number's list in C, "int a = {1, 2};": the values after the first are left out.
void keep_first(Sema* s, u32 list, QualType type) {
    Parser* p = s->p;
    Node* n = &p->nodes.data[list];
    if (!p->lang_c || n->first == n->last || !takes_one_value(s, type)) return;
    p->nodes.data[n->first].next = 0;
    n->last = n->first;
}

// Gives `value` to the current object: the element the top of the stack is at, or, past the end
// of an aggregate, the element after it in the one around it.
bool assign(CInit* c, u32 value) {
    Sema* s = c->s;
    const Parser* p = s->p;
    for (;;) {
        if (c->depth == 0) return false;
        CFrame* top = &c->stack[c->depth - 1];
        if (exhausted(c, *top)) {
            if (c->depth == 1) return s->p->lang_c;  // more values than elements: C leaves them out, with a warning
            --c->depth;
            advance(c, &c->stack[c->depth - 1]);
            continue;
        }
        QualType type = element_type(c, top->agg, top->index);
        if (type == 0 || is_unresolved(s, type)) return false;
        if (u32 list = literal_list(s, value, type, c->env)) value = list;
        NodeKind kind = p->nodes.data[value].kind;
        if (kind == NodeKind::InitList) {
            if (is_aggregate(s, type)) {
                // A list for the element: it alone gives the element's value.
                u32 inner = agg_new(c, type, value);
                if (inner == ~0u) return false;
                put(c, top->agg, top->index, 0, inner + 1);
                CFrame saved[kMaxCFrames];  // plain-data-ok: the stack, put back after the inner list
                u32 saved_depth = c->depth;
                std::memcpy(saved, c->stack, sizeof(CFrame) * saved_depth);
                bool ok = fill_list(c, inner, value);
                std::memcpy(c->stack, saved, sizeof(CFrame) * saved_depth);
                c->depth = saved_depth;
                if (!ok) return false;
            } else {
                keep_first(s, value, type);
                put(c, top->agg, top->index, value, 0);
            }
            advance(c, &c->stack[c->depth - 1]);
            return true;
        }
        bool whole = !is_aggregate(s, type);
        if (!whole) {
            u32 literal = unparen(p, value);
            if (p->nodes.data[literal].kind == NodeKind::String && is_char_array(s, type)) {
                whole = true;
            } else {
                // (A value whose type is not known leaves the list as written.)
                bool invalid = false;
                QualType of = unevaluated_type(s, value, c->env, &invalid);
                if (of == 0 || invalid || is_unresolved(s, of)) return false;
                const Type ot = canonical_type(s, of);
                if (ot.kind == TypeKind::LValueRef || ot.kind == TypeKind::RValueRef) of = ot.a;
                whole = (canonical(s, of) & ~kQualMask) == (canonical(s, type) & ~kQualMask);
            }
        }
        if (whole) {
            put(c, top->agg, top->index, value, 0);
            advance(c, top);
            return true;
        }
        // Brace elision: the value is the first of those of the element's own elements.
        u32 inner = child_of(c, top->agg, top->index);
        // (An aggregate with no elements to give a value to: "struct {int:5;} x[] = {6};" would go
        // on over its array for ever.)
        if (inner == ~0u || !push_frame(c, inner)) return false;
        if (exhausted(c, c->stack[c->depth - 1]) && c->aggs.data[inner].is_array == false) return false;
    }
}

bool index_of(CInit* c, u32 node, u32* out) {
    Value v = {};
    Why why = Why::None;
    if (node == 0 || !eval_node(c->s, node, c->env, &v, &why)) return false;
    if (v.bits > 0xFFFFFFF0u) return false;
    *out = static_cast<u32>(v.bits);
    return true;
}

// The member of record aggregate `agg` called `name`: its index, through the anonymous members
// it is inside, which are made the current object on the way.
bool designate_member(CInit* c, u32 name, u32 tok) {
    Sema* s = c->s;
    const Parser* p = s->p;
    CFrame* top = &c->stack[c->depth - 1];
    const CAgg a = c->aggs.data[top->agg];
    if (a.is_array) return false;
    for (u32 i = 0; i < a.count; ++i) {
        u32 field = s->field_decls.data[a.layout->first_field + i];
        const Decl& d = p->decls.data[field];
        if (d.kind == DeclKind::Field && d.name == name && name != 0) {
            top->index = i;
            top->filled = false;
            return true;
        }
    }
    // (Inside an anonymous struct or union member: "struct { union { int a; }; } x = {.a = 1}".)
    for (u32 i = 0; i < a.count; ++i) {
        u32 field = s->field_decls.data[a.layout->first_field + i];
        if (p->decls.data[field].kind != DeclKind::Class) continue;
        QualType type = member_type(s, a.layout, i);
        const Type t = canonical_type(s, type);
        Why why = Why::None;
        const RecordLayout* inner_layout = t.kind == TypeKind::Record ? layout_of(s, t.a, t.d, &why) : nullptr;
        if (inner_layout == nullptr) continue;
        bool holds = false;
        for (u32 j = 0; j < inner_layout->field_count && !holds; ++j) {
            u32 f = s->field_decls.data[inner_layout->first_field + j];
            holds = p->decls.data[f].kind == DeclKind::Class || (p->decls.data[f].name == name && name != 0);
        }
        if (!holds) continue;
        u32 saved_depth = c->depth;
        top->index = i;
        top->filled = false;
        u32 inner = child_of(c, top->agg, i);
        if (inner != ~0u && push_frame(c, inner) && designate_member(c, name, tok)) return true;
        c->depth = saved_depth;
    }
    return false;
}

// One designator of a chain: sets the top of the stack to the element it names.
bool designate(CInit* c, u32 designator, u32* range_last) {
    Sema* s = c->s;
    const Parser* p = s->p;
    const Node& dn = p->nodes.data[designator];
    const CAgg& a = c->aggs.data[c->stack[c->depth - 1].agg];
    *range_last = ~0u;
    if (tok_at(s, dn.tok).kind == Tok::Identifier) {
        if (a.is_array) return false;
        return designate_member(c, tok_at(s, dn.tok).ident, dn.tok);
    }
    if (!a.is_array) return false;
    u32 index = 0;
    if (!index_of(c, dn.first, &index)) return false;
    if (dn.op == 1) {
        u32 last = 0;
        if (!index_of(c, p->nodes.data[dn.first].next, &last) || last < index) return false;
        *range_last = last;
    }
    if (a.count != ~0u && index >= a.count) return false;
    c->stack[c->depth - 1].index = index;
    return true;
}

u32 copy_tree(Sema* s, u32 node) {
    Parser* p = s->p;
    Node n = p->nodes.data[node];
    n.next = 0;
    n.first = 0;
    n.last = 0;
    u32 made = p->nodes.push(n);
    for (u32 child = p->nodes.data[node].first; child != 0; child = p->nodes.data[child].next) {
        u32 copied = copy_tree(s, child);
        Node* to = &p->nodes.data[made];
        if (to->last != 0) {
            p->nodes.data[to->last].next = copied;
        } else {
            to->first = copied;
        }
        p->nodes.data[made].last = copied;
    }
    return made;
}

// A designated item: ".a.b = value", "[1] = value", "[0 ... 3] = value".
bool fill_designated(CInit* c, u32 root, u32 item) {
    Sema* s = c->s;
    const Parser* p = s->p;
    c->depth = 0;
    if (!push_frame(c, root)) return false;
    u32 designator = item;
    for (;;) {
        u32 range_last = ~0u;
        if (!designate(c, designator, &range_last)) return false;
        u32 value = p->nodes.data[designator].last;
        if (value == 0) return false;
        if (range_last != ~0u) {
            // GNU's range: the value, again, for each element of it.
            if (p->nodes.data[value].kind == NodeKind::Designator) return false;
            u32 depth = c->depth;
            u32 first = c->stack[depth - 1].index;
            for (u32 index = first; index <= range_last; ++index) {
                c->depth = depth;
                c->stack[depth - 1].index = index;
                c->stack[depth - 1].filled = false;
                if (!assign(c, index == first ? value : copy_tree(s, value))) return false;
            }
            return true;
        }
        if (p->nodes.data[value].kind != NodeKind::Designator) return assign(c, value);
        // ".a.b": the element ".a" names becomes the current object.
        CFrame* top = &c->stack[c->depth - 1];
        u32 inner = child_of(c, top->agg, top->index);
        if (inner == ~0u || !push_frame(c, inner)) return false;
        designator = value;
    }
}

bool fill_list(CInit* c, u32 agg, u32 list) {
    const Parser* p = c->s->p;
    c->depth = 0;
    if (!push_frame(c, agg)) return false;
    for (u32 item = p->nodes.data[list].first; item != 0;) {
        u32 next = p->nodes.data[item].next;
        if (p->nodes.data[item].kind == NodeKind::Designator) {
            if (!fill_designated(c, agg, item)) return false;
        } else if (!assign(c, item)) {
            return false;
        }
        item = next;
    }
    return true;
}

void link_child(Parser* p, u32 list, u32 child) {
    p->nodes.data[child].next = 0;
    Node* to = &p->nodes.data[list];
    if (to->last != 0) {
        p->nodes.data[to->last].next = child;
    } else {
        to->first = child;
    }
    p->nodes.data[list].last = child;
}

u32 node_make(Parser* p, NodeKind kind, u32 tok) {
    Node n = {};
    n.kind = kind;
    n.tok = tok;
    return p->nodes.push(n);
}

// Writes aggregate `agg` into its list node: its elements in order, `{}` where none was given.
u32 write_agg(CInit* c, u32 agg, u32 tok) {
    Sema* s = c->s;
    Parser* p = s->p;
    const CAgg a = c->aggs.data[agg];
    u32 list = a.node;
    if (list == 0) {
        list = node_make(p, NodeKind::InitList, tok);
    } else {
        tok = p->nodes.data[list].tok;
    }
    p->nodes.data[list].first = 0;
    p->nodes.data[list].last = 0;
    u32 end = 0;
    for (u32 i = 0; i < c->slots.count; ++i) {
        const CSlot& slot = c->slots.data[i];
        if (slot.agg == agg && slot.index + 1 > end) end = slot.index + 1;
    }
    if (a.is_union) {
        // A union: the last value given, to the member it was given to.
        for (u32 i = c->slots.count; i-- > 0;) {
            const CSlot slot = c->slots.data[i];
            if (slot.agg != agg) continue;
            u32 value = slot.agg_value != 0 ? write_agg(c, slot.agg_value - 1, tok) : slot.node;
            if (slot.index != next_member(s, a, 0)) {
                u32 field = s->field_decls.data[a.layout->first_field + slot.index];
                u32 named = node_make(p, NodeKind::Designator, p->decls.data[field].tok);
                link_child(p, named, value);
                value = named;
            }
            link_child(p, list, value);
            break;
        }
        return list;
    }
    for (u32 index = 0; index < end; ++index) {
        if (!a.is_array && member_skipped(s, a.layout, index)) continue;
        u32 value = 0;
        for (u32 i = c->slots.count; i-- > 0;) {
            const CSlot slot = c->slots.data[i];
            if (slot.agg != agg || slot.index != index) continue;
            value = slot.agg_value != 0 ? write_agg(c, slot.agg_value - 1, tok) : slot.node;
            break;
        }
        if (value == 0) value = node_make(p, NodeKind::InitList, tok);
        link_child(p, list, value);
    }
    return list;
}

// Whether `list` has a designator or a compound literal in it, which rewrite_list takes out.
bool has_designator(const Parser* p, u32 list) {
    for (u32 item = p->nodes.data[list].first; item != 0; item = p->nodes.data[item].next) {
        NodeKind kind = p->nodes.data[unparen(p, item)].kind;
        if (kind == NodeKind::Designator || kind == NodeKind::CompoundLiteral) return true;
        if (kind == NodeKind::InitList && has_designator(p, item)) return true;
    }
    return false;
}

// Whether a C++ list has what is read as C reads it: a chain of designators, GNU's range, or an
// element written after one that comes later ("{ [5] = 1, [2] = 3 }").
bool has_c_designators(CInit* c, u32 list) {
    const Parser* p = c->s->p;
    u32 least = 0;
    for (u32 item = p->nodes.data[list].first; item != 0; item = p->nodes.data[item].next, ++least) {
        const Node& n = p->nodes.data[item];
        if (n.kind == NodeKind::InitList && has_c_designators(c, item)) return true;
        if (n.kind != NodeKind::Designator) continue;
        if (n.op == 1) return true;
        for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
            const NodeKind kind = p->nodes.data[child].kind;
            if (kind == NodeKind::Designator || (kind == NodeKind::InitList && has_c_designators(c, child))) return true;
        }
        u32 index = 0;
        if (n.first != n.last && index_of(c, n.first, &index)) {
            if (index < least) return true;
            least = index;
        }
    }
    return false;
}

// Whether `list`, of an object of `type`, leaves out the braces of an array's elements that
// are aggregates, "struct S a[] = {1, 2, 3, 4};": rewrite_list puts them in, so that the
// array's bound is the count of its elements, not of the values.
bool elides_braces(Sema* s, u32 list, QualType type) {
    const Parser* p = s->p;
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Array || !is_aggregate(s, c.a) || is_char_array(s, c.a)) return false;
    for (u32 item = p->nodes.data[list].first; item != 0; item = p->nodes.data[item].next) {
        NodeKind kind = p->nodes.data[unparen(p, item)].kind;
        if (kind != NodeKind::InitList && kind != NodeKind::String) return true;
    }
    return false;
}

// Whether C's `list`, of an object of `type`, may have more values than there are elements for: rewrite_list leaves them out.
bool has_excess(Sema* s, u32 list, QualType type, u32 depth) {
    const Parser* p = s->p;
    if (depth > 16 || type == 0 || is_unresolved(s, type)) return false;
    const u32 first = p->nodes.data[list].first;
    if (first == p->nodes.data[list].last && (first == 0 || p->nodes.data[first].kind != NodeKind::InitList)) return false;
    if (!is_aggregate(s, type)) return first != p->nodes.data[list].last && takes_one_value(s, type);
    const Temp temp = temp_begin(&s->scratch);
    CInit c = {};
    c.s = s;
    c.aggs.init(&s->scratch, 1);
    const u32 made = agg_new(&c, type, list);
    const CAgg a = made != ~0u ? c.aggs.data[made] : CAgg{};
    bool excess = made != ~0u && a.is_union && first != p->nodes.data[list].last;
    u32 index = made != ~0u ? next_member(s, a, 0) : 0;
    for (u32 item = made != ~0u ? first : 0; item != 0 && !excess; item = p->nodes.data[item].next) {
        excess =
            index >= a.count || (p->nodes.data[item].kind == NodeKind::InitList && has_excess(s, item, element_type(&c, made, index), depth + 1));
        index = next_member(s, a, index + 1);
    }
    temp_end(temp);
    return excess;
}

// Whether rewrite_list has something to do for `list`.
bool needs_rewrite(Sema* s, u32 list, QualType type, Env env) {
    if (!s->p->lang_c) {
        CInit c = {};
        c.s = s;
        c.env = env;
        return has_c_designators(&c, list);
    }
    return has_designator(s->p, list) || elides_braces(s, list, type) || has_excess(s, list, type, 0);
}

// Whether `list`, of a struct or union of `type`, may leave out the braces of a member that is an aggregate, or of one in it.
bool elides_member_braces(Sema* s, u32 list, QualType type) {
    const Parser* p = s->p;
    const u32 only = p->nodes.data[list].first;
    if (only == 0 || type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return false;
    for (u32 item = only; item != 0; item = p->nodes.data[item].next) {
        const Node& n = p->nodes.data[unparen(p, item)];
        if (n.kind != NodeKind::InitList || n.first != 0) return true;
    }
    return false;
}

// Rewrites `list`, the initializer of an object of `type`, if it has designators. (`constant`: one of static storage that the
// emitter reads as it is written, with all its braces.)
void rewrite_list(Sema* s, u32 list, QualType type, Env env, bool constant) {
    Parser* p = s->p;
    if (list == 0 || p->nodes.data[list].kind != NodeKind::InitList ||
        !(needs_rewrite(s, list, type, env) || (constant && elides_member_braces(s, list, type))))
        return;
    if (type == 0 || is_unresolved(s, type) || !is_aggregate(s, type)) return;
    CInit c = {};
    c.s = s;
    c.env = env;
    c.aggs.init(&s->scratch, 16);
    c.slots.init(&s->scratch, 64);
    u32 root = agg_new(&c, type, list);
    if (root == ~0u || !fill_list(&c, root, list)) return;  // left as written: the emitter says why
    write_agg(&c, root, p->nodes.data[list].tok);
}

void rewrite_literals(Sema* s, u32 node, Env env, bool constant, u32 depth) {
    Parser* p = s->p;
    if (depth > 512) return;
    const Node n = p->nodes.data[node];
    if (n.kind == NodeKind::CompoundLiteral && n.first != 0 && n.last != 0 && n.first != n.last && p->nodes.data[n.last].kind == NodeKind::InitList &&
        p->nodes.data[n.first].kind == NodeKind::Type) {
        const Node t = p->nodes.data[n.first];
        rewrite_list(s, n.last, read_type_id(s, t.tok, t.extra, env), env, constant);
    }
    for (u32 child = p->nodes.data[node].first; child != 0; child = p->nodes.data[child].next) rewrite_literals(s, child, env, constant, depth + 1);
}

}  // namespace

void c_designated_inits(Sema* s) {
    Parser* p = s->p;
    u32 decl_count = p->decls.count;
    for (u32 decl = 1; decl < decl_count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Var || d.init == 0) continue;
        if (p->lang_c && p->nodes.data[d.init].kind == NodeKind::Paren && p->nodes.data[unparen(p, d.init)].kind == NodeKind::String) {
            // (GNU C's "char a[] = ("abc");": the string itself.)
            const QualType of = decl_type_fresh(s, decl, 0);
            if (of != 0 && !is_unresolved(s, of) && canonical_type(s, of).kind == TypeKind::Array) p->decls.data[decl].init = unparen(p, d.init);
        }
        NodeKind kind = p->nodes.data[unparen(p, p->decls.data[decl].init)].kind;
        if (kind != NodeKind::InitList && kind != NodeKind::CompoundLiteral) continue;
        QualType type = decl_type_fresh(s, decl, 0);
        if (p->lang_c) {
            if (u32 list = literal_list(s, d.init, type, Env{0, decl})) p->decls.data[decl].init = list;
        }
        if (p->lang_c && kind == NodeKind::InitList && type != 0 && !is_unresolved(s, type)) keep_first(s, p->decls.data[decl].init, type);
        if (p->nodes.data[p->decls.data[decl].init].kind != NodeKind::InitList || !needs_rewrite(s, p->decls.data[decl].init, type, Env{0, decl})) continue;
        rewrite_list(s, p->decls.data[decl].init, type, Env{0, decl}, false);
    }
    // "(T){...}": the type is written in the node before the list. Each is read where it is
    // written: in the body of a function or the initializer of a variable.
    if (!p->lang_c) return;
    for (u32 decl = 1; decl < decl_count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if ((d.kind != DeclKind::Var && d.kind != DeclKind::Function) || d.init == 0) continue;
        rewrite_literals(s, d.init, Env{0, decl}, d.kind == DeclKind::Var && !(d.flags & kDeclLocal), 0);
    }
}

}  // namespace uc
