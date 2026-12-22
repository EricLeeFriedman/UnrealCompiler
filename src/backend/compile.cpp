// `ucc-backend compile`: a module to an object with our own backend.
// `ucc-backend object-stubs`: the same with one byte of code (`ret`) for every function. It is how
// the object writer (coff.h) is tested without the code generator: compared with LLVM's object,
// everything that is not code must be the same.
#include "backend/compile.h"

#include "backend/coff.h"
#include "backend/coro.h"
#include "backend/ir_read.h"
#include "backend/ir_verify.h"

#include <cstdio>

namespace uc::be {

namespace {

// One `ret` for every function that goes in the object, and a label for every block whose address the
// module takes.
void fill_stubs(Codegen* cg, const Module* m) {
    for (u32 i = 1; i < m->functions.count; i++) {
        FunctionCode f = {};
        f.function = i;
        f.code = cg->code.push(0xC3);
        f.code_size = 1;
        f.body_size = 1;
        cg->functions.push(f);
    }
    for (const RareReloc& r : m->rare_relocs) {
        if (r.addr.block) cg->labels.push(BlockLabel{r.addr.symbol, r.addr.block - 1, 0});
        if (r.addr.minus_block) cg->labels.push(BlockLabel{r.addr.minus, r.addr.minus_block - 1, 0});
    }
}

bool compile_module(Module* m, Codegen* cg, bool stubs, const char* input, const char* output, Arena* files, Arena* scratch) {
    arena_reset(files);
    module_reset(m);
    codegen_reset(cg);
    Str text = read_file(files, input);
    if (!text.data) {
        fprintf(stderr, "ucc-backend: cannot read %s\n", input);
        return false;
    }
    ReadError read_error = {};
    if (!ir_read(m, text, scratch, &read_error)) {
        fprintf(stderr, "%s:%u:%u: not read: %s\n", input, read_error.line, read_error.column, read_error.message);
        return false;
    }
    VerifyError verify_error = {};
    if (!ir_verify(m, scratch, &verify_error)) {
        fprintf(stderr, "%s: not valid: %s\n", input, verify_error.message);
        return false;
    }
    if (stubs) {
        fill_stubs(cg, m);
    } else {
        CoroError coro_error = {};
        if (!coro_lower(m, scratch, &coro_error)) {
            Str name = symbol_name(m, m->functions[coro_error.function].symbol);
            fprintf(stderr, "%s: not generated: %.*s: %s\n", input, static_cast<int>(name.len), name.data, coro_error.message);
            return false;
        }
        CodegenError error = {};
        if (!codegen_module(cg, m, &error)) {
            Str name = symbol_name(m, m->functions[error.function].symbol);
            fprintf(stderr, "%s: not generated: %.*s: %s\n", input, static_cast<int>(name.len), name.data, error.message);
            return false;
        }
    }
    CoffError coff_error = {};
    Str object = coff_write(m, cg, files, scratch, &coff_error);
    if (!object.data) {
        fprintf(stderr, "%s: not written: %s\n", input, coff_error.message);
        return false;
    }
    FILE* f = fopen(output, "wb");
    bool written = f && fwrite(object.data, 1, object.len, f) == object.len;
    if (f && fclose(f) != 0) written = false;
    if (!written) fprintf(stderr, "ucc-backend: cannot write %s\n", output);
    return written;
}

}  // namespace

int compile_main(bool stubs, int argc, char** argv, Module* m, Arena* files, Arena* scratch) {
    Codegen* cg = push_struct_zero<Codegen>(scratch);
    if (!codegen_init(cg)) {
        fprintf(stderr, "ucc-backend: cannot reserve memory\n");
        return 1;
    }
    if (!stubs && argc > 0 && strcmp(argv[0], "--no-handlers") == 0) {
        cg->no_handlers = true;
        argc--;
        argv++;
    }
    int status = 0;
    for (int i = 0; i < argc; i += 3) {
        if (i + 2 >= argc || strcmp(argv[i + 1], "-o") != 0) {
            fprintf(stderr, "usage: ucc-backend %s%s <module.ll> -o <out.obj> [<module.ll> -o <out.obj> ...]\n", stubs ? "object-stubs" : "compile", stubs ? "" : " [--no-handlers]");
            status = 1;
            break;
        }
        if (!compile_module(m, cg, stubs, argv[i], argv[i + 2], files, scratch)) status = 1;
    }
    codegen_destroy(cg);
    return status;
}

}  // namespace uc::be
