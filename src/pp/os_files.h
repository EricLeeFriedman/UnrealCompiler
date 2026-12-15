// The preprocessor's access to the file system: read a whole file, list a directory. Nothing
// else in src/pp talks to the OS about files; file_tree.h caches what these return.
#pragma once

#include "base/arena.h"

namespace uc {

// Reads the file at `path` (UTF-8, need not be zero-terminated) into `arena`, followed by one
// zero byte that is not counted in `out->len`. Returns false, with the arena unchanged, if the
// file cannot be opened or read or is 4 GiB or larger.
bool os_file_read(Arena* arena, Str path, Str* out);

// Called once per directory entry. `name` is UTF-8 and only valid during the call.
using OsDirVisitor = void (*)(void* user, Str name, bool is_directory);

// Calls `visit` for every entry of the directory at `path` except "." and "..". Returns false
// if the directory cannot be listed (it does not exist, or is a file).
bool os_dir_list(Str path, OsDirVisitor visit, void* user);

// The time now, on the clock file times are kept by: 100 ns units since 1601 on Windows,
// nanoseconds since 1970 elsewhere.
u64 os_file_clock();

// When the entries of the directory (or the file) at `path` last changed, on os_file_clock's
// clock: a directory's time moves when an entry is made, removed or renamed in it. 0 if it
// cannot be read.
u64 os_path_changed(Str path);

}  // namespace uc
