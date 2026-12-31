// A module's text to an object with our own backend: ir_read, ir_verify, coro_lower, codegen and
// coff_write in a row, with the memory they need. jcc.exe calls it in its own process (server/cc_compile.cpp);
// `jcc-backend compile` and `object-stubs <module.ll> -o <out.obj> ...` are it as a program.
#pragma once

#include "backend/coff.h"
#include "backend/codegen.h"
#include "backend/ir.h"
#include "backend/opt.h"

namespace uc::be {

// The optimizer (opt.h). Zero: the code is generated from the module as it is.
struct OptSettings {
    OptOptions options;
    u8 optimize;
    u8 check;  // verify what it made, for tests
    u8 twice;  // generate every function twice and keep the second, for tests: the code is the same
    u8 random_hints;  // say of branches at random that they seldom go one way, for tests
};
UC_ASSERT_PLAIN_DATA(OptSettings);

// What compiling a module needs. backend_init reserves it all; a Backend compiles any number of
// modules, one after another.
struct Backend {
    Module module;
    Codegen codegen;
    Arena scratch;  // the reader's, the verifier's and the object writer's; empty between them
    Arena object;   // the object's bytes
    OptSettings opt;
    u32 more_features;  // see Module
    CoffOptions sections;
};
UC_ASSERT_PLAIN_DATA(Backend);

bool backend_init(Backend* b);
void backend_destroy(Backend* b);

// Why a module did not become an object.
struct BackendError {
    char message[384];
    Str function;  // the function it is about, or empty; valid until the module is reset
    u32 line, column;  // in the text, when it could not be read; else 0
};
UC_ASSERT_PLAIN_DATA(BackendError);

// The three steps, separate so that a caller can time them; each needs the one before it to have
// succeeded.
//
// Reads and verifies the module. `text` is followed by 16 readable bytes, the first of them zero, and
// outlives the other steps (ir_read).
bool backend_read(Backend* b, Str text, BackendError* error);
// The code of its functions.
bool backend_generate(Backend* b, BackendError* error);
// The object file's bytes, valid until the next module. Data null if it could not be written.
Str backend_object(Backend* b, BackendError* error);

// Reads one argument that says how to optimize: --opt, --no-pass=<letters>, --opt-limit=<n>, --opt-check, --twice, --random-hints. False when
// it is not one of them.
bool backend_opt_argument(OptSettings* opt, const char* argument);
// Makes the module's coroutines ordinary functions and, if asked for, optimizes it: what backend_generate does
// before it generates code.
bool backend_prepare(Backend* b, BackendError* error);

// `argv` holds the arguments after the command, those of backend_opt_argument, --function-sections and --data-sections (CoffOptions) first: a module, -o, its object, any number of times.
// Returns the exit status.
int compile_main(bool stubs, int argc, char** argv);
// `jcc-backend opt`: a module's text to the text of the module the code would be generated from.
int opt_main(int argc, char** argv);

// `jcc-backend times`: how long each step takes for each module (compile.cpp).
int times_main(int argc, char** argv);

}  // namespace uc::be
