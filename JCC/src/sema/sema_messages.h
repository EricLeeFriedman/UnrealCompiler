// The errors and warnings of a compile as text, in the form clang-cl gives them, which Visual Studio, Rider, UBT and CMake read:
//
//   In file included from Unit.cpp:12:
//   Thing.h(3,9): warning: 'Count' is never used [-Wunused-variable]
//       3 |     int Count;
//         |         ^~~~~
//   Other.h(7,5): note: it is declared here
#ifndef UC_SEMA_MESSAGES_H
#define UC_SEMA_MESSAGES_H

#include "sema/sema.h"

namespace uc {

struct MessageOptions {
    WarningsAsErrors as_errors;
    Str cwd;              // absolute: what relative names are relative to
    bool absolute_paths;  // -fdiagnostics-absolute-paths, /FC
    bool no_source;       // -fno-caret-diagnostics, /diagnostics:classic and :column: no line of the source
    bool no_column;       // -fno-show-column, /diagnostics:classic
    bool no_flag;         // -fno-diagnostics-show-option
    bool color;           // -fcolor-diagnostics: terminal colours
};
UC_ASSERT_PLAIN_DATA(MessageOptions);

// How many warnings the preprocessor, the parser and sema_check found that are errors by -Werror or a pragma.
u32 sema_warnings_as_errors(const Sema* s, const WarningsAsErrors& as);

// Every warning found, the preprocessor's first and then in the order of the code. Empty if there is none. Errors are left
// out: a file with one is compiled by clang-cl, which tells them.
Str sema_write_warnings(Sema* s, Arena* arena, const MessageOptions& options);

// Every error and warning, the preprocessor's first, then the parser's and sema's, each with all of its "In file included from"
// lines, so that it can be told alone. `s` is null for a file whose syntax is wrong, which sema has not seen.
Str sema_write_messages(const Parser* p, Sema* s, Arena* arena, const MessageOptions& options);

// The name in "[-W<name>]" of the warning `code`; empty if no flag turns it off.
Str sema_warning_name(DiagCode code);

}  // namespace uc

#endif
