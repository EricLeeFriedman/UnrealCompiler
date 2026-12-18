# Distributed builds: our compiler with Horde

How a `Compiler=Ucc` build is spread over other machines with Unreal Build Accelerator (UBA) and
Horde, what our compiler does differently there, and what is still to come. Issue #536 tracks
the work.

## In short

UBT already knows how to distribute compiles: its UBA executor asks a Horde server for agents,
starts UBA on them, and sends them compiles. Nothing about the compiler is installed on an agent;
UBA serves every file a remote process reads, the compiler's own executables included, from the
machine that started the build. On top of that:

1. `ucc.exe` notices UBA and behaves in the ways UBA needs (below), whoever runs it.
2. `ucc-build` is a UBA host itself (`--uba`): it keeps its own scheduling (history-based order,
   memory brake, the compile server and our frontend on this machine) and hands the compiles no
   local slot has taken to Horde agents through `UbaHost.dll`. `UccBuildExecutor` uses it for a
   build UBT would distribute.
3. Next, after measuring: teach UBA that `ucc.exe` is a clang-cl-style compiler, so it prefetches
   includes and keeps outputs in memory as it does for clang-cl.

## How UBT and UBA distribute a build

Read from the pinned engine (UE 5.8.4), `Engine/Source/Programs/UnrealBuildTool/Executors/UnrealBuildAccelerator`
and `Engine/Source/Programs/UnrealBuildAccelerator`.

- **Which actions.** `UBAExecutor.CanRunRemotely`: the action allows UBA (`bCanExecuteInUBA`) and
  remote execution (`bCanExecuteRemotely`), and is not a link unless `-UBALinkRemote`.
  `VCToolChain` allows every compile except one that creates a precompiled header (the critical
  path) or writes a shared PDB. `Compiler=Ucc` goes through `VCToolChain` as a Clang, so its
  compiles qualify as clang-cl's do.
- **Which agents.** `UBAAgentCoordinatorHorde.Init` reads the Horde providers
  (`[UbaController] Providers`, default `Uba.Provider.Horde`) from the Engine ini hierarchy,
  `BuildConfiguration.xml` (`<Horde><Server>`) and the command line (`-UBAHorde=`). A provider
  with a server and not disabled (`Enabled=False`, `-UBADisableHorde`) gives a coordinator, which
  asks Horde for compute agents from its pool. `-UBADisableRemote`, `-UBANoDetour` and `-NoUBA`
  keep everything local.
- **What an agent needs.** Nothing of ours. The agent runs `UbaAgent`, which Horde gives it from the
  host's UBA binaries. A remote process sees the host's paths (with UBT's VFS off, the default)
  and the host's environment; each file it opens is looked up in the host's directory table and
  fetched by content hash, then cached on the agent. That covers `ucc.exe`, `ucc.cfg`, the
  bundled `llvm\bin\clang-cl.exe`, clang's headers, the engine's headers and the MSVC and Windows
  SDK headers alike.
- **Child processes.** UBA detours `CreateProcessW` in every process it runs, so a child runs on
  the same agent, detoured too, with rules of its own. Our driver's two children (`ucc.exe
  --ucc-frontend` and LLVM's `clang-cl.exe`) are covered.
- **Outputs.** Every file a remote process tree writes, except in the temporary folder, is sent
  back to the host when the action ends, and deletes and renames are replayed there.
- **Rules by file name.** UBA picks per-process rules by the executable's name
  (`UbaApplicationRules.cpp`). `clang-cl.exe` gets clang-cl's: an include crawler that sends the
  headers a compile will read before it asks, `.obj` and `.d` outputs kept in memory, temporary
  files never touching disk. `ucc.exe` is not on the list and gets the defaults: no crawler, and
  its outputs go through disk. Both are correct; the defaults are slower on a remote agent, as
  every header is a request the first time an agent sees it.

## What ucc.exe does under UBA

The driver checks whether `UbaDetours.dll` is loaded in its process, which UBA injects into every
process it runs, locally or on an agent. `UCC_UBA=1` or `0` overrides the check. Under UBA:

| Without UBA | Under UBA | Why |
|---|---|---|
| The compile server, when one is running or `ucc.cfg` names one | Always compiles in this process tree | UBA cannot see what the server's processes read and write, and an agent has no server |
| One line appended to `frontend.log` | One file per object in `frontend-uba\` beside `frontend.log`, named by a hash of the object's path | An append from an agent sends the whole log to the agent and back, and concurrent compiles on different agents would overwrite each other's lines. A compile run again replaces its file |

Files the driver hands to its children stay where they are without UBA: our module beside the
object (`<object>.ucc.ll`, deleted after the LLVM step) and the response files in the cache
folder. Not the temporary folder: UBA keeps each process's temporary files to itself, so
`clang-cl` started by `ucc.exe` would not find them there (a first Horde run showed every compile
of ours falling back that way). The predefines cache itself stays in
`%LOCALAPPDATA%\UnrealCompiler\cache`: an agent reads the host's copy, and a compile that has to
make one sends it back for the next.

To count our compiles in a distributed build:

```powershell
Get-Content $env:LOCALAPPDATA\UnrealCompiler\frontend-uba\*.log | ForEach-Object { $_.Split("`t")[0] } | Group-Object | Select-Object Name, Count
```

## ucc-build as a UBA host

`ucc-build --uba <folder>` loads `UbaHost.dll` from the engine's
`Engine\Binaries\Win64\UnrealBuildAccelerator\x64` at run time and drives it through its C
interface (`Host/Public/UbaHost.h`), as UBT does through `EpicGames.UBA` and Epic's `UbaNinja`
does from C++. No UBA code is compiled into `ucc-build` (`src/exec/uba.h`).

- **The session.** The same one UBT's executor opens: storage in
  `%ProgramData%\Epic\UnrealBuildAccelerator` (40 GB, compressed), port 1345, outputs written to
  disk, this process's environment for remote processes. If another UBA host on the machine holds
  that storage, `ucc-build` uses `<storage>-ucc-build` instead.
- **Local actions** run exactly as without `--uba`: the scheduler's job slots, the memory brake,
  the compile server, our frontend. When one succeeds, its outputs are registered with the
  session (`SessionServer_RegisterNewFile`), so an agent that reads a PCH or generated file later
  gets the new contents. UBT does the same for actions it runs without detours.
- **Remote actions.** The scheduler (`RemoteRunner` in `src/exec/run.h`) gets up to 576 remote
  slots (`--uba-remote`) beside its local ones. Local slots always take the most urgent ready
  action, so the critical path stays here; a remote slot takes the most urgent action left that
  UBT lets run remotely (`bCanExecuteRemotely` and `bCanExecuteInUBA`, not a link). An agent asks
  the host for work when it has a free core; UBA calls `ucc-build` back, and a remote slot queues
  an action for it right then (`SessionServer_RunProcessRemote`), so the agent gets it in the
  same answer.
- **Weights.** An agent runs processes until their weights add up to its logical processor
  count, and when its memory runs low (90% of its commit limit, UbaAgent's default) it kills the
  newest and gives it back. A unity compile of ours can peak above 4 GB, so a compile's weight is
  the memory it is expected to peak at over the memory an agent has per logical processor
  (`uba_remote_weight`), at least 1 and at most 8:
  - The expected peak is the one the history file recorded for the action (`ProcessHandle_GetPeakMemory`
    on an agent; a local run's job peak can only raise it, since a compile the compile server ran
    shows only the small process that handed it over), or its module's average for a new file.
    A compile never measured expects 3 GB: the first build on a machine has no history, and with
    weight 1 for every compile an agent with 24 logical processors and 63 GB killed 480 compiles
    (a third of what it was sent) in one clean editor build.
  - The memory per logical processor starts at 2 GB. Each time an agent kills a compile for memory
    (UBA logs `returned process ... (Running out of memory)`), it drops by a quarter, at most once
    in 10 s since one shortage kills several in a row, down to 512 MB; after each minute without a
    kill it rises by an eighth, back up to 2 GB.
  The summary line says how many compiles agents killed for memory and the memory per core the
  last ones were sent with.
- **Given back or failed.** An agent that disconnects gives its processes back; `ucc-build`
  cancels the queued copy and runs the action here. An action that fails on an agent also runs
  again here, so an agent's own trouble cannot fail the build and real compile errors are
  reported from this machine. Such an action first prints the agent's exit code and the last 12
  lines of its output there. UBT retries a narrower set of remote failures locally.
- **Agents.** Three ways in, all ending in UBA's `NetworkServer_AddClient`:
  - `--uba-control` (what `UccBuildExecutor` uses): agents arrive on standard input as
    `agent <host> <port> [<crypto>]` lines, and `ucc-build` reports how many cores its waiting
    remote work could use as `@ucc-uba demand <n>` lines on standard output (once a second, when
    the number changes), then `@ucc-uba done` at the end. `--uba-crypto <key>` sets the key the
    host listens with, so agents started with the same key are accepted.
  - `--uba-horde` loads `UbaCoordinatorHorde.dll` from the same folder, Epic's Horde coordinator
    for C++ hosts, for running `ucc-build` without UBT. It reads only engine-wide settings and
    logs in through `OidcToken.exe`, which can need an interactive sign-in, so the executor does
    not use it. The engine does not ship the DLL prebuilt; build it with
    `Engine\Build\BatchFiles\Build.bat UbaCoordinatorHorde Win64 Development`.
  - `--uba-agents host[:port],...` connects to machines running `UbaAgent.exe -listen`, without
    Horde.
- **Which ran where.** An action an agent ran ends its `[n/total]` line with ` (remote)`.
- **At the end** `ucc-build` prints UBA's own summary (not with `--quiet`) and a line with the
  agents asked for, the actions they ran, those they gave back unfinished and those that failed
  there.

`UccBuildExecutor.TryCreate` checks whether UBA would distribute the build through Horde, reading
the settings as `UBAExecutor` and `UBAAgentCoordinatorHorde` do, so the benchmark flags (`-NoUBA`,
`-UBADisableRemote`, `-UBADisableHorde`) keep the build on this machine. When it would, it runs
`ucc-build` with `--uba <folder> --uba-control` and asks Horde for agents itself, exactly as UBT's
UBA executor does: the same `AddHorde` sign-in (the token UGS or UBT already holds, or
`UE_HORDE_TOKEN`), the same pool and limits (`HordeMaxCores`, `HordeDelay`), through UBT's own
`UBAHordeSession`. Each agent Horde hands out goes to `ucc-build` as an `agent` line, and the
demand `ucc-build` reports decides how many more to ask for, the way UBT's executor uses its
queue. Nothing extra is needed: a build that distributes with UBT's UBA executor distributes the
same way through `ucc-build`. UBT's log says:

```
UnrealCompiler executor: using <package> (...), with Horde agents from https://horde.example.com (pool <pool>) through Unreal Build Accelerator
```

If the Horde session cannot open, the executor logs a warning and `ucc-build` builds on this
machine. Without `UbaHost.dll` it steps aside and UBT's own executor runs the build.
`UCC_BUILD_LOCAL=1` keeps `ucc-build`
on this machine only; `UCC_BUILD_DISABLE=1` still turns it off altogether. The executor is a file
`install-ucc.ps1` copies into the engine, so an engine set up from an older package keeps the old
behaviour until `install-ucc.ps1` runs again (`-Check` reports the difference).

## Testing

The steps, in order. Each needs only the one before it.

1. **UBA on one machine.** A `Compiler=Ucc` build with UBT's UBA executor and remote execution off
   (`UCC_BUILD_DISABLE=1`, `-UBADisableRemote`). This runs every compile detoured, children
   included, and checks objects, dependency files and `frontend-uba` lines. Compare its object
   count and `ours` count with a `ucc-build` build of the same target.
2. **`ucc-build` with one named agent.** `UbaAgent.exe -listen` on a second machine and
   `UCC_BUILD_ARGS=--uba <folder> --uba-agents <machine>`: checks the host side without Horde.
   The summary line shows how many actions ran there; compare outputs with step 1 and start the
   editor ([use-compiler-ucc.md](use-compiler-ucc.md#check-that-it-works)).
3. **Horde with one helper agent.** The same build with the Horde provider enabled and the second
   machine in the pool, once through `ucc-build` and once
   through UBT's UBA executor (`UCC_BUILD_DISABLE=1`).
4. **Timing.** A clean build of each of the three (one machine, UBT's UBA executor with Horde,
   `ucc-build` with Horde), two runs each. That also shows what the missing include crawler costs,
   which decides whether the UBA rules change comes next.

## Limits

- `bUseVFS` (UBT's experimental virtual paths) is not supported: clang-cl reads its overlay
  through arguments our frontend does not take. It is off by default.
- PCH creation and links run on the host (UBT's choice for every compiler).
- On agents, `ucc.exe` and its frontend child get UBA's default rules: no include prefetch.
- `ucc-build` does not use UBA's cache server or its process racing, and gives agents no
  known-inputs list ahead of a compile.
- `--uba-horde` (the coordinator DLL, used only without UBT) reads only engine-wide settings.
- Not yet run on a real Horde pool; the steps above are how it gets checked.
