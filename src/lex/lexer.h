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

// The byte after the text must be readable and zero: `text.data[text.len] == 0`. The lexer
// relies on it instead of checking for the end at every character. The text may be at most
// 4 GiB - 1 bytes.
//
// Appends the file's tokens to `out`, ending with one Tok::Eof. Nothing else is allocated.
void lex_file(Array<Token>* out, Str text);

// Writes the token's spelling, which is its span with backslash-newlines removed, to `out` and
// returns the number of bytes written. `out` needs room for `token.length` bytes. For a token
// without kTokNeedsCleaning the spelling is the span itself and no copy is needed.
u32 token_spelling(char* out, Str text, Token token);

}  // namespace uc
