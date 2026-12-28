# Packaging: our compiler in an Unreal project

How a project or an engine uses our compiler without this repository: a folder named
`JCC` in a ThirdParty folder, a compiler setting, `Compiler=Jcc`, and a small change
to Unreal Build Tool that knows both. To switch a project over, see
[use-compiler-jcc.md](use-compiler-jcc.md), or [agent-install-jcc.md](agent-install-jcc.md) for an
agent. The package's own [README](../tools/package/README-package.md) is the short version;
[ubt-compiler-jcc.md](ubt-compiler-jcc.md) is the UBT change, line by line, for carrying it to a
new engine version.

## How it fits together

1. **The package** (`tools/package/make_package.py`) is self-contained: our programs, and in
   `Win64\toolchain` a complete compiler laid out as an LLVM install, with our frontend as
   `bin\jcc.exe`. It needs no LLVM, Visual Studio compiler or environment variable of the
   machine's own; MSVC's libraries and the Windows SDK still come from the machine, as for every
   Windows build.
2. **`Compiler=Jcc`** is a `WindowsCompiler` value of its own. UBT treats it as a Clang
   (`IsClang()`): it writes clang-cl's arguments, makes clang PCHs, and links with `lld-link`.
   Its toolchain folder is the package's `Win64\toolchain`, found in ThirdParty, and the compiler
   UBT runs is `bin\jcc.exe` in it, by its own name (live coding knows that name too).
3. **Our compiler** (`toolchain\bin\jcc.exe`, built from `src/server/shim_main.cpp`) compiles
   each C++ and C file to its object. Our own backend turns the module into machine code in every configuration. For
   a module ours does not compile, LLVM's clang-cl does (`toolchain\llvm\bin\clang-cl.exe`, run as
   clang with `--driver-mode=gcc`). Whatever ours cannot
   finish (a file it does not handle yet), and any file it finds an error in, goes to that LLVM clang-cl, so a build
   always completes. An error both find is told in our words. Precompiled headers are ours too ([build-scheduler.md](build-scheduler.md#precompiled-headers-on-the-frontend-route)). Every compile adds a line to `frontend.log`.
4. **The build scheduler** (optional): a small UBT executor, `JccBuildExecutor.cs`, hands the
   build's actions to `jcc-build`, which schedules them ([build-scheduler.md](build-scheduler.md)).
   It runs every action as UBT wrote it, so it works with any compiler, ours included.

## Using it

1. Put the `JCC` folder in a ThirdParty folder (below).
2. Once per engine: `JCC\Engine\install-jcc.ps1`. It finds the engine above the
   package, applies the UBT change and rebuilds UBT.
3. Choose the compiler, in the project's `Config\DefaultEngine.ini` (`install-jcc.ps1 -Project
   <.uproject>` sets it, keeping the replaced line as a comment):

   ```ini
   [/Script/WindowsTargetPlatform.WindowsTargetSettings]
   Compiler=Jcc
   ```

   For one build only, pass `-Compiler=Jcc`.

UBT's log then has:

```
Compiler=Jcc: using D:\Dev\MyGame\ThirdParty\JCC (version 2026-12-14-abc1234)
```

and, with the package missing or incomplete, a warning that says why, followed by UBT's own
error that no Jcc toolchain was found.

## Layout

```
JCC/
  jcc-package.txt                 format = 5, version, commit, built, llvm
  README.md
  LICENSE.md                      JCC's license (MIT)
  Win64/jcc-build.exe             the build scheduler
  Win64/jcc-ninja.exe             runs CMake's Ninja builds with that scheduler (ninja.md)
  MSBuild/jcc.targets             builds Visual Studio's projects with our compiler (msbuild.md)
  Win64/toolchain/
    bin/jcc.exe                   our frontend (jcc-shim; its version resource says 20.1.8, as UBT checks)
    bin/jcc.cfg                   its settings
    bin/lld-link.exe              LLVM's linker
    llvm/bin/clang-cl.exe         LLVM 20's compiler
    lib/clang/20/include          clang's own headers (UBT passes -resource-dir=<toolchain>\lib\clang\20)
    lib/clang/20/lib/windows      clang's runtime libraries (UBT adds them to the library path)
    LICENSE-LLVM.TXT
  Engine/install-jcc.ps1, install_jcc.py, JccPackage.cs, JccBuildExecutor.cs
```

`jcc.cfg` names LLVM by paths relative to itself and keeps the frontend's cache and log under
`%LOCALAPPDATA%\JCC`, so the package can sit read-only in source control and be moved
as a whole:

```
real_compiler = ..\llvm\bin\clang-cl.exe
clang = ..\llvm\bin\clang-cl.exe
resource_dir = ..\lib\clang\20
frontend = 1
pch_debug_info = 1
frontend_debug_info = 1
backend = auto
cache_dir = %LOCALAPPDATA%\JCC\cache
frontend_log = %LOCALAPPDATA%\JCC\frontend.log
```

`frontend_debug_info = 1` gives our objects CodeView debug information, as UBT's `/Z7` asks, so
the editor can be debugged; each object declares the classes of its PCH, whose object describes
them (`pch_debug_info`). Take the line out for builds without it.

`backend = auto` has our own backend, which is part of `jcc.exe`, make and optimize the objects of every
configuration, Shipping and Test too ([self-host.md](self-host.md#the-switch)). `backend = llvm` goes back to LLVM
for everything; the next build then recompiles.

The programs are built with the static C runtime, so they need no Visual C++ redistributable.

`format` is the contract between the package and the engine change: UBT refuses a package whose
format it does not know, and says to reinstall the engine change from that package. Raise it (in
`make_package.py` and `JccPackage.Format`, together) whenever the files UBT requires or how it
uses them change. `test_make_package.py` checks that the two agree and that a package has every
file in `JccPackage.RequiredFiles`.

## Where UBT looks

`JccPackage.Find`, first match wins, and the first folder that exists decides: one that is there
but incomplete is reported, not skipped for the next.

1. `JCC_ROOT`, if set (and nothing else then).
2. `<project>\ThirdParty\JCC`
3. `<project>\Source\ThirdParty\JCC`
4. `<root>\ThirdParty\JCC`, where `<root>` holds `Engine\`. In a tree like
   `D:\Dev\MyGame` (engine and project side by side) this is `D:\Dev\MyGame\ThirdParty`.
5. `<root>\Engine\Source\ThirdParty\JCC`

For `Compiler=Jcc` the project is the one on UBT's command line (`-Project=`, or a `.uproject`
argument), since UBT looks for toolchains before it reads targets. The UBT executor uses the target's
project. Checks: the host is Windows, `jcc-package.txt` has a known format, and every file in
`JccPackage.RequiredFiles` exists. They read one small file and start no process.

## The engine change

UBT has no extension point for compilers or executors, so this edits it. `install_jcc.py` adds
eighteen lines, each ending `// JCC: jcc`, to nine files, one more to the editor's own list of compilers
(`WindowsTargetSettings.h`; without it the editor logs an error for the project's `Compiler=Jcc`, which fails a cook), and copies two C# files to
`Engine\Restricted\JCC\Source\Programs\UnrealBuildTool\`, which UBT's project
compiles with its own sources. [ubt-compiler-jcc.md](ubt-compiler-jcc.md) lists every edit and
how to carry it to a new engine version. `install-jcc.ps1 -Check` says whether everything is in
place; `-Uninstall` takes it all out. The script clears the read-only flag Perforce leaves; check
the files out first if the depot should know about the change.

Updating the compiler is replacing the package folder; the engine change stays as long as the
package's format does not change.

## Switching

| | Effect |
|---|---|
| `Compiler=Jcc` | our compiler |
| `backend = llvm` in `jcc.cfg`, or `JCC_BACKEND=llvm` for one build | our frontend with LLVM's code for every configuration; `auto` is the package's default |
| `JCC_FRONTEND=0` | the same toolchain, every compile by LLVM's clang-cl (for comparisons) |
| `JCC_CHECK=all`, `JCC_CHECK=off` | our frontend looks for errors and warnings in headers too (much slower), or in nothing; by default it looks at source files ([speed-decisions.md](speed-decisions.md#checking-only-source-files)) |
| `JCC_BUILD_DISABLE=1` | UBT's own executor for that build, not `jcc-build` |
| `JCC_BUILD_ARGS=...` | more `jcc-build` options, e.g. `--jobs 20` |
| `JCC_BUILD_LOCAL=1` | `jcc-build` on this machine only, even when UBA would distribute the build through Horde ([distributed-builds.md](distributed-builds.md)) |
| `install-jcc.ps1 -Uninstall` | the engine as it was |

Changing `Compiler` changes every compile's command line, so UBT rebuilds everything once.

## The old names

JCC was called UnrealCompiler until December 2026, with `ucc` where the names now say `jcc`. The old
names keep working for a while:

| Old name | What happens |
|---|---|
| `UnrealCompiler-Win64.zip` | Each release has it beside `JCC-Win64.zip`: the same programs under the old names (`ucc.exe`, `ucc-build.exe`, `ucc.cfg`), with the engine change they need (`Compiler=Ucc`). An engine that has that change updates from it as before (`make_package.py --old-names`, `tools/package/old-names/`). |
| Release tags `ucc-...` | Each release is also published under its old tag name, with `UnrealCompiler-Win64.zip`, for updaters that look for the newest `ucc-` tag. |
| [`agent-install-ucc.md`](../../docs/agent-install-ucc.md), [`use-compiler-ucc.md`](../../docs/use-compiler-ucc.md) | Kept as they were, in the `docs` folder at the top of the repository, where updaters look for them, for projects that still build with `Compiler=Ucc`. |
| `UCC_...` environment variables | Read where the `JCC_...` one is not set, except `UCC_ROOT`: it names an old package, which only the old engine change uses. |
| `ucc.cfg` beside the compiler | Read where there is no `jcc.cfg`. |

Moving from the old names, once per engine:

1. Put the `JCC` folder from `JCC-Win64.zip` in the ThirdParty folder that has `UnrealCompiler`.
2. Run `JCC\Engine\install-jcc.ps1 -Project <path to .uproject>`. It takes the old engine change out, adds the
   new one, and turns the project's `Compiler=Ucc` into `Compiler=Jcc`. Under source control, open the
   nine UBT files, `Engine/Source/Developer/Windows/WindowsTargetPlatformSettings/Classes/WindowsTargetSettings.h`
   and the project's `DefaultEngine.ini` first. A `Compiler` setting in a
   `BuildConfiguration.xml`, or `-Compiler=Ucc` in a build script, is yours to change.
   It also deletes the old change's two C# files in `Engine\Restricted\UnrealCompiler`. If they are in
   the depot, submit their deletion with the rest: UBT does not compile on a machine that still has them
   (`'WindowsCompiler' does not contain a definition for 'Ucc'`). Running the installer again removes them.
3. Build, then cook once: a cook fails where the editor does not know the project's compiler, and a build does not.
   Everything compiles once, in new intermediate folders (`<Target>Jcc`).
4. Delete `ThirdParty\UnrealCompiler`, the `<Target>Ucc` intermediate folders and
   `%LOCALAPPDATA%\UnrealCompiler`.

## Licensing

JCC itself is under the MIT license (the repository's `LICENSE.md`), whose notice must go
with every copy: `make_package.py` copies the file to the package's root.

The package redistributes LLVM's `clang-cl.exe`, `lld-link.exe`, clang's headers and runtime
libraries under LLVM's license (Apache 2.0 with LLVM exceptions), which allows that provided the
license goes with them: `make_package.py` copies it to `Win64\toolchain\LICENSE-LLVM.TXT` and
refuses to make a package without it (`--llvm-license` when the LLVM install has no
`LICENSE.TXT`). Nothing from Microsoft is included: MSVC's libraries and the Windows SDK are the
build machine's own, as UBT finds them for any Clang build.

## Making a package

CI makes the package (`JCC-Win64.zip`, with LLVM 20.1.8 from LLVM's own release) on every pull request and
every change to `main` that touches it, and keeps it as the run's artifact, `JCC-Win64`. Once a day it is
published as a release ([below](#releases)). To make one by hand:

```powershell
python build.py
python tools\package\make_package.py --build-dir build\release --llvm "C:\Program Files\LLVM" --dest D:\Dev\MyGame\ThirdParty\JCC
python tools\package\make_package.py --build-dir build\release --zip dist\JCC.zip
```

`--llvm` is an LLVM 20 install (default `%ProgramFiles%\LLVM`). `--dest` replaces an existing
package there, and refuses to touch a folder that is not one. The version is the commit's date
and short hash unless `--version` is given. The published package is also built with link-time optimization and from a
recorded profile, which makes the compiler itself faster; `tools/bench/pgo.py` does that in place of `build.py`
([full-build.md](full-build.md#the-compiler-the-timings-are-measured-with)).

## Releases

`.github/workflows/release.yml` publishes the package of `main` as a GitHub Release once a day, shortly before
midnight Pacific time in winter and shortly after it in summer, and only when something in the package changed since the last
release. A second run an hour later is a retry, for when GitHub drops the first or it fails.

The 10 newest versions are kept, each as its `jcc-` and `ucc-` release. Publishing one deletes the releases older than
those; their git tags stay, so an old version can still be built from its commit.

To publish one now, for an urgent fix: on GitHub, Actions > Release > Run workflow, on `main`, or

```powershell
gh workflow run release.yml --repo EricLeeFriedman/UnrealCompiler
```

It takes about 15 minutes, and does nothing when the package has not changed since the last release. The daily
run still publishes what is merged after it.

To try a change before it is released, download the `JCC-Win64` artifact from its pull request's CI run.

## Other compilers

`Compiler=Jcc` is the only way our compiler gets into a build. With any other `Compiler` setting
(MSVC, Clang, Intel) UBT runs that compiler as usual, and `jcc-build`, if installed, only
schedules its actions ([build-scheduler.md](build-scheduler.md#inside-ubt)).

## Limits

- Windows x64 hosts and Win64 targets only.
- Where LLVM makes the code (modules our backend does not compile), it runs as a
  process of its own for each file.
- Our frontend compiles one file at a time in a process; `jcc-build` does not yet hand it whole groups of
  files ([build-scheduler.md](build-scheduler.md#limits)).
- UBT's own executor (UBA) detours the processes it starts; our frontend runs in a second process,
  and LLVM, when it makes the code, in a third. Builds through `jcc-build`, or with `-NoUBA`, are the tested way so far. Distributed
  builds through Horde: [distributed-builds.md](distributed-builds.md).
