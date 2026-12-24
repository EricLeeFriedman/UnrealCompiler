// The shim's settings file, `ucc.cfg`, which sits next to the shim executable.
//
//   # comment
//   real_compiler = C:\Program Files\LLVM\bin\clang-cl.exe
//   server        = D:\Dev\UnrealCompiler\build\ucc-toolchain\bin\ucc-server.exe
//   endpoint      = \\.\pipe\my-pipe        (optional)
//   start_timeout_ms = 5000                 (optional)
//   pch_debug_info = 1                      (optional, see kPchDebugInfoArg in args.h)
//   frontend = 1                            (optional: our frontend compiles, see cc_compile.h)
//   clang = C:\Program Files\LLVM\bin\clang.exe  (optional: the LLVM step; default, clang.exe
//                                            beside real_compiler)
//   cache_dir = D:\...\ucc-cache             (optional: predefined macros per flag set; default,
//                                            ucc-cache beside the shim)
//   frontend_log = D:\...\frontend.log       (optional: a line per compile, ours or not and why)
//   frontend_timeout_s = 600                (optional: then clang-cl compiles instead)
//   frontend_debug_info = 1                 (optional: our objects with CodeView debug info)
//   backend = auto                          (optional: who makes the object from our frontend's module, llvm (the default),
//                                            ours, ours-only or auto; UCC_BACKEND wins over it. See cc_compile.h)
//   pch_image = 0                           (optional: our precompiled headers are not images
//                                            of the header, see cc_compile.h; default 1)
//
// Paths may name environment variables (%LOCALAPPDATA%\ucc) and may be relative to the shim's
// folder (..\llvm\bin\clang-cl.exe); the shim resolves them (resolve_config_path in shim_main.cpp).
//
// Parsing is a pure function over the file's bytes: values are UTF-8 spans into the input.
#pragma once

#include "server/protocol.h"

namespace uc::ucc {

struct Config {
    Bytes real_compiler;  // required: the compiler to pass through to
    Bytes server;         // server executable to start when none is listening
    Bytes endpoint;       // pipe name; empty selects the per-user default
    u32 start_timeout_ms; // parse_config fills in kDefaultStartTimeoutMs when the file has none
    u32 pch_debug_info;   // non-zero: PCH compiles get kPchDebugInfoArg
    u32 frontend;         // non-zero: C++ compiles to objects go to our frontend (cc_compile.h)
    Bytes clang;          // the LLVM step; empty: clang.exe (clang) beside real_compiler
    Bytes cache_dir;      // empty: ucc-cache beside the shim
    Bytes frontend_log;   // empty: no log
    u32 frontend_timeout_s;   // 0: kDefaultFrontendTimeoutS
    u32 frontend_debug_info;  // non-zero: our modules carry debug info (six times the text)
    Bytes backend;        // empty: llvm
    u32 no_pch_image;     // non-zero (pch_image = 0): our .pch files are not images (cc_compile.h)
    u32 error_line;       // first malformed line (1-based), 0 if none
};
UC_ASSERT_PLAIN_DATA(Config);

constexpr u32 kDefaultStartTimeoutMs = 5000;
// Seconds of processor time (the frontend and its LLVM step; RunOptions::timeout_cpu), or 4 times
// as many on the clock. (full_build.py --frontend-timeout counts the clock.)
constexpr u32 kDefaultFrontendTimeoutS = 600;

// Unknown keys are ignored so newer files work with older shims.
Config parse_config(Bytes text);

}  // namespace uc::ucc
