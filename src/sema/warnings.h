// The warnings sema can report, each off until a -W flag turns it on, as for clang-cl: -W<name>,
// -Wno-<name> and the groups -Wall, -Wextra, -Weverything and -Wunused. /W0 to /W4 change nothing.
// Here, apart from sema.h, so the driver can read the flags without linking sema.
#ifndef UC_SEMA_WARNINGS_H
#define UC_SEMA_WARNINGS_H

#include "base/core.h"

namespace uc {

enum : u32 {
    kWarnUnusedVariable = 1u << 0,
    // The implicit copy constructor of a class that declares a copy assignment operator or a destructor
    // (not in -Wall here): of one that is user-declared but not user-provided (= default, = delete), and of one user-provided.
    kWarnDeprecatedCopyDeclared = 1u << 1,
    kWarnDeprecatedCopyProvided = 1u << 2,
    kWarnDeprecatedDtorDeclared = 1u << 3,
    kWarnDeprecatedDtorProvided = 1u << 4,
    kWarnDeprecated = kWarnDeprecatedCopyDeclared | kWarnDeprecatedCopyProvided | kWarnDeprecatedDtorDeclared | kWarnDeprecatedDtorProvided,
    kWarnAll = kWarnUnusedVariable,
};

// `flag` is one command-line argument ("-Wunused-variable", "-Wno-unused"); returns `warnings` with it applied.
inline u32 sema_apply_warning_flag(u32 warnings, Str flag) {
    struct Named {
        const char* name;
        u32 bits;
    };
    static const Named kNamed[] = {
        {"unused-variable", kWarnUnusedVariable},
        {"deprecated", kWarnDeprecated}, {"deprecated-copy", kWarnDeprecatedCopyDeclared | kWarnDeprecatedCopyProvided},
        {"deprecated-copy-with-user-provided-copy", kWarnDeprecatedCopyProvided},
        {"deprecated-copy-with-dtor", kWarnDeprecatedDtorDeclared | kWarnDeprecatedDtorProvided}, {"deprecated-copy-dtor", kWarnDeprecatedDtorDeclared | kWarnDeprecatedDtorProvided},
        {"deprecated-copy-with-user-provided-dtor", kWarnDeprecatedDtorProvided}, {"unused", kWarnUnusedVariable}, {"all", kWarnAll},
        {"extra", kWarnAll}, {"everything", kWarnAll},
    };
    if (flag.len < 3 || flag.data[0] != '-' || flag.data[1] != 'W') return warnings;
    Str name = {flag.data + 2, flag.len - 2};
    bool off = name.len > 3 && name.data[0] == 'n' && name.data[1] == 'o' && name.data[2] == '-';
    if (off) name = Str{name.data + 3, name.len - 3};
    for (const Named& n : kNamed) {
        if (str_eq(name, str_from_cstr(n.name))) return off ? (warnings & ~n.bits) : (warnings | n.bits);
    }
    return warnings;
}

}  // namespace uc

#endif
