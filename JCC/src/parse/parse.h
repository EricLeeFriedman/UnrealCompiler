// The parser: a translation unit's tokens to its declarations and their syntax trees.
//
// It recognises the whole language and builds the tree of declarations with their scopes,
// which is what telling a type from a value, and so parsing C++ at all, needs, and for each
// function body, initializer and default argument the tree of its statements and expressions
// (Node). A Node says what was written, not what it means, and a type inside an expression is
// kept as its range of tokens: the parser does not compute types. Those come with semantic
// analysis. See docs/frontend.md.
//
// Where the grammar depends on something only types can answer (is `a.f < b > (c)` a call of
// a member template?), the parser decides from what it does know and counts the decision in
// ParseStats, so the places that need the real answer later are known.
#pragma once

#include "base/array.h"
#include "base/hash_map.h"
#include "parse/keywords.h"
#include "pp/pp.h"
#include "sema/warnings.h"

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
    u8* c_kw_of; // the same in C
    u8* c23_kw_of; // the same in C23, where true, false, nullptr, bool, thread_local, alignas, alignof and typeof_unqual are keywords
    u8* cxx17_kw_of; // the same in C++17 and earlier, where C++20's words ("requires", "concept", "co_await") are names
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
    Property,  // __declspec(property(get=..., put=...)): a member by name only, with no place in the object; `target`: the token "property"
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
    // UsingDirective: the scope of the namespace it names.
    // A specialization of a class or variable template: the template.
    u32 target;
    u32 parent;       // the declaration it is written inside, 0 at the top
    u32 next;         // the next one written inside the same parent
    u32 first_child;
    u32 last_child;
    // A function: its body. A variable, field or parameter: its initializer or default
    // argument. A concept: its constraint-expression. A Node, or 0.
    u32 init;
};
UC_ASSERT_PLAIN_DATA(Decl);

// ---- statements and expressions -------------------------------------------------------------

// The syntax tree of function bodies and initializers: what is written, before any type is
// known. So "a(b)" is a Call whether a is a function, an object with operator() or, where the
// parser could not tell, a type; and a type is only the tokens it is written with.
enum class NodeKind : u8 {
    None,
    // Expressions.
    Number,        // an integer or floating literal
    Char,
    String,        // one or more adjacent literals; `extra` is the token after the last
    Bool,
    Nullptr,
    This,
    Name,          // an id-expression; `ref` is the declaration lookup found, or 0
    Paren,
    Unary,         // `op` is the operator's Tok; also a GNU "&&label"
    Postfix,       // x++ and x--
    Binary,
    Assign,
    Conditional,
    Comma,
    Call,          // the callee, then the arguments
    Subscript,
    Member,        // `op` is Period or Arrow; the object is the child, `tok` the member's name
    CStyleCast,    // a Type, then the operand
    CompoundLiteral,  // (T){...}, a C extension: a Type, then an InitList
    NamedCast,     // static_cast and its kind; `tok` is the keyword; a Type, then the operand
    Construct,     // T(args), T{args}: a Type, then the arguments or an InitList
    New,           // a NewPlacement if there are placement arguments, the Type, the first array
                   // bound if any, then a ParenInit or InitList if there is an initializer
    NewPlacement,
    Delete,        // `op` 1 if "delete[]"
    Sizeof,        // of a Type or an expression
    SizeofPack,
    Alignof,
    Noexcept,
    Typeid,        // and __uuidof
    TypeTrait,     // __is_class(T) and the like; `tok` is the keyword
    Builtin,       // __builtin_offsetof and the other built-ins with their own syntax
    Lambda,        // init-captures' initializers, then the body; `ref` is its first parameter's
                   // declaration and `op` how many it has (they follow one another by Decl::next)
    InitList,
    Designator,    // ".name = value" or "[index] = value" in an InitList; the value is the last child.
                   // In C, a chain ".a[1] = value" nests (the value of ".a" is the "[1]" designator),
                   // and op 1 marks GNU's range "[first ... last]" (two index children).
    Throw,
    CoAwait,
    CoYield,
    Requires,      // its Requirements
    Fold,
    StmtExpr,      // GNU ({ ... })
    Pack,          // "x..." as an argument
    PackIndex,     // "x...[N]" (C++26): the pack's Name, then the index; `tok` is the "..."
    Extension,     // __extension__ x, __real x, __imag x
    Type,          // a type as written: tokens [tok, extra)
    // Statements.
    Compound,         // extra: its "}"
    Null,
    DeclStmt,      // declarations [ref, extra) of Parser::decls were made by it; it has no
                   // children, and `last` is the declaration its own are written inside. `op` 1: a
                   // static_assert, which declares nothing: ref and extra are both its index in
                   // Parser::static_asserts
    Label,
    Case,          // the value (two for a GNU range), then the statement
    Default,
    If,            // `op` 1: if constexpr, 2: if consteval, 3: if !consteval
    Switch,
    While,
    Do,
    For,           // init, condition, increment, body; an absent one is a None
    RangeFor,      // the declaration, the range, the body, after an optional init
    Return,
    CoReturn,
    Break,
    Continue,
    Goto,          // `op` 1 if computed
    Try,           // the block, then Handlers
    Handler,       // the exception declaration (a DeclStmt, absent for "..."), then the block
    SehTry,
    SehExcept,
    SehFinally,
    SehLeave,
    Asm,
    MsIfExists,
    // A function's body.
    Body,          // MemInits, then the block; `op` 1 for a function-try-block, with its Handlers
    MemInit,       // `tok` is the first token of the member's or base's name
    ParenInit,     // "T x(a, b)": the arguments
    Requirement,   // one requirement of a Requires. `op` 0: an expression that must be valid, the
                   // child. 1: "typename T::X;", the type's tokens are [tok, extra). 2: "{ e } ->
                   // C<A>;", the child is e and the constraint's tokens are [ref, extra), none if
                   // ref is 0. 3: "requires e;", the child must be true. `reserved` has
                   // kRequirementNoexcept for "{ e } noexcept", and kRequirementNamed
                   // for "__if_exists (e)", which asks only whether there is such a member.
};

enum : u8 { kRequirementNoexcept = 1, kRequirementNamed = 2 };

struct Node {
    NodeKind kind;
    u8 reserved;
    u16 op;
    u32 tok;    // the token that says most about it: an operator, a keyword, a name
    u32 first;  // children, in source order
    u32 last;
    u32 next;   // the next child of the same parent
    u32 ref;
    u32 extra;
};
UC_ASSERT_PLAIN_DATA(Node);

enum : u8 {
    kLambdaInPattern = 1 << 0,  // Node::reserved of a Lambda: written in the pattern of an expansion or in a fold
};

// Redirect: what follows a qualified declarator-id ("void A::f() ..."); its parent is the
// scope the qualifier names.
enum class ScopeKind : u8 { None, Namespace, Class, Enum, TemplateParams, Function, Block, Redirect };

enum : u8 {
    kScopeDependentBase = 1 << 0,  // a class with a base that depends on template parameters
    kScopeTemplated = 1 << 1,      // inside a template: names may be dependent
    kScopeComplete = 1 << 2,
    kScopeVirtualBase = 1 << 3,    // a class with a virtual base, itself or through its bases
    kScopeSeveralBases = 1 << 4,   // a class with more than one base, itself or through its bases
    kScopeUsingEnum = 1 << 5,      // "using enum E;" is written in it
    // A class's scope: the access its next member is declared with, a kDeclAccess value << 2.
    kScopeAccessMask = 3 << 6,
};

// Scope::reserved of a class: bases whose scope the parser does not have, "T" and "typename T::Base", which only semantic analysis
// can look in, once it knows an instance's.
inline constexpr u16 kScopeUnseenBase = 1;    // the class has such a base, itself or through its bases
inline constexpr u16 kScopeUnseenMember = 2;  // and an unqualified name written in it may be a member of one: a base that does not
                                              // depend on the parameters of a template the class is in, [temp.dep]/3
// Scope::reserved of a namespace in an inline namespace that is opened again from around that one too, "namespace U { inline namespace V {
// namespace N {} } namespace N {} }": what is declared there is named as U::N's, not as U::V::N's.
inline constexpr u16 kScopeOpenedAround = 1;
// Scope::reserved of a lambda's parameter scope.
inline constexpr u16 kScopeOfLambda = 2;
inline constexpr u16 kScopeOfRequires = 3;  // the parameters of a requires-expression
// Scope::reserved of a Block opened by an if, switch, while, for or catch: its declarations and those of its
// substatement's outermost block are one region.
inline constexpr u16 kScopeOfStatement = 4;
// Scope::reserved of a Block made for the substatement of one of those that is not a block: its own region.
inline constexpr u16 kScopeOfSubstatement = 5;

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
    u32 tok;  // the token the parser was at when the link was made: a using-directive's names count from there on
    u32 dependent;  // a base named with template arguments that depend on a template parameter: not looked in by an unqualified name, [temp.dep]
    u32 is_virtual; // a virtual base
};
UC_ASSERT_PLAIN_DATA(ScopeLink);

struct ParseDiag {
    u32 tok;
    const char* message;
};
UC_ASSERT_PLAIN_DATA(ParseDiag);

// A static_assert's condition, kept for semantic analysis to type: the expression and the scope the
// declaration is in.
struct StaticAssertNote {
    u32 node;
    u32 scope;
};
UC_ASSERT_PLAIN_DATA(StaticAssertNote);

// A name that lookup finds in two namespaces that using-directives make visible together: what it was taken to name
// (`decl`), what it names in that one's namespace and in the other. Kept for semantic analysis, which tells whether they are one entity ([namespace.udir]/6).
// Or a member of a base (`decl`) of the class `one`, which more than one of its bases declares: `other` is 0.
struct NameRival {
    u32 tok;
    u32 decl;
    u32 one;
    u32 other;
};
UC_ASSERT_PLAIN_DATA(NameRival);

// A class written with "class" or "struct" (`tok`), for -Wmismatched-tags: the declaration it is (`decl`), and whether it is
// the one with the body (1), one that declares it (2) or one that only names it (0).
struct TagUse {
    u32 tok;
    u32 decl;
    u32 defines;
};
UC_ASSERT_PLAIN_DATA(TagUse);

// An unqualified name written in a class with a base the parser cannot look in (kScopeUnseenMember) and found further out, or in no
// scope: "g" in "struct Mix<Base> : Base {}; struct D : Mix<Base> { int f() { return g(); } };" with a g() of the namespace's. Semantic
// analysis looks in the class of scope `cls`, and in those around it, first.
struct OutsideName {
    u32 tok;
    u32 cls;
};
UC_ASSERT_PLAIN_DATA(OutsideName);

// An unqualified name in an expression that lookup from `scope` found nothing for.
struct UnfoundName {
    u32 tok;
    u32 scope;
    u32 type;  // 1: a declaration's type, taken for one though nothing had declared it
};
UC_ASSERT_PLAIN_DATA(UnfoundName);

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
    u64 nodes;
};
UC_ASSERT_PLAIN_DATA(ParseStats);

// A body, default member initializer or the like inside a class: parsed when the class is
// complete, as the language requires.
// What a DeferredParse is.
enum : u32 {
    kDeferredBody = 0,      // a member function's body
    kDeferredNoexcept = 1,  // a member function's "noexcept(condition)": tok is the condition's first
    kDeferredInit = 2,      // a data member's initializer, already parsed once: again where it names what the class declares after it
    kDeferredLambda = 3,    // a data member's initializer with a lambda in it, passed over: parsed once, then
};

struct DeferredParse {
    u32 tok;     // where it starts
    u32 scope;   // the scope to parse it in
    u32 parent;  // the declaration its declarations are written inside
    u32 kind;    // one of the above
    u32 end;     // of a kDeferredInit or kDeferredLambda, and of a body in Parser::at_end: the token past it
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
    u32 first_tok;  // its tokens from the "<" to the end of its requires-clause: [first_tok, end_tok)
    u32 end_tok;
};
UC_ASSERT_PLAIN_DATA(TemplateHead);

// ---- what semantic analysis reads -----------------------------------------------------------

// Where a declaration's type is written, so semantic analysis can read it from the tokens:
// the parser records the ranges, the names it looked up and the expressions inside.
//
//   Var, Field, Function, Typedef,  [spec_first, spec_end) the decl-specifiers (for an alias,
//   Param                           the type after "="), [decl_first, decl_end) the declarator,
//                                   which ends before a function's "override", "= 0" or body
//   Class                           spec_first is the class-key, spec_end the "{", decl_end the
//                                   token after the "}"
//   Enum                            [spec_first, spec_end) the underlying type, if written
//   TemplateTypeParam,              [spec_first, spec_end) the default argument, if written
//   TemplateTemplateParam
//   TemplateValueParam              the specifiers and declarator of its type, as for a Var; its
//                                   default argument is Decl::init
struct DeclSyntax {
    u32 spec_first;
    u32 spec_end;
    u32 decl_first;
    u32 decl_end;
    u32 extra;  // Field: the bit-field width's Node. Function: kSyntax flags. Class: kSyntaxFinal. Typedef: kSyntaxOfFunction.
};
UC_ASSERT_PLAIN_DATA(DeclSyntax);

enum : u32 {
    kSyntaxVirtual = 1 << 0,
    kSyntaxPure = 1 << 1,      // "= 0"
    kSyntaxOverride = 1 << 2,  // override
    kSyntaxFinal = 1 << 6,     // final, sealed
    kSyntaxOfFunction = 1 << 10,  // Typedef: "using F = R(args);"
    kSyntaxRepeated = 1 << 9,  // one of the two written twice
    kSyntaxHandler = 1 << 8,   // Var: a handler's, "catch (int a[3])", whose type is adjusted as a parameter's is
    kSyntaxImplicitC = 1 << 7, // Function: declared by a call: in C of a name never declared, "int f()",
                               // or of "__builtin_<f>", with c_library_signature(extra >> 8 - 1)
    kSyntaxStatic = 1 << 3,
    kSyntaxDefaulted = 1 << 4, // "= default"
    kSyntaxDeleted = 1 << 5,   // "= delete"
    kSyntaxModelSingle = 1u << 24,    // Class: written "__single_inheritance", "__multiple_inheritance" or
    kSyntaxModelMultiple = 2u << 24,  //   "__virtual_inheritance" (MSVC): the model of its member pointers
    kSyntaxModelVirtual = 3u << 24,
    kSyntaxModelMask = 3u << 24,
    kSyntaxNoType = 1u << 30,  // Function: written with no type, and no constructor, destructor or conversion
};

// Decl::reserved, in its high bits: the access a member is declared with in its class (0 outside a class),
// and of a Function, FunctionTemplate, Var or Field whether it is declared with C linkage.
// The low bits are jcc-parse's notes.
inline constexpr u8 kDeclPrivate = 1 << 4;
inline constexpr u8 kDeclProtected = 2 << 4;
inline constexpr u8 kDeclPublic = 3 << 4;
inline constexpr u8 kDeclAccessMask = 3 << 4;
inline constexpr u8 kDeclCLinkage = 1 << 6;
// ... of a Function: an explicit instantiation of a function template's instance, "template
// void f<int>(int);" (kDeclSpecialization too). It declares nothing that lookup finds: it says
// which instance this translation unit defines, made as it would be anyway.
inline constexpr u8 kFunctionInstantiation = 1 << 7;

// Decl::reserved of a Param: the object parameter of a member function, "this Self&& self".
inline constexpr u8 kParamExplicitObject = 1;

// Decl::reserved of a Class: an unnamed struct or union that is a member object of the class
// it is written in ("union { int a; float b; };").
inline constexpr u8 kClassAnonymousMember = 1;
// ... an unnamed struct or union that is a local object of the block it is written in: its
// members are named alone, as the object's.
inline constexpr u8 kClassAnonymousLocal = 1 << 1;
// ... an unnamed union that is an object of a namespace, or a static one of a block ("static union { int i; };"):
// its members are named alone, as the object's.
inline constexpr u8 kClassAnonymousGlobal = 1 << 2;
// ... an explicit instantiation, "template class X<int>;" or "extern template class X<int>;":
// it names X<int>, made as it would be anyway, and specializes nothing.
inline constexpr u8 kClassInstantiation = 1 << 7;
// ... a member class defined for one instance of the class template around it, "template <>
// struct A<int>::B { ... };": the B of that instance alone. Decl::target is the template's B.
inline constexpr u8 kClassForInstance = 1 << 3;
// ... the class of a member template defined for one instance, "template <> template <class U> struct A<int>::B { ... };".
inline constexpr u8 kClassTemplateForInstance = 1 << 6;

// Decl::reserved of a ClassTemplate: a specialization of it, explicit or partial, is declared,
// which may declare members the template does not.
inline constexpr u8 kTemplateSpecialized = 1;

// In Parser::closers, for a template argument list: its ">" was split off a ">>" or ">=", so the
// token before the one it names is the last of the arguments, not the closer.
inline constexpr u32 kCloserSplit = 0x80000000u;

// How many template argument lists a token closes: 2 for ">>", and for a '>' that is what is
// left of a ">>" whose first '>' closed a list (close_angle marks it kPpSplitGreater).
inline u32 angles_closed(const PpToken& t) {
    if (t.kind == Tok::GreaterGreater) return 2;
    return t.kind == Tok::Greater ? 1u + ((t.flags & kPpSplitGreater) != 0) : 0;
}

// The tokens of [first, end) as written, into `out` (at most `cap`), for comparing two ways of
// writing the same arguments, "C<V<N>>" and "C<V<N> >": a '>' split off a ">>" has no token of
// its own, so it is listed as kWrittenSplit | the index of the '>' left of it (`end` may be such
// a token, whose split '>' is the last of the range). The count, or cap + 1 if there are more.
inline constexpr u32 kWrittenSplit = 0x80000000u;
inline u32 written_tokens(const PpToken* toks, u32 first, u32 end, u32* out, u32 cap) {
    u32 n = 0;
    for (u32 t = first; t <= end; ++t) {
        if (toks[t].kind == Tok::Greater && (toks[t].flags & kPpSplitGreater)) {
            if (n == cap) return cap + 1;
            out[n++] = kWrittenSplit | t;
        }
        if (t == end) break;
        if (n == cap) return cap + 1;
        out[n++] = t;
    }
    return n;
}

// A name said to be used, and the token where "#pragma unused" says it (kAnywhere: it is not said of a place).
struct PragmaUnused {
    static constexpr u32 kAnywhere = 0xFFFFFFFFu;
    u32 name;
    u32 at;
};
UC_ASSERT_PLAIN_DATA(PragmaUnused);

// #pragma pack from token `tok` on: the maximum field alignment, 0 for the default.
struct PackChange {
    u32 tok;
    u32 value;
};
UC_ASSERT_PLAIN_DATA(PackChange);
// The sema warnings that are off from token `tok` on.

enum : u32 { kOddEscape = 1, kOddMultiCharacter = 2 };  // Parser::odd_literals
// What a ";" that ends nothing stands in (Parser::extra_semis).
inline constexpr u32 kExtraSemiOutside = 0;
inline constexpr u32 kExtraSemiClass = 1;
inline constexpr u32 kExtraSemiStatement = 2;

// A body written with no braces, which what comes after it may be indented to look part of (-Wmisleading-indentation).
struct BareBody {
    u32 statement;  // the "if", "else", "for" or "while"
    u32 body;       // the body's first token
    u32 after;      // and the token after it
};
UC_ASSERT_PLAIN_DATA(BareBody);

struct DiagChange {
    u32 tok;
    WarningSet off;
};
UC_ASSERT_PLAIN_DATA(DiagChange);

// The scopes a name is declared in, the first three of them, and how many there are: most names
// are declared in one or two scopes, and an unqualified lookup asks every scope around it.
struct NameScopes {
    u32 count : 30;
    u32 type_member : 1;   // some class has a type of the name
    u32 value_member : 1;  // some class has a function, variable or template of the name
    u32 scopes[3];
};
UC_ASSERT_PLAIN_DATA(NameScopes);

// A lambda's node, the token it is at, and the "{" of its body and the token after its "}" (0, 0 where it has none).
struct LambdaSpan {
    u32 node;
    u32 tok;
    u32 open;
    u32 close;
};
UC_ASSERT_PLAIN_DATA(LambdaSpan);

// What a "..." expands: the tokens from `first` to `end`, the "..." itself being `at`. (`fold`: "( p op ... op q )", all of it.)
struct PackNote {
    u32 first;
    u32 end;
    u32 at;
    bool fold;
};
UC_ASSERT_PLAIN_DATA(PackNote);

// The condition `node` after the "noexcept", "explicit", "requires" or "concept C" at `tok`.
struct ConditionNote {
    u32 tok;
    u32 node;
};
UC_ASSERT_PLAIN_DATA(ConditionNote);

struct Parser {
    Pp* pp;
    const KeywordTable* keywords;

    Arena arena;  // everything below
    Arena tok_arena;  // the tokens alone, so that those after a prefix's image go on from them in place
    Array<PpToken> toks;  // the translation unit without pragmas; `reserved` holds the Kw
    Arena decl_arena;
    Array<Decl> decls;    // [0] unused
    Arena scope_arena;
    Array<Scope> scopes;  // [0] unused; [1] is the global namespace
    Arena node_arena;
    Array<Node> nodes;    // [0] unused
    Array<ScopeLink> links;
    HashMap<u64, u32> names;        // (scope << 32 | name) to the latest Decl
    Array<NameScopes> name_scopes;  // by name: the scopes it is declared in (lookup_local's quick no)
    HashMap<u32, u32> template_names;  // identifiers declared as a template anywhere
    Array<DeferredParse> deferred;
    Array<DeferredParse> at_end;    // with templates_at_end, the bodies read once the file is: of kind kDeferredBody
    Array<TemplateHead> heads;      // template heads of the declarations being parsed
    u32 head_first;                 // the ones not yet claimed by a declaration:
    u32 head_count;                 //   heads[head_first .. head_first + head_count)
    Array<u32> split_log;           // tokens split by a closing '>' during a tentative parse
    Array<u32> closer_log;          // template argument lists' "<" first given a closer during a
                                    //   tentative parse (dropped from `closers` when it is ended)
    Array<ParseDiag> diags;
    Array<StaticAssertNote> static_asserts;
    Array<u32> skipped_groups;      // the first tokens, "(", of the __if_exists and __if_not_exists whose groups were stepped over
    Array<NameRival> rivals;
    Array<TagUse> tag_uses;
    Array<BareBody> bare_bodies;
    // The ";" that end nothing, for -Wextra-semi and -Wextra-semi-stmt: the token times 4, and what it stands in (kExtraSemi...).
    Array<u32> extra_semis;
    Array<u32> odd_literals;        // literals clang warns of: an escape that is none, more than one character (token * 4 + kOddEscape | kOddMultiCharacter)
    u32 else_of_if;                 // while "else if" is parsed: the "else", which the indentation of the "if" is judged by
    Array<PackNote> expansions;     // the patterns written before a "...", and the folds
    Array<ConditionNote> conditions;  // those that are not plainly a bool as written; one may be noted twice
    Array<u32> odd_forms;           // the first tokens of what may be written wrongly (check_written_forms); one may be noted twice
    Array<u32> trait_nodes;         // the TypeTrait nodes read to their ")"; `op` is how many operands each has, 0xFFFF with a "..."
    Array<u32> virtual_names;       // the names of functions written "virtual", each as often as it is
    Array<u32> consteval_names;     // the names of functions written "consteval" (a constructor's is its class's), each as often as it is
    Array<u32> lost_captures;       // the tokens of the names a lambda captures that nothing visible declares
    Array<u32> typedefs;            // every declaration that is a Typedef or an AliasTemplate, in order
    Array<OutsideName> outside_names;
    Array<UnfoundName> unfound_names;  // (not one that a base which depends on a template's parameters may have; may hold one twice)
    Array<UnfoundName> late_defaults;  // names that nothing declared yet in the default of a template's type parameter, "template <class T = B>":
                                       //   Microsoft's extension, a type declared further on (parse_translation_unit_tokens finds it)
    u32 at_end_from;                   // those of `at_end` before it were read already, with the prefix they are in
    u32 late_from;                     // those before it were looked for already, with the prefix they are in
    bool in_type_default;              // such a default is being parsed
    u32 auto_declaring;  // 0, or the 'auto' variable whose initializer is being read
    u32 lookup_unseen;              // the innermost class with kScopeUnseenMember the last unqualified lookup left without finding the name
    Array<u32> guesses;             // the first tokens a guess was made at, for looking into them
    // For semantic analysis:
    Arena ref_arena;                // tok_ref alone, likewise
    Array<u32> tok_ref;             // by token: the declaration lookup found for a name there; at a
                                    //   class-key or "enum", the class or enum the specifier names
    Array<DeclSyntax> syntax;       // by declaration, where it has one (may be shorter than decls)
    HashMap<u32, u32> closers;      // a template argument list's "<", or a class or enum
                                    //   specifier's first token, to the token after it (for a
                                    //   list, with kCloserSplit)
    HashMap<u32, u32> bounds;       // an array bound's "[" to the bound's Node
    HashMap<u32, u32> targ_nodes;   // a template argument that is an expression: its first token to
                                    //   its Node (0 if it was only parsed while looking ahead)
    HashMap<u32, u32> requires_clauses;  // a requires-clause's "requires" token to its expression's Node
    HashMap<u32, u32> requires_ends;     // the token after a requires-clause with a lambda in it to its "requires" token
    bool cxx_designator_chains;     // a C++ list has a chain of designators, ".a.b = 1", a range or several "[n] =" (clang extensions)
    HashMap<u32, u32> decltypes;    // a decl-specifier's "decltype" token to its operand's Node
    u32 knr_untyped[16];            // names of such lists, in definitions, that no declaration gives a type
    u32 knr_untyped_count;
    HashMap<u32, u32> knr_lists;    // in C, an identifier list's "(" to the function it declares,
                                    //   "f(a, b) int a; char* b; {...}": its parameters' types are theirs
    HashMap<u32, u32> noexcepts;    // a function declarator's "noexcept" token, where a condition
                                    //   follows it, to the condition's Node
    HashMap<u32, u32> lambda_scopes;  // a lambda's parameters' scope (kScopeOfLambda) to its Node
    Array<PackChange> packs;        // #pragma pack, in token order
    u32 pack_value;                 // the value #pragma pack leaves after the tokens taken so far,
    u32 pack_depth;                 //   and how many pushes are open (parser_append)
    Array<PackChange> ptms;         // #pragma pointers_to_members, in token order: the model + 1 it forces
                                    //   on the classes after it (0: best_case, the class's own)
    Array<PackChange> early_members; // each "X::*" of a class X that is not defined there: its token and X's declaration
    Array<PackChange> vtordisps;    // #pragma vtordisp, in token order: its mode + 1
    Array<PragmaUnused> pragma_unused;  // the identifiers named by #pragma unused(a, b), or in an unread __if_exists statement
    Array<DiagChange> diag_changes; // #pragma clang/GCC diagnostic and MSVC warning, in token order: the warnings turned off
                                    //   after it (kWarn bits; MSVC's numbers as sema_msvc_warning has them)
    WarningSet diag_off;            // the same after the tokens taken so far, and what pushes kept
    u32 diag_depth;
    WarningSet diag_stack[32];
    WarningSet diag_error;          // the warnings that some "#pragma clang diagnostic error" names, wherever it is
    Array<PackChange> optimize_changes; // #pragma clang optimize off and MSVC's optimize("", off), in token order: 1, functions
                                    //   defined after it are not optimized (bit 0 clang's, bit 1 MSVC's)
    u32 optimize_off;               // the same after the tokens taken so far
    u32 ptm_value;                  // what the last #pragma pointers_to_members leaves (ptms' values)
    u32 vtordisp_value;             // the mode + 1 it leaves after the tokens taken so far (0: the
                                    //   default, 1), and the values pushes kept
    u32 vtordisp_depth;
    u32 vtordisp_stack[16];
    u32 pp_count;                   // how many of the preprocessor's tokens were taken
    Array<PpCall> calls;            // the macro calls the tokens come from, in token order
    u32 pp_calls;                   // how many of the preprocessor's were taken
    u32 pointer_words_from;         // the tokens before it were gone over for "__uptr" and "__sptr" as names
    Array<u32> linker_pragmas;      // #pragma comment(lib | linker, ...) and detect_mismatch: first token in pp->out, count
    Array<u32> segment_pragmas;     // #pragma data_seg, bss_seg, const_seg, code_seg and init_seg: the token of `toks` each
                                    // stands before, its first token in pp->out, and the count
    // In a precompiled prefix's image (ir_look_over_prefix, ir/ir.h): the declarations before
    // `looked_over` are the prefix's, and of those the generator goes over only the ones listed,
    // the others having given a module nothing. 0 without an image: it goes over them all.
    u32 looked_over;
    Array<u32> look_variables;      // each list in the order declared
    Array<u32> look_functions;
    Array<u32> look_classes;
    Array<u32> look_noted;          // and those the passes of sema that gather something go over (noted_decls)
    Array<u32> look_directives;     // and the using-directives (block_directives)
    u32 looked_nodes;               // The same of the nodes before `looked_nodes`: the lambdas among them, and the
    Array<LambdaSpan> look_lambdas;  //  tokens before `looked_tokens`: which of the words Sema::gnu_words is of are
    u32 looked_tokens;              //   in an "__attribute__" among them
    u32 look_gnu_words;

    u32 pos;            // the current token
    u32 scope;          // the current scope
    u32 parent;         // the declaration new ones are written inside
    ChildList* orphans; // if set, new declarations are collected here instead (a declarator's parameters)
    ChildList* late_tags;  // if set, where "class X" in a type declares X (inside a base clause)
    u32 tentative;      // > 0: looking ahead; nothing is declared and errors only fail the attempt
    u32 property_clause;  // the "property" token of the last __declspec(property(...)) stepped over, or 0
    Array<u32> class_only_declspecs;  // the words "novtable" and "empty_bases" a file writes in a __declspec; one may be noted twice
    u32 has_properties;   // whether the program has a __declspec(property(...)) at all
    u32 known_gnu_attributes[64];  // names of an __attribute__ found to be known, each in the place its lowest bits say
    u32 unknown_attributes[64];  // the names in "[[ ]]" and __attribute__ that are no attribute clang knows, the first of them
    u32 unknown_attribute_count;
    u32 extra_qualified[64];  // "void C::f();" in C itself: the names, the first of them
    u32 extra_qualified_count;
    u64 extra_qualified_in_namespace;  // a bit for each of them: "void N::g();" in namespace N
    u32 declares_nothing[64];  // "int;", "typedef struct A {};": the first tokens, the first of them
    u32 declares_nothing_count;
    u32 ranged_literals[64];  // floating literals that their type cannot hold: the token * 2, + 1 where too small
    u32 ranged_literal_count;
    u32 unqualified_friends[64];  // "friend class B;" of a B outside the innermost namespace: the names
    u32 unqualified_friend_count;
    u32 reopened_inline_namespaces[64];  // "namespace N {}" of an N that is inline, written without "inline": the names
    u32 reopened_inline_namespace_count;
    u32 exported_declarations[64];  // "extern template struct __declspec(dllexport) A<int>;": the "extern"s
    u32 exported_declaration_count;
    u32 has_reference_parameters;  // ... a template parameter that is a reference, "template <const int& R>"
    u32 longest_text;   // no string literal of the program has more characters than this (with the adjacent ones it is written in)
    u32 c_linkage;      // > 0: inside extern "C" (in C, everywhere)
    bool lang_c;        // the translation unit is C (PpOptions::lang_c)
    bool c23;           // C, and __STDC_VERSION__ is C23's or later: its keywords are on
    bool before_cxx20;  // C++17 or earlier: no operator is rewritten to another, [over.match.oper]/3
    bool templates_at_end;  // the bodies of templates are read at the end of the file, and find what is declared after them: clang-cl before C++20
    bool cxx23;         // C++23 or later: what a range-based for's range is made from lives as long as the loop, [class.temporary]/7
    bool cxx26;         // C++26: fold expressions over constraints are ordered by what they repeat, [temp.constr.order]/2
    u32 class_depth;    // classes being defined around the current token
    u32 elaborated_only;  // 1 + the class or enum key of "-> struct S" or "new struct S": a '{' or ':' after it starts no definition
    bool body_again;    // C: the structure read next is read again for a member of its type with no name, "INFO;", so has none itself
    u32 template_depth; // template parameter lists around the current token
    bool nested_function_told;  // of the function being read, that one is defined inside it
    u8 module_unit;     // after "module M;": 1 for an implementation unit, 2 for "export module M;", 0 before any
    bool module_imported;  // after "import M;" or "import <h>;", whose declarations are not read
    u32 no_greater;     // > 0: a top-level '>' ends the expression (inside template arguments)
    u32 member_object;  // the Node of the object a member's name after "." or "->" is being read for, or 0
    u32 targ_type;      // > 0: reading a template argument as a type-id, where a qualified name
                        // that depends on template parameters is no type without "typename"
    u32 stamp;
    u32 error_count;
    u32 pretended_semi;  // where a missing ';' was last taken as there, + 1: a second one there is an error that stops
    u32 global_decl;    // the translation unit
    u32 explicit_instantiation;  // > 0: inside "template declaration" without <...>
    u32 node;           // what the last expression or statement parsed made; 0 while looking ahead
    bool lookup_skip_dependent;  // the lookup under way is an unqualified name's: it does not enter a dependent base
    bool lookup_dependent;  // the last failed lookup passed a dependent base
    ParseStats stats;
};
UC_ASSERT_PLAIN_DATA(Parser);

// The type of a C library function that "__builtin_<name>" calls (kSyntaxImplicitC), as
// parse_expr.cpp spells it; nullptr past the last.
const char* c_library_signature(u32 index);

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
// For a translation unit parsed in two parts (a precompiled prefix, then the main file): after
// parse_translation_unit_tokens has parsed the tokens so far, takes the ones the preprocessor
// has appended since; parse_translation_unit_tokens then goes on with them.
void parser_append(Parser* p);

// Writes the declarations as lines, in the order and with the names clang's -ast-list gives
// (after tools/parse/compare_with_clang.py's normalisation). For checking against clang.
// With `kinds`, each line is followed by a tab and the kind of declaration.
Str parse_print_declarations(Parser* p, Arena* arena, bool kinds);
// Writes one line for each function body that is not inside another function: the function's
// name, a tab, and the body's statements, operators and literals in the order they are
// written. tools/parse/compare_bodies.py makes the same lines from clang's -ast-dump.
// With `annotate`, each word that stands for an expression is followed by what the function
// returns for that expression's Node (semantic analysis gives "@" and the expression's type);
// the text it returns may be on `scratch`. `lambdas` are the Lambda nodes the expression is in
// the body of, outermost first. The function is also asked about each Call and Name, which have
// no word of their own: what it returns for one is a word and all (" Call@(int;char)"), or
// nothing; and about each DeclStmt, for what follows that word.
// (And before the condition of a statement or of "c ? a : b", with that node and this bit.)
const u32 kBodyCondition = 0x80000000u;
// (And with this bit for one inside an operand that is not evaluated, "noexcept(f())".)
const u32 kBodyUnevaluated = 0x40000000u;
using BodyAnnotation = Str (*)(void* context, u32 node, u32 function, const u32* lambdas, u32 lambda_count, Arena* scratch);
// Which branch of the "if constexpr" at `node` is taken: 1 the first, 2 the other (or none,
// if it has no else), 0 if that is not known. The branch not taken is written as clang has it
// in an instance, as an empty "Compound", and the function is asked nothing about what is in it.
// 3 and 4 are the same two for a function that is no template: both branches are written and asked
// about, the one not taken as an operand that is not evaluated. 5: neither is known to be taken, and both are such operands.
using BodyBranch = int (*)(void* context, u32 node, u32 function);
// With no `arena` nothing is written: the bodies are gone through for what `annotate` does.
Str parse_print_bodies(Parser* p, Arena* arena, BodyAnnotation annotate = nullptr, void* context = nullptr, const Slice<u32>* wanted = nullptr,
                       BodyBranch branch = nullptr);
// The same line for one function that has a body, whatever it is inside.
Str parse_print_body(Parser* p, Arena* arena, u32 function, BodyAnnotation annotate, void* context, BodyBranch branch = nullptr);

// The same for the expressions under `node`, a part of `function`'s body.
void parse_visit_node(Parser* p, u32 function, u32 node, BodyAnnotation annotate, void* context, BodyBranch branch = nullptr);
// Calls `annotate` for each expression in the initializer of `decl`, a variable, a member or a parameter, as parse_print_body does for those
// of a body. Nothing is written.
void parse_visit_initializer(Parser* p, u32 decl, BodyAnnotation annotate, void* context, BodyBranch branch = nullptr);
// A constructor's member initializers, which are not among its body's words: nothing is printed.
void parse_visit_member_initializers(Parser* p, u32 decl, BodyAnnotation annotate, void* context, BodyBranch branch = nullptr);

// "file:line" of a token, for messages.
void parse_token_place(Parser* p, u32 tok, Str* file, u32* line);
// The same, but for a token that a macro's body has, where the macro was used: what a debugger steps to.
void parse_token_use(Parser* p, u32 tok, Str* file, u32* line);
// The place an error at token `tok` is shown at: where it is written, also as an argument of a macro; of what a macro's body
// writes, where the macro is used.
void parse_token_error_place(Parser* p, u32 tok, Str* file, u32* line);
// The macro whose body an error at `tok` is in, for a message to name. Empty for a token of a file or of a macro's argument.
Str parse_token_macro_name(Parser* p, u32 tok);
u32 parse_token_error_loc(const Parser* p, u32 tok);  // (the same, as a location of the preprocessor's)
// The file alone (`near`: pp_presumed_file's).
// Where token `tok` is written; for one of a macro's expansion where the use of the macro ends, which is where __LINE__ and
// __builtin_LINE() have it.
u32 parse_token_use_end(const Parser* p, u32 tok);
// Up to which token a namespace's names are found by what is written at `tok`: `tok`, or the end of the file in the body of a template
// that is read there (Parser::templates_at_end).
u32 parse_names_until(const Parser* p, u32 tok);
// Whether the name `at`, looked up again when the whole file is read, is declared nowhere it is looked for, or only further on in a
// namespace; and is not maybe in a base that is not known.
bool parse_name_still_unfound(Parser* p, const UnfoundName& at);
// Whether the token of a macro's expansion is written among the arguments of the macro's use.
bool parse_token_is_argument(const Parser* p, u32 tok);
Str parse_token_use_file(const Parser* p, u32 tok, u32* near);
// The warnings #pragma diagnostic / #pragma warning have turned off at token `tok`.
WarningSet parse_warnings_off_at(const Parser* p, u32 tok);

// Whether a function defined at token `tok` is one "#pragma clang optimize off" (Unreal's UE_DISABLE_OPTIMIZATION) or
// "#pragma optimize("", off)" says not to optimize.
bool parse_optimize_off_at(const Parser* p, u32 tok);

}  // namespace uc
