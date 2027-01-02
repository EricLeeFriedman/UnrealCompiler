// What the files of semantic analysis share.
#pragma once

#include "parse/parse_internal.h"
#include "sema/sema.h"

namespace uc {

// Where tokens are read: the instance whose arguments the template parameters stand for, and
// the declaration the tokens belong to, which says what classes are around them.
struct Env {
    u32 inst;
    u32 of;
};
UC_ASSERT_PLAIN_DATA(Env);

// ---- types (sema_types.cpp) -----------------------------------------------------------------

QualType type_builtin(Sema* s, Builtin b);
// (`width`: kTypePointer32 and kTypePointerUnsigned, of the pointer.)
QualType type_pointer(Sema* s, QualType pointee, u16 width = 0);
constexpr u16 kPointerWidth = kTypePointer32 | kTypePointerUnsigned;
QualType type_reference(Sema* s, QualType referee, bool rvalue);
QualType type_member_pointer(Sema* s, QualType pointee, QualType cls);
bool same_but_qualifiers(const Sema* s, QualType from, QualType to);  // (but for qualifiers, an array element's too)
// The inheritance model of a class for its member pointers (MicrosoftCXXABI): 0 single,
// 1 multiple, 2 virtual, 3 unspecified (a class that is only declared); false if the class cannot be laid out.
bool inheritance_model(Sema* s, QualType cls, u32* model);
// Whether the null of `type`, a pointer to a data member that is its offset alone (model 0 or 1), is 0. It is -1, as 0 is a first
// member's offset, but not where the class has a table of virtual functions, whose place that is (MicrosoftCXXABI).
bool null_data_member_is_zero(Sema* s, QualType type);
inline constexpr u64 kNullDataMember = ~u64{0};  // the evaluator's null of one, and a template argument's
QualType type_array(Sema* s, QualType element, u64 bound, bool incomplete);
// `type` without these qualifiers: an array's are its elements'.
QualType without_quals(Sema* s, QualType type, u32 remove);
QualType type_function(Sema* s, QualType ret, const QualType* params, u32 count, u16 flags, u32 d = 0);
QualType type_without_noexcept(Sema* s, QualType type);  // the canonical function type with its noexcept dropped; any other type canonical
// Whether the address of a function of type `given` is given to a pointer to one of the canonical type `wanted`: the same, or less its noexcept.
bool function_given_to(Sema* s, QualType given, QualType wanted);
QualType type_record(Sema* s, u32 class_decl, u32 inst);
QualType type_enum(Sema* s, u32 enum_decl, u32 inst);
QualType type_typedef(Sema* s, u32 typedef_decl, QualType underlying, u32 inst);
QualType type_vector(Sema* s, QualType element, u32 bytes);
QualType type_complex(Sema* s, QualType element);
// C23's _BitInt(width), signed or not.
QualType type_bit_int(Sema* s, u32 width, bool is_signed);
QualType type_unresolved(Sema* s, Why why, u32 tok);
QualType type_param(Sema* s, u32 param);
QualType type_dependent_array(Sema* s, QualType element, u32 param);
QualType type_dependent_vector(Sema* s, QualType element, u32 param, bool counts_bytes);
QualType type_variable_array(Sema* s, QualType element, u32 bound_node);
QualType type_pack_expansion(Sema* s, QualType pattern);
QualType type_closure(Sema* s, u32 lambda, u32 inst, u32 bind = 0);
// `type` as named by tokens [first, end) read in `inst`: sugar that prints those tokens.
QualType type_written(Sema* s, QualType type, u32 first, u32 end, u32 inst);
// Adds cv-qualifiers; on an array they go to the element, as the language says.
QualType add_quals(Sema* s, QualType t, u32 quals);
inline bool is_unresolved(const Sema* s, QualType t) {
    const Type& ty = type_of(s, t);
    return ty.kind == TypeKind::Unresolved || (ty.flags & kTypeUnresolvedPart);
}
// The first Unresolved part's reason.
Why unresolved_why(const Sema* s, QualType t);
// The canonical type's Type, without its qualifiers.
inline const Type& canonical_type(const Sema* s, QualType t) { return type_of(s, type_of(s, t).canonical); }

// ---- declarations (sema_resolve.cpp) --------------------------------------------------------

DeclInfo* info_of(Sema* s, u32 decl, u32 inst);
// The type of a declaration in an instance.
QualType decl_type(Sema* s, u32 decl, u32 inst);
// The type of a variable, parameter, field or function as it is written, also inside a template
// that has no arguments: there decl_type says only that it is dependent, and this reads it, so
// it is Unresolved only if it does depend on a parameter of the template.
QualType decl_type_written(Sema* s, u32 decl);
// The declaration that stands for a class or enum as a type: its first declaration in its scope.
u32 tag_key(Sema* s, u32 decl);
// The same of class `cls` as instance `inst` has it (0: none). A class template's own class, or a partial specialization's, is named by the
// template's first declaration, which may stand before the definition.
u32 class_key_in(Sema* s, u32 cls, u32 inst);
bool surely_independent(Sema* s, u32 node, u32 depth);
// The definition of the class or enum `key` names, or 0.
u32 tag_definition(Sema* s, u32 decl);
// The definition of enumeration `decl` as instance `inst` of the class template it is a member of has it: one the
// program writes for that instance alone ("template <> enum class A<char>::E : int { a };"), else the general one.
u32 enum_definition_in(Sema* s, u32 decl, u32 inst);
u32 enumerator_for_instance(Sema* s, u32 found, u32 inst);
QualType instance_enum_type(Sema* s, u32 decl, u32 inst);
QualType enum_number_type(Sema* s, u32 decl, u32 inst);
bool enum_type_is_fixed(Sema* s, u32 decl, u32 inst);
bool enum_type_written(const Sema* s, u32 decl);  // "enum E : int"
bool says_packed(Sema* s, u32 def);
bool says_trivial_abi(const Sema* s, u32 def);
const RecordLayout* vbptr_maker(Sema* s, const RecordLayout* layout);
bool vbptr_maker_place(Sema* s, QualType cls, u32* at);
enum : u32 { kMaxVbases = 128 };  // the virtual bases of one class that are followed
bool collect_vbases(Sema* s, const RecordLayout* layout, const RecordLayout** out, u32* count, u32 cap, u32 depth);
bool vbtable_index(Sema* s, const RecordLayout* layout, const RecordLayout* vbase, u32* index, u32 depth);
QualType member_class_type(Sema* s, u32 cls, u32 inst);
// Class `decl` of instance `inst` as types name it: its first declaration, "template <class T>
// struct TVector2;" before the definition a member is in, and a class template's own class
// for an instance a partial specialization makes.
Entity class_as_named(Sema* s, u32 decl, u32 inst);
u32 specialized_member_class(Sema* s, u32 cls, u32 inst);
QualType enumerator_type(Sema* s, u32 enumeration, u32 inst);
// Inside a template: what is declared there depends on its parameters.
bool decl_is_dependent(const Sema* s, u32 decl);
// Whether a local variable or parameter of a template has a type that depends on none of its parameters.
bool local_of_fixed_type(Sema* s, u32 decl, u32 depth);
// "false", "'\0'" or a constant number variable of value 0: a null pointer constant, as clang-cl has it (sema_expr.cpp).
bool zero_constant(Sema* s, const Node& n);
// Whether two explicit specializations of one class template have the same arguments (false if not certain).
bool same_explicit_specialization(Sema* s, u32 a, u32 b);
// The type written as a type-id in tokens [first, end): decl-specifiers and an abstract declarator.
QualType read_type_id(Sema* s, u32 first, u32 end, Env env);
// The function type a captureless lambda's closure type converts to a pointer to; 0 if not known.
QualType closure_function_type(Sema* s, QualType closure);  // (never noexcept: lambda_noexcept says that)
QualType closure_pointed_function(Sema* s, QualType closure);  // the same, noexcept where the lambda says "noexcept"
int closure_noexcept(Sema* s, QualType closure);  // the same of a closure's type, a condition worked out where it depends on no "auto" parameter
int lambda_noexcept(Sema* s, u32 lambda);  // whether it is declared noexcept: 1, 0, or -1 for a condition
QualType std_list_element(Sema* s, QualType type);
Expr list_element(Sema* s, const Expr& list);  // the one initializer of a list, "{x}", as an argument itself
bool is_character(const Type& c);
int lambda_generic(Sema* s, u32 lambda, u32 env);
bool lambda_is_mutable(Sema* s, u32 lambda);
int closure_converts(Sema* s, QualType closure, QualType to);
int closure_base_converts(Sema* s, QualType cls, QualType to, u32 depth);
// Whether an object of `type`, a capture of a closure, ends with one of no size: *ends, left as it is where `type` is of no class type.
void capture_ends_empty(Sema* s, QualType type, bool* ends);
// Whether the tokens [first, end) are exactly the name of a class template, with no arguments
// ("TStringView" in "TStringView(Range)", whose arguments are deduced): its key, and the instance
// it is a member of.
bool read_class_template_name(Sema* s, u32 first, u32 end, Env env, u32* key, u32* owner);
// The type a name at *pos stands for, with its qualifiers and template arguments.
QualType read_type_name_at(Sema* s, u32* pos, u32 end, Env env);
// Whether a value written for class template `tmpl` is certainly none of its parameter's values.
bool template_value_refused(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count);
// A type that is no class, whatever template arguments there are: a built-in one, a pointer, an enum.
bool certainly_no_class(Sema* s, QualType type);
// Whether `type` is one that cannot be: an array of references, a pointer to a reference, a function that returns one, and their like.
bool cannot_be_formed(Sema* s, QualType type);
// Whether instance `inst` is of a class template that is never defined and has no specialization.
bool instance_of_no_definition(Sema* s, u32 inst);

// What is written before the last "::" of a qualified name, in tokens [first, end): a namespace
// (*is_namespace) or a type. False with *why if it is neither or is not known.
bool read_qualifier(Sema* s, u32 first, u32 end, Env env, QualType* type, bool* is_namespace, Why* why);
// A name that may be a template's, for a template template argument: true with *tmpl the
// template's key and *parent the instance it is a member of if the tokens are exactly that.
bool read_template_name(Sema* s, u32 first, u32 end, Env env, u32* tmpl, u32* parent);
// The value of alignas / __declspec(align) / __attribute__((aligned)) among [first, end), or 0.
// *why is set if there is an alignas whose operand could not be evaluated.
u32 read_align_attributes(Sema* s, u32 first, u32 end, Env env, bool* no_unique_address, Why* why);
inline const DeclSyntax* syntax_or_null(const Sema* s, u32 decl) { return decl < s->p->syntax.count ? &s->p->syntax.data[decl] : nullptr; }
inline constexpr u32 kNonnullAll = 1u << 30;     // every pointer parameter
inline constexpr u32 kNonnullResult = 1u << 31;  // "returns_nonnull"
u32 nonnull_of(Sema* s, u32 decl);
void check_enum_mix(Sema* s, u32 at, const Expr& left, const Expr& right, bool compares, bool conditional);
bool in_main_file(const Sema* s, u32 tok);  // whether the token stands in the file compiled; true where that is not known
// Where the attributes written before the token `key` begin ("__declspec(align(16))", "alignas(16)").
u32 leading_attributes(const Sema* s, u32 key);
// The token after a type's name written at `tok`: its qualifiers, components and template arguments.
u32 written_name_end(const Sema* s, u32 tok);
// Whether two types are the same, where an Unresolved part counts as the same when it is written
// with the same tokens naming the same declarations.
bool same_type_as_written(Sema* s, QualType a, QualType b, u32 depth);

// ---- templates (sema_template.cpp) ----------------------------------------------------------

void templates_begin(Sema* s);
// The first declaration of the template `decl` declares: what stands for the template.
u32 template_key(Sema* s, u32 decl);
// The newest declaration of function template `tmpl`, the one whose instances every use of its name as a value shares.
u32 newest_declaration(Sema* s, u32 tmpl);
// The operator a name of kNameOperatorTok stands for, as written after "operator": "+=", "[]"; nullptr
// for one not followed.
const char* operator_spelling(Tok tok);
// The template a class (the class a template declares, its injected name, or a specialization)
// belongs to, or 0.
u32 template_of_class(Sema* s, u32 class_decl);
// The template parameters a template declaration, or a specialization, declares, in order.
u32 template_params(const Sema* s, u32 decl, u32* out, u32 cap);
// The declaration of template `tmpl` that defines it, whose parameters its members are written with; `tmpl` itself where none does.
u32 template_definition(const Sema* s, u32 tmpl);
// Whether template `tmpl`'s parameter `param`, its `index`th, has a default argument on any of the template's declarations.
bool template_param_has_default(Sema* s, u32 tmpl, u32 param, u32 index);
// The rules of a template's declaration, a specialization's and a member's definition outside it that need only what is written.
void check_template_declaration(Sema* s, u32 decl);
inline bool is_template_param(DeclKind kind) {
    return kind == DeclKind::TemplateTypeParam || kind == DeclKind::TemplateValueParam || kind == DeclKind::TemplateTemplateParam;
}
// The argument a template parameter stands for in `inst`. False if it has none there. Inside a
// pack expansion that is being read, a pack stands for the element being read.
bool find_binding(Sema* s, u32 inst, u32 param, TArg* out);
// The same, but a pack is always the whole pack: for sizeof...(Ts).
bool find_whole_binding(Sema* s, u32 inst, u32 param, TArg* out);
// The instance, among `inst` and those around it, that a declaration belongs to: the innermost
// one whose definition the declaration is written inside; 0 for a declaration outside every
// template. *outside is set if the declaration is inside a template that none of them
// instantiates: it has to be found again, in the instance.
u32 owner_inst(Sema* s, u32 decl, u32 inst, bool* outside);
// The instance of a generic lambda's body, inside `inst`, for the call whose types pack_subs has bound, made if it is
// not there; `decl` is something the body declares. 0 if no generic lambda is around it.
u32 lambda_call_instance(Sema* s, u32 decl, u32 inst);
// The lambdas whose bodies token `tok` is in, outermost first, into out[kMaxLambdaDepth]: how many.
u32 lambdas_around(Sema* s, u32 tok, u32* out);
// The instance the lambda at Node `lambda` is written in: `inst`, or in generic lambdas that of the body around it for the call being typed.
u32 lambda_written_inst(Sema* s, u32 lambda, u32 inst);
// The arguments between "<" at `less` and its ">", as written and read in `env`, appended to
// `out`: a pack expansion of a known pack is expanded. False with *why if they cannot be read.
bool read_template_args(Sema* s, u32 less, Env env, Array<TArg>* out, Why* why);
// The type "template<arguments>" names: a class template's specialization, or what an alias
// template stands for. `parent` is the instance the template is a member of.
QualType apply_template(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count, u32 tok);
// The arguments written for a template template parameter's template, then the defaults its own parameters declare for the ones left out.
bool ttp_default_args(Sema* s, u32 ttp, u32 inst, const TArg* args, u32 count, Array<TArg>* out);
// Chooses the definition of a class template's specialization: the template's or one of its
// specializations'. False with *why if there is none or it cannot be told.
bool inst_complete(Sema* s, u32 inst, Why* why);
// The definition of a record type (declaration, instance) and the instance its members are read in.
bool class_pattern(Sema* s, u32 decl, u32 inst, u32* def, u32* member_inst, Why* why);
// Whether the type is, or is an array of, a class the translation unit never defines.
bool never_defined_class(Sema* s, QualType type);
void report_ambiguous_class(Sema* s, const Type& c, u32 tok);
// Whether "sizeof(type)", or with `align` "alignof(type)", is certainly ill-formed in C++: void, a function, an array of unknown bound or a
// class never defined, or a reference to one.
bool type_has_no_size(Sema* s, QualType type, bool align);
// Whether the expression at `node` is a variable's name, "extern int a[];", which another declaration may give its bound.
bool variable_with_bound_elsewhere(const Parser* p, u32 node);
// A class written "template <> struct A<int>": a specialization with no parameters of its own,
// outside every template.
bool is_explicit_specialization(const Sema* s, u32 class_decl);
// Whether the class `decl` is declared with template parameters of its own.
bool has_own_params(const Sema* s, u32 decl);
// Whether class `class_decl` is a partial specialization for the template's own parameters, "template <class T> struct A<T> {};".
bool specializes_nothing(Sema* s, u32 class_decl);
// Whether the expression is a function's name and no more, "f" or "(f)": no number a constant could be.
bool names_a_function(const Sema* s, u32 node);
// A class template only ever declared, and defined by its partial specializations, lends the
// first of those's scope to "A<T>::" qualifiers, so members defined outside any of them are
// placed there. For that partial specialization: the template's own class. Else 0.
u32 scope_lent_by(const Sema* s, u32 class_decl);
// The instance of an explicit specialization's class, or 0.
u32 specialization_inst(Sema* s, u32 class_decl);
// An instance for reading a function template's body with the template arguments a call
// writes: its parameters after those have no argument. Shared where the arguments are all known
// (shared_temp_inst).
u32 function_template_inst(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count);
// The arguments of function template `tmpl` (a member of instance `parent`, or 0) for a call
// with these arguments, after any that are written: 1 with *inst an instance for reading the
// function's declaration with them, 0 if the template cannot take the call (too few or too
// many arguments, a parameter that cannot be deduced, a substitution failure), -1 if that is
// not decided here.
int deduce_call(Sema* s, u32 tmpl, u32 parent, const TArg* written, u32 written_count, const Expr* args, u32 argc, u32* inst);
// The same, each answer kept (sema_overload.cpp): for calls, where the same one is asked again and again.
int deduce_call_remembered(Sema* s, u32 decl, u32 inst, const TArg* written, u32 written_count, const Expr* args, u32 argc, u32* made);
// For deduce_call's `argc`: the function's address is taken with its arguments written, "&f<A>".
// deduce_call's argc where a function's address is taken: nothing is deduced from a call. With
// args, args[0].type is the function type the address is given to, which deduces too.
enum : u32 { kDeduceAddress = 0xFFFFFFFFu };
// The most arguments a call or an initializer may have and still be resolved.
enum : u32 { kMaxListElems = 64 };  // of a list in braces given as an argument, the most initializers whose types are recorded (Expr::list_elems)
enum : u32 { kMaxCallArgs = 256 };
enum : u32 { kMaxLambdaDepth = 16 };  // lambdas written inside one another, as deep as a body is typed
// Which of two function templates is the more specialized for a call with `argc` arguments, by
// whether each one's parameter types can be deduced from the other's: -1 if `a` is, 1 if `b`
// is, 0 if neither or both. For templates outside every class template. `swap`: of two
// operators, one tried with its operands swapped, so each parameter is set against the other's
// other one.
int function_template_order(Sema* s, u32 a, u32 b, u32 argc, bool swap = false);
// The type of the function that the function template `tmpl` makes, read in the instance `inst` of its class.
QualType templated_type(Sema* s, u32 tmpl, u32 inst);
int function_template_order_in(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst, u32 argc);
// A template that a call of an object may mean: the call operator of a generic lambda, `closure` its type, or else the member template `tmpl`
// of the class in instance `inst`.
struct CallTemplate {
    QualType closure;
    u32 tmpl;
    u32 inst;
};
UC_ASSERT_PLAIN_DATA(CallTemplate);
// The same of two of these; of two alike, the more constrained.
int call_template_order(Sema* s, const CallTemplate& a, const CallTemplate& b, u32 argc);
void lambda_clauses(Sema* s, u32 lambda, u32* out);
// `type`, of a parameter of a lambda, with `named` for the "auto" in it.
QualType with_auto_named(Sema* s, QualType type, QualType named, u32 depth);
// Which of the function templates `a` and `b` is the more specialized where a function's address is taken: by the whole types of their
// functions, what they return too, [temp.deduct.partial]/3, and then by their constraints. -1 for `a`, 1 for `b`, 0 where neither is.
int function_address_order(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst, u32 argc);
// The same of a member function template of class `cls`, in the instance `member_inst`, and one that is no member: `argc` counts the
// object, which the member takes as a first parameter. `swap`: as above.
int member_beside_free_order(Sema* s, u32 member, u32 member_inst, QualType cls, u32 free, u32 free_inst, u32 argc, bool swap = false, bool* apart = nullptr);
void convert_concept_arg(Sema* s, u32 decl, u32 param, TArg* args, u32 i);
// The word that ends type template parameter `param`'s constraint, the concept's name ("Col" of
// "Col... Ts", "integral" of "std::integral T", "sentinel_for" of "sentinel_for<It> S"); 0 for
// "class" and "typename", and for other parameters. `args`, `args_end`: the tokens of the
// arguments given the concept, from its "<" to after its ">" (0 and 0 where there are none).
u32 param_constraint_word(const Sema* s, u32 param, u32* args = nullptr, u32* args_end = nullptr);
// Of two function templates alike but for their constraints, where only one has any: -1 if it
// is `a`, 1 if `b` ([temp.func.order]: it is the more constrained). 0 otherwise, or where both
// have constraints (which subsumes which is not worked out).
int function_template_constraint_order(Sema* s, u32 a, u32 b, u32 argc, u32 a_inst = 0, u32 b_inst = 0);
// Whether the first `argc` parameters of two function templates are each deduced from the other's, and refer alike.
bool function_templates_alike(Sema* s, u32 a, u32 b, u32 argc, u32 a_inst = 0, u32 b_inst = 0);
// Whether two function templates are certainly as specialized as each other for a call with
// `argc` arguments: each deducible from the other, and neither more constrained.
bool matches_by_pack(Sema* s, u32 decl, u32 first, const TArg* binds, u32 count);
bool function_templates_surely_tied(Sema* s, u32 a, u32 b, u32 argc);
// The same of two member templates whose parameters name what their class templates do, "f(const A&, T)", each read in the instance
// (`a_inst`, `b_inst`) it is a member of.
bool member_templates_surely_tied(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst, u32 argc);
bool function_ends_in_pack(Sema* s, u32 tmpl);
// Whether the first `argc` parameters of function template `tmpl` name no parameter but its own: none of the class template it is a
// member of. (`beside`: another of the same class. A parameter that both have the same is no matter then, "h(const F<U>&, T)" of two friends.)
bool names_own_parameters_alone(Sema* s, u32 tmpl, u32 argc, u32 beside = 0);
// Whether function templates `a` and `b` look like two declarations of one template: in one
// scope, with as many template parameters and function parameters, each one's parameter types
// deducible from the other's, and no constraint on either. Two that a call finds both viable
// and that pass this are one template, or the call would be ambiguous.
bool function_template_again(Sema* s, u32 a, u32 b);
int template_hides_brought(Sema* s, u32 own, u32 own_inst, u32 brought, u32 inst);
// Whether conversion function template `own` of a class hides `brought`, one of its base's.
bool conversion_template_hides(Sema* s, u32 own, u32 own_inst, u32 brought, u32 inst);
// Which of two conversion function templates is the more specialized, by what they convert to: -1 `a`, 1 `b`, 0 neither.
int conversion_template_order(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst);
// Whether a conversion function template converts to its own parameter, "operator T", "operator const T&": T takes any qualifiers.
bool converts_to_any(Sema* s, u32 tmpl, u32 inst);
// Whether two functions, or two function templates, certainly take parameters of the same types, whatever they return and whatever object
// they are called on.
bool takes_alike(Sema* s, u32 a, u32 a_inst, u32 b, u32 b_inst);
bool qualifiers_hide(u32 own, u32 brought, bool one_static);
// Whether they are certainly one template, so that defining both is a redefinition.
bool function_template_redefined(Sema* s, u32 a, u32 b);
// Whether two function templates are written alike, but for the names of their parameters, and so are the same one. No type is read.
bool function_template_written_again(Sema* s, u32 a, u32 b);
// The same of `a` and `b`, two functions or two static data members defined outside one class template, "C<T>::f" and "C<U>::f".
bool class_template_member_redefined(Sema* s, u32 a, u32 b);
bool defines_primary_member(Sema* s, u32 decl);
// The template arguments of the qualifier of a member defined outside its class, "C<A, B>::f": the token after its '<' and its
// '>'. False if the qualifier has none.
bool qualifier_args(Sema* s, u32 member, u32* first, u32* end);
// Whether a member defined outside its class is of the class template itself, "C<T, N>::f", each argument a template parameter.
bool qualifier_is_primary(Sema* s, u32 member);
// Whether function templates `a` and `b` declare alike template parameters (sema_expr.cpp).
bool same_template_params(Sema* s, u32 a, u32 b);
// The value of a variable template's specialization.
bool variable_template_value(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count, Value* out, Why* why);
// The specialization of the variable template `tmpl` for the arguments: the variable's
// declaration it is made from, and its instance.
bool variable_template_instance(Sema* s, u32 tmpl, u32 parent, const TArg* args, u32 count, u32* pattern, u32* inst_out, Why* why);

enum class Found : u8 { No, Yes, Unknown };
// Notes that the class template instance `inst`, of the class `decl`, is instantiated by what the code does with it: its static_asserts
// are to hold. (Not what only debug information looks into, "Y<int>* y;": nothing instantiates that Y<int>, nor the types of its members.)
inline void needs_whole(Sema* s, u32 decl, u32 inst) {
    u32* last = &s->looked_into_last[inst & (kLookedInto - 1)];
    if (*last == inst || s->deducing != 0 || s->describing) return;  // (or 0, for a class that is no template's)
    *last = inst;
    s->looked_into.push(Entity{decl, inst});
}
// The same of an instance of which a type names a member: its definition is made, though no object of it is.
inline void names_member_of(Sema* s, u32 decl, u32 inst) {
    u32* last = &s->named_from_last[inst & (kLookedInto - 1)];
    if (*last == inst || s->deducing != 0 || s->describing) return;
    *last = inst;
    s->named_from.push(Entity{decl, inst});
}
// The member `fn` of a class template, one of Sema::virtual_asked, in the class's instance `inst` (sema_members.cpp).
void check_instance_override(Sema* s, u32 fn, u32 inst);
// A member `name` of a class, looked for in its definition and then in its bases. With Yes,
// *decl is the latest declaration of the name and *member_inst the instance it is in.
Found lookup_in_class(Sema* s, u32 class_decl, u32 inst, u32 name, u32* decl, u32* member_inst, Why* why, u32 depth);
// The type of the lambda whose operator() is the one that class `type` has: `type` itself, or a base of it where no other
// operator() is found. 0 if there is none.
QualType closure_called_by(Sema* s, QualType type);
// Whether the lookup of a member `name` in a class is certainly ambiguous, [class.member.lookup]: it is declared in two of
// the class's base subobjects, neither hiding the other, and the declarations differ or are of a member that is not static.
bool member_in_unrelated_bases(Sema* s, u32 class_decl, u32 inst, u32 name);
void through_using(Sema* s, u32* decl, u32* inst);
// A using-declaration in a class naming a member function of a base, "using FBase::Get;": that
// function, where the base declares one of that name. True with *decl unchanged if `*decl` is
// no such using-declaration; false if it is one whose function is not decided here.
bool using_member_function(Sema* s, u32* decl, u32* inst);
// Whether the functions that the using-declaration `decl` brings are all non-static and no templates: none has a value of its own, "a.f;".
bool brought_functions_need_object(Sema* s, u32 decl, u32 inst);
// The same, whichever of the base's functions of that name it finds first (for the set of them
// a pointer is chosen from): false if the base declares no function of that name.
bool using_base_function(Sema* s, u32* decl, u32* inst);
u32 using_qualifier_start(const Sema* s, u32 tok);  // where the qualifier of a using-declaration's name at `tok` begins, or `tok`
// A name that the classes around `env.of` inherit: looked for in their bases, as they are in `env.inst`.
Found lookup_inherited(Sema* s, Env env, u32 name, u32* decl, u32* member_inst, Why* why);
// Whether "Q::name" at `name_tok`, of a namespace, class or enumeration Q that is known whole, names nothing there.
bool qualified_name_missing(Sema* s, u32 name_tok);
// Whether the class or a base of it has "using enum E;", or might: names that lookup in it does not find.
bool class_uses_enum(Sema* s, Entity cls, u32 depth);
// "__super::name" in a member of a class: what each of the class's own bases has of that name, at most `cap`, in `found`. As MSVC has
// it, overload resolution chooses among the functions of them all.
constexpr u32 kMostSuperBases = 16;
bool super_bases(Sema* s, Env env, const BaseSpec** bases, u32* count, Why* why);  // those bases
// The bases of class `def`, a template as it is written, that do not depend on the template's parameters: how many, up to `cap`.
u32 independent_bases(Sema* s, u32 def, BaseSpec* out, u32 cap);
// Looks the names in Parser::outside_names up in the bases of their classes, and has the tokens and nodes name what is found there.
void find_base_names(Sema* s);
Found lookup_super(Sema* s, Env env, u32 name, Entity* found, u32 cap, u32* count, Why* why);
// The functions named `name` that the qualified name at `name_tok`, "foo::f", finds where "foo" is a namespace: the latest
// declaration in each namespace that has one, to `out`, and how many. 0 if "foo" is none, or if `first`, which the parser found, is
// not among them.
constexpr u32 kMostNamespaces = 32;
u32 qualified_functions(Sema* s, u32 name_tok, u32 name, u32 first, u32* out);
// Whether using-declaration `decl` is a pack, "using Bases::f...;".
bool using_is_pack(const Sema* s, u32 decl);
// The chains of declarations that make up what a function's name stands for, `decl` what was found and `place` where the
// name is (see name_place): a head for each scope, the ones using-declarations name among them. Walk a head by prev_named, taking
// the declarations of its scope. How many, 0 where `decl` is no member of a namespace or a class. Of a namespace only what is
// declared before `place`, unless that is 0: a function's name used as a value is no call, and nothing declared after it is meant.
// As function_chains of the class functions found as `decl` of instance `inst`: what the using-declarations there bring from bases too,
// each with the instance of its class. 0 where that is not told.
u32 member_chains(Sema* s, u32 decl, u32 inst, u32* heads, u32* insts);
u32 named_chains(Sema* s, u32 decl, u32 inst, u32 place, u32* heads, u32* insts);  // the one of the two that `decl` calls for
// Whether `x`, one of the chain heads[head] of those a class's name stands for (named_chains), is hidden by a function that a class
// whose using-declaration brings it declares itself, [namespace.udecl]/14: a static one hides one that is not, and the other way about.
bool chain_hides(Sema* s, const u32* heads, const u32* insts, u32 head, u32 x);
u32 function_chains(Sema* s, u32 decl, u32 place, u32* heads);
// The function or function template that `decl` names where it is a using-declaration of a namespace or a block, "using N::f;", perhaps
// through another. 0 where it is anything else; brings_functions says whether there is one.
u32 brought_function(const Parser* p, u32 decl);
bool brings_functions(const Parser* p, u32 decl);
// Where the name of `n` is, for function_chains: its token, with kPlaceUnqualified where it is not qualified, "A::f". 0 for a member's, "x.f".
constexpr u32 kPlaceUnqualified = 1u << 31;
inline u32 name_place(const Node& n) { return n.kind == NodeKind::Member ? 0 : n.extra != 0 && n.extra != n.tok ? n.tok : n.tok | kPlaceUnqualified; }
// Whether `decl` is a member of an explicit specialization of a class template, and the declaration `of` is not in that one.
// The parser looks in every specialization of the template that a class inherits from, "struct D : A<char> { type x; };", so
// that a name it found there may be another specialization's: it is to be looked up again in the bases as they are.
bool in_other_specialization(const Sema* s, u32 decl, u32 of);
// The template parameter packs named in tokens [first, end) that have arguments in `env`: their
// declarations in `out`, and the number of elements they agree on in *count. False if a pack
// there has no argument, the counts differ, or there is none.
bool find_packs(Sema* s, u32 first, u32 end, Env env, u32* out, u32 cap, u32* found, u32* count);
// The same for a base-specifier "pattern...": not counting a pack that an expansion inside the
// pattern opens, "FlatTupleElemBase<FlatTuple<T...>, Idx>...".
bool find_base_packs(Sema* s, u32 first, u32 end, Env env, u32* out, u32 cap, u32* found, u32* count);
// Makes element `index` of each of those packs what the pack's name stands for, until pack_end.
void pack_begin(Sema* s, const u32* packs, u32 found, Env env, u32 index);
void pack_end(Sema* s, u32 found);
// For a lambda written in "pattern..." whose body is generated later, where the expansion is not:
// binds the template packs it names to element `index` of them. How many, for pack_end.
u32 element_packs_begin(Sema* s, u32 lambda, Env env, u32 index);
// Whether each of `packs` is bound to arguments that end with another pack's expansion, "X..." given to an alias's "A...", and to as many
// before it (*leading). forwarded_begin then has each stand for that expansion's pattern, until pack_end.
bool packs_forwarded(Sema* s, const u32* packs, u32 found, Env env, u32* leading);
void forwarded_begin(Sema* s, const u32* packs, u32 found, Env env);
// The elements of packs being expanded, put aside while another declaration's initializer is
// read: it is not in that expansion, and expands the packs it names itself. packs_aside_end puts
// them back.
struct PacksAside {
    Temp temp;
    PackSub* subs;
    u32 count;
};
UC_ASSERT_PLAIN_DATA(PacksAside);
PacksAside packs_aside_begin(Sema* s);
void packs_aside_end(Sema* s, const PacksAside& aside);

inline u32 pack_first(const TArg& a) { return static_cast<u32>(a.value >> 32); }
inline u32 pack_count(const TArg& a) { return static_cast<u32>(a.value); }
bool args_equal(const Sema* s, const TArg* a, u32 na, const TArg* b, u32 nb);
// args_equal by the types the arguments mean, however each is written.
bool same_args(Sema* s, const TArg* a, u32 na, const TArg* b, u32 nb);
bool arg_is_dependent(const Sema* s, const TArg& a);

// ---- classes (sema_layout.cpp) --------------------------------------------------------------

// How many objects of type `element`, an aggregate, the clauses from `first` make, braces left out, "T a[] = {1, 2, 3, 4};".
// False where that is not told.
bool count_initialized(Sema* s, u32 first, Env env, QualType element, u64* count);

const RecordLayout* layout_of(Sema* s, u32 class_decl, u32 inst, Why* why);
const RecordLayout* layout_of_base(Sema* s, const BasePlace& base);  // (a lambda's closure among them)
// The alignment a field of type `t` requires whatever "#pragma pack" says (an alignment attribute on
// its typedef or class, or what a closure's captures require), 0 if none; ~0u if not known yet.
u32 sema_required_align(Sema* s, QualType t);
// The alignment an attribute on a typedef gives the type, or 0.
u32 sema_typedef_align(Sema* s, QualType t);
u32 enum_written_align(Sema* s, u32 decl, u32 inst, Why* why);  // what "enum __declspec(align(16)) E" writes, 0 if nothing
// Whether `target` is certainly no base of class `cls`, nor one of theirs (sema_expr.cpp).
bool certainly_not_a_base(Sema* s, u32 cls, u32 target, u32 depth);
// Whether the field `decl`, named "S::field" for its value, has no object of S there (sema_expr.cpp).
bool field_of_no_object(Typer* t, u32 decl);
// The direct bases of a class in an instance: its definition's base clause, read once.
bool class_bases(Sema* s, u32 def, u32 inst, const BaseSpec** out, u32* count, Why* why);
// The type conversion function `fn` converts to, read in `inst`: what is written after
// "operator". 0 if `fn` is not written that way.
QualType conversion_target(Sema* s, u32 fn, u32 inst);
// The conversion function "operator T" written at `op_tok` names, of class `cls` or of a base:
// the one to the type written. *none is set where the class and its bases certainly have none to it.
bool conversion_written(Sema* s, Env env, u32 op_tok, Entity cls, u32* decl, u32* inst, bool* none = nullptr);
// kFactVirtual and kFactOverrides of member function `fn`, as declared in its class, in the
// class's instance: virtual if it says so or if it overrides a virtual function of a base.
// *unknown is set if a base or a signature that could decide it is not known.
u8 function_facts(Sema* s, u32 fn, u32 inst, bool* unknown);
// Whether member function `fn` is static: it says so, or it is an allocation or deallocation function.
bool is_static_member(Sema* s, u32 fn);
struct Typer;
// Whether a type, or in a template the type of the value at `node`, is known and depends on no parameter (sema_statements.cpp).
bool depends_on_nothing(Sema* s, QualType type, u32 depth);
bool settled_value(Typer* t, u32 node, u32 depth);
// The functions named `name` that class definition `cls` declares itself: the first in Sema::member_fn_list, + 1, or 0.
u32 member_functions(Sema* s, u32 cls, u32 name);
// Adds to `out` the functions of the bases of class definition `cls` (in `inst`) that `fn` overrides.
void find_overridden(Sema* s, u32 cls, u32 inst, Entity fn, Array<Entity>* out, bool* unknown, u32 depth);
bool lacks_final_overrider(Sema* s, u32 cls);
// The same for a member of a class template, whose bases are not laid out: those written without its parameters are
// looked in, and `*unknown` is set where there is another.
void find_overridden_of_templated(Sema* s, Entity fn, Array<Entity>* out, bool* unknown);
// Reports what is wrong with each declaration whatever it is used for (sema_members.cpp).
void check_declared(Sema* s);
void check_trait_operands(Sema* s);  // (sema_traits.cpp)
// The first declaration, node and token that the checks look at. With SemaOptions::source_files_only what comes from a precompiled header's image is
// not looked at: the compile that makes the header checks it.
inline u32 checks_begin(const Sema* s) { return s->options.source_files_only && s->p->looked_over > 1 ? s->p->looked_over : 1; }
inline u32 checks_begin_nodes(const Sema* s) { return checks_begin(s) > 1 ? s->p->looked_nodes : 1; }
inline u32 checks_begin_tokens(const Sema* s) { return checks_begin(s) > 1 ? s->p->looked_tokens : 0; }
// sema_statements.cpp
void check_statement_mistakes(Sema* s, u32 decl);
void check_instance_mistakes(Sema* s, u32 decl, u32 inst);
void check_call_mistakes(Sema* s, Typer* t, u32 function, u32 lambda, QualType called_as);
// Reports a class template named without its arguments among the tokens [first, last) of a qualified name, "TA::x", or of a type, "sizeof(TA)".
void check_name_qualified_by_template(Sema* s, u32 first, u32 last, u32 scope);
void check_type_names_template(Sema* s, u32 first, u32 end, u32 scope);
// Whether a value of type `type` is a number, an enumeration's, a pointer or an object: one that a function returning void cannot return.
bool is_scalar_value(Sema* s, QualType type);
// Whether an object of `type`, or an array of them, has a destructor that does something.
bool needs_destroying(Sema* s, QualType type);
void check_hidden_virtual(Sema* s, u32 decl);
void check_initializer_moves(Sema* s, u32 decl);
void check_const_variable_given_value(Sema* s, u32 decl);
// The bases from the class `type` down to `home` (a tag key), whose constructor of instance `inst` the class inherits by
// using-declarations: how many, in `path`. 0 if it does not, or they are more than `cap`.
u32 inherited_constructor_path(Sema* s, QualType type, u32 home, u32 inst, QualType* path, u32 cap);
// Whether an object of class `derived` certainly has more than one subobject of class `base` (a virtual base is one
// however often it is named): no conversion to it is unambiguous, [conv.ptr]/3.
bool base_is_repeated(Sema* s, Entity derived, Entity base);
// Whether the function `fn` in `inst` is a member of a base that an object of class `cls` has more than once, and that the class does not itself
// name as a base: a call of it does not say of which one.
bool member_of_repeated_base(Sema* s, Entity cls, u32 fn, u32 inst);
// Whether class `def` takes a base's constructors with a using-declaration.
bool class_inherits_constructors(Sema* s, u32 def);
// Whether `base` is among the bases class `derived` itself names.
bool is_direct_base(Sema* s, Entity derived, Entity base);
// Whether a class is certainly not converted to its base `base` from outside the classes.
bool base_conversion_barred(Sema* s, Entity derived, Entity base);
// Whether a base of the class, however far up, is private or protected, or the class has several that may be one twice.
bool bases_doubtful(Sema* s, Entity cls, u32 depth = 0);
// Whether converting `value` to `to` (with `direct`, by its explicit constructors too) takes some class for a base of it that is private
// or protected in it or in it more than once: itself, or as the argument of the constructor that makes the object. *from and *base are those.
bool base_given(Sema* s, const Expr& value, QualType to, bool direct, Entity* from, Entity* base, u32 depth = 0);
// Whether `base` is `derived` or one of its bases. False with *why set if it cannot be told.
bool is_base_of(Sema* s, Entity base, Entity derived, bool* result, Why* why, u32 depth);
// How many subobjects of class `base` an object of `derived` has, and whether one is reached through a virtual base. False where that is not known.
bool base_subobjects(Sema* s, Entity base, Entity derived, u32* count, bool* virtual_seen);
// Whether `base` is a virtual base of `derived`. False where the bases are not known, with `why` said.
bool is_virtual_base_of(Sema* s, Entity base, Entity derived, bool* result, Why* why, u32 depth);

// ---- constants (sema_const.cpp) -------------------------------------------------------------


// A string literal written as a template argument: the array of its characters, kept in
// Sema::const_cells, as a kArgObject. False if `node` is not a string literal this reads.
// (`suffixed`: also one with a suffix of the program's own, whose characters are what is wanted.)
bool string_arg(Sema* s, const Node& n, Env env, bool suffixed, TArg* out);
// The unit at `index` of the string `arg`, as string_arg made it.
bool string_arg_unit(Sema* s, const TArg& arg, u32 index, u64* out);
// "[] { return 4; }" as a template argument, a lambda that captures nothing and names no parameter of a template around it: the
// object of its closure type, as a kArgObject.
bool closure_value_arg(Sema* s, u32 node, Env env, TArg* out);
// What a lambda that is a template argument, written in `env`, returns: worked out, for closure_function_type.
void type_argument_lambda(Sema* s, u32 lambda, Env env);
bool lambda_pointer_arg(Sema* s, const TArg& closure, QualType pointer, TArg* out);
// A template argument that is an object (kArgObject), for a parameter of class type `record`:
// the object of that class its constexpr constructor makes from it, as a kArgObject.
bool object_arg(Sema* s, QualType record, const TArg& in, TArg* out);
// An object of a class that holds nothing, as a template argument: any one is the same constant.
bool empty_object_arg(Sema* s, QualType record, TArg* out);
// An expression written as a template argument that makes an object of a class ("V{3}",
// "TVariantName<0>()"): that object, kept in Sema::const_cells, as a kArgObject. False if
// constant evaluation does not make one.
bool object_value_arg(Sema* s, u32 node, Env env, TArg* out);
// The object of class `record` a list in braces (kArgBraced `in`) makes, by its constructor from the elements, as a
// kArgObject. False if an element is not a constant or the class takes them in no way followed here.
bool braced_object_arg(Sema* s, QualType record, const TArg& in, TArg* out);
// The bytes of an object of a class that constant evaluation made (a Value whose object is in
// Sema::const_cells), as `size` bytes of memory hold it. False if one of its members is one
// this does not write (a pointer that is not null, a floating-point number, a bit-field).
bool constant_object_bytes(Sema* s, const Value& object, u8* out, u64 size);
// The slots of an object in Sema::const_cells (a Value's `object`), one for each scalar in
// the order its bases, members and elements come, and how many there are. Null if `object`
// is not one kept there.
const Value* constant_object_slots(const Sema* s, u32 object, u32* length);
// Whether `v` is the address of a function that is not null: its `bits` are the function and its instance << 32.
bool constant_function_address(const Sema* s, const Value& v);
// What the address `v` in a constant object is of: a function or a variable (or a part of it), `decl` in `inst`, or the function a lambda
// converts to, by its `closure`. False if `v` is no such address.
bool constant_address_named(const Sema* s, const Value& v, u32* decl, u32* inst, QualType* closure);
// A pointer in such an object into a string literal's characters: where in the object it is,
// the characters (`unit` bytes each, with the zero that ends them) and the element it points at.
// (Or, where `function` is not 0, a pointer to that function, of instance `function_inst`.)
struct ConstString {
    u64 at;
    u64 element;
    u32 unit;
    Str bytes;
    u32 function;
    u32 function_inst;
    u32 variable;  // or the address of this variable `element` bytes on
    u32 variable_inst;  // (the instance it is of, or 0)
    QualType table;  // or the address of the `element`th table of virtual functions of this class (sema_vtables)
    QualType member;  // of a `function` that is a member: the type of the pointer to it
    QualType closure;  // or the address of the function that a lambda that captures nothing converts to: its closure's type,
    QualType pointer;  // and the type of the pointer
};
UC_ASSERT_PLAIN_DATA(ConstString);

// A step into an object: a member, or an element of an array.
struct PlaceStep {
    u64 index;
    u32 name;  // 0: an element
    u32 pad;
};
UC_ASSERT_PLAIN_DATA(PlaceStep);
enum : u32 { kMaxPlaceSteps = 16 };

// The steps from an object of `type` to the one of type `to` at `offset` in it, put in `steps` from *count on. False if there is
// none, or a base on the way is an instance of a class template (whose name is not followed here).
bool object_place_steps(Sema* s, QualType type, u64 offset, QualType to, PlaceStep* steps, u32* count);

// The bytes of an object (constant_object_bytes) that may hold addresses: each is put in `strings` (room for `cap`, characters copied to `keep`) with where it goes.
bool constant_object_image(Sema* s, const Value& object, u8* out, u64 size, Arena* keep, ConstString* strings, u32 cap, u32* count);
// A pointer `v` the evaluator made, given to a pointer of type `to`, that is a variable's
// address (or an element's or a member's in it): that address, in *out. False if it is not one.
bool constant_pointer_address(Sema* s, const Value& v, QualType to, ConstString* out);
// In what a kArgSubobject was written as, a node | its instance << 32: the node gives the place's address, "arr + 1", and does not name the
// place, "arr[1]".
constexpr u64 kWrittenAddress = u64{1} << 31;
// What the element or the member that kArgSubobject `arg` is holds, as a template's argument is read (eval_arg_node).
bool value_of_place(Sema* s, const TArg& arg, Value* out, Why* why);
// The address of a variable, or of a part of it, that the constant expression `node` read in `env`, a pointer of type `to`, gives.
bool constant_address_given(Sema* s, u32 node, Env env, QualType to, ConstString* out);
// The same of what `node` refers to, a function's result that is a reference or a cast to one; `to` is a pointer to its type.
bool constant_reference_given(Sema* s, u32 node, Env env, QualType to, ConstString* out);
// Pointer `v`, the value of the constant expression `node`, moved to the part of its object that the expression's type names where `to` is
// a pointer to void, which names none. False where that is not known.
bool constant_pointer_for_void(Sema* s, u32 node, Env env, QualType to, Value* v);
// The bytes of variable `decl` (of class type `type`, `size` bytes), where constant evaluation
// makes the object its initializer does: by a constexpr constructor, say. False if it does not.
// The pointers into string literals in it: up to `cap` of them in `strings`, their characters
// copied into `keep`, and *count how many.
bool constant_variable_image(Sema* s, u32 decl, u32 inst, QualType type, u8* out, u64 size, Arena* keep, ConstString* strings, u32 cap, u32* count,
                             bool run_time = false, bool* left = nullptr);  // (`run_time`: Eval::run_time; *left: a part of it has no value)
// The same for the object of class type `type` that expression or initializer `node` makes, read
// in `env`: "GetCapabilities<T>()", "MakeTuple(Funcs...)" given to a member of an aggregate.
bool constant_node_image(Sema* s, u32 node, Env env, QualType type, u8* out, u64 size, Arena* keep, ConstString* strings, u32 cap, u32* count);
// The value of a constant expression. False with *why if it cannot be evaluated: Dependent if
// that is because a template parameter has no argument.
bool eval_node(Sema* s, u32 node, Env env, Value* out, Why* why);
bool floating_at(Sema* s, u32 tok, double* out);
// The same for a template's argument, which may be a floating number too; `v` as the argument it is; and argument `in`, a
// floating number, as a parameter of type `type` holds it (false if either is no floating one).
bool eval_arg_node(Sema* s, u32 node, Env env, Value* out, Why* why);
bool may_be_narrow(const Parser* p, u32 node);     // whether a value that says no type may be of a small one
bool number_as(Sema* s, QualType type, Value* v);  // number *v as one of type `type`, which it says then; false if it is none
void note_lambdas_of_object(Sema* s, u32 object, Env env, u32 first, u32 end);
TArg arg_of_value(Sema* s, const Value& v);
bool floating_arg(Sema* s, QualType type, const TArg& in, TArg* out);
bool wide_arg(Sema* s, QualType type, const TArg& in, TArg* out);
bool number_fits(Sema* s, const Value& v, QualType type);
// Whether another function of the same scope, name and type differs from `decl` only in a "pass_object_size" parameter.
bool object_size_twin(Sema* s, u32 decl);
bool floating_type(const Sema* s, QualType t);
// What never_constant_node found: a variable read, a call or a division by zero; or only signed
// overflow or a shift too far, which Microsoft's mode folds in an unscoped enumeration.
constexpr u8 kNeverConstant = 1;
constexpr u8 kNeverArithmetic = 2;
// (A number cast past an enumeration's values: folded, as clang folds it, and refused where a constant expression is required.)
constexpr u8 kNeverEnum = 3;
// Whether the expression at `node` is certainly not a constant one; false where it is one and
// where this has no answer.
bool value_refused(Sema* s, u32 node, Env env, QualType want, u32 depth);  // whether an expression a template asks the value of certainly has none
u8 never_constant_node(Sema* s, u32 node, Env env, u32 followed = 0, bool* had = nullptr);  // *had: it gave a value
u8 never_constant_object(Sema* s, u32 node, QualType type, Env env);  // the same of the object of a class that `node` makes
// The same of the initializer of a constexpr number or (`pointer`) pointer that never_constant_node has no answer to: also one that is out
// of its array, reads an element of a variable, or is into a variable that lives only while its function runs.
enum class Answer : u8 { No, Yes, Unknown };
bool class_c_cannot_take(Sema* s, QualType type);  // sema_traits.cpp
// Whether the comparison operator `fn` of `inst`, declared "= default", is deleted ([class.compare.default]); or (`given`) the operator== that the
// defaulted operator<=> `fn` gives its class.
Answer comparison_deleted(Sema* s, u32 fn, u32 inst, bool given);
// The class, `type` or a base of it, whose defaulted operator<=> gives it an operator==; 0 if none does.
QualType given_equality_class(Sema* s, QualType type);
// Whether the operator `op` of two const objects of type `part` can be used in function `fn` of `inst`: 1 or 0, -1 if not told. *gives: its type.
// *by: the function that is called for it, an operator<=> where one stands for "op"; 0 if none is.
int part_compares(Sema* s, u32 fn, u32 inst, Tok op, QualType part, QualType* gives, u32* by = nullptr, u32* by_inst = nullptr);
bool never_constant_initializer(Sema* s, u32 node, Env env, bool pointer);
// Whether the function `fn` of instance `inst` is an immediate function: one written consteval, or a constexpr template's (or a class template's
// member) that calls an immediate function in what is no constant expression, "template <class T> constexpr int twice(T a) { return f(a) * 2; }"
// of a consteval f ([expr.const]).
bool is_immediate_function(Sema* s, u32 fn, u32 inst);
// The same of the lambda at `lambda`, in instance `inst`.
bool is_immediate_lambda(Sema* s, u32 lambda, u32 inst);
// Whether the number, enumerator or pointer that `node` gives is read from an object or an array that is not constexpr, "s.b" and "a[1]" (const or not):
// no constant expression, though its value may be known, so that a bound of an array takes it as an extension.
bool reads_runtime_object(Sema* s, u32 node, Env env, u32 depth = 0);
// Whether the expression calls a namespace's function that is not constexpr, so that it is
// certainly no constant.
bool calls_runtime_function(Sema* s, u32 node, Env env, u32 depth = 0);
// Whether evaluating the expression at `node`, or making an object of class `type` (0 if not one) from the initializer at
// `node`, certainly uses "new" and "delete" as no constant may: memory left, used after it is gone, or deleted wrongly.
bool misuses_heap(Sema* s, u32 node, QualType type, Env env);
// Whether the expression at `node` is written with numbers alone.
bool number_expression(Sema* s, u32 node);
// The same where a number is wanted, an array's bound or a bit-field's width: of an object of a class, what its conversion
// function that is not explicit gives.
bool eval_number_node(Sema* s, u32 node, Env env, Value* out, Why* why);
bool eval_number(Sema* s, u32 tok, Value* out);  // the number token `tok` alone
Expr number_type(Sema* s, u32 tok);              // and its type
// The same of a condition, "if constexpr (c)" or "noexcept(c)": a bool, of an object by its explicit conversion function too.
bool eval_truth_node(Sema* s, u32 node, Env env, Value* out, Why* why);
// The same of the condition of a function's "noexcept(condition)", which is no part of the requirement or the operand being judged that names
// the function.
bool eval_noexcept(Sema* s, u32 node, Env env, Value* out, Why* why);
// Whether one of the arguments written from the "<" at `less` certainly cannot be formed in env.
bool template_args_invalid(Sema* s, u32 less, Env env);

// Whether `name` is "__atomic_thread_fence", the fence a signal's handler in the same thread needs, or C11's name of one.
inline bool atomic_fence(Str name) {
    return str_eq(name, str_lit("__atomic_thread_fence")) || str_eq(name, str_lit("__c11_atomic_thread_fence")) || str_eq(name, str_lit("__atomic_signal_fence")) ||
           str_eq(name, str_lit("__c11_atomic_signal_fence"));
}

// Reports Parser::static_asserts[index] where it is false with the arguments of the instance `env` is in.
void check_instance_assert(Sema* s, u32 index, Env env);
// Whether field `field` is a bit-field with no name, which holds no value.
bool unnamed_bitfield(Sema* s, u32 field);
// What the default arguments a call of instance `inst` of `fn` with `argc` arguments uses name must be there.
void check_used_defaults(Sema* s, u32 fn, u32 inst, u32 argc);
void check_used_static(Sema* s, u32 var, u32 inst);
// The declaration and class instance a name node names, as a constant expression reads it.
bool resolve_name_node(Sema* s, u32 node, Env env, u32* decl, u32* inst);
u32 init_capture_source(const Parser* p, u32 decl);
bool capture_pack_count(Sema* s, u32 decl, Env env, u32* count);
// The same, of a variable or parameter of a class with one constexpr conversion function to a
// number: what that function gives.
bool eval_node_converted(Sema* s, u32 node, Env env, Value* out, Why* why);
// The number or the pointer of type `type` that the object of a class at `node` is converted to, "int n = Width{4};" by its conversion
// function: false if that is no constant, `node` is no object of a class, or "int n(Width{4});" would call another one, an explicit one.
bool eval_object_as(Sema* s, u32 node, Env env, QualType type, Value* out);
u32 operator_function_name(Sema* s, u32 tok);
bool object_arg_converted(Sema* s, const TArg& in, QualType to, TArg* out);
// "noexcept(e)": 1 if evaluating `operand` certainly throws nothing, 0 if it may throw, -1 if
// that is not told here. Read where `env` is, as a decltype's operand is.
int noexcept_operand(Sema* s, u32 operand, Env env);
int default_arguments_throw(Sema* s, u32 fn, u32 inst, u32 given);
// A function's exception specification: 1 for "noexcept" and "noexcept(true)", 0 for none (or
// "noexcept(false)"), -1 for a condition (see noexcept_condition).
int declared_noexcept(Sema* s, u32 fn);
// Whether `fn` says outright that it may throw: "noexcept(false)" or "throw(...)".
bool declared_may_throw(Sema* s, u32 fn);
bool function_never_throws(Sema* s, u32 fn, u32 inst);
// Whether constructor `fn` of instance `inst`, the class's own or an inherited one, makes an object of class `made` without throwing: 1, 0, or -1
// if not told.
int made_without_throwing(Sema* s, QualType made, u32 fn, u32 inst);
// Whether an operator delete of function type `ft` is a destroying one, [expr.delete]/10: it takes a std::destroying_delete_t after the object's
// address, and ends the object itself.
bool is_destroying_delete(Sema* s, const Type& ft);
// What operator delete of its own a class's objects are freed by, and what that is told after the address.
enum class ClassDeletes : u8 {
    None,  // the class has none: a global one
    One,
    Several,   // found in two of its bases, or two alike
    NoneFits,  // it has some, but each takes what "delete" does not give
    Untold,
};
struct ClassDelete {
    u32 fn;
    u32 inst;
    bool destroying;  // it ends the object too
    bool sized;
    QualType align_type;  // the type of the alignment it is told, 0 if it is not
};
UC_ASSERT_PLAIN_DATA(ClassDelete);
// The operator delete, or "delete[]" for an `array`, of class `type` (any other type has none) that frees what was not allocated with placement
// arguments, [expr.delete]/10. `destroying`: one that ends the object is taken too, and before any other.
ClassDeletes class_delete(Sema* s, QualType type, bool array, bool destroying, ClassDelete* out);
// The form of the program's operator delete that gives back the memory of a "new" of a `made` whose constructor throws, [expr.new]/28: of an
// allocation function that takes the size alone the one that "delete" calls, no destroying one, and of any other, or with placement
// arguments (`placed`), the one with the same parameters after the first. `allocator` is the function chosen, 0 for the implicit one, and then
// `is_array` says which. 1 if found, 0 if it is the global one that the language has without a declaration, -1 for none.
int matching_delete(Sema* s, QualType made, bool is_array, bool global, u32 allocator, u32 allocator_inst, bool placed, Entity* out);

// Whether the memory of a "new" by `allocator` is given back by the operator delete that "delete" calls.
bool allocation_takes_size_alone(Sema* s, u32 allocator, u32 allocator_inst, bool placed);
bool allocation_is_global(const Sema* s, u32 node);
bool declared_nothrow_spec(Sema* s, u32 fn);
bool nothrow_before(Sema* s, u32 decl, u32 inst, QualType type);  // whether a declaration before `decl`, of its scope and type, says so
bool noexcept_narrows(Sema* s, QualType from, QualType to);
// The concept that `decl` names: itself, or the concept a using-declaration brings in. 0 when
// it names no concept.
u32 named_concept(const Parser* p, u32 decl);
bool requirement_fails(Sema* s, u32 node, Env env);
u32 param_concept(const Sema* s, u32 param);
UnmetText unmet_of(Sema* s, u32 tmpl);
UnmetText unmet_of_class_at(Sema* s, u32 tok);
// Whether function `fn` is declared with an explicit object parameter, "f(this S self)".
bool has_explicit_object_param(const Parser* p, u32 fn);
// The Node of the condition of `fn`'s "noexcept(condition)", or 0.
u32 noexcept_condition(Sema* s, u32 fn);
int noexcept_in(Sema* s, u32 fn, u32 inst);
// Whether ending an object of type `type` certainly throws nothing and calls nothing that
// could: not a class, or a class whose destructor is trivial. False where not told.
bool ends_trivially(Sema* s, QualType type);
bool closure_is_plain(Sema* s, QualType closure);
// The number that any object of class `type` converts to by its constexpr conversion function, where the
// object is a variable or parameter that is not a constant and the function reads nothing of it
// ("if constexpr (v)" of a generic lambda's "auto v"; a program that reads it is ill-formed). `data_unread`: not told where it reads some.
bool any_object_as(Sema* s, QualType type, QualType to, Env env, Value* out, bool data_unread);
// Whether it is not 0.
bool object_condition(Sema* s, QualType type, QualType to, Env env, bool* value);
double number_double(const Sema* s, const Value& v);
int ending_throws(Sema* s, QualType type);
// Whether an object of type `type` is copied and moved by the plain copy (no constructor that
// could throw), and ended trivially. False where not told.
bool copies_trivially(Sema* s, QualType type);
// Whether a class of `type` is certainly copied, moved or destroyed by code of its own (or a member's or base's).
bool copied_or_ended_by_code(Sema* s, QualType type);
// Whether copying or moving an object of class `type` runs a constructor the program wrote, the class's own, a
// base's or a member's. False where not told, and for what is no class.
bool copies_by_constructor(Sema* s, QualType type);
// Whether a trait was asked about the trivial copies, moves or assignments of a class whose copies are not of the usual kinds, for
// which the answer (one for all copies of a class, one for all moves) may not be clang's.
bool unusual_copies_asked(Sema* s, u32 first);  // of those from `first` on
bool assigns_by_operator(Sema* s, QualType type);  // the same of assigning one, by an operator=
// Whether a const object of class `type` is copied, not only one that is not: false of "T(T&)".
bool copies_from_const(Sema* s, QualType type);
bool copied_from_nonconst(Sema* s, QualType type, bool assign);
bool returned_as_lvalue(Sema* s, QualType type);
// Whether class `type` is an aggregate, as __is_aggregate says. False where not told.
bool class_not_aggregate(Sema* s, QualType type);  // (certainly none)
// Whether an object of class `cls` would be made of `value`, which is of no class, by two of its constructors alike.
bool made_by_several(Sema* s, QualType cls, const Expr& value);
// Whether constructor `fn` (in `inst`), which class `made` inherits, is deleted in it for what else the class holds.
bool inherited_constructor_deleted(Sema* s, QualType made, u32 fn, u32 inst);
bool class_is_aggregate(Sema* s, QualType type);
// Whether the class `type` has a default constructor, its own or the one it is given, deleted or not; false if that is not known.
bool class_has_default_constructor(Sema* s, QualType type);
// A template argument that is the address of a function template's instance, "&f<A>", of a
// member function, "&C::f", or a constant holding one: *out a Value with kArgFunction. False if the node is neither.
bool function_address_arg(Sema* s, u32 node, Env env, TArg* out, u32 depth);
// Whether a Value is the address of a function, as the evaluator holds one: a pointer to a
// function, its bits the function's declaration and instance as a kArgFunction argument's.
bool is_function_address(const Sema* s, const Value& v);
// function_address_arg, for an address given to a pointer to a function of type `target`: a
// template's arguments not written are deduced from it.
// `to_pointer`: for a pointer to a function, which takes the static ones of a class's functions of a name.
bool function_address_to(Sema* s, u32 node, Env env, QualType target, TArg* out, u32 depth, bool to_pointer = false);
// A template argument that names functions of several types, a static member function's or a
// namespace's, "I::Free" of overloaded Frees: *out a Dependent with kArgOverloads. False if not.
// (`one_read`: the argument was read as one function already, which only those of other types beside it change.)
bool overloads_arg(Sema* s, u32 node, Env env, bool one_read, TArg* out);
bool read_one_arg(Sema* s, u32 first, u32 end, Env env, TArg* out, Why* why,
                  u32 given_node = 0);                           // a template argument, of the tokens or the expression `given_node`
bool default_as_written(Sema* s, u32 node, Env env, TArg* out);  // a template parameter's default that stands for a variable, a function or a member
// Of the functions a kArgOverloads argument names, the one of function type `target` (with `member` of the member functions that are not static), as a Value
// with kArgFunction. False if there is none of that type (*out a Dependent then) or if that is not
// told (*out unchanged).
bool overload_of_type(Sema* s, TArg set, QualType target, bool member, TArg* out);
// For a parameter declared "auto", which says no type: the one function that a kArgOverloads argument with template arguments written names. False if
// it is not one.
bool overload_alone(Sema* s, TArg set, TArg* out);
// The value as a number of the given integer type's width and sign.
Value value_convert(const Sema* s, Value v, QualType to);
// The value of an enumerator or constant variable in an instance.
bool decl_value(Sema* s, u32 decl, u32 inst, Value* out, Why* why);
// The same, where the value may also be floating (see sema_const.cpp).
bool decl_value_any(Sema* s, u32 decl, u32 inst, Value* out, Why* why);
bool enumerator_deprecated(Sema* s, u32 decl);  // "[[deprecated]]" or its like
// The value of a constant of a floating type.
bool decl_floating(Sema* s, u32 decl, u32 inst, double* out);
// Where what takes a default is written, for "__builtin_LINE()" and its kind in that default: the first token of the call whose callee is node
// `callee`; the closing brace of the list in braces at node `list`; and for an object made by no written constructor the class's name, or
// the default constructor that is declared "= default".
u32 call_begins(const Parser* p, u32 callee);
u32 closing_brace(const Sema* s, u32 list);
// The same kept as a node until it is asked for, in place of a token, and the token it is.
enum : u32 {
    kSiteList = 0x80000000u,   // a list in braces: its closing brace
    kSiteStart = 0x40000000u,  // an expression: its first token
};
u32 site_token(const Sema* s, u32 site);
// Whether what makes an object from the initializer at node `init` is where that begins, "= H(1)", "= {1}" or an argument "1"; else it is
// where the object's name is, or the type after "new", as for "h(1)" and "h{1}".
bool site_is_initializer(const Sema* s, u32 init);
u32 implicit_constructor_token(Sema* s, const RecordLayout& layout);
// The member `name` of the class `cls`: its declaration and the instance it is in.
bool class_member(Sema* s, QualType cls, Str name, u32* decl, u32* inst);
// std::source_location::__impl, which "__builtin_source_location()" points to; 0 if not declared.
QualType std_source_location_impl(Sema* s);
// For class type `self`: *declares if it declares an operator= of its own, and *can_move if it
// declares no copy constructor, move constructor or destructor, which is when a class that
// declares no operator= is given one that moves. False if the class cannot be read.
// (*declares only for a copy or a move assignment, one that takes the class itself. *templates
// if it declares any other operator=, a template or one that takes something else: the class
// is still given its copy and move assignments beside those, for an object of the class.)
bool template_takes_better(Sema* s, u32 function, const Expr* operands, QualType self, bool can_move);
bool assignment_members(Sema* s, QualType self, bool* declares, bool* can_move, bool* templates);
// Of sema_traits: whether the assignments the class is given are deleted: 0 neither, 1 the copy (the move may not be), 2 both
// (a member that is const or a reference), 3 the copy because the class declares a move and no copy, -1 not told.
int implicit_assignment_deleted(Sema* s, QualType self);
// Of sema_traits: whether the move constructor (with `assign`, the move assignment) that class `self` is given or declares "= default" is
// deleted for what its bases and members are; and whether `fn` is such a one. It is no candidate, [over.match.funcs]/8.
bool move_deleted_by_parts(Sema* s, QualType self, bool assign);
bool defaulted_move_deleted(Sema* s, u32 fn, u32 inst);
// Whether the class `self` declares no copy or move assignment and brings none in from a base, so is given its own beside
// whatever else it declares.
// The bases whose given assignments "using" brings in.
constexpr u32 kBroughtBases = 8;
struct BroughtBases {
    QualType types[kBroughtBases];
    bool moves[kBroughtBases];  // that base is given a move assignment too
    bool hidden[kBroughtBases];  // brought in by a "using" that is not public
    u32 count;
    bool declares_own;  // the class declares its copy or move assignment, so is given none
};
bool base_is_not_public(Sema* s, QualType derived, QualType base);
bool weighs_given_assignments(Sema* s, QualType self, bool* can_move, bool* templates, BroughtBases* brought);
// Whether std::is_constructible<cls, the type of `arg`> holds, as arg is an expression: 1 or 0, -1 if not decided.
// `let_end`: whether its destructor can be called is not asked, as of what "new" makes.
int class_constructible_from(Sema* s, QualType cls, const Expr& arg, bool let_end = false);
// std::strong_ordering and its kin, by name: the class <compare> declares, or 0.
QualType std_ordering(Sema* s, Str name);
// The value of the expression at `node` as a double, where it is a number the evaluator works out:
// an integer, or a floating one (which eval_node does not give).
bool eval_floating_node(Sema* s, u32 node, Env env, double* out);
// The quiet NaN "__builtin_nan(quoted)" gives, as a double's bits: its payload is the string read
// as C's strtoull with base 0 reads it ("" or "0x1"), in the low bits (a float's 29 bits up, so
// that it stays when the double becomes a float). False for a string that is not a number or a
// payload too wide.
// The payload of "__builtin_nan(\"0x1\")" and its kin: decimal, octal or hex, below the quiet bit.
bool nan_payload(Str quoted, bool f32, u64* payload);
bool quiet_nan_bits(Str quoted, bool f32, u64* bits);
// Whether expression `node` names a variable or parameter that is not const, or calls, assigns
// or increments: what __builtin_constant_p does not take for a constant.
bool names_changing(Sema* s, u32 node, u32 depth, bool in_call = false);
// GNU's "__builtin_choose_expr(c, a, b)" at `node`: a if the constant c is not zero, else b; 0
// where c is no constant.
u32 chosen_operand(Sema* s, u32 node, Env env);
// "_Generic(x, T: a, default: b)" at `node`, x of type `control` (see generic_operand_type): the expression of the
// association whose type is compatible with it, else default's; 0 if none. (Where a type is
// written for x, that one: `control` is not looked at.) (sema_const.cpp)
u32 generic_association(Sema* s, u32 node, QualType control, Env env);
void report_generic(Sema* s, u32 node, QualType control, Env env);
// The type _Generic takes its controlling expression `node` for (see generic_operand_type). 0 if
// it has none. (sema_expr.cpp)
QualType generic_control_type(Sema* s, u32 node, Env env);
// The type _Generic looks for where its operand is `e`: as a value, arrays and functions pointers,
// qualifiers gone but, in C++, those of a class. (sema_expr.cpp)
QualType generic_operand_type(Sema* s, const Expr& e);
// The type of `e` as a value: qualifiers gone, arrays and functions pointers. (sema_expr.cpp)
QualType lvalue_converted(Sema* s, const Expr& e);
inline i64 value_signed(Value v) {
    if (v.width >= 64) return static_cast<i64>(v.bits);
    return static_cast<i64>(static_cast<i32>(static_cast<u32>(v.bits)));
}
// The upper half of `v` as a 128-bit integer.
inline u64 high_half(Value v) {
    if (v.width == 128) return v.high;
    return !v.is_unsigned && value_signed(v) < 0 ? ~u64{0} : 0;
}
// Whether the numbers of two Values of one type are the same.
inline bool same_bits(const Value& a, const Value& b) { return a.bits == b.bits && (a.width != 128 && b.width != 128 ? true : high_half(a) == high_half(b)); }
// The 128-bit integer with those halves, of type `type`: held as any other 64-bit number where `low` and its sign say it all.
inline Value wide_number(u64 low, u64 high, bool is_unsigned, QualType type) {
    Value v = {};
    v.bits = low;
    v.is_unsigned = is_unsigned;
    v.type = type;
    v.width = high == (!is_unsigned && static_cast<i64>(low) < 0 ? ~u64{0} : 0) ? 64 : 128;
    if (v.width == 128) v.high = high;
    return v;
}
bool builtin_is_integer(Builtin b);
// Whether `type` is "unsigned __int128" or an enumeration held as one: a number of it that 64 bits say is not negative.
bool holds_uint128(const Sema* s, QualType type);
bool builtin_is_signed(Builtin b);
u32 builtin_size(Builtin b);

// ---- expressions (sema_expr.cpp) ------------------------------------------------------------

enum : u8 { kPrvalue = 0, kLvalue = 1, kXvalue = 2 };

// address_set of an argument that names overloaded functions not settled yet: it deduces nothing, and takes the parameter it is given to.
constexpr u32 kUnsettledSet = 0xFFFFFFFFu;
// address_set of an argument that names overloaded functions: Sema::type_lists holds at `address_inst` how many, then the pointer to each.
constexpr u32 kFunctionSet = 0xFFFFFFFEu;

// A rare part of a function that recurses deeply, kept apart so that its locals are not in each of the function's frames.
#if defined(_MSC_VER) && !defined(__clang__)
#define UC_OUT_OF_LINE __declspec(noinline)
#else
#define UC_OUT_OF_LINE __attribute__((noinline))
#endif

// Where the stack is: the frame's own address (a local's may be elsewhere, where AddressSanitizer keeps it).
#if defined(_MSC_VER) && !defined(__clang__)
#define UC_STACK_HERE() static_cast<u64>(reinterpret_cast<uintptr_t>(_AddressOfReturnAddress()))
#else
#define UC_STACK_HERE() static_cast<u64>(reinterpret_cast<uintptr_t>(__builtin_frame_address(0)))
#endif

// The most types Expr::list_row_elems holds.
constexpr u32 kMaxListRowElems = 64;
constexpr u32 kMaxNestedItems = 16;

// Which function of the set `arg` (kFunctionSet) a parameter of type `to` takes, [over.over]: 1 + its number, 0 for none.
u32 function_of_set(Sema* s, const Expr& arg, QualType to);

// An expression of a declared type: a reference names what it refers to. `is_object` for a
// variable, false for what a function returns.
Expr expr_of_declared(Sema* s, QualType type, bool is_object);
// A declaration's type in an instance; outside every instance, as it is written.
QualType expr_decl_type(Sema* s, u32 decl, u32 inst);
// The type an operand of integer or unscoped enum type has after the integral promotions, or
// the floating type it has; None if it is not arithmetic.
Builtin expr_promoted(Sema* s, const Expr& e);
bool expr_is_scoped_enum(Sema* s, const Type& c);

// The type of a variable declared as an array without a bound, with the bound its initializer
// gives it; `type` as it is if the initializer does not say.
QualType array_from_initializer(Sema* s, u32 decl, u32 inst, QualType type);
// An array of unknown bound, `type`, given its bound by the initializer at Node `init`, read in `env`.
QualType array_from_list(Sema* s, u32 init, Env env, QualType type);

// What the typing of one function body keeps as it goes.
struct Typer {
    Sema* s;
    Env env;            // the function being read
    u32 function;
    u32 enumerator;     // an enumerator of an enumeration declared in the function, where its value is being typed: 0 elsewhere
    u32 use_tok;        // the name being typed as a value, so a function declared in a block after it is not seen: 0 elsewhere
    u32 cls;            // the class the function is a member of: its definition, or 0
    u32 cls_inst;
    bool is_const;      // a const member function
    bool is_volatile;   // a volatile one
    bool is_restrict;   // one declared __restrict
    u32 lambdas[kMaxLambdaDepth];  // the Lambda nodes the expression is in the body of, outermost first
    u32 lambda_count;
    u32 result_lambda;  // the last of them where the expression is written in its result type instead: what it holds is not const there
    u32 body_inst;      // typing a template's body in this instance; 0 for a body as it is written
    bool clang_names;   // "__FUNCTION__" as clang-cl has it, for lambda_function_name
    bool in_template;   // inside a template with no arguments: what depends on its parameters has no type
    bool free_function; // a function with no "this": no member (in a namespace, not a friend), or a static member
    bool this_known;    // the class is not a template: "this" has a type that can be written
    bool partial_member;  // a member of a partial specialization defined outside it: the names the parser
                          //   found in the class template's own class are looked up again in its class
    QualType this_type; // in an instance: the class "this" points to; 0 where it is tag_key(cls)
    u32 pack_at;        // inside "pattern...": which element is being typed, + 1; 0 outside one
    u32 element;        // in the body of a lambda written in one: 1 + that in Sema::closure_elements, or 0
    u64 op_key;         // the operator expression being typed, as Sema::callees names a call: what
                        // operator_expr decides is kept under it. 0 where nothing is kept
    u32 op_tok;         // that expression's operator token, or 0
    u32 op_node;        // and the expression, where its token is op_tok
    u32 auto_params[kMaxAutoBound];    // in the body of a lambda with "auto" parameters, called with arguments of
    QualType auto_types[kMaxAutoBound];  // some types: those parameters and what each is declared as for that call
    u32 auto_count;
    u64 auto_variants[kMaxAutoBound];  //   and the variant once each was bound (that call's and those around it)
    u32 auto_pack;         // such a lambda's "auto&&... Values": the parameter, where its elements' types
    u32 auto_pack_types;   //   are in Sema::type_lists for this call, and how many
    u32 auto_pack_count;
    u32 outer_packs;       // 1 + those of the lambdas around that one in Sema::outer_packs, or 0
    u32 own_values[4];     // and its template parameters of values, "[]<uint32... I>(TSeq<uint32, I...>)",
    TArg own_value_args[4];  //   with what this call's types make them (a pack for a pack)
    u32 own_value_count;
    u64 variant;        // a hash of those types: what is kept for a node is kept apart by it. 0 outside
    u32 called_member;  // the left operand of the "o.*m" or "p->*m" being called: a member function so
                        //   named is ill-formed anywhere else
    u32 returned;       // the expression a return statement returns, while the object returned is made:
                        //   a local variable named there is about to end, and is moved from
    u32 lambda_generated;     // the lambda whose function is being generated, and what that returns
    QualType lambda_returns;  //   (a coroutine's promise is found from it, its parameters bound or not)
    bool judging;       // whether what is typed is only being asked if it is valid (expr_valid)
    bool deducing;      // an instance's body is looked at for what it returns: checked once the body itself is typed (typed_for_code)
    bool where_used;    // the default argument of a parameter or a member's initializer is typed: evaluated where it is used, [expr.const]
    bool in_decltype;   //   and is what a decltype is written with, not what a sizeof or noexcept in it is
    bool called_all_the_same;  // judging the initializer of a variable: a function whose list has too many braces, or a value that narrows, is called (an error at most)
    bool deleted_operator;  // set by operator_expr when the operator function it chose is declared "= delete" and certainly the one meant
    bool invalid;       // judging: something typed is certainly ill-formed with these template arguments
    bool names_checked; // typing the member a sizeof or alignof names, whose name is to be there as anywhere
};
UC_ASSERT_PLAIN_DATA(Typer);
// For a check of a function's statements (sema_statements.cpp): the typer of its body.
void body_typer_begin(Sema* s, Typer* t, u32 function);
// What an argument of such a call is (sema_expr.cpp).
Expr builtin_argument(Typer* t, u32 node, u32 depth);
// The arguments of a call of a function of the compiler's own (sema_builtins.cpp).
void check_builtin_call(Typer* t, u32 tok, u32 first_arg, u32 depth);
// The type a node that names a type stands for, where `t` is.
QualType builtin_type_argument(Typer* t, u32 type_node);

// The name an unnamed class or enum gets from what is declared with it, "<unnamed-type-Table>", on Sema::arena; empty if
// nothing is. (An unnamed class's members in a class are numbered, "<unnamed-type-$S1>".)
Str unnamed_type_name(Sema* s, u32 cls, u32 inst);
Str unnamed_enum_variable_name(Sema* s, u32 cls);

// Whether `decl` is the "auto" pack of a lambda `t` is in: where its elements' types are in
// Sema::type_lists, and how many.
// Whether the lambda at `node` names a pack that an expansion around it would step.
bool lambda_names_unexpanded_pack(Sema* s, u32 node);
// `t`, a typer where the lambda of class `bind` (Type::b, or 0) is written, as it is in the lambda's body: each element of an
// expansion around the lambda has a body of its own.
void enter_closure_element(Typer* t, u32 bind);
// Typer::element for what is declared at token `tok`: that of the innermost lambda it is in.
u32 element_around(const Sema* s, u32 element, u32 tok);
u32 lambda_unexpanded_packs(Sema* s, u32 node, u32* packs, u32 cap);  // those packs, up to `cap` (8 at most)
// The pack an init-capture pack "[...x = a]" or "[...x = a * 2]" steps with; else `decl`.
u32 made_pack_source(Sema* s, u32 decl);
bool lambda_pack(const Typer* t, u32 decl, u32* types, u32* count);

// The three texts that name a function: __PRETTY_FUNCTION__, __FUNCSIG__ and __FUNCTION__.
enum class FunctionText : u8 { Pretty, Funcsig, Name };
// Whether function `fn` is a member of a class that is in a function, and such a member's text, which has that function in it:
// "static void __cdecl n::A::m()::L::s(void)". Empty where one is not followed.
bool member_of_local_class(Sema* s, u32 fn);
Str local_member_function_text(Sema* s, u32 fn, u32 inst, FunctionText style, Arena* arena);
// The instance, among `inst` and those around it, that class definition `cls` is the pattern of (sema_print.cpp).
u32 inst_of_pattern(Sema* s, u32 cls, u32 inst);
// sema_print_type_cxx's with "struct" and "enum" before the names (sema_print.cpp).
u32 sema_print_type_tagged(Sema* s, QualType t, char* out, u32 cap);

enum class LiteralForm : u8;
// Starts on the body of `function`, typed in `inst` or, with 0, as it is written.
// Whether the variable `var`, or a declaration of it before this one, is declared extern:
// "extern const int n; const int n = 3;" is a name other object files use.
bool variable_is_extern(Sema* s, u32 var);
// Whether a declaration of `decl` (this one or one before it in its scope), or the class it is
// a member of, says "__declspec(<word>)": "dllexport", "selectany".
bool sema_declspec(Sema* s, u32 decl, Str word);
// Whether a declaration of `decl` itself says "__declspec(<word>)", its class aside.
bool sema_declspec_own(Sema* s, u32 decl, Str word);
// The declarations of the same function or variable as `decl` in its scope, `decl` first (a
// member function's in its class among them): at most `cap` into `out`; returns how many.
u32 sema_redeclarations(Sema* s, u32 decl, u32* out, u32 cap);
// Whether `decl` of instance `inst` is what a function or variable template of a namespace makes,
// or an explicit specialization of one, and the template is declared static: this object file's alone,
// "template <class T> static int Helper(T) {...}". (Not a static member of a class.)
bool sema_static_template(Sema* s, u32 decl, u32 inst);
// Whether class instance `inst` is a direct base of a class declared "__declspec(dllexport)"
// here: Microsoft's compilers export such a base with the class.
bool sema_exported_base(Sema* s, u32 inst);
// The explicit instantiation definition, "template struct X<int>;", of class template instance
// `inst` in this translation unit (not one declared extern), or 0. Its members are each defined
// here, and kept though nothing uses them.
u32 sema_instantiated_here(Sema* s, u32 inst);
// The "extern template struct X<int>;" that declares class template instance `inst`, or 0: its
// members defined outside the class, not inline, are made elsewhere.
u32 sema_instantiated_extern(Sema* s, u32 inst);
// Whether the body of member function `decl` of instance `inst` is another object file's: the instance is declared by an "extern template",
// the function is defined outside its class and is not inline. It is not looked at here, as clang has it.
bool sema_body_made_elsewhere(Sema* s, u32 decl, u32 inst);
// A function declared outside a class template and defined only as a friend in an instance this
// translation unit explicitly instantiates: "friend R GetMember(Tag) { return Member; }" in
// TShim, made by "template struct TShim<FTag, &A::x>;" for "friend R GetMember(FTag);" in FTag.
// That friend, and the instance in *inst; 0 if there is none.
u32 sema_friend_definition(Sema* s, u32 fn, u32* inst);
// For the function of a friend function template declared in a class that is no template's
// pattern, "template <class V, class A> friend M<V>* Make(const A&);" in "template <> class
// M<FBone>": that template is the namespace's, defined there, whose parameters are a level
// nearer the top. The definition, and in *out its instance for `inst`'s arguments; 0 if none.
u32 sema_friend_template_definition(Sema* s, u32 fn, u32 inst, u32* out);
// For an explicit instantiation of a member function of a class template's instance, "template
// X<int>::X(const int&);" (a Function with kFunctionInstantiation): the member, with the
// instance in *inst; else 0.
u32 sema_instantiated_member(Sema* s, u32 decl, u32* inst);
// ... and of a static data member, "template int X<int>::m;": the member, with the instance in *inst; else 0.
u32 sema_instantiated_static(Sema* s, u32 decl, u32* inst);
// ... and of a variable template, "template int vt<int>;": the declaration that defines it, with the instance in *inst; else 0.
u32 sema_instantiated_variable(Sema* s, u32 decl, u32* inst);
// Whether the definition `definition` of a member function of class template instance `inst` is
// imported by an explicit instantiation of it, extern or not, declared "__declspec(dllimport)":
// "extern template CORE_API void TSizedHeapAllocator<32, FMemory>::ForAnyElementType::
// ResizeAllocation(...);" outside Core. Called through its import and defined nowhere here, as
// clang-cl has it, though it is defined in its class.
bool sema_member_imported(Sema* s, u32 definition, u32 inst);
// A function written outside an explicit specialization of a class template but read as a
// member of the template (its qualifier names the specialization through an alias template):
// the specialization's own declaration of it, in `inst`. 0 for any other.
u32 sema_specialization_member(Sema* s, u32 decl, u32 inst);
// The definition outside its class template of static data member `var`, written for every
// instance ("template <class T> X C<T>::v;"), or 0.
u32 sema_template_member_definition(Sema* s, u32 var);
// The definition of static data member `var` that is one instance's alone, "template <> int S<int>::i[] = {1, 2};", or 0.
u32 sema_template_member_specialization(Sema* s, u32 var, u32 inst);
// Gathers the members defined outside their classes into Sema::outside_defs, by class and name.
void outside_definitions(Sema* s);
// Whether the member `field` is a bit-field, and how many bits wide (0 if that is not known).
u32 field_bit_width(Sema* s, u32 field, u32 inst, bool* is_bit_field);
void body_begin(Sema* s, Typer* t, u32 function, u32 inst);
// Starts on the initializer of `variable`, one of a namespace: its expressions are typed
// where it is declared. (body_begin has been called before, for some function.)
void body_begin_variable(Sema* s, Typer* t, u32 variable);
// Its initializer as in `inst`, an instance of the class template it is a static member of.
void body_begin_variable_inst(Sema* s, Typer* t, u32 variable, u32 inst);
// The type and value category of the expression at `node` of that body; a type of 0 if it is
// not known.
Expr body_expr(Typer* t, u32 node);
void report_discarded_object(Typer* t, u32 node);
void report_written_conversion(Typer* t, QualType type, u32 value_node, bool returned);
// The names in a template's lambdas that no capture names, of locals of a fixed type.
void check_templated_captures(Typer* t, u32 node, u32 depth);
// Whether the list in braces at `list` holds an object of class `type` alone, "{a}", which a std::initializer_list is a copy of.
bool body_list_of_itself(Typer* t, u32 list, QualType type);
// Whether "return x;" at `node`, x typed as `value`, moves from x.
bool moved_when_returned(Typer* t, u32 node, Expr value, u32 depth);
// The expression whose value GNU statement expression `node`, "({ int t = 2; t; })", has: its
// block's last statement, if that is an expression; else 0 (it is of type void).
u32 stmt_expr_value(const Parser* p, u32 node);
// An argument "pattern...": the packs its pattern names and how many elements they have. The
// pattern is typed, and generated, once for each element, between body_pack_begin and
// body_pack_end, which make the packs' names stand for that element.
struct PackUse {
    u32 packs[8];  // the template parameter packs
    u32 found;
    u32 count;     // the elements
    u32 param;     // the function parameter pack named, or 0
    bool lambda;   // a lambda is written in the pattern, or the parameter pack is named in a template's arguments
};
UC_ASSERT_PLAIN_DATA(PackUse);
// False if the node is not such an argument, or its packs have no arguments here.
// The packs that the initializer of an init-capture pack names, "[...xs = f(args)]".
bool body_capture_pack(Typer* t, u32 init, PackUse* out);
bool body_pack_use(Typer* t, u32 pack_node, PackUse* out);
// "t...[N]" (C++26), `n` a PackIndex: the pack the name is of and in *element N. 1 if so; -1 if it has no element N; 0 if
// the pack or N is not known here.
int body_pack_index(Typer* t, const Node& n, PackUse* use, u32* element);
// "throw x", in parentheses or not.
bool is_throw_operand(const Parser* p, u32 node);
// Whether the parameter type `pattern` certainly cannot be made the type `given`, whatever its
// template parameters are (see its definition).
bool certainly_differs(Sema* s, QualType pattern, QualType given, u32 depth);
// A lambda's object of type `closure`, called with arguments of these types: the function its
// body is for that call, its result and its parameters. For a lambda with "auto" parameters
// each call with other types is another function. 0 if that is not known.
QualType body_closure_function(Typer* t, QualType closure, const Expr* args, u32 argc);
// The number or pointer that a lambda is as an operand of a built-in operator, beside `other`: the pointer to its function, or a bool
// for "!", "&&" and "||" (`to_bool`). 1 and `out`, 0 where it is none, -1 if that is not told.
int closure_as_operand(Typer* t, const Expr& lambda, bool to_bool, const Expr& other, Expr* out);
// Whether the generic lambda of `closure`, which captures nothing, converts to a pointer to `function`: whether its call for those
// parameters returns what the function does. 1, 0, or -1 if that is not told.
int generic_lambda_gives(Sema* s, QualType closure, QualType function);
// The type argument `arg`, "&C::f" of several functions, has given to parameter `index` of the
// lambda of `closure` declared with "auto" inside, "auto* (C::*Make)(int)": the pointer to the one
// of that form. 0 if not one.
QualType body_closure_overload_arg(Typer* t, QualType closure, u32 arg, u32 index);
// The list in braces at `node`, given as an argument: its initializers and what they are.
Expr body_list_argument(Typer* t, u32 node);
// Whether call `call` is "f.operator()(args)" or "f.operator()<T>(args)" of a lambda's closure:
// then *object_node is f, and the template arguments written (types, up to 4) are set.
bool body_closure_member_call(Typer* t, u32 call, u32* object_node, TArg* explicit_args, u32* explicit_count);
// `t` set to where the lambda of `closure` is written, with the types its "auto" parameters had.
bool body_closure_site(Sema* s, Typer* t, QualType closure);
// The types of the objects (classes, arrays and other closures) the closure `closure` holds copies of, up to `cap` in `types`: what
// decides how it is copied and ended. False if not known. (It is asked before the generator lays the closure out.)
bool body_closure_copies(Sema* s, QualType closure, QualType* types, u32 cap, u32* count);
// The size and alignment of a closure the generator has not laid out, told from its captures: only for one all of whose
// captures are the local variables it names, by copy or by reference. False for any other.
bool closure_told_size(Sema* s, QualType closure, u64* size, u32* align);
// The types of all the closure holds, a reference for what it captures by reference. False if not known, as of "[=]" and "[&]".
bool body_closure_members(Sema* s, QualType closure, QualType* types, u32 cap, u32* count);
// The typer for the body of the lambda `closure` is the class of, called as `function`
// (body_closure_function's): where the lambda is written, inside it, its "auto" parameters
// standing for that call's types. False if where it is written is not known.
bool body_closure_begin(Sema* s, Typer* t, QualType closure, QualType function);
// What the parameters of the lambda of `closure` and its own template parameters stand for where it is called from its own body, set
// aside while another call of it is looked at; lambda_subs_show puts them back where they were.
const u32 kMaxHiddenSubs = 24;
struct HiddenSubs {
    PackSub subs[kMaxHiddenSubs];
    u32 at[kMaxHiddenSubs];  // their places in Sema::pack_subs
    u32 count;
};
UC_ASSERT_PLAIN_DATA(HiddenSubs);
void lambda_subs_hide(Sema* s, QualType closure, HiddenSubs* hidden);
void lambda_subs_show(Sema* s, const HiddenSubs& hidden);
// "abc"_x in a body: the literal operator that is called, the instance it is in, and the type
// the string has without its suffix, an array of characters. False if the node is not such a
// literal or the operator is not chosen.
bool body_literal_operator(Typer* t, u32 node, u32* fn, u32* inst, LiteralForm* form, QualType* array);
bool body_number_literal_operator(Typer* t, u32 node, u32* fn, u32* inst, LiteralForm* form);
bool body_character_literal_operator(Typer* t, u32 node, u32* fn, u32* inst);
u64 number_user_suffix(Str text, bool* floating);
// The value of the integer literal `text`, without a suffix. False if a character is no digit of it.
bool integer_of_text(Str text, u64* out);
// The value of the character literal at `tok`, with its type.
bool character_value(Sema* s, u32 tok, Value* out);
bool body_uuidof(Typer* t, u32 node, u8* guid);
bool class_uuid(Sema* s, u32 cls, u8* guid);
QualType guid_type(Sema* s);
// A constructor's initializer "Base<Ts>(args)...", which is one for each element of the packs
// it names, each for the base that element makes: the packs, as body_pack_use gives them.
// False if the initializer is not followed by "...", or its packs have no arguments here.
bool body_initializer_packs(Typer* t, u32 initializer, PackUse* out);
// A fold expression, "(pattern op ...)" and "(... op pattern)", or with a first value written
// on the other side of the "...": the packs its pattern names, the pattern, the first value's
// node or 0, and whether what is made so far is the left operand ("(... op pattern)" and
// "(first op ... op pattern)"). False if the packs have no arguments here.
struct FoldUse {
    PackUse use;
    u32 pattern;
    u32 first;
    bool left;
};
UC_ASSERT_PLAIN_DATA(FoldUse);
bool body_fold_use(Typer* t, u32 fold_node, FoldUse* out);
// A requires-expression written in the body `t` types ("if constexpr (requires { m.f(); })"):
// whether every requirement holds there, as far as that is certain: 1, 0, or -1.
int body_requires(Typer* t, u32 node);
// Whether a parameter of the requires-expression `n` has a type that cannot be made in instance `inst`: the expression is then false,
// [expr.prim.req.general]/5 ("requires(R&& r, const range_difference_t<R> i)" of a const view that is no range).
bool requires_param_fails(Sema* s, const Node& n, u32 inst);
// Whether the constraint of a nested requirement holds where the names it has are what `env` says: 1, 0, or -1.
int nested_requirement_holds(Sema* s, u32 node, Env env);
// A declaration's type read now, not remembered: for one whose type depends on what is bound
// for this reading (a lambda's "auto" parameters, through Sema::pack_subs).
QualType decl_type_fresh(Sema* s, u32 decl, u32 inst);
QualType adjust_parameter(Sema* s, QualType t);
// The type of function `fn`, whose result is "auto" where it is written so and not what the body returns.
QualType function_type_declared(Sema* s, u32 fn);
// The type of local variable `decl` of a lambda with "auto" parameters, for the call the typer
// is bound to, where its declaration names them ("decltype(Values)..."); 0 where it does not.
QualType body_lambda_local_type(Typer* t, u32 decl);
// The class `decl` that the body being typed declares, as this body has it.
QualType body_local_class(Typer* t, u32 decl);
// The template parameters of the lambda's own that its parameters' types name: how many (sema_expr.cpp).
u32 lambda_own_params(Sema* s, u32 lambda, u32* out, u32 cap);
u32 lambda_template_params(Sema* s, u32 lambda, u32* out, u32 cap);
// Gives `t` the "auto" parameters and template parameters of the generic lambdas around what it reads, as the instances of their
// bodies among `inst` and those around it have them (Inst::call_params).
void bind_call_inst(Typer* t, u32 inst);
// The same into Sema::pack_subs, for what is read with no typer: how many it pushed.
u32 bind_call_subs(Sema* s, u32 inst);
// Notes where the lambda at `node` is written (Sema::lambda_functions), for one run at compile time
// before the function it is in was typed, or in a declaration: a template parameter's default, a
// constraint.
void note_lambda_site(Sema* s, u32 node, Env env);
// Notes where lambda `node` is written: in function `fn`, or, where that is 0, in the initializer of the variable or member env.of, or in that of
// a variable of a lambda in one's.
void note_in_initializer(Sema* s, u32 node, Env env, u32 fn);
// The lambda's parameter pack, or 0.
u32 lambda_pack_param(Sema* s, u32 lambda);
u32 lambda_required(const Parser* p, u32 lambda);
// The name the operator at `tok`, "operator()", is declared under (kNameOperatorCall); 0 if there is none.
u32 operator_name_at(Sema* s, u32 tok);
// "__FUNCTION__", "__func__" or "L__FUNCTION__", token `tok` of the literal at `node`: the name it is, on `arena`; empty if
// it has no type here.
Str body_function_name(Typer* t, u32 node, u32 tok, Arena* arena);
// The name of function `fn` alone, as "__func__" is: "f", "S", "~S", "operator int"; empty for a name that is none of these.
Str own_function_name(Sema* s, u32 function, Arena* arena, u32 inst = 0);
// "__PRETTY_FUNCTION__" in function `fn` of instance `inst`, as clang spells it, or "__FUNCSIG__" (`signature`); empty where
// not followed.
Str pretty_function_text(Sema* s, u32 fn, u32 inst, Arena* arena, bool signature = false);
// And in the body of the lambda `t` is in; empty where it is not composed.
Str lambda_pretty_function_text(Typer* t, Arena* arena, bool signature = false);
// And at token `tok`, in what is run at compile time in `env`: of the lambda it is written in, or of the function.
Str evaluated_function_text(Sema* s, const Node& n, Env env, Arena* arena);
// __FUNCTION__ as cl.exe writes it (sema_print.cpp): the name with its scopes, without a function
// template's arguments. Empty where it is not followed.
Str cl_function_full_name(Sema* s, u32 fn, u32 inst, Arena* arena);
// The function that `decl` is, or that it is a variable of; 0 for any other.
u32 function_of_local(const Parser* p, u32 decl);
// A requires-expression in the body of function env.of (in instance env.inst), as that body's
// typer judges it: 1 it holds, 0 it does not, -1 not decided.
int function_requires(Sema* s, u32 node, Env env);
// The built-in binary operator `op` on operands of these types: what it gives, or no type.
Expr expr_operator_builtin(Sema* s, Tok op, const Expr* operands);
// Returns what body_pack_end is to be given back.
u32 body_pack_begin(Typer* t, const PackUse& use, u32 index);
void body_pack_end(Typer* t, const PackUse& use, u32 before);
// For a lambda with "auto" parameters bound to one call's types: pushes them on Sema::pack_subs
// for what reads a type or a value that names them; returns how many, to truncate afterwards.
u32 bind_auto_subs(Typer* t);
// Function parameter pack `param` in the function's instance `inst`: how many parameters it is
// (*count), which of the function's parameters its first is (*first), and where the function
// type's parameter types are in Sema::type_lists (*types). False if that is not known.
bool param_pack_range(Sema* s, u32 param, u32 inst, u32* first, u32* count, u32* types);
bool param_pack_count(Sema* s, u32 param, u32 inst, u32* count);  // how many a function parameter pack has, from the pack its type names
// Whether the concept a template type parameter is written with, "template <C T>", holds for
// the type `argument` deduced for it: 1, 0, or -1 if that is not evaluated.
int param_constraint_holds(Sema* s, u32 param, const TArg& argument, Env env);
// The same of the type constraint written before token `end`, "C<int>" of "C<int> auto x" with `end` the "auto".
int constraint_before_holds(Sema* s, u32 end, const TArg& argument, Env env);
// Whether the requires-clause whose "requires" is token `tok` holds in `env`: 1, 0, -1 if not told.
int requires_clause_holds(Sema* s, u32 tok, Env env);
// The token after the constraint-expression of the clause at `req`, or 0 if it is not read so.
u32 clause_expression_end(const Sema* s, u32 req);
// What function `fn`, declared to return "auto" or "decltype(auto)" with no type after "->",
// returns in `inst`: the type of what its body returns first, as auto has it (an array is a
// pointer, a reference is what it refers to, qualifiers go) or as decltype has it (a reference
// for an lvalue). With `written` (the return type as declared) "auto&" or "const auto&", a
// reference to that; with "auto&&", a reference to an lvalue or an rvalue as the value is one.
// void if it returns nothing. 0 if that is not known: no body here, a body in a template with
// no arguments, or an expression that is not typed.
QualType deduced_return(Sema* s, u32 fn, u32 inst, bool as_decltype, QualType written);
// Whether argument-dependent lookup for the arguments `inst` was made with finds a function of the name of function `fn`
// elsewhere than beside it, which may be preferred to it.
bool another_found_by_arguments(Sema* s, u32 fn, u32 inst);
// "Name x(args);" where Name is a class template written with no arguments: the class's
// arguments, deduced from the constructor's arguments, and the class that makes. Each
// constructor of the template that is not itself a template is tried: its parameter types
// against the arguments. The class if the constructors that fit agree on it; 0 otherwise
// (also for a class with constructor templates only, or with deduction guides of its own,
// which are not followed). `tok` is where the name is written. Of an alias template: the class
// template it names, see deduce_alias_arguments.
// (`guides_before`: only the deduction guides written before this token are there; 0 for all.)
QualType deduce_class_arguments(Sema* s, u32 tmpl, u32 parent, const Expr* args, u32 argc, u32 tok, u32 guides_before = 0);
// "P p{.a = 1, .b = 'c'};": an aggregate's arguments deduced from the values given its fields, each named by `names`,
// [over.match.class.deduct]. 0 for a class template with a constructor, which takes no designated list.
QualType deduce_designated_class(Sema* s, u32 tmpl, u32 parent, const Expr* args, const u32* names, u32 argc, u32 tok);
QualType copied_specialization(Sema* s, u32 tmpl, QualType type);
// Whether class template `tmpl` has a parameter that is neither a pack nor given a default, and no deduction guide
// written for it: "X x;" gives it no argument to deduce that parameter from.
bool class_arguments_not_deducible_from_nothing(Sema* s, u32 tmpl);
// The template parameters `params` of a lambda's own ("[]<typename C>(Base<C>& Line)"),
// deduced from a parameter of type `pattern` given `arg`, as a function template's are: into `slots`,
// which keep what other parameters told. False if they do not fit.
bool deduce_own_params(Sema* s, const u32* params, u32 count, QualType pattern, const Expr& arg, TArg* slots);
bool type_is_told(Sema* s, QualType type, u32 depth);
// Whether a list in braces given to a parameter of type `param` that names what is to be deduced certainly deduces nothing.
bool list_refused(Sema* s, QualType param, const Expr& list);

// Whether deducing the class template's arguments from these certainly fails: no deduction guide
// written for it, and no constructor, deduces them all. (`from_list`: they are the elements of a list in braces.)
bool class_deduction_fails(Sema* s, u32 tmpl, u32 parent, const Expr* args, u32 argc, bool from_list, u32 guides_before = 0);
// The type of variable `decl` declared with a class template's name and no arguments,
// "TGuard guard(mutex);": see deduce_class_arguments. 0 if it is not declared so.
QualType deduced_class_variable(Typer* t, u32 decl, u32 depth);
// The same for a local, read from outside its function's body.
QualType deduced_class_local(Sema* s, u32 decl);
// Whether the program declares an "operator," anywhere: where it declares none, a comma is the
// built-in one whatever its operands are.
bool declares_comma_operator(Sema* s);
bool declares_logical_operator(Sema* s);
// Whether the requires-clause after function `fn`'s declarator holds in `inst`: 1 (also if it
// has none), 0, or -1 if it is not evaluated.
bool has_trailing_requires(const Sema* s, u32 fn);
bool function_template_constrained(const Sema* s, u32 tmpl);
// Fills Sema::lambda_spans with the lambdas of the nodes made since it was last asked to.
void lambda_spans_fill(Sema* s);
// Which of the words sema_writes_gnu_attribute knows the program writes in an "__attribute__" (Sema::gnu_words).
u32 gnu_words_written(Sema* s);
// Whether functions `a_fn` and `b_fn` have the same requires-clause after their declarators, written
// alike, or neither has one: two declarations of one function, as far as that tells.
bool same_trailing_clause(Sema* s, u32 a_fn, u32 b_fn);
// The same of two members of class templates, what the clauses name of those read in the instances.
bool same_trailing_clause_read(Sema* s, u32 a_fn, u32 a_inst, u32 b_fn, u32 b_inst);
// Whether functions `a_fn` and `b_fn`, a declaration and a definition alike in their types, have the same requires-clauses, before
// and after their declarators: Differ where one has a clause and the other none, which makes them two functions, Unsure where both
// have one, written differently.
enum class ClauseMatch : u8 { Differ, Unsure, Same };
ClauseMatch compare_clauses(Sema* s, u32 a_fn, u32 b_fn);
int trailing_clause_holds(Sema* s, u32 fn, u32 inst);
bool constructor_beaten(Sema* s, u32 x, const Type& type, u32 inst);
bool defined_later(Sema* s, QualType type, u32 depth);  // after the static_assert at Sema::assert_at
// Of two functions' trailing requires-clauses, which subsumes the other, written as a conjunction
// of parts token for token the same in each: -1 if `a_fn`'s, 1 if `b_fn`'s, 0 if neither is seen
// to ("requires random_access_range<B> && is_reference_v<R>" over "requires random_access_range<B>").
int trailing_clause_order(Sema* s, u32 a_fn, u32 b_fn, bool* tied = nullptr);  // (`tied`: whether certainly neither is the stricter)
// Whether class `type` has a pure virtual function that is not overridden.
bool class_is_abstract(Sema* s, QualType type);
bool has_virtual_destructor(Sema* s, u32 decl, u32 inst);  // (false where that is not known)
bool member_is_virtual(Sema* s, u32 fn, u32 inst);
bool first_object(Sema* s, Entity cls, u32* def, u32* env, bool* polymorphic);
bool class_deletes_without_virtual_destructor(Sema* s, u32 decl, u32 inst);
// Whether the class has a vtable; false where that cannot be told.
bool class_is_dynamic(Sema* s, u32 decl, u32 inst);
// The virtual function of a base that function `method` of class definition `cls` hides: one of its name that no function of
// the class overrides. 0 where there is none, or that cannot be told.
u32 hides_virtual(Sema* s, u32 cls, u32 method);

// The class whose arguments local variable `decl`'s initializer, which `node` stands in, deduces in `env`, "pair p{1, 2};". 0 if that is not told.
QualType unevaluated_class_variable(Sema* s, u32 decl, u32 node, Env env);
// The type "decltype(auto) x = init;" declares for `decl`; 0 if not told.
QualType unevaluated_decltype_auto(Sema* s, u32 decl, u32 node, Env env);

// A range-based for, "for (T x : r) body", as the statements it stands for:
//   auto&& range = r; auto it = begin; auto end = end;
//   for (; it != end; ++it) { T x = *it; body }
// For an array, begin and end are its first element's address and the one past its last, and
// the three operators are the built-in ones. For an object, begin and end are its class's
// members of those names, and each operator is a function overload resolution chose, or the
// built-in one (0) where both are pointers.
struct RangeFor {
    u32 variable;  // the variable the statement declares
    u32 range;     // the node of what it goes over
    u32 body;      // the statement repeated
    u32 init;      // "for (init; x : r)": the statement before, or 0
    bool is_array;
    bool differ_given;     // ... that `differ_fn`, a defaulted operator<=>, gives its class
    bool differ_negated;   // "it != end" is by an operator==, whose answer is turned around
    bool differ_reversed;  //   and it takes end first
    bool no_compare;       // nothing compares the iterator with the end
    bool no_call;          // certainly no begin or no end can be called for it
    u64 bound;             // an array's
    Expr over;             // the range expression
    QualType iterator;     // what begin gives: for an array, a pointer to its element
    QualType sentinel;     // what end gives
    u32 begin_fn;
    u32 begin_inst;
    u32 end_fn;
    u32 end_inst;
    u32 differ_fn;  // "it != end"
    u32 differ_inst;
    QualType compared;  // or, with no operator for it, each made one of these by its conversion
    u32 it_bool_fn;     //   function: a bool, mostly
    u32 it_bool_inst;
    u32 end_bool_fn;
    u32 end_bool_inst;
    u32 next_fn;    // "++it"
    u32 next_inst;
    u32 star_fn;    // "*it"
    u32 star_inst;
    Expr element;   // what "*it" is
};
UC_ASSERT_PLAIN_DATA(RangeFor);
// False if the statement at `node` is not one that is followed.
bool body_range_for(Typer* t, u32 node, RangeFor* out);
// The same without a body being generated, for what is evaluated in `env`.
bool unevaluated_range_for(Sema* s, u32 node, Env env, RangeFor* out);

// __declspec(property(get=..., put=...)): an expression "o.p", "p" or "o.p[i][j]" that names one
// calls its accessors, the indexes being their first arguments and the value put's last.
enum : u32 { kMaxPropertyIndexes = 4 };
struct PropertyUse {
    u32 decl;     // the property
    u32 inst;
    u32 named;    // the Member or Name node that names it
    u32 tok;      // its name, for diagnostics
    u32 indexes[kMaxPropertyIndexes];
    u32 index_count;
    Expr object;  // what it is a property of: an lvalue of that class, with its qualifiers
};
UC_ASSERT_PLAIN_DATA(PropertyUse);
struct PropertyCall {
    u32 fn;
    u32 inst;
    Expr result;           // what the call gives
    QualType value_type;   // put's last parameter
};
UC_ASSERT_PLAIN_DATA(PropertyCall);
// Whether `node` names a property (with subscripts).
bool body_property(Typer* t, u32 node, PropertyUse* out);
// The accessor the use calls, chosen by overload resolution: get for the indexes, or put for the
// indexes and then `value`. False if the property has none or none takes them.
bool property_accessor(Typer* t, const PropertyUse& use, const Expr* value, PropertyCall* out);
bool range_for_info(Typer* t, u32 node, RangeFor* out, u32 depth);
bool not_a_whole_number_literal(Sema* s, u32 tok);

// A function called on an object: the function and the instance it is in.
struct CoCall {
    u32 fn;
    u32 inst;
};
UC_ASSERT_PLAIN_DATA(CoCall);

// A coroutine, a function whose body has co_await, co_yield or co_return ([dcl.fct.def.coroutine]):
// its promise, an object of std::coroutine_traits<R, Params...>::promise_type (the class's
// reference first, for a member function), and the members of it the function calls.
struct Coroutine {
    QualType promise;
    QualType handle;          // std::coroutine_handle<promise>
    CoCall get_return_object;
    Expr returned;            // what it gives, the function's result made from it
    CoCall initial_suspend;
    Expr initial;
    CoCall final_suspend;
    Expr final;
    CoCall return_void;       // 0 if the promise has none
    CoCall unhandled_exception;
    CoCall allocation_failure; // "get_return_object_on_allocation_failure", or 0 if it has none
    bool traits_undefined;     // std::coroutine_traits for this function is a specialization declared and never defined
};
UC_ASSERT_PLAIN_DATA(Coroutine);

enum : u8 {
    kAwaitSuspendVoid = 0,
    kAwaitSuspendBool = 1,    // false: not suspended after all
    kAwaitSuspendHandle = 2,  // the coroutine resumed next, by its address()
};

// One "co_await x" ([expr.await]), of a co_await or a co_yield, or of what initial_suspend or
// final_suspend returns: the awaiter is what x is made, by the promise's await_transform (or
// yield_value) and an operator co_await, if it has them; its await_ready, await_suspend and
// await_resume are called. await_suspend is given a std::coroutine_handle made by its class's
// from_address.
struct CoAwait {
    CoCall transform;         // promise.await_transform(x) or promise.yield_value(x), or 0
    Expr transformed;         //   what it gives
    CoCall operator_co_await; // "operator co_await" of that, a member or not, or 0
    Expr awaiter;             // the awaiter, as it is made: a prvalue is a temporary
    CoCall ready;
    CoCall suspend;
    u8 suspend_returns;       // kAwaitSuspend...
    QualType handle_type;     // the class of the handle await_suspend takes
    CoCall from_address;      // that class's static from_address(void*)
    Expr suspend_result;      // the handle it returns, for kAwaitSuspendHandle
    CoCall address;           //   and its address()
    CoCall resume;
    Expr result;              // what the expression is: await_resume's result
};
UC_ASSERT_PLAIN_DATA(CoAwait);

// False if the function being typed is not a coroutine whose promise is followed.
bool body_coroutine(Typer* t, Coroutine* out);
// The function a coroutine's frame is allocated by ([dcl.fct.def.coroutine]/9): the promise's
// operator new given `args` (the frame's size, then the coroutine's object, for a member, and its
// parameters as lvalues; `count` of them), or given the size alone. `used` is how many it takes,
// or 0 (out zero) where the promise has none: the global one. False where it has one that takes
// neither.
// The promise's constructor taking the coroutine's parameters (the object first, for a member), as
// lvalues, `args`; false if none takes them, and the promise is made with no arguments
// ([dcl.fct.def.coroutine]/5).
bool coroutine_promise_constructor(Typer* t, const Coroutine& co, const Expr* args, u32 count, CoCall* out);
bool coroutine_allocation(Typer* t, const Coroutine& co, const Expr* args, u32 count, CoCall* out, u32* used);
// And the one it is freed by: the promise's operator delete, given the address and the size where
// it takes that (`sized`); 0 where the promise has none: the global one, with the size.
bool coroutine_deallocation(Typer* t, const Coroutine& co, CoCall* out, bool* sized);
// The awaiting of `operand` (typed as given) in the coroutine `co`: `how` is 0 for co_await, 1
// for co_yield (by yield_value) and 2 for what initial_suspend or final_suspend returns (no
// await_transform).
bool coroutine_await(Typer* t, const Coroutine& co, Expr operand, u32 how, CoAwait* out);
// Type::b of the class of the lambda at `node`, one of Typer::lambdas, as it is there.
u32 body_closure_bind(Typer* t, u32 node);
// "co_await x" or "co_yield x" at `node`.
bool body_co_await(Typer* t, u32 node, CoAwait* out);
// "co_return x;" at `node`: the promise's return_value given x, or return_void for none or one of
// type void. *moved is set where x is a variable about to end, taken as an rvalue.
bool body_co_return(Typer* t, u32 node, CoCall* out, bool* moved);
// The type of the variable `decl` declared with auto ("auto x = init;", "const auto& x = init;"),
// a reference type for a reference; 0 if it is not one of the forms followed.
QualType body_auto_type(Typer* t, u32 decl);

// What one name of a structured binding (a DeclKind::Binding) stands for: an element of the
// array, the value "get<i>" gives of a class like a tuple, or a member of a class. The object
// the binding is of is a variable with no name, the Decomposition, declared as a variable of
// type "auto" would be ([dcl.struct.bind]).
enum : u8 { kBindArray = 1, kBindTuple, kBindField };
struct BindingOf {
    u32 whole;   // the Decomposition
    u32 index;   // which name of it, from 0
    u8 kind;
    bool parts_told;  // `parts` is known, also where they are not as many as the names
    bool split;       // members of the class and of a base of it: it cannot be decomposed
    bool no_get;      // no "get<index>" takes the object
    u8 reserved;
    u64 parts;            // how many the object has
    QualType whole_type;  // the Decomposition's type, a reference type for a reference
    // kBindField: the member, of class `holder` (the object's class or a base of it).
    u32 field;
    u32 field_inst;
    QualType holder;
    // kBindTuple: "get<index>(whole)" (or "whole.get<index>()"), and what it gives.
    u32 get_fn;
    u32 get_inst;
    Expr got;
    QualType element;  // std::tuple_element<index, E>::type, which decltype of the name is
    Expr value;  // the name, as an expression
};
UC_ASSERT_PLAIN_DATA(BindingOf);
// False if the binding is not one that is followed.
bool binding_of(Typer* t, u32 binding, BindingOf* out);
// The address of what "get<i>" gives a reference to for the name `b` of a structured binding of static storage, where that is a constant.
bool constant_binding_address(Sema* s, const BindingOf& b, Env env, Arena* keep, ConstString* out);
// The same without a body being generated: `node` is an expression where the structured binding is, evaluated in `env`.
bool unevaluated_binding(Sema* s, u32 binding, u32 node, Env env, BindingOf* out);
// The class template std::`name`; 0 if there is none.
u32 std_class_template(Sema* s, Str name);
// The operator-> of an object of class type `object` ("p->m" calls it for the pointer), or an rvalue
// reference to one for an rvalue, with its instance in *inst; 0 if the class has none or which one is not certain.
u32 body_arrow_function(Sema* s, QualType object, u32* inst);
// Lambdas. How the lambda at Node `lambda` captures the variable named `name`, by its capture
// list: 0 not at all, 1 by copy, 2 by reference. What calling it returns, worked out with `t`
// the typer where it is written; 0 if that is not known. Whether `decl` is a variable a
// capture list declares, "[x = init]".
// Why the Call at `node` is not resolved to a function (a kWhy), or kWhyNone if nothing says.
u32 body_call_why(Typer* t, u32 node);
// Whether semantic analysis found no operator function for the comma at `node`, whose
// operands are of class or enum type: the built-in comma is meant.
bool body_builtin_comma(Typer* t, u32 node);
u32 body_capture_mode(Sema* s, u32 lambda, u32 name);
// The specialization of a variable template the Name at `node` names, "v<args>": the
// variable's declaration and its instance. False if it is not one, or is not known.
bool body_variable_instance(Typer* t, u32 node, u32* pattern, u32* inst);
QualType body_closure_result(Typer* t, u32 lambda);
bool body_is_init_capture(Sema* s, u32 decl);
bool body_copies_const(Typer* t, u32 decl);  // whether a lambda here that copies the variable holds a const one, though it is not declared so
QualType body_init_capture_declared(Typer* t,
                                    u32 decl);  // the type it is declared with, where `t` is in the lambda whose list declares it; 0 elsewhere
// Whether "*this" is a const object where the typer is: in a const member function.
bool body_this_is_const(const Typer* t);
// Whether local `decl`, of `type`, is const where it is named here: in a lambda that holds a copy of it and is not mutable.
bool body_name_is_const(Typer* t, u32 decl, QualType type);
bool init_capture_by_reference(Sema* s, u32 decl);
// Whether a lambda's parameters end in a C ellipsis, "[X](...) { ... }".
bool lambda_c_variadic(Sema* s, u32 lambda);
bool lambda_is_consteval(Sema* s, u32 lambda);
// Whether the class `to` is, or refers to, declares a consteval constructor.
bool has_consteval_constructor(Sema* s, QualType to);
// The type of the string literal at `node`, an array of its characters ("const char[3]" of
// "ab"); 0 for one with a suffix or one not read here.
QualType string_literal_type(Sema* s, u32 node);
// Whether "__is_literal_type(type)" is told and is false.
bool certainly_no_literal_type(Sema* s, QualType type);
// The function the Call (or the operator expression) at `node` means, and the instance it is
// in. False if it is not resolved to a function: a built-in, a closure, a function pointer.
bool body_callee(Typer* t, u32 node, u32* decl, u32* inst);
// The same of a call that has been typed already; nothing is typed to answer.
bool body_chosen(Typer* t, u32 node, u32* decl, u32* inst);
// Whether a declaration of the member function `decl` says [[clang::lifetimebound]] of its object.
bool expr_says_lifetimebound(Sema* s, u32 decl);
// Whether a declaration of the function says "__attribute__((overloadable))".
bool expr_says_overloadable(Sema* s, u32 decl);
bool expr_says_unspecializable(Sema* s, u32 decl);
// Whether one says "__attribute__((exclude_from_explicit_instantiation))": "extern template" leaves it to be instantiated here.
bool expr_says_instantiated_anyway(Sema* s, u32 decl);
// "ns::A::A()", what __PRETTY_FUNCTION__ says of the constructor class `cls` is given without declaring one: empty for a
// template's, a local or an unnamed class.
Str implicit_constructor_text(Sema* s, u32 cls, u32 inst, Arena* arena);
// Under C++17 and before, whether the constructor, or the constructors the class declares, leave a class an aggregate:
// "= default" or "= delete" where declared, not explicit (and none inherited). C++20 takes none.
bool constructor_keeps_aggregate(Sema* s, u32 function);
bool constructors_keep_aggregate(Sema* s, u32 decl, u32 inst, Why* why);
// Whether a parameter of the union `to` takes a value of a member's type ("transparent_union").
bool union_takes_member(Sema* s, QualType to);
bool expr_param_says_lifetimebound(Sema* s, u32 decl, u32 index);
bool expr_says_noreturn(Sema* s, u32 decl);
bool expr_says_own_return(Sema* s, u32 decl);
bool expr_owner_class(Sema* s, u32 decl);
bool expr_class_marked(Sema* s, u32 d, Str name);
bool expr_says_no_effects(Sema* s, u32 decl);
bool expr_says_weak(Sema* s, u32 decl);
// Whether `type` is std::align_val_t.
bool is_alignment_type(Sema* s, QualType type);
// Whether the allocation function that body_callee gives for the "new" at `node` is told the alignment, as a std::align_val_t after the size.
bool body_allocation_told_alignment(Typer* t, u32 node);
// Whether the array made by the New at `node` has its memory from the global "operator new(size_t)", no operator new[] of its class taking the size
// alone.
bool body_by_global_new(Typer* t, u32 node);
// Whether the call at `node` names an allocation function by "operator new" and the like with no
// declaration in sight, or none that takes these arguments: one every translation unit has.
bool body_implicit_allocation(Typer* t, u32 node);
// The allocation function that `n` names without calling it, where no declaration of one is seen, and its type; 0 if it names none.
u32 implicit_allocation_named(Sema* s, const Node& n, QualType* type);
// The array type that the New at `node` names with no bound of its own, "new A" of "using A = int[3]". 0 if it is not one.
QualType body_new_array(Typer* t, u32 node);
// Whether a function's declaration is written constexpr or consteval.
bool function_is_constexpr(const Sema* s, u32 fn);
// The closure whose function the Call at `node` calls: a lambda's object called, or that of a
// class derived from lambdas' closures, "Overloaded(1)". 0 if it is not one.
QualType body_called_closure(Typer* t, u32 node);
// Whether a lambda's closure holds nothing, "[](int) {...}": as a base, it takes no bytes.
bool closure_is_empty(Sema* s, QualType closure);
// The unnamed struct or union written alone in a block whose member `field` is, directly or
// through unnamed ones inside it: the local object it is a member of. 0 if it is not one.
u32 local_anonymous_class(const Parser* p, u32 field);
// Whether the assignment at `node`, of an object of a class that declares no operator=, moves
// what is assigned (it is not an lvalue, and the class is given an operator= that moves).
bool body_assignment_moves(Typer* t, u32 node);
// Whether the Call at `node` is "Base::operator=(x)" of the copy assignment class `*cls` is
// given (it declares none): *this's part of that class copied from x.
bool body_implicit_assignment(Typer* t, u32 node, QualType* cls);
// The function the name at `node` ("f", "&f", "(f)") means where a value of `target`, a pointer
// to a function, is wanted and several functions go by the name: the one of that type.
bool body_function_for(Typer* t, u32 node, QualType target, u32* decl, u32* inst);
bool body_member_function_for(Typer* t, u32 node, QualType target, u32* decl, u32* inst);
// Whether the operator function body_callee gives for the operator at `node` takes the
// operands the other way round: "a == b" decided by b's operator==(a).
bool body_operator_reversed(Typer* t, u32 node);
// The member the Member expression at `node` ("a.m", "p->m") names, and the instance it is in.
// False if it is not decided.
bool body_member(Typer* t, u32 node, u32* decl, u32* inst);
// The class that the qualifier of the member named at `node` (a Name, or a Member) names, "B" of "B::x" and "a.B::x"; 0 if none.
QualType body_named_class(Typer* t, u32 node);
u32 member_qualifier_start(Sema* s, u32 after);
QualType class_or_base_named(Sema* s, Entity cls, u32 ident);
bool body_name(Typer* t, u32 node, u32* decl, u32* inst);  // the declaration a Name node names
Found used_base_member(Sema* s, u32 decl, u32 inst, u32* found, u32* found_inst);  // what a class's using-declaration names in a base
// A member found as a using-declaration alone in its class, "using Base::m;": *decl and *inst made the base's.
void base_members_of_using(Sema* s, u32* decl, u32* inst);
// The declaration of member function `fn` inside its class: itself, or for a definition
// written outside the class, the declaration there. `fn` for what is not a member.
u32 member_declaration(Sema* s, u32 fn, u32 inst);
// For a member function defined outside its class, a class template: the instance of the
// class the definition is written for, if it is for one ("template <> void C<int>::f() {}",
// or the class named by a typedef of one); 0 for a definition of the template's own member.
u32 specialized_member_inst(Sema* s, u32 fn);
// For the function or variable of a member template of a class template's instance that is defined for that instance
// alone, "template <> template <class U> U S<char *>::v = 9;": the instance of the class. 0 for any other.
u32 member_template_specialization_inst(Sema* s, u32 function);
// The declaration of function `fn` that has its body, if `fn` itself has none: the one of that
// name in the same scope whose type, read in `inst`, is `fn`'s. `fn` if there is none here.
u32 definition_of(Sema* s, u32 fn, u32 inst);
// For an explicit specialization of a function template outside every class template,
// "template <> UEnum* StaticEnum<EColor>() { ... }": the instance of the template it is, in
// *inst, and the template's function; 0 if that is not known.
u32 specialized_template(Sema* s, u32 spec, u32* inst);
// The instance of its variable template that "template <> int v<char> = 2;" (`spec`) is, or 0.
u32 specialized_variable(Sema* s, u32 spec);
// The same for a member template's specialization in instance `owner` of its class template,
// "template <> template <> int C<int>::f<int>(int)".
u32 specialized_member_template(Sema* s, u32 spec, u32 owner, u32* inst);
bool specializes_no_template(Sema* s, u32 spec);
// Fills Sema::special_defs and special_list with the explicit specializations of function
// templates, the first time it is called.
void special_definitions(Sema* s);

// ---- which declarations a pass goes over (sema_types.cpp) -----------------------------------

// The declarations a pass over the translation unit goes over, in the order declared: every one,
// or, of a precompiled prefix that was gone over when its image was made, those listed then.
struct DeclWalk {
    const u32* listed;
    u32 listed_count;
    u32 from;   // and every declaration from this one on
    u32 count;  // of both
};
UC_ASSERT_PLAIN_DATA(DeclWalk);

inline u32 walk_decl(const DeclWalk& w, u32 i) { return i < w.listed_count ? w.listed[i] : w.from + (i - w.listed_count); }

// The walk over `list` (one of the parser's look_ lists) and the declarations after the prefix's
// `looked_over` (the parser's; 0, over every declaration).
// What a declaration of the prefix gives may change when the translation unit declares the same
// name in the same scope again ("extern void F();" of an inline F the prefix defines, which then
// is defined whether used or not), or defines a member of a class ("AInfo::AInfo(...) {...}", for
// which the class has a constructor closure): those are gone over too. Into `scratch`.
DeclWalk walk_decls(const Parser* p, u32 looked_over, const Array<u32>& list, Arena* scratch);

// The declarations the passes that gather something from the whole translation unit look at (the
// members defined outside their class, the specializations, the explicit instantiations, the
// exported classes), in the order declared: found once, and of a precompiled prefix when its image
// was made. A few thousand of an Unreal unit's 400,000.
Slice<u32> noted_decls(Sema* s);

// Whether the class `decl`, or the explicit instantiation, is written "__declspec(spec)" before its name.
bool class_has_declspec(Sema* s, u32 decl, Str spec);

// ---- overloads (sema_overload.cpp) ----------------------------------------------------------

enum class Overload : u8 {
    Unknown,    // not decided here
    None,       // no candidate can take the arguments: for an operator, the built-in one is meant
    Chosen,     // `value` is what the chosen function returns
    AllReturn,  // which is chosen is not decided, but every one that could be returns `value`
};
// Instances of templates that need one another, "A<I>" its "A<I - 1>": a type, a class's bases or layout, or a constant of one worked
// out for another's. False, and reported, where they go too deep, which is most often without end; else instance_end follows.
// (clang's limit is 1024 instances. One may count here for its type, its layout and a constant. And of the stack, where the
// compiler has 224 megabytes, build.py's BIG_STACK: a frame with arguments has room for kMaxCallArgs of them.)
enum : u32 { kMaxNestedInstances = 4096 };
enum : u32 { kMostLevels = 1100 };         // of bases or of members in members, one class in the next, and of the walks through them
enum : u32 { kMostChainedBodies = 1024 };  // and of function bodies, checked one after another, each asking for the next
// (Under AddressSanitizer each frame is several times its size, and the tests' compiler has 760.)
enum : u64 { kInstanceStackBytes = u64{UC_ASAN ? 560 : 140} << 20 };
bool instance_begin(Sema* s, u32 decl);
void instance_too_deep(Sema* s, u32 decl);  // reports it
inline void instance_end(Sema* s) { --s->instances_nested; }
// How deep operands that are only judged (Sema::unevaluated) may nest before one is not judged:
// deep enough for a range adaptor's constraint that asks whether its view's call is noexcept,
// which asks of the view's constructor ("lst | views::take(n)" of MSVC's STL), and a CPO's
// noexcept that asks of an iterator's iter_move, whose own asks of its element's (zip | transform
// of MSVC's STL nests past 16). A nest cut at the limit is not judged, and that stays: a chain of
// more than the limit left the whole function undecided for good.
enum : u32 { kMaxUnevaluated = 32, kMaxCutRetries = 256 };
// Whether one more operand that is only judged is too deep to be: counted in Sema::depth_cuts, so
// that a failure recorded for good (a class's bases, an instance's constraints, a deduced return)
// can be told from one that only the limit cut short, which is computed again from a shallower depth.
inline bool unevaluated_too_deep(Sema* s) {
    if (s->unevaluated <= kMaxUnevaluated) return false;
    ++s->depth_cuts;
    return true;
}
// Whether a failure that was worked out since `cuts` (a read of Sema::depth_cuts) was cut short by that
// limit, and is to be asked again rather than recorded. Only so many are let go that way in a
// translation unit (Sema::cut_retries), or a chain deeper than the limit would ask again at every
// level, once for each.
inline bool cut_short(Sema* s, u32 cuts) {
    if (s->depth_cuts == cuts || s->cut_retries >= kMaxCutRetries) return false;
    ++s->cut_retries;
    return true;
}

struct OverloadResult {
    Overload kind;
    u8 worst;   // Chosen: 1 if every argument fits exactly, 2 if some is promoted or converted, 3 if
                // some goes through a constructor or a conversion function
    u8 implicit;  // Chosen, by resolve_constructor: kImplicit if it is a constructor the class does not declare
    u8 why;       // not Chosen: kWhy, what stood in the way
    bool reversed;  // Chosen, by resolve_operator: the function takes the operands the other way round
    bool given;     // Chosen, by resolve_operator for "==": `decl` is a defaulted operator<=>, and the function the operator== that it gives its class
    bool far;       // Chosen: no argument fits exactly or by a promotion
    bool deleted_arg;  // Chosen: some argument is a class taken by value that its deleted copy constructor cannot make, or is
                       // converted by a constructor or conversion function that is deleted
    bool to_bit_field;  // None: the function chosen takes a bit-field by a reference that could change it
    bool all_far;   // not Chosen, by resolve_operator: of every candidate, viable or maybe, the same
    bool template_seen;  // by resolve_call and resolve_literal_operator: a template of the name was looked at
    bool each_user; // not Chosen, by resolve_operator: every candidate, viable or maybe, takes some operand
                    //   only by a user-defined conversion
    bool surely_ambiguous;  // kWhyAmbiguous between functions that are not templates, nothing maybe,
                            // every argument by a standard conversion: no rule left out decides it
                            // (or between two templates of a namespace certainly as specialized as
                            // each other, function_templates_surely_tied)
    u8 user_operands;  // Chosen: bit i if argument i (operand i, for an operator) goes through a
                       // constructor or a conversion function, or into an ellipsis
    u8 levels;  // Chosen, by resolve_operator: each operand's own level, as in worst, two bits each
                //   from bit 0 (operand 0), for the first four
    Expr value;
    u32 decl;   // Chosen: the function, and the instance it is in
    u32 inst;
    u32 hidden_maker;  // Chosen: a constructor or conversion function that is not public for all, that some argument is converted by
    QualType hidden_from;  // the type of that argument
    Entity base_from;  // Chosen, by constructors_for: a class that some argument is converted from to its base `base_to`, which is
    Entity base_to;    // private or protected in it, or in it more than once (decl 0: none)
    bool base_of_member;    // ... and it is a pointer to a member of `base_to` that is converted, which may also be a virtual base
    QualType list_element;  // Chosen, by resolve_constructor for braces: not 0 if it is the constructor
                            // that takes a std::initializer_list of this type, which the arguments fill
    bool surely_none;  // by resolve_constructor, kind not Chosen: a class that declares constructors, all seen, none
                       // can take the arguments (not for copy-initialization, whose conversion functions
                       // are not looked at here, nor an aggregate made from its members)
    bool number_to_pointer;  // by constructors_for: some constructor was not taken because an argument is a number, no null pointer
                             // as it is written, and its parameter a pointer
    bool list_inner;  // with list_element, of "T{{a, b}}": the inner list fills it, not one element made
                      // of it ([over.match.list]: its elements make no E, so T's constructors are
                      // given {a, b} itself)
    bool tied;        // ... the constructors alone, for one object of another class that a conversion function takes as well as they do
    bool weighed;     // by resolve_constructor for one object of another class: the conversion functions of that class
                      // that make this one were candidates too
    u32 converter;    // ... and this one of them is the best, made or found in `converter_inst`; the rest is the
    u32 converter_inst;  // constructor that would take what it makes, which is not called (Unknown if none can)
    u32 latest;       // by resolve_operator, of a look at every declaration wherever it is: an operator written after this token is
                      // given the same answer by those declared before it
    u32 latest_far;   // ... and one for which the operands' namespaces are looked in whole is after this token
};
UC_ASSERT_PLAIN_DATA(OverloadResult);

// The constructors of class `cls` that make it of `arg` in copy-initialization, its argument by
// standard conversions only (as in the second step of a conversion, [over.best.ics]/4).
OverloadResult constructors_by_standard(Sema* s, QualType cls, const Expr& arg);

// The constructors a class has without declaring them. kImplicitConversion: see OverloadResult::converter. kImplicitAggregate is no constructor at
// all: "T(a, b)" of an aggregate makes its members from the arguments in order, as "T{a, b}"
// would (C++20), where no constructor takes them.
enum : u8 { kImplicitNone, kImplicitDefault, kImplicitCopy, kImplicitMove, kImplicitAggregate, kImplicitConversion };

// Why overload resolution chose no function.
enum : u8 {
    kWhyNone,
    kWhyArgument,     // an argument has no type
    kWhyTooMany,      // more candidates, classes or arguments than are looked at, or a lookup that failed
    kWhyTemplate,     // a function template whose arguments are not deduced could take the call
    kWhyClause,       // a function template whose constraints are not told, its arguments deduced, could take the call
    kWhyConversion,   // a conversion that is not judged decides it
    kWhyAmbiguous,    // no candidate is better than all others by the rules followed
    kWhyNoCandidate,  // nothing found can take the arguments
    kWhyInherited,    // a class that inherits its base's constructors
    kWhyList,         // braces for a class with a constructor that takes std::initializer_list
    kWhyClass,        // the class is not complete, or not known
    kWhyCount,
};
const char* overload_why_name(u8 why);

// The best of an operator's candidates, its functions, those it is rewritten to and the built-in ones weighed together.
struct BestOperator {
    u32 decl;  // 0 for a built-in one
    u32 inst;
    bool rewritten;  // an operator== for "!="
    bool built_in;
    bool against_itself;  // as good as the same operator== with its operands swapped: clang calls it with a warning, but a "requires" says no
};
UC_ASSERT_PLAIN_DATA(BestOperator);
// Whether a class has a conversion function template that is not explicit, or that is not told: with `some_too` also one that takes only
// some types, which a caller that asks it for each type has no need of.
bool may_convert_by_template(Sema* s, QualType type, bool some_too);
// Whether operator `op` (its function's name `name`) takes the operands, one of which is of a class or an enumeration: 1, and then
// `*chosen` says by which; 0 where none does or several do alike; -1 where that is not known. `chosen` may be null.
int operator_fits(Sema* s, u32 function, Tok op, u32 name, const Expr* operands, u32 count, BestOperator* chosen);
// The nearest class above that of `type` whose operator<=> is defaulted, which gives it an operator==; 0 where there is none. (`depth`: 0)
QualType base_given_equality(Sema* s, QualType type, u32 depth);
bool declares_equality(Sema* s, u32 def);
u32 class_around(const Sema* s, u32 fn);

// The operator function `name` (kNameOperatorTok + the token, kNameOperatorCall, ...) for the
// operands, among the members of the first operand's class and the functions that are not
// members, found from function `function` and through the operands' namespaces. With
// `with_reversed`, also with the two operands swapped, as C++20 tries operator==.
// "a = b" by what a class declares and the assignments it is given (sema_overload). How much of the result holds: nothing,
// only that it can not be written, or what was chosen too.
bool converts_by_several(Sema* s, const Expr& value, QualType to);
enum class AssignmentTold : u8 { Nothing, Refusal, All };
OverloadResult assignment_with_implicit(Sema* s, const Expr* operands, bool outside, AssignmentTold* told);
// What "a = b" of a class has, `operands` being a and b, where no operator= does it.
enum class Assigns : u8 {
    Untold,         // some may, or not all is known
    Nothing,        // none takes b
    Deleted,        // the copy the class is given does, which is deleted
    DeletedOfMade,  // and it takes an object that b is converted to
    DeclaredDeleted,  // one does that is written "= delete"
    Several,        // some do, none of them the better
    OperandTied,    // one does, given an object that two constructors make of b equally well
};
Assigns what_assigns(Sema* s, const Expr* operands);
bool class_uses_base_assignment(Sema* s, QualType self);
OverloadResult resolve_operator(Sema* s, u32 function, u32 name, const Expr* operands, u32 count, bool with_reversed);
// A template argument as __PRETTY_FUNCTION__ writes it, a pack as "<a, b>": its length.
u32 sema_print_template_argument_cxx(Sema* s, const TArg& arg, bool typed, char* out, u32 cap);
// Whether a template's parameter is a value one of a deduced type, "auto V".
bool deduced_value_param(Sema* s, u32 param);
// The explicit specialization instance `inst` of a template is made from, or 0.
u32 explicit_specialization_of(Sema* s, u32 inst);
bool template_has_specializations(Sema* s, u32 inst);
// The heads of `name`'s declarations that unqualified lookup finds from namespace scope `scope`, at most `cap`.
u32 namespace_overload_heads(Sema* s, u32 scope, u32 name, u32* heads, u32 cap);
// The function a call of `name` means. `unqualified`: among the functions of that name that
// unqualified lookup finds from function `function` and those in the arguments' namespaces.
// Otherwise among the declarations of the name from `first` in its scope: a class's members, or
// what a qualified name names. `object` is what a member function is called on, or null.
// `written` are the template arguments the call gives the name, "f<int>(x)": only templates are
// then meant.
OverloadResult resolve_call(Sema* s, u32 function, u32 first, u32 name, u32 inst, const Expr* object, const Expr* args, u32 argc,
                            bool unqualified, const TArg* written, u32 written_count);
// The constructor that makes an object of class type `cls` from the arguments: among the
// class's constructors (without the explicit ones for `copy_init`, "T x = a") and the ones the
// class is given without declaring them. Overload::None if no constructor is meant: an
// aggregate initialized with braces. `braces` for "T{a}" and "T x{a}".
OverloadResult resolve_constructor(Sema* s, QualType cls, const Expr* args, u32 argc, bool copy_init, bool braces);
bool copied_list_takes_explicit(Sema* s, QualType cls, const Expr* args, u32 argc);

// Of the constructors `cls` declares from a std::initializer_list alone, the best for `list`, all that is written in
// braces, [over.match.list]. Chosen, None where none takes it, or Unknown.
OverloadResult best_list_constructor(Sema* s, QualType cls, const Expr& list, bool copy_init);
OverloadResult whole_list_constructor(Sema* s, QualType cls, const Expr& list, bool copy_init);
// The braces at `list`, no operand of anything evaluated, as an argument of a call. No type where that is not told.
Expr list_expr(Sema* s, u32 list, Env env);
// The constructor of `cls` that "cls{...}" with the braces at `list` calls. Not Chosen where that is not told.
OverloadResult braced_constructor(Sema* s, QualType cls, u32 list, Env env);
// resolve_constructor, but with `sure`, Overload::None only where the class's constructors were
// all seen and none can take the arguments: an answer, not a gap.
OverloadResult constructors_for(Sema* s, QualType cls, const Expr* args, u32 argc, bool copy_init, bool braces, bool sure);
// How many arguments a call of function `fn` must give; `*count` is how many parameters it declares before a pack, `*pack` whether it has one.
u32 params_needed(Sema* s, u32 fn, u32* count, bool* pack);
// "T x = a", where a is an object of a class that neither is T nor derives from it
// ([over.match.copy]): whether a makes the object itself, by its class's conversion function
// to T, because no constructor of T takes a by standard conversions alone. The constructors
// that take it through a conversion function are not candidates then.
// ("TIoStatusOr<uint64> f() { return FIoStatusBuilder(...) << Text; }": the builder's
// "operator TIoStatusOr<T>()", not TIoStatusOr(FIoStatus) through its "operator FIoStatus()".)
bool converts_itself(Sema* s, QualType cls, const Expr& arg);
// The constructor that initializes an object of class `type` in the body `t` reads, from what
// is written at Node `init`: nothing (0), "(a, b)", "{a, b}", or an expression. `direct` for
// "T x(a)" and "T(a)", not for "T x = a". Overload::None where no constructor is called: an
// aggregate's braces, or a value of the class that the object simply is.
// (sema_expr.cpp: body_constructor with the depth it is asked at.)
OverloadResult constructor_for(Typer* t, QualType type, u32 init, bool direct, u32 depth);
int class_list_value_inits(Sema* s, QualType cls);
int class_value_inits(Sema* s, QualType cls);
int class_value_inits_unended(Sema* s, QualType cls);  // (in a decltype: no destructor is asked for)
// The first token of the expression at `node`.
u32 first_token(const Parser* p, u32 node, u32 depth);
// Whether a conversion function makes the object itself, by returning one of its class: no constructor is called, so the copy or
// move constructor in `r` may be deleted or out of reach.
bool made_by_conversion(Sema* s, const OverloadResult& r);
int constructor_usable(Sema* s, const OverloadResult& r);
OverloadResult body_constructor(Typer* t, QualType type, u32 init, bool direct);
// The literal operator a literal with `suffix` calls from inside `function`, by unqualified
// lookup: `args` are what the literal passes, a string's first character and its length.
OverloadResult resolve_literal_operator(Sema* s, u32 function, u32 at, Str suffix, const Expr* args, u32 argc, const TArg* written = nullptr, u32 written_count = 0, bool of_literal = false);

// What the literal operator a literal with a suffix of the program's own names is called with.
enum class LiteralForm : u8 {
    Value,      // the number, the character, or the string's first character and its length
    Arguments,  // nothing: the literal is its template arguments
    Text,       // the number's characters, as a string
};
struct LiteralCall {
    OverloadResult r;
    LiteralForm form;
};
UC_ASSERT_PLAIN_DATA(LiteralCall);
// The operator called for the number, the character (of type `type`) or the string (whose suffix
// is on token `suffixed`, its elements `element`) written in `function`.
LiteralCall number_literal_call(Sema* s, u32 function, u32 tok);
LiteralCall character_literal_call(Sema* s, u32 function, u32 tok, QualType type);
LiteralCall string_literal_call(Sema* s, u32 function, const Node& n, u32 suffixed, QualType element);
// The suffix a string's or a character's token ends in, on the scratch arena.
Str literal_suffix(Sema* s, u32 tok);
// The suffix of a literal operator named "operator\"\"_x" or "operator\"\" _x", whose "operator" is at `tok`, on the
// scratch arena; empty for another name.
Str named_suffix(Sema* s, u32 tok);
bool has_literal_suffix(Sema* s, u32 decl, Str suffix);
// Whether type `t`, written with a template's parameters, names one where an argument's type
// would be matched against it to deduce the parameter: "T", "const T*", "TFoo<T>". Not in
// "TIdentity<T>::Type", where the parameter is only used.
bool names_deducible(Sema* s, QualType t, u32 depth);
bool similar_types(Sema* s, QualType a, QualType b);
bool param_expands_pack(Sema* s, QualType t);  // type_expands_pack
// Whether `value` converts implicitly to type `to`: 1, 0, or -1 if that is not judged.
int expr_converts(Sema* s, const Expr& value, QualType to);
// Whether a function template's parameter of type `param` surely does not take `arg`, without deducing.
bool template_param_rejects(Sema* s, QualType param, const Expr& arg);
// The one function a call can mean, whose return type its body did not tell ("auto", "decltype(auto)"): its body is read,
// to say what is wrong there.
void want_undeduced_body(Sema* s, u32 fn, u32 inst);
// Which conversion of `value` is the better one, [over.ics.rank]: 1 to type `a`, -1 to type `b`, 0 neither or not judged.
int expr_conversion_order(Sema* s, const Expr& value, QualType a, QualType b);
// A function that a call of an object of a class derived from lambdas may mean, the arguments of one call converting to its parameters.
struct CalledFunction {
    QualType type;
    u32 index;          // its place among those looked at
    u32 object_quals;   // those of the object it takes
    bool takes_object;  // as its first parameter, "[](this auto&& self)"
    bool by_pointer;    // called through the pointer to a function its lambda converts to
    bool generic;
};
UC_ASSERT_PLAIN_DATA(CalledFunction);
// Which of two such functions takes the object and the arguments by better conversions: -1 for `a`, 1 for `b`, 0 for neither, where
// `crossed` says whether each takes one better.
int called_functions_order(Sema* s, const Expr& object, const Expr* args, u32 argc, const CalledFunction& a, const CalledFunction& b, bool* crossed);
bool expr_copy_deleted(Sema* s, const Expr& value, QualType to);
// Whether the operand of a conditional, an xvalue beside a "const T" lvalue of its class T, is taken as a const one: the result is an object
// copied from it, not moved, "c ? kept : MoveTemp(x)" ([expr.cond]/4.1 and /6, as clang-cl has them).
bool conditional_operand_becomes_const(Sema* s, const Expr& operand, const Expr& other);
// Whether an object of class `cls` can be made into `to` by one of its conversion functions,
// its bases' included: 1 if so, 0 if not, -1 if that is not known.
int converts_by_function(Sema* s, QualType cls, QualType to);
// Whether class `record` is an aggregate with no bases, virtuals or (C++20) constructors of its own, whose
// members are all fields.
bool plain_aggregate(Sema* s, QualType record);
// How many slots the members of union `layout` share in a constant; the one after them is the number of the member it has.
u32 union_slots(Sema* s, const RecordLayout* layout, u32 depth);
// Whether `cls` is an aggregate although it declares constructors (C++17 and before).
bool aggregate_declaring_constructors(Sema* s, QualType cls);
int constructor_is_explicit(Sema* s, u32 fn, u32 inst);
// Whether a call of `fn` of instance `inst` may throw: 0, 1, or -1 where that is not told.
int function_throws(Sema* s, u32 fn, u32 inst, u32 depth);
int default_constructor_is_explicit(Sema* s, QualType cls, u32 fn, u32 inst);
int const_default_inits(Sema* s, QualType type, u32 depth);
// Whether the implicit default constructor of the class `type` is certainly deleted.
bool implicit_default_deleted(Sema* s, QualType type);
// The type "decltype(operand)" names, for the "decltype" at token `tok` read in `env`: from the
// expression typer, where it is written inside a function and its operand has a type there.
// 0 if not. *invalid if it is a function template's trailing return type and the operand is
// ill-formed with the instance's arguments: a substitution failure.
QualType decltype_type(Sema* s, u32 tok, Env env, bool* invalid);
// The template arguments written in "f.operator()<A, B>", the Node `member`, put in Sema::explicit_own for the call that follows. False if one is not known.
bool unevaluated_explicit_args(Sema* s, u32 member, Env env);
// The type of the expression at `node`, which is not evaluated ("sizeof(f((T*)nullptr))"),
// read in `env`. 0 if it is not known; *invalid if it is ill-formed there.
QualType unevaluated_type(Sema* s, u32 node, Env env, bool* invalid);
Expr unevaluated_expr(Sema* s, u32 node, Env env, bool* invalid);  // the same, with its category; type 0 if not known
// Its value category (kLvalue, ...), or -1 where it is not known.
int unevaluated_category(Sema* s, u32 node, Env env);
// Whether the "&x" at `node` calls an operator& the program declares, and so is not x's address (or is no "&x").
bool own_address_operator(Sema* s, u32 node, Env env);
// The data member it names, "x.m", "p->m" or "A::m", and the instance its class is in; 0 if it names none.
u32 unevaluated_member(Sema* s, u32 node, Env env, u32* inst);

// Whether a using-directive is written in function `from`'s body before token `before`, in a block that is still open there.
bool block_directives_open(Sema* s, u32 from, u32 before);

// ---- C (sema_c_init.cpp) ----
// Rewrites each initializer list of a C translation unit that has designators into a
// positional one, as sema and the emitter read lists (sema_begin calls it).
void c_designated_inits(Sema* s);
// The operator function the operator expression at `node` calls in `env` (its declaration and
// instance), as typing it chooses. False for a built-in operator or one not decided.
bool unevaluated_invalid(Sema* s, u32 node, Env env);
// The operator function an "operator@" at token `tok` names (kNameOperatorTok + the token, ...), or 0.
u32 expr_operator_name(Sema* s, u32 tok);
// (*reversed, where given: whether it takes the operands the other way round, C++20's "b == a".)
bool operator_function(Sema* s, u32 node, Env env, u32* fn, u32* inst, bool* reversed);
// The lambda's closure among the bases of the object of class type `object` that call `call` of it is a call of; 0 where it calls none.
QualType called_closure_base(Sema* s, QualType object, u32 call, Env env);
// The lambda's closure that call `call` is a call of, as its typing chose; 0 for any other.
QualType called_closure(Sema* s, u32 call, Env env);
// For a requirement of a requires-expression: whether the expression at `node` is well-formed
// read in `env` (the concept with its arguments), as far as that is certain: 1, 0 or -1. With
// 1, *of_expression is what decltype((expression)) is.
int requirement_expr(Sema* s, u32 node, Env env, QualType* of_expression);
// Whether a class models one of Unreal's concepts for these template arguments: whether the
// expressions in the "decltype" that its member template "Requires" returns are well-formed
// with them, which is what TModels_V asks through &Concept::template Requires<Args...>.
// 1, 0, or -1 if that is not certain.
int requires_member_models(Sema* s, QualType concept_type, const TArg* args, u32 count);
// What a class object is where a built-in operator needs a number, an enum or a pointer: the
// result of its conversion function to one. 1 with *out if the class and its bases have exactly
// one such type to convert to (`explicit_too` counts explicit ones, as a condition does), 0 if
// they have none, -1 if there are several or it cannot be told.
int class_scalar_conversion(Sema* s, const Expr& object, bool explicit_too, Expr* out);
// What a built-in operator takes an operand of a class as, by the operator and the operand beside it: zero is a number before a
// pointer.
struct OperandWanted {
    QualType beside;   // the other operand's type where that is a pointer or an enumeration it is compared with, else 0
    bool pointer;      // a pointer before a number: "*x", "x[i]", "x == p", "x - p"
    bool any_pointer;  // one to void too
    bool member;       // a pointer to a member: the right operand of "p->*m"
    bool place;        // what can be changed, by a function that gives a reference to it: "++x", "x += 1"
    Entity by;         // this conversion function, whatever the others say; 0 where it is not chosen yet
    bool integer;      // an integer or an enumeration alone: the condition of a "switch"
    bool truth;        // a bool: an operand of "!x", "x && y" and "x || y"
};
UC_ASSERT_PLAIN_DATA(OperandWanted);
// Which of the built-in operators `op` ([over.built]) takes `operands`, one of them an object of a class that has several conversion
// functions: the function for each such operand, or none (`by` 0) where that is not certain or there is no choice. `tied`: two take
// them equally well, "a - a" of a class that converts to int and to char*. (Tok::LSquare: "a[i]". Tok::Question: the last two
// operands of "c ? a : b".)
struct BuiltInChoice {
    Entity by[2];
    bool tied;
};
UC_ASSERT_PLAIN_DATA(BuiltInChoice);
BuiltInChoice built_in_choice(Sema* s, Tok op, const Expr* operands, u32 count);
// (`object`: the operand. `beside`: the other one, of type 0 for none. `first`: `object` is the left one.)
OperandWanted operand_wanted(Sema* s, Tok op, const Expr& object, const Expr& beside, bool first);
// The pointer to a function that implicit conversion functions of `object`'s class make of it, or 0: none does, several do, or it is not told.
QualType class_function_pointer(Sema* s, const Expr& object);
// class_scalar_conversion for an operand of a built-in operator: of several implicit ones, the one the operator takes.
int class_operand_conversion(Sema* s, const Expr& object, bool explicit_too, Expr* out, OperandWanted wanted);
// The function that conversion is by; 0 if there is none, or it is not told.
u32 class_operand_function(Sema* s, const Expr& object, bool explicit_too, OperandWanted wanted);
u32 class_converts_from_base(Sema* s, QualType cls);
u32 class_operand_function(Sema* s, QualType cls, bool explicit_too, u32* inst, OperandWanted wanted);
// Whether an object of a class converts to `to`, a number or a pointer, by a conversion function
// (explicit ones too) or a lambda's closure it derives from: 1, 0, or -1 if that is not known.
int class_scalar_conversion_to(Sema* s, const Expr& object, QualType to);
u32 class_scalar_function(Sema* s, QualType cls, bool explicit_too, u32* inst);
// Whether `init`, the initializer of a variable or member, is written "x(a)" or "x{a}", not "x = a" or "x = {a}".
bool direct_initialized(const Sema* s, u32 init);
// Whether conversion function `a` binds an object of `cls` (a reference to the class where the object's category is known) better
// than `b` does, which decides before what they convert to, [over.match.best].
bool conversion_binds_better(Sema* s, QualType cls, u32 a, u32 a_inst, u32 b, u32 b_inst);
// The conversion function that gives a value of type `to`, a number, an enumeration or a pointer, from an object of `from` (a
// reference to the class where the object's category is known), [over.match.conv]: of those of the class and its bases that give
// `to` or what a standard conversion makes one, the one that binds the object best, then the one whose result converts best, then
// one that is not a template. `direct`: a cast, "T x(object)" or a condition, which explicit ones take part in. 1 with *fn, the
// instance it is a member in and `*holder`, the class it is a member of; 0 if there is none, -1 if that is not decided here. `to` a
// reference: the one it is bound by, [over.match.ref], one that gives an lvalue it can refer to first where it is to an lvalue.
int value_conversion(Sema* s, QualType from, QualType to, bool direct, u32* fn, u32* inst, QualType* holder);
// Whether one conversion function of the class of `object` is the best that gives an lvalue (else an xvalue) that a reference to `to`,
// a number, an enumeration or a pointer with its qualifiers, is bound to directly.
bool class_refers_to(Sema* s, const Expr& object, QualType to, bool to_lvalue);
// Whether `object`, of a class whose conversion functions are all known, is converted to `to`, a number, an enumeration or a pointer, by none.
bool class_converts_to_no(Sema* s, const Expr& object, QualType to, bool direct);
// The same as value_conversion, but 0 where two are as good or the one chosen is deleted too, and what the function gives in *value.
int class_makes_value(Sema* s, const Expr& object, QualType to, bool direct, Expr* value);
// Of the conversion functions to the type `found` gives in its class, "a.operator T()": the one an object with qualifiers `quals`,
// an rvalue or not, calls. `found` itself where that is not decided here.
u32 conversion_named(Sema* s, u32 found, u32 inst, u32 quals, bool rvalue);
// The one conversion function of class `cls` to a pointer that is not explicit, with the instance
// it is a member in ("Ref == nullptr" beside its operator bool); 0 if none or several.
u32 class_pointer_function(Sema* s, QualType cls, u32* inst);
// Whether class `cls` certainly converts to no pointer: false where it does, by one function or several, or that is not known.
bool class_converts_to_no_pointer(Sema* s, QualType cls);
// The same of numbers: false where it converts to one, or to a bool, or that is not known.
bool class_converts_to_no_number(Sema* s, QualType cls);
bool class_converts_to_values_only(Sema* s, QualType cls);
// Whether every conversion function of the class that is not explicit is a template's, of which there is one at least.
bool class_converts_by_templates_only(Sema* s, QualType cls);
// The conversion function to a pointer or reference to function whose function takes these arguments, a surrogate call
// function ([over.call.object]), ranked among all of the class's and its bases' as overload resolution ranks. 0 where
// there is none or it is not told.
// What else surrogate_function can tell where it chooses none: that two fit equally well, or that certainly none takes
// the arguments.
enum class Surrogates : u8 { Unknown, Tied, None };
u32 surrogate_function(Sema* s, const Expr& object, const Expr* args, u32 argc, u32* inst, Surrogates* told = nullptr);
// The same of those to what converts to a number (a scoped enumeration does not): for a cast to
// a number.
u32 class_number_function(Sema* s, QualType cls, bool explicit_too, u32* inst);
// The conversion function of class `from` (its own, or else a base's; an explicit one only with
// `explicit_too`, as direct-initialization takes it) that gives an object of class `to`, with
// the instance it is in; 0 if there is none.
u32 class_conversion_to(Sema* s, QualType from, QualType to, u32* inst, bool explicit_too);
// Whether a static_cast of a class to a reference to another finds several conversion functions, explicit ones too, none the best.
bool cast_to_reference_tied(Sema* s, const Expr& value, QualType to);
// What an object of a class is made for, by class_converter.
enum class Bound : u8 {
    Value,  // another object
    LRef,   // a "const T&", or a "T&" whose T is given without its qualifiers
    RRef,   // a "T&&"
    LRefToMutable,  // a "T&" whose T is certainly not const
};
// By a reference to `referred`, with its qualifiers; or by one of type `reference`.
inline Bound bound_to(Sema* s, QualType referred, bool rvalue) {
    return rvalue ? Bound::RRef : (qt_quals(canonical(s, referred)) & kQualConst) != 0 ? Bound::LRef : Bound::LRefToMutable;
}
inline Bound bound_by(Sema* s, QualType reference) {
    const Type t = canonical_type(s, reference);
    return bound_to(s, t.a, t.kind == TypeKind::RValueRef);
}
// class_conversion_to for an object of an unrelated class `to` (`from`: a reference to it, or its class where it is an lvalue),
// but 0 where a constructor of `to` is better than each conversion function, or where the one chosen gives an object of a derived class.
// (`to` with the qualifiers of what a reference refers to, where they are known.)
u32 class_converter(Sema* s, QualType from, QualType to, u32* inst, bool explicit_too, Bound bound);
// The same, one that gives an object of a class derived from `to` too: what a constructor that takes a `to` is given.
u32 class_or_derived_converter(Sema* s, QualType from, QualType to, u32* inst, bool explicit_too, Bound bound);
bool class_conversion_deleted(Sema* s, QualType object, QualType to, bool explicit_too);
// The constructor or conversion function that `value` is converted to `to` by, implicitly or, `explicit_too`, not: 0 where none is or it
// is not told. `deleted`: it certainly is one declared "= delete", which may not be the one returned.
// `ambiguous`: a constructor and a conversion function take it, and neither is better.
u32 conversion_maker(Sema* s, const Expr& value, QualType to, bool explicit_too, bool* deleted, bool* ambiguous);
// Whether the reference `to`, made from an object of a class that is converted to what it refers to, is bound to a temporary (1) or to what a
// conversion function returns a reference to (0). -1 if not told. (`explicit_too`: "T& r(object)".)
int reference_from_temporary(Sema* s, const Expr& value, QualType to, bool explicit_too);
bool class_conversion_ambiguous(Sema* s, QualType from, QualType to);
// Whether an object of a class is certainly converted to `to`, a number, an enumeration, a pointer or an lvalue reference to
// one, by no best conversion function: two are equally good, or the best is of a base that the class has twice.
// (`direct`: "T x(object)" and a condition, which take an explicit function to that type too.)
bool conversion_templates_tied(Sema* s, const Expr& object, QualType to);
bool class_conversion_tied(Sema* s, const Expr& object, QualType to, bool direct);
// Whether the lambda's closure of type `closure` is certainly no base of class `cls`.
bool closure_is_no_base(Sema* s, const Type& cls, QualType closure);
// Whether it is one: 1, 0, or -1 if that is not known.
int closure_is_base(Sema* s, const Type& cls, QualType closure);
// How many explicit conversion functions of the class of `object` give a reference that a reference `to` binds to directly.
u32 explicit_reference_conversions(Sema* s, const Expr& object, QualType to);
// The same of "delete object", which takes whichever pointer the class converts to: it converts to more than one, [conv]/5.
bool class_conversion_several(Sema* s, const Expr& object);
// Whether the class certainly has no conversion function that "delete" can use, so that no object of it converts to a pointer.
bool class_converts_to_nothing(Sema* s, const Type& c);

// Whether class `c` certainly has no conversion function, its own or a base's.
bool class_has_no_conversions(Sema* s, const Type& c);  // certainly no conversion function, its own or a base's
// The same of "switch (object)", which takes whichever integer or enumeration the class converts to.
bool class_conversion_several_integers(Sema* s, const Expr& object);
// Whether the class of `object` has certainly no conversion function to the enumeration `to`.
bool class_gives_no(Sema* s, const Expr& object, QualType to);
// Whether surely no built-in "c ? object : other" takes it with `other`, a number, an enumeration or a std::nullptr_t: no function or template of
// its class converts it to what one is taken as.
bool class_shares_no_scalar(Sema* s, const Expr& object, const Expr& other);
// Whether no implicit conversion function of its class gives `object` as what has a type in common with `other`, a number, an enumeration
// or a pointer, for "c ? a : b", and all of them are known.
bool class_shares_no_type(Sema* s, const Expr& object, const Type& other);
// Whether the field `decl` is a "__declspec(property(...))".
bool field_is_property(Sema* s, u32 decl);
// Whether "T x = object;" of a class T is ambiguous: a constructor of T and a conversion function of the object's class make it, and
// neither is better. The same of "const T& x = object;" and "T&& x = object;".
bool class_made_two_ways(Sema* s, const Expr& object, QualType to);
// Whether one of the class's conversion functions, the best of them and public, gives what `to` is made of or bound to, a class or a
// reference to one that no constructor makes of the object. False too where that is not told.
bool class_given(Sema* s, const Expr& object, QualType to);
// The conversion function of `from` that gives an object of a class derived from `to` where class_converter finds none: by reference, or
// by value.
u32 class_conversion_to_base(Sema* s, QualType from, QualType to, bool from_const, bool rvalue, u32* inst, bool explicit_too, Bound bound);
// Whether one operand of "c ? a : b", one of the two of a class, is made to match the other, [expr.cond]/4.
enum class Unified : u8 {
    Untold,
    No,
    Yes,
    Several,  // by two functions alike
};
// *made: what `from` is then.
Unified operand_unified(Sema* s, const Expr& from, const Expr& to, Expr* made);
// How many conversion functions of a class, explicit ones aside, give something other than a class, or a type of kind `only` alone; -1
// where that is not told.
int class_gives_scalars(Sema* s, QualType type, TypeKind only = TypeKind::None);
bool class_gives_only_bool(Sema* s, QualType type);
u32 class_conversion_to_derived_value(Sema* s, QualType from, QualType to, bool from_const, bool rvalue, u32* inst, bool explicit_too, Bound bound);
u32 class_conversion_to_part(Sema* s, QualType from, QualType to, bool from_const, bool rvalue, u32* inst);
// "template <class T> operator Box<T>() const;": conversion function template `tmpl`, a member
// in `parent`, with its arguments deduced from the class `to` that is wanted. 1 with the
// instance, 0 if it does not convert to that, -1 if that is not decided. (Or from a reference to it, with its qualifiers.)
int deduce_conversion(Sema* s, u32 tmpl, u32 parent, QualType to, u32* inst_out, QualType object = 0);
u32 conversion_for_object(Sema* s, u32 fn, u32 inst, QualType object);
// Of the function templates named as function template `found` is (in instance `found_inst`),
// the one instance whose function is of type `wanted`, the address given to a pointer to it.
// (With `written`: "&f<short>", the arguments written, which functions that are no templates do not take.)
bool template_function_for(Sema* s, u32 found, u32 found_inst, QualType wanted, u32* decl, u32* inst, u32 place = 0, const TArg* written = nullptr, u32 written_count = 0);
// (`wanted` may be a pointer to that type, which takes no non-static member function, or a pointer to a member, which takes no other.)
// What it is for a parameter or a variable of type `type`, a pointer or a reference to a function; 0 for any other type.
QualType function_wanted(Sema* s, QualType type);
// The functions that `written`, arguments written after a name found as `decl` of `inst`, say all of: each template's that takes them and has no
// parameter left (at most 4), of two of one type the more specialized. *none: no template takes them. *maybe, where given: whether one does is
// not known. False if that is not told. (`name_tok`: where the name was looked up, for those beside it; 0: not said.)
bool written_template_functions(Sema* s, u32 decl, u32 inst, u32 name_tok, const TArg* written, u32 written_count, u32* fns, u32* insts, u32* count,
                                bool* none, bool* maybe);
// template_function_for, for an argument that names function templates (Expr::address_set).
bool template_argument_for(Sema* s, const Expr& arg, QualType wanted, u32* decl, u32* inst);

// ---- type traits (sema_traits.cpp) ----------------------------------------------------------

// __is_enum(T) and the like: the TypeTrait node's value.
bool eval_type_trait(Sema* s, u32 node, Env env, Value* out, Why* why);
// Whether the trait at token `tok` is a size_t: __array_rank and __array_extent. The others are bool.
bool trait_is_a_number(Sema* s, u32 tok);
bool class_copy_deleted_by_members(Sema* s, u32 decl, u32 inst);
// Whether the function chosen takes a by-value parameter of a class that the lvalue given cannot be copied to.
bool by_value_copy_impossible(Sema* s, const OverloadResult& r, const Expr* args, u32 argc, u32 user);
// The same of the parameter alone, of the type `param`: also of an element of an array and a member of an aggregate given `arg`.
bool copy_impossible(Sema* s, QualType param, const Expr& arg, u32 user, bool let_end = false);
// The same of a function of type `ft`, a pointer's. `let_end`: as class_constructible_from has it.
bool by_value_copy_impossible_to(Sema* s, Type ft, const Expr* args, u32 argc, u32 user, bool let_end = false);
bool class_implicit_copy_deleted(Sema* s, u32 decl, u32 inst);
bool class_copy_never_made(Sema* s, u32 decl, u32 inst, bool assign, u32 depth, bool moving = false);
bool class_destructor_never_made(Sema* s, u32 decl, u32 inst, u32 depth);
// Whether the lvalue `arg` of the class `cls`, not const, makes another by the "C(C&)" the class is given, where its "C(const C&)" is deleted
// or not there: a member or base takes no const object, and another's constructor template takes this one.
bool copied_from_non_const(Sema* s, QualType cls, const Expr& arg);
// Whether a value of type `source` can be assigned to `target` (a reference type for an lvalue),
// as __is_assignable says: 1, 0, or -1 where that is not decided.
int assignable_types(Sema* s, QualType target, QualType source);
// Whether no template parameter is of the class `type`, [temp.param]/6 (`depth`: 0).
bool certainly_not_structural(Sema* s, QualType type, u32 depth);
bool class_may_use(Sema* s, Entity cls, u32 user);
// Whether `member`, a constructor or a conversion function of an object of type `object`, is not public there: private or protected in its
// class, or of a base that is.
bool member_not_public(Sema* s, u32 member, QualType object);
bool member_type_hidden(Sema* s, u32 from, u32 member, Entity named);
bool class_end_barred(Sema* s, QualType type, u32 user);
int constructing_throws(Sema* s, const QualType* types, u32 count);
// Whether "to = from" of two objects of one class may throw, by the assignment operator it takes: 1, 0, or -1 if not told.
int assigning_throws(Sema* s, const Expr& to, const Expr& from);
// Whether copying an object of class `to` from a `from` as an argument is, which no explicit constructor does, may throw: 1, 0 or -1 as above; 2
// where the constructor is the one that "T x(from)" calls.
int copying_by_another_throws(Sema* s, QualType to, QualType from);

// Whether making a `to`, a parameter's type, from `from` may throw: 1 if it may, 0 if not, -1 if that is not told.
int making_throws(Sema* s, const Expr& from, QualType to);
// Whether copying (or moving) a closure may throw: 0, 1, or -1 if not told.
int closure_copy_throws(Sema* s, QualType closure, bool move);
// Whether `type` is trivial (__is_trivial): 1, 0, or -1 where that is not decided.
int type_is_trivial(Sema* s, QualType type);

// ---- printing (sema_print.cpp) --------------------------------------------------------------

// "struct", "class", "union" or "__interface": the key class `def` is declared with.
const char* sema_class_keyword(Sema* s, u32 def);
// For SemaOptions::trace: a line saying that class definition `def` in `inst` is not laid out
// because of `member` (a field, or 0 for a base), and why.
void trace_not_laid_out(Sema* s, u32 def, u32 inst, u32 member, Why why);

// ---- tokens ---------------------------------------------------------------------------------

inline const PpToken& tok_at(const Sema* s, u32 tok) { return s->p->toks.data[tok]; }
inline Kw kw_at(const Sema* s, u32 tok) { return kw_of(s->p->toks.data[tok]); }
inline bool tok_is(const Sema* s, u32 tok, Tok kind) { return s->p->toks.data[tok].kind == kind; }
// Whether the lambda at node `lambda` is written "[]": its closure holds nothing, an empty class
// of one byte, known before the generator lays it out.
inline bool lambda_captures_nothing(const Sema* s, u32 lambda) { return tok_is(s, s->p->nodes.data[lambda].tok + 1, Tok::RSquare); }
// Whether it writes a capture, "[x]" or "[&, x]": not "[&]" or "[=]", which capture what the body uses, nor a pack, which may be empty.
bool lambda_captures_something(const Sema* s, u32 lambda);
// At ( [ or {: the token after the matching closer, not beyond `end`.
u32 skip_group(const Sema* s, u32 tok, u32 end);
// At a template argument list's "<": the token after it, from what the parser recorded, or 0.
u32 skip_template_args(const Sema* s, u32 tok);
// Whether instance `inst` (or 0) has no argument for template parameter `param`: one of a template inside those it is an instance of.
bool param_without_argument(Sema* s, u32 param, u32 inst);
// At a template argument list's "<": the token after its last argument, or 0.
u32 template_args_end(const Sema* s, u32 tok);
// Whether a declaration is written with the specifier `kw` ("static", "constexpr", "mutable").
bool has_specifier(Sema* s, u32 decl, Kw kw);
void check_vexing_parse(Sema* s, u32 decl);
bool has_hidden_special(Sema* s, QualType type, u32 what, bool private_only = false);
bool part_refuses_special(Sema* s, QualType type, u32 what, u32 source_quals);
bool closure_has_special(Sema* s, QualType closure, u32 kind, bool trivial);
// What the constant or constexpr variable `decl` is worth, in the instance `inst` of its class (sema_const.cpp).
bool named_constant_value(Sema* s, u32 decl, u32 inst, Value* out, Why* why);
// Whether an object of `type` has a member declared mutable (sema_const.cpp).
bool has_mutable_member(Sema* s, QualType type, u32 depth);
// A hash of function `fn` in instance `inst` that two instances with the same arguments share
// (sema_expr.cpp body_key), and whether two instances have the same arguments: deduction makes
// a new instance for each call.
u64 function_inst_key(Sema* s, u32 fn, u32 inst);
bool same_inst_args(Sema* s, u32 x, u32 y);
// Attributes at `tok` ([[...]], __declspec, __attribute__, alignas): the token after them.
u32 skip_attribute(const Sema* s, u32 tok, u32 end);
Str ident_text(const Sema* s, u32 ident);
// The lanes of an ext_vector_type vector that "v.xy" or "v.s01" names (up to 16): false if the name is neither.
bool vector_swizzle_lanes(Str name, u32 lanes, u32* picked, u32* count);
bool vector_union_member(Sema* s, Str name, u32 size, QualType* element, u32* count);
// The number a Number token spells, if it is a plain integer.
bool token_integer(const Sema* s, u32 tok, u64* out);

// Whether each of a template-id's arguments is known: none dependent, unsupported or a pack's expansion.
bool template_args_known(const Sema* s, const TArg* args, u32 count);

// Puts namespace scope `scope` and its inline namespaces, and theirs, in `out`: a template of any of them can be specialized in it.
u32 with_inline_namespaces(const Parser* p, u32 scope, u32* out, u32 cap);
// Whether `name` is "_", which any number of variables, bindings and members of one place may have.
bool is_placeholder_name(Sema* s, u32 name);

}  // namespace uc
