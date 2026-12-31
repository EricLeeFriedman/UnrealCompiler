// `jcc-backend compile`: a module to an object with our own backend.
// `jcc-backend object-stubs`: the same with one byte of code (`ret`) for every function. It is how
// the object writer (coff.h) is tested without the code generator: compared with LLVM's object,
// everything that is not code must be the same.
#include "backend/compile.h"

#include "backend/coff.h"
#include "backend/coro.h"
#include "backend/ir_print.h"
#include "backend/ir_read.h"
#include "backend/ir_verify.h"

#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>

namespace uc::be {

// (What a message about a function starts with; compile_module puts the function's name after it.)
static const char kNotGenerated[] = "not generated: ";

bool backend_init(Backend* b) {
    return module_init(&b->module) && codegen_init(&b->codegen) &&
           arena_init(&b->scratch, {.reserve_size = gigabytes(16), .commit_chunk = megabytes(1), .name = "backend scratch"}) &&
           arena_init(&b->object, {.reserve_size = gigabytes(16), .commit_chunk = megabytes(1), .name = "object file"});
}

void backend_destroy(Backend* b) {
    module_destroy(&b->module);
    codegen_destroy(&b->codegen);
    arena_destroy(&b->scratch);
    arena_destroy(&b->object);
}

bool backend_read(Backend* b, Str text, BackendError* error) {
    module_reset(&b->module);
    b->module.more_features = b->more_features;
    codegen_reset(&b->codegen);
    ReadError read_error = {};
    if (!ir_read(&b->module, text, &b->scratch, &read_error)) {
        snprintf(error->message, sizeof(error->message), "not read: %s", read_error.message);
        error->line = read_error.line;
        error->column = read_error.column;
        return false;
    }
    VerifyError verify_error = {};
    if (!ir_verify(&b->module, &b->scratch, &verify_error)) {
        snprintf(error->message, sizeof(error->message), "not valid: %s", verify_error.message);
        return false;
    }
    return true;
}

bool backend_opt_argument(OptSettings* opt, const char* argument) {
    static const char passes[] = "--no-pass=", limit[] = "--opt-limit=";
    if (strcmp(argument, "--opt") == 0) opt->optimize = 1;
    else if (strcmp(argument, "--opt-check") == 0) opt->check = 1;
    else if (strcmp(argument, "--twice") == 0) opt->twice = 1;
    else if (strcmp(argument, "--random-hints") == 0) opt->random_hints = 1;
    else if (strncmp(argument, passes, strlen(passes)) == 0) return opt_passes(argument + strlen(passes), &opt->options.off);
    else if (strncmp(argument, limit, strlen(limit)) == 0) opt->options.limit = static_cast<u32>(strtoul(argument + strlen(limit), nullptr, 10));
    else return false;
    return true;
}

// Says of about half the conditional branches that the program seldom goes one of their ways. No program does anything else for it.
static void put_random_hints(Module* m) {
    for (u32 i = 0; i < m->insts.count; i++) {
        Inst* inst = &m->insts.data[i];
        const u32 pick = i * 2654435761u >> 30;
        if (inst->op == OP_CONDBR && pick < 2) inst->flags = pick ? BR_SELDOM_YES : BR_SELDOM_NO;
    }
}

bool backend_prepare(Backend* b, BackendError* error) {
    CoroError coro_error = {};
    if (!coro_lower(&b->module, &b->scratch, &coro_error)) {
        snprintf(error->message, sizeof(error->message), "%s%s", kNotGenerated, coro_error.message);
        error->function = symbol_name(&b->module, b->module.functions[coro_error.function].symbol);
        return false;
    }
    if (b->opt.random_hints) put_random_hints(&b->module);
    if (!b->opt.optimize) return true;
    opt_module(&b->module, b->opt.options, &b->scratch);
    VerifyError verify_error = {};
    if (b->opt.check && !(ir_verify(&b->module, &b->scratch, &verify_error) && ir_verify_flow(&b->module, &b->scratch, &verify_error))) {
        snprintf(error->message, sizeof(error->message), "not valid once optimized: %s", verify_error.message);
        return false;
    }
    return true;
}

bool backend_generate(Backend* b, BackendError* error) {
    if (!backend_prepare(b, error)) return false;
    CodegenError codegen_error = {};
    b->codegen.keep_variables = !b->opt.optimize;
    b->codegen.twice = b->opt.twice;
    if (codegen_module(&b->codegen, &b->module, &codegen_error)) return true;
    snprintf(error->message, sizeof(error->message), "%s%s", kNotGenerated, codegen_error.message);
    error->function = symbol_name(&b->module, b->module.functions[codegen_error.function].symbol);
    return false;
}

Str backend_object(Backend* b, BackendError* error) {
    arena_reset(&b->object);
    CoffError coff_error = {};
    Str object = coff_write(&b->module, &b->codegen, b->sections, &b->object, &b->scratch, &coff_error);
    if (!object.data) snprintf(error->message, sizeof(error->message), "not written: %s", coff_error.message);
    return object;
}

namespace {

// One `ret` for every function that goes in the object, and a label for every block whose address the
// module takes.
void fill_stubs(Codegen* cg, const Module* m) {
    for (u32 i = 1; i < m->functions.count; i++) {
        FunctionCode f = {};
        f.function = i;
        f.code = cg->code.push(0xC3);
        f.code_size = 1;
        cg->functions.push(f);
    }
    for (const RareReloc& r : m->rare_relocs) {
        if (r.addr.block) cg->labels.push(BlockLabel{r.addr.symbol, r.addr.block - 1, 0});
        if (r.addr.minus_block) cg->labels.push(BlockLabel{r.addr.minus, r.addr.minus_block - 1, 0});
    }
}

void print_error(const char* input, const BackendError& e) {
    if (e.line) fprintf(stderr, "%s:%u:%u: %s\n", input, e.line, e.column, e.message);
    else if (!e.function.len) fprintf(stderr, "%s: %s\n", input, e.message);
    // ("not generated: <function>: <why>")
    else fprintf(stderr, "%s: not generated: %.*s: %s\n", input, static_cast<int>(e.function.len), e.function.data, e.message + strlen(kNotGenerated));
}

bool write_output(const char* path, Str object) {
    FILE* f = fopen(path, "wb");
    bool written = f && fwrite(object.data, 1, object.len, f) == object.len;
    if (f && fclose(f) != 0) written = false;
    if (!written) fprintf(stderr, "jcc-backend: cannot write %s\n", path);
    return written;
}

bool compile_module(Backend* b, Arena* files, bool stubs, const char* input, const char* output) {
    arena_reset(files);
    Str text = read_file(files, input);
    if (!text.data) {
        fprintf(stderr, "jcc-backend: cannot read %s\n", input);
        return false;
    }
    BackendError error = {};
    bool ok = backend_read(b, text, &error);
    if (ok && stubs) fill_stubs(&b->codegen, &b->module);
    else if (ok) ok = backend_generate(b, &error);
    Str object = ok ? backend_object(b, &error) : Str{};
    if (!object.data) {
        print_error(input, error);
        return false;
    }
    return write_output(output, object);
}

// A Backend and an arena for the files, or null with a message.
Backend* program_backend(Arena* roots, Arena* files) {
    if (arena_init(roots, {.reserve_size = megabytes(64), .name = "backend program"}) &&
        arena_init(files, {.reserve_size = gigabytes(64), .commit_chunk = megabytes(4), .name = "module text"})) {
        Backend* b = push_struct_zero<Backend>(roots);
        if (backend_init(b)) return b;
    }
    fprintf(stderr, "jcc-backend: cannot reserve memory\n");
    return nullptr;
}

u64 now_ns() {
    return static_cast<u64>(std::chrono::duration_cast<std::chrono::nanoseconds>(std::chrono::steady_clock::now().time_since_epoch()).count());
}

}  // namespace

int compile_main(bool stubs, int argc, char** argv) {
    Arena roots = {}, files = {};
    Backend* b = program_backend(&roots, &files);
    if (!b) return 1;
    int status = 0;
    int first = 0;
    for (; first < argc; first++) {
        if (strcmp(argv[first], "--function-sections") == 0) b->sections.function_sections = 1;
        else if (strcmp(argv[first], "--data-sections") == 0) b->sections.data_sections = 1;
        else if (!backend_opt_argument(&b->opt, argv[first])) break;
    }
    for (int i = first; i < argc || i == first; i += 3) {
        if (i + 2 >= argc || strcmp(argv[i + 1], "-o") != 0) {
            fprintf(stderr, "usage: jcc-backend %s [--opt] [--no-pass=<letters>] [--opt-limit=<n>] [--opt-check] [--function-sections] [--data-sections] <module.ll> -o <out.obj> [<module.ll> -o <out.obj> ...]\n", stubs ? "object-stubs" : "compile");
            status = 1;
            break;
        }
        if (!compile_module(b, &files, stubs, argv[i], argv[i + 2])) status = 1;
    }
    backend_destroy(b);
    arena_destroy(&files);
    arena_destroy(&roots);
    return status;
}

int opt_main(int argc, char** argv) {
    Arena roots = {}, files = {};
    Backend* b = program_backend(&roots, &files);
    if (!b) return 1;
    b->opt.optimize = b->opt.check = 1;
    int first = 0;
    while (first < argc && backend_opt_argument(&b->opt, argv[first])) first++;
    int status = 0;
    if (argc - first != 3 || strcmp(argv[first + 1], "-o") != 0) {
        fprintf(stderr, "usage: jcc-backend opt [--no-pass=<letters>] [--opt-limit=<n>] <module.ll> -o <out.ll>\n");
        status = 1;
    } else if (Str text = read_file(&files, argv[first]); !text.data) {
        fprintf(stderr, "jcc-backend: cannot read %s\n", argv[first]);
        status = 1;
    } else {
        BackendError error = {};
        bool ok = backend_read(b, text, &error) && backend_prepare(b, &error);
        if (!ok) print_error(argv[first], error);
        if (!ok || !write_output(argv[first + 2], ir_print(&b->module, &files))) status = 1;
    }
    backend_destroy(b);
    arena_destroy(&files);
    arena_destroy(&roots);
    return status;
}

// Prints a line for each module: its path, then microseconds to read and verify it, to generate its
// code, to lay out the object and to write the file (the best of --repeat), then the module's and the
// object's bytes, its functions and its instructions, all with a tab between. A module that does not compile has "-" and the reason
// after its path. tools/backend/compare_cost.py sets these beside LLVM's.
int times_main(int argc, char** argv) {
    Arena roots = {}, files = {};
    Backend* b = program_backend(&roots, &files);
    if (!b) return 1;
    int repeat = 1;
    const char* output = nullptr;
    int at = 0;
    for (; at < argc && argv[at][0] == '-'; at++) {
        if (strcmp(argv[at], "--repeat") == 0 && at + 1 < argc) repeat = atoi(argv[++at]);
        else if (strcmp(argv[at], "-o") == 0 && at + 1 < argc) output = argv[++at];
        else if (!backend_opt_argument(&b->opt, argv[at])) at = argc;
    }
    if (at >= argc || !output || repeat < 1) {
        fprintf(stderr, "usage: jcc-backend times [--repeat N] -o <file for the objects, overwritten> <module.ll> ...\n");
        return 1;
    }
    int status = 0;
    for (; at < argc; at++) {
        arena_reset(&files);
        Str text = read_file(&files, argv[at]);
        if (!text.data) {
            printf("%s\t-\tcannot be read\n", argv[at]);
            status = 1;
            continue;
        }
        u64 best[4] = {};
        u64 best_total = ~u64{0};
        Str object = {};
        BackendError error = {};
        for (int pass = 0; pass < repeat; pass++) {
            u64 t0 = now_ns();
            bool ok = backend_read(b, text, &error);
            u64 t1 = now_ns();
            ok = ok && backend_generate(b, &error);
            u64 t2 = now_ns();
            object = ok ? backend_object(b, &error) : Str{};
            u64 t3 = now_ns();
            if (!object.data || !write_output(output, object)) break;
            u64 t4 = now_ns();
            // (The four steps of the quickest pass, so that they add up to a time that was measured.)
            if (t4 - t0 < best_total) {
                best_total = t4 - t0;
                best[0] = t1 - t0;
                best[1] = t2 - t1;
                best[2] = t3 - t2;
                best[3] = t4 - t3;
            }
        }
        if (best_total == ~u64{0}) {
            printf("%s\t-\t%s\t%.*s\n", argv[at], object.data ? "the object file cannot be written" : error.message, static_cast<int>(error.function.len), error.function.data);
            status = 1;
            continue;
        }
        printf("%s\t%.1f\t%.1f\t%.1f\t%.1f\t%llu\t%llu\t%u\t%u\n", argv[at], static_cast<double>(best[0]) / 1e3, static_cast<double>(best[1]) / 1e3,
               static_cast<double>(best[2]) / 1e3, static_cast<double>(best[3]) / 1e3, static_cast<unsigned long long>(text.len),
               static_cast<unsigned long long>(object.len), b->codegen.functions.count, b->module.insts.count);
    }
    backend_destroy(b);
    arena_destroy(&files);
    arena_destroy(&roots);
    return status;
}

}  // namespace uc::be
