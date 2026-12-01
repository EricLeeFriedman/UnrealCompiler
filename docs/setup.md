# Machine and engine setup for M0

Everything here happens once per benchmark machine. Flag and config names should be checked
against the pinned 5.8 source; they are marked **verify** where that matters.

## 1. Machine

- One dedicated Windows machine. Record cores, RAM and NVMe model (the runner also records them
  in `run.json`).
- High performance power plan: `powercfg /setactive SCHEME_MIN`.
- Microsoft Defender exclusions for the engine folder, `projects\`, and every `Intermediate\`
  folder. Real-time scanning of build output skews timings badly.
- Nothing else running during a run. UBA local only: no remote helpers, no Horde agents.

## 2. Toolchains (Visual Studio 2026)

UE 5.8 supports Visual Studio 2026 (18.0 or later) and VS 2022 (17.14 or later). This repo assumes
VS 2026 only. Versions below come from Epic's 5.8 Visual Studio setup page and Epic's forum guidance.

| Tool | Version | Why |
|---|---|---|
| MSVC toolset | **14.50** | Epic recommends 14.50 for 5.8 on VS 2026. 14.51 and newer fail to build 5.8: `nvtess.h` includes `<hash_map>`, which newer STLs removed. Epic fixed it in main but not in 5.8. |
| clang-cl | **LLVM 20.1.8** | Epic's recommended LLVM for 5.8 (minimum 18.1.8). |
| Windows SDK | **10.0.26100** (minimum 10.0.22621.0) | Epic's recommended and minimum for 5.8. |
| .NET | 10.0 | What 5.8 lists for VS 2026. UBT also ships its own .NET SDK. |

**In the Visual Studio Installer** (Modify on your VS 2026 install):

- Workloads: **Game development with C++** (with its Unreal Engine components), **Desktop
  development with C++**, and **.NET desktop development**.
- Individual components:
  - **MSVC v14.50 x64/x86 build tools**. Keep it installed even when the installer adds a newer
    default toolset; the benchmark pins 14.50 with `-CompilerVersion=14.50`.
  - **Windows 11 SDK (10.0.26100)**.

**clang-cl:** install **LLVM 20.1.8** from the LLVM GitHub releases (`LLVM-20.1.8-win64.exe`) to
`C:\Program Files\LLVM`. The clang that comes with the Visual Studio Installer ("C++ Clang Compiler
for Windows") follows VS updates, so it is harder to pin. clang-cl still uses the MSVC 14.50
headers and libraries.

`tools\bench\bench.bat check` finds each of these and reports what is missing. The versions it
looks for live under `requirements` in `tools/bench/bench.json`. If UBT rejects the short versions
in `-CompilerVersion=`, put the full one (for example `14.50.35717`) in `bench.local.json`.

## 3. Engine: create the fork and pin a commit

The engine is pinned, not committed. One-time steps:

1. Link your GitHub account to your Epic Games account (Epic account settings, Apps and
   Accounts), then accept the invitation to the `EpicGames` GitHub organization.
2. Fork `EpicGames/UnrealEngine` to your account. Forks of it stay private and are visible only
   to other members of the Epic organization, which is what the EULA requires.
3. Choose the 5.8 commit to pin (for example the `5.8.0-release` tag) and copy its full SHA.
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

## 4. Projects

- **Editor**: nothing to set up; the target is `UnrealEditor`.
- **Blank C++**: checked in at `projects/BlankCpp`. It is equivalent to the Blank C++ template
  with one actor class, so the touch scenarios have a game .cpp and a game header to touch.
- **Lyra**: Lyra is distributed through Fab, not the engine repository. Add it to your library,
  create a project for 5.8 from the Epic Games Launcher, and copy it to `projects\Lyra` so that
  `projects\Lyra\LyraStarterGame.uproject` exists. It is gitignored, since its content falls under
  the UE EULA. If the launcher only offers it for an older engine version, right-click the
  .uproject and switch it to the source engine (**verify** for 5.8).

## 5. UBT / UBA settings

- Keep UBA local: in `%APPDATA%\Unreal Engine\UnrealBuildTool\BuildConfiguration.xml`, make sure
  no Horde or remote helper settings are enabled (**verify** the 5.8 keys).
- To measure without UBA at all, set `"executor_args": ["-NoUBA"]` in
  `tools/bench/bench.local.json`.
