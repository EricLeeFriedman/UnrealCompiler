# Packaging: our compiler in an Unreal project

How a project or an engine uses our compiler without this repository: a folder named
`UnrealCompiler` in a ThirdParty folder, a compiler setting, `Compiler=Ucc`, and a small change
to Unreal Build Tool that knows both. To switch a project over, see
[use-compiler-ucc.md](use-compiler-ucc.md), or [agent-install-ucc.md](agent-install-ucc.md) for an
agent. The package's own [README](../tools/package/README-package.md) is the short version;
[ubt-compiler-ucc.md](ubt-compiler-ucc.md) is the UBT change, line by line, for carrying it to a
new engine version.

## How it fits together

1. **The package** (`tools/package/make_package.py`) is self-contained: our programs, and in
   `Win64\toolchain` a complete compiler laid out as an LLVM install, with our frontend as
   `bin\ucc.exe`. It needs no LLVM, Visual Studio compiler or environment variable of the
   machine's own; MSVC's libraries and the Windows SDK still come from the machine, as for every
   Windows build.
2. **`Compiler=Ucc`** is a `WindowsCompiler` value of its own. UBT treats it as a Clang
   (`IsClang()`): it writes clang-cl's arguments, makes clang PCHs, and links with `lld-link`.
   Its toolchain folder is the package's `Win64\toolchain`, found in ThirdParty, and the compiler
   UBT runs is `bin\ucc.exe` in it, by its own name (live coding knows that name too).
3. **Our compiler** (`toolchain\bin\ucc.exe`, built from `src/server/shim_main.cpp`) compiles
   each C++ and C file to its object. Our own backend turns the module into machine code in Development and Debug builds. For
   Shipping, and for a module ours does not compile, LLVM's clang-cl does (`toolchain\llvm\bin\clang-cl.exe`, run as
   clang with `--driver-mode=gcc`). Whatever ours cannot
   finish (a file it does not handle yet), and any file it finds an error or a warning in, goes to that LLVM clang-cl, so a build
   always completes. Precompiled headers are ours too ([build-scheduler.md](build-scheduler.md#precompiled-headers-on-the-frontend-route)). Every compile adds a line to `frontend.log`.
4. **The build scheduler** (optional): a small UBT executor, `UccBuildExecutor.cs`, hands the
   build's actions to `ucc-build`, which schedules them ([build-scheduler.md](build-scheduler.md)).
   It runs every action as UBT wrote it, so it works with any compiler, ours included.

## Using it

1. Put the `UnrealCompiler` folder in a ThirdParty folder (below).
2. Once per engine: `UnrealCompiler\Engine\install-ucc.ps1`. It finds the engine above the
   package, applies the UBT change and rebuilds UBT.
3. Choose the compiler, in the project's `Config\DefaultEngine.ini` (`install-ucc.ps1 -Project
   <.uproject>` sets it, keeping the replaced line as a comment):

   ```ini
   [/Script/WindowsTargetPlatform.WindowsTargetSettings]
   Compiler=Ucc
   ```

   For one build only, pass `-Compiler=Ucc`.

UBT's log then has:

```
Compiler=Ucc: using D:\Dev\MyGame\ThirdParty\UnrealCompiler (version 2026-12-14-abc1234)
```

and, with the package missing or incomplete, a warning that says why, followed by UBT's own
error that no Ucc toolchain was found.

## Layout

```
UnrealCompiler/
  ucc-package.txt                 format = 5, version, commit, built, llvm
  README.md
  LICENSE.md                      UnrealCompiler's license (MIT)
  Win64/ucc-build.exe             the build scheduler
  Win64/ucc-ninja.exe             runs CMake's Ninja builds with that scheduler (ninja.md)
  Win64/toolchain/
    bin/ucc.exe                   our frontend (ucc-shim; its version resource says 20.1.8, as UBT checks)
    bin/ucc.cfg                   its settings
    bin/lld-link.exe              LLVM's linker
    llvm/bin/clang-cl.exe         LLVM 20's compiler
    lib/clang/20/include          clang's own headers (UBT passes -resource-dir=<toolchain>\lib\clang\20)
    lib/clang/20/lib/windows      clang's runtime libraries (UBT adds them to the library path)
    LICENSE-LLVM.TXT
  Engine/install-ucc.ps1, install_ucc.py, UccPackage.cs, UccBuildExecutor.cs
```

`ucc.cfg` names LLVM by paths relative to itself and keeps the frontend's cache and log under
`%LOCALAPPDATA%\UnrealCompiler`, so the package can sit read-only in source control and be moved
as a whole:

```
real_compiler = ..\llvm\bin\clang-cl.exe
clang = ..\llvm\bin\clang-cl.exe
resource_dir = ..\lib\clang\20
frontend = 1
pch_debug_info = 1
frontend_debug_info = 1
backend = auto
cache_dir = %LOCALAPPDATA%\UnrealCompiler\cache
frontend_log = %LOCALAPPDATA%\UnrealCompiler\frontend.log
```

`frontend_debug_info = 1` gives our objects CodeView debug information, as UBT's `/Z7` asks, so
the editor can be debugged; each object declares the classes of its PCH, whose object describes
them (`pch_debug_info`). Take the line out for builds without it.

`backend = auto` has our own backend, which is part of `ucc.exe`, make and optimize the objects of Debug, DebugGame and
Development builds, and LLVM those of Shipping and Test ([self-host.md](self-host.md#the-switch)). `backend = llvm` goes back to LLVM
for everything; the next build then recompiles.

The programs are built with the static C runtime, so they need no Visual C++ redistributable.

`format` is the contract between the package and the engine change: UBT refuses a package whose
format it does not know, and says to reinstall the engine change from that package. Raise it (in
`make_package.py` and `UccPackage.Format`, together) whenever the files UBT requires or how it
uses them change. `test_make_package.py` checks that the two agree and that a package has every
file in `UccPackage.RequiredFiles`.

## Where UBT looks

`UccPackage.Find`, first match wins, and the first folder that exists decides: one that is there
but incomplete is reported, not skipped for the next.

1. `UCC_ROOT`, if set (and nothing else then).
2. `<project>\ThirdParty\UnrealCompiler`
3. `<project>\Source\ThirdParty\UnrealCompiler`
4. `<root>\ThirdParty\UnrealCompiler`, where `<root>` holds `Engine\`. In a tree like
   `D:\Dev\MyGame` (engine and project side by side) this is `D:\Dev\MyGame\ThirdParty`.
5. `<root>\Engine\Source\ThirdParty\UnrealCompiler`

For `Compiler=Ucc` the project is the one on UBT's command line (`-Project=`, or a `.uproject`
argument), since UBT looks for toolchains before it reads targets. The UBT executor uses the target's
project. Checks: the host is Windows, `ucc-package.txt` has a known format, and every file in
`UccPackage.RequiredFiles` exists. They read one small file and start no process.

## The engine change

UBT has no extension point for compilers or executors, so this edits it. `install_ucc.py` adds
eighteen lines, each ending `// UnrealCompiler: ucc`, to nine files, and copies two C# files to
`Engine\Restricted\UnrealCompiler\Source\Programs\UnrealBuildTool\`, which UBT's project
compiles with its own sources. [ubt-compiler-ucc.md](ubt-compiler-ucc.md) lists every edit and
how to carry it to a new engine version. `install-ucc.ps1 -Check` says whether everything is in
place; `-Uninstall` takes it all out. The script clears the read-only flag Perforce leaves; check
the files out first if the depot should know about the change.

Updating the compiler is replacing the package folder; the engine change stays as long as the
package's format does not change.

## Switching

| | Effect |
|---|---|
| `Compiler=Ucc` | our compiler |
| `backend = llvm` in `ucc.cfg`, or `UCC_BACKEND=llvm` for one build | our frontend with LLVM's code for every configuration; `auto` is the package's default |
| `UCC_FRONTEND=0` | the same toolchain, every compile by LLVM's clang-cl (for comparisons) |
| `UCC_CHECK=all`, `UCC_CHECK=off` | our frontend looks for errors and warnings in headers too (much slower), or in nothing; by default it looks at source files ([speed-decisions.md](speed-decisions.md#checking-only-source-files)) |
| `UCC_BUILD_DISABLE=1` | UBT's own executor for that build, not `ucc-build` |
| `UCC_BUILD_ARGS=...` | more `ucc-build` options, e.g. `--jobs 20` |
| `UCC_BUILD_LOCAL=1` | `ucc-build` on this machine only, even when UBA would distribute the build through Horde ([distributed-builds.md](distributed-builds.md)) |
| `install-ucc.ps1 -Uninstall` | the engine as it was |

Changing `Compiler` changes every compile's command line, so UBT rebuilds everything once.

## Licensing

UnrealCompiler itself is under the MIT license (the repository's `LICENSE.md`), whose notice must go
with every copy: `make_package.py` copies the file to the package's root.

The package redistributes LLVM's `clang-cl.exe`, `lld-link.exe`, clang's headers and runtime
libraries under LLVM's license (Apache 2.0 with LLVM exceptions), which allows that provided the
license goes with them: `make_package.py` copies it to `Win64\toolchain\LICENSE-LLVM.TXT` and
refuses to make a package without it (`--llvm-license` when the LLVM install has no
`LICENSE.TXT`). Nothing from Microsoft is included: MSVC's libraries and the Windows SDK are the
build machine's own, as UBT finds them for any Clang build.

## Making a package

CI makes the package on every change to `main` that touches it, and publishes it as a GitHub
Release (`UnrealCompiler-Win64.zip`, with LLVM 20.1.8 from LLVM's own release). Pull requests
keep it as a build artifact. To make one by hand:

```powershell
python build.py
python tools\package\make_package.py --build-dir build\release --llvm "C:\Program Files\LLVM" --dest D:\Dev\MyGame\ThirdParty\UnrealCompiler
python tools\package\make_package.py --build-dir build\release --zip dist\UnrealCompiler.zip
```

`--llvm` is an LLVM 20 install (default `%ProgramFiles%\LLVM`). `--dest` replaces an existing
package there, and refuses to touch a folder that is not one. The version is the commit's date
and short hash unless `--version` is given. The published package is also built with link-time optimization and from a
recorded profile, which makes the compiler itself faster; `tools/bench/pgo.py` does that in place of `build.py`
([full-build.md](full-build.md#the-compiler-the-timings-are-measured-with)).

## Other compilers

`Compiler=Ucc` is the only way our compiler gets into a build. With any other `Compiler` setting
(MSVC, Clang, Intel) UBT runs that compiler as usual, and `ucc-build`, if installed, only
schedules its actions ([build-scheduler.md](build-scheduler.md#inside-ubt)).

## Limits

- Windows x64 hosts and Win64 targets only.
- Where LLVM makes the code (Shipping and Test builds, and modules our backend does not compile), it runs as a
  process of its own for each file.
- Our frontend compiles one file at a time in a process; `ucc-build` does not yet hand it whole groups of
  files ([build-scheduler.md](build-scheduler.md#limits)).
- UBT's own executor (UBA) detours the processes it starts; our frontend runs in a second process,
  and LLVM, when it makes the code, in a third. Builds through `ucc-build`, or with `-NoUBA`, are the tested way so far. Distributed
  builds through Horde: [distributed-builds.md](distributed-builds.md).
