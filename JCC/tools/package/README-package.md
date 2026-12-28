# JCC

A C and C++ compiler and a build scheduler for Windows x64. So far it builds CMake projects, Visual Studio
projects and Unreal Engine 5.8, and any other build system can be connected to it. Full documentation: the JCC repository,
https://github.com/EricLeeFriedman/UnrealCompiler.

## CMake projects

Nothing to install: name `Win64\toolchain\bin\jcc.exe` as CMake's C and C++ compiler and `Win64\jcc-ninja.exe` as its
make program. `JCC/docs/ninja.md` in the repository has the command.

## Visual Studio projects

Nothing to install: pass `"/p:ForceImportAfterCppTargets=<full path of this folder>\MSBuild\jcc.targets"` to `msbuild`.
`JCC/docs/msbuild.md` in the repository has the rest.

## Install in Unreal Engine

1. Put this `JCC` folder in one of these places (the first that exists wins):

   - `<project>\ThirdParty\JCC`
   - `<project>\Source\ThirdParty\JCC`
   - `<engine root>\ThirdParty\JCC` (the folder that holds `Engine\`)
   - `<engine root>\Engine\Source\ThirdParty\JCC`
   - or anywhere, with the environment variable `JCC_ROOT` naming it

2. Once per engine, add `Compiler=Jcc` and the build scheduler to Unreal Build Tool:

   ```
   powershell -ExecutionPolicy Bypass -File JCC\Engine\install-jcc.ps1 -Project <path to .uproject>
   ```

   It finds the engine above this folder (or pass `-Engine <the folder that holds Engine\>`),
   copies `JccPackage.cs` and `JccBuildExecutor.cs` to `Engine\Restricted\JCC\`,
   makes a few marked edits to UBT's sources, and rebuilds UBT. `-Check` says whether the edits
   are in. After an engine upgrade, run it again; if an edit no longer fits, the steps are in
   `JCC/docs/ubt-compiler-jcc.md`.

3. Choose the compiler. `-Project` in step 2 does it, in the project's `Config\DefaultEngine.ini`
   (check it in, and every machine, UGS and Horde build with Jcc):

   ```
   [/Script/WindowsTargetPlatform.WindowsTargetSettings]
   Compiler=Jcc
   ```

   For one build only, pass `-Compiler=Jcc`.

4. Build, start the editor, then cook once. The editor reads the compiler setting too, and a cook fails
   where it doesn't know the name; a build doesn't show that. `JCC/docs/agent-install-jcc.md` in the JCC
   repository lists every place that names the compiler.

## What it does

With `Compiler=Jcc`, UBT prints which package it uses:

```
Compiler=Jcc: using D:\Dev\MyGame\ThirdParty\JCC (version 2026-12-14-abc1234)
```

Our compiler compiles each C++ and C file to its object, machine code included. That goes for
every configuration, Shipping and Test too; `backend = llvm` in `Win64\toolchain\bin\jcc.cfg` has the LLVM shipped in this
package make the machine code instead. LLVM's linker links. Anything our frontend cannot compile yet goes to the package's own LLVM clang-cl, so the build always completes. Nothing comes
from an LLVM or Visual Studio compiler on the machine; MSVC's libraries and the Windows SDK do,
as for every Windows build. `%LOCALAPPDATA%\JCC\frontend.log` says who compiled each
file and why.

Any other `Compiler` setting builds with that compiler as usual. `jcc-build` schedules the
build's actions whatever the compiler is, and never changes them.

## Other build systems

`JCC/docs/build-systems.md` in the JCC repository says how to connect any other build system to the compiler and the scheduler.

## Switching off

- One build: `-Compiler=VisualStudio2022` (or your usual compiler) for the compiler;
  `JCC_BUILD_DISABLE=1` for UBT's own executor.
- For good: take `Compiler=Jcc` out of the config. To take the engine change out too:
  `install-jcc.ps1 -Uninstall`.

## Contents

| File | What it is |
|---|---|
| `LICENSE.md` | JCC's license, MIT |
| `jcc-package.txt` | format and version; UBT refuses a format it does not know |
| `Win64\jcc-build.exe` | the build scheduler UBT hands each build to |
| `Win64\jcc-ninja.exe` | the same scheduler for CMake's Ninja builds |
| `MSBuild\jcc.targets` | has MSBuild compile Visual Studio's projects with JCC |
| `Win64\toolchain\` | `Compiler=Jcc`: our frontend as `bin\jcc.exe` with `bin\jcc.cfg`, LLVM's `lld-link.exe`, LLVM 20's clang-cl and clang's headers |
| `Engine\` | the engine change and its installer |

JCC is licensed under the MIT license (`LICENSE.md`): you may use it for any purpose, commercial
use included. LLVM is redistributed under its license, Apache 2.0 with LLVM exceptions
(`Win64\toolchain\LICENSE-LLVM.TXT`). Nothing from Microsoft is included.
