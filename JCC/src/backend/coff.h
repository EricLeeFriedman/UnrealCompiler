// The object writer: a module and the code generated for it, as a COFF object for Windows x64.
#pragma once

#include "backend/codegen.h"

namespace uc::be {

struct CoffError {
    char message[256];
};
UC_ASSERT_PLAIN_DATA(CoffError);

// Which functions and variables get a section of their own though they are in no COMDAT, as one the linker leaves out when
// nothing refers to it and folds with an equal one (/OPT:REF, /OPT:ICF): clang's -ffunction-sections and -fdata-sections.
struct CoffOptions {
    u8 function_sections;  // /Gy
    u8 data_sections;      // /Gw
};
UC_ASSERT_PLAIN_DATA(CoffOptions);

// The object file's bytes, pushed on `out` (the last thing pushed: nothing else is left there).
// Data null when the module has something the writer does not write, with the reason in `error`.
Str coff_write(Module* m, const Codegen* cg, CoffOptions options, Arena* out, Arena* scratch, CoffError* error);

}  // namespace uc::be
