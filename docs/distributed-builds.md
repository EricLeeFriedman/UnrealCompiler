# Distributed builds: our compiler with Horde

How a `Compiler=Ucc` build is spread over other machines with Unreal Build Accelerator (UBA) and
Horde, what our compiler does differently there, and what is still to come. Issue #536 tracks
the work.

## In short

UBT already knows how to distribute compiles: its UBA executor asks a Horde server for agents,
starts UBA on them, and sends them compiles. Nothing about the compiler is installed on an agent;
UBA serves every file a remote process reads, the compiler's own executables included, from the
machine that started the build. So the plan is:

1. **Now.** When a build would be distributed through Horde, `UccBuildExecutor` steps aside and
   UBT's own UBA executor runs the build. `Compiler=Ucc` compiles go to Horde agents like any
   clang-cl compile. `ucc.exe` notices UBA and behaves in the ways UBA needs (below).
2. **Next, after measuring.** Teach UBA that `ucc.exe` is a clang-cl-style compiler, so it
   prefetches includes and keeps outputs in memory as it does for clang-cl, and decide whether
   `ucc-build` should become a UBA host itself (its own scheduling and groups, UBA's agents).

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
| Our module beside the object (`<object>.ucc.ll`), then deleted | In the temporary folder (`ucc-<pid>.ll`) | UBA keeps temporary files in memory and never sends them back; the module beside the object would be written, sent and deleted on the host for every compile |
| The predefines' response file, and clang-cl's response file when a forced include has a `.pch` of ours, in the cache folder | In the temporary folder | The same |
| One line appended to `frontend.log` | One file per object in `frontend-uba\` beside `frontend.log`, named by a hash of the object's path | An append from an agent sends the whole log to the agent and back, and concurrent compiles on different agents would overwrite each other's lines. A compile run again replaces its file |

`UCC_KEEP_IR=1` still keeps the module beside the object. The predefines cache itself stays in
`%LOCALAPPDATA%\UnrealCompiler\cache`: an agent reads the host's copy, and a compile that has to
make one sends it back for the next.

To count our compiles in a distributed build:

```powershell
Get-Content $env:LOCALAPPDATA\UnrealCompiler\frontend-uba\*.log | ForEach-Object { $_.Split("`t")[0] } | Group-Object | Select-Object Name, Count
```

## ucc-build and Horde

`ucc-build` schedules on one machine. When `UccBuildExecutor.TryCreate` finds that UBA would
distribute the build through Horde, it returns nothing and UBT's log says:

```
UnrealCompiler executor: not used, Unreal Build Accelerator distributes this build through Horde (https://horde.example.com); set UCC_BUILD_LOCAL=1 to use ucc-build instead
```

It reads the settings as `UBAExecutor` and `UBAAgentCoordinatorHorde` do, so the benchmark flags
(`-NoUBA`, `-UBADisableRemote`, `-UBADisableHorde`) keep `ucc-build` in use as before.
`UCC_BUILD_LOCAL=1` keeps it for a build that would otherwise be distributed (it then compiles on
this machine only); `UCC_BUILD_DISABLE=1` still turns it off altogether. The executor is a file
`install-ucc.ps1` copies into the engine, so an engine set up from an older package keeps using
`ucc-build` for every build until `install-ucc.ps1` runs again (`-Check` reports the difference).

Why not have `ucc-build` send work to Horde itself, as #536 first proposed? UBA is the part that
makes remote compiles work: the file system it serves to agents, its content-addressed transfers
and cache, and its detours. Reimplementing that is far more work than using it, and UBT already
drives it. The choice that remains is who schedules:

- **UBT's UBA executor** (now): no new code, the path Epic tests, Horde's agent allocation and UBA's
  cache included. It does not use `ucc-build`'s history-based order, its groups or its memory brake.
- **`ucc-build` as a UBA host** (later, if measurements show the scheduling matters): `ucc-build`
  loads `UbaHost.dll` and uses its C API, as UBT does through `EpicGames.UBA`, and starts a Horde
  coordinator. It keeps its own scheduling and could send a group of files to an agent as one
  process once our frontend compiles groups.

## Testing

The steps, in order. Each needs only the one before it.

1. **UBA on one machine.** A `Compiler=Ucc` build with UBT's UBA executor and remote execution off
   (`UCC_BUILD_DISABLE=1`, `-UBADisableRemote`). This runs every compile detoured, children
   included, and checks objects, dependency files and `frontend-uba` lines. Compare its object
   count and `ours` count with a `ucc-build` build of the same target.
2. **Horde with one helper agent.** The same build with the Horde provider enabled and a second
   machine in the pool. UBA's summary (`-UBAPrintSummary`) shows how many processes ran remotely;
   compare outputs with step 1 and start the editor
   ([use-compiler-ucc.md](use-compiler-ucc.md#check-that-it-works)).
3. **Timing.** A clean build with Horde against the same build on one machine, two runs each, to
   see what the missing include crawler costs. That decides whether the UBA rules change comes
   next.

## Limits

- `bUseVFS` (UBT's experimental virtual paths) is not supported: clang-cl reads its overlay
  through arguments our frontend does not take. It is off by default.
- PCH creation runs on the host (UBT's choice for every compiler).
- On agents, `ucc.exe` and its frontend child get UBA's default rules: no include prefetch.
- Not yet run on a real Horde pool; the steps above are how it gets checked.
