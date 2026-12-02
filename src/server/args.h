// What the shim reads from a compile's arguments, and the one change it makes to them.
//
// Arguments are in the form os_client_capture leaves them (RequestFields::args): on Windows the
// raw command-line tail with its terminator, on POSIX a NUL-separated list.
#pragma once

#include "server/os.h"

namespace uc::ucc {

// Added to compiles that create a precompiled header when ucc.cfg sets pch_debug_info. clang-cl
// then writes the debug info of every type in the PCH once, into the PCH's object file, and the
// translation units that use the PCH refer to those types instead of each describing them again.
constexpr char kPchDebugInfoArg[] = "/clang:-fpch-debuginfo";

// True if the compile creates a precompiled header: an argument starting with /Yc or -Yc, on the
// command line or in a response file (@file) named on the command line. Response files named
// inside a response file are not read; UBT puts /Yc in the outer one. Response files are read
// into `arena`, relative to the current directory, and are taken to be UTF-8 or ASCII.
bool args_create_pch(Arena* arena, Bytes args);

// A copy of `args` with one more argument at the end. `arg` is ASCII and needs no quoting.
Bytes args_append(Arena* arena, Bytes args, const char* arg);

}  // namespace uc::ucc
