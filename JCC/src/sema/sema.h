// Semantic analysis: types, constants, record layouts, the instantiation of class templates, and
// the types of expressions.
//
// Reads what the parser built (parse.h) and gives each declaration its type: the decl-specifiers
// and declarator are read again from the tokens, with the names in them taken from what the
// parser's lookup found at each token (Parser::tok_ref), so no name is looked up twice. From the
// types come constant expressions (array bounds, enumerator values, bit-field widths) and the
// layout of records, which follows the Microsoft ABI as clang-cl does.
//
// A template is instantiated by reading the same tokens again with its parameters bound: an
// Inst is a template with its arguments, and every declaration inside the template is then a
// pair (declaration, instance). Nothing is copied or substituted ahead of time. What depends on
// a parameter that has no argument yet, and what this stage does not understand, is Unresolved;
// a record whose layout needs an Unresolved type is not laid out, and says why.
// See docs/frontend.md.
#pragma once

#include "base/hash_index.h"
#include "parse/parse.h"
#include "sema/warnings.h"

namespace uc {

// ---- types ----------------------------------------------------------------------------------

// A type with its qualifiers (const, volatile, restrict and C11's _Atomic): the index of the Type << 4 | the
// qualifiers. 0 is no type.
using QualType = u32;
enum : u32 { kQualConst = 1, kQualVolatile = 2, kQualRestrict = 4, kQualAtomic = 8, kQualMask = 15 };
inline u32 qt_index(QualType t) { return t >> 4; }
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
    Record,         // a: the Class declaration, d: the instance. For a specialization of a class
                    // template, `a` is the class of the template's first declaration and `d` the
                    // specialization; for a class inside one, `d` is the instance it is in.
    Enum,           // a: the Enum declaration, d: the instance it is in
    Typedef,        // a: the Typedef declaration, b: the type it names, d: the instance it is in
    Vector,         // a: the element, b: the size in bytes (GNU vector_size)
    Unresolved,     // a: why (Why), b: a token it was written at
    Written,        // a type named in the source: a: the type, [b, c) the tokens that name it,
                    // which is how clang prints it ("N::Int", "struct X"), d: the instance they
                    // were read in
    Param,          // a template type parameter that has no argument: a: its declaration
    DependentArray, // an array whose bound is a template parameter: a: the element, b: the
                    // parameter, or 0 if the bound is some other expression
    PackExpansion,  // "T..." in a list of types: a: the pattern
    Closure,        // the class of a lambda's object: a: the Lambda node, d: the instance its body
                    // is typed in, b: written inside a lambda with "auto" parameters, 1 + the
                    // ClosureBind it was typed with in Sema::closure_bind_list (one class for each
                    // call of that one), or 0. Nothing is known of it but how it is called.
    Complex,        // C's "_Complex T": a: T, a floating (or GNU's integer) type. Two of T, the
                    // real part first.
    DependentVector,  // a: the element, b: the template parameter that says how many elements (with kTypeCountsBytes: bytes):
                      // "__attribute__((ext_vector_type(N)))", deduced from a vector
};

enum class Builtin : u8 {
    None, Void, Bool, Char, SChar, UChar, WChar, Char8, Char16, Char32, Short, UShort, Int, UInt, Long, ULong,
    LongLong, ULongLong, Int128, UInt128, Float16, Float, Double, LongDouble, Float128, BFloat16, NullPtr,
    BitInt, UBitInt,  // C23's _BitInt(N): the width is the Type's `a`
};

enum : u16 {
    kTypeIncomplete = 1 << 0,  // Array: no bound
    kTypeCountsBytes = 1 << 0,  // DependentVector: of "vector_size(N)"
    kTypeVariadic = 1 << 1,    // Function
    kTypeConst = 1 << 2,       // Function: a const member function
    kTypeVolatile = 1 << 3,
    kTypeRefLValue = 1 << 4,   // Function: &
    kTypeRefRValue = 1 << 5,   // Function: &&
    kTypeNoProto = 1 << 6,     // Function: written with no parameter list at all (never in C++)
    kTypeVectorcall = 1 << 10,  // Function: __vectorcall, a calling convention of its own (the others are one on x64)
    kTypeNoexcept = 1 << 8,    // Function: noexcept, noexcept(true), throw() (part of the type from C++17)
    kTypeNoexceptParam = 1 << 9,  // Function: noexcept(E) of a template value parameter E (d), whose value is not known
    kTypePointer32 = 1 << 11,  // Pointer: __ptr32, of 4 bytes
    kTypePointerUnsigned = 1 << 12,  // ... and __uptr: widened with zeros, not with its sign
    kTypeVariable = 1 << 7,    // Array, in C: a variable-length array, b the node of its bound, which is
                               //   evaluated where it is declared
    kTypeUnresolvedPart = 1 << 15,  // an Unresolved type, or a parameter without an argument, is part of it
};

// Why a type, a value or a layout is not known.
// In Sema::closure_sizes: the closure holds a copy of an object with a constructor or a destructor.
inline constexpr u64 kClosureHasObjects = u64{1} << 63;
// And one whose class has a destructor that does something, so that ending the closure does.
inline constexpr u64 kClosureEndsObjects = u64{1} << 62;
// And: it captures nothing, "[&](int a) { return a; }".
inline constexpr u64 kClosureHoldsNothing = u64{1} << 61;
// (closure_sizes: the size in bits 0-31, the alignment in bits 32-47, the alignment its
// captures require whatever "#pragma pack" says in bits 48-60.)
inline constexpr u64 kClosureAlignMask = 0xFFFF;
inline constexpr u32 kClosureRequiredShift = 48;

// The key a closure's class is kept by, in Sema::closure_sizes and closure_results: its Lambda
// node, and the instance it is typed in or, written inside a lambda with "auto" parameters, the
// ClosureBind it was typed with (a Closure type's a, d and b).
inline u64 closure_key(u32 lambda, u32 inst, u32 bind) {
    return bind != 0 ? (u64{bind | 0x80000000u} << 32) | lambda : (u64{inst} << 32) | lambda;
}

enum class Why : u16 {
    None,
    Template,         // names a template in a way this stage does not follow
    Dependent,        // depends on a template parameter that has no argument
    Decltype,         // decltype, typeof
    Auto,             // a placeholder type
    UnknownName,      // a name the parser did not resolve to a type
    Syntax,           // tokens this stage does not read
    Constant,         // a constant expression it could not evaluate
    Incomplete,       // a class or enum that is not defined
    Cycle,            // needs itself
    NoUniqueAddress,  // [[msvc::no_unique_address]]
    MemberPointer,    // a member pointer whose inheritance model is not known
    Override,         // which virtual functions override others could not be decided
    Substitution,     // the arguments do not fit: the language's "substitution failure", which
                      // is an answer and not a gap
    Trait,            // a type trait this stage does not compute
    Call,             // a constant expression that calls a function
    Constraint,       // a requires-clause
    Closure,          // a lambda's closure whose captures are not known yet: the generator works them
                      // out (Sema::closure_sizes), and what needed them may be asked again
    Count,
};

struct Type {
    TypeKind kind;
    Builtin builtin;
    u16 flags;
    u32 a;
    u32 b;
    u32 c;
    u32 d;
    QualType canonical;  // the type without typedefs, qualifiers included
};
UC_ASSERT_PLAIN_DATA(Type);

// ---- templates ------------------------------------------------------------------------------

enum class ArgKind : u8 {
    None,
    Type,        // type
    Value,       // value: the bits, sign-extended to 64; type: the parameter's type, or the expression's
    Template,    // value: the template's key declaration | the instance it is a member of << 32
    Pack,        // the arguments of a parameter pack: value: first << 32 | count, in Sema::targs
    // Only while a parameter has no argument (a partial specialization's own arguments):
    ValueParam,  // a template value parameter: value is its declaration
    Expansion,   // "pattern...": the pattern is Sema::targs[value]
    Dependent,   // some other expression that depends on parameters, or that could not be
                 // evaluated: value is why (Why)
};

// One template argument.
enum : u8 {
    kArgFunction = 2,  // TArg::reserved of a Value: the address of a function, `value` its declaration
                       // | the instance it is in << 32, and `type` a pointer to its type (for a member
                       // function of a class with one line of bases, "&C::f", a pointer to a member)
    kArgMember = 3,    // ... a pointer to a data member, "&C::m": `value` the member's offset in a C, and
                       // `type` the pointer's type
    kArgObject = 4,    // ... an object of a class, or an array (a string literal): `value` is where it is in
                       // Sema::const_cells (a Value's `object`), and `type` its type
    kArgOverloads = 5, // TArg::reserved of a Dependent: the name of functions of several types, "I::Free",
                       // told apart only by the parameter it is given to; `type` is where one of them is in
                       // Sema::targs, as a kArgFunction Value
    kArgVariable = 6,  // ... a variable of static storage, for a parameter that is a reference or a
                       // pointer ("template <auto& E>" given "perm4", "template <int* P>" given "&x"):
                       // `value` its declaration | its instance << 32, and `type` the variable's type
                       // (for a reference) or the pointer's
    kArgUuid = 8,      // ... the address of the GUID a class is declared with, "&__uuidof(C)": `value` the
                       // class's declaration, and `type` a pointer to "const _GUID"
    kArgWide = 15,  // ... a 128-bit integer that needs both halves: `value` is its place in Sema::wide_args, where equal
                    // ones have one place
    kArgParamObject = 9,  // ... the object of a class that a parameter of class type is, as another template's reference or
                          // pointer parameter has it ("template <const W& X>" given the "W X" of the template around it):
                          // `value` is where it is in Sema::const_cells, `type` its class, `reserved2` 1 for a pointer
    kArgBraced = 7,    // ... a list in braces, "X<{1, 2}>", for a parameter of class type: `value` its node |
                       // its instance << 32; the object its constructor makes of the elements, once the
                       // parameter's type is known, is a kArgObject
};
enum : u8 {
    kArgLambda = 10,   // TArg::reserved of a Value: the function a lambda that captures nothing converts to, "+[] { return 4; }":
                       // `value` the closure's type | where its object is in Sema::const_cells << 32, and `type` the pointer's
};
enum : u8 {
    kArgFloating = 11,  // TArg::reserved of a Value: a floating number, "S<1.5f>": `value` the bits of the double it is, and
                        // `type` its type, the parameter's
    kArgSubobject = 12,  // ... an element or a member of a variable of static storage, "U<arr[1]>", "P<&om.x>": `value` where its
                         // place is in Sema::targs, and `type` the subobject's (a pointer to it, where its address was given).
    // The place, which equal places share: the header, TArg::reserved2 the number of its steps, `value` the variable | its instance
    // << 32 and `type` the subobject's; then where it is in the variable, in bytes; the expression written | its instance << 32; and
    // its steps, from the variable in.
    kArgPlace = 13,
    kArgPlacePart = 14,  // (TArg::reserved2 of a step: 0 an element, `value` its index; 1 a member, `value` its field)
};
enum ArgumentLambda : u64 {
    kLambdaWrittenThere = 1,  // "B<[] { return 4; }>", or the default of a parameter
    kLambdaOfVariable = 2,    // "constexpr auto f = [] { return 4; };" and "B<f>"
};
struct TArg {
    ArgKind kind;
    u8 reserved;
    u16 reserved2;   // a Value with no type, as it was written: 1 an int, 2 unsigned, 3 long long, 4 unsigned
                     // long long (what a parameter declared "auto" then is); 0 if that is not kept
    QualType type;
    u64 value;
};
// Whether the argument is the address of a function, a variable, a part of one or a data member: a pointer's value.
inline bool address_arg(const TArg& in) { return in.reserved == kArgFunction || in.reserved == kArgMember || in.reserved == kArgVariable || in.reserved == kArgSubobject; }
UC_ASSERT_PLAIN_DATA(TArg);

const u16 kArgAutoType = 8;  // TArg::reserved2 of a number given to a parameter declared "auto": `type` is its type, and part of it

enum : u8 {
    kInstDependent = 1 << 0,   // an argument is not known: it is a type's name, never instantiated
    kInstBusy = 1 << 1,        // its definition is being chosen
    kInstChosen = 1 << 2,      // `pattern` and the bindings are set, or `why` says why not
    kInstRaw = 1 << 3,         // the arguments are as written, not matched to the parameters
                               // ("A<Ts...>" before Ts is known)
    kInstOptionalArgs = 1 << 4,  // a trailing value argument is its parameter's default: clang prints
                                 // it or not by which mention of the specialization it saw first
    kInstClauseDone = 1 << 5,    // an alias template's: its requires-clause was checked, `why` is
                                 // Why::Substitution if it does not hold. A class template's: its
                                 // requires-clause was checked, kInstClauseFails if it does not hold
    kInstClauseFails = 1 << 6,   // a class template's requires-clause does not hold for the arguments
    kInstAmbiguous = 1 << 7,     // two partial specializations match and neither is the more specialized: using the class is an error
};

// A template with its arguments: a specialization of a class template, an alias template or a
// variable template. Made once for each list of arguments.
struct Inst {
    u32 tmpl;        // the template's first declaration (or a template template parameter that
                     // has no argument)
    u32 parent;      // the instance the template is a member of, or 0
    u32 first_arg;   // the arguments, one for each parameter of the template: Sema::targs
    u32 arg_count;
    u32 pattern;     // the definition it is instantiated from: the template's own, or a
                     // specialization's
    u32 first_bind;  // the arguments of the pattern's own parameters, by position: Sema::targs
    u32 bind_count;
    u32 next;        // the next instance with the same hash
    u16 depth;       // how many instances it is inside
    u8 flags;
    u8 written;      // how many arguments were written where it was first named, + 1
    Why why;         // why no definition could be chosen
    u16 shown;       // how many arguments its printed name has, + 1, once that is worked out
    u32 call_params; // the instance of a generic lambda's body for one call's types (lambda_call_inst): where the parameters its
                     //   arguments are for are in Sema::call_params, + 1; 0 for a template's
    u32 base_level;  // a class that is a base: how many classes of instances were gone through down to it from one that is none
};
UC_ASSERT_PLAIN_DATA(Inst);

// A class template, alias template or variable template, by its first declaration.
struct TemplateInfo {
    u32 key;
    u32 first_decl;  // its declarations, chained by Sema::link
    u32 first_spec;  // its explicit and partial specializations, chained by Sema::link
    u32 definition;  // the declaration that defines it, or 0
};
UC_ASSERT_PLAIN_DATA(TemplateInfo);

// A declaration in an instance.
struct Entity {
    u32 decl;
    u32 inst;
};
UC_ASSERT_PLAIN_DATA(Entity);

// ---- layouts --------------------------------------------------------------------------------

struct BasePlace {
    u32 decl;      // the base's Class
    u32 inst;      // and the instance it is in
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
    kLayoutRecordField = 1 << 8,         // a field's type is a class (not an array of one)
    kLayoutUserCtor = 1 << 9,            // a user-declared constructor (so not an aggregate)
    kLayoutDescribed = 1 << 10,          // asked for only by debug information so far: the program may not need the class whole
};

struct RecordLayout {
    u32 decl;              // the definition laid out
    u32 inst;              // the instance its members are read in
    u32 name_decl;         // what it is called: the Record type's declaration
    u16 flags;
    u16 reserved;
    u32 size;
    u32 align;
    u32 nv_size;
    u32 required_align;
    u32 data_size;
    u32 vbptr_offset;
    Entity primary_base;      // the base whose vfptr is shared, or 0
    Entity shared_vbptr_base; // the base whose vbptr is shared, or 0
    u32 first_field;       // fields: Sema::field_decls/field_offsets [first_field, first_field + field_count)
    u32 field_count;
    u32 first_base;        // direct non-virtual bases, then all virtual bases: Sema::bases
    u32 base_count;
    u32 vbase_count;       // how many of those are virtual
};
UC_ASSERT_PLAIN_DATA(RecordLayout);

// One slot of a class's table of virtual functions.
enum : u8 {
    kSlotFunction,    // `decl` in `inst`: the function that is called through the slot
    kSlotDestructor,  // the destructor of class `decl` in `inst`, as "delete" calls it
    kSlotPure,        // `decl` in `inst`, which is pure: nothing to call
};
// A slot's flags. A function that overrides one whose result it returns moved (a pointer to a
// base that is a virtual base, or not at the object's start: "covariant" results) gets a slot of
// its own, as MSVC does: kSlotExtra. The slot it overrides is then kSlotShadowed: its entry is a
// thunk that calls the overrider and moves its result to what the slot's own function returns.
enum : u8 {
    kSlotExtra = 1,
    kSlotShadowed = 2,
};
struct VSlot {
    u32 decl;
    u32 inst;
    u8 kind;
    u8 flags;
    u8 reserved[2];
    // The function whose slot it is, whose signature the slot has (`decl` is what overrides it
    // last); 0 for `decl` itself.
    u32 sig_decl;
    u32 sig_inst;
};
UC_ASSERT_PLAIN_DATA(VSlot);

// A table of virtual functions worked out once (sema_vtable_at): its slots in Sema::vtable_slots.
struct VTableKept {
    u64 offset;  // where in the object the table's pointer is
    u32 first;   // the first slot, in Sema::vtable_slots
    u32 count;
    u32 next;    // another table of the same class, + 1, or 0
    u32 reserved;
};
UC_ASSERT_PLAIN_DATA(VTableKept);

// ---- per declaration ------------------------------------------------------------------------

enum : u16 {
    kInfoTypeBusy = 1 << 0,
    kInfoTypeDone = 1 << 1,
    kInfoLayoutBusy = 1 << 2,
    kInfoLayoutDone = 1 << 3,
    kInfoValueBusy = 1 << 4,
    kInfoValueDone = 1 << 5,
    kInfoVirtualDone = 1 << 6,  // Function: `facts` holds the answer
    kInfoBasesBusy = 1 << 7,
    kInfoBasesDone = 1 << 8,    // Class: `first_base`, `base_count` and `base_why` are set
    kInfoListed = 1 << 9,       // Class: in Sema::completed
    kInfoValueFailed = 1 << 10, // the value was asked for and is not known: `why`
    kInfoFactsDone = 1 << 11,   // Class: `class_facts` is set
    kInfoFactsBusy = 1 << 12,
};

enum : u8 {
    kFactVirtual = 1 << 0,          // Function: virtual
    kFactOverrides = 1 << 1,        // Function: overrides a virtual function of a base
    kFactNoUniqueAddress = 1 << 2,  // Field: [[msvc::no_unique_address]]
    kFactOverrideUnknown = 1 << 3,  // Function: what it overrides could not be decided
    kFactAlignUnknown = 1 << 4,     // Field: it has an alignas that could not be evaluated: `why`
    kFactUnsignedValue = 1 << 5,    // Enumerator: `value` is not negative, whatever its highest bit
    kFactSignedNumbers = 1 << 6,    // Enum: of an unsigned type, but its numbers are of the signed one, which holds its values: enum_number_type
};

// What sema knows about a declaration, or about a declaration in an instance.
// DeclInfo::reserved of a constant Var.
enum : u8 {
    kInfoValueObject = 1,  // `value` is a Value's object << 32 | its bits, `value_type` its type
    kInfoValueWide = 4,    // `value` is a place in Sema::wide_args: a 128-bit integer that needs both halves
    kInfoValueNever = 2,   // what works out its object or array does what no constant expression does: a throw, an overflow
};

struct DeclInfo {
    QualType type;    // Var, Field, Function, Typedef: the declared type. Enum: the underlying type.
    u32 layout;       // Class: its RecordLayout + 1, or 0
    u16 state;
    u8 facts;         // kFact
    u8 reserved;      // a constant Var: kInfoValueObject, kInfoValueNever
    Why why;          // Class: why there is no layout. A value: why it is not known.
    Why base_why;     // Class: why its bases are not known
    u32 align;        // Field, Typedef, Class: alignas / __declspec(align) / aligned, in bytes
    u64 value;        // Enumerator: its value; a constant Var: its value
    QualType value_type;
    u32 first_base;   // Class: its direct bases, in Sema::base_specs
    u32 base_count;
    u32 class_facts;  // Class: kClass flags, for the type traits
};
UC_ASSERT_PLAIN_DATA(DeclInfo);

// A direct base of a class.
struct BaseSpec {
    u32 decl;  // the base's Class (the Record type's declaration)
    u32 inst;
    u8 is_virtual;
    u8 access;  // kBaseSpecPublic, kBaseSpecProtected or kBaseSpecPrivate
    u16 at;     // where its name is written, in tokens from the class's first specifier (0: too far to say)
};
UC_ASSERT_PLAIN_DATA(BaseSpec);
inline constexpr u8 kBaseSpecPublic = 0;
inline constexpr u8 kBaseSpecProtected = 1;
inline constexpr u8 kBaseSpecPrivate = 2;

struct SemaStats {
    u64 types;
    u64 records;            // classes that would be laid out (complete, not templates)
    u64 laid_out;
    u64 not_laid_out[static_cast<u32>(Why::Count)];
    u64 instances;          // template specializations made
    u64 instance_records;   // records in an instance that were completed
    u64 instance_laid_out;
};
UC_ASSERT_PLAIN_DATA(SemaStats);

struct SemaOptions {
    u32 default_pack;  // /Zp: the maximum field alignment when no #pragma pack says otherwise, 0 for none
    u32 vtordisp;      // /vd<n>: the vtordisp mode where no #pragma vtordisp says otherwise, plus 1; 0 for 1
    Arena* trace;      // if set, each record that cannot be laid out adds a line here saying what stopped it
    // How sema_print_layouts prints a specialization's value argument that equals its parameter's
    // default: clang prints it or not depending on which mention of the specialization it saw
    // first. 0: printed if it was written at the mention this analysis saw first, which is
    // clang's rule but not always clang's order. 1: printed between "`[" and "]`", for a
    // comparison that accepts both.
    u32 mark_defaulted_values;
    WarningSet warnings;  // the warnings that are on: none unless -W flags turn them on
    // 0: what clang-cl accepts is accepted, with its -fms-compatibility and -fms-extensions, as Unreal
    // is built. 1: the standard's rules, as clang has them without those two.
    u32 strict;
    // 1: the checks of what is written look only at declarations and bodies in source files, not headers: what
    // jcc.exe asks for, where checking every header's bodies again would nearly double a compile. 0: everything.
    u32 source_files_only;
    Str main_file;  // with source_files_only: the file compiled, a source file whatever it is named; empty for none
};


// A value of a constant expression (sema_const.cpp).
enum : u32 { kValuePersist = 0x80000000u };
struct Value {
    u64 bits;
    u8 width;  // 32 or 64 (smaller types are promoted)
    bool is_unsigned;
    QualType type;  // bool, an enum or a character type, where the value has one of those; else 0
    u32 object;     // not 0 for a pointer into an array or for an object of a class, which the
                    // evaluator keeps in cells (sema_const.cpp): its first cell + 1, | kValuePersist for
                    // one in Sema::const_cells. `bits` is then the index of the element or slot.
    u64 high;       // the upper half of a 128-bit integer that `bits` does not say by its sign, `width` then
                    // 128. (Not set otherwise: high_half.)
};
UC_ASSERT_PLAIN_DATA(Value);

// A member function of a class among those of the same name (Sema::member_fns).
struct MemberFn {
    u32 decl;
    u32 next;  // the next one declared with that name in the class, + 1
};
UC_ASSERT_PLAIN_DATA(MemberFn);

// A block of Sema::const_cells among those whose contents hash alike (Sema::const_blocks).
struct ConstBlock {
    u32 at;    // its head
    u32 next;  // the one before it with the same hash, + 1
};
UC_ASSERT_PLAIN_DATA(ConstBlock);

// A call's result kept for the rest of the translation unit (Sema::const_calls).
struct ConstCall {
    u32 fn;
    u32 inst;
    u32 next;  // the one before it with the same hash, + 1
    bool asks;  // Sema::asked_whether_constant when it was made
    Value value;
};
UC_ASSERT_PLAIN_DATA(ConstCall);

// While a pack expansion is read once for each element: a parameter pack and its element.
struct PackSub {
    u32 param;
    TArg arg;
};
UC_ASSERT_PLAIN_DATA(PackSub);

// A using-directive or a using-declaration of an operator, and how far the block it is written in is
// known to go (using_reaches, sema_overload.cpp).
struct BlockUsing {
    u32 decl;
    u32 read_to;  // the tokens before this one are read, from the declaration's own. 0: none yet
    u32 depth;    // how many blocks opened after it are open there
    u32 closed;   // the "}" that ends its block, 0 while not met
};
UC_ASSERT_PLAIN_DATA(BlockUsing);

// The types the "auto" parameters of the lambdas around a lambda had where its expression was
// typed: what its body is typed with wherever its class is called (Sema::closure_binds).
constexpr u32 kMaxAutoBound = 16;  // the "auto" parameters of the lambdas around one that are bound at once

// The "auto" pack of a lambda around the one whose pack Typer::auto_pack is, "a" of
// "[](auto... a) { return [](auto... b) { ... }; }" in b's: the parameter, where its elements'
// types are in Sema::type_lists and how many, and 1 + the next one out in Sema::outer_packs, or 0.
struct OuterPack {
    u32 param;
    u32 types;
    u32 count;
    u32 next;
};
UC_ASSERT_PLAIN_DATA(OuterPack);

struct ClosureBind {
    u32 lambda;
    u32 inst;
    u32 count;
    u32 params[kMaxAutoBound];
    QualType types[kMaxAutoBound];
    u64 variants[kMaxAutoBound];
    u64 variant;
    u32 pack_at;  // written in "pattern...": the element it is made for, + 1 (each its own class)
    u32 element;  // Typer::element there
    u32 pack_param;  // the "auto... xs" of a lambda around it that it names, 0 for none:
    u32 pack_types;  //   where its elements' types are in Sema::type_lists, and how many
    u32 pack_count;
    u32 outer_packs;  // Typer::outer_packs there
    u32 own_values[4];  // Typer::own_values there, "[]<class... T>(T... a)" around it
    TArg own_value_args[4];
    u32 own_value_count;
    u64 mark;  // what tells its class from the others of the lambda in names: closure_mark, 0 until one is written
    bool own_mark;  //   with the file's mark: another file cannot tell that it is the same
};
UC_ASSERT_PLAIN_DATA(ClosureBind);

// The body of a lambda written in "pattern...", for one element of the expansion: what is declared there is that element's own.
struct ClosureElement {
    u32 lambda;
    u32 pack_at;  // the element, + 1
    u32 outer;    // 1 + that of such a lambda around it in Sema::closure_elements, or 0
};
UC_ASSERT_PLAIN_DATA(ClosureElement);

enum : u32 { kMaxReturnsDeducing = 256 };
// How many template arguments a call of a lambda's own template parameters may write,
// "f.template operator()<A, B, Cs...>()" (their packs opened up).
enum : u32 { kMaxExplicitOwn = 8 };

// A class being read where a type alias is written in it: its members from `before` on are
// not declared yet.
struct IncompleteClass {
    u32 decl;
    u32 inst;
    u32 before;
};
UC_ASSERT_PLAIN_DATA(IncompleteClass);
constexpr u32 kMaxIncomplete = 16;

// A template's constraint that was not met, kept for the notes of the error that follows: which template, with which
// arguments, and the constraint's expression (or, of "template <C T>", the parameter).
struct Unmet {
    u32 tmpl;    // 0: none
    u32 parent;
    u32 of;      // the declaration the clause is read for
    u32 node;    // the clause's expression, 0 for a parameter's concept
    u32 param;   // then: which parameter
    u32 count;
    TArg args[6];
};
UC_ASSERT_PLAIN_DATA(Unmet);
constexpr u32 kUnmetKept = 8;

// The part of a constraint that is false, to be quoted: the tokens [first, end), and what is wrong with them.
enum class UnmetPart : u8 { None, False, NoType, Invalid, NotMet };
struct UnmetText {
    u32 first;
    u32 end;
    UnmetPart how;
};
UC_ASSERT_PLAIN_DATA(UnmetText);

// A diagnostic sema is certain of: the token it is about, how severe, and which one (its text is
// sema_diag_text's). Reported only where the program is surely wrong; where sema cannot tell it
// says nothing, as for everything else it does not follow.
enum class DiagSeverity : u8 { None, Error, Warning };
enum class DiagCode : u16 {
    None,
    NoMatchingFunction,
    NoLiteralOperator,
    UndeclaredIdentifier,
    UnknownTypeName,
    CMemberFunction,
    CArrayOfFunctions,
    CBlockExternInitialized,
    CNotStaticAfterStatic,
    CArrayWithoutLength,
    CRestrictNotPointer,
    AmbiguousCall,
    ResultNotDeducedYet,
    NoFinalOverrider,
    MemberBoundToTemporary,
    NewReference,
    SpecializedElsewhere,
    CannotBeSpecialized,
    MemberTemplateHeaders,
    NoTemplateToSpecialize,
    SpecializedAfterUse,
    InstantiatedUndefined,
    AmbiguousOperator,
    NoMatchingConstructor,
    NoDeductionGuide,
    CastNotAllowed,
    MemberOfNonClass,
    NotDeletable,
    InvalidConversion,
    NoMember,
    MemberInTwoBases,
    OperatorInTwoBases,
    AmbiguousConstructor,
    StaticFunctionInBlock,
    AmbiguousConversion,
    BaseInTwoPlaces,
    VirtualBaseToDerived,
    BaseInaccessible,
    AmbiguousSpecialization,
    AmbiguousReference,
    BitFieldTooWide,
    ConstexprNotConstant,
    NotConstantExpression,
    StaticAssertFailed,
    JumpOutsideLoop,
    CaseOutsideSwitch,
    TypeTraitArguments,  // "__is_same(T)"
    UndeclaredLabel,
    UsingNotABase,     // "using U::x;" in a class U is no base of
    UnqualifiedUsing,  // "using name;"
    TemplateTooDeep,   // "template <int I> struct A { using type = typename A<I - 1>::type; };" with no end to it
    LabelRedefined,
    InlineNotOnFunction,
    VoidParameterNamed,
    CDefaultArgument,
    VirtualConstructor,
    VirtualMemberTemplate,
    AllocationFunctionNoParameter,
    EnumUnderlyingNotIntegral,
    UnusedExpressionResult,
    StaticMemberReinitialized,
    MemberNotAccessible,
    BaseNotAccessible,
    ValueReturnedFromVoid,
    ObjectNotAllowed,
    NotCaptured,
    NoRange,
    AutoArray,              // "auto a[5]"
    AutoNewValues,          // "new auto{1, 2}"
    ParameterHidesCapture,  // "[x](int x)"
    BindingSplit,           // "auto [a] = d;", members of d's class and of its base
    BindingCount,
    TemplateArguments,
    BadCapture,
    CaptureOfTemporary,
    TypeAsValue,
    StaticOverride,
    StaticOutsideClass,
    AutoWithoutInitializer,
    ReturnTypesDiffer,
    DeducedFromBraces,
    AutoDeducedDiffers,
    IncompleteArgument,
    UnexpandedPack,
    VariableArrayInitialized,
    VariableArrayStatic,
    MissingNoexcept,
    MemberOfFunction,  // "f.x"
    MemberNotCalled,
    NoValueReturned,
    FieldWithoutObject,
    CaseRepeated,
    CaseNotConstant,
    CaseNotInteger,
    CaseNarrowed,
    JumpIntoConstexprIf,
    CaseBypassesVariable,
    SwitchNotOnInteger,
    HandlerAfterAll,
    ConstWithoutValue,
    MemberWithoutValue,
    UsingNamespaceDeclaration,
    ReturnWithoutValue,
    FallsOffEnd,
    AssignmentAsCondition,
    DanglingElse,
    InfiniteRecursion,
    ReturnStackAddress,
    SizeofPointerMemaccess,
    DynamicClassMemaccess,
    SelfAssign,
    MismatchedNewDelete,
    RangeLoopConstruct,
    OverloadedVirtual,
    ZeroDivisor,
    ShiftPastWidth,
    StringPlusInt,
    EmptyBody,
    UnreachableCode,
    UnreachableJump,
    LogicalNotParentheses,
    BitwiseParentheses,
    ShiftParentheses,
    ComparisonChain,
    SizeofPointerDiv,
    SizeofArrayDiv,
    SizeofArrayArgument,
    StringCompare,
    SwitchBool,
    SelfMove,
    SelfAssignField,
    ConstantOverflow,
    FormatSecurity,
    PessimizingMove,
    BitfieldTruncated,
    DanglingTemporary,
    DanglingParameter,
    LogicalAndInOr,
    BitwiseBesideComparison,
    EqualityParentheses,
    ShiftBesideComparison,
    DesignatorOutOfOrder,
    AddressAlwaysTrue,
    ReferenceAlwaysTrue,
    ThisAlwaysTrue,
    LoopConditionNotModified,
    LoopSteppedTwice,
    ConstantChanged,
    LiteralChanged,
    LogicalOfConstant,
    MissingFieldInitializer,
    MissingBraces,
    HandlerOfBaseFirst,
    ThrowFromNoexcept,
    UnqualifiedStdCast,
    SwitchMissesValue,
    MissingOverride,
    BufferOverflow,
    EnumCompare,
    AnonEnumConversion,
    EnumEnumConversion,
    EnumCompareConditional,
    EnumFloatConversion,
    OutOfRangeCompare,
    NullToNonnull,
    NullReturned,
    UnusedFunction,
    PointerIntegerCompare,
    SwitchValueNotListed,
    IntegerToPointer,
    PointerToSmallerInteger,
    UnknownAttribute,
    PureVirtualCall,
    NullDereference,
    Unsequenced,
    XorAsPower,
    ShiftCountNegative,
    TransposedMemset,
    AbsoluteValueWrong,
    ExtraQualification,
    NothingDeclared,
    TypedefNoName,
    VolatileChanged,
    VolatileValue,
    VolatileParameter,
    VolatileResult,
    BitwiseOfTruths,
    UnqualifiedFriend,
    ExportedDeclaration,
    ConstantNotExact,
    FloatPrecision,
    FloatToInteger,
    IntegerPrecision,
    Shorten64,
    IntToFloat,
    SignConversion,
    OldStyleCast,
    SuggestOverride,
    SuggestDestructorOverride,
    InconsistentDestructorOverride,
    FloatEqual,
    SwitchEnum,
    SwitchDefault,
    CoveredSwitchDefault,
    NonVirtualDestructor,
    MisleadingIndentation,
    InlineReopened,
    ExternInitialized,
    VariableNamedMain,
    BoolFromMain,
    MainReturnType,
    UnevaluatedEffect,
    ReservedLiteralSuffix,
    SpecializationStorage,
    WritableString,
    CommaSubscript,
    VariableArrayExtension,
    LibraryRedeclared,
    StringPlusChar,
    MissingPrototype,
    ShadowedField,
    ArrayCompare,
    ArrayParameter,
    ClassOnlyAttribute,
    SelfAssignOverloaded,
    ShadowedFieldChanged,
    UninitializedSelf,
    UninitializedLocal,
    UnusedLambdaCapture,
    IgnoredQualifiers,
    TypeStorageIgnored, VirtualTwice, SwitchNoMatch, MutableReference,
    UnusedLocalTypedef,
    UnusedPrivateField,
    UnusedConstVariable,
    CastDropsQualifier,
    ExtraSemiOutside,
    ExtraSemiInClass,
    ExtraSemiAfterFunction,
    ExtraSemiStatement,
    StringConvertedToBool,
    GlobalConstructor,
    ZeroAsNull,
    UnknownEscape,
    MultiCharacter,
    AddressComparedToNull,
    ReferenceComparedToNull,
    ThisComparedToNull,
    OrderedFunctionPointers,
    NoreturnReturns,
    ClassReturnedToC,
    DllAttributeDropped,
    DllAttributeAdded,
    ConversionNeverUsed,
    GlobalDestructor,
    ExitTimeDestructor,
    UninitializedMember,
    ArrayIndexPast,
    ArrayIndexBefore,
    BitfieldTruncatedSingle,
    BitfieldEnumUnsigned,
    BitfieldEnumSigned,
    BitfieldEnumNarrow,
    RedundantMove,
    CharSubscript,
    BoolNegatedBitwise,
    DeleteIncomplete,
    Cxx26Removed,
    GenericTwice,
    GenericNone,
    BitIntWidth,
    OperatorAsParameterName,
    NonStaticMemberTemplate,
    ThreadLocalNotGlobal,
    MultipleDefaults,
    IncompleteObject,
    UnusedVariable,
    SignCompare,
    SelfComparison,
    ArrayComparison,
    UnusedLabel,
    UnusedParameter,
    DeprecatedDeclaration,
    FormatMissingArguments,
    FormatExtraArguments,
    FormatArgumentType,
    FormatInvalidSpecifier,
    FormatIncompleteSpecifier,
    FormatMeaninglessModifier,
    FormatStarNotInt,
    FormatEmbeddedNul,
    DeprecatedCopy,
    UnusedResult,
    UnusedButSetVariable,
    UnusedButSetParameter,
    UnusedComparison,
    DeleteNonVirtualDtor,
    ReorderCtor,
    DeleteAbstractNonVirtualDtor,
    ShadowedLocal,
    ShadowedMember,
    ShadowedGlobal,
    ImplicitFallthrough,
    IncompleteType,
    IncompletePointee,
    IncompleteCast,
    MemberWithoutObject,
    MemberInitializerName,
    ThisOutsideMember,
    LocalOfEnclosingFunction,
    ReferenceWithoutInitializer,
    StaticMemberInLocalClass,
    TemplateInLocalClass,
    FriendDefinedInLocalClass,
    QualifiedFriendDefinition,
    VirtualInUnion,
    DeletedFunction,
    AbstractClassObject,
    InvalidOperands,
    NotCallable,
    OverloadedNameAlone,
    ArrowOnObject,
    NotACondition,
    ClassNotMade,
    AssignToConst,
    AssignInConstFunction,
    AssignToConstNamed,
    NotAnLvalue,
    NegativeArraySize,
    ArraySizeNotInteger,
    ClassRedefined,
    UnionMembersInitialized,
    MemberInitializedTwice,
    DelegatingNotAlone,  // "D() : D(1), x(2)"
    TemplatePackNotLast,
    TemplateDefaultMissing,
    TemplateParamNotStructural,
    UnderlyingTypeOfNoEnum,
    TemplateDefaultRepeated,
    TemplateParamsDiffer,
    FloatingTemplateParameter,
    TemplateParameterIncomplete,
    ConstructorNamed,
    InheritFromIndirectBase,
    PointerDeducedFromNothing,
    BindingInOwnInitializer,
    InterfaceBase,
    TemplateKindRedeclared,
    TemplateArgumentsNeeded,
    PartialDefaultArgument,
    PartialParameterUnused,
    PartialArgumentDependentType,
    UsingRepeated,
    FunctionPartialSpecialization,
    InstantiationUndefined,
    DestructorTemplate,
    GuideResult,
    UsingClassMember,
    DefaultedDefinitionDeleted,
    GuideForm,
    PartialSpecializesNothing,
    RequiresClauseDiffers,
    RequiresClauseVirtual,
    RequiresClauseNotTemplated,
    StaticInAnonymousUnion,
    UnavailableUse,
    MemberOfDeclaredClass,
    AccessRedeclared,
    SpecializationNeedsHeader,
    ReferenceMemberPointer,  // "&A::y" of a member that is a reference
    QualifiedFunctionParameter,
    TypeidNeedsTypeinfo,
    ConstexprForm,  // "constexpr int f() {}", "constexpr virtual int f()" before C++20, a virtual base
    UsingNotAType,
    FieldOfFunctionType,
    MemberTypeNotFormed,
    OverloadsMadeAlike,
    BuiltinTemplateArgs,
    MemberWithoutTemplateArguments,
    MemberHeadDiffers,
    ConceptRedefined,
    DeletedNotFirst,
    DestructorName,
    DeletedOverride,
    DefaultedForm,
    EnumeratorAndMember,
    DelegationCycle,
    UnionInitializedTwice,
    MemberAddressForm,
    SpecifierRepeated,
    NarrowingConversion,
    ExplicitInCopyList,  // "T x = {1};" where the constructor chosen is explicit
    TooManyInitializers,
    ListElementsDiffer,  // "auto x = {1, 2.0};"
    DeclaresNothing,
    TypedefConflicting,
    InlineInBlock,
    JumpBypassesVariable,
    DefaultArgumentUsesParameter,
    DecrementOfBool,
    StringTooLong,
    OperatorNeedsClassParameter,
    TemplateDefaultNotTemplate,
    MemberHeadNotEmpty,
    InstantiatesNoTemplate,
    LiteralOperatorParameters,
    LiteralOperatorPlace,
    AutoCastValues,
    TypedefRedefined,
    AnonymousBitFieldInit,
    FunctionRedefined,
    DefaultArgumentAgain,
    SpecializesNothing,
    VariableRedefined,
    EnumeratorRedefined,
    LocalRedefined,
    VariableConflicting,
    FunctionConflicting,
    DefinesNoMember,
    FunctionWithoutType,
    MemberRedeclared,
    MemberNamedAsItsClass,
    NamespaceAsValue,
    TypedefAsTag,
    NoreturnNotFunction,
    StorageClassNotHere,
    ParameterNotDeclared,
    NoreturnNotFirst,
    FallthroughOutsideSwitch,
    FallthroughOnDeclaration,
    AttributeNotOfDeclaration,
    BuiltinRedeclared,
    OffsetOfBitField,
    NoPrototypeConvention,
    AutoCannotBeWritten,
    FlexibleArrayInitialized,
    AlignasTooSmall,
    AlignasCannotBeWritten,
    AttributeBeforeFriend,
    FallthroughNotBeforeCase,
    DllImportDefinition,
    DllLocalClass,
    DeclspecStorage,
    ConstevalNotConstant,
    ConstinitNotConstant,
    ConstexprMismatch,
    BindingNoValue,
    BindingConstexpr,
    BindingSpecifier,
    BindingMember,
    FieldOutsideClass,
    MemberOfTypeName,
    SubscriptEmpty,
    DefaultArgumentNotOfFunction,
    DefaultArgumentAddedOutside,
    DefaultArgumentOfSpecialization,
    DefaultArgumentUsesLocal,
    CatchRValueReference,
    MemberIsType,
    StringOfOtherCharacters,
    DeducedVoid,
    AutoFromEmptyList,
    ThrownIncomplete,
    ExternOnStaticMember,
    ThreadLocalDiffers,
    ThisNotCaptured,
    NoCoroutineTraits,
    NotACoroutine,
    ReturnInCoroutine,
    SehInCoroutine,
    AwaitNotAllowed,
    CoroutineMember,
    CoroutineBothReturns,
    CoroutineCall,
    NotAwaitable,
    AwaiterMember,
    AwaiterResult,
    FinalSuspendThrows,
    TypedefTakesClassName,
    MemberWithTemplateArguments,
    EnumDefinedInType,
    ClassDefinedInType,
    TypeDefinedInExpression,
    IncompleteTrait,
    IncompleteTypeid,
    PartialSpecializationFriend,
    FriendTypeElaborated,
    ConversionReturnType,
    BoolSigned,
    LeaveOutsideTry,
    RegisterInCxx17,
    AllocationInNamespace,
    AllocationStatic,
    TagDefinedInResult, MemberExtern, DesignatorMismatch,
    ExceptionSpecInCxx17,
    TypeDefinedInAlias,
    NewAutoList,
    AutoNotDeduced,
    EnumNotDefinedHere,
    TemplateTemplateWithoutParams,
    SpecializationInFriend,
    QualifiedUnnamedBitField,
    FriendTemplateDefault,
    ReferenceToReference,
    AutoInOwnInitializer,
    JumpIntoHandler,
    DeclaredAsAnotherKind,
    SpecifiersDoNotFit,
    SpecialFunctionForm,
    FunctionQualifiers,
    NotVirtual,
    OverridesNothing,
    MemberOfUndefined,
    OverridesFinal,
    OverridesOtherReturn,
    BitFieldForm,
    StaticMemberValue,
    NoBaseClass,
    TypeCannotBe,
    VoidParameter,
    DefaultArgumentMissing,
    MainForm,
    VoidObject,
    ArrayWithoutBound,
    MemberOfItsOwnClass,
    FunctionOnlyAttribute,
    IgnoredFunctionAttribute,
    IgnoredAttribute,
    AttributeNeedsExternalName,
    AttributeIndexOutOfBounds,
    AttributeArgumentCount,
    FloatTooLarge,
    FloatTooSmall,
    FloatNeverEqual,
    FloatAlwaysUnequal,
    FreeNotHeap,
    BitCompareFalse,
    BitCompareTrue,
    BitOrAlwaysTrue,
    OverlapTrue,
    OverlapFalse,
    ExtraNamespaceQualification,
    MissingDesignatedInitializer,
    PropertyWithoutAccessor,
    AddressOfProperty,
    ListForEllipsis,
    OverloadedNameForEllipsis,
    VexingParse,
    MismatchedTags,
    DefaultedDeleted,
    NoexceptMissing,
    QualifierHasNoMembers,  // "T::x" where T is a type that has no members: "int", a pointer
    ConstexprNoLiteral,
    OverloadedNameUnused,  // "f;" of several functions: nothing tells which, and none is called
    ConditionalPrecedence,
    UsingConflicts,  // "int x; using N::x;": the scope already has another thing by the name
    BuiltinArgument,
    ArrayTooLarge,
    CStorageAtFileScope,
    CAtomicType,
    ClassForEllipsis,     // "printf(s)" of a class with its own copy constructor or destructor
    NeedsCompareHeader,   // a defaulted "auto operator<=>" without std::strong_ordering declared
    SpaceshipSigns,       // "i <=> u" of a signed and an unsigned number
    ComparisonNotFriend,  // a defaulted comparison that is no member and no friend
    FriendDefaultArgument,
    PlaceholderConstraint,  // "std::integral auto x = 1.5;"
    SizeofNotPack,          // "sizeof...(T)" of a name that is no pack
    VoidForEllipsis,        // "printf(f())" of a function that returns none
    DefaultArgumentAddedToTemplate,
    Count,
};
struct SemaDiag {
    u32 tok;
    u8 severity;  // DiagSeverity
    u16 code;     // DiagCode
    u32 note;     // the token of a second place it is about ("declared here"); 0 for none
    Str detail;   // what the text ends in, after ": "; empty for none
    u32 among;    // NoMember: the class the name was looked for in; 0 if not known
    u32 asked[3]; // an error in a template's instance or a generic lambda's body: the tokens of what asked for it, innermost first; 0 where no more
    u32 considered[4];     // NoMatchingFunction: the names of the functions that were considered, 0 where no more
    u32 considered_why[4]; // and why each was refused: CandidateRefused | the number in it << 4 | the number given << 16
    UnmetText unmet[4];    // and of a template whose constraint was not met, the part that is false (of a class template: the first)
    Str unfit[4];          // and of an argument that does not convert: "'A' to 'B'"
};
UC_ASSERT_PLAIN_DATA(SemaDiag);
constexpr u32 kMaxDiags = 256;      // errors
constexpr u32 kMaxWarnings = 1024;  // (a file of a project built with -Wconversion may well have some hundreds)

enum class CandidateRefused : u8 { Count, TooFew, Argument, Template, Other, ObjectConst };
constexpr u32 kRefusedArgs = 6;  // how many arguments Sema::refused_args keeps

// What asked for a body to be read: the token, and what asked for the body that token is in (1 + its place in Sema::asks; 0 for the file's own code).
struct Ask {
    u32 tok;
    u32 from;
};
UC_ASSERT_PLAIN_DATA(Ask);

// Sema::class_words: what going over a class definition's tokens found, and what they were gone over for.
constexpr u32 kClassWordsPackedAsked = 1;
constexpr u32 kClassWordsPacked = 2;     // says "__attribute__((packed))" (says_packed)
constexpr u32 kClassWordsAccessAsked = 4;
constexpr u32 kClassWordsOneAccess = 8;  // its fields are all of one access (fields_same_access)
constexpr u32 kClassWordsWideAsked = 16;
constexpr u32 kClassWordsWide = 32;      // an enumeration: a value of it may need more bits than an int's (enum_may_be_wide)

// What is known about an expression. `type` is 0 if it is not known.
struct Expr {
    QualType type;
    u8 category;
    u8 bit_width;  // a bit-field's width + 1, which decides how it is promoted; 0 if it is none
    bool is_null;  // the literal 0 or nullptr: converts to any pointer
    bool takes_address;  // of an argument that names several functions (kFunctionSet): "&f", not "f". Of one with a type of its own: it is "f<int>" or "&f<int>" of a template
    bool is_string;  // a string literal: also converts to "char*" (wchar_t* and the others for a wide one; clang and MSVC accept it, with a warning)
    bool is_list;  // an argument that is a list in braces, "f({a, b})": it has no type of its own, and
                   // makes an object of whatever class the parameter is, if that class can be made of it
    u8 list_count; // how many initializers such a list has, 255 for more
    u8 list_bits;  // of a list of one initializer, a bit-field: that one's bit_width
    bool list_whole;    // it is a variable's whole initializer, "T x{a, b}", for a constructor from a std::initializer_list alone
    bool list_uniform;  // they all have `type`, the first one's, as far as that was looked into
    u8 list_category;   // the first initializer's category, as `category` is
    u8 list_quals;      // and its qualifiers, which `type` leaves out
    u16 list_strings;   // bit i set: the i-th initializer, of the first 16, is a string literal, or a list with one in it (see is_string)
    u64 list_nulls;     // bit i set: the i-th initializer of `list_elems` is the literal 0 or nullptr, whose type there is int or nullptr_t
    bool list_zero;     // its only initializer is the literal 0 of a number's type: it fits any number, so it never narrows
    u8 list_nested;     // its only initializer is itself a list in braces: how many that one has,
                        // + 1 (255 for more); 0 if it is not that
    u8 list_lists;      // every initializer is itself a list in braces: how many the shortest has,
                        // + 1 (255 for more); 0 if they are not all lists
    u8 list_widest;     // the most initializers one of its initializers that is a list has, of those
                        // that hold no list, pack or designator: "{{1, 2}, {3}}" has 2
    QualType list_mixed[2]; // the two types they are of where they are of two and list_rows is 0, "{{1, 2.5}, {3, 4}}"
    QualType list_rows; // every initializer of those inner lists is of this one type; 0 if not so, or not
                        // looked into (more than 16 of them, or an inner list that is not flat)
    QualType list_deep; // lists three or more deep, "{{{1, 2}, {3}}, {{4}}}": the one type of every innermost
    u8 list_depth;      // initializer, and how many braces are around each; 0 if not so
    u8 list_deep_widest;  // and how many the longest of the innermost lists has
    u32 list_elems;     // of a list of a few initializers none of which is a list but "{}", a pack
                        // or a null pointer constant: where their types start in Sema::type_lists,
                        // + 1, each a reference for one that is not a prvalue (an lvalue's "T&", an
                        // xvalue's "T&&"), 0 for "{}"; 0 if not recorded
    u32 list_deep_elems; // where some initializers are lists that hold something and some are none, "{*k, {0, 0}}", and list_elems
                        // is 0: the types as there, 0 for a list, then as many numbers, how many each list has, and as many
                        // types, that of the one initializer of a list of one or 0 (its bit in list_nulls says whether it is a null); 0 if not recorded
    u32 list_row_elems; // where every initializer is a list, "{{1, s}, {2, s}}": the types of what the first
                        // list_row_count of them hold, list_row_size each, as list_elems has them; 0 if
                        // not recorded
    u8 list_row_count;
    u8 list_row_size;
    u64 list_row_nulls; // bit i set: the i-th of those is a null pointer constant, as list_nulls
    QualType list_inner;  // its only initializer is a list of one initializer that is not a list,
                          // "{{i}}": that one's type, a reference for one that is not a prvalue; 0 if not
    QualType list_inner_first;  // its only initializer is a list of two or more whose first is not a
                                // list, "{{K, V}}": that first one's type, as list_inner; 0 if not
    u32 list_items;     // where an initializer is itself a list, each of them as an argument of its own: where they start in
                        // Sema::list_items, + 1, `list_count` of them; 0 if not recorded (more than kMaxNestedItems, a pack, a designator)
    u32 address_set;    // an argument "&f" or "&C::f" naming function templates, no arguments
    u32 address_inst;   // written: one of them and the instance it is in. It has no type of its
                        // own; it converts to a pointer whose type deduces one ([temp.deduct.funcaddr])
    u32 address_args;   // of such an argument with arguments written that leave one to be deduced, "f<>" or "&f<int>": where they start in
    u32 address_count;  // Sema::targs, and how many there are, + 1; 0 where none are written. (The one before
                        // them has the place in Sema::type_lists of the pointers to those functions.) Its type is that of the one template's
                        // instance the arguments say all of, or a null pointer's
    u32 designated;     // a list whose first initializer is designated, "{.X = 1}": the name, X
};
UC_ASSERT_PLAIN_DATA(Expr);

// Whether what `e` was typed as leaves open which function it is, where it names functions: it has no type, or that of only one of them.
inline bool untyped_function(const Expr& e) { return e.type == 0 || e.address_count != 0; }

// Whether a class may have a friend among what a piece of code is written in, as last asked.
struct FriendAnswer {
    u32 cls;      // the class's definition
    u32 from[3];  // the first declarations the code is in: the others follow from them
    u32 count;
    u32 answer;   // 0: not asked; else 1 (no) or 2 (it may), and 4 where that was a guess
};
UC_ASSERT_PLAIN_DATA(FriendAnswer);
constexpr u32 kFriendAnswers = 256;
constexpr u32 kLookedInto = 256;  // a power of two

// Where the object is made that takes the default initializer of `member` (0 for none): what "__builtin_LINE()" there is.
struct DefaultSite {
    u32 member;
    u32 tok;
};
UC_ASSERT_PLAIN_DATA(DefaultSite);

struct Sema {
    Parser* p;
    SemaOptions options;
    Arena arena;
    Arena scratch;                // for what lives during one call; nothing in `arena` grows into it
    bool unavailable_written;     // the file has the word "unavailable"; `unavailable_asked`: how many names it had when last asked
    u32 unavailable_asked;
    bool unsure;                  // an answer in this file is a guess that clang may not share: no static_assert that needs more than plain numbers is said to be false
    FriendAnswer friend_answers[kFriendAnswers];  // by class and code
    bool asked_early;             // that static_assert asks about a class that is defined after it
    u32 assert_at;                // the first token of the static_assert that is looked at, 0 for none
    bool describing;              // debug information is asking: see kLayoutDescribed
    bool parts_under_aligned;     // a packed class holds a member or a base of 16 bytes' alignment or more at less than that
    u32 assert_scope;             // while the condition of a static_assert between a class's members is evaluated: that class's scope
    bool print_limited;           // a type's name is being printed: print_budget more types in it, then nothing
    u32 print_budget;
    // These tables each have an arena of their own, so they grow in place and a reference to one
    // of their elements stays good while more are made.
    Arena type_arena;
    Arena layout_arena;
    Arena info_arena;
    Arena inst_arena;
    Arena targ_arena;
    Array<Type> types;            // [0] unused
    HashIndex type_hash;         // of `types`, by type_key
    Array<QualType> type_lists;   // function parameter types
    Array<Expr> list_items;       // the initializers of lists in braces that hold lists (Expr::list_items)
    Array<DeclInfo> info;         // by declaration, then one for each (declaration, instance) asked about
    HashMap<u64, u32> info_index; // instance << 32 | declaration to its DeclInfo
    Array<u32> tag_keys;          // by declaration: its tag_key + 1, once asked for
    Array<u32> tag_defs;          // by declaration: its tag_definition + 1, once asked for
    HashMap<u32, u32> member_fns_listed;  // a class definition whose functions are in member_fns: 1
    HashMap<u64, u32> member_fns;  // class << 32 | name to the first of its functions of that name in
    Array<MemberFn> member_fn_list;  //   member_fn_list, + 1, in the order declared (sema_layout.cpp)
    Array<RecordLayout> layouts;
    Array<u32> field_decls;       // by layout, the fields in order (an anonymous member's Class too)
    Array<u64> field_offsets;     // in bits
    Array<BasePlace> bases;
    Array<BaseSpec> base_specs;
    Array<u32> work;              // scratch
    QualType builtin[32];         // by Builtin
    // Templates.
    Array<Inst> insts;            // [0] unused
    HashMap<u64, u32> inst_hash;  // an instance's hash to the latest instance with it
    Array<TArg> targs;            // [0] unused
    Array<u64> wide_args;         // the kArgWide numbers, three words each: low, high, whether unsigned
    Array<u32> subobject_places;  // where in `targs` each kArgPlace header is
    Array<TemplateInfo> templates;      // [0] unused
    HashMap<u32, u32> template_index;   // a template's key declaration to its TemplateInfo
    Array<u32> key_of;            // by declaration: a template's key declaration, once asked for
    Array<u32> link;              // by declaration: the next declaration, or specialization, of the same template
    Array<u32> param_pos;         // by template parameter: its index in its list + 1, | (depth + 1) << 16 once known
    u8 declared_operators;        // which operators the program declares, at all: 1 once looked, 2 "operator,", 4 "operator&&" or "operator||"
    u8 address_operators;         // the same of operator&
    HashMap<u64, u64> range_vars; // the variable a range-based for declares, to the statement's node: filled
    bool range_vars_filled;       //   from every such statement, the first time one is asked for
    HashMap<u64, u64> callees;    // a Call node (| the instance its body is typed in << 32) to the function it
                                  //   was resolved to: instance << 32 | declaration
    HashMap<u64, u32> first_called;  // a function and the instance it was called in, "instance << 32 | declaration", to
                                     //   the token of the first such call that no template is around
    HashMap<u64, u64> inst_exprs; // an expression's Node | the instance its body is typed in << 32, to what
                                  //   expr_types, expr_info and expr_bits hold for a body outside every instance
    HashMap<u32, u32> closure_layouts;  // a lambda's closure type to its layout as a base in `layouts`, + 1: that one has no `decl`,
                                        //   and its type as its `inst`
    HashMap<u64, u64> closure_told;     // the same key to size | alignment << 32 as told from the captures before the generator
                                        // laid the closure out (closure_told_size), 0 while being told and for one not told
    HashMap<u64, u32> closure_ends_empty;  // the closures, by the same key, whose last capture of class type ends with an object of no size
    HashMap<u64, u64> closure_sizes;    // a Lambda node | instance << 32 to its closure's size | alignment << 32,
                                        //   as the generator lays the closure out (| kClosureHasObjects, | kClosureEndsObjects, | kClosureHoldsNothing)
    HashMap<u64, u64> class_variables;  // a variable of a class template's name alone | the instance its body is typed in << 32, to
                                        //   the class its initializer deduces (deduced_class_variable)
    HashMap<u64, u32> plain_classes;    // a class definition | instance << 32 the generator has found plain
                                        //   (plain_class in ir_emit.cpp): asked again for every object made
    HashMap<u64, u32> vtables_kept;     // a class definition | instance << 32 to its first table in
                                        //   vtables_kept_list, + 1 (sema_vtable_at)
    Array<VTableKept> vtables_kept_list;
    Array<VSlot> vtable_slots;
    HashMap<u64, u64> vtable_places;    // a virtual function | instance << 32 to sema_vtable_place's answer:
                                        //   its table's offset << 21 | its index << 1 | 1 (only one that is found)
    HashMap<u64, u64> mangled;          // a declaration | instance << 32 to sema_mangle's name: its length << 32
                                        //   | where it starts in mangled_text (only one that is found)
    Array<char> mangled_text;
    bool names_constants;           // inside sema_mangle_constant
    u32 strings_to_writable;       // how many times a string literal was converted to a "char*"
    u32 numbers_to_pointers;        // how many times a number that is no null pointer as it is written was not converted to a pointer
    HashMap<u64, u64> static_closures;  // an instance to whether the generator finds it names a lambda or class
                                        //   of one object file alone (names_static_closure in ir_emit.cpp): 1 if
                                        //   so | lambda_functions.count << 1 when that was found
    HashMap<u64, u32> static_templates;  // the first declaration of a namespace's function or variable template
                                         //   to 1 if one of its name there is declared static, else 2
                                         //   (sema_static_template)
    u32 ending_ignored;  // a new-expression is being asked whether it may throw: what destroys the object is no part of it
    HashMap<u64, QualType> closure_results;  // a Lambda node | instance << 32 to what calling it returns;
                                             //   0 while that is worked out or if it is not known
    // The functions whose "auto" return type is being worked out, innermost last: deduction makes
    // a new instance for each call, so one that calls itself in another instance is told by
    // these (deduced_return).
    Entity returns_deducing[kMaxReturnsDeducing];
    u32 returns_deducing_count;
    u32 reporting_lambdas[16];    // the lambdas whose "return"s are being looked at, so that none is entered again
    u32 reporting_lambda_count;
    u64 typing_auto[64];          // the variables whose type "auto" stands for is being worked out, each with its instance (high half)
    u32 typing_auto_count;
    u32 typing_variables;         // initializers of constants of instances being typed, one inside another
    u32 report_muted;  // above 0: sema_report drops what it is given (a body typed only to deduce what a candidate returns)
    u32 warnings_only;  // the walk for the warnings of an instance, whose errors the reading of its body has said
    u32 errors_only;    // the reading of a header template's body with the caller's types, whose warnings are not the project's to fix
    // The static data members also declared outside their class (scope and name), gathered when first asked for.
    HashMap<u64, u32> members_outside;
    bool members_outside_gathered;
    HashMap<u64, u32> static_definitions_typed;  // (definition and instance) whose initialization has been judged
    u32 in_default;                     // not 0 while a default argument or member initializer is typed: what it converts through is read where it is used
    u32 returns_asked;                  // not 0 while a body is typed only to know what its function returns (deduced_return): what it calls is
                                        //   not used by that, as debug information asks of functions that nothing calls
    u32 in_pattern;                     // not 0 while a template's own body, or a generic lambda's, is read: it uses only what must be instantiated to
                                        //   read it (a constexpr function, one whose return type is deduced)
    HashMap<u64, u8> branch_values;  // the condition of an "if constexpr" << 32 | the instance whose body it is in, to 1 if it holds, 2 if not, 0 if that is not told
    HashMap<u64, u8> branches_run;   // the same key to the same 1 or 2, of those that constant evaluation ran into
    HashMap<u32, u8> immediate_names;  // the names of consteval functions, and of constexpr ones and lambdas that name one of these in turn: gathered when
    bool immediate_names_gathered;     //   first asked for
    HashMap<u64, u8> immediate_known;  // a constexpr function << 32 | its instance, or a lambda's node | 1 << 31 << 32 and its instance, to 1 if it is immediate, 2 if not
    HashMap<u32, u8> moves_fine;     // the class types whose move constructor, or the copy that stands for it, was found usable where it was first asked
    Array<u32> virtual_asked;    // the members of class templates with a base clause that say "override", or "final" without "virtual"
    Array<Entity> never_values;   // the variables whose values are worked out by what no constant expression does (kInfoValueNever)
    Array<Entity> looked_into;    // the class template instances that code needs whole, for their static_asserts (needs_whole): some more than once
    u32 looked_into_last[kLookedInto];  // the instance added last, by its number
    Array<Entity> named_from;           // and those of which a member is named, "typename C<int>::type" (names_member_of): some more than once
    u32 named_from_last[kLookedInto];
    Array<Entity> instantiated_whole;   // the classes that "template struct X<int>;" makes, each as {definition, instance}
    u32 deducing;                 // not 0 while a function template is weighed for a call: what its declaration names may not be instantiated
                                  //   at all, as substitution stops at the first thing the arguments do not fit
    Array<Entity> body_insts;     // the functions in an instance that a call resolved to and that have a body: the bodies to
                                  //   instantiate, in the order they were asked for
    Array<u64> generic_calls;     // the calls of generic lambdas whose bodies are still to be checked: the closure's type, then the type of the call
    Array<Ask> asks;              // what asked for bodies (for the notes of errors in them)
    Array<u32> body_inst_asked;   // for each of body_insts, 1 + its place in asks
    Array<u32> generic_call_asked; // the same for each of generic_calls
    u32 asking_tok;               // the token of the expression the checks are typing
    u32 current_ask;              // 1 + the place in asks of the body being checked, 0 in the file's own
    HashMap<u64, u32> generic_call_index;  // those in generic_calls
    u32 closures_weighed;          // above 0: closures are asked what a call of them gives, one of which is chosen ("using Fs::operator()...;")
    QualType refused_cls;          // the class resolve_constructor last found no constructor of, 0 if it found one
    u32 refused_argc;              // how many arguments it was given
    Expr refused_args[kRefusedArgs];  // and the first of them
    Unmet unmet[kUnmetKept];          // the constraints last found not met, a ring
    u32 unmet_next;
    u32 lambdas_of_call;          // while one of those bodies is checked: how many of the lambdas around it have their types
    HashMap<u32, u64> decltype_lambdas; // a Lambda node written in "decltype(...)" to that decltype's place in
                                        //   decltype_roots << 32 | how many lambdas are written in it up to this one
    Array<Entity> decltype_roots;       // each decltype with lambdas: its token in `decl`, how many in `inst`
    bool decltype_lambdas_built;        //   Both are filled the first time one is asked about.
    Array<u32> noted;                   // the declarations noted_decls gives, found the first time they are
    bool noted_built;                   //   asked for
    HashMap<u64, u32> outside_defs;     // a class's scope << 32 | a name to the latest function or function
                                        //   template of that name defined outside the class, + 1: an index
                                        //   into outside_list. Filled the first time one is asked for.
    Array<Entity> outside_list;         // those definitions: `decl`, and in `inst` the one before it of the
                                        //   same name, + 1
    bool outside_built;
    HashMap<u32, u32> member_class_next;   // by name: those member classes, defined for one instance of a class template,
                                           //   not yet asked whose instance that is, as outside_list's index + 1
    HashMap<u32, u32> member_class_next_all;  // and all of them (and the member enumerations), by name
    HashMap<u64, u32> member_class_insts;  // member_class_key to the definition, of those asked
    bool member_classes_built;
    HashMap<u64, u32> special_defs;     // a scope << 32 | a name to the latest explicit specialization of a
                                        //   function template declared there with that name: its place + 1
    Array<Entity> special_list;         //   in special_list, as outside_defs. Filled the first time one is
    bool special_built;                 //   asked for.
    Array<Entity> exported_bases;       // the instances of class templates (`decl` their class, `inst`) that a class declared
    Array<Entity> trivial_asked;        // the classes a trait asked for trivial copies, moves or assignments of: see unusual_copies_asked
    bool exported_bases_built;          //   "__declspec(dllexport)" here derives from directly: exported
                                        //   with it. Filled the first time one is asked about.
    u32 gnu_words;                      // which of the words asked about on hot paths are written in an
    bool gnu_words_built;               //   "__attribute__" here, one bit each. Filled the first time.
    Array<Entity> instantiated_here;    // the instances of class and function templates (`inst`) this translation
    bool instantiated_here_built;       //   unit explicitly instantiates, "template struct X<int>;" (`decl` that
                                        //   declaration), not extern. Filled the first time one is asked about.
    Array<Entity> extern_instances;     // the instances of class templates an "extern template struct X<int>;"
    bool extern_instances_built;        //   declares. Filled the first time one is asked about.
    Array<Entity> imported_members;     // the members of class template instances (`decl` the definition, `inst`)
    bool imported_members_built;        //   an explicit instantiation of the member, extern or not, declares
                                        //   "__declspec(dllimport)": "extern template CORE_API void
                                        //   TSizedHeapAllocator<32, FMemory>::ForAnyElementType::
                                        //   ResizeAllocation(...);" outside Core. Filled the first time one
                                        //   is asked about.
    HashMap<u64, u32> body_inst_index;  // a hash of a function and its instance's arguments to the latest of
                                        // body_insts with that hash, + 1
    HashMap<u64, u32> made_by_compiler;  // want_made: the classes whose constructor of the compiler's was asked about
    Array<u32> body_inst_next;          // for each of body_insts, the one before it with the same hash, + 1
    HashMap<u32, QualType> written_types;  // a declaration inside a template to its type as written (decl_type_written)
    HashMap<u64, u32> overload_index;   // a scope << 32 | a name to its functions in overload_list, + 1, for
    Array<u32> overload_list;           //   sema_redeclarations: how many, then for each its declaration
                                        //   canonical type (0 where not known when listed) and that type without
                                        //   noexcept (0 until first compared)
    HashMap<u64, u64> conversions[4];  // by value category, and string literals: argument type << 32 | parameter type to the
                                       //   implicit conversion sequence between them (sema_overload.cpp)
    HashMap<u64, u32> operator_results;  // a hash of an operator's name, the namespace it is used in and
                                         //   its operands' types, to where resolve_operator's answer is kept
    Array<u64> operator_result_words;    // those answers, each in as many words as it takes
    HashMap<u64, u32> constructor_results;  // the same of resolve_constructor's, for those chosen: a hash of the class, of how it
                                            // is made and of each argument, in operator_result_words too
    HashMap<u32, u32> early_models;    // by tag_key of a class named in Parser::early_members: 2 if its members' pointers are the general
                                       //   ones, 1 if they are as its definition says (or while that is asked)
    HashMap<u64, u64> models;           // a hash of a concept class and template arguments to what
                                        //   requires_member_models said of them, + 1
    u32 lookup_block_using;             // for the next resolve_call: the using-declaration inside the calling function
                                        //   that unqualified lookup finds, and goes no further than. 0: none
    u32 lookup_name_tok;                // for the next resolve_call: the token of a qualified callee's name, whose
                                        //   namespace's using-directives qualified lookup follows. 0: none
    u32 lookup_super_inst;              // for the next resolve_call, of "__super::name": the function the call is in (0: no such
    u32 lookup_super_of;                //   call) and its instance; the functions of every base are candidates
    u32 lookup_before;                  // for the next resolve_call: the call's token; functions declared
                                        //   after it are not found by unqualified lookup. 0: no limit
    IncompleteClass incomplete[kMaxIncomplete];  // while type aliases written in classes are read: those
    u32 incomplete_count;                       //   classes, still incomplete there
    bool through_virtual;                       // the member lookup_in_class found was reached through a virtual base
    u32 operator_tok;                   // for the next resolve_operator: the operator's token, for the
                                        //   using-directives of the blocks open there. 0: none counted
    bool lookup_alone;                  // for the next resolve_call: of the member's declarations only the one it is given
    bool lookup_no_adl;                 // for the next resolve_call: the name is in parentheses, so they are not
    bool operator_adl_all;              // with operator_tok: the operands' namespaces are looked in whole, as in a template's instance
    u32 operator_node;                  //   and the expression, if known: not where it does not depend on the template
    bool lookup_adl_all;                // with lookup_before: the arguments' namespaces are looked in whole
    bool lookup_settled;                // with lookup_before, in a template's instance: only where nothing declared before it takes the arguments, as
                                        //   cl.exe and clang-cl leave such a call for the instance. Taken and cleared by it
    QualType adl_extra[8];              // for the next unqualified call's lookup: more types whose namespaces are looked in too (the
    u32 adl_extra_count;                //   function types of an overloaded name given as an argument), taken and cleared by it
    u8 unrelated_object;                // a call of a member function on "*this", which is no object of its class: 1 once one was met, 2 to leave such out
    bool contrived_object;              // a call with no object, "T::f(x)" where there is no "this": a member function that takes one fits it as any
    u8 local_operator_usings;           // whether any using-declaration of an operator is written in a block: 0 not known yet,
                                        // 1 none, 2 some
    u8 local_directives;                // whether any using-directive is written in a block: 0 not known yet,
    // The last unqualified name of a function typed in a body: the function and the name's token, for what the
    // using-directives of its blocks bring beside the name (namespace_overload_heads). 0: none, or a qualified name.
    u32 name_from;
    u32 name_before;
                                        //   1 none, 2 some
    bool outside_templates_built;
    Array<u32> outside_templates;       // the class templates defined outside the class they are members of, in order
    Array<BlockUsing> operator_usings;  // those using-declarations, once local_operator_usings is known
    Array<u32> compares_not_run;  // the tokens of comparisons that are never run, of which -Wsign-compare says nothing
    Array<BlockUsing> using_directives; // those using-directives, once local_directives is known
    u32 undeduced_fn;    // function_type_declared's: its result is not deduced from its body
    u32 deducing_fn;                    // the function whose result is being worked out from its body, its
    u32 deducing_inst;                  //   instance, and its type with that result not known yet: its
    QualType deducing_type;             //   parameters' types are there
    // Set around a class's deduction for "S x = e": no explicit guide is one then, [over.match.copy]. Taken by the deduction.
    bool deducing_copy;
    u32 deducing_depth;                 // how many such are being worked out, one inside another
                                        //   whole, as for a call in a template's instance
    u32 concept_depth;                  // concepts being asked about, each by the one before (one that needs itself never ends)
    bool list_whole;                    // braces being given whole, as one list, to a class's constructors
                                        //   (list_template_constructor): not again inside that
    bool clause_untold;                 // the last deduce_call answered "not told" because of the template's constraints
    u32 models_cut;                     // how many times a concept was asked about inside its own
                                        // question, and whatever asked was left out for it
    u32 value_cuts;                     // and how many of those were about a variable, inside its own initializer: a declaration's
                                        // type that failed for it is asked again, which a concept's is not
    u32 comparison_depth;               // how many defaulted comparisons are being asked about, each by the one before (comparison_deleted)
    u64 eval_stack;                     // where the stack was when the outermost constexpr call being run
    bool eval_cut;                      // that call's calls went too deep: every further one in it fails at once
                                        //   began (an address), 0 outside one: how deep its calls go
    TArg explicit_own[kMaxExplicitOwn]; // the template arguments written for a call of a lambda with template parameters
    u32 explicit_own_count;             //   of its own, "f.operator()<T>()", while that call is typed: how many (bind_auto_params)
    u32 addressed_name;                 // the name of the functions "(&f)(x)" takes by address, while that call is typed
    u32 own_pattern;                    // a class template's definition whose constructors are read as guides: its typedefs
                                        //   that are just its parameters are read as those parameters (deduce_class_arguments)
    u32 copy_probe;                     // inside this many probes of whether a class can be copied (convert_value's), which do not nest
    QualType copied_class;        // the class copied_from_non_const asks about, and how deep such questions are: one asked again
    QualType value_copied;       // the class by_value_copy_impossible asks about
    QualType end_let;            // the class class_constructible_from asks about without how an object of it is ended; 0 for none
    u32 copied_depth;             // while it is being answered (a constructor that takes the class by value) has no answer
    bool direct_list;            // the list that constructors_in is given next is "T{x}" or "T t{x}", and no "T t = {x}": explicit conversion functions count
    bool lists_refused;          // no constructor from a std::initializer_list takes the list that constructors_in is given next, as is told already
    bool makers_judged;           // whether a constructor or a conversion function makes an object for a "T&&" is being told: not told again within
    u32 copied_cut;               // how many had none: a conversion judged by one is not kept
    u32 taken_depth;                    // how many taken_without_throwing ask one another: two classes made of each other never end
    u32 access_inside;                  // inside constructing_throws: a private constructor may be reachable (the code's own
                                        //   class or friends), not the outside's
    DefaultSite call_site;              // while the generator has a call worked out in a default argument or a default member initializer: what
                                        // that is written in (Env::of, in `member`), and where the outermost call or object is that takes it
    DefaultSite default_site;           // the default member initializer the generator puts in an object's image
    // Whether "__builtin_is_constant_evaluated()" was asked for in a value worked out since this was cleared.
    bool asked_whether_constant;
    u32 const_pack_at;                  // 1 + the element a pack expansion is being evaluated for, 0 in none
    u32 judged_operands;                // inside this many nested requirements of a function body: a "decltype" or "sizeof" operand is judged by the rules for calls
    u32 requirement;                    // the token where the requirement being judged begins, 0 in none
    bool types_default_argument;        // while a default argument is typed for a call of its function, whose type is known
    HashMap<u64, u32> unequal_told;     // instance << 32 | operator== at namespace scope: whether an operator!= is beside it (unequal_beside)
    HashMap<u64, u32> no_conversions;   // instance << 32 | class: those with no conversion function (all_conversion_functions)
    u32 static_asked;                   // the function declared_static was asked about last, and what it told
    bool static_told;
    bool only_checking;                 // sema_check runs: nothing is generated from what is worked out from here on
    u32 unevaluated;                    // inside this many operands that are only judged, not evaluated:
                                        //   the functions they name are not wanted as bodies
    u32 closure_waits;                  // how many times what a class is was not known for want of the captures of a
                                        //   lambda: an answer it changed during is not kept, it may be known later
    u32 cut_retries;                    // how many failures were not recorded for that (limited by kMaxCutRetries)
    u32 instances_nested;               // how many instances of templates are being worked out, one asked for by another
    bool instances_too_deep;            // more than may be: reported, and nothing after it is
    u64 instances_stack;                // where the stack was at the outermost of them
    u32 depth_cuts;                     // how many times the limit on that nesting cut an operand short
    u32 local_addresses;                // inside the value of a constant that can hold no address (an integer, a bool): a
                                        // block's own array has one there, "constexpr auto n = (a + 3) - a;"
    HashMap<u64, u64> argument_lambdas;  // the Lambda nodes whose closures are template arguments (closure_value_arg), and how: ArgumentLambda
    HashMap<u64, u64> lambda_functions;  // a Lambda node to the function its expression is written in, and
                                         //   << 32 the Lambda whose body it is in, if any
    HashMap<u64, u64> deductions;       // a hash of a function template and a call's argument types to what
                                        //   deduce_call made of them: instance << 2 | its result + 1
    HashMap<u64, u32> assignable_members;  // a class, its instance and how it is assigned (members_assignable) to what its
                                           //   members' assignments answered: Answer + 1, or 4 while it is being worked out
    HashMap<u64, u64> class_answers;       // a hash of a question about a class and its types (class_answer_key) to Answer + 1, and with
                                           //   one that is not known << 2 the count of instances then
    HashMap<u64, u32> moved_members;       // a class and a question about moving it (moved_by_members) to the answer
    HashMap<u64, u32> deduction_insts;  // function template << 32 | the instance it is a member of, to an
                                        //   instance with none of the template's own arguments (deduce_call)
    HashMap<u64, u64> class_asked;      // look_at_asked_members: a class definition a template makes << 3 | which check, to first << 32 | count in:
    Array<u32> asked_members;
    HashMap<u32, u32> spec_insts; // an explicit specialization's class to its instance
    HashMap<u32, u32> function_spec_insts;  // a function template's explicit specialization to the instance it
                                            //   is (specialized_template), or 0 if that is not known
    HashMap<u32, u32> inst_specs; // an instance to the explicit specialization that declares it, or 0
    HashMap<u32, u32> spec_last;  // a class template to the last explicit specialization of it seen defined at namespace scope
    HashMap<u32, u32> spec_prev;  // that specialization to the one defined before it
    HashMap<u32, u64> spec_args;  // a specialization at namespace scope to its own arguments: first << 32 | count
    Array<Entity> completed;      // classes in an instance whose definition was needed, in order
    Array<PackSub> pack_subs;
    Array<u32> call_params;       // the parameters bound by each instance of a generic lambda's body (Inst::call_params)
    const struct Typer* emit_typer;     // while a statement or a local's type is worked out: an expression in that lambda is
                                        //   typed with its locals and "auto" parameters (unevaluated_typer)
    HashMap<u64, u32> closure_binds;     // a Lambda node written inside a lambda with "auto" parameters, the
                                         //   instance it is typed in and the types they had (hashed), to 1 + its
                                         //   ClosureBind in closure_bind_list
    Array<ClosureBind> closure_bind_list;
    Array<ClosureElement> closure_elements;
    Array<OuterPack> outer_packs;
    Array<Value> const_cells;     // objects of classes and arrays that constants hold, past the call that
                                  //   made them: each a cell holding its length and type, then its slots
    HashMap<u64, u32> const_blocks;  // a hash of a block's type and slots to the latest of
    Array<ConstBlock> const_block_list;  //   const_block_list with that hash, + 1 (not a variable's own)
    HashMap<u64, u32> const_variable_blocks;  // a variable (its instance above it) to the head of its own block + 1
    HashMap<u64, u32> const_calls;   // a hash of a function and its instance's arguments to the latest
    Array<ConstCall> const_call_list;  //   of const_call_list with that hash, + 1: results of calls that
                                       //   are always the same (sema_const.cpp keeps_result)
    Array<LambdaSpan> lambda_spans;  // the lambdas among the first lambda_nodes_seen nodes, in the nodes' order
    u32 lambda_nodes_seen;           //   (sema_expr.cpp lambdas_around)
    u32 no_lambda_first;             // tokens that are in none of the first no_lambda_seen of them: from here
    u32 no_lambda_end;               //   up to here (sema_expr.cpp in_a_lambda)
    u32 no_lambda_seen;
    HashMap<u64, u32> lambdas_around_lambdas;  // a function's body << 32 | a Lambda node to the lambda in that body it is
                                               //   written in, + 1 (0: not in the body), as lambda_around finds it
    Array<u8> declared_once;      // by declaration: 1 for a function sema_redeclarations found no other declaration of
    Array<u32> param_needs;       // by declaration: what a call of the function must be given, once asked for (required_params)
    HashMap<u32, u32> local_numbers;  // a class in a function no other object file defines, or in a lambda, to its number
                                      //   among those of its name there (put_local_home)
    HashMap<u32, u32> class_words;  // a class or enumeration to what its tokens say, kClassWords..., once asked for
    HashMap<u32, u32> destroyed;    // a canonical class type to whether ending an object of it runs a destructor
                                    //   (needs_destruction in ir_emit.cpp): 1 no, 2 yes
    HashMap<u64, u32> own_specials[5];  // a class definition | instance << 32 to own_special's answer in ir_emit.cpp,
                                        //   for each of the functions it is asked for
    HashMap<u64, u32> special_shapes[2];  // the same key to what special_shape in ir_emit.cpp says of its constructors, and of its operator=
    HashMap<u32, u32> trait_ids;  // an identifier to the type trait it names
    u32 depth;                    // instantiations in progress, to stop a runaway
    // Expressions, by Node, once asked about (sema_expr.cpp).
    Array<QualType> expr_types;   // the type; 1 if it is not known, 0 if not asked yet
    Array<u8> expr_info;          // the value category, and 4 for a null pointer constant, 16 for one typed only to ask what a body returns
    Array<u8> expr_bits;          // a bit-field's width + 1
    SemaStats stats;
    Array<SemaDiag> diags;        // what sema_report was given: empty unless the program is wrong
    u32 error_count;              // the errors among them
    HashMap<u32, u32> bad_template_ids; // names of class template-ids, by token, whose arguments the template cannot take
    HashMap<u32, u32> declared_free;   // the names declared somewhere that is no class (built with declared_names)
    HashMap<u32, u32> declared_global; // the names declared somewhere no "N::" or "C::" is needed (built with declared_names)
    HashMap<u32, u32> declared_first;  // the first token any declaration of a name is at (built with declared_names)
    HashMap<u32, u32> declared_names;  // every name some declaration has, by identifier: built the first time a name is
    u32 open_records[64];            // the records init_fields is making now, to stop one that makes itself
    u32 open_record_count;
    u32 open_made[64];               // the classes construct is making now, likewise
    u32 open_made_count;
    bool declared_names_built;         //   asked about (sema_name_is_declared)
    bool printing_function_class;  // the class a function is named a member of is being printed
    bool printing_cxx;             // a type is being printed as C++ has it: no "enum" or "struct" that is not written, "E::a"
};
UC_ASSERT_PLAIN_DATA(Sema);

bool sema_init(Sema* s);
void sema_destroy(Sema* s);
// Starts on a parsed translation unit; what an earlier one left is dropped.
void sema_begin(Sema* s, Parser* p, const SemaOptions& options);
// Records that the program has diagnostic `code` at token `tok`. One for each (token, code); at
// most kMaxDiags errors and kMaxWarnings warnings. The tokens are in the parser's table; parse_token_place gives the line.
void sema_report(Sema* s, u32 tok, DiagSeverity severity, DiagCode code);
// The same, with the token of a second place it is about (0: none) and what its text ends in (copied; empty: nothing).
void sema_report_more(Sema* s, u32 tok, DiagSeverity severity, DiagCode code, u32 note, Str detail);
// An error whose text ends in the types it is about: what is converted and to what, or the operands of an operator. `second`
// may be 0.
// "'A' to 'B'" of two types as diagnostics write them, `between` between them; `second` may be 0. Kept in the arena.
Str sema_type_pair(Sema* s, QualType first, QualType second, Str between);
void sema_report_types(Sema* s, u32 tok, DiagCode code, QualType first, QualType second);
// The same of a warning.
void sema_report_types_as(Sema* s, u32 tok, DiagSeverity severity, DiagCode code, QualType first, QualType second);
// Whether any declaration in the program has the name `ident` (an identifier), in any scope.
bool sema_name_is_declared(Sema* s, u32 ident);
// Whether the file writes "__attribute__((word))" (or "__word__") anywhere, for the words that
// every declaration, function or call is asked about: looking through each one for a word no file
// here says costs more than the rest of the work. (A word not in its list: taken as written.)
bool sema_writes_gnu_attribute(Sema* s, Str word);
// Like it, but false for a name that only variables and parameters of blocks and functions have (the parser
// looked those up by scope, so a use it left unresolved is outside them).
bool sema_name_is_declared_outside_blocks(Sema* s, u32 ident);
// Whether every declaration of the name is after token `tok` (and there is one): not found where `tok` is used.
bool sema_name_only_in_classes(Sema* s, u32 ident);  // every declaration of it is a member of a class
bool sema_name_declared_only_after(Sema* s, u32 ident, u32 tok);
bool sema_name_out_of_reach(Sema* s, u32 ident, u32 from);  // every declaration is in a class or a namespace not seen from scope `from`
// Our own wording for a diagnostic.
const char* sema_diag_text(DiagCode code);
// The kWarn or kMore bit that turns the warning `code` on (one of the two is 0; both, for what no flag turns off).
u64 sema_warning_bit(DiagCode code);
u64 sema_more_warning_bit(DiagCode code);
u64 sema_third_warning_bit(DiagCode code);
WarningSet sema_warning_bits(DiagCode code);  // the two together: none set for what no flag turns off

// The type of a declaration (Var, Field, Function, Typedef, Param, Class, Enum), or 0.
QualType sema_decl_type(Sema* s, u32 decl);
// The layout of a complete class, or null with *why saying what is missing.
const RecordLayout* sema_layout(Sema* s, u32 class_decl, Why* why);
// The same for a record type, which may be a template's specialization.
const RecordLayout* sema_type_layout(Sema* s, QualType record, Why* why);
// Where field `field` is in an object of `layout`'s class, in bytes: among its own fields,
// those of its unnamed members, and those of its bases. `bit`, if given, is how far into that
// byte a bit-field begins; `owner_inst` the instance of the class the field is declared in.
bool field_place(Sema* s, const RecordLayout* layout, u32 field, u64* offset, u32 depth, u32* bit = nullptr, u32* owner_inst = nullptr);
// The layout of class type `record` if it has been laid out already; null if not, without
// laying it out (debug information describes in full only the classes the program needed
// complete, as clang does).
const RecordLayout* sema_layout_if_done(Sema* s, QualType record);

inline const Type& type_of(const Sema* s, QualType t) { return s->types.data[qt_index(t)]; }
inline QualType canonical(const Sema* s, QualType t) { return type_of(s, t).canonical | qt_quals(t); }
// Size and alignment in bytes. False if not known (an Unresolved type, an incomplete class).
bool sema_size_align(Sema* s, QualType t, u64* size, u32* align, Why* why);
// The alignment a variable is declared with, "alignas(16) float T[4];" or
// "__declspec(align(16)) ...", in bytes: 0 if none (its type's then).
u32 sema_decl_align(Sema* s, u32 var, u32 inst);
// Whether "alignas" on the variable, member or class `decl` asks for less than its type has.
bool sema_alignas_too_small(Sema* s, u32 decl);
// Whether "alignas" is written for the declaration.
bool sema_alignas_written(Sema* s, u32 decl);

// Writes a type as clang prints it in -fdump-record-layouts (C printing rules: "_Bool",
// "(void)", records with their keyword).
void sema_print_type(Sema* s, QualType t, Arena* out);
// A type as clang prints it in C++, in __PRETTY_FUNCTION__: qualified, with no class keyword,
// "bool", trailing default template arguments left out. Into out[0, cap), as
// sema_print_type_to.
u32 sema_print_type_cxx(Sema* s, QualType t, char* out, u32 cap);
// Room for a type in the name of a function: a task with 18 parameters of class templates is over a thousand characters.
constexpr u32 kPrintedType = 8192;
// The same as it is in the name of a function that converts to it, "operator Y": a class by its name alone, no "N::" and no arguments.
u32 sema_print_converted_to(Sema* s, QualType t, char* out, u32 cap);
// The same into out[0, cap): how many characters, cap if it did not fit. (For a caller whose
// text is on the scratch arena, which printing uses.)
u32 sema_print_type_to(Sema* s, QualType t, char* out, u32 cap);
// The own name of a class or enum, without the scopes around it, as clang gives it to a debugger:
// "TArray<int,TSizedDefaultAllocator<32> >". What does not fit is cut off.
u32 sema_print_debug_name(Sema* s, QualType t, char* out, u32 cap);
// The same with a declarator inside: a function's type around "f" is "int f(char *)".
u32 sema_print_declarator_to(Sema* s, QualType t, Str declarator, char* out, u32 cap);

// Writes the layout of every record that would be laid out, as clang's
// -fdump-record-layouts-complete does, and for each one that is not, a line
// "*** Not laid out <reason> <name>". The records of template specializations follow the others.
Str sema_print_layouts(Sema* s, Arena* arena);

// A table of virtual functions in an object of a class: how far into the object its pointer
// is, and the class that brought that pointer in (whose name the table's mangled name carries
// where the object has several tables: "??_7C@@6BB@@@").
// A table an object of a class points at: where the pointer is, and the classes that tell its
// name from those of the object's other tables (the Microsoft names, as clang works them out:
// none when there is one table; else, outward from the pointer, as many bases as it takes).
struct VTableAt {
    u64 offset;
    u32 path_len;
    u32 reserved;
    Entity path[3];
};
UC_ASSERT_PLAIN_DATA(VTableAt);
// The tables of virtual functions an object of class `class_decl` (in `inst`) has, the one at
// its start first. False if they are not worked out.
bool sema_vtables(Sema* s, u32 class_decl, u32 inst, Array<VTableAt>* out);
// Its vbtables: where each vbptr is, and the name's classes. False if they are not worked out.
bool sema_vbtables(Sema* s, u32 class_decl, u32 inst, Array<VTableAt>* out);
// The slots of the table whose pointer is `offset` bytes into an object of the class, in order, the Microsoft way,
// pushed on `out`: the table at its start is the class's own; another is a base's, with the class's overriders in place.
// Nothing is pushed for a class with no virtual functions. False if it is not worked out, for a base or
// a signature that is not known, or if the functions are all in virtual bases' tables and there is none at the start.
bool sema_vtable_at(Sema* s, u32 class_decl, u32 inst, u64 offset, Array<VSlot>* out);
// Where virtual member function `fn` (its declaration in its class, in `inst`) has its slot:
// the offset of the table in an object of its class, which is also where its "this" points
// in that object, and the slot. The table at the object's start if it is there.
bool sema_vtable_place(Sema* s, u32 fn, u32 inst, u64* offset, u32* index);
// Whether a table of class `cls` (in `cls_inst`) holds virtual function `fn` (in `inst`): no class down to `cls` overrides it there.
bool sema_class_has_in_vtable(Sema* s, u32 cls, u32 cls_inst, u32 fn, u32 inst);
// A line for each class that has one table of virtual functions: the table's mangled name
// ("??_7S@@6B@"), then a tab and the mangled name of each slot's function ("_purecall" for a
// pure one, "?" for one with no name yet). For checking against the tables in clang's IR.
Str sema_print_vtables(Sema* s, Arena* arena);
// The name of a thunk for virtual function `fn` (in `inst`) in a slot of function `sig` (in
// `sig_inst`): `fn`'s name with `access` ("Q", "W8", "$4...") in place of its access letter, and
// `sig`'s type after it, as clang-cl names the thunk that moves a covariant result.
bool sema_mangle_thunk(Sema* s, u32 fn, u32 inst, u32 sig, u32 sig_inst, Str access, Arena* out);
// The mangled name of class type `record` as it is inside other names: "S@N@@". False if it
// has none yet.
bool sema_mangle_class(Sema* s, QualType record, Arena* out);
// The mangled name of a table of class type `record`: "??_7" (virtual functions) or "??_8"
// (virtual bases), the class, "6B" or "7B", the classes of `path` (sema_vtables') that tell the
// class's tables apart, and "@": "??_7D@@6BB@@@", "??_7V1@x@@6B01@@". False if it has none yet.
bool sema_mangle_table(Sema* s, QualType record, const Entity* path, u32 path_len, bool vbtable, Arena* out);
// The mangled name of type `type` as a type is written inside other names: "H", "PEAH",
// "UFoo@@". False if it has none yet.
// (`unmarked`: the name as clang writes it, without what tells this file's own types from another's:
// for a type descriptor's string.)
bool sema_mangle_type(Sema* s, QualType type, Arena* out, bool unmarked = false);
// The mangled name of an implicitly declared special member of class type `record`: its
// default, copy or move constructor, copy or move assignment, or destructor (virtual if it
// overrides a base's). False if it has none yet.
enum : u32 { kSpecialDefault = 1, kSpecialCopy, kSpecialMove, kSpecialCopyAssign, kSpecialMoveAssign, kSpecialDestructor };
bool sema_mangle_special(Sema* s, QualType record, u32 kind, bool is_virtual, Arena* out);

// The name declaration `decl` (a function or a variable) has in an object file, the Microsoft
// way, written to `out`. `inst` is the instance it is read in: a class template's
// specialization for a member of one, the instance that holds a function template's arguments
// for its function, or 0. False, with nothing written, for what is not mangled yet: see
// sema_mangle.cpp.
bool sema_mangle(Sema* s, u32 decl, u32 inst, Arena* out);
// The same for a variable of a namespace, a const one of this object file's own too, which sema_mangle gives no name while only its
// value is used: for one whose address is wanted. (sema_mangle gives it that name from then on.)
bool sema_mangle_constant(Sema* s, u32 decl, Arena* out);
// The name of the static local variable `var`, declared in the outermost block of function
// `fn`: "?v@?1??f@@YAHXZ@4HA". `type` is its type where the caller knows it ("static auto v =
// ...", deduced in the body), else 0. False if it has none here (a type not named yet).
// With `lambda`, one declared in the body of the lambda at that node (in `fn`), named in its
// call operator as clang names it: "?v@?1???R<lambda_1>@?0??f@@YAHXZ@QEBA?A?<auto>@@XZ@4HA". `bind`: Type::b of its class.
// The name of the template parameter object `arg` (a kArgParamObject) is, "??__N" and its value: written to `out`. False if not known.
bool sema_mangle_parameter_object(Sema* s, const TArg& arg, Arena* out);
bool sema_mangle_static_local(Sema* s, u32 var, u32 fn, u32 inst, QualType type, Arena* out, u32 lambda = 0, u32 bind = 0);
// A line with sema_mangle's name for each function and variable of a namespace or a class that
// it can name, of each class template's specialization that was instantiated, and of each
// function template's specialization a call resolved to. For checking against clang's names.
Str sema_print_mangled(Sema* s, Arena* arena);

// Writes parse_print_bodies' line for each function body, with each expression's word followed
// by "@" and the expression's type (spaces as "~", "#L" after an lvalue's and "#X" after an
// xvalue's), or, where the type is not known, by "@?" and a word for the innermost operand that
// stopped it ("Call.FunctionTemplate"). For checking against clang's -ast-dump.
Str sema_print_expression_types(Sema* s, Arena* arena);
// The same without the text: for the errors and warnings it finds. `scratch` is as it was afterwards.
void sema_check(Sema* s, Arena* scratch);
// The lines after the last function's are for the bodies of template instances that calls
// resolved to, each "@inst <name> <the function's type>", a tab and the words.
// Writes a line for each typedef outside templates: its name, a tab, the type it stands for.
Str sema_print_typedefs(Sema* s, Arena* arena);
const char* why_name(Why why);

}  // namespace uc
