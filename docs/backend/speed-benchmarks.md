# Speed benchmarks: the code-quality target

Our backend may make code that runs slower than LLVM's, in exchange for compiling it much faster.
This page says how much slower is allowed, on what, and how it is measured.

## The target

On each benchmark program below, built by our backend at its fast level:

1. the geometric mean of the kernels' times is at most **1.25 times** that of the same program
   from LLVM `-O2`, and
2. no single counted kernel takes more than **2 times** as long, and
3. a kernel that uses threads, which is kept out of the mean, is within 1.25 times by itself.

The figures are starting ones: they let the first cutover ship with a small optimizer. At its
debug level our backend should be no slower than LLVM `-O0`.

Every kernel must also compute the same answer in every build: a kernel prints a checksum of what
it wrote, and a different checksum fails the comparison before any time is looked at.

## The programs

Two standalone programs, with no map, project, GPU or editor session. The checks the editor
already passes cannot set this target: start-up and the automation tests take the same time at
`-O1` and `-O2`, and an empty level ticks 10% slower at `-O1`.

| Program | What it is | State |
|---|---|---|
| `data` | Plain C++ with no Unreal and no C++ library, written the data-oriented way: flat arrays, structure-of-arrays, 32-bit indices, functions that take a batch | `tests/bench/data_bench.cpp` |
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
| `interpret` | a small register machine run through a `switch` |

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

`run` runs the program twice and keeps `results/<build>/run-<n>.json`: each kernel's checksum and
the time of every repetition. `compare` prints each kernel against the reference, the noise (how
far apart a kernel's two runs are) and the verdicts, and exits with 1 if one fails. It reads only
the recorded files, so they can be compared again on any machine. The builds to compare are stock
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
overall, so a bar of 1.25 times leaves room that neither of them uses. The program built and
linked with both compilers as written; only the kernels' sizes were set on this run.

## What LLVM's own levels show on `data`

`data` built by clang 20.1.8 for Linux at three levels, two runs each, on a 4-core Xeon virtual
machine on 2026-12-18. These are a first look from a shared machine, not the recorded baseline:
that comes from a quiet Windows machine, with MSVC beside it.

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
- `interpret` barely changes with the level (its registers live in an array in memory either
  way), so it says little as it stands. It is to be rewritten or dropped.
- `sort` and `blend.simd` were noisy on this machine and need a quiet one before their numbers
  mean anything.

## Not measured yet

- `data` on Windows, with MSVC beside LLVM.
- `ue-core` at LLVM `-O0` and `-O1`. Unreal code leans on inlining through many thin template
  layers, so `-O1` and `-O2` may well differ there where they do not on `data`.
- Our backend, which does not write objects yet.
