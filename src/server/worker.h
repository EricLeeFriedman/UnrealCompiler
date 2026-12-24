// A worker: ucc.exe started once (`ucc.exe --ucc-worker`) that compiles many files, one after another,
// for ucc-build, which keeps one per job slot (docs/build-scheduler.md, "Workers"). It saves the two
// processes every compile starts otherwise, and what the system and its virus scanner do for each.
//
// Requests come on the worker's stdin: a WorkerRequest, then `cwd_size` bytes of working directory and
// `args_size` bytes of arguments, each argument with a NUL after it, all UTF-8. Whatever the compile prints goes to
// the worker's output (stdout and stderr are one pipe), and after it a WorkerReply. Nothing follows
// that until the next request, so the output is complete once the last bytes read are a reply.
// A first reply comes before any request: its `code` is the seconds of processor time a compile may
// take. At the end of its input the worker ends.
//
// A worker only answers for a compile it finished. After any other it says why not (CcExit) and,
// unless the compile was never ours, ends, as its memory is as the compile left it; ucc-build then
// runs the command as UBT wrote it, which falls back and logs as it always does.
#pragma once

#include "base/core.h"

namespace uc::ucc {

constexpr char kWorkerFlag[] = "--ucc-worker";
constexpr u64 kWorkerRequestMagic = 0x3171655264637563ull;
constexpr u64 kWorkerReplyMagic = 0x3179707264637563ull;

constexpr i32 kWorkerNotOurs = 70;  // CcExit's kCcNotOurs: the worker goes on

struct WorkerRequest {
    u64 magic;
    u32 cwd_size;
    u32 args_size;
};
UC_ASSERT_PLAIN_DATA(WorkerRequest);

struct WorkerReply {
    u64 magic;
    i32 code;    // 0: compiled; else a CcExit
    u32 unused;
    u64 cpu_ns;  // of the compile, with the processes it started where the system tells
};
UC_ASSERT_PLAIN_DATA(WorkerReply);

}  // namespace uc::ucc
