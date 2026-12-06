// Wire protocol between the driver shim and the compile server.
//
// One request and one response per connection. Both are a fixed little-endian header followed by
// a payload, so either side reads the header, checks it, then reads exactly `total_size` bytes.
//
// Strings travel in the platform's native encoding (UTF-16 on Windows, bytes on POSIX) and are
// handed to the process-creation call unchanged, so the server never re-quotes or re-encodes what
// UBT wrote. Every string section ends with a NUL character of that encoding.
#pragma once

#include "base/arena.h"
#include "base/core.h"

namespace uc::ucc {

constexpr u32 kMagic = 0x31434355;  // "UCC1"
constexpr u16 kProtocolVersion = 2;  // 2: ResponseHeader::child_cpu_ns
constexpr u32 kMaxRequestSize = 8u << 20;   // command line + environment; far above Windows limits
constexpr u32 kMaxResponseSize = 1u << 20;

enum class RequestKind : u16 {
    Compile = 1,   // run the compiler named in the request
    Ping = 2,      // answer Ok, nothing else
    Stats = 3,     // answer Ok with a text report
    Shutdown = 4,  // answer Ok, then stop accepting and exit once running compiles finish
};

enum class Status : u16 {
    Ok = 0,           // exit_code is the compiler's exit code
    BadRequest = 1,   // malformed header or payload
    BadVersion = 2,   // protocol version mismatch; the shim compiles directly instead
    SpawnFailed = 3,  // the compiler process could not be created; os_error says why
    ServerError = 4,
};

struct Bytes {
    const u8* data;
    u64 size;
};
UC_ASSERT_PLAIN_DATA(Bytes);

// The first 16 bytes of both headers (magic, version, kind/status, total_size) never change
// between protocol versions, so a version mismatch can always be reported.
struct RequestHeader {
    u32 magic;
    u16 version;
    u16 kind;            // RequestKind
    u32 total_size;      // header + payload
    u32 char_size;       // bytes per character of the string sections (2 on Windows, 1 on POSIX)
    u64 env_hash;        // hash of the env section; the future snapshot key includes it
    u32 compiler_size;   // section sizes in bytes, in payload order
    u32 cwd_size;
    u32 args_size;
    u32 env_size;
    u64 stdout_handle;   // Windows: the shim's handle values, duplicated by the server. POSIX: unused,
    u64 stderr_handle;   // the descriptors arrive as SCM_RIGHTS with the header.
    u32 client_pid;
    u32 priority_class;  // Windows priority class of the shim, so the compiler runs at UBT's priority
};
static_assert(sizeof(RequestHeader) == 64);
UC_ASSERT_PLAIN_DATA(RequestHeader);

struct ResponseHeader {
    u32 magic;
    u16 version;
    u16 status;      // Status
    u32 total_size;  // header + text
    i32 exit_code;
    u32 os_error;    // GetLastError / errno when status is SpawnFailed
    u32 text_size;   // bytes of text for the shim to print on stderr
    u64 server_ns;   // request fully read -> response about to be written
    u64 child_ns;    // process creation -> exit, within server_ns
    u64 child_cpu_ns;  // user + kernel time of the compiler process; 0 if unknown
};
static_assert(sizeof(ResponseHeader) == 48);
UC_ASSERT_PLAIN_DATA(ResponseHeader);

// `kind` and `char_size` have no usable zero value: set both.
struct RequestFields {
    RequestKind kind;
    u32 char_size;
    Bytes compiler;  // path of the real compiler
    Bytes cwd;
    Bytes args;      // Windows: raw command-line tail. POSIX: NUL-separated argument list.
    Bytes env;       // Windows: environment block (double-NUL terminated). POSIX: NUL-separated K=V list.
    u64 stdout_handle;
    u64 stderr_handle;
    u32 client_pid;
    u32 priority_class;
};
UC_ASSERT_PLAIN_DATA(RequestFields);

struct Request {
    RequestHeader header;
    Bytes compiler, cwd, args, env;
};
UC_ASSERT_PLAIN_DATA(Request);

u64 hash_bytes(Bytes bytes);

// Builds header + payload as one contiguous buffer in `arena`.
Bytes encode_request(Arena* arena, const RequestFields& fields);

// Checks everything that can be checked before the payload is read.
Status validate_request_header(const RequestHeader& header, u32 native_char_size);

// `payload` is the header.total_size - sizeof(RequestHeader) bytes that follow the header.
// The sections of `out` point into `payload`.
Status decode_request(const RequestHeader& header, Bytes payload, Request* out);

Bytes encode_response(Arena* arena, Status status, i32 exit_code, u32 os_error, Bytes text,
                      u64 server_ns, u64 child_ns, u64 child_cpu_ns);

// True if the header is a response this build understands (any status, including BadVersion).
bool validate_response_header(const ResponseHeader& header);

const char* status_name(Status status);

}  // namespace uc::ucc
