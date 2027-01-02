// Code generation: LLVM IR, as text, from the functions semantic analysis has typed.
//
// The module is what clang would hand its own back end for the same translation unit, less
// optimized: every local is a stack slot that is loaded and stored, as clang writes it at -O0,
// and LLVM's passes make registers of them. Names are the Microsoft mangled names, so a
// function generated here links against one clang compiled.
//
// It is built up one kind of function at a time. A function that uses something not generated
// yet is left out whole, with a line that says what stopped it: nothing is guessed. See
// docs/frontend.md.
#pragma once

#include "sema/sema.h"

namespace uc {

struct IrStats {
    u32 functions;  // the functions the module should define: see ir_emit_module
    u32 generated;  // of those, how many it does
};
UC_ASSERT_PLAIN_DATA(IrStats);

// A static member of a class template's instance that a function nothing calls names (see IrOptions::roots).
struct IrNamedMember {
    u32 decl;
    u32 inst;
};
UC_ASSERT_PLAIN_DATA(IrNamedMember);
enum : u32 { kMaxNamedMembers = 256 };
struct IrNamedMembers {
    u32 count;
    IrNamedMember list[kMaxNamedMembers];
};
UC_ASSERT_PLAIN_DATA(IrNamedMembers);

// How the module is written. Zero is the default: with debug information, CodeView's, as
// clang-cl's /Z7 has it (see docs/frontend.md).
struct IrOptions {
    bool no_debug_info;
    // With a precompiled prefix whose object is linked too: the declarations before this one
    // (Parser::decls) are the prefix's. Its exported functions (dllexport, on them or their class)
    // are that object's, as clang-cl puts them in a /Yc PCH's object: the module only declares
    // them, and with `pch_object` is that object, with only those. So are the debug descriptions
    // of the classes the prefix defines (not templates' instances): that object describes them
    // all, and the module declares them, for the debugger to find by their unique names.
    u32 prefix_decls;
    bool pch_object;
    // The debug descriptions alone, as prefix_decls has them: the declarations before this one
    // are a precompiled prefix's whose object describes every class they define (clang-cl's /Yc
    // with -fpch-debuginfo, docs/driver.md), and the module declares those classes. Its
    // exported functions are still defined here. Ignored when prefix_decls is set.
    u32 prefix_types;
    // When set, the module's inline functions are made ready to be shared across a DLL
    // (tools/bench/share_inline.py): each `define linkonce_odr dso_local ... comdat` has its
    // linkage padded to the width of "available_externally", and this arena gets the index of
    // them. Nothing else in the module changes.
    Arena* share_index;
    // The libraries clang-cl's runtime flags name for the linker (/MD: msvcrt and oldnames),
    // written as /DEFAULTLIB before those of #pragma comment(lib).
    Slice<Str> default_libs;
    Parser* look_over;  // ir_look_over_prefix's own: nothing else sets it
    // ir_emit_module's own, for the inline functions nothing calls from which a class template's static member can be
    // reached: only `roots` and what they want are generated, into a module that is thrown away, and the static members
    // of instances named on the way are put in `named`.
    const IrNamedMember* roots;
    u32 root_count;
    IrNamedMembers* named;
};
UC_ASSERT_PLAIN_DATA(IrOptions);

// Writes the translation unit's module to `out`: the functions that can be generated, the
// variables of namespaces, and declarations of what they use from elsewhere. The functions are
// those of namespaces, outside templates, that other object files can call, and of the ones
// they cannot (static or inline), those that something generated calls. For each function left
// out there is a comment, "; not generated: <name>: <what stopped it>". `scratch` is used and
// left as it was.
Str ir_emit_module(Sema* s, Arena* out, Arena* scratch, IrStats* stats, IrOptions options = {});

// Goes over the declarations of a precompiled prefix as ir_emit_module does, and lists in the
// parser those a module has something of because they are there (a variable it defines, a function
// that other object files can call), so that the modules made from the prefix's image
// (src/parse/pch.h) go over those alone: Unreal's largest shared PCH has 395,000 declarations and
// 6,400 of these. The parser has read the prefix and nothing else, and its own arena,
// where the lists go, is in the image. `out` and `scratch` are used and left as they were.
void ir_look_over_prefix(Parser* p, Sema* s, Arena* out, Arena* scratch);

}  // namespace uc
