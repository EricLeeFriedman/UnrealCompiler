// The two ways a compiler says which files it read (docs/ninja.md): a makefile rule it writes to a file
// (GCC and Clang, `deps = gcc`), and lines among its output (`/showIncludes`, `deps = msvc`).
#pragma once

#include "base/array.h"

namespace uc::exec {

// Adds the paths a makefile's rules depend on to `paths`, in `arena`.
void depfile_read(Arena* arena, Str text, Array<Str>* paths);

// What cl and clang-cl start a line about an included file with, in English.
constexpr const char* kIncludePrefix = "Note: including file: ";

// Adds the files `output` names in /showIncludes lines to `paths` (views of `output`) and returns the
// output without them, and without the name of its source that cl prints first. The headers of Visual
// Studio and of the Windows SDK are left out, as Ninja does: they are many, and do not change.
Str show_includes_take(Arena* arena, Str output, Str prefix, Array<Str>* paths);

}  // namespace uc::exec
