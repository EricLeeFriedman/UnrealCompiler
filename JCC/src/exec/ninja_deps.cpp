#include "exec/ninja_deps.h"

#include "exec/cmdline.h"
#include "exec/text.h"

#include <cstring>

namespace uc::exec {

void depfile_read(Arena* arena, Str text, Array<Str>* paths) {
    char* out = push_array<char>(arena, text.len);  // the paths, one after the other
    bool in_targets = true;  // before the rule's colon
    const char* at = text.data;
    const char* end = at + text.len;
    // How long the line end at `p` is, or 0.
    auto line_end = [end](const char* p) { return p < end && *p == '\n' ? 1 : p + 1 < end && *p == '\r' && p[1] == '\n' ? 2 : 0; };
    while (at < end) {
        if (*at == ' ' || *at == '\t') {
            ++at;
        } else if (*at == '\\' && line_end(at + 1)) {
            at += 1 + line_end(at + 1);
        } else if (int n = line_end(at)) {
            at += n;
            in_targets = true;
        } else {
            char* path = out;
            bool is_target = false;
            while (at < end && *at != ' ' && *at != '\t' && !line_end(at)) {
                char c = *at++;
                char next = at < end ? *at : '\n';
                if (c == '\\' && line_end(at)) {  // the line goes on, right after the path
                    --at;
                    break;
                }
                if (in_targets && c == ':' && (next == ' ' || next == '\t' || next == '\n' || next == '\r')) {
                    is_target = true;
                    in_targets = false;
                    break;
                }
                // "\ ", "\#" and "$$" are the characters after the first. Another backslash is part of a Windows path.
                if ((c == '\\' && (next == ' ' || next == '#')) || (c == '$' && next == '$')) c = *at++;
                *out++ = c;
            }
            if (!is_target && !in_targets && out != path) paths->push(Str{path, static_cast<u64>(out - path)});
        }
    }
}

static char lower(char c) { return c >= 'A' && c <= 'Z' ? static_cast<char>(c - 'A' + 'a') : c; }

static bool contains_folded(Str text, Str word) {
    for (u64 i = 0; i + word.len <= text.len; ++i) {
        u64 k = 0;
        while (k < word.len && lower(text.data[i + k]) == word.data[k]) ++k;
        if (k == word.len) return true;
    }
    return false;
}

static bool is_source_name(Str line) {
    static const char* const kSuffixes[] = {".c", ".cc", ".cxx", ".cpp", ".c++", ".m", ".mm"};
    for (const char* suffix : kSuffixes) {
        if (path_ends_with(line, str_from_cstr(suffix))) return true;
    }
    return false;
}

Str show_includes_take(Arena* arena, Str output, Str prefix, Array<Str>* paths) {
    Text rest = {};
    text_init(&rest, arena);
    bool first = true;
    for (u64 at = 0; at < output.len;) {
        u64 end = at;
        while (end < output.len && output.data[end] != '\n') ++end;
        u64 next = end < output.len ? end + 1 : end;
        Str line = {output.data + at, end - at};
        if (line.len != 0 && line.data[line.len - 1] == '\r') --line.len;
        if (line.len > prefix.len && std::memcmp(line.data, prefix.data, prefix.len) == 0) {
            Str path = {line.data + prefix.len, line.len - prefix.len};
            while (path.len != 0 && path.data[0] == ' ') path = Str{path.data + 1, path.len - 1};
            if (path.len != 0 && !contains_folded(path, str_lit("program files")) && !contains_folded(path, str_lit("microsoft visual studio")))
                paths->push(path);
        } else if (!first || !is_source_name(line)) {
            put(&rest, Str{output.data + at, next - at});
        }
        first = false;
        at = next;
    }
    return text_str(&rest);
}

}  // namespace uc::exec
