// ucc-shim: the driver UBT runs in place of the compiler (installed as clang-cl.exe).
//
// It does no compiling. It forwards its command line, working directory, environment and output
// handles to the compile server, waits, and exits with the compiler's exit code. If the server
// cannot be reached it runs the real compiler itself, so a build never fails because of the
// server.
//
// The command line is forwarded as UBT wrote it, with one exception: when ucc.cfg sets
// pch_debug_info, a compile that creates a precompiled header gets kPchDebugInfoArg (args.h)
// added. That holds on every path, the direct ones included, so a PCH is built the same way
// whether or not the server was reachable.
//
// Settings come from ucc.cfg next to this executable (see config.h). Environment switches:
//   UCC_DISABLE=1         skip the server and run the real compiler directly
//   UCC_REQUIRE_SERVER=1  fail instead of falling back (benchmarks use this so a silent fallback
//                         cannot be mistaken for a server measurement)
//   UCC_ENDPOINT=NAME     override the pipe name
//   UCC_VERBOSE=1         print one line per compile on stderr
#include "base/arena.h"
#include "base/heap_guard.h"
#include "server/args.h"
#include "server/client.h"
#include "server/config.h"
#include "server/os.h"
#include "server/protocol.h"

namespace uc::ucc {

static const i32 kShimFailure = 125;                    // our own failures, distinct from compiler exit codes
static const u32 kBusyTimeoutMs = 10 * 60 * 1000;       // every worker busy: wait, it is real work

static bool env_flag(Arena* arena, const char* name) {
    OsStr value = os_getenv(arena, name);
    return !value.empty() && !(value.len == 1 && value.ptr[0] == '0');
}

struct Shim {
    Arena* arena;
    Config config;
    OsStr compiler;
    OsStr endpoint;
    ClientInfo info;
    StdioRelay relay;
    bool verbose;
    bool require_server;
    u64 started_ns;
};

[[noreturn]] static void finish(Shim* shim, i32 code) {
    os_stdio_relay_finish(&shim->relay);
    os_exit(code);
}

[[noreturn]] static void compile_directly(Shim* shim, const char* why) {
    os_stdio_relay_finish(&shim->relay);
    if (shim->require_server) {
        errf("ucc: %s, and UCC_REQUIRE_SERVER is set\n", why);
        os_exit(kShimFailure);
    }
    if (shim->verbose) errf("ucc: %s; running the compiler directly\n", why);
    u32 os_error = 0;
    i32 code = os_run_direct(shim->arena, shim->compiler, shim->info.args, &os_error);
    if (code == -1 && os_error) {
        errf("ucc: cannot run %s (error %u)\n", os_to_utf8(shim->arena, shim->compiler), os_error);
        os_exit(kShimFailure);
    }
    os_exit(code);
}

static int shim_main(int argc, char** argv) {
    Arena arena = {};
    ArenaDesc desc = {64ull << 20, 64 * 1024, "ucc shim"};
    if (!arena_init(&arena, desc)) return kShimFailure;
    heap_seal();

    Shim shim = {};
    shim.arena = &arena;
    shim.started_ns = os_now_ns();
    shim.verbose = env_flag(&arena, "UCC_VERBOSE");
    shim.require_server = env_flag(&arena, "UCC_REQUIRE_SERVER");

    OsStr dir = os_exe_dir(&arena);
    OsStr config_path = os_path_join(&arena, dir, "ucc.cfg");
    Bytes config_text = {};
    if (!os_read_file(&arena, config_path, &config_text)) {
        errf("ucc: cannot read %s\n", os_to_utf8(&arena, config_path));
        return kShimFailure;
    }
    shim.config = parse_config(config_text);
    if (shim.config.error_line) {
        errf("ucc: %s line %u is not 'key = value'\n", os_to_utf8(&arena, config_path), shim.config.error_line);
        return kShimFailure;
    }
    if (shim.config.real_compiler.size == 0) {
        errf("ucc: %s does not set real_compiler\n", os_to_utf8(&arena, config_path));
        return kShimFailure;
    }
    shim.compiler = os_from_utf8(&arena, shim.config.real_compiler);

    shim.endpoint = os_getenv(&arena, "UCC_ENDPOINT");
    if (shim.endpoint.empty() && shim.config.endpoint.size) shim.endpoint = os_from_utf8(&arena, shim.config.endpoint);
    if (shim.endpoint.empty()) shim.endpoint = os_default_endpoint(&arena);

    os_client_capture(&arena, argc, argv, &shim.info, &shim.relay);
    if (shim.config.pch_debug_info && args_create_pch(&arena, shim.info.args))
        shim.info.args = args_append(&arena, shim.info.args, kPchDebugInfoArg);

    if (env_flag(&arena, "UCC_DISABLE")) {
        shim.require_server = false;
        compile_directly(&shim, "UCC_DISABLE is set");
    }

    RequestFields fields = {};
    fields.kind = RequestKind::Compile;
    fields.char_size = kOsCharSize;
    fields.compiler = shim.compiler.bytes_with_nul();
    fields.cwd = shim.info.cwd.bytes_with_nul();
    fields.args = shim.info.args;
    fields.env = shim.info.env;
    fields.stdout_handle = shim.info.stdout_handle;
    fields.stderr_handle = shim.info.stderr_handle;
    fields.client_pid = os_pid();
    fields.priority_class = shim.info.priority_class;
    Bytes request = encode_request(&arena, fields);

    Reply reply = {};
    Exchange result = exchange(&arena, shim.endpoint, request, true, kBusyTimeoutMs, &reply);
    if (result == Exchange::NoServer) {
        if (shim.config.server.size == 0) compile_directly(&shim, "no server is running and ucc.cfg names none to start");
        OsStr server = os_from_utf8(&arena, shim.config.server);
        if (!os_start_server(&arena, server, shim.endpoint)) compile_directly(&shim, "the server could not be started");
        // Only the first compiles of a cold start wait here, for as long as the server takes to open its pipe.
        u64 deadline = os_now_ns() + static_cast<u64>(shim.config.start_timeout_ms) * 1000000ull;
        do {
            os_sleep_ms(1);
            result = exchange(&arena, shim.endpoint, request, true, kBusyTimeoutMs, &reply);
        } while (result == Exchange::NoServer && os_now_ns() < deadline);
        if (result == Exchange::NoServer) compile_directly(&shim, "the server did not come up in time");
    }
    if (result == Exchange::ConnectFailed) compile_directly(&shim, "the server refused the connection");
    if (result == Exchange::IoFailed) compile_directly(&shim, "the server went away mid-compile");

    Status status = static_cast<Status>(reply.header.status);
    if (status != Status::Ok) compile_directly(&shim, status_name(status));

    if (reply.text.size) os_write_stderr(reply.text);
    if (shim.verbose) {
        double total_ms = static_cast<double>(os_now_ns() - shim.started_ns) / 1e6;
        double child_ms = static_cast<double>(reply.header.child_ns) / 1e6;
        double server_us = static_cast<double>(reply.header.server_ns - reply.header.child_ns) / 1e3;
        errf("ucc: via server, exit %d, compiler %.1f ms, server overhead %.0f us, shim total %.1f ms\n",
             reply.header.exit_code, child_ms, server_us, total_ms);
    }
    finish(&shim, reply.header.exit_code);
}

}  // namespace uc::ucc

int main(int argc, char** argv) { return uc::ucc::shim_main(argc, argv); }
