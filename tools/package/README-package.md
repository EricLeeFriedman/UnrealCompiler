# JCC

A C++ compiler for Unreal Engine builds, packaged to drop into a project or an engine. UBT knows
it as `Compiler=Jcc`. Built for Unreal Engine 5.8 on Windows x64. Full documentation:
`docs/packaging.md` in the JCC repository.

## Install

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
   `docs/ubt-compiler-jcc.md`.

3. Choose the compiler. `-Project` in step 2 does it, in the project's `Config\DefaultEngine.ini`
   (check it in, and every machine, UGS and Horde build with Jcc):

   ```
   [/Script/WindowsTargetPlatform.WindowsTargetSettings]
   Compiler=Jcc
   ```

   For one build only, pass `-Compiler=Jcc`.

## What it does

With `Compiler=Jcc`, UBT prints which package it uses:

```
Compiler=Jcc: using D:\Dev\MyGame\ThirdParty\JCC (version 2026-12-14-abc1234)
```

Our compiler compiles each C++ and C file to its object, machine code included. For Shipping and Test builds LLVM,
shipped in this package, makes the machine code (`backend = llvm` in `Win64\toolchain\bin\jcc.cfg` has it do so for
every build), and its linker links. Anything our frontend cannot compile yet goes to the package's own LLVM clang-cl, so the build always completes. Nothing comes
from an LLVM or Visual Studio compiler on the machine; MSVC's libraries and the Windows SDK do,
as for every Windows build. `%LOCALAPPDATA%\JCC\frontend.log` says who compiled each
file and why.

Any other `Compiler` setting builds with that compiler as usual. `jcc-build` schedules the
build's actions whatever the compiler is, and never changes them.

## Other build systems

The compiler and the scheduler also work without Unreal Build Tool: `docs/build-systems.md` in the JCC
repository says how to connect any build system.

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
| `Win64\toolchain\` | `Compiler=Jcc`: our frontend as `bin\jcc.exe` with `bin\jcc.cfg`, LLVM's `lld-link.exe`, LLVM 20's clang-cl and clang's headers |
| `Engine\` | the engine change and its installer |

JCC is licensed under the MIT license (`LICENSE.md`): you may use it for any purpose, commercial
use included. LLVM is redistributed under its license, Apache 2.0 with LLVM exceptions
(`Win64\toolchain\LICENSE-LLVM.TXT`). Nothing from Microsoft is included.
