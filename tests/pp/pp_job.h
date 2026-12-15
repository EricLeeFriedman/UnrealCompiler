// Shared by the test tools that preprocess the compiles of a job list (ucc-preprocess, ucc-parse):
// reading a file, and reading a job file into PpOptions.
//
// A job file has one setting per line, a keyword and then the value:
//
//   cwd <dir>          main <file>        I <dir>        S <system dir>
//   FI <forced include>                   predefines <file of #define lines>
//   E <dir>            a directory #embed looks for resources in (--embed-dir)
//   date <text>        time <text>
//   pack <n>           the /Zp value, for semantic analysis (ucc-frontend)
//   deplib <name>      a library the object names for the linker, as clang-cl's runtime flags do
//                      (/MD: msvcrt and oldnames), before its #pragma comment(lib) ones (ucc-frontend --ir)
//   lang <c|c++>       the language, as /TC or /TP give it; without it, C for a .c main file
#pragma once

#include "pp/pp.h"

#include <cstdio>
#include <cstdlib>
#include <cstring>

using namespace uc;

inline bool read_file(Arena* arena, const char* path, Str* out) {
    FILE* f = fopen(path, "rb");
    if (!f) return false;
    fseek(f, 0, SEEK_END);
    long size = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (size < 0) {
        fclose(f);
        return false;
    }
    char* data = push_array<char>(arena, static_cast<u64>(size) + 1);
    size_t got = fread(data, 1, static_cast<size_t>(size), f);
    fclose(f);
    data[got] = 0;
    *out = {data, got};
    return got == static_cast<size_t>(size);
}

struct Job {
    Str job_path;
    Str out_path;
    PpOptions options;
    u32 pack;
    Slice<Str> default_libs;
};

inline Str next_line(Str text, u64* at) {
    u64 start = *at;
    u64 end = start;
    while (end < text.len && text.data[end] != '\n') ++end;
    *at = end + 1;
    if (end > start && text.data[end - 1] == '\r') --end;
    return Str{text.data + start, end - start};
}

inline bool parse_job(Arena* arena, Job* job) {
    Str text = {};
    if (!read_file(arena, job->job_path.data, &text)) return false;
    u32 include_count = 0;
    u32 system_count = 0;
    u32 forced_count = 0;
    u32 lib_count = 0;
    u32 embed_count = 0;
    for (u64 at = 0; at < text.len;) {
        Str line = next_line(text, &at);
        if (line.len >= 2 && line.data[0] == 'I' && line.data[1] == ' ') ++include_count;
        if (line.len >= 2 && line.data[0] == 'S' && line.data[1] == ' ') ++system_count;
        if (line.len >= 2 && line.data[0] == 'E' && line.data[1] == ' ') ++embed_count;
        if (line.len >= 3 && memcmp(line.data, "FI ", 3) == 0) ++forced_count;
        if (line.len >= 7 && memcmp(line.data, "deplib ", 7) == 0) ++lib_count;
    }
    Str* includes = push_array<Str>(arena, include_count);
    Str* systems = push_array<Str>(arena, system_count);
    Str* forced = push_array<Str>(arena, forced_count);
    Str* libs = push_array<Str>(arena, lib_count);
    Str* embeds = push_array<Str>(arena, embed_count);
    include_count = system_count = forced_count = lib_count = embed_count = 0;
    u32 language = 0;  // 1 C, 2 C++: a "lang" line
    for (u64 at = 0; at < text.len;) {
        Str line = next_line(text, &at);
        u64 space = 0;
        while (space < line.len && line.data[space] != ' ') ++space;
        if (space == line.len) continue;
        Str key = {line.data, space};
        Str value = push_str(arena, Str{line.data + space + 1, line.len - space - 1});
        if (str_eq(key, str_lit("cwd"))) {
            job->options.cwd = value;
        } else if (str_eq(key, str_lit("main"))) {
            job->options.main_file = value;
        } else if (str_eq(key, str_lit("I"))) {
            includes[include_count++] = value;
        } else if (str_eq(key, str_lit("S"))) {
            systems[system_count++] = value;
        } else if (str_eq(key, str_lit("E"))) {
            embeds[embed_count++] = value;
        } else if (str_eq(key, str_lit("FI"))) {
            forced[forced_count++] = value;
        } else if (str_eq(key, str_lit("date"))) {
            job->options.date = value;
        } else if (str_eq(key, str_lit("time"))) {
            job->options.time = value;
        } else if (str_eq(key, str_lit("pack"))) {
            job->pack = static_cast<u32>(atoi(value.data));
        } else if (str_eq(key, str_lit("deplib"))) {
            libs[lib_count++] = value;
        } else if (str_eq(key, str_lit("lang"))) {
            language = str_eq(value, str_lit("c")) ? 1 : 2;
        } else if (str_eq(key, str_lit("predefines"))) {
            if (!read_file(arena, value.data, &job->options.predefines)) {
                fprintf(stderr, "cannot read %s\n", value.data);
                return false;
            }
        } else {
            fprintf(stderr, "%s: unknown setting '%.*s'\n", job->job_path.data, static_cast<int>(key.len), key.data);
            return false;
        }
    }
    // A .c main file is compiled as C, as clang-cl does.
    Str main = job->options.main_file;
    job->options.lang_c = main.len > 2 && main.data[main.len - 2] == '.' && (main.data[main.len - 1] == 'c' || main.data[main.len - 1] == 'C');
    if (language != 0) job->options.lang_c = language == 1;
    job->options.include_dirs = {includes, include_count};
    job->options.system_dirs = {systems, system_count};
    job->options.forced_includes = {forced, forced_count};
    job->options.embed_dirs = {embeds, embed_count};
    job->default_libs = {libs, lib_count};
    return true;
}
