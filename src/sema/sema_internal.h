// What the files of semantic analysis share.
#pragma once

#include "parse/parse_internal.h"
#include "sema/sema.h"

namespace uc {

// ---- types (sema_types.cpp) -----------------------------------------------------------------

QualType type_builtin(Sema* s, Builtin b);
QualType type_pointer(Sema* s, QualType pointee);
QualType type_reference(Sema* s, QualType referee, bool rvalue);
QualType type_member_pointer(Sema* s, QualType pointee, QualType cls);
QualType type_array(Sema* s, QualType element, u64 bound, bool incomplete);
QualType type_function(Sema* s, QualType ret, const QualType* params, u32 count, u16 flags);
QualType type_record(Sema* s, u32 class_decl);
QualType type_enum(Sema* s, u32 enum_decl);
QualType type_typedef(Sema* s, u32 typedef_decl, QualType underlying);
QualType type_vector(Sema* s, QualType element, u32 bytes);
QualType type_unresolved(Sema* s, Why why, u32 tok);
// `type` as named by tokens [first, end): sugar that prints those tokens.
QualType type_written(Sema* s, QualType type, u32 first, u32 end);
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

DeclInfo* info_of(Sema* s, u32 decl);
// The declaration that stands for a class or enum as a type: its first declaration in its scope.
u32 tag_key(Sema* s, u32 decl);
// The definition of the class or enum `key` names, or 0.
u32 tag_definition(Sema* s, u32 decl);
// Inside a template: what is declared there depends on its parameters.
bool decl_is_dependent(const Sema* s, u32 decl);
// The type written as a type-id in tokens [first, end): decl-specifiers and an abstract declarator.
QualType read_type_id(Sema* s, u32 first, u32 end);
// The type a name at `name_tok` stands for, with template arguments ending at `end` if any.
QualType read_type_name_at(Sema* s, u32* pos, u32 end);
// The value of alignas / __declspec(align) / __attribute__((aligned)) among [first, end), or 0.
u32 read_align_attributes(Sema* s, u32 first, u32 end, bool* no_unique_address);
const DeclSyntax* syntax_or_null(const Sema* s, u32 decl);
// The token after a type's name written at `tok`: its qualifiers, components and template arguments.
u32 written_name_end(const Sema* s, u32 tok);
// Whether two types are the same, where an Unresolved part counts as the same when it is written
// with the same tokens naming the same declarations. Templates are not instantiated yet, so
// this is what tells "void f(TArray<int>&)" overrides "virtual void f(TArray<int>&)".
bool same_type_as_written(Sema* s, QualType a, QualType b, u32 depth);

// ---- constants (sema_const.cpp) -------------------------------------------------------------

struct Value {
    u64 bits;
    u8 width;  // 32 or 64 (smaller types are promoted)
    bool is_unsigned;
};
UC_ASSERT_PLAIN_DATA(Value);

bool eval_node(Sema* s, u32 node, Value* out);
// The value as a number of the given integer type's width and sign.
Value value_convert(const Sema* s, Value v, QualType to);
inline i64 value_signed(Value v) {
    if (v.width == 64) return static_cast<i64>(v.bits);
    return static_cast<i64>(static_cast<i32>(static_cast<u32>(v.bits)));
}
bool builtin_is_integer(Builtin b);
bool builtin_is_signed(Builtin b);
u32 builtin_size(Builtin b);

// ---- tokens ---------------------------------------------------------------------------------

inline const PpToken& tok_at(const Sema* s, u32 tok) { return s->p->toks.data[tok]; }
inline Kw kw_at(const Sema* s, u32 tok) { return kw_of(s->p->toks.data[tok]); }
inline bool tok_is(const Sema* s, u32 tok, Tok kind) { return s->p->toks.data[tok].kind == kind; }
// At ( [ or {: the token after the matching closer, not beyond `end`.
u32 skip_group(const Sema* s, u32 tok, u32 end);
// At a template argument list's "<": the token after it, from what the parser recorded, or 0.
u32 skip_template_args(const Sema* s, u32 tok);
// Attributes at `tok` ([[...]], __declspec, __attribute__, alignas): the token after them.
u32 skip_attribute(const Sema* s, u32 tok, u32 end);
Str ident_text(const Sema* s, u32 ident);
// The number a Number token spells, if it is a plain integer.
bool token_integer(const Sema* s, u32 tok, u64* out);

}  // namespace uc
