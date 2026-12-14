# Packaging: our compiler in an Unreal project

How a project or an engine uses our compiler without this repository: a folder named
`UnrealCompiler` in a ThirdParty folder, and an executor in Unreal Build Tool that finds it.
The package's own [README](../tools/package/README-package.md) is the short version for users.

## How it fits together

1. **The package** holds our programs: `ucc-build` (the executor, [ubt-executor.md](ubt-executor.md)),
   `ucc-shim` with our frontend ([the frontend route](ubt-executor.md#our-frontend-in-a-stock-ubt-build)),
   and `ucc-server`. It is made by `tools/package/make_package.py`.
2. **The executor** (`tools/engine/ubt/UccBuildExecutor.cs`) is compiled into UBT. Each build, it
   looks for the package, checks it, and says in UBT's log whether it is using it and why. With
   no package, or a broken one, it returns nothing and UBT picks its own executor as usual.
3. **ucc-build** runs the build's actions. With `--frontend <ucc-shim.exe>` (which the executor
   passes), every compile whose command is clang-cl runs `ucc-shim.exe` instead, with the same
   arguments, and with `UCC_REAL_COMPILER` naming that clang-cl.
4. **ucc-shim** compiles each C++ file to its object with our frontend, and the `clang` beside the
   real clang-cl turns our module into machine code. Whatever it cannot finish (PCH creation, C
   files, a file our frontend does not handle yet) goes to the real clang-cl unchanged, so a build
   always completes. Each compile adds a line to `frontend.log`.

So the package needs nothing from LLVM or Microsoft. The clang-cl, clang and lld-link a build
uses are the ones UBT already chose, and the Windows SDK and MSVC headers are the machine's own.
Nothing in the package is a redistributed third-party file.

## Layout

```
UnrealCompiler/
  ucc-package.txt                 format = 1, version, commit, built, tested_clang_cl
  README.md
  Win64/ucc-build.exe
  Win64/ucc-shim.exe
  Win64/ucc-server.exe
  Win64/ucc.cfg                   frontend = 1 (no real_compiler: ucc-build names it)
  Engine/UccBuildExecutor.cs
  Engine/install-ucc-executor.ps1
```

The programs are built with the static C runtime (`CMAKE_MSVC_RUNTIME_LIBRARY`), so they need no
Visual C++ redistributable.

`format` is the contract between the executor and the package: the executor refuses a package
whose format it does not know, with a message to install the executor from that package. Raise
it (in `make_package.py` and `UccBuildExecutor.PackageFormat`, together) whenever the executor's
command line to `ucc-build` or the files it requires change. `test_make_package.py` checks that
the two agree and that the package has every file the executor requires.

## Where the executor looks

First match wins, and the first folder that exists decides: a folder that is there but
incomplete is reported, not skipped for the next, so what a build uses is never a surprise.

1. `UCC_ROOT`, if set (and nothing else then).
2. `<project>\ThirdParty\UnrealCompiler`
3. `<project>\Source\ThirdParty\UnrealCompiler`
4. `<root>\ThirdParty\UnrealCompiler`, where `<root>` holds `Engine\`. In a tree like
   `D:\Dev\HOSSMain` (engine and project side by side) this is `D:\Dev\HOSSMain\ThirdParty`.
5. `<root>\Engine\Source\ThirdParty\UnrealCompiler`

The project is the one UBT builds (`-Project=`, or the target's project). Checks: the host is
Windows, `ucc-package.txt` exists with a known format, and `Win64\ucc-build.exe`,
`Win64\ucc-shim.exe` and `Win64\ucc.cfg` exist. The check reads one small file and starts no
process.

What UBT prints, once per run:

```
UnrealCompiler: using D:\Dev\HOSSMain\ThirdParty\UnrealCompiler (version 2026-12-14-abc1234), our frontend compiles C++ files and clang-cl the rest
UnrealCompiler: not used, no package found in D:\Dev\HOSSMain\HOSS\ThirdParty\UnrealCompiler, ...
UnrealCompiler: not used, D:\...\UnrealCompiler is not a complete package: Win64\ucc-shim.exe is missing
UnrealCompiler: not used, UCC_BUILD_DISABLE is 1
```

and `ucc-build` then says how many compiles went to our frontend:

```
ucc-build: our frontend: 812 of 815 compiles go to it, with C:\Program Files\LLVM\bin\clang-cl.exe for what it cannot compile
ucc-build: our frontend: not used, this build does not compile with clang-cl (use -Compiler=Clang)
```

The action file, the timing history, the frontend's cache of predefined macros and
`frontend.log` go to `<project>\Intermediate\UccBuild\` (the engine's `Intermediate` for a build
without a project), never into the package folder, which source control may keep read-only.

## The engine change

UBT picks its executor from a fixed list (UBA, XGE, SNDBS, FASTBuild) and plugins cannot add
one, so one engine change is unavoidable. `install-ucc-executor.ps1` makes it, once per engine:

- copies `UccBuildExecutor.cs` to `Engine\Restricted\UnrealCompiler\Source\Programs\UnrealBuildTool\`,
  which UBT's project compiles with its own sources (`UnrealBuildTool.csproj` includes
  `Restricted\*\Source\Programs\UnrealBuildTool\**\*.cs`);
- adds this line at the start of `ExecutorFactory.GetExecutor` and `PrecreateExecutor`:

  ```csharp
  { ActionExecutor? uccBuild = UccBuildExecutor.TryCreate(targetDescriptors, logger); if (uccBuild != null) { return uccBuild; } } // UnrealCompiler: ucc-build executor
  ```
- rebuilds UBT.

The executor's file and the two lines do not change between packages of the same format, so
updating the compiler is replacing the package folder. `-Uninstall` removes the file and the two
lines. The script clears the read-only flag Perforce leaves on `ExecutorFactory.cs`; check the
file out first if the depot should know about the change.

## Choosing Clang

Our frontend takes clang-cl compiles, so the project must build with Clang. In the project's
`Config\DefaultEngine.ini`:

```ini
[/Script/WindowsTargetPlatform.WindowsTargetSettings]
Compiler=Clang
```

or `<WindowsPlatform><Compiler>Clang</Compiler></WindowsPlatform>` in a `BuildConfiguration.xml`,
or `-Compiler=Clang` on the command line. UBT then needs an LLVM install; 20.1.8 is the version
our objects are checked against (`frontend_check.py`). A build with MSVC still runs through
`ucc-build` (which schedules it, [ubt-executor.md](ubt-executor.md#against-ubts-own-executor)),
with every compile as UBT wrote it.

A clang-cl that is already our shim (the `LLVM_CUSTOM_PATH` toolchain of
`tools/ubt/install-toolchain.ps1 -Frontend`, which has `ucc.cfg` beside it) is left as it is.

## Switching off

| | Effect |
|---|---|
| `UCC_BUILD_DISABLE=1` | UBT's own executor for that build |
| `UCC_FRONTEND=0` | this executor, every compile as UBT wrote it |
| `UCC_BUILD_ARGS=...` | more `ucc-build` options, e.g. `--server <package>\Win64\ucc-server.exe` or `--jobs 20` |
| remove the package folder | UBT's own executor, as if nothing were installed |
| `install-ucc-executor.ps1 -Uninstall` | the engine as it was |

Switching does not by itself rebuild anything: UBT compares command lines, and those are the same
either way, so objects made by our frontend stay until their sources change. Clean the target to
rebuild everything with the other compiler.

## Making a package

```powershell
cmake --preset default
cmake --build build\default --config Release
python tools\package\make_package.py --build-dir build\default --dest D:\Dev\HOSSMain\ThirdParty\UnrealCompiler
python tools\package\make_package.py --build-dir build\default --zip dist\UnrealCompiler.zip
```

`--dest` replaces an existing package there, and refuses to touch a folder that is not one.
The version is the commit's date and short hash unless `--version` is given.

## Limits

- Windows x64 hosts and Win64 targets only.
- Only clang-cl compiles go to our frontend; MSVC builds keep MSVC.
- Our frontend runs one file per process, through the shim; the executor does not yet hand it
  whole groups of files ([ubt-executor.md](ubt-executor.md#limits)).
- The executor's checks are about files. A package built for another engine version, or an LLVM
  other than 20.1.8, is not detected; the per-file fallback to clang-cl keeps such a build
  working, at clang-cl's speed.
