// The warnings sema can report, each off until a -W flag turns it on, as for clang-cl: -W<name>,
// -Wno-<name> and the groups -Wall, -Wextra, -Weverything and -Wunused. /W0 to /W4 change nothing.
// Here, apart from sema.h, so the driver can read the flags without linking sema.
#ifndef UC_SEMA_WARNINGS_H
#define UC_SEMA_WARNINGS_H

#include "base/core.h"

namespace uc {

enum : u32 {
    kWarnUnusedVariable = 1u << 0,
    kWarnImplicitFallthrough = 1u << 1,
    kWarnFormat = 1u << 2,  // -Wformat: printf-like calls
    kWarnAll = kWarnUnusedVariable | kWarnFormat,  // (-Wall, -Wextra)
    kWarnEverything = kWarnUnusedVariable | kWarnImplicitFallthrough | kWarnFormat,
};

// `flag` is one command-line argument ("-Wunused-variable", "-Wno-unused"); returns `warnings` with it applied.
inline u32 sema_apply_warning_flag(u32 warnings, Str flag) {
    struct Named {
        const char* name;
        u32 bits;
    };
    static const Named kNamed[] = {
        {"unused-variable", kWarnUnusedVariable}, {"unused", kWarnUnusedVariable}, {"format", kWarnFormat}, {"format-insufficient-args", kWarnFormat},
        {"format-extra-args", kWarnFormat}, {"all", kWarnAll}, {"extra", kWarnAll}, {"everything", kWarnEverything},
        {"implicit-fallthrough", kWarnImplicitFallthrough},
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
