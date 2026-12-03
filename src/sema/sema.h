// Semantic analysis, first stage: types.
//
// Reads what the parser built (parse.h) and gives each declaration its type: the decl-specifiers
// and declarator are read again from the tokens, with the names in them taken from what the
// parser's lookup found at each token (Parser::tok_ref), so no name is looked up twice. From the
// types come constant expressions (array bounds, enumerator values, bit-field widths) and the
// layout of records, which follows the Microsoft ABI as clang-cl does.
//
// Templates are not instantiated yet: a type that names a template specialization, or that
// depends on a template parameter, is Unresolved, and so is anything this stage does not
// understand. A record whose layout needs an Unresolved type is not laid out, and says why.
// See docs/frontend.md.
#pragma once

#include "parse/parse.h"

namespace uc {

// ---- types ----------------------------------------------------------------------------------

// A type with its cv-qualifiers: the index of the Type << 3 | the qualifiers. 0 is no type.
using QualType = u32;
enum : u32 { kQualConst = 1, kQualVolatile = 2, kQualRestrict = 4, kQualMask = 7 };
inline u32 qt_index(QualType t) { return t >> 3; }
inline u32 qt_quals(QualType t) { return t & kQualMask; }

enum class TypeKind : u8 {
    None,
    Builtin,
    Pointer,        // a: the pointee
    LValueRef,      // a: the referee
    RValueRef,
    MemberPointer,  // a: the pointee, b: the class (a Record QualType)
    Array,          // a: the element, b: the bound; kTypeIncomplete if none was written
    Function,       // a: the return type, b: the first parameter in Sema::type_lists, c: their count
    Record,         // a: the Class declaration
    Enum,           // a: the Enum declaration
    Typedef,        // a: the Typedef declaration, b: the type it names
    Vector,         // a: the element, b: the size in bytes (GNU vector_size)
    Unresolved,     // a: why (Why), b: a token it was written at
    Written,        // a type named in the source: a: the type, [b, c) the tokens that name it,
                    // which is how clang prints it ("N::Int", "struct X")
};

enum class Builtin : u8 {
    None, Void, Bool, Char, SChar, UChar, WChar, Char8, Char16, Char32, Short, UShort, Int, UInt, Long, ULong,
    LongLong, ULongLong, Int128, UInt128, Float16, Float, Double, LongDouble, Float128, BFloat16, NullPtr,
};

enum : u16 {
    kTypeIncomplete = 1 << 0,  // Array: no bound
    kTypeVariadic = 1 << 1,    // Function
    kTypeConst = 1 << 2,       // Function: a const member function
    kTypeVolatile = 1 << 3,
    kTypeRefLValue = 1 << 4,   // Function: &
    kTypeRefRValue = 1 << 5,   // Function: &&
    kTypeNoProto = 1 << 6,     // Function: written with no parameter list at all (never in C++)
    kTypeUnresolvedPart = 1 << 15,  // an Unresolved type is part of it
};

// Why a type, or a layout, is not known.
enum class Why : u16 {
    None,
    Template,         // names a template specialization: instantiation does not exist yet
    Dependent,        // depends on a template parameter
    Decltype,         // decltype, typeof, __underlying_type
    Auto,             // a placeholder type
    UnknownName,      // a name the parser did not resolve to a type
    Syntax,           // tokens this stage does not read
    Constant,         // a constant expression it could not evaluate
    Incomplete,       // a class or enum that is not defined
    Cycle,            // needs itself
    NoUniqueAddress,  // [[msvc::no_unique_address]]
    MemberPointer,    // a member pointer whose inheritance model is not known
    Override,         // which virtual functions override others could not be decided
    Count,
};

struct Type {
    TypeKind kind;
    Builtin builtin;
    u16 flags;
    u32 a;
    u32 b;
    u32 c;
    QualType canonical;  // the type without typedefs, qualifiers included
    u32 next;            // the next type with the same hash
};
UC_ASSERT_PLAIN_DATA(Type);

// ---- layouts --------------------------------------------------------------------------------

struct BasePlace {
    u32 decl;      // the base's Class
    u32 offset;    // bytes from the start of the derived object
    u8 is_virtual;
    u8 vtordisp;   // a virtual base with a vtordisp in front of it
    u16 reserved;
};
UC_ASSERT_PLAIN_DATA(BasePlace);

enum : u16 {
    kLayoutOwnVfptr = 1 << 0,
    kLayoutVbptr = 1 << 1,               // has a vbptr, its own or shared with a base
    kLayoutEndsWithZeroSized = 1 << 2,
    kLayoutLeadsWithZeroSized = 1 << 3,
    kLayoutEmpty = 1 << 4,               // CXXRecordDecl::isEmpty
    kLayoutPolymorphic = 1 << 5,
    kLayoutUnion = 1 << 6,
    kLayoutUserCtorDtor = 1 << 7,        // a user-declared constructor or destructor
};

struct RecordLayout {
    u32 decl;
    u16 flags;
    u16 reserved;
    u32 size;
    u32 align;
    u32 nv_size;
    u32 required_align;
    u32 data_size;
    u32 vbptr_offset;
    u32 primary_base;      // the base whose vfptr is shared, or 0
    u32 shared_vbptr_base; // the base whose vbptr is shared, or 0
    u32 first_field;       // fields: Sema::field_decls/field_offsets [first_field, first_field + field_count)
    u32 field_count;
    u32 first_base;        // direct non-virtual bases, then all virtual bases: Sema::bases
    u32 base_count;
    u32 vbase_count;       // how many of those are virtual
};
UC_ASSERT_PLAIN_DATA(RecordLayout);

// ---- per declaration ------------------------------------------------------------------------

enum : u8 {
    kInfoTypeBusy = 1 << 0,
    kInfoTypeDone = 1 << 1,
    kInfoLayoutBusy = 1 << 2,
    kInfoLayoutDone = 1 << 3,
    kInfoValueBusy = 1 << 4,
    kInfoValueDone = 1 << 5,
    kInfoVirtualDone = 1 << 6,  // Function: `virtual_state` holds the answer
};

enum : u8 {
    kFactVirtual = 1 << 0,          // Function: virtual
    kFactOverrides = 1 << 1,        // Function: overrides a virtual function of a base
    kFactNoUniqueAddress = 1 << 2,  // Field: [[msvc::no_unique_address]]
};

struct DeclInfo {
    QualType type;    // Var, Field, Function, Typedef: the declared type. Enum: the underlying type.
    u32 layout;       // Class: its RecordLayout + 1, or 0
    u8 state;
    u8 facts;         // kFact
    Why why;          // Class: why there is no layout
    u32 align;        // Field, Typedef, Class: alignas / __declspec(align) / aligned, in bytes
    u64 value;        // Enumerator: its value; a constant Var: its value
};
UC_ASSERT_PLAIN_DATA(DeclInfo);

struct SemaStats {
    u64 types;
    u64 records;            // classes that would be laid out (complete, not templates)
    u64 laid_out;
    u64 not_laid_out[static_cast<u32>(Why::Count)];
};
UC_ASSERT_PLAIN_DATA(SemaStats);

struct SemaOptions {
    u32 default_pack;  // /Zp: the maximum field alignment when no #pragma pack says otherwise, 0 for none
};

struct Sema {
    Parser* p;
    SemaOptions options;
    Arena arena;
    Arena scratch;                // for what lives during one call; nothing in `arena` grows into it
    // `types` and `layouts` each have an arena of their own, so they grow in place and a
    // reference to one of their elements stays good while more are made.
    Arena type_arena;
    Arena layout_arena;
    Array<Type> types;            // [0] unused
    HashMap<u64, u32> type_hash;  // a type's hash to the latest type with it
    Array<QualType> type_lists;   // function parameter types
    Array<DeclInfo> info;         // by declaration
    Array<RecordLayout> layouts;
    Array<u32> field_decls;       // by layout, the fields in order (an anonymous member's Class too)
    Array<u64> field_offsets;     // in bits
    Array<BasePlace> bases;
    Array<u32> work;              // scratch
    QualType builtin[32];         // by Builtin
    SemaStats stats;
};
UC_ASSERT_PLAIN_DATA(Sema);

bool sema_init(Sema* s);
void sema_destroy(Sema* s);
// Starts on a parsed translation unit; what an earlier one left is dropped.
void sema_begin(Sema* s, Parser* p, const SemaOptions& options);

// The type of a declaration (Var, Field, Function, Typedef, Param, Class, Enum), or 0.
QualType sema_decl_type(Sema* s, u32 decl);
// The layout of a complete class, or null with *why saying what is missing.
const RecordLayout* sema_layout(Sema* s, u32 class_decl, Why* why);

const Type& type_of(const Sema* s, QualType t);
inline QualType canonical(const Sema* s, QualType t) { return type_of(s, t).canonical | qt_quals(t); }
// Size and alignment in bytes. False if not known (an Unresolved type, an incomplete class).
bool sema_size_align(Sema* s, QualType t, u64* size, u32* align, Why* why);

// Writes a type as clang prints it in -fdump-record-layouts (C printing rules: "_Bool",
// "(void)", records with their keyword).
void sema_print_type(Sema* s, QualType t, Arena* out);

// Writes the layout of every record that would be laid out, as clang's
// -fdump-record-layouts-complete does, and for each one that is not, a line
// "*** Not laid out <reason> <name>".
Str sema_dump_layouts(Sema* s, Arena* arena);

const char* why_name(Why why);

}  // namespace uc
