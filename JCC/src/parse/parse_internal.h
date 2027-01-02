// Shared between the parser's own source files. Not for other components.
#pragma once

#include "parse/parse.h"

namespace uc {

// ---- tokens ---------------------------------------------------------------------------------

inline const PpToken& cur(const Parser* p) { return p->toks.data[p->pos]; }
inline const PpToken& peek(const Parser* p, u32 n = 1) {
    u32 i = p->pos + n;
    return p->toks.data[i < p->toks.count ? i : p->toks.count - 1];
}
inline Tok tk(const Parser* p) { return cur(p).kind; }
inline bool is_string_literal(Tok kind) {
    return kind == Tok::StringLiteral || kind == Tok::WideStringLiteral || kind == Tok::Utf8StringLiteral ||
           kind == Tok::Utf16StringLiteral || kind == Tok::Utf32StringLiteral;
}
inline Kw kw_of(const PpToken& t) { return static_cast<Kw>(t.reserved); }
inline Kw kw(const Parser* p) { return kw_of(cur(p)); }
inline bool at(const Parser* p, Tok kind) { return cur(p).kind == kind; }
inline bool at_kw(const Parser* p, Kw k) { return cur(p).reserved == static_cast<u8>(k) && k != Kw::none; }
// An identifier that is not a keyword.
inline bool is_ident(const PpToken& t) { return t.kind == Tok::Identifier && t.reserved == 0; }
inline bool at_ident(const Parser* p) { return is_ident(cur(p)); }
inline bool at_word(const Parser* p, ContextWord word) { return at_ident(p) && cur(p).ident == p->keywords->words[word]; }
inline void bump(Parser* p) {
    if (p->pos + 1 < p->toks.count) ++p->pos;
}
inline bool eat(Parser* p, Tok kind) {
    if (cur(p).kind != kind) return false;
    bump(p);
    return true;
}
inline bool eat_kw(Parser* p, Kw k) {
    if (!at_kw(p, k)) return false;
    bump(p);
    return true;
}

// Records a syntax error at the current token (unless looking ahead) and returns false.
bool fail(Parser* p, const char* message);
bool is_builtin_type(Kw k);  // (one of the words a built-in type is written with)
bool expect(Parser* p, Tok kind, const char* message);

// Looking ahead: everything parsed between look_begin and look_end is undone by look_end, and
// nothing is declared in between. look_keep ends it but stays where the parse got to.
struct Mark {
    u32 pos;
    u32 splits;
    u32 closers;
    u32 scope;
    u32 scope_count;
    u32 link_count;
    u32 no_greater;
    u32 head_first;
    u32 head_count;
    u32 expansion_count;
};
UC_ASSERT_PLAIN_DATA(Mark);
Mark look_begin(Parser* p);
void look_end(Parser* p, const Mark& mark);
void look_keep(Parser* p, const Mark& mark);

// At ( [ or {: skips to just after the matching closer. False at the end of the file.
bool skip_balanced(Parser* p);
bool at_gnu_asm(const Parser* p);  // (after "asm")
bool skip_ms_asm(Parser* p);
// True at a token that can close a template argument list: > and the tokens that start with it.
bool at_greater(const Parser* p);
// Takes one '>' off the current token.
bool close_angle(Parser* p);
// [[...]], __declspec(...), __attribute__((...)), alignas(...): skips any that are here.
bool skip_attributes(Parser* p);

// ---- scopes and names -----------------------------------------------------------------------

enum class NameKind : u8 {
    Unknown,    // not declared
    Dependent,  // not known until a template is instantiated
    Value,
    Type,
    ClassTemplate,  // a class or alias template, or a template template parameter, without arguments
    FuncTemplate,
    VarTemplate,
    Concept,
    Namespace,
};

u32 scope_push(Parser* p, ScopeKind kind, u32 owner);
void scope_pop(Parser* p);
void scope_link(Parser* p, u32 from, u32 to, bool dependent = false, bool is_virtual = false);
// Whether a name in tokens [first, last) is a template parameter or a type that depends on one.
bool tokens_depend(Parser* p, u32 first, u32 last);
// The innermost scope from `scope` outward that declarations go into (not a template
// parameter scope).
u32 scope_for_declaration(const Parser* p, u32 scope);
bool scope_is_local(const Parser* p, u32 scope);
bool scope_is_templated(const Parser* p, u32 scope);
// The innermost class scope around `scope` with nothing but template parameters between; 0 if
// `scope` is not directly inside a class.
u32 scope_class(const Parser* p, u32 scope);

// Adds a declaration: to `scope`'s names (unless `name` is 0) and to the declaration being
// written. Returns 0 while looking ahead.
u32 declare(Parser* p, DeclKind kind, u32 name, u32 tok, u32 scope, u16 flags);
// The same, without entering the name.
u32 declare_unnamed(Parser* p, DeclKind kind, u32 name, u32 tok, u32 scope, u16 flags);
// Makes the declarations in `list` children of `parent`, after the ones it has.
void adopt(Parser* p, ChildList* list, u32 parent);
// Hands the declarations in `list` to wherever new declarations go now.
void give(Parser* p, ChildList* list);
// A declaration that is not written: entered in `scope` but in no parent's list.
u32 declare_hidden(Parser* p, DeclKind kind, u32 name, u32 scope, u32 target);

// Makes `decl` the declaration new ones are written inside, until parent_end. Nothing changes
// if `decl` is 0 (looking ahead).
struct ParentSave {
    u32 parent;
    ChildList* orphans;
};
inline ParentSave parent_begin(Parser* p, u32 decl) {
    ParentSave saved = {p->parent, p->orphans};
    if (decl != 0) {
        p->parent = decl;
        p->orphans = nullptr;
    }
    return saved;
}
inline void parent_end(Parser* p, const ParentSave& saved) {
    p->parent = saved.parent;
    p->orphans = saved.orphans;
}

// "using A<T>::B::B;": given the token of the last B, the tokens of the names before it (A and
// B), first to last. Returns how many there are, at most `cap`.
u32 qualifier_names(const Parser* p, u32 name_tok, u32* out, u32 cap);

// The slot of `name` in `scope` in Parser::names, added (as 0) if it is not there: every name
// declared goes through here, for lookup_local's quick no.
u32* name_slot(Parser* p, u32 scope, u32 name);
u32 lookup_local(Parser* p, u32 scope, u32 name);
// In `scope`, its bases, and the namespaces it uses or inlines; not in enclosing scopes.
u32 lookup_member(Parser* p, u32 scope, u32 name);
u32 lookup_unqualified(Parser* p, u32 name);
// What a name is looked up as: anything, a name before "::", a namespace's, or the class or enum of "struct X".
enum class NameFilter : u8 { None, BeforeScope, Namespace, Tag };
// Keeps, in Parser::rivals, what else the name at `tok`, found to be `found`, is in another namespace that is seen along
// with that one's: after "N::", N's scope in `qualifier`; else 0, from the current scope. And that a class's bases declare more
// than one member of the name.
void note_name_rivals(Parser* p, u32 name, u32 tok, u32 found, u32 qualifier, NameFilter filter);
// Keeps the name at `tok` for Parser::outside_names, where a class may have a member of that name.
void note_outside_name(Parser* p, u32 name, u32 tok, u32 cls);
NameKind classify(const Parser* p, u32 decl);
// The scope `decl` stands for before "::". 0 if there is none to look in; `*dependent` then
// says whether that is because it depends on template parameters.
u32 qualifier_scope(Parser* p, u32 decl, bool* dependent);
u32 integer_seq_scope(const Parser* p, u32 tok);
// The scope of the definition of class `decl`, or 0.
u32 class_scope_of(Parser* p, u32 decl);

// The syntax record of `decl`, for semantic analysis; made on first use.
inline DeclSyntax* syntax_of(Parser* p, u32 decl) {
    if (decl >= p->syntax.count) {
        u32 more = decl + 1 - p->syntax.count;
        DeclSyntax* added = p->syntax.push_n(more);
        std::memset(static_cast<void*>(added), 0, u64{more} * sizeof(DeclSyntax));
    }
    return &p->syntax.data[decl];
}

// ---- names ----------------------------------------------------------------------------------

enum : u32 {
    kNameWantType = 1 << 0,        // after typename, or where only a type can stand: dependent names are types
    kNameMember = 1 << 1,          // after . or ->: the first name is looked up in a class we do not know
    kNameAfterDependent = 1 << 2,  // the caller consumed "decltype(...)::" or the like
    kNameDeclarator = 1 << 3,      // a declarator-id: stop before "::*"
    kNameNoGuess = 1 << 4,         // do not take <...> after an undeclared name as template arguments
    kNameNamespace = 1 << 5,       // only a namespace is meant: "using namespace Generators;" in a class with a member Generators
    kNameTag = 1 << 6,             // the name after "class" or "enum", which may be a new one: not checked for being ambiguous
};

enum : u32 {
    kNameQualified = 1 << 0,
    kNameHasTemplateArgs = 1 << 1,   // the last component has template arguments
    kNameIsConstructor = 1 << 2,     // C::C, or C inside class C
    kNameIsDestructor = 1 << 3,
    kNameIsOperator = 1 << 4,
    kNameIsConversion = 1 << 5,
    kNameCurrentClass = 1 << 6,      // names the class being defined around it (its injected name)
};

struct NameInfo {
    NameKind kind;
    u32 flags;
    u32 decl;       // what lookup found for the last component, or 0
    u32 name;       // the last component: an identifier id or a kName constant
    u32 name_tok;
    u32 scope;      // the scope the last component was looked up in, if qualified and known
    u32 template_qualifiers;  // components before the last that have template arguments
    u32 fixed_qualifiers;     // those of them whose arguments name no template parameter
    bool dependent_scope;     // qualified by something that depends on template parameters
};
UC_ASSERT_PLAIN_DATA(NameInfo);

// A possibly qualified name: [::] (name [<args>] ::)* name [<args>], also operator names and
// destructor names. Does not move on failure while looking ahead.
bool parse_name(Parser* p, NameInfo* out, u32 mode);
// The scope of the explicit or partial specialization that the qualifier before the member name `name_tok` is written as, "C<int>::" or
// "C<T*>::", in a definition outside it; `qualifier_scope` is what the qualifier leads to, the template's own class. 0 if it is none's.
u32 written_member_scope(Parser* p, u32 name_tok, u32 qualifier_scope, const NameInfo& n);
// parse_name without moving.
bool peek_name(Parser* p, NameInfo* out, u32 mode, u32* end_pos);
bool parse_template_args(Parser* p);
// "(name) {" after __if_exists or __if_not_exists.
enum class NameExists : u8 {
    NotKnown,  // the name depends on a template's parameters, or may be one the compiler provides
    Yes,
    No,
};
// Moves over "(name)", to the "{". False, with an error, where there is no such thing.
// `dependent`: set where the name is one of a template's parameter, "T::x", which only an instance can answer.
bool parse_exists_condition(Parser* p, NameExists* exists, bool* dependent = nullptr);
// At the "{" of a group that is not read: steps over it. `condition` is the token of the "(" before.
bool skip_exists_group(Parser* p, u32 condition, bool known);

// ---- declarations ---------------------------------------------------------------------------

enum class DeclCtx : u8 {
    Namespace,
    Class,
    Block,
    Param,          // a function parameter
    ParamStrict,    // a parameter where a dependent name is not a type without typename
    TemplateParam,
    TypeId,         // sizeof(T), a cast, a template argument: no dependent name is a type without typename
    TypeOnly,       // an alias's target, a trailing return type, new T, static_cast<T>: a dependent name is a type
    Condition,
    Conversion,     // operator T
};

struct DeclSpec {
    bool has_type;
    bool is_typedef;
    bool is_friend;
    bool is_static;
    bool is_extern;
    bool is_auto;
    bool is_dependent;   // the type is not known here
    bool is_constexpr;
    bool defines_tag;    // a class or enum with a body
    bool is_alias_target;     // set by the caller: the type after "using A ="
    bool is_virtual;
    bool is_consteval;
    bool named_type;     // the type is one that a name says
    u32 type_decl;       // the declaration the type's name refers to, if it is a single name
    u32 tag_decl;        // the class or enum declared or defined in the specifiers
    u32 first_tok;
    u32 end_tok;         // the token after the specifiers
    ChildList orphans;   // declarations inside the type (parameters of function types), for what is declared
};
UC_ASSERT_PLAIN_DATA(DeclSpec);

enum : u32 {
    kDeclaratorNamed = 1 << 0,     // a name is required
    kDeclaratorAbstract = 1 << 1,  // no name is allowed
    kDeclaratorConversion = 1 << 3,      // operator T: pointer operators only
    kDeclaratorNew = 1 << 4,             // new T: pointer operators and array bounds
    kDeclaratorMaybeInit = 1 << 6,  // "(" after the name may start an initializer
    kDeclaratorStrict = 1 << 7,     // ... and in deciding, dependent names are not types
    kDeclaratorParam = 1 << 8,      // a function's parameter: "[*]" is a bound
};

struct Declarator {
    u32 name;         // 0 if abstract
    u32 name_tok;
    u32 flags;        // kName flags of the declarator-id
    u32 name_decl;    // what the declarator-id's name was found to be, if anything
    u32 qualifier_scope;  // the scope a qualified declarator-id names, or 0
    u32 template_qualifiers;
    u32 fixed_qualifiers;
    u32 redirect_scope;   // the scope pushed so the rest is looked up in qualifier_scope
    u32 outer_scope;      // what to return to
    u32 proto_scope;      // the scope holding the parameters of the function it declares
    ChildList params;     // parameters of every function part, to adopt
    bool has_name;
    bool is_function;     // the declared thing is a function
    bool of_function;     // the declared type is a function type, of a name or not
    bool plain;           // the declared type is the specifier's type as it is
    bool is_pack;
    bool has_template_args;
    bool qualifier_dependent;
    bool has_trailing_return;
    bool auto_params;     // a parameter's type is a placeholder: an abbreviated function template
    bool bound_seen;      // a "[" of an array bound was read, with a bound or not
    u32 first_bound;      // the Node of the first array bound that has one
    u32 star_bound;       // a parameter's "*" of "[*]", or 0
    u32 param_star;       // of the function's parameters' "[*]", the last one's "*", or 0: no function with a body has one
    u32 knr_open;         // in C, the "(" of an identifier list, "f(a, b)" (K&R), or 0
    u32 first_tok;        // where the declarator starts
    u32 end_tok;          // the token after it
};
UC_ASSERT_PLAIN_DATA(Declarator);

bool parse_decl_specifiers(Parser* p, DeclSpec* ds, DeclCtx ctx);
bool parse_declarator(Parser* p, Declarator* d, u32 flags);
// Leaves the scope a qualified declarator-id entered.
void declarator_leave(Parser* p, Declarator* d);
bool parse_type_id(Parser* p, DeclCtx ctx);
u32 elaborated_only_here(const Parser* p);  // Parser::elaborated_only for a type that starts here
bool parse_return_type_after_arrow(Parser* p);  // one, where "struct S {" is S and the function's body
bool parse_unary_expression(Parser* p);  // (an operand as "sizeof" takes: "typeof x")
// "(" type-id ")" starts here, with only a known type inside.
bool paren_holds_type(Parser* p);
// Whether a name nothing seen declares is a type of a base class that is not followed here.
bool type_of_base(const Parser* p, const NameInfo& n);
// True if a type-id starts here and ends before `closer`; does not move.
bool peek_type_id(Parser* p, DeclCtx ctx, Tok closer);

// One declaration at namespace, class or block scope. `ctx` is Namespace, Class or Block.
bool parse_declaration(Parser* p, DeclCtx ctx);
// True if a declaration, not an expression, starts here (in a block).
bool starts_declaration(Parser* p);
// "T x = init", "T x{init}" as an if/while/for condition; the caller has checked.
bool parse_condition_declaration(Parser* p);
bool parse_parameter_clause(Parser* p, Declarator* d, bool type_only);
// Reports "[*]" in the parameters `d` holds, of a function with a body, a lambda or a requires-expression.
void refuse_star_bound(Parser* p, const Declarator* d);
bool parse_template_parameter_list(Parser* p, TemplateHead* head);
bool parse_requires_clause(Parser* p);
bool run_deferred(Parser* p, u32 from);

// ---- expressions and statements -------------------------------------------------------------

// A new node; 0 while looking ahead, when nothing is built.
u32 node_new(Parser* p, NodeKind kind, u32 tok);
// Makes `child`, and the nodes chained after it by `next`, the last children of `parent`.
// Nothing happens if either is 0.
void node_add(Parser* p, u32 parent, u32 child);
// A new node with one child.
u32 node_wrap(Parser* p, NodeKind kind, u32 tok, u32 child);

// The "..." at `at` expands what is written from `first` to `end` (Parser::expansions).
inline void note_expansion(Parser* p, u32 first, u32 end, u32 at, bool fold) {
    if (!p->lang_c) p->expansions.push(PackNote{first, end, at, fold});
}
// See Parser::conditions.
inline void note_condition(Parser* p, u32 tok, u32 node) {
    const NodeKind kind = node != 0 ? p->nodes.data[node].kind : NodeKind::Bool;
    if (kind != NodeKind::Bool && kind != NodeKind::Noexcept && kind != NodeKind::Requires && p->tentative == 0)
        p->conditions.push(ConditionNote{tok, node});
}
// A Type node for the tokens [first, p->pos).
inline u32 node_type(Parser* p, u32 first) {
    u32 id = node_new(p, NodeKind::Type, first);
    if (id != 0) p->nodes.data[id].extra = p->pos;
    return id;
}
// A DeclStmt for the declarations made since there were `first` of them.
inline u32 node_decls(Parser* p, u32 tok, u64 first) {
    u32 id = node_new(p, NodeKind::DeclStmt, tok);
    if (id != 0) {
        p->nodes.data[id].ref = static_cast<u32>(first);
        p->nodes.data[id].extra = static_cast<u32>(p->decls.count);
        p->nodes.data[id].last = p->parent;
    }
    return id;
}

// Each of these leaves what it parsed in p->node. parse_expression_list leaves the first of
// the clauses, chained by `next`.
bool parse_expression(Parser* p);             // with the comma operator
bool parse_assignment_expression(Parser* p);  // without it
bool parse_constant_expression(Parser* p);    // a conditional-expression
bool parse_initializer_clause(Parser* p);     // an assignment-expression or a braced list
void no_braces_in_c(Parser* p);              // fails where a C file writes a braced list that initializes no declaration
bool parse_braced_init_list(Parser* p);
bool parse_expression_list(Parser* p, Tok closer);  // comma-separated initializer clauses, then `closer`
bool parse_compound_statement(Parser* p);
bool parse_statement(Parser* p);
// A function's body: an optional constructor initializer list, a block or a function-try-block.
bool parse_function_body(Parser* p);
// Declaration specifiers and declarators, up to what ends them: `end` is kEndSemi (the ";"
// is taken), kEndFor (also stops before the ":" of a range-for and sets *range) or
// kEndCondition (stops after the declarators).
enum : u32 { kEndSemi, kEndFor, kEndCondition };
bool parse_simple_declaration(Parser* p, DeclCtx ctx, u32 end, bool* range);

// Saves and clears the "a top-level > ends the expression" state on entering brackets.
inline u32 nest_begin(Parser* p) {
    u32 saved = p->no_greater;
    p->no_greater = 0;
    return saved;
}
inline void nest_end(Parser* p, u32 saved) { p->no_greater = saved; }

}  // namespace uc
