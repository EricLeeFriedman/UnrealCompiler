#include "backend/metadata.h"

#include <cstring>

namespace uc::be {

namespace {

bool is_digit(char c) { return c >= '0' && c <= '9'; }
bool is_word(char c) { return is_digit(c) || (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_'; }
int hex_value(char c) { return is_digit(c) ? c - '0' : c >= 'a' && c <= 'f' ? c - 'a' + 10 : c >= 'A' && c <= 'F' ? c - 'A' + 10 : -1; }

// Where the kind's name starts: after "!4 = distinct !".
u64 kind_at(Str line) {
    u64 i = 1;
    while (i < line.len && line.data[i] != '!') i++;
    return min_of(i + 1, line.len);
}

}  // namespace

u32 md_ref(Str text) {
    if (text.len < 2 || text.data[0] != '!' || !is_digit(text.data[1])) return 0;
    u32 number = 0;
    for (u64 i = 1; i < text.len && is_digit(text.data[i]); i++) number = number * 10 + static_cast<u32>(text.data[i] - '0');
    return number + 1;
}

Str md_kind(Str line) {
    u64 start = kind_at(line), end = start;
    while (end < line.len && is_word(line.data[end])) end++;
    return Str{line.data + start, end - start};
}

bool md_next(Str line, u64* at, MdField* field) {
    u64 i = *at;
    if (i == 0) {
        i = kind_at(line);
        while (i < line.len && is_word(line.data[i])) i++;
        if (i == line.len || line.data[i] != '(') return false;
        i++;
    }
    while (i < line.len && (line.data[i] == ' ' || line.data[i] == ',')) i++;
    u64 name = i;
    while (i < line.len && is_word(line.data[i])) i++;
    if (i == name || i == line.len || line.data[i] != ':') return false;
    field->name = Str{line.data + name, i - name};
    i++;
    while (i < line.len && line.data[i] == ' ') i++;
    if (i < line.len && line.data[i] == '"') {
        u64 start = ++i;
        while (i < line.len && line.data[i] != '"') i++;
        field->value = Str{line.data + start, i - start};
        *at = i + 1;
        return true;
    }
    u64 start = i;
    u32 depth = 0;
    for (; i < line.len; i++) {
        char c = line.data[i];
        if (c == '"') {
            i++;
            while (i < line.len && line.data[i] != '"') i++;
        } else if (c == '(' || c == '{') {
            depth++;
        } else if (depth == 0 && (c == ',' || c == ')')) {
            break;
        } else if (c == ')' || c == '}') {
            depth--;
        }
    }
    i = min_of(i, line.len);
    field->value = Str{line.data + start, i - start};
    *at = i;
    return true;
}

Str md_field(Str line, Str name) {
    MdField field = {};
    for (u64 at = 0; md_next(line, &at, &field);) {
        if (str_eq(field.name, name)) return field.value;
    }
    return Str{};
}

u32 md_u32(Str value) {
    u32 n = 0;
    for (u64 i = 0; i < value.len && is_digit(value.data[i]); i++) n = n * 10 + static_cast<u32>(value.data[i] - '0');
    return n;
}

bool md_has_flag(Str value, Str flag) {
    for (u64 i = 0; i < value.len;) {
        u64 start = i;
        while (i < value.len && is_word(value.data[i])) i++;
        if (str_eq(Str{value.data + start, i - start}, flag)) return true;
        i++;
    }
    return false;
}

Str md_string(Arena* arena, Str value) {
    if (!value.len || !memchr(value.data, '\\', value.len)) return value;
    char* text = push_array<char>(arena, value.len);
    u64 len = 0;
    for (u64 i = 0; i < value.len; i++) {
        char c = value.data[i];
        if (c == '\\' && i + 2 < value.len && hex_value(value.data[i + 1]) >= 0 && hex_value(value.data[i + 2]) >= 0) {
            c = static_cast<char>(hex_value(value.data[i + 1]) * 16 + hex_value(value.data[i + 2]));
            i += 2;
        } else if (c == '\\' && i + 1 < value.len && value.data[i + 1] == '\\') {
            i++;
        }
        text[len++] = c;
    }
    return Str{text, len};
}

bool md_is_flag(Str line, Str name) {
    u64 at = 0;
    while (at < line.len && line.data[at] != '"') at++;
    if (at + name.len + 2 > line.len || memcmp(line.data + at + 1, name.data, name.len) != 0 || line.data[at + 1 + name.len] != '"') return false;
    // , i32 1}
    for (at += name.len + 2; at < line.len && line.data[at] != ' ';) at++;
    for (at++; at < line.len && line.data[at] != ' ';) at++;
    return at + 1 < line.len && md_u32(Str{line.data + at + 1, line.len - at - 1}) != 0;
}

Str md_list(const Module* m, Str value) {
    u32 node = md_ref(value);
    if (node) value = md_line(m, node);
    u64 at = 0;
    while (at < value.len && value.data[at] != '{') at++;
    return Str{value.data + at, value.len - at};
}

bool md_list_next(Str list, u64* at, u32* node) {
    u64 i = *at + 1;
    while (i < list.len && (list.data[i] == ' ' || list.data[i] == ',')) i++;
    if (i >= list.len || list.data[i] == '}') return false;
    *node = md_ref(Str{list.data + i, list.len - i});
    while (i < list.len && list.data[i] != ',' && list.data[i] != '}') i++;
    *at = i - 1;
    return true;
}

DebugLoc md_location(const Module* m, u32 node, u32* inlined_at) {
    DebugLoc loc = {};
    *inlined_at = 0;
    Str line = md_line(m, node);
    if (!str_eq(md_kind(line), str_lit("DILocation"))) return loc;
    MdField field = {};
    for (u64 at = 0; md_next(line, &at, &field);) {
        if (str_eq(field.name, str_lit("line"))) loc.line = md_u32(field.value);
        else if (str_eq(field.name, str_lit("scope"))) loc.scope = md_ref(field.value);
        else if (str_eq(field.name, str_lit("inlinedAt"))) *inlined_at = md_ref(field.value);
    }
    // A line table has 24 bits for a line, and two of those numbers mean something else.
    if (loc.line > 0xFFFFFF || loc.line == 0xFEEFEE || loc.line == 0xF00F00) loc.line = 0;
    return loc;
}

u32 md_function_of(const Module* m, u32 scope) {
    for (u32 left = 1000; scope && left; left--) {  // (Nothing has checked that scopes end.)
        Str line = md_line(m, scope), kind = md_kind(line);
        if (str_eq(kind, str_lit("DISubprogram"))) return scope;
        if (!str_eq(kind, str_lit("DILexicalBlock")) && !str_eq(kind, str_lit("DILexicalBlockFile"))) return 0;
        scope = md_ref(md_field(line, str_lit("scope")));
    }
    return 0;
}

}  // namespace uc::be
