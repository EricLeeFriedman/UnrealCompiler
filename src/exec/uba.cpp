#include "exec/uba.h"

#include "base/atomic.h"
#include "base/heap_guard.h"
#include "exec/text.h"
#include "server/client.h"
#include "server/os.h"

namespace uc::exec {

using ucc::errf;
using ucc::OsStr;

static_assert(sizeof(UbaChar) == sizeof(ucc::os_char), "UBA's tchar is the platform's wide or narrow char");

// UbaDefaultConstants.h and UBT's UnrealBuildAcceleratorConfig defaults.
static const u32 kDemandReportMs = 1000;
static const u32 kDefaultPort = 1345;
static const u32 kNetworkWorkers = 192;
static const u32 kSendSize = 256 * 1024;
static const u32 kReceiveTimeoutSeconds = 10 * 60;
static const u64 kStoreCapacity = u64{40} << 30;
static const u32 kBelowNormalPriority = 0x00004000;  // ProcessPriority_BelowNormal

// How long an agent's request for work waits for a remote slot to queue an action for it. The
// agent asks again 200 ms after an empty answer, so waiting a little is cheaper than missing.
static const u32 kAgentRequestWaitMs = 50;
// How often the coordinator is told how many cores would be busy (UBA's CoordinatorWrapper).
static const u32 kCoordinatorUpdateMs = 2000;

// UbaCoordinator.h's CoordinatorCreateInfo.
struct UbaCoordinatorCreateInfo {
    const UbaChar* work_dir;
    const UbaChar* binaries_dir;
    u32 max_core_count;
    bool logging;
};
UC_ASSERT_PLAIN_DATA(UbaCoordinatorCreateInfo);

// The order of uba::Coordinator's virtual functions. It has no virtual destructor, so its own
// come first in the table of the class that implements it.
enum CoordinatorSlot : u32 {
    kSetAddClientCallback = 0,
    kSetTargetCoreCount = 1,
    kSetUpdateStatusCallback = 2,
    kSetLogCallback = 3,
    kRequestCacheServer = 4,
    kStop = 5,
};

struct Uba {
    UbaApi api;
    void* writer;
    void* network;
    void* storage;
    void* session;
    OsStr binaries_dir;
    OsStr root_dir;
    u32 max_remote;

    UbaCoordinatorApi coordinator_api;
    void* coordinator;
    ucc::OsThread coordinator_thread;
    bool coordinator_thread_started;

    // UbaOptions::control: agents arrive on standard input, demand goes to standard output.
    ucc::OsThread reporter_thread;
    bool reporter_started;
    ucc::OsThread input_thread;  // never joined: it waits on input that may never end
    Arena input_arena;
    u32 adding;  // under `lock`: agents the input thread is connecting to now

    // Shared with UBA's threads, which call back from the network.
    Lock lock;
    Cond changed;
    u32 wanted;     // agents' requests for work no remote slot has taken yet
    u32 queued;     // actions queued for agents so far; a request waits for this to change
    bool stopping;
    u32 demand;     // atomic: remote-capable actions that are ready
    u32 in_flight;  // atomic: actions on agents now
    u32* given_back;  // atomic, per action: an agent gave it back
    u32 action_count;
    UbaStats stats;   // atomic fields
    UbaWeightControl weight;  // under `lock`
    u32 kills_at_start;       // s_memory_kills when the session opened
};
UC_ASSERT_PLAIN_DATA(Uba);

// ---------------------------------------------------------------- small helpers

static OsStr os_str(Arena* arena, Str text) {
    return ucc::os_from_utf8(arena, {reinterpret_cast<const u8*>(text.data), text.len});
}

static u32 uba_strlen(const UbaChar* s) {
    u32 n = 0;
    while (s[n]) ++n;
    return n;
}

u32 uba_action_from_description(const UbaChar* description) {
    if (!description) return ~0u;
    u32 end = uba_strlen(description);
    u32 at = end;
    while (at != 0 && description[at - 1] >= '0' && description[at - 1] <= '9') --at;
    if (at == end || at == 0 || description[at - 1] != '#' || end - at > 9) return ~0u;
    u32 action = 0;
    for (u32 i = at; i < end; ++i) action = action * 10 + static_cast<u32>(description[i] - '0');
    return action;
}

// A line of UBA's into `out` as UTF-8, cut to fit; for log callbacks, which have no arena.
static u32 to_utf8(const UbaChar* s, char* out, u32 capacity) {
    u32 n = 0;
    for (u32 i = 0; s[i] && n + 4 < capacity; ++i) {
        u32 c = static_cast<u32>(s[i]);
        if constexpr (sizeof(UbaChar) == 2) {
            u32 next = static_cast<u32>(s[i + 1]);
            if (c >= 0xD800 && c < 0xDC00 && next >= 0xDC00 && next < 0xE000) {
                c = 0x10000 + ((c - 0xD800) << 10) + (next - 0xDC00);
                ++i;
            }
        } else {
            c &= 0xFF;  // already UTF-8: copied byte by byte
            out[n++] = static_cast<char>(c);
            continue;
        }
        if (c < 0x80) {
            out[n++] = static_cast<char>(c);
        } else if (c < 0x800) {
            out[n++] = static_cast<char>(0xC0 | c >> 6);
            out[n++] = static_cast<char>(0x80 | (c & 0x3F));
        } else if (c < 0x10000) {
            out[n++] = static_cast<char>(0xE0 | c >> 12);
            out[n++] = static_cast<char>(0x80 | (c >> 6 & 0x3F));
            out[n++] = static_cast<char>(0x80 | (c & 0x3F));
        } else {
            out[n++] = static_cast<char>(0xF0 | c >> 18);
            out[n++] = static_cast<char>(0x80 | (c >> 12 & 0x3F));
            out[n++] = static_cast<char>(0x80 | (c >> 6 & 0x3F));
            out[n++] = static_cast<char>(0x80 | (c & 0x3F));
        }
    }
    return n;
}

static void print_line(const char* prefix, const UbaChar* text) {
    char buffer[1024];
    u32 n = 0;
    for (; prefix[n]; ++n) buffer[n] = prefix[n];
    n += to_utf8(text, buffer + n, sizeof(buffer) - n - 1);
    buffer[n++] = '\n';
    ucc::os_write_stdout({reinterpret_cast<const u8*>(buffer), n});
}

// ---------------------------------------------------------------- callbacks from UBA's threads

// Atomic: processes agents gave back because their memory ran low, counted from UBA's log. The
// log callback has no user pointer, so this is the process's; each session reads the difference.
static u32 s_memory_kills;

bool uba_log_is_memory_kill(const UbaChar* text, u32 length) {
    static const char kReason[] = "(Running out of memory)";
    static const char kReturned[] = "returned process";
    const u32 reason_len = sizeof(kReason) - 1;
    const u32 returned_len = sizeof(kReturned) - 1;
    if (!text) return false;
    bool returned = false;
    for (u32 at = 0; at + returned_len <= length && !returned; ++at) {
        u32 i = 0;
        while (i < returned_len && text[at + i] == static_cast<UbaChar>(kReturned[i])) ++i;
        returned = i == returned_len;
    }
    if (!returned) return false;
    for (u32 at = 0; at + reason_len <= length; ++at) {
        u32 i = 0;
        while (i < reason_len && text[at + i] == static_cast<UbaChar>(kReason[i])) ++i;
        if (i == reason_len) return true;
    }
    return false;
}

// UBA's own log, shown as UBT's UBA executor shows it: errors, warnings and information; its
// detail and debug lines (a line per file an agent stores, for one) are left out.
static void on_log_scope() {}
static void on_log(u8 type, const UbaChar* text, u32 length) {
    // An agent's kill for memory shows only as a detail line of the session's.
    if (type == 3 && uba_log_is_memory_kill(text, length)) atomic_add(&s_memory_kills, 1u);
    if (type > 2) return;
    UbaChar line[1024] = {};
    u32 n = length < 1023 ? length : 1023;
    for (u32 i = 0; i < n; ++i) line[i] = text[i];
    line[n] = 0;
    print_line(type == 0 ? "error: " : type == 1 ? "warning: " : "", line);
}

// An agent asks for work and UBA's queue is empty. If an action is ready for it, a remote slot
// queues it; waiting for that here means the agent gets it in this answer.
static void on_remote_available(void* user, bool cross_architecture) {
    Uba* uba = static_cast<Uba*>(user);
    if (cross_architecture) return;  // our tools are x64 only (allowCrossArchitecture is false)
    u32 demand = atomic_load(&uba->demand);
    if (demand == 0) return;
    lock_acquire(&uba->lock);
    if (!uba->stopping) {
        if (uba->wanted < demand) ++uba->wanted;
        u32 queued = uba->queued;
        cond_wake_all(&uba->changed);
        u64 deadline = ucc::os_now_ns() + u64{kAgentRequestWaitMs} * 1000000;
        for (u64 now = ucc::os_now_ns(); uba->queued == queued && now < deadline; now = ucc::os_now_ns())
            cond_wait_ms(&uba->changed, &uba->lock, static_cast<u32>((deadline - now) / 1000000) + 1);
    }
    lock_release(&uba->lock);
}

// An agent gives a process back unfinished: it disconnected, or could not start it. UBA puts it
// back in its queue for another agent; the remote slot waiting for it cancels it instead and it
// runs here, as UBT's scheduler does.
static void on_remote_returned(void* process, void* user) {
    Uba* uba = static_cast<Uba*>(user);
    const void* start_info = uba->api.Process_GetStartInfo(process);
    if (!start_info) return;
    // ProcessStartInfo begins with application, arguments, workingDir, description.
    const UbaChar* description = static_cast<const UbaChar* const*>(start_info)[3];
    u32 action = uba_action_from_description(description);
    if (action < uba->action_count) atomic_store(&uba->given_back[action], 1u);
}

static bool on_add_client(void* user, const UbaChar* ip, u16 port, const UbaChar* crypto) {
    Uba* uba = static_cast<Uba*>(user);
    atomic_add(&uba->stats.agents, 1u);
    return uba->api.NetworkServer_AddClient(uba->network, ip, port, crypto);
}

static void on_coordinator_log(void*, u8 type, const UbaChar* text) {
    if (type > 2) return;  // LogEntryType_Detail and below
    print_line(type == 0 ? "ucc-build: Horde: error: " : type == 1 ? "ucc-build: Horde: warning: " : "ucc-build: Horde: ",
               text);
}

static void* coordinator_function(void* coordinator, CoordinatorSlot slot) {
    return (*static_cast<void***>(coordinator))[slot];
}

// Asks Horde for as many cores as there is remote work, every two seconds, as UBA's
// CoordinatorWrapper does for UBT's shader and ninja builds.
static void coordinator_main(void* param) {
    Uba* uba = static_cast<Uba*>(param);
    using SetTargetCoreCount = void (*)(void* self, u32 count);
    SetTargetCoreCount set_target = reinterpret_cast<SetTargetCoreCount>(coordinator_function(uba->coordinator, kSetTargetCoreCount));
    lock_acquire(&uba->lock);
    while (!uba->stopping) {
        u32 want = min_of(atomic_load(&uba->demand) + atomic_load(&uba->in_flight), uba->max_remote);
        lock_release(&uba->lock);
        heap_allow_begin("the Horde coordinator allocates");
        set_target(uba->coordinator, want);
        heap_allow_end();
        lock_acquire(&uba->lock);
        if (!uba->stopping) cond_wait_ms(&uba->changed, &uba->lock, kCoordinatorUpdateMs);
    }
    lock_release(&uba->lock);
}

// UbaOptions::control: tells the program that asks Horde for agents how much remote work waits,
// once a second when it changes, as "@ucc-uba demand <n>" lines it keeps out of the build log.
static void reporter_main(void* param) {
    Uba* uba = static_cast<Uba*>(param);
    u32 reported = ~0u;
    lock_acquire(&uba->lock);
    while (!uba->stopping) {
        u32 demand = atomic_load(&uba->demand);
        if (demand != reported) {
            reported = demand;
            char line[48] = "@ucc-uba demand ";
            u32 n = 16;
            n += format_u64(line + n, demand);
            line[n++] = '\n';
            ucc::os_write_stdout({reinterpret_cast<const u8*>(line), n});
        }
        cond_wait_ms(&uba->changed, &uba->lock, kDemandReportMs);
    }
    lock_release(&uba->lock);
}

void uba_control_line(Uba* uba, Arena* arena, Str line) {
    Str words[4] = {};
    u32 count = 0;
    for (u64 at = 0; at < line.len && count < 4;) {
        while (at < line.len && (line.data[at] == ' ' || line.data[at] == '\t')) ++at;
        u64 start = at;
        while (at < line.len && line.data[at] != ' ' && line.data[at] != '\t') ++at;
        if (at > start) words[count++] = Str{line.data + start, at - start};
    }
    if (count < 3 || !str_eq(words[0], str_lit("agent"))) return;
    u32 port = 0;
    for (u64 i = 0; i < words[2].len && port < 65536; ++i) {
        char c = words[2].data[i];
        if (c < '0' || c > '9') return;
        port = port * 10 + static_cast<u32>(c - '0');
    }
    if (port == 0 || port > 65535) return;
    lock_acquire(&uba->lock);
    bool stopping = uba->stopping;
    if (!stopping) ++uba->adding;
    lock_release(&uba->lock);
    if (stopping) return;
    OsStr host = os_str(arena, words[1]);
    OsStr crypto = os_str(arena, words[3]);
    atomic_add(&uba->stats.agents, 1u);
    heap_allow_begin("UbaHost.dll allocates");
    bool ok = uba->api.NetworkServer_AddClient(uba->network, host.ptr, static_cast<int>(port), crypto.ptr);
    heap_allow_end();
    if (!ok) {
        Text text = {};
        text_init(&text, arena);
        put(&text, "ucc-build: could not connect to the UBA agent at ");
        put(&text, words[1]);
        put_char(&text, ':');
        put_u64(&text, port);
        put_char(&text, '\n');
        ucc::os_write_stdout({reinterpret_cast<const u8*>(text.chars.data), text.chars.count});
    }
    lock_acquire(&uba->lock);
    --uba->adding;
    cond_wake_all(&uba->changed);
    lock_release(&uba->lock);
}

static void input_main(void* param) {
    Uba* uba = static_cast<Uba*>(param);
    char buffer[4096];
    u32 kept = 0;  // the start of a line not finished yet
    for (;;) {
        if (kept == sizeof(buffer)) kept = 0;  // a line this long is not ours
        i64 got = stdin_read(buffer + kept, static_cast<u32>(sizeof(buffer) - kept));
        if (got <= 0) return;
        u32 end = kept + static_cast<u32>(got);
        u32 start = 0;
        for (u32 i = kept; i < end; ++i) {
            if (buffer[i] != '\n') continue;
            u32 len = i - start;
            if (len != 0 && buffer[start + len - 1] == '\r') --len;
            Temp temp = temp_begin(&uba->input_arena);
            uba_control_line(uba, &uba->input_arena, Str{buffer + start, len});
            temp_end(temp);
            start = i + 1;
        }
        kept = end - start;
        for (u32 i = 0; i < kept; ++i) buffer[i] = buffer[start + i];
    }
}

// ---------------------------------------------------------------- remote slots

static bool take_slot(void* context, u32 wait_ms) {
    Uba* uba = static_cast<Uba*>(context);
    lock_acquire(&uba->lock);
    if (uba->wanted == 0 && !uba->stopping) cond_wait_ms(&uba->changed, &uba->lock, wait_ms);
    bool taken = uba->wanted != 0;
    if (taken) --uba->wanted;
    lock_release(&uba->lock);
    return taken;
}

static void set_demand(void* context, u32 ready) { atomic_store(&static_cast<Uba*>(context)->demand, ready); }

float uba_remote_weight(u32 peak_mb, u32 mb_per_weight) {
    if (peak_mb == 0) peak_mb = kUbaUnknownPeakMb;
    if (mb_per_weight == 0) mb_per_weight = kUbaMbPerWeight;
    if (peak_mb <= mb_per_weight) return 1.0f;
    float weight = static_cast<float>(peak_mb) / static_cast<float>(mb_per_weight);
    return weight < kUbaMaxWeight ? weight : kUbaMaxWeight;
}

u32 uba_weight_control_update(UbaWeightControl* control, u32 kills, u64 now_ns) {
    if (control->mb_per_weight == 0) control->mb_per_weight = kUbaMbPerWeight;
    if (kills != control->kills_seen) {
        control->kills_seen = kills;
        // A quarter less memory per weight: about a third fewer compiles at once on each agent.
        if (now_ns - control->changed_ns >= kUbaLowerIntervalNs || control->mb_per_weight == kUbaMbPerWeight) {
            control->mb_per_weight = max_of(control->mb_per_weight / 4 * 3, kUbaMinMbPerWeight);
            control->changed_ns = now_ns;
        }
    } else if (control->mb_per_weight < kUbaMbPerWeight && now_ns - control->changed_ns >= kUbaRaiseIntervalNs) {
        control->mb_per_weight = min_of(control->mb_per_weight + control->mb_per_weight / 8, kUbaMbPerWeight);
        control->changed_ns = now_ns;
    }
    return control->mb_per_weight;
}

// The lines of an agent's output a failure there shows.
constexpr u32 kFailureLines = 12;

static SpawnResult run_remote(void* context, Arena* arena, const Graph& graph, u32 index) {
    Uba* uba = static_cast<Uba*>(context);
    const UbaApi& api = uba->api;
    const Action& action = graph.actions[index];
    Text description = {};
    text_init(&description, arena);
    put(&description, graph_str(&graph, action.status));
    put(&description, " #");
    put_u64(&description, index);
    OsStr application = os_str(arena, graph_str(&graph, action.command_path));
    OsStr arguments = os_str(arena, graph_str(&graph, action.command_args));
    OsStr working_dir = os_str(arena, graph_str(&graph, action.working_dir));
    OsStr desc = os_str(arena, text_str(&description));
    static const UbaChar kEmpty[1] = {};

    atomic_store(&uba->given_back[index], 0u);
    atomic_add(&uba->in_flight, 1u);
    lock_acquire(&uba->lock);
    u32 kills = atomic_load(&s_memory_kills) - uba->kills_at_start;
    float weight = uba_remote_weight(action.peak_mb, uba_weight_control_update(&uba->weight, kills, ucc::os_now_ns()));
    lock_release(&uba->lock);
    heap_allow_begin("UbaHost.dll allocates");
    void* start_info = api.ProcessStartInfo_Create(application.ptr, arguments.ptr, working_dir.ptr, desc.ptr,
                                                   kBelowNormalPriority, 0, false, kEmpty, nullptr);
    void* process = api.SessionServer_RunProcessRemote(uba->session, start_info, weight, nullptr, 0, false);
    heap_allow_end();
    atomic_add(&uba->stats.sent, 1u);
    lock_acquire(&uba->lock);
    ++uba->queued;
    cond_wake_all(&uba->changed);
    lock_release(&uba->lock);

    u64 started = ucc::os_now_ns();
    for (;;) {
        if (api.ProcessHandle_WaitForExit(process, 100)) break;
        if (atomic_load(&uba->given_back[index]) != 0) {
            api.ProcessHandle_Cancel(process, true);
            api.ProcessHandle_WaitForExit(process, 10000);
            break;
        }
    }
    u64 wall = ucc::os_now_ns() - started;

    SpawnResult result = {};
    u32 exit_code = api.ProcessHandle_GetExitCode(process);
    // A failure on an agent runs again here, as does what an agent gave back: a compile error is
    // then reported from this machine, and an agent's own trouble does not fail the build.
    bool given_back = atomic_exchange(&uba->given_back[index], 0u) != 0;
    if (given_back || exit_code != 0) {
        result.returned = true;
        atomic_add(given_back ? &uba->stats.given_back : &uba->stats.failed, 1u);
        if (!given_back) {
            // What the agent said, so that a failure there that never fails here still has a
            // cause in the log (its last lines: a compile's error, or the agent's own trouble).
            u32 lines = 0;
            while (api.ProcessHandle_GetLogLine(process, lines)) ++lines;
            Text said = {};
            text_init(&said, arena);
            put(&said, "ucc-build: ");
            put(&said, graph_str(&graph, action.status));
            put(&said, " failed on an agent (exit code ");
            put_u64(&said, exit_code);
            put(&said, "); it runs here instead");
            put(&said, lines != 0 ? ". The agent's output ends:\n" : ", and the agent wrote nothing\n");
            for (u32 i = lines > kFailureLines ? lines - kFailureLines : 0; i < lines; ++i) {
                const UbaChar* line = api.ProcessHandle_GetLogLine(process, i);
                put(&said, "  ");
                put(&said, ucc::os_to_utf8(arena, OsStr{line, uba_strlen(line)}));
                put_char(&said, '\n');
            }
            Str text = text_str(&said);
            errf("%.*s", static_cast<int>(text.len), text.data);
        }
    } else {
        result.started = true;
        result.exit_code = 0;
        u64 agent_wall = api.ProcessHandle_GetTotalWallTime(process) * 100;
        result.wall_ns = agent_wall != 0 ? agent_wall : wall;
        result.cpu_ns = api.ProcessHandle_GetTotalProcessorTime(process) * 100;
        if (api.ProcessHandle_GetPeakMemory) result.peak_bytes = api.ProcessHandle_GetPeakMemory(process);
        Text output = {};
        text_init(&output, arena);
        for (u32 i = 0;; ++i) {
            const UbaChar* line = api.ProcessHandle_GetLogLine(process, i);
            if (!line) break;
            put(&output, ucc::os_to_utf8(arena, OsStr{line, uba_strlen(line)}));
            put_char(&output, '\n');
        }
        result.output = text_str(&output);
        atomic_add(&uba->stats.ran, 1u);
    }
    heap_allow_begin("UbaHost.dll frees");
    api.ProcessHandle_Destroy(process);
    api.ProcessStartInfo_Destroy(start_info);
    heap_allow_end();
    atomic_sub(&uba->in_flight, 1u);
    return result;
}

RemoteRunner uba_remote_runner(Uba* uba) {
    RemoteRunner remote = {};
    remote.slots = uba->max_remote;
    remote.take_slot = take_slot;
    remote.run = run_remote;
    remote.demand = set_demand;
    remote.context = uba;
    return remote;
}

SpawnResult uba_run_local(void* context, Arena* arena, const Graph& graph, u32 index) {
    UbaLocalRunner* local = static_cast<UbaLocalRunner*>(context);
    SpawnResult result = run_action(local->runner, arena, graph, index);
    if (!result.started || result.exit_code != 0) return result;
    // Agents see this machine's files through the session, which has to hear about files written
    // outside it, or an agent that reads one later gets what was there before.
    const Action& action = graph.actions[index];
    const UbaApi& api = local->uba->api;
    for (u32 f = action.outputs.first; f < action.outputs.first + action.outputs.count; ++f) {
        Temp temp = temp_begin(arena);
        OsStr path = os_str(arena, graph_str(&graph, graph.files[f]));
        if (ucc::os_file_exists(path)) {
            heap_allow_begin("UbaHost.dll allocates");
            api.SessionServer_RegisterNewFile(local->uba->session, path.ptr);
            heap_allow_end();
        }
        temp_end(temp);
    }
    return result;
}

// ---------------------------------------------------------------- starting and stopping

static bool start_coordinator(Uba* uba, Arena* arena, void* module) {
    uba->coordinator_api.create = reinterpret_cast<void* (*)(const void*)>(library_symbol(module, "UbaCreateCoordinator"));
    uba->coordinator_api.destroy = reinterpret_cast<void (*)(void*)>(library_symbol(module, "UbaDestroyCoordinator"));
    if (!uba->coordinator_api.create || !uba->coordinator_api.destroy) return false;
    UbaCoordinatorCreateInfo info = {};
    info.work_dir = ucc::os_path_join(arena, uba->root_dir, "Horde").ptr;
    info.binaries_dir = uba->binaries_dir.ptr;
    heap_allow_begin("the Horde coordinator allocates");
    uba->coordinator = uba->coordinator_api.create(&info);
    if (uba->coordinator) {
        using SetLogCallback = void (*)(void* self, void (*log)(void*, u8, const UbaChar*), void* user);
        using SetAddClientCallback = void (*)(void* self, bool (*add)(void*, const UbaChar*, u16, const UbaChar*), void* user);
        reinterpret_cast<SetLogCallback>(coordinator_function(uba->coordinator, kSetLogCallback))(uba->coordinator, on_coordinator_log, uba);
        reinterpret_cast<SetAddClientCallback>(coordinator_function(uba->coordinator, kSetAddClientCallback))(uba->coordinator, on_add_client, uba);
    }
    heap_allow_end();
    if (!uba->coordinator) return false;
    uba->coordinator_thread_started = ucc::os_thread_start(&uba->coordinator_thread, coordinator_main, uba);
    return true;
}

// Connects to each machine in a comma-separated host[:port] list that runs UbaAgent -listen.
static void add_agents(Uba* uba, Arena* arena, Str agents) {
    u64 at = 0;
    while (at < agents.len) {
        u64 end = at;
        while (end < agents.len && agents.data[end] != ',') ++end;
        Str item = Str{agents.data + at, end - at};
        at = end + 1;
        if (item.len == 0) continue;
        u32 port = kDefaultPort;
        Str host = item;
        for (u64 i = item.len; i-- > 0;) {
            if (item.data[i] != ':') continue;
            u32 value = 0;
            bool digits = i + 1 < item.len;
            for (u64 d = i + 1; d < item.len; ++d) {
                digits = digits && item.data[d] >= '0' && item.data[d] <= '9';
                value = value * 10 + static_cast<u32>(item.data[d] - '0');
            }
            if (digits && value < 65536) {
                port = value;
                host = Str{item.data, i};
            }
            break;
        }
        OsStr ip = os_str(arena, host);
        static const UbaChar kEmpty[1] = {};
        atomic_add(&uba->stats.agents, 1u);
        heap_allow_begin("UbaHost.dll allocates");
        bool ok = uba->api.NetworkServer_AddClient(uba->network, ip.ptr, static_cast<int>(port), kEmpty);
        heap_allow_end();
        if (!ok) errf("ucc-build: could not connect to the UBA agent at %s\n", push_str(arena, item).data);
    }
}

Uba* uba_start_with(Arena* arena, const UbaOptions& options, u32 action_count, const UbaApi& api) {
    Uba* uba = push_struct_zero<Uba>(arena);
    uba->api = api;
    uba->max_remote = options.max_remote ? options.max_remote : kUbaDefaultMaxRemote;
    uba->action_count = action_count;
    uba->given_back = push_array_zero<u32>(arena, u64{action_count} + 1);
    uba->binaries_dir = os_str(arena, options.binaries_dir);
    lock_init(&uba->lock);
    cond_init(&uba->changed);
    uba->kills_at_start = atomic_load(&s_memory_kills);
    uba->weight.changed_ns = ucc::os_now_ns();

    Str root = options.root_dir;
    if (root.len == 0) {
        Text text = {};
        text_init(&text, arena);
        put(&text, program_data_dir(arena));
        put(&text, text.chars.count != 0 ? "/Epic/UnrealBuildAccelerator" : ".ucc-build-uba");
        root = text_str(&text);
    }
    dir_create(arena, root);
    uba->root_dir = os_str(arena, root);
    // UBA's storage is one process's at a time. Another host on this machine (the editor's
    // shader compiles, another build) gets the default folder; this build then uses its own.
    if (api.Uba_GetExclusiveAccess && !api.Uba_GetExclusiveAccess(uba->root_dir.ptr)) {
        Text text = {};
        text_init(&text, arena);
        put(&text, root);
        put(&text, "-ucc-build");
        root = text_str(&text);
        dir_create(arena, root);
        uba->root_dir = os_str(arena, root);
        errf("ucc-build: another program uses Unreal Build Accelerator's storage; this build uses %s\n",
             push_str(arena, root).data);
        if (!api.Uba_GetExclusiveAccess(uba->root_dir.ptr)) {
            errf("ucc-build: %s is in use too\n", push_str(arena, root).data);
            return nullptr;
        }
    }

    static const UbaChar kEmpty[1] = {};
    heap_allow_begin("UbaHost.dll allocates");
    uba->writer = api.CreateCallbackLogWriter(on_log_scope, on_log_scope, on_log);
    if (uba->writer) uba->network = api.NetworkServer_Create(uba->writer, kNetworkWorkers, kSendSize, kReceiveTimeoutSeconds, false);
    if (uba->network)
        uba->storage = api.StorageServer_Create(uba->network, uba->root_dir.ptr, kStoreCapacity, true, uba->writer, kEmpty);
    if (uba->storage) {
        // As UBT: written outputs go to disk, a process may wait for memory, nothing is reset.
        void* info = api.SessionServerCreateInfo_Create(uba->storage, uba->network, uba->writer, uba->root_dir.ptr, kEmpty,
                                                        false, false, false, true, false, true, false, false);
        if (info) {
            uba->session = api.SessionServer_Create(info, nullptr, 0);
            api.SessionServerCreateInfo_Destroy(info);
        }
    }
    bool listening = false;
    if (uba->session) {
        api.SessionServer_SetRemoteProcessAvailable(uba->session, on_remote_available, uba);
        api.SessionServer_SetRemoteProcessReturned(uba->session, on_remote_returned, uba);
        listening = api.NetworkServer_StartListen(uba->network, static_cast<int>(options.port ? options.port : kDefaultPort),
                                                  kEmpty, os_str(arena, options.crypto).ptr);
    }
    heap_allow_end();
    if (!listening) {
        errf("ucc-build: could not open an Unreal Build Accelerator session (see UBA's messages above)\n");
        uba_stop(uba, false);
        return nullptr;
    }
    if (options.agents.len != 0) add_agents(uba, arena, options.agents);
    if (options.control) {
        uba->reporter_started = ucc::os_thread_start(&uba->reporter_thread, reporter_main, uba);
        if (arena_init(&uba->input_arena, {.reserve_size = megabytes(1), .name = "uba control"}))
            ucc::os_thread_start(&uba->input_thread, input_main, uba);
    }
    return uba;
}

Uba* uba_start(Arena* arena, const UbaOptions& options, u32 action_count) {
    Text path = {};
    text_init(&path, arena);
    put(&path, options.binaries_dir);
#if defined(_WIN32)
    put(&path, "/UbaHost.dll");
#else
    put(&path, "/libUbaHost.so");
#endif
    void* module = library_load(arena, text_str(&path));
    if (!module) {
        errf("ucc-build: cannot load %s\n", push_str(arena, text_str(&path)).data);
        return nullptr;
    }
    UbaApi api = {};
    bool complete = true;
#define UC_UBA_FUNCTION(name)                                                          \
    api.name = reinterpret_cast<decltype(api.name)>(library_symbol(module, #name));   \
    if (!api.name) {                                                                   \
        errf("ucc-build: %s has no %s\n", push_str(arena, text_str(&path)).data, #name); \
        complete = false;                                                              \
    }
    UC_UBA_FUNCTION(CreateCallbackLogWriter)
    UC_UBA_FUNCTION(DestroyCallbackLogWriter)
    UC_UBA_FUNCTION(NetworkServer_Create)
    UC_UBA_FUNCTION(NetworkServer_StartListen)
    UC_UBA_FUNCTION(NetworkServer_AddClient)
    UC_UBA_FUNCTION(NetworkServer_Stop)
    UC_UBA_FUNCTION(NetworkServer_Destroy)
    UC_UBA_FUNCTION(StorageServer_Create)
    UC_UBA_FUNCTION(StorageServer_Destroy)
    UC_UBA_FUNCTION(SessionServerCreateInfo_Create)
    UC_UBA_FUNCTION(SessionServerCreateInfo_Destroy)
    UC_UBA_FUNCTION(SessionServer_Create)
    UC_UBA_FUNCTION(SessionServer_SetRemoteProcessAvailable)
    UC_UBA_FUNCTION(SessionServer_SetRemoteProcessReturned)
    UC_UBA_FUNCTION(SessionServer_RegisterNewFile)
    UC_UBA_FUNCTION(SessionServer_RunProcessRemote)
    UC_UBA_FUNCTION(SessionServer_PrintSummary)
    UC_UBA_FUNCTION(SessionServer_Destroy)
    UC_UBA_FUNCTION(ProcessStartInfo_Create)
    UC_UBA_FUNCTION(ProcessStartInfo_Destroy)
    UC_UBA_FUNCTION(ProcessHandle_GetExitCode)
    UC_UBA_FUNCTION(ProcessHandle_GetLogLine)
    UC_UBA_FUNCTION(ProcessHandle_GetTotalProcessorTime)
    UC_UBA_FUNCTION(ProcessHandle_GetTotalWallTime)
    UC_UBA_FUNCTION(ProcessHandle_WaitForExit)
    UC_UBA_FUNCTION(ProcessHandle_Cancel)
    UC_UBA_FUNCTION(ProcessHandle_Destroy)
    UC_UBA_FUNCTION(Process_GetStartInfo)
#undef UC_UBA_FUNCTION
    api.ProcessHandle_GetPeakMemory =
        reinterpret_cast<decltype(api.ProcessHandle_GetPeakMemory)>(library_symbol(module, "ProcessHandle_GetPeakMemory"));
    api.Uba_GetExclusiveAccess = reinterpret_cast<decltype(api.Uba_GetExclusiveAccess)>(library_symbol(module, "Uba_GetExclusiveAccess"));
    if (!complete) return nullptr;

    Uba* uba = uba_start_with(arena, options, action_count, api);
    if (!uba || !options.horde) return uba;

    Text coordinator = {};
    text_init(&coordinator, arena);
    put(&coordinator, options.binaries_dir);
#if defined(_WIN32)
    put(&coordinator, "/UbaCoordinatorHorde.dll");
#else
    put(&coordinator, "/libUbaCoordinatorHorde.so");
#endif
    void* coordinator_module = library_load(arena, text_str(&coordinator));
    if (!coordinator_module || !start_coordinator(uba, arena, coordinator_module)) {
        errf("ucc-build: cannot use %s, so no Horde agents will help (build it with "
             "Engine\\Build\\BatchFiles\\Build.bat UbaCoordinatorHorde Win64 Development)\n",
             push_str(arena, text_str(&coordinator)).data);
    }
    return uba;
}

UbaStats uba_stop(Uba* uba, bool print_summary) {
    const UbaApi& api = uba->api;
    lock_acquire(&uba->lock);
    uba->stopping = true;
    cond_wake_all(&uba->changed);
    while (uba->adding != 0) cond_wait(&uba->changed, &uba->lock);  // a connection under way
    lock_release(&uba->lock);
    if (uba->reporter_started) {
        ucc::os_thread_join(&uba->reporter_thread);
        static const char kDone[] = "@ucc-uba done\n";
        ucc::os_write_stdout({reinterpret_cast<const u8*>(kDone), sizeof(kDone) - 1});
    }
    heap_allow_begin("UbaHost.dll frees");
    if (uba->coordinator) {
        using Stop = void (*)(void* self);
        reinterpret_cast<Stop>(coordinator_function(uba->coordinator, kStop))(uba->coordinator);
    }
    if (uba->coordinator_thread_started) ucc::os_thread_join(&uba->coordinator_thread);
    if (uba->coordinator) uba->coordinator_api.destroy(uba->coordinator);
    // UBA's summary counts only what went to agents; with none sent it is all zeros (a "Wall Time
    // 0ms" that reads like the build's), so it is left out.
    if (uba->session && print_summary && atomic_load(&uba->stats.sent) != 0) api.SessionServer_PrintSummary(uba->session);
    if (uba->network) api.NetworkServer_Stop(uba->network);
    if (uba->session) api.SessionServer_Destroy(uba->session);
    if (uba->storage) api.StorageServer_Destroy(uba->storage);
    if (uba->network) api.NetworkServer_Destroy(uba->network);
    if (uba->writer) api.DestroyCallbackLogWriter(uba->writer);
    heap_allow_end();
    uba->coordinator = nullptr;
    uba->session = nullptr;
    uba->storage = nullptr;
    uba->network = nullptr;
    uba->writer = nullptr;
    UbaStats stats = uba->stats;
    stats.memory_kills = atomic_load(&s_memory_kills) - uba->kills_at_start;
    stats.mb_per_weight = uba->weight.mb_per_weight ? uba->weight.mb_per_weight : kUbaMbPerWeight;
    return stats;
}

}  // namespace uc::exec
