// Coroutines: makes ordinary functions of the module's `llvm.coro.*` calls, before code is generated.
//
// A coroutine arrives as one function (`presplitcoroutine`) that says with llvm.coro.suspend where it
// stops. It becomes four (docs/backend/coroutines.md): itself, which runs to the first suspension
// (the ramp), and `.resume`, `.destroy` and `.cleanup`, which are given the frame and go on from the
// suspend point it names. What LLVM's CoroEarly, CoroSplit and CoroCleanup do for the switched-resume
// form, without optimizing. Calls that resume, destroy or ask about a coroutine are lowered in every
// function that makes them.
#pragma once

#include "backend/ir.h"

namespace uc::be {

struct CoroError {
    char message[240];
    u32 function;  // in Module::functions
};
UC_ASSERT_PLAIN_DATA(CoroError);

// Rewrites the functions that call llvm.coro.*; the module's other functions are not touched. A module
// that names none costs a look at its intrinsics. False, with the reason, for what is not done.
bool coro_lower(Module* m, Arena* scratch, CoroError* error);

}  // namespace uc::be
