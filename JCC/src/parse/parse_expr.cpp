// Names, template arguments and expressions.
#include "lex/lexer.h"
#include "parse/parse_internal.h"

namespace uc {

namespace {

bool parse_cast_expression(Parser* p);
bool parse_lambda(Parser* p);
bool parse_requires_expression(Parser* p);

// The lambdas among the Nodes made from `first_node` on: written in the pattern of an expansion.
static void mark_pattern_lambdas(Parser* p, u32 first_node) {
    if (p->tentative != 0) return;
    for (u32 n = first_node; n < p->nodes.count; ++n) {
        if (p->nodes.data[n].kind == NodeKind::Lambda) p->nodes.data[n].reserved |= kLambdaInPattern;
    }
}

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
        case Kw::int128_t:
        case Kw::uint128_t:
        case Kw::float128:
        case Kw::float16:
        case Kw::complex_:
        case Kw::bitint:
        case Kw::bf16: return true;
        default: return false;
    }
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
        case Tok::StringLiteral: {
            // operator"" _x, or operator""_x where the suffix is part of the string token.
            const Str written = pp_spelling(p->pp, &p->arena, cur(p));
            bool suffixed = written.len != 0 && written.data[written.len - 1] != '"';
            if (written.len < 2 || (written.data[0] != 'R' && (written.data[0] != '"' || written.data[1] != '"'))) {
                if (p->tentative == 0) fail(p, "the string of a literal operator is \"\"");  // (and read on)
            }
            bump(p);
            // (More empty strings join it, CWG 1473: operator"" "" _x.)
            while (tk(p) == Tok::StringLiteral) {
                const Str more = pp_spelling(p->pp, &p->arena, cur(p));
                suffixed = suffixed || (more.len != 0 && more.data[more.len - 1] != '"');
                bump(p);
            }
            // (The suffix may be a keyword's spelling: operator""if.)
            if (tk(p) == Tok::Identifier) bump(p);
            else if (!suffixed && p->tentative == 0) fail(p, "expected the suffix's name after operator\"\"");  // (and read on)
            out->name = kNameLiteralOperator;
            return true;
        }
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
    if (ds.is_constexpr && p->tentative == 0) fail(p, "a type name cannot be 'constexpr'");  // (and read on)
    Declarator d = {};
    if (!parse_declarator(p, &d, kDeclaratorAbstract | kDeclaratorConversion)) return false;
    give(p, &ds.orphans);
    out->name = kNameConversion;
    out->flags |= kNameIsConversion;
    return true;
}

// Whether <...> after a name that is not known to be a template is a template argument list:
// it is taken as one if it parses as one and a call follows.
// Whether "<...>" at the cursor are template arguments followed by "::" or by a name ("a < b > c"
// is no expression), or inside other template arguments by what ends one.
bool template_args_then_scope(Parser* p) {
    Mark mark = look_begin(p);
    bool ok = parse_template_args(p) && (at(p, Tok::ColonColon) || at_ident(p) || (p->no_greater > 0 && (at(p, Tok::Comma) || angles_closed(cur(p)) != 0)));
    look_end(p, mark);
    return ok;
}

// "a.x<int>;": arguments after a member's name that end the expression, or are followed by an
// operator (a name before a comparison "a.x < b > ;" would have nothing to compare with).
bool guess_member_variable_template_args(Parser* p) {
    Mark mark = look_begin(p);
    // (Or an operator or another separator after them, "a.x<int> + 4", "a.x<T> && b": the member
    // is a template of that name, which the declarations say some class has.)
    bool ok = parse_template_args(p) && (at(p, Tok::Semi) || at(p, Tok::RParen) || at(p, Tok::Comma) || at(p, Tok::RSquare) || at(p, Tok::RBrace) ||
                                         at(p, Tok::Question) || at(p, Tok::Colon) || at(p, Tok::AmpAmp) || at(p, Tok::PipePipe) || at(p, Tok::EqualEqual) ||
                                         at(p, Tok::ExclaimEqual) || at(p, Tok::Plus) || at(p, Tok::Minus) || at(p, Tok::Star) || at(p, Tok::Slash));
    look_end(p, mark);
    return ok;
}

// Whether `decl` is a function, or a using-declaration that names one.
bool names_function(const Parser* p, u32 decl) {
    for (u32 steps = 0; steps < 4 && p->decls.data[decl].kind == DeclKind::UsingDecl && p->decls.data[decl].target != 0; ++steps) decl = p->decls.data[decl].target;
    return p->decls.data[decl].kind == DeclKind::Function;
}

bool guess_template_args(Parser* p) {
    Mark mark = look_begin(p);
    bool ok = parse_template_args(p) && (at(p, Tok::LParen) || at(p, Tok::ColonColon));
    look_end(p, mark);
    return ok;
}

}  // namespace

// Whether a name in the tokens from `first` to `end` (template arguments, parsed) is a template
// parameter's.
static bool args_depend(const Parser* p, u32 first, u32 end) {
    for (u32 t = first; t < end; ++t) {
        u32 ref = p->tok_ref.data[t];
        if (ref == 0) {
            // (A name nothing was found for may be a parameter's, of a template not known yet.)
            if (is_ident(p->toks.data[t])) return true;
            continue;
        }
        DeclKind kind = p->decls.data[ref].kind;
        if (kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam) return true;
    }
    return false;
}

// Whether the object of "M.Y <", the Node `object`, is a variable whose class is known here, not
// a template's parameter, and whose class declares `name` as something that is not a template
// (a data member, a function): then the '<' is less-than, as lookup in the class finds,
// [basic.lookup.classref]. "MousePosition.Y < (Value + HalfKeyHitSize.Y)" of an FVector2D,
// where a class elsewhere has a member template Y (SLATE_ATTRIBUTE's).
static bool member_surely_not_template(Parser* p, u32 member, u32 name) {
    if (member == 0 || p->nodes.data[member].kind != NodeKind::Member) return false;
    u32 object = p->nodes.data[member].first;
    if (object == 0 || p->nodes.data[object].kind != NodeKind::Name) return false;
    // (After "->", only a pointer declared as one: an object of a class with an operator->,
    // "CameraShakeClass->GetDefaultObject<T>()" of a TSubclassOf, names a member of another class.)
    bool arrow = static_cast<Tok>(p->nodes.data[member].op) == Tok::Arrow;
    u32 decl = p->nodes.data[object].ref;
    for (u32 hops = 0; hops < 8; ++hops) {
        if (decl == 0 || decl >= p->syntax.count) return false;
        DeclKind kind = p->decls.data[decl].kind;
        if (kind != DeclKind::Var && kind != DeclKind::Param && kind != DeclKind::Field && kind != DeclKind::Typedef) return false;
        const DeclSyntax& sx = p->syntax.data[decl];
        if (sx.spec_first == 0 || sx.spec_end <= sx.spec_first) return false;
        // How many '*' its declarator has (an alias's are in its type, after the class).
        u32 stars = 0;
        for (u32 t = sx.decl_first; t < sx.decl_end && kind != DeclKind::Typedef; ++t) {
            Tok tk = p->toks.data[t].kind;
            if (tk == Tok::Equal || tk == Tok::LBrace || tk == Tok::LParen) break;  // (its initializer)
            stars += tk == Tok::Star;
        }
        // (Not those inside template arguments: "TOptional<TTuple<const FX*, int>> AttrAndKey"
        // is no pointer, and "AttrAndKey->Get<0>()" names TTuple's Get.)
        for (u32 t = sx.spec_first, level = 0; t < sx.spec_end; ++t) {
            Tok tk = p->toks.data[t].kind;
            if (tk == Tok::Less) ++level;
            else if (u32 closed = angles_closed(p->toks.data[t]); closed != 0) level -= level < closed ? level : closed;
            else if (tk == Tok::Star && level == 0) ++stars;
        }
        if (stars > (arrow && hops == 0 ? 1u : 0u)) return false;
        if (arrow && hops == 0 && stars != 1) return false;
        // The last name outside template arguments: the class, or a typedef to follow.
        u32 last = 0;
        u32 last_tok = 0;
        u32 depth = 0;
        for (u32 t = sx.spec_first; t < sx.spec_end; ++t) {
            Tok tk = p->toks.data[t].kind;
            if (tk == Tok::Less) ++depth;
            else if (u32 closed = angles_closed(p->toks.data[t]); closed != 0) depth -= depth < closed ? depth : closed;
            else if (depth == 0 && is_ident(p->toks.data[t])) {
                last = p->tok_ref.data[t];
                last_tok = t;
            }
        }
        if (last == 0) return false;
        DeclKind lk = p->decls.data[last].kind;
        if (lk == DeclKind::Typedef) {
            decl = last;
            continue;
        }
        if (lk != DeclKind::Class && lk != DeclKind::ClassTemplate) return false;
        // (Not a class template's instance whose arguments name parameters: a specialization of
        // it may declare anything.)
        if (lk == DeclKind::ClassTemplate && args_depend(p, last_tok + 1, sx.spec_end)) return false;
        // (Nor one of a template that is specialized: "TBoundValueMap<FBoneTransformAnimationAttribute>",
        // whose specialization declares "template <class T> T* GetData()" where the template
        // declares a function.)
        if (lk == DeclKind::ClassTemplate && (p->decls.data[last].reserved & kTemplateSpecialized)) return false;
        u32 scope = class_scope_of(p, last);
        if (scope == 0) return false;
        u32 found = lookup_local(p, scope, name);
        // (Or a member of an unnamed union or struct in it, TVector2's "union { struct { T X; T Y; };
        // T XY[2]; };".)
        u32 owner = p->scopes.data[scope].owner;
        for (u32 c = found == 0 && owner != 0 ? p->decls.data[owner].first_child : 0, steps = 0; c != 0 && found == 0 && steps < 256; c = p->decls.data[c].next, ++steps) {
            const Decl& cd = p->decls.data[c];
            if (cd.kind != DeclKind::Class || cd.name != 0 || cd.own_scope == 0) continue;
            found = lookup_local(p, cd.own_scope, name);
            if (found != 0) scope = cd.own_scope;
            for (u32 g = found == 0 ? cd.first_child : 0; g != 0 && found == 0; g = p->decls.data[g].next) {
                const Decl& gd = p->decls.data[g];
                if (gd.kind != DeclKind::Class || gd.name != 0 || gd.own_scope == 0) continue;
                found = lookup_local(p, gd.own_scope, name);
                if (found != 0) scope = gd.own_scope;
            }
        }
        if (found == 0) return false;
        for (u32 x = found; x != 0; x = p->decls.data[x].prev_named) {
            if (p->decls.data[x].scope != scope) continue;
            DeclKind xk = p->decls.data[x].kind;
            if (xk != DeclKind::Field && xk != DeclKind::Var && xk != DeclKind::Function) return false;
        }
        return true;
    }
    return false;
}

// Whether the "<" here closes as "...>)".
static bool ends_in_expansion(const Parser* p) {
    u32 depth = 0;
    for (u32 t = p->pos; t < p->toks.count && t < p->pos + 64; ++t) {
        const Tok kind = p->toks.data[t].kind;
        if (kind == Tok::Semi || kind == Tok::LBrace) return false;
        if (kind == Tok::Less) ++depth;
        if (kind == Tok::Greater && --depth == 0) return p->toks.data[t - 1].kind == Tok::Ellipsis && t + 1 < p->toks.count && p->toks.data[t + 1].kind == Tok::RParen;
    }
    return false;
}

bool parse_template_args(Parser* p) {
    u32 open = p->pos;
    if (!expect(p, Tok::Less, "expected '<'")) return false;
    u32 saved = p->no_greater;
    p->no_greater = 1;
    bool ok = true;
    if (!at_greater(p)) {
        for (;;) {
            // A type if it can be one, else an expression.
            u32 arg_first = p->pos;
            bool looking = p->tentative != 0;
            Mark mark = look_begin(p);
            ++p->targ_type;
            bool is_type = parse_type_id(p, DeclCtx::TypeId) && (at(p, Tok::Comma) || at_greater(p) || at(p, Tok::Ellipsis));
            --p->targ_type;
            // (While looking ahead already, the look is all there is to do: it is kept. Looking
            // twice at each of the arguments inside one another takes time that doubles with
            // every level.)
            if (is_type && looking) {
                look_keep(p, mark);
            } else {
                look_end(p, mark);
            }
            // Parsed again for real: what the argument declares (a function type's
            // parameters) is not declared while looking ahead.
            if (is_type) {
                if (looking) {
                    // (kept above)
                } else {
                    ++p->targ_type;
                    bool parsed = parse_type_id(p, DeclCtx::TypeId);
                    --p->targ_type;
                    if (!parsed) {
                        ok = false;
                        break;
                    }
                }
            } else {
                p->node = 0;
                if (at(p, Tok::LBrace) ? !parse_braced_init_list(p) : !parse_constant_expression(p)) {
                    ok = false;
                    break;
                }
                // For semantic analysis: the argument is an expression, and this is its tree.
                u32* slot = p->targ_nodes.find_or_add(arg_first, 0);
                if (p->node != 0) *slot = p->node;
            }
            eat(p, Tok::Ellipsis);
            if (!eat(p, Tok::Comma)) break;
        }
    }
    p->no_greater = saved;
    if (!ok) return false;
    bool whole = tk(p) == Tok::Greater;
    if (!close_angle(p)) return false;
    // A ">>" that closed two lists is now the second ">": the outer list ends after it, and
    // this one has no closing token of its own.
    bool added = false;
    *p->closers.find_or_add(open, 0, &added) = p->pos | (whole ? 0 : kCloserSplit);
    if (added && p->tentative != 0) p->closer_log.push(open);
    return true;
}

static bool names_value(DeclKind kind) {
    return kind == DeclKind::Function || kind == DeclKind::FunctionTemplate || kind == DeclKind::Var || kind == DeclKind::Field || kind == DeclKind::Param ||
           kind == DeclKind::Enumerator || kind == DeclKind::TemplateValueParam || kind == DeclKind::VarTemplate || kind == DeclKind::Binding;
}

// The class or enum that `decl`, a function or variable found before "::", hides in its own scope, [basic.scope.hiding]/2: "int v; struct v
// { static int a; }; int v::a;". `decl` itself where it hides none, or is no function or variable.
// (A using-declaration names both.)
static u32 hidden_type(const Parser* p, u32 decl) {
    const NameKind named = classify(p, decl);
    if (named != NameKind::Value && named != NameKind::FuncTemplate) return decl;
    for (u32 steps = 0; p->decls.data[decl].kind == DeclKind::UsingDecl && p->decls.data[decl].target != 0 && steps < 8; ++steps) decl = p->decls.data[decl].target;
    if (!names_value(p->decls.data[decl].kind)) return decl;
    const u32 scope = p->decls.data[decl].scope;
    for (u32 at = p->decls.data[decl].prev_named; at != 0; at = p->decls.data[at].prev_named) {
        const Decl& d = p->decls.data[at];
        if (d.scope == scope && (d.kind == DeclKind::Class || d.kind == DeclKind::Enum)) return at;
    }
    return decl;
}

// The function or variable that hides the class or enum that `decl`, a using-declaration, brings in: "void X(int); using A::X;", where A::X
// is a class. `decl` itself where it is anything else.
static u32 hiding_value(const Parser* p, u32 decl) {
    const u32 scope = p->decls.data[decl].scope;
    for (u32 at = decl, steps = 0; at != 0 && steps < 64; at = p->decls.data[at].prev_named, ++steps) {
        if (p->decls.data[at].scope != scope) continue;
        u32 of = at;
        for (u32 through = 0; through < 32 && of != 0 && p->decls.data[of].kind == DeclKind::UsingDecl; ++through) of = p->decls.data[of].target;
        if (of == 0) break;
        if (names_value(p->decls.data[of].kind)) return at;
        if (p->decls.data[of].kind != DeclKind::Class && p->decls.data[of].kind != DeclKind::Enum) break;
    }
    return decl;
}

// The scope of a member class or class template `name` that a specialization of the class template whose scope is `scope` defines. 0 if none does.
static u32 specialized_member_scope(Parser* p, u32 scope, u32 name) {
    for (u32 l = scope != 0 ? p->scopes.data[scope].first_link : 0; l != 0; l = p->links.data[l].next) {
        const Scope& linked = p->scopes.data[p->links.data[l].scope];
        if (linked.kind != ScopeKind::Class || linked.owner == 0 || !(p->decls.data[linked.owner].flags & kDeclSpecialization)) continue;
        for (u32 x = lookup_local(p, p->links.data[l].scope, name); x != 0; x = p->decls.data[x].prev_named) {
            const Decl& d = p->decls.data[x];
            const u32 cls = d.kind == DeclKind::Class ? x : d.kind == DeclKind::ClassTemplate ? d.target : 0;
            if (cls != 0 && p->decls.data[cls].own_scope != 0) return p->decls.data[cls].own_scope;
        }
    }
    return 0;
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
    } else if ((mode & (kNameWantType | kNameDeclarator | kNameMember)) != 0 && at_kw(p, Kw::decltype_) && !(mode & kNameAfterDependent)) {
        // "typename decltype(x)::type", or "friend void decltype(x)::f()". (The operand is parsed, and kept for the type, as
        // "decltype(x)::type" without "typename" is.)
        u32 decltype_tok = p->pos;
        bump(p);
        if (!at(p, Tok::LParen)) return fail(p, "expected '(' after decltype");
        {
            Mark mark = look_begin(p);
            bool balanced = skip_balanced(p);
            look_end(p, mark);
            if (!balanced) return fail(p, "expected '(' after decltype");
        }
        bump(p);
        {
            u32 node = p->node;
            u32 saved = nest_begin(p);
            bool ok = parse_expression(p);
            if (ok && p->tentative == 0 && p->node != 0) p->decltypes.put(decltype_tok, p->node);
            nest_end(p, saved);
            p->node = node;
            if (!ok || !expect(p, Tok::RParen, "expected ')' after decltype's operand")) return false;
        }
        if (!expect(p, Tok::ColonColon, "expected '::' after decltype(...)")) return false;
        qualified = true;
        dependent = true;
    }

    for (;;) {
        bool template_keyword = eat_kw(p, Kw::template_);
        NameKind kind = dependent ? NameKind::Dependent : NameKind::Unknown;
        u32 decl = 0;

        if (at(p, Tok::Tilde)) {
            if (template_keyword) return fail(p, "'template' is not written before the name of a destructor");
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
            if (kw_of(peek(p)) == Kw::auto_) p->odd_forms.push(p->pos);
            {
                // A::operator T: T is looked up in A first.
                u32 saved_scope = p->scope;
                if (qualified && !dependent && ctx != 0) {
                    // (Of a specialization, "C<int>::operator Num()": in that one, where the template has no Num or another.)
                    const u32 written =
                        (mode & kNameDeclarator) != 0 && out->template_qualifiers != 0 ? written_member_scope(p, p->pos, ctx, *out) : 0;
                    u32 redirect = scope_push(p, ScopeKind::Redirect, 0);
                    p->scopes.data[redirect].parent = written != 0 ? written : ctx;
                    p->scopes.data[redirect].lexical = saved_scope;
                }
                bool ok = parse_operator_id(p, out);
                p->scope = saved_scope;
                if (!ok) return false;
            }
            out->kind = NameKind::Value;
            if (qualified && !dependent && ctx != 0 && p->scopes.data[ctx].kind == ScopeKind::Namespace && !(out->flags & kNameIsConversion) &&
                !(mode & kNameDeclarator)) {
                // "ds::operator<<(os, v)": the operator functions of that namespace.
                out->decl = lookup_member(p, ctx, out->name);
                p->tok_ref.data[out->name_tok] = out->decl;
            }
            if (at(p, Tok::Less) && !(out->flags & kNameIsConversion)) {
                // operator()<T>, or an operator template named with its arguments.
                u32 found = qualified && !dependent && ctx != 0 ? lookup_member(p, ctx, out->name) : (qualified ? 0 : lookup_unqualified(p, out->name));
                // (Not found: a member called after "." or "->", "x.operator()<A>()", whose
                // class is not looked into here, where what follows reads as arguments.)
                // (operator< and operator<< followed by '<' are arguments only where the name is
                // an operator template's: "friend FArchive& operator<< <T>(FArchive&, X&)".)
                bool less = out->name == kNameOperatorTok + static_cast<u32>(Tok::Less) || out->name == kNameOperatorTok + static_cast<u32>(Tok::LessLess);
                if (template_keyword || classify(p, found) == NameKind::FuncTemplate || (found == 0 && !less && guess_template_args(p))) {
                    if (!parse_template_args(p)) return false;
                    out->flags |= kNameHasTemplateArgs;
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
            if (at(p, Tok::ColonColon)) decl = hidden_type(p, decl);
            if (!qualified && decl != 0 && (at(p, Tok::ColonColon) || (mode & kNameNamespace))) {
                // Before "::" only a namespace, a type or a template is meant: a function or a
                // variable of that name nearer by is passed over ("DebugDraw::Shapes()" inside
                // a member function that is itself named DebugDraw), and so is a template's
                // value parameter (fmt's "align == align::left" of "template <align::type
                // align>").
                u32 saved_scope = p->scope;
                for (u32 steps = 0; steps < 16 && decl != 0; ++steps) {
                    DeclKind found_kind = p->decls.data[decl].kind;
                    bool is_value = names_value(found_kind);
                    // (Where only a namespace is meant, a class or another type too, [basic.lookup.udir].)
                    if (mode & kNameNamespace) is_value = is_value || found_kind == DeclKind::Class || found_kind == DeclKind::Enum || found_kind == DeclKind::Typedef;
                    if (!is_value) break;
                    // (Past the scope it was found from: a member of a base is found from the
                    // derived class, whose namespace comes next, "Inputs::MonoIn" in a class
                    // of namespace Engine with a base that has a member Inputs.)
                    u32 holder = p->decls.data[decl].scope;
                    for (u32 sc = p->scope; sc != 0; sc = p->scopes.data[sc].parent) {
                        if (sc == holder) break;
                        // (Or found from the namespace around an unnamed one, "Target::create()" in it after "enum Keys { Target };".)
                        if ((p->scopes.data[sc].kind == ScopeKind::Class || p->scopes.data[sc].kind == ScopeKind::Namespace) && lookup_member(p, sc, name) == decl) {
                            holder = sc;
                            break;
                        }
                    }
                    // (In a namespace that a using-directive there nominates, "ns1" of "struct ns1 {}; using namespace N;".)
                    u32 nominated = 0;
                    for (u32 l = p->scopes.data[holder].kind == ScopeKind::Namespace ? p->scopes.data[holder].first_link : 0; l != 0 && nominated == 0; l = p->links.data[l].next) {
                        const u32 found = lookup_member(p, p->links.data[l].scope, name);
                        const NameKind fk = classify(p, found);
                        if (fk == NameKind::Namespace || (!(mode & kNameNamespace) && (fk == NameKind::Type || fk == NameKind::ClassTemplate))) nominated = found;
                    }
                    if (nominated != 0) {
                        decl = nominated;
                        break;
                    }
                    u32 outer = p->scopes.data[holder].parent;
                    if (outer == 0) {
                        decl = 0;
                        break;
                    }
                    p->scope = outer;
                    decl = lookup_unqualified(p, name);
                    if (!(mode & kNameNamespace)) decl = hidden_type(p, decl);
                }
                p->scope = saved_scope;
                if (decl == 0) {
                    // (Or a namespace a using-directive in a block around names, which the
                    // lookup from outside the function no longer sees: "FlushState::Everything"
                    // after "using namespace UE::MovieScene;" in a member function of a class
                    // with a member FlushState.)
                    for (u32 sc = p->scope; sc != 0 && decl == 0; sc = p->scopes.data[sc].parent) {
                        ScopeKind sk = p->scopes.data[sc].kind;
                        if (sk != ScopeKind::Block && sk != ScopeKind::Function) break;
                        for (u32 l = p->scopes.data[sc].first_link; l != 0 && decl == 0; l = p->links.data[l].next) {
                            u32 to = p->links.data[l].scope;
                            if (p->scopes.data[to].kind != ScopeKind::Namespace) continue;
                            u32 found = lookup_member(p, to, name);
                            DeclKind fk = found != 0 ? p->decls.data[found].kind : DeclKind::None;
                            if (fk == DeclKind::Namespace || fk == DeclKind::NamespaceAlias || fk == DeclKind::Class || fk == DeclKind::Typedef || fk == DeclKind::Enum ||
                                fk == DeclKind::ClassTemplate || fk == DeclKind::AliasTemplate) {
                                decl = found;
                            }
                        }
                    }
                }
            }
            if (decl != 0 && p->decls.data[decl].kind == DeclKind::UsingDecl && !at(p, Tok::ColonColon) && !(mode & (kNameDeclarator | kNameTag | kNameNamespace))) {
                decl = hiding_value(p, decl);
                // (Of a variable template, the template itself: only its specializations are used.)
                u32 of = decl;
                for (u32 through = 0; through < 32 && of != 0 && p->decls.data[of].kind == DeclKind::UsingDecl && p->scopes.data[p->decls.data[of].scope].kind != ScopeKind::Class; ++through) of = p->decls.data[of].target;
                if (of != 0 && p->decls.data[of].kind == DeclKind::VarTemplate) decl = of;
            }
            if (decl != 0 && p->decls.data[decl].kind == DeclKind::Function && (p->decls.data[decl].flags & kDeclSpecialization) && !(mode & (kNameDeclarator | kNameTag | kNameNamespace))) {
                // (A specialization is found by its template, "&N::f" after "template <> int f(short);": what else goes by the name.)
                u32 general = p->decls.data[decl].prev_named;
                for (u32 steps = 0; steps < 4096 && general != 0; general = p->decls.data[general].prev_named, ++steps) {
                    if (p->decls.data[general].scope == p->decls.data[decl].scope && !(p->decls.data[general].flags & kDeclSpecialization)) break;
                }
                if (general != 0 && (p->decls.data[general].kind == DeclKind::Function || p->decls.data[general].kind == DeclKind::FunctionTemplate)) decl = general;
            }
            // ("foo::string s;" before any "namespace foo": semantic analysis asks again whether it was declared only further on.)
            if (decl == 0 && !qualified && p->tentative == 0 && !p->lang_c && !p->lookup_dependent && at(p, Tok::ColonColon)) p->unfound_names.push(UnfoundName{out->name_tok, p->scope});
            // ("::foo" where only "N::foo" is: nothing at file scope, however the name is declared elsewhere.)
            if (decl == 0 && qualified && ctx == 1 && previous_name == 0 && p->tentative == 0 && !p->lang_c && !p->lookup_dependent && !(mode & (kNameDeclarator | kNameTag | kNameMember)) && !at(p, Tok::ColonColon))
                p->unfound_names.push(UnfoundName{out->name_tok, 1});
            // Also while looking ahead: a reading that is kept with look_keep is not parsed again.
            p->tok_ref.data[out->name_tok] = decl;
            if (decl != 0 && !qualified && p->lookup_unseen != 0 && !(mode & (kNameDeclarator | kNameTag))) note_outside_name(p, name, out->name_tok, p->lookup_unseen);
            if (decl != 0 && !(mode & (kNameDeclarator | kNameTag))) {
                const NameFilter filter = at(p, Tok::ColonColon) ? NameFilter::BeforeScope : (mode & kNameNamespace) ? NameFilter::Namespace : NameFilter::None;
                note_name_rivals(p, name, out->name_tok, decl, qualified ? ctx : 0, filter);
            }
            if (decl != 0) {
                kind = classify(p, decl);
                // (Before "::" the function or variable that hides the class or enum does not count.)
                const DeclKind named = p->decls.data[decl].kind;
                if (at(p, Tok::ColonColon) && (named == DeclKind::Class || named == DeclKind::Enum)) kind = NameKind::Type;
            } else if (p->lookup_dependent || through_template) {
                // A specialization of the qualifying template may declare it.
                kind = NameKind::Dependent;
            }
        }

        // "c.A<int>::f()": the object's class is not looked into here, but the class template
        // before the "::" is a name of the context, which semantic analysis reads the qualifier from.
        if (dependent && !qualified && (mode & kNameMember) && at(p, Tok::Less) && template_args_then_scope(p)) {
            u32 found = lookup_unqualified(p, name);
            if (classify(p, found) == NameKind::ClassTemplate) p->tok_ref.data[out->name_tok] = found;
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
        u32 args_first = 0;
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
                    } else if (kind == NameKind::Dependent && qualified && !dependent && p->template_names.contains(name) && template_args_then_scope(p)) {
                        // A member template of a specialization written out, whose members are not
                        // looked into here, named with its arguments and scoped further or declaring something:
                        // "allocator_traits<allocator<int>>::rebind_alloc<double>::value_type v;"
                        // as a statement. (The statement's other reading, "a < b > ::c", is no
                        // reading of a name that is declared as a template.)
                        take = true;
                    } else if ((mode & kNameAfterDecltype) && p->template_names.contains(name) && (template_args_then_scope(p) || guess_template_args(p) || guess_member_variable_template_args(p))) {
                        // "f<decltype(Partial())::Element<0>>()", of a class that is no dependent
                        // one, with "template" left out as it may be: the same reading of a template's name.
                        take = true;
                    } else if (kind == NameKind::Dependent && qualified && ends_in_expansion(p)) {
                        // "decltype(&C::Requires<Ts...>)" with "template" left out, which MSVC and clang-cl take: no
                        // comparison has a pack expanded just before its ">".
                        take = true;
                    } else if (!(mode & kNameNoGuess) && !((mode & kNameMember) && member_surely_not_template(p, p->member_object, name)) &&
                               (p->template_names.contains(name) ||
                                (kind == NameKind::Unknown && (p->class_depth != 0 || (!qualified && !(mode & kNameMember)))) ||
                                (kind == NameKind::Dependent && decl == 0 && !qualified && !(mode & kNameMember))) &&
                               (guess_template_args(p) ||
                                ((mode & kNameMember) && p->template_names.contains(name) && guess_member_variable_template_args(p)))) {
                        // A template declared somewhere, a member the class declares further
                        // down, or a name nothing declares yet: a function template that is
                        // found when the call is instantiated.
                        take = true;
                        if (mode & kNameMember) {
                            ++p->stats.guessed_member_templates;
                        } else {
                            ++p->stats.guessed_templates;
                        }
                    }
                    break;
                case NameKind::Value:
                    // An unqualified name that finds a function that is no template, followed by
                    // "<": a template's name with its arguments, as C++20 has it
                    // ("NewObject<UPackage>(...)" in namespace PyUtil, whose own NewObject hides the
                    // global template, found again by the arguments' namespaces). Where there is no
                    // template of the name the call is no valid one.
                    take = template_keyword ||
                           (!qualified && !(mode & (kNameMember | kNameNoGuess)) && decl != 0 && names_function(p, decl) && guess_template_args(p));
                    break;
                default:
                    take = template_keyword;
                    break;
            }
            if (take) {
                args_first = p->pos;
                if (!parse_template_args(p)) return false;
                has_args = true;
                if (kind == NameKind::ClassTemplate) {
                    kind = NameKind::Type;
                } else if (kind == NameKind::FuncTemplate || kind == NameKind::VarTemplate) {
                    kind = NameKind::Value;
                }
            }
        }

        // "Ts...[N]" (C++26): a type of a pack, which is the whole name's component. The index is kept at its "[".
        bool indexed = false;
        // ("this->Ts...[1]::b": what follows "->" is not looked up, a pack's name before an index is.)
        if (decl == 0 && (mode & kNameMember) && !qualified && at(p, Tok::Ellipsis) && peek(p).kind == Tok::LSquare) {
            decl = lookup_unqualified(p, name);
            if (decl != 0) p->tok_ref.data[p->pos - 1] = decl;
        }
        if (decl != 0 && at(p, Tok::Ellipsis) && peek(p).kind == Tok::LSquare && p->decls.data[decl].kind == DeclKind::TemplateTypeParam && (p->decls.data[decl].flags & kDeclPack)) {
            bump(p);
            const u32 open = p->pos;
            bump(p);
            const u32 node = p->node;
            const u32 saved = nest_begin(p);
            p->node = 0;
            const bool ok = parse_assignment_expression(p);
            if (ok && p->node != 0) p->bounds.put(open, p->node);
            nest_end(p, saved);
            p->node = node;
            if (!ok || !expect(p, Tok::RSquare, "expected ']' after the pack's index")) return false;
            indexed = true;
        }

        bool more = at(p, Tok::ColonColon);
        if (more && (mode & kNameDeclarator) && peek(p).kind == Tok::Star) more = false;
        if (more && p->lang_c && p->tentative == 0) return fail(p, "'::' is not part of C");  // ("s::member" for "s->member")
        if (more) {
            // What the component names decides where the next one is looked up.
            bool dep = false;
            u32 next_ctx = 0;
            if (indexed) {
                dep = true;
            } else if (decl != 0 && (kind == NameKind::Namespace || kind == NameKind::Type || kind == NameKind::ClassTemplate)) {
                next_ctx = qualifier_scope(p, decl, &dep);
                if (next_ctx == 0 && has_args && name == p->keywords->words[kWord_make_integer_seq]) next_ctx = integer_seq_scope(p, out->name_tok);
                // ("int R<int>::N::f() { ... }" where only R<int>, or R<T*>, defines the N it has: such a one's. Which, the declaration says.)
                const bool member = next_ctx == 0 && !dep && out->template_qualifiers != 0 && (mode & (kNameDeclarator | kNameTag)) != 0;
                if (member && p->decls.data[decl].kind == (has_args ? DeclKind::ClassTemplate : DeclKind::Class)) next_ctx = specialized_member_scope(p, ctx, name);
            }
            if (has_args) {
                // (Arguments that name no template parameter, "A<int>::": see claim_heads.)
                ++out->template_qualifiers;
                if (!args_depend(p, args_first, p->pos)) ++out->fixed_qualifiers;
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

bool parse_exists_condition(Parser* p, NameExists* exists, bool* dependent) {
    *exists = NameExists::NotKnown;
    if (!at(p, Tok::LParen)) return fail(p, "expected '('");
    Mark mark = look_begin(p);
    bump(p);
    NameInfo name = {};
    const bool named = parse_name(p, &name, kNameNoGuess) && at(p, Tok::RParen);
    look_end(p, mark);
    if (!skip_balanced(p)) return fail(p, "expected ')'");
    if (!at(p, Tok::LBrace)) return fail(p, "expected '{'");
    if (dependent != nullptr) {
        *dependent = named && (name.flags & kNameQualified) && !(name.flags & (kNameIsOperator | kNameIsConversion | kNameIsConstructor | kNameIsDestructor)) &&
                     (name.kind == NameKind::Dependent || name.dependent_scope || (name.scope != 0 && scope_is_templated(p, name.scope)));
    }
    // (Operators, constructors and the like are not asked about here, nor members of a template's instance, which may be another's.)
    if (!named || (name.flags & (kNameIsOperator | kNameIsConversion | kNameIsConstructor | kNameIsDestructor)) || name.kind == NameKind::Dependent || name.dependent_scope || name.template_qualifiers != 0) return true;
    if (name.flags & kNameQualified) {
        if (name.scope == 0 || scope_is_templated(p, name.scope)) return true;
    }
    if (name.decl != 0) {
        *exists = NameExists::Yes;
    } else if (name.kind == NameKind::Unknown) {
        Str text = strtab_get(&p->pp->session->idents, StrId{name.name});
        if (text.len != 0 && text.data[0] != '_') *exists = NameExists::No;
    }
    return true;
}

bool skip_exists_group(Parser* p, u32 condition, bool known) {
    if (!known && p->tentative == 0) p->skipped_groups.push(condition);
    return skip_balanced(p) || fail(p, "expected '}'");
}

// ---- expressions ----------------------------------------------------------------------------

// Whether what is parsed is inside a class, a member function's body among it.
static bool in_class_scope(const Parser* p) {
    for (u32 scope = p->scope; scope != 0; scope = p->scopes.data[scope].parent) {
        if (p->scopes.data[scope].kind == ScopeKind::Class) return true;
    }
    return false;
}

// Whether a name that nothing seen declares may be a class's member all the same: of a base that is not followed here, or a type
// that a class declares further down.
static bool may_name_unseen_member(const Parser* p, const NameInfo& n) {
    if (n.name < p->name_scopes.count && p->name_scopes.data[n.name].type_member) return true;
    for (u32 scope = p->scope; scope != 0; scope = p->scopes.data[scope].parent) {
        if (p->scopes.data[scope].kind == ScopeKind::Class && (p->scopes.data[scope].reserved & kScopeUnseenBase)) return true;
    }
    return false;
}

// Whether `n`, which nothing seen declares, is a type of a base class that is not followed here ("Base<int>"'s): outside
// every template a name has to be declared before it is used, and only types are members of the name.
bool type_of_base(const Parser* p, const NameInfo& n) {
    if (n.decl != 0 || p->template_depth != 0 || (n.kind != NameKind::Unknown && n.kind != NameKind::Dependent)) return false;
    if ((n.flags & kNameHasTemplateArgs) || n.name >= p->name_scopes.count) return false;
    const NameScopes& in = p->name_scopes.data[n.name];
    return in.type_member && !in.value_member && ((n.flags & kNameQualified) || in_class_scope(p));
}

// "T(x);" at the start of a statement declares x.
static bool ends_statement(Tok before) { return before == Tok::Semi || before == Tok::LBrace || before == Tok::RBrace; }
static bool declares_in_parens(const Parser* p) {
    return p->toks.data[p->pos + 1].kind == Tok::Identifier && p->toks.data[p->pos + 2].kind == Tok::RParen &&
           p->toks.data[p->pos + 3].kind == Tok::Semi;
}

// Whether a member named `n` of a class not looked into here is a type: outside every template, where no class seen has another member of
// that name.
static bool only_types_named(const Parser* p, const NameInfo& n) {
    if (p->template_depth != 0 || (n.flags & (kNameHasTemplateArgs | kNameIsDestructor)) || n.name >= p->name_scopes.count) return false;
    const NameScopes& in = p->name_scopes.data[n.name];
    return in.type_member && !in.value_member;
}

bool paren_holds_type(Parser* p) {
    Mark mark = look_begin(p);
    bump(p);
    bool ok = parse_type_id(p, DeclCtx::TypeId) && at(p, Tok::RParen);
    look_end(p, mark);
    return ok;
}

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

bool is_assignment_operator(Tok kind) { return kind == Tok::Equal || compound_operator(kind) != Tok::Eof; }

// Whether the expression `node` is an operator between operands, not in parentheses.
static bool operator_unparenthesized(const Parser* p, u32 node) {
    NodeKind kind = p->nodes.data[node].kind;
    return kind == NodeKind::Binary || kind == NodeKind::Assign || kind == NodeKind::Conditional;
}

bool is_fold_operator(Tok kind) { return binary_precedence(kind) != 0 || is_assignment_operator(kind) || kind == Tok::Comma; }

// A node with an operator and two operands.
u32 node_binary(Parser* p, NodeKind kind, u32 op_tok, u32 left, u32 right) {
    u32 id = node_new(p, kind, op_tok);
    if (id == 0) return 0;
    p->nodes.data[id].op = static_cast<u16>(p->toks.data[op_tok].kind);
    node_add(p, id, left);
    node_add(p, id, right);
    return id;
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
        // ("(S ())()" is a call of what "(S ())" makes, and "(T())++" a postfix increment: an operand
        // that no expression begins with is none, and the parentheses held an expression.)
        if (ok && tk(p) == Tok::LParen && peek(p).kind == Tok::RParen) ok = false;
        if (ok && (tk(p) == Tok::PlusPlus || tk(p) == Tok::MinusMinus)) {
            Tok after = p->pos + 1 < p->toks.count ? p->toks.data[p->pos + 1].kind : Tok::None;
            if (after == Tok::Semi || after == Tok::RParen || after == Tok::Comma) ok = false;
        }
    }
    look_end(p, mark);
    return ok;
}

// "(" type-id ")" with the "(" taken: leaves the Type.
bool parse_type_in_parens(Parser* p, DeclCtx ctx) {
    u32 first = p->pos;
    u32 saved = nest_begin(p);
    bool ok = parse_type_id(p, ctx);
    nest_end(p, saved);
    p->node = ok ? node_type(p, first) : 0;
    return ok && expect(p, Tok::RParen, "expected ')'");
}

// After a type in an expression: T(args) or T{args}. `type` is the Type's node.
// "x = T;", "return T;", "&T)" and ": m(T)" of a template's type parameter: nothing but a value can be written there.
static bool template_type_as_value(const Parser* p, u32 first) {
    const Tok before = p->toks.data[first - 1].kind;
    const bool ends = at(p, Tok::Semi) || at(p, Tok::RParen) || at(p, Tok::Comma);
    if (at(p, Tok::Semi) && (before == Tok::Equal || kw_of(p->toks.data[first - 1]) == Kw::return_)) return true;
    const Tok further = p->toks.data[first - 2].kind;
    if (before == Tok::Amp && ends && (further == Tok::LParen || further == Tok::Equal || further == Tok::Comma)) return true;
    const Tok third = first > 3 ? p->toks.data[first - 3].kind : Tok::Semi;
    return before == Tok::LParen && at(p, Tok::RParen) && further == Tok::Identifier && (third == Tok::Colon || third == Tok::Comma) &&
           (p->toks.data[p->pos + 1].kind == Tok::LBrace || p->toks.data[p->pos + 1].kind == Tok::Comma);
}

bool parse_functional_cast_tail(Parser* p, u32 type) {
    if (at(p, Tok::LParen)) {
        u32 made = node_wrap(p, NodeKind::Construct, p->pos, type);
        bump(p);
        u32 saved = nest_begin(p);
        bool ok = parse_expression_list(p, Tok::RParen);
        nest_end(p, saved);
        node_add(p, made, p->node);
        p->node = made;
        return ok;
    }
    if (at(p, Tok::LBrace)) {
        u32 made = node_wrap(p, NodeKind::Construct, p->pos, type);
        bool ok = parse_braced_init_list(p);
        node_add(p, made, p->node);
        p->node = made;
        return ok;
    }
    // A type where a value should be. Something that only types can explain; let it pass. (Not "return int;" or
    // "x = float;", which nothing can.)
    const u32 first = type != 0 ? p->nodes.data[type].tok : 0;
    if (p->tentative == 0 && first > 1 && first < p->pos && is_builtin_type_keyword(kw_of(p->toks.data[p->pos - 1]))) {
        const Tok before = p->toks.data[first - 1].kind;
        // ("x = int;", "auto a = int int[3];")
        bool no_value = (at(p, Tok::Semi) || at(p, Tok::LSquare)) && (before == Tok::Equal || kw_of(p->toks.data[first - 1]) == Kw::return_);
        // ("f<int, &int>(0)", "__alignof(&int)": nothing is done to a type by an operator before it.)
        // ("if (void)")
        if (before == Tok::LParen && at(p, Tok::RParen)) {
            const Kw head = kw_of(p->toks.data[first - 2]);
            no_value = no_value || head == Kw::if_ || head == Kw::while_ || head == Kw::switch_ || head == Kw::decltype_;  // ("decltype(int)")
        }
        if (before == Tok::Amp || before == Tok::Star || before == Tok::Exclaim || before == Tok::Minus) {
            const Tok further = p->toks.data[first - 2].kind;
            no_value = (further == Tok::LParen || further == Tok::Comma || further == Tok::Equal || further == Tok::Less) &&
                       (at(p, Tok::RParen) || at(p, Tok::Comma) || at(p, Tok::Semi) || at(p, Tok::Greater));
        }
        if (no_value) fail(p, "a type cannot be used as an expression");  // (and read on)
    }
    p->node = type;
    return true;
}

bool parse_paren_type_or_expression(Parser* p) {
    if (!expect(p, Tok::LParen, "expected '('")) return false;
    u32 saved = nest_begin(p);
    bool ok;
    if (peek_type_id(p, DeclCtx::TypeId, Tok::RParen)) {
        u32 first = p->pos;
        ok = parse_type_id(p, DeclCtx::TypeId);
        p->node = ok ? node_type(p, first) : 0;
    } else {
        ok = parse_expression(p);
    }
    nest_end(p, saved);
    return ok && expect(p, Tok::RParen, "expected ')'");
}

bool parse_new(Parser* p) {
    if (kw_of(peek(p)) == Kw::auto_) p->odd_forms.push(p->pos);
    u32 made = node_new(p, NodeKind::New, p->pos);
    bump(p);  // new
    u32 saved = nest_begin(p);
    bool ok = true;
    bool typed = false;
    bool left_out = false;  // the array's first bound, "new int[]{...}", "new int[][2]{...}": the initializer gives it
    if (at(p, Tok::LParen)) {
        if (paren_holds_type(p)) {
            bump(p);
            u32 first = p->pos;
            ok = parse_type_id(p, DeclCtx::TypeOnly);
            if (ok) node_add(p, made, node_type(p, first));
            ok = ok && expect(p, Tok::RParen, "expected ')'");
            typed = true;
        } else {
            // Placement arguments.
            u32 placement = node_new(p, NodeKind::NewPlacement, p->pos);
            bump(p);
            if (at(p, Tok::RParen) && p->tentative == 0) fail(p, "expected a type or placement arguments in the parentheses after 'new'");  // (and read on)
            ok = parse_expression_list(p, Tok::RParen);
            if (ok) {
                node_add(p, placement, p->node);
                node_add(p, made, placement);
            }
            if (ok && at(p, Tok::LParen) && paren_holds_type(p)) {
                bump(p);
                u32 first = p->pos;
                ok = parse_type_id(p, DeclCtx::TypeOnly);
                if (ok) node_add(p, made, node_type(p, first));
                ok = ok && expect(p, Tok::RParen, "expected ')'");
                typed = true;
            }
        }
    }
    if (ok && !typed) {
        u32 first = p->pos;
        DeclSpec ds = {};
        const u32 saved_key = p->elaborated_only;
        p->elaborated_only = elaborated_only_here(p);  // ("new struct A{1}": the braces are A's initializer)
        ok = parse_decl_specifiers(p, &ds, DeclCtx::TypeOnly);
        p->elaborated_only = saved_key;
        if (ok && !ds.has_type) ok = fail(p, "expected a type after new");
        if (ok && ds.is_constexpr && p->tentative == 0) fail(p, "a type name cannot be 'constexpr'");  // (and read on)
        Declarator d = {};
        if (ok) ok = parse_declarator(p, &d, kDeclaratorAbstract | kDeclaratorNew);
        give(p, &ds.orphans);
        if (ok) {
            node_add(p, made, node_type(p, first));
            node_add(p, made, d.first_bound);
            left_out = d.bound_seen && d.first_bound == 0;
        }
    }
    if (ok && left_out && p->tentative == 0 && !at(p, Tok::LParen) && !at(p, Tok::LBrace))
        fail(p, "an array made by 'new' needs a size or an initializer");  // (and read on)
    // ("new (int[])".)
    if (ok && typed && p->tentative == 0 && !at(p, Tok::LParen) && !at(p, Tok::LBrace) && p->pos >= 3 && p->toks.data[p->pos - 1].kind == Tok::RParen && p->toks.data[p->pos - 2].kind == Tok::RSquare && p->toks.data[p->pos - 3].kind == Tok::LSquare)
        fail(p, "an array made by 'new' needs a size or an initializer");  // (and read on)
    // ("new int[][]{ ... }": only the first bound may be left to the initializer.)
    if (ok && !typed && p->tentative == 0 && p->pos >= 3 && p->toks.data[p->pos - 1].kind == Tok::RSquare && p->toks.data[p->pos - 2].kind == Tok::LSquare && p->toks.data[p->pos - 3].kind == Tok::RSquare) {
        fail(p, "only the first bound of an array made by 'new' may be left out");  // (and read on)
    }
    if (ok) {
        if (at(p, Tok::LParen)) {
            u32 init = node_new(p, NodeKind::ParenInit, p->pos);
            // "new char[]()": an array of no written bound, which empty parentheses give none.
            if (!typed && p->tentative == 0 && p->pos >= 2 && p->toks.data[p->pos - 1].kind == Tok::RSquare && p->toks.data[p->pos - 2].kind == Tok::LSquare && peek(p).kind == Tok::RParen) {
                fail(p, "cannot determine allocated array size from initializer");
            }
            bump(p);
            ok = parse_expression_list(p, Tok::RParen);
            if (ok) {
                node_add(p, init, p->node);
                node_add(p, made, init);
            }
        } else if (at(p, Tok::LBrace)) {
            ok = parse_braced_init_list(p);
            if (ok) node_add(p, made, p->node);
        }
    }
    nest_end(p, saved);
    p->node = made;
    return ok;
}

// A built-in with a keyword and its operands in parentheses, each a type or an expression.
bool parse_builtin_operands(Parser* p, NodeKind kind, const char* shape) {
    u32 made = node_new(p, kind, p->pos);
    bump(p);
    if (!expect(p, Tok::LParen, "expected '('")) return false;
    u32 saved = nest_begin(p);
    bool ok = true;
    for (u32 i = 0; ok && shape[i] != 0; ++i) {
        if (i != 0) ok = expect(p, Tok::Comma, "expected ','");
        if (!ok) break;
        if (shape[i] == 't') {
            u32 first = p->pos;
            ok = parse_type_id(p, DeclCtx::TypeOnly);
            if (ok) node_add(p, made, node_type(p, first));
        } else {
            ok = parse_assignment_expression(p);
            if (ok) node_add(p, made, p->node);
        }
    }
    nest_end(p, saved);
    p->node = made;
    return ok && expect(p, Tok::RParen, "expected ')'");
}

static bool is_digit_of(char c, u32 base) {
    if (base == 16) return (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F');
    return c >= '0' && c < '0' + static_cast<i32>(base);
}

// Whether the integer written in the first `end` characters of `text` is more than 64 bits hold.
static bool too_large_for_64_bits(Str text, u64 end) {
    if (end <= 16) return false;  // (whatever its base; most numbers end here)
    u64 i = 0;
    u64 radix = 10;
    if (end > 1 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X')) radix = 16, i = 2;
    else if (end > 1 && text.data[0] == '0' && (text.data[1] == 'b' || text.data[1] == 'B')) radix = 2, i = 2;
    else if (end > 1 && text.data[0] == '0') radix = 8, i = 1;
    u64 value = 0;
    for (; i < end; ++i) {
        const char c = text.data[i];
        if (c == '\'') continue;
        const u64 digit = c <= '9' ? static_cast<u64>(c - '0') : static_cast<u64>((c | 0x20) - 'a' + 10);
        if (value > (~0ull - digit) / radix) return true;
        value = value * radix + digit;
    }
    return false;
}

// 1 where a decimal floating literal is too large for its type, 2 where it is too small to be anything but zero, else 0.
static u32 floating_out_of_range(Str text) {
    if (text.len > 1 && text.data[0] == '0' && (text.data[1] | 0x20) == 'x') return 0;
    u64 lead = 0;    // its first 19 digits that matter
    u32 held = 0;
    i32 power = 0;   // of ten, of the first of them
    i32 before = 0;  // digits before the point, from the first that matters
    i32 zeros = 0;   // between the point and the first that matters
    bool point = false, floating = false;
    u64 i = 0;
    for (; i < text.len && ((text.data[i] >= '0' && text.data[i] <= '9') || text.data[i] == '.' || text.data[i] == '\''); ++i) {
        const char c = text.data[i];
        if (c == '\'') continue;
        if (c == '.') {
            point = floating = true;
            continue;
        }
        if (held == 0 && c == '0') {
            zeros += point ? 1 : 0;
            continue;
        }
        before += point ? 0 : 1;
        if (held < 19) {
            lead = lead * 10 + static_cast<u64>(c - '0');
            ++held;
        }
    }
    if (i < text.len && (text.data[i] | 0x20) == 'e') {
        floating = true;
        ++i;
        const bool down = i < text.len && text.data[i] == '-';
        i += i < text.len && (text.data[i] == '-' || text.data[i] == '+') ? 1u : 0u;
        for (; i < text.len && ((text.data[i] >= '0' && text.data[i] <= '9') || text.data[i] == '\''); ++i) {
            if (text.data[i] != '\'' && power < 100000) power = power * 10 + (text.data[i] - '0');
        }
        if (down) power = -power;
    }
    if (!floating || held == 0) return 0;
    const bool single = i < text.len && (text.data[i] | 0x20) == 'f' && i + 1 == text.len;
    if (i < text.len && !single && !((text.data[i] | 0x20) == 'l' && i + 1 == text.len) && text.data[i] != '_') return 0;  // (f16 and its like have their own)
    for (; held < 19; ++held) lead *= 10;
    power += before != 0 ? before - 1 : -zeros - 1;
    // (The first value that rounds to infinity, and half the least one above zero.)
    const i32 most = single ? 38 : 308, least = single ? -46 : -324;
    const u64 above = single ? 3402823567797336616ull : 1797693134862315808ull, below = single ? 7006492321624085355ull : 2470328229206232721ull;
    if (power > most || (power == most && lead >= above)) return 1;
    return power < least || (power == least && lead <= below) ? 2u : 0u;
}

// What is wrong with a number as it is spelled, "08" or "1abc"; null if nothing is. A suffix is one of C++'s, of its
// library's literals, of MSVC's or GNU's, or a program's own, which starts with "_".
static const char* wrong_number(Str text) {
    u64 i = 0;
    u32 base = 10;
    if (text.len > 1 && text.data[0] == '0' && (text.data[1] == 'x' || text.data[1] == 'X')) base = 16, i = 2;
    else if (text.len > 1 && text.data[0] == '0' && (text.data[1] == 'b' || text.data[1] == 'B')) base = 2, i = 2;
    // ("123'ms" and "1.'0": a digit separator stands between two digits.)
    for (u64 k = 1; k < text.len; ++k) {
        if (text.data[k] != '\'') continue;
        const u32 digits = base == 16 ? 16 : 10;
        if (!is_digit_of(text.data[k - 1], digits) || k + 1 >= text.len || !is_digit_of(text.data[k + 1], digits)) return "a digit separator is not between two digits";
    }
    bool floating = false;
    bool eight = false;  // a digit that an octal number does not have
    for (; i < text.len && (is_digit_of(text.data[i], base == 2 ? 10 : base) || text.data[i] == '\'' || text.data[i] == '.'); ++i) {
        floating = floating || text.data[i] == '.';
        eight = eight || text.data[i] == '8' || text.data[i] == '9';
        if (base == 2 && text.data[i] >= '2' && text.data[i] <= '9') return "invalid digit in a binary number";
    }
    if (base != 10) {
        bool digit = false;
        for (u64 k = 2; k < i; ++k) digit = digit || is_digit_of(text.data[k], base);
        if (!digit) return "a number has no digits after its prefix";
    }
    const char exponent = base == 16 ? 'p' : 'e';
    if (base != 2 && i < text.len && (text.data[i] | 0x20) == exponent) {
        u64 at = i + 1;
        if (at < text.len && (text.data[at] == '+' || text.data[at] == '-')) ++at;
        if (at >= text.len || !is_digit_of(text.data[at], 10)) return "an exponent has no digits";
        floating = true;
        for (i = at; i < text.len && (is_digit_of(text.data[i], 10) || text.data[i] == '\''); ++i) {}
    }
    if (base == 16) {
        // ("0x1.0" has no exponent, "0x.p0" no digit.)
        bool point = false;
        bool exponent_written = false;
        u64 digits = 0;
        for (u64 k = 2; k < i && !exponent_written; ++k) {
            exponent_written = (text.data[k] | 0x20) == 'p';
            point = point || text.data[k] == '.';
            digits += is_digit_of(text.data[k], 16) ? 1 : 0;
        }
        if (digits == 0) return "a hexadecimal number needs a digit";
        if (point && !exponent_written) return "a hexadecimal floating number needs an exponent";
    }
    u32 points = 0;
    for (u64 k = 0; k < i; ++k) points += text.data[k] == '.' ? 1 : 0;
    if (points > 1) return "a number has two decimal points";
    if (base == 10 && !floating && eight && text.data[0] == '0') return "a number that starts with 0 is octal, which has no digit 8 or 9";
    if (i < text.len && text.data[i] == '_') return nullptr;  // (a raw literal operator takes any number)
    // ("wb": a "_BitInt" as wide as its number.)
    bool bit_precise = false;
    for (u64 k = i; k < text.len; ++k) bit_precise = bit_precise || (text.data[k] | 0x20) == 'w';
    if (!floating && !bit_precise && too_large_for_64_bits(text, i)) return "an integer literal is too large for any integer type";
    if (i >= text.len) return nullptr;
    char low[8] = {};
    const u64 length = text.len - i;
    if (length >= sizeof(low)) return "invalid suffix on a number";
    for (u64 k = 0; k < length; ++k) low[k] = static_cast<char>(text.data[i + k] | 0x20);
    static const char* const kSuffixes[] = {"",   "u",    "l",    "ll",  "ul",  "lu",  "ull", "llu", "z",  "uz",  "zu", "i8", "i16",  "i32",  "i64", "ui8", "ui16", "ui32",
                                            "ui64", "f",  "f16",  "f32",  "f64", "f128", "bf16", "h",  "min", "s",  "ms", "us",  "ns",   "y",    "d",   "wb",  "uwb",  "wbu",
                                            "q",    "w"};
    const auto known = [&](Str one) {
        for (const char* suffix : kSuffixes)
            if (str_eq(one, {suffix, __builtin_strlen(suffix)})) return true;
        return false;
    };
    // ("1f": the suffixes of floating types want a point or an exponent.)
    const bool of_floating = low[0] == 'f' || (low[0] == 'b' && low[1] == 'f');  // ("if" of an integer is std::complex_literals')
    if (of_floating && !floating) return "invalid suffix on a number";
    // (A floating number has no unsigned or size suffix, and one "l" alone: "0.1z". The library's "8.5us" is one.)
    if (floating && ((low[0] == 'u' && (length == 1 || low[1] == 'l' || low[1] == 'z')) || low[0] == 'z' || (length == 2 && ((low[0] == 'l' && (low[1] == 'l' || low[1] == 'u')))) || (length == 3 && low[0] == 'l'))) return "invalid suffix on a number";
    if (known({low, length})) return nullptr;
    // (GNU's imaginary numbers: an "i" or "j" before or after the rest, "1.0fi", "2ill".)
    if ((low[0] == 'i' || low[0] == 'j') && known({low + 1, length - 1})) return nullptr;
    if ((low[length - 1] == 'i' || low[length - 1] == 'j') && known({low, length - 1})) return nullptr;
    return "invalid suffix on a number";
}

// The value of a digit of any radix, 99 for no digit.
static u32 literal_digit(char c) {
    if (c >= '0' && c <= '9') return static_cast<u32>(c - '0');
    if (c >= 'a' && c <= 'f') return static_cast<u32>(c - 'a' + 10);
    if (c >= 'A' && c <= 'F') return static_cast<u32>(c - 'A' + 10);
    return 99;
}

// What is wrong inside the quotes of a character or string literal of `bits` to the unit, or nullptr. `*units` counts what it holds,
// and `*wide` is set if one of them takes more than a unit of a narrow literal.
static const char* quoted_error(const char* text, u64 length, u32 bits, u64* units, bool* wide, bool* astral, bool cpp, u32* odd) {
    const u64 limit = bits >= 32 ? 0xffffffffull : (1ull << bits) - 1;
    u64 n = 0;
    u64 i = 0;
    while (i < length) {
        const u8 c = static_cast<u8>(text[i]);
        ++n;
        if (c != '\\' || i + 1 >= length) {
            ++i;
            if (c >= 0xc0 && i < length && (static_cast<u8>(text[i]) & 0xc0) == 0x80) {
                *wide = true;
                *astral = *astral || c >= 0xf0;
                while (i < length && (static_cast<u8>(text[i]) & 0xc0) == 0x80) ++i;
            }
            continue;
        }
        const char e = text[i + 1];
        i += 2;
        if (e == 'N') {
            if (i >= length || text[i] != '{') return "'\\N' is followed by a character's name in braces";
            u64 brace = i;
            u64 close = i + 1;
            for (; close < length && text[close] != '}'; ++close) {
                const char in = text[close];
                const bool of_names = (in >= 'A' && in <= 'Z') || (in >= '0' && in <= '9') || in == ' ' || in == '-' || in == '(' || in == ')';
                if (!of_names) return "no character has this name";
            }
            if (close >= length || close == i + 1) return "an escape written with braces is empty, or has no '}'";
            u32 point = 0;
            // (A name that is not known here is refused where its value is wanted.)
            if (read_braced_escape(e, text, length, &brace, &point)) {
                if (point > 0x7f) *wide = true;
                if (point > 0xffff) *astral = true;
            }
            i = close + 1;
            continue;
        }
        u32 radix = e == 'x' || e == 'u' || e == 'U' ? 16 : 8;
        const bool braced = i < length && text[i] == '{' && (e == 'x' || e == 'u' || e == 'o');
        u64 digits = e == 'u' ? 4 : e == 'U' ? 8 : e == 'x' ? length : 3;
        if (braced) {
            ++i;
            digits = length;
            if (e == 'o') radix = 8;
        } else if (e >= '0' && e <= '7') {
            --i;
        } else if (e != 'x' && e != 'u' && e != 'U') {
            // (Clang takes "\(", "\{", "\[" and "\%" too, and says so only under -pedantic.)
            if (strchr("'\"?\\abfnrtveE({[%N\r\n", e) == nullptr) *odd |= kOddEscape;
            continue;
        }
        u64 value = 0;
        u64 read = 0;
        for (; i < length && read < digits && literal_digit(text[i]) < radix; ++i, ++read) {
            if (value <= 0xffffffffull) value = value * radix + literal_digit(text[i]);
        }
        if (braced) {
            if (i >= length || text[i] != '}') return "an escape written with braces has no '}', or something that is no digit";
            ++i;
            if (read == 0) return "an escape written with braces is empty";
        }
        const bool universal = e == 'u' || e == 'U';
        if (universal) {
            if (!braced && read != digits) return "a universal character name is cut short";
            if (value > 0x10ffff || (value >= 0xd800 && value <= 0xdfff)) return "a universal character name names no character";
            // (C writes these as themselves, but for "$", "@" and "`".)
            if (!cpp && value < 0xa0 && value != 0x24 && value != 0x40 && value != 0x60) return "a universal character name cannot name this character";
            if (value > 0x7f) *wide = true;
            if (value > 0xffff) *astral = true;
        } else {
            if (read == 0) return "'\\x' has no digits after it";
            if (value > limit) return "an escape is too large for the character type";
        }
    }
    *units = n;
    return nullptr;
}

// What is wrong with a character or string literal of `kind`, or nullptr. Its suffix is not looked at.
static const char* literal_error(Str text, Tok kind, bool cpp, u32* odd) {
    u64 first = 0;
    while (first < text.len && text.data[first] != '"' && text.data[first] != '\'') ++first;
    if (first >= text.len) return nullptr;
    const char quote = text.data[first];
    if (first != 0 && text.data[first - 1] == 'R') return nullptr;
    u64 end = text.len;
    while (end > first + 1 && text.data[end - 1] != quote) --end;
    if (end <= first + 1) return nullptr;
    const bool character = quote == '\'';
    const u32 bits = kind == Tok::WideCharConstant || kind == Tok::WideStringLiteral || kind == Tok::Utf16CharConstant || kind == Tok::Utf16StringLiteral ? 16
                     : kind == Tok::Utf32CharConstant || kind == Tok::Utf32StringLiteral                                                          ? 32
                                                                                                                                                  : 8;
    u64 units = 0;
    bool wide = false;
    bool astral = false;  // a character past the first 65536, which takes two units of 16 bits
    const char* wrong = quoted_error(text.data + first + 1, end - first - 2, bits, &units, &wide, &astral, cpp, odd);
    if (wrong != nullptr || !character) return wrong;
    // (Four characters are a code such as 'RIFF', which clang warns of only when asked.)
    if (kind == Tok::CharConstant && units > 1 && units != 4) *odd |= kOddMultiCharacter;
    if (units > 1 && kind != Tok::CharConstant) return "a character literal with a prefix holds one character";
    if (wide && units == 1 && bits == 8 && cpp) return "the character does not fit in a narrow character literal";
    if (astral && units == 1 && bits == 16 && cpp) return "the character takes two units and does not fit in one character literal";
    return nullptr;
}

// The kind of the string literal at the current token with those it is joined to: 'u"a" "b"' is all UTF-16.
static Tok joined_kind(const Parser* p) {
    for (u32 t = p->pos; t < p->toks.count && is_string_literal(p->toks.data[t].kind); ++t) {
        if (p->toks.data[t].kind != Tok::StringLiteral) return p->toks.data[t].kind;
    }
    return Tok::StringLiteral;
}

// Whether `text` is all well-formed UTF-8: no byte out of place, nothing written longer than it needs, no surrogate.
static bool is_utf8(Str text) {
    for (u64 i = 0; i < text.len;) {
        const u8 c = static_cast<u8>(text.data[i]);
        if (c < 0x80) {
            ++i;
            continue;
        }
        const u64 length = c >= 0xC2 && c <= 0xDF ? 2 : c >= 0xE0 && c <= 0xEF ? 3 : c >= 0xF0 && c <= 0xF4 ? 4 : 0;
        if (length == 0 || i + length > text.len) return false;
        const u8 second = static_cast<u8>(text.data[i + 1]);
        const u8 least = c == 0xE0 ? 0xA0 : c == 0xF0 ? 0x90 : 0x80;
        const u8 most = c == 0xED ? 0x9F : c == 0xF4 ? 0x8F : 0xBF;
        if (second < least || second > most) return false;
        for (u64 k = 2; k < length; ++k) {
            if ((static_cast<u8>(text.data[i + k]) & 0xC0) != 0x80) return false;
        }
        i += length;
    }
    return true;
}

// Reports a literal at the current token, of `kind`, that clang cannot read.
static bool check_literal(Parser* p, Tok kind) {
    if (p->tentative != 0) return true;
    const PpToken& t = cur(p);
    const Str text = pp_spelling(p->pp, &p->arena, t);
    u32 odd = 0;
    const char* wrong = literal_error(text, kind, !p->lang_c, &odd);  // (numbers: wrong_number)
    if (odd & 3) p->odd_literals.push(p->pos * 4 + (odd & 3));
    // (Clang refuses a literal with a prefix whose bytes are no characters, and only warns of one without. Read on.)
    if (wrong == nullptr && kind != Tok::StringLiteral && kind != Tok::CharConstant && !is_utf8(text)) fail(p, "a literal with a prefix holds bytes that are not UTF-8");
    return wrong == nullptr || fail(p, wrong);
}

bool parse_primary(Parser* p) {
    const PpToken& t = cur(p);
    switch (t.kind) {
        case Tok::Number:
            p->node = node_new(p, NodeKind::Number, p->pos);
            if (p->tentative == 0) {
                const Str spelled = pp_spelling(p->pp, &p->arena, t);
                const char* wrong = wrong_number(spelled);
                if (wrong != nullptr) fail(p, wrong);  // (and read on)
                const u32 out = floating_out_of_range(spelled);
                if (out != 0 && p->ranged_literal_count < 64) p->ranged_literals[p->ranged_literal_count++] = p->pos * 2 + (out - 1);
            }
            bump(p);
            return true;
        case Tok::CharConstant:
        case Tok::WideCharConstant:
        case Tok::Utf8CharConstant:
        case Tok::Utf16CharConstant:
        case Tok::Utf32CharConstant:
            if (!check_literal(p, tk(p))) return false;
            p->node = node_new(p, NodeKind::Char, p->pos);
            bump(p);
            return true;
        case Tok::StringLiteral:
        case Tok::WideStringLiteral:
        case Tok::Utf8StringLiteral:
        case Tok::Utf16StringLiteral:
        case Tok::Utf32StringLiteral: {
            u32 made = node_new(p, NodeKind::String, p->pos);
            Str suffix = {};
            Tok prefixed = Tok::StringLiteral;  // the kind of the first literal with a prefix
            u32 length = 0;
            // (Read once: it looks at all the literals, and there may be tens of thousands.)
            const Tok joined = joined_kind(p);
            while (is_string_literal(tk(p)) || at_kw(p, Kw::func_name)) {
                if (is_string_literal(tk(p)) && !check_literal(p, prefixed != Tok::StringLiteral ? prefixed : joined)) return false;
                length += cur(p).length;
                if (is_string_literal(tk(p)) && tk(p) != Tok::StringLiteral) {
                    if (prefixed != Tok::StringLiteral && prefixed != tk(p) && p->tentative == 0) fail(p, "adjacent string literals have different prefixes");
                    prefixed = tk(p);
                }
                if ((cur(p).flags & kTokHasUdSuffix) && p->tentative == 0) {
                    // (Adjacent literals with user-defined suffixes must all have the same one.)
                    Str text = pp_spelling(p->pp, &p->arena, cur(p));
                    u64 quote = text.len;
                    while (quote > 0 && text.data[quote - 1] != '"') --quote;
                    Str mine = quote > 0 ? Str{text.data + quote, text.len - quote} : Str{};
                    if (mine.len != 0 && suffix.len != 0 && !str_eq(mine, suffix)) fail(p, "differing user-defined suffixes in string literal concatenation");
                    if (mine.len != 0) suffix = mine;
                }
                bump(p);
            }
            if (length > p->longest_text) p->longest_text = length;
            if (made != 0) p->nodes.data[made].extra = p->pos;
            p->node = made;
            return true;
        }
        case Tok::LParen: {
            u32 open = p->pos;
            const u32 first_node = p->nodes.count;
            bump(p);
            u32 saved = nest_begin(p);
            bool ok = true;
            u32 made = 0;
            if (at(p, Tok::LBrace)) {
                // A GNU statement expression.
                if (p->tentative == 0 && p->scopes.data[p->scope].kind == ScopeKind::Namespace) fail(p, "a statement expression cannot stand at file scope");  // (and read on)
                ok = parse_compound_statement(p);
                made = node_wrap(p, NodeKind::StmtExpr, open, p->node);
            } else if (at(p, Tok::Ellipsis)) {
                // ( ... op e )
                made = node_new(p, NodeKind::Fold, open);
                bump(p);
                if (!is_fold_operator(tk(p))) {
                    ok = fail(p, "expected an operator in a fold expression");
                } else {
                    if (made != 0) p->nodes.data[made].op = static_cast<u16>(tk(p));
                    bump(p);
                    ok = parse_cast_expression(p);
                    u32 operand = p->node;
                    if (ok && binary_precedence(tk(p)) != 0 && p->tentative == 0) ok = fail(p, "an operand of a fold expression must be in parentheses");
                    while (ok && binary_precedence(tk(p)) != 0) {
                        u32 op_tok = p->pos;
                        bump(p);
                        ok = parse_cast_expression(p);
                        operand = node_binary(p, NodeKind::Binary, op_tok, operand, p->node);
                    }
                    node_add(p, made, operand);
                }
            } else {
                ok = parse_expression(p);
                u32 inner = p->node;
                if (ok && is_fold_operator(tk(p)) && peek(p).kind == Tok::Ellipsis) {
                    // ( e op ... ) and ( e op ... op e )
                    made = node_wrap(p, NodeKind::Fold, open, inner);
                    Tok folded = tk(p);
                    if (made != 0) p->nodes.data[made].op = static_cast<u16>(folded);
                    if (inner != 0 && p->tentative == 0 && operator_unparenthesized(p, inner)) ok = fail(p, "an operand of a fold expression must be in parentheses");
                    bump(p);
                    bump(p);
                    if (ok && !at(p, Tok::RParen)) {
                        if (!is_fold_operator(tk(p))) {
                            ok = fail(p, "expected an operator in a fold expression");
                        } else if (tk(p) != folded && p->tentative == 0) {
                            ok = fail(p, "a fold expression has one operator, written twice");
                        } else {
                            bump(p);
                            ok = parse_assignment_expression(p);
                            if (ok && p->node != 0 && p->tentative == 0 && operator_unparenthesized(p, p->node)) ok = fail(p, "an operand of a fold expression must be in parentheses");
                            node_add(p, made, p->node);
                        }
                    }
                } else {
                    made = node_wrap(p, NodeKind::Paren, open, inner);
                }
            }
            if (made != 0 && p->nodes.data[made].kind == NodeKind::Fold) mark_pattern_lambdas(p, first_node);
            nest_end(p, saved);
            p->node = made;
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Tok::LSquare: return parse_lambda(p);
        case Tok::ColonColon:
            // ::new and ::delete are handled by the caller.
            break;
        case Tok::Identifier: break;
        default: return fail(p, "expected an expression");
    }

    u32 first = p->pos;
    switch (kw_of(t)) {
        case Kw::none:
        case Kw::operator_:
        case Kw::super: {
            NameInfo n = {};
            if (!parse_name(p, &n, 0)) return false;
            // ("K = Pair{a, b}" where nothing seen is named Pair, a base that is not followed here may have it: only a type is
            // followed by a brace. Not after "requires" or in a clause of several: the function's body.)
            const Tok before = first != 0 ? p->toks.data[first - 1].kind : Tok::Semi;
            // (Nor is it known what a class template's member type has, "Id<A>::type::B{1}".)
            const bool of_member_type = n.name_tok >= first + 5 && p->toks.data[n.name_tok - 1].kind == Tok::ColonColon &&
                                        p->toks.data[n.name_tok - 2].kind == Tok::Identifier &&
                                        p->toks.data[n.name_tok - 3].kind == Tok::ColonColon && !(n.flags & kNameIsDestructor) && !p->lang_c;
            const bool unseen_type = n.decl == 0 && (n.kind == NameKind::Unknown || n.kind == NameKind::Dependent) && at(p, Tok::LBrace) &&
                                     (n.name_tok == first ? in_class_scope(p) && may_name_unseen_member(p, n) : of_member_type) &&
                                     before != Tok::AmpAmp && before != Tok::PipePipe &&
                                     kw_of(p->toks.data[first != 0 ? first - 1 : 0]) != Kw::requires_;
            // ("return T;" or "x = T;" with T a typedef: C makes no value of a type by naming it. Said only there: builtins are given types.)
            if (p->lang_c && p->tentative == 0 && at(p, Tok::Semi) && (before == Tok::Equal || kw_of(p->toks.data[first != 0 ? first - 1 : 0]) == Kw::return_) &&
                (n.kind == NameKind::Type || (n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Typedef))) fail(p, "a type name cannot be used as an expression");  // (and read on)
            if (n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::TemplateTypeParam && p->tentative == 0 && first > 2 && template_type_as_value(p, first)) fail(p, "a type cannot be used as an expression");  // (and read on)
            // ("TString.ts" and "&Instr)" in C: a typedef's name is no value. The compiler's own are given types.)
            if (p->lang_c && p->tentative == 0 && n.decl != 0 && p->decls.data[n.decl].kind == DeclKind::Typedef && !(p->decls.data[n.decl].flags & kDeclHidden) &&
                (at(p, Tok::Period) || (at(p, Tok::RParen) && first > 0 && p->toks.data[first - 1].kind == Tok::Amp))) fail(p, "a type name cannot be used as an expression");  // (and read on)
            if (n.kind == NameKind::Type || unseen_type || (at(p, Tok::LParen) && type_of_base(p, n)) ||
                (n.kind == NameKind::ClassTemplate && (at(p, Tok::LParen) || at(p, Tok::LBrace)))) {
                return parse_functional_cast_tail(p, node_type(p, first));
            }
            if ((n.flags & kNameIsDestructor) && n.name_tok >= first + 3 && p->toks.data[n.name_tok - 2].kind == Tok::ColonColon && at(p, Tok::LParen)) {
                // "Base::~Base()" in a member function: "this->Base::~Base()".
                u32 self = node_new(p, NodeKind::This, first);
                u32 made = node_wrap(p, NodeKind::Member, first, self);
                if (made != 0) {
                    p->nodes.data[made].op = static_cast<u16>(Tok::Arrow);
                    p->nodes.data[made].extra = first;
                    p->nodes.data[made].tok = n.name_tok;
                    p->nodes.data[made].ref = n.decl;
                }
                p->node = made;
                return true;
            }
            // ("auto x = x + 1;": its type is not known yet.)
            if (p->auto_declaring != 0 && n.decl == p->auto_declaring && p->tentative == 0) fail(p, "a variable declared 'auto' is used in its own initializer");  // (and read on)
            u32 made = node_new(p, NodeKind::Name, n.name_tok);
            if (n.decl == 0 && n.kind == NameKind::Unknown && n.name_tok == first && p->tentative == 0 && !p->lang_c && p->toks.data[first].kind == Tok::Identifier && p->toks.data[first].reserved == 0) {
                p->unfound_names.push(UnfoundName{first, p->scope});
            }
            if (made != 0) {
                p->nodes.data[made].ref = n.decl;
                p->nodes.data[made].extra = first;
            }
            p->node = made;
            return true;
        }
        case Kw::func_name: {
            // __FUNCTION__ and its kind join with string literals around them.
            u32 made = node_new(p, NodeKind::String, p->pos);
            while (is_string_literal(tk(p)) || at_kw(p, Kw::func_name)) bump(p);
            if (made != 0) p->nodes.data[made].extra = p->pos;
            p->node = made;
            return true;
        }
        case Kw::this_:
            p->node = node_new(p, NodeKind::This, p->pos);
            bump(p);
            return true;
        case Kw::true_:
        case Kw::false_:
            p->node = node_new(p, NodeKind::Bool, p->pos);
            bump(p);
            return true;
        case Kw::nullptr_:
        case Kw::null:
            p->node = node_new(p, NodeKind::Nullptr, p->pos);
            bump(p);
            return true;
        case Kw::noop:
            // "__noop(x)": 0, its arguments neither evaluated nor kept.
            p->node = node_new(p, NodeKind::Builtin, p->pos);
            bump(p);
            if (at(p, Tok::LParen) && !skip_balanced(p)) return fail(p, "expected ')' after the arguments of __noop");
            return true;
        case Kw::typename_: {
            bump(p);
            NameInfo n = {};
            if (!parse_name(p, &n, kNameWantType)) return false;
            return parse_functional_cast_tail(p, node_type(p, first));
        }
        case Kw::auto_:
            bump(p);
            // ("auto(a, b)": what "auto" stands for is told by one value.)
            if (p->tentative == 0 && !p->lang_c && (at(p, Tok::LParen) || at(p, Tok::LBrace))) {
                Mark mark = look_begin(p);
                bump(p);
                const bool more = parse_initializer_clause(p) && at(p, Tok::Comma) && peek(p).kind != Tok::RBrace;
                look_end(p, mark);
                if (more) fail(p, "'auto' takes its type from one value");  // (and read on)
            }
            return parse_functional_cast_tail(p, node_type(p, first));
        case Kw::decltype_: {
            // (The operand is parsed, and kept for the type: "decltype(x)(v)" in a body.)
            u32 decltype_tok = p->pos;
            bump(p);
            if (!at(p, Tok::LParen)) return fail(p, "expected '(' after decltype");
            {
                Mark mark = look_begin(p);
                bool balanced = skip_balanced(p);
                look_end(p, mark);
                if (!balanced) return fail(p, "expected '(' after decltype");
            }
            bump(p);
            {
                u32 saved = nest_begin(p);
                bool ok = parse_expression(p);
                if (ok && p->tentative == 0 && p->node != 0) p->decltypes.put(decltype_tok, p->node);
                nest_end(p, saved);
                if (!ok || !expect(p, Tok::RParen, "expected ')' after decltype's operand")) return false;
            }
            if (at(p, Tok::ColonColon)) {
                bump(p);
                NameInfo n = {};
                if (!parse_name(p, &n, kNameAfterDependent | kNameAfterDecltype)) return false;
                // "decltype(x)::B{42}": a value made of the class the name names.
                // ("decltype(x)::value_type(3, 4)", of a name that only types have among the members seen.)
                if (at(p, Tok::LBrace) ||
                    (at(p, Tok::LParen) && only_types_named(p, n) && !(ends_statement(p->toks.data[decltype_tok - 1].kind) && declares_in_parens(p))))
                    return parse_functional_cast_tail(p, node_type(p, decltype_tok));
                u32 made = node_new(p, NodeKind::Name, n.name_tok);
                if (made != 0) p->nodes.data[made].extra = first;
                p->node = made;
                return true;
            }
            return parse_functional_cast_tail(p, node_type(p, first));
        }
        case Kw::typeof_: {
            // GNU's "typeof(x)(v)" in C++, as "decltype(x)(v)" is read.
            if (p->lang_c) break;
            DeclSpec ds = {};
            if (!parse_decl_specifiers(p, &ds, DeclCtx::TypeOnly)) return false;
            give(p, &ds.orphans);
            return parse_functional_cast_tail(p, node_type(p, first));
        }
        case Kw::static_cast_:
        case Kw::dynamic_cast_:
        case Kw::const_cast_:
        case Kw::reinterpret_cast_: {
            u32 made = node_new(p, NodeKind::NamedCast, p->pos);
            bump(p);
            if (!expect(p, Tok::Less, "expected '<' after a cast keyword")) return false;
            u32 saved = p->no_greater;
            p->no_greater = 1;
            u32 type_first = p->pos;
            bool ok = parse_type_id(p, DeclCtx::TypeOnly);
            p->no_greater = saved;
            // ("static_cast<auto*>(p)": told by nothing. "static_cast<auto (*)(int) -> int>(f)" tells it.)
            if (ok && !p->lang_c && p->tentative == 0) {
                u32 word = type_first;
                while (kw_of(p->toks.data[word]) == Kw::const_ || kw_of(p->toks.data[word]) == Kw::volatile_) ++word;
                bool told = kw_of(p->toks.data[word]) != Kw::auto_;
                for (u32 k = word; k < p->pos && !told; ++k) told = p->toks.data[k].kind == Tok::Arrow;
                if (!told) fail(p, "'auto' is not allowed here");  // (and read on)
            }
            if (ok) node_add(p, made, node_type(p, type_first));
            if (!ok || !close_angle(p)) return false;
            if (!expect(p, Tok::LParen, "expected '(' after a cast's type")) return false;
            saved = nest_begin(p);
            ok = parse_expression(p);
            nest_end(p, saved);
            node_add(p, made, p->node);
            p->node = made;
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::typeid_:
        case Kw::uuidof: {
            u32 made = node_new(p, NodeKind::Typeid, p->pos);
            bump(p);
            bool ok = parse_paren_type_or_expression(p);
            node_add(p, made, p->node);
            p->node = made;
            return ok;
        }
        case Kw::type_trait: {
            u32 made = node_new(p, NodeKind::TypeTrait, p->pos);
            const u32 name = cur(p).ident;
            bump(p);
            if (!expect(p, Tok::LParen, "expected '(' after a type trait")) return false;
            u32 saved = nest_begin(p);
            bool ok = true;
            // (These two ask about one expression, a comma in it an operator: "__is_lvalue_expr((void)x, x)".)
            const bool of_expression = name == p->keywords->words[kWord_is_lvalue_expr] || name == p->keywords->words[kWord_is_rvalue_expr];
            u16 operands = 0;
            bool expands = false;
            while (ok && !at(p, Tok::RParen)) {
                Mark mark = look_begin(p);
                bool is_type = parse_type_id(p, DeclCtx::TypeOnly) && (at(p, Tok::Comma) || at(p, Tok::RParen) || at(p, Tok::Ellipsis));
                look_end(p, mark);
                if (is_type) {
                    u32 type_first = p->pos;
                    ok = parse_type_id(p, DeclCtx::TypeOnly);
                    if (ok) node_add(p, made, node_type(p, type_first));
                } else {
                    // ("__is_constructible(K, 0)": these ask about types alone.)
                    if (!of_expression && tk(p) == Tok::Number && name != p->keywords->words[kWord_array_extent]) return fail(p, "expected a type");
                    ok = of_expression ? parse_expression(p) : parse_assignment_expression(p);
                    if (ok) node_add(p, made, p->node);
                }
                ++operands;
                // ("A..." may be written inside the type's tokens, or just after them.)
                if (eat(p, Tok::Ellipsis) || (p->pos > 0 && p->toks.data[p->pos - 1].kind == Tok::Ellipsis)) expands = true;
                if (!eat(p, Tok::Comma)) break;
                if (at(p, Tok::RParen)) ok = fail(p, "expected an expression after ','");  // ("__array_extent(int, )")
            }
            nest_end(p, saved);
            p->node = made;
            if (!ok || !expect(p, Tok::RParen, "expected ')'")) return false;
            if (made != 0) {
                p->nodes.data[made].op = expands ? 0xFFFF : operands;
                p->trait_nodes.push(made);
            }
            return true;
        }
        case Kw::builtin_offsetof: {
            u32 made = node_new(p, NodeKind::Builtin, p->pos);
            bump(p);
            if (!expect(p, Tok::LParen, "expected '('")) return false;
            u32 saved = nest_begin(p);
            u32 type_first = p->pos;
            bool ok = parse_type_id(p, DeclCtx::TypeOnly);
            if (ok) node_add(p, made, node_type(p, type_first));
            ok = ok && expect(p, Tok::Comma, "expected ','");
            // The member designator: name, then .name and [index] parts.
            if (ok && at_ident(p)) bump(p);
            while (ok && (at(p, Tok::Period) || at(p, Tok::LSquare))) {
                if (eat(p, Tok::Period)) {
                    if (at_ident(p)) bump(p);
                } else {
                    bump(p);
                    ok = parse_expression(p) && expect(p, Tok::RSquare, "expected ']'");
                    if (ok) node_add(p, made, p->node);
                }
            }
            nest_end(p, saved);
            p->node = made;
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::builtin_va_arg: return parse_builtin_operands(p, NodeKind::Builtin, "et");
        case Kw::builtin_bit_cast: return parse_builtin_operands(p, NodeKind::Builtin, "te");
        case Kw::builtin_types_compatible_p:
            // (C only: in C++ it is no word of the language.)
            if (!p->lang_c && p->tentative == 0 && !pp_in_system_header(p->pp, cur(p).loc)) fail(p, "'__builtin_types_compatible_p' is not available in C++");  // (and read on)
            return parse_builtin_operands(p, NodeKind::Builtin, "tt");
        case Kw::builtin_available:
            // "__builtin_available(macos 10.12, *)": platforms and their versions, which name nothing.
            p->node = node_new(p, NodeKind::Builtin, p->pos);
            bump(p);
            if (!at(p, Tok::LParen) || !skip_balanced(p)) return fail(p, "expected ')' after the platforms of __builtin_available");
            return true;
        case Kw::builtin_choose_expr: {
            u32 made = node_new(p, NodeKind::Builtin, p->pos);
            bump(p);
            if (!expect(p, Tok::LParen, "expected '('")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_expression_list(p, Tok::RParen);
            nest_end(p, saved);
            node_add(p, made, p->node);
            p->node = made;
            return ok;
        }
        case Kw::generic_: {
            // "_Generic(x, T: a, default: b)": the controlling expression (or clang's type), then for each
            // association its Type (a None node for "default") and its expression.
            u32 made = node_new(p, NodeKind::Builtin, p->pos);
            bump(p);
            if (!expect(p, Tok::LParen, "expected '('")) return false;
            u32 saved = nest_begin(p);
            // (What may be a type is one: "_Generic(T(), ...)" asks about a function.)
            Mark mark = look_begin(p);
            const bool of_type = parse_type_id(p, DeclCtx::TypeOnly) && at(p, Tok::Comma);
            look_end(p, mark);
            const u32 control_first = p->pos;
            bool ok = of_type ? parse_type_id(p, DeclCtx::TypeOnly) : parse_assignment_expression(p);
            if (ok) node_add(p, made, of_type ? node_type(p, control_first) : p->node);
            // ("_Generic(x)": there is something to choose among.)
            if (ok && p->tentative == 0 && !at(p, Tok::Comma)) fail(p, "expected ',' and an association after _Generic's controlling expression");  // (and read on)
            bool has_default = false;
            while (ok && eat(p, Tok::Comma)) {
                if (kw(p) == Kw::default_) {
                    if (has_default && p->tentative == 0) fail(p, "_Generic has one default association");  // (and read on)
                    has_default = true;
                    node_add(p, made, node_new(p, NodeKind::None, p->pos));
                    bump(p);
                } else {
                    u32 type_first = p->pos;
                    const u32 saved_key = p->elaborated_only;
                    p->elaborated_only = elaborated_only_here(p);  // ("struct S: 1": the ':' is the association's)
                    ok = parse_type_id(p, DeclCtx::TypeOnly);
                    p->elaborated_only = saved_key;
                    if (ok) node_add(p, made, node_type(p, type_first));
                }
                ok = ok && expect(p, Tok::Colon, "expected ':' after a _Generic association's type") && parse_assignment_expression(p);
                if (ok) node_add(p, made, p->node);
            }
            nest_end(p, saved);
            p->node = made;
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::requires_: return parse_requires_expression(p);
        default: break;
    }
    if (is_builtin_type_keyword(kw_of(t))) {
        // ("int x = int;": C has no "int(1)".)
        if (p->lang_c && p->tentative == 0) fail(p, "expected an expression");  // (and read on)
        bool bit_precise = false;
        for (u32 q = p->pos; q < p->toks.count && is_builtin_type_keyword(kw_of(p->toks.data[q])); ++q) bit_precise = bit_precise || kw_of(p->toks.data[q]) == Kw::bitint;
        if (bit_precise) {
            // "_BitInt(8){5}": the type, whose width is written in parentheses, then the arguments.
            if (!parse_type_id(p, DeclCtx::TypeId)) return false;
            return parse_functional_cast_tail(p, node_type(p, first));
        }
        while (is_builtin_type_keyword(kw(p))) bump(p);
        return parse_functional_cast_tail(p, node_type(p, first));
    }
    return fail(p, "expected an expression");
}

}  // namespace

// The C library functions clang knows by name, which "__builtin_<name>" calls too, by their
// types: the result, then the parameters, each a letter (v void, c char, i int, l long, L long
// long, z size_t, d double, f float, e long double), C after it for const, and * for each pointer; "." last
// for "...". (Those semantic analysis types itself, such as __builtin_memcpy, are not here.)
struct CLibraryFunction {
    const char* name;
    const char* signature;
};
static constexpr CLibraryFunction kCLibrary[] = {
    {"abort", "v"},          {"exit", "vi"},          {"_Exit", "vi"},           {"malloc", "v*z"},
    {"calloc", "v*zz"},      {"realloc", "v*v*z"},    {"free", "vv*"},           {"memset", "v*v*iz"},
    {"memchr", "v*vC*iz"},   {"strcpy", "c*c*cC*"},   {"strncpy", "c*c*cC*z"},   {"strcat", "c*c*cC*"},
    {"strncat", "c*c*cC*z"}, {"strcmp", "icC*cC*"},   {"strncmp", "icC*cC*z"},   {"strchr", "c*cC*i"},
    {"strrchr", "c*cC*i"},   {"strstr", "c*cC*cC*"},  {"strspn", "zcC*cC*"},     {"strcspn", "zcC*cC*"},
    {"strpbrk", "c*cC*cC*"}, {"printf", "icC*."},     {"sprintf", "ic*cC*."},    {"snprintf", "ic*zcC*."},
    {"puts", "icC*"},        {"putchar", "ii"},       {"abs", "ii"},             {"labs", "ll"},
    {"llabs", "LL"},         {"fabs", "dd"},          {"fabsf", "ff"},           {"sqrt", "dd"},
    {"sqrtf", "ff"},         {"fmod", "ddd"},         {"pow", "ddd"},            {"exp", "dd"},
    {"log", "dd"},           {"sin", "dd"},           {"cos", "dd"},             {"ldexp", "ddi"},
};

// The rest of <math.h> that "__builtin_<name>" calls by its own name, as clang does. A plain
// call of one of these names that nothing declares, in C, is left an "int f()", as cl.exe and
// clang with -fno-builtin have it.
static constexpr CLibraryFunction kCMath[] = {
    {"expf", "ff"},            {"expl", "ee"},            {"logf", "ff"},            {"logl", "ee"},
    {"sinf", "ff"},            {"sinl", "ee"},            {"cosf", "ff"},            {"cosl", "ee"},
    {"sqrtl", "ee"},           {"powf", "fff"},           {"powl", "eee"},           {"fmodf", "fff"},
    {"fmodl", "eee"},          {"exp2", "dd"},            {"exp2f", "ff"},           {"exp2l", "ee"},
    {"expm1", "dd"},           {"expm1f", "ff"},          {"expm1l", "ee"},          {"log2", "dd"},
    {"log2f", "ff"},           {"log2l", "ee"},           {"log10", "dd"},           {"log10f", "ff"},
    {"log10l", "ee"},          {"log1p", "dd"},           {"log1pf", "ff"},          {"log1pl", "ee"},
    {"logb", "dd"},            {"logbf", "ff"},           {"logbl", "ee"},           {"tan", "dd"},
    {"tanf", "ff"},            {"tanl", "ee"},            {"asin", "dd"},            {"asinf", "ff"},
    {"asinl", "ee"},           {"acos", "dd"},            {"acosf", "ff"},           {"acosl", "ee"},
    {"atan", "dd"},            {"atanf", "ff"},           {"atanl", "ee"},           {"sinh", "dd"},
    {"sinhf", "ff"},           {"sinhl", "ee"},           {"cosh", "dd"},            {"coshf", "ff"},
    {"coshl", "ee"},           {"tanh", "dd"},            {"tanhf", "ff"},           {"tanhl", "ee"},
    {"asinh", "dd"},           {"asinhf", "ff"},          {"asinhl", "ee"},          {"acosh", "dd"},
    {"acoshf", "ff"},          {"acoshl", "ee"},          {"atanh", "dd"},           {"atanhf", "ff"},
    {"atanhl", "ee"},          {"cbrt", "dd"},            {"cbrtf", "ff"},           {"cbrtl", "ee"},
    {"erf", "dd"},             {"erff", "ff"},            {"erfl", "ee"},            {"erfc", "dd"},
    {"erfcf", "ff"},           {"erfcl", "ee"},           {"lgamma", "dd"},          {"lgammaf", "ff"},
    {"lgammal", "ee"},         {"tgamma", "dd"},          {"tgammaf", "ff"},         {"tgammal", "ee"},
    {"atan2", "ddd"},          {"atan2f", "fff"},         {"atan2l", "eee"},         {"hypot", "ddd"},
    {"hypotf", "fff"},         {"hypotl", "eee"},         {"fdim", "ddd"},           {"fdimf", "fff"},
    {"fdiml", "eee"},          {"remainder", "ddd"},      {"remainderf", "fff"},     {"remainderl", "eee"},
    {"nextafter", "ddd"},      {"nextafterf", "fff"},     {"nextafterl", "eee"},     {"nexttoward", "dde"},
    {"nexttowardf", "ffe"},    {"nexttowardl", "eee"},    {"frexp", "ddi*"},         {"frexpf", "ffi*"},
    {"frexpl", "eei*"},        {"modf", "ddd*"},          {"modff", "fff*"},         {"modfl", "eee*"},
    {"ldexpf", "ffi"},         {"ldexpl", "eei"},         {"scalbn", "ddi"},         {"scalbnf", "ffi"},
    {"scalbnl", "eei"},        {"scalbln", "ddl"},        {"scalblnf", "ffl"},       {"scalblnl", "eel"},
    {"ilogb", "id"},           {"ilogbf", "if"},          {"ilogbl", "ie"},          {"lround", "ld"},
    {"lroundf", "lf"},         {"lroundl", "le"},         {"llround", "Ld"},         {"llroundf", "Lf"},
    {"llroundl", "Le"},        {"lrint", "ld"},           {"lrintf", "lf"},          {"lrintl", "le"},
    {"llrint", "Ld"},          {"llrintf", "Lf"},         {"llrintl", "Le"},         {"remquo", "dddi*"},
    {"remquof", "fffi*"},      {"remquol", "eeei*"},      {"vprintf", "icC*c*"},     {"vsprintf", "ic*cC*c*"},
    {"vsnprintf", "ic*zcC*c*"},
};

static constexpr auto kCLibraryLengths = name_lengths(kCLibrary);
static constexpr auto kCMathLengths = name_lengths(kCMath);

const char* c_library_signature(u32 index) {
    u32 first = sizeof(kCLibrary) / sizeof(kCLibrary[0]);
    if (index < first) return kCLibrary[index].signature;
    return index - first < sizeof(kCMath) / sizeof(kCMath[0]) ? kCMath[index - first].signature : nullptr;
}

namespace {

// A call of a name that was never declared, in C before C23, declares it "int f()" with no
// prototype, as clang does (C89 6.3.2.2; clang warns, -Wimplicit-function-declaration). It is
// declared in the translation unit's scope, so later calls find it too. And in C or C++,
// "__builtin_abort()" and the like call the C library's function: the one declared, or one
// declared here with its type (kCLibrary), which lookup does not find. The other built-ins are
// typed where they are called, "_alloca" among them.
static void implicit_c_declaration(Parser* p, u32 callee) {
    if (p->tentative != 0 || callee == 0) return;
    const Node& n = p->nodes.data[callee];
    if (n.kind != NodeKind::Name || n.ref != 0 || n.extra != n.tok) return;
    const PpToken& t = p->toks.data[n.tok];
    if (t.kind != Tok::Identifier || t.ident == 0) return;
    StringTable* idents = &p->pp->session->idents;
    Str text = strtab_get(idents, StrId{t.ident});
    u32 library = 0;  // kCLibrary's index + 1
    u32 name = t.ident;
    if (text.len > 10 && std::memcmp(text.data, "__builtin_", 10) == 0) {
        Str rest = Str{text.data + 10, text.len - 10};
        for (u32 i = 0; i < sizeof(kCLibrary) / sizeof(kCLibrary[0]) && library == 0; ++i) {
            if (str_eq(rest, Str{kCLibrary[i].name, kCLibraryLengths.of[i]})) library = i + 1;
        }
        for (u32 i = 0; i < sizeof(kCMath) / sizeof(kCMath[0]) && library == 0; ++i) {
            if (str_eq(rest, Str{kCMath[i].name, kCMathLengths.of[i]})) {
                library = static_cast<u32>(sizeof(kCLibrary) / sizeof(kCLibrary[0])) + i + 1;
            }
        }
        if (library == 0) return;
        name = strtab_intern(idents, rest).value;
        u32 declared = lookup_unqualified(p, name);
        if (declared != 0 && p->decls.data[declared].kind == DeclKind::Function) {
            p->nodes.data[callee].ref = declared;
            return;
        }
    } else if (!p->lang_c || str_eq(text, str_lit("_alloca")) || (text.len >= 2 && text.data[0] == '_' && text.data[1] == '_') || (text.len > 4 && std::memcmp(text.data, "_mm_", 4) == 0) ||
               (text.len > 12 && std::memcmp(text.data, "_Interlocked", 12) == 0)) {
        return;
    } else {
        // (One of the C library's that returns something other than int, "p = malloc(n);":
        // declared with its type, as clang does, so that a pointer or a double is not cut to
        // an int.)
        for (u32 i = 0; i < sizeof(kCLibrary) / sizeof(kCLibrary[0]) && library == 0; ++i) {
            const char* sig = kCLibrary[i].signature;
            bool not_int = sig[0] != 'i' && !(sig[0] == 'v' && sig[1] != '*');
            if (not_int && str_eq(text, Str{kCLibrary[i].name, kCLibraryLengths.of[i]})) library = i + 1;
        }
    }
    u32 parent = p->parent;
    ChildList* orphans = p->orphans;
    p->parent = p->global_decl;
    p->orphans = nullptr;
    bool hidden = library != 0 && name != t.ident;  // (a "__builtin_" one: not found by lookup)
    u32 decl = hidden ? declare_unnamed(p, DeclKind::Function, name, n.tok, 1, 0) : declare(p, DeclKind::Function, name, n.tok, 1, 0);
    p->parent = parent;
    p->orphans = orphans;
    p->decls.data[decl].reserved = static_cast<u8>(p->decls.data[decl].reserved | kDeclCLinkage);
    syntax_of(p, decl)->extra = kSyntaxImplicitC | (library << 8);
    p->nodes.data[callee].ref = decl;
}

// "::__builtin_launder(p)": a built-in function belongs to the global scope, and is the one its name alone calls.
static void drop_builtin_qualifier(Parser* p, u32 callee) {
    if (callee == 0) return;
    Node& n = p->nodes.data[callee];
    if (n.kind != NodeKind::Name || n.ref != 0 || n.tok == 0 || n.extra != n.tok - 1 || p->toks.data[n.extra].kind != Tok::ColonColon) return;
    const PpToken& t = p->toks.data[n.tok];
    if (t.kind != Tok::Identifier || t.ident == 0) return;
    const Str text = strtab_get(&p->pp->session->idents, StrId{t.ident});
    if (text.len > 10 && std::memcmp(text.data, "__builtin_", 10) == 0) n.extra = n.tok;
}

static bool parse_postfix_after(Parser* p, u32 left);

bool parse_postfix(Parser* p) {
    if (!parse_primary(p)) return false;
    return parse_postfix_after(p, p->node);
}

// "[y = 0]<typename y>(y) {}": a template parameter of the lambda may not take the name of a capture. `open`: the lambda's "["; `scope`: the parameters'.
static void report_capture_shadowed(Parser* p, u32 open, u32 scope) {
    u32 depth = 0;
    for (u32 tok = open + 1; tok < p->pos; ++tok) {
        const Tok kind = p->toks.data[tok].kind;
        if (kind == Tok::LParen || kind == Tok::LBrace || kind == Tok::LSquare) ++depth;
        if (kind == Tok::RParen || kind == Tok::RBrace || kind == Tok::RSquare) {
            if (depth == 0) break;
            --depth;
        }
        const Tok before = p->toks.data[tok - 1].kind;
        if (depth != 0 || kind != Tok::Identifier || (before != Tok::LSquare && before != Tok::Comma && before != Tok::Amp)) continue;
        if (before == Tok::Amp && tok - 2 != open && p->toks.data[tok - 2].kind != Tok::Comma) continue;  // ("[y = a & x]")
        const u32* named = p->names.find((u64{scope} << 32) | p->toks.data[tok].ident);
        if (named != nullptr && *named != 0) {
            const u32 at = p->pos;
            p->pos = p->decls.data[*named].tok;
            fail(p, "a template parameter has the name of a capture");  // (and read on)
            p->pos = at;
            return;
        }
    }
}

// The postfix operators after `left`, a primary expression or a compound literal.
static bool parse_postfix_after(Parser* p, u32 left) {
    for (;;) {
        switch (tk(p)) {
            case Tok::LSquare: {
                u32 made = node_wrap(p, NodeKind::Subscript, p->pos, left);
                bump(p);
                u32 saved = nest_begin(p);
                p->node = 0;
                // ("s[]" gives no argument to an "operator[]" before C++23, which first lets it take none.)
                if (at(p, Tok::RSquare) && !p->cxx23 && !p->lang_c && p->tentative == 0) fail(p, "expected an expression between '[' and ']'");  // (and read on)
                // (Before C++23 a comma there is the operator, "c[1, 2]": one argument.)
                bool ok = true;
                if (p->cxx23 || at(p, Tok::RSquare) || at(p, Tok::LBrace)) {
                    ok = at(p, Tok::RSquare) || parse_expression_list(p, Tok::RSquare);
                    if (ok && p->toks.data[p->pos - 1].kind != Tok::RSquare) ok = expect(p, Tok::RSquare, "expected ']'");
                } else {
                    ok = parse_expression(p) && expect(p, Tok::RSquare, "expected ']'");
                }
                nest_end(p, saved);
                if (!ok) return false;
                node_add(p, made, p->node);
                left = made;
                break;
            }
            case Tok::Ellipsis: {
                // "t...[N]" (C++26): the pack's N-th element, of a name that is a pack's: of types it is read with the name.
                // (By the token before: a look ahead that makes no nodes reads this too, "decltype(t...[0]) r;".)
                const PpToken& before = p->toks.data[p->pos - 1];
                const u32 named = before.kind == Tok::Identifier ? lookup_unqualified(p, before.ident) : 0;
                if (named == 0 || peek(p).kind != Tok::LSquare || !(p->decls.data[named].flags & kDeclPack) || p->decls.data[named].kind == DeclKind::TemplateTypeParam) {
                    p->node = left;
                    return true;
                }
                const u32 made = node_wrap(p, NodeKind::PackIndex, p->pos, left);
                bump(p);
                bump(p);
                const u32 saved = nest_begin(p);
                p->node = 0;
                const bool ok = parse_assignment_expression(p);
                nest_end(p, saved);
                if (!ok || !expect(p, Tok::RSquare, "expected ']' after the pack's index")) return false;
                node_add(p, made, p->node);
                left = made;
                break;
            }
            case Tok::LParen: {
                drop_builtin_qualifier(p, left);
                implicit_c_declaration(p, left);
                u32 made = node_wrap(p, NodeKind::Call, p->pos, left);
                bump(p);
                u32 saved = nest_begin(p);
                bool ok = parse_expression_list(p, Tok::RParen);
                nest_end(p, saved);
                if (!ok) return false;
                node_add(p, made, p->node);
                left = made;
                break;
            }
            case Tok::Period:
            case Tok::Arrow: {
                // ("T.value", "S.f()" with S a class, "V<T>.x": a type is no object.)
                if (!p->lang_c && p->tentative == 0 && left != 0 && (p->nodes.data[left].kind == NodeKind::Name || p->nodes.data[left].kind == NodeKind::Type)) {
                    const Node& n = p->nodes.data[left];
                    const u32 named = n.kind == NodeKind::Name ? n.ref : n.tok < p->tok_ref.count ? p->tok_ref.data[n.tok] : 0;
                    const DeclKind kind = named != 0 ? p->decls.data[named].kind : DeclKind::None;
                    // (Outside templates the checks of types say it.)
                    if (p->template_depth != 0 && (kind == DeclKind::TemplateTypeParam || kind == DeclKind::Class || kind == DeclKind::ClassTemplate))
                        fail(p, "a type cannot be used as an expression");  // (and read on)
                }
                u32 made = node_wrap(p, NodeKind::Member, p->pos, left);
                if (made != 0) p->nodes.data[made].op = static_cast<u16>(tk(p));
                bump(p);
                // ("p->N::A::f()" with N a namespace, or "p->::N::A::f()": a member of no class, so the names are looked up as they are
                // anywhere else.)
                bool from_namespace = at(p, Tok::ColonColon);
                if (at_ident(p) && peek(p, 1).kind == Tok::ColonColon) {
                    // A qualifier the function itself gives a name, "using Base = Redeclarable<T>; Prev->Base::Common": for semantic
                    // analysis, which looks in the object's class first.
                    // (And a template's parameter, "this->T::v" of a base T.)
                    const u32 found = lookup_unqualified(p, cur(p).ident);
                    const DeclKind kind = p->decls.data[found].kind;
                    if ((kind == DeclKind::Typedef && (p->decls.data[found].flags & kDeclLocal)) || kind == DeclKind::TemplateTypeParam)
                        p->tok_ref.data[p->pos] = found;
                    from_namespace = kind == DeclKind::Namespace || kind == DeclKind::NamespaceAlias;
                }
                NameInfo n = {};
                u32 saved_object = p->member_object;
                p->member_object = made;
                bool named = parse_name(p, &n, from_namespace ? u32{0} : u32{kNameMember});
                p->member_object = saved_object;
                // (What is found there must be a class's: "p->N::f" with f the namespace's own is an error. The member itself is what
                // semantic analysis finds in the class.)
                if (from_namespace && n.decl != 0 && p->scopes.data[p->decls.data[n.decl].scope].kind == ScopeKind::Namespace) return fail(p, "not a class member");
                if (from_namespace) n.decl = 0;
                if (!named) return false;
                // ("p->~Q;": a destructor is named only to be called, [class.dtor].)
                u32 after = p->pos;  // ("(p->~Q)();" too)
                while ((n.flags & kNameIsDestructor) && p->toks.data[after].kind == Tok::RParen) ++after;
                if ((n.flags & kNameIsDestructor) && p->toks.data[after].kind != Tok::LParen && !p->lang_c && p->tentative == 0) fail(p, "a destructor is named only to be called");  // (and read on)
                if (made != 0) {
                    p->nodes.data[made].extra = p->nodes.data[made].tok;
                    p->nodes.data[made].tok = n.name_tok;
                    p->nodes.data[made].ref = n.decl;
                }
                left = made;
                break;
            }
            case Tok::PlusPlus:
            case Tok::MinusMinus: {
                u32 made = node_wrap(p, NodeKind::Postfix, p->pos, left);
                if (made != 0) p->nodes.data[made].op = static_cast<u16>(tk(p));
                bump(p);
                left = made;
                break;
            }
            default:
                p->node = left;
                return true;
        }
    }
}

// An operator or keyword in front of a cast-expression.
// "&5", "*true", and "&N" or "*N" of a template's parameter declared with a keyword's type, "int N": such a value is at no
// place and points at nothing, in a template that is never made too.
static void report_operand_without_place(Parser* p, u32 made, u32 operand) {
    const Tok op = static_cast<Tok>(p->nodes.data[made].op);
    if (p->lang_c || p->nodes.data[made].kind != NodeKind::Unary || (op != Tok::Amp && op != Tok::Star)) return;
    const Node& n = p->nodes.data[operand];
    bool none = false;
    if (n.kind == NodeKind::Bool) {
        none = true;
    } else if (n.kind == NodeKind::Number && n.tok < p->toks.count) {
        const Str written = pp_spelling(p->pp, &p->arena, p->toks.data[n.tok]);
        none = written.len != 0;
        for (u32 i = 0; i < written.len && none; ++i) none = (written.data[i] >= '0' && written.data[i] <= '9') || written.data[i] == '.';
    } else if (n.kind == NodeKind::Name && n.ref != 0 && n.ref < p->decls.count && p->decls.data[n.ref].kind == DeclKind::TemplateValueParam) {
        const u32 named = p->decls.data[n.ref].tok;
        if (named > 0 && named < p->toks.count) {
            const Kw type = kw_of(p->toks.data[named - 1]);
            none = type == Kw::int_ || type == Kw::bool_ || type == Kw::unsigned_ || type == Kw::long_ || type == Kw::char_ || type == Kw::short_;
        }
    }
    if (!none) return;
    const u32 saved = p->pos;
    p->pos = p->nodes.data[made].tok;
    fail(p, op == Tok::Amp ? "cannot take the address of a value that is at no place" : "indirection requires a pointer operand");
    p->pos = saved;
}

bool parse_prefixed(Parser* p, NodeKind kind) {
    u32 made = node_new(p, kind, p->pos);
    if (made != 0) p->nodes.data[made].op = static_cast<u16>(tk(p));
    bump(p);
    bool ok = parse_cast_expression(p);
    if (ok && p->tentative == 0 && made != 0 && p->node != 0) report_operand_without_place(p, made, p->node);
    node_add(p, made, p->node);
    p->node = made;
    return ok;
}

// sizeof and alignof, after the keyword: a type in parentheses or an expression.
bool parse_size_operand(Parser* p, u32 made) {
    bool ok = true;
    bool compound_literal = false;
    if (at(p, Tok::LParen) && paren_holds_type(p)) {
        // ("sizeof (struct s){ 1, 2 }": GNU's, the size of a compound literal, an expression.)
        Mark mark = look_begin(p);
        bump(p);
        bool typed = parse_type_in_parens(p, DeclCtx::TypeId);
        compound_literal = typed && at(p, Tok::LBrace);
        look_end(p, mark);
    }
    if (at(p, Tok::LParen) && !compound_literal && paren_holds_type(p)) {
        bump(p);
        ok = parse_type_in_parens(p, DeclCtx::TypeId);
    } else if (p->tentative == 0 && is_builtin_type_keyword(kw_of(cur(p)))) {
        // "sizeof int": reported, and read as the type, as clang does.
        fail(p, made != 0 && p->nodes.data[made].kind == NodeKind::Alignof ? "expected parentheses around type name in alignof expression"
                                                                          : "expected parentheses around type name in sizeof expression");
        u32 first = p->pos;
        ok = parse_type_id(p, DeclCtx::TypeId);
        p->node = ok ? node_type(p, first) : 0;
    } else {
        // ("sizeof(C, C)": a type in the parentheses is all that may stand there.)
        if (p->tentative == 0 && at(p, Tok::LParen) && p->pos + 2 < p->toks.count && p->toks.data[p->pos + 2].kind == Tok::Comma) {
            const PpToken& first = p->toks.data[p->pos + 1];
            const u32 found = first.kind == Tok::Identifier ? lookup_unqualified(p, first.ident) : 0;
            const DeclKind kind = found != 0 ? p->decls.data[found].kind : DeclKind::Var;
            if (is_builtin_type_keyword(kw_of(first)) || (found != 0 && (kind == DeclKind::Class || kind == DeclKind::Typedef || kind == DeclKind::TemplateTypeParam))) {
                bump(p);
                bump(p);
                fail(p, "expected ')'");
                p->pos -= 2;
            }
        }
        ok = parse_cast_expression(p);
    }
    node_add(p, made, p->node);
    p->node = made;
    return ok;
}

bool parse_cast_expression(Parser* p) {
    const PpToken& t = cur(p);
    switch (t.kind) {
        case Tok::PlusPlus: case Tok::MinusMinus: case Tok::Star: case Tok::Amp: case Tok::Plus: case Tok::Minus:
        case Tok::Exclaim: case Tok::Tilde:
            return parse_prefixed(p, NodeKind::Unary);
        case Tok::AmpAmp:
            // The address of a label, a GNU extension.
            return parse_prefixed(p, NodeKind::Unary);
        case Tok::LParen:
            if (paren_is_cast(p)) {
                u32 made = node_new(p, NodeKind::CStyleCast, p->pos);
                bump(p);
                if (!parse_type_in_parens(p, DeclCtx::TypeId)) return false;
                node_add(p, made, p->node);
                // A compound literal, or the operand.
                bool ok = false;
                if (at(p, Tok::LBrace)) {
                    if (made != 0) p->nodes.data[made].kind = NodeKind::CompoundLiteral;
                    ok = parse_braced_init_list(p);
                    node_add(p, made, p->node);
                    // (A compound literal is a postfix expression: "(int[]){0, 1, 2}[i]".)
                    return ok && parse_postfix_after(p, made);
                }
                // (An operand that is no expression, "(void)throw;", is left out: what p->node
                // holds then is not its node.)
                ok = parse_cast_expression(p);
                if (ok) node_add(p, made, p->node);
                p->node = made;
                return ok;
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
        case Kw::sizeof_: {
            u32 made = node_new(p, NodeKind::Sizeof, p->pos);
            bump(p);
            if (at(p, Tok::Ellipsis)) {
                if (made != 0) p->nodes.data[made].kind = NodeKind::SizeofPack;
                bump(p);
                if (!expect(p, Tok::LParen, "expected '(' after sizeof...")) return false;
                if (at_ident(p)) {
                    // The pack, for semantic analysis.
                    p->tok_ref.data[p->pos] = lookup_unqualified(p, cur(p).ident);
                    bump(p);
                }
                p->node = made;
                return expect(p, Tok::RParen, "expected ')'");
            }
            return parse_size_operand(p, made);
        }
        case Kw::alignof_: {
            u32 made = node_new(p, NodeKind::Alignof, p->pos);
            bump(p);
            return parse_size_operand(p, made);
        }
        case Kw::noexcept_: {
            u32 made = node_new(p, NodeKind::Noexcept, p->pos);
            bump(p);
            if (!expect(p, Tok::LParen, "expected '(' after noexcept")) return false;
            u32 saved = nest_begin(p);
            bool ok = parse_expression(p);
            nest_end(p, saved);
            node_add(p, made, p->node);
            p->node = made;
            return ok && expect(p, Tok::RParen, "expected ')'");
        }
        case Kw::new_: return parse_new(p);
        case Kw::delete_: {
            u32 made = node_new(p, NodeKind::Delete, p->pos);
            bump(p);
            if (at(p, Tok::LSquare) && peek(p).kind == Tok::RSquare) {
                if (made != 0) p->nodes.data[made].op = 1;
                bump(p);
                bump(p);
            }
            bool ok = parse_cast_expression(p);
            node_add(p, made, p->node);
            p->node = made;
            return ok;
        }
        case Kw::co_await_: return parse_prefixed(p, NodeKind::CoAwait);
        case Kw::extension:
        case Kw::real:
        case Kw::imag: return parse_prefixed(p, NodeKind::Extension);
        default: return parse_postfix(p);
    }
}

bool parse_binary(Parser* p, int min_precedence) {
    if (!parse_cast_expression(p)) return false;
    u32 left = p->node;
    for (;;) {
        Tok op = tk(p);
        int precedence = binary_precedence(op);
        if (precedence == 0 || precedence < min_precedence || (p->no_greater != 0 && (op == Tok::Greater || (op == Tok::GreaterGreater && !p->before_cxx11))) ||
            peek(p).kind == Tok::Ellipsis) {  // the last: a fold expression's operator
            p->node = left;
            return true;
        }
        u32 op_tok = p->pos;
        bump(p);
        if (!parse_binary(p, precedence + 1)) return false;
        left = node_binary(p, NodeKind::Binary, op_tok, left, p->node);
    }
}

bool parse_lambda(Parser* p) {
    u32 made = node_new(p, NodeKind::Lambda, p->pos);
    u32 outer_scope = p->scope;
    u32 saved_greater = nest_begin(p);
    scope_push(p, ScopeKind::Function, 0);
    bump(p);  // [
    bool ok = true;
    u32 named[32] = {};  // the init-captures' variables, named after the last capture
    u32 named_count = 0;
    u32 captures = 0;  // the captures written, a default too
    while (ok && !at(p, Tok::RSquare)) {
        ++captures;
        if (at(p, Tok::Amp) || at(p, Tok::Equal)) {
            // A default, or a capture by reference.
            const bool by_value = at(p, Tok::Equal);
            bump(p);
            if (at(p, Tok::Comma) || at(p, Tok::RSquare)) {
                if (captures != 1) ok = fail(p, "a lambda's capture default comes before its other captures");
                if (ok && eat(p, Tok::Comma) && at(p, Tok::RSquare)) ok = fail(p, "expected a lambda capture");
                continue;
            }
            if (by_value) ok = fail(p, "expected a lambda capture");
            if (!ok) break;
        }
        if (at(p, Tok::Star)) bump(p);  // *this
        bool pack = eat(p, Tok::Ellipsis);  // ("[...xs = args]": an init-capture pack)
        if (at_kw(p, Kw::this_)) {
            bump(p);
        } else if (at_ident(p)) {
            u32 name = cur(p).ident;
            u32 name_tok = p->pos;
            bump(p);
            eat(p, Tok::Ellipsis);
            // (A variable captured by name: what lookup finds, for its place in the closure.)
            if (!at(p, Tok::Equal) && !at(p, Tok::LBrace) && !at(p, Tok::LParen)) {
                const u32 found = lookup_unqualified(p, name);
                p->tok_ref.data[name_tok] = found;
                // ("[T]" of a type, or a namespace.)
                const NameKind kind = found != 0 ? classify(p, found) : NameKind::Unknown;
                const DeclKind of = found != 0 ? p->decls.data[found].kind : DeclKind::Var;
                if (p->tentative == 0 && (kind == NameKind::Type || kind == NameKind::ClassTemplate || kind == NameKind::Namespace || of == DeclKind::Field || of == DeclKind::Enumerator)) fail(p, "a lambda captures a variable");  // (and read on)
                // (A variable to capture is a local one, all of which are declared by now: a name that nothing
                // visible declares is wrong, whatever else in the file has that name. Not "__func__" and its like.)
                const Str text = found == 0 && p->tentative == 0 ? strtab_get(&p->pp->session->idents, StrId{name}) : Str{};
                if (text.len != 0 && !(text.len > 1 && text.data[0] == '_' && text.data[1] == '_')) p->lost_captures.push(name_tok);
            }
            if (at(p, Tok::Equal) || at(p, Tok::LBrace) || at(p, Tok::LParen)) {
                // An init-capture declares a variable, which its own initializer does not see:
                // "[x = x + 1]" reads the x around the lambda. It is named once that is read.
                u32 var = declare_unnamed(p, DeclKind::Var, name, name_tok, p->scope, pack ? kDeclPack : 0);
                u32 saved_parent = p->parent;
                ChildList* saved_orphans = p->orphans;
                if (var != 0) {
                    p->parent = var;
                    p->orphans = nullptr;
                }
                // ("[x()]" and "[x{}]" give nothing to deduce the capture's type from.)
                if (p->tentative == 0 && (at(p, Tok::LParen) || at(p, Tok::LBrace)) && peek(p).kind == (at(p, Tok::LParen) ? Tok::RParen : Tok::RBrace)) {
                    fail(p, "a lambda's init-capture needs a value");  // (and read on)
                }
                // ("[x({1, 2})]": nor does a list in parentheses.)
                if (p->tentative == 0 && at(p, Tok::LParen) && peek(p).kind == Tok::LBrace) fail(p, "a lambda's init-capture needs a value");
                // ("[...x = 0]": a pack is made of what names one.)
                if (pack && p->tentative == 0 && at(p, Tok::Equal) && peek(p).kind == Tok::Number &&
                    (p->toks.data[p->pos + 2].kind == Tok::Comma || p->toks.data[p->pos + 2].kind == Tok::RSquare))
                    fail(p, "an init-capture pack's value names no pack");  // (and read on)
                if (eat(p, Tok::Equal)) {
                    ok = parse_initializer_clause(p);
                } else if (at(p, Tok::LBrace)) {
                    ok = parse_braced_init_list(p);
                } else {
                    u32 init = node_new(p, NodeKind::ParenInit, p->pos);
                    bump(p);
                    ok = parse_expression_list(p, Tok::RParen);
                    node_add(p, init, p->node);
                    p->node = init;
                }
                if (ok && var != 0) p->decls.data[var].init = p->node;
                // ("[x(1, 2)]": the capture's type is told by one value.)
                if (ok && p->tentative == 0 && p->node != 0 && (p->nodes.data[p->node].kind == NodeKind::ParenInit || p->nodes.data[p->node].kind == NodeKind::InitList)) {
                    const u32 value = p->nodes.data[p->node].first;
                    if (value != 0 && p->nodes.data[value].next != 0 && p->nodes.data[value].kind != NodeKind::Pack && p->toks.data[p->nodes.data[p->node].tok - 1].kind != Tok::Equal) {
                        fail(p, "a lambda's init-capture takes its type from one value");  // (and read on)
                    }
                }
                // (Its name is the variable, which the closure holds whether or not the body
                // names it: "[InternalData = InQueuedWork->InternalData, Deleter = ...]" keeps
                // a reference count and runs a destructor.)
                if (var != 0 && p->tentative == 0) p->tok_ref.data[name_tok] = var;
                p->parent = saved_parent;
                p->orphans = saved_orphans;
                if (var != 0 && name != 0 && p->scope != 0) {
                    if (named_count == 32) {
                        ok = fail(p, "a lambda with this many init-captures");
                    } else {
                        named[named_count++] = var;
                    }
                }
            }
        } else {
            ok = fail(p, "expected a lambda capture");
        }
        if (!eat(p, Tok::Comma)) break;
    }
    // (Named once all are read: neither does the next one's initializer see them, "[P = *P,
    // T = (*P)->Last]" reads the P around the lambda twice, [expr.prim.lambda.capture]/6.)
    for (u32 i = 0; i < named_count; ++i) {
        u32 var = named[i];
        u32* slot = name_slot(p, p->scope, p->decls.data[var].name);
        p->decls.data[var].prev_named = *slot;
        *slot = var;
    }
    ok = ok && expect(p, Tok::RSquare, "expected ']' after the lambda's captures");

    const bool templated = ok && at(p, Tok::Less);
    if (templated) {
        TemplateHead head = {};
        ok = parse_template_parameter_list(p, &head);
        if (ok && head.empty) fail(p, "a lambda's template parameter list cannot be empty");
        // ("[x]<class x>(x) {}": a capture and a template parameter of one name.)
        if (ok && p->tentative == 0) report_capture_shadowed(p, p->nodes.data[made].tok, head.scope);
        if (ok) {
            p->scope = head.scope;
            give(p, &head.params);
            if (at_kw(p, Kw::requires_)) ok = parse_requires_clause(p);
        }
    }
    if (ok) skip_attributes(p);
    Declarator d = {};
    const bool passed_over = ok && templated && p->tentative != 0 && at(p, Tok::LParen);
    if (passed_over) {
        // (A look ahead declares no template parameter: it would take the T of "(T(&)[3])" for the name of what is declared.)
        ok = skip_balanced(p);
    } else if (ok && at(p, Tok::LParen)) {
        ok = parse_parameter_clause(p, &d, true);
        if (ok) refuse_star_bound(p, &d);
        if (ok) {
            // The parameters are found again from the Lambda node: the first, and how many.
            if (made != 0) {
                u32 count = 0;
                for (u32 one = d.params.first; one != 0; one = p->decls.data[one].next) {
                    ++count;
                    if (one == d.params.last) break;
                }
                p->nodes.data[made].ref = d.params.first;
                p->nodes.data[made].op = static_cast<u16>(min_of<u32>(count, 0xFFFF));
            }
            give(p, &d.params);
            if (p->tentative == 0) {
                p->scopes.data[d.proto_scope].reserved = kScopeOfLambda;
                if (made != 0) p->lambda_scopes.put(d.proto_scope, made);
            }
        }
    }
    // What may follow the parameters, in any order we find it.
    const bool parenthesized = passed_over || d.proto_scope != 0 || (made != 0 && p->nodes.data[made].ref != 0);
    u32 written = 0;  // bit 0 "mutable", 1 "constexpr" or "consteval", 2 "static"
    while (ok) {
        // ("[]() [[x]] mutable {}": an attribute of the lambda's type comes after its specifiers.)
        const bool bracketed = at(p, Tok::LSquare) && peek(p).kind == Tok::LSquare;
        if (skip_attributes(p)) {
            if (bracketed && p->tentative == 0 && (at_kw(p, Kw::mutable_) || at_kw(p, Kw::constexpr_) || at_kw(p, Kw::consteval_) || at_kw(p, Kw::static_) || at_kw(p, Kw::noexcept_))) fail(p, "a lambda's attributes are written after its specifiers");
            continue;
        }
        if (at_kw(p, Kw::mutable_) || at_kw(p, Kw::constexpr_) || at_kw(p, Kw::consteval_) || at_kw(p, Kw::static_)) {
            const u32 bit = at_kw(p, Kw::mutable_) ? 1u : at_kw(p, Kw::static_) ? 4u : 2u;
            if (written & bit) ok = fail(p, "a lambda has this specifier already");
            else if ((written | bit) == (written | 5u) && (written & 5u)) ok = fail(p, "a lambda cannot be both 'mutable' and 'static'");
            else if (bit == 4 && captures != 0) ok = fail(p, "a 'static' lambda cannot capture anything");
            if (!ok) break;
            written |= bit;
            bump(p);
        } else if (at_kw(p, Kw::noexcept_)) {
            // ("noexcept(noexcept(*It))": its condition, which may name the parameters, is kept
            // for the calls that judge it, as a function declarator's is.)
            u32 noexcept_tok = p->pos;
            bump(p);
            if (at(p, Tok::LParen)) {
                bump(p);
                u32 saved = nest_begin(p);
                u32 saved_scope = p->scope;
                if (d.proto_scope != 0) p->scope = d.proto_scope;
                ok = parse_constant_expression(p);
                if (ok && p->tentative == 0 && p->node != 0) p->noexcepts.put(noexcept_tok, p->node);
                p->scope = saved_scope;
                nest_end(p, saved);
                ok = ok && expect(p, Tok::RParen, "expected ')' after noexcept's condition");
            }
        } else if (at_kw(p, Kw::throw_)) {
            bump(p);
            if (at(p, Tok::LParen)) ok = skip_balanced(p);
        } else if (passed_over && at(p, Tok::Arrow)) {
            while (ok && !at(p, Tok::LBrace) && !at(p, Tok::Eof) && !at_kw(p, Kw::requires_)) {
                if (at(p, Tok::LParen) || at(p, Tok::LSquare))
                    ok = skip_balanced(p);
                else
                    bump(p);
            }
        } else if (at(p, Tok::Arrow)) {
            bump(p);
            u32 saved_scope = p->scope;
            if (d.proto_scope != 0) p->scope = d.proto_scope;
            const u32 type_first = p->pos;
            ok = parse_return_type_after_arrow(p);
            p->scope = saved_scope;
            // ("-> int[]", also of a generic lambda that is never called. Not "-> int (&)[]".)
            if (ok && p->tentative == 0 && p->pos > type_first + 2 && p->toks.data[p->pos - 1].kind == Tok::RSquare && p->toks.data[p->pos - 2].kind == Tok::LSquare &&
                p->toks.data[type_first].kind == Tok::Identifier && kw_of(p->toks.data[type_first]) != Kw::decltype_ && p->toks.data[p->pos - 3].kind != Tok::RSquare && p->toks.data[p->pos - 3].kind != Tok::RParen)
                fail(p, "a function cannot return an array");  // (and read on)
            // ("[]() -> decltype(this) {}" in no function and no class: there is no "this" to name.)
            const bool file_level = outer_scope == 0 || p->scopes.data[outer_scope].kind == ScopeKind::Namespace;
            for (u32 t = type_first; ok && file_level && p->tentative == 0 && !p->lang_c && t < p->pos; ++t) {
                if (kw_of(p->toks.data[t]) == Kw::this_) {
                    fail(p, "'this' used in a function that is not a non-static member function");  // (and read on)
                    break;
                }
            }
        } else if (at_kw(p, Kw::requires_) && parenthesized) {
            // (It may name the parameters, "[](auto& a) requires requires { a.f(); } {...}".)
            u32 saved_scope = p->scope;
            if (d.proto_scope != 0) p->scope = d.proto_scope;
            ok = parse_requires_clause(p);
            p->scope = saved_scope;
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
            } else if (p->scope != 0 && made != 0) {
                // ("[] { ... }", with no parameters: the captures' scope is the lambda's, which
                // is not marked kScopeOfLambda, as it holds what the captures declare.)
                p->lambda_scopes.put(p->scope, made);
            }
            // (A declaration in the body claims no template head still open around the lambda: one in a default argument
            // of a template's parameter, "template <class = int> void f(int = [] { static int i; return i; }());".)
            const u32 saved_first = p->head_first;
            const u32 saved_count = p->head_count;
            p->head_first += p->head_count;
            p->head_count = 0;
            ok = parse_compound_statement(p);
            p->head_first = saved_first;
            p->head_count = saved_count;
            node_add(p, made, p->node);
        }
    }
    p->scope = outer_scope;
    nest_end(p, saved_greater);
    p->node = made;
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

// The requirements are parsed for what they declare; the tree keeps one node for the whole.
bool parse_requires_expression(Parser* p) {
    u32 made = node_new(p, NodeKind::Requires, p->pos);
    bump(p);  // requires
    u32 outer_scope = p->scope;
    u32 saved_greater = nest_begin(p);
    bool ok = true;
    if (at(p, Tok::LParen)) {
        Declarator d = {};
        ok = parse_parameter_clause(p, &d, true);
        if (ok) refuse_star_bound(p, &d);
        if (ok && d.proto_scope != 0 && p->tentative == 0) p->scopes.data[d.proto_scope].reserved = kScopeOfRequires;
        if (ok && p->tentative == 0 && p->pos >= 3 && p->toks.data[p->pos - 2].kind == Tok::Ellipsis &&
            (p->toks.data[p->pos - 3].kind == Tok::Comma || p->toks.data[p->pos - 3].kind == Tok::LParen)) {
            ok = fail(p, "a requires expression's parameters cannot end in '...'");
        }
        for (u32 one = d.params.first; ok && p->tentative == 0 && one != 0; one = p->decls.data[one].next) {
            if (p->decls.data[one].init != 0) ok = fail(p, "a requires expression's parameters have no default arguments");
            if (one == d.params.last) break;
        }
        if (ok) {
            // clang's list has a requires-expression's parameters twice (once as the
            // declarations of its body, once as its parameters); so does ours.
            u32 last = d.params.last;
            // (Its parameters, first and last, for the constraint's evaluation: one of a type
            // that fails makes the expression false.)
            p->nodes.data[made].ref = d.params.first;
            p->nodes.data[made].extra = last;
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
    if (ok && at(p, Tok::RBrace) && p->tentative == 0) ok = fail(p, "a requires expression needs at least one requirement");
    while (ok && !at(p, Tok::RBrace) && !at(p, Tok::Eof)) {
        u32 requirement = node_new(p, NodeKind::Requirement, p->pos);
        u16 form = 0;
        u32 first_tok = 0;
        u32 end_tok = 0;
        u32 constraint_tok = 0;
        bool says_noexcept = false;
        bool type_requirement = at_kw(p, Kw::typename_);
        if (type_requirement) {
            // "typename T::type();" is an expression (a functional cast), not a type requirement.
            Mark mark = look_begin(p);
            bump(p);
            NameInfo probe = {};
            bool named = parse_name(p, &probe, kNameWantType);
            type_requirement = !(named && (at(p, Tok::LParen) || at(p, Tok::LBrace)));
            look_end(p, mark);
        }
        if (type_requirement) {
            form = 1;
            bump(p);
            first_tok = p->pos;
            NameInfo n = {};
            ok = parse_name(p, &n, kNameWantType);
            end_tok = p->pos;
        } else if (at(p, Tok::LBrace)) {
            form = 2;
            bump(p);
            ok = parse_expression(p) && expect(p, Tok::RBrace, "expected '}'");
            node_add(p, requirement, p->node);
            says_noexcept = ok && at_kw(p, Kw::noexcept_);
            if (says_noexcept) bump(p);
            if (ok && eat(p, Tok::Arrow)) {
                // A type constraint: a concept name with optional arguments.
                constraint_tok = p->pos;
                NameInfo n = {};
                ok = parse_name(p, &n, kNameWantType);
                end_tok = p->pos;
            }
        } else if (at_kw(p, Kw::requires_)) {
            form = 3;
            bump(p);
            ok = parse_binary(p, 4);
            node_add(p, requirement, p->node);
        } else {
            ok = parse_expression(p);
            node_add(p, requirement, p->node);
        }
        if (requirement != 0) {
            Node* made_requirement = &p->nodes.data[requirement];
            made_requirement->op = form;
            if (says_noexcept) made_requirement->reserved |= kRequirementNoexcept;
            if (form == 1) made_requirement->tok = first_tok;
            made_requirement->ref = constraint_tok;
            made_requirement->extra = end_tok;
            node_add(p, made, requirement);
        }
        ok = ok && expect(p, Tok::Semi, "expected ';' after a requirement");
    }
    ok = ok && expect(p, Tok::RBrace, "expected '}'");
    p->scope = outer_scope;
    nest_end(p, saved_greater);
    p->node = made;
    return ok;
}

// The "? b : c" after a condition that is in p->node.
bool parse_conditional_tail(Parser* p) {
    u32 made = node_wrap(p, NodeKind::Conditional, p->pos, p->node);
    bump(p);
    if (eat(p, Tok::Colon)) {
        // GNU's "a ?: b", with no middle operand: two children, the condition and b.
        bool ok = parse_assignment_expression(p);
        node_add(p, made, p->node);
        p->node = made;
        return ok;
    }
    u32 saved = nest_begin(p);
    bool ok = parse_expression(p);
    nest_end(p, saved);
    // (A middle operand that did not parse, "1 ? {} : 0", left no node of its own: not the
    // conditional added to itself.)
    if (!ok) {
        p->node = made;
        return false;
    }
    u32 middle = p->node;
    node_add(p, made, middle);
    ok = expect(p, Tok::Colon, "expected ':' in a conditional expression") && parse_assignment_expression(p);
    if (!ok && (p->node == made || p->node == middle)) {
        p->node = made;
        return false;
    }
    node_add(p, made, p->node);
    p->node = made;
    return ok;
}

}  // namespace

bool parse_unary_expression(Parser* p) {
    return parse_cast_expression(p);
}

// The clause's expression is kept in Parser::requires_clauses, by the "requires" token.
bool parse_requires_clause(Parser* p) {
    u32 requires_tok = p->pos;
    const u32 first_node = p->nodes.count;
    bump(p);  // requires
    // constraint-logical-or-expression: primaries joined by && and ||, && binding tighter.
    u32 any = 0;       // the alternatives before the last "||"
    u32 any_tok = 0;
    u32 all = 0;       // the primaries since then
    u32 all_tok = 0;
    for (;;) {
        if (!parse_primary(p)) return false;
        // A call or member access cannot follow a primary here without parentheses, but
        // template arguments were taken with the name.
        all = all != 0 ? node_binary(p, NodeKind::Binary, all_tok, all, p->node) : p->node;
        if (at(p, Tok::AmpAmp)) {
            all_tok = p->pos;
            bump(p);
            continue;
        }
        any = any != 0 ? node_binary(p, NodeKind::Binary, any_tok, any, all) : all;
        all = 0;
        if (at(p, Tok::PipePipe)) {
            any_tok = p->pos;
            bump(p);
            continue;
        }
        if (p->tentative == 0 && any != 0) {
            p->requires_clauses.put(requires_tok, any);
            bool has_lambda = false;
            for (u32 n = first_node; n < p->nodes.count && !has_lambda; ++n) has_lambda = p->nodes.data[n].kind == NodeKind::Lambda;
            if (has_lambda) p->requires_ends.put(p->pos, requires_tok);
        }
        p->node = 0;
        return true;
    }
}

bool parse_constant_expression(Parser* p) {
    if (!parse_binary(p, 4)) return false;
    if (at(p, Tok::Question)) return parse_conditional_tail(p);
    return true;
}

bool parse_assignment_expression(Parser* p) {
    if (at_kw(p, Kw::throw_)) {
        u32 made = node_new(p, NodeKind::Throw, p->pos);
        bump(p);
        switch (tk(p)) {
            case Tok::Semi: case Tok::RParen: case Tok::Comma: case Tok::RSquare: case Tok::RBrace: case Tok::Colon:
                p->node = made;
                return true;
            default: break;
        }
        bool ok = parse_assignment_expression(p);
        // (An operand that did not parse left no node of its own: not one to add.)
        if (ok) node_add(p, made, p->node);
        p->node = made;
        return ok;
    }
    if (at_kw(p, Kw::co_yield_)) {
        u32 made = node_new(p, NodeKind::CoYield, p->pos);
        bump(p);
        bool ok = parse_initializer_clause(p);
        if (ok) node_add(p, made, p->node);
        p->node = made;
        return ok;
    }
    if (!parse_binary(p, 4)) return false;
    if (at(p, Tok::Question)) return parse_conditional_tail(p);
    // (Not "ts = ...", a fold expression's operator.)
    if (is_assignment_operator(tk(p)) && peek(p).kind != Tok::Ellipsis) {
        if (p->no_greater != 0 && tk(p) == Tok::GreaterGreaterEqual) return true;
        u32 left = p->node;
        u32 op_tok = p->pos;
        bump(p);
        no_braces_in_c(p);
        bool ok = parse_initializer_clause(p);
        // (A right side that did not parse, "k = ...", left no node of its own: the left again
        // would be the same node twice in one list.)
        if (!ok) {
            p->node = left;
            return false;
        }
        p->node = node_binary(p, NodeKind::Assign, op_tok, left, p->node);
        return ok;
    }
    return true;
}

bool parse_expression(Parser* p) {
    if (!parse_assignment_expression(p)) return false;
    u32 left = p->node;
    for (;;) {
        if (!at(p, Tok::Comma) || peek(p).kind == Tok::Ellipsis) {
            p->node = left;
            return true;
        }
        u32 op_tok = p->pos;
        bump(p);
        if (!parse_assignment_expression(p)) return false;
        left = node_binary(p, NodeKind::Comma, op_tok, left, p->node);
    }
}

void no_braces_in_c(Parser* p) {
    // ("x = {};", "f({})" and "return {};": C writes braces only where a declaration is initialized.)
    if (p->lang_c && p->tentative == 0 && at(p, Tok::LBrace)) fail(p, "expected expression");  // (and read on)
}

bool parse_initializer_clause(Parser* p) {
    if (at(p, Tok::LBrace)) return parse_braced_init_list(p);
    return parse_assignment_expression(p);
}

// Whether the designators ahead, ".a.b", ".a[1]", "[2].x", are a chain of more than one followed
// by '='.
static bool designator_chain_ahead(Parser* p) {
    Mark mark = look_begin(p);
    u32 count = 0;
    bool ok = true;
    while (ok && (at(p, Tok::LSquare) || (at(p, Tok::Period) && is_ident(peek(p))))) {
        if (at(p, Tok::Period)) {
            bump(p);
            bump(p);
        } else {
            bump(p);
            ok = parse_constant_expression(p);
            // (GNU's range, "[1 ... 4]".)
            if (ok && eat(p, Tok::Ellipsis)) {
                ok = parse_constant_expression(p);
                ++count;
            }
            ok = ok && eat(p, Tok::RSquare);
        }
        ++count;
    }
    bool chain = ok && count > 1 && at(p, Tok::Equal);
    look_end(p, mark);
    return chain;
}

bool parse_braced_init_list(Parser* p) {
    u32 made = node_new(p, NodeKind::InitList, p->pos);
    if (!expect(p, Tok::LBrace, "expected '{'")) return false;
    u32 saved = nest_begin(p);
    bool ok = true;
    u32 groups = 0;  // of "__if_exists (x) {" whose condition holds: what they list is this list's
    bool elements = false;  // whether a "[n] = value" was read
    while (ok) {
        if (at(p, Tok::RBrace)) {
            if (groups == 0) break;
            bump(p);
            --groups;
            eat(p, Tok::Comma);
            continue;
        }
        if (at_kw(p, Kw::if_exists) || at_kw(p, Kw::if_not_exists)) {
            const NameExists wanted = at_kw(p, Kw::if_exists) ? NameExists::Yes : NameExists::No;
            bump(p);
            const u32 condition = p->pos;
            NameExists exists = NameExists::NotKnown;
            ok = parse_exists_condition(p, &exists);
            if (!ok) break;
            if (exists == wanted) {
                bump(p);
                ++groups;
            } else {
                ok = skip_exists_group(p, condition, exists != NameExists::NotKnown);
                eat(p, Tok::Comma);
            }
            continue;
        }
        // Designators: .name = value, .name{value}, [index] = value.
        u32 designator = 0;
        // (C++ has no chain of designators, but clang takes one as an extension, ".a.b = 1" and
        // "[2].x = 3", and GNU's range, "[1 ... 3] = 4", which are read as C reads them.)
        bool chained = !p->lang_c && (at(p, Tok::LSquare) || (at(p, Tok::Period) && is_ident(peek(p)))) && designator_chain_ahead(p);
        if (chained) p->cxx_designator_chains = true;
        if ((p->lang_c || chained) && (at(p, Tok::LSquare) || (at(p, Tok::Period) && is_ident(peek(p))))) {
            // C's designations: a chain of them, ".a.b[2] = value", and GNU's ranges,
            // "[first ... last] = value". Each designator after the first is the last child of
            // the one before it, and the value the last child of the last (see c_init.cpp).
            u32 inner = 0;
            while (ok && (at(p, Tok::LSquare) || (at(p, Tok::Period) && is_ident(peek(p))))) {
                u32 made_one = 0;
                if (at(p, Tok::Period)) {
                    bump(p);
                    made_one = node_new(p, NodeKind::Designator, p->pos);
                    bump(p);
                } else {
                    made_one = node_new(p, NodeKind::Designator, p->pos);
                    bump(p);
                    ok = parse_constant_expression(p);
                    node_add(p, made_one, p->node);
                    if (ok && at(p, Tok::Ellipsis)) {
                        bump(p);
                        ok = parse_constant_expression(p);
                        node_add(p, made_one, p->node);
                        if (made_one != 0) p->nodes.data[made_one].op = 1;
                    }
                    ok = ok && expect(p, Tok::RSquare, "expected ']'");
                }
                if (inner != 0) node_add(p, inner, made_one);
                if (designator == 0) designator = made_one;
                inner = made_one;
            }
            ok = ok && expect(p, Tok::Equal, "expected '='");
            if (!ok) break;
            ok = parse_initializer_clause(p);
            node_add(p, inner, p->node);
            if (ok) node_add(p, made, designator);
            if (!eat(p, Tok::Comma) && (groups == 0 || !at(p, Tok::RBrace))) break;
            continue;
        }
        if (at(p, Tok::Period) && is_ident(peek(p))) {
            bump(p);
            designator = node_new(p, NodeKind::Designator, p->pos);
            bump(p);
            if (at(p, Tok::Equal)) {
                bump(p);
            } else if (!p->lang_c && !at(p, Tok::LBrace) && p->tentative == 0) {
                fail(p, "expected '=' after the designator");  // (and read on)
            }
        } else if (at_ident(p) && peek(p).kind == Tok::Colon) {
            // GNU's old form "member: value", as ".member = value".
            designator = node_new(p, NodeKind::Designator, p->pos);
            bump(p);
            bump(p);
        } else if (at(p, Tok::LSquare) && !(peek(p).kind == Tok::RSquare || peek(p).kind == Tok::Amp || peek(p).kind == Tok::Equal)) {
            // "[expr] =" is a designator; "[captures]" starts a lambda. Try the designator.
            Mark mark = look_begin(p);
            bump(p);
            bool is_designator = parse_constant_expression(p) && at(p, Tok::RSquare) && peek(p).kind == Tok::Equal;
            look_end(p, mark);
            if (is_designator) {
                // (An element written after a later one is found once the indices have values.)
                if (elements) p->cxx_designator_chains = true;
                elements = true;
                designator = node_new(p, NodeKind::Designator, p->pos);
                bump(p);
                ok = parse_constant_expression(p);
                node_add(p, designator, p->node);
                ok = ok && expect(p, Tok::RSquare, "expected ']'") && expect(p, Tok::Equal, "expected '='");
                if (!ok) break;
            }
        }
        const u32 first_node = p->nodes.count;
        ok = parse_initializer_clause(p);
        u32 element = p->node;
        if (designator != 0) {
            node_add(p, designator, element);
            element = designator;
        }
        if (at(p, Tok::Ellipsis)) {
            mark_pattern_lambdas(p, first_node);
            element = node_wrap(p, NodeKind::Pack, p->pos, element);
            bump(p);
        }
        if (ok) node_add(p, made, element);
        if (!eat(p, Tok::Comma) && (groups == 0 || !at(p, Tok::RBrace))) break;
    }
    nest_end(p, saved);
    p->node = made;
    return ok && expect(p, Tok::RBrace, "expected '}'");
}

bool parse_expression_list(Parser* p, Tok closer) {
    p->node = 0;
    if (eat(p, closer)) return true;
    u32 first = 0;
    u32 last = 0;
    for (;;) {
        const u32 first_node = p->nodes.count;
        if (closer == Tok::RParen) no_braces_in_c(p);
        if (!parse_initializer_clause(p)) return false;
        u32 element = p->node;
        if (at(p, Tok::Ellipsis)) {
            mark_pattern_lambdas(p, first_node);
            element = node_wrap(p, NodeKind::Pack, p->pos, element);
            bump(p);
        }
        if (element != 0) {
            if (last != 0) {
                p->nodes.data[last].next = element;
            } else {
                first = element;
            }
            last = element;
        }
        if (!eat(p, Tok::Comma)) break;
    }
    p->node = first;
    if (closer == Tok::RParen) return expect(p, Tok::RParen, "expected ')'");
    return expect(p, closer, "expected ']'");
}

}  // namespace uc
