// Test tool: preprocesses, parses and analyses translation units and writes the layout of their
// records in clang's -fdump-record-layouts-complete format, for tools/sema/compare_layouts.py.
//
//   jcc-frontend --jobs <list> [--passes <n>] [--trace <file>] [--types | --mangle | --ir [--no-debug-info] | --check] [--strict]
//       <list> names one job per line: "<job file>\t<output file>" (see tests/pp/pp_job.h).
//       All jobs run in one session. Prints one line of timing and counts per job, then totals.
//       With --trace, <file> gets a line for each record that could not be laid out, saying
//       which member or base stopped it and why. Each job line also gives "pp <s> begin <s>":
//       the preprocessor's part of parse, and sema_begin's part of sema.
//
//       With --types, the layouts are not written: <output file>.types gets each function
//       body's line with the types of its expressions, and <output file>.typedefs the
//       typedefs, for tools/sema/compare_types.py.
//
//   jcc-frontend --jobs <list> --pch-out <file>
//       Precompiles the first job's predefines and forced includes (its shared PCH header):
//       preprocesses and parses them, and writes the image of that state to <file> (src/parse/pch.h).
//   jcc-frontend --jobs <list> --pch <file> ...
//       Starts from that image instead, where it was made for the first job's options (every
//       one but the main file) by this build of the program; otherwise reads every header as
//       before, and says so.
//   --prefix-includes <n>, with --pch-out: the prefix is the predefines and the first <n>
//       forced includes (the shared PCH header) instead of all of them, and the image is for
//       every job that starts with those, whatever its search directories (as MSVC's /Yu); a
//       job read from it with --pch reads its other forced includes after it.
//   --pch-obj, with --ir, with both: the prefix's exported functions (dllexport, on them or on
//       their class) are defined once, in <file>.ll, which --pch-out then writes too, as
//       clang-cl does in a /Yc PCH's object; the modules made with --pch only declare them.
//
//   --pch-types, with --ir: the first forced include (a precompiled header's) is parsed apart and
//       its classes are only declared in the module, as the frontend route does when the PCH's
//       object describes them (IrOptions::prefix_types). With --pch, the image's prefix is that
//       header's; without, no image is involved.
//
//   --check-sources, with --ir: when the module is written, what is written in source files is checked, as
//       jcc.exe does (SemaOptions::source_files_only). The job line says how long that took ("checked").
//
//   --share-index, with --ir: each module's inline functions are made ready to be shared
//       across its DLL (IrOptions::share_index), and <output file>.share gets their index,
//       for tools/bench/share_inline.py.
//
//   --windows-root <dir>: off Windows, read the jobs' paths by Windows rules, with drive X: at
//       <dir>/X (the compile suite's inputs unpacked on Linux; docs/developing-on-linux.md).
//   --deps <file>: when done, <file> gets the path of every file the jobs read or an #include
//       or __has_include found, one per line (what tools/sema/compile_suite.py pack ships).
//
// A test tool: it uses stdio, which the compiler itself does not.
#include "pp_job.h"
#include "parse/pch.h"
#include "ir/ir.h"
#include "sema/sema.h"
#include "sema/sema_messages.h"

#include <chrono>
#include <cstdlib>
#ifndef _WIN32
#include <sys/resource.h>
#endif

static double seconds_since(std::chrono::steady_clock::time_point t0) {
    return std::chrono::duration<double>(std::chrono::steady_clock::now() - t0).count();
}

int main(int argc, char** argv) {
#ifndef _WIN32
    // (As much stack as build.py's BIG_STACK has the Windows linker give it: an expression nested thousands deep recurses. The main
    // thread's grows up to the limit of the moment.)
    // (And more under AddressSanitizer, whose frames are larger: see kInstanceStackBytes.)
    constexpr rlim_t kStack = rlim_t{UC_ASAN ? 760 : 224} << 20;
    struct rlimit stack = {};
    if (getrlimit(RLIMIT_STACK, &stack) == 0 && stack.rlim_cur < kStack) {
        stack.rlim_cur = stack.rlim_max < kStack ? stack.rlim_max : kStack;
        setrlimit(RLIMIT_STACK, &stack);
    }
#endif
    const char* list_path = nullptr;
    const char* trace_path = nullptr;
    const char* windows_root = nullptr;
    const char* deps_path = nullptr;
    int passes = 1;
    bool types = false;
    bool mangle = false;  // write each function's and variable's mangled name to <output file>.mangled
    bool ir = false;      // write the translation unit's LLVM module to <output file>.ll
    bool vtables = false; // write each class's table of virtual functions to <output file>.vtables
    IrOptions ir_options = {};
    const char* pch_out = nullptr;  // precompile the first job's prefix into this file
    const char* pch_in = nullptr;   // start the first job from this precompiled prefix
    bool pch_obj = false;           // the prefix's exported functions are in its own object
    u32 prefix_includes = 0;        // --prefix-includes: the prefix is the first n forced includes
    bool share = false;             // with --ir, write <output file>.share (--share-index)
    WarningSet warnings = {};               // -W flags: the sema warnings that are on
    MessageOptions messages = {};
    bool write_messages = false;    // --messages: the errors and warnings as jcc.exe writes them, after the job's lines
    u32 strict = 0;                 // --strict: the standard's rules, not clang-cl's (SemaOptions::strict)
    bool check_sources = false;     // --check-sources: with --ir, the checks of jcc.exe after the module
    bool pch_types = false;         // --pch-types: the first forced include's classes are declared only
    for (int i = 1; i < argc; ++i) {
        if (strcmp(argv[i], "--jobs") == 0 && i + 1 < argc) {
            list_path = argv[++i];
        } else if (strcmp(argv[i], "--passes") == 0 && i + 1 < argc) {
            passes = atoi(argv[++i]);
        } else if (strcmp(argv[i], "--types") == 0) {
            types = true;
        } else if (strcmp(argv[i], "--mangle") == 0) {
            mangle = true;
        } else if (strcmp(argv[i], "--ir") == 0) {
            ir = true;
        } else if (strcmp(argv[i], "--check") == 0) {
            types = true;  // (types every expression of every body, as --types does, for the errors sema reports)
        } else if (strcmp(argv[i], "--check-sources") == 0) {
            check_sources = true;
        } else if (strcmp(argv[i], "--messages") == 0) {
            write_messages = true;
        } else if (strcmp(argv[i], "--absolute-paths") == 0) {
            messages.absolute_paths = true;
        } else if (strcmp(argv[i], "--strict") == 0) {
            strict = 1;
        } else if (strcmp(argv[i], "--no-debug-info") == 0) {
            ir_options.no_debug_info = true;  // (--ir writes the module without debug information)
        } else if (strcmp(argv[i], "--vtables") == 0) {
            vtables = true;
        } else if (strcmp(argv[i], "--pch-out") == 0 && i + 1 < argc) {
            pch_out = argv[++i];
        } else if (strcmp(argv[i], "--pch") == 0 && i + 1 < argc) {
            pch_in = argv[++i];
        } else if (strcmp(argv[i], "--prefix-includes") == 0 && i + 1 < argc) {
            prefix_includes = static_cast<u32>(atoi(argv[++i]));
        } else if (strcmp(argv[i], "--share-index") == 0) {
            share = true;
        } else if (strcmp(argv[i], "--pch-obj") == 0) {
            pch_obj = true;
        } else if (strcmp(argv[i], "--pch-types") == 0) {
            pch_types = true;
        } else if (strcmp(argv[i], "--windows-root") == 0 && i + 1 < argc) {
            windows_root = argv[++i];
        } else if (strcmp(argv[i], "--deps") == 0 && i + 1 < argc) {
            deps_path = argv[++i];
        } else if (strcmp(argv[i], "--trace") == 0 && i + 1 < argc) {
            trace_path = argv[++i];
        } else if (argv[i][0] == '-' && argv[i][1] == 'W') {
            char buffer[80];  // plain-data-ok: sema_apply_error_flag fills what it uses
            const Str flag = sema_apply_error_flag(&messages.as_errors, str_from_cstr(argv[i]), buffer);
            sema_apply_warning_flag(&warnings, flag);
        } else {
            list_path = nullptr;
            break;
        }
    }
    if (!list_path) {
        fprintf(stderr, "usage: jcc-frontend --jobs <list> [--passes <n>] [--trace <file>] [--types]\n");
        return 2;
    }

    // The preprocessor's and the parser's state, at fixed addresses, in the same order every
    // time: a precompiled prefix is an image of it (src/parse/pch.h). Their structs are in the roots
    // arena, the first placed.
    Arena roots = {};
    arena_place_begin(kPchBase);
    bool placed = arena_init(&roots, {.reserve_size = megabytes(64), .name = "jcc-frontend roots"});
    if (!placed) {
        fprintf(stderr, "jcc-frontend: cannot reserve memory\n");
        return 2;
    }
    PpSession& session = *push_struct_zero<PpSession>(&roots);
    Pp& pp = *push_struct_zero<Pp>(&roots);
    Parser& parser = *push_struct_zero<Parser>(&roots);
    KeywordTable& keywords = *push_struct_zero<KeywordTable>(&roots);
    Arena& keyword_arena = *push_struct_zero<Arena>(&roots);
    if (!pp_session_init(&session) || !pp_init(&pp, &session) || !arena_init(&keyword_arena, {.reserve_size = megabytes(64), .name = "jcc-frontend keywords"})) {
        fprintf(stderr, "jcc-frontend: cannot reserve memory\n");
        return 2;
    }
    if (windows_root != nullptr && !file_tree_set_windows_root(&session.tree, Str{windows_root, strlen(windows_root)})) {
        fprintf(stderr, "jcc-frontend: --windows-root %s is too long\n", windows_root);
        return 2;
    }
    keyword_table_init(&keywords, &session, &keyword_arena);
    if (!parser_init(&parser, &keywords)) {
        fprintf(stderr, "jcc-frontend: cannot reserve memory\n");
        return 2;
    }
    bool image_ok = arena_place_end();
    Arena arena = {};
    Arena job_arena = {};
    Arena out_arena = {};
    Arena trace_arena = {};
    Arena share_arena = {};
    Sema sema = {};
    if (!arena_init(&arena, {.reserve_size = gigabytes(4), .name = "jcc-frontend"}) ||
        !arena_init(&job_arena, {.reserve_size = gigabytes(1), .name = "jcc-frontend jobs"}) ||
        !arena_init(&out_arena, {.reserve_size = gigabytes(4), .name = "jcc-frontend output"}) ||
        !arena_init(&trace_arena, {.reserve_size = gigabytes(4), .name = "jcc-frontend trace"}) ||
        (share && !arena_init(&share_arena, {.reserve_size = gigabytes(1), .name = "jcc-frontend share index"})) || !sema_init(&sema)) {
        fprintf(stderr, "jcc-frontend: cannot reserve memory\n");
        return 2;
    }
    Str list = {};
    if (!read_file(&arena, list_path, &list)) {
        fprintf(stderr, "jcc-frontend: cannot read %s\n", list_path);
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
            fprintf(stderr, "jcc-frontend: cannot read job %s\n", job.job_path.data);
            return 2;
        }
        jobs.push(job);
    }

    if (pch_out != nullptr) {
        // Precompile: the first job's prefix, preprocessed and parsed, and the image of it.
        if (jobs.count == 0 || !image_ok) {
            fprintf(stderr, "jcc-frontend: %s\n", jobs.count == 0 ? "no job to precompile" : "cannot place the arenas at fixed addresses");
            return 2;
        }
        Job job = jobs.data[0];
        job.options.prefix_only = true;
        job.options.prefix_includes = prefix_includes;
        auto t0 = std::chrono::steady_clock::now();
        if (!pp_begin(&pp, job.options)) return 2;
        pp_run(&pp);
        double pp_seconds = seconds_since(t0);
        parser_begin(&parser, &pp);
        bool ok = parse_translation_unit_tokens(&parser) && pp.error_count == 0;
        if (ok && parser.pack_depth != 0) {
            fprintf(stderr, "jcc-frontend: the forced includes leave a #pragma pack push open\n");
            ok = false;
        }
        double parse_seconds = seconds_since(t0);
        if (ok) {
            // What the compiles that start from the image need not go over again.
            SemaOptions options = {};
            options.default_pack = job.pack;
            options.mark_defaulted_values = 1;
            sema_begin(&sema, &parser, options);
            ir_look_over_prefix(&parser, &sema, &out_arena, &trace_arena);
        }
        double look_seconds = seconds_since(t0) - parse_seconds;
        if (!ok || !pch_write(pch_out, &pp, job.options, job.pack, 0)) {
            fprintf(stderr, "jcc-frontend: cannot precompile %s into %s (errors %u)\n", job.job_path.data, pch_out, parser.error_count + pp.error_count);
            return 1;
        }
        printf("pch %s parse %.4f pp %.4f look %.4f tokens %llu decls %u listed %u", pch_out, parse_seconds, pp_seconds, look_seconds,
               static_cast<unsigned long long>(parser.stats.tokens), parser.decls.count,
               parser.look_variables.count + parser.look_functions.count + parser.look_classes.count);
        if (pch_obj && ir) {
            // Its object: the module of the prefix alone, with only its exported functions.
            auto t1 = std::chrono::steady_clock::now();
            SemaOptions options = {};
            options.default_pack = job.pack;
            options.mark_defaulted_values = 1;
            options.warnings = warnings;
            options.strict = strict;
            sema_begin(&sema, &parser, options);
            IrOptions object_options = ir_options;
            object_options.prefix_decls = parser.decls.count;
            object_options.pch_object = true;
            object_options.default_libs = job.default_libs;
            IrStats ir_stats = {};
            Str text = ir_emit_module(&sema, &out_arena, &trace_arena, &ir_stats, object_options);
            char out_path[1024] = {};
            snprintf(out_path, sizeof(out_path), "%s.ll", pch_out);
            FILE* out = fopen(out_path, "wb");
            if (!out || fwrite(text.data, 1, text.len, out) != text.len || fclose(out) != 0) {
                fprintf(stderr, "jcc-frontend: cannot write %s\n", out_path);
                return 2;
            }
            printf(" sema %.4f functions %u generated %u", seconds_since(t1), ir_stats.functions, ir_stats.generated);
        }
        printf("\n");
        return 0;
    }

    int failed = 0;
    for (int pass = 0; pass < passes; ++pass) {
        bool last = pass + 1 == passes;
        double total_parse = 0;
        double total_sema = 0;
        u64 total_records = 0;
        u64 total_laid_out = 0;
        u64 total_instances = 0;
        u64 total_instances_laid_out = 0;
        for (const Job& job : jobs) {
            auto t0 = std::chrono::steady_clock::now();
            // From a precompiled prefix (the first job of the first pass only): its image, the
            // main file's tokens after it, and those parsed.
            bool from_pch = false;
            IrOptions job_ir_options = ir_options;
            if (share && ir) {
                arena_reset(&share_arena);
                job_ir_options.share_index = &share_arena;
            }
            PpOptions job_options = job.options;
            job_options.warnings = sema_pp_warnings(warnings);
            if (strict != 0) job_options.templates = kTemplatesAtOnce;
            job_ir_options.default_libs = job.default_libs;
            if (pch_in != nullptr && pass == 0 && &job == &jobs.data[0] && image_ok) {
                bool torn = false;
                from_pch = pch_read(pch_in, job_options, job.pack, 0, &torn);
                if (torn) {
                    fprintf(stderr, "jcc-frontend: %s ends early\n", pch_in);
                    return 2;
                }
                if (from_pch) {
                    file_tree_forget_listings(&session.tree);  // (files made since the image)
                    from_pch = pp_enter_main(&pp, job_options);
                    if (pch_obj) job_ir_options.prefix_decls = parser.decls.count;
                    if (pch_types) job_ir_options.prefix_types = parser.decls.count;
                } else {
                    printf("pch %s not for this job or this program: the headers are read\n", pch_in);
                }
            }
            // --pch-types, as the frontend route (server/cc_compile.cpp) does for a compile whose
            // precompiled header's object describes its types: the first forced include parsed
            // apart, then the rest.
            bool split = pch_types && !from_pch && job.options.forced_includes.count != 0;
            PpOptions first_options = job_options;
            if (split) {
                first_options.prefix_only = true;
                first_options.prefix_includes = 1;
            }
            if (!from_pch && !pp_begin(&pp, first_options)) {
                printf("job %s cannot be read\n", job.job_path.data);
                failed = 1;
                continue;
            }
            pp_run(&pp);
            double pp_seconds = seconds_since(t0);
            if (from_pch) {
                parser_append(&parser);
            } else {
                parser_begin(&parser, &pp);
            }
            bool ok = parse_translation_unit_tokens(&parser);
            if (split && ok && pp.error_count == 0 && parser.error_count == 0) {
                job_ir_options.prefix_types = parser.decls.count;
                ok = pp_enter_main(&pp, job_options);
                if (ok) {
                    pp_run(&pp);
                    parser_append(&parser);
                    ok = parse_translation_unit_tokens(&parser);
                }
            }
            double parse_seconds = seconds_since(t0);
            auto t1 = std::chrono::steady_clock::now();
            SemaOptions options = {};
            options.default_pack = job.pack;
            if (trace_path != nullptr && last) options.trace = &trace_arena;
            options.mark_defaulted_values = types ? 0 : 1;
            options.warnings = warnings;
            options.strict = strict;
            options.source_files_only = check_sources ? 1 : 0;
            options.main_file = job.options.main_file;
            sema_begin(&sema, &parser, options);
            double analyse_seconds = seconds_since(t1);
            arena_reset(&out_arena);
            IrStats ir_stats = {};
            Str text = vtables ? sema_print_vtables(&sema, &out_arena)
                       : ir ? ir_emit_module(&sema, &out_arena, &trace_arena, &ir_stats, job_ir_options)
                          : mangle ? sema_print_mangled(&sema, &out_arena)
                                   : types ? sema_print_expression_types(&sema, &out_arena) : sema_print_layouts(&sema, &out_arena);
            double sema_seconds = seconds_since(t1);
            double check_seconds = 0;
            if (ir && check_sources) {
                auto t2 = std::chrono::steady_clock::now();
                sema_check(&sema, &trace_arena);
                check_seconds = seconds_since(t2);
            }
            total_parse += parse_seconds;
            total_sema += sema_seconds;
            total_records += sema.stats.records;
            total_laid_out += sema.stats.laid_out;
            total_instances += sema.stats.instance_records;
            total_instances_laid_out += sema.stats.instance_laid_out;
            if (!last) continue;
            printf("job %s parse %.4f sema %.4f records %llu laid_out %llu instances %llu laid_out %llu types %llu", job.job_path.data,
                   parse_seconds, sema_seconds, static_cast<unsigned long long>(sema.stats.records),
                   static_cast<unsigned long long>(sema.stats.laid_out), static_cast<unsigned long long>(sema.stats.instance_records),
                   static_cast<unsigned long long>(sema.stats.instance_laid_out), static_cast<unsigned long long>(sema.stats.types));
            for (u32 w = 1; w < static_cast<u32>(Why::Count); ++w) {
                if (sema.stats.not_laid_out[w] != 0) {
                    printf(" %s %llu", why_name(static_cast<Why>(w)), static_cast<unsigned long long>(sema.stats.not_laid_out[w]));
                }
            }
            if (ir) printf(" functions %u generated %u", ir_stats.functions, ir_stats.generated);
            // Where the time went: the preprocessor's share of parse, and sema_begin's of sema (the
            // rest of sema is the output, which with --ir is the module and the analysis it asks for).
            printf(" pp %.4f begin %.4f", pp_seconds, analyse_seconds);
            if (check_sources) printf(" checked %.4f", check_seconds);
            printf(" errors %u\n", parser.error_count + pp.error_count + sema.error_count);
            // (Where they are: the preprocessor's, as many as it kept; the first few of the parser's.)
            for (u32 i = 0; i < pp.diags.count; ++i) {
                Str file = str_lit("?");
                u32 line = 0;
                pp_presumed(&pp, pp.diags.data[i].loc, &file, &line);
                printf("  error %.*s(%u): %.*s\n", static_cast<int>(file.len), file.data, line, static_cast<int>(pp.diags.data[i].message.len), pp.diags.data[i].message.data);
            }
            for (u32 i = 0; i < parser.diags.count && i < 32; ++i) {
                Str file = {};
                u32 line = 0;
                u32 tok = parser.diags.data[i].tok;
                // (clang reports a missing punctuator just after the token before it, which can be on the
                // line above.)
                const char* msg = parser.diags.data[i].message;
                bool after_previous = tok > 0 && strncmp(msg, "expected '", 10) == 0 && strchr(";)],(", msg[10]) != nullptr && msg[11] == '\'';
                parse_token_error_place(&parser, after_previous ? tok - 1 : tok, &file, &line);  // (a macro's: where it is used)
                const Str macro = parse_token_macro_name(&parser, after_previous ? tok - 1 : tok);
                printf("  error %.*s(%u): %s%s%.*s, at:", static_cast<int>(file.len), file.data, line, parser.diags.data[i].message, macro.len != 0 ? " in the macro " : "", static_cast<int>(macro.len), macro.data);
                // (The tokens around it, as macros made them.)
                for (u32 k = tok >= 6 ? tok - 6 : 0; k < tok + 4 && k < parser.toks.count; ++k) {
                    Str spelled = pp_spelling(&pp, &arena, parser.toks.data[k]);
                    printf(k == tok ? " [%.*s]" : " %.*s", static_cast<int>(spelled.len), spelled.data);
                }
                printf("\n");
            }
            for (u32 i = 0; i < pp.warnings.count; ++i) {
                Str file = str_lit("?");
                u32 line = 0;
                pp_presumed(&pp, pp.warnings.data[i].loc, &file, &line);
                printf("  %s %.*s(%u): %.*s\n", (pp.warnings_as_errors >> i) & 1 ? "error" : "warning", static_cast<int>(file.len), file.data, line, static_cast<int>(pp.warnings.data[i].message.len), pp.warnings.data[i].message.data);
            }
            for (u32 i = 0; i < sema.diags.count; ++i) {
                Str file = {};
                u32 line = 0;
                // (What a macro writes is reported at the macro's use, as clang does.)
                if (sema.diags.data[i].severity == static_cast<u8>(DiagSeverity::Error)) parse_token_error_place(&parser, sema.diags.data[i].tok, &file, &line);
                else parse_token_use(&parser, sema.diags.data[i].tok, &file, &line);
                const Str macro = sema.diags.data[i].severity == static_cast<u8>(DiagSeverity::Error) ? parse_token_macro_name(&parser, sema.diags.data[i].tok) : Str{};
                printf("  %s %.*s(%u): %s%s%.*s\n", sema.diags.data[i].severity == static_cast<u8>(DiagSeverity::Error) ? "error" : "warning",
                       static_cast<int>(file.len), file.data, line, sema_diag_text(static_cast<DiagCode>(sema.diags.data[i].code)), macro.len != 0 ? " in the macro " : "", static_cast<int>(macro.len), macro.data);
            }
            if (write_messages) {
                messages.cwd = job.options.cwd;
                // (As the compiler, which leaves out what sema says of a file whose syntax is wrong.)
                const bool syntax = pp.error_count != 0 || parser.error_count != 0;
                const Str written = syntax || sema.error_count != 0 ? sema_write_messages(&parser, syntax ? nullptr : &sema, &out_arena, messages) : sema_write_warnings(&sema, &out_arena, messages);
                printf("messages, %u of them errors:\n%.*s", sema_warnings_as_errors(&sema, messages.as_errors), static_cast<int>(written.len), written.data);
            }
            if (!ok || pp.error_count != 0) failed = 1;
            char out_path[1024] = {};
            snprintf(out_path, sizeof(out_path), "%s%s", job.out_path.data, vtables ? ".vtables" : ir ? ".ll" : mangle ? ".mangled" : types ? ".types" : "");
            if (types) {
                char list_path_out[1024] = {};
                snprintf(list_path_out, sizeof(list_path_out), "%s.typedefs", job.out_path.data);
                Str typedefs = sema_print_typedefs(&sema, &out_arena);
                FILE* list_out = fopen(list_path_out, "wb");
                if (!list_out) {
                    fprintf(stderr, "jcc-frontend: cannot write %s\n", list_path_out);
                    return 2;
                }
                fwrite(typedefs.data, 1, typedefs.len, list_out);
                fclose(list_out);
            }
            FILE* out = fopen(out_path, "wb");
            if (!out) {
                fprintf(stderr, "jcc-frontend: cannot write %s\n", out_path);
                return 2;
            }
            fwrite(text.data, 1, text.len, out);
            fclose(out);
            if (job_ir_options.share_index != nullptr) {
                char share_path[1024] = {};
                snprintf(share_path, sizeof(share_path), "%s.share", job.out_path.data);
                FILE* share_out = fopen(share_path, "wb");
                if (!share_out) {
                    fprintf(stderr, "jcc-frontend: cannot write %s\n", share_path);
                    return 2;
                }
                fwrite(share_arena.base, 1, arena_pos(&share_arena), share_out);
                fclose(share_out);
            }
        }
        printf("pass %d parse %.4f sema %.4f records %llu laid_out %llu instances %llu laid_out %llu\n", pass, total_parse, total_sema,
               static_cast<unsigned long long>(total_records), static_cast<unsigned long long>(total_laid_out),
               static_cast<unsigned long long>(total_instances), static_cast<unsigned long long>(total_instances_laid_out));
    }
    if (trace_path != nullptr) {
        FILE* out = fopen(trace_path, "wb");
        if (!out) {
            fprintf(stderr, "jcc-frontend: cannot write %s\n", trace_path);
            return 2;
        }
        fwrite(trace_arena.base, 1, trace_arena.pos, out);
        fclose(out);
    }
    if (deps_path != nullptr) {
        FILE* out = fopen(deps_path, "wb");
        if (!out) {
            fprintf(stderr, "jcc-frontend: cannot write %s\n", deps_path);
            return 2;
        }
        const FileTree* tree = &session.tree;
        for (u32 node = FileTree::kRoot + 1; node < tree->nodes.count; ++node) {
            const FsNode& n = tree->nodes.data[node];
            bool read = n.file != 0 && !(n.flags & kFsVirtual);
            if (!read && !(n.flags & kFsFound)) continue;
            u64 mark = arena_pos(&arena);
            Str path = file_tree_path(tree, &arena, node);
            fprintf(out, "%.*s\n", static_cast<int>(path.len), path.data);
            arena_reset_to(&arena, mark);
        }
        fclose(out);
    }
    return failed;
}
