# JCC

JCC, the Jooballin C Compiler, is a C and C++ compiler for 64-bit Windows, built to make large projects compile fast.
It takes the command line of clang-cl (and so of MSVC's `cl.exe`), and its objects link with objects from
either. So far it builds CMake projects, Visual Studio projects and Unreal Engine, and any other build system can be
connected to it.

- **Our own compiler, front to back.** The preprocessor, parser, semantic analysis, optimizer, x64 code generator and object
  writer are ours. Inside, it is data-oriented: flat arrays, arenas and no heap allocation.
- **Our own build scheduler.** It sees the whole build before the first command starts, so it runs the work that the
  most other work waits on first.
- **A build always completes.** The package includes LLVM 20. Its clang-cl compiles any file ours can't yet, and
  gives the error messages; warnings are ours. The objects link together.

## What it builds today

| Build system | How it connects | Largest builds so far | Guide |
|---|---|---|---|
| CMake | `jcc.exe` as the compiler and `jcc-ninja.exe` in place of Ninja. CMake and the project don't change | LLVM and Clang 20.1.8, with no failures in their own test suites | [docs/ninja.md](docs/ninja.md) |
| Unreal Engine 5.8 | `Compiler=Jcc` in Unreal Build Tool, after a small patch to the engine | The full editor, which gives the same results in the engine's automation tests as one built by clang-cl | [docs/use-compiler-jcc.md](docs/use-compiler-jcc.md) |
| Visual Studio (MSBuild) | One file for MSBuild to import, `jcc.targets`. The project and Visual Studio don't change, and MSBuild keeps its own scheduler | PCSX2, 786 files, none left to clang-cl | [docs/msbuild.md](docs/msbuild.md) |
| Anything else | A `build.ninja`, a JSON build plan, or only the compiler's path | | [docs/build-systems.md](docs/build-systems.md) |

JCC also builds itself: CI compiles it with its own `jcc.exe` on every change to the code
([docs/self-host.md](docs/self-host.md)).

## Speed

A clean Release build of LLVM and Clang 20.1.8 on a Windows laptop with 14 cores and 20 threads
([PR 2001](https://github.com/EricLeeFriedman/UnrealCompiler/pull/2001)):

| Setup | Time |
|---|---|
| JCC with `jcc-ninja` | 261 s |
| clang-cl with Ninja | 1,388 s |
| MSVC with Ninja | 2,770 s |

A clean Release build of PCSX2's Visual Studio solution on the same kind of machine takes 65 s with JCC and 147 s with clang-cl
([PR 2010](https://github.com/EricLeeFriedman/UnrealCompiler/pull/2010)). RPCS3's, 1,448 files with Qt and LLVM's
headers, takes 299 s with JCC and 625 s with MSVC, both without link-time code generation
([PR 2028](https://github.com/EricLeeFriedman/UnrealCompiler/pull/2028)).

The Unreal Engine numbers are being measured again. [docs/benchmark-headline.md](docs/benchmark-headline.md) has the
method and the earlier results.

## Getting started

Download `JCC-Win64.zip` from the [latest release](https://github.com/EricLeeFriedman/UnrealCompiler/releases/latest) and unzip
it. It brings its own compiler and linker. MSVC's libraries and the Windows SDK come from your machine, as for
every Windows build.

### A CMake project

From a Visual Studio developer prompt, in a new build folder, where `<package>` is the unzipped `JCC` folder:

```
cmake -G Ninja -S <project> -B <build>
    -DCMAKE_MAKE_PROGRAM=<package>/Win64/jcc-ninja.exe
    -DCMAKE_C_COMPILER=<package>/Win64/toolchain/bin/jcc.exe
    -DCMAKE_CXX_COMPILER=<package>/Win64/toolchain/bin/jcc.exe
    -DCMAKE_LINKER=<package>/Win64/toolchain/bin/lld-link.exe
cmake --build <build>
```

The first command is one line. [docs/ninja.md](docs/ninja.md) has the options and the limits.

### A Visual Studio project

From a Visual Studio developer prompt, on one line, with `<package>` as a full path:

```
msbuild <solution> /m /p:Configuration=Release /p:Platform=x64
    "/p:ForceImportAfterCppTargets=<package>\MSBuild\jcc.targets"
```

[docs/msbuild.md](docs/msbuild.md) has the settings, and how to do the same for builds started inside Visual Studio.

### An Unreal Engine project

You need Unreal Engine 5.8 built from source. Put the `JCC` folder in the project's `ThirdParty` folder, then run this once
per engine:

```powershell
powershell -ExecutionPolicy Bypass -File <package>\Engine\install-jcc.ps1 -Project <path to .uproject>
```

It patches and rebuilds Unreal Build Tool, and sets `Compiler=Jcc` in the project. After that, build as usual.
[docs/use-compiler-jcc.md](docs/use-compiler-jcc.md) has each step and how to go back. To have an agent do it, point the agent at
[docs/agent-install-jcc.md](docs/agent-install-jcc.md).

### Any other build system

[docs/build-systems.md](docs/build-systems.md) defines what the compiler and the scheduler take, with a complete example and
steps to convert a build system.

## How a build runs

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/build-flow-dark.svg">
  <img src="docs/images/build-flow.svg" width="800" alt="CMake's build.ninja goes to jcc-ninja.exe. Unreal Build Tool, and any other build system that writes a build plan, goes to jcc-build.exe. Both programs are the same build scheduler. Visual Studio's MSBuild runs the compiler itself. Each compile runs as jcc.exe in driver mode, which picks a route. C++ and C files go to jcc.exe in frontend mode (parse, analyze, emit IR) and then to our backend: an optimizer with a short, fixed list of passes, code generation that writes x64 machine code in one pass, and an object writer for COFF, unwind tables and CodeView. Two fallback routes remain: the LLVM backend takes Unreal's Shipping and Test builds and any module our backend can't take, and the bundled clang-cl compiles files the frontend can't finish. All routes produce .obj files, which lld-link links into DLLs and EXEs.">
</picture>

1. **The build system** decides what the build consists of. MSBuild then runs the compiler itself. For the others, our scheduler takes it as a `build.ninja` (`jcc-ninja.exe`) or as a
   list of actions (`jcc-build.exe`). Unreal Build Tool hands over its actions through `JccBuildExecutor`, a small class that the
   engine patch adds.
2. **The scheduler** runs the commands, as many at once as the CPU and memory have room for. It works with any compiler,
   and the compiler works without it.
3. **The frontend** in `jcc.exe` preprocesses, parses and analyzes a C or C++ file, precompiled headers included, and generates
   LLVM IR.
4. **The backend**, in the same program, optimizes with a short, fixed list of passes, generates x64 machine code in one pass, and
   writes the COFF object with its unwind tables and CodeView debug information.
5. **The linker** is LLVM's `lld-link.exe`, from the same package. Visual Studio projects keep MSVC's `link.exe` unless told otherwise.

LLVM steps in for two things. Its backend makes the code of Unreal's Shipping and Test builds, and of any module ours can't
take. Its clang-cl compiles any file our frontend can't finish or finds an error in, and an error that both find is told in our words. One line in `jcc.cfg` gives
the machine code of every build back to LLVM ([docs/self-host.md](docs/self-host.md#the-switch)).

## What is tested

- **C and C++:** GCC's tests, llvm-test-suite, clang's own tests, libc++'s, and the MSVC STL's tests built and run on Windows.
  Every night, random C++ programs are also compiled and run beside clang.
  [docs/conformance.md](docs/conformance.md) has the results of each suite.
- **CMake builds:** random build files and random edits, run with Ninja and with `jcc-ninja`, comparing the commands that ran and the
  files they left.
- **Unreal Engine:** the engine's automation tests on an editor we compiled, and a real-world project that builds and runs.
- **Machine code:** random programs, compared with LLVM's ([docs/backend-testing.md](docs/backend-testing.md)).

## Current limits

- It runs on 64-bit Windows and makes code for 64-bit Windows. The compiler's own development also works
  [on Linux](docs/developing-on-linux.md).
- C++20 modules are not supported in CMake builds.
- Rarer C++ constructs still go to clang-cl, which is slower. `%LOCALAPPDATA%\JCC\frontend.log` says who compiled each
  file, and why.
- The code our optimizer makes can be slower than LLVM's ([docs/backend/speed-benchmarks.md](docs/backend/speed-benchmarks.md)).

## Working on JCC

`build.py`, in this folder, is the whole build. Run it from here. It needs Python and a C++ compiler: MSVC, clang-cl, clang or gcc.

```
python build.py all
```

That builds everything and runs the tests. Read [docs/coding-standards.md](docs/coding-standards.md) before writing code.

| Path | What lives there |
|---|---|
| `src/base/` | Arenas, arrays, hash tables and the other building blocks ([docs/memory.md](docs/memory.md)) |
| `src/lex/`, `src/pp/`, `src/parse/`, `src/sema/`, `src/ir/` | The frontend, in the order a file goes through it ([docs/frontend.md](docs/frontend.md)) |
| `src/backend/` | The optimizer ([docs/backend/optimizer.md](docs/backend/optimizer.md)), code generator and object writer ([docs/backend/codegen.md](docs/backend/codegen.md)) |
| `src/server/` | The driver: `jcc.exe`'s command line and its routes ([docs/driver.md](docs/driver.md)) |
| `src/exec/` | The build scheduler, as `jcc-build` ([docs/build-scheduler.md](docs/build-scheduler.md)) and `jcc-ninja` ([docs/ninja.md](docs/ninja.md)) |
| `tests/` | The tests, with the conformance suites in `tests/conformance/` |
| `tools/lex/`, `tools/pp/`, `tools/parse/`, `tools/sema/`, `tools/ir/`, `tools/backend/` | Compare each stage with clang and LLVM |
| `tools/bench/`, `tools/profile/` | Benchmarks ([docs/benchmark.md](docs/benchmark.md)) and a profiler for whole builds ([docs/profiling.md](docs/profiling.md)) |
| `tools/package/` | Makes the release package ([docs/packaging.md](docs/packaging.md)) |
| `tools/engine/`, `tools/ubt/`, `projects/BlankCpp/` | Unreal Engine: the patch ([docs/ubt-compiler-jcc.md](docs/ubt-compiler-jcc.md)), the pinned engine version and a small test project |

More for Unreal Engine: [setting up a machine and the engine](docs/setup.md), [full editor builds](docs/full-build.md) and
[distributed builds with Horde](docs/distributed-builds.md). Engine source is never committed here, because Epic's license
allows sharing it only with other licensees. `tools/engine/fetch-engine.ps1` fetches the pinned version from your own fork.

## The old name

JCC was called UnrealCompiler until December 2026, and the repository still has that name. The old program and setting names
work for a while ([docs/packaging.md](docs/packaging.md#the-old-names)).

## License

[MIT](LICENSE.md): you may use, change and share JCC for any purpose, commercial use
included, as long as the copyright and license notice stay with it. LLVM, which the package
redistributes, keeps its own license ([docs/packaging.md](docs/packaging.md#licensing)).
