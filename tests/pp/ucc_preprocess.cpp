// Test tool: preprocesses translation units and writes their tokens as text, one spelling per
// line, for tools/pp/compare_with_clang.py to compare with clang's.
//
//   ucc-preprocess --jobs <list> [--locations] [--passes <n>] [--windows-root <dir>]
//       <list> names one job per line: "<job file>\t<output file>". All jobs run in one
//       session, so a header read by several is read once. Prints one line of timing and
//       counts per job, then totals. With --passes, everything is preprocessed <n> times (the
//       session kept) and only the last pass writes output; the timing shows what a warm
//       session costs.
//
//       --windows-root <dir>: off Windows, read the jobs' paths by Windows rules, with drive X:
//       at <dir>/X (as ucc-frontend does).
//
//   ucc-preprocess --lex <text file> <output file>
//       Lexes a file (clang's -E output) and writes its tokens the same way.
//
// A job file has one setting per line, a keyword and then the value:
//
//   cwd <dir>          main <file>        I <dir>        S <system dir>
//   FI <forced include>                   predefines <file of #define lines>
//   date <text>        time <text>
//
// A pragma is written as the tokens "#" and "pragma" followed by its own, which is what
// lexing clang's "#pragma ..." line gives. With --locations, the location of "pragma" ends with
// " pragma-tokens=N", the number of its own tokens after it.
//
// A test tool: it uses stdio, which the compiler itself does not.
#include "lex/lexer.h"
#include "pp/pp.h"
#include "pp_job.h"

#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>

using namespace uc;

// Line breaks inside a spelling (a raw string) would break the one-token-per-line format.
static void write_line(FILE* out, Str spelling) {
    u64 start = 0;
    for (u64 i = 0; i < spelling.len; ++i) {
        char c = spelling.data[i];
        if (c == '\n' || c == '\r') {
            fwrite(spelling.data + start, 1, i - start, out);
            fputs(c == '\n' ? "\\n" : "\\r", out);
            start = i + 1;
        }
    }
    fwrite(spelling.data + start, 1, spelling.len - start, out);
}

static int lex_text(const char* in_path, const char* out_path) {
    Arena arena = {};
    Arena token_arena = {};
    if (!arena_init(&arena, {.reserve_size = gigabytes(8), .name = "ucc-preprocess text"}) ||
        !arena_init(&token_arena, {.reserve_size = gigabytes(16), .name = "ucc-preprocess tokens"})) {
        return 2;
    }
    Str text = {};
    if (!read_file(&arena, in_path, &text)) {
        fprintf(stderr, "ucc-preprocess: cannot read %s\n", in_path);
        return 2;
    }
    Array<Token> tokens = {};
    tokens.init(&token_arena);
    lex_file(&tokens, text);
    FILE* out = fopen(out_path, "wb");
    if (!out) {
        fprintf(stderr, "ucc-preprocess: cannot write %s\n", out_path);
        return 2;
    }
    char* cleaned = push_array<char>(&arena, text.len + 1);
    for (const Token& token : tokens) {
        if (token.kind == Tok::Eof) break;
        Str spelling = {text.data + token.offset, token.length};
        if (token.flags & kTokNeedsCleaning) spelling = {cleaned, token_spelling(cleaned, text, token)};
        write_line(out, spelling);
        fputc('\n', out);
    }
    fclose(out);
    return 0;
}

static const char* builtin_name(u32 builtin) {
#define UC_PP_NAME_SPELLING(name, spelling) spelling,
    static const char* const names[] = {"", UC_PP_NAMES(UC_PP_NAME_SPELLING)};
#undef UC_PP_NAME_SPELLING
    return builtin < kPpNameCount ? names[builtin] : "?";
}

static void write_tokens(Pp* pp, Arena* arena, const char* path, bool locations) {
    FILE* out = fopen(path, "wb");
    if (!out) {
        fprintf(stderr, "ucc-preprocess: cannot write %s\n", path);
        return;
    }
    static char buffer[1 << 20];
    setvbuf(out, buffer, _IOFBF, sizeof(buffer));
    for (u64 at = 0; at < pp->out.count; ++at) {
        const PpToken& token = pp->out.data[at];
        if (token.kind == Tok::PragmaEnd) continue;
        u64 pragma_tokens = 0;
        if (token.kind == Tok::PragmaBegin) {
            fputs("#\npragma", out);
            while (at + 1 + pragma_tokens < pp->out.count && pp->out.data[at + 1 + pragma_tokens].kind != Tok::PragmaEnd) ++pragma_tokens;
        } else {
            Temp temp = temp_begin(arena);
            write_line(out, pp_spelling(pp, arena, token));
            temp_end(temp);
        }
        if (locations) {
            Str file = {};
            u32 line = 0;
            if (pp_presumed(pp, token.loc, &file, &line)) {
                fprintf(out, "\t%.*s:%u", static_cast<int>(file.len), file.data, line);
            } else {
                fputs("\t<scratch>", out);
            }
            // (How many tokens the pragma has, up to its end: one from _Pragma in a macro has the
            // same location as the tokens after it.)
            if (token.kind == Tok::PragmaBegin) fprintf(out, " pragma-tokens=%llu", static_cast<unsigned long long>(pragma_tokens));
        }
        fputc('\n', out);
    }
    fclose(out);
}

int main(int argc, char** argv) {
    if (argc == 4 && strcmp(argv[1], "--lex") == 0) return lex_text(argv[2], argv[3]);
    const char* list_path = nullptr;
    bool locations = false;
    int passes = 1;
    const char* windows_root = nullptr;
    for (int i = 1; i < argc; ++i) {
        if (strcmp(argv[i], "--jobs") == 0 && i + 1 < argc) {
            list_path = argv[++i];
        } else if (strcmp(argv[i], "--locations") == 0) {
            locations = true;
        } else if (strcmp(argv[i], "--passes") == 0 && i + 1 < argc) {
            passes = atoi(argv[++i]);
        } else if (strcmp(argv[i], "--windows-root") == 0 && i + 1 < argc) {
            windows_root = argv[++i];
        } else {
            list_path = nullptr;
            break;
        }
    }
    if (!list_path) {
        fprintf(stderr, "usage: ucc-preprocess --jobs <list> [--locations] [--passes <n>] [--windows-root <dir>]  |  ucc-preprocess --lex <in> <out>\n");
        return 2;
    }

    Arena arena = {};
    Arena job_arena = {};
    PpSession session = {};
    Pp pp = {};
    if (!arena_init(&arena, {.reserve_size = gigabytes(4), .name = "ucc-preprocess"}) ||
        !arena_init(&job_arena, {.reserve_size = gigabytes(1), .name = "ucc-preprocess jobs"}) || !pp_session_init(&session) ||
        !pp_init(&pp, &session)) {
        fprintf(stderr, "ucc-preprocess: cannot reserve memory\n");
        return 2;
    }
    if (windows_root != nullptr && !file_tree_set_windows_root(&session.tree, Str{windows_root, strlen(windows_root)})) {
        fprintf(stderr, "ucc-preprocess: --windows-root %s is too long\n", windows_root);
        return 2;
    }
    Str list = {};
    if (!read_file(&arena, list_path, &list)) {
        fprintf(stderr, "ucc-preprocess: cannot read %s\n", list_path);
        return 2;
    }
    Array<Job> jobs = {};
    jobs.init(&job_arena);
    for (u64 at = 0; at < list.len;) {
        Str line = next_line(list, &at);
        u64 tab = 0;
        while (tab < line.len && line.data[tab] != '\t') ++tab;
        if (tab == line.len) continue;
        Job job = {};
        job.job_path = push_str(&arena, Str{line.data, tab});
        job.out_path = push_str(&arena, Str{line.data + tab + 1, line.len - tab - 1});
        if (!parse_job(&arena, &job)) {
            fprintf(stderr, "ucc-preprocess: cannot read job %s\n", job.job_path.data);
            return 2;
        }
        jobs.push(job);
    }

    int failed = 0;
    for (int pass = 0; pass < passes; ++pass) {
        bool last = pass + 1 == passes;
        double total = 0;
        u64 total_tokens = 0;
        u64 files_before = session.files_read;
        u64 bytes_before = session.bytes_read;
        for (const Job& job : jobs) {
            auto t0 = std::chrono::steady_clock::now();
            bool ok = pp_begin(&pp, job.options);
            if (ok) pp_run(&pp);
            double seconds = std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count();
            total += seconds;
            total_tokens += pp.out.count;
            if (!last) continue;
            printf("job %s seconds %.4f tokens %u errors %u files %llu skipped %llu macros %llu directives %llu lookups %llu\n",
                   job.job_path.data, seconds, pp.out.count, pp.error_count,
                   static_cast<unsigned long long>(pp.stats.files_entered),
                   static_cast<unsigned long long>(pp.stats.includes_skipped),
                   static_cast<unsigned long long>(pp.stats.macros_expanded),
                   static_cast<unsigned long long>(pp.stats.directives),
                   static_cast<unsigned long long>(pp.stats.include_lookups));
            for (const PpDiag& diag : pp.diags) {
                Str file = str_lit("<scratch>");
                u32 line = 0;
                if (diag.loc != 0) pp_presumed(&pp, diag.loc, &file, &line);
                printf("error %.*s:%u: %.*s\n", static_cast<int>(file.len), file.data, line,
                       static_cast<int>(diag.message.len), diag.message.data);
            }
            for (const PpUnknownQuery& query : pp.unknown_queries) {
                printf("unknown-query %s %.*s\n", builtin_name(query.builtin), static_cast<int>(query.name.len), query.name.data);
            }
            if (pp.error_count != 0) failed = 1;
            write_tokens(&pp, &arena, job.out_path.data, locations);
        }
        printf("pass %d seconds %.4f tokens %llu files_read %llu bytes_read %llu directories_listed %llu\n", pass, total,
               static_cast<unsigned long long>(total_tokens), static_cast<unsigned long long>(session.files_read - files_before),
               static_cast<unsigned long long>(session.bytes_read - bytes_before),
               static_cast<unsigned long long>(session.tree.directories_listed));
    }
    return failed;
}
