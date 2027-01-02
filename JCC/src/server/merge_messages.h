// The messages of a compile that clang-cl did after our frontend found an error in it: the ones both have, in our words.
//
// clang-cl decides what is told. Where it gives an error or warning at a line where our frontend has one of the same kind
// about the same thing (the same column, or what one marks is within or beside what the other marks), ours takes its place;
// where ours says something else of that line, both are told. What only clang-cl has stays as it wrote it (but for a few
// errors put in our words), once where it repeats itself, and what only we have of other lines is not told, as we may be wrong. Files are named as clang-cl names
// them. An error of ours keeps clang-cl's notes (the functions that do not fit a call, say) if it has none of its own.
#pragma once

#include "base/arena.h"
#include "base/core.h"

namespace uc::jcc {

struct MergedMessages {
    Str text;
    u32 confirmed;    // errors both have, warnings that -Werror makes errors among them
    u32 only_ours;    // errors of lines where clang-cl has none: false ones, as far as it knows
    u32 only_clangs;
    Str first_only_ours;  // the first line of the first of those, for the log
};
UC_ASSERT_PLAIN_DATA(MergedMessages);

// Both texts in clang-cl's form (sema/sema_messages.h). `ours` has all of its "In file included from" lines for each message.
MergedMessages merge_messages(Arena* arena, Str ours, Str clangs);

}  // namespace uc::jcc
