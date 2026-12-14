// Reading a clang-cl compile's arguments the way tools/sema/compile_suite.py write_job reads UBT's: what
// the frontend route needs to compile it (cc_compile.h), or why it goes to clang-cl instead.
//
// The steps match the Python ones so that a job made here is the job tools/bench/full_build.py
// makes from the same action: cc_split is clang_args.split_command_line, cc_expand is
// expand_response_files, and cc_read is preprocess_only and compare_with_clang.split_job, with
// write_job's packing, runtime libraries and -resource-dir include directory.
#pragma once

#include "base/core.h"
#include "server/os.h"

namespace uc::ucc {

struct CcCompile {
    Str source;               // the one .cpp file
    Str object;               // /Fo
    Str depfile;              // /clang:-MF, empty if none: the Makefile-style list of what was read
    Slice<Str> include_dirs;  // /I, in order
    Slice<Str> system_dirs;   // -resource-dir=<d> as <d>\include first, then /imsvc, /external:I, -isystem
    Slice<Str> forced_includes;
    // Every other argument, outputs and precompiled-header options left out: what clang-cl is
    // given to list its predefined macros for this compile (/D, /U, the target and language flags).
    Slice<Str> rest;
    u32 pack;                 // /Zp<n>; a bare /Zp is 1; 0 if none
    Slice<Str> default_libs;  // compile_suite.py runtime_libraries: libcmt (or msvcrt, ...) and oldnames
    // 0 when our frontend takes it; otherwise why clang-cl compiles it, for the log.
    const char* not_ours;
};
UC_ASSERT_PLAIN_DATA(CcCompile);

// Splits a command line or a response file as clang-cl does on Windows: white space separates,
// double quotes group, and backslashes escape only a quote (2n backslashes and a quote are n
// backslashes and a quote that groups; 2n+1 are n and a literal quote).
Slice<Str> cc_split(Arena* arena, Str text);

// The arguments joined into one command line, each quoted where it needs it so that cc_split (and
// CommandLineToArgvW) gives them back: for a response file, and for a command line on Windows.
Str cc_join(Arena* arena, Slice<Str> args);

// The arguments as os_client_capture leaves them (Windows: the command-line tail, split as above;
// POSIX: the NUL-separated list).
Slice<Str> cc_args_from_native(Arena* arena, Bytes args);

// Replaces each @file with the arguments in it, recursively, files read as UTF-8 (a BOM is
// skipped) relative to the current directory. False, with `unreadable` set, if one cannot be read.
bool cc_expand(Arena* arena, Slice<Str> args, Slice<Str>* out, Str* unreadable);

// Reads the expanded arguments of one compile. A compile goes to our frontend only when it
// compiles one .cpp file to an object (/c, /Fo<file>.obj) and does nothing else: no PCH
// creation (/Yc), no preprocessing only (/E, /EP, /P), no listing (/FA, /showIncludes), no C
// (/TC, /Tc), no analysis.
CcCompile cc_read(Arena* arena, Slice<Str> args);

}  // namespace uc::ucc
