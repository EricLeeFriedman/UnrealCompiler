// The warnings sema can report, each off until a -W flag turns it on, as for clang-cl: -W<name>,
// -Wno-<name> and the groups -Wall, -Wextra, -Weverything and -Wunused. clang-cl's /W levels are the
// driver's to read (server/cc_args.cpp).
// Here, apart from sema.h, so the driver can read the flags without linking sema.
#ifndef UC_SEMA_WARNINGS_H
#define UC_SEMA_WARNINGS_H

#include "pp/pp.h"
#include "base/core.h"

namespace uc {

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
    kMoreUnknownAttributes = u64{1} << 15,       // "[[foo::bar]]"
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
    kMoreExtraQualification = u64{1} << 26,      // "void C::f();" in C itself, "void N::g();" in N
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
    kMoreImplicitFunctionOff = u64{1} << 41,     // -Wno-implicit-function-declaration: C's call of an undeclared function is not an error
    kMoreFunctionPointerOff = u64{1} << 42,      // -Wno-incompatible-function-pointer-types: nor is C's function pointer of another type
    kMoreUnqualifiedStdCast = u64{1} << 43,      // "move(x)" or "forward<T>(x)" of std's
    kMoreSwitch = u64{1} << 44,                  // a switch on an enumeration that leaves values out
    kMoreMissingOverride = u64{1} << 45,         // an override not marked so, in a class that marks another

    kMoreClangDefault = kMoreParenthesesEquality | kMoreOverloadedShiftParentheses | kMoreReorderInitList | kMorePointerBool | kMoreUndefinedBool | kMoreConstantConversion | kMoreLiteralConversion |
                        kMoreConstantLogicalOperand | kMoreExceptions | kMoreIntToPointerCast | kMorePointerToIntCast | kMoreUnknownAttributes | kMorePureCall | kMoreNullDereference |
                        kMoreUnsequenced | kMoreXorAsPower | kMoreShiftCountNegative | kMoreTransposedMemset | kMoreAbsoluteValue | kMoreVexingParse | kMoreDefaultedDeleted | kMoreExtraQualification | kMoreMissingDeclarations | kMoreDeprecatedVolatile | kMoreBitwiseForLogical | kMoreUnqualifiedFriend | kMoreExportedDeclaration | kMoreConstantToFloat | kMoreInlineReopened | kMoreExternInitializer | kMoreMain | kMoreUnevaluated | kMoreUserLiteral | kMoreSpecializationStorage | kMoreWritableStrings | kMoreMainReturnType | kMoreUnqualifiedStdCast | kMoreSwitch | kMoreMissingOverride,
    kMoreAll = kMoreClangDefault | kMoreMismatchedTags | kMoreLogicalOpParentheses | kMoreForLoopAnalysis | kMoreMissingBraces,  // (-Wall)
    kMoreExtra = kMoreAll | kMoreMissingFieldInitializers,
};

// The preprocessor's warnings among `warnings` (PpOptions::warnings).
inline u32 sema_pp_warnings(u64 warnings) {
    return ((warnings & kWarnUndef) ? kPpWarnUndef : 0u) | ((warnings & kWarnMacroRedefined) ? kPpWarnMacroRedefined : 0u) | ((warnings & kWarnExtraTokens) ? kPpWarnExtraTokens : 0u);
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
        {"bool-conversion", kMorePointerBool | kMoreUndefinedBool}, {"conversion", kMorePointerBool | kMoreUndefinedBool | kMoreConstantConversion | kMoreLiteralConversion}, {"for-loop-analysis", kMoreForLoopAnalysis}, {"loop-analysis", kMoreForLoopAnalysis},
        {"all", kMoreAll}, {"extra", kMoreExtra}, {"everything", kMoreExtra}, {"constant-conversion", kMoreConstantConversion}, {"literal-conversion", kMoreLiteralConversion},
        {"constant-logical-operand", kMoreConstantLogicalOperand}, {"missing-field-initializers", kMoreMissingFieldInitializers}, {"missing-braces", kMoreMissingBraces}, {"exceptions", kMoreExceptions},
        {"int-to-pointer-cast", kMoreIntToPointerCast}, {"pointer-to-int-cast", kMorePointerToIntCast}, {"unknown-attributes", kMoreUnknownAttributes}, {"attributes", kMoreUnknownAttributes},
        {"call-to-pure-virtual-from-ctor-dtor", kMorePureCall}, {"null-dereference", kMoreNullDereference}, {"unsequenced", kMoreUnsequenced}, {"sequence-point", kMoreUnsequenced},
        {"unqualified-std-cast-call", kMoreUnqualifiedStdCast}, {"switch", kMoreSwitch}, {"inconsistent-missing-override", kMoreMissingOverride}, {"xor-used-as-pow", kMoreXorAsPower}, {"shift-count-negative", kMoreShiftCountNegative}, {"memset-transposed-args", kMoreTransposedMemset}, {"absolute-value", kMoreAbsoluteValue}, {"vexing-parse", kMoreVexingParse}, {"mismatched-tags", kMoreMismatchedTags}, {"defaulted-function-deleted", kMoreDefaultedDeleted},
        {"extra-qualification", kMoreExtraQualification}, {"microsoft-extra-qualification", kMoreExtraQualification}, {"missing-declarations", kMoreMissingDeclarations}, {"deprecated-volatile", kMoreDeprecatedVolatile},
        {"bitwise-instead-of-logical", kMoreBitwiseForLogical}, {"microsoft-unqualified-friend", kMoreUnqualifiedFriend}, {"dllexport-explicit-instantiation-decl", kMoreExportedDeclaration},
        {"implicit-const-int-float-conversion", kMoreConstantToFloat},
        {"inline-namespace-reopened-noninline", kMoreInlineReopened}, {"extern-initializer", kMoreExternInitializer}, {"main", kMoreMain}, {"main-return-type", kMoreMainReturnType}, {"unevaluated-expression", kMoreUnevaluated},
        {"user-defined-literals", kMoreUserLiteral}, {"explicit-specialization-storage-class", kMoreSpecializationStorage},
        {"writable-strings", kMoreWritableStrings}, {"c++11-compat-deprecated-writable-strings", kMoreWritableStrings},
    };
    if (flag.len < 3 || flag.data[0] != '-' || flag.data[1] != 'W') return more;
    Str name = {flag.data + 2, flag.len - 2};
    const bool off = name.len > 3 && name.data[0] == 'n' && name.data[1] == 'o' && name.data[2] == '-';
    if (off) name = Str{name.data + 3, name.len - 3};
    // (The errors that are on without a flag: "no-" or "no-error=" turns one off.)
    if (off && name.len > 6 && str_eq(Str{name.data, 6}, str_from_cstr("error="))) name = Str{name.data + 6, name.len - 6};
    if (str_eq(name, str_from_cstr("implicit-function-declaration")) || str_eq(name, str_from_cstr("implicit"))) return off ? (more | kMoreImplicitFunctionOff) : (more & ~kMoreImplicitFunctionOff);
    if (str_eq(name, str_from_cstr("incompatible-function-pointer-types")) || str_eq(name, str_from_cstr("incompatible-pointer-types"))) return off ? (more | kMoreFunctionPointerOff) : (more & ~kMoreFunctionPointerOff);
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
        {"unused-variable", kWarnUnusedVariable}, {"unused", kWarnUnusedVariable | kWarnUnusedValue | kWarnUnusedLabel | kWarnUnusedResult | kWarnUnusedButSetVariable | kWarnUnusedComparison}, {"unused-comparison", kWarnUnusedComparison}, {"unused-but-set-variable", kWarnUnusedButSetVariable}, {"unused-but-set-parameter", kWarnUnusedButSetParameter}, {"unused-result", kWarnUnusedResult}, {"unused-label", kWarnUnusedLabel}, {"unused-parameter", kWarnUnusedParameter}, {"unused-value", kWarnUnusedValue | kWarnUnusedResult | kWarnUnusedComparison}, {"return-type", kWarnReturnType}, {"format", kWarnFormat | kWarnFormatSecurity}, {"format-security", kWarnFormatSecurity}, {"format-insufficient-args", kWarnFormat},
        {"format-extra-args", kWarnFormat}, {"sign-compare", kWarnSignCompare}, {"tautological-compare", kWarnTautologicalCompare}, {"self-compare", kWarnTautologicalCompare}, {"all", kWarnAll | kWarnUnusedLabel}, {"extra", kWarnAll | kWarnUnusedLabel | kWarnUnusedParameter | kWarnUnusedButSetParameter | kWarnSignCompare}, {"everything", kWarnEverything},
        {"implicit-fallthrough", kWarnImplicitFallthrough}, {"shadow", kWarnShadow}, {"undef", kWarnUndef}, {"parentheses", kWarnParentheses | kWarnLogicalNotParentheses | kWarnBitwiseParentheses | kWarnShiftParentheses}, {"dangling-else", kWarnParentheses},
        {"logical-not-parentheses", kWarnLogicalNotParentheses}, {"bitwise-op-parentheses", kWarnBitwiseParentheses}, {"shift-op-parentheses", kWarnShiftParentheses},
        {"unreachable-code", kWarnUnreachableCode}, {"unreachable-code-aggressive", kWarnUnreachableCode | kWarnUnreachableJump}, {"unreachable-code-break", kWarnUnreachableJump}, {"unreachable-code-return", kWarnUnreachableJump},
        {"sizeof-pointer-div", kWarnSizeofDiv}, {"sizeof-array-div", kWarnSizeofDiv}, {"sizeof-array-argument", kWarnSizeofArrayArgument}, {"string-compare", kWarnStringCompare}, {"switch-bool", kWarnSwitchBool},
        {"self-move", kWarnSelfMove}, {"move", kWarnSelfMove | kWarnPessimizingMove | kWarnRedundantMove}, {"pessimizing-move", kWarnPessimizingMove}, {"redundant-move", kWarnRedundantMove}, {"char-subscripts", kWarnCharSubscripts}, {"bool-operation", kWarnBoolOperation}, {"delete-incomplete", kWarnDeleteIncomplete}, {"self-assign-field", kWarnSelfAssignField}, {"reorder", kWarnReorder}, {"reorder-ctor", kWarnReorder}, {"macro-redefined", kWarnMacroRedefined}, {"extra-tokens", kWarnExtraTokens},
        {"return-stack-address", kWarnReturnStackAddress}, {"sizeof-pointer-memaccess", kWarnSizeofPointerMemaccess}, {"dynamic-class-memaccess", kWarnDynamicClassMemaccess}, {"mismatched-new-delete", kWarnMismatchedNewDelete}, {"division-by-zero", kWarnDivisionByZero}, {"shift-count-overflow", kWarnShiftCountOverflow}, {"string-plus-int", kWarnStringPlusInt}, {"empty-body", kWarnEmptyBody}, {"infinite-recursion", kWarnInfiniteRecursion}, {"self-assign", kWarnSelfAssign | kWarnSelfAssignField}, {"self-assign-overloaded", kWarnSelfAssign}, {"range-loop-construct", kWarnRangeLoopConstruct}, {"overloaded-virtual", kWarnOverloadedVirtual},
        {"conversion", kWarnBitfieldConstant | kWarnSingleBitfieldConstant | kWarnBitfieldEnum}, {"constant-conversion", kWarnBitfieldConstant | kWarnSingleBitfieldConstant}, {"bitfield-constant-conversion", kWarnBitfieldConstant | kWarnSingleBitfieldConstant}, {"single-bit-bitfield-constant-conversion", kWarnSingleBitfieldConstant}, {"bitfield-enum-conversion", kWarnBitfieldEnum},
        {"array-bounds", kWarnArrayBounds}, {"uninitialized", kWarnUninitialized}, {"dangling", kWarnDangling | kWarnReturnStackAddress}, {"dangling-field", kWarnDangling}, {"dangling-assignment", kWarnDangling}, {"dangling-gsl", kWarnDangling},
        {"delete-non-virtual-dtor", kWarnDeleteNonVirtualDtor | kWarnDeleteAbstractNonVirtualDtor},
        {"delete-non-abstract-non-virtual-dtor", kWarnDeleteNonVirtualDtor}, {"delete-abstract-non-virtual-dtor", kWarnDeleteAbstractNonVirtualDtor}, {"ignored-attributes", kWarnIgnoredAttributes}, {"inaccessible-base", kWarnInaccessibleBase},
        {"deprecated", kWarnDeprecated}, {"deprecated-declarations", kWarnDeprecatedDeclarations}, {"deprecated-copy", kWarnDeprecatedCopyDeclared | kWarnDeprecatedCopyProvided},
        {"deprecated-copy-with-user-provided-copy", kWarnDeprecatedCopyProvided},
        {"deprecated-copy-with-dtor", kWarnDeprecatedDtorDeclared | kWarnDeprecatedDtorProvided}, {"deprecated-copy-dtor", kWarnDeprecatedDtorDeclared | kWarnDeprecatedDtorProvided},
        {"deprecated-copy-with-user-provided-dtor", kWarnDeprecatedDtorProvided},
    };
    if (flag.len < 3 || flag.data[0] != '-' || flag.data[1] != 'W') return warnings;
    Str name = {flag.data + 2, flag.len - 2};
    bool off = name.len > 3 && name.data[0] == 'n' && name.data[1] == 'o' && name.data[2] == '-';
    if (off) name = Str{name.data + 3, name.len - 3};
    if (str_eq(name, str_from_cstr("c++11-narrowing")) || str_eq(name, str_from_cstr("narrowing"))) return off ? (warnings | kWarnNarrowingOff) : (warnings & ~kWarnNarrowingOff);
    for (const Named& n : kNamed) {
        if (str_eq(name, str_from_cstr(n.name))) return off ? (warnings & ~n.bits) : (warnings | n.bits);
    }
    return warnings;
}

}  // namespace uc

#endif
