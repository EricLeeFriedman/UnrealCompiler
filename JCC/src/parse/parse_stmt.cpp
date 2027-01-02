// Statements and function bodies.
#include "parse/parse_internal.h"

namespace uc {

namespace {

// A declaration in a statement's place: leaves a DeclStmt.
bool parse_declaration_statement(Parser* p) {
    u32 tok = p->pos;
    u64 first = p->decls.count;
    bool is_static_assert = at_kw(p, Kw::static_assert_);
    const u32 asserts = p->static_asserts.count;
    bool ok = parse_declaration(p, DeclCtx::Block);
    // A static_assert declares nothing (an empty DeclStmt): what a lambda in it declares is the
    // lambda's own ("static_assert(!std::is_same<decltype(_Reason), EInvalidateWidgetReason>::value
    // || ...)" of SLATE_ADD_MEMBER_ATTRIBUTE_DEFINITION), not the block's.
    p->node = node_decls(p, tok, is_static_assert ? p->decls.count : first);
    if (is_static_assert && p->node != 0 && p->static_asserts.count != asserts) {
        Node& n = p->nodes.data[p->node];
        n.op = 1;
        n.ref = n.extra = p->static_asserts.count - 1;  // (after those of a lambda in its condition)
    }
    return ok;
}

// After "(" of if, switch or while: [init-statement] condition, up to the ")". Both become
// children of `parent`; *has_init says whether there was an init-statement.
// An alias may stand in an init-statement; "using N::x;" and, as clang has it, "using enum E;" may not. (Reads on.)
static void refuse_using_declaration(Parser* p) {
    if (at_kw(p, Kw::using_) && p->tentative == 0 && p->pos + 2 < p->toks.count && p->toks.data[p->pos + 2].kind != Tok::Equal && p->toks.data[p->pos + 2].kind != Tok::LSquare)
        fail(p, "expected '=': only a declaration of an alias can stand here");
}

// "while (T(a)(b))": a condition's variable takes no value in parentheses, so what ends the condition after two groups is a call of
// the cast, not a declaration of "a".
static bool starts_call_of_cast(Parser* p, bool before_semi = false) {
    if (p->lang_c) return false;
    Mark mark = look_begin(p);
    DeclSpec ds = {};
    const bool result = parse_decl_specifiers(p, &ds, DeclCtx::Block) && at(p, Tok::LParen) && skip_balanced(p) && at(p, Tok::LParen) && skip_balanced(p) && (at(p, Tok::RParen) || (before_semi && at(p, Tok::Semi)));
    look_end(p, mark);
    return result;
}

bool parse_condition(Parser* p, bool allow_init, u32 parent, bool* has_init) {
    for (u32 part = 0; part < 2; ++part) {
        if (allow_init && part == 0 && at(p, Tok::Semi)) {
            node_add(p, parent, node_new(p, NodeKind::Null, p->pos));
            bump(p);
            *has_init = true;
            continue;
        }
        bool ok = true;
        if (at_kw(p, Kw::using_) || (allow_init && part == 0 && at_kw(p, Kw::enum_))) {
            // An alias declaration as the init-statement, or an enumeration's ("if (enum { N = 4 };
            // n < N)"); it takes its own ";".
            refuse_using_declaration(p);
            if (!parse_declaration_statement(p)) return false;
            node_add(p, parent, p->node);
            *has_init = true;
            continue;
        }
        if (starts_declaration(p) && !starts_call_of_cast(p)) {
            u32 tok = p->pos;
            u64 first = p->decls.count;
            ok = parse_condition_declaration(p);
            p->node = node_decls(p, tok, first);
        } else {
            ok = parse_expression(p);
        }
        if (!ok) return false;
        node_add(p, parent, p->node);
        if (!(allow_init && part == 0 && eat(p, Tok::Semi))) break;
        *has_init = true;
    }
    return expect(p, Tok::RParen, "expected ')' after the condition");
}

bool parse_declaration_or_expression_statement(Parser* p) {
    if (starts_declaration(p)) return parse_declaration_statement(p);
    return parse_expression(p) && expect(p, Tok::Semi, "expected ';' after the expression");
}

bool parse_substatement(Parser* p);

// Notes a body that is no block, for -Wmisleading-indentation. `body`: its first token.
static void note_bare_body(Parser* p, u32 statement, u32 body) {
    if (p->tentative != 0 || p->toks.data[body].kind == Tok::LBrace || p->toks.data[p->pos].kind == Tok::Semi || p->toks.data[p->pos].kind == Tok::RBrace || p->toks.data[p->pos].kind == Tok::Eof) return;
    p->bare_bodies.push(BareBody{statement, body, p->pos});
}
// "for (; bool(x);)": a condition that declares has an initializer, so a parenthesized name
// with none before the ";" is a cast.
bool starts_cast_before_semi(Parser* p) {
    Mark mark = look_begin(p);
    DeclSpec ds = {};
    bool result = parse_decl_specifiers(p, &ds, DeclCtx::Block) && at(p, Tok::LParen) && skip_balanced(p) && at(p, Tok::Semi);
    look_end(p, mark);
    return result;
}

// "for (auto x : x)", "for (const auto& [SC, _] : SC)": the range names what is outside, as the variable and the names of
// a structured binding are in scope in the loop's body alone, [stmt.ranged]/1. Takes those that declarations [first, end) made
// in this scope out of it, or puts them back.
void hide_range_variables(Parser* p, u32 first, u32 end, bool hide) {
    for (u32 i = first; i < end; ++i) {
        // (The latest first to hide, the earliest first to put back.)
        const u32 decl = hide ? end - 1 - (i - first) : i;
        const Decl& d = p->decls.data[decl];
        if ((d.kind != DeclKind::Var && d.kind != DeclKind::Binding) || d.scope != p->scope || d.name == 0) continue;
        p->names.put((u64{d.scope} << 32) | d.name, hide ? d.prev_named : decl);
    }
}

bool parse_for(Parser* p) {
    u32 for_tok = p->pos;
    bump(p);  // for
    if (!expect(p, Tok::LParen, "expected '(' after for")) return false;
    u32 saved_greater = nest_begin(p);
    bool ok = true;
    bool range = false;
    u32 parts[2] = {};
    u32 range_decl = 0;
    u32 range_first = 0;  // the declarations of the range-for's variable: [range_first, range_end)
    u32 range_end = 0;
    // Up to two parts may come before a range-for's declaration: "for (init; decl : range)".
    for (u32 part = 0; ok && part < 2 && !range; ++part) {
        if (eat(p, Tok::Semi)) {
            if (part == 1) break;
            continue;
        }
        if (at_kw(p, Kw::using_)) {
            refuse_using_declaration(p);
            ok = parse_declaration_statement(p);
            parts[part] = p->node;
        } else if (starts_declaration(p) && !(part == 1 && (starts_cast_before_semi(p) || starts_call_of_cast(p, true)))) {
            u32 tok = p->pos;
            u64 first = p->decls.count;
            ok = parse_simple_declaration(p, DeclCtx::Block, kEndFor, &range);
            u32 made = node_decls(p, tok, first);
            // ("for (static int x : a)", and "for (; static int x = f();)": neither declares a static variable.)
            if (ok && (range || part == 1) && p->tentative == 0 && !p->lang_c && first < p->decls.count) {
                const Kw word = kw_of(p->toks.data[tok]);
                if (word == Kw::static_ || word == Kw::extern_ || word == Kw::thread_local_) fail(p, "a loop's variable has no storage class");  // (and read on)
            }
            // (C: the first part of a "for" declares variables, "auto" or "register", and the condition declares nothing.)
            if (ok && p->lang_c && p->tentative == 0) {
                const Kw word = kw_of(p->toks.data[tok]);
                bool variable = false;
                bool other = part == 1 || word == Kw::static_ || word == Kw::extern_ || word == Kw::thread_local_;
                for (u32 one = static_cast<u32>(first); one < p->decls.count; ++one) {
                    const Decl& d = p->decls.data[one];
                    if (d.scope != p->scope) continue;
                    variable = variable || d.kind == DeclKind::Var;
                    other = other || d.kind == DeclKind::Function || d.kind == DeclKind::Typedef;
                }
                if (other || !variable) fail(p, "a for loop declares only variables");  // (and read on)
            }
            if (range && p->tentative == 0 && !p->lang_c) {
                // ("for (struct S {} s : a)": a range-for's declaration defines no type, [stmt.ranged].)
                const Kw word = kw_of(p->toks.data[tok]);
                if (word == Kw::struct_ || word == Kw::class_ || word == Kw::union_ || word == Kw::enum_) {
                    u32 at = tok + 1;
                    while (at < p->pos && (p->toks.data[at].kind == Tok::Identifier || p->toks.data[at].kind == Tok::ColonColon)) ++at;
                    if (at < p->pos && p->toks.data[at].kind == Tok::LBrace) fail(p, "a range-for's declaration cannot define a type");  // (and read on)
                }
            }
            if (range) {
                range_decl = made;
                range_first = static_cast<u32>(first);
                range_end = p->decls.count;
            } else {
                parts[part] = made;
                // ("for (; int x;)": a condition that declares gives its variable a value.)
                if (ok && part == 1 && p->tentative == 0 && !p->lang_c) {
                    bool valued = false;
                    for (u32 one = static_cast<u32>(first); one < p->decls.count; ++one) {
                        const Decl& d = p->decls.data[one];
                        valued = valued || d.kind == DeclKind::Decomposition || (d.kind == DeclKind::Var && d.init != 0 && p->toks.data[d.tok + 1].kind != Tok::LParen);
                    }
                    if (!valued) fail(p, "a for loop's condition that declares needs a value");  // (and read on)
                }
            }
        } else {
            ok = parse_expression(p);
            parts[part] = p->node;
            ok = ok && expect(p, Tok::Semi, "expected ';' in the for statement");
        }
        if (part == 1) break;
    }
    u32 made = node_new(p, range ? NodeKind::RangeFor : NodeKind::For, for_tok);
    if (ok && range) {
        if (parts[0] != 0) {
            node_add(p, made, parts[0]);
            if (made != 0) p->nodes.data[made].reserved = 1;
        }
        node_add(p, made, range_decl);
        bump(p);  // :
        hide_range_variables(p, range_first, range_end, true);
        // (An expression, commas and all, or a list in braces.)
        ok = at(p, Tok::LBrace) ? parse_initializer_clause(p) : parse_expression(p);
        hide_range_variables(p, range_first, range_end, false);
        if (ok) node_add(p, made, p->node);
    } else if (ok) {
        node_add(p, made, parts[0] != 0 ? parts[0] : node_new(p, NodeKind::None, for_tok));
        node_add(p, made, parts[1] != 0 ? parts[1] : node_new(p, NodeKind::None, for_tok));
        p->node = 0;
        if (!at(p, Tok::RParen)) ok = parse_expression(p);
        node_add(p, made, p->node != 0 ? p->node : node_new(p, NodeKind::None, for_tok));
    }
    nest_end(p, saved_greater);
    const u32 body = p->pos + 1;
    ok = ok && expect(p, Tok::RParen, "expected ')' after the for statement's head") && parse_substatement(p);
    if (ok) note_bare_body(p, for_tok, body);
    if (ok) node_add(p, made, p->node);
    p->node = made;
    return ok;
}

// The handlers after a try block become children of `parent`.
bool parse_handlers(Parser* p, u32 parent) {
    while (at_kw(p, Kw::catch_)) {
        u32 made = node_new(p, NodeKind::Handler, p->pos);
        bump(p);
        if (!expect(p, Tok::LParen, "expected '(' after catch")) return false;
        u32 outer_scope = p->scope;
        scope_push(p, ScopeKind::Block, 0);
        p->scopes.data[p->scope].reserved = kScopeOfStatement;
        bool ok = true;
        if (!eat(p, Tok::Ellipsis)) {
            u32 tok = p->pos;
            u64 first = p->decls.count;
            DeclSpec ds = {};
            ok = parse_decl_specifiers(p, &ds, DeclCtx::Param) && (ds.has_type || fail(p, "expected the exception's type"));
            if (ok && ds.defines_tag && !p->lang_c && p->tentative == 0) fail(p, "a type cannot be defined in a handler");  // (and read on)
            Declarator d = {};
            ok = ok && parse_declarator(p, &d, 0);
            if (ok) {
                u32 decl = declare(p, DeclKind::Var, d.has_name ? d.name : 0, d.has_name ? d.name_tok : ds.first_tok, p->scope, 0);
                adopt(p, &ds.orphans, decl);
                adopt(p, &d.params, decl);
                if (decl != 0) {
                    DeclSyntax* syntax = syntax_of(p, decl);
                    syntax->spec_first = ds.first_tok;
                    syntax->spec_end = ds.end_tok;
                    syntax->decl_first = d.first_tok;
                    syntax->decl_end = d.end_tok;
                    syntax->extra |= kSyntaxHandler;
                    // ("catch (auto a)": a handler's type is written.)
                    if (ds.is_auto && !p->lang_c && p->tentative == 0) fail(p, "'auto' is not allowed in an exception declaration");  // (and read on)
                }
                node_add(p, made, node_decls(p, tok, first));
            }
        }
        ok = ok && expect(p, Tok::RParen, "expected ')' after the exception declaration") && parse_compound_statement(p);
        p->scope = outer_scope;
        if (!ok) return false;
        node_add(p, made, p->node);
        node_add(p, parent, made);
    }
    return true;
}

// A statement in its own scope: the body of an if, a loop.
bool parse_substatement(Parser* p) {
    // (One that is a block has its own scope already.)
    if (at(p, Tok::LBrace) || p->tentative != 0 || p->lang_c) return parse_statement(p);
    u32 outer_scope = p->scope;
    scope_push(p, ScopeKind::Block, 0);
    p->scopes.data[p->scope].reserved = kScopeOfSubstatement;
    bool ok = parse_statement(p);
    p->scope = outer_scope;
    return ok;
}

// A statement that is a keyword and ";".
bool parse_keyword_statement(Parser* p, NodeKind kind) {
    p->node = node_new(p, kind, p->pos);
    bump(p);
    return expect(p, Tok::Semi, "expected ';'");
}

// What a label, case or default is put in front of: a statement, or nothing before "}".
bool parse_labelled(Parser* p, u32 made) {
    bool has_statement = !at(p, Tok::RBrace);
    bool ok = !has_statement || parse_statement(p);
    if (ok && has_statement) node_add(p, made, p->node);
    p->node = made;
    return ok;
}

// "__if_exists (T::x) { ... }" in a template, at the "{": an "if constexpr (requires { T::x; })"
// of the group, which each instance takes or not ("requires" asks whether the class has the
// member, a type one included).
static bool exists_in_instance(Parser* p, u32 first, u32 condition, NameExists wanted) {
    const u32 group = p->pos;
    u32 made = node_new(p, NodeKind::If, first);
    u32 whole = node_new(p, NodeKind::Requires, condition);
    u32 requirement = node_new(p, NodeKind::Requirement, condition);
    if (requirement != 0) p->nodes.data[requirement].reserved |= kRequirementNamed;
    p->pos = condition + 1;
    if (!parse_expression(p)) return false;
    node_add(p, requirement, p->node);
    node_add(p, whole, requirement);
    node_add(p, made, whole);
    p->pos = group;
    if (wanted == NameExists::No) node_add(p, made, node_new(p, NodeKind::Null, group));
    if (!parse_compound_statement(p)) return false;
    node_add(p, made, p->node);
    if (made != 0) {
        p->nodes.data[made].op = 1;
        p->nodes.data[made].reserved = wanted == NameExists::No ? 2 : 0;
    }
    p->node = made;
    return true;
}

}  // namespace

// Whether the '}' at p->pos is a stray one inside parentheses that the statement from `first` opened and that close soon
// after it, "if (} <= x) {": it ends no block, and what follows is still in this one. ("f)(;" opens one that never closes.)
static bool stray_in_parentheses(const Parser* p, u32 first) {
    int open = 0;
    u64 braces = 0;  // of the last 64 open, a bit for each, the innermost lowest: set for a '{'
    u32 depth = 0;
    for (u32 i = first; i < p->pos; ++i) {
        const Tok kind = p->toks.data[i].kind;
        if (kind == Tok::LParen || kind == Tok::LBrace) {
            braces = braces << 1 | (kind == Tok::LBrace ? 1u : 0u);
            ++depth;
        } else if ((kind == Tok::RParen || kind == Tok::RBrace) && depth != 0) {
            braces >>= 1;
            --depth;
        }
        if (kind == Tok::LParen) ++open;
        if (kind == Tok::RParen) --open;
    }
    if (depth == 0 || (braces & 1)) return false;
    for (u32 i = p->pos + 1; open > 0 && i < p->pos + 40 && i < p->toks.count; ++i) {
        const Tok kind = p->toks.data[i].kind;
        if (kind == Tok::Semi || kind == Tok::LBrace || kind == Tok::Eof) return false;
        if (kind == Tok::LParen) ++open;
        if (kind == Tok::RParen && --open == 0) return true;
    }
    return false;
}

bool parse_compound_statement(Parser* p) {
    if (!at(p, Tok::LBrace)) return fail(p, "expected '{'");
    p->node = 0;
    if (p->tentative != 0) return skip_balanced(p);
    u32 made = node_new(p, NodeKind::Compound, p->pos);
    bump(p);
    u32 outer_scope = p->scope;
    u32 saved_greater = nest_begin(p);
    scope_push(p, ScopeKind::Block, 0);
    u32 block_scope = p->scope;
    bool ok = true;
    u32 groups = 0;  // of "__if_exists (x) {" whose condition holds: their statements are this block's
    while (ok && (groups != 0 || !at(p, Tok::RBrace))) {
        if (at(p, Tok::Eof)) {
            ok = fail(p, "expected '}' to end the block");
            break;
        }
        if (groups != 0 && at(p, Tok::RBrace)) {
            bump(p);
            --groups;
            continue;
        }
        if (at_kw(p, Kw::if_exists) || at_kw(p, Kw::if_not_exists)) {
            const u32 keyword = p->pos;
            const NameExists wanted = at_kw(p, Kw::if_exists) ? NameExists::Yes : NameExists::No;
            bump(p);
            NameExists exists = NameExists::NotKnown;
            ok = parse_exists_condition(p, &exists);
            if (!ok) break;
            if (exists == wanted && eat(p, Tok::LBrace)) {
                // (No warning says that a variable named in the group is unused.)
                for (u32 i = p->pos, depth = 1; i < p->toks.count && depth != 0 && p->toks.data[i].kind != Tok::Eof; ++i) {
                    const PpToken& word = p->toks.data[i];
                    if (word.kind == Tok::LBrace) ++depth;
                    if (word.kind == Tok::RBrace) --depth;
                    if (word.kind == Tok::Identifier) p->pragma_unused.push(PragmaUnused{word.ident, PragmaUnused::kAnywhere});
                }
                ++groups;
                continue;
            }
            p->pos = keyword;
        }
        const u32 first = p->pos;
        ok = parse_statement(p);
        if (ok) {
            node_add(p, made, p->node);
        } else if (p->tentative == 0 && p->error_count != 0) {
            // A statement that does not parse is reported, then skipped to its ';' (or the block's '}'),
            // so the statements after it are still checked, as clang does.
            p->scope = block_scope;
            u32 start = p->pos;
            // (A '}' with no '{' of the skipped part's ends the block, whatever parentheses are left open: "f)(;".)
            u32 depth = 0;
            u32 braces = 0;
            while (!at(p, Tok::Eof)) {
                if (at(p, Tok::LParen) || at(p, Tok::LSquare)) {
                    ++depth;
                } else if (at(p, Tok::RParen) || at(p, Tok::RSquare)) {
                    if (depth != 0) --depth;
                } else if (at(p, Tok::LBrace)) {
                    ++braces;
                } else if (at(p, Tok::RBrace)) {
                    if (braces == 0 && !stray_in_parentheses(p, first)) break;
                    if (braces != 0 && --braces == 0 && depth == 0) {
                        // (A block that the part skipped opened ends it, where a new statement follows: "if (x) ) { a(); } b();".)
                        bump(p);
                        if ((at(p, Tok::Identifier) && !at_kw(p, Kw::else_) && !at_kw(p, Kw::while_) && !at_kw(p, Kw::catch_))) break;
                        continue;
                    }
                } else if (at(p, Tok::Semi) && depth == 0 && braces == 0) {
                    bump(p);
                    break;
                }
                bump(p);
            }
            if (p->pos == start && !at(p, Tok::RBrace) && !at(p, Tok::Eof)) bump(p);
            ok = true;
        }
    }
    if (ok && made != 0) p->nodes.data[made].extra = p->pos;
    if (ok) bump(p);
    p->scope = outer_scope;
    nest_end(p, saved_greater);
    p->node = made;
    return ok;
}

// Whether `decl` is a member of a class that the class of the constructor being read is declared in: no member initializer names it,
// and the name is a base's, "struct Data {...}* Data;" beside "struct More : Data { More() : Data(1) {} };".
static bool field_of_class_around(const Parser* p, u32 decl) {
    if (decl == 0 || p->decls.data[decl].kind != DeclKind::Field) return false;
    u32 scope = p->scope;
    while (scope > 1 && p->scopes.data[scope].kind != ScopeKind::Class) scope = p->scopes.data[scope].parent;
    while (scope > 1) {
        scope = p->scopes.data[scope].parent;
        if (scope == p->decls.data[decl].scope) return true;
    }
    return false;
}

bool parse_function_body(Parser* p) {
    u32 made = node_new(p, NodeKind::Body, p->pos);
    bool is_try = eat_kw(p, Kw::try_);
    if (is_try && made != 0) p->nodes.data[made].op = 1;
    if (eat(p, Tok::Colon)) {
        for (;;) {
            const u32 first_tok = p->pos;
            u32 init = node_new(p, NodeKind::MemInit, p->pos);
            NameInfo n = {};
            if (at_kw(p, Kw::decltype_)) {
                // (The operand kept, as a base's in "struct S : decltype(x)" is.)
                const u32 decltype_tok = p->pos;
                bump(p);
                if (!expect(p, Tok::LParen, "expected '(' after decltype")) return false;
                const u32 saved = nest_begin(p);
                const bool ok = parse_expression(p);
                if (ok && p->tentative == 0 && p->node != 0) p->decltypes.put(decltype_tok, p->node);
                nest_end(p, saved);
                if (!ok || !expect(p, Tok::RParen, "expected ')' after decltype's operand")) return false;
                if (eat(p, Tok::ColonColon) && !parse_name(p, &n, kNameAfterDependent | kNameWantType)) return false;
            } else {
                eat_kw(p, Kw::typename_);
                if (!parse_name(p, &n, kNameWantType)) return false;
            }
            if (init != 0) {
                p->nodes.data[init].ref = field_of_class_around(p, n.decl) ? 0 : n.decl;
                p->nodes.data[init].extra = p->pos;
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
            node_add(p, init, p->node);
            node_add(p, made, init);
            if (eat(p, Tok::Ellipsis)) note_expansion(p, first_tok, p->pos - 1, p->pos - 1, false);
            if (!eat(p, Tok::Comma)) break;
        }
    }
    if (!parse_compound_statement(p)) return false;
    node_add(p, made, p->node);
    // ("void f() try { }": a function's try block has a handler too.)
    if (is_try && !at_kw(p, Kw::catch_) && p->tentative == 0) fail(p, "expected catch after the try block");  // (and read on)
    bool ok = !is_try || parse_handlers(p, made);
    p->node = made;
    return ok;
}

bool parse_statement(Parser* p) {
    u32 before = p->pos;
    skip_attributes(p);
    // (GNU's "__attribute__((vector_size(16))) short v;" declares a vector: its attribute is
    // the declaration's, read with its type.)
    for (u32 at = before; at < p->pos; ++at) {
        const PpToken& word = p->toks.data[at];
        if (word.kind == Tok::Identifier && (word.ident == p->keywords->words[kWord_vector_size] || word.ident == p->keywords->words[kWord_vector_size_])) {
            p->pos = before;
            return parse_declaration_or_expression_statement(p);
        }
    }
    // "__declspec(dllimport) extern float G;" in a block: the declspec is the declaration's
    // (imported, as clang-cl has it), so it is read with the declaration. GNU's attributes too:
    // "__attribute__((cleanup(f))) int a;".
    if (p->pos != before && starts_declaration(p)) {
        for (u32 at = before; at < p->pos; ++at) {
            if (kw_of(p->toks.data[at]) == Kw::declspec || kw_of(p->toks.data[at]) == Kw::attribute) {
                p->pos = before;
                return parse_declaration_statement(p);
            }
        }
    }
    const PpToken& t = cur(p);
    switch (t.kind) {
        case Tok::LBrace: return parse_compound_statement(p);
        case Tok::Semi:
            // (One after ")", "else", "do" or a label is a body, or may be.)
            if (p->tentative == 0 && p->pos > 0 && (p->toks.data[p->pos - 1].kind == Tok::Semi || p->toks.data[p->pos - 1].kind == Tok::LBrace || p->toks.data[p->pos - 1].kind == Tok::RBrace)) {
                p->extra_semis.push(p->pos * 4 + kExtraSemiStatement);
            }
            p->node = node_new(p, NodeKind::Null, p->pos);
            bump(p);
            return true;
        case Tok::Identifier: break;
        case Tok::ColonColon: return parse_declaration_or_expression_statement(p);
        default: return parse_expression(p) && expect(p, Tok::Semi, "expected ';' after the expression");
    }
    u32 first = p->pos;
    switch (kw_of(t)) {
        case Kw::extension:
            // (A throw is an expression "__extension__" does not take.)
            if (peek(p).kind == Tok::Identifier && kw_of(peek(p)) == Kw::throw_) {
                bump(p);
                return fail(p, "expected an expression");
            }
            // GNU's "__extension__ union { ... } u = ...;" in a block: the declaration (or the
            // expression) after it.
            if (peek(p).kind != Tok::Identifier) return parse_declaration_or_expression_statement(p);
            bump(p);
            return parse_statement(p);
        case Kw::none:
            if (peek(p).kind == Tok::Colon) {
                // A label.
                u32 made = node_new(p, NodeKind::Label, first);
                bump(p);
                bump(p);
                skip_attributes(p);
                return parse_labelled(p, made);
            }
            return parse_declaration_or_expression_statement(p);
        case Kw::case_: {
            u32 made = node_new(p, NodeKind::Case, first);
            bump(p);
            u32 saved = nest_begin(p);
            bool ok = parse_constant_expression(p);
            if (ok) node_add(p, made, p->node);
            if (ok && eat(p, Tok::Ellipsis)) {  // GNU: case 1 ... 3
                ok = parse_constant_expression(p);
                if (ok) node_add(p, made, p->node);
                if (made != 0) p->nodes.data[made].op = 1;
            }
            nest_end(p, saved);
            if (!ok || !expect(p, Tok::Colon, "expected ':' after case")) return false;
            return parse_labelled(p, made);
        }
        case Kw::default_: {
            u32 made = node_new(p, NodeKind::Default, first);
            bump(p);
            if (!expect(p, Tok::Colon, "expected ':' after default")) return false;
            return parse_labelled(p, made);
        }
        case Kw::if_: {
            u32 made = node_new(p, NodeKind::If, first);
            const u32 statement = p->else_of_if != 0 ? p->else_of_if : first;
            p->else_of_if = 0;
            bump(p);
            u16 form = eat_kw(p, Kw::constexpr_) ? 1 : 0;
            u32 outer_scope = p->scope;
            scope_push(p, ScopeKind::Block, 0);
            p->scopes.data[p->scope].reserved = kScopeOfStatement;
            bool ok = true;
            bool has_init = false;
            if (at(p, Tok::Exclaim) || at_kw(p, Kw::consteval_)) {
                form = eat(p, Tok::Exclaim) ? 3 : 2;
                bump(p);  // consteval
                ok = parse_compound_statement(p);
                if (ok) node_add(p, made, p->node);
            } else {
                ok = expect(p, Tok::LParen, "expected '(' after if");
                if (ok) {
                    u32 saved = nest_begin(p);
                    ok = parse_condition(p, true, made, &has_init);
                    nest_end(p, saved);
                }
                const u32 body = p->pos;
                ok = ok && parse_substatement(p);
                if (ok) node_add(p, made, p->node);
                if (ok && !at_kw(p, Kw::else_)) note_bare_body(p, statement, body);
            }
            const u32 else_tok = p->pos;
            bool has_else = ok && eat_kw(p, Kw::else_);
            if (has_else) {
                const u32 body = p->pos;
                const bool chained = at_kw(p, Kw::if_);
                if (chained) p->else_of_if = else_tok;
                ok = parse_substatement(p);
                if (ok) node_add(p, made, p->node);
                if (ok && !chained) note_bare_body(p, else_tok, body);
            }
            if (made != 0) {
                p->nodes.data[made].op = form;
                p->nodes.data[made].reserved = static_cast<u8>((has_init ? 1 : 0) | (has_else ? 2 : 0));
            }
            p->scope = outer_scope;
            p->node = made;
            return ok;
        }
        case Kw::switch_:
        case Kw::while_: {
            bool is_switch = kw_of(t) == Kw::switch_;
            u32 made = node_new(p, is_switch ? NodeKind::Switch : NodeKind::While, first);
            bump(p);
            u32 outer_scope = p->scope;
            scope_push(p, ScopeKind::Block, 0);
            p->scopes.data[p->scope].reserved = kScopeOfStatement;
            bool ok = expect(p, Tok::LParen, "expected '('");
            bool has_init = false;
            if (ok) {
                u32 saved = nest_begin(p);
                ok = parse_condition(p, is_switch, made, &has_init);
                nest_end(p, saved);
            }
            const u32 body = p->pos;
            ok = ok && parse_substatement(p);
            if (ok) node_add(p, made, p->node);
            if (ok && !is_switch) note_bare_body(p, first, body);
            if (made != 0 && has_init) p->nodes.data[made].reserved = 1;
            p->scope = outer_scope;
            p->node = made;
            return ok;
        }
        case Kw::do_: {
            u32 made = node_new(p, NodeKind::Do, first);
            bump(p);
            if (!parse_substatement(p)) return false;
            node_add(p, made, p->node);
            if (!eat_kw(p, Kw::while_)) return fail(p, "expected while after the do statement's body");
            if (!expect(p, Tok::LParen, "expected '(' after while")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_expression(p);
            nest_end(p, saved);
            if (ok) node_add(p, made, p->node);
            p->node = made;
            return ok && expect(p, Tok::RParen, "expected ')'") && expect(p, Tok::Semi, "expected ';' after the do statement");
        }
        case Kw::for_: {
            u32 outer_scope = p->scope;
            scope_push(p, ScopeKind::Block, 0);
            p->scopes.data[p->scope].reserved = kScopeOfStatement;
            bool ok = parse_for(p);
            p->scope = outer_scope;
            return ok;
        }
        case Kw::return_:
        case Kw::co_return_: {
            u32 made = node_new(p, kw_of(t) == Kw::return_ ? NodeKind::Return : NodeKind::CoReturn, first);
            bump(p);
            if (!at(p, Tok::Semi)) {
                no_braces_in_c(p);
                if (!parse_initializer_clause(p)) return false;
                u32 value = p->node;
                // "return a, b;"
                while (at(p, Tok::Comma)) {
                    u32 op_tok = p->pos;
                    bump(p);
                    if (!parse_assignment_expression(p)) return false;
                    u32 comma = node_new(p, NodeKind::Comma, op_tok);
                    if (comma != 0) p->nodes.data[comma].op = static_cast<u16>(Tok::Comma);
                    node_add(p, comma, value);
                    node_add(p, comma, p->node);
                    value = comma;
                }
                node_add(p, made, value);
            }
            p->node = made;
            return expect(p, Tok::Semi, "expected ';' after return");
        }
        case Kw::break_: return parse_keyword_statement(p, NodeKind::Break);
        case Kw::continue_: return parse_keyword_statement(p, NodeKind::Continue);
        case Kw::seh_leave: p->odd_forms.push(p->pos); return parse_keyword_statement(p, NodeKind::SehLeave);
        case Kw::goto_: {
            u32 made = node_new(p, NodeKind::Goto, first);
            bump(p);
            if (eat(p, Tok::Star)) {
                if (!parse_expression(p)) return false;
                node_add(p, made, p->node);
                if (made != 0) p->nodes.data[made].op = 1;
            } else if (at_ident(p)) {
                if (made != 0) p->nodes.data[made].extra = p->pos;
                bump(p);
            } else {
                return fail(p, "expected a label after goto");
            }
            p->node = made;
            return expect(p, Tok::Semi, "expected ';' after goto");
        }
        case Kw::try_: {
            u32 made = node_new(p, NodeKind::Try, first);
            bump(p);
            if (!parse_compound_statement(p)) return false;
            node_add(p, made, p->node);
            if (!at_kw(p, Kw::catch_)) return fail(p, "expected catch after the try block");
            bool ok = parse_handlers(p, made);
            p->node = made;
            return ok;
        }
        case Kw::seh_try: {
            u32 made = node_new(p, NodeKind::SehTry, first);
            bump(p);
            if (!parse_compound_statement(p)) return false;
            node_add(p, made, p->node);
            if (at_kw(p, Kw::seh_except)) {
                u32 handler = node_new(p, NodeKind::SehExcept, p->pos);
                bump(p);
                if (!expect(p, Tok::LParen, "expected '(' after __except")) return false;
                u32 saved = nest_begin(p);
                p->node = 0;
                bool ok = parse_expression(p);
                nest_end(p, saved);
                // (A node that failed to parse is left out: what p->node holds then may be one already in the tree.)
                if (ok) node_add(p, handler, p->node);
                ok = ok && expect(p, Tok::RParen, "expected ')'") && parse_compound_statement(p);
                if (ok) node_add(p, handler, p->node);
                node_add(p, made, handler);
                p->node = made;
                return ok;
            }
            if (at_kw(p, Kw::seh_finally)) {
                u32 handler = node_new(p, NodeKind::SehFinally, p->pos);
                bump(p);
                bool ok = parse_compound_statement(p);
                if (ok) node_add(p, handler, p->node);
                node_add(p, made, handler);
                p->node = made;
                return ok;
            }
            return fail(p, "expected __except or __finally");
        }
        case Kw::asm_:
            p->node = node_new(p, NodeKind::Asm, first);
            bump(p);
            if (at_gnu_asm(p)) {
                bool jumps = false;
                while (!at(p, Tok::LParen)) {
                    jumps = jumps || at_kw(p, Kw::goto_);
                    bump(p);
                }
                // The GNU form: "text" : outputs : inputs : clobbers : labels. An output or an
                // input is [name] "constraint" (expression).
                u32 made = p->node;
                bump(p);
                u32 saved = nest_begin(p);
                while (is_string_literal(tk(p))) bump(p);
                u32 section = 0;
                bool ok = true;
                while (ok && (at(p, Tok::Colon) || at(p, Tok::ColonColon))) {
                    section += at(p, Tok::ColonColon) ? 2 : 1;
                    bump(p);
                    if (section > (jumps ? 4u : 3u) && p->tentative == 0) fail(p, "expected ')' after the asm statement's lists");  // (and read on)
                    if (section > 2) {
                        while (!at(p, Tok::RParen) && !at(p, Tok::Colon) && !at(p, Tok::ColonColon) && !at(p, Tok::Eof)) bump(p);
                        continue;
                    }
                    while (ok && (at(p, Tok::LSquare) || is_string_literal(tk(p)))) {
                        if (at(p, Tok::LSquare) && !skip_balanced(p)) ok = false;
                        while (is_string_literal(tk(p))) bump(p);
                        ok = ok && expect(p, Tok::LParen, "expected '(' before an asm operand") && parse_expression(p);
                        if (ok) node_add(p, made, p->node);
                        ok = ok && expect(p, Tok::RParen, "expected ')' after an asm operand");
                        if (!eat(p, Tok::Comma)) break;
                    }
                }
                nest_end(p, saved);
                if (!ok || !expect(p, Tok::RParen, "expected ')' after the asm statement")) return false;
                p->node = made;
            } else if (!skip_ms_asm(p)) {
                return fail(p, "expected the asm statement's text");
            }
            eat(p, Tok::Semi);
            return true;
        case Kw::if_exists:
        case Kw::if_not_exists:
            {
                // (Statements whose condition holds are not read yet: they are in no block of their own.)
                const NameExists wanted = kw(p) == Kw::if_exists ? NameExists::Yes : NameExists::No;
                bump(p);
                const u32 condition = p->pos;
                NameExists exists = NameExists::NotKnown;
                bool dependent = false;
                if (!parse_exists_condition(p, &exists, &dependent)) return false;
                if (dependent && p->tentative == 0) return exists_in_instance(p, first, condition, wanted);
                // (A group that is the only statement of an "if" or a loop is a block there.)
                if (exists == wanted) return parse_compound_statement(p);
                const bool nothing = exists != wanted && exists != NameExists::NotKnown;
                p->node = node_new(p, nothing ? NodeKind::Null : NodeKind::MsIfExists, first);
                if (!skip_exists_group(p, condition, nothing)) return false;
                // (The names in a group that is not read may be uses: no warning says one of them is unused.)
                for (u32 i = condition; !nothing && i < p->pos; ++i) {
                    if (p->toks.data[i].kind == Tok::Identifier) p->pragma_unused.push(PragmaUnused{p->toks.data[i].ident, PragmaUnused::kAnywhere});
                }
                return true;
            }
        case Kw::label:
            p->node = node_new(p, NodeKind::Null, first);
            while (!at(p, Tok::Semi) && !at(p, Tok::Eof)) bump(p);
            return expect(p, Tok::Semi, "expected ';'");
        default: return parse_declaration_or_expression_statement(p);
    }
}

}  // namespace uc
