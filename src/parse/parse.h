// The parser: a translation unit's tokens to its declarations.
//
// This is the first part of the parser. It recognises the whole language (declarations,
// statements, expressions, templates) and builds the tree of declarations with their scopes,
// which is what telling a type from a value, and so parsing C++ at all, needs. It does not
// build statement or expression nodes yet and does not compute types; those come with
// semantic analysis. See docs/frontend.md.
//
// Where the grammar depends on something only types can answer (is `a.f < b > (c)` a call of
// a member template?), the parser decides from what it does know and counts the decision in
// ParseStats, so the places that need the real answer later are known.
#pragma once

#include "base/array.h"
#include "base/hash_map.h"
#include "parse/keywords.h"
#include "pp/pp.h"

namespace uc {

// ---- the words ------------------------------------------------------------------------------

#define UC_CONTEXT_WORD_ENUM(name, spelling) kWord_##name,
enum ContextWord : u32 {
    UC_CONTEXT_WORDS(UC_CONTEXT_WORD_ENUM)
    kWordCount,
};
#undef UC_CONTEXT_WORD_ENUM

// Which identifiers are keywords, for one session's identifier table.
struct KeywordTable {
    u8* kw_of;   // by identifier id below `limit`: the Kw, or 0
    u8* tok_of;  // by identifier id below `limit`: the operator an alternative token stands for, or 0
    u32 limit;
    u32 words[kWordCount];  // the identifier ids of UC_CONTEXT_WORDS
};
UC_ASSERT_PLAIN_DATA(KeywordTable);

// Interns the keywords in the session's identifier table and fills `table` (in `arena`).
void keyword_table_init(KeywordTable* table, PpSession* session, Arena* arena);

// ---- declarations ---------------------------------------------------------------------------

enum class DeclKind : u8 {
    None,
    Namespace,
    NamespaceAlias,
    UsingDirective,
    UsingDecl,
    UsingEnum,
    Typedef,  // typedef and alias-declaration
    Class,    // struct, class, union
    Enum,
    Enumerator,
    Var,
    Field,
    Function,
    Param,
    TemplateTypeParam,
    TemplateValueParam,
    TemplateTemplateParam,
    ClassTemplate,
    FunctionTemplate,
    VarTemplate,
    AliasTemplate,
    Concept,
    Binding,        // one name of a structured binding
    Decomposition,  // the structured binding as a whole
};

enum : u16 {
    kDeclDefinition = 1 << 0,     // a class or enum with its body, a function with its body
    kDeclTemplated = 1 << 1,      // the class, function, variable or alias a template declares
    kDeclHidden = 1 << 2,         // made by the parser, not written: an injected class name, a built-in
    kDeclInline = 1 << 3,         // an inline namespace
    kDeclDependent = 1 << 4,      // a typedef of a type that depends on template parameters
    kDeclFriend = 1 << 5,
    kDeclSpecialization = 1 << 6, // an explicit or partial specialization
    kDeclScoped = 1 << 7,         // enum class
    kDeclUnion = 1 << 8,
    kDeclLambda = 1 << 9,         // a function that is a lambda's call operator
    kDeclTypename = 1 << 10,      // a using-declaration with typename
    kDeclPack = 1 << 11,
    kDeclLocal = 1 << 12,         // declared in a function body or prototype
    kDeclTypedefName = 1 << 13,   // an unnamed class or enum named by its typedef: `target` is the name
    kDeclInheriting = 1 << 14,    // a using-declaration that inherits constructors
    kDeclGuided = 1 << 15,        // a class template a deduction guide was declared for
};

// Names that are not identifiers.
inline constexpr u32 kNameSpecial = 0xFFFF0000u;
inline constexpr u32 kNameConstructor = kNameSpecial + 1;
inline constexpr u32 kNameDestructor = kNameSpecial + 2;
inline constexpr u32 kNameConversion = kNameSpecial + 3;
inline constexpr u32 kNameLiteralOperator = kNameSpecial + 4;
inline constexpr u32 kNameOperatorNew = kNameSpecial + 5;
inline constexpr u32 kNameOperatorDelete = kNameSpecial + 6;
inline constexpr u32 kNameOperatorNewArray = kNameSpecial + 7;
inline constexpr u32 kNameOperatorDeleteArray = kNameSpecial + 8;
inline constexpr u32 kNameOperatorCall = kNameSpecial + 9;
inline constexpr u32 kNameOperatorSubscript = kNameSpecial + 10;
inline constexpr u32 kNameOperatorCoAwait = kNameSpecial + 11;
inline constexpr u32 kNameDeductionGuide = kNameSpecial + 12;
inline constexpr u32 kNameAnonNamespace = kNameSpecial + 13;
inline constexpr u32 kNameOperatorTok = kNameSpecial + 0x100;  // + the operator's Tok

struct Decl {
    DeclKind kind;
    u8 reserved;
    u16 flags;
    u32 name;         // an identifier id, a kName constant, or 0 for no name
    u32 tok;          // the token that names it, or its first token if it has no name
    u32 scope;        // the scope it is a member of
    u32 own_scope;    // the scope it opens: a namespace's, class's, enum's, function's, template's
    u32 prev_named;   // the declaration of the same name in the same scope before this one
    // Typedef: the class, enum or template parameter the type names, if it names one.
    // UsingDecl, NamespaceAlias: what it refers to. A template: what it declares.
    // A specialization: the template.
    u32 target;
    u32 parent;       // the declaration it is written inside, 0 at the top
    u32 next;         // the next one written inside the same parent
    u32 first_child;
    u32 last_child;
};
UC_ASSERT_PLAIN_DATA(Decl);

// Redirect: what follows a qualified declarator-id ("void A::f() ..."); its parent is the
// scope the qualifier names.
enum class ScopeKind : u8 { None, Namespace, Class, Enum, TemplateParams, Function, Block, Redirect };

enum : u8 {
    kScopeDependentBase = 1 << 0,  // a class with a base that depends on template parameters
    kScopeTemplated = 1 << 1,      // inside a template: names may be dependent
    kScopeComplete = 1 << 2,
};

// Scope::reserved of a lambda's parameter scope.
inline constexpr u16 kScopeOfLambda = 2;
inline constexpr u16 kScopeOfRequires = 3;  // the parameters of a requires-expression

struct Scope {
    ScopeKind kind;
    u8 flags;
    u16 reserved;
    u32 parent;
    u32 owner;       // the declaration that opened it
    u32 first_link;  // bases, using-directives, inline namespaces: in Parser::links
    u32 lexical;     // for the scope of a member defined outside its class: where it is written
    u32 stamp;       // lookup's visited mark
};
UC_ASSERT_PLAIN_DATA(Scope);

struct ScopeLink {
    u32 scope;
    u32 next;
};
UC_ASSERT_PLAIN_DATA(ScopeLink);

struct ParseDiag {
    u32 tok;
    const char* message;
};
UC_ASSERT_PLAIN_DATA(ParseDiag);

struct ParseStats {
    u64 tokens;
    u64 declarations;
    u64 scopes;
    u64 lookups;
    u64 tentative_parses;
    u64 deferred_bodies;
    // Decisions made without the knowledge that would settle them:
    u64 guessed_member_templates;  // a.f<...>( taken as a call of a member template
    u64 guessed_templates;         // an undeclared name followed by <...>( taken as a template
    u64 guessed_types;             // an undeclared name taken as a type because of what follows it
};
UC_ASSERT_PLAIN_DATA(ParseStats);

// A body, default member initializer or the like inside a class: parsed when the class is
// complete, as the language requires.
struct DeferredParse {
    u32 tok;     // where it starts
    u32 scope;   // the scope to parse it in
    u32 parent;  // the declaration its declarations are written inside
    u32 kind;
};
UC_ASSERT_PLAIN_DATA(DeferredParse);

struct ChildList {
    u32 first;
    u32 last;
};
UC_ASSERT_PLAIN_DATA(ChildList);

// One "template < ... >" in front of a declaration.
struct TemplateHead {
    ChildList params;
    u32 scope;
    u32 empty;  // template <>
};
UC_ASSERT_PLAIN_DATA(TemplateHead);

struct Parser {
    Pp* pp;
    const KeywordTable* keywords;

    Arena arena;  // everything below
    Arena tok_arena;
    Array<PpToken> toks;  // the translation unit without pragmas; `reserved` holds the Kw
    Arena decl_arena;
    Array<Decl> decls;    // [0] unused
    Arena scope_arena;
    Array<Scope> scopes;  // [0] unused; [1] is the global namespace
    Array<ScopeLink> links;
    HashMap<u64, u32> names;        // (scope << 32 | name) to the latest Decl
    HashMap<u32, u32> template_names;  // identifiers declared as a template anywhere
    Array<DeferredParse> deferred;
    Array<TemplateHead> heads;      // template heads of the declarations being parsed
    u32 head_first;                 // the ones not yet claimed by a declaration:
    u32 head_count;                 //   heads[head_first .. head_first + head_count)
    Array<u32> split_log;           // tokens split by a closing '>' during a tentative parse
    Array<ParseDiag> diags;
    Array<u32> guesses;             // the first tokens a guess was made at, for looking into them

    u32 pos;            // the current token
    u32 scope;          // the current scope
    u32 parent;         // the declaration new ones are written inside
    ChildList* orphans; // if set, new declarations are collected here instead (a declarator's parameters)
    ChildList* late_tags;  // if set, where "class X" in a type declares X (inside a base clause)
    u32 tentative;      // > 0: looking ahead; nothing is declared and errors only fail the attempt
    u32 class_depth;    // classes being defined around the current token
    u32 template_depth; // template parameter lists around the current token
    u32 no_greater;     // > 0: a top-level '>' ends the expression (inside template arguments)
    u32 stamp;
    u32 error_count;
    u32 global_decl;    // the translation unit
    u32 explicit_instantiation;  // > 0: inside "template declaration" without <...>
    bool lookup_dependent;  // the last failed lookup passed a dependent base
    ParseStats stats;
};
UC_ASSERT_PLAIN_DATA(Parser);

bool parser_init(Parser* p, const KeywordTable* keywords);
void parser_destroy(Parser* p);

// Parses the translation unit `pp` has been started on (pp_begin). Returns false if there were
// errors; they are in p->diags, at most the first few.
bool parse_translation_unit(Parser* p, Pp* pp);
// The first half of parse_translation_unit: takes the tokens `pp` produced (pp_run) and sets
// up the empty translation unit.
void parser_begin(Parser* p, Pp* pp);
// The second half: parses the tokens parser_begin took.
bool parse_translation_unit_tokens(Parser* p);

// Writes the declarations as lines, in the order and with the names clang's -ast-list gives
// (after tools/parse/compare_with_clang.py's normalisation). For checking against clang.
// With `kinds`, each line is followed by a tab and the kind of declaration.
Str parse_dump_declarations(Parser* p, Arena* arena, bool kinds);

// "file:line" of a token, for messages.
void parse_token_place(Parser* p, u32 tok, Str* file, u32* line);

}  // namespace uc
