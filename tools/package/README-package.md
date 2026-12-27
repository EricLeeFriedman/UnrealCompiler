# UnrealCompiler

A C++ compiler for Unreal Engine builds, packaged to drop into a project or an engine. UBT knows
it as `Compiler=Ucc`. Built for Unreal Engine 5.8 on Windows x64. Full documentation:
`docs/packaging.md` in the UnrealCompiler repository.

## Install

1. Put this `UnrealCompiler` folder in one of these places (the first that exists wins):

   - `<project>\ThirdParty\UnrealCompiler`
   - `<project>\Source\ThirdParty\UnrealCompiler`
   - `<engine root>\ThirdParty\UnrealCompiler` (the folder that holds `Engine\`)
   - `<engine root>\Engine\Source\ThirdParty\UnrealCompiler`
   - or anywhere, with the environment variable `UCC_ROOT` naming it

2. Once per engine, add `Compiler=Ucc` and the build scheduler to Unreal Build Tool:

   ```
   powershell -ExecutionPolicy Bypass -File UnrealCompiler\Engine\install-ucc.ps1 -Project <path to .uproject>
   ```

   It finds the engine above this folder (or pass `-Engine <the folder that holds Engine\>`),
   copies `UccPackage.cs` and `UccBuildExecutor.cs` to `Engine\Restricted\UnrealCompiler\`,
   makes a few marked edits to UBT's sources, and rebuilds UBT. `-Check` says whether the edits
   are in. After an engine upgrade, run it again; if an edit no longer fits, the steps are in
   `docs/ubt-compiler-ucc.md`.

3. Choose the compiler. `-Project` in step 2 does it, in the project's `Config\DefaultEngine.ini`
   (check it in, and every machine, UGS and Horde build with Ucc):

   ```
   [/Script/WindowsTargetPlatform.WindowsTargetSettings]
   Compiler=Ucc
   ```

   For one build only, pass `-Compiler=Ucc`.

## What it does

With `Compiler=Ucc`, UBT prints which package it uses:

```
Compiler=Ucc: using D:\Dev\MyGame\ThirdParty\UnrealCompiler (version 2026-12-14-abc1234)
```

Our compiler compiles each C++ and C file to its object, machine code included. For Shipping and Test builds LLVM,
shipped in this package, makes the machine code (`backend = llvm` in `Win64\toolchain\bin\ucc.cfg` has it do so for
every build), and its linker links. Anything our frontend cannot compile yet goes to the package's own LLVM clang-cl, so the build always completes. Nothing comes
from an LLVM or Visual Studio compiler on the machine; MSVC's libraries and the Windows SDK do,
as for every Windows build. `%LOCALAPPDATA%\UnrealCompiler\frontend.log` says who compiled each
file and why.

Any other `Compiler` setting builds with that compiler as usual. `ucc-build` schedules the
build's actions whatever the compiler is, and never changes them.

## Other build systems

The compiler and the scheduler also work without Unreal Build Tool: `docs/build-systems.md` in the UnrealCompiler
repository says how to connect any build system.

## Switching off

- One build: `-Compiler=VisualStudio2022` (or your usual compiler) for the compiler;
  `UCC_BUILD_DISABLE=1` for UBT's own executor.
- For good: take `Compiler=Ucc` out of the config. To take the engine change out too:
  `install-ucc.ps1 -Uninstall`.

## Contents

| File | What it is |
|---|---|
| `LICENSE.md` | UnrealCompiler's license, MIT |
| `ucc-package.txt` | format and version; UBT refuses a format it does not know |
| `Win64\ucc-build.exe` | the build scheduler UBT hands each build to |
| `Win64\toolchain\` | `Compiler=Ucc`: our frontend as `bin\ucc.exe` with `bin\ucc.cfg`, LLVM's `lld-link.exe`, LLVM 20's clang-cl and clang's headers |
| `Engine\` | the engine change and its installer |

UnrealCompiler is licensed under the MIT license (`LICENSE.md`): you may use it for any purpose, commercial
use included. LLVM is redistributed under its license, Apache 2.0 with LLVM exceptions
(`Win64\toolchain\LICENSE-LLVM.TXT`). Nothing from Microsoft is included.
