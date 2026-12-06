#include "server/protocol.h"

#include <cstring>

namespace uc::ucc {

u64 hash_bytes(Bytes bytes) {
    // FNV-1a, 64-bit. Only used to label environments; not a security boundary.
    u64 h = 0xcbf29ce484222325ull;
    for (u64 i = 0; i < bytes.size; ++i) {
        h ^= bytes.data[i];
        h *= 0x100000001b3ull;
    }
    return h;
}

static u8* append(u8* at, Bytes bytes) {
    if (bytes.size) memcpy(at, bytes.data, bytes.size);
    return at + bytes.size;
}

Bytes encode_request(Arena* arena, const RequestFields& f) {
    u64 total = sizeof(RequestHeader) + f.compiler.size + f.cwd.size + f.args.size + f.env.size;
    UC_ASSERT(total <= kMaxRequestSize);
    u8* buf = static_cast<u8*>(arena_push(arena, total, 8));

    RequestHeader h = {};
    h.magic = kMagic;
    h.version = kProtocolVersion;
    h.kind = static_cast<u16>(f.kind);
    h.total_size = static_cast<u32>(total);
    h.char_size = f.char_size;
    h.env_hash = hash_bytes(f.env);
    h.compiler_size = static_cast<u32>(f.compiler.size);
    h.cwd_size = static_cast<u32>(f.cwd.size);
    h.args_size = static_cast<u32>(f.args.size);
    h.env_size = static_cast<u32>(f.env.size);
    h.stdout_handle = f.stdout_handle;
    h.stderr_handle = f.stderr_handle;
    h.client_pid = f.client_pid;
    h.priority_class = f.priority_class;
    memcpy(buf, &h, sizeof(h));

    u8* at = buf + sizeof(h);
    at = append(at, f.compiler);
    at = append(at, f.cwd);
    at = append(at, f.args);
    at = append(at, f.env);
    return {buf, total};
}

Status validate_request_header(const RequestHeader& h, u32 native_char_size) {
    if (h.magic != kMagic) return Status::BadRequest;
    if (h.version != kProtocolVersion) return Status::BadVersion;
    if (h.total_size < sizeof(RequestHeader) || h.total_size > kMaxRequestSize) return Status::BadRequest;
    if (h.kind < static_cast<u16>(RequestKind::Compile) || h.kind > static_cast<u16>(RequestKind::Shutdown))
        return Status::BadRequest;
    if (h.char_size != native_char_size) return Status::BadRequest;
    u64 sections = static_cast<u64>(h.compiler_size) + h.cwd_size + h.args_size + h.env_size;
    if (sections != h.total_size - sizeof(RequestHeader)) return Status::BadRequest;
    if (h.kind == static_cast<u16>(RequestKind::Compile) && (h.compiler_size == 0 || h.cwd_size == 0))
        return Status::BadRequest;
    return Status::Ok;
}

// A section is well formed if it is empty, or a whole number of characters ending in a NUL.
static bool section_ok(Bytes s, u32 char_size) {
    if (s.size == 0) return true;
    if (s.size % char_size != 0) return false;
    for (u32 i = 1; i <= char_size; ++i)
        if (s.data[s.size - i] != 0) return false;
    return true;
}

Status decode_request(const RequestHeader& h, Bytes payload, Request* out) {
    if (payload.size != h.total_size - sizeof(RequestHeader)) return Status::BadRequest;
    const u8* at = payload.data;
    out->header = h;
    out->compiler = {at, h.compiler_size};
    at += h.compiler_size;
    out->cwd = {at, h.cwd_size};
    at += h.cwd_size;
    out->args = {at, h.args_size};
    at += h.args_size;
    out->env = {at, h.env_size};
    if (!section_ok(out->compiler, h.char_size) || !section_ok(out->cwd, h.char_size) ||
        !section_ok(out->args, h.char_size) || !section_ok(out->env, h.char_size))
        return Status::BadRequest;
    if (h.env_size && hash_bytes(out->env) != h.env_hash) return Status::BadRequest;
    return Status::Ok;
}

Bytes encode_response(Arena* arena, Status status, i32 exit_code, u32 os_error, Bytes text, u64 server_ns,
                      u64 child_ns, u64 child_cpu_ns) {
    if (text.size > kMaxResponseSize - sizeof(ResponseHeader)) text.size = kMaxResponseSize - sizeof(ResponseHeader);
    u64 total = sizeof(ResponseHeader) + text.size;
    u8* buf = static_cast<u8*>(arena_push(arena, total, 8));
    ResponseHeader h = {};
    h.magic = kMagic;
    h.version = kProtocolVersion;
    h.status = static_cast<u16>(status);
    h.total_size = static_cast<u32>(total);
    h.exit_code = exit_code;
    h.os_error = os_error;
    h.text_size = static_cast<u32>(text.size);
    h.server_ns = server_ns;
    h.child_ns = child_ns;
    h.child_cpu_ns = child_cpu_ns;
    memcpy(buf, &h, sizeof(h));
    append(buf + sizeof(h), text);
    return {buf, total};
}

bool validate_response_header(const ResponseHeader& h) {
    if (h.magic != kMagic) return false;
    if (h.total_size < sizeof(ResponseHeader) || h.total_size > kMaxResponseSize) return false;
    if (h.status == static_cast<u16>(Status::BadVersion)) return true;  // only the stable prefix is trusted
    if (h.version != kProtocolVersion) return false;
    return h.text_size == h.total_size - sizeof(ResponseHeader);
}

const char* status_name(Status status) {
    switch (status) {
        case Status::Ok: return "ok";
        case Status::BadRequest: return "bad request";
        case Status::BadVersion: return "protocol version mismatch";
        case Status::SpawnFailed: return "could not start the compiler";
        case Status::ServerError: return "server error";
    }
    return "unknown status";
}

}  // namespace uc::ucc
