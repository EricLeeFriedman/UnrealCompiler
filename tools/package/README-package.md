# UnrealCompiler

A C++ compiler frontend for Unreal Engine builds, packaged to drop into a project or an engine.
Built for Unreal Engine 5.8 on Windows x64. Full documentation: `docs/packaging.md` in the
UnrealCompiler repository.

## Install

1. Put this `UnrealCompiler` folder in one of these places (first match wins):

   - `<project>\ThirdParty\UnrealCompiler`
   - `<project>\Source\ThirdParty\UnrealCompiler`
   - `<engine root>\ThirdParty\UnrealCompiler` (the folder that holds `Engine\`)
   - `<engine root>\Engine\Source\ThirdParty\UnrealCompiler`
   - or anywhere, with the environment variable `UCC_ROOT` naming it

2. Once per engine, add the executor to Unreal Build Tool:

   ```
   powershell -ExecutionPolicy Bypass -File UnrealCompiler\Engine\install-ucc-executor.ps1
   ```

   It finds the engine above this folder (or pass `-Engine <the folder that holds Engine\>`),
   copies `UccBuildExecutor.cs` to `Engine\Restricted\UnrealCompiler\`, adds one line to two
   methods of UBT's `ExecutorFactory.cs`, and rebuilds UBT. An engine with the executor and no
   package builds exactly as before.

3. Compile with Clang, so that there are clang-cl compiles for our frontend to take: install
   LLVM 20.1.8 (tested) and, in the project's `Config\DefaultEngine.ini`:

   ```ini
   [/Script/WindowsTargetPlatform.WindowsTargetSettings]
   Compiler=Clang
   ```

   (or `-Compiler=Clang` on UBT's command line). With MSVC the executor still runs the build,
   and every compile runs as UBT wrote it.

## What it does

Every UBT build (Build.bat, the IDE, UAT) prints which
package it found, or why it is not using one:

```
UnrealCompiler: using D:\Dev\HOSSMain\ThirdParty\UnrealCompiler (version 2026-12-14-abc1234), our frontend compiles C++ files and clang-cl the rest
ucc-build: our frontend: 812 of 815 compiles go to it, with C:\Program Files\LLVM\bin\clang-cl.exe for what it cannot compile
```

Our frontend compiles each C++ file to its object, and LLVM's `clang` from the same install makes
the machine code. Anything it cannot compile (precompiled header creation, C files, a file it
does not handle yet) goes to clang-cl unchanged, so the build always completes.
`<project>\Intermediate\UccBuild\frontend.log` says who compiled each file and why.

## Switching off

- One build: set `UCC_BUILD_DISABLE=1` (UBT's own executor) or `UCC_FRONTEND=0` (this executor,
  every compile as UBT wrote it).
- For good: remove this folder. To take the executor out of the engine too:
  `install-ucc-executor.ps1 -Uninstall`.

## Contents

| File | What it is |
|---|---|
| `ucc-package.txt` | format and version; the executor refuses a format it does not know |
| `Win64\ucc-build.exe` | the executor UBT hands each build to |
| `Win64\ucc-shim.exe`, `Win64\ucc.cfg` | our frontend, and its settings |
| `Win64\ucc-server.exe` | the compile server (optional: `UCC_BUILD_ARGS=--server <path>`) |
| `Engine\` | the executor's source and its installer |

No LLVM or Microsoft files are included: clang-cl, clang and lld-link come from the LLVM install
UBT already uses, and the Windows SDK and MSVC headers from yours.
