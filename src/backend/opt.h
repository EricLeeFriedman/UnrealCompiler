// The optimizer: rewrites a module's functions to do the same with less, before code is generated.
//
// docs/backend/optimizer.md says what it does and why. In short: functions are visited callees first;
// each has the small functions it calls copied into it (opt_inline.cpp), is written anew with its
// variables as values, constants folded and repeated work done once (opt_rebuild.cpp, opt_fold.cpp), and is
// cleaned of what nothing uses (opt_clean.cpp). Functions and variables nothing refers to any more are dropped.
#pragma once

#include "backend/ir.h"

namespace uc::be {

// What can be switched off, each by itself. The letters are those of `ucc-backend --no-pass=`.
enum : u32 {
    OPT_INLINE = 1,     // i: calls replaced by the function's body
    OPT_PROMOTE = 2,    // p: stack slots made into values
    OPT_FOLD = 4,       // f: constants, identities, addresses added up
    OPT_REUSE = 8,      // r: an operation done before is not done again
    OPT_FORWARD = 16,   // l: a load of what is known to be there
    OPT_BRANCH = 32,    // b: branches that always go one way, blocks joined
    OPT_UNWIND = 64,    // u: calls that cannot throw have no cleanup
    OPT_DROP = 128,     // d: functions and variables nothing refers to are not in the object
    OPT_TURN = 256,     // t: loops test at their end
    OPT_JUMP = 512,     // j: jumps that lead to a jump
    OPT_HOIST = 1024,   // h: what does not change in a loop is computed before it
    OPT_UNROLL = 2048,  // w: short loops are written out
    OPT_WIDEN = 4096,   // s: a loop's counter of 32 bits that is widened with its sign has 64
    OPT_ADDRESS = 8192, // a: the address of a variable that is indexed is worked out once
    OPT_TAIL = 16384,   // c: a call at the end of a function is a jump
    OPT_JOIN = 32768,   // m: stores next to each other are one
    OPT_COMPARE = 65536, // k: a branch in another block compares again
    OPT_LANES = 131072, // v: half of a vector that is wanted twice over is loaded for that
    OPT_PACK = 262144,  // q: the same work on numbers next to each other is done at once
    OPT_SINK = 524288,  // n: a value that only some ways need is computed there
    OPT_LOOPS = 1048576, // e: a loop does the same to several elements at once
    OPT_ORDER = 2097152, // o: a block is put in an order that keeps fewer vectors at once
    OPT_ALL = 4194303,
};
struct OptOptions {
    u32 off;     // OPT_* not to do
    u32 limit;   // stop after this many changes (0: no limit), to find the one that breaks a program
};
UC_ASSERT_PLAIN_DATA(OptOptions);

struct OptStats {
    u32 changes;
    u32 calls_inlined;
    u32 slots_promoted;
    u32 functions_dropped, variables_dropped;
    u32 insts_before, insts_after;  // of the functions that are left
};
UC_ASSERT_PLAIN_DATA(OptStats);

// Reads a string of the letters above into `off`. False when one is not a pass.
bool opt_passes(const char* letters, u32* off);

// Rewrites the functions of `m`, which ir_verify has accepted and whose coroutines are lowered.
void opt_module(Module* m, const OptOptions& options, Arena* scratch, OptStats* stats);

}  // namespace uc::be
