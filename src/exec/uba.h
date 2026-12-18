// ucc-build as an Unreal Build Accelerator host: compiles run on other machines' agents, found
// through Horde or named on the command line, while ucc-build keeps choosing what runs when
// (docs/distributed-builds.md).
//
// UBA is Epic's: ucc-build loads UbaHost.dll from the engine at run time and calls its C
// interface (Engine/Source/Programs/UnrealBuildAccelerator/Host/Public/UbaHost.h). Nothing of it
// is compiled in. The session it opens is the one UBT's own executor would open: the same
// storage folder, port and agents, so a Horde pool set up for UBT serves ucc-build unchanged.
//
// What runs where:
//   - Every action ucc-build starts on this machine runs as it always has (exec/run.h's
//     run_action: the compile server, our frontend through the shim, the memory brake). When it
//     succeeds, its outputs are registered with the session, so agents that read them later (a
//     PCH, a generated header) get the new contents. UBT does the same for actions it runs
//     without UBA's detours.
//   - The scheduler's remote slots (RemoteRunner) send ready compiles to agents. An agent asks
//     the host for work; the session calls back here, and a remote slot queues the most urgent
//     remote-capable action for it right then, so the agent's request is answered with it.
//   - An action that fails on an agent, or that an agent gives back unfinished (it disconnected),
//     runs again here. UBT retries remote failures locally too, for a narrower set of failures;
//     one rule for all keeps an agent's problem from failing the build.
//
// Agents come from Horde through UBT itself (UccBuildExecutor asks for them with UBT's own login
// and settings and passes them on: UbaOptions::control), through UbaCoordinatorHorde.dll, Epic's
// coordinator for C++ hosts, or from a list of machines running `UbaAgent.exe -listen`.
#pragma once

#include "exec/run.h"

namespace uc::exec {

struct UbaOptions {
    Str binaries_dir;  // the folder with UbaHost.dll: Engine/Binaries/Win64/UnrealBuildAccelerator/x64
    Str root_dir;      // UBA's storage; empty: %ProgramData%\Epic\UnrealBuildAccelerator, as UBT's
    u32 port;          // the port agents connect to; 0: 1345, as UBT's
    u32 max_remote;    // remote actions at once; 0: kUbaDefaultMaxRemote
    bool horde;        // ask Horde for agents through UbaCoordinatorHorde.dll
    Str agents;        // comma-separated host[:port] of machines running UbaAgent -listen
    Str crypto;        // the 32-hex-digit key agents' connections are encrypted with; empty: none
    // Agents come from the program that started ucc-build (UBT's UccBuildExecutor), which asks
    // Horde for them as UBT would: it writes "agent <host> <port> [<crypto>]" lines to our
    // standard input, and reads "@ucc-uba demand <n>" lines, the remote-capable actions waiting,
    // from our standard output.
    bool control;
};
UC_ASSERT_PLAIN_DATA(UbaOptions);

// The default for UbaOptions::max_remote: as many as UBT allows a Horde session by default
// (UnrealBuildAcceleratorHordeConfig's MaxCores) would keep busy.
constexpr u32 kUbaDefaultMaxRemote = 576;

// The UbaHost.dll functions ucc-build calls, with the signatures of UbaHost.h. Handles are
// opaque; C++ references there are pointers here. A test fills one with fakes (uba_start_with).
#if defined(_WIN32)
using UbaChar = wchar_t;
#else
using UbaChar = char;
#endif
struct UbaApi {
    // UBA's log goes through a callback (as UBT's): type 0 error, 1 warning, 2 info, 3 detail, 4 debug.
    void* (*CreateCallbackLogWriter)(void (*begin)(), void (*end)(), void (*log)(u8 type, const UbaChar* text, u32 length));
    void (*DestroyCallbackLogWriter)(void* writer);
    void* (*NetworkServer_Create)(void* writer, u32 workers, u32 send_size, u32 receive_timeout_s, bool quic);
    bool (*NetworkServer_StartListen)(void* server, int port, const UbaChar* ip, const UbaChar* crypto);
    bool (*NetworkServer_AddClient)(void* server, const UbaChar* ip, int port, const UbaChar* crypto);
    void (*NetworkServer_Stop)(void* server);
    void (*NetworkServer_Destroy)(void* server);
    void* (*StorageServer_Create)(void* server, const UbaChar* root, u64 capacity, bool compressed, void* writer,
                                  const UbaChar* zone);
    void (*StorageServer_Destroy)(void* storage);
    void* (*SessionServerCreateInfo_Create)(void* storage, void* server, void* writer, const UbaChar* root,
                                            const UbaChar* trace_file, bool disable_custom_allocator,
                                            bool launch_visualizer, bool reset_cas, bool write_to_disk,
                                            bool detailed_trace, bool allow_wait_on_mem, bool allow_kill_on_mem,
                                            bool store_intermediate_compressed);
    void (*SessionServerCreateInfo_Destroy)(void* info);
    void* (*SessionServer_Create)(void* info, const u8* environment, u32 environment_size);
    void (*SessionServer_SetRemoteProcessAvailable)(void* session, void (*available)(void* user, bool cross_arch),
                                                    void* user);
    void (*SessionServer_SetRemoteProcessReturned)(void* session, void (*returned)(void* process, void* user),
                                                   void* user);
    bool (*SessionServer_RegisterNewFile)(void* session, const UbaChar* path);
    void* (*SessionServer_RunProcessRemote)(void* session, void* start_info, float weight, const void* known_inputs,
                                            u32 known_input_count, bool allow_cross_arch);
    void (*SessionServer_PrintSummary)(void* session);
    void (*SessionServer_Destroy)(void* session);
    void* (*ProcessStartInfo_Create)(const UbaChar* application, const UbaChar* arguments, const UbaChar* working_dir,
                                     const UbaChar* description, u32 priority_class, u64 output_stats_threshold_ms,
                                     bool track_inputs, const UbaChar* log_file, void* exited);
    void (*ProcessStartInfo_Destroy)(void* start_info);
    u32 (*ProcessHandle_GetExitCode)(const void* handle);
    const UbaChar* (*ProcessHandle_GetLogLine)(const void* handle, u32 index);
    u64 (*ProcessHandle_GetTotalProcessorTime)(const void* handle);  // 100 ns ticks
    u64 (*ProcessHandle_GetTotalWallTime)(const void* handle);       // 100 ns ticks
    u64 (*ProcessHandle_GetPeakMemory)(const void* handle);          // bytes; may be null (older engines)
    bool (*ProcessHandle_WaitForExit)(const void* handle, u32 timeout_ms);
    void (*ProcessHandle_Cancel)(const void* handle, bool terminate);
    void (*ProcessHandle_Destroy)(const void* handle);
    const void* (*Process_GetStartInfo)(const void* process);
    bool (*Uba_GetExclusiveAccess)(const UbaChar* root);  // may be null (older engines)
};
UC_ASSERT_PLAIN_DATA(UbaApi);

// Epic's coordinator interface (UbaCoordinator.h): a C++ object whose virtual functions are
// called through its table. `create_info` is a UbaCoordinatorCreateInfo.
// The weight UBA gives a remote action that peaked at `peak_mb` on an agent before (0: unknown):
// 1 up to kUbaMbPerWeight, more above it, at most kUbaMaxWeight. Agents commonly have about 2 GB
// of memory for each logical processor.
constexpr u32 kUbaMbPerWeight = 2048;
constexpr float kUbaMaxWeight = 4.0f;
float uba_remote_weight(u32 peak_mb);

struct UbaCoordinatorApi {
    void* (*create)(const void* create_info);
    void (*destroy)(void* coordinator);
};
UC_ASSERT_PLAIN_DATA(UbaCoordinatorApi);

struct UbaStats {
    u32 agents;     // connections asked for: by the coordinator, --uba-agents or the control input
    u32 sent;       // actions queued for agents
    u32 ran;        // of those, finished on an agent
    u32 given_back; // given back unfinished by an agent (it disconnected): run here instead
    u32 failed;     // failed on an agent: run here instead, its output in the log
};
UC_ASSERT_PLAIN_DATA(UbaStats);

struct Uba;

// Loads UbaHost.dll from options.binaries_dir and opens a session listening for agents. The
// environment the agents' processes see is this process's at this point, so call it after the
// build's environment is set. Null, with the reason printed, if UBA cannot be used.
Uba* uba_start(Arena* arena, const UbaOptions& options, u32 action_count);
// The same with the functions given instead of loaded; no coordinator. For tests.
Uba* uba_start_with(Arena* arena, const UbaOptions& options, u32 action_count, const UbaApi& api);

// The remote slots for RunOptions::remote.
RemoteRunner uba_remote_runner(Uba* uba);

// What a local action needs: the default runner, then the session told about its outputs.
struct UbaLocalRunner {
    ActionRunner* runner;
    Uba* uba;
};
UC_ASSERT_PLAIN_DATA(UbaLocalRunner);
// A RunActionFn; `context` is a UbaLocalRunner*.
SpawnResult uba_run_local(void* context, Arena* arena, const Graph& graph, u32 action);

// Lets go of the agents and closes the session. `print_summary`: UBA's own summary to stdout,
// when any action went to an agent.
UbaStats uba_stop(Uba* uba, bool print_summary);

// Exposed for tests: the action a remote process was queued for, from the description it was
// given ("<status> #<action>"); ~0u if there is none.
u32 uba_action_from_description(const UbaChar* description);

// Takes one line of --uba-control input ("agent <host> <port> [<crypto>]") and connects to that
// agent; any other line is ignored. The input thread calls it for each line; tests call it directly.
void uba_control_line(Uba* uba, Arena* arena, Str line);

}  // namespace uc::exec
