# The whole build with our frontend

The frontend is done when it builds a known-good Unreal Engine build end to end: every C++ file
of the build compiled by our frontend and LLVM, every module linked, and the editor that comes
out starting and passing tests. That is also what lets compile times be compared on a real
build. Two tools check it.

## Before linking: our objects against clang-cl's (Linux or Windows)

`tools/ir/compare_suite_objects.py` takes compile suite jobs (docs/developing-on-linux.md), compiles our module
and clang's for each to COFF objects, and compares their symbols:

- **missing**: what clang's object defines, outside a COMDAT, that ours does not. Another object
  that wants it would not link.
- **data imports**: data ours reads directly that clang's reads through `__imp_`. No import
  library has that name for data, so the link fails. (A function is fine: the import library has
  a thunk for it.)
- **unknown**: names ours needs that clang's object never mentions. Most often an inline function
  ours generates and clang's does not. It links only if some DLL exports what it calls.

```
python3 tools/ir/compare_suite_objects.py --work /tmp/compile-suite --windows-root /tmp/compile-suite/root \
    --build build/release --clang /opt/llvm20/bin/clang++ --readobj llvm-readobj-18 \
    --undname llvm-undname-18 [--sample 100] [--summary out.json] [<job>...]
```

Making clang's object is most of the time (about 15 s a job). Its symbols are kept beside the
outputs, so a second run makes only ours (under a second a job).

The first run found that every object called the inline functions of imported classes
(`class CORE_API FName`) from its own copies. Those copies call functions the other DLL does not
export, so nearly every module would have failed to link. Like clang-cl, we now call
these functions through the import (`function_is_imported` in `src/ir/ir_emit.cpp`).

## The build itself (Windows)

`tools/bench/full_build.py` runs the non-unity BlankCpp editor build (the compile suite's build,
`tools/sema/compile_suite.py export`) with our frontend:

```
python tools/bench/full_build.py plan
python tools/bench/full_build.py build [--fallback] [--history <file>]
python tools/bench/full_build.py check --engine <engine> --project <BlankCpp.uproject> [--filters Smoke]
```

- **plan.** Each clang-cl compile of a C++ or C file (`.cpp`, `.cc`, `.cxx`, `.cp`, `.c++` or `.c`) becomes our frontend (`ucc-frontend --ir`), then
  LLVM at the build's `/Ox` (`-O2`) with the instruction sets the compile asks for (its `-m` flags
  and `/arch`), writing the object where UBT expects it. Precompiled
  headers, resources and links run as UBT wrote them. A PCH's object still holds what
  the prefix exports, and our objects define everything else they use. The modules have no
  debug info unless `--debug-info` is given: with it they average about 32 MB of text a file, so
  the 23,080 files would need some 750 GB of disk (all of them exist at once under `--fallback`).
- **build.** `ucc-build` runs the plan. With `--fallback`, our frontend runs first, and any file
  whose module is incomplete, or whose frontend failed, is compiled by clang-cl instead, so the
  rest can still be linked and run. The frontend pass also runs the actions that make headers
  the files include (ISPC headers, `.tlh` files). `plan-summary.json` and the log say how many files are ours.
- **build --incremental.** For rounds after a frontend change (below).
- **build --reuse-modules**, with `--fallback` or `--incremental`. Keeps the modules the last
  frontend pass wrote and runs only the later steps, for when the frontend did not change.
- **plan --share-inline** (off by default until the 5900X A/B). Each DLL or EXE compiles its
  shared inline functions once. After the frontends of a link's modules, a share action
  (`tools/bench/share_inline.py`) gives each inline function that more than one of them defines
  an owner, picked by a hash so rebuilds agree. The owner keeps it (`weak_odr`); the other modules
  keep it only to inline it (`available_externally`), so the optimized code is the same (5,288 of
  5,288 function bodies identical on ControlRig) and only the copies the linker would throw away
  are not generated. Functions under 10 lines are left alone. Modules in a static library or in
  more than one link take no part. On the whole UE compile suite (965 module groups, 23,080 files),
  LLVM's CPU time went from 14,361 s to 12,337 s (-14.1%), and no symbol went unresolved, no
  duplicate definition appeared and no export changed.
  `--share-declare-over N` also turns shared functions of N or more lines into declarations outside
  their owner (-22.6% at 100), but the line count, taken before optimization, does not say what
  LLVM would inline: at 100 lines, 2,141 call sites in 40 ControlRig files stopped being inlined.
- **plan --share-profile** (implies `--share-inline`; off by default). In each DLL, a fixed
  tenth of the modules (by a hash of the module's name) go first and record what LLVM inlined
  (`tools/bench/llvm_step.py`, `-Rpass=inline`). Then a second share action writes the DLL's
  profile and the other modules only declare, outside their owners, the shared functions that
  tenth never inlined, so they are neither optimized nor generated there. A clean build needs no
  profile from an earlier one. A later build finds the profile, skips the wave and declares in
  every module. LLVM CPU against main, file by file, best of 2:

  | | clean `--share-inline` | clean `--share-profile` | rebuild with the profile |
  |---|---|---|---|
  | ControlRig (193 files) | -11.6% | -19.4% | -22.6% |
  | Core (645 files) | -8.2% | -13.4% | -14.3% |

  A function that tenth never inlined, the other modules almost never inline either: of the
  copies declared, 38 of 4,852 on ControlRig and 17 of 6,090 on Core had been inlined somewhere. A missing or stale profile entry falls back to
  `available_externally`: a stale profile can cost inlining, never a link. Delete
  `share/*.profile.json` under the work folder to record again. Under `build --incremental`, a
  DLL with no profile has no wave.
- **plan --stub-pch** (off by default until the 5900X desktop measures it). An empty object
  (`tools/bench/pch_stub.py`) takes the place of each PCH create (clang-cl `/Yc`), and no .pch
  is made. Our compiles never read a .pch. UBT links the PCH's object into every module that uses
  it, but all that object holds that a link could need is the dllexport inline functions a `/Yu`
  compile leaves to it, and our compiles, made without a PCH, define those themselves. Checked in
  the cloud: the CoreUObject private PCH object exports 23 names, and our object of
  PropertyTag.cpp defines all 23. The Engine shared PCH object, built with every `*_API` as
  dllimport, exports nothing. Neither defines anything outside a COMDAT.
  The plan reads each PCH's object from an earlier build, or what it recorded of it in
  `pch-stub/objects.json` once that object is a stub. It fails if the object defines a symbol
  outside a COMDAT, or exports into a link that has no compile of ours. Before the link runs, the
  stub action checks that our modules in the link define every name the object exported. A create
  stays where there is no earlier object to check, and where a compile that stays clang-cl waits
  on it. The stub also deletes the old .pch: clang-cl uses `X.h.pch` when it force-includes `X.h`,
  so a compile that goes back to clang-cl under `--fallback` then reads the header itself.
- **check.** The editor starts with no window and quits, then runs the automation tests named
  by `--tests` (by default `System.Core`).

The same compiles also run inside a stock UBT build, with only clang-cl swapped for our shim
(`install-toolchain.ps1 -Frontend`; [build-scheduler.md](build-scheduler.md#our-frontend-in-a-stock-ubt-build)).
`tools/ubt/frontend_check.py` checks that its objects are the ones `plan` makes.

### Order without history

ucc-build starts, among the ready actions, the one with the costliest chain behind it. Costs come
from the history file of an earlier run. A first build has none, and by default each action costs
the same, so the LLVM steps would run in file order and the largest modules could start last.

Without a measured time, an action that compiles LLVM IR another action writes (a `.ll` or `.bc`
prerequisite output) costs `kIrDefaultCostMs` (8 s, about the median unity module) until the IR
exists. Then its cost is the IR's size at `kIrBytesPerMs`: clang 20 at -O2 takes about 0.54 s per
MB of IR text, with a rank correlation of 0.96 over the 179 cloud unity modules. So the frontends
run first, and the IR is compiled largest first. In a 12-slot model of those 179 modules
(frontend and LLVM times measured here), that finishes in 178.6 s, against 212.1 s in file order
and 177.9 s with exact times (the bound is 177.5 s). Source size is no use for this: included
source bytes rank LLVM time at only 0.33, and ordering by it took 231.6 s.

## Rounds after a frontend change (`build --incremental`)

A frontend fix changes some modules, not all, and a link whose inputs did not change makes the
same DLL. `--incremental` (`tools/bench/incremental.py`) skips that work, deciding only by
content, never by time stamps:

- Our frontend runs on every file every round, so a failure or an incomplete module is always
  seen. Last round's modules are deleted first.
- The LLVM step of a compile is skipped only when its module is byte for byte the one the last
  successful step read, with the same command and the same `clang.exe`, and its object is still
  the one that step made.
- A link (lld-link, and UBA's import-library step) is skipped only when every file it reads has the
  content it had at its last successful run: its response file and each file named there, bare
  `.lib` names found on `/LIBPATH`. Its outputs are moved aside before the round and put back only
  after that check, so a link that never runs, because something it needs failed, leaves no DLL
  from an earlier round.
- Every other action that runs has its outputs deleted first, so a failed compile cannot leave last
  round's object for a link to use.

This is sound because the steps are deterministic. Measured on 199 editor files: running the frontend
twice gave byte-identical modules, and so did running it with the engine at a different path (UBT
passes relative paths, so `__FILE__` holds no machine path). Running LLVM twice gave objects that
differed only in the COFF header's time stamp. `-mno-incremental-linker-compatible`, now in
`BACKEND_FLAGS`, sets that to 0 (40 of 40 objects identical). The links already use `/Brepro`. A
COFF object's header time stamp is also left out of the hash, for clang-cl's PCH objects; any other
difference only costs a rerun. Run `plan` again after updating, since the LLVM command changed.
The first incremental round therefore runs everything.

`build.json` says what was skipped (`skipped`: LLVM steps and links skipped, run, failed and not
started). Before measuring compile times, run a round without `--incremental`.


## The compiler the timings are measured with

Compile times for the headline come from the shipping build of our compiler: Release with
link-time optimization (`build.py --lto`) and profile-guided optimization. `tools/bench/pgo.py` builds it in one go, and
that is how the published package is built:

```
python tools/bench/pgo.py --build-dir build/shipping-pgo [--compiler clang-cl] [--jobs train-jobs.txt]
```

It builds an instrumented `ucc-frontend` and `ucc-backend` (`build.py --pgo generate`), compiles the training files with them,
then builds everything again from what they wrote (`--pgo use`):

- The training files are public ones that the repository has: half of our own sources, the cases of `tests/ir/cases`, and
  `tools/bench/pgo_training.cpp`, which uses the standard library as large programs do. So each release records its
  own profile, of the code it is made from, and nothing recorded is kept that could be out of date. `--jobs` trains on other files.
- clang and clang-cl merge their `.profraw` files with `llvm-profdata`, which must come from the
  same LLVM as the compiler.
- MSVC (`/GENPROFILE`, then `/USEPROFILE`) and gcc read their `.pgc` and `.gcda` files where the
  training left them, in the same build directory.

A profile changes only how our compiler itself is laid out and inlined, not what it writes: the modules and objects are the same bytes.

`tools/bench/time_jobs.py` then times builds against each other on other compiles, the same
compiles for each build, and checks that their IR is byte-identical. Train and evaluate on
different files.

Measured on Linux (clang 18, ThinLTO, processor time) on Unreal Engine 5.8 editor unity files, none of them trained on: 14
for the frontend and 36 modules for the optimizer and code generator, with identical modules and objects.

| Profile | Frontend | Optimizer and code generator |
|---|---|---|
| none | 14.4 s | 20.4 s |
| of our public files, as the package has it | 13.3 s (−7%) | 19.3 s (−6%) |

With the checks that `ucc.exe` makes of source files (`--check-sources`), which the training makes too, the same 14 files
took 18.1 s without the profile and 16.1 s with it (−11%).

Training on nine engine unity files instead gave the frontend 9%, against 8% for our public files in the same run.
`-march=x86-64-v3` (AVX2) on top gained 1.5% with gcc, within the noise, so build.py leaves it out.

The published package ([packaging.md](packaging.md)) is built by clang-cl with `--lto` and a profile.
On a GitHub Windows runner, compiling our own 78 source files (the least of 3 runs, our
frontend alone):

| Built by | Frontend |
|---|---|
| cl | 5.22 s |
| clang-cl | 4.76 s |
| clang-cl, `--lto` | 4.70 s |
| clang-cl, `--lto` and PGO trained on the same 78 files | 4.26 s |

The last one is flattered by being trained on what it is timed with; the table before it is not.

`tools/bench/llvm_ab.py` times the LLVM step itself with two or more clang builds on the same
modules (the largest of a build's `<work>/ll`), in turns, and checks their objects are the same
bytes. It is how to tell whether a clang trained on our modules would be faster than the one
installed. The official Windows release of LLVM has been built with PGO since LLVM 18, so the
comparison that matters is that one against a clang trained on our modules, not against a plain build.
