// ucc-server: the warm compile server.
//
// Milestone 1 behaviour: every compile is passed through to the real compiler named in the
// request (clang-cl or cl), run with the shim's working directory, environment, priority and
// output handles. The process stays up between builds, which is where parsed-header snapshots
// will live later.
//
// Each worker thread owns one connection slot and one arena. A compile here is a wait on a child
// process, so a worker per connection is the right shape for now; when the server compiles in
// process, connection handling and the per-core compile pool separate.
//
// After startup the server makes no heap allocations: per-request memory comes from the worker's
// arena, which is reset after every request.
#include "base/arena.h"
#include "base/atomic.h"
#include "base/heap_guard.h"
#include "server/client.h"
#include "server/os.h"
#include "server/protocol.h"

#include <cstdlib>
#include <cstring>

namespace uc::ucc {

static const u64 kWorkerArenaReserve = 2ull * kMaxRequestSize;
static const u32 kMaxWorkers = 1024;

// Counters shared by every worker. Plain integers, only ever touched through base/atomic.h.
struct Stats {
    u64 compiles;
    u64 failed_to_start;
    u64 cancelled;
    u64 bad_requests;
    u64 child_ns;
    u64 child_cpu_ns;
    u64 overhead_ns;
    u64 active;
    u64 peak_active;
    u64 started_ns;  // written once before the workers start
};

struct Server;

struct Worker {
    Server* server;
    u32 index;
    WorkerIo io;
    Arena arena;
    OsThread thread;
};

struct Server {
    Endpoint endpoint;
    Worker* workers;
    u32 worker_count;
    Stats stats;
    u32 workers_running;  // atomic
};

// Zero-filled arena memory is a live Server and a live Worker: nothing is constructed, and
// run_server sets the non-zero fields by hand.
UC_ASSERT_PLAIN_DATA(Stats);
UC_ASSERT_PLAIN_DATA(Worker);
UC_ASSERT_PLAIN_DATA(Server);

static void respond(Worker* w, Status status, i32 exit_code, u32 os_error, Bytes text, u64 request_ns, u64 child_ns,
                    u64 child_cpu_ns) {
    u64 server_ns = os_now_ns() - request_ns;
    Bytes response = encode_response(&w->arena, status, exit_code, os_error, text, server_ns, child_ns, child_cpu_ns);
    os_write(&w->io, response);
}

// Appends "key=<decimal>\n". Hand-rolled so worker threads never enter the C runtime's formatting
// code, which may allocate per-thread state on first use.
static char* append_stat(char* at, const char* key, u64 value) {
    while (*key) *at++ = *key++;
    *at++ = '=';
    char digits[20];
    u32 count = 0;
    do {
        digits[count++] = static_cast<char>('0' + value % 10);
        value /= 10;
    } while (value);
    while (count) *at++ = digits[--count];
    *at++ = '\n';
    return at;
}

static Bytes stats_text(Worker* w) {
    Server* s = w->server;
    Stats* st = &s->stats;
    u64 compiles = atomic_load(&st->compiles);
    u64 overhead_us = atomic_load(&st->overhead_ns) / 1000;
    char* text = push_array<char>(&w->arena, 1024);  // 13 lines, each under 48 bytes
    char* at = text;
    at = append_stat(at, "protocol", kProtocolVersion);
    at = append_stat(at, "pid", os_pid());
    at = append_stat(at, "workers", s->worker_count);
    at = append_stat(at, "uptime_s", (os_now_ns() - st->started_ns) / 1000000000ull);
    at = append_stat(at, "compiles", compiles);
    at = append_stat(at, "failed_to_start", atomic_load(&st->failed_to_start));
    at = append_stat(at, "cancelled", atomic_load(&st->cancelled));
    at = append_stat(at, "bad_requests", atomic_load(&st->bad_requests));
    at = append_stat(at, "child_ms_total", atomic_load(&st->child_ns) / 1000000);
    at = append_stat(at, "child_cpu_ms_total", atomic_load(&st->child_cpu_ns) / 1000000);
    at = append_stat(at, "overhead_us_total", overhead_us);
    at = append_stat(at, "overhead_us_mean", compiles ? overhead_us / compiles : 0);
    at = append_stat(at, "peak_concurrent", atomic_load(&st->peak_active));
    return {reinterpret_cast<const u8*>(text), static_cast<u64>(at - text)};
}

static void handle_compile(Worker* w, const Request& request, u64 request_ns) {
    Stats* st = &w->server->stats;
    u64 active = atomic_add(&st->active, 1) + 1;
    atomic_max(&st->peak_active, active);

    ChildResult child = os_run_child(&w->io, &w->arena, request);
    atomic_sub(&st->active, 1);

    if (child.cancelled) {
        atomic_add(&st->cancelled, 1);
        return;  // nobody is listening for a response
    }
    if (!child.spawned) {
        atomic_add(&st->failed_to_start, 1);
        respond(w, Status::SpawnFailed, -1, child.os_error, {}, request_ns, 0, 0);
        return;
    }
    u64 total_ns = os_now_ns() - request_ns;
    atomic_add(&st->compiles, 1);
    atomic_add(&st->child_ns, child.child_ns);
    atomic_add(&st->child_cpu_ns, child.child_cpu_ns);
    atomic_add(&st->overhead_ns, total_ns > child.child_ns ? total_ns - child.child_ns : 0);
    respond(w, Status::Ok, child.exit_code, 0, {}, request_ns, child.child_ns, child.child_cpu_ns);
}

static void handle_connection(Worker* w) {
    RequestHeader header;  // plain-data-ok: os_read fills all of it or we return
    if (!os_read(&w->io, &header, sizeof(header))) return;
    u64 request_ns = os_now_ns();

    Status status = validate_request_header(header, kOsCharSize);
    Request request = {};
    if (status == Status::Ok) {
        u64 payload_size = header.total_size - sizeof(header);
        u8* payload = static_cast<u8*>(arena_push(&w->arena, payload_size + 8, 8));
        if (payload_size && !os_read(&w->io, payload, payload_size)) return;
        status = decode_request(header, {payload, payload_size}, &request);
    }
    if (status != Status::Ok) {
        atomic_add(&w->server->stats.bad_requests, 1);
        respond(w, status, -1, 0, {}, request_ns, 0, 0);
        return;
    }

    switch (static_cast<RequestKind>(header.kind)) {
        case RequestKind::Compile:
            handle_compile(w, request, request_ns);
            break;
        case RequestKind::Ping:
            respond(w, Status::Ok, 0, 0, {}, request_ns, 0, 0);
            break;
        case RequestKind::Stats:
            respond(w, Status::Ok, 0, 0, stats_text(w), request_ns, 0, 0);
            break;
        case RequestKind::Shutdown:
            respond(w, Status::Ok, 0, 0, {}, request_ns, 0, 0);
            os_endpoint_shutdown(&w->server->endpoint);
            break;
    }
}

static void worker_main(void* arg) {
    Worker* w = static_cast<Worker*>(arg);
    atomic_add(&w->server->workers_running, 1);
    for (;;) {
        Accept accepted = os_accept(&w->io);
        if (accepted == Accept::Shutdown) break;
        if (accepted == Accept::Client) {
            arena_reset(&w->arena);
            handle_connection(w);
        }
        os_disconnect(&w->io);  // also resets the slot after a failed accept
        if (accepted == Accept::Failed) os_sleep_ms(10);  // never spin on a persistent error
    }
}

// ---------------------------------------------------------------- command line

struct Options {
    const char* endpoint;
    u32 workers;
    enum { Run, Ping, StatsCmd, Stop, Help } command;  // Run is 0, the default
    bool bad;
};

static Options parse_options(int argc, char** argv) {
    Options o = {};
    for (int i = 1; i < argc; ++i) {
        const char* a = argv[i];
        if (!strcmp(a, "--endpoint") && i + 1 < argc) o.endpoint = argv[++i];
        else if (!strcmp(a, "--workers") && i + 1 < argc) o.workers = static_cast<u32>(strtoul(argv[++i], nullptr, 10));
        else if (!strcmp(a, "--ping")) o.command = Options::Ping;
        else if (!strcmp(a, "--stats")) o.command = Options::StatsCmd;
        else if (!strcmp(a, "--stop")) o.command = Options::Stop;
        else if (!strcmp(a, "--help") || !strcmp(a, "-h")) o.command = Options::Help;
        else o.bad = true;
    }
    return o;
}

static const char kUsage[] =
    "ucc-server: the UnrealCompiler compile server\n"
    "  ucc-server [--endpoint NAME] [--workers N]   run until told to stop\n"
    "  ucc-server --ping  [--endpoint NAME]         exit 0 if a server is running, 2 if not\n"
    "  ucc-server --stats [--endpoint NAME]         print the running server's counters\n"
    "  ucc-server --stop  [--endpoint NAME]         ask the running server to exit\n"
    "The driver shim starts the server on demand; you rarely need to start it yourself.\n";

static int run_client_command(Arena* arena, OsStr endpoint, RequestKind kind) {
    RequestFields fields = {};
    fields.kind = kind;
    fields.char_size = kOsCharSize;
    Bytes request = encode_request(arena, fields);
    Reply reply = {};
    Exchange result = exchange(arena, endpoint, request, false, 5000, &reply);
    if (result == Exchange::NoServer) {
        errf("ucc-server: no server is running on %s\n", os_to_utf8(arena, endpoint));
        return 2;
    }
    if (result != Exchange::Ok || reply.header.status != static_cast<u16>(Status::Ok)) {
        errf("ucc-server: request failed (%s)\n",
             result == Exchange::Ok ? status_name(static_cast<Status>(reply.header.status)) : "connection error");
        return 1;
    }
    os_write_stdout(reply.text);
    return 0;
}

static int run_server(Arena* arena, OsStr endpoint_name, u32 requested_workers) {
    Server* server = push_struct_zero<Server>(arena);
    server->stats.started_ns = os_now_ns();

    Claim claim = os_endpoint_open(&server->endpoint, endpoint_name);
    if (claim == Claim::AlreadyRunning) return 0;  // several shims raced to start one; that is fine
    if (claim != Claim::Ok) {
        errf("ucc-server: cannot listen on %s\n", os_to_utf8(arena, endpoint_name));
        return 1;
    }

    // More slots than cores: UBT runs about one action per core, and Live Coding or a second UBT
    // can add to that. An idle slot costs one parked thread and address space, no committed memory.
    u32 count = requested_workers ? requested_workers : os_cpu_count() * 2;
    if (count < 16 && !requested_workers) count = 16;
    if (count > kMaxWorkers) count = kMaxWorkers;
    server->worker_count = count;
    server->workers = push_array_zero<Worker>(arena, count);

    for (u32 i = 0; i < count; ++i) {
        Worker* w = &server->workers[i];
        w->server = server;
        w->index = i;
        ArenaDesc desc = {kWorkerArenaReserve, 64 * 1024, "ucc worker"};
        if (!arena_init(&w->arena, desc) || !os_worker_init(&w->io, &server->endpoint, i)) {
            errf("ucc-server: cannot set up worker %u\n", i);
            return 1;
        }
    }
    for (u32 i = 0; i < count; ++i) {
        if (!os_thread_start(&server->workers[i].thread, worker_main, &server->workers[i])) {
            errf("ucc-server: cannot start worker thread %u\n", i);
            return 1;
        }
    }

    // Thread startup may allocate (the C runtime's per-thread data, a sanitizer's bookkeeping), so
    // the heap is sealed only once every worker has reached its own code.
    while (atomic_load(&server->workers_running) < count) os_sleep_ms(1);
    heap_seal();  // from here on, any heap allocation is a bug

    for (u32 i = 0; i < count; ++i) os_thread_join(&server->workers[i].thread);
    os_endpoint_close(&server->endpoint);
    return 0;
}

}  // namespace uc::ucc

int main(int argc, char** argv) {
    using namespace uc;
    using namespace uc::ucc;

    Arena arena = {};
    ArenaDesc desc = {64ull << 20, 64 * 1024, "ucc server"};
    if (!arena_init(&arena, desc)) return 1;

    Options options = parse_options(argc, argv);
    if (options.bad || options.command == Options::Help) {
        os_write_stderr({reinterpret_cast<const u8*>(kUsage), sizeof(kUsage) - 1});
        return options.bad ? 1 : 0;
    }

    OsStr endpoint = options.endpoint ? os_from_cstr(&arena, options.endpoint) : os_getenv(&arena, "UCC_ENDPOINT");
    if (endpoint.empty()) endpoint = os_default_endpoint(&arena);

    switch (options.command) {
        case Options::Ping: return run_client_command(&arena, endpoint, RequestKind::Ping);
        case Options::StatsCmd: return run_client_command(&arena, endpoint, RequestKind::Stats);
        case Options::Stop: return run_client_command(&arena, endpoint, RequestKind::Shutdown);
        default: return run_server(&arena, endpoint, options.workers);
    }
}
