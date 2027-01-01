// Tokens: what the lexer produces and every later stage reads.
//
// A token is a span of the source text plus a kind and a few flags. It carries no pointer and no
// copy of its spelling, so a file's token table can be kept in a snapshot and shared by every
// translation unit that includes the file.
#pragma once

#include "base/core.h"

namespace uc {

// Kinds are the ones a raw (unpreprocessed) C++ lex can tell apart. Keywords are identifiers
// here; the preprocessor decides what an identifier is. `None` is the zero value and is never
// produced by the lexer.
enum class Tok : u8 {
    None,
    Eof,      // always the last token of a file; zero length, at the end of the text
    Unknown,  // a character that starts no token, or an unterminated literal up to its line end
    Identifier,
    Number,  // a preprocessing number: 0x1F, 1'000, 1.5e+3f, 12_km
    CharConstant,
    WideCharConstant,
    Utf8CharConstant,
    Utf16CharConstant,
    Utf32CharConstant,
    StringLiteral,  // ordinary and raw; the prefix, quotes and any ud-suffix are part of the token
    WideStringLiteral,
    Utf8StringLiteral,
    Utf16StringLiteral,
    Utf32StringLiteral,
    LSquare,
    RSquare,
    LParen,
    RParen,
    LBrace,
    RBrace,
    Period,
    Ellipsis,
    Amp,
    AmpAmp,
    AmpEqual,
    Star,
    StarEqual,
    Plus,
    PlusPlus,
    PlusEqual,
    Minus,
    Arrow,
    MinusMinus,
    MinusEqual,
    Tilde,
    Exclaim,
    ExclaimEqual,
    Slash,
    SlashEqual,
    Percent,
    PercentEqual,
    Less,
    LessLess,
    LessEqual,
    LessLessEqual,
    Spaceship,
    Greater,
    GreaterGreater,
    GreaterEqual,
    GreaterGreaterEqual,
    Caret,
    CaretEqual,
    Pipe,
    PipePipe,
    PipeEqual,
    Question,
    Colon,
    Semi,
    Equal,
    EqualEqual,
    Comma,
    Hash,
    HashHash,
    HashAt,  // #@, the Microsoft charizing operator
    PeriodStar,
    ArrowStar,
    ColonColon,
    // The kinds below are made by the preprocessor (src/pp), never by the lexer.
    MacroParam,   // in a macro body: a use of the parameter whose index is in the token's `ident`
    VaOpt,        // in a macro body: __VA_OPT__
    PasteOp,      // in a macro body: a ## that pastes (a ## that arrived in an argument stays HashHash)
    ArgEnd,       // ends one macro argument
    Eod,          // end of a directive's line
    PragmaBegin,  // in the output: a pragma's tokens follow, up to PragmaEnd
    PragmaEnd,
    Count,
};

enum : u8 {
    kTokStartOfLine = 1 << 0,     // first token on its line
    kTokLeadingSpace = 1 << 1,    // white space or a comment sits between it and the previous token
    kTokNeedsCleaning = 1 << 2,   // the span holds a backslash-newline; the spelling is the span without it
    kTokHasUdSuffix = 1 << 3,     // a char or string literal with a user-defined-literal suffix
};

struct Token {
    u32 offset;  // byte offset into the file's text
    u32 length;  // bytes, including any backslash-newlines inside
    Tok kind;
    u8 flags;
    u16 reserved;
};
UC_ASSERT_PLAIN_DATA(Token);
static_assert(sizeof(Token) == 12);

// The name clang gives the kind in its token dumps ("raw_identifier", "l_paren", ...), so dumps
// can be compared line for line.
const char* tok_name(Tok kind);

// The operator that "op=" assigns the result of, "+" for "+=". Eof for any other token, "=" too.
inline Tok compound_operator(Tok op) {
    switch (op) {
        case Tok::PlusEqual: return Tok::Plus;
        case Tok::MinusEqual: return Tok::Minus;
        case Tok::StarEqual: return Tok::Star;
        case Tok::SlashEqual: return Tok::Slash;
        case Tok::PercentEqual: return Tok::Percent;
        case Tok::AmpEqual: return Tok::Amp;
        case Tok::PipeEqual: return Tok::Pipe;
        case Tok::CaretEqual: return Tok::Caret;
        case Tok::LessLessEqual: return Tok::LessLess;
        case Tok::GreaterGreaterEqual: return Tok::GreaterGreater;
        default: return Tok::Eof;
    }
}

}  // namespace uc
