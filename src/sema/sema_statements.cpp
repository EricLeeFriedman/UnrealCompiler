// What is wrong with the statements of a function whatever the expressions in them do: a value returned from a function that gives none,
// two equal case labels, one that jumps past a variable's initializer, a handler after "catch (...)".
//
// Each check reports only what is certain, and leaves alone what depends on a template parameter.
#include "sema/sema_internal.h"

namespace uc {

namespace {

const u32 kMaxCases = 512;  // of one switch: the labels after these are not compared

struct StatementWalk {
    Sema* s;
    Typer* t;
    bool gives_nothing;  // the function returns void, or is a constructor or destructor
    bool builds;         // it is a constructor or destructor
    bool gives_value;    // it returns something else, so "return;" gives too little
};

// The case and default labels of one switch, not those of a switch in it.
struct SwitchLabels {
    u64 values[kMaxCases];
    u32 count;
};

bool is_scalar_value(Sema* s, QualType type) {
    const Type c = canonical_type(s, type);
    return (c.kind == TypeKind::Builtin && c.builtin != Builtin::Void) || c.kind == TypeKind::Pointer || c.kind == TypeKind::Enum || c.kind == TypeKind::Record || c.kind == TypeKind::MemberPointer;
}

// Whether the statement at `node`, "int x = 1;", declares a variable that a jump may not go past: one with an initializer, or one of a
// type that is not trivial.
bool declares_what_is_made(Sema* s, const Node& n) {
    const Parser* p = s->p;
    for (u32 x = n.ref; x < n.extra && x < p->decls.count; ++x) {
        const Decl& v = p->decls.data[x];
        if (v.kind != DeclKind::Var || v.parent != n.last || (v.flags & kDeclTemplated) || has_specifier(s, x, Kw::static_) || has_specifier(s, x, Kw::extern_) || has_specifier(s, x, Kw::typedef_)) continue;
        bool wrong = false;  // (one declared twice is nothing a jump goes past)
        for (u32 i = 0; i < s->diags.count && !wrong; ++i) wrong = s->diags.data[i].tok == v.tok && static_cast<DiagCode>(s->diags.data[i].code) == DiagCode::LocalRedefined;
        if (wrong) continue;
        if (v.init != 0) return true;
        const QualType type = decl_type(s, x, 0);
        if (type != 0 && !is_unresolved(s, type) && type_is_trivial(s, type) == 0) return true;
    }
    return false;
}

void case_label(StatementWalk* w, SwitchLabels* labels, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (n.op != 0 || n.first == 0) return;  // ("case 1 ... 3:")
    Value v = {};
    Why why = Why::None;
    if (!eval_number_node(s, n.first, w->t->env, &v, &why)) {
        // (A variable that is neither const nor a reference has no value here, whatever is in it.)
        const Node& value = p->nodes.data[n.first];
        if (value.kind != NodeKind::Name || value.ref == 0 || value.extra != value.tok) return;
        const Decl& d = p->decls.data[value.ref];
        if ((d.kind != DeclKind::Var && d.kind != DeclKind::Param) || (d.flags & (kDeclTemplated | kDeclSpecialization)) || has_specifier(s, value.ref, Kw::constexpr_)) return;
        const QualType type = decl_type(s, value.ref, 0);
        // (A parameter is no constant even when it is const.)
        if (type == 0 || is_unresolved(s, type) || (d.kind == DeclKind::Var && (canonical(s, type) & kQualConst))) return;
        const TypeKind kind = canonical_type(s, type).kind;
        if (kind == TypeKind::Builtin || kind == TypeKind::Enum) sema_report(s, value.tok, DiagSeverity::Error, DiagCode::CaseNotConstant);
        return;
    }
    if (v.object != 0) return;
    const u64 bits = v.width == 32 ? (v.is_unsigned ? static_cast<u32>(v.bits) : static_cast<u64>(static_cast<i64>(static_cast<i32>(v.bits)))) : v.bits;
    for (u32 i = 0; i < labels->count; ++i) {
        if (labels->values[i] == bits) return sema_report(s, p->nodes.data[n.first].tok, DiagSeverity::Error, DiagCode::CaseRepeated);
    }
    if (labels->count < kMaxCases) labels->values[labels->count++] = bits;
}

void statements(StatementWalk* w, u32 node, SwitchLabels* labels, bool past, u32 depth);

// -Wparentheses, of the "if", "while", "do" or "for" at `n`: "=" as its condition without a second pair of
// parentheses, and an "else" after an "if" that stands without braces in another "if" with none.
void check_parentheses(StatementWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings & kWarnParentheses)) return;
    u32 condition = n.first;
    if (n.kind == NodeKind::Do) condition = n.last;
    else if (n.kind == NodeKind::For) condition = p->nodes.data[n.first].next;
    else if (n.kind == NodeKind::If ? (n.reserved & 1) != 0 : n.reserved != 0) condition = p->nodes.data[condition].next;
    if (condition == 0) return;
    const Node& c = p->nodes.data[condition];
    if (c.kind == NodeKind::Assign && tok_is(s, c.tok, Tok::Equal)) sema_report(s, c.tok, DiagSeverity::Warning, DiagCode::AssignmentAsCondition);
    if (n.kind == NodeKind::If && !(n.reserved & 2)) {
        const Node& then = p->nodes.data[n.last];
        // (Where a macro writes the "if", clang says it elsewhere: left alone.)
        if (then.kind == NodeKind::If && (then.reserved & 2) && (p->toks.data[then.tok].flags & kPpFileLoc)) sema_report(s, then.tok, DiagSeverity::Warning, DiagCode::DanglingElse);
    }
}

void switch_statement(StatementWalk* w, const Node& n, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    // The last part before the body is the condition.
    u32 condition = 0;
    for (u32 child = n.first; child != 0 && child != n.last; child = p->nodes.data[child].next) condition = child;
    if (condition != 0 && !w->t->in_template && p->nodes.data[condition].kind != NodeKind::DeclStmt) {
        const Expr value = body_expr(w->t, condition);
        const Type c = value.type != 0 && !is_unresolved(s, value.type) ? canonical_type(s, value.type) : Type{};
        const bool number = c.kind == TypeKind::Builtin && builtin_is_integer(c.builtin);
        if ((c.kind == TypeKind::Builtin && !number && (c.builtin == Builtin::Float || c.builtin == Builtin::Double || c.builtin == Builtin::LongDouble || c.builtin == Builtin::NullPtr)) ||
            c.kind == TypeKind::Pointer) {
            sema_report(s, p->nodes.data[condition].tok, DiagSeverity::Error, DiagCode::SwitchNotOnInteger);
        }
    }
    SwitchLabels* own = static_cast<SwitchLabels*>(arena_push(&s->scratch, sizeof(SwitchLabels), alignof(SwitchLabels)));
    own->count = 0;
    statements(w, n.last, own, false, depth + 1);
}

// The statements from `node` on. `labels` is of the switch they are in, `past` says that one before them in it declares a variable that
// a jump from the switch to here goes past.
void statements(StatementWalk* w, u32 node, SwitchLabels* labels, bool past, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (depth > 200) return;
    for (; node != 0; node = p->nodes.data[node].next) {
        const Node& n = p->nodes.data[node];
        // A label's statement stands where the label does: "case 1: int x = 1;" declares x for what follows.
        u32 at = node;
        for (u32 steps = 0; steps < 1024; ++steps) {
            const Node& l = p->nodes.data[at];
            if (l.kind != NodeKind::Case && l.kind != NodeKind::Default && l.kind != NodeKind::Label) break;
            if (l.kind != NodeKind::Label && labels != nullptr) {
                if (past && !p->lang_c) sema_report(s, l.tok, DiagSeverity::Error, DiagCode::CaseBypassesVariable);
                if (l.kind == NodeKind::Case && !w->t->in_template) case_label(w, labels, at);
            }
            if (l.last == 0) break;
            at = l.last;
        }
        const Node& a = p->nodes.data[at];
        switch (a.kind) {
            case NodeKind::DeclStmt: past = past || (labels != nullptr && !p->lang_c && declares_what_is_made(s, a)); break;
            case NodeKind::Return:
                if (p->lang_c || w->t->in_template) break;
                if (a.first == 0) {
                    // (clang says nothing of this in a system header.)
                    if (w->gives_value && !pp_in_system_header(p->pp, p->toks.data[a.tok].loc)) sema_report(s, a.tok, DiagSeverity::Error, DiagCode::NoValueReturned);
                } else if (w->gives_nothing) {
                    // ("return {};" is a value too. A constructor or destructor may not even return a call that gives nothing.)
                    bool wrong = p->nodes.data[a.first].kind == NodeKind::InitList;
                    if (!wrong) {
                        const Expr value = body_expr(w->t, a.first);
                        if (value.type != 0 && !is_unresolved(s, value.type)) {
                            const Type v = canonical_type(s, value.type);
                            wrong = is_scalar_value(s, value.type) || (w->builds && v.kind == TypeKind::Builtin && v.builtin == Builtin::Void);
                        }
                    }
                    if (wrong) sema_report(s, a.tok, DiagSeverity::Error, DiagCode::ValueReturnedFromVoid);
                }
                break;
            case NodeKind::Switch: {
                Temp temp = temp_begin(&s->scratch);
                switch_statement(w, a, depth);
                temp_end(temp);
                break;
            }
            case NodeKind::Try:
                for (u32 child = a.first; child != 0; child = p->nodes.data[child].next) {
                    const Node& handler = p->nodes.data[child];
                    if (handler.kind == NodeKind::Handler && handler.next != 0 && tok_is(s, handler.tok + 1, Tok::LParen) && tok_is(s, handler.tok + 2, Tok::Ellipsis)) {
                        sema_report(s, handler.tok, DiagSeverity::Error, DiagCode::HandlerAfterAll);
                    }
                }
                // (A switch may not jump into a try block, a handler or a range-for.)
                statements(w, a.first, labels, past || (labels != nullptr && !p->lang_c), depth + 1);
                break;
            case NodeKind::RangeFor:
                statements(w, a.first, labels, past || (labels != nullptr && !p->lang_c), depth + 1);
                break;
            case NodeKind::Body: case NodeKind::Compound: case NodeKind::If: case NodeKind::While: case NodeKind::Do: case NodeKind::For:
            case NodeKind::Handler: case NodeKind::SehTry: case NodeKind::SehExcept: case NodeKind::SehFinally:
                if (a.kind == NodeKind::If || a.kind == NodeKind::While || a.kind == NodeKind::Do || a.kind == NodeKind::For) check_parentheses(w, a);
                // ("if constexpr": one branch is not taken.)
                if (a.kind != NodeKind::If || a.op == 0) statements(w, a.first, labels, past, depth + 1);
                break;
            default: break;  // an expression: no statement of this function inside
        }
        if (n.next == 0) break;
    }
}

// What a condition is whatever the program does, as clang sees it: 1, 0, or -1 for one that is not constant.
// ("x || true" and "x && false" are constant too.)
int constant_truth(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 64) return -1;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::DeclStmt) return -1;
    if (n.kind == NodeKind::Paren) return constant_truth(t, n.first, depth + 1);
    if (n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Exclaim)) {
        const int inner = constant_truth(t, n.first, depth + 1);
        return inner < 0 ? -1 : 1 - inner;
    }
    if (n.kind == NodeKind::Binary && (tok_is(s, n.tok, Tok::PipePipe) || tok_is(s, n.tok, Tok::AmpAmp))) {
        const int decides = tok_is(s, n.tok, Tok::PipePipe) ? 1 : 0;
        const int left = constant_truth(t, n.first, depth + 1);
        const int right = constant_truth(t, n.last, depth + 1);
        if (left == decides || right == decides) return decides;
        return left < 0 || right < 0 ? -1 : 1 - decides;
    }
    Value value = {};
    Why why = Why::None;
    if (!eval_truth_node(s, node, t->env, &value, &why)) return -1;
    return value.bits != 0 ? 1 : 0;
}

// Whether control certainly can leave the statement `node` at its end, as far as its shape tells. False where that
// is not sure: a call may be of a function that does not return, a switch may name every value.
bool surely_completes(Typer* t, u32 node, u32 depth) {
    const Parser* p = t->s->p;
    if (node == 0 || depth > 200) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Null: case NodeKind::DeclStmt: case NodeKind::Assign: case NodeKind::Postfix: case NodeKind::RangeFor: return true;
        case NodeKind::Unary: return tok_is(t->s, n.tok, Tok::PlusPlus) || tok_is(t->s, n.tok, Tok::MinusMinus);
        case NodeKind::Body: return n.op == 0 && surely_completes(t, n.last, depth + 1);
        case NodeKind::Compound:
            // Every one of them: one that does not go on leaves the end unreached.
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (!surely_completes(t, child, depth + 1)) return false;
            }
            return true;
        case NodeKind::If: {
            if (n.op != 0) return false;
            u32 condition = n.first;
            if (n.reserved & 1) condition = p->nodes.data[condition].next;
            const u32 then = p->nodes.data[condition].next;
            const bool has_else = (n.reserved & 2) != 0;
            const int truth = constant_truth(t, condition, 0);
            if (truth == 1) return surely_completes(t, then, depth + 1);
            if (truth == 0) return !has_else || surely_completes(t, n.last, depth + 1);
            return !has_else || surely_completes(t, then, depth + 1) || surely_completes(t, n.last, depth + 1);
        }
        case NodeKind::While: {
            u32 condition = n.first;
            if (n.reserved) condition = p->nodes.data[condition].next;
            return condition != n.last && constant_truth(t, condition, 0) != 1;
        }
        case NodeKind::For: {
            const u32 condition = p->nodes.data[n.first].next;
            return p->nodes.data[condition].kind != NodeKind::None && constant_truth(t, condition, 0) != 1;
        }
        default: return false;
    }
}

// Whether the function body at `body` is a coroutine's, which may reach its end.
bool is_coroutine(Sema* s, u32 body) {
    const Parser* p = s->p;
    const Node& block = p->nodes.data[p->nodes.data[body].last];
    for (u32 tok = block.tok; tok < block.extra && tok < p->toks.count; ++tok) {
        const PpToken& word = p->toks.data[tok];
        if (word.kind != Tok::Identifier) continue;
        const Str text = strtab_get(&p->pp->session->idents, StrId{word.ident});
        if (str_eq(text, str_lit("co_await")) || str_eq(text, str_lit("co_return")) || str_eq(text, str_lit("co_yield"))) return true;
    }
    return false;
}

// "main" and Windows' other names for it, which return 0 at their end.
bool is_entry_point(const Parser* p, u32 name) {
    static constexpr Str kNames[] = {str_lit("main"), str_lit("wmain"), str_lit("WinMain"), str_lit("wWinMain")};
    for (const Str& word : kNames) {
        StrId id = {};
        if (strtab_find(&p->pp->session->idents, word, &id) && name == id.value) return true;
    }
    return false;
}

}  // namespace

void check_statement_mistakes(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body || (d.flags & kDeclHidden)) return;
    Typer t = {};
    body_typer_begin(s, &t, decl);
    StatementWalk w = {};
    w.s = s;
    w.t = &t;
    if (d.name == kNameConstructor || d.name == kNameDestructor) {
        w.gives_nothing = true;
        w.builds = true;
    } else if (!t.in_template && d.name != kNameConversion) {
        const QualType type = decl_type(s, decl, 0);
        const Type f = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        const Type r = f.kind == TypeKind::Function && f.a != 0 && !is_unresolved(s, f.a) ? canonical_type(s, f.a) : Type{};
        w.gives_nothing = r.kind == TypeKind::Builtin && r.builtin == Builtin::Void;
        // ("auto f()" takes its type from what it returns.)
        w.gives_value = !w.gives_nothing && r.kind != TypeKind::None && !has_specifier(s, decl, Kw::auto_) && !has_specifier(s, decl, Kw::decltype_);
    }
    statements(&w, d.init, nullptr, false, 0);
    // -Wreturn-type: the end of a function that returns a value is reached.
    if (w.gives_value && (s->options.warnings & kWarnReturnType) && !p->lang_c && surely_completes(&t, d.init, 0) && !is_entry_point(p, d.name) && !is_coroutine(s, d.init)) {
        sema_report(s, d.tok, DiagSeverity::Warning, DiagCode::FallsOffEnd);
    }
}

// "const int x;" of a variable: one that is const must be given a value, [dcl.init]/7, but for an object of a class that makes itself.
void check_const_variable_given_value(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (p->lang_c || d.kind != DeclKind::Var || d.init != 0 || d.name == 0 || d.name >= kNameSpecial) return;
    if (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclPack | kDeclLambda)) return;
    const Scope& home = p->scopes.data[d.scope];
    if ((home.flags & kScopeTemplated) || home.kind == ScopeKind::TemplateParams || home.kind == ScopeKind::Class) return;
    const DeclSyntax* x = syntax_or_null(s, decl);
    if (x == nullptr || x->decl_end <= d.tok || (!tok_is(s, x->decl_end, Tok::Semi) && !tok_is(s, x->decl_end, Tok::Comma))) return;
    // ('extern "C" const int x;' only declares it, [dcl.link]/8.)
    if (x->spec_first >= 2 && tok_is(s, x->spec_first - 1, Tok::StringLiteral) && kw_at(s, x->spec_first - 2) == Kw::extern_) return;
    // (With "__declspec(dllimport)" or "selectany" it may be defined elsewhere. "auto [a, b]" declares its names with no value of their own.)
    if (has_specifier(s, decl, Kw::extern_) || has_specifier(s, decl, Kw::typedef_) || has_specifier(s, decl, Kw::declspec) || has_specifier(s, decl, Kw::auto_) || decl_is_dependent(s, decl)) return;
    QualType type = decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    while (!(canonical(s, type) & kQualConst) && canonical_type(s, type).kind == TypeKind::Array) type = canonical_type(s, type).a;
    if (!(canonical(s, type) & kQualConst) || const_default_inits(s, type, 0) != 0) return;
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ConstWithoutValue);
}

}  // namespace uc
