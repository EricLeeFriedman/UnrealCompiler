// The warnings sema can report, each off until a -W flag turns it on, as for clang-cl: -W<name>,
// -Wno-<name> and the groups -Wall, -Wextra, -Weverything and -Wunused. clang-cl's /W levels are the
// driver's to read (server/cc_args.cpp).
// Here, apart from sema.h, so the driver can read the flags without linking sema.
#ifndef UC_SEMA_WARNINGS_H
#define UC_SEMA_WARNINGS_H

#include "pp/pp.h"
#include "base/core.h"

namespace uc {

enum : u32 {
    kWarnUnusedVariable = 1u << 0,
    // The implicit copy constructor of a class that declares a copy assignment operator or a destructor
    // (not in -Wall here): of one that is user-declared but not user-provided (= default, = delete), and of one user-provided.
    kWarnDeprecatedCopyDeclared = 1u << 2,
    kWarnDeprecatedCopyProvided = 1u << 3,
    kWarnDeprecatedDtorDeclared = 1u << 4,
    kWarnDeprecatedDtorProvided = 1u << 5,
    kWarnDeprecatedDeclarations = 1u << 13,  // -Wdeprecated-declarations: a use of what is marked deprecated
    kWarnDeprecated = kWarnDeprecatedDeclarations | kWarnDeprecatedCopyDeclared | kWarnDeprecatedCopyProvided | kWarnDeprecatedDtorDeclared | kWarnDeprecatedDtorProvided,
    kWarnImplicitFallthrough = 1u << 1,
    kWarnIgnoredAttributes = 1u << 7,  // -Wignored-attributes: an attribute put where it does nothing
    kWarnReturnType = 1u << 9,  // -Wreturn-type: "return;" in a function that returns a value (an error in clang unless this is turned off)
    kWarnUnusedLabel = 1u << 11,      // -Wunused-label
    kWarnUnusedParameter = 1u << 12,  // -Wunused-parameter: -Wextra and -Weverything turn it on
    kWarnNarrowingOff = 1u << 10,  // -Wno-c++11-narrowing (the only one of these that is on without a flag): a list's narrowing is not an error
    kWarnUnusedValue = 1u << 8,  // -Wunused-value: an expression statement whose value is not used
    kWarnFormat = 1u << 6,  // -Wformat: printf-like calls
    kWarnTautologicalCompare = 1u << 15,  // -Wtautological-compare (on in clang, so in -Wall and the harness): a comparison of an object with itself
    kWarnSignCompare = 1u << 14,  // -Wsign-compare: comparing a signed integer that may be negative with an unsigned one (-Wextra; -Wall in C++)
    kWarnInaccessibleBase = 1u << 16,  // -Winaccessible-base (on in clang, so in -Wall and the harness): a direct base that is also a base of another base
    kWarnUnusedResult = 1u << 17,  // -Wunused-result (on in clang): a discarded result marked nodiscard or warn_unused_result
    kWarnUnusedButSetVariable = 1u << 18,   // -Wunused-but-set-variable: a local that is given values and never read
    kWarnUnusedButSetParameter = 1u << 19,  // -Wunused-but-set-parameter: the same of a parameter (-Wextra)
    kWarnUnusedComparison = 1u << 20,  // -Wunused-comparison (on in clang): "x == 1;", a comparison whose result is thrown away
    kWarnDeleteNonVirtualDtor = 1u << 22,          // -Wdelete-non-abstract-non-virtual-dtor (-Wall): "delete" of a polymorphic class
    kWarnDeleteAbstractNonVirtualDtor = 1u << 23,  // -Wdelete-abstract-non-virtual-dtor (on in clang)
    kWarnUndef = 1u << 24,  // -Wundef: a name that is no macro in "#if", which is then 0 (the preprocessor's)
    kWarnMacroRedefined = 1u << 26,  // -Wmacro-redefined (on in clang)
    kWarnExtraTokens = 1u << 27,     // -Wextra-tokens (on in clang)
    kWarnReorder = 1u << 25,  // -Wreorder-ctor (-Wall): member initializers not in the order of the members
    kWarnParentheses = 1u << 28,  // -Wparentheses (on in clang): "if (a = b)" and a dangling else, of what it holds
    kWarnShadow = 1u << 21,  // -Wshadow: a local or parameter that hides another variable or a member
    // What clang has on with no flag, of these.
    kWarnClangDefault = kWarnParentheses | kWarnMacroRedefined | kWarnExtraTokens | kWarnDeprecatedDeclarations | kWarnDeleteAbstractNonVirtualDtor | kWarnInaccessibleBase | kWarnReturnType | kWarnUnusedResult | kWarnUnusedComparison | kWarnTautologicalCompare | kWarnFormat | kWarnUnusedValue | kWarnIgnoredAttributes,
    kWarnAll = kWarnParentheses | kWarnReorder | kWarnDeleteNonVirtualDtor | kWarnDeleteAbstractNonVirtualDtor | kWarnUnusedComparison | kWarnUnusedButSetVariable | kWarnUnusedResult | kWarnUnusedVariable | kWarnFormat | kWarnTautologicalCompare | kWarnInaccessibleBase,  // (-Wall, -Wextra)
    kWarnEverything = kWarnParentheses | kWarnReorder | kWarnUndef | kWarnMacroRedefined | kWarnExtraTokens | kWarnDeleteNonVirtualDtor | kWarnDeleteAbstractNonVirtualDtor | kWarnShadow | kWarnUnusedComparison | kWarnUnusedButSetVariable | kWarnUnusedButSetParameter | kWarnUnusedResult | kWarnUnusedVariable | kWarnImplicitFallthrough | kWarnDeprecated | kWarnFormat | kWarnIgnoredAttributes | kWarnUnusedValue | kWarnReturnType | kWarnUnusedLabel | kWarnUnusedParameter | kWarnSignCompare | kWarnTautologicalCompare | kWarnInaccessibleBase,
};

// The preprocessor's warnings among `warnings` (PpOptions::warnings).
inline u32 sema_pp_warnings(u32 warnings) {
    return ((warnings & kWarnUndef) ? kPpWarnUndef : 0u) | ((warnings & kWarnMacroRedefined) ? kPpWarnMacroRedefined : 0u) | ((warnings & kWarnExtraTokens) ? kPpWarnExtraTokens : 0u);
}

// `flag` is one command-line argument ("-Wunused-variable", "-Wno-unused"); returns `warnings` with it applied.
inline u32 sema_apply_warning_flag(u32 warnings, Str flag) {
    struct Named {
        const char* name;
        u32 bits;
    };
    static const Named kNamed[] = {
        {"unused-variable", kWarnUnusedVariable}, {"unused", kWarnUnusedVariable | kWarnUnusedValue | kWarnUnusedLabel | kWarnUnusedResult | kWarnUnusedButSetVariable | kWarnUnusedComparison}, {"unused-comparison", kWarnUnusedComparison}, {"unused-but-set-variable", kWarnUnusedButSetVariable}, {"unused-but-set-parameter", kWarnUnusedButSetParameter}, {"unused-result", kWarnUnusedResult}, {"unused-label", kWarnUnusedLabel}, {"unused-parameter", kWarnUnusedParameter}, {"unused-value", kWarnUnusedValue | kWarnUnusedResult | kWarnUnusedComparison}, {"return-type", kWarnReturnType}, {"format", kWarnFormat}, {"format-insufficient-args", kWarnFormat},
        {"format-extra-args", kWarnFormat}, {"sign-compare", kWarnSignCompare}, {"tautological-compare", kWarnTautologicalCompare}, {"self-compare", kWarnTautologicalCompare}, {"all", kWarnAll | kWarnUnusedLabel}, {"extra", kWarnAll | kWarnUnusedLabel | kWarnUnusedParameter | kWarnUnusedButSetParameter | kWarnSignCompare}, {"everything", kWarnEverything},
        {"implicit-fallthrough", kWarnImplicitFallthrough}, {"shadow", kWarnShadow}, {"undef", kWarnUndef}, {"parentheses", kWarnParentheses}, {"dangling-else", kWarnParentheses}, {"reorder", kWarnReorder}, {"reorder-ctor", kWarnReorder}, {"macro-redefined", kWarnMacroRedefined}, {"extra-tokens", kWarnExtraTokens},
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
