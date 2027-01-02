// What is wrong with the statements of a function whatever the expressions in them do: a value returned from a function that gives none,
// two equal case labels, one that jumps past a variable's initializer, a handler after "catch (...)".
//
// Each check reports only what is certain, and leaves alone what depends on a template parameter.
#include <stdio.h>

#include "sema/sema_internal.h"

namespace uc {

bool is_scalar_value(Sema* s, QualType type) {
    const Type c = canonical_type(s, type);
    return (c.kind == TypeKind::Builtin && c.builtin != Builtin::Void) || c.kind == TypeKind::Pointer || c.kind == TypeKind::Enum || c.kind == TypeKind::Record || c.kind == TypeKind::MemberPointer;
}

namespace {

const u32 kMaxCases = 512;  // of one switch: the labels after these are not compared

struct StatementWalk {
    Sema* s;
    Typer* t;
    bool gives_nothing;  // the function returns void, or is a constructor or destructor
    bool builds;         // it is a constructor or destructor
    bool gives_value;    // it returns something else, so "return;" gives too little
    bool never_void;     // in a template, what it returns is no "void" whatever the arguments are
    QualType gives;      // in a template, what a "return" is converted to, if it is written as a type; 0 if not
};

// The case and default labels of one switch, not those of a switch in it.
struct SwitchLabels {
    u64 values[kMaxCases];
    u64 highs[kMaxCases];  // the last value of a range, else the value again
    u32 at[kMaxCases];  // each value's expression
    u32 count;
    u32 cases;          // the "case"s met
    bool has_default;
    u32 default_tok;    // where "default" is
    bool unknown;       // a "case" whose value is not told, or a range
    bool narrow;        // the condition is of 32 bits or fewer: a value of 64 is cut to them
    bool is_unsigned;   // and of an unsigned type
    bool wide;          // a value of 128 bits that needs both halves was among them
};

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

// The call of a declared function that the expression at `node` of C makes where it is evaluated, which no constant has; else 0.
u32 case_call(StatementWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 32) return 0;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Call) {
        const u32 callee = n.first != 0 && p->nodes.data[n.first].kind == NodeKind::Name ? p->nodes.data[n.first].ref : 0;
        return callee != 0 && p->decls.data[callee].kind == DeclKind::Function ? node : 0;
    }
    const Tok op = static_cast<Tok>(n.op);
    if (n.kind == NodeKind::Binary && (op == Tok::AmpAmp || op == Tok::PipePipe) && n.first != 0) {
        // ("0 && g()" does not call.)
        if (const u32 found = case_call(w, n.first, depth + 1)) return found;
        Value left = {};
        Why why = Why::None;
        if (eval_number_node(s, n.first, w->t->env, &left, &why) && (left.bits != 0) == (op == Tok::PipePipe)) return 0;
        return case_call(w, p->nodes.data[n.first].next, depth + 1);
    }
    if (n.kind == NodeKind::Conditional) return case_call(w, n.first, depth + 1);
    // (Not in what is not evaluated, or may not be: "sizeof(g())", "_Generic(1, int: 3, default: g())", "__builtin_choose_expr(1, 2, g())".)
    if (n.kind != NodeKind::Paren && n.kind != NodeKind::Unary && n.kind != NodeKind::Binary && n.kind != NodeKind::CStyleCast) return 0;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (const u32 found = case_call(w, child, depth + 1)) return found;
    }
    return 0;
}

// The value of the expression at `value_node`, a "case"'s, as the switch compares it. False where it has none here.
bool case_value(StatementWalk* w, SwitchLabels* labels, u32 value_node, u64* out) {
    Sema* s = w->s;
    const Parser* p = s->p;
    Value v = {};
    Why why = Why::None;
    // ("case g():": a call of a function is no constant in C.)
    if (p->lang_c) {
        if (const u32 call = case_call(w, value_node, 0)) {
            sema_report(s, p->nodes.data[call].tok, DiagSeverity::Error, DiagCode::CaseNotConstant);
            return false;
        }
    }
    // ("case 1.5:" and 'case "a":' are no whole numbers.)
    if (p->lang_c) {
        const NodeKind kind = p->nodes.data[value_node].kind;
        const QualType type = kind == NodeKind::String ? 0 : body_expr(w->t, value_node).type;
        const Type c = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        if (kind == NodeKind::String || (c.kind == TypeKind::Builtin && (c.builtin == Builtin::Float || c.builtin == Builtin::Double || c.builtin == Builtin::LongDouble))) {
            sema_report(s, p->nodes.data[value_node].tok, DiagSeverity::Error, DiagCode::CaseNotConstant);
            return false;
        }
    }
    if (!eval_number_node(s, value_node, w->t->env, &v, &why)) {
        const Node& value = p->nodes.data[value_node];
        // (A variable that is neither const nor a reference has no value here, whatever is in it.)
        if (value.kind != NodeKind::Name || value.ref == 0 || value.extra != value.tok) return false;
        const Decl& d = p->decls.data[value.ref];
        if ((d.kind != DeclKind::Var && d.kind != DeclKind::Param) || (d.flags & (kDeclTemplated | kDeclSpecialization)) || has_specifier(s, value.ref, Kw::constexpr_)) return false;
        const QualType type = decl_type(s, value.ref, 0);
        // (A parameter is no constant even when it is const.)
        if (type == 0 || is_unresolved(s, type) || (d.kind == DeclKind::Var && (canonical(s, type) & kQualConst))) return false;
        const TypeKind kind = canonical_type(s, type).kind;
        if (kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Complex) sema_report(s, value.tok, DiagSeverity::Error, DiagCode::CaseNotConstant);
        return false;
    }
    if (v.object != 0) return false;
    u64 bits = v.width == 32 ? (v.is_unsigned ? static_cast<u32>(v.bits) : static_cast<u64>(static_cast<i64>(static_cast<i32>(v.bits)))) : v.bits;
    if (labels->narrow && v.width > 32) bits = labels->is_unsigned ? static_cast<u32>(bits) : static_cast<u64>(static_cast<i64>(static_cast<i32>(bits)));
    // (One of 128 bits that 64 do not say: a number for both halves, to tell it from the others.)
    if (v.width == 128) {
        bits = hash_u64(v.bits) ^ v.high;
        labels->wide = true;
    }
    *out = bits;
    return true;
}

void case_label(StatementWalk* w, SwitchLabels* labels, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    ++labels->cases;
    if (n.first == 0) {
        labels->unknown = true;
        return;
    }
    u64 low = 0;
    u64 high = 0;
    const bool known = case_value(w, labels, n.first, &low);
    high = low;
    if (n.op != 0) {  // ("case 1 ... 3:")
        labels->unknown = true;
        const u32 last = p->nodes.data[n.first].next;
        if (last == 0 || !case_value(w, labels, last, &high) || !known) return;
        // (An empty range names no value.)
        if (!labels->wide && static_cast<i64>(high) < static_cast<i64>(low)) return;
    } else if (!known) {
        labels->unknown = true;
        return;
    }
    for (u32 i = 0; i < labels->count; ++i) {
        // (Such a number for both halves has no order: no range is compared beside one.)
        if (labels->wide && (low != high || labels->values[i] != labels->highs[i])) continue;
        if (static_cast<i64>(low) <= static_cast<i64>(labels->highs[i]) && static_cast<i64>(high) >= static_cast<i64>(labels->values[i])) {
            // (A single value within a range: the range is the one said to repeat it.)
            const bool range_first = low == high && labels->values[i] != labels->highs[i];
            return sema_report(s, p->nodes.data[range_first ? labels->at[i] : n.first].tok, DiagSeverity::Error, DiagCode::CaseRepeated);
        }
    }
    if (labels->count < kMaxCases) {
        labels->values[labels->count] = low;
        labels->highs[labels->count] = high;
        labels->at[labels->count++] = n.first;
    } else {
        labels->unknown = true;
    }
}

void statements(StatementWalk* w, u32 node, SwitchLabels* labels, bool past, u32 depth);

// The "else" of the "if" at `tok`, where clang says an "else" may be another's; `tok` if it is not found.
u32 else_of(Sema* s, u32 tok) {
    u32 depth = 0;
    u32 open = 0;  // the "if"s that have no "else" yet, this one first
    for (u32 t = tok, steps = 0; t < s->p->toks.count && steps < 4096; ++t, ++steps) {
        if (tok_is(s, t, Tok::LBrace) || tok_is(s, t, Tok::LParen)) ++depth;
        else if (tok_is(s, t, Tok::RBrace) || tok_is(s, t, Tok::RParen)) {
            if (depth == 0) break;
            --depth;
        } else if (depth == 0 && kw_at(s, t) == Kw::if_) ++open;
        else if (depth == 0 && kw_at(s, t) == Kw::else_ && open != 0 && --open == 0) return t;
    }
    return tok;
}

// -Wparentheses, of the "if", "while", "do" or "for" at `n`: "=" as its condition without a second pair of
// parentheses, and an "else" after an "if" that stands without braces in another "if" with none.
u32 unparenthesized(const Parser* p, u32 node);

// "if ((a == b))": the second pair says "=" was meant to stand there, where it could.
void check_equality_parentheses(StatementWalk* w, u32 condition) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const u32 inner = unparenthesized(p, condition);
    if (inner == 0) return;
    const Node& n = p->nodes.data[inner];
    if (n.kind != NodeKind::Binary || !tok_is(s, n.tok, Tok::EqualEqual) || n.first == 0) return;
    const Expr left = body_expr(w->t, unparenthesized(p, n.first));
    if (left.type == 0 || is_unresolved(s, left.type) || left.category == kPrvalue || (canonical(s, left.type) & kQualConst)) return;
    const TypeKind kind = canonical_type(s, left.type).kind;
    if (kind != TypeKind::Builtin && kind != TypeKind::Pointer && kind != TypeKind::Enum) return;
    sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::EqualityParentheses);
}

void check_parentheses(StatementWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnParentheses) && !(s->options.warnings.words[1] & kMoreParenthesesEquality)) return;
    u32 condition = n.first;
    if (n.kind == NodeKind::Do) condition = n.last;
    else if (n.kind == NodeKind::For) condition = p->nodes.data[n.first].next;
    else if (n.kind == NodeKind::If ? (n.reserved & 1) != 0 : n.reserved != 0) condition = p->nodes.data[condition].next;
    if (condition == 0) return;
    const Node& c = p->nodes.data[condition];
    if ((s->options.warnings.words[1] & kMoreParenthesesEquality) && c.kind == NodeKind::Paren && (p->toks.data[c.tok].flags & kPpFileLoc)) check_equality_parentheses(w, condition);
    if (!(s->options.warnings.words[0] & kWarnParentheses)) return;
    if (c.kind == NodeKind::Assign && tok_is(s, c.tok, Tok::Equal)) sema_report(s, c.tok, DiagSeverity::Warning, DiagCode::AssignmentAsCondition);
    if (n.kind == NodeKind::If && !(n.reserved & 2)) {
        const Node& then = p->nodes.data[n.last];
        // (Where a macro writes the "if", clang says it elsewhere: left alone.)
        if (then.kind == NodeKind::If && (then.reserved & 2) && (p->toks.data[then.tok].flags & kPpFileLoc)) sema_report(s, else_of(s, then.tok), DiagSeverity::Warning, DiagCode::DanglingElse);
    }
}

// A value as a 64-bit number, whatever the width of its type.
u64 widened(const Value& v) {
    if (v.width == 0 || v.width >= 64) return v.bits;
    const u64 kept = v.bits & ((u64{1} << v.width) - 1);
    return !v.is_unsigned && (kept >> (v.width - 1)) ? kept | ~((u64{1} << v.width) - 1) : kept;
}

// How many "case"s are written between the braces of the switch at `tok`, those of a switch inside it aside.
u32 cases_written(Sema* s, u32 tok) {
    const Parser* p = s->p;
    u32 parens = 0;
    for (++tok; tok < p->toks.count; ++tok) {
        if (tok_is(s, tok, Tok::LParen)) ++parens;
        else if (tok_is(s, tok, Tok::RParen) && --parens == 0) break;
    }
    if (++tok >= p->toks.count || !tok_is(s, tok, Tok::LBrace)) return ~0u;
    u32 count = 0;
    u32 depth = 0;
    for (; tok < p->toks.count; ++tok) {
        if (kw_at(s, tok) == Kw::switch_) {
            // (Past the inner one: its parentheses and its braces.)
            u32 open = 0;
            for (++tok; tok < p->toks.count; ++tok) {
                if (tok_is(s, tok, Tok::LParen)) ++open;
                else if (tok_is(s, tok, Tok::RParen) && --open == 0) break;
            }
            if (++tok >= p->toks.count || !tok_is(s, tok, Tok::LBrace)) return ~0u;
            u32 inner = 0;
            for (; tok < p->toks.count; ++tok) {
                if (tok_is(s, tok, Tok::LBrace)) ++inner;
                else if (tok_is(s, tok, Tok::RBrace) && --inner == 0) break;
            }
            continue;
        }
        if (tok_is(s, tok, Tok::LBrace)) ++depth;
        else if (tok_is(s, tok, Tok::RBrace) && --depth == 0) return count;
        else if (kw_at(s, tok) == Kw::case_) ++count;
    }
    return ~0u;
}

// Whether the enumeration `decl` says that values it does not list are its own: "flag_enum" (any combination of its
// flags) or "enum_extensibility". The attribute is before the braces or after them.
bool takes_other_values(Sema* s, u32 decl) {
    const Parser* p = s->p;
    u32 tok = p->decls.data[decl].tok;
    while (tok > 0 && kw_at(s, tok) != Kw::enum_) --tok;
    u32 depth = 0;
    for (; tok < p->toks.count; ++tok) {
        if (tok_is(s, tok, Tok::LBrace)) {
            ++depth;
        } else if (tok_is(s, tok, Tok::RBrace)) {
            --depth;
        } else if (depth == 0 && tok_is(s, tok, Tok::Semi)) {
            break;
        } else if (depth == 0 && tok_at(s, tok).kind == Tok::Identifier) {
            const Str word = ident_text(s, tok_at(s, tok).ident);
            if (str_eq(word, str_lit("flag_enum")) || str_eq(word, str_lit("__flag_enum__")) || str_eq(word, str_lit("enum_extensibility")) || str_eq(word, str_lit("__enum_extensibility__"))) return true;
        }
    }
    return false;
}

// The "}" of the body `node` (a Body or a Compound), where the end of a function is; `otherwise` if that is not known.
u32 closing_brace(const Parser* p, u32 node, u32 otherwise) {
    if (node != 0 && p->nodes.data[node].kind == NodeKind::Body) node = p->nodes.data[node].last;
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Compound) return otherwise;
    const u32 brace = p->nodes.data[node].extra;
    return brace != 0 && brace < p->toks.count ? brace : otherwise;
}

// "... no case for some value of its enumeration, and no default: 'B', 'C' and 2 more".
void report_missed_cases(Sema* s, u32 tok, const u32* missed, u32 count) {
    const Parser* p = s->p;
    char text[256];  // plain-data-ok: filled up to `length`
    u32 length = 0;
    const auto add = [&](Str part) {
        for (u64 i = 0; i < part.len && length < sizeof(text); ++i) text[length++] = part.data[i];
    };
    const u32 shown = count < 3 ? count : 3;
    for (u32 i = 0; i < shown; ++i) {
        const u32 name = p->decls.data[missed[i]].tok;
        if (name >= p->toks.count || p->toks.data[name].kind != Tok::Identifier) return;
        add(i == 0 ? str_lit("'") : i + 1 == count ? str_lit(" and '") : str_lit(", '"));
        add(ident_text(s, p->toks.data[name].ident));
        add(str_lit("'"));
    }
    if (count > shown) add(str_lit(" and others"));
    sema_report_more(s, tok, DiagSeverity::Warning, DiagCode::SwitchMissesValue, 0, Str{text, length});
}

// -Wswitch, of a switch on an enumeration: a value of it that no "case" has where there is no "default", and a
// "case" whose value no enumerator has.
void check_switch_values(StatementWalk* w, const Node& n, u32 condition, const SwitchLabels* labels) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (p->nodes.data[condition].kind == NodeKind::DeclStmt || labels->unknown) return;
    const Expr value = body_expr(w->t, condition);
    if (value.type == 0 || is_unresolved(s, value.type)) return;
    const Type c = canonical_type(s, value.type);
    if (c.kind != TypeKind::Enum || c.a == 0 || c.a >= p->decls.count || (p->decls.data[c.a].flags & (kDeclTemplated | kDeclSpecialization))) return;
    // (clang says nothing of a switch on a value that is known.)
    Value known = {};
    Why why = Why::None;
    if (eval_number_node(s, condition, w->t->env, &known, &why)) return;
    u64 listed[kMaxCases];  // plain-data-ok: filled below up to `count`
    u32 count = 0;
    bool missing = false;
    u32 missed[3] = {};  // the first enumerators no "case" has
    u32 missed_count = 0;
    // (The one that lists them: "enum E : int;" may be all that `c.a` is.)
    const u32 defined = enum_definition_in(s, c.a, c.d);
    if (defined == 0) return;
    for (u32 child = p->decls.data[defined].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Enumerator) continue;
        Value one = {};
        if (count == kMaxCases || !decl_value_any(s, child, 0, &one, &why)) return;
        const u64 bits = widened(one);
        listed[count++] = bits;
        bool handled = false;
        for (u32 i = 0; i < labels->count && !handled; ++i) handled = labels->values[i] == bits;
        // (A deprecated one may be left out.)
        if (!handled && !enumerator_deprecated(s, child)) {
            missing = true;
            if (missed_count < 3) missed[missed_count] = child;
            ++missed_count;
        }
    }
    if (count == 0) return;
    const bool open = takes_other_values(s, defined);
    for (u32 i = 0; i < labels->count && !open; ++i) {
        bool found = false;
        for (u32 k = 0; k < count && !found; ++k) found = listed[k] == labels->values[i];
        if (found) continue;
        // (A constant of the enumeration's own type may stand for a value it does not list.)
        const Node& written = p->nodes.data[labels->at[i]];
        if (written.kind == NodeKind::Name && written.ref < p->decls.count && p->decls.data[written.ref].kind == DeclKind::Var) continue;
        if (s->options.warnings.words[1] & kMoreSwitch) sema_report(s, written.tok, DiagSeverity::Warning, DiagCode::SwitchValueNotListed);
    }
    // (Every "case" written has been met: none is where the statements are not walked.)
    if (cases_written(s, n.tok) != labels->cases) return;
    if (missing && !labels->has_default && (s->options.warnings.words[1] & kMoreSwitch)) report_missed_cases(s, p->nodes.data[condition].tok, missed, missed_count);
    if (missing && labels->has_default && (s->options.warnings.words[2] & kThirdSwitchEnum)) sema_report(s, p->nodes.data[condition].tok, DiagSeverity::Warning, DiagCode::SwitchEnum);
    if (!missing && !open && labels->has_default && (s->options.warnings.words[2] & kThirdCoveredSwitchDefault)) sema_report(s, labels->default_tok, DiagSeverity::Warning, DiagCode::CoveredSwitchDefault);
}

// "switch (1) { case 2: }": no case is reached, whatever the program does.
static void check_constant_switch(StatementWalk* w, const Node& n, u32 condition, const SwitchLabels* labels) {
    Sema* s = w->s;
    if (labels->unknown || labels->has_default || labels->count == 0 || cases_written(s, n.tok) != labels->cases || labels->count != labels->cases) return;
    const Expr value = body_expr(w->t, condition);
    if (value.type == 0 || is_unresolved(s, value.type) || canonical_type(s, value.type).kind != TypeKind::Builtin) return;
    Value known = {};
    Why why = Why::None;
    if (!eval_number_node(s, condition, w->t->env, &known, &why)) return;
    // (The low half only: a label is converted to the condition's type.)
    for (u32 i = 0; i < labels->count; ++i) {
        if (static_cast<u32>(labels->values[i]) == static_cast<u32>(widened(known))) return;
    }
    sema_report(s, s->p->nodes.data[condition].tok, DiagSeverity::Warning, DiagCode::SwitchNoMatch);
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
            c.kind == TypeKind::Pointer || c.kind == TypeKind::MemberPointer || c.kind == TypeKind::Array) {
            sema_report(s, p->nodes.data[condition].tok, DiagSeverity::Error, DiagCode::SwitchNotOnInteger);
        }
    }
    SwitchLabels* own = static_cast<SwitchLabels*>(arena_push(&s->scratch, sizeof(SwitchLabels), alignof(SwitchLabels)));
    own->count = 0;
    own->cases = 0;
    own->has_default = false;
    own->default_tok = 0;
    own->unknown = false;
    own->wide = false;
    own->narrow = false;
    own->is_unsigned = false;
    if (condition != 0 && !w->t->in_template && p->nodes.data[condition].kind != NodeKind::DeclStmt) {
        const Expr value = body_expr(w->t, condition);
        const Type c = value.type != 0 && !is_unresolved(s, value.type) ? canonical_type(s, value.type) : Type{};
        if (c.kind == TypeKind::Builtin && builtin_is_integer(c.builtin)) {
            u64 size = 0;
            u32 align = 0;
            Why why = Why::None;
            own->narrow = sema_size_align(s, value.type, &size, &align, &why) && size <= 4;
            own->is_unsigned = size == 4 && !builtin_is_signed(c.builtin);
        }
    }
    statements(w, n.last, own, false, depth + 1);
    if (condition != 0 && (s->options.warnings.words[1] & kMoreSwitch) && !w->t->in_template && p->nodes.data[condition].kind != NodeKind::DeclStmt) check_constant_switch(w, n, condition, own);
    if (condition != 0 && ((s->options.warnings.words[1] & kMoreSwitch) || (s->options.warnings.words[2] & (kThirdSwitchEnum | kThirdCoveredSwitchDefault))) && !w->t->in_template && !p->lang_c) check_switch_values(w, n, condition, own);
    if (condition != 0 && (s->options.warnings.words[2] & kThirdSwitchDefault) && !own->has_default && !w->t->in_template) sema_report(s, p->nodes.data[condition].tok, DiagSeverity::Warning, DiagCode::SwitchDefault);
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
                // (In a template, a value the parameters have no part in can be told to be written twice.)
                if (l.kind == NodeKind::Case && (!w->t->in_template || (!p->lang_c && l.first != 0 && surely_independent(s, l.first, 0)))) case_label(w, labels, at);
                if (l.kind == NodeKind::Default) { labels->has_default = true; labels->default_tok = l.tok; }
            }
            if (l.last == 0) break;
            at = l.last;
        }
        const Node& a = p->nodes.data[at];
        switch (a.kind) {
            case NodeKind::DeclStmt:
                past = past || (labels != nullptr && !p->lang_c && declares_what_is_made(s, a));
                // (In a template, "int* p = 1.5;" is wrong whatever the arguments are.)
                for (u32 x = a.ref; w->t->in_template && !p->lang_c && x < a.extra && x < p->decls.count; ++x) {
                    const Decl& v = p->decls.data[x];
                    if (v.kind != DeclKind::Var || v.parent != a.last || v.init == 0) continue;
                    const NodeKind how = p->nodes.data[v.init].kind;
                    if (how == NodeKind::InitList || how == NodeKind::ParenInit) continue;
                    report_written_conversion(w->t, decl_type_written(s, x), v.init, false);
                }
                break;
            case NodeKind::Return:
                if (p->lang_c) break;
                if (w->t->in_template && a.first != 0 && w->gives != 0 && p->nodes.data[a.first].kind != NodeKind::InitList) report_written_conversion(w->t, w->gives, a.first, true);
                if (w->t->in_template) {
                    if (a.first == 0 && w->never_void && !pp_in_system_header(p->pp, p->toks.data[a.tok].loc)) sema_report(s, a.tok, DiagSeverity::Error, DiagCode::NoValueReturned);
                    if (a.first != 0 && w->gives_nothing) {
                        // ("return {1, 2};" and "return 1;" give a value whatever the arguments are.)
                        bool wrong = p->nodes.data[a.first].kind == NodeKind::InitList;
                        if (!wrong) {
                            const Expr value = body_expr(w->t, a.first);
                            const Type v = value.type != 0 && !is_unresolved(s, value.type) ? canonical_type(s, value.type) : Type{};
                            wrong = (v.kind == TypeKind::Builtin && (builtin_is_integer(v.builtin) || v.builtin == Builtin::Float || v.builtin == Builtin::Double)) ||
                                    v.kind == TypeKind::Pointer || v.kind == TypeKind::Array;
                        }
                        if (wrong) sema_report(s, a.tok, DiagSeverity::Error, DiagCode::ValueReturnedFromVoid);
                    }
                    break;
                }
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
            // ("g();" and "T();": the object made and left there is destroyed.)
            case NodeKind::Call: case NodeKind::Construct: case NodeKind::Comma: case NodeKind::Paren:
                if (!w->t->in_template && !p->lang_c) report_discarded_object(w->t, at);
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
                // ("if constexpr": one branch is not taken, though in a template what depends on no argument is judged in both.)
                if (a.kind != NodeKind::If || a.op == 0 || (w->t->in_template && !p->lang_c)) statements(w, a.first, labels, past, depth + 1);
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
// `calls_return`: a call and any other expression does go on, unless what it calls is marked as one that does not.
bool calls_noreturn(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 100) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Lambda || n.kind == NodeKind::Sizeof || n.kind == NodeKind::Type) return false;
    if (n.kind == NodeKind::Throw) return true;
    u32 decl = 0;
    u32 inst = 0;
    // (The walk for an instance's warnings types no call: that can make what the program does not. The instance's body is typed by
    // then, and what was chosen there is looked up.)
    if (n.kind == NodeKind::Call && (s->warnings_only != 0 ? body_chosen(t, node, &decl, &inst) : body_callee(t, node, &decl, &inst)) && decl != 0 && decl < p->decls.count && expr_says_noreturn(s, decl)) return true;
    // (Only what is certainly evaluated: not one side of "?:", nor the right of "&&".)
    if (n.kind == NodeKind::Binary && (tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe))) return calls_noreturn(t, n.first, depth + 1);
    if (n.kind == NodeKind::Conditional) {
        const u32 then = p->nodes.data[n.first].next;
        return calls_noreturn(t, n.first, depth + 1) || (then != n.last && calls_noreturn(t, then, depth + 1) && calls_noreturn(t, n.last, depth + 1));
    }
    if (n.kind == NodeKind::DeclStmt) {
        for (u32 x = n.ref; x < n.extra && x < p->decls.count; ++x) {
            const Decl& v = p->decls.data[x];
            if (v.kind == DeclKind::Var && v.parent == n.last && v.init != 0 && calls_noreturn(t, v.init, depth + 1)) return true;
        }
        return false;
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (calls_noreturn(t, child, depth + 1)) return true;
        if (child == n.last) break;
    }
    return false;
}

// Whether "throw" is written in `node`, which is what clang takes to lead to a handler where nothing else goes on.
bool writes_throw(const Parser* p, u32 node, u32 depth) {
    if (node == 0 || depth > 100) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Throw) return true;
    if (n.kind == NodeKind::Lambda) return false;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (writes_throw(p, child, depth + 1)) return true;
        if (child == n.last) break;
    }
    return false;
}

// Whether the statement `node` holds a "default" of the switch around it: in a block, or in a loop as in Duff's device.
static bool holds_default(const Parser* p, u32 node, u32 depth) {
    if (depth > 200) return true;
    for (u32 child = p->nodes.data[node].first; child != 0; child = p->nodes.data[child].next) {
        const NodeKind kind = p->nodes.data[child].kind;
        if (kind == NodeKind::Default) return true;
        if (kind != NodeKind::Switch && kind != NodeKind::Lambda && holds_default(p, child, depth + 1)) return true;
    }
    return false;
}

// Whether making or ending an object of `type` may be a call that does not return, "[[noreturn]] ~Fatal()".
static bool class_ends_noreturn(Sema* s, u32 def, u32 inst, u32 depth) {
    const Parser* p = s->p;
    if (def == 0 || def >= p->decls.count || depth > 8) return false;
    for (u32 member = p->decls.data[def].first_child; member != 0; member = p->decls.data[member].next) {
        const Decl& m = p->decls.data[member];
        if (m.kind == DeclKind::Function && (m.name == kNameDestructor || m.name == kNameConstructor) && expr_says_noreturn(s, member)) return true;
        // (And a member's of a class type.)
        if (m.kind == DeclKind::Field) {
            const QualType held = decl_type(s, member, inst);
            Type h = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held) : Type{};
            while (h.kind == TypeKind::Array) h = canonical_type(s, h.a);
            if (h.kind == TypeKind::Record && class_ends_noreturn(s, h.a, h.d, depth + 1)) return true;
        }
    }
    // (A base's is called by the class's own, written or not.)
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    if (!class_bases(s, def, inst, &bases, &count, &why)) return false;
    for (u32 b = 0; b < count; ++b) {
        if (class_ends_noreturn(s, bases[b].decl, bases[b].inst, depth + 1)) return true;
    }
    return false;
}

static bool lives_noreturn(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    Type c = canonical_type(s, type);
    if (c.kind == TypeKind::LValueRef || c.kind == TypeKind::RValueRef) c = canonical_type(s, c.a);  // (a temporary bound to it ends here)
    while (c.kind == TypeKind::Array) c = canonical_type(s, c.a);
    return c.kind == TypeKind::Record && class_ends_noreturn(s, c.a, c.d, 0);
}

// Whether the expression `node` surely goes on after it: each function it calls is known, and none is one that does not return.
static bool surely_returns(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    const Parser* p = s->p;
    if (node == 0) return true;
    if (depth > 100) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Lambda || n.kind == NodeKind::Sizeof || n.kind == NodeKind::Type) return true;
    if (n.kind > NodeKind::Type || n.kind == NodeKind::Throw || n.kind == NodeKind::StmtExpr || n.kind == NodeKind::Builtin || n.kind == NodeKind::CoAwait || n.kind == NodeKind::CoYield) return false;
    if (n.kind == NodeKind::Call) {
        u32 decl = 0;
        u32 inst = 0;
        if (!(s->warnings_only != 0 ? body_chosen(t, node, &decl, &inst) : body_callee(t, node, &decl, &inst)) || decl == 0 || decl >= p->decls.count) return false;
        const Decl& callee = p->decls.data[decl];
        if (callee.kind != DeclKind::Function || callee.name == 0 || callee.name >= kNameSpecial || expr_says_noreturn(s, decl)) return false;
        // (One declared by the name of a function type, "N h;", has what that type says.)
        if (!tok_is(s, callee.tok + 1, Tok::LParen)) return false;
        // (The C library's that end the program are known by name, whatever their declarations say.)
        static constexpr Str kEnding[] = {str_lit("exit"), str_lit("_exit"), str_lit("_Exit"), str_lit("quick_exit"), str_lit("abort"), str_lit("longjmp"), str_lit("_longjmp"), str_lit("terminate")};
        for (const Str& ending : kEnding) {
            if (str_eq(ident_text(s, callee.name), ending)) return false;
        }
    }
    if ((n.kind == NodeKind::Call || n.kind == NodeKind::Construct) && s->warnings_only == 0 && lives_noreturn(s, body_expr(t, node).type)) return false;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (!surely_returns(t, child, depth + 1)) return false;
        if (child == n.last) break;
    }
    return true;
}

bool surely_completes(Typer* t, u32 node, u32 depth, bool calls_return) {
    const Parser* p = t->s->p;
    if (node == 0 || depth > 200) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::DeclStmt:
            for (u32 x = n.ref; x < n.extra && x < p->decls.count && n.op == 0; ++x) {
                const Decl& v = p->decls.data[x];
                if (v.kind == DeclKind::Var && v.parent == n.last && lives_noreturn(t->s, decl_type(t->s, x, t->env.inst))) return false;
            }
            return !calls_noreturn(t, node, 0);
        case NodeKind::Null: case NodeKind::Assign: case NodeKind::Postfix: case NodeKind::RangeFor: return !calls_noreturn(t, node, 0);
        case NodeKind::Unary:
            if (tok_is(t->s, n.tok, Tok::PlusPlus) || tok_is(t->s, n.tok, Tok::MinusMinus)) return true;
            break;
        case NodeKind::Body: return n.op == 0 && surely_completes(t, n.last, depth + 1, calls_return);
        case NodeKind::Compound:
            // Every one of them: one that does not go on leaves the end unreached.
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                if (!surely_completes(t, child, depth + 1, calls_return)) return false;
            }
            return true;
        case NodeKind::If: {
            if (n.op != 0) return false;
            u32 condition = n.first;
            if (n.reserved & 1) condition = p->nodes.data[condition].next;
            const u32 then = p->nodes.data[condition].next;
            const bool has_else = (n.reserved & 2) != 0;
            if (calls_noreturn(t, condition, 0)) return false;
            const int truth = constant_truth(t, condition, 0);
            if (truth == 1) return surely_completes(t, then, depth + 1, calls_return);
            if (truth == 0) return !has_else || surely_completes(t, n.last, depth + 1, calls_return);
            return !has_else || surely_completes(t, then, depth + 1, calls_return) || surely_completes(t, n.last, depth + 1, calls_return);
        }
        case NodeKind::While: {
            u32 condition = n.first;
            if (n.reserved) condition = p->nodes.data[condition].next;
            if (calls_noreturn(t, condition, 0)) return false;
            return condition != n.last && constant_truth(t, condition, 0) != 1;
        }
        case NodeKind::For: {
            const u32 condition = p->nodes.data[n.first].next;
            if (calls_noreturn(t, n.first, 0) || calls_noreturn(t, condition, 0)) return false;
            return p->nodes.data[condition].kind != NodeKind::None && constant_truth(t, condition, 0) != 1;
        }
        case NodeKind::Try:
            // The end is reached after the block, or after any handler.
            if (calls_return && !surely_completes(t, n.first, depth + 1, calls_return) && !writes_throw(p, n.first, 0)) return false;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                const Node& part = p->nodes.data[child];
                if (surely_completes(t, part.kind == NodeKind::Handler ? part.last : child, depth + 1, calls_return)) return true;
            }
            return false;
        case NodeKind::Do:
            return surely_completes(t, n.first, depth + 1, calls_return) && (calls_return || (surely_returns(t, n.last, 0) && constant_truth(t, n.last, 0) != 1));
        case NodeKind::Return: case NodeKind::Break: case NodeKind::Continue: case NodeKind::Goto: return false;
        case NodeKind::Switch: {
            // (What surely goes on: a "break" that a label jumps to, or a number that no "default" takes.)
            u32 condition = 0;
            for (u32 child = n.first; child != 0 && child != n.last; child = p->nodes.data[child].next) condition = child;
            if (condition == 0 || p->nodes.data[condition].kind == NodeKind::DeclStmt || calls_noreturn(t, condition, 0) || constant_truth(t, condition, 0) != -1) return false;
            const Node& body = p->nodes.data[n.last];
            if (body.kind != NodeKind::Compound) return false;
            bool has_default = false;
            for (u32 child = body.first; child != 0; child = p->nodes.data[child].next) {
                u32 at = child;
                while (p->nodes.data[at].kind == NodeKind::Case || p->nodes.data[at].kind == NodeKind::Default) {
                    if (p->nodes.data[at].kind == NodeKind::Default) has_default = true;
                    at = p->nodes.data[at].last;
                    if (at == 0) return false;
                    if (p->nodes.data[at].kind == NodeKind::Break) return true;
                }
            }
            if (has_default || holds_default(p, n.last, 0)) return false;
            const Expr value = body_expr(t, condition);
            if (value.type == 0 || is_unresolved(t->s, value.type)) return false;
            const Type type = canonical_type(t->s, value.type);
            return type.kind == TypeKind::Builtin && type.builtin != Builtin::Bool && builtin_is_integer(type.builtin);
        }
        default: break;
    }
    if (calls_return) return !calls_noreturn(t, node, 0);
    return n.kind < NodeKind::Type && surely_returns(t, node, 0);
}

// Whether the function body at `body` is a coroutine's, which may reach its end.
bool is_coroutine(Sema* s, u32 body) {
    const Parser* p = s->p;
    const Node& outer = p->nodes.data[body];
    const Node& block = outer.kind == NodeKind::Body ? p->nodes.data[outer.last] : outer;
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


// ---- warnings that find bugs ---------------------------------------------------------------

struct BugWalk {
    Sema* s;
    Typer* t;
    u32 function;
    QualType result;  // what the function returns; 0 where that is not told
    bool deduces;     // "auto f()": it returns what is returned
    u32 lambda;       // the lambda whose body is walked; 0 for the function's own
    bool leaving;     // looking at what is returned, where a local goes away as a temporary does
    bool unreached;   // under a condition that is a constant, or after a jump, so that this may be left out
    u32 address_of;   // the operand of the "&" last walked
    u32 unread;       // the operand last walked whose value nothing asks for: "(void)a[3]"
    bool sets_member; // an initializer of this constructor assigns, or hands out, a member not yet initialized
    bool keeping;     // looking at what a constructor's initializer keeps
    u32 read_back;    // the operand of the last "*", whose "&" takes no address that stays one
    u32 tries;        // the "try" statements around, their handlers too
    u32 listed;       // the braced lists around: clang says nothing of an integer beside a floating number in one
    bool of_call;     // a generic lambda's body, typed for one call of it: as an instance's is, whatever `t->body_inst` says
    u32 called;       // and that lambda
    u32 changed[8];   // the parameters already said to be changed, the first of them
};
UC_ASSERT_PLAIN_DATA(BugWalk);

// The size of the object of type `type`; 0 where that is not told.
u64 bytes_of(Sema* s, QualType type) {
    u64 size = 0;
    u32 align = 0;
    Why why = Why::None;
    return type != 0 && !is_unresolved(s, type) && sema_size_align(s, type, &size, &align, &why) ? size : 0;
}

u32 unparenthesized(const Parser* p, u32 node) {
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Paren) node = p->nodes.data[node].first;
    return node;
}

// Whether the token is written in a file where it stands, and not by a macro.
bool written_here(const Parser* p, u32 tok) { return (p->toks.data[tok].flags & kPpFileLoc) != 0; }

// Whether the token is the program's own, written where it stands or by a macro that is not a system header's: clang
// says what it finds in either.
bool own_code(const Parser* p, u32 tok) { return written_here(p, tok) || (p->toks.data[tok].loc < kPpScratchBase && !pp_in_system_header(p->pp, p->toks.data[tok].loc)); }

// The canonical type of the expression at `node`, without a reference; of kind None where that is not known.
Type value_type(BugWalk* w, u32 node, Expr* out = nullptr) {
    const Expr e = body_expr(w->t, node);
    if (out != nullptr) *out = e;
    return e.type != 0 && !is_unresolved(w->s, e.type) ? canonical_type(w->s, e.type) : Type{};
}

// The local variable or parameter, with storage of its own, that the object `node` names is in; 0 if it is not one.
u32 local_of(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0 || depth > 32) return 0;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Member) {
        u32 field = 0;
        u32 inst = 0;
        if (!tok_is(s, n.tok - 1, Tok::Period)) return 0;
        // (What a member that is a reference is bound to is somewhere else, and so is a static one.)
        if (body_member(w->t, node, &field, &inst)) {
            if (field < p->decls.count && p->decls.data[field].kind != DeclKind::Field) return 0;
            const QualType type = decl_type(s, field, inst);
            if (type == 0 || is_unresolved(s, type)) return 0;
            const TypeKind kind = canonical_type(s, type).kind;
            if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return 0;
        }
        return local_of(w, n.first, depth + 1);
    }
    if (n.kind == NodeKind::Subscript) return value_type(w, n.first).kind == TypeKind::Array ? local_of(w, n.first, depth + 1) : 0;
    if (n.kind != NodeKind::Name || n.ref == 0 || n.ref >= p->decls.count) return 0;
    const Decl& d = p->decls.data[n.ref];
    if ((d.kind != DeclKind::Var && d.kind != DeclKind::Param) || d.scope == 0) return 0;
    const ScopeKind home = p->scopes.data[d.scope].kind;
    if (home != ScopeKind::Function && home != ScopeKind::Block) return 0;
    if (has_specifier(s, n.ref, Kw::static_) || has_specifier(s, n.ref, Kw::extern_) || has_specifier(s, n.ref, Kw::thread_local_)) return 0;
    // (In a lambda's body, its parameters and what the body declares: what it captures is not its own.)
    if (w->lambda != 0 && !(d.kind == DeclKind::Param && d.tok > p->nodes.data[w->lambda].tok) && d.tok <= p->nodes.data[p->nodes.data[w->lambda].last].tok) return 0;
    // (In a template's instance, the type it has there.)
    const QualType type = w->t->body_inst != 0 ? expr_decl_type(s, n.ref, w->t->body_inst) : decl_type(s, n.ref, 0);
    if (type == 0 || is_unresolved(s, type)) return 0;
    const TypeKind kind = canonical_type(s, type).kind;
    return kind == TypeKind::LValueRef || kind == TypeKind::RValueRef ? 0 : n.ref;
}

// "'name'" of the local `decl`, for a message; empty where it has no name.
static Str quoted_local(Sema* s, u32 decl) {
    const u32 name = decl != 0 && decl < s->p->decls.count ? s->p->decls.data[decl].name : 0;
    if (name == 0 || name >= kNameSpecial) return Str{};
    const Str text = ident_text(s, name);
    char* out = static_cast<char*>(arena_push(&s->scratch, text.len + 2, 1));
    out[0] = out[text.len + 1] = '\'';
    memcpy(out + 1, text.data, text.len);
    return Str{out, text.len + 2};
}

// Whether `node` names, or is a part of, a parameter taken by value, whose class does not own what it holds.
bool own_parameter(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const u32 found = local_of(w, node, 0);
    if (found == 0 || p->decls.data[found].kind != DeclKind::Param) return false;
    const Type type = canonical_type(s, decl_type(s, found, 0));
    return type.kind != TypeKind::Record || !expr_owner_class(s, type.a);
}

// Whether the pointer `node` gives is the address of one.
bool address_of_parameter(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0 || depth > 32) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Unary: return tok_is(s, n.tok, Tok::Amp) && own_parameter(w, n.first);
        case NodeKind::CStyleCast: case NodeKind::NamedCast: return value_type(w, node).kind == TypeKind::Pointer && address_of_parameter(w, n.last, depth + 1);
        case NodeKind::Binary:
            if (!tok_is(s, n.tok, Tok::Plus) && !tok_is(s, n.tok, Tok::Minus)) return false;
            return value_type(w, node).kind == TypeKind::Pointer && (address_of_parameter(w, n.first, depth + 1) || address_of_parameter(w, n.last, depth + 1));
        case NodeKind::Conditional: {
            const u32 then = p->nodes.data[n.first].next;
            return then != n.last && (address_of_parameter(w, then, depth + 1) || address_of_parameter(w, n.last, depth + 1));
        }
        // (An array that is a parameter's is where it is; a parameter written as an array is a pointer.)
        case NodeKind::Name: case NodeKind::Member: return value_type(w, node).kind == TypeKind::Array && own_parameter(w, node) && p->decls.data[local_of(w, node, 0)].kind == DeclKind::Param && canonical_type(s, decl_type(s, local_of(w, node, 0), 0)).kind == TypeKind::Record;
        default: return false;
    }
}

// The member `field` of a constructor's list left pointing at a parameter: "v(&s)", or "r(s)" of a reference.
void check_member_of_parameter(BugWalk* w, u32 field, u32 value) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnDangling)) return;
    const QualType to = decl_type(s, field, 0);
    if (to == 0 || is_unresolved(s, to)) return;
    const Type type = canonical_type(s, to);
    const Node& written = p->nodes.data[value];
    if (written.kind == NodeKind::ParenInit || written.kind == NodeKind::InitList) {
        if (written.first == 0 || written.first != written.last) return;
        value = written.first;
    }
    bool dangles = false;
    if (type.kind == TypeKind::Pointer) {
        dangles = address_of_parameter(w, value, 0);
    } else if (type.kind == TypeKind::LValueRef && own_parameter(w, value)) {
        // (A value converted first is put in a temporary, which is something else to say.)
        const Expr given = body_expr(w->t, value);
        dangles = given.type != 0 && !is_unresolved(s, given.type) && (canonical(s, given.type) & ~kQualMask) == (canonical(s, type.a) & ~kQualMask);
    }
    if (dangles) sema_report(s, p->nodes.data[value].tok, DiagSeverity::Warning, DiagCode::DanglingParameter);
}

bool temporary_object(BugWalk* w, u32 node, u32 depth);
bool member_of_result(BugWalk* w, u32 node, u32 depth);
bool points_into_temporary(BugWalk* w, u32 node, bool reference, u32 depth);
bool value_dangles(BugWalk* w, u32 value, QualType to, bool reference);
bool object_dangles(BugWalk* w, u32 value, QualType to);
static bool check_aggregate_members(BugWalk* w, u32 list, QualType type, bool returned, u32 depth);
void check_returned_address(BugWalk* w, u32 value);
void check_dangling(BugWalk* w, u32 value, QualType to);
void check_dangling_as(BugWalk* w, u32 value, QualType to, bool reference);
void check_closure_captures(BugWalk* w, u32 value, QualType to, u32 depth);

// The same of what is returned: a temporary, or what points into one.
void check_left_behind(BugWalk* w, u32 node, TypeKind kind) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const bool reference = kind == TypeKind::LValueRef || kind == TypeKind::RValueRef;
    if (kind == TypeKind::Record) {
        if (w->result != 0 && object_dangles(w, node, w->result)) sema_report(s, p->nodes.data[node].tok, DiagSeverity::Warning, DiagCode::ReturnStackAddress);
        return;
    }
    if (!reference && kind != TypeKind::Pointer) return;
    if (w->result == 0) {
        // ("auto f()" returns what its value says, by value.)
        const Expr given = body_expr(w->t, node);
        if (given.type == 0 || is_unresolved(s, given.type)) return;
        const TypeKind made = canonical_type(s, given.type).kind;
        if (made == TypeKind::Record ? object_dangles(w, node, given.type) : made == TypeKind::Pointer && points_into_temporary(w, node, false, 0)) sema_report(s, p->nodes.data[node].tok, DiagSeverity::Warning, DiagCode::ReturnStackAddress);
        return;
    }
    bool dangles = false;
    bool temporary = false;  // (a reference bound to one is ill-formed from C++26 on)
    if (reference) {
        // ("return make();" from a function that returns a reference to what that makes.)
        const Expr given = body_expr(w->t, node);
        if (given.type == 0 || is_unresolved(s, given.type)) return;
        const Type from = canonical_type(s, given.type);
        const Type to = canonical_type(s, canonical_type(s, w->result).a);
        if (given.category == kPrvalue && from.kind == TypeKind::Record && to.kind == TypeKind::Record) {
            bool derived = false;
            Why why = Why::None;
            dangles = (from.a == to.a && from.d == to.d) || (is_base_of(s, Entity{to.a, to.d}, Entity{from.a, from.d}, &derived, &why, 0) && derived);
        }
        // ("return pointer;" from one that returns a reference to a class: the object made from it is a temporary.)
        dangles = dangles || (to.kind == TypeKind::Record && from.kind != TypeKind::Record);
        // ("return 3 + n;": the number is put in a temporary; "return tr().n;" is a part of one.)
        dangles = dangles || (to.kind == TypeKind::Builtin && from.kind == TypeKind::Builtin && given.category == kPrvalue);
        const u32 part = unparenthesized(p, node);
        dangles = dangles || (part != 0 && p->nodes.data[part].kind == NodeKind::Member && temporary_object(w, part, 0));
        temporary = dangles && given.category == kPrvalue;
    }
    if (dangles || value_dangles(w, node, w->result, reference)) sema_report(s, p->nodes.data[node].tok, temporary && p->cxx26 ? DiagSeverity::Error : DiagSeverity::Warning, DiagCode::ReturnStackAddress);
}

// (What is returned outlives the locals too.)
void check_returned_temporary(BugWalk* w, u32 node, TypeKind kind) {
    w->leaving = true;
    check_left_behind(w, node, kind);
    w->leaving = false;
}

bool is_null_constant(BugWalk* w, u32 node);

// A local that "return [&] { return x; };" leaves a reference to: the token that names it in the closure's capture list, or in
// the body of one that captures by default; 0 if there is none. `open` is the closure's "[".
static u32 returned_capture(BugWalk* w, u32 open) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const u32 count = p->toks.count;
    const auto left_behind = [&](u32 tok) {
        const u32 ref = p->toks.data[tok].kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (ref == 0 || ref >= p->decls.count) return false;
        const Decl& d = p->decls.data[ref];
        if ((d.kind != DeclKind::Var && d.kind != DeclKind::Param) || d.scope == 0 || d.tok >= open) return false;
        const ScopeKind home = p->scopes.data[d.scope].kind;
        if (home != ScopeKind::Function && home != ScopeKind::Block) return false;
        if (has_specifier(s, ref, Kw::static_) || has_specifier(s, ref, Kw::extern_) || has_specifier(s, ref, Kw::thread_local_) || has_specifier(s, ref, Kw::constexpr_)) return false;
        const QualType type = decl_type(s, ref, 0);
        if (type == 0 || is_unresolved(s, type)) return false;
        const TypeKind kind = canonical_type(s, type).kind;
        // (A constant of a number's type is read without being captured.)
        if ((canonical(s, type) & kQualConst) && (kind == TypeKind::Builtin || kind == TypeKind::Enum)) return false;
        return kind != TypeKind::LValueRef && kind != TypeKind::RValueRef;
    };
    const bool by_reference = open + 2 < count && tok_is(s, open + 1, Tok::Amp) && (tok_is(s, open + 2, Tok::RSquare) || tok_is(s, open + 2, Tok::Comma));
    u32 tok = open + 1;
    for (u32 depth = 0; tok < count && !(depth == 0 && tok_is(s, tok, Tok::RSquare)); ++tok) {
        if (tok_is(s, tok, Tok::LSquare) || tok_is(s, tok, Tok::LParen) || tok_is(s, tok, Tok::LBrace)) ++depth;
        else if (tok_is(s, tok, Tok::RSquare) || tok_is(s, tok, Tok::RParen) || tok_is(s, tok, Tok::RBrace)) --depth;
        else if (depth == 0 && tok_is(s, tok - 1, Tok::Amp) && !tok_is(s, tok + 1, Tok::Equal) && left_behind(tok)) return tok;
    }
    if (!by_reference) return 0;
    const u32 listed_end = tok;
    while (tok < count && !tok_is(s, tok, Tok::LBrace)) ++tok;
    const u32 body = tok;
    const u32 end = skip_group(s, body, count);
    // (What is copied in the list, "[&, x]", or may be another thing of the name, declared in the body, is not told apart by its token.)
    const auto may_be_another = [&](u32 name) {
        for (u32 at = open + 1; at < listed_end; ++at) {
            if (tok_at(s, at).kind == Tok::Identifier && tok_at(s, at).ident == name) return true;
        }
        for (u32 at = body; at < end; ++at) {
            const u32 ref = tok_at(s, at).kind == Tok::Identifier && tok_at(s, at).ident == name && at < p->tok_ref.count ? p->tok_ref.data[at] : 0;
            if (ref != 0 && ref < p->decls.count && p->decls.data[ref].tok > open) return true;
        }
        for (u32 at = 1; at < p->decls.count; ++at) {
            if (p->decls.data[at].name == name && p->decls.data[at].tok > open && p->decls.data[at].tok < end) return true;
        }
        return false;
    };
    for (; tok < end; ++tok) {
        const Kw word = kw_at(s, tok);
        if ((word == Kw::sizeof_ || word == Kw::decltype_ || word == Kw::noexcept_ || word == Kw::alignof_ || word == Kw::typeid_) && tok_is(s, tok + 1, Tok::LParen)) {
            tok = skip_group(s, tok + 1, end) - 1;  // (not used there)
        } else if (!tok_is(s, tok - 1, Tok::Period) && !tok_is(s, tok - 1, Tok::Arrow) && !tok_is(s, tok - 1, Tok::ColonColon) && left_behind(tok) && !may_be_another(tok_at(s, tok).ident)) {
            return kw_at(s, tok - 1) == Kw::sizeof_ ? 0 : tok;
        }
    }
    return 0;
}

void check_returned_address(BugWalk* w, u32 value) {
    Sema* s = w->s;
    const Parser* p = s->p;
    check_closure_captures(w, value, w->result, 0);
    // (A closure returned as itself, by "auto".)
    if ((s->options.warnings.words[0] & kWarnReturnStackAddress) && w->deduces && w->lambda == 0 && !w->unreached && value != 0) {
        const u32 closure = unparenthesized(p, value);
        if (closure != 0 && p->nodes.data[closure].kind == NodeKind::Lambda && tok_is(s, p->nodes.data[closure].tok, Tok::LSquare)) {
            if (returned_capture(w, p->nodes.data[closure].tok) != 0) sema_report(s, p->nodes.data[closure].tok, DiagSeverity::Warning, DiagCode::ReturnStackAddress);
        }
    }
    if ((s->options.warnings.words[1] & kMoreNonnull) && !w->unreached && w->lambda == 0 && w->function != 0 && value != 0 && w->result != 0 && w->t->body_inst == 0 && canonical_type(s, w->result).kind == TypeKind::Pointer &&
        is_null_constant(w, value) && (nonnull_of(s, w->function) & kNonnullResult))
        sema_report(s, p->nodes.data[value].tok, DiagSeverity::Warning, DiagCode::NullReturned);
    if (!(s->options.warnings.words[0] & kWarnReturnStackAddress) || (w->result == 0 && !w->deduces) || value == 0) return;
    // (What "auto" deduces from "&x" or an array is a pointer.)
    const TypeKind kind = w->result != 0 ? canonical_type(s, w->result).kind : TypeKind::Pointer;
    u32 node = unparenthesized(p, value);
    if (node == 0) return;
    // ("return view;" of a class that keeps what a temporary held.)
    if (kind == TypeKind::Record) {
        // ("return {&local};". Of "return Agg{&local};" clang says nothing.)
        if (check_aggregate_members(w, node, w->result, true, 0)) return;
        return check_returned_temporary(w, node, kind);
    }
    if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) {
        // ("static_cast<T&&>(local)" names the local still.)
        const Node& cast = p->nodes.data[node];
        if (cast.kind == NodeKind::NamedCast && kw_at(s, cast.tok) == Kw::static_cast_) {
            const Node& to = p->nodes.data[cast.first];
            const QualType type = to.kind == NodeKind::Type ? read_type_id(s, to.tok, to.extra, w->t->env) : 0;
            const TypeKind made = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type).kind : TypeKind::None;
            if (made != TypeKind::LValueRef && made != TypeKind::RValueRef) return;
            node = unparenthesized(p, cast.last);
        }
        if (local_of(w, node, 0) == 0) return check_returned_temporary(w, node, kind);
        // (An object of another class is converted, and its conversion function may give a reference to what lives on.)
        const Type given = value_type(w, node);
        const Type wanted = canonical_type(s, canonical_type(s, w->result).a);
        if (given.kind == TypeKind::Record && (wanted.kind != TypeKind::Record || given.a != wanted.a || given.d != wanted.d)) {
            bool derived = false;
            Why why = Why::None;
            if (wanted.kind != TypeKind::Record || !is_base_of(s, Entity{wanted.a, wanted.d}, Entity{given.a, given.d}, &derived, &why, 0) || !derived) return;
        }
        const u32 local = local_of(w, node, 0);
        sema_report_more(s, p->nodes.data[node].tok, DiagSeverity::Warning, DiagCode::ReturnStackAddress, 0, local != 0 ? quoted_local(s, local) : Str{});
    } else if (kind == TypeKind::Pointer) {
        const Node& n = p->nodes.data[node];
        const bool address = n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Amp) && local_of(w, n.first, 0) != 0;
        const bool decays = (n.kind == NodeKind::Name || n.kind == NodeKind::Member) && local_of(w, node, 0) != 0 && value_type(w, node).kind == TypeKind::Array;
        // (Which local: "&x" and an array by its name.)
        if (address || decays) sema_report_more(s, n.tok, DiagSeverity::Warning, DiagCode::ReturnStackAddress, 0, quoted_local(s, local_of(w, address ? n.first : node, 0)));
        else check_returned_temporary(w, node, kind);
    }
}

// Whether two expressions of names, members and operators are the same, "a->b" and "(a->b)". (False of any other kind.)
static bool same_expression(const Parser* p, u32 left, u32 right, u32 depth) {
    left = unparenthesized(p, left);
    right = unparenthesized(p, right);
    if (left == 0 || right == 0 || depth > 32) return false;
    const Node& a = p->nodes.data[left];
    const Node& b = p->nodes.data[right];
    if (a.kind != b.kind || a.op != b.op || a.ref != b.ref) return false;
    switch (a.kind) {
        case NodeKind::This: return true;
        case NodeKind::Name: return a.ref != 0;
        case NodeKind::Unary: case NodeKind::Binary: case NodeKind::Subscript: case NodeKind::Member: break;
        default: return false;
    }
    if (a.kind == NodeKind::Member && (p->toks.data[a.tok].kind != Tok::Identifier || p->toks.data[b.tok].kind != Tok::Identifier || p->toks.data[a.tok].ident != p->toks.data[b.tok].ident)) return false;
    u32 x = a.first;
    u32 y = b.first;
    for (; x != 0 && y != 0; x = p->nodes.data[x].next, y = p->nodes.data[y].next) {
        if (!same_expression(p, x, y, depth + 1)) return false;
    }
    return x == y;
}

// memset, memcpy, memmove and memcmp: a size that is of the pointer itself, and an object with a vtable.
void check_memory_call(BugWalk* w, const Node& call) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const u32 callee = unparenthesized(p, call.first);
    if (callee == 0 || p->nodes.data[callee].kind != NodeKind::Name) return;
    const PpToken& name = p->toks.data[p->nodes.data[callee].tok];
    if (name.kind != Tok::Identifier) return;
    Str text = ident_text(s, name.ident);
    if (text.len > 10 && std::memcmp(text.data, "__builtin_", 10) == 0) text = Str{text.data + 10, text.len - 10};
    const bool set = str_eq(text, str_lit("memset"));
    const bool compare = str_eq(text, str_lit("memcmp"));
    if (!set && !compare && !str_eq(text, str_lit("memcpy")) && !str_eq(text, str_lit("memmove"))) return;
    const u32 named = p->nodes.data[callee].ref;
    if (named != 0 && named < p->decls.count && p->decls.data[named].kind == DeclKind::Function && !(p->decls.data[named].reserved & kDeclCLinkage)) return;  // (the program's own)
    u32 args[3] = {};
    u32 count = 0;
    for (u32 arg = p->nodes.data[call.first].next; arg != 0; arg = p->nodes.data[arg].next) {
        if (count == 3) return;
        args[count++] = arg;
    }
    if (count != 3) return;
    const Node& size = p->nodes.data[unparenthesized(p, args[2])];
    QualType measured = 0;
    u32 measured_node = 0;
    if (size.kind == NodeKind::Sizeof && size.first != 0 && tok_is(s, size.tok, Tok::Identifier)) {
        const Node& of = p->nodes.data[size.first];
        if (of.kind != NodeKind::Type) measured_node = size.first;
        measured = of.kind == NodeKind::Type ? read_type_id(s, of.tok, of.extra, w->t->env) : body_expr(w->t, unparenthesized(p, size.first)).type;
        if (measured != 0 && (is_unresolved(s, measured) || canonical_type(s, measured).kind != TypeKind::Pointer)) measured = 0;
    }
    for (u32 i = 0; i < (set ? 1u : 2u); ++i) {
        Type type = value_type(w, args[i]);
        if (type.kind == TypeKind::Array) continue;
        if (type.kind != TypeKind::Pointer) continue;
        Expr given = body_expr(w->t, args[i]);
        const Type pointee = canonical_type(s, type.a);
        // (A size of the very pointer given, or of its type if that points to a class: "memmove(&next, at, sizeof(char*))" reads a
        // pointer from the bytes at `at`.)
        if ((s->options.warnings.words[0] & kWarnSizeofPointerMemaccess) && measured != 0 && (canonical(s, measured) & ~kQualMask) == (canonical(s, given.type) & ~kQualMask) &&
            !(pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void) && (pointee.kind == TypeKind::Record || same_expression(p, measured_node, args[i], 0))) {
            sema_report(s, size.tok, DiagSeverity::Warning, DiagCode::SizeofPointerMemaccess);
            return;
        }
        // (What memcpy and memmove only read from may have a vtable too.)
        if ((s->options.warnings.words[0] & kWarnDynamicClassMemaccess) && pointee.kind == TypeKind::Record && pointee.a != 0 && !decl_is_dependent(s, pointee.a) && class_is_dynamic(s, pointee.a, pointee.d)) {
            sema_report(s, p->nodes.data[args[i]].tok, DiagSeverity::Warning, DiagCode::DynamicClassMemaccess);
            return;
        }
    }
}

// Where "v.a[1].b" stands in the variable `v`: its name's node, and the bytes before it in `offset`. 0 where the path is not of
// members named with "." and elements of arrays counted by constants.
static u32 variable_and_offset(BugWalk* w, u32 node, u64* offset) {
    Sema* s = w->s;
    const Parser* p = s->p;
    *offset = 0;
    for (u32 depth = 0; node != 0 && depth < 16; ++depth) {
        const Node& n = p->nodes.data[node];
        if (n.kind == NodeKind::Name) return node;
        if (n.kind == NodeKind::Member) {
            if (!tok_is(s, n.tok - 1, Tok::Period)) return 0;
            u32 field = 0;
            u32 inst = 0;
            if (!body_member(w->t, node, &field, &inst) || field == 0 || field >= p->decls.count || p->decls.data[field].kind != DeclKind::Field) return 0;
            const Expr object = body_expr(w->t, n.first);
            if (object.type == 0 || is_unresolved(s, object.type)) return 0;
            const Type of = canonical_type(s, object.type);
            if (of.kind != TypeKind::Record) return 0;
            Why why = Why::None;
            const RecordLayout* layout = layout_of(s, of.a, of.d, &why);
            if (layout == nullptr) return 0;
            u32 at = 0;
            while (at < layout->field_count && s->field_decls.data[layout->first_field + at] != field) ++at;
            if (at == layout->field_count) return 0;  // (a base's, or an unnamed struct's)
            *offset += s->field_offsets.data[layout->first_field + at] / 8;
            node = unparenthesized(p, n.first);
            continue;
        }
        if (n.kind == NodeKind::Subscript) {
            const u32 array = unparenthesized(p, n.first);
            const u32 index = array != 0 ? p->nodes.data[n.first].next : 0;
            const Expr of = array != 0 ? body_expr(w->t, array) : Expr{};
            const Expr element = body_expr(w->t, node);
            Value v = {};
            Why why = Why::None;
            if (index == 0 || of.type == 0 || element.type == 0 || is_unresolved(s, of.type) || canonical_type(s, of.type).kind != TypeKind::Array ||
                !eval_number_node(s, index, w->t->env, &v, &why) || v.object != 0 || v.bits > 0xFFFFFF) return 0;
            *offset += v.bits * bytes_of(s, element.type);
            node = array;
            continue;
        }
        return 0;
    }
    return 0;
}

// "memcpy(d, s, 8)" or "strcpy(d, "longer")" into a variable `d` that is smaller, of the C library's functions.
void check_buffer_size(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreFortifySource) || w->unreached || w->t->body_inst != 0 || w->t->in_template) return;
    const Node& call = p->nodes.data[node];
    const u32 callee = unparenthesized(p, call.first);
    if (callee == 0 || p->nodes.data[callee].kind != NodeKind::Name) return;
    const PpToken& name = p->toks.data[p->nodes.data[callee].tok];
    if (name.kind != Tok::Identifier) return;
    Str text = ident_text(s, name.ident);
    const bool builtin = text.len > 10 && std::memcmp(text.data, "__builtin_", 10) == 0;
    if (builtin) text = Str{text.data + 10, text.len - 10};
    const bool copies_string = str_eq(text, str_lit("strcpy"));
    u32 size_at = 0;  // the argument that says how many bytes
    if (str_eq(text, str_lit("memcpy")) || str_eq(text, str_lit("memmove")) || str_eq(text, str_lit("memset")) || str_eq(text, str_lit("strncpy"))) size_at = 2;
    else if (str_eq(text, str_lit("snprintf")) || str_eq(text, str_lit("vsnprintf"))) size_at = 1;
    else if (!copies_string) return;
    const u32 named = p->nodes.data[callee].ref;
    if (!builtin && (named == 0 || named >= p->decls.count || !(p->decls.data[named].reserved & kDeclCLinkage))) return;  // (the program's own)
    u32 args[3] = {};
    u32 count = 0;
    for (u32 arg = p->nodes.data[call.first].next; arg != 0 && count < 3; arg = p->nodes.data[arg].next) args[count++] = arg;
    if (count <= (copies_string ? 1u : size_at)) return;
    // The destination: a variable's array, or a variable's address.
    u32 to = unparenthesized(p, args[0]);
    const bool address = to != 0 && p->nodes.data[to].kind == NodeKind::Unary && tok_is(s, p->nodes.data[to].tok, Tok::Amp);
    if (address) to = unparenthesized(p, p->nodes.data[to].first);
    // (A member or element of a variable holds what is left of the variable from there on, as clang counts it.)
    const u32 given = to;
    u64 offset = 0;
    to = variable_and_offset(w, to, &offset);
    if (to == 0) return;
    // (What a reference is bound to may be of any size.)
    const u32 declared = p->nodes.data[to].ref;
    const QualType written = declared != 0 && declared < p->decls.count && (p->decls.data[declared].kind == DeclKind::Var || p->decls.data[declared].kind == DeclKind::Param) ? decl_type(s, declared, 0) : 0;
    if (written == 0 || is_unresolved(s, written)) return;
    const TypeKind written_kind = canonical_type(s, written).kind;
    if (written_kind == TypeKind::LValueRef || written_kind == TypeKind::RValueRef) return;
    const Expr held = body_expr(w->t, to);
    if (held.type == 0 || is_unresolved(s, held.type) || held.category == kPrvalue) return;
    const Expr written_to = given == to ? held : body_expr(w->t, given);
    if (written_to.type == 0 || is_unresolved(s, written_to.type)) return;
    if (!address && canonical_type(s, written_to.type).kind != TypeKind::Array) return;
    const u64 whole = bytes_of(s, held.type);
    if (whole == 0 || offset >= whole) return;
    const u64 room = whole - offset;
    if (copies_string) {
        const u32 from = unparenthesized(p, args[1]);
        if (from == 0 || p->nodes.data[from].kind != NodeKind::String) return;
        // (With a NUL written inside, less is copied than the literal holds.)
        for (u32 tok = p->nodes.data[from].tok; tok < p->toks.count && p->toks.data[tok].kind == Tok::StringLiteral; ++tok) {
            const Str spelled = pp_spelling(p->pp, &s->scratch, p->toks.data[tok]);
            for (u64 i = 0; i + 1 < spelled.len; ++i) {
                if (spelled.data[i] == '\\' && (spelled.data[i + 1] == '0' || spelled.data[i + 1] == 'x' || spelled.data[i + 1] == 'u')) return;
            }
        }
        const Type literal = canonical_type(s, body_expr(w->t, from).type);
        if (literal.kind == TypeKind::Array && bytes_of(s, body_expr(w->t, from).type) > room) sema_report(s, p->nodes.data[callee].tok, DiagSeverity::Warning, DiagCode::BufferOverflow);
        return;
    }
    Value v = {};
    Why why = Why::None;
    if (!eval_number_node(s, args[size_at], w->t->env, &v, &why) || v.object != 0) return;
    const u64 bytes = v.width < 64 ? v.bits & ((u64{1} << v.width) - 1) : v.bits;
    if (bytes > room && (v.is_unsigned || static_cast<i64>(v.bits) >= 0)) sema_report(s, p->nodes.data[callee].tok, DiagSeverity::Warning, DiagCode::BufferOverflow);
}

// "f(0)" where the parameter is declared "nonnull".
void check_null_arguments(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreNonnull) || w->unreached || w->t->body_inst != 0 || w->t->in_template) return;
    const u32 callee = p->nodes.data[node].first;
    if (callee == 0) return;
    bool null = false;
    for (u32 arg = p->nodes.data[callee].next; arg != 0 && !null; arg = p->nodes.data[arg].next) null = is_null_constant(w, arg);
    u32 decl = 0;
    u32 inst = 0;
    if (!null || !body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count || inst != 0 || p->decls.data[decl].kind != DeclKind::Function) return;
    const u32 mask = nonnull_of(s, decl) & ~kNonnullResult;
    const QualType made = mask != 0 ? decl_type(s, decl, 0) : 0;
    const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
    if (function.kind != TypeKind::Function) return;
    u32 at = 0;
    for (u32 arg = p->nodes.data[callee].next; arg != 0 && at < function.c && at < 30; arg = p->nodes.data[arg].next, ++at) {
        if (!(mask & (kNonnullAll | (1u << at))) || !is_null_constant(w, arg) || canonical_type(s, s->type_lists.data[function.b + at]).kind != TypeKind::Pointer) continue;
        sema_report(s, p->nodes.data[arg].tok, DiagSeverity::Warning, DiagCode::NullToNonnull);
    }
}

// "c == 300" of an unsigned char: a constant that the other side's type cannot hold.
void check_out_of_range(BugWalk* w, const Node& n, u32 left, u32 right) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreOutOfRangeCompare) || w->unreached || w->t->in_template || w->t->body_inst != 0 || !written_here(p, n.tok)) return;
    for (u32 side = 0; side < 2; ++side) {
        const u32 held = side == 0 ? left : right;
        const u32 constant = side == 0 ? right : left;
        const Expr e = body_expr(w->t, held);
        if (e.type == 0 || is_unresolved(s, e.type) || e.bit_width != 0) continue;
        const Type t = canonical_type(s, e.type);
        if (t.kind != TypeKind::Builtin || !builtin_is_integer(t.builtin)) continue;
        const u64 size = builtin_size(t.builtin);
        const Expr o = body_expr(w->t, constant);
        if (o.type == 0 || is_unresolved(s, o.type)) continue;
        const Type ot = canonical_type(s, o.type);
        if (ot.kind != TypeKind::Builtin || !builtin_is_integer(ot.builtin)) continue;
        // (Only a narrow type, or a constant of a wider one, can be out of range: the rest is not asked for.)
        if (size >= 4 && builtin_size(ot.builtin) <= size) continue;
        Value v = {};
        Value own = {};
        Why why = Why::None;
        if (!eval_number_node(s, constant, w->t->env, &v, &why) || v.object != 0) continue;
        if (eval_number_node(s, held, w->t->env, &own, &why)) return;
        const u64 bits = widened(v);
        const bool negative = !v.is_unsigned && static_cast<i64>(bits) < 0;
        const u32 width = t.builtin == Builtin::Bool ? 1 : static_cast<u32>(size * 8);
        const bool is_signed = t.builtin != Builtin::Bool && builtin_is_signed(t.builtin);
        bool outside;
        // (A negative value beside an unsigned constant of the usual width or wider is converted to it, "c == 0xffffffffu".)
        const u32 other_bits = static_cast<u32>(builtin_size(ot.builtin) * 8);
        if (v.is_unsigned && is_signed && width < other_bits && other_bits >= 32 && other_bits <= 64 && !negative && bits >= (other_bits == 64 ? u64{0} : u64{1} << other_bits) - (u64{1} << (width - 1))) return;
        if (negative) outside = !is_signed ? size < 4 || t.builtin == Builtin::Bool : width < 64 && static_cast<i64>(bits) < -(i64{1} << (width - 1));
        else outside = width < 64 ? bits > (u64{1} << (is_signed ? width - 1 : width)) - 1 : false;
        // (An "int" beside a larger unsigned constant is converted, not held to its own range.)
        if (size >= 4 && (v.is_unsigned != !is_signed) && builtin_size(ot.builtin) <= size) continue;
        if (outside) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::OutOfRangeCompare);
        return;
    }
}

bool integer_literal(BugWalk* w, u32 node, u64* value);

// "200" and less fits every integer type but "bool".
bool may_be_out_of_range(BugWalk* w, u32 node) {
    const Parser* p = w->s->p;
    node = unparenthesized(p, node);
    bool negated = false;
    while (node != 0 && p->nodes.data[node].kind == NodeKind::Unary && tok_is(w->s, p->nodes.data[node].tok, Tok::Minus)) {
        negated = true;
        node = unparenthesized(p, p->nodes.data[node].first);
    }
    u64 value = 0;
    return node != 0 && integer_literal(w, node, &value) && (negated ? value != 0 : value > 127);
}

// Whether what `node` gives is 0 or 1 by what it is written as: "!a", "a < b", "a && b". (Not where a class's operator
// is what it calls.)
static bool gives_truth(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Name || n.kind == NodeKind::Member) {
        const Expr held = body_expr(w->t, node);  // (a "bool" variable or member)
        if (held.type == 0 || is_unresolved(s, held.type) || held.bit_width != 0) return false;
        const Type t = canonical_type(s, held.type);
        return t.kind == TypeKind::Builtin && t.builtin == Builtin::Bool;
    }
    const Tok op = static_cast<Tok>(n.op);
    const bool truth = (n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Exclaim)) ||
                       (n.kind == NodeKind::Binary && (op == Tok::EqualEqual || op == Tok::ExclaimEqual || op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual ||
                                                       op == Tok::GreaterEqual || op == Tok::AmpAmp || op == Tok::PipePipe));
    if (!truth) return false;
    u32 decl = 0;
    u32 inst = 0;
    return !(body_callee(w->t, node, &decl, &inst) && decl != 0);
}

// "(a < b) > 1", "2 > !a": a truth value beside a number with which the comparison comes out the same for 0 and for 1.
static bool check_truth_compare(BugWalk* w, const Node& n, u32 left, u32 right) {
    Sema* s = w->s;
    const Parser* p = s->p;
    for (u32 side = 0; side < 2; ++side) {
        const u32 held = side == 0 ? left : right;
        u32 constant = unparenthesized(p, side == 0 ? right : left);
        bool negated = false;
        if (constant != 0 && p->nodes.data[constant].kind == NodeKind::Unary && tok_is(s, p->nodes.data[constant].tok, Tok::Minus)) {
            negated = true;
            constant = unparenthesized(p, p->nodes.data[constant].first);
        }
        u64 bits = 0;
        if (constant == 0 || !integer_literal(w, constant, &bits) || bits > 0x7FFFFFFF || !gives_truth(w, held)) continue;
        const i64 value = negated ? -static_cast<i64>(bits) : static_cast<i64>(bits);
        const Tok op = static_cast<Tok>(n.op);
        bool result[2] = {};
        for (i64 truth = 0; truth < 2; ++truth) {
            const i64 a = side == 0 ? truth : value;
            const i64 b = side == 0 ? value : truth;
            result[truth] = op == Tok::EqualEqual ? a == b : op == Tok::ExclaimEqual ? a != b : op == Tok::Less ? a < b : op == Tok::Greater ? a > b : op == Tok::LessEqual ? a <= b : a >= b;
        }
        if (result[0] == result[1]) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::OutOfRangeCompare);
        return true;
    }
    return false;
}

// The warning of what a comparison is given, where no function of the program's is the operator.
void check_binary_types(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (!(s->options.warnings.words[1] & kMoreOutOfRangeCompare) || n.first == 0) return;
    const u32 right = p->nodes.data[n.first].next;
    const Tok op = static_cast<Tok>(n.op);
    if (op != Tok::EqualEqual && op != Tok::ExclaimEqual && op != Tok::Less && op != Tok::Greater && op != Tok::LessEqual && op != Tok::GreaterEqual) return;
    if (!w->unreached && !w->t->in_template && w->t->body_inst == 0 && written_here(p, n.tok) && check_truth_compare(w, n, n.first, right)) return;
    // (Only beside a number written here that some type could not hold: typing the sides costs too much to ask of every comparison.)
    if (!may_be_out_of_range(w, n.first) && !may_be_out_of_range(w, right)) return;
    u32 decl = 0;
    u32 inst = 0;
    if (body_callee(w->t, node, &decl, &inst) && decl != 0) return;
    check_out_of_range(w, n, n.first, right);
}

// "new const char*(value)": what is made keeps the pointer.
void check_new_pointer(BugWalk* w, const Node& made) {
    Sema* s = w->s;
    const Parser* p = s->p;
    u32 type = 0;
    u32 init = 0;
    for (u32 child = made.first; child != 0; child = p->nodes.data[child].next) {
        const NodeKind kind = p->nodes.data[child].kind;
        if (kind == NodeKind::Type) type = child;
        else if (type != 0 && kind != NodeKind::ParenInit && kind != NodeKind::InitList) return;
        else if (type != 0) init = child;
    }
    if (type == 0 || init == 0 || p->nodes.data[init].first == 0 || p->nodes.data[init].first != p->nodes.data[init].last) return;
    const QualType written = read_type_id(s, p->nodes.data[type].tok, p->nodes.data[type].extra, w->t->env);
    const u32 value = p->nodes.data[init].first;
    check_closure_captures(w, value, kw_at(s, p->nodes.data[type].tok) == Kw::auto_ ? 0 : written, 0);
    if (written != 0 && !is_unresolved(s, written)) {
        if (canonical_type(s, written).kind == TypeKind::Record && object_dangles(w, init, written)) sema_report(s, p->nodes.data[value].tok, DiagSeverity::Warning, DiagCode::DanglingTemporary);
        if (canonical_type(s, written).kind == TypeKind::Pointer) check_dangling(w, value, written);
    } else if (kw_at(s, p->nodes.data[type].tok) == Kw::auto_) {
        const Expr given = body_expr(w->t, value);
        if (given.type != 0 && !is_unresolved(s, given.type) && canonical_type(s, given.type).kind == TypeKind::Pointer) check_dangling(w, value, given.type);
    }
}

// "delete p" of a local that was given "new T[n]", and "delete[] p" of one given "new T".
void check_delete(BugWalk* w, const Node& del) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const u32 operand = unparenthesized(p, del.first);
    if (operand == 0 || p->nodes.data[operand].kind != NodeKind::Name || local_of(w, operand, 0) == 0) return;
    const Decl& d = p->decls.data[p->nodes.data[operand].ref];
    const u32 init = d.kind == DeclKind::Var ? unparenthesized(p, d.init) : 0;
    if (init == 0 || p->nodes.data[init].kind != NodeKind::New) return;
    const Node& made = p->nodes.data[init];
    bool past_type = false;
    bool array = false;
    for (u32 child = made.first; child != 0; child = p->nodes.data[child].next) {
        const NodeKind kind = p->nodes.data[child].kind;
        if (kind == NodeKind::Type) {
            past_type = true;
            // ("new A3" of an array's alias makes an array too.)
            const QualType written = read_type_id(s, p->nodes.data[child].tok, p->nodes.data[child].extra, w->t->env);
            array = array || (written != 0 && !is_unresolved(s, written) && canonical_type(s, written).kind == TypeKind::Array);
        }
        else if (past_type && kind != NodeKind::ParenInit && kind != NodeKind::InitList) array = true;
    }
    if (array != (del.op == 1)) sema_report_more(s, del.tok, DiagSeverity::Warning, DiagCode::MismatchedNewDelete, made.tok, Str{});
}

// The value of an integer literal; false if `node` is not one.
bool integer_literal(BugWalk* w, u32 node, u64* out) {
    const Parser* p = w->s->p;
    node = unparenthesized(p, node);
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Number) return false;
    const Type type = value_type(w, node);
    if (type.kind != TypeKind::Builtin || !builtin_is_integer(type.builtin)) return false;
    Value value = {};
    Why why = Why::None;
    if (!eval_node(w->s, node, w->t->env, &value, &why)) return false;
    *out = value.bits;
    return true;
}

// Whether `node` is "0" or "nullptr", under whatever casts.
bool is_null_constant(BugWalk* w, u32 node) {
    const Parser* p = w->s->p;
    node = unparenthesized(p, node);
    while (node != 0 && (p->nodes.data[node].kind == NodeKind::CStyleCast || p->nodes.data[node].kind == NodeKind::NamedCast)) node = unparenthesized(p, p->nodes.data[node].last);
    if (node == 0) return false;
    u64 value = 1;
    return p->nodes.data[node].kind == NodeKind::Nullptr || (integer_literal(w, node, &value) && value == 0);
}

// Whether `node` names a const variable of an integer type that was given 0.
bool constant_zero(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Name) return false;
    const u32 ref = p->nodes.data[node].ref;
    if (ref == 0 || ref >= p->decls.count || p->decls.data[ref].kind != DeclKind::Var || p->decls.data[ref].init == 0) return false;
    const QualType type = decl_type(s, ref, 0);
    if (type == 0 || is_unresolved(s, type) || (canonical(s, type) & (kQualConst | kQualVolatile)) != kQualConst) return false;
    const Type c = canonical_type(s, type);
    Value value = {};
    Why why = Why::None;
    return c.kind == TypeKind::Builtin && builtin_is_integer(c.builtin) && eval_node(s, node, w->t->env, &value, &why) && value.bits == 0;
}

// The value of "N", a parameter of the template whose instance is walked; false if `node` is no such name.
bool parameter_value(BugWalk* w, u32 node, u64* out) {
    const Parser* p = w->s->p;
    node = unparenthesized(p, node);
    if (node == 0 || w->t->body_inst == 0 || p->nodes.data[node].kind != NodeKind::Name) return false;
    const u32 ref = p->nodes.data[node].ref;
    if (ref == 0 || ref >= p->decls.count || p->decls.data[ref].kind != DeclKind::TemplateValueParam) return false;
    const Type type = value_type(w, node);
    Value value = {};
    Why why = Why::None;
    if (type.kind != TypeKind::Builtin || !builtin_is_integer(type.builtin) || !eval_node(w->s, node, w->t->env, &value, &why)) return false;
    *out = value.bits;
    return true;
}

// "/", "%", "<<", ">>" and "+", with the assignments they make.
// Whether `node` is written with number literals and operators alone, "4608 * 1024 * 1024".
static bool of_literals(const Parser* p, u32 node, u32 depth) {
    if (node == 0 || depth > 16) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Number || n.kind == NodeKind::Char) return true;
    if (n.kind == NodeKind::Paren || n.kind == NodeKind::Unary) return of_literals(p, n.first, depth + 1);
    return n.kind == NodeKind::Binary && of_literals(p, n.first, depth + 1) && of_literals(p, n.last, depth + 1);
}

// Whether `node`, of an integer type, is made of literals alone and is zero: "1 - 1", "!1", "false", "(int)0.0".
static bool literal_zero(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    u32 made_of = unparenthesized(p, node);
    if (made_of != 0 && p->nodes.data[made_of].kind == NodeKind::CStyleCast) made_of = unparenthesized(p, p->nodes.data[made_of].last);
    if (made_of == 0 || !(p->nodes.data[made_of].kind == NodeKind::Bool || of_literals(p, made_of, 0))) return false;
    const Type type = value_type(w, node);
    if (type.kind != TypeKind::Builtin || !builtin_is_integer(type.builtin)) return false;
    Value v = {};
    Why why = Why::None;
    return eval_number_node(s, node, w->t->env, &v, &why) && v.object == 0 && v.bits == 0;
}

// The value of `v`, the bits of a value of the integer type `b`, which is no unsigned one of 64 bits.
static i64 as_read(const Value& v, Builtin b) {
    const u64 bytes = builtin_size(b);
    if (bytes >= 8) return static_cast<i64>(v.bits);
    const u64 bits = v.bits & ((u64{1} << (bytes * 8)) - 1);
    const u64 sign = u64{1} << (bytes * 8 - 1);
    return static_cast<i64>(bits) - (builtin_is_signed(b) && (bits & sign) != 0 ? static_cast<i64>(sign * 2) : 0);
}

// Whether "x op y", a "+", "-" or "*", is no value of 64 bits with a sign; `out` is the value where it is one.
static bool leaves_64_bits(i64 x, i64 y, Tok op, i64* out) {
    const u64 a = static_cast<u64>(x);
    const u64 b = static_cast<u64>(y);
    const u64 r = op == Tok::Plus ? a + b : op == Tok::Minus ? a - b : a * b;
    *out = static_cast<i64>(r);
    if (op == Tok::Plus) return ((a ^ r) & (b ^ r)) >> 63 != 0;
    if (op == Tok::Minus) return ((a ^ b) & (a ^ r)) >> 63 != 0;
    const u64 left = x < 0 ? 0 - a : a;
    const u64 right = y < 0 ? 0 - b : b;
    const u64 most = (x < 0) != (y < 0) ? u64{1} << 63 : (u64{1} << 63) - 1;
    return left != 0 && right > most / left;
}

// -Wstring-plus-char: "s + 'c'", where "s" points to characters, adds to the pointer and not to the text.
static void check_string_plus_char(BugWalk* w, const Node& n) {
    Sema* s = w->t->s;
    const Parser* p = s->p;
    const bool first_is = p->nodes.data[n.first].kind == NodeKind::Char;
    if (first_is == (p->nodes.data[n.last].kind == NodeKind::Char)) return;
    const Type type = value_type(w, first_is ? n.last : n.first);
    if (type.kind != TypeKind::Pointer && type.kind != TypeKind::Array) return;
    const Type to = canonical_type(s, type.a);
    if (to.kind != TypeKind::Builtin) return;
    const Builtin b = to.builtin;
    if (b == Builtin::Char || b == Builtin::SChar || b == Builtin::UChar || b == Builtin::WChar || b == Builtin::Char8 || b == Builtin::Char16 || b == Builtin::Char32)
        sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::StringPlusChar);
}

// "1024 * 1024 * 4096": a constant "+", "-" or "*" whose result its signed type does not hold. (Said at the operation that
// overflows; what is made of its result is no constant, and is not said again.)
static void check_constant_overflow(BugWalk* w, const Node& n, Tok op) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (w->unreached) return;  // ("0 ? 65536 * 65536 : 1")
    const u32 node = static_cast<u32>(&n - p->nodes.data);
    if (!of_literals(p, n.first, 0) || !of_literals(p, n.last, 0)) return;
    const Type type = value_type(w, node);
    if (type.kind != TypeKind::Builtin || (type.builtin != Builtin::Int && type.builtin != Builtin::Long && type.builtin != Builtin::LongLong)) return;
    Value a = {};
    Value b = {};
    Why why = Why::None;
    if (!eval_number_node(s, n.first, w->t->env, &a, &why) || !eval_number_node(s, n.last, w->t->env, &b, &why)) return;
    // (Each operand as its own type reads its bits: an "int"'s are its low 32.)
    const Type left = value_type(w, n.first);
    const Type right = value_type(w, n.last);
    if (left.kind != TypeKind::Builtin || right.kind != TypeKind::Builtin) return;
    i64 r = 0;
    const bool lost = leaves_64_bits(as_read(a, left.builtin), as_read(b, right.builtin), op, &r);
    const i64 limit = i64{1} << 31;
    if (lost || (type.builtin != Builtin::LongLong && (r >= limit || r < -limit))) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::ConstantOverflow);
}

void check_arithmetic(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Tok op = static_cast<Tok>(n.op);
    if (!written_here(p, n.tok)) return;
    const u32 right = n.last;
    if ((op == Tok::Star || op == Tok::Plus || op == Tok::Minus) && n.kind == NodeKind::Binary && (s->options.warnings.words[1] & kMoreIntegerOverflow)) check_constant_overflow(w, n, op);
    if (op == Tok::Slash || op == Tok::Percent || op == Tok::SlashEqual || op == Tok::PercentEqual) {
        u64 divisor = 1;
        if (w->unreached || !(s->options.warnings.words[0] & kWarnDivisionByZero)) return;
        if (!((integer_literal(w, right, &divisor) || parameter_value(w, right, &divisor)) && divisor == 0) && !constant_zero(w, right) && !literal_zero(w, right)) return;
        const Type left = value_type(w, n.first);
        if ((left.kind == TypeKind::Builtin && builtin_is_integer(left.builtin)) || left.kind == TypeKind::Enum) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::ZeroDivisor);
    } else if (op == Tok::LessLess || op == Tok::GreaterGreater || op == Tok::LessLessEqual || op == Tok::GreaterGreaterEqual) {
        u64 by = 0;
        if (w->unreached || !(s->options.warnings.words[0] & kWarnShiftCountOverflow)) return;
        // (A parameter's value may be a negative one, which is another mistake.)
        if (!integer_literal(w, right, &by) && !(parameter_value(w, right, &by) && by <= 0x7FFFFFFF)) return;
        if (by < 32) return;
        const Type left = value_type(w, n.first);
        if (left.kind != TypeKind::Builtin || !builtin_is_integer(left.builtin)) return;
        // (Types smaller than int are promoted to it.)
        const u64 bytes = bytes_of(s, body_expr(w->t, n.first).type);
        if (bytes != 0 && by >= (bytes < 4 ? 32 : bytes * 8)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::ShiftPastWidth);
    } else if (op == Tok::Plus && n.kind == NodeKind::Binary) {
        if (s->options.warnings.words[2] & kThirdStringPlusChar) check_string_plus_char(w, n);
        if (!(s->options.warnings.words[0] & kWarnStringPlusInt)) return;
        const bool first_is = p->nodes.data[unparenthesized(p, n.first)].kind == NodeKind::String;
        const bool last_is = p->nodes.data[unparenthesized(p, n.last)].kind == NodeKind::String;
        if (first_is == last_is) return;
        const u32 number = first_is ? n.last : n.first;
        const Type type = value_type(w, number);
        u32 chosen = 0;
        u32 inst = 0;
        // (With an operator of the program's own for an enumeration, nothing is added to the literal.)
        if (type.kind == TypeKind::Enum && body_callee(w->t, static_cast<u32>(&n - p->nodes.data), &chosen, &inst) && chosen != 0) return;
        if ((type.kind == TypeKind::Builtin && builtin_is_integer(type.builtin)) || type.kind == TypeKind::Enum) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::StringPlusInt);
    }
}

u32 std_move_argument(BugWalk* w, u32 node);

bool points_into_temporary(BugWalk* w, u32 node, bool reference, u32 depth);

// "f(temporary).m": a member, held in the object itself, of what a function gives by reference.
bool member_of_result(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Member || !tok_is(s, p->nodes.data[node].tok - 1, Tok::Period)) return false;
    const u32 object = unparenthesized(p, p->nodes.data[node].first);
    if (object == 0 || depth > 32) return false;
    const bool call = p->nodes.data[object].kind == NodeKind::Call && body_expr(w->t, object).category != kPrvalue;
    if (!call && p->nodes.data[object].kind != NodeKind::Member) return false;
    u32 field = 0;
    u32 inst = 0;
    if (!body_member(w->t, node, &field, &inst) || field == 0 || field >= p->decls.count || p->decls.data[field].kind != DeclKind::Field) return false;
    const QualType type = decl_type(s, field, inst);
    if (type == 0 || is_unresolved(s, type)) return false;
    const TypeKind kind = canonical_type(s, type).kind;
    if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return false;
    return call ? temporary_object(w, object, depth + 1) : member_of_result(w, object, depth + 1);
}

// Whether the object at `node` is a temporary that is gone at the end of the statement, or a part of one.
bool temporary_object(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0 || depth > 32) return false;
    const Expr e = body_expr(w->t, node);
    if (e.type == 0 || is_unresolved(s, e.type)) return false;
    const Type type = canonical_type(s, e.type);
    const Node& n = p->nodes.data[node];
    // ("return object.view();" of a local of a class.)
    // (clang says nothing of what a constructor keeps out of a parameter that owns what it gives.)
    if (w->leaving && n.kind == NodeKind::Name && local_of(w, node, 0) != 0 && !(w->keeping && type.kind == TypeKind::Record && expr_owner_class(s, type.a))) return true;
    if (member_of_result(w, node, depth)) return true;
    // (A member of one is an xvalue; a reference member or a static one is an lvalue, and lives on.)
    if (n.kind == NodeKind::Member && tok_is(s, n.tok - 1, Tok::Period)) {
        // (One of a cast's result is an lvalue where the cast is one, and is the temporary's all the same.)
        const NodeKind of = p->nodes.data[unparenthesized(p, n.first)].kind;
        return (e.category != kLvalue || of == NodeKind::NamedCast || of == NodeKind::CStyleCast) && temporary_object(w, n.first, depth + 1);
    }
    // (And an element of an array that is one.)
    if (n.kind == NodeKind::Subscript) {
        const Type base = value_type(w, n.first);
        if (base.kind == TypeKind::Array) return points_into_temporary(w, n.first, false, depth + 1);
    }
    if ((n.kind == NodeKind::NamedCast || n.kind == NodeKind::CStyleCast) && e.category != kPrvalue) {
        // (A cast of an object to a class it is not one of calls its conversion function, which may refer to anything.)
        const Type from = value_type(w, n.last);
        if (type.kind == TypeKind::Record && from.kind == TypeKind::Record && (from.a != type.a || from.d != type.d)) {
            bool derived = false;
            Why why = Why::None;
            if (!is_base_of(s, Entity{type.a, type.d}, Entity{from.a, from.d}, &derived, &why, 0) || !derived) return false;
        }
        return temporary_object(w, n.last, depth + 1);
    }
    const u32 moved = std_move_argument(w, node);
    if (moved != 0) return temporary_object(w, moved, depth + 1);
    if (e.category != kPrvalue) return type.kind == TypeKind::Record && points_into_temporary(w, node, true, depth + 1);
    return type.kind == TypeKind::Record;
}

static bool named_one_of(Sema* s, u32 decl, const Str* names, u32 count) {
    const PpToken& t = tok_at(s, s->p->decls.data[decl].tok);
    if (t.kind != Tok::Identifier) return false;
    for (u32 i = 0; i < count; ++i) {
        if (str_eq(ident_text(s, t.ident), names[i])) return true;
    }
    return false;
}

// Whether the class `decl` is in the standard library's namespace.
static bool in_std(Sema* s, u32 decl) {
    const Parser* p = s->p;
    for (u32 scope = p->decls.data[decl].scope, steps = 0; scope != 0 && steps < 32; scope = p->scopes.data[scope].parent, ++steps) {
        const Scope& home = p->scopes.data[scope];
        static const Str std_name[] = {str_lit("std")};
        if (home.kind == ScopeKind::Namespace && home.owner != 0 && named_one_of(s, home.owner, std_name, 1)) return true;
    }
    return false;
}

// Whether the class `decl` only points to what another owns, as clang takes it: marked [[gsl::Pointer]], or one of
// the standard library's views.
static bool gsl_pointer_class(Sema* s, u32 decl) {
    const Parser* p = s->p;
    if (decl == 0 || decl >= p->decls.count) return false;
    static const Str views[] = {str_lit("basic_string_view"), str_lit("span")};
    if (named_one_of(s, decl, views, 2) && in_std(s, decl)) return true;
    for (u32 d = decl, steps = 0; d != 0 && steps < 64; d = p->decls.data[d].prev_named, ++steps) {
        if (p->decls.data[d].kind == DeclKind::Class && expr_class_marked(s, d, str_lit("Pointer"))) return true;
    }
    return false;
}

// Whether the class `decl` owns what it points to: marked [[gsl::Owner]], or a container, string or "unique_ptr" of
// the standard library.
static bool gsl_owner_class(Sema* s, u32 decl) {
    const Parser* p = s->p;
    if (decl == 0 || decl >= p->decls.count || !expr_owner_class(s, decl)) return false;
    if (!in_std(s, decl)) return true;
    static const Str owners[] = {str_lit("basic_string"), str_lit("vector"), str_lit("array"), str_lit("deque"), str_lit("list"), str_lit("forward_list"), str_lit("map"), str_lit("set"),
                                 str_lit("multimap"), str_lit("multiset"), str_lit("unordered_map"), str_lit("unordered_set"), str_lit("unordered_multimap"), str_lit("unordered_multiset"), str_lit("unique_ptr")};
    return named_one_of(s, decl, owners, sizeof(owners) / sizeof(owners[0]));
}

// Whether the constructor `decl`, of a class that only points, keeps its first argument `arg`, of the parameter type
// `param`: a temporary owner, or a pointer into a temporary. (clang takes such a parameter for "lifetimebound".)
static bool pointer_class_keeps(BugWalk* w, u32 decl, QualType param, u32 arg) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    // (Part of -Wdangling-gsl, as clang has it: not said under -Wreturn-stack-address alone.)
    if (!(s->options.warnings.words[0] & kWarnDangling) || d.name != kNameConstructor || !gsl_pointer_class(s, p->scopes.data[d.scope].owner)) return false;
    const Type type = canonical_type(s, param);
    if (type.kind == TypeKind::Pointer) return value_dangles(w, arg, param, false);
    if ((type.kind != TypeKind::LValueRef && type.kind != TypeKind::RValueRef) || is_unresolved(s, type.a)) return false;
    const Type to = canonical_type(s, type.a);
    if (to.kind != TypeKind::Record || !gsl_owner_class(s, to.a)) return false;
    const Expr given = body_expr(w->t, arg);
    if (given.type == 0 || is_unresolved(s, given.type)) return false;
    const Type from = canonical_type(s, given.type);
    if (from.kind != TypeKind::Record || !gsl_owner_class(s, from.a)) return false;
    return temporary_object(w, arg, 1);
}

// Whether `decl` is a member of a container of the standard library that gives what is inside the object, so that clang
// takes it for marked "lifetimebound": "s.c_str()", "v.front()", and "operator std::string_view" of a string.
static bool gives_inside_of_std(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Scope& home = p->scopes.data[p->decls.data[decl].scope];
    if (home.owner == 0 || !expr_owner_class(s, home.owner)) return false;
    // ("*make_unique()" and ".get()" of it, "optional().value()", and the adaptors' ends.)
    static const Str unique[] = {str_lit("unique_ptr")};
    static const Str optional[] = {str_lit("optional")};
    static const Str stacks[] = {str_lit("stack"), str_lit("priority_queue")};
    static const Str queue[] = {str_lit("queue")};
    static const Str get[] = {str_lit("get")};
    static const Str value[] = {str_lit("value")};
    static const Str ends[] = {str_lit("top"), str_lit("front"), str_lit("back")};
    if (named_one_of(s, home.owner, unique, 1)) return p->decls.data[decl].name == kNameOperatorTok + static_cast<u32>(Tok::Star) || named_one_of(s, decl, get, 1);
    if (named_one_of(s, home.owner, optional, 1)) return named_one_of(s, decl, value, 1);
    if (named_one_of(s, home.owner, stacks, 2)) return named_one_of(s, decl, ends, 1);
    if (named_one_of(s, home.owner, queue, 1)) return named_one_of(s, decl, ends + 1, 2);
    static const Str owners[] = {str_lit("basic_string"), str_lit("vector"), str_lit("array"), str_lit("deque"), str_lit("list"), str_lit("forward_list"), str_lit("map"), str_lit("set"),
                                 str_lit("multimap"), str_lit("multiset"), str_lit("unordered_map"), str_lit("unordered_set"), str_lit("unordered_multimap"), str_lit("unordered_multiset")};
    if (!named_one_of(s, home.owner, owners, sizeof(owners) / sizeof(owners[0]))) return false;
    static const Str members[] = {str_lit("c_str"), str_lit("data"), str_lit("begin"), str_lit("end"), str_lit("cbegin"), str_lit("cend"), str_lit("rbegin"), str_lit("rend"), str_lit("crbegin"),
                                  str_lit("crend"), str_lit("find"), str_lit("lower_bound"), str_lit("upper_bound"), str_lit("front"), str_lit("back"), str_lit("at")};
    if (named_one_of(s, decl, members, sizeof(members) / sizeof(members[0]))) return true;
    if (p->decls.data[decl].name == kNameOperatorSubscript) return true;
    // ("operator std::string_view()" of a string, which is the only conversion it has.)
    static const Str strings[] = {str_lit("basic_string")};
    return p->decls.data[decl].name == kNameConversion && named_one_of(s, home.owner, strings, 1);
}

// Whether the function `decl`, called on the object at `object`, gives what lives no longer than a temporary there.
bool bound_to_temporary(BugWalk* w, u32 decl, u32 object, bool arrow, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (decl == 0 || decl >= p->decls.count || object == 0) return false;
    if (p->scopes.data[p->decls.data[decl].scope].kind != ScopeKind::Class || is_static_member(s, decl)) return false;
    if (!expr_says_lifetimebound(s, decl)) {
        // (Not of an object of a class of the program's own that is derived from the library's: that is no owner to clang.)
        const Type of = value_type(w, object);
        if (!gives_inside_of_std(s, decl) || (!arrow && of.kind == TypeKind::Record && !expr_owner_class(s, of.a))) return false;
    }
    return arrow ? points_into_temporary(w, object, false, depth + 1) : temporary_object(w, object, depth + 1);
}

// The same of the arguments from `first` (only that one for `alone`), given to the function or constructor `decl`.
bool parameters_dangle(BugWalk* w, u32 decl, u32 inst, u32 first, u32 alone, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const QualType made = decl_type(s, decl, inst);
    if (made == 0 || is_unresolved(s, made)) return false;
    const Type function = canonical_type(s, made);
    if (function.kind != TypeKind::Function) return false;
    u32 at = 0;
    for (u32 arg = first; arg != 0 && at < function.c; arg = arg == alone ? 0 : p->nodes.data[arg].next, ++at) {
        const QualType param = s->type_lists.data[function.b + at];
        if (param == 0 || is_unresolved(s, param)) continue;
        if (!expr_param_says_lifetimebound(s, decl, at)) {
            if (at == 0 && pointer_class_keeps(w, decl, param, arg)) return true;
            continue;
        }
        const Type type = canonical_type(s, param);
        if (type.kind == TypeKind::Pointer) {
            if (value_dangles(w, arg, param, false)) return true;
        } else if (type.kind == TypeKind::LValueRef || type.kind == TypeKind::RValueRef) {
            const Expr given = body_expr(w->t, arg);
            if (given.type == 0 || is_unresolved(s, given.type) || is_unresolved(s, type.a)) continue;
            const TypeKind from = canonical_type(s, given.type).kind;
            // (A value, or an object made of one of another type, is a temporary that the parameter is bound to.)
            if (given.category == kPrvalue || (canonical_type(s, type.a).kind == TypeKind::Record && from != TypeKind::Record)) return true;
            if (temporary_object(w, arg, depth + 1) || points_into_temporary(w, arg, true, depth + 1)) return true;
        }
    }
    return false;
}

// Whether an argument of the call at `node` is a temporary, or in one, and its parameter says the result lives no
// longer than it does.
bool argument_dangles(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const u32 callee = p->nodes.data[node].first;
    u32 decl = 0;
    u32 inst = 0;
    if (callee == 0 || p->nodes.data[callee].next == 0 || !body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count) return false;
    // ("object(1)" calls a member, whose parameters are the arguments all the same.)
    return parameters_dangle(w, decl, inst, p->nodes.data[callee].next, 0, depth);
}

static bool operator_argument_dangles(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    u32 decl = 0;
    u32 inst = 0;
    if (n.first == 0 || n.last == 0 || n.first == n.last || !body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count || body_operator_reversed(w->t, node)) return false;
    // (A member's left side is its object, which its own attribute speaks of.)
    const bool member = p->scopes.data[p->decls.data[decl].scope].kind == ScopeKind::Class && !is_static_member(s, decl);
    return parameters_dangle(w, decl, inst, member ? n.last : n.first, member ? n.last : 0, depth);
}

// Whether the pointer (or, for `reference`, the reference's referee) that `node` gives is in such a temporary: an array
// member of one, or what a function gives of one that says its result lives no longer than its object.
bool points_into_temporary(BugWalk* w, u32 node, bool reference, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0 || depth > 32) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Conditional) {
        const u32 then = p->nodes.data[n.first].next;
        return then != 0 && (points_into_temporary(w, then, reference, depth + 1) || points_into_temporary(w, n.last, reference, depth + 1));
    }
    if (n.kind == NodeKind::Comma) return points_into_temporary(w, n.last, reference, depth + 1);
    const Expr e = body_expr(w->t, node);
    if (e.type == 0 || is_unresolved(s, e.type)) return false;
    if (reference && n.kind == NodeKind::Member && member_of_result(w, node, depth)) return true;
    if (reference && n.kind == NodeKind::Construct && depth < 8 && canonical_type(s, e.type).kind == TypeKind::Record) return object_dangles(w, node, e.type);
    const Type type = canonical_type(s, e.type);
    // (A reference to a pointer that is returned by value keeps that pointer, which is no better for it.)
    if (reference && e.category == kPrvalue && !(n.kind == NodeKind::Call && type.kind == TypeKind::Record)) return type.kind == TypeKind::Pointer && points_into_temporary(w, node, false, depth + 1);
    if (n.kind == NodeKind::NamedCast || n.kind == NodeKind::CStyleCast) {
        // (A temporary that a reference is bound to through a cast lives as long as the reference.)
        if (reference) return points_into_temporary(w, n.last, true, depth + 1);
        if (type.kind != TypeKind::Pointer) return false;
        const Type from = value_type(w, n.last);
        if (from.kind == TypeKind::Record) {
            u32 inst = 0;
            const u32 conversion = class_conversion_to(s, body_expr(w->t, n.last).type, e.type, &inst, true);
            return bound_to_temporary(w, conversion, n.last, false, depth);
        }
        if (from.kind == TypeKind::Pointer || from.kind == TypeKind::Array) return points_into_temporary(w, n.last, false, depth + 1);
        // ("(T*)(intptr_t)p" is the same address still.)
        const u32 inner = unparenthesized(p, n.last);
        const NodeKind through = p->nodes.data[inner].kind;
        if (through != NodeKind::NamedCast && through != NodeKind::CStyleCast) return false;
        const u32 address = p->nodes.data[inner].last;
        return value_type(w, address).kind == TypeKind::Pointer && points_into_temporary(w, address, false, depth + 1);
    }
    if (n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Amp)) {
        const u32 of = unparenthesized(p, n.first);
        if (p->nodes.data[of].kind == NodeKind::Unary && tok_is(s, p->nodes.data[of].tok, Tok::Star) && value_type(w, p->nodes.data[of].first).kind == TypeKind::Pointer) {
            return points_into_temporary(w, p->nodes.data[of].first, false, depth + 1);
        }
        if (reference) return false;
        const Node& element = p->nodes.data[of];
        if (element.kind == NodeKind::Subscript) {
            const TypeKind base = value_type(w, element.first).kind;
            if (base == TypeKind::Pointer) return points_into_temporary(w, element.first, false, depth + 1);
            if (base != TypeKind::Record) return false;
        } else if (element.kind == NodeKind::Member) {
            return member_of_result(w, of, depth + 1);
        } else if (element.kind != NodeKind::Call) {
            return false;
        }
        return points_into_temporary(w, of, true, depth + 1);
    }
    if (reference && n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Star) && value_type(w, n.first).kind == TypeKind::Pointer) return points_into_temporary(w, n.first, false, depth + 1);
    if (n.kind == NodeKind::Subscript) {
        const Type base = value_type(w, n.first);
        // (A reference to an element of a temporary's array keeps the temporary; one reached through a pointer does not.)
        const Node& array = p->nodes.data[unparenthesized(p, n.first)];
        const bool through = array.kind == NodeKind::Member && tok_is(s, array.tok - 1, Tok::Arrow);
        if (base.kind == TypeKind::Array && reference) return through && points_into_temporary(w, array.first, false, depth + 1);
        if (base.kind == TypeKind::Array && type.kind == TypeKind::Array) return points_into_temporary(w, n.first, false, depth + 1);
    }
    if (!reference) {
        if (n.kind == NodeKind::Member && type.kind == TypeKind::Array) {
            return tok_is(s, n.tok - 1, Tok::Arrow) ? points_into_temporary(w, n.first, false, depth + 1) : temporary_object(w, node, depth + 1);
        }
        if (n.kind == NodeKind::Binary && (tok_is(s, n.tok, Tok::Plus) || tok_is(s, n.tok, Tok::Minus))) {
            const Type left = value_type(w, n.first);
            const bool first = left.kind == TypeKind::Pointer || left.kind == TypeKind::Array;
            return (first || tok_is(s, n.tok, Tok::Plus)) && points_into_temporary(w, first ? n.first : n.last, false, depth + 1);
        }
        if (type.kind != TypeKind::Pointer) return false;
        // (A pointer that a function gives by reference is copied out of it: "array()[0]" keeps nothing of the array.)
        if (e.category != kPrvalue && (n.kind == NodeKind::Call || n.kind == NodeKind::Unary || n.kind == NodeKind::Subscript || n.kind == NodeKind::Binary)) return false;
    }
    if (reference) {
        const u32 moved = std_move_argument(w, node);
        // (A value of a type that is no class too, "std::move(int{})": the parameter is bound to a temporary made of it.)
        if (moved != 0) return body_expr(w->t, moved).category == kPrvalue || temporary_object(w, moved, depth + 1);
    }
    // ("o << 1" and "a * b": what stands beside an operator that is a function goes into its parameters.)
    if ((n.kind == NodeKind::Binary || n.kind == NodeKind::Assign) && (reference || e.category != kPrvalue || type.kind == TypeKind::Pointer) && operator_argument_dangles(w, node, depth)) return true;
    u32 object = 0;
    bool arrow = false;
    // (What a function gives by value is not of its arguments, unless it is a pointer.)
    if (n.kind == NodeKind::Call && (reference || e.category != kPrvalue || type.kind == TypeKind::Pointer) && argument_dangles(w, node, depth)) return true;
    if (n.kind == NodeKind::Call && n.first != 0) {
        const Node& callee = p->nodes.data[n.first];
        if (callee.kind == NodeKind::Member) {
            object = callee.first;
            arrow = tok_is(s, callee.tok - 1, Tok::Arrow);
        } else {
            // "object(1)": only where operator() is what is called, so that a function's name is not typed as a value.
            u32 called = 0;
            u32 in = 0;
            if (body_callee(w->t, node, &called, &in) && called != 0 && called < p->decls.count && p->decls.data[called].name == kNameOperatorCall) object = n.first;
        }
    } else if (n.kind == NodeKind::Unary || n.kind == NodeKind::Subscript || n.kind == NodeKind::Binary) {
        object = n.first;
    }
    u32 decl = 0;
    u32 inst = 0;
    if (object == 0 || !body_callee(w->t, node, &decl, &inst)) return false;
    return bound_to_temporary(w, decl, object, arrow, depth);
}

// Whether a pointer or reference of type `to` given `value` is left pointing into a temporary.
bool value_dangles(BugWalk* w, u32 value, QualType to, bool reference) {
    Sema* s = w->s;
    const Expr given = body_expr(w->t, value);
    if (reference && to != 0 && !is_unresolved(s, to) && given.type != 0 && !is_unresolved(s, given.type)) {
        // ("const FName& name = *make_string();": the reference keeps an object made from the value, which may keep nothing of it.)
        Type object = canonical_type(s, to);
        if (object.kind == TypeKind::LValueRef || object.kind == TypeKind::RValueRef) {
            to = object.a;
            object = canonical_type(s, to);
        }
        const Type from = canonical_type(s, given.type);
        bool derived = false;
        Why why = Why::None;
        const bool bound = object.kind != TypeKind::Record || (from.kind == TypeKind::Record && ((from.a == object.a && from.d == object.d) ||
                                                                (is_base_of(s, Entity{object.a, object.d}, Entity{from.a, from.d}, &derived, &why, 0) && derived)));
        if (!bound) return object_dangles(w, value, to);
    }
    if (points_into_temporary(w, value, reference, 0)) return true;
    // ("const char* p = object;" through a conversion function.)
    if (reference || to == 0 || is_unresolved(s, to) || given.type == 0 || is_unresolved(s, given.type) || canonical_type(s, given.type).kind != TypeKind::Record) return false;
    u32 inst = 0;
    return bound_to_temporary(w, class_conversion_to(s, given.type, to, &inst, false), value, false, 0);
}

// "[p = make().get()]" in a closure that is kept: what made it is gone at the end of the statement. One that is called or
// passed on there is not looked at, for the temporary lives as long.
void check_closure_captures(BugWalk* w, u32 value, QualType to, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnDangling) || depth > 8) return;
    value = unparenthesized(p, value);
    if (value != 0 && (p->nodes.data[value].kind == NodeKind::ParenInit || p->nodes.data[value].kind == NodeKind::InitList) && p->nodes.data[value].first == p->nodes.data[value].last) {
        value = unparenthesized(p, p->nodes.data[value].first);
    }
    if (value == 0 || p->nodes.data[value].kind != NodeKind::Lambda || !tok_is(s, p->nodes.data[value].tok, Tok::LSquare)) return;
    // ("Fn f = [p = ...] {...};": another class is made from the closure, whose constructor may only call it.)
    if (to != 0 && !is_unresolved(s, to)) {
        const Expr made = body_expr(w->t, value);
        if (made.type == 0 || is_unresolved(s, made.type) || (canonical(s, to) & ~kQualMask) != (canonical(s, made.type) & ~kQualMask)) return;
    }
    u32 nesting = 0;
    for (u32 tok = p->nodes.data[value].tok; tok < p->toks.count && tok < p->nodes.data[value].tok + 256; ++tok) {
        if (tok_is(s, tok, Tok::LSquare)) ++nesting;
        else if (tok_is(s, tok, Tok::RSquare) && --nesting == 0) return;
        const u32 ref = nesting == 1 && p->toks.data[tok].kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (ref == 0 || ref >= p->decls.count || p->decls.data[ref].tok != tok || p->decls.data[ref].kind != DeclKind::Var || p->decls.data[ref].init == 0) continue;
        u32 init = p->decls.data[ref].init;
        const Node& written = p->nodes.data[init];
        if ((written.kind == NodeKind::ParenInit || written.kind == NodeKind::InitList) && written.first != 0 && written.first == written.last) init = written.first;
        check_closure_captures(w, init, 0, depth + 1);
        const Expr given = body_expr(w->t, init);
        if (given.type != 0 && !is_unresolved(s, given.type) && canonical_type(s, given.type).kind == TypeKind::Pointer && !tok_is(s, tok - 1, Tok::Amp)) check_dangling_as(w, init, given.type, false);
    }
}

// Whether an object of the class `to` made of `value` keeps what a temporary held: a constructor or a function marked
// its parameter, or the object it is called on, as one that the result lives no longer than.
bool object_dangles(BugWalk* w, u32 value, QualType to) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (value == 0) return false;
    const QualType self = canonical(s, to) & ~kQualMask;
    const Node& n = p->nodes.data[value];
    if (n.kind == NodeKind::ParenInit || n.kind == NodeKind::InitList) {
        if (n.first == 0) return false;
        // ("V x(f(temporary));": the object is the argument's own.)
        if (n.first == n.last) {
            const u32 only = unparenthesized(p, n.first);
            const Expr made = only != 0 ? body_expr(w->t, only) : Expr{};
            if (made.type != 0 && !is_unresolved(s, made.type) && made.category == kPrvalue && (canonical(s, made.type) & ~kQualMask) == self) return object_dangles(w, only, to);
        }
        const OverloadResult how = constructor_for(w->t, self, value, true, 0);
        if (how.kind == Overload::Chosen) return parameters_dangle(w, how.decl, how.inst, n.first, 0, 0);
        return false;
    }
    const u32 node = unparenthesized(p, value);
    if (node == 0) return false;
    const Node& written = p->nodes.data[node];
    if (written.kind == NodeKind::Conditional) {
        const u32 then = p->nodes.data[written.first].next;
        return then != 0 && (object_dangles(w, then, to) || object_dangles(w, written.last, to));
    }
    if (written.kind == NodeKind::Comma) return object_dangles(w, written.last, to);
    const Expr given = body_expr(w->t, node);
    if (given.type == 0 || is_unresolved(s, given.type)) return false;
    const bool same = (canonical(s, given.type) & ~kQualMask) == self;
    // (A cast to the class being made is that object. One to another class makes an object that may keep nothing.)
    if (same && (written.kind == NodeKind::CStyleCast || written.kind == NodeKind::NamedCast)) return object_dangles(w, written.last, to);
    if (written.kind == NodeKind::Call && same) return given.category == kPrvalue && points_into_temporary(w, node, true, 0);
    // ("T(a, b)" is made as "T x(a, b)" is.)
    if (written.kind == NodeKind::Construct && same) {
        const u32 first = written.first != 0 ? p->nodes.data[written.first].next : 0;
        if (first == 0) return false;
        if (p->nodes.data[first].kind == NodeKind::InitList && p->nodes.data[first].next == 0) return object_dangles(w, first, to);
        if (p->nodes.data[first].next == 0) {
            const Expr made = body_expr(w->t, first);
            if (made.type != 0 && !is_unresolved(s, made.type) && made.category == kPrvalue) {
                // ("std::string_view(make_string())": the argument's conversion function makes the object.)
                if ((canonical(s, made.type) & ~kQualMask) == self || canonical_type(s, made.type).kind == TypeKind::Record) return object_dangles(w, first, to);
            }
        }
        const OverloadResult how = constructor_for(w->t, self, node, false, 0);
        return how.kind == Overload::Chosen && parameters_dangle(w, how.decl, how.inst, first, 0, 0);
    }
    if (same) return false;
    const OverloadResult how = constructor_for(w->t, self, value, false, 0);
    if (how.kind == Overload::Chosen && parameters_dangle(w, how.decl, how.inst, node, node, 0)) return true;
    // ("std::string_view v = make_string();", through a conversion function, whose result the class's own constructor takes.)
    if (canonical_type(s, given.type).kind != TypeKind::Record) return false;
    u32 inst = 0;
    return bound_to_temporary(w, class_conversion_to(s, given.type, to, &inst, false), node, false, 0);
}

// A pointer, or for `reference` a reference, given `value`; `to` is its type, where that is known.
void check_dangling_as(BugWalk* w, u32 value, QualType to, bool reference) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnDangling) || value == 0) return;
    const Node& written = p->nodes.data[value];
    if (written.kind == NodeKind::ParenInit || written.kind == NodeKind::InitList) {
        const Type object = to != 0 && !is_unresolved(s, to) ? canonical_type(s, to) : Type{};
        if (written.kind == NodeKind::InitList && object.kind == TypeKind::Array && !is_unresolved(s, object.a) && canonical_type(s, object.a).kind == TypeKind::Pointer) {
            for (u32 item = written.first; item != 0; item = p->nodes.data[item].next) check_dangling_as(w, item, object.a, false);
            return;
        }
        if (written.first == 0 || written.first != written.last) return;
        value = written.first;
    }
    if (value_dangles(w, value, to, reference)) sema_report(s, p->nodes.data[value].tok, DiagSeverity::Warning, DiagCode::DanglingTemporary);
}

void check_dangling(BugWalk* w, u32 value, QualType to) {
    Sema* s = w->s;
    const Type type = to != 0 && !is_unresolved(s, to) ? canonical_type(s, to) : Type{};
    if (type.kind == TypeKind::Pointer || type.kind == TypeKind::Array) check_dangling_as(w, value, to, false);
    else if (type.kind == TypeKind::LValueRef || type.kind == TypeKind::RValueRef) check_dangling_as(w, value, to, true);
    else if (type.kind == TypeKind::Record && value != 0 && (s->options.warnings.words[0] & kWarnDangling) && !check_aggregate_members(w, value, to, false, 0) && object_dangles(w, value, to)) {
        sema_report(s, s->p->nodes.data[value].tok, DiagSeverity::Warning, DiagCode::DanglingTemporary);
    }
}

// The same of a local, whose type "auto" and "decltype(auto)" may leave to the value.
void check_dangling_local(BugWalk* w, u32 decl, u32 value) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Decl& v = p->decls.data[decl];
    const QualType to = decl_type(s, decl, 0);
    // (A variable that is the closure itself, not an object made from it.)
    if (v.tok >= 3 && (kw_at(s, v.tok - 1) == Kw::auto_ || tok_is(s, v.tok - 1, Tok::Amp) || tok_is(s, v.tok - 1, Tok::AmpAmp))) check_closure_captures(w, value, 0, 0);
    if (!(s->options.warnings.words[0] & kWarnDangling) || (to != 0 && !is_unresolved(s, to))) return check_dangling(w, value, to);
    if (v.tok < 3 || p->nodes.data[value].kind == NodeKind::ParenInit || p->nodes.data[value].kind == NodeKind::InitList) return;
    const Expr given = body_expr(w->t, value);
    if (given.type == 0 || is_unresolved(s, given.type)) return;
    const bool pointer = canonical_type(s, given.type).kind == TypeKind::Pointer;
    // ("auto view = make(temporary);")
    if (kw_at(s, v.tok - 1) == Kw::auto_ && canonical_type(s, given.type).kind == TypeKind::Record) return check_dangling(w, value, given.type);
    if (tok_is(s, v.tok - 1, Tok::Amp) || tok_is(s, v.tok - 1, Tok::AmpAmp)) return check_dangling_as(w, value, 0, true);
    if (tok_is(s, v.tok - 1, Tok::RParen) && kw_at(s, v.tok - 4) == Kw::decltype_) {
        if (given.category != kPrvalue) return check_dangling_as(w, value, 0, true);
    } else if (kw_at(s, v.tok - 1) != Kw::auto_ && !tok_is(s, v.tok - 1, Tok::Star)) {
        return;
    }
    if (pointer) check_dangling_as(w, value, given.type, false);
}

// "value" put into a bit-field of `width` bits declared of type `field`.
void check_bitfield_value(BugWalk* w, u64 width, QualType field, u32 value, u32 at) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & (kWarnBitfieldConstant | kWarnSingleBitfieldConstant | kWarnBitfieldEnum)) || width == 0 || width >= 64 || field == 0 || is_unresolved(s, field)) return;
    const u32 node = unparenthesized(p, value);
    if (node == 0) return;
    const Type to = canonical_type(s, field);
    bool to_signed = false;
    if (to.kind == TypeKind::Builtin && builtin_is_integer(to.builtin) && to.builtin != Builtin::Bool) {
        to_signed = builtin_is_signed(to.builtin);
    } else if (to.kind == TypeKind::Enum) {
        const QualType under = decl_type(s, to.a, 0);
        if (under == 0 || is_unresolved(s, under)) return;
        to_signed = !expr_is_scoped_enum(s, to) && builtin_is_signed(canonical_type(s, under).builtin);
    } else {
        return;
    }
    const Expr given = body_expr(w->t, node);
    if (given.type == 0 || is_unresolved(s, given.type)) return;
    const Type from = canonical_type(s, given.type);
    Type number = from;
    if (from.kind == TypeKind::Enum) {
        const QualType under = decl_type(s, from.a, 0);
        if (under == 0 || is_unresolved(s, under)) return;
        number = canonical_type(s, under);
    }
    if (number.kind != TypeKind::Builtin || !builtin_is_integer(number.builtin)) return;
    Value v = {};
    Why why = Why::None;
    if (eval_node(s, node, w->t->env, &v, &why)) {
        const u64 bytes = bytes_of(s, given.type);
        if (v.object != 0 || bytes == 0 || bytes > 8) return;
        // (C: "bit = true" of a signed bit-field of one bit: clang says nothing of <stdbool.h>'s "true". Any macro that
        // is 1 is taken for it.)
        if (p->lang_c && width == 1 && v.bits == 1 && p->nodes.data[node].kind == NodeKind::Number && !written_here(p, p->nodes.data[node].tok)) return;
        const bool from_signed = builtin_is_signed(number.builtin);
        u64 bits = number.builtin == Builtin::Bool ? 1 : bytes * 8;
        const u64 raw = bits < 64 ? v.bits & ((u64{1} << bits) - 1) : v.bits;
        const u64 whole = from_signed && bits < 64 && (raw >> (bits - 1)) ? raw | ~((u64{1} << bits) - 1) : raw;
        const bool negative = from_signed && static_cast<i64>(whole) < 0;
        const Node& written = p->nodes.data[node];
        // ("-1" and "~0" take only the bits that their value needs.)
        if ((!from_signed || negative) && written.kind == NodeKind::Unary && (tok_is(s, written.tok, Tok::Minus) || tok_is(s, written.tok, Tok::Tilde))) {
            const i64 as_signed = static_cast<i64>(bits < 64 && (raw >> (bits - 1)) ? raw | ~((u64{1} << bits) - 1) : raw);
            u32 needed = 1;
            while (needed < 64 && (as_signed < -(i64{1} << (needed - 1)) || as_signed >= (i64{1} << (needed - 1)))) ++needed;
            bits = needed;
        }
        if (bits <= width) return;
        u64 kept = whole & ((u64{1} << width) - 1);
        if (to_signed && (kept >> (width - 1))) kept |= ~((u64{1} << width) - 1);
        if (kept == whole && negative == (to_signed && static_cast<i64>(kept) < 0)) return;
        sema_report(s, at, DiagSeverity::Warning, width == 1 && whole == 1 ? DiagCode::BitfieldTruncatedSingle : DiagCode::BitfieldTruncated);
        return;
    }
    if (from.kind != TypeKind::Enum || !(s->options.warnings.words[0] & kWarnBitfieldEnum)) return;
    // Not a constant: whether every enumerator fits.
    u32 positive = 0;
    u32 negative = 0;  // bits of the lowest one, with its sign
    for (u32 child = p->decls.data[from.a].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Enumerator) continue;
        Value one = {};
        if (!decl_value_any(s, child, 0, &one, &why)) return;
        const bool below = builtin_is_signed(number.builtin) && static_cast<i64>(one.width == 32 ? static_cast<u64>(static_cast<i64>(static_cast<i32>(one.bits))) : one.bits) < 0;
        u64 size = one.width == 32 ? one.bits & 0xffffffffu : one.bits;
        if (below) size = ~(one.width == 32 ? static_cast<u64>(static_cast<i64>(static_cast<i32>(one.bits))) : one.bits);
        u32 used = 0;
        while (used < 64 && (size >> used) != 0) ++used;
        if (below) negative = max_of(negative, used + 1);
        else positive = max_of(positive, used);
    }
    if (positive == 0 && negative == 0) positive = 1;
    const bool signed_enum = negative != 0;
    if (signed_enum && !to_signed) sema_report(s, at, DiagSeverity::Warning, DiagCode::BitfieldEnumUnsigned);
    else if (to_signed && !signed_enum && positive == width) sema_report(s, at, DiagSeverity::Warning, DiagCode::BitfieldEnumSigned);
    if ((signed_enum ? max_of(positive + 1, negative) : positive) > width) sema_report(s, at, DiagSeverity::Warning, DiagCode::BitfieldEnumNarrow);
}

// The same for the initializer a bit-field's declaration or a constructor gives it.
void check_bitfield_member(BugWalk* w, u32 field, u32 init) {
    if (w->s->p->decls.data[field].name == 0) return;  // (an unnamed one has no value: that it is given one is an error)
    Sema* s = w->s;
    const DeclSyntax* syntax = syntax_or_null(s, field);
    if (!(s->options.warnings.words[0] & (kWarnBitfieldConstant | kWarnSingleBitfieldConstant | kWarnBitfieldEnum)) || init == 0 || syntax == nullptr || syntax->extra == 0) return;
    const Node& n = s->p->nodes.data[init];
    if (n.kind == NodeKind::ParenInit || n.kind == NodeKind::InitList) {
        if (n.first == 0 || n.first != n.last) return;
        init = n.first;
    }
    Value width = {};
    Why why = Why::None;
    if (!eval_number_node(s, syntax->extra, Env{0, field}, &width, &why)) return;
    check_bitfield_value(w, width.bits, decl_type(s, field, 0), init, s->p->nodes.data[init].tok);
}

// What one side of "x = x" names: the variable or member of "x", or the member of "this->x"; 0 for anything else.
static u32 assigned_side(BugWalk* w, u32 node) {
    const Parser* p = w->s->p;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Name) return written_here(p, n.tok) ? n.ref : 0;
    if (n.kind != NodeKind::Member || n.first == 0 || p->nodes.data[n.first].kind != NodeKind::This || !written_here(p, n.tok)) return 0;
    u32 field = 0;
    u32 inst = 0;
    return body_member(w->t, node, &field, &inst) && p->decls.data[field].kind == DeclKind::Field ? field : 0;
}

// "x = x" of a variable of a number's, enumeration's or pointer's type.
void check_self_assignment(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & (kWarnSelfAssign | kWarnSelfAssignField)) || !tok_is(s, n.tok, Tok::Equal) || !written_here(p, n.tok)) return;
    // (Nothing is said of a side a macro writes.)
    const u32 named = assigned_side(w, n.first);
    if (named == 0 || named != assigned_side(w, n.last)) return;
    const DeclKind kind = p->decls.data[named].kind;
    if (kind != DeclKind::Var && kind != DeclKind::Param && kind != DeclKind::Field) return;
    const QualType type = decl_type(s, named, 0);
    if (type == 0 || is_unresolved(s, type) || (canonical(s, type) & kQualVolatile)) return;
    const Type declared = canonical_type(s, type);
    if ((declared.kind == TypeKind::LValueRef || declared.kind == TypeKind::RValueRef) && (canonical(s, declared.a) & kQualVolatile)) return;
    const Type c = value_type(w, n.first);
    if (c.kind == TypeKind::Builtin || c.kind == TypeKind::Enum || c.kind == TypeKind::Pointer) {
        if (s->options.warnings.words[0] & (kind == DeclKind::Field ? kWarnSelfAssignField : kWarnSelfAssign)) sema_report(s, n.tok, DiagSeverity::Warning, kind == DeclKind::Field ? DiagCode::SelfAssignField : DiagCode::SelfAssign);
    }
}

// A ";" alone on the line of the ")" before it: "if (x) ;". Not after a macro that expands to nothing, which only the
// text between the two shows.
void check_empty_body(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Null || !(s->options.warnings.words[0] & kWarnEmptyBody)) return;
    const u32 tok = p->nodes.data[node].tok;
    if (tok == 0 || !tok_is(s, tok, Tok::Semi) || !written_here(p, tok) || !written_here(p, tok - 1)) return;
    const PpToken& before = p->toks.data[tok - 1];
    const u32 end = before.loc + before.length;
    const u32 at = p->toks.data[tok].loc;
    if (at < end || at - end > 256) return;
    PpToken gap = before;
    gap.loc = end;
    gap.length = at - end;
    const u64 mark = s->scratch.pos;
    const Str text = pp_spelling(p->pp, &s->scratch, gap);
    bool blank = true;
    bool comment = false;
    for (u64 i = 0; i < text.len && blank; ++i) {
        const char c = text.data[i];
        if (comment) {
            if (c == '*' && i + 1 < text.len && text.data[i + 1] == '/') {
                comment = false;
                ++i;
            }
        } else if (c == '/' && i + 1 < text.len && text.data[i + 1] == '*') {
            comment = true;
            ++i;
        } else {
            blank = c == ' ' || c == '\t';
        }
    }
    s->scratch.pos = mark;
    if (blank) sema_report(s, tok, DiagSeverity::Warning, DiagCode::EmptyBody);
}

// The same of a loop among the statements of `block`, where what follows looks like what was meant for its body: a
// "{", or a statement set further in than the loop.
void check_empty_loops(BugWalk* w, const Node& block) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnEmptyBody)) return;
    for (u32 child = block.first; child != 0; child = p->nodes.data[child].next) {
        const Node& n = p->nodes.data[child];
        // (A range-for's empty body is told as an "if"'s is, however what follows is indented.)
        if (n.kind == NodeKind::RangeFor && n.last != 0 && p->nodes.data[n.last].kind == NodeKind::Null && written_here(p, n.tok)) check_empty_body(w, n.last);
        if ((n.kind == NodeKind::While || n.kind == NodeKind::For) && n.last != 0 && p->nodes.data[n.last].kind == NodeKind::Null) {
            const u32 after = p->nodes.data[n.last].tok + 1;
            u32 loop = 0, next = 0;
            // (What a macro writes is left alone: its column is the definition's, not the one it is used at.)
            if (after < p->toks.count && !tok_is(s, after, Tok::RBrace) && written_here(p, after) && written_here(p, n.tok) &&
                (tok_is(s, after, Tok::LBrace) || (pp_column(p->pp, p->toks.data[n.tok].loc, &loop) && pp_column(p->pp, p->toks.data[after].loc, &next) && next > loop))) {
                check_empty_body(w, n.last);
            }
        }
        if (child == block.last) break;
    }
}

// Whether anything in the statement at `node` can be jumped to from outside it: a label at any depth, or a "case" or
// "default" that is not of a "switch" inside it.
bool jumped_into(BugWalk* w, u32 node, bool in_switch, u32 depth) {
    const Parser* p = w->s->p;
    if (node == 0 || depth > 200) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Label || (!in_switch && (n.kind == NodeKind::Case || n.kind == NodeKind::Default))) return true;
    if (n.kind == NodeKind::Lambda || n.kind == NodeKind::Type) return false;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (jumped_into(w, child, in_switch || n.kind == NodeKind::Switch, depth + 1)) return true;
        if (child == n.last) break;
    }
    return false;
}

// Whether the statement at `node` certainly does not go on to what follows it: it jumps, or every way through it does.
bool leaves(BugWalk* w, u32 node, u32 depth) {
    const Parser* p = w->s->p;
    if (node == 0 || depth > 200) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Return: case NodeKind::Break: case NodeKind::Continue: case NodeKind::Goto: case NodeKind::Throw: return true;
        case NodeKind::Case: case NodeKind::Default: case NodeKind::Label: return leaves(w, n.last, depth + 1);
        case NodeKind::Compound: {
            bool left = false;
            for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
                // (A label may be jumped to.)
                if (left && jumped_into(w, child, false, depth + 1)) left = false;
                left = left || leaves(w, child, depth + 1);
            }
            return left;
        }
        case NodeKind::If: {
            if (n.op != 0 || !(n.reserved & 2)) return false;
            u32 condition = n.first;
            if (n.reserved & 1) condition = p->nodes.data[condition].next;
            return leaves(w, p->nodes.data[condition].next, depth + 1) && leaves(w, n.last, depth + 1);
        }
        default: return false;
    }
}

// Whether the token is in the file compiled, and not in one it includes. (Where that file is not known, all are.)
// The first statement of a block that follows one that leaves it: -Wunreachable-code. clang says nothing of what a macro writes,
// nor of anything outside the file compiled: the .cpp files a unity file includes get none.
void check_unreachable(BugWalk* w, const Node& block) {
    Sema* s = w->s;
    const Parser* p = s->p;
    bool left = false;
    for (u32 child = block.first; child != 0; child = p->nodes.data[child].next) {
        const Node& n = p->nodes.data[child];
        if (left && jumped_into(w, child, false, 0)) left = false;
        if (left && n.kind != NodeKind::Null && n.kind != NodeKind::Compound) {
            u32 first = n.tok;
            for (u32 at = child, steps = 0; at != 0 && steps < 64; at = p->nodes.data[at].first, ++steps) {
                if (p->nodes.data[at].tok != 0 && p->nodes.data[at].tok < first) first = p->nodes.data[at].tok;
            }
            bool silent = !written_here(p, first);
            // (A declaration that runs nothing, and the words that say this is not reached.)
            if (n.kind == NodeKind::DeclStmt) {
                bool variable = false;
                for (u32 x = n.ref; x < n.extra && x < p->decls.count; ++x) variable = variable || (p->decls.data[x].kind == DeclKind::Var && !has_specifier(s, x, Kw::static_) && !has_specifier(s, x, Kw::typedef_));
                silent = silent || !variable;
            }
            if (n.kind == NodeKind::Call && p->toks.data[first].kind == Tok::Identifier) {
                const Str name = ident_text(s, p->toks.data[first].ident);
                silent = silent || str_eq(name, str_lit("__builtin_unreachable")) || str_eq(name, str_lit("__assume"));
            }
            const bool jump = n.kind == NodeKind::Return || n.kind == NodeKind::Break;
            if (!silent && (s->options.warnings.words[0] & (jump ? kWarnUnreachableJump : kWarnUnreachableCode)) && in_main_file(s, first)) sema_report(s, first, DiagSeverity::Warning, jump ? DiagCode::UnreachableJump : DiagCode::UnreachableCode);
            return;
        }
        left = left || leaves(w, child, 0);
    }
}

// The operator of `node` if it is a binary one that stands without parentheses of its own, and as written; Tok::Eof if not.
Tok bare_operator(BugWalk* w, u32 node) {
    const Parser* p = w->s->p;
    const Node& n = p->nodes.data[node];
    return n.kind == NodeKind::Binary && written_here(p, n.tok) ? static_cast<Tok>(n.op) : Tok::Eof;
}

bool is_relational(Tok op) { return op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual || op == Tok::GreaterEqual; }

bool is_integer(const Type& type) { return (type.kind == TypeKind::Builtin && builtin_is_integer(type.builtin)) || (type.kind == TypeKind::Enum); }

// The operand of "sizeof x" or "sizeof(x)" at `node`; 0 if it is none, or of a type.
u32 sizeof_of(BugWalk* w, u32 node) {
    const Parser* p = w->s->p;
    const Node& n = p->nodes.data[unparenthesized(p, node)];
    if (n.kind != NodeKind::Sizeof || n.first == 0 || p->nodes.data[n.first].kind == NodeKind::Type) return 0;
    return unparenthesized(p, n.first);
}

bool is_comparison(Tok op) { return is_relational(op) || op == Tok::EqualEqual || op == Tok::ExclaimEqual || op == Tok::Spaceship; }

// Whether what stands under a "!" is a truth value already, which clang takes to be negated on purpose: "!!x == y".
bool is_truth_value(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    const Node& n = p->nodes.data[node];
    const Type type = value_type(w, node);
    if (type.kind == TypeKind::Builtin && type.builtin == Builtin::Bool) return true;
    if (depth > 20) return false;
    if (n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Plus)) return is_truth_value(w, n.first, depth + 1);
    // (C: these are "int".)
    if (p->lang_c && ((n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Exclaim)) || (n.kind == NodeKind::Binary && (is_comparison(static_cast<Tok>(n.op)) || static_cast<Tok>(n.op) == Tok::AmpAmp || static_cast<Tok>(n.op) == Tok::PipePipe)))) return true;
    if (n.kind == NodeKind::Binary && (tok_is(s, n.tok, Tok::Amp) || tok_is(s, n.tok, Tok::Pipe) || tok_is(s, n.tok, Tok::Caret))) {
        return is_truth_value(w, n.first, depth + 1) && is_truth_value(w, n.last, depth + 1);
    }
    return (n.kind == NodeKind::Comma || n.kind == NodeKind::Assign) && is_truth_value(w, n.last, depth + 1);
}

bool is_bitwise(Tok op) { return op == Tok::Amp || op == Tok::Pipe || op == Tok::Caret; }

// Whether the two-sided operator at `node` is the language's own, of no class's values.
bool built_in_operator(BugWalk* w, u32 node) {
    const Node& n = w->s->p->nodes.data[node];
    const TypeKind left = value_type(w, n.first).kind;
    const TypeKind right = value_type(w, n.last).kind;
    return left != TypeKind::None && right != TypeKind::None && left != TypeKind::Record && right != TypeKind::Record;
}

// "x & 1 == 0", which compares first.
void check_bitwise_beside_comparison(BugWalk* w, const Node& n) {
    const Tok left = bare_operator(w, n.first);
    const Tok right = bare_operator(w, n.last);
    if (is_comparison(left) == is_comparison(right) || is_bitwise(left) || is_bitwise(right)) return;
    if (built_in_operator(w, is_comparison(left) ? n.first : n.last)) sema_report(w->s, n.tok, DiagSeverity::Warning, DiagCode::BitwiseBesideComparison);
}

// "a || b && c".
void check_and_in_or(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    // (What "x && \"why\"" says is the same either way.)
    auto is_text = [p](u32 node) { return p->nodes.data[unparenthesized(p, node)].kind == NodeKind::String; };
    const Tok left = bare_operator(w, n.first);
    const Tok right = bare_operator(w, n.last);
    u32 found = 0;
    if (left == Tok::AmpAmp && !is_text(p->nodes.data[n.first].first)) found = n.first;
    if (left == Tok::PipePipe) {
        const u32 under = p->nodes.data[n.first].last;
        if (bare_operator(w, under) == Tok::AmpAmp && is_text(p->nodes.data[under].last)) found = under;
    }
    if (found != 0 && built_in_operator(w, found)) sema_report(s, p->nodes.data[found].tok, DiagSeverity::Warning, DiagCode::LogicalAndInOr);
    if (right == Tok::AmpAmp && !is_text(p->nodes.data[n.last].last) && built_in_operator(w, n.last)) sema_report(s, p->nodes.data[n.last].tok, DiagSeverity::Warning, DiagCode::LogicalAndInOr);
}

// Slips of precedence and of "sizeof", and a comparison with a string literal.
void check_operators(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Tok op = static_cast<Tok>(n.op);
    // (clang compares the signs only of what may run: the typer, which knows nothing of that, is answered at the end.)
    if (w->unreached && (s->options.warnings.words[0] & kWarnSignCompare)) {
        if (s->compares_not_run.arena == nullptr) s->compares_not_run.init(&s->arena);
        s->compares_not_run.push(n.tok);
    }
    if (!written_here(p, n.tok) || n.first == 0 || n.last == 0) return;
    const bool equality = op == Tok::EqualEqual || op == Tok::ExclaimEqual;
    // (C++ compares the addresses of two arrays, whatever names them, and C++20 deprecates it.)
    if ((equality || is_relational(op)) && !p->lang_c && (s->options.warnings.words[2] & kThirdArrayCompare) && value_type(w, n.first).kind == TypeKind::Array && value_type(w, n.last).kind == TypeKind::Array &&
        p->nodes.data[unparenthesized(p, n.first)].kind != NodeKind::String && p->nodes.data[unparenthesized(p, n.last)].kind != NodeKind::String && built_in_operator(w, static_cast<u32>(&n - p->nodes.data))) {
        sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::ArrayCompare);
    }
    if ((op == Tok::Amp || op == Tok::Pipe || op == Tok::Caret) && (s->options.warnings.words[0] & kWarnParentheses)) check_bitwise_beside_comparison(w, n);
    if (op == Tok::PipePipe && (s->options.warnings.words[1] & kMoreLogicalOpParentheses)) check_and_in_or(w, n);
    if ((equality || is_relational(op)) && (s->options.warnings.words[1] & kMoreOverloadedShiftParentheses)) {
        const Tok inner = bare_operator(w, n.first);
        // (One of a class's own, which clang takes to be there to hand something on: "out << a == b".)
        if ((inner == Tok::LessLess || inner == Tok::GreaterGreater) && value_type(w, p->nodes.data[n.first].first).kind == TypeKind::Record) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::ShiftBesideComparison);
    }
    if (equality || is_relational(op)) {
        const Node& left = p->nodes.data[n.first];
        if ((s->options.warnings.words[0] & kWarnLogicalNotParentheses) && left.kind == NodeKind::Unary && tok_is(s, left.tok, Tok::Exclaim) && written_here(p, left.tok)) {
            const Type right = value_type(w, n.last);
            if (is_integer(right) && !is_truth_value(w, n.last, 0) && is_integer(value_type(w, left.first)) && !is_truth_value(w, left.first, 0)) {
                sema_report(s, left.tok, DiagSeverity::Warning, DiagCode::LogicalNotParentheses);
            }
        }
        if (is_relational(op) && is_relational(bare_operator(w, n.first)) && (s->options.warnings.words[0] & kWarnParentheses) && is_integer(value_type(w, p->nodes.data[n.first].first)) && built_in_operator(w, n.first)) {
            sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::ComparisonChain);
        }
        if (s->options.warnings.words[0] & kWarnStringCompare) {
            const bool first_is = p->nodes.data[unparenthesized(p, n.first)].kind == NodeKind::String;
            const bool last_is = p->nodes.data[unparenthesized(p, n.last)].kind == NodeKind::String;
            if (first_is != last_is && value_type(w, first_is ? n.last : n.first).kind == TypeKind::Pointer && !is_null_constant(w, first_is ? n.last : n.first)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::StringCompare);
        }
    } else if (op == Tok::Pipe || op == Tok::Caret) {
        if (!(s->options.warnings.words[0] & kWarnBitwiseParentheses)) return;
        const u32 sides[2] = {n.first, n.last};
        for (u32 side : sides) {
            const Tok inner = bare_operator(w, side);
            if ((inner == Tok::Amp || (op == Tok::Pipe && inner == Tok::Caret)) && is_integer(value_type(w, side))) sema_report(s, p->nodes.data[side].tok, DiagSeverity::Warning, DiagCode::BitwiseParentheses);
        }
    } else if (op == Tok::LessLess || op == Tok::GreaterGreater) {
        if (!(s->options.warnings.words[0] & kWarnShiftParentheses) || !is_integer(value_type(w, n.first))) return;
        const u32 sides[2] = {n.first, n.last};
        for (u32 side : sides) {
            const Tok inner = bare_operator(w, side);
            if ((inner == Tok::Plus || inner == Tok::Minus) && is_integer(value_type(w, side))) sema_report(s, p->nodes.data[side].tok, DiagSeverity::Warning, DiagCode::ShiftParentheses);
        }
    } else if (op == Tok::Slash && (s->options.warnings.words[0] & kWarnSizeofDiv)) {
        const u32 whole = sizeof_of(w, n.first);
        if (whole == 0) return;
        const Type type = value_type(w, whole);
        // (clang looks at neither side in parentheses.)
        const Node& by = p->nodes.data[n.last];
        if (p->nodes.data[n.first].kind != NodeKind::Sizeof || by.kind != NodeKind::Sizeof || by.first == 0) return;
        const Node& of = p->nodes.data[by.first];
        QualType measured = of.kind == NodeKind::Type ? read_type_id(s, of.tok, of.extra, w->t->env) : body_expr(w->t, unparenthesized(p, by.first)).type;
        // ("sizeof(int&)" is the size of an int: "decltype(a[0])".)
        if (measured != 0 && !is_unresolved(s, measured)) {
            const Type referred = canonical_type(s, measured);
            if (referred.kind == TypeKind::LValueRef || referred.kind == TypeKind::RValueRef) measured = referred.a;
        }
        if (measured == 0 || is_unresolved(s, measured) || type.a == 0 || is_unresolved(s, type.a)) return;
        const QualType element = canonical(s, type.a) & ~kQualMask;
        if (type.kind == TypeKind::Pointer) {
            if ((canonical(s, measured) & ~kQualMask) == element) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::SizeofPointerDiv);
        } else if (type.kind == TypeKind::Array) {
            // (An array of arrays, or of bytes, is divided by all sorts of types that are meant.)
            const Type each = canonical_type(s, element);
            if (each.kind != TypeKind::Array && bytes_of(s, element) > 1 && bytes_of(s, measured) != bytes_of(s, element)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::SizeofArrayDiv);
        }
    }
}

// "sizeof a" of a parameter written "int a[4]".
void check_sizeof_argument(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnSizeofArrayArgument) || n.first == 0) return;
    const Node& of = p->nodes.data[unparenthesized(p, n.first)];
    if (of.kind != NodeKind::Name || of.ref == 0 || of.ref >= p->decls.count || p->decls.data[of.ref].kind != DeclKind::Param) return;
    // (Not an attribute, "const S* p [[maybe_unused]]".)
    const u32 after = p->decls.data[of.ref].tok + 1;
    if (tok_is(s, after, Tok::LSquare) && !tok_is(s, after + 1, Tok::LSquare)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::SizeofArrayArgument);
}

// "x = std::move(x)".
void check_self_move(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnSelfMove) || !tok_is(s, n.tok, Tok::Equal) || !written_here(p, n.tok)) return;
    const Node& left = p->nodes.data[n.first];
    if (left.kind != NodeKind::Name || left.ref == 0) return;
    const u32 arg = std_move_argument(w, n.last);
    if (arg != 0 && p->nodes.data[arg].kind == NodeKind::Name && p->nodes.data[arg].ref == left.ref) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::SelfMove);
}

// "std::move" around what would be moved, or built in place, without it: `value` initialises an object of `type`.
// `returned`: it is what the function returns.
void check_move(BugWalk* w, u32 value, QualType type, bool returned) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & (kWarnPessimizingMove | kWarnRedundantMove)) || value == 0 || type == 0 || is_unresolved(s, type)) return;
    if (canonical_type(s, type).kind != TypeKind::Record) return;
    const u32 call = unparenthesized(p, value);
    const u32 arg = std_move_argument(w, call);
    if (arg == 0 || !written_here(p, p->nodes.data[call].tok)) return;
    const Expr given = body_expr(w->t, arg);
    if (given.type == 0 || is_unresolved(s, given.type) || (canonical(s, given.type) & kQualVolatile)) return;
    if ((canonical(s, given.type) & ~kQualMask) != (canonical(s, type) & ~kQualMask)) return;
    const u32 at = p->nodes.data[p->nodes.data[call].first].tok;
    if (given.category == kPrvalue) {
        sema_report(s, at, DiagSeverity::Warning, DiagCode::PessimizingMove);
    } else if (returned && !(canonical(s, given.type) & kQualConst) && p->nodes.data[arg].kind == NodeKind::Name && local_of(w, arg, 0) != 0) {
        const bool parameter = p->decls.data[p->nodes.data[arg].ref].kind == DeclKind::Param;
        sema_report(s, at, DiagSeverity::Warning, parameter ? DiagCode::RedundantMove : DiagCode::PessimizingMove);
    }
}

// Whether one of the expressions from `first` on, linked as arguments are, is "std::move(x)".
bool any_moved(BugWalk* w, u32 first) {
    const Parser* p = w->s->p;
    for (u32 arg = first; arg != 0; arg = p->nodes.data[arg].next) {
        if (std_move_argument(w, unparenthesized(p, arg)) != 0) return true;
    }
    return false;
}

// "std::move(f())" given for a parameter of function `decl` that is the object's type or an rvalue reference to it: the
// expressions from `first` on are what it is given, from its parameter `at` on.
void check_moved_parameters(BugWalk* w, u32 decl, u32 inst, u32 first, u32 at) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (decl == 0 || decl >= p->decls.count) return;
    const QualType made = decl_type(s, decl, inst);
    if (made == 0 || is_unresolved(s, made)) return;
    const Type function = canonical_type(s, made);
    if (function.kind != TypeKind::Function) return;
    for (u32 arg = first; arg != 0 && at < function.c; arg = p->nodes.data[arg].next, ++at) {
        QualType param = s->type_lists.data[function.b + at];
        if (param == 0 || is_unresolved(s, param)) continue;
        const Type type = canonical_type(s, param);
        if (type.kind == TypeKind::LValueRef) continue;
        if (type.kind == TypeKind::RValueRef) param = type.a;
        check_move(w, arg, param, false);
    }
}

void check_moved_arguments(BugWalk* w, u32 node) {
    const Parser* p = w->s->p;
    const u32 callee = p->nodes.data[node].first;
    u32 decl = 0;
    u32 inst = 0;
    if (!(w->s->options.warnings.words[0] & kWarnPessimizingMove) || callee == 0 || !any_moved(w, p->nodes.data[callee].next) || !body_callee(w->t, node, &decl, &inst)) return;
    check_moved_parameters(w, decl, inst, p->nodes.data[callee].next, 0);
}

// An operand "std::move(f())" of an operator that is a function: "a += std::move(f())".
void check_moved_operand(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    u32 decl = 0;
    u32 inst = 0;
    if (!(s->options.warnings.words[0] & kWarnPessimizingMove) || n.first == 0 || n.last == 0 || n.first == n.last || std_move_argument(w, unparenthesized(p, n.last)) == 0) return;
    if (!body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count || body_operator_reversed(w->t, node)) return;
    const u32 scope = p->decls.data[decl].scope;
    const bool member = p->scopes.data[scope].kind == ScopeKind::Class && !(p->decls.data[decl].flags & kDeclFriend);
    check_moved_parameters(w, decl, inst, n.last, member ? 0 : 1);
}

// "std::move(f())" where an object of `type` is made of what stands in "(...)" or "{...}", or of a value as it is.
void check_move_into(BugWalk* w, u32 value, QualType type) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & (kWarnPessimizingMove | kWarnRedundantMove)) || value == 0 || type == 0 || is_unresolved(s, type)) return;
    const Node& n = p->nodes.data[value];
    if (n.kind != NodeKind::ParenInit && n.kind != NodeKind::InitList) {
        check_move(w, value, type, false);
        return;
    }
    if (!any_moved(w, n.first)) return;
    const Type object = canonical_type(s, type);
    if (object.kind == TypeKind::Array) {
        if (n.kind == NodeKind::InitList) {
            for (u32 item = n.first; item != 0; item = p->nodes.data[item].next) check_move(w, item, object.a, false);
        }
        return;
    }
    if (object.kind != TypeKind::Record) return;
    if (n.first == n.last) check_move(w, n.first, type, false);
    const OverloadResult how = constructor_for(w->t, canonical(s, type) & ~kQualMask, value, true, 0);
    if (how.kind == Overload::Chosen) {
        check_moved_parameters(w, how.decl, how.inst, n.first, 0);
    } else if (n.kind == NodeKind::InitList && object.a != 0 && object.d == 0) {
        // (An aggregate: an item that a member of its type is made of.)
        for (u32 item = n.first; item != 0; item = p->nodes.data[item].next) {
            const u32 arg = std_move_argument(w, unparenthesized(p, item));
            if (arg == 0) continue;
            const Expr given = body_expr(w->t, arg);
            if (given.type == 0 || is_unresolved(s, given.type)) continue;
            for (u32 field = p->decls.data[object.a].first_child; field != 0; field = p->decls.data[field].next) {
                if (p->decls.data[field].kind != DeclKind::Field) continue;
                const QualType member = decl_type(s, field, 0);
                if (member != 0 && !is_unresolved(s, member) && (canonical(s, member) & ~kQualMask) == (canonical(s, given.type) & ~kQualMask)) {
                    check_move(w, item, member, false);
                    break;
                }
            }
        }
    }
}

// "std::move(f())" where the type is whatever it gives: "throw", and a lambda's "[x = ...]".
void check_moved_temporary(BugWalk* w, u32 value) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnPessimizingMove) || value == 0) return;
    const u32 arg = std_move_argument(w, unparenthesized(p, value));
    if (arg != 0) check_move(w, value, body_expr(w->t, arg).type, false);
}

// A lambda's "[x = std::move(f())]": its variables are those the names up to the "]" declare.
void check_moved_captures(BugWalk* w, const Node& lambda) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnPessimizingMove) || !tok_is(s, lambda.tok, Tok::LSquare)) return;
    u32 depth = 0;
    for (u32 tok = lambda.tok; tok < p->toks.count && tok < lambda.tok + 256; ++tok) {
        if (tok_is(s, tok, Tok::LSquare)) ++depth;
        else if (tok_is(s, tok, Tok::RSquare) && --depth == 0) return;
        const u32 ref = depth == 1 && p->toks.data[tok].kind == Tok::Identifier ? p->tok_ref.data[tok] : 0;
        if (ref == 0 || ref >= p->decls.count || p->decls.data[ref].tok != tok || p->decls.data[ref].kind != DeclKind::Var || p->decls.data[ref].init == 0) continue;
        u32 value = p->decls.data[ref].init;
        const Node& init = p->nodes.data[value];
        if ((init.kind == NodeKind::ParenInit || init.kind == NodeKind::InitList) && init.first != 0 && init.first == init.last) value = init.first;
        check_moved_temporary(w, value);
    }
}

// "~b" of a bool, and "a[c]" with a plain "char" for the index.
void check_bool_and_char(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (n.kind == NodeKind::Unary) {
        if (!(s->options.warnings.words[0] & kWarnBoolOperation) || !tok_is(s, n.tok, Tok::Tilde) || !written_here(p, n.tok) || n.first == 0) return;
        const Type type = value_type(w, n.first);
        if (type.kind == TypeKind::Builtin && type.builtin == Builtin::Bool) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::BoolNegatedBitwise);
    } else {
        if (!(s->options.warnings.words[0] & kWarnCharSubscripts) || n.first == 0 || n.last == 0 || n.first == n.last) return;
        Type base = value_type(w, n.first);
        Type index = value_type(w, n.last);
        u32 at = n.last;
        // ("c[array]" is "array[c]".)
        if (base.kind == TypeKind::Builtin) {
            const Type other = base;
            base = index;
            index = other;
            at = n.first;
        }
        if ((base.kind != TypeKind::Pointer && base.kind != TypeKind::Array) || index.kind != TypeKind::Builtin || index.builtin != Builtin::Char || !written_here(p, n.tok)) return;
        // (A constant that is not negative is a fine index. C: a "const" variable is none.)
        Value value = {};
        Why why = Why::None;
        if (!(p->lang_c && p->nodes.data[unparenthesized(p, at)].kind == NodeKind::Name) && eval_node(s, at, w->t->env, &value, &why) && static_cast<signed char>(value.bits) >= 0) return;
        sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::CharSubscript);
    }
}

// "for (const T x : range)" where each x is a copy of an element that a reference would name.
void check_range_copy(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnRangeLoopConstruct)) return;
    RangeFor loop = {};
    if (!body_range_for(w->t, node, &loop) || loop.variable == 0 || loop.element.type == 0 || loop.element.category != kLvalue || is_unresolved(s, loop.element.type)) return;
    const QualType element = canonical(s, loop.element.type) & ~kQualMask;
    if (canonical_type(s, element).kind != TypeKind::Record) return;
    const u32 name = p->decls.data[loop.variable].tok;
    const QualType type = decl_type(s, loop.variable, 0);
    if (type == 0 || !(canonical(s, type) & kQualConst)) return;
    if (is_unresolved(s, type)) {
        // ("const auto x", whose type is the element's: no "&" or "*" before the name.)
        if (!has_specifier(s, loop.variable, Kw::auto_) || tok_is(s, name - 1, Tok::Amp) || tok_is(s, name - 1, Tok::AmpAmp) || tok_is(s, name - 1, Tok::Star)) return;
    } else if (canonical_type(s, type).kind != TypeKind::Record || (canonical(s, type) & ~kQualMask) != element) {
        return;
    }
    if (!copies_trivially(s, element)) sema_report(s, name, DiagSeverity::Warning, DiagCode::RangeLoopConstruct);
}



u32 number_size(Sema* s, QualType type, bool* is_signed);

// "for (int i : values)" of an "unsigned" or a wider element: each one is converted.
static void check_range_conversion(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[2] & (kThirdIntPrecision | kThirdShorten | kThirdSignConversion))) return;
    RangeFor loop = {};
    if (!body_range_for(w->t, node, &loop) || loop.variable == 0 || loop.element.type == 0 || is_unresolved(s, loop.element.type)) return;
    const QualType type = decl_type(s, loop.variable, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type to = canonical_type(s, type);
    const Type from = canonical_type(s, loop.element.type);
    if (to.kind != TypeKind::Builtin || from.kind != TypeKind::Builtin || !builtin_is_integer(to.builtin) || !builtin_is_integer(from.builtin) || to.builtin == Builtin::Bool || from.builtin == Builtin::Bool) return;
    bool to_signed = false;
    bool from_signed = false;
    const u32 room = number_size(s, type, &to_signed);
    const u32 size = number_size(s, loop.element.type, &from_signed);
    DiagCode code = DiagCode::SignConversion;
    u64 wanted = kThirdSignConversion;
    if (size > room) {
        const bool halved = size == 8 && room == 4;
        code = halved ? DiagCode::Shorten64 : DiagCode::IntegerPrecision;
        wanted = halved ? kThirdShorten : kThirdIntPrecision;
    } else if (from_signed == to_signed || (size < room && to_signed)) {
        return;
    }
    if (s->options.warnings.words[2] & wanted) sema_report_types_as(s, p->decls.data[loop.variable].tok, DiagSeverity::Warning, code, loop.element.type, type);
}

void bug_walk(BugWalk* w, u32 node, bool guarded, u32 depth);

// The end of a lambda that returns a value is reached.
bool check_lambda_end(BugWalk* w, const Node& lambda) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnReturnType) || lambda.last == 0 || p->lang_c) return false;
    // Only one that says what it returns: "-> int".
    u32 arrow = 0;
    for (u32 tok = lambda.tok; tok < p->nodes.data[lambda.last].tok && arrow == 0; ++tok) {
        if (tok_is(s, tok, Tok::Arrow)) arrow = tok;
    }
    if (arrow == 0 || kw_at(s, arrow + 1) == Kw::void_ || kw_at(s, arrow + 1) == Kw::auto_ || kw_at(s, arrow + 1) == Kw::decltype_) return false;
    // ("-> R" where R names void is not told apart here: only the types written with a word of their own.)
    const Kw word = kw_at(s, arrow + 1);
    if (word != Kw::int_ && word != Kw::bool_ && word != Kw::float_ && word != Kw::double_ && word != Kw::char_ && word != Kw::long_ && word != Kw::unsigned_ && word != Kw::short_) return false;
    if (!surely_completes(w->t, lambda.last, 0, false) || is_coroutine(s, lambda.last)) return false;
    sema_report(s, closing_brace(p, lambda.last, lambda.tok), DiagSeverity::Warning, DiagCode::FallsOffEnd);
    return true;
}

// A lambda's body, with its own result and locals. Not a generic one's, which is a template's.
void check_lambda_body(BugWalk* w, u32 node, u32 depth, bool said_falls_off) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (n.last == 0 || p->lang_c || w->t->lambda_count >= kMaxLambdaDepth) return;
    const u32 captures_end = skip_group(s, n.tok, p->toks.count);
    if (captures_end < p->toks.count && tok_is(s, captures_end, Tok::Less)) return;
    for (u32 param = n.ref, i = 0; param != 0 && i < n.op; param = p->decls.data[param].next, ++i) {
        const QualType type = decl_type(s, param, 0);
        if (type == 0 || is_unresolved(s, type)) return;
    }
    const QualType result = body_closure_result(w->t, node);
    Typer inside = *w->t;
    inside.lambdas[inside.lambda_count++] = node;
    BugWalk b = {};
    b.s = s;
    b.t = &inside;
    b.lambda = node;
    if (result != 0 && !is_unresolved(s, result)) {
        const Type r = canonical_type(s, result);
        if (!(r.kind == TypeKind::Builtin && r.builtin == Builtin::Void)) b.result = result;
    }
    // -Wreturn-type, of one whose result only what it returns says.
    if (b.result != 0 && !said_falls_off && (s->options.warnings.words[0] & kWarnReturnType) && surely_completes(&inside, n.last, 0, false) && !is_coroutine(s, n.last)) {
        sema_report(s, closing_brace(p, n.last, n.tok), DiagSeverity::Warning, DiagCode::FallsOffEnd);
    }
    bug_walk(&b, n.last, false, depth + 1);
}

// "a[3]" of an array of three: a constant index outside it. ("&a[3]" is one past the end, which may be pointed at.)
void check_array_index(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (!(s->options.warnings.words[0] & kWarnArrayBounds) || w->unreached || w->unread == node || n.first == n.last) return;
    // ("3[a]" is "a[3]".)
    u32 of = n.first;
    u32 at = n.last;
    if (value_type(w, of).kind == TypeKind::Builtin) {
        of = n.last;
        at = n.first;
    }
    const Type array = value_type(w, of);
    if (array.kind != TypeKind::Array || (array.flags & (kTypeIncomplete | kTypeVariable))) return;
    Value value = {};
    Why why = Why::None;
    const Type index = value_type(w, at);
    const bool enumerated = index.kind == TypeKind::Enum;
    if (!enumerated && (index.kind != TypeKind::Builtin || !builtin_is_integer(index.builtin))) return;
    if (!eval_node(s, at, w->t->env, &value, &why)) return;
    const bool negative = (enumerated || builtin_is_signed(index.builtin)) && static_cast<i64>(value.bits) < 0;
    if (!negative && value.bits < array.b) return;
    // ("&m[2][0]": one past the end may be pointed at, at every level.)
    for (u32 under = w->address_of, steps = 0; !negative && value.bits == array.b && under != 0 && p->nodes.data[under].kind == NodeKind::Subscript && steps < 16; ++steps) {
        if (under == node) return;
        under = unparenthesized(p, p->nodes.data[under].first);
    }
    // (The last member of a class may stand for as many as there is room for.)
    const u32 base = unparenthesized(p, of);
    if (base == 0 || p->nodes.data[base].kind == NodeKind::NamedCast || p->nodes.data[base].kind == NodeKind::CStyleCast) return;
    if (p->nodes.data[base].kind == NodeKind::Member) {
        u32 field = 0;
        u32 inst = 0;
        if (!body_member(w->t, base, &field, &inst) || field == 0 || field >= p->decls.count || p->decls.data[field].kind != DeclKind::Field) return;
        bool followed = false;
        for (u32 next = p->decls.data[field].next; next != 0 && !followed; next = p->decls.data[next].next) {
            followed = p->decls.data[next].kind == DeclKind::Field;
        }
        if (!followed) return;
    }
    sema_report_types_as(s, p->nodes.data[base].tok, DiagSeverity::Warning, negative ? DiagCode::ArrayIndexBefore : DiagCode::ArrayIndexPast, body_expr(w->t, of).type, 0);
}

// What is looked for in an initializer: a variable in its own, or in a member's the members that have no value yet.
struct Unset {
    u32 decl;    // the variable, or the member being initialized
    bool member;  // and then every member of its class from it on
    u32 ctor;     // the constructor; 0 to look no further back than the member itself
    u32 from;     // of an aggregate being listed: the field the item is for, those before it having values; or 0
};
UC_ASSERT_PLAIN_DATA(Unset);

// Whether the constructor `ctor` has an initializer for the member `field`.
bool initializes(const Parser* p, u32 ctor, u32 field) {
    const u32 body = p->decls.data[ctor].init;
    for (u32 child = body != 0 ? p->nodes.data[body].first : 0; child != 0; child = p->nodes.data[child].next) {
        const Node& n = p->nodes.data[child];
        if (n.kind == NodeKind::MemInit && n.ref == field) return true;
    }
    return false;
}

bool is_unset(BugWalk* w, Unset unset, u32 ref) {
    const Parser* p = w->s->p;
    if (ref == 0 || ref >= p->decls.count) return false;
    if (!unset.member) return ref == unset.decl;
    const Decl& d = p->decls.data[ref];
    if (d.kind != DeclKind::Field || d.scope != p->decls.data[unset.decl].scope) return false;
    if (ref >= unset.decl) return true;
    // (One before it has no value either, where nothing gives it one: "C() : b(a) {}".)
    if (unset.ctor == 0 || d.init != 0 || (d.kind != DeclKind::Field && is_static_member(w->s, ref)) || initializes(p, unset.ctor, ref)) return false;
    const QualType type = decl_type(w->s, ref, 0);
    if (type == 0 || is_unresolved(w->s, type)) return false;
    const TypeKind kind = canonical_type(w->s, type).kind;
    return kind == TypeKind::Builtin || kind == TypeKind::Pointer || kind == TypeKind::Enum;
}

// Whether `node` names what `unset` does: "x", or for a member "m" and "this->m".
bool names_unset(BugWalk* w, u32 node, Unset unset) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Name) return is_unset(w, unset, n.ref);
    u32 field = 0;
    u32 inst = 0;
    return unset.member && n.kind == NodeKind::Member && tok_is(s, n.tok - 1, Tok::Arrow) && kw_at(s, p->nodes.data[n.first].tok) == Kw::this_ && body_member(w->t, node, &field, &inst) && is_unset(w, unset, field);
}

// Whether `node` names the variable or member being initialized itself, and not a member after it.
bool names_very(BugWalk* w, u32 node, Unset unset) {
    node = unparenthesized(w->s->p, node);
    if (!names_unset(w, node, unset)) return false;
    const Node& n = w->s->p->nodes.data[node];
    u32 field = n.ref;
    u32 inst = 0;
    return (n.kind != NodeKind::Member || body_member(w->t, node, &field, &inst)) && field == unset.decl;
}

// Whether something in `node` gives what `unset` names a value, or hands out where it is: an assignment, "&x", "f(x)" of
// a "T&". What is read after that is not told to have none.
bool sets_unset(BugWalk* w, u32 node, Unset unset, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 100) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Lambda || n.kind == NodeKind::Sizeof || n.kind == NodeKind::Type) return false;
    if (n.kind == NodeKind::Assign && names_unset(w, n.first, unset)) return true;
    if (n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Amp) && names_unset(w, n.first, unset)) return true;
    u32 decl = 0;
    u32 inst = 0;
    if (n.kind == NodeKind::Call && n.first != 0 && std_move_argument(w, node) == 0 && body_callee(w->t, node, &decl, &inst) && decl != 0 && decl < p->decls.count) {
        const QualType made = decl_type(s, decl, inst);
        const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
        u32 at = 0;
        for (u32 arg = p->nodes.data[n.first].next; function.kind == TypeKind::Function && arg != 0 && at < function.c; arg = p->nodes.data[arg].next, ++at) {
            const QualType param = s->type_lists.data[function.b + at];
            if (param == 0 || is_unresolved(s, param)) continue;
            const Type type = canonical_type(s, param);
            if (type.kind == TypeKind::LValueRef && !(canonical(s, type.a) & kQualConst) && names_unset(w, arg, unset)) return true;
        }
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (sets_unset(w, child, unset, depth + 1)) return true;
        if (child == n.last) break;
    }
    return false;
}

// The argument of "std::move(x)" at `node`; 0 if it is not that.
u32 std_move_argument(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& call = p->nodes.data[node];
    if (call.kind != NodeKind::Call || call.first == 0) return 0;
    const Node& callee = p->nodes.data[call.first];
    if (callee.kind != NodeKind::Name || p->toks.data[callee.tok].kind != Tok::Identifier || !str_eq(ident_text(s, p->toks.data[callee.tok].ident), str_lit("move"))) return 0;
    const u32 std_tok = callee.tok >= 2 ? callee.tok - 2 : 0;
    if (std_tok == 0 || p->toks.data[std_tok].kind != Tok::Identifier || !str_eq(ident_text(s, p->toks.data[std_tok].ident), str_lit("std"))) return 0;
    const u32 arg = p->nodes.data[call.first].next;
    return arg != 0 && p->nodes.data[arg].next == 0 ? arg : 0;
}

// Says of the first place in `node` that reads what `unset` names; `read`: whether the node's own value is read, and not
// only where it is. What is not told to read it is left alone.
bool find_unset_reads(BugWalk* w, u32 node, Unset unset, bool read, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 100) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Name:
            // (An array's name is where it is.)
            if (!read || !is_unset(w, unset, n.ref) || value_type(w, node).kind == TypeKind::Array) return false;
            sema_report(s, n.tok, DiagSeverity::Warning, unset.member ? DiagCode::UninitializedMember : DiagCode::UninitializedSelf);
            return true;
        case NodeKind::Member: {
            const bool arrow = tok_is(s, n.tok - 1, Tok::Arrow);
            u32 field = 0;
            u32 inst = 0;
            if (read && !arrow && (!body_member(w->t, node, &field, &inst) || field >= p->decls.count || p->decls.data[field].kind != DeclKind::Field)) return false;
            // (An array member is where it is; "a.y" of "A a{1, a.y}" has a value by then if it is listed before.)
            if (read && !arrow && value_type(w, node).kind == TypeKind::Array) return false;
            if (unset.from != 0 && !arrow && body_member(w->t, node, &field, &inst) && field < unset.from && names_very(w, n.first, unset)) return false;
            return find_unset_reads(w, n.first, unset, arrow || read, depth + 1);
        }
        case NodeKind::Paren: return find_unset_reads(w, n.first, unset, read, depth + 1);
        case NodeKind::Unary: return find_unset_reads(w, n.first, unset, !tok_is(s, n.tok, Tok::Amp), depth + 1);
        case NodeKind::Postfix: return find_unset_reads(w, n.first, unset, true, depth + 1);
        case NodeKind::Binary:
            if (tok_is(s, n.tok, Tok::Comma)) return find_unset_reads(w, n.last, unset, read, depth + 1);
            return find_unset_reads(w, n.first, unset, true, depth + 1) || find_unset_reads(w, n.last, unset, true, depth + 1);
        case NodeKind::Comma: return find_unset_reads(w, n.last, unset, read, depth + 1);
        case NodeKind::Assign:
            return find_unset_reads(w, n.first, unset, !tok_is(s, n.tok, Tok::Equal), depth + 1) || find_unset_reads(w, n.last, unset, true, depth + 1);
        case NodeKind::Conditional: {
            const u32 then = p->nodes.data[n.first].next;
            if (find_unset_reads(w, n.first, unset, true, depth + 1) || then == 0) return then != 0;
            const int truth = unset.member ? -1 : constant_truth(w->t, n.first, 0); // (clang looks at both in a constructor's list.)
            return (truth != 0 && find_unset_reads(w, then, unset, read, depth + 1)) || (truth != 1 && find_unset_reads(w, n.last, unset, read, depth + 1));
        }
        case NodeKind::CStyleCast: case NodeKind::NamedCast:
            return find_unset_reads(w, n.last, unset, body_expr(w->t, node).category == kPrvalue || read, depth + 1);
        case NodeKind::Subscript: {
            const bool pointer = value_type(w, n.first).kind == TypeKind::Pointer;
            return find_unset_reads(w, n.first, unset, pointer, depth + 1) || (n.first != n.last && find_unset_reads(w, n.last, unset, true, depth + 1));
        }
        case NodeKind::Call: {
            if (n.first == 0) return false;
            u32 decl = 0;
            u32 inst = 0;
            if (!body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count) return false;
            const Node& callee = p->nodes.data[n.first];
            // ("member.f()" reads the object it is called on.)
            if (callee.kind == NodeKind::Member && !is_static_member(s, decl) && find_unset_reads(w, callee.first, unset, true, depth + 1)) return true;
            const QualType made = decl_type(s, decl, inst);
            if (made == 0 || is_unresolved(s, made)) return false;
            const Type function = canonical_type(s, made);
            if (function.kind != TypeKind::Function) return false;
            // ("std::move(p)" is taken to read what it is handed.)
            if (const u32 moved = std_move_argument(w, node); moved != 0) return find_unset_reads(w, moved, unset, true, depth + 1);
            u32 at = 0;
            for (u32 arg = callee.next; arg != 0 && at < function.c; arg = p->nodes.data[arg].next, ++at) {
                const QualType param = s->type_lists.data[function.b + at];
                if (param == 0 || is_unresolved(s, param)) continue;
                const TypeKind kind = canonical_type(s, param).kind;
                if (kind != TypeKind::LValueRef && kind != TypeKind::RValueRef && find_unset_reads(w, arg, unset, true, depth + 1)) return true;
            }
            return false;
        }
        default: return false;
    }
}

// A local number or pointer declared with no value, and what is read of it before anything gives it one.
struct UnsetLocal {
    u32 decl;
    u32 first;  // the token of the first place seen that reads it
    bool named;  // it is named at all
    bool other;  // and somewhere for more than its value: set, or where it is handed on
};
UC_ASSERT_PLAIN_DATA(UnsetLocal);

// Whether a value of `type` is one number or pointer: not a class, whose operator may take it by reference.
bool holds_number(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const TypeKind kind = canonical_type(s, type).kind;
    return (kind == TypeKind::Builtin && canonical_type(s, type).builtin != Builtin::Void) || kind == TypeKind::Pointer || kind == TypeKind::Enum || kind == TypeKind::MemberPointer;
}

// Notes in `x` how `node` names the local; `read`: whether the node's own value is what is wanted of it.
void note_local_use(BugWalk* w, u32 node, UnsetLocal* x, bool read, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || x->other) return;
    if (depth > 100) {
        x->other = true;
        return;
    }
    const Node& n = p->nodes.data[node];
    const auto scalar = [&](u32 at) { return holds_number(s, body_expr(w->t, at).type); };
    const auto rest = [&](u32 child, bool wanted) {
        for (; child != 0 && !x->other; child = p->nodes.data[child].next) {
            note_local_use(w, child, x, wanted, depth + 1);
            if (child == n.last) break;
        }
    };
    switch (n.kind) {
        case NodeKind::Name:
            if (n.ref != x->decl) return;
            x->named = true;
            if (!read) x->other = true;
            else if (x->first == 0) x->first = n.tok;
            return;
        case NodeKind::Paren: note_local_use(w, n.first, x, read, depth + 1); return;
        case NodeKind::Unary: note_local_use(w, n.first, x, !tok_is(s, n.tok, Tok::Amp) && scalar(n.first), depth + 1); return;
        case NodeKind::Postfix: note_local_use(w, n.first, x, scalar(n.first), depth + 1); return;
        case NodeKind::Binary: {
            // (An operator of a class may take a reference and give it the value: "archive << x".)
            const bool values = !tok_is(s, n.tok, Tok::Comma) && scalar(n.first) && scalar(n.last);
            note_local_use(w, n.first, x, values, depth + 1);
            note_local_use(w, n.last, x, values, depth + 1);
            return;
        }
        case NodeKind::Assign: {
            const bool number = scalar(n.first);
            const u32 target = unparenthesized(p, n.first);
            // ("x = x + 1": the right side is read first.)
            if (tok_is(s, n.tok, Tok::Equal) && target != 0 && p->nodes.data[target].kind == NodeKind::Name && p->nodes.data[target].ref == x->decl && x->first == 0) {
                note_local_use(w, n.last, x, number, depth + 1);
                if (x->first != 0) return;
            }
            note_local_use(w, n.first, x, number && !tok_is(s, n.tok, Tok::Equal), depth + 1);
            note_local_use(w, n.last, x, number, depth + 1);
            return;
        }
        case NodeKind::Conditional: {
            const u32 then = p->nodes.data[n.first].next;
            note_local_use(w, n.first, x, true, depth + 1);
            if (then != n.last) note_local_use(w, then, x, read, depth + 1);
            note_local_use(w, n.last, x, read, depth + 1);
            return;
        }
        case NodeKind::Subscript: {
            const bool pointer = value_type(w, n.first).kind == TypeKind::Pointer;
            note_local_use(w, n.first, x, pointer, depth + 1);
            // (A class's operator[] may take a reference.)
            const TypeKind base = value_type(w, n.first).kind;
            if (n.first != n.last) note_local_use(w, n.last, x, (pointer || base == TypeKind::Array) && scalar(n.last), depth + 1);
            return;
        }
        case NodeKind::Member: note_local_use(w, n.first, x, tok_is(s, n.tok - 1, Tok::Arrow) && scalar(n.first), depth + 1); return;
        case NodeKind::CStyleCast: case NodeKind::NamedCast: {
            // ("(void)x" reads nothing, and what is cast to a reference stays where it is.)
            const Expr made = body_expr(w->t, node);
            note_local_use(w, n.last, x, made.category == kPrvalue && holds_number(s, made.type), depth + 1);
            return;
        }
        case NodeKind::Call: {
            u32 decl = 0;
            u32 inst = 0;
            if (n.first == 0) return;
            const QualType made = body_callee(w->t, node, &decl, &inst) && decl != 0 && decl < p->decls.count ? decl_type(s, decl, inst) : 0;
            const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
            // (A variable that holds a function's address is read. A function's own name is not typed without its call, "f<T>" of several
            // would be taken for the one that needs no more: and that one's body be looked into.)
            const Node& callee = p->nodes.data[unparenthesized(p, n.first)];
            const bool variable = callee.kind != NodeKind::Name || (callee.ref != 0 && (p->decls.data[callee.ref].kind == DeclKind::Var || p->decls.data[callee.ref].kind == DeclKind::Param));
            note_local_use(w, n.first, x, decl == 0 && variable && value_type(w, n.first).kind == TypeKind::Pointer, depth + 1);
            u32 at = 0;
            for (u32 arg = p->nodes.data[n.first].next; arg != 0 && !x->other; arg = p->nodes.data[arg].next, ++at) {
                bool value = false;
                if (function.kind == TypeKind::Function && !std_move_argument(w, node)) {
                    const QualType param = at < function.c ? s->type_lists.data[function.b + at] : 0;
                    value = at < function.c ? param != 0 && holds_number(s, param) : true;
                }
                note_local_use(w, arg, x, value, depth + 1);
            }
            return;
        }
        // (What is not worked out reads nothing.)
        case NodeKind::Sizeof: case NodeKind::Alignof: case NodeKind::Noexcept: return;
        case NodeKind::Lambda: {
            // (What a lambda takes by reference it may set, or read only when it is called.)
            rest(n.first, false);
            if (x->first != 0 || x->named) x->other = true;
            return;
        }
        case NodeKind::DeclStmt:
            for (u32 d = n.ref; n.op == 0 && d < n.extra && d < p->decls.count && !x->other; ++d) {
                const Decl& v = p->decls.data[d];
                if (v.kind != DeclKind::Var || v.parent != n.last || v.init == 0) continue;
                const QualType type = decl_type(s, d, 0);
                const bool value = holds_number(s, type);
                const Node& init = p->nodes.data[v.init];
                const bool wrapped = (init.kind == NodeKind::ParenInit || init.kind == NodeKind::InitList) && init.first == init.last;
                note_local_use(w, wrapped ? init.first : v.init, x, value, depth + 1);
            }
            return;
        default: rest(n.first, false); return;
    }
}

// "int x; return x;": of each local in the block that is declared with no value, whether the first statement to name it
// only reads it. Nothing is said where a branch, a loop or a label comes first: that takes following the flow.
void check_unset_locals(BugWalk* w, const Node& block) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[2] & kThirdUninitializedLocal) || p->lang_c) return;
    for (u32 child = block.first; child != 0; child = p->nodes.data[child].next) {
        const Node& made = p->nodes.data[child];
        if (made.kind != NodeKind::DeclStmt || made.op != 0) continue;
        for (u32 d = made.ref; d < made.extra && d < p->decls.count; ++d) {
            const Decl& v = p->decls.data[d];
            if (v.kind != DeclKind::Var || v.parent != made.last || v.init != 0) continue;
            const QualType type = decl_type(s, d, 0);
            if (type == 0 || is_unresolved(s, type)) continue;
            if (!holds_number(s, type) || has_specifier(s, d, Kw::static_) || has_specifier(s, d, Kw::extern_) || has_specifier(s, d, Kw::thread_local_)) continue;
            UnsetLocal x = {};
            x.decl = d;
            for (u32 after = made.next; after != 0 && !x.named; after = p->nodes.data[after].next) {
                const Node& n = p->nodes.data[after];
                if (n.kind == NodeKind::Label || n.kind == NodeKind::Case || n.kind == NodeKind::Default || n.kind == NodeKind::Asm) break;
                // (An "if" always works out its condition.)
                const bool branch = n.kind == NodeKind::If && n.op == 0 && n.first != 0 && p->nodes.data[n.first].kind != NodeKind::DeclStmt;
                if (branch) note_local_use(w, n.first, &x, true, 0);
                if (branch && x.named) break;
                if (n.kind == NodeKind::Return) note_local_use(w, n.first, &x, true, 0);
                else note_local_use(w, after, &x, false, 0);
                // (What follows is not reached.)
                if (n.kind == NodeKind::Return || n.kind == NodeKind::Break || n.kind == NodeKind::Continue || n.kind == NodeKind::Goto) break;
            }
            if (x.named && !x.other && x.first != 0) sema_report(s, x.first, DiagSeverity::Warning, DiagCode::UninitializedLocal);
        }
    }
}

// Whether the identifier `ident` stands among the tokens [from, to).
bool named_among(const Parser* p, u32 ident, u32 from, u32 to) {
    for (u32 t = from; t < to && t < p->toks.count; ++t) {
        if (p->toks.data[t].kind == Tok::Identifier && p->toks.data[t].ident == ident) return true;
    }
    return false;
}

// Whether what is written from `first` to `end`, in a member function, may name the object: "this", or a name the class
// has among its members or those of its bases. A static one counts too: it is not said where that cannot be told.
static bool object_named_among(BugWalk* w, u32 first, u32 end) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Scope& scope = p->scopes.data[p->decls.data[w->function].scope];
    if (scope.kind != ScopeKind::Class || scope.owner == 0) return true;
    for (u32 t = first; t < end; ++t) {
        if (kw_at(s, t) == Kw::this_ || kw_at(s, t) == Kw::operator_) return true;
        const PpToken& tok = p->toks.data[t];
        if (tok.kind != Tok::Identifier || tok.reserved != 0 || tok_is(s, t - 1, Tok::Period) || tok_is(s, t - 1, Tok::Arrow)) continue;
        u32 found = 0;
        u32 inst = 0;
        Why why = Why::None;
        // (A local or a parameter of that name is what is meant.)
        const u32 held = p->tok_ref.data[t];
        if (held != 0 && held < p->decls.count && ((p->decls.data[held].flags & kDeclLocal) || p->decls.data[held].kind == DeclKind::Param)) continue;
        const Found how = lookup_in_class(s, scope.owner, 0, tok.ident, &found, &inst, &why, 0);
        if (how == Found::No) continue;
        // ("IConsoleManager::Get()" and "NS::f()" name another's, "&C::f" takes an address: no object is used.)
        if (tok_is(s, t - 1, Tok::ColonColon)) {
            const u32 start = member_qualifier_start(s, t);
            QualType qualifier = 0;
            bool is_namespace = false;
            if (start + 1 < t && read_qualifier(s, start, t - 1, w->t->env, &qualifier, &is_namespace, &why)) {
                if (is_namespace) continue;
                const Type of = qualifier != 0 && !is_unresolved(s, qualifier) ? canonical_type(s, qualifier) : Type{};
                bool derived = false;
                if (of.kind == TypeKind::Record && of.a != scope.owner && is_base_of(s, Entity{of.a, of.d}, Entity{scope.owner, 0}, &derived, &why, 0) && !derived) continue;
                if (tok_is(s, start - 1, Tok::Amp) && !tok_is(s, t + 1, Tok::LParen)) continue;
            }
        }
        // (A type, an enumerator or a static member is named without an object.)
        const DeclKind kind = how == Found::Yes && found < p->decls.count ? p->decls.data[found].kind : DeclKind::Field;
        if (kind == DeclKind::Field || kind == DeclKind::Function || kind == DeclKind::FunctionTemplate) return true;
    }
    return false;
}

// -Wunused-lambda-capture: "[x] { return 1; }". Only a name written alone or after "&", that stands nowhere after the list.
// A copy that runs a constructor or a destructor is kept, which it may be meant for. "this" is unused where no member is named.
void check_lambda_captures(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (!(s->options.warnings.words[2] & kThirdUnusedLambdaCapture) || w->t->in_template || n.last == 0 || !written_here(p, n.tok)) return;
    const u32 list_end = skip_group(s, n.tok, p->toks.count);
    const u32 body_end = p->nodes.data[n.last].extra;
    if (list_end >= body_end || body_end >= p->toks.count) return;
    u32 first = n.tok + 1;
    for (u32 t = first, depth = 0; t < list_end; ++t) {
        if (tok_is(s, t, Tok::LParen) || tok_is(s, t, Tok::LBrace) || tok_is(s, t, Tok::LSquare)) ++depth;
        else if (tok_is(s, t, Tok::RParen) || tok_is(s, t, Tok::RBrace) || tok_is(s, t, Tok::RSquare)) depth -= depth != 0;
        const bool ends = t + 1 == list_end || (depth == 0 && tok_is(s, t, Tok::Comma));
        if (!ends || depth != 0) continue;
        const bool reference = tok_is(s, first, Tok::Amp);
        const u32 name = first + reference;
        const u32 after = name + 1;
        first = t + 1;
        if (!reference && (after + 1 == list_end || tok_is(s, after, Tok::Comma)) && kw_at(s, name) == Kw::this_) {
            if (!object_named_among(w, list_end, body_end)) sema_report(s, name, DiagSeverity::Warning, DiagCode::UnusedLambdaCapture);
            continue;
        }
        if (name >= list_end || p->toks.data[name].kind != Tok::Identifier || p->toks.data[name].reserved != 0 || (after + 1 != list_end && !tok_is(s, after, Tok::Comma))) continue;
        if (named_among(p, p->toks.data[name].ident, list_end, body_end)) continue;
        if (!reference) {
            const u32 held = p->tok_ref.data[name];
            if (held == 0 || held >= p->decls.count) continue;
            QualType type = decl_type(s, held, 0);
            // ("auto l = [] {};": the lambda's own type.)
            const u32 init = p->decls.data[held].init;
            if (init != 0 && p->nodes.data[init].kind == NodeKind::Lambda) type = body_expr(w->t, init).type;
            if (type == 0 || is_unresolved(s, type)) continue;
            if (canonical_type(s, type).kind == TypeKind::LValueRef) type = canonical_type(s, type).a;
            // (A class copied and ended with nothing run is copied for nothing too.)
            Type held_as = canonical_type(s, type);
            while (held_as.kind == TypeKind::Array && held_as.a != 0) {
                type = held_as.a;
                held_as = canonical_type(s, type);
            }
            if (held_as.kind == TypeKind::Closure) {
                if (!closure_is_plain(s, type)) continue;
            } else if (held_as.kind == TypeKind::Record) {
                if (!ends_trivially(s, type) || copies_by_constructor(s, type)) continue;
            } else if (!holds_number(s, type)) {
                continue;
            }
        }
        sema_report(s, name, DiagSeverity::Warning, DiagCode::UnusedLambdaCapture);
    }
}

// -Wunused-local-typedef: a "typedef" or "using" in a block whose name stands nowhere after it there.
void check_local_typedefs(BugWalk* w, const Node& block) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[2] & kThirdUnusedLocalTypedef) || block.extra >= p->toks.count) return;
    for (u32 child = block.first; child != 0; child = p->nodes.data[child].next) {
        const Node& made = p->nodes.data[child];
        if (made.kind != NodeKind::DeclStmt || made.op != 0 || !written_here(p, made.tok)) continue;
        bool marked = made.tok > 0 && tok_is(s, made.tok - 1, Tok::RSquare);
        for (u32 t = made.tok, depth = 0; t < block.extra && !marked && (depth != 0 || !tok_is(s, t, Tok::Semi)); ++t) {
            if (tok_is(s, t, Tok::LBrace)) ++depth;
            else if (tok_is(s, t, Tok::RBrace)) depth -= depth != 0;
            marked = kw_at(s, t) == Kw::attribute || kw_at(s, t) == Kw::declspec || (tok_is(s, t, Tok::LSquare) && tok_is(s, t + 1, Tok::LSquare));
        }
        if (marked) continue;
        for (u32 d = made.ref; d < made.extra && d < p->decls.count; ++d) {
            const Decl& v = p->decls.data[d];
            if (v.kind != DeclKind::Typedef || v.parent != made.last || v.name == 0 || v.name >= kNameSpecial || p->toks.data[v.tok].kind != Tok::Identifier) continue;
            if (!named_among(p, p->toks.data[v.tok].ident, v.tok + 1, block.extra)) sema_report(s, v.tok, DiagSeverity::Warning, DiagCode::UnusedLocalTypedef);
        }
    }
}

// -Wcast-qual: a C cast that drops a "const" or "volatile" of what a pointer or reference leads to.
void check_cast_qualifiers(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (!(s->options.warnings.words[2] & kThirdCastQual) || p->lang_c || n.kind != NodeKind::CStyleCast || n.last == 0 || !written_here(p, n.tok)) return;
    const Expr made = body_expr(w->t, node);
    const Expr given = body_expr(w->t, n.last);
    if (made.type == 0 || given.type == 0 || is_unresolved(s, made.type) || is_unresolved(s, given.type)) return;
    QualType to = made.type;
    QualType from = given.type;
    if (made.category == kPrvalue) {
        // (A pointer itself is copied, and an array is a pointer to its first.)
        const Type object = canonical_type(s, from);
        if (canonical_type(s, to).kind != TypeKind::Pointer || (object.kind != TypeKind::Pointer && object.kind != TypeKind::Array)) return;
        from = object.a;
        to = canonical_type(s, to).a;
    } else if (made.category != kLvalue) {
        return;
    }
    // (Nothing is said of a "void*" made of a pointer to what is not changed.)
    if (to == 0 || is_unresolved(s, to) || (canonical_type(s, to).kind == TypeKind::Builtin && canonical_type(s, to).builtin == Builtin::Void)) return;
    for (u32 depth = 0; depth < 16 && from != 0 && to != 0 && !is_unresolved(s, from) && !is_unresolved(s, to); ++depth) {
        if (canonical(s, from) & ~canonical(s, to) & (kQualConst | kQualVolatile)) {
            sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::CastDropsQualifier);
            return;
        }
        const Type inner = canonical_type(s, from);
        const Type outer = canonical_type(s, to);
        if (inner.kind != TypeKind::Pointer || outer.kind != TypeKind::Pointer) return;
        from = inner.a;
        to = outer.a;
    }
}

// Whether the class `decl` says it has bases.
bool has_bases(Sema* s, u32 decl) {
    const Parser* p = s->p;
    for (u32 t = p->decls.data[decl].tok, steps = 0; t < p->toks.count && steps < 64 && !tok_is(s, t, Tok::LBrace); ++t, ++steps) {
        if (tok_is(s, t, Tok::Colon)) return true;
    }
    return false;
}

// The same of the arguments of a constructor, or the items listed for an aggregate. Whether it has been said.
bool find_unset_reads_listed(BugWalk* w, u32 value, QualType self, Unset unset) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[value];
    if (n.first == 0) return false;
    const OverloadResult how = constructor_for(w->t, self, value, true, 0);
    if (how.kind == Overload::Chosen) {
        const QualType made = decl_type(s, how.decl, how.inst);
        const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
        u32 at = 0;
        for (u32 arg = n.first; function.kind == TypeKind::Function && arg != 0 && at < function.c; arg = p->nodes.data[arg].next, ++at) {
            const QualType param = s->type_lists.data[function.b + at];
            if (param == 0 || is_unresolved(s, param)) continue;
            const TypeKind kind = canonical_type(s, param).kind;
            // (What a reference is bound to is not read, though what is called on the way is.)
            if (find_unset_reads(w, arg, unset, kind != TypeKind::LValueRef && kind != TypeKind::RValueRef, 0)) return true;
        }
        return false;
    }
    // An aggregate of plain fields, each item for one: anything else is left alone.
    const Type object = canonical_type(s, self);
    if (n.kind != NodeKind::InitList || object.kind != TypeKind::Record || object.a == 0 || object.a >= p->decls.count || kw_at(s, p->decls.data[object.a].tok - 1) == Kw::union_) return false;
    u32 field = p->decls.data[object.a].first_child;
    for (u32 item = n.first; item != 0; item = p->nodes.data[item].next, field = p->decls.data[field].next) {
        while (field != 0 && (p->decls.data[field].kind != DeclKind::Field)) field = p->decls.data[field].next;
        const NodeKind written = p->nodes.data[item].kind;
        if (field == 0 || written == NodeKind::InitList || written == NodeKind::Designator || has_bases(s, object.a)) return false;
        const QualType type = decl_type(s, field, 0);
        if (type == 0 || is_unresolved(s, type)) return false;
        const TypeKind kind = canonical_type(s, type).kind;
        if (kind == TypeKind::Array || kind == TypeKind::Record) return false;
        Unset so_far = unset;
        so_far.from = field;
        if (find_unset_reads(w, item, so_far, kind != TypeKind::LValueRef && kind != TypeKind::RValueRef, 0)) return true;
    }
    return false;
}

// The bytes of a number or pointer of type `type`; 0 of anything else, which no cast is taken to leave alone.
u32 scalar_size(Sema* s, QualType type) {
    const Type t = canonical_type(s, type);
    if (t.kind == TypeKind::Pointer) return 8;
    if (t.kind == TypeKind::Builtin && builtin_is_integer(t.builtin)) return builtin_size(t.builtin);
    return 0;
}

bool is_noop_cast(BugWalk* w, u32 cast, u32 operand) {
    Sema* s = w->s;
    const Expr made = body_expr(w->t, cast);
    const Expr given = body_expr(w->t, operand);
    if (made.type == 0 || given.type == 0 || is_unresolved(s, made.type) || is_unresolved(s, given.type)) return false;
    if ((canonical(s, made.type) & ~kQualMask) == (canonical(s, given.type) & ~kQualMask)) return true;
    const u32 size = scalar_size(s, made.type);
    return size != 0 && size == scalar_size(s, given.type);
}

// The same of what initializes an object of type `type`: "x = value", "x(value)" or "x{value}".
void check_unset_reads(BugWalk* w, u32 value, QualType type, Unset unset) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnUninitialized) || value == 0 || type == 0 || is_unresolved(s, type) || (unset.member && w->sets_member)) return;
    if (sets_unset(w, value, unset, 0)) {
        if (unset.member) w->sets_member = true;
        return;
    }
    const Type object = canonical_type(s, type);
    const Node& n = p->nodes.data[value];
    const bool wrapped = n.kind == NodeKind::ParenInit || n.kind == NodeKind::InitList;
    const bool reference = object.kind == TypeKind::LValueRef || object.kind == TypeKind::RValueRef;
    u32 only = wrapped ? (n.first == n.last ? n.first : 0) : value;
    // ("int x = (int)x;" is the same as "int x = x;", as is any cast that leaves the size of a number or pointer alone.)
    for (u32 at = unparenthesized(p, n.kind == NodeKind::ParenInit && only != 0 ? only : value); !unset.member && object.kind != TypeKind::Record && !reference && at != 0 && (p->nodes.data[at].kind == NodeKind::CStyleCast || p->nodes.data[at].kind == NodeKind::NamedCast);) {
        const u32 inner = unparenthesized(p, p->nodes.data[at].last);
        if (inner == 0 || !is_noop_cast(w, at, inner)) break;
        at = inner;
        if (p->nodes.data[at].kind == NodeKind::Name) return;
    }
    // ("int x = x;" is how one says to leave it, and clang says nothing of it.)
    if (!unset.member && !reference && object.kind != TypeKind::Record && n.kind != NodeKind::InitList && unparenthesized(p, value) != 0 && p->nodes.data[unparenthesized(p, value)].kind == NodeKind::Name) return;
    if (!unset.member && !reference && object.kind != TypeKind::Record && n.kind == NodeKind::ParenInit && only != 0 && p->nodes.data[only].kind == NodeKind::Name) return;
    if (reference) {
        // (A reference bound to what has no value is not read; one bound to itself is bound to nothing.)
        only = only != 0 ? unparenthesized(p, only) : 0;
        if (only != 0 && p->nodes.data[only].kind == NodeKind::Name && p->nodes.data[only].ref == unset.decl) sema_report(s, p->nodes.data[only].tok, DiagSeverity::Warning, DiagCode::UninitializedSelf);
        return;
    }
    if (object.kind == TypeKind::Record) {
        // (An object copied from itself, or from a member that is not made yet: of another class, the constructor says.)
        if (wrapped && find_unset_reads_listed(w, value, canonical(s, type) & ~kQualMask, unset)) return;
        if (only == 0) return;
        const u32 named = unparenthesized(p, only);
        if (named == 0) return;
        const Expr given = body_expr(w->t, named);
        if (given.type == 0 || is_unresolved(s, given.type)) return;
        const QualType self = canonical(s, type) & ~kQualMask;
        if ((canonical(s, given.type) & ~kQualMask) == self) {
            find_unset_reads(w, named, unset, p->nodes.data[named].kind != NodeKind::Call, 0);
            return;
        }
        // (One argument of a constructor, written without the list around it.)
        const OverloadResult how = constructor_for(w->t, self, named, true, 0);
        if (how.kind != Overload::Chosen) return;
        const QualType made = decl_type(s, how.decl, how.inst);
        const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
        if (function.kind != TypeKind::Function || function.c == 0) return;
        const QualType param = s->type_lists.data[function.b];
        if (param == 0 || is_unresolved(s, param)) return;
        const TypeKind kind = canonical_type(s, param).kind;
        find_unset_reads(w, named, unset, kind != TypeKind::LValueRef && kind != TypeKind::RValueRef, 0);
        return;
    }
    for (u32 item = wrapped ? n.first : value; item != 0; item = wrapped ? p->nodes.data[item].next : 0) {
        if (find_unset_reads(w, item, unset, true, 0)) return;
    }
}

bool is_bool(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type t = canonical_type(s, type);
    return t.kind == TypeKind::Builtin && t.builtin == Builtin::Bool;
}

// Whether "unreached" is worth working out: something says nothing of what is not reached.
bool minds_reach(const Sema* s) { return (s->options.warnings.words[0] & (kWarnSignCompare | kWarnArrayBounds | kWarnDivisionByZero | kWarnShiftCountOverflow)) || (s->options.warnings.words[1] & (kMoreConstantConversion | kMoreExceptions | kMoreNullDereference | kMoreUnsequenced | kMoreShiftCountNegative | kMoreTransposedMemset | kMoreFortifySource | kMoreIntegerOverflow | kMoreNonnull | kMoreOutOfRangeCompare)); }

// The bytes of a number of type `type`, with whether it is signed; 0 of what is not one, or is a truth value.
u32 number_size(Sema* s, QualType type, bool* is_signed) {
    if (type == 0 || is_unresolved(s, type)) return 0;
    const Type t = canonical_type(s, type);
    if (t.kind != TypeKind::Builtin || !builtin_is_integer(t.builtin) || t.builtin == Builtin::Bool || t.builtin == Builtin::BitInt || t.builtin == Builtin::UBitInt) return 0;
    *is_signed = builtin_is_signed(t.builtin);
    return builtin_size(t.builtin);
}

bool never_constant(BugWalk* w, u32 node, u32 depth);

// Whether `type` is "float" or "double".
static bool floating_type(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type t = canonical_type(s, type);
    return t.kind == TypeKind::Builtin && (t.builtin == Builtin::Float || t.builtin == Builtin::Double);
}

// "float f = 2147483647;": a constant integer that the floating type it is put in has no room for.
static void check_constant_to_float(BugWalk* w, u32 node, QualType to) {
    Sema* s = w->s;
    if (!(s->options.warnings.words[1] & kMoreConstantToFloat) || !floating_type(s, to)) return;
    const Type from = value_type(w, node);
    if (from.kind != TypeKind::Builtin || !builtin_is_integer(from.builtin) || from.builtin == Builtin::Bool || builtin_size(from.builtin) < 4 || never_constant(w, node, 0)) return;
    Value value = {};
    Why why = Why::None;
    if (!eval_node(s, node, w->t->env, &value, &why)) return;
    const bool wide = canonical_type(s, to).builtin == Builtin::Double;
    // (The bits above the type's width say nothing.)
    const u32 above = 64 - 8 * static_cast<u32>(builtin_size(from.builtin) > 8 ? 8 : builtin_size(from.builtin));
    u64 size = value.bits << above >> above;
    if (builtin_is_signed(from.builtin) && static_cast<i64>(value.bits << above) < 0) size = (0 - value.bits) << above >> above;
    // (Exact where the bits from the highest to the lowest set one fit the mantissa.)
    u64 digits = size;
    while (digits != 0 && (digits & 1) == 0) digits >>= 1;
    if (digits >= (u64{1} << (wide ? 53 : 24))) sema_report(s, s->p->nodes.data[node].tok, DiagSeverity::Warning, DiagCode::ConstantNotExact);
}

// "v > INT_MAX" of a "float v", and "c ? INT_MAX : v": the constant becomes a "float" there too.
void check_constant_beside_float(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreConstantToFloat) || p->lang_c) return;
    const Node& n = p->nodes.data[node];
    u32 first = n.first;
    u32 last = n.last;
    if (n.kind == NodeKind::Conditional) first = p->nodes.data[n.first].next;
    else if (n.kind != NodeKind::Binary || tok_is(s, n.tok, Tok::LessLess) || tok_is(s, n.tok, Tok::GreaterGreater) || tok_is(s, n.tok, Tok::Comma) || tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe)) return;
    if (first == 0 || first == last) return;
    const Expr left = body_expr(w->t, first);
    const Expr right = body_expr(w->t, last);
    for (u32 side = 0; side < 2; ++side) {
        const u32 other = unparenthesized(p, side == 0 ? first : last);
        const QualType to = side == 0 ? right.type : left.type;
        if (other != 0 && floating_type(s, to) && own_code(p, p->nodes.data[other].tok)) check_constant_to_float(w, other, to);
    }
}

void check_constant_conversion(BugWalk* w, u32 value, QualType to);

// "char* p = \"x\";": the characters of a literal are const, and clang says so where one loses that.
static void check_writable_string(BugWalk* w, u32 value, QualType to) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreWritableStrings) || p->lang_c || value == 0 || to == 0 || is_unresolved(s, to)) return;
    const u32 node = unparenthesized(p, value);
    if (node == 0) return;
    const Node& n = p->nodes.data[node];
    if (n.kind != NodeKind::String || !own_code(p, n.tok)) return;
    const Type pointer = canonical_type(s, to);
    if (pointer.kind != TypeKind::Pointer || pointer.a == 0 || is_unresolved(s, pointer.a) || (canonical(s, pointer.a) & kQualConst)) return;
    const Type element = canonical_type(s, pointer.a);
    if (element.kind != TypeKind::Builtin || element.builtin < Builtin::Char || element.builtin > Builtin::Char32) return;
    sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::WritableString);
}

// "float m = 16777217;" of a member, and "m(16777217)".
static void check_member_value(BugWalk* w, u32 field, u32 value) {
    Sema* s = w->s;
    const DeclSyntax* syntax = syntax_or_null(s, field);
    if (value == 0 || syntax == nullptr || syntax->extra != 0) return;  // (a bit-field is judged by its width)
    const Node& n = s->p->nodes.data[value];
    if (n.kind == NodeKind::ParenInit || n.kind == NodeKind::InitList) {
        if (n.first == 0 || n.first != n.last) return;
        value = n.first;
    }
    // (In an instance, the field's type in it.)
    check_constant_conversion(w, value, w->t->body_inst != 0 ? expr_decl_type(s, field, w->t->body_inst) : decl_type(s, field, 0));
}

// How much a floating type holds: 0 for any other type. ("long double" is a "double" here.)
static u32 floating_rank(const Type& t) {
    if (t.kind != TypeKind::Builtin) return 0;
    return t.builtin == Builtin::Float ? 1u : t.builtin == Builtin::Double || t.builtin == Builtin::LongDouble ? 2u : 0u;
}

// "float f = d;" and "int x = d;": the floating value at `node`, put in the type `to`. A constant that a "float" holds as
// it is loses nothing; a number written out that becomes an integer is -Wliteral-conversion's.
static void check_float_value(BugWalk* w, u32 node, QualType to) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull)) || to == 0 || is_unresolved(s, to)) return;
    const u32 from = floating_rank(value_type(w, node));
    if (from == 0) return;
    Type wanted = canonical_type(s, to);
    // (What a reference is bound to is a temporary of its type.)
    if (wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef) wanted = canonical_type(s, wanted.a);
    if (wanted.kind != TypeKind::Builtin) return;
    const Node& n = p->nodes.data[node];
    if (builtin_is_integer(wanted.builtin)) {
        const u32 number = n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Minus) ? unparenthesized(p, n.first) : node;
        if (number != 0 && p->nodes.data[number].kind == NodeKind::Number) return;
        if (s->options.warnings.words[2] & kThirdFloatToInt) sema_report_types_as(s, n.tok, DiagSeverity::Warning, DiagCode::FloatToInteger, body_expr(w->t, node).type, to);
        return;
    }
    const u32 rank = floating_rank(wanted);
    if (rank == 0 || rank >= from || !(s->options.warnings.words[2] & kThirdFloatPrecision)) return;
    double v = 0;
    if (!never_constant(w, node, 0) && eval_floating_node(s, node, w->t->env, &v) && (static_cast<double>(static_cast<float>(v)) == v || v != v)) return;
    // ("1.0 / 0.0" is no constant expression, and yet an infinity, which a "float" holds.)
    if (n.kind == NodeKind::Binary && tok_is(s, n.tok, Tok::Slash) && eval_floating_node(s, n.last, w->t->env, &v) && v == 0 && eval_floating_node(s, n.first, w->t->env, &v)) return;
    sema_report_types_as(s, n.tok, DiagSeverity::Warning, DiagCode::FloatPrecision, body_expr(w->t, node).type, to);
}

// The bits that hold the integer `bits`, its sign among them where it is negative.
static u32 bits_of_integer(i64 value, bool is_unsigned) {
    const bool negative = !is_unsigned && value < 0;
    u32 count = negative ? 1u : 0u;
    for (u64 rest = negative ? ~static_cast<u64>(value) : static_cast<u64>(value); rest != 0; rest >>= 1) ++count;
    return max_of(count, 1u);  // (0 takes one: 0 says "not known")
}

// The bits an enumeration's enumerators take.
static u32 enumerator_width(Sema* s, u32 decl, bool* positive) {
    const Parser* p = s->p;
    *positive = true;
    u32 width = 0;
    for (u32 child = p->decls.data[decl].first_child; child != 0; child = p->decls.data[child].next) {
        if (p->decls.data[child].kind != DeclKind::Enumerator) continue;
        Value one = {};
        Why why = Why::None;
        if (!decl_value_any(s, child, 0, &one, &why)) return 64;
        width = max_of(width, bits_of_integer(static_cast<i64>(widened(one)), one.is_unsigned));
        if (!one.is_unsigned && static_cast<i64>(widened(one)) < 0) *positive = false;
    }
    return width;
}

// The bits that hold what `a` bits and what `b` bits do, where `left` and `right` say that a side is never negative: a side that may be
// takes one for its sign.
static u32 both_widths(u32 a, bool left, u32 b, bool right) {
    return max_of(left ? a : a - 1u, right ? b : b - 1u) + (left && right ? 0u : 1u);
}

// The bits the integer at `node` can need, as clang judges a conversion's source: what arithmetic may carry into is not
// counted, so that "c + c" of two "char" is one's width. `*positive`: it is never negative. 0 where that is not known.
static u32 integer_width(BugWalk* w, u32 node, u32 depth, bool* positive) {
    Sema* s = w->s;
    const Parser* p = s->p;
    *positive = false;
    node = unparenthesized(p, node);
    if (node == 0 || depth > 32) return 0;
    const Expr given = body_expr(w->t, node);
    if (given.type == 0 || is_unresolved(s, given.type)) return 0;
    Type type = canonical_type(s, given.type);
    const bool enumeration = type.kind == TypeKind::Enum;
    if (!enumeration && !(type.kind == TypeKind::Builtin && builtin_is_integer(type.builtin))) return 0;
    Value found = {};
    Why why = Why::None;
    if (!never_constant(w, node, 0) && eval_node(s, node, w->t->env, &found, &why) && found.object == 0) {
        const i64 value = static_cast<i64>(widened(found));
        *positive = found.is_unsigned || value >= 0;
        return bits_of_integer(value, found.is_unsigned);
    }
    // ("sizeof(T)": the compiler says nothing until it knows what "T" is.)
    const NodeKind written = p->nodes.data[node].kind;
    if (why == Why::Dependent || written == NodeKind::Sizeof || written == NodeKind::Alignof) {
        *positive = true;
        return 1;
    }
    // (An enumeration whose type is written can hold all that type does.)
    if (enumeration && (p->lang_c || type.a >= p->syntax.count || p->syntax.data[type.a].spec_end <= p->syntax.data[type.a].spec_first)) return enumerator_width(s, type.a, positive);
    if (enumeration) {
        const QualType underlying = decl_type(s, type.a, type.d);
        if (underlying == 0 || is_unresolved(s, underlying)) return 0;
        type = canonical_type(s, underlying);
    }
    bool is_signed = false;
    const u32 whole = type.builtin == Builtin::Bool ? 1u : number_size(s, enumeration ? decl_type(s, canonical_type(s, given.type).a, canonical_type(s, given.type).d) : given.type, &is_signed) * 8;
    *positive = type.builtin == Builtin::Bool || !is_signed;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Unary) {
        if (tok_is(s, n.tok, Tok::Exclaim)) {
            *positive = true;
            return 1;
        }
        if (tok_is(s, n.tok, Tok::Minus) || tok_is(s, n.tok, Tok::Tilde) || tok_is(s, n.tok, Tok::Plus)) {
            bool inner = false;
            const u32 width = integer_width(w, n.first, depth + 1, &inner);
            *positive = inner;  // (clang looks only at what stands after the operator, "~u" too)
            return width != 0 ? width : whole;
        }
        return whole;
    }
    if (n.kind == NodeKind::Comma) return integer_width(w, n.last, depth + 1, positive);
    if (n.kind == NodeKind::Conditional) {
        const u32 then = p->nodes.data[n.first].next;
        bool left = false;
        bool right = false;
        const u32 a = integer_width(w, then, depth + 1, &left);
        const u32 b = integer_width(w, n.last, depth + 1, &right);
        if (a == 0 || b == 0) return whole;
        *positive = left && right;
        return both_widths(a, left, b, right);
    }
    if (n.kind == NodeKind::Binary) {
        const Tok op = p->toks.data[n.tok].kind;
        if (op == Tok::EqualEqual || op == Tok::ExclaimEqual || op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual || op == Tok::GreaterEqual || op == Tok::AmpAmp || op == Tok::PipePipe) {
            *positive = true;
            return 1;
        }
        bool left = false;
        bool right = false;
        const u32 a = integer_width(w, n.first, depth + 1, &left);
        const u32 b = integer_width(w, n.last, depth + 1, &right);
        if (a == 0 || b == 0 || op == Tok::LessLess) {
            // (An operator of a class, or a shift up: of a class nothing is known, so no sign is said to change. "1 << n" is
            // meant as the bit, whatever its sign would be.)
            if ((a == 0 && value_type(w, n.first).kind == TypeKind::Record) || (b == 0 && value_type(w, n.last).kind == TypeKind::Record)) *positive = true;
            const u32 one = a != 0 && b != 0 ? unparenthesized(p, n.first) : 0;
            if (one != 0 && p->nodes.data[one].kind == NodeKind::Number && eval_node(s, one, w->t->env, &found, &why) && found.bits == 1) *positive = true;
            return whole;
        }
        // (Both sides are converted to what they are computed in: to an unsigned type, neither is negative.)
        if (op != Tok::GreaterGreater && !is_signed) left = right = true;
        u64 by = 0;
        bool known = false;
        Value amount = {};
        if ((op == Tok::GreaterGreater || op == Tok::Slash) && eval_node(s, n.last, w->t->env, &amount, &why) && amount.object == 0) {
            by = widened(amount);
            known = static_cast<i64>(by) > 0;
        }
        switch (op) {
            case Tok::Plus: case Tok::Minus: case Tok::Star: case Tok::Pipe: case Tok::Caret:
                *positive = left && right;
                return both_widths(a, left, b, right);
            case Tok::Amp:
                *positive = left || right;
                return left && right ? min_of(a, b) : left ? a : right ? b : both_widths(a, left, b, right);
            case Tok::Percent:
                // (As many value bits as the narrower has, and the sign of the left one.)
                *positive = left;
                return min_of(a - !left, b - !right) + !left;
            case Tok::GreaterGreater:
                *positive = left;
                if (!known) return a;
                return by < a ? a - static_cast<u32>(by) : 1u;
            case Tok::Slash: {
                *positive = left && right;
                if (!known) return a;
                const u32 down = bits_of_integer(static_cast<i64>(by), true) - 1u;
                return down < a ? a - down : 1u;
            }
            default: return whole;
        }
    }
    if (given.bit_width != 0) return given.bit_width - 1u;
    return whole;
}

// C: a value of an enumeration that is no constant is a signed "int", whatever its enumerators are.
static bool signed_as_c_enum(BugWalk* w, u32 node, const Type& from, u32 depth = 0) {
    Sema* s = w->s;
    if (!s->p->lang_c) return false;
    // (So is a sum, a difference or a product that such a value is in.)
    if (from.kind != TypeKind::Enum) {
        const u32 bare = unparenthesized(s->p, node);
        const Node& n = s->p->nodes.data[bare];
        if (bare == 0 || depth >= 8 || n.kind != NodeKind::Binary || (n.op != static_cast<u16>(Tok::Plus) && n.op != static_cast<u16>(Tok::Minus) && n.op != static_cast<u16>(Tok::Star))) return false;
        for (u32 side = n.first;; side = n.last) {
            const QualType type = body_expr(w->t, side).type;
            if (type != 0 && !is_unresolved(s, type) && signed_as_c_enum(w, side, canonical_type(s, type), depth + 1)) return true;
            if (side == n.last) return false;
        }
    }
    Value found = {};
    Why why = Why::None;
    return never_constant(w, node, 0) || !eval_node(s, node, w->t->env, &found, &why);
}

// "char c = i;" and "int i = wide;": the integer at `node` can need more bits than `to` holds. A constant is
// -Wconstant-conversion's.
static void check_integer_value(BugWalk* w, u32 node, QualType to) {
    Sema* s = w->s;
    const Parser* p = s->p;
    // ("f(), x": what is put there is "x".)
    for (node = unparenthesized(p, node); node != 0 && p->nodes.data[node].kind == NodeKind::Comma;) node = unparenthesized(p, p->nodes.data[node].last);
    if (node == 0) return;
    if (!(s->options.warnings.words[2] & (kThirdIntPrecision | kThirdShorten | kThirdSignConversion)) || to == 0 || is_unresolved(s, to)) return;
    Type wanted = canonical_type(s, to);
    QualType held = to;
    if (wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef) {
        held = wanted.a;
        wanted = canonical_type(s, wanted.a);
    }
    if (wanted.kind != TypeKind::Builtin || !builtin_is_integer(wanted.builtin) || wanted.builtin == Builtin::Bool) return;
    const Expr given = body_expr(w->t, node);
    if (given.type == 0 || is_unresolved(s, given.type)) return;
    const Type from = canonical_type(s, given.type);
    bool to_signed = false;
    bool from_signed = false;
    const u32 room = number_size(s, held, &to_signed) * 8;
    const u32 size = from.kind == TypeKind::Enum ? static_cast<u32>(bytes_of(s, given.type)) * 8 : number_size(s, given.type, &from_signed) * 8;
    if (room == 0) return;
    // (What is of a type no wider fits, whatever it is made of.)
    if (size > room) {
        Value found = {};
        Why why = Why::None;
        if (!never_constant(w, node, 0) && eval_node(s, node, w->t->env, &found, &why)) {
            // (A constant cut off is -Wconstant-conversion's.)
            bool positive = false;
            if (integer_width(w, node, 0, &positive) > room) return;
        } else {
            bool positive = false;
            if (integer_width(w, node, 0, &positive) > room) {
                const bool halved = size == 64 && room == 32;
                if (s->options.warnings.words[2] & (halved ? kThirdShorten : kThirdIntPrecision)) {
                    sema_report_types_as(s, p->nodes.data[node].tok, DiagSeverity::Warning, halved ? DiagCode::Shorten64 : DiagCode::IntegerPrecision, given.type, held);
                }
                return;
            }
        }
    }
    if (!(s->options.warnings.words[2] & kThirdSignConversion)) return;
    // (An integer of the same signedness changes no sign, whatever it holds.)
    if (from.kind == TypeKind::Enum ? wanted.kind == TypeKind::Enum : from_signed == to_signed && from.builtin != Builtin::Bool) return;
    bool positive = false;
    const u32 width = integer_width(w, node, 0, &positive);
    if (width == 0 || (to_signed ? !positive || width != room : positive && !signed_as_c_enum(w, node, from))) return;
    // (A call is told of on the line of its name: "v.Emplace\n(x)".)
    const Node& told = p->nodes.data[node];
    const bool wrapped = told.kind == NodeKind::Call && (p->toks.data[told.tok].flags & kTokStartOfLine) != 0;
    sema_report_types_as(s, wrapped ? told.tok - 1 : told.tok, DiagSeverity::Warning, DiagCode::SignConversion, given.type, held);
}

// "u + i": the signed side is made unsigned.
static void check_sign_of_operands(BugWalk* w, const Node& n, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[2] & kThirdSignConversion) || n.first == 0 || n.last == 0 || !own_code(p, n.tok)) return;
    const Tok op = p->toks.data[n.tok].kind;
    if (op != Tok::Plus && op != Tok::Minus && op != Tok::Star && op != Tok::Slash && op != Tok::Percent && op != Tok::Amp && op != Tok::Pipe && op != Tok::Caret) return;
    const Type made = value_type(w, node);
    if (made.kind != TypeKind::Builtin || !builtin_is_integer(made.builtin) || builtin_is_signed(made.builtin)) return;
    const u32 sides[2] = {unparenthesized(p, n.first), unparenthesized(p, n.last)};
    for (u32 i = 0; i < 2; ++i) {
        if (sides[i] == 0) continue;
        const Type from = value_type(w, sides[i]);
        if (from.kind != TypeKind::Enum && !(from.kind == TypeKind::Builtin && builtin_is_integer(from.builtin) && builtin_is_signed(from.builtin))) continue;
        bool positive = false;
        const u32 width = integer_width(w, sides[i], 0, &positive);
        if (width != 0 && (!positive || signed_as_c_enum(w, sides[i], from))) sema_report(s, p->nodes.data[sides[i]].tok, DiagSeverity::Warning, DiagCode::SignConversion);
    }
}

// "float f = i;" and "i * 0.5f": the integer at `node` can need more bits than the mantissa of `to` holds. A constant is
// -Wimplicit-const-int-float-conversion's.
static void check_int_to_float(BugWalk* w, u32 node, QualType to) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[2] & kThirdIntToFloat) || to == 0 || is_unresolved(s, to)) return;
    Type wanted = canonical_type(s, to);
    if (wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef) wanted = canonical_type(s, wanted.a);
    const u32 rank = floating_rank(wanted);
    const Type from = value_type(w, node);
    if (rank == 0 || (from.kind != TypeKind::Enum && !(from.kind == TypeKind::Builtin && builtin_is_integer(from.builtin) && builtin_size(from.builtin) >= 4))) return;
    const u32 held = rank == 1 ? 24u : 53u;
    Value found = {};
    Why why = Why::None;
    if (!never_constant(w, node, 0) && eval_node(s, node, w->t->env, &found, &why)) return;
    bool positive = false;
    if (integer_width(w, node, 0, &positive) <= held) return;
    sema_report(s, p->nodes.data[node].tok, DiagSeverity::Warning, DiagCode::IntToFloat);
}

// "i * f" and "ll < d": the integer side is made a number of the other side's type.
static void check_int_beside_float(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[2] & kThirdIntToFloat) || w->listed != 0 || n.first == 0 || n.last == 0 || !own_code(p, n.tok)) return;
    const Tok op = p->toks.data[n.tok].kind;
    if (op != Tok::Plus && op != Tok::Minus && op != Tok::Star && op != Tok::Slash && op != Tok::EqualEqual && op != Tok::ExclaimEqual && op != Tok::Less && op != Tok::Greater &&
        op != Tok::LessEqual && op != Tok::GreaterEqual) return;
    const u32 left = unparenthesized(p, n.first);
    const u32 right = unparenthesized(p, n.last);
    if (left == 0 || right == 0) return;
    const Expr a = body_expr(w->t, left);
    const Expr b = body_expr(w->t, right);
    if (floating_type(s, a.type)) check_int_to_float(w, right, a.type);
    else if (floating_type(s, b.type)) check_int_to_float(w, left, b.type);
}

// Whether the floating literal written `text` is the number it says, with no rounding.
static bool exact_floating(Str text, bool single) {
    if (text.len > 1 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X')) return true;
    u64 digits = 0;
    i32 tens = 0;
    bool point = false;
    u64 i = 0;
    for (; i < text.len && ((text.data[i] >= '0' && text.data[i] <= '9') || text.data[i] == '.' || text.data[i] == '\''); ++i) {
        if (text.data[i] == '.') point = true;
        if (text.data[i] < '0' || text.data[i] > '9') continue;
        if (digits > (~u64{0} - 9) / 10) return false;
        digits = digits * 10 + static_cast<u64>(text.data[i] - '0');
        tens -= point ? 1 : 0;
    }
    if (i < text.len && (text.data[i] == 'e' || text.data[i] == 'E')) {
        ++i;
        const bool down = i < text.len && text.data[i] == '-';
        i += i < text.len && (text.data[i] == '-' || text.data[i] == '+') ? 1u : 0u;
        i32 power = 0;
        for (; i < text.len && text.data[i] >= '0' && text.data[i] <= '9' && power < 1000; ++i) power = power * 10 + (text.data[i] - '0');
        tens += down ? -power : power;
    }
    if (digits == 0) return true;
    const u64 room = u64{1} << (single ? 24 : 53);
    // (Its powers of two cost nothing: 1e22 is exact, 1e23 is not.)
    while (digits % 2 == 0) digits /= 2;
    for (; tens > 0; --tens) {
        if (digits >= room) return false;
        digits *= 5;
    }
    // ("d / 10^n" is a binary fraction only where 5^n divides "d".)
    for (; tens < 0; ++tens) {
        if (digits % 5 != 0) return false;
        digits /= 5;
    }
    return digits < room;
}

// -Wfloat-equal: "a == b" of floating numbers, but for "x == x" and a comparison with a constant such as 0.0 that is exact.
void check_truth(BugWalk* w, u32 node, bool compared = false);

static bool pointer_to_function(Sema* s, QualType type) {
    if (type == 0 || is_unresolved(s, type)) return false;
    Type held = canonical_type(s, type);
    if (held.kind == TypeKind::LValueRef || held.kind == TypeKind::RValueRef) held = canonical_type(s, held.a);
    return held.kind == TypeKind::Pointer && canonical_type(s, held.a).kind == TypeKind::Function;
}

// "&x == nullptr" and "f != 0", which always say the same; "f < g" of pointers to functions.
static void check_pointer_comparisons(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[2] & (kThirdPointerCompare | kThirdUndefinedCompare | kThirdOrderedFunctions)) || p->lang_c || n.first == 0 || n.last == 0 || !written_here(p, n.tok)) return;
    const Tok op = p->toks.data[n.tok].kind;
    const u32 sides[2] = {unparenthesized(p, n.first), unparenthesized(p, n.last)};
    if (sides[0] == 0 || sides[1] == 0) return;
    if (op == Tok::Less || op == Tok::Greater || op == Tok::LessEqual || op == Tok::GreaterEqual) {
        if ((s->options.warnings.words[2] & kThirdOrderedFunctions) && pointer_to_function(s, body_expr(w->t, sides[0]).type) && pointer_to_function(s, body_expr(w->t, sides[1]).type)) {
            sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::OrderedFunctionPointers);
        }
        return;
    }
    if (op != Tok::EqualEqual && op != Tok::ExclaimEqual) return;
    for (u32 i = 0; i < 2; ++i) {
        const Node& null = p->nodes.data[sides[1 - i]];
        u64 value = 1;
        if (null.kind == NodeKind::Nullptr || (null.kind == NodeKind::Number && integer_literal(w, sides[1 - i], &value) && value == 0)) check_truth(w, sides[i], true);
    }
}

// A comparison with a number written: "x < 3", "3 > x" turned around, and "(x & 8) == 4" with its mask.
struct ComparedNumber {
    u32 variable;  // the declaration "x" names
    Tok op;
    i64 number;
};

static bool compared_number(BugWalk* w, u32 node, ComparedNumber* out) {
    const Parser* p = w->s->p;
    node = unparenthesized(p, node);
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Binary) return false;
    const Node& n = p->nodes.data[node];
    Tok op = p->toks.data[n.tok].kind;
    if (op != Tok::EqualEqual && op != Tok::ExclaimEqual && op != Tok::Less && op != Tok::LessEqual && op != Tok::Greater && op != Tok::GreaterEqual) return false;
    u32 named = unparenthesized(p, n.first);
    u32 number = unparenthesized(p, n.last);
    if (named != 0 && p->nodes.data[named].kind == NodeKind::Number) {
        const u32 swap = named;
        named = number;
        number = swap;
        op = op == Tok::Less ? Tok::Greater : op == Tok::Greater ? Tok::Less : op == Tok::LessEqual ? Tok::GreaterEqual : op == Tok::GreaterEqual ? Tok::LessEqual : op;
    }
    u64 value = 0;
    if (named == 0 || number == 0 || p->nodes.data[named].kind != NodeKind::Name || p->nodes.data[number].kind != NodeKind::Number || !written_here(p, p->nodes.data[number].tok) ||
        !integer_literal(w, number, &value) || value > 0x7FFFFFFF) return false;
    *out = ComparedNumber{p->nodes.data[named].ref, op, static_cast<i64>(value)};
    return out->variable != 0;
}

static bool comparison_holds(const ComparedNumber& c, i64 value) {
    switch (c.op) {
        case Tok::EqualEqual: return value == c.number;
        case Tok::ExclaimEqual: return value != c.number;
        case Tok::Less: return value < c.number;
        case Tok::LessEqual: return value <= c.number;
        case Tok::Greater: return value > c.number;
        default: return value >= c.number;
    }
}

// "x != 2 || x != 3" and "x < 2 && x > 3" (-Wtautological-overlap-compare), and "(x & 8) == 4" (-Wtautological-bitwise-compare).
static void check_tautological_numbers(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const u64 asked = s->options.warnings.words[2] & (kThirdBitwiseCompare | kThirdOverlapCompare);
    if (asked == 0 || !written_here(p, n.tok)) return;
    const Tok op = p->toks.data[n.tok].kind;
    if ((asked & kThirdBitwiseCompare) && (op == Tok::EqualEqual || op == Tok::ExclaimEqual)) {
        u32 masked = unparenthesized(p, n.first);
        u32 number = unparenthesized(p, n.last);
        if (masked != 0 && p->nodes.data[masked].kind == NodeKind::Number) {
            const u32 swap = masked;
            masked = number;
            number = swap;
        }
        if (masked == 0 || number == 0 || p->nodes.data[masked].kind != NodeKind::Binary || p->nodes.data[number].kind != NodeKind::Number) return;
        const Node& inner = p->nodes.data[masked];
        const Tok mask_op = p->toks.data[inner.tok].kind;
        if (mask_op != Tok::Amp && mask_op != Tok::Pipe) return;
        u32 mask_node = unparenthesized(p, inner.first);
        if (mask_node == 0 || p->nodes.data[mask_node].kind != NodeKind::Number) mask_node = unparenthesized(p, inner.last);
        u64 mask = 0;
        u64 value = 0;
        if (mask_node == 0 || p->nodes.data[mask_node].kind != NodeKind::Number || !written_here(p, p->nodes.data[mask_node].tok) || !written_here(p, p->nodes.data[number].tok) ||
            !integer_literal(w, mask_node, &mask) || !integer_literal(w, number, &value)) return;
        if (mask_op == Tok::Amp ? (value & mask) == value : (value | mask) == value) return;
        sema_report(s, n.tok, DiagSeverity::Warning, op == Tok::EqualEqual ? DiagCode::BitCompareFalse : DiagCode::BitCompareTrue);
        return;
    }
    if (!(asked & kThirdOverlapCompare) || (op != Tok::AmpAmp && op != Tok::PipePipe)) return;
    ComparedNumber a = {};
    ComparedNumber b = {};
    if (!compared_number(w, n.first, &a) || !compared_number(w, n.last, &b) || a.variable != b.variable || a.variable >= p->decls.count) return;
    const QualType held = expr_decl_type(s, a.variable, w->t->body_inst);
    if (held == 0 || is_unresolved(s, held)) return;
    const Type type = canonical_type(s, held);
    if (type.kind != TypeKind::Builtin || !builtin_is_integer(type.builtin) || type.builtin == Builtin::Bool) return;
    const bool negative = type.builtin == Builtin::Int || type.builtin == Builtin::Short || type.builtin == Builtin::Long || type.builtin == Builtin::LongLong || type.builtin == Builtin::SChar || type.builtin == Builtin::Char;
    // (Each comparison changes only at its number, so the values at and beside the two are all there are to try.)
    const i64 tried[] = {a.number - 1, a.number, a.number + 1, b.number - 1, b.number, b.number + 1, negative ? -0x80000000ll : 0, 0x80000000ll};
    bool some = false, all = true, first_varies[2] = {}, second_varies[2] = {};
    for (const i64 value : tried) {
        if (!negative && value < 0) continue;
        const bool one = comparison_holds(a, value), two = comparison_holds(b, value);
        first_varies[one] = second_varies[two] = true;
        const bool both = op == Tok::AmpAmp ? one && two : one || two;
        some |= both;
        all &= both;
    }
    // (One that says the same of every value is another warning's.)
    if (!first_varies[0] || !first_varies[1] || !second_varies[0] || !second_varies[1] || (some && !all)) return;
    sema_report(s, n.tok, DiagSeverity::Warning, all ? DiagCode::OverlapTrue : DiagCode::OverlapFalse);
}

static void check_float_equal(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[2] & (kThirdFloatEqual | kThirdLiteralRange)) || n.first == 0 || n.last == 0 || !own_code(p, n.tok)) return;
    const Tok op = p->toks.data[n.tok].kind;
    if (op != Tok::EqualEqual && op != Tok::ExclaimEqual) return;
    const u32 sides[2] = {unparenthesized(p, n.first), unparenthesized(p, n.last)};
    if (sides[0] == 0 || sides[1] == 0) return;
    if (!floating_type(s, body_expr(w->t, sides[0]).type) && !floating_type(s, body_expr(w->t, sides[1]).type)) return;
    const Node& a = p->nodes.data[sides[0]];
    const Node& b = p->nodes.data[sides[1]];
    if (a.kind == NodeKind::Name && b.kind == NodeKind::Name && a.ref != 0 && a.ref == b.ref) return;
    const Node* both[2] = {&a, &b};
    for (const Node* side : both) {
        const Type number = side->kind == NodeKind::Number ? canonical_type(s, body_expr(w->t, static_cast<u32>(side - p->nodes.data)).type) : Type{};
        if (number.kind == TypeKind::Builtin && (number.builtin == Builtin::Float || number.builtin == Builtin::Double || number.builtin == Builtin::LongDouble)) {
            const u64 mark = s->scratch.pos;
            const Str text = pp_spelling(p->pp, &s->scratch, p->toks.data[side->tok]);
            const char last = text.len != 0 ? text.data[text.len - 1] : 0;
            const bool single = last == 'f' || last == 'F';
            const bool exact = exact_floating(text, single);
            // ("f == 0.1" of a "float" that cannot be 0.1 is -Wliteral-range's, which says it alone.)
            const Type other = canonical_type(s, body_expr(w->t, sides[side == &a ? 1 : 0]).type);
            const bool never = !single && other.kind == TypeKind::Builtin && other.builtin == Builtin::Float && !exact_floating(text, true);
            s->scratch.pos = mark;
            if (never) {
                if (s->options.warnings.words[2] & kThirdLiteralRange) sema_report(s, n.tok, DiagSeverity::Warning, op == Tok::EqualEqual ? DiagCode::FloatNeverEqual : DiagCode::FloatAlwaysUnequal);
                return;
            }
            if (exact) return;
            break;  // (clang looks at the literal on one side only)
        }
        if (side->kind == NodeKind::Call && side->first != 0) {
            const Node& callee = p->nodes.data[side->first];
            const Str name = callee.kind == NodeKind::Name && tok_at(s, callee.tok).kind == Tok::Identifier ? ident_text(s, tok_at(s, callee.tok).ident) : Str{};
            if (name.len > 10 && memcmp(name.data, "__builtin_", 10) == 0) return;
        }
    }
    if (s->options.warnings.words[2] & kThirdFloatEqual) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::FloatEqual);
}

// A value put in the type `to`, of the numbers that lose something on the way.
// -Wzero-as-null-pointer-constant: a literal 0 where a pointer is wanted.
static void check_zero_as_null(BugWalk* w, u32 node, QualType to) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node != 0 && p->nodes.data[node].kind == NodeKind::InitList && p->nodes.data[node].first == p->nodes.data[node].last) node = p->nodes.data[node].first;
    if (!(s->options.warnings.words[2] & kThirdZeroNull) || p->lang_c || to == 0 || is_unresolved(s, to)) return;
    Type wanted = canonical_type(s, to);
    if (wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef) wanted = canonical_type(s, wanted.a);
    if (wanted.kind != TypeKind::Pointer && wanted.kind != TypeKind::MemberPointer) return;
    const u32 given = unparenthesized(p, node);
    u64 value = 1;
    if (given != 0 && own_code(p, p->nodes.data[given].tok) && integer_literal(w, given, &value) && value == 0) sema_report(s, p->nodes.data[given].tok, DiagSeverity::Warning, DiagCode::ZeroAsNull);
}

// The same of the operands of a comparison, an assignment, a "?:" and a cast.
static void check_zero_operands(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (!(s->options.warnings.words[2] & kThirdZeroNull) || n.first == 0 || n.last == 0) return;
    if (n.kind == NodeKind::Binary) {
        if (!tok_is(s, n.tok, Tok::EqualEqual) && !tok_is(s, n.tok, Tok::ExclaimEqual)) return;
        check_zero_as_null(w, n.first, body_expr(w->t, n.last).type);
        check_zero_as_null(w, n.last, body_expr(w->t, n.first).type);
    } else if (n.kind == NodeKind::Assign) {
        if (tok_is(s, n.tok, Tok::Equal)) check_zero_as_null(w, n.last, body_expr(w->t, n.first).type);
    } else if (n.kind == NodeKind::Conditional) {
        const QualType type = body_expr(w->t, node).type;
        check_zero_as_null(w, p->nodes.data[n.first].next, type);
        check_zero_as_null(w, n.last, type);
    } else {
        check_zero_as_null(w, n.last, body_expr(w->t, node).type);
    }
}

static void check_number_value(BugWalk* w, u32 node, QualType to) {
    check_zero_as_null(w, node, to);
    check_float_value(w, node, to);
    check_integer_value(w, node, to);
    check_int_to_float(w, node, to);
}

// "F f = d;" and "g(d)" where "g" takes an "F": the value goes into the parameter of the constructor that makes the object.
static void check_converting_constructor(BugWalk* w, u32 node, QualType to) {
    Sema* s = w->s;
    if (!(s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull)) || to == 0 || is_unresolved(s, to)) return;
    Type wanted = canonical_type(s, to);
    QualType made_of = canonical(s, to);
    if (wanted.kind == TypeKind::LValueRef || wanted.kind == TypeKind::RValueRef) {
        made_of = canonical(s, wanted.a);
        wanted = canonical_type(s, wanted.a);
    }
    if (wanted.kind != TypeKind::Record || value_type(w, node).kind != TypeKind::Builtin) return;
    const OverloadResult how = body_constructor(w->t, made_of & ~kQualMask, node, false);
    if (how.kind != Overload::Chosen || how.decl == 0 || how.list_element != 0) return;
    const QualType made = decl_type(s, how.decl, how.inst);
    const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
    if (function.kind == TypeKind::Function && function.c != 0) check_number_value(w, node, s->type_lists.data[function.b]);
}

// Whether the constant at `value` has no more bits than the type `to`.
static bool only_sign_changes(BugWalk* w, u32 value, QualType to) {
    bool to_signed = false;
    const u32 size = number_size(w->s, to, &to_signed);
    Value v = {};
    Why why = Why::None;
    return value != 0 && size != 0 && size < 8 && eval_node(w->s, value, w->t->env, &v, &why) && v.bits < (u64{1} << (size * 8));
}

// "char c = 300;" and "int x = 3.7;": a constant that is something else in the type it is put in.
void check_constant_conversion(BugWalk* w, u32 value, QualType to) {
    Sema* s = w->s;
    const Parser* p = s->p;
    check_writable_string(w, value, to);
    if ((!(s->options.warnings.words[1] & (kMoreConstantConversion | kMoreLiteralConversion | kMoreConstantToFloat)) && !(s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull))) || value == 0) return;
    const u32 node = unparenthesized(p, value);
    if (node == 0 || !own_code(p, p->nodes.data[node].tok)) return;
    const Node& chosen = p->nodes.data[node];
    if (chosen.kind == NodeKind::Conditional) {
        // (Of a condition that is a constant, the arm it takes. Of the other one clang says only that a value that
        // fits the width changes its sign: what is cut off it keeps to code that can run.)
        const u32 then = p->nodes.data[chosen.first].next;
        const Type condition = value_type(w, chosen.first);
        Value taken = {};
        Why unknown = Why::None;
        const bool known = condition.kind == TypeKind::Builtin && builtin_is_integer(condition.builtin) && eval_node(s, chosen.first, w->t->env, &taken, &unknown);
        if (then != chosen.last && (!known || taken.bits != 0 || only_sign_changes(w, then, to))) check_constant_conversion(w, then, to);
        if (then == chosen.last || !known || taken.bits == 0 || only_sign_changes(w, chosen.last, to)) check_constant_conversion(w, chosen.last, to);
        return;
    }
    if ((s->options.warnings.words[1] & kMoreLiteralConversion) && chosen.kind == NodeKind::Number && to != 0 && !is_unresolved(s, to)) {
        const Type wanted = canonical_type(s, to);
        double v = 0;
        if (wanted.kind == TypeKind::Builtin && wanted.builtin == Builtin::Bool && value_type(w, node).kind == TypeKind::Builtin && !builtin_is_integer(value_type(w, node).builtin) && floating_at(s, chosen.tok, &v) && v != 0.0 && v != 1.0) {
            sema_report(s, chosen.tok, DiagSeverity::Warning, DiagCode::LiteralChanged);
            return;
        }
    }
    check_number_value(w, node, to);
    check_converting_constructor(w, node, to);
    check_constant_to_float(w, node, to);
    bool to_signed = false;
    const u32 size = number_size(s, to, &to_signed);
    if (size == 0 || size > 8) return;
    const u32 width = size * 8;
    const Node& n = p->nodes.data[node];
    const bool negated = n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Minus);
    const u32 number = negated ? unparenthesized(p, n.first) : node;
    const Expr given = body_expr(w->t, node);
    if (number == 0 || given.type == 0 || is_unresolved(s, given.type)) return;
    const Type from = canonical_type(s, given.type);
    Value found = {};
    Why why = Why::None;
    if (from.kind == TypeKind::Builtin && (from.builtin == Builtin::Float || from.builtin == Builtin::Double || from.builtin == Builtin::LongDouble)) {
        // (Only of a number written out: what is worked out from others is another warning's.)
        double v = 0;
        if (!(s->options.warnings.words[1] & kMoreLiteralConversion) || p->nodes.data[number].kind != NodeKind::Number || !floating_at(s, p->nodes.data[number].tok, &v)) return;
        if (negated) v = -v;
        const double limit = width == 64 ? 18446744073709551616.0 : static_cast<double>(u64{1} << width);
        const double high = to_signed ? limit / 2 : limit;
        const double low = to_signed ? -limit / 2 : 0;
        const bool fits = v < high && v >= low && v == static_cast<double>(to_signed ? static_cast<double>(static_cast<i64>(v)) : static_cast<double>(static_cast<u64>(v)));
        if (!fits) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::LiteralChanged);
        return;
    }
    if (!(s->options.warnings.words[1] & kMoreConstantConversion) || w->unreached) return;
    bool from_signed = false;
    u32 from_size = number_size(s, given.type, &from_signed);
    // (An enumerator is the number it stands for.)
    if (from.kind == TypeKind::Enum && n.kind == NodeKind::Name && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::Enumerator) {
        from_size = static_cast<u32>(bytes_of(s, given.type));
        from_signed = true;
    }
    // (What is no wider, and signed as it is or signed no more, is what it was.)
    if (from_size == 0 || from_size > 8 || from_size < size || (from_size == size && from_signed == to_signed) || !eval_node(s, node, w->t->env, &found, &why)) return;
    u64 bits = found.bits;
    if (from_size < 8) {
        const u64 mask = (u64{1} << (from_size * 8)) - 1;
        bits &= mask;
        if (from_signed && (bits >> (from_size * 8 - 1))) bits |= ~mask;
    }
    const bool negative = from_signed && static_cast<i64>(bits) < 0;
    u32 needed = 0;
    for (u64 rest = negative ? ~bits : bits; rest != 0; rest >>= 1) ++needed;
    if (negative) ++needed;
    bool changes = needed > width;
    // ("signed char c = 200;": one that was not below 0 and is now. Written in hexadecimal or octal it is meant.)
    if (!changes && needed == width && to_signed && from_signed && !negative) {
        const Node& literal = p->nodes.data[number];
        changes = true;
        if (literal.kind == NodeKind::Number && !negated) {
            const u64 mark = s->scratch.pos;
            const Str text = pp_spelling(p->pp, &s->scratch, p->toks.data[literal.tok]);
            changes = text.len == 0 || text.data[0] != '0';
            s->scratch.pos = mark;
        }
    }
    if (!changes) return;
    // "200 becomes -56": what the constant is, and what is left of it.
    u64 left = width < 64 ? bits & ((u64{1} << width) - 1) : bits;
    if (to_signed && width < 64 && width != 0 && (left >> (width - 1))) left |= ~((u64{1} << width) - 1);
    char text[64];  // plain-data-ok: snprintf fills it
    const int length = snprintf(text, sizeof(text), from_signed ? "%lld becomes " : "%llu becomes ", static_cast<long long>(bits));
    const int more = snprintf(text + length, sizeof(text) - static_cast<u64>(length), to_signed ? "%lld" : "%llu", static_cast<long long>(left));
    sema_report_more(s, n.tok, DiagSeverity::Warning, DiagCode::ConstantChanged, 0, Str{text, static_cast<u64>(length + more)});
}

// "sizeof(x++)": the operand is not evaluated (-Wunevaluated-expression). Only of what changes a value of a built-in type:
// an operator of a class may change nothing.
static void check_unevaluated_operand(BugWalk* w, const Node& size) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreUnevaluated) || p->lang_c || size.first == 0 || p->nodes.data[size.first].kind == NodeKind::Type) return;
    u32 pending[16];
    u32 count = 0;
    pending[count++] = size.first;
    while (count != 0) {
        const Node& node = p->nodes.data[pending[--count]];
        if (node.kind == NodeKind::Lambda || node.kind == NodeKind::Type || node.kind == NodeKind::Sizeof) continue;
        const bool step = (node.kind == NodeKind::Unary && (node.op == static_cast<u8>(Tok::PlusPlus) || node.op == static_cast<u8>(Tok::MinusMinus))) || node.kind == NodeKind::Postfix;
        if ((step || node.kind == NodeKind::Assign) && node.first != 0 && written_here(p, node.tok)) {
            const Type t = value_type(w, node.first);
            if (t.kind == TypeKind::Pointer || t.kind == TypeKind::Builtin) {
                // (In a template "sizeof(t++)" of a "T t" asks whether T has that operator, and is no mistake.)
                if (w->t->body_inst != 0 && !surely_independent(s, size.first, 0)) return;
                sema_report(s, node.tok, DiagSeverity::Warning, DiagCode::UnevaluatedEffect);
                return;
            }
        }
        for (u32 child = node.first; child != 0 && count < 16; child = p->nodes.data[child].next) pending[count++] = child;
    }
}

// "x = 300" of a "char", and "f += 16777217" of a "float".
// "new char(i)": the value goes into the object made, as into a variable.
static void check_new_value(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (n.last == 0 || p->nodes.data[n.last].kind != NodeKind::ParenInit) return;
    const u32 value = p->nodes.data[n.last].first;
    if (value == 0 || value != p->nodes.data[n.last].last) return;
    const Type made = value_type(w, node);
    if (made.kind != TypeKind::Pointer || made.a == 0 || is_unresolved(s, made.a)) return;
    const TypeKind kind = canonical_type(s, made.a).kind;
    if (kind == TypeKind::Builtin || kind == TypeKind::Enum) check_constant_conversion(w, value, made.a);
}

static void check_constant_assigned(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (n.first == 0 || n.last == 0) return;
    if (tok_is(s, n.tok, Tok::Equal)) {
        if (own_code(p, n.tok)) {
            const Expr left = body_expr(w->t, n.first);
            // (Of "(b ? x.a : y.a) = 3" clang says nothing.)
            if (left.bit_width != 0 && p->nodes.data[unparenthesized(p, n.first)].kind != NodeKind::Conditional) check_bitfield_value(w, left.bit_width - 1u, left.type, n.last, n.tok);
        }
        if (p->nodes.data[n.last].kind != NodeKind::InitList && value_type(w, n.first).kind == TypeKind::Builtin) check_constant_conversion(w, n.last, body_expr(w->t, n.first).type);
        else if (p->nodes.data[n.last].kind != NodeKind::InitList) check_writable_string(w, n.last, body_expr(w->t, n.first).type);
        return;
    }
    const Tok assigns = p->toks.data[n.tok].kind;
    if ((s->options.warnings.words[2] & kThirdSignConversion) && assigns != Tok::LessLessEqual && assigns != Tok::GreaterGreaterEqual && own_code(p, p->nodes.data[n.last].tok)) {
        // ("u += i": "i" is made unsigned to be added to what is unsigned and no narrower. A bit-field of fewer bits than an
        // "int" is an "int" to work with.)
        const u32 bits = body_expr(w->t, n.first).bit_width;
        const Type left = bits != 0 && bits - 1u < 32 ? Type{} : value_type(w, n.first);
        const Type right = value_type(w, n.last);
        if (left.kind == TypeKind::Builtin && builtin_is_integer(left.builtin) && left.builtin != Builtin::Bool && !builtin_is_signed(left.builtin) && builtin_size(left.builtin) >= 4 &&
            right.kind == TypeKind::Builtin && builtin_is_integer(right.builtin) && builtin_is_signed(right.builtin) && builtin_size(right.builtin) <= builtin_size(left.builtin)) {
            bool positive = false;
            if (integer_width(w, n.last, 0, &positive) != 0 && !positive) sema_report(s, p->nodes.data[n.last].tok, DiagSeverity::Warning, DiagCode::SignConversion);
        }
    }
    if ((tok_is(s, n.tok, Tok::PlusEqual) || tok_is(s, n.tok, Tok::MinusEqual) || tok_is(s, n.tok, Tok::StarEqual) || tok_is(s, n.tok, Tok::SlashEqual)) && own_code(p, p->nodes.data[n.last].tok)) {
        // (What is worked out in the wider of the two types goes back into the left one.)
        if (s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull)) {
            const u32 from = floating_rank(value_type(w, n.last));
            const Type to = value_type(w, n.first);
            if (from != 0 && to.kind == TypeKind::Builtin) {
                if (builtin_is_integer(to.builtin)) {
                    if (s->options.warnings.words[2] & kThirdFloatToInt) sema_report_types_as(s, p->nodes.data[n.last].tok, DiagSeverity::Warning, DiagCode::FloatToInteger, body_expr(w->t, n.last).type, body_expr(w->t, n.first).type);
                } else if (floating_rank(to) != 0 && floating_rank(to) < from && (s->options.warnings.words[2] & kThirdFloatPrecision)) {
                    sema_report_types_as(s, p->nodes.data[n.last].tok, DiagSeverity::Warning, DiagCode::FloatPrecision, body_expr(w->t, n.last).type, body_expr(w->t, n.first).type);
                }
            }
        }
        check_constant_to_float(w, unparenthesized(p, n.last), body_expr(w->t, n.first).type);
        check_int_to_float(w, unparenthesized(p, n.last), body_expr(w->t, n.first).type);
    }
}

// Whether "S {x}" gives "x" to a member of the class `member` whole: no list's braces are left out before a class
// that is no aggregate, or before one that "x" is an object of.
static bool fills_one_member(BugWalk* w, u32 item, QualType member) {
    Sema* s = w->s;
    if (!class_is_aggregate(s, member)) return true;
    const QualType given = body_expr(w->t, item).type;
    if (given == 0 || is_unresolved(s, given)) return false;
    const Type from = canonical_type(s, given);
    const Type to = canonical_type(s, member);
    bool derived = false;
    Why why = Why::None;
    return from.kind == TypeKind::Record && ((from.a == to.a && from.d == to.d) || (is_base_of(s, Entity{to.a, to.d}, Entity{from.a, from.d}, &derived, &why, 0) && derived));
}

// "S s = {1};" of a class with more members, and "int m[2][2] = {1, 2, 3, 4};".
void check_listed(BugWalk* w, u32 list, QualType type);

// The lists among the arguments from `first` on, each for what its parameter of the function type `made` is.
void check_listed_parameters(BugWalk* w, u32 first, QualType made) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
    if (function.kind != TypeKind::Function) return;
    u32 at = 0;
    for (u32 arg = first; arg != 0 && at < function.c; arg = p->nodes.data[arg].next, ++at) {
        if (p->nodes.data[arg].kind != NodeKind::InitList) continue;
        QualType to = s->type_lists.data[function.b + at];
        const Type t = to != 0 && !is_unresolved(s, to) ? canonical_type(s, to) : Type{};
        if (t.kind == TypeKind::LValueRef || t.kind == TypeKind::RValueRef) to = t.a;
        check_listed(w, arg, to);
    }
}

bool any_list(const Parser* p, u32 first) {
    for (u32 arg = first; arg != 0; arg = p->nodes.data[arg].next) {
        if (p->nodes.data[arg].kind == NodeKind::InitList) return true;
    }
    return false;
}

// "K k("x")" and "K(d)": what is given to a constructor's parameters, the arguments from `first` on: a literal to a "char*",
// a floating value to a narrower one.
static void check_constructed_arguments(BugWalk* w, QualType type, u32 value, u32 first, bool direct) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const bool strings = (s->options.warnings.words[1] & kMoreWritableStrings) != 0;
    const bool numbers = (s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull)) != 0;
    if ((!strings && !numbers) || type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return;
    bool wanted = false;
    for (u32 arg = first; arg != 0 && !wanted; arg = p->nodes.data[arg].next) wanted = (strings && p->nodes.data[arg].kind == NodeKind::String) || (numbers && value_type(w, arg).kind != TypeKind::Record);
    if (!wanted) return;
    const OverloadResult how = body_constructor(w->t, canonical(s, type) & ~kQualMask, value, direct);
    if (how.kind != Overload::Chosen || how.decl == 0 || how.list_element != 0) return;
    const QualType made = decl_type(s, how.decl, how.inst);
    const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
    if (function.kind != TypeKind::Function) return;
    u32 at = 0;
    for (u32 arg = first; arg != 0 && at < function.c; arg = p->nodes.data[arg].next, ++at) {
        const u32 given = unparenthesized(p, arg);
        // (Of "c ? a : b" each arm is converted, not the whole.)
        if (numbers && given != 0 && p->nodes.data[given].kind == NodeKind::Conditional) check_constant_conversion(w, given, s->type_lists.data[function.b + at]);
        else if (numbers && given != 0 && own_code(p, p->nodes.data[given].tok)) check_number_value(w, given, s->type_lists.data[function.b + at]);
        if (strings) check_writable_string(w, arg, s->type_lists.data[function.b + at]);
    }
}

// "C x({1})", "C({1})" and "C x{{1}}": the lists given to the constructor that `value` chooses, whose arguments
// start at `first`.
void check_listed_constructed(BugWalk* w, QualType type, u32 value, u32 first, bool direct) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & (kMoreMissingFieldInitializers | kMoreMissingDesignated | kMoreMissingBraces)) || type == 0 || is_unresolved(s, type) || !any_list(p, first)) return;
    const OverloadResult how = body_constructor(w->t, canonical(s, type) & ~kQualMask, value, direct);
    if (how.kind == Overload::Chosen && (how.implicit == kImplicitCopy || how.implicit == kImplicitMove)) {
        // ("S m; ... : m({1})": the list makes what is copied.)
        if (p->nodes.data[first].next == 0) check_listed(w, first, type);
        return;
    }
    if (how.kind == Overload::Chosen && how.decl != 0 && how.list_element == 0) check_listed_parameters(w, first, decl_type(s, how.decl, how.inst));
}

// "B({1})", "B{{1}}" and "S{1}" among a constructor's initializers.
void check_listed_initializer(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (!(s->options.warnings.words[1] & (kMoreMissingFieldInitializers | kMoreMissingDesignated | kMoreMissingBraces | kMoreWritableStrings)) || n.first == 0 || n.extra <= n.tok || n.extra >= p->toks.count) return;
    const bool braces = tok_is(s, n.extra, Tok::LBrace);
    if (!braces && ((s->options.warnings.words[1] & kMoreWritableStrings) || (s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull))) && n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::Field) check_constructed_arguments(w, decl_type(s, n.ref, 0), node, n.first, true);
    // (In parentheses, only a list among the arguments is one to look at.)
    if (braces ? p->nodes.data[n.first].kind != NodeKind::InitList : !any_list(p, n.first)) return;
    const bool field = n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::Field;
    const QualType type = field ? decl_type(s, n.ref, 0) : read_type_id(s, n.tok, n.extra, w->t->env);
    if (type == 0 || is_unresolved(s, type) || canonical_type(s, type).kind != TypeKind::Record) return;
    // (In braces, the list is the one child.)
    if (braces) check_listed(w, n.first, type);
    else check_listed_constructed(w, type, node, n.first, true);
}

// "f({1})": the lists among a call's arguments, each for what its parameter is.
void check_listed_arguments(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const u32 callee = p->nodes.data[node].first;
    u32 decl = 0;
    u32 inst = 0;
    if (!(s->options.warnings.words[1] & (kMoreMissingFieldInitializers | kMoreMissingDesignated | kMoreMissingBraces)) || callee == 0) return;
    bool listed = false;
    for (u32 arg = p->nodes.data[callee].next; arg != 0 && !listed; arg = p->nodes.data[arg].next) listed = p->nodes.data[arg].kind == NodeKind::InitList;
    if (!listed) return;
    if (body_callee(w->t, node, &decl, &inst) && decl != 0 && decl < p->decls.count) {
        check_listed_parameters(w, p->nodes.data[callee].next, decl_type(s, decl, inst));
        return;
    }
    // (Through a pointer to a function.)
    Type held = value_type(w, callee);
    if (held.kind == TypeKind::Pointer && held.a != 0 && !is_unresolved(s, held.a)) check_listed_parameters(w, p->nodes.data[callee].next, held.a);
}

// The arguments of the call at `node`, each put into its parameter: of the function called, of a lambda, or of what a
// pointer to a function points to.
void check_converted_arguments(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const u32 callee = p->nodes.data[node].first;
    u32 decl = 0;
    u32 inst = 0;
    if ((!(s->options.warnings.words[1] & (kMoreConstantConversion | kMoreLiteralConversion | kMoreConstantToFloat | kMoreWritableStrings)) && !(s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull))) || callee == 0 || p->nodes.data[callee].next == 0) return;
    QualType made = 0;
    if (body_callee(w->t, node, &decl, &inst)) {
        if (decl == 0 || decl >= p->decls.count) return;
        made = decl_type(s, decl, inst);
    } else {
        // (Only a variable or a lambda as written: asking the type of another callee may make an instance that the
        // program does not, with its errors.)
        const u32 named = unparenthesized(p, callee);
        if (named == 0) return;
        const Node& written = p->nodes.data[named];
        // (C has no instances, so its "(*p->f)(n)" and "p->f(n)" are asked too.)
        if (written.kind != NodeKind::Lambda && !p->lang_c) {
            if (written.kind != NodeKind::Name || written.ref == 0 || written.ref >= p->decls.count) return;
            const DeclKind kind = p->decls.data[written.ref].kind;
            if (kind != DeclKind::Var && kind != DeclKind::Param && kind != DeclKind::Field) return;
        }
        const Type held = value_type(w, callee);
        if (held.kind == TypeKind::Closure) {
            // (A lambda's parameters, one that captures something having no function type.)
            const Node& lambda = p->nodes.data[held.a];
            u32 arg = p->nodes.data[callee].next;
            u32 param = lambda.ref;
            for (u32 i = 0; i < lambda.op && arg != 0 && param != 0 && !(p->decls.data[param].flags & kDeclPack); ++i, arg = p->nodes.data[arg].next, param = p->decls.data[param].next) {
                const QualType to = expr_decl_type(s, param, held.d);
                if (to != 0 && !is_unresolved(s, to)) check_constant_conversion(w, arg, to);
            }
            return;
        }
        if (held.kind == TypeKind::Pointer) made = held.a;
        else if (held.kind == TypeKind::Function) made = body_expr(w->t, callee).type;
    }
    const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
    if (function.kind != TypeKind::Function) return;
    u32 at = 0;
    for (u32 arg = p->nodes.data[callee].next; arg != 0 && at < function.c; arg = p->nodes.data[arg].next, ++at) check_constant_conversion(w, arg, s->type_lists.data[function.b + at]);
}

// "o << d" and "o += d" where the operator is a function: what stands beside it goes into the parameter.
static void check_operator_arguments(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    u32 decl = 0;
    u32 inst = 0;
    if (!(s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull)) || n.first == 0 || n.last == 0 || n.first == n.last || !own_code(p, n.tok) || !body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count || body_operator_reversed(w->t, node)) return;
    const QualType made = decl_type(s, decl, inst);
    const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
    const u32 right = unparenthesized(p, n.last);
    if (function.kind != TypeKind::Function || function.c == 0 || function.c > 2 || right == 0) return;
    check_number_value(w, right, s->type_lists.data[function.b + function.c - 1]);
    const u32 left = unparenthesized(p, n.first);
    if (function.c == 2 && left != 0) check_number_value(w, left, s->type_lists.data[function.b]);
}

// "x && 5": the right side is a constant, and neither is a truth value.
void check_logical_constant(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreConstantLogicalOperand) || !written_here(p, n.tok) || n.first == 0 || n.last == 0) return;
    const u32 right = unparenthesized(p, n.last);
    if (right == 0) return;
    const Type left_type = value_type(w, n.first);
    const Type right_type = value_type(w, right);
    auto whole = [](const Type& t) { return t.kind == TypeKind::Builtin && builtin_is_integer(t.builtin); };
    if (!whole(left_type) || left_type.builtin == Builtin::Bool || !whole(right_type)) return;
    Value value = {};
    Why why = Why::None;
    if (!eval_node(s, right, w->t->env, &value, &why)) return;
    // (C: a comparison is an "int" too, so only a constant that is no truth value says it.)
    const bool plain = !p->lang_c && right_type.builtin != Builtin::Bool && written_here(p, p->nodes.data[right].tok);
    if (plain || (value.bits != 0 && value.bits != 1)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::LogicalOfConstant);
}

}  // namespace

// Whether member `field` is a bit-field with no name, not an unnamed union or class.
bool unnamed_bitfield(Sema* s, u32 field) {
    if (s->p->decls.data[field].name != 0) return false;
    const QualType type = decl_type(s, field, 0);
    return type != 0 && !is_unresolved(s, type) && canonical_type(s, type).kind != TypeKind::Record;
}

namespace {

// "B x = {8};" and "B x = {.b = 8};": the constants a list puts into bit-fields.
static void check_listed_bitfields(BugWalk* w, u32 list, QualType type, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (depth > 8 || list == 0 || type == 0 || is_unresolved(s, type)) return;
    const Node& n = p->nodes.data[list];
    if (n.kind != NodeKind::InitList || !own_code(p, n.tok)) return;
    const Type object = canonical_type(s, type);
    if (object.kind == TypeKind::Array) {
        for (u32 item = n.first; item != 0; item = p->nodes.data[item].next) {
            check_listed_bitfields(w, item, object.a, depth + 1);
            check_writable_string(w, item, object.a);
        }
        return;
    }
    if (object.kind != TypeKind::Record || object.a == 0 || object.a >= p->decls.count) return;
    if (!class_is_aggregate(s, type)) {
        check_constructed_arguments(w, type, list, n.first, true);  // ("K k{"x"}": a constructor's arguments)
        return;
    }
    // (A list for each base comes before the members'.)
    u32 item = n.first;
    u32 def = 0;
    u32 env = 0;
    const BaseSpec* bases = nullptr;
    u32 count = 0;
    Why why = Why::None;
    if (has_bases(s, object.a)) {
        if (!class_pattern(s, object.a, object.d, &def, &env, &why) || !class_bases(s, def, env, &bases, &count, &why)) return;
        for (u32 i = 0; i < count && item != 0; ++i, item = p->nodes.data[item].next) {
            if (p->nodes.data[item].kind != NodeKind::InitList) return;
            check_listed_bitfields(w, item, type_record(s, bases[i].decl, bases[i].inst), depth + 1);
        }
    }
    u32 field = p->decls.data[object.a].first_child;
    for (; item != 0; item = p->nodes.data[item].next) {
        const Node& given = p->nodes.data[item];
        u32 value = item;
        if (given.kind == NodeKind::Designator) {
            // (".name = value": the member of that name.)
            const PpToken name = tok_at(s, given.tok);
            if (name.kind != Tok::Identifier) return;
            value = given.last;
            for (field = p->decls.data[object.a].first_child; field != 0 && (p->decls.data[field].kind != DeclKind::Field || p->decls.data[field].name != name.ident);) field = p->decls.data[field].next;
        } else {
            while (field != 0 && (p->decls.data[field].kind != DeclKind::Field || unnamed_bitfield(s, field))) field = p->decls.data[field].next;
        }
        if (field == 0 || value == 0) return;
        const QualType member = decl_type(s, field, 0);
        if (member == 0 || is_unresolved(s, member)) return;
        if (p->nodes.data[value].kind == NodeKind::InitList) {
            check_listed_bitfields(w, value, member, depth + 1);
        } else {
            const TypeKind kind = canonical_type(s, member).kind;
            if (kind == TypeKind::Array || kind == TypeKind::Record) return;  // (braces left out: not followed)
            check_bitfield_member(w, field, value);
            check_writable_string(w, value, member);
        }
        field = p->decls.data[field].next;
    }
}

// A list that ends before the member `field`, which its text names.
void report_missing_member(Sema* s, u32 list, u32 field, DiagCode code) {
    const Str name = strtab_get(&s->p->pp->session->idents, StrId{s->p->decls.data[field].name});
    char text[128];  // plain-data-ok: the name between quotes
    if (name.len + 2 > sizeof(text)) {
        sema_report(s, closing_brace(s, list), DiagSeverity::Warning, code);
        return;
    }
    text[0] = '\'';
    std::memcpy(text + 1, name.data, name.len);
    text[name.len + 1] = '\'';
    sema_report_more(s, closing_brace(s, list), DiagSeverity::Warning, code, 0, Str{text, name.len + 2});
}

// "Agg a{&x.n, make()};" and "return {&local};": what a braced list gives the members of an aggregate, each a pointer, or
// where it is returned a reference, of its own. (A reference of a variable keeps its temporary alive.) False where the list
// is not one for an aggregate's members.
static bool check_aggregate_members(BugWalk* w, u32 list, QualType type, bool returned, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (depth > 8 || list == 0 || type == 0 || is_unresolved(s, type) || p->nodes.data[list].kind != NodeKind::InitList) return false;
    const Type object = canonical_type(s, type);
    if (object.kind != TypeKind::Record || object.a == 0 || object.a >= p->decls.count || (p->decls.data[object.a].flags & kDeclUnion) || !class_is_aggregate(s, type) || has_bases(s, object.a)) return false;
    u32 field = p->decls.data[object.a].first_child;
    for (u32 item = p->nodes.data[list].first; item != 0; item = p->nodes.data[item].next, field = p->decls.data[field].next) {
        while (field != 0 && (p->decls.data[field].kind != DeclKind::Field || unnamed_bitfield(s, field))) field = p->decls.data[field].next;
        const NodeKind written = p->nodes.data[item].kind;
        if (field == 0 || written == NodeKind::Designator || written == NodeKind::Pack) break;
        const QualType member = decl_type(s, field, 0);
        if (member == 0 || is_unresolved(s, member)) break;
        const TypeKind kind = canonical_type(s, member).kind;
        if (written == NodeKind::InitList && kind == TypeKind::Record) {
            check_aggregate_members(w, item, member, returned, depth + 1);
            continue;
        }
        // (A list whose inner braces are left out is followed no further.)
        if (kind == TypeKind::Array || (kind == TypeKind::Record && value_type(w, item).kind != TypeKind::Record)) break;
        if (returned) {
            const QualType result = w->result;
            w->result = member;
            check_returned_address(w, item);
            w->result = result;
        } else if (kind == TypeKind::Pointer || kind == TypeKind::Record) {
            check_dangling(w, item, member);
        }
    }
    return true;
}

// With -Wno-c++11-narrowing a list's narrowing is no error, and clang says of it what it says of any conversion:
// "int x{u};", "S s = {u, i};".
static void check_listed_values(BugWalk* w, u32 list, QualType type) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (list == 0 || type == 0 || is_unresolved(s, type)) return;
    const Node& n = p->nodes.data[list];
    if (n.kind != NodeKind::InitList || n.first == 0 || !own_code(p, n.tok)) return;
    const Type object = canonical_type(s, type);
    const auto put = [&](u32 item, QualType to) {
        const NodeKind kind = p->nodes.data[item].kind;
        if (kind == NodeKind::InitList) check_listed_values(w, item, to);
        if (kind == NodeKind::InitList || kind == NodeKind::Designator || kind == NodeKind::Pack) return;
        // (But of an integer given to a floating-point number, "float f = {n};", it says nothing in a list.)
        const Type given = value_type(w, item);
        if (floating_rank(canonical_type(s, to)) != 0 && (given.kind == TypeKind::Enum || (given.kind == TypeKind::Builtin && builtin_is_integer(given.builtin)))) return;
        check_constant_conversion(w, item, to);
    };
    if (object.kind == TypeKind::Builtin || object.kind == TypeKind::Enum) {
        if (n.first == n.last) put(n.first, type);
        return;
    }
    if (object.kind == TypeKind::Array) {
        for (u32 item = n.first; object.a != 0 && item != 0; item = p->nodes.data[item].next) put(item, object.a);
        return;
    }
    // (A class with constructors is looked at where its constructor is chosen; one with bases is left.)
    if (object.kind != TypeKind::Record || object.a == 0 || object.a >= p->decls.count || (p->decls.data[object.a].flags & kDeclUnion) || has_bases(s, object.a) || !class_is_aggregate(s, type)) return;
    u32 field = p->decls.data[object.a].first_child;
    for (u32 item = n.first; item != 0; item = p->nodes.data[item].next, field = p->decls.data[field].next) {
        while (field != 0 && (p->decls.data[field].kind != DeclKind::Field || unnamed_bitfield(s, field))) field = p->decls.data[field].next;
        const NodeKind written = p->nodes.data[item].kind;
        if (field == 0 || written == NodeKind::Designator || written == NodeKind::Pack) return;
        const QualType member = decl_type(s, field, 0);
        if (member == 0 || is_unresolved(s, member)) return;
        const TypeKind kind = canonical_type(s, member).kind;
        // (Braces left out are followed no further.)
        if (written != NodeKind::InitList && (kind == TypeKind::Array || kind == TypeKind::Record)) return;
        put(item, member);
    }
}

void check_listed(BugWalk* w, u32 list, QualType type) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if ((s->options.warnings.words[0] & (kWarnBitfieldConstant | kWarnSingleBitfieldConstant)) || (s->options.warnings.words[1] & kMoreWritableStrings)) check_listed_bitfields(w, list, type, 0);
    if ((s->options.warnings.words[0] & kWarnNarrowingOff) && (s->options.warnings.words[2] & kThirdConversions)) check_listed_values(w, list, type);
    if (!(s->options.warnings.words[1] & (kMoreMissingFieldInitializers | kMoreMissingDesignated | kMoreMissingBraces)) || list == 0 || type == 0 || is_unresolved(s, type)) return;
    const Node& n = p->nodes.data[list];
    if (n.kind != NodeKind::InitList || n.first == 0 || !written_here(p, n.tok)) return;
    const Type object = canonical_type(s, type);
    if (object.kind == TypeKind::Array) {
        for (u32 item = n.first; object.a != 0 && !is_unresolved(s, object.a) && item != 0; item = p->nodes.data[item].next) {
            if (p->nodes.data[item].kind == NodeKind::InitList && canonical_type(s, object.a).kind != TypeKind::Array) check_listed(w, item, object.a);
        }
        if (object.a == 0 || is_unresolved(s, object.a) || canonical_type(s, object.a).kind != TypeKind::Array || !(s->options.warnings.words[1] & kMoreMissingBraces)) return;
        // ("{0}" is how one says all of it is 0.)
        const u32 only = unparenthesized(p, n.first);
        if (p->lang_c && n.first == n.last && p->nodes.data[only].kind == NodeKind::Number && value_type(w, only).kind == TypeKind::Builtin) {
            Value value = {};
            Why why = Why::None;
            if (eval_node(s, only, w->t->env, &value, &why) && value.bits == 0) return;
        }
        const Type element = canonical_type(s, canonical_type(s, object.a).a);
        if (element.kind != TypeKind::Builtin || (element.kind == TypeKind::Builtin && element.builtin >= Builtin::Char && element.builtin <= Builtin::Char32)) return;
        for (u32 item = n.first; item != 0; item = p->nodes.data[item].next) {
            const NodeKind kind = p->nodes.data[item].kind;
            if (kind == NodeKind::Number) {
                sema_report(s, p->nodes.data[item].tok, DiagSeverity::Warning, DiagCode::MissingBraces);
                return;
            }
            if (kind != NodeKind::InitList) return;
        }
        return;
    }
    // ("C x{{1}}" of a class with constructors: the lists are its constructor's.)
    if (object.kind == TypeKind::Record && object.a != 0 && object.a < p->decls.count && !class_is_aggregate(s, type)) {
        check_listed_constructed(w, type, list, n.first, true);
        return;
    }
    if (object.kind != TypeKind::Record || !(s->options.warnings.words[1] & (kMoreMissingFieldInitializers | kMoreMissingDesignated)) || object.a == 0 || object.a >= p->decls.count || (p->decls.data[object.a].flags & kDeclUnion) || has_bases(s, object.a) || !class_is_aggregate(s, type)) return;
    // (C: "{0}" is how all of an object is zeroed.)
    u64 zero = 1;
    if (p->lang_c && p->nodes.data[n.first].next == 0 && integer_literal(w, n.first, &zero) && zero == 0) return;
    // (C: clang says nothing of a list that names members. The tree may hold it put in the members' order.)
    if (p->lang_c && tok_is(s, n.tok + 1, Tok::Period)) return;
    u32 field = p->decls.data[object.a].first_child;
    // ("{.a = 1}": every member that no name is given to, and that has no value of its own.)
    if (p->nodes.data[n.first].kind == NodeKind::Designator) {
        for (; field != 0; field = p->decls.data[field].next) {
            const Decl& d = p->decls.data[field];
            if (d.kind != DeclKind::Field || d.init != 0) continue;
            if (d.name == 0) return;
            bool named = false;
            for (u32 item = n.first; item != 0 && !named; item = p->nodes.data[item].next) {
                if (p->nodes.data[item].kind != NodeKind::Designator) return;
                named = tok_at(s, p->nodes.data[item].tok).kind != Tok::Identifier || tok_at(s, p->nodes.data[item].tok).ident == d.name;
            }
            if (named) continue;
            if (s->options.warnings.words[1] & kMoreMissingDesignated) report_missing_member(s, list, field, DiagCode::MissingDesignatedInitializer);
            return;
        }
        return;
    }
    for (u32 item = n.first; item != 0; item = p->nodes.data[item].next, field = p->decls.data[field].next) {
        // (A bit-field with no name is given nothing.)
        while (field != 0 && (p->decls.data[field].kind != DeclKind::Field || unnamed_bitfield(s, field))) field = p->decls.data[field].next;
        const NodeKind written = p->nodes.data[item].kind;
        if (field == 0 || written == NodeKind::Designator || written == NodeKind::Pack) return;
        const QualType member = decl_type(s, field, 0);
        if (member == 0 || is_unresolved(s, member)) return;
        const TypeKind kind = canonical_type(s, member).kind;
        // (A list within fills one member; one whose braces are left out is followed no further.)
        if (written == NodeKind::InitList) check_listed(w, item, member);
        else if (kind == TypeKind::Array || (kind == TypeKind::Record && !fills_one_member(w, item, member))) return;
    }
    for (; field != 0; field = p->decls.data[field].next) {
        const Decl& d = p->decls.data[field];
        if (d.kind != DeclKind::Field || d.name == 0 || d.init != 0) continue;
        const QualType member = decl_type(s, field, 0);
        if (member == 0 || is_unresolved(s, member)) return;
        const Type t = canonical_type(s, member);
        if (t.kind == TypeKind::Array && (t.flags & kTypeIncomplete)) continue;
        if (s->options.warnings.words[1] & kMoreMissingFieldInitializers) report_missing_member(s, list, field, DiagCode::MissingFieldInitializer);
        return;
    }
}

// The class a handler takes, through a reference or a pointer, which `pointer` says; 0 if it is none.
u32 handled_class(BugWalk* w, const Node& handler, bool* pointer, u32* inst) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (handler.first == handler.last || handler.first == 0 || p->nodes.data[handler.first].kind != NodeKind::DeclStmt) return 0;
    const u32 decl = p->nodes.data[handler.first].ref;
    QualType type = decl < p->decls.count ? decl_type(s, decl, 0) : 0;
    if (type == 0 || is_unresolved(s, type)) return 0;
    Type t = canonical_type(s, type);
    const bool reference = t.kind == TypeKind::LValueRef;
    if (reference) t = canonical_type(s, t.a);
    *pointer = !reference && t.kind == TypeKind::Pointer;
    if (*pointer) t = canonical_type(s, t.a);
    if (t.kind != TypeKind::Record) return 0;
    *inst = t.d;
    return t.a;
}

// What a handler takes, without a reference, or the "const" of an object it holds itself; 0 where that is not known.
QualType handled_type(BugWalk* w, const Node& handler) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (handler.kind != NodeKind::Handler || handler.first == handler.last || handler.first == 0 || p->nodes.data[handler.first].kind != NodeKind::DeclStmt) return 0;
    const u32 decl = p->nodes.data[handler.first].ref;
    QualType type = decl < p->decls.count ? decl_type(s, decl, 0) : 0;
    if (type == 0 || is_unresolved(s, type)) return 0;
    const Type t = canonical_type(s, type);
    if (t.kind == TypeKind::LValueRef) return is_unresolved(s, t.a) ? 0 : canonical(s, t.a);
    return canonical(s, type) & ~kQualMask;
}

void check_handlers(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreExceptions)) return;
    for (u32 later = n.first; later != 0; later = p->nodes.data[later].next) {
        const Node& handler = p->nodes.data[later];
        bool pointer = false;
        u32 inst = 0;
        const u32 found = handler.kind == NodeKind::Handler ? handled_class(w, handler, &pointer, &inst) : 0;
        const QualType type = handled_type(w, handler);
        for (u32 earlier = n.first; type != 0 && earlier != later; earlier = p->nodes.data[earlier].next) {
            const Node& other = p->nodes.data[earlier];
            bool other_pointer = false;
            u32 other_inst = 0;
            if (handled_type(w, other) == type) {
                sema_report(s, handler.tok, DiagSeverity::Warning, DiagCode::HandlerOfBaseFirst);
                break;
            }
            const u32 base = found != 0 && other.kind == NodeKind::Handler ? handled_class(w, other, &other_pointer, &other_inst) : 0;
            bool derived = false;
            Why why = Why::None;
            if (base != 0 && base != found && pointer == other_pointer && is_base_of(s, Entity{base, other_inst}, Entity{found, inst}, &derived, &why, 0) && derived &&
                !base_conversion_barred(s, Entity{found, inst}, Entity{base, other_inst})) {
                sema_report(s, handler.tok, DiagSeverity::Warning, DiagCode::HandlerOfBaseFirst);
                break;
            }
        }
    }
}

// "a = a;" of a class, whose own operator is run.
void check_self_assignment_of_class(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & (kWarnSelfAssign | kWarnSelfAssignField)) || !tok_is(s, n.tok, Tok::Equal) || !written_here(p, n.tok) || n.first == 0 || n.last == 0) return;
    const u32 named = assigned_side(w, unparenthesized(p, n.first));
    if (named == 0 || named != assigned_side(w, unparenthesized(p, n.last)) || named >= p->decls.count) return;
    const DeclKind kind = p->decls.data[named].kind;
    if (kind != DeclKind::Var && kind != DeclKind::Param && kind != DeclKind::Field) return;
    if (!(s->options.warnings.words[0] & (kind == DeclKind::Field ? kWarnSelfAssignField : kWarnSelfAssign))) return;
    QualType type = decl_type(s, named, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type held = canonical_type(s, type);
    if (held.kind == TypeKind::LValueRef || held.kind == TypeKind::RValueRef) type = held.a;
    if (is_unresolved(s, type) || (canonical(s, type) & kQualVolatile) || canonical_type(s, type).kind != TypeKind::Record) return;
    sema_report(s, n.tok, DiagSeverity::Warning, kind == DeclKind::Field ? DiagCode::SelfAssignField : DiagCode::SelfAssignOverloaded);
}

// A constructor's parameter that has a member's name, assigned or stepped in the body.
void check_changed_parameter(BugWalk* w, u32 target, u32 at) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnShadow) || w->lambda != 0 || p->decls.data[w->function].name != kNameConstructor) return;
    target = unparenthesized(p, target);
    if (target == 0 || p->nodes.data[target].kind != NodeKind::Name) return;
    const u32 ref = p->nodes.data[target].ref;
    if (ref == 0 || ref >= p->decls.count || p->decls.data[ref].kind != DeclKind::Param || p->decls.data[ref].name == 0) return;
    const Scope& home = p->scopes.data[p->decls.data[w->function].scope];
    for (u32 field = home.owner != 0 ? p->decls.data[home.owner].first_child : 0; field != 0; field = p->decls.data[field].next) {
        const Decl& d = p->decls.data[field];
        if (d.kind == DeclKind::Field && d.name == p->decls.data[ref].name) {
            // (Once for each.)
            for (u32& said : w->changed) {
                if (said == ref) return;
                if (said == 0) {
                    said = ref;
                    break;
                }
            }
            sema_report(s, at, DiagSeverity::Warning, DiagCode::ShadowedFieldChanged);
            return;
        }
    }
}

// "throw" in a function that says it throws nothing, with no "try" around it. (Nor in a handler, of which clang says nothing.)
void check_throw(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreExceptions) || w->lambda != 0 || w->tries != 0 || w->unreached || !written_here(p, n.tok)) return;
    const QualType type = decl_type(s, w->function, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    const Type function = canonical_type(s, type);
    // (What a coroutine's body throws, its promise's unhandled_exception takes.)
    if (function.kind == TypeKind::Function && (function.flags & kTypeNoexcept) && !is_coroutine(s, p->decls.data[w->function].init)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::ThrowFromNoexcept);
}

// What is tested for truth and cannot be false: "&x", a function, an array, "this".
// `compared`: it is set against null instead, "&x == nullptr".
void check_truth(BugWalk* w, u32 node, bool compared) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0) return;
    if (compared) {
        if (!(s->options.warnings.words[2] & (kThirdPointerCompare | kThirdUndefinedCompare))) return;
    } else if (!(s->options.warnings.words[1] & (kMorePointerBool | kMoreUndefinedBool)) && !(s->options.warnings.words[2] & kThirdStringConversion)) {
        return;
    }
    node = unparenthesized(p, node);
    if (node == 0) return;
    const Node& n = p->nodes.data[node];
    // (A string is told of in a macro of the program's too: the check(!"...") of an assertion that always fails.)
    if (n.kind == NodeKind::String ? !own_code(p, n.tok) : !written_here(p, n.tok)) return;
    if (n.kind == NodeKind::String) {
        if (!compared && (s->options.warnings.words[2] & kThirdStringConversion)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::StringConvertedToBool);
        return;
    }
    if (!compared && !(s->options.warnings.words[1] & (kMorePointerBool | kMoreUndefinedBool))) return;
    if (n.kind == NodeKind::This) {
        sema_report(s, n.tok, DiagSeverity::Warning, compared ? DiagCode::ThisComparedToNull : DiagCode::ThisAlwaysTrue);
        return;
    }
    const bool address = n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Amp);
    if (!address && n.kind != NodeKind::Name && n.kind != NodeKind::Member) return;
    const u32 named = address ? unparenthesized(p, n.first) : node;
    if (named == 0) return;
    const Node& operand = p->nodes.data[named];
    u32 decl = 0;
    u32 inst = 0;
    if (operand.kind == NodeKind::Name) {
        decl = operand.ref;
    } else if (operand.kind == NodeKind::Member) {
        if (!body_member(w->t, named, &decl, &inst)) return;
    } else {
        return;
    }
    if (decl == 0 || decl >= p->decls.count) return;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var && d.kind != DeclKind::Param && d.kind != DeclKind::Field && d.kind != DeclKind::Function) return;
    // (One that is weak may be nowhere.)
    if (expr_says_weak(s, decl)) return;
    TypeKind kind = TypeKind::Function;
    if (d.kind != DeclKind::Function) {
        const QualType type = decl_type(s, decl, inst);
        if (type == 0 || is_unresolved(s, type)) return;
        kind = canonical_type(s, type).kind;
    }
    const bool reference = kind == TypeKind::LValueRef || kind == TypeKind::RValueRef;
    if (address) {
        if (d.kind == DeclKind::Function) return;  // ("&f" is how one says it is meant.)
        if (d.kind == DeclKind::Field && operand.kind == NodeKind::Name && value_type(w, node).kind != TypeKind::Pointer) return;  // ("&S::m", a pointer to member)
        if (compared && (kind == TypeKind::Record || kind == TypeKind::Enum || reference)) {
            // (A class can have an "operator&" of its own, which gives what it likes.)
            u32 chosen = 0;
            u32 chosen_inst = 0;
            if (body_chosen(w->t, node, &chosen, &chosen_inst) && chosen != 0) return;
        }
        const DiagCode code = reference ? (compared ? DiagCode::ReferenceComparedToNull : DiagCode::ReferenceAlwaysTrue) : compared ? DiagCode::AddressComparedToNull : DiagCode::AddressAlwaysTrue;
        sema_report(s, n.tok, DiagSeverity::Warning, code);
    } else if (kind == TypeKind::Function || (kind == TypeKind::Array && d.kind != DeclKind::Param)) {
        sema_report(s, n.tok, DiagSeverity::Warning, compared ? DiagCode::AddressComparedToNull : DiagCode::AddressAlwaysTrue);
    }
}

// "if (f)", "!f" and "f && b" of a floating "f".
static void check_floating_truth(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0 || !(s->options.warnings.words[2] & kThirdFloatToInt) || p->lang_c || p->nodes.data[node].kind == NodeKind::DeclStmt || !own_code(p, p->nodes.data[node].tok)) return;
    if (floating_rank(value_type(w, node)) != 0) sema_report(s, p->nodes.data[node].tok, DiagSeverity::Warning, DiagCode::FloatToInteger);
}

// "x + ok ? 1 : 2", which adds before it chooses: the operator's right side reads as the question (-Wparentheses).
void check_conditional_precedence(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnParentheses) || n.first == 0 || !own_code(p, n.tok)) return;
    const Node& condition = p->nodes.data[n.first];
    if (condition.kind != NodeKind::Binary) return;
    const Tok op = static_cast<Tok>(condition.op);
    if (op != Tok::Plus && op != Tok::Minus && op != Tok::Star && op != Tok::Slash && op != Tok::Percent && op != Tok::LessLess && op != Tok::GreaterGreater && op != Tok::Amp && op != Tok::Pipe) return;
    const u32 right = unparenthesized(p, condition.last);
    const Type type = value_type(w, right);
    const Node& last = p->nodes.data[right];
    const bool asks = (type.kind == TypeKind::Builtin && type.builtin == Builtin::Bool) || type.kind == TypeKind::Pointer ||
                      (last.kind == NodeKind::Unary && tok_is(s, last.tok, Tok::Exclaim)) ||
                      (last.kind == NodeKind::Binary && (is_comparison(static_cast<Tok>(last.op)) || static_cast<Tok>(last.op) == Tok::AmpAmp || static_cast<Tok>(last.op) == Tok::PipePipe));
    if (asks) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::ConditionalPrecedence);
}

// The places of `n` whose value is taken as true or false.
void check_truth_values(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::If: case NodeKind::While: case NodeKind::Do: case NodeKind::For: {
            if (n.kind == NodeKind::If && n.op != 0) return;
            u32 condition = n.first;
            if (n.kind == NodeKind::Do) condition = n.last;
            else if (n.kind == NodeKind::For) condition = p->nodes.data[n.first].next;
            else if (n.kind == NodeKind::If ? (n.reserved & 1) != 0 : n.reserved != 0) condition = p->nodes.data[condition].next;
            check_truth(w, condition);
            check_floating_truth(w, condition);
            break;
        }
        case NodeKind::Conditional:
            check_zero_operands(w, node);
            // ("&a ?: b" gives the address itself.)
            if (w->s->p->nodes.data[n.first].next != n.last) check_truth(w, n.first);
            check_floating_truth(w, n.first); check_constant_beside_float(w, node); check_conditional_precedence(w, n);
            if (w->s->options.warnings.words[1] & (kMoreEnumCompareConditional | kMoreAnonEnumConversion)) {
                const u32 then = w->s->p->nodes.data[n.first].next;
                if (then != 0 && then != n.last) check_enum_mix(w->s, n.tok, body_expr(w->t, then), body_expr(w->t, n.last), false, true);
            }
            break;
        case NodeKind::Unary:
            if (tok_is(s, n.tok, Tok::Exclaim)) {
                check_truth(w, n.first);
                check_floating_truth(w, n.first);
            }
            break;
        case NodeKind::Binary:
            if (tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe)) {
                // (A literal beside "&&" is how a message is written: "assert(x && "why")".)
                const bool message = tok_is(s, n.tok, Tok::AmpAmp);
                if (!message || p->nodes.data[unparenthesized(p, n.first)].kind != NodeKind::String) check_truth(w, n.first);
                if (!message || p->nodes.data[unparenthesized(p, n.last)].kind != NodeKind::String) check_truth(w, n.last);
                check_floating_truth(w, n.first);
                check_floating_truth(w, n.last);
            }
            break;
        default: break;
    }
}

// Whether the condition at `node` is of plain variables of the function's and numbers, which it puts in `vars`.
bool plain_condition(BugWalk* w, u32 node, u32* vars, u32* count, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 32) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Name: {
            if (n.ref == 0 || local_of(w, node, 0) != n.ref) return false;
            const QualType type = decl_type(s, n.ref, 0);
            if (type == 0 || is_unresolved(s, type) || (canonical(s, type) & kQualVolatile)) return false;
            const TypeKind kind = canonical_type(s, type).kind;
            if (kind != TypeKind::Builtin && kind != TypeKind::Pointer && kind != TypeKind::Enum) return false;
            for (u32 i = 0; i < *count; ++i) {
                if (vars[i] == n.ref) return true;
            }
            if (*count == 4) return false;
            vars[(*count)++] = n.ref;
            return true;
        }
        case NodeKind::Number: case NodeKind::Char: case NodeKind::Bool: case NodeKind::Nullptr: return true;
        case NodeKind::Paren: return plain_condition(w, n.first, vars, count, depth + 1);
        case NodeKind::CStyleCast: case NodeKind::NamedCast: return plain_condition(w, n.last, vars, count, depth + 1);
        case NodeKind::Unary: return !tok_is(s, n.tok, Tok::Star) && plain_condition(w, n.first, vars, count, depth + 1);
        case NodeKind::Postfix: return plain_condition(w, n.first, vars, count, depth + 1);
        case NodeKind::Binary: case NodeKind::Assign: return plain_condition(w, n.first, vars, count, depth + 1) && plain_condition(w, n.last, vars, count, depth + 1);
        case NodeKind::Conditional: {
            const u32 then = p->nodes.data[n.first].next;
            return then != n.last && plain_condition(w, n.first, vars, count, depth + 1) && plain_condition(w, then, vars, count, depth + 1) && plain_condition(w, n.last, vars, count, depth + 1);
        }
        default: return false;
    }
}

// Whether anything in `node` leaves the loop, or may change one of `vars`: any use that is not plainly a read of its
// value. `read`: whether the node's own value is read.
bool loop_may_change(BugWalk* w, u32 node, const u32* vars, u32 count, bool read, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0) return false;
    if (depth > 100) return true;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Return: case NodeKind::Break: case NodeKind::Goto: case NodeKind::Asm: return true;
        case NodeKind::Lambda: {
            // (What a lambda copies it cannot change; one that names "&" may have any of them.)
            u32 open = 0;
            for (u32 t = n.tok, steps = 0; t < p->toks.count && steps < 256; ++t, ++steps) {
                if (tok_is(s, t, Tok::LSquare)) ++open;
                else if (tok_is(s, t, Tok::RSquare) && --open == 0) return false;
                else if (tok_is(s, t, Tok::Amp)) return true;
            }
            return true;
        }
        case NodeKind::Call: {
            u32 decl = 0;
            u32 inst = 0;
            if (n.first == 0 || !body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count) break;
            const QualType made = decl_type(s, decl, inst);
            const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
            if (function.kind != TypeKind::Function) break;
            if (loop_may_change(w, n.first, vars, count, false, depth + 1)) return true;
            u32 at = 0;
            for (u32 arg = p->nodes.data[n.first].next; arg != 0; arg = p->nodes.data[arg].next, ++at) {
                // (What a parameter takes by value is only read.)
                const QualType param = at < function.c ? s->type_lists.data[function.b + at] : 0;
                const TypeKind kind = param != 0 && !is_unresolved(s, param) ? canonical_type(s, param).kind : TypeKind::None;
                if (loop_may_change(w, arg, vars, count, kind == TypeKind::Builtin || kind == TypeKind::Enum || kind == TypeKind::Pointer, depth + 1)) return true;
            }
            return false;
        }
        case NodeKind::Sizeof: case NodeKind::Noexcept: case NodeKind::Type: return false;
        case NodeKind::Name:
            for (u32 i = 0; i < count; ++i) {
                if (vars[i] == n.ref) return !read;
            }
            return false;
        case NodeKind::Paren: return loop_may_change(w, n.first, vars, count, read, depth + 1);
        case NodeKind::Binary:
            if (tok_is(s, n.tok, Tok::Comma)) break;
            return loop_may_change(w, n.first, vars, count, built_in_operator(w, node), depth + 1) || loop_may_change(w, n.last, vars, count, built_in_operator(w, node), depth + 1);
        case NodeKind::Unary:
            return loop_may_change(w, n.first, vars, count, tok_is(s, n.tok, Tok::Minus) || tok_is(s, n.tok, Tok::Exclaim) || tok_is(s, n.tok, Tok::Tilde) || tok_is(s, n.tok, Tok::Star), depth + 1);
        case NodeKind::Subscript:
            if (value_type(w, n.first).kind == TypeKind::Record) break;
            return loop_may_change(w, n.first, vars, count, true, depth + 1) || loop_may_change(w, n.last, vars, count, true, depth + 1);
        case NodeKind::DeclStmt:
            for (u32 x = n.ref; x < n.extra && x < p->decls.count; ++x) {
                const Decl& v = p->decls.data[x];
                if (v.kind != DeclKind::Var || v.parent != n.last || v.init == 0) continue;
                const QualType type = decl_type(s, x, 0);
                const TypeKind kind = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type).kind : TypeKind::None;
                if (loop_may_change(w, v.init, vars, count, kind == TypeKind::Builtin || kind == TypeKind::Enum, depth + 1)) return true;
            }
            return false;
        default: break;
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (loop_may_change(w, child, vars, count, false, depth + 1)) return true;
        if (child == n.last) break;
    }
    return false;
}

// Whether a "continue" of this loop's is in `node`.
bool continues_this_loop(const Parser* p, u32 node, u32 depth) {
    if (node == 0 || depth > 100) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Continue) return true;
    if (n.kind == NodeKind::While || n.kind == NodeKind::Do || n.kind == NodeKind::For || n.kind == NodeKind::RangeFor || n.kind == NodeKind::Lambda) return false;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (continues_this_loop(p, child, depth + 1)) return true;
        if (child == n.last) break;
    }
    return false;
}

// What "++v", "v++", "--v" or "v--" at `node` steps, and which way; 0 if it is none of them.
u32 stepped_variable(BugWalk* w, u32 node, bool* up) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0) return 0;
    const Node& n = p->nodes.data[node];
    if ((n.kind != NodeKind::Unary && n.kind != NodeKind::Postfix) || n.first == 0) return 0;
    *up = tok_is(s, n.tok, Tok::PlusPlus);
    if (!*up && !tok_is(s, n.tok, Tok::MinusMinus)) return 0;
    const Node& operand = p->nodes.data[n.first];
    return operand.kind == NodeKind::Name ? operand.ref : 0;
}

// The token of the first name in `node` of the variable `decl`; 0 if none.
u32 first_name_of(const Parser* p, u32 node, u32 decl, u32 depth) {
    if (node == 0 || depth > 32) return 0;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Name) return n.ref == decl ? n.tok : 0;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (const u32 found = first_name_of(p, child, decl, depth + 1); found != 0) return found;
        if (child == n.last) break;
    }
    return 0;
}

void check_for_loop(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreForLoopAnalysis) || !written_here(p, n.tok)) return;
    const u32 condition = p->nodes.data[n.first].next;
    const u32 step = condition != 0 ? p->nodes.data[condition].next : 0;
    const u32 body = n.last;
    if (condition == 0 || step == 0 || body == 0) return;
    u32 vars[4] = {};
    u32 count = 0;
    if (p->nodes.data[condition].kind != NodeKind::None && plain_condition(w, condition, vars, &count, 0) && count != 0 && !loop_may_change(w, condition, vars, count, true, 0) &&
        !loop_may_change(w, step, vars, count, false, 0) && !loop_may_change(w, body, vars, count, false, 0)) {
        const u32 first = first_name_of(p, condition, vars[0], 0);
        sema_report(s, first != 0 ? first : p->nodes.data[condition].tok, DiagSeverity::Warning, DiagCode::LoopConditionNotModified);
    }
    const Node& block = p->nodes.data[body];
    if (block.kind != NodeKind::Compound || block.first == 0) return;
    u32 last = block.first;
    while (last != block.last && p->nodes.data[last].next != 0) last = p->nodes.data[last].next;
    bool up = false;
    bool last_up = false;
    const u32 stepped = stepped_variable(w, step, &up);
    if (stepped != 0 && stepped_variable(w, last, &last_up) == stepped && up == last_up && !continues_this_loop(p, body, 0)) {
        sema_report(s, p->nodes.data[last].tok, DiagSeverity::Warning, DiagCode::LoopSteppedTwice);
    }
}

// "(int*)i" of an integer smaller than a pointer, and "(int)p" the other way round.
void check_pointer_cast(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[node];
    if (!(s->options.warnings.words[1] & (kMoreIntToPointerCast | kMorePointerToIntCast)) || n.last == 0 || !own_code(p, n.tok)) return;
    const bool c_style = n.kind == NodeKind::CStyleCast;
    if (!c_style && kw_at(s, n.tok) != Kw::reinterpret_cast_) return;
    Expr made = {};
    const Type to = value_type(w, node, &made);
    // (A cast to a reference makes no integer.)
    if (made.category != kPrvalue) return;
    Expr given = {};
    const Type from = value_type(w, n.last, &given);
    bool is_signed = false;
    if (to.kind == TypeKind::Pointer && c_style && from.kind != TypeKind::Pointer) {
        // (An enum, a truth value and a constant are cast to a pointer in silence.)
        const u32 size = number_size(s, given.type, &is_signed);
        Value value = {};
        Why why = Why::None;
        if (size != 0 && size < 8 && (s->options.warnings.words[1] & kMoreIntToPointerCast) && !eval_node(s, n.last, w->t->env, &value, &why)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::IntegerToPointer);
        return;
    }
    if (to.kind == TypeKind::Builtin && (from.kind == TypeKind::Pointer || from.kind == TypeKind::Array)) {
        const u32 size = number_size(s, made.type, &is_signed);
        if (size != 0 && size < 8 && (s->options.warnings.words[1] & kMorePointerToIntCast)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::PointerToSmallerInteger);
    }
}

// Whether `decl` is a member function written "= 0".
bool is_pure_virtual(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.init != 0 || p->scopes.data[d.scope].kind != ScopeKind::Class) return false;
    u32 depth = 0;
    for (u32 t = d.tok, steps = 0; t + 2 < p->toks.count && steps < 256; ++t, ++steps) {
        if (tok_is(s, t, Tok::LParen)) ++depth;
        else if (tok_is(s, t, Tok::RParen)) --depth;
        else if (depth == 0 && (tok_is(s, t, Tok::Semi) || tok_is(s, t, Tok::LBrace))) return false;
        else if (depth == 0 && tok_is(s, t, Tok::Equal) && tok_is(s, t + 2, Tok::Semi)) return tok_at(s, t + 1).kind == Tok::Number;
    }
    return false;
}

// "f();" or "this->f();" of a pure virtual of the class, in its constructor or destructor.
void check_pure_call(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMorePureCall) || w->lambda != 0 || w->function == 0) return;
    const Decl& f = p->decls.data[w->function];
    if (f.name != kNameConstructor && f.name != kNameDestructor) return;
    const Node& n = p->nodes.data[node];
    if (n.first == 0 || !written_here(p, p->nodes.data[n.first].tok)) return;
    const Node& callee = p->nodes.data[n.first];
    const bool on_this = callee.kind == NodeKind::Member && callee.first != 0 && p->nodes.data[callee.first].kind == NodeKind::This;
    if (!on_this && (callee.kind != NodeKind::Name || tok_is(s, callee.tok - 1, Tok::ColonColon))) return;
    if (on_this && tok_is(s, callee.tok - 1, Tok::ColonColon)) return;
    u32 decl = 0;
    u32 inst = 0;
    if (!body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count || !is_pure_virtual(s, decl)) return;
    sema_report(s, callee.tok, DiagSeverity::Warning, DiagCode::PureVirtualCall);
}

// "move(x)" or "forward<T>(x)" where the function found is std's, by a using declaration or directive or by the
// argument's type.
void check_std_cast_call(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreUnqualifiedStdCast)) return;
    const Node& n = p->nodes.data[node];
    if (n.first == 0 || p->nodes.data[n.first].next == 0 || p->nodes.data[p->nodes.data[n.first].next].next != 0) return;
    const Node& callee = p->nodes.data[n.first];
    if (p->toks.data[callee.tok].kind != Tok::Identifier || !written_here(p, callee.tok) || tok_is(s, callee.tok - 1, Tok::ColonColon) || tok_is(s, callee.tok - 1, Tok::Period) || tok_is(s, callee.tok - 1, Tok::Arrow)) return;
    const Str name = ident_text(s, p->toks.data[callee.tok].ident);
    if (!str_eq(name, str_lit("move")) && !str_eq(name, str_lit("forward"))) return;
    u32 decl = 0;
    u32 inst = 0;
    if (!body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count || p->decls.data[decl].kind != DeclKind::Function || p->decls.data[decl].name != p->toks.data[callee.tok].ident) return;
    // (In namespace std, or in an inline namespace of it.)
    for (u32 sc = p->decls.data[decl].scope, steps = 0; sc > 1 && steps < 8; sc = p->scopes.data[sc].parent, ++steps) {
        const Scope& scope = p->scopes.data[sc];
        if (scope.kind == ScopeKind::Redirect || scope.kind == ScopeKind::TemplateParams) continue;
        if (scope.kind != ScopeKind::Namespace) return;
        const Decl& ns = p->decls.data[scope.owner];
        if (scope.parent <= 1) {
            if (ns.name != 0 && ns.name < kNameSpecial && str_eq(ident_text(s, ns.name), str_lit("std"))) sema_report(s, callee.tok, DiagSeverity::Warning, DiagCode::UnqualifiedStdCast);
            return;
        }
        if (!(ns.flags & kDeclInline)) return;
    }
}

// "*(int*)0" or "*(T*)nullptr" where it is read or written: not volatile.
void check_null_dereference(BugWalk* w, u32 value) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreNullDereference) || w->unreached || value == 0) return;
    const u32 node = unparenthesized(p, value);
    if (node == 0) return;
    const Node& n = p->nodes.data[node];
    if (n.kind != NodeKind::Unary || !tok_is(s, n.tok, Tok::Star) || !own_code(p, n.tok)) return;
    const Type object = value_type(w, node);
    const Expr made = body_expr(w->t, node);
    if (object.kind == TypeKind::None || (canonical(s, made.type) & kQualVolatile)) return;
    u32 under = unparenthesized(p, n.first);
    bool cast = false;
    while (under != 0 && (p->nodes.data[under].kind == NodeKind::CStyleCast || p->nodes.data[under].kind == NodeKind::NamedCast)) {
        cast = true;
        under = unparenthesized(p, p->nodes.data[under].last);
    }
    if (under == 0) return;
    const Node& zero = p->nodes.data[under];
    u64 number = 1;
    if (zero.kind == NodeKind::Nullptr || (cast && integer_literal(w, under, &number) && number == 0)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::NullDereference);
}

// The variable or member of "this" that `node` names, "v", "x" or "this->x", with storage of its own; 0 if it is none.
u32 named_object(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0 || depth > 16) return 0;
    const Node& n = p->nodes.data[node];
    u32 decl = 0;
    u32 inst = 0;
    if (n.kind == NodeKind::Member) {
        if (n.first == 0 || p->nodes.data[n.first].kind != NodeKind::This || !body_member(w->t, node, &decl, &inst)) return 0;
    } else if (n.kind == NodeKind::Name) {
        decl = n.ref;
    }
    if (decl == 0 || decl >= p->decls.count) return 0;
    const Decl& d = p->decls.data[decl];
    if (d.kind != DeclKind::Var && d.kind != DeclKind::Param && d.kind != DeclKind::Field) return 0;
    const QualType type = w->t->body_inst != 0 ? expr_decl_type(s, decl, w->t->body_inst) : decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return 0;
    const TypeKind kind = canonical_type(s, type).kind;
    return kind == TypeKind::LValueRef || kind == TypeKind::RValueRef ? 0 : decl;
}

// The variable "v++", "--v" or "v = x" at `node` or under it changes, evaluated for certain; 0 if none.
u32 modified_within(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 16) return 0;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Unary: case NodeKind::Postfix: {
            if ((tok_is(s, n.tok, Tok::PlusPlus) || tok_is(s, n.tok, Tok::MinusMinus)) && n.first != 0) {
                if (const u32 stepped = named_object(w, n.first, 0)) return stepped;
            }
            return modified_within(w, n.first, depth + 1);
        }
        case NodeKind::Paren: return modified_within(w, n.first, depth + 1);
        case NodeKind::Assign: return named_object(w, n.first, 0);
        case NodeKind::Binary:
            if (tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe) || tok_is(s, n.tok, Tok::Comma)) return 0;
            if (const u32 left = modified_within(w, n.first, depth + 1)) return left;
            return modified_within(w, n.last, depth + 1);
        default: return 0;
    }
}

// Whether the value of the variable `var` is used or changed at `node`, under built-in operators alone.
bool mentions_evaluated(BugWalk* w, u32 node, u32 var, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 16) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Name: return n.ref == var;
        case NodeKind::Member: return named_object(w, node, 0) == var;
        case NodeKind::Paren: case NodeKind::Unary: case NodeKind::Postfix:
            if (n.kind == NodeKind::Unary && tok_is(s, n.tok, Tok::Amp)) return false;
            return mentions_evaluated(w, n.first, var, depth + 1);
        case NodeKind::Binary:
            if (tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe) || tok_is(s, n.tok, Tok::Comma)) return false;
            return mentions_evaluated(w, n.first, var, depth + 1) || mentions_evaluated(w, n.last, var, depth + 1);
        case NodeKind::Subscript: return mentions_evaluated(w, n.first, var, depth + 1) || mentions_evaluated(w, n.last, var, depth + 1);
        default: return false;
    }
}

// "i++ + i": the two sides of an operator that orders neither.
void check_unsequenced(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreUnsequenced) || w->unreached || !own_code(p, n.tok)) return;
    const Tok op = static_cast<Tok>(n.op);
    const bool arithmetic = op == Tok::Plus || op == Tok::Minus || op == Tok::Star || op == Tok::Slash || op == Tok::Percent || op == Tok::Amp || op == Tok::Pipe || op == Tok::Caret ||
                            op == Tok::EqualEqual || op == Tok::ExclaimEqual || is_relational(op);
    if (!arithmetic) return;
    u32 var = modified_within(w, n.first, 0);
    u32 other = n.last;
    if (var == 0) {
        var = modified_within(w, n.last, 0);
        other = n.first;
    }
    if (var != 0 && mentions_evaluated(w, other, var, 0) && built_in_operator(w, static_cast<u32>(&n - p->nodes.data))) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::Unsequenced);
}

// "2 ^ 8" and "10 ^ 6", written in decimal.
void check_xor_as_power(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreXorAsPower) || static_cast<Tok>(n.op) != Tok::Caret || !written_here(p, n.tok)) return;
    const Node& left = p->nodes.data[n.first];
    // ("10 ^ -6" and "2 ^ +8" too; of 2 to a negative power clang says nothing.)
    const Node* power_node = &p->nodes.data[n.last];
    bool negative = false;
    if (power_node->kind == NodeKind::Unary && (tok_is(s, power_node->tok, Tok::Minus) || tok_is(s, power_node->tok, Tok::Plus)) && written_here(p, power_node->tok)) {
        negative = tok_is(s, power_node->tok, Tok::Minus);
        power_node = &p->nodes.data[power_node->first];
    }
    const Node& right = *power_node;
    if (left.kind != NodeKind::Number || right.kind != NodeKind::Number || !written_here(p, left.tok) || !written_here(p, right.tok)) return;
    const u64 mark = s->scratch.pos;
    const Str op = pp_spelling(p->pp, &s->scratch, p->toks.data[n.tok]);
    const Str base = pp_spelling(p->pp, &s->scratch, p->toks.data[left.tok]);
    const Str power = pp_spelling(p->pp, &s->scratch, p->toks.data[right.tok]);
    bool decimal = power.len > 0 && power.data[0] >= '0' && power.data[0] <= '9' && (power.len == 1 || power.data[0] != '0');
    for (u32 i = 0; i < power.len; ++i) decimal = decimal && power.data[i] >= '0' && power.data[i] <= '9';
    // (Past what 64 bits hold, clang says nothing of a power of 2.)
    u32 exponent = 0;
    for (u32 i = 0; decimal && i < power.len && exponent <= 64; ++i) exponent = exponent * 10 + static_cast<u32>(power.data[i] - '0');
    if (str_eq(op, str_lit("^")) && ((str_eq(base, str_lit("2")) && exponent <= 64 && (!negative || exponent == 0)) || str_eq(base, str_lit("10"))) && decimal) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::XorAsPower);
    s->scratch.pos = mark;
}

void check_negative_shift(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Tok op = static_cast<Tok>(n.op);
    if (!(s->options.warnings.words[1] & kMoreShiftCountNegative) || w->unreached || (op != Tok::LessLess && op != Tok::GreaterGreater && op != Tok::LessLessEqual && op != Tok::GreaterGreaterEqual) || !own_code(p, n.tok)) return;
    const u32 by = unparenthesized(p, n.last);
    const Node& count = p->nodes.data[by];
    if (count.kind != NodeKind::Unary || !tok_is(s, count.tok, Tok::Minus)) return;
    u64 value = 0;
    const Type left = value_type(w, n.first);
    if (left.kind == TypeKind::Builtin && builtin_is_integer(left.builtin) && integer_literal(w, count.first, &value) && value != 0) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::ShiftCountNegative);
}

// "memset(p, 32, 0)" and calls of the absolute value functions of C.
void check_library_call(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & (kMoreTransposedMemset | kMoreAbsoluteValue)) && !(s->options.warnings.words[2] & kThirdFreeNonheap)) return;
    const Node& n = p->nodes.data[node];
    if (n.first == 0 || !own_code(p, p->nodes.data[n.first].tok)) return;
    const Node& callee = p->nodes.data[n.first];
    if (callee.kind != NodeKind::Name || p->toks.data[callee.tok].kind != Tok::Identifier) return;
    const Str name = ident_text(s, p->toks.data[callee.tok].ident);
    const u32 first = callee.next;
    if (first == 0) return;
    if (str_eq(name, str_lit("free"))) {
        if (!(s->options.warnings.words[2] & kThirdFreeNonheap) || p->nodes.data[first].next != 0) return;
        u32 given = unparenthesized(p, first);
        const bool address = given != 0 && p->nodes.data[given].kind == NodeKind::Unary && tok_is(s, p->nodes.data[given].tok, Tok::Amp);
        if (address) given = unparenthesized(p, p->nodes.data[given].first);
        if (given == 0 || p->nodes.data[given].kind != NodeKind::Name) return;
        const u32 variable = p->nodes.data[given].ref;
        if (variable == 0 || variable >= p->decls.count || (p->decls.data[variable].kind != DeclKind::Var && p->decls.data[variable].kind != DeclKind::Param)) return;
        const QualType held = expr_decl_type(s, variable, w->t->body_inst);
        if (held == 0 || is_unresolved(s, held)) return;
        const TypeKind kind = canonical_type(s, held).kind;
        // ("&r" of a reference may be on the heap, and an array parameter is a pointer.)
        if (kind == TypeKind::LValueRef || kind == TypeKind::RValueRef) return;
        if (!address && (kind != TypeKind::Array || p->decls.data[variable].kind == DeclKind::Param)) return;
        u32 decl = 0;
        u32 inst = 0;
        if (!body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count || !(p->decls.data[decl].reserved & kDeclCLinkage)) return;
        sema_report(s, p->nodes.data[first].tok, DiagSeverity::Warning, DiagCode::FreeNotHeap);
        return;
    }
    if (str_eq(name, str_lit("memset"))) {
        const u32 second = p->nodes.data[first].next;
        const u32 third = second != 0 ? p->nodes.data[second].next : 0;
        if (!(s->options.warnings.words[1] & kMoreTransposedMemset) || w->unreached || third == 0 || p->nodes.data[third].next != 0) return;
        // (A size in parentheses or from a macro is meant.)
        const Node& bytes = p->nodes.data[third];
        u64 size = 1;
        if (bytes.kind != NodeKind::Number || !(written_here(p, bytes.tok) || parse_token_is_argument(p, bytes.tok)) || !integer_literal(w, third, &size) || size != 0) return;
        Value fill = {};
        Why why = Why::None;
        // (clang takes a number or a character that is 0 as meant, not "false".)
        if (p->nodes.data[second].kind == NodeKind::Bool || !eval_node(s, second, w->t->env, &fill, &why) || fill.bits != 0) sema_report(s, p->nodes.data[third].tok, DiagSeverity::Warning, DiagCode::TransposedMemset);
        return;
    }
    if (!(s->options.warnings.words[1] & kMoreAbsoluteValue) || p->nodes.data[first].next != 0) return;
    // ("std::abs(u)" of an unsigned has no effect either; its overloads take the other types as they are.)
    const bool of_std = tok_is(s, callee.tok - 1, Tok::ColonColon);
    if (of_std && (callee.tok < 2 || !str_eq(ident_text(s, tok_at(s, callee.tok - 2).ident), str_lit("std")))) return;
    const bool integer = str_eq(name, str_lit("abs")) || str_eq(name, str_lit("labs")) || str_eq(name, str_lit("llabs"));
    const bool floating = str_eq(name, str_lit("fabs")) || str_eq(name, str_lit("fabsf")) || str_eq(name, str_lit("fabsl"));
    if (!integer && !floating) return;
    u32 decl = 0;
    u32 inst = 0;
    if (!body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count || !(p->decls.data[decl].reserved & kDeclCLinkage)) return;  // (another function of the name is the program's own)
    const QualType made = decl_type(s, decl, inst);
    const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
    if (function.kind != TypeKind::Function || function.c != 1) return;
    const Type param = canonical_type(s, s->type_lists.data[function.b]);
    const Expr given = body_expr(w->t, first);
    const Type from = value_type(w, first);
    if (param.kind != TypeKind::Builtin || from.kind != TypeKind::Builtin) return;
    const bool from_integer = builtin_is_integer(from.builtin) && from.builtin != Builtin::Bool;
    const bool from_floating = from.builtin == Builtin::Float || from.builtin == Builtin::Double || from.builtin == Builtin::LongDouble;
    bool wrong = false;
    if (from_integer && !builtin_is_signed(from.builtin)) wrong = true;
    else if (of_std) wrong = false;
    else if (integer) wrong = from_floating || (from_integer && builtin_is_integer(param.builtin) && bytes_of(s, given.type) > builtin_size(param.builtin));
    else wrong = from_integer || (from_floating && builtin_size(from.builtin) > builtin_size(param.builtin));
    if (wrong) sema_report(s, callee.tok, DiagSeverity::Warning, DiagCode::AbsoluteValueWrong);
}

// Whether a "break" under `node` leaves the loop around it: one that no loop or "switch" under `node` takes.
bool breaks_from(const Parser* p, u32 node, u32 depth) {
    if (node == 0 || depth > 100) return false;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Break) return true;
    if (n.kind != NodeKind::Body && n.kind != NodeKind::Compound && n.kind != NodeKind::If && n.kind != NodeKind::Label && n.kind != NodeKind::Case && n.kind != NodeKind::Default) return false;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (breaks_from(p, child, depth + 1)) return true;
    }
    return false;
}

// Whether what follows the first child of `n`, a "?:", "&&", "||", "if" or loop, may not be reached.
bool has_branches(Sema* s, const Node& n) {
    return n.kind == NodeKind::Conditional || n.kind == NodeKind::If || n.kind == NodeKind::While || n.kind == NodeKind::For || n.kind == NodeKind::Switch ||
           (n.kind == NodeKind::Binary && (tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe)));
}

// Whether `node` is certainly no constant, told without evaluating it, which costs far more: a parameter, a local or member
// that is not "const", a call of a function that is not "constexpr", and what is computed from one of these.
bool never_constant(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 8) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Paren: return never_constant(w, n.first, depth + 1);
        case NodeKind::Unary: return tok_is(s, n.tok, Tok::Exclaim) && never_constant(w, n.first, depth + 1);
        case NodeKind::Binary:
            // (Of "&&" and "||" the left side is asked first.)
            return never_constant(w, n.first, depth + 1) || (!tok_is(s, n.tok, Tok::AmpAmp) && !tok_is(s, n.tok, Tok::PipePipe) && !tok_is(s, n.tok, Tok::Comma) && never_constant(w, n.last, depth + 1));
        case NodeKind::Name: {
            if (n.ref == 0 || n.ref >= p->decls.count) return false;
            const Decl& d = p->decls.data[n.ref];
            if (d.kind == DeclKind::Param) return true;
            if ((d.kind != DeclKind::Var && d.kind != DeclKind::Field) || (d.flags & kDeclTemplated) || has_specifier(s, n.ref, Kw::constexpr_) || has_specifier(s, n.ref, Kw::static_)) return false;
            const QualType type = decl_type(s, n.ref, 0);
            return type != 0 && !is_unresolved(s, type) && !(canonical(s, type) & kQualConst) && canonical_type(s, type).kind != TypeKind::LValueRef;
        }
        case NodeKind::Call: {
            u32 decl = 0;
            u32 inst = 0;
            if (!body_callee(w->t, node, &decl, &inst) || decl == 0 || decl >= p->decls.count) return false;
            const Decl& d = p->decls.data[decl];
            if (d.kind != DeclKind::Function || (d.flags & (kDeclLambda | kDeclTemplated | kDeclHidden)) || inst != 0) return false;
            const DeclSyntax* x = syntax_or_null(s, decl);
            return x != nullptr && !(x->extra & (kSyntaxDefaulted | kSyntaxImplicitC)) && !has_specifier(s, decl, Kw::constexpr_) && !has_specifier(s, decl, Kw::consteval_) && !has_specifier(s, decl, Kw::forceinline);
        }
        default: return false;
    }
}

constexpr int kNotConstant = -2;
constexpr int kConstantOfAnotherType = -3;

// Where `n` is an "if", "?:", "&&", "||" or "while" whose condition is a constant, that condition and what it is (0 or 1): which of
// what follows it is taken is then known. kNotConstant where the condition was asked and is no constant, -1 where it is for
// may_end_at to ask. (A condition is asked once: evaluating one is most of what these warnings cost.)
int chosen_branch(BugWalk* w, const Node& n, u32* condition) {
    *condition = 0;
    Sema* s = w->s;
    const Parser* p = s->p;
    const bool logical = n.kind == NodeKind::Binary && (tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe));
    if (n.kind != NodeKind::Conditional && n.kind != NodeKind::If && n.kind != NodeKind::While && !logical) return -1;
    u32 at = n.first;
    if (n.kind == NodeKind::If && (n.reserved & 1) && at != 0) at = p->nodes.data[at].next;
    if (at == 0) return -1;
    *condition = at;
    // ("if (const int k = 0)": what the variable is.)
    const u32 var = p->nodes.data[at].kind == NodeKind::DeclStmt ? p->nodes.data[at].ref : 0;
    if (p->nodes.data[at].kind == NodeKind::DeclStmt && (var == 0 || p->decls.data[var].kind != DeclKind::Var)) return -1;
    const QualType declared = var != 0 ? decl_type(s, var, 0) : 0;
    if (var != 0 && (declared == 0 || is_unresolved(s, declared) || !(qt_quals(canonical(s, declared)) & kQualConst))) return -1;
    if (var == 0 && never_constant(w, at, 0)) return kNotConstant;
    const Type type = var != 0 ? canonical_type(s, declared) : value_type(w, at);
    if (type.kind != TypeKind::Builtin && type.kind != TypeKind::Pointer) return var != 0 ? -1 : kNotConstant;
    Value value = {};
    Why why = Why::None;
    if (var != 0 ? !named_constant_value(s, var, 0, &value, &why) : !eval_node(s, at, w->t->env, &value, &why)) return var != 0 ? -1 : kNotConstant;
    // (A constant of another type does not say which way is taken: all that it guards is left out.)
    if (type.kind != TypeKind::Builtin || !(type.builtin == Builtin::Bool || builtin_is_integer(type.builtin))) return var != 0 ? -1 : kConstantOfAnotherType;
    return value.bits != 0;
}

// Whether `child` of `n` is what its constant condition never comes to.
bool never_taken(BugWalk* w, const Node& n, u32 child, int chosen, u32 condition) {
    const Parser* p = w->s->p;
    if (chosen < 0 || condition == child || child == 0) return false;
    const u32 second = p->nodes.data[condition].next;
    if (n.kind == NodeKind::Binary) return child == second && (chosen == 1) == tok_is(w->s, n.tok, Tok::PipePipe);
    if (n.kind == NodeKind::While) return chosen == 0 && child == second;
    if (second == 0) return false;
    return chosen ? child == p->nodes.data[second].next : child == second;
}

// Whether what follows `child` in `n` may be left out: a constant condition guards it, or a statement before it does not go on. clang says
// nothing of such a place.
bool may_end_at(BugWalk* w, const Node& n, u32 child, bool branches, int chosen, u32 condition) {
    Sema* s = w->s;
    if (child == condition && chosen == kConstantOfAnotherType) return true;
    // (A constant condition that says which way is taken leaves out the other alone: never_taken.)
    if (branches && child != n.last && chosen < 0 && !(child == condition && chosen == kNotConstant)) {
        Value value = {};
        Why why = Why::None;
        const Type type = never_constant(w, child, 0) ? Type{} : value_type(w, child);
        if ((type.kind == TypeKind::Builtin || type.kind == TypeKind::Pointer) && eval_node(s, child, w->t->env, &value, &why)) return true;
    }
    if (n.kind != NodeKind::Compound || surely_completes(w->t, child, 0, true)) return false;
    // (surely_completes says no of a loop with no end of its own, which a "break" leaves all the same.)
    const Node& loop = s->p->nodes.data[child];
    return (loop.kind != NodeKind::While && loop.kind != NodeKind::For) || !breaks_from(s->p, loop.last, 0);
}

// Whether `node` is an object of a volatile type that is no class.
bool volatile_object(BugWalk* w, u32 node) {
    const Expr e = body_expr(w->t, node);
    if (e.type == 0 || is_unresolved(w->s, e.type) || !(qt_quals(canonical(w->s, e.type)) & kQualVolatile)) return false;
    return canonical_type(w->s, e.type).kind != TypeKind::Record;
}

// "++v" and "v--" of a volatile "v", which C++20 deprecates. (Of "v += 1" clang says nothing.)
void check_volatile_use(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreDeprecatedVolatile) || node == 0 || p->lang_c) return;
    const Node& n = p->nodes.data[node];
    if (!written_here(p, n.tok)) return;
    const bool changes = n.kind == NodeKind::Postfix || (n.kind == NodeKind::Unary && (tok_is(s, n.tok, Tok::PlusPlus) || tok_is(s, n.tok, Tok::MinusMinus)));
    if (changes && volatile_object(w, n.first)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::VolatileChanged);
}

// "x = (v = 1)": the value of an assignment to a volatile object, used.
void check_volatile_value(BugWalk* w, u32 node) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreDeprecatedVolatile) || p->lang_c) return;
    node = unparenthesized(p, node);
    if (node == 0 || p->nodes.data[node].kind != NodeKind::Assign) return;
    const Node& n = p->nodes.data[node];
    if (tok_is(s, n.tok, Tok::Equal) && written_here(p, n.tok) && volatile_object(w, n.first)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::VolatileValue);
}

// Whether `node` calls or changes something, as far as it is written.
bool has_effects(BugWalk* w, u32 node, u32 depth) {
    const Parser* p = w->s->p;
    if (node == 0 || depth > 60) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Call: {
            u32 called = 0;
            u32 in = 0;
            if (!body_callee(w->t, node, &called, &in) || called == 0 || !expr_says_no_effects(w->s, called)) return true;
            break;
        }
        case NodeKind::Assign: case NodeKind::Postfix: case NodeKind::New: case NodeKind::Delete: case NodeKind::Throw: return true;
        case NodeKind::Sizeof: case NodeKind::Alignof: case NodeKind::Noexcept: case NodeKind::Lambda: case NodeKind::Type: case NodeKind::Requires: return false;
        case NodeKind::Unary: if (tok_is(w->s, n.tok, Tok::PlusPlus) || tok_is(w->s, n.tok, Tok::MinusMinus)) return true; break;
        default: break;
    }
    if (n.kind == NodeKind::Name || n.kind == NodeKind::Member || n.kind == NodeKind::Subscript || (n.kind == NodeKind::Unary && tok_is(w->s, n.tok, Tok::Star))) {
        const Expr e = body_expr(w->t, node);
        if (e.type != 0 && !is_unresolved(w->s, e.type) && e.category == kLvalue && (e.type & kQualVolatile)) return true;
    }
    // (An operator of the program's own is a call.)
    u32 decl = 0;
    u32 inst = 0;
    if ((n.kind == NodeKind::Binary || n.kind == NodeKind::Unary || n.kind == NodeKind::Subscript) && body_callee(w->t, node, &decl, &inst) && decl != 0) return true;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (has_effects(w, child, depth + 1)) return true;
        if (child == n.last) break;
    }
    return false;
}

// Whether `node` is a truth value as clang takes one: of type "bool", or in C what a comparison, "!", "&&" or "||"
// gives.
static bool is_truth(BugWalk* w, u32 node, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    node = unparenthesized(p, node);
    if (node == 0 || depth > 60) return false;
    const Node& n = p->nodes.data[node];
    const Type type = value_type(w, node);
    if (type.kind != TypeKind::Builtin) return false;
    if (type.builtin == Builtin::Bool) return true;
    if (!p->lang_c) return false;
    if (n.kind == NodeKind::Unary) return tok_is(s, n.tok, Tok::Exclaim);
    return n.kind == NodeKind::Binary && (tok_is(s, n.tok, Tok::EqualEqual) || tok_is(s, n.tok, Tok::ExclaimEqual) || tok_is(s, n.tok, Tok::Less) || tok_is(s, n.tok, Tok::Greater) ||
                                          tok_is(s, n.tok, Tok::LessEqual) || tok_is(s, n.tok, Tok::GreaterEqual) || tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe));
}

// "f() | g()" of two truth values: both are asked, where "||" was likely meant.
void check_bitwise_of_truths(BugWalk* w, const Node& n) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[1] & kMoreBitwiseForLogical) || !(tok_is(s, n.tok, Tok::Pipe) || tok_is(s, n.tok, Tok::Amp)) || !written_here(p, n.tok) || n.first == n.last) return;
    if (!has_effects(w, n.last, 0) || !has_effects(w, n.first, 0)) return;
    if (!is_truth(w, n.first, 0) || !is_truth(w, n.last, 0)) return;
    sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::BitwiseOfTruths);
}

// "return true;" from "main".
static void check_bool_from_main(BugWalk* w, u32 value) {
    Sema* s = w->s;
    const Parser* p = s->p;
    const Node& n = p->nodes.data[value];  // (not "return (true);": clang lets it be)
    if (!(s->options.warnings.words[1] & kMoreMain) || n.kind != NodeKind::Bool || !own_code(p, n.tok)) return;
    const Decl& function = p->decls.data[w->function];
    const u32 owner = p->scopes.data[function.scope].owner;
    if (function.name == 0 || function.name >= kNameSpecial || p->scopes.data[function.scope].kind != ScopeKind::Namespace || (owner != 0 && owner != p->global_decl)) return;
    if (str_eq(ident_text(s, function.name), str_lit("main"))) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::BoolFromMain);
}

// Every node of a function's body. `guarded`: under something that may keep it from being reached.
void bug_walk(BugWalk* w, u32 node, bool guarded, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 200) return;
    const Node& n = p->nodes.data[node];
    // (The walk over a function's statements, which says this of them, does not go into a lambda's.)
    if (w->lambda != 0 && (n.kind == NodeKind::If || n.kind == NodeKind::While || n.kind == NodeKind::Do || n.kind == NodeKind::For)) {
        StatementWalk statement = {};
        statement.s = s;
        statement.t = w->t;
        check_parentheses(&statement, n);
    }
    // (And its switches, each with the cases it gathers.)
    if (w->lambda != 0 && n.kind == NodeKind::Switch && ((s->options.warnings.words[1] & kMoreSwitch) || (s->options.warnings.words[2] & (kThirdSwitchEnum | kThirdSwitchDefault | kThirdCoveredSwitchDefault)))) {
        StatementWalk statement = {};
        statement.s = s;
        statement.t = w->t;
        const u64 mark = arena_pos(&s->scratch);
        switch_statement(&statement, n, depth);
        arena_reset_to(&s->scratch, mark);
    }
    check_truth_values(w, node);
    if (n.kind == NodeKind::For) check_for_loop(w, n);
    if (n.kind == NodeKind::Try) check_handlers(w, n);
    if (n.kind == NodeKind::CStyleCast || n.kind == NodeKind::NamedCast) check_pointer_cast(w, node);
    // ("T{1}", "s = {1}".)
    if (n.kind == NodeKind::Construct && n.first != 0 && p->nodes.data[n.first].next != 0 && p->nodes.data[p->nodes.data[n.first].next].kind == NodeKind::InitList && body_expr(w->t, node).category == kPrvalue) {
        // (One of a reference's type makes no object.)
        const u32 list = p->nodes.data[n.first].next;
        const u32 open = p->nodes.data[list].tok;
        if (open != 0 && tok_is(s, open - 1, Tok::LParen)) check_listed_constructed(w, body_expr(w->t, node).type, node, list, false);  // ("C({1})")
        else check_listed(w, list, body_expr(w->t, node).type);
    }
    // ("C("x")".)
    if (n.kind == NodeKind::Construct && n.first != 0 && ((s->options.warnings.words[1] & kMoreWritableStrings) || (s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull))) && body_expr(w->t, node).category == kPrvalue) check_constructed_arguments(w, body_expr(w->t, node).type, node, p->nodes.data[n.first].next, false);
    // (The same where the type is written as a name is, "C("x")".)
    if (n.kind == NodeKind::Call && n.first != 0 && ((s->options.warnings.words[1] & kMoreWritableStrings) || (s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull)))) {
        u32 decl = 0;
        u32 inst = 0;
        const Expr made = body_expr(w->t, node);
        if (made.category == kPrvalue && !body_callee(w->t, node, &decl, &inst)) check_constructed_arguments(w, made.type, node, p->nodes.data[n.first].next, false);
    }
    if (n.kind == NodeKind::New) check_new_value(w, node);
    // ("new int[n]": the bound is converted to size_t. It is what follows the type, before any initializer.)
    if (n.kind == NodeKind::New && (s->options.warnings.words[2] & kThirdConversions)) {
        for (u32 child = n.first, past = 0; child != 0; child = p->nodes.data[child].next) {
            const NodeKind kind = p->nodes.data[child].kind;
            if (kind == NodeKind::Type) past = 1;
            else if (past && kind != NodeKind::ParenInit && kind != NodeKind::InitList) check_constant_conversion(w, child, type_builtin(s, Builtin::ULongLong));
        }
    }
    // ("new S{1}", "new C({1})".)
    if (n.kind == NodeKind::New && n.last != 0 && (p->nodes.data[n.last].kind == NodeKind::InitList || p->nodes.data[n.last].kind == NodeKind::ParenInit)) {
        const Type made = value_type(w, node);
        if (made.kind == TypeKind::Pointer && made.a != 0) {
            if (p->nodes.data[n.last].kind == NodeKind::InitList) check_listed(w, n.last, made.a);
            else check_listed_constructed(w, made.a, n.last, p->nodes.data[n.last].first, true);
            if (p->nodes.data[n.last].kind == NodeKind::ParenInit) check_constructed_arguments(w, made.a, n.last, p->nodes.data[n.last].first, true);
        }
    }
    // ("s = {1}", "c += {1}", "c[{1}]": an operator of the class takes the list as its parameter.)
    if ((n.kind == NodeKind::Assign || n.kind == NodeKind::Subscript) && n.last != 0 && n.last != n.first && p->nodes.data[n.last].kind == NodeKind::InitList) {
        u32 decl = 0;
        u32 inst = 0;
        const QualType made = body_callee(w->t, node, &decl, &inst) && decl != 0 && decl < p->decls.count ? decl_type(s, decl, inst) : 0;
        const Type function = made != 0 && !is_unresolved(s, made) ? canonical_type(s, made) : Type{};
        if (function.kind == TypeKind::Function && function.c == 1) check_listed_parameters(w, n.last, made);
        else if (n.kind == NodeKind::Assign && tok_is(s, n.tok, Tok::Equal)) check_listed(w, n.last, body_expr(w->t, n.first).type);
    }
    if (n.kind == NodeKind::Call) {
        check_listed_arguments(w, node);
        check_pure_call(w, node);
        check_std_cast_call(w, node);
        check_buffer_size(w, node);
        check_null_arguments(w, node);
        check_library_call(w, node);
    }
    if (n.kind == NodeKind::Binary && (tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe))) check_logical_constant(w, n);

    switch (n.kind) {
        case NodeKind::Sizeof: check_sizeof_argument(w, n); check_unevaluated_operand(w, n); return;
        case NodeKind::Alignof: case NodeKind::Noexcept: case NodeKind::Typeid: case NodeKind::TypeTrait: case NodeKind::Requires: case NodeKind::Type: return;
        case NodeKind::Lambda:
            check_moved_captures(w, n);
            check_lambda_captures(w, node);
            check_lambda_body(w, node, depth, check_lambda_end(w, n));
            return;
        case NodeKind::Throw: check_moved_temporary(w, n.first); check_throw(w, n); break;
        case NodeKind::DeclStmt:
            for (u32 x = n.ref; x < n.extra && x < p->decls.count; ++x) {
                const Decl& v = p->decls.data[x];
                if (v.kind == DeclKind::Var && v.parent == n.last && v.init != 0) {
                    check_move_into(w, v.init, decl_type(s, x, 0));
                    check_volatile_value(w, v.init);
                    check_dangling_local(w, x, v.init);
                    if (is_bool(s, decl_type(s, x, 0))) check_truth(w, v.init);
                    if (p->nodes.data[v.init].kind == NodeKind::InitList) check_listed(w, v.init, decl_type(s, x, 0));
                    if (p->nodes.data[v.init].kind == NodeKind::ParenInit) check_listed_constructed(w, decl_type(s, x, 0), v.init, p->nodes.data[v.init].first, true);
                    if (p->nodes.data[v.init].kind == NodeKind::ParenInit) check_constructed_arguments(w, decl_type(s, x, 0), v.init, p->nodes.data[v.init].first, true);
                    if (p->nodes.data[v.init].kind == NodeKind::InitList && p->nodes.data[v.init].first == p->nodes.data[v.init].last) check_writable_string(w, p->nodes.data[v.init].first, decl_type(s, x, 0));
                    if (p->nodes.data[v.init].kind != NodeKind::ParenInit) check_constant_conversion(w, v.init, decl_type(s, x, 0));
                    else if (p->nodes.data[v.init].first == p->nodes.data[v.init].last) check_constant_conversion(w, p->nodes.data[v.init].first, decl_type(s, x, 0));
                    // (One that is static is zero until then, which clang says under another name.)
                    if (!has_specifier(s, x, Kw::static_)) check_unset_reads(w, v.init, decl_type(s, x, 0), Unset{x, false, 0, 0});
                    const QualType held = decl_type(s, x, 0);
                    const TypeKind held_kind = held != 0 && !is_unresolved(s, held) ? canonical_type(s, held).kind : TypeKind::None;
                    if (held_kind == TypeKind::Builtin || held_kind == TypeKind::Pointer || held_kind == TypeKind::LValueRef) check_null_dereference(w, v.init);
                    bug_walk(w, v.init, guarded, depth + 1);
                }
            }
            return;
        case NodeKind::If:
            if (n.op != 0) {
                // (An "if constexpr" outside a template: what it takes is code like any other.)
                u32 condition = 0;
                const int chosen = chosen_branch(w, n, &condition);
                for (u32 child = n.first; chosen >= 0 && child != 0; child = p->nodes.data[child].next) {
                    if (child != condition && !never_taken(w, n, child, chosen, condition)) bug_walk(w, child, guarded, depth + 1);
                    if (child == n.last) break;
                }
                return;
            }
            {
                u32 condition = n.first;
                if (n.reserved & 1) condition = p->nodes.data[condition].next;
                const u32 then = p->nodes.data[condition].next;
                // (clang says nothing of one with an "else", nor of an empty "else".)
                if (!(n.reserved & 2)) check_empty_body(w, then);
                check_null_dereference(w, condition);
            }
            break;
        case NodeKind::Switch: {
            check_empty_body(w, n.last);
            u32 condition = 0;
            for (u32 child = n.first; child != 0 && child != n.last; child = p->nodes.data[child].next) condition = child;
            if (condition != 0 && (s->options.warnings.words[0] & kWarnSwitchBool) && p->nodes.data[condition].kind != NodeKind::DeclStmt) {
                const Type type = value_type(w, condition);
                if (type.kind == TypeKind::Builtin && type.builtin == Builtin::Bool) sema_report(s, p->nodes.data[condition].tok, DiagSeverity::Warning, DiagCode::SwitchBool);
            }
            break;
        }
        case NodeKind::RangeFor: check_range_copy(w, node); check_range_conversion(w, node); break;
        case NodeKind::Return:
            check_returned_address(w, n.first);
            if (n.first != 0 && w->result != 0 && !is_unresolved(s, w->result)) {
                const TypeKind returned = canonical_type(s, w->result).kind;
                if (returned == TypeKind::Builtin || returned == TypeKind::Pointer) check_null_dereference(w, n.first);
            }
            check_move(w, n.first, w->result, true);
            if (is_bool(s, w->result)) check_truth(w, n.first);
            if ((s->options.warnings.words[2] & kThirdInvalidNoreturn) && w->lambda == 0 && written_here(p, n.tok) && expr_says_noreturn(s, w->function)) sema_report(s, n.tok, DiagSeverity::Warning, DiagCode::NoreturnReturns);
            if (n.first != 0 && w->result != 0 && p->nodes.data[n.first].kind != NodeKind::InitList) check_constant_conversion(w, n.first, w->result);
            if (n.first != 0 && w->lambda == 0) check_bool_from_main(w, n.first);
            if (n.first != 0 && w->result != 0 && p->nodes.data[n.first].kind == NodeKind::InitList) check_listed(w, n.first, w->result);
            break;
        case NodeKind::Call: check_memory_call(w, n); check_moved_arguments(w, node); check_converted_arguments(w, node);
            if ((s->options.warnings.words[0] & kWarnArrayBounds) && n.first != 0 && p->nodes.data[n.first].next != 0) {
                const PpToken& name = p->toks.data[p->nodes.data[n.first].tok];
                if (name.kind == Tok::Identifier && str_eq(strtab_get(&p->pp->session->idents, StrId{name.ident}), str_lit("__builtin_constant_p"))) w->unread = unparenthesized(p, p->nodes.data[n.first].next);
            }
            break;
        case NodeKind::MemInit:
            if (n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::Field && n.first != 0) {
                // (Each argument by itself, where there are several.)
                if (n.first == n.last) check_unset_reads(w, n.first, decl_type(s, n.ref, 0), Unset{n.ref, true, w->function, 0});
            }
            if (n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::Field && n.first != 0 && n.first == n.last) check_move_into(w, n.first, decl_type(s, n.ref, 0));
            if (n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::Field && n.first != 0 && n.first == n.last) {
                // (A parameter taken by value is gone when the constructor returns, and the member is not.)
                w->leaving = true;
                w->keeping = true;
                check_dangling(w, n.first, decl_type(s, n.ref, 0));
                w->leaving = false;
                w->keeping = false;
                check_member_of_parameter(w, n.ref, n.first);
            }
            if (n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::Field && n.first != 0 && n.first == n.last) {
                check_bitfield_member(w, n.ref, n.first);
                check_member_value(w, n.ref, n.first);
            }
            check_listed_initializer(w, node);
            break;
        case NodeKind::New: if ((s->options.warnings.words[0] & kWarnDangling) && written_here(p, n.tok)) check_new_pointer(w, n); break;
        case NodeKind::Delete:
            if (s->options.warnings.words[0] & kWarnMismatchedNewDelete) check_delete(w, n);
            if (((s->options.warnings.words[0] & kWarnDeleteIncomplete) || p->cxx26) && written_here(p, n.tok) && n.first != 0) {
                const Type type = value_type(w, n.first);
                if (type.kind == TypeKind::Pointer && type.a != 0 && !is_unresolved(s, type.a)) {
                    const Type pointee = canonical_type(s, type.a);
                    if ((pointee.kind == TypeKind::Builtin && pointee.builtin == Builtin::Void) || never_defined_class(s, type.a)) sema_report(s, n.tok, p->cxx26 && pointee.kind != TypeKind::Builtin ? DiagSeverity::Error : DiagSeverity::Warning, DiagCode::DeleteIncomplete);
                }
            }
            break;
        case NodeKind::CStyleCast: case NodeKind::NamedCast:
            if (s->options.warnings.words[0] & kWarnArrayBounds) {
                const Type made = value_type(w, node);
                if (made.kind == TypeKind::Builtin && made.builtin == Builtin::Void) w->unread = unparenthesized(p, n.last);
            }
            check_cast_qualifiers(w, node);
            check_zero_operands(w, node);
            break;
        case NodeKind::Unary: case NodeKind::Subscript:
            if (n.kind == NodeKind::Subscript) { check_array_index(w, node); check_operator_arguments(w, node); }
            else if (tok_is(s, n.tok, Tok::Amp)) {
                if (node != w->read_back) w->address_of = unparenthesized(p, n.first);
            } else if (tok_is(s, n.tok, Tok::Star) && node != w->address_of && node != w->unread) {
                w->read_back = unparenthesized(p, n.first); // ("*&a[3]" reads it.)
            }
            check_bool_and_char(w, n);
            break;
        case NodeKind::Compound: check_unreachable(w, n); check_empty_loops(w, n); check_unset_locals(w, n); check_local_typedefs(w, n); break;
        case NodeKind::Body: check_empty_loops(w, n); break;
        case NodeKind::Binary:
            check_operator_arguments(w, node);
            check_bitwise_of_truths(w, n); check_constant_beside_float(w, node); check_int_beside_float(w, n); check_sign_of_operands(w, n, node); check_float_equal(w, n); check_pointer_comparisons(w, n); check_arithmetic(w, n); check_operators(w, n); check_moved_operand(w, node);
            check_tautological_numbers(w, n);
            check_unsequenced(w, n); check_xor_as_power(w, n); check_negative_shift(w, n);
            check_binary_types(w, node);
            check_zero_operands(w, node);
            check_null_dereference(w, n.first); check_null_dereference(w, n.last);
            break;
        case NodeKind::Assign:
            if (tok_is(s, n.tok, Tok::Equal) && value_type(w, n.first).kind == TypeKind::Builtin && value_type(w, n.first).builtin == Builtin::Bool) check_truth(w, n.last);
            if (tok_is(s, n.tok, Tok::Equal)) check_volatile_value(w, n.last);
            check_zero_operands(w, node);
            check_arithmetic(w, n); check_self_assignment(w, n); check_self_move(w, n); check_self_assignment_of_class(w, n); check_changed_parameter(w, n.first, n.tok);
            check_negative_shift(w, n); check_null_dereference(w, n.first); check_null_dereference(w, n.last);
            check_constant_assigned(w, n);
            check_operator_arguments(w, node);
            if (tok_is(s, n.tok, Tok::Equal) && (s->options.warnings.words[0] & kWarnPessimizingMove) && n.first != 0 && std_move_argument(w, n.last) != 0) check_move(w, n.last, body_expr(w->t, n.first).type, false);
            check_moved_operand(w, node);
            if (tok_is(s, n.tok, Tok::Equal) && n.first != 0 && written_here(p, n.tok)) {
                const Expr left = body_expr(w->t, n.first);
                // (Of "(b ? x.a : y.a) = 3" clang says nothing.)
                const NodeKind to = p->nodes.data[n.first].kind;
                if (left.type != 0 && !is_unresolved(s, left.type)) {
                    const Type held = canonical_type(s, left.type);
                    if ((to == NodeKind::Name || to == NodeKind::Member || to == NodeKind::Subscript || to == NodeKind::Unary) && held.kind == TypeKind::Pointer) check_dangling(w, n.last, left.type);
                    // ("view = make_string();": a view or another [[gsl::Pointer]] class given what a temporary held.)
                    if (held.kind == TypeKind::Record && left.category == kLvalue && (s->options.warnings.words[0] & kWarnDangling) && gsl_pointer_class(s, held.a) && object_dangles(w, n.last, left.type & ~kQualMask)) {
                        sema_report(s, p->nodes.data[n.last].tok, DiagSeverity::Warning, DiagCode::DanglingTemporary);
                    }
                }
            }
            break;
        default: break;
    }
    const bool branches = has_branches(s, n);
    // (After a statement that may not go on, what follows may be dead, which clang says nothing of.)
    bool left = false;
    const bool unreached = w->unreached;
    if (n.kind == NodeKind::Postfix || (n.kind == NodeKind::Unary && (tok_is(s, n.tok, Tok::PlusPlus) || tok_is(s, n.tok, Tok::MinusMinus)))) check_changed_parameter(w, n.first, n.tok);
    if (n.kind == NodeKind::Postfix || n.kind == NodeKind::Unary) check_volatile_use(w, node);
    u32 condition = 0;
    const int chosen = branches && !unreached && minds_reach(s) ? chosen_branch(w, n, &condition) : -1;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        const bool tried = n.kind == NodeKind::Try;
        w->tries += tried;
        const bool before = w->unreached;
        if (chosen >= 0 && never_taken(w, n, child, chosen, condition)) w->unreached = true;
        w->listed += n.kind == NodeKind::InitList;
        bug_walk(w, child, guarded || left || (branches && child != n.first), depth + 1);
        w->listed -= n.kind == NodeKind::InitList;
        w->unreached = before;
        w->tries -= tried;
        if (!w->unreached && minds_reach(s)) w->unreached = may_end_at(w, n, child, branches, chosen, condition);
        const NodeKind kind = p->nodes.data[child].kind;
        left = left || (n.kind == NodeKind::Compound && kind != NodeKind::DeclStmt && kind != NodeKind::Assign && kind != NodeKind::Postfix && kind != NodeKind::Unary && kind != NodeKind::Null);
        if (child == n.last) break;
    }
    w->unreached = unreached;
}

// Whether evaluating `node` certainly calls `function`, and whether it calls anything else (`*other`).
bool certainly_calls(BugWalk* w, u32 node, bool* other, u32 depth) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (node == 0 || depth > 100) return false;
    const Node& n = p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Sizeof: case NodeKind::Alignof: case NodeKind::Noexcept: case NodeKind::Lambda: case NodeKind::Type: return false;
        case NodeKind::Conditional: case NodeKind::Throw: case NodeKind::New: case NodeKind::Construct: case NodeKind::Delete: *other = true; return false;
        case NodeKind::Binary:
            if (tok_is(s, n.tok, Tok::AmpAmp) || tok_is(s, n.tok, Tok::PipePipe)) { *other = true; return false; }
            break;
        default: break;
    }
    bool found = false;
    if (n.kind == NodeKind::DeclStmt) {
        for (u32 x = n.ref; x < n.extra && x < p->decls.count; ++x) {
            const Decl& v = p->decls.data[x];
            if (v.kind == DeclKind::Var && v.parent == n.last && v.init != 0) found |= certainly_calls(w, v.init, other, depth + 1);
        }
        return found;
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        found |= certainly_calls(w, child, other, depth + 1);
        if (child == n.last) break;
    }
    if (n.kind == NodeKind::Call) {
        // Called by name, or through "this": a call through another object may be of another function.
        const Node& callee = p->nodes.data[unparenthesized(p, n.first)];
        bool self = callee.kind == NodeKind::Name || (callee.kind == NodeKind::Member && p->nodes.data[callee.first].kind == NodeKind::This);
        if (self) {
            body_expr(w->t, node);
            u32 decl = 0;
            u32 inst = 0;
            self = body_callee(w->t, node, &decl, &inst) && decl == w->function && inst == 0;
        }
        if (self) found = true;
        else *other = true;
    }
    return found;
}

// -Winfinite-recursion, of the plain case: before any other call, jump or branch, a statement calls the function again.
void check_recursion(BugWalk* w, u32 block) {
    Sema* s = w->s;
    const Parser* p = s->p;
    if (!(s->options.warnings.words[0] & kWarnInfiniteRecursion) || block == 0 || p->nodes.data[block].kind != NodeKind::Compound) return;
    for (u32 node = p->nodes.data[block].first; node != 0; node = p->nodes.data[node].next) {
        const Node& n = p->nodes.data[node];
        const u32 value = n.kind == NodeKind::Return ? n.first : node;
        switch (n.kind) {
            case NodeKind::Return: case NodeKind::DeclStmt: case NodeKind::Call: case NodeKind::Assign: case NodeKind::Binary: case NodeKind::Unary:
            case NodeKind::Postfix: case NodeKind::Null: {
                bool other = false;
                const bool calls = certainly_calls(w, value, &other, 0);
                if (calls) return sema_report(s, p->decls.data[w->function].tok, DiagSeverity::Warning, DiagCode::InfiniteRecursion);
                if (other || n.kind == NodeKind::Return) return;
                break;
            }
            default: return;
        }
    }
}

}  // namespace

// "int b = a;" of a member, where the constructor `ctor` leaves it to do what it says and nothing has set "a" yet.
void check_unset_in_defaults(Sema* s, u32 ctor) {
    const Parser* p = s->p;
    const Scope& home = p->scopes.data[p->decls.data[ctor].scope];
    if (home.kind != ScopeKind::Class || home.owner == 0 || (home.flags & kScopeTemplated) || kw_at(s, p->decls.data[home.owner].tok - 1) == Kw::union_) return;
    // (One that hands over to another of the class's runs none.)
    const u32 body = p->decls.data[ctor].init;
    for (u32 child = p->nodes.data[body].first; child != 0; child = p->nodes.data[child].next) {
        const Node& n = p->nodes.data[child];
        if (n.kind == NodeKind::MemInit && n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].name == p->decls.data[home.owner].name) return;
    }
    for (u32 field = p->decls.data[home.owner].first_child; field != 0; field = p->decls.data[field].next) {
        const Decl& d = p->decls.data[field];
        if (d.kind != DeclKind::Field || d.init == 0 || initializes(p, ctor, field)) continue;
        Typer t = {};
        BugWalk w = {};
        w.s = s;
        w.t = &t;
        body_begin_variable(s, &t, field);
        check_unset_reads(&w, d.init, decl_type(s, field, 0), Unset{field, true, ctor, 0});
    }
}

// Whether the type written before a function's name at `name` is no "void" and depends on no template parameter: a keyword
// of a built-in type but "void", or the name of a class or enumeration declared outside templates, with any "*" and "&"
// after it. (clang says nothing of a dependent one until the template is instantiated.)
static bool written_never_void(Sema* s, u32 name) {
    u32 tok = name;
    bool indirect = false;
    for (u32 steps = 0; tok > 0 && steps < 16; ++steps) {
        const bool star = tok_is(s, tok - 1, Tok::Star) || tok_is(s, tok - 1, Tok::Amp) || tok_is(s, tok - 1, Tok::AmpAmp);
        if (!star && kw_at(s, tok - 1) != Kw::const_ && kw_at(s, tok - 1) != Kw::volatile_) break;
        indirect = indirect || star;
        --tok;
    }
    if (tok == 0) return false;
    --tok;
    const Kw kw = kw_at(s, tok);
    if (kw == Kw::void_) return indirect;
    if (kw == Kw::bool_ || kw == Kw::char_ || kw == Kw::wchar_t_ || kw == Kw::short_ || kw == Kw::int_ || kw == Kw::long_ || kw == Kw::signed_ ||
        kw == Kw::unsigned_ || kw == Kw::float_ || kw == Kw::double_) return true;
    const Parser* p = s->p;
    const u32 named = tok < p->tok_ref.count ? p->tok_ref.data[tok] : 0;
    if (named == 0 || (tok > 0 && tok_is(s, tok - 1, Tok::ColonColon))) return false;
    const Decl& d = p->decls.data[named];
    if ((d.flags & (kDeclTemplated | kDeclSpecialization)) || (p->scopes.data[d.scope].flags & kScopeTemplated)) return false;
    if (d.kind == DeclKind::Class || d.kind == DeclKind::Enum) return true;
    // ("size_t", a typedef of what is no "void".)
    if (d.kind != DeclKind::Typedef) return false;
    const QualType type = decl_type(s, named, 0);
    if (type == 0 || is_unresolved(s, type)) return false;
    const Type t = canonical_type(s, type);
    return indirect || !(t.kind == TypeKind::Builtin && t.builtin == Builtin::Void);
}

// Whether `type` is known and depends on no template parameter.
bool depends_on_nothing(Sema* s, QualType type, u32 depth) {
    if (type == 0 || depth > 16 || is_unresolved(s, type)) return false;
    const Type c = canonical_type(s, type);
    switch (c.kind) {
        case TypeKind::Builtin: return true;
        case TypeKind::Pointer: case TypeKind::LValueRef: case TypeKind::RValueRef: return depends_on_nothing(s, c.a, depth + 1);
        case TypeKind::Array: return !(c.flags & kTypeVariable) && depends_on_nothing(s, c.a, depth + 1);
        case TypeKind::MemberPointer: return depends_on_nothing(s, c.a, depth + 1) && depends_on_nothing(s, c.b, depth + 1);
        case TypeKind::Function:
            for (u32 i = 0; i < c.c; ++i) {
                if (!depends_on_nothing(s, s->type_lists.data[c.b + i], depth + 1)) return false;
            }
            return depends_on_nothing(s, c.a, depth + 1);
        case TypeKind::Record: case TypeKind::Enum:
            return c.d == 0 && c.a != 0 && !(s->p->decls.data[c.a].flags & (kDeclTemplated | kDeclSpecialization)) && !(s->p->scopes.data[s->p->decls.data[c.a].scope].flags & kScopeTemplated);
        default: return false;
    }
}

// Whether the value at `node`, in a template, has a type that depends on no parameter: that of every operand, as clang
// asks before it judges what a value initializes.
bool settled_value(Typer* t, u32 node, u32 depth) {
    Sema* s = t->s;
    const Node& n = s->p->nodes.data[node];
    switch (n.kind) {
        case NodeKind::Number: case NodeKind::Char: case NodeKind::Bool: case NodeKind::String: case NodeKind::Nullptr: return true;
        case NodeKind::Name: {
            if (n.ref == 0) return false;
            const Decl& d = s->p->decls.data[n.ref];
            // (An enumerator has no written type: it is its enumeration's.)
            if (d.kind == DeclKind::Enumerator) return !(d.flags & kDeclTemplated) && !(s->p->scopes.data[d.scope].flags & kScopeTemplated);
            return depends_on_nothing(s, decl_type_written(s, n.ref), 0);
        }
        case NodeKind::Paren: case NodeKind::Unary: case NodeKind::Binary: case NodeKind::Conditional: case NodeKind::Subscript: case NodeKind::Call:
            if (depth > 24 || n.first == 0) return false;
            for (u32 child = n.first; child != 0; child = s->p->nodes.data[child].next) {
                if (!settled_value(t, child, depth + 1)) return false;
            }
            return true;
        default: return false;
    }
}

// "j(1, 2)" of a member that is a number, a pointer, a reference or an enumeration, in a template's constructor: one value
// makes it, where neither the member's type nor a value's depends on a parameter. (Outside templates the initializer's own
// check says it.)
static void check_scalar_member_initializers(Typer* t, u32 ctor_body) {
    Sema* s = t->s;
    const Parser* p = s->p;
    for (u32 child = p->nodes.data[ctor_body].first; child != 0; child = p->nodes.data[child].next) {
        const Node& init = p->nodes.data[child];
        if (init.kind != NodeKind::MemInit || init.ref == 0 || init.first == 0 || p->decls.data[init.ref].kind != DeclKind::Field) continue;
        const QualType type = decl_type_written(s, init.ref);
        if (!depends_on_nothing(s, type, 0)) continue;
        const TypeKind kind = canonical_type(s, type).kind;
        if (kind == TypeKind::Record || kind == TypeKind::Array || kind == TypeKind::Function) continue;
        // ("j(a, b)", or "j{a, b}".)
        const Node& first = p->nodes.data[init.first];
        const u32 one = first.kind == NodeKind::InitList && first.next == 0 ? first.first : init.first;
        if (one == 0 || p->nodes.data[one].next == 0) continue;
        bool settled = true;
        for (u32 value = one; value != 0 && settled; value = p->nodes.data[value].next) settled = settled_value(t, value, 0);
        if (settled) sema_report(s, p->nodes.data[p->nodes.data[one].next].tok, DiagSeverity::Error, DiagCode::TooManyInitializers);
    }
}

// -Wvexing-parse: "T x();" or "T x(U());" in a function, which declares a function. (Of a declaration with arguments, only one whose
// every parameter reads as a value too: "U()" or "U(n)".)
void check_vexing_parse(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (p->lang_c || d.kind != DeclKind::Function || (d.flags & (kDeclFriend | kDeclLambda | kDeclHidden)) || p->scopes.data[d.scope].kind != ScopeKind::Block) return;
    const u32 count = p->toks.count;
    u32 tok = d.tok + 1;
    if (d.tok >= count || tok + 1 >= count || !tok_is(s, d.tok, Tok::Identifier) || !tok_is(s, tok, Tok::LParen)) return;
    // ("void f();" is no variable, also where the type of a template's is not looked at.)
    if (has_specifier(s, decl, Kw::extern_) || has_specifier(s, decl, Kw::static_) || kw_at(s, d.tok - 1) == Kw::void_) return;
    const u32 end = skip_group(s, tok, count);
    // (A trailing type, "noexcept" or "const" can only be a function's.)
    if (end >= count || (!tok_is(s, end, Tok::Semi) && !tok_is(s, end, Tok::Comma))) return;
    const QualType type = decl_type(s, decl, 0);
    if (type == 0) return;
    if (!is_unresolved(s, type)) {
        const Type f = canonical_type(s, type);
        if (f.kind == TypeKind::Function && f.a != 0 && !is_unresolved(s, f.a)) {
            const Type r = canonical_type(s, f.a);
            // (Neither of these could be a variable written so.)
            if ((r.kind == TypeKind::Builtin && r.builtin == Builtin::Void) || r.kind == TypeKind::LValueRef || r.kind == TypeKind::RValueRef) return;
        }
    }
    u32 at = tok + 1;
    if (!tok_is(s, at, Tok::RParen)) {
        for (;;) {
            // The name of a type, then "()" or "(n)". ("const U()" and "struct U()" can be no value.)
            const u32 first = at;
            const Kw word = kw_at(s, at);
            if (word == Kw::const_ || word == Kw::volatile_ || word == Kw::struct_ || word == Kw::class_ || word == Kw::union_ || word == Kw::enum_) return;
            while (at < end && (tok_is(s, at, Tok::Identifier) || tok_is(s, at, Tok::ColonColon))) ++at;
            if (at == first || !tok_is(s, at, Tok::LParen)) return;
            ++at;
            if (tok_is(s, at, Tok::Identifier)) ++at;
            if (!tok_is(s, at, Tok::RParen)) return;
            ++at;
            if (tok_is(s, at, Tok::RParen)) break;
            if (!tok_is(s, at, Tok::Comma)) return;
            ++at;
        }
    }
    sema_report(s, tok, DiagSeverity::Warning, DiagCode::VexingParse);
}

static void check_templated_member_number(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (!(s->options.warnings.words[1] & (kMoreConstantToFloat | kMoreConstantConversion | kMoreWritableStrings)) || pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) return;
    const Node& init = p->nodes.data[d.init];
    const u32 value = (init.kind == NodeKind::InitList || init.kind == NodeKind::ParenInit) && init.first == init.last ? init.first : d.init;
    if (value == 0) return;
    const Node& written = p->nodes.data[value];
    if (written.kind != NodeKind::Number && written.kind != NodeKind::String && !(written.kind == NodeKind::Unary && tok_is(s, written.tok, Tok::Minus) && written.first != 0 && p->nodes.data[written.first].kind == NodeKind::Number)) return;
    // (A local of a template is not declared as a whole: its type as it is written.)
    QualType type = d.kind == DeclKind::Var && (d.flags & kDeclLocal) ? decl_type_written(s, decl) : decl_type(s, decl, 0);
    if (type != 0 && is_unresolved(s, type)) {
        // ("float m" of a class template: unresolved without arguments, though no argument changes it.)
        const DeclSyntax* x = syntax_or_null(s, decl);
        type = 0;
        for (u32 tok = x != nullptr ? x->spec_first : 0; x != nullptr && tok < x->spec_end; ++tok) {
            if (kw_at(s, tok) == Kw::float_) type = type_builtin(s, Builtin::Float);
        }
        if (type != 0 && x->spec_end != x->spec_first + 1) type = 0;
    }
    if (type == 0 || is_unresolved(s, type) || (canonical_type(s, type).kind != TypeKind::Builtin && canonical_type(s, type).kind != TypeKind::Pointer)) return;
    Typer t = {};
    BugWalk w = {};
    w.s = s;
    w.t = &t;
    body_begin_variable(s, &t, decl);
    check_constant_conversion(&w, value, type);
}

// "uint8 a = 300;" in a template, which may never be instantiated: numbers written for locals whose type no
// parameter changes.
static void check_templated_locals(Sema* s, u32 node, u32 depth) {
    const Parser* p = s->p;
    if (node == 0 || depth > 100) return;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::DeclStmt) {
        for (u32 x = n.ref; x < n.extra && x < p->decls.count; ++x) {
            const Decl& v = p->decls.data[x];
            if (v.kind == DeclKind::Var && v.parent == n.last && v.init != 0) check_templated_member_number(s, x);
        }
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        check_templated_locals(s, child, depth + 1);
        if (child == n.last) break;
    }
}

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
    } else if (t.in_template) {
        // (A conversion function's type is written before its "(".)
        u32 name = d.tok;
        if (d.name == kNameConversion) {
            name = d.tok + 1;
            while (name < d.tok + 16 && !tok_is(s, name, Tok::LParen)) ++name;
        }
        w.never_void = written_never_void(s, name);
        const QualType type = t.in_template && d.name != kNameConversion && d.name != kNameConstructor && d.name != kNameDestructor && !has_specifier(s, decl, Kw::auto_) && !has_specifier(s, decl, Kw::decltype_)
                                  ? decl_type_written(s, decl)
                                  : 0;
        const Type function = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
        // ("C auto& f()" and "C decltype(auto) f()" of a concept C: the specifier list begins with the concept, so look back.)
        bool placeholder = false;
        for (u32 tok = d.tok, steps = 0; tok > 0 && steps < 8 && !tok_is(s, tok - 1, Tok::Semi) && !tok_is(s, tok - 1, Tok::LBrace) && !tok_is(s, tok - 1, Tok::RBrace); --tok, ++steps) {
            placeholder = placeholder || kw_at(s, tok - 1) == Kw::auto_ || kw_at(s, tok - 1) == Kw::decltype_;
        }
        if (function.kind == TypeKind::Function && function.a != 0 && !is_unresolved(s, function.a) && !placeholder) w.gives = function.a;
        if (w.gives != 0) w.gives_nothing = canonical_type(s, w.gives).kind == TypeKind::Builtin && canonical_type(s, w.gives).builtin == Builtin::Void;
    } else {
        // (A conversion to what is not "void" gives it. "operator auto()" takes its type from what it returns.)
        const QualType target = conversion_target(s, decl, 0);
        const Type to = target != 0 && !is_unresolved(s, target) ? canonical_type(s, target) : Type{};
        bool placeholder = false;
        for (u32 tok = d.tok + 1; tok < d.tok + 16 && !tok_is(s, tok, Tok::LParen); ++tok) placeholder = placeholder || kw_at(s, tok) == Kw::auto_ || kw_at(s, tok) == Kw::decltype_;
        w.gives_value = to.kind != TypeKind::None && !placeholder && !(to.kind == TypeKind::Builtin && to.builtin == Builtin::Void);
    }
    if (t.in_template && d.name == kNameConstructor && !p->lang_c) check_scalar_member_initializers(&t, d.init);
    statements(&w, d.init, nullptr, false, 0);
    if (t.in_template && !p->lang_c) check_templated_captures(&t, d.init, 0);
    if (t.in_template && !p->lang_c && ((s->options.warnings.words[1] & (kMoreConstantToFloat | kMoreConstantConversion | kMoreLiteralConversion | kMoreWritableStrings)) || (s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull)))) check_templated_locals(s, d.init, 0);
    if ((s->options.warnings.words[0] & (kWarnStatementDefaults | kWarnStatementAll | kWarnReturnType | kWarnUnreachableCode | kWarnUnreachableJump | kWarnBitfieldEnum | kWarnShadow) || s->options.warnings.words[1] != 0 || (s->options.warnings.words[2] & kThirdWalked)) && !t.in_template && !(d.flags & kDeclTemplated) && !decl_is_dependent(s, decl)) {
        BugWalk bugs = {};
        bugs.s = s;
        bugs.t = &t;
        bugs.function = decl;
        if (!w.gives_nothing && !w.builds) {
            const QualType type = decl_type(s, decl, 0);
            const Type f = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type) : Type{};
            const Type r = f.kind == TypeKind::Function && f.a != 0 && !is_unresolved(s, f.a) ? canonical_type(s, f.a) : Type{};
            if (w.gives_value) bugs.result = r.kind != TypeKind::None ? f.a : 0;
            else bugs.deduces = has_specifier(s, decl, Kw::auto_) && !has_specifier(s, decl, Kw::decltype_);
        }
        const Node& body = p->nodes.data[d.init];
        if (d.name == kNameConstructor && (s->options.warnings.words[0] & kWarnUninitialized)) check_unset_in_defaults(s, decl);
        check_empty_loops(&bugs, body);
        for (u32 child = body.first; child != 0; child = p->nodes.data[child].next) bug_walk(&bugs, child, false, 0);
        check_recursion(&bugs, body.last);
    }
    // -Winvalid-noreturn: the end of a function declared never to return is reached. ("return" in it: the walk's. A template is judged by clang only where it is used: not here.)
    if ((s->options.warnings.words[2] & kThirdInvalidNoreturn) && !p->lang_c && (d.flags & kDeclTemplated) == 0 && expr_says_noreturn(s, decl) && surely_completes(&t, d.init, 0, false) && !is_coroutine(s, d.init)) {
        sema_report(s, closing_brace(p, d.init, d.tok), DiagSeverity::Warning, DiagCode::NoreturnReturns);
    }
    // -Wreturn-type: the end of a function that returns a value is reached.
    if (w.gives_value && (s->options.warnings.words[0] & kWarnReturnType) && !p->lang_c && surely_completes(&t, d.init, 0, false) && !is_entry_point(p, d.name) && !is_coroutine(s, d.init) && !expr_says_noreturn(s, decl) && !expr_says_own_return(s, decl)) {
        sema_report(s, closing_brace(p, d.init, d.tok), DiagSeverity::Warning, DiagCode::FallsOffEnd);
    }
}

// Whether something under `node` divides by what may be a constant zero, or shifts by 32 or more: all that an "if constexpr" is
// looked into for. Asking its condition again costs more than all the other warnings of an instance together.
static bool may_be_wrong_arithmetic(BugWalk* w, u32 node, u32 depth) {
    const Parser* p = w->s->p;
    if (node == 0 || depth > 200) return false;
    const Node& n = p->nodes.data[node];
    if ((n.kind == NodeKind::Binary || n.kind == NodeKind::Assign) && n.last != 0) {
        const Tok op = static_cast<Tok>(n.op);
        const bool divides = op == Tok::Slash || op == Tok::Percent || op == Tok::SlashEqual || op == Tok::PercentEqual;
        const bool shifts = op == Tok::LessLess || op == Tok::GreaterGreater || op == Tok::LessLessEqual || op == Tok::GreaterGreaterEqual;
        u64 value = 0;
        const bool literal = (divides || shifts) && integer_literal(w, n.last, &value);
        const bool named = (divides || shifts) && p->nodes.data[unparenthesized(p, n.last)].kind == NodeKind::Name;
        if ((divides && (literal ? value == 0 : named)) || (shifts && (literal ? value >= 32 : named))) return true;
    }
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        if (may_be_wrong_arithmetic(w, child, depth + 1)) return true;
    }
    return false;
}

static bool instance(const BugWalk* w) { return w->t->body_inst != 0 || w->of_call; }

// The type of the local `decl` of what is walked.
static QualType instance_local_type(BugWalk* w, u32 decl) {
    const QualType of_call = w->of_call ? body_lambda_local_type(w->t, decl) : 0;
    return of_call != 0 ? of_call : expr_decl_type(w->s, decl, w->t->body_inst);
}

// The checks clang makes anew in an instance, and of an initializer no function holds, over the nodes under `node`. Of an "if constexpr"
// only what it takes is looked into, for a division or shift that may be wrong.
static void instance_walk(BugWalk* w, u32 node, u32 depth) {
    const Parser* p = w->s->p;
    if (node == 0 || depth > 200) return;
    const Node& n = p->nodes.data[node];
    // ("check(!\"...\")": a string taken for true.)
    if (w->of_call) check_truth_values(w, node);
    switch (n.kind) {
        case NodeKind::New: check_new_value(w, node); break;
        case NodeKind::Sizeof: check_unevaluated_operand(w, n); return;
        case NodeKind::Type: case NodeKind::Noexcept: case NodeKind::Requires: return;
        case NodeKind::Lambda: {
            // (A lambda's body is looked into for a division or shift that may be wrong, as an "if constexpr" is, or where
            // conversion warnings are on. Not a generic one's.)
            if (n.last == 0 || !instance(w) || w->t->lambda_count >= kMaxLambdaDepth || (!(w->s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull)) && !may_be_wrong_arithmetic(w, n.last, 0))) return;
            const u32 captures_end = skip_group(w->s, n.tok, p->toks.count);
            if (captures_end < p->toks.count && tok_is(w->s, captures_end, Tok::Less)) return;
            for (u32 param = n.ref, i = 0; param != 0 && i < n.op; param = p->decls.data[param].next, ++i) {
                const QualType type = expr_decl_type(w->s, param, w->t->body_inst);
                if (type == 0 || is_unresolved(w->s, type)) return;
            }
            if (w->of_call) check_lambda_captures(w, node);
            const bool before = w->unreached;
            const u32 outer = w->lambda;
            w->t->lambdas[w->t->lambda_count++] = node;
            w->lambda = node;
            instance_walk(w, n.last, depth + 1);
            --w->t->lambda_count;
            w->lambda = outer;
            w->unreached = before;
            return;
        }
        case NodeKind::If: {
            if (n.op != 0) {
                if (!w->of_call && !may_be_wrong_arithmetic(w, node, 0)) return;
                break;
            }
            u32 condition = n.first;
            if (n.reserved & 1) condition = p->nodes.data[condition].next;
            check_null_dereference(w, condition);
            break;
        }
        case NodeKind::DeclStmt:
            for (u32 d = n.ref; d < n.extra && d < p->decls.count; ++d) {
                const Decl& v = p->decls.data[d];
                if (v.kind != DeclKind::Var || v.init == 0) continue;
                if (p->nodes.data[v.init].kind == NodeKind::InitList && instance(w)) check_listed(w, v.init, instance_local_type(w, d));
                instance_walk(w, v.init, depth + 1);
                if (p->nodes.data[v.init].kind == NodeKind::ParenInit && instance(w)) check_constructed_arguments(w, instance_local_type(w, d), v.init, p->nodes.data[v.init].first, true);
                if (instance(w) && (w->lambda == 0 || w->of_call) && p->nodes.data[v.init].kind != NodeKind::InitList) {
                    u32 value = v.init;
                    if (p->nodes.data[value].kind == NodeKind::ParenInit) value = p->nodes.data[value].first == p->nodes.data[value].last ? p->nodes.data[value].first : 0;
                    if (value != 0) check_constant_conversion(w, value, instance_local_type(w, d));
                }
            }
            return;
        case NodeKind::MemInit:
            if (n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::Field && n.first != 0 && n.first == n.last) check_member_value(w, n.ref, n.first);
            break;
        case NodeKind::Return:
            if (n.first != 0 && w->result != 0 && (w->lambda == 0 || (w->of_call && w->lambda == w->called)) && p->nodes.data[n.first].kind != NodeKind::InitList) check_constant_conversion(w, n.first, w->result);
            break;
        case NodeKind::Binary:
            check_constant_beside_float(w, node);
            check_int_beside_float(w, n);
            check_sign_of_operands(w, n, node);
            check_float_equal(w, n);
            check_pointer_comparisons(w, n);
            check_tautological_numbers(w, n);
            if (static_cast<Tok>(n.op) != Tok::Plus) check_arithmetic(w, n);
            else if ((w->s->options.warnings.words[1] & kMoreIntegerOverflow) && written_here(p, n.tok)) check_constant_overflow(w, n, Tok::Plus);
            check_unsequenced(w, n); check_xor_as_power(w, n); check_negative_shift(w, n); check_null_dereference(w, n.first); check_null_dereference(w, n.last); break;
        case NodeKind::Assign:
            check_arithmetic(w, n); check_null_dereference(w, n.first); check_null_dereference(w, n.last);
            check_constant_assigned(w, n);
            check_operator_arguments(w, node);
            break;
        case NodeKind::Subscript: check_operator_arguments(w, node); break;
        case NodeKind::CStyleCast: case NodeKind::NamedCast: check_pointer_cast(w, node); check_cast_qualifiers(w, node); break;
        case NodeKind::Call:
            check_library_call(w, node);
            if (!instance(w)) break;
            check_listed_arguments(w, node);
            check_converted_arguments(w, node);
            // ("C(x)": a constructor's arguments.)
            if (n.first != 0 && (w->s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull))) {
                u32 decl = 0;
                u32 inst = 0;
                const Expr made = body_expr(w->t, node);
                if (made.category == kPrvalue && !body_callee(w->t, node, &decl, &inst)) check_constructed_arguments(w, made.type, node, p->nodes.data[n.first].next, false);
            }
            break;
        case NodeKind::Construct:
            if (instance(w) && n.first != 0 && (w->s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull)) && body_expr(w->t, node).category == kPrvalue) check_constructed_arguments(w, body_expr(w->t, node).type, node, p->nodes.data[n.first].next, false);
            break;
        default: break;
    }
    const bool branches = has_branches(w->s, n);
    const bool unreached = w->unreached;
    u32 condition = 0;
    const bool constexpr_if = n.kind == NodeKind::If && n.op != 0;
    const int chosen = constexpr_if || (branches && !unreached && minds_reach(w->s)) ? chosen_branch(w, n, &condition) : -1;
    if (constexpr_if && chosen < 0) return;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        const bool before = w->unreached;
        if (chosen >= 0 && never_taken(w, n, child, chosen, condition)) {
            if (constexpr_if) continue;  // (not made in the instance at all)
            w->unreached = true;
        }
        w->listed += n.kind == NodeKind::InitList;
        instance_walk(w, child, depth + 1);
        w->listed -= n.kind == NodeKind::InitList;
        w->unreached = before;
        if (!w->unreached && minds_reach(w->s)) w->unreached = may_end_at(w, n, child, branches, chosen, condition);
    }
    w->unreached = unreached;
}

void check_instance_mistakes(Sema* s, u32 decl, u32 inst) {
    const Parser* p = s->p;
    constexpr u64 wanted = kMoreWritableStrings | kMoreUnevaluated | kMoreConstantToFloat | kMoreConstantConversion | kMoreUnsequenced | kMoreIntToPointerCast | kMorePointerToIntCast | kMoreNullDereference | kMoreAbsoluteValue | kMoreTransposedMemset | kMoreMissingFieldInitializers | kMoreMissingBraces;
    if (!((s->options.warnings.words[1] & wanted) || (s->options.warnings.words[2] & kThirdWalked) || (s->options.warnings.words[0] & (kWarnDivisionByZero | kWarnShiftCountOverflow))) || p->lang_c || inst == 0 || decl >= p->decls.count) return;
    const Decl d = p->decls.data[decl];
    if (d.kind != DeclKind::Function || d.init == 0 || p->nodes.data[d.init].kind != NodeKind::Body || (d.flags & kDeclHidden)) return;
    // (Most instances are the standard library's, whose warnings are never given.)
    if (pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) return;
    Typer t = {};
    body_begin(s, &t, decl, inst);
    BugWalk w = {};
    w.s = s;
    w.t = &t;
    w.function = decl;
    const Node& body = p->nodes.data[d.init];
    ++s->warnings_only;
    const QualType function = decl_type(s, decl, inst);
    if (function != 0 && !is_unresolved(s, function) && canonical_type(s, function).kind == TypeKind::Function) w.result = canonical_type(s, function).a;
    for (u32 child = body.first; child != 0; child = p->nodes.data[child].next) {
        instance_walk(&w, child, 0);
        if (!w.unreached && minds_reach(s)) w.unreached = !surely_completes(&t, child, 0, true);
    }
    --s->warnings_only;
}

// The same of a generic lambda's body, typed by `t` for one call of it: clang makes those checks anew for each.
void check_call_mistakes(Sema* s, Typer* t, u32 function, u32 lambda, QualType called_as) {
    const Parser* p = s->p;
    const Node& n = p->nodes.data[lambda];
    if (!(s->options.warnings.words[2] & kThirdConversions) || p->lang_c || n.last == 0) return;
    BugWalk w = {};
    w.s = s;
    w.t = t;
    w.function = function;
    w.lambda = lambda;
    w.of_call = true;
    w.called = lambda;
    // ("-> int": what each "return" of its own is converted to.)
    const Type type = canonical_type(s, called_as);
    if (type.kind == TypeKind::Function && type.a != 0 && !is_unresolved(s, type.a)) w.result = type.a;
    // (The call may have been found in a header's template: the lambda is the program's all the same.)
    const u32 errors_only = s->errors_only;
    s->errors_only = 0;
    ++s->warnings_only;
    instance_walk(&w, n.last, 0);
    --s->warnings_only;
    s->errors_only = errors_only;
}

// The lambdas in the initializer of a variable that no function holds, whose bodies no function's walk reaches.
void initializer_lambdas(BugWalk* w, u32 decl, u32 node, u32 depth) {
    const Parser* p = w->s->p;
    if (node == 0 || depth > 100) return;
    const Node& n = p->nodes.data[node];
    if (n.kind == NodeKind::Lambda) {
        body_begin_variable(w->s, w->t, decl);
        check_lambda_body(w, node, 0, check_lambda_end(w, n));
        return;
    }
    if (n.kind == NodeKind::Type || n.kind == NodeKind::Sizeof || n.kind == NodeKind::Noexcept) return;
    for (u32 child = n.first; child != 0; child = p->nodes.data[child].next) {
        initializer_lambdas(w, decl, child, depth + 1);
        if (child == n.last) break;
    }
}

// The moves clang names in the initializer of a variable that no function holds, and what it says in the lambdas there.
void check_initializer_moves(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (!(s->options.warnings.words[0] & (kWarnStatementDefaults | kWarnStatementAll | kWarnReturnType | kWarnPessimizingMove | kWarnBitfieldEnum | kWarnBitfieldConstant | kWarnSingleBitfieldConstant | kWarnDangling | kWarnUninitialized | kWarnDivisionByZero | kWarnShiftCountOverflow) || s->options.warnings.words[1] != 0 || (s->options.warnings.words[2] & kThirdWalked)) || p->lang_c || (d.kind != DeclKind::Var && d.kind != DeclKind::Field && d.kind != DeclKind::Param) || d.init == 0) return;
    if ((d.flags & (kDeclTemplated | kDeclSpecialization | kDeclHidden)) || (p->scopes.data[d.scope].flags & kScopeTemplated)) {
        // (A number written for a member whose type no parameter changes is judged where it stands.)
        if (d.kind == DeclKind::Field && !(d.flags & kDeclHidden)) check_templated_member_number(s, decl);
        return;
    }
    const ScopeKind home = p->scopes.data[d.scope].kind;
    const bool arithmetic = (s->options.warnings.words[0] & (kWarnDivisionByZero | kWarnShiftCountOverflow)) != 0 || (s->options.warnings.words[1] & kMoreIntegerOverflow) != 0;
    Typer t = {};
    BugWalk w = {};
    w.s = s;
    w.t = &t;
    // (A default argument is looked at for its divisions and shifts alone.)
    if (d.kind == DeclKind::Param) {
        if (arithmetic && !decl_is_dependent(s, decl) && !pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) {
            body_begin_variable(s, &t, decl);
            instance_walk(&w, d.init, 0);
        }
        // (And for a constant that its type does not hold.)
        if (((s->options.warnings.words[1] & (kMoreConstantConversion | kMoreLiteralConversion | kMoreConstantToFloat | kMoreWritableStrings)) || (s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull))) && !decl_is_dependent(s, decl) && !pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) {
            body_begin_variable(s, &t, decl);
            const QualType type = decl_type(s, decl, 0);
            if (type != 0 && !is_unresolved(s, type)) check_constant_conversion(&w, d.init, type);
        }
        return;
    }
    if (home != ScopeKind::Namespace && home != ScopeKind::Class) return;
    initializer_lambdas(&w, decl, d.init, 0);
    // (The value of a "constexpr" variable that divides by zero is an error, said elsewhere.)
    if (((s->options.warnings.words[1] & (kMoreUnsequenced | kMoreXorAsPower | kMoreShiftCountNegative | kMoreNullDereference)) || (arithmetic && !has_specifier(s, decl, Kw::constexpr_))) && !pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) {
        body_begin_variable(s, &t, decl);
        const QualType type = decl_type(s, decl, 0);
        const TypeKind kind = type != 0 && !is_unresolved(s, type) ? canonical_type(s, type).kind : TypeKind::None;
        if (kind == TypeKind::Builtin || kind == TypeKind::Pointer) check_null_dereference(&w, d.init);
        instance_walk(&w, d.init, 0);
    }
    if (d.kind == DeclKind::Field) {
        body_begin_variable(s, &t, decl);
        check_bitfield_member(&w, decl, d.init);
        check_member_value(&w, decl, d.init);
    }
    // ("uint8 g = 300;" at namespace scope, and of a static member.)
    if (d.kind == DeclKind::Var && ((s->options.warnings.words[1] & (kMoreConstantConversion | kMoreLiteralConversion | kMoreConstantToFloat | kMoreWritableStrings)) || (s->options.warnings.words[2] & (kThirdConversions | kThirdZeroNull))) && !decl_is_dependent(s, decl) && !pp_in_system_header(p->pp, p->toks.data[d.tok].loc)) {
        body_begin_variable(s, &t, decl);
        const QualType type = decl_type(s, decl, 0);
        const Node& given = p->nodes.data[d.init];
        const u32 value = (given.kind == NodeKind::ParenInit || given.kind == NodeKind::InitList) && given.first == given.last ? given.first : d.init;
        if (type != 0 && !is_unresolved(s, type) && value != 0 && p->nodes.data[value].kind != NodeKind::InitList) check_constant_conversion(&w, value, type);
    }
    // (What no function holds has its lists looked at here.)
    if ((s->options.warnings.words[1] != 0 || (s->options.warnings.words[2] & kThirdWalked) || (s->options.warnings.words[0] & (kWarnBitfieldConstant | kWarnSingleBitfieldConstant))) && d.kind == DeclKind::Var && home == ScopeKind::Namespace) {
        body_begin_variable(s, &t, decl);
        if (p->nodes.data[d.init].kind == NodeKind::InitList) check_listed(&w, d.init, decl_type(s, decl, 0));
        if (p->nodes.data[d.init].kind == NodeKind::ParenInit) check_constructed_arguments(&w, decl_type(s, decl, 0), d.init, p->nodes.data[d.init].first, true);
        const Node& made = p->nodes.data[d.init];
        const u32 list = made.kind == NodeKind::Construct && made.first != 0 ? p->nodes.data[made.first].next : 0;
        if (made.kind == NodeKind::Construct) check_constructed_arguments(&w, decl_type(s, decl, 0), d.init, list, false);  // ("K k = K("x");")
        if (list != 0 && p->nodes.data[list].kind == NodeKind::InitList) check_listed(&w, list, decl_type(s, decl, 0));
    }
    if ((s->options.warnings.words[0] & kWarnUninitialized) && d.kind == DeclKind::Var && home == ScopeKind::Namespace) {
        body_begin_variable(s, &t, decl);
        check_unset_reads(&w, d.init, decl_type(s, decl, 0), Unset{decl, false, 0, 0});
    }
    if (s->options.warnings.words[0] & kWarnDangling) {
        body_begin_variable(s, &t, decl);
        check_closure_captures(&w, d.init, decl_type(s, decl, 0), 0);
        check_dangling(&w, d.init, decl_type(s, decl, 0));
    }
    if (!(s->options.warnings.words[0] & kWarnPessimizingMove)) return;
    const Node& n = p->nodes.data[d.init];
    const bool wrapped = n.kind == NodeKind::ParenInit || n.kind == NodeKind::InitList;
    if (wrapped ? !any_moved(&w, n.first) : std_move_argument(&w, unparenthesized(p, d.init)) == 0) return;
    body_begin_variable(s, &t, decl);
    check_move_into(&w, d.init, decl_type(s, decl, 0));
}

// -Woverloaded-virtual: a member function that hides a virtual function of a base.
void check_hidden_virtual(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (!(s->options.warnings.words[0] & kWarnOverloadedVirtual) || d.kind != DeclKind::Function || d.scope == 0 || d.name >= kNameSpecial || (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclHidden | kDeclFriend))) return;
    const Scope& home = p->scopes.data[d.scope];
    // (Said where it is declared in the class, not at a definition outside it.)
    if (home.kind != ScopeKind::Class || (home.flags & kScopeTemplated) || d.parent != home.owner || has_specifier(s, decl, Kw::static_)) return;
    if (const u32 hidden = hides_virtual(s, home.owner, decl)) sema_report_more(s, d.tok, DiagSeverity::Warning, DiagCode::OverloadedVirtual, p->decls.data[hidden].tok, Str{});
}

// "const int x;" of a variable: one that is const must be given a value, [dcl.init]/7, but for an object of a class that makes itself.
void check_const_variable_given_value(Sema* s, u32 decl) {
    const Parser* p = s->p;
    const Decl& d = p->decls.data[decl];
    if (p->lang_c || d.kind != DeclKind::Var || d.init != 0 || d.name == 0 || d.name >= kNameSpecial) return;
    if (d.flags & (kDeclTemplated | kDeclSpecialization | kDeclFriend | kDeclHidden | kDeclPack | kDeclLambda)) return;
    const Scope& home = p->scopes.data[d.scope];
    if (home.kind == ScopeKind::TemplateParams) return;
    // (A local of a template whose type the parameters have no part in is wrong in the template itself.)
    const bool templated_local = (home.kind == ScopeKind::Block || home.kind == ScopeKind::Function) && decl_is_dependent(s, decl);
    if ((home.flags & kScopeTemplated) && !templated_local) return;
    if (home.kind == ScopeKind::Class) {
        // "const S C::m;" outside the class defines the member, which needs the value unless the class gave it one.
        if (d.tok == 0 || !tok_is(s, d.tok - 1, Tok::ColonColon)) return;
        // (The class's own declaration is found among its members. An array without a bound there is left be.)
        bool declared = false;
        for (u32 member = home.owner != 0 ? p->decls.data[home.owner].first_child : 0; member != 0; member = p->decls.data[member].next) {
            const Decl& m = p->decls.data[member];
            if (member == decl || m.name != d.name || m.kind != DeclKind::Var) continue;
            if (m.init != 0) return;
            declared = true;
        }
        if (!declared) return;
        const QualType own = decl_type(s, decl, 0);
        if (own == 0 || is_unresolved(s, own) || canonical_type(s, own).kind == TypeKind::Array) return;
    }
    const DeclSyntax* x = syntax_or_null(s, decl);
    if (x == nullptr || x->decl_end <= d.tok || (!tok_is(s, x->decl_end, Tok::Semi) && !tok_is(s, x->decl_end, Tok::Comma))) return;
    // ('extern "C" const int x;' only declares it, [dcl.link]/8.)
    if (x->spec_first >= 2 && tok_is(s, x->spec_first - 1, Tok::StringLiteral) && kw_at(s, x->spec_first - 2) == Kw::extern_) return;
    // (With "__declspec(dllimport)" or "selectany" it may be defined elsewhere. "auto [a, b]" declares its names with no value of their own.)
    // (But "dllexport" alone defines it here.)
    bool exported_only = false;
    for (u32 t = x->spec_first; has_specifier(s, decl, Kw::declspec) && t < d.tok; ++t) {
        if (tok_at(s, t).kind != Tok::Identifier) continue;
        const Str word = ident_text(s, tok_at(s, t).ident);
        if (str_eq(word, str_lit("dllexport"))) exported_only = true;
        if (str_eq(word, str_lit("selectany")) || str_eq(word, str_lit("dllimport"))) {
            exported_only = false;
            break;
        }
    }
    if (has_specifier(s, decl, Kw::extern_) || has_specifier(s, decl, Kw::typedef_) || (has_specifier(s, decl, Kw::declspec) && !exported_only) ||
        has_specifier(s, decl, Kw::auto_))
        return;
    if (decl_is_dependent(s, decl) && !(templated_local && local_of_fixed_type(s, decl, 0))) return;
    QualType type = templated_local ? decl_type_written(s, decl) : decl_type(s, decl, 0);
    if (type == 0 || is_unresolved(s, type)) return;
    while (!(canonical(s, type) & kQualConst) && canonical_type(s, type).kind == TypeKind::Array) type = canonical_type(s, type).a;
    if (!(canonical(s, type) & kQualConst) || const_default_inits(s, type, 0) != 0) return;
    sema_report(s, d.tok, DiagSeverity::Error, DiagCode::ConstWithoutValue);
}

}  // namespace uc
