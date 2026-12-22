// `ucc-backend object-stubs`: an object with the module's data and, for every function it defines,
// one byte of code (`ret`). It is how the object writer (coff.h) is tested without the code
// generator: compared with LLVM's object, everything that is not code must be the same.
#include "backend/object_stubs.h"

#include "backend/coff.h"
#include "backend/ir_read.h"
#include "backend/ir_verify.h"

#include <cstdio>

namespace uc::be {

#if !__has_include("backend/codegen.cpp")
// ==== TEMPORARY: until codegen.cpp is in the tree. Delete this block with its first commit. ====
bool codegen_init(Codegen* cg) {
    for (Arena& arena : cg->arenas) {
        if (!arena_init(&arena, {.reserve_size = gigabytes(4), .name = "code tables"})) return false;
    }
    if (!arena_init(&cg->misc, {.reserve_size = gigabytes(4), .name = "code strings"})) return false;
    if (!arena_init(&cg->scratch, {.reserve_size = gigabytes(4), .name = "code scratch"})) return false;
    codegen_reset(cg);
    return true;
}
void codegen_destroy(Codegen* cg) {
    for (Arena& arena : cg->arenas) arena_destroy(&arena);
    arena_destroy(&cg->misc);
    arena_destroy(&cg->scratch);
    *cg = {};
}
void codegen_reset(Codegen* cg) {
    for (Arena& arena : cg->arenas) arena_reset(&arena);
    arena_reset(&cg->misc);
    arena_reset(&cg->scratch);
    cg->code.init(&cg->arenas[0]);
    cg->relocs.init(&cg->arenas[1]);
    cg->unwind.init(&cg->arenas[2]);
    cg->functions.init(&cg->arenas[3]);
    cg->pool.init(&cg->arenas[4]);
    cg->pool_data.init(&cg->arenas[5]);
    cg->pool_relocs.init(&cg->arenas[6]);
    cg->externs.init(&cg->arenas[7]);
    cg->labels.init(&cg->arenas[8]);
    cg->pool_index.init(&cg->misc);
}
// ==== end of the temporary block ====
#endif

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

bool write_stubs(Module* m, Codegen* cg, const char* input, const char* output, Arena* files, Arena* scratch) {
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
    fill_stubs(cg, m);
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

int object_stubs_main(int argc, char** argv, Module* m, Arena* files, Arena* scratch) {
    Codegen* cg = push_struct_zero<Codegen>(scratch);
    if (!codegen_init(cg)) {
        fprintf(stderr, "ucc-backend: cannot reserve memory\n");
        return 1;
    }
    int status = 0;
    for (int i = 0; i < argc; i += 3) {
        if (i + 2 >= argc || strcmp(argv[i + 1], "-o") != 0) {
            fprintf(stderr, "usage: ucc-backend object-stubs <module.ll> -o <out.obj> [<module.ll> -o <out.obj> ...]\n");
            status = 1;
            break;
        }
        if (!write_stubs(m, cg, argv[i], argv[i + 2], files, scratch)) status = 1;
    }
    codegen_destroy(cg);
    return status;
}

}  // namespace uc::be
