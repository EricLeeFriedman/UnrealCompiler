// The warnings sema can report, each off until a -W flag turns it on, as for clang-cl: -W<name>,
// -Wno-<name> and the groups -Wall, -Wextra, -Weverything and -Wunused. clang-cl's /W levels are the
// driver's to read (server/cc_args.cpp).
// Here, apart from sema.h, so the driver can read the flags without linking sema.
#ifndef UC_SEMA_WARNINGS_H
#define UC_SEMA_WARNINGS_H

#include "pp/pp.h"
#include "base/core.h"

#include <cstring>

namespace uc {

// The warnings that are on, turned off or made errors: a bit each. Word 0 has the kWarn bits, word 1 the kMore bits, and what
// comes after is for the flags to come, which need no change outside of sema and this file.
constexpr u32 kWarningWords = 3;

struct WarningSet {
    u64 words[kWarningWords];
};
UC_ASSERT_PLAIN_DATA(WarningSet);

// Whether any warning is in both.
inline bool warnings_any(const WarningSet& set, const WarningSet& of) {
    u64 found = 0;
    for (u32 i = 0; i < kWarningWords; ++i) found |= set.words[i] & of.words[i];
    return found != 0;
}

inline void warnings_turn_on(WarningSet* set, const WarningSet& which) {
    for (u32 i = 0; i < kWarningWords; ++i) set->words[i] |= which.words[i];
}

inline void warnings_turn_off(WarningSet* set, const WarningSet& which) {
    for (u32 i = 0; i < kWarningWords; ++i) set->words[i] &= ~which.words[i];
}

enum : u64 {
    kWarnUnusedVariable = u64{1} << 0,
    // The implicit copy constructor of a class that declares a copy assignment operator or a destructor
    // (not in -Wall here): of one that is user-declared but not user-provided (= default, = delete), and of one user-provided.
    kWarnDeprecatedCopyDeclared = u64{1} << 2,
    kWarnDeprecatedCopyProvided = u64{1} << 3,
    kWarnDeprecatedDtorDeclared = u64{1} << 4,
    kWarnDeprecatedDtorProvided = u64{1} << 5,
    kWarnDeprecatedDeclarations = u64{1} << 13,  // -Wdeprecated-declarations: a use of what is marked deprecated
    kWarnDeprecated = kWarnDeprecatedDeclarations | kWarnDeprecatedCopyDeclared | kWarnDeprecatedCopyProvided | kWarnDeprecatedDtorDeclared | kWarnDeprecatedDtorProvided,
    kWarnImplicitFallthrough = u64{1} << 1,
    kWarnIgnoredAttributes = u64{1} << 7,  // -Wignored-attributes: an attribute put where it does nothing
    kWarnReturnType = u64{1} << 9,  // -Wreturn-type: "return;" in a function that returns a value (an error in clang unless this is turned off)
    kWarnUnusedLabel = u64{1} << 11,      // -Wunused-label
    kWarnUnusedParameter = u64{1} << 12,  // -Wunused-parameter: -Wextra and -Weverything turn it on
    kWarnNarrowingOff = u64{1} << 10,  // -Wno-c++11-narrowing (the only one of these that is on without a flag): a list's narrowing is not an error
    kWarnUnusedValue = u64{1} << 8,  // -Wunused-value: an expression statement whose value is not used
    kWarnFormat = u64{1} << 6,  // -Wformat: printf-like calls
    kWarnTautologicalCompare = u64{1} << 15,  // -Wtautological-compare (on in clang, so in -Wall and the harness): a comparison of an object with itself
    kWarnSignCompare = u64{1} << 14,  // -Wsign-compare: comparing a signed integer that may be negative with an unsigned one (-Wextra; -Wall in C++)
    kWarnInaccessibleBase = u64{1} << 16,  // -Winaccessible-base (on in clang, so in -Wall and the harness): a direct base that is also a base of another base
    kWarnUnusedResult = u64{1} << 17,  // -Wunused-result (on in clang): a discarded result marked nodiscard or warn_unused_result
    kWarnUnusedButSetVariable = u64{1} << 18,   // -Wunused-but-set-variable: a local that is given values and never read
    kWarnUnusedButSetParameter = u64{1} << 19,  // -Wunused-but-set-parameter: the same of a parameter (-Wextra)
    kWarnUnusedComparison = u64{1} << 20,  // -Wunused-comparison (on in clang): "x == 1;", a comparison whose result is thrown away
    kWarnDeleteNonVirtualDtor = u64{1} << 22,          // -Wdelete-non-abstract-non-virtual-dtor (-Wall): "delete" of a polymorphic class
    kWarnDeleteAbstractNonVirtualDtor = u64{1} << 23,  // -Wdelete-abstract-non-virtual-dtor (on in clang)
    kWarnUndef = u64{1} << 24,  // -Wundef: a name that is no macro in "#if", which is then 0 (the preprocessor's)
    kWarnMacroRedefined = u64{1} << 26,  // -Wmacro-redefined (on in clang)
    kWarnExtraTokens = u64{1} << 27,     // -Wextra-tokens (on in clang)
    kWarnReorder = u64{1} << 25,  // -Wreorder-ctor (-Wall): member initializers not in the order of the members
    kWarnParentheses = u64{1} << 28,  // -Wparentheses (on in clang): "if (a = b)" and a dangling else, of what it holds
    kWarnShadow = u64{1} << 21,  // -Wshadow: a local or parameter that hides another variable or a member
    // -Wreturn-stack-address, -Wsizeof-pointer-memaccess, -Wdynamic-class-memaccess, -Wmismatched-new-delete, -Wdivision-by-zero,
    // -Wshift-count-overflow, -Wstring-plus-int, -Wempty-body (on in clang)
    kWarnReturnStackAddress = u64{1} << 29,
    kWarnSizeofPointerMemaccess = u64{1} << 30,
    kWarnDynamicClassMemaccess = u64{1} << 31,
    kWarnMismatchedNewDelete = u64{1} << 32,
    kWarnDivisionByZero = u64{1} << 33,
    kWarnShiftCountOverflow = u64{1} << 34,
    kWarnStringPlusInt = u64{1} << 35,
    kWarnEmptyBody = u64{1} << 36,
    // -Winfinite-recursion, -Wself-assign, -Wrange-loop-construct, -Woverloaded-virtual (-Wall)
    kWarnInfiniteRecursion = u64{1} << 37,
    kWarnSelfAssign = u64{1} << 38,
    kWarnRangeLoopConstruct = u64{1} << 39,
    kWarnOverloadedVirtual = u64{1} << 40,
    // -Wunreachable-code; and, under -Wunreachable-code-aggressive alone, a "break" or a "return" never reached
    kWarnUnreachableCode = u64{1} << 41,
    kWarnUnreachableJump = u64{1} << 42,
    // (The parts of -Wparentheses that have flags of their own.)
    kWarnLogicalNotParentheses = u64{1} << 43,
    kWarnBitwiseParentheses = u64{1} << 44,
    kWarnShiftParentheses = u64{1} << 45,
    kWarnSizeofDiv = u64{1} << 46,  // -Wsizeof-pointer-div, -Wsizeof-array-div
    kWarnSizeofArrayArgument = u64{1} << 47,
    kWarnStringCompare = u64{1} << 48,
    kWarnSwitchBool = u64{1} << 49,
    kWarnSelfMove = u64{1} << 50,  // -Wself-move (-Wall)
    kWarnSelfAssignField = u64{1} << 51,  // -Wself-assign-field (on in clang; "-Wself-assign" has it too)
    kWarnFormatSecurity = u64{1} << 52,     // -Wformat-security (on in clang): "printf(s)"
    kWarnPessimizingMove = u64{1} << 53,     // -Wpessimizing-move, -Wredundant-move (-Wall): "return std::move(x);"
    kWarnRedundantMove = u64{1} << 54,
    kWarnCharSubscripts = u64{1} << 55,      // -Wchar-subscripts (-Wall)
    kWarnBoolOperation = u64{1} << 56,       // -Wbool-operation (-Wall): "~b"
    kWarnDeleteIncomplete = u64{1} << 57,    // -Wdelete-incomplete (on in clang)
    // -Wbitfield-constant-conversion and its -Wsingle-bit-bitfield-constant-conversion (on in clang): a constant that a
    // bit-field cannot hold. -Wbitfield-enum-conversion (off in clang, on in an Unreal build): an enumeration whose values it cannot.
    kWarnBitfieldConstant = u64{1} << 58,
    kWarnSingleBitfieldConstant = u64{1} << 59,
    kWarnBitfieldEnum = u64{1} << 60,
    // -Wdangling-gsl, -Wdangling-field and -Wdangling-assignment (on in clang): a pointer or reference left pointing into a
    // temporary. ("-Wdangling" holds -Wreturn-stack-address too.)
    kWarnDangling = u64{1} << 61,
    // -Wuninitialized (on in clang), as far as it is told without following the paths of a function: a variable used in its
    // own initializer, and a member used in a constructor's initializers before it is set.
    kWarnUninitialized = u64{1} << 62,
    // -Warray-bounds (on in clang): a constant index outside the array it is applied to.
    kWarnArrayBounds = u64{1} << 63,
    kWarnStatementDefaults = kWarnArrayBounds | kWarnUninitialized | kWarnDangling | kWarnBitfieldConstant | kWarnSingleBitfieldConstant | kWarnReturnStackAddress | kWarnSizeofPointerMemaccess | kWarnDynamicClassMemaccess | kWarnMismatchedNewDelete | kWarnDivisionByZero |
                             kWarnShiftCountOverflow | kWarnStringPlusInt | kWarnEmptyBody |
                             kWarnSelfAssignField | kWarnLogicalNotParentheses | kWarnShiftParentheses | kWarnSizeofDiv | kWarnSizeofArrayArgument | kWarnStringCompare | kWarnSwitchBool |
                             kWarnFormatSecurity | kWarnDeleteIncomplete,
    kWarnStatementAll = kWarnInfiniteRecursion | kWarnSelfAssign | kWarnRangeLoopConstruct | kWarnOverloadedVirtual | kWarnSelfMove | kWarnBitwiseParentheses | kWarnPessimizingMove | kWarnRedundantMove | kWarnCharSubscripts | kWarnBoolOperation,
    // What clang has on with no flag, of these.
    kWarnClangDefault = kWarnStatementDefaults | kWarnParentheses | kWarnMacroRedefined | kWarnExtraTokens | kWarnDeprecatedDeclarations | kWarnDeleteAbstractNonVirtualDtor | kWarnInaccessibleBase | kWarnReturnType | kWarnUnusedResult | kWarnUnusedComparison | kWarnTautologicalCompare | kWarnFormat | kWarnUnusedValue | kWarnIgnoredAttributes,
    kWarnAll = kWarnStatementAll | kWarnParentheses | kWarnReorder | kWarnDeleteNonVirtualDtor | kWarnDeleteAbstractNonVirtualDtor | kWarnUnusedComparison | kWarnUnusedButSetVariable | kWarnUnusedResult | kWarnUnusedVariable | kWarnFormat | kWarnTautologicalCompare | kWarnInaccessibleBase,  // (-Wall, -Wextra)
    kWarnEverything = kWarnStatementDefaults | kWarnStatementAll | kWarnParentheses | kWarnReorder | kWarnUndef | kWarnMacroRedefined | kWarnExtraTokens | kWarnDeleteNonVirtualDtor | kWarnDeleteAbstractNonVirtualDtor | kWarnShadow | kWarnUnusedComparison | kWarnUnusedButSetVariable | kWarnUnusedButSetParameter | kWarnUnusedResult | kWarnUnusedVariable | kWarnImplicitFallthrough | kWarnDeprecated | kWarnFormat | kWarnIgnoredAttributes | kWarnUnusedValue | kWarnReturnType | kWarnUnusedLabel | kWarnUnusedParameter | kWarnSignCompare | kWarnTautologicalCompare | kWarnInaccessibleBase | kWarnBitfieldEnum,
};

// Clang's groups -Wmost and -Wall of these, what is on without a flag included: "-Wno-all" turns that off too.
constexpr u64 kWarnGroupMost = (kWarnAll & ~u64{kWarnParentheses | kWarnBitwiseParentheses}) | kWarnUnusedLabel | kWarnUnusedValue | kWarnFormat | kWarnFormatSecurity | kWarnReturnType | kWarnSelfAssign | kWarnSelfAssignField |
                               kWarnSizeofArrayArgument | kWarnStringPlusInt | kWarnUninitialized;
constexpr u64 kWarnGroupAll = kWarnGroupMost | kWarnAll | kWarnLogicalNotParentheses | kWarnShiftParentheses | kWarnSwitchBool;

// The warnings for which the word above has no bit left: a second word of them, kept beside it.
enum : u64 {
    kMoreLogicalOpParentheses = u64{1} << 0,     // "a || b && c"
    kMoreParenthesesEquality = u64{1} << 1,      // "if ((a == b))"
    kMoreOverloadedShiftParentheses = u64{1} << 2,
    kMoreReorderInitList = u64{1} << 3,          // ".b = 1, .a = 2"
    kMorePointerBool = u64{1} << 4,              // a function, array or "&x" tested for truth
    kMoreUndefinedBool = u64{1} << 5,            // "this" or "&reference" tested for truth
    kMoreForLoopAnalysis = u64{1} << 6,
    kMoreConstantConversion = u64{1} << 7,       // "char c = 300;"
    kMoreLiteralConversion = u64{1} << 8,        // "int x = 3.7;"
    kMoreConstantLogicalOperand = u64{1} << 9,   // "x && 5"
    kMoreMissingFieldInitializers = u64{1} << 10,
    kMoreMissingBraces = u64{1} << 11,
    kMoreExceptions = u64{1} << 12,              // a handler behind one of its base, a throw from what does not throw
    kMoreIntToPointerCast = u64{1} << 13,        // "(int*)i"
    kMorePointerToIntCast = u64{1} << 14,        // "(int)p"
    kMoreUnknownAttributes = u64{1} << 15,       // "[[foo::bar]]" and "__attribute__((bogus))"
    kMorePureCall = u64{1} << 16,                // "f();" of a pure virtual in a constructor
    kMoreNullDereference = u64{1} << 17,         // "*(int*)0 = 1;"
    kMoreUnsequenced = u64{1} << 18,             // "i++ + i"
    kMoreXorAsPower = u64{1} << 19,              // "2 ^ 8"
    kMoreShiftCountNegative = u64{1} << 20,
    kMoreTransposedMemset = u64{1} << 21,        // "memset(p, 32, 0)"
    kMoreAbsoluteValue = u64{1} << 22,           // "abs(u)" of an unsigned, "fabsf(d)" of a double
    kMoreVexingParse = u64{1} << 23,             // "T x();" in a function declares a function
    kMoreMismatchedTags = u64{1} << 24,          // "class X" of what is elsewhere "struct X"
    kMoreDefaultedDeleted = u64{1} << 25,        // "S(const S&) = default;" where a member cannot be copied
    kMoreExtraQualification = u64{1} << 26,      // "void C::f();" in C itself
    kMoreMissingDeclarations = u64{1} << 27,     // "int;", "typedef struct A {};"
    kMoreDeprecatedVolatile = u64{1} << 28,      // "++v" of a volatile, a volatile parameter
    kMoreBitwiseForLogical = u64{1} << 29,       // "f() | g()" of two truth values
    kMoreUnqualifiedFriend = u64{1} << 30,       // "friend class B;" of a B in a namespace outside
    kMoreExportedDeclaration = u64{1} << 31,     // "extern template struct __declspec(dllexport) A<int>;"
    kMoreConstantToFloat = u64{1} << 32,         // "float f = 2147483647;"
    kMoreInlineReopened = u64{1} << 33,          // "inline namespace N {} namespace N {}"
    kMoreExternInitializer = u64{1} << 34,       // "extern int x = 1;"
    kMoreMain = u64{1} << 35,                    // "int main;", "return true;" from main
    kMoreUnevaluated = u64{1} << 36,             // "sizeof(x++)"
    kMoreUserLiteral = u64{1} << 37,             // "operator""s" without "_"
    kMoreSpecializationStorage = u64{1} << 38,   // "template <> static void f<int>()"
    kMoreWritableStrings = u64{1} << 39,         // "char* p = \"x\";"
    kMoreMainReturnType = u64{1} << 40,          // C's "void main(void)"
    kMoreWarningDirective = u64{1} << 41,        // "#warning x" (the preprocessor's)
    kMorePragmaMessage = u64{1} << 42,           // "#pragma message("x")", which "-Werror" makes no error
    kMoreNamespaceQualification = u64{1} << 43,  // "void N::g();" in N
    kMoreMissingDesignated = u64{1} << 44,       // "{.a = 1}" of a struct with more members
    kMoreImplicitFunctionOff = u64{1} << 45,     // -Wno-implicit-function-declaration: C's call of an undeclared function is not an error
    kMoreFunctionPointerOff = u64{1} << 46,      // -Wno-incompatible-function-pointer-types: nor is C's function pointer of another type
    kMoreIntConversionOff = u64{1} << 50,       // -Wno-int-conversion: nor is C's integer used as a pointer, or a pointer as an integer
    kMoreReturnMismatchOff = u64{1} << 51,      // -Wno-return-mismatch, -Wno-return-type: nor is a value returned from a C "void" function
    kMoreErrorsOff = kMoreImplicitFunctionOff | kMoreFunctionPointerOff | kMoreIntConversionOff | kMoreReturnMismatchOff,
    kMoreUnqualifiedStdCast = u64{1} << 47,      // "move(x)" or "forward<T>(x)" of std's
    kMoreSwitch = u64{1} << 48,                  // a switch on an enumeration that leaves values out
    kMoreMissingOverride = u64{1} << 49,         // an override not marked so, in a class that marks another
    kMoreFortifySource = u64{1} << 52,           // "memcpy(four_bytes, p, 8)"
    kMoreEnumCompare = u64{1} << 53,             // "e == f" of two enumerations
    kMoreAnonEnumConversion = u64{1} << 54,      // the same, or "e + f", where one has no name
    kMoreEnumEnumConversion = u64{1} << 55,      // "e + f" of two enumerations
    kMoreEnumCompareConditional = u64{1} << 56,  // "c ? e : f" of two
    kMoreEnumFloatConversion = u64{1} << 57,     // "e * 1.5f"
    kMoreOutOfRangeCompare = u64{1} << 58,       // "c == 300" of an unsigned char
    kMoreNonnull = u64{1} << 59,                 // "f(0)" where the parameter is "nonnull"
    kMoreUnusedFunction = u64{1} << 60,          // a "static" function nothing names
    kMorePointerInteger = u64{1} << 61,          // C's "p == 1"
    kMoreFormatPedantic = u64{1} << 62,          // a scoped enumeration passed to printf
    kMoreIntegerOverflow = u64{1} << 63,         // "1024 * 1024 * 4096"

    kMoreClangDefault = kMoreNamespaceQualification | kMoreWarningDirective | kMorePragmaMessage | kMoreParenthesesEquality | kMoreOverloadedShiftParentheses | kMoreReorderInitList | kMorePointerBool | kMoreUndefinedBool | kMoreConstantConversion | kMoreLiteralConversion |
                        kMoreConstantLogicalOperand | kMoreExceptions | kMoreIntToPointerCast | kMorePointerToIntCast | kMoreUnknownAttributes | kMorePureCall | kMoreNullDereference |
                        kMoreUnsequenced | kMoreXorAsPower | kMoreShiftCountNegative | kMoreTransposedMemset | kMoreAbsoluteValue | kMoreVexingParse | kMoreDefaultedDeleted | kMoreExtraQualification | kMoreMissingDeclarations | kMoreDeprecatedVolatile | kMoreBitwiseForLogical | kMoreUnqualifiedFriend | kMoreExportedDeclaration | kMoreConstantToFloat | kMoreInlineReopened | kMoreExternInitializer | kMoreMain | kMoreUnevaluated | kMoreUserLiteral | kMoreSpecializationStorage | kMoreWritableStrings | kMoreMainReturnType | kMoreUnqualifiedStdCast | kMoreSwitch | kMoreMissingOverride | kMoreFortifySource | kMoreEnumCompare | kMoreAnonEnumConversion | kMoreEnumEnumConversion | kMoreEnumCompareConditional | kMoreEnumFloatConversion | kMoreOutOfRangeCompare | kMoreNonnull | kMorePointerInteger | kMoreIntegerOverflow,
    kMoreAll = kMoreClangDefault | kMoreMismatchedTags | kMoreLogicalOpParentheses | kMoreForLoopAnalysis | kMoreMissingBraces | kMoreUnusedFunction,  // (-Wall)
    kMoreMost = kMoreReorderInitList | kMoreForLoopAnalysis | kMoreMissingBraces | kMoreMismatchedTags | kMoreBitwiseForLogical | kMoreUnevaluated | kMoreUnusedFunction | kMoreNonnull | kMoreOutOfRangeCompare,
    kMoreExtra = kMoreAll | kMoreMissingFieldInitializers | kMoreMissingDesignated,
};

// The third word, for which there is no room in the two above.
enum : u64 {
    kThirdComment = u64{1} << 0,         // "/*" inside a comment, a "//" comment that goes on (the preprocessor's)
    kThirdFloatToInt = u64{1} << 1,      // "int x = d;"
    kThirdFloatPrecision = u64{1} << 2,  // "float f = d;"
    kThirdIntPrecision = u64{1} << 3,    // "char c = i;"
    kThirdShorten = u64{1} << 4,         // "int i = wide;" of 64 bits
    kThirdIntToFloat = u64{1} << 5,      // "float f = i;"
    kThirdVlaExtension = u64{1} << 6,    // "int a[n];" in C++
    kThirdLibraryRedeclaration = u64{1} << 7,  // C's "char memset(void);"
    kThirdStringPlusChar = u64{1} << 8,        // "s + 'c'"
    kThirdMissingPrototypes = u64{1} << 9,     // "void f() {}" that nothing declared
    kThirdShadowField = u64{1} << 10,          // a member named as an inherited one
    kThirdArrayCompare = u64{1} << 11,         // "a == b" of two arrays
    kThirdArrayParameter = u64{1} << 12,       // "f(int a[2])" declared as "f(int a[])"
    kThirdInvalidSpecialization = u64{1} << 13,  // named only so that "#pragma clang diagnostic ignored" can turn the error off
    kThirdInvalidSpecializationOff = u64{1} << 14,  // -Wno-invalid-specialization: that is no error in the whole file
    kThirdInvalidPaste = u64{1} << 15,     // "a ## b" that makes no token: an error in clang, named only so that it can be turned off
    kThirdInvalidPasteOff = u64{1} << 16,  // -Wno-invalid-token-paste
    kThirdSignConversion = u64{1} << 17,       // "unsigned u = i;"
    kThirdOldStyleCast = u64{1} << 18,         // "(int)x" in C++
    kThirdSuggestOverride = u64{1} << 19,        // an overriding function with no "override"
    kThirdSuggestDtorOverride = u64{1} << 20,    // the same of a destructor
    kThirdInconsistentDtorOverride = u64{1} << 21,  // and where another of the class says it
    kThirdFloatEqual = u64{1} << 22,             // "f == g"
    kThirdSwitchEnum = u64{1} << 23,             // an enumerator no "case" has, "default" or not
    kThirdSwitchDefault = u64{1} << 24,          // a "switch" with no "default"
    kThirdCoveredSwitchDefault = u64{1} << 25,   // a "default" where every enumerator has its "case"
    kThirdNonVirtualDtor = u64{1} << 26,         // virtual functions and a public destructor that is not
    kThirdMisleadingIndentation = u64{1} << 27,  // a statement indented as if the "if" above had it
    kThirdUninitializedLocal = u64{1} << 28,     // "int x; return x;": the part of -Wuninitialized that clang has off until it is asked for ("-Wno-uninitialized-local", a name of ours, leaves only the other)
    kThirdUnusedLambdaCapture = u64{1} << 29,
    kThirdUnusedLocalTypedef = u64{1} << 30,
    kThirdUnusedPrivateField = u64{1} << 31,
    kThirdUnusedConstVariable = u64{1} << 32,
    kThirdUnused = kThirdUnusedLambdaCapture | kThirdUnusedLocalTypedef | kThirdUnusedPrivateField | kThirdUnusedConstVariable,
    kThirdCastQual = u64{1} << 33,
    kThirdExtraSemi = u64{1} << 34,              // in a class
    kThirdExtraSemiOutside = u64{1} << 35,       // -Wc++98-compat-extra-semi, which -Wextra-semi turns on too
    kThirdExtraSemiStatement = u64{1} << 36,
    kThirdStringConversion = u64{1} << 37,       // "bool b = \"x\";"
    kThirdGlobalConstructors = u64{1} << 38,
    kThirdExitTimeDestructors = u64{1} << 39,
    kThirdZeroNull = u64{1} << 40,               // "int* p = 0;"
    kThirdUnknownEscape = u64{1} << 41,          // "\d" in a literal
    kThirdMultiCharacter = u64{1} << 42,         // 'ab' (not four characters, which are a code)
    kThirdPointerCompare = u64{1} << 43,         // "&x == nullptr", an array or a function compared with null
    kThirdUndefinedCompare = u64{1} << 44,       // "this == nullptr", "&reference == nullptr"
    kThirdOrderedFunctions = u64{1} << 45,       // "f < g" of two pointers to functions
    kThirdCommaSubscript = u64{1} << 51,         // "a[b, c]" in C++20: deprecated
    kThirdInvalidNoreturn = u64{1} << 46,        // a [[noreturn]] function that returns
    kThirdReturnCLinkage = u64{1} << 47,         // extern "C" returning a class that C has none of
    kThirdLiteralRange = u64{1} << 56,           // "1e39f", and "f == 0.1" of a float that cannot be 0.1
    kThirdFreeNonheap = u64{1} << 52,            // "free(&x)"
    kThirdBitwiseCompare = u64{1} << 53,         // "(x & 8) == 4"
    kThirdOverlapCompare = u64{1} << 54,         // "x != 2 || x != 3"
    kThirdIgnoredPragmas = u64{1} << 55,         // a "#pragma pack" that does nothing (the parser's)
    kThirdNonPodVarargsOff = u64{1} << 50,        // -Wno-non-pod-varargs (on without a flag): a class given to "..." is not an error
    kThirdImplicitIntOff = u64{1} << 51,          // -Wno-implicit-int: C's parameter that nothing declares is not an error
    kThirdStaticFloatInitOff = u64{1} << 57,     // -Wno-static-float-init: "static const float x = 1.0f;" in a class is not an error
    kThirdDllRedeclared = u64{1} << 48,          // "dllimport" or "dllexport" on a second declaration only, or on the first only
    kThirdClassConversion = u64{1} << 49,        // "operator Base&()" in a class derived from Base: never used
    kThirdDuplicateSpecifier = u64{1} << 59,     // "virtual virtual" (the parser's)
    kThirdMutableReference = u64{1} << 60,        // "mutable int &r;"
    kThirdOldCxxOff = u64{1} << 63,               // -Wno-register, -Wno-dynamic-exception-spec: what C++17 took away is no error
    kThirdErrorsOff = kThirdNonPodVarargsOff | kThirdImplicitIntOff | kThirdStaticFloatInitOff | kThirdOldCxxOff,
    kThirdIgnoredQualifiers = u64{1} << 58,     // "const int f();"
    kThirdInvalidToken = u64{1} << 61,           // a quote that its line does not close (the preprocessor's)
    kThirdBackslashSpace = u64{1} << 62,         // white space between a splice's backslash and the line's end
    kThirdClangDefault = kThirdCommaSubscript | kThirdVlaExtension | kThirdLibraryRedeclaration | kThirdStringPlusChar | kThirdArrayCompare | kThirdUnknownEscape | kThirdMultiCharacter | kThirdPointerCompare | kThirdUndefinedCompare | kThirdOrderedFunctions | kThirdInvalidNoreturn | kThirdReturnCLinkage | kThirdDllRedeclared | kThirdClassConversion | kThirdLiteralRange | kThirdFreeNonheap | kThirdIgnoredPragmas | kThirdDuplicateSpecifier | kThirdMutableReference | kThirdInvalidToken | kThirdBackslashSpace,
    kThirdConversions = kThirdFloatToInt | kThirdFloatPrecision | kThirdIntPrecision | kThirdShorten | kThirdIntToFloat | kThirdSignConversion,  // what the walk of a body is asked for
    kThirdWalked = kThirdConversions | (u64{1} << 8) | (u64{1} << 11) | (u64{1} << 22) | kThirdUnusedLambdaCapture | kThirdUnusedLocalTypedef | kThirdCastQual | kThirdStringConversion | kThirdZeroNull | kThirdPointerCompare | kThirdUndefinedCompare | kThirdOrderedFunctions | kThirdInvalidNoreturn | kThirdLiteralRange | kThirdFreeNonheap | kThirdBitwiseCompare | kThirdOverlapCompare,  // what a walk of the statements finds (bits 8, 11 and 22: kThirdStringPlusChar, kThirdArrayCompare, kThirdFloatEqual)
};

// The same of the third word: returns `third` with the flag applied.
inline u64 sema_apply_third_warning_flag(u64 third, Str flag) {
    struct Named {
        const char* name;
        u64 bits;
    };
    static const Named kNamed[] = {
        {"deprecated", kThirdCommaSubscript}, {"deprecated-comma-subscript", kThirdCommaSubscript}, {"uninitialized", kThirdUninitializedLocal}, {"uninitialized-local", kThirdUninitializedLocal}, {"misleading-indentation", kThirdMisleadingIndentation}, {"cast-qual", kThirdCastQual}, {"unknown-escape-sequence", kThirdUnknownEscape}, {"multichar", kThirdMultiCharacter}, {"invalid-pp-token", kThirdInvalidToken}, {"backslash-newline-escape", kThirdBackslashSpace}, {"tautological-pointer-compare", kThirdPointerCompare}, {"tautological-undefined-compare", kThirdUndefinedCompare}, {"tautological-compare", kThirdPointerCompare | kThirdUndefinedCompare | kThirdBitwiseCompare | kThirdOverlapCompare}, {"literal-range", kThirdLiteralRange}, {"ignored-pragmas", kThirdIgnoredPragmas}, {"free-nonheap-object", kThirdFreeNonheap}, {"tautological-bitwise-compare", kThirdBitwiseCompare}, {"tautological-overlap-compare", kThirdOverlapCompare}, {"ordered-compare-function-pointers", kThirdOrderedFunctions}, {"invalid-noreturn", kThirdInvalidNoreturn}, {"return-type-c-linkage", kThirdReturnCLinkage}, {"inconsistent-dllimport", kThirdDllRedeclared}, {"dll-attribute-on-redeclaration", kThirdDllRedeclared}, {"class-conversion", kThirdClassConversion}, {"zero-as-null-pointer-constant", kThirdZeroNull}, {"global-constructors", kThirdGlobalConstructors}, {"exit-time-destructors", kThirdExitTimeDestructors}, {"extra-semi", kThirdExtraSemi | kThirdExtraSemiOutside}, {"c++98-compat-extra-semi", kThirdExtraSemiOutside}, {"extra-semi-stmt", kThirdExtraSemiStatement}, {"string-conversion", kThirdStringConversion}, {"unused", kThirdUnused}, {"unused-variable", kThirdUnusedConstVariable}, {"unused-const-variable", kThirdUnusedConstVariable}, {"unused-lambda-capture", kThirdUnusedLambdaCapture}, {"unused-local-typedef", kThirdUnusedLocalTypedef}, {"unused-local-typedefs", kThirdUnusedLocalTypedef}, {"unused-private-field", kThirdUnusedPrivateField}, {"comment", kThirdComment}, {"comments", kThirdComment}, {"all", kThirdUninitializedLocal | kThirdComment | kThirdArrayParameter | kThirdMisleadingIndentation | kThirdUnused}, {"most", kThirdUninitializedLocal | kThirdComment | kThirdArrayParameter | kThirdMisleadingIndentation | kThirdUnused}, {"everything", kThirdInvalidToken | kThirdBackslashSpace | kThirdDuplicateSpecifier | kThirdMutableReference | kThirdIgnoredQualifiers | kThirdCommaSubscript | kThirdDllRedeclared | kThirdClassConversion | kThirdPointerCompare | kThirdUndefinedCompare | kThirdOrderedFunctions | kThirdInvalidNoreturn | kThirdReturnCLinkage | kThirdUnknownEscape | kThirdMultiCharacter | kThirdZeroNull | kThirdGlobalConstructors | kThirdExitTimeDestructors | kThirdCastQual | kThirdExtraSemi | kThirdExtraSemiOutside | kThirdExtraSemiStatement | kThirdStringConversion | kThirdUninitializedLocal | kThirdUnused | kThirdMisleadingIndentation | kThirdComment | kThirdOldStyleCast | kThirdConversions | kThirdVlaExtension | kThirdLibraryRedeclaration | kThirdStringPlusChar | kThirdMissingPrototypes | kThirdShadowField | kThirdArrayCompare | kThirdArrayParameter},
        {"float-conversion", kThirdFloatToInt}, {"implicit-float-conversion", kThirdFloatPrecision | kThirdIntToFloat}, {"implicit-int-float-conversion", kThirdIntToFloat}, {"conversion", kThirdConversions | kThirdStringConversion}, {"sign-conversion", kThirdSignConversion}, {"old-style-cast", kThirdOldStyleCast}, {"suggest-override", kThirdSuggestOverride}, {"suggest-destructor-override", kThirdSuggestDtorOverride}, {"inconsistent-missing-destructor-override", kThirdInconsistentDtorOverride},
        {"duplicate-decl-specifier", kThirdDuplicateSpecifier}, {"microsoft-mutable-reference", kThirdMutableReference}, {"ignored-qualifiers", kThirdIgnoredQualifiers}, {"extra", kThirdIgnoredQualifiers}, {"float-equal", kThirdFloatEqual}, {"switch-enum", kThirdSwitchEnum}, {"switch-default", kThirdSwitchDefault}, {"covered-switch-default", kThirdCoveredSwitchDefault}, {"non-virtual-dtor", kThirdNonVirtualDtor}, {"implicit-int-conversion", kThirdIntPrecision | kThirdShorten}, {"shorten-64-to-32", kThirdShorten},
        {"incompatible-library-redeclaration", kThirdLibraryRedeclaration},
        {"string-plus-char", kThirdStringPlusChar}, {"array-compare", kThirdArrayCompare}, {"array-parameter", kThirdArrayParameter},
        {"missing-prototypes", kThirdMissingPrototypes}, {"shadow-field", kThirdShadowField}, {"shadow-all", kThirdShadowField},
        {"invalid-specialization", kThirdInvalidSpecialization}, {"invalid-token-paste", kThirdInvalidPaste}, {"vla-cxx-extension", kThirdVlaExtension}, {"vla-extension", kThirdVlaExtension}, {"vla", kThirdVlaExtension},
    };
    if (flag.len < 3 || flag.data[0] != '-' || flag.data[1] != 'W') return third;
    // (An error by default: clang says nothing of it, or a warning alone, under either of these.)
    if (str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-non-pod-varargs")) || str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-error=non-pod-varargs"))) return third | kThirdNonPodVarargsOff;
    if (str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-static-float-init")) || str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-error=static-float-init"))) return third | kThirdStaticFloatInitOff;
    if (str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-implicit-int")) || str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-error=implicit-int"))) return third | kThirdImplicitIntOff;
    if (str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-register")) || str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-error=register")) ||
        str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-dynamic-exception-spec")) || str_eq(Str{flag.data + 2, flag.len - 2}, str_lit("no-error=dynamic-exception-spec"))) return third | kThirdOldCxxOff;
    Str name = {flag.data + 2, flag.len - 2};
    const bool off = name.len > 3 && name.data[0] == 'n' && name.data[1] == 'o' && name.data[2] == '-';
    if (off) name = Str{name.data + 3, name.len - 3};
    for (const Named& n : kNamed) {
        if (!str_eq(name, str_from_cstr(n.name))) continue;
        third = off ? (third & ~n.bits) : (third | n.bits);
        if (n.bits == kThirdInvalidSpecialization) third = off ? (third | kThirdInvalidSpecializationOff) : (third & ~kThirdInvalidSpecializationOff);
        if (n.bits == kThirdInvalidPaste) third = off ? (third | kThirdInvalidPasteOff) : (third & ~kThirdInvalidPasteOff);
        return third;
    }
    return third;
}

// The name of the warning MSVC's number stands for in "/wd<number>" and "#pragma warning(disable : <number>)"; empty for a
// number clang gives no meaning.
inline Str sema_msvc_warning(Str number) {
    if (str_eq(number, str_lit("4005"))) return str_lit("macro-redefined");
    if (str_eq(number, str_lit("4018"))) return str_lit("sign-compare");
    if (str_eq(number, str_lit("4100"))) return str_lit("unused-parameter");
    if (str_eq(number, str_lit("4996"))) return str_lit("deprecated-declarations");
    return Str{};
}

// The preprocessor's warnings among `set` (PpOptions::warnings).
inline u32 sema_pp_warnings(const WarningSet& set) {
    const u64 warnings = set.words[0];
    const u64 more = set.words[1];
    return ((more & kMoreWarningDirective) ? kPpWarnDirective : 0u) | ((more & kMorePragmaMessage) ? kPpWarnPragmaMessage : 0u) | ((set.words[2] & kThirdComment) ? kPpWarnComment : 0u) | ((set.words[2] & kThirdInvalidToken) ? kPpWarnInvalidToken : 0u) | ((set.words[2] & kThirdBackslashSpace) ? kPpWarnBackslashSpace : 0u) | ((set.words[2] & kThirdIgnoredPragmas) ? kPpWarnIgnoredPragma : 0u) | ((set.words[2] & kThirdInvalidPasteOff) ? kPpNoPasteError : 0u) | ((warnings & kWarnUndef) ? kPpWarnUndef : 0u) | ((warnings & kWarnMacroRedefined) ? kPpWarnMacroRedefined : 0u) | ((warnings & kWarnExtraTokens) ? kPpWarnExtraTokens : 0u);
}

// The same of the second word: returns `more` with the flag applied.
inline u64 sema_apply_more_warning_flag(u64 more, Str flag) {
    struct Named {
        const char* name;
        u64 bits;
    };
    static const Named kNamed[] = {
        {"parentheses", kMoreLogicalOpParentheses | kMoreParenthesesEquality | kMoreOverloadedShiftParentheses}, {"logical-op-parentheses", kMoreLogicalOpParentheses}, {"parentheses-equality", kMoreParenthesesEquality},
        {"overloaded-shift-op-parentheses", kMoreOverloadedShiftParentheses}, {"reorder", kMoreReorderInitList}, {"reorder-init-list", kMoreReorderInitList}, {"pointer-bool-conversion", kMorePointerBool}, {"undefined-bool-conversion", kMoreUndefinedBool},
        {"bool-conversion", kMorePointerBool | kMoreUndefinedBool}, {"bool-conversions", kMorePointerBool | kMoreUndefinedBool}, {"address", kMorePointerBool}, {"conversion", kMorePointerBool | kMoreUndefinedBool | kMoreConstantConversion | kMoreLiteralConversion | kMoreConstantToFloat | kMoreEnumEnumConversion | kMoreEnumCompareConditional | kMoreEnumFloatConversion}, {"non-gcc", kMorePointerBool | kMoreUndefinedBool | kMoreConstantConversion | kMoreLiteralConversion | kMoreConstantToFloat}, {"for-loop-analysis", kMoreForLoopAnalysis}, {"loop-analysis", kMoreForLoopAnalysis},
        {"all", kMoreAll}, {"most", kMoreMost}, {"extra", kMoreExtra}, {"everything", kMoreExtra}, {"constant-conversion", kMoreConstantConversion}, {"literal-conversion", kMoreLiteralConversion},
        {"constant-logical-operand", kMoreConstantLogicalOperand}, {"missing-field-initializers", kMoreMissingFieldInitializers | kMoreMissingDesignated}, {"missing-designated-field-initializers", kMoreMissingDesignated}, {"missing-braces", kMoreMissingBraces}, {"exceptions", kMoreExceptions},
        {"int-to-pointer-cast", kMoreIntToPointerCast}, {"pointer-to-int-cast", kMorePointerToIntCast}, {"unknown-attributes", kMoreUnknownAttributes}, {"attributes", kMoreUnknownAttributes},
        {"call-to-pure-virtual-from-ctor-dtor", kMorePureCall}, {"null-dereference", kMoreNullDereference}, {"unsequenced", kMoreUnsequenced}, {"sequence-point", kMoreUnsequenced},
        {"unqualified-std-cast-call", kMoreUnqualifiedStdCast}, {"switch", kMoreSwitch}, {"inconsistent-missing-override", kMoreMissingOverride}, {"fortify-source", kMoreFortifySource}, {"deprecated-enum-compare", kMoreEnumCompare}, {"deprecated-anon-enum-enum-conversion", kMoreAnonEnumConversion}, {"deprecated-enum-enum-conversion", kMoreEnumEnumConversion}, {"deprecated-enum-compare-conditional", kMoreEnumCompareConditional}, {"deprecated-enum-float-conversion", kMoreEnumFloatConversion}, {"tautological-constant-out-of-range-compare", kMoreOutOfRangeCompare}, {"nonnull", kMoreNonnull}, {"enum-compare", kMoreEnumCompare}, {"enum-enum-conversion", kMoreEnumEnumConversion}, {"enum-float-conversion", kMoreEnumFloatConversion}, {"anon-enum-enum-conversion", kMoreAnonEnumConversion},
        {"enum-compare-conditional", kMoreEnumCompareConditional}, {"enum-conversion", kMoreEnumEnumConversion | kMoreEnumCompareConditional | kMoreEnumFloatConversion},
        {"deprecated", kMoreEnumCompare | kMoreAnonEnumConversion | kMoreEnumEnumConversion | kMoreEnumCompareConditional | kMoreEnumFloatConversion},
        {"tautological-compare", kMoreOutOfRangeCompare}, {"tautological-constant-compare", kMoreOutOfRangeCompare}, {"format", kMoreNonnull}, {"format-pedantic", kMoreFormatPedantic}, {"integer-overflow", kMoreIntegerOverflow},
        {"pointer-integer-compare", kMorePointerInteger}, {"unused-function", kMoreUnusedFunction}, {"xor-used-as-pow", kMoreXorAsPower}, {"shift-count-negative", kMoreShiftCountNegative}, {"memset-transposed-args", kMoreTransposedMemset}, {"suspicious-memaccess", kMoreTransposedMemset}, {"absolute-value", kMoreAbsoluteValue}, {"vexing-parse", kMoreVexingParse}, {"mismatched-tags", kMoreMismatchedTags}, {"defaulted-function-deleted", kMoreDefaultedDeleted},
        {"extra-qualification", kMoreNamespaceQualification}, {"microsoft-extra-qualification", kMoreExtraQualification}, {"missing-declarations", kMoreMissingDeclarations}, {"deprecated-volatile", kMoreDeprecatedVolatile}, {"deprecated", kMoreDeprecatedVolatile | kMoreWritableStrings},
        {"bitwise-instead-of-logical", kMoreBitwiseForLogical}, {"bool-operation", kMoreBitwiseForLogical}, {"microsoft-unqualified-friend", kMoreUnqualifiedFriend}, {"microsoft", kMoreUnqualifiedFriend | kMoreExtraQualification}, {"dllexport-explicit-instantiation-decl", kMoreExportedDeclaration},
        {"implicit-const-int-float-conversion", kMoreConstantToFloat}, {"implicit-int-float-conversion", kMoreConstantToFloat}, {"implicit-float-conversion", kMoreConstantToFloat},
        {"inline-namespace-reopened-noninline", kMoreInlineReopened}, {"extern-initializer", kMoreExternInitializer}, {"main", kMoreMain}, {"main-return-type", kMoreMainReturnType}, {"unevaluated-expression", kMoreUnevaluated}, {"unused", kMoreUnevaluated | kMoreUnusedFunction}, {"unused-value", kMoreUnevaluated},
        {"user-defined-literals", kMoreUserLiteral}, {"reserved-identifier", kMoreUserLiteral}, {"explicit-specialization-storage-class", kMoreSpecializationStorage},
        {"writable-strings", kMoreWritableStrings}, {"write-strings", kMoreWritableStrings}, {"deprecated-writable-strings", kMoreWritableStrings}, {"c++11-compat-deprecated-writable-strings", kMoreWritableStrings},
        {"#warnings", kMoreWarningDirective}, {"cpp", kMoreWarningDirective}, {"#pragma-messages", kMorePragmaMessage},
    };
    if (flag.len < 3 || flag.data[0] != '-' || flag.data[1] != 'W') return more;
    Str name = {flag.data + 2, flag.len - 2};
    const bool off = name.len > 3 && name.data[0] == 'n' && name.data[1] == 'o' && name.data[2] == '-';
    if (off) name = Str{name.data + 3, name.len - 3};
    // (The errors that are on without a flag: "no-" or "no-error=" turns one off.)
    Str error = name;
    if (off && error.len > 6 && str_eq(Str{error.data, 6}, str_lit("error="))) error = Str{error.data + 6, error.len - 6};
    if (str_eq(error, str_lit("implicit-function-declaration")) || str_eq(error, str_lit("implicit"))) return off ? (more | kMoreImplicitFunctionOff) : (more & ~u64{kMoreImplicitFunctionOff});
    if (str_eq(error, str_lit("incompatible-function-pointer-types")) || str_eq(error, str_lit("incompatible-pointer-types"))) return off ? (more | kMoreFunctionPointerOff) : (more & ~u64{kMoreFunctionPointerOff});
    if (str_eq(error, str_lit("int-conversion"))) return off ? (more | kMoreIntConversionOff) : (more & ~u64{kMoreIntConversionOff});
    if (str_eq(error, str_lit("return-mismatch")) || str_eq(error, str_lit("return-type"))) return off ? (more | kMoreReturnMismatchOff) : (more & ~u64{kMoreReturnMismatchOff});
    if (off && str_eq(name, str_lit("everything"))) return kMoreErrorsOff;
    if (off && str_eq(name, str_lit("most"))) return (more | kMoreImplicitFunctionOff | kMoreReturnMismatchOff) & ~u64{kMoreMost};
    // (Turned on, these two bring what clang has on anyway too; off, only what is in clang's group.)
    if (off && str_eq(name, str_lit("all"))) return (more | kMoreImplicitFunctionOff | kMoreReturnMismatchOff) & ~u64{kMoreMost | kMoreSwitch | kMoreLogicalOpParentheses | kMoreParenthesesEquality | kMoreOverloadedShiftParentheses};
    if (off && str_eq(name, str_lit("extra"))) return more & ~u64{kMoreMissingFieldInitializers | kMoreMissingDesignated};
    for (const Named& n : kNamed) {
        if (str_eq(name, str_from_cstr(n.name))) return off ? (more & ~n.bits) : (more | n.bits);
    }
    return more;
}

// `flag` is one command-line argument ("-Wunused-variable", "-Wno-unused"); returns `warnings` with it applied.
inline u64 sema_apply_warning_flag(u64 warnings, Str flag) {
    struct Named {
        const char* name;
        u64 bits;
    };
    static const Named kNamed[] = {
        {"unused-variable", kWarnUnusedVariable}, {"unused", kWarnUnusedVariable | kWarnUnusedValue | kWarnUnusedLabel | kWarnUnusedResult | kWarnUnusedButSetVariable | kWarnUnusedComparison}, {"unused-comparison", kWarnUnusedComparison}, {"unused-but-set-variable", kWarnUnusedButSetVariable}, {"unused-but-set-parameter", kWarnUnusedButSetParameter}, {"unused-result", kWarnUnusedResult}, {"unused-label", kWarnUnusedLabel}, {"unused-parameter", kWarnUnusedParameter}, {"unused-value", kWarnUnusedValue | kWarnUnusedResult | kWarnUnusedComparison}, {"return-type", kWarnReturnType}, {"format", kWarnFormat | kWarnFormatSecurity}, {"format-security", kWarnFormatSecurity}, {"format-pedantic", kWarnFormat}, {"format-insufficient-args", kWarnFormat},
        {"format-extra-args", kWarnFormat}, {"sign-compare", kWarnSignCompare}, {"tautological-compare", kWarnTautologicalCompare}, {"self-compare", kWarnTautologicalCompare}, {"all", kWarnGroupAll}, {"most", kWarnGroupMost}, {"extra", kWarnAll | kWarnUnusedLabel | kWarnUnusedParameter | kWarnUnusedButSetParameter | kWarnSignCompare}, {"everything", kWarnEverything},
        {"implicit-fallthrough", kWarnImplicitFallthrough}, {"shadow", kWarnShadow}, {"undef", kWarnUndef}, {"parentheses", kWarnParentheses | kWarnLogicalNotParentheses | kWarnBitwiseParentheses | kWarnShiftParentheses}, {"dangling-else", kWarnParentheses},
        {"logical-not-parentheses", kWarnLogicalNotParentheses}, {"bitwise-op-parentheses", kWarnBitwiseParentheses}, {"shift-op-parentheses", kWarnShiftParentheses},
        {"unreachable-code", kWarnUnreachableCode}, {"unreachable-code-aggressive", kWarnUnreachableCode | kWarnUnreachableJump}, {"unreachable-code-break", kWarnUnreachableJump}, {"unreachable-code-return", kWarnUnreachableJump},
        {"sizeof-pointer-div", kWarnSizeofDiv}, {"sizeof-array-div", kWarnSizeofDiv}, {"sizeof-array-argument", kWarnSizeofArrayArgument}, {"string-compare", kWarnStringCompare}, {"switch-bool", kWarnSwitchBool},
        {"self-move", kWarnSelfMove}, {"move", kWarnSelfMove | kWarnPessimizingMove | kWarnRedundantMove}, {"pessimizing-move", kWarnPessimizingMove}, {"redundant-move", kWarnRedundantMove}, {"char-subscripts", kWarnCharSubscripts}, {"bool-operation", kWarnBoolOperation}, {"delete-incomplete", kWarnDeleteIncomplete}, {"self-assign-field", kWarnSelfAssignField}, {"reorder", kWarnReorder}, {"reorder-ctor", kWarnReorder}, {"macro-redefined", kWarnMacroRedefined}, {"extra-tokens", kWarnExtraTokens},
        {"return-stack-address", kWarnReturnStackAddress}, {"sizeof-pointer-memaccess", kWarnSizeofPointerMemaccess}, {"dynamic-class-memaccess", kWarnDynamicClassMemaccess}, {"mismatched-new-delete", kWarnMismatchedNewDelete}, {"division-by-zero", kWarnDivisionByZero}, {"shift-count-overflow", kWarnShiftCountOverflow}, {"string-plus-int", kWarnStringPlusInt}, {"empty-body", kWarnEmptyBody}, {"infinite-recursion", kWarnInfiniteRecursion}, {"self-assign", kWarnSelfAssign | kWarnSelfAssignField}, {"self-assign-overloaded", kWarnSelfAssign}, {"range-loop-construct", kWarnRangeLoopConstruct}, {"overloaded-virtual", kWarnOverloadedVirtual},
        {"conversion", kWarnBitfieldConstant | kWarnSingleBitfieldConstant | kWarnBitfieldEnum}, {"constant-conversion", kWarnBitfieldConstant | kWarnSingleBitfieldConstant}, {"bitfield-constant-conversion", kWarnBitfieldConstant | kWarnSingleBitfieldConstant}, {"single-bit-bitfield-constant-conversion", kWarnSingleBitfieldConstant}, {"bitfield-enum-conversion", kWarnBitfieldEnum},
        {"array-bounds", kWarnArrayBounds}, {"uninitialized", kWarnUninitialized}, {"dangling", kWarnDangling | kWarnReturnStackAddress}, {"dangling-field", kWarnDangling}, {"dangling-assignment", kWarnDangling}, {"dangling-gsl", kWarnDangling}, {"dangling-assignment-gsl", kWarnDangling},
        {"delete-non-virtual-dtor", kWarnDeleteNonVirtualDtor | kWarnDeleteAbstractNonVirtualDtor},
        {"delete-non-abstract-non-virtual-dtor", kWarnDeleteNonVirtualDtor}, {"delete-abstract-non-virtual-dtor", kWarnDeleteAbstractNonVirtualDtor}, {"ignored-attributes", kWarnIgnoredAttributes}, {"inaccessible-base", kWarnInaccessibleBase},
        {"deprecated", kWarnDeprecated}, {"deprecated-declarations", kWarnDeprecatedDeclarations}, {"deprecated-copy", kWarnDeprecatedCopyDeclared | kWarnDeprecatedCopyProvided},
        {"deprecated-copy-with-user-provided-copy", kWarnDeprecatedCopyProvided},
        {"deprecated-copy-with-dtor", kWarnDeprecatedDtorDeclared | kWarnDeprecatedDtorProvided}, {"deprecated-copy-dtor", kWarnDeprecatedDtorDeclared | kWarnDeprecatedDtorProvided},
        {"deprecated-copy-with-user-provided-dtor", kWarnDeprecatedDtorProvided},
        {"format-invalid-specifier", kWarnFormat}, {"format=2", kWarnFormatSecurity}, {"address", kWarnStringCompare}, {"attributes", kWarnIgnoredAttributes}, {"c++2c-compat", kWarnDeleteIncomplete}, {"c++26-compat", kWarnDeleteIncomplete},
        {"div-by-zero", kWarnDivisionByZero}, {"endif-labels", kWarnExtraTokens}, {"loop-analysis", kWarnRangeLoopConstruct}, {"range-loop-analysis", kWarnRangeLoopConstruct}, {"pedantic-macros", kWarnMacroRedefined},
        {"return-local-addr", kWarnReturnStackAddress}, {"shadow-all", kWarnShadow}, {"suspicious-memaccess", kWarnDynamicClassMemaccess | kWarnSizeofPointerMemaccess},
        {"non-gcc", kWarnBitfieldConstant | kWarnSingleBitfieldConstant | kWarnBitfieldEnum | kWarnSignCompare},
    };
    if (flag.len < 3 || flag.data[0] != '-' || flag.data[1] != 'W') return warnings;
    Str name = {flag.data + 2, flag.len - 2};
    bool off = name.len > 3 && name.data[0] == 'n' && name.data[1] == 'o' && name.data[2] == '-';
    if (off) name = Str{name.data + 3, name.len - 3};
    if (str_eq(name, str_from_cstr("c++11-narrowing")) || str_eq(name, str_from_cstr("narrowing"))) return off ? (warnings | kWarnNarrowingOff) : (warnings & ~kWarnNarrowingOff);
    if (off && str_eq(name, str_lit("extra"))) return warnings & ~u64{kWarnUnusedParameter | kWarnUnusedButSetParameter | kWarnSignCompare};
    for (const Named& n : kNamed) {
        if (str_eq(name, str_from_cstr(n.name))) return off ? (warnings & ~n.bits) : (warnings | n.bits);
    }
    return warnings;
}

// Applies one command-line argument to `set`.
inline void sema_apply_warning_flag(WarningSet* set, Str flag) {
    set->words[0] = sema_apply_warning_flag(set->words[0], flag);
    set->words[1] = sema_apply_more_warning_flag(set->words[1], flag);
    set->words[2] = sema_apply_third_warning_flag(set->words[2], flag);
}

// What clang has on with no flag.
inline WarningSet sema_default_warnings() {
    return WarningSet{{kWarnClangDefault, kMoreClangDefault, kThirdClangDefault}};
}

// Which warnings are errors: "-Werror" (or /WX) and "-Werror=<name>", with "-Wno-error=<name>" for those it leaves out.
struct WarningsAsErrors {
    WarningSet errors;  // made errors by name
    WarningSet kept;    // and those that stay warnings by name
    bool all;
};
UC_ASSERT_PLAIN_DATA(WarningsAsErrors);

// Applies one argument to `as`. Returns the flag that "-Werror=<name>" also is, "-W<name>", which turns the warning on; else `flag`.
// The text is written to `buffer`.
inline Str sema_apply_error_flag(WarningsAsErrors* as, Str flag, char (&buffer)[80]) {
    if (str_eq(flag, str_lit("-Werror"))) as->all = true;
    if (str_eq(flag, str_lit("-Wno-error"))) as->all = false;
    constexpr Str kOn = str_lit("-Werror=");
    constexpr Str kOff = str_lit("-Wno-error=");
    const bool on = flag.len > kOn.len && str_eq(Str{flag.data, kOn.len}, kOn);
    const bool off = flag.len > kOff.len && str_eq(Str{flag.data, kOff.len}, kOff);
    if (!on && !off) return flag;
    const Str name = on ? Str{flag.data + kOn.len, flag.len - kOn.len} : Str{flag.data + kOff.len, flag.len - kOff.len};
    if (name.len + 2 > sizeof(buffer)) return flag;
    buffer[0] = '-';
    buffer[1] = 'W';
    memcpy(buffer + 2, name.data, name.len);
    const Str plain = {buffer, name.len + 2};
    WarningSet named = {};
    sema_apply_warning_flag(&named, plain);
    warnings_turn_on(on ? &as->errors : &as->kept, named);
    warnings_turn_off(on ? &as->kept : &as->errors, named);
    return on ? plain : flag;
}

// Whether the warning with the bit `of` is an error.
inline bool sema_warning_is_error(const WarningsAsErrors& as, const WarningSet& of) {
    if (warnings_any(as.errors, of)) return true;
    return as.all && !warnings_any(as.kept, of) && !(of.words[1] & kMorePragmaMessage);
}

}  // namespace uc

#endif
