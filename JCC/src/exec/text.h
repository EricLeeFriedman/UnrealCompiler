// Text: builds a string in an arena, for progress lines and reports. No formatting functions of
// the C runtime are involved, so worker threads can use it after the heap is sealed.
#pragma once

#include "base/array.h"

namespace uc::exec {

struct Text {
    Array<char> chars;
};
UC_ASSERT_PLAIN_DATA(Text);

inline void text_init(Text* text, Arena* arena) { text->chars.init(arena); }
inline Str text_str(const Text* text) { return Str{text->chars.data, text->chars.count}; }

inline void put(Text* text, Str s) { text->chars.append(s.data, static_cast<u32>(s.len)); }
inline void put(Text* text, const char* s) { put(text, str_from_cstr(s)); }
inline void put_char(Text* text, char c) { text->chars.push(c); }

inline void put_u64(Text* text, u64 value) {
    char digits[20];
    u32 count = format_u64(digits, value);
    text->chars.append(digits, count);
}

inline void put_i64(Text* text, i64 value) {
    if (value < 0) put_char(text, '-');
    put_u64(text, value < 0 ? 0 - static_cast<u64>(value) : static_cast<u64>(value));
}

// Nanoseconds as seconds with three decimals: 1234567890 -> "1.234".
inline void put_seconds(Text* text, u64 ns) {
    u64 ms = ns / 1000000;
    put_u64(text, ms / 1000);
    put_char(text, '.');
    put_char(text, static_cast<char>('0' + ms / 100 % 10));
    put_char(text, static_cast<char>('0' + ms / 10 % 10));
    put_char(text, static_cast<char>('0' + ms % 10));
}

// `s` as a JSON string, quotes included. Bytes above 0x7F pass through, so UTF-8 stays UTF-8.
inline void put_json(Text* text, Str s) {
    static const char kHex[] = "0123456789abcdef";
    put_char(text, '"');
    for (u64 i = 0; i < s.len; ++i) {
        char c = s.data[i];
        if (c == '"' || c == '\\') {
            put_char(text, '\\');
            put_char(text, c);
        } else if (c == '\n') {
            put(text, "\\n");
        } else if (c == '\r') {
            put(text, "\\r");
        } else if (c == '\t') {
            put(text, "\\t");
        } else if (static_cast<u8>(c) < 0x20) {
            put(text, "\\u00");
            put_char(text, kHex[static_cast<u8>(c) >> 4]);
            put_char(text, kHex[static_cast<u8>(c) & 15]);
        } else {
            put_char(text, c);
        }
    }
    put_char(text, '"');
}

}  // namespace uc::exec
