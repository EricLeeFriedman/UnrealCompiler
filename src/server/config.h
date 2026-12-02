// The shim's settings file, `ucc.cfg`, which sits next to the shim executable.
//
//   # comment
//   real_compiler = C:\Program Files\LLVM\bin\clang-cl.exe
//   server        = D:\Dev\UnrealCompiler\build\ucc-toolchain\bin\ucc-server.exe
//   endpoint      = \\.\pipe\my-pipe        (optional)
//   start_timeout_ms = 5000                 (optional)
//   pch_debug_info = 1                      (optional, see kPchDebugInfoArg in args.h)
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
    u32 error_line;       // first malformed line (1-based), 0 if none
};
UC_ASSERT_PLAIN_DATA(Config);

constexpr u32 kDefaultStartTimeoutMs = 5000;

// Unknown keys are ignored so newer files work with older shims.
Config parse_config(Bytes text);

}  // namespace uc::ucc
