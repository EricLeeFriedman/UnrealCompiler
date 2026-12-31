// jcc-backend: the backend as a program, for tests and measurements.
//
//   jcc-backend check <module.ll> ...            read each module and verify it
//   jcc-backend roundtrip <module.ll> ...        the same, then print it, read the print and print that:
//                                                the second reading must verify and print the same text
//   jcc-backend print [--split-coroutines] <module.ll> -o <out.ll>
//                                                read a module and write it back as LLVM IR
//                                                (--split-coroutines: with its coroutines made into ordinary
//                                                functions, coro.h, and verified after that)
//   jcc-backend bench [--repeat N] <module.ll> ...
//                                                read every module N times; print bytes per second
//   jcc-backend compile [--opt] [--no-pass=<letters>] [--opt-limit=<n>] [--opt-check] [--function-sections] [--data-sections] <module.ll> -o <out.obj> ...
//                                                generate code for a module and write its object
//                                                (--opt: optimized, opt.h; --no-pass: without some of the passes;
//                                                --opt-limit: only the first n changes; --opt-check: verified after;
//                                                --twice: every function generated twice, for tests;
//                                                --random-hints: branches said to seldom go one way, for tests)
//   jcc-backend opt [--no-pass=<letters>] [--opt-limit=<n>] <module.ll> -o <out.ll>
//                                                write the optimized module as LLVM IR
//   jcc-backend times [--repeat N] -o <out.obj> <module.ll> ...
//                                                the same, printing what each step took for each module
//                                                (tools/backend/compare_cost.py)
//   jcc-backend object-stubs <module.ll> -o <out.obj> ...
//                                                write the module's object with a `ret` for every function
//
// An argument @file stands for the paths in that file, one per line.
//
// Exit status 0, or 1 with the reason on stderr (a module the backend does not read is named with
// the line that stopped it).
#include "backend/compile.h"
#include "backend/coro.h"
#include "backend/ir.h"
#include "backend/ir_print.h"
#include "backend/ir_read.h"
#include "backend/ir_verify.h"
#include "base/thread_arenas.h"

#include <chrono>
#include <cstdio>
#include <cstdlib>

using namespace uc;
using namespace uc::be;

namespace {

double now_seconds() { return std::chrono::duration<double>(std::chrono::steady_clock::now().time_since_epoch()).count(); }

int usage() {
    fprintf(stderr, "usage: jcc-backend check <module.ll> ...\n"
                    "       jcc-backend roundtrip <module.ll> ...\n"
                    "       jcc-backend print [--split-coroutines] <module.ll> -o <out.ll>\n"
                    "       jcc-backend compile [--opt] [--no-pass=<letters>] [--opt-limit=<n>] [--function-sections] [--data-sections] <module.ll> -o <out.obj> ...\n"
                    "       jcc-backend opt [--no-pass=<letters>] [--opt-limit=<n>] <module.ll> -o <out.ll>\n"
                    "       jcc-backend times [--repeat N] -o <out.obj> <module.ll> ...\n"
                    "       jcc-backend bench [--repeat N] <module.ll> ...\n");
    return 1;
}

// The arguments with every @file replaced by the lines of that file.
char** expand_arguments(Arena* arena, int* argc, char** argv) {
    Array<char*> out = {};
    out.init(arena);
    for (int i = 0; i < *argc; i++) {
        if (argv[i][0] != '@') {
            out.push(argv[i]);
            continue;
        }
        Str list = read_file(arena, argv[i] + 1);
        if (!list.data) {
            fprintf(stderr, "jcc-backend: cannot read %s\n", argv[i] + 1);
            exit(1);
        }
        char* text = const_cast<char*>(list.data);
        for (u64 at = 0; at < list.len;) {
            u64 end = at;
            while (end < list.len && text[end] != '\n' && text[end] != '\r') end++;
            if (end > at) out.push(text + at);
            text[end] = 0;  // (the byte after the text is the file's closing zero)
            at = end + 1;
        }
    }
    *argc = static_cast<int>(out.count);
    return out.data;
}

}  // namespace

int main(int argc, char** argv) {
    if (argc < 3) return usage();
    thread_arenas_init();
    Arena files = {};
    Arena scratch = {};
    Arena arguments = {};
    if (!arena_init(&arguments, {.reserve_size = gigabytes(1), .name = "arguments"})) {
        fprintf(stderr, "jcc-backend: cannot reserve memory\n");
        return 1;
    }
    argv = expand_arguments(&arguments, &argc, argv);
    if (argc < 3) return usage();
    const char* command = argv[1];
    if (strcmp(command, "compile") == 0 || strcmp(command, "object-stubs") == 0) return compile_main(command[0] == 'o', argc - 2, argv + 2);
    if (strcmp(command, "opt") == 0) return opt_main(argc - 2, argv + 2);
    if (strcmp(command, "times") == 0) return times_main(argc - 2, argv + 2);
    Module* m = nullptr;
    if (!arena_init(&files, {.reserve_size = gigabytes(64), .commit_chunk = megabytes(4), .name = "module text"}) ||
        !arena_init(&scratch, {.reserve_size = gigabytes(16), .commit_chunk = megabytes(1), .name = "backend scratch"})) {
        fprintf(stderr, "jcc-backend: cannot reserve memory\n");
        return 1;
    }
    m = push_struct_zero<Module>(&scratch);
    if (!module_init(m)) {
        fprintf(stderr, "jcc-backend: cannot reserve memory\n");
        return 1;
    }
    int status = 0;
    if (strcmp(command, "check") == 0 || strcmp(command, "print") == 0 || strcmp(command, "roundtrip") == 0) {
        bool print = strcmp(command, "print") == 0;
        bool roundtrip = strcmp(command, "roundtrip") == 0;
        const char* out_path = nullptr;
        bool split = false;
        for (int i = 2; i < argc; i++) {
            if (strcmp(argv[i], "-o") == 0 && i + 1 < argc) {
                out_path = argv[++i];
                continue;
            }
            if (print && strcmp(argv[i], "--split-coroutines") == 0) {
                split = true;
                continue;
            }
            arena_reset(&files);
            module_reset(m);
            Str text = read_file(&files, argv[i]);
            if (!text.data) {
                fprintf(stderr, "jcc-backend: cannot read %s\n", argv[i]);
                status = 1;
                continue;
            }
            ReadError error = {};
            if (!ir_read(m, text, &scratch, &error)) {
                fprintf(stderr, "%s:%u:%u: not read: %s\n", argv[i], error.line, error.column, error.message);
                status = 1;
                continue;
            }
            VerifyError verify_error = {};
            if (!ir_verify(m, &scratch, &verify_error)) {
                fprintf(stderr, "%s: not valid: %s\n", argv[i], verify_error.message);
                status = 1;
                continue;
            }
            if (split) {
                CoroError coro_error = {};
                if (!coro_lower(m, &scratch, &coro_error)) {
                    Str name = symbol_name(m, m->functions[coro_error.function].symbol);
                    fprintf(stderr, "%s: not split: %.*s: %s\n", argv[i], static_cast<int>(name.len), name.data, coro_error.message);
                    status = 1;
                    continue;
                }
                if (!ir_verify(m, &scratch, &verify_error)) {
                    fprintf(stderr, "%s: not valid once split: %s\n", argv[i], verify_error.message);
                    status = 1;
                    continue;
                }
            }
            if (roundtrip) {
                Str first = ir_print(m, &files);
                // (The reader wants 16 readable bytes after the text, the first of them zero.)
                memset(push_array<char>(&files, 16), 0, 16);
                module_reset(m);
                if (!ir_read(m, first, &scratch, &error)) {
                    fprintf(stderr, "%s: its print is not read: line %u, column %u: %s\n", argv[i], error.line, error.column, error.message);
                    status = 1;
                    continue;
                }
                if (!ir_verify(m, &scratch, &verify_error)) {
                    fprintf(stderr, "%s: its print is not valid: %s\n", argv[i], verify_error.message);
                    status = 1;
                    continue;
                }
                Str second = ir_print(m, &files);
                if (first.len != second.len || memcmp(first.data, second.data, first.len) != 0) {
                    fprintf(stderr, "%s: printed twice, the text differs\n", argv[i]);
                    status = 1;
                }
                continue;
            }
            if (print) {
                // (The output path may come after the module.)
                for (int j = i + 1; j + 1 < argc && !out_path; j++) {
                    if (strcmp(argv[j], "-o") == 0) out_path = argv[j + 1];
                }
                if (!out_path) return usage();
                Temp temp = temp_begin(&files);
                Str printed = ir_print(m, &files);
                FILE* f = fopen(out_path, "wb");
                if (!f || fwrite(printed.data, 1, printed.len, f) != printed.len) {
                    fprintf(stderr, "jcc-backend: cannot write %s\n", out_path);
                    status = 1;
                }
                if (f) fclose(f);
                temp_end(temp);
            }
        }
    } else if (strcmp(command, "bench") == 0) {
        int first = 2;
        u32 repeat = 1;
        if (strcmp(argv[first], "--repeat") == 0 && first + 1 < argc) {
            repeat = static_cast<u32>(atoi(argv[first + 1]));
            first += 2;
        }
        u32 count = static_cast<u32>(argc - first);
        Str* texts = push_array<Str>(&scratch, count);
        u64 bytes = 0;
        for (u32 i = 0; i < count; i++) {
            texts[i] = read_file(&files, argv[first + static_cast<int>(i)]);
            if (!texts[i].data) {
                fprintf(stderr, "jcc-backend: cannot read %s\n", argv[first + static_cast<int>(i)]);
                return 1;
            }
            bytes += texts[i].len;
        }
        double best = 1e30;
        u64 insts = 0, functions = 0, blocks = 0, extra = 0;
        for (u32 pass = 0; pass < repeat; pass++) {
            insts = functions = blocks = extra = 0;
            double start = now_seconds();
            for (u32 i = 0; i < count; i++) {
                module_reset(m);
                ReadError error = {};
                if (!ir_read(m, texts[i], &scratch, &error)) {
                    fprintf(stderr, "%s:%u:%u: not read: %s\n", argv[first + static_cast<int>(i)], error.line, error.column, error.message);
                    return 1;
                }
                insts += m->insts.count;
                blocks += m->blocks.count;
                extra += m->extra.count;
                functions += m->functions.count - 1;
            }
            double took = now_seconds() - start;
            if (took < best) best = took;
        }
        printf("%u modules, %.1f MB, %llu functions, %llu instructions: %.3f s, %.1f MB/s, %.1f M instructions/s\n", count, static_cast<double>(bytes) / 1e6,
               static_cast<unsigned long long>(functions), static_cast<unsigned long long>(insts), best, static_cast<double>(bytes) / 1e6 / best,
               static_cast<double>(insts) / 1e6 / best);
        // What the functions' code takes in our tables, beside the text it was read from.
        u64 code_bytes = insts * sizeof(Inst) + blocks * sizeof(Block) + extra * sizeof(u32);
        printf("code tables: %.1f MB (instructions %.1f, extra words %.1f, blocks %.1f), %.1f bytes an instruction\n", static_cast<double>(code_bytes) / 1e6,
               static_cast<double>(insts * sizeof(Inst)) / 1e6, static_cast<double>(extra * sizeof(u32)) / 1e6, static_cast<double>(blocks * sizeof(Block)) / 1e6,
               insts ? static_cast<double>(code_bytes) / static_cast<double>(insts) : 0.0);
    } else {
        return usage();
    }
    return status;
}
