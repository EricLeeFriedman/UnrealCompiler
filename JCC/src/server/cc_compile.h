// The frontend route: a clang-cl compile of a .cpp file to an object, done by our frontend and
// LLVM instead of clang-cl, as tools/bench/full_build.py does for a whole build.
//
// The shim installed as clang-cl.exe (shim_main.cpp) takes this route when jcc.cfg sets
// `frontend = 1` and cc_read says the compile is one it can do. It starts itself again as
// `clang-cl.exe --jcc-frontend <the same arguments>`, and that process runs cc_compile:
//
//   1. The arguments, with their response files, become what a jcc-frontend job file holds
//      (tools/sema/compile_suite.py write_job): the folder, the source, the include and system
//      directories, the forced includes, the packing and the runtime libraries.
//   2. The predefined macros come from the real clang-cl for the compile's own flags (/D, the
//      target, the language), listed once per distinct set of flags and kept in the cache folder
//      (predefines_<hash>.h), as full_build.py keeps one file per set.
//   3. Our frontend (preprocessor, parser, semantic analysis, IR) runs in this process.
//   4. LLVM makes the object from the module at the build's optimisation (full_build.py's
//      BACKEND_FLAGS: -O2), written where /Fo says. The module is <object>.jcc.ll until then.
//      Or, with JCC_BACKEND=ours, our own backend (src/backend) does, in this process and from the
//      module in memory: see "Our own backend" below.
//   5. With /clang:-MF<file>, that file lists everything the compile read, as clang-cl's -MD
//      does, for UBT's dependency checks. With /showIncludes, standard output lists it, as Ninja reads it.
//
// Anything short of a complete object (an error, a function or initializer not generated, LLVM
// refusing the module, a crash, the time limit) ends the process with a non-zero code, and the
// shim then hands the compile to clang-cl as it would without the route, unless it ran out of memory
// (kNoMemoryExitCode, base/arena.h), which is an error. A C file or anything
// else cc_read turns down goes to clang-cl too. A file with only warnings ends in our object, and this process writes them to
// standard error (sema/sema_messages.h); a file with an error, or a warning that -Werror makes one, goes to clang-cl
// too, and the shim puts its messages and ours together (merge_messages.h).
//
// A compile that creates a precompiled header (/Yc, /Fp<file>.pch) is ours as well. Its object
// is the one clang-cl's /Yc makes with -fpch-debuginfo: the header's exported functions, and
// with debug info every class the header defines (IrOptions::pch_object). Its .pch is a few
// lines of ours (kCcPchMagic, cc_args.h), and beside it the compile writes an image of our
// frontend's state once it has read the compile's predefines and the header as a forced include
// (src/parse/pch.h), as the compiles that use the PCH start (their first forced include is the
// header); the .pch names the image by its stamp. Such a compile maps the image and reads only
// the rest of its translation unit, as MSVC's /Yu does; its module is the same bytes as when it
// reads the header itself, which it does when the image is not for it (another program, or
// other predefines, packing or folder, or an image left from another .pch), when there is none
// (pch_image = 0, the header did not read as a prefix alone, or the compile runs on a machine
// the image was not made on) or when it cannot be mapped. UBT lists the .pch as an input of
// those compiles, so UBA sends it to the machine that runs them; it does not know of the image.
// When clang-cl has to compile one of those after all, the shim passes it the forced includes
// so that clang does not try to read that .pch (cc_without_our_pchs).
//
// An image is only for the build of jcc that made it, and UBT does not know of it: when the
// package is upgraded, UBT keeps every PCH that is up to date, with the image the old build
// made. The first compile that finds such an image makes it again, from the arguments the .pch
// lists, while the others wait for it (cc_refresh_pch_image); jcc-build does the same for every
// PCH a build uses before it starts, and says so.
//
// Our own backend (docs/self-host.md, "Through our own backend"). CcSettings::backend says who
// makes the object from our module. It comes from jcc.cfg (`backend`), or from the compile's own environment
// (JCC_BACKEND), which wins and which this process inherits. With kCcBackendAuto the frontend decides, by the macros the file was compiled
// with (UE_BUILD_SHIPPING, UE_BUILD_TEST): nobody who runs the compile has to know the configuration. Nothing kept between compiles depends on it: the predefined macros and a precompiled
// header's image are the same for both backends, and a split compile's module is too. The object is
// the module's at -O0 whatever /O says, unless JCC_BACKEND_OPT or kCcBackendAuto turns our optimizer on for compiles
// without /Od, and has a zero time stamp, as LLVM's here. A module our backend does not compile goes to LLVM whole, as if the switch were off, and
// the compile's line in the frontend log says so and why; with kCcBackendOursOnly it is an error.
#pragma once

#include "backend/compile.h"
#include "server/cc_args.h"

namespace uc::jcc {

// Exit codes of the --jcc-frontend process: why clang-cl has to compile it after all. Any other
// non-zero code is a crash.
enum : i32 {
    kCcNotOurs = 70,        // cc_read turned it down
    kCcSetupFailed = 71,    // a response file, the cache folder or memory
    kCcNoPredefines = 72,   // clang-cl could not list the predefined macros
    kCcErrors = 73,         // our frontend reported errors
    kCcIncomplete = 74,     // the module leaves something out ("; not generated")
    kCcLlvmFailed = 75,     // LLVM did not make the object
    kCcWriteFailed = 76,    // the module or the dependency file could not be written
    kCcBackendRefused = 77, // our backend does not compile the module, and LLVM may not (kCcBackendOursOnly):
                            // the one code after which clang-cl is not asked either
};

// Who makes the object from our frontend's module: CcSettings::backend.
enum : u32 {
    kCcBackendLlvm = 0,
    kCcBackendOurs = 1,      // our backend, and LLVM for a module it does not compile
    kCcBackendOursOnly = 2,  // our backend, or an error
    kCcBackendAuto = 3,      // as kCcBackendOurs, but LLVM for a Shipping or Test build of Unreal
};

// A compile split in two, so that the share step (cc_share.h) can run between its halves, over
// every module of a link. The first half (`--jcc-stage=ir` on the shim's command line) writes the
// module beside the object (<object>.jcc.ll), its index (<object>.jcc.share) and the dependency
// file; the second (`--jcc-stage=llvm`) applies the share step's decisions and has LLVM make the
// object. When the first half falls back to clang-cl, clang-cl makes the object there and the
// second finds no module and does nothing. A compile that creates a precompiled header is not
// split.
enum : u32 {
    kCcStageIr = 1,
    kCcStageLlvm = 2,
};

// Where the route finds its tools. Zero values are not usable: the shim fills every path in.
struct CcSettings {
    OsStr real_compiler;  // clang-cl, for the predefined macros
    OsStr clang;          // clang, for the LLVM step
    OsStr resource_dir;   // clang's own headers are in its include folder; empty: beside real_compiler
    OsStr cache_dir;
    bool debug_info;      // modules with CodeView debug info (full_build.py --debug-info)
    bool pch_types;       // with debug_info: precompiled headers describe their types in their
                          //   objects (pch_debug_info), so a module that uses one declares them
    bool keep_ir;         // leave <object>.jcc.ll (JCC_KEEP_IR)
    bool no_pch_image;    // our .pch files are not images of the header (pch_image = 0 in
                          //   jcc.cfg, or JCC_NO_PCH_IMAGE)
    bool verbose;         // a line of timings on stderr
    bool profile;         // a phase record in <object>.jcc.prof (JCC_PROFILE, docs/profiling.md)
    u32 stage;            // 0: the whole compile; kCcStageIr or kCcStageLlvm: one half of it
    u32 backend;          // kCcBackend*
    be::OptSettings optimizer;  // our backend's, for a compile without /Od (JCC_BACKEND_OPT)
    bool worker;          // the process compiles more after this (server/worker.h): a compile that succeeds gives
                          //   back all its memory
};
UC_ASSERT_PLAIN_DATA(CcSettings);

// What our backend did for a compile (CcSettings::backend), for the log.
struct CcBackendReport {
    bool asked;  // it was given the module: all else is zero when not
    bool ours;   // it made the object; else `why` says why not
    char why[384];
    char function[1024];  // the function `why` is about, cut short if need be; empty when it is about none
};
UC_ASSERT_PLAIN_DATA(CcBackendReport);

// The file beside the object in which a compile that ends with kCcErrors leaves its errors and warnings as text
// (sema_write_messages), for the shim to put together with clang-cl's (merge_messages.h).
constexpr const char* kCcMessagesSuffix = ".jcc.msg";

// The file beside the object that a compile with CcSettings::profile appends its phase record to.
constexpr const char* kCcProfileSuffix = ".jcc.prof";

// What became of the image of a .pch (cc_refresh_pch_image). Also the exit code of
// `clang-cl.exe --jcc-pch-image <pch>`, which jcc-build runs for each PCH of a build.
enum CcImageState : i32 {
    kCcImageNone = 0,     // the .pch names no image, or it is not there
    kCcImageCurrent = 1,  // this build of jcc made it
    kCcImageRemade = 2,   // another build made it, and it was made again for this one
    kCcImageStale = 3,    // another build made it, and it is not made again here (under UBA)
    kCcImageFailed = 4,   // another build made it, and it could not be made again: it is deleted
};

// Makes the image of the .pch at `pch` (a .pch of ours, cc_args.h) again if another build of
// jcc made it, by the compile that wrote the .pch (cc_pch_creator_args), at the same stamp. One
// process at a time does so, through a lock file beside the image (<image>.lock); one that waited
// for another finds the image made. Call before setting up a frontend in the process.
CcImageState cc_refresh_pch_image(Arena* arena, const CcSettings& settings, Str pch);

// Compiles the clang-cl compile `args` (already split, before response files are expanded) in
// this process. Returns 0 when the object, and the dependency file if one was asked for, are
// written; otherwise one of the codes above. `report` is filled in when settings.backend is set.
i32 cc_compile(Arena* arena, const CcSettings& settings, Slice<Str> args, CcBackendReport* report);

// The reason for an exit code of the --jcc-frontend process, for the log.
const char* cc_exit_reason(i32 code);
bool cc_exit_crashed(i32 code);  // none of the codes above

// The flags full_build.py's LLVM step gives clang: the build's /Ox as -O2, and a zero time stamp
// in the COFF header so that the same module always makes the same bytes.
extern const char* const kCcBackendFlags[8];

}  // namespace uc::jcc
