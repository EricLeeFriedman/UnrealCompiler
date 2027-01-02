// Writes the declarations a parse found as text, for checking against clang's -ast-list.
#include <cstring>

#include "parse/parse_internal.h"

namespace uc {

namespace {

struct Out {
    Arena* arena;    // null: nothing is written
    Arena* scratch;
    char* data;
    u64 len;
};

void put(Out* out, Str s) {
    if (s.len == 0 || out->arena == nullptr) return;
    // The output is the only thing pushed on its arena, so it stays one block.
    char* at = static_cast<char*>(arena_push(out->arena, s.len, 1));
    if (out->data == nullptr) out->data = at;
    std::memcpy(at, s.data, s.len);
    out->len += s.len;
}

void put_ident(Parser* p, Out* out, u32 ident) { put(out, strtab_get(&p->pp->session->idents, StrId{ident})); }

void put_token(Parser* p, Out* out, u32 tok) {
    if (tok >= p->toks.count || out->arena == nullptr) return;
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

Str parse_print_declarations(Parser* p, Arena* arena, bool kinds) {
    Out out = {};
    out.arena = arena;
    out.scratch = &p->arena;
    // Children before siblings, without recursion: the tree can be deep. With `kinds`, the end
    // of each namespace and class is marked: clang puts the variable templates it
    // instantiated there, and the comparison has to know where that is.
    u32 decl = p->decls.data[p->global_decl].first_child;
    while (decl != 0) {
        const Decl& d = p->decls.data[decl];
        // (A template parameter the parser invented for "auto" of an abbreviated function
        // template is not one clang lists.)
        bool invented = d.kind == DeclKind::TemplateTypeParam && d.name == 0 && kw_of(p->toks.data[d.tok]) == Kw::auto_;
        u64 line_at = out.len;
        u64 arena_at = arena_pos(arena);
        put_qualified(p, &out, decl);
        if (kinds) {
            put(&out, str_lit("\t"));
            put(&out, str_from_cstr(kKindNames[static_cast<u32>(d.kind)]));
            // A using-declaration that inherits constructors: clang names it by a type, as
            // its type checking sees that type.
            if (d.kind == DeclKind::UsingDecl && (d.reserved & 0xF) != 0) put(&out, str_lit("OfConstructors"));
            // A friend that names a function template's specialization: clang lists the
            // specialization it made, with the template's parameter names and, if it went on to
            // instantiate the body, everything in that.
            if (d.kind == DeclKind::Function && (d.reserved & 0xF) == 2) put(&out, str_lit("OfFriend"));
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
        if (invented) {
            out.len = line_at;
            arena_reset_to(arena, arena_at);
            if (line_at == 0) out.data = nullptr;
        }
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

namespace {

bool inside_function(const Parser* p, u32 scope) {
    for (u32 s = scope; s > 1; s = p->scopes.data[s].parent) {
        ScopeKind kind = p->scopes.data[s].kind;
        if (kind == ScopeKind::Block) return true;
        if (kind == ScopeKind::Function && (p->scopes.data[s].owner != 0 || p->scopes.data[s].reserved == kScopeOfLambda)) return true;
    }
    return false;
}

const char* body_word(NodeKind kind) {
    switch (kind) {
        case NodeKind::Number: return "Number";
        case NodeKind::Char: return "Char";
        case NodeKind::String: return "String";
        case NodeKind::Bool: return "Bool";
        case NodeKind::Nullptr: return "Nullptr";
        case NodeKind::This: return "This";
        case NodeKind::Conditional: return "Cond";
        case NodeKind::CStyleCast: return "CCast";
        case NodeKind::NamedCast: return "NamedCast";
        case NodeKind::New: return "New";
        case NodeKind::Delete: return "Delete";
        case NodeKind::Sizeof: return "Sizeof";
        case NodeKind::SizeofPack: return "SizeofPack";
        case NodeKind::PackIndex: return "PackIndex";
        case NodeKind::Alignof: return "Alignof";
        case NodeKind::Noexcept: return "Noexcept";
        case NodeKind::Typeid: return "Typeid";
        case NodeKind::TypeTrait: return "TypeTrait";
        case NodeKind::Lambda: return "Lambda";
        case NodeKind::Throw: return "Throw";
        case NodeKind::Fold: return "Fold";
        case NodeKind::StmtExpr: return "StmtExpr";
        case NodeKind::Compound: return "Compound";
        case NodeKind::Null: return "Null";
        case NodeKind::DeclStmt: return "DeclStmt";
        case NodeKind::Label: return "Label";
        case NodeKind::Case: return "Case";
        case NodeKind::Default: return "Default";
        case NodeKind::If: return "If";
        case NodeKind::Switch: return "Switch";
        case NodeKind::While: return "While";
        case NodeKind::Do: return "Do";
        case NodeKind::For: return "For";
        case NodeKind::RangeFor: return "RangeFor";
        case NodeKind::Return: return "Return";
        case NodeKind::CoReturn: return "CoReturn";
        case NodeKind::Break: return "Break";
        case NodeKind::Continue: return "Continue";
        case NodeKind::Goto: return "Goto";
        case NodeKind::Try: return "Try";
        case NodeKind::Handler: return "Handler";
        case NodeKind::SehTry: return "SehTry";
        case NodeKind::SehExcept: return "SehExcept";
        case NodeKind::SehFinally: return "SehFinally";
        case NodeKind::SehLeave: return "SehLeave";
        case NodeKind::Asm: return "Asm";
        default: return nullptr;
    }
}

bool is_expression_word(NodeKind kind) {
    switch (kind) {
        case NodeKind::Number: case NodeKind::Char: case NodeKind::String: case NodeKind::Bool: case NodeKind::Nullptr: case NodeKind::This:
        case NodeKind::Conditional: case NodeKind::CStyleCast: case NodeKind::NamedCast: case NodeKind::New: case NodeKind::Delete:
        case NodeKind::Sizeof: case NodeKind::SizeofPack: case NodeKind::Alignof: case NodeKind::Noexcept: case NodeKind::Typeid:
        case NodeKind::TypeTrait: case NodeKind::Throw: case NodeKind::Unary: case NodeKind::Postfix: case NodeKind::Binary:
        case NodeKind::Comma: case NodeKind::Assign:
            return true;
        default: return false;
    }
}

// On put_body's stack: the body of a lambda ends here.
const u32 kLambdaEnd = 0xFFFFFFFFu;
const u32 kOperandEnd = 0xFFFFFFFDu;     // an operand that is not evaluated ends here
const u32 kOperandBegin = 0xFFFFFFFCu;   // one begins, where what is before it on the stack is evaluated
const u32 kEmptyCompound = 0xFFFFFFFEu;  // a branch of an "if constexpr" that is not taken

struct Annotator {
    BodyAnnotation annotate;
    void* context;
    u32 function;
    BodyBranch branch;
};

void put_body(Parser* p, Out* out, u32 root, const Annotator& annotator) {
    Temp temp = temp_begin(out->scratch);
    Array<u32> stack = {};
    stack.init(out->scratch);
    stack.push(root);
    u32 kids[4] = {};
    enum : u32 { kMaxLambdas = 8 };
    u32 lambdas[kMaxLambdas] = {};  // the lambdas whose bodies the current node is inside
    u32 lambda_count = 0;           // may be more than are kept
    u32 operands = 0;               // the operands that are not evaluated the current node is inside
    u32 callee = 0;                 // what the last call calls, "a.f" of "a.f(1)": judged with the call
    u32 accessed = 0;               // in a program with properties, what is assigned to or subscripted, "a.p" of "a.p = 1": judged with that
    while (stack.count != 0) {
        u32 id = stack.pop();
        if (id == kLambdaEnd) {
            --lambda_count;
            continue;
        }
        if (id == kOperandBegin) {
            ++operands;
            continue;
        }
        if (id == kOperandEnd) {
            --operands;
            continue;
        }
        if (id == kEmptyCompound) {
            put(out, str_lit(" Compound"));
            continue;
        }
        if (id & kBodyCondition) {
            Temp note = temp_begin(out->scratch);
            put(out, annotator.annotate(annotator.context, id | (operands != 0 ? kBodyUnevaluated : 0u), annotator.function, lambdas, min_of<u32>(lambda_count, kMaxLambdas), out->scratch));
            temp_end(note);
            continue;
        }
        const Node& n = p->nodes.data[id];
        const char* word = body_word(n.kind);
        if (word != nullptr) {
            put(out, str_lit(" "));
            put(out, str_from_cstr(word));
        }
        switch (n.kind) {
            case NodeKind::Unary:
            case NodeKind::Extension:
            case NodeKind::CoAwait:
                put(out, str_lit(" Unary:"));
                put_token(p, out, n.tok);
                break;
            case NodeKind::Postfix:
                put(out, str_lit(" Postfix:"));
                put_token(p, out, n.tok);
                break;
            case NodeKind::Binary:
            case NodeKind::Comma:
                put(out, str_lit(" Binary:"));
                put_token(p, out, n.tok);
                break;
            case NodeKind::Assign:
                put(out, str_lit(" Assign:"));
                put_token(p, out, n.tok);
                break;
            default: break;
        }
        if (n.kind == NodeKind::Call || (n.kind == NodeKind::Paren && id == callee)) callee = n.first;
        // (What is assigned to a property and what is in the brackets after it are arguments of its functions, so the property is
        // no value of its own there.)
        const bool for_property = id == accessed;
        if (p->has_properties && (n.kind == NodeKind::Assign || n.kind == NodeKind::Subscript || (n.kind == NodeKind::Paren && for_property))) accessed = n.first;
        const bool accessor = n.kind == NodeKind::Member || n.kind == NodeKind::Subscript;
        const bool judged_with_another = (accessor && id == callee) || (for_property && (accessor || n.kind == NodeKind::Name || n.kind == NodeKind::Paren));
        if (annotator.annotate != nullptr && !judged_with_another &&
            (is_expression_word(n.kind) || accessor || n.kind == NodeKind::Call || n.kind == NodeKind::Name || n.kind == NodeKind::DeclStmt || n.kind == NodeKind::Construct ||
             n.kind == NodeKind::Lambda)) {
            Temp note = temp_begin(out->scratch);
            put(out, annotator.annotate(annotator.context, id | (operands != 0 ? kBodyUnevaluated : 0u), annotator.function, lambdas, min_of<u32>(lambda_count, kMaxLambdas), out->scratch));
            temp_end(note);
        }
        u32 discarded = 0;  // a branch that is read and that uses nothing, and another
        u32 discarded_too = 0;
        switch (n.kind) {
            case NodeKind::Requires:
            case NodeKind::Type:
                continue;
            case NodeKind::DeclStmt: {
                // The initializers of the variables it declares, not what a local class holds.
                for (u32 decl = n.extra; decl-- > n.ref;) {
                    const Decl& d = p->decls.data[decl];
                    if ((d.kind == DeclKind::Var || d.kind == DeclKind::Decomposition) && d.parent == n.last && d.init != 0) stack.push(d.init);
                }
                continue;
            }
            case NodeKind::RangeFor: {
                // As clang has them: the init-statement, the range, the declaration, the body.
                u32 count = 0;
                for (u32 child = n.first; child != 0 && count < 4; child = p->nodes.data[child].next) kids[count++] = child;
                if (count >= 3) {
                    u32 swap = kids[count - 3];
                    kids[count - 3] = kids[count - 2];
                    kids[count - 2] = swap;
                }
                while (count-- > 0) stack.push(kids[count]);
                continue;
            }
            case NodeKind::New: {
                // As clang has them: the array bound, the initializer, the placement arguments.
                u32 placement = 0;
                u32 init = 0;
                u32 bound = 0;
                for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                    NodeKind kind = p->nodes.data[child].kind;
                    if (kind == NodeKind::NewPlacement) {
                        placement = child;
                    } else if (kind == NodeKind::ParenInit || kind == NodeKind::InitList) {
                        init = child;
                    } else if (kind != NodeKind::Type) {
                        bound = child;
                    }
                }
                if (placement != 0) stack.push(placement);
                if (init != 0) stack.push(init);
                if (bound != 0) stack.push(bound);
                continue;
            }
            case NodeKind::Lambda:
                // Only the body.
                if (n.last != 0 && p->nodes.data[n.last].kind == NodeKind::Compound) {
                    if (lambda_count < kMaxLambdas) lambdas[lambda_count] = id;
                    ++lambda_count;
                    stack.push(kLambdaEnd);
                    stack.push(n.last);
                }
                continue;
            case NodeKind::If: {
                // "if constexpr" where the branch taken is known: the other is empty.
                int taken = n.op == 1 && annotator.branch != nullptr ? annotator.branch(annotator.context, id, annotator.function) : 0;
                if (taken == 0) break;
                bool has_init = (n.reserved & 1) != 0;
                bool has_else = (n.reserved & 2) != 0;
                u32 count = 0;
                for (u32 child = n.first; child != 0 && count < 4; child = p->nodes.data[child].next) kids[count++] = child;
                if (count != (has_init ? 1u : 0u) + 2u + (has_else ? 1u : 0u)) break;
                u32 then_at = has_init ? 2 : 1;
                if (taken > 2) {
                    if (taken != 3) discarded = kids[then_at];
                    if (taken != 4 && has_else) discarded_too = kids[then_at + 1];
                    break;
                }
                if (taken == 2) kids[then_at] = kEmptyCompound;
                if (taken == 1 && has_else) kids[then_at + 1] = kEmptyCompound;
                while (count-- > 0) stack.push(kids[count]);
                continue;
            }
            default: break;
        }
        if ((n.kind == NodeKind::Sizeof || n.kind == NodeKind::Alignof || n.kind == NodeKind::Noexcept) && n.first != 0) {
            ++operands;
            stack.push(kOperandEnd);
        }
        // Children, first on top.
        u64 from = stack.count;
        for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
            const bool unused = child == discarded || child == discarded_too;
            if (unused) stack.push(kOperandBegin);
            stack.push(child);
            if (unused) stack.push(kOperandEnd);
        }
        for (u64 a = from, b = stack.count; a + 1 < b; ++a, --b) {
            u32 swap = stack.data[a];
            stack.data[a] = stack.data[b - 1];
            stack.data[b - 1] = swap;
        }
        if (annotator.annotate == nullptr) continue;
        if (n.kind != NodeKind::If && n.kind != NodeKind::Switch && n.kind != NodeKind::While && n.kind != NodeKind::Do && n.kind != NodeKind::For && n.kind != NodeKind::Conditional) continue;
        // Before its condition: after the "do" statement's body or the statement before the condition.
        if (n.first == 0) continue;
        const bool second = n.kind == NodeKind::Do || n.kind == NodeKind::For || (n.kind != NodeKind::Conditional && (n.reserved & 1) != 0);
        const u32 before = second ? stack.pop() : 0;
        stack.push(id | kBodyCondition);
        if (second) stack.push(before);
    }
    temp_end(temp);
}

}  // namespace

// A function's name as the dump has it, then a tab, its body's words and a newline.
static void put_function(Parser* p, Out* out, u32 decl, BodyAnnotation annotate, void* context, BodyBranch branch) {
    const Decl& d = p->decls.data[decl];
    // Every operator function is "operator": clang writes a conversion's with its type.
    u64 name_at = out->len;
    put_name(p, out, decl, false);
    if (out->len - name_at > 8 && std::memcmp(out->data + name_at, "operator", 8) == 0) {
        arena_reset_to(out->arena, arena_pos(out->arena) - (out->len - name_at - 8));
        out->len = name_at + 8;
    }
    // The block, and a function-try-block's handlers: not the member initializers,
    // which clang lists in the order of the members. Each word is written after a
    // space, and the first of those becomes the tab.
    u64 words_at = out->len;
    const Node& body = p->nodes.data[d.init];
    if (body.op != 0) put(out, str_lit(" Try"));
    for (u32 child = body.first; child != 0; child = p->nodes.data[child].next) {
        if (p->nodes.data[child].kind != NodeKind::MemInit) put_body(p, out, child, Annotator{annotate, context, decl, branch});
    }
    if (out->arena == nullptr) return;
    if (out->len == words_at) put(out, str_lit(" "));  // no words at all
    out->data[words_at] = '\t';
    put(out, str_lit("\n"));
}

Str parse_print_body(Parser* p, Arena* arena, u32 function, BodyAnnotation annotate, void* context, BodyBranch branch) {
    Out out = {};
    out.arena = arena;
    out.scratch = &p->arena;
    const Decl& d = p->decls.data[function];
    if (d.kind != DeclKind::Function || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body) return Str{};
    put_function(p, &out, function, annotate, context, branch);
    return Str{out.data, out.len};
}

void parse_visit_node(Parser* p, u32 function, u32 node, BodyAnnotation annotate, void* context, BodyBranch branch) {
    Out out = {};
    out.scratch = &p->arena;
    put_body(p, &out, node, Annotator{annotate, context, function, branch});
}

void parse_visit_initializer(Parser* p, u32 decl, BodyAnnotation annotate, void* context, BodyBranch branch) {
    Out out = {};
    out.scratch = &p->arena;
    if (p->decls.data[decl].init != 0) put_body(p, &out, p->decls.data[decl].init, Annotator{annotate, context, decl, branch});
}

void parse_visit_member_initializers(Parser* p, u32 decl, BodyAnnotation annotate, void* context, BodyBranch branch) {
    Out out = {};
    out.scratch = &p->arena;
    const Decl& d = p->decls.data[decl];
    if (d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body) return;
    for (u32 child = p->nodes.data[d.init].first; child != 0; child = p->nodes.data[child].next) {
        if (p->nodes.data[child].kind == NodeKind::MemInit) put_body(p, &out, child, Annotator{annotate, context, decl, branch});
    }
}

Str parse_print_bodies(Parser* p, Arena* arena, BodyAnnotation annotate, void* context, const Slice<u32>* wanted, BodyBranch branch) {
    Out out = {};
    out.arena = arena;
    out.scratch = &p->arena;
    const auto put_if_body = [&](u32 decl) {
        const Decl& d = p->decls.data[decl];
        if (d.kind != DeclKind::Function || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body || inside_function(p, d.scope)) return;
        put_function(p, &out, decl, annotate, context, branch);
    };
    if (wanted != nullptr) {
        for (u32 decl : *wanted) put_if_body(decl);
        return Str{out.data, out.len};
    }
    u32 decl = p->decls.data[p->global_decl].first_child;
    while (decl != 0) {
        put_if_body(decl);
        const Decl& d = p->decls.data[decl];
        if (d.first_child != 0) {
            decl = d.first_child;
            continue;
        }
        while (decl != p->global_decl && p->decls.data[decl].next == 0) decl = p->decls.data[decl].parent;
        if (decl == p->global_decl) break;
        decl = p->decls.data[decl].next;
    }
    return Str{out.data, out.len};
}

}  // namespace uc
