// Names, template arguments and expressions.
#include "parse/parse_internal.h"

namespace uc {

namespace {

bool parse_cast_expression(Parser* p);
bool parse_lambda(Parser* p);
bool parse_requires_expression(Parser* p);

bool is_builtin_type_keyword(Kw k) {
    switch (k) {
        case Kw::void_:
        case Kw::bool_:
        case Kw::char_:
        case Kw::char8_t_:
        case Kw::char16_t_:
        case Kw::char32_t_:
        case Kw::wchar_t_:
        case Kw::short_:
        case Kw::int_:
        case Kw::long_:
        case Kw::signed_:
        case Kw::unsigned_:
        case Kw::float_:
        case Kw::double_:
        case Kw::int8:
        case Kw::int16:
        case Kw::int32:
        case Kw::int64:
        case Kw::int128:
        case Kw::float128:
        case Kw::float16:
        case Kw::complex_:
        case Kw::bf16: return true;
        default: return false;
    }
}

bool is_string_literal(Tok kind) {
    return kind == Tok::StringLiteral || kind == Tok::WideStringLiteral || kind == Tok::Utf8StringLiteral ||
           kind == Tok::Utf16StringLiteral || kind == Tok::Utf32StringLiteral;
}

// operator+, operator new[], operator int, operator""_x: after "operator".
bool parse_operator_id(Parser* p, NameInfo* out) {
    bump(p);  // operator
    out->flags |= kNameIsOperator;
    const PpToken& t = cur(p);
    if (t.kind == Tok::Identifier && (kw_of(t) == Kw::new_ || kw_of(t) == Kw::delete_)) {
        bool is_new = kw_of(t) == Kw::new_;
        bump(p);
        bool array = false;
        if (at(p, Tok::LSquare) && peek(p).kind == Tok::RSquare) {
            bump(p);
            bump(p);
            array = true;
        }
        out->name = is_new ? (array ? kNameOperatorNewArray : kNameOperatorNew) : (array ? kNameOperatorDeleteArray : kNameOperatorDelete);
        return true;
    }
    if (at_kw(p, Kw::co_await_)) {
        bump(p);
        out->name = kNameOperatorCoAwait;
        return true;
    }
    switch (t.kind) {
        case Tok::LParen:
            bump(p);
            if (!expect(p, Tok::RParen, "expected ')' in operator()")) return false;
            out->name = kNameOperatorCall;
            return true;
        case Tok::LSquare:
            bump(p);
            if (!expect(p, Tok::RSquare, "expected ']' in operator[]")) return false;
            out->name = kNameOperatorSubscript;
            return true;
        case Tok::StringLiteral:
            // operator"" _x, or operator""_x where the suffix is part of the string token.
            bump(p);
            if (at_ident(p)) bump(p);
            out->name = kNameLiteralOperator;
            return true;
        case Tok::Plus: case Tok::Minus: case Tok::Star: case Tok::Slash: case Tok::Percent: case Tok::Caret:
        case Tok::Amp: case Tok::Pipe: case Tok::Tilde: case Tok::Exclaim: case Tok::Equal: case Tok::Less:
        case Tok::Greater: case Tok::PlusEqual: case Tok::MinusEqual: case Tok::StarEqual: case Tok::SlashEqual:
        case Tok::PercentEqual: case Tok::CaretEqual: case Tok::AmpEqual: case Tok::PipeEqual: case Tok::LessLess:
        case Tok::GreaterGreater: case Tok::LessLessEqual: case Tok::GreaterGreaterEqual: case Tok::EqualEqual:
        case Tok::ExclaimEqual: case Tok::LessEqual: case Tok::GreaterEqual: case Tok::Spaceship: case Tok::AmpAmp:
        case Tok::PipePipe: case Tok::PlusPlus: case Tok::MinusMinus: case Tok::Comma: case Tok::ArrowStar:
        case Tok::Arrow:
            out->name = kNameOperatorTok + static_cast<u32>(t.kind);
            bump(p);
            return true;
        default: break;
    }
    // A conversion function: operator type.
    DeclSpec ds = {};
    if (!parse_decl_specifiers(p, &ds, DeclCtx::Conversion) || !ds.has_type) return fail(p, "expected an operator");
    Declarator d = {};
    if (!parse_declarator(p, &d, kDeclaratorAbstract | kDeclaratorConversion)) return false;
    give(p, &ds.orphans);
    out->name = kNameConversion;
    out->flags |= kNameIsConversion;
    return true;
}

// Whether <...> after a name that is not known to be a template is a template argument list:
// it is taken as one if it parses as one and a call follows.
bool guess_template_args(Parser* p) {
    Mark mark = look_begin(p);
    bool ok = parse_template_args(p) && at(p, Tok::LParen);
    look_end(p, mark);
    return ok;
}

}  // namespace

bool parse_template_args(Parser* p) {
    if (!expect(p, Tok::Less, "expected '<'")) return false;
    u32 saved = p->no_greater;
    p->no_greater = 1;
    bool ok = true;
    if (!at_greater(p)) {
        for (;;) {
            // A type if it can be one, else an expression.
            Mark mark = look_begin(p);
            bool is_type = parse_type_id(p, DeclCtx::TypeId) && (at(p, Tok::Comma) || at_greater(p) || at(p, Tok::Ellipsis));
            look_end(p, mark);
            // Parsed again for real: what the argument declares (a function type's
            // parameters) is not declared while looking ahead.
            if (is_type) {
                if (p->tentative != 0) {
                    Mark again = look_begin(p);
                    parse_type_id(p, DeclCtx::TypeId);
                    look_keep(p, again);
                } else if (!parse_type_id(p, DeclCtx::TypeId)) {
                    ok = false;
                    break;
                }
            } else if (at(p, Tok::LBrace) ? !parse_braced_init_list(p) : !parse_constant_expression(p)) {
                ok = false;
                break;
            }
            eat(p, Tok::Ellipsis);
            if (!eat(p, Tok::Comma)) break;
        }
    }
    p->no_greater = saved;
    return ok && close_angle(p);
}

bool parse_name(Parser* p, NameInfo* out, u32 mode) {
    *out = {};
    u32 ctx = 0;  // the scope to look the next component up in, when `qualified` and not `dependent`
    bool qualified = false;
    bool dependent = (mode & (kNameMember | kNameAfterDependent)) != 0;
    bool through_template = false;  // qualified by a template with arguments
    u32 previous_name = 0;          // the component before "::"
    if (mode & kNameAfterDependent) qualified = true;
    if (at(p, Tok::ColonColon)) {
        bump(p);
        qualified = true;
        dependent = false;
        ctx = 1;
    } else if (at_kw(p, Kw::super)) {
        // __super::name: a name from some base class.
        bump(p);
        if (!expect(p, Tok::ColonColon, "expected '::' after __super")) return false;
        qualified = true;
        dependent = true;
    } else if ((mode & kNameWantType) && at_kw(p, Kw::decltype_) && !(mode & kNameAfterDependent)) {
        // "typename decltype(x)::type".
        bump(p);
        if (!at(p, Tok::LParen) || !skip_balanced(p)) return fail(p, "expected '(' after decltype");
        if (!expect(p, Tok::ColonColon, "expected '::' after decltype(...)")) return false;
        qualified = true;
        dependent = true;
    }

    for (;;) {
        bool template_keyword = eat_kw(p, Kw::template_);
        NameKind kind = dependent ? NameKind::Dependent : NameKind::Unknown;
        u32 decl = 0;

        if (at(p, Tok::Tilde)) {
            // A destructor's name: ~T, ~T<args>, ~decltype(x).
            bump(p);
            out->name_tok = p->pos;
            if (at_kw(p, Kw::decltype_)) {
                bump(p);
                if (!at(p, Tok::LParen) || !skip_balanced(p)) return fail(p, "expected '(' after decltype");
            } else if (at_ident(p)) {
                u32 name = cur(p).ident;
                bump(p);
                if (at(p, Tok::Less)) {
                    u32 found = qualified && !dependent ? lookup_member(p, ctx, name) : (dependent ? 0 : lookup_unqualified(p, name));
                    NameKind k = classify(p, found);
                    bool templated = k == NameKind::ClassTemplate ||
                                     (k == NameKind::Type && found != 0 && (p->decls.data[found].flags & kDeclHidden));
                    if (templated || template_keyword) {
                        if (!parse_template_args(p)) return false;
                    } else if (found == 0 && guess_template_args(p)) {
                        if (!parse_template_args(p)) return false;
                    }
                }
            } else {
                return fail(p, "expected a class name after '~'");
            }
            out->name = kNameDestructor;
            out->flags |= kNameIsDestructor;
            out->kind = NameKind::Value;
            break;
        }

        if (at_kw(p, Kw::operator_)) {
            out->name_tok = p->pos;
            {
                // A::operator T: T is looked up in A first.
                u32 saved_scope = p->scope;
                if (qualified && !dependent && ctx != 0) {
                    u32 redirect = scope_push(p, ScopeKind::Redirect, 0);
                    p->scopes.data[redirect].parent = ctx;
                    p->scopes.data[redirect].lexical = saved_scope;
                }
                bool ok = parse_operator_id(p, out);
                p->scope = saved_scope;
                if (!ok) return false;
            }
            out->kind = NameKind::Value;
            if (at(p, Tok::Less) && !(out->flags & kNameIsConversion)) {
                // operator()<T>, or an operator template named with its arguments.
                u32 found = qualified && !dependent && ctx != 0 ? lookup_member(p, ctx, out->name) : (qualified ? 0 : lookup_unqualified(p, out->name));
                if (template_keyword || classify(p, found) == NameKind::FuncTemplate) {
                    if (out->name != kNameOperatorTok + static_cast<u32>(Tok::Less) &&
                        out->name != kNameOperatorTok + static_cast<u32>(Tok::LessLess)) {
                        if (!parse_template_args(p)) return false;
                        out->flags |= kNameHasTemplateArgs;
                    }
                }
            }
            break;
        }

        if (!at_ident(p)) return fail(p, "expected a name");
        u32 name = cur(p).ident;
        out->name = name;
        out->name_tok = p->pos;
        bump(p);

        if (!dependent) {
            decl = qualified ? lookup_member(p, ctx, name) : lookup_unqualified(p, name);
            if (decl != 0) {
                kind = classify(p, decl);
            } else if (p->lookup_dependent || through_template) {
                // A specialization of the qualifying template may declare it.
                kind = NameKind::Dependent;
            }
        }

        // Is it the name of the class it is looked up in: a constructor's name?
        bool names_class = qualified && previous_name == name;
        if (decl != 0) {
            const Decl& d = p->decls.data[decl];
            if (d.kind == DeclKind::Class && (d.flags & kDeclHidden)) {
                out->flags |= kNameCurrentClass;
                if (qualified) {
                    names_class = d.scope == ctx;
                } else {
                    names_class = d.scope == scope_class(p, p->scope);
                }
            }
        }

        bool has_args = false;
        if (at(p, Tok::Less)) {
            bool take = false;
            switch (kind) {
                case NameKind::ClassTemplate:
                case NameKind::FuncTemplate:
                case NameKind::VarTemplate:
                case NameKind::Concept: take = true; break;
                case NameKind::Type:
                    // The injected name of a class template, inside it.
                    if (decl != 0) {
                        const Decl& d = p->decls.data[decl];
                        take = d.kind == DeclKind::Class && (d.flags & kDeclHidden) && d.target != 0 &&
                               (p->decls.data[d.target].flags & (kDeclTemplated | kDeclSpecialization));
                    }
                    break;
                case NameKind::Dependent:
                case NameKind::Unknown:
                    if (template_keyword || (mode & kNameWantType)) {
                        take = true;
                    } else if (!(mode & kNameNoGuess) &&
                               (p->template_names.contains(name) || (kind == NameKind::Unknown && p->class_depth != 0)) &&
                               guess_template_args(p)) {
                        // A template declared somewhere, or a member the class declares further down.
                        take = true;
                        if (mode & kNameMember) {
                            ++p->stats.guessed_member_templates;
                        } else {
                            ++p->stats.guessed_templates;
                        }
                    }
                    break;
                default:
                    take = template_keyword;
                    break;
            }
            if (take) {
                if (!parse_template_args(p)) return false;
                has_args = true;
                if (kind == NameKind::ClassTemplate) {
                    kind = NameKind::Type;
                } else if (kind == NameKind::FuncTemplate || kind == NameKind::VarTemplate) {
                    kind = NameKind::Value;
                }
            }
        }

        bool more = at(p, Tok::ColonColon);
        if (more && (mode & kNameDeclarator) && peek(p).kind == Tok::Star) more = false;
        if (more) {
            // What the component names decides where the next one is looked up.
            bool dep = false;
            u32 next_ctx = 0;
            if (decl != 0 && (kind == NameKind::Namespace || kind == NameKind::Type || kind == NameKind::ClassTemplate)) {
                next_ctx = qualifier_scope(p, decl, &dep);
            }
            if (has_args) {
                ++out->template_qualifiers;
                through_template = true;
            }
            if (next_ctx == 0) {
                dependent = true;
                out->dependent_scope = true;
            } else {
                dependent = false;
                // Template arguments that depend on parameters may select a specialization.
                ctx = next_ctx;
            }
            qualified = true;
            previous_name = name;
            bump(p);
            mode &= ~u32{kNameMember};
            continue;
        }

        out->kind = kind;
        out->decl = decl;
        if (has_args) out->flags |= kNameHasTemplateArgs;
        if (names_class) out->flags |= kNameIsConstructor;
        break;
    }
    if (qualified) {
        out->flags |= kNameQualified;
        out->scope = dependent ? 0 : ctx;
        if (dependent) out->dependent_scope = true;
    }
    return true;
}

bool peek_name(Parser* p, NameInfo* out, u32 mode, u32* end_pos) {
    Mark mark = look_begin(p);
    bool ok = parse_name(p, out, mode);
    if (end_pos != nullptr) *end_pos = p->pos;
    look_end(p, mark);
    return ok;
}

// ---- expressions ----------------------------------------------------------------------------

namespace {

int binary_precedence(Tok kind) {
    switch (kind) {
        case Tok::PipePipe: return 4;
        case Tok::AmpAmp: return 5;
        case Tok::Pipe: return 6;
        case Tok::Caret: return 7;
        case Tok::Amp: return 8;
        case Tok::EqualEqual:
        case Tok::ExclaimEqual: return 9;
        case Tok::Less:
        case Tok::Greater:
        case Tok::LessEqual:
        case Tok::GreaterEqual: return 10;
        case Tok::Spaceship: return 11;
        case Tok::LessLess:
        case Tok::GreaterGreater: return 12;
        case Tok::Plus:
        case Tok::Minus: return 13;
        case Tok::Star:
        case Tok::Slash:
        case Tok::Percent: return 14;
        case Tok::PeriodStar:
        case Tok::ArrowStar: return 15;
        default: return 0;
    }
}

bool is_assignment_operator(Tok kind) {
    switch (kind) {
        case Tok::Equal: case Tok::PlusEqual: case Tok::MinusEqual: case Tok::StarEqual: case Tok::SlashEqual:
        case Tok::PercentEqual: case Tok::LessLessEqual: case Tok::GreaterGreaterEqual: case Tok::AmpEqual:
        case Tok::CaretEqual: case Tok::PipeEqual: return true;
        default: return false;
    }
}

bool is_fold_operator(Tok kind) { return binary_precedence(kind) != 0 || is_assignment_operator(kind) || kind == Tok::Comma; }

// "(" type-id ")" starts here, with only a known type inside.
bool paren_holds_type(Parser* p) {
    Mark mark = look_begin(p);
    bump(p);
    bool ok = parse_type_id(p, DeclCtx::TypeId) && at(p, Tok::RParen);
    look_end(p, mark);
    return ok;
}

// "(T) x": a type in parentheses with something after it that a cast can apply to.
// "(T());" is T() in parentheses: nothing follows for it to convert.
bool paren_is_cast(Parser* p) {
    Mark mark = look_begin(p);
    bump(p);
    bool ok = parse_type_id(p, DeclCtx::TypeId) && at(p, Tok::RParen);
    if (ok) {
        bump(p);
        switch (tk(p)) {
            case Tok::Identifier: case Tok::Number: case Tok::CharConstant: case Tok::WideCharConstant:
            case Tok::Utf8CharConstant: case Tok::Utf16CharConstant: case Tok::Utf32CharConstant: case Tok::StringLiteral:
            case Tok::WideStringLiteral: case Tok::Utf8StringLiteral: case Tok::Utf16StringLiteral: case Tok::Utf32StringLiteral:
            case Tok::LParen: case Tok::LBrace: case Tok::LSquare: case Tok::Star: case Tok::Amp: case Tok::AmpAmp:
            case Tok::Plus: case Tok::PlusPlus: case Tok::Minus: case Tok::MinusMinus: case Tok::Tilde: case Tok::Exclaim:
            case Tok::ColonColon:
                break;
            default: ok = false; break;
        }
    }
    look_end(p, mark);
    return ok;
}

// After a type in an expression: T(args) or T{args}.
bool parse_functional_cast_tail(Parser* p) {
    if (at(p, Tok::LParen)) {
        bump(p);
        u32 saved = nest_begin(p);
        bool ok = parse_expression_list(p, Tok::RParen);
        nest_end(p, saved);
        return ok;
    }
    if (at(p, Tok::LBrace)) return parse_braced_init_list(p);
    // A type where a value should be. Something that only types can explain; let it pass.
    return true;
}

bool parse_paren_type_or_expression(Parser* p) {
    if (!expect(p, Tok::LParen, "expected '('")) return false;
    u32 saved = nest_begin(p);
    bool ok;
    if (peek_type_id(p, DeclCtx::TypeId, Tok::RParen)) {
        ok = parse_type_id(p, DeclCtx::TypeId);
    } else {
        ok = parse_expression(p);
    }
    nest_end(p, saved);
    return ok && expect(p, Tok::RParen, "expected ')'");
}

bool parse_new(Parser* p) {
    bump(p);  // new
    u32 saved = nest_begin(p);
    bool ok = true;
    bool typed = false;
    if (at(p, Tok::LParen)) {
        if (paren_holds_type(p)) {
            bump(p);
            ok = parse_type_id(p, DeclCtx::TypeOnly) && expect(p, Tok::RParen, "expected ')'");
            typed = true;
        } else {
            // Placement arguments.
            bump(p);
            ok = parse_expression_list(p, Tok::RParen);
            if (ok && at(p, Tok::LParen) && paren_holds_type(p)) {
                bump(p);
                ok = parse_type_id(p, DeclCtx::TypeOnly) && expect(p, Tok::RParen, "expected ')'");
                typed = true;
            }
        }
    }
    if (ok && !typed) {
        DeclSpec ds = {};
        ok = parse_decl_specifiers(p, &ds, DeclCtx::TypeOnly);
        if (ok && !ds.has_type) ok = fail(p, "expected a type after new");
        if (ok) {
            Declarator d = {};
            ok = parse_declarator(p, &d, kDeclaratorAbstract | kDeclaratorNew);
        }
        give(p, &ds.orphans);
    }
    if (ok) {
        if (at(p, Tok::LParen)) {
            bump(p);
            ok = parse_expression_list(p, Tok::RParen);
        } else if (at(p, Tok::LBrace)) {
            ok = parse_braced_init_list(p);
        }
    }
    nest_end(p, saved);
    return ok;
}

bool parse_primary(Parser* p) {
    const PpToken& t = cur(p);
    switch (t.kind) {
        case Tok::Number:
        case Tok::CharConstant:
        case Tok::WideCharConstant:
        case Tok::Utf8CharConstant:
        case Tok::Utf16CharConstant:
        case Tok::Utf32CharConstant:
            bump(p);
            return true;
        case Tok::StringLiteral:
        case Tok::WideStringLiteral:
        case Tok::Utf8StringLiteral:
        case Tok::Utf16StringLiteral:
        case Tok::Utf32StringLiteral:
            while (is_string_literal(tk(p)) || at_kw(p, Kw::func_name)) bump(p);
            return true;
        case Tok::LParen: {
            bump(p);
            u32 saved = nest_begin(p);
            bool ok = true;
            if (at(p, Tok::LBrace)) {
                // A GNU statement expression.
                ok = parse_compound_statement(p);
            } else if (at(p, Tok::Ellipsis)) {
                // ( ... op e )
                bump(p);
                if (!is_fold_operator(tk(p))) {
                    ok = fail(p, "expected an operator in a fold expression");
                } else {
                    bump(p);
                    ok = parse_cast_expression(p);
                    while (ok && binary_precedence(tk(p)) != 0) {
                        bump(p);
                        ok = parse_cast_expression(p);
                    }
                }
            } else {
                ok = parse_expression(p);
                if (ok && is_fold_operator(tk(p)) && peek(p).kind == Tok::Ellipsis) {
                    // ( e op ... ) and ( e op ... op e )
                    bump(p);
                    bump(p);
                    if (!at(p, Tok::RParen)) {
                        if (!is_fold_operator(tk(p))) {
                            ok = fail(p, "expected an operator in a fold expression");
                        } else {
                            bump(p);
                            ok = parse_assignment_expression(p);
                        }
                    }
                }
            }
            nest_end(p, saved);
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Tok::LSquare: return parse_lambda(p);
        case Tok::ColonColon:
            // ::new and ::delete are handled by the caller.
            break;
        case Tok::Identifier: break;
        default: return fail(p, "expected an expression");
    }

    switch (kw_of(t)) {
        case Kw::none:
        case Kw::operator_:
        case Kw::super: {
            NameInfo n = {};
            if (!parse_name(p, &n, 0)) return false;
            if (n.kind == NameKind::Type || (n.kind == NameKind::ClassTemplate && (at(p, Tok::LParen) || at(p, Tok::LBrace)))) {
                return parse_functional_cast_tail(p);
            }
            return true;
        }
        case Kw::func_name:
            // __FUNCTION__ and its kind join with string literals around them.
            while (is_string_literal(tk(p)) || at_kw(p, Kw::func_name)) bump(p);
            return true;
        case Kw::this_:
        case Kw::true_:
        case Kw::false_:
        case Kw::nullptr_:
        case Kw::null:
        case Kw::noop:
            bump(p);
            return true;
        case Kw::typename_: {
            bump(p);
            NameInfo n = {};
            if (!parse_name(p, &n, kNameWantType)) return false;
            return parse_functional_cast_tail(p);
        }
        case Kw::auto_:
            bump(p);
            return parse_functional_cast_tail(p);
        case Kw::decltype_: {
            bump(p);
            if (!at(p, Tok::LParen) || !skip_balanced(p)) return fail(p, "expected '(' after decltype");
            if (at(p, Tok::ColonColon)) {
                bump(p);
                NameInfo n = {};
                if (!parse_name(p, &n, kNameAfterDependent)) return false;
                return true;
            }
            return parse_functional_cast_tail(p);
        }
        case Kw::static_cast_:
        case Kw::dynamic_cast_:
        case Kw::const_cast_:
        case Kw::reinterpret_cast_: {
            bump(p);
            if (!expect(p, Tok::Less, "expected '<' after a cast keyword")) return false;
            u32 saved = p->no_greater;
            p->no_greater = 1;
            bool ok = parse_type_id(p, DeclCtx::TypeOnly);
            p->no_greater = saved;
            if (!ok || !close_angle(p)) return false;
            if (!expect(p, Tok::LParen, "expected '(' after a cast's type")) return false;
            saved = nest_begin(p);
            ok = parse_expression(p);
            nest_end(p, saved);
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::typeid_:
        case Kw::uuidof:
            bump(p);
            return parse_paren_type_or_expression(p);
        case Kw::type_trait: {
            bump(p);
            if (!expect(p, Tok::LParen, "expected '(' after a type trait")) return false;
            u32 saved = nest_begin(p);
            bool ok = true;
            while (ok && !at(p, Tok::RParen)) {
                Mark mark = look_begin(p);
                bool is_type = parse_type_id(p, DeclCtx::TypeOnly) && (at(p, Tok::Comma) || at(p, Tok::RParen) || at(p, Tok::Ellipsis));
                look_end(p, mark);
                ok = is_type ? parse_type_id(p, DeclCtx::TypeOnly) : parse_assignment_expression(p);
                eat(p, Tok::Ellipsis);
                if (!eat(p, Tok::Comma)) break;
            }
            nest_end(p, saved);
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::builtin_offsetof: {
            bump(p);
            if (!expect(p, Tok::LParen, "expected '('")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_type_id(p, DeclCtx::TypeOnly) && expect(p, Tok::Comma, "expected ','");
            // The member designator: name, then .name and [index] parts.
            if (ok && at_ident(p)) bump(p);
            while (ok && (at(p, Tok::Period) || at(p, Tok::LSquare))) {
                if (eat(p, Tok::Period)) {
                    if (at_ident(p)) bump(p);
                } else {
                    bump(p);
                    ok = parse_expression(p) && expect(p, Tok::RSquare, "expected ']'");
                }
            }
            nest_end(p, saved);
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::builtin_va_arg: {
            bump(p);
            if (!expect(p, Tok::LParen, "expected '('")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_assignment_expression(p) && expect(p, Tok::Comma, "expected ','") && parse_type_id(p, DeclCtx::TypeOnly);
            nest_end(p, saved);
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::builtin_bit_cast: {
            bump(p);
            if (!expect(p, Tok::LParen, "expected '('")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_type_id(p, DeclCtx::TypeOnly) && expect(p, Tok::Comma, "expected ','") && parse_assignment_expression(p);
            nest_end(p, saved);
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::builtin_types_compatible_p: {
            bump(p);
            if (!expect(p, Tok::LParen, "expected '('")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_type_id(p, DeclCtx::TypeOnly) && expect(p, Tok::Comma, "expected ','") && parse_type_id(p, DeclCtx::TypeOnly);
            nest_end(p, saved);
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::builtin_choose_expr: {
            bump(p);
            if (!expect(p, Tok::LParen, "expected '('")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_expression_list(p, Tok::RParen);
            nest_end(p, saved);
            return ok;
        }
        case Kw::requires_: return parse_requires_expression(p);
        default: break;
    }
    if (is_builtin_type_keyword(kw_of(t))) {
        while (is_builtin_type_keyword(kw(p))) bump(p);
        return parse_functional_cast_tail(p);
    }
    return fail(p, "expected an expression");
}

bool parse_postfix(Parser* p) {
    if (!parse_primary(p)) return false;
    for (;;) {
        switch (tk(p)) {
            case Tok::LSquare: {
                bump(p);
                u32 saved = nest_begin(p);
                bool ok = at(p, Tok::RSquare) || parse_expression_list(p, Tok::RSquare);
                if (ok && p->toks.data[p->pos - 1].kind != Tok::RSquare) ok = expect(p, Tok::RSquare, "expected ']'");
                nest_end(p, saved);
                if (!ok) return false;
                break;
            }
            case Tok::LParen: {
                bump(p);
                u32 saved = nest_begin(p);
                bool ok = parse_expression_list(p, Tok::RParen);
                nest_end(p, saved);
                if (!ok) return false;
                break;
            }
            case Tok::Period:
            case Tok::Arrow: {
                bump(p);
                NameInfo n = {};
                if (!parse_name(p, &n, kNameMember)) return false;
                break;
            }
            case Tok::PlusPlus:
            case Tok::MinusMinus: bump(p); break;
            default: return true;
        }
    }
}

bool parse_cast_expression(Parser* p) {
    const PpToken& t = cur(p);
    switch (t.kind) {
        case Tok::PlusPlus: case Tok::MinusMinus: case Tok::Star: case Tok::Amp: case Tok::Plus: case Tok::Minus:
        case Tok::Exclaim: case Tok::Tilde:
            bump(p);
            return parse_cast_expression(p);
        case Tok::AmpAmp:
            // The address of a label, a GNU extension.
            bump(p);
            return parse_cast_expression(p);
        case Tok::LParen:
            if (paren_is_cast(p)) {
                bump(p);
                u32 saved = nest_begin(p);
                bool ok = parse_type_id(p, DeclCtx::TypeId);
                nest_end(p, saved);
                if (!ok || !expect(p, Tok::RParen, "expected ')'")) return false;
                if (at(p, Tok::LBrace)) return parse_braced_init_list(p);  // a compound literal
                return parse_cast_expression(p);
            }
            return parse_postfix(p);
        case Tok::ColonColon: {
            Kw next = kw_of(peek(p));
            if (next == Kw::new_ || next == Kw::delete_) {
                bump(p);
                return parse_cast_expression(p);
            }
            return parse_postfix(p);
        }
        case Tok::Identifier: break;
        default: return parse_postfix(p);
    }
    switch (kw_of(t)) {
        case Kw::sizeof_:
            bump(p);
            if (at(p, Tok::Ellipsis)) {
                bump(p);
                if (!expect(p, Tok::LParen, "expected '(' after sizeof...")) return false;
                if (at_ident(p)) bump(p);
                return expect(p, Tok::RParen, "expected ')'");
            }
            if (at(p, Tok::LParen) && paren_holds_type(p)) {
                bump(p);
                u32 saved = nest_begin(p);
                bool ok = parse_type_id(p, DeclCtx::TypeId);
                nest_end(p, saved);
                return ok && expect(p, Tok::RParen, "expected ')'");
            }
            return parse_cast_expression(p);
        case Kw::alignof_:
            bump(p);
            if (at(p, Tok::LParen) && paren_holds_type(p)) {
                bump(p);
                u32 saved = nest_begin(p);
                bool ok = parse_type_id(p, DeclCtx::TypeId);
                nest_end(p, saved);
                return ok && expect(p, Tok::RParen, "expected ')'");
            }
            return parse_cast_expression(p);
        case Kw::noexcept_: {
            bump(p);
            if (!expect(p, Tok::LParen, "expected '(' after noexcept")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_expression(p);
            nest_end(p, saved);
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::new_: return parse_new(p);
        case Kw::delete_:
            bump(p);
            if (at(p, Tok::LSquare) && peek(p).kind == Tok::RSquare) {
                bump(p);
                bump(p);
            }
            return parse_cast_expression(p);
        case Kw::co_await_:
        case Kw::extension:
        case Kw::real:
        case Kw::imag:
            bump(p);
            return parse_cast_expression(p);
        default: return parse_postfix(p);
    }
}

bool parse_binary(Parser* p, int min_precedence) {
    if (!parse_cast_expression(p)) return false;
    for (;;) {
        Tok op = tk(p);
        int precedence = binary_precedence(op);
        if (precedence == 0 || precedence < min_precedence) return true;
        if (p->no_greater != 0 && (op == Tok::Greater || op == Tok::GreaterGreater)) return true;
        if (peek(p).kind == Tok::Ellipsis) return true;  // a fold expression's operator
        bump(p);
        if (!parse_binary(p, precedence + 1)) return false;
    }
}

bool parse_lambda(Parser* p) {
    u32 outer_scope = p->scope;
    u32 saved_greater = nest_begin(p);
    scope_push(p, ScopeKind::Function, 0);
    bump(p);  // [
    bool ok = true;
    while (ok && !at(p, Tok::RSquare)) {
        if (at(p, Tok::Amp) || at(p, Tok::Equal)) {
            // A default, or a capture by reference.
            bump(p);
            if (at(p, Tok::Comma) || at(p, Tok::RSquare)) {
                eat(p, Tok::Comma);
                continue;
            }
        }
        if (at(p, Tok::Star)) bump(p);  // *this
        eat(p, Tok::Ellipsis);
        if (at_kw(p, Kw::this_)) {
            bump(p);
        } else if (at_ident(p)) {
            u32 name = cur(p).ident;
            u32 name_tok = p->pos;
            bump(p);
            eat(p, Tok::Ellipsis);
            if (at(p, Tok::Equal) || at(p, Tok::LBrace) || at(p, Tok::LParen)) {
                // An init-capture declares a variable.
                u32 var = declare(p, DeclKind::Var, name, name_tok, p->scope, 0);
                u32 saved_parent = p->parent;
                ChildList* saved_orphans = p->orphans;
                if (var != 0) {
                    p->parent = var;
                    p->orphans = nullptr;
                }
                if (eat(p, Tok::Equal)) {
                    ok = parse_initializer_clause(p);
                } else if (at(p, Tok::LBrace)) {
                    ok = parse_braced_init_list(p);
                } else {
                    bump(p);
                    ok = parse_expression_list(p, Tok::RParen);
                }
                p->parent = saved_parent;
                p->orphans = saved_orphans;
            }
        } else {
            ok = fail(p, "expected a lambda capture");
        }
        if (!eat(p, Tok::Comma)) break;
    }
    ok = ok && expect(p, Tok::RSquare, "expected ']' after the lambda's captures");

    if (ok && at(p, Tok::Less)) {
        TemplateHead head = {};
        ok = parse_template_parameter_list(p, &head);
        if (ok) {
            p->scope = head.scope;
            give(p, &head.params);
            if (at_kw(p, Kw::requires_)) ok = parse_requires_clause(p);
        }
    }
    if (ok) skip_attributes(p);
    Declarator d = {};
    if (ok && at(p, Tok::LParen)) {
        ok = parse_parameter_clause(p, &d, true);
        if (ok) {
            give(p, &d.params);
            if (p->tentative == 0) p->scopes.data[d.proto_scope].reserved = kScopeOfLambda;
        }
    }
    // What may follow the parameters, in any order we find it.
    while (ok) {
        if (skip_attributes(p)) continue;
        if (at_kw(p, Kw::mutable_) || at_kw(p, Kw::constexpr_) || at_kw(p, Kw::consteval_) || at_kw(p, Kw::static_)) {
            bump(p);
        } else if (at_kw(p, Kw::noexcept_)) {
            bump(p);
            if (at(p, Tok::LParen)) ok = skip_balanced(p);
        } else if (at_kw(p, Kw::throw_)) {
            bump(p);
            if (at(p, Tok::LParen)) ok = skip_balanced(p);
        } else if (at(p, Tok::Arrow)) {
            bump(p);
            u32 saved_scope = p->scope;
            if (d.proto_scope != 0) p->scope = d.proto_scope;
            ok = parse_type_id(p, DeclCtx::TypeOnly);
            p->scope = saved_scope;
        } else if (at_kw(p, Kw::requires_)) {
            ok = parse_requires_clause(p);
        } else {
            break;
        }
    }
    if (ok) {
        if (!at(p, Tok::LBrace)) {
            ok = fail(p, "expected the lambda's body");
        } else if (p->tentative != 0) {
            // Nothing is declared while looking ahead, so the body's own names would be
            // unknown: step over it.
            ok = skip_balanced(p);
        } else {
            if (d.proto_scope != 0) {
                // The parameters' scope sits inside the captures' scope already.
                p->scope = d.proto_scope;
            }
            ok = parse_compound_statement(p);
        }
    }
    p->scope = outer_scope;
    nest_end(p, saved_greater);
    return ok;
}

// Declares a copy of `decl` and of everything written inside it.
static void declare_copy(Parser* p, u32 decl) {
    Decl d = p->decls.data[decl];
    u32 copy = declare_unnamed(p, d.kind, d.name, d.tok, d.scope, d.flags);
    if (copy == 0 || d.first_child == 0) return;
    ParentSave saved = parent_begin(p, copy);
    for (u32 child = d.first_child; child != 0; child = p->decls.data[child].next) declare_copy(p, child);
    parent_end(p, saved);
}

bool parse_requires_expression(Parser* p) {
    bump(p);  // requires
    u32 outer_scope = p->scope;
    u32 saved_greater = nest_begin(p);
    bool ok = true;
    if (at(p, Tok::LParen)) {
        Declarator d = {};
        ok = parse_parameter_clause(p, &d, true);
        if (ok && d.proto_scope != 0 && p->tentative == 0) p->scopes.data[d.proto_scope].reserved = kScopeOfRequires;
        if (ok) {
            // clang's list has a requires-expression's parameters twice (once as the
            // declarations of its body, once as its parameters); so does ours.
            u32 last = d.params.last;
            for (u32 one = d.params.first; one != 0; one = p->decls.data[one].next) {
                ChildList* saved_orphans = p->orphans;
                p->orphans = &d.params;
                declare_copy(p, one);
                p->orphans = saved_orphans;
                if (one == last) break;
            }
            give(p, &d.params);
            if (d.proto_scope != 0) p->scope = d.proto_scope;
        }
    }
    ok = ok && expect(p, Tok::LBrace, "expected '{' in a requires expression");
    while (ok && !at(p, Tok::RBrace) && !at(p, Tok::Eof)) {
        if (at_kw(p, Kw::typename_)) {
            bump(p);
            NameInfo n = {};
            ok = parse_name(p, &n, kNameWantType);
        } else if (at(p, Tok::LBrace)) {
            bump(p);
            ok = parse_expression(p) && expect(p, Tok::RBrace, "expected '}'");
            if (ok && at_kw(p, Kw::noexcept_)) bump(p);
            if (ok && eat(p, Tok::Arrow)) {
                // A type constraint: a concept name with optional arguments.
                NameInfo n = {};
                ok = parse_name(p, &n, kNameWantType);
            }
        } else if (at_kw(p, Kw::requires_)) {
            bump(p);
            ok = parse_binary(p, 4);
        } else {
            ok = parse_expression(p);
        }
        ok = ok && expect(p, Tok::Semi, "expected ';' after a requirement");
    }
    ok = ok && expect(p, Tok::RBrace, "expected '}'");
    p->scope = outer_scope;
    nest_end(p, saved_greater);
    return ok;
}

}  // namespace

bool parse_requires_clause(Parser* p) {
    bump(p);  // requires
    // constraint-logical-or-expression: primaries joined by && and ||.
    for (;;) {
        if (!parse_primary(p)) return false;
        // A call or member access cannot follow a primary here without parentheses, but
        // template arguments were taken with the name.
        if (at(p, Tok::AmpAmp) || at(p, Tok::PipePipe)) {
            bump(p);
            continue;
        }
        return true;
    }
}

bool parse_constant_expression(Parser* p) {
    if (!parse_binary(p, 4)) return false;
    if (at(p, Tok::Question)) {
        bump(p);
        u32 saved = nest_begin(p);
        bool ok = parse_expression(p);
        nest_end(p, saved);
        return ok && expect(p, Tok::Colon, "expected ':' in a conditional expression") && parse_assignment_expression(p);
    }
    return true;
}

bool parse_assignment_expression(Parser* p) {
    if (at_kw(p, Kw::throw_)) {
        bump(p);
        switch (tk(p)) {
            case Tok::Semi: case Tok::RParen: case Tok::Comma: case Tok::RSquare: case Tok::RBrace: case Tok::Colon: return true;
            default: return parse_assignment_expression(p);
        }
    }
    if (at_kw(p, Kw::co_yield_)) {
        bump(p);
        return parse_initializer_clause(p);
    }
    if (!parse_binary(p, 4)) return false;
    if (at(p, Tok::Question)) {
        bump(p);
        u32 saved = nest_begin(p);
        bool ok = parse_expression(p);
        nest_end(p, saved);
        return ok && expect(p, Tok::Colon, "expected ':' in a conditional expression") && parse_assignment_expression(p);
    }
    if (is_assignment_operator(tk(p))) {
        if (p->no_greater != 0 && tk(p) == Tok::GreaterGreaterEqual) return true;
        bump(p);
        return parse_initializer_clause(p);
    }
    return true;
}

bool parse_expression(Parser* p) {
    for (;;) {
        if (!parse_assignment_expression(p)) return false;
        if (!at(p, Tok::Comma) || peek(p).kind == Tok::Ellipsis) return true;
        bump(p);
    }
}

bool parse_initializer_clause(Parser* p) {
    if (at(p, Tok::LBrace)) return parse_braced_init_list(p);
    return parse_assignment_expression(p);
}

bool parse_braced_init_list(Parser* p) {
    if (!expect(p, Tok::LBrace, "expected '{'")) return false;
    u32 saved = nest_begin(p);
    bool ok = true;
    while (ok && !at(p, Tok::RBrace)) {
        // Designators: .name = value, .name{value}, [index] = value.
        if (at(p, Tok::Period) && is_ident(peek(p))) {
            bump(p);
            bump(p);
            if (at(p, Tok::Equal)) bump(p);
        } else if (at(p, Tok::LSquare) && !(peek(p).kind == Tok::RSquare || peek(p).kind == Tok::Amp || peek(p).kind == Tok::Equal)) {
            // "[expr] =" is a designator; "[captures]" starts a lambda. Try the designator.
            Mark mark = look_begin(p);
            bump(p);
            bool designator = parse_constant_expression(p) && at(p, Tok::RSquare) && peek(p).kind == Tok::Equal;
            look_end(p, mark);
            if (designator) {
                bump(p);
                ok = parse_constant_expression(p) && expect(p, Tok::RSquare, "expected ']'") && expect(p, Tok::Equal, "expected '='");
                if (!ok) break;
            }
        }
        ok = parse_initializer_clause(p);
        eat(p, Tok::Ellipsis);
        if (!eat(p, Tok::Comma)) break;
    }
    nest_end(p, saved);
    return ok && expect(p, Tok::RBrace, "expected '}'");
}

bool parse_expression_list(Parser* p, Tok closer) {
    if (eat(p, closer)) return true;
    for (;;) {
        if (!parse_initializer_clause(p)) return false;
        eat(p, Tok::Ellipsis);
        if (!eat(p, Tok::Comma)) break;
    }
    if (closer == Tok::RParen) return expect(p, Tok::RParen, "expected ')'");
    return expect(p, closer, "expected ']'");
}

}  // namespace uc
