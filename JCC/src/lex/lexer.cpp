#include "lex/lexer.h"

namespace uc {

// ---- character classes --------------------------------------------------------------------

enum : u8 {
    kHSpace = 1 << 0,    // space, tab, form feed, vertical tab
    kVSpace = 1 << 1,    // \n, \r
    kIdStart = 1 << 2,   // A-Z a-z _
    kDigit = 1 << 3,
    kRawDelim = 1 << 4,  // allowed in a raw string delimiter besides letters, digits, '_' and '.'
};

struct CharTable {
    u8 info[256];
};

static constexpr CharTable make_char_table() {
    CharTable t = {};
    t.info[static_cast<u8>(' ')] = kHSpace;
    t.info[static_cast<u8>('\t')] = kHSpace;
    t.info[static_cast<u8>('\f')] = kHSpace;
    t.info[static_cast<u8>('\v')] = kHSpace;
    t.info[static_cast<u8>('\n')] = kVSpace;
    t.info[static_cast<u8>('\r')] = kVSpace;
    for (u32 c = 'a'; c <= 'z'; ++c) t.info[c] = kIdStart;
    for (u32 c = 'A'; c <= 'Z'; ++c) t.info[c] = kIdStart;
    t.info[static_cast<u8>('_')] = kIdStart;
    for (u32 c = '0'; c <= '9'; ++c) t.info[c] = kDigit;
    const char raw_delim[] = "{}[]#<>%:;?*+-/^&|~!=,\"'";
    for (u32 i = 0; raw_delim[i]; ++i) t.info[static_cast<u8>(raw_delim[i])] |= kRawDelim;
    return t;
}

static constexpr CharTable kChars = make_char_table();

static inline bool is_hspace(char c) { return kChars.info[static_cast<u8>(c)] & kHSpace; }
static inline bool is_vspace(char c) { return kChars.info[static_cast<u8>(c)] & kVSpace; }
static inline bool is_space(char c) { return kChars.info[static_cast<u8>(c)] & (kHSpace | kVSpace); }
static inline bool is_digit(char c) { return kChars.info[static_cast<u8>(c)] & kDigit; }
static inline bool is_id_start(char c) { return kChars.info[static_cast<u8>(c)] & kIdStart; }
static inline bool is_id_continue(char c) { return kChars.info[static_cast<u8>(c)] & (kIdStart | kDigit); }
static inline bool is_raw_delim(char c) {
    return (kChars.info[static_cast<u8>(c)] & (kIdStart | kDigit | kRawDelim)) || c == '.';
}

// ---- backslash-newline --------------------------------------------------------------------

// `p` points just past a backslash. Returns how many bytes of white space up to and including a
// line end follow it, or 0 if the backslash does not splice two lines. White space between the
// backslash and the line end is allowed, as in clang.
static u32 escaped_newline_size(const char* p) {
    u32 size = 0;
    while (is_space(p[size])) {
        ++size;
        if (p[size - 1] != '\n' && p[size - 1] != '\r') continue;
        if ((p[size] == '\r' || p[size] == '\n') && p[size - 1] != p[size]) ++size;  // \r\n or \n\r
        return size;
    }
    return 0;
}

static char peek_slow(const char* p, u32* size) {
    u32 at = 0;
    while (p[at] == '\\') {
        u32 splice = is_space(p[at + 1]) ? escaped_newline_size(p + at + 1) : 0;
        if (splice == 0) break;
        at += 1 + splice;
    }
    *size = at + 1;
    return p[at];
}

// The character at `p` after any backslash-newlines, and in `size` the bytes it takes up
// including them. A size other than 1 therefore means a splice was crossed.
static inline char peek(const char* p, u32* size) {
    if (*p != '\\') [[likely]] {
        *size = 1;
        return *p;
    }
    return peek_slow(p, size);
}

// ---- pieces of tokens ---------------------------------------------------------------------

struct Cursor {
    const char* p;
    const char* end;  // the terminating zero
    u8 flags;         // of the token being lexed
};

static inline char advance(Cursor* c) {
    u32 size = 0;
    char ch = peek(c->p, &size);
    c->p += size;
    if (size != 1) c->flags |= kTokNeedsCleaning;
    return ch;
}

static inline void consume(Cursor* c, u32 size) {
    c->p += size;
    if (size != 1) c->flags |= kTokNeedsCleaning;
}

static inline bool eat(Cursor* c, char want) {
    u32 size = 0;
    if (peek(c->p, &size) != want) return false;
    consume(c, size);
    return true;
}

// Decodes one UTF-8 sequence at `p`. Returns its length, or 0 if the bytes are not valid UTF-8
// (overlong forms, surrogates and values past U+10FFFF included).
static u32 utf8_decode(const char* p, u32* code_point) {
    const u8* s = reinterpret_cast<const u8*>(p);
    u32 c = s[0];
    if (c < 0xC2) return 0;
    if (c < 0xE0) {
        if ((s[1] & 0xC0) != 0x80) return 0;
        *code_point = ((c & 0x1F) << 6) | (s[1] & 0x3F);
        return 2;
    }
    if (c < 0xF0) {
        if ((s[1] & 0xC0) != 0x80 || (s[2] & 0xC0) != 0x80) return 0;
        u32 v = ((c & 0x0F) << 12) | ((s[1] & 0x3F) << 6) | (s[2] & 0x3F);
        if (v < 0x800 || (v >= 0xD800 && v <= 0xDFFF)) return 0;
        *code_point = v;
        return 3;
    }
    if (c < 0xF5) {
        if ((s[1] & 0xC0) != 0x80 || (s[2] & 0xC0) != 0x80 || (s[3] & 0xC0) != 0x80) return 0;
        u32 v = ((c & 0x07) << 18) | ((s[1] & 0x3F) << 12) | ((s[2] & 0x3F) << 6) | (s[3] & 0x3F);
        if (v < 0x10000 || v > 0x10FFFF) return 0;
        *code_point = v;
        return 4;
    }
    return 0;
}

// Whether a code point above U+007F may appear in an identifier. C++ says XID_Start and
// XID_Continue; this is a coarse stand-in that lets letters through and keeps out the blocks of
// punctuation, symbols and spaces. See docs/frontend.md.
static bool is_identifier_code_point(u32 cp) {
    if (cp < 0xC0) return cp == 0xAA || cp == 0xB5 || cp == 0xBA;
    if (cp == 0xD7 || cp == 0xF7) return false;
    if (cp == 0x1680 || cp == 0x180E) return false;
    if (cp >= 0x2000 && cp <= 0x2BFF) return false;  // punctuation, arrows, operators, symbols
    if (cp >= 0x3000 && cp <= 0x303F) return false;  // CJK punctuation
    if (cp >= 0xE000 && cp <= 0xF8FF) return false;  // private use
    if (cp >= 0xFE00 && cp <= 0xFE0F) return false;
    if (cp == 0xFEFF || cp >= 0xFFF0) return cp > 0xFFFF && (cp & 0xFFFE) != 0xFFFE;
    return true;
}

// The characters above U+007F that clang takes as white space.
static bool is_unicode_space(u32 cp) {
    return cp == 0x85 || cp == 0xA0 || cp == 0x1680 || cp == 0x180E || (cp >= 0x2000 && cp <= 0x200A) || cp == 0x2028 || cp == 0x2029 || cp == 0x202F || cp == 0x205F || cp == 0x3000;
}

// \uXXXX or \UXXXXXXXX at `p`, with any backslash-newlines among its characters (a UCN written over
// several lines, which line splicing joins). Returns the bytes it takes up if it names an
// identifier character, else 0; `*plain` is whether it has no splice in it.
static u32 identifier_ucn(const char* p, bool* plain) {
    u32 total = 0;
    u32 size = 0;
    if (*p != '\\') return 0;
    total = 1;
    char kind = peek(p + total, &size);
    if (kind != 'u' && kind != 'U') return 0;
    bool clean = size == 1;
    total += size;
    u32 digits = kind == 'u' ? 4 : 8;
    u32 value = 0;
    for (u32 i = 0; i < digits; ++i) {
        char c = peek(p + total, &size);
        u32 d = 0;
        if (c >= '0' && c <= '9') d = static_cast<u32>(c - '0');
        else if (c >= 'a' && c <= 'f') d = static_cast<u32>(c - 'a') + 10;
        else if (c >= 'A' && c <= 'F') d = static_cast<u32>(c - 'A') + 10;
        else return 0;
        if (size != 1) clean = false;
        total += size;
        value = value << 4 | d;
    }
    if (value < 0xA0 || value > 0x10FFFF || !is_identifier_code_point(value)) return 0;
    *plain = clean;
    return total;
}

// A UCN or a UTF-8 identifier character at the cursor, if there is one.
static bool eat_extended_identifier_char(Cursor* c) {
    u32 n = 0;
    bool plain = true;
    if (*c->p == '\\') {
        n = identifier_ucn(c->p, &plain);
        if (n != 0 && !plain) c->flags |= kTokNeedsCleaning;
    } else if (static_cast<u8>(*c->p) >= 0x80) {
        u32 cp = 0;
        n = utf8_decode(c->p, &cp);
        if (n && !is_identifier_code_point(cp)) n = 0;
    }
    c->p += n;
    return n != 0;
}

static void lex_identifier_continue(Cursor* c) {
    for (;;) {
        while (is_id_continue(*c->p) || *c->p == '$') ++c->p;  // the common run, no splices
        u32 size = 0;
        char ch = peek(c->p, &size);
        if (size != 1 && (is_id_continue(ch) || ch == '$')) {
            consume(c, size);
            continue;
        }
        if (!eat_extended_identifier_char(c)) return;
    }
}

static bool is_hex_literal(const char* start) {
    u32 size = 0;
    if (peek(start, &size) != '0') return false;
    char x = peek(start + size, &size);
    return x == 'x' || x == 'X';
}

// The cursor is past the first character of the number, which starts at `start`.
static void lex_number(Cursor* c, const char* start) {
    for (;;) {
        u32 size = 0;
        char ch = peek(c->p, &size);
        char prev = 0;
        while (is_id_continue(ch) || ch == '.') {
            consume(c, size);
            prev = ch;
            ch = peek(c->p, &size);
        }
        if (ch == '-' || ch == '+') {
            // 1e+12. With Microsoft extensions 0x1234567e+1 is three tokens, as in MSVC.
            if ((prev == 'e' || prev == 'E') && !is_hex_literal(start)) {
                consume(c, size);
                continue;
            }
            if ((prev == 'p' || prev == 'P') && is_hex_literal(start)) {  // 0x1p-3
                consume(c, size);
                continue;
            }
            return;
        }
        if (ch == '\'') {  // digit separator: only between two characters of the number
            u32 next_size = 0;
            if (is_id_continue(peek(c->p + size, &next_size))) {
                consume(c, size);
                consume(c, next_size);
                continue;
            }
            return;
        }
        if (!eat_extended_identifier_char(c)) return;
    }
}

// After the closing quote of a character or string literal: a ud-suffix belongs to the token.
// A suffix that does not start with '_' counts only if it is one of the standard library's, as clang has it; otherwise "x"FOO would
// swallow the macro name. (All of them, also those of numbers alone: <chrono>'s `operator""min` where <windows.h> made min a macro.)
static bool standard_ud_suffix(Str suffix) {
    static constexpr const char* kSuffixes[] = {"s", "sv", "h", "min", "ms", "us", "ns", "i", "il", "if"};
    for (const char* one : kSuffixes) {
        if (str_eq(suffix, Str{one, std::strlen(one)})) return true;
    }
    return false;
}

static void lex_ud_suffix(Cursor* c) {
    u32 size = 0;
    char ch = peek(c->p, &size);
    if (!is_id_start(ch)) {
        if (!eat_extended_identifier_char(c)) return;
    } else {
        if (ch != '_') {
            char suffix[3] = {ch, 0, 0};
            u32 chars = 1;
            u32 consumed = size;
            for (;;) {
                u32 next_size = 0;
                char next = peek(c->p + consumed, &next_size);
                if (!is_id_continue(next)) break;
                if (chars == 3) return;
                suffix[chars++] = next;
                consumed += next_size;
            }
            if (!standard_ud_suffix(Str{suffix, chars})) return;
        }
        consume(c, size);
    }
    c->flags |= kTokHasUdSuffix;
    for (;;) {
        ch = peek(c->p, &size);
        if (is_id_continue(ch)) consume(c, size);
        else if (!eat_extended_identifier_char(c)) return;
    }
}

// The cursor is past the opening quote. Returns `kind`, or Unknown for a literal that runs into
// the end of its line or of the file; that token stops before the line end.
static Tok lex_quoted(Cursor* c, char quote, Tok kind) {
    char ch = advance(c);
    if (quote == '\'' && ch == '\'') return Tok::Unknown;  // '' is not a character constant
    while (ch != quote) {
        if (ch == '\\') ch = advance(c);  // whatever is escaped, a quote included
        if (ch == '\n' || ch == '\r' || (ch == 0 && c->p - 1 == c->end)) {
            --c->p;
            return Tok::Unknown;
        }
        ch = advance(c);
    }
    lex_ud_suffix(c);
    return kind;
}

// The cursor is past the R". Nothing inside a raw string is spliced or escaped.
static Tok lex_raw_string(Cursor* c, Tok kind) {
    const char* p = c->p;
    u32 delim_len = 0;
    while (delim_len != 16 && is_raw_delim(p[delim_len])) ++delim_len;
    if (p[delim_len] != '(') {
        // Not a raw string after all. Like clang, give up at the next quote.
        for (;;) {
            char ch = *p++;
            if (ch == '"') break;
            if (ch == 0 && p - 1 == c->end) {
                --p;
                break;
            }
        }
        c->p = p;
        return Tok::Unknown;
    }
    const char* delim = p;
    p += delim_len + 1;
    for (;;) {
        char ch = *p++;
        if (ch == ')') {
            // Compared one character at a time: a mismatch must stop before the text's end.
            u32 same = 0;
            while (same != delim_len && p[same] == delim[same]) ++same;
            if (same == delim_len && p[delim_len] == '"') {
                p += delim_len + 1;
                break;
            }
        } else if (ch == 0 && p - 1 == c->end) {
            c->p = p - 1;
            return Tok::Unknown;
        }
    }
    c->p = p;
    lex_ud_suffix(c);
    return kind;
}

// `p` is past the first white-space character. Skips the rest of the run and updates the flags
// the next token will carry.
static const char* skip_whitespace(const char* p, u8* pending) {
    bool saw_newline = is_vspace(p[-1]);
    for (;;) {
        while (is_hspace(*p)) ++p;
        if (!is_vspace(*p)) break;
        saw_newline = true;
        ++p;
    }
    if (is_vspace(p[-1])) *pending &= static_cast<u8>(~kTokLeadingSpace);
    else *pending |= kTokLeadingSpace;
    if (saw_newline) *pending |= kTokStartOfLine;
    return p;
}

static void note_comment(CommentWarnings* comments, u32 at) {
    if (comments->count < 64) comments->at[comments->count++] = at;
}

// `p` is past the //. Returns the line end that finishes the comment, or the end of the text. A
// backslash-newline continues the comment on the next line.
static const char* skip_line_comment(const char* p, const char* begin, const char* end, CommentWarnings* comments) {
    bool told = false;
    for (;;) {
        while (*p != '\n' && *p != '\r' && !(*p == 0 && p == end)) ++p;
        if (p == end) return p;
        const char* before = p - 1;
        while (is_hspace(*before)) --before;  // stops at the comment's own slash at the latest
        if (*before != '\\') return p;
        ++p;
        if ((*p == '\n' || *p == '\r') && *p != p[-1]) ++p;
        if (comments != nullptr && !told) {
            const char* next = p;
            while (is_hspace(*next)) ++next;
            if (next[0] != '/' || next[1] != '/') {
                told = true;
                note_comment(comments, static_cast<u32>(before - begin) | kCommentGoesOn);
            }
        }
    }
}

// `p` is past the /*. Returns the position after the closing */, or the end of the text.
static const char* skip_block_comment(const char* p, const char* begin, const char* end, CommentWarnings* comments) {
    const char* inside = p;
    for (;;) {
        while (*p != '*' && !(*p == 0 && p == end)) ++p;
        if (p == end) return p;
        // ("/*/" closes the comment, and is not told.)
        if (p > inside && p[-1] == '/' && p[1] != '/' && comments != nullptr) note_comment(comments, static_cast<u32>(p - 1 - begin));
        ++p;
        if (*p == '/') return p + 1;
    }
}

// The start of the line after the first one at or after `from` that begins with `marker`; null if none does.
static const char* past_marker_line(const char* from, const char* end, const char* marker, u64 length) {
    for (const char* p = from; p + length <= end; ++p) {
        if (memcmp(p, marker, length) != 0 || (p != from && p[-1] != '\n')) continue;
        while (p != end && *p != '\n' && *p != '\r') ++p;
        return p;
    }
    return nullptr;
}

// What a merge left at `p`, the start of a line, as clang takes it: the marker "<<<<<<<" (Perforce's ">>>> ") is told,
// and the first side kept; from "=======" (or "|||||||"; Perforce's "====") to the closing marker all is left out. Returns
// where to go on, or null where `p` is no such marker. `open` is 1 or 2 between a marker of git's or Perforce's and its end.
static const char* past_conflict_marker(const char* p, const char* begin, const char* end, u32* open, CommentWarnings* comments) {
    if (end - p < 5) return nullptr;
    const bool git = memcmp(p, "<<<<<<<", end - p < 7 ? 5 : 7) == 0 && end - p >= 7;
    const bool perforce = memcmp(p, ">>>> ", 5) == 0;
    if (*open == 0 && (git || perforce)) {
        if (past_marker_line(p + 5, end, git ? ">>>>>>>" : "<<<<\n", git ? 7 : 5) == nullptr) return nullptr;
        if (comments->count == 64) --comments->count;
        note_comment(comments, static_cast<u32>(p - begin) | kCommentConflict);
        *open = git ? 1 : 2;
        while (p != end && *p != '\n' && *p != '\r') ++p;
        return p;
    }
    const bool middle = (*open == 1 && end - p >= 7 && (memcmp(p, "=======", 7) == 0 || memcmp(p, "|||||||", 7) == 0)) || (*open == 2 && memcmp(p, "====", 4) == 0);
    if (!middle) return nullptr;
    const char* past = past_marker_line(p, end, *open == 1 ? ">>>>>>>" : "<<<<\n", *open == 1 ? 7 : 5);
    *open = 0;
    return past;
}

// ---- the lexer ----------------------------------------------------------------------------

// A quote at `quote` that nothing closes: told, save in the words of "#error", "#warning", "#pragma mark" and "#pragma region",
// which are not read as tokens.
static void note_open_quote(CommentWarnings* comments, const char* begin, const char* quote) {
    const char* line = quote;
    while (line != begin && line[-1] != '\n') --line;
    while (is_space(*line) && *line != '\n') ++line;
    if (*line == '#') {
        ++line;
        while (*line == ' ' || *line == '\t') ++line;
        if (strncmp(line, "error", 5) == 0 || strncmp(line, "warning", 7) == 0) return;
        if (strncmp(line, "pragma", 6) == 0) {
            line += 6;
            while (*line == ' ' || *line == '\t') ++line;
            if (strncmp(line, "mark", 4) == 0 || strncmp(line, "region", 6) == 0 || strncmp(line, "endregion", 9) == 0) return;
        }
    }
    note_comment(comments, static_cast<u32>(quote - begin) | kCommentNoQuote);
}

// "\ " at the end of a line splices it all the same, which is told. The marks stay in the order of their places.
static void note_spaced_splices(CommentWarnings* comments, const char* begin, const char* end, const Array<Token>* tokens) {
    for (const char* p = begin; (p = static_cast<const char*>(memchr(p, '\\', static_cast<size_t>(end - p)))) != nullptr; ++p) {
        const char* after = p + 1;
        while (*after == ' ' || *after == '\t') ++after;
        if (after == p + 1 || (*after != '\n' && *after != '\r') || comments->count == 64) continue;
        const u32 at = static_cast<u32>(p - begin);
        // (Nothing in a raw string is spliced: the last token that begins before `at`, if it holds it and is one.)
        u32 low = 0, high = tokens->count;
        while (low != high) {
            const u32 middle = (low + high) / 2;
            if (tokens->data[middle].offset <= at) low = middle + 1;
            else high = middle;
        }
        if (low != 0 && at < tokens->data[low - 1].offset + tokens->data[low - 1].length) {
            const char* token = begin + tokens->data[low - 1].offset;
            const char* quote = static_cast<const char*>(memchr(token, '"', static_cast<size_t>(p - token)));
            if (quote != nullptr && quote != token && quote[-1] == 'R') continue;
        }
        // (Nor is it told in a block comment: whether one is open there, from the end of the token before.)
        const char* from = low != 0 ? begin + tokens->data[low - 1].offset + tokens->data[low - 1].length : begin;
        bool in_block = false;
        while (from < p && !in_block) {
            if (from[0] != '/' || (from[1] != '/' && from[1] != '*')) {
                ++from;
                continue;
            }
            if (from[1] == '/') {
                from = static_cast<const char*>(memchr(from, '\n', static_cast<size_t>(end - from)));
                if (from == nullptr) break;
                continue;
            }
            const char* close = strstr(from + 2, "*/");
            in_block = close == nullptr || close > p;
            if (!in_block) from = close + 2;
        }
        if (in_block) continue;
        u32 i = comments->count++;
        for (; i != 0 && (comments->at[i - 1] & ~kCommentMarks) > at; --i) comments->at[i] = comments->at[i - 1];
        comments->at[i] = at | kCommentSpaceAfterBackslash;
    }
}

void lex_file(Array<Token>* out, Str text, CommentWarnings* comments) {
    UC_CHECK(text.len < 0xFFFFFFFFull);
    UC_CHECK(text.data[text.len] == 0);
    const char* begin = text.data;
    const char* end = begin + text.len;

    Cursor c = {};
    c.p = begin;
    c.end = end;
    if (text.len >= 3 && memcmp(begin, "\xEF\xBB\xBF", 3) == 0) c.p += 3;  // UTF-8 byte order mark

    // Flags gathered from white space and comments for the next token.
    u8 pending = kTokStartOfLine;
    u32 conflict = 0;

    for (;;) {
        const char* start = c.p;
        c.flags = pending;
        if ((pending & kTokStartOfLine) && comments != nullptr && (*start == '<' || *start == '=' || *start == '>' || *start == '|') && (start == begin || start[-1] == '\n')) {
            if (const char* next = past_conflict_marker(start, begin, end, &conflict, comments)) {
                c.p = next;
                continue;
            }
        }
        char ch = advance(&c);
        Tok kind = Tok::Unknown;
        u32 size = 0;

        switch (ch) {
        case 0:
            if (c.p - 1 == end) goto end_of_file;
            pending |= kTokLeadingSpace;  // a NUL inside the file is white space
            c.p = skip_whitespace(c.p, &pending);
            continue;
        case 26:  // ^Z ends the file, as in MSVC
            goto end_of_file;

        case '\n':
        case '\r':
            pending &= static_cast<u8>(~kTokLeadingSpace);
            c.p = skip_whitespace(c.p, &pending);
            continue;
        case ' ':
        case '\t':
        case '\f':
        case '\v':
            pending |= kTokLeadingSpace;
            c.p = skip_whitespace(c.p, &pending);
            continue;

        case '0': case '1': case '2': case '3': case '4':
        case '5': case '6': case '7': case '8': case '9':
            lex_number(&c, start);
            kind = Tok::Number;
            break;

        case 'u': {
            char next = peek(c.p, &size);
            if (next == '"') {
                consume(&c, size);
                kind = lex_quoted(&c, '"', Tok::Utf16StringLiteral);
                break;
            }
            if (next == '\'') {
                consume(&c, size);
                kind = lex_quoted(&c, '\'', Tok::Utf16CharConstant);
                break;
            }
            u32 size2 = 0;
            // Looked at only behind an R or an 8, so never past the text's terminating zero.
            char next2 = next == 'R' || next == '8' ? peek(c.p + size, &size2) : 0;
            if (next == 'R' && next2 == '"') {
                consume(&c, size);
                consume(&c, size2);
                kind = lex_raw_string(&c, Tok::Utf16StringLiteral);
                break;
            }
            if (next == '8') {
                if (next2 == '"') {
                    consume(&c, size);
                    consume(&c, size2);
                    kind = lex_quoted(&c, '"', Tok::Utf8StringLiteral);
                    break;
                }
                if (next2 == '\'') {
                    consume(&c, size);
                    consume(&c, size2);
                    kind = lex_quoted(&c, '\'', Tok::Utf8CharConstant);
                    break;
                }
                u32 size3 = 0;
                if (next2 == 'R' && peek(c.p + size + size2, &size3) == '"') {
                    consume(&c, size);
                    consume(&c, size2);
                    consume(&c, size3);
                    kind = lex_raw_string(&c, Tok::Utf8StringLiteral);
                    break;
                }
            }
            lex_identifier_continue(&c);
            kind = Tok::Identifier;
            break;
        }
        case 'U':
        case 'L': {
            bool wide = ch == 'L';
            char next = peek(c.p, &size);
            if (next == '"') {
                consume(&c, size);
                kind = lex_quoted(&c, '"', wide ? Tok::WideStringLiteral : Tok::Utf32StringLiteral);
                break;
            }
            if (next == '\'') {
                consume(&c, size);
                kind = lex_quoted(&c, '\'', wide ? Tok::WideCharConstant : Tok::Utf32CharConstant);
                break;
            }
            u32 size2 = 0;
            if (next == 'R' && peek(c.p + size, &size2) == '"') {
                consume(&c, size);
                consume(&c, size2);
                kind = lex_raw_string(&c, wide ? Tok::WideStringLiteral : Tok::Utf32StringLiteral);
                break;
            }
            lex_identifier_continue(&c);
            kind = Tok::Identifier;
            break;
        }
        case 'R':
            if (peek(c.p, &size) == '"') {
                consume(&c, size);
                kind = lex_raw_string(&c, Tok::StringLiteral);
                break;
            }
            lex_identifier_continue(&c);
            kind = Tok::Identifier;
            break;

        case 'A': case 'B': case 'C': case 'D': case 'E': case 'F': case 'G': case 'H': case 'I':
        case 'J': case 'K': case 'M': case 'N': case 'O': case 'P': case 'Q': case 'S': case 'T':
        case 'V': case 'W': case 'X': case 'Y': case 'Z':
        case 'a': case 'b': case 'c': case 'd': case 'e': case 'f': case 'g': case 'h': case 'i':
        case 'j': case 'k': case 'l': case 'm': case 'n': case 'o': case 'p': case 'q': case 'r':
        case 's': case 't': case 'v': case 'w': case 'x': case 'y': case 'z':
        case '_': case '$':
            lex_identifier_continue(&c);
            kind = Tok::Identifier;
            break;

        case '\'':
            kind = lex_quoted(&c, '\'', Tok::CharConstant);
            if (kind == Tok::Unknown && comments != nullptr && start[1] != '\'') note_open_quote(comments, begin, start);
            break;
        case '"':
            kind = lex_quoted(&c, '"', Tok::StringLiteral);
            if (kind == Tok::Unknown && comments != nullptr) note_open_quote(comments, begin, start);
            break;

        case '?': kind = Tok::Question; break;
        case '[': kind = Tok::LSquare; break;
        case ']': kind = Tok::RSquare; break;
        case '(': kind = Tok::LParen; break;
        case ')': kind = Tok::RParen; break;
        case '{': kind = Tok::LBrace; break;
        case '}': kind = Tok::RBrace; break;
        case '~': kind = Tok::Tilde; break;
        case ';': kind = Tok::Semi; break;
        case ',': kind = Tok::Comma; break;

        case '.': {
            char next = peek(c.p, &size);
            if (is_digit(next)) {
                consume(&c, size);
                lex_number(&c, start);
                kind = Tok::Number;
            } else if (next == '*') {
                consume(&c, size);
                kind = Tok::PeriodStar;
            } else {
                u32 size2 = 0;
                if (next == '.' && peek(c.p + size, &size2) == '.') {
                    consume(&c, size);
                    consume(&c, size2);
                    kind = Tok::Ellipsis;
                } else {
                    kind = Tok::Period;
                }
            }
            break;
        }
        case '&':
            kind = eat(&c, '&') ? Tok::AmpAmp : eat(&c, '=') ? Tok::AmpEqual : Tok::Amp;
            break;
        case '*':
            kind = eat(&c, '=') ? Tok::StarEqual : Tok::Star;
            break;
        case '+':
            kind = eat(&c, '+') ? Tok::PlusPlus : eat(&c, '=') ? Tok::PlusEqual : Tok::Plus;
            break;
        case '-':
            if (eat(&c, '-')) kind = Tok::MinusMinus;
            else if (eat(&c, '>')) kind = eat(&c, '*') ? Tok::ArrowStar : Tok::Arrow;
            else kind = eat(&c, '=') ? Tok::MinusEqual : Tok::Minus;
            break;
        case '!':
            kind = eat(&c, '=') ? Tok::ExclaimEqual : Tok::Exclaim;
            break;
        case '/': {
            char next = peek(c.p, &size);
            if (next == '/') {
                const char* stop = skip_line_comment(c.p + size, begin, end, comments);
                if (stop != end) {
                    // The comment ends its line: the next token starts one.
                    pending |= kTokStartOfLine;
                    pending &= static_cast<u8>(~kTokLeadingSpace);
                    ++stop;
                }
                c.p = stop;
                continue;
            }
            if (next == '*') {
                const char* body = c.p + size;
                c.p = skip_block_comment(body, begin, end, comments);
                // (One that the file ends in is an error, which the preprocessor says.)
                if (comments != nullptr && c.p == end && !(end - body >= 2 && end[-2] == '*' && end[-1] == '/')) {
                    if (comments->count == 64) --comments->count;
                    note_comment(comments, static_cast<u32>(body - 2 - begin) | kCommentOpen);
                }
                pending |= kTokLeadingSpace;
                continue;
            }
            kind = eat(&c, '=') ? Tok::SlashEqual : Tok::Slash;
            break;
        }
        case '%':
            if (eat(&c, '=')) kind = Tok::PercentEqual;
            else if (eat(&c, '>')) kind = Tok::RBrace;  // digraph
            else if (eat(&c, ':')) {                    // %: is #
                u32 size2 = 0;
                char next = peek(c.p, &size);
                if (next == '%' && peek(c.p + size, &size2) == ':') {
                    consume(&c, size);
                    consume(&c, size2);
                    kind = Tok::HashHash;
                } else if (next == '@') {
                    consume(&c, size);
                    kind = Tok::HashAt;
                } else {
                    kind = Tok::Hash;
                }
            } else {
                kind = Tok::Percent;
            }
            break;
        case '<': {
            char next = peek(c.p, &size);
            u32 size2 = 0;
            if (next == '<') {
                consume(&c, size);
                kind = eat(&c, '=') ? Tok::LessLessEqual : Tok::LessLess;
            } else if (next == '=') {
                consume(&c, size);
                kind = eat(&c, '>') ? Tok::Spaceship : Tok::LessEqual;
            } else if (next == ':') {
                // <: is [, except that <:: not followed by : or > is < then :: (so a<::b> works).
                if (peek(c.p + size, &size2) == ':') {
                    u32 size3 = 0;
                    char after = peek(c.p + size + size2, &size3);
                    if (after != ':' && after != '>') {
                        kind = Tok::Less;
                        break;
                    }
                }
                consume(&c, size);
                kind = Tok::LSquare;
            } else if (next == '%') {
                consume(&c, size);
                kind = Tok::LBrace;
            } else {
                kind = Tok::Less;
            }
            break;
        }
        case '>':
            if (eat(&c, '=')) kind = Tok::GreaterEqual;
            else if (eat(&c, '>')) kind = eat(&c, '=') ? Tok::GreaterGreaterEqual : Tok::GreaterGreater;
            else kind = Tok::Greater;
            break;
        case '^':
            kind = eat(&c, '=') ? Tok::CaretEqual : Tok::Caret;
            break;
        case '|':
            kind = eat(&c, '=') ? Tok::PipeEqual : eat(&c, '|') ? Tok::PipePipe : Tok::Pipe;
            break;
        case ':':
            kind = eat(&c, '>') ? Tok::RSquare : eat(&c, ':') ? Tok::ColonColon : Tok::Colon;
            break;
        case '=':
            kind = eat(&c, '=') ? Tok::EqualEqual : Tok::Equal;
            break;
        case '#':
            kind = eat(&c, '#') ? Tok::HashHash : eat(&c, '@') ? Tok::HashAt : Tok::Hash;
            break;

        case '\\': {
            // Only a UCN that names an identifier character starts a token here.
            bool plain = true;
            u32 ucn = identifier_ucn(c.p - 1, &plain);
            if (ucn) {
                if (!plain) c.flags |= kTokNeedsCleaning;
                c.p += ucn - 1;
                lex_identifier_continue(&c);
                kind = Tok::Identifier;
            }
            break;
        }

        default:
            if (static_cast<u8>(ch) >= 0x80) {
                u32 cp = 0;
                u32 n = utf8_decode(c.p - 1, &cp);
                if (n == 0) break;  // one stray byte
                c.p += n - 1;
                if (is_unicode_space(cp)) {
                    pending |= kTokLeadingSpace;
                    c.p = skip_whitespace(c.p, &pending);
                    continue;
                }
                if (is_identifier_code_point(cp)) {
                    lex_identifier_continue(&c);
                    kind = Tok::Identifier;
                }
            }
            break;
        }

        Token* token = out->push_n(1);
        token->offset = static_cast<u32>(start - begin);
        token->length = static_cast<u32>(c.p - start);
        token->kind = kind;
        token->flags = c.flags;
        token->reserved = 0;
        pending = 0;
    }

end_of_file:
    Token* token = out->push_n(1);
    token->offset = static_cast<u32>(text.len);
    token->length = 0;
    token->kind = Tok::Eof;
    token->flags = pending;
    token->reserved = 0;
    if (comments != nullptr) note_spaced_splices(comments, begin, end, out);
}

u32 token_spelling(char* out, Str text, Token token) {
    const char* p = text.data + token.offset;
    const char* end = p + token.length;
    u32 length = 0;
    u32 size = 0;
    if (token.kind >= Tok::StringLiteral && token.kind <= Tok::Utf32StringLiteral) {
        // The prefix and the opening quote, then a raw string's body as it is.
        while (p < end) {
            out[length++] = peek(p, &size);
            p += size;
            if (out[length - 1] == '"') break;
        }
        if (length >= 2 && out[length - 2] == 'R') {
            const char* raw_end = end;
            do --raw_end;
            while (*raw_end != '"');
            ++raw_end;
            if (raw_end > p) {
                memcpy(out + length, p, static_cast<u64>(raw_end - p));
                length += static_cast<u32>(raw_end - p);
                p = raw_end;
            }
        }
    }
    while (p < end) {
        out[length++] = peek(p, &size);
        p += size;
    }
    return length;
}

static const char* const kTokNames[] = {
    "none", "eof", "unknown", "raw_identifier", "numeric_constant",
    "char_constant", "wide_char_constant", "utf8_char_constant", "utf16_char_constant", "utf32_char_constant",
    "string_literal", "wide_string_literal", "utf8_string_literal", "utf16_string_literal", "utf32_string_literal",
    "l_square", "r_square", "l_paren", "r_paren", "l_brace", "r_brace", "period", "ellipsis",
    "amp", "ampamp", "ampequal", "star", "starequal", "plus", "plusplus", "plusequal",
    "minus", "arrow", "minusminus", "minusequal", "tilde", "exclaim", "exclaimequal",
    "slash", "slashequal", "percent", "percentequal",
    "less", "lessless", "lessequal", "lesslessequal", "spaceship",
    "greater", "greatergreater", "greaterequal", "greatergreaterequal",
    "caret", "caretequal", "pipe", "pipepipe", "pipeequal", "question", "colon", "semi",
    "equal", "equalequal", "comma", "hash", "hashhash", "hashat", "periodstar", "arrowstar", "coloncolon",
    "macro_param", "va_opt", "paste_op", "arg_end", "eod", "pragma_begin", "pragma_end",
};
static_assert(sizeof(kTokNames) / sizeof(kTokNames[0]) == static_cast<usize>(Tok::Count));

const char* tok_name(Tok kind) {
    return kind < Tok::Count ? kTokNames[static_cast<u8>(kind)] : "invalid";
}

bool read_braced_escape(char letter, const char* text, u64 end, u64* at, u32* value) {
    if (letter == 'N') {
        u64 close = *at + 1;
        while (close < end && text[close] != '}') ++close;
        if (close >= end || !character_named(text + *at + 1, close - *at - 1, value)) return false;
        *at = close + 1;
        return true;
    }
    if (letter != 'x' && letter != 'u' && letter != 'o') return false;
    const u32 radix = letter == 'o' ? 8 : 16;
    u64 result = 0;
    u64 i = *at + 1;
    const u64 first = i;
    for (; i < end && text[i] != '}'; ++i) {
        const char c = text[i];
        const u32 digit = c >= '0' && c <= '9' ? static_cast<u32>(c - '0') : c >= 'a' && c <= 'f' ? static_cast<u32>(c - 'a' + 10) : c >= 'A' && c <= 'F' ? static_cast<u32>(c - 'A' + 10) : 99u;
        if (digit >= radix) return false;
        result = result * radix + digit;
        if (result > 0xFFFFFFFFu) return false;
    }
    if (i == first || i >= end) return false;
    *at = i + 1;
    *value = static_cast<u32>(result);
    return true;
}

}  // namespace uc
