// Unit tests for the lexer. Each case states the tokens a piece of text must produce, in the
// form  name'spelling'FLAGS  with S = starts a line, L = leading space, C = holds a
// backslash-newline, U = has a ud-suffix. The expectations were taken from clang 20
// (-cc1 -dump-raw-tokens / -dump-tokens); tools/lex/compare_with_clang.py checks the same thing
// on whole engine files.
#include "base/arena.h"
#include "lex/lexer.h"
#include "test.h"

using namespace uct;

namespace {

struct Lexed {
    Arena arena;
    Array<Token> tokens;
    Str text;
};

// Copies `source` into an arena, so the byte after it is the only readable zero (and, under
// ASan, anything past that is poisoned).
void lex_begin(Lexed* lexed, const char* source, u64 len) {
    REQUIRE(arena_init(&lexed->arena, {.reserve_size = megabytes(64), .name = "lexer test"}));
    char* copy = push_array<char>(&lexed->arena, len + 1);
    memcpy(copy, source, len);
    copy[len] = 0;
    lexed->text = {copy, len};
    lexed->tokens.init(&lexed->arena);
    lex_file(&lexed->tokens, lexed->text);
}

void lex_end(Lexed* lexed) { arena_destroy(&lexed->arena); }

// Writes every token but the final eof as  name'spelling'FLAGS  separated by spaces.
void describe(const Lexed& lexed, char* out, u64 capacity) {
    u64 at = 0;
    for (u32 i = 0; i + 1 < lexed.tokens.count; ++i) {
        Token token = lexed.tokens[i];
        const char* name = tok_name(token.kind);
        u64 name_len = strlen(name);
        if (at + name_len + token.length + 8 >= capacity) break;
        if (i) out[at++] = ' ';
        memcpy(out + at, name, name_len);
        at += name_len;
        out[at++] = '\'';
        at += token_spelling(out + at, lexed.text, token);
        out[at++] = '\'';
        if (token.flags & kTokStartOfLine) out[at++] = 'S';
        if (token.flags & kTokLeadingSpace) out[at++] = 'L';
        if (token.flags & kTokNeedsCleaning) out[at++] = 'C';
        if (token.flags & kTokHasUdSuffix) out[at++] = 'U';
    }
    out[at] = 0;
}

void expect_tokens(const char* file, int line, const char* source, u64 len, const char* expected) {
    Lexed lexed = {};
    lex_begin(&lexed, source, len);
    char actual[4096];  // plain-data-ok: describe writes a terminated string into it
    describe(lexed, actual, sizeof(actual));
    if (strcmp(actual, expected) != 0) {
        fail(file, line, expected);
        fail(file, line, actual);
    }
    Token eof = lexed.tokens.last();
    if (eof.kind != Tok::Eof || eof.offset != len || eof.length != 0) fail(file, line, "the last token is not a proper eof");
    lex_end(&lexed);
}

#define LEX(source, expected) expect_tokens(__FILE__, __LINE__, source, sizeof(source) - 1, expected)

}  // namespace

TEST(lex_simple_declaration) {
    LEX("int x = 42;", "raw_identifier'int'S raw_identifier'x'L equal'='L numeric_constant'42'L semi';'");
    LEX("", "");
    LEX("  \n\t", "");
}

TEST(lex_flags_from_white_space_and_comments) {
    LEX("a /*c*/b", "raw_identifier'a'S raw_identifier'b'L");
    LEX("a/**/b", "raw_identifier'a'S raw_identifier'b'L");
    LEX("a\nb\n  c", "raw_identifier'a'S raw_identifier'b'S raw_identifier'c'SL");
    LEX("a // x\nb", "raw_identifier'a'S raw_identifier'b'S");
    LEX("a // x\n  b", "raw_identifier'a'S raw_identifier'b'SL");
    LEX("a\n/*d*/e", "raw_identifier'a'S raw_identifier'e'SL");
    LEX("a /* x\n y */ b", "raw_identifier'a'S raw_identifier'b'L");
    LEX("a\r\nb\rc\n\rd", "raw_identifier'a'S raw_identifier'b'S raw_identifier'c'S raw_identifier'd'S");
    LEX("// only a comment", "");
    LEX("/* never closed", "");
    LEX("a /* never closed", "raw_identifier'a'S");
}

TEST(lex_backslash_newline) {
    LEX("fo\\\no", "raw_identifier'foo'SC");
    LEX("fo\\ \t\r\no", "raw_identifier'foo'SC");
    LEX("a \\\n b", "raw_identifier'a'S raw_identifier'b'L");
    LEX("a\\\nb c", "raw_identifier'ab'SC raw_identifier'c'L");
    LEX("x \\\ny", "raw_identifier'x'S raw_identifier'y'LC");
    LEX("+\\\n+ -\\\n\\\n>", "plusplus'++'SC arrow'->'LC");
    LEX("// c \\\n still comment\nz", "raw_identifier'z'S");
    LEX("// c \\  \n still comment\nz", "raw_identifier'z'S");
    LEX("/\\\n/ comment\nz", "raw_identifier'z'S");
    LEX("/\\\n* comment */z", "raw_identifier'z'SL");
    LEX("a \\ b", "raw_identifier'a'S unknown'\\'L raw_identifier'b'L");
    LEX("\"a\\\nb\"", "string_literal'\"ab\"'SC");
    LEX("1\\\n2", "numeric_constant'12'SC");
}

TEST(lex_numbers) {
    LEX("0 123 0x1F 0b101 017", "numeric_constant'0'S numeric_constant'123'L numeric_constant'0x1F'L "
                                 "numeric_constant'0b101'L numeric_constant'017'L");
    LEX("1e+1 1E-5f 1.5e+3f .5 5. 1.e1", "numeric_constant'1e+1'S numeric_constant'1E-5f'L numeric_constant'1.5e+3f'L "
                                           "numeric_constant'.5'L numeric_constant'5.'L numeric_constant'1.e1'L");
    // With Microsoft extensions a hex literal does not take an exponent sign after 'e'.
    LEX("0x1e+1", "numeric_constant'0x1e'S plus'+' numeric_constant'1'");
    LEX("0x1p-3 0x1.8P+1f 1p+3", "numeric_constant'0x1p-3'S numeric_constant'0x1.8P+1f'L numeric_constant'1p'L plus'+' "
                                  "numeric_constant'3'");
    LEX("1'000'000 0xFF'FF 1'", "numeric_constant'1'000'000'S numeric_constant'0xFF'FF'L numeric_constant'1'L unknown'''");
    LEX("12_km 1.0_f 1..2 1.2.3", "numeric_constant'12_km'S numeric_constant'1.0_f'L numeric_constant'1..2'L "
                                   "numeric_constant'1.2.3'L");
    LEX("a.b a.5 a...", "raw_identifier'a'S period'.' raw_identifier'b' raw_identifier'a'L numeric_constant'.5' "
                        "raw_identifier'a'L ellipsis'...'");
}

TEST(lex_character_and_string_literals) {
    LEX("'a' L'b' u'c' U'd' u8'e'", "char_constant''a''S wide_char_constant'L'b''L utf16_char_constant'u'c''L "
                                    "utf32_char_constant'U'd''L utf8_char_constant'u8'e''L");
    LEX("\"a\" L\"b\" u\"c\" U\"d\" u8\"e\"", "string_literal'\"a\"'S wide_string_literal'L\"b\"'L "
                                              "utf16_string_literal'u\"c\"'L utf32_string_literal'U\"d\"'L "
                                              "utf8_string_literal'u8\"e\"'L");
    LEX("'\\'' \"\\\"\" \"\\\\\" '\\\\'", "char_constant''\\'''S string_literal'\"\\\"\"'L string_literal'\"\\\\\"'L "
                                          "char_constant''\\\\''L");
    LEX("u8 u8x L R U ux LR u8R", "raw_identifier'u8'S raw_identifier'u8x'L raw_identifier'L'L raw_identifier'R'L "
                                  "raw_identifier'U'L raw_identifier'ux'L raw_identifier'LR'L raw_identifier'u8R'L");
    // Unterminated literals are an unknown token that stops before the line end.
    LEX("\"abc\nx", "unknown'\"abc'S raw_identifier'x'S");
    LEX("'abc\nx", "unknown''abc'S raw_identifier'x'S");
    LEX("\"abc", "unknown'\"abc'S");
    LEX("'' x", "unknown''''S raw_identifier'x'L");
    LEX("'ab' \"\"", "char_constant''ab''S string_literal'\"\"'L");
}

TEST(lex_raw_strings) {
    LEX("R\"(a\\b)\"", "string_literal'R\"(a\\b)\"'S");
    LEX("R\"x(a)\" )x\" y", "string_literal'R\"x(a)\" )x\"'S raw_identifier'y'L");
    LEX("u8R\"(a)\" LR\"(b)\" uR\"(c)\" UR\"(d)\"", "utf8_string_literal'u8R\"(a)\"'S wide_string_literal'LR\"(b)\"'L "
                                                    "utf16_string_literal'uR\"(c)\"'L utf32_string_literal'UR\"(d)\"'L");
    LEX("R\"(line\n\"quoted\" \\\nnext)\" z", "string_literal'R\"(line\n\"quoted\" \\\nnext)\"'S raw_identifier'z'L");
    LEX("R\"abc(x)abd\" )abc\"", "string_literal'R\"abc(x)abd\" )abc\"'S");
    LEX("R\"(never closed", "unknown'R\"(never closed'S");
    // A bad delimiter: clang gives up at the next quote.
    LEX("R\"a b(x)a b\" y", "unknown'R\"a b(x)a b\"'S raw_identifier'y'L");
}

TEST(lex_ud_suffixes) {
    LEX("\"a\"s \"b\"sv \"c\"_x 'd'_y", "string_literal'\"a\"s'SU string_literal'\"b\"sv'LU string_literal'\"c\"_x'LU "
                                        "char_constant''d'_y'LU");
    // Not a suffix: an identifier that does not start with '_' and is none of the standard library's is a
    // separate token, so "text"MACRO works.
    LEX("\"d\"FOO \"e\"svx \"f\"st", "string_literal'\"d\"'S raw_identifier'FOO' string_literal'\"e\"'L "
                                     "raw_identifier'svx' string_literal'\"f\"'L raw_identifier'st'");
    // (Those of numbers too, for <chrono>'s operator""min beside a macro of that name.)
    LEX("\"\"min \"\"ms \"\"mi", "string_literal'\"\"min'SU string_literal'\"\"ms'LU string_literal'\"\"'L raw_identifier'mi'");
    LEX("R\"(a)\"_r \"g\"__h1", "string_literal'R\"(a)\"_r'SU string_literal'\"g\"__h1'LU");
}

TEST(lex_punctuators) {
    LEX("[ ] ( ) { } . ... & && &= * *= + ++ += - -> -- -= ~ ! != / /= % %= < << <= <<= <=> > >> >= >>= ^ ^= | || |= "
        "? : ; = == , # ## .* ->* ::",
        "l_square'['S r_square']'L l_paren'('L r_paren')'L l_brace'{'L r_brace'}'L period'.'L ellipsis'...'L amp'&'L "
        "ampamp'&&'L ampequal'&='L star'*'L starequal'*='L plus'+'L plusplus'++'L plusequal'+='L minus'-'L arrow'->'L "
        "minusminus'--'L minusequal'-='L tilde'~'L exclaim'!'L exclaimequal'!='L slash'/'L slashequal'/='L "
        "percent'%'L percentequal'%='L less'<'L lessless'<<'L lessequal'<='L lesslessequal'<<='L spaceship'<=>'L "
        "greater'>'L greatergreater'>>'L greaterequal'>='L greatergreaterequal'>>='L caret'^'L caretequal'^='L "
        "pipe'|'L pipepipe'||'L pipeequal'|='L question'?'L colon':'L semi';'L equal'='L equalequal'=='L comma','L "
        "hash'#'L hashhash'##'L periodstar'.*'L arrowstar'->*'L coloncolon'::'L");
    LEX("a+++b a<<=b a>>>=b a->*b a..b", "raw_identifier'a'S plusplus'++' plus'+' raw_identifier'b' raw_identifier'a'L "
                                         "lesslessequal'<<=' raw_identifier'b' raw_identifier'a'L greatergreater'>>' "
                                         "greaterequal'>=' raw_identifier'b' raw_identifier'a'L arrowstar'->*' "
                                         "raw_identifier'b' raw_identifier'a'L period'.' period'.' raw_identifier'b'");
    LEX("@ ` \\ a", "unknown'@'S unknown'`'L unknown'\\'L raw_identifier'a'L");
}

TEST(lex_digraphs) {
    LEX("<: :> <% %> %: %:%:", "l_square'<:'S r_square':>'L l_brace'<%'L r_brace'%>'L hash'%:'L hashhash'%:%:'L");
    // <:: is < followed by ::, unless : or > comes next.
    LEX("a<::b> c<:::d e<::> f<:1:>", "raw_identifier'a'S less'<' coloncolon'::' raw_identifier'b' greater'>' "
                                      "raw_identifier'c'L l_square'<:' coloncolon'::' raw_identifier'd' "
                                      "raw_identifier'e'L l_square'<:' r_square':>' raw_identifier'f'L l_square'<:' "
                                      "numeric_constant'1' r_square':>'");
}

TEST(lex_microsoft_extensions) {
    LEX("#@x %:@y", "hashat'#@'S raw_identifier'x' hashat'%:@'L raw_identifier'y'");
    LEX("a\x1A" "b c", "raw_identifier'a'S");  // ^Z ends the file
    LEX("$a b$c", "raw_identifier'$a'S raw_identifier'b$c'L");
}

TEST(lex_byte_order_mark_and_nul) {
    LEX("\xEF\xBB\xBFint", "raw_identifier'int'S");
    LEX("a\0b", "raw_identifier'a'S raw_identifier'b'L");
}

TEST(lex_characters_outside_ascii) {
    LEX("caf\xC3\xA9 \xCE\xB1\xCE\xB2 x", "raw_identifier'caf\xC3\xA9'S raw_identifier'\xCE\xB1\xCE\xB2'L raw_identifier'x'L");
    LEX("a \xFF b", "raw_identifier'a'S unknown'\xFF'L raw_identifier'b'L");                  // not UTF-8
    LEX("a \xE2\x80\x9C b", "raw_identifier'a'S unknown'\xE2\x80\x9C'L raw_identifier'b'L");  // a curly quote
    LEX("\\u00E9t\\u00e9 \\u12", "raw_identifier'\\u00E9t\\u00e9'S unknown'\\'L raw_identifier'u12'");
    LEX("\"caf\xC3\xA9\" // \xFF\n'\xC3\xA9'", "string_literal'\"caf\xC3\xA9\"'S char_constant''\xC3\xA9''S");
}

TEST(lex_preprocessor_lines_are_plain_tokens) {
    LEX("#include <a/b.h>\n#define X(a) a##_x", "hash'#'S raw_identifier'include' less'<'L raw_identifier'a' slash'/' "
                                                "raw_identifier'b' period'.' raw_identifier'h' greater'>' hash'#'S "
                                                "raw_identifier'define' raw_identifier'X'L l_paren'(' raw_identifier'a' "
                                                "r_paren')' raw_identifier'a'L hashhash'##' raw_identifier'_x'");
}

TEST(lex_token_spans_cover_the_text_in_order) {
    // Random bytes drawn from characters that matter to the lexer. Whatever comes out, tokens
    // must be in order, inside the text, not overlapping, and end with one eof. Under ASan this
    // also proves the lexer never reads past the terminating zero.
    static const char alphabet[] = "ab_9 \t\n\r\\\"'/*<>:%#.+-=RuL8(){}0xe\xC3\xA9\xFF";
    Rng rng = {20261202};
    for (u32 round = 0; round < 2000 && failure_count() == 0; ++round) {
        char source[96];  // plain-data-ok: filled below
        u64 len = rng.below(sizeof(source));
        for (u64 i = 0; i < len; ++i) source[i] = alphabet[rng.below(sizeof(alphabet) - 1)];
        Lexed lexed = {};
        lex_begin(&lexed, source, len);
        u64 at = 0;
        for (u32 i = 0; i < lexed.tokens.count; ++i) {
            Token token = lexed.tokens[i];
            CHECK(token.offset >= at);
            CHECK(u64{token.offset} + token.length <= len);
            CHECK(token.kind != Tok::None && token.kind < Tok::Count);
            CHECK((token.kind == Tok::Eof) == (i + 1 == lexed.tokens.count));
            CHECK(token.kind == Tok::Eof || token.length != 0);
            at = u64{token.offset} + token.length;
        }
        lex_end(&lexed);
    }
}
