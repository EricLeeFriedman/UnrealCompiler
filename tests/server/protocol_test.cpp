// Unit tests for the wire protocol and the config parser. Pure functions, any platform.
#include "base/arena.h"
#include "server/config.h"
#include "server/protocol.h"

#include <cstdio>
#include <cstring>
#include <initializer_list>

using namespace uc;
using namespace uc::ucc;

static int g_failures;
#define CHECK(x)                                                    \
    do {                                                            \
        if (!(x)) {                                                 \
            printf("FAILED %s:%d: %s\n", __FILE__, __LINE__, #x); \
            ++g_failures;                                           \
        }                                                           \
    } while (0)

static Bytes str(const char* s) { return {reinterpret_cast<const u8*>(s), strlen(s) + 1}; }
static Bytes raw(const char* s) { return {reinterpret_cast<const u8*>(s), strlen(s)}; }
static bool same(Bytes a, Bytes b) { return a.size == b.size && (a.size == 0 || !memcmp(a.data, b.data, a.size)); }
static bool same(Bytes a, const char* text) { return same(a, raw(text)); }

static RequestFields sample_fields() {
    RequestFields f = {};
    f.kind = RequestKind::Compile;
    f.char_size = 1;
    f.compiler = str("/usr/bin/clang");
    f.cwd = str("/work");
    f.args = {reinterpret_cast<const u8*>("-c\0a b.cpp\0"), 11};
    f.env = {reinterpret_cast<const u8*>("A=1\0B=two\0"), 10};
    f.stdout_handle = 0x1234;
    f.stderr_handle = 0x5678;
    f.client_pid = 42;
    f.priority_class = 0x4000;
    return f;
}

static void test_request_round_trip(Arena* arena) {
    RequestFields f = sample_fields();
    Bytes wire = encode_request(arena, f);
    CHECK(wire.size == sizeof(RequestHeader) + f.compiler.size + f.cwd.size + f.args.size + f.env.size);

    RequestHeader header = {};
    memcpy(&header, wire.data, sizeof(header));
    CHECK(validate_request_header(header, 1) == Status::Ok);
    CHECK(header.total_size == wire.size);
    CHECK(header.env_hash == hash_bytes(f.env));

    Request request = {};
    Bytes payload = {wire.data + sizeof(header), wire.size - sizeof(header)};
    CHECK(decode_request(header, payload, &request) == Status::Ok);
    CHECK(same(request.compiler, f.compiler));
    CHECK(same(request.cwd, f.cwd));
    CHECK(same(request.args, f.args));
    CHECK(same(request.env, f.env));
    CHECK(request.header.stdout_handle == 0x1234 && request.header.stderr_handle == 0x5678);
    CHECK(request.header.client_pid == 42 && request.header.priority_class == 0x4000);
}

static void test_request_rejects(Arena* arena) {
    Bytes wire = encode_request(arena, sample_fields());
    RequestHeader good = {};
    memcpy(&good, wire.data, sizeof(good));
    Bytes payload = {wire.data + sizeof(good), wire.size - sizeof(good)};
    Request request = {};

    RequestHeader h = good;
    h.magic ^= 1;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.version = kProtocolVersion + 1;
    CHECK(validate_request_header(h, 1) == Status::BadVersion);

    h = good;
    CHECK(validate_request_header(h, 2) == Status::BadRequest);  // char size of another platform

    h = good;
    h.total_size = kMaxRequestSize + 1;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.total_size = sizeof(RequestHeader) - 1;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.args_size += 1;  // sections no longer add up to total_size
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.compiler_size = 0xFFFFFFFFu;  // must not overflow the sum
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;
    h.kind = 0;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);
    h.kind = 99;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    h = good;  // a compile needs a compiler
    h.cwd_size += h.compiler_size;
    h.compiler_size = 0;
    CHECK(validate_request_header(h, 1) == Status::BadRequest);

    // Payload checks: wrong env hash, and a string section that is not NUL-terminated.
    h = good;
    h.env_hash ^= 1;
    CHECK(decode_request(h, payload, &request) == Status::BadRequest);

    u8* copy = push_array<u8>(arena, payload.size);
    memcpy(copy, payload.data, payload.size);
    copy[good.compiler_size - 1] = 'x';
    CHECK(decode_request(good, {copy, payload.size}, &request) == Status::BadRequest);

    CHECK(decode_request(good, {payload.data, payload.size - 1}, &request) == Status::BadRequest);
}

static void test_wide_sections(Arena* arena) {
    // Two-byte characters: a section must be a whole number of characters ending in a wide NUL.
    static const u8 wide_ok[] = {'c', 0, 'l', 0, 0, 0};
    static const u8 wide_half_nul[] = {'c', 0, 'l', 0, 0, 1};
    RequestFields f = {};
    f.kind = RequestKind::Compile;
    f.char_size = 2;
    f.compiler = {wide_ok, sizeof(wide_ok)};
    f.cwd = {wide_ok, sizeof(wide_ok)};
    Bytes wire = encode_request(arena, f);
    RequestHeader header = {};
    memcpy(&header, wire.data, sizeof(header));
    Request request = {};
    CHECK(validate_request_header(header, 2) == Status::Ok);
    CHECK(decode_request(header, {wire.data + sizeof(header), wire.size - sizeof(header)}, &request) == Status::Ok);

    f.cwd = {wide_half_nul, sizeof(wide_half_nul)};
    wire = encode_request(arena, f);
    memcpy(&header, wire.data, sizeof(header));
    CHECK(decode_request(header, {wire.data + sizeof(header), wire.size - sizeof(header)}, &request) ==
          Status::BadRequest);

    f.cwd = {wide_ok, sizeof(wide_ok) - 1};  // odd byte count
    wire = encode_request(arena, f);
    memcpy(&header, wire.data, sizeof(header));
    CHECK(decode_request(header, {wire.data + sizeof(header), wire.size - sizeof(header)}, &request) ==
          Status::BadRequest);
}

static void test_non_compile_requests(Arena* arena) {
    for (RequestKind kind : {RequestKind::Ping, RequestKind::Stats, RequestKind::Shutdown}) {
        RequestFields f = {};
        f.kind = kind;
        f.char_size = 1;
        Bytes wire = encode_request(arena, f);
        CHECK(wire.size == sizeof(RequestHeader));
        RequestHeader header = {};
        memcpy(&header, wire.data, sizeof(header));
        CHECK(validate_request_header(header, 1) == Status::Ok);
        Request request = {};
        CHECK(decode_request(header, {wire.data + sizeof(header), 0}, &request) == Status::Ok);
    }
}

static void test_response(Arena* arena) {
    Bytes wire = encode_response(arena, Status::Ok, 3, 0, raw("hello"), 1000, 900);
    ResponseHeader header = {};
    memcpy(&header, wire.data, sizeof(header));
    CHECK(validate_response_header(header));
    CHECK(header.exit_code == 3 && header.text_size == 5 && header.server_ns == 1000 && header.child_ns == 900);
    CHECK(same({wire.data + sizeof(header), header.text_size}, "hello"));

    ResponseHeader h = header;
    h.magic = 0;
    CHECK(!validate_response_header(h));
    h = header;
    h.text_size += 1;
    CHECK(!validate_response_header(h));
    h = header;
    h.total_size = kMaxResponseSize + 1;
    CHECK(!validate_response_header(h));
    h = header;
    h.version = kProtocolVersion + 7;
    CHECK(!validate_response_header(h));
    h.status = static_cast<u16>(Status::BadVersion);  // a newer server can still say "wrong version"
    CHECK(validate_response_header(h));

    wire = encode_response(arena, Status::SpawnFailed, -1, 2, {}, 5, 0);
    memcpy(&header, wire.data, sizeof(header));
    CHECK(validate_response_header(header) && header.status == static_cast<u16>(Status::SpawnFailed));
    CHECK(header.exit_code == -1 && header.os_error == 2 && header.total_size == sizeof(header));
}

static void test_config() {
    Config c = parse_config(raw("\xEF\xBB\xBF# comment\r\n"
                                "real_compiler = C:\\Program Files\\LLVM\\bin\\clang-cl.exe\r\n"
                                "\r\n"
                                "  server=D:\\x\\ucc-server.exe  \n"
                                "endpoint = \\\\.\\pipe\\p=q\n"
                                "start_timeout_ms = 250\n"
                                "future_key = ignored\n"));
    CHECK(c.error_line == 0);
    CHECK(same(c.real_compiler, "C:\\Program Files\\LLVM\\bin\\clang-cl.exe"));
    CHECK(same(c.server, "D:\\x\\ucc-server.exe"));
    CHECK(same(c.endpoint, "\\\\.\\pipe\\p=q"));  // only the first '=' splits
    CHECK(c.start_timeout_ms == 250);

    c = parse_config(raw(""));
    CHECK(c.error_line == 0 && c.real_compiler.size == 0 && c.start_timeout_ms == 5000);

    c = parse_config(raw("real_compiler = a\nthis line has no equals sign\nserver = b"));
    CHECK(c.error_line == 2);
    CHECK(same(c.real_compiler, "a") && same(c.server, "b"));  // no trailing newline needed

    c = parse_config(raw("start_timeout_ms = soon\n"));
    CHECK(c.error_line == 1 && c.start_timeout_ms == 5000);

    c = parse_config(raw("= value\n"));
    CHECK(c.error_line == 1);
}

int main() {
    Arena arena = {};
    ArenaDesc desc = {16ull << 20, 64 * 1024, "protocol test"};
    if (!arena_init(&arena, desc)) return 2;
    test_request_round_trip(&arena);
    test_request_rejects(&arena);
    test_wide_sections(&arena);
    test_non_compile_requests(&arena);
    test_response(&arena);
    test_config();
    if (g_failures) {
        printf("%d check(s) failed\n", g_failures);
        return 1;
    }
    printf("ok\n");
    return 0;
}
