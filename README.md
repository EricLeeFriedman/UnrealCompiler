# JCC

JCC, the Jooballin C Compiler, is a C and C++ compiler for Windows. It is made first for Unreal Engine 5.8 Development
Editor builds, and it also builds CMake projects ([docs/ninja.md](docs/ninja.md)). Our own frontend
(preprocessor, parser, semantic analysis and LLVM IR generation) compiles each C++ file, and our
own backend optimizes it and writes the object. The internals are data-oriented, with arenas and no
heap allocation. LLVM 20, which ships in the same package, still makes the code of Shipping and
Test builds, and its clang-cl compiles any file ours can't yet, so a build always completes. One
line in `jcc.cfg` gives every build back to LLVM ([docs/self-host.md](docs/self-host.md#the-switch)).

It plugs into Unreal Build Tool (UBT) as a compiler of its own, `Compiler=Jcc`, with a small
patch to nine UBT files. It also has a build scheduler, `jcc-build`, a standalone program that
runs a UBT build's whole action list with whatever compiler the build uses
([docs/build-scheduler.md](docs/build-scheduler.md)). Any other build system can hand it a build too
([docs/build-systems.md](docs/build-systems.md)).

JCC was called UnrealCompiler until December 2026. The old names still work for a while
([docs/packaging.md](docs/packaging.md#the-old-names)).

## How a build runs

This is an Unreal Engine build. A CMake build differs only in what starts it: `jcc-ninja` runs CMake's build files
in place of UBT and `jcc-build`.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/build-flow-dark.svg">
  <img src="docs/images/build-flow.svg" width="800" alt="Unreal Build Tool with Compiler=Jcc contains JccBuildExecutor, which hands every action to jcc-build.exe, the build scheduler. jcc-build runs each compile as jcc.exe in driver mode, which picks a route. C++ and C files go to jcc.exe in frontend mode (parse, analyze, emit IR) and then to our backend: an optimizer with a short, fixed list of passes, code generation that writes x64 machine code in one pass, and an object writer for COFF, unwind tables and CodeView. Two fallback routes remain: the LLVM backend at -O2 takes Shipping builds and any module our backend can't take, and the bundled clang-cl compiles files the frontend can't finish. All routes produce .obj files, which lld-link links into DLLs and EXEs.">
</picture>

- **Unreal Build Tool (UBT)** decides what has to run. `Compiler=Jcc` (a small patch to nine UBT
  files) makes it write each compile as a call to our `jcc.exe`, laid out like a clang-cl
  toolchain.
- **Executors** are UBT's own concept: the class that runs a build's actions.
  `JccBuildExecutor` is the one we add. It does nothing but hand every action to
  **`jcc-build.exe`**, our build scheduler, which sees the whole build at once and runs the
  actions with the most work waiting on them first.
- **`jcc.exe`** is the compiler UBT runs. For a C++ or C file, precompiled headers included, it starts
  itself again with `--jcc-frontend`, which runs our frontend and hands the IR to **our backend**.
  The backend optimizes with a short, fixed list of passes, generates x64 machine code in one pass,
  and writes the COFF object with its unwind tables and CodeView debug info.
- **Fallbacks** keep every build completing. LLVM's `-O2` backend, from the bundled clang-cl
  package, still compiles Shipping builds and any module our backend can't take. Any file our
  frontend can't finish goes to the bundled clang-cl for a full compile, and so does a source file it
  finds an error or a warning in, so the messages you see are clang's. Objects from all three
  routes link together.
- **Linking** is UBT's own link actions, run with LLVM's `lld-link.exe` from the same package.

## Status

The frontend is complete enough to build Unreal Engine end to end. What remains is coverage of
rarer constructs (the files that still fall back to clang-cl), the speed of the code our optimizer
makes, and confirmed benchmark numbers.

- The full UE 5.8 editor builds with `Compiler=Jcc`, every C++ file our frontend accepts compiled
  by it, the rest by the bundled clang-cl.
- The full UE 5.8 editor automation test suite, run on an editor we compiled, gives the same
  results as one built by stock clang-cl: no test fails on ours that passes on clang-cl's.
- A real-world UE project builds and runs on `Compiler=Jcc`.
- Our objects carry CodeView debug info by default, so the editor can be debugged.
- Our compiler builds itself: CI compiles it with its own `jcc.exe` in three stages, every file
  through our frontend, and checks that the last two stages make the same module of every file
  ([docs/self-host.md](docs/self-host.md)).
- C files go through our frontend too, checked against the GCC torture tests, llvm-test-suite's
  C programs and clang's own tests. C++ is also checked against llvm-test-suite's C++ programs
  and the MSVC STL's own tests, built and run on Windows ([docs/conformance.md](docs/conformance.md)).
- Benchmarks are being re-measured. The clean editor build comparison against clang-cl and
  MSVC will be published here once the new runs finish.
  [docs/benchmark-headline.md](docs/benchmark-headline.md) has the method.

## Use it in a project

To build an Unreal project with our compiler, download the package from the
[latest release](https://github.com/EricLeeFriedman/UnrealCompiler/releases/latest) and follow
[docs/use-compiler-jcc.md](docs/use-compiler-jcc.md). To have an agent do it, point the agent at
[docs/agent-install-jcc.md](docs/agent-install-jcc.md), which has the same steps with a check
after each and a rollback.

`Compiler=Jcc` keeps its objects in intermediate folders of its own (`UnrealEditorJcc` beside
`UnrealEditor`), so the first build with it compiles everything once, and switching back and
forth with your usual compiler afterwards only relinks.

For a CMake project, see [docs/ninja.md](docs/ninja.md), and for a Visual Studio one [docs/msbuild.md](docs/msbuild.md). To connect any other build system, see
[docs/build-systems.md](docs/build-systems.md): it defines what the compiler and the build scheduler take, with a
complete example.

## Layout

| Path | What lives there |
|---|---|
| `src/` | The compiler, build scheduler and driver |
| `src/base/` | Arenas, arrays, hash tables and the other building blocks ([docs/memory.md](docs/memory.md)) |
| `src/server/` | The driver UBT runs (`jcc.exe` under `Compiler=Jcc`, `clang-cl.exe` in the drop-in toolchain) ([docs/driver.md](docs/driver.md)) |
| `src/exec/` | The build scheduler (`jcc-build`): runs a whole build that any build system planned ([docs/build-systems.md](docs/build-systems.md)), such as UBT's ([docs/build-scheduler.md](docs/build-scheduler.md)), or a CMake project's `build.ninja` (`jcc-ninja`, [docs/ninja.md](docs/ninja.md)) |
| `src/lex/` | The lexer |
| `tools/lex/` | Compares our lexer with clang's on engine source |
| `src/pp/` | The preprocessor |
| `tools/pp/` | Compares our preprocessor with `clang -E` on the benchmark's compiles |
| `src/parse/` | The parser: declarations, scopes, and the syntax tree of statements and expressions |
| `tools/parse/` | Compares our parser's declarations and function bodies with clang's on the benchmark's compiles |
| `src/sema/` | Semantic analysis: types, templates, constants, record layout, overload resolution |
| `src/ir/` | LLVM IR from what semantic analysis typed |
| `src/backend/` | Our backend: optimizer ([docs/backend/optimizer.md](docs/backend/optimizer.md)), x64 code generator, object writer and debug information ([docs/backend/codegen.md](docs/backend/codegen.md)) |
| `tools/backend/` | Compares our backend with LLVM's: cost, speed of the code, random programs, and a bisector that finds a miscompiled function ([docs/backend-bisect.md](docs/backend-bisect.md)) |
| `tools/sema/`, `tools/ir/` | UE compile suite tools: compare our types, IR and objects with clang's ([docs/developing-on-linux.md](docs/developing-on-linux.md), [docs/full-build.md](docs/full-build.md)) |
| `tests/` | Correctness checks against clang-cl |
| `tools/bench/` | Benchmark runners: the headline build (`headline.py`), the incremental build matrix (`bench.py`), and the whole build with our frontend (`full_build.py`) |
| `tools/ubt/` | The drop-in toolchain for stock UBT (`-Compiler=ClangCustom`), and checks that outputs match clang-cl |
| `tools/engine/` | The engine pin (`engine.lock.json`), `fetch-engine.ps1`, and the UBT patch for `Compiler=Jcc` (`install_jcc.py`, [docs/ubt-compiler-jcc.md](docs/ubt-compiler-jcc.md)) |
| `tools/profile/` | Profiles a whole build: time by phase, module and file, and one flame graph over every process ([docs/profiling.md](docs/profiling.md)) |
| `tools/package/` | Makes the release package, `JCC-Win64.zip` ([docs/packaging.md](docs/packaging.md)) |
| `projects/BlankCpp/` | Minimal C++ project used as the small benchmark |
| `docs/` | Install, design, setup and benchmark guides; distributed builds with Horde in [docs/distributed-builds.md](docs/distributed-builds.md) |
| `engine/` | Engine checkout, fetched locally (gitignored, never committed) |
| `jcc-toolchain/` | The drop-in toolchain folder, with our driver as `clang-cl.exe`, built locally (gitignored) |
| `bench-results/` | Benchmark output (gitignored) |

## Quick start

1. Prepare the machine and the engine: [docs/setup.md](docs/setup.md).
2. Check that everything is in place, then preview the commands:
   ```bat
   tools\bench\bench.bat check
   tools\bench\bench.bat run --dry-run
   ```
3. Run a small slice first, then the full matrix: [docs/benchmark.md](docs/benchmark.md).
4. The headline clean-build comparison (MSVC, clang-cl, ours), one command per row:
   [docs/benchmark-headline.md](docs/benchmark-headline.md).

## Engine source

Engine source is never committed here. Epic's EULA allows sharing it only with other licensees
through Epic's GitHub fork network, and it is over 100 GB with dependencies. Instead,
`tools/engine/engine.lock.json` pins one commit of a private fork of `EpicGames/UnrealEngine`,
and `tools/engine/fetch-engine.ps1` checks it out and runs `Setup.bat`.

## License

[MIT](LICENSE.md): you may use, change and share JCC for any purpose, commercial use
included, as long as the copyright and license notice stay with it. LLVM, which the package
redistributes, keeps its own license ([docs/packaging.md](docs/packaging.md#licensing)).
