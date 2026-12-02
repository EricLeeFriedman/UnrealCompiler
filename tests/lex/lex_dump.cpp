// Test tool: lexes a list of files and writes their tokens as text, or times the lexer.
//
//   lex_dump <list> <out>          for every path in <list> (one per line), write to <out>:
//                                      F <token count> <path>
//                                      <kind> <offset> <length> <flags>      one line per token
//   lex_dump <list> --bench <n>    read every file, then lex them all <n> times and report
//                                  bytes, tokens and the best time
//
// tools/lex/compare_with_clang.py compares the first form with clang's own raw token dump.
// A test tool: it reads files through stdio, which the compiler itself does not use.
#include "base/arena.h"
#include "base/array.h"
#include "lex/lexer.h"

#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>

using namespace uc;

struct Source {
    Str path;
    Str text;  // followed by a zero byte
};

static bool read_file(Arena* arena, const char* path, Str* out) {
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

int main(int argc, char** argv) {
    if (argc < 3) {
        fprintf(stderr, "usage: lex_dump <list> <out>  |  lex_dump <list> --bench <n>\n");
        return 2;
    }
    bool bench = strcmp(argv[2], "--bench") == 0;
    int passes = bench && argc > 3 ? atoi(argv[3]) : 1;

    Arena files = {};
    Arena token_arena = {};
    Arena source_arena = {};
    if (!arena_init(&files, {.reserve_size = gigabytes(16), .name = "lex_dump files"}) ||
        !arena_init(&token_arena, {.reserve_size = gigabytes(32), .name = "lex_dump tokens"}) ||
        !arena_init(&source_arena, {.reserve_size = gigabytes(1), .name = "lex_dump sources"})) {
        fprintf(stderr, "lex_dump: cannot reserve memory\n");
        return 2;
    }

    Str list = {};
    if (!read_file(&files, argv[1], &list)) {
        fprintf(stderr, "lex_dump: cannot read %s\n", argv[1]);
        return 2;
    }
    Array<Source> sources = {};
    sources.init(&source_arena);
    u64 total_bytes = 0;
    int unreadable = 0;
    for (u64 at = 0; at < list.len;) {
        u64 line_end = at;
        while (line_end < list.len && list.data[line_end] != '\n') ++line_end;
        u64 len = line_end - at;
        if (len && list.data[at + len - 1] == '\r') --len;
        if (len) {
            char* path = push_array<char>(&files, len + 1);
            memcpy(path, list.data + at, len);
            path[len] = 0;
            Source source = {};
            source.path = {path, len};
            if (read_file(&files, path, &source.text)) {
                *sources.push_n(1) = source;
                total_bytes += source.text.len;
            } else {
                fprintf(stderr, "lex_dump: cannot read %s\n", path);
                ++unreadable;
            }
        }
        at = line_end + 1;
    }

    Array<Token> tokens = {};
    tokens.init(&token_arena);

    if (bench) {
        double best = 1e30;
        u64 token_count = 0;
        for (int pass = 0; pass < passes; ++pass) {
            tokens.clear();
            auto t0 = std::chrono::steady_clock::now();
            for (const Source& source : sources) lex_file(&tokens, source.text);
            double seconds = std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count();
            if (seconds < best) best = seconds;
            token_count = tokens.count;
        }
        printf("files %u\nbytes %llu\ntokens %llu\nbest_seconds %.4f\nmb_per_second %.1f\nmillion_tokens_per_second %.1f\n",
               sources.count, static_cast<unsigned long long>(total_bytes),
               static_cast<unsigned long long>(token_count), best, static_cast<double>(total_bytes) / 1e6 / best,
               static_cast<double>(token_count) / 1e6 / best);
        return unreadable ? 1 : 0;
    }

    FILE* out = fopen(argv[2], "wb");
    if (!out) {
        fprintf(stderr, "lex_dump: cannot write %s\n", argv[2]);
        return 2;
    }
    for (const Source& source : sources) {
        tokens.clear();
        lex_file(&tokens, source.text);
        fprintf(out, "F %u %s\n", tokens.count, source.path.data);
        for (const Token& token : tokens)
            fprintf(out, "%s %u %u %u\n", tok_name(token.kind), token.offset, token.length, token.flags);
    }
    fclose(out);
    return unreadable ? 1 : 0;
}
