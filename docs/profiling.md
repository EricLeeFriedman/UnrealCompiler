# Profiling a whole build

Every C++ file of a build is compiled by its own `ucc.exe` process (or, with our own backend, by one of
`ucc-build`'s [workers](build-scheduler.md#workers), which leave the same records), and LLVM by a `clang`
process each of those starts. A build-wide profile is put together after the fact from two
sources:

- **Phase records.** With `UCC_PROFILE=1`, each compile our frontend takes writes where its
  time went (preprocess, parse, sema and IR, LLVM, ...) to a small file beside its object.
  `ucc-build --profile` sets the variable for every compile it runs, collects the records after
  the build and puts them into its `--report` file, beside each action's own wall and CPU time.
- **Sampling.** The operating system's profiler records every process of the build at once:
  perf on Linux, Windows Performance Recorder (WPR) on Windows. The stacks of every process are
  merged by process name into one flame graph for the whole build and a list of the hottest
  functions.

`tools/profile/profile_build.py` does both in one command and turns them into a ranked report:

```
python tools\profile\profile_build.py run --out build-profile -- build\release\bin\ucc-build.exe run --jobs 16 actions.json
python tools\profile\profile_build.py run --sample --out build-profile -- ucc-build.exe ubt -- <UnrealBuildTool> <its arguments>
```

It adds `--profile --report <out>\ucc-build-report.json` to the ucc-build command, runs it,
and writes into `--out` the files listed below.

Phase records come only from compiles through our shim's frontend route. With
`ucc-build --frontend <ucc-shim>`, the shim reads the `ucc.cfg` beside it, which a plain
`build.py` does not write. Write it as `install-toolchain.ps1 -Frontend` does, at least:

```
real_compiler = C:\Program Files\LLVM\bin\clang-cl.exe
clang = C:\Program Files\LLVM\bin\clang.exe
frontend = 1
```

Without it every compile fails with `ucc: cannot read ...\ucc.cfg`. Under `Compiler=Ucc`
the package's `ucc.exe` already has one. When compiles ran but none recorded its phases,
`profile_build.py` still writes the profile, says why, and exits with 3.

The files it writes:

| file | what |
|---|---|
| `profile.md` | the report to read: time by phase, the costliest modules and files, and with `--sample` the processes and hottest functions |
| `profile.json` | the same as data (format below), for the regression check and other tools |
| `ucc-build-report.json` | ucc-build's own report, with the phase records in it |
| `flame.svg` | with `--sample`: the whole build as one flame graph, each process under the root |
| `stacks.folded` | with `--sample`: the merged stacks, one line per stack (`process;caller;...;leaf count`), for other flame graph tools |
| `perf.data` or `trace.etl` | with `--sample`: the raw trace, for perf report or Windows Performance Analyzer |

A build through Unreal Build Tool's own command line (Build.bat with the `ucc-build` executor
installed) is profiled by passing the options through `UCC_BUILD_ARGS` and running the report
step afterwards:

```
set UCC_BUILD_ARGS=--profile --report D:\profiles\editor\ucc-build-report.json
Engine\Build\BatchFiles\Build.bat UnrealEditor Win64 Development -Project=...
python tools\profile\profile_build.py report D:\profiles\editor\ucc-build-report.json --out D:\profiles\editor
```

`report` takes `--samples <file>` too: a `perf.data`, the text `perf script` printed, a `.etl`
trace (turned into stacks with `xperf`), the text `xperf -a dumper` printed, or stacks already
folded.

## Sampling

- **Linux:** `perf record -F 999 -g` with the build as its command, which follows every process the
  build starts. A compile server that was already running is not one of them: add
  `--system-wide` (perf's `-a`, which needs the right to profile the whole machine). The
  stacks are only as deep as the frame pointers in the binaries allow.
- **Windows:** `wpr -start CPU -filemode` runs before the build and `wpr -stop <out>\trace.etl`
  after it. WPR ships with Windows 10 and later and needs an elevated prompt.
  - **Which processes count.** The trace holds the whole machine. `--processes` picks what
    counts: a regular expression matched against the whole process name. The default is the
    build's own programs: `ucc*`, `clang*`, `lld*`, `link`, `cl` and `ld`.
  - **Turning it into stacks.** This needs `xperf` from the Windows Performance Toolkit (Windows
    ADK). The tool looks on PATH and in `Program Files (x86)\Windows Kits\10\Windows Performance Toolkit`.
    Without xperf the trace is still written, for Windows Performance Analyzer.
  - **Size and time.** xperf writes every event of the trace as text and the tool reads that a
    line at a time. On a 101 s build of 39 unity files on 8 jobs, the trace was 2.4 GB, the text
    23.6 GB, xperf took 21 minutes and the folding 8. The text is deleted afterwards unless you
    pass `--keep-dump`.
  - **Symbols.** These come from `--symbols` and then `_NT_SYMBOL_PATH`. `run` passes the folders
    of the ucc-build and shim it ran, where our PDBs are. LLVM's release binaries have no PDBs.
  - **Frames without a symbol.** These count as their module's (`clang.exe!?`), so the time per
    program still adds up.

The phase records cost one small file per compile (written once, read and deleted by ucc-build),
so they can stay on for any build. Sampling at 999 Hz costs a few percent of CPU.

## The phase record

With `UCC_PROFILE=1` (or `ucc-build --profile`), the frontend route appends lines of JSON to
`<object>.ucc.prof`. ucc-build deletes stale records before the build and gathers and deletes
them after it. A compile run under Unreal Build Accelerator on a remote agent writes its record
there, so remote compiles have none.

Each line is one JSON object with `"v":1` and a `stage`:

- `"route"`: written by the shim, which picks the route:
  - `route`: `ours`, or `clang-cl` when clang-cl compiled the file.
  - `why`: the reason clang-cl compiled it, otherwise empty.
  - `exit`: the frontend process's exit code (`cc_compile.h`; 0 when it never ran).
  - `frontend_us`: the frontend process's wall time, as the shim saw it.
- `"whole"`, `"ir"` or `"llvm"`: written by the frontend process (`cc_compile.cpp`). `ir` and
  `llvm` are the halves of a split compile (`--share-inline`). Its fields:
  - `exit`: as above.
  - `total_us`: the whole process, from its start to the record.
  - The phases, in microseconds, of wall time in a single-threaded process:
    - `predefines_us`: the arguments, the response files and the predefined macros.
    - `pch_image_us`: writing our image of a precompiled header.
    - `init_us`: the frontend's memory, and mapping a PCH image.
    - `preprocess_us`
    - `parse_us`
    - `sema_ir_us`: semantic analysis and the module's text, which drive each other.
    - `write_us`: the module, the share index, the dependency file, and freeing the frontend's memory.
    - `share_apply_us`: the share step's decisions, in the second half.
    - `llvm_us`: the clang process that makes the object.
  - Only when our own backend is asked for the object, as the package's `backend = auto` does ([self-host.md](self-host.md#the-switch)):
    - `backend`: who made the object, `ours` or `llvm`.
    - `backend_us`: a phase like those above: our own backend, also when it gave up and LLVM made the
      object. Its parts are `backend_read_us`, `backend_codegen_us` and `backend_object_us` (laying out
      the object and writing the file).
    - `object_bytes`: the size of the object our backend wrote.
  - `module_bytes`, `functions`, `generated`: the size of the module, and of the functions it
    should define, how many it does.
  - `from_image`: 1 when the compile started from a PCH image.

A compile our frontend gave up on still has its record: the time it spent before it gave up is
in its phases, with `exit` saying why.

In ucc-build's report, an action with records has `"object"` (its first output) and
`"profile"`: the list of its lines as written.

## profile.json

`"format": "ucc-build-profile"`, `"version": 1`. Times are milliseconds.

- `build`: `wall_ms`, `cpu_ms` and `jobs` of the run; `succeeded`, `failed` and `skipped`
  actions; `slot_ms`, the sum of every action's wall time (time in job slots); and
  `recorded_compiles`.
- `phases`: ranked, each `{phase, ms, share, actions, what}`. The phases are the record's
  (`predefines`, `pch_image`, `init`, `preprocess`, `parse`, `sema_ir`, `write`,
  `share_apply`, `llvm`), plus these, derived from the actions' times:
  - `frontend_other`: the frontend process's time outside its phases.
  - `shim`: an action's wall time that neither the frontend nor clang-cl accounts for: process
    starts, the shim, the compile server.
  - `clang_cl_fallback`: clang-cl compiling a file our frontend tried and gave up on.
  - `clang_cl`: compiles our frontend did not take, and compiles without records.
  - `link`, `other`: the rest of the build's actions.

  Every action's wall time lands in exactly one phase, so the phases add up to `slot_ms`.
- `modules`: ranked by time, each `{module, ms, actions, phases}`. The module is the folder of
  the object, which is UBT's module name (a settings group's label).
- `actions`: ranked by wall time. Each has:
  - `key`: the source, or else the type and status, which names it across builds.
  - `id`, `type`, `module`, `source`, `wall_ms`, `cpu_ms`, `start_ms`.
  - `phases`: only those above zero.
  - And when recorded: `route`, `why`, `frontend_exit`, `module_bytes`, `functions`, `generated`, `from_image`.
- With samples:
  - `samples`: `{total, source, processes: [{process, samples, share}]}`.
  - `functions`: the 200 with the most samples of their own, each `{process, function, self_samples, self_share, total_samples}`.
    `total_samples` counts the samples with the function anywhere on the stack.

## The regression check

```
python tools\profile\profile_build.py compare before\profile.json after\profile.json --threshold 10 --min-ms 2000
python tools\profile\profile_build.py run --baseline before\profile.json --out after -- ucc-build.exe run actions.json
```

The check compares each phase's time, and the total, over the actions both builds ran (matched
by `key`), so a build that compiled more files is not a regression. It fails with exit code 1
when a phase grew by more than `--threshold` percent (default 10) and by more than `--min-ms`
(default 2000 ms, below which it is noise). It lists the actions that slowed down the most.
Compare builds of the same tree on the same machine with the same jobs.

`tools/profile/test_profile_build.py` tests all of this, and it is run by `build.py test` as
`profile.tool`. Where a real clang is installed, it runs a small build through the frontend route
with `--profile`, end to end.
