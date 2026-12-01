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

## 2. Toolchains

Install the Visual Studio, MSVC and clang-cl versions that Epic's 5.8 release notes list, side by
side. UBT picks the compiler from `-Compiler=` (see `tools/bench/bench.json`).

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
