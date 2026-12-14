# UnrealCompiler

A Windows C++ compiler for Unreal Engine 5.8 Development Editor builds. It runs as a warm compile
server that parses engine headers once and forks every translation unit from that snapshot. The
internals are data-oriented, with arenas and no heap allocation after startup. Our frontend and IR
feed LLVM first; our own optimizer replaces LLVM later. Anything the server can't compile yet falls
back to clang-cl, so it is usable early.

Current milestones: **M0, measure UE 5.8 builds**, and **M1, the compile server**, which passes every
compile through to clang-cl for now ([docs/compile-server.md](docs/compile-server.md)). Our own
frontend has its first three stages: the lexer, the preprocessor and the parser
([docs/frontend.md](docs/frontend.md)).

## Use it in a project

To build an Unreal project with our compiler, download the package from the
[latest release](https://github.com/EricLeeFriedman/UnrealCompiler/releases/latest) and follow
[docs/use-compiler-ucc.md](docs/use-compiler-ucc.md). To have an agent do it, point the agent at
[docs/agent-install-ucc.md](docs/agent-install-ucc.md), which has the same steps with a check
after each and a rollback.

## Layout

| Path | What lives there |
|---|---|
| `src/` | The compiler, compile server and driver shim |
| `src/server/` | The compile server (`ucc-server`) and the driver shim UBT runs as `clang-cl.exe` |
| `src/exec/` | The build executor (`ucc-build`): runs the whole action list of a UBT build ([docs/ubt-executor.md](docs/ubt-executor.md)) |
| `src/lex/` | The lexer |
| `tools/lex/` | Compares our lexer with clang's on engine source |
| `src/pp/` | The preprocessor |
| `tools/pp/` | Compares our preprocessor with `clang -E` on the benchmark's compiles |
| `src/parse/` | The parser: declarations, scopes, and the syntax tree of statements and expressions |
| `tools/parse/` | Compares our parser's declarations and function bodies with clang's on the benchmark's compiles |
| `tests/` | Correctness checks against clang-cl |
| `tools/bench/` | The M0 benchmark runner (`bench.py`, `bench.json`) |
| `tools/ubt/` | The UBT hook: builds the toolchain folder UBT uses, and checks outputs match clang-cl |
| `tools/engine/` | The engine pin (`engine.lock.json`) and `fetch-engine.ps1` |
| `projects/BlankCpp/` | Minimal C++ project used as the small benchmark |
| `docs/` | Setup and benchmark guides |
| `engine/` | Engine checkout, fetched locally (gitignored, never committed) |
| `ucc-toolchain/` | Toolchain folder with our shim as `clang-cl.exe`, built locally (gitignored) |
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
