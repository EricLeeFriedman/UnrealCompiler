# Speed benchmarks: the code-quality target

Our backend compiles much faster than LLVM. This page says how close the speed of its code has to come to
LLVM's all the same, on what, and how it is measured.

## The target

On each benchmark program below, built by our backend at its fast level, **no kernel takes more than 1.01 times
as long as in the same program from LLVM `-O2`** (clang-cl as Unreal runs it). That holds for the geometric mean, and
for the kernel that uses threads, which is kept out of the mean. (A plain loop that also has a form with intrinsics is shown and
not held to it: there LLVM makes vector code of the loop, which we do not.)

Decided 2026-12-25. The first target, of 2026-12-18, was 1.25 times over the mean and 2 times for a single kernel; it was
set when the optimizer looked like much more work than it was. This is what we work towards, and nothing waits for it. At its
debug level our backend should be no slower than LLVM `-O0`.

A difference of 1% is less than what two runs of one program differ by, so a verdict takes many runs: see
[Measuring](#measuring).

Every kernel must also compute the same answer in every build: a kernel prints a checksum of what
it wrote, and a different checksum fails the comparison before any time is looked at.

## Decision: the benchmarks are checked at `-O0` against `-O2`

Decided 2026-12-18. The first plan asked for a workload that separates LLVM `-O1`
from `-O2` by more than its noise. That check is dropped. The check that replaces it: every
counted kernel separates LLVM `-O0` from the reference build by more than its noise. No further
workload is written to split `-O1` from `-O2`.

Why:

- Neither program tells the two levels apart, and not for lack of sensitivity. On `ue-core`,
  `-O1` is 1.03 times the reference overall; on `data`'s counted kernels it is 0.99 times. `-O1`
  already inlines small functions and keeps values in registers, which is most of what this code
  needs. What `-O2` adds here is mainly loop vectorization, and the counted `data` kernels are
  written with intrinsics so that they do not depend on it.
- The gap that matters to us is the one the programs do show: `-O0` is 3.3 times slower on
  `ue-core` and 2.9 times on `data`. Our debug level sits at one end of it and our fast level
  must get near the other, so a backend that is short of the target shows up clearly.
- The target itself does not depend on the dropped check: it is measured against the reference build.
- A workload built only to show the small middle difference would cost time and say nothing new
  about what our backend has to do.

The measurements are in the sections below.

## The programs

Three standalone programs, with no map, project, GPU or editor session. The checks the editor
already passes cannot set this target: start-up and the automation tests take the same time at
`-O1` and `-O2`, and an empty level ticks 10% slower at `-O1`.

| Program | What it is | State |
|---|---|---|
| `data` | Plain C++ with no Unreal and no C++ library, written the data-oriented way: flat arrays, structure-of-arrays, 32-bit indices, functions that take a batch | `tests/bench/data_bench.cpp` |
| `vector` | The vector math of a game engine, in the style engines write it: SSE intrinsics inside small functions that are always inlined, on four floats and on four doubles in two registers. No Unreal in it | `tests/bench/vector_bench.cpp` |
| `ue-core` | An Unreal program target that links the engine's Core module, built monolithic so the compiler under test compiles Core too: containers, strings, vector math, virtual calls and delegates, the allocator, in-memory serialization, the task system | `tests/bench/ue_core`, built and run on Windows with MSVC and clang-cl |

### `data`

| Kernel | What it does |
|---|---|
| `transform` | positions (structure-of-arrays) multiplied by one matrix per group |
| `integrate` | particles stepped and bounced inside a box |
| `cull` | bounding spheres tested against six planes, the visible indices written out |
| `blend` | two poses of joint rotations blended and normalized |
| `bits` | bitset operations, population count, walking the set bits |
| `sort` | radix sort of 32-bit keys with the index each came from |
| `hash` | an open-addressing table of 64-bit keys: build, then look up hits and misses |
| `sweep` | boxes sorted on one axis, overlapping pairs found |
| `tokenize` | 48 MB of generated text split into names, numbers and marks, names interned |

The first five are simple loops over arrays, and each comes twice: plain, and the same loop
written with SSE intrinsics (`transform.simd` and so on; `bits.simd` uses `popcnt`). LLVM `-O2`
turns the plain loops into SIMD code by itself and a small optimizer will not, so the two forms
show how much of a difference between builds is auto-vectorization. **The plain form of these
five is reported but not counted toward the target**; the form with intrinsics is. Unreal's own
hot math is written with intrinsics. `--count-plain` counts both.

How the program keeps its numbers honest:

- Every input comes from a generator in the program with a fixed seed for each kernel. Nothing
  comes from the C library's `rand`, the clock or the disk.
- Most kernels' arrays fit in a core's own cache and are gone over many times, so the time is the
  code's and not the memory's.
- A kernel is sized to take about half a second at LLVM `-O2`. It runs once to warm up, then seven
  times, and its time is the fastest of the seven: the run least disturbed by the machine.
- On Windows the program pins itself to one core and raises its priority.
- Build it with strict floating point and no fused multiply-add (`-ffp-contract=off`; MSVC's
  default `/fp:precise` without `/arch:AVX2`). The plain and the intrinsics form of a kernel then
  give the same checksum, on every compiler.

`python build.py test bench.data` checks the answers at 1% of the size: built by the host
compiler, as a Windows `-O2` object under `ucc-objrun`, and as LLVM IR under the interpreter. The
expected checksums are in `tests/bench/data_bench.scale1.txt`.

### `vector`

| Kernel | What it does |
|---|---|
| `quats` | rotations multiplied, four doubles each |
| `rotate` | points turned by a rotation, and the box around them (doubles) |
| `compose` | transforms (rotation, translation, scale) multiplied, as a skeleton's are (doubles) |
| `inverse` | 4x4 matrices of floats inverted by their 2x2 blocks |
| `skin` | vertices moved by the blend of four matrices each (floats) |
| `boxes` | rays against boxes, by the slabs between their sides (floats) |
| `angles` | rotations from angles, by polynomials for the sine and cosine |
| `colors` | linear colors to bytes and back, through the curve's square root |
| `text` | bytes widened to 16 bits while they are ASCII, letters made small |
| `groups` | lookups in a hash table with a byte of control for each cell, 16 compared at once |
| `halves` | floats of 32 bits to 16 bits and back, with integer operations |
| `narrow` | matrices of doubles made relative to a point and given as floats |
| `moves` | characters that fall and slide along a floor, on vectors of three doubles that are worked on member by member |

It shares its options, its clock and its rules for honest numbers with `data` (`tests/bench/bench.h`), and
`python build.py test bench.vector` checks its answers the same way. `data_bench_linux.py --program vector` times it.

### `ue-core`

| Kernel | What it does |
|---|---|
| `arrays` | `TArray` of small structs grown, sorted, searched, removed from, inserted into and filtered; an array of `FString` sorted |
| `maps` | `TMap` keyed by `int32`, `FName` and `FString`, and a `TSet`: fill, look up hits and misses, remove, iterate |
| `strings` | `FString::Printf`, append, `ParseIntoArray`, `Atoi`, compare, search, replace, upper-casing, `FName` made and looked up |
| `math` | `FTransform`, `FQuat` and `FMatrix` chains over arrays, in double precision |
| `calls` | virtual calls over mixed objects, `TFunction`, single and multicast delegates |
| `allocator` | `FMemory::Malloc` and `Free` of mixed sizes in a fixed pattern |
| `serialization` | records written through `FArchive` to memory and read back |
| `tasks` | `ParallelFor`, and `UE::Tasks` leaves joined by a task that has them as prerequisites |

It is an Unreal program target (`UeCoreBench`), like the engine's BlankProgram, and takes the same
options and writes the same JSON as `data`. Two things differ:

- Core is built with fast floating-point rules, so `math` records a number instead of a checksum,
  and builds are compared on it to one part in a million.
- `tasks` uses the engine's worker threads. Its time is noisier and measures the scheduler as much
  as the compiler, so it is marked as threaded and kept out of the mean.

To build it, copy `tests/bench/ue_core` to `Engine/Source/Programs/UeCoreBench` in the engine tree
and build the `UeCoreBench` target for Win64 Development with each compiler
([ubt-compiler-ucc.md](../ubt-compiler-ucc.md) for ours). The program is
`Engine/Binaries/Win64/UeCoreBench.exe`.

The engine's build picks the compiler: `Build.bat UeCoreBench Win64 Development` for MSVC, and
the same with `-Compiler=Clang` for clang-cl. A clean build of the target takes a little over a
minute with either. The program has to be run from `Engine/Binaries/Win64`, so record one
compiler's runs before building with the next.

## Measuring

```
# Build the program once for each compiler, then for each build:
python tools/backend/speed_bench.py run --label llvm-O2 --out results -- <the build's data_bench>

# Compare. The reference is llvm-O2 unless --reference names another build.
python tools/backend/speed_bench.py compare results --candidate ours
python tools/backend/speed_bench.py compare results --separates llvm-O0
```

`run` runs the program twice, or `--runs` times, and keeps `results/<build>/run-<n>.json`: each kernel's checksum and
the time of every repetition. `compare` prints each kernel against the reference, the noise (how
far apart a kernel's runs are) and the verdicts, and exits with 1 if one fails. It reads only
the recorded files, so they can be compared again on any machine.

**To tell 1%**, run the builds in turn, so that a slow quarter of an hour of the machine falls on all of them, and often enough:
`run --add --runs 1` for one build and then the other, ten times over. After each ratio `compare` prints twice its standard
error, and one of the verdicts is that this is below 1% for every kernel. If it is not, `--add` more runs. The error halves with
four times the runs.

The builds to compare are stock
MSVC, stock clang-cl at `-O2` (the reference) and ours; LLVM `-O0` and `-O1` are for calibration.
The tool's tests are `tools/backend/test_speed_bench.py`.

## `ue-core`: MSVC against clang-cl

UE 5.8.4, Development, MSVC 14.50 and clang-cl 20.1.8, two runs each on 2026-12-18. The machine
is a laptop: Intel Core i9-12900HK, 14 cores (6 fast), 64 GB, Windows.

| Kernel | clang-cl, ms | MSVC | Noise |
|---|---|---|---|
| `arrays` | 441.1 | 0.86x | 5.0% |
| `maps` | 443.9 | 0.99x | 2.5% |
| `strings` | 502.5 | 1.02x | 1.7% |
| `math` | 485.7 | 1.13x | 1.7% |
| `calls` | 493.1 | 1.10x | 1.9% |
| `allocator` | 495.6 | 1.03x | 4.3% |
| `serialization` | 495.9 | 1.14x | 1.8% |
| (`tasks`) | 519.5 | 1.01x | 6.7% |
| Geometric mean | | 1.03x | |

Every kernel gives the same answer in every run and from both compilers, `math`'s number to the
last bit. The two production compilers are within 14% of each other on every kernel and 3% apart
overall. The program built and
linked with both compilers as written; only the kernels' sizes were set on this run.

## What LLVM's own levels show on `ue-core`

The same program, machine and day as the table above, built three times by clang-cl 20.1.8: as
Development leaves it, then with `/clang:-O1` and with `/clang:-O0` added to every compile of the
target, Core and the precompiled headers included. Two runs of each.

| Kernel | Development, ms | `-O1` | `-O0` | Noise |
|---|---|---|---|---|
| `arrays` | 490.3 | 1.02x | 2.00x | 3.5% |
| `maps` | 498.8 | 1.11x | 2.67x | 13.8% |
| `strings` | 528.3 | 1.05x | 3.28x | 7.0% |
| `math` | 541.8 | 1.04x | 14.76x | 8.3% |
| `calls` | 547.9 | 0.97x | 2.51x | 7.1% |
| `allocator` | 544.5 | 0.98x | 2.28x | 5.5% |
| `serialization` | 542.4 | 1.02x | 3.10x | 6.7% |
| (`tasks`) | 267.3 | 1.01x | 1.66x | 21.5% |
| Geometric mean | | 1.03x | 3.33x | |
| Clean build, seconds | 66.6 | 53.7 | 27.2 | |

The noise column is the largest of the three builds': `maps`' comes from the `-O1` runs and
`tasks`' from the `-O0` runs. Every kernel gives the same answer in all six runs, `math`'s number
to the last bit.

What this says:

- **The reference is really `-O3`.** Unreal's Development settings pass `/Ox`, which clang-cl
  turns into `-O3`. The label `llvm-O2` stays, as the name of "what Unreal ships with LLVM".
- **`-O1` is within 3% of it overall**, and `maps` and `tasks` are inside their noise. `-O1` in
  clang-cl still inlines, and inlining through thin template layers is what this code needs. So
  neither benchmark tells `-O1` from `-O2`, and the plan's check that the workload does is
  replaced by the one that both pass: every kernel separates `-O0` from the reference by more
  than its noise.
- **`-O0` is 3.3 times slower**, and `math` 14.8 times: its vector and matrix types are small
  functions all the way down, and at `-O0` each is a real call with its values in memory. This is
  the gap between our debug level and our fast level, and inlining plus keeping values in
  registers is what closes most of it.
- `tasks` took about half as long as in the run above (267 ms against 520 ms) with nothing
  changed but the hour, so a threaded kernel's time depends on what else the machine is doing and
  is only compared within one sitting.

To repeat it, add `AdditionalCompilerArguments = "/clang:-O1";` to the copied
`UeCoreBench.Target.cs` and build clean. UBT puts the string last on every command line, after
the shared response file that holds `/Ox`, so it wins; `clang-cl -###` on a response file shows
the level that reaches the compiler. After restoring the file, update its timestamp, or UBT
reuses the rules it compiled from the edited one.

## `data` on Windows: MSVC against clang-cl, and LLVM's levels

`data` after `interpret` was dropped, built by clang-cl 20.1.8 at `/O2`, `-O1` and `-O0` and by
MSVC 14.52 (cl 19.52) at `/O2`, two runs each in one sitting on 2026-12-21. The machine is a
desktop: AMD Ryzen 9 5900X, 12 cores, 64 GB, Windows 11. This is the recorded baseline for
`data`.

| Kernel | clang-cl `/O2`, ms | MSVC `/O2` | `-O1` | `-O0` | Noise |
|---|---|---|---|---|---|
| (`transform`) | 349.3 | 1.00x | 3.75x | 13.47x | 3.3% |
| (`integrate`) | 588.8 | 1.25x | 1.00x | 3.26x | 0.6% |
| (`cull`) | 517.3 | 1.08x | 0.99x | 1.70x | 0.8% |
| (`blend`) | 2041.3 | 1.02x | 1.00x | 2.71x | 0.7% |
| `transform.simd` | 341.5 | 1.02x | 1.05x | 14.11x | 1.1% |
| `integrate.simd` | 148.3 | 1.02x | 1.00x | 16.89x | 1.2% |
| `cull.simd` | 104.7 | 1.10x | 1.02x | 9.68x | 0.3% |
| `blend.simd` | 552.4 | 1.00x | 1.00x | 7.15x | 0.8% |
| (`bits`) | 366.3 | 1.92x | 1.83x | 5.42x | 0.5% |
| `bits.simd` | 371.9 | 1.23x | 0.91x | 3.18x | 0.3% |
| `sort` | 249.0 | 1.05x | 1.05x | 2.22x | 2.9% |
| `hash` | 354.9 | 1.02x | 0.99x | 1.98x | 1.7% |
| `sweep` | 457.8 | 1.08x | 1.05x | 1.73x | 0.9% |
| `tokenize` | 395.6 | 0.98x | 0.98x | 1.79x | 0.5% |
| Geometric mean, counted kernels | | 1.05x | 1.00x | 4.47x | |
| Geometric mean, all kernels | | 1.11x | 1.15x | 4.32x | |

All four builds give the expected checksum on every kernel, and the source built with MSVC as
written.

What this says:

- **MSVC is 1.05 times clang-cl on the counted kernels**, and its slowest counted kernel is
  `bits.simd` at 1.23 times. On `ue-core` it is 1.03 times.
- **Every kernel separates `-O0` from `-O2` by more than its noise**, the check
  [decided on](#decision-the-benchmarks-are-checked-at--o0-against--o2). `-O0` is 4.5 times slower overall and 7 to 17 times on the kernels written with
  intrinsics.
- **`-O1` is the same speed as `-O2` on the counted kernels**, as on Linux. The plain
  `transform` loop is 3.75 times slower at `-O1`, where it is not vectorized; MSVC vectorizes it
  (1.00 times) but not plain `bits` (1.92 times).
- **The machine must be quiet.** These numbers are a second sitting. The first, an hour
  earlier, ran while Windows Update was scanning and installing: noise was up to 14% and MSVC
  read 1.09 times. With the machine at about 2% load, noise is 0.3% to 3.3%. Before a run, check
  that total CPU load is a few percent and that no update is in progress.

The builds:

```
clang-cl /O2 -msse4.2 -mpopcnt /clang:-ffp-contract=off /GR- /EHs-c- data_bench.cpp
cl /O2 /fp:precise /GR- /EHs-c- data_bench.cpp
```

`/clang:-O1` or `/clang:-O0` last gives the other levels. clang-cl ignores a bare
`-ffp-contract=off` with a warning, so it goes through `/clang:`. MSVC needs no flag for the
`.simd` kernels.

## What LLVM's own levels show on `data`, first look on Linux

`data` built by clang 20.1.8 for Linux at three levels, two runs each, on a 4-core Xeon virtual
machine on 2026-12-18. These are a first look from a shared machine, not the recorded baseline:
that is the Windows run above.

| Kernel | `-O2`, ms | `-O1` | `-O0` | Noise |
|---|---|---|---|---|
| (`transform`) | 400.3 | 3.77x | 10.26x | 1.6% |
| (`integrate`) | 380.4 | 1.70x | 4.98x | 3.2% |
| (`cull`) | 435.2 | 1.21x | 2.15x | 0.6% |
| (`blend`) | 313.7 | 3.32x | 13.11x | 3.0% |
| `transform.simd` | 410.0 | 1.00x | 7.76x | 0.6% |
| `integrate.simd` | 180.7 | 1.00x | 8.84x | 6.3% |
| `cull.simd` | 108.0 | 1.12x | 5.90x | 8.8% |
| `blend.simd` | 372.1 | 0.89x | 6.69x | 19.5% |
| (`bits`) | 379.9 | 2.02x | 4.01x | 1.7% |
| `bits.simd` | 384.1 | 0.93x | 2.46x | 3.1% |
| `sort` | 361.8 | 1.04x | 1.41x | 23.8% |
| `hash` | 443.6 | 1.01x | 1.57x | 3.1% |
| `sweep` | 546.9 | 0.98x | 1.65x | 0.5% |
| `tokenize` | 422.5 | 0.95x | 1.76x | 3.1% |
| `interpret` | 437.1 | 1.00x | 1.05x | 1.2% |
| Geometric mean, counted kernels | | 0.99x | 2.92x | |
| Geometric mean, all kernels | | 1.29x | 3.64x | |

What this says:

- **`-O1` and `-O2` are the same speed on the counted kernels.** The whole difference between
  them on this program is auto-vectorization of the plain loops. So this program cannot tell
  `-O1` from `-O2`, and the useful check of a kernel is that it separates `-O0` from `-O2`.
- **`-O0` is 2.9 times slower**, and up to 8.8 times on code written with intrinsics, where every
  value is stored to memory and loaded back between one intrinsic and the next. Keeping values in
  registers and inlining small functions is what the target asks of our backend here; a loop
  vectorizer is not needed to meet it.
- `interpret`, a small register machine run through a `switch`, barely changed with the level
  (its registers live in an array in memory either way), so it said little. It was dropped from
  the program on 2026-12-21; its row above stays as the record of this run.
- `sort` and `blend.simd` were noisy on this machine and need a quiet one before their numbers
  mean anything.

## Our backend, first look on Linux

`tools/backend/data_bench_linux.py` runs `data` as each backend makes it under the object runner, on any
Linux machine, in under a minute, and with `--program vector` the other. On 2026-12-23 our unoptimized code took 5.9 times as long as LLVM `-O2`'s
on the counted kernels. [optimizer.md](optimizer.md#where-the-time-goes) has the table and what it says.
With `--ucc-frontend` our backend gets the module that our own frontend writes. Use it before a change is called measured: the two
modules differ, and what a build runs is ours.

On `vector` our optimized code took 1.25 times as long as LLVM `-O2`'s on 2026-12-23, and 1.03 on 2026-12-24 once
shuffles, blends, casts and the registers of vectors were gone over (a 4-core cloud machine; geometric mean).

The tool compiles with `-fno-strict-aliasing`, as clang-cl does unless it is told not to, so neither side may think that a
`float` and an `int` are never in the same place. (Until 2026-12-24 it did not, and LLVM kept a few loads out of loops for it.)

A loop's time can change by a fifth with where in a cache line it happens to be, for LLVM's code and for ours. So the
tool moves the code by 16 bytes from round to round and takes the mean of the places: compare with `--rounds 4`, or a multiple.

## Our backend on Windows

Our optimized code (`main` at bc05b295) against clang-cl 20.1.8, 16 runs of each in turn on 2026-12-25, on the laptop of the
[`ue-core` table](#ue-core-msvc-against-clang-cl). Below 1 ours is faster. After each ratio, twice its standard error. All answers are the same.

| `ue-core` | clang-cl, ms | Ours |
|---|---|---|
| `arrays` | 477.8 | 0.872x ±0.003 |
| `maps` | 482.5 | 1.037x ±0.012 |
| `strings` | 512.2 | 1.039x ±0.009 |
| `math` | 519.6 | 1.016x ±0.009 |
| `calls` | 529.8 | 1.039x ±0.007 |
| `allocator` | 517.8 | 1.001x ±0.006 |
| `serialization` | 524.6 | 1.034x ±0.007 |
| (`tasks`) | 245.3 | 1.023x ±0.011 |
| Geometric mean | | 1.004x |

| `data` | clang-cl, ms | Ours |
|---|---|---|
| (`transform`) | 358.7 | 1.011x ±0.028 |
| (`integrate`) | 601.8 | 1.017x ±0.009 |
| (`cull`) | 430.9 | 1.034x ±0.009 |
| (`blend`) | 916.2 | 1.003x ±0.008 |
| `transform.simd` | 386.8 | 0.962x ±0.034 |
| `integrate.simd` | 176.0 | 0.988x ±0.035 |
| `cull.simd` | 102.8 | 1.000x ±0.015 |
| `blend.simd` | 304.3 | 1.019x ±0.038 |
| (`bits`) | 331.7 | 1.011x ±0.015 |
| `bits.simd` | 333.0 | 1.016x ±0.013 |
| `sort` | 379.1 | 1.010x ±0.010 |
| `hash` | 417.6 | 0.980x ±0.015 |
| `sweep` | 602.6 | 0.895x ±0.012 |
| `tokenize` | 500.6 | 1.031x ±0.012 |
| Geometric mean, counted kernels | | 0.988x |

| `vector` | clang-cl, ms | Ours |
|---|---|---|
| `quats` | 275.3 | 1.003x ±0.008 |
| `rotate` | 294.8 | 1.012x ±0.020 |
| `compose` | 314.9 | 1.003x ±0.011 |
| `inverse` | 295.0 | 0.996x ±0.017 |
| `skin` | 223.6 | 0.912x ±0.014 |
| `boxes` | 308.3 | 0.981x ±0.011 |
| `angles` | 289.0 | 1.008x ±0.015 |
| `colors` | 299.7 | 0.929x ±0.008 |
| `text` | 302.3 | 0.955x ±0.006 |
| `groups` | 305.3 | 0.980x ±0.010 |
| `halves` | 292.2 | 0.970x ±0.011 |
| `narrow` | 297.7 | 0.992x ±0.011 |
| `moves` | 334.8 | 0.963x ±0.009 |
| Geometric mean | | 0.977x |

What this says:

- **The target is met by each program's mean and not by every kernel.** Over 1.01 by more than their error are `maps`,
  `strings`, `calls`, `serialization` and `tasks`, by 2 to 4%, and `tokenize`.
- **Where the code happens to be is worth as much as what is left.** With functions and loops at 32 bytes instead of 16,
  `calls` takes 2.6% less time and `strings` 4.4% more; at 64 bytes `serialization` takes 1.9% less and `allocator` 1.1% more. No setting is
  better for all, so they stay at 16. (16 runs of each against each other.)
- **`tokenize` is not settled.** The same program was at 1.031 in this sitting and at 1.011 in the next.
- Three files of Core had to be compiled with two warnings off, or clang-cl would have made them (#1846).

What could still be done is listed in #1598.
