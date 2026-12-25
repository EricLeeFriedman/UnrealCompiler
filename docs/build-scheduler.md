# The build scheduler (`ucc-build`)

"Executor" in these docs means Unreal Build Tool's own concept: the `ActionExecutor` classes UBT
picks from (UBA, XGE, SNDBS, FASTBuild) and the `ExecutorFactory` that picks them. Our program,
`ucc-build`, is the build scheduler. `UccBuildExecutor.cs` is the small UBT executor we add, which
does nothing but hand a build's actions to `ucc-build`.

Unreal Build Tool normally hands a compiler one command line at a time. `ucc-build` takes the
whole build instead: every action UBT decided has to run, with its command, its outputs and what
it waits on, before the first process starts. That view is what the larger speedups need. It
shows which translation units are compiled with identical settings, which precompiled header
each one starts from, and which actions the most other work is waiting on.

`ucc-build` runs every action as the command UBT wrote (clang-cl, cl, the linker), with one
argument added to PCH compiles ([PCH debug info](#pch-debug-info)). Our frontend comes in through
the compiler, not the scheduler: under `Compiler=Ucc` the compiler UBT runs is our shim as
`ucc.exe` ([packaging.md](packaging.md)), and in the drop-in toolchain installed with
`-Frontend` it is our shim as `clang-cl.exe`. Either way it compiles each C++ file with our frontend, and our own backend or LLVM
([below](#our-frontend-in-a-stock-ubt-build)). That works under UBT's own executors as well as
under `ucc-build`. What lives here is the scheduler itself, its analysis of the build, and a
route for handing our frontend whole groups of files at once, which is not used yet.

## Inside UBT

The usual way. Once installed, every UBT build (Build.bat, an IDE's build command, UAT) hands
its actions to `ucc-build`, with nothing else to change. `ucc-build` is a scheduler only: it
runs the commands UBT wrote, with whatever compiler the build chose. Our compiler comes in
separately, as `Compiler=Ucc` ([packaging.md](packaging.md)). Both are installed from the
package, which goes into the project's or the engine's `ThirdParty` folder:

```powershell
python build.py
python tools\package\make_package.py --build-dir build\release --dest <project>\ThirdParty\UnrealCompiler
powershell -ExecutionPolicy Bypass -File <project>\ThirdParty\UnrealCompiler\Engine\install-ucc.ps1
```

UBT picks its executor from a fixed list (UBA, XGE, SNDBS, FASTBuild), and plugins cannot add
one, so the script changes the engine checkout. It copies `tools/engine/ubt/UccPackage.cs` and
`UccBuildExecutor.cs` to `Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool/`, a
folder UBT's project compiles with its own sources, makes the edits listed in
[ubt-compiler-ucc.md](ubt-compiler-ucc.md) (one line each at the start of
`ExecutorFactory.GetExecutor` and `PrecreateExecutor` for the UBT executor, the rest for
`Compiler=Ucc`), and rebuilds UBT. No engine source goes into this repository. `-Uninstall`
takes it all out.

The UBT executor (`UccBuildExecutor.cs`) writes the actions in the format of
`-WriteOutdatedActions` (below) and runs
`ucc-build run` on them from the package's `Win64` folder, with each build's times kept in
`<project>/Intermediate/UccBuild/history.txt`. `ucc-build`'s output goes through UBT's log parser,
so errors are reported as with UBT's own executors, and UBT checks the outputs afterwards as
usual. A one-file change through the engine's own Build.bat:

```
Using ucc-build executor to run 5 action(s)
ucc-build: CPU 14 physical cores, 20 logical cores, memory 31.7 GB
ucc-build: running up to 5 actions at once, one per action of this build (14 otherwise, one per physical core); no new action starts while 90% or more of memory is in use
...
ucc-build: 5 succeeded, 0 failed, 0 skipped in 8.246 s (8.609 CPU s, 5 jobs, 1.6 running on average, 5 at most)
Total time in ucc-build executor: 8.50 seconds
```

The first and last lines are UBT's own: it names the executor it picked, and `UccBuildExecutor`
gives its name as `ucc-build`. The two lines after it say what UBT's own executors say before
they start (UBA's `CPU 14 physical cores, 20 logical cores`, the local executor's `Executing up
to 14 processes, one per physical core`): the machine's cores and memory, how many actions run at
once and why (one per physical core by default, `--jobs` when given, never more than the build
has actions), how far the [adaptive job count](#adaptive-job-count) may raise that, how many more go to Horde agents when the build is distributed, and the memory
brake. The summary says how many actions ran at once on average (their wall times added up, over
the build's) and at the most. `--quiet` leaves out the two lines before the run.

Environment variables: `UCC_BUILD_DISABLE=1` gives a build UBT's own executor again (the
benchmark and `compare_with_ubt.py` set it for UBT's runs), `UCC_FRONTEND=0` runs every compile
as UBT wrote it, `UCC_BUILD_ARGS` adds `ucc-build` options such as
`--server <path>\ucc-server.exe` or `--jobs 20`, and `UCC_ROOT` names the package to use.

## How it gets the actions

UBT 5.8 has `-WriteOutdatedActions=<file>`: it plans the build as usual, deletes outputs that
are out of date, writes every outdated action to a JSON file and runs nothing. `ucc-build`
reads that file. This needs no engine change, and the UBT executor we install hands its actions
over the same way.

```
ucc-build ubt [options] -- <UnrealBuildTool> <its arguments>   plan with UBT, then run
ucc-build run [options] <actions.json>                         run a file UBT wrote earlier
ucc-build analyze [options] <actions.json>                     describe it, run nothing
```

For example, with the engine at `engine\`:

```
ucc-build ubt --report report.json -- engine\Engine\Binaries\DotNET\UnrealBuildTool\UnrealBuildTool.exe ^
    BlankCppEditor Win64 Development -Project=...\BlankCpp.uproject -Compiler=Clang -NoUBA
```

`ucc-build ubt` adds `-WriteOutdatedActions` itself, sets the environment variables the file
lists, runs the actions and exits with 0 if all succeeded, 1 if an action failed, 2 for a usage
or load error, or UBT's own exit code if planning failed.

Options: `--jobs <n>` (default one per physical core, raised while the CPU has idle time; a number
fixes it), `--max-jobs <n>` and `--cpu-target <percent>` ([adaptive job count](#adaptive-job-count)),
`--stop-on-error`, `--report <file>`,
`--history <file>`, `--profile`, `--memory-limit <percent>`, `--no-pch-debug-info`, `--no-ispc-once`, `--no-workers`, `--parent <pid>`,
`--server <exe>`,
`--frontend <ucc-shim>` ([packaging.md](packaging.md#how-it-fits-together)), `--quiet`, and for
`ubt` `--keep-actions` and `--actions <file>`.

## What it works out

The full BlankCppEditor build with clang-cl 20.1.8, planned both ways:

| | Unity (what people build) | Non-unity (`-DisableUnity`) |
|---|---|---|
| Actions | 3,936 | 25,486 |
| Compiles, links, others | 1,892 / 1,931 / 113 | 23,442 / 1,931 / 113 |
| Translation units | 1,889 | 23,439 |
| Settings groups | 1,001 | 1,001 |
| Alone in their group | 892 | 24 |
| Largest groups | RigLogicLibTest 192, ResonanceAudio 76, Engine 65 | Engine 1,609, UnrealEd 659, Core 645 |
| PCHs, and translation units using one | 12, 1,767 | 12, 23,089 |

Unity is the default and the case that matters. There UBT has already merged most of a module's
files into a few large translation units, so a group is small: what is left to share between
group members is mostly gone, and the gain has to come from each unity file's own compile and
from the PCH it starts from. The non-unity plan is the stress case for the scheduler and shows
the per-file view our own compiler could take instead of unity files. The numbers in the list
below are from the non-unity plan; loading and analysing its 92 MB file takes 0.3 s.

- **Order and priority.** Each action's priority is the cost of the longest chain of work from
  it to the end of the build. The scheduler always starts the ready action with the highest
  priority, so precompiled headers and the things many others wait on go first. Ties go to the
  action with more direct dependents, then to file order. The longest chain in that build is 7.
- **Groups.** Translation units whose command, working directory and every argument except the
  source file and their own outputs are identical form a group. That build has 23,439
  translation units in 1,001 groups; only 24 are alone. The largest are Engine (1,609), UnrealEd
  (659), Core (645) and PCG (577). A group is the unit that will share one parse of its headers
  and its template instances, and the unit that would be shipped to a Horde agent as one batch.
- **Precompiled headers.** Which action builds each PCH and which translation units include it,
  for both clang-cl (`/FI` of a header with a `.pch` beside it) and MSVC (`/Yu` with `/Fp`).
  That build has 12, included by 23,089 translation units; one shared PCH serves 15,889.

`--report` writes all of this as JSON, with each action's start time, wall time and CPU time
after a run. CPU time covers the processes a tool starts as well as the tool (clang-cl does a
PCH's work in a child). `tools/ubt/build_report.py` turns the file into a summary: time by kind
of action, each PCH, the costliest groups and the slowest actions. With `--profile`, the report
also has where each compile of our frontend spent its time, and `tools/profile/profile_build.py`
ranks the build by phase, module and file and can sample every process of it at once
([profiling.md](profiling.md)).

## Running

One worker thread per job slot takes the highest-priority ready action and runs it. Each action
has a `Route`. `Spawn` starts the command UBT wrote. `Server` sends it to the compile server
([below](#through-the-compile-server)). `Frontend` is reserved for handing our
frontend a group of compiles in one process instead of starting a process for each. It is not
used yet: today each compile reaches our frontend through `ucc.exe`, as UBT wrote it.

A spawned action's output is captured and printed with its progress line, so lines from two
actions never mix. On failure, its outputs are deleted when UBT asked for that, and everything
that depends on it is skipped while unrelated work carries on (or stops, with
`--stop-on-error`). Child processes run at below-normal priority in a job that ends them if
`ucc-build` dies.

With `--uba`, remote slots sit beside the job slots: each sends the most urgent ready action that
UBT lets run remotely to an Unreal Build Accelerator agent when one asks for work, while the job
slots keep taking the most urgent action of all
([distributed-builds.md](distributed-builds.md#ucc-build-as-a-uba-host)).

A cut of the real build, the Core PCH and 48 Core translation units, runs through it in 16.7 s
on 14 job slots the first time and 10.4 s once the files are in the disk cache.

## Through the compile server

With `--server <ucc-server.exe>` every compile goes to the compile server
([compile-server.md](compile-server.md)) instead of being started by `ucc-build`; links and
other actions are still started here. The server is the process that stays up between builds,
and the place our frontend will run: it will keep parsed headers and template instances there,
which a process started per file cannot. Today it runs the same command UBT wrote, so the
outputs are the same.

`ucc-build` uses the pipe the driver shim uses (`UCC_ENDPOINT`, or the per-user default), so
builds through either share one server, and starts the given server when none is running. The
compiler writes into a pipe of `ucc-build`'s, whose handle the server duplicates, so output is
captured and printed exactly as for a spawned action. When the server cannot be reached or
cannot run a compile, that compile is started directly and the summary counts it:

```
ucc-build: the compile server ran 1892 actions
```

The full unity editor build this way (clang-cl, 14 jobs, PCH debug info shared, order from
earlier times): 3,436 s against 3,394 s with every compile started by `ucc-build`, which is
within the spread between runs. All 1,892 compiles went through the server and none fell back;
the server's own overhead averaged 0.23 ms per compile. All 3,936 actions succeeded, and UBT
then planned nothing to do.

The server measures each compiler's CPU time and sends it back with the exit code, so the report
has it as for a spawned compile; it covers the compiler process, not processes it starts (a
PCH compile's child). On Linux the server cannot take another process's
pipe as output, so every compile is started directly there.

## Our frontend in a stock UBT build

The headline build: UBT, unchanged, with its own executor (or handing its actions to
`ucc-build`), building the editor while every C++ file goes through our frontend. Only
the compiler is swapped:

```powershell
python build.py
powershell -ExecutionPolicy Bypass -File tools\ubt\install-toolchain.ps1 -Frontend
set LLVM_CUSTOM_PATH=D:\Dev\UnrealCompiler\ucc-toolchain
Engine\Build\BatchFiles\Build.bat UnrealEditor Win64 Development -Compiler=ClangCustom -CompilerVersion=20.1.8
```

`-Frontend` writes `frontend = 1` into the toolchain's `ucc.cfg`. The shim UBT runs as
`clang-cl.exe @<response file>` then reads the response file the way
`tools/sema/compile_suite.py write_job` does (`src/server/cc_args.h`), and when the compile is a C++ or C
file to an object (`.cpp`, `.cc`, `.cxx`, `.cp`, `.c++` or `.c`, or any extension with `/TP` or `/TC`) (or to a precompiled header and its object, below), it compiles it itself (`src/server/cc_compile.h`), in a second process of the
shim (`clang-cl.exe --ucc-frontend <the same arguments>`):

1. The job: the working directory, the source, the include and system directories, the forced
   includes (UBT's PCH header is one: our frontend reads it as text), `/Zp` and the runtime
   libraries, as `write_job` writes them.
2. The predefined macros: the real clang-cl run once per distinct set of flags (`/D`, the target,
   the language) with `-E -dM`, kept in `ucc-toolchain\bin\ucc-cache\predefines_<hash>.h`, as
   `full_build.py` keeps one file per set. The first compile with a set pays one clang-cl run
   for it; the rest read the file.
3. Our frontend, in that process: preprocessor, parser, semantic analysis, the LLVM module.
4. LLVM, unless `backend` in `ucc.cfg` has [our own backend](self-host.md#the-switch) make the object in the same process, as
   the package's does for Development and Debug builds: the real `clang.exe` beside clang-cl makes the object from the module with
   `full_build.py`'s `BACKEND_FLAGS` (`-O2`, the build's `/Ox`), where `/Fo` says, and the
   instruction sets the compile asks for: its `-m` flags (UBT's `-mwaitpkg`, without which
   `_tpause` is not selected) and `/arch`, as the processor clang-cl takes it for.
5. The dependency file UBT asked for with `/clang:-MF`: every file the compile read, in the
   Makefile form clang writes, so UBT's next build knows what the object depends on.

Whatever cannot end in a complete object of ours goes to clang-cl exactly as without the route,
through the compile server or directly: anything
that is not one C++ or C source to one `.obj` (preprocessing, listings, `/showIncludes`), and every
compile where our frontend reports an error, leaves a function or initializer out (`; not
generated`), LLVM rejects the module, the second process crashes, or it runs past
`frontend_timeout_s` (600 s of processor time, the frontend's and its LLVM step's, so that a machine
running more compiles than it has cores does not cut slow files short; or 4 times that on the clock,
for a hang). A file with a real error
therefore fails with clang-cl's own messages. Each compile adds a line to `frontend.log` in the
toolchain folder: `ours` or `clang-cl`, the milliseconds our try took, the source, and why
clang-cl compiled it; `install-toolchain.ps1 -Check` counts them.

The objects are the ones `full_build.py` makes from the same actions, byte for byte:
`tools/ubt/frontend_check.py` runs both on a sample of UBT's action file and compares them (build.py's
tests run it on a small project wherever a real clang-cl and clang are installed).

```
python tools\ubt\frontend_check.py --actions bench-results\compile-suite\actions.json --toolchain ucc-toolchain ^
    --ucc-frontend build\release\bin\ucc-frontend.exe --sample 50
```

Settings in `ucc.cfg`: `frontend`, `clang` (the LLVM step), `cache_dir`, `frontend_log`,
`frontend_timeout_s`, `frontend_debug_info` (our objects with CodeView debug info; off when
not set, as in `full_build.py`, and on in the package's `ucc.cfg`; with `pch_debug_info` too, a module declares its PCH's classes instead of
describing them, which takes most of the cost away: [frontend.md](frontend.md), the frontend
route's paragraph under the precompiled prefix's debug information). Environment:
`UCC_FRONTEND=0` turns the route off for one build, `UCC_KEEP_IR=1` leaves each module beside its
object (`<object>.ucc.ll`), an incomplete one too, and `UCC_VERBOSE=1` prints each compile's times
and, for an incomplete module, its `; not generated` lines: each function left out and why. For a file with errors or
warnings it lists the first 20 our front end found, with file and line.

### Precompiled headers on the frontend route

A compile that creates a PCH (`/Yc`, with `/Fp` naming the `.pch`) is ours too. UBT's
`PCH.<header>.cpp` includes the header and nothing else, so the whole translation unit is the
header, and our object is the one clang-cl's `/Yc` makes (with `-fpch-debuginfo`): the header's
exported functions and, with debug info, every class the header defines (`IrOptions::pch_object`,
[frontend.md](frontend.md)). The `.pch` is ours: a few lines of text (`kCcPchMagic`). Before
it makes the object, the create preprocesses and parses the header as a forced include alone, as
the compiles that use the PCH start, and writes an image of our frontend's state after that
(`src/parse/pch.h`) beside the `.pch`, as `<name>.pch.img`; the `.pch` names it by a stamp, so
an image left from an earlier `.pch` is never taken for the new one's. A compile whose first
forced include is the header maps the image and preprocesses and parses only the rest (its
`Definitions.h`, then its own file), as `/Yu` does for MSVC. Its module is the same bytes as when
it reads the header itself, which it does whenever the image is not for it: another build of
`ucc.exe`, other predefines, packing, language or working folder, `__DATE__`/`__TIME__`
expanded in the header, or another stamp. The build of `ucc.exe` is read from the loaded
program's own headers (the linker's time stamp, size and checksum), not from its file, so a copy
of the same build on another machine counts as the same program. On the editor's 179 sampled unity files, preprocessing
and parsing went from 119 s to 28 s and every module was byte-identical. UBT lists the `.pch` as
the create's output and as an input of every compile that uses it, so UBA sends it to the
agents that run those compiles. It does not list the image (an editor's images come to over
3 GB, 300-400 MB per shared PCH), but a compile on an agent reads it from the build machine
through UBA's file system, as it reads the headers, and takes it as a compile here would. A compile whose first forced include has a `.pch` beside it also
declares the header's classes (`pch_debug_info`). `pch_image = 0` in `ucc.cfg`, or
`UCC_NO_PCH_IMAGE=1`, writes no image, and compiles read the header as text.

An image is only good for the build of `ucc.exe` that made it, and UBT does not know of it: after
the package is upgraded, UBT keeps every PCH that is up to date, and the image beside it is the
old build's. So the `.pch` also lists the create's own arguments (`arg` lines, usually just its
response file), and the image is made again from them, with the same stamp, by the headers as
they are now (UBT would have compiled the PCH again if they had changed). Before a build starts,
ucc-build runs `<our clang-cl> --ucc-pch-image <pch>` for each PCH the build's compiles use and
that no action of the build makes, as many at once as it runs actions; the build's first lines
and its summary say how many images another build made and whether each was made again
(`ucc-build: precompiled header images: 13 made by another build of ucc and made again`). A
compile that still finds one (a build through UBT's own executor) makes it again itself, while
the others that need it wait on a lock file beside it (`<name>.pch.img.lock`). A `.pch` written
before the arguments were listed is taken to be UBT's, whose create's response file is beside it
(`X.h.pch`, `X.h.obj.rsp`). An image that cannot be made again is deleted, said once, and its
compiles read the header. Under UBA (an agent) none is made again: what it wrote would go back to
the build machine, which ucc-build has already seen to.

clang's driver reads `X.h.pch` whenever it force-includes `X.h`, and it cannot read ours. So when
a compile that force-includes such a header goes to clang-cl after all (our frontend gave up on
it, or `UCC_FRONTEND=0`), the shim passes every forced include to clang itself, in the same order
(`-Xclang -include -Xclang X.h`, which the driver does not look beside), and drops `/Yu` and
`/Fp`, in a response file in the cache folder that it deletes when the compile ends
(`cc_without_our_pchs`). That compile then reads the header itself and describes its own types.
If our frontend gives up on the create, clang-cl makes a real `.pch` in its place.

What differs from `full_build.py`: nothing in the objects, but the build is UBT's own. A unity
build (UBT's default) sends its unity files through our frontend, where `full_build.py` plans the
non-unity build; `__DATE__` and
`__TIME__` are the time of the compile, as clang-cl gives them (or `SOURCE_DATE_EPOCH`). The second
process costs a process start per compile (milliseconds against seconds of compile). The same
shim, shipped as `ucc.exe`, built a whole real-world UE editor under `Compiler=Ucc` (1,848 compiles, full
debug info, 60 minutes on 14 cores, [use-compiler-ucc.md](use-compiler-ucc.md)).

### Each inline function once per DLL (`--share-inline`)

Every module defines each inline function and template instance it uses, as `linkonce_odr` in a
COMDAT of its own, and LLVM optimizes and generates every copy while the linker keeps one. With
`--share-inline` (not with `--uba`), `ucc-build` splits our compiles of each link that has at
least three of them into two halves, with one share step per link between them
(`src/server/cc_share.h`, `graph_split_for_sharing`):

1. `ucc.exe --ucc-stage=ir <the compile's arguments>` runs our frontend and leaves the module
   (`<object>.ucc.ll`) and an index of its inline functions (`<object>.ucc.share`) beside the
   object, with the dependency file. If our frontend gives up, clang-cl makes the object there.
2. `ucc.exe --ucc-share @<link>.ucc-share.rsp`, once all of a link's first halves are done:
   each function of ten lines or more that three or more of the link's modules define gets two
   owners, chosen by a hash of the function and the module. It is `weak_odr` in its owners and
   `available_externally` elsewhere, so LLVM can still inline it everywhere but generates it only
   twice. The decisions go to `<object>.ucc.shared`.
3. `ucc.exe --ucc-stage=llvm <the compile's arguments>` applies them and has LLVM make the
   object; the link waits on these.

Two owners rather than one keep incremental builds right without remembering anything between
builds: a one-file change compiles that module alone and unshared, and if it no longer uses a
function it owned, the other owner, unchanged, still defines it. Precompiled-header creates are
not split. A compile is split only when exactly one of the actions that use its object links a
DLL or an executable and the rest only make that DLL's import library (`.lib`/`.exp`), as UBT
plans every Windows DLL; all of them wait on the LLVM halves. When the LLVM half leaves a module
unshared that owned functions for its link, it prints why. Turn it on for a UBT build with
`UCC_BUILD_ARGS=--share-inline` ([packaging.md](packaging.md)).

## Against UBT's own executor

`tools/ubt/compare_with_ubt.py` times `ucc-build` against UBT's own executor on one action file,
deleting every output before each run and checking they all exist after it.

The full unity editor build, 3,936 actions, on the i9-12900HK laptop (14 job slots, clang-cl 20.1.8).
Two pairs of runs, one starting with each:

| Scheduler | Pair 1 (UBT first) | Pair 2 (`ucc-build` first) |
|---|---|---|
| UBT (`-Mode=Execute -NoUBA`) | 5,772 s | 5,679 s |
| `ucc-build run` | 4,572 s | 4,545 s |
| `ucc-build` as a share of UBT | 79% | 80% |

Every action succeeded in all four runs. Both start the same commands with the same
job count, so a fifth less time was not expected. `ucc-build` kept 13.3 of 14 job slots busy on
average, which leaves little room for a better order to matter. The likely cause is memory:
UBT's executor (UBA, even with `-NoUBA`) stops starting actions while the machine's memory load
is above 80%, and this machine had about half of its 64 GB committed before the build began,
with unity compiles taking 2.7 GB each. Partway through a UBT run it had 8 compilers going, not
14. This is not confirmed by measurement (UBT's log has no times per action). `ucc-build` ran
these four builds with no such brake, which is faster here and would be worse on a machine that
runs out of memory.

It has one now, set later than UBT's: while 90% of physical memory is in use, no further action
starts unless none is running, and held workers look again four times a second.
`--memory-limit <percent>` moves the line and 100 removes it. The summary says how often it
held actions back. A fifth run of the same build with the brake at its default and the order
taken from the earlier runs' times (`--history`) took 4,486 s and the brake never held an action
back, so on this machine it costs nothing. That is 1% under the runs without the history, which is
no more than two runs of one setup differ by.

Where that build's time goes (`build_report.py` on pair 2): compiles are 59,500 of 60,300 CPU
seconds, all 1,931 links together 800. The 1,892 unity translation units average 31 s each and
the slowest take three minutes; the 12 PCHs cost 440 s in total. The measured critical path is
266 s. So the build is bounded by compile throughput, not by its shape, and what remains to win
is in the compiler.

The same build with MSVC (UBT's default toolchain, cl 14.50; 3,725 actions: 1,794 compiles,
1,929 links), one run each: UBT 5,478 s, `ucc-build` 4,854 s, 89% of UBT's time. All actions
succeeded, and afterwards UBT planned nothing to do, so it takes what `ucc-build` built as its
own. A first `ucc-build` run of that plan took 4,870 s on 76,200 CPU s; MSVC keeps more than one
core busy per compile (15.7 cores busy on 14 job slots), which leaves a scheduler less to gain.
The PCH debug info change below does not apply: cl has no equivalent argument.

More jobs than cores: the clang build (PCH debug info shared, order from earlier times) on 20
job slots, one per logical processor of the 14-core machine, took 3,167 s against 3,394 s on 14,
7% less. The memory brake held actions back once. That is what the adaptive job count below
looks for on its own.

## Adaptive job count

One job per physical core leaves CPU time unused: on a 12-core, 24-thread machine a build of a
real-world UE project on 12 jobs kept the CPU about 65% busy, because actions also wait on files,
and processes take time to start and end. So without `--jobs`, one per physical core is a floor,
and `ucc-build` starts more actions while the CPU has idle time:

- It reads the whole machine's CPU use (`GetSystemTimes`) every 500 ms, while an action is ready
  and every slot is taken, and smooths it (half the last reading, half the new one).
- While the CPU is less than 100% busy (`--cpu-target`), it opens one more slot, at most one a
  second so an action just started shows in the reading before the next. The ceiling is two per
  logical core (`--max-jobs`).
- While memory in use is within 10 points of the memory brake (80% by default) it opens none, and
  closes one each reading until it is back at the floor. A running action is never paused or
  stopped; a closed slot only means the next action waits.
- An action whose peak memory in an earlier build (`--history`, now also measured for actions run
  on this machine) is more than is free short of that margin starts only within the floor.

Other programs' CPU use counts too, so a build on a machine someone is using climbs less, and
actions run at below-normal priority as before. The summary says how far it went, for example
`12 jobs, raised to 22`, and `--report` has `max_jobs`, `peak_jobs`, `job_raises` and
`job_lowers`. `--jobs <n>` without `--max-jobs` gives the fixed count of before (the benchmarks
pass `--jobs`), and so does any `--max-jobs` no higher than `--jobs`. Which actions run, and their
commands, do not change: only when the next one starts.

## PCH debug info

The first change `ucc-build` makes to what UBT planned. UBT asks clang-cl for complete debug info
for every type, so each translation unit describes every type in its PCH again, used or not.
`ucc-build` adds `/clang:-fpch-debuginfo` to each clang-cl compile that creates a PCH (the 12 it
found above). clang-cl then writes those descriptions once, into the PCH's object file, which
UBT already links into every module that uses the PCH. Nothing else in any command changes.
[compile-server.md](compile-server.md#pch-debug-info) has what this does to object files and
PDBs; the shim does the same when a build goes through it.

The same full unity build, both runs with the order taken from earlier times:

| | As UBT wrote it | PCH debug info shared |
|---|---|---|
| Wall time | 4,486 s | 3,394 s |
| CPU time, all actions | 59,680 s | 44,977 s |
| CPU time, 1,892 compiles | 58,951 s | 43,626 s |
| of which the 12 PCHs | 438 s | 546 s |
| CPU time, 1,931 links | 721 s | 1,343 s |

A quarter less wall time, and 59% of what UBT's own executor took. The PCHs and the links cost
more, because the PCH objects are larger, and every other compile costs less. All 3,936 actions
succeeded, links included. The gain is smaller than on single files (compile-server.md measured
more than half there) because a unity file has more code of its own per PCH it includes.

It is on by default. `--no-pch-debug-info` runs the PCH compiles as UBT wrote them. A PCH built
one way and translation units built the other still compile and link, because only the PCH
compile takes the argument. The next section checks the result in a debugger. Not checked yet:
MSVC's `link.exe` (UBT links clang-cl objects with `lld-link`).

## ISPC files compiled once

UBT runs ISPC twice on every `.ispc` file. The first run (`-h`) writes the header the module's C++
code includes; ISPC compiles the file for all of its targets to do that, and drops the code. The
second (`-o`) compiles it again for the objects. In a clean editor build of 3,900 actions the 45
header runs took 435 s of CPU time, a tenth of the build's.

So in a build of at least 500 actions the header's action runs the object's command with `-h` and
`-MMM` added, which writes everything at once. The object's action then starts nothing: it gives the
objects the time of now. They need that because UBT has them depend on the dependency list, which
ISPC writes last, and would otherwise build them again the next time.

The module's C++ files then wait for the objects as well as the header. That costs nothing while
there is other work for every job, but an edit of one `.ispc` file would wait longer. So in a smaller
build, and when agents help (`--uba`), both commands run, and the header's gets `-O0`: the same 45
headers then took 275 s in place of 376 s, and all 270 files they wrote were the same.

Joining all 45 took a clean editor build from 223 s to 207 s ([backend/repeated-work.md](backend/repeated-work.md)).

Two commands are only joined if the tool, the directory and the arguments agree and the object's
action waits on nothing the header's does not. UBT gives most header commands one include folder more, the PCH
module's; it does not count, as the object's command compiles the same file without it. `--no-ispc-once` runs both as UBT wrote them.

## Workers

A compile UBT starts is two processes: the driver, and a second one it runs our frontend in, so that a
crash or a hang there ends in a fallback and not in a failed build. Starting processes is not free: on the
machine of the measurements in [backend/repeated-work.md](backend/repeated-work.md), the virus scanner and
Windows' management service (WMI) used about 800 s of CPU time during one clean build, a fifth of what the
build itself used, and both go up with the number of processes started. With workers it was 380 s, and the build took
223 s in place of 249 s.

So with our own backend (`backend` in `ucc.cfg`, or `UCC_BACKEND`), a build with at least 100 compiles of ours starts the compiler
once for each job (`ucc.exe --ucc-worker`) and gives it one compile after another over a pipe
(`src/server/worker.h`). A worker does what the two processes do, the log included, and gives back all of the
memory of a compile that succeeded before the next one.

**When a compile does not succeed,** for whatever reason, the worker ends, and `ucc-build` runs the command as UBT
wrote it, which tries again, falls back and logs as ever. The same goes for a worker that crashes, or that is stopped because a compile took
longer than `frontend_timeout_s`. The next compile starts a new one. So an error in a file costs one more try of that file;
that is why a small build, such as an edit's, does not use workers.

**When a build is cut short,** nothing it started stays. Everything `ucc-build` starts, workers included, and what those
start in turn, is in a Windows job object that ends its processes when `ucc-build` ends, however it does: a crash and a kill from
the Task Manager too. A worker also ends by itself when its pipe closes. `ucc-build` ends when UBT does (`--parent`).

`--no-workers` turns them off. With `--uba` there are none, and none with LLVM, which is a process for every file
in any case. The memory a compile peaked at is not known for one that ran in a worker, so the
[adaptive job count](#adaptive-job-count) goes by the memory in use alone.

Also for the number of processes: a program `ucc-build` starts shares its console, if it has one. With a console of its own,
each would come with a `conhost.exe`.

`exec.workers` builds the same 130 files with and without workers, some with errors, and compares all they leave. It also kills
`ucc-build`, and the process it was told is its parent, in the middle of compiles.

## Same output as UBT's executor

Three full clang unity builds of the editor from clean, run inside UBT (the installed UBT
executor handing them to `ucc-build`), with every output copied after each one (7,361 files each
time):

1. UBT's own executor (`UCC_BUILD_DISABLE=1`): 5,358 s.
2. `ucc-build --no-pch-debug-info`, so every command exactly as UBT wrote it.
3. `ucc-build` with its defaults, so with PCH debug info: 3,478 s.

(Build 2's wall time is not usable: the machine went offline in the middle.)

**Builds 1 and 2 are the same, byte for byte.** That covers 2,022 of 2,024 objects, all 965
libraries, 1,001 of 1,002 DLLs, 965 of 966 PDBs, all 12 PCHs and both executables. These are
the only differences:

- the `.modules`, `.version` and `.target` files, which differ only in their BuildId GUID;
- `Module.BuildSettings.cpp.obj`, plus its DLL and PDB, because `BuildSettings.cpp` uses
  `__DATE__` and `__TIME__`;
- `dte80a.obj`, two bytes, which are the timestamp in its COFF header.

So running the actions in a different order and on a different scheduler changes nothing in
what gets built.

**Build 3 has the same code, and different debug info.** Its PCHs, most objects and the PDBs
differ in bytes, as expected once the debug info moves into the PCH objects. Every DLL's PDB
signature changes with it. The code is the same:

- **Code sections.** The `.text` section is identical in 1,000 of the 1,002 DLLs. In the other
  two (AdpcmAudioDecoder and Persona), one object each puts a few functions in a different
  order: the implicit members and vtable of a `dllexport` class. The instructions are the same,
  and so are the DLL's size and exports.
- **Objects.** A random sample of 150 of the 1,781 objects that differ was checked. All 150 are
  identical outside their `.debug$` sections. Checking every object takes over an hour, so only
  a sample was checked.
- **Debugger.** lldb on both builds was used for type lookups and breakpoints, in Core, Engine,
  Slate and UMGEditor. UMGEditor is a plugin that uses Engine's shared PCH, so its types come
  from the PCH object. Types tested: FString, FName, AActor, UWorld, UWidgetBlueprint and SWidget.
  Both builds give the same answers: the same types with the same sizes and members, and every
  breakpoint (by name, and by file and line) binds to the same function, line and address. The
  only difference is that build 3 holds fewer duplicate copies of a type, for example 3 entries
  for AActor in Engine where build 1 has 5.

## A one-file change, through UBT

`ucc-build ubt` against the real UnrealBuildTool, on the tree the build above left:

- Nothing changed: UBT plans, exports no actions, and `ucc-build` is done in 6.3 s. So UBT
  accepts what `ucc-build` built as up to date.
- One source file of Core touched (5 actions: its unity file, the import library, the DLL and
  two metadata steps): 11.8 s and 12.8 s, of which UBT's planning is 3.8 s and the actions 7.7 to
  8.8 s. UBT with its own executor: 11.7 s and 11.4 s.

So a small rebuild is level with UBT, and a third of it is UBT working out what to do, which
`ucc-build` does not touch.

## Smaller cuts

On a smaller cut of the non-unity plan, everything the Core DLL needs (861 actions: 855
compiles, 5 links, a copy), the two were level: UBT 104.0 s and `ucc-build` 105.7 s, medians of
2 runs.

UBT's Execute mode cannot replay its own export as written: the export names each action's
prerequisite actions, but the replay rebuilds the order from prerequisite files, which the
export leaves out, so every action starts at once and the links fail. The script gives UBT a
copy with those files filled in.

`ucc-build` creates the directories outputs go to before it runs, as UBT does, so an action file
can be run again after the intermediates were cleaned. While it runs it asks Windows not to
idle-sleep: a laptop left alone otherwise drops into standby in the middle of a long build.

## Timings between builds

With `--history <file>`, a run ends by writing how long each action that succeeded took, and the
next run starts by reading it. An action's cost is then its measured time instead of a flat one
second, so priority follows the real critical path, and the build's cost is known before it
starts:

```
ucc-build: times from earlier runs for 49 actions, 0 more estimated from their group; 77.941 s of work, critical path 10.414 s
```

"Work" is what one job would take. The critical path is the costliest chain of actions that
must run one after another, which no number of jobs can beat. For the Core cut that is the PCH
(6.6 s) and then the slowest file, and the run above finished in exactly that time.

A translation unit with no measurement, such as a new file, takes the average of the measured
members of its settings group. Entries for actions that did not run this time are kept. The file
is text: a header, then a key and milliseconds per line. The key is a hash of the action's first
output path, so it names the same action in every later export.

## Limits

- With `Compiler=Ucc` UBT's commands name our frontend, which compiles one file per process (but for
  [workers](#workers)). (`ucc-build --frontend <shim>` can also put it in
  place of a clang-cl build's compiler by hand; `ucc-build` does not do that.) Through the compile server,
  compiles run the command UBT wrote.
- Without `--history`, costs are a fixed one second per action and priority is chain length.
  The history keeps the last time seen, not an average, and never drops old entries.
- The memory brake reacts to memory already in use. The adaptive job count predicts an action's
  memory only from its peak in an earlier build (`--history`); without one, it relies on the
  brake's margin. UBT's action weights are not used (they are all 1 in the export).
- The adaptive job count reads the CPU use of the whole machine; it has no input or
  foreground-window check for a person using it.
- ISPC and resource compiles count as compiles in the totals. They form their own groups.
- Group keys are hashes for one run, not stable names across runs.
- UBT writes the action file in place of running the build, so steps it does after the actions
  (such as its deploy step) do not happen. Run UBT once more afterwards for those; it finds
  everything up to date.
- Distribution goes through Unreal Build Accelerator: with `--uba`, compiles no local slot has
  taken run on Horde agents or named UBA agents, one action per process
  ([distributed-builds.md](distributed-builds.md#ucc-build-as-a-uba-host)). Groups are shaped so
  one could be sent to an agent as a whole later.

## Code

`src/exec/`: `json` (a pull reader that walks the file without building a tree), `graph`
(loading, linking and analysis), `history` (times between builds), `run` (the scheduler),
`sys_*` (processes, files, locks), `uba` (the Unreal Build Accelerator host), `report` and
`main`. Tests are in `tests/exec/`: unit tests with stand-ins for process spawning and for
`UbaHost.dll`, and an end-to-end test that drives `ucc-build` with small scripts as the tools and a
fake UBT.
