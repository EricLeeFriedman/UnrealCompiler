// Statements and function bodies.
#include "parse/parse_internal.h"

namespace uc {

namespace {

// After "(" of if, switch or while: [init-statement] condition, up to the ")".
bool parse_condition(Parser* p, bool allow_init) {
    for (u32 part = 0; part < 2; ++part) {
        if (allow_init && part == 0 && eat(p, Tok::Semi)) continue;
        bool ok = true;
        if (at_kw(p, Kw::using_)) {
            // An alias declaration as the init-statement; it takes its own ";".
            if (!parse_declaration(p, DeclCtx::Block)) return false;
            continue;
        }
        if (starts_declaration(p)) {
            ok = parse_condition_declaration(p);
        } else {
            ok = parse_expression(p);
        }
        if (!ok) return false;
        if (!(allow_init && part == 0 && eat(p, Tok::Semi))) break;
    }
    return expect(p, Tok::RParen, "expected ')' after the condition");
}

bool parse_declaration_or_expression_statement(Parser* p) {
    if (starts_declaration(p)) return parse_declaration(p, DeclCtx::Block);
    return parse_expression(p) && expect(p, Tok::Semi, "expected ';' after the expression");
}

bool parse_for(Parser* p) {
    bump(p);  // for
    if (!expect(p, Tok::LParen, "expected '(' after for")) return false;
    u32 saved_greater = nest_begin(p);
    bool ok = true;
    bool range = false;
    // Up to two parts may come before a range-for's declaration: "for (init; decl : range)".
    for (u32 part = 0; ok && part < 2 && !range; ++part) {
        if (eat(p, Tok::Semi)) {
            if (part == 1) break;
            continue;
        }
        if (at_kw(p, Kw::using_)) {
            ok = parse_declaration(p, DeclCtx::Block);
        } else if (starts_declaration(p)) {
            ok = parse_simple_declaration(p, DeclCtx::Block, kEndFor, &range);
        } else {
            ok = parse_expression(p) && expect(p, Tok::Semi, "expected ';' in the for statement");
        }
        if (part == 1) break;
    }
    if (ok && range) {
        bump(p);  // :
        ok = parse_initializer_clause(p);
    } else if (ok) {
        if (!at(p, Tok::RParen)) ok = parse_expression(p);
    }
    nest_end(p, saved_greater);
    return ok && expect(p, Tok::RParen, "expected ')' after the for statement's head") && parse_statement(p);
}

bool parse_handlers(Parser* p) {
    while (at_kw(p, Kw::catch_)) {
        bump(p);
        if (!expect(p, Tok::LParen, "expected '(' after catch")) return false;
        u32 outer_scope = p->scope;
        scope_push(p, ScopeKind::Block, 0);
        bool ok = true;
        if (!eat(p, Tok::Ellipsis)) {
            DeclSpec ds = {};
            ok = parse_decl_specifiers(p, &ds, DeclCtx::Param) && (ds.has_type || fail(p, "expected the exception's type"));
            Declarator d = {};
            ok = ok && parse_declarator(p, &d, 0);
            if (ok) {
                u32 decl = declare(p, DeclKind::Var, d.has_name ? d.name : 0, d.has_name ? d.name_tok : ds.first_tok, p->scope, 0);
                adopt(p, &ds.orphans, decl);
                adopt(p, &d.params, decl);
            }
        }
        ok = ok && expect(p, Tok::RParen, "expected ')' after the exception declaration") && parse_compound_statement(p);
        p->scope = outer_scope;
        if (!ok) return false;
    }
    return true;
}

// A statement in its own scope: the body of an if, a loop.
bool parse_substatement(Parser* p) { return parse_statement(p); }

}  // namespace

bool parse_compound_statement(Parser* p) {
    if (!at(p, Tok::LBrace)) return fail(p, "expected '{'");
    if (p->tentative != 0) return skip_balanced(p);
    bump(p);
    u32 outer_scope = p->scope;
    u32 saved_greater = nest_begin(p);
    scope_push(p, ScopeKind::Block, 0);
    bool ok = true;
    while (ok && !at(p, Tok::RBrace)) {
        if (at(p, Tok::Eof)) {
            ok = fail(p, "expected '}' to end the block");
            break;
        }
        ok = parse_statement(p);
    }
    if (ok) bump(p);
    p->scope = outer_scope;
    nest_end(p, saved_greater);
    return ok;
}

bool parse_function_body(Parser* p) {
    bool is_try = eat_kw(p, Kw::try_);
    if (eat(p, Tok::Colon)) {
        for (;;) {
            NameInfo n = {};
            if (at_kw(p, Kw::decltype_)) {
                bump(p);
                if (!at(p, Tok::LParen) || !skip_balanced(p)) return fail(p, "expected '(' after decltype");
            } else {
                eat_kw(p, Kw::typename_);
                if (!parse_name(p, &n, kNameWantType)) return false;
            }
            if (at(p, Tok::LParen)) {
                bump(p);
                u32 saved = nest_begin(p);
                bool ok = parse_expression_list(p, Tok::RParen);
                nest_end(p, saved);
                if (!ok) return false;
            } else if (at(p, Tok::LBrace)) {
                if (!parse_braced_init_list(p)) return false;
            } else {
                return fail(p, "expected '(' or '{' in the member initializer");
            }
            eat(p, Tok::Ellipsis);
            if (!eat(p, Tok::Comma)) break;
        }
    }
    if (!parse_compound_statement(p)) return false;
    return !is_try || parse_handlers(p);
}

bool parse_statement(Parser* p) {
    skip_attributes(p);
    const PpToken& t = cur(p);
    switch (t.kind) {
        case Tok::LBrace: return parse_compound_statement(p);
        case Tok::Semi:
            bump(p);
            return true;
        case Tok::Identifier: break;
        case Tok::ColonColon: return parse_declaration_or_expression_statement(p);
        default: return parse_expression(p) && expect(p, Tok::Semi, "expected ';' after the expression");
    }
    switch (kw_of(t)) {
        case Kw::none:
            if (peek(p).kind == Tok::Colon) {
                // A label.
                bump(p);
                bump(p);
                skip_attributes(p);
                return at(p, Tok::RBrace) || parse_statement(p);
            }
            return parse_declaration_or_expression_statement(p);
        case Kw::case_: {
            bump(p);
            u32 saved = nest_begin(p);
            bool ok = parse_constant_expression(p);
            if (ok && eat(p, Tok::Ellipsis)) ok = parse_constant_expression(p);  // GNU: case 1 ... 3
            nest_end(p, saved);
            if (!ok || !expect(p, Tok::Colon, "expected ':' after case")) return false;
            return at(p, Tok::RBrace) || parse_statement(p);
        }
        case Kw::default_:
            bump(p);
            if (!expect(p, Tok::Colon, "expected ':' after default")) return false;
            return at(p, Tok::RBrace) || parse_statement(p);
        case Kw::if_: {
            bump(p);
            eat_kw(p, Kw::constexpr_);
            u32 outer_scope = p->scope;
            scope_push(p, ScopeKind::Block, 0);
            bool ok = true;
            if (at(p, Tok::Exclaim) || at_kw(p, Kw::consteval_)) {
                eat(p, Tok::Exclaim);
                bump(p);  // consteval
                ok = parse_compound_statement(p);
            } else {
                ok = expect(p, Tok::LParen, "expected '(' after if");
                if (ok) {
                    u32 saved = nest_begin(p);
                    ok = parse_condition(p, true);
                    nest_end(p, saved);
                }
                ok = ok && parse_substatement(p);
            }
            if (ok && eat_kw(p, Kw::else_)) ok = parse_substatement(p);
            p->scope = outer_scope;
            return ok;
        }
        case Kw::switch_:
        case Kw::while_: {
            bool is_switch = kw_of(t) == Kw::switch_;
            bump(p);
            u32 outer_scope = p->scope;
            scope_push(p, ScopeKind::Block, 0);
            bool ok = expect(p, Tok::LParen, "expected '('");
            if (ok) {
                u32 saved = nest_begin(p);
                ok = parse_condition(p, is_switch);
                nest_end(p, saved);
            }
            ok = ok && parse_substatement(p);
            p->scope = outer_scope;
            return ok;
        }
        case Kw::do_: {
            bump(p);
            if (!parse_substatement(p)) return false;
            if (!eat_kw(p, Kw::while_)) return fail(p, "expected while after the do statement's body");
            if (!expect(p, Tok::LParen, "expected '(' after while")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_expression(p);
            nest_end(p, saved);
            return ok && expect(p, Tok::RParen, "expected ')'") && expect(p, Tok::Semi, "expected ';' after the do statement");
        }
        case Kw::for_: {
            u32 outer_scope = p->scope;
            scope_push(p, ScopeKind::Block, 0);
            bool ok = parse_for(p);
            p->scope = outer_scope;
            return ok;
        }
        case Kw::return_:
        case Kw::co_return_:
            bump(p);
            if (!at(p, Tok::Semi) && !parse_initializer_clause(p)) return false;
            // "return a, b;"
            while (eat(p, Tok::Comma)) {
                if (!parse_assignment_expression(p)) return false;
            }
            return expect(p, Tok::Semi, "expected ';' after return");
        case Kw::break_:
        case Kw::continue_:
        case Kw::seh_leave:
            bump(p);
            return expect(p, Tok::Semi, "expected ';'");
        case Kw::goto_:
            bump(p);
            if (eat(p, Tok::Star)) {
                if (!parse_expression(p)) return false;
            } else if (at_ident(p)) {
                bump(p);
            } else {
                return fail(p, "expected a label after goto");
            }
            return expect(p, Tok::Semi, "expected ';' after goto");
        case Kw::try_:
            bump(p);
            return parse_compound_statement(p) && parse_handlers(p);
        case Kw::seh_try:
            bump(p);
            if (!parse_compound_statement(p)) return false;
            if (eat_kw(p, Kw::seh_except)) {
                if (!expect(p, Tok::LParen, "expected '(' after __except")) return false;
                u32 saved = nest_begin(p);
                bool ok = parse_expression(p);
                nest_end(p, saved);
                return ok && expect(p, Tok::RParen, "expected ')'") && parse_compound_statement(p);
            }
            if (eat_kw(p, Kw::seh_finally)) return parse_compound_statement(p);
            return fail(p, "expected __except or __finally");
        case Kw::asm_:
            bump(p);
            while (at_kw(p, Kw::volatile_) || at_kw(p, Kw::inline_) || at_kw(p, Kw::goto_)) bump(p);
            if (!(at(p, Tok::LParen) || at(p, Tok::LBrace)) || !skip_balanced(p)) return fail(p, "expected the asm statement's text");
            eat(p, Tok::Semi);
            return true;
        case Kw::if_exists:
        case Kw::if_not_exists:
            bump(p);
            if (!at(p, Tok::LParen) || !skip_balanced(p)) return fail(p, "expected '('");
            if (!at(p, Tok::LBrace) || !skip_balanced(p)) return fail(p, "expected '{'");
            return true;
        case Kw::label:
            while (!at(p, Tok::Semi) && !at(p, Tok::Eof)) bump(p);
            return expect(p, Tok::Semi, "expected ';'");
        default: return parse_declaration_or_expression_statement(p);
    }
}

}  // namespace uc
