#include "exec/cmdline.h"

namespace uc::exec {

static bool is_space(char c) { return c == ' ' || c == '\t' || c == '\n' || c == '\r'; }
static bool is_slash(char c) { return c == '/' || c == '\\'; }
static char lower(char c) { return (c >= 'A' && c <= 'Z') ? static_cast<char>(c + ('a' - 'A')) : c; }

// Unquotes one argument starting at `at`. Writes it to `to` unless that is null, and returns its
// length. `*stop` is where the argument ended.
static u64 unquote(const char* at, const char* end, char* to, const char** stop) {
    u64 len = 0;
    bool quoted = false;
    while (at < end) {
        char c = *at;
        if (c == '\\') {
            u32 slashes = 0;
            while (at < end && *at == '\\') {
                ++slashes;
                ++at;
            }
            u32 kept = slashes;
            bool literal_quote = false;
            if (at < end && *at == '"') {
                kept = slashes / 2;
                literal_quote = (slashes & 1) != 0;
                // With an even count the quote is left for the next round, where it toggles.
                if (literal_quote) ++at;
            }
            if (to) {
                for (u32 i = 0; i < kept; ++i) to[len + i] = '\\';
                if (literal_quote) to[len + kept] = '"';
            }
            len += kept + (literal_quote ? 1 : 0);
        } else if (c == '"') {
            quoted = !quoted;
            ++at;
        } else if (!quoted && is_space(c)) {
            break;
        } else {
            if (to) to[len] = c;
            ++len;
            ++at;
        }
    }
    *stop = at;
    return len;
}

bool args_next(ArgCursor* cursor, Arena* arena, Str* out) {
    const char* at = cursor->at;
    const char* end = cursor->end;
    while (at < end && is_space(*at)) ++at;
    if (at == end) {
        cursor->at = at;
        return false;
    }
    const char* stop = nullptr;
    u64 len = unquote(at, end, nullptr, &stop);
    char* text = push_array<char>(arena, len + 1);
    unquote(at, end, text, &stop);
    text[len] = '\0';
    cursor->at = stop;
    *out = Str{text, len};
    return true;
}

void put_arg(Text* text, Str arg) {
    if (text->chars.count != 0) put_char(text, ' ');
    bool needs_quotes = arg.len == 0;
    for (u64 i = 0; i < arg.len && !needs_quotes; ++i) needs_quotes = is_space(arg.data[i]) || arg.data[i] == '"';
    if (!needs_quotes) {
        put(text, arg);
        return;
    }
    put_char(text, '"');
    u32 slashes = 0;
    for (u64 i = 0; i < arg.len; ++i) {
        char c = arg.data[i];
        if (c == '\\') {
            ++slashes;
        } else {
            if (c == '"') {
                // Backslashes before a quote must be doubled, and the quote escaped.
                for (u32 k = 0; k < slashes + 1; ++k) put_char(text, '\\');
            }
            slashes = 0;
        }
        put_char(text, c);
    }
    // Backslashes before the closing quote must be doubled too.
    for (u32 k = 0; k < slashes; ++k) put_char(text, '\\');
    put_char(text, '"');
}

bool path_is_absolute(Str path) {
    if (path.len >= 1 && is_slash(path.data[0])) return true;
    return path.len >= 2 && path.data[1] == ':';
}

Str path_normalize(Arena* arena, Str cwd, Str path) {
    bool join = !path_is_absolute(path) && cwd.len != 0;
    // One slash is written before every component, so a relative path with nothing to join to
    // grows by one; the other one is the terminator.
    u64 capacity = path.len + (join ? cwd.len + 1 : 0) + 2;
    char* out = push_array<char>(arena, capacity);
    u64 len = 0;
    // The root ("c:", or nothing for a path that starts with a slash) is never folded away.
    u64 root = 0;
    Str parts[2] = {join ? cwd : path, join ? path : Str{}};
    for (u32 p = 0; p < 2; ++p) {
        const char* at = parts[p].data;
        const char* end = at + parts[p].len;
        if (p == 0 && parts[0].len >= 2 && at[1] == ':') {
            out[len++] = lower(at[0]);
            out[len++] = ':';
            at += 2;
            root = 2;
        }
        while (at < end) {
            while (at < end && is_slash(*at)) ++at;
            const char* start = at;
            while (at < end && !is_slash(*at)) ++at;
            u64 n = static_cast<u64>(at - start);
            if (n == 0 || (n == 1 && start[0] == '.')) continue;
            if (n == 2 && start[0] == '.' && start[1] == '.') {
                while (len > root && out[len - 1] != '/') --len;
                if (len > root) --len;  // the slash itself
                continue;
            }
            out[len++] = '/';
            for (u64 i = 0; i < n; ++i) out[len++] = lower(start[i]);
        }
    }
    out[len] = '\0';
    return Str{out, len};
}

Str path_leaf(Str path) {
    u64 start = path.len;
    while (start > 0 && !is_slash(path.data[start - 1])) --start;
    return Str{path.data + start, path.len - start};
}

Str path_parent_leaf(Str path) {
    u64 end = path.len;
    while (end > 0 && !is_slash(path.data[end - 1])) --end;
    if (end == 0) return Str{};
    --end;  // the slash before the leaf
    return path_leaf(Str{path.data, end});
}

bool path_ends_with(Str path, Str suffix) {
    if (suffix.len > path.len) return false;
    const char* a = path.data + (path.len - suffix.len);
    for (u64 i = 0; i < suffix.len; ++i) {
        char x = a[i];
        char y = suffix.data[i];
        if (is_slash(x) && is_slash(y)) continue;
        if (lower(x) != lower(y)) return false;
    }
    return true;
}

}  // namespace uc::exec
