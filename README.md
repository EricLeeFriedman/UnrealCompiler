# UnrealCompiler

A Windows C++ compiler for Unreal Engine 5.8 Development Editor builds. It runs as a warm compile
server that parses engine headers once and forks every translation unit from that snapshot. The
internals are data-oriented, with arenas and no heap allocation after startup. Our frontend and IR
feed LLVM first; our own optimizer replaces LLVM later. Anything the server can't compile yet falls
back to clang-cl, so it is usable early.

Current milestone: **M0, measure UE 5.8 builds** before writing compiler code.

## Layout

| Path | What lives there |
|---|---|
| `src/` | The compiler, compile server and driver shim |
| `tests/` | Correctness checks against clang-cl |
| `tools/bench/` | The M0 benchmark runner (`bench.py`, `bench.json`) |
| `tools/ubt/` | The UBT toolchain hook that sends compiles to our server |
| `tools/engine/` | The engine pin (`engine.lock.json`) and `fetch-engine.ps1` |
| `projects/BlankCpp/` | Minimal C++ project used as the small benchmark |
| `docs/` | Setup and benchmark guides |
| `engine/` | Engine checkout, fetched locally (gitignored, never committed) |
| `projects/Lyra/` | Lyra Starter Game from Fab (gitignored, never committed) |
| `bench-results/` | Benchmark output (gitignored) |

## Quick start

1. Prepare the machine and the engine: [docs/setup.md](docs/setup.md).
2. Check that everything is in place, then preview the commands:
   ```bat
   tools\bench\bench.bat check
   tools\bench\bench.bat run --dry-run
   ```
3. Run a small slice first, then the full matrix: [docs/benchmark.md](docs/benchmark.md).

## Engine source

Engine source is never committed here. Epic's EULA allows sharing it only with other licensees
through Epic's GitHub fork network, and it is over 100 GB with dependencies. Instead,
`tools/engine/engine.lock.json` pins one commit of a private fork of `EpicGames/UnrealEngine`,
and `tools/engine/fetch-engine.ps1` checks it out and runs `Setup.bat`.
