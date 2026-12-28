#include "exec/json.h"

namespace uc::exec {

static bool fail(JsonReader* r, const char* message) {
    if (!r->error) r->error = message;
    return false;
}

static void skip_space(JsonReader* r) {
    const char* at = r->at;
    while (at < r->end && (*at == ' ' || *at == '\n' || *at == '\r' || *at == '\t')) ++at;
    r->at = at;
}

// Skips whitespace and returns the next character without consuming it, or 0 at the end.
static char peek(JsonReader* r) {
    skip_space(r);
    return r->at < r->end ? *r->at : '\0';
}

void json_begin(JsonReader* r, Str text) {
    r->begin = text.data;
    r->at = text.data;
    r->end = text.data + text.len;
    r->error = nullptr;
    r->first = false;
    if (text.len >= 3 && static_cast<u8>(text.data[0]) == 0xEF && static_cast<u8>(text.data[1]) == 0xBB &&
        static_cast<u8>(text.data[2]) == 0xBF)
        r->at += 3;
}

static bool enter(JsonReader* r, char open, const char* message) {
    if (r->error) return false;
    if (peek(r) != open) return fail(r, message);
    ++r->at;
    r->first = true;
    return true;
}

bool json_object_begin(JsonReader* r) { return enter(r, '{', "expected an object"); }
bool json_array_begin(JsonReader* r) { return enter(r, '[', "expected an array"); }

// Common to both containers: consumes the closing character, or the comma before the next
// element. Returns true if an element follows.
static bool advance(JsonReader* r, char close) {
    if (r->error) return false;
    char c = peek(r);
    bool first = r->first;
    r->first = false;
    if (c == close) {
        ++r->at;
        return false;
    }
    if (first) return c != '\0' || fail(r, "unexpected end of text");
    if (c != ',') return fail(r, "expected ',' or the end of the container");
    ++r->at;
    return true;
}

bool json_array_next(JsonReader* r) { return advance(r, ']'); }

bool json_object_next(JsonReader* r, Arena* arena, Str* key) {
    if (!advance(r, '}')) return false;
    if (!json_string(r, arena, key)) return false;
    if (peek(r) != ':') return fail(r, "expected ':' after a key");
    ++r->at;
    return true;
}

static i32 hex_digit(char c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return -1;
}

// Reads the four hex digits of a \u escape at `at`. Returns -1 if they are not all there.
static i32 read_hex4(const char* at, const char* end) {
    if (end - at < 4) return -1;
    i32 value = 0;
    for (u32 i = 0; i < 4; ++i) {
        i32 digit = hex_digit(at[i]);
        if (digit < 0) return -1;
        value = value * 16 + digit;
    }
    return value;
}

static char* put_utf8(char* out, u32 code) {
    if (code < 0x80) {
        *out++ = static_cast<char>(code);
    } else if (code < 0x800) {
        *out++ = static_cast<char>(0xC0 | (code >> 6));
        *out++ = static_cast<char>(0x80 | (code & 0x3F));
    } else if (code < 0x10000) {
        *out++ = static_cast<char>(0xE0 | (code >> 12));
        *out++ = static_cast<char>(0x80 | ((code >> 6) & 0x3F));
        *out++ = static_cast<char>(0x80 | (code & 0x3F));
    } else {
        *out++ = static_cast<char>(0xF0 | (code >> 18));
        *out++ = static_cast<char>(0x80 | ((code >> 12) & 0x3F));
        *out++ = static_cast<char>(0x80 | ((code >> 6) & 0x3F));
        *out++ = static_cast<char>(0x80 | (code & 0x3F));
    }
    return out;
}

bool json_string(JsonReader* r, Arena* arena, Str* out) {
    if (r->error) return false;
    if (peek(r) != '"') return fail(r, "expected a string");
    const char* start = r->at + 1;
    const char* at = start;
    bool escapes = false;
    while (at < r->end && *at != '"') {
        if (*at == '\\') {
            escapes = true;
            ++at;  // whatever follows cannot end the string
            if (at == r->end) break;
        }
        ++at;
    }
    if (at >= r->end) {
        r->at = r->end;
        return fail(r, "unterminated string");
    }
    const char* close = at;
    if (!escapes) {
        *out = Str{start, static_cast<u64>(close - start)};
        r->at = close + 1;
        return true;
    }

    // An unescaped string is never longer than its escaped form.
    char* text = push_array<char>(arena, static_cast<u64>(close - start));
    char* to = text;
    for (at = start; at < close;) {
        char c = *at++;
        if (c != '\\') {
            *to++ = c;
            continue;
        }
        char e = *at++;
        switch (e) {
            case '"': *to++ = '"'; break;
            case '\\': *to++ = '\\'; break;
            case '/': *to++ = '/'; break;
            case 'b': *to++ = '\b'; break;
            case 'f': *to++ = '\f'; break;
            case 'n': *to++ = '\n'; break;
            case 'r': *to++ = '\r'; break;
            case 't': *to++ = '\t'; break;
            case 'u': {
                i32 code = read_hex4(at, close);
                if (code < 0) {
                    r->at = at;
                    return fail(r, "bad \\u escape");
                }
                at += 4;
                u32 scalar = static_cast<u32>(code);
                // A high surrogate followed by an escaped low surrogate is one character.
                if (scalar >= 0xD800 && scalar < 0xDC00 && close - at >= 6 && at[0] == '\\' && at[1] == 'u') {
                    i32 low = read_hex4(at + 2, close);
                    if (low >= 0xDC00 && low < 0xE000) {
                        scalar = 0x10000 + ((scalar - 0xD800) << 10) + (static_cast<u32>(low) - 0xDC00);
                        at += 6;
                    }
                }
                if (scalar >= 0xD800 && scalar < 0xE000) scalar = 0xFFFD;  // a lone surrogate
                to = put_utf8(to, scalar);
                break;
            }
            default:
                r->at = at - 1;
                return fail(r, "unknown escape in a string");
        }
    }
    *out = Str{text, static_cast<u64>(to - text)};
    r->at = close + 1;
    return true;
}

bool json_number(JsonReader* r, double* out) {
    if (r->error) return false;
    char c = peek(r);
    const char* at = r->at;
    bool negative = false;
    if (c == '-') {
        negative = true;
        ++at;
    }
    if (at >= r->end || *at < '0' || *at > '9') return fail(r, "expected a number");
    double value = 0;
    while (at < r->end && *at >= '0' && *at <= '9') value = value * 10 + (*at++ - '0');
    if (at < r->end && *at == '.') {
        ++at;
        double scale = 0.1;
        while (at < r->end && *at >= '0' && *at <= '9') {
            value += (*at++ - '0') * scale;
            scale *= 0.1;
        }
    }
    if (at < r->end && (*at == 'e' || *at == 'E')) {
        ++at;
        bool negative_exponent = false;
        if (at < r->end && (*at == '+' || *at == '-')) negative_exponent = *at++ == '-';
        u32 exponent = 0;
        while (at < r->end && *at >= '0' && *at <= '9') {
            if (exponent < 400) exponent = exponent * 10 + static_cast<u32>(*at - '0');
            ++at;
        }
        for (u32 i = 0; i < exponent; ++i) value = negative_exponent ? value / 10 : value * 10;
    }
    *out = negative ? -value : value;
    r->at = at;
    return true;
}

static bool match_word(JsonReader* r, Str word) {
    if (static_cast<u64>(r->end - r->at) < word.len || std::memcmp(r->at, word.data, word.len) != 0) return false;
    r->at += word.len;
    return true;
}

bool json_bool(JsonReader* r, bool* out) {
    if (r->error) return false;
    char c = peek(r);
    if (c == 't' && match_word(r, str_lit("true"))) {
        *out = true;
        return true;
    }
    if (c == 'f' && match_word(r, str_lit("false"))) {
        *out = false;
        return true;
    }
    return fail(r, "expected true or false");
}

bool json_is_string(JsonReader* r) { return !r->error && peek(r) == '"'; }

bool json_null(JsonReader* r) {
    if (r->error) return false;
    return peek(r) == 'n' && match_word(r, str_lit("null"));
}

bool json_skip(JsonReader* r) {
    if (r->error) return false;
    u32 depth = 0;
    do {
        char c = peek(r);
        if (c == '\0') return fail(r, "unexpected end of text");
        if (c == '"') {
            const char* at = r->at + 1;
            while (at < r->end && *at != '"') at += (*at == '\\' && at + 1 < r->end) ? 2 : 1;
            if (at >= r->end) {
                r->at = r->end;
                return fail(r, "unterminated string");
            }
            r->at = at + 1;
        } else if (c == '{' || c == '[') {
            ++depth;
            ++r->at;
        } else if (c == '}' || c == ']') {
            if (depth == 0) return fail(r, "expected a value");
            --depth;
            ++r->at;
        } else if (c == ',' || c == ':') {
            if (depth == 0) return fail(r, "expected a value");
            ++r->at;
        } else {
            // A number, true, false or null: runs to the next structural character.
            const char* at = r->at;
            while (at < r->end && *at != ',' && *at != '}' && *at != ']' && *at != ':' && *at != ' ' && *at != '\n' &&
                   *at != '\r' && *at != '\t')
                ++at;
            r->at = at;
        }
    } while (depth != 0);
    r->first = false;
    return true;
}

}  // namespace uc::exec
