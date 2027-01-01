// The words the parser treats specially: C++20's keywords, the Microsoft and GNU ones clang-cl
// accepts, and the built-in type traits.
#pragma once

#include "base/core.h"

namespace uc {

// X(name, "spelling"). Several spellings may share a meaning: the parser switches on the
// first of them and UC_KEYWORD_ALIASES maps the others to it.
#define UC_KEYWORDS(X) \
    X(alignas_, "alignas") X(alignof_, "alignof") X(asm_, "asm") X(auto_, "auto") X(bool_, "bool") X(break_, "break") \
    X(case_, "case") X(catch_, "catch") X(char_, "char") X(char8_t_, "char8_t") X(char16_t_, "char16_t") \
    X(char32_t_, "char32_t") X(class_, "class") X(concept_, "concept") X(const_, "const") X(consteval_, "consteval") \
    X(constexpr_, "constexpr") X(constinit_, "constinit") X(const_cast_, "const_cast") X(continue_, "continue") \
    X(co_await_, "co_await") X(co_return_, "co_return") X(co_yield_, "co_yield") X(decltype_, "decltype") \
    X(default_, "default") X(delete_, "delete") X(do_, "do") X(double_, "double") X(dynamic_cast_, "dynamic_cast") \
    X(else_, "else") X(enum_, "enum") X(explicit_, "explicit") X(export_, "export") X(extern_, "extern") \
    X(false_, "false") X(float_, "float") X(for_, "for") X(friend_, "friend") X(goto_, "goto") X(if_, "if") \
    X(inline_, "inline") X(int_, "int") X(long_, "long") X(mutable_, "mutable") X(namespace_, "namespace") \
    X(new_, "new") X(noexcept_, "noexcept") X(nullptr_, "nullptr") X(operator_, "operator") X(private_, "private") \
    X(protected_, "protected") X(public_, "public") X(register_, "register") X(reinterpret_cast_, "reinterpret_cast") \
    X(requires_, "requires") X(return_, "return") X(short_, "short") X(signed_, "signed") X(sizeof_, "sizeof") \
    X(static_, "static") X(static_assert_, "static_assert") X(static_cast_, "static_cast") X(struct_, "struct") \
    X(switch_, "switch") X(template_, "template") X(this_, "this") X(thread_local_, "thread_local") \
    X(throw_, "throw") X(true_, "true") X(try_, "try") X(typedef_, "typedef") X(typeid_, "typeid") \
    X(typename_, "typename") X(union_, "union") X(unsigned_, "unsigned") X(using_, "using") X(virtual_, "virtual") \
    X(void_, "void") X(volatile_, "volatile") X(wchar_t_, "wchar_t") X(while_, "while") \
    /* Microsoft and GNU */ \
    X(int8, "__int8") X(int16, "__int16") X(int32, "__int32") X(int64, "__int64") X(int128, "__int128") X(int128_t, "__int128_t") X(uint128_t, "__uint128_t") \
    X(float128, "__float128") X(float16, "_Float16") X(complex_, "_Complex") X(bitint, "_BitInt") X(bf16, "__bf16") X(declspec, "__declspec") X(attribute, "__attribute__") \
    X(cdecl_, "__cdecl") X(stdcall_, "__stdcall") X(fastcall_, "__fastcall") X(thiscall_, "__thiscall") \
    X(vectorcall_, "__vectorcall") X(regcall_, "__regcall") X(pascal_, "__pascal") X(forceinline, "__forceinline") X(ptr32, "__ptr32") X(ptr64, "__ptr64") \
    X(sptr, "__sptr") X(uptr, "__uptr") X(w64, "__w64") X(unaligned, "__unaligned") X(restrict_, "__restrict") \
    X(seh_try, "__try") X(seh_except, "__except") X(seh_finally, "__finally") X(seh_leave, "__leave") \
    X(extension, "__extension__") X(typeof_, "__typeof__") X(nullability, "_Nullable") X(uuidof, "__uuidof") X(interface_, "__interface") \
    X(super, "__super") X(if_exists, "__if_exists") X(if_not_exists, "__if_not_exists") X(noop, "__noop") \
    X(single_inheritance, "__single_inheritance") X(multiple_inheritance, "__multiple_inheritance") \
    X(virtual_inheritance, "__virtual_inheritance") X(underlying_type, "__underlying_type") X(type_transform, "__add_lvalue_reference") \
    X(builtin_offsetof, "__builtin_offsetof") X(builtin_va_arg, "__builtin_va_arg") \
    X(builtin_bit_cast, "__builtin_bit_cast") X(builtin_choose_expr, "__builtin_choose_expr") \
    X(builtin_types_compatible_p, "__builtin_types_compatible_p") X(builtin_available, "__builtin_available") X(thread, "__thread") \
    X(generic_, "_Generic") X(noreturn_, "_Noreturn") X(atomic_, "_Atomic") X(label, "__label__") \
    X(real, "__real") X(imag, "__imag") X(null, "__null") X(unknown_anytype, "__unknown_anytype") \
    X(func_name, "__FUNCTION__") X(type_trait, "__is_trivially_copyable")

// X("other spelling", name)
#define UC_KEYWORD_ALIASES(X) \
    X("_Nonnull", nullability) X("_Null_unspecified", nullability) X("_Nullable_result", nullability) \
    X("_ExtInt", bitint) X("__alignof", alignof_) X("__alignof__", alignof_) X("_Alignof", alignof_) X("__builtin_alignof", alignof_) X("__builtin_omp_required_simd_align", alignof_) \
    X("_Alignas", alignas_) X("__asm", asm_) X("_asm", asm_) X("__asm__", asm_) X("__attribute", attribute) \
    X("_cdecl", cdecl_) X("_stdcall", stdcall_) X("_fastcall", fastcall_) X("_thiscall", thiscall_) \
    X("_vectorcall", vectorcall_) X("_pascal", pascal_) X("__inline", inline_) X("__inline__", inline_) X("_inline", inline_) \
    X("__restrict__", restrict_) X("__const", const_) X("__const__", const_) X("__volatile", volatile_) \
    X("__volatile__", volatile_) X("__signed", signed_) X("__signed__", signed_) X("__typeof", typeof_) X("__typeof_unqual", typeof_) X("__typeof_unqual__", typeof_) \
    X("__add_rvalue_reference", type_transform) X("__add_pointer", type_transform) X("__remove_cv", type_transform) X("__remove_const", type_transform) X("__remove_volatile", type_transform) X("__remove_cvref", type_transform) X("__remove_reference", type_transform) X("__remove_reference_t", type_transform) X("__remove_pointer", type_transform) X("__remove_extent", type_transform) X("__remove_all_extents", type_transform) X("__decay", type_transform) X("__make_signed", type_transform) X("__make_unsigned", type_transform) \
    X("__decltype", decltype_) X("__auto_type", auto_) X("_Static_assert", static_assert_) X("_Thread_local", thread_local_) \
    X("__private_extern__", extern_) X("__wchar_t", wchar_t_) X("_Bool", bool_) X("__nullptr", nullptr_) X("__char8_t", char8_t_) \
    X("_int8", int8) X("_int16", int16) X("_int32", int32) X("_int64", int64) X("_uuidof", uuidof) \
    X("_alignof", alignof_) X("_forceinline", forceinline) X("_ptr32", ptr32) X("_ptr64", ptr64) X("_w64", w64) \
    X("_unaligned", unaligned) X("_restrict", restrict_) X("_try", seh_try) X("_except", seh_except) X("_finally", seh_finally) X("_leave", seh_leave) \
    X("_multiple_inheritance", multiple_inheritance) X("_virtual_inheritance", virtual_inheritance) \
    X("_declspec", declspec) X("__FUNCSIG__", func_name) X("__FUNCDNAME__", func_name) \
    X("__PRETTY_FUNCTION__", func_name) X("__func__", func_name) X("L__FUNCTION__", func_name) \
    X("L__FUNCSIG__", func_name) X("__complex__", complex_) X("__complex", complex_) X("__real__", real) X("__imag__", imag)

// The built-in traits: name(type or expression, ...) is an expression. All become Kw::type_trait.
#define UC_TYPE_TRAITS(X) \
    X("__is_abstract") X("__is_aggregate") X("__is_arithmetic") X("__is_array") X("__is_assignable") \
    X("__is_base_of") X("__is_bitwise_cloneable") X("__is_bounded_array") X("__is_class") X("__is_complete_type") X("__is_compound") \
    X("__is_const") X("__is_constructible") X("__is_convertible") X("__is_convertible_to") \
    X("__is_destructible") X("__is_empty") X("__is_enum") X("__is_final") X("__is_floating_point") \
    X("__is_function") X("__is_fundamental") X("__is_integral") X("__is_interface_class") \
    X("__is_layout_compatible") X("__is_literal") X("__is_literal_type") X("__is_lvalue_expr") \
    X("__is_lvalue_reference") X("__is_member_function_pointer") X("__is_member_object_pointer") \
    X("__is_member_pointer") X("__is_nothrow_assignable") X("__is_nothrow_constructible") \
    X("__is_nothrow_convertible") X("__is_nothrow_destructible") X("__is_nullptr") X("__is_object") \
    X("__is_pod") X("__is_pointer") X("__is_pointer_interconvertible_base_of") X("__is_polymorphic") \
    X("__is_reference") X("__is_referenceable") X("__is_rvalue_expr") X("__is_rvalue_reference") \
    X("__is_same") X("__is_same_as") X("__is_scalar") X("__is_scoped_enum") X("__is_sealed") \
    X("__is_signed") X("__is_standard_layout") X("__is_trivial") X("__is_trivially_assignable") \
    X("__is_trivially_constructible") X("__is_trivially_destructible") \
    X("__is_trivially_equality_comparable") X("__is_trivially_relocatable") X("__is_unbounded_array") \
    X("__is_union") X("__is_unsigned") X("__is_void") X("__is_volatile") X("__is_nothrow_invocable") \
    X("__has_nothrow_assign") X("__has_nothrow_copy") X("__has_nothrow_constructor") \
    X("__has_nothrow_move_assign") X("__has_trivial_assign") X("__has_trivial_copy") \
    X("__has_trivial_constructor") X("__has_trivial_destructor") X("__has_trivial_move_assign") \
    X("__has_trivial_move_constructor") X("__has_unique_object_representations") \
    X("__has_virtual_destructor") X("__array_rank") X("__array_extent") \
    X("__reference_binds_to_temporary") X("__reference_constructs_from_temporary") \
    X("__reference_converts_from_temporary") X("__is_implicit_lifetime") \
    X("__is_trivially_copy_assignable") X("__builtin_is_implicit_lifetime") X("__is_swappable_with") \
    X("__is_nothrow_swappable_with") X("__is_virtual_base_of") X("__builtin_is_virtual_base_of") X("__is_deducible")

// Identifiers that mean something only in one place ("final" after a class name). They stay
// identifiers; the parser compares ids. X(name, "spelling")
#define UC_CONTEXT_WORDS(X) \
    X(final_, "final") X(override_, "override") X(sealed, "sealed") X(abstract, "abstract") \
    X(import_, "import") X(module_, "module") X(std_, "std") X(type_info, "type_info") \
    X(va_list, "__builtin_va_list") X(ms_va_list, "__builtin_ms_va_list") X(guid, "_GUID") \
    X(size_t_, "size_t") X(make_integer_seq, "__make_integer_seq") \
    X(type_pack_element, "__type_pack_element") X(builtin_common_type, "__builtin_common_type") \
    X(and_eq_, "and_eq") X(or_eq_, "or_eq") X(xor_eq_, "xor_eq") X(c_, "C") X(nsconst, "__NSConstantString") \
    X(func, "__func__") X(likely, "likely") X(unlikely, "unlikely") \
    X(pack, "pack") X(push, "push") X(pop, "pop") \
    X(unused_pragma, "unused") X(ptm, "pointers_to_members") X(full_generality, "full_generality") X(best_case, "best_case") X(single_inh, "single_inheritance") X(multiple_inh, "multiple_inheritance") X(virtual_inh, "virtual_inheritance") \
    X(vtordisp, "vtordisp") X(on, "on") X(off, "off") X(comment, "comment") X(lib, "lib") X(linker, "linker") X(detect_mismatch, "detect_mismatch") \
    X(restrict_word, "restrict") X(typeof_word, "typeof") X(typeof_unqual_word, "typeof_unqual") X(vector_size, "vector_size") X(vector_size_, "__vector_size__") X(property, "property") X(novtable, "novtable") X(empty_bases, "empty_bases") X(get, "get") X(put, "put") \
    X(is_lvalue_expr, "__is_lvalue_expr") X(is_rvalue_expr, "__is_rvalue_expr") X(array_extent, "__array_extent")

#define UC_KEYWORD_ENUM(name, spelling) name,
enum class Kw : u8 {
    none,
    UC_KEYWORDS(UC_KEYWORD_ENUM)
    count,
};
#undef UC_KEYWORD_ENUM

}  // namespace uc
