// The types of expressions.
//
// Gives an expression of a function body its type and value category, from the parser's tree:
// literals, names, member access, calls, the built-in operators with their conversions, casts.
// What needs overload resolution is not decided here yet: an operator with an operand of class
// type (but for the operators that are always members), a call that the number of arguments
// does not decide, a function template. Such an expression has no type, and neither has what
// is built from it: an answer is given only where it is known. See docs/frontend.md.
//
// Checked against the types clang's -ast-dump gives (tools/sema/compare_types.py).
#include <cstring>

#include "sema/sema_internal.h"

namespace uc {

Str lambda_function_name(Typer* t, const Node& n, Arena* arena);
Str function_name_of(Typer* t, const Node& n, Arena* arena);

// A declaration's type in an instance; outside every instance, as it is written, which for a
// declaration inside a template is Unresolved only if it depends on the template's parameters.
QualType expr_decl_type(Sema* s, u32 decl, u32 inst) { return inst == 0 ? decl_type_written(s, decl) : decl_type(s, decl, inst); }

QualType std_ordering(Sema* s, Str name);

static QualType declared_type_of_name(Typer* t, const Node& n);

namespace {

Expr unknown() { return Expr{}; }

// Whether the lambda at `node` names a pack (a template parameter pack or a function parameter
// pack) anywhere from its "[" to the end of its body.
static bool names_a_pack(Sema* s, u32 node) {
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (n.last == 0) return false;
    u32 open = p->nodes.data[n.last].tok;
    u32 end = open != 0 && tok_is(s, open, Tok::LBrace) ? skip_group(s, open, p->toks.count) : 0;
    for (u32 tok = n.tok; tok < end; ++tok) {
        u32 ref = p->tok_ref.data[tok];
        if (ref == 0 || !(p->decls.data[ref].flags & kDeclPack)) continue;
        DeclKind kind = p->decls.data[ref].kind;
        if (kind == DeclKind::Param || kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam) return true;
    }
    return false;
}

// Of the lambda at `node`, written where `t` types: inside a lambda with "auto" parameters,
// 1 + the ClosureBind of the types they have there, in Sema::closure_bind_list, which its class
// is typed with wherever it is called (closure_site); 0 elsewhere.
static u32 closure_bind(Typer* t, u32 node) {
    Sema* s = t->s;
    const Parser* p = s->p;
    // (Written in "pattern...", a class for each element: "([&Values]() { ... }(), ...)" names
    // a different element in each.)
    if ((t->auto_count == 0 && t->pack_at == 0) || t->auto_pack != 0) return 0;
    // (Only the parameters of the lambdas it is written in, which come before it: not those of
    // one written after it that names it, "[&Get](auto X) { Get(0); }".)
    u32 count = 0;
    while (count < t->auto_count && p->decls.data[t->auto_params[count]].tok < p->nodes.data[node].tok) ++count;
    // (Only one that names a pack: any other is the same class for every element, and may be
    // written before the pattern, "auto Sep = [&B]() {...}; ((Sep() << V), ...)".)
    u32 pack_at = t->pack_at != 0 && names_a_pack(s, node) ? t->pack_at : 0;
    if (count == 0 && pack_at == 0) return 0;
    ClosureBind bind = {};
    bind.lambda = node;
    bind.inst = t->body_inst;
    bind.count = count;
    bind.variant = count != 0 ? t->auto_variants[count - 1] : 0;
    bind.pack_at = pack_at;
    u64 key = hash_u64((u64{t->body_inst} << 32) | node) ^ bind.variant ^ (u64{pack_at} * 0xD6E8FEB86659FD93ull);
    for (u32 i = 0; i < count; ++i) {
        bind.params[i] = t->auto_params[i];
        bind.types[i] = canonical(s, t->auto_types[i]);
        bind.variants[i] = t->auto_variants[i];
        key = hash_u64(key ^ bind.params[i]) ^ bind.types[i];
    }
    const u32* known = s->closure_binds.find(key);
    if (known != nullptr) return *known;
    s->closure_bind_list.push(bind);
    s->closure_binds.put(key, s->closure_bind_list.count);
    return s->closure_bind_list.count;
}

// What an expression or a call is remembered by: its Node, and the instance its body is typed in.
u64 node_key(const Typer* t, u32 node) {
    u64 key = (u64{t->body_inst} << 32) | node;
    // (In a lambda with "auto" parameters, each call's types likewise.)
    if (t->variant != 0) key = hash_u64(key) ^ t->variant;
    // (Inside "pattern...", each element's typing of a node is kept apart.)
    return t->pack_at == 0 ? key : hash_u64(key) ^ (u64{t->pack_at} * 0x9E3779B97F4A7C15ull);
}

// Notes that a Call (by its node_key) means function `fn` in `inst`. If that is a function in
// a template's instance and its body is here, the body is wanted in that instance.
void want_body(Sema* s, u32 fn, u32 inst);

void note_callee(Sema* s, u64 call, u32 fn, u32 inst) {
    s->callees.put(call, (u64{inst} << 32) | fn);
    want_body(s, fn, inst);
}

// Where validity is judged: a function chosen that is deleted makes the expression ill-formed.
static bool member_access_denied(Typer* t, u32 member, u32 named_class);
void judge_chosen(Typer* t, u32 fn) {
    if (!t->judging || fn == 0) return;
    const DeclSyntax* sx = syntax_or_null(t->s, fn);
    if (sx != nullptr && (sx->extra & kSyntaxDeleted)) t->invalid = true;
    // (A private member function, constructor or operator chosen from outside its class: not valid there.)
    if (member_access_denied(t, fn, 0)) t->invalid = true;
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

// Whether `other`, a function with a body, is a definition of `fn`: its type in `inst` is
// `fn`'s. *type is `fn`'s type there, read once.
static bool is_template_param_kind(DeclKind kind) {
    return kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam;
}

// The position among template `tmpl`'s parameters of the one the identifier `ident` names, from
// 1; 0 if none does.
static u32 template_param_position(const Sema* s, u32 tmpl, u32 ident) {
    const Parser* p = s->p;
    u32 at = 0;
    for (u32 c = p->decls.data[tmpl].first_child; c != 0; c = p->decls.data[c].next) {
        if (!is_template_param_kind(p->decls.data[c].kind)) continue;
        ++at;
        if (p->decls.data[c].name == ident) return at;
    }
    return 0;
}

// Whether tokens [a, a_end) of template `ta` and [b, b_end) of template `tb` are written alike,
// a name of a template parameter of each standing for its position: "decltype(Invoke(declval<F>(),
// declval<void*>()))" is written alike in a declaration and a definition that call the parameter
// differently. The tokens `skip_a` and `skip_b` (the parameters' own names) are left out.
static bool same_written(Sema* s, u32 ta, u32 a, u32 a_end, u32 skip_a, u32 tb, u32 b, u32 b_end, u32 skip_b) {
    for (;;) {
        if (a == skip_a && a < a_end) ++a;
        if (b == skip_b && b < b_end) ++b;
        if (a >= a_end && b >= b_end) return true;
        if (a >= a_end || b >= b_end) {
            // ("is_ctx<C>>": the ">" that ends the type was half of a ">>", which the parser
            // split, leaving the other half's token after the type's. Alike if the other's
            // last token is that ">".)
            u32 rest = a >= a_end ? b : a;
            u32 rest_end = a >= a_end ? b_end : a_end;
            Tok after = tok_at(s, a >= a_end ? a_end : b_end).kind;
            return rest + 1 == rest_end && tok_at(s, rest).kind == Tok::Greater && (after == Tok::Greater || after == Tok::GreaterEqual || after == Tok::GreaterGreater);
        }
        const PpToken& x = tok_at(s, a);
        const PpToken& y = tok_at(s, b);
        if (x.kind != y.kind) return false;
        if (x.kind == Tok::Identifier) {
            u32 px = template_param_position(s, ta, x.ident);
            u32 py = template_param_position(s, tb, y.ident);
            if (px != py || (px == 0 && x.ident != y.ident)) return false;
        } else if (x.ident != y.ident) {
            return false;
        } else if (x.kind == Tok::Number && s->p->pp != nullptr) {
            Temp temp = temp_begin(&s->scratch);
            bool same = str_eq(pp_spelling(s->p->pp, &s->scratch, x), pp_spelling(s->p->pp, &s->scratch, y));
            temp_end(temp);
            if (!same) return false;
        }
        ++a;
        ++b;
    }
}

}  // namespace

// Whether function templates `a` and `b` declare alike template parameters: as many, each of
// the same kind, a pack in both or neither, with the same concept constraining it, and for a
// value parameter, with its type written alike ("decltype(Invoke(declval<F>(), declval<void*>()))*"
// beside "...declval<uint64>()))*", FSharedBuffer::TakeOwnership's two).
bool same_template_params(Sema* s, u32 a, u32 b) {
    const Parser* p = s->p;
    u32 x = p->decls.data[a].first_child;
    u32 y = p->decls.data[b].first_child;
    for (;;) {
        while (x != 0 && !is_template_param_kind(p->decls.data[x].kind)) x = p->decls.data[x].next;
        while (y != 0 && !is_template_param_kind(p->decls.data[y].kind)) y = p->decls.data[y].next;
        if (x == 0 || y == 0) return x == y;
        const Decl& dx = p->decls.data[x];
        const Decl& dy = p->decls.data[y];
        if (dx.kind != dy.kind || (dx.flags & kDeclPack) != (dy.flags & kDeclPack)) return false;
        u32 args_x = 0;
        u32 args_x_end = 0;
        u32 args_y = 0;
        u32 args_y_end = 0;
        if (param_constraint_word(s, x, &args_x, &args_x_end) != param_constraint_word(s, y, &args_y, &args_y_end)) return false;
        // (And the concept's arguments: "_No_throw_sentinel_for<_It> _Se" declared and then defined.)
        if ((args_x != 0) != (args_y != 0)) return false;
        if (args_x != 0 && !same_written(s, a, args_x, args_x_end, ~0u, b, args_y, args_y_end, ~0u)) return false;
        if (dx.kind == DeclKind::TemplateValueParam) {
            const DeclSyntax* sx = syntax_or_null(s, x);
            const DeclSyntax* sy = syntax_or_null(s, y);
            // (Of types that do not depend on the template's parameters, the types: a definition
            // outside the class may name the class's enum by its class,
            // "FScratchBuffer::ERequiresTrivialDestructor". Others as they are written.)
            bool plain = sx != nullptr && sy != nullptr && sx->spec_end != 0 && sy->spec_end != 0 && sx->decl_first == sx->decl_end - (dx.name != 0 ? 1 : 0) &&
                         sy->decl_first == sy->decl_end - (dy.name != 0 ? 1 : 0);
            QualType tx = plain ? read_type_id(s, sx->spec_first, sx->spec_end, Env{0, x}) : 0;
            QualType ty = plain ? read_type_id(s, sy->spec_first, sy->spec_end, Env{0, y}) : 0;
            if (tx != 0 && ty != 0 && !is_unresolved(s, tx) && !is_unresolved(s, ty)) {
                if ((canonical(s, tx) & ~kQualMask) != (canonical(s, ty) & ~kQualMask)) return false;
            } else if (sx != nullptr && sy != nullptr && sx->spec_end != 0 && sy->spec_end != 0) {
                u32 name_x = dx.name != 0 ? dx.tok : ~0u;
                u32 name_y = dy.name != 0 ? dy.tok : ~0u;
                if (!same_written(s, a, sx->spec_first, sx->spec_end, ~0u, b, sy->spec_first, sy->spec_end, ~0u)) return false;
                if (!same_written(s, a, sx->decl_first, sx->decl_end, name_x, b, sy->decl_first, sy->decl_end, name_y)) return false;
            }
        }
        x = dx.next;
        y = dy.next;
    }
}

// Whether declaration `param` is a parameter of function `fn` itself.
static bool own_param(const Parser* p, u32 param, u32 fn) {
    const Decl& d = p->decls.data[param];
    const Scope& sc = p->scopes.data[d.scope];
    return d.kind == DeclKind::Param && sc.kind == ScopeKind::Function && sc.owner == fn;
}
namespace {

bool same_function(Sema* s, u32 fn, u32 other, u32 inst, QualType* type);

bool defines(Sema* s, u32 fn, u32 other, u32 inst, QualType* type) {
    const Parser* p = s->p;
    if (other == 0 || other == fn || p->decls.data[other].kind != DeclKind::Function) return false;
    u32 body = p->decls.data[other].init;
    if (body == 0) {
        // (Or "= default" written outside the class, "inline X::~X() = default;": the members'
        // own, the definition the generator makes.)
        const Decl& od = p->decls.data[other];
        const Scope& scope = p->scopes.data[od.scope];
        const DeclSyntax* ox = syntax_or_null(s, other);
        if (scope.kind != ScopeKind::Class || od.parent == scope.owner || (od.flags & kDeclFriend) || ox == nullptr || !(ox->extra & kSyntaxDefaulted) ||
            (ox->extra & kSyntaxDeleted)) {
            return false;
        }
        return same_function(s, fn, other, inst, type);
    }
    if (p->nodes.data[body].kind != NodeKind::Body) return false;
    return same_function(s, fn, other, inst, type);
}

// Whether function `other` declares `fn` of `inst` again, with a body or not.
bool same_function(Sema* s, u32 fn, u32 other, u32 inst, QualType* type) {
    const Parser* p = s->p;
    if (other == 0 || other == fn || p->decls.data[other].kind != DeclKind::Function) return false;
    // Templates that differ in their template parameters are different templates, though their
    // instances have one type ("template <class T, class = enable_if_t<A<T>>> R f()" and
    // "template <class E, class = enable_if_t<B<E>>, int = 0> R f()").
    u32 fn_tmpl = p->decls.data[fn].parent;
    u32 other_tmpl = p->decls.data[other].parent;
    if (fn_tmpl != 0 && other_tmpl != 0 && p->decls.data[fn_tmpl].kind == DeclKind::FunctionTemplate && p->decls.data[other_tmpl].kind == DeclKind::FunctionTemplate &&
        !same_template_params(s, fn_tmpl, other_tmpl)) {
        return false;
    }
    if (*type == 0) *type = decl_type(s, fn, inst);
    if (*type != 0 && is_unresolved(s, *type)) {
        Why w = unresolved_why(s, *type);
        if (w == Why::Cycle || w == Why::Auto || w == Why::Decltype) {
            // What it returns is what its body returns, which is what is being asked for:
            // the two are told to be one by their parameters, and by "const" after them.
            // (Their own parameters: not those of a lambda in the body, which are children of
            // the function too.)
            u32 a = p->decls.data[fn].first_child;
            u32 b = p->decls.data[other].first_child;
            for (;;) {
                while (a != 0 && !own_param(p, a, fn)) a = p->decls.data[a].next;
                while (b != 0 && !own_param(p, b, other)) b = p->decls.data[b].next;
                if (a == 0 || b == 0) break;
                QualType ta = decl_type(s, a, inst);
                QualType tb = decl_type(s, b, inst);
                if (ta != 0 && tb != 0 && is_unresolved(s, ta) && is_unresolved(s, tb) && (p->decls.data[a].flags & kDeclPack) && (p->decls.data[b].flags & kDeclPack) &&
                    fn_tmpl != 0 && other_tmpl != 0) {
                    // (A pack of parameters, "Args&&... args", has no one type: told alike as
                    // written, its template parameters by their places.)
                    const DeclSyntax* sa = syntax_or_null(s, a);
                    const DeclSyntax* sb = syntax_or_null(s, b);
                    u32 name_a = p->decls.data[a].name != 0 ? p->decls.data[a].tok : ~0u;
                    u32 name_b = p->decls.data[b].name != 0 ? p->decls.data[b].tok : ~0u;
                    if (sa == nullptr || sb == nullptr || sa->spec_end == 0 || sb->spec_end == 0 ||
                        !same_written(s, fn_tmpl, sa->spec_first, sa->spec_end, ~0u, other_tmpl, sb->spec_first, sb->spec_end, ~0u) ||
                        !same_written(s, fn_tmpl, sa->decl_first, sa->decl_end, name_a, other_tmpl, sb->decl_first, sb->decl_end, name_b)) {
                        return false;
                    }
                    a = p->decls.data[a].next;
                    b = p->decls.data[b].next;
                    continue;
                }
                if (ta == 0 || tb == 0 || is_unresolved(s, ta) || is_unresolved(s, tb) || canonical(s, ta) != canonical(s, tb)) return false;
                a = p->decls.data[a].next;
                b = p->decls.data[b].next;
            }
            if (a != 0 || b != 0) return false;
            bool consts[2] = {false, false};
            u32 both[2] = {fn, other};
            for (u32 i = 0; i < 2; ++i) {
                const DeclSyntax* sx = syntax_or_null(s, both[i]);
                if (sx == nullptr) return false;
                for (u32 tok = sx->decl_end, steps = 0; tok > sx->decl_first && steps < 8; ++steps) {
                    --tok;
                    if (tok_is(s, tok, Tok::RParen)) break;
                    if (kw_at(s, tok) == Kw::const_) consts[i] = true;
                }
            }
            return consts[0] == consts[1];
        }
    }
    if (*type == 0 || is_unresolved(s, *type)) return false;
    QualType other_type = decl_type(s, other, inst);
    if (other_type == 0 || is_unresolved(s, other_type) || type_without_noexcept(s, other_type) != type_without_noexcept(s, *type)) return false;
    // A conversion function's type has no result: what it converts to tells two apart
    // ("operator T*()" and "operator BitmapRef<T, N>()").
    if (p->decls.data[fn].name == kNameConversion) {
        QualType a = conversion_target(s, fn, inst);
        QualType b = conversion_target(s, other, inst);
        if (a == 0 || b == 0 || is_unresolved(s, a) || is_unresolved(s, b) || canonical(s, a) != canonical(s, b)) return false;
    }
    return true;
}

}  // namespace

// A member defined outside its class is not among the class's names: they are gathered
// once, by class and name.
void outside_definitions(Sema* s) {
    const Parser* p = s->p;
    if (s->outside_built) return;
    s->outside_built = true;
    for (u32 x = 1; x < p->decls.count; ++x) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != DeclKind::Function && xd.kind != DeclKind::FunctionTemplate && xd.kind != DeclKind::Var) continue;
        if (xd.scope == 0 || xd.parent == p->scopes.data[xd.scope].owner) continue;
        // (Of a namespace, the functions and function templates defined by a qualified name,
        // "inline u32 N::f(int)", "template <class T> auto N::f(T)".)
        ScopeKind scope_kind = p->scopes.data[xd.scope].kind;
        if (scope_kind != ScopeKind::Class && (scope_kind != ScopeKind::Namespace || xd.kind == DeclKind::Var)) continue;
        if (xd.kind == DeclKind::Function && xd.parent != 0 && p->decls.data[xd.parent].kind == DeclKind::FunctionTemplate) continue;
        if (xd.flags & (kDeclHidden | kDeclFriend | kDeclLocal)) continue;
        if (xd.kind == DeclKind::Function && (xd.reserved & kFunctionInstantiation)) continue;  // (it defines nothing)
        u32* head = s->outside_defs.find_or_add((u64{xd.scope} << 32) | xd.name, 0);
        s->outside_list.push(Entity{x, *head});
        *head = static_cast<u32>(s->outside_list.count);
    }
}

namespace {

u32 member_specialization_inst(Sema* s, u32 function);
u32 member_template_specialization_inst(Sema* s, u32 function);

// The template arguments of the qualifier of a member defined outside its class, "C<A, B>::f":
// the token after its '<' and its '>'. False if the qualifier has none.
static bool qualifier_args(Sema* s, u32 member, u32* first, u32* end) {
    u32 tok = s->p->decls.data[member].tok;
    // (A destructor's name is after its "~": "LeafNode<bool, Log2Dim>::~LeafNode()".)
    if (tok > 0 && tok_is(s, tok - 1, Tok::Tilde)) --tok;
    if (tok < 3 || !tok_is(s, tok - 1, Tok::ColonColon) || !tok_is(s, tok - 2, Tok::Greater)) return false;
    u32 depth = 0;
    for (u32 t = tok - 2, steps = 0; t > 0 && steps < 512; --t, ++steps) {
        Tok kind = tok_at(s, t).kind;
        // (A '>' left of a ">>" closes two lists: "Handle<T, enable_if_t<IsNum<T>>>::IsValid".)
        depth += angles_closed(tok_at(s, t));
        if (kind == Tok::Less && --depth == 0) {
            *first = t + 1;
            *end = tok - 2;
            return true;
        }
    }
    return false;
}

// Whether a member defined outside its class is of the class template itself, "C<T, N>::f",
// not of a partial specialization, "C<Mask, N>::f": each argument a template parameter.
static bool qualifier_is_primary(Sema* s, u32 member) {
    const Parser* p = s->p;
    u32 first = 0;
    u32 end = 0;
    if (!qualifier_args(s, member, &first, &end)) return true;
    bool expect_name = true;
    for (u32 t = first; t < end; ++t) {
        const PpToken& tok = tok_at(s, t);
        if (tok.kind == Tok::Comma && !expect_name) {
            expect_name = true;
            continue;
        }
        if (tok.kind == Tok::Ellipsis && !expect_name) continue;
        if (!expect_name || tok.kind != Tok::Identifier) return false;
        u32 ref = p->tok_ref.data[t];
        DeclKind kind = ref != 0 ? p->decls.data[ref].kind : DeclKind::None;
        if (kind != DeclKind::TemplateTypeParam && kind != DeclKind::TemplateValueParam && kind != DeclKind::TemplateTemplateParam) return false;
        expect_name = false;
    }
    return true;
}

// Whether the qualifier of a member defined outside its class, "C<T, Kind::A>::f", writes the
// arguments partial specialization `spec` is written with, "C<T, Kind::A>": token for token,
// a template parameter for each of its template parameters.
static bool qualifier_is_spec(Sema* s, u32 member, u32 spec) {
    const Parser* p = s->p;
    u32 first = 0;
    u32 end = 0;
    u32 less = p->decls.data[spec].tok + 1;
    if (!qualifier_args(s, member, &first, &end) || !tok_is(s, less, Tok::Less)) return false;
    u32 spec_end = template_args_end(s, less);
    if (spec_end <= less) return false;
    auto is_param = [&](u32 tok) {
        u32 ref = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        DeclKind kind = ref != 0 ? p->decls.data[ref].kind : DeclKind::None;
        return kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam;
    };
    // (Either may close a list with ">>" where the other has "> >".)
    u32 as[256] = {};
    u32 bs[256] = {};
    u32 a_count = written_tokens(p->toks.data, first, end, as, 256);
    u32 b_count = written_tokens(p->toks.data, less + 1, spec_end, bs, 256);
    if (a_count != b_count || a_count > 256) return false;
    for (u32 i = 0; i < a_count; ++i) {
        u32 a = as[i] & ~kWrittenSplit;
        u32 b = bs[i] & ~kWrittenSplit;
        Tok x = (as[i] & kWrittenSplit) ? Tok::Greater : tok_at(s, a).kind;
        Tok y = (bs[i] & kWrittenSplit) ? Tok::Greater : tok_at(s, b).kind;
        if (x != y) return false;
        if (x != Tok::Identifier || (is_param(a) && is_param(b))) continue;
        if (tok_at(s, a).ident != tok_at(s, b).ident) return false;
    }
    return true;
}

// Whether function template explicit specialization `spec` is the template's instance `inst`:
// the instance its arguments make has the same ones (kept, by the specialization). True if
// which instance it is is not known.
static bool specializes(Sema* s, u32 spec, u32 inst) {
    u32 made = 0;
    const Parser* p = s->p;
    const Scope& scope = p->scopes.data[p->decls.data[spec].scope];
    u32 owner = s->insts.data[inst].parent;
    if (owner != 0 && scope.kind == ScopeKind::Class && scope.owner != 0 && (p->decls.data[scope.owner].flags & kDeclTemplated)) {
        // Written in a class template, "template <> void SkipItem<FMarshalledText>()" in
        // TSerializer<Version>: an instance of the member template of the class's instance,
        // which is the instance's own.
        if (specialized_member_template(s, spec, owner, &made) == 0) made = 0;
    } else if (const u32* known = s->function_spec_insts.find(spec)) {
        made = *known;
    } else {
        if (specialized_template(s, spec, &made) == 0) made = 0;
        s->function_spec_insts.put(spec, made);
    }
    if (made == 0 || made == inst) return true;
    const Inst& a = s->insts.data[made];
    const Inst& b = s->insts.data[inst];
    // (The template declared first and defined later is one template: "template <size_t E>
    // float pow(float);", "template <> float pow<1u>(float)", then pow's definition.)
    return (a.tmpl == b.tmpl || function_template_again(s, a.tmpl, b.tmpl)) && a.parent == b.parent &&
           same_args(s, s->targs.data + a.first_bind, a.bind_count, s->targs.data + b.first_bind, b.bind_count);
}

// The type of function `fn` in `inst`, or where it returns a placeholder ("auto"), its
// parameters' types in `inst` with void for the result: a specialization of a template that
// returns "auto" returns "auto" too, so is told by its parameters alone (and what the template
// returns may be being worked out, from the specialization found here).
// `void_result`: void for the result whatever it is (the template's is a placeholder; its
// specialization's may be worked out already).
static QualType type_to_specialize(Sema* s, u32 fn, u32 inst, bool void_result, bool* placeholder) {
    const Parser* p = s->p;
    QualType written = decl_type_written(s, fn);
    const Type w = written != 0 ? canonical_type(s, written) : Type{};
    if (w.kind != TypeKind::Function || canonical_type(s, w.a).kind != TypeKind::Unresolved || unresolved_why(s, w.a) != Why::Auto) {
        QualType type = decl_type(s, fn, inst);
        const Type c = type != 0 ? canonical_type(s, type) : Type{};
        if (!void_result || c.kind != TypeKind::Function) return type;
        return type_function(s, type_builtin(s, Builtin::Void), s->type_lists.data + c.b, c.c, static_cast<u16>(c.flags & ~kTypeUnresolvedPart));
    }
    *placeholder = true;
    QualType params[kMaxCallArgs] = {};
    u32 count = 0;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& pd = p->decls.data[c];
        if (pd.kind != DeclKind::Param || p->scopes.data[pd.scope].kind != ScopeKind::Function || p->scopes.data[pd.scope].owner != fn) continue;
        if (count == w.c || count == kMaxCallArgs) return 0;
        QualType param = decl_type(s, c, inst);
        if (param == 0) return 0;
        params[count++] = param;
    }
    if (count != w.c) return 0;
    return type_function(s, type_builtin(s, Builtin::Void), params, count, static_cast<u16>(w.flags & ~kTypeUnresolvedPart));
}

// The declaration of function `fn` that has its body, if `fn` itself has none: a member of a
// class template, a member template or a function template that is declared first and defined
// later. It is the one of that name in the same scope whose type in `inst` is `fn`'s. `fn`
// itself if there is none here.
u32 function_definition(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.kind == DeclKind::Function && (d.flags & kDeclLocal) && !(d.flags & (kDeclLambda | kDeclHidden | kDeclTemplated)) && d.init == 0 && d.name != 0) {
        // A function declared in a block, "extern void appDefragmentTexturePool();", is the
        // namespace's: defined there, inline perhaps ("inline void appDefragmentTexturePool() {}").
        u32 home = d.scope;
        while (home > 1 && p->scopes.data[home].kind != ScopeKind::Namespace) home = p->scopes.data[home].parent;
        QualType type = decl_type(s, fn, inst);
        const u32* latest = home != 0 ? p->names.find((u64{home} << 32) | d.name) : nullptr;
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && type != 0 && !is_unresolved(s, type) && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& xd = p->decls.data[x];
            if (xd.kind != DeclKind::Function || xd.scope != home || xd.init == 0 || p->nodes.data[xd.init].kind != NodeKind::Body) continue;
            QualType other = decl_type(s, x, 0);
            if (other != 0 && !is_unresolved(s, other) && type_without_noexcept(s, other) == type_without_noexcept(s, type)) return x;
        }
    }
    bool is_template = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate;
    if (is_template && inst != 0 && d.name != 0) {
        // A function template's instance that the program specializes itself
        // ("template <> float Abs(float a) { ... }"): that function is the instance, where it
        // is declared with the type the template's function has there. They are gathered
        // once, by scope and name.
        special_definitions(s);
        const u32* head = s->special_defs.find((u64{p->decls.data[d.parent].scope} << 32) | d.name);
        if (head != nullptr && *head != 0) {
            bool placeholder = false;
            QualType type = type_to_specialize(s, fn, inst, false, &placeholder);
            u32 declared = 0;
            for (u32 at = *head; at != 0 && type != 0 && !is_unresolved(s, type); at = s->special_list.data[at - 1].inst) {
                u32 x = s->special_list.data[at - 1].decl;
                QualType other = type_to_specialize(s, x, inst, placeholder, &placeholder);
                if (other == 0 || is_unresolved(s, other) || type_without_noexcept(s, other) != type_without_noexcept(s, type)) continue;
                // (Of the same type, "template <> int Get<int>()" and "template <> int
                // Get<float>()": the one whose arguments are the instance's.)
                if (!specializes(s, x, inst)) continue;
                if (p->decls.data[x].init != 0 && p->nodes.data[p->decls.data[x].init].kind == NodeKind::Body) return x;
                declared = x;
            }
            if (declared != 0) return declared;
        }
    }
    u32 placed = is_template ? d.parent : fn;
    const Decl& pd = p->decls.data[placed];
    QualType type = 0;
    bool in_class_template = inst != 0 && !is_template && p->scopes.data[pd.scope].kind == ScopeKind::Class && p->scopes.data[pd.scope].owner != 0 &&
                             (p->decls.data[p->scopes.data[pd.scope].owner].flags & kDeclTemplated) != 0;
    if (in_class_template) {
        // A member of a class template's instance that the program defines for that instance
        // itself ("template <> void C<int>::f() { ... }"): that definition, before the
        // template's own.
        outside_definitions(s);
        const u32* head = s->outside_defs.find((u64{pd.scope} << 32) | pd.name);
        u32 declared = 0;
        for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
            u32 x = s->outside_list.data[at - 1].decl;
            if (p->decls.data[x].kind != DeclKind::Function || member_specialization_inst(s, x) != inst) continue;
            if (defines(s, fn, x, inst, &type)) return x;
            if (declared == 0 && same_function(s, fn, x, inst, &type)) declared = x;
        }
        // (Or only declared so, "template <> C<int>::C();": defined in another object file, and
        // not made here from the template's body.)
        if (declared != 0) return declared;
    }
    bool in_class_template_instance = is_template && inst != 0 && s->insts.data[inst].parent != 0 && p->scopes.data[pd.scope].kind == ScopeKind::Class &&
                                      p->scopes.data[pd.scope].owner != 0 && (p->decls.data[p->scopes.data[pd.scope].owner].flags & kDeclTemplated) != 0;
    if (in_class_template_instance) {
        // A member template of a class template's instance that the program specializes for
        // that instance ("template <> template <int N> int TA<S>::init() { ... }"): that
        // definition, before the template's own.
        outside_definitions(s);
        const u32* head = s->outside_defs.find((u64{pd.scope} << 32) | pd.name);
        u32 class_inst = s->insts.data[inst].parent;
        for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
            const Decl& xd = p->decls.data[s->outside_list.data[at - 1].decl];
            if (xd.kind != DeclKind::FunctionTemplate || xd.target == 0 || member_template_specialization_inst(s, xd.target) != class_inst) continue;
            if (defines(s, fn, xd.target, inst, &type)) return xd.target;
        }
    }
    if (d.init != 0 && p->nodes.data[d.init].kind == NodeKind::Body) return fn;
    // ("= default" or "= delete": its own definition, never another of its name and type, which
    // may be one beside it with another requires-clause, "H(const H&) requires C = default;" and
    // "H(const H& o) requires (!C) {...}".)
    if (const DeclSyntax* own = syntax_or_null(s, fn); own != nullptr && (own->extra & (kSyntaxDefaulted | kSyntaxDeleted))) return fn;
    if ((d.flags & kDeclLocal) && !is_template && p->scopes.data[pd.scope].kind != ScopeKind::Class) {
        // A function declared in a block, "extern void appDefragmentTexturePool();": the one of
        // the namespace around it, defined there ("inline void appDefragmentTexturePool() {}").
        u32 around = pd.scope;
        while (around != 0 && p->scopes.data[around].kind != ScopeKind::Namespace) around = p->scopes.data[around].parent;
        const u32* outer = around != 0 ? p->names.find((u64{around} << 32) | pd.name) : nullptr;
        u32 outer_steps = 0;
        for (u32 x = outer != nullptr ? *outer : 0; x != 0 && outer_steps < 256; x = p->decls.data[x].prev_named, ++outer_steps) {
            const Decl& xd = p->decls.data[x];
            if (xd.kind != DeclKind::Function || xd.scope != around || (xd.flags & kDeclTemplated)) continue;
            if (defines(s, fn, x, inst, &type)) return x;
        }
    }
    // A later declaration in the same namespace.
    const u32* latest = p->names.find((u64{pd.scope} << 32) | pd.name);
    u32 steps = 0;
    u32 loose_later = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& xd = p->decls.data[x];
        if (x == placed || xd.kind != pd.kind || xd.scope != pd.scope) continue;
        // (In C a name is one function, whatever its declarations' types: "static void f();"
        // and then "static void f(int i) { ... }".)
        if (p->lang_c && !is_template && xd.init != 0 && p->nodes.data[xd.init].kind == NodeKind::Body) return x;
        u32 other = is_template ? xd.target : x;
        if (defines(s, fn, other, inst, &type)) {
            // (The one whose requires-clause is written as `fn`'s, among several of one type.)
            if (same_trailing_clause(s, fn, other)) return other;
            if (loose_later == 0) loose_later = other;
        }
    }
    if (loose_later != 0) return loose_later;
    if (p->scopes.data[pd.scope].kind != ScopeKind::Class) {
        if (p->scopes.data[pd.scope].kind != ScopeKind::Namespace) return fn;
        // A function (or function template) of a namespace defined outside it by a qualified
        // name: "inline bool UE::Core::operator==(const FVersePath&, const FVersePath&) {...}".
        outside_definitions(s);
        const u32* defined = s->outside_defs.find((u64{pd.scope} << 32) | pd.name);
        for (u32 at = defined != nullptr ? *defined : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
            const Decl& xd = p->decls.data[s->outside_list.data[at - 1].decl];
            if (xd.kind != pd.kind) continue;
            u32 other = is_template ? xd.target : s->outside_list.data[at - 1].decl;
            if (defines(s, fn, other, inst, &type)) return other;
        }
        return fn;
    }
    u32 scope_owner = p->scopes.data[pd.scope].owner;
    bool class_templated = scope_owner != 0 && (p->decls.data[scope_owner].flags & kDeclTemplated) && !(p->decls.data[scope_owner].flags & kDeclSpecialization);
    bool owner_partial = scope_owner != 0 && p->decls.data[scope_owner].kind == DeclKind::Class && (p->decls.data[scope_owner].flags & kDeclSpecialization) &&
                         !is_explicit_specialization(s, scope_owner);
    outside_definitions(s);
    const u32* head = s->outside_defs.find((u64{pd.scope} << 32) | pd.name);
    u32 loose = 0;
    for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
        u32 x = s->outside_list.data[at - 1].decl;
        const Decl& xd = p->decls.data[x];
        if (xd.kind != pd.kind) continue;
        u32 other = is_template ? xd.target : x;
        // (One written for one instance of the class is that instance's alone: found above. So
        // is one written for a partial specialization.)
        if (in_class_template && (member_specialization_inst(s, x) != 0 || !qualifier_is_primary(s, x))) continue;
        // (So is a member template's written for a partial specialization: "template <class C>
        // auto B<O, void>::Then(C&&)" is not B<O, L>'s "Then".)
        if (is_template && !in_class_template && class_templated && !qualifier_is_primary(s, xd.kind == DeclKind::FunctionTemplate ? xd.target : x)) continue;
        // (A partial specialization whose scope "A<T>::" names, the template being only
        // declared, holds what is written for its fellow specializations too: its own are
        // those written with its arguments.)
        if (owner_partial && other != 0 && !qualifier_is_primary(s, other) && !qualifier_is_spec(s, other, scope_owner)) continue;
        if (defines(s, fn, other, inst, &type)) {
            // (Of several of one type, "void g() requires C<T>" and "void g() requires (!C<T>)": the
            // one whose requires-clause is written as `fn`'s; any, if none is, as its template
            // parameters may be named otherwise.)
            if (same_trailing_clause(s, fn, other)) return other;
            if (loose == 0) loose = other;
        }
    }
    if (loose != 0) return loose;
    // A member of a partial specialization defined outside it, "C<T, void>::f": among the
    // class template's own, those whose qualifier is not its parameters.
    u32 owner = p->scopes.data[pd.scope].owner;
    if (owner != 0 && p->decls.data[owner].kind == DeclKind::Class && (p->decls.data[owner].flags & kDeclSpecialization) && p->decls.data[owner].target != 0 &&
        !is_explicit_specialization(s, owner)) {
        u32 primary = p->decls.data[p->decls.data[owner].target].target;
        u32 primary_scope = primary != 0 ? p->decls.data[primary].own_scope : 0;
        const u32* in_primary = primary_scope != 0 && primary_scope != pd.scope ? s->outside_defs.find((u64{primary_scope} << 32) | pd.name) : nullptr;
        for (u32 at = in_primary != nullptr ? *in_primary : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
            u32 x = s->outside_list.data[at - 1].decl;
            const Decl& xd = p->decls.data[x];
            u32 other = is_template ? xd.target : x;
            if (xd.kind != pd.kind || other == 0 || member_specialization_inst(s, other) != 0 || qualifier_is_primary(s, other) || !qualifier_is_spec(s, other, owner)) continue;
            if (defines(s, fn, other, inst, &type)) return other;
        }
    }
    return fn;
}

// A function in a template's instance that an expression means: if its body is here, the body
// is wanted in that instance.
// A hash of function `fn` in `inst` that two the same by same_args share.
static u64 body_key(Sema* s, u32 fn, const Inst& in) {
    u64 key = hash_u64((u64{fn} << 32) | in.tmpl);
    key = hash_u64(key ^ ((u64{in.parent} << 32) | (u64{in.bind_count} << 16) | in.arg_count));
    auto mix = [&](const TArg* args, u32 count) {
        for (u32 i = 0; i < count; ++i) {
            u64 part = static_cast<u64>(args[i].kind);
            if (args[i].kind == ArgKind::Type && args[i].type != 0) part |= u64{canonical(s, args[i].type)} << 8;
            if (args[i].kind != ArgKind::Type && args[i].kind != ArgKind::Pack && args[i].kind != ArgKind::Expansion) part ^= hash_u64(args[i].value);
            key = hash_u64(key ^ part);
        }
    };
    mix(s->targs.data + in.first_bind, in.bind_count);
    mix(s->targs.data + in.first_arg, in.arg_count);
    return key;
}

}  // namespace

u64 function_inst_key(Sema* s, u32 fn, u32 inst) { return body_key(s, fn, s->insts.data[inst]); }

bool same_inst_args(Sema* s, u32 x, u32 y) {
    if (x == y) return true;
    const Inst& a = s->insts.data[x];
    const Inst& b = s->insts.data[y];
    return a.tmpl == b.tmpl && a.parent == b.parent && a.bind_count == b.bind_count && a.arg_count == b.arg_count &&
           same_args(s, s->targs.data + a.first_bind, a.bind_count, s->targs.data + b.first_bind, b.bind_count) &&
           same_args(s, s->targs.data + a.first_arg, a.arg_count, s->targs.data + b.first_arg, b.arg_count);
}

namespace {

void want_body(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    if (s->unevaluated != 0 || inst == 0) return;
    fn = function_definition(s, fn, inst);
    if (p->decls.data[fn].init == 0 || p->nodes.data[p->decls.data[fn].init].kind != NodeKind::Body) return;
    // One body for each list of arguments: the instances deduction makes are not shared.
    const Inst& b = s->insts.data[inst];
    u64 key = body_key(s, fn, b);
    const u32* head = s->body_inst_index.find(key);
    for (u32 i = head != nullptr ? *head : 0; i != 0; i = s->body_inst_next.data[i - 1]) {
        const Entity& have = s->body_insts.data[i - 1];
        if (have.decl != fn) continue;
        if (same_inst_args(s, have.inst, inst)) return;
    }
    if (s->body_insts.count >= 100000) return;
    s->body_insts.push(Entity{fn, inst});
    s->body_inst_next.push(head != nullptr ? *head : 0);
    s->body_inst_index.put(key, s->body_insts.count);
}

Expr prvalue(QualType type) {
    Expr e = {};
    e.type = type;
    return e;
}

Expr lvalue(QualType type) {
    Expr e = {};
    e.type = type;
    e.category = kLvalue;
    return e;
}

// An expression of a declared type: a reference names what it refers to.
Expr of_declared(Sema* s, QualType type, bool is_object) {
    if (type == 0 || is_unresolved(s, type)) return unknown();
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::LValueRef) return lvalue(canonical(s, c.a));
    if (c.kind == TypeKind::RValueRef) {
        // A named rvalue reference is an lvalue; a call that returns one is an xvalue.
        Expr e = lvalue(canonical(s, c.a));
        if (!is_object) e.category = canonical_type(s, c.a).kind == TypeKind::Function ? kLvalue : kXvalue;
        return e;
    }
    Expr e = {};
    e.type = canonical(s, type);
    e.category = is_object ? kLvalue : kPrvalue;
    // A function returns a value without its top-level qualifiers, unless it is a class.
    if (!is_object && c.kind != TypeKind::Record) e.type &= ~kQualMask;
    return e;
}

// ---- kinds of types -------------------------------------------------------------------------

bool is_floating(Builtin b) {
    return b == Builtin::Float || b == Builtin::Double || b == Builtin::LongDouble || b == Builtin::Float16 || b == Builtin::Float128 ||
           b == Builtin::BFloat16;
}

bool is_arithmetic(const Type& c) { return c.kind == TypeKind::Builtin && (builtin_is_integer(c.builtin) || is_floating(c.builtin)); }

bool is_scoped_enum(Sema* s, const Type& c) {
    if (c.kind != TypeKind::Enum) return false;
    u32 def = tag_definition(s, c.a);
    return (s->p->decls.data[def != 0 ? def : c.a].flags & kDeclScoped) != 0;
}

u32 integer_rank(Builtin b) {
    switch (b) {
        case Builtin::Int: case Builtin::UInt: return 1;
        case Builtin::Long: case Builtin::ULong: return 2;
        case Builtin::LongLong: case Builtin::ULongLong: return 3;
        case Builtin::Int128: case Builtin::UInt128: return 4;
        default: return 0;
    }
}

Builtin unsigned_of(Builtin b) {
    switch (b) {
        case Builtin::Int: return Builtin::UInt;
        case Builtin::Long: return Builtin::ULong;
        case Builtin::LongLong: return Builtin::ULongLong;
        case Builtin::Int128: return Builtin::UInt128;
        default: return b;
    }
}

// The type an operand of integer or unscoped enum type has after the integral promotions, or
// the floating type it has; None if it is not arithmetic.
Builtin promoted(Sema* s, const Expr& e) {
    Type c = canonical_type(s, e.type);
    if (c.kind == TypeKind::Enum) {
        if (is_scoped_enum(s, c)) return Builtin::None;
        u32 def = tag_definition(s, c.a);
        QualType under = expr_decl_type(s, def != 0 ? def : c.a, c.d);
        if (under == 0 || is_unresolved(s, under)) return Builtin::None;
        c = canonical_type(s, under);
    }
    if (c.kind != TypeKind::Builtin) return Builtin::None;
    Builtin b = c.builtin;
    if (is_floating(b)) return b;
    if (!builtin_is_integer(b)) return Builtin::None;
    if (e.bit_width != 0) {
        // A bit-field narrower than int is an int; as wide, by its sign; wider, its own type.
        u32 width = e.bit_width - 1u;
        if (width < 32) return Builtin::Int;
        if (width == 32) return builtin_is_signed(b) ? Builtin::Int : Builtin::UInt;
    }
    switch (b) {
        case Builtin::Bool: case Builtin::Char: case Builtin::SChar: case Builtin::UChar: case Builtin::Short: case Builtin::UShort:
        case Builtin::WChar: case Builtin::Char8: case Builtin::Char16:
            return Builtin::Int;
        case Builtin::Char32: return Builtin::UInt;
        default: return b;
    }
}

// The usual arithmetic conversions.
Builtin common_type(Builtin a, Builtin b) {
    if (a == Builtin::None || b == Builtin::None) return Builtin::None;
    if (is_floating(a) || is_floating(b)) {
        auto float_rank = [](Builtin x) -> u32 {
            switch (x) {
                case Builtin::Float16: case Builtin::BFloat16: return 1;
                case Builtin::Float: return 2;
                case Builtin::Double: return 3;
                case Builtin::LongDouble: return 4;
                case Builtin::Float128: return 5;
                default: return 0;
            }
        };
        return float_rank(a) >= float_rank(b) ? a : b;
    }
    if (a == b) return a;
    bool sa = builtin_is_signed(a);
    bool sb = builtin_is_signed(b);
    u32 ra = integer_rank(a);
    u32 rb = integer_rank(b);
    if (sa == sb) return ra >= rb ? a : b;
    Builtin u = sa ? b : a;
    Builtin g = sa ? a : b;
    u32 ru = sa ? rb : ra;
    u32 rg = sa ? ra : rb;
    if (ru >= rg) return u;
    if (builtin_size(g) > builtin_size(u)) return g;
    return unsigned_of(g);
}

// ---- literals -------------------------------------------------------------------------------

Expr number_type(Sema* s, u32 tok) {
    Temp temp = temp_begin(&s->scratch);
    Str text = pp_spelling(s->p->pp, &s->scratch, tok_at(s, tok));
    bool hex = text.len > 2 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X');
    bool binary = text.len > 2 && text.data[0] == '0' && (text.data[1] == 'b' || text.data[1] == 'B');
    u64 i = hex || binary ? 2 : 0;
    u32 base = hex ? 16 : binary ? 2 : (text.len > 1 && text.data[0] == '0' ? 8 : 10);
    bool floating = false;
    u64 value = 0;
    bool overflow = false;
    for (; i < text.len; ++i) {
        char c = text.data[i];
        if (c == '\'') continue;
        u32 digit = 99;
        if (c >= '0' && c <= '9') digit = static_cast<u32>(c - '0');
        if (hex && c >= 'a' && c <= 'f') digit = static_cast<u32>(c - 'a' + 10);
        if (hex && c >= 'A' && c <= 'F') digit = static_cast<u32>(c - 'A' + 10);
        if (c == '.' || (!hex && (c == 'e' || c == 'E')) || (hex && (c == 'p' || c == 'P'))) {
            floating = true;
            break;
        }
        if (digit == 99) break;
        if (digit >= base && base == 8) {
            // "09.5" is a floating literal: look on for the point.
            continue;
        }
        if (value > (~0ull - digit) / base) overflow = true;
        value = value * base + digit;
    }
    Expr result = unknown();
    if (floating) {
        // Past the digits, point and exponent: the suffix.
        u64 end = text.len;
        while (end > 0) {
            char c = text.data[end - 1];
            bool digit = (c >= '0' && c <= '9') || c == '.' || (hex && ((c >= 'a' && c <= 'e') || (c >= 'A' && c <= 'E')));
            if (digit || c == '+' || c == '-' || c == 'p' || c == 'P' || (!hex && (c == 'e' || c == 'E'))) break;
            --end;
        }
        Str suffix = Str{text.data + end, text.len - end};
        // (GNU's imaginary suffix, "2.0i" or "1.5fi": a complex number of no real part.)
        bool imaginary = false;
        char rest[2] = {};
        if (suffix.len >= 1 && suffix.len <= 2) {
            for (u64 k = 0; k < suffix.len; ++k) {
                char c = suffix.data[k];
                if (!imaginary && (c == 'i' || c == 'I' || c == 'j' || c == 'J')) {
                    imaginary = true;
                } else {
                    rest[0] = c;
                }
            }
            if (imaginary) suffix = Str{rest, rest[0] != 0 ? 1u : 0u};
        }
        if (suffix.len == 0) {
            result = prvalue(type_builtin(s, Builtin::Double));
        } else if (suffix.len == 1 && (suffix.data[0] == 'f' || suffix.data[0] == 'F')) {
            result = prvalue(type_builtin(s, Builtin::Float));
        } else if (suffix.len == 1 && (suffix.data[0] == 'l' || suffix.data[0] == 'L')) {
            result = prvalue(type_builtin(s, Builtin::LongDouble));
        }
        if (imaginary && result.type != 0) result = prvalue(type_complex(s, result.type));
    } else if (!overflow) {
        bool is_unsigned = false;
        u32 longs = 0;
        u32 microsoft = 0;  // "i8", "i16": the width the suffix names
        bool imaginary = false;  // (GNU's "200i": a complex number of integer parts)
        bool ok = true;
        for (; i < text.len && ok; ++i) {
            char c = text.data[i];
            if (c == 'u' || c == 'U') {
                is_unsigned = true;
            } else if (c == 'l' || c == 'L') {
                ++longs;
            } else if ((c == 'i' || c == 'I') && i + 2 < text.len && text.data[i + 1] == '6' && text.data[i + 2] == '4') {
                longs = 2;
                i += 2;
            } else if ((c == 'i' || c == 'I') && i + 2 < text.len && text.data[i + 1] == '3' && text.data[i + 2] == '2') {
                i += 2;
            } else if ((c == 'i' || c == 'I') && i + 2 < text.len && text.data[i + 1] == '1' && text.data[i + 2] == '6') {
                microsoft = 16;
                i += 2;
            } else if ((c == 'i' || c == 'I') && i + 1 < text.len && text.data[i + 1] == '8') {
                microsoft = 8;
                i += 1;
            } else if (!imaginary && (c == 'i' || c == 'I' || c == 'j' || c == 'J')) {
                imaginary = true;
            } else {
                ok = false;  // size_t's z, a user-defined literal
            }
        }
        if (ok && microsoft != 0) {
            // Microsoft's "127i8" and "5ui16" are of exactly that width: char (as clang has
            // it) or short, or the unsigned type of that width. One too large for it is left.
            u64 most = microsoft == 8 ? (is_unsigned ? 0xFFull : 0x7Full) : (is_unsigned ? 0xFFFFull : 0x7FFFull);
            if (value <= most) {
                Builtin b = microsoft == 8 ? (is_unsigned ? Builtin::UChar : Builtin::Char) : (is_unsigned ? Builtin::UShort : Builtin::Short);
                result = prvalue(type_builtin(s, b));
                result.is_null = value == 0;
            }
        } else if (ok) {
            // The first of the types its suffix allows that can hold the value; a literal
            // that is not decimal may also be unsigned.
            bool other_base = base != 10;
            Builtin b = Builtin::None;
            bool fits31 = value <= 0x7FFFFFFFull;
            bool fits32 = value <= 0xFFFFFFFFull;
            bool fits63 = value <= 0x7FFFFFFFFFFFFFFFull;
            if (is_unsigned) {
                b = longs == 0 ? (fits32 ? Builtin::UInt : Builtin::ULongLong) : longs == 1 ? (fits32 ? Builtin::ULong : Builtin::ULongLong) : Builtin::ULongLong;
            } else if (longs == 0) {
                b = fits31 ? Builtin::Int : (other_base && fits32) ? Builtin::UInt : fits63 ? Builtin::LongLong : Builtin::ULongLong;
            } else if (longs == 1) {
                b = fits31 ? Builtin::Long : (other_base && fits32) ? Builtin::ULong : fits63 ? Builtin::LongLong : Builtin::ULongLong;
            } else {
                b = fits63 ? Builtin::LongLong : Builtin::ULongLong;
            }
            result = prvalue(type_builtin(s, b));
            result.is_null = value == 0 && !imaginary;
            if (imaginary) result = prvalue(type_complex(s, result.type));
        }
    }
    temp_end(temp);
    return result;
}

Expr char_type(Sema* s, u32 tok) {
    const PpToken& t = tok_at(s, tok);
    if (t.flags & kTokHasUdSuffix) return unknown();
    switch (t.kind) {
        case Tok::WideCharConstant: return prvalue(type_builtin(s, Builtin::WChar));
        case Tok::Utf8CharConstant: return prvalue(type_builtin(s, Builtin::Char8));
        case Tok::Utf16CharConstant: return prvalue(type_builtin(s, Builtin::Char16));
        case Tok::Utf32CharConstant: return prvalue(type_builtin(s, Builtin::Char32));
        default: break;
    }
    // (In C every 'a' is an int.)
    if (s->p->lang_c) return prvalue(type_builtin(s, Builtin::Int));
    // 'ab' is an int.
    Temp temp = temp_begin(&s->scratch);
    Str text = pp_spelling(s->p->pp, &s->scratch, t);
    u32 chars = 0;
    for (u64 i = 1; i + 1 < text.len; ++i) {
        if (text.data[i] == '\\') {
            // An escape is one character, whatever its length.
            ++i;
            if (i + 1 < text.len && (text.data[i] == 'x' || (text.data[i] >= '0' && text.data[i] <= '7'))) {
                while (i + 2 < text.len && text.data[i + 1] != '\\' && text.data[i + 1] != '\'') ++i;
            }
        }
        ++chars;
    }
    temp_end(temp);
    return prvalue(type_builtin(s, chars > 1 ? Builtin::Int : Builtin::Char));
}

// How many code units the characters of one string literal token make, for an element of
// `unit` bytes. False if it holds something not counted here.
bool string_units(Sema* s, const PpToken& t, u32 unit, u64* out) {
    Temp temp = temp_begin(&s->scratch);
    Str text = pp_spelling(s->p->pp, &s->scratch, t);
    u64 i = 0;
    bool raw = false;
    while (i < text.len && text.data[i] != '"') {
        if (text.data[i] == 'R') raw = true;
        ++i;
    }
    bool ok = i < text.len;
    u64 begin = i + 1;
    u64 end = text.len;
    while (ok && end > begin && text.data[end - 1] != '"') --end;  // a ud-suffix was refused by the caller
    if (ok) --end;
    if (ok && raw) {
        // R"delim( ... )delim"
        u64 open = begin;
        while (open < end && text.data[open] != '(') ++open;
        u64 delim = open - begin;
        ok = open < end && end >= open + 1 + delim + 1;
        if (ok) {
            begin = open + 1;
            end = end - delim - 1;
        }
    }
    u64 units = 0;
    for (u64 at = begin; ok && at < end;) {
        u32 code = 0;
        u8 c = static_cast<u8>(text.data[at]);
        bool from_escape = false;
        if (c == '\\' && !raw) {
            ++at;
            if (at >= end) {
                ok = false;
                break;
            }
            char e = text.data[at];
            ++at;
            from_escape = true;
            if (e == 'x') {
                while (at < end && ((text.data[at] >= '0' && text.data[at] <= '9') || (text.data[at] >= 'a' && text.data[at] <= 'f') ||
                                    (text.data[at] >= 'A' && text.data[at] <= 'F'))) {
                    ++at;
                }
            } else if (e >= '0' && e <= '7') {
                for (u32 n = 1; n < 3 && at < end && text.data[at] >= '0' && text.data[at] <= '7'; ++n) ++at;
            } else if (e == 'u' || e == 'U') {
                u32 digits = e == 'u' ? 4 : 8;
                if (at + digits > end) {
                    ok = false;
                    break;
                }
                for (u32 n = 0; n < digits; ++n) {
                    char h = text.data[at + n];
                    u32 d = h >= '0' && h <= '9' ? static_cast<u32>(h - '0') : h >= 'a' && h <= 'f' ? static_cast<u32>(h - 'a' + 10) : h >= 'A' && h <= 'F' ? static_cast<u32>(h - 'A' + 10) : 0;
                    code = code * 16 + d;
                }
                at += digits;
                from_escape = false;  // a code point, encoded like any other
            } else if (e == 'N') {
                ok = false;
                break;
            }
        } else if (c < 0x80) {
            code = c;
            ++at;
        } else {
            // A UTF-8 sequence in the source.
            u32 length = c >= 0xF0 ? 4 : c >= 0xE0 ? 3 : 2;
            code = c & (0xFFu >> (length + 1));
            for (u32 n = 1; n < length && at + n < end; ++n) code = (code << 6) | (static_cast<u8>(text.data[at + n]) & 0x3F);
            at += length;
        }
        if (from_escape) {
            units += 1;
        } else if (unit == 1) {
            units += code < 0x80 ? 1 : code < 0x800 ? 2 : code < 0x10000 ? 3 : 4;
        } else if (unit == 2) {
            units += code >= 0x10000 ? 2 : 1;
        } else {
            units += 1;
        }
    }
    temp_end(temp);
    *out = units;
    return ok;
}

// `suffixed`: nullptr to refuse a literal with a suffix of the program's own; else it is set to
// the token that has one, 0 if none does, and the type is the string's without it.
Expr string_type(Sema* s, const Node& n, u32* suffixed = nullptr) {
    // Adjacent literals are one string; a prefix on any of them is the string's.
    Builtin element = Builtin::Char;
    for (u32 t = n.tok; t < n.extra; ++t) {
        const PpToken& tok = tok_at(s, t);
        if (tok.flags & kTokHasUdSuffix) {
            if (suffixed == nullptr) return unknown();
            *suffixed = t;
        }
        switch (tok.kind) {
            case Tok::StringLiteral: break;
            case Tok::WideStringLiteral: element = Builtin::WChar; break;
            case Tok::Utf8StringLiteral: element = Builtin::Char8; break;
            case Tok::Utf16StringLiteral: element = Builtin::Char16; break;
            case Tok::Utf32StringLiteral: element = Builtin::Char32; break;
            default: return unknown();  // __FUNCTION__ and its kind
        }
    }
    u64 units = 0;
    for (u32 t = n.tok; t < n.extra; ++t) {
        u64 one = 0;
        if (!string_units(s, tok_at(s, t), builtin_size(element), &one)) return unknown();
        units += one;
    }
    Expr result = lvalue(type_array(s, type_builtin(s, element) | kQualConst, units + 1, false));
    result.is_string = element == Builtin::Char || element == Builtin::WChar || element == Builtin::Char16 || element == Builtin::Char32;
    return result;
}


// What follows "operator" in an operator function's __FUNCTION__, "/" or "()"; nullptr for a
// name that is not one of those.
static const char* operator_name_text(u32 name) {
    if (name == kNameOperatorCall) return "()";
    if (name == kNameOperatorSubscript) return "[]";
    if (name >= kNameOperatorTok && name < kNameOperatorTok + static_cast<u32>(Tok::Count)) return operator_spelling(static_cast<Tok>(name - kNameOperatorTok));
    return nullptr;
}

// A class template's instance as clang-cl prints it in __FUNCTION__, "gte::Two<struct gte::Fit<int> *, 3>":
// sema_print_type's text without the "struct " or "class " before it. 0 if it does not fit.
static u32 class_instance_text(Sema* s, u32 cls, u32 inst, char* out, u32 cap) {
    u32 len = sema_print_type_to(s, type_record(s, cls, inst), out, cap);
    if (len == 0 || len >= cap) return 0;
    const Str keys[3] = {str_lit("class "), str_lit("struct "), str_lit("union ")};
    for (const Str& key : keys) {
        if (len > key.len && std::memcmp(out, key.data, key.len) == 0) {
            std::memmove(out, out + key.len, len - key.len);
            len -= static_cast<u32>(key.len);
            break;
        }
    }
    // (Where clang-cl's printing differs: "bool", not "_Bool", and ">>" closing arguments.)
    auto ident = [](char c) { return c == '_' || (c >= '0' && c <= '9') || ((c | 0x20) >= 'a' && (c | 0x20) <= 'z'); };
    u32 to = 0;
    for (u32 from = 0; from < len;) {
        if (from + 3 <= len && std::memcmp(out + from, "> >", 3) == 0) {
            out[to++] = '>';
            from += 2;
            continue;
        }
        if (from + 5 <= len && std::memcmp(out + from, "_Bool", 5) == 0 && (from == 0 || !ident(out[from - 1])) && (from + 5 == len || !ident(out[from + 5]))) {
            std::memcpy(out + to, "bool", 4);
            to += 4;
            from += 5;
            continue;
        }
        out[to++] = out[from++];
    }
    return to;
}

// "__FUNCTION__" (qualified) or "__func__" in a member of a class template's instance.
static Str instance_member_name(Typer* t, bool qualified, u32 owner, u32 owner_inst, Str prefix, Arena* arena) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Decl& fn = p->decls.data[t->function];
    // "static gte::Fit<float>::st": the class's instance as clang-cl prints it.
    Str name = {};
    const char* op = nullptr;
    if (fn.name != 0 && fn.name < kNameSpecial) {
        name = ident_text(s, fn.name);
    } else if (fn.name == kNameConstructor || fn.name == kNameDestructor) {
        name = p->decls.data[owner].name != 0 && p->decls.data[owner].name < kNameSpecial ? ident_text(s, p->decls.data[owner].name) : Str{};
    } else {
        op = operator_name_text(fn.name);  // ("operator/", as clang-cl writes it)
    }
    if (op != nullptr) name = str_lit("operator");
    if (name.len == 0) return Str{};
    u64 start = arena->pos;
    if (qualified) {
        if (prefix.len != 0) std::memcpy(arena_push(arena, prefix.len, 1), prefix.data, prefix.len);
        char text[1024] = {};
        // (By the template's first class, which names its instances' type.)
        u32 len = class_instance_text(s, p->decls.data[s->insts.data[owner_inst].tmpl].target, owner_inst, text, sizeof(text));
        if (len == 0) {
            arena_reset_to(arena, start);
            return Str{};
        }
        std::memcpy(arena_push(arena, len + 2, 1), text, len);
        std::memcpy(reinterpret_cast<char*>(arena->base) + arena->pos - 2, "::", 2);
    }
    if (fn.name == kNameDestructor) *static_cast<char*>(arena_push(arena, 1, 1)) = '~';
    std::memcpy(arena_push(arena, name.len, 1), name.data, name.len);
    if (op != nullptr) {
        u64 op_len = std::strlen(op);
        std::memcpy(arena_push(arena, op_len, 1), op, op_len);
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

// Where "__FUNCTION__" puts the function the typer is in: the class or namespace it is a member
// of (for a member defined outside its class, the class), and what clang-cl writes before its
// name, "static " or "virtual ". Only for a function in no template, or a function template's
// function in no class template (named without its arguments, as clang-cl names it). False for
// the others, which are spelled in ways not followed. Or a member of a class template's
// instance that is in no other ("gte::Fit<float>::Fit"), whose instance is *owner_inst then,
// printed whole by class_instance_text.
bool function_name_place(Typer* t, u32* owner, Str* prefix, u32* owner_inst) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Decl& fn = p->decls.data[t->function];
    *owner_inst = 0;
    if (fn.kind != DeclKind::Function || (fn.flags & kDeclSpecialization) || t->in_template) return false;
    const Scope& scope = p->scopes.data[fn.scope];
    bool member = scope.kind == ScopeKind::Class && scope.owner != 0 && !(fn.flags & kDeclFriend);
    if (t->body_inst != 0) {
        const Inst& in = s->insts.data[t->body_inst];
        if (in.tmpl == 0) return false;
        DeclKind kind = p->decls.data[in.tmpl].kind;
        if (kind != DeclKind::ClassTemplate && !(fn.flags & kDeclTemplated)) return false;
        // (A member function template's instance is in its class's.)
        u32 class_inst = kind == DeclKind::ClassTemplate ? t->body_inst : kind == DeclKind::FunctionTemplate && member ? in.parent : 0;
        if (class_inst != 0) {
            const Inst& ci = s->insts.data[class_inst];
                    if (!member || ci.parent != 0 || ci.tmpl == 0 || p->decls.data[ci.tmpl].kind != DeclKind::ClassTemplate ||
                p->decls.data[scope.owner].parent == 0 || p->decls.data[p->decls.data[scope.owner].parent].kind != DeclKind::ClassTemplate ||
                template_key(s, p->decls.data[scope.owner].parent) != template_key(s, ci.tmpl) ||
                (ci.flags & (kInstDependent | kInstRaw))) {
                return false;
            }
            *owner_inst = class_inst;
        } else if (in.parent != 0 || kind != DeclKind::FunctionTemplate) {
            return false;
        }
    } else if ((fn.flags & kDeclTemplated) || decl_is_dependent(s, t->function)) {
        // (A member of a class template typed with no instance: what its name is there is not
        // known.)
        return false;
    }
    *owner = member ? scope.owner : fn.parent;
    // (A function template's function is in the template, which is in the namespace.)
    if (*owner != 0 && p->decls.data[*owner].kind == DeclKind::FunctionTemplate) *owner = p->decls.data[*owner].parent;
    *prefix = Str{};
    if (!member) return true;
    u32 declared = member_declaration(s, t->function, 0);
    if (is_static_member(s, declared)) {
        *prefix = str_lit("static ");
        return true;
    }
    if (fn.name == kNameConstructor) return true;
    const DeclSyntax* sx = syntax_or_null(s, declared);
    bool is_virtual = sx != nullptr && (sx->extra & (kSyntaxVirtual | kSyntaxOverride | kSyntaxFinal)) != 0;
    if (!is_virtual) {
        // (Or virtual without saying so: it overrides a virtual function of a base.)
        bool unknown = false;
        is_virtual = (function_facts(s, declared, 0, &unknown) & kFactVirtual) != 0;
        if (!is_virtual && unknown) return false;
    }
    if (is_virtual) *prefix = str_lit("virtual ");
    return true;
}

// In C, "__FUNCSIG__", "__PRETTY_FUNCTION__" and "__FUNCDNAME__" in function `fn`, as clang-cl
// spells them: "int __cdecl f(char *)", "int f(char *)" and "f". Empty for the others.
static Str c_function_name(Sema* s, u32 fn, Str spelled, Arena* arena) {
    const Parser* p = s->p;
    if (!p->lang_c || fn == 0) return Str{};
    const Decl& d = p->decls.data[fn];
    if (d.kind != DeclKind::Function || d.name == 0 || d.name >= kNameSpecial) return Str{};
    Str name = ident_text(s, d.name);
    bool signature = str_eq(spelled, str_lit("__FUNCSIG__"));
    if (!signature && !str_eq(spelled, str_lit("__PRETTY_FUNCTION__"))) {
        if (!str_eq(spelled, str_lit("__FUNCDNAME__"))) return Str{};
        return push_str(arena, name);
    }
    QualType type = decl_type(s, fn, 0);
    if (type == 0 || is_unresolved(s, type)) return Str{};
    char declarator[512];  // plain-data-ok: filled below
    u32 len = 0;
    if (signature) {
        std::memcpy(declarator, "__cdecl ", 8);
        len = 8;
    }
    if (len + name.len > sizeof(declarator)) return Str{};
    std::memcpy(declarator + len, name.data, name.len);
    len += static_cast<u32>(name.len);
    char text[2048];  // plain-data-ok: filled below
    u32 n = sema_print_declarator_to(s, type, Str{declarator, len}, text, sizeof(text));
    if (n == 0 || n == sizeof(text)) return Str{};
    return push_str(arena, Str{text, n});
}

// "__FUNCTION__", "__func__" and "L__FUNCTION__" alone: an array of as many characters as the
// name of the function the expression is in has, and one. __FUNCTION__ is the name with its
// namespaces and classes, as clang-cl has it; the other two are the name alone. Only for a
// function with a plain name, or a constructor or destructor, in named namespaces and classes
// that are not templates, and not in a lambda: the other names are spelled in ways not followed.
Expr function_name_type(Typer* t, const Node& n) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (n.extra != n.tok + 1 || kw_at(s, n.tok) != Kw::func_name) return unknown();
    Str spelled = ident_text(s, tok_at(s, n.tok).ident);
    if (p->lang_c) {
        Temp temp = temp_begin(&s->scratch);
        u64 length = c_function_name(s, t->function, spelled, &s->scratch).len;
        temp_end(temp);
        if (length != 0) return lvalue(type_array(s, type_builtin(s, Builtin::Char) | kQualConst, length + 1, false));
    }
    // (In a lambda, "__func__" and "L__FUNCTION__" are "operator()", the function it is in;
    // "__FUNCTION__" is that with the functions around it, lambda_function_name.)
    if (t->function != 0 && t->lambda_count != 0 && str_eq(spelled, str_lit("__func__"))) return lvalue(type_array(s, type_builtin(s, Builtin::Char) | kQualConst, 11, false));
    if (t->function != 0 && t->lambda_count != 0 && str_eq(spelled, str_lit("L__FUNCTION__"))) return lvalue(type_array(s, type_builtin(s, Builtin::WChar) | kQualConst, 11, false));
    if (t->function != 0 && t->lambda_count != 0 && str_eq(spelled, str_lit("__FUNCTION__"))) {
        Temp temp = temp_begin(&s->scratch);
        u64 length = lambda_function_name(t, n, &s->scratch).len;
        temp_end(temp);
        return length != 0 ? lvalue(type_array(s, type_builtin(s, Builtin::Char) | kQualConst, length + 1, false)) : unknown();
    }
    if (str_eq(spelled, str_lit("__PRETTY_FUNCTION__"))) {
        if (t->function == 0 || t->lambda_count != 0 || t->in_template) return unknown();
        Temp temp = temp_begin(&s->scratch);
        u64 length = pretty_function_text(s, t->function, t->body_inst, &s->scratch).len;
        temp_end(temp);
        return length != 0 ? lvalue(type_array(s, type_builtin(s, Builtin::Char) | kQualConst, length + 1, false)) : unknown();
    }
    if (t->function == 0 || t->lambda_count != 0) return unknown();
    bool wide = str_eq(spelled, str_lit("L__FUNCTION__"));
    bool qualified = str_eq(spelled, str_lit("__FUNCTION__"));
    if (!wide && !qualified && !str_eq(spelled, str_lit("__func__"))) return unknown();
    const Decl& fn = p->decls.data[t->function];
    u32 owner = 0;
    Str prefix = {};
    u32 owner_inst = 0;
    if (!function_name_place(t, &owner, &prefix, &owner_inst)) return unknown();
    if (owner_inst != 0) {
        Temp temp = temp_begin(&s->scratch);
        u64 length = instance_member_name(t, qualified, owner, owner_inst, prefix, &s->scratch).len;
        temp_end(temp);
        if (length == 0) return unknown();
        return lvalue(type_array(s, type_builtin(s, wide ? Builtin::WChar : Builtin::Char) | kQualConst, length + 1, false));
    }
    u64 length = qualified ? prefix.len : 0;
    if (fn.name != 0 && fn.name < kNameSpecial) {
        length += ident_text(s, fn.name).len;
    } else if (fn.name == kNameConstructor || fn.name == kNameDestructor) {
        const Decl& cls = p->decls.data[owner];
        if (cls.kind != DeclKind::Class || cls.name == 0 || cls.name >= kNameSpecial) return unknown();
        length += ident_text(s, cls.name).len + (fn.name == kNameDestructor ? 1 : 0);
    } else if (const char* op = operator_name_text(fn.name)) {
        length += 8 + std::strlen(op);  // "operator/"
    } else {
        return unknown();
    }
    for (u32 parent = owner; parent != 0; parent = p->decls.data[parent].parent) {
        const Decl& d = p->decls.data[parent];
        if (d.kind != DeclKind::Namespace && d.kind != DeclKind::Class) return unknown();
        if (d.kind == DeclKind::Namespace && d.parent == 0 && d.name == 0) break;  // the global namespace
        if (d.kind == DeclKind::Namespace && d.name == kNameAnonNamespace) {
            // (An anonymous one, as clang-cl spells it.)
            if (qualified) length += str_lit("(anonymous namespace)").len + 2;
            continue;
        }
        if (d.name == 0 || d.name >= kNameSpecial || (d.flags & (kDeclTemplated | kDeclSpecialization))) return unknown();
        if (qualified) length += ident_text(s, d.name).len + 2;
    }
    Builtin element = wide ? Builtin::WChar : Builtin::Char;
    return lvalue(type_array(s, type_builtin(s, element) | kQualConst, length + 1, false));
}


// "270.0_fdeg", "5_KiB": the literal operator for a number with a suffix of the program's own,
// called with the number as an unsigned long long or a long double. (Not the forms that take
// the characters, "operator\"\"_x(const char*)" and the template of them.)
OverloadResult number_literal_operator(Typer* t, const Node& n, bool* raw_out) {
    Sema* s = t->s;
    if (t->function == 0) return OverloadResult{};
    Temp temp = temp_begin(&s->scratch);
    Str text = pp_spelling(s->p->pp, &s->scratch, tok_at(s, n.tok));
    bool floating = false;
    u64 at = number_user_suffix(text, &floating);
    OverloadResult r = {};
    if (at != 0) {
        Expr arg = prvalue(type_builtin(s, floating ? Builtin::LongDouble : Builtin::ULongLong));
        Str suffix = Str{text.data + at, text.len - at};
        r = resolve_literal_operator(s, t->function, n.tok, suffix, &arg, 1);
        if (r.kind != Overload::Chosen && at <= 64) {
            // "template <char... Cs> operator\"\"_x()": the characters of the number (its digit
            // separators among them) as the template's arguments.
            TArg chars[64] = {};
            u32 count = 0;
            for (u64 i = 0; i < at; ++i) {
                chars[count].kind = ArgKind::Value;
                chars[count].type = type_builtin(s, Builtin::Char);
                chars[count].value = static_cast<u8>(text.data[i]);
                ++count;
            }
            OverloadResult raw = resolve_literal_operator(s, t->function, n.tok, suffix, nullptr, 0, chars, count);
            if (raw.kind == Overload::Chosen) {
                r = raw;
                if (raw_out != nullptr) *raw_out = true;
            }
        }
    }
    temp_end(temp);
    return r;
}

// "abc"_x: what the literal operator _x returns for the string's first character and its length.
OverloadResult literal_operator(Typer* t, const Node& n, QualType* array_type) {
    Sema* s = t->s;
    u32 suffixed = 0;
    Expr text = string_type(s, n, &suffixed);
    if (text.type == 0 || suffixed == 0 || t->function == 0) return OverloadResult{};
    *array_type = text.type;
    const Type array = type_of(s, text.type);
    Expr args[2] = {};
    args[0] = prvalue(type_pointer(s, array.a));
    args[1] = prvalue(type_builtin(s, Builtin::ULongLong));
    Temp temp = temp_begin(&s->scratch);
    Str spelling = pp_spelling(s->p->pp, &s->scratch, tok_at(s, suffixed));
    u64 at = spelling.len;
    while (at != 0 && spelling.data[at - 1] != '"') --at;
    OverloadResult r = resolve_literal_operator(s, t->function, suffixed, Str{spelling.data + at, spelling.len - at}, args, 2);
    temp_end(temp);
    return r;
}

Expr literal_operator_expr(Typer* t, const Node& n) {
    QualType array = 0;
    OverloadResult r = literal_operator(t, n, &array);
    return r.kind == Overload::Chosen ? r.value : unknown();
}

}  // namespace

u32 sema_template_member_definition(Sema* s, u32 var) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[var];
    outside_definitions(s);
    const u32* head = s->outside_defs.find((u64{d.scope} << 32) | d.name);
    for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
        u32 x = s->outside_list.data[at - 1].decl;
        // (Not an explicit specialization, "template <> R S<double>::r(77);", which is that
        // instance's alone: the parser does not mark one of a member.)
        if (p->decls.data[x].kind == DeclKind::Var && !(p->decls.data[x].flags & kDeclSpecialization) && member_specialization_inst(s, x) == 0) return x;
    }
    return 0;
}

// Where the suffix of a number begins, past its digits, point and exponent, if it is one of
// the program's own ("_fdeg", "ms"): 0 for none, or a suffix the language gives ("u", "f", "i64").
u64 number_user_suffix(Str text, bool* floating) {
    bool hex = text.len > 2 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X');
    bool binary = text.len > 2 && text.data[0] == '0' && (text.data[1] == 'b' || text.data[1] == 'B');
    u64 i = hex || binary ? 2 : 0;
    *floating = false;
    for (; i < text.len; ++i) {
        char c = text.data[i];
        bool digit = c >= '0' && c <= '9';
        bool hex_digit = hex && ((c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F'));
        if (c == '\'' || digit || hex_digit) continue;
        if (c == '.') {
            *floating = true;
            continue;
        }
        bool exponent = hex ? (c == 'p' || c == 'P') : (c == 'e' || c == 'E');
        if (exponent && i + 1 < text.len) {
            char d = text.data[i + 1];
            bool sign = (d == '+' || d == '-') && i + 2 < text.len && text.data[i + 2] >= '0' && text.data[i + 2] <= '9';
            if ((d >= '0' && d <= '9') || sign) {
                *floating = true;
                i += sign ? 1 : 0;
                continue;
            }
        }
        break;
    }
    if (i >= text.len || i == 0) return 0;
    Str suffix = Str{text.data + i, text.len - i};
    if (suffix.data[0] == '_') return i;
    // The language's own: "f" and "l" on a floating number, and on an integer "u", "l", "ll",
    // "z" in any mix and Microsoft's "i8" to "i64".
    if (*floating) return suffix.len == 1 && (suffix.data[0] == 'f' || suffix.data[0] == 'F' || suffix.data[0] == 'l' || suffix.data[0] == 'L') ? 0 : i;
    for (u64 k = 0; k < suffix.len; ++k) {
        char c = suffix.data[k];
        if (c == 'u' || c == 'U' || c == 'l' || c == 'L' || c == 'z' || c == 'Z') continue;
        if ((c == 'i' || c == 'I') && k + 1 < suffix.len && suffix.data[k + 1] >= '0' && suffix.data[k + 1] <= '9') return 0;
        return i;
    }
    return 0;
}

bool body_number_literal_operator(Typer* t, u32 node, u32* fn, u32* inst, bool* raw) {
    const Node n = t->s->p->nodes.data[node];
    if (n.kind != NodeKind::Number) return false;
    OverloadResult r = number_literal_operator(t, n, raw);
    if (r.kind != Overload::Chosen || r.decl == 0) return false;
    *fn = r.decl;
    *inst = r.inst;
    return true;
}

bool body_literal_operator(Typer* t, u32 node, u32* fn, u32* inst, QualType* array) {
    const Node n = t->s->p->nodes.data[node];
    if (n.kind != NodeKind::String) return false;
    OverloadResult r = literal_operator(t, n, array);
    if (r.kind != Overload::Chosen || r.decl == 0) return false;
    *fn = r.decl;
    *inst = r.inst;
    return true;
}


static QualType array_from_initializer_inner(Sema* s, u32 decl, u32 inst, QualType type);
static QualType array_from_list(Sema* s, u32 init, Env env, QualType type);

// (Asked where a pack is expanded, one element at a time: the initializer is not in that
// expansion, and expands the packs it names itself, "T Sizes[] = { TSize<Vs>... }".)
QualType array_from_initializer(Sema* s, u32 decl, u32 inst, QualType type) {
    PacksAside aside = packs_aside_begin(s);
    QualType result = array_from_initializer_inner(s, decl, inst, type);
    packs_aside_end(s, aside);
    return result;
}

// The token ranges of the expansions inside `node`'s tree, "Forward<Ts>(xs)..." inside
// "(f<Is>(Forward<Ts>(xs)...), 0)": the packs they name are theirs, not the outer one's.
static void inner_expansions(const Parser* p, u32 node, u32* firsts, u32* ends, u32* count, u32 cap, u32 depth) {
    if (node == 0 || depth > 64) return;
    for (u32 c = p->nodes.data[node].first; c != 0; c = p->nodes.data[c].next) {
        if (p->nodes.data[c].kind == NodeKind::Pack) {
            if (*count < cap) {
                firsts[*count] = first_token(p, p->nodes.data[c].first, 0);
                ends[*count] = p->nodes.data[c].tok + 1;
            }
            ++*count;
            continue;
        }
        inner_expansions(p, c, firsts, ends, count, cap, depth + 1);
    }
}

// find_packs over the tokens from `first` to `end` but for those of the expansions inside.
static bool find_outer_packs(Sema* s, u32 pattern, u32 first, u32 end, Env env, u32* packs, u32 cap, u32* found, u32* count) {
    const Parser* p = s->p;
    u32 firsts[8] = {};
    u32 ends[8] = {};
    u32 inner = 0;
    inner_expansions(p, pattern, firsts, ends, &inner, 8, 0);
    if (inner == 0 || inner > 8) return false;
    *found = 0;
    *count = 0;
    u32 at = first;
    while (at < end) {
        // The next stretch before an inner expansion begins.
        u32 stop = end;
        u32 resume = end;
        for (u32 i = 0; i < inner; ++i) {
            if (firsts[i] >= at && firsts[i] < stop) {
                stop = firsts[i];
                resume = ends[i];
            }
        }
        u32 some[8] = {};
        u32 some_found = 0;
        u32 some_count = 0;
        if (stop > at) {
            if (!find_packs(s, at, stop, env, some, 8, &some_found, &some_count) && some_found != 0) return false;
            for (u32 i = 0; i < some_found; ++i) {
                bool seen = false;
                for (u32 k = 0; k < *found; ++k) seen = seen || packs[k] == some[i];
                if (seen) continue;
                if (*found == cap || (*found != 0 && some_count != *count)) return false;
                packs[(*found)++] = some[i];
                *count = some_count;
            }
        }
        at = resume > at ? resume : at + 1;
    }
    return *found != 0;
}

// Whether the Call at `node` is of a function by name, not a template's, that returns an object
// of type `object` (or a reference to one).
static bool call_returns(Sema* s, u32 node, u32 inst, QualType object) {
    const Parser* p = s->p;
    u32 callee = p->nodes.data[node].first;
    while (callee != 0 && p->nodes.data[callee].kind == NodeKind::Paren) callee = p->nodes.data[callee].first;
    if (callee == 0) return false;
    NodeKind k = p->nodes.data[callee].kind;
    u32 fn = k == NodeKind::Name || k == NodeKind::Member ? p->nodes.data[callee].ref : 0;
    if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function || (p->decls.data[fn].flags & kDeclTemplated)) return false;
    QualType type = decl_type(s, fn, inst);
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function || ft.a == 0 || is_unresolved(s, ft.a)) return false;
    QualType result = ft.a;
    const Type rc = canonical_type(s, result);
    if (rc.kind == TypeKind::LValueRef || rc.kind == TypeKind::RValueRef) result = rc.a;
    return (canonical(s, result) & ~kQualMask) == (canonical(s, object) & ~kQualMask);
}

// An array of unknown bound, `type`, given its bound by the initializer at `init`, read in `env`.
static QualType array_from_list(Sema* s, u32 init, Env env, QualType type) {
    const Parser* p = s->p;
    u32 inst = env.inst;
    if (init == 0 || type == 0 || is_unresolved(s, type)) return type;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Array || !(c.flags & kTypeIncomplete)) return type;
    Node n = p->nodes.data[init];
    u64 bound = 0;
    const Type element = canonical_type(s, c.a);
    bool chars = element.kind == TypeKind::Builtin && builtin_is_integer(element.builtin) && builtin_size(element.builtin) <= 4 &&
                 element.builtin != Builtin::Bool;
    if (n.kind == NodeKind::InitList && chars && n.first != 0 && n.first == n.last && p->nodes.data[n.first].kind == NodeKind::String) {
        n = p->nodes.data[n.first];  // char a[] = {"abc"}
    }
    if (n.kind == NodeKind::String && chars) {
        Expr e = string_type(s, n);
        if (e.type == 0) return type;
        bound = type_of(s, e.type).b;
    } else if (n.kind == NodeKind::InitList) {
        // One element for each clause, where each clause is one element: not if braces are
        // left out around an element that is itself an array or a class.
        TypeKind kind = element.kind;
        // (Nor for a class that declares a constructor, which is no aggregate: each clause
        // makes one, "FAnsiStringView Names[] = {"a", "b"};".)
        bool whole = false;
        bool elided = false;
        bool whole_clause = false;
        u32 def = 0;
        u32 def_env = 0;
        Why def_why = Why::None;
        if (kind == TypeKind::Record && class_pattern(s, element.a, element.d, &def, &def_env, &def_why)) {
            u32 scope = p->decls.data[def].own_scope;
            whole = scope != 0 && p->names.find((u64{scope} << 32) | kNameConstructor) != nullptr;
        }
        // (A vector or a complex number is one clause too, "UV u[] = {(UV){1, 2}, ...}".)
        if (kind != TypeKind::Builtin && kind != TypeKind::Pointer && kind != TypeKind::Enum && kind != TypeKind::MemberPointer && kind != TypeKind::Vector &&
            kind != TypeKind::Complex && !whole) {
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                // ("T(x)" is one element too, and "T(xs)..." one for each.)
                u32 clause = child;
                if (p->nodes.data[clause].kind == NodeKind::Pack && p->nodes.data[clause].first != 0) clause = p->nodes.data[clause].first;
                NodeKind k = p->nodes.data[clause].kind;
                // (And a variable of the class, "SkPoint pts[] = {p0, p1};".)
                u32 named = k == NodeKind::Name ? p->nodes.data[clause].ref : 0;
                DeclKind named_kind = named != 0 ? p->decls.data[named].kind : DeclKind::None;
                if ((named_kind == DeclKind::Var || named_kind == DeclKind::Param) && !(p->decls.data[named].flags & kDeclPack)) {
                    QualType held = decl_type(s, named, inst);
                    TypeKind held_kind = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held).kind : TypeKind::Builtin;
                    if (held_kind == TypeKind::LValueRef || held_kind == TypeKind::RValueRef) held = canonical_type(s, held).a;
                    if (held != 0 && !is_unresolved(s, held) && (canonical(s, held) & ~kQualMask) == (canonical(s, c.a) & ~kQualMask)) continue;
                }
                // (A string literal for an array of characters, "const char T[][64] = {"a", "b"}".)
                u32 literal = clause;
                while (p->nodes.data[literal].kind == NodeKind::Paren && p->nodes.data[literal].first != 0) literal = p->nodes.data[literal].first;
                if (p->nodes.data[literal].kind == NodeKind::String && kind == TypeKind::Array) {
                    const Type row = canonical_type(s, element.a);
                    if (row.kind == TypeKind::Builtin && builtin_is_integer(row.builtin) && builtin_size(row.builtin) <= 4 && row.builtin != Builtin::Bool) continue;
                }
                // (A call of a function that returns the class, "FRange R[] = {Back(), Front()};".)
                if (k == NodeKind::Call && call_returns(s, clause, inst, c.a)) continue;
                // (Or of one of several overloads, chosen by the arguments: "MakeVectorRegister(+1.0f,
                // ...)" beside those of uint32 and of double. Or an element of another array, "S d2[] = {d[0]}", or a
                // member or a dereference of that class.)
                if (k != NodeKind::InitList && k != NodeKind::Construct && k != NodeKind::Designator) {
                    bool invalid = false;
                    QualType made = unevaluated_type(s, clause, env, &invalid);
                    const Type mt = made != 0 ? canonical_type(s, made) : Type{};
                    if (mt.kind == TypeKind::LValueRef || mt.kind == TypeKind::RValueRef) made = mt.a;
                    if (made != 0 && !invalid && (canonical(s, made) & ~kQualMask) == (canonical(s, c.a) & ~kQualMask)) continue;
                }
                if (k != NodeKind::InitList && k != NodeKind::Construct) {
                    elided = true;
                    continue;
                }
                whole_clause = true;
            }
            if (elided) {
                // Braces left out around each element of an array of aggregates, "A x[] = {4, 8, 12, 18};"
                // of "struct A { unsigned a; }": the initializers fill the members of one element after
                // another. (Only where every clause is such a value and the members are numbers.)
                u32 slots = 0;
                if (element.kind == TypeKind::Record) {
                    Why layout_why = Why::None;
                    const RecordLayout* layout = sema_type_layout(s, c.a, &layout_why);
                    slots = layout != nullptr ? layout->field_count : 0;
                    for (u32 f = 0; layout != nullptr && f < layout->field_count; ++f) {
                        u32 field = s->field_decls.data[layout->first_field + f];
                        QualType ft = p->decls.data[field].kind == DeclKind::Field ? decl_type(s, field, layout->inst) : 0;
                        TypeKind fk = ft != 0 && !is_unresolved(s, ft) ? canonical_type(s, ft).kind : TypeKind::Function;
                        if (fk != TypeKind::Builtin && fk != TypeKind::Pointer && fk != TypeKind::Enum) slots = 0;
                    }
                }
                u32 clauses = 0;
                for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                    NodeKind ck = p->nodes.data[child].kind;
                    if (ck == NodeKind::Pack || ck == NodeKind::Designator || ck == NodeKind::InitList) return type;
                    ++clauses;
                }
                if (whole_clause || slots == 0 || clauses == 0 || !plain_aggregate(s, c.a)) return type;
                return type_array(s, canonical(s, c.a) | qt_quals(canonical(s, type)), (clauses + slots - 1) / slots, false);
            }
        }
        for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
            NodeKind k = p->nodes.data[child].kind;
            if (k == NodeKind::Pack) {
                // "pattern...": an element for each element of the template parameter packs
                // the pattern names, in the instance.
                u32 packs[8] = {};
                u32 found = 0;
                u32 count = 0;
                u32 first = first_token(p, p->nodes.data[child].first, 0);
                if (inst == 0 || first >= p->nodes.data[child].tok) return type;
                if (!find_packs(s, first, p->nodes.data[child].tok, env, packs, 8, &found, &count) &&
                    !find_outer_packs(s, p->nodes.data[child].first, first, p->nodes.data[child].tok, env, packs, 8, &found, &count)) {
                    // (A function parameter pack, "V(vs)..." of "Ts... vs": as many as the
                    // template parameter packs its type names.)
                    bool known = false;
                    for (u32 tok = first; tok < p->nodes.data[child].tok && !known; ++tok) {
                        u32 named = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
                        if (named == 0 || p->decls.data[named].kind != DeclKind::Param || !(p->decls.data[named].flags & kDeclPack)) continue;
                        const DeclSyntax* px = syntax_or_null(s, named);
                        known = px != nullptr && px->spec_first != 0 && find_packs(s, px->spec_first, px->spec_end, env, packs, 8, &found, &count);
                    }
                    if (!known) return type;
                }
                bound += count;
                continue;
            }
            if (k == NodeKind::Designator) return type;
            ++bound;
        }
        // (An empty list in a function, "double Px[] = {};": a zero-length array, as GNU has it. Not
        // where an earlier declaration may give the bound, "T C::a[] = {};".)
        if (bound == 0 && !(env.of != 0 && (p->decls.data[env.of].flags & kDeclLocal))) return type;
    } else {
        return type;
    }
    return type_array(s, canonical(s, c.a) | qt_quals(canonical(s, type)), bound, false);
}

static QualType array_from_initializer_inner(Sema* s, u32 decl, u32 inst, QualType type) {
    return array_from_list(s, s->p->decls.data[decl].init, Env{inst, decl}, type);
}

namespace {

// ---- names ----------------------------------------------------------------------------------

Expr type_expr(Typer* t, u32 node, u32 depth);
static void forget_type(Typer* t, u32 node);
static void keep_type(Typer* t, u32 node, Expr e);

// The tokens of a declaration's declarator before its name: "&", "*", "&&" or nothing.
// Returns false if it is anything else.
// Whether a declarator's name ends it, but for attributes after it: "x [[maybe_unused]]".
static bool name_ends_declarator(Sema* s, u32 name, u32 end) {
    u32 tok = name + 1;
    // (A specialization's arguments after its name, "auto input<short> = ...": no part of its type.)
    if (tok < end && tok_is(s, tok, Tok::Less)) {
        u32 after = skip_template_args(s, tok);
        if (after == 0 || after > end) return false;
        tok = after;
    }
    while (tok + 1 < end && tok_is(s, tok, Tok::LSquare) && tok_is(s, tok + 1, Tok::LSquare)) {
        u32 depth = 0;
        u32 at = tok;
        for (; at < end; ++at) {
            if (tok_is(s, at, Tok::LSquare)) ++depth;
            if (tok_is(s, at, Tok::RSquare) && --depth == 0) break;
        }
        if (at >= end) return false;
        tok = at + 1;
    }
    return tok == end;
}

bool simple_declarator(Sema* s, u32 decl, Tok* op) {
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    u32 name = s->p->decls.data[decl].tok;
    *op = Tok::None;
    if (sx->decl_first == name) return name_ends_declarator(s, name, sx->decl_end);
    if (sx->decl_first < name && name_ends_declarator(s, name, sx->decl_end)) {
        // ("auto& __restrict x": the words between that change nothing of the type.)
        for (u32 tok = sx->decl_first + 1; tok < name; ++tok) {
            Kw k = kw_at(s, tok);
            if (k != Kw::restrict_ && k != Kw::unaligned) return false;
        }
        Tok k = tok_at(s, sx->decl_first).kind;
        if (k == Tok::Amp || k == Tok::AmpAmp || k == Tok::Star) {
            *op = k;
            return true;
        }
    }
    return false;
}

// "auto (*p)[3]", "auto (&r)[3]" and "auto (&&r)[3]": a pointer or a reference to an array of
// auto, whose bound is written. `op` is the '*', '&' or '&&'.
static bool paren_array_declarator(Sema* s, u32 decl, Tok* op) {
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    u32 name = s->p->decls.data[decl].tok;
    u32 first = sx->decl_first;
    if (name != first + 2 || !tok_is(s, first, Tok::LParen) || !tok_is(s, name + 1, Tok::RParen) || !tok_is(s, name + 2, Tok::LSquare)) return false;
    Tok k = tok_at(s, first + 1).kind;
    if (k != Tok::Star && k != Tok::Amp && k != Tok::AmpAmp) return false;
    u32 at = name + 2;
    for (u32 steps = 0; steps < 8 && at < sx->decl_end && tok_is(s, at, Tok::LSquare); ++steps) {
        u32 after = skip_group(s, at, sx->decl_end);
        if (after <= at) return false;
        at = after;
    }
    if (at != sx->decl_end) return false;
    *op = k;
    return true;
}

// "auto** x" and "auto* const x": a declarator of pointers alone, each '*' with the qualifiers
// written after it (in `quals`, the first '*' first). False for any other. (Or a reference to
// such a pointer, "auto*& x": `ref` is its '&' or '&&', else Tok::None.)
static bool pointer_declarator(Sema* s, u32 decl, u32* quals, u32* count, Tok* ref) {
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr) return false;
    u32 name = s->p->decls.data[decl].tok;
    if (sx->decl_first >= name || !name_ends_declarator(s, name, sx->decl_end)) return false;
    *count = 0;
    *ref = Tok::None;
    for (u32 tok = sx->decl_first; tok < name; ++tok) {
        if (*ref != Tok::None) return false;
        if (*count != 0 && (tok_is(s, tok, Tok::Amp) || tok_is(s, tok, Tok::AmpAmp))) {
            *ref = tok_at(s, tok).kind;
            continue;
        }
        if (tok_is(s, tok, Tok::Star)) {
            if (*count == 8) return false;
            quals[(*count)++] = 0;
            continue;
        }
        Kw k = kw_at(s, tok);
        if (*count == 0) return false;
        if (k == Kw::const_) {
            quals[*count - 1] |= kQualConst;
        } else if (k == Kw::volatile_) {
            quals[*count - 1] |= kQualVolatile;
        } else if (k != Kw::restrict_ && k != Kw::unaligned) {
            return false;
        }
    }
    return *count != 0;
}

// The range-based for statement that declares variable `decl`, or 0.
u32 range_statement_of(Sema* s, u32 decl) {
    const Parser* p = s->p;
    if (!s->range_vars_filled) {
        s->range_vars_filled = true;
        for (u32 node = 1; node < p->nodes.count; ++node) {
            const Node& n = p->nodes.data[node];
            if (n.kind != NodeKind::RangeFor) continue;
            u32 declared = (n.reserved & 1) && n.first != 0 ? p->nodes.data[n.first].next : n.first;
            if (declared == 0 || p->nodes.data[declared].kind != NodeKind::DeclStmt) continue;
            const Node& dn = p->nodes.data[declared];
            for (u32 var = dn.ref; var < dn.extra; ++var) {
                DeclKind kind = p->decls.data[var].kind;
                if ((kind == DeclKind::Var || kind == DeclKind::Decomposition) && p->decls.data[var].parent == dn.last) s->range_vars.put(var, node);
            }
        }
    }
    const u64* found = s->range_vars.find(decl);
    return found != nullptr ? static_cast<u32>(*found) : 0;
}

// What a variable declared with auto is made from: its initializer, or for the variable of a
// range-based for an element of the range.
Expr auto_source(Typer* t, u32 decl, u32 depth) {
    Sema* s = t->s;
    u32 init = s->p->decls.data[decl].init;
    if (init == 0) {
        u32 statement = range_statement_of(s, decl);
        RangeFor info = {};
        if (statement == 0 || !range_for_info(t, statement, &info, depth + 1)) return unknown();
        return info.element;
    }
    const Node in = s->p->nodes.data[init];
    if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) {
        if (in.first == 0 || in.first != in.last) return unknown();
        init = in.first;
    }
    return type_expr(t, init, depth + 1);
}

// "decltype(auto) x = init;": the variable's type, which is the initializer's as decltype has
// it: a reference for an lvalue ("(a.m)", a call that returns a reference), the type itself for
// a value. 0 if the variable is not declared so, or for an initializer that is a name or a
// member not in parentheses, whose declared type is not worked out here.
bool resolve_name(Typer* t, const Node& n, u32* decl, u32* inst);
u32 operator_name_at(Sema* s, u32 tok);
bool is_init_capture(Sema* s, u32 decl);
Expr init_capture(Typer* t, u32 decl, u32 depth);

QualType decltype_auto_variable(Typer* t, u32 decl, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, decl);
    u32 init = p->decls.data[decl].init;
    if (sx == nullptr || init == 0 || depth > 48) return 0;
    // (The specifiers end with it; before it "static", "constexpr", or a type-constraint,
    // "same_as<const I&> decltype(auto) x = ...".)
    if (sx->spec_end < sx->spec_first + 4) return 0;
    u32 tok = sx->spec_end - 4;
    if (kw_at(s, tok) != Kw::decltype_ || !tok_is(s, tok + 1, Tok::LParen) || kw_at(s, tok + 2) != Kw::auto_ || !tok_is(s, tok + 3, Tok::RParen)) return 0;
    Tok op = Tok::None;
    if (!simple_declarator(s, decl, &op) || op != Tok::None) return 0;
    const Node in = p->nodes.data[init];
    if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) {
        if (in.first == 0 || in.first != in.last) return 0;
        init = in.first;
    }
    NodeKind kind = p->nodes.data[init].kind;
    if (kind == NodeKind::Name) {
        // A variable's or a parameter's name alone: its declared type.
        u32 named = 0;
        u32 named_inst = 0;
        if (!resolve_name(t, p->nodes.data[init], &named, &named_inst)) return 0;
        DeclKind named_kind = p->decls.data[named].kind;
        if (named_kind != DeclKind::Var && named_kind != DeclKind::Param) return 0;
        if (t->lambda_count != 0 && is_init_capture(s, named)) {
            // A name an init-capture declared, "[x = x, &y = y] { decltype(auto) a = x; }": the type it was declared with, a reference for "&y = y", and no
            // "const" the lambda's call operator adds.
            Expr captured = init_capture(t, named, depth + 1);
            if (captured.type == 0 || is_unresolved(s, captured.type)) return 0;
            QualType base = canonical(s, captured.type);
            return tok_is(s, p->decls.data[named].tok - 1, Tok::Amp) ? type_reference(s, base, false) : base & ~kQualMask;
        }
        QualType declared = expr_decl_type(s, named, named_inst);
        // (Of another "decltype(auto)" variable, "decltype(auto) j = i;": what that one is.)
        if ((declared == 0 || is_unresolved(s, declared)) && named_kind == DeclKind::Var && named != decl) declared = decltype_auto_variable(t, named, depth + 1);
        return declared != 0 && !is_unresolved(s, declared) ? declared : 0;
    }
    if (kind == NodeKind::Member) {
        // A member not in parentheses, "a.i": its declared type.
        Expr object = type_expr(t, init, depth + 1);
        if (object.type == 0 || is_unresolved(s, object.type)) return 0;
        QualType declared = declared_type_of_name(t, p->nodes.data[init]);
        return declared != 0 && !is_unresolved(s, declared) ? declared : 0;
    }
    Expr e = type_expr(t, init, depth + 1);
    if (e.type == 0 || is_unresolved(s, e.type)) return 0;
    QualType type = canonical(s, e.type);
    if (e.category == kLvalue) return type_reference(s, type, false);
    if (e.category != kPrvalue) return type_reference(s, type, true);
    return canonical_type(s, type).kind == TypeKind::Record ? type : type & ~kQualMask;
}

}  // namespace

bool typed_arguments(Typer* t, u32 arg, Expr* args, u32* argc, u32 depth);

// "auto Args = {a, b...};": its type, a std::initializer_list of the first element's type; 0
// if it is not one.
QualType auto_list_variable(Typer* t, u32 decl) {
    Sema* s = t->s;
    const Parser* p = s->p;
    u32 init = p->decls.data[decl].init;
    Tok op = Tok::None;
    // ("auto x{a};" without "=" is an x of a's type, [dcl.type.auto.deduct].)
    if (init != 0 && p->nodes.data[init].kind == NodeKind::InitList && p->nodes.data[init].first != 0 && simple_declarator(s, decl, &op) && op == Tok::None &&
        p->nodes.data[init].tok != 0 && tok_is(s, p->nodes.data[init].tok - 1, Tok::Equal)) {
        u32 first = p->nodes.data[init].first;
        Expr one = {};
        if (p->nodes.data[first].kind == NodeKind::Pack) {
            PackUse use = {};
            if (body_pack_use(t, first, &use) && use.count != 0) {
                u32 before = body_pack_begin(t, use, 0);
                one = type_expr(t, p->nodes.data[first].first, 1);
                body_pack_end(t, use, before);
            }
        } else {
            one = type_expr(t, first, 1);
        }
        StrId std_name = {};
        StrId list_name = {};
        if (one.type != 0 && !is_unresolved(s, one.type) && strtab_find(&p->pp->session->idents, str_lit("std"), &std_name) &&
            strtab_find(&p->pp->session->idents, str_lit("initializer_list"), &list_name)) {
            QualType element = canonical(s, one.type) & ~kQualMask;
            const Type et = type_of(s, element);
            if (et.kind == TypeKind::Array) element = type_pointer(s, et.a);
            const u32* space = p->names.find((u64{1} << 32) | std_name.value);
            u32 ns = space != nullptr ? *space : 0;
            while (ns != 0 && p->decls.data[ns].kind != DeclKind::Namespace) ns = p->decls.data[ns].prev_named;
            const u32* found = ns != 0 && p->decls.data[ns].own_scope != 0 ? p->names.find((u64{p->decls.data[ns].own_scope} << 32) | list_name.value) : nullptr;
            u32 tmpl = found != nullptr ? *found : 0;
            while (tmpl != 0 && p->decls.data[tmpl].kind != DeclKind::ClassTemplate) tmpl = p->decls.data[tmpl].prev_named;
            if (tmpl != 0) {
                TArg arg = {};
                arg.kind = ArgKind::Type;
                arg.type = element;
                QualType list = apply_template(s, template_key(s, tmpl), 0, &arg, 1, p->decls.data[decl].tok);
                // ("const auto x = {...}" is a const list.)
                u32 quals = 0;
                const DeclSyntax* sx = syntax_or_null(s, decl);
                for (u32 tok = sx != nullptr ? sx->spec_first : 0; tok < (sx != nullptr ? sx->spec_end : 0); ++tok) {
                    if (kw_at(s, tok) == Kw::const_ || kw_at(s, tok) == Kw::constexpr_) quals = kQualConst;
                }
                if (list != 0 && !is_unresolved(s, list)) return list | quals;
            }
        }
    }
    return 0;
}

namespace {
static Expr list_argument(Typer* t, u32 node, u32 depth);
static bool lists_make_parameters(Typer* t, const OverloadResult& r, const Expr* args, const u32* list_nodes, u32 listed, u32 depth);
}  // namespace

// "T{a, b}" with a class template T: the arguments a constructor that takes a
// std::initializer_list deduces from the list, its elements all of one type (or each known,
// "{TEXT(\"bytes\"), TEXT(\"KiB\")}"). 0 if none does.
static QualType list_deduced_class(Typer* t, u32 key, u32 owner, u32 list_node, u32 tok, u32 depth) {
    Expr list = list_argument(t, list_node, depth);
    if ((!list.list_uniform && list.list_elems == 0) || list.type == 0) return 0;
    // (One element of the class's own specialization, or of a class derived from one, is a
    // copy of it, which the elements as arguments say.)
    if (list.list_count == 1 && copied_specialization(t->s, key, list.type) != 0) return 0;
    return deduce_class_arguments(t->s, key, owner, &list, 1, tok);
}

static QualType deduced_class_arguments_of(Typer* t, u32 decl, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const DeclSyntax* sx = syntax_or_null(s, decl);
    const Decl d = p->decls.data[decl];
    if (sx == nullptr || d.kind != DeclKind::Var || depth > 48 || sx->spec_end <= sx->spec_first) return 0;
    // The last of the specifiers is the template's name, with nothing after it. (With no
    // initializer, "TLess Less;": deduced from no arguments.)
    u32 name_tok = sx->spec_end - 1;
    u32 named = name_tok < p->tok_ref.count && tok_at(s, name_tok).kind == Tok::Identifier ? p->tok_ref.data[name_tok] : 0;
    // ("using std::reverse_iterator;" then "reverse_iterator I{It}": the template it names, in a
    // namespace or a block, "using ranges::ref_view;" in a function.)
    for (u32 steps = 0; steps < 4 && named != 0 && p->decls.data[named].kind == DeclKind::UsingDecl &&
                        p->scopes.data[p->decls.data[named].scope].kind != ScopeKind::Class; ++steps) {
        named = p->decls.data[named].target;
    }
    // ("template <template <class> class F> ... F f(x);": the template the instance gives F.)
    bool through_parameter = named != 0 && p->decls.data[named].kind == DeclKind::TemplateTemplateParam;
    u32 given_owner = 0;
    if (through_parameter) {
        u32 key = 0;
        if (!read_class_template_name(s, name_tok, name_tok + 1, t->env, &key, &given_owner)) return 0;
        named = key;
    }
    if (named == 0 || (p->decls.data[named].kind != DeclKind::ClassTemplate && p->decls.data[named].kind != DeclKind::AliasTemplate)) return 0;
    Tok op = Tok::None;
    if (!simple_declarator(s, decl, &op) || op != Tok::None) return 0;
    Expr args[kMaxCallArgs] = {};
    u32 argc = 0;
    const Node in = p->nodes.data[d.init];
    bool outside = false;
    u32 owner = through_parameter ? given_owner : owner_inst(s, named, t->env.inst, &outside);
    if (outside) return 0;
    if (d.init != 0 && in.kind == NodeKind::InitList && in.first != 0) {
        // "TArray A{X::StaticStruct()}": first as the list, which a constructor that takes a
        // std::initializer_list deduces from, [over.match.class.deduct].
        if (QualType listed = list_deduced_class(t, template_key(s, named), owner, d.init, name_tok, depth); listed != 0) return listed;
    }
    if (d.init != 0 && (in.kind == NodeKind::ParenInit || in.kind == NodeKind::InitList)) {
        for (u32 arg = in.first; arg != 0; arg = p->nodes.data[arg].next) {
            // (A list in braces in parentheses, "TArray Ids({A, B})": an argument as a list,
            // which a guide's std::initializer_list parameter deduces from.)
            if (p->nodes.data[arg].kind == NodeKind::InitList && in.kind == NodeKind::ParenInit && argc < kMaxCallArgs) {
                args[argc] = list_argument(t, arg, depth);
                if (args[argc++].type == 0) return 0;
                continue;
            }
            if (p->nodes.data[arg].kind == NodeKind::InitList || !typed_arguments(t, arg, args, &argc, depth)) return 0;
        }
    } else if (d.init != 0) {
        args[0] = type_expr(t, d.init, depth + 1);
        if (args[argc++].type == 0) return 0;
    } else if (range_statement_of(s, decl) != 0) {
        // "for (TObjectPtr Texture : Textures)": deduced from an element of the range.
        args[0] = auto_source(t, decl, depth + 1);
        if (args[argc++].type == 0) return 0;
    }
    return deduce_class_arguments(s, template_key(s, named), owner, args, argc, name_tok);
}

// "constexpr std::array a = {...};": the class its arguments deduce, const where the declaration
// says "const" or "constexpr" (the variable is an object of the deduced type, not a placeholder).
QualType deduced_class_variable(Typer* t, u32 decl, u32 depth) {
    QualType made = deduced_class_arguments_of(t, decl, depth);
    if (made == 0 || is_unresolved(t->s, made)) return made;
    const DeclSyntax* sx = syntax_or_null(t->s, decl);
    u32 quals = 0;
    for (u32 tok = sx != nullptr ? sx->spec_first : 0; tok < (sx != nullptr ? sx->spec_end : 0); ++tok) {
        if (kw_at(t->s, tok) == Kw::const_ || kw_at(t->s, tok) == Kw::constexpr_) quals = kQualConst;
    }
    return made | quals;
}

namespace {

// "auto x = init;": the variable's type, deduced from the initializer for the simple forms.
Expr auto_variable(Typer* t, u32 decl, u32 depth) {
    Sema* s = t->s;
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr || depth > 48) return unknown();
    if (t->pack_at != 0 && (t->lambda_count == 0 || s->p->decls.data[decl].tok < s->p->nodes.data[t->lambdas[t->lambda_count - 1]].tok)) {
        // (Named inside "pattern...", one declared before it, "auto L = MakeTuple(f<I>()...);
        // ... g(L.Get<I>())...": its initializer is read with the whole packs, not with the
        // element being typed.)
        Typer outside = *t;
        outside.pack_at = 0;
        PacksAside kept = packs_aside_begin(s);
        Expr value = auto_variable(&outside, decl, depth + 1);
        packs_aside_end(s, kept);
        return value;
    }
    // Only "auto", "const auto" and "volatile auto", constrained or not ("const std::same_as<int> auto").
    u32 quals = 0;
    bool is_auto = false;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        if (tok_is(s, tok, Tok::LSquare) && tok + 1 < sx->spec_end && tok_is(s, tok + 1, Tok::LSquare)) {
            // (An attribute, "[[maybe_unused]] constexpr auto x = ...;": nothing of the type.)
            tok = skip_attribute(s, tok, sx->spec_end) - 1;
            continue;
        }
        Kw k = kw_at(s, tok);
        u32 named = tok_at(s, tok).kind == Tok::Identifier ? s->p->tok_ref.data[tok] : 0;
        if (k == Kw::auto_ && !is_auto) {
            is_auto = true;
        } else if (!is_auto && tok_at(s, tok).kind == Tok::ColonColon) {
            continue;  // (of a concept's name, "N::C auto")
        } else if (!is_auto && named != 0 && (s->p->decls.data[named].kind == DeclKind::Namespace || s->p->decls.data[named].kind == DeclKind::NamespaceAlias) && tok + 1 < sx->spec_end && tok_is(s, tok + 1, Tok::ColonColon)) {
            continue;
        } else if (!is_auto && named_concept(s->p, named) != 0) {
            // (Whether the value satisfies the constraint is not checked here.)
            if (tok + 1 < sx->spec_end && tok_is(s, tok + 1, Tok::Less)) {
                u32 after = skip_template_args(s, tok + 1);
                if (after == 0 || after > sx->spec_end) return unknown();
                tok = after - 1;
            }
        } else if (k == Kw::const_) {
            quals |= kQualConst;
        } else if (k == Kw::volatile_) {
            quals |= kQualVolatile;
        } else if (k == Kw::static_ || k == Kw::constexpr_ || k == Kw::inline_) {
            if (k == Kw::constexpr_) quals |= kQualConst;
        } else {
            return unknown();
        }
    }
    Tok op = Tok::None;
    u32 star_quals[8] = {};
    u32 stars = 0;
    if (!is_auto) return unknown();
    bool member_pointer = false;
    Tok paren_op = Tok::None;
    if (!simple_declarator(s, decl, &op) && paren_array_declarator(s, decl, &paren_op)) {
        // "auto (*p)[3] = &a;", "auto (&r)[3] = a;": the initializer's own type, if it is the pointer
        // to an array or the array. (The pointer or reference is made by body_auto_type.)
        if (quals != 0) return unknown();
        Expr source = auto_source(t, decl, depth);
        if (source.type == 0) return unknown();
        const Type sc = canonical_type(s, source.type);
        if (paren_op == Tok::Star ? !(sc.kind == TypeKind::Pointer && canonical_type(s, sc.a).kind == TypeKind::Array) : sc.kind != TypeKind::Array) return unknown();
        return lvalue(source.type);
    }
    if (!simple_declarator(s, decl, &op)) {
        Tok ref = Tok::None;
        if (!pointer_declarator(s, decl, star_quals, &stars, &ref)) {
            // "auto A::*p = &A::m;" and "auto (A::*p)(int) = &A::f;": a pointer to member, the
            // initializer's own type (the written parameters are the ones it has).
            u32 name = s->p->decls.data[decl].tok;
            for (u32 tok = sx->decl_first; tok < name && tok + 1 < sx->decl_end; ++tok) {
                if (tok_is(s, tok, Tok::ColonColon) && tok_is(s, tok + 1, Tok::Star)) member_pointer = true;
            }
            if (!member_pointer) return unknown();
        }
        op = Tok::Star;
    }
    Expr e = auto_source(t, decl, depth);
    if (e.type == 0) return unknown();
    const Type c = canonical_type(s, e.type);
    if (member_pointer) {
        if (c.kind != TypeKind::MemberPointer) return unknown();
        return lvalue((canonical(s, e.type) & ~kQualMask) | quals);
    }
    if (stars != 0) {
        // Pointers as many as written: what the innermost points to, qualified as "const auto"
        // says, and each pointer with the qualifiers written after its '*' (and, below the
        // variable's own, those the value's pointers have).
        QualType level = c.kind == TypeKind::Array ? type_pointer(s, c.a) : canonical(s, e.type) & ~kQualMask;
        u32 level_quals[8] = {};
        for (u32 i = 0; i < stars; ++i) {
            const Type lc = type_of(s, level);
            if (lc.kind != TypeKind::Pointer) return unknown();
            level = canonical(s, lc.a);
            level_quals[i] = qt_quals(level);  // (of what pointer i points to)
        }
        QualType made = add_quals(s, level, quals);
        for (u32 k = 0; k < stars; ++k) {
            // ('*' k is pointer stars - 1 - k from the variable, which points to `made`.)
            u32 at = stars - 1 - k;
            made = type_pointer(s, made) | star_quals[k] | (at != 0 ? level_quals[at - 1] : 0u);
        }
        return lvalue(made);
    }
    switch (op) {
        case Tok::None: {
            // By value: arrays and functions decay, top-level qualifiers go. (A structured
            // binding's object is a copy of an array, [dcl.struct.bind].)
            QualType type = e.type & ~kQualMask;
            if (c.kind == TypeKind::Array && s->p->decls.data[decl].kind != DeclKind::Decomposition) type = type_pointer(s, c.a);
            if (c.kind == TypeKind::Function) type = type_pointer(s, e.type & ~kQualMask);
            return lvalue(type | quals);
        }
        case Tok::Amp:
            if (e.category != kLvalue && !(quals & kQualConst)) return unknown();
            return lvalue(add_quals(s, e.type, quals));
        case Tok::AmpAmp:
            if (quals != 0) return unknown();
            return lvalue(e.type);
        case Tok::Star: {
            QualType pointer = c.kind == TypeKind::Array ? type_pointer(s, c.a) : e.type;
            const Type pc = canonical_type(s, pointer);
            if (pc.kind != TypeKind::Pointer) return unknown();
            return lvalue(type_pointer(s, add_quals(s, pc.a, quals)));
        }
        default: return unknown();
    }
}

// A field named in the class it belongs to, or through an object: its type with the object's
// qualifiers, unless it is mutable or a reference.
Expr field_expr(Sema* s, u32 field, u32 inst, u32 object_quals) {
    QualType type = expr_decl_type(s, field, inst);
    if (type == 0 || is_unresolved(s, type)) return unknown();
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) return lvalue(canonical(s, c.a));
    bool is_mutable = false;
    const DeclSyntax* sx = syntax_or_null(s, field);
    for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end; ++tok) {
        if (kw_at(s, tok) == Kw::mutable_) is_mutable = true;
    }
    Expr e = lvalue(add_quals(s, canonical(s, type), is_mutable ? (object_quals & kQualVolatile) : (object_quals & (kQualConst | kQualVolatile))));
    if (sx != nullptr && sx->extra != 0) {
        Value width = {};
        Why why = Why::None;
        if (!eval_node(s, sx->extra, Env{inst, field}, &width, &why)) return unknown();
        e.bit_width = static_cast<u8>(min_of<u64>(width.bits, 254) + 1);
    }
    return e;
}

// ---- lambdas --------------------------------------------------------------------------------

// How the lambda at Node `lambda` captures the variable named `name`: 0 not at all, 1 by copy,
// 2 by reference. From its capture list, "[=, &x, y]".
u32 capture_mode(Sema* s, u32 lambda, u32 name) {
    u32 open = s->p->nodes.data[lambda].tok;
    u32 end = skip_group(s, open, s->p->toks.count);
    u32 by_default = 0;
    for (u32 tok = open + 1; tok + 1 < end; ++tok) {
        const PpToken& t = tok_at(s, tok);
        bool starts = tok == open + 1 || tok_is(s, tok - 1, Tok::Comma);
        Tok next = tok_at(s, tok + 1).kind;
        if (starts && (t.kind == Tok::Amp || t.kind == Tok::Equal) && (next == Tok::Comma || next == Tok::RSquare)) {
            by_default = t.kind == Tok::Amp ? 2 : 1;
            continue;
        }
        if (t.kind == Tok::LParen || t.kind == Tok::LBrace || t.kind == Tok::LSquare) {
            tok = skip_group(s, tok, end) - 1;  // an init-capture's initializer
            continue;
        }
        if (t.kind == Tok::Equal) {
            // "x = init": on to the next capture.
            for (++tok; tok + 1 < end; ++tok) {
                Tok k = tok_at(s, tok).kind;
                if (k == Tok::LParen || k == Tok::LBrace || k == Tok::LSquare) {
                    tok = skip_group(s, tok, end) - 1;
                } else if (k == Tok::Less) {
                    u32 after = skip_template_args(s, tok);
                    if (after != 0 && after < end) tok = after - 1;
                } else if (k == Tok::Comma) {
                    break;
                }
            }
            continue;
        }
        if (t.kind != Tok::Identifier || t.reserved != 0 || t.ident != name) continue;
        if (next == Tok::Equal || next == Tok::LBrace || next == Tok::LParen) continue;  // an init-capture of that name
        return tok_is(s, tok - 1, Tok::Amp) ? 2 : 1;
    }
    return by_default;
}

// Whether the lambda's specifiers (after its parameters, before its body) say `keyword`.
static bool lambda_says(Sema* s, u32 lambda, Kw keyword) {
    u32 tok = skip_group(s, s->p->nodes.data[lambda].tok, s->p->toks.count);
    u32 limit = s->p->toks.count;
    if (tok < limit && tok_is(s, tok, Tok::Less)) {
        u32 after = skip_template_args(s, tok);
        if (after != 0) tok = after;
    }
    if (tok < limit && tok_is(s, tok, Tok::LParen)) tok = skip_group(s, tok, limit);
    for (u32 steps = 0; tok < limit && steps < 64; ++tok, ++steps) {
        const PpToken& t = tok_at(s, tok);
        if (t.kind == Tok::LBrace || t.kind == Tok::Arrow) return false;
        if (kw_of(t) == keyword) return true;
        if (t.kind == Tok::LParen || t.kind == Tok::LSquare) tok = skip_group(s, tok, limit) - 1;
    }
    return false;
}

// Whether the lambda is declared mutable: its call operator is then not const.
bool lambda_is_mutable(Sema* s, u32 lambda) {
    u32 tok = skip_group(s, s->p->nodes.data[lambda].tok, s->p->toks.count);
    u32 limit = s->p->toks.count;
    if (tok < limit && tok_is(s, tok, Tok::Less)) {
        u32 after = skip_template_args(s, tok);
        if (after != 0) tok = after;
    }
    if (tok < limit && tok_is(s, tok, Tok::LParen)) tok = skip_group(s, tok, limit);
    for (u32 steps = 0; tok < limit && steps < 64; ++tok, ++steps) {
        const PpToken& t = tok_at(s, tok);
        if (t.kind == Tok::LBrace || t.kind == Tok::Arrow) return false;
        if (kw_of(t) == Kw::mutable_) return true;
        if (t.kind == Tok::LParen || t.kind == Tok::LSquare) tok = skip_group(s, tok, limit) - 1;
    }
    return false;
}

// A local variable or parameter named inside lambdas it was declared outside of: what the
// name is there. Captured by copy, it names the closure's copy, which is const unless the
// lambda is mutable; captured by reference, or not captured, the variable itself. `from` is
// the first of the typer's lambdas to look at.
Expr captured(Typer* t, u32 decl, Expr e, u32 from) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (e.type == 0 || from >= t->lambda_count) return e;
    const Decl& d = p->decls.data[decl];
    if (!(d.flags & kDeclLocal) || d.name == 0 || d.name >= kNameSpecial) return e;
    // A static local is not captured.
    const DeclSyntax* sx = syntax_or_null(s, decl);
    for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < sx->spec_end; ++tok) {
        Kw k = kw_at(s, tok);
        if (k == Kw::static_ || k == Kw::extern_ || k == Kw::thread_local_) return e;
    }
    // (The innermost lambda that copies it decides: one inside a mutable lambda's copy, by copy
    // or by reference, is not const though a lambda around that one sees its own copy as const,
    // "[Back]() mutable { [&] { Defer(Back); }(); }" in a lambda that is not mutable.)
    for (u32 i = t->lambda_count; i > from; --i) {
        u32 lambda = t->lambdas[i - 1];
        if (d.tok > p->nodes.data[lambda].tok) break;  // declared inside it
        if (capture_mode(s, lambda, d.name) != 1) continue;
        if (!lambda_is_mutable(s, lambda)) {
            e.type = add_quals(s, e.type, kQualConst);
            e.bit_width = 0;
        }
        break;
    }
    return e;
}

// "[x = init]" and "[&x = init]": whether a variable is one a lambda's capture list declares.
bool is_init_capture(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var || d.init == 0) return false;
    const Scope& scope = p->scopes.data[d.scope];
    if (scope.kind != ScopeKind::Function || scope.owner != 0 || scope.reserved == kScopeOfLambda) return false;
    const DeclSyntax* sx = syntax_or_null(s, decl);
    return sx == nullptr || (sx->spec_first == 0 && sx->decl_end == 0);
}

Expr init_capture(Typer* t, u32 decl, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    // The lambda that declares it: the innermost one that starts before it.
    u32 owner = t->lambda_count;
    for (u32 i = 0; i < t->lambda_count; ++i) {
        if (p->nodes.data[t->lambdas[i]].tok < d.tok) owner = i;
    }
    if (owner == t->lambda_count || depth > 48) return unknown();
    // Its initializer is an expression of what is around that lambda.
    Typer outer = *t;
    outer.lambda_count = owner;
    u32 init = d.init;
    const Node in = p->nodes.data[init];
    if (in.kind == NodeKind::InitList || in.kind == NodeKind::ParenInit) {
        if (in.first == 0 || in.first != in.last) return unknown();
        init = in.first;
    }
    Expr e = type_expr(&outer, init, depth + 1);
    if (e.type == 0) return unknown();
    Expr result = unknown();
    if (tok_is(s, d.tok - 1, Tok::Amp)) {
        result = lvalue(canonical(s, e.type));
    } else {
        const Type c = canonical_type(s, e.type);
        QualType type = canonical(s, e.type) & ~kQualMask;
        if (c.kind == TypeKind::Array) type = type_pointer(s, c.a);
        if (c.kind == TypeKind::Function) type = type_pointer(s, type);
        // (Const unless the lambda is mutable, or the innermost lambda inside it that copies it
        // is: see captured.)
        u32 copier = owner;
        for (u32 i = t->lambda_count; i > owner + 1; --i) {
            if (capture_mode(s, t->lambdas[i - 1], d.name) == 1) {
                copier = i - 1;
                break;
            }
        }
        if (!lambda_is_mutable(s, t->lambdas[copier])) type = add_quals(s, type, kQualConst);
        return lvalue(type);
    }
    return captured(t, decl, result, owner + 1);
}

// The first "return" of a lambda's body that returns a value, not looking inside lambdas
// nested in it, nor in the branch of an "if constexpr" that is not taken where the condition
// has a value in `env`: *found is set if a return is found at all. Returns the returned
// expression, or 0.
u32 first_return(Sema* s, Env env, u32 node, bool* found, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 64) return 0;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Lambda) return 0;
    if (n.kind == NodeKind::Return) {
        *found = true;
        return n.first;
    }
    switch (n.kind) {
        case NodeKind::Compound: case NodeKind::If: case NodeKind::Switch: case NodeKind::While: case NodeKind::Do: case NodeKind::For:
        case NodeKind::RangeFor: case NodeKind::Label: case NodeKind::Case: case NodeKind::Default: case NodeKind::Try: case NodeKind::Handler:
        case NodeKind::SehTry: case NodeKind::SehExcept: case NodeKind::SehFinally:
            break;
        default: return 0;  // an expression or a declaration: no statement inside
    }
    u32 skipped = 0;  // the branch not taken
    if (n.kind == NodeKind::If && n.op == 1) {
        u32 condition = (n.reserved & 1) && n.first != 0 ? p->nodes.data[n.first].next : n.first;
        u32 taken = condition != 0 ? p->nodes.data[condition].next : 0;
        Value value = {};
        Why why = Why::None;
        if (taken != 0 && p->nodes.data[condition].kind != NodeKind::DeclStmt && eval_node(s, condition, env, &value, &why)) {
            skipped = value.bits != 0 ? p->nodes.data[taken].next : taken;
        }
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (child == skipped) continue;
        NodeKind kind = p->nodes.data[child].kind;
        bool statement = kind == NodeKind::Compound || kind == NodeKind::If || kind == NodeKind::Switch || kind == NodeKind::While ||
                         kind == NodeKind::Do || kind == NodeKind::For || kind == NodeKind::RangeFor || kind == NodeKind::Label ||
                         kind == NodeKind::Case || kind == NodeKind::Default || kind == NodeKind::Try || kind == NodeKind::Handler ||
                         kind == NodeKind::SehTry || kind == NodeKind::SehExcept || kind == NodeKind::SehFinally || kind == NodeKind::Return;
        if (!statement) continue;
        u32 value = first_return(s, env, child, found, depth + 1);
        if (value != 0) return value;
    }
    return 0;
}

// In the body of the lambda at `lambda`, called with parameters of the types `bound`: its
// "auto" parameters are of those types.
// The lambda's parameter pack ("auto&&... Values", its last parameter; or "const Ts&... In"
// of the enclosing template's pack, which others may follow); 0 if it has none.
u32 lambda_pack_param(Sema* s, u32 lambda) {
    const Parser* p = s->p;
    const Node n = p->nodes.data[lambda];
    for (u32 param = n.ref, i = 0; param != 0 && i < n.op; param = p->decls.data[param].next, ++i) {
        if (p->decls.data[param].flags & kDeclPack) return param;
    }
    return 0;
}


}  // namespace

// Whether the lambda's parameters end in a C ellipsis, "[X](...) { return X; }" (Sequencer's
// FChannelGroupModel tooltip): it takes any number of arguments past its own.
// Whether the lambda is declared consteval: a call of it is a constant evaluation.
bool lambda_is_consteval(Sema* s, u32 lambda) { return lambda_says(s, lambda, Kw::consteval_); }

bool lambda_c_variadic(Sema* s, u32 lambda) {
    const Parser* p = s->p;
    const Node& n = p->nodes.data[lambda];
    if (lambda_pack_param(s, lambda) != 0) return false;
    u32 tok = tok_is(s, n.tok, Tok::LSquare) ? skip_group(s, n.tok, p->toks.count) : 0;
    if (tok != 0 && tok_is(s, tok, Tok::Less)) {
        // (Its own template parameters, "[]<typename T>(...)".)
        u32 depth = 0;
        for (; tok < p->toks.count; ++tok) {
            if (tok_is(s, tok, Tok::Less)) ++depth;
            if (tok_is(s, tok, Tok::Greater) && --depth == 0) break;
        }
        ++tok;
    }
    if (tok == 0 || tok >= p->toks.count || !tok_is(s, tok, Tok::LParen)) return false;
    u32 close = skip_group(s, tok, p->toks.count);
    return close > tok + 1 && tok_is(s, close - 1, Tok::RParen) && tok_is(s, close - 2, Tok::Ellipsis);
}

// The template parameters of the lambda's own ("[]<typename C>(Base<C>& Line)") that its
// parameters' types name, up to `cap`: how many. Types (packs of them only where no parameter
// pack of its own takes them), and values, packs too ("[]<uint32... I>(TIntegerSequence<uint32, I...>)").
u32 lambda_own_params(Sema* s, u32 lambda, u32* out, u32 cap) {
    const Parser* p = s->p;
    const Node n = p->nodes.data[lambda];
    if (n.ref == 0) return 0;
    u32 count = 0;
    for (u32 param = n.ref, i = 0; param != 0 && i < n.op; param = p->decls.data[param].next, ++i) {
        const DeclSyntax* sx = syntax_or_null(s, param);
        if (sx == nullptr) continue;
        u32 end = sx->decl_end > sx->spec_end ? sx->decl_end : sx->spec_end;
        // (A pack of types in the type of a parameter that is no pack, "[]<class F, class... R>
        // (L<F, R...>)", too: the type deduces it whole.)
        bool own_pack = (p->decls.data[param].flags & kDeclPack) != 0;
        for (u32 tok = sx->spec_first; tok < end; ++tok) {
            u32 named = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
            if (named == 0) continue;
            DeclKind kind = p->decls.data[named].kind;
            if (kind != DeclKind::TemplateValueParam && (kind != DeclKind::TemplateTypeParam || ((p->decls.data[named].flags & kDeclPack) && own_pack))) continue;
            // (Declared between the "[" and the parameters: the lambda's own.)
            u32 at = p->decls.data[named].tok;
            if (at <= n.tok || at >= p->decls.data[n.ref].tok) continue;
            bool have = false;
            for (u32 k = 0; k < count && !have; ++k) have = out[k] == named;
            if (!have && count < cap) out[count++] = named;
        }
    }
    return count;
}

namespace {

// The template parameters of the lambda's own, "[]<typename S, typename P>()", in the order
// written, up to `cap`: how many. 0 if it has none that it names, a template, or a pack before
// another.
// (Found by one named in it: they are declared one after another.)
u32 lambda_template_params(Sema* s, u32 lambda, u32* out, u32 cap) {
    const Parser* p = s->p;
    const Node n = p->nodes.data[lambda];
    u32 limit = p->toks.count;
    u32 less = skip_group(s, n.tok, limit);
    if (less >= limit || !tok_is(s, less, Tok::Less) || n.last == 0 || p->nodes.data[n.last].kind != NodeKind::Compound) return 0;
    // (The list's end: its '>', past what is in parentheses.)
    u32 after = 0;
    for (u32 tok = less, depth = 0; tok < limit && after == 0; ++tok) {
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::LParen) tok = skip_group(s, tok, limit) - 1;
        if (kind == Tok::Less) ++depth;
        if (u32 closed = angles_closed(tok_at(s, tok)); closed != 0) {
            if (depth <= closed) after = tok + 1;
            depth -= closed < depth ? closed : depth;
        }
        if (kind == Tok::LBrace || kind == Tok::Semi) break;
    }
    if (after == 0) return 0;
    u32 end = skip_group(s, p->nodes.data[n.last].tok, limit);
    auto own = [&](u32 decl) {
        const Decl& d = p->decls.data[decl];
        bool kind = d.kind == DeclKind::TemplateTypeParam || d.kind == DeclKind::TemplateValueParam || d.kind == DeclKind::TemplateTemplateParam;
        return kind && d.tok > less && d.tok < after;
    };
    u32 named = 0;
    for (u32 tok = after; tok < end && named == 0; ++tok) {
        u32 ref = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (ref != 0 && own(ref)) named = ref;
    }
    u32 first = named;
    while (first > 1 && own(first - 1)) --first;
    u32 count = 0;
    for (u32 x = first; x < p->decls.count && own(x); ++x) {
        // (A pack only as the last, "[]<typename... T>()": the arguments from there on.)
        bool pack = (p->decls.data[x].flags & kDeclPack) != 0;
        if (p->decls.data[x].kind == DeclKind::TemplateTemplateParam || (pack && own(x + 1)) || count == cap) return 0;
        out[count++] = x;
    }
    return count;
}

// The arguments written for a call of a lambda with template parameters of its own
// (Sema::explicit_own), mixed into the hash a call's types make.
u64 explicit_variant(Sema* s, const TArg* args, u32 count, u64 variant) {
    if (count == 0) return variant;
    if (variant == 0) variant = 0x9E3779B97F4A7C15ull;
    for (u32 i = 0; i < count; ++i) {
        u64 type = args[i].type != 0 ? canonical(s, args[i].type) : 0;
        variant = hash_u64(variant ^ type ^ 0x5851F42D4C957F2Dull);
        if (args[i].kind == ArgKind::Value) variant = hash_u64(variant ^ args[i].value ^ 0x2545F4914F6CDD1Dull);
    }
    variant = hash_u64(variant ^ (u64{count} << 40));
    return variant != 0 ? variant : 1;
}

// Parameter `param` of a lambda with template parameters of its own, `own` deduced as `slots`
// tell: its type, read with them. 0 if that is not told.
QualType own_param_type(Sema* s, u32 param, Env env, const u32* own, const TArg* slots, u32 count) {
    const DeclSyntax* sx = syntax_or_null(s, param);
    Tok op = Tok::None;
    // (One with no name and no declarator, "(TIntegerSequence<uint32, I...>)", is its type alone.)
    bool bare = sx != nullptr && s->p->decls.data[param].name == 0 && sx->decl_end == sx->decl_first;
    if (sx == nullptr) return 0;
    bool simple = bare || simple_declarator(s, param, &op);
    u32 pushed = 0;
    for (u32 i = 0; i < count; ++i) {
        if (slots[i].kind == ArgKind::None) continue;
        PackSub sub = {};
        sub.param = own[i];
        sub.arg = slots[i];
        s->pack_subs.push(sub);
        ++pushed;
    }
    // (Any other declarator, "PropType (FMeta::*Member)": the whole declaration, read with them.)
    QualType type = simple ? read_type_id(s, sx->spec_first, sx->spec_end, env) : decl_type_fresh(s, param, env.inst);
    s->pack_subs.truncate(s->pack_subs.count - pushed);
    if (type == 0 || is_unresolved(s, type)) return 0;
    if (op == Tok::Star) return type_pointer(s, type);
    if (op == Tok::Amp || op == Tok::AmpAmp) return type_reference(s, type, op == Tok::AmpAmp);
    return type;
}

// A pack of the lambda's own types its parameter pack is declared with, "[]<typename... T>(T&&...
// Args)": an element of it from each of the `count` arguments the parameters take, so that
// "Forward<T>(Args)..." reads them. (Left unbound where they do not tell it.)
static void bind_own_type_pack(Typer* inner, u32 lambda, u32 param, const QualType* bound, u32 count) {
    Sema* s = inner->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[lambda];
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr || inner->own_value_count == 4 || count > kMaxCallArgs) return;
    u32 own = 0;
    u32 end = sx->decl_end > sx->spec_end ? sx->decl_end : sx->spec_end;
    for (u32 tok = sx->spec_first; tok < end && own == 0; ++tok) {
        u32 named = tok_at(s, tok).kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (named == 0 || p->decls.data[named].kind != DeclKind::TemplateTypeParam || !(p->decls.data[named].flags & kDeclPack)) continue;
        u32 at = p->decls.data[named].tok;
        if (at > n.tok && at < p->decls.data[n.ref].tok) own = named;
    }
    if (own == 0) return;
    QualType declared = expr_decl_type(s, param, inner->body_inst != 0 ? inner->env.inst : 0);
    if (declared == 0 || !is_unresolved(s, declared)) return;
    TArg elements[kMaxCallArgs] = {};
    for (u32 k = 0; k < count; ++k) {
        TArg one = {};
        Expr given = of_declared(s, bound[k], false);
        if (given.type == 0 || !deduce_own_params(s, &own, 1, declared, &given, 0, &one)) return;
        if (one.kind == ArgKind::Pack && static_cast<u32>(one.value) == 1) one = s->targs.data[one.value >> 32];
        if (one.kind != ArgKind::Type) return;
        elements[k] = one;
    }
    TArg pack = {};
    pack.kind = ArgKind::Pack;
    pack.value = (u64{s->targs.count} << 32) | count;
    s->targs.append(elements, count);
    inner->own_values[inner->own_value_count] = own;
    inner->own_value_args[inner->own_value_count++] = pack;
}

void bind_auto_params(Typer* inner, u32 lambda, const QualType* bound, u64 variant, u32 bound_count) {
    Sema* s = inner->s;
    const Parser* p = s->p;
    u32 first = inner->auto_count;
    const Node n = p->nodes.data[lambda];
    for (u32 param = n.ref, i = 0; param != 0 && i < n.op; param = p->decls.data[param].next, ++i) {
        if (p->decls.data[param].flags & kDeclPack) {
            // "auto&&... Values": the arguments from here on, one element each (but for those of
            // the parameters after it, "const Ts&... In, const N& Next").
            u32 after = n.op - i - 1;
            u32 elements = bound_count > i + after ? bound_count - i - after : 0;
            inner->auto_pack = param;
            inner->auto_pack_types = s->type_lists.count;
            inner->auto_pack_count = elements;
            for (u32 k = i; k < i + elements; ++k) s->type_lists.push(bound[k]);
            bind_own_type_pack(inner, lambda, param, bound + i, elements);
            if (after == 0) break;
            // (The parameters after it take the arguments after its elements.)
            u32 shift = elements;
            for (param = p->decls.data[param].next, ++i; param != 0 && i < n.op; param = p->decls.data[param].next, ++i) {
                QualType later = expr_decl_type(s, param, inner->body_inst != 0 ? inner->env.inst : 0);
                if (later != 0 && !is_unresolved(s, later)) continue;
                if (inner->auto_count == kMaxAutoBound || i - 1 + shift >= bound_count) break;
                inner->auto_params[inner->auto_count] = param;
                inner->auto_types[inner->auto_count++] = bound[i - 1 + shift];
            }
            break;
        }
        QualType type = expr_decl_type(s, param, inner->body_inst != 0 ? inner->env.inst : 0);
        if (type != 0 && !is_unresolved(s, type)) continue;
        if (inner->auto_count == kMaxAutoBound) break;
        inner->auto_params[inner->auto_count] = param;
        inner->auto_types[inner->auto_count++] = bound[i];
    }
    // Template parameters of its own, "[]<typename C>(Base<C>& Line)": what those types make them.
    u32 own[8] = {};
    u32 own_count = lambda_own_params(s, lambda, own, 8);
    if (own_count != 0) {
        TArg slots[8] = {};
        bool fits = true;
        for (u32 param = n.ref, i = 0; param != 0 && i < n.op && i < bound_count && fits; param = p->decls.data[param].next, ++i) {
            if (p->decls.data[param].flags & kDeclPack) break;
            QualType declared = expr_decl_type(s, param, inner->body_inst != 0 ? inner->env.inst : 0);
            if (declared == 0 || !is_unresolved(s, declared)) continue;
            // (From an argument of the parameter's type, an lvalue for a reference: "T&& P"
            // given an lvalue of X makes T an X&.)
            Expr given = of_declared(s, bound[i], false);
            fits = given.type != 0 && deduce_own_params(s, own, own_count, declared, &given, 0, slots);
        }
        // (A pack of its own, "[]<typename... T>(T&&... Args)": an element of it from each
        // argument the pack of parameters takes.)
        u32 i = 0;
        for (u32 param = n.ref; param != 0 && i < n.op && fits; param = p->decls.data[param].next, ++i) {
            if (!(p->decls.data[param].flags & kDeclPack)) continue;
            QualType declared = expr_decl_type(s, param, inner->body_inst != 0 ? inner->env.inst : 0);
            u32 which = own_count;
            for (u32 k = 0; k < own_count; ++k) {
                if ((p->decls.data[own[k]].flags & kDeclPack) && p->decls.data[own[k]].kind == DeclKind::TemplateTypeParam && slots[k].kind == ArgKind::None) which = k;
            }
            if (declared == 0 || !is_unresolved(s, declared) || which == own_count || bound_count - i > kMaxCallArgs) break;
            TArg elements[kMaxCallArgs] = {};
            u32 element_count = 0;
            for (u32 j = i; j < bound_count && fits; ++j) {
                TArg one[8] = {};
                Expr given = of_declared(s, bound[j], false);
                fits = given.type != 0 && deduce_own_params(s, own, own_count, declared, &given, 0, one);
                if (fits && one[which].kind == ArgKind::Pack && static_cast<u32>(one[which].value) == 1) one[which] = s->targs.data[one[which].value >> 32];
                fits = fits && one[which].kind == ArgKind::Type;
                if (fits) elements[element_count++] = one[which];
            }
            if (!fits) break;
            slots[which].kind = ArgKind::Pack;
            slots[which].value = (u64{s->targs.count} << 32) | element_count;
            s->targs.append(elements, element_count);
            break;
        }
        inner->own_value_count = 0;
        for (u32 k = 0; k < own_count && fits; ++k) {
            if (slots[k].kind == ArgKind::Value || slots[k].kind == ArgKind::Pack) {
                // (One of values, "[]<uint32... I>(TIntegerSequence<uint32, I...>)": its value, or
                // its pack's.)
                if (inner->own_value_count == 4) continue;
                inner->own_values[inner->own_value_count] = own[k];
                inner->own_value_args[inner->own_value_count++] = slots[k];
                continue;
            }
            if (slots[k].kind != ArgKind::Type || inner->auto_count == kMaxAutoBound) continue;
            inner->auto_params[inner->auto_count] = own[k];
            inner->auto_types[inner->auto_count++] = slots[k].type;
        }
    }
    // Template arguments written for this call, "f.operator()<T>()": its own parameters, in order.
    if (s->explicit_own_count != 0) {
        u32 written[8] = {};
        u32 written_count = lambda_template_params(s, lambda, written, 8);
        for (u32 k = 0; k < written_count && k < s->explicit_own_count; ++k) {
            const TArg& arg = s->explicit_own[k];
            if ((p->decls.data[written[k]].flags & kDeclPack) && k + 1 == written_count) {
                // (A pack, "[]<typename... T>()" called "operator()<A, B, C>()": the arguments
                // from here on are its elements.)
                if (inner->own_value_count == 4) break;
                u32 elements = s->explicit_own_count - k;
                TArg pack = {};
                pack.kind = ArgKind::Pack;
                pack.value = (u64{s->targs.count} << 32) | elements;
                s->targs.append(&s->explicit_own[k], elements);
                inner->own_values[inner->own_value_count] = written[k];
                inner->own_value_args[inner->own_value_count++] = pack;
                break;
            }
            if (arg.kind == ArgKind::Value) {
                // (A value, "f.operator()<EBlend::Push>()".)
                if (p->decls.data[written[k]].kind != DeclKind::TemplateValueParam || inner->own_value_count == 4) continue;
                TArg typed = arg;
                if (typed.type == 0) {
                    // (A number as written, "operator()<4>()": of the parameter's type.)
                    const DeclSyntax* sx = syntax_or_null(s, written[k]);
                    QualType declared = sx != nullptr && sx->spec_end > sx->spec_first ? read_type_id(s, sx->spec_first, sx->spec_end, Env{inner->env.inst, written[k]}) : 0;
                    if (declared == 0 || is_unresolved(s, declared)) continue;
                    typed.type = canonical(s, declared) & ~kQualMask;
                }
                inner->own_values[inner->own_value_count] = written[k];
                inner->own_value_args[inner->own_value_count++] = typed;
                continue;
            }
            if (p->decls.data[written[k]].kind != DeclKind::TemplateTypeParam || inner->auto_count == kMaxAutoBound) continue;
            inner->auto_params[inner->auto_count] = written[k];
            inner->auto_types[inner->auto_count++] = arg.type;
        }
        // (A value left to its default that names one before it, "[]<uint32 Size, uint32 HashSize
        // = Size>()" called "operator()<16>()": that one's value.)
        for (u32 k = s->explicit_own_count; k < written_count && inner->own_value_count < 4; ++k) {
            const Decl& d = p->decls.data[written[k]];
            u32 init = d.kind == DeclKind::TemplateValueParam ? d.init : 0;
            if (init == 0 || p->nodes.data[init].kind != NodeKind::Name) break;
            u32 named = p->nodes.data[init].ref;
            u32 at = inner->own_value_count;
            for (u32 j = 0; j < inner->own_value_count; ++j) {
                if (inner->own_values[j] == named) at = j;
            }
            if (at == inner->own_value_count) break;
            inner->own_values[inner->own_value_count] = written[k];
            inner->own_value_args[inner->own_value_count++] = inner->own_value_args[at];
        }
        s->explicit_own_count = 0;
    }
    inner->variant = inner->variant != 0 ? hash_u64(inner->variant ^ variant) : variant;
    for (u32 k = first; k < inner->auto_count; ++k) inner->auto_variants[k] = inner->variant;
}

// Whether type `given` has the form of `pattern`, a type with "auto" in it (an Unresolved type
// for the placeholder): alike but for the placeholders, each of which stands for one type, the
// same everywhere (*found).
static bool auto_form_matches(Sema* s, QualType pattern, QualType given, QualType* found, u32 depth) {
    if (depth > 16) return false;
    QualType cp = canonical(s, pattern);
    QualType cg = canonical(s, given);
    const Type pt = type_of(s, cp);
    const Type gt = type_of(s, cg);
    if (pt.kind == TypeKind::Unresolved) {
        if (unresolved_why(s, cp) != Why::Auto || (qt_quals(cp) & ~qt_quals(cg)) != 0) return false;
        QualType bare = (cg & ~kQualMask) | (qt_quals(cg) & ~qt_quals(cp));
        if (*found != 0 && *found != bare) return false;
        *found = bare;
        return true;
    }
    if (!is_unresolved(s, cp)) return cp == cg;
    if (pt.kind != gt.kind || qt_quals(cp) != qt_quals(cg)) return false;
    switch (pt.kind) {
        case TypeKind::Pointer:
        case TypeKind::LValueRef:
        case TypeKind::RValueRef: return auto_form_matches(s, pt.a, gt.a, found, depth + 1);
        case TypeKind::MemberPointer: return canonical(s, pt.b) == canonical(s, gt.b) && auto_form_matches(s, pt.a, gt.a, found, depth + 1);
        case TypeKind::Array:
            // ("auto (&array)[2][3][2]": the same bounds, the element's form.)
            return pt.b == gt.b && (pt.flags & kTypeIncomplete) == (gt.flags & kTypeIncomplete) && auto_form_matches(s, pt.a, gt.a, found, depth + 1);
        case TypeKind::Function: {
            if (pt.c != gt.c || (pt.flags & ~kTypeUnresolvedPart) != (gt.flags & ~kTypeUnresolvedPart)) return false;
            if (!auto_form_matches(s, pt.a, gt.a, found, depth + 1)) return false;
            for (u32 i = 0; i < pt.c; ++i) {
                if (!auto_form_matches(s, s->type_lists.data[pt.b + i], s->type_lists.data[gt.b + i], found, depth + 1)) return false;
            }
            return true;
        }
        default: return false;
    }
}

// What parameter `param`, declared "auto", "const auto&", "auto&&" or "auto*", is declared as
// when it is given `arg`: as a template's parameter of those forms is deduced. 0 if it is
// written another way, or cannot take that.
QualType auto_param_type(Sema* s, u32 param, const Expr& arg) {
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr || arg.type == 0) return 0;
    u32 quals = 0;
    bool is_auto = false;
    bool constrained = false;
    for (u32 tok = sx->spec_first; tok < sx->spec_end; ++tok) {
        Kw k = kw_at(s, tok);
        // (Or a template parameter of the lambda's own, "[]<typename T>(T* P)": deduced as
        // "auto" is, where the parameter's type is that name alone with what "auto" may have.)
        u32 named = tok_at(s, tok).kind == Tok::Identifier ? s->p->tok_ref.data[tok] : 0;
        // (A pack of its own for a parameter pack, "[]<typename... TArgs>(TArgs&&... InArgs)".)
        bool own_param = named != 0 && s->p->decls.data[named].kind == DeclKind::TemplateTypeParam &&
                         (!(s->p->decls.data[named].flags & kDeclPack) || (s->p->decls.data[param].flags & kDeclPack));
        if ((k == Kw::auto_ || own_param) && !is_auto) {
            is_auto = true;
        } else if (k == Kw::const_) {
            quals |= kQualConst;
        } else if (!is_auto && !own_param && tok_at(s, tok).kind == Tok::ColonColon) {
            continue;  // (of a concept's name, "N::C auto")
        } else if (!is_auto && named != 0 && (s->p->decls.data[named].kind == DeclKind::Namespace || s->p->decls.data[named].kind == DeclKind::NamespaceAlias) && tok + 1 < sx->spec_end && tok_is(s, tok + 1, Tok::ColonColon)) {
            continue;
        } else if (!is_auto && named_concept(s->p, named) != 0) {
            // "C auto" or "C<U> auto": a constraint on what "auto" deduces, which is deduced as
            // without it (whether the argument satisfies it is not checked here).
            constrained = true;
            if (tok + 1 < sx->spec_end && tok_is(s, tok + 1, Tok::Less)) {
                u32 after = skip_template_args(s, tok + 1);
                if (after == 0 || after > sx->spec_end) return 0;
                tok = after - 1;
            }
        } else {
            return 0;
        }
    }
    Tok op = Tok::None;
    if (!is_auto || (constrained && kw_at(s, sx->spec_end - 1) != Kw::auto_ && !(quals != 0 && kw_at(s, sx->spec_end - 2) == Kw::auto_))) return 0;
    if (s->p->decls.data[param].flags & kDeclPack) {
        // "auto&&... Values": the declarator up to the name, the "..." aside.
        u32 end = s->p->decls.data[param].name != 0 ? s->p->decls.data[param].tok : sx->decl_end;
        for (u32 tok = sx->decl_first; tok < end && tok < sx->decl_end; ++tok) {
            Tok k = tok_at(s, tok).kind;
            if (k == Tok::Ellipsis) continue;
            if (op != Tok::None || (k != Tok::Amp && k != Tok::AmpAmp && k != Tok::Star)) return 0;
            op = k;
        }
    } else if (s->p->decls.data[param].name == 0) {
        // (No name: the declarator is all there is.)
        if (sx->decl_end == sx->decl_first) {
            op = Tok::None;
        } else if (sx->decl_end == sx->decl_first + 1) {
            op = tok_at(s, sx->decl_first).kind;
            if (op != Tok::Amp && op != Tok::AmpAmp && op != Tok::Star) return 0;
        } else {
            return 0;
        }
    } else if (!simple_declarator(s, param, &op)) {
        // Any other declarator with "auto" in it, "auto* (C::*Make)(int)": the argument's type,
        // where it has the declared one's form with a type for each "auto" (one type for all).
        QualType declared = expr_decl_type(s, param, 0);
        QualType found = 0;
        QualType given = canonical(s, arg.type) & ~kQualMask;
        if (declared == 0) return 0;
        const Type dt = canonical_type(s, declared);
        if (dt.kind == TypeKind::LValueRef && arg.category == kLvalue && canonical_type(s, given).kind != TypeKind::LValueRef) {
            // ("auto (&array)[2][3]" given an lvalue array: a reference to it, its form matched.)
            QualType whole = canonical(s, arg.type);
            if (!auto_form_matches(s, dt.a, whole, &found, 0)) return 0;
            return type_reference(s, whole, false);
        }
        if (!auto_form_matches(s, declared, given, &found, 0)) return 0;
        return given | quals;
    }
    QualType given = canonical(s, arg.type);
    const Type c = type_of(s, given);
    switch (op) {
        case Tok::None: {
            QualType type = given & ~kQualMask;
            if (c.kind == TypeKind::Array) type = type_pointer(s, c.a);
            if (c.kind == TypeKind::Function) type = type_pointer(s, given & ~kQualMask);
            return type | quals;
        }
        case Tok::Amp:
            if (arg.category != kLvalue && !(quals & kQualConst)) return 0;
            return type_reference(s, add_quals(s, given, quals), false);
        case Tok::AmpAmp:
            if (quals != 0) return arg.category == kLvalue ? 0 : type_reference(s, add_quals(s, given, quals), true);
            return type_reference(s, given, arg.category != kLvalue);
        case Tok::Star: {
            QualType pointer = c.kind == TypeKind::Array ? type_pointer(s, c.a) : given & ~kQualMask;
            const Type pc = canonical_type(s, pointer);
            if (pc.kind != TypeKind::Pointer) return 0;
            return type_pointer(s, add_quals(s, pc.a, quals));
        }
        default: return 0;
    }
}

// What calling the lambda at Node `lambda` returns: the type written after "->", or the type
// of what its body returns first, as "auto" would have it; void if it returns nothing. Worked
// out where the lambda is written, with `t` the typer there, and kept. 0 if it is not known.
// `bound`: for a lambda with "auto" parameters, the types its parameters have in one call
// (`bound_count` of them, fewer than n.op for a pack given no arguments): the result for that
// call, with `t` the typer where the lambda is written.
QualType closure_result(Typer* t, u32 lambda, const QualType* bound = nullptr, u32 bound_count = 0) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node n = p->nodes.data[lambda];
    u64 key = node_key(t, lambda);
    // (Inside a lambda with "auto" parameters: kept by its class, one for each call of that one.)
    if (u32 bind = closure_bind(t, lambda); bind != 0 && t->pack_at == 0) key = closure_key(lambda, t->body_inst, bind);
    u64 variant = 0;
    // (Template arguments written for this call, "f.operator()<T>()": bound with its types.)
    TArg explicit_types[kMaxExplicitOwn] = {};
    u32 explicit_count = bound != nullptr ? s->explicit_own_count : 0;
    for (u32 i = 0; i < explicit_count; ++i) explicit_types[i] = s->explicit_own[i];
    s->explicit_own_count = 0;
    if (bound != nullptr) {
        // (Inside another lambda's call, that call's types too.)
        variant = 0x9E3779B97F4A7C15ull ^ t->variant;
        for (u32 i = 0; i < bound_count; ++i) variant = hash_u64(variant ^ canonical(s, bound[i]));
        variant = hash_u64(variant ^ bound_count);
        if (variant == 0) variant = 1;
        variant = explicit_variant(s, explicit_types, explicit_count, variant);
        key = hash_u64(key) ^ variant ^ 0xA24BAED4963EE407ull;
    }
    auto restore_explicit = [&]() {
        for (u32 i = 0; i < explicit_count; ++i) s->explicit_own[i] = explicit_types[i];
        s->explicit_own_count = explicit_count;
    };
    if (const QualType* known = s->closure_results.find(key)) return *known;
    s->closure_results.put(key, 0);
    QualType result = 0;
    // A parameter declared auto makes it a template: each call's types make a function of it.
    bool generic = false;
    for (u32 param = n.ref, i = 0; param != 0 && i < n.op; param = p->decls.data[param].next, ++i) {
        QualType type = expr_decl_type(s, param, t->body_inst != 0 ? t->env.inst : 0);
        if ((type == 0 || is_unresolved(s, type)) && bound == nullptr) generic = true;
    }
    // "-> T" between the parameters and the body.
    u32 limit = p->toks.count;
    u32 tok = skip_group(s, n.tok, limit);
    if (tok < limit && tok_is(s, tok, Tok::Less)) {
        // "[]<class T>(T x)": a template, unless this call's types are given for its parameters.
        if (bound == nullptr) generic = true;
        u32 after = skip_template_args(s, tok);
        if (after != 0) tok = after;
    }
    if (tok < limit && tok_is(s, tok, Tok::LParen)) tok = skip_group(s, tok, limit);
    u32 arrow = 0;
    u32 body_tok = 0;
    u32 clause = 0;  // a requires-clause after the parameters: where the type after "->" ends
    for (u32 steps = 0; tok < limit && steps < 256; ++tok, ++steps) {
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::LBrace) {
            body_tok = tok;
            break;
        }
        if (kind == Tok::Arrow && arrow == 0) arrow = tok;
        if (kw_at(s, tok) == Kw::requires_ && clause == 0) clause = tok;
        if (kind == Tok::LParen || kind == Tok::LSquare) tok = skip_group(s, tok, limit) - 1;
        if (kind == Tok::Less) {
            u32 after = skip_template_args(s, tok);
            if (after != 0) tok = after - 1;
        }
    }
    // (The return type stops at the clause: "-> R& requires C<T> {".)
    u32 type_end = clause > arrow && arrow != 0 ? clause : body_tok;
    // "-> auto" is what the body returns, as with nothing written; "-> decltype(auto)" is the
    // type of what it returns as decltype has it, a reference for an lvalue.
    bool arrow_auto = arrow != 0 && kw_at(s, arrow + 1) == Kw::auto_ && arrow + 2 == type_end;
    bool decltype_auto = arrow != 0 && kw_at(s, arrow + 1) == Kw::decltype_ && tok_is(s, arrow + 2, Tok::LParen) && kw_at(s, arrow + 3) == Kw::auto_ &&
                         tok_is(s, arrow + 4, Tok::RParen) && arrow + 5 == type_end;
    // "-> const auto&", "-> auto&", "-> auto&&", "-> auto*": what the body returns, as a
    // variable declared so would be.
    u32 auto_quals = 0;
    Tok auto_op = Tok::None;
    bool auto_form = false;
    if (arrow != 0 && body_tok != 0 && !arrow_auto && !decltype_auto) {
        u32 k = arrow + 1;
        if (k < type_end && kw_at(s, k) == Kw::const_) {
            auto_quals |= kQualConst;
            ++k;
        }
        if (k < type_end && kw_at(s, k) == Kw::auto_) {
            ++k;
            if (k < type_end && kw_at(s, k) == Kw::const_) {
                auto_quals |= kQualConst;
                ++k;
            }
            Tok op = k < type_end ? tok_at(s, k).kind : Tok::None;
            if (op == Tok::Amp || op == Tok::AmpAmp || op == Tok::Star) {
                auto_op = op;
                ++k;
            }
            auto_form = k == type_end;
        }
    }
    if (!generic && arrow != 0 && body_tok != 0 && !arrow_auto && !decltype_auto && !auto_form) {
        // (With this call's types, for "-> Base<C>&" of a lambda with template parameters.)
        u32 pushed = 0;
        if (bound != nullptr && t->lambda_count < 8) {
            Typer probe = *t;
            probe.lambdas[probe.lambda_count++] = lambda;
            restore_explicit();
            bind_auto_params(&probe, lambda, bound, variant, bound_count);
            pushed = bind_auto_subs(&probe);
        } else if (bound == nullptr) {
            // (Inside a call of another lambda with template parameters, that call's: "-> T" of
            // "[]<typename T>(T) { ... [](const FString&) -> T { ... } }".)
            pushed = bind_auto_subs(t);
        }
        QualType written = read_type_id(s, arrow + 1, type_end, t->env);
        s->pack_subs.truncate(s->pack_subs.count - pushed);
        if (written != 0 && !is_unresolved(s, written)) result = written;
    } else if (!generic && body_tok != 0 && n.last != 0 && p->nodes.data[n.last].kind == NodeKind::Compound) {
        bool found = false;
        u32 value = 0;
        if (bound != nullptr && t->lambda_count < kMaxLambdaDepth) {
            // (With this call's types: "if constexpr (sizeof...(Values) == 0)" decides which
            // return is the first.)
            Typer probe = *t;
            probe.lambdas[probe.lambda_count++] = lambda;
            restore_explicit();
            bind_auto_params(&probe, lambda, bound, variant, bound_count);
            u32 pushed = bind_auto_subs(&probe);
            value = first_return(s, probe.env, n.last, &found, 0);
            s->pack_subs.truncate(s->pack_subs.count - pushed);
        } else {
            value = first_return(s, t->env, n.last, &found, 0);
        }
        if (value == 0) {
            result = type_builtin(s, Builtin::Void);
        } else if (t->lambda_count < kMaxLambdaDepth) {
            // The returned expression is one of the lambda's body.
            Typer inner = *t;
            inner.lambdas[inner.lambda_count++] = lambda;
            // (A pack of auto parameters, "auto&&... Args", is named by its elements' types.)
            u32 pushed = 0;
            if (bound != nullptr) {
                restore_explicit();
                bind_auto_params(&inner, lambda, bound, variant, bound_count);
                pushed = bind_auto_subs(&inner);
            }
            // (From depth 0, as the body is typed when it is generated: a lambda deep in a long
            // expression, Slate's "SNew(...) [ SNew(...) [ ... ] ]", is not cut short. The lambda
            // is not looked at again inside itself, its result being 0 until this is done.)
            Expr e = type_expr(&inner, value, 0);
            s->pack_subs.truncate(s->pack_subs.count - pushed);
            NodeKind returned = p->nodes.data[value].kind;
            if (e.type != 0 && auto_form) {
                QualType base = canonical(s, e.type);
                const Type bc = canonical_type(s, base);
                if (auto_op == Tok::Star) {
                    result = bc.kind == TypeKind::Pointer ? type_pointer(s, add_quals(s, canonical(s, bc.a), auto_quals)) : 0;
                } else if (auto_op == Tok::Amp || (auto_op == Tok::AmpAmp && e.category == kLvalue)) {
                    // (An lvalue: "auto&&" is "auto&". A const object makes "auto" const.)
                    result = auto_op == Tok::Amp && e.category != kLvalue && !(auto_quals & kQualConst) ? 0 : type_reference(s, add_quals(s, base, auto_quals), false);
                } else if (auto_op == Tok::AmpAmp) {
                    result = type_reference(s, base & ~kQualMask, true);
                } else {
                    result = (base & ~kQualMask) | auto_quals;
                }
            } else if (e.type != 0 && decltype_auto) {
                // (A name or a member not in parentheses is its declared type, which is not
                // worked out here.)
                if (returned != NodeKind::Name && returned != NodeKind::Member) {
                    const Type c = canonical_type(s, e.type);
                    bool is_class = c.kind == TypeKind::Record;
                    result = e.category == kLvalue ? type_reference(s, canonical(s, e.type), false)
                             : e.category == kXvalue ? type_reference(s, canonical(s, e.type), true)
                             : is_class ? canonical(s, e.type) : canonical(s, e.type) & ~kQualMask;
                }
            } else if (e.type != 0) {
                const Type c = canonical_type(s, e.type);
                result = canonical(s, e.type) & ~kQualMask;
                if (c.kind == TypeKind::Array) result = type_pointer(s, c.a);
                if (c.kind == TypeKind::Function) result = type_pointer(s, result);
            }
        }
    }
    s->closure_results.put(key, result);
    return result;
}

// What a declaration is as an expression.
}  // namespace

bool param_pack_count(Sema* s, u32 param, u32 inst, u32* count) {
    const Parser* p = s->p;
    const Decl& pd = p->decls.data[param];
    u32 fn = p->scopes.data[pd.scope].kind == ScopeKind::Function ? p->scopes.data[pd.scope].owner : 0;
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (fn == 0 || inst == 0 || sx == nullptr || sx->spec_first >= sx->decl_end) return false;
    Env env = {};
    env.inst = inst;
    env.of = fn;
    u32 packs[8] = {};
    u32 found = 0;
    u32 length = 0;
    if (!find_packs(s, sx->spec_first, sx->decl_end, env, packs, 8, &found, &length)) return false;
    *count = length;
    return true;
}

bool param_pack_range(Sema* s, u32 param, u32 inst, u32* first, u32* count, u32* types) {
    const Parser* p = s->p;
    const Decl& pd = p->decls.data[param];
    u32 fn = p->scopes.data[pd.scope].kind == ScopeKind::Function ? p->scopes.data[pd.scope].owner : 0;
    if (fn == 0 || inst == 0) return false;
    QualType type = expr_decl_type(s, fn, inst);
    bool deducing = (type == 0 || is_unresolved(s, type)) && s->deducing_type != 0 && s->deducing_inst == inst &&
                    (s->deducing_fn == fn || function_definition(s, s->deducing_fn, inst) == fn);
    if (!deducing && (type == 0 || is_unresolved(s, type))) return false;
    // (The type of a function whose result is being worked out from its body: its parameters are known.)
    const Type ft = deducing ? type_of(s, s->deducing_type) : canonical_type(s, type);
    if (ft.kind != TypeKind::Function) return false;
    u32 fixed = 0;
    u32 before = 0;
    bool seen = false;
    bool others = false;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& other = p->decls.data[c];
        if (other.kind != DeclKind::Param || other.scope != pd.scope) continue;
        if (c == param) {
            seen = true;
        } else if (other.flags & kDeclPack) {
            others = true;
        } else {
            ++fixed;
            if (!seen) ++before;
        }
    }
    if (!seen || ft.c < fixed) return false;
    if (!others) {
        *first = before;
        *count = ft.c - fixed;
        *types = ft.b;
        return true;
    }
    // Two packs or more, "TRead<MetaDataTypes>... InMetaData, TRead<CompositeTypes>... Components":
    // each as long as the template packs its declared type names, in this instance.
    Env env = {};
    env.inst = inst;
    env.of = fn;
    u32 at = 0;
    for (u32 c = p->decls.data[fn].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& other = p->decls.data[c];
        if (other.kind != DeclKind::Param || other.scope != pd.scope) continue;
        u32 length = 1;
        if (other.flags & kDeclPack) {
            const DeclSyntax* sx = syntax_or_null(s, c);
            if (sx == nullptr || sx->spec_first >= sx->decl_end) return false;
            u32 packs[8] = {};
            u32 found = 0;
            length = 0;
            if (!find_packs(s, sx->spec_first, sx->decl_end, env, packs, 8, &found, &length)) return false;
        }
        if (c == param) {
            if (at + length > ft.c) return false;
            *first = at;
            *count = length;
            *types = ft.b;
            return true;
        }
        at += length;
    }
    return false;
}

// The first token of the expression at `node`: the least of its nodes' tokens.
u32 first_token(const Parser* p, u32 node, u32 depth) {
    if (node == 0 || depth > 64) return ~0u;
    const Node& n = p->nodes.data[node];
    u32 least = n.tok;
    // (A qualified name starts at its qualifier, "C::StaticStruct".)
    if (n.kind == NodeKind::Name && n.extra != 0 && n.extra < least) least = n.extra;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        u32 of_child = first_token(p, child, depth + 1);
        if (of_child < least) least = of_child;
    }
    return least;
}

// Token ranges [first, end) that a pack's pattern leaves to expansions of their own: a
// "pattern..." or a fold inside it, whose packs are not the outer pattern's
// ("{ (f<Indices>(ts...), 0)... }" expands Indices, and each element expands ts).
struct InnerExpansions {
    u32 first[8];
    u32 end[8];
    u32 count;
    bool overflow;
};
UC_ASSERT_PLAIN_DATA(InnerExpansions);

static void inner_expansions(Sema* s, u32 node, InnerExpansions* out, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 64) return;
    for (u32 child = p->nodes.data[node].first; child != 0; child = p->nodes.data[child].next) {
        const Node& c = p->nodes.data[child];
        u32 end = 0;
        if (c.kind == NodeKind::Pack && c.first != 0) end = c.tok + 1;
        if (c.kind == NodeKind::Fold) {
            u32 close = skip_group(s, c.tok, p->toks.count);
            if (close == 0) {
                out->overflow = true;
                return;
            }
            end = close + 1;
        }
        if (end == 0) {
            inner_expansions(s, child, out, depth + 1);
            continue;
        }
        if (out->count == 8) {
            out->overflow = true;
            return;
        }
        out->first[out->count] = first_token(p, child, 0);
        out->end[out->count] = end;
        ++out->count;
    }
}

// And the template arguments from `first` to `end` that are expansions of their own,
// "NewComponentType<MetaDataTypes...>(DebugNames)...": each such argument's tokens, added to
// `out` in order where no expansion there holds them already.
static void template_argument_expansions(Sema* s, u32 first, u32 end, InnerExpansions* out) {
    u32 open_kind[16] = {};  // 1 for a template argument list, 2 for a group in brackets
    u32 arg_start[16] = {};
    u32 depth = 0;
    for (u32 tok = first; tok < end && !out->overflow; ++tok) {
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::Less && tok > first && tok_at(s, tok - 1).kind == Tok::Identifier) {
            if (depth == 16) return;
            open_kind[depth] = 1;
            arg_start[depth++] = tok + 1;
        } else if (kind == Tok::LParen || kind == Tok::LSquare || kind == Tok::LBrace) {
            if (depth == 16) return;
            open_kind[depth++] = 2;
        } else if (kind == Tok::RParen || kind == Tok::RSquare || kind == Tok::RBrace) {
            // (A "<" that was a comparison is left behind here.)
            while (depth != 0 && open_kind[depth - 1] == 1) --depth;
            if (depth != 0) --depth;
        } else if (depth != 0 && open_kind[depth - 1] == 1 && kind == Tok::Comma) {
            arg_start[depth - 1] = tok + 1;
        } else if (depth != 0 && open_kind[depth - 1] == 1 && (kind == Tok::Greater || kind == Tok::GreaterGreater)) {
            --depth;
            if (angles_closed(tok_at(s, tok)) == 2 && depth != 0 && open_kind[depth - 1] == 1) --depth;
        } else if (depth != 0 && open_kind[depth - 1] == 1 && kind == Tok::Ellipsis && tok + 1 < end) {
            Tok after = tok_at(s, tok + 1).kind;
            if (after != Tok::Comma && after != Tok::Greater && after != Tok::GreaterGreater) continue;
            u32 from = arg_start[depth - 1];
            u32 to = tok + 1;
            bool held = false;
            for (u32 i = 0; i < out->count; ++i) held = held || (out->first[i] <= from && to <= out->end[i]) || (from < out->end[i] && out->first[i] < to);
            if (held || from >= to) continue;
            if (out->count == 8) {
                out->overflow = true;
                return;
            }
            u32 at = out->count;
            while (at != 0 && out->first[at - 1] > from) {
                out->first[at] = out->first[at - 1];
                out->end[at] = out->end[at - 1];
                --at;
            }
            out->first[at] = from;
            out->end[at] = to;
            ++out->count;
        }
    }
}

bool pack_use_between(Typer* t, u32 first, u32 end, PackUse* out, const InnerExpansions* inner);

bool body_pack_use(Typer* t, u32 pack_node, PackUse* out) {
    const Parser* p = t->s->p;
    const Node n = p->nodes.data[pack_node];
    *out = {};
    if (n.kind != NodeKind::Pack || n.first == 0) return false;
    InnerExpansions inner = {};
    inner_expansions(t->s, pack_node, &inner, 0);
    template_argument_expansions(t->s, first_token(p, n.first, 0), n.tok, &inner);
    if (inner.overflow) return false;
    return pack_use_between(t, first_token(p, n.first, 0), n.tok, out, &inner);
}

bool body_fold_use(Typer* t, u32 fold_node, FoldUse* out) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node n = p->nodes.data[fold_node];
    *out = {};
    if (n.kind != NodeKind::Fold || n.first == 0) return false;
    u32 close = skip_group(s, n.tok, p->toks.count);
    if (close == 0) return false;
    if (n.first == n.last) {
        out->pattern = n.first;
        out->left = tok_is(s, n.tok + 1, Tok::Ellipsis);
        return pack_use_between(t, n.tok + 1, close, &out->use, nullptr);
    }
    // Two operands: the one that names a pack is the pattern.
    u32 second = first_token(p, n.last, 0);
    if (second <= n.tok + 1 || second >= close) return false;
    if (pack_use_between(t, n.tok + 1, second, &out->use, nullptr)) {
        out->pattern = n.first;
        out->first = n.last;
        return true;
    }
    out->pattern = n.last;
    out->first = n.first;
    out->left = true;
    return pack_use_between(t, second, close, &out->use, nullptr);
}

// The packs named by the tokens from `first` up to `end`, as body_pack_use gives them, but for
// those in `inner` (if given).
bool pack_use_between(Typer* t, u32 first, u32 end, PackUse* out, const InnerExpansions* inner) {
    Sema* s = t->s;
    const Parser* p = s->p;
    *out = {};
    if (first >= end) return false;
    // (A lambda written in it: a "[" that begins an operand, not a subscript.)
    for (u32 tok = first; tok < end && !out->lambda; ++tok) {
        if (!tok_is(s, tok, Tok::LSquare)) continue;
        Tok before = tok > first ? tok_at(s, tok - 1).kind : Tok::LParen;
        out->lambda = before == Tok::LParen || before == Tok::Comma || before == Tok::LBrace || before == Tok::Equal;
    }
    // The ranges of tokens read: [first, end) without the inner expansions, in order.
    u32 from[9];  // plain-data-ok: `ranges` fills them
    u32 to[9];    // plain-data-ok: `ranges` fills them
    u32 ranges = 0;
    u32 next = first;
    for (u32 i = 0; inner != nullptr && i < inner->count; ++i) {
        if (inner->first[i] < next || inner->end[i] > end) return false;
        from[ranges] = next;
        to[ranges++] = inner->first[i];
        next = inner->end[i];
    }
    from[ranges] = next;
    to[ranges++] = end;
    for (u32 r = 0; r < ranges; ++r) {
        for (u32 tok = from[r]; tok < to[r]; ++tok) {
            const PpToken& word = tok_at(s, tok);
            if (word.kind != Tok::Identifier || word.reserved != 0) continue;
            u32 decl = p->tok_ref.data[tok];
            if (decl == 0 || p->decls.data[decl].kind != DeclKind::Param || !(p->decls.data[decl].flags & kDeclPack)) continue;
            if (out->param != 0 && out->param != decl) return false;
            out->param = decl;
        }
    }
    bool named = true;
    for (u32 r = 0; r < ranges; ++r) {
        u32 packs[8];  // plain-data-ok: find_packs fills `found` of them
        u32 found = 0;
        u32 count = 0;
        if (find_packs(s, from[r], to[r], t->env, packs, 8, &found, &count)) {
            if (out->found != 0 && count != out->count) named = false;
            out->count = count;
        } else if (found != 0) {
            named = false;
        }
        for (u32 i = 0; i < found; ++i) {
            bool seen = false;
            for (u32 k = 0; k < out->found; ++k) seen = seen || out->packs[k] == packs[i];
            if (!seen && out->found < 8) out->packs[out->found++] = packs[i];
        }
    }
    if (!named && out->found != 0) return false;  // a pack with no argument here
    if (out->param != 0 && out->param == t->auto_pack) {
        // (A lambda's "auto&&... Values", bound for this call.)
        if (out->found != 0 && t->auto_pack_count != out->count) return false;
        out->count = t->auto_pack_count;
        return true;
    }
    if (out->param != 0) {
        u32 at = 0;
        u32 count = 0;
        u32 types = 0;
        if (!param_pack_range(s, out->param, t->body_inst, &at, &count, &types)) {
            // (In the function's own declaration its type is not made yet: the template's
            // packs say how many, those the pattern names or those the parameter is declared with.)
            if (!t->judging) return false;
            if (out->found != 0) return true;
            const DeclSyntax* sx = syntax_or_null(s, out->param);
            if (sx == nullptr || sx->spec_first == 0 || sx->spec_first >= p->decls.data[out->param].tok) return false;
            return find_packs(s, sx->spec_first, p->decls.data[out->param].tok, t->env, out->packs, 8, &out->found, &out->count) && out->found != 0;
        }
        if (out->found != 0 && count != out->count) return false;
        out->count = count;
    }
    return out->param != 0 || out->found != 0;
}

bool body_initializer_packs(Typer* t, u32 initializer, PackUse* out) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node n = p->nodes.data[initializer];
    *out = {};
    if (n.kind != NodeKind::MemInit || n.extra <= n.tok) return false;
    u32 end = skip_group(s, n.extra, p->toks.count);
    if (end == 0 || !tok_is(s, end, Tok::Ellipsis)) return false;
    for (u32 tok = n.tok; tok < end; ++tok) {
        const PpToken& word = tok_at(s, tok);
        if (word.kind != Tok::Identifier || word.reserved != 0) continue;
        u32 decl = p->tok_ref.data[tok];
        if (decl == 0 || p->decls.data[decl].kind != DeclKind::Param || !(p->decls.data[decl].flags & kDeclPack)) continue;
        if (out->param != 0 && out->param != decl) return false;
        out->param = decl;
    }
    bool named = find_packs(s, n.tok, end, t->env, out->packs, 8, &out->found, &out->count);
    if (!named) return false;
    if (out->param != 0) {
        u32 at = 0;
        u32 count = 0;
        u32 types = 0;
        if (!param_pack_range(s, out->param, t->body_inst, &at, &count, &types) || count != out->count) return false;
    }
    return true;
}

u32 body_pack_begin(Typer* t, const PackUse& use, u32 index) {
    u32 before = t->pack_at;
    pack_begin(t->s, use.packs, use.found, t->env, index);
    if (use.param != 0 && use.param == t->auto_pack) {
        // (A lambda's "auto&&... Values": the element's type, for what names it in the pattern,
        // "decltype(Values)".)
        PackSub sub = {};
        sub.param = t->auto_pack;
        sub.arg.kind = ArgKind::Type;
        sub.arg.type = index < t->auto_pack_count ? t->s->type_lists.data[t->auto_pack_types + index] : 0;
        t->s->pack_subs.push(sub);
    } else if (use.param != 0 && use.lambda) {
        // (A function parameter pack named in a lambda written in the pattern: the element's
        // parameter type, for "using T = decltype(Values);" in its body.)
        PackSub sub = {};
        sub.param = use.param;
        u32 first = 0;
        u32 count = 0;
        u32 types = 0;
        if (param_pack_range(t->s, use.param, t->env.inst, &first, &count, &types) && index < count) {
            sub.arg.kind = ArgKind::Type;
            sub.arg.type = t->s->type_lists.data[types + first + index];
        }
        t->s->pack_subs.push(sub);
    }
    t->pack_at = index + 1;
    return before;
}

void body_pack_end(Typer* t, const PackUse& use, u32 before) {
    pack_end(t->s, use.found + (use.param != 0 && (use.param == t->auto_pack || use.lambda) ? 1u : 0u));
    t->pack_at = before;
}

// For a lambda with "auto" parameters bound to one call's types: they are pushed on
// Sema::pack_subs (each as a type, the pack as a pack), for what reads a type that names them.
// How many were pushed, for pack_end.
u32 bind_auto_subs(Typer* t) {
    Sema* s = t->s;
    u32 pushed = 0;
    // (A pack already bound to one element, inside an expansion of it, stays so:
    // "_Iters[static_cast<iter_difference_t<_Iterator_types>>(_Where)]..." of a lambda's own
    // "class... _Iterator_types" reads each element's type, not the pack's.)
    u32 before = s->pack_subs.count;
    auto element_bound = [&](u32 param) {
        for (u32 i = 0; i < before; ++i) {
            if (s->pack_subs.data[i].param == param && s->pack_subs.data[i].arg.kind != ArgKind::Pack) return true;
        }
        return false;
    };
    for (u32 i = 0; i < t->auto_count; ++i) {
        PackSub sub = {};
        sub.param = t->auto_params[i];
        sub.arg.kind = ArgKind::Type;
        sub.arg.type = t->auto_types[i];
        s->pack_subs.push(sub);
        ++pushed;
    }
    for (u32 i = 0; i < t->own_value_count; ++i) {
        if (element_bound(t->own_values[i])) continue;
        PackSub sub = {};
        sub.param = t->own_values[i];
        sub.arg = t->own_value_args[i];
        s->pack_subs.push(sub);
        ++pushed;
    }
    if (t->auto_pack != 0 && !element_bound(t->auto_pack)) {
        u32 first = s->targs.count;
        for (u32 i = 0; i < t->auto_pack_count; ++i) {
            TArg element = {};
            element.kind = ArgKind::Type;
            element.type = s->type_lists.data[t->auto_pack_types + i];
            s->targs.push(element);
        }
        PackSub sub = {};
        sub.param = t->auto_pack;
        sub.arg.kind = ArgKind::Pack;
        sub.arg.value = (u64{first} << 32) | t->auto_pack_count;
        s->pack_subs.push(sub);
        ++pushed;
    }
    return pushed;
}

static QualType qualified_field_type(Sema* s, const Node& n, Env env);

namespace {

Expr decl_expr(Typer* t, u32 decl, u32 inst, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    for (u32 steps = 0; decl != 0 && steps < 8; ++steps) {
        const Decl d = p->decls.data[decl];
        switch (d.kind) {
            case DeclKind::Var: {
                if (t->lambda_count != 0 && is_init_capture(s, decl)) return init_capture(t, decl, depth);
                QualType type = expr_decl_type(s, decl, inst);
                // (In a lambda with "auto" parameters, one declared with them: for this call's types.)
                if (QualType bound = body_lambda_local_type(t, decl); bound != 0) return captured(t, decl, of_declared(s, bound, true), depth);
                if (type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Auto) {
                    // Its initializer is an expression of where it is declared: inside only
                    // those of the lambdas that start before it.
                    Typer there = *t;
                    there.lambda_count = 0;
                    while (there.lambda_count < t->lambda_count && p->nodes.data[t->lambdas[there.lambda_count]].tok < d.tok) ++there.lambda_count;
                    if (QualType list = auto_list_variable(t, decl); list != 0) return captured(t, decl, of_declared(s, list, true), 0);
                    return captured(t, decl, auto_variable(&there, decl, depth), 0);
                }
                if (type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Decltype) {
                    // "decltype(auto) x = init;"
                    QualType whole = decltype_auto_variable(t, decl, depth);
                    if (whole != 0) return captured(t, decl, of_declared(s, whole, true), 0);
                }
                if (type == 0 || is_unresolved(s, type)) {
                    // "TGuard guard(mutex);": a class template's name with no arguments.
                    QualType made = deduced_class_variable(t, decl, depth);
                    if (made != 0) return captured(t, decl, of_declared(s, made, true), 0);
                }
                return captured(t, decl, of_declared(s, type, true), 0);
            }
            case DeclKind::Binding: {
                // Typed where it is declared: inside only those of the lambdas that start
                // before it (a lambda after it captures it).
                Typer there = *t;
                there.lambda_count = 0;
                while (there.lambda_count < t->lambda_count && p->nodes.data[t->lambdas[there.lambda_count]].tok < d.tok) ++there.lambda_count;
                BindingOf b = {};
                if (!binding_of(&there, decl, &b)) return unknown();
                if (there.lambda_count == t->lambda_count) return b.value;
                return captured(t, decl, b.value, 0);
            }
            case DeclKind::Param: {
                for (u32 i = 0; i < t->auto_count; ++i) {
                    if (t->auto_params[i] == decl) return captured(t, decl, of_declared(s, t->auto_types[i], true), 0);
                }
                if ((d.flags & kDeclPack) && decl == t->auto_pack) {
                    // A lambda's "auto&&... Values" inside "pattern...": the element's type.
                    if (t->pack_at == 0 || t->pack_at > t->auto_pack_count) return unknown();
                    return captured(t, decl, of_declared(s, s->type_lists.data[t->auto_pack_types + t->pack_at - 1], true), 0);
                }
                if (d.flags & kDeclPack) {
                    // A function parameter pack, named inside "pattern...": the parameter that
                    // the element being typed is.
                    u32 first = 0;
                    u32 count = 0;
                    u32 types = 0;
                    if (t->pack_at != 0 && t->judging && !param_pack_range(s, decl, inst, &first, &count, &types)) {
                        // In the function's own declaration ("-> decltype(f(args...))"), where
                        // its type is not made yet: the element's type is what the parameter
                        // is declared as, "A&&", with the pack's name standing for the element.
                        const DeclSyntax* sx = syntax_or_null(s, decl);
                        u32 dots = 0;
                        for (u32 tok = sx != nullptr ? sx->spec_first : 0; sx != nullptr && tok < d.tok && tok < sx->decl_end && dots == 0; ++tok) {
                            if (tok_is(s, tok, Tok::Ellipsis)) dots = tok;
                        }
                        QualType element = dots != 0 && d.name != 0 && dots + 1 == d.tok ? read_type_id(s, sx->spec_first, dots, t->env) : 0;
                        if (element == 0 || is_unresolved(s, element)) return unknown();
                        return captured(t, decl, of_declared(s, element, true), 0);
                    }
                    if (t->pack_at == 0 || !param_pack_range(s, decl, inst, &first, &count, &types) || t->pack_at > count) return unknown();
                    return captured(t, decl, of_declared(s, s->type_lists.data[types + first + t->pack_at - 1], true), 0);
                }
                return captured(t, decl, of_declared(s, expr_decl_type(s, decl, inst), true), 0);
            }
            case DeclKind::Field: {
                // An implicit "this->": only in a member function of the field's class or of a
                // class derived from it.
                // (Or a member of an unnamed union written alone in a block: of that local
                // object.)
                bool local = local_anonymous_class(p, decl) != 0;
                // (Unevaluated, a member may be named with no object, "decltype(S::Arr[0])",
                // [expr.prim.id]/3: an lvalue of its type.)
                if (t->cls == 0 && !local && s->unevaluated != 0) return field_expr(s, decl, inst, 0);
                if (t->cls == 0 && !local) return unknown();
                Expr e = field_expr(s, decl, inst, t->is_const && !local ? u32{kQualConst} : 0u);
                // clang does not promote a bit-field by its width inside a template: the width
                // is only settled for it when the template is instantiated.
                if (t->in_template) e.bit_width = 0;
                return e;
            }
            case DeclKind::Enumerator: {
                u32 parent = d.parent;
                if (parent == 0 || p->decls.data[parent].kind != DeclKind::Enum) return unknown();
                if (inst == 0 && decl_is_dependent(s, parent)) return unknown();  // an enum of a template: another in each instance
                return prvalue(type_enum(s, tag_key(s, parent), inst));
            }
            case DeclKind::Function: {
                // Only if it is the one function of that name: an overload set has no type.
                // (Declared again with the same type, it is the same function: a unity file
                // declares UHT's "Z_Construct_UPackage__Script_Engine" once for each file it
                // takes in, hundreds of times. The walk stops at the first function of another
                // type, so it is as long as the declarations of this one.)
                QualType type = expr_decl_type(s, decl, inst);
                if (type == 0 || is_unresolved(s, type)) return unknown();
                const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
                for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
                    DeclKind k = p->decls.data[x].kind;
                    if (x == decl || p->decls.data[x].scope != d.scope || (k != DeclKind::Function && k != DeclKind::FunctionTemplate)) continue;
                    // (Functions declared in a block are seen from where they are declared on.)
                    if ((d.flags & kDeclLocal) && t->use_tok != 0 && p->decls.data[x].tok > t->use_tok) continue;
                    if (k == DeclKind::FunctionTemplate) return unknown();
                    QualType other = expr_decl_type(s, x, inst);
                    if (other == 0 || is_unresolved(s, other) || type_without_noexcept(s, other) != type_without_noexcept(s, type)) return unknown();
                }
                return lvalue(canonical(s, type));
            }
            case DeclKind::TemplateValueParam: {
                // In an instance, the value it stands for there.
                TArg arg = {};
                // (Or a lambda's own, "[]<uint32... I>", bound for one call: an element of it here.)
                bool bound_here = false;
                for (u32 i = 0; i < s->pack_subs.count && !bound_here; ++i) bound_here = s->pack_subs.data[i].param == decl;
                if ((t->body_inst == 0 && !bound_here) || !find_binding(s, t->env.inst, decl, &arg) || arg.kind != ArgKind::Value) return unknown();
                // (An object of a class: the template parameter object, a const lvalue.)
                if (arg.reserved == kArgObject) return lvalue((canonical(s, arg.type) & ~kQualMask) | kQualConst);
                // (A variable it refers to: that variable. Its address: a pointer.)
                if (arg.reserved == kArgVariable) return canonical_type(s, arg.type).kind == TypeKind::Pointer ? prvalue(canonical(s, arg.type) & ~kQualMask) : lvalue(canonical(s, arg.type));
                if (arg.type == 0) {
                    // A literal written for a function template's parameter carries no type:
                    // the parameter's own, where that is a type and not another parameter.
                    QualType declared = decl_type(s, decl, t->env.inst);
                    if (declared != 0 && is_unresolved(s, declared) && unresolved_why(s, declared) == Why::Auto && arg.reserved2 != 0) {
                        // (Declared "auto": the type of what was written for it.)
                        static const Builtin written[4] = {Builtin::Int, Builtin::UInt, Builtin::LongLong, Builtin::ULongLong};
                        return prvalue(type_builtin(s, written[(arg.reserved2 - 1) & 3]));
                    }
                    if (declared == 0 || is_unresolved(s, declared)) return unknown();
                    TypeKind kind = canonical_type(s, declared).kind;
                    // (Or a null pointer, "NetFreeDynamicStateFunction(nullptr)".)
                    if (kind != TypeKind::Builtin && kind != TypeKind::Enum && kind != TypeKind::Pointer && kind != TypeKind::MemberPointer) return unknown();
                    return prvalue(canonical(s, declared) & ~kQualMask);
                }
                return prvalue(canonical(s, arg.type) & ~kQualMask);
            }
            case DeclKind::UsingDecl:
                if (d.target == 0 || p->scopes.data[d.scope].kind == ScopeKind::Class) {
                    // In a class, "using Base::m;": the member of the base as this instance
                    // of the class has it. (What the parser took the name for is the member
                    // of the base template as it is written, with no arguments.)
                    u32 was = decl;
                    through_using(s, &decl, &inst);
                    if (decl != was) continue;
                    if (d.target == 0) return unknown();
                }
                decl = d.target;
                {
                    bool outside = false;
                    inst = owner_inst(s, decl, inst, &outside);
                }
                continue;
            default: return unknown();
        }
    }
    return unknown();
}

// The declaration a Name node names and the instance it is in. For a qualified name the
// qualifier is read again: "A<int>::x" is x in that specialization, which the parser, with no
// types, could not know. False if it is not known.
bool resolve_name(Typer* t, const Node& n, u32* decl, u32* inst) {
    Sema* s = t->s;
    // A qualified name is looked up in what its qualifier names, whether or not the parser
    // found a declaration: through a typedef of a class ("FMath::Max") it finds none.
    if (n.extra != 0 && n.extra != n.tok) {
        u32 end = n.tok;
        while (end > n.extra && !tok_is(s, end - 1, Tok::ColonColon)) --end;  // "A::template f", "A::operator+"
        if (end > n.extra + 1) {
            const PpToken& name = tok_at(s, n.tok);
            // ("A<T>::template f<U>": the name is after the word.)
            u32 named_at = kw_at(s, end) == Kw::template_ && end + 1 == n.tok ? n.tok : end;
            // ("&A::operator()", "&A::operator==": the operator function's name.)
            u32 ident = named_at == n.tok ? operator_name_at(s, n.tok) : 0;
            // ("&A::operator int": the conversion function, the name being the word, or the type after it.)
            bool conversion = ident == 0 && kw_at(s, end) == Kw::operator_ && (end == n.tok || end + 1 == n.tok) && operator_name_at(s, end) == 0;
            if (conversion) ident = kNameConversion;
            if ((named_at != n.tok && !conversion) || (ident == 0 && (name.kind != Tok::Identifier || name.reserved != 0))) return false;
            if (ident == 0) ident = name.ident;
            QualType type = 0;
            bool is_namespace = false;
            Why why = Why::None;
            // (In a lambda with "auto" parameters or template parameters of its own, the
            // qualifier may name them, "TTransform<T>::AreScale3DsEqual": read with this call's types.)
            u32 pushed = (t->auto_count != 0 || t->auto_pack != 0 || t->own_value_count != 0) && t->pack_at == 0 ? bind_auto_subs(t) : 0;
            bool qualified = read_qualifier(s, n.extra, end - 1, t->env, &type, &is_namespace, &why);
            if (pushed != 0) s->pack_subs.truncate(s->pack_subs.count - pushed);
            if (!qualified) {
                if (why == Why::Substitution) t->invalid = true;
                return false;
            }
            if (!is_namespace) {
                if (type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Substitution) t->invalid = true;
                if (type == 0 || is_unresolved(s, type)) return false;
                const Type c = canonical_type(s, type);
                if (c.kind == TypeKind::Enum) {
                    if (n.ref == 0) {
                        // "T::x" where T is an enum here: one of its enumerators, or nothing
                        // at all ("T::StaticGetTypeLayout()" asked of an enum).
                        u32 definition = tag_definition(s, c.a);
                        for (u32 child = definition != 0 ? s->p->decls.data[definition].first_child : 0; child != 0; child = s->p->decls.data[child].next) {
                            const Decl& ed = s->p->decls.data[child];
                            if (ed.kind != DeclKind::Enumerator || ed.name != name.ident) continue;
                            *decl = child;
                            *inst = c.d;
                            return true;
                        }
                        if (c.d == 0) t->invalid = true;
                        return false;
                    }
                    const Decl& e = s->p->decls.data[n.ref];
                    if (e.kind != DeclKind::Enumerator || e.parent == 0 || tag_key(s, e.parent) != tag_key(s, c.a)) return false;
                    *decl = n.ref;
                    *inst = c.d;
                    return true;
                }
                if (c.kind != TypeKind::Record) {
                    // "int::x", "T*::x": nothing has a member but a class and an enum. (Nor a
                    // reference to a class, "T::query(p)" with T "const E&".)
                    if (c.kind == TypeKind::Builtin || c.kind == TypeKind::Pointer || c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef ||
                        c.kind == TypeKind::Array || c.kind == TypeKind::MemberPointer || c.kind == TypeKind::Function) {
                        t->invalid = true;
                    }
                    return false;
                }
                Found found = lookup_in_class(s, c.a, c.d, ident, decl, inst, &why, 0);
                if (found == Found::No) t->invalid = true;
                if (found == Found::Yes && conversion) {
                    // (Of several conversion functions, which one the type names is not told here.)
                    const Decl& cd = s->p->decls.data[*decl];
                    u32 same = 0;
                    for (u32 x = *decl; x != 0 && same < 2; x = s->p->decls.data[x].prev_named) {
                        if (s->p->decls.data[x].scope == cd.scope) ++same;
                    }
                    if (same != 1 || cd.kind != DeclKind::Function) return false;
                }
                return found == Found::Yes;
            }
        }
    }
    if (n.ref == 0) {
        // A name the parser found no declaration for: in a member function, a member of an
        // unnamed struct or union inside the class, whose members are the class's own.
        const PpToken& name = tok_at(s, n.tok);
        bool plain = n.extra == 0 || n.extra == n.tok;
        const Parser* p = s->p;
        u32 cls = t->cls != 0 && t->this_known ? t->cls : 0;
        QualType self = cls != 0 ? (t->this_type != 0 ? t->this_type : type_record(s, tag_key(s, cls), 0)) : 0;
        if (cls == 0 && t->cls == 0 && t->function != 0) {
            // (Or in a static member function's default argument, which the parser reads before
            // the rest of the class: "static F* Create(float Timeout = DefaultTimeout)" with
            // DefaultTimeout declared below it. Of a class that is no template's.)
            const Decl& fd = p->decls.data[t->function];
            const Scope& home = p->scopes.data[fd.scope];
            if (home.kind == ScopeKind::Class && home.owner != 0 && !(fd.flags & kDeclFriend) && p->decls.data[home.owner].kind == DeclKind::Class &&
                !decl_is_dependent(s, home.owner)) {
                cls = home.owner;
                self = type_record(s, tag_key(s, cls), 0);
            }
        }
        if (!plain || cls == 0 || name.kind != Tok::Identifier || name.reserved != 0) return false;
        const Type own = canonical_type(s, self);
        Why why = Why::None;
        if (own.kind != TypeKind::Record) return false;
        if (lookup_in_class(s, own.a, own.d, name.ident, decl, inst, &why, 0) == Found::Yes) return true;
        // (Or a member of a class around it declared after it, "unsigned Id = ID_NONE;" in a
        // nested class, which the parser met before that member.)
        for (u32 sc = p->decls.data[cls].scope, steps = 0; sc > 1 && steps < 8; sc = p->scopes.data[sc].parent, ++steps) {
            const Scope& scope = p->scopes.data[sc];
            if (scope.kind != ScopeKind::Class || scope.owner == 0 || p->decls.data[scope.owner].kind != DeclKind::Class) continue;
            why = Why::None;
            u32 outer = 0;
            u32 outer_inst = 0;
            if (lookup_in_class(s, tag_key(s, scope.owner), own.d, name.ident, &outer, &outer_inst, &why, 0) != Found::Yes) continue;
            DeclKind kind = p->decls.data[outer].kind;
            if (kind != DeclKind::Var && kind != DeclKind::Enumerator) return false;
            *decl = outer;
            *inst = outer_inst;
            return true;
        }
        return false;
    }
    if (DeclKind found_kind = s->p->decls.data[n.ref].kind; found_kind == DeclKind::Enum || found_kind == DeclKind::Class) {
        // A name of a type and of something else in the same scope, "Colamd::Status" the enum
        // and an enumerator of another enum: as an expression, the other, which hides the type.
        const Parser* p = s->p;
        const Decl& named = p->decls.data[n.ref];
        const u32* latest = named.name != 0 && named.name < kNameSpecial ? p->names.find((u64{named.scope} << 32) | named.name) : nullptr;
        u32 steps = 0;
        for (u32 x = latest != nullptr ? *latest : 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& other = p->decls.data[x];
            if (other.scope != named.scope || (other.flags & kDeclHidden)) continue;
            if (other.kind == DeclKind::Enumerator || other.kind == DeclKind::Var) {
                Node again = n;
                again.ref = x;
                return resolve_name(t, again, decl, inst);
            }
        }
    }
    if (t->partial_member && t->this_known && t->this_type != 0 && (n.extra == 0 || n.extra == n.tok)) {
        // In a member of a partial specialization defined outside it, a member the parser found
        // in another specialization of the template, "mMatrix" of LexicoArray2<true, Real, R, C>
        // in LexicoArray2<true, Real>::operator(): the partial specialization's own.
        const Parser* p = s->p;
        const Decl& named = p->decls.data[n.ref];
        const PpToken& word = tok_at(s, n.tok);
        if (named.parent != 0 && named.parent != t->cls && p->decls.data[named.parent].kind == DeclKind::Class &&
            (p->decls.data[named.parent].flags & (kDeclTemplated | kDeclSpecialization)) && word.kind == Tok::Identifier && word.reserved == 0 &&
            p->scopes.data[named.scope].kind == ScopeKind::Class) {
            const Type own = canonical_type(s, t->this_type);
            Why why = Why::None;
            u32 member = 0;
            u32 member_inst = 0;
            if (own.kind == TypeKind::Record && lookup_in_class(s, own.a, own.d, word.ident, &member, &member_inst, &why, 0) == Found::Yes) {
                *decl = member;
                *inst = member_inst;
                return true;
            }
        }
    }
    bool outside = false;
    *inst = owner_inst(s, n.ref, t->env.inst, &outside);
    *decl = n.ref;
    if (t->body_inst != 0 && ((*inst == 0 && !outside && decl_is_dependent(s, n.ref)) || (s->p->decls.data[n.ref].flags & kDeclLocal))) {
        // In an instance: the function's parameters and locals are read with the instance's
        // arguments (for a member template, those are more than its class's), and so is
        // anything else written inside a template that the instance's arguments reach.
        *inst = t->env.inst;
        return true;
    }
    if (outside) {
        // A member of a class template, with no instance of it here. If the function is
        // inside that template, it is the template's own member, with its type as written.
        // If not, the name was inherited from an instance of the template, and the parser took
        // the template's member for it: it is looked up again in the bases, as they are.
        const Parser* p = s->p;
        u32 template_scope = 0;
        for (u32 sc = p->decls.data[n.ref].scope; sc > 1 && template_scope == 0; sc = p->scopes.data[sc].parent) {
            const Scope& scope = p->scopes.data[sc];
            if (scope.kind == ScopeKind::Class && scope.owner != 0 && (p->decls.data[scope.owner].flags & (kDeclTemplated | kDeclSpecialization))) {
                template_scope = sc;
            }
        }
        bool inside = false;
        for (u32 sc = p->decls.data[t->function].scope; sc > 1 && !inside; sc = p->scopes.data[sc].parent) inside = sc == template_scope;
        if (!inside) {
            const PpToken& name = tok_at(s, n.tok);
            Why why = Why::None;
            if (name.kind != Tok::Identifier || name.reserved != 0) return false;
            return lookup_inherited(s, t->env, name.ident, decl, inst, &why) == Found::Yes;
        }
    }
    {
        // A function declared through a typedef of a function type, "static AesFunc
        // AesEncryptSW;", which the parser takes for a variable: the function of that name
        // defined (or declared) in the same scope, if there is one.
        const Parser* p = s->p;
        const Decl& d = p->decls.data[*decl];
        if (d.kind == DeclKind::Var && d.init == 0 && *inst == 0 && !(d.flags & kDeclLocal)) {
            QualType type = decl_type(s, *decl, 0);
            if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Function) {
                const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
                for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
                    const Decl& o = p->decls.data[x];
                    if (o.scope != d.scope || o.kind != DeclKind::Function || (o.flags & kDeclTemplated)) continue;
                    QualType other = decl_type(s, x, 0);
                    if (other == 0 || is_unresolved(s, other) || type_without_noexcept(s, other) != type_without_noexcept(s, type)) continue;
                    *decl = x;
                    break;
                }
            }
        }
    }
    return true;
}

void typer_begin_inst(Sema* s, Typer* t, u32 function, u32 inst);

// Template arguments written in a body, "Forward<FType>(Value)": in a lambda with "auto"
// parameters they may name them, and are read with this call's types.
static bool read_body_template_args(Typer* t, u32 less, Array<TArg>* out, Why* why) {
    Sema* s = t->s;
    // (Inside "pattern...", where the element being typed is bound already, they are read as
    // they were.)
    u32 pushed = (t->auto_count != 0 || t->auto_pack != 0 || t->own_value_count != 0) && t->pack_at == 0 ? bind_auto_subs(t) : 0;
    bool read = read_template_args(s, less, t->env, out, why);
    if (pushed != 0) s->pack_subs.truncate(s->pack_subs.count - pushed);
    return read;
}

// A variable template a using-declaration in a namespace names ("using std::extent_v;"): the
// template itself. `decl` is left alone if it is not one.
static void through_variable_template_using(const Parser* p, u32* decl) {
    u32 at = *decl;
    for (u32 steps = 0; steps < 4 && at != 0 && p->decls.data[at].kind == DeclKind::UsingDecl && p->scopes.data[p->decls.data[at].scope].kind == ScopeKind::Namespace; ++steps) {
        at = p->decls.data[at].target;
    }
    if (at != 0 && p->decls.data[at].kind == DeclKind::VarTemplate) *decl = at;
}

bool member_decl(Typer* t, const Node& n, u32* decl, u32* inst, u32* quals, u8* category, u32 depth, u32* written_less);

// "v<args>" where v is a variable template: the specialization, by its arguments.
bool variable_instance(Typer* t, const Node& n, u32* pattern, u32* inst_out) {
    Sema* s = t->s;
    u32 decl = 0;
    u32 inst = 0;
    if (n.kind == NodeKind::Member) {
        // "a.x<int>": the member found through the object.
        u32 quals = 0;
        u8 category = kLvalue;
        u32 written_less = 0;
        if (!member_decl(t, n, &decl, &inst, &quals, &category, 0, &written_less) || written_less == 0) return false;
    } else if (!resolve_name(t, n, &decl, &inst)) {
        return false;
    }
    through_variable_template_using(s->p, &decl);
    if (s->p->decls.data[decl].kind != DeclKind::VarTemplate) return false;
    u32 less = n.tok + 1;
    if (!tok_is(s, less, Tok::Less) || skip_template_args(s, less) == 0) return false;
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> args = {};
    args.init(&s->scratch, 8);
    Why why = Why::None;
    bool ok = read_body_template_args(t, less, &args, &why) &&
              variable_template_instance(s, template_key(s, decl), inst, args.data, args.count, pattern, inst_out, &why);
    temp_end(temp);
    // (Arguments it cannot take, "static_query_v<E>" whose default argument is no type for E:
    // no variable, as substitution fails.)
    if (!ok && why == Why::Substitution) t->invalid = true;
    return ok;
}

// "f<A>" naming function templates (`decl` and `inst` what lookup found): the function of
// each template's instance for those arguments, where its arguments are all known from them
// ([over.over]: no more is deduced from a target). The templates of that name: one declared
// again, with its definition, is one template; several, "requires (A) f" and "requires (B) f",
// or overloads, are each tried. *none: the arguments were read and no template takes them.
// False if the name is not that or the arguments are not read.
static bool template_id_functions(Typer* t, const Node& n, u32 decl, u32 inst, u32* fns, u32* insts, u32* count, bool* none) {
    Sema* s = t->s;
    const Parser* p = s->p;
    *count = 0;
    *none = false;
    if (decl == 0 || (p->decls.data[decl].kind != DeclKind::FunctionTemplate && p->decls.data[decl].kind != DeclKind::Function) || !tok_is(s, n.tok + 1, Tok::Less) ||
        skip_template_args(s, n.tok + 1) == 0) {
        return false;
    }
    const Decl& d = p->decls.data[decl];
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> written = {};
    written.init(&s->scratch, 8);
    Why why = Why::None;
    bool read = read_body_template_args(t, n.tok + 1, &written, &why);
    bool any = false;
    bool ok = read;
    QualType types[4] = {};
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : decl; ok && x != 0; x = latest != nullptr ? p->decls.data[x].prev_named : 0) {
        if (p->decls.data[x].scope != d.scope) continue;
        // (Functions that are not templates' beside them are not named with arguments.)
        if (p->decls.data[x].kind == DeclKind::Function) continue;
        if (p->decls.data[x].kind != DeclKind::FunctionTemplate || ++steps > 16) {
            ok = false;
            break;
        }
        u32 one = 0;
        int r = deduce_call(s, x, inst, written.data, written.count, nullptr, kDeduceAddress, &one);
        if (r != 0) any = true;
        if (r != 1 || p->decls.data[x].target == 0) continue;
        QualType type = expr_decl_type(s, p->decls.data[x].target, one);
        if (type == 0 || is_unresolved(s, type)) {
            ok = false;
            break;
        }
        type = canonical(s, type) & ~kQualMask;
        // (One declared again, with its definition, is one template: its earliest declaration
        // is kept, which those after it are named by.)
        u32 at = *count;
        for (u32 i = 0; i < *count; ++i) {
            if (types[i] == type) at = i;
        }
        if (at == *count) {
            if (*count == 4) {
                ok = false;
                break;
            }
            ++*count;
        }
        types[at] = type;
        fns[at] = p->decls.data[x].target;
        insts[at] = one;
    }
    temp_end(temp);
    *none = ok && !any;
    return ok;
}

// Whether the unqualified name at `n` is certainly declared nowhere: the parser found no declaration
// for it, no declaration in the program has the name at all (so no base class, namespace or
// argument-dependent lookup can find one), and it is not a name the compiler provides ("__builtin_FILE",
// "_BitScanForward": every name that begins with an underscore is left out). In code as written: not in
// a template, not where it is only judged.
static bool name_is_undeclared(Typer* t, const Node& n) {
    Sema* s = t->s;
    if (n.ref != 0 || (n.extra != 0 && n.extra != n.tok) || t->in_template || t->judging || t->body_inst != 0 || s->unevaluated != 0) return false;
    const PpToken& word = tok_at(s, n.tok);
    if (word.kind != Tok::Identifier || word.reserved != 0 || tok_is(s, n.tok + 1, Tok::Less) || tok_is(s, n.tok + 1, Tok::ColonColon)) return false;
    Str text = ident_text(s, word.ident);
    if (text.len == 0 || text.data[0] == '_') return false;
    // (Nor "decltype(T())(f) = x;" or "T(*g)(int);", which the parser reads as expressions: a
    // parenthesized name after a ")" is a declarator there.)
    if (n.tok >= 2 && tok_is(s, n.tok + 1, Tok::RParen) &&
        ((tok_is(s, n.tok - 1, Tok::LParen) && tok_is(s, n.tok - 2, Tok::RParen)) ||
         (n.tok >= 3 && tok_is(s, n.tok - 1, Tok::Star) && tok_is(s, n.tok - 2, Tok::LParen) && tok_is(s, n.tok - 3, Tok::RParen)))) {
        return false;
    }
    // (In C a name is looked up in the scopes around it only: one declared elsewhere, in another block or function, is not found.)
    if (s->p->lang_c) {
        // (Not C90, where "if (x > sizeof(enum {a, b}))" declares them in the block around the "if".)
        StrId version = {};
        const Pp* pp = s->p->pp;
        if (!strtab_find(&pp->session->idents, str_lit("__STDC_VERSION__"), &version) || version.value >= pp->macro_of.count || pp->macro_of.data[version.value] == 0) return !sema_name_is_declared(s, word.ident);
        return true;
    }
    return !sema_name_is_declared_outside_blocks(s, word.ident);
}

// "N::f" where N is a namespace and the parser found no declaration of that name in it (nor in
// the namespaces it reaches by using-directives and inline namespaces): an error. Only a plain
// identifier after "::", not followed by "<", outside templates and where only judged.
static void report_missing_namespace_member(Typer* t, const Node& n) {
    Sema* s = t->s;
    if (t->in_template || t->judging || t->body_inst != 0 || s->unevaluated != 0 || s->p->lang_c) return;
    if (n.ref != 0 || n.extra == 0 || n.extra == n.tok || n.tok < 2 || !tok_is(s, n.tok - 1, Tok::ColonColon) || tok_is(s, n.tok + 1, Tok::Less)) return;
    const PpToken& word = tok_at(s, n.tok);
    if (word.kind != Tok::Identifier || word.reserved != 0 || kw_at(s, n.tok - 1) == Kw::template_) return;
    if (n.tok - 1 <= n.extra) return;  // "::name": the global namespace
    QualType type = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, n.extra, n.tok - 1, t->env, &type, &is_namespace, &why) || !is_namespace) return;
    sema_report(s, n.tok, DiagSeverity::Error, DiagCode::NoMember);
}

static void report_undeclared_name(Typer* t, const Node& n) {
    if (name_is_undeclared(t, n)) sema_report(t->s, n.tok, DiagSeverity::Error, DiagCode::UndeclaredIdentifier);
}

// A member function of a class defined inside a function uses a variable or parameter of that function
// that is not static, a reference or const: "int x; struct L { int f() { return x; } };". (A const one may
// not be used as an object, so it is left alone.)
static void report_enclosing_local(Typer* t, const Node& n, u32 decl) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Param) || t->in_template || t->body_inst != 0 || s->unevaluated != 0 || t->function == 0 || p->lang_c) return;
    if (d.flags & (kDeclTemplated | kDeclHidden | kDeclPack | kDeclFriend)) return;
    ScopeKind home_kind = p->scopes.data[d.scope].kind;
    if (home_kind != ScopeKind::Block && home_kind != ScopeKind::Function) return;
    if (n.extra != 0 && n.extra != n.tok) return;
    if (d.kind == DeclKind::Var && (has_specifier(s, decl, Kw::static_) || has_specifier(s, decl, Kw::extern_) || has_specifier(s, decl, Kw::thread_local_) ||
                                    has_specifier(s, decl, Kw::constexpr_) || has_specifier(s, decl, Kw::const_))) return;
    QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef || (canonical(s, type) & kQualConst) != 0) return;
    // The function is a member of a class whose scope lies inside the variable's.
    const Decl& fn = p->decls.data[t->function];
    if (fn.scope == 0 || p->scopes.data[fn.scope].kind != ScopeKind::Class) return;
    bool through_class = false;
    for (u32 sc = fn.scope, steps = 0; sc != 0 && steps < 64; sc = p->scopes.data[sc].parent, ++steps) {
        if (sc == d.scope) {
            if (through_class) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::LocalOfEnclosingFunction);
            return;
        }
        if (p->scopes.data[sc].kind == ScopeKind::Class) through_class = true;
    }
}

Expr name_expr(Typer* t, u32 node, const Node& n, u32 depth) {
    u32 decl = 0;
    u32 inst = 0;
    if (!resolve_name(t, n, &decl, &inst)) {
        report_undeclared_name(t, n);
        report_missing_namespace_member(t, n);
        return unknown();
    }
    through_variable_template_using(t->s->p, &decl);
    if (t->s->p->decls.data[decl].kind == DeclKind::VarTemplate) {
        // A variable template's specialization is a variable of the type declared, with the arguments.
        u32 pattern = 0;
        u32 var_inst = 0;
        if (!variable_instance(t, n, &pattern, &var_inst)) return unknown();
        QualType type = expr_decl_type(t->s, pattern, var_inst);
        if (var_inst != 0 && type != 0 && is_unresolved(t->s, type) && unresolved_why(t->s, type) == Why::Auto) {
            // "template <...> constexpr auto v = init;": as its initializer is typed in the instance.
            Typer there = {};
            typer_begin_inst(t->s, &there, pattern, var_inst);
            Expr made = auto_variable(&there, pattern, depth + 1);
            if (made.type != 0 && !is_unresolved(t->s, made.type)) return made;
        }
        return of_declared(t->s, type, true);
    }
    DeclKind named_kind = t->s->p->decls.data[decl].kind;
    if ((named_kind == DeclKind::FunctionTemplate || named_kind == DeclKind::Function) && tok_is(t->s, n.tok + 1, Tok::Less) && skip_template_args(t->s, n.tok + 1) != 0) {
        // "f<A>" as a value: the function of the template's instance for those arguments, where
        // one template of that name takes them. (The name may be found as a function that is
        // not a template beside them, "&C::GetSolverTime<P>" beside "float GetSolverTime()".)
        Sema* s = t->s;
        u32 fns[4] = {};
        u32 insts[4] = {};
        u32 taking = 0;
        bool none = false;
        if (!template_id_functions(t, n, decl, inst, fns, insts, &taking, &none)) return unknown();
        if (none && t->judging) {
            // (No template of that name takes the arguments, its constraints not holding: the
            // expression is ill-formed, which a requires-expression asks.)
            t->invalid = true;
            return unknown();
        }
        u32 fn = fns[0];
        u32 made = insts[0];
        if (taking != 1 || fn == 0) return unknown();
        QualType type = expr_decl_type(s, fn, made);
        if (type == 0 || is_unresolved(s, type)) return unknown();
        note_callee(s, node_key(t, node), fn, made);
        return lvalue(canonical(s, type));
    }
    if (named_concept(t->s->p, decl) != 0) {
        // "C<int>" as a value: whether the concept holds. (Also of one a using-declaration
        // brings in, "using ranges::forward_range;".)
        Expr e = {};
        e.type = type_builtin(t->s, Builtin::Bool);
        e.category = kPrvalue;
        return e;
    }
    report_enclosing_local(t, n, decl);
    t->use_tok = n.tok;
    Expr named = decl_expr(t, decl, inst, depth);
    t->use_tok = 0;
    return named;
}

// ---- calls ----------------------------------------------------------------------------------

// The function among the declarations of one name (from `first`, in its scope) that a call
// with `argc` arguments means, where that can be told without looking at the arguments' types:
// the only one that can take that many; or, of two that differ only in being const member
// functions, the one for an object with `object_quals`. If several can take that many and all
// return the same type, any of them: the answer wanted is that type. 0 if a template or a
// using-declaration is among them, or more is needed: that is overload resolution's to decide.
// *certain is cleared where the function returned is only one of several that return the same.
u32 pick_function(Sema* s, u32 first, u32 inst, u32 argc, u32 object_quals, bool* certain) {
    *certain = true;
    const Parser* p = s->p;
    u32 scope = p->decls.data[first].scope;
    // The functions of that name, by type: one function may be declared more than once, and
    // its default arguments may be on any of its declarations.
    enum : u32 { kCap = 16 };
    QualType types[kCap] = {};
    u32 decls[kCap] = {};
    u32 required[kCap] = {};
    u32 count = 0;
    u32 steps = 0;
    for (u32 x = first; x != 0; x = p->decls.data[x].prev_named) {
        if (++steps > 256) return 0;
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (d.kind != DeclKind::Function) return 0;  // a template, a using-declaration
        // (One that takes its object as a parameter, "f(this S)", is not one of those the count of
        // arguments picks from: it is the same type as a static member's, and the object is
        // another argument. A call it may be meant for is resolved with the arguments.)
        if (has_explicit_object_param(p, x)) {
            *certain = false;
            continue;
        }
        // (A member of a class template constrained by a requires-clause of its own: not a
        // function of an instance where the clause fails. Two may have the same type, "void
        // Set(const FVector&, const FVector&) requires(Mask == A)" and "... requires(Mask == B)",
        // and are not one function declared twice.)
        if (has_trailing_requires(s, x)) {
            int holds = trailing_clause_holds(s, x, inst);
            if (holds == 0) continue;
            if (holds < 0) return 0;
        }
        QualType type = expr_decl_type(s, x, inst);
        if (type == 0 || is_unresolved(s, type)) return 0;
        type = canonical(s, type);
        const Type& ft = type_of(s, type);
        if (ft.kind != TypeKind::Function) return 0;
        u32 params = 0;
        u32 needed = 0;
        for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) {
            const Decl& pd = p->decls.data[c];
            if (pd.kind != DeclKind::Param) continue;
            const Scope& ps = p->scopes.data[pd.scope];
            if (ps.kind != ScopeKind::Function || ps.owner != x) continue;
            ++params;
            if (pd.init == 0) needed = params;
        }
        if (params != ft.c) return 0;  // a parameter pack, or "(void)" written some other way
        u32 at = 0;
        while (at < count && types[at] != type) ++at;
        if (at == count) {
            if (count == kCap) return 0;
            types[at] = type;
            decls[at] = x;
            required[at] = needed;
            ++count;
        } else if (has_trailing_requires(s, x) || has_trailing_requires(s, decls[at])) {
            // (Two of one type whose requires-clauses both hold: overloads, the one whose clause
            // subsumes the other's chosen, "operator[]() const requires random_access_range<B> &&
            // is_reference_v<...>" over "... requires random_access_range<B>".)
            int order = trailing_clause_order(s, x, decls[at]);
            if (order == 0 && has_trailing_requires(s, x) != has_trailing_requires(s, decls[at])) order = has_trailing_requires(s, x) ? -1 : 1;
            if (order == 0) return 0;
            if (order < 0) {
                decls[at] = x;
                required[at] = needed;
            }
        } else if (needed < required[at]) {
            required[at] = needed;
        }
    }
    u32 fits[kCap] = {};
    u32 fit_count = 0;
    for (u32 i = 0; i < count; ++i) {
        const Type& ft = type_of(s, types[i]);
        if (argc >= required[i] && (argc <= ft.c || (ft.flags & (kTypeVariadic | kTypeNoProto)) != 0)) fits[fit_count++] = i;
    }
    if (fit_count == 0) return 0;
    if (fit_count == 1) return decls[fits[0]];
    if (fit_count == 2) {
        // "T& f()" and "const T& f() const".
        const Type& x = type_of(s, types[fits[0]]);
        const Type& y = type_of(s, types[fits[1]]);
        bool same_params = x.c == y.c && ((x.flags ^ y.flags) & ~kTypeNoexcept) == kTypeConst;
        for (u32 i = 0; same_params && i < x.c; ++i) same_params = s->type_lists.data[x.b + i] == s->type_lists.data[y.b + i];
        if (same_params) {
            bool want_const = (object_quals & kQualConst) != 0;
            return decls[fits[((x.flags & kTypeConst) != 0) == want_const ? 0 : 1]];
        }
    }
    QualType result = type_of(s, types[fits[0]]).a;
    for (u32 i = 1; i < fit_count; ++i) {
        if (canonical(s, type_of(s, types[fits[i]]).a) != canonical(s, result)) return 0;
    }
    *certain = false;
    return decls[fits[0]];
}

Expr call_result(Sema* s, u32 fn, u32 inst) {
    QualType type = expr_decl_type(s, fn, inst);
    if (type == 0 || is_unresolved(s, type)) return unknown();
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function) return unknown();
    return of_declared(s, ft.a, false);
}

// The result of calling the member operator `name` (operator[], operator(), operator->) of a
// class object with `argc` arguments. Those are always members, so the class's own say.
// `call`, if not 0, is the Call node this is the meaning of: the function is noted for it.
// A member function found as a using-declaration alone in its class ("using
// Super::operator->;"): the base's functions of that name, *decl and *inst made those.
static void base_functions_of_using(Sema* s, u32* decl, u32* inst) {
    const Parser* p = s->p;
    for (u32 steps = 0; steps < 8; ++steps) {
        const Decl& d = p->decls.data[*decl];
        if (d.kind != DeclKind::UsingDecl || p->scopes.data[d.scope].kind != ScopeKind::Class || p->scopes.data[d.scope].owner == 0) return;
        for (u32 x = d.prev_named; x != 0; x = p->decls.data[x].prev_named) {
            if (p->decls.data[x].scope == d.scope && p->decls.data[x].name == d.name) return;  // (with functions of its own)
        }
        const BaseSpec* bases = nullptr;
        u32 count = 0;
        Why why = Why::None;
        if (!class_bases(s, p->scopes.data[d.scope].owner, *inst, &bases, &count, &why)) return;
        u32 found = 0;
        u32 found_inst = 0;
        Found in_base = Found::No;
        for (u32 i = 0; i < count && in_base == Found::No; ++i) {
            in_base = lookup_in_class(s, bases[i].decl, bases[i].inst, d.name, &found, &found_inst, &why, 0);
        }
        if (in_base != Found::Yes) return;
        *decl = found;
        *inst = found_inst;
    }
}

// The operator-> a class object is given, from its declarations from `found`: as
// pick_function picks it, or the only one, a template whose arguments are all defaults
// ("template <class T2 = T, enable_if_t<...> = 0> T2* operator->() const", std::shared_ptr's).
// *inst becomes the template's instance.
static u32 pick_arrow(Sema* s, u32 found, u32* inst, u32 quals, bool* certain) {
    u32 fn = pick_function(s, found, *inst, 0, quals, certain);
    if (fn != 0) return fn;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[found];
    for (u32 x = d.prev_named; x != 0; x = p->decls.data[x].prev_named) {
        if (p->decls.data[x].scope == d.scope) return 0;  // (more than one)
    }
    if (d.kind != DeclKind::FunctionTemplate || d.target == 0 || p->decls.data[d.target].kind != DeclKind::Function) return 0;
    u32 made = 0;
    if (deduce_call(s, found, *inst, nullptr, 0, nullptr, 0, &made) != 1) return 0;
    *inst = made;
    *certain = true;
    return d.target;
}

Expr member_operator(Sema* s, Entity cls, u32 quals, u32 name, u32 argc, u64 call = 0) {
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    if (lookup_in_class(s, cls.decl, cls.inst, name, &found, &inst, &why, 0) != Found::Yes) return unknown();
    base_functions_of_using(s, &found, &inst);
    bool certain = false;
    u32 fn = argc == 0 && name == kNameOperatorTok + static_cast<u32>(Tok::Arrow) ? pick_arrow(s, found, &inst, quals, &certain) : pick_function(s, found, inst, argc, quals, &certain);
    if (fn == 0) return unknown();
    if (call != 0 && certain) note_callee(s, call, fn, inst);
    if (call == 0 && certain) want_body(s, fn, inst);
    return call_result(s, fn, inst);
}

// The class an object expression is, for member access: through "->" its pointee.
bool object_class(Typer* t, u32 node, bool arrow, Entity* cls, u32* quals, u8* category, u32 depth) {
    Sema* s = t->s;
    Expr object = type_expr(t, node, depth + 1);
    if (object.type == 0) return false;
    QualType type = object.type;
    *category = object.category;
    if (arrow) {
        // Through a class's operator->, and what that returns, down to a pointer.
        for (u32 steps = 0; canonical_type(s, type).kind == TypeKind::Record; ++steps) {
            const Type c = canonical_type(s, type);
            if (steps == 8) return false;
            Expr next = member_operator(s, Entity{c.a, c.d}, qt_quals(canonical(s, type)), kNameOperatorTok + static_cast<u32>(Tok::Arrow), 0);
            if (next.type == 0) return false;
            type = next.type;
        }
        const Type c = canonical_type(s, type);
        // (An array is its first element's pointer: "Segments->List".)
        if (c.kind != TypeKind::Pointer && c.kind != TypeKind::Array) return false;
        type = canonical(s, c.a);
        *category = kLvalue;
    }
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record) return false;
    *cls = Entity{c.a, c.d};
    *quals = qt_quals(canonical(s, type));
    return true;
}

// The declaration of a member named at `n.tok`, looked up in the object's class.
// At "operator": the name of the operator function written, "operator==", "operator()" or
// "operator new"; 0 for the others (a conversion, a literal operator).
u32 operator_name_at(Sema* s, u32 tok) {
    if (kw_at(s, tok) != Kw::operator_) return 0;
    const PpToken& next = tok_at(s, tok + 1);
    Kw word = kw_of(next);
    if (word == Kw::new_ || word == Kw::delete_) {
        bool array = tok_is(s, tok + 2, Tok::LSquare) && tok_is(s, tok + 3, Tok::RSquare);
        if (word == Kw::new_) return array ? kNameOperatorNewArray : kNameOperatorNew;
        return array ? kNameOperatorDeleteArray : kNameOperatorDelete;
    }
    if (next.kind == Tok::LParen) return tok_is(s, tok + 2, Tok::RParen) ? kNameOperatorCall : 0;
    if (next.kind == Tok::LSquare) return tok_is(s, tok + 2, Tok::RSquare) ? kNameOperatorSubscript : 0;
    switch (next.kind) {
        case Tok::Plus: case Tok::Minus: case Tok::Star: case Tok::Slash: case Tok::Percent: case Tok::Caret:
        case Tok::Amp: case Tok::Pipe: case Tok::Tilde: case Tok::Exclaim: case Tok::Equal: case Tok::Less:
        case Tok::Greater: case Tok::PlusEqual: case Tok::MinusEqual: case Tok::StarEqual: case Tok::SlashEqual:
        case Tok::PercentEqual: case Tok::CaretEqual: case Tok::AmpEqual: case Tok::PipeEqual: case Tok::LessLess:
        case Tok::GreaterGreater: case Tok::LessLessEqual: case Tok::GreaterGreaterEqual: case Tok::EqualEqual:
        case Tok::ExclaimEqual: case Tok::LessEqual: case Tok::GreaterEqual: case Tok::Spaceship: case Tok::AmpAmp:
        case Tok::PipePipe: case Tok::PlusPlus: case Tok::MinusMinus: case Tok::Comma: case Tok::ArrowStar:
        case Tok::Arrow:
            return kNameOperatorTok + static_cast<u32>(next.kind);
        default: return 0;
    }
}

// `written_less`: nullptr to refuse "a.c<T>"; else it is set to the "<" of the template
// arguments written after the member's name, 0 if there are none.
// The type the name `ident` is where the typer's function is: a member of a class it is in
// (as in this instance), or a type of a namespace around it. 0 if it is none of those.
// The type a template's type parameter of the function being typed is in this instance, by
// a name the parser does not look up ("a.TA::f()", after the "."); 0 if no such parameter.
static QualType template_param_named(Typer* t, u32 ident) {
    Sema* s = t->s;
    const Parser* p = s->p;
    // (The parameters are children of the template, around the function and its classes.)
    for (u32 x = t->env.of, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].parent, ++steps) {
        for (u32 c = p->decls.data[x].first_child; c != 0; c = p->decls.data[c].next) {
            const Decl& child = p->decls.data[c];
            if (child.name != ident || (child.kind != DeclKind::TemplateTypeParam && child.kind != DeclKind::TemplateValueParam && child.kind != DeclKind::TemplateTemplateParam)) continue;
            TArg arg = {};
            if (child.kind != DeclKind::TemplateTypeParam || !find_binding(s, t->env.inst, c, &arg) || arg.kind != ArgKind::Type) return 0;
            return arg.type;
        }
    }
    return 0;
}

QualType context_type_named(Typer* t, u32 ident) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (t->env.of == 0) return 0;
    for (u32 sc = p->decls.data[t->env.of].scope, steps = 0; sc != 0 && steps < 64; sc = p->scopes.data[sc].parent, ++steps) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind == ScopeKind::Class && scope.owner != 0) {
            u32 cls = scope.owner;
            u32 cls_inst = 0;
            if (p->decls.data[cls].flags & (kDeclTemplated | kDeclSpecialization)) {
                for (u32 i = t->env.inst; i != 0 && cls_inst == 0; i = s->insts.data[i].parent) {
                    if (s->insts.data[i].pattern == cls) cls_inst = i;
                }
                if (cls_inst == 0) return 0;
            } else {
                bool outside = false;
                cls_inst = owner_inst(s, cls, t->env.inst, &outside);
                if (outside) return 0;
            }
            u32 found = 0;
            u32 found_inst = 0;
            Why why = Why::None;
            Found r = lookup_in_class(s, cls, cls_inst, ident, &found, &found_inst, &why, 0);
            if (r == Found::Unknown) return 0;
            if (r == Found::No) continue;
            DeclKind kind = p->decls.data[found].kind;
            if (kind != DeclKind::Typedef && kind != DeclKind::Class) return 0;
            QualType type = decl_type(s, found, found_inst);
            return type != 0 && !is_unresolved(s, type) ? type : 0;
        }
        if (scope.kind != ScopeKind::Namespace) continue;
        const u32* latest = p->names.find((u64{sc} << 32) | ident);
        if (latest == nullptr || *latest == 0) continue;
        DeclKind kind = p->decls.data[*latest].kind;
        if (kind != DeclKind::Typedef && kind != DeclKind::Class) return 0;
        QualType type = decl_type(s, *latest, 0);
        return type != 0 && !is_unresolved(s, type) ? type : 0;
    }
    return 0;
}

// The conversion function "operator T" written at `op_tok` names, of class `cls` or of a base:
// the one to the type written.
static bool conversion_named(Typer* t, u32 op_tok, Entity cls, u32* decl, u32* inst) {
    Sema* s = t->s;
    const Parser* p = s->p;
    u32 end = op_tok + 1;
    u32 limit = p->toks.count;
    while (end < limit && !tok_is(s, end, Tok::LParen)) {
        u32 after = tok_is(s, end, Tok::Less) ? skip_template_args(s, end) : 0;
        end = after != 0 ? after : end + 1;
        if (end > op_tok + 64) return false;
    }
    QualType target = end < limit ? read_type_id(s, op_tok + 1, end, t->env) : 0;
    if (target == 0 || is_unresolved(s, target)) return false;
    Entity stack[32] = {};
    u32 count = 0;
    stack[count++] = cls;
    for (u32 next = 0; next < count; ++next) {
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        if (!class_pattern(s, stack[next].decl, stack[next].inst, &def, &env, &why)) return false;
        u32 scope = p->decls.data[def].own_scope;
        const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | kNameConversion) : nullptr;
        // (A function that is no template is the one named before a template that could be too: two passes.)
        for (u32 pass = 0; pass < 2; ++pass)
        for (u32 x = found != nullptr ? *found : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            const Decl& d = p->decls.data[x];
            if (pass == 0 && !(d.scope == scope && d.kind == DeclKind::Function && !(d.flags & kDeclTemplated))) continue;
            if (pass == 1 && !(d.scope == scope && d.kind == DeclKind::FunctionTemplate)) continue;
            if (d.scope == scope && d.kind == DeclKind::FunctionTemplate && d.target != 0) {
                // "a.operator int()" of "template <class T> operator T()": its instance for it.
                u32 made = 0;
                if (deduce_conversion(s, x, env, target, &made) == 1) {
                    *decl = d.target;
                    *inst = made;
                    return true;
                }
                continue;
            }
            if (d.scope != scope || d.kind != DeclKind::Function || (d.flags & kDeclTemplated)) continue;
            QualType converts_to = conversion_target(s, x, env);
            if (converts_to == 0 || is_unresolved(s, converts_to) || canonical(s, converts_to) != canonical(s, target)) continue;
            *decl = x;
            *inst = env;
            return true;
        }
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        if (!class_bases(s, def, env, &bases, &base_count, &why)) return false;
        for (u32 i = 0; i < base_count && count < 32; ++i) stack[count++] = Entity{bases[i].decl, bases[i].inst};
    }
    return false;
}

// Whether class `cls` has the class with tag key `key` among its bases, or cannot be told (a base that is not known).
static bool derives_or_unknown(Sema* s, u32 cls, u32 key) {
    Entity stack[32] = {};
    u32 count = 0;
    stack[count++] = Entity{cls, 0};
    for (u32 next = 0; next < count; ++next) {
        u32 def = 0;
        u32 env = 0;
        Why why = Why::None;
        const BaseSpec* bases = nullptr;
        u32 base_count = 0;
        if (!class_pattern(s, stack[next].decl, stack[next].inst, &def, &env, &why) || !class_bases(s, def, env, &bases, &base_count, &why)) return true;
        for (u32 i = 0; i < base_count; ++i) {
            if (bases[i].decl == 0) return true;
            if (tag_key(s, bases[i].decl) == key) return true;
            if (count < 32) stack[count++] = Entity{bases[i].decl, bases[i].inst};
        }
    }
    return false;
}

// Whether data member `member` (a field or a static member variable) is certainly not accessible where `t` is
// typing: it is private (or protected) in its class, and the code is not in that class, nor in one nested in it
// (nor, for a protected one, in a class derived from it), and the class names no friend at all. Only the sure case.
static bool member_access_denied(Typer* t, u32 member, u32 named_class) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Decl& m = p->decls.data[member];
    if (m.kind != DeclKind::Field && m.kind != DeclKind::Var && m.kind != DeclKind::Function) return false;
    u8 access = m.reserved & kDeclAccessMask;
    if (access != kDeclPrivate && access != kDeclProtected) return false;
    if (m.kind == DeclKind::Function && access != kDeclPrivate) return false;  // (a protected function: not looked into)
    if (m.scope == 0 || p->scopes.data[m.scope].kind != ScopeKind::Class) return false;
    u32 owner = p->scopes.data[m.scope].owner;
    if (owner == 0 || p->lang_c) return false;
    // (Only a member of the class the object has: one found in a base is open to a friend of the derived class, and more.)
    if (access == kDeclProtected && (named_class == 0 || tag_key(s, named_class) != tag_key(s, owner))) return false;
    // (A class with a friend declaration, as a declaration or written anywhere in its body: not looked into.)
    for (u32 c = p->decls.data[owner].first_child; c != 0; c = p->decls.data[c].next) {
        if (p->decls.data[c].flags & kDeclFriend) return false;
    }
    {
        u32 at = p->decls.data[owner].tok;
        while (at < p->toks.count && !tok_is(s, at, Tok::LBrace) && !tok_is(s, at, Tok::Semi)) ++at;
        if (at >= p->toks.count || !tok_is(s, at, Tok::LBrace)) return false;
        u32 level = 0;
        for (; at < p->toks.count; ++at) {
            if (tok_is(s, at, Tok::LBrace)) ++level;
            else if (tok_is(s, at, Tok::RBrace) && --level == 0) break;
            else if (kw_at(s, at) == Kw::friend_) return false;
        }
    }
    u32 key = tag_key(s, owner);
    // The classes the code is in: the function's class and those around it, by scope and by declaration.
    u32 starts[3] = {t->function, t->cls, 0};
    for (u32 i = 0; i < 2; ++i) {
        u32 at = starts[i];
        for (u32 steps = 0; at != 0 && steps < 64; at = p->decls.data[at].parent, ++steps) {
            const Decl& a = p->decls.data[at];
            if (a.kind == DeclKind::Class && (at == owner || tag_key(s, at) == key)) return false;
            if (a.kind == DeclKind::Class && access == kDeclProtected) {
                if (derives_or_unknown(s, at, key)) return false;
            }
            for (u32 sc = a.scope, k = 0; sc != 0 && k < 64; sc = p->scopes.data[sc].parent, ++k) {
                u32 o = p->scopes.data[sc].owner;
                if (p->scopes.data[sc].kind == ScopeKind::Class && o != 0) {
                    if (o == owner || tag_key(s, o) == key) return false;
                    if (access == kDeclProtected) {
                        if (derives_or_unknown(s, o, key)) return false;
                    }
                }
            }
        }
    }
    return true;
}

bool member_decl(Typer* t, const Node& n, u32* decl, u32* inst, u32* quals, u8* category, u32 depth, u32* written_less = nullptr) {
    Sema* s = t->s;
    const PpToken& name = tok_at(s, n.tok);
    if (n.first == 0) return false;
    // "a.operator==(b)": the operator function by its name.
    u32 ident = operator_name_at(s, n.tok);
    if (ident == 0 && kw_at(s, n.tok) == Kw::operator_) {
        // "a.operator bool()": the conversion function to the type written, of the object's
        // class or of a base.
        Entity cls = {};
        if (!object_class(t, n.first, n.op == static_cast<u16>(Tok::Arrow), &cls, quals, category, depth)) return false;
        return conversion_named(t, n.tok, cls, decl, inst);
    }
    if (ident != 0 && written_less != nullptr) {
        // "a.operator()<T>()": the arguments after the operator's own tokens.
        u32 after = n.tok + 2;
        if (tok_is(s, n.tok + 1, Tok::LParen) || tok_is(s, n.tok + 1, Tok::LSquare)) after = n.tok + 3;
        if (tok_is(s, after, Tok::Less) && skip_template_args(s, after) != 0) *written_less = after;
    }
    if (ident == 0) {
        if (name.kind != Tok::Identifier || name.reserved != 0) return false;
        // "a.c<T>": for whoever takes the arguments.
        if (tok_is(s, n.tok + 1, Tok::Less) && skip_template_args(s, n.tok + 1) != 0) {
            if (written_less == nullptr) return false;
            *written_less = n.tok + 1;
        }
        ident = name.ident;
    }
    Entity cls = {};
    // (After "template", "p->B::template f<T>()": the qualifier ends before it.)
    u32 after = n.tok >= 2 && kw_at(s, n.tok - 1) == Kw::template_ && tok_is(s, n.tok - 2, Tok::ColonColon) ? n.tok - 1 : n.tok;
    if (after > 0 && tok_is(s, after - 1, Tok::ColonColon)) {
        // "this->_Base::fetch_add(x)": the member as the class the qualifier names has it (a
        // base of the object's class). Only a qualifier of names, "A::B::".
        u32 start = after - 1;
        for (u32 steps = 0; steps < 16 && start >= 2 && tok_is(s, start, Tok::ColonColon); ++steps) {
            if (tok_at(s, start - 1).kind == Tok::Identifier) {
                start -= 2;
                continue;
            }
            // ("this->SListView<ItemType>::GetItems()": a template's name and its arguments.)
            if (!tok_is(s, start - 1, Tok::Greater)) break;
            u32 at = start - 1;
            int depth_angle = 0;
            for (u32 limit = 0; at > 0 && limit < 256; --at, ++limit) {
                depth_angle += static_cast<int>(angles_closed(tok_at(s, at)));
                if (tok_is(s, at, Tok::Less) && --depth_angle == 0) break;
            }
            if (depth_angle != 0 || at < 2 || tok_at(s, at - 1).kind != Tok::Identifier || skip_template_args(s, at) != start) break;
            start = at - 2;
            // ("d.template B<T>::foo()": the keyword before the name, which the qualifier begins at.)
            if (kw_at(s, start) == Kw::template_ && start >= 1) --start;
        }
        ++start;
        if (start >= after - 1 || !(tok_is(s, start - 1, Tok::Arrow) || tok_is(s, start - 1, Tok::Period))) return false;
        if (!object_class(t, n.first, n.op == static_cast<u16>(Tok::Arrow), &cls, quals, category, depth)) return false;
        QualType qualifier = 0;
        bool is_namespace = false;
        Why qualifier_why = Why::None;
        if (start + 1 == after - 1) {
            // One name, which the parser does not look up after "->": a type the object's class
            // has ("_Base", a typedef of its base).
            u32 named = 0;
            u32 named_inst = 0;
            Why named_why = Why::None;
            if (lookup_in_class(s, cls.decl, cls.inst, tok_at(s, start).ident, &named, &named_inst, &named_why, 0) == Found::Yes) {
                DeclKind named_kind = s->p->decls.data[named].kind;
                // (A class by its name is a base, found below: what lookup finds may be the
                // name the class has inside itself.)
                if (named_kind == DeclKind::Typedef) qualifier = decl_type(s, named, named_inst);
            }
            // (The object's class itself by its name, "this->D::f()".)
            if (qualifier == 0 && s->p->decls.data[cls.decl].name == tok_at(s, start).ident) qualifier = type_record(s, tag_key(s, cls.decl), cls.inst);
            // (Or a base of it by its name, "d.C::f()".)
            Entity stack[32] = {};
            u32 count = 0;
            stack[count++] = cls;
            for (u32 next = 0; next < count && qualifier == 0; ++next) {
                u32 def = 0;
                u32 env = 0;
                const BaseSpec* bases = nullptr;
                u32 base_count = 0;
                if (!class_pattern(s, stack[next].decl, stack[next].inst, &def, &env, &named_why) || !class_bases(s, def, env, &bases, &base_count, &named_why)) break;
                for (u32 b = 0; b < base_count && qualifier == 0; ++b) {
                    if (s->p->decls.data[bases[b].decl].name == tok_at(s, start).ident) qualifier = type_record(s, tag_key(s, bases[b].decl), bases[b].inst);
                    if (count < 32) stack[count++] = Entity{bases[b].decl, bases[b].inst};
                }
            }
            // (Or a type the context names, "p->ArrayType::f()" with ArrayType a member of the
            // class the function is in.)
            if (qualifier == 0) qualifier = context_type_named(t, tok_at(s, start).ident);
            // (Or a template's type parameter, "a.TGeometryA::BoundingBox()": what it is here.)
            if (qualifier == 0) qualifier = template_param_named(t, tok_at(s, start).ident);
        }
        if (qualifier == 0 && !read_qualifier(s, start, after - 1, t->env, &qualifier, &is_namespace, &qualifier_why)) return false;
        if (is_namespace || qualifier == 0 || is_unresolved(s, qualifier)) return false;
        const Type qc = canonical_type(s, qualifier);
        if (qc.kind != TypeKind::Record) return false;
        cls = Entity{qc.a, qc.d};
    } else if (!object_class(t, n.first, n.op == static_cast<u16>(Tok::Arrow), &cls, quals, category, depth)) {
        return false;
    }
    Why why = Why::None;
    Found found = lookup_in_class(s, cls.decl, cls.inst, ident, decl, inst, &why, 0);
    if (found == Found::No) {
        t->invalid = true;
        // A name that no member of the object's class (or a base) has: an error, where it is typed
        // as written (not in a template, not where it is only judged).
        bool plain_name = name.kind == Tok::Identifier && !(n.tok > 0 && tok_is(s, n.tok - 1, Tok::Tilde));  // (not a destructor's name, "p->AB::~AB()")
        // (Not of a class that has "using enum E;": the enumerators are its members, which lookup does not follow.)
        bool using_enum = false;
        for (u32 c = s->p->decls.data[cls.decl].first_child; c != 0 && !using_enum; c = s->p->decls.data[c].next) using_enum = s->p->decls.data[c].kind == DeclKind::UsingEnum;
        if (plain_name && !using_enum && !t->in_template && !t->judging && t->body_inst == 0 && s->unevaluated == 0 && !s->p->lang_c) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::NoMember);
    }
    if (found == Found::Yes) through_using(s, decl, inst);
    // (A member function: where every function of that name in its class is private and this code is not in the class, the call
    // is an error whichever one is chosen.)
    bool all_private_functions = false;
    if (found == Found::Yes && s->p->decls.data[*decl].kind == DeclKind::Function && member_access_denied(t, *decl, 0)) {
        all_private_functions = true;
        const Decl& chosen = s->p->decls.data[*decl];
        u32 owner = s->p->scopes.data[chosen.scope].owner;
        for (u32 c = s->p->decls.data[owner].first_child; c != 0; c = s->p->decls.data[c].next) {
            const Decl& other = s->p->decls.data[c];
            if (other.name != chosen.name || (other.kind != DeclKind::Function && other.kind != DeclKind::FunctionTemplate && other.kind != DeclKind::UsingDecl)) continue;
            if (other.kind != DeclKind::Function || !member_access_denied(t, c, 0)) all_private_functions = false;
        }
    }
    if (found == Found::Yes && (all_private_functions || (s->p->decls.data[*decl].kind != DeclKind::Function && member_access_denied(t, *decl, cls.decl)))) {
        if (t->judging) {
            t->invalid = true;
            return false;
        }
        // Plain code is not reported for now: an access error on real engine code was wrong (see docs), so only the judged
        // contexts (SFINAE) use the result until a full-corpus sweep shows no false errors.
    }
    return found == Found::Yes;
}

Expr member_expr(Typer* t, const Node& n, u32 depth) {
    Sema* s = t->s;
    u32 decl = 0;
    u32 inst = 0;
    u32 quals = 0;
    u8 category = kLvalue;
    u32 written_less = 0;
    if (!member_decl(t, n, &decl, &inst, &quals, &category, depth, &written_less)) return unknown();
    const Decl& d = s->p->decls.data[decl];
    switch (d.kind) {
        case DeclKind::Field: {
            // A member of an object that is not an lvalue is an xvalue, unless it is a reference.
            Expr e = field_expr(s, decl, inst, quals);
            QualType declared = expr_decl_type(s, decl, inst);
            TypeKind kind = declared != 0 ? canonical_type(s, declared).kind : TypeKind::None;
            if (e.type != 0 && category != kLvalue && kind != TypeKind::LValueRef && kind != TypeKind::RValueRef) e.category = kXvalue;
            return e;
        }
        case DeclKind::Var: return of_declared(s, expr_decl_type(s, decl, inst), true);
        case DeclKind::Enumerator: return decl_expr(t, decl, inst, depth);
        case DeclKind::VarTemplate: {
            // A static member variable template named through an object, "a.x<int>": the
            // specialization, as "A::x<int>" names it.
            u32 less = written_less;
            if (less == 0) return unknown();
            Temp temp = temp_begin(&s->scratch);
            Array<TArg> args = {};
            args.init(&s->scratch, 8);
            Why why = Why::None;
            u32 pattern = 0;
            u32 var_inst = 0;
            bool ok = read_body_template_args(t, less, &args, &why) &&
                      variable_template_instance(s, template_key(s, decl), inst, args.data, args.count, &pattern, &var_inst, &why);
            temp_end(temp);
            if (!ok) return unknown();
            return of_declared(s, expr_decl_type(s, pattern, var_inst), true);
        }
        // (A static member function named through an object, "((C*)0)->F" in
        // GET_MEMBER_NAME_CHECKED: the function, as "C::F" names it.)
        case DeclKind::Function:
            if (is_static_member(s, decl)) return decl_expr(t, decl, inst, depth);
            return unknown();
        default: return unknown();
    }
}

// The template arguments written after "operator()" in "f.operator()<T, U>(args)", each a type
// or a value, up to 4: false if they are not all known.
bool lambda_explicit_args(Typer* t, const Node& member, TArg* out, u32* count) {
    Sema* s = t->s;
    *count = 0;
    u32 less = member.tok + 3;
    if (!tok_is(s, member.tok + 1, Tok::LParen) || !tok_is(s, member.tok + 2, Tok::RParen) || !tok_is(s, less, Tok::Less)) return true;
    Temp temp = temp_begin(&s->scratch);
    Array<TArg> args = {};
    args.init(&s->scratch, 4);
    Why why = Why::None;
    bool ok = read_body_template_args(t, less, &args, &why) && args.count <= kMaxExplicitOwn;
    for (u32 i = 0; ok && i < args.count; ++i) {
        const TArg& a = args.data[i];
        ok = (a.kind == ArgKind::Type || a.kind == ArgKind::Value) && (a.kind == ArgKind::Value || a.type != 0) && (a.type == 0 || !is_unresolved(s, a.type));
        if (ok) out[(*count)++] = a;
    }
    temp_end(temp);
    return ok;
}

// A call of something that is not a function's name: a pointer or reference to a function, or
// an object with operator().
// `object_node`: the object, where it is not `callee` itself ("f.operator()<T>(args)", whose
// callee is the member).
static bool member_overloads(Sema* s, u32 decl, u32 inst, u32* fns, QualType* pointers, u32* count);
static bool function_overloads(Sema* s, u32 decl, u32* fns, u32* count);

// The type of the pointer "&C::f" (or "&f"), the name of several functions, is where it is given
// to a lambda's parameter `param` declared with "auto" inside, "auto* (C::*Make)(int)": that of
// the one function whose pointer has the parameter's form. 0 if not one.
static QualType overload_of_auto_form(Typer* t, u32 arg, u32 param) {
    Sema* s = t->s;
    const Parser* p = s->p;
    u32 named = arg;
    while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
    if (named == 0 || p->nodes.data[named].kind != NodeKind::Unary || p->nodes.data[named].op != static_cast<u32>(Tok::Amp)) return 0;
    named = p->nodes.data[named].first;
    while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
    if (named == 0 || p->nodes.data[named].kind != NodeKind::Name) return 0;
    u32 decl = 0;
    u32 inst = 0;
    if (!resolve_name(t, p->nodes.data[named], &decl, &inst)) return 0;
    u32 fns[8] = {};
    QualType pointers[8] = {};
    u32 count = 0;
    if (!member_overloads(s, decl, inst, fns, pointers, &count)) {
        if (!function_overloads(s, decl, fns, &count)) return 0;
        for (u32 i = 0; i < count; ++i) pointers[i] = type_pointer(s, canonical(s, decl_type(s, fns[i], 0)) & ~kQualMask);
    }
    QualType declared = expr_decl_type(s, param, 0);
    if (declared == 0) return 0;
    const Type dc = canonical_type(s, declared);
    if (dc.kind == TypeKind::LValueRef || dc.kind == TypeKind::RValueRef) declared = dc.a;
    QualType picked = 0;
    for (u32 i = 0; i < count; ++i) {
        QualType found = 0;
        if (!auto_form_matches(s, canonical(s, declared) & ~kQualMask, pointers[i], &found, 0)) continue;
        if (picked != 0) return 0;
        picked = pointers[i];
    }
    return picked;
}

// How well an argument of `given` fits a parameter of `param`: 0 for the type itself (by
// reference or by value, with qualifiers added), 1 for a standard conversion between numbers
// and pointers, 2 for anything else that converts.
static u32 closure_arg_rank(Sema* s, const Expr& given, QualType param) {
    const Type pc = canonical_type(s, param);
    QualType wanted = pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef ? canonical(s, pc.a) : canonical(s, param);
    if ((wanted & ~kQualMask) == (canonical(s, given.type) & ~kQualMask)) return 0;
    auto scalar = [&](QualType q) {
        const Type x = canonical_type(s, q);
        return (x.kind == TypeKind::Builtin && x.builtin != Builtin::Void) || x.kind == TypeKind::Pointer || x.kind == TypeKind::Enum || x.kind == TypeKind::MemberPointer;
    };
    return scalar(given.type) && scalar(wanted) ? 1 : 2;
}

// A call of an object of a class whose bases are lambdas' closures, "template <class... Ts>
// struct TOverloaded : Ts... { using Ts::operator()...; }": the closure whose call fits the
// arguments best, each argument ranked as overload resolution ranks it, a lambda with no
// "auto" parameters before one with them where they fit alike (TypedElementMetaData.cpp).
// The call is noted for the generator as a call of that closure. The class's own operator()s
// (not templates) take part too, "bool operator()(is_ready_arg_t)" beside "using
// Continuation::operator();" in continuable's proxy_continuable: one fits as a lambda with no
// "auto" parameters does.
Expr call_closure_bases(Typer* t, u64 call, u32 callee, u32 argc, u32 depth, const BaseSpec* bases, u32 base_count, u32 def, u32 env) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (argc > kMaxCallArgs) return unknown();
    Expr args[kMaxCallArgs] = {};
    u32 at = 0;
    for (u32 arg = p->nodes.data[callee].next; arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::InitList || !typed_arguments(t, arg, args, &at, depth)) return unknown();
    }
    if (at != argc) return unknown();
    u32 best = ~0u;
    u32 best_ranks[kMaxCallArgs] = {};
    bool best_generic = false;
    bool ambiguous = false;
    QualType best_function = 0;
    u32 own_first = def != 0 ? p->decls.data[def].first_child : 0;
    u32 own = own_first;
    u32 best_own = 0;
    for (u32 i = 0; i < base_count || own != 0; ++i) {
        u32 own_fn = 0;
        if (i >= base_count) {
            // (The class's own, after the closures.)
            own_fn = own;
            own = p->decls.data[own].next;
            if (p->decls.data[own_fn].name != kNameOperatorCall || p->decls.data[own_fn].kind != DeclKind::Function) continue;
        } else if (bases[i].decl != 0) {
            continue;
        }
        QualType closure = own_fn == 0 ? bases[i].inst : 0;
        QualType function = own_fn != 0 ? decl_type(s, own_fn, env) : depth < 48 ? body_closure_function(t, closure, args, argc) : 0;
        if (function == 0 || is_unresolved(s, function)) continue;
        const Type ft = canonical_type(s, function);
        if (ft.kind != TypeKind::Function || ft.c < argc || (own_fn != 0 && ft.c != argc)) continue;
        u32 ranks[kMaxCallArgs] = {};
        bool viable = true;
        for (u32 k = 0; k < argc && viable; ++k) {
            QualType param = s->type_lists.data[ft.b + k];
            int converts = expr_converts(s, args[k], param);
            if (converts < 0) return unknown();
            viable = converts == 1;
            if (viable) ranks[k] = closure_arg_rank(s, args[k], param);
        }
        if (!viable) continue;
        const Type cc = own_fn == 0 ? canonical_type(s, closure) : Type{};
        bool generic = false;
        for (u32 param = own_fn == 0 ? p->nodes.data[cc.a].ref : 0, k = 0; param != 0 && k < p->nodes.data[cc.a].op; param = p->decls.data[param].next, ++k) {
            QualType declared = expr_decl_type(s, param, cc.d);
            generic = generic || declared == 0 || (is_unresolved(s, declared) && unresolved_why(s, declared) == Why::Auto);
        }
        if (best == ~0u) {
            best = i;
            best_own = own_fn;
            best_generic = generic;
            best_function = function;
            for (u32 k = 0; k < argc; ++k) best_ranks[k] = ranks[k];
            continue;
        }
        bool better = false;
        bool worse = false;
        for (u32 k = 0; k < argc; ++k) {
            better = better || ranks[k] < best_ranks[k];
            worse = worse || ranks[k] > best_ranks[k];
        }
        if (!better && !worse) {
            better = best_generic && !generic;
            worse = !best_generic && generic;
        }
        if (better && !worse) {
            best = i;
            best_own = own_fn;
            best_generic = generic;
            best_function = function;
            ambiguous = false;
            for (u32 k = 0; k < argc; ++k) best_ranks[k] = ranks[k];
        } else if (better == worse) {
            ambiguous = true;
        }
    }
    if (best == ~0u || ambiguous) {
        t->invalid = true;
        return unknown();
    }
    if (best_own != 0) {
        if (call != 0) note_callee(s, call, best_own, env);
        return of_declared(s, canonical_type(s, best_function).a, false);
    }
    if (call != 0) s->callees.put(call, (u64{0xFFFFFFFDu} << 32) | qt_index(bases[best].inst));
    return of_declared(s, canonical_type(s, best_function).a, false);
}

Expr call_object(Typer* t, u64 call, u32 callee, u32 argc, u32 depth, u32 object_node = 0) {
    Sema* s = t->s;
    Expr object = type_expr(t, object_node != 0 ? object_node : callee, depth + 1);
    if (object.type == 0) return unknown();
    Type c = canonical_type(s, object.type);
    if (object_node != 0 && c.kind == TypeKind::Pointer && canonical_type(s, c.a).kind == TypeKind::Closure) {
        // ("p->operator()(args)": the closure p points to.)
        object = lvalue(c.a);
        c = canonical_type(s, object.type);
    }
    if (c.kind == TypeKind::Closure) {
        // A lambda's object: what its body returns, if it takes that many arguments. The
        // result was worked out where the lambda is written.
        const Parser* p = s->p;
        Expr expanded[kMaxCallArgs] = {};
        u32 expanded_count = 0;
        bool packs = false;
        for (u32 arg = p->nodes.data[callee].next; arg != 0; arg = p->nodes.data[arg].next) packs = packs || p->nodes.data[arg].kind == NodeKind::Pack;
        if (packs) {
            // ("f(args...)": an argument for each element of the pack.)
            for (u32 arg = p->nodes.data[callee].next; arg != 0; arg = p->nodes.data[arg].next) {
                if (!typed_arguments(t, arg, expanded, &expanded_count, depth)) return unknown();
            }
            argc = expanded_count;
        }
        // (Its first parameter the object, "[](this auto&& self)": the closure is given for it, ahead of the arguments.)
        u32 first_param = p->nodes.data[c.a].ref;
        bool explicit_object = first_param != 0 && (p->decls.data[first_param].reserved & kParamExplicitObject) != 0;
        if (explicit_object) ++argc;
        const QualType* result = s->closure_results.find(closure_key(c.a, c.d, c.b));
        // (Parameters with defaults may be left out.)
        u32 required = 0;
        for (u32 param = s->p->nodes.data[c.a].ref, i = 0; param != 0 && i < s->p->nodes.data[c.a].op; param = s->p->decls.data[param].next, ++i) {
            if (s->p->decls.data[param].init != 0) break;
            ++required;
        }
        bool any_more = lambda_c_variadic(s, c.a);
        if (lambda_pack_param(s, c.a) == 0 ? ((argc > s->p->nodes.data[c.a].op && !any_more) || argc < required) : argc + 1 < s->p->nodes.data[c.a].op) {
            // (A lambda does not take that many: no call, which a requirement or a
            // substitution asks about, "can TUniqueFunction<void(A, B)> hold []() {}".)
            t->invalid = true;
            return unknown();
        }
        if (t->judging && !explicit_object && result != nullptr && *result != 0 && lambda_pack_param(s, c.a) == 0 && c.b == 0) {
            // (Judged: an argument that certainly does not convert to its parameter, "is
            // [](A&){} invocable with a B&", makes no call. Not of a lambda written in one with
            // template parameters, "[](const ProxyType* Proxy)" in "[]<typename ProxyType>(...)":
            // its parameters' types are those of the closure's own binding, not the written ones.)
            u32 arg = p->nodes.data[callee].next;
            for (u32 param = p->nodes.data[c.a].ref, i = 0; param != 0 && i < argc && i < p->nodes.data[c.a].op; param = p->decls.data[param].next, ++i) {
                Expr given = {};
                if (packs) {
                    given = expanded[i];
                } else {
                    if (arg == 0) break;
                    given = type_expr(t, arg, depth + 1);
                    arg = p->nodes.data[arg].next;
                }
                QualType declared = expr_decl_type(s, param, c.d);
                if (declared == 0 || is_unresolved(s, declared)) continue;
                if (given.type == 0 || is_unresolved(s, given.type)) continue;
                if (expr_converts(s, given, declared) == 0) {
                    t->invalid = true;
                    return unknown();
                }
            }
        }
        if (result == nullptr || *result == 0) {
            // One with "auto" parameters, perhaps: what it returns for arguments of these types.
            Expr args[kMaxCallArgs] = {};
            u32 at = 0;
            if (argc > kMaxCallArgs) return unknown();
            if (explicit_object) args[at++] = object;
            if (packs) {
                for (u32 i = 0; i < expanded_count; ++i) args[at + i] = expanded[i];
                at += expanded_count;
            }
            u32 param_at = p->nodes.data[c.a].ref;
            if (explicit_object) param_at = p->decls.data[param_at].next;
            for (u32 arg = p->nodes.data[callee].next; arg != 0 && at < argc && !packs; arg = p->nodes.data[arg].next) {
                // ("{}" has no type: left for a parameter whose type it does not tell.)
                args[at] = p->nodes.data[arg].kind == NodeKind::InitList ? Expr{} : type_expr(t, arg, depth + 1);
                if (args[at].type == 0 && p->nodes.data[arg].kind != NodeKind::InitList) {
                    // ("&C::f" of several functions, given to "auto* (C::*Make)(int)": the one
                    // of that form.)
                    QualType picked = param_at != 0 ? overload_of_auto_form(t, arg, param_at) : 0;
                    if (picked == 0) return unknown();
                    args[at] = prvalue(picked);
                }
                ++at;
                if (param_at != 0) param_at = p->decls.data[param_at].next;
            }
            QualType function = at == argc && depth < 48 ? body_closure_function(t, object.type, args, argc) : 0;
            if (function == 0) return unknown();
            if (call != 0) s->callees.put(call, (u64{0xFFFFFFFDu} << 32) | qt_index(canonical(s, object.type)));
            return of_declared(s, canonical_type(s, function).a, false);
        }
        if (call != 0) s->callees.put(call, (u64{0xFFFFFFFDu} << 32) | qt_index(canonical(s, object.type)));
        return of_declared(s, *result, false);
    }
    if (c.kind == TypeKind::Record) {
        u32 closures_def = 0;
        u32 closures_env = 0;
        const BaseSpec* closure_bases = nullptr;
        u32 closure_base_count = 0;
        Why closures_why = Why::None;
        bool any_closure = false;
        if (class_pattern(s, c.a, c.d, &closures_def, &closures_env, &closures_why) &&
            class_bases(s, closures_def, closures_env, &closure_bases, &closure_base_count, &closures_why)) {
            for (u32 i = 0; i < closure_base_count; ++i) any_closure = any_closure || closure_bases[i].decl == 0;
        }
        if (any_closure) return call_closure_bases(t, call, callee, argc, depth, closure_bases, closure_base_count, closures_def, closures_env);
        Expr quick = member_operator(s, Entity{c.a, c.d}, qt_quals(canonical(s, object.type)), kNameOperatorCall, argc, call);
        // (Which function it is may not be told by that, though what it returns is: two that
        // differ in what they take. Then it is chosen below, for whoever generates the call.)
        bool chosen = call == 0 || s->callees.find(call) != nullptr;
        // (Not where judged, "is F invocable with these": one operator() that takes that many arguments may still not take these,
        // "int&&" given an lvalue.)
        if ((quick.type != 0 && chosen && !t->judging) || argc > kMaxCallArgs) return quick;
        // Not told by the number of arguments: the class's operator() chosen for their types.
        const Parser* p = s->p;
        Expr args[kMaxCallArgs] = {};
        u32 list_nodes[kMaxCallArgs] = {};
        bool any_list = false;
        u32 at = 0;
        for (u32 arg = p->nodes.data[callee].next; arg != 0; arg = p->nodes.data[arg].next) {
            if (p->nodes.data[arg].kind == NodeKind::InitList && !t->in_template && at < kMaxCallArgs) {
                // "f({a, b})": the list has no type; the operator() chosen says what it makes.
                args[at] = list_argument(t, arg, depth);
                if (args[at].type == 0) return quick;
                list_nodes[at++] = arg;
                any_list = true;
                continue;
            }
            if (!typed_arguments(t, arg, args, &at, depth)) return quick;
        }
        u32 found = 0;
        u32 inst = 0;
        Why why = Why::None;
        Found has = lookup_in_class(s, c.a, c.d, kNameOperatorCall, &found, &inst, &why, 0);
        if (has == Found::No) {
            // (No operator(), nor a conversion to a pointer to a function: it cannot be called,
            // "decltype(std::declval<TArray<int>&>()())" fails, as TInvokeResult_T has it.)
            Expr converted = {};
            int by_conversion = class_scalar_conversion(s, object, true, &converted);
            if (by_conversion == 0) t->invalid = true;
            // (A conversion to a pointer to a function: the call is a call of what it gives, a
            // surrogate call function, [over.call.object]; it returns what that function does.)
            const Type target = by_conversion == 1 && converted.type != 0 && !is_unresolved(s, converted.type) ? canonical_type(s, converted.type) : Type{};
            const Type pointee = target.kind == TypeKind::Pointer ? canonical_type(s, target.a) : Type{};
            if (pointee.kind == TypeKind::Function && quick.type == 0) {
                if (argc < pointee.c || (argc > pointee.c && !(pointee.flags & (kTypeVariadic | kTypeNoProto)))) {
                    t->invalid = true;
                    return unknown();
                }
                return of_declared(s, pointee.a, false);
            }
        }
        if (has != Found::Yes) return quick;
        OverloadResult r = resolve_call(s, t->function, found, kNameOperatorCall, inst, &object, args, at, false, nullptr, 0);
        if (r.kind == Overload::None) {
            // (No operator() takes the arguments, their constraints not holding, nor is there a
            // conversion to a pointer to a function: "requires { ranges::begin(i); }" of an int.)
            Expr converted = {};
            if (class_scalar_conversion(s, object, true, &converted) == 0) t->invalid = true;
        }
        if (r.kind == Overload::Chosen && any_list && !lists_make_parameters(t, r, args, list_nodes, at, depth)) return quick;
        if (call != 0) {
            if (r.kind == Overload::Chosen) {
                judge_chosen(t, r.decl);
                note_callee(s, call, r.decl, r.inst);
            } else {
                s->callees.put(call, (u64{0xFFFFFFFFu} << 32) | r.why);
            }
        }
        return r.kind == Overload::Chosen || r.kind == Overload::AllReturn ? r.value : quick;
    }
    // A function, or a pointer to one: what the type says it returns. The arguments' types
    // are not looked at: there is nothing to choose between. Their number is: a function type
    // has no defaults, so one that takes another number is no call, which a substitution asks
    // about ("decltype(f(a, b))" in Invoke, for an f that takes one).
    QualType function = canonical(s, object.type);
    if (c.kind == TypeKind::Pointer) {
        function = canonical(s, c.a);
        c = type_of(s, function);
    }
    if (c.kind != TypeKind::Function) return unknown();
    if (argc < c.c || (argc > c.c && !(c.flags & (kTypeVariadic | kTypeNoProto)))) {
        t->invalid = true;
        return unknown();
    }
    if (t->judging) {
        // (Judged: an argument that certainly does not convert to its parameter makes no call,
        // "decltype(pf(make<const int&>::it()))" for a "void (*pf)(int&)".)
        const Parser* p = s->p;
        u32 arg = p->nodes.data[callee].next;
        for (u32 i = 0; i < c.c && arg != 0; ++i, arg = p->nodes.data[arg].next) {
            if (p->nodes.data[arg].kind == NodeKind::InitList || p->nodes.data[arg].kind == NodeKind::Pack) break;
            Expr given = type_expr(t, arg, depth + 1);
            QualType declared = canonical(s, s->type_lists.data[c.b + i]);
            if (given.type == 0 || is_unresolved(s, given.type) || is_unresolved(s, declared)) continue;
            if (expr_converts(s, given, declared) == 0) {
                t->invalid = true;
                return unknown();
            }
        }
    }
    if (call != 0) s->callees.put(call, (u64{0xFFFFFFFCu} << 32) | qt_index(function));
    return of_declared(s, c.a, false);
}

// The functions clang-cl knows without a declaration, by what they return.
Expr builtin_call(Sema* s, u32 tok) {
    const PpToken& name = tok_at(s, tok);
    if (name.kind != Tok::Identifier) return unknown();
    Str text = ident_text(s, name.ident);
    struct Known {
        const char* name;
        Builtin result;
    };
    static const Known known[] = {
        {"__debugbreak", Builtin::Void},          {"__builtin_trap", Builtin::Void},
        {"__builtin_verbose_trap", Builtin::Void},
        {"__va_start", Builtin::Void},            {"__builtin_va_start", Builtin::Void},
        {"__builtin_va_end", Builtin::Void},      {"__builtin_va_copy", Builtin::Void},
        {"__builtin_unreachable", Builtin::Void}, {"__builtin_expect", Builtin::Long},
        {"__builtin_assume", Builtin::Void},      {"_mm_prefetch", Builtin::Void},
        {"__assume", Builtin::Void},              {"__fastfail", Builtin::Void},
        {"__popcnt16", Builtin::UShort},          {"__emulu", Builtin::ULongLong},
        {"__emul", Builtin::LongLong},
        {"_byteswap_ushort", Builtin::UShort},    {"_byteswap_ulong", Builtin::ULong},
        {"_byteswap_uint64", Builtin::ULongLong},
        {"_rotl8", Builtin::UChar},               {"_rotr8", Builtin::UChar},
        {"_rotl16", Builtin::UShort},             {"_rotr16", Builtin::UShort},
        {"_rotl", Builtin::UInt},                 {"_rotr", Builtin::UInt},
        {"_lrotl", Builtin::ULong},               {"_lrotr", Builtin::ULong},
        {"_rotl64", Builtin::ULongLong},          {"_rotr64", Builtin::ULongLong},
        {"__builtin_nans", Builtin::Double},      {"__builtin_nansf", Builtin::Float},     {"__builtin_nansl", Builtin::LongDouble},
        {"__builtin_issignaling", Builtin::Int},  {"__builtin_issubnormal", Builtin::Int}, {"__builtin_iszero", Builtin::Int},
        {"__builtin_isfpclass", Builtin::Int},
        {"__builtin_add_overflow", Builtin::Bool}, {"__builtin_sub_overflow", Builtin::Bool},
        {"__builtin_mul_overflow", Builtin::Bool},
        {"__builtin_sadd_overflow", Builtin::Bool}, {"__builtin_saddl_overflow", Builtin::Bool}, {"__builtin_saddll_overflow", Builtin::Bool},
        {"__builtin_uadd_overflow", Builtin::Bool}, {"__builtin_uaddl_overflow", Builtin::Bool}, {"__builtin_uaddll_overflow", Builtin::Bool},
        {"__builtin_ssub_overflow", Builtin::Bool}, {"__builtin_ssubl_overflow", Builtin::Bool}, {"__builtin_ssubll_overflow", Builtin::Bool},
        {"__builtin_usub_overflow", Builtin::Bool}, {"__builtin_usubl_overflow", Builtin::Bool}, {"__builtin_usubll_overflow", Builtin::Bool},
        {"__builtin_smul_overflow", Builtin::Bool}, {"__builtin_smull_overflow", Builtin::Bool}, {"__builtin_smulll_overflow", Builtin::Bool},
        {"__builtin_umul_overflow", Builtin::Bool}, {"__builtin_umull_overflow", Builtin::Bool}, {"__builtin_umulll_overflow", Builtin::Bool},
        {"__builtin_rotateleft32", Builtin::UInt}, {"__builtin_rotateright32", Builtin::UInt},
        {"__builtin_rotateleft64", Builtin::ULongLong}, {"__builtin_rotateright64", Builtin::ULongLong},
        {"__builtin_popcount", Builtin::Int},     {"__builtin_popcountll", Builtin::Int},
        {"__builtin_popcountl", Builtin::Int},    {"__builtin_clzl", Builtin::Int},       {"__builtin_ctzl", Builtin::Int},
        {"__builtin_ffs", Builtin::Int},          {"__builtin_ffsl", Builtin::Int},       {"__builtin_ffsll", Builtin::Int},
        {"__builtin_clrsb", Builtin::Int},        {"__builtin_clrsbl", Builtin::Int},     {"__builtin_clrsbll", Builtin::Int},
        {"__builtin_parity", Builtin::Int},       {"__builtin_parityl", Builtin::Int},    {"__builtin_parityll", Builtin::Int},
        {"__builtin_constant_p", Builtin::Int}, {"__builtin_classify_type", Builtin::Int},
        {"__builtin_huge_vall", Builtin::LongDouble}, {"__builtin_infl", Builtin::LongDouble}, {"__builtin_nanl", Builtin::LongDouble},
        {"__popcnt", Builtin::UInt},              {"__popcnt64", Builtin::ULongLong},
        {"__lzcnt16", Builtin::UShort},           {"__lzcnt", Builtin::UInt},
        {"__lzcnt64", Builtin::ULongLong},
        {"__builtin_ia32_tzcnt_u16", Builtin::UShort}, {"__builtin_ia32_tzcnt_u32", Builtin::UInt},
        {"__builtin_ia32_tzcnt_u64", Builtin::ULongLong},
        {"__builtin_ia32_addcarryx_u32", Builtin::UChar}, {"__builtin_ia32_addcarryx_u64", Builtin::UChar},
        {"__builtin_ia32_subborrow_u32", Builtin::UChar}, {"__builtin_ia32_subborrow_u64", Builtin::UChar},
        {"__builtin_huge_val", Builtin::Double},  {"__builtin_huge_valf", Builtin::Float},
        {"__builtin_inf", Builtin::Double},       {"__builtin_inff", Builtin::Float},
        {"__builtin_nan", Builtin::Double},       {"__builtin_nanf", Builtin::Float},
        {"__builtin_clz", Builtin::Int},          {"__builtin_clzll", Builtin::Int},
        {"__builtin_ctz", Builtin::Int},          {"__builtin_ctzll", Builtin::Int},
        {"__builtin_bswap16", Builtin::UShort},   {"__builtin_bswap32", Builtin::UInt},
        {"__builtin_bswap64", Builtin::ULongLong},
        {"__builtin_is_constant_evaluated", Builtin::Bool},
        {"__builtin_isgreater", Builtin::Int},    {"__builtin_isgreaterequal", Builtin::Int},
        {"__builtin_isless", Builtin::Int},       {"__builtin_islessequal", Builtin::Int},
        {"__builtin_islessgreater", Builtin::Int}, {"__builtin_isunordered", Builtin::Int},
        // What the standard library's atomics read and write memory with.
        {"__iso_volatile_load8", Builtin::Char},  {"__iso_volatile_load16", Builtin::Short},
        {"__iso_volatile_load32", Builtin::Int},  {"__iso_volatile_load64", Builtin::LongLong},
        {"__iso_volatile_store8", Builtin::Void}, {"__iso_volatile_store16", Builtin::Void},
        {"__iso_volatile_store32", Builtin::Void}, {"__iso_volatile_store64", Builtin::Void},
        // What the standard library's strings and <cmath> are written with, for clang.
        {"__builtin_strlen", Builtin::ULongLong}, {"__builtin_wcslen", Builtin::ULongLong},
        {"__builtin_memcmp", Builtin::Int},       {"__builtin_wmemcmp", Builtin::Int},
        {"__builtin_ceil", Builtin::Double},      {"__builtin_ceilf", Builtin::Float},     {"__builtin_ceill", Builtin::LongDouble},
        {"__builtin_floor", Builtin::Double},     {"__builtin_floorf", Builtin::Float},    {"__builtin_floorl", Builtin::LongDouble},
        {"__builtin_trunc", Builtin::Double},     {"__builtin_truncf", Builtin::Float},    {"__builtin_truncl", Builtin::LongDouble},
        {"__builtin_round", Builtin::Double},     {"__builtin_roundf", Builtin::Float},    {"__builtin_roundl", Builtin::LongDouble},
        {"__builtin_copysign", Builtin::Double},  {"__builtin_copysignf", Builtin::Float}, {"__builtin_copysignl", Builtin::LongDouble},
        {"__builtin_isnan", Builtin::Int},        {"__builtin_isinf", Builtin::Int},       {"__builtin_isfinite", Builtin::Int},
        {"__builtin_isnormal", Builtin::Int},     {"__builtin_signbit", Builtin::Int},     {"__builtin_fpclassify", Builtin::Int},
        {"__builtin_prefetch", Builtin::Void}, {"__builtin_setjmp", Builtin::Int}, {"__builtin_longjmp", Builtin::Void},
        {"__rdtsc", Builtin::ULongLong},          {"__builtin_readcyclecounter", Builtin::ULongLong},
        {"__builtin_ia32_tpause", Builtin::UChar}, {"__builtin_ia32_umwait", Builtin::UChar}, {"__builtin_ia32_umonitor", Builtin::Void},
        // What std::coroutine_handle is written with: a coroutine's frame resumed, destroyed, asked.
        {"__builtin_coro_resume", Builtin::Void}, {"__builtin_coro_destroy", Builtin::Void}, {"__builtin_coro_done", Builtin::Bool},
    };
    for (const Known& k : known) {
        if (text.len == std::strlen(k.name) && std::memcmp(text.data, k.name, text.len) == 0) return prvalue(type_builtin(s, k.result));
    }
    // (Of complex numbers: the conjugate, and the real and imaginary parts.)
    static const char* const complex_parts[] = {"__builtin_conj", "__builtin_creal", "__builtin_cimag"};
    for (const char* one : complex_parts) {
        u64 len = std::strlen(one);
        if (text.len < len || text.len > len + 1 || std::memcmp(text.data, one, len) != 0) continue;
        char suffix = text.len > len ? text.data[len] : 0;
        if (suffix != 0 && suffix != 'f' && suffix != 'l') continue;
        QualType part = type_builtin(s, suffix == 'f' ? Builtin::Float : suffix == 'l' ? Builtin::LongDouble : Builtin::Double);
        return prvalue(one[11] == 'o' ? type_complex(s, part) : part);
    }
    // (Where the function returns to, and its frame: addresses.)
    if (str_eq(text, str_lit("__builtin_return_address")) || str_eq(text, str_lit("__builtin_frame_address")) || str_eq(text, str_lit("_ReturnAddress")) ||
        str_eq(text, str_lit("_AddressOfReturnAddress"))) {
        return prvalue(type_pointer(s, type_builtin(s, Builtin::Void)));
    }
    // (Bytes in the caller's frame.)
    if (str_eq(text, str_lit("__builtin_alloca")) || str_eq(text, str_lit("__builtin_alloca_uninitialized")) ||
        str_eq(text, str_lit("__builtin_alloca_with_align")) || str_eq(text, str_lit("__builtin_alloca_with_align_uninitialized"))) {
        return prvalue(type_pointer(s, type_builtin(s, Builtin::Void)));
    }
    // (A coroutine's promise from its frame or the frame from it, and a frame that does nothing.)
    if (str_eq(text, str_lit("__builtin_coro_promise")) || str_eq(text, str_lit("__builtin_coro_noop"))) return prvalue(type_pointer(s, type_builtin(s, Builtin::Void)));
    // (It returns the pointer it is given, as a void*.)
    if (str_eq(text, str_lit("__builtin_assume_aligned"))) return prvalue(type_pointer(s, type_builtin(s, Builtin::Void)));
    // (They return the destination.)
    if (str_eq(text, str_lit("__builtin_memcpy")) || str_eq(text, str_lit("__builtin_memmove")) || str_eq(text, str_lit("__builtin___memcpy_chk")) ||
        str_eq(text, str_lit("__builtin___memmove_chk"))) {
        return prvalue(type_pointer(s, type_builtin(s, Builtin::Void)));
    }
    // (The size of the object a pointer points into.)
    if (str_eq(text, str_lit("__builtin_object_size"))) return prvalue(type_builtin(s, Builtin::ULongLong));
    // (It returns where the character is, in the string it is given; clang declares it as "char* (char const*, ...)",
    // so "char* p = __builtin_char_memchr(const_string, c, n);" is accepted.)
    if (str_eq(text, str_lit("__builtin_char_memchr"))) return prvalue(type_pointer(s, type_builtin(s, Builtin::Char)));
    if (str_eq(text, str_lit("__builtin_wmemchr"))) return prvalue(type_pointer(s, type_builtin(s, Builtin::WChar) | kQualConst));
    // Where the call is written: the file's name, and the line.
    if (str_eq(text, str_lit("__builtin_FILE")) || str_eq(text, str_lit("__builtin_FUNCTION")) || str_eq(text, str_lit("__builtin_FUNCSIG"))) {
        return prvalue(type_pointer(s, type_builtin(s, Builtin::Char) | kQualConst));
    }
    if (str_eq(text, str_lit("__builtin_LINE")) || str_eq(text, str_lit("__builtin_COLUMN"))) return prvalue(type_builtin(s, Builtin::UInt));
    // "_InterlockedExchange(p, v)" and its kind, on a long, or on what the name ends with: 8,
    // 16 or 64 bits, or a pointer. Each gives a value of that type.
    if (text.len > 12 && std::memcmp(text.data, "_Interlocked", 12) == 0) {
        Str rest = Str{text.data + 12, text.len - 12};
        Builtin held = Builtin::Long;
        bool pointer = false;
        if (rest.len > 7 && std::memcmp(rest.data + rest.len - 7, "Pointer", 7) == 0) {
            pointer = true;
            rest.len -= 7;
        } else if (rest.len > 2 && std::memcmp(rest.data + rest.len - 2, "64", 2) == 0) {
            held = Builtin::LongLong;
            rest.len -= 2;
        } else if (rest.len > 2 && std::memcmp(rest.data + rest.len - 2, "16", 2) == 0) {
            held = Builtin::Short;
            rest.len -= 2;
        } else if (rest.len > 1 && rest.data[rest.len - 1] == '8') {
            held = Builtin::Char;
            rest.len -= 1;
        }
        static const char* const operations[] = {"Exchange", "CompareExchange", "ExchangeAdd", "And", "Or", "Xor", "Increment", "Decrement"};
        for (u32 i = 0; i < 8; ++i) {
            if (!str_eq(rest, str_from_cstr(operations[i])) || (pointer && i > 1)) continue;
            return prvalue(pointer ? type_pointer(s, type_builtin(s, Builtin::Void)) : type_builtin(s, held));
        }
    }
    return unknown();
}

// The compiler's own functions on vectors, which the SSE headers are written with. Those that
// give a vector of their first argument's type: the shuffles by an immediate, square roots,
// and the comparisons, whose answer is a vector of all-ones and zero elements of that type.
// "__builtin_shufflevector(a, b, i...)" gives as many of a's elements as there are indices.
QualType node_type(Typer* t, u32 type_node);

// The compiler's own atomic operations on what a pointer points to, a whole number or a
// pointer: "__atomic_fetch_add(p, v, order)" and its kind and "__atomic_exchange_n" give what
// was there, "__atomic_load_n" what is there, "__atomic_store_n" nothing, and
// "__atomic_compare_exchange_n" whether it exchanged.
Expr atomic_builtin_call(Typer* t, u32 tok, u32 first_arg, u32 depth) {
    Sema* s = t->s;
    const PpToken& name = tok_at(s, tok);
    if (name.kind != Tok::Identifier) return unknown();
    Str text = ident_text(s, name.ident);
    if (str_eq(text, str_lit("__sync_synchronize"))) return first_arg == 0 ? prvalue(type_builtin(s, Builtin::Void)) : unknown();
    if (first_arg == 0) return unknown();
    if (str_eq(text, str_lit("__builtin_addressof"))) {
        // The address of its operand, whatever operator& the operand's class has.
        Expr operand = type_expr(t, first_arg, depth + 1);
        if (operand.type == 0 || operand.category != kLvalue || s->p->nodes.data[first_arg].next != 0) return unknown();
        return prvalue(type_pointer(s, operand.type));
    }
    if (str_eq(text, str_lit("__builtin_launder"))) {
        // std::launder: the pointer it is given.
        Expr operand = type_expr(t, first_arg, depth + 1);
        if (operand.type == 0 || s->p->nodes.data[first_arg].next != 0 || canonical_type(s, operand.type).kind != TypeKind::Pointer) return unknown();
        return prvalue(canonical(s, operand.type) & ~kQualMask);
    }
    if (text.len > 7 && std::memcmp(text.data, "__sync_", 7) == 0) {
        // GCC's older atomic operations on what a pointer to a whole number points to:
        // "__sync_fetch_and_add(p, v)" gives what was there, "__sync_add_and_fetch(p, v)" what
        // is there after, "__sync_val_compare_and_swap(p, expected, desired)" what was there and
        // "__sync_bool_compare_and_swap" whether it exchanged.
        Str rest = Str{text.data + 7, text.len - 7};
        Expr first = type_expr(t, first_arg, depth + 1);
        if (first.type == 0) return unknown();
        const Type pointer = canonical_type(s, first.type);
        if (pointer.kind != TypeKind::Pointer) return unknown();
        QualType pointee = canonical(s, pointer.a) & ~kQualMask;
        const Type pc = canonical_type(s, pointee);
        // ("__sync_lock_release(&flag)": stores zero, to a bool as well.)
        if (str_eq(rest, str_lit("lock_release")) && pc.kind == TypeKind::Builtin && builtin_is_integer(pc.builtin) && s->p->nodes.data[first_arg].next == 0) {
            return prvalue(type_builtin(s, Builtin::Void));
        }
        if (pc.kind != TypeKind::Builtin || !builtin_is_integer(pc.builtin) || pc.builtin == Builtin::Bool) return unknown();
        static const char* const gives_value[] = {"fetch_and_add", "fetch_and_sub", "fetch_and_and", "fetch_and_or", "fetch_and_xor", "add_and_fetch",
                                                  "sub_and_fetch", "and_and_fetch", "or_and_fetch", "xor_and_fetch", "val_compare_and_swap", "lock_test_and_set"};
        for (const char* known : gives_value) {
            if (str_eq(rest, str_from_cstr(known))) return prvalue(pointee);
        }
        if (str_eq(rest, str_lit("bool_compare_and_swap"))) return prvalue(type_builtin(s, Builtin::Bool));
        return unknown();
    }
    // (C11's, "__c11_atomic_store(p, v, order)" on what an "_Atomic T*" points to, are the same.)
    bool c11 = text.len > 13 && std::memcmp(text.data, "__c11_atomic_", 13) == 0;
    if (!c11 && (text.len < 10 || std::memcmp(text.data, "__atomic_", 9) != 0)) return unknown();
    Str rest = c11 ? Str{text.data + 13, text.len - 13} : Str{text.data + 9, text.len - 9};
    if (c11 && (str_eq(rest, str_lit("load")) || str_eq(rest, str_lit("store")) || str_eq(rest, str_lit("exchange")))) rest = str_eq(rest, str_lit("load")) ? str_lit("load_n") : str_eq(rest, str_lit("store")) ? str_lit("store_n") : str_lit("exchange_n");
    if (c11 && (str_eq(rest, str_lit("compare_exchange_weak")) || str_eq(rest, str_lit("compare_exchange_strong")))) rest = str_lit("compare_exchange_n");
    Expr first = type_expr(t, first_arg, depth + 1);
    if (first.type == 0) return unknown();
    // (An array is its first element's address.)
    const Type pointer = canonical_type(s, first.type);
    if (pointer.kind != TypeKind::Pointer && pointer.kind != TypeKind::Array) return unknown();
    QualType pointee = canonical(s, pointer.a) & ~kQualMask;
    const Type pc = canonical_type(s, pointee);
    bool whole = (pc.kind == TypeKind::Builtin && builtin_is_integer(pc.builtin) && pc.builtin != Builtin::Bool) || pc.kind == TypeKind::Enum;
    if (!whole && pc.kind != TypeKind::Pointer) return unknown();
    // (The forms by pointers, "__atomic_store(p, &v, order)": the value is read or written
    // through the second, or third, argument: nothing.)
    if (!c11 && (str_eq(rest, str_lit("load")) || str_eq(rest, str_lit("store")) || str_eq(rest, str_lit("exchange")))) return prvalue(type_builtin(s, Builtin::Void));
    static const char* const gives_value[] = {"fetch_add", "fetch_sub", "fetch_and", "fetch_or", "fetch_xor", "exchange_n", "load_n"};
    for (const char* known : gives_value) {
        if (str_eq(rest, str_from_cstr(known))) return prvalue(pointee);
    }
    if (str_eq(rest, str_lit("store_n"))) return prvalue(type_builtin(s, Builtin::Void));
    if (str_eq(rest, str_lit("compare_exchange_n"))) return prvalue(type_builtin(s, Builtin::Bool));
    return unknown();
}

Expr vector_builtin_call(Typer* t, u32 tok, u32 first_arg, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const PpToken& name = tok_at(s, tok);
    if (name.kind != Tok::Identifier || first_arg == 0) return unknown();
    Str text = ident_text(s, name.ident);
    Expr first = type_expr(t, first_arg, depth + 1);
    if (first.type == 0) return unknown();
    const Type fc = canonical_type(s, first.type);
    if (fc.kind != TypeKind::Vector) return unknown();
    QualType same = canonical(s, first.type) & ~kQualMask;
    if (str_eq(text, str_lit("__builtin_shufflevector"))) {
        u32 count = 0;
        u32 second = p->nodes.data[first_arg].next;
        for (u32 arg = second != 0 ? p->nodes.data[second].next : 0; arg != 0; arg = p->nodes.data[arg].next) {
            if (p->nodes.data[arg].kind == NodeKind::Pack) {
                // (Indices written as a pack, "args...": one for each element.)
                PackUse use = {};
                if (!body_pack_use(t, arg, &use)) return unknown();
                count += use.count;
            } else {
                ++count;
            }
        }
        u64 element = 0;
        u32 align = 0;
        Why why = Why::None;
        if (count == 0 || (count & (count - 1)) != 0 || !sema_size_align(s, fc.a, &element, &align, &why) || element == 0) return unknown();
        return prvalue(type_vector(s, fc.a, static_cast<u32>(count * element)));
    }
    if (str_eq(text, str_lit("__builtin_convertvector"))) {
        // The second argument is the vector type to convert to.
        u32 second = p->nodes.data[first_arg].next;
        QualType to = second != 0 ? node_type(t, second) : 0;
        if (to == 0 || canonical_type(s, to).kind != TypeKind::Vector) return unknown();
        return prvalue(canonical(s, to) & ~kQualMask);
    }
    // What each gives: a vector of its first argument's type, or a type of its own.
    enum Gives : u8 { kSame, kInt, kLongLong, kVoid, kInts4, kFloats4, kChars16, kShorts8, kElement };
    struct Known {
        const char* name;
        Gives gives;
    };
    static const Known known[] = {
        {"shufps", kSame}, {"shufpd", kSame}, {"shufps256", kSame}, {"shufpd256", kSame},
        {"dpps", kSame}, {"dppd", kSame},
        {"sqrtps", kSame}, {"sqrtpd", kSame}, {"sqrtps256", kSame}, {"sqrtpd256", kSame}, {"sqrtss", kSame}, {"sqrtsd", kSame}, {"vfmaddss3", kSame}, {"vfmaddsd3", kSame},
        {"cmpeqps", kSame}, {"cmpltps", kSame}, {"cmpleps", kSame}, {"cmpunordps", kSame},
        {"cmpneqps", kSame}, {"cmpnltps", kSame}, {"cmpnleps", kSame}, {"cmpordps", kSame},
        {"cmpeqpd", kSame}, {"cmpltpd", kSame}, {"cmplepd", kSame}, {"cmpunordpd", kSame},
        {"cmpneqpd", kSame}, {"cmpnltpd", kSame}, {"cmpnlepd", kSame}, {"cmpordpd", kSame},
        {"cmpeqss", kSame}, {"cmpltss", kSame}, {"cmpless", kSame}, {"cmpunordss", kSame},
        {"cmpneqss", kSame}, {"cmpnltss", kSame}, {"cmpnless", kSame}, {"cmpordss", kSame},
        {"cmpeqsd", kSame}, {"cmpltsd", kSame}, {"cmplesd", kSame}, {"cmpunordsd", kSame},
        {"cmpneqsd", kSame}, {"cmpnltsd", kSame}, {"cmpnlesd", kSame}, {"cmpordsd", kSame},
        {"roundps", kSame}, {"roundpd", kSame}, {"roundps256", kSame}, {"roundpd256", kSame}, {"roundss", kSame}, {"roundsd", kSame},
        {"comieq", kInt}, {"comilt", kInt}, {"comile", kInt}, {"comigt", kInt}, {"comige", kInt}, {"comineq", kInt},
        {"ucomieq", kInt}, {"ucomilt", kInt}, {"ucomile", kInt}, {"ucomigt", kInt}, {"ucomige", kInt}, {"ucomineq", kInt},
        {"comisdeq", kInt}, {"comisdlt", kInt}, {"comisdle", kInt}, {"comisdgt", kInt}, {"comisdge", kInt}, {"comisdneq", kInt},
        {"ucomisdeq", kInt}, {"ucomisdlt", kInt}, {"ucomisdle", kInt}, {"ucomisdgt", kInt}, {"ucomisdge", kInt}, {"ucomisdneq", kInt},
        {"minps", kSame}, {"maxps", kSame}, {"minpd", kSame}, {"maxpd", kSame},
        {"minss", kSame}, {"maxss", kSame}, {"minsd", kSame}, {"maxsd", kSame},
        {"rsqrtps", kSame}, {"rcpps", kSame}, {"rsqrtss", kSame}, {"rcpss", kSame},
        {"pshufd", kSame}, {"pshuflw", kSame}, {"pshufhw", kSame}, {"blendps", kSame}, {"blendpd", kSame}, {"insertps128", kSame}, {"pshufb128", kSame},
        {"pslldi128", kSame}, {"psrldi128", kSame}, {"psradi128", kSame}, {"psllwi128", kSame}, {"psrlwi128", kSame},
        {"psrawi128", kSame}, {"psllqi128", kSame}, {"psrlqi128", kSame},
        {"movmskps", kInt}, {"movmskpd", kInt}, {"pmovmskb128", kInt},
        {"cvtss2si", kInt}, {"cvttss2si", kInt}, {"cvtsd2si", kInt}, {"cvttsd2si", kInt},
        {"cvtss2si64", kLongLong}, {"cvttss2si64", kLongLong}, {"cvtsd2si64", kLongLong}, {"cvttsd2si64", kLongLong},
        {"cvtps2dq", kInts4}, {"cvttps2dq", kInts4}, {"cvtpd2dq", kInts4}, {"cvttpd2dq", kInts4}, {"cvtpd2ps", kFloats4},
        {"packsswb128", kChars16}, {"packuswb128", kChars16}, {"packssdw128", kShorts8}, {"packusdw128", kShorts8},
        {"pmuludq128", kSame}, {"pmuldq128", kSame},
        {"phaddw128", kSame}, {"phaddd128", kSame}, {"phaddsw128", kSame}, {"phsubw128", kSame}, {"phsubd128", kSame},
        {"phsubsw128", kSame}, {"psignb128", kSame}, {"psignw128", kSame}, {"psignd128", kSame}, {"pmulhrsw128", kSame},
        {"pmaddubsw128", kShorts8},
        {"blendvps", kSame}, {"blendvpd", kSame}, {"pblendvb128", kSame},
        {"vcvtph2ps", kFloats4}, {"vcvtps2ph", kShorts8},
        {"pcmpistri128", kInt}, {"pcmpistria128", kInt}, {"pcmpistric128", kInt}, {"pcmpistrio128", kInt}, {"pcmpistris128", kInt},
        {"pcmpistriz128", kInt}, {"pcmpistrm128", kChars16},
        {"pmaddwd128", kInts4}, {"ptestz128", kInt}, {"ptestc128", kInt}, {"ptestnzc128", kInt},
        {"pmulhuw128", kSame}, {"pmulhw128", kSame}, {"psrldqi128_byteshift", kSame}, {"pslldqi128_byteshift", kSame},
        {"vec_ext_v16qi", kElement}, {"vec_ext_v8hi", kElement}, {"vec_ext_v4si", kElement}, {"vec_ext_v2di", kElement},
        {"vec_ext_v4sf", kElement}, {"vec_ext_v2df", kElement},
        {"vec_set_v16qi", kSame}, {"vec_set_v8hi", kSame}, {"vec_set_v4si", kSame}, {"vec_set_v2di", kSame},
        {"sha1rnds4", kSame}, {"sha1nexte", kSame}, {"sha1msg1", kSame}, {"sha1msg2", kSame},
        {"sha256rnds2", kSame}, {"sha256msg1", kSame}, {"sha256msg2", kSame},
        {"aesenc128", kSame}, {"aesenclast128", kSame}, {"aesdec128", kSame}, {"aesdeclast128", kSame},
        {"aesimc128", kSame}, {"aeskeygenassist128", kSame}, {"pclmulqdq128", kSame},
    };
    Gives gives = kSame;
    bool is_known = str_eq(text, str_lit("__builtin_elementwise_min")) || str_eq(text, str_lit("__builtin_elementwise_max")) ||
                    str_eq(text, str_lit("__builtin_elementwise_abs"));
    if (str_eq(text, str_lit("__builtin_nontemporal_store"))) {
        is_known = true;
        gives = kVoid;
    }
    if (!is_known && text.len > 15 && std::memcmp(text.data, "__builtin_ia32_", 15) == 0) {
        Str rest = Str{text.data + 15, text.len - 15};
        for (const Known& k : known) {
            if (!str_eq(rest, str_from_cstr(k.name))) continue;
            is_known = true;
            gives = k.gives;
            break;
        }
    }
    if (!is_known) return unknown();
    switch (gives) {
        case kSame: return prvalue(same);
        case kInt: return prvalue(type_builtin(s, Builtin::Int));
        case kLongLong: return prvalue(type_builtin(s, Builtin::LongLong));
        case kVoid: return prvalue(type_builtin(s, Builtin::Void));
        case kInts4: return prvalue(type_vector(s, type_builtin(s, Builtin::Int), 16));
        case kFloats4: return prvalue(type_vector(s, type_builtin(s, Builtin::Float), 16));
        case kChars16: return prvalue(type_vector(s, type_builtin(s, Builtin::Char), 16));
        case kShorts8: return prvalue(type_vector(s, type_builtin(s, Builtin::Short), 16));
        case kElement: return prvalue(canonical(s, fc.a) & ~kQualMask);
    }
    return unknown();
}

static Expr call_expr_inner(Typer* t, u32 node, const Node& n, u32 depth);

// The functions a name stands for where several plain functions of a namespace go by it
// (`decl` the declaration lookup found): each one once, however often it is declared. False if
// the name is not that: one function, a member, or a template among them.
static bool function_overloads(Sema* s, u32 decl, u32* fns, u32* count) {
    const Parser* p = s->p;
    *count = 0;
    if (decl == 0 || p->decls.data[decl].kind != DeclKind::Function || p->decls.data[decl].name == 0) return false;
    u32 scope = p->decls.data[decl].scope;
    if (p->scopes.data[scope].kind != ScopeKind::Namespace) return false;
    const u32* latest = p->names.find((u64{scope} << 32) | p->decls.data[decl].name);
    QualType types[8] = {};
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 64 || d.kind != DeclKind::Function || (d.flags & (kDeclTemplated | kDeclSpecialization))) return false;
        QualType type = decl_type(s, x, 0);
        if (type == 0 || is_unresolved(s, type)) return false;
        type = canonical(s, type) & ~kQualMask;
        bool again = false;
        for (u32 i = 0; i < *count; ++i) again = again || types[i] == type;
        if (again) continue;
        if (*count == 8) return false;
        types[*count] = type;
        fns[(*count)++] = x;
    }
    return *count > 1;
}

// The member functions "&C::f" stands for where several of the class's own functions go by
// that name (`decl` and `inst` what lookup found): each once, with the type of a pointer to
// it, a pointer to a member of the class it is declared in or, for a static one, a pointer to
// a function. False if the name is not that: one function, or a template among them.
static bool member_overloads(Sema* s, u32 decl, u32 inst, u32* fns, QualType* pointers, u32* count) {
    const Parser* p = s->p;
    *count = 0;
    if (decl == 0 || p->decls.data[decl].kind != DeclKind::Function || p->decls.data[decl].name == 0) return false;
    u32 scope = p->decls.data[decl].scope;
    const Scope& sc = p->scopes.data[scope];
    if (sc.kind != ScopeKind::Class || sc.owner == 0) return false;
    // (Of a class template's instance, the class its template names, as "this" is: not a friend
    // declaration of the template before it, "template <typename> friend class SObjectTableRow;".)
    u32 tmpl = inst != 0 ? s->insts.data[inst].tmpl : 0;
    u32 named = tmpl != 0 ? p->decls.data[tmpl].target : 0;
    bool same = named != 0 && p->decls.data[named].name == p->decls.data[sc.owner].name && p->decls.data[named].scope == p->decls.data[sc.owner].scope;
    u32 record = same ? named : tag_key(s, sc.owner);
    QualType cls = canonical(s, type_record(s, record, inst)) & ~kQualMask;
    const u32* latest = p->names.find((u64{scope} << 32) | p->decls.data[decl].name);
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 64 || d.kind != DeclKind::Function || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend))) return false;
        QualType type = decl_type(s, x, inst);
        if (type == 0 || is_unresolved(s, type)) return false;
        type = canonical(s, type) & ~kQualMask;
        const DeclSyntax* sx = syntax_or_null(s, member_declaration(s, x, inst));
        if (sx == nullptr) return false;
        QualType pointer = (sx->extra & kSyntaxStatic) != 0 ? type_pointer(s, type) : type_member_pointer(s, type, cls);
        bool again = false;
        for (u32 i = 0; i < *count; ++i) again = again || pointers[i] == pointer;
        if (again) continue;
        if (*count == 8) return false;
        pointers[*count] = pointer;
        fns[(*count)++] = x;
    }
    return *count > 1;
}

// The "format" of a printf-like function: the index (from 0) of its format string parameter, or ~0u. By name for the
// C library's, or by the attribute "format(printf, n, m)" written in its declaration.
static constexpr u32 kScanfFlag = 0x40000000u;  // (the index of a scanf-like function's format, with this bit)
static u32 printf_format_index(Sema* s, u32 fn) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.kind != DeclKind::Function) return ~0u;
    const DeclSyntax* x = syntax_or_null(s, fn);
    if (x != nullptr) {
        for (u32 k = x->spec_first; k + 5 < x->decl_end && k + 5 < p->toks.count; ++k) {
            if (tok_at(s, k).kind != Tok::Identifier || kw_at(s, k) == Kw::attribute) continue;
            Str w = ident_text(s, tok_at(s, k).ident);
            if (!(str_eq(w, str_lit("format")) || str_eq(w, str_lit("__format__"))) || !tok_is(s, k + 1, Tok::LParen) || tok_at(s, k + 2).kind != Tok::Identifier) continue;
            Str kind = ident_text(s, tok_at(s, k + 2).ident);
            if (!(str_eq(kind, str_lit("printf")) || str_eq(kind, str_lit("__printf__"))) || !tok_is(s, k + 3, Tok::Comma) || tok_at(s, k + 4).kind != Tok::Number) continue;
            Str digits = pp_spelling(p->pp, &s->scratch, tok_at(s, k + 4));
            u32 n = 0;
            for (u64 i = 0; i < digits.len && digits.data[i] >= '0' && digits.data[i] <= '9'; ++i) n = n * 10 + static_cast<u32>(digits.data[i] - '0');
            return n == 0 ? ~0u : n - 1;
        }
    }
    if (d.name >= kNameSpecial || p->scopes.data[d.scope].kind != ScopeKind::Namespace) return ~0u;
    Str name = ident_text(s, d.name);
    if (str_eq(name, str_lit("printf"))) return 0;
    if (str_eq(name, str_lit("fprintf")) || str_eq(name, str_lit("sprintf")) || str_eq(name, str_lit("dprintf"))) return 1;
    if (str_eq(name, str_lit("snprintf"))) return 2;
    if (str_eq(name, str_lit("scanf"))) return kScanfFlag | 0;
    if (str_eq(name, str_lit("fscanf")) || str_eq(name, str_lit("sscanf"))) return kScanfFlag | 1;
    return ~0u;
}

// -Wformat for a call of a printf-like function whose format is a string literal: more conversions than data
// arguments, data arguments with no conversion, and an argument whose type the conversion does not take (by
// the conversion's kind, and for the plain, "l" and "ll" lengths the integer's rank).
static void check_printf_call(Typer* t, u32 fn, const u32* arg_nodes, const Expr* arg_types, u32 argc) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (!(s->options.warnings & kWarnFormat)) return;
    u32 format_at = printf_format_index(s, fn);
    bool scan = format_at != ~0u && (format_at & kScanfFlag) != 0;
    format_at &= ~kScanfFlag;
    if (format_at == ~0u || format_at >= argc) return;
    u32 lit = arg_nodes[format_at];
    while (p->nodes.data[lit].kind == NodeKind::Paren && p->nodes.data[lit].first != 0) lit = p->nodes.data[lit].first;
    const Node& ln = p->nodes.data[lit];
    if (ln.kind != NodeKind::String || ln.extra <= ln.tok || ln.extra - ln.tok > 8) return;
    char text[512];
    u32 len = 0;
    for (u32 k = ln.tok; k < ln.extra; ++k) {
        Str q = pp_spelling(p->pp, &s->scratch, tok_at(s, k));
        if (q.len < 2 || q.data[0] != '"') return;  // (a prefixed literal: not read)
        for (u64 i = 1; i + 1 < q.len; ++i) {
            if (len == sizeof(text)) return;
            text[len++] = q.data[i];
        }
    }
    struct Conversion {
        char kind;
        u8 length;  // 0 none, 1 hh, 2 h, 3 l, 4 ll, 5 L, 6 j, 7 z, 8 t
        u32 arg;
    };
    Conversion conversions[32] = {};
    u32 count = 0;
    u32 next_arg = format_at + 1;
    if (scan) {
        // scanf: every conversion that is not "%*" or "%%" stores through a pointer.
        for (u32 i = 0; i < len; ++i) {
            if (text[i] != '%') continue;
            ++i;
            if (i < len && text[i] == '%') continue;
            bool suppressed = i < len && text[i] == '*';
            if (suppressed) ++i;
            while (i < len && text[i] >= '0' && text[i] <= '9') ++i;
            while (i < len && (text[i] == 'h' || text[i] == 'l' || text[i] == 'L' || text[i] == 'j' || text[i] == 'z' || text[i] == 't' || text[i] == 'q')) ++i;
            if (i >= len) return;
            char kind = text[i];
            if (kind == '[') {
                if (i + 1 < len && text[i + 1] == '^') ++i;
                if (i + 1 < len && text[i + 1] == ']') ++i;
                while (i < len && text[i] != ']') ++i;
                if (i >= len) return;
                kind = 's';
            } else if (!(kind == 'd' || kind == 'i' || kind == 'u' || kind == 'o' || kind == 'x' || kind == 'X' || kind == 'c' || kind == 's' || kind == 'p' || kind == 'f' ||
                         kind == 'e' || kind == 'E' || kind == 'g' || kind == 'G' || kind == 'a' || kind == 'A' || kind == 'S' || kind == 'C')) {
                return;
            }
            if (suppressed) continue;
            if (count == 32) return;
            conversions[count++] = Conversion{'p', 0, next_arg++};
        }
        u32 scan_args = argc - format_at - 1;
        if (count > scan_args) {
            sema_report(s, ln.tok, DiagSeverity::Warning, DiagCode::FormatMissingArguments);
            return;
        }
        if (scan_args > count) {
            sema_report(s, p->nodes.data[arg_nodes[format_at + 1 + count]].tok, DiagSeverity::Warning, DiagCode::FormatExtraArguments);
            return;
        }
        for (u32 c = 0; c < count; ++c) {
            if (arg_types[conversions[c].arg].type == 0) continue;
            TypeKind k = canonical_type(s, arg_types[conversions[c].arg].type).kind;
            if (k != TypeKind::Pointer && k != TypeKind::Array) sema_report(s, p->nodes.data[arg_nodes[conversions[c].arg]].tok, DiagSeverity::Warning, DiagCode::FormatArgumentType);
        }
        return;
    }
    for (u32 i = 0; i < len; ++i) {
        if (text[i] != '%') continue;
        ++i;
        if (i < len && text[i] == '%') continue;
        while (i < len && (text[i] == '-' || text[i] == '+' || text[i] == ' ' || text[i] == '#' || text[i] == '0' || text[i] == '\'')) ++i;
        if (i < len && text[i] == '*') { ++next_arg; ++i; } else while (i < len && text[i] >= '0' && text[i] <= '9') ++i;
        if (i < len && text[i] == '$') return;  // (positional)
        if (i < len && text[i] == '.') {
            ++i;
            if (i < len && text[i] == '*') { ++next_arg; ++i; } else while (i < len && text[i] >= '0' && text[i] <= '9') ++i;
        }
        u8 length = 0;
        if (i < len && text[i] == 'h') { length = 2; ++i; if (i < len && text[i] == 'h') { length = 1; ++i; } }
        else if (i < len && text[i] == 'l') { length = 3; ++i; if (i < len && text[i] == 'l') { length = 4; ++i; } }
        else if (i < len && (text[i] == 'L' || text[i] == 'q')) { length = 5; ++i; }
        else if (i < len && text[i] == 'j') { length = 6; ++i; }
        else if (i < len && text[i] == 'z') { length = 7; ++i; }
        else if (i < len && text[i] == 't') { length = 8; ++i; }
        if (i >= len) return;
        char kind = text[i];
        if (!(kind == 'd' || kind == 'i' || kind == 'u' || kind == 'o' || kind == 'x' || kind == 'X' || kind == 'c' || kind == 's' || kind == 'p' || kind == 'f' ||
              kind == 'F' || kind == 'e' || kind == 'E' || kind == 'g' || kind == 'G' || kind == 'a' || kind == 'A' || kind == 'n' || kind == 'S' || kind == 'C')) return;
        if (count == 32) return;
        conversions[count++] = Conversion{kind, length, next_arg++};
    }
    u32 data_args = argc - format_at - 1;
    if (count > data_args) {
        sema_report(s, ln.tok, DiagSeverity::Warning, DiagCode::FormatMissingArguments);
        return;
    }
    if (next_arg < argc && data_args > count) {
        sema_report(s, p->nodes.data[arg_nodes[next_arg]].tok, DiagSeverity::Warning, DiagCode::FormatExtraArguments);
        return;
    }
    for (u32 c = 0; c < count; ++c) {
        const Conversion& v = conversions[c];
        if (v.arg >= argc || arg_types[v.arg].type == 0 || v.kind == 'n') continue;
        QualType at = arg_types[v.arg].type;
        const Type a = canonical_type(s, at);
        bool ok = true;
        switch (v.kind) {
            case 'd': case 'i': case 'u': case 'o': case 'x': case 'X': {
                if (a.kind == TypeKind::Enum) break;
                if (a.kind != TypeKind::Builtin) { ok = a.kind != TypeKind::Pointer && a.kind != TypeKind::Array && a.kind != TypeKind::Function; break; }
                Builtin b = a.builtin;
                bool floating = b == Builtin::Float || b == Builtin::Double || b == Builtin::LongDouble || b == Builtin::Float16 || b == Builtin::Float128;
                if (floating) { ok = false; break; }
                // (The rank of the integer after the promotions: int, long or long long.)
                u32 rank = b == Builtin::Long || b == Builtin::ULong ? 1 : b == Builtin::LongLong || b == Builtin::ULongLong ? 2 : b == Builtin::Int128 || b == Builtin::UInt128 ? 3 : 0;
                if (v.length == 0 || v.length == 1 || v.length == 2) ok = rank == 0;
                else if (v.length == 3) ok = rank == 1;
                else if (v.length == 4) ok = rank == 2;
                break;
            }
            case 'c': case 'C': ok = a.kind == TypeKind::Enum || (a.kind == TypeKind::Builtin && a.builtin != Builtin::Float && a.builtin != Builtin::Double && a.builtin != Builtin::LongDouble); break;
            case 'f': case 'F': case 'e': case 'E': case 'g': case 'G': case 'a': case 'A':
                ok = a.kind == TypeKind::Builtin && (a.builtin == Builtin::Float || a.builtin == Builtin::Double || a.builtin == Builtin::LongDouble);
                if (ok && a.builtin == Builtin::LongDouble && v.length != 5 && builtin_size(Builtin::LongDouble) != builtin_size(Builtin::Double)) ok = false;
                break;
            case 's': case 'S': ok = a.kind == TypeKind::Pointer || a.kind == TypeKind::Array; break;
            case 'p': ok = a.kind == TypeKind::Pointer || a.kind == TypeKind::Array || a.kind == TypeKind::Function || (a.kind == TypeKind::Builtin && a.builtin == Builtin::NullPtr); break;
            default: break;
        }
        if (!ok) sema_report(s, p->nodes.data[arg_nodes[v.arg]].tok, DiagSeverity::Warning, DiagCode::FormatArgumentType);
    }
}

Expr call_expr(Typer* t, u32 node, const Node& n, u32 depth) {
    // "(o.*m)(args)": the member function is named here, where it is called.
    const Parser* p = t->s->p;
    u32 through = n.first;
    while (through != 0 && p->nodes.data[through].kind == NodeKind::Paren && p->nodes.data[through].first != 0) through = p->nodes.data[through].first;
    const Node bn = through != 0 ? p->nodes.data[through] : Node{};
    bool member = bn.kind == NodeKind::Binary && (static_cast<Tok>(bn.op) == Tok::ArrowStar || static_cast<Tok>(bn.op) == Tok::PeriodStar);
    u32 outer = t->called_member;
    t->called_member = member ? bn.first : 0;
    Expr e = call_expr_inner(t, node, n, depth);
    t->called_member = outer;
    return e;
}

// An argument that is a list in braces, "f({a, b})": no type of its own (void), with the first
// initializer's type and whether all are of it, which judge the conversions it may have. No
// type at all where an initializer's pack is not followed.
static Expr list_argument(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    Expr list = prvalue(type_builtin(s, Builtin::Void));
    list.is_list = true;
    bool uniform = true;
    u32 items = 0;
    QualType elems[8] = {};
    u32 recorded = 0;
    u8 nulls = 0;
    // (The first initializer's type stands for the list's elements where an
    // initializer_list constructor is judged: one element that cannot be its element type
    // is enough to rule it out.)
    for (u32 item = p->nodes.data[node].first; item != 0; item = p->nodes.data[item].next) {
        if (p->nodes.data[item].kind == NodeKind::Pack) {
            // ("{ Columns::StaticStruct()... }": an initializer for each element of the pack.)
            list.list_lists = 0;
            PackUse use = {};
            if (!body_pack_use(t, item, &use)) return Expr{};
            for (u32 k = 0; k < use.count && (items + k == 0 || (uniform && k < 16)); ++k) {
                u32 before = body_pack_begin(t, use, k);
                Expr one = type_expr(t, p->nodes.data[item].first, depth + 1);
                body_pack_end(t, use, before);
                QualType type = one.type != 0 && !is_unresolved(s, one.type) ? canonical(s, one.type) & ~kQualMask : 0;
                if (items + k == 0) {
                    if (type != 0) list.type = type;
                } else if (type == 0 || type != list.type) {
                    uniform = false;
                }
            }
            if (use.count > 16) uniform = false;
            items += use.count;
            continue;
        }
        if (p->nodes.data[item].kind == NodeKind::InitList) {
            uniform = false;
            u32 inner = 0;
            for (u32 child = p->nodes.data[item].first; child != 0 && inner < 254; child = p->nodes.data[child].next) inner += p->nodes.data[child].kind == NodeKind::Pack ? 254 : 1;
            list.list_nested = items == 0 && p->nodes.data[item].next == 0 ? static_cast<u8>(inner + 1) : 0;
            u32 only = p->nodes.data[item].first;
            NodeKind only_kind = only != 0 ? p->nodes.data[only].kind : NodeKind::InitList;
            if (list.list_nested >= 2 && list.list_nested < 255 && only_kind != NodeKind::InitList && only_kind != NodeKind::Designator && only_kind != NodeKind::Pack) {
                Expr one = type_expr(t, only, depth + 1);
                if (one.type != 0 && !is_unresolved(s, one.type) && !one.is_null && !one.is_list && one.bit_width == 0 && one.address_set == 0) {
                    QualType held = canonical(s, one.type);
                    QualType as_written = one.category != kPrvalue ? type_reference(s, held, one.category == kXvalue) : held;
                    if (list.list_nested == 2) {
                        list.list_inner = as_written;
                    } else {
                        list.list_inner_first = as_written;
                    }
                }
            }
            if (items == 0 || (list.list_lists != 0 && inner + 1 < list.list_lists)) list.list_lists = static_cast<u8>(inner + 1);
            if (inner == 0 && recorded == items && recorded < 8) elems[recorded++] = 0;  // ("{}": recorded as 0)
            ++items;
            continue;
        }
        list.list_lists = 0;
        Expr one = type_expr(t, item, depth + 1);
        QualType type = one.type != 0 && !is_unresolved(s, one.type) ? canonical(s, one.type) & ~kQualMask : 0;
        if (recorded == items && recorded < 8 && type != 0 && !one.is_list && one.bit_width == 0 && p->nodes.data[item].kind != NodeKind::Designator &&
            canonical_type(s, type).builtin != Builtin::Void) {
            QualType held = canonical(s, one.type);
            if (one.is_null) nulls = static_cast<u8>(nulls | (1u << recorded));
            elems[recorded++] = one.category != kPrvalue ? type_reference(s, held, one.category == kXvalue) : held;
        }
        if (items++ == 0) {
            if (type != 0) list.type = type;
            list.list_category = one.category;
            list.list_zero = one.is_null && type != 0 && canonical_type(s, type).kind == TypeKind::Builtin;
            list.list_literal = p->nodes.data[item].kind == NodeKind::Number && type != 0 && canonical_type(s, type).kind == TypeKind::Builtin &&
                                builtin_is_integer(canonical_type(s, type).builtin) && canonical_type(s, type).builtin != Builtin::Bool;
        } else if (type == 0 || type != list.type) {
            uniform = false;
        }
    }
    list.list_count = static_cast<u8>(items < 255 ? items : 255);
    if (items != 1) {
        list.list_zero = false;
        list.list_literal = false;
    }
    u32 first = p->nodes.data[node].first;
    if (first != 0 && p->nodes.data[first].kind == NodeKind::Designator && tok_at(s, p->nodes.data[first].tok).kind == Tok::Identifier) {
        list.designated = tok_at(s, p->nodes.data[first].tok).ident;
    }
    list.list_uniform = uniform && items != 0 && canonical_type(s, list.type).builtin != Builtin::Void;
    if (items >= 2 && items <= 8 && recorded == items) {
        // (Each initializer's type, for judging a constructor of a parameter's class.)
        list.list_elems = s->type_lists.count + 1;
        for (u32 i = 0; i < recorded; ++i) s->type_lists.push(elems[i]);
        list.list_nulls = nulls;
    }
    return list;
}

// Whether what `t` types is where no "this" can be: outside every function, or in a function
// that is not a member, or in a static member function.
static bool without_this(Typer* t) {
    const Parser* p = t->s->p;
    if (t->cls != 0) return false;
    u32 f = t->function;
    if (f == 0) return true;
    const Decl& d = p->decls.data[f];
    // (In a class template's arguments, a partial specialization's "C<T, decltype(T::g())>":
    // no function at all.)
    if (d.kind == DeclKind::Class || d.kind == DeclKind::ClassTemplate) return true;
    if (d.kind != DeclKind::Function) return false;
    if (p->scopes.data[d.scope].kind != ScopeKind::Class || (d.flags & kDeclFriend)) return p->scopes.data[d.scope].kind == ScopeKind::Namespace;
    return is_static_member(t->s, f);
}

// "FVector::operator=(InVec)", or "operator=(InVec)" in a member function: the copy assignment
// the class is given, of an lvalue of it (or of a class derived from it); the object assigned to
// is "*this". "View::operator=(View(...))": of anything else of the class, its move assignment if
// it is given one. False where that is not what is called; *out is the call's value, or unknown.
static bool implicit_assignment_call(Typer* t, u32 node, const Node& callee, const Type& qc, u32 depth, Expr* out) {
    Sema* s = t->s;
    const Parser* p = s->p;
    bool declares = false;
    bool can_move = false;
    bool templates = false;
    QualType self = canonical(s, type_record(s, qc.a, qc.d)) & ~kQualMask;
    if (callee.next == 0 || p->nodes.data[callee.next].next != 0 || !assignment_members(s, self, &declares, &can_move, &templates) || declares || templates) return false;
    *out = unknown();
    Expr from = type_expr(t, callee.next, depth + 1);
    if (from.type == 0) return true;
    const Type fc = canonical_type(s, from.type);
    bool same = (canonical(s, from.type) & ~kQualMask) == self;
    bool derived = same;
    Why base_why = Why::None;
    if (!derived && fc.kind == TypeKind::Record && !is_base_of(s, Entity{qc.a, qc.d}, Entity{fc.a, fc.d}, &derived, &base_why, 0)) derived = false;
    // (An xvalue of a class derived from it binds to the move assignment's reference
    // too: "FPeer::operator=(MoveTemp(Rhs))" of a derived Rhs.)
    bool moves = from.category != kLvalue;
    if ((from.category == kPrvalue && !same) || !derived) return true;
    s->callees.put(node_key(t, node), (u64{moves && can_move ? 0xFFFFFFFAu : 0xFFFFFFFBu} << 32) | qt_index(self));
    *out = lvalue(self);
    return true;
}

// Whether each list in braces among the arguments of a call, for which `r` chose a function,
// makes the parameter it is given to. `list_nodes[i]` is argument i's node where it is a list.
// Whether numbers of type `from`, the initializers of the list at `list`, are made into elements
// of type `to` by a list's conversions: 1 if they are, 0 if one is ill-formed (a conversion that
// narrows of a value that is no constant), -1 if that is not judged (not numbers, or constants).
static int list_converts_to_numbers(Typer* t, u32 list, QualType from, QualType to) {
    Sema* s = t->s;
    const Type f = canonical_type(s, from);
    const Type e = canonical_type(s, to);
    if (f.kind != TypeKind::Builtin || e.kind != TypeKind::Builtin || f.builtin <= Builtin::Void || f.builtin >= Builtin::NullPtr ||
        e.builtin <= Builtin::Void || e.builtin >= Builtin::NullPtr) {
        return -1;
    }
    if (f.builtin == e.builtin) return 1;
    bool from_int = builtin_is_integer(f.builtin);
    bool to_int = builtin_is_integer(e.builtin);
    u32 fs = builtin_size(f.builtin);
    u32 es = builtin_size(e.builtin);
    bool narrows;
    if (from_int && to_int) {
        bool fits = es > fs ? (builtin_is_signed(e.builtin) || !builtin_is_signed(f.builtin)) : es == fs && builtin_is_signed(e.builtin) == builtin_is_signed(f.builtin);
        narrows = !fits;
    } else if (!from_int && !to_int) {
        narrows = es < fs;
    } else {
        narrows = true;
    }
    if (!narrows) return 1;
    bool all_fit = from_int && to_int && es < 8;
    for (u32 item = s->p->nodes.data[list].first; item != 0; item = s->p->nodes.data[item].next) {
        Value v = {};
        Why why = Why::None;
        // (A constant: the value says whether it fits the element, "{1, 2}" for "const unsigned
        // (&)[2]"; one that is no constant narrows.)
        if (!eval_node(s, item, t->env, &v, &why)) {
            if (why == Why::Dependent) return -1;
            return 0;
        }
        if (!all_fit) return -1;
        bool negative = !v.is_unsigned && (v.bits >> (v.width - 1) & 1) != 0;
        u32 bits = es * 8;
        u64 magnitude = negative ? (~v.bits + 1) & (v.width == 64 ? ~u64{0} : (u64{1} << v.width) - 1) : v.bits;
        bool fits_item;
        if (builtin_is_signed(e.builtin)) fits_item = negative ? magnitude <= (u64{1} << (bits - 1)) : magnitude < (u64{1} << (bits - 1));
        else fits_item = !negative && magnitude < (u64{1} << bits);
        if (!fits_item) return 0;
    }
    return 1;
}

static bool lists_make_parameters(Typer* t, const OverloadResult& r, const Expr* args, const u32* list_nodes, u32 listed, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    // Each list in braces must make the parameter it is given to: an object of that
    // class, by a constructor that is chosen or member by member.
    QualType chosen_type = decl_type(s, r.decl, r.inst);
    const Type ft = chosen_type != 0 && !is_unresolved(s, chosen_type) ? canonical_type(s, chosen_type) : Type{};
    bool made = ft.kind == TypeKind::Function;
    for (u32 i = 0; i < listed && made; ++i) {
        if (!args[i].is_list || list_nodes[i] == 0) continue;
        QualType param = i < ft.c ? canonical(s, s->type_lists.data[ft.b + i]) : 0;
        Type pc = param != 0 ? type_of(s, param) : Type{};
        if (pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef) {
            param = canonical(s, pc.a);
            pc = type_of(s, param);
        }
        // (A std::initializer_list is made from the elements by no constructor: chosen
        // for them, they convert.)
        u32 list_tmpl = pc.kind == TypeKind::Record && pc.d != 0 ? s->insts.data[pc.d].tmpl : 0;
        Str list_name = list_tmpl != 0 && p->decls.data[list_tmpl].name != 0 && p->decls.data[list_tmpl].name < kNameSpecial ? ident_text(s, p->decls.data[list_tmpl].name) : Str{};
        if (list_name.len == 16 && std::memcmp(list_name.data, "initializer_list", 16) == 0) continue;
        // (A number or a pointer from "{}": a zero.)
        if (args[i].list_count == 0 && (pc.kind == TypeKind::Builtin || pc.kind == TypeKind::Pointer || pc.kind == TypeKind::MemberPointer || pc.kind == TypeKind::Enum)) continue;
        // ("{}" to an array of a known bound of numbers or pointers: zeros.)
        if (args[i].list_count == 0 && pc.kind == TypeKind::Array && pc.b != 0 && !(pc.flags & kTypeIncomplete)) {
            const Type element = canonical_type(s, pc.a);
            if (element.kind == TypeKind::Builtin || element.kind == TypeKind::Pointer || element.kind == TypeKind::Enum) continue;
        }
        // (A number or a pointer from one initializer: that one converted, as judged.)
        if (args[i].list_count == 1 && (pc.kind == TypeKind::Builtin || pc.kind == TypeKind::Pointer || pc.kind == TypeKind::MemberPointer || pc.kind == TypeKind::Enum)) continue;
        // (An array of a known bound from initializers all of its element type, "count({1, 2})".)
        if (pc.kind == TypeKind::Array && pc.b != 0 && args[i].list_uniform && args[i].list_count != 0 && args[i].list_count <= pc.b && args[i].type != 0 &&
            !is_unresolved(s, args[i].type) && (canonical(s, args[i].type) & ~kQualMask) == (canonical(s, pc.a) & ~kQualMask)) {
            continue;
        }
        // (Or functions, to an array of pointers to them: each decays, "{a, b, c}" for "void (*const (&)[N])()".)
        if (pc.kind == TypeKind::Array && pc.b != 0 && args[i].list_uniform && args[i].list_count != 0 && args[i].list_count <= pc.b && args[i].type != 0 &&
            !is_unresolved(s, args[i].type) && canonical_type(s, args[i].type).kind == TypeKind::Function) {
            const Type element = canonical_type(s, pc.a);
            if (element.kind == TypeKind::Pointer && (canonical(s, element.a) & ~kQualMask) == (canonical(s, args[i].type) & ~kQualMask)) continue;
        }
        if (pc.kind == TypeKind::Array && pc.b != 0 && !(pc.flags & kTypeIncomplete) && args[i].list_count != 0 && args[i].list_count <= pc.b &&
            canonical_type(s, pc.a).kind == TypeKind::Builtin && canonical_type(s, pc.a).builtin == Builtin::Bool) {
            // (Of a bool, from a pointer: narrowing, [dcl.init.list]/7 since C++20, so ill-formed:
            // "bool (&&)[1]" given "{p}", which keeps a bool out of variant<string, bool>'s
            // converting constructor for a string literal.)
            bool narrows = false;
            for (u32 item = p->nodes.data[list_nodes[i]].first; item != 0 && !narrows; item = p->nodes.data[item].next) {
                NodeKind kind = p->nodes.data[item].kind;
                if (kind == NodeKind::InitList || kind == NodeKind::Pack || kind == NodeKind::Designator) break;
                Expr one = type_expr(t, item, depth + 1);
                if (one.type == 0 || is_unresolved(s, one.type)) break;
                TypeKind from_kind = canonical_type(s, one.type).kind;
                narrows = from_kind == TypeKind::Pointer || from_kind == TypeKind::Array || from_kind == TypeKind::Function || from_kind == TypeKind::MemberPointer;
            }
            if (narrows) {
                t->invalid = true;
                made = false;
                break;
            }
        }
        if (pc.kind == TypeKind::Array && pc.b != 0 && !(pc.flags & kTypeIncomplete) && args[i].list_count != 0 && args[i].list_count <= pc.b &&
            (!args[i].list_uniform || args[i].type == 0 || is_unresolved(s, args[i].type) || canonical_type(s, args[i].type).kind != TypeKind::Builtin)) {
            // (Of any other initializers, each converting to the element: "make_shared<string[2]>({"a",
            // "bc"})".)
            bool all = true;
            QualType element = canonical(s, pc.a) & ~kQualMask;
            for (u32 item = p->nodes.data[list_nodes[i]].first; item != 0 && all; item = p->nodes.data[item].next) {
                NodeKind kind = p->nodes.data[item].kind;
                if (kind == NodeKind::InitList || kind == NodeKind::Pack || kind == NodeKind::Designator) {
                    all = false;
                    break;
                }
                Expr one = type_expr(t, item, depth + 1);
                all = one.type != 0 && expr_converts(s, one, element) == 1;
            }
            if (all) continue;
        }
        if (pc.kind == TypeKind::Array && pc.b != 0 && !(pc.flags & kTypeIncomplete) && args[i].list_uniform && args[i].list_count != 0 && args[i].list_count <= pc.b &&
            args[i].type != 0 && !is_unresolved(s, args[i].type)) {
            // (Numbers all of another type, "int (&&)[1]" given "{c}" of a char: each converts, and
            // none narrows. One that does is ill-formed unless it is a constant that fits,
            // which is not judged: [dcl.init.list]/3.)
            int judged = list_converts_to_numbers(t, list_nodes[i], args[i].type, pc.a);
            if (judged == 1) continue;
            if (judged == 0) t->invalid = true;
            made = false;
            break;
        }
        if (pc.kind == TypeKind::Array && pc.b != 0 && !args[i].list_uniform && args[i].list_count != 0 && args[i].list_count <= pc.b &&
            canonical_type(s, pc.a).kind == TypeKind::Record) {
            // (Of objects of a class from initializers that are lists themselves, "{{1, 3}, {3,
            // 5}}" given to "tuple<int, int> (&&)[2]": each makes one, as a list makes the class.)
            QualType element = canonical(s, pc.a) & ~kQualMask;
            for (u32 item = p->nodes.data[list_nodes[i]].first; item != 0 && made; item = p->nodes.data[item].next) {
                if (p->nodes.data[item].kind != NodeKind::InitList) continue;
                OverloadResult how = constructor_for(t, element, item, false, depth + 1);
                made = how.kind == Overload::Chosen || how.kind == Overload::None;
            }
            continue;
        }
        OverloadResult how = pc.kind == TypeKind::Record ? constructor_for(t, param & ~kQualMask, list_nodes[i], false, depth + 1) : OverloadResult{};
        made = pc.kind == TypeKind::Record && (how.kind == Overload::Chosen || how.kind == Overload::None);
    }
    return made;
}


// How operand `from` (a number or an enum) is taken by a parameter of type `param`: 0 exactly, 1
// promoted to its enum's underlying type, 2 otherwise promoted, 3 converted.
static int operand_conversion(Sema* s, const Expr& from, QualType param) {
    Type pc = canonical_type(s, param);
    if (pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef) param = pc.a;
    QualType to = canonical(s, param) & ~kQualMask;
    QualType given = canonical(s, from.type) & ~kQualMask;
    if (to == given) return 0;
    const Type fc = canonical_type(s, given);
    if (fc.kind == TypeKind::Enum) {
        u32 def = tag_definition(s, fc.a);
        QualType under = decl_type(s, def != 0 ? def : fc.a, fc.d);
        if (under != 0 && !is_unresolved(s, under) && (canonical(s, under) & ~kQualMask) == to) return 1;
    }
    const Type tc = canonical_type(s, to);
    Expr plain = from;
    plain.type = given;
    if (tc.kind == TypeKind::Builtin && expr_promoted(s, plain) == tc.builtin) return 2;
    if (fc.kind == TypeKind::Builtin && fc.builtin == Builtin::Float && tc.kind == TypeKind::Builtin && tc.builtin == Builtin::Double) return 2;
    return 3;
}

// The operator function `r` chose for two operands, numbers or enums, each by a standard
// conversion, against the built-in operator (which takes each as it is if it is its own
// promoted type, else promoted): 1 if the function is the better, -1 if the built-in one is, 0
// if neither or not told.
static int operator_against_builtin(Sema* s, const OverloadResult& r, const Expr* operands) {
    QualType fn_type = r.decl != 0 ? expr_decl_type(s, r.decl, r.inst) : 0;
    const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c != 2) return 0;
    bool function_better = false;
    bool builtin_better = false;
    for (u32 i = 0; i < 2; ++i) {
        const Expr& operand = operands[i];
        const Type oc = operand.type != 0 ? canonical_type(s, operand.type) : Type{};
        if (oc.kind != TypeKind::Builtin && oc.kind != TypeKind::Enum) return 0;
        QualType param = s->type_lists.data[ft.b + (r.reversed ? 1 - i : i)];
        int by_function = operand_conversion(s, operand, param);
        Expr plain = operand;
        plain.type = canonical(s, operand.type) & ~kQualMask;
        int by_builtin = oc.kind == TypeKind::Builtin && expr_promoted(s, plain) == oc.builtin ? 0 : 2;
        if (by_function < by_builtin) function_better = true;
        if (by_builtin < by_function) builtin_better = true;
    }
    if (function_better && !builtin_better) return 1;
    if (builtin_better && !function_better) return -1;
    return 0;
}

// The class a static member function being typed is a member of, as a type; 0 if it is in
// none, or the class depends on parameters not bound here.
static QualType static_member_class(Typer* t) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (t->function == 0 || t->in_template) return 0;
    const Decl& d = p->decls.data[t->function];
    const Scope& scope = p->scopes.data[d.scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0 || (d.flags & kDeclFriend)) return 0;
    bool outside = false;
    u32 cls_inst = owner_inst(s, t->function, t->env.inst, &outside);
    if (outside) return 0;
    if (cls_inst == 0) return decl_is_dependent(s, scope.owner) ? 0 : type_record(s, tag_key(s, scope.owner), 0);
    const Inst& in = s->insts.data[cls_inst];
    if (in.pattern != scope.owner || in.tmpl == 0 || p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate) return 0;
    return type_record(s, p->decls.data[in.tmpl].target, cls_inst);
}

static Expr call_expr_inner(Typer* t, u32 node, const Node& n, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (n.first == 0) return unknown();
    const Node callee = p->nodes.data[n.first];
    // The arguments: "pattern..." is one for each element of the packs its pattern names.
    struct Written {
        u32 node;
        u32 use;      // + 1: which of `uses` it is an element of; 0 if it is written alone
        u32 element;
    };
    Written written_args[kMaxCallArgs] = {};
    PackUse uses[4] = {};
    u32 use_count = 0;
    u32 argc = 0;
    for (u32 arg = callee.next; arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::Pack) {
            if (use_count == 4 || !body_pack_use(t, arg, &uses[use_count])) return unknown();
            ++use_count;
            for (u32 i = 0; i < uses[use_count - 1].count; ++i) {
                if (argc < kMaxCallArgs) written_args[argc] = Written{p->nodes.data[arg].first, use_count, i};
                ++argc;
            }
            continue;
        }
        // In a template, a call with an argument that depends on a parameter is not decided
        // until the template is instantiated, and such an argument has no type here.
        if (t->in_template && type_expr(t, arg, depth + 1).type == 0) return unknown();
        if (argc < kMaxCallArgs) written_args[argc] = Written{arg, 0, 0};
        ++argc;
    }
    u32 listed = argc < kMaxCallArgs ? argc : u32{kMaxCallArgs};
    bool any_list = false;
    auto arg_type = [&](u32 i) -> Expr {
        const Written& w = written_args[i];
        if (w.use == 0 && p->nodes.data[w.node].kind == NodeKind::InitList && !t->in_template) {
            // "f({a, b})": the list has no type; the function chosen says what it makes.
            Expr list = list_argument(t, w.node, depth);
            if (list.type == 0) return Expr{};
            any_list = true;
            return list;
        }
        if (w.use == 0) return type_expr(t, w.node, depth + 1);
        u32 before = body_pack_begin(t, uses[w.use - 1], w.element);
        Expr typed = type_expr(t, w.node, depth + 1);
        body_pack_end(t, uses[w.use - 1], before);
        return typed;
    };
    // Whether argument i names functions several go by: see below, where it is given a type.
    auto names_overloads = [&](u32 i) -> bool {
        u32 named = written_args[i].use == 0 ? written_args[i].node : 0;
        while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
        if (named != 0 && p->nodes.data[named].kind == NodeKind::Unary && p->nodes.data[named].op == static_cast<u32>(Tok::Amp)) named = p->nodes.data[named].first;
        while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
        u32 fns[8] = {};
        u32 count = 0;
        if (named == 0 || p->nodes.data[named].kind != NodeKind::Name) return false;
        if (function_overloads(s, p->nodes.data[named].ref, fns, &count)) return true;
        {
            // (Or "&C::f" of several member functions of C, "TAttribute(this, &S::GetTooltip)".)
            const Node& nn = p->nodes.data[named];
            u32 member = 0;
            u32 member_inst = 0;
            QualType pointers[8] = {};
            if (!tok_is(s, nn.tok + 1, Tok::Less) && resolve_name(t, nn, &member, &member_inst) && using_base_function(s, &member, &member_inst) &&
                p->decls.data[member].kind == DeclKind::Function && member_overloads(s, member, member_inst, fns, pointers, &count)) {
                // (Unqualified, "&f" in a member function of C: of static ones alone.)
                bool qualified = nn.extra != 0 && nn.extra != nn.tok;
                bool statics = true;
                for (u32 k = 0; k < count && statics; ++k) statics = canonical_type(s, pointers[k]).kind == TypeKind::Pointer;
                if (qualified || statics) return true;
            }
        }
        // (Or "f<A>" of several function templates, or "f" of function templates.)
        u32 tmpl = 0;
        u32 tmpl_inst = 0;
        u32 insts[4] = {};
        bool none = false;
        if (!tok_is(s, p->nodes.data[named].tok + 1, Tok::Less)) {
            return resolve_name(t, p->nodes.data[named], &tmpl, &tmpl_inst) && p->decls.data[tmpl].kind == DeclKind::FunctionTemplate;
        }
        return resolve_name(t, p->nodes.data[named], &tmpl, &tmpl_inst) && template_id_functions(t, p->nodes.data[named], tmpl, tmpl_inst, fns, insts, &count, &none) && count > 1;
    };
    u32 found = 0;
    u32 inst = 0;
    u32 object_quals = 0;
    bool with_adl = false;
    Expr by_count = {};    // what the call returns, where the number of arguments alone says
    u32 written_less = 0;  // the "<" of template arguments written after the function's name
    u32 using_also = 0;    // what a using-declaration inside the function names
    u32 using_tok = 0;     // and the token of its name
    Expr object = {};
    const Expr* object_or_null = nullptr;
    // A member named by its qualified name, "T::f(x)", where there is no "this" to call it on.
    bool qualified_member = false;
    const Node* target = &callee;
    Node inner = {};
    for (u32 steps = 0; steps < 8; ++steps) {
        if (target->kind == NodeKind::Paren && target->first != 0) {
            inner = p->nodes.data[target->first];
            target = &inner;
            continue;
        }
        // "(&f)(x)" and "(*f)(x)" of a function f: the call "f(x)", which picks among its overloads.
        if (target->kind == NodeKind::Unary && (target->op == static_cast<u16>(Tok::Amp) || target->op == static_cast<u16>(Tok::Star)) && target != &callee) {
            u32 operand = target->first;
            while (operand != 0 && p->nodes.data[operand].kind == NodeKind::Paren) operand = p->nodes.data[operand].first;
            if (operand != 0 && p->nodes.data[operand].kind == NodeKind::Name && p->nodes.data[operand].ref != 0 &&
                p->decls.data[p->nodes.data[operand].ref].kind == DeclKind::Function) {
                // (Not of members one of which takes its object as a parameter, "(&C::c)()" of
                // "c(this const C&)", "c() &" and "static c(int = 0)": the pointer has no object to
                // call a member on, which the call "c()" has, and no function is told here.)
                const Decl& named_fn = p->decls.data[p->nodes.data[operand].ref];
                if (p->scopes.data[named_fn.scope].kind == ScopeKind::Class) {
                    const u32* latest = p->names.find((u64{named_fn.scope} << 32) | named_fn.name);
                    for (u32 x = latest != nullptr ? *latest : 0, count = 0; x != 0 && count < 256; x = p->decls.data[x].prev_named, ++count) {
                        if (p->decls.data[x].scope == named_fn.scope && p->decls.data[x].kind == DeclKind::Function && has_explicit_object_param(p, x)) return unknown();
                    }
                }
                inner = p->nodes.data[operand];
                target = &inner;
            }
        }
        break;
    }
    if (target == &callee && target->kind == NodeKind::Name) report_missing_namespace_member(t, *target);
    if (target->kind == NodeKind::Name) {
        // Template arguments written, "f<int>(x)": a function template, with those arguments first.
        // ("operator-= <T>(rhs)": after the operator's own tokens.)
        u32 after = target->tok + 1;
        if (operator_name_at(s, target->tok) != 0) {
            after = target->tok + 2;
            if (tok_is(s, target->tok + 1, Tok::LParen) || tok_is(s, target->tok + 1, Tok::LSquare)) after = target->tok + 3;
        }
        if (tok_is(s, after, Tok::Less) && skip_template_args(s, after) != 0) {
            // (A qualified name the parser found nothing for is looked up in what qualifies
            // it, which may be known only here: "Super::Super::template f<A>(x)".)
            // (One with no qualifier may be a function the class has from a base that is a
            // template's instance, which is looked for below.)
            written_less = after;
        }
        // "operator==(a, b)" and the like, which the parser looks nothing up for: in a member
        // function, the class's own operator of that name, if it has one.
        u32 operator_name = 0;
        bool own_operator = false;
        bool plain = target->extra == 0 || target->extra == target->tok;
        // "::operator delete(p)": the global one, which is the only one outside the classes.
        bool global = !plain && target->extra + 1 == target->tok && tok_is(s, target->extra, Tok::ColonColon);
        if (target->ref == 0 && global) {
            u32 name = operator_name_at(s, target->tok);
            if (name >= kNameOperatorNew && name <= kNameOperatorDeleteArray) operator_name = name;
        }
        if (target->ref == 0 && !plain && !global && target->tok >= 2 && tok_is(s, target->tok - 1, Tok::ColonColon)) {
            // "Base::operator[](i)": the operator function of the class the qualifier names.
            u32 named = operator_name_at(s, target->tok);
            QualType qualifier = 0;
            bool is_namespace = false;
            Why why = Why::None;
            if (named != 0 && read_qualifier(s, target->extra, target->tok - 1, t->env, &qualifier, &is_namespace, &why) && !is_namespace && qualifier != 0 &&
                !is_unresolved(s, qualifier) && canonical_type(s, qualifier).kind == TypeKind::Record) {
                const Type qc = canonical_type(s, qualifier);
                Found has = lookup_in_class(s, qc.a, qc.d, named, &found, &inst, &why, 0);
                if (has == Found::Yes) own_operator = true;
                Expr assigned = {};
                if (has == Found::No && !t->in_template && named == kNameOperatorTok + static_cast<u32>(Tok::Equal) &&
                    implicit_assignment_call(t, node, callee, qc, depth, &assigned)) {
                    return assigned;
                }
            }
        }
        if (argc == 0 && t->cls != 0 && target->ref == 0 && !global && kw_at(s, target->tok) == Kw::operator_ && operator_name_at(s, target->tok) == 0 &&
            (plain || (target->tok >= 2 && tok_is(s, target->tok - 1, Tok::ColonColon)))) {
            // "operator bool()" in a member function: the conversion function of this object's
            // class to the type written, called on *this. "Base::operator bool()": Base's.
            if (!t->this_known) return unknown();
            Type own = canonical_type(s, t->this_type != 0 ? t->this_type : type_record(s, tag_key(s, t->cls), 0));
            if (!plain) {
                QualType qualifier = 0;
                bool is_namespace = false;
                Why why = Why::None;
                if (!read_qualifier(s, target->extra, target->tok - 1, t->env, &qualifier, &is_namespace, &why) || is_namespace || qualifier == 0 ||
                    is_unresolved(s, qualifier)) {
                    return unknown();
                }
                own = canonical_type(s, qualifier);
            }
            u32 fn = 0;
            u32 fn_inst = 0;
            if (own.kind != TypeKind::Record || !conversion_named(t, target->tok, Entity{own.a, own.d}, &fn, &fn_inst)) return unknown();
            QualType converts_to = conversion_target(s, fn, fn_inst);
            if (converts_to == 0 || is_unresolved(s, converts_to)) return unknown();
            judge_chosen(t, fn);
            note_callee(s, node_key(t, node), fn, fn_inst);
            return of_declared(s, converts_to, false);
        }
        if (target->ref == 0 && plain) {
            operator_name = operator_name_at(s, target->tok);
            // (In a static member function, which has no object: its class's, "operator()(w, n)"
            // in the static call operator of ranges::advance.)
            QualType static_own = operator_name != 0 && t->cls == 0 ? static_member_class(t) : 0;
            if (operator_name != 0 && (t->cls != 0 || static_own != 0)) {
                if (t->cls != 0 && !t->this_known) return unknown();
                const Type own = canonical_type(s, static_own != 0 ? static_own : t->this_type != 0 ? t->this_type : type_record(s, tag_key(s, t->cls), 0));
                Why why = Why::None;
                Found in_class = lookup_in_class(s, own.a, own.d, operator_name, &found, &inst, &why, 0);
                if (in_class == Found::Unknown) return unknown();
                own_operator = in_class == Found::Yes;
                Expr assigned = {};
                if (in_class == Found::No && !t->in_template && operator_name == kNameOperatorTok + static_cast<u32>(Tok::Equal) && own.kind == TypeKind::Record &&
                    implicit_assignment_call(t, node, callee, own, depth, &assigned)) {
                    return assigned;
                }
            }
        }
        if (!own_operator && t->partial_member && target->ref != 0 && plain && operator_name == 0 && t->this_known && t->this_type != 0) {
            // In a member of a partial specialization defined outside it, a member the parser
            // found in the class template's own class: the partial specialization's.
            const Decl& named = p->decls.data[target->ref];
            const PpToken& word = tok_at(s, target->tok);
            if (named.parent != 0 && p->decls.data[named.parent].kind == DeclKind::Class && word.kind == Tok::Identifier && word.reserved == 0) {
                const Type own = canonical_type(s, t->this_type);
                Why why = Why::None;
                u32 member = 0;
                u32 member_inst = 0;
                if (own.kind == TypeKind::Record && lookup_in_class(s, own.a, own.d, word.ident, &member, &member_inst, &why, 0) == Found::Yes) {
                    DeclKind member_kind = p->decls.data[member].kind;
                    if (member_kind == DeclKind::Function || member_kind == DeclKind::FunctionTemplate) {
                        found = member;
                        inst = member_inst;
                        own_operator = true;
                    }
                }
            }
        }
        // (Or in a member of a class template's instance that the program specializes itself,
        // "template <> bool TNiagaraHlslTranslator<FDigestBridge>::ValidateTypePins(...)": one
        // that instance has from its bases, "GetPins(Node)" of GraphBridge.)
        const Type spec_own = !own_operator && target->ref == 0 && plain && operator_name == 0 && t->this_known && t->this_type != 0 ? canonical_type(s, t->this_type) : Type{};
        if (spec_own.kind == TypeKind::Record && spec_own.d != 0 && member_specialization_inst(s, t->function) == spec_own.d) {
            const PpToken& word = tok_at(s, target->tok);
            Why why = Why::None;
            u32 member = 0;
            u32 member_inst = 0;
            if (word.kind == Tok::Identifier && word.reserved == 0 && lookup_in_class(s, spec_own.a, spec_own.d, word.ident, &member, &member_inst, &why, 0) == Found::Yes) {
                DeclKind member_kind = p->decls.data[member].kind;
                if (member_kind == DeclKind::Function || member_kind == DeclKind::FunctionTemplate) {
                    found = member;
                    inst = member_inst;
                    own_operator = true;
                }
            }
        }
        if (!own_operator && target->ref == 0 && plain && operator_name == 0 && !t->in_template) {
            // A name the parser found no declaration for, in a member function of a class:
            // a function the class has from a base that is a template's instance, which the
            // parser does not look into ("Loge" in FMath, whose base is
            // TUnrealPlatformMathSSE4Base<...>). A static member function looks there too.
            const Decl& self = p->decls.data[t->function];
            const Scope& home = p->scopes.data[self.scope];
            u32 owner = t->cls != 0 ? t->cls : home.kind == ScopeKind::Class && !(self.flags & kDeclFriend) ? home.owner : 0;
            const PpToken& word = tok_at(s, target->tok);
            if (owner != 0 && word.kind == Tok::Identifier && word.reserved == 0 && !decl_is_dependent(s, owner)) {
                const Type own = canonical_type(s, type_record(s, tag_key(s, owner), 0));
                Why why = Why::None;
                u32 member = 0;
                u32 member_inst = 0;
                if (own.kind == TypeKind::Record && lookup_in_class(s, own.a, own.d, word.ident, &member, &member_inst, &why, 0) == Found::Yes) {
                    DeclKind member_kind = p->decls.data[member].kind;
                    if (member_kind == DeclKind::Function || member_kind == DeclKind::FunctionTemplate) {
                        found = member;
                        inst = member_inst;
                        own_operator = true;  // (found in the class, as an operator function of its own is)
                    }
                }
            }
        }
        if (target->ref == 0 && kw_at(s, target->tok) == Kw::operator_ && tok_is(s, target->tok + 1, Tok::StringLiteral)) {
            // "operator\"\"_x(\"a\")", a literal operator called by its name, which the parser
            // looks nothing up for: the one with that suffix.
            if (argc == 0 || argc > kMaxCallArgs || listed != argc) return unknown();
            Expr literal_args[kMaxCallArgs] = {};
            for (u32 i = 0; i < argc; ++i) {
                literal_args[i] = arg_type(i);
                if (literal_args[i].type == 0) return unknown();
            }
            Temp temp = temp_begin(&s->scratch);
            Str spelling = pp_spelling(p->pp, &s->scratch, tok_at(s, target->tok + 1));
            Str suffix = spelling.len > 2 ? Str{spelling.data + 2, spelling.len - 2} : Str{};
            if (spelling.len == 2 && tok_at(s, target->tok + 2).kind == Tok::Identifier) suffix = ident_text(s, tok_at(s, target->tok + 2).ident);
            OverloadResult r = resolve_literal_operator(s, t->function, target->tok, suffix, literal_args, argc);
            temp_end(temp);
            if (r.kind == Overload::None) t->invalid = true;
            if (r.kind == Overload::Chosen) judge_chosen(t, r.decl);
            if (r.kind == Overload::Chosen) note_callee(s, node_key(t, node), r.decl, r.inst);
            if (r.kind != Overload::Chosen) s->callees.put(node_key(t, node), (u64{0xFFFFFFFFu} << 32) | r.why);
            return r.kind == Overload::Chosen || r.kind == Overload::AllReturn ? r.value : unknown();
        }
        if (!own_operator && target->ref == 0 && (plain || operator_name != 0)) {
            Expr builtin = operator_name == 0 ? builtin_call(s, target->tok) : unknown();
            if (builtin.type == 0 && operator_name == 0) builtin = vector_builtin_call(t, target->tok, callee.next, depth);
            if (builtin.type == 0 && operator_name == 0) builtin = atomic_builtin_call(t, target->tok, callee.next, depth);
            if (builtin.type != 0) {
                s->callees.put(node_key(t, node), u64{0xFFFFFFFEu} << 32);  // the compiler's own: no function to name
                return builtin;
            }
            // A name no declaration is in sight for: one the arguments' namespaces have.
            PpToken name = tok_at(s, target->tok);
            if (operator_name != 0) {
                // An operator function by its name: looked up as any name is.
                name.kind = Tok::Identifier;
                name.reserved = 0;
                name.ident = operator_name;
            }
            if (operator_name == 0 && !p->lang_c) {
                report_undeclared_name(t, *target);
                if (target->kind == NodeKind::Name) report_missing_namespace_member(t, *target);
            }
            if (name.kind != Tok::Identifier || name.reserved != 0 || argc == 0 || argc > kMaxCallArgs) return unknown();
            Expr adl_args[kMaxCallArgs] = {};
            u32 adl_at = 0;
            u32 overloaded_arg = ~0u;  // an argument that names several functions, "h(g)" with a g of two overloads
            for (; adl_at < listed; ++adl_at) {
                adl_args[adl_at] = arg_type(adl_at);
                if (adl_args[adl_at].type == 0) {
                    if (overloaded_arg != ~0u || written_less != 0 || !names_overloads(adl_at)) return unknown();
                    overloaded_arg = adl_at;
                }
            }
            OverloadResult r = {};
            if (overloaded_arg != ~0u) {
                // Looked at once for each function the name has, as the argument: the namespaces of
                // all of them are looked in, and the one function the call can be of is the one chosen
                // for exactly one of them ([over.over], [basic.lookup.argdep]/4).
                u32 named = written_args[overloaded_arg].use == 0 ? written_args[overloaded_arg].node : 0;
                while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
                if (named != 0 && p->nodes.data[named].kind == NodeKind::Unary && p->nodes.data[named].op == static_cast<u32>(Tok::Amp)) named = p->nodes.data[named].first;
                while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
                u32 fns[8] = {};
                u32 fn_count = 0;
                if (named == 0 || p->nodes.data[named].kind != NodeKind::Name || !function_overloads(s, p->nodes.data[named].ref, fns, &fn_count) || fn_count > 8) return unknown();
                QualType types[8] = {};
                for (u32 k = 0; k < fn_count; ++k) {
                    if (p->decls.data[fns[k]].kind != DeclKind::Function || (p->decls.data[fns[k]].flags & kDeclTemplated)) return unknown();
                    types[k] = decl_type(s, fns[k], 0);
                    if (types[k] == 0 || is_unresolved(s, types[k])) return unknown();
                }
                u32 chosen_count = 0;
                for (u32 k = 0; k < fn_count; ++k) {
                    Expr as_function = lvalue(types[k]);
                    adl_args[overloaded_arg] = as_function;
                    for (u32 m = 0; m < fn_count; ++m) s->adl_extra[m] = types[m];
                    s->adl_extra_count = fn_count;
                    s->lookup_before = target->tok;
                    s->lookup_adl_all = t->body_inst != 0 || t->judging;
                    OverloadResult one = resolve_call(s, t->function, 0, name.ident, 0, nullptr, adl_args, argc, true, nullptr, 0);
                    s->adl_extra_count = 0;
                    if (one.kind == Overload::Chosen) {
                        if (chosen_count == 0) r = one;
                        ++chosen_count;
                    }
                }
                if (chosen_count != 1) return unknown();
            }
            s->lookup_before = target->tok;
            s->lookup_adl_all = t->body_inst != 0 || t->judging;
            if (overloaded_arg != ~0u) {
                // (r is the one call chosen above.)
            } else if (written_less != 0) {
                // "Get<R>(Rs, ...)" with no Get in sight: the function templates the arguments'
                // namespaces have, with those template arguments first ([temp.arg.explicit] 8).
                if (operator_name != 0 || !plain) return unknown();
                Temp temp = temp_begin(&s->scratch);
                Array<TArg> written = {};
                written.init(&s->scratch, 8);
                Why why = Why::None;
                bool read = read_body_template_args(t, written_less, &written, &why);
                if (read) r = resolve_call(s, t->function, 0, name.ident, 0, nullptr, adl_args, argc, true, written.data, written.count);
                temp_end(temp);
                if (!read) return unknown();
            } else {
                r = resolve_call(s, t->function, 0, name.ident, 0, nullptr, adl_args, argc, true, nullptr, 0);
            }
            if (r.kind == Overload::None && operator_name >= kNameOperatorNew && operator_name <= kNameOperatorDeleteArray && argc == 1) {
                // The global allocation functions are declared in every translation unit
                // ([basic.stc.dynamic]/2): "operator new(n)" and "operator delete(p)" with no <new>.
                bool allocates = operator_name == kNameOperatorNew || operator_name == kNameOperatorNewArray;
                s->callees.put(node_key(t, node), u64{0xFFFFFFFEu} << 32);
                return allocates ? prvalue(type_pointer(s, type_builtin(s, Builtin::Void))) : prvalue(type_builtin(s, Builtin::Void));
            }
            if (r.kind == Overload::None) t->invalid = true;
            // (Being judged, a call no candidate is certainly the best for is not well-formed, as
            // below: "decltype(operator<<(declval<PrintStream&>(), declval<C>()))" of an enum,
            // which the stream's char, wide char and UTF-32 char operators all take.)
            if (r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous && t->judging) {
                t->invalid = true;
                return unknown();
            }
            if (r.kind == Overload::Chosen) judge_chosen(t, r.decl);
            if (r.kind == Overload::Chosen) note_callee(s, node_key(t, node), r.decl, r.inst);
            if (r.kind != Overload::Chosen) s->callees.put(node_key(t, node), (u64{0xFFFFFFFFu} << 32) | r.why);
            return r.kind == Overload::Chosen || r.kind == Overload::AllReturn ? r.value : unknown();
        }
        if (!own_operator && !resolve_name(t, *target, &found, &inst)) return unknown();
        // "using N::f;" inside a function: the functions it names, beside whatever else the
        // call finds.
        u32 also = 0;
        // (One beside functions or other using-declarations of that name in its own namespace,
        // "inline F128 andnot(...); using fallback::andnot;", or trimd's "using sse::andnot;
        // using scalar::andnot;": all of them, as overload resolution follows it.)
        bool beside = false;
        // ("std::memset(...)" through "namespace std { using ::memset; }": the functions it names.
        // So through one that names another such, "namespace acl_impl { using rtm_impl::bit_cast; }"
        // where rtm_impl has "using std::bit_cast;".)
        for (u32 steps = 0; steps < 4 && p->decls.data[found].kind == DeclKind::UsingDecl && p->decls.data[found].target != 0; ++steps) {
            ScopeKind where = p->scopes.data[p->decls.data[found].scope].kind;
            const Decl& named = p->decls.data[p->decls.data[found].target];
            if (where == ScopeKind::Namespace && (named.kind == DeclKind::Function || named.kind == DeclKind::FunctionTemplate ||
                                                  (named.kind == DeclKind::UsingDecl && p->scopes.data[named.scope].kind == ScopeKind::Namespace))) {
                u32 scope = p->decls.data[found].scope;
                u32 looked = 0;
                for (u32 x = p->decls.data[found].prev_named; x != 0 && !beside && looked < 64; x = p->decls.data[x].prev_named, ++looked) {
                    DeclKind other = p->decls.data[x].kind;
                    beside = p->decls.data[x].scope == scope && (other == DeclKind::Function || other == DeclKind::FunctionTemplate || other == DeclKind::UsingDecl);
                }
                if (beside) break;
                found = p->decls.data[found].target;
                continue;
            }
            if (where != ScopeKind::Block && where != ScopeKind::Function) break;
            using_tok = p->decls.data[found].tok;
            found = p->decls.data[found].target;
            also = found;
        }
        using_also = also;
        DeclKind kind = p->decls.data[found].kind;
        // "using Base::f;" in a class names the base's functions: overload resolution follows it.
        bool by_using = kind == DeclKind::UsingDecl && p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Class;
        if (kind != DeclKind::Function && kind != DeclKind::FunctionTemplate && !by_using && !beside) return call_object(t, node_key(t, node), n.first, argc, depth);
        // An unqualified call also looks in the namespaces of its arguments' types: with an
        // argument of class or enum type, another function may be found there.
        bool qualified = target->extra != 0 && target->extra != target->tok;
        // A member: declared in a class's scope. A friend written in a class is not one.
        bool is_member = p->scopes.data[p->decls.data[found].scope].kind == ScopeKind::Class && !(p->decls.data[found].flags & kDeclFriend);
        if (is_member) {
            // Called on "*this".
            object_quals = t->is_const ? u32{kQualConst} : 0u;
            object_or_null = &object;
            if (t->this_known) object = lvalue((t->this_type != 0 ? t->this_type : type_record(s, tag_key(s, t->cls), 0)) | object_quals);
            qualified_member = qualified && without_this(t);
        }
        if (!qualified && !is_member && !(p->decls.data[found].flags & kDeclLocal)) {
            // An unqualified call of a function that is not a member: which functions are
            // meant depends on the arguments' types too, whose namespaces are looked in.
            // (Not for a name in parentheses, "(f)(v)": that keeps argument-dependent lookup out, [basic.lookup.argdep]/1.)
            with_adl = callee.kind != NodeKind::Paren;
            for (u32 i = 0; i < listed; ++i) {
                if (arg_type(i).type == 0 && !names_overloads(i)) return unknown();
            }
        }
    } else if (target->kind == NodeKind::Member) {
        u8 category = kLvalue;
        if (target->tok > 0 && tok_is(s, target->tok - 1, Tok::Tilde) && argc == 0) {
            // "p->~T()" and "p->T::~T()": the object is ended, and the call is of nothing.
            // (What T is, a class or not, is the object's own type.)
            Expr ended = target->first != 0 ? type_expr(t, target->first, depth + 1) : unknown();
            if (ended.type == 0) return unknown();
            s->callees.put(node_key(t, node), u64{0xFFFFFFFCu} << 32);  // a destructor by its name
            return prvalue(type_builtin(s, Builtin::Void));
        }
        if (operator_name_at(s, target->tok) == kNameOperatorCall && (target->op == static_cast<u16>(Tok::Period) || target->op == static_cast<u16>(Tok::Arrow)) &&
            target->first != 0) {
            // "f.operator()(args)" and "f.operator()<T>(args)" of a lambda's closure: a call of
            // it, with the template arguments written for its own template parameters. (Or
            // "p->operator()()" of a pointer to one.)
            Expr closure = type_expr(t, target->first, depth + 1);
            if (closure.type != 0 && target->op == static_cast<u16>(Tok::Arrow)) {
                const Type pt = canonical_type(s, closure.type);
                closure.type = pt.kind == TypeKind::Pointer ? pt.a : 0;
            }
            if (closure.type != 0 && canonical_type(s, closure.type).kind == TypeKind::Closure) {
                TArg written_types[kMaxExplicitOwn] = {};
                u32 written_count = 0;
                if (!lambda_explicit_args(t, *target, written_types, &written_count)) return unknown();
                for (u32 i = 0; i < written_count; ++i) s->explicit_own[i] = written_types[i];
                s->explicit_own_count = written_count;
                Expr e = call_object(t, node_key(t, node), n.first, argc, depth, target->first);
                s->explicit_own_count = 0;
                return e;
            }
        }
        if (operator_name_at(s, target->tok) == kNameOperatorTok + static_cast<u32>(Tok::Equal) && argc == 1 && target->first != 0 && !t->in_template &&
            (target->op == static_cast<u16>(Tok::Period) || target->op == static_cast<u16>(Tok::Arrow))) {
            // "x.operator=(y)" and "x.Base::operator=(y)" of the assignment the class is given: the object x (or its
            // Base part) assigned from y.
            Entity cls = {};
            u32 quals = 0;
            u8 cat = 0;
            Type qc = {};
            if (object_class(t, target->first, target->op == static_cast<u16>(Tok::Arrow), &cls, &quals, &cat, depth + 1)) qc = canonical_type(s, type_record(s, cls.decl, cls.inst));
            if (qc.kind == TypeKind::Record && target->tok >= 2 && tok_is(s, target->tok - 1, Tok::ColonColon)) {
                u32 start = target->tok - 2;  // (the qualifier's first name)
                for (u32 steps = 0; steps < 8 && start >= 2 && tok_is(s, start - 1, Tok::ColonColon) && tok_at(s, start - 2).kind == Tok::Identifier; ++steps) start -= 2;
                QualType qualifier = 0;
                bool is_namespace = false;
                Why why = Why::None;
                qc = {};
                if (tok_at(s, start).kind == Tok::Identifier && read_qualifier(s, start, target->tok - 1, t->env, &qualifier, &is_namespace, &why) && !is_namespace &&
                    qualifier != 0 && !is_unresolved(s, qualifier)) {
                    qc = canonical_type(s, qualifier);
                } else if (start + 2 == target->tok && tok_at(s, start).kind == Tok::Identifier) {
                    // (One name, which the parser does not look up after "." or "->": the object's class or one
                    // of its bases that has it.)
                    Entity stack[32] = {};
                    u32 count = 0;
                    stack[count++] = cls;
                    for (u32 next = 0; next < count && qc.kind != TypeKind::Record; ++next) {
                        if (s->p->decls.data[stack[next].decl].name == tok_at(s, start).ident) qc = canonical_type(s, type_record(s, tag_key(s, stack[next].decl), stack[next].inst));
                        u32 def = 0;
                        u32 env = 0;
                        const BaseSpec* bases = nullptr;
                        u32 base_count = 0;
                        Why named_why = Why::None;
                        if (qc.kind == TypeKind::Record || !class_pattern(s, stack[next].decl, stack[next].inst, &def, &env, &named_why) ||
                            !class_bases(s, def, env, &bases, &base_count, &named_why)) {
                            continue;
                        }
                        for (u32 b = 0; b < base_count && count < 32; ++b) stack[count++] = Entity{bases[b].decl, bases[b].inst};
                    }
                }
            }
            u32 found_assign = 0;
            u32 found_inst = 0;
            Why look_why = Why::None;
            if (qc.kind == TypeKind::Record && lookup_in_class(s, qc.a, qc.d, kNameOperatorTok + static_cast<u32>(Tok::Equal), &found_assign, &found_inst, &look_why, 0) == Found::No) {
                Expr assigned = {};
                if (implicit_assignment_call(t, node, *target, qc, depth, &assigned)) return assigned;
            }
        }
        if (!member_decl(t, *target, &found, &inst, &object_quals, &category, depth, &written_less)) return unknown();
        DeclKind kind = p->decls.data[found].kind;
        if (kind == DeclKind::Function && p->decls.data[found].name == kNameConversion) {
            // "a.operator T()": that conversion function, which gives a T.
            QualType converts_to = argc == 0 ? conversion_target(s, found, inst) : 0;
            if (converts_to == 0 || is_unresolved(s, converts_to)) return unknown();
            judge_chosen(t, found);
            note_callee(s, node_key(t, node), found, inst);
            return of_declared(s, converts_to, false);
        }
        if (kind == DeclKind::Field || kind == DeclKind::Var) return call_object(t, node_key(t, node), n.first, argc, depth);
        if (kind != DeclKind::Function && kind != DeclKind::FunctionTemplate && kind != DeclKind::UsingDecl) return unknown();
        // The object: through "->", what the pointer points to.
        object_or_null = &object;
        Expr written = type_expr(t, target->first, depth + 1);
        if (written.type != 0 && target->op == static_cast<u16>(Tok::Arrow)) {
            // (Through an object's operator->, and what that returns, down to a pointer.)
            for (u32 steps = 0; steps < 8 && written.type != 0 && canonical_type(s, written.type).kind == TypeKind::Record; ++steps) {
                u32 arrow_inst = 0;
                u32 arrow = body_arrow_function(s, written.type, &arrow_inst);
                QualType arrow_type = arrow != 0 ? expr_decl_type(s, arrow, arrow_inst) : 0;
                const Type at = arrow_type != 0 && !is_unresolved(s, arrow_type) ? canonical_type(s, arrow_type) : Type{};
                written = at.kind == TypeKind::Function ? of_declared(s, at.a, false) : unknown();
            }
            const Type pc = written.type != 0 ? canonical_type(s, written.type) : Type{};
            written = pc.kind == TypeKind::Pointer ? lvalue(canonical(s, pc.a)) : unknown();
        }
        object = written;
    } else {
        return call_object(t, node_key(t, node), n.first, argc, depth);
    }
    // Decided by how many arguments there are? Not for an unqualified call, unless nothing but
    // the declarations lookup found can be meant: no argument has a namespace to look in, and
    // none of the declarations is a friend's, which lookup should not have found.
    bool by_count_ok = written_less == 0 && p->decls.data[found].kind != DeclKind::UsingDecl;
    if (with_adl && by_count_ok) {
        for (u32 i = 0; i < listed && by_count_ok; ++i) {
            Type c = canonical_type(s, arg_type(i).type);
            while (c.kind == TypeKind::Pointer || c.kind == TypeKind::Array) c = canonical_type(s, c.a);
            by_count_ok = c.kind == TypeKind::Builtin;
        }
        u32 scope = p->decls.data[found].scope;
        for (u32 x = found, steps = 0; x != 0 && by_count_ok && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
            if (p->decls.data[x].scope == scope && (p->decls.data[x].flags & kDeclFriend)) by_count_ok = false;
        }
        // (Nor where a using-directive brings in a function of that name: "swap(a, b)" beside
        // the global swap of a class, with "using namespace std;", is std's template.)
        u32 name_id = p->decls.data[found].name;
        for (u32 sc = p->decls.data[found].scope; sc != 0 && by_count_ok; sc = p->scopes.data[sc].parent) {
            if (p->scopes.data[sc].kind != ScopeKind::Namespace) continue;
            for (u32 l = p->scopes.data[sc].first_link; l != 0 && by_count_ok; l = p->links.data[l].next) {
                u32 linked = p->links.data[l].scope;
                const u32* named = p->names.find((u64{linked} << 32) | name_id);
                if (p->scopes.data[linked].kind == ScopeKind::Namespace && named != nullptr && *named != 0) by_count_ok = false;
            }
        }
    }
    if (by_count_ok) {
        bool certain = false;
        u32 fn = pick_function(s, found, inst, argc, object_quals, &certain);
        // (A function the count alone picks is still resolved when an argument is a number, an enum or a
        // pointer, so that one it cannot convert to is found: "void f(int*); f(1.5);".)
        if (fn != 0 && certain && argc != 0 && !t->in_template && t->body_inst == 0 && !p->lang_c && listed == argc) {
            bool scalars = true;
            for (u32 i = 0; i < listed && scalars; ++i) {
                Expr a = arg_type(i);
                if (a.type == 0 || a.is_list || is_unresolved(s, a.type)) {
                    scalars = false;
                    break;
                }
                TypeKind k = canonical_type(s, a.type).kind;
                scalars = k == TypeKind::Builtin || k == TypeKind::Pointer || k == TypeKind::Enum;
            }
            if (scalars) certain = false;
        }
        // (Not where it is judged whether the call is well-formed: the one function the
        // count picks must also take the arguments, "requires(S s, T t) { s.Eq(t); }".)
        if (fn != 0 && certain && !t->judging) {
            // ("C::f()" of a member that is not static, from where there is no object: see below.)
            if (qualified_member && p->decls.data[fn].kind == DeclKind::Function && p->decls.data[fn].name != kNameConstructor && !is_static_member(s, fn) &&
                !t->in_template && t->body_inst == 0 && !p->lang_c) {
                sema_report(s, target->tok, DiagSeverity::Error, DiagCode::MemberWithoutObject);
            }
            if ((s->options.warnings & kWarnFormat) && !t->judging && !t->in_template && t->body_inst == 0 && s->unevaluated == 0 && use_count == 0 && listed == argc &&
                target->kind == NodeKind::Name && p->decls.data[fn].kind == DeclKind::Function && printf_format_index(s, fn) != ~0u) {
                u32 arg_nodes[kMaxCallArgs] = {};
                Expr typed[kMaxCallArgs] = {};
                for (u32 i = 0; i < argc; ++i) {
                    arg_nodes[i] = written_args[i].node;
                    typed[i] = arg_type(i);
                }
                check_printf_call(t, fn, arg_nodes, typed, argc);
            }
            if (!t->in_template && t->body_inst == 0 && s->unevaluated == 0 && !p->lang_c && inst == 0 && listed == argc && p->decls.data[fn].kind == DeclKind::Function &&
                !(p->decls.data[fn].flags & kDeclTemplated) && !(p->scopes.data[p->decls.data[fn].scope].flags & kScopeTemplated)) {
                // The one function that can be meant is declared "= delete": an error. (Not with an
                // argument that is a function or points to one: sema does not rank the conversion that
                // drops "noexcept".)
                bool plain_args = true;
                for (u32 i = 0; i < listed && plain_args; ++i) {
                    Expr a = arg_type(i);
                    const Type at = a.type != 0 ? canonical_type(s, a.type) : Type{};
                    if (a.type == 0 || at.kind == TypeKind::Function || (at.kind == TypeKind::Pointer && canonical_type(s, at.a).kind == TypeKind::Function)) plain_args = false;
                }
                const DeclSyntax* dx = plain_args ? syntax_or_null(s, fn) : nullptr;
                if (dx != nullptr && (dx->extra & kSyntaxDeleted)) sema_report(s, target->tok, DiagSeverity::Error, DiagCode::DeletedFunction);
            }
            judge_chosen(t, fn);
            note_callee(s, node_key(t, node), fn, inst);
            return call_result(s, fn, inst);
        }
        // What the call returns is known, if not yet which function it is.
        if (fn != 0) by_count = call_result(s, fn, inst);
    }
    // By the arguments' types.
    Expr args[kMaxCallArgs] = {};
    if (argc > kMaxCallArgs) return by_count;
    u32 at = 0;
    // (One argument may be the name of functions several go by, "&DumpSchemaStats": it has no
    // type of its own; the parameter it is given to picks the one, [over.over].)
    u32 set_at = ~0u;
    u32 set_name = 0;
    u32 set_fns[8] = {};
    QualType set_pointers[8] = {};
    u32 set_count = 0;
    u32 set_inst = 0;
    u32 set_insts[8] = {};
    u32 templates_at = ~0u;  // the argument "&C::f" of function templates is, if one is
    u32 templates_name = 0;
    for (; at < listed; ++at) {
        args[at] = arg_type(at);
        if (args[at].type != 0) continue;
        u32 named = written_args[at].use == 0 ? written_args[at].node : 0;
        while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
        bool address = named != 0 && p->nodes.data[named].kind == NodeKind::Unary && p->nodes.data[named].op == static_cast<u32>(Tok::Amp);
        if (address) named = p->nodes.data[named].first;
        while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
        if (set_at != ~0u || named == 0 || p->nodes.data[named].kind != NodeKind::Name) return by_count;
        if (u32 tmpl = 0, tmpl_inst = 0; !tok_is(s, p->nodes.data[named].tok + 1, Tok::Less) && resolve_name(t, p->nodes.data[named], &tmpl, &tmpl_inst) &&
                                         p->decls.data[tmpl].kind == DeclKind::FunctionTemplate && templates_at == ~0u) {
            // (Or "&C::f" of function templates, no arguments written: what it converts to is
            // what the parameter it is given to deduces, "Value(this, &FCust::OnGetValue, Ptr)".)
            args[at] = prvalue(type_builtin(s, Builtin::NullPtr));
            args[at].address_set = tmpl;
            args[at].address_inst = tmpl_inst;
            templates_at = at;
            templates_name = named;
            continue;
        }
        if (function_overloads(s, p->nodes.data[named].ref, set_fns, &set_count)) {
            for (u32 i = 0; i < set_count; ++i) {
                QualType fn_type = decl_type(s, set_fns[i], 0);
                if (fn_type == 0 || is_unresolved(s, fn_type)) return by_count;
                set_pointers[i] = type_pointer(s, canonical(s, fn_type) & ~kQualMask);
            }
        } else if (u32 tmpl = 0, tmpl_inst = 0; tok_is(s, p->nodes.data[named].tok + 1, Tok::Less) && resolve_name(t, p->nodes.data[named], &tmpl, &tmpl_inst)) {
            // (Or "f<A>" of several function templates, each taking those arguments,
            // "Action(Head, (Register<FNode, void>), ...)".)
            bool none = false;
            u32 found_fns[4] = {};
            u32 found_insts[4] = {};
            u32 found_count = 0;
            if (!template_id_functions(t, p->nodes.data[named], tmpl, tmpl_inst, found_fns, found_insts, &found_count, &none) || found_count < 2) return by_count;
            // (Of member function templates, "&C::F<P...>" given to "BindUObject(this, ...)": a
            // pointer to a member, unless the member is static.)
            u32 parent = p->decls.data[tmpl].parent;
            bool member = parent != 0 && p->decls.data[parent].kind == DeclKind::Class;
            if (member && (!address || p->decls.data[parent].name == 0 || ((p->decls.data[parent].flags & kDeclTemplated) && tmpl_inst == 0))) return by_count;
            for (u32 i = 0; i < found_count; ++i) {
                QualType fn_type = expr_decl_type(s, found_fns[i], found_insts[i]);
                if (fn_type == 0 || is_unresolved(s, fn_type)) return by_count;
                set_fns[i] = found_fns[i];
                set_insts[i] = found_insts[i];
                fn_type = canonical(s, fn_type) & ~kQualMask;
                const DeclSyntax* sx = member ? syntax_or_null(s, found_fns[i]) : nullptr;
                if (member && sx == nullptr) return by_count;
                bool plain = !member || (sx->extra & kSyntaxStatic) != 0;
                set_pointers[i] = plain ? type_pointer(s, fn_type) : type_member_pointer(s, fn_type, type_record(s, tag_key(s, parent), tmpl_inst));
            }
            set_count = found_count;
        } else {
            // (Or "&C::f" of several member functions of C, "CreateSP(this, &FEd::Reimport)".)
            // (Or "F" alone of several members, some static, "OnValueChanged_Static(
            // OnBoundTextChanged)": without "&" only a static one is named.)
            const Node& nn = p->nodes.data[named];
            u32 member = 0;
            bool qualified = nn.extra != 0 && nn.extra != nn.tok;
            // (And "&F" unqualified, in a member function of the class, of static ones alone:
            // "CreateStatic(&ExtendContextMenu)".)
            if (!resolve_name(t, nn, &member, &set_inst) || !using_base_function(s, &member, &set_inst) ||
                !member_overloads(s, member, set_inst, set_fns, set_pointers, &set_count)) {
                return by_count;
            }
            if (!address || !qualified) {
                u32 kept = 0;
                for (u32 i = 0; i < set_count; ++i) {
                    if (type_of(s, set_pointers[i]).kind != TypeKind::Pointer) continue;
                    set_fns[kept] = set_fns[i];
                    set_pointers[kept++] = set_pointers[i];
                }
                set_count = kept;
                if (set_count == 0) return by_count;
            }
            for (u32 i = 0; i < set_count; ++i) set_insts[i] = set_inst;
        }
        set_at = at;
        set_name = named;
    }
    bool written_dependent = false;  // a template argument written names a parameter still unbound here
    auto resolve_now = [&]() -> OverloadResult {
        OverloadResult got = {};
        if (written_less != 0) {
            Temp temp = temp_begin(&s->scratch);
            Array<TArg> written = {};
            written.init(&s->scratch, 8);
            Why why = Why::None;
            // The arguments are copied to Sema::targs by whoever keeps them.
            if (read_body_template_args(t, written_less, &written, &why)) {
                for (u32 w = 0; w < written.count; ++w) {
                    if (arg_is_dependent(s, written.data[w])) written_dependent = true;
                }
                s->lookup_before = with_adl ? target->tok : 0;
                s->lookup_adl_all = t->body_inst != 0 || t->judging;
                s->contrived_object = qualified_member;
                s->lookup_name_tok = target->kind == NodeKind::Name && target->extra != 0 && target->extra != target->tok ? target->tok : 0;
                got = resolve_call(s, t->function, found, p->decls.data[found].name, inst, object_or_null, args, argc, with_adl, written.data, written.count);
                s->lookup_name_tok = 0;
            }
            temp_end(temp);
        } else {
            s->lookup_before = with_adl ? target->tok : 0;
            s->lookup_adl_all = t->body_inst != 0 || t->judging;
            s->lookup_also = with_adl ? using_also : 0;
            s->contrived_object = qualified_member;
            s->lookup_name_tok = target->kind == NodeKind::Name && target->extra != 0 && target->extra != target->tok ? target->tok : with_adl ? using_tok : 0;
            got = resolve_call(s, t->function, found, p->decls.data[found].name, inst, object_or_null, args, argc, with_adl, nullptr, 0);
            s->lookup_also = 0;
            s->lookup_name_tok = 0;
        }
        return got;
    };
    OverloadResult r = {};
    if (set_at == ~0u) {
        r = resolve_now();
    } else {
        // Each of the functions in turn, as a pointer to it: the one whose pointer is exactly
        // what the function chosen for it takes.
        u32 picked = 0;
        u32 fits = 0;
        u32 picked_at = 0;
        for (u32 i = 0; i < set_count; ++i) {
            QualType pointer = set_pointers[i];
            args[set_at] = prvalue(pointer);
            OverloadResult tried = resolve_now();
            if (tried.kind != Overload::Chosen) continue;
            QualType chosen_type = decl_type(s, tried.decl, tried.inst);
            const Type ct = chosen_type != 0 && !is_unresolved(s, chosen_type) ? canonical_type(s, chosen_type) : Type{};
            if (ct.kind != TypeKind::Function || set_at >= ct.c) continue;
            QualType param = canonical(s, s->type_lists.data[ct.b + set_at]) & ~kQualMask;
            if (param != canonical(s, pointer)) {
                // (A pointer to a member of a class derived from the function's: the same function
                // type, and the pointer converted to it, [over.over].)
                const Type pt = type_of(s, param);
                const Type mt = type_of(s, canonical(s, pointer));
                if (pt.kind != TypeKind::MemberPointer || mt.kind != TypeKind::MemberPointer || canonical(s, pt.a) != canonical(s, mt.a)) continue;
                const Type pc = canonical_type(s, pt.b);
                const Type mc = canonical_type(s, mt.b);
                bool derived = false;
                Why base_why = Why::None;
                if (pc.kind != TypeKind::Record || mc.kind != TypeKind::Record || !is_base_of(s, Entity{mc.a, mc.d}, Entity{pc.a, pc.d}, &derived, &base_why, 0) || !derived) continue;
            }
            ++fits;
            picked = set_fns[i];
            picked_at = i;
            r = tried;
        }
        if (fits != 1) return by_count;
        args[set_at] = prvalue(set_pointers[picked_at]);
        note_callee(s, node_key(t, set_name), picked, set_insts[picked_at]);
        // (The argument "&C::F<P...>" of member function templates was typed before one was
        // chosen, and had no type: it has that one's now.)
        if (p->decls.data[picked].kind == DeclKind::Function && (p->decls.data[picked].flags & kDeclTemplated) && written_args[set_at].use == 0) {
            for (u32 x = written_args[set_at].node; x != 0 && x != set_name; x = p->nodes.data[x].first) {
                if (p->nodes.data[x].kind != NodeKind::Paren && p->nodes.data[x].kind != NodeKind::Unary) break;
                forget_type(t, x);
            }
            // (The name itself is the function chosen, for whoever generates the pointer.)
            QualType fn_type = expr_decl_type(s, picked, set_insts[picked_at]);
            if (fn_type != 0) keep_type(t, set_name, lvalue(fn_type));
            type_expr(t, written_args[set_at].node, 0);
        }
        judge_chosen(t, picked);
    }
    if (templates_at != ~0u) {
        // The instance of the templates the parameter chosen deduces: the function named.
        if (r.kind != Overload::Chosen) return by_count;
        QualType chosen_type = decl_type(s, r.decl, r.inst);
        const Type ct = chosen_type != 0 && !is_unresolved(s, chosen_type) ? canonical_type(s, chosen_type) : Type{};
        if (ct.kind != TypeKind::Function || templates_at >= ct.c) return by_count;
        QualType param = canonical(s, s->type_lists.data[ct.b + templates_at]) & ~kQualMask;
        const Type pt = type_of(s, param);
        QualType function = pt.kind == TypeKind::Pointer || pt.kind == TypeKind::MemberPointer ? canonical(s, pt.a) & ~kQualMask : 0;
        u32 picked = 0;
        u32 picked_inst = 0;
        if (function == 0 || !template_function_for(s, args[templates_at].address_set, args[templates_at].address_inst, function, &picked, &picked_inst)) return by_count;
        args[templates_at] = prvalue(param);
        note_callee(s, node_key(t, templates_name), picked, picked_inst);
        judge_chosen(t, picked);
    }
    if (r.kind == Overload::None) {
        t->invalid = true;
        // A program that calls a function by name where no function of that name can take the
        // arguments: an error, but only where it is typed as written (not in a template, not
        // where it is only judged) and sema looked at every candidate. (Not for "(f)(x)": the functions a
        // using-declaration in the block brings in are not among the candidates of a call written so.)
        if (r.why == kWhyNoCandidate && !p->lang_c && callee.kind != NodeKind::Paren && !t->judging && !t->in_template && t->body_inst == 0 && s->unevaluated == 0 &&
            (target->kind == NodeKind::Name || (target->kind == NodeKind::Member && object_or_null != nullptr && object.type != 0)) && set_at == ~0u && templates_at == ~0u && !any_list && !written_dependent) {
            sema_report(s, target->tok, DiagSeverity::Error, DiagCode::NoMatchingFunction);
        }
    }
    if (r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous && !p->lang_c && !t->judging && !t->in_template && t->body_inst == 0 &&
        s->unevaluated == 0 && target->kind == NodeKind::Name && set_at == ~0u && templates_at == ~0u && !any_list && written_less == 0) {
        // (Two functions that are not templates, every argument by a standard conversion, and no
        // rule left out that would decide it: an error.)
        sema_report(s, target->tok, DiagSeverity::Error, DiagCode::AmbiguousCall);
    }
    if (r.kind == Overload::Chosen && (s->options.warnings & kWarnFormat) && !t->judging && !t->in_template && t->body_inst == 0 && s->unevaluated == 0 && target->kind == NodeKind::Name &&
        set_at == ~0u && templates_at == ~0u && !any_list && written_less == 0 && use_count == 0 && argc <= kMaxCallArgs && p->decls.data[r.decl].kind == DeclKind::Function) {
        u32 arg_nodes[kMaxCallArgs] = {};
        for (u32 i = 0; i < argc; ++i) arg_nodes[i] = written_args[i].node;
        check_printf_call(t, r.decl, arg_nodes, args, argc);
    }
    if (r.kind == Overload::Chosen && !p->lang_c && !t->judging && !t->in_template && t->body_inst == 0 && s->unevaluated == 0 &&
        (target->kind == NodeKind::Name || (target->kind == NodeKind::Member && object_or_null != nullptr && object.type != 0)) &&
        set_at == ~0u && templates_at == ~0u && !any_list && written_less == 0 && p->decls.data[r.decl].kind == DeclKind::Function &&
        !(p->decls.data[r.decl].flags & kDeclTemplated) && r.inst == 0) {
        // A call whose best function is declared "= delete": an error, where the call is typed as written.
        // (Not with an argument that is a function or points to one: sema does not rank the conversion that drops "noexcept".)
        bool plain_args = true;
        for (u32 i = 0; i < argc && plain_args; ++i) {
            const Type written_type = args[i].type != 0 ? canonical_type(s, args[i].type) : Type{};
            if (written_type.kind == TypeKind::Function || (written_type.kind == TypeKind::Pointer && canonical_type(s, written_type.a).kind == TypeKind::Function)) plain_args = false;
        }
        const DeclSyntax* dx = plain_args ? syntax_or_null(s, r.decl) : nullptr;
        if (dx != nullptr && (dx->extra & kSyntaxDeleted)) sema_report(s, target->tok, DiagSeverity::Error, DiagCode::DeletedFunction);
    }
    if (r.kind != Overload::Chosen && r.why == kWhyAmbiguous && r.surely_ambiguous && t->judging) {
        // (Where it is judged whether the call is well-formed, a call no candidate is certainly
        // the best for is not: "decltype(CoerceToPointer<T>(std::declval<U>()))".)
        t->invalid = true;
        return unknown();
    }
    if (r.kind == Overload::Chosen && qualified_member && p->decls.data[r.decl].kind == DeclKind::Function && p->decls.data[r.decl].name != kNameConstructor &&
        !is_static_member(s, r.decl)) {
        // "T::query(p)" of a member function that is not static, from where there is no
        // object to call it on: not a call, even unevaluated ([expr.prim.id]/3; asio's
        // static_query, which this makes not valid).
        if (!t->judging && !t->in_template && t->body_inst == 0 && !p->lang_c) sema_report(s, target->tok, DiagSeverity::Error, DiagCode::MemberWithoutObject);
        t->invalid = true;
        return unknown();
    }
    if (r.kind == Overload::Chosen && any_list) {
        u32 list_nodes[kMaxCallArgs] = {};
        for (u32 i = 0; i < listed; ++i) list_nodes[i] = written_args[i].use == 0 ? written_args[i].node : 0;
        if (!lists_make_parameters(t, r, args, list_nodes, listed, depth)) return unknown();
    }
    if (r.kind == Overload::Chosen) judge_chosen(t, r.decl);
    if (r.kind == Overload::Chosen) note_callee(s, node_key(t, node), r.decl, r.inst);
    if (r.kind != Overload::Chosen) s->callees.put(node_key(t, node), (u64{0xFFFFFFFFu} << 32) | r.why);
    return r.kind == Overload::Chosen || r.kind == Overload::AllReturn ? r.value : by_count;
}

// ---- operators ------------------------------------------------------------------------------

// The operand as a value: arrays and functions become pointers, qualifiers go.
QualType decayed(Sema* s, const Expr& e) {
    const Type c = canonical_type(s, e.type);
    if (c.kind == TypeKind::Array) return type_pointer(s, c.a);
    if (c.kind == TypeKind::Function) return type_pointer(s, canonical(s, e.type) & ~kQualMask);
    return canonical(s, e.type) & ~kQualMask;
}

// "_Generic(x, T: a, default: b)": the association chosen, as it is (an lvalue stays one).
// (Apart from type_expr, whose frame every level of an expression keeps.)
Expr generic_expr(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    u32 control = s->p->nodes.data[node].first;
    if (control == 0) return unknown();
    ++s->unevaluated;
    Expr e = type_expr(t, control, depth + 1);
    --s->unevaluated;
    if (e.type == 0 || is_unresolved(s, e.type)) return unknown();
    u32 chosen = generic_association(s, node, decayed(s, e), t->env);
    return chosen != 0 ? type_expr(t, chosen, depth + 1) : unknown();
}

// The built-in unary operator `op` on an operand that is not a class: unknown() if there is
// none for it.
Expr builtin_unary(Sema* s, Tok op, const Expr& e) {
    if (canonical_type(s, e.type).kind == TypeKind::Complex) {
        // A complex number: its negation, itself, or with "~" its conjugate; "!" whether it
        // is zero.
        if (op == Tok::Plus || op == Tok::Minus || op == Tok::Tilde) return prvalue(canonical(s, e.type) & ~kQualMask);
        if (op == Tok::Exclaim) return prvalue(type_builtin(s, Builtin::Bool));
        if (op != Tok::Amp) return unknown();
    }
    if (canonical_type(s, e.type).kind == TypeKind::Vector && (op == Tok::Plus || op == Tok::Minus || op == Tok::Tilde)) {
        // A vector, element by element: the same type. (The complement only of integers.)
        const Type vc = canonical_type(s, e.type);
        const Type element = canonical_type(s, vc.a);
        bool floating = element.kind == TypeKind::Builtin && is_floating(element.builtin);
        if (op == Tok::Tilde && floating) return unknown();
        return prvalue(canonical(s, e.type) & ~kQualMask);
    }
    if (canonical_type(s, e.type).kind == TypeKind::Vector && op == Tok::Exclaim) {
        // A vector's "!": a vector of signed integers as wide as the elements, all ones where the
        // element is zero (as its comparisons give).
        const Type vc = canonical_type(s, e.type);
        u64 size = 0;
        u32 align = 0;
        Why why = Why::None;
        if (!sema_size_align(s, vc.a, &size, &align, &why)) return unknown();
        Builtin element = size == 8 ? Builtin::LongLong : size == 4 ? Builtin::Long : size == 2 ? Builtin::Short : size == 1 ? Builtin::Char : Builtin::None;
        if (element == Builtin::None) return unknown();
        return prvalue(type_vector(s, type_builtin(s, element), static_cast<u32>(vc.b)));
    }
    const Type c = canonical_type(s, e.type);
    switch (op) {
        case Tok::Star: {
            QualType pointer = decayed(s, e);
            const Type pc = canonical_type(s, pointer);
            if (pc.kind != TypeKind::Pointer) return unknown();
            if (canonical_type(s, pc.a).kind == TypeKind::Builtin && canonical_type(s, pc.a).builtin == Builtin::Void) return unknown();
            return lvalue(canonical(s, pc.a));
        }
        case Tok::Amp:
            if (e.category == kPrvalue || e.bit_width != 0) return unknown();
            return prvalue(type_pointer(s, canonical(s, e.type)));
        case Tok::Plus:
            if (c.kind == TypeKind::Pointer || c.kind == TypeKind::Array || c.kind == TypeKind::Function) return prvalue(decayed(s, e));
            [[fallthrough]];
        case Tok::Minus:
        case Tok::Tilde: {
            Builtin b = promoted(s, e);
            if (b == Builtin::None || (op == Tok::Tilde && is_floating(b))) return unknown();
            return prvalue(type_builtin(s, b));
        }
        case Tok::Exclaim:
            if (c.kind == TypeKind::Enum && is_scoped_enum(s, c)) return unknown();
            return prvalue(type_builtin(s, Builtin::Bool));
        case Tok::PlusPlus:
        case Tok::MinusMinus:
            // (C increments an enumeration's variable as its integer type; C++ has no such operator.)
            if ((c.kind == TypeKind::Enum && !s->p->lang_c) || e.category != kLvalue) return unknown();
            if (!is_arithmetic(c) && c.kind != TypeKind::Pointer && c.kind != TypeKind::Enum) return unknown();
            {
                Expr r = lvalue(canonical(s, e.type));
                r.bit_width = e.bit_width;
                return r;
            }
        default: return unknown();
    }
}

// The built-in binary operator `op` on operands that are not classes.
Expr builtin_binary(Sema* s, Tok op, const Expr& a, const Expr& b) {
    const Type ca = canonical_type(s, a.type);
    const Type cb = canonical_type(s, b.type);
    if (ca.kind == TypeKind::Complex || cb.kind == TypeKind::Complex) {
        // C's complex numbers, with each other or with real numbers: in the complex type of
        // the two parts' usual arithmetic conversions.
        Builtin ea = ca.kind == TypeKind::Complex ? canonical_type(s, ca.a).builtin : promoted(s, a);
        Builtin eb = cb.kind == TypeKind::Complex ? canonical_type(s, cb.a).builtin : promoted(s, b);
        Builtin common = common_type(ea, eb);
        if (common == Builtin::None) return unknown();
        switch (op) {
            case Tok::Plus: case Tok::Minus: case Tok::Star: case Tok::Slash: return prvalue(type_complex(s, type_builtin(s, common)));
            case Tok::EqualEqual: case Tok::ExclaimEqual: case Tok::AmpAmp: case Tok::PipePipe: return prvalue(type_builtin(s, Builtin::Bool));
            case Tok::Comma: return b;
            case Tok::Equal: case Tok::PlusEqual: case Tok::MinusEqual: case Tok::StarEqual: case Tok::SlashEqual:
                if (a.category != kLvalue) return unknown();
                return lvalue(canonical(s, a.type));
            default: return unknown();
        }
    }
    bool enum_a = ca.kind == TypeKind::Enum;
    bool enum_b = cb.kind == TypeKind::Enum;
    bool scoped = (enum_a && is_scoped_enum(s, ca)) || (enum_b && is_scoped_enum(s, cb));
    // Two vectors of one type (GNU vector_size, which the SSE headers are written with): the
    // arithmetic and bitwise operators work element by element and give that type.
    // (A vector and a number, "v * 2": the number is made a vector of it, of the vector's type.)
    bool vector_scalar = (ca.kind == TypeKind::Vector && (is_arithmetic(cb) || cb.kind == TypeKind::Enum)) ||
                         (cb.kind == TypeKind::Vector && (is_arithmetic(ca) || ca.kind == TypeKind::Enum));
    if ((ca.kind == TypeKind::Vector && cb.kind == TypeKind::Vector) || vector_scalar) {
        QualType va = canonical(s, ca.kind == TypeKind::Vector ? a.type : b.type) & ~kQualMask;
        QualType vb = canonical(s, cb.kind == TypeKind::Vector ? b.type : a.type) & ~kQualMask;
        const Type vc = ca.kind == TypeKind::Vector ? ca : cb;
        switch (op) {
            case Tok::Plus: case Tok::Minus: case Tok::Star: case Tok::Slash: case Tok::Amp: case Tok::Pipe: case Tok::Caret:
            case Tok::Percent: case Tok::LessLess: case Tok::GreaterGreater:
                return va == vb ? prvalue(va) : unknown();
            case Tok::EqualEqual: case Tok::ExclaimEqual: case Tok::Less: case Tok::Greater: case Tok::LessEqual: case Tok::GreaterEqual:
            case Tok::AmpAmp: case Tok::PipePipe: {
                // A comparison ("&&" and "||" too, over the elements) gives a vector of signed integers as wide as the elements,
                // all ones where it holds: the first of long long, long, int, short and
                // char that is that wide (so "long" for 32 bits here).
                if (va != vb) return unknown();
                u64 size = 0;
                u32 align = 0;
                Why why = Why::None;
                if (!sema_size_align(s, vc.a, &size, &align, &why)) return unknown();
                Builtin element = size == 8 ? Builtin::LongLong : size == 4 ? Builtin::Long : size == 2 ? Builtin::Short : size == 1 ? Builtin::Char : Builtin::None;
                if (element == Builtin::None) return unknown();
                return prvalue(type_vector(s, type_builtin(s, element), static_cast<u32>(vc.b)));
            }
            case Tok::PlusEqual: case Tok::MinusEqual: case Tok::StarEqual: case Tok::SlashEqual: case Tok::AmpEqual: case Tok::PipeEqual:
            case Tok::CaretEqual: case Tok::PercentEqual: case Tok::LessLessEqual: case Tok::GreaterGreaterEqual:
                // "v += w", "v *= 2": the vector assigned.
                if (ca.kind != TypeKind::Vector || a.category != kLvalue || va != vb) return unknown();
                return lvalue(canonical(s, a.type));
            default: break;
        }
    }
    QualType da = decayed(s, a);
    QualType db = decayed(s, b);
    bool pointer_a = canonical_type(s, da).kind == TypeKind::Pointer;
    bool pointer_b = canonical_type(s, db).kind == TypeKind::Pointer;
    switch (op) {
        case Tok::AmpAmp:
        case Tok::PipePipe:
            if (scoped) return unknown();
            return prvalue(type_builtin(s, Builtin::Bool));
        case Tok::Spaceship: {
            // "a <=> b" of two whole numbers of one kind of sign, two bools, two of one enum, or two pointers: a
            // std::strong_ordering, the class the standard library declares. Of numbers one of
            // them floating, a std::partial_ordering.
            bool bools = ca.kind == TypeKind::Builtin && cb.kind == TypeKind::Builtin && ca.builtin == Builtin::Bool && cb.builtin == Builtin::Bool;
            bool numbers = ca.kind == TypeKind::Builtin && cb.kind == TypeKind::Builtin && (builtin_is_integer(ca.builtin) || is_floating(ca.builtin)) &&
                           (builtin_is_integer(cb.builtin) || is_floating(cb.builtin)) && ca.builtin != Builtin::Bool && cb.builtin != Builtin::Bool;
            bool floating = false;
            if (numbers) {
                Builtin common = common_type(promoted(s, a), promoted(s, b));
                if (common == Builtin::None) return unknown();
                floating = is_floating(common);
            } else if (!bools && !(pointer_a && pointer_b) && !(enum_a && enum_b && ca.a == cb.a && ca.d == cb.d)) {
                // (Or two of one enumeration, [expr.spaceship]/8: as its underlying type's.)
                return unknown();
            }
            QualType ordering = std_ordering(s, floating ? str_lit("partial_ordering") : str_lit("strong_ordering"));
            return ordering != 0 ? prvalue(ordering) : unknown();
        }
        case Tok::EqualEqual: case Tok::ExclaimEqual: case Tok::Less: case Tok::Greater: case Tok::LessEqual: case Tok::GreaterEqual: {
            // An enum compared with itself or with a number; pointers; numbers.
            if (enum_a || enum_b) {
                bool same = enum_a && enum_b && ca.a == cb.a && ca.d == cb.d;
                if (!same && scoped) return unknown();
                if (!same && !(enum_a ? is_arithmetic(cb) || enum_b : is_arithmetic(ca))) return unknown();
            } else if (pointer_a || pointer_b) {
                bool null_a = a.is_null || (ca.kind == TypeKind::Builtin && ca.builtin == Builtin::NullPtr);
                bool null_b = b.is_null || (cb.kind == TypeKind::Builtin && cb.builtin == Builtin::NullPtr);
                // (C compares a pointer with any whole number, "integer != pointer", as GNU C has it.)
                if (s->p->lang_c) {
                    null_a = null_a || (ca.kind == TypeKind::Builtin && builtin_is_integer(ca.builtin));
                    null_b = null_b || (cb.kind == TypeKind::Builtin && builtin_is_integer(cb.builtin));
                }
                if (!((pointer_a || null_a) && (pointer_b || null_b))) return unknown();
            } else if (ca.kind == TypeKind::MemberPointer || cb.kind == TypeKind::MemberPointer) {
                if (op != Tok::EqualEqual && op != Tok::ExclaimEqual) return unknown();
            } else if (!(is_arithmetic(ca) && is_arithmetic(cb))) {
                // (nullptr with nullptr, or with a null pointer constant, "nullptr == 0"; not with
                // a bool, "FieldVariant == nullptr" through operator bool.)
                bool np_a = ca.kind == TypeKind::Builtin && ca.builtin == Builtin::NullPtr;
                bool np_b = cb.kind == TypeKind::Builtin && cb.builtin == Builtin::NullPtr;
                bool nulls = ca.kind == TypeKind::Builtin && cb.kind == TypeKind::Builtin && (np_a || np_b) && (np_a || a.is_null) && (np_b || b.is_null);
                if (!nulls) return unknown();
            }
            return prvalue(type_builtin(s, Builtin::Bool));
        }
        case Tok::Plus:
        case Tok::Minus: {
            if (pointer_a && pointer_b) {
                if (op != Tok::Minus) return unknown();
                return prvalue(type_builtin(s, Builtin::LongLong));  // ptrdiff_t
            }
            if (pointer_a || pointer_b) {
                if (pointer_b && op == Tok::Minus) return unknown();
                Builtin other = promoted(s, pointer_a ? b : a);
                if (other == Builtin::None || is_floating(other)) return unknown();
                return prvalue(pointer_a ? da : db);
            }
            Builtin common = common_type(promoted(s, a), promoted(s, b));
            if (common == Builtin::None) return unknown();
            return prvalue(type_builtin(s, common));
        }
        case Tok::Star: case Tok::Slash: case Tok::Percent: case Tok::Amp: case Tok::Pipe: case Tok::Caret: {
            Builtin common = common_type(promoted(s, a), promoted(s, b));
            if (common == Builtin::None) return unknown();
            bool integer_only = op != Tok::Star && op != Tok::Slash;
            if (integer_only && is_floating(common)) return unknown();
            return prvalue(type_builtin(s, common));
        }
        case Tok::LessLess:
        case Tok::GreaterGreater: {
            Builtin left = promoted(s, a);
            Builtin right = promoted(s, b);
            if (left == Builtin::None || right == Builtin::None || is_floating(left) || is_floating(right)) return unknown();
            return prvalue(type_builtin(s, left));
        }
        case Tok::Comma: return b;
        case Tok::Equal: {
            // To a number, an enum or a pointer.
            if (a.category != kLvalue || ca.kind == TypeKind::Array || ca.kind == TypeKind::Function) return unknown();
            Expr r = lvalue(canonical(s, a.type));
            r.bit_width = a.bit_width;
            return r;
        }
        case Tok::PlusEqual: case Tok::MinusEqual: case Tok::StarEqual: case Tok::SlashEqual: case Tok::PercentEqual:
        case Tok::LessLessEqual: case Tok::GreaterGreaterEqual: case Tok::AmpEqual: case Tok::PipeEqual: case Tok::CaretEqual: {
            if (a.category != kLvalue || enum_a || (enum_b && is_scoped_enum(s, cb))) return unknown();
            if (!is_arithmetic(ca) && !(pointer_a && ca.kind == TypeKind::Pointer && (op == Tok::PlusEqual || op == Tok::MinusEqual))) return unknown();
            Expr r = lvalue(canonical(s, a.type));
            r.bit_width = a.bit_width;
            return r;
        }
        default: return unknown();
    }
}

bool same_result(Sema* s, const Expr& a, const Expr& b) {
    return a.type != 0 && b.type != 0 && canonical(s, a.type) == canonical(s, b.type) && a.category == b.category;
}

// The result of operator `op` on operands whose types are known: of the overloaded operator
// function overload resolution chooses, if the operands allow one, else of the built-in
// operator. `name` is the operator function's name; `rewritten`, if not 0, the name of the
// operator C++20 falls back on (operator== for "!=", operator<=> for "<"), whose result is then
// turned into a bool. A postfix "++" has a second operand, the int the language gives it.
// What operator_expr decided for the operator expression being typed: the function it calls,
// or why that is not known. Kept in Sema::callees, as a call's is.
u64 reversed_key(u64 op_key) { return hash_u64(op_key ^ 0x9E3779B97F4A7C15ull); }

void note_operator(Typer* t, u32 fn, u32 inst, u8 why, bool reversed = false) {
    if (t->op_key == 0) return;
    t->s->callees.put(t->op_key, fn != 0 ? (u64{inst} << 32) | fn : (u64{0xFFFFFFFFu} << 32) | why);
    if (fn != 0 && reversed) t->s->callees.put(reversed_key(t->op_key), 1);  // (kept beside it, under a key of its own)
}

// "a != b" by an operator!= that takes some operand only through a constructor, beside an
// operator== that takes each of those as it is: the rewritten one is the better
// ([over.match.oper]/3, its candidates are weighed together). That operator== when it is, or
// none (Overload::None).
static OverloadResult equal_beats_unequal(Sema* s, u32 function, const OverloadResult& unequal, const Expr* operands, u32 count) {
    OverloadResult none = {};
    none.kind = Overload::None;
    if (unequal.kind != Overload::Chosen || unequal.user_operands == 0) return none;
    OverloadResult other = resolve_operator(s, function, kNameOperatorTok + static_cast<u32>(Tok::EqualEqual), operands, count, true);
    if (other.kind == Overload::Chosen && (other.user_operands & ~unequal.user_operands) == 0 && other.user_operands != unequal.user_operands) {
        return other;
    }
    return none;
}

// A binary operator on a class that has no operator function for the operands and no conversion
// to a number or pointer that would let the built-in one take them: an error. Only where sema is
// sure: no template, nothing only judged, no "=" or comma (a class is given those), not in C.
static void report_invalid_operands(Typer* t, Tok op, const Expr* operands, u32 count) {
    Sema* s = t->s;
    if (count != 2 || op == Tok::Equal || op == Tok::Comma || t->op_tok == 0) return;
    if (s->p->lang_c || t->in_template || t->judging || s->unevaluated != 0) return;
    for (u32 i = 0; i < 2; ++i) {
        if (operands[i].type == 0 || is_unresolved(s, operands[i].type)) return;
        const Type c = canonical_type(s, operands[i].type);
        if (c.kind == TypeKind::Record && tag_definition(s, c.a) == 0) return;
    }
    sema_report(s, t->op_tok, DiagSeverity::Error, DiagCode::InvalidOperands);
}

// A binary operator on numbers and pointers that the language gives no meaning, by the kinds of
// the operands alone: "%", a shift, "&", "|" or "^" with a floating or pointer operand; "*" or
// "/" with a pointer; "+" of two pointers or a pointer and a float; "-" of a number and a pointer.
// Not where it is only judged; and only with operands of plain number types and pointers to
// them (not an enumeration, class, nullptr or vector, nor what depends on a template parameter).
static void report_scalar_operands(Typer* t, Tok op, const Expr* operands, u32 count) {
    Sema* s = t->s;
    if (count != 2 || t->op_tok == 0 || t->judging || s->unevaluated != 0) return;
    // kinds: 1 integer, 2 floating, 3 pointer
    u32 kind[2] = {0, 0};
    for (u32 i = 0; i < 2; ++i) {
        if (operands[i].type == 0 || is_unresolved(s, operands[i].type)) return;
        const Type c = canonical_type(s, operands[i].type);
        if (c.kind == TypeKind::Pointer) {
            // (To a number alone: in a template, a pointer to what depends on a parameter is not told.)
            const Type to = canonical_type(s, c.a);
            if (to.kind != TypeKind::Builtin || is_unresolved(s, c.a)) return;
            kind[i] = 3;
        } else if (c.kind == TypeKind::Builtin && builtin_is_integer(c.builtin)) {
            kind[i] = 1;
        } else if (c.kind == TypeKind::Builtin && (c.builtin == Builtin::Float || c.builtin == Builtin::Double || c.builtin == Builtin::LongDouble)) {
            kind[i] = 2;
        } else {
            return;
        }
    }
    bool bad = false;
    switch (op) {
        case Tok::Percent: case Tok::LessLess: case Tok::GreaterGreater: case Tok::Amp: case Tok::Pipe: case Tok::Caret:
        case Tok::PercentEqual: case Tok::LessLessEqual: case Tok::GreaterGreaterEqual: case Tok::AmpEqual: case Tok::PipeEqual: case Tok::CaretEqual:
            bad = kind[0] != 1 || kind[1] != 1;
            break;
        case Tok::Star: case Tok::Slash: case Tok::StarEqual: case Tok::SlashEqual:
            bad = kind[0] == 3 || kind[1] == 3;
            break;
        case Tok::Plus: case Tok::PlusEqual:
            bad = (kind[0] == 3 && kind[1] != 1) || (kind[1] == 3 && kind[0] != 1);
            break;
        case Tok::Minus: case Tok::MinusEqual:
            bad = (kind[1] == 3 && kind[0] != 3) || (kind[0] == 3 && kind[1] == 2);
            break;
        case Tok::EqualEqual: case Tok::ExclaimEqual: case Tok::Less: case Tok::Greater: case Tok::LessEqual: case Tok::GreaterEqual:
            // A pointer with an integer that is not a null pointer constant (C++: an error; C only warns).
            bad = !s->p->lang_c && ((kind[0] == 3 && kind[1] == 1 && !operands[1].is_null) || (kind[1] == 3 && kind[0] == 1 && !operands[0].is_null));
            break;
        default: break;
    }
    if (bad) sema_report(s, t->op_tok, DiagSeverity::Error, DiagCode::InvalidOperands);
}

static bool never_defined_class(Sema* s, QualType type);

Expr operator_expr(Typer* t, Tok op, u32 name, const Expr* operands, u32 count, u32 rewritten) {
    Sema* s = t->s;
    // A comma with an operand of type void, "(f(), Result)": no operator function takes one, so
    // it is the built-in comma.
    if (op == Tok::Comma && count == 2) {
        for (u32 i = 0; i < 2; ++i) {
            const Type c = canonical_type(s, operands[i].type);
            if (c.kind != TypeKind::Builtin || c.builtin != Builtin::Void) continue;
            note_operator(t, 0, 0, kWhyNone);
            return operands[1];
        }
    }
    bool any_class = false;
    bool any_enum = false;
    for (u32 i = 0; i < count; ++i) {
        TypeKind kind = canonical_type(s, operands[i].type).kind;
        any_class = any_class || kind == TypeKind::Record;
        any_enum = any_enum || kind == TypeKind::Enum;
    }
    bool postfix = count == 2 && (op == Tok::PlusPlus || op == Tok::MinusMinus);
    bool to_bool = op == Tok::Exclaim || op == Tok::AmpAmp || op == Tok::PipePipe;
    bool compares = op == Tok::EqualEqual || op == Tok::ExclaimEqual || op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual ||
                    op == Tok::GreaterEqual;
    // The built-in operator: on a class operand through its conversion to a number or pointer.
    Expr plain[2] = {operands[0], count == 2 ? operands[1] : Expr{}};
    int possible = 1;  // 1: the operands are what a built-in operator takes; 0: none could be; -1: not known
    // (Not the object assigned to: the built-in "=" takes a number or pointer there, and a class
    // is no such object whatever it converts to, "R = 1" of a class with operator bool.)
    for (u32 i = 0; i < count; ++i) {
        if (canonical_type(s, operands[i].type).kind != TypeKind::Record) continue;
        if (op == Tok::Equal && i == 0) {
            possible = 0;
            continue;
        }
        if (op == Tok::Comma || (op == Tok::Amp && count == 1)) continue;  // take a class as it is
        int k = class_scalar_conversion(s, operands[i], to_bool, &plain[i]);
        if (k == 0) possible = 0;
        if (k < 0 && possible != 0) possible = -1;
    }
    Expr builtin = unknown();
    if (possible == 1) {
        if (postfix) {
            Expr object = builtin_unary(s, op, plain[0]);
            if (object.type != 0) builtin = prvalue(canonical(s, object.type) & ~kQualMask);
        } else {
            builtin = count == 1 ? builtin_unary(s, op, plain[0]) : builtin_binary(s, op, plain[0], plain[1]);
        }
        if (builtin.type == 0) possible = 0;
    } else if (possible == -1 && (to_bool || compares)) {
        builtin = prvalue(type_builtin(s, Builtin::Bool));  // whichever conversion it is
    }
    if (!any_class && !any_enum && builtin.type == 0 && t->judging && count == 2 && op != Tok::Plus) {
        // (Where it is judged whether the expression is well-formed, a number and a pointer
        // with an operator that takes no such pair, "__s - __i" and "__t == __u" of a long long
        // and a const char* in std::sized_sentinel_for: it is not.)
        const Type c0 = canonical_type(s, operands[0].type);
        const Type c1 = canonical_type(s, operands[1].type);
        auto number = [&](const Type& c, const Expr& x) {
            return c.kind == TypeKind::Builtin && (builtin_is_integer(c.builtin) || c.builtin == Builtin::Float || c.builtin == Builtin::Double ||
                                                   c.builtin == Builtin::LongDouble) &&
                   (x.category != kPrvalue || !compares);  // (not a null pointer constant)
        };
        bool mixed = (c0.kind == TypeKind::Pointer && number(c1, operands[1])) || (c1.kind == TypeKind::Pointer && number(c0, operands[0]));
        bool no_pair = compares || op == Tok::Star || op == Tok::Slash || op == Tok::Percent || op == Tok::Pipe || op == Tok::Caret ||
                       op == Tok::LessLess || op == Tok::GreaterGreater || (op == Tok::Amp && count == 2) ||
                       (op == Tok::Minus && c0.kind != TypeKind::Pointer);
        if (mixed && no_pair) t->invalid = true;
    }
    if (!any_class && !any_enum && t->judging && count == 2 && (op == Tok::Plus || op == Tok::Minus)) {
        // (Judged, a pointer to a class that is never defined: no arithmetic on it, "decltype(p + n)" of a "T*" with T incomplete.)
        for (u32 side = 0; side < 2; ++side) {
            const Type pc = canonical_type(s, operands[side].type);
            const Type nc = canonical_type(s, operands[1 - side].type);
            if (pc.kind != TypeKind::Pointer || nc.kind != TypeKind::Builtin || !builtin_is_integer(nc.builtin) || canonical_type(s, pc.a).kind != TypeKind::Record) continue;
            if (never_defined_class(s, canonical(s, pc.a))) t->invalid = true;
        }
    }
    if (!any_class && !any_enum) {
        report_scalar_operands(t, op, operands, count);
        return builtin;
    }
    s->operator_tok = t->op_tok;
    OverloadResult r = resolve_operator(s, t->function, name, operands, count, op == Tok::EqualEqual || op == Tok::Spaceship);
    // (Unreal's template operator== of UEOps.h for "SharedPtr != nullptr", beside a friend
    // operator!= of another class.)
    if (op == Tok::ExclaimEqual && rewritten != 0) {
        OverloadResult other = equal_beats_unequal(s, t->function, r, operands, count);
        if (other.kind == Overload::Chosen) {
            judge_chosen(t, other.decl);
            note_operator(t, other.decl, other.inst, kWhyNone, other.reversed);
            return prvalue(type_builtin(s, Builtin::Bool));
        }
    }
    if (r.kind == Overload::None && rewritten != 0) {
        OverloadResult other = resolve_operator(s, t->function, rewritten, operands, count, true);
        if (other.kind == Overload::Unknown) {
            note_operator(t, 0, 0, other.why);
            return unknown();
        }
        if (other.kind == Overload::Chosen) judge_chosen(t, other.decl);
        // "a != b" by operator==, or "a == b" by the operator== of b: that function is called.
        if (other.kind == Overload::Chosen) note_operator(t, other.decl, other.inst, kWhyNone, other.reversed);
        if (other.kind == Overload::AllReturn) note_operator(t, 0, 0, kWhyAmbiguous);
        if (other.kind != Overload::None) return prvalue(type_builtin(s, Builtin::Bool));
    }
    if (r.kind == Overload::None && any_class && (op == Tok::EqualEqual || op == Tok::ExclaimEqual)) {
        // A class whose operator<=> is defaulted is given an operator== of its own, defaulted
        // too ([class.compare.default]): "a == b" and "a != b" by that one.
        OverloadResult three = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::Spaceship), operands, count, true);
        if (three.kind == Overload::Unknown) {
            // (Not decided, "auto operator<=>(const S&) const = default;" whose result is not known here.)
            note_operator(t, 0, 0, three.why);
            return unknown();
        }
        const DeclSyntax* tx = three.kind == Overload::Chosen && three.decl != 0 ? syntax_or_null(s, three.decl) : nullptr;
        // (Its operands either way round, "b == a" of a b that converts to a's class.)
        if (tx != nullptr && (tx->extra & kSyntaxDefaulted) && !(tx->extra & kSyntaxDeleted)) {
            judge_chosen(t, three.decl);
            note_operator(t, three.decl, three.inst, kWhyNone, three.reversed);
            return prvalue(type_builtin(s, Builtin::Bool));
        }
    }
    // With no class operand, where no candidate takes any operand exactly or by a promotion, the
    // built-in operator beats them all ("e == kNoMatching" of an unscoped enum, beside
    // operator==(const bool_t&, bool) and its kin, each through a constructor).
    if (!any_class && possible == 1 && r.kind != Overload::None && r.kind != Overload::Chosen && r.all_far) return builtin;
    // (Nor where the built-in operator takes each operand exactly, two of one enumeration
    // compared, and each candidate needs a constructor for one of them: "Type != EValueType::Struct"
    // beside operator!=(const FType&, const EValueType&) and its mirror.)
    if (!any_class && possible == 1 && compares && count == 2 && r.kind != Overload::None && r.kind != Overload::Chosen && r.each_user &&
        (canonical(s, operands[0].type) & ~kQualMask) == (canonical(s, operands[1].type) & ~kQualMask)) {
        return builtin;
    }
    switch (r.kind) {
        case Overload::None:
            // No operator function, and no built-in operator takes the operands either.
            if (possible == 0) {
                t->invalid = true;
                report_invalid_operands(t, op, operands, count);
            }
            // (For a comma, said: the built-in one is meant, which is not otherwise told from
            // one that was never looked for.)
            if (op == Tok::Comma) note_operator(t, 0, 0, kWhyNone);
            return builtin;
        case Overload::Chosen:
            // With no class operand, the built-in operator takes each exactly or by a
            // promotion: better than a function that takes none so ("8 * E" with an operator*
            // of a float and a class made from E).
            if (!any_class && possible == 1 && r.far) return builtin;
            // "a != b" by an operator!= that needs a conversion for an operand, beside an
            // operator== that takes both exactly: that one, rewritten, is the better
            // (nlohmann::json's "j != 0" by its "template <class S> operator==(S) const" beside
            // its operator!=(const basic_json&)). So too "a < b" by an operator< of a base,
            // beside the class's own operator<=> ("_Signed128 < _Signed128" in MSVC's STL, and
            // "_Signed128 > 0", the 0 made a _Signed128 for either): the rewritten one takes no
            // operand worse and some better.
            if (rewritten != 0 && r.worst > 1) {
                OverloadResult other = resolve_operator(s, t->function, rewritten, operands, count, true);
                bool better = false;
                bool worse = false;
                for (u32 i = 0; i < count && i < 4; ++i) {
                    u32 mine = (other.levels >> (2 * i)) & 3u;
                    u32 theirs = (r.levels >> (2 * i)) & 3u;
                    better = better || mine < theirs;
                    worse = worse || mine > theirs;
                }
                if (other.kind == Overload::Chosen && better && !worse) {
                    judge_chosen(t, other.decl);
                    want_body(s, other.decl, other.inst);
                    note_operator(t, other.decl, other.inst, kWhyNone, other.reversed);
                    return prvalue(type_builtin(s, Builtin::Bool));
                }
            }
            judge_chosen(t, r.decl);
            if (!t->judging && !t->in_template && t->body_inst == 0 && s->unevaluated == 0 && !s->p->lang_c && r.inst == 0 && !r.reversed && r.worst == 1 &&
                s->p->decls.data[r.decl].kind == DeclKind::Function && !(s->p->decls.data[r.decl].flags & kDeclTemplated)) {
                const DeclSyntax* dx = syntax_or_null(s, r.decl);
                if (dx != nullptr && (dx->extra & kSyntaxDeleted)) t->deleted_operator = true;
            }
            // Against the built-in operator: a function that takes the operands exactly wins,
            // and so does one that needs no constructor or conversion function where the
            // built-in operator would need one for a class operand.
            if (possible == 0 || r.worst == 1 || (any_class && r.worst < 3)) {
                want_body(s, r.decl, r.inst);
                note_operator(t, r.decl, r.inst, kWhyNone, r.reversed);
                return r.value;
            }
            // Each operand not of a class made into the function's parameter by a constructor,
            // and each of a class through a conversion function either way: the built-in
            // operator, which takes the one exactly or by a standard conversion, is the better
            // ("quat_get_x(q) * y" beside operator*(float, const FTimespan&)).
            if (possible == 1) {
                bool builtin_better = false;
                bool function_better = false;
                for (u32 i = 0; i < count; ++i) {
                    bool user = (r.user_operands >> i) & 1u;
                    if (canonical_type(s, operands[i].type).kind == TypeKind::Record) {
                        if (!user) function_better = true;
                    } else if (user) {
                        builtin_better = true;
                    } else {
                        function_better = true;  // (both standard: not told here)
                    }
                }
                if (builtin_better && !function_better) return builtin;
                // (And one that takes an operand of a class exactly, where the built-in operator
                // would need a conversion function for it, and takes each other as well as the
                // built-in operator would: the function, "Ptr == Other" of two TComPtr by the
                // member operator==(T*), the other converted by its operator T*() for both.)
                if (function_better && !builtin_better) {
                    bool exact_class = false;
                    for (u32 i = 0; i < count; ++i) {
                        if (canonical_type(s, operands[i].type).kind == TypeKind::Record && !((r.user_operands >> i) & 1u)) exact_class = true;
                    }
                    bool others_classes = true;
                    for (u32 i = 0; i < count; ++i) {
                        if (canonical_type(s, operands[i].type).kind != TypeKind::Record) others_classes = false;
                    }
                    if (exact_class && others_classes) {
                        want_body(s, r.decl, r.inst);
                        note_operator(t, r.decl, r.inst, kWhyNone, r.reversed);
                        return r.value;
                    }
                }
            }
            // Numbers and enums only, each taken by a standard conversion: ranked operand by
            // operand against the built-in operator, which takes each as it promotes
            // ("short_e == bad_short_e" by operator==(short, bad_short_e): an enum of a fixed
            // underlying type promoted to that type is better than to int, [over.ics.rank]/4.2).
            if (!any_class && possible == 1 && r.user_operands == 0 && count == 2) {
                int better = operator_against_builtin(s, r, operands);
                if (better > 0) {
                    want_body(s, r.decl, r.inst);
                    note_operator(t, r.decl, r.inst, kWhyNone, r.reversed);
                    return r.value;
                }
                if (better < 0) return builtin;
            }
            note_operator(t, 0, 0, kWhyConversion);  // the function or the built-in operator: not decided
            return same_result(s, r.value, builtin) ? r.value : unknown();
        case Overload::AllReturn:
            note_operator(t, 0, 0, kWhyAmbiguous);
            // (Being judged, not well-formed however alike the results: see below.)
            if (r.why == kWhyAmbiguous && r.surely_ambiguous && t->judging) {
                t->invalid = true;
                return unknown();
            }
            if (possible == 0) return r.value;
            return same_result(s, r.value, builtin) ? r.value : unknown();
        default:
            note_operator(t, 0, 0, r.why);
            // (Where it is judged whether the expression is well-formed, an operator no
            // candidate is certainly the best for is not: abseil's "Detect<T>(int)", whose
            // "std::declval<std::ostream&>() << std::declval<const T&>()" meets both
            // basic_ostream's member and its own namespace's operator<< for a number.)
            if (r.why == kWhyAmbiguous && r.surely_ambiguous && t->judging) t->invalid = true;
            return unknown();
    }
}

// Whether `e`, being judged, is a const object that is no class: no assignment, "++" or "--"
// takes it ("a = b" of an "int* const& a" in std::assignable_from, of a sentinel_for's
// semiregular), so the expression is ill-formed.
static bool modifies_const_scalar(Typer* t, const Expr& e) {
    if (!t->judging || !(qt_quals(canonical(t->s, e.type)) & kQualConst)) return false;
    const TypeKind k = canonical_type(t->s, e.type).kind;
    return k == TypeKind::Builtin || k == TypeKind::Pointer || k == TypeKind::Enum || k == TypeKind::MemberPointer;
}

// "--b" and "b--" of a bool (C++): an error, though incrementing one only was.
static void report_bool_decrement(Typer* t, const Node& n, const Expr& operand) {
    Sema* s = t->s;
    if (s->p->lang_c || t->in_template || t->judging || t->body_inst != 0 || s->unevaluated != 0 || operand.type == 0 || is_unresolved(s, operand.type)) return;
    const Type c = canonical_type(s, operand.type);
    if (c.kind == TypeKind::Builtin && c.builtin == Builtin::Bool) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::DecrementOfBool);
}

// "~" of a floating-point number or a pointer, and "-" of a pointer: errors (clang's "invalid argument type to unary expression").
static void report_invalid_unary_operand(Typer* t, const Node& n, Tok op, const Expr& operand) {
    Sema* s = t->s;
    if ((op != Tok::Tilde && op != Tok::Minus) || t->judging || s->unevaluated != 0 || operand.type == 0) return;
    const Type c = canonical_type(s, operand.type);
    if (c.kind != TypeKind::Pointer && is_unresolved(s, operand.type)) return;
    bool floating = c.kind == TypeKind::Builtin && (c.builtin == Builtin::Float || c.builtin == Builtin::Double || c.builtin == Builtin::LongDouble);
    if (c.kind == TypeKind::Pointer || (floating && op == Tok::Tilde)) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::InvalidOperands);
}

Expr unary_expr(Typer* t, const Node& n, u32 depth) {
    Sema* s = t->s;
    Tok op = static_cast<Tok>(n.op);
    // GNU's "&&label": the label's address, a void*.
    if (op == Tok::AmpAmp) return prvalue(type_pointer(s, type_builtin(s, Builtin::Void)));
    if (op == Tok::Amp) {
        // "&X::member" of a member that is not static is a pointer to member.
        const Parser* p = s->p;
        const Node operand = p->nodes.data[n.first];
        u32 decl = 0;
        u32 inst = 0;
        if (operand.kind == NodeKind::Name && operand.ref == 0 && operand.extra != 0 && operand.tok >= operand.extra + 2 && tok_is(s, operand.tok - 1, Tok::ColonColon) &&
            operator_name_at(s, operand.tok) == kNameOperatorCall) {
            // "&T::operator()" of a lambda's closure ("decltype(&T::operator())" in traits of
            // what a lambda takes): a pointer to its call operator, const unless it is mutable.
            QualType qualifier = 0;
            bool is_namespace = false;
            Why why = Why::None;
            if (read_qualifier(s, operand.extra, operand.tok - 1, t->env, &qualifier, &is_namespace, &why) && !is_namespace && qualifier != 0 &&
                !is_unresolved(s, qualifier) && canonical_type(s, qualifier).kind == TypeKind::Closure) {
                const Type qc = canonical_type(s, qualifier);
                Expr none[kMaxCallArgs] = {};
                QualType function = body_closure_function(t, qualifier, none, p->nodes.data[qc.a].op);
                const Type ft = canonical_type(s, function);
                if (function == 0 || ft.kind != TypeKind::Function) return unknown();
                const QualType* params = &s->type_lists.data[ft.b];
                QualType copied[kMaxCallArgs] = {};
                for (u32 i = 0; i < ft.c && i < kMaxCallArgs; ++i) copied[i] = params[i];
                QualType member = type_function(s, ft.a, copied, ft.c, static_cast<u16>(ft.flags | (lambda_is_mutable(s, qc.a) ? 0 : kTypeConst)));
                return prvalue(type_member_pointer(s, member, canonical(s, qualifier) & ~kQualMask));
            }
        }
        if (operand.kind == NodeKind::Name && operand.extra != 0 && operand.extra != operand.tok && resolve_name(t, operand, &decl, &inst)) {
            // (A member a using-declaration names, "&FProxy::GetPickerMenu" of "using
            // FPicker::GetPickerMenu;": a pointer to the base's member, [namespace.udecl]/1.)
            through_using(s, &decl, &inst);
            if (!using_member_function(s, &decl, &inst)) return unknown();
            const Decl& d = p->decls.data[decl];
            // (Of a member function template, "&C::f<A>": its specialization the name chooses.
            // The name may be found as a function that is not a template beside it,
            // "&C::GetSolverTime<P>" beside "float GetSolverTime()": the template's.)
            u32 pattern = d.kind == DeclKind::FunctionTemplate ? d.target : 0;
            if (d.kind == DeclKind::Function && tok_is(s, operand.tok + 1, Tok::Less) && skip_template_args(s, operand.tok + 1) != 0) {
                const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
                for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && pattern == 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
                    if (p->decls.data[x].scope == d.scope && p->decls.data[x].kind == DeclKind::FunctionTemplate) pattern = p->decls.data[x].target;
                }
                if (pattern == 0) return unknown();
            }
            bool from_template = pattern != 0;
            const DeclSyntax* sx = syntax_or_null(s, from_template ? pattern : decl);
            bool is_static = (d.kind == DeclKind::Function || from_template) && sx != nullptr && (sx->extra & kSyntaxStatic) != 0;
            bool member = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::Class;
            if (member && !is_static && (d.kind == DeclKind::Field || d.kind == DeclKind::Function || from_template)) {
                // (In a template's instance, the class is that instance's: "&STableRow::GetBorder"
                // in STableRow<T>. Of a data member of an unnamed union or struct, "&FParticleOrder::Z"
                // of "union { float Z; uint32 C; };", the named class around it.)
                u32 parent = d.parent;
                for (u32 hops = 0; d.kind == DeclKind::Field && parent != 0 && p->decls.data[parent].kind == DeclKind::Class && p->decls.data[parent].name == 0 && hops < 8; ++hops) {
                    parent = p->decls.data[parent].parent;
                }
                if (parent == 0 || p->decls.data[parent].kind != DeclKind::Class || p->decls.data[parent].name == 0 || is_explicit_specialization(s, parent)) return unknown();
                Expr member_type = from_template ? type_expr(t, n.first, depth + 1) : decl_expr(t, decl, inst, depth);
                if (from_template && member_type.type == 0) {
                    // (Of several member function templates, the one the call it is given to
                    // chose, "BindUObject(this, &C::F<P...>)".)
                    const u64* chosen = s->callees.find(node_key(t, n.first));
                    if (chosen != nullptr && (*chosen >> 32) < 0xFFFFFFF0u) member_type = lvalue(expr_decl_type(s, static_cast<u32>(*chosen), static_cast<u32>(*chosen >> 32)));
                }
                if (from_template && (member_type.type == 0 || canonical_type(s, member_type.type).kind != TypeKind::Function)) return unknown();
                if (d.kind == DeclKind::Field) {
                    QualType declared = expr_decl_type(s, decl, inst);
                    if (declared == 0 || is_unresolved(s, declared)) return unknown();
                    TypeKind kind = canonical_type(s, declared).kind;
                    if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return unknown();
                    member_type = lvalue(canonical(s, declared));
                }
                if (member_type.type == 0 || is_unresolved(s, member_type.type)) return unknown();
                // (The class written in a class template's own body, "&STableRow::GetBorder", is
                // the instance being typed: the one "this" points to.)
                u32 class_inst = inst;
                u32 class_key = tag_key(s, parent);
                if (class_inst == 0 && (p->decls.data[parent].flags & kDeclTemplated)) {
                    if (t->cls_inst == 0 || t->cls != parent) return unknown();
                    class_inst = t->cls_inst;
                }
                // (That instance's class is named as "this" names it: by the template's first
                // declaration, which a declaration before the definition may be.)
                if (class_inst != 0 && class_inst == t->cls_inst && t->cls == parent) class_key = tag_key(s, t->cls);
                // (So is a class template's instance named from outside it: "&STableRow<T>::IsSelected",
                // where the template is declared before its definition.)
                u32 class_tmpl = class_inst != 0 ? s->insts.data[class_inst].tmpl : 0;
                if (class_tmpl != 0 && p->decls.data[class_tmpl].kind == DeclKind::ClassTemplate && p->decls.data[class_tmpl].name == p->decls.data[parent].name &&
                    p->decls.data[class_tmpl].scope == p->decls.data[parent].scope) {
                    u32 first = p->decls.data[template_key(s, class_tmpl)].target;
                    if (first != 0) class_key = first;
                }
                // (Not of a class nested in it, "&In::Priority" in Q<T>, which shares its instance.)
                if (class_inst != 0 && class_inst == t->cls_inst && t->cls != 0 && tag_key(s, t->cls) == tag_key(s, parent) && t->this_type != 0) {
                    return prvalue(type_member_pointer(s, member_type.type, canonical(s, t->this_type) & ~kQualMask));
                }
                return prvalue(type_member_pointer(s, member_type.type, type_record(s, class_key, class_inst)));
            }
        }
    }
    Expr e = type_expr(t, n.first, depth + 1);
    if (e.type == 0 && (op == Tok::Tilde || op == Tok::Minus)) {
        // (A name of a parameter or variable declared as a pointer to what depends on a template parameter: "~pt" for "T* pt".)
        const Node& operand = s->p->nodes.data[n.first];
        if (operand.kind == NodeKind::Name && operand.ref != 0 && (s->p->decls.data[operand.ref].kind == DeclKind::Param || s->p->decls.data[operand.ref].kind == DeclKind::Var)) {
            // (Its declarator is "*" then the name: the type is unresolved, so no more of it is known.)
            const u32 name_tok = s->p->decls.data[operand.ref].tok;
            if (name_tok > 0 && tok_is(s, name_tok - 1, Tok::Star) && decl_is_dependent(s, operand.ref)) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::InvalidOperands);
        }
    }
    if (e.type == 0) return unknown();
    if (op == Tok::MinusMinus) report_bool_decrement(t, n, e);
    report_invalid_unary_operand(t, n, op, e);
    if ((op == Tok::PlusPlus || op == Tok::MinusMinus) && modifies_const_scalar(t, e)) {
        t->invalid = true;
        return unknown();
    }
    if ((op == Tok::Plus || op == Tok::Star) && canonical_type(s, e.type).kind == TypeKind::Closure) {
        // "+lambda": a lambda that captures nothing converts to a pointer to its function
        // (UE's TFuncPtrTypeIfPossible asks); one that captures, or may, does not. "*lambda" is
        // that function, the pointer indirected.
        const Type c = canonical_type(s, e.type);
        const Parser* p = s->p;
        u32 open = p->nodes.data[c.a].tok;
        if (!tok_is(s, open + 1, Tok::RSquare)) {
            if (t->judging) t->invalid = true;
            return unknown();
        }
        // One that is a template, with "auto" parameters or "[]<class T>", converts only to a
        // pointer whose type picks the function: "+" gives none, so it is not valid ("+" of the
        // template's conversion deduces nothing).
        const Node ln = p->nodes.data[c.a];
        int generic = lambda_generic(s, c.a, c.d);
        if (generic == -1) return unknown();
        if (generic == 1) {
            if (t->judging) t->invalid = true;
            return unknown();
        }
        Expr none[kMaxCallArgs] = {};
        QualType function = body_closure_function(t, e.type, none, ln.op);
        if (function == 0) return unknown();
        if (op == Tok::Star) return lvalue(function);
        return prvalue(type_pointer(s, function));
    }
    t->deleted_operator = false;
    Expr made = operator_expr(t, op, kNameOperatorTok + static_cast<u32>(op), &e, 1, 0);
    if (t->deleted_operator) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::DeletedFunction);
    t->deleted_operator = false;
    return made;
}

Expr binary_expr(Typer* t, const Node& n, u32 depth) {
    Sema* s = t->s;
    Tok op = static_cast<Tok>(n.op);
    u32 right_node = s->p->nodes.data[n.first].next;
    Expr operands[2] = {type_expr(t, n.first, depth + 1), type_expr(t, right_node, depth + 1)};
    if (operands[0].type != 0 && operands[1].type == 0 && op != Tok::ArrowStar && op != Tok::PeriodStar && canonical_type(s, operands[0].type).kind == TypeKind::Record) {
        // "os << std::endl": function templates named with no arguments, which have no type of
        // their own; the parameter of the operator function they are given to deduces one.
        u32 named = right_node;
        while (named != 0 && s->p->nodes.data[named].kind == NodeKind::Paren) named = s->p->nodes.data[named].first;
        u32 tmpl = 0;
        u32 tmpl_inst = 0;
        if (named != 0 && s->p->nodes.data[named].kind == NodeKind::Name && !tok_is(s, s->p->nodes.data[named].tok + 1, Tok::Less) &&
            resolve_name(t, s->p->nodes.data[named], &tmpl, &tmpl_inst)) {
            // ("using std::endl;": what the declaration names.)
            for (u32 steps = 0; steps < 4 && s->p->decls.data[tmpl].kind == DeclKind::UsingDecl && s->p->decls.data[tmpl].target != 0; ++steps) tmpl = s->p->decls.data[tmpl].target;
        }
        // ("endl" with a plain function of that name beside it: the template is what a stream's operator takes.)
        for (u32 x = tmpl, steps = 0; x != 0 && steps < 64 && s->p->decls.data[tmpl].kind == DeclKind::Function; x = s->p->decls.data[x].prev_named, ++steps) {
            if (s->p->decls.data[x].kind == DeclKind::FunctionTemplate && s->p->decls.data[x].scope == s->p->decls.data[tmpl].scope) {
                // (Unless the plain function takes the stream the operator is given, "Inform &endl(Inform &)": it is what
                // the operator takes, which this does not choose.)
                QualType plain = expr_decl_type(s, tmpl, tmpl_inst);
                const Type pt = plain != 0 && !is_unresolved(s, plain) ? canonical_type(s, plain) : Type{};
                QualType first = pt.kind == TypeKind::Function && pt.c != 0 ? canonical(s, s->type_lists.data[pt.b]) : 0;
                const Type ft = first != 0 && !is_unresolved(s, first) ? canonical_type(s, first) : Type{};
                QualType stream = ft.kind == TypeKind::LValueRef ? canonical(s, ft.a) & ~kQualMask : 0;
                if (stream != 0 && stream == (canonical(s, operands[0].type) & ~kQualMask)) {
                    operands[1] = prvalue(type_pointer(s, canonical(s, plain) & ~kQualMask));
                    tmpl = 0;
                    break;
                }
                tmpl = x;
                break;
            }
        }
        if (tmpl != 0 && operands[1].type == 0 && s->p->decls.data[tmpl].kind == DeclKind::FunctionTemplate) {
            operands[1] = prvalue(type_builtin(s, Builtin::NullPtr));
            operands[1].address_set = tmpl;
            operands[1].address_inst = tmpl_inst;
        }
    }
    if (operands[0].type == 0 || operands[1].type == 0) return unknown();
    // "b->*b" where operator->* takes the two operands is an ordinary operator call, not
    // the built-in member selection below, which needs a pointer to member on the right.
    bool user_member_op = false;
    if (op == Tok::ArrowStar && canonical_type(s, operands[1].type).kind != TypeKind::MemberPointer) {
        TypeKind k0 = canonical_type(s, operands[0].type).kind;
        TypeKind k1 = canonical_type(s, operands[1].type).kind;
        user_member_op = k0 == TypeKind::Record || k1 == TypeKind::Record;
    }
    if ((op == Tok::ArrowStar || op == Tok::PeriodStar) && !user_member_op) {
        // "p->*m" and "o.*m": the member m points to, of the object. A member function so
        // named can only be called, and is typed as the function it is.
        const Type mc = canonical_type(s, operands[1].type);
        Type oc = canonical_type(s, operands[0].type);
        if (mc.kind != TypeKind::MemberPointer) return unknown();
        u32 object_quals = qt_quals(canonical(s, operands[0].type));
        if (op == Tok::ArrowStar && oc.kind == TypeKind::Record) {
            // An object of a class that converts to a pointer, "TNotNull<T*>": the built-in ->*
            // of what it converts to, where the class declares no operator->* of its own.
            u32 own = 0;
            u32 own_inst = 0;
            Why own_why = Why::None;
            if (lookup_in_class(s, oc.a, oc.d, kNameOperatorTok + static_cast<u32>(Tok::ArrowStar), &own, &own_inst, &own_why, 0) != Found::No) return unknown();
            u32 inst = 0;
            u32 fn = class_pointer_function(s, canonical(s, operands[0].type), &inst);
            QualType pointer = fn != 0 ? conversion_target(s, fn, inst) : 0;
            if (pointer == 0 || is_unresolved(s, pointer)) return unknown();
            if (canonical_type(s, pointer).kind == TypeKind::LValueRef || canonical_type(s, pointer).kind == TypeKind::RValueRef) pointer = canonical_type(s, pointer).a;
            oc = canonical_type(s, pointer);
        }
        if (op == Tok::ArrowStar) {
            if (oc.kind != TypeKind::Pointer) return unknown();  // (a class's own operator->* is not followed)
            object_quals = qt_quals(canonical(s, oc.a));
            oc = canonical_type(s, oc.a);
        }
        if (oc.kind != TypeKind::Record && oc.kind != TypeKind::Closure) return unknown();
        QualType member = canonical(s, mc.a);
        if (type_of(s, member).kind == TypeKind::Function) {
            if (t->called_member != n.first) {
                t->invalid = true;
                return unknown();
            }
            return lvalue(member & ~kQualMask);
        }
        Expr e = lvalue(member | (object_quals & (kQualConst | kQualVolatile)));
        if (op == Tok::PeriodStar && operands[0].category != kLvalue) e.category = kXvalue;
        return e;
    }
    // What C++20 rewrites the operator to if no function of its own name takes the operands.
    u32 rewritten = 0;
    if (op == Tok::ExclaimEqual) rewritten = kNameOperatorTok + static_cast<u32>(Tok::EqualEqual);
    if (op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual || op == Tok::GreaterEqual) {
        rewritten = kNameOperatorTok + static_cast<u32>(Tok::Spaceship);
    }
    t->deleted_operator = false;
    Expr made = operator_expr(t, op, kNameOperatorTok + static_cast<u32>(op), operands, 2, rewritten);
    if (t->deleted_operator) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::DeletedFunction);
    t->deleted_operator = false;
    return made;
}

// "a = b" for a class: operator= is always a member. The one the class is given without
// declaring any returns a reference to the class, and so does nearly every one that is
// declared: if all of the class's own do, that is the answer whichever is chosen.
static bool class_uses_base_assignment(Sema* s, QualType self);

Expr class_assignment(Sema* s, const Expr& a, const Expr& b) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, a.type);
    QualType self = canonical(s, a.type) & ~kQualMask;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return unknown();
    u32 scope = p->decls.data[def].own_scope;
    const u32* found = scope != 0 ? p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal))) : nullptr;
    u32 steps = 0;
    bool deleted_beside_using = false;
    for (u32 x = found != nullptr ? *found : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        // ("using Base::operator=;": a base's, which an object of the class itself does not
        // choose over the class's own copy or move.)
        if (d.kind == DeclKind::UsingDecl && b.type != 0 && (canonical(s, b.type) & ~kQualMask) == self) continue;
        if (++steps > 64 || d.kind != DeclKind::Function) return unknown();
        QualType type = expr_decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) return unknown();
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function) return unknown();
        const Type result = canonical_type(s, ft.a);
        if (result.kind != TypeKind::LValueRef || canonical(s, result.a) != self) return unknown();
        // (A deleted one beside "using Base::operator=;": not the one that is called, the base's
        // is, and returns the base: "Leopard& operator=(Leopard&) && = delete;" for an lvalue.)
        const DeclSyntax* dx = syntax_or_null(s, x);
        if (dx != nullptr && (dx->extra & kSyntaxDeleted) && class_uses_base_assignment(s, self)) deleted_beside_using = true;
    }
    if (deleted_beside_using) {
        // The base the class brings its assignment in from, where it has but one, and gives it
        // implicit ones: what its assignment returns is that base.
        const BaseSpec* bases = nullptr;
        u32 count = 0;
        if (!class_bases(s, def, env, &bases, &count, &why) || count != 1) return unknown();
        QualType base = canonical(s, type_record(s, bases[0].decl, bases[0].inst)) & ~kQualMask;
        bool declares = true;
        bool can_move = false;
        bool templates = false;
        if (!assignment_members(s, base, &declares, &can_move, &templates) || declares || templates) return unknown();
        return lvalue(base);
    }
    return lvalue(self);
}

// Whether class `def` declares a constructor.
static bool declares_constructor(Sema* s, u32 def) {
    u32 scope = s->p->decls.data[def].own_scope;
    return scope == 0 || s->p->names.find((u64{scope} << 32) | kNameConstructor) != nullptr;
}

}  // namespace

// At "operator": the operator function's name (see operator_name_at), for the code generator.
u32 operator_function_name(Sema* s, u32 tok) {
    return operator_name_at(s, tok);
}


bool assignment_members(Sema* s, QualType self, bool* declares, bool* can_move, bool* templates) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, self);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    u32 scope = p->decls.data[def].own_scope;
    if (scope == 0) return false;
    const u32* assigns = p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal)));
    *declares = false;
    *templates = false;
    for (u32 x = assigns != nullptr ? *assigns : 0; x != 0; x = p->decls.data[x].prev_named) {
        if (p->decls.data[x].scope != scope) continue;
        bool takes_itself = true;
        if (p->decls.data[x].kind == DeclKind::FunctionTemplate || p->decls.data[x].kind == DeclKind::UsingDecl || (p->decls.data[x].flags & kDeclTemplated)) {
            // (A base's, "using Base::operator=;", takes the base: beside the class's own.)
            takes_itself = false;
        } else if (p->decls.data[x].kind == DeclKind::Function) {
            QualType assign_type = expr_decl_type(s, x, env);
            const Type at = assign_type != 0 && !is_unresolved(s, assign_type) ? canonical_type(s, assign_type) : Type{};
            if (at.kind == TypeKind::Function && at.c == 1) {
                QualType taken = canonical(s, s->type_lists.data[at.b]);
                const Type tc = type_of(s, taken);
                if (tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef) taken = canonical(s, tc.a);
                takes_itself = (taken & ~kQualMask) == (canonical(s, self) & ~kQualMask);
            }
        }
        if (takes_itself) {
            *declares = true;
        } else {
            *templates = true;
        }
    }
    *can_move = p->names.find((u64{scope} << 32) | kNameDestructor) == nullptr;
    const u32* constructors = p->names.find((u64{scope} << 32) | kNameConstructor);
    u32 steps = 0;
    for (u32 x = constructors != nullptr ? *constructors : 0; x != 0 && *can_move; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind != DeclKind::Function) continue;
        if (++steps > 256) return false;
        QualType type = expr_decl_type(s, x, env);
        if (type == 0 || is_unresolved(s, type)) return false;
        const Type ft = canonical_type(s, type);
        if (ft.kind != TypeKind::Function || ft.c == 0) continue;
        const Type first = canonical_type(s, s->type_lists.data[ft.b]);
        // A copy or a move constructor: its first parameter is a reference to the class.
        if ((first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) && (canonical(s, first.a) & ~kQualMask) == (canonical(s, self) & ~kQualMask)) {
            *can_move = false;
        }
    }
    return true;
}

namespace {

// Whether every operator= class `self` declares that is no template takes the class itself (by
// reference or by value), and it declares one.
static bool only_self_assignments(Sema* s, QualType self) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, self);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    u32 scope = p->decls.data[def].own_scope;
    const u32* assigns = scope != 0 ? p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal))) : nullptr;
    bool any = false;
    for (u32 x = assigns != nullptr ? *assigns : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope || d.kind == DeclKind::FunctionTemplate || (d.flags & kDeclTemplated)) continue;
        if (++steps > 64 || d.kind != DeclKind::Function) return false;
        QualType assign_type = expr_decl_type(s, x, env);
        if (assign_type == 0 || is_unresolved(s, assign_type)) return false;
        const Type at = canonical_type(s, assign_type);
        if (at.kind != TypeKind::Function || at.c != 1) return false;
        QualType taken = canonical(s, s->type_lists.data[at.b]);
        const Type tc = type_of(s, taken);
        if (tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef) taken = canonical(s, tc.a);
        if ((taken & ~kQualMask) != (canonical(s, self) & ~kQualMask)) return false;
        any = true;
    }
    return any;
}

// Whether class `self` brings a base's operator= into itself, "using Base::operator=;".
static bool class_uses_base_assignment(Sema* s, QualType self) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, self);
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || !class_pattern(s, c.a, c.d, &def, &env, &why)) return false;
    u32 scope = p->decls.data[def].own_scope;
    const u32* assigns = scope != 0 ? p->names.find((u64{scope} << 32) | (kNameOperatorTok + static_cast<u32>(Tok::Equal))) : nullptr;
    for (u32 x = assigns != nullptr ? *assigns : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
        if (p->decls.data[x].scope == scope && p->decls.data[x].kind == DeclKind::UsingDecl) return true;
    }
    return false;
}

// A value of a number, an enumeration or a pointer type that is made from the expression
// `value_node` ("T x = e;", "T x(e);", "x = e;") when that has a type of its own that can
// certainly not be converted to it: an error. Only where sema is sure: not in a template, not
// where it is only judged, and in C only a pointer made a number or a number made a pointer
// where the number is a float, or a struct made a scalar (the rest is a warning there).
void report_invalid_conversion(Sema* s, Typer* t, QualType type, u32 value_node, bool direct = false, bool returned = false) {
    const Parser* p = s->p;
    if (value_node == 0 || t->in_template || t->judging || s->unevaluated != 0) return;
    if (p->nodes.data[value_node].kind == NodeKind::InitList) return;
    const Type to = canonical_type(s, type);
    bool to_pointer = to.kind == TypeKind::Pointer;
    bool to_number = to.kind == TypeKind::Builtin && to.builtin != Builtin::Void;
    if (!to_pointer && !to_number) return;
    Expr value = type_expr(t, value_node, 0);
    if (value.type == 0 || is_unresolved(s, value.type) || value.is_list) return;
    const Type from = canonical_type(s, value.type);
    // "bool b = nullptr;" is no conversion a copy-initialization has ([conv.bool]: direct-initialization only).
    if (value.is_null && !(to_number && to.builtin == Builtin::Bool && from.kind == TypeKind::Builtin && from.builtin == Builtin::NullPtr && !direct && !p->lang_c)) return;
    // ("int j(a);" may use an explicit conversion function of a class, which "=" may not.)
    if (direct && from.kind == TypeKind::Record) {
        Expr scalar = {};
        if (class_scalar_conversion(s, value, true, &scalar) != 0) return;
    }
    // (A u8 string is char8_t from C++20 and char before it; the standard is not known here, so
    // "const char* p = u8\"x\";" is not called an error. Not a concatenation with another prefix's.)
    if (from.kind == TypeKind::Pointer || from.kind == TypeKind::Array) {
        const Type element = canonical_type(s, from.a);
        const Node& literal = p->nodes.data[value_node];
        bool only_u8 = literal.kind == NodeKind::String && literal.extra > literal.tok;
        for (u32 k = literal.tok; only_u8 && k < literal.extra; ++k) only_u8 = tok_at(s, k).kind == Tok::Utf8StringLiteral;
        if (only_u8 && element.kind == TypeKind::Builtin && element.builtin == Builtin::Char8) return;
    }
    bool from_pointer = from.kind == TypeKind::Pointer;
    bool from_floating = from.kind == TypeKind::Builtin && (from.builtin == Builtin::Float || from.builtin == Builtin::Double || from.builtin == Builtin::LongDouble);
    bool to_floating = to_number && (to.builtin == Builtin::Float || to.builtin == Builtin::Double || to.builtin == Builtin::LongDouble);
    if (p->lang_c) {
        // (A number from a pointer, "int i = p;", is a warning in C: only a float is an error.)
        bool bad = (to_floating && from_pointer) || (to_pointer && from_floating) ||
                   (from.kind == TypeKind::Record && (to_pointer || to_number));
        if (!bad) return;
    } else {
        if (expr_converts(s, value, canonical(s, type) & ~kQualMask) != 0) return;
        // ("return x;" of a local of a class is first taken as an rvalue, [class.copy.elision]/3: by an
        // "operator int*() &&" of its class.)
        const Node& named = p->nodes.data[value_node];
        if (returned && value.category == kLvalue && from.kind == TypeKind::Record && named.kind == NodeKind::Name && named.ref != 0 &&
            (p->decls.data[named.ref].kind == DeclKind::Param || (p->decls.data[named.ref].kind == DeclKind::Var && (p->decls.data[named.ref].flags & kDeclLocal)))) {
            Expr moved = value;
            moved.category = kXvalue;
            if (expr_converts(s, moved, canonical(s, type) & ~kQualMask) != 0) return;
        }
    }
    sema_report(s, p->nodes.data[value_node].tok, DiagSeverity::Error, DiagCode::InvalidConversion);
}

// An object of a class made by a call of its constructors that none can take: an error, where
// the class's constructors were all seen (OverloadResult::surely_none), in code as written (not a
// template, not only judged).
static void report_no_constructor(Sema* s, Typer* t, u32 tok, const OverloadResult& r) {
    if (!r.surely_none || r.kind == Overload::Chosen || s->p->lang_c || t->in_template || t->judging || t->body_inst != 0 || s->unevaluated != 0) return;
    sema_report(s, tok, DiagSeverity::Error, DiagCode::NoMatchingConstructor);
}

// A variable made by a constructor that is declared "= delete": an error, where the class's constructors
// were all looked at and the best is that one, in code as written. (Not a copy or move constructor, "S x(S());"
// makes the object itself; not a template's.)
static void report_deleted_constructor(Sema* s, Typer* t, u32 tok, const OverloadResult& r) {
    const Parser* p = s->p;
    if (r.kind != Overload::Chosen || r.inst != 0 || r.implicit != kImplicitNone || p->lang_c || t->in_template || t->judging || t->body_inst != 0 || s->unevaluated != 0) return;
    if (r.decl == 0 || r.decl >= p->decls.count) return;
    const Decl& d = p->decls.data[r.decl];
    if (d.kind != DeclKind::Function || d.name != kNameConstructor || (d.flags & (kDeclTemplated | kDeclSpecialization)) || (p->scopes.data[d.scope].flags & kScopeTemplated)) return;
    const DeclSyntax* x = syntax_or_null(s, r.decl);
    if (x == nullptr || !(x->extra & kSyntaxDeleted)) return;
    QualType ft = decl_type(s, r.decl, 0);
    if (ft == 0 || is_unresolved(s, ft)) return;
    const Type f = canonical_type(s, ft);
    if (f.kind != TypeKind::Function) return;
    for (u32 i = 0; i < f.c; ++i) {
        const Type param = canonical_type(s, s->type_lists.data[f.b + i]);
        if (param.kind == TypeKind::LValueRef || param.kind == TypeKind::RValueRef || param.kind == TypeKind::Function ||
            (param.kind == TypeKind::Pointer && canonical_type(s, param.a).kind == TypeKind::Function)) return;
    }
    sema_report(s, tok, DiagSeverity::Error, DiagCode::DeletedFunction);
}

// A variable of a number, an enumeration or a pointer type "T x = e;" (or "T x(e);").
void report_invalid_initialization(Sema* s, Typer* t, u32 decl, QualType type) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.init == 0) return;
    u32 value_node = d.init;
    bool direct = p->nodes.data[d.init].kind == NodeKind::ParenInit;
    if (direct) {
        value_node = p->nodes.data[d.init].first;
        if (value_node == 0 || p->nodes.data[value_node].next != 0) return;
    }
    report_invalid_conversion(s, t, type, value_node, direct);
}

// Whether the token spells a number that is zero, "0", "0u", "0.0", "0.f" (not hexadecimal).
static bool zero_literal(Sema* s, u32 node) {
    const Node& n = s->p->nodes.data[node];
    if (n.kind != NodeKind::Number) return false;
    Temp temp = temp_begin(&s->scratch);
    Str text = pp_spelling(s->p->pp, &s->scratch, tok_at(s, n.tok));
    u64 len = text.len;
    bool zero = len != 0 && !(len > 1 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X' || text.data[1] == 'b' || text.data[1] == 'B'));
    while (zero && len > 1 && (text.data[len - 1] == 'u' || text.data[len - 1] == 'U' || text.data[len - 1] == 'l' || text.data[len - 1] == 'L' || text.data[len - 1] == 'f' || text.data[len - 1] == 'F')) --len;
    for (u64 i = 0; zero && i < len; ++i) zero = text.data[i] == '0' || text.data[i] == '.' || text.data[i] == '\'';
    temp_end(temp);
    return zero;
}

// Whether evaluating the expression divides by the literal zero, "1 / 0", "x % 0", "1.0 / 0.0":
// no constant expression. Looks through parentheses, casts, unary and binary operators; only
// the left side of "&&" and "||" (the right may not be evaluated), and not into anything else.
static bool divides_by_zero(Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 16) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Paren: case NodeKind::ParenInit: return n.first != 0 && p->nodes.data[n.first].next == 0 && divides_by_zero(s, n.first, depth + 1);
        case NodeKind::Unary: return n.op != static_cast<u16>(Tok::Amp) && divides_by_zero(s, n.first, depth + 1);
        case NodeKind::CStyleCast: case NodeKind::NamedCast: {
            u32 operand = n.first;
            while (operand != 0 && p->nodes.data[operand].next != 0) operand = p->nodes.data[operand].next;
            return divides_by_zero(s, operand, depth + 1);
        }
        case NodeKind::Binary: {
            u32 right = n.first != 0 ? p->nodes.data[n.first].next : 0;
            if (n.first == 0 || right == 0) return false;
            if (n.op == static_cast<u16>(Tok::Slash) || n.op == static_cast<u16>(Tok::Percent)) {
                if (zero_literal(s, right)) return true;
            }
            if (divides_by_zero(s, n.first, depth + 1)) return true;
            if (n.op == static_cast<u16>(Tok::AmpAmp) || n.op == static_cast<u16>(Tok::PipePipe)) return false;
            return divides_by_zero(s, right, depth + 1);
        }
        default: return false;
    }
}

// A constexpr variable of a number, an enumeration or a pointer type that is not given a value,
// "constexpr int i;", or whose initializer is the plain name of another variable that is no
// constant, "constexpr int j = i;" with "int i;": an error ([dcl.constexpr]/10, [expr.const]).
// Only a variable of a namespace or a block (a member is told by its class), and not where it
// depends on a template parameter.
static void check_constexpr_variable(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var || (d.flags & (kDeclTemplated | kDeclSpecialization)) || !has_specifier(s, decl, Kw::constexpr_)) return;
    ScopeKind home = p->scopes.data[d.scope].kind;
    if (home == ScopeKind::Class || variable_is_extern(s, decl) || decl_is_dependent(s, decl)) return;
    QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Pointer && !(c.kind == TypeKind::Builtin && c.builtin != Builtin::Void) && c.kind != TypeKind::Enum) return;
    if (d.init == 0) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ConstexprNotConstant);
        return;
    }
    if (divides_by_zero(s, d.init, 0)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ConstexprNotConstant);
        return;
    }
    u32 init_node = d.init;
    // ("constexpr int j(i);" too.)
    if (p->nodes.data[init_node].kind == NodeKind::ParenInit && p->nodes.data[init_node].first != 0 && p->nodes.data[p->nodes.data[init_node].first].next == 0) init_node = p->nodes.data[init_node].first;
    const Node& init = p->nodes.data[init_node];
    if (init.kind != NodeKind::Name || init.ref == 0 || init.ref >= p->decls.count) return;
    const Decl& other = p->decls.data[init.ref];
    if ((other.kind != DeclKind::Var && other.kind != DeclKind::Param) || has_specifier(s, init.ref, Kw::constexpr_) || has_specifier(s, init.ref, Kw::thread_local_)) return;
    ScopeKind other_home = p->scopes.data[other.scope].kind;
    if (other_home == ScopeKind::Class || (other.flags & (kDeclTemplated | kDeclSpecialization)) || decl_is_dependent(s, init.ref)) return;
    QualType other_type = decl_type(s, init.ref, 0);
    if (other_type == 0 || is_unresolved(s, other_type)) return;
    const Type oc = canonical_type(s, other_type);
    // (A const number may be a constant, "const int n = 3;"; so may a reference or a class: not judged.)
    if ((oc.kind != TypeKind::Pointer && !(oc.kind == TypeKind::Builtin && oc.builtin != Builtin::Void)) || (qt_quals(canonical(s, other_type)) & kQualConst)) return;
    sema_report(s, init.tok, DiagSeverity::Error, DiagCode::ConstexprNotConstant);
}

// A constexpr variable whose initializer is a call of a function that is not constexpr,
// "constexpr int x = f();" with "int f();", "constexpr int y(f());" or "constexpr int z = f()->E;":
// an error, a call is no constant expression unless the function is constexpr ([expr.const]).
// Only a plain function (no template, no member of a class template, no instance) that the
// typing chose, in a variable of a namespace or a block that depends on no template parameter.
static void check_constexpr_call(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var || d.init == 0 || (d.flags & (kDeclTemplated | kDeclSpecialization)) || !has_specifier(s, decl, Kw::constexpr_)) return;
    if (p->scopes.data[d.scope].kind == ScopeKind::Class || (p->scopes.data[d.scope].flags & kScopeTemplated) || variable_is_extern(s, decl) || decl_is_dependent(s, decl) || p->lang_c) return;
    u32 node = d.init;
    for (u32 steps = 0; steps < 8 && node != 0; ++steps) {
        const Node& n = p->nodes.data[node];
        if (n.kind == NodeKind::ParenInit || n.kind == NodeKind::Paren) {
            if (n.first == 0 || p->nodes.data[n.first].next != 0) return;
            node = n.first;
        } else if (n.kind == NodeKind::Member && n.first != 0) {
            node = n.first;
        } else {
            break;
        }
    }
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Call) return;
    Typer t = {};
    t.s = s;
    t.judging = true;
    ++s->unevaluated;
    Expr e = type_expr(&t, node, 0);
    --s->unevaluated;
    if (e.type == 0 || t.invalid) return;
    const u64* chosen = s->callees.find(node_key(&t, node));
    if (chosen == nullptr || (*chosen >> 32) != 0) return;
    u32 fn = static_cast<u32>(*chosen);
    if (fn == 0 || fn >= p->decls.count) return;
    const Decl& f = p->decls.data[fn];
    if (f.kind != DeclKind::Function || (f.flags & (kDeclTemplated | kDeclSpecialization)) || decl_is_dependent(s, fn) || function_is_constexpr(s, fn)) return;
    if (p->scopes.data[f.scope].flags & kScopeTemplated) return;
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ConstexprNotConstant);
}

// Whether a declaration says "dllimport" (as "__declspec(dllimport)" or "__attribute__((dllimport))")
// between the start of its declaration and its name, and has no definition here.
static bool declared_imported(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Function) || d.init != 0 || (d.flags & (kDeclTemplated | kDeclSpecialization))) return false;
    for (u32 t = d.tok, steps = 0; t > 1 && steps < 48; ++steps) {
        --t;
        const PpToken& word = tok_at(s, t);
        if (word.kind == Tok::Semi || word.kind == Tok::LBrace || word.kind == Tok::RBrace) return false;
        if (word.kind == Tok::Identifier && str_eq(ident_text(s, word.ident), str_lit("dllimport"))) return true;
    }
    return false;
}

// A constexpr variable given the address of a variable or function that is imported from a DLL,
// "constexpr int* p = &imported;": the address is only known when the program is loaded, so it
// is no constant ([expr.const]; clang-cl and MinGW both say so).
static void check_constexpr_import(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var || d.init == 0 || (d.flags & (kDeclTemplated | kDeclSpecialization)) || !has_specifier(s, decl, Kw::constexpr_)) return;
    if (p->scopes.data[d.scope].kind == ScopeKind::Class || (p->scopes.data[d.scope].flags & kScopeTemplated) || variable_is_extern(s, decl) || decl_is_dependent(s, decl) || p->lang_c) return;
    u32 node = d.init;
    for (u32 steps = 0; steps < 8 && node != 0; ++steps) {
        const Node& n = p->nodes.data[node];
        if ((n.kind == NodeKind::ParenInit || n.kind == NodeKind::Paren) && n.first != 0 && p->nodes.data[n.first].next == 0) node = n.first;
        else break;
    }
    const Node& amp = p->nodes.data[node];
    if (amp.kind != NodeKind::Unary || amp.op != static_cast<u16>(Tok::Amp) || amp.first == 0) return;
    const Node& name = p->nodes.data[amp.first];
    if (name.kind != NodeKind::Name || name.ref == 0 || name.ref >= p->decls.count) return;
    if (!declared_imported(s, name.ref)) return;
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ConstexprNotConstant);
}

// Whether the type is, or is an array of, a class the translation unit never defines: not a
// template, not a class made from one.
static bool never_defined_class(Sema* s, QualType type) {
    const Parser* p = s->p;
    Type c = canonical_type(s, type);
    for (u32 steps = 0; c.kind == TypeKind::Array && steps < 8; ++steps) c = canonical_type(s, c.a);
    if (c.kind != TypeKind::Record || c.d != 0 || c.a == 0) return false;
    const Decl& cls = p->decls.data[c.a];
    if ((cls.kind != DeclKind::Class) || (cls.flags & (kDeclTemplated | kDeclSpecialization)) || (p->scopes.data[cls.scope].flags & kScopeTemplated)) return false;
    return tag_definition(s, c.a) == 0;
}

// A variable or field whose type is a class the translation unit never defines: an error, wherever
// the object is. (A class defined later is incomplete up to its definition, which is not judged; nor are
// templates, extern declarations, static data members that are not inline, or what is not plainly a class.)
static void check_incomplete_object(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var && d.kind != DeclKind::Field) return;
    if ((d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclPack)) || d.name == 0 || d.name >= kNameSpecial) return;
    const Scope& home = p->scopes.data[d.scope];
    if ((home.flags & kScopeTemplated) || home.kind == ScopeKind::TemplateParams || (d.kind == DeclKind::Var && home.kind == ScopeKind::Class && !has_specifier(s, decl, Kw::inline_) && !has_specifier(s, decl, Kw::constexpr_))) return;
    if (d.kind == DeclKind::Var && (has_specifier(s, decl, Kw::extern_) || has_specifier(s, decl, Kw::typedef_))) return;
    if (decl_is_dependent(s, decl)) return;
    QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    if (!never_defined_class(s, type)) {
        // An object (or array of them) of an abstract class.
        Type c = canonical_type(s, type);
        while (c.kind == TypeKind::Array && c.a != 0) c = canonical_type(s, c.a);
        if (c.kind == TypeKind::Record && c.a != 0 && !decl_is_dependent(s, c.a) && class_is_abstract(s, canonical(s, type_record(s, tag_key(s, c.a), c.d)) & ~kQualMask)) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::AbstractClassObject);
        }
        return;
    }
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::IncompleteObject);
}

// "int& r;" of a variable that is no member, parameter or extern declaration: a reference must be given
// what it refers to. Only where the declarator ends with ";" or "," (not a range-for, a handler's or a
// condition's variable, which are not initialised there).
static void check_reference_initialized(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var || d.init != 0 || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclPack)) || d.name == 0 || d.name >= kNameSpecial) return;
    const Scope& home = p->scopes.data[d.scope];
    if ((home.flags & kScopeTemplated) || home.kind == ScopeKind::TemplateParams || home.kind == ScopeKind::Class) return;
    if (has_specifier(s, decl, Kw::extern_) || has_specifier(s, decl, Kw::typedef_) || decl_is_dependent(s, decl)) return;
    if (!tok_is(s, d.tok + 1, Tok::Semi) && !tok_is(s, d.tok + 1, Tok::Comma)) return;
    QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    TypeKind kind = canonical_type(s, type).kind;
    if (kind != TypeKind::LValueRef && kind != TypeKind::RValueRef) return;
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ReferenceWithoutInitializer);
}

// "friend void N::f() {}": a friend function is defined only with an unqualified name.
static void check_qualified_friend(Sema* s, u32 decl) {
    const Decl& d = s->p->decls.data[decl];
    if (d.kind != DeclKind::Function || !(d.flags & kDeclFriend) || !(d.flags & kDeclDefinition) || (d.flags & kDeclHidden) || d.tok == 0) return;
    if (tok_is(s, d.tok - 1, Tok::ColonColon)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::QualifiedFriendDefinition);
}

// What a class defined inside a function may not have: static data members, member templates, and
// friend functions defined in it.
static void check_local_class_member(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.name == 0 || d.name >= kNameSpecial || d.scope == 0) return;
    // (A friend function is a member of the enclosing namespace: its class is what it is written inside.)
    u32 home_scope = d.scope;
    if (d.kind == DeclKind::Function && (d.flags & kDeclFriend) && d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::Class) home_scope = p->decls.data[d.parent].own_scope;
    const Scope& home = p->scopes.data[home_scope];
    if (home.kind != ScopeKind::Class) return;
    DiagCode code = {};
    if (d.kind == DeclKind::Var) {
        if ((d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclPack)) || (home.flags & kScopeTemplated) || !has_specifier(s, decl, Kw::static_)) return;
        code = DiagCode::StaticMemberInLocalClass;
    } else if (d.kind == DeclKind::ClassTemplate || d.kind == DeclKind::FunctionTemplate || d.kind == DeclKind::VarTemplate || d.kind == DeclKind::AliasTemplate) {
        if (d.flags & (kDeclSpecialization | kDeclFriend | kDeclHidden)) return;
        code = DiagCode::TemplateInLocalClass;
    } else if (d.kind == DeclKind::Function && (d.flags & kDeclFriend) && (d.flags & kDeclDefinition)) {
        if ((d.flags & (kDeclTemplated | kDeclHidden)) || (home.flags & kScopeTemplated)) return;
        code = DiagCode::FriendDefinedInLocalClass;
    } else {
        return;
    }
    for (u32 sc = home.parent, steps = 0; sc != 0 && steps < 64; sc = p->scopes.data[sc].parent, ++steps) {
        if (p->scopes.data[sc].kind == ScopeKind::Block) {
            sema_report(s, d.tok, DiagSeverity::Error, code);
            return;
        }
    }
}

// A union's member function declared "virtual".
static void check_union_virtual(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.scope == 0 || (d.flags & kDeclFriend)) return;
    const Scope& home = p->scopes.data[d.scope];
    if (home.kind != ScopeKind::Class || home.owner == 0 || !(p->decls.data[home.owner].flags & kDeclUnion)) return;
    const DeclSyntax* x = syntax_or_null(s, decl);
    if (x != nullptr && (x->extra & kSyntaxVirtual)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VirtualInUnion);
}

// Whether any token of declaration `decl`'s specifiers or declarator is an attribute: attributes may
// make declarations of the same type different functions (enable_if, target).
static bool declared_with_attributes(Sema* s, u32 decl) {
    const DeclSyntax* x = syntax_or_null(s, decl);
    if (x == nullptr) return true;
    for (u32 t = x->spec_first; t < x->decl_end && t < s->p->toks.count; ++t) {
        if (kw_at(s, t) == Kw::attribute || kw_at(s, t) == Kw::declspec || tok_is(s, t, Tok::LSquare)) return true;
    }
    return false;
}

// The same, but an array's "[" is not an attribute: only "[[", "__attribute__" and "__declspec".
static bool declared_with_attribute_list(Sema* s, u32 decl) {
    const DeclSyntax* x = syntax_or_null(s, decl);
    if (x == nullptr) return true;
    for (u32 t = x->spec_first; t < x->decl_end && t < s->p->toks.count; ++t) {
        if (kw_at(s, t) == Kw::attribute || kw_at(s, t) == Kw::declspec || (tok_is(s, t, Tok::LSquare) && t + 1 < s->p->toks.count && tok_is(s, t + 1, Tok::LSquare))) return true;
    }
    return false;
}

// A class defined twice in one namespace or class, and a function of a namespace defined twice with
// one type. Only the plain cases: no template, friend, specialization, attribute or requires-clause.
// Whether two types of one variable's declarations cannot be the same type: the builtin types differ, a pointer
// or a record or an array is declared as another, an array has two bounds, or they differ in const or volatile.
// Only the sure cases, so a type this does not look into (a function, a reference, an enumeration against a
// number, a character type of C) is not reported.
static bool variable_types_conflict(const Sema* s, QualType a, QualType b, bool lang_c, u32 depth) {
    if (depth > 8) return false;
    QualType ca = canonical(s, a);
    QualType cb = canonical(s, b);
    if (ca == cb) return false;
    if ((qt_quals(ca) ^ qt_quals(cb)) & (kQualConst | kQualVolatile)) return true;
    const Type& ta = canonical_type(s, a);
    const Type& tb = canonical_type(s, b);
    auto sure = [](TypeKind k) { return k == TypeKind::Builtin || k == TypeKind::Pointer || k == TypeKind::Record || k == TypeKind::Array; };
    if (ta.kind != tb.kind) {
        if (ta.kind == TypeKind::Enum || tb.kind == TypeKind::Enum) return false;
        return sure(ta.kind) && sure(tb.kind);
    }
    switch (ta.kind) {
        case TypeKind::Builtin: {
            if (lang_c) {
                auto spelled = [](Builtin k) { return k == Builtin::WChar || k == Builtin::Char8 || k == Builtin::Char16 || k == Builtin::Char32; };
                if (spelled(ta.builtin) || spelled(tb.builtin)) return false;
            }
            return ta.builtin != tb.builtin;
        }
        case TypeKind::Pointer: return variable_types_conflict(s, ta.a, tb.a, lang_c, depth + 1);
        case TypeKind::Array: {
            if ((ta.flags | tb.flags) & kTypeVariable) return false;
            if (!((ta.flags | tb.flags) & kTypeIncomplete) && ta.b != tb.b) return true;
            return variable_types_conflict(s, ta.a, tb.a, lang_c, depth + 1);
        }
        // (Not a specialization of a template or a class in one: those may be one type that two instances name.)
        case TypeKind::Record: case TypeKind::Enum: return ta.d == 0 && tb.d == 0 && ta.a != tb.a;
        default: return false;
    }
}

// Declarations clang rejects on how they are written: a parameter named and of type void, a default argument in C, a virtual constructor or member
// function template, operator new or delete with no parameter, an enum whose underlying type is float or double.
static void check_declaration_forms(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.flags & (kDeclSpecialization | kDeclHidden | kDeclLambda)) return;
    if (d.kind == DeclKind::FunctionTemplate && d.target != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class) {
        const DeclSyntax* sx = syntax_or_null(s, d.target);
        if (sx != nullptr && (sx->extra & kSyntaxVirtual) && p->decls.data[d.target].kind == DeclKind::Function && p->decls.data[d.target].name != kNameDestructor) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VirtualMemberTemplate);
        }
        return;
    }
    if ((d.flags & kDeclTemplated) || decl_is_dependent(s, decl)) return;
    if (d.kind == DeclKind::UsingDecl && d.target != 0 && p->decls.data[d.target].kind == DeclKind::Namespace) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::UsingNamespaceDeclaration);
        return;
    }
    if (d.kind == DeclKind::Param && d.name >= kNameOperatorTok) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::OperatorAsParameterName);
        return;
    }
    if (d.kind == DeclKind::Param) {
        if (p->lang_c && d.init != 0) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::CDefaultArgument);
            return;
        }
        if (d.name != 0 && d.name < kNameSpecial) {
            QualType type = decl_type(s, decl, 0);
            if (type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind == TypeKind::Builtin && canonical_type(s, type).builtin == Builtin::Void) {
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VoidParameterNamed);
            }
        }
        return;
    }
    if (d.kind == DeclKind::Function) {
        const DeclSyntax* sx = syntax_or_null(s, decl);
        if (d.name == kNameConstructor && sx != nullptr && (sx->extra & kSyntaxVirtual) && p->scopes.data[d.scope].kind == ScopeKind::Class) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VirtualConstructor);
            return;
        }
        if (d.name == kNameOperatorNew || d.name == kNameOperatorDelete || d.name == kNameOperatorNewArray || d.name == kNameOperatorDeleteArray) {
            QualType ft = decl_type(s, decl, 0);
            if (ft != 0 && !is_unresolved(s, ft) && canonical_type(s, ft).kind == TypeKind::Function) {
                const Type& f = canonical_type(s, ft);
                if (f.c == 0 && !(f.flags & (kTypeVariadic | kTypeNoProto))) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::AllocationFunctionNoParameter);
            }
        }
        return;
    }
    if (d.kind == DeclKind::VarTemplate && d.target != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class) {
        const DeclSyntax* sx = syntax_or_null(s, d.target);
        if (sx != nullptr && !(sx->extra & kSyntaxStatic) && p->decls.data[d.target].kind == DeclKind::Field) {
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NonStaticMemberTemplate);
        }
        return;
    }
    if (d.kind == DeclKind::Enum && d.name != 0 && d.name < kNameSpecial && tok_is(s, d.tok + 1, Tok::Colon) && (kw_at(s, d.tok + 2) == Kw::float_ || kw_at(s, d.tok + 2) == Kw::double_)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::EnumUnderlyingNotIntegral);
    }
}

// "inline" on a typedef, a parameter or a member that is not a function (and in C, on a variable), and a C variable in a block that is
// thread-local and neither static nor extern: errors, as clang gives them.
static void check_specifier_use(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind == DeclKind::Var && d.init != 0 && d.scope != 0 && p->scopes.data[d.scope].kind == ScopeKind::Class && d.parent == p->scopes.data[d.scope].owner &&
        !(d.flags & (kDeclTemplated | kDeclSpecialization | kDeclHidden)) && !decl_is_dependent(s, decl) && has_specifier(s, decl, Kw::static_)) {
        // A static data member initialized in its class and again where it is defined outside it.
        outside_definitions(s);
        const u32* head = s->outside_defs.find((u64{d.scope} << 32) | d.name);
        for (u32 at = head != nullptr ? *head : 0; at != 0; at = s->outside_list.data[at - 1].inst) {
            const Decl& o = p->decls.data[s->outside_list.data[at - 1].decl];
            if (o.kind == DeclKind::Var && o.init != 0 && !(o.flags & (kDeclTemplated | kDeclSpecialization))) sema_report(s, o.tok, DiagSeverity::Error, DiagCode::StaticMemberReinitialized);
        }
    }
    if (d.name == 0 || (d.flags & (kDeclHidden | kDeclTemplated | kDeclSpecialization | kDeclFriend))) return;
    // (A block's variable, in C++ too.)
    bool block_variable = d.kind == DeclKind::Var && p->scopes.data[d.scope].kind == ScopeKind::Block;
    bool inline_here = (d.kind == DeclKind::Typedef || d.kind == DeclKind::Param || d.kind == DeclKind::Field || block_variable || (d.kind == DeclKind::Var && p->lang_c)) &&
                       has_specifier(s, decl, Kw::inline_);
    if (inline_here && !decl_is_dependent(s, decl)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::InlineNotOnFunction);
        return;
    }
    if (p->lang_c && d.kind == DeclKind::Var && p->scopes.data[d.scope].kind == ScopeKind::Block && has_specifier(s, decl, Kw::thread_local_) &&
        !has_specifier(s, decl, Kw::static_) && !has_specifier(s, decl, Kw::extern_)) {
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ThreadLocalNotGlobal);
    }
}

static void check_redefinition(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind == DeclKind::Function) {
        const DeclSyntax* x = syntax_or_null(s, decl);
        // (Not a reserved name, "__add_rvalue_reference(T) f()": a type trait this parser does not know is read as a function.)
        Str name = d.name < kNameSpecial ? ident_text(s, d.name) : Str{};
        bool reserved = name.len >= 2 && name.data[0] == '_' && name.data[1] == '_';
        if (x != nullptr && (x->extra & kSyntaxNoType) && !reserved && !(p->scopes.data[d.scope].flags & kScopeTemplated)) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionWithoutType);
    }
    bool is_class = d.kind == DeclKind::Class;
    bool is_function = d.kind == DeclKind::Function;
    if (d.kind == DeclKind::Enumerator) {
        // An enumerator named twice where one name is looked up: in one enum, or in two enums of one
        // scope that are not scoped enums.
        if (d.name == 0 || (d.flags & (kDeclTemplated | kDeclHidden)) || (p->scopes.data[d.scope].flags & kScopeTemplated)) return;
        for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
            const Decl& o = p->decls.data[before];
            if (o.scope != d.scope || o.kind != DeclKind::Enumerator || (o.flags & (kDeclTemplated | kDeclHidden))) continue;
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::EnumeratorRedefined);
            return;
        }
        return;
    }
    if (d.kind == DeclKind::Field && d.name == 0 && d.init != 0 && !p->lang_c) {
        // An unnamed bit-field with a default member initializer, "int : 2 = 1;".
        const DeclSyntax* bx = syntax_or_null(s, decl);
        if (bx != nullptr && bx->extra != 0 && !(d.flags & (kDeclTemplated | kDeclHidden))) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::AnonymousBitFieldInit);
        return;
    }
    if (d.kind == DeclKind::Typedef && d.name != 0 && d.name < kNameSpecial && d.prev_named != 0 && !(d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack))) {
        // A typedef declared again as another type, "typedef int I; typedef char I;". Only the sure cases of
        // variable_types_conflict, and not inside a template.
        const Scope& qhome = p->scopes.data[d.scope];
        if (!(qhome.flags & kScopeTemplated) && qhome.kind != ScopeKind::Class && !decl_is_dependent(s, decl) && !declared_with_attribute_list(s, decl) && has_specifier(s, decl, Kw::typedef_)) {
            for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
                const Decl& o = p->decls.data[before];
                if (o.scope != d.scope || o.kind != DeclKind::Typedef || (o.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack))) continue;
                if (declared_with_attribute_list(s, before) || decl_is_dependent(s, before) || !has_specifier(s, before, Kw::typedef_)) continue;
                QualType mine = decl_type(s, decl, 0);
                QualType theirs = decl_type(s, before, 0);
                if (mine == 0 || theirs == 0 || is_unresolved(s, mine) || is_unresolved(s, theirs)) continue;
                if (!variable_types_conflict(s, mine, theirs, p->lang_c, 0)) continue;
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::TypedefConflicting);
                return;
            }
        }
    }
    if (d.kind == DeclKind::Function && !p->lang_c && (d.flags & kDeclLocal) && !(d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda)) &&
        d.name != 0 && d.name < kNameSpecial && has_specifier(s, decl, Kw::inline_) && p->scopes.data[d.scope].kind == ScopeKind::Block) {
        // "inline void f();" in a block: a function declared there cannot be inline.
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::InlineInBlock);
        return;
    }
    if (d.kind == DeclKind::Typedef && !p->lang_c && d.name != 0 && d.name < kNameSpecial && d.prev_named != 0 && !(d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack | kDeclLocal))) {
        // A typedef declared again in one class, "typedef int T; typedef int T;": a class's members are declared once
        // (unlike a namespace's, where the same type is allowed again).
        const Scope& thome = p->scopes.data[d.scope];
        if (thome.kind == ScopeKind::Class && !(thome.flags & kScopeTemplated)) {
            for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
                const Decl& o = p->decls.data[before];
                if (o.scope != d.scope || o.kind != DeclKind::Typedef || (o.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack | kDeclLocal))) continue;
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::TypedefRedefined);
                return;
            }
        }
        return;
    }
    if (d.kind == DeclKind::Param && d.name != 0 && d.name < kNameSpecial && d.prev_named != 0 && !(d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack))) {
        // A parameter named like an earlier one of the same list, "void f(int x, int x)".
        for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
            const Decl& o = p->decls.data[before];
            if (o.scope != d.scope || o.kind != DeclKind::Param || (o.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack))) continue;
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::LocalRedefined);
            return;
        }
    }
    if ((d.kind == DeclKind::Var || d.kind == DeclKind::Param) && (d.flags & kDeclLocal)) {
        // A variable declared where another variable (or a parameter) of its name is declared in the
        // same block, "void f(int a) { int a; }". Only the plain cases: no template, extern, typedef.
        if (d.kind == DeclKind::Param || d.name == 0 || d.name >= kNameSpecial || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack))) return;
        const Scope& lhome = p->scopes.data[d.scope];
        if (lhome.flags & kScopeTemplated) return;
        if (lhome.kind != ScopeKind::Block && lhome.kind != ScopeKind::Function) return;
        if (variable_is_extern(s, decl) || has_specifier(s, decl, Kw::typedef_) || declared_with_attributes(s, decl) || decl_is_dependent(s, decl)) return;
        // (And those of the region around the outermost block of a function, "void f(int a) { int a; }", or of
        // a statement's substatement, "if (int x = f()) { int x; }": C has the second only for none of them.)
        u32 outer = 0;
        if (lhome.kind == ScopeKind::Block && lhome.reserved == kScopeOfStatement && !p->lang_c && lhome.parent != 0 && p->scopes.data[lhome.parent].kind == ScopeKind::Function) {
            // (A function's try block has handlers: "void f(int i) try { } catch (int i) { }".)
            outer = lhome.parent;
        } else if (lhome.kind == ScopeKind::Block && lhome.reserved != kScopeOfStatement && lhome.parent != 0) {
            const Scope& around = p->scopes.data[lhome.parent];
            if (around.kind == ScopeKind::Function || (!p->lang_c && around.kind == ScopeKind::Block && around.reserved == kScopeOfStatement)) outer = lhome.parent;
        }
        // (A handler's body is a block inside the handler's own region: "void f(int i) try { } catch (...) { int i; }".)
        u32 outer2 = 0;
        if (outer != 0 && !p->lang_c && p->scopes.data[outer].reserved == kScopeOfStatement && p->scopes.data[outer].parent != 0 && p->scopes.data[p->scopes.data[outer].parent].kind == ScopeKind::Function) outer2 = p->scopes.data[outer].parent;
        const u32* around_names = outer != 0 ? p->names.find((u64{outer} << 32) | d.name) : nullptr;
        const u32* around2_names = outer2 != 0 ? p->names.find((u64{outer2} << 32) | d.name) : nullptr;
        for (u32 pass = 0; pass < 3; ++pass) {
            u32 first = pass == 0 ? d.prev_named : pass == 1 ? (around_names != nullptr ? *around_names : 0) : (around2_names != nullptr ? *around2_names : 0);
            for (u32 before = first, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
                const Decl& o = p->decls.data[before];
                if (o.scope != (pass == 0 ? d.scope : pass == 1 ? outer : outer2) || (o.kind != DeclKind::Var && o.kind != DeclKind::Param) || (o.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack))) continue;
                if (o.kind == DeclKind::Var && (variable_is_extern(s, before) || has_specifier(s, before, Kw::typedef_))) continue;
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::LocalRedefined);
                return;
            }
        }
        return;
    }
    if (d.kind == DeclKind::Var && d.name != 0 && d.name < kNameSpecial && !(d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack | kDeclLocal)) && d.prev_named != 0) {
        // A variable of a namespace (or of a C file) declared again with another type, "extern int a[]; float a[1];".
        const Scope& chome = p->scopes.data[d.scope];
        if (!(chome.flags & kScopeTemplated) && chome.kind == ScopeKind::Namespace && !declared_with_attribute_list(s, decl) && !decl_is_dependent(s, decl) && !has_specifier(s, decl, Kw::typedef_)) {
            for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
                const Decl& o = p->decls.data[before];
                if (o.scope != d.scope || o.kind != DeclKind::Var || (o.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack | kDeclLocal))) continue;
                if (declared_with_attribute_list(s, before) || has_specifier(s, before, Kw::typedef_) || decl_is_dependent(s, before)) continue;
                QualType mine = decl_type(s, decl, 0);
                QualType theirs = decl_type(s, before, 0);
                if (mine == 0 || theirs == 0 || is_unresolved(s, mine) || is_unresolved(s, theirs)) continue;
                if (!variable_types_conflict(s, mine, theirs, p->lang_c, 0)) continue;
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VariableConflicting);
                return;
            }
        }
    }
    if (d.kind == DeclKind::Var && !p->lang_c) {
        // A variable of a namespace defined twice with one type, "int i; int i;" (in C++ each is a
        // definition, unless "extern" and with no initializer). Only the plain cases.
        if (d.name == 0 || d.name >= kNameSpecial || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack))) return;
        const Scope& vhome = p->scopes.data[d.scope];
        if ((vhome.flags & kScopeTemplated) || vhome.kind != ScopeKind::Namespace || declared_with_attributes(s, decl) || decl_is_dependent(s, decl)) return;
        if (d.init == 0 && variable_is_extern(s, decl)) return;
        if (has_specifier(s, decl, Kw::typedef_)) return;
        for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
            const Decl& o = p->decls.data[before];
            if (o.scope != d.scope || o.kind != DeclKind::Var || (o.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack))) continue;
            if ((o.init == 0 && variable_is_extern(s, before)) || declared_with_attributes(s, before) || has_specifier(s, before, Kw::typedef_)) continue;
            QualType mine = decl_type(s, decl, 0);
            QualType theirs = decl_type(s, before, 0);
            if (mine == 0 || theirs == 0 || is_unresolved(s, mine) || is_unresolved(s, theirs) || canonical(s, mine) != canonical(s, theirs)) continue;
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::VariableRedefined);
            return;
        }
        return;
    }
    if (is_function && p->lang_c && d.name != 0 && d.name < kNameSpecial && d.prev_named != 0 && !(d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack | kDeclLocal))) {
        // A function of a C file declared again with another type, "void f(int); void f(long);": the return type, the number of
        // parameters, whether they end in "...", or a parameter, between two declarations that both have a prototype.
        const Scope& fhome = p->scopes.data[d.scope];
        if (fhome.kind == ScopeKind::Namespace && !declared_with_attribute_list(s, decl)) {
            QualType mine = decl_type(s, decl, 0);
            if (mine != 0 && !is_unresolved(s, mine) && canonical_type(s, mine).kind == TypeKind::Function) {
                for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
                    const Decl& o = p->decls.data[before];
                    if (o.scope != d.scope || o.kind != DeclKind::Function || (o.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack | kDeclLocal))) continue;
                    if (declared_with_attribute_list(s, before)) continue;
                    QualType theirs = decl_type(s, before, 0);
                    if (theirs == 0 || is_unresolved(s, theirs) || canonical_type(s, theirs).kind != TypeKind::Function) continue;
                    const Type& fa = canonical_type(s, mine);
                    const Type& fb = canonical_type(s, theirs);
                    if (fa.a == 0 || fb.a == 0 || is_unresolved(s, fa.a) || is_unresolved(s, fb.a)) continue;
                    bool conflict = variable_types_conflict(s, canonical(s, fa.a) & ~kQualMask, canonical(s, fb.a) & ~kQualMask, true, 0);
                    if (!conflict && !((fa.flags | fb.flags) & kTypeNoProto)) {
                        if ((fa.flags ^ fb.flags) & kTypeVariadic) conflict = true;
                        else if (fa.c != fb.c) conflict = true;
                        else {
                            for (u32 k = 0; k < fa.c && !conflict; ++k) {
                                QualType pa = s->type_lists.data[fa.b + k];
                                QualType pb = s->type_lists.data[fb.b + k];
                                if (pa == 0 || pb == 0 || is_unresolved(s, pa) || is_unresolved(s, pb)) continue;
                                // (A union may be a transparent union, which is compatible with each of its members.)
                                const Type& ca = canonical_type(s, pa);
                                const Type& cb = canonical_type(s, pb);
                                if ((ca.kind == TypeKind::Record && (p->decls.data[ca.a].flags & kDeclUnion)) || (cb.kind == TypeKind::Record && (p->decls.data[cb.a].flags & kDeclUnion))) continue;
                                conflict = variable_types_conflict(s, canonical(s, pa) & ~kQualMask, canonical(s, pb) & ~kQualMask, true, 0);
                            }
                        }
                    }
                    if (!conflict) continue;
                    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionConflicting);
                    return;
                }
            }
        }
    }
    if (is_function && !p->lang_c && d.name != 0 && d.name < kNameSpecial && d.prev_named != 0 && !(d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack | kDeclLocal))) {
        // A function of a namespace declared again in C++ with the same parameters and another return type, "int f(int); float f(int);".
        // (Only where the parameters are the same types exactly, and nothing is a template or has an unresolved type.)
        const Scope& fhome = p->scopes.data[d.scope];
        if (fhome.kind == ScopeKind::Namespace && !(fhome.flags & kScopeTemplated) && !declared_with_attribute_list(s, decl) && !decl_is_dependent(s, decl)) {
            QualType mine = decl_type(s, decl, 0);
            if (mine != 0 && !is_unresolved(s, mine) && canonical_type(s, mine).kind == TypeKind::Function) {
                for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
                    const Decl& o = p->decls.data[before];
                    if (o.scope != d.scope || o.kind != DeclKind::Function || (o.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack | kDeclLocal))) continue;
                    if (declared_with_attribute_list(s, before) || decl_is_dependent(s, before)) continue;
                    QualType theirs = decl_type(s, before, 0);
                    if (theirs == 0 || is_unresolved(s, theirs) || canonical_type(s, theirs).kind != TypeKind::Function) continue;
                    const Type& fa = canonical_type(s, mine);
                    const Type& fb = canonical_type(s, theirs);
                    if (fa.a == 0 || fb.a == 0 || is_unresolved(s, fa.a) || is_unresolved(s, fb.a) || fa.c != fb.c || ((fa.flags | fb.flags) & kTypeNoProto) || ((fa.flags ^ fb.flags) & kTypeVariadic)) continue;
                    bool same = true;
                    for (u32 k = 0; k < fa.c && same; ++k) {
                        QualType pa = s->type_lists.data[fa.b + k];
                        QualType pb = s->type_lists.data[fb.b + k];
                        same = pa != 0 && pb != 0 && !is_unresolved(s, pa) && !is_unresolved(s, pb) && (canonical(s, pa) & ~kQualMask) == (canonical(s, pb) & ~kQualMask);
                    }
                    if (!same || (canonical(s, fa.a) & ~kQualMask) == (canonical(s, fb.a) & ~kQualMask)) continue;
                    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionConflicting);
                    return;
                }
            }
        }
    }
    if (is_class && (d.flags & (kDeclDefinition | kDeclSpecialization)) == (kDeclDefinition | kDeclSpecialization) && !(d.flags & (kDeclTemplated | kDeclFriend | kDeclHidden)) && d.name != 0 && d.target != 0 &&
        !(p->scopes.data[d.scope].flags & kScopeTemplated) && p->scopes.data[d.scope].kind == ScopeKind::Namespace && !decl_is_dependent(s, decl)) {
        // An explicit specialization of a class template defined twice, "template <> struct A<int> {}; template <> struct A<int> {};".
        const u32* last = s->spec_last.find(d.target);
        u32 first = last != nullptr ? *last : 0;
        s->spec_last.put(d.target, decl);
        if (first != 0) s->spec_prev.put(decl, first);
        for (u32 before = first, steps = 0; before != 0 && steps < 256; ++steps) {
            if (p->decls.data[before].scope == d.scope && same_explicit_specialization(s, decl, before)) {
                sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ClassRedefined);
                return;
            }
            const u32* prev = s->spec_prev.find(before);
            before = prev != nullptr ? *prev : 0;
        }
        return;
    }
    if (d.kind == DeclKind::ClassTemplate && d.target != 0 && d.name != 0 && d.name < kNameSpecial && !(d.flags & (kDeclSpecialization | kDeclFriend | kDeclHidden)) &&
        (p->decls.data[d.target].flags & kDeclDefinition) && !(p->decls.data[d.target].flags & (kDeclSpecialization | kDeclFriend | kDeclHidden)) &&
        p->scopes.data[d.scope].kind == ScopeKind::Namespace && !(p->scopes.data[d.scope].flags & kScopeTemplated)) {
        // A class template defined twice, "template <class T> struct A {}; template <class U> struct A {};".
        for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
            const Decl& o = p->decls.data[before];
            if (o.scope != d.scope || o.kind != DeclKind::ClassTemplate || o.target == 0 || (o.flags & (kDeclSpecialization | kDeclFriend | kDeclHidden))) continue;
            if (!(p->decls.data[o.target].flags & kDeclDefinition) || (p->decls.data[o.target].flags & (kDeclSpecialization | kDeclFriend | kDeclHidden))) continue;
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ClassRedefined);
            return;
        }
        return;
    }
    if (d.kind == DeclKind::FunctionTemplate && d.target != 0 && d.name != 0 && d.name < kNameSpecial && !p->lang_c && !(d.flags & (kDeclSpecialization | kDeclFriend | kDeclHidden)) &&
        (p->decls.data[d.target].flags & kDeclDefinition) && !(p->decls.data[d.target].flags & (kDeclSpecialization | kDeclFriend | kDeclHidden)) &&
        p->scopes.data[d.scope].kind == ScopeKind::Namespace && !(p->scopes.data[d.scope].flags & kScopeTemplated)) {
        // A function template defined twice, "template <class T> void f(T) {} template <class U> void f(U) {}".
        const DeclSyntax* x = syntax_or_null(s, d.target);
        if (x != nullptr && (x->extra & (kSyntaxDefaulted | kSyntaxDeleted))) return;
        for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
            const Decl& o = p->decls.data[before];
            if (o.scope != d.scope || o.kind != DeclKind::FunctionTemplate || o.target == 0 || (o.flags & (kDeclSpecialization | kDeclFriend | kDeclHidden))) continue;
            if (!(p->decls.data[o.target].flags & kDeclDefinition) || (p->decls.data[o.target].flags & (kDeclSpecialization | kDeclFriend | kDeclHidden))) continue;
            const DeclSyntax* ox = syntax_or_null(s, o.target);
            if (ox != nullptr && (ox->extra & (kSyntaxDefaulted | kSyntaxDeleted))) continue;
            if (!function_template_redefined(s, decl, before)) continue;
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionRedefined);
            return;
        }
        return;
    }
    if ((!is_class && !is_function) || !(d.flags & kDeclDefinition) || d.name == 0) return;
    if (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda | kDeclPack)) return;
    const Scope& home = p->scopes.data[d.scope];
    if ((home.flags & kScopeTemplated) || (home.kind != ScopeKind::Namespace && home.kind != ScopeKind::Class)) return;
    if (is_function && (p->lang_c || d.name >= kNameSpecial)) return;
    if (is_function) {
        const DeclSyntax* x = syntax_or_null(s, decl);
        if (x == nullptr || (x->extra & (kSyntaxDefaulted | kSyntaxDeleted)) || declared_with_attributes(s, decl) || has_trailing_requires(s, decl)) return;
    }
    for (u32 before = d.prev_named, steps = 0; before != 0 && steps < 256; before = p->decls.data[before].prev_named, ++steps) {
        const Decl& o = p->decls.data[before];
        if (o.scope != d.scope || o.kind != d.kind || !(o.flags & kDeclDefinition) || (o.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclLambda))) continue;
        if (is_class) {
            if ((o.flags & kDeclUnion) != (d.flags & kDeclUnion)) continue;
            sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ClassRedefined);
            return;
        }
        const DeclSyntax* ox = syntax_or_null(s, before);
        if (ox == nullptr || (ox->extra & (kSyntaxDefaulted | kSyntaxDeleted)) || declared_with_attributes(s, before) || has_trailing_requires(s, before)) continue;
        QualType mine = decl_type(s, decl, 0);
        QualType theirs = decl_type(s, before, 0);
        if (mine == 0 || theirs == 0 || is_unresolved(s, mine) || is_unresolved(s, theirs) || canonical(s, mine) != canonical(s, theirs)) continue;
        sema_report(s, d.tok, DiagSeverity::Error, DiagCode::FunctionRedefined);
        return;
    }
}

// "x = 1;" or "x += 1;" where x is a variable or parameter declared with a const number, pointer
// or enumeration type: an error. Only the plain name of such a variable, and not in a template.
static void report_const_assignment(Typer* t, const Node& n) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (t->in_template || t->judging || t->body_inst != 0 || s->unevaluated != 0) return;
    const Node& left = p->nodes.data[n.first];
    if (left.kind != NodeKind::Name || left.ref == 0 || left.ref >= p->decls.count) return;
    const Decl& d = p->decls.data[left.ref];
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Param) || (d.flags & (kDeclTemplated | kDeclSpecialization)) || decl_is_dependent(s, left.ref)) return;
    if (p->scopes.data[d.scope].kind == ScopeKind::Class || (p->scopes.data[d.scope].flags & kScopeTemplated)) return;
    QualType type = decl_type(s, left.ref, 0);
    if (type == 0 || is_unresolved(s, type) || !(qt_quals(canonical(s, type)) & kQualConst)) return;
    const TypeKind k = canonical_type(s, type).kind;
    if (k != TypeKind::Builtin && k != TypeKind::Pointer && k != TypeKind::Enum) return;
    sema_report(s, n.tok, DiagSeverity::Error, DiagCode::AssignToConst);
}

// -Wdeprecated-copy and its relatives: a variable made by copying a variable of its own class (not a template, not a
// union), where the class declares no copy or move constructor and no move assignment, but declares a copy assignment
// operator or a destructor. Reported at that member, as clang does.
static void check_deprecated_copy(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var || d.init == 0 || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclHidden | kDeclPack)) || decl_is_dependent(s, decl)) return;
    if (p->scopes.data[d.scope].flags & kScopeTemplated) return;
    const Node& init = p->nodes.data[d.init];
    u32 value_node = d.init;
    if (init.kind == NodeKind::ParenInit) {
        value_node = init.first;
        if (value_node == 0 || p->nodes.data[value_node].next != 0) return;
    }
    const Node& value = p->nodes.data[value_node];
    if (value.kind != NodeKind::Name || value.ref == 0 || value.ref >= p->decls.count) return;
    const Decl& source = p->decls.data[value.ref];
    if (source.kind != DeclKind::Var && source.kind != DeclKind::Param) return;
    QualType type = decl_type(s, decl, 0);
    QualType from = decl_type(s, value.ref, 0);
    if (type == 0 || from == 0 || is_unresolved(s, type) || is_unresolved(s, from)) return;
    Type c = canonical_type(s, type);
    Type f = canonical_type(s, from);
    if (f.kind == TypeKind::LValueRef || f.kind == TypeKind::RValueRef) f = canonical_type(s, f.a);
    if (c.kind != TypeKind::Record || f.kind != TypeKind::Record || c.a != f.a || c.d != 0 || f.d != 0 || c.a == 0) return;
    const u32 cls = tag_definition(s, c.a);
    if (cls == 0 || cls >= p->decls.count) return;
    const Decl& k = p->decls.data[cls];
    if (k.kind != DeclKind::Class || (k.flags & (kDeclTemplated | kDeclSpecialization | kDeclUnion)) || (p->scopes.data[k.scope].flags & kScopeTemplated)) return;
    u32 assign = 0, dtor = 0;
    for (u32 m = k.first_child, steps = 0; m != 0 && steps < 4096; m = p->decls.data[m].next, ++steps) {
        const Decl& md = p->decls.data[m];
        if (md.kind != DeclKind::Function || (md.flags & (kDeclTemplated | kDeclFriend))) continue;
        const bool is_ctor = md.name == kNameConstructor;
        const bool is_assign = md.name == kNameOperatorTok + static_cast<u32>(Tok::Equal);
        if (md.name == kNameDestructor) {
            dtor = m;
            continue;
        }
        if (!is_ctor && !is_assign) continue;
        QualType ft = decl_type(s, m, 0);
        if (ft == 0 || canonical_type(s, ft).kind != TypeKind::Function) return;
        const Type fn = canonical_type(s, ft);
        if (fn.c < 1) continue;
        const QualType first = s->type_lists.data[fn.b];
        if (is_unresolved(s, first)) return;
        const Type pt = canonical_type(s, first);
        const bool by_ref = pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef;
        const Type target = by_ref ? canonical_type(s, pt.a) : pt;
        if (target.kind != TypeKind::Record || target.a != c.a) continue;
        if (is_ctor) return;  // a copy or move constructor of its own: nothing is implicit
        if (pt.kind == TypeKind::RValueRef) return;  // a move assignment deletes the implicit copy
        assign = m;
    }
    for (u32 pass = 0; pass < 2; ++pass) {
        const u32 member = pass == 0 ? assign : dtor;
        if (member == 0) continue;
        const DeclSyntax* x = syntax_or_null(s, member);
        if (x == nullptr) continue;
        const bool provided = !(x->extra & (kSyntaxDefaulted | kSyntaxDeleted));
        const u32 bit = pass == 0 ? (provided ? kWarnDeprecatedCopyProvided : kWarnDeprecatedCopyDeclared) : (provided ? kWarnDeprecatedDtorProvided : kWarnDeprecatedDtorDeclared);
        if (s->options.warnings & bit) sema_report(s, p->decls.data[member].tok, DiagSeverity::Warning, DiagCode::DeprecatedCopy);
    }
}

// A local variable of a scalar, enum or pointer type that nothing refers to (-Wunused-variable), where
// a function's own body declares it with no attribute (maybe_unused, unused) and no template, lambda or
// class around it.
static void check_unused_variables(Sema* s, Arena* arena) {
    if (!(s->options.warnings & kWarnUnusedVariable)) return;
    const Parser* p = s->p;
    u64 mark = arena->pos;
    u8* used = push_array_zero<u8>(arena, p->decls.count);
    for (u32 n = 1; n < p->nodes.count; ++n) {
        const Node& node = p->nodes.data[n];
        if (node.ref != 0 && node.ref < p->decls.count && node.kind == NodeKind::Name) used[node.ref] = 1;
    }
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Var || used[decl] || d.name == 0 || d.name >= kNameSpecial || !(d.flags & kDeclLocal)) continue;
        if (d.flags & (kDeclTemplated | kDeclHidden | kDeclLambda | kDeclPack | kDeclDependent)) continue;
        if (p->scopes.data[d.scope].kind != ScopeKind::Block || (p->scopes.data[d.scope].flags & kScopeTemplated)) continue;
        bool plain = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::Function;
        for (u32 up = d.parent, steps = 0; plain && up != 0 && steps < 64; up = p->decls.data[up].parent, ++steps) {
            const Decl& o = p->decls.data[up];
            if (o.kind == DeclKind::Function && (o.flags & (kDeclLambda | kDeclTemplated))) plain = false;
            if (o.kind == DeclKind::FunctionTemplate || o.kind == DeclKind::Class || o.kind == DeclKind::ClassTemplate) plain = false;
        }
        if (!plain || declared_with_attributes(s, decl)) continue;
        const DeclSyntax* x = syntax_or_null(s, decl);
        if (x == nullptr || kw_at(s, x->spec_first) == Kw::extern_) continue;
        QualType type = decl_type(s, decl, 0);
        if (type == 0 || is_unresolved(s, type)) continue;
        Type c = canonical_type(s, type);
        while (c.kind == TypeKind::Array && c.a != 0) c = canonical_type(s, c.a);
        if (c.kind != TypeKind::Pointer && c.kind != TypeKind::Enum && !is_arithmetic(c)) continue;
        sema_report(s, d.tok, DiagSeverity::Warning, DiagCode::UnusedVariable);
    }
    arena->pos = mark;
}

Expr assign_expr(Typer* t, const Node& n, u32 depth) {
    Sema* s = t->s;
    u32 right_node = s->p->nodes.data[n.first].next;
    Expr operands[2] = {type_expr(t, n.first, depth + 1), Expr{}};
    if (operands[0].type == 0) return unknown();
    const Type ca = canonical_type(s, operands[0].type);
    Tok op = static_cast<Tok>(n.op);
    if (modifies_const_scalar(t, operands[0])) {
        t->invalid = true;
        return unknown();
    }
    report_const_assignment(t, n);
    operands[1] = type_expr(t, right_node, depth + 1);
    if (static_cast<Tok>(n.op) == Tok::Equal && operands[0].category == kLvalue) report_invalid_conversion(s, t, operands[0].type, right_node);
    // (The operator's token, where the using-directives of the blocks around it are found: "using
    // namespace UE::MovieScene; Field |= Type;". Typing the operands set it to theirs.)
    t->op_tok = n.tok;
    if (op == Tok::Equal && operands[1].type == 0 && ca.kind == TypeKind::Pointer) {
        // "p = f" where several functions are f: the one of the type p points to.
        u32 chosen = 0;
        u32 chosen_inst = 0;
        if (body_function_for(t, right_node, operands[0].type, &chosen, &chosen_inst)) operands[1] = prvalue(canonical(s, operands[0].type) & ~kQualMask);
    }
    if (op == Tok::Equal && ca.kind == TypeKind::Record && !t->in_template && right_node != 0 && s->p->nodes.data[right_node].kind == NodeKind::InitList) {
        // "Array = {1, 2, 3}": the class's operator= that the list makes an argument for
        // ("operator=(std::initializer_list<T>)", or a copy from an object the list makes).
        Expr list = list_argument(t, right_node, depth + 1);
        if (!list.is_list) return unknown();
        Expr pair[2] = {operands[0], list};
        // (Where the class declares none that takes it, the assignment it is given, below.)
        OverloadResult r = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::Equal), pair, 2, false);
        // (A base's operator= is hidden by the one the class is given: only the class's own.)
        u32 home = r.kind == Overload::Chosen ? s->p->scopes.data[s->p->decls.data[r.decl].scope].owner : 0;
        u32 own_def = 0;
        u32 own_env = 0;
        Why own_why = Why::None;
        bool own = home != 0 && (tag_key(s, home) == tag_key(s, ca.a) ||
                                 (class_pattern(s, ca.a, ca.d, &own_def, &own_env, &own_why) && tag_key(s, home) == tag_key(s, own_def)));
        // (Or a base's that the class brings in, "using TGLTFJsonVector::operator=;": "Scale =
        // {X, Y, Z, W}" by the base's operator=(const FGLTFVector4&).)
        if (!own && home != 0 && class_uses_base_assignment(s, canonical(s, operands[0].type) & ~kQualMask)) own = true;
        if (r.kind == Overload::Chosen && own && (!(s->p->decls.data[r.decl].flags & kDeclTemplated) || r.inst != 0)) {
            judge_chosen(t, r.decl);
            want_body(s, r.decl, r.inst);
            note_operator(t, r.decl, r.inst, kWhyNone);
            return r.value;
        }
        // (A class whose only operator= are templates none of which takes the list: the
        // assignment it is given, from an object the list makes, as for a class with none.)
        bool declares = false;
        bool can_move = false;
        bool templates = false;
        QualType self = canonical(s, operands[0].type) & ~kQualMask;
        if (r.kind == Overload::None && assignment_members(s, self, &declares, &can_move, &templates) && !declares && templates) return lvalue(self);
        // (A class whose every operator= that is no template takes the class itself, where the
        // list's conversion to it is not judged: each takes an object the list makes, a
        // temporary, so the one an rvalue of the class is given wins, "Pair = {Entry, N}" by
        // TTuple's operator=(TTuple&&).)
        if (r.kind == Overload::Unknown && r.why == kWhyConversion && only_self_assignments(s, self)) {
            Expr made[2] = {operands[0], prvalue(self)};
            OverloadResult by_object = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::Equal), made, 2, false);
            if (by_object.kind == Overload::Chosen && !(s->p->decls.data[by_object.decl].flags & kDeclTemplated)) {
                judge_chosen(t, by_object.decl);
                want_body(s, by_object.decl, by_object.inst);
                note_operator(t, by_object.decl, by_object.inst, kWhyNone);
                return by_object.value;
            }
        }
    }
    if (op == Tok::Equal) {
        if (ca.kind == TypeKind::Record) {
            if (t->in_template && operands[1].type == 0) return unknown();
            {
                // A const object of a class whose only operator= are the ones it is given, which
                // are not const: none takes it ("a = b" of a "const T& a" in std::assignable_from).
                bool declares = false;
                bool can_move = false;
                bool templates = false;
                if ((qt_quals(canonical(s, operands[0].type)) & kQualConst) &&
                    assignment_members(s, canonical(s, operands[0].type) & ~kQualMask, &declares, &can_move, &templates) && !declares && !templates) {
                    t->invalid = true;
                    return unknown();
                }
            }
            Expr quick = class_assignment(s, operands[0], operands[1]);
            {
                // A class whose only operator= are templates, assigned an object of itself:
                // the copy or move assignment it is given, which a template never is.
                bool only_declares = false;
                bool only_move = false;
                bool only_templates = false;
                QualType whole = canonical(s, operands[0].type) & ~kQualMask;
                if (quick.type == 0 && operands[1].type != 0 && (canonical(s, operands[1].type) & ~kQualMask) == whole &&
                    assignment_members(s, whole, &only_declares, &only_move, &only_templates) && !only_declares && only_templates) {
                    quick = lvalue(whole);
                }
                // (Or a value of another type that none of the templates takes, which a
                // constructor converts to the class: that copy or move, of the temporary it
                // makes. "Perm = Other.inverse()" by PermutationMatrix(const InverseImpl<O, S>&),
                // "Opt = 3" by optional's converting constructor.)
                only_declares = false;
                only_templates = false;
                if (quick.type == 0 && operands[1].type != 0 && !is_unresolved(s, operands[1].type) &&
                    (canonical(s, operands[1].type) & ~kQualMask) != whole && assignment_members(s, whole, &only_declares, &only_move, &only_templates) &&
                    !only_declares && only_templates && resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false).kind == Overload::None) {
                    OverloadResult made = resolve_constructor(s, whole, &operands[1], 1, true, false);
                    if (made.kind == Overload::Chosen) {
                        if (t->op_key != 0) s->callees.put(t->op_key, (u64{only_move ? 0xFFFFFFFAu : 0xFFFFFFFBu} << 32) | qt_index(whole));
                        return lvalue(whole);
                    }
                }
            }
            if (quick.type == 0 && operands[1].type != 0 && canonical_type(s, operands[1].type).kind == TypeKind::Record) {
                // "using Base::operator=;" and an object of that base assigned: the base's own
                // copy or move assignment, given to it and not declared, on the object's part of
                // that base ("Identity = FTransformAnimationAttribute{...}").
                QualType whole = canonical(s, operands[0].type) & ~kQualMask;
                QualType base = canonical(s, operands[1].type) & ~kQualMask;
                const Type wc = canonical_type(s, whole);
                const Type bc = canonical_type(s, base);
                bool is_base = false;
                Why base_why = Why::None;
                bool base_declares = true;
                bool base_moves = false;
                bool base_templates = false;
                if (base != whole && class_uses_base_assignment(s, whole) && is_base_of(s, Entity{bc.a, bc.d}, Entity{wc.a, wc.d}, &is_base, &base_why, 0) && is_base &&
                    assignment_members(s, base, &base_declares, &base_moves, &base_templates) && !base_declares && !base_templates) {
                    if (t->op_key != 0) {
                        bool moves = operands[1].category != kLvalue && base_moves;
                        s->callees.put(t->op_key, (u64{moves ? 0xFFFFFFFAu : 0xFFFFFFFBu} << 32) | qt_index(base));
                    }
                    return lvalue(base);
                }
            }
            if (quick.type != 0 && operands[1].type != 0 && t->op_key != 0) {
                // Which assignment operator it is. A class that declares none is given one
                // that copies, and one that moves unless it declares a copy constructor, a
                // move constructor or a destructor: an lvalue of the class is copied, and
                // anything else (a temporary, or a value a temporary is made of) is moved if
                // the class can. A class that declares its own: the one overload resolution
                // chooses, if it takes the value exactly and is no template; the ones the
                // class is still given beside its own are not candidates here.
                QualType self = canonical(s, operands[0].type) & ~kQualMask;
                u64 note = (u64{0xFFFFFFFFu} << 32) | kWhyClass;
                bool declares = false;
                bool can_move = false;
                bool templates = false;
                if (assignment_members(s, self, &declares, &can_move, &templates)) {
                    if (!declares && (!templates || (canonical(s, operands[1].type) & ~kQualMask) == self)) {
                        bool same = (canonical(s, operands[1].type) & ~kQualMask) == self;
                        bool is_class = canonical_type(s, operands[1].type).kind == TypeKind::Record;
                        // An lvalue of a class derived from it is copied too.
                        bool derived = false;
                        if (!same && is_class && operands[1].category == kLvalue) {
                            const Type sc = canonical_type(s, self);
                            const Type rc = canonical_type(s, operands[1].type);
                            Why base_why = Why::None;
                            if (!is_base_of(s, Entity{sc.a, sc.d}, Entity{rc.a, rc.d}, &derived, &base_why, 0)) derived = false;
                        }
                        if (operands[1].category == kLvalue && (same || derived)) {
                            note = (u64{0xFFFFFFFBu} << 32) | qt_index(self);
                        } else if (same || !is_class) {
                            note = (u64{can_move ? 0xFFFFFFFAu : 0xFFFFFFFBu} << 32) | qt_index(self);
                        } else {
                            // (An object of another class, that a constructor of the class makes
                            // a temporary of: that temporary is moved from, "Attribute =
                            // EVisibility::Visible" by TAttribute(const OtherType&). Not where the
                            // constructor is the copy one, given an lvalue of the class a conversion
                            // function returns.)
                            OverloadResult made = resolve_constructor(s, self, &operands[1], 1, true, false);
                            bool temporary = false;
                            if (made.kind == Overload::Chosen && made.decl != 0) {
                                QualType ctor = decl_type(s, made.decl, made.inst);
                                const Type ct = ctor != 0 && !is_unresolved(s, ctor) ? canonical_type(s, ctor) : Type{};
                                const Type first = ct.kind == TypeKind::Function && ct.c != 0 ? canonical_type(s, s->type_lists.data[ct.b]) : Type{};
                                temporary = !(first.kind == TypeKind::LValueRef && (canonical(s, first.a) & ~kQualMask) == self);
                            }
                            if (temporary) note = (u64{can_move ? 0xFFFFFFFAu : 0xFFFFFFFBu} << 32) | qt_index(self);
                        }
                    } else {
                        OverloadResult r = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::Equal), operands, 2, false);
                        // (A class that declares its copy or move assignment is given no
                        // other: what it declares is all there is to choose from, and the one
                        // chosen need not take the value exactly, "ObjectPtr = DerivedPointer".)
                        // (Or one that takes a value that is no object by standard conversions,
                        // "Outer = DerivedPointer" by operator=(UObject*): the copy and the move it
                        // is given would need a conversion of the class's own, which is worse.)
                        const TypeKind right_kind = canonical_type(s, operands[1].type).kind;
                        bool standard = r.kind == Overload::Chosen && r.worst == 2 && right_kind != TypeKind::Record && right_kind != TypeKind::Closure && r.user_operands == 0;
                        if (r.kind == Overload::Chosen && (r.worst == 1 || declares || standard) && !(s->p->decls.data[r.decl].flags & kDeclTemplated)) {
                            note = (u64{r.inst} << 32) | r.decl;
                        } else if (r.kind == Overload::Chosen && !(s->p->decls.data[r.decl].flags & kDeclTemplated) && r.decl != 0 &&
                                   (canonical(s, operands[1].type) & ~kQualMask) != self) {
                            // (Or one the class declares, given an object of another class that is
                            // not derived from it, where the class declares no constructor: the
                            // copy and the move it is given take only objects of itself, so are no
                            // candidates. "Planes = Source" by operator=(const FImagePlaneDesc&),
                            // Source being derived from FImagePlaneDesc.)
                            const Type sc = canonical_type(s, self);
                            const Type rc = canonical_type(s, operands[1].type);
                            bool derived = false;
                            Why base_why = Why::None;
                            u32 def = 0;
                            u32 env = 0;
                            Why why = Why::None;
                            // (A lambda's closure is derived from no class: "Visibility = [] { ... }" by
                            // operator=(TFunction<bool()>). Nor is a pointer or a number:
                            // "CachedDisplayName = *String" by RigVM's operator=(const FName&), FName
                            // made from the TCHAR pointer.)
                            bool related = rc.kind == TypeKind::Record && (!is_base_of(s, Entity{sc.a, sc.d}, Entity{rc.a, rc.d}, &derived, &base_why, 0) || derived);
                            bool constructs = !class_pattern(s, sc.a, sc.d, &def, &env, &why) || declares_constructor(s, def);
                            if (constructs && class_pattern(s, sc.a, sc.d, &def, &env, &why)) {
                                // (Or one whose constructors certainly make nothing of it: "Reverb =
                                // Settings.ReverbEffect", a TObjectPtr, by operator=(UReverbEffect*).)
                                // (A closure, a temporary of the class made of it, could become no other
                                // class first: only what takes it by standard conversions makes one.)
                                OverloadResult made = rc.kind == TypeKind::Closure ? constructors_by_standard(s, self, operands[1])
                                                                                   : resolve_constructor(s, self, &operands[1], 1, true, false);
                                constructs = !(made.kind == Overload::None || (made.kind == Overload::Unknown && made.why == kWhyNoCandidate));
                            }
                            if (!related && !constructs) note = (u64{r.inst} << 32) | r.decl;
                        }
                    }
                }
                s->callees.put(t->op_key, note);
            }
            if (quick.type != 0 && operands[1].type == 0 && t->op_key != 0 && right_node != 0 && s->p->nodes.data[right_node].kind == NodeKind::InitList) {
                // ("x = {}": a temporary the list makes, moved from if the class is given an
                // operator= that moves.)
                QualType self = canonical(s, operands[0].type) & ~kQualMask;
                bool declares = false;
                bool can_move = false;
                bool templates = false;
                if (assignment_members(s, self, &declares, &can_move, &templates) && !declares && !templates) {
                    s->callees.put(t->op_key, (u64{can_move ? 0xFFFFFFFAu : 0xFFFFFFFBu} << 32) | qt_index(self));
                }
            }
            if (quick.type != 0 || operands[1].type == 0) return quick;
            return operator_expr(t, op, kNameOperatorTok + static_cast<u32>(op), operands, 2, 0);
        }
        // To anything else, "=" is built in, whatever is assigned.
        Expr plain = operands[1];
        plain.type = operands[0].type;
        return builtin_binary(s, op, operands[0], plain);
    }
    if (operands[1].type == 0 && ca.kind == TypeKind::Record && !t->in_template && right_node != 0 && s->p->nodes.data[right_node].kind == NodeKind::InitList) {
        // "p += {dx, dy}": the class's operator that the list makes an argument for, a
        // parameter of a class the list makes an object of.
        Expr list = list_argument(t, right_node, depth + 1);
        if (!list.is_list) return unknown();
        Expr pair[2] = {operands[0], list};
        OverloadResult r = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(op), pair, 2, false);
        if (r.kind == Overload::Chosen && !(s->p->decls.data[r.decl].flags & kDeclTemplated)) {
            judge_chosen(t, r.decl);
            want_body(s, r.decl, r.inst);
            note_operator(t, r.decl, r.inst, kWhyNone);
            return r.value;
        }
        return unknown();
    }
    if (operands[1].type == 0) return unknown();
    return operator_expr(t, op, kNameOperatorTok + static_cast<u32>(op), operands, 2, 0);
}

Expr conditional_of(Sema* s, const Expr& a, const Expr& b, bool* invalid);

// Of two function types that differ in noexcept alone, the one that may throw (what a pointer to
// the other converts to); 0 if they are not so.
static QualType noexcept_composite(Sema* s, QualType a, QualType b) {
    const Type fa = canonical_type(s, a);
    const Type fb = canonical_type(s, b);
    if (fa.kind != TypeKind::Function || fb.kind != TypeKind::Function || ((fa.flags ^ fb.flags) & kTypeNoexcept) == 0) return 0;
    QualType plain_a = type_without_noexcept(s, a & ~kQualMask);
    if (plain_a != type_without_noexcept(s, b & ~kQualMask)) return 0;
    return plain_a;
}

Expr conditional_expr(Typer* t, const Node& n, u32 depth) {
    Sema* s = t->s;
    u32 yes = s->p->nodes.data[n.first].next;
    u32 no = yes != 0 ? s->p->nodes.data[yes].next : 0;
    if (yes != 0 && no == 0 && s->p->nodes.data[yes].kind != NodeKind::Throw) {
        // GNU's "a ?: b": a's value if it is true, else b.
        Expr a = type_expr(t, n.first, depth + 1);
        Expr b = type_expr(t, yes, depth + 1);
        if (a.type == 0 || b.type == 0) return unknown();
        // (In C++, of two lvalues of one type, one of the two objects: "f() ?: x" may be
        // incremented, as clang has it.)
        bool one_of_two = !s->p->lang_c && a.category != kPrvalue && a.category == b.category &&
                          (canonical(s, a.type) & ~kQualMask) == (canonical(s, b.type) & ~kQualMask);
        if (!one_of_two) a = prvalue(decayed(s, a));
        bool invalid = false;
        Expr e = conditional_of(s, a, b, &invalid);
        if (invalid) t->invalid = true;
        return e;
    }
    if (yes == 0 || no == 0) return unknown();
    bool throw_yes = s->p->nodes.data[yes].kind == NodeKind::Throw;
    bool throw_no = s->p->nodes.data[no].kind == NodeKind::Throw;
    if (throw_yes && throw_no) return prvalue(type_builtin(s, Builtin::Void));
    // A throw operand takes the type and category of the other one ([expr.cond]/2).
    if (throw_yes || throw_no) return type_expr(t, throw_yes ? no : yes, depth + 1);
    Expr a = type_expr(t, yes, depth + 1);
    Expr b = type_expr(t, no, depth + 1);
    if (a.type != 0 && b.type != 0 && !is_unresolved(s, a.type) && !is_unresolved(s, b.type) &&
        (canonical_type(s, a.type).kind == TypeKind::Vector || canonical_type(s, b.type).kind == TypeKind::Vector)) {
        // A vector for the condition: the vector the operands are (a number is a vector of it).
        Expr c = type_expr(t, n.first, depth + 1);
        if (c.type != 0 && !is_unresolved(s, c.type) && canonical_type(s, c.type).kind == TypeKind::Vector) {
            QualType va = canonical(s, a.type) & ~kQualMask;
            QualType vb = canonical(s, b.type) & ~kQualMask;
            bool ya = canonical_type(s, va).kind == TypeKind::Vector;
            bool yb = canonical_type(s, vb).kind == TypeKind::Vector;
            if (ya && yb) return va == vb ? prvalue(va) : unknown();
            if (ya || yb) return prvalue(ya ? va : vb);
            return unknown();
        }
    }
    bool invalid = false;
    Expr e = conditional_of(s, a, b, &invalid);
    if (invalid) t->invalid = true;
    return e;
}

// "c ? a : b" for an `a` and a `b` of these types and categories. *invalid is set where
// that is ill-formed, as far as is seen.
Expr conditional_of(Sema* s, const Expr& a, const Expr& b, bool* invalid) {
    if (a.type == 0 || b.type == 0) return unknown();
    QualType ta = canonical(s, a.type);
    QualType tb = canonical(s, b.type);
    const Type ca = type_of(s, ta);
    const Type cb = type_of(s, tb);
    // Two lvalues, or two xvalues, of one type: one of it too. If only the qualifiers differ, it
    // has those of both.
    if ((ta & ~kQualMask) == (tb & ~kQualMask) && a.category == b.category && a.category != kPrvalue) {
        u32 qa = qt_quals(ta);
        u32 qb = qt_quals(tb);
        if ((qa | qb) == qa || (qa | qb) == qb) {
            Expr e = lvalue(ta | tb);
            e.category = a.category;
            e.bit_width = a.bit_width != 0 ? a.bit_width : b.bit_width;
            return e;
        }
    }
    if (ca.kind == TypeKind::Array && cb.kind == TypeKind::Array && a.category == b.category && a.category != kPrvalue) {
        // (Two arrays of one shape whose elements differ in their qualifiers alone, "c ? a :
        // std::as_const(a)" of an int[2][2]: one of the more qualified, if it is.)
        QualType ea = ta;
        QualType eb = tb;
        for (u32 steps = 0; steps < 8; ++steps) {
            const Type xa = type_of(s, ea);
            const Type xb = type_of(s, eb);
            if (xa.kind != TypeKind::Array || xb.kind != TypeKind::Array || xa.b != xb.b || ((xa.flags ^ xb.flags) & kTypeIncomplete) != 0) break;
            ea = canonical(s, xa.a);
            eb = canonical(s, xb.a);
        }
        u32 qa = qt_quals(ea);
        u32 qb = qt_quals(eb);
        if (type_of(s, ea).kind != TypeKind::Array && (ea & ~kQualMask) == (eb & ~kQualMask) && ((qa | qb) == qa || (qa | qb) == qb)) {
            Expr e = lvalue((qa | qb) == qa ? ta : tb);
            e.category = a.category;
            return e;
        }
    }
    if (ca.kind == TypeKind::Closure && cb.kind == TypeKind::Closure && (ta & ~kQualMask) != (tb & ~kQualMask)) {
        // Two lambdas that capture nothing, of one function type: a pointer to that function,
        // each converted, "c ? [](UObject* o) { ... } : [](UObject* o) { ... }".
        QualType fa = closure_function_type(s, ta);
        QualType fb = closure_function_type(s, tb);
        if (fa != 0 && fb != 0 && canonical(s, fa) == canonical(s, fb)) return prvalue(type_pointer(s, canonical(s, fa) & ~kQualMask));
        return unknown();
    }
    if (ca.kind == TypeKind::Record || cb.kind == TypeKind::Record) {
        // The same class, and not two glvalues of one kind: a value of it, with the
        // qualifiers of the more qualified of the two.
        u32 qa = qt_quals(ta);
        u32 qb = qt_quals(tb);
        if ((ta & ~kQualMask) == (tb & ~kQualMask) && ((qa | qb) == qa || (qa | qb) == qb)) return prvalue(ta | tb);
        // A class and something that is not one ("p ? p->name() : kNone", "c ? nullptr : x"):
        // a value of the class, if a constructor of it that is not explicit takes the other
        // and the class has no conversion function that could turn it into the other instead.
        if (ca.kind != cb.kind) {
            bool first = ca.kind == TypeKind::Record;
            const Expr& object = first ? a : b;
            const Expr& other = first ? b : a;
            const Type co = first ? cb : ca;
            QualType cls = (first ? ta : tb) & ~kQualMask;
            bool simple = co.kind == TypeKind::Builtin || co.kind == TypeKind::Enum || co.kind == TypeKind::Pointer || co.kind == TypeKind::Array || co.kind == TypeKind::Vector;
            if (co.kind == TypeKind::Builtin && co.builtin == Builtin::Void) simple = false;
            Expr converted = {};
            // (Nothing but a std::nullptr_t converts to one: a class whose one conversion is to
            // anything else cannot become the other, "p ? *p : nullptr".)
            int converts = simple ? class_scalar_conversion(s, object, false, &converted) : -1;
            if (converts == 1 && co.kind == TypeKind::Builtin && co.builtin == Builtin::NullPtr) {
                const Type to = canonical_type(s, converted.type);
                if (!(to.kind == TypeKind::Builtin && to.builtin == Builtin::NullPtr)) converts = 0;
            }
            if (converts == 1 && other.is_null && co.kind == TypeKind::Builtin && co.builtin != Builtin::NullPtr && converted.type != 0 &&
                canonical_type(s, converted.type).kind == TypeKind::Pointer) {
                // (A pointer does not become the integer 0 is: "c ? Obj.TreeAsset : NULL" of a
                // TObjectPtr, which is made from the null pointer constant instead.)
                converts = 0;
            }
            // (A lambda's object, which converts to no class: "c ? MoveTemp(Lambda) : TUniqueFunction<...>(...)"
            // is a TUniqueFunction made from it.)
            if (co.kind == TypeKind::Closure) converts = 0;
            // (Nor does a number become an enumeration: "p == nullptr ? INDEX_NONE : *p" of an ID
            // that converts to int is an ID made from the enumerator.)
            if (converts == 1 && co.kind == TypeKind::Enum && converted.type != 0 && (canonical(s, converted.type) & ~kQualMask) != (canonical(s, other.type) & ~kQualMask)) converts = 0;
            if (converts == 0) {
                OverloadResult r = resolve_constructor(s, cls, &other, 1, true, false);
                // (With the qualifiers the class operand has: "const T".)
                if (r.kind == Overload::Chosen) return prvalue(first ? ta : tb);
            } else if (converts == 1 && converted.type != 0 && (canonical(s, converted.type) & ~kQualMask) == (canonical(s, other.type) & ~kQualMask)) {
                // The class converts to the other's very type, and is not made from it: a
                // value of that type ("c ? v : rtm::quat_identity()", whose class converts to
                // the vector quatf).
                OverloadResult r = resolve_constructor(s, cls, &other, 1, true, false);
                bool not_made = r.kind == Overload::None || (r.kind == Overload::Unknown && r.why == kWhyNoCandidate);
                if (not_made) return prvalue(canonical(s, other.type) & ~kQualMask);
                // (Made from it too: each converts to the other, which is ill-formed, [expr.cond]/4;
                // "std::common_type_t<const T*, TNotNull<const T*>>" is no type.)
                if (r.kind == Overload::Chosen) {
                    *invalid = true;
                    return unknown();
                }
            } else if (converts == 1 && converted.type != 0 && co.kind == TypeKind::Pointer && canonical_type(s, converted.type).kind == TypeKind::Pointer) {
                // The class converts to a pointer the other's pointer type is made from (a base
                // class's, or more qualified), and is not made from it: a value of that type,
                // "std::common_type_t<const UObject*, TNotNull<UScriptStruct*>>".
                Expr pointer = prvalue(canonical(s, converted.type) & ~kQualMask);
                bool common_invalid = false;
                Expr common = conditional_of(s, pointer, other, &common_invalid);
                QualType wanted = decayed(s, other);
                if (!common_invalid && common.type != 0 && (canonical(s, common.type) & ~kQualMask) == (canonical(s, wanted) & ~kQualMask)) {
                    OverloadResult r = resolve_constructor(s, cls, &other, 1, true, false);
                    bool not_made = r.kind == Overload::None || (r.kind == Overload::Unknown && r.why == kWhyNoCandidate);
                    if (not_made) return prvalue(canonical(s, wanted) & ~kQualMask);
                    if (r.kind == Overload::Chosen) {
                        *invalid = true;
                        return unknown();
                    }
                }
                if (!common_invalid && common.type != 0 && (canonical(s, common.type) & ~kQualMask) == (canonical(s, pointer.type) & ~kQualMask)) {
                    // The class converts to a pointer to the other's base (or to void), which does
                    // not become the other's pointer: only the other can become the class, by a
                    // constructor, "c ? GeneratedClass : this" of a TObjectPtr<UClass>.
                    OverloadResult r = resolve_constructor(s, cls, &other, 1, true, false);
                    if (r.kind == Overload::Chosen) return prvalue(first ? ta : tb);
                }
            }
            if (co.kind == TypeKind::Pointer && converts == -1) {
                // (Of several conversion functions, "operator bool()" and "operator FValue*()",
                // none to the other's pointer: only the other can become the class, "c ? Ref :
                // FPoison::Get()" of a pointer to a class derived from FValue.)
                if (converts_by_function(s, cls, decayed(s, other)) == 0) {
                    OverloadResult r = resolve_constructor(s, cls, &other, 1, true, false);
                    if (r.kind == Overload::Chosen) return prvalue(first ? ta : tb);
                }
            }
        } else if ((ta & ~kQualMask) != (tb & ~kQualMask)) {
            // Two classes, neither a base of the other: a value of the one that is made from
            // the other, if only one of them is.
            bool derived = false;
            Why why = Why::None;
            if (!is_base_of(s, Entity{ca.a, ca.d}, Entity{cb.a, cb.d}, &derived, &why, 0)) return unknown();
            bool b_derived = derived;
            if (!is_base_of(s, Entity{cb.a, cb.d}, Entity{ca.a, ca.d}, &derived, &why, 0)) return unknown();
            bool a_derived = derived;
            if (a_derived || b_derived) {
                // One class a base of the other: the derived operand becomes the base, [expr.cond]/4.
                // Of two lvalues an lvalue (of two xvalues an xvalue), else a value of the base, if
                // the base is at least as qualified. ("b ? Id : MakeNullPtr()", the null type derived
                // from the ID.)
                QualType base = a_derived ? tb : ta;
                QualType from = a_derived ? ta : tb;
                if ((qt_quals(from) & ~qt_quals(base) & (kQualConst | kQualVolatile)) != 0) return unknown();
                if (a.category == kLvalue && b.category == kLvalue) return lvalue(base);
                Expr out = prvalue(base);
                if (a.category == kXvalue && b.category == kXvalue) out.category = kXvalue;
                return out;
            }
            // An operand a conversion function gives an lvalue of the other's class (at most as
            // qualified), the other an lvalue: that lvalue's type, [expr.cond]/4.1 ("c ? const proxy& :
            // const int_wrapper&", the proxy's "operator Element&() const"). The other way
            // round no such conversion: it is the one.
            if (a.category == kLvalue || b.category == kLvalue) {
                auto gives_lvalue_of = [&](const Expr& from, QualType to) {
                    u32 found_inst = 0;
                    u32 fn = class_conversion_to_base(s, from.type, to & ~kQualMask, (qt_quals(canonical(s, from.type)) & kQualConst) != 0, &found_inst);
                    if (fn == 0) return false;
                    QualType target = conversion_target(s, fn, found_inst);
                    if (target == 0 || is_unresolved(s, target)) return false;
                    const Type rt = canonical_type(s, target);
                    if (rt.kind != TypeKind::LValueRef) return false;
                    QualType held = canonical(s, rt.a);
                    return (held & ~kQualMask) == (to & ~kQualMask) && (qt_quals(held) & ~qt_quals(to)) == 0;
                };
                bool a_to_b = b.category == kLvalue && gives_lvalue_of(a, tb);
                bool b_to_a = a.category == kLvalue && gives_lvalue_of(b, ta);
                if (a_to_b != b_to_a) return lvalue(a_to_b ? tb : ta);
            }
            OverloadResult to_a = resolve_constructor(s, ta & ~kQualMask, &b, 1, true, false);
            OverloadResult to_b = resolve_constructor(s, tb & ~kQualMask, &a, 1, true, false);
            bool not_a = to_a.kind == Overload::None || (to_a.kind == Overload::Unknown && to_a.why == kWhyNoCandidate);
            bool not_b = to_b.kind == Overload::None || (to_b.kind == Overload::Unknown && to_b.why == kWhyNoCandidate);
            if (to_a.kind == Overload::Chosen && not_b) return prvalue(ta);
            if (to_b.kind == Overload::Chosen && not_a) return prvalue(tb);
            // (Each made from the other, "c ? tuple<const int&>{} : tuple<int>{}": ill-formed,
            // [expr.cond]/4.)
            if (to_a.kind == Overload::Chosen && to_b.kind == Overload::Chosen) *invalid = true;
            if (not_a && not_b) {
                // Neither converts to the other, [expr.cond]/6: the built-in operator of the types each
                // converts to is what is chosen, "c ? c1 : c2" of two classes whose one conversion is to int.
                Expr from_a = {};
                Expr from_b = {};
                if (class_scalar_conversion(s, a, false, &from_a) == 1 && class_scalar_conversion(s, b, false, &from_b) == 1 && from_a.type != 0 && from_b.type != 0 &&
                    !is_unresolved(s, from_a.type) && !is_unresolved(s, from_b.type)) {
                    const Type fa = canonical_type(s, from_a.type);
                    const Type fb = canonical_type(s, from_b.type);
                    if ((is_arithmetic(fa) || fa.kind == TypeKind::Enum) && (is_arithmetic(fb) || fb.kind == TypeKind::Enum)) {
                        return conditional_of(s, prvalue(canonical(s, from_a.type) & ~kQualMask), prvalue(canonical(s, from_b.type) & ~kQualMask), invalid);
                    }
                }
            }
        }
        return unknown();
    }
    if (ca.kind == TypeKind::Builtin && ca.builtin == Builtin::Void && cb.kind == TypeKind::Builtin && cb.builtin == Builtin::Void) {
        return prvalue(type_builtin(s, Builtin::Void));
    }
    QualType da = decayed(s, a);
    QualType db = decayed(s, b);
    if (da == db) return prvalue(da);
    const Type pa = canonical_type(s, da);
    const Type pb = canonical_type(s, db);
    if (pa.kind == TypeKind::Enum || pb.kind == TypeKind::Enum) {
        // Two different types, one an enum: numbers if neither is scoped.
        if (is_scoped_enum(s, pa) || is_scoped_enum(s, pb)) return unknown();
    }
    if ((is_arithmetic(pa) || pa.kind == TypeKind::Enum) && (is_arithmetic(pb) || pb.kind == TypeKind::Enum)) {
        Builtin common = common_type(promoted(s, a), promoted(s, b));
        if (common == Builtin::None) return unknown();
        return prvalue(type_builtin(s, common));
    }
    if ((pa.kind == TypeKind::Complex || pb.kind == TypeKind::Complex) && (pa.kind == TypeKind::Complex || is_arithmetic(pa)) && (pb.kind == TypeKind::Complex || is_arithmetic(pb))) {
        // A complex number and a real or another complex one: the complex type of the two parts' usual arithmetic conversions.
        Builtin ea = pa.kind == TypeKind::Complex ? canonical_type(s, pa.a).builtin : promoted(s, a);
        Builtin eb = pb.kind == TypeKind::Complex ? canonical_type(s, pb.a).builtin : promoted(s, b);
        Builtin common = common_type(ea, eb);
        if (common == Builtin::None) return unknown();
        return prvalue(type_complex(s, type_builtin(s, common)));
    }
    // A pointer, or a pointer to a member ("c ? &T::f : 0", the safe-bool idiom), and a null
    // pointer constant.
    bool null_a = a.is_null || (pa.kind == TypeKind::Builtin && pa.builtin == Builtin::NullPtr);
    bool null_b = b.is_null || (pb.kind == TypeKind::Builtin && pb.builtin == Builtin::NullPtr);
    if ((pa.kind == TypeKind::Pointer || pa.kind == TypeKind::MemberPointer) && null_b) return prvalue(da);
    if ((pb.kind == TypeKind::Pointer || pb.kind == TypeKind::MemberPointer) && null_a) return prvalue(db);
    if (pa.kind == TypeKind::Pointer && pb.kind == TypeKind::Pointer) {
        // Pointers to different types: to the one type both point to with the qualifiers of
        // both, to void if one points to void, or to the base if one's class is the other's base.
        QualType to_a = canonical(s, pa.a);
        QualType to_b = canonical(s, pb.a);
        u32 quals = qt_quals(to_a) | qt_quals(to_b);
        const Type ca2 = type_of(s, to_a);
        const Type cb2 = type_of(s, to_b);
        if ((to_a & ~kQualMask) == (to_b & ~kQualMask)) return prvalue(type_pointer(s, (to_a & ~kQualMask) | quals));
        // (Functions that differ in noexcept: the one that may throw, [conv.fctptr].)
        if (QualType may_throw = noexcept_composite(s, to_a, to_b); may_throw != 0) return prvalue(type_pointer(s, may_throw | quals));
        if (ca2.kind == TypeKind::Builtin && ca2.builtin == Builtin::Void) return prvalue(type_pointer(s, (to_a & ~kQualMask) | quals));
        if (cb2.kind == TypeKind::Builtin && cb2.builtin == Builtin::Void) return prvalue(type_pointer(s, (to_b & ~kQualMask) | quals));
        if (ca2.kind == TypeKind::Record && cb2.kind == TypeKind::Record) {
            bool derived = false;
            Why why = Why::None;
            if (is_base_of(s, Entity{ca2.a, ca2.d}, Entity{cb2.a, cb2.d}, &derived, &why, 0) && derived) return prvalue(type_pointer(s, (to_a & ~kQualMask) | quals));
            derived = false;
            if (is_base_of(s, Entity{cb2.a, cb2.d}, Entity{ca2.a, ca2.d}, &derived, &why, 0) && derived) return prvalue(type_pointer(s, (to_b & ~kQualMask) | quals));
        }
        if (s->p->lang_c) {
            // C's compatible types: an enum and the integer type it is stored as, "c ? (enum
            // e*)q : (int*)p", to that integer type (the composite type, C11 6.2.7).
            if (ca2.kind == TypeKind::Enum && cb2.kind == TypeKind::Builtin && promoted(s, prvalue(to_a)) == cb2.builtin) return prvalue(type_pointer(s, (to_b & ~kQualMask) | quals));
            if (cb2.kind == TypeKind::Enum && ca2.kind == TypeKind::Builtin && promoted(s, prvalue(to_b)) == ca2.builtin) return prvalue(type_pointer(s, (to_a & ~kQualMask) | quals));
            // (Others, which C does not allow, are void pointers as clang makes them, with its
            // warning.)
            if (ca2.kind != TypeKind::Function && cb2.kind != TypeKind::Function) return prvalue(type_pointer(s, type_builtin(s, Builtin::Void) | quals));
        }
    }
    if (pa.kind == TypeKind::MemberPointer && pb.kind == TypeKind::MemberPointer && canonical(s, pa.b) == canonical(s, pb.b)) {
        // Pointers to members of one class that differ in the qualifiers of what they point to:
        // to the type with the qualifiers of both ([expr.type]/4, the composite pointer type).
        QualType to_a = canonical(s, pa.a);
        QualType to_b = canonical(s, pb.a);
        if ((to_a & ~kQualMask) == (to_b & ~kQualMask)) return prvalue(type_member_pointer(s, (to_a & ~kQualMask) | qt_quals(to_a) | qt_quals(to_b), canonical(s, pa.b)));
        if (QualType may_throw = noexcept_composite(s, to_a, to_b); may_throw != 0) return prvalue(type_member_pointer(s, may_throw | qt_quals(to_a) | qt_quals(to_b), canonical(s, pa.b)));
    }
    if (s->p->lang_c && ((ca.kind == TypeKind::Builtin && ca.builtin == Builtin::Void) || (cb.kind == TypeKind::Builtin && cb.builtin == Builtin::Void))) {
        // GNU C: one side void, "c ? abort() : 0": void.
        return prvalue(type_builtin(s, Builtin::Void));
    }
    return unknown();
}

// A type named in the tree.
QualType node_type(Typer* t, u32 type_node) {
    Sema* s = t->s;
    if (type_node == 0) return 0;
    const Node tn = s->p->nodes.data[type_node];
    if (tn.kind != NodeKind::Type) return 0;
    if (kw_at(s, tn.tok) == Kw::decltype_ && tok_is(s, tn.tok + 1, Tok::LParen) && skip_group(s, tn.tok + 1, tn.extra) == tn.extra) {
        // "decltype(x)(v)" in a body: x typed as the body's expressions are (a local, or a
        // member named by its class, "decltype(FStridedLayout::WordStride)").
        const u32* kept = s->p->decltypes.find(tn.tok);
        const Node operand = kept != nullptr && *kept != 0 ? s->p->nodes.data[*kept] : Node{};
        if (operand.kind == NodeKind::Name && operand.ref != 0) {
            const Decl& named = s->p->decls.data[operand.ref];
            // (A member named with a class template's instance, "decltype(FQuat4f::X)": its type
            // there, not the function's template arguments put for the class's parameters.)
            if (named.kind == DeclKind::Field && operand.extra != 0 && operand.extra < operand.tok) {
                QualType qualified = qualified_field_type(s, operand, t->env);
                if (qualified != 0) return qualified;
            }
            if (named.kind == DeclKind::Var || named.kind == DeclKind::Param || named.kind == DeclKind::Field) {
                QualType declared = expr_decl_type(s, operand.ref, t->body_inst != 0 ? t->env.inst : 0);
                if (declared != 0 && !is_unresolved(s, declared)) return declared;
            }
        }
    }
    // (In a lambda with "auto" parameters, a type may name them: read with this call's types.)
    u32 pushed = t->auto_count != 0 || t->auto_pack != 0 || t->own_value_count != 0 ? bind_auto_subs(t) : 0;
    QualType type = read_type_id(s, tn.tok, tn.extra, t->env);
    if (pushed != 0) s->pack_subs.truncate(s->pack_subs.count - pushed);
    if (type == 0 || is_unresolved(s, type)) return 0;
    return type;
}

// "TStringView(Range)": a class template named without arguments, which the arguments deduce
// (see deduce_class_arguments). 0 if not known.
QualType deduced_class(Typer* t, u32 type_node, u32 first_arg, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node tn = p->nodes.data[type_node];
    u32 key = 0;
    u32 owner = 0;
    if (tn.kind != NodeKind::Type || !read_class_template_name(s, tn.tok, tn.extra, t->env, &key, &owner)) return 0;
    Expr args[kMaxCallArgs] = {};
    u32 argc = 0;
    // ("T{a, b}": first as the list, for a constructor that takes a std::initializer_list; then
    // the list's elements, as the arguments of "T(a, b)" are.)
    if (first_arg != 0 && p->nodes.data[first_arg].kind == NodeKind::InitList && p->nodes.data[first_arg].next == 0) {
        if (p->nodes.data[first_arg].first != 0) {
            if (QualType listed = list_deduced_class(t, key, owner, first_arg, tn.tok, depth); listed != 0) return listed;
        }
        first_arg = p->nodes.data[first_arg].first;
    }
    // ("zip_view{std::forward<Rs>(rs)...}": a pack's elements, each an argument.)
    for (u32 arg = first_arg; arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::InitList || !typed_arguments(t, arg, args, &argc, depth)) return 0;
    }
    return deduce_class_arguments(s, key, owner, args, argc, tn.tok);
}

// Whether "TStringView(x)" certainly deduces nothing: no guide and no constructor of the class
// template takes the arguments.
bool deduced_class_fails(Typer* t, u32 type_node, u32 first_arg) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node tn = p->nodes.data[type_node];
    u32 key = 0;
    u32 owner = 0;
    if (tn.kind != NodeKind::Type || !read_class_template_name(s, tn.tok, tn.extra, t->env, &key, &owner)) return false;
    Expr args[kMaxCallArgs] = {};
    u32 argc = 0;
    for (u32 arg = first_arg; arg != 0; arg = p->nodes.data[arg].next) {
        if (argc == kMaxCallArgs || p->nodes.data[arg].kind == NodeKind::InitList) return false;
        if (p->nodes.data[arg].kind == NodeKind::Pack) {
            // ("C(r, declval<Args>()...)": an argument for each element.)
            PackUse use = {};
            if (!body_pack_use(t, arg, &use) || argc + use.count > kMaxCallArgs) return false;
            for (u32 i = 0; i < use.count; ++i) {
                u32 before = body_pack_begin(t, use, i);
                args[argc] = type_expr(t, p->nodes.data[arg].first, 1);
                body_pack_end(t, use, before);
                if (args[argc].type == 0 || is_unresolved(s, args[argc].type)) return false;
                ++argc;
            }
            continue;
        }
        args[argc] = type_expr(t, arg, 1);
        if (args[argc].type == 0 || is_unresolved(s, args[argc].type)) return false;
        ++argc;
    }
    return class_deduction_fails(s, key, owner, args, argc);
}

Expr cast_expr(Typer* t, const Node& n) {
    Sema* s = t->s;
    if (n.kind == NodeKind::Construct && n.first != 0 && kw_at(s, s->p->nodes.data[n.first].tok) == Kw::auto_) {
        // C++23's "auto(x)" and "auto{x}": a copy of x as a value, of x's type decayed.
        u32 arg = s->p->nodes.data[n.first].next;
        if (arg != 0 && s->p->nodes.data[arg].kind == NodeKind::InitList && s->p->nodes.data[arg].first == s->p->nodes.data[arg].last) arg = s->p->nodes.data[arg].first;
        if (arg == 0 || s->p->nodes.data[arg].next != 0) return unknown();
        Expr operand = type_expr(t, arg, 1);
        if (operand.type == 0 || is_unresolved(s, operand.type)) return unknown();
        return prvalue(decayed(s, operand));
    }
    QualType type = node_type(t, n.first);
    if (type == 0) type = deduced_class(t, n.first, s->p->nodes.data[n.first].next, 0);
    if (type == 0) return unknown();
    const Type c = canonical_type(s, type);
    if (c.kind == TypeKind::LValueRef) return lvalue(canonical(s, c.a));
    if (c.kind == TypeKind::RValueRef) {
        Expr e = lvalue(canonical(s, c.a));
        e.category = canonical_type(s, c.a).kind == TypeKind::Function ? kLvalue : kXvalue;
        return e;
    }
    // "A{a, b}" of an array of unknown bound: as many as the list makes.
    u32 operand = s->p->nodes.data[n.first].next;
    if (t->judging && n.kind == NodeKind::Construct && c.kind == TypeKind::Builtin && c.builtin == Builtin::Void && operand != 0 &&
        s->p->nodes.data[operand].next == 0 && s->p->nodes.data[operand].kind != NodeKind::InitList && s->p->nodes.data[operand].kind != NodeKind::Pack) {
        // ("void(e)", "decltype(void(T(x)))": valid where e is.)
        type_expr(t, operand, 1);
        if (t->invalid) return unknown();
    }
    if (t->judging && n.kind == NodeKind::Construct && (c.kind == TypeKind::Builtin || c.kind == TypeKind::Pointer || c.kind == TypeKind::Enum) &&
        !(c.kind == TypeKind::Builtin && c.builtin == Builtin::Void) && operand != 0 && s->p->nodes.data[operand].next == 0 &&
        s->p->nodes.data[operand].kind != NodeKind::InitList && s->p->nodes.data[operand].kind != NodeKind::Pack) {
        // ("bool(x)" of a class x: valid only by a conversion function, explicit ones too, as a
        // static_cast; function2's "decltype(bool(std::declval<T>()))" for a T with none.)
        Expr object = type_expr(t, operand, 1);
        if (t->invalid) return unknown();
        if (object.type != 0 && !is_unresolved(s, object.type) && canonical_type(s, object.type).kind == TypeKind::Record &&
            class_scalar_conversion_to(s, object, type) == 0) {
            t->invalid = true;
            return unknown();
        }
    }
    if (t->judging && n.kind == NodeKind::Construct && c.kind == TypeKind::Record) {
        // ("T(f())" where f returns void: no constructor takes a void, SFINAE's
        // "decltype(FBinaryValue(DeclVal<B>().MakeOwned()))" for a MakeOwned that returns nothing.)
        Expr given[kMaxCallArgs] = {};
        u32 count = 0;
        bool all_known = true;
        for (u32 arg = operand; arg != 0; arg = s->p->nodes.data[arg].next) {
            NodeKind kind = s->p->nodes.data[arg].kind;
            if (kind == NodeKind::InitList || kind == NodeKind::Pack || count == kMaxCallArgs) {
                all_known = false;
                continue;
            }
            Expr one = type_expr(t, arg, 1);
            if (one.type != 0 && !is_unresolved(s, one.type) && canonical_type(s, one.type).kind == TypeKind::Builtin &&
                canonical_type(s, one.type).builtin == Builtin::Void) {
                t->invalid = true;
                return unknown();
            }
            if (one.type == 0 || is_unresolved(s, one.type)) all_known = false;
            given[count++] = one;
        }
        // ("T(a, b)" that no constructor of T can take, every argument's type known: not valid,
        // "decltype(FCompositeBuffer(DeclVal<B>().MakeOwned()))" for a B that makes none.)
        if (all_known && count >= 1) {
            OverloadResult r = constructors_for(s, canonical(s, type) & ~kQualMask, given, count, false, false, true);
            if (r.kind == Overload::None) {
                t->invalid = true;
                return unknown();
            }
        }
    }
    if (c.kind == TypeKind::Array && (c.flags & kTypeIncomplete) && operand != 0 && s->p->nodes.data[operand].kind == NodeKind::InitList &&
        s->p->nodes.data[operand].next == 0) {
        PacksAside aside = packs_aside_begin(s);
        type = array_from_list(s, operand, t->env, type);
        packs_aside_end(s, aside);
    }
    // A value: without qualifiers unless it is a class or an array.
    QualType result = canonical(s, type);
    if (c.kind != TypeKind::Record && c.kind != TypeKind::Array) result &= ~kQualMask;
    return prvalue(result);
}

Expr new_expr(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    const Node n = s->p->nodes.data[node];
    u32 type_node = 0;
    for (u32 child = n.first; child != 0; child = s->p->nodes.data[child].next) {
        if (s->p->nodes.data[child].kind == NodeKind::Type) type_node = child;
    }
    if (type_node == 0) return unknown();
    const Node tn = s->p->nodes.data[type_node];
    // "new T[n]": the type up to its first array bound, which need not be a constant.
    u32 end = tn.extra;
    bool array = false;
    for (u32 tok = tn.tok; tok < tn.extra; ++tok) {
        Tok kind = tok_at(s, tok).kind;
        if (kind == Tok::Less) {
            u32 after = skip_template_args(s, tok);
            if (after != 0 && after <= tn.extra) {
                tok = after - 1;
                continue;
            }
        }
        if (kind == Tok::LParen) {
            tok = skip_group(s, tok, tn.extra) - 1;
            continue;
        }
        if (kind == Tok::LSquare && !(tok + 1 < tn.extra && tok_is(s, tok + 1, Tok::LSquare))) {
            end = tok;
            array = true;
            break;
        }
    }
    // (In a lambda with "auto" parameters, the type may name them, as in node_type.)
    u32 pushed = t->auto_count != 0 || t->auto_pack != 0 || t->own_value_count != 0 ? bind_auto_subs(t) : 0;
    QualType type = read_type_id(s, tn.tok, end, t->env);
    if (pushed != 0) s->pack_subs.truncate(s->pack_subs.count - pushed);
    if ((type == 0 || is_unresolved(s, type)) && !array) {
        // "new TLambdaHandler(Id, MoveTemp(Lambda))": a class template named without arguments,
        // which the initializer's arguments deduce.
        for (u32 child = s->p->nodes.data[type_node].next; child != 0; child = s->p->nodes.data[child].next) {
            const Node& init = s->p->nodes.data[child];
            if (init.kind == NodeKind::ParenInit) type = deduced_class(t, type_node, init.first, depth);
            if (init.kind == NodeKind::InitList) type = deduced_class(t, type_node, child, depth);
        }
    }
    if ((type == 0 || is_unresolved(s, type)) && !array && end == tn.tok + 1 && kw_at(s, tn.tok) == Kw::auto_) {
        // "new auto(x)": what "auto v(x)" would be.
        for (u32 child = s->p->nodes.data[type_node].next; child != 0; child = s->p->nodes.data[child].next) {
            const Node& init = s->p->nodes.data[child];
            u32 arg = init.kind == NodeKind::ParenInit ? init.first : init.kind == NodeKind::InitList ? init.first : 0;
            if (arg == 0 || s->p->nodes.data[arg].next != 0) continue;
            Expr e = type_expr(t, arg, depth + 1);
            if (e.type == 0 || is_unresolved(s, e.type)) continue;
            const Type c = canonical_type(s, e.type);
            type = canonical(s, e.type) & ~kQualMask;
            if (c.kind == TypeKind::Array) type = type_pointer(s, c.a);
            if (c.kind == TypeKind::Function) type = type_pointer(s, type);
        }
    }
    if (type == 0 || is_unresolved(s, type)) return unknown();
    if (array) {
        // Further bounds, "new T[n][3]", make the element an array of them, constants each, the
        // last the innermost.
        u32 opens[8] = {};
        u32 open_count = 0;
        for (u32 tok = skip_group(s, end, tn.extra); tok != tn.extra; tok = skip_group(s, tok, tn.extra)) {
            if (!tok_is(s, tok, Tok::LSquare) || open_count == 8) return unknown();
            opens[open_count++] = tok;
        }
        for (u32 i = open_count; i-- > 0;) {
            const u32* bound = s->p->bounds.find(opens[i]);
            Value v = {};
            Why why = Why::None;
            if (bound == nullptr || !eval_node(s, *bound, t->env, &v, &why) || (!v.is_unsigned && value_signed(v) <= 0)) return unknown();
            type = type_array(s, type, v.bits, false);
        }
    }
    // "new (x) T" where x is not a pointer to the memory: an operator new of the program's
    // takes x after the size ("new (Array) T", by Unreal's operator new(size_t, TArray&)).
    // It is found as a call "operator new(size, x)" would find it, and noted for the node.
    u32 placement = 0;
    for (u32 child = n.first; child != 0; child = s->p->nodes.data[child].next) {
        if (s->p->nodes.data[child].kind == NodeKind::NewPlacement) placement = child;
    }
    if (placement != 0 && s->p->nodes.data[placement].first != 0) {
        // (An array's, "new (Mem) T[n]": operator new[].)
        const u32 allocation = array ? kNameOperatorNewArray : kNameOperatorNew;
        Expr args[kMaxCallArgs] = {};
        u32 argc = 0;
        args[argc++] = prvalue(type_builtin(s, Builtin::ULongLong));
        bool typed = true;
        for (u32 arg = s->p->nodes.data[placement].first; arg != 0 && typed; arg = s->p->nodes.data[arg].next) {
            if (argc == kMaxCallArgs) {
                typed = false;
                break;
            }
            args[argc] = type_expr(t, arg, depth + 1);
            typed = args[argc++].type != 0;
        }
        TypeKind only = typed && argc == 2 ? canonical_type(s, args[1].type).kind : TypeKind::None;
        // (An operator new of the class's own, or a base's, before any other: every UObject
        // class has one that takes "EC_InternalUseOnlyConstructor, Outer, Name, Flags".)
        const Type made = canonical_type(s, type);
        u32 own = 0;
        u32 own_inst = 0;
        Why why = Why::None;
        Found in_class = typed && made.kind == TypeKind::Record ? lookup_in_class(s, made.a, made.d, allocation, &own, &own_inst, &why, 0) : Found::No;
        if (in_class == Found::Yes) {
            OverloadResult r = resolve_call(s, t->function, own, allocation, own_inst, nullptr, args, argc, false, nullptr, 0);
            if (r.kind == Overload::Chosen) note_callee(s, node_key(t, node), r.decl, r.inst);
        } else if (typed && in_class == Found::No && only != TypeKind::Pointer && only != TypeKind::Array) {
            OverloadResult r = resolve_call(s, t->function, 0, allocation, 0, nullptr, args, argc, true, nullptr, 0);
            if (r.kind == Overload::Chosen) note_callee(s, node_key(t, node), r.decl, r.inst);
        }
    } else if (placement == 0 && !array) {
        // "new T" of a class with an operator new of its own (or a base's): that one, given
        // the size alone.
        const Type made = canonical_type(s, type);
        u32 own = 0;
        u32 own_inst = 0;
        Why why = Why::None;
        if (made.kind == TypeKind::Record && lookup_in_class(s, made.a, made.d, kNameOperatorNew, &own, &own_inst, &why, 0) == Found::Yes) {
            Expr size = prvalue(type_builtin(s, Builtin::ULongLong));
            OverloadResult r = resolve_call(s, t->function, own, kNameOperatorNew, own_inst, nullptr, &size, 1, false, nullptr, 0);
            if (r.kind == Overload::Chosen) note_callee(s, node_key(t, node), r.decl, r.inst);
        }
    }
    {
        // "new T" of an abstract class: no object of one is made.
        const Type made = canonical_type(s, type);
        if (made.kind == TypeKind::Record && !t->in_template && s->unevaluated == 0 && !decl_is_dependent(s, made.a) &&
            class_is_abstract(s, canonical(s, type) & ~kQualMask)) {
            sema_report(s, n.tok, DiagSeverity::Error, DiagCode::AbstractClassObject);
        }
    }
    return prvalue(type_pointer(s, canonical(s, type)));
}

Expr type_expr_uncached_inner(Typer* t, u32 node, u32 depth);

// A fold expression: its operator between what is made so far and each element in turn. Over
// no elements: "void()" for a comma, true and false for "&&" and "||".
Expr fold_expr(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    FoldUse f = {};
    if (!body_fold_use(t, node, &f)) return unknown();
    Tok op = static_cast<Tok>(s->p->nodes.data[node].op);
    Expr made = f.first != 0 ? type_expr(t, f.first, depth + 1) : Expr{};
    bool have = f.first != 0;
    if (have && made.type == 0) return unknown();
    if (!have && f.use.count == 0) {
        if (op == Tok::Comma) return prvalue(type_builtin(s, Builtin::Void));
        if (op == Tok::AmpAmp || op == Tok::PipePipe) return prvalue(type_builtin(s, Builtin::Bool));
        return unknown();
    }
    for (u32 i = 0; i < f.use.count; ++i) {
        u32 before = body_pack_begin(t, f.use, f.left ? i : f.use.count - 1 - i);
        Expr one = type_expr(t, f.pattern, depth + 1);
        body_pack_end(t, f.use, before);
        if (one.type == 0) return unknown();
        if (!have) {
            made = one;
            have = true;
            continue;
        }
        Expr operands[2] = {f.left ? made : one, f.left ? one : made};
        TypeKind kinds[2] = {canonical_type(s, operands[0].type).kind, canonical_type(s, operands[1].type).kind};
        bool plain = kinds[0] != TypeKind::Record && kinds[0] != TypeKind::Enum && kinds[1] != TypeKind::Record && kinds[1] != TypeKind::Enum;
        if (op == Tok::Comma && plain) {
            made = operands[1];
            continue;
        }
        u64 key = t->op_key;
        t->op_key = 0;
        made = operator_expr(t, op, kNameOperatorTok + static_cast<u32>(op), operands, 2, 0);
        t->op_key = key;
        if (made.type == 0) return unknown();
    }
    return made;
}

// The operator being decided is the innermost one: an operand's own typing keeps its key apart.
Expr type_expr_uncached(Typer* t, u32 node, u32 depth) {
    u64 outer = t->op_key;
    u32 outer_tok = t->op_tok;
    t->op_key = 0;
    t->op_tok = 0;
    Expr e = type_expr_uncached_inner(t, node, depth);
    t->op_key = outer;
    t->op_tok = outer_tok;
    return e;
}

Expr type_expr_uncached_inner(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Number: {
            Expr e = number_type(s, n.tok);
            // (In C++, "2i" is std::complex_literals' where a literal operator "i" is found, and
            // GNU's imaginary number only where none is, as clang has it.)
            if (e.type != 0 && !p->lang_c && canonical_type(s, e.type).kind == TypeKind::Complex) {
                OverloadResult r = number_literal_operator(t, n, nullptr);
                if (r.kind == Overload::Chosen) return r.value;
            }
            if (e.type != 0) return e;
            OverloadResult r = number_literal_operator(t, n, nullptr);
            return r.kind == Overload::Chosen ? r.value : unknown();
        }
        case NodeKind::Char: return char_type(s, n.tok);
        case NodeKind::String: {
            Expr e = string_type(s, n);
            if (e.type == 0) e = function_name_type(t, n);
            return e.type != 0 ? e : literal_operator_expr(t, n);
        }
        case NodeKind::Bool: return prvalue(type_builtin(s, Builtin::Bool));
        case NodeKind::Nullptr: {
            // (GNU "__null": a null pointer constant of a pointer-sized integer type.)
            Expr e = prvalue(type_builtin(s, kw_at(s, n.tok) != Kw::nullptr_ ? Builtin::LongLong : Builtin::NullPtr));
            e.is_null = true;
            return e;
        }
        case NodeKind::This: {
            bool written_here = true;
            if (t->function != 0 && p->decls.data[t->function].kind == DeclKind::Var) {
                // (A variable's own initializer: not the "this" of a default member initializer of a class it makes an object of, "A a{};".)
                u32 stack[64] = {p->decls.data[t->function].init};
                u32 top = stack[0] != 0 ? 1 : 0;
                written_here = false;
                for (u32 steps = 0; top != 0 && steps < 4096 && !written_here; ++steps) {
                    u32 at = stack[--top];
                    if (at == node) {
                        written_here = true;
                        break;
                    }
                    if (p->nodes.data[at].next != 0 && top < 64 && at != p->decls.data[t->function].init) stack[top++] = p->nodes.data[at].next;
                    if (p->nodes.data[at].first != 0 && top < 64) stack[top++] = p->nodes.data[at].first;
                }
            }
            if (t->free_function && written_here && t->cls == 0 && !t->in_template && t->body_inst == 0 && s->unevaluated == 0) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::ThisOutsideMember);
            if (t->cls == 0 || !t->this_known) return unknown();
            QualType cls = t->this_type != 0 ? t->this_type : type_record(s, tag_key(s, t->cls), 0);
            // ("void f() volatile" and "void f() __restrict": the object's type is qualified; the pointer is "C *__restrict".)
            bool is_const = t->is_const;
            bool is_restrict = t->is_restrict;
            // ("[*this]": the lambda has a copy of the object, which it sees const unless the lambda is mutable, and no
            // longer "__restrict".)
            for (u32 i = t->lambda_count; i > 0; --i) {
                u32 lambda = t->lambdas[i - 1];
                u32 open = p->nodes.data[lambda].tok;
                u32 close = skip_group(s, open, p->toks.count);
                bool copies = false;
                for (u32 tok = open + 1; tok + 1 < close && !copies; ++tok) copies = tok_is(s, tok, Tok::Star) && kw_at(s, tok + 1) == Kw::this_;
                if (!copies) continue;
                if (!lambda_is_mutable(s, lambda)) is_const = true;
                is_restrict = false;
                break;
            }
            QualType pointer = type_pointer(s, cls | (is_const ? u32{kQualConst} : 0u) | (t->is_volatile ? u32{kQualVolatile} : 0u));
            return prvalue(is_restrict ? pointer | kQualRestrict : pointer);
        }
        case NodeKind::Paren: {
            if (n.first == 0) return unknown();
            return type_expr(t, n.first, depth + 1);
        }
        case NodeKind::Extension: {
            if (n.first == 0) return unknown();
            Expr operand = type_expr(t, n.first, depth + 1);
            if (kw_at(s, n.tok) == Kw::extension) return operand;
            // "__real__ z", "__imag__ z": a part of a complex number, an lvalue where z is one;
            // of a real number, the number itself and zero.
            if (operand.type == 0) return unknown();
            const Type oc = canonical_type(s, operand.type);
            if (oc.kind == TypeKind::Complex) {
                QualType part = canonical(s, oc.a) | qt_quals(canonical(s, operand.type));
                return operand.category == kLvalue ? lvalue(part) : prvalue(part & ~kQualMask);
            }
            if (!is_arithmetic(oc)) return unknown();
            return kw_at(s, n.tok) == Kw::real && operand.category == kLvalue ? operand : prvalue(canonical(s, operand.type) & ~kQualMask);
        }
        default: break;
    }
    switch (n.kind) {
        case NodeKind::Name: return name_expr(t, node, n, depth);
        case NodeKind::Member: return member_expr(t, n, depth);
        case NodeKind::Call: return call_expr(t, node, n, depth);
        case NodeKind::Lambda: {
            // Its object, of a class of its own. What calling it returns is worked out here,
            // where its body's names mean what they do.
            closure_result(t, node);
            if (t->function != 0 && s->lambda_functions.find(node) == nullptr) {
                // (The function it is written in: a variable's initializer is typed as the
                // variable's, a nested lambda's body as the function's.)
                u32 function = t->function;
                if (p->decls.data[function].kind == DeclKind::Field) {
                    // (A member's default initializer typed for a constructor the class does not
                    // declare: the member, which its lambda's name is in.)
                } else if (p->decls.data[function].kind != DeclKind::Function) {
                    u32 sc = p->decls.data[function].scope;
                    function = 0;
                    for (u32 steps = 0; sc != 0 && function == 0 && steps < 256; ++steps, sc = p->scopes.data[sc].parent) {
                        const Scope& scope = p->scopes.data[sc];
                        if (scope.kind == ScopeKind::Function && scope.reserved != kScopeOfLambda && scope.owner != 0 &&
                            p->decls.data[scope.owner].kind == DeclKind::Function) {
                            function = scope.owner;
                        }
                    }
                }
                u64 inside = t->lambda_count != 0 ? u64{t->lambdas[t->lambda_count - 1]} : 0;
                // (In no function: a variable of a namespace's initializer, the variable itself.
                // One declared static may have its name in another file too: what its lambda's
                // closure is an argument of is then this file's alone, which the generator says.)
                const Decl& site = p->decls.data[t->function];
                const DeclSyntax* site_sx = site.kind == DeclKind::Var ? syntax_or_null(s, t->function) : nullptr;
                // (Or a static data member's definition, outside its class, "Cmd Reg::C(...)", or
                // in it, "constexpr static auto ShouldChooseDefault = [](...) {...};", of a class
                // that is not a template's.)
                const Scope& site_scope = p->scopes.data[site.scope];
                bool static_member = site_scope.kind == ScopeKind::Class && site_scope.owner != 0 &&
                                     !(p->decls.data[site_scope.owner].flags & kDeclTemplated) && !decl_is_dependent(s, site_scope.owner);
                if (function == 0 && inside == 0 && site_sx != nullptr && !(site.flags & (kDeclLocal | kDeclTemplated)) &&
                    (site_scope.kind == ScopeKind::Namespace || static_member) && t->body_inst == 0) {
                    function = t->function;
                }
                // (Or a static data member of a class template's instance, typed in that instance,
                // "inline static const FExternImpl Instance = { .GetInfo = +[](...) {...} };":
                // its closure is that instance's.)
                bool instance_member = site_scope.kind == ScopeKind::Class && site_scope.owner != 0 && (p->decls.data[site_scope.owner].flags & kDeclTemplated);
                if (function == 0 && inside == 0 && site_sx != nullptr && !(site.flags & kDeclLocal) && instance_member && t->body_inst != 0) {
                    function = t->function;
                }
                // (Or a variable template's specialization, "template <int X> constexpr auto F = [](...) {...};":
                // its closure is that instance's.)
                bool of_variable_template = t->body_inst != 0 && s->insts.data[t->body_inst].tmpl != 0 &&
                                            p->decls.data[s->insts.data[t->body_inst].tmpl].kind == DeclKind::VarTemplate && site.kind == DeclKind::Var;
                if (function == 0 && inside == 0 && site_sx != nullptr && !(site.flags & kDeclLocal) && site_scope.kind == ScopeKind::Namespace && of_variable_template) {
                    function = t->function;
                }
                // (Or a concept's requires-expression, "requires(const T& o) { [](...) {}(o); }":
                // its closure is the concept's, in the instance it is judged for.)
                if (function == 0 && inside == 0 && site.kind == DeclKind::Concept) function = t->function;
                if (function == 0 && inside != 0) {
                    // (A lambda in the body of one in such an initializer: named, as that one is,
                    // with the variable, counted through its whole initializer.)
                    const u64* outer = s->lambda_functions.find(inside);
                    if (outer != nullptr && p->decls.data[static_cast<u32>(*outer & 0xFFFFFFFFu)].kind == DeclKind::Var) function = static_cast<u32>(*outer & 0xFFFFFFFFu);
                }
                if (function != 0) s->lambda_functions.put(node, function | (inside << 32));
            }
            return prvalue(type_closure(s, node, t->body_inst, closure_bind(t, node)));
        }
        case NodeKind::Subscript: {
            u32 index_node = p->nodes.data[n.first].next;
            Expr comma_index = {};
            if (index_node != 0 && p->nodes.data[index_node].next != 0 && !p->lang_c) {
                // "a[b, c]" of a pointer or an array: the comma operator, so the last index, as
                // before C++23 ([expr.sub]; GCC and MSVC go on reading it so). The others are evaluated.
                Expr base = type_expr(t, n.first, depth + 1);
                if (base.type != 0 && !is_unresolved(s, base.type)) {
                    TypeKind bk = canonical_type(s, base.type).kind;
                    if (bk == TypeKind::Pointer || bk == TypeKind::Array) {
                        bool objects = false;
                        for (u32 k = index_node; k != 0 && p->nodes.data[k].next != 0; k = p->nodes.data[k].next) {
                            Expr lead = type_expr(t, k, depth + 1);
                            if (lead.type == 0 || is_unresolved(s, lead.type)) return unknown();
                            TypeKind lk = canonical_type(s, lead.type).kind;
                            objects = objects || lk == TypeKind::Record || lk == TypeKind::Enum;
                        }
                        index_node = n.last;
                        if (objects) {
                            // (Two indices, the first of a class: its operator comma, if there is one.)
                            u32 lead_node = p->nodes.data[n.first].next;
                            if (p->nodes.data[lead_node].next != n.last) return unknown();
                            Expr operands[2] = {type_expr(t, lead_node, depth + 1), type_expr(t, n.last, depth + 1)};
                            if (operands[1].type == 0) return unknown();
                            OverloadResult r = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::Comma), operands, 2, false);
                            if (r.kind == Overload::Chosen) {
                                judge_chosen(t, r.decl);
                                note_callee(s, node_key(t, node), r.decl, r.inst);
                                comma_index = r.value;
                            } else if (r.kind != Overload::None) {
                                return unknown();
                            }
                        }
                    }
                }
            }
            if (index_node == 0 || p->nodes.data[index_node].next != 0) {
                // "m[i, j]" and "m[]": an operator[] of the object's class that takes as many
                // (C++23), mdspan's.
                Expr object = type_expr(t, n.first, depth + 1);
                if (object.type == 0 || t->in_template) return unknown();
                const Type oc = canonical_type(s, object.type);
                if (oc.kind != TypeKind::Record) return unknown();
                Expr args[kMaxCallArgs] = {};
                u32 at = 0;
                for (u32 a = index_node; a != 0; a = p->nodes.data[a].next) {
                    if (p->nodes.data[a].kind == NodeKind::InitList || !typed_arguments(t, a, args, &at, depth)) return unknown();
                }
                u32 found = 0;
                u32 inst = 0;
                Why why = Why::None;
                if (lookup_in_class(s, oc.a, oc.d, kNameOperatorSubscript, &found, &inst, &why, 0) != Found::Yes) return unknown();
                OverloadResult r = resolve_call(s, t->function, found, kNameOperatorSubscript, inst, &object, args, at, false, nullptr, 0);
                if (r.kind != Overload::Chosen) return unknown();
                judge_chosen(t, r.decl);
                note_callee(s, node_key(t, node), r.decl, r.inst);
                return r.value;
            }
            Expr object = type_expr(t, n.first, depth + 1);
            Expr index = comma_index.type != 0 ? comma_index : type_expr(t, index_node, depth + 1);
            if (object.type == 0) return unknown();
            const Type oc = canonical_type(s, object.type);
            if (oc.kind == TypeKind::Record && index.type == 0 && !t->in_template && p->nodes.data[index_node].kind == NodeKind::InitList) {
                // "m[{a, b}]": the operator[] the list makes an argument for (fTetWild's
                // "map_edge_to_intersecting_point[{{v1_id, v2_id}}]").
                Expr list = list_argument(t, index_node, depth + 1);
                if (!list.is_list) return unknown();
                Expr operands[2] = {object, list};
                OverloadResult r = resolve_operator(s, t->function, kNameOperatorSubscript, operands, 2, false);
                if (r.kind != Overload::Chosen) return unknown();
                note_callee(s, node_key(t, node), r.decl, r.inst);
                return r.value;
            }
            if (oc.kind == TypeKind::Record) {
                if (t->in_template && index.type == 0) return unknown();
                // (The function chosen is kept by the node, for whoever generates the call.)
                Expr quick = member_operator(s, Entity{oc.a, oc.d}, qt_quals(canonical(s, object.type)), kNameOperatorSubscript, 1, node_key(t, node));
                // (Which function it is may not be told by that, though what it returns is: two
                // that differ in what they take. Then it is chosen below, for the generator.)
                const u64* chosen_fn = s->callees.find(node_key(t, node));
                bool chosen = chosen_fn != nullptr;
                if (quick.type != 0 && chosen) judge_chosen(t, static_cast<u32>(*chosen_fn));
                if ((quick.type != 0 && chosen) || index.type == 0) return quick;
                u32 own = 0;
                u32 own_inst = 0;
                Why why = Why::None;
                Found has_own = lookup_in_class(s, oc.a, oc.d, kNameOperatorSubscript, &own, &own_inst, &why, 0);
                if (has_own != Found::No) {
                    Expr operands[2] = {object, index};
                    OverloadResult r = resolve_operator(s, t->function, kNameOperatorSubscript, operands, 2, false);
                    if (r.kind != Overload::Chosen) {
                        // (A static operator[] (C++23) takes no object: called with the index alone.)
                        OverloadResult as_member = resolve_call(s, t->function, own, kNameOperatorSubscript, own_inst, &object, &index, 1, false, nullptr, 0);
                        if (as_member.kind == Overload::Chosen) r = as_member;
                    }
                    if (r.kind == Overload::Chosen) {
                        judge_chosen(t, r.decl);
                        note_callee(s, node_key(t, node), r.decl, r.inst);
                    }
                    // (Where validity is judged: none of its operator[] takes the index, and no
                    // conversion function makes it a pointer for the built-in one. view_interface's
                    // "template <random_access_range R = D> operator[]" of a view that is none.)
                    Expr pointer = {};
                    if (r.kind == Overload::None && t->judging && class_scalar_conversion(s, object, false, &pointer) == 0) t->invalid = true;
                    return r.kind == Overload::Chosen || r.kind == Overload::AllReturn ? r.value : quick.type != 0 ? quick : unknown();
                }
                // A class with no operator[] of its own: "[]" is built in, of what its one
                // conversion function to a pointer gives, "operator T*()" (rcScopedDelete).
                Expr converted = {};
                if (t->in_template || class_scalar_conversion(s, object, false, &converted) != 1) return unknown();
                if (canonical_type(s, converted.type).kind == TypeKind::Pointer) {
                    object = converted;
                } else {
                    // ("t[u]" of a number's class and a pointer's: "u[t]", the index the object.)
                    Expr other = index;
                    if (index.type != 0 && canonical_type(s, index.type).kind == TypeKind::Record && class_scalar_conversion(s, index, false, &other) != 1) return unknown();
                    if (other.type == 0 || canonical_type(s, decayed(s, other)).kind != TypeKind::Pointer) return unknown();
                    object = other;
                    index = converted;
                }
            }
            // (operator[] is a member: of an array or a pointer, "[]" is built in whatever
            // the index is, an enum too. An index that is an object is what its class's one
            // conversion function to a number or an enum gives.)
            if (index.type != 0 && canonical_type(s, index.type).kind == TypeKind::Record) {
                Expr converted = {};
                if (class_scalar_conversion(s, index, false, &converted) != 1) return unknown();
                index = converted;
            }
            if (index.type == 0) return unknown();
            // "v[i]" of a vector (GNU vector_size): one of its elements.
            if (oc.kind == TypeKind::Vector && promoted(s, index) != Builtin::None && !is_floating(promoted(s, index))) {
                Expr element = lvalue(canonical(s, oc.a) | qt_quals(canonical(s, object.type)));
                element.category = object.category == kLvalue ? kLvalue : kXvalue;
                return element;
            }
            // "i[p]" is "p[i]".
            if ((oc.kind == TypeKind::Builtin || oc.kind == TypeKind::Enum) && canonical_type(s, decayed(s, index)).kind == TypeKind::Pointer) {
                Expr swap = object;
                object = index;
                index = swap;
            }
            const Type pc = canonical_type(s, decayed(s, object));
            if (pc.kind != TypeKind::Pointer || promoted(s, index) == Builtin::None || is_floating(promoted(s, index))) return unknown();
            Expr e = lvalue(canonical(s, pc.a));
            // An element of an array that is not an lvalue is not one either.
            if (canonical_type(s, object.type).kind == TypeKind::Array && object.category == kPrvalue) e.category = kXvalue;
            if (canonical_type(s, object.type).kind == TypeKind::Array && object.category == kXvalue) e.category = kXvalue;
            return e;
        }
        case NodeKind::Unary: {
            if (n.first == 0) return unknown();
            t->op_key = node_key(t, node);
            t->op_tok = n.tok;
            Expr e = unary_expr(t, n, depth);
            t->op_key = 0;
            t->op_tok = 0;
            return e;
        }
        case NodeKind::Postfix: {
            // "x++" is operator++ with an int after x.
            Expr operands[2] = {type_expr(t, n.first, depth + 1), prvalue(type_builtin(s, Builtin::Int))};
            if (operands[0].type == 0) return unknown();
            if (static_cast<Tok>(n.op) == Tok::MinusMinus) report_bool_decrement(t, n, operands[0]);
            if (modifies_const_scalar(t, operands[0])) {
                t->invalid = true;
                return unknown();
            }
            Tok op = static_cast<Tok>(n.op);
            t->op_key = node_key(t, node);
            t->op_tok = n.tok;
            Expr e = operator_expr(t, op, kNameOperatorTok + static_cast<u32>(op), operands, 2, 0);
            t->op_key = 0;
            t->op_tok = 0;
            return e;
        }
        case NodeKind::Binary: {
            t->op_key = node_key(t, node);
            t->op_tok = n.tok;
            Expr e = binary_expr(t, n, depth);
            t->op_key = 0;
            t->op_tok = 0;
            return e;
        }
        case NodeKind::StmtExpr: {
            // GNU "({ int t = 2; t; })": the value of its last statement, or none.
            u32 last = stmt_expr_value(p, node);
            if (last == 0) return prvalue(type_builtin(s, Builtin::Void));
            Expr value = type_expr(t, last, depth + 1);
            if (value.type == 0) return unknown();
            return prvalue(decayed(s, value));
        }
        case NodeKind::Comma: {
            u32 right_node = p->nodes.data[n.first].next;
            Expr operands[2] = {type_expr(t, n.first, depth + 1), type_expr(t, right_node, depth + 1)};
            if (operands[0].type == 0 || operands[1].type == 0) return unknown();
            // (What is chosen is kept, as for any other operator: an operator, of a class, or
            // the built-in one.)
            t->op_key = node_key(t, node);
            Expr e = operator_expr(t, Tok::Comma, kNameOperatorTok + static_cast<u32>(Tok::Comma), operands, 2, 0);
            t->op_key = 0;
            return e;
        }
        case NodeKind::Assign: {
            t->op_key = node_key(t, node);
            Expr e = assign_expr(t, n, depth);
            t->op_key = 0;
            t->op_tok = 0;
            return e;
        }
        case NodeKind::Conditional: return conditional_expr(t, n, depth);
        case NodeKind::Fold: return fold_expr(t, node, depth);
        case NodeKind::CStyleCast:
        case NodeKind::NamedCast:
        case NodeKind::Construct: return cast_expr(t, n);
        case NodeKind::CompoundLiteral: {
            // "(T){...}", C's way to write a value of T, which C++ compilers take too: a
            // temporary of that type.
            QualType type = node_type(t, n.first);
            u32 list = n.first != 0 ? p->nodes.data[n.first].next : 0;
            if (type != 0 && list != 0 && canonical_type(s, type).kind == TypeKind::Array && (canonical_type(s, type).flags & kTypeIncomplete) &&
                p->nodes.data[list].kind == NodeKind::InitList) {
                // ("(int[]){ 1, 2, 3 }": as many elements as the list has.)
                u64 count = 0;
                for (u32 item = p->nodes.data[list].first; item != 0; item = p->nodes.data[item].next, ++count) {
                    if (p->nodes.data[item].kind == NodeKind::Designator || p->nodes.data[item].kind == NodeKind::Pack) return unknown();
                }
                type = type_array(s, canonical_type(s, type).a, count, false);
            }
            if (type == 0 || (canonical_type(s, type).flags & kTypeIncomplete)) return unknown();
            // (In C it is an object of the block it is written in, an lvalue: "&(T){...}",
            // "(int[]){ 1, 2 }[i]".)
            TypeKind kind = canonical_type(s, type).kind;
            if (p->lang_c && (kind == TypeKind::Record || kind == TypeKind::Array)) return lvalue(type);
            return prvalue(type);
        }
        case NodeKind::Sizeof:
        case NodeKind::Alignof: {
            // (Of a type the arguments do not fit, "decltype(sizeof(typename T::Custom))": no
            // type, as substitution fails.)
            const Node operand = n.first != 0 ? p->nodes.data[n.first] : Node{};
            if (operand.kind == NodeKind::Type) {
                u32 pushed = t->auto_count != 0 || t->auto_pack != 0 || t->own_value_count != 0 ? bind_auto_subs(t) : 0;
                QualType of = read_type_id(s, operand.tok, operand.extra, t->env);
                if (pushed != 0) s->pack_subs.truncate(s->pack_subs.count - pushed);
                // (sizeof or alignof of a class that is never defined, "sizeof(Opaque)": an error.)
                if (of != 0 && !is_unresolved(s, of) && !t->in_template && !t->judging && t->body_inst == 0 && s->unevaluated == 0 && !p->lang_c &&
                    never_defined_class(s, of) && canonical_type(s, of).kind == TypeKind::Record) {
                    sema_report(s, n.tok, DiagSeverity::Error, DiagCode::IncompleteType);
                }
                if (of != 0 && is_unresolved(s, of) && unresolved_why(s, of) == Why::Substitution) {
                    t->invalid = true;
                    return unknown();
                }
            }
            return prvalue(type_builtin(s, Builtin::ULongLong));
        }
        case NodeKind::SizeofPack: return prvalue(type_builtin(s, Builtin::ULongLong));
        case NodeKind::Typeid: {
            // "__uuidof(T)": the GUID T is declared with, an object of type "const _GUID" (the
            // global struct guiddef.h declares). "typeid(T)" of a type: the "const type_info"
            // object that describes it, which needs no RTTI of the program's classes (Unreal
            // builds without it; std::function's _Target_type names a lambda's so).
            if (kw_at(s, n.tok) == Kw::typeid_) {
                if (n.first == 0) return unknown();
                if (p->nodes.data[n.first].kind == NodeKind::Type) {
                    QualType of = node_type(t, n.first);
                    if (of == 0) return unknown();
                } else {
                    // "typeid(e)": the object's own type where e is a glvalue of a polymorphic
                    // class, which the generator asks at run time; e's type otherwise.
                    Expr operand = type_expr(t, n.first, depth + 1);
                    if (operand.type == 0 || is_unresolved(s, operand.type)) return unknown();
                }
                StrId info_name = {};
                if (!strtab_find(&p->pp->session->idents, str_lit("type_info"), &info_name)) return unknown();
                const u32* latest = p->names.find((u64{1} << 32) | info_name.value);
                u32 info = latest != nullptr ? *latest : 0;
                while (info != 0 && p->decls.data[info].kind != DeclKind::Class) info = p->decls.data[info].prev_named;
                // (The parser declares one of its own in the global scope for MSVC's STL, which has none until
                // <typeinfo> gives it; where the program writes its own class, "std::type_info", that is the one.)
                if (info != 0 && (p->decls.data[info].flags & kDeclHidden)) {
                    for (u32 q = 1; q < p->decls.count; ++q) {
                        const Decl& c = p->decls.data[q];
                        if (c.name == info_name.value && c.kind == DeclKind::Class && !(c.flags & kDeclHidden) && c.first_child != 0) info = q;
                    }
                }
                if (info == 0) return unknown();
                QualType type = type_record(s, (p->decls.data[info].flags & kDeclHidden) ? info : tag_key(s, info), 0);
                if (type == 0) return unknown();
                return lvalue(type | kQualConst);
            }
            if (kw_at(s, n.tok) != Kw::uuidof) return unknown();
            StrId guid_name = {};
            if (!strtab_find(&p->pp->session->idents, str_lit("_GUID"), &guid_name)) return unknown();
            const u32* found = p->names.find((u64{1} << 32) | guid_name.value);
            u32 guid = found != nullptr ? *found : 0;
            while (guid != 0 && p->decls.data[guid].kind != DeclKind::Class) guid = p->decls.data[guid].prev_named;
            if (guid == 0) return unknown();
            QualType type = type_record(s, guid, 0);
            if (type == 0) return unknown();
            return lvalue(type | kQualConst);
        }
        case NodeKind::Builtin: {
            Kw k = kw_at(s, n.tok);
            if (k == Kw::builtin_offsetof) return prvalue(type_builtin(s, Builtin::ULongLong));
            if (k == Kw::noop || k == Kw::builtin_types_compatible_p) return prvalue(type_builtin(s, Builtin::Int));
            if (k == Kw::builtin_choose_expr) {
                // "__builtin_choose_expr(c, a, b)": a or b, as it is (an lvalue stays one).
                u32 chosen = chosen_operand(s, node, t->env);
                return chosen != 0 ? type_expr(t, chosen, depth + 1) : unknown();
            }
            if (k == Kw::generic_) return generic_expr(t, node, depth);
            if (k == Kw::builtin_bit_cast) {
                // "__builtin_bit_cast(T, x)": the bytes of x as a T.
                QualType to = node_type(t, n.first);
                if (to == 0 || is_unresolved(s, to)) return unknown();
                return prvalue(to & ~kQualMask);
            }
            if (k == Kw::builtin_va_arg && n.first != 0) {
                // "__builtin_va_arg(ap, T)": the next argument, a T.
                Expr list = type_expr(t, n.first, depth + 1);
                QualType to = node_type(t, s->p->nodes.data[n.first].next);
                if (list.type == 0 || to == 0 || is_unresolved(s, to)) return unknown();
                return prvalue(to & ~kQualMask);
            }
            return unknown();
        }
        case NodeKind::Noexcept:
        case NodeKind::Requires:  // (a requires-expression, "requires(T& t) { t.fetch_add(p); }")
        case NodeKind::TypeTrait: return prvalue(type_builtin(s, Builtin::Bool));
        case NodeKind::Throw:
        case NodeKind::Delete: return prvalue(type_builtin(s, Builtin::Void));
        case NodeKind::New: return new_expr(t, node, depth);
        case NodeKind::CoAwait:
        case NodeKind::CoYield: {
            // What the awaiter's await_resume gives.
            CoAwait await = {};
            return body_co_await(t, node, &await) ? await.result : unknown();
        }
        case NodeKind::Pack: {
            // "pattern..." where one value is wanted ("m(args...)" for a number): the one
            // element, if the packs have one.
            PackUse use = {};
            if (!body_pack_use(t, node, &use) || use.count != 1) return unknown();
            u32 before = body_pack_begin(t, use, 0);
            Expr only = type_expr(t, n.first, depth + 1);
            body_pack_end(t, use, before);
            return only;
        }
        default: return unknown();
    }
}

// Keeps `e` as what `node` is typed as, where type_expr keeps it.
static void keep_type(Typer* t, u32 node, Expr e) {
    Sema* s = t->s;
    if (t->body_inst != 0 || t->variant != 0) {
        s->inst_exprs.put(node_key(t, node), u64{e.type} | (u64{e.category} << 32) | (u64{e.is_null} << 34) | (u64{e.is_string} << 36) | (u64{e.bit_width} << 40));
    } else if (node < s->expr_types.count) {
        s->expr_types.data[node] = e.type != 0 ? e.type : 1;
        s->expr_info.data[node] = static_cast<u8>(e.category | (e.is_null ? 4 : 0) | (e.is_string ? 8 : 0));
        s->expr_bits.data[node] = e.bit_width;
    }
}

// Forgets what `node` was typed as, to be typed again when something it depends on is known.
static void forget_type(Typer* t, u32 node) {
    Sema* s = t->s;
    if (t->body_inst != 0 || t->variant != 0) {
        s->inst_exprs.remove(node_key(t, node));
    } else if (node < s->expr_types.count) {
        s->expr_types.data[node] = 0;
    }
}

Expr type_expr(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    if (node == 0 || depth > 200) return unknown();
    if (t->body_inst != 0 || t->variant != 0) {
        // In an instance: kept by node and instance. (And in a lambda with "auto" parameters,
        // by the call's types.)
        u64 key = node_key(t, node);
        if (const u64* kept = s->inst_exprs.find(key)) {
            Expr e = {};
            e.type = static_cast<QualType>(*kept);
            e.category = static_cast<u8>((*kept >> 32) & 3);
            e.is_null = ((*kept >> 34) & 1) != 0;
            e.is_string = ((*kept >> 36) & 1) != 0;
            e.bit_width = static_cast<u8>(*kept >> 40);
            // (Found not valid when it was typed: so again, "decltype(T::query(P{}), void())"
            // asked twice of one partial specialization's arguments.)
            if ((*kept >> 35) & 1) t->invalid = true;
            return e;
        }
        bool was_invalid = t->invalid;
        Expr e = type_expr_uncached(t, node, depth);
        bool found_invalid = t->invalid && !was_invalid;
        s->inst_exprs.put(key, u64{e.type} | (u64{e.category} << 32) | (u64{e.is_null} << 34) | (u64{found_invalid} << 35) | (u64{e.is_string} << 36) | (u64{e.bit_width} << 40));
        return e;
    }
    // Kept by node: an operand is asked about by each expression above it.
    if (node < s->expr_types.count) {
        u32 kept = s->expr_types.data[node];
        if (kept != 0) {
            Expr e = {};
            if (kept != 1) {
                e.type = kept;
                u8 info = s->expr_info.data[node];
                e.category = info & 3;
                e.is_null = (info & 4) != 0;
                e.is_string = (info & 8) != 0;
                e.bit_width = s->expr_bits.data[node];
            }
            return e;
        }
    }
    Expr e = type_expr_uncached(t, node, depth);
    if (node < s->expr_types.count) {
        s->expr_types.data[node] = e.type != 0 ? e.type : 1;
        s->expr_info.data[node] = static_cast<u8>(e.category | (e.is_null ? 4 : 0) | (e.is_string ? 8 : 0));
        s->expr_bits.data[node] = e.bit_width;
    }
    return e;
}

// Whether the function `function`, defined outside its class, may be the declaration `member`
// that takes as many parameters: unless both types are known and their parameters differ, or
// the definition is a const member function ("F(a, b, c) const" beside a static "F(x, y, z)",
// FPakFile::FindLocationFromIndex). The parameters are compared only if `compare` (in a
// template, a member template's own parameters are other declarations in each).
// Whether the member function whose declarator ends before `end` (and starts at `first`) is
// declared const, read from what stands after its parameters: "auto f() const noexcept(x)
// requires C<const T>", the parentheses of a noexcept or throw passed over, and nothing of a
// requires-clause or trailing return type counted.
static bool qualifier_after_parameters(Sema* s, u32 first, u32 end, Kw which) {
    bool is_const = false;
    for (u32 tok = end, steps = 0; tok > first && steps < 256; ++steps) {
        --tok;
        if (kw_at(s, tok) == Kw::requires_ || tok_is(s, tok, Tok::Arrow)) {
            is_const = false;
            continue;
        }
        if (kw_at(s, tok) == which) is_const = true;
        if (!tok_is(s, tok, Tok::RParen)) continue;
        // (A group: "noexcept(...)" or "throw(...)" is passed over; the parameters end the search.)
        u32 depth = 0;
        u32 open = tok;
        for (; open > first; --open) {
            if (tok_is(s, open, Tok::RParen)) ++depth;
            if (tok_is(s, open, Tok::LParen) && --depth == 0) break;
        }
        if (depth != 0 || open <= first) return is_const;
        Kw before = kw_at(s, open - 1);
        if (before != Kw::noexcept_ && before != Kw::throw_) return is_const;
        tok = open - 1;
    }
    return is_const;
}

static bool const_after_parameters(Sema* s, u32 first, u32 end) { return qualifier_after_parameters(s, first, end, Kw::const_); }

bool same_parameters(Sema* s, u32 function, u32 member, u32 inst, bool compare) {
    // ("const" after its parameters, read from what is written: its type may depend on a
    // member template's parameters, TStringView<C>::PrivateEquals(const OtherCharType*, ...).)
    const DeclSyntax* sx = syntax_or_null(s, function);
    for (u32 tok = sx != nullptr ? sx->decl_end : 0, steps = 0; sx != nullptr && tok > sx->decl_first && steps < 8; ++steps) {
        --tok;
        if (tok_is(s, tok, Tok::RParen)) break;
        if (kw_at(s, tok) == Kw::const_) return false;
    }
    QualType own = expr_decl_type(s, function, inst);
    QualType other = expr_decl_type(s, member, inst);
    if (own == 0 || other == 0 || is_unresolved(s, own) || is_unresolved(s, other)) return true;
    const Type a = canonical_type(s, own);
    const Type b = canonical_type(s, other);
    if (a.kind != TypeKind::Function || b.kind != TypeKind::Function) return true;
    if ((a.flags & kTypeConst) != 0) return false;
    if (!compare) return true;
    if (a.c != b.c) return false;
    for (u32 i = 0; i < a.c; ++i) {
        if (canonical(s, s->type_lists.data[a.b + i]) != canonical(s, s->type_lists.data[b.b + i])) return false;
    }
    return true;
}

void typer_begin(Sema* s, Typer* t, u32 function) {
    const Parser* p = s->p;
    *t = {};
    t->s = s;
    t->function = function;
    bool outside = false;
    u32 inst = owner_inst(s, function, 0, &outside);
    t->env = Env{inst, function};
    t->in_template = outside || (inst == 0 && decl_is_dependent(s, function));
    // The class a member function belongs to: where it is declared, or what its qualified
    // name says.
    const Decl& d = p->decls.data[function];
    const Scope& scope = p->scopes.data[d.scope];
    const DeclSyntax* sx = syntax_or_null(s, function);
    bool is_static = sx != nullptr && (sx->extra & kSyntaxStatic) != 0;
    // (Or a variable of a namespace, whose initializer has no object either: "int x = this;".)
    t->free_function = (d.kind == DeclKind::Function || (d.kind == DeclKind::Var && !(d.flags & kDeclLocal))) && scope.kind == ScopeKind::Namespace && !(d.flags & kDeclFriend);
    if (scope.kind == ScopeKind::Class && scope.owner != 0 && !(d.flags & kDeclFriend)) {
        // A definition outside the class does not repeat "static": the declaration inside says.
        // (One written in the class says for itself: "static int f(int)" beside "int f() const".)
        bool in_class = false;
        for (u32 m = p->decls.data[scope.owner].first_child; m != 0 && !in_class; m = p->decls.data[m].next) in_class = m == function;
        u32 own_params = 0;
        for (u32 c = d.first_child; c != 0; c = p->decls.data[c].next) own_params += p->decls.data[c].kind == DeclKind::Param;
        // (A member template's function is not a function that is not a template: "template <class
        // A> FBucket& FTable::FindOrCreateBucket(uint32, A&&)" beside a static one of two
        // parameters, ParkingLot's.)
        bool own_template = d.parent != 0 && p->decls.data[d.parent].kind == DeclKind::FunctionTemplate;
        for (u32 m = p->decls.data[scope.owner].first_child; m != 0 && !is_static && !in_class; m = p->decls.data[m].next) {
            const Decl& md = p->decls.data[m];
            if (md.kind != DeclKind::Function || md.name != d.name || m == function || own_template) continue;
            const DeclSyntax* mx = syntax_or_null(s, m);
            // A static function of that name that takes as many: which one is defined here is
            // not matched up further.
            u32 params = 0;
            for (u32 c = md.first_child; c != 0; c = p->decls.data[c].next) params += p->decls.data[c].kind == DeclKind::Param;
            if (mx != nullptr && (mx->extra & kSyntaxStatic) && params == own_params && same_parameters(s, function, m, inst, !t->in_template)) is_static = true;
        }
        // (A class's operator new and delete are static without saying so.)
        bool implicit_static = d.name == kNameOperatorNew || d.name == kNameOperatorDelete || d.name == kNameOperatorNewArray || d.name == kNameOperatorDeleteArray;
        if (d.kind == DeclKind::Function && (is_static || implicit_static)) t->free_function = true;
        if (implicit_static) is_static = true;
        if (!is_static) {
            t->cls = scope.owner;
            t->cls_inst = inst;
            t->this_known = !t->in_template && inst == 0 && !is_explicit_specialization(s, scope.owner);
            // Whether it is a const member function: its type says, even where the rest of
            // the type depends on a template's parameters.
            QualType type = d.kind == DeclKind::Field ? 0 : expr_decl_type(s, function, inst);
            const Type ft = type != 0 ? type_of(s, type_of(s, type).canonical) : Type{};
            if (d.kind == DeclKind::Field) {
                // A default member initializer: read as in a constructor of the class.
            } else if (ft.kind == TypeKind::Function) {
                t->is_const = (ft.flags & kTypeConst) != 0;
                t->is_volatile = (ft.flags & kTypeVolatile) != 0;
                if (sx != nullptr) t->is_restrict = qualifier_after_parameters(s, sx->decl_first, sx->decl_end, Kw::restrict_);
            } else if (type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Cycle && sx != nullptr) {
                // Its type is being worked out from what this very body returns ("auto f()
                // const { return m; }"): what stands after its parameters says.
                t->is_const = const_after_parameters(s, sx->decl_first, sx->decl_end);
            } else {
                t->cls = 0;
            }
        }
    }
}

// The typer for the body of `function` in instance `inst`: a function template's instance, or
// the instance of the class template the function is a member of.
void typer_begin_inst(Sema* s, Typer* t, u32 function, u32 inst) {
    const Parser* p = s->p;
    typer_begin(s, t, function);
    t->env = Env{inst, function};
    t->in_template = false;
    t->body_inst = inst;
    t->this_known = false;
    if (t->cls == 0) return;
    // (A member of a partial specialization defined outside it, "C<T, void>::f", is placed
    // among the class template's own: its class is the partial specialization the instance
    // was made from.)
    u32 partial_inst = 0;
    u32 lender = scope_lent_by(s, t->cls);
    u32 primary_cls = lender != 0 ? lender : t->cls;
    if ((!(p->decls.data[t->cls].flags & kDeclSpecialization) || lender != 0) && p->decls.data[function].parent != t->cls) {
        for (u32 i = inst, depth = 0; i != 0 && depth < 4 && partial_inst == 0; i = s->insts.data[i].parent, ++depth) {
            const Inst& in = s->insts.data[i];
            if (in.pattern == 0 || in.tmpl == 0 || p->decls.data[in.pattern].kind != DeclKind::Class || !(p->decls.data[in.pattern].flags & kDeclSpecialization) ||
                is_explicit_specialization(s, in.pattern)) {
                continue;
            }
            if (p->decls.data[in.tmpl].kind != DeclKind::ClassTemplate || tag_key(s, p->decls.data[in.tmpl].target) != tag_key(s, primary_cls)) continue;
            partial_inst = i;
            t->cls = in.pattern;
                    t->partial_member = true;
        }
    }
    // The class's own instance: the one, among `inst` and those around it, the class is the
    // pattern of.
    bool outside = false;
    u32 cls_inst = partial_inst != 0 ? partial_inst : owner_inst(s, function, inst, &outside);
    if (outside) {
        t->cls = 0;
        return;
    }
    // (A class declared in a function template's body: its instance is the function's.)
    bool local_class = cls_inst == 0 && inst != 0 && (p->decls.data[t->cls].flags & kDeclLocal) && !(s->insts.data[inst].flags & (kInstDependent | kInstRaw));
    if (local_class) cls_inst = inst;
    t->cls_inst = cls_inst;
    bool field = p->decls.data[function].kind == DeclKind::Field;
    QualType type = field ? 0 : decl_type(s, function, inst);
    const Type ft = type != 0 ? type_of(s, type_of(s, type).canonical) : Type{};
    const DeclSyntax* sx = syntax_or_null(s, function);
    if (field) {
        // A default member initializer: read as in a constructor of the class.
    } else if (ft.kind == TypeKind::Function) {
        t->is_const = (ft.flags & kTypeConst) != 0;
        t->is_volatile = (ft.flags & kTypeVolatile) != 0;
        if (sx != nullptr) t->is_restrict = qualifier_after_parameters(s, sx->decl_first, sx->decl_end, Kw::restrict_);
    } else if (type != 0 && is_unresolved(s, type) && unresolved_why(s, type) == Why::Cycle && sx != nullptr) {
        // Its type is being worked out from what this very body returns ("decltype(auto) f(
        // const L& l) const { return l(m); }"): what stands after its parameters says.
        t->is_const = const_after_parameters(s, sx->decl_first, sx->decl_end);
    } else {
        t->cls = 0;
        return;
    }
    const Inst* in = cls_inst != 0 ? &s->insts.data[cls_inst] : nullptr;
    if (in == nullptr) {
        t->this_known = !decl_is_dependent(s, t->cls);
        t->this_type = t->this_known ? type_record(s, tag_key(s, t->cls), 0) : 0;
    } else if (in->pattern == t->cls && in->tmpl != 0 && p->decls.data[in->tmpl].kind == DeclKind::ClassTemplate) {
        // A specialization is named by the template's first class and the instance.
        t->this_known = true;
        t->this_type = type_record(s, p->decls.data[in->tmpl].target, cls_inst);
    } else if (in->pattern != t->cls && !(p->decls.data[t->cls].flags & kDeclSpecialization) && !(in->flags & (kInstDependent | kInstRaw))) {
        // A class written inside a class template, in an instance of it
        // ("TSizedHeapAllocator<32>::ForAnyElementType"): named by the class and the instance
        // it is in.
        bool arguments_known = true;
        for (u32 k = 0; k < in->arg_count && arguments_known; ++k) arguments_known = !arg_is_dependent(s, s->targs.data[in->first_arg + k]);
        if (arguments_known) {
            t->this_known = true;
            t->this_type = type_record(s, tag_key(s, t->cls), cls_inst);
        }
    }
}

// For a member function of a class template that is specialized on its own, outside the class,
// "template <> bool TVec<float>::Normalize() { ... }": the instance of the class it is a member
// of, which its qualified name says. 0 for any other function.
static u32 qualified_class_inst(Sema* s, u32 function, bool templated);

u32 member_specialization_inst(Sema* s, u32 function) { return qualified_class_inst(s, function, false); }

// For the function of a member template of a class template's instance that is specialized on
// its own, "template <> template <int N> int TA<S>::init()": the instance of the class it is a
// member template of. 0 for any other.
u32 member_template_specialization_inst(Sema* s, u32 function) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[function];
    if (d.parent == 0 || p->decls.data[d.parent].kind != DeclKind::FunctionTemplate || qualifier_is_primary(s, function)) return 0;
    // (Its qualifier's arguments name none of the template parameters: not a partial
    // specialization's, "template <class T> template <int N> int TA<T*>::init()".)
    u32 first = 0;
    u32 end = 0;
    if (!qualifier_args(s, function, &first, &end)) return 0;
    for (u32 t = first; t < end; ++t) {
        u32 ref = tok_at(s, t).kind == Tok::Identifier ? p->tok_ref.data[t] : 0;
        DeclKind kind = ref != 0 ? p->decls.data[ref].kind : DeclKind::None;
        if (kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam) return 0;
    }
    return qualified_class_inst(s, function, true);
}

static u32 qualified_class_inst(Sema* s, u32 function, bool templated) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[function];
    const Scope& scope = p->scopes.data[d.scope];
    const DeclSyntax* sx = syntax_or_null(s, function);
    if (scope.kind != ScopeKind::Class || scope.owner == 0 || sx == nullptr || (!templated && (d.flags & kDeclTemplated))) return 0;
    u32 first = sx->decl_first;
    // (And the qualifiers of a pointer, "const void* const TI<void>::TypePtr".)
    while (first < d.tok && (tok_is(s, first, Tok::Star) || tok_is(s, first, Tok::Amp) || tok_is(s, first, Tok::AmpAmp) || kw_at(s, first) == Kw::const_ ||
                             kw_at(s, first) == Kw::volatile_)) {
        ++first;
    }
    u32 end = d.tok;
    if (end > first && tok_is(s, end - 1, Tok::Tilde)) --end;  // a destructor's name
    if (end < first + 2 || !tok_is(s, end - 1, Tok::ColonColon)) return 0;
    QualType type = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, first, end - 1, Env{0, function}, &type, &is_namespace, &why) || is_namespace) return 0;
    if (type == 0 || is_unresolved(s, type)) return 0;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Record || c.d == 0) return 0;
    u32 def = 0;
    u32 env = 0;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return 0;
    if (def != scope.owner) {
        // (Or a member of an explicit specialization the qualifier names through an alias
        // template, "TStaticGetTypeLayoutHelper<TIndexedPtr<FShaderType>>::Do()", which the
        // parser could not tell from the template's own: written in its scope, the
        // specialization's member all the same.)
        const Decl& dd = p->decls.data[def];
        const Decl& od = p->decls.data[scope.owner];
        bool same_template = (dd.flags & kDeclSpecialization) && is_explicit_specialization(s, def) && (od.flags & kDeclTemplated) && dd.target != 0 &&
                             p->decls.data[dd.target].target == scope.owner;
        if (!same_template) return 0;
    }
    return env;
}

// The typer for the body of `function` as it is written.
void typer_begin_body(Sema* s, Typer* t, u32 function) {
    typer_begin(s, t, function);
    if (!t->in_template) return;
    // In a class template, but a specialization of its own: typed in that instance of the class.
    u32 inst = member_specialization_inst(s, function);
    if (inst != 0) typer_begin_inst(s, t, function, inst);
}

struct Annotation {
    Sema* s;
    Typer typer;
    u32 function;
    u32 inst;      // if not 0: the instance the body is typed in
    bool undecided;  // an "if constexpr" of the body could not be decided: both branches are printed, one of them not taken, so nothing in the rest of it is reported
};

// Whether the expression at `node` is well-formed with the typer's template arguments, as far
// as that is certain: 1 if it is, 0 if it is not, -1 if that cannot be told. Only the kinds of
// expression whose every rule is followed are judged: names, literals, calls of functions by
// name, overloaded and built-in operators, assignment to something that is not a class, and a
// cast to the operand's own type ("(T&&)x"). The typer is judging, and its `invalid` is clear.
// Whether the class `oc` certainly has no member named by the identifier at `tok`.
bool no_such_member(Sema* s, const Type& oc, u32 tok) {
    const PpToken& name = tok_at(s, tok);
    if (name.kind != Tok::Identifier || name.reserved != 0) return false;
    // (A lambda's closure has no member a name names: its only one is its operator().)
    if (oc.kind == TypeKind::Closure) return true;
    // (Nor has a number, an enum or a pointer any: "std::declval<bool>().Value".)
    if (oc.kind == TypeKind::Builtin || oc.kind == TypeKind::Enum || oc.kind == TypeKind::Pointer || oc.kind == TypeKind::MemberPointer) return true;
    if (oc.kind != TypeKind::Record) return false;
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    return lookup_in_class(s, oc.a, oc.d, name.ident, &found, &inst, &why, 0) == Found::No;
}

int expr_valid(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 64) return -1;
    const Node n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Paren: return expr_valid(t, n.first, depth + 1);
        case NodeKind::InitList: {
            // "{}" or "{a, b}" given to a function, "Val.IsMatch({}, {})": its elements; whether
            // it makes the parameter is the call's to judge, as it is typed.
            int all = 1;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                int one = expr_valid(t, child, depth + 1);
                if (one == 0) return 0;
                if (one < 0) all = -1;
            }
            return all;
        }
        case NodeKind::Comma: {
            int all = 1;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                int one = expr_valid(t, child, depth + 1);
                if (one == 0) return 0;
                if (one < 0) all = -1;
            }
            return all;
        }
        case NodeKind::Number: case NodeKind::Char: case NodeKind::Bool: case NodeKind::Nullptr: case NodeKind::This:
        case NodeKind::String:
            return type_expr(t, node, 0).type != 0 ? 1 : -1;
        case NodeKind::Lambda:
            // (A lambda-expression: well-formed, its object of a class of its own; what calling
            // it takes is the call's to judge, "[]<class U>(const optional<U>&) {}(obj)".)
            return type_expr(t, node, 0).type != 0 ? 1 : -1;
        case NodeKind::Name: {
            Expr e = type_expr(t, node, 0);
            if (t->invalid) return 0;
            return e.type != 0 ? 1 : -1;
        }
        case NodeKind::Pack: {
            // "pattern...": the pattern for each element of its packs.
            PackUse use = {};
            if (n.first == 0 || !body_pack_use(t, node, &use)) return -1;
            int all = 1;
            for (u32 k = 0; k < use.count && all != 0; ++k) {
                u32 before = body_pack_begin(t, use, k);
                int one = expr_valid(t, n.first, depth + 1);
                body_pack_end(t, use, before);
                if (one == 0) return 0;
                if (one < 0) all = -1;
            }
            return all;
        }
        case NodeKind::Call: {
            const Node callee = p->nodes.data[n.first];
            int all = 1;
            if (callee.kind == NodeKind::Member) all = expr_valid(t, callee.first, depth + 1);
            // (What is called is some other expression, "((F&&)f)(args)": it too.)
            if (callee.kind != NodeKind::Name && callee.kind != NodeKind::Member) {
                // ("(o.*m)(args)": the member function is named where it is called.)
                u32 through = n.first;
                while (p->nodes.data[through].kind == NodeKind::Paren && p->nodes.data[through].first != 0) through = p->nodes.data[through].first;
                const Node bn = p->nodes.data[through];
                bool member = bn.kind == NodeKind::Binary && (static_cast<Tok>(bn.op) == Tok::ArrowStar || static_cast<Tok>(bn.op) == Tok::PeriodStar);
                u32 outer = t->called_member;
                if (member) t->called_member = bn.first;
                all = expr_valid(t, n.first, depth + 1);
                t->called_member = outer;
            }
            if (all == 0) return 0;
            for (u32 arg = callee.next; arg != 0 && all != 0; arg = p->nodes.data[arg].next) {
                int one = expr_valid(t, arg, depth + 1);
                if (one == 0) return 0;
                if (one < 0) all = -1;
            }
            if (all <= 0) return all;
            Expr e = type_expr(t, node, 0);
            if (t->invalid) return 0;
            if (e.type == 0 && callee.kind == NodeKind::Member) {
                // "x.f()" where x is no class, or "x->f()" where x points to none: no member.
                Expr object = type_expr(t, callee.first, 0);
                Type oc = object.type != 0 ? canonical_type(s, object.type) : Type{};
                bool arrow = callee.op == static_cast<u16>(Tok::Arrow);
                if (arrow && oc.kind == TypeKind::Pointer) oc = canonical_type(s, oc.a);
                bool scalar = oc.kind == TypeKind::Builtin || oc.kind == TypeKind::Enum || oc.kind == TypeKind::Array || (oc.kind == TypeKind::Pointer && !arrow);
                if (scalar) return 0;
                if (no_such_member(s, oc, callee.tok)) return 0;
            }
            if (e.type == 0 && callee.kind != NodeKind::Name && callee.kind != NodeKind::Member) {
                // "static_cast<char*&>(Obj)(Arg)": what is called is a number or a pointer to no
                // function, which no call can be made of.
                Expr called = type_expr(t, n.first, 0);
                const Type cc = called.type != 0 && !is_unresolved(s, called.type) ? canonical_type(s, called.type) : Type{};
                bool callable = cc.kind == TypeKind::Record || cc.kind == TypeKind::Closure || cc.kind == TypeKind::Function || cc.kind == TypeKind::None ||
                                (cc.kind == TypeKind::Pointer && canonical_type(s, cc.a).kind == TypeKind::Function);
                if (!callable && (cc.kind == TypeKind::Builtin || cc.kind == TypeKind::Enum || cc.kind == TypeKind::Pointer || cc.kind == TypeKind::Array)) return 0;
            }
            return e.type != 0 ? 1 : -1;
        }
        case NodeKind::Member: {
            // "x.m" and "p->m": the object first; then a member of that name, which a class
            // certainly lacks if neither it nor a base declares one.
            if (n.first == 0) return -1;
            int object_ok = expr_valid(t, n.first, depth + 1);
            if (object_ok <= 0) return object_ok;
            Expr e = type_expr(t, node, 0);
            if (t->invalid) return 0;
            if (e.type != 0) return 1;
            Expr object = type_expr(t, n.first, 0);
            Type oc = object.type != 0 ? canonical_type(s, object.type) : Type{};
            if (n.op == static_cast<u16>(Tok::Arrow) && oc.kind == TypeKind::Pointer) oc = canonical_type(s, oc.a);
            return no_such_member(s, oc, n.tok) ? 0 : -1;
        }
        case NodeKind::Unary: case NodeKind::Postfix: case NodeKind::Binary: case NodeKind::Assign:
        case NodeKind::Subscript: {
            if (n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Amp && p->nodes.data[n.first].kind == NodeKind::Name &&
                operator_name_at(s, p->nodes.data[n.first].tok) == kNameOperatorCall) {
                // "&T::operator()" of a lambda's closure, whose class has no members to look
                // in: valid if it is one (not generic), as unary_expr types it.
                Expr e = type_expr(t, node, 0);
                if (e.type != 0 && !is_unresolved(s, e.type) && canonical_type(s, e.type).kind == TypeKind::MemberPointer &&
                    canonical_type(s, canonical_type(s, e.type).b).kind == TypeKind::Closure) {
                    return 1;
                }
            }
            int all = 1;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                int one = expr_valid(t, child, depth + 1);
                if (one == 0) return 0;
                if (one < 0) all = -1;
            }
            if (all < 0) return -1;
            Expr left = type_expr(t, n.first, 0);
            if (n.kind == NodeKind::Assign && static_cast<Tok>(n.op) == Tok::Equal) {
                // "x = value": to a class, its operator= is not judged; to anything else, the
                // value must convert.
                const Type target = canonical_type(s, left.type);
                Expr value = type_expr(t, p->nodes.data[n.first].next, 0);
                if (target.kind == TypeKind::Record && value.type != 0 && !is_unresolved(s, value.type)) {
                    // To a class, as __is_assignable judges it: by the operator= it declares or is
                    // given. (To one that is no lvalue, "*it = v" of a proxy: as to an xvalue.)
                    QualType from = value.category == kPrvalue ? canonical(s, value.type) & ~kQualMask : type_reference(s, value.type, value.category == kXvalue);
                    return assignable_types(s, type_reference(s, left.type, left.category != kLvalue), from);
                }
                // (To a const object that is no class, none: "a = 1" of a "const int& a".)
                if (left.type != 0 && modifies_const_scalar(t, left)) return 0;
                // (To a number, a pointer or an enumeration that is no lvalue: none, "create<int>() = 1"
                // of "int&& create()".)
                // (To an array: never, as a whole.)
                if (left.type != 0 && !is_unresolved(s, left.type) && target.kind == TypeKind::Array) return 0;
                if (left.type != 0 && !is_unresolved(s, left.type) && left.category != kLvalue && !p->lang_c &&
                    (target.kind == TypeKind::Builtin || target.kind == TypeKind::Pointer || target.kind == TypeKind::Enum)) {
                    return 0;
                }
                if (target.kind == TypeKind::Record || left.category != kLvalue || (canonical(s, left.type) & kQualConst)) return -1;
                if (value.type == 0) return -1;
                return expr_converts(s, value, canonical(s, left.type) & ~kQualMask);
            }
            Expr e = type_expr(t, node, 0);
            if (t->invalid) return 0;
            if (e.type != 0 && n.kind == NodeKind::Binary && left.type != 0) {
                // "a == b" and "a < b" of two pointers: ill-formed where neither converts to the
                // other ("Base* == Other*", "int* == float*"). (Pointees that are themselves
                // pointers, or differ only in cv, may still meet in a type both convert to.)
                Tok op = static_cast<Tok>(n.op);
                bool compares = op == Tok::EqualEqual || op == Tok::ExclaimEqual || op == Tok::Less || op == Tok::Greater ||
                                op == Tok::LessEqual || op == Tok::GreaterEqual || op == Tok::Spaceship;
                Expr right = compares ? type_expr(t, p->nodes.data[n.first].next, 0) : Expr{};
                const Type lc = right.type != 0 ? canonical_type(s, left.type) : Type{};
                const Type rc = right.type != 0 ? canonical_type(s, right.type) : Type{};
                if (lc.kind == TypeKind::Pointer && rc.kind == TypeKind::Pointer) {
                    QualType la = canonical(s, lc.a) & ~kQualMask;
                    QualType ra = canonical(s, rc.a) & ~kQualMask;
                    const Type lp = canonical_type(s, la);
                    const Type rp = canonical_type(s, ra);
                    bool plain = la != ra && lp.kind != TypeKind::Pointer && rp.kind != TypeKind::Pointer && lp.kind != TypeKind::MemberPointer &&
                                 rp.kind != TypeKind::MemberPointer && !(lp.kind == TypeKind::Builtin && lp.builtin == Builtin::Void) &&
                                 !(rp.kind == TypeKind::Builtin && rp.builtin == Builtin::Void);
                    // (To pointers to the pointees with the qualifiers of both: "A* == const B*",
                    // whose composite pointer type is const A*.)
                    u32 both = qt_quals(canonical(s, lc.a)) | qt_quals(canonical(s, rc.a));
                    if (plain && expr_converts(s, left, type_pointer(s, ra | both)) == 0 && expr_converts(s, right, type_pointer(s, la | both)) == 0) return 0;
                    // (A pointer to a pointer beside one to anything else but void: no type both
                    // convert to, their pointees not alike, "T* == T**" or "bool (*)(T*) == T**".)
                    bool l_deep = lp.kind == TypeKind::Pointer || lp.kind == TypeKind::MemberPointer;
                    bool r_deep = rp.kind == TypeKind::Pointer || rp.kind == TypeKind::MemberPointer;
                    bool l_void = lp.kind == TypeKind::Builtin && lp.builtin == Builtin::Void;
                    bool r_void = rp.kind == TypeKind::Builtin && rp.builtin == Builtin::Void;
                    if (l_deep != r_deep && !l_void && !r_void && !is_unresolved(s, la) && !is_unresolved(s, ra)) return 0;
                }
            }
            if (e.type == 0 && n.kind == NodeKind::Unary && left.type != 0) {
                // "*x" of a number and "-x" or "~x" of a pointer: no operator takes them.
                const Type operand = canonical_type(s, left.type);
                Tok op = static_cast<Tok>(n.op);
                if (operand.kind == TypeKind::Builtin && (builtin_is_integer(operand.builtin) || operand.builtin == Builtin::Float || operand.builtin == Builtin::Double) && op == Tok::Star) return 0;
                if (operand.kind == TypeKind::Pointer && (op == Tok::Minus || op == Tok::Tilde)) return 0;
                // (Nor "+x" of a pointer to member, UE's ResolveFuncPtrTypeIfPossible test of a
                // functor: only "!x" takes one.)
                if (operand.kind == TypeKind::MemberPointer && (op == Tok::Plus || op == Tok::Minus || op == Tok::Tilde || op == Tok::Star)) return 0;
            }
            if ((n.kind == NodeKind::Unary || n.kind == NodeKind::Postfix || n.kind == NodeKind::Binary) && left.type != 0 &&
                !is_unresolved(s, left.type)) {
                // No built-in operator takes a null pointer constant's type as an operand but
                // "==", "!=", the relations and "&&" and "||" ("*p", "++p", "-p", "p - p" of a
                // std::nullptr_t), nor a pointer to void to "*", "++" and "--".
                Tok op = static_cast<Tok>(n.op);
                Expr right = n.kind == NodeKind::Binary ? type_expr(t, p->nodes.data[n.first].next, 0) : Expr{};
                bool two = n.kind == NodeKind::Binary;
                if (!two || (right.type != 0 && !is_unresolved(s, right.type))) {
                    Type lc = canonical_type(s, left.type);
                    if (lc.kind == TypeKind::LValueRef || lc.kind == TypeKind::RValueRef) lc = canonical_type(s, lc.a);
                    Type rc = two ? canonical_type(s, right.type) : Type{};
                    if (rc.kind == TypeKind::LValueRef || rc.kind == TypeKind::RValueRef) rc = canonical_type(s, rc.a);
                    bool null_left = lc.kind == TypeKind::Builtin && lc.builtin == Builtin::NullPtr;
                    bool null_right = two && rc.kind == TypeKind::Builtin && rc.builtin == Builtin::NullPtr;
                    bool arithmetic = op == Tok::Plus || op == Tok::Minus || op == Tok::Star || op == Tok::Slash || op == Tok::Percent ||
                                      op == Tok::PlusPlus || op == Tok::MinusMinus || op == Tok::Tilde || op == Tok::Amp || op == Tok::Pipe ||
                                      op == Tok::Caret || op == Tok::LessLess || op == Tok::GreaterGreater;
                    bool plain_right = !two || (rc.kind != TypeKind::Record && rc.kind != TypeKind::Enum);
                    if (e.type == 0 && arithmetic && plain_right && lc.kind != TypeKind::Record && lc.kind != TypeKind::Enum && (null_left || null_right) &&
                        !(n.kind == NodeKind::Unary && op == Tok::Amp)) {
                        return 0;
                    }
                    if (!two && lc.kind == TypeKind::Pointer && (op == Tok::Star || op == Tok::PlusPlus || op == Tok::MinusMinus)) {
                        const Type pointee = canonical_type(s, lc.a);
                        if (pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void) return 0;
                    }
                }
            }
            if (e.type == 0 && n.kind == NodeKind::Subscript) {
                // "a[i]" of two numbers: no operator takes them.
                bool numbers = true;
                for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                    Expr operand = type_expr(t, child, 0);
                    Type oc = operand.type != 0 ? canonical_type(s, operand.type) : Type{};
                    if (oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef) oc = canonical_type(s, oc.a);
                    numbers = numbers && oc.kind == TypeKind::Builtin && oc.builtin > Builtin::Void;
                }
                if (numbers) return 0;
            }
            return e.type != 0 ? 1 : -1;
        }
        case NodeKind::CStyleCast: case NodeKind::NamedCast: {
            u32 operand = n.first != 0 ? p->nodes.data[n.first].next : 0;
            if (operand == 0 || p->nodes.data[operand].next != 0) return -1;
            int inner = expr_valid(t, operand, depth + 1);
            if (inner <= 0) return inner;
            Expr from = type_expr(t, operand, 0);
            Expr to = type_expr(t, node, 0);
            if (from.type == 0 || to.type == 0) return -1;
            if ((canonical(s, from.type) & ~kQualMask) == (canonical(s, to.type) & ~kQualMask)) return 1;
            // A static_cast (or a cast written in parentheses) to a type the value converts to
            // implicitly, "static_cast<Base*>(derived)": well-formed.
            bool is_static = n.kind == NodeKind::CStyleCast || kw_at(s, n.tok) == Kw::static_cast_;
            QualType target = node_type(t, n.first);
            // (To void, "decltype(AppendChar(Char), (void)0)": any value, discarded.)
            if (is_static && target != 0 && !is_unresolved(s, target) && canonical_type(s, target).kind == TypeKind::Builtin && canonical_type(s, target).builtin == Builtin::Void) return 1;
            if (is_static && target != 0 && !is_unresolved(s, target) && canonical_type(s, target).kind != TypeKind::Record && expr_converts(s, from, target) == 1) return 1;
            // (A number or a pointer from an object of a class, by a conversion function to it,
            // an explicit one too: "static_cast<uint64_t>(n)" of _Signed128.)
            u32 converter_inst = 0;
            if (is_static && target != 0 && !is_unresolved(s, target) && canonical_type(s, target).kind != TypeKind::Record &&
                canonical_type(s, from.type).kind == TypeKind::Record && class_conversion_to(s, from.type, target, &converter_inst, true) != 0) {
                return 1;
            }
            // (Or none at all, to a number, an enumeration or a pointer, its constraints
            // unsatisfied among them: ill-formed.)
            if (is_static && target != 0 && !is_unresolved(s, target) && canonical_type(s, from.type).kind == TypeKind::Record) {
                TypeKind to_kind = canonical_type(s, target).kind;
                Expr converted = {};
                if ((to_kind == TypeKind::Builtin || to_kind == TypeKind::Enum || to_kind == TypeKind::Pointer) && class_scalar_conversion(s, from, true, &converted) == 0) return 0;
            }
            // To a class: as "T t(e)" would make it, by a constructor chosen for the value
            // ("static_cast<TStringView>(declval<FString&>())", UE::CConvertibleTo's test).
            // (None takes it, where every constructor was seen: ill-formed.)
            if (is_static && target != 0 && !is_unresolved(s, target) && canonical_type(s, target).kind == TypeKind::Record) {
                Overload made = constructors_for(s, canonical(s, target) & ~kQualMask, &from, 1, false, false, true).kind;
                if (made == Overload::Chosen) return 1;
                // (Or by a conversion function of the value's class to it, an explicit one
                // too, "static_cast<strong_ordering>(weird)" of "explicit operator Ordering()".)
                u32 made_inst = 0;
                if (made == Overload::None && canonical_type(s, from.type).kind == TypeKind::Record &&
                    class_conversion_to(s, from.type, target, &made_inst, true) != 0) {
                    return 1;
                }
                if (made == Overload::None) return 0;
            }
            return -1;
        }
        case NodeKind::Construct: {
            // "int32(0)": a number made from one number, which any number converts to.
            u32 operand = n.first != 0 ? p->nodes.data[n.first].next : 0;
            {
                // "T()" and "T(a, b)" of a class: well-formed where a constructor is chosen for
                // the arguments ("-> decltype(TStringView<C>(Ptr, Size))").
                QualType target = node_type(t, n.first);
                bool listed = false;
                for (u32 arg = operand; arg != 0; arg = p->nodes.data[arg].next) listed = listed || p->nodes.data[arg].kind == NodeKind::InitList;
                // (One argument that is a pack, "T(as...)", is as many as its elements: a
                // constructor call, not a cast.)
                bool several = operand != 0 && (p->nodes.data[operand].next != 0 || p->nodes.data[operand].kind == NodeKind::Pack);
                if (target != 0 && !is_unresolved(s, target) && canonical_type(s, target).kind == TypeKind::Record && !listed &&
                    (operand == 0 || several)) {
                    int all = 1;
                    for (u32 arg = operand; arg != 0 && all != 0; arg = p->nodes.data[arg].next) {
                        int one = expr_valid(t, arg, depth + 1);
                        if (one == 0) return 0;
                        if (one < 0) all = -1;
                    }
                    if (all <= 0) return all;
                    // "T()": as the class is value-initialized, which is ill-formed where its
                    // default constructor is deleted or none takes no arguments.
                    if (operand == 0) return class_value_inits(s, target);
                    // (A constructor the class does not declare: the aggregate's, from its
                    // members.)
                    OverloadResult chosen = constructor_for(t, target, node, false, 0);
                    if (chosen.kind == Overload::Chosen && chosen.implicit != kImplicitNone) return 1;
                    return constructor_usable(s, chosen);
                }
                if (target == 0) {
                    // ("zip_view<all_t<const A>>(a)" where all_t has no type: the type itself
                    // fails, and so does the expression.)
                    const Node tn = p->nodes.data[n.first];
                    if (tn.kind == NodeKind::Type) {
                        u32 pushed = t->auto_count != 0 || t->auto_pack != 0 || t->own_value_count != 0 ? bind_auto_subs(t) : 0;
                        QualType read = read_type_id(s, tn.tok, tn.extra, t->env);
                        if (pushed != 0) s->pack_subs.truncate(s->pack_subs.count - pushed);
                        if (read != 0 && is_unresolved(s, read) && unresolved_why(s, read) == Why::Substitution) return 0;
                    }
                }
                if (target == 0 && !listed && several) {
                    // "TStringView(Ptr, Size)": a class template's instance its arguments deduce.
                    int all = 1;
                    for (u32 arg = operand; arg != 0 && all != 0; arg = p->nodes.data[arg].next) {
                        int one = expr_valid(t, arg, depth + 1);
                        if (one == 0) return 0;
                        if (one < 0) all = -1;
                    }
                    if (all <= 0) return all;
                    if (type_expr(t, node, 0).type != 0) return 1;
                    return deduced_class_fails(t, n.first, operand) ? 0 : -1;
                }
                if (target == 0 && operand != 0 && p->nodes.data[operand].next == 0 && p->nodes.data[operand].kind == NodeKind::InitList &&
                    p->nodes.data[operand].first != 0) {
                    // "reverse_view{r}": the same, its arguments in braces (views::reverse's
                    // _Can_reverse).
                    int all = 1;
                    for (u32 item = p->nodes.data[operand].first; item != 0 && all != 0; item = p->nodes.data[item].next) {
                        NodeKind kind = p->nodes.data[item].kind;
                        if (kind == NodeKind::InitList || kind == NodeKind::Designator) return -1;
                        int one = expr_valid(t, item, depth + 1);
                        if (one == 0) return 0;
                        if (one < 0) all = -1;
                    }
                    if (all <= 0) return all;
                    if (type_expr(t, node, 0).type != 0) return 1;
                    // (No guide nor constructor takes them: "ref_view{std::move(v)}" of an
                    // rvalue, which ref_view's guide takes only as an lvalue.)
                    return deduced_class_fails(t, n.first, p->nodes.data[operand].first) ? 0 : -1;
                }
            }
            if (operand != 0 && p->nodes.data[operand].next == 0 && p->nodes.data[operand].kind == NodeKind::InitList && p->nodes.data[operand].first == 0) {
                // "TEqualTo<>{}": a class value-initialized, where it can be.
                QualType target = node_type(t, n.first);
                if (target != 0 && !is_unresolved(s, target) && canonical_type(s, target).kind == TypeKind::Record) return class_list_value_inits(s, target);
            }
            if (operand != 0 && p->nodes.data[operand].next == 0 && p->nodes.data[operand].kind == NodeKind::InitList && p->nodes.data[operand].first != 0) {
                // "T{a, b}" of a class: well-formed where a constructor is chosen for the values
                // ("decltype(T{std::forward<Args>(args)...})", RigLogic's can_instantiate), and
                // not where none takes them. (A number only for a parameter of its own type: one of
                // another may narrow, which a list does not allow.)
                QualType target = node_type(t, n.first);
                if (target != 0 && !is_unresolved(s, target) && canonical_type(s, target).kind == TypeKind::Record) {
                    int all = 1;
                    Expr given[kMaxCallArgs] = {};
                    u32 count = 0;
                    for (u32 item = p->nodes.data[operand].first; item != 0; item = p->nodes.data[item].next) {
                        NodeKind kind = p->nodes.data[item].kind;
                        if (kind == NodeKind::InitList || kind == NodeKind::Designator) return -1;
                        int one = expr_valid(t, item, depth + 1);
                        if (one == 0) return 0;
                        if (one < 0) all = -1;
                        if (all > 0 && !typed_arguments(t, item, given, &count, depth)) all = -1;
                    }
                    if (all <= 0) return all;
                    // (One value of the class itself, a temporary: it is the object, nothing
                    // constructed, [dcl.init.list]/3.2. "const_iterator<I>{ranges::begin(r)}" of
                    // ranges::cbegin.)
                    if (count == 1 && given[0].type != 0 && given[0].category == kPrvalue &&
                        (canonical(s, given[0].type) & ~kQualMask) == (canonical(s, target) & ~kQualMask)) {
                        return 1;
                    }
                    OverloadResult chosen = constructor_for(t, target, operand, true, 0);
                    if (chosen.kind == Overload::Unknown && chosen.why == kWhyNoCandidate) {
                        // (None of its constructors, every one seen, takes them: ill-formed.)
                        bool typed = true;
                        for (u32 i = 0; i < count; ++i) typed = typed && given[i].type != 0 && !is_unresolved(s, given[i].type);
                        if (typed && constructors_for(s, canonical(s, target) & ~kQualMask, given, count, false, true, true).kind == Overload::None) return 0;
                    }
                    if (chosen.kind != Overload::Chosen) return constructor_usable(s, chosen);
                    // (A number given for a parameter of another type may narrow, which a list
                    // does not allow: not told.)
                    QualType chosen_type = chosen.implicit == kImplicitNone ? expr_decl_type(s, chosen.decl, chosen.inst) : 0;
                    const Type ft = chosen_type != 0 && !is_unresolved(s, chosen_type) ? canonical_type(s, chosen_type) : Type{};
                    for (u32 i = 0; i < count; ++i) {
                        if (given[i].type == 0 || is_unresolved(s, given[i].type)) return -1;
                        const Type gc = canonical_type(s, given[i].type);
                        if (gc.kind == TypeKind::Record || gc.kind == TypeKind::Pointer || gc.kind == TypeKind::Array || (gc.kind == TypeKind::Builtin && gc.builtin == Builtin::NullPtr)) continue;
                        if (ft.kind != TypeKind::Function || i >= ft.c) return -1;
                        QualType param = canonical(s, s->type_lists.data[ft.b + i]);
                        const Type pc = canonical_type(s, param);
                        if (pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef) param = canonical(s, pc.a);
                        if ((param & ~kQualMask) != (canonical(s, given[i].type) & ~kQualMask)) return -1;
                    }
                    return chosen.implicit != kImplicitNone ? 1 : constructor_usable(s, chosen);
                }
            }
            if (operand == 0 || (p->nodes.data[operand].next == 0 && p->nodes.data[operand].kind == NodeKind::InitList && p->nodes.data[operand].first == 0)) {
                // "T()" and "T{}" of a scalar (std::default_initializable<int*>): a zero.
                QualType target = node_type(t, n.first);
                if (target != 0 && !is_unresolved(s, target)) {
                    const Type tc = canonical_type(s, target);
                    bool scalar = tc.kind == TypeKind::Pointer || tc.kind == TypeKind::MemberPointer || tc.kind == TypeKind::Enum ||
                                  (tc.kind == TypeKind::Builtin && tc.builtin > Builtin::Void);
                    if (scalar) return 1;
                    // ("void()": nothing, well-formed, "decltype(to_json(j, v), void())".)
                    if (tc.kind == TypeKind::Builtin && tc.builtin == Builtin::Void && operand == 0) return 1;
                }
            }
            if (operand != 0 && p->nodes.data[operand].next == 0 && p->nodes.data[operand].kind == NodeKind::InitList) {
                // "size_t{1}" of a number, from one of its own type or a literal integer, which
                // does not narrow: well-formed as that is ("_Alloc.allocate(size_t{1})").
                u32 item = p->nodes.data[operand].first;
                QualType target = node_type(t, n.first);
                if (item == 0 || p->nodes.data[item].next != 0 || target == 0 || is_unresolved(s, target)) return -1;
                const Type tc = canonical_type(s, target);
                if (tc.kind == TypeKind::Pointer) {
                    // ("const_iterator<const int*>{p}" of a pointer, in ranges::cbegin: a pointer
                    // conversion, which never narrows, or none.)
                    int inner = expr_valid(t, item, depth + 1);
                    if (inner <= 0) return inner;
                    Expr from = type_expr(t, item, 0);
                    if (from.type == 0 || is_unresolved(s, from.type) || canonical_type(s, from.type).kind == TypeKind::Record) return -1;
                    return expr_converts(s, from, target);
                }
                if (tc.kind != TypeKind::Builtin || tc.builtin <= Builtin::Void) return -1;
                int inner = expr_valid(t, item, depth + 1);
                if (inner <= 0) return inner;
                Expr from = type_expr(t, item, 0);
                if (from.type == 0) return -1;
                const Type fc = canonical_type(s, from.type);
                bool literal = p->nodes.data[item].kind == NodeKind::Number && fc.kind == TypeKind::Builtin && builtin_is_integer(fc.builtin) && builtin_is_integer(tc.builtin);
                return literal || (canonical(s, from.type) & ~kQualMask) == (canonical(s, target) & ~kQualMask) ? 1 : -1;
            }
            if (operand == 0 || p->nodes.data[operand].next != 0 || p->nodes.data[operand].kind == NodeKind::InitList) return -1;
            int inner = expr_valid(t, operand, depth + 1);
            if (inner <= 0) return inner;
            Expr from = type_expr(t, operand, 0);
            QualType written = node_type(t, n.first);
            if (from.type != 0 && !is_unresolved(s, from.type) && written != 0 && !is_unresolved(s, written) && canonical_type(s, written).kind == TypeKind::Record) {
                // (A class from one value, "FStringView(s)": by a constructor chosen for it, or
                // ill-formed where none takes it, "A(p)" of a pointer and an "A(int)" alone.)
                Overload made = constructors_for(s, canonical(s, written) & ~kQualMask, &from, 1, false, false, true).kind;
                if (made == Overload::Chosen) return 1;
                if (made == Overload::None) return 0;
            }
            Expr to = type_expr(t, node, 0);
            if (from.type != 0 && to.type == 0 && written == 0 && deduced_class_fails(t, n.first, operand)) return 0;
            if (from.type == 0 || to.type == 0) return -1;
            // (A class template's instance its arguments deduce, "TStringView(Range)": one of its
            // guides took the argument.)
            if (written == 0) return 1;
            const Type fc = canonical_type(s, from.type);
            const Type tc = canonical_type(s, to.type);
            bool numbers = fc.kind == TypeKind::Builtin && tc.kind == TypeKind::Builtin && fc.builtin > Builtin::Void && fc.builtin < Builtin::NullPtr && tc.builtin > Builtin::Void && tc.builtin < Builtin::NullPtr;
            if (numbers || (canonical(s, from.type) & ~kQualMask) == (canonical(s, to.type) & ~kQualMask)) return 1;
            // (A pointer, an array, or a pointer to a member, to "bool(p)": a conversion every one of them has.)
            if (tc.kind == TypeKind::Builtin && tc.builtin == Builtin::Bool && (fc.kind == TypeKind::Pointer || fc.kind == TypeKind::Array || fc.kind == TypeKind::MemberPointer)) return 1;
            // (A number or a pointer from an object of a class, "U(n)" of _Signed128: by a
            // conversion function to it, an explicit one too.)
            u32 converter_inst = 0;
            if (fc.kind == TypeKind::Record && tc.kind != TypeKind::Record && class_conversion_to(s, from.type, to.type, &converter_inst, true) != 0) return 1;
            return -1;
        }
        case NodeKind::New: {
            // "::new (p) T(args)" (std::construct_at's requirement): well-formed where what it
            // is given is and it has a type.
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                const Node& part = p->nodes.data[child];
                if (part.kind == NodeKind::Type) continue;
                bool list = part.kind == NodeKind::NewPlacement || part.kind == NodeKind::ParenInit || part.kind == NodeKind::InitList;
                for (u32 arg = list ? part.first : child; arg != 0; arg = list ? p->nodes.data[arg].next : 0) {
                    int one = expr_valid(t, arg, depth + 1);
                    if (one <= 0) return one;
                }
            }
            return type_expr(t, node, 0).type != 0 ? 1 : -1;
        }
        case NodeKind::Conditional: {
            // "c ? a : b" (std::common_type's test): its three operands; then a pointer and a
            // number that is not a null pointer constant, or pointers to two different numbers,
            // have no type in common.
            int all = 1;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (p->nodes.data[child].kind == NodeKind::Throw) return -1;
                int one = expr_valid(t, child, depth + 1);
                if (one == 0) return 0;
                if (one < 0) all = -1;
            }
            if (all < 0) return -1;
            {
                // (A condition of a class that converts to no number or pointer, its explicit
                // conversions too, or one whose constraints fail: ill-formed. CanBool's
                // "r ? true : false".)
                Expr condition = type_expr(t, n.first, 0);
                Expr converted = {};
                if (condition.type != 0 && !is_unresolved(s, condition.type) && canonical_type(s, condition.type).kind == TypeKind::Record &&
                    class_scalar_conversion(s, condition, true, &converted) == 0) {
                    return 0;
                }
            }
            if (type_expr(t, node, 0).type != 0) return 1;
            u32 yes = p->nodes.data[n.first].next;
            u32 no = yes != 0 ? p->nodes.data[yes].next : 0;
            if (no == 0) return -1;
            Expr a = type_expr(t, yes, 0);
            Expr b = type_expr(t, no, 0);
            if (a.type == 0 || b.type == 0) return -1;
            const Type ca = canonical_type(s, a.type);
            const Type cb = canonical_type(s, b.type);
            auto number = [](const Type& c) {
                return c.kind == TypeKind::Builtin && c.builtin > Builtin::Void && c.builtin < Builtin::NullPtr;
            };
            if (ca.kind == TypeKind::Pointer && number(cb) && !b.is_null) return 0;
            if (cb.kind == TypeKind::Pointer && number(ca) && !a.is_null) return 0;
            if (ca.kind == TypeKind::Pointer && cb.kind == TypeKind::Pointer) {
                const Type ta = canonical_type(s, ca.a);
                const Type tb = canonical_type(s, cb.a);
                if (number(ta) && number(tb) && ta.builtin != tb.builtin) return 0;
            }
            if ((ca.kind == TypeKind::Record) != (cb.kind == TypeKind::Record)) {
                // A class and a pointer or a number: none in common where the class has no
                // conversion function to one and no constructor of it takes the other.
                bool first = ca.kind == TypeKind::Record;
                const Expr& object = first ? a : b;
                const Expr& other = first ? b : a;
                const Type co = first ? cb : ca;
                if (co.kind != TypeKind::Pointer && !number(co)) return -1;
                Expr converted = {};
                if (class_scalar_conversion(s, object, false, &converted) != 0) return -1;
                OverloadResult r = resolve_constructor(s, canonical(s, object.type) & ~kQualMask, &other, 1, true, false);
                if (r.kind == Overload::None || (r.kind == Overload::Unknown && r.why == kWhyNoCandidate)) return 0;
            }
            if (ca.kind == TypeKind::Record && cb.kind == TypeKind::Record && (ca.a != cb.a || ca.d != cb.d)) {
                // Two classes: none in common where neither converts to the other, by a
                // conversion function (neither has any) or a constructor that is not explicit
                // (an iterator and its sentinel, std::common_reference's test).
                auto converts = [&](const Expr& from, const Type& cf, const Type& ct, QualType to) {
                    // (To a base, or what cannot be told.)
                    bool derived = false;
                    Why why = Why::None;
                    if (!is_base_of(s, Entity{ct.a, ct.d}, Entity{cf.a, cf.d}, &derived, &why, 0) || derived) return true;
                    // (By a conversion function to the class, or to one derived from it.)
                    u32 found = 0;
                    u32 inst = 0;
                    Found looked = lookup_in_class(s, cf.a, cf.d, kNameConversion, &found, &inst, &why, 0);
                    if (looked == Found::Unknown) return true;
                    u32 scope = looked == Found::Yes ? p->decls.data[found].scope : 0;
                    for (u32 x = scope != 0 ? found : 0, steps = 0; x != 0; x = p->decls.data[x].prev_named, ++steps) {
                        const Decl& d = p->decls.data[x];
                        if (steps >= 64) return true;
                        if (d.scope != scope || d.name != kNameConversion) continue;
                        if (d.kind != DeclKind::Function) return true;
                        QualType target = conversion_target(s, x, inst);
                        if (target == 0 || is_unresolved(s, target)) return true;
                        Type tc = canonical_type(s, target);
                        if (tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef) tc = canonical_type(s, tc.a);
                        if (tc.kind != TypeKind::Record) continue;
                        if (!is_base_of(s, Entity{ct.a, ct.d}, Entity{tc.a, tc.d}, &derived, &why, 0) || derived) return true;
                    }
                    u32 base_inst = 0;
                    if (looked == Found::Yes && class_conversion_to(s, from.type, to, &base_inst, false) != 0) return true;
                    OverloadResult r = resolve_constructor(s, canonical(s, to) & ~kQualMask, &from, 1, true, false);
                    return !(r.kind == Overload::None || (r.kind == Overload::Unknown && r.why == kWhyNoCandidate));
                };
                if (!converts(a, ca, cb, b.type) && !converts(b, cb, ca, a.type)) return 0;
            }
            return -1;
        }
        case NodeKind::SizeofPack: return 1;
        case NodeKind::Sizeof: case NodeKind::Alignof: {
            // "sizeof(as)", "sizeof(T)": the operand, an expression or a type.
            const Node operand = n.first != 0 ? p->nodes.data[n.first] : Node{};
            if (operand.kind != NodeKind::Type) return expr_valid(t, n.first, depth + 1);
            Expr e = type_expr(t, node, 0);
            if (t->invalid) return 0;
            return e.type != 0 ? 1 : -1;
        }
        default: return -1;
    }
}

}  // namespace

QualType body_closure_overload_arg(Typer* t, QualType closure, u32 arg, u32 index) {
    const Parser* p = t->s->p;
    const Type c = canonical_type(t->s, closure);
    if (c.kind != TypeKind::Closure) return 0;
    u32 param = p->nodes.data[c.a].ref;
    for (u32 i = 0; i < index && param != 0; ++i) param = p->decls.data[param].next;
    return param != 0 ? overload_of_auto_form(t, arg, param) : 0;
}


// Whether class `inner` is declared inside class `outer`, at any depth.
static bool encloses(const Parser* p, u32 outer, u32 inner) {
    for (u32 at = p->decls.data[inner].parent, steps = 0; at != 0 && steps < 32; at = p->decls.data[at].parent, ++steps) {
        if (at == outer) return true;
    }
    return false;
}

// "auto f(T x) -> decltype(g(x))", the return type of a function template's instance: what the
// operand's type is with the instance's arguments, where the function's parameters are the
// names it can use. If the operand is ill-formed with them, *invalid: the template does not
// take the call. The typer is set up by hand: it reads a function's type to begin, and this
// is the function's type.
// A typer for an expression written in function `fn`'s own declaration after its parameters
// (its trailing return type, its noexcept condition), at `tok`: the parameters are named there,
// and "this" in a member. False if that is not followed.
static bool head_typer(Sema* s, u32 tok, u32 fn, Env env, Typer* out) {
    const Parser* p = s->p;
    // (The template itself: the operand depends on its parameters. A function in no template
    // is typed as it is.)
    if (env.inst == 0 && decl_is_dependent(s, fn)) return false;
    Typer& t = *out;
    t = {};
    t.s = s;
    t.env = Env{env.inst, fn};
    t.function = fn;
    t.body_inst = env.inst;
    t.judging = true;
    const Decl& d = p->decls.data[fn];
    const Scope& scope = p->scopes.data[d.scope];
    const DeclSyntax* sx = syntax_or_null(s, fn);
    bool is_static = sx != nullptr && (sx->extra & kSyntaxStatic) != 0;
    if (scope.kind == ScopeKind::Class && scope.owner != 0 && !(d.flags & kDeclFriend) && !is_static) {
        bool outside = false;
        u32 cls_inst = owner_inst(s, fn, env.inst, &outside);
        if (outside) return false;
        t.cls = scope.owner;
        t.cls_inst = cls_inst;
        // "f(...) const -> decltype(...)": the qualifier is between the parameters and the arrow.
        for (u32 k = tok; k > d.tok && !tok_is(s, k, Tok::RParen); --k) {
            if (kw_at(s, k) == Kw::const_) t.is_const = true;
        }
        const Inst* in = cls_inst != 0 ? &s->insts.data[cls_inst] : nullptr;
        if (in == nullptr) {
            t.this_known = !decl_is_dependent(s, t.cls);
            t.this_type = t.this_known ? type_record(s, tag_key(s, t.cls), 0) : 0;
        } else if (in->pattern == t.cls && in->tmpl != 0 && p->decls.data[in->tmpl].kind == DeclKind::ClassTemplate) {
            t.this_known = true;
            t.this_type = type_record(s, p->decls.data[in->tmpl].target, cls_inst);
        } else if (in->pattern != t.cls && p->decls.data[t.cls].kind == DeclKind::Class && encloses(p, in->pattern, t.cls)) {
            // (A class inside a class template's instance, "G<T>::CProv": in that instance.)
            t.this_known = true;
            t.this_type = type_record(s, tag_key(s, t.cls), cls_inst);
        }
        if (!t.this_known) return false;
    }
    return true;
}

static QualType trailing_decltype(Sema* s, u32 tok, u32 fn, Env env, u32 operand, bool* invalid) {
    const Parser* p = s->p;
    Typer t = {};
    if (!head_typer(s, tok, fn, env, &t)) return 0;
    ++s->unevaluated;
    QualType out = 0;
    int holds = expr_valid(&t, operand, 0);
    if (holds == 0) *invalid = true;
    if (holds == 1) {
        const Node n = p->nodes.data[operand];
        Expr e = type_expr(&t, operand, 0);
        if (e.type != 0 && !is_unresolved(s, e.type)) {
            // A name alone is its declared type; anything else a reference by its category.
            bool name_alone = n.kind == NodeKind::Name || n.kind == NodeKind::Member;
            if (!name_alone) out = e.category == kPrvalue ? e.type : type_reference(s, e.type, e.category == kXvalue);
            u32 named = 0;
            u32 named_inst = 0;
            if (n.kind == NodeKind::Name && resolve_name(&t, n, &named, &named_inst)) {
                // ("-> decltype(Member)": the member's declared type.)
                DeclKind kind = p->decls.data[named].kind;
                QualType declared = kind == DeclKind::Var || kind == DeclKind::Param || kind == DeclKind::Field ? expr_decl_type(s, named, named_inst) : 0;
                if (declared != 0 && !is_unresolved(s, declared)) out = declared;
                // ("-> decltype(T::NumPrealloc)" of an enumerator: its enumeration, the value's type.)
                if (kind == DeclKind::Enumerator) out = e.type;
            } else if (n.kind == NodeKind::Member) {
                // ("-> decltype(f->x)": the data member's declared type.)
                u32 quals = 0;
                u8 category = kLvalue;
                if (member_decl(&t, n, &named, &named_inst, &quals, &category, 0) && p->decls.data[named].kind == DeclKind::Field) {
                    QualType declared = expr_decl_type(s, named, named_inst);
                    if (declared != 0 && !is_unresolved(s, declared)) out = declared;
                }
            }
        }
    }
    --s->unevaluated;
    return out;
}

// ---- "noexcept(e)" ------------------------------------------------------------------------

// Whether a lambda is declared noexcept: 1, 0 where it is not, -1 for a condition.
static int lambda_noexcept(Sema* s, u32 lambda) {
    const Parser* p = s->p;
    const Node& ln = p->nodes.data[lambda];
    if (ln.last == 0) return -1;
    u32 body = p->nodes.data[ln.last].tok;
    // (Between the parameters and the body: "mutable", "constexpr", attributes, "-> R".)
    u32 tok = ln.tok;
    if (tok_is(s, tok, Tok::LSquare)) tok = skip_group(s, tok, body);
    if (tok == 0) return -1;
    if (tok < body && tok_is(s, tok, Tok::LParen)) tok = skip_group(s, tok, body);
    if (tok == 0) return -1;
    for (; tok < body; ++tok) {
        if (tok_is(s, tok, Tok::Arrow)) return 0;  // (no noexcept after the return type)
        if (kw_at(s, tok) != Kw::noexcept_) continue;
        if (!tok_is(s, tok + 1, Tok::LParen)) return 1;
        if (tok_is(s, tok + 3, Tok::RParen) && kw_at(s, tok + 2) == Kw::true_) return 1;
        if (tok_is(s, tok + 3, Tok::RParen) && kw_at(s, tok + 2) == Kw::false_) return 0;
        return -1;
    }
    return 0;
}

static int expression_throws(Typer* t, u32 node, u32 depth);

// Whether a lambda is declared noexcept for the call at `call` of its object, of type `closure`,
// given what lambda_noexcept says (`declared`): a "noexcept(condition)" read with the call's
// types for its "auto" parameters, "[](auto& It) noexcept(noexcept(*It))". 1, 0, or -1 if not
// told. The function the call calls, its parameters' types, in *function_out where known.
static int lambda_noexcept_for_call(Typer* t, u32 lambda, u32 call, QualType closure, int declared, QualType* function_out) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node& ln = p->nodes.data[lambda];
    Expr args[kMaxCallArgs] = {};
    u32 argc = 0;
    for (u32 arg = p->nodes.data[p->nodes.data[call].first].next; arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::InitList || !typed_arguments(t, arg, args, &argc, 0)) return declared;
    }
    QualType function = body_closure_function(t, closure, args, argc);
    if (function == 0) return declared;
    *function_out = function;
    if (declared >= 0 || ln.last == 0) return declared;
    u32 body = p->nodes.data[ln.last].tok;
    u32 tok = ln.tok;
    if (tok_is(s, tok, Tok::LSquare)) tok = skip_group(s, tok, body);
    if (tok != 0 && tok < body && tok_is(s, tok, Tok::Less)) {
        u32 after = skip_template_args(s, tok);
        if (after != 0) tok = after;
    }
    if (tok != 0 && tok < body && tok_is(s, tok, Tok::LParen)) tok = skip_group(s, tok, body);
    for (; tok != 0 && tok < body && kw_at(s, tok) != Kw::noexcept_; ++tok) {}
    const u32* condition = tok != 0 && tok < body ? p->noexcepts.find(tok) : nullptr;
    if (condition == nullptr) return -1;
    Typer there = *t;
    if (!body_closure_begin(s, &there, closure, function)) return -1;
    u32 pushed = bind_auto_subs(&there);
    int result = -1;
    const Node& cn = p->nodes.data[*condition];
    if (cn.kind == NodeKind::Noexcept && cn.first != 0 && s->unevaluated <= kMaxUnevaluated) {
        // ("noexcept(noexcept(e))": whether e may throw, typed inside the lambda for this call.)
        ++s->unevaluated;
        int throws = expression_throws(&there, cn.first, 1);
        --s->unevaluated;
        result = throws < 0 ? -1 : throws == 0 ? 1 : 0;
    } else {
        Value value = {};
        Why why = Why::None;
        if (eval_node(s, *condition, there.env, &value, &why)) result = value.bits != 0 ? 1 : 0;
    }
    s->pack_subs.truncate(s->pack_subs.count - pushed);
    return result;
}

// Whether calling function `fn` (in `inst`) may throw, by its exception specification: 0 if it
// certainly does not, 1 if it may, -1 if not told.
static int function_throws(Sema* s, u32 fn, u32 inst, u32 depth) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    if (d.kind != DeclKind::Function) return -1;
    // (Destructors, deallocation functions and special members declared "= default" are
    // noexcept without saying so, or as their members' are: not followed.)
    if (d.name == kNameDestructor || d.name == kNameOperatorDelete || d.name == kNameOperatorDeleteArray) return -1;
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return -1;
    for (u32 tok = sx->decl_first; tok + 1 < sx->decl_end + 2 && tok + 1 < s->p->toks.count; ++tok) {
        if (tok >= sx->decl_end) break;
        if (tok_is(s, tok, Tok::Equal) && kw_at(s, tok + 1) == Kw::default_) return -1;
    }
    // ("noexcept(condition)": the condition, in that instance.)
    int declared = depth > 8 ? declared_noexcept(s, fn) : noexcept_in(s, fn, inst);
    if (declared == 0 && declared_nothrow_spec(s, fn)) declared = 1;
    return declared < 0 ? -1 : declared == 1 ? 0 : 1;
}

// Whether evaluating the expression at `node`, typed by `t`, may throw: 0 if it certainly does
// not, 1 if it certainly may (something in it may throw and is evaluated), -1 if not told.
static int expression_throws(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 64) return -1;
    const Node n = p->nodes.data[node];
    // (A result of a class that is ended at the end of the expression: by its destructor.)
    Expr typed = type_expr(t, node, 0);
    if (typed.type == 0 || is_unresolved(s, typed.type)) return -1;
    int result = typed.category == kPrvalue ? ending_throws(s, typed.type) : 0;
    if (result == 1) return 1;
    auto child = [&](u32 c) {
        if (result == 1) return;
        int r = expression_throws(t, c, depth + 1);
        if (r == 1 || (r == -1 && result == 0)) result = r;
    };
    auto callee_of = [&](u32* fn, u32* inst) -> int {
        // 1 with the function a call or an operator means, 0 for a built-in operator, -1 if
        // not told. A lambda's object called: *fn is the Lambda node, *inst ~0u.
        const u64* chosen = s->callees.find(node_key(t, node));
        if (chosen == nullptr) return 0;
        u32 high = static_cast<u32>(*chosen >> 32);
        if (high == 0xFFFFFFFDu) {
            const Type c = s->types.data[static_cast<u32>(*chosen)];
            if (c.kind != TypeKind::Closure) return -1;
            *fn = c.a;
            *inst = ~0u;
            return 1;
        }
        if (high >= 0xFFFFFFF0u) return -1;
        *fn = static_cast<u32>(*chosen);
        *inst = high;
        return 1;
    };
    switch (n.kind) {
        case NodeKind::Number:
        case NodeKind::Char:
        case NodeKind::String:
        case NodeKind::Bool:
        case NodeKind::Nullptr:
        case NodeKind::This:
        case NodeKind::Name:
        case NodeKind::Sizeof:
        case NodeKind::SizeofPack:
        case NodeKind::Alignof:
        case NodeKind::Noexcept:
        case NodeKind::TypeTrait:
            return 0;
        case NodeKind::Throw: return 1;
        case NodeKind::Paren:
        case NodeKind::Comma:
        case NodeKind::Conditional:
            for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) child(c);
            return result;
        case NodeKind::Member:
            // (The object; the member's name itself is nothing evaluated. Through an object's
            // operator->, a call: not followed.)
            if (n.op == static_cast<u16>(Tok::Arrow)) {
                Expr object = n.first != 0 ? type_expr(t, n.first, 0) : Expr{};
                if (object.type == 0 || canonical_type(s, object.type).kind != TypeKind::Pointer) return -1;
            }
            child(n.first);
            return result;
        case NodeKind::Unary:
        case NodeKind::Postfix:
        case NodeKind::Binary:
        case NodeKind::Assign:
        case NodeKind::Subscript: {
            u32 fn = 0;
            u32 inst = 0;
            if (n.kind == NodeKind::Binary && (static_cast<Tok>(n.op) == Tok::PeriodStar || static_cast<Tok>(n.op) == Tok::ArrowStar)) {
                // "o.*m" and "p->*m" of an object (a pointer for "->*") and a pointer to a
                // member: the built-in operator, which throws nothing; its operands may.
                for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) {
                    Expr operand = type_expr(t, c, 0);
                    if (operand.type == 0) return -1;
                    Type oc = canonical_type(s, operand.type);
                    if (oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef) oc = canonical_type(s, oc.a);
                    if (c == n.first && static_cast<Tok>(n.op) == Tok::ArrowStar && oc.kind != TypeKind::Pointer) return -1;
                    if (c != n.first && oc.kind != TypeKind::MemberPointer) return -1;
                    child(c);
                }
                return result;
            }
            int found = callee_of(&fn, &inst);
            if (found < 0) return -1;
            // (A built-in operator only where no operand could have an operator function of its
            // own: the table names no function for some that do, a class's copy assignment. An
            // enum's are all declared, and the table names the one chosen: "i == e" of an int and
            // an enum with none is the built-in one.)
            if (found == 0) {
                for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) {
                    Expr operand = type_expr(t, c, 0);
                    if (operand.type == 0) return -1;
                    Type oc = canonical_type(s, operand.type);
                    if (oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef) oc = canonical_type(s, oc.a);
                    if (oc.kind == TypeKind::Closure) return -1;
                    if (oc.kind == TypeKind::Record) {
                        // (A class operand of the built-in operator: by its conversion function to
                        // a number or a pointer, "1.0 + proxy" of "operator const double&()".)
                        u32 converter_inst = 0;
                        u32 converter = n.kind != NodeKind::Assign ? class_scalar_function(s, operand.type, false, &converter_inst) : 0;
                        if (converter == 0) return -1;
                        int r = function_throws(s, converter, converter_inst, depth);
                        if (r == 1) return 1;
                        if (r < 0) result = -1;
                    }
                }
            }
            if (found == 1) {
                if (inst == ~0u) return -1;
                int r = function_throws(s, fn, inst, depth);
                if (r == 1) return 1;
                if (r < 0) result = -1;
            }
            for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) child(c);
            return result;
        }
        case NodeKind::NamedCast:
        case NodeKind::CStyleCast:
        case NodeKind::Construct: {
            // To a reference, a pointer or a number, of a value that is not a class: no call.
            // ("bool(x)" is a cast too, of its one argument.)
            if (n.kind == NodeKind::NamedCast && kw_at(s, n.tok) == Kw::dynamic_cast_) return -1;
            Type to = canonical_type(s, typed.type);
            if (typed.category == kPrvalue && to.kind == TypeKind::Record) {
                // A class made by the cast, "T(a, b)" or "T{a, b}": by the constructor it takes,
                // as is_nothrow_constructible tells. (With braces, only where they take the
                // constructor parentheses would.)
                u32 first = n.first != 0 ? p->nodes.data[n.first].next : 0;
                bool braces = first != 0 && p->nodes.data[first].kind == NodeKind::InitList && p->nodes.data[first].next == 0 &&
                              n.kind == NodeKind::Construct;
                if (braces) first = p->nodes.data[first].first;
                QualType types[9] = {canonical(s, typed.type) & ~kQualMask};
                Expr given[8] = {};
                u32 count = 1;
                // (One argument: false if it has no type.)
                auto argument = [&](u32 a) -> bool {
                    if (count == 9 || p->nodes.data[a].kind == NodeKind::InitList) return false;
                    Expr e = type_expr(t, a, 0);
                    if (e.type == 0 || is_unresolved(s, e.type)) return false;
                    Type ec = canonical_type(s, e.type);
                    QualType bare = ec.kind == TypeKind::LValueRef || ec.kind == TypeKind::RValueRef ? ec.a : e.type;
                    given[count - 1] = e;
                    types[count++] = e.category == kPrvalue ? bare : type_reference(s, bare, e.category == kXvalue);
                    return true;
                };
                for (u32 a = first; a != 0; a = p->nodes.data[a].next) {
                    if (p->nodes.data[a].kind != NodeKind::Pack) {
                        if (!argument(a)) return -1;
                        continue;
                    }
                    // ("tuple<R...>{invoke(f, vs)...}": an argument for each element, each of which
                    // may throw in its turn.)
                    PackUse use = {};
                    if (!body_pack_use(t, a, &use)) return -1;
                    for (u32 k = 0; k < use.count; ++k) {
                        u32 before = body_pack_begin(t, use, k);
                        u32 pattern = p->nodes.data[a].first;
                        bool typed_one = argument(pattern);
                        if (typed_one) child(pattern);
                        body_pack_end(t, use, before);
                        if (!typed_one) return -1;
                    }
                }
                // ("T{t}" of an object of the class itself: as "T(t)", [dcl.init.list]/3.2 and 3.7,
                // an aggregate's included.)
                bool same_class = count == 2 && given[0].type != 0 && !is_unresolved(s, given[0].type) && (canonical(s, given[0].type) & ~kQualMask) == types[0];
                if (braces && count > 1 && !same_class) {
                    OverloadResult listed = resolve_constructor(s, types[0], given, count - 1, false, true);
                    OverloadResult plain = resolve_constructor(s, types[0], given, count - 1, false, false);
                    if (listed.kind != Overload::Chosen || plain.kind != Overload::Chosen || listed.decl != plain.decl ||
                        listed.implicit != plain.implicit || listed.decl == 0)
                        return -1;
                }
                // (A value of the class already: it is the result itself, nothing made.)
                bool itself = count == 2 && given[0].category == kPrvalue && canonical(s, types[1]) == types[0];
                int r = itself ? 0 : constructing_throws(s, types, count);
                if (r == 1) return 1;
                if (r < 0) result = -1;
                for (u32 a = first; a != 0; a = p->nodes.data[a].next) {
                    if (p->nodes.data[a].kind != NodeKind::Pack) child(a);
                }
                return result;
            }
            u32 operand = n.first != 0 ? p->nodes.data[n.first].next : 0;
            if (n.kind == NodeKind::Construct) {
                if (operand == 0 || p->nodes.data[operand].next != 0) return -1;
                if (p->nodes.data[operand].kind == NodeKind::InitList && to.kind != TypeKind::Closure && typed.category == kPrvalue) {
                    // ("long{0}" of a number, "range_difference_t<R>{0}" in MSVC's views::take: its
                    // one value, or none.)
                    operand = p->nodes.data[operand].first;
                    if (operand == 0) return result;
                    if (p->nodes.data[operand].next != 0 || p->nodes.data[operand].kind == NodeKind::InitList) return -1;
                } else if (p->nodes.data[operand].kind == NodeKind::InitList) {
                    return -1;
                }
            }
            // (A closure made by the cast: not followed.)
            if (typed.category == kPrvalue && to.kind == TypeKind::Closure) return -1;
            Expr from = operand != 0 ? type_expr(t, operand, 0) : Expr{};
            if (from.type == 0) return -1;
            Type fc = canonical_type(s, from.type);
            if (fc.kind == TypeKind::LValueRef || fc.kind == TypeKind::RValueRef) fc = canonical_type(s, fc.a);
            bool to_reference = typed.category != kPrvalue;
            if (fc.kind == TypeKind::Closure && !to_reference) return -1;
            if (fc.kind == TypeKind::Record && !to_reference) {
                // By a conversion function: to the type exactly, else the class's one to a
                // number or pointer ("static_cast<bool>(a == b)" of a class with "operator bool").
                u32 inst = 0;
                u32 fn = class_conversion_to(s, from.type, typed.type, &inst, true);
                if (fn == 0) fn = class_scalar_function(s, from.type, true, &inst);
                if (fn == 0) return -1;
                int r = function_throws(s, fn, inst, depth);
                if (r == 1) return 1;
                if (r < 0) result = -1;
            } else if (fc.kind == TypeKind::Record && to_reference) {
                // (To a reference to anything but the class or a base of it: by a conversion
                // function, "static_cast<const double&>(proxy)" of "operator const double&()".)
                const Type rc = canonical_type(s, typed.type);
                bool derived = false;
                Why why = Why::None;
                bool to_class = rc.kind == TypeKind::Record && ((rc.a == fc.a && rc.d == fc.d) || (is_base_of(s, Entity{rc.a, rc.d}, Entity{fc.a, fc.d}, &derived, &why, 0) && derived));
                if (!to_class) {
                    u32 inst = 0;
                    u32 fn = class_conversion_to(s, from.type, typed.type, &inst, true);
                    if (fn == 0) return -1;
                    int r = function_throws(s, fn, inst, depth);
                    if (r == 1) return 1;
                    if (r < 0) result = -1;
                }
            }
            child(operand);
            return result;
        }
        case NodeKind::Call: {
            u32 fn = 0;
            u32 inst = 0;
            // (Through a pointer to a function or a member function, "(Obj.*Pmf)(Args...)": it may throw
            // unless that function's type is noexcept.)
            const u64* through = s->callees.find(node_key(t, node));
            if (through != nullptr && static_cast<u32>(*through >> 32) == 0xFFFFFFFCu && static_cast<u32>(*through) != 0) {
                QualType called = QualType{static_cast<u32>(*through) << 3};
                if (is_unresolved(s, called)) return -1;
                if (!(canonical_type(s, called).flags & kTypeNoexcept)) return 1;
                for (u32 a = n.first; a != 0; a = p->nodes.data[a].next) child(a);
                return result;
            }
            if (t->function != 0 && p->decls.data[t->function].kind == DeclKind::Function && through != nullptr && static_cast<u32>(*through >> 32) == 0xFFFFFFFCu && static_cast<u32>(*through) == 0 && n.first != 0 &&
                p->nodes.data[n.first].kind == NodeKind::Member && p->nodes.data[n.first].first != 0) {
                // (A destructor named, "p->~T()": the object's own type is ended: its destructor
                // and its members' and bases', or nothing for a scalar. Only in a function: as
                // the operand of a class's base or a variable's initializer, libc++'s
                // "noexcept(declval<T>().~T())" of is_nothrow_destructible, a definite answer
                // makes the concepts built on it decide, and four libcxx tests (range.take
                // begin, zip iterator arithmetic and decrement, ranges::to) then fail on other
                // gaps that the undecided answer kept out of reach. The answer there is right
                // (true for a trivial destructor).)
                const Node& dtor = p->nodes.data[n.first];
                Expr object = type_expr(t, dtor.first, 0);
                if (object.type == 0 || is_unresolved(s, object.type)) return -1;
                QualType ended = object.type;
                Type ec = canonical_type(s, ended);
                if (dtor.op == static_cast<u16>(Tok::Arrow)) {
                    if (ec.kind != TypeKind::Pointer) return -1;
                    ended = ec.a;
                }
                int ends = ending_throws(s, ended);
                if (ends != 0) return ends;
                child(dtor.first);
                return result;
            }
            int found = callee_of(&fn, &inst);
            if (found != 1) {
                // (An object of a class with no operator(), called through its conversion to a
                // pointer to a function, [over.call.object]: a call through a pointer, which
                // says nothing of noexcept here, so it may throw.)
                Expr object = n.first != 0 ? type_expr(t, n.first, 0) : Expr{};
                Type oc = object.type != 0 && !is_unresolved(s, object.type) ? canonical_type(s, object.type) : Type{};
                if (oc.kind == TypeKind::LValueRef || oc.kind == TypeKind::RValueRef) oc = canonical_type(s, oc.a);
                u32 found_op = 0;
                u32 op_inst = 0;
                Why op_why = Why::None;
                if (oc.kind == TypeKind::Record && lookup_in_class(s, oc.a, oc.d, kNameOperatorCall, &found_op, &op_inst, &op_why, 0) == Found::No) {
                    Expr converted = {};
                    if (class_scalar_conversion(s, object, true, &converted) == 1) return 1;
                }
                return -1;
            }
            QualType fn_type = 0;
            if (inst == ~0u) {
                // (Its parameters' types for this call too, which say what making each from its
                // argument does: none for a reference.)
                QualType closure = static_cast<QualType>(static_cast<u32>(*s->callees.find(node_key(t, node))) << 3);
                int declared = lambda_noexcept(s, fn);
                if (depth < 8) declared = lambda_noexcept_for_call(t, fn, node, closure, declared, &fn_type);
                if (declared == 0) return 1;
                if (declared < 0) result = -1;
            } else {
                int r = function_throws(s, fn, inst, depth);
                if (r == 1) return 1;
                if (r < 0) result = -1;
                fn_type = expr_decl_type(s, fn, inst);
            }
            // The arguments, each made into its parameter: a class given by value, or made
            // from something else, is made by a constructor (not followed).
            const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
            u32 index = 0;
            // (One argument: false if what making its parameter does is not told.)
            auto argument = [&](u32 arg) -> bool {
                Expr given = type_expr(t, arg, 0);
                if (given.type == 0) return false;
                Type gc = canonical_type(s, given.type);
                if (gc.kind == TypeKind::LValueRef || gc.kind == TypeKind::RValueRef) gc = canonical_type(s, gc.a);
                bool given_class = gc.kind == TypeKind::Record || gc.kind == TypeKind::Closure;
                QualType param = ft.kind == TypeKind::Function && index < ft.c ? s->type_lists.data[ft.b + index] : 0;
                ++index;
                if (param == 0) {
                    // (A lambda's parameters, or "...": a class there is not followed.)
                    if (given_class) return false;
                } else {
                    Type pc = canonical_type(s, param);
                    bool by_reference = pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef;
                    if (by_reference) pc = canonical_type(s, pc.a);
                    bool param_class = pc.kind == TypeKind::Record || pc.kind == TypeKind::Closure;
                    if (given_class && gc.kind == TypeKind::Record && pc.kind == TypeKind::Builtin) {
                        // A number made from an object of a class: by its conversion function, as
                        // it throws ("equal_to<bool>()(ref, true)" of vector<bool>'s reference,
                        // by "operator bool() const noexcept"). Not followed where there is no one
                        // such function.
                        QualType made_type = canonical(s, param);
                        const Type made_ref = canonical_type(s, made_type);
                        if (made_ref.kind == TypeKind::LValueRef || made_ref.kind == TypeKind::RValueRef) made_type = canonical(s, made_ref.a);
                        made_type &= ~kQualMask;
                        u32 conv_inst = 0;
                        u32 conv = class_conversion_to(s, given.type, made_type, &conv_inst, false);
                        if (conv == 0) return false;
                        int r = function_throws(s, conv, conv_inst, depth);
                        if (r == 1) {
                            result = 1;
                            return true;
                        }
                        if (r < 0) return false;
                        child(arg);
                        return true;
                    }
                    if (param_class != given_class) return false;
                    if (param_class && (pc.a != gc.a || pc.d != gc.d || pc.kind != gc.kind)) {
                        // An object of another class, by value: made by the one function that
                        // converts it, as it throws. A conversion function giving the class by value
                        // makes the parameter itself ("hasher(const string_view)" given a string,
                        // by basic_string's "operator basic_string_view() const noexcept"); a
                        // converting constructor makes it from the argument. (Not a base, or a
                        // conversion by a reference, or where both would: not followed.)
                        if (by_reference || pc.kind != TypeKind::Record || gc.kind != TypeKind::Record) return false;
                        QualType made_type = canonical(s, param) & ~kQualMask;
                        u32 conv_inst = 0;
                        u32 conv = class_conversion_to(s, given.type, made_type, &conv_inst, false);
                        OverloadResult made = resolve_constructor(s, made_type, &given, 1, true, false);
                        bool by_constructor = made.kind == Overload::Chosen && made.decl != 0 && made.implicit == 0;
                        if (by_constructor) {
                            // (Its copy or move constructor, of what the conversion function gives,
                            // is not what converts.)
                            QualType made_fn = expr_decl_type(s, made.decl, made.inst);
                            const Type mf = made_fn != 0 && !is_unresolved(s, made_fn) ? canonical_type(s, made_fn) : Type{};
                            if (mf.kind != TypeKind::Function || mf.c == 0) return false;
                            Type first = canonical_type(s, s->type_lists.data[mf.b]);
                            if (first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) first = canonical_type(s, first.a);
                            if (first.kind == TypeKind::Record && first.a == pc.a && first.d == pc.d) by_constructor = false;
                        }
                        if ((conv != 0) == by_constructor) return false;
                        if (conv != 0) {
                            QualType gives = conversion_target(s, conv, conv_inst);
                            if (gives == 0 || is_unresolved(s, gives)) return false;
                            TypeKind gk = canonical_type(s, gives).kind;
                            if (gk == TypeKind::LValueRef || gk == TypeKind::RValueRef) return false;
                        }
                        int r = conv != 0 ? function_throws(s, conv, conv_inst, depth) : function_throws(s, made.decl, made.inst, depth);
                        if (r == 1) {
                            result = 1;
                            return true;
                        }
                        if (r < 0) return false;
                        child(arg);
                        return true;
                    }
                    // (A class by value: copied or moved from the argument, unless the argument is
                    // a value of it already, which is the parameter itself.)
                    // (By a constructor the class declares: as it throws, "f(std::move(it))" of an
                    // iterator whose move constructor is noexcept.)
                    if (param_class && !by_reference && given.category != kPrvalue && !copies_trivially(s, param)) {
                        if (pc.kind != TypeKind::Record) return false;
                        // (As is_nothrow_constructible tells, which follows the copy or move a
                        // class is given or defaults: "_Fake_copy_init<T>(declval<T&>())" of
                        // is_nothrow_convertible.)
                        Type bare = canonical_type(s, given.type);
                        QualType made_types[2] = {canonical(s, param) & ~kQualMask,
                                                  type_reference(s, bare.kind == TypeKind::LValueRef || bare.kind == TypeKind::RValueRef ? bare.a : given.type,
                                                                 given.category == kXvalue)};
                        int r = constructing_throws(s, made_types, 2);
                        if (r < 0) {
                            OverloadResult made = resolve_constructor(s, made_types[0], &given, 1, true, false);
                            if (made.kind != Overload::Chosen || made.implicit != 0 || made.decl == 0) return false;
                            r = function_throws(s, made.decl, made.inst, depth);
                        }
                        if (r == 1) {
                            result = 1;
                            return true;
                        }
                        if (r < 0) return false;
                    }
                }
                child(arg);
                return true;
            };
            for (u32 arg = p->nodes.data[n.first].next; arg != 0; arg = p->nodes.data[arg].next) {
                if (p->nodes.data[arg].kind != NodeKind::Pack) {
                    if (!argument(arg)) return -1;
                    continue;
                }
                // ("f(args...)": each element of the pack.)
                PackUse use = {};
                if (!body_pack_use(t, arg, &use)) return -1;
                for (u32 k = 0; k < use.count; ++k) {
                    u32 before = body_pack_begin(t, use, k);
                    bool told = argument(p->nodes.data[arg].first);
                    body_pack_end(t, use, before);
                    if (!told) return -1;
                }
            }
            // The callee: an object or a pointer, evaluated too.
            const Node& callee = p->nodes.data[n.first];
            if (callee.kind == NodeKind::Member) child(callee.first);
            if (callee.kind != NodeKind::Name && callee.kind != NodeKind::Member) child(n.first);
            return result;
        }
        default:
            return -1;
    }
}

int noexcept_operand(Sema* s, u32 operand, Env env) {
    const Parser* p = s->p;
    if (operand == 0 || s->unevaluated > kMaxUnevaluated) return -1;
    u32 fn = env.of;
    while (fn != 0 && p->decls.data[fn].kind != DeclKind::Function) fn = p->decls.data[fn].parent;
    Typer t = {};
    u32 tok = p->nodes.data[operand].tok;
    const DeclSyntax* sx = fn != 0 ? syntax_or_null(s, fn) : nullptr;
    if (fn == 0) {
        // In no function: a variable template's or a static member's initializer, a class
        // template's base, in an instance.
        if (env.inst == 0 || env.of == 0) return -1;
        t.s = s;
        t.env = env;
        t.function = env.of;
        t.body_inst = env.inst;
        t.judging = true;
    } else if (sx != nullptr && tok >= sx->spec_first && tok < sx->decl_end) {
        // In the function's own declaration: its noexcept condition or its trailing return type.
        if (!head_typer(s, tok, fn, env, &t)) return -1;
    } else if (env.inst != 0) {
        typer_begin_inst(s, &t, fn, env.inst);
    } else {
        if (decl_is_dependent(s, fn)) return -1;
        typer_begin(s, &t, fn);
    }
    ++s->unevaluated;
    int r = expression_throws(&t, operand, 0);
    --s->unevaluated;
    return r;
}

// A typer for the expression at `node` in `env`, as unevaluated_type types it. False if there
// is none: in the function's own declaration, which the typer cannot begin in.
static bool names_init_capture(Sema* s, u32 node, u32 depth);
static bool names_local_variable(Sema* s, u32 node, u32 depth);
static u32 lambdas_around(Sema* s, u32 tok, u32* out);

static bool unevaluated_typer(Sema* s, u32 node, Env env, Typer* t) {
    const Parser* p = s->p;
    if (node == 0 || env.of == 0 || s->unevaluated > kMaxUnevaluated) return false;
    u32 around = env.of;
    while (around != 0 && p->decls.data[around].kind != DeclKind::Function) around = p->decls.data[around].parent;
    if (p->decls.data[env.of].kind == DeclKind::Field && around != 0) {
        // A default member initializer of a class declared in a function: read in its class,
        // "sizeof(Port)" of a member after it, not in the function around the class.
        *t = {};
        if (env.inst != 0) {
            typer_begin_inst(s, t, env.of, env.inst);
        } else {
            typer_begin(s, t, env.of);
        }
        return true;
    }
    u32 fn = env.of;
    while (fn != 0 && p->decls.data[fn].kind != DeclKind::Function) fn = p->decls.data[fn].parent;
    *t = {};
    if (fn == 0) {
        // In no function: a variable template's or a static member's initializer, in an instance.
        // (Or a variable's of a namespace or a class, "static constexpr FAsciiSet Path = Name |
        // FAsciiSet(...)": with no instance.)
        if (env.inst == 0 && p->decls.data[env.of].kind != DeclKind::Var) return false;
        t->s = s;
        t->env = env;
        t->function = env.of;
        t->body_inst = env.inst;
        t->judging = true;
        return true;
    }
    // (In the function's own declaration the typer cannot begin: it reads the function's type.)
    const DeclSyntax* sx = syntax_or_null(s, fn);
    u32 tok = p->nodes.data[node].tok;
    if (sx == nullptr) return false;
    if (tok >= sx->spec_first && tok < sx->decl_end) {
        // (Its parameters' types, in an instance of a template being deduced, "enable_if<
        // (sizeof(return_ptr<C>()->operator()()) > 0)>::type*" in Eigen's has_nullary_operator:
        // as an initializer outside any function is.)
        if (env.inst == 0) return false;
        t->s = s;
        t->env = env;
        t->function = env.of;
        t->body_inst = env.inst;
        t->judging = true;
        return true;
    }
    if (env.inst != 0) {
        typer_begin_inst(s, t, fn, env.inst);
    } else {
        typer_begin(s, t, fn);
    }
    if (t->lambda_count == 0 && names_init_capture(s, node, 0)) {
        // An expression inside a lambda, of a variable its capture list declares, "const int a =
        // M.GetFirst();" with "[M = V]": typed in that lambda, as its body is.
        t->lambda_count = lambdas_around(s, tok, t->lambdas);
    }
    return true;
}

bool operator_function(Sema* s, u32 node, Env env, u32* fn, u32* inst, bool* reversed) {
    Typer t = {};
    if (!unevaluated_typer(s, node, env, &t)) return false;
    ++s->unevaluated;
    Expr e = type_expr(&t, node, 0);
    --s->unevaluated;
    const u64* chosen = e.type != 0 ? s->callees.find(node_key(&t, node)) : nullptr;
    if (chosen == nullptr || static_cast<u32>(*chosen >> 32) >= 0xFFFFFFF0u || static_cast<u32>(*chosen) == 0) return false;
    *fn = static_cast<u32>(*chosen);
    *inst = static_cast<u32>(*chosen >> 32);
    if (reversed != nullptr) *reversed = s->callees.find(reversed_key(node_key(&t, node))) != nullptr;
    return true;
}

QualType unevaluated_type(Sema* s, u32 node, Env env, bool* invalid) {
    *invalid = false;
    Typer t = {};
    if (!unevaluated_typer(s, node, env, &t)) return 0;
    ++s->unevaluated;
    Expr e = type_expr(&t, node, 0);
    --s->unevaluated;
    if (t.invalid) *invalid = true;
    if (e.type == 0 || is_unresolved(s, e.type)) return 0;
    return e.type;
}

// Whether the expression at `node` certainly is not valid where env says, as an operand that is
// typed but not evaluated: "static_cast<void>(T::query(P{}))" where that call is no call.
bool unevaluated_invalid(Sema* s, u32 node, Env env) {
    Typer t = {};
    if (!unevaluated_typer(s, node, env, &t)) return false;
    ++s->unevaluated;
    type_expr(&t, node, 0);
    bool invalid = t.invalid || expr_valid(&t, node, 0) == 0;
    --s->unevaluated;
    return invalid;
}

// "decltype(v)" of a name alone, where it names a variable, a parameter, a data member or a
// variable template's specialization ("decltype(P::template static_query_v<T>)"): the type
// declared for it, which is no reference unless declared one. 0 where it names none of those.
static QualType declared_type_of_name(Typer* t, const Node& n) {
    Sema* s = t->s;
    u32 decl = 0;
    u32 inst = 0;
    if (n.kind == NodeKind::Member) {
        // (A member access, "decltype(std::declval<T>().Value)": the data member's declared type.)
        u32 quals = 0;
        u8 category = 0;
        if (!member_decl(t, n, &decl, &inst, &quals, &category, 0)) return 0;
        DeclKind member_kind = s->p->decls.data[decl].kind;
        if (member_kind != DeclKind::Field && member_kind != DeclKind::Var) return 0;
        QualType declared = expr_decl_type(s, decl, inst);
        return declared != 0 && !is_unresolved(s, declared) ? declared : 0;
    }
    if (n.kind != NodeKind::Name || !resolve_name(t, n, &decl, &inst)) return 0;
    // (A member a using-declaration names, "using FVector2d::X;" then "decltype(X)".)
    through_using(s, &decl, &inst);
    DeclKind kind = s->p->decls.data[decl].kind;
    if (kind == DeclKind::VarTemplate) {
        u32 pattern = 0;
        u32 var_inst = 0;
        if (!variable_instance(t, n, &pattern, &var_inst)) return 0;
        decl = pattern;
        inst = var_inst;
        kind = DeclKind::Var;
    }
    if (kind != DeclKind::Var && kind != DeclKind::Param && kind != DeclKind::Field) return 0;
    QualType declared = expr_decl_type(s, decl, inst);
    return declared != 0 && !is_unresolved(s, declared) ? declared : 0;
}

// Whether the expression at `node`, of type `type`, discards a value that certainly has no
// type: an operand of a comma, or of a cast to void, that has none and is judged ill-formed.
// (Operands that have a type are left alone: "decltype(A{1, 2}, T())", brace elision that
// expr_valid does not follow.)
static bool discards_invalid(Typer* t, u32 node, QualType type, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    if (node == 0 || depth > 16) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Comma) {
        for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
            Expr e = type_expr(t, child, 0);
            if (t->invalid) return true;
            if (e.type == 0 ? expr_valid(t, child, 0) == 0 : discards_invalid(t, child, e.type, depth + 1)) return true;
        }
        return false;
    }
    if (n.kind != NodeKind::CStyleCast && n.kind != NodeKind::NamedCast && n.kind != NodeKind::Construct) return false;
    const Type c = type != 0 ? canonical_type(s, type) : Type{};
    if (c.kind != TypeKind::Builtin || c.builtin != Builtin::Void) return false;
    u32 operand = n.first != 0 ? p->nodes.data[n.first].next : 0;
    if (operand == 0 || p->nodes.data[operand].next != 0) return false;
    Expr e = type_expr(t, operand, 0);
    if (t->invalid) return true;
    return e.type == 0 ? expr_valid(t, operand, 0) == 0 : discards_invalid(t, operand, e.type, depth + 1);
}

// The type "decltype(operand)" stands for in instance env.inst of template env.of, where the
// operand names the template's parameters and what is declared around it but no function's
// parameters. 0 if that is not known; *invalid if the operand certainly has no type.
static QualType instance_decltype(Sema* s, u32 operand, Env env, bool* invalid) {
    if (env.of == 0) return 0;
    // (Outside any instance, only in a declaration that is no template's: "decltype(g(1),
    // void()) f();".)
    if (env.inst == 0 && ((s->p->decls.data[env.of].flags & kDeclTemplated) || decl_is_dependent(s, env.of))) return 0;
    Typer t = {};
    t.s = s;
    t.env = env;
    t.function = env.of;
    t.body_inst = env.inst;
    t.judging = true;
    // (Inside "pattern...", each element's operand is its own: "decltype(get<I>(x))..." of a
    // partial specialization, kept apart by the elements bound now.)
    for (u32 i = 0; i < s->pack_subs.count; ++i) {
        const PackSub& sub = s->pack_subs.data[i];
        if (sub.arg.kind == ArgKind::Pack) continue;
        t.variant = hash_u64(t.variant ^ (u64{sub.param} << 32) ^ sub.arg.value ^ (sub.arg.kind == ArgKind::Type ? canonical(s, sub.arg.type) : 0)) | 1;
    }
    ++s->unevaluated;
    Expr e = type_expr(&t, operand, 0);
    // (One with no type may be one that certainly has none: the alias is no type then.)
    if (e.type == 0 && !t.invalid && expr_valid(&t, operand, 0) == 0) t.invalid = true;
    // (Nor one whose value is discarded, "decltype((void)(declval<S&>() << declval<T>()))" or
    // "decltype(declval<T>().foo(), void())": void whatever its operand, which may have none.)
    if (e.type != 0 && !t.invalid && discards_invalid(&t, operand, e.type, 0)) t.invalid = true;
    QualType named = e.type != 0 && !t.invalid ? declared_type_of_name(&t, s->p->nodes.data[operand]) : 0;
    --s->unevaluated;
    if (t.invalid) *invalid = true;
    if (named != 0) return named;
    if (e.type == 0 || is_unresolved(s, e.type)) return 0;
    return e.category == kPrvalue ? e.type : type_reference(s, e.type, e.category == kXvalue);
}

// Whether the expression at `node` names a variable a lambda's capture list declares.
static bool names_init_capture(Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 32) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Name && n.ref != 0 && is_init_capture(s, n.ref)) return true;
    if (n.kind == NodeKind::Lambda) return false;
    for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) {
        if (names_init_capture(s, c, depth + 1)) return true;
    }
    return false;
}

// The Lambda nodes whose bodies token `tok` is in, outermost first: how many. (Looked for
// through every Lambda node, Sema::lambda_nodes: a lambda in a variable's initializer is not a
// child of the statement.)
// Whether the expression names a local variable or parameter (not inside a lambda in it): inside a lambda, a
// copy it captures is what "decltype(x)" and "decltype((x))" see (const where the lambda is not mutable).
static bool names_local_variable(Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 32) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Name && n.ref != 0 && (p->decls.data[n.ref].kind == DeclKind::Var || p->decls.data[n.ref].kind == DeclKind::Param) &&
        (p->decls.data[n.ref].flags & kDeclLocal))
        return true;
    if (n.kind == NodeKind::This) return true;  // ("[*this]" makes it another object)
    if (n.kind == NodeKind::Lambda) return false;
    for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) {
        if (names_local_variable(s, c, depth + 1)) return true;
    }
    return false;
}

static u32 lambdas_around(Sema* s, u32 tok, u32* out) {
    const Parser* p = s->p;
    u32 seen = s->lambda_nodes_seen == 0 ? 1 : s->lambda_nodes_seen;
    for (; seen < p->nodes.count; ++seen) {
        if (p->nodes.data[seen].kind == NodeKind::Lambda) s->lambda_nodes.push(seen);
    }
    s->lambda_nodes_seen = seen;
    u32 count = 0;
    for (u32 i = 0; i < s->lambda_nodes.count; ++i) {
        u32 x = s->lambda_nodes.data[i];
        const Node& n = p->nodes.data[x];
        if (n.tok >= tok || n.last == 0 || p->nodes.data[n.last].kind != NodeKind::Compound) continue;
        u32 open = p->nodes.data[n.last].tok;
        u32 close = tok_is(s, open, Tok::LBrace) ? skip_group(s, open, p->toks.count) : 0;
        if (close == 0 || tok <= open || tok >= close) continue;
        if (count == kMaxLambdaDepth) return 0;
        // (In order of where they start: the outer one first.)
        u32 at = count++;
        while (at > 0 && p->nodes.data[out[at - 1]].tok > n.tok) {
            out[at] = out[at - 1];
            --at;
        }
        out[at] = x;
    }
    return count;
}

// "decltype(C::X)" of a data member X named with its class: X's declared type, looked for in
// the class the qualifier names (in the instance `env` is in, "decltype(T::X)" there).
static QualType qualified_field_type(Sema* s, const Node& n, Env env) {
    const Parser* p = s->p;
    QualType qualifier = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (n.kind != NodeKind::Name || n.extra == 0 || n.extra >= n.tok || !tok_is(s, n.tok - 1, Tok::ColonColon) || tok_at(s, n.tok).kind != Tok::Identifier ||
        !read_qualifier(s, n.extra, n.tok - 1, env, &qualifier, &is_namespace, &why) || qualifier == 0 || is_unresolved(s, qualifier)) {
        return 0;
    }
    const Type qt = canonical_type(s, qualifier);
    u32 member = 0;
    u32 member_inst = 0;
    if (qt.kind != TypeKind::Record || lookup_in_class(s, qt.a, qt.d, tok_at(s, n.tok).ident, &member, &member_inst, &why, 0) != Found::Yes ||
        p->decls.data[member].kind != DeclKind::Field) {
        return 0;
    }
    QualType type = decl_type(s, member, member_inst);
    return type != 0 && !is_unresolved(s, type) ? type : 0;
}

QualType decltype_type(Sema* s, u32 tok, Env env, bool* invalid) {
    const Parser* p = s->p;
    *invalid = false;
    const u32* kept = p->decltypes.find(tok);
    if (kept == nullptr || *kept == 0 || s->unevaluated > kMaxUnevaluated) return 0;
    // The function it is written in: its parameters and locals are what the operand names.
    u32 fn = env.of;
    while (fn != 0 && p->decls.data[fn].kind != DeclKind::Function) fn = p->decls.data[fn].parent;
    if (fn == 0 && env.of != 0 && (p->decls.data[env.of].flags & kDeclLocal)) {
        // A local of a lambda in a variable's initializer ("static FAutoConsoleCommand Cmd(...,
        // [](...) { UE_LOGF(...); })", whose static record's type is decltype(Format)): read
        // where that initializer is, as the lambda's body is.
        for (u32 x = p->decls.data[env.of].parent, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].parent, ++steps) {
            if (p->decls.data[x].kind == DeclKind::Var && !(p->decls.data[x].flags & kDeclLocal)) {
                fn = x;
                break;
            }
        }
    }
    if (fn == 0 && env.inst == 0 && env.of != 0 && p->decls.data[env.of].kind == DeclKind::Var && !(p->decls.data[env.of].flags & kDeclLocal)) {
        // A lambda with "auto" parameters written in a variable's initializer, read for one call's
        // types (bind_auto_subs): typed where that initializer is, as its body is.
        for (u32 i = 0; i < s->pack_subs.count && fn == 0; ++i) {
            u32 owner = p->decls.data[s->pack_subs.data[i].param].kind == DeclKind::Param ? p->decls.data[s->pack_subs.data[i].param].parent : 0;
            for (u32 steps = 0; owner != 0 && owner != env.of && steps < 64; ++steps) owner = p->decls.data[owner].parent;
            if (owner == env.of) fn = env.of;
        }
    }
    // (Before a function template's declaration, in its parameters or the requires-clause
    // after them: the function's own parameters are not named there, and its type is not made yet.)
    const DeclSyntax* head = fn != 0 ? syntax_or_null(s, fn) : nullptr;
    bool in_head = head != nullptr && tok < head->spec_first && env.inst != 0;
    if (env.inst != 0 && !p->lang_c) {
        // "decltype(T::f)" of a member of the class an instance names that is no operand: a type, a
        // function that is not static, or one of several: no type (a substitution that fails).
        const Node& q = p->nodes.data[*kept];
        if (q.kind == NodeKind::Name && q.extra != 0 && q.extra < q.tok && tok_is(s, q.tok - 1, Tok::ColonColon) && tok_at(s, q.tok).kind == Tok::Identifier) {
            QualType qualifier = 0;
            bool is_namespace = false;
            Why why = Why::None;
            if (read_qualifier(s, q.extra, q.tok - 1, env, &qualifier, &is_namespace, &why) && qualifier != 0 && !is_unresolved(s, qualifier)) {
                const Type qt = canonical_type(s, qualifier);
                u32 member = 0;
                u32 member_inst = 0;
                if (qt.kind == TypeKind::Record && lookup_in_class(s, qt.a, qt.d, tok_at(s, q.tok).ident, &member, &member_inst, &why, 0) == Found::Yes) {
                    DeclKind kind = p->decls.data[member].kind;
                    bool several = false;
                    for (u32 x = p->decls.data[member].prev_named; x != 0 && !several; x = p->decls.data[x].prev_named) several = p->decls.data[x].scope == p->decls.data[member].scope;
                    if (kind == DeclKind::Typedef || kind == DeclKind::Class || kind == DeclKind::Enum ||
                        (kind == DeclKind::Function && (several || !is_static_member(s, member)))) {
                        *invalid = true;
                        return 0;
                    }
                }
            }
        }
    }
    if (p->lang_c && p->nodes.data[*kept].kind == NodeKind::Name && p->nodes.data[*kept].ref != 0 &&
        p->decls.data[p->nodes.data[*kept].ref].kind == DeclKind::Enumerator) {
        // C's "typeof(hot)" of an enumerator: an int, as C's enumerators are.
        return type_builtin(s, Builtin::Int);
    }
    {
        // "decltype(__func__)" (and "__FUNCTION__"): the predefined variable's own type, an array of
        // const char, not a reference to it as an expression that is an lvalue has.
        const Node& named = p->nodes.data[*kept];
        if (named.kind == NodeKind::String && fn != 0 && named.extra == named.tok + 1 && kw_at(s, named.tok) == Kw::func_name) {
            Typer t = {};
            t.s = s;
            t.env = env;
            t.function = env.of;
            t.judging = true;
            ++s->unevaluated;
            Expr e = type_expr(&t, *kept, 0);
            --s->unevaluated;
            if (e.type != 0 && !is_unresolved(s, e.type)) return e.type;
        }
    }
    if (fn == 0 && env.inst == 0) {
        // In no function and no template: "decltype(x) x;" defining a variable of a namespace
        // declared before, an unparenthesized name of a variable is that variable's type.
        const Node& n = p->nodes.data[*kept];
        u32 named = n.kind == NodeKind::Name ? n.ref : 0;
        // (In a class, "using EventType = decltype(events);": a data member, the class's own or
        // a base's, is its declared type.)
        const Scope& around = p->scopes.data[p->decls.data[env.of].scope];
        if (n.kind == NodeKind::Name && (n.extra == 0 || n.extra == n.tok) && around.kind == ScopeKind::Class && around.owner != 0 &&
            (named == 0 || p->decls.data[named].kind == DeclKind::Field) && tok_at(s, n.tok).kind == Tok::Identifier) {
            u32 member = 0;
            u32 member_inst = 0;
            Why why = Why::None;
            if (lookup_in_class(s, around.owner, 0, tok_at(s, n.tok).ident, &member, &member_inst, &why, 0) != Found::Yes || p->decls.data[member].kind != DeclKind::Field) return 0;
            QualType type = decl_type(s, member, member_inst);
            return type != 0 && !is_unresolved(s, type) ? type : 0;
        }
        if (n.kind == NodeKind::Name && named != 0 && p->decls.data[named].kind == DeclKind::Field && n.extra != 0 && n.extra != n.tok &&
            !(p->decls.data[named].flags & kDeclTemplated)) {
            // A data member named with its class, "decltype(FMask::Bitmask)": its declared type.
            QualType type = decl_type(s, named, 0);
            if (type != 0 && !is_unresolved(s, type)) return type;
            // (Of a class template's instance, "decltype(FVector::X)" of TVector<double>: looked
            // for in the class the qualifier names.)
            return qualified_field_type(s, n, env);
        }
        bool member_address = n.kind == NodeKind::Unary && n.op == static_cast<u16>(Tok::Amp) && n.first != 0 && p->nodes.data[n.first].kind == NodeKind::Name;
        bool other = n.kind == NodeKind::Construct || n.kind == NodeKind::Binary || n.kind == NodeKind::Comma || n.kind == NodeKind::CStyleCast || n.kind == NodeKind::NamedCast;
        if (n.kind == NodeKind::Member && env.of != 0) {
            // A member of an object, "decltype(std::declval<FV>().Value)": the member's declared type.
            Typer t = {};
            t.s = s;
            t.env = env;
            t.function = env.of;
            t.judging = true;
            ++s->unevaluated;
            Expr e = type_expr(&t, *kept, 0);
            QualType declared = e.type != 0 && !t.invalid ? declared_type_of_name(&t, n) : 0;
            --s->unevaluated;
            if (t.invalid) *invalid = true;
            return declared;
        }
        if ((n.kind == NodeKind::Call || member_address || other) && env.of != 0) {
            // A call, "struct G : decltype(f<int>(0)) {}": typed where it is written. (Or an
            // address of a name, "using PT = decltype(&FB::GetFName);"; or a cast or an operator,
            // "decltype(g(1), void())".)
            Typer t = {};
            t.s = s;
            t.env = env;
            t.function = env.of;
            t.judging = true;
            ++s->unevaluated;
            Expr e = type_expr(&t, *kept, 0);
            --s->unevaluated;
            if (t.invalid) *invalid = true;
            if (e.type == 0 || is_unresolved(s, e.type)) return 0;
            return e.category == kPrvalue ? e.type : type_reference(s, e.type, e.category == kXvalue);
        }
        if (named != 0 && p->decls.data[named].kind == DeclKind::Function && !(p->decls.data[named].flags & kDeclTemplated) && (n.extra == 0 || n.extra == n.tok)) {
            // A function, "using FSplit = decltype(SplitByAxisX);": its function type.
            QualType type = decl_type(s, named, 0);
            return type != 0 && !is_unresolved(s, type) ? type : 0;
        }
        if (named != 0 && p->decls.data[named].kind == DeclKind::Enumerator) {
            // An enumerator, "decltype(ECounters::NumPrealloc)": its enumeration.
            u32 parent = p->decls.data[named].parent;
            if (parent == 0 || p->decls.data[parent].kind != DeclKind::Enum || decl_is_dependent(s, parent)) return 0;
            return type_enum(s, tag_key(s, parent), 0);
        }
        if (named == 0 && n.kind != NodeKind::Name && n.kind != NodeKind::Lambda) {
            // Any other expression, "typedef __typeof__(sizeof(int)) size_t;": typed where it
            // is written. (C's typeof of an lvalue is its type, not a reference.)
            Typer t = {};
            t.s = s;
            t.env = env;
            t.function = env.of;
            t.judging = true;
            ++s->unevaluated;
            Expr e = type_expr(&t, *kept, 0);
            --s->unevaluated;
            if (t.invalid) *invalid = true;
            if (e.type == 0 || is_unresolved(s, e.type)) return 0;
            return e.category == kPrvalue || p->lang_c ? e.type : type_reference(s, e.type, e.category == kXvalue);
        }
        if (n.kind == NodeKind::Name && named != 0 && p->decls.data[named].kind == DeclKind::VarTemplate && env.of != 0) {
            // A variable template's specialization, "using Pred = decltype(is_less_than<3>);":
            // its declared type in that instance.
            Typer t = {};
            t.s = s;
            t.env = env;
            t.function = env.of;
            t.judging = true;
            ++s->unevaluated;
            Expr e = type_expr(&t, *kept, 0);
            QualType declared = e.type != 0 && !t.invalid ? declared_type_of_name(&t, n) : 0;
            --s->unevaluated;
            if (t.invalid) *invalid = true;
            return declared;
        }
        if (named == 0 || p->decls.data[named].kind != DeclKind::Var || named == env.of || (p->decls.data[named].flags & kDeclTemplated)) return 0;
        // (Its first declaration: the one being declared may be the name's latest.)
        const Decl& d = p->decls.data[named];
        const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
        u32 first = named;
        for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 64; x = p->decls.data[x].prev_named, ++steps) {
            if (p->decls.data[x].kind == DeclKind::Var && p->decls.data[x].scope == d.scope && x != env.of && x < first) first = x;
        }
        if (first == env.of) return 0;
        QualType type = decl_type(s, first, 0);
        return type != 0 && !is_unresolved(s, type) ? type : 0;
    }
    {
        // "decltype(V)" of a template value parameter, in an instance: the type of its value,
        // read from the binding at once (an element of a pack, "decltype(Funcs)...", is each
        // its own, which the typer's tables would not tell apart).
        const Node& n = p->nodes.data[*kept];
        TArg arg = {};
        if (n.kind == NodeKind::Name && n.ref != 0 && p->decls.data[n.ref].kind == DeclKind::Param && (n.extra == 0 || n.extra == n.tok)) {
            // A lambda's "auto" parameter (or an element of its pack) bound for this reading: its
            // declared type.
            for (u32 i = s->pack_subs.count; i-- > 0;) {
                const PackSub& sub = s->pack_subs.data[i];
                if (sub.param != n.ref) continue;
                // (The whole pack, bound again above the element being expanded, "(decltype(Args)&&)Args...":
                // the element's.)
                if (sub.arg.kind == ArgKind::Pack) continue;
                if (sub.arg.kind == ArgKind::Type && sub.arg.type != 0 && !is_unresolved(s, sub.arg.type)) return sub.arg.type;
                break;
            }
        }
        if (env.inst != 0 && n.kind == NodeKind::Name && n.ref != 0 && p->decls.data[n.ref].kind == DeclKind::TemplateValueParam && (n.extra == 0 || n.extra == n.tok) &&
            find_binding(s, env.inst, n.ref, &arg) && arg.kind == ArgKind::Value) {
            if (arg.type != 0 && !is_unresolved(s, arg.type)) return canonical(s, arg.type) & ~kQualMask;
            // (A literal written for a parameter declared "auto" carries no type: that of the
            // literal, "template <auto V> ... decltype(V)" of "f<0>()".)
            if (arg.type == 0) {
                QualType declared = decl_type(s, n.ref, env.inst);
                if (declared != 0 && is_unresolved(s, declared) && unresolved_why(s, declared) == Why::Auto && arg.reserved2 != 0) {
                    static const Builtin written[4] = {Builtin::Int, Builtin::UInt, Builtin::LongLong, Builtin::ULongLong};
                    return type_builtin(s, written[(arg.reserved2 - 1) & 3]);
                }
                // (Or declared by another's type, "decltype(SmallVal) EqualVal": that type.)
                if (declared != 0 && !is_unresolved(s, declared)) return canonical(s, declared) & ~kQualMask;
            }
        }
    }
    if (fn == 0 && env.inst != 0) {
        // A data member named with a class of the instance, "using FloatType = decltype(T::X);":
        // its declared type.
        const Node& n = p->nodes.data[*kept];
        if (n.kind == NodeKind::Name && n.extra != 0 && n.extra != n.tok && (n.ref == 0 || p->decls.data[n.ref].kind == DeclKind::Field)) {
            QualType type = qualified_field_type(s, n, env);
            if (type != 0) return type;
        }
    }
    if (fn == 0 || in_head) {
        // In no function: an alias template's own type, in an instance of it
        // ("template <class A> using TSize = decltype(std::declval<A&>().Size());"). The
        // operand names the template's parameters and what is declared around it.
        return instance_decltype(s, *kept, env, invalid);
    }
    // In the function's own declaration, "auto f(T x) -> decltype(g(x))": apart, since the
    // typer reads the function's type to begin.
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return 0;
    if (tok >= sx->spec_first && tok < sx->decl_end) {
        // (Anywhere in the trailing return type: "-> TFuture<decltype(Callable())>".)
        bool trailing = false;
        i32 parens = 0;
        for (u32 back = tok; back > sx->spec_first && env.of == fn; --back) {
            Tok k = tok_at(s, back - 1).kind;
            if (k == Tok::RParen || k == Tok::RSquare) ++parens;
            if (k == Tok::LParen || k == Tok::LSquare) {
                if (parens == 0) break;  // inside the parameters, or something else's parentheses
                --parens;
            }
            if (k == Tok::Arrow && parens == 0) {
                trailing = true;
                break;
            }
        }
        if (trailing) return trailing_decltype(s, tok, fn, env, *kept, invalid);
        const Node& n = p->nodes.data[*kept];
        const Scope& around = p->scopes.data[p->decls.data[fn].scope];
        if (env.inst == 0 && n.kind == NodeKind::Name && n.ref != 0 && n.ref != fn && p->decls.data[n.ref].kind == DeclKind::Function &&
            !(p->decls.data[n.ref].flags & kDeclTemplated) && (n.extra == 0 || n.extra == n.tok)) {
            // A function, in the parameters of another, "void f(decltype(foo)*)": its function type.
            QualType type = decl_type(s, n.ref, 0);
            return type != 0 && !is_unresolved(s, type) ? type : 0;
        }
        if (env.inst == 0 && env.of == fn && n.kind == NodeKind::Name && (n.extra == 0 || n.extra == n.tok) && around.kind == ScopeKind::Class &&
            around.owner != 0 && tok_at(s, n.tok).kind == Tok::Identifier) {
            // A data member of the function's class, "const decltype(Input)& GetInput() const"
            // (UAF's latent property getters): its declared type.
            u32 member = 0;
            u32 member_inst = 0;
            Why why = Why::None;
            if (lookup_in_class(s, around.owner, 0, tok_at(s, n.tok).ident, &member, &member_inst, &why, 0) == Found::Yes && p->decls.data[member].kind == DeclKind::Field) {
                QualType type = decl_type(s, member, member_inst);
                return type != 0 && !is_unresolved(s, type) ? type : 0;
            }
        }
        // In a function template's parameters, for its arguments being substituted,
        // "R(decltype(&C::template Requires<Ts...>)*)" (TModels_V): as before the declaration,
        // naming the template's parameters and what is declared around it.
        // (Or read for one of those parameters, "void Set(decltype(Hook) H)", whose type is
        // asked for in the body.)
        bool own_param = env.of != fn && p->decls.data[env.of].kind == DeclKind::Param && p->decls.data[env.of].parent == fn;
        return env.of == fn || own_param ? instance_decltype(s, *kept, env, invalid) : 0;
    }
    Typer t = {};
    if (env.inst != 0) {
        typer_begin_inst(s, &t, fn, env.inst);
    } else {
        typer_begin(s, &t, fn);
    }
    if (t.auto_count == 0) {
        // In a lambda with "auto" parameters, read for one call's types (bind_auto_subs): those
        // parameters are declared as that call has them, "decltype(*Data)".
        u64 variant = 0;
        for (u32 i = 0; i < s->pack_subs.count && t.auto_count < kMaxAutoBound; ++i) {
            const PackSub& sub = s->pack_subs.data[i];
            if (p->decls.data[sub.param].kind != DeclKind::Param) continue;
            if (sub.arg.kind != ArgKind::Type && sub.arg.kind != ArgKind::Pack) continue;
            if (sub.arg.kind == ArgKind::Type && sub.arg.type == 0) continue;
            // (A parameter of a lambda written in the function.)
            u32 owner = p->decls.data[sub.param].parent;
            for (u32 steps = 0; owner != 0 && owner != fn && steps < 64; ++steps) owner = p->decls.data[owner].parent;
            if (owner != fn) continue;
            if (sub.arg.kind == ArgKind::Pack) {
                // (Its pack, "const TArrayView<T>&... Views": each element's type, for what
                // expands it, "decltype(Callback(Views[0]..., 0))".)
                if (t.auto_pack != 0) continue;
                u32 first = s->type_lists.count;
                for (u32 k = 0; k < pack_count(sub.arg); ++k) {
                    const TArg& element = s->targs.data[pack_first(sub.arg) + k];
                    s->type_lists.push(element.kind == ArgKind::Type ? element.type : 0);
                    variant = hash_u64(variant ^ (element.kind == ArgKind::Type ? canonical(s, element.type) : 0) ^ (u64{sub.param} << 32) ^ k);
                }
                t.auto_pack = sub.param;
                t.auto_pack_types = first;
                t.auto_pack_count = pack_count(sub.arg);
                continue;
            }
            t.auto_params[t.auto_count] = sub.param;
            t.auto_types[t.auto_count++] = sub.arg.type;
            variant = hash_u64(variant ^ canonical(s, sub.arg.type) ^ (u64{sub.param} << 32));
        }
        if (t.auto_count != 0 || t.auto_pack != 0) t.variant = hash_u64(variant ^ 0xD6E8FEB86659FD93ull) | 1;
        for (u32 i = 0; i < t.auto_count; ++i) t.auto_variants[i] = t.variant;
    }
    {
        // In an expansion of a template's pack, "TTuple<decltype(Get<Indices>())...>": each
        // element is typed apart, since what is kept for a node would tell them not. (In a
        // lambda's call too, "tuple<decltype(iter_move(declval<iterator_t<Rs>>()))...>" of the
        // function's pack in "[]<class Z>(Z& z) { ... }".)
        u64 elements = 0;
        for (u32 i = 0; i < s->pack_subs.count; ++i) {
            const PackSub& sub = s->pack_subs.data[i];
            DeclKind kind = p->decls.data[sub.param].kind;
            if (kind != DeclKind::TemplateTypeParam && kind != DeclKind::TemplateValueParam) continue;
            elements = hash_u64(elements ^ sub.arg.value ^ (sub.arg.type != 0 ? canonical(s, sub.arg.type) : 0) ^ (u64{sub.param} << 32));
        }
        if (elements != 0) {
            u64 before = t.variant;
            t.variant = hash_u64(before ^ elements ^ 0x9E3779B97F4A7C15ull) | 1;
            for (u32 i = 0; i < t.auto_count; ++i) {
                if (t.auto_variants[i] == before) t.auto_variants[i] = t.variant;
            }
        }
    }
    if (t.lambda_count == 0 && (names_init_capture(s, *kept, 0) || names_local_variable(s, *kept, 0))) {
        // Inside a lambda, of a variable its capture list declares, "decltype(Callback(T{}, 0))"
        // of "[Callback = Forward<Func>(InCallback)]": typed in that lambda, as its body is.
        t.lambda_count = lambdas_around(s, tok, t.lambdas);
    }
    ++s->unevaluated;
    const Node n = p->nodes.data[*kept];
    QualType out = 0;
    if (n.kind == NodeKind::Name) {
        // A name alone: the type its declaration gives it, a reference if it is declared one.
        u32 decl = 0;
        u32 inst = 0;
        if (resolve_name(&t, n, &decl, &inst)) {
            // (A member a using-declaration names, "using FVector2d::X;" then "decltype(X)".)
            through_using(s, &decl, &inst);
            DeclKind kind = p->decls.data[decl].kind;
            if (kind == DeclKind::VarTemplate) out = declared_type_of_name(&t, n);
            if (kind == DeclKind::Var && t.lambda_count != 0 && is_init_capture(s, decl)) {
                // A variable a lambda's capture list declares: the type its initializer gives it,
                // "[&x = init]" a reference ("decltype(x)" is not of the closure's member, which
                // a lambda that is not mutable sees const).
                Expr e = init_capture(&t, decl, 0);
                if (e.type != 0 && !is_unresolved(s, e.type)) {
                    bool by_reference = tok_is(s, p->decls.data[decl].tok - 1, Tok::Amp);
                    out = by_reference ? type_reference(s, canonical(s, e.type), false) : canonical(s, e.type) & ~kQualMask;
                }
            } else if (kind == DeclKind::Var || kind == DeclKind::Param || kind == DeclKind::Field || (kind == DeclKind::Function && !(p->decls.data[decl].flags & kDeclTemplated))) {
                // (A function, "decltype(separateTwistComponentByAxisX)*": its function type.)
                QualType declared = expr_decl_type(s, decl, inst);
                if (declared != 0 && !is_unresolved(s, declared)) {
                    out = declared;
                } else if (kind == DeclKind::Var && declared != 0 &&
                           (unresolved_why(s, declared) == Why::Auto || unresolved_why(s, declared) == Why::Decltype ||
                            (unresolved_why(s, declared) == Why::Template && (p->decls.data[decl].flags & kDeclLocal)))) {
                    // A variable declared auto: the type its initializer gives it. (Or a local
                    // declared with a class template's name, "istreambuf_iterator First{Istr};":
                    // the class its initializer deduces.)
                    QualType deduced = body_auto_type(&t, decl);
                    if (deduced != 0 && !is_unresolved(s, deduced)) out = deduced;
                }
            } else if (kind == DeclKind::Enumerator) {
                // An enumerator: its enumeration, "decltype(T::F)" of a scoped enum a template declares.
                Expr e = type_expr(&t, *kept, 0);
                if (e.type != 0 && !is_unresolved(s, e.type) && !t.invalid) out = e.type;
            }
        }
    } else if (n.kind == NodeKind::Member) {
        // A member access alone: the member's declared type.
        u32 decl = 0;
        u32 inst = 0;
        u32 quals = 0;
        u8 category = kLvalue;
        if (member_decl(&t, n, &decl, &inst, &quals, &category, 0) && p->decls.data[decl].kind == DeclKind::Field) {
            QualType declared = expr_decl_type(s, decl, inst);
            if (declared != 0 && !is_unresolved(s, declared)) out = declared;
        }
    } else {
        // Any other expression: its type, as a reference if it is an lvalue or an xvalue.
        Expr e = type_expr(&t, *kept, 0);
        if (e.type != 0 && !is_unresolved(s, e.type)) {
            out = e.category == kPrvalue ? e.type : type_reference(s, e.type, e.category == kXvalue);
        }
    }
    --s->unevaluated;
    return out;
}

int requirement_expr(Sema* s, u32 node, Env env, QualType* of_expression) {
    if (node == 0 || s->unevaluated > kMaxUnevaluated) return -1;
    // A typer with no function: the names the expression can use are the requires-expression's
    // own parameters and what is declared around the concept, which is where lookup starts.
    Typer t = {};
    t.s = s;
    t.env = env;
    t.function = env.of;
    t.body_inst = env.inst;
    t.judging = true;
    // (What it finds is kept apart from what the function's own body types for the same nodes:
    // this typer has no class, no "this", for a requires-expression written in a body.)
    t.variant = 0x5245515549524553ull;
    // (In a member function's trailing requires-clause, "requires requires { (*this)(r.peek()); }":
    // "this" is the object the function is called on.)
    u32 fn = env.of;
    if (fn != 0 && s->p->decls.data[fn].kind == DeclKind::Function) {
        const DeclSyntax* sx = syntax_or_null(s, fn);
        u32 tok = s->p->nodes.data[node].tok;
        u32 body = s->p->decls.data[fn].init;
        u32 body_tok = body != 0 ? s->p->nodes.data[body].tok : ~0u;
        Typer head = {};
        if (sx != nullptr && tok > sx->decl_first && tok < body_tok && head_typer(s, tok, fn, env, &head) && head.this_known) {
            t.cls = head.cls;
            t.cls_inst = head.cls_inst;
            t.this_known = true;
            t.this_type = head.this_type;
            t.is_const = head.is_const;
            t.is_volatile = head.is_volatile;
            t.is_restrict = head.is_restrict;
        }
    }
    // (Inside a generic lambda's body, read for one call's types: kept apart for each,
    // "requires { TBaseStructure<T>::Get(); }" of "[]<typename T>(const T&)".)
    for (u32 i = 0; i < s->pack_subs.count; ++i) {
        const PackSub& sub = s->pack_subs.data[i];
        t.variant = hash_u64(t.variant ^ (u64{sub.param} << 32) ^ sub.arg.value ^ (sub.arg.type != 0 ? canonical(s, sub.arg.type) : 0));
    }
    ++s->unevaluated;
    int holds = expr_valid(&t, node, 0);
    if (holds == 1) {
        Expr e = type_expr(&t, node, 0);
        if (e.type == 0 || is_unresolved(s, e.type)) {
            holds = -1;
        } else {
            *of_expression = e.category == kPrvalue ? e.type : type_reference(s, e.type, e.category == kXvalue);
        }
    }
    --s->unevaluated;
    return holds;
}

int body_requires(Typer* t, u32 node) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Requires || s->unevaluated > kMaxUnevaluated) return -1;
    int all = 1;
    for (u32 child = p->nodes.data[node].first; child != 0; child = p->nodes.data[child].next) {
        const Node r = p->nodes.data[child];
        if (r.kind != NodeKind::Requirement) return -1;
        int holds = -1;
        if (r.op == 1) {
            // "typename T::X;"
            QualType type = read_type_id(s, r.tok, r.extra, t->env);
            holds = type == 0 ? -1 : !is_unresolved(s, type) ? 1 : unresolved_why(s, type) == Why::Substitution ? 0 : -1;
        } else if (r.op == 0 && r.first != 0) {
            // An expression: whether it is well-formed in the body.
            Typer judge = *t;
            judge.judging = true;
            judge.invalid = false;
            ++s->unevaluated;
            holds = expr_valid(&judge, r.first, 0);
            --s->unevaluated;
        }
        if (holds == 0) return 0;
        if (holds < 0) all = -1;
    }
    return all;
}

int function_requires(Sema* s, u32 node, Env env) {
    const Parser* p = s->p;
    u32 fn = env.of;
    if (node == 0 || fn == 0 || p->decls.data[fn].kind != DeclKind::Function || s->unevaluated > kMaxUnevaluated) return -1;
    if (env.inst == 0 && decl_is_dependent(s, fn)) return -1;
    // (Not in the function's own declaration, which the typer reads to begin.)
    const DeclSyntax* sx = syntax_or_null(s, fn);
    u32 tok = p->nodes.data[node].tok;
    if (sx == nullptr || (tok >= sx->spec_first && tok < sx->decl_end)) return -1;
    Typer t = {};
    if (env.inst != 0) {
        typer_begin_inst(s, &t, fn, env.inst);
    } else {
        typer_begin(s, &t, fn);
    }
    return body_requires(&t, node);
}

int requires_member_models(Sema* s, QualType concept_type, const TArg* args, u32 count) {
    const Parser* p = s->p;
    if (concept_type == 0 || is_unresolved(s, concept_type)) return -1;
    for (u32 i = 0; i < count; ++i) {
        if (args[i].kind != ArgKind::Type || args[i].type == 0 || is_unresolved(s, args[i].type)) return -1;
    }
    const Type c = canonical_type(s, concept_type);
    if (c.kind != TypeKind::Record) return -1;
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, c.a, c.d, &def, &env, &why)) return -1;
    const BaseSpec* bases = nullptr;
    u32 base_count = 0;
    if (!class_bases(s, def, env, &bases, &base_count, &why) || base_count != 0) return -1;
    // The one member template named Requires.
    u32 tmpl = 0;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& d = p->decls.data[child];
        if (d.name == 0 || d.name >= kNameSpecial || !str_eq(ident_text(s, d.name), str_lit("Requires"))) continue;
        if (d.kind == DeclKind::Function && (d.flags & kDeclTemplated)) continue;  // the template's own function
        if (d.kind != DeclKind::FunctionTemplate || tmpl != 0) return -1;
        tmpl = child;
    }
    if (tmpl == 0) return -1;
    u32 fn = p->decls.data[tmpl].target;
    if (fn == 0 || p->decls.data[fn].kind != DeclKind::Function) return -1;
    // As many arguments as the template has parameters, none of them a pack.
    u32 params[32];  // plain-data-ok: template_params fills `n`
    u32 n = template_params(s, tmpl, params, 32);
    // (A last parameter that is a pack, "template <typename T, typename...>", is given the
    // arguments after the others, or none: "TModels_V<CPostReplicatedReceiveFuncable, T, const
    // FPostReplicatedReceiveParameters>" gives it one.)
    TArg with_pack[33] = {};
    if (n >= 1 && count + 1 >= n && n <= 32 && p->decls.data[params[n - 1]].kind == DeclKind::TemplateTypeParam && (p->decls.data[params[n - 1]].flags & kDeclPack)) {
        for (u32 i = 0; i + 1 < n; ++i) with_pack[i] = args[i];
        u32 extra = count + 1 - n;
        with_pack[n - 1].kind = ArgKind::Pack;
        with_pack[n - 1].value = (u64{s->targs.count} << 32) | extra;
        for (u32 i = n - 1; i < count; ++i) s->targs.push(args[i]);
        args = with_pack;
        count = n;
        --n;  // (the pack is checked no further)
    } else if (n != count) {
        return -1;
    }
    for (u32 i = 0; i < n; ++i) {
        if (p->decls.data[params[i]].kind != DeclKind::TemplateTypeParam || (p->decls.data[params[i]].flags & kDeclPack)) return -1;
    }
    // The expressions: the operand of the "decltype" its return type is written with (or a
    // type written out, "-> typename T::PublicMetaData").
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr) return -1;
    for (u32 tok = sx->decl_first; tok + 1 < sx->decl_end; ++tok) {
        if (!tok_is(s, tok, Tok::Arrow) || kw_at(s, tok + 1) != Kw::decltype_) continue;
        const u32* kept = p->decltypes.find(tok + 1);
        if (kept == nullptr || *kept == 0) return -1;
        break;
    }
    u32 inst = function_template_inst(s, tmpl, env, args, count);
    if (inst == 0) return -1;
    // The placeholders: a parameter whose type cannot be formed is a failure of its own.
    int holds = 1;
    for (u32 child = p->decls.data[fn].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Param) continue;
        QualType type = expr_decl_type(s, child, inst);
        if (type == 0) return -1;
        if (!is_unresolved(s, type)) continue;
        if (unresolved_why(s, type) == Why::Substitution) return 0;
        holds = -1;
    }
    if (holds < 0) return -1;
    // The function's type with the arguments: its return type is that decltype, which is read
    // as any function template's trailing return type is. Not typed again here: an expression
    // is typed once for an instance, and what made it ill-formed is only seen that once.
    QualType type = expr_decl_type(s, fn, inst);
    if (type == 0) return -1;
    if (is_unresolved(s, type)) return unresolved_why(s, type) == Why::Substitution ? 0 : -1;
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function || ft.a == 0) return -1;
    if (is_unresolved(s, ft.a)) return unresolved_why(s, ft.a) == Why::Substitution ? 0 : -1;
    return 1;
}

static void put_text(Arena* out, Str text) {
    if (text.len != 0) std::memcpy(arena_push(out, text.len, 1), text.data, text.len);
}

Expr expr_of_declared(Sema* s, QualType type, bool is_object) { return of_declared(s, type, is_object); }
u32 expr_operator_name(Sema* s, u32 tok) { return operator_name_at(s, tok); }
Builtin expr_promoted(Sema* s, const Expr& e) { return promoted(s, e); }
bool expr_is_scoped_enum(Sema* s, const Type& c) { return is_scoped_enum(s, c); }

// The argument at `arg`, typed and added to `args`: one, or for "pattern..." one for each
// element of the packs the pattern names. False if one has no type or there are too many.
bool typed_arguments(Typer* t, u32 arg, Expr* args, u32* argc, u32 depth) {
    const Parser* p = t->s->p;
    if (p->nodes.data[arg].kind != NodeKind::Pack) {
        if (*argc == kMaxCallArgs) return false;
        args[*argc] = type_expr(t, arg, depth + 1);
        return args[(*argc)++].type != 0;
    }
    PackUse use = {};
    if (!body_pack_use(t, arg, &use)) return false;
    for (u32 i = 0; i < use.count; ++i) {
        if (*argc == kMaxCallArgs) return false;
        u32 before = body_pack_begin(t, use, i);
        args[*argc] = type_expr(t, p->nodes.data[arg].first, depth + 1);
        body_pack_end(t, use, before);
        if (args[(*argc)++].type == 0) return false;
    }
    return true;
}

// "T x = a" where a's class converts itself to T: the conversion function's result is the
// object, and no constructor is called. That shows as the copy or move constructor chosen
// through a conversion: `r` then becomes Overload::None.
OverloadResult through_conversion(Sema* s, QualType type, OverloadResult r) {
    if (r.kind != Overload::Chosen || r.worst != 3) return r;
    QualType self = canonical(s, type) & ~kQualMask;
    bool copies = r.implicit == kImplicitCopy || r.implicit == kImplicitMove;
    if (r.implicit == kImplicitNone) {
        QualType chosen = expr_decl_type(s, r.decl, r.inst);
        const Type ft = chosen != 0 ? canonical_type(s, chosen) : Type{};
        const Type first = ft.kind == TypeKind::Function && ft.c != 0 ? canonical_type(s, s->type_lists.data[ft.b]) : Type{};
        copies = (first.kind == TypeKind::LValueRef || first.kind == TypeKind::RValueRef) && (canonical(s, first.a) & ~kQualMask) == self;
    }
    if (!copies) return r;
    OverloadResult none = {};
    none.kind = Overload::None;
    return none;
}

// Whether the Construct node `node`, "T(a, b)", has a list in braces among several arguments
// or one argument that is a list given to a constructor in parentheses, "T({a, b})".
static bool construct_has_list(const Parser* p, u32 node) {
    const Node& n = p->nodes.data[node];
    u32 inner = n.first != 0 ? p->nodes.data[n.first].next : 0;
    if (inner == 0 || p->toks.data[n.tok].kind != Tok::LParen) return false;  // (not "T{a, b}")
    for (u32 arg = inner; arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::InitList) return true;
    }
    return false;
}

static bool static_member_functions(Typer* t, const Node& nn, u32* fns, QualType* pointers, u32* count, u32* inst_out);

// The constructor that initializes an object of class type `type` from what is written at Node
// `init`: nothing (0), "(a, b)", "{a, b}", or an expression after "=". `direct` for "T x(a)"
// and "T(a)", not for "T x = a". Overload::None where no constructor is called: an aggregate's
// braces, or a value of the class that the object simply is ("T x = f();").
// An argument that names functions several go by, a namespace's plain functions or "f<A>" of
// several function templates (through parentheses and "&"): each function, the instance it is
// in and the type of a pointer to it, with the name's node. False if it is not that.
static bool argument_function_set(Typer* t, u32 node, u32* named_out, u32* fns, u32* insts, QualType* pointers, u32* count) {
    Sema* s = t->s;
    const Parser* p = s->p;
    u32 named = node;
    while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
    bool address = named != 0 && p->nodes.data[named].kind == NodeKind::Unary && p->nodes.data[named].op == static_cast<u32>(Tok::Amp);
    if (address) named = p->nodes.data[named].first;
    while (named != 0 && p->nodes.data[named].kind == NodeKind::Paren) named = p->nodes.data[named].first;
    if (named == 0 || p->nodes.data[named].kind != NodeKind::Name) return false;
    *count = 0;
    u32 plain[8] = {};
    u32 plain_count = 0;
    QualType member_pointers[8] = {};
    u32 member = 0;
    u32 member_inst = 0;
    const Node& nn = p->nodes.data[named];
    if (function_overloads(s, p->nodes.data[named].ref, plain, &plain_count)) {
        for (u32 i = 0; i < plain_count && i < 4; ++i) {
            fns[i] = plain[i];
            insts[i] = 0;
        }
        if (plain_count > 4) return false;
        *count = plain_count;
    } else if (address && nn.extra != 0 && nn.extra != nn.tok && !tok_is(s, nn.tok + 1, Tok::Less) && resolve_name(t, nn, &member, &member_inst) &&
               using_base_function(s, &member, &member_inst) && member_overloads(s, member, member_inst, plain, member_pointers, &plain_count)) {
        // (Or "&C::f" of several members of C, "FFieldClass(..., &FField::Construct)".)
        if (plain_count > 4) return false;
        for (u32 i = 0; i < plain_count; ++i) {
            fns[i] = plain[i];
            insts[i] = member_inst;
            pointers[i] = member_pointers[i];
        }
        *count = plain_count;
        *named_out = named;
        return true;
    } else if (static_member_functions(t, nn, plain, member_pointers, &plain_count, &member_inst)) {
        // (Or "C::f" of static member functions of C, beside templates of that name:
        // protobuf's "{::_pbi::TcParser::MiniParse, {}}".)
        for (u32 i = 0; i < plain_count; ++i) {
            fns[i] = plain[i];
            insts[i] = member_inst;
            pointers[i] = member_pointers[i];
        }
        *count = plain_count;
        *named_out = named;
        return true;
    } else {
        u32 tmpl = 0;
        u32 tmpl_inst = 0;
        bool none = false;
        if (!resolve_name(t, p->nodes.data[named], &tmpl, &tmpl_inst) || !template_id_functions(t, p->nodes.data[named], tmpl, tmpl_inst, fns, insts, count, &none) || *count < 2) return false;
    }
    for (u32 i = 0; i < *count; ++i) {
        QualType fn_type = expr_decl_type(s, fns[i], insts[i]);
        if (fn_type == 0 || is_unresolved(s, fn_type)) return false;
        pointers[i] = type_pointer(s, canonical(s, fn_type) & ~kQualMask);
    }
    *named_out = named;
    return true;
}

// The static member functions "C::f" (qualified, no template arguments) stands for, beside
// function templates of that name, which a pointer to one of the plain functions passes over
// ([over.over]/4): each once, with the type of a pointer to it. False if the name is not that:
// one function and no template, or a member function that is not static.
static bool static_member_functions(Typer* t, const Node& nn, u32* fns, QualType* pointers, u32* count, u32* inst_out) {
    Sema* s = t->s;
    const Parser* p = s->p;
    *count = 0;
    if (nn.extra == 0 || nn.extra == nn.tok || tok_is(s, nn.tok + 1, Tok::Less)) return false;
    u32 found = 0;
    u32 inst = 0;
    if (!resolve_name(t, nn, &found, &inst) || found == 0 || p->decls.data[found].name == 0) return false;
    u32 scope = p->decls.data[found].scope;
    if (p->scopes.data[scope].kind != ScopeKind::Class) return false;
    const u32* latest = p->names.find((u64{scope} << 32) | p->decls.data[found].name);
    u32 steps = 0;
    bool templates = false;
    for (u32 x = latest != nullptr ? *latest : 0; x != 0; x = p->decls.data[x].prev_named) {
        const Decl& d = p->decls.data[x];
        if (d.scope != scope) continue;
        if (++steps > 64) return false;
        if (d.kind == DeclKind::FunctionTemplate) {
            templates = true;
            continue;
        }
        if (d.kind != DeclKind::Function || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend))) return false;
        const DeclSyntax* sx = syntax_or_null(s, member_declaration(s, x, inst));
        if (sx == nullptr || !(sx->extra & kSyntaxStatic)) return false;
        QualType type = decl_type(s, x, inst);
        if (type == 0 || is_unresolved(s, type)) return false;
        QualType pointer = type_pointer(s, canonical(s, type) & ~kQualMask);
        bool again = false;
        for (u32 i = 0; i < *count; ++i) again = again || pointers[i] == pointer;
        if (again) continue;
        if (*count == 4) return false;
        pointers[*count] = pointer;
        fns[(*count)++] = x;
    }
    *inst_out = inst;
    return *count != 0 && (templates || *count > 1);
}

// Whether the list in braces at `list` makes an array of type `array` (a known bound): no more
// initializers than it holds, each converting to the element type.
static bool list_makes_array(Typer* t, u32 list, const Type& array, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (array.kind != TypeKind::Array || array.b == 0 || (array.flags & kTypeIncomplete)) return false;
    QualType element = canonical(s, array.a);
    u32 count = 0;
    for (u32 item = p->nodes.data[list].first; item != 0; item = p->nodes.data[item].next) {
        NodeKind kind = p->nodes.data[item].kind;
        if (kind == NodeKind::InitList || kind == NodeKind::Pack || kind == NodeKind::Designator) return false;
        Expr one = type_expr(t, item, depth + 1);
        if (one.type == 0 || ++count > array.b || expr_converts(s, one, element) != 1) return false;
    }
    return true;
}

// Whether the Construct at `node`, "T(...)", makes an object of class `self` (or its type is
// not known, which is read as it).
static bool constructs_self(Typer* t, u32 node, QualType self, u32 depth) {
    Sema* s = t->s;
    Expr made = type_expr(t, node, depth + 1);
    return made.type == 0 || is_unresolved(s, made.type) || (canonical(s, made.type) & ~kQualMask) == self;
}

OverloadResult constructor_for(Typer* t, QualType type, u32 init, bool direct, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    OverloadResult unknown_result = {};
    unknown_result.kind = Overload::Unknown;
    unknown_result.why = kWhyArgument;
    OverloadResult none = {};
    none.kind = Overload::None;
    if (depth > 16) return unknown_result;
    Expr args[kMaxCallArgs] = {};
    u32 argc = 0;
    bool braces = false;
    bool copy_init = false;
    QualType self = canonical(s, type) & ~kQualMask;
    if (init != 0) {
        const Node n = p->nodes.data[init];
        u32 first_arg = 0;
        if (n.kind == NodeKind::ParenInit || n.kind == NodeKind::InitList || n.kind == NodeKind::MemInit) {
            // (A constructor's "m(a, b)": the arguments are the initializer's children.)
            braces = n.kind == NodeKind::InitList;
            first_arg = n.first;
        } else if (n.kind == NodeKind::Construct && !direct && construct_has_list(p, init) && constructs_self(t, init, self, depth)) {
            // "T(a, {b, c})": the arguments are the Construct's own children after the type,
            // a list among them; made as "T x(a, {b, c})" is. (Not "View v = Array({b});",
            // which makes an Array, converted.)
            first_arg = p->nodes.data[n.first].next;
        } else if (n.kind == NodeKind::Construct && !direct && n.first != 0 && p->nodes.data[n.first].next != 0 &&
                   p->nodes.data[p->nodes.data[n.first].next].next != 0 && constructs_self(t, init, self, depth)) {
            // "T(a, b)" as "T x(a, b)" is made, from the Construct's own children after the
            // type (where an overloaded function's address is picked by the constructor chosen,
            // "TAttribute<FText>(this, &S::GetTooltip)").
            first_arg = p->nodes.data[n.first].next;
        } else if (n.kind == NodeKind::Construct && !direct) {
            // "T x = T(a, b);": the object is what the inner expression makes.
            Expr made = type_expr(t, init, depth + 1);
            if (made.type == 0) return unknown_result;
            if ((canonical(s, made.type) & ~kQualMask) == self) {
                u32 type_node = n.first;
                u32 inner = type_node != 0 ? p->nodes.data[type_node].next : 0;
                if (inner != 0 && p->nodes.data[inner].kind == NodeKind::InitList && p->nodes.data[inner].next == 0) {
                    return constructor_for(t, type, inner, true, depth + 1);
                }
                // The arguments are the Construct's own children after the type.
                for (u32 arg = inner; arg != 0; arg = p->nodes.data[arg].next) {
                    if (!typed_arguments(t, arg, args, &argc, depth)) return unknown_result;
                }
                // "T(T(a))": the inner expression's value is the object.
                if (argc == 1 && args[0].category == kPrvalue && (canonical(s, args[0].type) & ~kQualMask) == self) {
                    return p->nodes.data[inner].kind == NodeKind::Construct ? constructor_for(t, type, inner, false, depth + 1) : none;
                }
                // "T(a)" with one argument is a conversion like "T x = a", explicit ones included.
                OverloadResult r = resolve_constructor(s, type, args, argc, false, false);
                return argc == 1 ? through_conversion(s, type, r) : r;
            }
            args[argc++] = made;
            copy_init = true;
        } else {
            Expr value = type_expr(t, init, depth + 1);
            if (value.type == 0) return unknown_result;
            // A value of the class itself: the object is that value, no constructor between.
            if (value.category == kPrvalue && (canonical(s, value.type) & ~kQualMask) == self) return none;
            if (t->returned == init && value.category == kLvalue) {
                // "return x;" where x is a variable or a parameter of the function, not a
                // reference and not static: it is about to end, and the object is made from
                // it as from something that is.
                u32 named = init;
                while (p->nodes.data[named].kind == NodeKind::Paren && p->nodes.data[named].first != 0) named = p->nodes.data[named].first;
                u32 var = p->nodes.data[named].kind == NodeKind::Name ? p->nodes.data[named].ref : 0;
                const Decl* vd = var != 0 ? &p->decls.data[var] : nullptr;
                if (vd != nullptr && (vd->kind == DeclKind::Var || vd->kind == DeclKind::Param) && (vd->flags & kDeclLocal)) {
                    QualType declared = expr_decl_type(s, var, t->body_inst != 0 ? t->env.inst : 0);
                    // (Its type deduced, "TUniquePtr PaintScope = MakeUnique<D>(...)": the one
                    // the name has.)
                    if (declared != 0 && is_unresolved(s, declared)) {
                        // (Or "auto x = ...", no reference: the type the name has.)
                        Tok op = Tok::None;
                        bool plain_auto = unresolved_why(s, declared) == Why::Auto && simple_declarator(s, var, &op) && op == Tok::None;
                        declared = plain_auto ? value.type : deduced_class_variable(t, var, depth + 1);
                    }
                    bool plain = declared != 0 && !is_unresolved(s, declared) && canonical_type(s, declared).kind == TypeKind::Record &&
                                 !(qt_quals(canonical(s, declared)) & kQualVolatile);
                    const DeclSyntax* vx = syntax_or_null(s, var);
                    for (u32 tok = vx != nullptr ? vx->spec_first : 0; vx != nullptr && tok < vx->spec_end && plain; ++tok) {
                        Tok kind = tok_at(s, tok).kind;
                        if (kind == Tok::Less || kind == Tok::LParen) break;
                        Kw k = kw_at(s, tok);
                        if (k == Kw::static_ || k == Kw::thread_local_ || k == Kw::extern_) plain = false;
                    }
                    if (plain) value.category = kXvalue;
                }
            }
            args[argc++] = value;
            copy_init = !direct;
            if (copy_init) {
                OverloadResult r = resolve_constructor(s, type, args, argc, true, false);
                if (r.kind == Overload::Unknown && converts_itself(s, type, args[0])) return none;
                return through_conversion(s, type, r);
            }
        }
        u32 list_nodes[kMaxCallArgs] = {};  // for each argument that is a list in braces, its node
        bool any_list = false;
        // (Arguments may name functions several go by, "Action(Head, (Register<FNode, void>),
        // (Unregister<FNode>))": the constructor chosen for pointers to them picks them, [over.over].)
        struct FunctionSet {
            u32 at;
            u32 name;
            u32 fns[4];
            u32 insts[4];
            QualType pointers[4];
            u32 count;
        };
        FunctionSet sets[3] = {};
        u32 set_total = 0;
        u32 written_count = 0;
        for (u32 arg = first_arg; arg != 0 && written_count <= kMaxCallArgs; arg = p->nodes.data[arg].next) ++written_count;
        if (braces && written_count > kMaxCallArgs && !t->in_template) {
            // "T{a, b, ...}" with more initializers than a constructor takes arguments: only the
            // constructor from a std::initializer_list can take them, as "T({a, b, ...})" would.
            Expr list = list_argument(t, init, depth);
            if (list.type == 0) return unknown_result;
            args[0] = list;
            OverloadResult r = resolve_constructor(s, type, args, 1, copy_init, false);
            if (r.kind != Overload::Chosen || r.implicit != kImplicitNone) return unknown_result;
            QualType chosen_type = decl_type(s, r.decl, r.inst);
            const Type ft = chosen_type != 0 && !is_unresolved(s, chosen_type) ? canonical_type(s, chosen_type) : Type{};
            // (Its parameters after the list have defaults, "vector(initializer_list<T>, const
            // Alloc& = Alloc())": the one argument chose it.)
            if (ft.kind != TypeKind::Function || ft.c == 0) return unknown_result;
            QualType param = canonical(s, s->type_lists.data[ft.b]);
            Type pc = type_of(s, param);
            if (pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef) pc = type_of(s, canonical(s, pc.a));
            const Inst* in = pc.kind == TypeKind::Record && pc.d != 0 ? &s->insts.data[pc.d] : nullptr;
            u32 tmpl = in != nullptr ? in->tmpl : 0;
            Str name = tmpl != 0 && p->decls.data[tmpl].name != 0 && p->decls.data[tmpl].name < kNameSpecial ? ident_text(s, p->decls.data[tmpl].name) : Str{};
            if (name.len != 16 || std::memcmp(name.data, "initializer_list", 16) != 0 || in->arg_count != 1) return unknown_result;
            const TArg element = s->targs.data[in->first_arg];
            if (element.kind != ArgKind::Type || element.type == 0 || is_unresolved(s, element.type)) return unknown_result;
            for (u32 item = first_arg; item != 0; item = p->nodes.data[item].next) {
                NodeKind kind = p->nodes.data[item].kind;
                if (kind == NodeKind::Pack || kind == NodeKind::Designator) return unknown_result;
                if (kind == NodeKind::InitList) {
                    // (An element in braces of its own, "{Key, {A, B}}": made by a constructor of
                    // the element's class, chosen or member by member.)
                    if (canonical_type(s, element.type).kind != TypeKind::Record) return unknown_result;
                    OverloadResult how = constructor_for(t, canonical(s, element.type) & ~kQualMask, item, false, depth + 1);
                    if (how.kind != Overload::Chosen && how.kind != Overload::None) return unknown_result;
                    continue;
                }
                Expr one = type_expr(t, item, depth + 1);
                if (one.type == 0 || expr_converts(s, one, element.type) != 1) return unknown_result;
            }
            r.list_element = element.type;
            return r;
        }
        for (u32 arg = first_arg; arg != 0; arg = p->nodes.data[arg].next) {
            NodeKind kind = p->nodes.data[arg].kind;
            if (kind == NodeKind::Designator) return none;
            if (kind == NodeKind::InitList) {
                // "T(a, {b, c})": the list has no type; the constructor chosen says what it makes.
                // (Inside braces, "T{{a}}", the copy and the move are not made from the inner list
                // by a constructor ([over.best.ics]): that is not followed, and they are chosen
                // only where nothing better is.)
                if (t->in_template || argc >= kMaxCallArgs) return unknown_result;
                Expr list = list_argument(t, arg, depth);
                if (list.type == 0) return unknown_result;
                list_nodes[argc] = arg;
                args[argc++] = list;
                any_list = true;
                continue;
            }
            if (kind != NodeKind::Pack && set_total < 3 && argc < kMaxCallArgs && type_expr(t, arg, depth + 1).type == 0) {
                FunctionSet& set = sets[set_total];
                if (argument_function_set(t, arg, &set.name, set.fns, set.insts, set.pointers, &set.count)) {
                    set.at = argc;
                    ++set_total;
                    args[argc++] = prvalue(set.pointers[0]);
                    continue;
                }
            }
            if (!typed_arguments(t, arg, args, &argc, depth)) return unknown_result;
        }
        if (set_total != 0) {
            // Each choice of one function from each in turn, as pointers to them: the one whose
            // pointers are exactly what the constructor chosen for them takes.
            u32 combos = 1;
            for (u32 k = 0; k < set_total; ++k) combos *= sets[k].count;
            OverloadResult picked_result = {};
            u32 fits = 0;
            u32 picked = 0;
            for (u32 combo = 0; combo < combos; ++combo) {
                u32 rest = combo;
                for (u32 k = 0; k < set_total; ++k) {
                    args[sets[k].at] = prvalue(sets[k].pointers[rest % sets[k].count]);
                    rest /= sets[k].count;
                }
                OverloadResult tried = resolve_constructor(s, type, args, argc, copy_init, braces);
                // (Nothing taking these pointers: another choice.)
                if (tried.kind == Overload::Unknown && tried.why == kWhyNoCandidate) continue;
                if (tried.kind == Overload::Unknown) return tried;
                if (tried.kind != Overload::Chosen || tried.implicit != kImplicitNone) continue;
                QualType chosen_type = decl_type(s, tried.decl, tried.inst);
                const Type ct = chosen_type != 0 && !is_unresolved(s, chosen_type) ? canonical_type(s, chosen_type) : Type{};
                bool exact = ct.kind == TypeKind::Function;
                for (u32 k = 0; k < set_total && exact; ++k) {
                    exact = sets[k].at < ct.c && (canonical(s, s->type_lists.data[ct.b + sets[k].at]) & ~kQualMask) == canonical(s, args[sets[k].at].type);
                }
                if (!exact) continue;
                ++fits;
                picked = combo;
                picked_result = tried;
            }
            if (fits != 1) return unknown_result;
            for (u32 k = 0; k < set_total; ++k) {
                u32 i = picked % sets[k].count;
                picked /= sets[k].count;
                note_callee(s, node_key(t, sets[k].name), sets[k].fns[i], sets[k].insts[i]);
                judge_chosen(t, sets[k].fns[i]);
                args[sets[k].at] = prvalue(sets[k].pointers[i]);
            }
            // (With lists among the arguments, "{MiniParse, {}}": each must make its parameter,
            // as below, the functions now chosen.)
            if (!any_list) return picked_result;
        }
        if (any_list && (braces || (!copy_init && argc >= 2)) && plain_aggregate(s, self)) {
            // "T{a, b, {c, d}}" for an aggregate: each initializer makes the member in its place,
            // as in parentheses, "T(a, {}, b)" (C++20, [dcl.init]/17.6.2.2),
            // a list an object of that member's class by a constructor that is chosen or member by
            // member. (Braces left out around a member that is an aggregate or an array, or a list
            // for a member that is not a class: not followed.)
            const Type c = canonical_type(s, self);
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, c.a, c.d, &why);
            if (layout == nullptr || (layout->flags & kLayoutUnion) || argc > layout->field_count) return unknown_result;
            for (u32 i = 0; i < argc; ++i) {
                QualType member = decl_type(s, s->field_decls.data[layout->first_field + i], layout->inst);
                if (member == 0 || is_unresolved(s, member)) return unknown_result;
                const Type mc = canonical_type(s, member);
                if (args[i].is_list && mc.kind == TypeKind::Array) {
                    // (A member array from a list of its elements, "std::array<int, 2>{{a, b}}".)
                    if (!list_makes_array(t, list_nodes[i], mc, depth)) return unknown_result;
                    continue;
                }
                if (args[i].is_list) {
                    if (mc.kind != TypeKind::Record) return unknown_result;
                    OverloadResult how = constructor_for(t, canonical(s, member) & ~kQualMask, list_nodes[i], false, depth + 1);
                    if (how.kind != Overload::Chosen && how.kind != Overload::None) return unknown_result;
                    continue;
                }
                if (mc.kind == TypeKind::Array || (mc.kind == TypeKind::Record && plain_aggregate(s, member) &&
                                                   (canonical(s, args[i].type) & ~kQualMask) != (canonical(s, member) & ~kQualMask))) {
                    return unknown_result;
                }
                if (expr_converts(s, args[i], member) != 1) return unknown_result;
            }
            OverloadResult made = {};
            made.kind = Overload::Chosen;
            made.why = kWhyNone;
            made.implicit = kImplicitAggregate;
            made.worst = 1;
            return made;
        }
        if (any_list) {
            OverloadResult r = resolve_constructor(s, type, args, argc, copy_init, braces);
            if (r.kind != Overload::Chosen) return r.kind == Overload::None ? unknown_result : r;
            // Each list must make the parameter it is given to: an object of that class, by a
            // constructor that is chosen or member by member.
            QualType chosen_type = r.implicit == kImplicitNone ? decl_type(s, r.decl, r.inst) : 0;
            const Type ft = chosen_type != 0 && !is_unresolved(s, chosen_type) ? canonical_type(s, chosen_type) : Type{};
            if (ft.kind == TypeKind::Function && r.list_element != 0 && braces) {
                // "T{{a, b}, c}" by the constructor from a std::initializer_list<E>: each list
                // among the elements must make an E.
                QualType element = canonical(s, r.list_element) & ~kQualMask;
                for (u32 i = 0; i < argc; ++i) {
                    if (!args[i].is_list) continue;
                    if (canonical_type(s, element).kind != TypeKind::Record) {
                        // (An element that is no class, "{{0, 1, 4}}" of a vector of numbers: made
                        // from braces holding no more than one of it, or the list is its own.)
                        u32 first_item = p->nodes.data[list_nodes[i]].first;
                        if (first_item == 0) continue;
                        if (p->nodes.data[first_item].next == 0) {
                            NodeKind kind = p->nodes.data[first_item].kind;
                            if (kind == NodeKind::InitList || kind == NodeKind::Pack || kind == NodeKind::Designator) return unknown_result;
                            Expr one = type_expr(t, first_item, depth + 1);
                            if (one.type == 0 || expr_converts(s, one, element) != 1) return unknown_result;
                            continue;
                        }
                    } else {
                        OverloadResult how = constructor_for(t, element, list_nodes[i], false, depth + 1);
                        if (how.kind == Overload::Chosen || how.kind == Overload::None) continue;
                    }
                    // ("T{{{a, b}, {c}}}" of vectors of vectors: the one inner list makes no E,
                    // so the constructor is given that list itself, and each of its elements
                    // makes an E, [over.match.list].)
                    if (argc != 1) return unknown_result;
                    u32 items = 0;
                    for (u32 item = p->nodes.data[list_nodes[0]].first; item != 0; item = p->nodes.data[item].next, ++items) {
                        NodeKind kind = p->nodes.data[item].kind;
                        if (kind == NodeKind::Pack || kind == NodeKind::Designator) return unknown_result;
                        if (kind == NodeKind::InitList) {
                            if (canonical_type(s, element).kind != TypeKind::Record) return unknown_result;
                            OverloadResult one = constructor_for(t, element, item, false, depth + 1);
                            if (one.kind != Overload::Chosen && one.kind != Overload::None) return unknown_result;
                            continue;
                        }
                        Expr one = type_expr(t, item, depth + 1);
                        if (one.type == 0 || expr_converts(s, one, element) != 1) return unknown_result;
                    }
                    if (items == 0) return unknown_result;
                    r.list_inner = true;
                }
                return r;
            }
            if (argc == 1 && (r.implicit == kImplicitCopy || r.implicit == kImplicitMove)) {
                // "T({x})" by the copy or the move the class is given without declaring it: the
                // list must make a T ("FAssetCategoryPath({EAssetCategoryPaths::Basic})").
                OverloadResult how = constructor_for(t, self, list_nodes[0], false, depth + 1);
                return how.kind == Overload::Chosen || how.kind == Overload::None ? r : unknown_result;
            }
            if (ft.kind != TypeKind::Function || r.list_element != 0) return unknown_result;
            for (u32 i = 0; i < argc; ++i) {
                if (!args[i].is_list) continue;
                QualType param = i < ft.c ? canonical(s, s->type_lists.data[ft.b + i]) : 0;
                Type pc = param != 0 ? type_of(s, param) : Type{};
                if (pc.kind == TypeKind::LValueRef || pc.kind == TypeKind::RValueRef) {
                    param = canonical(s, pc.a);
                    pc = type_of(s, param);
                }
                if (pc.kind == TypeKind::Record && pc.d != 0) {
                    // "T({a, b})" by the constructor that takes a std::initializer_list: as "T{a, b}"
                    // makes it, if every element is something an element is made from. (Or one
                    // of several arguments, "T{N, F, {{V, C}, {U, D}}}": the list it is given.)
                    const Inst& in = s->insts.data[pc.d];
                    u32 tmpl = in.tmpl;
                    Str name = tmpl != 0 && p->decls.data[tmpl].name != 0 && p->decls.data[tmpl].name < kNameSpecial ? ident_text(s, p->decls.data[tmpl].name) : Str{};
                    if (name.len == 16 && std::memcmp(name.data, "initializer_list", 16) == 0) {
                        const TArg element = in.arg_count == 1 ? s->targs.data[in.first_arg] : TArg{};
                        if (element.kind != ArgKind::Type || element.type == 0 || is_unresolved(s, element.type)) return unknown_result;
                        for (u32 item = p->nodes.data[list_nodes[i]].first; item != 0; item = p->nodes.data[item].next) {
                            if (p->nodes.data[item].kind == NodeKind::Pack) {
                                // ("{ C::StaticStruct()... }": each element of the pack.)
                                PackUse use = {};
                                if (!body_pack_use(t, item, &use)) return unknown_result;
                                for (u32 k = 0; k < use.count; ++k) {
                                    u32 before = body_pack_begin(t, use, k);
                                    Expr one = type_expr(t, p->nodes.data[item].first, depth + 1);
                                    body_pack_end(t, use, before);
                                    if (one.type == 0 || expr_converts(s, one, element.type) != 1) return unknown_result;
                                }
                                continue;
                            }
                            if (p->nodes.data[item].kind == NodeKind::InitList && canonical_type(s, element.type).kind == TypeKind::Record) {
                                // ("TMap m{{K, {A, B}}, ...}": an element in braces of its own.)
                                OverloadResult how = constructor_for(t, canonical(s, element.type) & ~kQualMask, item, false, depth + 1);
                                if (how.kind != Overload::Chosen && how.kind != Overload::None) return unknown_result;
                                continue;
                            }
                            Expr one = p->nodes.data[item].kind == NodeKind::InitList ? Expr{} : type_expr(t, item, depth + 1);
                            if (one.type == 0 || expr_converts(s, one, element.type) != 1) return unknown_result;
                        }
                        if (argc != 1) continue;
                        r.list_element = element.type;
                        // ("T{{a, b}}" so: the inner list is the constructor's list.)
                        r.list_inner = braces;
                        return r;
                    }
                }
                if (pc.kind != TypeKind::Record && pc.kind != TypeKind::Array && pc.kind != TypeKind::None) {
                    // "Q(1, {E::A})" for a parameter that is not a class: an empty list, or one
                    // that holds one value converting to it ([dcl.init.list] 3.9).
                    u32 item = p->nodes.data[list_nodes[i]].first;
                    if (item == 0) continue;
                    if (p->nodes.data[item].next != 0 || p->nodes.data[item].kind == NodeKind::InitList || p->nodes.data[item].kind == NodeKind::Pack ||
                        p->nodes.data[item].kind == NodeKind::Designator) {
                        return unknown_result;
                    }
                    Expr one = type_expr(t, item, depth + 1);
                    if (one.type == 0 || expr_converts(s, one, param) != 1) return unknown_result;
                    continue;
                }
                if (pc.kind == TypeKind::Array) {
                    // ("FAsciiSet({'/', '['})" for "const C (&)[N]": the array from the list.)
                    if (!list_makes_array(t, list_nodes[i], pc, depth)) return unknown_result;
                    continue;
                }
                OverloadResult how = pc.kind == TypeKind::Record ? constructor_for(t, param & ~kQualMask, list_nodes[i], false, depth + 1) : OverloadResult{};
                if (pc.kind != TypeKind::Record || (how.kind != Overload::Chosen && how.kind != Overload::None)) return unknown_result;
            }
            return r;
        }
        // "T x(f())" and "T x{f()}" with a value of the class: the object is that value.
        if ((n.kind == NodeKind::ParenInit || n.kind == NodeKind::InitList || n.kind == NodeKind::MemInit) && argc == 1 && args[0].category == kPrvalue &&
            (canonical(s, args[0].type) & ~kQualMask) == self) {
            // "T x(T(a))": what makes that value makes the object. (With braces clang's tree
            // keeps the list, and no constructor shows.)
            if (n.kind != NodeKind::InitList && p->nodes.data[first_arg].kind == NodeKind::Construct) {
                return constructor_for(t, type, first_arg, false, depth + 1);
            }
            return none;
        }
    }
    return resolve_constructor(s, type, args, argc, copy_init, braces);
}

// Writes "(" and the parameter types of a chosen constructor, ";" between them, ")".
static void put_constructor(Sema* s, QualType cls, const OverloadResult& r, Arena* out) {
    put_text(out, str_lit("("));
    QualType self = canonical(s, cls) & ~kQualMask;
    if (r.implicit == kImplicitCopy) {
        sema_print_type(s, type_reference(s, self | kQualConst, false), out);
    } else if (r.implicit == kImplicitMove) {
        sema_print_type(s, type_reference(s, self, true), out);
    } else if (r.implicit == kImplicitNone) {
        QualType type = expr_decl_type(s, r.decl, r.inst);
        const Type ft = type != 0 ? type_of(s, type_of(s, type).canonical) : Type{};
        for (u32 i = 0; ft.kind == TypeKind::Function && i < ft.c; ++i) {
            if (i != 0) put_text(out, str_lit(";"));
            sema_print_type(s, canonical(s, s->type_lists.data[ft.b + i]), out);
        }
        if (ft.kind == TypeKind::Function && (ft.flags & kTypeVariadic)) put_text(out, ft.c != 0 ? str_lit(";...") : str_lit("..."));
    }
    put_text(out, str_lit(")"));
}

// What sema_print_expression_types writes after "DeclStmt": "@" and, for each variable the
// statement declares, "|" between them: the parameter types of the constructor that initializes
// it, "(const~T~&)"; "-" if none does (not a class, a reference, an aggregate's braces, a value
// that is the object); "?" if it is not known; "*" in a template that has no arguments.
static Str annotate_declarations(Sema* s, Typer* t, u32 node, Arena* scratch) {
    const Parser* p = s->p;
    const Node n = p->nodes.data[node];
    u64 start = scratch->pos;
    put_text(scratch, str_lit("@"));
    bool first = true;
    for (u32 decl = n.ref; decl < n.extra; ++decl) {
        const Decl d = p->decls.data[decl];
        if (d.kind != DeclKind::Var || d.parent != n.last) continue;
        if (!first) put_text(scratch, str_lit("|"));
        first = false;
        if (t->in_template) {
            put_text(scratch, str_lit("*"));
            continue;
        }
        if (t->lambda_count != 0 && is_init_capture(s, decl)) {
            put_text(scratch, str_lit("?"));
            continue;
        }
        u32 inst = t->body_inst != 0 ? t->env.inst : 0;
        QualType declared = expr_decl_type(s, decl, inst);
        bool is_auto = declared != 0 && is_unresolved(s, declared) && unresolved_why(s, declared) == Why::Auto;
        QualType type = declared;
        if (is_auto) {
            Tok op = Tok::None;
            // "auto& x" and "auto&& x" are references, "auto* x" a pointer: no constructor.
            if (simple_declarator(s, decl, &op) && op != Tok::None) {
                put_text(scratch, str_lit("-"));
                continue;
            }
            type = decl_expr(t, decl, inst, 0).type;
        }
        if (type == 0 || is_unresolved(s, type)) {
            put_text(scratch, str_lit("?type"));
            continue;
        }
        Type c = canonical_type(s, type);
        if ((c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) && d.init != 0 && canonical_type(s, c.a).kind == TypeKind::Record) {
            // A reference to a class: bound to the object written, or, if that is not of the
            // class or of one derived from it, to a temporary a constructor makes of it.
            Expr value = type_expr(t, d.init, 0);
            const Type vc = value.type != 0 ? canonical_type(s, value.type) : Type{};
            const Type rc = canonical_type(s, c.a);
            bool is_base = false;
            Why why = Why::None;
            if (value.type == 0 || p->nodes.data[d.init].kind == NodeKind::InitList || p->nodes.data[d.init].kind == NodeKind::ParenInit) {
                put_text(scratch, str_lit("?"));
            } else if (vc.kind == TypeKind::Record && !is_base_of(s, Entity{rc.a, rc.d}, Entity{vc.a, vc.d}, &is_base, &why, 0)) {
                put_text(scratch, str_lit("?"));
            } else if (vc.kind == TypeKind::Record && is_base) {
                put_text(scratch, str_lit("-"));
            } else {
                OverloadResult r = constructor_for(t, canonical(s, c.a), d.init, false, 0);
                if (r.kind == Overload::None || (r.kind == Overload::Chosen && r.implicit == kImplicitAggregate)) {
                    put_text(scratch, str_lit("-"));
                } else if (r.kind == Overload::Chosen) {
                    u64 at = scratch->pos;
                    put_constructor(s, canonical(s, c.a), r, scratch);
                    char* text = reinterpret_cast<char*>(scratch->base);
                    for (u64 i = at; i < scratch->pos; ++i) {
                        if (text[i] == ' ') text[i] = '~';
                    }
                } else {
                    put_text(scratch, str_lit("?"));
                }
            }
            continue;
        }
        bool is_array = c.kind == TypeKind::Array;
        while (c.kind == TypeKind::Array) {
            type = c.a;
            c = canonical_type(s, type);
        }
        if (c.kind != TypeKind::Record) {
            if (!is_array) report_invalid_initialization(s, t, decl, type);
            put_text(scratch, str_lit("-"));
            continue;
        }
        if (is_array && d.init != 0) {
            put_text(scratch, str_lit("-"));  // the elements are initialized one by one
            continue;
        }
        bool direct = d.init != 0 && (p->nodes.data[d.init].kind == NodeKind::ParenInit || p->nodes.data[d.init].kind == NodeKind::InitList);
        OverloadResult r = constructor_for(t, type, d.init, direct, 0);
        // A class made by "=" from a value that no constructor or conversion function of it or
        // of the value's class takes: an error, where every candidate was looked at.
        if (r.kind != Overload::Chosen && r.why == kWhyNoCandidate && !direct && d.init != 0 && !p->lang_c && !t->in_template && !t->judging && t->body_inst == 0 &&
            s->unevaluated == 0 && p->nodes.data[d.init].kind != NodeKind::InitList) {
            Expr value = type_expr(t, d.init, 0);
            const Type vc = value.type != 0 && !is_unresolved(s, value.type) ? canonical_type(s, value.type) : Type{};
            if ((vc.kind == TypeKind::Builtin || vc.kind == TypeKind::Pointer || vc.kind == TypeKind::Record) && !value.is_list &&
                expr_converts(s, value, canonical(s, type) & ~kQualMask) == 0) {
                sema_report(s, p->nodes.data[d.init].tok, DiagSeverity::Error, DiagCode::InvalidConversion);
            }
        }
        if (d.init != 0 && p->nodes.data[d.init].kind == NodeKind::ParenInit) {
            report_no_constructor(s, t, d.tok, r);
            report_deleted_constructor(s, t, d.tok, r);
        }
        if (r.kind == Overload::None || (r.kind == Overload::Chosen && r.implicit == kImplicitAggregate)) {
            put_text(scratch, str_lit("-"));
        } else if (r.kind == Overload::Chosen) {
            if (r.implicit == kImplicitNone) want_body(s, r.decl, r.inst);
            u64 at = scratch->pos;
            put_constructor(s, type, r, scratch);
            char* text = reinterpret_cast<char*>(scratch->base);
            for (u64 i = at; i < scratch->pos; ++i) {
                if (text[i] == ' ') text[i] = '~';
            }
        } else {
            put_text(scratch, str_lit("?"));
            put_text(scratch, str_from_cstr(overload_why_name(r.why)));
        }
    }
    return Str{reinterpret_cast<const char*>(scratch->base) + start, scratch->pos - start};
}

// What sema_print_expression_types writes where an object of class type is made by an
// expression, "T(a, b)" or "new T(a, b)": " Make@" and the chosen constructor's parameter types
// as after DeclStmt, or " Make@?" if it is not known. Nothing if no constructor is called, or
// the type is not a class.
static Str annotate_construction(Sema* s, Typer* t, u32 node, Arena* scratch) {
    const Parser* p = s->p;
    const Node n = p->nodes.data[node];
    Expr made = type_expr(t, node, 0);
    if (made.type == 0) return Str{};
    QualType type = canonical(s, made.type);
    OverloadResult r = {};
    r.kind = Overload::Unknown;
    if (n.kind == NodeKind::New) {
        // The pointee, with what follows the type: "(a, b)", "{a, b}" or nothing.
        Type pc = canonical_type(s, type);
        if (pc.kind != TypeKind::Pointer) return Str{};
        type = canonical(s, pc.a);
        if (canonical_type(s, type).kind != TypeKind::Record) return Str{};
        u32 init = 0;
        for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
            NodeKind kind = p->nodes.data[child].kind;
            if (kind == NodeKind::ParenInit || kind == NodeKind::InitList) init = child;
        }
        r = constructor_for(t, type, init, true, 0);
    } else {
        if (canonical_type(s, type).kind != TypeKind::Record) return Str{};
        // "T(T(a))" makes nothing itself: the inner expression's value is the object.
        u32 only = n.first != 0 ? p->nodes.data[n.first].next : 0;
        if (only != 0 && p->nodes.data[only].next == 0 && p->nodes.data[only].kind != NodeKind::InitList) {
            Expr inner = type_expr(t, only, 0);
            if (inner.type != 0 && inner.category == kPrvalue && (canonical(s, inner.type) & ~kQualMask) == (type & ~kQualMask)) return Str{};
        }
        r = constructor_for(t, type, node, false, 0);
    }
    if (r.kind == Overload::None) return Str{};
    report_no_constructor(s, t, n.tok, r);
    if (r.kind != Overload::Chosen) {
        const char* why = overload_why_name(r.why);
        u64 length = std::strlen(why);
        char* text = static_cast<char*>(arena_push(scratch, 7 + length, 1));
        std::memcpy(text, " Make@?", 7);
        std::memcpy(text + 7, why, length);
        return Str{text, 7 + length};
    }
    if (r.implicit == kImplicitNone) want_body(s, r.decl, r.inst);
    u64 start = scratch->pos;
    put_text(scratch, str_lit(" Make@"));
    u64 at = scratch->pos;
    put_constructor(s, type, r, scratch);
    char* text = reinterpret_cast<char*>(scratch->base);
    for (u64 i = at; i < scratch->pos; ++i) {
        if (text[i] == ' ') text[i] = '~';
    }
    return Str{text + start, scratch->pos - start};
}

// (" Call@*" for a call of one of the compiler's built-in functions, which is not compared.)
// What sema_print_expression_types writes for a call: " Call@(" and, for each argument, the type
// the chosen function's parameter gives it (what the parameter is, or refers to), then ")";
// " Call@?" if the function is not known.
static Str annotate_call(Sema* s, Typer* t, u32 node, Arena* scratch) {
    const Parser* p = s->p;
    type_expr(t, node, 0);
    const u64* chosen = s->callees.find(node_key(t, node));
    if (chosen == nullptr) {
        // Never brought to overload resolution: the callee has no type, or an argument has none.
        const Node callee = p->nodes.data[p->nodes.data[node].first];
        bool argument = false;
        for (u32 arg = callee.next; arg != 0; arg = p->nodes.data[arg].next) {
            if (type_expr(t, arg, 0).type == 0) argument = true;
        }
        if (argument) return str_lit(" Call@?argument");
        Node target = callee;
        while (target.kind == NodeKind::Paren && target.first != 0) target = p->nodes.data[target.first];
        if (target.kind == NodeKind::Member) {
            // Is it the object that has no type, or the member that was not found in it?
            bool object = target.first != 0 && type_expr(t, target.first, 0).type != 0;
            return object ? str_lit(" Call@?member") : str_lit(" Call@?object");
        }
        if (target.kind != NodeKind::Name) return str_lit(" Call@?expression");
        if (target.ref == 0) return str_lit(" Call@?name-not-found");
        switch (p->decls.data[target.ref].kind) {
            case DeclKind::Function: return str_lit(" Call@?function");
            case DeclKind::FunctionTemplate: return str_lit(" Call@?function-template");
            case DeclKind::Var: case DeclKind::Param: case DeclKind::Field: return str_lit(" Call@?variable");
            default: return str_lit(" Call@?name");
        }
    }
    if ((*chosen >> 32) == 0xFFFFFFFEu) return str_lit(" Call@*");
    if ((*chosen >> 32) == 0xFFFFFFFBu || (*chosen >> 32) == 0xFFFFFFFAu) {
        // "Base::operator=(x)" of the copy assignment the class is given: it takes a const
        // reference to the class (the move assignment, a reference to the class).
        u64 from = scratch->pos;
        std::memcpy(arena_push(scratch, 7, 1), " Call@(", 7);
        u64 at = scratch->pos;
        sema_print_type(s, QualType{static_cast<u32>(*chosen) << 3} | ((*chosen >> 32) == 0xFFFFFFFBu ? u32{kQualConst} : 0u), scratch);
        *static_cast<char*>(arena_push(scratch, 1, 1)) = ')';
        char* text = reinterpret_cast<char*>(scratch->base);
        for (u64 i = at; i < scratch->pos; ++i) {
            if (text[i] == ' ') text[i] = '~';
        }
        return Str{text + from, scratch->pos - from};
    }
    if ((*chosen >> 32) == 0xFFFFFFFDu) {
        // A lambda's object called: its parameters' types.
        const Type closure = s->types.data[static_cast<u32>(*chosen)];
        const Node lambda = p->nodes.data[closure.a];
        u64 from = scratch->pos;
        std::memcpy(arena_push(scratch, 7, 1), " Call@(", 7);
        u64 at = scratch->pos;
        u32 index = 0;
        // (As many as the call gives: those it leaves to their defaults are not written, as in
        // clang's.)
        u32 given = 0;
        for (u32 arg = p->nodes.data[p->nodes.data[node].first].next; arg != 0; arg = p->nodes.data[arg].next) ++given;
        u32 shown = lambda_pack_param(s, closure.a) != 0 || given > lambda.op ? u32{lambda.op} : given;
        for (u32 param = lambda.ref; param != 0 && index < shown; param = p->decls.data[param].next, ++index) {
            if (index != 0) *static_cast<char*>(arena_push(scratch, 1, 1)) = ';';
            QualType type = expr_decl_type(s, param, closure.d);
            if (type == 0 || is_unresolved(s, type)) return str_lit(" Call@?closure");
            type = canonical(s, type);
            const Type pt = type_of(s, type);
            if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) {
                type = canonical(s, pt.a);
            } else {
                type &= ~kQualMask;
            }
            sema_print_type(s, type, scratch);
        }
        *static_cast<char*>(arena_push(scratch, 1, 1)) = ')';
        char* text = reinterpret_cast<char*>(scratch->base);
        for (u64 i = at; i < scratch->pos; ++i) {
            if (text[i] == ' ') text[i] = '~';
        }
        return Str{text + from, scratch->pos - from};
    }
    if ((*chosen >> 32) == 0xFFFFFFFFu) {
        const char* why = overload_why_name(static_cast<u8>(*chosen));
        u64 length = std::strlen(why);
        char* text = static_cast<char*>(arena_push(scratch, 7 + length, 1));
        std::memcpy(text, " Call@?", 7);
        std::memcpy(text + 7, why, length);
        return Str{text, 7 + length};
    }
    u32 fn = static_cast<u32>(*chosen);
    u32 inst = static_cast<u32>(*chosen >> 32);
    // Called through a pointer to function: the low word is the function type.
    QualType type = inst == 0xFFFFFFFCu ? QualType{fn << 3} : expr_decl_type(s, fn, inst);
    if (type == 0 || is_unresolved(s, type)) return str_lit(" Call@?");
    const Type ft = canonical_type(s, type);
    u32 argc = 0;
    for (u32 arg = p->nodes.data[p->nodes.data[node].first].next; arg != 0; arg = p->nodes.data[arg].next) ++argc;
    u64 start = scratch->pos;
    std::memcpy(arena_push(scratch, 7, 1), " Call@(", 7);
    u64 types_at = scratch->pos;
    for (u32 i = 0; i < argc && i < ft.c; ++i) {
        if (i != 0) *static_cast<char*>(arena_push(scratch, 1, 1)) = ';';
        QualType param = canonical(s, s->type_lists.data[ft.b + i]);
        const Type pt = type_of(s, param);
        if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) {
            param = canonical(s, pt.a);
        } else {
            param &= ~kQualMask;
        }
        sema_print_type(s, param, scratch);
    }
    // The arguments an ellipsis takes have no parameter.
    if (argc > ft.c) std::memcpy(arena_push(scratch, 4, 1), ft.c != 0 ? ";..." : "...", ft.c != 0 ? 4 : 3);
    *static_cast<char*>(arena_push(scratch, 1, 1)) = ')';
    char* text = reinterpret_cast<char*>(scratch->base);
    for (u64 i = types_at; i < scratch->pos; ++i) {
        if (text[i] == ' ') text[i] = '~';
    }
    return Str{text + start, scratch->pos - start};
}

// After the type of an operator expression that calls an operator function: "$" and the
// function's parameter types as a call's are written, "(a;b)"; "$?" and why if which function
// is not decided. Nothing for a built-in operator.
static void put_operator(Sema* s, Typer* t, u32 node, Arena* out) {
    NodeKind kind = s->p->nodes.data[node].kind;
    if (kind != NodeKind::Unary && kind != NodeKind::Postfix && kind != NodeKind::Binary && kind != NodeKind::Assign) return;
    const u64* chosen = s->callees.find(node_key(t, node));
    if (chosen == nullptr) return;
    if ((*chosen >> 32) == 0xFFFFFFFFu) {
        put_text(out, str_lit("$?"));
        put_text(out, str_from_cstr(overload_why_name(static_cast<u8>(*chosen))));
        return;
    }
    if ((*chosen >> 32) == 0xFFFFFFFBu || (*chosen >> 32) == 0xFFFFFFFAu) {
        // The assignment operator a class is given: the one that copies takes a const
        // reference to the class, the one that moves an rvalue reference.
        put_text(out, str_lit("$("));
        sema_print_type(s, QualType{static_cast<u32>(*chosen) << 3} | ((*chosen >> 32) == 0xFFFFFFFBu ? u32{kQualConst} : 0u), out);
        put_text(out, str_lit(")"));
        return;
    }
    QualType type = expr_decl_type(s, static_cast<u32>(*chosen), static_cast<u32>(*chosen >> 32));
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function) {
        put_text(out, str_lit("$?type"));
        return;
    }
    put_text(out, str_lit("$("));
    for (u32 i = 0; i < ft.c; ++i) {
        if (i != 0) put_text(out, str_lit(";"));
        QualType param = canonical(s, s->type_lists.data[ft.b + i]);
        const Type pt = type_of(s, param);
        if (pt.kind == TypeKind::LValueRef || pt.kind == TypeKind::RValueRef) {
            param = canonical(s, pt.a);
        } else {
            param &= ~kQualMask;
        }
        sema_print_type(s, param, out);
    }
    put_text(out, str_lit(")"));
}

// What sema_print_expression_types writes after an expression's word: "@", its type as
// sema_print_type writes it with "~" for each space, and "#L" for an lvalue or "#X" for an
// xvalue. "@?" if the type is not known.
static Str annotate_expression_word(void* context, u32 node, u32 function, const u32* lambdas, u32 lambda_count, Arena* scratch);

// The typer is the one for `function`'s body, in the annotation's instance.
static void annotation_begin(Annotation* a, u32 function) {
    if (a->function == function) return;
    if (a->inst != 0) {
        typer_begin_inst(a->s, &a->typer, function, a->inst);
    } else {
        typer_begin_body(a->s, &a->typer, function);
    }
    a->function = function;
}

// Which branch of an "if constexpr" in an instance's body is taken: its condition's value
// with the instance's arguments. 0 where that is not a constant here: inside a generic
// lambda, or a condition this stage cannot evaluate.
static int annotate_branch(void* context, u32 node, u32 function) {
    Annotation* a = static_cast<Annotation*>(context);
    Sema* s = a->s;
    const Parser* p = s->p;
    if (a->inst == 0) return 0;
    annotation_begin(a, function);
    const Node& n = p->nodes.data[node];
    u32 condition = n.first;
    if ((n.reserved & 1) && condition != 0) condition = p->nodes.data[condition].next;
    if (condition == 0 || p->nodes.data[condition].kind == NodeKind::DeclStmt) return 0;
    Value value = {};
    Why why = Why::None;
    if (!eval_node(s, condition, a->typer.env, &value, &why)) {
        a->undecided = true;
        return 0;
    }
    return value.bits != 0 ? 1 : 2;
}

static Str annotate_expression(void* context, u32 node, u32 function, const u32* lambdas, u32 lambda_count, Arena* scratch) {
    Annotation* a = static_cast<Annotation*>(context);
    a->s->report_muted += a->undecided;
    Str word = annotate_expression_word(context, node, function, lambdas, lambda_count, scratch);
    a->s->report_muted -= a->undecided;
    if (a->s->p->nodes.data[node].kind != NodeKind::New) return word;
    // "new T(a)": after the expression's type, the constructor.
    u64 start = scratch->pos;
    put_text(scratch, word);
    Str made = annotate_construction(a->s, &a->typer, node, scratch);
    if (made.len == 0) return word;
    // annotate_construction wrote its text after ours, or returned a literal.
    const char* base = reinterpret_cast<const char*>(scratch->base);
    if (made.data != base + start + word.len) put_text(scratch, made);
    return Str{base + start, scratch->pos - start};
}

static Str annotate_expression_word(void* context, u32 node, u32 function, const u32* lambdas, u32 lambda_count, Arena* scratch) {
    Annotation* a = static_cast<Annotation*>(context);
    Sema* s = a->s;
    annotation_begin(a, function);
    a->typer.lambda_count = min_of<u32>(lambda_count, 8);
    for (u32 i = 0; i < a->typer.lambda_count; ++i) a->typer.lambdas[i] = lambdas[i];
    if (s->p->nodes.data[node].kind == NodeKind::Call) {
        Str call = annotate_call(s, &a->typer, node, scratch);
        if (call.len < 7 || std::memcmp(call.data, " Call@?", 7) != 0) return call;
        // Not resolved: the reason, then ":" and the name called, for whoever counts them.
        const Parser* p = s->p;
        Node callee = p->nodes.data[p->nodes.data[node].first];
        while (callee.kind == NodeKind::Paren && callee.first != 0) callee = p->nodes.data[callee.first];
        Str name = str_lit("-");
        if (callee.kind == NodeKind::Name || callee.kind == NodeKind::Member) {
            const PpToken& tok = tok_at(s, callee.tok);
            if (tok.kind == Tok::Identifier) name = ident_text(s, tok.ident);
        } else {
            switch (callee.kind) {
                case NodeKind::Call: name = str_lit("(call)"); break;
                case NodeKind::Subscript: name = str_lit("(subscript)"); break;
                case NodeKind::Unary: name = str_lit("(unary)"); break;
                case NodeKind::Binary: name = str_lit("(binary)"); break;
                case NodeKind::Lambda: name = str_lit("(lambda)"); break;
                case NodeKind::Construct: name = str_lit("(construct)"); break;
                case NodeKind::Conditional: name = str_lit("(conditional)"); break;
                default: break;
            }
        }
        u64 start = scratch->pos;
        put_text(scratch, call);
        put_text(scratch, str_lit(":"));
        put_text(scratch, name);
        return Str{reinterpret_cast<const char*>(scratch->base) + start, scratch->pos - start};
    }
    if (s->p->nodes.data[node].kind == NodeKind::DeclStmt) return annotate_declarations(s, &a->typer, node, scratch);
    if (s->p->nodes.data[node].kind == NodeKind::Construct) return annotate_construction(s, &a->typer, node, scratch);
    if (s->p->nodes.data[node].kind == NodeKind::Name) {
        // A name has no word, but in an instance a template's value parameter is the literal
        // clang puts in its place.
        const Node& name = s->p->nodes.data[node];
        if (a->typer.body_inst == 0 || name.ref == 0 || s->p->decls.data[name.ref].kind != DeclKind::TemplateValueParam) return Str{};
        Expr value = type_expr(&a->typer, node, 0);
        if (value.type == 0) return Str{};
        const Type c = canonical_type(s, value.type);
        if (c.kind != TypeKind::Builtin) return Str{};
        if (c.builtin == Builtin::Bool) return str_lit(" Bool@_Bool");
        if (!builtin_is_integer(c.builtin) || builtin_size(c.builtin) < 4) return Str{};
        u64 start = scratch->pos;
        std::memcpy(arena_push(scratch, 8, 1), " Number@", 8);
        u64 type_at = scratch->pos;
        sema_print_type(s, canonical(s, value.type), scratch);
        char* text = reinterpret_cast<char*>(scratch->base);
        for (u64 i = type_at; i < scratch->pos; ++i) {
            if (text[i] == ' ') text[i] = '~';
        }
        return Str{text + start, scratch->pos - start};
    }
    Expr e = type_expr(&a->typer, node, 0);
    if (e.type == 0) {
        // What stopped it: the innermost operand that has no type.
        const Parser* p = s->p;
        for (bool deeper = true; deeper;) {
            deeper = false;
            for (u32 child = p->nodes.data[node].first; child != 0; child = p->nodes.data[child].next) {
                if (child < s->expr_types.count && s->expr_types.data[child] == 1) {
                    node = child;
                    deeper = true;
                    break;
                }
            }
        }
        const Node& n = p->nodes.data[node];
        const char* what = "other";
        auto decl_word = [&](u32 decl) -> const char* {
            if (decl == 0) return "unresolved";
            switch (p->decls.data[decl].kind) {
                case DeclKind::Var: return "Var";
                case DeclKind::Param: return "Param";
                case DeclKind::Field: return "Field";
                case DeclKind::Function: return "Function";
                case DeclKind::FunctionTemplate: return "FunctionTemplate";
                case DeclKind::Enumerator: return "Enumerator";
                case DeclKind::Class: case DeclKind::ClassTemplate: return "Class";
                case DeclKind::UsingDecl: return "Using";
                case DeclKind::Binding: return "Binding";
                case DeclKind::TemplateValueParam: return "ValueParam";
                default: return "decl";
            }
        };
        const char* detail = "";
        switch (n.kind) {
            case NodeKind::Name: what = "Name."; detail = decl_word(n.ref); break;
            case NodeKind::Member: what = "Member."; detail = decl_word(n.ref); break;
            case NodeKind::Call: {
                what = "Call.";
                Node callee = p->nodes.data[n.first];
                while (callee.kind == NodeKind::Paren && callee.first != 0) callee = p->nodes.data[callee.first];
                detail = callee.kind == NodeKind::Name ? decl_word(callee.ref) : callee.kind == NodeKind::Member ? "member" : "other";
                break;
            }
            case NodeKind::Unary: what = "Unary"; break;
            case NodeKind::Postfix: what = "Postfix"; break;
            case NodeKind::Binary: what = "Binary"; break;
            case NodeKind::Assign: what = "Assign"; break;
            case NodeKind::Comma: what = "Comma"; break;
            case NodeKind::Conditional: what = "Cond"; break;
            case NodeKind::Subscript: what = "Subscript"; break;
            case NodeKind::Construct: what = "Construct"; break;
            case NodeKind::CStyleCast: case NodeKind::NamedCast: what = "Cast"; break;
            case NodeKind::Lambda: what = "Lambda"; break;
            case NodeKind::This: what = "This"; break;
            case NodeKind::New: what = "New"; break;
            case NodeKind::String: what = "String"; break;
            case NodeKind::Number: what = "Number"; break;
            case NodeKind::InitList: what = "InitList"; break;
            case NodeKind::Typeid: what = "Typeid"; break;
            case NodeKind::Builtin: what = "Builtin"; break;
            default: break;
        }
        const char* where = a->typer.in_template ? "template:" : a->typer.lambda_count != 0 ? "lambda:" : "";
        u64 w_len = std::strlen(where);
        u64 a_len = std::strlen(what);
        u64 b_len = std::strlen(detail);
        char* text = static_cast<char*>(arena_push(scratch, 2 + w_len + a_len + b_len, 1));
        text[0] = '@';
        text[1] = '?';
        if (w_len != 0) std::memcpy(text + 2, where, w_len);
        std::memcpy(text + 2 + w_len, what, a_len);
        if (b_len != 0) std::memcpy(text + 2 + w_len + a_len, detail, b_len);
        return Str{text, 2 + w_len + a_len + b_len};
    }
    u64 start = scratch->pos;
    *static_cast<char*>(arena_push(scratch, 1, 1)) = '@';
    sema_print_type(s, canonical(s, e.type), scratch);
    if (e.category != kPrvalue) std::memcpy(arena_push(scratch, 2, 1), e.category == kLvalue ? "#L" : "#X", 2);
    put_operator(s, &a->typer, node, scratch);
    char* text = reinterpret_cast<char*>(scratch->base) + start;
    u64 len = scratch->pos - start;
    for (u64 i = 0; i < len; ++i) {
        if (text[i] == ' ') text[i] = '~';
    }
    return Str{text, len};
}

static void put_instance_args(Sema* s, const TArg* args, u32 count, Arena* out, bool* first) {
    for (u32 i = 0; i < count; ++i) {
        const TArg& arg = args[i];
        if (arg.kind == ArgKind::Pack) {
            put_instance_args(s, s->targs.data + pack_first(arg), pack_count(arg), out, first);
            continue;
        }
        if (!*first) put_text(out, str_lit(";"));
        *first = false;
        if (arg.kind == ArgKind::Type) {
            sema_print_type(s, arg.type, out);
        } else if (arg.kind == ArgKind::Value) {
            char digits[24];  // plain-data-ok: format_u64 fills what is used
            i64 value = static_cast<i64>(arg.value);
            if (value < 0) put_text(out, str_lit("-"));
            u32 n = format_u64(digits, value < 0 ? static_cast<u64>(-value) : static_cast<u64>(value));
            put_text(out, Str{digits, n});
        } else {
            put_text(out, str_lit("*"));
        }
    }
}

// For a body in an instance: the class template specialization the function is a member of,
// "Name<argument;argument>" with every argument, or "-" if it is a member of none.
static void put_class_instance(Sema* s, u32 fn, u32 inst, Arena* out) {
    const Parser* p = s->p;
    bool outside = false;
    u32 cls_inst = owner_inst(s, fn, inst, &outside);
    const Inst* in = cls_inst != 0 && !outside ? &s->insts.data[cls_inst] : nullptr;
    if (in == nullptr || in->tmpl == 0 || p->decls.data[in->tmpl].kind != DeclKind::ClassTemplate || in->arg_count == 0) {
        put_text(out, str_lit("-"));
        return;
    }
    u32 name = p->decls.data[in->tmpl].name;
    if (name != 0 && name < kNameSpecial) put_text(out, ident_text(s, name));
    put_text(out, str_lit("<"));
    bool first = true;
    put_instance_args(s, s->targs.data + in->first_arg, in->arg_count, out, &first);
    put_text(out, str_lit(">"));
}

// The tables that keep what is known of each expression of a body outside every instance.
static void expression_tables_begin(Sema* s) {
    if (s->expr_types.count != 0) return;
    u32 count = s->p->nodes.count;
    s->expr_types.init(&s->arena, count);
    std::memset(static_cast<void*>(s->expr_types.push_n(count)), 0, u64{count} * sizeof(u32));
    s->expr_info.init(&s->arena, count);
    std::memset(static_cast<void*>(s->expr_info.push_n(count)), 0, count);
    s->expr_bits.init(&s->arena, count);
    std::memset(static_cast<void*>(s->expr_bits.push_n(count)), 0, count);
}

void body_begin(Sema* s, Typer* t, u32 function, u32 inst) {
    expression_tables_begin(s);
    if (inst != 0) {
        typer_begin_inst(s, t, function, inst);
    } else {
        typer_begin_body(s, t, function);
    }
}

void body_begin_variable(Sema* s, Typer* t, u32 variable) { typer_begin(s, t, variable); }

void body_begin_variable_inst(Sema* s, Typer* t, u32 variable, u32 inst) { typer_begin_inst(s, t, variable, inst); }

u32 field_bit_width(Sema* s, u32 field, u32 inst, bool* is_bit_field) {
    const DeclSyntax* sx = syntax_or_null(s, field);
    *is_bit_field = sx != nullptr && sx->extra != 0 && s->p->decls.data[field].kind == DeclKind::Field;
    if (!*is_bit_field) return 0;
    Value width = {};
    Why why = Why::None;
    if (!eval_node(s, sx->extra, Env{inst, field}, &width, &why) || width.bits > 64) return 0;
    return static_cast<u32>(width.bits);
}

Expr body_expr(Typer* t, u32 node) { return type_expr(t, node, 0); }

u32 stmt_expr_value(const Parser* p, u32 node) {
    u32 block = node != 0 ? p->nodes.data[node].first : 0;
    if (block == 0 || p->nodes.data[block].kind != NodeKind::Compound) return 0;
    u32 last = p->nodes.data[block].last;
    if (last == 0) return 0;
    NodeKind kind = p->nodes.data[last].kind;
    bool statement = kind == NodeKind::None || (kind >= NodeKind::Compound && kind <= NodeKind::MsIfExists);
    return statement ? 0 : last;
}

// "__uuidof(x)": the 16 bytes of the GUID x's class is declared with ("__declspec(uuid("..."))"
// on any declaration of it), x a type or an expression, through pointers, references and
// arrays. False if it has none or the operand has no type here.
bool body_uuidof(Typer* t, u32 node, u8* guid) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node n = p->nodes.data[node];
    if (n.kind != NodeKind::Typeid || kw_at(s, n.tok) != Kw::uuidof || n.first == 0) return false;
    QualType type = p->nodes.data[n.first].kind == NodeKind::Type ? node_type(t, n.first) : type_expr(t, n.first, 0).type;
    for (u32 steps = 0; type != 0 && !is_unresolved(s, type) && steps < 8; ++steps) {
        const Type c = canonical_type(s, type);
        if (c.kind != TypeKind::Pointer && c.kind != TypeKind::LValueRef && c.kind != TypeKind::RValueRef && c.kind != TypeKind::Array) break;
        type = c.a;
    }
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return false;
    u32 cls = canonical_type(s, type).a;
    u32 all[16] = {};
    u32 count = sema_redeclarations(s, cls, all, 16);
    for (u32 i = 0; i < count; ++i) {
        // The tokens between "struct" (or class, union) and the name.
        u32 name = p->decls.data[all[i]].tok;
        u32 head = name;
        for (u32 back = 0; head > 0 && back < 64; ++back) {
            Kw k = kw_at(s, head - 1);
            if (k == Kw::class_ || k == Kw::struct_ || k == Kw::union_) break;
            --head;
        }
        for (u32 tok = head; tok + 4 < name; ++tok) {
            const PpToken& word = tok_at(s, tok);
            if (word.kind != Tok::Identifier || !str_eq(ident_text(s, word.ident), str_lit("uuid")) || !tok_is(s, tok + 1, Tok::LParen) ||
                tok_at(s, tok + 2).kind != Tok::StringLiteral) {
                continue;
            }
            Temp temp = temp_begin(&s->scratch);
            Str text = pp_spelling(p->pp, &s->scratch, tok_at(s, tok + 2));
            // "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx", maybe in braces.
            u64 at = 1;
            u64 end = text.len - 1;
            if (end > at && text.data[at] == '{' && text.data[end - 1] == '}') {
                ++at;
                --end;
            }
            u32 digits = 0;
            bool ok = end - at == 36;
            u8 bytes[16] = {};
            for (u64 k = at; k < end && ok; ++k) {
                char c = text.data[k];
                u64 place = k - at;
                if (place == 8 || place == 13 || place == 18 || place == 23) {
                    ok = c == '-';
                    continue;
                }
                u32 v = c >= '0' && c <= '9' ? static_cast<u32>(c - '0') : c >= 'a' && c <= 'f' ? static_cast<u32>(c - 'a' + 10) : c >= 'A' && c <= 'F' ? static_cast<u32>(c - 'A' + 10) : 16u;
                if (v == 16) ok = false;
                bytes[digits / 2] = static_cast<u8>(bytes[digits / 2] | (digits % 2 == 0 ? v << 4 : v));
                ++digits;
            }
            temp_end(temp);
            if (!ok || digits != 32) return false;
            std::memcpy(guid, bytes, 16);
            return true;
        }
    }
    return false;
}


// The member function `word` ("begin", "end") of the class the range `over` is, called with no
// arguments: what it gives.
static bool range_member(Sema* s, u32 function, const Expr& over, Str word, u32* fn, u32* inst, Expr* result) {
    const Type c = canonical_type(s, over.type);
    StrId id = {};
    if (c.kind != TypeKind::Record || !strtab_find(&s->p->pp->session->idents, word, &id)) return false;
    u32 found = 0;
    Why why = Why::None;
    if (lookup_in_class(s, c.a, c.d, id.value, &found, inst, &why, 0) != Found::Yes) return false;
    bool certain = false;
    *fn = pick_function(s, found, *inst, 0, qt_quals(canonical(s, over.type)), &certain);
    if (*fn == 0 || !certain) {
        // (Not one plain function: "using FCbFieldView::begin;", or several, as a call
        // "r.begin()" decides.)
        OverloadResult r = resolve_call(s, function, found, id.value, *inst, &over, nullptr, 0, false, nullptr, 0);
        if (r.kind != Overload::Chosen || r.value.type == 0) return false;
        *fn = r.decl;
        *inst = r.inst;
        want_body(s, r.decl, r.inst);
        *result = r.value;
        return true;
    }
    want_body(s, *fn, *inst);
    *result = call_result(s, *fn, *inst);
    return result->type != 0;
}

// "begin(r)" or "end(r)" of a class with no member of either name: found through the class's
// namespaces and friends (Unreal's TFieldRange has its begin and end as friends).
static bool range_free(Sema* s, u32 function, const Expr& over, Str word, u32* fn, u32* inst, Expr* result) {
    const Type c = canonical_type(s, over.type);
    StrId id = {};
    // (Of a class, or of a pointer to one, whose begin and end argument-dependent lookup finds:
    // "for (const FActiveGameplayEffect& Effect : &ActiveGameplayEffects)" by the container's
    // friends "begin(const FActiveGameplayEffectsContainer*)" and "end(...)".)
    bool to_class = c.kind == TypeKind::Pointer && canonical_type(s, c.a).kind == TypeKind::Record;
    if ((c.kind != TypeKind::Record && !to_class) || !strtab_find(&s->p->pp->session->idents, word, &id)) return false;
    OverloadResult r = resolve_call(s, function, 0, id.value, 0, nullptr, &over, 1, true, nullptr, 0);
    if (r.kind != Overload::Chosen || r.value.type == 0) return false;
    *fn = r.decl;
    *inst = r.inst;
    want_body(s, r.decl, r.inst);
    *result = r.value;
    return true;
}

// Whether the class `over` is of has a member named `word`.
static bool range_has_member(Sema* s, const Expr& over, Str word) {
    const Type c = canonical_type(s, over.type);
    StrId id = {};
    if (c.kind != TypeKind::Record || !strtab_find(&s->p->pp->session->idents, word, &id)) return false;
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    return lookup_in_class(s, c.a, c.d, id.value, &found, &inst, &why, 0) != Found::No;
}

namespace {

// The class template "std::name", or 0.
u32 std_class_template(Sema* s, Str name) {
    const Parser* p = s->p;
    StrId std_name = {};
    StrId wanted = {};
    if (!strtab_find(&p->pp->session->idents, str_lit("std"), &std_name) || !strtab_find(&p->pp->session->idents, name, &wanted)) return 0;
    const u32* space = p->names.find((u64{1} << 32) | std_name.value);
    u32 ns = space != nullptr ? *space : 0;
    while (ns != 0 && p->decls.data[ns].kind != DeclKind::Namespace) ns = p->decls.data[ns].prev_named;
    const u32* found = ns != 0 && p->decls.data[ns].own_scope != 0 ? p->names.find((u64{p->decls.data[ns].own_scope} << 32) | wanted.value) : nullptr;
    u32 tmpl = found != nullptr ? *found : 0;
    while (tmpl != 0 && p->decls.data[tmpl].kind != DeclKind::ClassTemplate) tmpl = p->decls.data[tmpl].prev_named;
    if (tmpl != 0) return tmpl;
    // (In an inline namespace of std, libc++'s "std::__1", written in each reopening of std.)
    for (u32 open = space != nullptr ? *space : 0, steps = 0; open != 0 && steps < 64; open = p->decls.data[open].prev_named, ++steps) {
        if (p->decls.data[open].kind != DeclKind::Namespace) continue;
        for (u32 child = p->decls.data[open].first_child; child != 0; child = p->decls.data[child].next) {
            const Decl& inner = p->decls.data[child];
            if (inner.kind != DeclKind::Namespace || !(inner.flags & kDeclInline) || inner.own_scope == 0) continue;
            const u32* in_inner = p->names.find((u64{inner.own_scope} << 32) | wanted.value);
            u32 x = in_inner != nullptr ? *in_inner : 0;
            while (x != 0 && p->decls.data[x].kind != DeclKind::ClassTemplate) x = p->decls.data[x].prev_named;
            if (x != 0) return x;
        }
    }
    return 0;
}

}  // namespace

// The member `name` of the class `cls`: its declaration and the instance it is in.
bool class_member(Sema* s, QualType cls, Str name, u32* decl, u32* inst) {
    const Parser* p = s->p;
    StrId id = {};
    if (cls == 0 || is_unresolved(s, cls) || !strtab_find(&p->pp->session->idents, name, &id)) return false;
    const Type c = canonical_type(s, cls);
    Why why = Why::None;
    return c.kind == TypeKind::Record && lookup_in_class(s, c.a, c.d, id.value, decl, inst, &why, 0) == Found::Yes;
}

bool binding_of(Typer* t, u32 binding, BindingOf* out) {
    Sema* s = t->s;
    const Parser* p = s->p;
    *out = {};
    if (binding == 0 || p->decls.data[binding].kind != DeclKind::Binding) return false;
    u32 first = binding;
    while (first > 1 && p->decls.data[first - 1].kind == DeclKind::Binding) --first;
    u32 whole = first - 1;
    if (p->decls.data[whole].kind != DeclKind::Decomposition) return false;
    u32 count = 0;
    while (first + count < p->decls.count && p->decls.data[first + count].kind == DeclKind::Binding) ++count;
    out->whole = whole;
    out->index = binding - first;
    // The object: a variable declared "auto", "const auto&", "auto&&"... of what initializes it.
    QualType whole_type = body_auto_type(t, whole);
    if (whole_type == 0 || is_unresolved(s, whole_type)) return false;
    out->whole_type = whole_type;
    const Type wc = canonical_type(s, whole_type);
    bool by_lvalue = wc.kind == TypeKind::LValueRef;
    QualType object = wc.kind == TypeKind::LValueRef || wc.kind == TypeKind::RValueRef ? canonical(s, wc.a) : canonical(s, whole_type);
    u32 quals = qt_quals(object);
    const Type oc = canonical_type(s, object);
    if (oc.kind == TypeKind::Array) {
        // Each name an element.
        if ((oc.flags & kTypeIncomplete) || oc.b != count) return false;
        out->kind = kBindArray;
        out->value = lvalue(add_quals(s, oc.a, quals));
        return true;
    }
    if (oc.kind != TypeKind::Record) return false;
    // A class that std::tuple_size has a value for: each name the value of get<i>, of the type
    // std::tuple_element<i, E>::type.
    u32 size_template = std_class_template(s, str_lit("tuple_size"));
    if (size_template != 0) {
        TArg arg = {};
        arg.kind = ArgKind::Type;
        arg.type = object;
        QualType sized = apply_template(s, template_key(s, size_template), 0, &arg, 1, p->decls.data[whole].tok);
        u32 value_decl = 0;
        u32 value_inst = 0;
        if (sized != 0 && !is_unresolved(s, sized) && class_member(s, sized, str_lit("value"), &value_decl, &value_inst)) {
            Value size = {};
            Why why = Why::None;
            if (!decl_value(s, value_decl, value_inst, &size, &why) || size.bits != count) return false;
            u32 element_template = std_class_template(s, str_lit("tuple_element"));
            if (element_template == 0) return false;
            TArg args[2] = {};
            args[0].kind = ArgKind::Value;
            args[0].type = type_builtin(s, Builtin::ULongLong);
            args[0].value = out->index;
            args[1] = arg;
            QualType element = apply_template(s, template_key(s, element_template), 0, args, 2, p->decls.data[whole].tok);
            u32 type_decl = 0;
            u32 type_inst = 0;
            if (element == 0 || is_unresolved(s, element) || !class_member(s, element, str_lit("type"), &type_decl, &type_inst)) return false;
            QualType named = decl_type(s, type_decl, type_inst);
            if (named == 0 || is_unresolved(s, named)) return false;
            // (A member get that is a template: "e.get<i>()", not followed.)
            u32 member_get = 0;
            u32 member_get_inst = 0;
            bool has_member_get = class_member(s, object, str_lit("get"), &member_get, &member_get_inst);
            StrId get_name = {};
            if (!strtab_find(&p->pp->session->idents, str_lit("get"), &get_name)) return false;
            // "get<i>(e)", e an lvalue if the object is declared an lvalue reference and an
            // xvalue otherwise.
            Expr given = {};
            given.type = object;
            given.category = by_lvalue ? kLvalue : kXvalue;
            TArg index = {};
            index.kind = ArgKind::Value;
            index.type = type_builtin(s, Builtin::ULongLong);
            index.value = out->index;
            s->lookup_before = 0;
            // (A member template get, "e.get<i>()", is called on the object; else the free get<i>(e).)
            OverloadResult r = has_member_get ? resolve_call(s, t->function, member_get, get_name.value, member_get_inst, &given, nullptr, 0, false, &index, 1)
                                              : resolve_call(s, t->function, 0, get_name.value, 0, nullptr, &given, 1, true, &index, 1);
            if (r.kind != Overload::Chosen || r.value.type == 0) return false;
            want_body(s, r.decl, r.inst);
            out->kind = kBindTuple;
            out->get_fn = r.decl;
            out->get_inst = r.inst;
            out->got = r.value;
            const Type nc = canonical_type(s, named);
            out->value = lvalue(nc.kind == TypeKind::LValueRef || nc.kind == TypeKind::RValueRef ? canonical(s, nc.a) : canonical(s, named));
            return true;
        }
    }
    // Otherwise each name a member, in the order they are declared, of a class whose members
    // are all its own. (Members of a base: not followed.)
    u32 def = 0;
    u32 env = 0;
    Why why = Why::None;
    if (!class_pattern(s, oc.a, oc.d, &def, &env, &why)) return false;
    u32 at = 0;
    u32 chosen = 0;
    for (u32 child = p->decls.data[def].first_child; child != 0; child = p->decls.data[child].next) {
        const Decl& cd = p->decls.data[child];
        if (cd.kind != DeclKind::Field) continue;
        if (cd.name == 0) return false;  // (an anonymous union's or a bit-field with no name)
        if (at == out->index) chosen = child;
        ++at;
    }
    if (at != count || chosen == 0) return false;
    out->kind = kBindField;
    out->field = chosen;
    out->field_inst = env;
    out->holder = object & ~kQualMask;
    out->value = field_expr(s, chosen, env, quals);
    return out->value.type != 0;
}

bool range_for_info(Typer* t, u32 node, RangeFor* out, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node n = p->nodes.data[node];
    *out = {};
    if (n.kind != NodeKind::RangeFor || depth > 48) return false;
    u32 kids[4] = {};
    u32 count = 0;
    for (u32 child = n.first; child != 0 && count < 4; child = p->nodes.data[child].next) kids[count++] = child;
    u32 at = (n.reserved & 1) ? 1 : 0;
    if (count != at + 3 || p->nodes.data[kids[at]].kind != NodeKind::DeclStmt) return false;
    out->init = at != 0 ? kids[0] : 0;
    out->range = kids[at + 1];
    out->body = kids[at + 2];
    const Node dn = p->nodes.data[kids[at]];
    for (u32 var = dn.ref; var < dn.extra; ++var) {
        // (A structured binding's names are of the Decomposition, the one variable.)
        DeclKind kind = p->decls.data[var].kind;
        if ((kind != DeclKind::Var && kind != DeclKind::Decomposition) || p->decls.data[var].parent != dn.last) continue;
        if (out->variable != 0) return false;
        out->variable = var;
    }
    if (out->variable == 0) return false;
    if (p->nodes.data[out->range].kind == NodeKind::InitList) {
        // "for (x : {a, b})": over a std::initializer_list<E>, E the first's type with no
        // const: as over an array of const E, made for the loop, whose elements are those.
        // (Every element of that type, and none a pack or a designator.)
        QualType element = 0;
        u64 listed = 0;
        // ("{Types...}": an element for each of the pack's.)
        PackUse use = {};
        u32 k = 0;
        for (u32 c = p->nodes.data[out->range].first; c != 0; ++listed) {
            NodeKind ck = p->nodes.data[c].kind;
            if (ck == NodeKind::Designator || ck == NodeKind::InitList) return false;
            if (ck == NodeKind::Pack && k == 0 && (!body_pack_use(t, c, &use) || use.count > 4096)) return false;
            if (ck == NodeKind::Pack && use.count == 0) {
                c = p->nodes.data[c].next;
                --listed;
                continue;
            }
            Expr el = {};
            if (ck == NodeKind::Pack) {
                u32 before = body_pack_begin(t, use, k);
                el = type_expr(t, p->nodes.data[c].first, depth + 1);
                body_pack_end(t, use, before);
                if (++k == use.count) {
                    k = 0;
                    c = p->nodes.data[c].next;
                }
            } else {
                el = type_expr(t, c, depth + 1);
                c = p->nodes.data[c].next;
            }
            if (el.type == 0 || is_unresolved(s, el.type)) return false;
            QualType ty = canonical(s, el.type) & ~kQualMask;
            // (E is deduced as from a parameter "E": an array or a function decays to a pointer,
            // "{ TEXT("/Game/"), TEXT("/Engine/") }" a list of const TCHAR*, [temp.deduct.call]/2.)
            const Type tc = canonical_type(s, ty);
            if (tc.kind == TypeKind::Array) ty = canonical(s, type_pointer(s, tc.a));
            if (tc.kind == TypeKind::Function) ty = canonical(s, type_pointer(s, ty));
            if (element != 0 && ty != element) return false;
            element = ty;
        }
        if (element == 0) return false;
        QualType constant = add_quals(s, element, kQualConst);
        out->is_array = true;
        out->bound = listed;
        out->iterator = type_pointer(s, constant);
        out->sentinel = out->iterator;
        out->element = lvalue(constant);
        out->over = lvalue(element);
        return true;
    }
    out->over = type_expr(t, out->range, depth + 1);
    if (out->over.type == 0 || is_unresolved(s, out->over.type)) return false;
    const Type c = canonical_type(s, out->over.type);
    if (c.kind == TypeKind::Array) {
        if (c.flags & kTypeIncomplete) return false;
        out->is_array = true;
        out->bound = c.b;
        QualType element = add_quals(s, c.a, qt_quals(canonical(s, out->over.type)));
        out->iterator = type_pointer(s, element);
        out->sentinel = out->iterator;
        out->element = lvalue(element);
        return true;
    }
    Expr first = {};
    Expr last = {};
    if (!range_has_member(s, out->over, str_lit("begin")) && !range_has_member(s, out->over, str_lit("end"))) {
        if (!range_free(s, t->function, out->over, str_lit("begin"), &out->begin_fn, &out->begin_inst, &first) ||
            !range_free(s, t->function, out->over, str_lit("end"), &out->end_fn, &out->end_inst, &last)) {
            return false;
        }
    } else if (!range_member(s, t->function, out->over, str_lit("begin"), &out->begin_fn, &out->begin_inst, &first) ||
               !range_member(s, t->function, out->over, str_lit("end"), &out->end_fn, &out->end_inst, &last)) {
        return false;
    }
    out->iterator = canonical(s, first.type) & ~kQualMask;
    out->sentinel = canonical(s, last.type) & ~kQualMask;
    const Type ic = canonical_type(s, out->iterator);
    const Type ec = canonical_type(s, out->sentinel);
    if (ic.kind == TypeKind::Pointer && ec.kind == TypeKind::Pointer) {
        out->element = lvalue(ic.a);
        return true;
    }
    if (ic.kind == TypeKind::Pointer && ec.kind == TypeKind::Record) {
        // A pointer iterator ended by a class ("friend bool operator!=(int*, end_t)"): that operator
        // compares them, and "++" and "*" are the built-in ones.
        Expr both[2] = {lvalue(out->iterator), lvalue(out->sentinel)};
        OverloadResult unequal = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::ExclaimEqual), both, 2, false);
        if (unequal.kind != Overload::Chosen || unequal.decl == 0) return false;
        out->differ_fn = unequal.decl;
        out->differ_inst = unequal.inst;
        out->differ_reversed = unequal.reversed;
        out->element = lvalue(ic.a);
        want_body(s, unequal.decl, unequal.inst);
        return true;
    }
    if (ic.kind != TypeKind::Record) return false;
    Expr operands[2] = {lvalue(out->iterator), lvalue(out->sentinel)};
    OverloadResult differ = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::ExclaimEqual), operands, 2, false);
    // (Or by operator== where it beats an operator!= that takes one through a constructor: the
    // iterator of a vector of a class whose operator!= takes the class, made from anything.)
    OverloadResult equal = equal_beats_unequal(s, t->function, differ, operands, 2);
    if (equal.kind == Overload::Chosen) {
        differ = equal;
        out->differ_negated = true;
    }
    if (differ.kind == Overload::None) {
        differ = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::EqualEqual), operands, 2, true);
        out->differ_negated = true;
    }
    if (differ.kind == Overload::None) {
        // No operator compares them: the built-in one, each made a bool by its one conversion
        // function ("operator bool() const", of an iterator that is false at the end).
        out->differ_negated = false;
        out->it_bool_fn = class_scalar_function(s, out->iterator, false, &out->it_bool_inst);
        out->end_bool_fn = class_scalar_function(s, out->sentinel, false, &out->end_bool_inst);
        QualType bool_type = type_builtin(s, Builtin::Bool);
        const u32 fns[2] = {out->it_bool_fn, out->end_bool_fn};
        const u32 fn_insts[2] = {out->it_bool_inst, out->end_bool_inst};
        for (u32 i = 0; i < 2; ++i) {
            QualType to = fns[i] != 0 ? conversion_target(s, fns[i], fn_insts[i]) : 0;
            if (to == 0 || is_unresolved(s, to) || (canonical(s, to) & ~kQualMask) != bool_type) return false;
        }
        differ.kind = Overload::Chosen;
        differ.decl = 0;
        differ.inst = 0;
    }
    OverloadResult next = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::PlusPlus), operands, 1, false);
    OverloadResult star = resolve_operator(s, t->function, kNameOperatorTok + static_cast<u32>(Tok::Star), operands, 1, false);
    if (differ.kind != Overload::Chosen || next.kind != Overload::Chosen || star.kind != Overload::Chosen || star.value.type == 0) return false;
    out->differ_fn = differ.decl;
    out->differ_inst = differ.inst;
    out->differ_reversed = differ.reversed;
    out->next_fn = next.decl;
    out->next_inst = next.inst;
    out->star_fn = star.decl;
    out->star_inst = star.inst;
    out->element = star.value;
    if (differ.decl != 0) want_body(s, differ.decl, differ.inst);
    if (out->it_bool_fn != 0) want_body(s, out->it_bool_fn, out->it_bool_inst);
    if (out->end_bool_fn != 0) want_body(s, out->end_bool_fn, out->end_bool_inst);
    want_body(s, next.decl, next.inst);
    want_body(s, star.decl, star.inst);
    return true;
}

bool body_range_for(Typer* t, u32 node, RangeFor* out) { return range_for_info(t, node, out, 0); }

// ---- coroutines ------------------------------------------------------------------------------

// "object.word(args...)" (or "object.name(...)" for a name not an identifier, with `word` empty):
// the member function a call of it chooses, and what it gives.
static bool co_member_call(Sema* s, u32 function, const Expr& object, Str word, u32 name, const Expr* args, u32 argc, CoCall* out, Expr* result) {
    const Type c = canonical_type(s, object.type);
    if (c.kind != TypeKind::Record) return false;
    if (word.len != 0) {
        StrId id = {};
        if (!strtab_find(&s->p->pp->session->idents, word, &id)) return false;
        name = id.value;
    }
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    if (lookup_in_class(s, c.a, c.d, name, &found, &inst, &why, 0) != Found::Yes) return false;
    OverloadResult r = resolve_call(s, function, found, name, inst, &object, args, argc, false, nullptr, 0);
    if (r.kind != Overload::Chosen || r.decl == 0 || r.value.type == 0 || is_unresolved(s, r.value.type)) return false;
    out->fn = r.decl;
    out->inst = r.inst;
    *result = r.value;
    want_body(s, r.decl, r.inst);
    return true;
}

static bool co_has_member(Sema* s, QualType cls, Str word) {
    u32 decl = 0;
    u32 inst = 0;
    return class_member(s, cls, word, &decl, &inst);
}

bool body_coroutine(Typer* t, Coroutine* out) {
    Sema* s = t->s;
    const Parser* p = s->p;
    *out = {};
    if (t->in_template || t->function == 0) return false;
    // (Of a lambda, what it returns, "[]() -> generator<int> { co_yield 0; }": as the lambda's
    // parameters are not given, a specialization of std::coroutine_traits for them is not chosen.)
    QualType type = 0;
    if (t->lambda_count != 0) {
        u32 lambda = t->lambdas[t->lambda_count - 1];
        QualType returns = 0;
        if (t->lambda_generated == lambda) {
            returns = t->lambda_returns;
        } else {
            Typer outer = *t;
            --outer.lambda_count;
            returns = closure_result(&outer, lambda);
        }
        if (returns == 0 || is_unresolved(s, returns)) return false;
        type = type_function(s, returns, nullptr, 0, 0);
    } else {
        type = decl_type(s, t->function, t->body_inst);
    }
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function || ft.c > 30) return false;
    u32 traits = std_class_template(s, str_lit("coroutine_traits"));
    u32 handle = std_class_template(s, str_lit("coroutine_handle"));
    if (traits == 0 || handle == 0) return false;
    // std::coroutine_traits<R, Params...>: a member function's object first, as an lvalue
    // reference to its class, const for a const member function.
    TArg args[32] = {};
    u32 count = 0;
    args[count].kind = ArgKind::Type;
    args[count++].type = ft.a;
    if (t->lambda_count == 0 && t->cls != 0 && !has_specifier(s, member_declaration(s, t->function, t->body_inst), Kw::static_)) {
        QualType cls = t->this_type != 0 ? t->this_type : type_record(s, tag_key(s, t->cls), 0);
        args[count].kind = ArgKind::Type;
        args[count++].type = type_reference(s, t->is_const ? add_quals(s, cls, kQualConst) : cls, false);
    }
    for (u32 i = 0; i < ft.c; ++i) {
        args[count].kind = ArgKind::Type;
        args[count++].type = s->type_lists.data[ft.b + i];
    }
    u32 tok = p->decls.data[t->function].tok;
    QualType traits_type = apply_template(s, template_key(s, traits), 0, args, count, tok);
    u32 promise_decl = 0;
    u32 promise_inst = 0;
    if (traits_type == 0 || is_unresolved(s, traits_type) || !class_member(s, traits_type, str_lit("promise_type"), &promise_decl, &promise_inst)) return false;
    QualType promise = decl_type(s, promise_decl, promise_inst);
    if (promise == 0 || is_unresolved(s, promise) || canonical_type(s, promise).kind != TypeKind::Record) return false;
    out->promise = canonical(s, promise) & ~kQualMask;
    TArg promise_arg = {};
    promise_arg.kind = ArgKind::Type;
    promise_arg.type = out->promise;
    out->handle = apply_template(s, template_key(s, handle), 0, &promise_arg, 1, tok);
    if (out->handle == 0 || is_unresolved(s, out->handle)) return false;
    Expr self = lvalue(out->promise);
    u32 function = t->function;
    if (!co_member_call(s, function, self, str_lit("get_return_object"), 0, nullptr, 0, &out->get_return_object, &out->returned) ||
        !co_member_call(s, function, self, str_lit("initial_suspend"), 0, nullptr, 0, &out->initial_suspend, &out->initial) ||
        !co_member_call(s, function, self, str_lit("final_suspend"), 0, nullptr, 0, &out->final_suspend, &out->final)) {
        return false;
    }
    Expr ignored = {};
    if (co_has_member(s, out->promise, str_lit("return_void")) &&
        !co_member_call(s, function, self, str_lit("return_void"), 0, nullptr, 0, &out->return_void, &ignored)) {
        return false;
    }
    if (!co_member_call(s, function, self, str_lit("unhandled_exception"), 0, nullptr, 0, &out->unhandled_exception, &ignored)) return false;
    return true;
}

bool coroutine_allocation(Typer* t, const Coroutine& co, const Expr* args, u32 count, CoCall* out, u32* used) {
    Sema* s = t->s;
    *out = {};
    *used = 0;
    const Type c = canonical_type(s, co.promise);
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || lookup_in_class(s, c.a, c.d, kNameOperatorNew, &found, &inst, &why, 0) != Found::Yes) return true;
    Expr self = lvalue(co.promise);
    Expr result = {};
    if (count > 1 && co_member_call(s, t->function, self, Str{}, kNameOperatorNew, args, count, out, &result)) {
        *used = count;
        return true;
    }
    *out = {};
    if (count == 0 || !co_member_call(s, t->function, self, Str{}, kNameOperatorNew, args, 1, out, &result)) return false;
    *used = 1;
    return true;
}

bool coroutine_deallocation(Typer* t, const Coroutine& co, CoCall* out, bool* sized) {
    Sema* s = t->s;
    *out = {};
    *sized = true;
    const Type c = canonical_type(s, co.promise);
    u32 found = 0;
    u32 inst = 0;
    Why why = Why::None;
    if (c.kind != TypeKind::Record || lookup_in_class(s, c.a, c.d, kNameOperatorDelete, &found, &inst, &why, 0) != Found::Yes) return true;
    Expr self = lvalue(co.promise);
    Expr args[2] = {prvalue(type_pointer(s, type_builtin(s, Builtin::Void))), prvalue(type_builtin(s, Builtin::ULongLong))};
    Expr result = {};
    if (co_member_call(s, t->function, self, Str{}, kNameOperatorDelete, args, 2, out, &result)) return true;
    *out = {};
    *sized = false;
    return co_member_call(s, t->function, self, Str{}, kNameOperatorDelete, args, 1, out, &result);
}

bool coroutine_await(Typer* t, const Coroutine& co, Expr operand, u32 how, CoAwait* out) {
    Sema* s = t->s;
    *out = {};
    u32 function = t->function;
    if (operand.type == 0 || is_unresolved(s, operand.type)) return false;
    Expr self = lvalue(co.promise);
    Expr value = operand;
    // (By yield_value for a co_yield; by await_transform for a co_await, where the promise has one.)
    Str transform = how == 1 ? str_lit("yield_value") : how == 0 && co_has_member(s, co.promise, str_lit("await_transform")) ? str_lit("await_transform") : Str{};
    if (transform.len != 0) {
        if (!co_member_call(s, function, self, transform, 0, &operand, 1, &out->transform, &value)) return false;
        out->transformed = value;
    }
    // (A member operator co_await of what that gives.)
    if (canonical_type(s, value.type).kind == TypeKind::Record) {
        const Type vc = canonical_type(s, value.type);
        u32 found = 0;
        u32 found_inst = 0;
        Why why = Why::None;
        if (lookup_in_class(s, vc.a, vc.d, kNameOperatorCoAwait, &found, &found_inst, &why, 0) == Found::Yes) {
            if (!co_member_call(s, function, value, Str{}, kNameOperatorCoAwait, nullptr, 0, &out->operator_co_await, &value)) return false;
        }
    }
    out->awaiter = value;
    if (canonical_type(s, value.type).kind != TypeKind::Record) return false;
    // Its members are called on it as an lvalue: the temporary a prvalue is.
    Expr awaiter = lvalue(value.type);
    Expr ready = {};
    if (!co_member_call(s, function, awaiter, str_lit("await_ready"), 0, nullptr, 0, &out->ready, &ready)) return false;
    Expr handle = prvalue(co.handle);
    Expr suspended = {};
    if (!co_member_call(s, function, awaiter, str_lit("await_suspend"), 0, &handle, 1, &out->suspend, &suspended)) return false;
    QualType suspend_type = decl_type(s, out->suspend.fn, out->suspend.inst);
    if (suspend_type == 0 || is_unresolved(s, suspend_type)) return false;
    const Type st = canonical_type(s, suspend_type);
    if (st.kind != TypeKind::Function || st.c != 1) return false;
    QualType taken = s->type_lists.data[st.b];
    const Type tc = canonical_type(s, taken);
    if (tc.kind == TypeKind::LValueRef || tc.kind == TypeKind::RValueRef) taken = tc.a;
    out->handle_type = canonical(s, taken) & ~kQualMask;
    Expr address = prvalue(type_pointer(s, type_builtin(s, Builtin::Void)));
    Expr made = {};
    if (!co_member_call(s, function, lvalue(out->handle_type), str_lit("from_address"), 0, &address, 1, &out->from_address, &made)) return false;
    const Type sc = canonical_type(s, suspended.type);
    if (sc.kind == TypeKind::Builtin && sc.builtin == Builtin::Void) {
        out->suspend_returns = kAwaitSuspendVoid;
    } else if (sc.kind == TypeKind::Builtin && sc.builtin == Builtin::Bool) {
        out->suspend_returns = kAwaitSuspendBool;
    } else if (sc.kind == TypeKind::Record) {
        out->suspend_returns = kAwaitSuspendHandle;
        out->suspend_result = suspended;
        Expr pointer = {};
        if (!co_member_call(s, function, lvalue(suspended.type), str_lit("address"), 0, nullptr, 0, &out->address, &pointer)) return false;
    } else {
        return false;
    }
    if (!co_member_call(s, function, awaiter, str_lit("await_resume"), 0, nullptr, 0, &out->resume, &out->result)) return false;
    return true;
}

bool body_co_await(Typer* t, u32 node, CoAwait* out) {
    Sema* s = t->s;
    const Node& n = s->p->nodes.data[node];
    *out = {};
    if ((n.kind != NodeKind::CoAwait && n.kind != NodeKind::CoYield) || n.first == 0) return false;
    Coroutine co = {};
    if (!body_coroutine(t, &co)) return false;
    // ("co_yield {a, b};": a list, given to yield_value.)
    Expr operand = s->p->nodes.data[n.first].kind == NodeKind::InitList ? list_argument(t, n.first, 0) : type_expr(t, n.first, 0);
    return coroutine_await(t, co, operand, n.kind == NodeKind::CoYield ? 1 : 0, out);
}

bool body_co_return(Typer* t, u32 node, CoCall* out) {
    Sema* s = t->s;
    const Node& n = s->p->nodes.data[node];
    *out = {};
    if (n.kind != NodeKind::CoReturn) return false;
    Coroutine co = {};
    if (!body_coroutine(t, &co)) return false;
    Expr operand = n.first != 0 ? type_expr(t, n.first, 0) : Expr{};
    if (n.first != 0 && (operand.type == 0 || is_unresolved(s, operand.type))) return false;
    const Type oc = n.first != 0 ? canonical_type(s, operand.type) : Type{};
    if (n.first == 0 || (oc.kind == TypeKind::Builtin && oc.builtin == Builtin::Void)) {
        *out = co.return_void;
        return out->fn != 0;
    }
    Expr ignored = {};
    return co_member_call(s, t->function, lvalue(co.promise), str_lit("return_value"), 0, &operand, 1, out, &ignored);
}

static QualType deduce_return(Sema* s, u32 fn, u32 inst, bool as_decltype, QualType written);

// The class std::<name> the standard library declares (strong_ordering, partial_ordering); 0 if
// it is not declared.
QualType std_ordering(Sema* s, Str name) {
    const Parser* p = s->p;
    StrId std_name = {};
    StrId ordering_name = {};
    if (!strtab_find(&p->pp->session->idents, str_lit("std"), &std_name) || !strtab_find(&p->pp->session->idents, name, &ordering_name)) return 0;
    u32 global = 1;
    const u32* space = p->names.find((u64{global} << 32) | std_name.value);
    u32 ns = space != nullptr ? *space : 0;
    while (ns != 0 && p->decls.data[ns].kind != DeclKind::Namespace) ns = p->decls.data[ns].prev_named;
    const u32* found = ns != 0 && p->decls.data[ns].own_scope != 0 ? p->names.find((u64{p->decls.data[ns].own_scope} << 32) | ordering_name.value) : nullptr;
    u32 cls = found != nullptr ? *found : 0;
    while (cls != 0 && p->decls.data[cls].kind != DeclKind::Class) cls = p->decls.data[cls].prev_named;
    return cls != 0 ? type_record(s, tag_key(s, cls), 0) : 0;
}

// What "a <=> b" of two const lvalues of class `type` gives, where that is a comparison
// category: 0 for std::strong_ordering, 1 for std::weak_ordering, 2 for std::partial_ordering;
// -1 where it is none of them or not told.
static int class_ordering(Sema* s, u32 fn, QualType type) {
    Expr operands[2] = {};
    for (Expr& e : operands) {
        e.type = (canonical(s, type) & ~kQualMask) | kQualConst;
        e.category = kLvalue;
    }
    OverloadResult r = resolve_operator(s, fn, kNameOperatorTok + static_cast<u32>(Tok::Spaceship), operands, 2, false);
    if (r.kind != Overload::Chosen || r.value.type == 0) return -1;
    QualType got = canonical(s, r.value.type) & ~kQualMask;
    const Str names[3] = {str_lit("strong_ordering"), str_lit("weak_ordering"), str_lit("partial_ordering")};
    for (int i = 0; i < 3; ++i) {
        QualType category = std_ordering(s, names[i]);
        if (category != 0 && (canonical(s, category) & ~kQualMask) == got) return i;
    }
    return -1;
}

// What "auto operator<=>(...) const = default;" returns, for a class (of no class template, or
// in `inst`, the instance of one it is written in) with no bases whose members are numbers,
// enums, pointers, classes compared by an operator<=> that gives a comparison category, and
// arrays of those: the common comparison category of the members' ([class.spaceship]/2),
// std::strong_ordering where all are, std::partial_ordering if any is (a floating number is),
// else std::weak_ordering. 0 for any other.
static QualType defaulted_ordering(Sema* s, u32 fn, u32 inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    const DeclSyntax* fx = syntax_or_null(s, fn);
    if (d.name != kNameOperatorTok + static_cast<u32>(Tok::Spaceship) || fx == nullptr || !(fx->extra & kSyntaxDefaulted) || (fx->extra & kSyntaxDeleted)) return 0;
    u32 cls = d.parent;
    while (cls != 0 && p->decls.data[cls].kind != DeclKind::Class) cls = p->decls.data[cls].parent;
    if (cls == 0) return 0;
    if (inst == 0 && ((p->decls.data[cls].flags & (kDeclTemplated | kDeclSpecialization)) || decl_is_dependent(s, cls))) return 0;
    Why why = Why::None;
    const RecordLayout* layout = layout_of(s, cls, inst, &why);
    if (layout == nullptr || layout->base_count != 0 || (layout->flags & kLayoutUnion)) return 0;
    int category = 0;  // 0 strong, 1 weak, 2 partial
    for (u32 i = 0; i < layout->field_count; ++i) {
        u32 field = s->field_decls.data[layout->first_field + i];
        QualType type = p->decls.data[field].kind == DeclKind::Field ? decl_type(s, field, inst) : 0;
        if (type == 0 || is_unresolved(s, type)) return 0;
        Type c = canonical_type(s, type);
        // (An array: compared element by element, so as its elements are.)
        for (u32 steps = 0; c.kind == TypeKind::Array && steps < 8; ++steps) {
            type = c.a;
            c = canonical_type(s, type);
        }
        if (c.kind == TypeKind::Builtin && is_floating(c.builtin)) {
            category = 2;
        } else if (c.kind == TypeKind::Record) {
            int own = class_ordering(s, fn, type);
            if (own < 0) return 0;
            category = max_of(category, own);
        } else if (!(c.kind == TypeKind::Enum || c.kind == TypeKind::Pointer || (c.kind == TypeKind::Builtin && builtin_is_integer(c.builtin)))) {
            return 0;
        }
    }
    return std_ordering(s, category == 2 ? str_lit("partial_ordering") : category == 1 ? str_lit("weak_ordering") : str_lit("strong_ordering"));
}

QualType deduced_return(Sema* s, u32 fn, u32 inst, bool as_decltype, QualType written) {
    if (QualType ordering = defaulted_ordering(s, fn, inst); ordering != 0) return ordering;
    // Kept, beside what lambdas return: worked out once, and 0 while it is being worked out
    // (a function that calls itself before its first return).
    u64 key = hash_u64((u64{inst} << 32) | fn) ^ 0xD1B54A32D192ED03ull;
    if (const QualType* known = s->closure_results.find(key)) return *known;
    // (The same function in an instance with the same arguments, being worked out further out:
    // "const auto& Get() const& { return const_cast<T&>(*this).Get<N>(); }", whose call
    // deduction looks at again. Not known here, and not kept.)
    for (u32 i = 0; i < s->returns_deducing_count; ++i) {
        const Entity& outer = s->returns_deducing[i];
        if (outer.decl != fn || inst == 0 || outer.inst == 0) continue;
        const Inst& a = s->insts.data[outer.inst];
        const Inst& b = s->insts.data[inst];
        if (a.tmpl == b.tmpl && a.parent == b.parent && a.bind_count == b.bind_count && a.arg_count == b.arg_count &&
            same_args(s, s->targs.data + a.first_bind, a.bind_count, s->targs.data + b.first_bind, b.bind_count) &&
            same_args(s, s->targs.data + a.first_arg, a.arg_count, s->targs.data + b.first_arg, b.arg_count)) {
            return 0;
        }
    }
    // (Deeper than is kept: worked out as before, unwatched.)
    bool kept = s->returns_deducing_count < kMaxReturnsDeducing;
    if (kept) s->returns_deducing[s->returns_deducing_count++] = Entity{fn, inst};
    s->closure_results.put(key, 0);
    ++s->report_muted;  // (the body is typed to know what a candidate returns, which clang does not ask until one is chosen)
    QualType result = deduce_return(s, fn, inst, as_decltype, written);
    --s->report_muted;
    if (kept) --s->returns_deducing_count;
    s->closure_results.put(key, result);
    return result;
}

static QualType deduce_return(Sema* s, u32 fn, u32 inst, bool as_decltype, QualType written) {
    const Parser* p = s->p;
    u32 definition = function_definition(s, fn, inst);
    u32 body = definition != 0 ? p->decls.data[definition].init : 0;
    if (body == 0) {
        // A deleted one, "auto operator+(FUdpMessagingTime Other) const = delete;": no call of it
        // is made, so what it returns is never asked; taken as void, for overload resolution to
        // judge it by its parameters.
        const DeclSyntax* sx = syntax_or_null(s, fn);
        if (sx != nullptr && (sx->extra & kSyntaxDeleted)) return type_builtin(s, Builtin::Void);
    }
    if (body == 0 || p->nodes.data[body].kind != NodeKind::Body) return 0;
    u32 block = 0;
    for (u32 child = p->nodes.data[body].first; child != 0; child = p->nodes.data[child].next) {
        if (p->nodes.data[child].kind != NodeKind::MemInit) block = child;
    }
    if (block == 0) return 0;
    Typer t = {};
    if (inst != 0) {
        typer_begin_inst(s, &t, definition, inst);
    } else {
        typer_begin_body(s, &t, definition);
    }
    if (t.in_template) return 0;
    bool found = false;
    u32 value = first_return(s, t.env, block, &found, 0);
    if (value == 0) return type_builtin(s, Builtin::Void);
    while (p->nodes.data[value].kind == NodeKind::Paren && p->nodes.data[value].first != 0 && !as_decltype) value = p->nodes.data[value].first;
    Expr e = type_expr(&t, value, 0);
    if (e.type == 0 || is_unresolved(s, e.type)) return 0;
    QualType type = canonical(s, e.type);
    const Type c = type_of(s, type);
    const Type around = type_of(s, written);
    if (around.kind == TypeKind::LValueRef || around.kind == TypeKind::RValueRef) {
        // "auto&" and "const auto&" refer to the value as it is, qualifiers kept; "auto&&" too,
        // as an rvalue reference unless the value is an lvalue.
        bool rvalue = around.kind == TypeKind::RValueRef && e.category != kLvalue;
        return type_reference(s, type | qt_quals(around.a), rvalue);
    }
    if (around.kind == TypeKind::Pointer) {
        // "auto*" and "const auto*": a pointer the value decays to, what it points at qualified as written.
        QualType decayed = c.kind == TypeKind::Array      ? type_pointer(s, c.a)
                           : c.kind == TypeKind::Function ? type_pointer(s, type & ~kQualMask)
                                                          : type & ~kQualMask;
        const Type d = type_of(s, decayed);
        if (d.kind != TypeKind::Pointer) return 0;
        return type_pointer(s, canonical(s, d.a) | qt_quals(around.a));
    }
    if (as_decltype) {
        // (A name or a member not in parentheses is its declared type, which is not worked out here.)
        NodeKind returned = p->nodes.data[value].kind;
        if (returned == NodeKind::Name) {
            // (A variable or parameter: its declared type, "decltype(auto) f(T& a) { return a; }" a T&.)
            u32 named = p->nodes.data[value].ref;
            DeclKind kind = named != 0 ? p->decls.data[named].kind : DeclKind::Var;
            // (A data member named alone, "decltype(auto) operator*() const { return x; }": its declared type.)
            if (named != 0 && kind == DeclKind::Field && !(p->decls.data[named].flags & kDeclPack)) return declared_type_of_name(&t, p->nodes.data[value]);
            if (named == 0 || (kind != DeclKind::Var && kind != DeclKind::Param) || (p->decls.data[named].flags & kDeclPack)) return 0;
            QualType declared = expr_decl_type(s, named, inst);
            // (A local declared with auto, "auto t = *this; return t;": as the body deduces it.)
            if ((declared == 0 || is_unresolved(s, declared)) && kind == DeclKind::Var && (p->decls.data[named].flags & kDeclLocal)) declared = body_auto_type(&t, named);
            return declared != 0 && !is_unresolved(s, declared) ? declared : 0;
        }
        if (returned == NodeKind::Member) {
            // (A data member, "return InValue.X;": its declared type.)
            return declared_type_of_name(&t, p->nodes.data[value]);
        }
        if (e.category == kLvalue) return type_reference(s, type, false);
        if (e.category != kPrvalue) return type_reference(s, type, true);
        return c.kind == TypeKind::Record ? type : type & ~kQualMask;
    }
    if (c.kind == TypeKind::Array) return type_pointer(s, c.a);
    if (c.kind == TypeKind::Function) return type_pointer(s, type & ~kQualMask);
    return type & ~kQualMask;
}

bool declares_comma_operator(Sema* s) {
    if (s->comma_operators == 0) {
        s->comma_operators = 1;
        const Parser* p = s->p;
        u32 comma = kNameOperatorTok + static_cast<u32>(Tok::Comma);
        for (u32 decl = 1; decl < p->decls.count && s->comma_operators == 1; ++decl) {
            if (p->decls.data[decl].name == comma) s->comma_operators = 2;
        }
    }
    return s->comma_operators == 2;
}

QualType body_auto_type(Typer* t, u32 decl) {
    Sema* s = t->s;
    QualType whole = decltype_auto_variable(t, decl, 0);
    if (whole != 0) return whole;
    QualType made = deduced_class_variable(t, decl, 0);
    if (made != 0) return made;
    if (QualType list = auto_list_variable(t, decl); list != 0) return list;
    Expr e = auto_variable(t, decl, 0);
    if (e.type == 0 || is_unresolved(s, e.type)) return 0;
    Tok op = Tok::None;
    if (!simple_declarator(s, decl, &op)) {
        u32 star_quals[8] = {};
        u32 stars = 0;
        Tok ref = Tok::None;
        Tok array_op = Tok::None;
        if (paren_array_declarator(s, decl, &array_op)) {
            // (What the initializer is, or a reference to it: its array type is the bound written.)
            const Type c = canonical_type(s, e.type);
            if (array_op == Tok::Star) return c.kind == TypeKind::Pointer && canonical_type(s, c.a).kind == TypeKind::Array ? e.type : 0;
            if (c.kind != TypeKind::Array) return 0;
            return type_reference(s, e.type, array_op == Tok::AmpAmp);
        }
        if (!pointer_declarator(s, decl, star_quals, &stars, &ref)) return canonical_type(s, e.type).kind == TypeKind::MemberPointer ? e.type : 0;
        return ref == Tok::None ? e.type : type_reference(s, e.type, ref == Tok::AmpAmp);
    }
    if (op == Tok::Amp) return type_reference(s, e.type, false);
    if (op == Tok::AmpAmp) {
        // "auto&& x = init;" refers to an lvalue as "auto&" does, and to anything else as an rvalue.
        return type_reference(s, e.type, auto_source(t, decl, 0).category != kLvalue);
    }
    return e.type;
}

u32 body_arrow_function(Sema* s, QualType cls, u32* inst) {
    const Type c = canonical_type(s, cls);
    if (c.kind != TypeKind::Record) return 0;
    u32 found = 0;
    Why why = Why::None;
    if (lookup_in_class(s, c.a, c.d, kNameOperatorTok + static_cast<u32>(Tok::Arrow), &found, inst, &why, 0) != Found::Yes) return 0;
    base_functions_of_using(s, &found, inst);
    bool certain = false;
    u32 fn = pick_arrow(s, found, inst, qt_quals(canonical(s, cls)), &certain);
    if (fn == 0 || !certain) return 0;
    want_body(s, fn, *inst);
    return fn;
}

bool body_builtin_comma(Typer* t, u32 node) {
    if (type_expr(t, node, 0).type == 0) return false;
    const u64* chosen = t->s->callees.find(node_key(t, node));
    return chosen != nullptr && *chosen == ((u64{0xFFFFFFFFu} << 32) | kWhyNone);
}

u32 body_call_why(Typer* t, u32 node) {
    bool typed = type_expr(t, node, 0).type != 0;
    const u64* chosen = t->s->callees.find(node_key(t, node));
    if (chosen != nullptr && (*chosen >> 32) == 0xFFFFFFFFu && static_cast<u32>(*chosen) != kWhyNone) return static_cast<u32>(*chosen);
    return typed ? u32{kWhyNone} : u32{kWhyArgument};
}

u32 body_capture_mode(Sema* s, u32 lambda, u32 name) { return capture_mode(s, lambda, name); }

bool body_variable_instance(Typer* t, u32 node, u32* pattern, u32* inst) { return variable_instance(t, t->s->p->nodes.data[node], pattern, inst); }

QualType body_closure_result(Typer* t, u32 lambda) { return closure_result(t, lambda); }

QualType common_type_of(Sema* s, QualType a, QualType b) {
    if (a == 0 || b == 0 || is_unresolved(s, a) || is_unresolved(s, b)) return 0;
    Expr values[2] = {expr_of_declared(s, a, false), expr_of_declared(s, b, false)};
    for (Expr& value : values) {
        if (value.type == 0) return 0;
        // Decayed: a value of the type, an array or a function as a pointer.
        const Type c = canonical_type(s, value.type);
        QualType plain = canonical(s, value.type) & ~kQualMask;
        if (c.kind == TypeKind::Array) plain = type_pointer(s, c.a);
        if (c.kind == TypeKind::Function) plain = type_pointer(s, plain);
        value = prvalue(plain);
    }
    bool invalid = false;
    Expr common = conditional_of(s, values[0], values[1], &invalid);
    if (common.type == 0) return 0;
    const Type c = canonical_type(s, common.type);
    return c.kind == TypeKind::Record ? canonical(s, common.type) & ~kQualMask : canonical(s, common.type) & ~kQualMask;
}

int invocable_with(Sema* s, QualType callable, const QualType* args, u32 argc, QualType* result) {
    if (callable == 0 || is_unresolved(s, callable) || argc > kMaxCallArgs) return -1;
    Expr given[kMaxCallArgs] = {};
    for (u32 i = 0; i < argc; ++i) {
        if (args[i] == 0 || is_unresolved(s, args[i])) return -1;
        given[i] = expr_of_declared(s, args[i], false);
        if (given[i].type == 0) return -1;
    }
    Expr object = expr_of_declared(s, callable, false);
    if (object.type == 0) return -1;
    Type c = canonical_type(s, object.type);
    QualType function = 0;
    u32 required = ~0u;  // of a lambda: how many arguments it needs, its parameters' defaults left
    if (c.kind == TypeKind::Pointer && canonical_type(s, c.a).kind == TypeKind::Function) {
        function = canonical(s, c.a);
    } else if (c.kind == TypeKind::Function) {
        function = canonical(s, object.type);
    } else if (c.kind == TypeKind::Closure) {
        // ("[&](const FVector2D& Pos, bool bIsLocal = true)" is invocable with a FVector2D alone.)
        const Node& lambda = s->p->nodes.data[c.a];
        required = 0;
        u32 k = 0;
        for (u32 param = lambda.ref; param != 0 && k < lambda.op; param = s->p->decls.data[param].next, ++k) {
            if (s->p->decls.data[param].init == 0) required = k + 1;
        }
        if (lambda_pack_param(s, c.a) == 0 ? argc < required || argc > lambda.op : argc + 1 < required) return 0;
        Typer t = {};
        t.s = s;
        function = body_closure_function(&t, object.type, given, argc);
        if (function == 0) return -1;
    } else if (c.kind == TypeKind::Record) {
        u32 found = 0;
        u32 inst = 0;
        Why why = Why::None;
        Found has = lookup_in_class(s, c.a, c.d, kNameOperatorCall, &found, &inst, &why, 0);
        if (has == Found::No) {
            // No operator(): a conversion to a pointer to a function makes it callable, as the
            // function it gives is, [over.call.object].
            Expr converted = {};
            int by_conversion = class_scalar_conversion(s, object, false, &converted);
            if (by_conversion != 1) return by_conversion == 0 ? 0 : -1;
            const Type target = converted.type != 0 && !is_unresolved(s, converted.type) ? canonical_type(s, converted.type) : Type{};
            if (target.kind != TypeKind::Pointer || canonical_type(s, target.a).kind != TypeKind::Function) return 0;
            function = canonical(s, target.a);
        } else {
            if (has != Found::Yes) return -1;
            OverloadResult r = resolve_call(s, 0, found, kNameOperatorCall, inst, &object, given, argc, false, nullptr, 0);
            if (r.kind == Overload::None) return 0;
            if (r.kind != Overload::Chosen || r.value.type == 0) return -1;
            *result = r.value.category == kPrvalue ? r.value.type : type_reference(s, r.value.type, r.value.category == kXvalue);
            return 1;
        }
    } else if (c.kind == TypeKind::Builtin || c.kind == TypeKind::Enum || c.kind == TypeKind::Array || c.kind == TypeKind::Pointer) {
        return 0;
    } else {
        return -1;
    }
    const Type ft = canonical_type(s, function);
    if (ft.kind != TypeKind::Function) return -1;
    if (argc < (required < ft.c ? required : ft.c) || (argc > ft.c && !(ft.flags & (kTypeVariadic | kTypeNoProto)))) return 0;
    for (u32 i = 0; i < ft.c && i < argc; ++i) {
        int converts = expr_converts(s, given[i], s->type_lists.data[ft.b + i]);
        if (converts != 1) return converts;
    }
    *result = ft.a;
    return 1;
}

// Whether lambda `inner`, written in lambda `outer`, names a parameter of outer or a variable
// declared in outer before it with "auto" or "decltype": what it is typed with may depend on the
// types outer's "auto" parameters have.
static bool names_generic(Sema* s, u32 inner, u32 outer) {
    const Parser* p = s->p;
    const Node& in = p->nodes.data[inner];
    const Node& out = p->nodes.data[outer];
    if (in.last == 0 || out.last == 0) return true;
    u32 end = skip_group(s, p->nodes.data[in.last].tok, p->toks.count);
    u32 outer_body = p->nodes.data[out.last].tok;
    for (u32 tok = in.tok; tok < end; ++tok) {
        u32 named = p->tok_ref.data[tok];
        if (named == 0) continue;
        const Decl& d = p->decls.data[named];
        for (u32 param = out.ref, k = 0; param != 0 && k < out.op; param = p->decls.data[param].next, ++k) {
            if (param != named) continue;
            // (One whose type the "auto" parameters do not make, "const int32 InTag": as it is.)
            QualType type = expr_decl_type(s, param, 0);
            if (type == 0 || is_unresolved(s, type)) return true;
        }
        if ((d.kind == DeclKind::Var || d.kind == DeclKind::Decomposition || d.kind == DeclKind::Binding) && (d.flags & kDeclLocal) && d.tok > outer_body && d.tok < in.tok) {
            QualType type = expr_decl_type(s, named, 0);
            if (type == 0 || is_unresolved(s, type)) return true;
        }
    }
    return false;
}

// The typer where the lambda `closure` is the class of is written.
static bool closure_site(Sema* s, Typer* there, QualType closure) {
    const Type c = canonical_type(s, closure);
    const u64* site = c.kind == TypeKind::Closure ? s->lambda_functions.find(c.a) : nullptr;
    if (site == nullptr) return false;
    *there = {};
    there->s = s;
    if (c.d != 0) {
        typer_begin_inst(s, there, static_cast<u32>(*site & 0xFFFFFFFFu), c.d);
    } else {
        typer_begin_body(s, there, static_cast<u32>(*site & 0xFFFFFFFFu));
    }
    // The lambdas it is inside, outermost first.
    u32 chain[8] = {};
    u32 count = 0;
    for (u32 outer = static_cast<u32>(*site >> 32); outer != 0;) {
        if (count == 8) return false;
        chain[count++] = outer;
        const u64* next = s->lambda_functions.find(outer);
        outer = next != nullptr ? static_cast<u32>(*next >> 32) : 0;
    }
    for (u32 i = count; i-- > 0;) there->lambdas[there->lambda_count++] = chain[i];
    // (Written inside a lambda with "auto" parameters: the types they had there.)
    if (c.b != 0) {
        const ClosureBind& bind = s->closure_bind_list.data[c.b - 1];
        there->auto_count = bind.count;
        for (u32 i = 0; i < bind.count; ++i) {
            there->auto_params[i] = bind.params[i];
            there->auto_types[i] = bind.types[i];
            there->auto_variants[i] = bind.variants[i];
        }
        there->variant = bind.variant;
        there->pack_at = bind.pack_at;
    }
    return true;
}

// A lambda's parameter pack whose type expands a template parameter pack of the function it is
// written in, "[](ArgsType... Args)": the type of each of its parameters, as `env` has that
// pack. False if it names no such pack, or that pack has no argument there.
static bool lambda_pack_types(Sema* s, u32 param, Env env, QualType* out, u32 cap, u32* count) {
    const DeclSyntax* sx = syntax_or_null(s, param);
    if (sx == nullptr || env.inst == 0) return false;
    u32 ellipsis = 0;
    for (u32 tok = sx->spec_first; tok < sx->decl_end && ellipsis == 0; ++tok) {
        if (tok_is(s, tok, Tok::Ellipsis)) ellipsis = tok;
    }
    if (ellipsis <= sx->spec_first) return false;
    u32 packs[8] = {};
    u32 found = 0;
    u32 n = 0;
    if (!find_packs(s, sx->spec_first, ellipsis, env, packs, 8, &found, &n) || found == 0 || n > cap) return false;
    for (u32 i = 0; i < n; ++i) {
        pack_begin(s, packs, found, env, i);
        QualType type = read_type_id(s, sx->spec_first, ellipsis, env);
        pack_end(s, found);
        if (type == 0 || is_unresolved(s, type)) return false;
        out[i] = type;
    }
    *count = n;
    return true;
}

QualType body_closure_function(Typer* t, QualType closure, const Expr* args, u32 argc) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Type c = canonical_type(s, closure);
    if (c.kind != TypeKind::Closure || argc > kMaxCallArgs) return 0;
    const Node n = p->nodes.data[c.a];
    // (Template arguments written for the call, "f.operator()<T>()": kept for its result.)
    TArg explicit_types[kMaxExplicitOwn] = {};
    u32 explicit_count = s->explicit_own_count;
    for (u32 i = 0; i < explicit_count; ++i) explicit_types[i] = s->explicit_own[i];
    s->explicit_own_count = 0;
    u32 pack = lambda_pack_param(s, c.a);
    // (Parameters with defaults may be left out, "[](auto& Old, FExpressionInput& New, uint32
    // OperationType = SUBSTRATE_MOVE_CONNECTION)" called with two.)
    u32 required = 0;
    for (u32 param = n.ref, i = 0; param != 0 && i < n.op; param = p->decls.data[param].next, ++i) {
        if (p->decls.data[param].init != 0) break;
        ++required;
    }
    if (pack == 0 ? argc > n.op || argc < required : argc + 1 < n.op) return 0;
    Typer there = {};
    // A lambda written directly in the one being typed: typed here, with that one's
    // parameters as this call of it has them ("[&](auto&&... V) { return [&](auto&&... W)
    // {...}(V...); }").
    const u64* site = s->lambda_functions.find(c.a);
    bool here = site != nullptr && t->lambda_count != 0 && static_cast<u32>(*site >> 32) == t->lambdas[t->lambda_count - 1] &&
                static_cast<u32>(*site & 0xFFFFFFFFu) == t->function;
    if (here) {
        there = *t;
        there.pack_at = 0;
    } else if (!closure_site(s, &there, closure)) {
        return 0;
    }
    // (Any other lambda inside one with "auto" parameters is followed where the types they had
    // where it was written are kept, closure_site: one call of that one, or several alike; or
    // where it names nothing whose type they make.)
    for (u32 i = 0; i < there.lambda_count && !here; ++i) {
        const Node& outer = p->nodes.data[there.lambdas[i]];
        for (u32 param = outer.ref, k = 0; param != 0 && k < outer.op; param = p->decls.data[param].next, ++k) {
            QualType type = expr_decl_type(s, param, there.body_inst != 0 ? there.env.inst : 0);
            bool bound = false;
            for (u32 b = 0; b < there.auto_count; ++b) bound = bound || there.auto_params[b] == param;
            if ((type == 0 || is_unresolved(s, type)) && !bound && names_generic(s, c.a, there.lambdas[i])) return 0;
        }
    }
    QualType params[kMaxCallArgs] = {};
    bool generic = false;
    u32 count = 0;
    u32 own[8] = {};
    u32 own_count = 0;
    TArg own_slots[8] = {};
    for (u32 param = n.ref, written = 0; param != 0 && written < n.op && count < kMaxCallArgs; param = p->decls.data[param].next, ++count, ++written) {
        if (param == pack) {
            // "auto&&... Values": one parameter for each argument left, as declared.
            generic = true;
            QualType expanded[kMaxCallArgs] = {};
            u32 expanded_count = 0;
            if (lambda_pack_types(s, param, there.env, expanded, kMaxCallArgs, &expanded_count)) {
                // ("ArgsType... Args": the types the enclosing template's pack has, with the
                // parameters after it, "const Ts&... In, const N& Next", after them.)
                u32 after = n.op - written - 1;
                if (count + expanded_count + after != argc) return 0;
                for (u32 k = 0; k < expanded_count; ++k) params[count++] = expanded[k];
                if (after == 0) break;
                --count;  // (the loop's step)
                continue;
            }
            if (n.op - written - 1 != 0) return 0;  // (one of its own that others follow: not deduced)
            for (; count < argc; ++count) {
                params[count] = auto_param_type(s, param, args[count]);
                if (params[count] == 0) return 0;
            }
            break;
        }
        QualType type = expr_decl_type(s, param, there.body_inst != 0 ? there.env.inst : 0);
        if ((type == 0 || is_unresolved(s, type)) && (there.auto_count != 0 || there.auto_pack != 0)) {
            // (Of a type that names the "auto" parameters of a lambda it is written in, "using
            // AT = decltype(Dummy); [&](const AT& V) {...}": read with the types they had there.)
            u32 pushed = bind_auto_subs(&there);
            QualType bound = decl_type_fresh(s, param, there.body_inst != 0 ? there.env.inst : 0);
            s->pack_subs.truncate(s->pack_subs.count - pushed);
            if (bound != 0 && !is_unresolved(s, bound)) {
                type = bound;
                generic = true;  // (given to closure_result, which reads none of them so)
            }
        }
        if (type == 0 || is_unresolved(s, type)) {
            generic = true;
            QualType declared = type;
            type = auto_param_type(s, param, args[count]);
            if (type == 0) {
                // Of a type that names template parameters of the lambda's own, "Base<C>&":
                // those are deduced from the argument, and it is read with them below.
                if (own_count == 0) {
                    own_count = lambda_own_params(s, c.a, own, 8);
                    // (Those written for the call, "L.template operator()<int>({}, p)", first.)
                    // (By the place each is written in, which may be one the parameters'
                    // types do not name: "[]<int N, typename T>(T v)".)
                    u32 written_params[8] = {};
                    u32 written_count = lambda_template_params(s, c.a, written_params, 8);
                    for (u32 i = 0; i < explicit_count && i < written_count; ++i) {
                        if (p->decls.data[written_params[i]].flags & kDeclPack) break;
                        for (u32 k = 0; k < own_count; ++k) {
                            if (own[k] == written_params[i]) own_slots[k] = explicit_types[i];
                        }
                    }
                    // (And from the parameters before it deduced as "auto" is, "const T* View"
                    // before "TArrayView<TStringView<T>> Search" given braces.)
                    u32 j = 0;
                    for (u32 before = n.ref; before != 0 && before != param && j < count; before = p->decls.data[before].next, ++j) {
                        if (args[j].type == 0 || before == pack) continue;
                        QualType before_type = expr_decl_type(s, before, there.body_inst != 0 ? there.env.inst : 0);
                        if (before_type == 0 || !is_unresolved(s, before_type)) continue;
                        // (Where it deduces nothing, the slots are left as they are.)
                        if (!deduce_own_params(s, own, own_count, before_type, &args[j], 0, own_slots)) continue;
                    }
                }
                if (own_count == 0 || declared == 0) return 0;
                // (An argument with no type, "{}", deduces nothing: its parameter is read with
                // what the others and the written arguments say.)
                // (Nor does one of a type the written arguments tell, "operator()<long>(5)" of
                // "(T v)": the argument converts to it.)
                if (args[count].type != 0 && !deduce_own_params(s, own, own_count, declared, &args[count], 0, own_slots) && explicit_count == 0) {
                    // (Where nothing the lambda takes fits that argument, "[]<class U>(const
                    // optional<U>&) {}(obj)" of a class that is no optional: no call, as a
                    // requirement asks.)
                    if (t->judging && !is_unresolved(s, args[count].type)) t->invalid = true;
                    return 0;
                }
            }
        }
        params[count] = type;
    }
    // (Every parameter, those left to their defaults too: the function's type is the lambda's.)
    if (count != argc && !(pack == 0 && count == n.op && argc >= required && argc < count)) return 0;
    if (own_count != 0) {
        u32 i = 0;
        for (u32 param = n.ref; param != 0 && i < count; param = p->decls.data[param].next, ++i) {
            if (params[i] != 0) continue;
            params[i] = own_param_type(s, param, there.env, own, own_slots, own_count);
            if (params[i] == 0) return 0;
        }
    }
    // ("[]<class T>()": a template, though its parameters' types are not its own.)
    u32 written_less = skip_group(s, n.tok, p->toks.count);
    if (written_less < p->toks.count && tok_is(s, written_less, Tok::Less)) generic = true;
    for (u32 i = 0; i < explicit_count; ++i) s->explicit_own[i] = explicit_types[i];
    s->explicit_own_count = explicit_count;
    QualType result = closure_result(&there, c.a, generic ? params : nullptr, count);
    s->explicit_own_count = 0;
    if (result == 0) return 0;
    return type_function(s, result, params, count, 0);
}

bool body_closure_member_call(Typer* t, u32 call, u32* object_node, TArg* explicit_types, u32* explicit_count) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[call];
    if (n.kind != NodeKind::Call || n.first == 0) return false;
    const Node& member = p->nodes.data[n.first];
    bool arrow = member.op == static_cast<u16>(Tok::Arrow);
    if (member.kind != NodeKind::Member || member.first == 0 || (member.op != static_cast<u16>(Tok::Period) && !arrow) || operator_name_at(s, member.tok) != kNameOperatorCall) {
        return false;
    }
    Expr closure = body_expr(t, member.first);
    if (arrow && closure.type != 0) {
        const Type pt = canonical_type(s, closure.type);
        closure.type = pt.kind == TypeKind::Pointer ? pt.a : 0;
    }
    if (closure.type == 0 || canonical_type(s, closure.type).kind != TypeKind::Closure) return false;
    if (!lambda_explicit_args(t, member, explicit_types, explicit_count)) return false;
    *object_node = member.first;
    return true;
}

bool body_closure_site(Sema* s, Typer* t, QualType closure) { return closure_site(s, t, closure); }

bool body_closure_begin(Sema* s, Typer* t, QualType closure, QualType function) {
    const Parser* p = s->p;
    const Type c = canonical_type(s, closure);
    const Type ft = canonical_type(s, function);
    if (!closure_site(s, t, closure) || ft.kind != TypeKind::Function || t->lambda_count == kMaxLambdaDepth) return false;
    const Node n = p->nodes.data[c.a];
    u32 pack = lambda_pack_param(s, c.a);
    if (pack == 0 ? ft.c != n.op : ft.c + 1 < n.op) return false;
    bool generic = pack != 0;
    for (u32 param = n.ref, i = 0; param != 0 && i < n.op; param = p->decls.data[param].next, ++i) {
        QualType type = expr_decl_type(s, param, t->body_inst != 0 ? t->env.inst : 0);
        if (type == 0 || is_unresolved(s, type)) generic = true;
    }
    u32 written_less = skip_group(s, n.tok, p->toks.count);
    if (written_less < p->toks.count && tok_is(s, written_less, Tok::Less)) generic = true;
    if (generic) {
        // (The same hash closure_result keeps this call's result under.)
        u64 variant = 0x9E3779B97F4A7C15ull ^ t->variant;
        for (u32 i = 0; i < ft.c; ++i) variant = hash_u64(variant ^ canonical(s, s->type_lists.data[ft.b + i]));
        variant = hash_u64(variant ^ ft.c);
        if (variant == 0) variant = 1;
        variant = explicit_variant(s, s->explicit_own, s->explicit_own_count, variant);
        // (A copy of the types: binding may push to the list they are in.)
        QualType bound[kMaxCallArgs] = {};
        for (u32 i = 0; i < ft.c && i < kMaxCallArgs; ++i) bound[i] = s->type_lists.data[ft.b + i];
        bind_auto_params(t, c.a, bound, variant, ft.c);
    }
    s->explicit_own_count = 0;
    return true;
}

// "__FUNCTION__" in a lambda in a variable's initializer, which no function is around, as clang-cl
// has it: the namespaces and classes the variable is in, then for each lambda "(anonymous
// class)::operator()", with its parameters' types for each but the innermost:
// "N::(anonymous class)::operator()(int)::(anonymous class)::operator()". Empty in a template or
// an unnamed namespace, whose names are spelled in ways not followed.
static Str initializer_lambda_name(Typer* t, Arena* arena) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (t->in_template || t->body_inst != 0) return Str{};
    u32 chain[32] = {};
    u32 depth = 0;
    for (u32 sc = p->decls.data[t->function].scope; sc > 1; sc = p->scopes.data[sc].parent) {
        u32 owner = p->scopes.data[sc].owner;
        ScopeKind kind = p->scopes.data[sc].kind;
        if ((kind != ScopeKind::Namespace && kind != ScopeKind::Class) || owner == 0 || depth == 32) return Str{};
        const Decl& od = p->decls.data[owner];
        if (od.flags & (kDeclInline | kDeclTemplated)) return Str{};
        if (od.name == 0 || od.name >= kNameSpecial || (kind == ScopeKind::Class && od.kind != DeclKind::Class)) return Str{};
        chain[depth++] = owner;
    }
    u64 start = arena->pos;
    auto put = [&](Str text) { std::memcpy(arena_push(arena, text.len, 1), text.data, text.len); };
    for (u32 i = depth; i > 0; --i) {
        put(ident_text(s, p->decls.data[chain[i - 1]].name));
        put(str_lit("::"));
    }
    bool ok = true;
    for (u32 i = 0; ok && i < t->lambda_count; ++i) {
        if (i != 0) put(str_lit("::"));
        put(str_lit("(anonymous class)::operator()"));
        if (i + 1 == t->lambda_count) break;
        const Node& ln = p->nodes.data[t->lambdas[i]];
        put(str_lit("("));
        u32 count = 0;
        for (u32 c = ln.ref; c != 0 && count < ln.op && ok; c = p->decls.data[c].next, ++count) {
            QualType type = decl_type(s, c, 0);
            ok = type != 0 && !is_unresolved(s, type);
            if (!ok) break;
            const Type ct = canonical_type(s, type);
            if (ct.kind == TypeKind::Array) type = type_pointer(s, ct.a);  // (as the parameter is adjusted)
            char printed[512];  // plain-data-ok: filled up to `len`
            u32 len = sema_print_type_cxx(s, type, printed, sizeof(printed));
            ok = len != 0 && len < sizeof(printed);
            if (count != 0) put(str_lit(", "));
            if (ok) put(Str{printed, len});
        }
        ok = ok && count == ln.op;
        put(str_lit(")"));
    }
    if (!ok) {
        arena_reset_to(arena, start);
        return Str{};
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

// "__FUNCTION__" in a lambda, as clang-cl has it: the function the lambdas are in, with its
// parameters' types, then for each lambda "::(anonymous class)::operator()", with its parameters'
// types for each but the innermost: "N::f(int)::(anonymous class)::operator()". (Types are
// printed as sema_print_type prints them, which is not always as clang prints them in a name: it
// prints them as they are written.) Empty if it is not one of the forms followed.
Str lambda_function_name(Typer* t, const Node& n, Arena* arena) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (t->function != 0 && p->decls.data[t->function].kind == DeclKind::Var) return initializer_lambda_name(t, arena);
    Typer outer = *t;
    outer.lambda_count = 0;
    if (function_name_type(&outer, n).type == 0) return Str{};
    u64 start = arena->pos;
    Str name = function_name_of(&outer, n, arena);
    if (name.len == 0) return Str{};
    {
        // (Without the "static " or "virtual " the function's own __FUNCTION__ has.)
        u32 owner = 0;
        Str prefix = {};
        u32 owner_inst = 0;
        bool placed = function_name_place(&outer, &owner, &prefix, &owner_inst);
        if (owner_inst != 0) {
            // (A lambda in a member of a class template's instance: its parameters' types are
            // not printed as clang prints them there.)
            arena_reset_to(arena, start);
            return Str{};
        }
        if (placed && prefix.len != 0 && name.len >= prefix.len) {
            char* text = reinterpret_cast<char*>(arena->base) + start;
            std::memmove(text, text + prefix.len, name.len - prefix.len);
            arena->pos -= prefix.len;
            name.len -= prefix.len;
        }
    }
    QualType fn_type = decl_type(s, t->function, 0);
    const Type ft = fn_type != 0 && !is_unresolved(s, fn_type) ? canonical_type(s, fn_type) : Type{};
    if (ft.kind != TypeKind::Function) {
        arena_reset_to(arena, start);
        return Str{};
    }
    // The parameters' types as declared (typedefs kept), from the declarations: the first of
    // its children (a lambda's in its body may follow them).
    u32 params[64] = {};
    u32 param_count = 0;
    for (u32 c = p->decls.data[t->function].first_child; c != 0 && param_count < 64 && param_count < ft.c; c = p->decls.data[c].next) {
        if (p->decls.data[c].kind == DeclKind::Param) params[param_count++] = c;
    }
    auto put_text = [&](Str text) { std::memcpy(arena_push(arena, text.len, 1), text.data, text.len); };
    auto starts = [](Str text, Str with) { return text.len >= with.len && std::memcmp(text.data, with.data, with.len) == 0; };
    auto put_params = [&](const u32* list, u32 count) -> bool {
        put_text(str_lit("("));
        for (u32 i = 0; i < count; ++i) {
            QualType type = decl_type(s, list[i], 0);
            if (type == 0 || is_unresolved(s, type)) return false;
            const Type c = canonical_type(s, type);
            if (c.kind == TypeKind::Array) type = type_pointer(s, c.a);  // (as the parameter is adjusted)
            if (i != 0) put_text(str_lit(", "));
            char raw[512] = {};
            u32 raw_len = sema_print_type_to(s, type, raw, sizeof(raw));
            if (raw_len == 0 || raw_len >= sizeof(raw)) return false;
            // (C's spelling "_Bool", where a name has C++'s.)
            Str printed = Str{raw, raw_len};
            char text[512] = {};
            u64 len = 0;
            for (u64 k = 0; k < printed.len && len < sizeof(text); ++k) {
                bool word_start = k == 0 || !(printed.data[k - 1] == '_' || (printed.data[k - 1] >= 'a' && printed.data[k - 1] <= 'z') || (printed.data[k - 1] >= 'A' && printed.data[k - 1] <= 'Z') ||
                                              (printed.data[k - 1] >= '0' && printed.data[k - 1] <= '9'));
                Str rest = Str{printed.data + k, printed.len - k};
                if (word_start && starts(rest, str_lit("_Bool"))) {
                    std::memcpy(text + len, "bool", 4);
                    len += 4;
                    k += 4;
                    continue;
                }
                text[len++] = printed.data[k];
            }
            if (len >= sizeof(text)) return false;
            put_text(Str{text, len});
        }
        put_text(str_lit(")"));
        return true;
    };
    bool ok = param_count == ft.c && put_params(params, param_count);
    for (u32 i = 0; ok && i < t->lambda_count; ++i) {
        put_text(str_lit("::(anonymous class)::operator()"));
        if (i + 1 == t->lambda_count) break;
        const Node& ln = p->nodes.data[t->lambdas[i]];
        u32 list[64] = {};
        u32 count = 0;
        for (u32 c = ln.ref; c != 0 && count < ln.op && count < 64; c = p->decls.data[c].next) list[count++] = c;
        ok = count == ln.op && put_params(list, count);
    }
    if (!ok) {
        arena_reset_to(arena, start);
        return Str{};
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

// "__PRETTY_FUNCTION__" as clang has it, for a function template's function declared in a
// namespace, with no parameters, whose template's parameters are each a type: the result type
// as written, the qualified name, "()", then each parameter's type, "R N::f() [T = X, U = Y]".
// Empty for any other function, whose name is spelled in ways not followed.
// A function that is no template's, in a namespace or a class that is none's, as clang names it: "void N::C::f(int *) const".
// Nothing for a constructor, a destructor, an operator, one with "...", or a type that does not print plainly.
static Str plain_pretty_function_text(Sema* s, u32 fn, Arena* arena) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[fn];
    // (An operator is named "operator[]", "operator()", "operator+".)
    const char* operator_text = d.name >= kNameSpecial ? operator_name_text(d.name) : nullptr;
    if (d.kind != DeclKind::Function || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclLambda | kDeclLocal)) || d.name == 0 ||
        (d.name >= kNameSpecial && operator_text == nullptr && d.name != kNameConstructor && d.name != kNameDestructor)) {
        return Str{};
    }
    bool structor = d.name == kNameConstructor || d.name == kNameDestructor;
    QualType type = decl_type(s, fn, 0);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || (ft.flags & (kTypeVariadic | kTypeVolatile | kTypeRefLValue | kTypeRefRValue)) || (!structor && (ft.a == 0 || is_unresolved(s, ft.a)))) return Str{};
    u32 chain[32] = {};
    u32 depth = 0;
    for (u32 sc = d.scope; sc > 1; sc = p->scopes.data[sc].parent) {
        u32 owner = p->scopes.data[sc].owner;
        ScopeKind kind = p->scopes.data[sc].kind;
        if ((kind != ScopeKind::Namespace && kind != ScopeKind::Class) || owner == 0 || depth == 32 || (p->decls.data[owner].flags & (kDeclInline | kDeclTemplated))) return Str{};
        if (kind == ScopeKind::Class && (p->decls.data[owner].kind != DeclKind::Class || p->decls.data[owner].name == 0 || p->decls.data[owner].name >= kNameSpecial)) return Str{};
        chain[depth++] = owner;
    }
    u64 start = arena->pos;
    auto put = [&](Str text) { std::memcpy(arena_push(arena, text.len, 1), text.data, text.len); };
    bool ok = true;
    auto put_type = [&](QualType t) {
        char printed[512];  // plain-data-ok: filled up to `len`
        u32 len = is_unresolved(s, t) ? 0 : sema_print_type_cxx(s, t, printed, sizeof(printed));
        bool good = len != 0 && len < sizeof(printed);
        for (u32 c = 0; c < len && good; ++c) good = printed[c] != '?' && printed[c] != '`';
        if (good) put(Str{printed, len});
        ok = ok && good;
    };
    // (A member says "static" or "virtual" first; one declared outside its class, "void C::f() {}", is looked up there.)
    bool member = d.scope > 1 && p->scopes.data[d.scope].kind == ScopeKind::Class;
    u32 declared = member ? member_declaration(s, fn, 0) : fn;
    if (declared == 0) return Str{};
    if (member && has_specifier(s, declared, Kw::static_)) put(str_lit("static "));
    if (member && has_specifier(s, declared, Kw::virtual_)) put(str_lit("virtual "));
    if (!structor) {
        put_type(ft.a);
        put(str_lit(" "));
    }
    for (u32 i = depth; i-- > 0;) {
        const Decl& scope = p->decls.data[chain[i]];
        put(scope.name == 0 || scope.name == kNameAnonNamespace ? str_lit("(anonymous namespace)") : ident_text(s, scope.name));
        put(str_lit("::"));
    }
    if (structor) {
        if (depth == 0 || p->scopes.data[d.scope].kind != ScopeKind::Class) return Str{};
        if (d.name == kNameDestructor) put(str_lit("~"));
        put(ident_text(s, p->decls.data[chain[0]].name));
    } else if (operator_text != nullptr) {
        put(str_lit("operator"));
        put(str_from_cstr(operator_text));
    } else {
        put(ident_text(s, d.name));
    }
    put(str_lit("("));
    for (u32 i = 0; i < ft.c; ++i) {
        if (i != 0) put(str_lit(", "));
        put_type(canonical(s, s->type_lists.data[ft.b + i]));
    }
    put(str_lit(")"));
    if (ft.flags & kTypeConst) put(str_lit(" const"));
    if (!ok) {
        arena_reset_to(arena, start);
        return Str{};
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

Str pretty_function_text(Sema* s, u32 fn, u32 inst, Arena* arena) {
    const Parser* p = s->p;
    if (fn != 0 && inst == 0) return plain_pretty_function_text(s, fn, arena);
    if (fn == 0 || inst == 0) return Str{};
    const Decl& d = p->decls.data[fn];
    const Inst in = s->insts.data[inst];
    if (d.kind != DeclKind::Function || !(d.flags & kDeclTemplated) || (d.flags & (kDeclSpecialization | kDeclLambda | kDeclLocal)) || d.name == 0 ||
        d.name >= kNameSpecial || in.parent != 0 || in.tmpl == 0 || p->decls.data[in.tmpl].kind != DeclKind::FunctionTemplate ||
        p->scopes.data[d.scope].kind != ScopeKind::Namespace || (in.flags & (kInstDependent | kInstRaw))) {
        return Str{};
    }
    QualType type = decl_type(s, fn, inst);
    const Type ft = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
    if (ft.kind != TypeKind::Function || ft.c != 0 || (ft.flags & kTypeVariadic)) return Str{};
    u32 params[16];  // plain-data-ok: template_params fills `count`
    u32 count = template_params(s, in.tmpl, params, 16);
    if (count == 0 || count != in.bind_count) return Str{};
    u32 named_params = 0;
    for (u32 i = 0; i < count; ++i) {
        const Decl& pd = p->decls.data[params[i]];
        if ((pd.flags & kDeclPack) || pd.name >= kNameSpecial) return Str{};
        // (A parameter with no name, "template <class T, int>", is left out of the list, as clang does.)
        if (pd.name == 0) {
            if (pd.kind != DeclKind::TemplateTypeParam && pd.kind != DeclKind::TemplateValueParam) return Str{};
            continue;
        }
        if (pd.kind != DeclKind::TemplateTypeParam) return Str{};
        if (s->targs.data[in.first_bind + i].kind != ArgKind::Type) return Str{};
        ++named_params;
    }
    // The result type's words, before the name and its qualifiers: names, "::", the words of
    // built-in types and "const". (What declares the function, "constexpr", "inline", is left
    // out; anything else is not followed.)
    const DeclSyntax* sx = syntax_or_null(s, fn);
    if (sx == nullptr || sx->spec_first == 0 || sx->spec_first >= d.tok) return Str{};
    u32 name_tok = d.tok;
    while (name_tok >= 2 && tok_is(s, name_tok - 1, Tok::ColonColon) && tok_at(s, name_tok - 2).kind == Tok::Identifier && tok_at(s, name_tok - 2).reserved == 0) {
        name_tok -= 2;
    }
    u64 start = arena->pos;
    auto put = [&](Str text) { std::memcpy(arena_push(arena, text.len, 1), text.data, text.len); };
    bool any = false;
    bool glue = false;
    bool named = false;  // a name is among the words
    char ops[8] = {};    // then "*" and "&", as written
    u32 op_count = 0;
    for (u32 tok = sx->spec_first; tok < name_tok; ++tok) {
        const PpToken& w = tok_at(s, tok);
        if (w.kind == Tok::Star || w.kind == Tok::Amp || w.kind == Tok::AmpAmp) {
            if (!any || glue || op_count + 2 > sizeof(ops)) {
                arena_reset_to(arena, start);
                return Str{};
            }
            ops[op_count++] = w.kind == Tok::Star ? '*' : '&';
            if (w.kind == Tok::AmpAmp) ops[op_count++] = '&';
            continue;
        }
        if (op_count != 0) {
            arena_reset_to(arena, start);  // ("char* const": not followed)
            return Str{};
        }
        if (w.kind == Tok::ColonColon) {
            put(str_lit("::"));
            glue = true;
            continue;
        }
        if (w.kind != Tok::Identifier) {
            arena_reset_to(arena, start);
            return Str{};
        }
        if (w.reserved != 0) {
            Kw k = kw_of(w);
            if (k == Kw::constexpr_ || k == Kw::consteval_ || k == Kw::inline_ || k == Kw::forceinline || k == Kw::static_ || k == Kw::extern_) continue;
            bool word = k == Kw::const_ || k == Kw::void_ || k == Kw::bool_ || k == Kw::char_ || k == Kw::int_ || k == Kw::unsigned_ || k == Kw::signed_ ||
                        k == Kw::short_ || k == Kw::long_ || k == Kw::float_ || k == Kw::double_ || k == Kw::wchar_t_;
            if (!word) {
                arena_reset_to(arena, start);
                return Str{};
            }
        }
        if (w.reserved == 0) named = true;
        if (any && !glue) put(str_lit(" "));
        put(ident_text(s, w.ident));
        any = true;
        glue = false;
    }
    if (!any || glue) {
        arena_reset_to(arena, start);
        return Str{};
    }
    if (!named) {
        // Only the words of a built-in type ("unsigned"): that type as clang names it, with
        // what points to it ("unsigned int *").
        arena_reset_to(arena, start);
        char printed[64];  // plain-data-ok: filled up to `len`
        u32 len = sema_print_type_cxx(s, ft.a, printed, sizeof(printed));
        if (len == 0 || len >= sizeof(printed)) return Str{};
        put(Str{printed, len});
        if (op_count == 0) put(str_lit(" "));
    } else {
        // The name follows what points, "const char *N::f()".
        put(str_lit(" "));
        put(Str{ops, op_count});
    }
    // The namespaces around it, outermost first.
    u32 chain[32] = {};
    u32 depth = 0;
    for (u32 sc = d.scope; sc > 1 && p->scopes.data[sc].kind == ScopeKind::Namespace; sc = p->scopes.data[sc].parent) {
        u32 owner = p->scopes.data[sc].owner;
        if (owner == 0 || depth == 32 || (p->decls.data[owner].flags & kDeclInline)) {
            arena_reset_to(arena, start);
            return Str{};
        }
        chain[depth++] = owner;
    }
    for (u32 i = depth; i-- > 0;) {
        const Decl& ns = p->decls.data[chain[i]];
        put(ns.name == 0 || ns.name == kNameAnonNamespace ? str_lit("(anonymous namespace)") : ident_text(s, ns.name));
        put(str_lit("::"));
    }
    put(ident_text(s, d.name));
    put(str_lit("()"));
    if (named_params == 0) return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
    put(str_lit(" ["));
    bool first_printed = true;
    for (u32 i = 0; i < count; ++i) {
        if (p->decls.data[params[i]].name == 0) continue;
        if (!first_printed) put(str_lit(", "));
        first_printed = false;
        put(ident_text(s, p->decls.data[params[i]].name));
        put(str_lit(" = "));
        char printed[512];  // plain-data-ok: filled up to `len`
        u32 len = sema_print_type_cxx(s, canonical(s, s->targs.data[in.first_bind + i].type), printed, sizeof(printed));
        bool ok = len != 0 && len < sizeof(printed);
        for (u32 c = 0; c < len && ok; ++c) ok = printed[c] != '?' && printed[c] != '`';
        if (ok) put(Str{printed, len});
        if (!ok) {
            arena_reset_to(arena, start);
            return Str{};
        }
    }
    put(str_lit("]"));
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

// The operator a name of kNameOperatorTok stands for, as written after "operator".
const char* operator_spelling(Tok tok) {
    switch (tok) {
        case Tok::Plus: return "+";
        case Tok::Minus: return "-";
        case Tok::Star: return "*";
        case Tok::Slash: return "/";
        case Tok::Percent: return "%";
        case Tok::Caret: return "^";
        case Tok::Amp: return "&";
        case Tok::Pipe: return "|";
        case Tok::Tilde: return "~";
        case Tok::Exclaim: return "!";
        case Tok::Equal: return "=";
        case Tok::Less: return "<";
        case Tok::Greater: return ">";
        case Tok::PlusEqual: return "+=";
        case Tok::MinusEqual: return "-=";
        case Tok::StarEqual: return "*=";
        case Tok::SlashEqual: return "/=";
        case Tok::PercentEqual: return "%=";
        case Tok::CaretEqual: return "^=";
        case Tok::AmpEqual: return "&=";
        case Tok::PipeEqual: return "|=";
        case Tok::LessLess: return "<<";
        case Tok::GreaterGreater: return ">>";
        case Tok::LessLessEqual: return "<<=";
        case Tok::GreaterGreaterEqual: return ">>=";
        case Tok::EqualEqual: return "==";
        case Tok::ExclaimEqual: return "!=";
        case Tok::LessEqual: return "<=";
        case Tok::GreaterEqual: return ">=";
        case Tok::Spaceship: return "<=>";
        case Tok::AmpAmp: return "&&";
        case Tok::PipePipe: return "||";
        case Tok::PlusPlus: return "++";
        case Tok::MinusMinus: return "--";
        case Tok::Comma: return ",";
        case Tok::ArrowStar: return "->*";
        case Tok::Arrow: return "->";
        case Tok::LSquare: return "[]";
        default: return nullptr;
    }
}

Str body_function_name(Typer* t, u32 node, Arena* arena) { return function_name_of(t, t->s->p->nodes.data[node], arena); }

Str function_name_of(Typer* t, const Node& n, Arena* arena) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (function_name_type(t, n).type == 0) return Str{};
    Str spelled = ident_text(s, tok_at(s, n.tok).ident);
    if (p->lang_c) {
        Str c_name = c_function_name(s, t->function, spelled, arena);
        if (c_name.len != 0) return c_name;
    }
    if (str_eq(spelled, str_lit("__PRETTY_FUNCTION__"))) return pretty_function_text(s, t->function, t->body_inst, arena);
    if (t->lambda_count != 0 && str_eq(spelled, str_lit("__FUNCTION__"))) return lambda_function_name(t, n, arena);
    if (t->lambda_count != 0) {
        u64 at = arena->pos;
        std::memcpy(arena_push(arena, 10, 1), "operator()", 10);
        return Str{reinterpret_cast<const char*>(arena->base) + at, 10};
    }
    bool qualified = str_eq(spelled, str_lit("__FUNCTION__"));
    const Decl& fn = p->decls.data[t->function];
    u32 owner = 0;
    Str prefix = {};
    u32 owner_inst = 0;
    if (!function_name_place(t, &owner, &prefix, &owner_inst)) return Str{};
    if (owner_inst != 0) return instance_member_name(t, qualified, owner, owner_inst, prefix, arena);
    // "static " or "virtual ", the scopes outermost first, then the name.
    u32 chain[32] = {};
    u32 count = 0;
    for (u32 parent = owner; qualified && parent != 0 && count < 32; parent = p->decls.data[parent].parent) {
        const Decl& d = p->decls.data[parent];
        if (d.kind == DeclKind::Namespace && d.parent == 0 && d.name == 0) break;
        chain[count++] = d.kind == DeclKind::Namespace && d.name == kNameAnonNamespace ? 0 : d.name;
    }
    u64 start = arena->pos;
    if (qualified && prefix.len != 0) std::memcpy(arena_push(arena, prefix.len, 1), prefix.data, prefix.len);
    for (u32 i = count; i-- > 0;) {
        Str part = chain[i] != 0 ? ident_text(s, chain[i]) : str_lit("(anonymous namespace)");
        std::memcpy(arena_push(arena, part.len + 2, 1), part.data, part.len);
        std::memcpy(reinterpret_cast<char*>(arena->base) + arena->pos - 2, "::", 2);
    }
    Str name = {};
    if (fn.name != 0 && fn.name < kNameSpecial) {
        name = ident_text(s, fn.name);
    } else if (const char* op = operator_name_text(fn.name)) {
        std::memcpy(arena_push(arena, 8, 1), "operator", 8);
        name = str_from_cstr(op);
    } else {
        if (fn.name == kNameDestructor) *static_cast<char*>(arena_push(arena, 1, 1)) = '~';
        name = ident_text(s, p->decls.data[owner].name);
    }
    std::memcpy(arena_push(arena, name.len, 1), name.data, name.len);
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

// A local of a lambda written in "pattern..." whose type names the enclosing function's packs,
// "decltype(ExpectedValues)" in "([&ExpectedValues]() { ... }(), ...)" (PCG's
// VerifyAttributeValue): its type for the element the lambda is generated for, the packs its
// declaration names (or that the type of a function parameter pack it names does) standing for
// that element. 0 if it names none.
static void add_template_packs(const Parser* p, u32 first, u32 end, u32* packs, u32* found) {
    for (u32 tok = first; tok < end && *found < 8; ++tok) {
        u32 ref = p->tok_ref.data[tok];
        if (ref == 0 || !(p->decls.data[ref].flags & kDeclPack)) continue;
        const Decl& rd = p->decls.data[ref];
        if (rd.kind != DeclKind::TemplateTypeParam && rd.kind != DeclKind::TemplateValueParam && rd.kind != DeclKind::TemplateTemplateParam) continue;
        bool have = false;
        for (u32 i = 0; i < *found; ++i) have = have || packs[i] == ref;
        if (!have) packs[(*found)++] = ref;
    }
}

static QualType pack_element_local_type(Typer* t, u32 decl) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var || !(d.flags & kDeclLocal) || d.tok < p->nodes.data[t->lambdas[0]].tok) return 0;
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr || sx->spec_first == 0) return 0;
    u32 packs[8] = {};
    u32 found = 0;
    add_template_packs(p, sx->spec_first, sx->decl_end, packs, &found);
    // The function parameter packs it names, itself or through an alias declared in the
    // lambda ("using V = typename Decay<decltype(Values)>::Type;"): each the element's parameter.
    u32 params[8] = {};
    u32 param_count = 0;
    for (u32 tok = sx->spec_first; tok < sx->decl_end; ++tok) {
        u32 ref = p->tok_ref.data[tok];
        if (ref == 0) continue;
        const Decl& rd = p->decls.data[ref];
        u32 from = tok;
        u32 to = tok + 1;
        if (rd.kind == DeclKind::Typedef && (rd.flags & kDeclLocal)) {
            const DeclSyntax* rx = syntax_or_null(s, ref);
            if (rx == nullptr || rx->spec_first == 0) continue;
            add_template_packs(p, rx->spec_first, rx->decl_end, packs, &found);
            from = rx->spec_first;
            to = rx->decl_end;
        }
        for (u32 at = from; at < to && param_count < 8; ++at) {
            u32 named = p->tok_ref.data[at];
            if (named == 0 || p->decls.data[named].kind != DeclKind::Param || !(p->decls.data[named].flags & kDeclPack)) continue;
            bool have = false;
            for (u32 i = 0; i < param_count; ++i) have = have || params[i] == named;
            if (!have) params[param_count++] = named;
        }
    }
    // (Those the expansion being generated binds already, to this element, are left as they are.)
    u32 kept = 0;
    for (u32 i = 0; i < found; ++i) {
        bool bound = false;
        for (u32 k = 0; k < s->pack_subs.count && !bound; ++k) bound = s->pack_subs.data[k].param == packs[i] && s->pack_subs.data[k].arg.kind != ArgKind::Pack;
        if (!bound) packs[kept++] = packs[i];
    }
    bool any_bound = kept != found;
    found = kept;
    if (found == 0 && param_count == 0 && !any_bound) return 0;
    pack_begin(s, packs, found, t->env, t->pack_at - 1);
    u32 pushed = found;
    for (u32 i = 0; i < param_count; ++i) {
        u32 first = 0;
        u32 count = 0;
        u32 types = 0;
        if (!param_pack_range(s, params[i], t->env.inst, &first, &count, &types) || t->pack_at > count) continue;
        PackSub sub = {};
        sub.param = params[i];
        sub.arg.kind = ArgKind::Type;
        sub.arg.type = s->type_lists.data[types + first + t->pack_at - 1];
        s->pack_subs.push(sub);
        ++pushed;
    }
    QualType type = decl_type_fresh(s, decl, t->body_inst != 0 ? t->env.inst : 0);
    pack_end(s, pushed);
    return type != 0 && !is_unresolved(s, type) ? type : 0;
}

QualType body_lambda_local_type(Typer* t, u32 decl) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (t->lambda_count == 0) return 0;
    if (t->auto_count == 0 && t->auto_pack == 0 && t->own_value_count == 0) return t->pack_at != 0 ? pack_element_local_type(t, decl) : 0;
    const Decl& d = p->decls.data[decl];
    // (Declared in any of the lambdas it is in: "AT Offset = Dummy;" in the one with "auto Dummy",
    // captured by one inside it, "[Offset](const AT& X) { ... }".)
    if (d.kind != DeclKind::Var || !(d.flags & kDeclLocal) || d.tok < p->nodes.data[t->lambdas[0]].tok) return 0;
    const DeclSyntax* sx = syntax_or_null(s, decl);
    if (sx == nullptr || sx->spec_first == 0) return 0;
    // Only one whose declaration names the parameters: by name, in a "decltype(...)" (whose
    // operand the parser keeps apart), or through an alias declared in the lambda ("using
    // FType = typename decltype(Policy)::FType; FType Value{};").
    bool names = false;
    // (An alias declared in a lambda this one is inside, "using MatchType = decltype(Dummy);"
    // around "[&](int Index) { MatchType Value{}; }", too.)
    u32 lambda_tok = p->nodes.data[t->lambdas[0]].tok;
    for (u32 tok = sx->spec_first; tok < sx->decl_end && !names; ++tok) {
        if (kw_at(s, tok) == Kw::decltype_) names = true;
        u32 ref = p->tok_ref.data[tok];
        if (ref == 0) continue;
        const Decl& rd = p->decls.data[ref];
        if (rd.kind == DeclKind::Typedef && (rd.flags & kDeclLocal) && rd.tok > lambda_tok) names = true;
        // (Or a constant declared in it, whose value is the call's: "constexpr size_t
        // RequiredSize = F(Size, HashSize); uint8 TestMemory[RequiredSize];".)
        if (rd.kind == DeclKind::Var && (rd.flags & kDeclLocal) && rd.tok > lambda_tok) names = true;
        if (ref == t->auto_pack) names = true;
        for (u32 i = 0; i < t->auto_count && !names; ++i) names = t->auto_params[i] == ref;
        // (Or values given for its own template parameters, "Model<F> M;".)
        for (u32 i = 0; i < t->own_value_count && !names; ++i) names = t->own_values[i] == ref;
    }
    if (!names) return 0;
    u32 pushed = bind_auto_subs(t);
    QualType type = decl_type_fresh(s, decl, t->body_inst != 0 ? t->env.inst : 0);
    s->pack_subs.truncate(s->pack_subs.count - pushed);
    return type != 0 && !is_unresolved(s, type) ? type : 0;
}

bool body_is_init_capture(Sema* s, u32 decl) { return is_init_capture(s, decl); }

u32 definition_of(Sema* s, u32 fn, u32 inst) { return function_definition(s, fn, inst); }

void special_definitions(Sema* s) {
    if (s->special_built) return;
    s->special_built = true;
    const Parser* p = s->p;
    for (u32 x = 1; x < p->decls.count; ++x) {
        const Decl& xd = p->decls.data[x];
        if (xd.kind != DeclKind::Function || !(xd.flags & kDeclSpecialization) || xd.name == 0 || xd.scope == 0) continue;
        if (xd.reserved & kFunctionInstantiation) continue;  // (an explicit instantiation specializes nothing)
        u32* head = s->special_defs.find_or_add((u64{xd.scope} << 32) | xd.name, 0);
        s->special_list.push(Entity{x, *head});
        *head = static_cast<u32>(s->special_list.count);
    }
}

u32 specialized_template(Sema* s, u32 spec, u32* inst) { return specialized_member_template(s, spec, 0, inst); }

u32 specialized_member_template(Sema* s, u32 spec, u32 owner, u32* inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[spec];
    *inst = 0;
    if (d.kind != DeclKind::Function || !(d.flags & kDeclSpecialization) || d.name == 0 || d.tok == 0) return 0;
    QualType type = decl_type(s, spec, owner);
    if (type == 0 || is_unresolved(s, type)) return 0;
    const Type ft = canonical_type(s, type);
    if (ft.kind != TypeKind::Function || ft.c > 32) return 0;
    Temp temp = temp_begin(&s->scratch);
    // The arguments it names, "StaticEnum<EColor>", and its parameters as the arguments of a
    // call, for the rest to be deduced from.
    Array<TArg> written = {};
    written.init(&s->scratch, 8);
    Why why = Why::None;
    bool read = !tok_is(s, d.tok + 1, Tok::Less) || read_template_args(s, d.tok + 1, Env{owner, spec}, &written, &why);
    Expr args[32] = {};
    for (u32 i = 0; i < ft.c; ++i) args[i] = of_declared(s, s->type_lists.data[ft.b + i], false);
    u32 found = 0;
    u32 found_template = 0;
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    u32 steps = 0;
    for (u32 x = latest != nullptr ? *latest : 0; read && x != 0 && steps < 256; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& xd = p->decls.data[x];
        if (xd.scope != d.scope || xd.kind != DeclKind::FunctionTemplate || xd.target == 0) continue;
        u32 key = x;
        u32 made = 0;
        if (deduce_call(s, key, owner, written.data, written.count, args, ft.c, &made) != 1 || made == 0) {
            // (Or from the whole function's type, where a parameter is in its result alone:
            // "template <> int S::G(int&) const" of "template <class T> T G(int&) const"
            // [temp.deduct.decl].)
            Expr whole = {};
            whole.type = canonical(s, type) & ~kQualMask;
            made = 0;
            if (deduce_call(s, key, owner, written.data, written.count, &whole, kDeduceAddress, &made) != 1 || made == 0) continue;
        }
        // (The instance's function has the specialization's type: "template <> void f(int)" and
        // "template <> void f(long)" are two.)
        u32 fn = p->decls.data[key].target;
        QualType made_type = fn != 0 ? decl_type(s, fn, made) : 0;
        if (made_type == 0 || is_unresolved(s, made_type) || canonical(s, made_type) != canonical(s, type)) continue;
        // (Of two templates it could specialize, the more specialized: "template <> V2
        // Lerp(const V2&, const V2&, const V2&)" is of "template <class U> V2 Lerp(const V2&,
        // const V2&, const U&)", not of "template <class T, class U> T Lerp(const T&, const T&,
        // const U&)" [temp.expl.spec], [temp.deduct.decl].)
        if (found != 0 && (function_template_again(s, found_template, key) || function_template_order(s, found_template, key, ft.c) <= 0)) continue;
        found = fn;
        found_template = key;
        *inst = made;
    }
    temp_end(temp);
    return found;
}
Expr expr_operator_builtin(Sema* s, Tok op, const Expr* operands) { return builtin_binary(s, op, operands[0], operands[1]); }
u32 specialized_member_inst(Sema* s, u32 fn) { return member_specialization_inst(s, fn); }

OverloadResult body_constructor(Typer* t, QualType type, u32 init, bool direct) { return constructor_for(t, type, init, direct, 0); }

bool body_member(Typer* t, u32 node, u32* decl, u32* inst) {
    u32 quals = 0;
    u8 category = kLvalue;
    u32 written_less = 0;
    return member_decl(t, t->s->p->nodes.data[node], decl, inst, &quals, &category, 0, &written_less);
}

bool body_name(Typer* t, u32 node, u32* decl, u32* inst) { return resolve_name(t, t->s->p->nodes.data[node], decl, inst); }

// "&f" naming function templates (no arguments written), given for a pointer to a function of
// type `wanted`: the instance whose arguments that type deduces, where one template gives it.
bool template_function_for(Sema* s, u32 found, u32 found_inst, QualType wanted, u32* decl, u32* inst) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[found];
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    Expr to = {};
    to.type = wanted;
    // A function that is no template, of that very type, is chosen before any template's
    // instance, [over.over]/5: "&H::Send" of "void Send(a, b, c)" beside "template <class T> void
    // Send(a, b, c, const T&)", given to a delegate's "TMemFunPtrType<...>::Type".
    u32 plain = 0;
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& other = p->decls.data[x];
        if (other.scope != d.scope || other.kind != DeclKind::Function || (other.flags & kDeclTemplated)) continue;
        QualType type = expr_decl_type(s, x, found_inst);
        // (Declared again, in its class and where it is defined: one function, of one type. The
        // first declaration stands for it.)
        if (type != 0 && !is_unresolved(s, type) && (canonical(s, type) & ~kQualMask) == wanted) plain = x;
    }
    if (plain != 0) {
        *decl = plain;
        *inst = found_inst;
        return true;
    }
    u32 matched = 0;
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& other = p->decls.data[x];
        if (other.scope != d.scope || other.kind != DeclKind::FunctionTemplate || other.target == 0) continue;
        u32 made = 0;
        if (deduce_call(s, x, found_inst, nullptr, 0, &to, kDeduceAddress, &made) != 1 || made == 0) continue;
        QualType type = expr_decl_type(s, other.target, made);
        if (type == 0 || is_unresolved(s, type) || (canonical(s, type) & ~kQualMask) != wanted) continue;
        // (One declared again is the same function.)
        if (matched != 0 && (*decl == other.target || *inst == made)) continue;
        ++matched;
        *decl = other.target;
        *inst = made;
    }
    return matched == 1;
}

bool body_function_for(Typer* t, u32 node, QualType target, u32* decl, u32* inst) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Type tc = target != 0 && !is_unresolved(s, target) ? canonical_type(s, target) : Type{};
    if (tc.kind != TypeKind::Pointer || canonical_type(s, tc.a).kind != TypeKind::Function) return false;
    QualType wanted = canonical(s, tc.a) & ~kQualMask;
    for (u32 steps = 0; steps < 8; ++steps) {
        const Node& n = p->nodes.data[node];
        bool around = (n.kind == NodeKind::Paren || (n.kind == NodeKind::Unary && static_cast<Tok>(n.op) == Tok::Amp)) && n.first != 0;
        if (!around) break;
        node = n.first;
    }
    const Node& n = p->nodes.data[node];
    if (n.kind != NodeKind::Name) return false;
    u32 found = 0;
    u32 found_inst = 0;
    if (!resolve_name(t, n, &found, &found_inst)) {
        found = n.ref;
        found_inst = 0;
    }
    // ("using std::endl;": what the declaration names.)
    for (u32 steps = 0; steps < 4 && found != 0 && p->decls.data[found].kind == DeclKind::UsingDecl && p->decls.data[found].target != 0; ++steps) found = p->decls.data[found].target;
    // (The name may be found as a template of that name: the functions beside it are looked at.)
    if (found == 0 || (p->decls.data[found].kind != DeclKind::Function && p->decls.data[found].kind != DeclKind::FunctionTemplate)) return false;
    u32 fns[4] = {};
    u32 insts[4] = {};
    u32 count = 0;
    bool none = false;
    if (template_id_functions(t, n, found, found_inst, fns, insts, &count, &none)) {
        // "f<A>" of several templates: the instance whose function is of the type wanted.
        u32 matched = 0;
        for (u32 i = 0; i < count; ++i) {
            QualType type = expr_decl_type(s, fns[i], insts[i]);
            if (type == 0 || is_unresolved(s, type) || (canonical(s, type) & ~kQualMask) != wanted) continue;
            ++matched;
            *decl = fns[i];
            *inst = insts[i];
        }
        return matched == 1;
    }
    const Decl& d = p->decls.data[found];
    const u32* latest = p->names.find((u64{d.scope} << 32) | d.name);
    // (Through many: a shader parameter struct declares a zzAppendMemberGetPrev for each of its
    // members, seventy in Niagara's FNiagaraSpriteUniformParameters.)
    for (u32 x = latest != nullptr ? *latest : 0, steps = 0; x != 0 && steps < 4096; x = p->decls.data[x].prev_named, ++steps) {
        const Decl& other = p->decls.data[x];
        if (other.scope != d.scope || other.kind != DeclKind::Function || (other.flags & kDeclTemplated)) continue;
        QualType type = expr_decl_type(s, x, found_inst);
        if (type == 0 || is_unresolved(s, type) || (canonical(s, type) & ~kQualMask) != wanted) continue;
        *decl = x;
        *inst = found_inst;
        return true;
    }
    return template_function_for(s, found, found_inst, wanted, decl, inst);
}

// "&C::f" where several member functions of C are f, given for a pointer to a member of type
// `target`: the one whose function type is the pointer's. (The pointer's class may be derived
// from the one f is a member of.)
bool body_member_function_for(Typer* t, u32 node, QualType target, u32* decl, u32* inst) {
    Sema* s = t->s;
    const Parser* p = s->p;
    const Type tc = target != 0 && !is_unresolved(s, target) ? canonical_type(s, target) : Type{};
    if (tc.kind != TypeKind::MemberPointer) return false;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Unary || static_cast<Tok>(p->nodes.data[node].op) != Tok::Amp) return false;
    u32 named = p->nodes.data[node].first;
    const Node& n = p->nodes.data[named];
    if (named == 0 || n.kind != NodeKind::Name || n.extra == 0 || n.extra == n.tok) return false;
    u32 found = 0;
    u32 found_inst = 0;
    u32 fns[8] = {};
    QualType pointers[8] = {};
    u32 count = 0;
    if (!resolve_name(t, n, &found, &found_inst) || !using_base_function(s, &found, &found_inst)) return false;
    if (!member_overloads(s, found, found_inst, fns, pointers, &count)) {
        // ("&C::f" of member function templates: the instance the pointer's type deduces.)
        if (p->decls.data[found].kind != DeclKind::FunctionTemplate) return false;
        return template_function_for(s, found, found_inst, canonical(s, tc.a) & ~kQualMask, decl, inst);
    }
    u32 matched = 0;
    u32 picked = 0;
    for (u32 i = 0; i < count; ++i) {
        const Type mt = type_of(s, canonical(s, pointers[i]));
        if (mt.kind == TypeKind::MemberPointer && canonical(s, mt.a) == canonical(s, tc.a)) {
            ++matched;
            picked = fns[i];
        }
    }
    if (matched != 1) return false;
    *decl = picked;
    *inst = found_inst;
    return true;
}

bool body_assignment_moves(Typer* t, u32 node) {
    if (type_expr(t, node, 0).type == 0) return false;
    const u64* chosen = t->s->callees.find(node_key(t, node));
    return chosen != nullptr && (*chosen >> 32) == 0xFFFFFFFAu;
}

bool body_implicit_assignment(Typer* t, u32 node, QualType* cls) {
    if (t->s->p->nodes.data[node].kind != NodeKind::Call || type_expr(t, node, 0).type == 0) return false;
    const u64* chosen = t->s->callees.find(node_key(t, node));
    if (chosen == nullptr || ((*chosen >> 32) != 0xFFFFFFFBu && (*chosen >> 32) != 0xFFFFFFFAu)) return false;
    *cls = QualType{static_cast<u32>(*chosen) << 3};
    return true;
}

u32 local_anonymous_class(const Parser* p, u32 field) {
    u32 c = p->decls.data[field].parent;
    for (u32 steps = 0; c != 0 && steps < 16; ++steps) {
        const Decl& d = p->decls.data[c];
        if (d.kind != DeclKind::Class) return 0;
        if (d.reserved & (kClassAnonymousLocal | kClassAnonymousGlobal)) return c;
        if (!(d.reserved & kClassAnonymousMember)) return 0;
        c = d.parent;
    }
    return 0;
}

bool body_callee(Typer* t, u32 node, u32* decl, u32* inst) {
    if (type_expr(t, node, 0).type == 0) return false;
    const u64* chosen = t->s->callees.find(node_key(t, node));
    if (chosen == nullptr || (*chosen >> 32) >= 0xFFFFFFF0u) return false;
    *decl = static_cast<u32>(*chosen);
    *inst = static_cast<u32>(*chosen >> 32);
    return true;
}

QualType body_called_closure(Typer* t, u32 node) {
    if (type_expr(t, node, 0).type == 0) return 0;
    const u64* chosen = t->s->callees.find(node_key(t, node));
    if (chosen == nullptr || (*chosen >> 32) != 0xFFFFFFFDu) return 0;
    return QualType{static_cast<u32>(*chosen) << 3};
}

bool body_operator_reversed(Typer* t, u32 node) {
    if (type_expr(t, node, 0).type == 0) return false;
    return t->s->callees.find(reversed_key(node_key(t, node))) != nullptr;
}

// The statements of a function body that are written wrong whatever their types are: break and
// continue outside a loop, case and default outside a switch, a goto to a label the function does
// not have. Only the statements are walked; an expression holds none the
// function's own (a lambda's body is a function of its own, a statement expression is not looked into).
struct StatementCheck {
    Sema* s;
    u32 labels[64];
    u32 label_count;
    u32 gotos[64];
    u32 goto_count;
    u32 repeated[64];  // labels named a second time
    u32 repeated_count;
    // C++: where a jump may not go. Each goto's own token, each label's chain of enclosing blocks (innermost last), and the variables
    // that are initialized or not trivial, with the block each is declared in.
    u32 goto_tok[64];
    u32 label_chain[64][12];
    u32 label_depth[64];
    u32 var_tok[64];
    u32 var_scope[64];
    u32 var_count;
    u32 scope_stack[12];
    u32 scope_depth;
    u32 scope_serial;
    bool local_labels;  // GNU's "__label__": the same name may be a label of each block
    bool overflow;
};

// Whether control can run off the end of statement `node` into the next one, as far as is plain: an
// assignment, an increment, an empty statement or block, an "if" that may skip its body or whose branch
// does. Anything else (a call that might not return, a loop, a jump, a try) is taken not to.
static bool statement_runs_on(const Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 32) return false;
    const Node& t = p->nodes.data[node];
    switch (t.kind) {
        case NodeKind::Assign:
        case NodeKind::Postfix: return true;
        case NodeKind::Unary: return static_cast<Tok>(t.op) == Tok::PlusPlus || static_cast<Tok>(t.op) == Tok::MinusMinus;
        case NodeKind::Null: {
            // ("[[fallthrough]];" and "__attribute__((fallthrough));" are null statements with the word before them.)
            for (u32 k = t.tok; k > 0 && t.tok - k < 8; --k) {
                const PpToken& w = tok_at(s, k - 1);
                if (w.kind == Tok::Semi || w.kind == Tok::LBrace || w.kind == Tok::RBrace || w.kind == Tok::Colon) break;
                if (w.kind == Tok::Identifier && str_eq(ident_text(s, w.ident), str_lit("fallthrough"))) return false;
            }
            return true;
        }
        case NodeKind::Compound: return t.first == 0 || statement_runs_on(s, t.last, depth + 1);
        case NodeKind::If: {
            u32 then_branch = 0;
            u32 else_branch = 0;
            u32 count = 0;
            for (u32 c = t.first; c != 0; c = p->nodes.data[c].next, ++count) {
                if (count == 1) then_branch = c;
                if (count == 2) else_branch = c;
            }
            if (t.op != 0 || count < 2) return false;
            return else_branch == 0 || statement_runs_on(s, then_branch, depth + 1) || statement_runs_on(s, else_branch, depth + 1);
        }
        default: return false;
    }
}

static bool value_unused_plainly(Sema* s, u32 node, u32 depth);

static void check_statements(StatementCheck* c, u32 node, u32 loops, u32 switches, u32 depth) {
    const Parser* p = c->s->p;
    for (; node != 0; node = p->nodes.data[node].next) {
        const Node& n = p->nodes.data[node];
        u32 inner_loops = loops;
        u32 inner_switches = switches;
        switch (n.kind) {
            case NodeKind::Break:
                if (loops == 0 && switches == 0) sema_report(c->s, n.tok, DiagSeverity::Error, DiagCode::JumpOutsideLoop);
                continue;
            case NodeKind::Continue:
                if (loops == 0) sema_report(c->s, n.tok, DiagSeverity::Error, DiagCode::JumpOutsideLoop);
                continue;
            case NodeKind::Case:
            case NodeKind::Default:
                if (switches == 0) sema_report(c->s, n.tok, DiagSeverity::Error, DiagCode::CaseOutsideSwitch);
                break;
            case NodeKind::Label: {
                if (c->label_count < 64) {
                    // (A name used twice is told after the walk: GNU's "__label__" declares a label of one block.)
                    for (u32 k = 0; k < c->label_count; ++k) {
                        if (tok_at(c->s, c->labels[k]).ident == tok_at(c->s, n.tok).ident && c->repeated_count < 64) c->repeated[c->repeated_count++] = n.tok;
                    }
                    for (u32 k = 0; k < c->scope_depth; ++k) c->label_chain[c->label_count][k] = c->scope_stack[k];
                    c->label_depth[c->label_count] = c->scope_depth;
                    c->labels[c->label_count++] = n.tok;
                } else {
                    c->overflow = true;
                }
                break;
            }
            case NodeKind::Null:
                if (kw_at(c->s, n.tok) == Kw::label) c->local_labels = true;
                break;
            case NodeKind::Goto:
                if (n.op == 0 && n.extra != 0) {
                    if (c->goto_count < 64) {
                        c->goto_tok[c->goto_count] = n.tok;
                        c->gotos[c->goto_count++] = n.extra;
                    }
                    else c->overflow = true;
                }
                continue;
            case NodeKind::While:
            case NodeKind::Do:
            case NodeKind::For:
            case NodeKind::RangeFor: ++inner_loops; break;
            case NodeKind::Switch: {
                ++inner_switches;
                // Its default labels, not those of a switch inside it: a second one is the error.
                u32 stack[64] = {};
                u32 top = 0;
                u32 defaults = 0;
                for (u32 child = n.first; child != 0 && top < 64; child = p->nodes.data[child].next) stack[top++] = child;
                for (u32 steps = 0; top != 0 && steps < 4096; ++steps) {
                    u32 at = stack[--top];
                    NodeKind kind = p->nodes.data[at].kind;
                    if (kind == NodeKind::Switch || kind == NodeKind::Lambda) continue;
                    if (kind == NodeKind::Default && ++defaults == 2) sema_report(c->s, p->nodes.data[at].tok, DiagSeverity::Error, DiagCode::MultipleDefaults);
                    for (u32 child = p->nodes.data[at].first; child != 0 && top < 64; child = p->nodes.data[child].next) stack[top++] = child;
                }
                break;
            }
            case NodeKind::Body:
            case NodeKind::Compound:
            case NodeKind::If:
            case NodeKind::Try:
            case NodeKind::Handler:
            case NodeKind::SehTry:
            case NodeKind::SehExcept:
            case NodeKind::SehFinally: break;
            case NodeKind::DeclStmt: {
                // (C++: a variable a jump may not go past: one that is initialized, or whose type is not trivial.)
                if (c->s->p->lang_c) continue;
                for (u32 x = n.ref; x < n.extra && x < c->s->p->decls.count && c->var_count < 64; ++x) {
                    const Decl& v = c->s->p->decls.data[x];
                    if (v.kind != DeclKind::Var || (v.flags & kDeclTemplated) || has_specifier(c->s, x, Kw::static_) || has_specifier(c->s, x, Kw::extern_) || has_specifier(c->s, x, Kw::typedef_)) continue;
                    bool bypassable = v.init != 0;
                    if (!bypassable) {
                        QualType type = decl_type(c->s, x, 0);
                        bypassable = type_is_trivial(c->s, type) == 0;
                    }
                    if (!bypassable || c->scope_depth == 0) continue;
                    c->var_tok[c->var_count] = v.tok;
                    c->var_scope[c->var_count++] = c->scope_stack[c->scope_depth - 1];
                }
                continue;
            }
            default: continue;  // an expression, a declaration: no statement of this function inside
        }
        if ((n.kind == NodeKind::Compound || n.kind == NodeKind::Body) && c->s->p->lang_c && (c->s->options.warnings & kWarnUnusedValue)) {
            // (C: a statement that is an expression with no effect.)
            for (u32 cur = n.first; cur != 0; cur = p->nodes.data[cur].next) {
                if (value_unused_plainly(c->s, cur, 0)) sema_report(c->s, p->nodes.data[cur].tok, DiagSeverity::Warning, DiagCode::UnusedExpressionResult);
            }
        }
        bool opened = (n.kind == NodeKind::Compound || n.kind == NodeKind::Body || n.kind == NodeKind::For || n.kind == NodeKind::RangeFor || n.kind == NodeKind::If || n.kind == NodeKind::Switch || n.kind == NodeKind::While) && c->scope_depth < 12;
        if (opened) c->scope_stack[c->scope_depth++] = ++c->scope_serial;
        if (n.kind == NodeKind::Compound && (c->s->options.warnings & kWarnImplicitFallthrough)) {
            // A case label right after a statement that is an assignment, an increment or a decrement: control
            // runs into it ("[[fallthrough]];" is a null statement here; a call might not return, so is left).
            for (u32 prev = 0, cur = n.first; cur != 0; prev = cur, cur = p->nodes.data[cur].next) {
                NodeKind label = p->nodes.data[cur].kind;
                if (prev == 0 || (label != NodeKind::Case && label != NodeKind::Default)) continue;
                u32 last = prev;
                for (u32 steps = 0; steps < 64 && (p->nodes.data[last].kind == NodeKind::Case || p->nodes.data[last].kind == NodeKind::Default); ++steps) last = p->nodes.data[last].last;
                bool runs_on = last != 0 && statement_runs_on(c->s, last, 0);
                if (runs_on) sema_report(c->s, p->nodes.data[cur].tok, DiagSeverity::Warning, DiagCode::ImplicitFallthrough);
            }
        }
        if (depth < 200) check_statements(c, n.first, inner_loops, inner_switches, depth + 1);
        if (opened) --c->scope_depth;
    }
}

// -Wunused-value, in C only: whether an expression statement is made of names, literals and operators with no effect, so its result is
// plainly not used ("a ? : b;", "x + 1;", "(T *)0;"). Names of volatile objects, calls, assignments, increments and casts to void are not.
static bool value_unused_plainly(Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 16) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Number: case NodeKind::Char: return true;
        case NodeKind::Name: {
            if (n.ref == 0) return false;
            const Decl& r = p->decls.data[n.ref];
            if (r.kind != DeclKind::Var && r.kind != DeclKind::Param) return false;
            QualType type = decl_type(s, n.ref, 0);
            return type != 0 && !is_unresolved(s, type) && !(canonical(s, type) & kQualVolatile) && canonical_type(s, type).kind != TypeKind::Array;
        }
        case NodeKind::Paren: return value_unused_plainly(s, n.first, depth + 1);
        case NodeKind::Unary: {
            Tok op = static_cast<Tok>(n.op);
            return (op == Tok::Minus || op == Tok::Plus || op == Tok::Tilde || op == Tok::Exclaim) && value_unused_plainly(s, n.first, depth + 1);
        }
        case NodeKind::Binary: return n.first != 0 && value_unused_plainly(s, n.first, depth + 1) && value_unused_plainly(s, p->nodes.data[n.first].next, depth + 1);
        case NodeKind::Conditional: {
            // (Its condition may have effects: "++a ? : b;". What it gives is what the other operands are.)
            for (u32 child = n.first != 0 ? p->nodes.data[n.first].next : 0; child != 0; child = p->nodes.data[child].next) {
                if (!value_unused_plainly(s, child, depth + 1)) return false;
            }
            return n.first != 0 && p->nodes.data[n.first].next != 0;
        }
        case NodeKind::CStyleCast: {
            const Node& type = p->nodes.data[n.first];
            if (type.kind != NodeKind::Type) return false;
            for (u32 t = type.tok; t < type.extra; ++t) {
                if (kw_at(s, t) == Kw::void_) return false;
            }
            return value_unused_plainly(s, type.next, depth + 1);
        }
        default: return false;
    }
}

static void check_function_statements(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body) return;
    StatementCheck c = {};
    c.s = s;
    check_statements(&c, d.init, 0, 0, 0);
    if (c.overflow) return;
    if (!c.local_labels) {
        for (u32 k = 0; k < c.repeated_count; ++k) sema_report(s, c.repeated[k], DiagSeverity::Error, DiagCode::LabelRedefined);
    }
    for (u32 g = 0; g < c.goto_count; ++g) {
        bool found = false;
        for (u32 l = 0; l < c.label_count && !found; ++l) found = tok_at(s, c.labels[l]).ident == tok_at(s, c.gotos[g]).ident;
        if (!found) sema_report(s, c.gotos[g], DiagSeverity::Error, DiagCode::UndeclaredLabel);
    }
    if (c.local_labels || p->lang_c) return;
    for (u32 g = 0; g < c.goto_count; ++g) {
        for (u32 l = 0; l < c.label_count; ++l) {
            if (tok_at(s, c.labels[l]).ident != tok_at(s, c.gotos[g]).ident) continue;
            for (u32 v = 0; v < c.var_count; ++v) {
                if (c.goto_tok[g] >= c.var_tok[v] || c.var_tok[v] >= c.labels[l]) continue;
                bool inside = false;
                for (u32 k = 0; k < c.label_depth[l] && !inside; ++k) inside = c.label_chain[l][k] == c.var_scope[v];
                if (inside) sema_report(s, c.goto_tok[g], DiagSeverity::Error, DiagCode::JumpBypassesVariable);
            }
        }
    }
}

// The initializer of a variable at namespace scope, of a data member, and the default of a parameter,
// typed as an expression in a body is, so that the errors found there are found here too:
// "int z = f(1);" with no f that takes 1, "int b = g();" with g declared nowhere.
// A parameter of the function named in a default argument's value, outside what is not evaluated: an error.
static void report_parameters_in_default(Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 64) return;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Sizeof: case NodeKind::SizeofPack: case NodeKind::Alignof: case NodeKind::Noexcept: case NodeKind::Typeid: case NodeKind::Lambda: case NodeKind::Requires:
        case NodeKind::Type:
            return;
        case NodeKind::Name:
            if (n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::Param && n.extra == n.tok) {
                sema_report(s, n.tok, DiagSeverity::Error, DiagCode::DefaultArgumentUsesParameter);
            }
            return;
        default: break;
    }
    for (u32 c = n.first; c != 0; c = p->nodes.data[c].next) report_parameters_in_default(s, c, depth + 1);
}

static void check_global_initializer(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.init == 0 || (d.flags & (kDeclTemplated | kDeclSpecialization))) return;
    if (d.kind == DeclKind::Var) {
        if (p->scopes.data[d.scope].kind != ScopeKind::Namespace) return;
    } else if (d.kind != DeclKind::Field && d.kind != DeclKind::Param) {
        return;
    }
    if (decl_is_dependent(s, decl)) return;
    if (d.kind == DeclKind::Param && !p->lang_c) report_parameters_in_default(s, d.init, 0);
    NodeKind k = p->nodes.data[d.init].kind;
    if (k == NodeKind::InitList || k == NodeKind::ParenInit || k == NodeKind::Body || k == NodeKind::Lambda) return;
    Typer t = {};
    typer_begin(s, &t, decl);
    if (t.in_template) return;
    type_expr(&t, d.init, 0);
    // (A value that no conversion makes the variable's number, enumeration or pointer type: see report_invalid_conversion.)
    if (d.kind == DeclKind::Var || d.kind == DeclKind::Field || d.kind == DeclKind::Param) {
        QualType type = decl_type(s, decl, 0);
        if (type != 0 && !is_unresolved(s, type)) report_invalid_initialization(s, &t, decl, type);
    }
}

// The "return e;" statements of a function (not of a lambda in it), each value checked against the function's
// return type where it is a number, an enumeration or a pointer: see report_invalid_conversion.
static void check_return_values(Sema* s, Typer* t, QualType type, u32 node, u32 depth) {
    const Parser* p = s->p;
    for (; node != 0; node = p->nodes.data[node].next) {
        const Node& n = p->nodes.data[node];
        switch (n.kind) {
            case NodeKind::Return:
                if (n.first != 0 && p->nodes.data[n.first].next == 0) report_invalid_conversion(s, t, type, n.first, false, true);
                continue;
            case NodeKind::Body: case NodeKind::Compound: case NodeKind::If: case NodeKind::Switch: case NodeKind::While: case NodeKind::Do:
            case NodeKind::For: case NodeKind::RangeFor: case NodeKind::Label: case NodeKind::Case: case NodeKind::Default: case NodeKind::Try:
            case NodeKind::Handler: case NodeKind::SehTry: case NodeKind::SehExcept: case NodeKind::SehFinally:
                if (n.kind == NodeKind::If && n.op != 0) continue;  // (if constexpr: one branch is not taken)
                if (depth < 100) check_return_values(s, t, type, n.first, depth + 1);
                break;
            default: continue;  // an expression, a declaration: no statement of this function inside
        }
    }
}

// In C, the expressions a function body has as statements: an expression statement, a condition, a "return" operand, typed
// as an expression in a body is, so that the errors found in them are found here (a name that is declared nowhere).
static void type_c_statements(Sema* s, Typer* t, u32 node, u32 depth, bool returns_value) {
    const Parser* p = s->p;
    for (; node != 0; node = p->nodes.data[node].next) {
        const Node& n = p->nodes.data[node];
        switch (n.kind) {
            case NodeKind::Return:
                if (n.first != 0) type_expr(t, n.first, 0);
                else if (returns_value && (s->options.warnings & kWarnReturnType)) sema_report(s, n.tok, DiagSeverity::Error, DiagCode::ReturnWithoutValue);
                continue;
            case NodeKind::Body: case NodeKind::Compound: case NodeKind::If: case NodeKind::Switch: case NodeKind::While: case NodeKind::Do:
            case NodeKind::For: case NodeKind::Label: case NodeKind::Case: case NodeKind::Default:
                if (depth < 100) type_c_statements(s, t, n.first, depth + 1, returns_value);
                break;
            default:
                if (n.kind >= NodeKind::Number && n.kind < NodeKind::Type && n.kind != NodeKind::Lambda && n.kind != NodeKind::StmtExpr) type_expr(t, node, 0);
                continue;
        }
    }
}

static void check_c_function_bodies(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (!p->lang_c || d.kind != DeclKind::Function || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body || (d.flags & kDeclHidden)) return;
    Typer t = {};
    typer_begin(s, &t, decl);
    bool returns_value = false;
    QualType ft = decl_type(s, decl, 0);
    if (ft != 0 && !is_unresolved(s, ft) && canonical_type(s, ft).kind == TypeKind::Function) {
        QualType rt = canonical_type(s, ft).a;
        if (rt != 0 && !is_unresolved(s, rt)) {
            const Type& r = canonical_type(s, rt);
            returns_value = r.kind == TypeKind::Pointer || (r.kind == TypeKind::Builtin && r.builtin != Builtin::Void);
        }
    }
    type_c_statements(s, &t, d.init, 0, returns_value);
}

static void check_returns(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body || p->lang_c) return;
    if ((d.flags & (kDeclTemplated | kDeclSpecialization)) || (p->scopes.data[d.scope].flags & kScopeTemplated) || decl_is_dependent(s, decl)) return;
    if (d.name == kNameConstructor || d.name == kNameDestructor) return;
    QualType ft = decl_type(s, decl, 0);
    if (ft == 0 || is_unresolved(s, ft)) return;
    const Type f = canonical_type(s, ft);
    if (f.kind != TypeKind::Function || f.a == 0 || is_unresolved(s, f.a)) return;
    const Type r = canonical_type(s, f.a);
    if (r.kind != TypeKind::Pointer && !(r.kind == TypeKind::Builtin && r.builtin != Builtin::Void)) return;
    Typer t = {};
    typer_begin(s, &t, decl);
    if (t.in_template) return;
    check_return_values(s, &t, f.a, d.init, 0);
}

// "A() : m(1) {}" where "m" is no member and no base class of A: not found, or a variable or function.
// "Unknown u;": a variable, field or parameter whose type is the one identifier before its name, and
// nothing is declared by that name anywhere (so no scope, base class or namespace can supply it).
// A variable, field or parameter with an attribute that applies to functions only, "int i __attribute__((flatten));" or
// "[[gnu::flatten]] int i;": an error. Only the attributes whose message is known to be that one.
static bool function_only_attribute(Sema* s, u32 tok) {
    const PpToken& word = tok_at(s, tok);
    if (word.kind != Tok::Identifier || word.reserved != 0) return false;
    Str text = ident_text(s, word.ident);
    if (text.len > 4 && text.data[0] == '_' && text.data[1] == '_' && text.data[text.len - 1] == '_' && text.data[text.len - 2] == '_') text = Str{text.data + 2, text.len - 4};
    return str_eq(text, str_lit("flatten")) || str_eq(text, str_lit("no_split_stack")) || str_eq(text, str_lit("no_speculative_load_hardening")) ||
           str_eq(text, str_lit("cfi_canonical_jump_table"));
}

// The attributes of a function that a variable given one ignores, with a warning (-Wignored-attributes).
static bool function_attribute_ignored_on_variable(Sema* s, u32 tok) {
    const PpToken& word = tok_at(s, tok);
    if (word.kind != Tok::Identifier || word.reserved != 0) return false;
    Str text = ident_text(s, word.ident);
    if (text.len > 4 && text.data[0] == '_' && text.data[1] == '_' && text.data[text.len - 1] == '_' && text.data[text.len - 2] == '_') text = Str{text.data + 2, text.len - 4};
    return str_eq(text, str_lit("leaf")) || str_eq(text, str_lit("noduplicate")) || str_eq(text, str_lit("returns_twice")) || str_eq(text, str_lit("no_stack_protector")) ||
           str_eq(text, str_lit("noinline")) || str_eq(text, str_lit("force_align_arg_pointer")) || str_eq(text, str_lit("malloc"));
}

static void check_function_only_attributes(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Field && d.kind != DeclKind::Param) || (d.name == 0 && d.kind != DeclKind::Param) || (d.flags & (kDeclTemplated | kDeclHidden | kDeclLambda))) return;
    const DeclSyntax* x = syntax_or_null(s, decl);
    if (x == nullptr || x->decl_end > p->toks.count) return;
    u32 nest = 0;  // (the parentheses of a declarator, "void (__attribute__((x)) *p)(void)", around the attribute)
    for (u32 t = x->spec_first; t < x->decl_end; ++t) {
        bool gnu = kw_at(s, t) == Kw::attribute && tok_is(s, t + 1, Tok::LParen) && tok_is(s, t + 2, Tok::LParen);
        bool std_list = tok_is(s, t, Tok::LSquare) && tok_is(s, t + 1, Tok::LSquare);
        if (!gnu && !std_list) {
            if (tok_is(s, t, Tok::LParen)) ++nest;
            else if (tok_is(s, t, Tok::RParen) && nest > 0) --nest;
            continue;
        }
        u32 depth = 0;
        u32 u = t + (gnu ? 1 : 0);
        for (; u < x->decl_end && u < t + 64; ++u) {
            if (tok_is(s, u, Tok::LParen) || tok_is(s, u, Tok::LSquare)) ++depth;
            else if (tok_is(s, u, Tok::RParen) || tok_is(s, u, Tok::RSquare)) {
                if (depth <= 1) break;
                --depth;
            }
            bool named = function_only_attribute(s, u) && (tok_is(s, u - 1, Tok::LParen) || tok_is(s, u - 1, Tok::Comma) || tok_is(s, u - 1, Tok::LSquare) || tok_is(s, u - 1, Tok::ColonColon));
            if (named && (!tok_is(s, u - 1, Tok::ColonColon) || (u >= 2 && tok_at(s, u - 2).kind == Tok::Identifier))) {
                sema_report(s, u, DiagSeverity::Error, DiagCode::FunctionOnlyAttribute);
                return;
            }
            bool ignored = nest == 0 && (s->options.warnings & kWarnIgnoredAttributes) && function_attribute_ignored_on_variable(s, u) &&
                           (tok_is(s, u - 1, Tok::LParen) || tok_is(s, u - 1, Tok::Comma)) && tok_is(s, u - 2, Tok::LParen);
            if (ignored) sema_report(s, u, DiagSeverity::Warning, DiagCode::IgnoredFunctionAttribute);
        }
        t = u;
    }
}

static void check_unknown_type(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Field && d.kind != DeclKind::Param) || d.name == 0 || d.tok < 2 || decl_is_dependent(s, decl)) return;
    const PpToken& type = tok_at(s, d.tok - 1);
    if (type.kind != Tok::Identifier || type.reserved != 0 || p->tok_ref.data[d.tok - 1] != 0) return;
    // (Only where it starts the declaration: not "const Unknown u" or "a::b u", which are left alone.)
    const PpToken& before = tok_at(s, d.tok - 2);
    if (before.kind != Tok::Semi && before.kind != Tok::LBrace && before.kind != Tok::RBrace && before.kind != Tok::LParen && before.kind != Tok::Comma) return;
    Str text = ident_text(s, type.ident);
    if (text.len == 0 || text.data[0] == '_' || (!p->lang_c && sema_name_is_declared(s, type.ident))) return;
    sema_report(s, d.tok - 1, DiagSeverity::Error, DiagCode::UnknownTypeName);
}

// "char a[1] = "f";": a string that does not fit the array of characters it initializes, in C++ (C only
// warns, and may leave the null character out). Only a plain array of one bound and a literal of the same kind of character.
static void check_string_fits(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Field) || p->lang_c || d.init == 0 || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclHidden | kDeclPack)) || decl_is_dependent(s, decl)) return;
    if (p->scopes.data[d.scope].flags & kScopeTemplated) return;
    u32 init = d.init;
    if (p->nodes.data[init].kind == NodeKind::InitList && p->nodes.data[init].first != 0 && p->nodes.data[init].first == p->nodes.data[init].last) init = p->nodes.data[init].first;
    if (p->nodes.data[init].kind != NodeKind::String) return;
    QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type c = canonical_type(s, type);
    if (c.kind != TypeKind::Array || (c.flags & (kTypeIncomplete | kTypeVariable))) return;
    const Type element = canonical_type(s, c.a);
    if (element.kind != TypeKind::Builtin || !builtin_is_integer(element.builtin) || element.builtin == Builtin::Bool) return;
    Expr e = string_type(s, p->nodes.data[init]);
    if (e.type == 0 || is_unresolved(s, e.type)) return;
    const Type lit = type_of(s, e.type);
    if (lit.kind != TypeKind::Array) return;
    const Type lit_element = canonical_type(s, lit.a);
    if (lit_element.kind != TypeKind::Builtin || builtin_size(lit_element.builtin) != builtin_size(element.builtin)) return;
    u64 chars = lit.b - 1;
    if (chars >= c.b) sema_report(s, d.tok, DiagSeverity::Error, DiagCode::StringTooLong);
}

// "double operator+(double, double);": an operator function of a namespace needs a parameter that is a class or an enumeration.
static void check_operator_parameters(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || p->lang_c || d.name < kNameOperatorTok || d.name >= kNameOperatorTok + static_cast<u32>(Tok::Count)) return;
    if (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclHidden | kDeclLambda | kDeclFriend) || decl_is_dependent(s, decl)) return;
    const Scope& home = p->scopes.data[d.scope];
    if (home.kind != ScopeKind::Namespace || (home.flags & kScopeTemplated)) return;
    QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Function) return;
    const Type f = canonical_type(s, type);
    if (f.c == 0) return;
    for (u32 i = 0; i < f.c; ++i) {
        QualType param = s->type_lists.data[f.b + i];
        if (param == 0 || is_unresolved(s, param)) return;
        Type t = canonical_type(s, param);
        if (t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef) {
            if (t.a == 0 || is_unresolved(s, t.a)) return;
            t = canonical_type(s, t.a);
        }
        if (t.kind != TypeKind::Builtin && t.kind != TypeKind::Pointer && t.kind != TypeKind::Array) return;
    }
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::OperatorNeedsClassParameter);
}

// The members of union `cls` that have a default member initializer, counting those of the unions without a
// name inside it: the number of them, and the second of them in `second`.
static u32 union_initializers(const Parser* p, u32 cls, u32* second, u32 so_far, u32 depth) {
    u32 count = so_far;
    if (depth > 8) return count;
    for (u32 c = p->decls.data[cls].first_child; c != 0; c = p->decls.data[c].next) {
        const Decl& m = p->decls.data[c];
        if (m.kind == DeclKind::Field && m.init != 0) {
            if (++count == 2 && *second == 0) *second = c;
        } else if (m.kind == DeclKind::Class && m.name == 0 && m.reserved == kClassAnonymousMember && (m.flags & kDeclUnion)) {
            count = union_initializers(p, c, second, count, depth + 1);
        }
    }
    return count;
}

// "union U { int x = 0; union { int y = 1; }; };": one member of a union is initialized at most.
static void check_union_initializers(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind == DeclKind::Class && d.name == 0 && d.reserved == kClassAnonymousMember && (d.flags & kDeclDefinition) && d.first_child == 0 &&
        !(d.flags & (kDeclTemplated | kDeclSpecialization | kDeclHidden | kDeclTypedefName))) {
        // "union {};": it declares nothing.
        sema_report(s, d.tok, DiagSeverity::Warning, DiagCode::DeclaresNothing);
        return;
    }
    if (d.kind != DeclKind::Class || !(d.flags & kDeclUnion) || !(d.flags & kDeclDefinition) || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclHidden))) return;
    if (d.name == 0 && d.reserved == kClassAnonymousMember) return;  // (counted with the union around it)
    for (u32 sc = d.scope, steps = 0; sc != 0 && steps < 64; sc = p->scopes.data[sc].parent, ++steps) {
        if (p->scopes.data[sc].flags & kScopeTemplated) return;
    }
    u32 second = 0;
    if (union_initializers(p, decl, &second, 0, 0) >= 2 && second != 0) sema_report(s, p->decls.data[second].tok, DiagSeverity::Error, DiagCode::UnionMembersInitialized);
}

// The condition of each static_assert, typed as an expression in a body is, so that the errors found in
// it are found. (Whether it holds is not judged.) In a function, where the function is; elsewhere, where
// the namespace or class is. Not in templates.
static void check_static_assert(Sema* s, const StaticAssertNote& note) {
    const Parser* p = s->p;
    u32 scope = note.scope;
    u32 owner = 0;
    for (u32 steps = 0; scope != 0 && steps < 64; scope = p->scopes.data[scope].parent, ++steps) {
        const Scope& sc = p->scopes.data[scope];
        if (sc.flags & kScopeTemplated) return;
        if (sc.kind == ScopeKind::TemplateParams) return;
        // (A lambda's own scope, or its captures', in a function: its body says what the function's own does, of "this" and its members.)
        if (sc.kind == ScopeKind::Function && sc.owner == 0 && sc.parent != 0) continue;
        if (sc.kind == ScopeKind::Function || sc.kind == ScopeKind::Class || sc.kind == ScopeKind::Namespace) {
            owner = sc.owner != 0 ? sc.owner : p->global_decl;
            break;
        }
    }
    if (owner == 0 || decl_is_dependent(s, owner)) return;
    Typer t = {};
    typer_begin(s, &t, owner);
    if (t.in_template) return;
    type_expr(&t, note.node, 0);
}

static void check_member_initializers(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body || decl_is_dependent(s, decl)) return;
    for (u32 child = p->nodes.data[d.init].first; child != 0; child = p->nodes.data[child].next) {
        const Node& n = p->nodes.data[child];
        if (n.kind != NodeKind::MemInit || n.extra != n.tok + 1) continue;
        // (Nothing found: no member and no base. Found, but a variable or a function: not one either.)
        if (n.ref != 0 && p->decls.data[n.ref].kind != DeclKind::Var && p->decls.data[n.ref].kind != DeclKind::Function) continue;
        const PpToken& word = tok_at(s, n.tok);
        if (word.kind != Tok::Identifier || word.reserved != 0) continue;
        Str text = ident_text(s, word.ident);
        if (text.len == 0 || text.data[0] == '_') continue;
        sema_report(s, n.tok, DiagSeverity::Error, DiagCode::MemberInitializerName);
    }
}

// A constructor of a union that initializes two of its members, "E() : a(1), b(2) {}": an error at the second. (A member of an anonymous
// struct counts as the struct; one of an anonymous union as itself.) Not outside the class, in a template, or for a base.
static void check_union_member_initializers(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body || d.scope == 0 || decl_is_dependent(s, decl) || p->lang_c) return;
    const Scope& home = p->scopes.data[d.scope];
    if (home.kind != ScopeKind::Class || home.owner == 0 || !(p->decls.data[home.owner].flags & kDeclUnion) || d.parent != home.owner) return;
    u32 first = 0;
    for (u32 child = p->nodes.data[d.init].first; child != 0; child = p->nodes.data[child].next) {
        const Node& n = p->nodes.data[child];
        if (n.kind != NodeKind::MemInit || n.ref == 0 || p->decls.data[n.ref].kind != DeclKind::Field) continue;
        u32 cur = n.ref;
        bool inside = false;
        for (u32 steps = 0; steps < 16; ++steps) {
            const Scope& sc = p->scopes.data[p->decls.data[cur].scope];
            if (sc.kind != ScopeKind::Class || sc.owner == 0) break;
            if (sc.owner == home.owner) {
                inside = true;
                break;
            }
            const Decl& owner = p->decls.data[sc.owner];
            if (owner.name != 0 || owner.reserved != kClassAnonymousMember) break;
            if (owner.flags & kDeclUnion) {
                // (Its own members count apart; check that it is one of this union's.)
                u32 up = sc.owner;
                for (u32 more = 0; more < 16; ++more) {
                    const Scope& us = p->scopes.data[p->decls.data[up].scope];
                    if (us.kind != ScopeKind::Class || us.owner == 0) break;
                    if (us.owner == home.owner) {
                        inside = true;
                        break;
                    }
                    up = us.owner;
                }
                break;
            }
            cur = sc.owner;
        }
        if (!inside) continue;
        if (first == 0) first = cur;
        else if (cur != first) {
            sema_report(s, n.tok, DiagSeverity::Error, DiagCode::UnionMembersInitialized);
            return;
        }
    }
}

// "using N::name;" where N is a namespace and the parser found no declaration of that name in it:
// an error. Only a plain qualifier of identifiers, outside templates.
static void check_using_declaration(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::UsingDecl || d.target != 0 || d.name == 0 || d.name >= kNameSpecial || p->lang_c) return;
    if ((d.flags & (kDeclTemplated | kDeclSpecialization | kDeclInheriting)) || (p->scopes.data[d.scope].flags & kScopeTemplated) || p->scopes.data[d.scope].kind == ScopeKind::TemplateParams) return;
    const PpToken& word = tok_at(s, d.tok);
    if (word.kind != Tok::Identifier || word.reserved != 0 || d.tok < 3 || !tok_is(s, d.tok - 1, Tok::ColonColon) || tok_is(s, d.tok + 1, Tok::Less)) return;
    // ("using Base::Base;" inherits constructors, whatever Base is an alias of.)
    if (tok_at(s, d.tok - 2).kind == Tok::Identifier && tok_at(s, d.tok - 2).ident == word.ident) return;
    u32 first = d.tok - 1;
    for (u32 steps = 0; steps < 16 && first >= 2 && tok_at(s, first - 1).kind == Tok::Identifier; ++steps) {
        first -= 1;
        if (first >= 2 && tok_is(s, first - 1, Tok::ColonColon)) first -= 1;
        else break;
    }
    // first: the qualifier's first token (an identifier), after "using" or "typename".
    if (!tok_is(s, d.tok - 1, Tok::ColonColon) || tok_at(s, first).kind != Tok::Identifier) return;
    const Kw before = kw_at(s, first - 1);
    if (before != Kw::using_ && before != Kw::typename_) return;
    QualType type = 0;
    bool is_namespace = false;
    Why why = Why::None;
    if (!read_qualifier(s, first, d.tok - 1, Env{}, &type, &is_namespace, &why)) return;
    if (!is_namespace) {
        // (A class: not found in it or its bases, either.)
        if (type == 0 || is_unresolved(s, type)) return;
        const Type c = canonical_type(s, type);
        if (c.kind != TypeKind::Record || c.d != 0 || c.a == 0 || decl_is_dependent(s, c.a)) return;
        u32 found = 0;
        u32 found_inst = 0;
        if (lookup_in_class(s, c.a, c.d, word.ident, &found, &found_inst, &why, 0) != Found::No) return;
    }
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::NoMember);
}

Str sema_print_expression_types(Sema* s, Arena* arena) {
    const Parser* p = s->p;
    expression_tables_begin(s);
    // A string literal that initializes an array of characters is not the array the literal
    // would otherwise be: it is a value of the type of the array it fills.
    for (u32 decl = 1; decl < p->decls.count; ++decl) {
        const Decl& d = p->decls.data[decl];
        if ((d.kind != DeclKind::Var && d.kind != DeclKind::Field) || d.init == 0 || d.init >= s->expr_types.count) continue;
        if (p->nodes.data[d.init].kind != NodeKind::String || decl_is_dependent(s, decl)) continue;
        QualType type = decl_type(s, decl, 0);
        if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Array) continue;
        s->expr_types.data[d.init] = canonical(s, type);
        s->expr_info.data[d.init] = kPrvalue;
    }
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_constexpr_variable(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_constexpr_import(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_function_statements(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_member_initializers(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_union_member_initializers(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_global_initializer(s, decl);
    for (u32 i = 0; i < p->static_asserts.count; ++i) check_static_assert(s, p->static_asserts.data[i]);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_unknown_type(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_union_initializers(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_string_fits(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_operator_parameters(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_function_only_attributes(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_using_declaration(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_incomplete_object(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_reference_initialized(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_union_virtual(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_local_class_member(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_qualified_friend(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_specifier_use(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_declaration_forms(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_redefinition(s, decl);
    check_unused_variables(s, arena);
    if (s->options.warnings & kWarnDeprecated) {
        for (u32 decl = 1; decl < p->decls.count; ++decl) check_deprecated_copy(s, decl);
    }
    Annotation a = {};
    a.s = s;
    u64 start = arena->pos;
    parse_print_bodies(s->p, arena, annotate_expression, &a);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_constexpr_call(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_returns(s, decl);
    for (u32 decl = 1; decl < p->decls.count; ++decl) check_c_function_bodies(s, decl);
    // The bodies of the template instances that calls resolved to: typing one may ask for more.
    for (u32 i = 0; i < s->body_insts.count; ++i) {
        Entity body = s->body_insts.data[i];
        QualType type = decl_type(s, body.decl, body.inst);
        if (type == 0 || is_unresolved(s, type)) continue;
        std::memcpy(arena_push(arena, 6, 1), "@inst ", 6);
        u64 type_at = arena->pos;
        sema_print_type(s, canonical(s, type), arena);
        *static_cast<char*>(arena_push(arena, 1, 1)) = ' ';
        u64 class_at = arena->pos;
        put_class_instance(s, body.decl, body.inst, arena);
        *static_cast<char*>(arena_push(arena, 1, 1)) = ' ';
        u64 own_at = arena->pos;
        // The function template's own arguments, which its type need not show.
        const Inst& own = s->insts.data[body.inst];
        if (own.tmpl != 0 && s->p->decls.data[own.tmpl].kind == DeclKind::FunctionTemplate && own.bind_count != 0) {
            put_text(arena, str_lit("<"));
            bool first = true;
            put_instance_args(s, s->targs.data + own.first_bind, own.bind_count, arena, &first);
            put_text(arena, str_lit(">"));
        } else {
            put_text(arena, str_lit("-"));
        }
        char* text = reinterpret_cast<char*>(arena->base);
        for (u64 k = type_at; k < arena->pos; ++k) {
            if (text[k] == ' ' && k + 1 != class_at && k + 1 != own_at) text[k] = '~';
        }
        *static_cast<char*>(arena_push(arena, 1, 1)) = ' ';
        a.function = 0;
        a.inst = body.inst;
        a.undecided = false;
        parse_print_body(s->p, arena, body.decl, annotate_expression, &a, annotate_branch);
    }
    return Str{reinterpret_cast<const char*>(arena->base) + start, arena->pos - start};
}

// The type of the string literal at `node`, an array of its characters ("const char[3]" of
// "ab"); 0 for one with a suffix or one not read here.
QualType string_literal_type(Sema* s, u32 node) {
    const Node& n = s->p->nodes.data[node];
    if (n.kind != NodeKind::String) return 0;
    return string_type(s, n).type;
}

QualType generic_control_type(Sema* s, u32 node, Env env) {
    Typer t = {};
    t.s = s;
    t.env = env;
    t.function = env.of;
    t.judging = true;
    ++s->unevaluated;
    Expr e = type_expr(&t, node, 0);
    --s->unevaluated;
    return e.type != 0 && !is_unresolved(s, e.type) ? decayed(s, e) : 0;
}

QualType lvalue_converted(Sema* s, const Expr& e) { return decayed(s, e); }

}  // namespace uc
