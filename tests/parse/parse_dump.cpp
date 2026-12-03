// Test tool: parses translation units and writes the declarations found, one qualified name
// per line in clang's -ast-list order, for tools/parse/compare_with_clang.py.
//
//   parse_dump --jobs <list> [--passes <n>] [--kinds]
//       <list> names one job per line: "<job file>\t<output file>" (see tests/pp/pp_job.h).
//       All jobs run in one session. Prints one line of timing and counts per job, the first
//       syntax errors of each, then totals. With --kinds, each line of output is followed by
//       a tab and the kind of declaration.
//
// A test tool: it uses stdio, which the compiler itself does not.
#include "parse/parse.h"
#include "pp_job.h"

#include <chrono>
#include <cstdlib>

static double seconds_since(std::chrono::steady_clock::time_point t0) {
    return std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count();
}

int main(int argc, char** argv) {
    const char* list_path = nullptr;
    int passes = 1;
    bool kinds = false;
    bool bodies = false;
    for (int i = 1; i < argc; ++i) {
        if (strcmp(argv[i], "--kinds") == 0) {
            kinds = true;
            continue;
        }
        if (strcmp(argv[i], "--bodies") == 0) {
            bodies = true;
            continue;
        }
        if (strcmp(argv[i], "--jobs") == 0 && i + 1 < argc) {
            list_path = argv[++i];
        } else if (strcmp(argv[i], "--passes") == 0 && i + 1 < argc) {
            passes = atoi(argv[++i]);
        } else {
            list_path = nullptr;
            break;
        }
    }
    if (!list_path) {
        fprintf(stderr, "usage: parse_dump --jobs <list> [--passes <n>]\n");
        return 2;
    }

    Arena arena = {};
    Arena job_arena = {};
    Arena out_arena = {};
    PpSession session = {};
    Pp pp = {};
    Parser parser = {};
    KeywordTable keywords = {};
    if (!arena_init(&arena, {.reserve_size = gigabytes(4), .name = "parse_dump"}) ||
        !arena_init(&job_arena, {.reserve_size = gigabytes(1), .name = "parse_dump jobs"}) ||
        !arena_init(&out_arena, {.reserve_size = gigabytes(4), .name = "parse_dump output"}) || !pp_session_init(&session) ||
        !pp_init(&pp, &session)) {
        fprintf(stderr, "parse_dump: cannot reserve memory\n");
        return 2;
    }
    keyword_table_init(&keywords, &session, &arena);
    if (!parser_init(&parser, &keywords)) {
        fprintf(stderr, "parse_dump: cannot reserve memory\n");
        return 2;
    }
    Str list = {};
    if (!read_file(&arena, list_path, &list)) {
        fprintf(stderr, "parse_dump: cannot read %s\n", list_path);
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
            fprintf(stderr, "parse_dump: cannot read job %s\n", job.job_path.data);
            return 2;
        }
        jobs.push(job);
    }

    int failed = 0;
    for (int pass = 0; pass < passes; ++pass) {
        bool last = pass + 1 == passes;
        double total_pp = 0;
        double total_parse = 0;
        u64 total_tokens = 0;
        u64 total_decls = 0;
        for (const Job& job : jobs) {
            auto t0 = std::chrono::steady_clock::now();
            if (!pp_begin(&pp, job.options)) {
                printf("job %s cannot be read\n", job.job_path.data);
                failed = 1;
                continue;
            }
            pp_run(&pp);
            double pp_seconds = seconds_since(t0);
            auto t1 = std::chrono::steady_clock::now();
            parser_begin(&parser, &pp);
            bool ok = parse_translation_unit_tokens(&parser);
            double parse_seconds = seconds_since(t1);
            total_pp += pp_seconds;
            total_parse += parse_seconds;
            total_tokens += parser.stats.tokens;
            total_decls += parser.stats.declarations;
            if (!last) continue;
            const ParseStats& s = parser.stats;
            printf("job %s pp %.4f parse %.4f tokens %llu decls %llu scopes %llu lookups %llu tentative %llu deferred %llu "
                   "guessed_member_templates %llu guessed_templates %llu guessed_types %llu errors %u\n",
                   job.job_path.data, pp_seconds, parse_seconds, static_cast<unsigned long long>(s.tokens),
                   static_cast<unsigned long long>(s.declarations), static_cast<unsigned long long>(s.scopes),
                   static_cast<unsigned long long>(s.lookups), static_cast<unsigned long long>(s.tentative_parses),
                   static_cast<unsigned long long>(s.deferred_bodies), static_cast<unsigned long long>(s.guessed_member_templates),
                   static_cast<unsigned long long>(s.guessed_templates), static_cast<unsigned long long>(s.guessed_types),
                   parser.error_count + pp.error_count);
            for (const ParseDiag& diag : parser.diags) {
                Str file = {};
                u32 line = 0;
                parse_token_place(&parser, diag.tok, &file, &line);
                printf("error %.*s:%u: %s; at:", static_cast<int>(file.len), file.data, line, diag.message);
                for (u32 t = diag.tok >= 6 ? diag.tok - 6 : 0; t < diag.tok + 6 && t + 1 < parser.toks.count; ++t) {
                    Temp temp = temp_begin(&arena);
                    Str spelling = pp_spelling(&pp, &arena, parser.toks.data[t]);
                    printf(t == diag.tok ? " >>>%.*s<<<" : " %.*s", static_cast<int>(spelling.len), spelling.data);
                    temp_end(temp);
                }
                printf("\n");
            }
            for (u32 guess : parser.guesses) {
                Str file = {};
                u32 line = 0;
                parse_token_place(&parser, guess, &file, &line);
                Str spelling = pp_spelling(&pp, &arena, parser.toks.data[guess]);
                printf("guess %.*s:%u: %.*s\n", static_cast<int>(file.len), file.data, line, static_cast<int>(spelling.len), spelling.data);
            }
            if (!ok || pp.error_count != 0) failed = 1;
            arena_reset(&out_arena);
            Str text = parse_dump_declarations(&parser, &out_arena, kinds);
            FILE* out = fopen(job.out_path.data, "wb");
            if (!out) {
                fprintf(stderr, "parse_dump: cannot write %s\n", job.out_path.data);
                return 2;
            }
            fwrite(text.data, 1, text.len, out);
            fclose(out);
            if (bodies) {
                // Next to the declarations: "<out>.bodies".
                arena_reset(&out_arena);
                text = parse_dump_bodies(&parser, &out_arena);
                Temp temp = temp_begin(&arena);
                char* path = push_array<char>(&arena, job.out_path.len + 8);
                memcpy(path, job.out_path.data, job.out_path.len);
                memcpy(path + job.out_path.len, ".bodies", 8);
                out = fopen(path, "wb");
                if (!out) {
                    fprintf(stderr, "parse_dump: cannot write %s\n", path);
                    return 2;
                }
                fwrite(text.data, 1, text.len, out);
                fclose(out);
                temp_end(temp);
            }
        }
        printf("pass %d pp %.4f parse %.4f tokens %llu decls %llu\n", pass, total_pp, total_parse,
               static_cast<unsigned long long>(total_tokens), static_cast<unsigned long long>(total_decls));
    }
    return failed;
}
