# The incremental build benchmark

The headline number (one clean editor build: MSVC, clang-cl, our build scheduler and frontend, and our
drop-in) has its own page and runner: [benchmark-headline.md](benchmark-headline.md).

`tools/bench/bench.py` measures UE 5.8 builds scenario by scenario, to show where the time goes in
each build. Run it through `tools\bench\bench.bat`, which picks the engine's bundled Python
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

## Quick mode

The full matrix takes many hours. `tools\bench\bench.bat quick` gives a signal in minutes that can
be repeated exactly: it compiles one fixed list of 72 source files with each toolchain and reports
wall seconds and CPU seconds.

It does not time-box a real build. The first minutes of a build are PCHs and small modules, and
MSVC and clang-cl order their actions differently, so "how far did it get in five minutes" compares
different work. Quick mode compares the same work.

**The sample** is `tools/bench/quick-sample.json`: files from Core, CoreUObject, Engine, RenderCore,
Renderer, SlateCore, Slate and UnrealEd, plus `Actor.cpp` and the two BlankCpp game files, built
non-unity so one action is one source file. Every run compiles exactly this list, in this order.
The summary prints a sample id (a hash of the list) and, per toolchain, a commands id (a hash of
the compiler path, command lines and response files), so two results are comparable when their ids
match.

**Capture**, once per toolchain: UBT is run with `-WriteOutdatedActions`, which writes its whole
action graph to a file and builds nothing (one to two minutes, longer the first time because UHT
runs). The sample's compile
actions and everything they depend on (seven PCHs, the ISPC headers) are copied to
`bench-results/quick-cache/<toolchain>/` with their output paths pointed there. The commands are
otherwise UBT's own, without timing flags. Each toolchain keeps its own PCHs in its cache, so
switching toolchains costs nothing and replays never touch the engine's build products. A capture
is redone when the engine commit, the sample or the UBT flags change, or with `--recapture`.

**Setup**, once per capture: the PCHs and generated headers are built. This is timed and reported
but is not part of the result. `--rebuild-setup` forces it.

**Replay**: the 72 actions run directly (no UBT, no UBA), a fixed number at a time (one per
physical core in use, which is UBT's rule; `--jobs` changes it), started in list order. One
warm-up repetition is discarded, then `--repeat` repetitions are measured (default 3). With several
toolchains the repetitions alternate, so slow drift affects them alike.

**Performance cores only.** On a hybrid CPU (Intel performance + efficiency cores) the compilers
are restricted to the performance cores. A compile costs roughly twice the CPU time on an
efficiency core, so which files land on which kind of core decides the result, and that changes
every run. It also leaves the efficiency cores for whatever else the machine is doing. On the
an i9-12900HK laptop (6P + 8E) this took run-to-run variation from 20 to 30 % down to a few
percent, and six compiles on the performance cores finish sooner than fourteen spread over all of
them. `--all-cores` turns it off. On a CPU with one kind of core it changes nothing.

- **CPU s** is the user plus kernel time of each compiler process and its children, summed. It is
  the steadier number and the one to compare. For a toolchain with a compile server (`ucc`), the
  compilers are the server's children, not the shim's. Quick mode therefore starts the server
  itself, after pinning, inside a job object of its own, and adds that job's CPU time during the
  repetition (shown as server CPU s in the CSV). A server that was already running, possibly
  started unpinned by UBT, is stopped first.
- **wall s** is the elapsed time of the repetition at that job count.
- **machine CPU s** is everything the whole machine did meanwhile.

- **other cores** is (machine CPU - CPU) / wall: how many cores' worth of work the rest of the
  machine did during the repetition.

**Noisy repetitions.** A repetition whose other cores figure is more than 2 above the quietest
repetition of the same toolchain is marked noisy and left out of the statistics (it still appears
in the table and the CSV). Something else was competing for the machine, so it is not a
measurement of the compiler. The threshold is `quick.noisy_extra_cores` in `bench.json`.

For each toolchain the summary gives the mean and the run-to-run variation over the remaining
repetitions: cv % (standard deviation over mean) and range % (max minus min, over mean).

**How steady it is.** On the i9-12900HK laptop, with its usual background load of about 3 cores (browser,
launcher, vendor services), repetitions of the same toolchain agree to within a few percent. An undisturbed run of five gave
MSVC 469.5 CPU s (cv 1.0 %) and 56.8 s wall (cv 2.0 %), clang-cl 603.0 CPU s (cv 3.0 %) and 105.8 s
wall (cv 3.3 %); two undisturbed runs of three stayed under 4 % and 8 %. When another build ran on the machine at
the same time, single repetitions were off by 20 % to 170 %; those are the ones the noisy rule
removes. The action set never varies: the commands id was the same in every run. For differences
smaller than about 5 %, close what you can, raise `--repeat`, and compare CPU s.

```bat
rem MSVC and clang-cl, 1 warm-up + 3 measured repetitions each
tools\bench\bench.bat quick

rem The compile server against its baseline
tools\bench\bench.bat quick --toolchains clang-custom,ucc --repeat 5
```

Output goes to `bench-results/<timestamp>-quick[-label]/`: `summary.md`, `summary.csv`,
`quick.json` (everything, including the statistics and the sample), and per repetition
`<toolchain>/<step>/actions.csv` with each file's wall and CPU seconds. A compile that fails leaves
its output in `failed-NNN.log` and the run exits non-zero.

Things to know:

- UBT only exports actions that are out of date. If the non-unity build of BlankCppEditor already
  exists for a toolchain, capture finds nothing and says so; the existing cache keeps working.
- Capture rewrites UBT's makefile and response files for the non-unity target, as any change of
  toolchain does. Unity builds live in a different folder and are not affected.
- The compiles read UHT's generated headers from the engine tree. After a `-Clean` of the
  non-unity target, run with `--recapture`.
- The caches are large (about 11 GB for MSVC, 3 GB for clang-cl), almost all of it PCHs.
- Quick mode measures compiling only: no linking, no UBT overhead, no dependency scanning.

## Local only

Every build runs on this machine only: distributed executors, UBA remote helpers, Horde and the
UBA cache are all turned off by the flags in `executor_args`. See [setup.md](setup.md#5-distributed-builds-stay-off).

## Compile server toolchains

Two more toolchains exist for measuring the compile server and are not in the default matrix:
`clang-custom` (the real clang-cl, selected through `LLVM_CUSTOM_PATH`, without UBA) and `ucc` (the
same, through our shim and server). Select them with `--toolchains clang-custom,ucc`. See
[compile-server.md](compile-server.md).

Their UBT command lines are identical; only `LLVM_CUSTOM_PATH` differs. UBT reuses a target's
makefile (`Makefile.bin`) while the command line is unchanged and never checks environment
variables, so the second toolchain would silently build with the first one's compiler. bench.py
deletes the target's makefiles before each quick capture and before the first, unmeasured step of
each run combination, and quick mode refuses a capture whose compile commands do not run the
toolchain's `compiler_exe`.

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
tools\bench\bench.bat compile-db --projects editor,lyra,blank --toolchains clang --unity off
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

The output is one table per scenario splitting time into preprocess, parse and semantic
analysis, templates, optimize and codegen, debug info and link. Those become the targets for the
compile server.

## Tests

```bat
python -m unittest discover -s tools/bench
```

They cover log parsing, trace aggregation, config consistency and the dry-run plan, and run on
any OS.
