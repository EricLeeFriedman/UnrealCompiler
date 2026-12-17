// The verifier: checks that a Module (ir.h) is one the rest of the backend can rely on.
//
// It checks structure, not meaning: every block ends in exactly one terminator and has none before
// its end, phis come first in their block, every operand names a value, block, symbol or constant
// that exists, extra words stay inside the function's range, and the types of the common
// instructions agree. It does not check that definitions dominate uses.
#pragma once

#include "backend/ir.h"

namespace uc::be {

struct VerifyError {
    char message[320];
};
UC_ASSERT_PLAIN_DATA(VerifyError);

// `scratch` is left as it was found. False with the first fault found in `error`.
bool ir_verify(Module* m, Arena* scratch, VerifyError* error);

}  // namespace uc::be
