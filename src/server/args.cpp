#include "server/args.h"

#include <cstring>

namespace uc::ucc {

// Quotes are followed only far enough to keep a quoted space inside its argument. A backslash
// before a quote is not treated as an escape, which can at worst split one argument in two.
template <typename C>
static bool next_token(const C** at, const C* end, const C** token, u64* len) {
    const C* p = *at;
    while (p < end && (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n')) ++p;
    if (p == end) return false;
    const C* start = p;
    bool quoted = false;
    while (p < end && (quoted || !(*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n'))) {
        if (*p == '"') quoted = !quoted;
        ++p;
    }
    *token = start;
    *len = static_cast<u64>(p - start);
    *at = p;
    return true;
}

template <typename C>
static bool is_create_pch(const C* token, u64 len) {
    if (len && token[0] == '"') {
        ++token;
        --len;
    }
    return len >= 3 && (token[0] == '/' || token[0] == '-') && token[1] == 'Y' && token[2] == 'c';
}

// `name` is what follows the '@' and may carry quotes.
static bool response_file_creates_pch(Arena* arena, const os_char* name, u64 len) {
    os_char* path = push_array<os_char>(arena, len + 1);
    u32 path_len = 0;
    for (u64 i = 0; i < len; ++i)
        if (name[i] != '"') path[path_len++] = name[i];
    path[path_len] = 0;

    Bytes text = {};
    if (!os_read_file(arena, {path, path_len}, &text)) return false;  // the compiler reports it
    const u8* at = text.data;
    const u8* end = text.data + text.size;
    const u8* token = nullptr;
    u64 token_len = 0;
    while (next_token(&at, end, &token, &token_len))
        if (is_create_pch(token, token_len)) return true;
    return false;
}

bool args_create_pch(Arena* arena, Bytes args) {
    const os_char* at = reinterpret_cast<const os_char*>(args.data);
    const os_char* end = at + args.size / kOsCharSize;
#ifdef _WIN32
    if (end > at) --end;  // the terminator
#endif
    while (at < end) {
        const os_char* token = at;
        u64 len = 0;
#ifdef _WIN32
        if (!next_token(&at, end, &token, &len)) break;
#else
        len = strlen(at);
        at += len + 1;
#endif
        if (is_create_pch(token, len)) return true;
        if (len > 1 && token[0] == '@' && response_file_creates_pch(arena, token + 1, len - 1)) return true;
    }
    return false;
}

Bytes args_append(Arena* arena, Bytes args, const char* arg) {
    u64 old_chars = args.size / kOsCharSize;
    u64 arg_len = strlen(arg);
    os_char* out = push_array<os_char>(arena, old_chars + arg_len + 2);
    if (args.size) memcpy(out, args.data, args.size);  // memcpy from a null pointer is undefined even for no bytes
    os_char* at = out + old_chars;
#ifdef _WIN32
    if (old_chars) --at;  // write over the terminator
    *at++ = L' ';
#endif
    for (u64 i = 0; i < arg_len; ++i) *at++ = static_cast<os_char>(arg[i]);
    *at++ = 0;
    return {reinterpret_cast<const u8*>(out), static_cast<u64>(at - out) * kOsCharSize};
}

}  // namespace uc::ucc
