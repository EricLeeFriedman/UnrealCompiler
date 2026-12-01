# The M0 benchmark

`tools/bench/bench.py` measures UE 5.8 builds so we know where the time goes before writing
compiler code. Run it through `tools\bench\bench.bat`, which picks the engine's bundled Python
when no other is set (`UC_PYTHON` overrides).

## The matrix

For each **project** (`editor`, `lyra`, `blank`), each **toolchain** (`msvc`, `clang`) and each
**unity** setting (`on`, `off`), it runs these steps in order:

| Step | What happens | Measured |
|---|---|---|
| `clean` | UBT `-Clean` | setup |
| `full` | Clean full build | yes |
| `noop` | Build again with nothing changed (UBT overhead), opt in | yes |
| `touch_cpp` | Touch one game .cpp, build | yes |
| `touch_game_header` | Touch a widely included game header, build | yes |
| `touch_core_header` | Touch a Core header, build (worst case) | yes |

If `full` isn't selected, a `prime` build runs first so the incremental steps start from an
up-to-date tree. The touch targets per project are in `tools/bench/bench.json`. For `editor`,
the "game" files are `Engine` module files (`Actor.cpp`, `Actor.h`). A failed build skips the
rest of that combination and the run continues with the next one.

## Local only

Every build runs on this machine only: distributed executors, UBA remote helpers, Horde and the
UBA cache are all turned off by the flags in `executor_args`. See [setup.md](setup.md#5-distributed-builds-stay-off).

## Compile server toolchains

Two more toolchains exist for measuring the compile server and are not in the default matrix:
`clang-custom` (the real clang-cl, selected through `LLVM_CUSTOM_PATH`, without UBA) and `ucc` (the
same, through our shim and server). Select them with `--toolchains clang-custom,ucc`. See
[compile-server.md](compile-server.md).

## Timing captures

With timing on (the default):

- MSVC: `/Bt+` is passed through `-CompilerArguments=`. cl.exe prints one frontend (c1xx) and one
  backend (c2) line per TU into `ubt.log`, and the runner sums them.
- clang-cl: UBT `-Timing`, which adds `-ftime-trace` and writes a `.json` next to each .obj. The
  runner adds 500 µs granularity to keep the files smaller.

MSVC does not use UBT `-Timing`. In the pinned 5.8.4 UBT that flag sends every MSVC compile through
`cl-filter.exe` with a `/showIncludes` dependency list instead of `/sourceDependencies`, and under
the UBA executor that list comes out empty. UBT then knows no header dependencies, so touching a
header rebuilds nothing (the first smoke test showed 0 actions for both header scenarios). It also
adds a timing-parse action per TU and an aggregation step to every build, which inflates
incremental times.

As a guard, a touch scenario that runs 0 actions is recorded as failed (exit code 100) rather than
as a 3 second "build".

`--no-timing` turns the captures off, for a clean wall-clock number. Note that changing compiler
arguments makes UBT rebuild everything, so don't mix the two within a combination.

Clang traces are aggregated in place rather than copied, because a full editor build writes tens of
thousands.

## Commands

```bat
rem Is everything in place?
tools\bench\bench.bat check

rem Print and record every command and touch, run nothing (works on any OS)
tools\bench\bench.bat run --dry-run

rem A quick slice to validate the setup
tools\bench\bench.bat run --projects blank --toolchains msvc --unity on --label smoke

rem Incremental only, three repetitions each
tools\bench\bench.bat run --projects lyra --scenarios touch_cpp,touch_game_header --repeat 3

rem Everything (many hours: unity-off editor builds alone are long)
tools\bench\bench.bat run --label baseline

rem Capture every TU's exact command line (UBT -mode=GenerateClangDatabase)
tools\bench\bench.bat corpus --projects editor,lyra,blank --toolchains clang --unity off
```

Machine-specific overrides (engine path, a pinned `-CompilerVersion=`, extra collectors) go in
`tools/bench/bench.local.json`, which is gitignored and deep-merged over `bench.json`.

## Output

```
bench-results/20261201-091500-run-baseline/
  run.json                 config, machine specs, power plan, engine commit, selection
  summary.csv / summary.md one row per step
  <project>/<toolchain>-unity-<on|off>/<step>[/rep-N]/
    command.txt            the exact UBT command
    ubt.log, stdout.log    UBT's log and console output
    timing.json            wall time, exit code, action count, parsed totals
    artifacts/
      ubt-logs/, uba-traces/          files UBT and UBA wrote during the step
      time-trace-*/                   clang: per_tu.csv, totals.json, slowest/ (top 20 traces)
```

`summary.csv` columns: wall seconds, actions UBT ran, UBT's reported total, MSVC frontend and
backend seconds summed from `/Bt+`, clang frontend and backend seconds summed from the traces.
Open `.uba` files in UbaVisualizer and `slowest/*.json` in Perfetto or `chrome://tracing`.

## What the numbers are for

The output of M0 is one table per scenario splitting time into preprocess, parse and semantic
analysis, templates, optimize and codegen, debug info and link. Those become the targets for the
compile server.

## Tests

```bat
python -m unittest discover -s tools/bench
```

They cover log parsing, trace aggregation, config consistency and the dry-run plan, and run on
any OS.
