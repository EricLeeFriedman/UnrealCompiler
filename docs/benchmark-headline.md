# The headline benchmark

One clean build of the same target in four ways, each timed the same way, so anyone with a
Windows machine and the engine can reproduce the numbers. `tools\bench\headline.bat` runs a row
with one command and prints its wall time; this page says how to prepare the machine, what each
row runs, and how to check that the build it made works.

(The incremental build matrix and quick mode are in [benchmark.md](benchmark.md).)

## Results so far (preliminary)

On a Ryzen 9 5900X desktop (12 cores, 64 GB), a clean editor build without debug info took about 21 minutes with our
compiler, about 65 minutes with clang-cl and about 2.5 hours with MSVC. These are preliminary: a
rerun on a cleaned machine is in progress, and its medians, from the commands below, will
replace them.

## What is built

The BlankCpp project's editor target, as the four rows build it:

| Setting | Value | Where it comes from |
|---|---|---|
| Target | `BlankCppEditor` with `-Project=<repo>\projects\BlankCpp\BlankCpp.uproject` | `bench.json`, project `blank` |
| Platform, configuration | `Win64 Development` | `bench.json` |
| Unity | on (UBT's default; no `-DisableUnity`) | `bench.json`, `unity.on` |
| Debug info | none: `-NoDebugInfo` for UBT; our modules are planned without `--debug-info` | `headline.py` |
| Processes | 12 at once: `-MaxParallelActions=12` for UBT, `--jobs 12` for ucc-build | `headline.py --jobs` |
| Executor flags | `-NoXGE -NoSNDBS -NoFASTBuild -UBADisableRemote -UBADisableHorde -nocache` (this machine only, no cache) | `bench.json`, `executor_args` |
| Other UBT flags | `-WaitMutex -NoHotReloadFromIDE -Timestamps`; no `-Timing` or `/Bt+` captures | `bench.json`, `common_ubt_args` |

The engine is any UE 5.8.4 checkout with `Setup.bat` run. `headline.py` finds it as `bench.py`
does: `--engine`, else `UC_ENGINE_ROOT`, else `bench.json`'s `engine_root`. Below, `<engine>` is
that folder and `<repo>` is this repository.

## Prerequisites

- **MSVC and the Windows SDK** that UBT picks for 5.8.4 (`tools\bench\bench.bat check` lists them).
- **LLVM 20.1.8** in `C:\Program Files\LLVM` (`clang-cl.exe`, `clang.exe`, `lld-link.exe`). The
  clang-cl row uses it; our rows use its `clang.exe` for the LLVM step and its clang-cl for what
  falls back.
- **Our tools**, built in Release:
  ```
  cmake --preset default
  cmake --build build\default --config Release
  ```
  That makes `build\default\tests\sema\Release\ucc-frontend.exe` (our frontend) and
  `build\default\src\exec\Release\ucc-build.exe` (our build scheduler), the paths `headline.py` uses by
  default (`--ucc-frontend`, `--ucc-build` to change them).
- **The drop-in toolchain**, for the drop-in row only:
  ```
  powershell -ExecutionPolicy Bypass -File tools\ubt\install-toolchain.ps1 -BuildDir build\default -Frontend
  ```
  It fills `<repo>\ucc-toolchain` with our shim as `clang-cl.exe` and writes `frontend = 1` into its
  `ucc.cfg`. ([build-scheduler.md](build-scheduler.md#our-frontend-in-a-stock-ubt-build) says what the
  shim does.)

## The machine

Before every session, and again whenever the machine has been used for something else:

```
tools\bench\headline.bat state
```

It checks what it can and prints `FIX` beside anything that is off:

1. **Power plan**: High performance or Ultimate Performance (`powercfg /setactive SCHEME_MIN`
   selects High performance). On a laptop, plugged in.
2. **Defender**: real-time scanning off, or exclusions for `<repo>`, `<engine>` and
   `C:\Program Files\LLVM` (Windows Security, Virus and threat protection, Exclusions; or
   `Add-MpPreference -ExclusionPath <folder>` as administrator). Without them Defender scans every
   object and module the build writes. Reading the exclusions needs an administrator prompt.
3. **Free disk**: at least 150 GB on the engine's drive.
4. **12 processes**: at least 12 logical processors. Every row runs 12 at once (`--jobs` changes
   it for all rows; compare only rows run with the same number).
5. **History**: by default the ours row is a first build, with no ucc-build history, so it orders
   its actions without knowing their times. `state` reports whether a history file exists; it
   is only read with `run ours --history` (below).
6. **Nothing else running**: no other build (UnrealBuildTool, clang-cl, cl, link, lld-link,
   ucc-build, ucc-frontend processes), no editor, no updates or indexing. `state` counts the build
   processes; the rest is up to you.

Not checked, but keep them the same across rows: the engine commit, the drive the engine is on,
and the machine's temperature (leave a minute between runs on a laptop).

## The four rows

Each run first deletes the target's UBT makefile and runs UBT `-Clean` on the target with the
row's toolchain. That is setup and is not timed. Then the row's commands run, and the wall time
is **from the first command's start to the build's exit**. For the ours row that is the export,
the plan and the build together.

```
tools\bench\headline.bat run msvc     --repeat 3
tools\bench\headline.bat run clang-cl --repeat 3
tools\bench\headline.bat run ours     --repeat 3
tools\bench\headline.bat run drop-in  --repeat 3
```

`--dry-run` (before `run`) prints every command without running anything; it works on any OS.
`--quiet` keeps the build output out of the console (it is still in the logs).

### 1. Stock UBT and MSVC

```
<engine>\Engine\Binaries\DotNET\UnrealBuildTool\UnrealBuildTool.exe BlankCppEditor Win64 Development
    -Project=<repo>\projects\BlankCpp\BlankCpp.uproject -WaitMutex -NoHotReloadFromIDE -Timestamps
    -NoXGE -NoSNDBS -NoFASTBuild -UBADisableRemote -UBADisableHorde -nocache -NoDebugInfo -MaxParallelActions=12
```

UBT chooses the MSVC toolset itself (no `-Compiler`), as it does for anyone building 5.8.4.

### 2. Stock UBT and clang-cl

The same command with `-Compiler=Clang -CompilerVersion=20.1.8` after `-Timestamps`.

### 3. Our build scheduler and our frontend

Three commands, timed together:

```
rem 1. UBT runs UHT and writes its action graph, building nothing.
UnrealBuildTool.exe <the clang-cl row's arguments> -WriteOutdatedActions=<work>\actions.json -Log=<work>\ubt-export.log

rem 2. Each C++ compile becomes our frontend plus the LLVM step; everything else stays UBT's.
python tools\bench\full_build.py --work <work> plan --actions <work>\actions.json ^
    --ucc-frontend build\default\tests\sema\Release\ucc-frontend.exe ^
    --clang "C:\Program Files\LLVM\bin\clang.exe" --clang-cl "C:\Program Files\LLVM\bin\clang-cl.exe"

rem 3. ucc-build runs the plan: our frontends first, then what they could not compile goes to
rem    clang-cl, then the LLVM steps, links and the rest.
python tools\bench\full_build.py --work <work> build --jobs 12 --fallback ^
    --ucc-build build\default\src\exec\Release\ucc-build.exe
```

The headline number uses none of `plan`'s `--pch`, `--stub-pch` or `--share-inline`; they are
measured separately ([full-build.md](full-build.md)). `<work>` is the repetition's
`full-build` folder (below). `build.json` there has the build's own wall time, the frontend
pass's, and how many compiles went back to clang-cl.

**With history.** `run ours --history` passes `--history <results>\ucc-build-history.txt` to
ucc-build (both of `build`'s passes). ucc-build then orders its actions by the times of earlier
runs and adds this run's times to the file. Report such a run as "with history" and say how many
runs the file had seen; the headline row is without it. To go back to a first build, delete the
file.

### 4. Stock UBT with our drop-in

The clang-cl row's command with `-Compiler=ClangCustom -CompilerVersion=20.1.8 -NoUBA`, and
`LLVM_CUSTOM_PATH=<repo>\ucc-toolchain` in the environment, so UBT's clang-cl is our shim.
(`-NoUBA` because the shim starts processes of its own, which UBA's per-process file tracking
does not follow.) Afterwards `install-toolchain.ps1 -Check` counts, from
`ucc-toolchain\frontend.log`, how many compiles our frontend made and how many went to clang-cl.

## The numbers

Each run writes `bench-results\headline\<date>-<time>-<row>\`:

- `rep-<n>\` per repetition: `clean.log`, a log per timed command (`build.log`, or `export.log`,
  `plan.log` and `build.log`), and for ours the `full-build` work folder.
- `results.json`: each repetition's wall time and each command's, the median, the exact commands,
  and the machine (CPU, cores, memory, OS).

The console ends with the row's median, for example `ours: median 1285.0 s of 3 runs (...)`.

Run each row 3 times and report the **median** (the middle of the three). Prefer the rows
interleaved, so slow drift in the machine affects them alike:

```
tools\bench\headline.bat run all --repeat 3
```

runs msvc, clang-cl, ours, drop-in, then all four again, and again (several row names work the same
way), and prints each row's median. A failed repetition stops its row, which then has no median;
the other rows go on.

## Correctness

A fast build only counts if the editor it made works. The editor in `<engine>` is the last row's,
so check the ours and drop-in rows each straight after a run of that row alone (any repetition
builds the same editor), and the msvc row once for the test counts to compare with:

```
tools\bench\headline.bat run ours
tools\bench\headline.bat check
```

`check` runs `full_build.py check` on the editor in `<engine>`:

1. **Start and quit**: `UnrealEditor-Cmd.exe <BlankCpp.uproject> -nullrhi -unattended -nosplash
   -nosound -stdout -NoXGE -nop4 -ddc=NoShared -ExecCmds=QUIT_EDITOR` must exit with code 0.
2. **Core tests**: the same with `-ExecCmds="Automation RunTests System.Core;QUIT_EDITOR"
   -TestExit="Automation Test Queue Empty"`: exit code 0 and no `Result={Fail...}` line.
3. **Smoke tests**: `-ExecCmds="Automation RunFilter Smoke;QUIT_EDITOR"`, the same way.

Each run's log is in `bench-results\headline\check\` and `check.json` sums them up. `--tests` and
`--filters` change the lists. Compare the test counts with the msvc row's editor: the same tests
should pass.
