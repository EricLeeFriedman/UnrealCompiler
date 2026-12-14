// The frontend route: a clang-cl compile of a .cpp file to an object, done by our frontend and
// LLVM instead of clang-cl, as tools/bench/full_build.py does for a whole build.
//
// The shim installed as clang-cl.exe (shim_main.cpp) takes this route when ucc.cfg sets
// `frontend = 1` and cc_read says the compile is one it can do. It starts itself again as
// `clang-cl.exe --ucc-frontend <the same arguments>`, and that process runs cc_compile:
//
//   1. The arguments, with their response files, become what a ucc-frontend job file holds
//      (tools/sema/compile_suite.py write_job): the folder, the source, the include and system
//      directories, the forced includes, the packing and the runtime libraries.
//   2. The predefined macros come from the real clang-cl for the compile's own flags (/D, the
//      target, the language), listed once per distinct set of flags and kept in the cache folder
//      (predefines_<hash>.h), as full_build.py keeps one file per set.
//   3. Our frontend (preprocessor, parser, semantic analysis, IR) runs in this process.
//   4. LLVM makes the object from the module at the build's optimisation (full_build.py's
//      BACKEND_FLAGS: -O2), written where /Fo says. The module is <object>.ucc.ll until then.
//   5. With /clang:-MF<file>, that file lists everything the compile read, as clang-cl's -MD
//      does, for UBT's dependency checks.
//
// Anything short of a complete object (an error, a function or initializer not generated, LLVM
// refusing the module, a crash, the time limit) ends the process with a non-zero code, and the
// shim then hands the compile to clang-cl as it would without the route. A C file or anything
// else cc_read turns down goes to clang-cl too.
//
// A compile that creates a precompiled header (/Yc, /Fp<file>.pch) is ours as well. Its object
// is the one clang-cl's /Yc makes with -fpch-debuginfo: the header's exported functions, and
// with debug info every class the header defines (IrOptions::pch_object). Its .pch is not an
// image of the header but a short file of ours (kCcPchMagic, cc_args.h): our compiles that use
// the PCH read the header itself. When clang-cl has to compile one of those after all, the shim
// passes it the forced includes so that clang does not try to read that .pch
// (cc_without_our_pchs).
#pragma once

#include "server/cc_args.h"

namespace uc::ucc {

// Exit codes of the --ucc-frontend process: why clang-cl has to compile it after all. Any other
// non-zero code is a crash.
enum : i32 {
    kCcNotOurs = 70,        // cc_read turned it down
    kCcSetupFailed = 71,    // a response file, the cache folder or memory
    kCcNoPredefines = 72,   // clang-cl could not list the predefined macros
    kCcErrors = 73,         // our frontend reported errors
    kCcIncomplete = 74,     // the module leaves something out ("; not generated")
    kCcLlvmFailed = 75,     // LLVM did not make the object
    kCcWriteFailed = 76,    // the module or the dependency file could not be written
};

// Where the route finds its tools. Zero values are not usable: the shim fills every path in.
struct CcSettings {
    OsStr real_compiler;  // clang-cl, for the predefined macros
    OsStr clang;          // clang, for the LLVM step
    OsStr cache_dir;
    OsStr scratch_dir;    // where files that nothing reads after this compile go (the module and
                          //   the predefines' response file); empty: beside the object and in
                          //   cache_dir. Under UBA, the temporary folder (docs/distributed-builds.md)
    bool debug_info;      // modules with CodeView debug info (full_build.py --debug-info)
    bool pch_types;       // with debug_info: precompiled headers describe their types in their
                          //   objects (pch_debug_info), so a module that uses one declares them
    bool keep_ir;         // leave <object>.ucc.ll (UCC_KEEP_IR), whatever scratch_dir says
    bool verbose;         // a line of timings on stderr
};
UC_ASSERT_PLAIN_DATA(CcSettings);

// Compiles the clang-cl compile `args` (already split, before response files are expanded) in
// this process. Returns 0 when the object, and the dependency file if one was asked for, are
// written; otherwise one of the codes above.
i32 cc_compile(Arena* arena, const CcSettings& settings, Slice<Str> args);

// The reason for an exit code of the --ucc-frontend process, for the log.
const char* cc_exit_reason(i32 code);

// The flags full_build.py's LLVM step gives clang: the build's /Ox as -O2, and a zero time stamp
// in the COFF header so that the same module always makes the same bytes.
extern const char* const kCcBackendFlags[7];

}  // namespace uc::ucc
