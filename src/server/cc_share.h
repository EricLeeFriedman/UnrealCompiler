// Compiling each inline function of a DLL once: the share step of the frontend route.
//
// Every module defines, as `linkonce_odr` in its own COMDAT, each inline function and template
// instance it uses, and LLVM optimizes and generates every copy, while the linker keeps one. When
// ucc-build splits a link's compiles into their two halves (the frontend, `--ucc-stage=ir`, and
// LLVM, `--ucc-stage=llvm`), it runs this step between them, once per link, over the modules of
// that link. Each module comes with its index (<object>.ucc.share, IrOptions::share_index). Each
// function of at least kCcShareMinLines lines that kCcShareOwners + 1 or more modules define gets
// kCcShareOwners owners: of the modules that define it, those with the smallest hash of
// (function, module). In an owner the function becomes `weak_odr` (always kept, in its COMDAT);
// in the others `available_externally`, without its COMDAT, so LLVM can still inline it there
// but generates no code for it. The decisions go to <object>.ucc.shared, which the LLVM half
// applies to its module (cc_share_apply).
//
// Two owners, not one: a later build that compiles one of the link's modules again, alone and
// unshared, may no longer use a function that it owned, and so no longer define it; the other
// owner, whose object is unchanged, still does, for every module that called it. (A function
// whose two owners both change, and both stop using it, in one build while another module still
// calls it is left without a definition, and the link says so.) And when LLVM cannot compile an
// owner after all, clang-cl compiles it, maybe without the function, and the other owner has it.
//
// The rule is tools/bench/share_inline.py's, measured there: on the editor's DLLs with four or
// more modules, 8.7% less LLVM time.
#pragma once

#include "base/arena.h"

namespace uc::ucc {

constexpr u32 kCcShareMinLines = 10;  // smaller ones are inlined nearly everywhere anyway
constexpr u32 kCcShareOwners = 2;

struct CcShareStats {
    u32 modules;    // with a complete index
    u32 left_out;   // without one, or with an incomplete one (some function not generated)
    u64 functions;  // shared: defined by more modules than they have owners
    u64 owned;      // copies made weak_odr
    u64 available;  // copies made available_externally
};
UC_ASSERT_PLAIN_DATA(CcShareStats);

// The share step over the objects of one link, as named on the compiles' /Fo. Writes each
// module's decisions, and deletes any left from an earlier build where it has none to write.
// Returns false if a decision file cannot be written.
bool cc_share(Arena* arena, Slice<Str> objects, CcShareStats* stats);

// Applies the share step's decisions for `object` to its module `ll`, in place. True if the
// module is ready for LLVM: there were none, or they were applied.
bool cc_share_apply(Arena* arena, Str object, Str ll);

}  // namespace uc::ucc
