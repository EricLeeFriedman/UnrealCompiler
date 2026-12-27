// Platform layer for the driver shim and jcc-build.
//
// Windows is the product. The POSIX version exists so the same logic runs end to end in tests on
// Linux. Nothing here allocates from the heap; variable-size results go in an Arena.
#pragma once

#include "base/arena.h"
#include "base/core.h"

namespace uc::jcc {

#ifdef _WIN32
using os_char = wchar_t;
#else
using os_char = char;
#endif
constexpr u32 kOsCharSize = sizeof(os_char);

struct Bytes {
    const u8* data;
    u64 size;
};
UC_ASSERT_PLAIN_DATA(Bytes);

// A NUL-terminated native string. `len` counts characters and excludes the terminator.
struct OsStr {
    const os_char* ptr;
    u32 len;
    bool empty() const { return len == 0; }
};

// ---------------------------------------------------------------- common

u64 os_now_ns();
u32 os_cpu_count();
u32 os_pid();
OsStr os_from_utf8(Arena* arena, Bytes utf8);
OsStr os_from_cstr(Arena* arena, const char* text);
const char* os_to_utf8(Arena* arena, OsStr text);  // for messages
// Empty when unset. A JCC_ variable that is unset is read by its old name, UCC_ (docs/packaging.md#the-old-names).
OsStr os_getenv(Arena* arena, const char* name);
// `name` with UCC_ for JCC_ in `out`, or null for a name that does not begin so.
const char* os_old_env_name(const char* name, char (&out)[64]);
OsStr os_exe_dir(Arena* arena);                    // directory of the running executable
OsStr os_path_join(Arena* arena, OsStr dir, const char* leaf);
// The whole file. False if it cannot be read, or is larger than `limit` bytes (0: 1 MiB, for
// response files and configuration; the share step's modules pass their own).
bool os_read_file(Arena* arena, OsStr path, Bytes* out, u64 limit = 0);
void os_sleep_ms(u32 ms);
[[noreturn]] void os_exit(i32 code);
void os_write_stdout(Bytes text);
void os_write_stderr(Bytes text);
bool os_read_stdin(void* buffer, u64 size);  // exactly `size` bytes; false at the end of the input
u64 os_cpu_ns();  // processor time this process has used; POSIX: with the processes it waited for

struct OsThread {
    void* handle;
    u64 id;
};
bool os_thread_start(OsThread* thread, void (*entry)(void*), void* arg);
void os_thread_join(OsThread* thread);
UC_ASSERT_PLAIN_DATA(OsStr);
UC_ASSERT_PLAIN_DATA(OsThread);

// ---------------------------------------------------------------- the driver shim

// Runs the compiler as a plain child that inherits this process's handles. Returns its exit code,
// or -1 with `os_error` set when it could not be started.
i32 os_run_direct(Arena* arena, OsStr compiler, Bytes args, u32* os_error);

// ---------------------------------------------------------------- the frontend route (cc_compile.h)

OsStr os_exe_path(Arena* arena);  // the running executable
OsStr os_cwd(Arena* arena);
bool os_set_cwd(OsStr dir);
// The arguments after the program name. Windows: the raw command-line tail, UTF-16 with its NUL.
// POSIX: a NUL-separated list.
Bytes os_args(Arena* arena, int argc, char** argv);
// `args` (os_args form) with `first` before them. `first` is ASCII and needs no quoting.
Bytes os_args_prepend(Arena* arena, Bytes args, const char* first);
// The arguments without the first, which must be a plain word (no quotes or spaces), such as a
// flag os_args_prepend added.
Bytes os_args_drop_first(Arena* arena, Bytes args);
// os_args form from UTF-8 arguments: on Windows each is quoted as CommandLineToArgvW
// and clang-cl split them (cc_join), on POSIX a NUL-separated list.
Bytes os_args_from_list(Arena* arena, Slice<Str> args);

bool os_file_exists(OsStr path);
bool os_write_file(OsStr path, Bytes bytes);    // creates or truncates
bool os_append_file(OsStr path, Bytes bytes);   // one write at the end, shared with other writers
bool os_replace_file(OsStr from, OsStr to);     // a rename that replaces `to`
void os_delete_file(OsStr path);
void os_make_dir(OsStr path);                   // one level; an existing directory is fine
// An exclusive lock on the file at `path`, created if missing, shared with other processes:
// waits until no other holds it. Held until os_unlock_file, or until the process ends however it
// ends. 0 if the file cannot be opened or locked.
u64 os_lock_file(OsStr path);
void os_unlock_file(u64 lock);
OsStr os_null_device(Arena* arena);
// Whether Unreal Build Accelerator's detours are loaded in this process: UBA runs it, on this
// machine or on a remote agent (docs/distributed-builds.md).
bool os_uba_detours_loaded();

struct OsTime {
    u32 year, month, day, hour, minute, second;  // month 1 to 12
};
OsTime os_local_time();  // POSIX: UTC (test-only platform)

// Seconds since 1970-01-01 UTC as a date and time (H. Hinnant's civil_from_days).
inline OsTime os_time_from_epoch(u64 epoch) {
    u64 secs = epoch % 86400;
    i64 z = static_cast<i64>(epoch / 86400) + 719468;
    i64 era = z / 146097;
    i64 doe = z - era * 146097;
    i64 yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365;
    i64 doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    i64 mp = (5 * doy + 2) / 153;
    i64 day = doy - (153 * mp + 2) / 5 + 1;
    i64 month = mp < 10 ? mp + 3 : mp - 9;
    i64 year = yoe + era * 400 + (month <= 2 ? 1 : 0);
    return {static_cast<u32>(year), static_cast<u32>(month), static_cast<u32>(day), static_cast<u32>(secs / 3600), static_cast<u32>(secs / 60 % 60),
            static_cast<u32>(secs % 60)};
}

// How os_run starts a program. Zero is the default: it inherits this process's stdout and
// stderr and runs until it exits.
struct RunOptions {
    OsStr stdout_path;  // created or truncated; os_null_device() to discard
    OsStr stderr_path;  // the same, or the same path as stdout_path to share the file
    u32 timeout_ms;     // then the program, and what it started, is stopped
    // With timeout_ms: count the processor time of the program and what it started, not the
    // time on the clock, so that a machine running more than it has cores for does not stop a
    // program that is only waiting its turn. The clock still stops it at 4 times timeout_ms, for
    // a program that hangs without working. (Windows; elsewhere the clock, as without it.)
    bool timeout_cpu;
};

struct RunResult {
    bool spawned;
    bool timed_out;
    i32 exit_code;  // -1 unless it ran to an exit
    u32 os_error;   // when not spawned
};

RunResult os_run(Arena* arena, OsStr program, Bytes args, const RunOptions& options);

UC_ASSERT_PLAIN_DATA(OsTime);
UC_ASSERT_PLAIN_DATA(RunOptions);
UC_ASSERT_PLAIN_DATA(RunResult);

}  // namespace uc::jcc
