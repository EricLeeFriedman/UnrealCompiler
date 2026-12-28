// Command-line text: splitting it into arguments the way Windows programs do, building it from
// arguments, and putting paths into one comparable form.
#pragma once

#include "base/arena.h"
#include "exec/text.h"

namespace uc::exec {

// Walks the arguments of a command line or of a response file's text. The rules are those of
// the Microsoft C runtime, which clang-cl and cl also apply to response files: spaces, tabs and
// line ends separate arguments; double quotes group; a backslash is literal unless it comes
// before a quote, where 2n backslashes give n and 2n+1 give n and a literal quote.
struct ArgCursor {
    const char* at;
    const char* end;
};
UC_ASSERT_PLAIN_DATA(ArgCursor);

inline ArgCursor args_begin(Str text) { return ArgCursor{text.data, text.data + text.len}; }

// The next argument with its quoting removed, copied into `arena` and NUL-terminated. Returns
// false when there are no more.
bool args_next(ArgCursor* cursor, Arena* arena, Str* out);

// Appends `arg` to a command line, quoted so that args_next (and CommandLineToArgvW) give back
// exactly `arg`. A space is added first unless the text is empty.
void put_arg(Text* text, Str arg);

// `path` as an absolute path in a form two spellings of one file share: joined to `cwd` when
// relative, forward slashes only, "." and ".." folded, ASCII letters in lower case. The result
// is for comparing and for use as a key; it is not a path to open.
Str path_normalize(Arena* arena, Str cwd, Str path);

// Whether `path` starts at a root: with a slash, or a drive.
bool path_is_absolute(Str path);

// The part after the last slash or backslash.
Str path_leaf(Str path);
// The name of the directory holding the file: "a/b/c.obj" -> "b". Empty if there is none.
Str path_parent_leaf(Str path);

// Case-insensitive for ASCII letters, and "/" equals "\".
bool path_ends_with(Str path, Str suffix);

}  // namespace uc::exec
