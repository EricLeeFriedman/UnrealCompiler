# Machine and engine setup for M0

Everything here happens once per benchmark machine. Versions and UBT flags were checked against
the pinned 5.8.4 source (`Engine/Config/Windows/Windows_SDK.json` and the UBT sources).

## 1. Machine

- One dedicated Windows machine. Record cores, RAM and NVMe model (the runner also records them
  in `run.json`).
- High performance power plan: `powercfg /setactive SCHEME_MIN`.
- Microsoft Defender exclusions for the engine folder, `projects\`, and every `Intermediate\`
  folder. Real-time scanning of build output skews timings badly.
- Nothing else running during a run. UBA local only: no remote helpers, no Horde agents.

## 2. Toolchains (Visual Studio 2026)

UE 5.8 supports Visual Studio 2026 (18.0 or later) and VS 2022 (17.14 or later). This repo assumes
VS 2026 only. The versions come from the engine's own `Windows_SDK.json` at the pinned commit.

| Tool | Version | Why |
|---|---|---|
| MSVC toolset | **14.50, with cl.exe 14.50.35723 or later** | 14.50 is the engine's preferred VS 2026 toolset (14.44 is the fallback). UBT bans a toolset by its `cl.exe` product version, and bans 14.50 below 35723 (internal compiler errors) and 14.44 below 35211. A VS servicing update replaces `cl.exe` but keeps the folder name, so a folder named `14.50.35717` can hold a newer, allowed `cl.exe`. 14.51 and newer fail to build 5.8: `nvtess.h` includes `<hash_map>`, which newer STLs removed, and Epic fixed it only in main. |
| clang-cl | **LLVM 20.1.8** | First entry of the engine's preferred Clang versions (minimum 18.1.8). |
| Windows SDK | **10.0.22621.0** (10.0.26100 also works) | The engine's main SDK version. |
| .NET | 10.0 | What 5.8 lists for VS 2026. UBT also ships its own .NET SDK. |

**In the Visual Studio Installer** (Modify on your VS 2026 install):

- Workloads: **Game development with C++** (with its Unreal Engine components), **Desktop
  development with C++**, and **.NET desktop development**.
- Individual components:
  - **MSVC v14.50 x64/x86 build tools** and the matching **v14.50 ATL** (component IDs
    `Microsoft.VisualStudio.Component.VC.14.50.18.0.x86.x64` and `...VC.14.50.18.0.ATL`). Keep them
    even when the installer adds a newer default toolset. Then **update VS 2026** (Visual Studio
    Installer, Update) so the 14.50 `cl.exe` is 35723 or newer.
  - **Windows 11 SDK (10.0.22621.0)**.

**clang-cl:** install **LLVM 20.1.8** from the LLVM GitHub releases (`LLVM-20.1.8-win64.exe`) to
`C:\Program Files\LLVM`. The clang that comes with the Visual Studio Installer ("C++ Clang Compiler
for Windows") follows VS updates, so it is harder to pin. clang-cl still uses the MSVC
headers and libraries that UBT picks.

The benchmark doesn't pin an MSVC version on the command line. UBT skips banned toolsets and picks
the first preferred one, which is 14.50 when its `cl.exe` is new enough. (A pinned
`-CompilerVersion` would have to equal a full folder name or `cl.exe` version, because UBT
compares whole version numbers.) `tools\bench\bench.bat check` predicts UBT's pick from the
`cl.exe` versions, and each step's `ubt.log` records the toolchain that UBT actually used.

`tools\bench\bench.bat check` finds each of these and reports what is missing. The versions it
looks for live under `requirements` in `tools/bench/bench.json`.

## 3. Engine: create the fork and pin a commit

The engine is pinned, not committed. One-time steps:

1. Link your GitHub account to your Epic Games account (Epic account settings, Apps and
   Accounts), then accept the invitation to the `EpicGames` GitHub organization.
2. Fork `EpicGames/UnrealEngine` to your account. Forks of it stay private and are visible only
   to other members of the Epic organization, which is what the EULA requires.
3. Choose the 5.8 commit to pin and copy its full SHA. Currently pinned: the `5.8.4 release` commit
   on the fork's `release` branch.
4. Edit `tools/engine/engine.lock.json`: set `repo` to your fork's clone URL and `commit` to that
   SHA. Commit this change; it is the only engine-related thing that goes in this repo.
5. Fetch it:
   ```powershell
   powershell -ExecutionPolicy Bypass -File tools\engine\fetch-engine.ps1
   ```
   This creates `engine\` (gitignored), fetches exactly that commit, runs `Setup.bat` and
   `GenerateProjectFiles.bat`. To keep the engine on a short path instead, which avoids Windows
   path-length trouble, pass `-Dest D:\UE58` and set `UC_ENGINE_ROOT=D:\UE58`.
6. `fetch-engine.ps1 -Check` (or `tools\bench\bench.bat check`) confirms the checkout is at the
   pinned commit. Each run records the engine commit in `run.json`.

**Why a fetch script and not a submodule:** a submodule needs a reachable repo and commit before
it can be added, makes every recursive clone pull a 20+ GB repository, and forces the engine
inside this repo's path. The lock file plus script gives the same guarantee (one exact commit,
always available) and lets the engine live anywhere. If you prefer a submodule later, add it at
`engine/` pointing at the same fork and commit.

To move to a new engine commit, change `commit` in the lock file and rerun the script. Results
from different commits are not comparable.

To build with our compiler, build this repository, make the package
(`tools\package\make_package.py`), run its `Engine\install-ucc.ps1` and set `Compiler=Ucc` (see
[packaging.md](packaging.md)). The script changes the engine checkout and rebuilds UBT; run it
again after fetching a new engine commit ([ubt-compiler-ucc.md](ubt-compiler-ucc.md)).

## 4. Projects

- **Editor**: nothing to set up; the target is `UnrealEditor`.
- **Blank C++**: checked in at `projects/BlankCpp`. It is equivalent to the Blank C++ template
  with one actor class, so the touch scenarios have a game .cpp and a game header to touch.
- **Lyra**: ships in the engine repo at `Samples/Games/Lyra`, so the engine fetch brings it. Nothing
  to set up.

## 5. Distributed builds stay off

You don't need to change your machine's distributed-build setup. Every benchmark command passes
flags that keep the build on this machine, and command-line flags override `BuildConfiguration.xml`
and ini settings. The flags were checked against the pinned 5.8.4 UBT:

| Flag | Turns off |
|---|---|
| `-NoXGE` | Incredibuild (XGE) |
| `-NoSNDBS` | SN-DBS |
| `-NoFASTBuild` | FASTBuild |
| `-UBADisableRemote` | UBA remote helpers. UBT always runs through the UBA executor, which then compiles locally |
| `-UBADisableHorde` | Horde agents and the Horde cache |
| `-nocache` | UBA cache reads, which would turn compiles into downloads |

They live in `executor_args` in `tools/bench/bench.json`. `tools\bench\bench.bat check` fails if any
of them are missing. It also lists the distributed settings it finds on the machine, so you can see
what is being overridden: entries in every `BuildConfiguration.xml` UBT reads, `[UbaController]` or
Horde sections in `%ProgramData%\Epic\Unreal Engine\Engine\Config\SystemEngine.ini`, and installed
Incredibuild, FASTBuild or SN-DBS tools.

Running UBT by hand for comparison? Add the same six flags.

UBA still writes its trace (`Engine\Programs\UnrealBuildTool\Trace.uba`), and the runner collects it
for each step. To measure without UBA's process detouring as well, add `-NoUBA` to `executor_args`
in `tools/bench/bench.local.json`. UBT still uses the UBA executor, but without detouring.
