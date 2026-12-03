// Writes the declarations a parse found as text, for checking against clang's -ast-list.
#include <cstring>

#include "parse/parse_internal.h"

namespace uc {

namespace {

struct Out {
    Arena* arena;
    Arena* scratch;
    char* data;
    u64 len;
};

void put(Out* out, Str s) {
    if (s.len == 0) return;
    // The output is the only thing pushed on its arena, so it stays one block.
    char* at = static_cast<char*>(arena_push(out->arena, s.len, 1));
    if (out->data == nullptr) out->data = at;
    std::memcpy(at, s.data, s.len);
    out->len += s.len;
}

void put_ident(Parser* p, Out* out, u32 ident) { put(out, strtab_get(&p->pp->session->idents, StrId{ident})); }

void put_token(Parser* p, Out* out, u32 tok) {
    if (tok >= p->toks.count) return;
    Temp temp = temp_begin(out->scratch);
    put(out, pp_spelling(p->pp, out->scratch, p->toks.data[tok]));
    temp_end(temp);
}

bool is_local(const Parser* p, u32 scope) {
    for (;;) {
        const Scope& s = p->scopes.data[scope];
        switch (s.kind) {
            case ScopeKind::Block: return true;
            // A function type's parameters belong to no function, unlike a declaration's.
            case ScopeKind::Function: return s.owner != 0 || s.reserved == kScopeOfLambda;
            case ScopeKind::TemplateParams: {
                if (s.owner == 0) return false;
                const Decl& owner = p->decls.data[s.owner];
                if (s.reserved != 0 || owner.kind != DeclKind::Function) return is_local(p, owner.scope);
                return true;
            }
            default: return false;
        }
    }
}

void put_class_name(Parser* p, Out* out, u32 scope) {
    u32 owner = scope != 0 ? p->scopes.data[scope].owner : 0;
    if (owner != 0 && p->decls.data[owner].name != 0 && p->decls.data[owner].name < kNameSpecial) {
        put_ident(p, out, p->decls.data[owner].name);
    } else {
        put(out, str_lit("(anon)"));
    }
}

// The declaration's own name, without qualifiers.
void put_name(Parser* p, Out* out, u32 decl, bool qualifier) {
    const Decl& d = p->decls.data[decl];
    if (d.name == 0) {
        if (d.flags & kDeclTypedefName) {
            // As a qualifier it stays unnamed.
            if (qualifier) {
                put(out, str_lit("(anon)"));
            } else {
                put_ident(p, out, d.target);
            }
        } else if (d.kind == DeclKind::Decomposition) {
            put(out, str_lit("["));
            bool first = true;
            for (u32 t = d.tok + 1; t < p->toks.count && p->toks.data[t].kind != Tok::RSquare; ++t) {
                if (!is_ident(p->toks.data[t])) continue;
                if (!first) put(out, str_lit(", "));
                first = false;
                put_ident(p, out, p->toks.data[t].ident);
            }
            put(out, str_lit("]"));
        } else if (d.kind == DeclKind::UsingDirective) {
            put(out, str_lit("(using-directive)"));
        } else if (d.kind == DeclKind::Class || d.kind == DeclKind::Enum || !is_local(p, d.scope)) {
            put(out, str_lit("(anon)"));
        }
        return;
    }
    if (d.flags & kDeclInheriting) {
        u32 names[16] = {};
        u32 count = qualifier_names(p, d.tok, names, 16);
        for (u32 i = 0; i < count; ++i) {
            if (i != 0) put(out, str_lit("::"));
            put_ident(p, out, i == 0 && d.target != 0 ? p->decls.data[d.target].name : p->toks.data[names[i]].ident);
        }
        // "using Base::Base;" names the type Base; "using Alias::Base;" the type Alias::Base.
        if (count != 0 && p->toks.data[names[count - 1]].ident != d.name) {
            put(out, str_lit("::"));
            put_ident(p, out, d.name);
        }
        if (count != 0) return;
    }
    if (d.name < kNameSpecial) {
        put_ident(p, out, d.name);
        return;
    }
    switch (d.name) {
        case kNameConstructor: put_class_name(p, out, d.scope); return;
        case kNameDestructor:
            put(out, str_lit("~"));
            put_class_name(p, out, d.scope);
            return;
        case kNameConversion: put(out, str_lit("operator conv")); return;
        case kNameLiteralOperator: {
            put(out, str_lit("operator\"\""));
            if (d.tok + 1 < p->toks.count) {
                const PpToken& literal = p->toks.data[d.tok + 1];
                if (literal.length > 2) {
                    Temp temp = temp_begin(out->scratch);
                    Str spelling = pp_spelling(p->pp, out->scratch, literal);
                    if (spelling.len > 2) put(out, Str{spelling.data + 2, spelling.len - 2});
                    temp_end(temp);
                } else {
                    put_token(p, out, d.tok + 2);
                }
            }
            return;
        }
        case kNameOperatorNew: put(out, str_lit("operator new")); return;
        case kNameOperatorDelete: put(out, str_lit("operator delete")); return;
        case kNameOperatorNewArray: put(out, str_lit("operator new[]")); return;
        case kNameOperatorDeleteArray: put(out, str_lit("operator delete[]")); return;
        case kNameOperatorCall: put(out, str_lit("operator()")); return;
        case kNameOperatorSubscript: put(out, str_lit("operator[]")); return;
        case kNameOperatorCoAwait: put(out, str_lit("operator co_await")); return;
        case kNameDeductionGuide:
            put(out, str_lit("(guide "));
            if (d.target != 0) put_ident(p, out, d.target);
            put(out, str_lit(")"));
            return;
        case kNameAnonNamespace: put(out, str_lit("(anon)")); return;
        default: break;
    }
    put(out, str_lit("operator"));
    put_token(p, out, d.tok + 1);
}

struct Part {
    u32 decl;
    bool function;
};

void put_qualified(Parser* p, Out* out, u32 decl) {
    const Decl& d = p->decls.data[decl];
    Part parts[64];  // plain-data-ok: filled below up to `count`
    u32 count = 0;
    bool bare = false;
    bool first = true;
    bool in_requires = false;
    // An enumerator is its enum's, whose name is left out unless it is scoped: inside a
    // function that still leaves "f()::A".
    if (d.kind == DeclKind::Enumerator) first = false;
    for (u32 s = d.scope; s > 1 && count < 64;) {
        const Scope& scope = p->scopes.data[s];
        switch (scope.kind) {
            case ScopeKind::Block:
                if (first) bare = true;
                s = scope.parent;
                break;
            case ScopeKind::Redirect:
                s = scope.parent;
                continue;
            case ScopeKind::Function:
                if (scope.reserved == kScopeOfRequires) {
                    // A requires-expression's parameters belong to what the expression is
                    // written in: a function's body or prototype, or else a namespace or class.
                    in_requires = true;
                    s = scope.parent;
                    continue;
                }
                if (first) bare = true;
                if (scope.owner != 0) {
                    parts[count++] = {scope.owner, true};
                    s = p->decls.data[scope.owner].scope;
                } else {
                    // A lambda is an unnamed class's operator().
                    if (scope.reserved == kScopeOfLambda) parts[count++] = {0, true};
                    s = scope.parent;
                }
                break;
            case ScopeKind::TemplateParams: {
                if (scope.owner == 0) {
                    s = scope.parent;
                    continue;
                }
                const Decl& owner = p->decls.data[scope.owner];
                s = owner.scope;
                if (scope.reserved != 0) {
                    // "template <class T> void A<T>::f() {}": this T is nobody's, in clang's tree.
                    if (first) bare = true;
                    if (bare) break;
                    continue;
                }
                if (owner.kind == DeclKind::Class) {
                    if (first && (owner.flags & kDeclGuided)) {
                        bare = true;
                        break;
                    }
                    parts[count++] = {scope.owner, false};
                } else if (owner.kind == DeclKind::Function) {
                    if (in_requires) continue;  // in the requires-clause of a function template's head
                    if (first) bare = true;
                    parts[count++] = {scope.owner, true};
                } else {
                    continue;
                }
                break;
            }
            case ScopeKind::Class:
            case ScopeKind::Enum:
                parts[count++] = {scope.owner, false};
                s = p->decls.data[scope.owner].scope;
                break;
            case ScopeKind::Namespace: {
                // An inline namespace is named only where the namespace around it has the
                // name too ("std::_Binary_hypot::hypot" next to "std::hypot").
                u32 inner_name = count == 0 ? d.name : parts[count - 1].decl != 0 ? p->decls.data[parts[count - 1].decl].name : 0;
                bool named = !(p->decls.data[scope.owner].flags & kDeclInline) ||
                             (inner_name != 0 && inner_name < kNameSpecial && lookup_local(p, scope.parent, inner_name) != 0);
                if (named) parts[count++] = {scope.owner, false};
                s = scope.parent;
                break;
            }
            default:
                s = scope.parent;
                break;
        }
        if (bare) break;
        first = false;
    }
    if (!bare) {
        for (u32 i = count; i-- > 0;) {
            if (parts[i].decl == 0) {
                put(out, str_lit("(anon)::operator()()::"));
                continue;
            }
            put_name(p, out, parts[i].decl, true);
            put(out, parts[i].function ? str_lit("()::") : str_lit("::"));
        }
    }
    put_name(p, out, decl, false);
}

}  // namespace

static const char* const kKindNames[] = {
    "None",      "Namespace", "NamespaceAlias",    "UsingDirective",     "UsingDecl",             "UsingEnum",     "Typedef",
    "Class",     "Enum",      "Enumerator",        "Var",                "Field",                 "Function",      "Param",
    "TypeParam", "ValueParam", "TemplateParam",    "ClassTemplate",      "FunctionTemplate",      "VarTemplate",   "AliasTemplate",
    "Concept",   "Binding",   "Decomposition",
};

Str parse_dump_declarations(Parser* p, Arena* arena, bool kinds) {
    Out out = {};
    out.arena = arena;
    out.scratch = &p->arena;
    // Children before siblings, without recursion: the tree can be deep. With `kinds`, the end
    // of each namespace and class is marked: clang puts the variable templates it
    // instantiated there, and the comparison has to know where that is.
    u32 decl = p->decls.data[p->global_decl].first_child;
    while (decl != 0) {
        put_qualified(p, &out, decl);
        const Decl& d = p->decls.data[decl];
        if (kinds) {
            put(&out, str_lit("\t"));
            put(&out, str_from_cstr(kKindNames[static_cast<u32>(d.kind)]));
            // A using-declaration that inherits constructors: clang names it by a type, as
            // its type checking sees that type.
            if (d.kind == DeclKind::UsingDecl && d.reserved != 0) put(&out, str_lit("OfConstructors"));
            // A friend that names a function template's specialization: clang lists the
            // specialization it made, with the template's parameter names and, if it went on to
            // instantiate the body, everything in that.
            if (d.kind == DeclKind::Function && d.reserved == 2) put(&out, str_lit("OfFriend"));
            // A static data member of a class template: clang lists it again wherever it
            // instantiated it, which the comparison has to tell from a member of a plain class.
            if (d.kind == DeclKind::Var) {
                for (u32 s = d.scope; s > 1; s = p->scopes.data[s].parent) {
                    const Scope& scope = p->scopes.data[s];
                    if (scope.kind == ScopeKind::Redirect || scope.kind == ScopeKind::TemplateParams) continue;
                    if (scope.kind != ScopeKind::Class) break;
                    if (p->decls.data[scope.owner].flags & (kDeclTemplated | kDeclSpecialization)) {
                        put(&out, str_lit("OfTemplate"));
                        break;
                    }
                }
            }
        }
        put(&out, str_lit("\n"));
        if (d.first_child != 0) {
            decl = d.first_child;
            continue;
        }
        for (;;) {
            const Decl& done = p->decls.data[decl];
            if (kinds && decl != p->global_decl && (done.kind == DeclKind::Namespace || done.kind == DeclKind::Class)) {
                put(&out, str_lit("\tEnd\n"));
            }
            if (decl == p->global_decl || done.next != 0) break;
            decl = done.parent;
        }
        if (decl == p->global_decl) break;
        decl = p->decls.data[decl].next;
    }
    if (kinds) put(&out, str_lit("\tEnd\n"));
    return Str{out.data, out.len};
}

}  // namespace uc
