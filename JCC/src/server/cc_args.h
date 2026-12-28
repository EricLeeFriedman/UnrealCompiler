// Reading a clang-cl compile's arguments the way tools/sema/compile_suite.py write_job reads UBT's: what
// the frontend route needs to compile it (cc_compile.h), or why it goes to clang-cl instead.
//
// The steps match the Python ones so that a job made here is the job tools/bench/full_build.py
// makes from the same action: cc_split is clang_args.split_command_line, cc_expand is
// expand_response_files, and cc_read is preprocess_only and compare_with_clang.split_job, with
// write_job's packing, runtime libraries and -resource-dir include directory.
#pragma once

#include "base/core.h"
#include "sema/warnings.h"
#include "server/os.h"

namespace uc::jcc {

struct CcCompile {
    Str source;               // the one C++ or C file
    Str object;               // /Fo, with the source's name when it is a folder
    Str depfile;              // /clang:-MF, empty if none: the Makefile-style list of what was read
    // /Fp of a compile that creates a precompiled header (/Yc): the .pch it writes. Empty when it
    // creates none. Our frontend makes such a compile's object and writes kCcPchMagic here.
    Str pch;
    Str pch_used;    // /Fp of a compile that uses one (/Yu)
    Str pch_header;  // the header's name, as /Yc or /Yu gives it; empty if neither names one
    Slice<Str> include_dirs;  // /I, in order
    Slice<Str> system_dirs;   // -resource-dir=<d> as <d>\include first, then /imsvc, /external:I, -isystem
    Slice<Str> forced_includes;
    // Every other argument, outputs and precompiled-header options left out: what clang-cl is
    // given to list its predefined macros for this compile (/D, /U, the target and language flags).
    Slice<Str> rest;
    u32 pack;                 // /Zp<n>; a bare /Zp is 1; 0 if none
    u32 vtordisp;             // /vd<n>: n + 1; 0 if none
    u64 warnings;             // kWarn bits: clang's defaults, then /W and -W flags in order
    u64 warnings_more;        // kMore bits, the same way
    WarningsAsErrors as_errors;  // /WX, -Werror and -Werror=<name>
    // How clang-cl is asked to write its messages (sema/sema_messages.h, MessageOptions).
    bool absolute_paths;  // -fdiagnostics-absolute-paths, /FC
    bool no_source_line;  // -fno-caret-diagnostics, /diagnostics:column and :classic
    bool no_column;       // -fno-show-column, /diagnostics:classic
    bool no_flag_names;   // -fno-diagnostics-show-option
    bool color;           // -fcolor-diagnostics
    Slice<Str> default_libs;  // compile_suite.py runtime_libraries: libcmt (or msvcrt, ...) and oldnames
    // 0 when our frontend takes it; otherwise why clang-cl compiles it, for the log.
    const char* not_ours;
    bool no_optimize;  // the last /O flag is /Od
    bool function_sections;  // /Gy, which /O1 and /O2 turn on
    bool data_sections;      // /Gw
    bool lang_c;  // a C compile: a .c file (not /TP), or /TC
    bool show_includes;  // /showIncludes: what was read is listed on standard output too
};
UC_ASSERT_PLAIN_DATA(CcCompile);

// Splits a command line or a response file as clang-cl does on Windows: white space separates,
// double quotes group, and backslashes escape only a quote (2n backslashes and a quote are n
// backslashes and a quote that groups; 2n+1 are n and a literal quote).
Slice<Str> cc_split(Arena* arena, Str text);

// The arguments joined into one command line, each quoted where it needs it so that cc_split (and
// CommandLineToArgvW) gives them back: for a response file, and for a command line on Windows.
Str cc_join(Arena* arena, Slice<Str> args);

// The arguments as os_args gives them (Windows: the command-line tail, split as above;
// POSIX: the NUL-separated list).
Slice<Str> cc_args_from_native(Arena* arena, Bytes args);

// Replaces each @file with the arguments in it, recursively, files read as UTF-8 (a BOM is
// skipped), or as UTF-16 when they start with its BOM, relative to the current directory. False, with `unreadable` set, if one cannot be read.
bool cc_expand(Arena* arena, Slice<Str> args, Slice<Str>* out, Str* unreadable);

// Reads the expanded arguments of one compile. A compile goes to our frontend only when it
// compiles one .cpp file (C++) or .c file (C, or C++ with /TP; /TC makes either C) to an object
// (/c, /Fo<file>.obj, or /Fo<folder>\ as clang-cl completes it), creating a precompiled header (/Yc) only with /Fp naming it and only of
// C++, and does nothing else: no preprocessing only (/E, /EP, /P), no listing
// (/FA), no source named by /Tc or /Tp, no analysis.
CcCompile cc_read(Arena* arena, Slice<Str> args);

// The system directories clang-cl searches, given those the command line names (cc.system_dirs):
// clang's own headers, `resource_include` (<resource dir>\include; empty if unknown), first unless
// the command line names -resource-dir; then the command line's; then, unless /X, the
// ';'-separated directories of the environment variables INCLUDE and EXTERNAL_INCLUDE, as clang-cl
// reads them. UBT names every directory itself; a compile from a developer command prompt or a
// build script relies on the environment. A directory already in the list is not repeated.
Slice<Str> cc_system_dirs(Arena* arena, const CcCompile& cc, Str resource_include, Str env_include, Str env_external);

// The .pch our frontend writes for a compile that creates a precompiled header (cc_compile.h).
// It is a few lines of text: UBT lists the .pch as an output and as an input of the compiles
// that use it, and a compile whose first forced include has a .pch beside it knows that the
// PCH's object describes the header's classes (CcSettings::pch_types). The magic line is
// followed by the header's name, then, when the compile made an image of the header
// (src/parse/pch.h), a line naming it: kCcPchImageLine and the image's stamp in 16 hex digits,
// and then the compile's own arguments as it was given them, one per line after kCcPchArgLine,
// so that the image can be made again without the PCH being compiled again (cc_refresh_pch_image).
// The image is the file beside the .pch with kCcPchImageSuffix after its name. It is no output
// UBT knows of, so it stays on the machine that made it and is never sent to another (at
// hundreds of megabytes a header, sending them would cost a distributed build more than they
// save); a compile that finds no image there reads the header itself.
constexpr char kCcPchMagic[] = "jcc precompiled header 1\n";
constexpr char kCcPchImageLine[] = "image ";
constexpr char kCcPchImageSuffix[] = ".img";
constexpr char kCcPchArgLine[] = "arg ";

// True if the file at `path` (relative to the current directory) is a .pch our frontend wrote.
bool cc_pch_is_ours(Arena* arena, Str path);

// The stamp of the image that the .pch at `path` names, or 0 if it names none or is not ours.
u64 cc_pch_image_stamp(Arena* arena, Str path);

// The arguments of the compile that wrote the .pch at `path`, as it was given them (response
// files not expanded), for making its image again. A .pch of ours that does not list them (one
// written before they were listed) is taken to be UBT's: its compile's response file is beside
// it, as the object's (X.h.pch, X.h.obj, X.h.obj.rsp), and the arguments are that file. Empty
// if neither.
Slice<Str> cc_pch_creator_args(Arena* arena, Str path);

// The arguments for clang-cl of a compile that it has to do after all, where they are not the ones
// given; false, leaving `out` alone, when they are. /std:c++23 gets the name clang-cl has for it, and:
// clang's driver uses X.h.pch for /FI X.h whenever that file exists, and a .pch of ours is not
// one clang can read. When a forced include has a
// .pch of ours beside it, `out` is `args` (expanded) with every forced include passed to clang
// itself (-Xclang -include -Xclang X.h, in the same order, which the driver does not look beside)
// and, unless the compile creates a PCH, without /Yu and /Fp.
bool cc_for_clang_cl(Arena* arena, Slice<Str> args, Slice<Str>* out);

}  // namespace uc::jcc
