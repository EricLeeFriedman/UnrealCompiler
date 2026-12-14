# UnrealCompiler

A Windows C++ compiler for Unreal Engine 5.8 Development Editor builds. Our own frontend
(preprocessor, parser, semantic analysis and LLVM IR generation) compiles each C++ file, and
LLVM 20 optimizes it and writes the object. The internals are data-oriented, with arenas and no
heap allocation. Our own optimizer is meant to replace LLVM later. Any file our frontend can't
compile yet goes to LLVM's own clang-cl, which ships in the same package, so a build always
completes.

It plugs into Unreal Build Tool (UBT) as a compiler of its own, `Compiler=Ucc`, with a small
patch to five UBT files. It also has a build scheduler, `ucc-build`, a standalone program that
runs a UBT build's whole action list with whatever compiler the build uses
([docs/build-scheduler.md](docs/build-scheduler.md)).

## How a build runs

```mermaid
flowchart TD
    UBT["Unreal Build Tool<br/>Compiler=Ucc: plans the build's actions"]
    UBT -->|"installed and package found"| UBE["UccBuildExecutor<br/>(our UBT executor class)"]
    UBT -->|"otherwise, or UCC_BUILD_DISABLE=1"| UBA["UBT's own executor<br/>(UBA by default)"]
    UBE -->|"hands over every action"| UB["ucc-build.exe<br/>(build scheduler)"]
    UB --> Compile
    UBA --> Compile
    Compile["Compile actions:<br/>ucc.exe (our compiler driver)"]
    Compile -->|"C++ file to an object"| FE["ucc.exe --ucc-frontend<br/>our frontend: preprocess, parse,<br/>semantic analysis, LLVM IR"]
    FE -->|"IR module"| LLVM["bundled clang-cl -x ir -O2<br/>(LLVM backend)"]
    Compile -->|"C file, PCH creation,<br/>or anything our frontend rejects"| CL["bundled clang-cl"]
    FE -. "error or incomplete module" .-> CL
    LLVM --> OBJ[".obj files"]
    CL --> OBJ
    OBJ --> Link["Link actions: lld-link.exe"]
    UB --> Link
    UBA --> Link
    Link --> OUT["DLLs and EXEs"]
```

- **Unreal Build Tool (UBT)** decides what has to run. `Compiler=Ucc` (a small patch to five UBT
  files) makes it write each compile as a call to our `ucc.exe`, laid out like a clang-cl
  toolchain.
- **Executors** are UBT's own concept: the class that runs a build's actions.
  `UccBuildExecutor` is the one we add. It does nothing but hand every action to
  **`ucc-build.exe`**, our build scheduler, which sees the whole build at once and runs the
  actions with the most work waiting on them first. Without it, UBT's own executor runs the same
  actions, and the compiler is still ours. `ucc-build` can also send compiles to `ucc-server`,
  a compile server that stays up between builds.
- **`ucc.exe`** is the compiler UBT runs. For a C++ file it starts itself again with
  `--ucc-frontend`, which runs our frontend and hands the LLVM IR to the bundled clang-cl for
  LLVM's `-O2` code generation. C files, precompiled-header creation, and any file our frontend
  can't finish go to the bundled clang-cl unchanged, so a build always completes.
- **Linking** is UBT's own link actions, run with LLVM's `lld-link.exe` from the same package.

## Status

The frontend is complete enough to build Unreal Engine end to end. What remains is coverage of
rarer constructs (the files that still fall back to clang-cl), our own optimizer, and
confirmed benchmark numbers.

- The full UE 5.8 editor builds with `Compiler=Ucc`, every C++ file our frontend accepts compiled
  by it, the rest by the bundled clang-cl.
- The full UE 5.8 editor automation test suite, run on an editor we compiled, gives the same
  results as one built by stock clang-cl: no test fails on ours that passes on clang-cl's.
- A real-world UE project builds and runs on `Compiler=Ucc`.
- Our objects carry CodeView debug info by default, so the editor can be debugged.
- Headline clean editor build on a Ryzen 9 5900X desktop (12 cores, 64 GB), without debug info:
  about 21 minutes with our compiler, against about 65 minutes with clang-cl and about 2.5 hours with MSVC.
  **These numbers are preliminary**: a rerun on a cleaned machine is in progress.
  [docs/benchmark-headline.md](docs/benchmark-headline.md) has the method.

## Use it in a project

To build an Unreal project with our compiler, download the package from the
[latest release](https://github.com/EricLeeFriedman/UnrealCompiler/releases/latest) and follow
[docs/use-compiler-ucc.md](docs/use-compiler-ucc.md). To have an agent do it, point the agent at
[docs/agent-install-ucc.md](docs/agent-install-ucc.md), which has the same steps with a check
after each and a rollback.

## Layout

| Path | What lives there |
|---|---|
| `src/` | The compiler, compile server, build scheduler and driver |
| `src/base/` | Arenas, arrays, hash tables and the other building blocks ([docs/memory.md](docs/memory.md)) |
| `src/server/` | The driver UBT runs (`ucc.exe` under `Compiler=Ucc`, `clang-cl.exe` in the drop-in toolchain), and the compile server (`ucc-server`) |
| `src/exec/` | The build scheduler (`ucc-build`): runs the whole action list of a UBT build ([docs/build-scheduler.md](docs/build-scheduler.md)) |
| `src/lex/` | The lexer |
| `tools/lex/` | Compares our lexer with clang's on engine source |
| `src/pp/` | The preprocessor |
| `tools/pp/` | Compares our preprocessor with `clang -E` on the benchmark's compiles |
| `src/parse/` | The parser: declarations, scopes, and the syntax tree of statements and expressions |
| `tools/parse/` | Compares our parser's declarations and function bodies with clang's on the benchmark's compiles |
| `src/sema/` | Semantic analysis: types, templates, constants, record layout, overload resolution |
| `src/ir/` | Code generation: LLVM IR from what semantic analysis typed |
| `tools/sema/`, `tools/ir/` | UE compile suite tools: compare our types, IR and objects with clang's ([docs/developing-on-linux.md](docs/developing-on-linux.md), [docs/full-build.md](docs/full-build.md)) |
| `tests/` | Correctness checks against clang-cl |
| `tools/bench/` | Benchmark runners: the headline build (`headline.py`), the incremental build matrix (`bench.py`), and the whole build with our frontend (`full_build.py`) |
| `tools/ubt/` | The drop-in toolchain for stock UBT (`-Compiler=ClangCustom`), and checks that outputs match clang-cl |
| `tools/engine/` | The engine pin (`engine.lock.json`), `fetch-engine.ps1`, and the UBT patch for `Compiler=Ucc` (`install_ucc.py`, [docs/ubt-compiler-ucc.md](docs/ubt-compiler-ucc.md)) |
| `tools/package/` | Makes the release package, `UnrealCompiler-Win64.zip` ([docs/packaging.md](docs/packaging.md)) |
| `projects/BlankCpp/` | Minimal C++ project used as the small benchmark |
| `docs/` | Install, design, setup and benchmark guides |
| `engine/` | Engine checkout, fetched locally (gitignored, never committed) |
| `ucc-toolchain/` | The drop-in toolchain folder, with our driver as `clang-cl.exe`, built locally (gitignored) |
| `bench-results/` | Benchmark output (gitignored) |

## Quick start

1. Prepare the machine and the engine: [docs/setup.md](docs/setup.md).
2. Check that everything is in place, then preview the commands:
   ```bat
   tools\bench\bench.bat check
   tools\bench\bench.bat run --dry-run
   ```
3. Run a small slice first, then the full matrix: [docs/benchmark.md](docs/benchmark.md).
4. The headline clean-build comparison (MSVC, clang-cl, ours, drop-in), one command per row:
   [docs/benchmark-headline.md](docs/benchmark-headline.md).

## Engine source

Engine source is never committed here. Epic's EULA allows sharing it only with other licensees
through Epic's GitHub fork network, and it is over 100 GB with dependencies. Instead,
`tools/engine/engine.lock.json` pins one commit of a private fork of `EpicGames/UnrealEngine`,
and `tools/engine/fetch-engine.ps1` checks it out and runs `Setup.bat`.

## License

There is no license file: all rights reserved. LLVM, which the package redistributes, keeps its
own license ([docs/packaging.md](docs/packaging.md#licensing)).
