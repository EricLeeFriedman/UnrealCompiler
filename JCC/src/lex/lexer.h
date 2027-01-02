// The lexer: source text to tokens (translation phases 1 to 3).
//
// It lexes C++20 the way clang-cl does for Unreal's command lines (-std=c++20 with Microsoft
// extensions), in what clang calls raw mode: no directives are run, no macros expanded, no
// keywords recognised. Comments and white space produce no tokens; they show up as flags on the
// token that follows. The preprocessor works from these tokens.
//
// Token boundaries, kinds and flags match clang 20's Lexer, which tests/lex checks token for
// token on engine source. Known differences are listed in docs/frontend.md.
#pragma once

#include "base/array.h"
#include "lex/token.h"

namespace uc {

// What -Wcomment says of a file's comments, by their offsets: a "/*" inside a block comment, and, with kCommentGoesOn set, the
// backslash by which a "//" comment goes on to a line that does not start one. The first of them only, of a file with more.
struct CommentWarnings {
    u32 count;
    u32 at[64];
};
UC_ASSERT_PLAIN_DATA(CommentWarnings);
constexpr u32 kCommentGoesOn = 0x80000000u;
constexpr u32 kCommentConflict = 0x20000000u;  // a version control conflict marker
constexpr u32 kCommentOpen = 0x40000000u;  // a block comment that the file ends in
constexpr u32 kCommentNoQuote = 0x10000000u;  // -Winvalid-pp-token: a quote that its line does not close
constexpr u32 kCommentSpaceAfterBackslash = 0x08000000u;  // -Wbackslash-newline-escape
constexpr u32 kCommentMarks = kCommentGoesOn | kCommentConflict | kCommentOpen | kCommentNoQuote | kCommentSpaceAfterBackslash;

// The byte after the text must be readable and zero: `text.data[text.len] == 0`. The lexer
// relies on it instead of checking for the end at every character. The text may be at most
// 4 GiB - 1 bytes.
//
// Appends the file's tokens to `out`, ending with one Tok::Eof. Nothing else is allocated. `comments`, if given, is filled.
void lex_file(Array<Token>* out, Str text, CommentWarnings* comments = nullptr);

// Writes the token's spelling, which is its span with backslash-newlines removed, to `out` and
// returns the number of bytes written. `out` needs room for `token.length` bytes. For a token
// without kTokNeedsCleaning the spelling is the span itself and no copy is needed.
u32 token_spelling(char* out, Str text, Token token);

// The braces of an escape sequence that has them, C++23's "\x{41}", "\u{1F600}" and "\o{101}", after its letter: `*at`
// is at the "{" in `text`, and is moved past the "}". False for a `letter` that takes none, for no digits, for one that
// is not the letter's and for a value past 32 bits. Also "\N{DEGREE SIGN}": false for a name not known here.
bool read_braced_escape(char letter, const char* text, u64 end, u64* at, u32* value);

// The character Unicode names so, in `point`, of those in char_names.cpp. False for any other name.
bool character_named(const char* name, u64 length, u32* point);

}  // namespace uc
