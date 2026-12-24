# What the backend is handed: a census of our IR, and what LLVM costs on it

Stage 0 of the plan for our own backend asks two questions before any backend code is written.
What exactly does our frontend write, so that later stages hold no surprise in kind? And how long
does LLVM take on it at each optimization level, so that our target has a baseline? This page
answers both from every module of the UE compile suite, and adds the measurements asked for to
judge Unreal-specific speed-ups. It reports numbers; the plan decides what they mean.

Everything below the summary is written by `tools/backend/ir_census.py report`. The numbers are in
[`data/ir-census.json`](data/ir-census.json), the 5,000 most common instruction shapes in
[`data/ir-census-shapes.tsv`](data/ir-census-shapes.tsv), and each timed module's times in
[`data/llvm-baselines.tsv`](data/llvm-baselines.tsv).

## What was run

- **Input.** The UE compile suite: the 23,080 C++ and C compiles of a non-unity editor build of
  UE 5.8.4, in 965 module groups (docs/developing-on-linux.md). Our frontend at `79e999a` wrote a
  module for every one, without debug information, as the benchmark builds run.
- **Census.** Every module was counted as it was written: 34.4 GB of IR text, 20.9 million
  functions, 64.7 million basic blocks and 389.4 million instructions.
- **LLVM times.** clang 20.1.8 (the LLVM our package ships) compiled every module of 129 of the
  groups, one group in eight chosen by a hash of its name: 3,587 modules holding 13.3% of the
  suite's instructions. It ran with the build's flags (`tools/bench/full_build.py`) at `-O0`,
  `-O1` and `-O2`, and once more only reading the text and writing bitcode. Whole groups were
  timed so that their objects could be compared as a link would see them.
- **Debug information.** 180 compiles, one in 128, were run again with debug information on, to
  count debug metadata and to find the file each function's definition is in.
- **Machine.** A cloud machine with 4 cores of a 2.1 GHz Xeon and 15 GB of memory, four jobs at a
  time. Times are CPU seconds of the clang process, so they do not depend on the other jobs, but
  they are this machine's: compare levels with each other, not with times from a desktop.

```sh
python3 tools/backend/ir_census.py suite --work /tmp/compile-suite --windows-root /tmp/compile-suite/root \
    --ucc-frontend build/release/bin/ucc-frontend --clang /opt/llvm20/bin/clang --out /tmp/census
python3 tools/backend/ir_census.py origin --work /tmp/compile-suite --windows-root /tmp/compile-suite/root \
    --ucc-frontend build/release/bin/ucc-frontend --out /tmp/census
python3 tools/backend/ir_census.py report /tmp/census --md tables.md --data docs/backend/data
```

The whole run takes about two and a half hours on that machine. `ir_census.py modules` counts any
LLVM IR text, so the same tables can be made for clang's modules or for `tests/ir/cases`.

## Summary

### LLVM's time

| | CPU s on the timed modules | against `-O2` | whole suite, estimated |
|---|---:|---:|---:|
| read and verify the text, write bitcode | 210 | 0.10x | 1,581 |
| `-O0` | 559 | 0.26x | 4,198 |
| `-O1` | 1,865 | 0.86x | 14,011 |
| `-O2`, what the build uses | 2,156 | 1.00x | 16,200 |

- **`-O0` is 3.9 times cheaper than `-O2`, and `-O1` is hardly cheaper at all.** LLVM at `-O2`
  handles 24,000 of our instructions a CPU second, and at `-O0` 93,000.
- **Reading the text is 10% of `-O2` and 38% of `-O0`.** A backend that reads LLVM IR text with
  LLVM's own reader could not be more than 10 times faster than `-O2` whatever it did next. Our
  reader has to be several times faster than LLVM's, or the frontend has to hand over IR directly,
  for a 10 to 20 times target to hold.
- **Large modules gain less from `-O0`.** `-O2` costs 1.8 times `-O0` on modules under 1,000
  instructions and 4.5 times on modules of 50,000 to 200,000, which are 6% of the modules and 39%
  of the `-O2` time.
- **Objects.** `-O0` objects are 2.5 times the size of `-O2` objects (1,919 MB against 763 MB for
  the timed modules).
- Five of the 3,592 timed modules are left out: LLVM cannot select `llvm.x86.tpause` for them
  with the build's flags (issue 624).

### What the backend must read

- **57 opcodes appear.** Eight never do: `landingpad`, `resume`, `indirectbr`, `callbr`,
  `va_arg`, `freeze`, `frem` and `addrspacecast`.
- **Memory traffic dominates.** Loads, stores and stack slots are 47.0% of instructions, calls
  and invokes 17.2%, branches and returns 12.9%, address arithmetic 10.9%. All arithmetic,
  comparisons and casts together are 9.0%. Only 0.5% of instructions are `phi` or `select`: the
  frontend keeps every variable in a stack slot.
- **Address arithmetic is one shape.** 97.9% of `getelementptr` are a byte offset from a pointer
  (`getelementptr inbounds i8`), and 95.9% of all have a constant offset. There are no constant
  expressions as instruction operands, and no metadata on instructions without debug information.
- **Functions are small.** 87% have under 32 instructions and 66% have one basic block. The
  largest has 82,837 instructions; 94 have 16,384 or more. 85% have three stack slots or fewer.
- **Types.** `i1`, `i8`, `i16`, `i32`, `i64`, `float`, `double` and `ptr` carry nearly
  everything. Bit-fields bring 37 other integer widths (`i24`, `i20` and `i12` are 0.1% of mentions each);
  `i128` is mentioned 30 times. Eighteen vector types appear, none wider than 128 bits apart from the masks of
  `shufflevector`, led by `<2 x double>` and `<4 x float>`.
- **113 intrinsics are called:** 45 generic and 68 x86. Four are nearly all of the calls:
  `llvm.memcpy` (2.7 million), `llvm.debugtrap` (1.2 million), `llvm.memset` (445,000) and
  `llvm.threadlocal.address` (181,000). No other is called 10,000 times.
- **Calls.** 77.9% are direct calls, 14.4% invokes and 6.8% calls of intrinsics; 1.4% are indirect. Only the default
  calling convention is used. Arguments carry `sret`, `zeroext` and `align`, and nothing else
  but 32 `noundef`. `musttail` appears only in thunks (3,276).
- **Exceptions.** Every invoke unwinds to a cleanup or catch pad of the Windows model; the only
  operand bundle is `funclet`. There are 4.9 million cleanup pads and 878 catch switches.
  `__CxxFrameHandler3` is the personality of all but 22 functions, which use
  `__C_specific_handler`.
- **Atomics.** 119,000 instructions, every one `seq_cst` except loads and stores:
  `atomicrmw` (`add`, `xchg`, `or`, `sub`, `and`, `xor`), `cmpxchg` and `fence`.
- **Inline assembly** is in 20,701 calls, and all but 548 are one `nop` (from `__nop`, beside each
  `llvm.debugtrap`). The rest are `cpuid`, `xgetbv` and two empty barriers.
- **Functions and data.** Linkage is `linkonce_odr`, `internal`, `external` or `weak_odr`; every
  COMDAT is `any`. Global variables hold 435 MB, of which 397 MB is constant, and carry 66.7
  million addresses (relocations). Their only constant expressions are differences of two
  addresses truncated (`trunc (sub (ptrtoint, ptrtoint))`), in 252 modules. Three section names
  are written: `.xdata`, `.CRT$XDU` and `llvm.metadata`.
- **With debug information** a module is 44 MB of text on average, 30 times its size without.
  The metadata is 13 node kinds, and locals are described by `llvm.dbg.declare` only.

### Measures for Unreal-specific speed-ups

Each bears on an entry `docs/speed-decisions.md` expects for the backend, named in brackets.

- **Copies of inline functions** (each unique function compiled once per build). Inline
  functions are 83.9% of all instructions. Compiling each once per module group would leave
  42.2% of them, and once per build 26.0%. That is 62% of all the suite's instructions that are
  repeats of a function compiled elsewhere in the build. Counting by name and by name and
  body differ by 42 functions in 4.3 million, so the name is a sound key here. The repeats are
  concentrated: 4,569 names, each defined in 512 or more modules, are 45% of all inline
  instructions.
- **Functions from shared-PCH headers** (machine code stored with the shared PCH image). In the
  180-compile sample, 57.6% of instructions are in functions defined in a header the compile's
  shared PCH reads, 19.5% in other headers, 11.7% in the compile's own source, and 10.7% in
  functions the compiler makes, which have no location.
- **Cold code** (cold code compiled without optimization). Exception cleanup, from a
  `cleanuppad` to its `cleanupret`, is 7.7% of instructions, and invokes are another 2.5%.
  Blocks that stop in the debugger, the failing side of `check` and `ensure`, are 0.9%.
  Start-up functions are 0.6%, and blocks that end in `unreachable` under 0.1%.
- **UHT files** (a fast path for UHT-generated files). The suite's 1,548 `.gen.cpp` compiles
  are 0.7% of instructions and 0.9% of LLVM's `-O2` time. They hold 3.6% of constant data bytes
  and 5.5% of global definitions. In this build most generated code is compiled inside the
  class's own `.cpp`; by the file a definition is in, UHT code is 0.6% of instructions.
- **What the linker throws away.** In the `-O2` objects of 127 whole groups, 97.9% of section
  bytes are in COMDAT sections, and 36.4% of those bytes are copies the group's link discards
  (50.0% at `-O0`). The median group discards 29%.

### Limits of these numbers

- The suite is the non-unity build. A unity build has fewer, larger modules and fewer copies of
  each inline function, so its shares of repeated work are lower.
- LLVM was timed on one group in eight. The whole-suite figures scale by instruction count.
- The "modules" column of tables made from shapes is a lower bound, marked "at least".
- The count of start-up functions comes from a second run over one module in 16, because the
  whole run missed one kind of them.
- Counts are of the text. A cleanup pad that branches to other blocks is counted to its first
  `cleanupret` in the text.
- Not here: editor start-up and frame time at each level, the other baseline stage 0 names.
  That needs full editor builds on a desktop machine.

# The tables

## What was counted

|  |  |
|---|---:|
| compiles in the suite | 23,080 |
| modules counted | 23,080 |
| compiles with no module (the frontend stopped or ran out of time) | 0 |
| modules with something left out (a `; not generated` line) | 32 |
| IR text | 34.4 GB |
| functions defined | 20,863,359 |
| basic blocks | 64,650,011 |
| instructions | 389,362,390 |
| distinct shapes (lines with names and values taken out) | 75,305 |
| largest function, in instructions | 82,837 |

## Instructions

Every opcode in the suite's modules. 57 opcodes appear.

| opcode | count | share | modules (at least) |
|---|---:|---:|---:|
| `load` | 85,084,115 | 21.9% | 22,913 |
| `call` | 57,181,562 | 14.7% | 22,795 |
| `store` | 51,203,217 | 13.2% | 22,984 |
| `alloca` | 46,798,214 | 12.0% | 22,983 |
| `getelementptr` | 42,323,675 | 10.9% | 22,841 |
| `br` | 27,873,030 | 7.2% | 22,945 |
| `ret` | 22,052,306 | 5.7% | 22,983 |
| `invoke` | 9,599,578 | 2.5% | 19,729 |
| `icmp` | 9,106,180 | 2.3% | 22,717 |
| `xor` | 5,528,447 | 1.4% | 22,727 |
| `zext` | 5,182,452 | 1.3% | 21,833 |
| `cleanuppad` | 4,932,945 | 1.3% | 20,455 |
| `cleanupret` | 4,932,945 | 1.3% | 20,455 |
| `sext` | 3,258,426 | 0.8% | 22,286 |
| `trunc` | 3,115,957 | 0.8% | 20,359 |
| `mul` | 2,069,117 | 0.5% | 22,116 |
| `phi` | 1,994,174 | 0.5% | 19,482 |
| `add` | 1,327,973 | 0.3% | 18,767 |
| `sub` | 1,046,159 | 0.3% | 19,122 |
| `and` | 1,039,222 | 0.3% | 21,646 |
| `or` | 469,103 | 0.1% | 20,897 |
| `shl` | 449,383 | 0.1% | 15,107 |
| `lshr` | 292,294 | 0.1% | 10,138 |
| `sitofp` | 278,490 | 0.1% | 17,820 |
| `ptrtoint` | 269,554 | 0.1% | 17,487 |
| `fpext` | 252,141 | 0.1% | 19,264 |
| `fmul` | 197,351 | 0.1% | 4,241 |
| `fcmp` | 162,795 | <0.1% | 4,656 |
| `sdiv` | 150,596 | <0.1% | 12,467 |
| `fsub` | 120,770 | <0.1% | 4,506 |
| `fadd` | 115,190 | <0.1% | 4,306 |
| `unreachable` | 114,259 | <0.1% | 17,095 |
| `udiv` | 103,238 | <0.1% | 18,464 |
| `switch` | 76,407 | <0.1% | 20,958 |
| `fneg` | 70,844 | <0.1% | 17,263 |
| `extractvalue` | 56,698 | <0.1% | 5,314 |
| `atomicrmw` | 56,260 | <0.1% | 15,828 |
| `fence` | 54,307 | <0.1% | 20,581 |
| `ashr` | 53,837 | <0.1% | 16,001 |
| `fdiv` | 51,933 | <0.1% | 2,781 |
| `fptrunc` | 49,638 | <0.1% | 7,273 |
| `select` | 45,731 | <0.1% | 7,475 |
| `srem` | 45,719 | <0.1% | 11,308 |
| `insertelement` | 40,007 | <0.1% | 3,960 |
| `inttoptr` | 33,741 | <0.1% | 13,249 |
| `fptosi` | 25,668 | <0.1% | 3,085 |
| `uitofp` | 16,367 | <0.1% | 1,074 |
| `bitcast` | 15,956 | <0.1% | 1,247 |
| `shufflevector` | 14,742 | <0.1% | 2,338 |
| `urem` | 9,107 | <0.1% | 4,242 |
| `fptoui` | 8,625 | <0.1% | 2,138 |
| `cmpxchg` | 8,504 | <0.1% | 5,302 |
| `extractelement` | 987 | <0.001% | 740 |
| `catchpad` | 929 | <0.001% | 148 |
| `catchswitch` | 878 | <0.001% | 95 |
| `catchret` | 703 | <0.001% | 118 |
| `insertvalue` | 207 | <0.001% | 22 |

By kind:

| kind | count | share |
|---|---:|---:|
| loads, stores and stack slots | 183,085,546 | 47.0% |
| calls and invokes | 66,781,140 | 17.2% |
| branches, switches and returns | 50,116,002 | 12.9% |
| address arithmetic | 42,323,675 | 10.9% |
| integer and floating-point arithmetic | 13,140,283 | 3.4% |
| casts | 12,507,015 | 3.2% |
| exception pads | 9,868,400 | 2.5% |
| comparisons | 9,268,975 | 2.4% |
| phi and select | 2,039,905 | 0.5% |
| atomics | 119,071 | <0.1% |
| vector and aggregate elements | 112,641 | <0.1% |

### Keywords on each opcode

Every bare word on an instruction's line, by opcode: flags, predicates, attributes, orderings and constant keywords. A word the backend has no meaning for would show here.

| opcode | words and how many lines have each |
|---|---|
| `load` | `align` 85,084,077, `atomic` 282,399, `unordered` 257,570, `volatile` 69,119, `acquire` 19,097, `seq_cst` 5,732 |
| `call` | `align` 5,533,570, `zeroext` 4,923,717, `false` 3,461,264, `null` 368,186, `true` 183,142, `noundef` 115,656, `nonnull` 115,656, `asm` 20,701, `sideeffect` 20,626, `fpsr` 20,626, `flags` 20,626, `dirflag` 20,626, `tail` 19,232, `musttail` 3,276, `dx` 84, `cx` 84, `ax` 84, `bx` 74, `r` 10, `xchgq` 9, `q` 9, `cpuid` 9 |
| `store` | `align` 51,203,179, `null` 1,161,472, `volatile` 14,043, `atomic` 6,139, `release` 6,129, `zeroinitializer` 71, `false` 18, `seq_cst` 10 |
| `alloca` | `align` 46,798,214 |
| `getelementptr` | `inbounds` 42,300,395, `null` 42,447 |
| `br` | `false` 624,463, `true` 14,863 |
| `ret` | `false` 538,798, `true` 409,648, `null` 258,336 |
| `invoke` | `align` 1,352,520, `zeroext` 1,205,598, `null` 140,854, `true` 118,105, `false` 77,935, `noundef` 17,752, `nonnull` 17,752, `returns_twice` 3 |
| `icmp` | `ne` 4,964,203, `eq` 1,920,410, `null` 1,819,510, `slt` 743,671, `sgt` 464,984, `sge` 343,894, `ult` 179,474, `ule` 163,042, `ugt` 131,742, `uge` 106,534, `sle` 88,226 |
| `xor` | `true` 5,392,285, `false` 28,641, `splat` 1,040 |
| `zext` | `false` 470,133, `true` 356,918 |
| `cleanuppad` | `within` 4,932,945, `none` 4,932,775 |
| `cleanupret` | `unwind` 4,932,945, `from` 4,932,945, `caller` 2,524,016 |
| `mul` | `nsw` 121,663 |
| `phi` | `false` 798,434, `true` 718,985, `null` 60,663 |
| `add` | `nsw` 949,757 |
| `sub` | `nsw` 688,810 |
| `ptrtoint` | `null` 9,067 |
| `fcmp` | `olt` 53,454, `ogt` 40,837, `oeq` 25,950, `ole` 18,437, `une` 12,644, `oge` 11,327, `uno` 145, `uge` 1 |
| `sdiv` | `exact` 54,017 |
| `extractvalue` | `zeroinitializer` 2,576 |
| `atomicrmw` | `seq_cst` 56,260, `align` 56,260, `add` 37,587, `xchg` 14,551, `or` 2,266, `sub` 1,015, `and` 827, `xor` 14 |
| `fence` | `seq_cst` 54,307 |
| `select` | `null` 37,733, `zeroinitializer` 103 |
| `insertelement` | `zeroinitializer` 14,228 |
| `uitofp` | `false` 85, `true` 35 |
| `shufflevector` | `zeroinitializer` 83, `poison` 10 |
| `cmpxchg` | `seq_cst` 8,504, `align` 8,504, `volatile` 7,908 |
| `catchpad` | `within` 929, `null` 828 |
| `catchswitch` | `within` 878, `unwind` 878, `none` 874, `caller` 326 |
| `catchret` | `from` 703 |
| `insertvalue` | `zeroinitializer` 104 |

### Loads and stores

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `load ptr, align 8` | 59,580,085 | 43.7% | 22,913 |
| `store ptr, align 8` | 33,184,410 | 24.3% | 22,984 |
| `load i32, align 4` | 17,140,503 | 12.6% | 22,785 |
| `store i32, align 4` | 11,123,180 | 8.2% | 22,747 |
| `store i8, align 1` | 3,312,189 | 2.4% | 22,425 |
| `load i8, align 1` | 2,940,669 | 2.2% | 22,649 |
| `load i64, align 8` | 2,356,527 | 1.7% | 21,376 |
| `store i64, align 8` | 1,565,666 | 1.1% | 22,585 |
| `load double, align 8` | 911,393 | 0.7% | 18,748 |
| `load float, align 4` | 877,722 | 0.6% | 12,890 |
| `store float, align 4` | 733,774 | 0.5% | 13,164 |
| `store double, align 8` | 631,139 | 0.5% | 18,772 |
| `load i16, align 2` | 272,520 | 0.2% | 16,239 |
| `store i16, align 2` | 264,443 | 0.2% | 17,146 |
| `load atomic i32, align 4` | 260,640 | 0.2% | 11,499 |
| `store { ptr, i32 }, align 8` | 142,106 | 0.1% | 2,913 |
| `load i16, align 1` | 141,720 | 0.1% | 9,281 |
| `load i24, align 1` | 140,930 | 0.1% | 8,968 |
| `load { ptr, i32 }, align 8` | 128,492 | 0.1% | 2,876 |
| `load <2 x double>, align 1` | 114,965 | 0.1% | 3,615 |
| `store <2 x double>, align 1` | 99,282 | 0.1% | 4,460 |
| `load <4 x float>, align 1` | 79,616 | 0.1% | 3,773 |
| `store <4 x float>, align 1` | 61,332 | <0.1% | 3,852 |
| `load i64, align 4` | 52,132 | <0.1% | 5,471 |
| `load volatile i64, align 8` | 31,981 | <0.1% | 20,068 |
| `store i64, align 4` | 24,355 | <0.1% | 5,585 |
| `store i16, align 1` | 18,827 | <0.1% | 9,131 |
| `store i24, align 1` | 16,961 | <0.1% | 8,919 |
| `load volatile i32, align 4` | 16,606 | <0.1% | 13,643 |
| `load atomic volatile float, align 4` | 7,641 | <0.1% | 4 |
| `load atomic volatile double, align 8` | 7,639 | <0.1% | 3 |
| `load <2 x i64>, align 1` | 6,018 | <0.1% | 207 |
| `store <2 x i64>, align 1` | 5,494 | <0.1% | 1,053 |
| `store volatile i64, align 8` | 4,132 | <0.1% | 1,414 |
| `store volatile i32, align 4` | 3,530 | <0.1% | 1,346 |
| `load i64, align 1` | 3,186 | <0.1% | 1,168 |
| `load i32, align 1` | 2,876 | <0.1% | 1,239 |
| `load atomic i64, align 8` | 2,648 | <0.1% | 2,638 |
| `store atomic volatile double, align 8` | 2,579 | <0.1% | 1 |
| `store atomic volatile float, align 4` | 2,569 | <0.1% | 2 |
| (40 more, in the data file) | 14,855 | <0.1% |  |

### What is stored

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| a value | 46,184,302 | 90.2% | 22,984 |
| a constant | 3,814,797 | 7.5% | 22,349 |
| a global's address or other constant expression | 1,204,118 | 2.4% | 19,983 |

### Stack slots

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `alloca ptr, align 8` | 28,405,368 | 60.7% | 22,983 |
| `alloca i32, align 4` | 6,344,340 | 13.6% | 22,722 |
| `alloca [N x i8], align 8` | 5,652,071 | 12.1% | 22,628 |
| `alloca [N x i8], align 4` | 2,159,076 | 4.6% | 22,317 |
| `alloca i8, align 1` | 1,106,989 | 2.4% | 22,370 |
| `alloca i64, align 8` | 1,054,708 | 2.3% | 22,529 |
| `alloca [N x i8], align 1` | 841,722 | 1.8% | 20,395 |
| `alloca [N x i8], align 16` | 331,187 | 0.7% | 8,678 |
| `alloca double, align 8` | 321,420 | 0.7% | 18,662 |
| `alloca float, align 4` | 304,930 | 0.7% | 12,570 |
| `alloca i16, align 2` | 87,282 | 0.2% | 15,969 |
| `alloca <2 x double>, align 1` | 51,547 | 0.1% | 3,759 |
| `alloca <4 x float>, align 1` | 47,618 | 0.1% | 3,852 |
| `alloca [N x i8], align 2` | 44,559 | 0.1% | 2,113 |
| `alloca [N x i32], align 4` | 26,265 | 0.1% | 18,809 |
| `alloca [N x [N x i8]], align 8` | 7,157 | <0.1% | 2,608 |
| `alloca <2 x i64>, align 1` | 3,260 | <0.1% | 207 |
| `alloca [N x double], align 8` | 1,609 | <0.1% | 332 |
| `alloca [N x i64], align 8` | 1,152 | <0.1% | 153 |
| `alloca [N x [N x i8]], align 4` | 1,062 | <0.1% | 276 |
| `alloca [N x float], align 4` | 1,040 | <0.1% | 190 |
| `alloca [N x ptr], align 8` | 842 | <0.1% | 409 |
| `alloca [N x i16], align 2` | 731 | <0.1% | 333 |
| `alloca i8, align 16, size not constant` | 483 | <0.1% | 106 |
| `alloca [N x [N x i8]], align 16` | 439 | <0.001% | 247 |
| `alloca [N x float], align 16` | 293 | <0.001% | 34 |
| `alloca [N x <4 x float>], align 1` | 258 | <0.001% | 25 |
| `alloca [N x i8], align 64` | 190 | <0.001% | 71 |
| `alloca [N x i32], align 16` | 98 | <0.001% | 37 |
| `alloca [N x [N x double]], align 8` | 84 | <0.001% | 34 |
| `alloca [N x i8], align 32` | 78 | <0.001% | 26 |
| `alloca [N x [N x <4 x float>]], align 1` | 75 | <0.001% | 18 |
| `alloca [N x [N x i32]], align 4` | 46 | <0.001% | 23 |
| `alloca [N x [N x [N x i8]]], align 16` | 45 | <0.001% | 15 |
| `alloca [N x i16], align 16` | 36 | <0.001% | 31 |
| `alloca <4 x i32>, align 1` | 32 | <0.001% | 32 |
| `alloca [N x [N x i8]], align 64` | 23 | <0.001% | 3 |
| `alloca [N x [N x float]], align 4` | 21 | <0.001% | 10 |
| `alloca [N x [N x [N x i8]]], align 8` | 19 | <0.001% | 7 |
| `alloca [N x [N x i8]], align 1` | 17 | <0.001% | 14 |
| (12 more, in the data file) | 42 | <0.001% |  |

### Address arithmetic

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `getelementptr inbounds i8, indices: constant` | 39,727,892 | 93.9% | 22,841 |
| `getelementptr inbounds i8, indices: variable` | 1,725,261 | 4.1% | 22,065 |
| `getelementptr inbounds ptr, indices: constant` | 846,571 | 2.0% | 20,488 |
| `getelementptr i8, indices: constant` | 19,559 | <0.1% | 3,681 |
| `getelementptr i8, indices: variable` | 3,721 | <0.1% | 97 |
| `getelementptr inbounds [N x i8], indices: variable` | 670 | <0.1% | 105 |
| `getelementptr inbounds i16, indices: constant` | 1 | <0.001% | 1 |

### Arithmetic

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `xor i1` | 5,392,376 | 41.0% | 22,727 |
| `mul i64` | 1,884,174 | 14.3% | 22,116 |
| `add nsw i32` | 911,094 | 6.9% | 18,767 |
| `sub nsw i32` | 665,220 | 5.1% | 15,885 |
| `and i8` | 458,108 | 3.5% | 9,427 |
| `and i32` | 457,410 | 3.5% | 21,646 |
| `add i32` | 241,158 | 1.8% | 17,309 |
| `or i8` | 229,054 | 1.7% | 9,427 |
| `shl i8` | 229,054 | 1.7% | 9,427 |
| `sub i64` | 192,332 | 1.5% | 19,122 |
| `sub i32` | 164,933 | 1.3% | 17,086 |
| `add i64` | 126,780 | 1.0% | 17,461 |
| `lshr i16` | 121,787 | 0.9% | 9,014 |
| `lshr i8` | 116,766 | 0.9% | 9,002 |
| `xor i32` | 115,280 | 0.9% | 10,057 |
| `mul nsw i32` | 108,313 | 0.8% | 12,094 |
| `or i32` | 107,118 | 0.8% | 20,897 |
| `fmul double` | 105,274 | 0.8% | 4,005 |
| `shl i64` | 99,194 | 0.8% | 15,107 |
| `or i64` | 95,649 | 0.7% | 15,079 |
| `fmul float` | 90,355 | 0.7% | 4,241 |
| `sdiv i32` | 86,621 | 0.7% | 11,961 |
| `shl i32` | 86,172 | 0.7% | 10,419 |
| `udiv i64` | 77,793 | 0.6% | 18,464 |
| `fsub double` | 64,955 | 0.5% | 4,063 |
| `mul i32` | 63,266 | 0.5% | 8,007 |
| `fadd double` | 61,721 | 0.5% | 4,306 |
| `fsub float` | 54,411 | 0.4% | 4,506 |
| `sdiv exact i64` | 54,017 | 0.4% | 12,467 |
| `fneg float` | 53,596 | 0.4% | 17,263 |
| `fadd float` | 51,746 | 0.4% | 3,501 |
| `and i64` | 50,060 | 0.4% | 13,739 |
| `ashr i32` | 49,071 | 0.4% | 16,001 |
| `srem i32` | 43,626 | 0.3% | 11,308 |
| `add nsw i64` | 38,663 | 0.3% | 3,636 |
| `lshr i32` | 36,474 | 0.3% | 10,138 |
| `and i16` | 35,596 | 0.3% | 9,068 |
| `and i24` | 33,922 | 0.3% | 8,919 |
| `fdiv float` | 28,016 | 0.2% | 2,781 |
| `udiv i32` | 25,445 | 0.2% | 10,298 |
| `sub nsw i64` | 23,590 | 0.2% | 3,781 |
| `fdiv double` | 22,936 | 0.2% | 2,592 |
| `xor i64` | 19,716 | 0.2% | 4,777 |
| `or i16` | 17,798 | 0.1% | 9,068 |
| `shl i16` | 17,798 | 0.1% | 9,068 |
| `fneg double` | 17,248 | 0.1% | 1,613 |
| `lshr i64` | 17,028 | 0.1% | 4,545 |
| `or i24` | 16,961 | 0.1% | 8,919 |
| `shl i24` | 16,961 | 0.1% | 8,919 |
| `mul nsw i64` | 13,350 | 0.1% | 2,500 |
| `sdiv i64` | 9,958 | 0.1% | 3,052 |
| `add i8` | 8,384 | 0.1% | 789 |
| `urem i32` | 6,507 | <0.1% | 4,242 |
| `ashr i64` | 4,766 | <0.1% | 2,896 |
| `urem i64` | 2,600 | <0.1% | 1,310 |
| `and <2 x i64>` | 2,146 | <0.1% | 1,185 |
| `srem i64` | 2,093 | <0.1% | 1,513 |
| `add i16` | 1,842 | <0.1% | 373 |
| `fadd <2 x double>` | 1,496 | <0.1% | 1,496 |
| `fmul <2 x double>` | 1,476 | <0.1% | 1,476 |
| `and i1` | 1,288 | <0.1% | 566 |
| `or i1` | 1,288 | <0.1% | 566 |
| `fsub <2 x double>` | 1,263 | <0.1% | 1,263 |
| `xor <2 x i64>` | 936 | <0.1% | 915 |
| `or <2 x i64>` | 918 | <0.1% | 917 |
| `fdiv <2 x double>` | 883 | <0.1% | 883 |
| `and i56` | 300 | <0.1% | 56 |
| `and <4 x i32>` | 284 | <0.1% | 170 |
| `fmul <4 x float>` | 246 | <0.1% | 246 |
| `fadd <4 x float>` | 227 | <0.1% | 227 |
| (29 more, in the data file) | 1,396 | <0.1% |  |

### Arithmetic with a constant operand

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `mul` | 1,911,618 | 35.6% | 22,116 |
| `add` | 998,956 | 18.6% | 18,767 |
| `sub` | 643,810 | 12.0% | 19,122 |
| `and` | 613,247 | 11.4% | 15,810 |
| `shl` | 425,372 | 7.9% | 15,107 |
| `lshr` | 271,958 | 5.1% | 10,138 |
| `sdiv` | 134,418 | 2.5% | 12,467 |
| `or` | 106,760 | 2.0% | 15,079 |
| `xor` | 88,889 | 1.7% | 10,057 |
| `ashr` | 49,120 | 0.9% | 16,001 |
| `srem` | 38,501 | 0.7% | 11,308 |
| `fmul` | 24,122 | 0.4% | 3,603 |
| `udiv` | 23,465 | 0.4% | 8,737 |
| `fdiv` | 16,044 | 0.3% | 1,772 |
| `fsub` | 11,527 | 0.2% | 1,748 |
| `fadd` | 11,258 | 0.2% | 1,704 |
| `urem` | 7,609 | 0.1% | 4,242 |

### Comparisons

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `icmp ne i32` | 2,684,354 | 29.0% | 22,622 |
| `icmp ne ptr` | 1,944,054 | 21.0% | 22,717 |
| `icmp eq i32` | 1,474,026 | 15.9% | 20,850 |
| `icmp slt i32` | 720,173 | 7.8% | 18,538 |
| `icmp sgt i32` | 456,679 | 4.9% | 18,933 |
| `icmp sge i32` | 323,403 | 3.5% | 17,041 |
| `icmp eq ptr` | 316,224 | 3.4% | 16,402 |
| `icmp ne i8` | 260,504 | 2.8% | 10,889 |
| `icmp ule i32` | 138,605 | 1.5% | 14,882 |
| `icmp eq i64` | 129,521 | 1.4% | 18,937 |
| `icmp ugt i64` | 84,414 | 0.9% | 18,548 |
| `icmp sle i32` | 78,088 | 0.8% | 15,107 |
| `icmp ne i64` | 73,274 | 0.8% | 13,702 |
| `icmp ult i64` | 73,258 | 0.8% | 18,597 |
| `icmp ult ptr` | 67,744 | 0.7% | 14,850 |
| `icmp uge ptr` | 66,132 | 0.7% | 14,729 |
| `icmp ugt i32` | 44,876 | 0.5% | 17,007 |
| `icmp ult i32` | 38,464 | 0.4% | 6,942 |
| `fcmp olt double` | 29,655 | 0.3% | 3,295 |
| `icmp uge i64` | 27,697 | 0.3% | 13,918 |
| `icmp slt i64` | 23,498 | 0.3% | 3,087 |
| `fcmp olt float` | 22,789 | 0.2% | 4,656 |
| `fcmp ogt double` | 21,407 | 0.2% | 2,509 |
| `icmp sge i64` | 20,491 | 0.2% | 3,395 |
| `fcmp ogt float` | 19,430 | 0.2% | 2,435 |
| `icmp ule i64` | 18,049 | 0.2% | 4,437 |
| `fcmp oeq float` | 15,447 | 0.2% | 2,284 |
| `icmp uge i32` | 12,705 | 0.1% | 7,234 |
| `fcmp ole double` | 11,771 | 0.1% | 1,505 |
| `fcmp oeq double` | 10,319 | 0.1% | 2,007 |
| `icmp sle i64` | 10,138 | 0.1% | 3,144 |
| `icmp sgt i64` | 8,286 | 0.1% | 3,280 |
| `fcmp oge double` | 7,024 | 0.1% | 961 |
| `fcmp une float` | 6,931 | 0.1% | 1,717 |
| `icmp ule ptr` | 6,388 | 0.1% | 4,758 |
| `fcmp ole float` | 5,675 | 0.1% | 3,192 |
| `fcmp une double` | 5,587 | 0.1% | 1,631 |
| `fcmp oge float` | 4,303 | <0.1% | 1,341 |
| `icmp ugt ptr` | 2,452 | <0.1% | 450 |
| `icmp ne i16` | 2,017 | <0.1% | 701 |
| `fcmp ole <2 x double>` | 894 | <0.1% | 881 |
| `fcmp olt <2 x double>` | 888 | <0.1% | 871 |
| `icmp eq i8` | 454 | <0.1% | 92 |
| `fcmp oeq <2 x double>` | 148 | <0.1% | 148 |
| `fcmp olt <4 x float>` | 122 | <0.1% | 100 |
| `fcmp uno double` | 118 | <0.1% | 117 |
| `fcmp une <2 x double>` | 117 | <0.1% | 117 |
| `icmp eq i1` | 115 | <0.1% | 59 |
| `fcmp ole <4 x float>` | 97 | <0.1% | 83 |
| `icmp eq <4 x i32>` | 51 | <0.001% | 51 |
| `fcmp oeq <4 x float>` | 36 | <0.001% | 36 |
| `icmp sgt <4 x i32>` | 18 | <0.001% | 18 |
| `fcmp uno float` | 14 | <0.001% | 14 |
| `fcmp uno <4 x float>` | 13 | <0.001% | 13 |
| `fcmp une <4 x float>` | 9 | <0.001% | 9 |
| `icmp eq i16` | 9 | <0.001% | 7 |
| `icmp ult i8` | 8 | <0.001% | 2 |
| `icmp eq <8 x i16>` | 6 | <0.001% | 6 |
| `icmp eq <16 x i8>` | 4 | <0.001% | 4 |
| `fcmp uge double` | 1 | <0.001% | 1 |
| `icmp sgt <16 x i8>` | 1 | <0.001% | 1 |

### Casts

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `sext i32 to i64` | 3,163,305 | 25.3% | 22,286 |
| `zext i1 to i32` | 1,802,811 | 14.4% | 21,339 |
| `zext i1 to i8` | 1,783,216 | 14.3% | 20,070 |
| `trunc i8 to i1` | 1,546,787 | 12.4% | 19,939 |
| `trunc i64 to i32` | 709,598 | 5.7% | 20,196 |
| `zext i8 to i32` | 555,779 | 4.4% | 21,833 |
| `zext i32 to i64` | 531,239 | 4.2% | 18,693 |
| `trunc i32 to i8` | 306,125 | 2.4% | 20,359 |
| `ptrtoint ptr to i64` | 269,554 | 2.2% | 17,487 |
| `fpext float to double` | 250,007 | 2.0% | 19,264 |
| `zext i16 to i32` | 170,773 | 1.4% | 15,972 |
| `sitofp i32 to double` | 141,514 | 1.1% | 17,820 |
| `trunc i64 to i16` | 130,160 | 1.0% | 16,112 |
| `trunc i24 to i20` | 123,369 | 1.0% | 8,876 |
| `zext i20 to i32` | 123,369 | 1.0% | 8,876 |
| `trunc i16 to i12` | 120,843 | 1.0% | 8,862 |
| `zext i12 to i32` | 120,843 | 1.0% | 8,862 |
| `sitofp i32 to float` | 116,125 | 0.9% | 5,254 |
| `trunc i32 to i16` | 114,798 | 0.9% | 11,092 |
| `sext i8 to i32` | 51,666 | 0.4% | 3,393 |
| `fptrunc double to float` | 49,638 | 0.4% | 7,273 |
| `zext i8 to i64` | 39,177 | 0.3% | 4,902 |
| `inttoptr i64 to ptr` | 33,739 | 0.3% | 13,249 |
| `trunc i64 to i8` | 27,377 | 0.2% | 3,989 |
| `sext i8 to i16` | 19,837 | 0.2% | 9,243 |
| `zext i1 to i64` | 19,357 | 0.2% | 2,078 |
| `fptosi double to i32` | 18,622 | 0.1% | 3,085 |
| `trunc i32 to i24` | 16,910 | 0.1% | 8,903 |
| `zext i16 to i64` | 14,661 | 0.1% | 1,178 |
| `sitofp i64 to double` | 13,746 | 0.1% | 2,231 |
| `sext i16 to i32` | 11,073 | 0.1% | 1,392 |
| `sext i8 to i64` | 8,402 | 0.1% | 1,229 |
| `trunc i8 to i2` | 7,519 | 0.1% | 1,809 |
| `zext i2 to i32` | 7,486 | 0.1% | 1,808 |
| `bitcast <2 x double> to <2 x i64>` | 5,925 | <0.1% | 1,161 |
| `sitofp i64 to float` | 5,525 | <0.1% | 2,731 |
| `bitcast <2 x i64> to <2 x double>` | 5,016 | <0.1% | 1,247 |
| `uitofp i1 to double` | 4,724 | <0.1% | 678 |
| `fptoui float to i32` | 4,312 | <0.1% | 2,138 |
| `fptosi float to i32` | 3,432 | <0.1% | 1,651 |
| `trunc i16 to i8` | 3,393 | <0.1% | 680 |
| `zext i8 to i16` | 2,966 | <0.1% | 564 |
| `trunc i8 to i6` | 2,695 | <0.1% | 1,226 |
| `zext i6 to i32` | 2,684 | <0.1% | 1,225 |
| `uitofp i32 to float` | 2,464 | <0.1% | 640 |
| `fptoui float to i8` | 2,447 | <0.1% | 633 |
| `fptosi double to i64` | 2,310 | <0.1% | 1,510 |
| `zext i3 to i32` | 2,205 | <0.1% | 1,508 |
| `uitofp i8 to float` | 2,158 | <0.1% | 1,074 |
| `fpext <2 x float> to <2 x double>` | 2,128 | <0.1% | 2,128 |
| `zext i1 to i16` | 2,128 | <0.1% | 139 |
| `trunc i8 to i3` | 2,115 | <0.1% | 1,508 |
| `sext <2 x i1> to <2 x i64>` | 2,047 | <0.1% | 1,215 |
| `uitofp i1 to float` | 1,691 | <0.1% | 798 |
| `uitofp i64 to double` | 1,394 | <0.1% | 349 |
| `bitcast <4 x i32> to <2 x i64>` | 1,360 | <0.1% | 248 |
| `bitcast <2 x i64> to <4 x i32>` | 1,328 | <0.1% | 180 |
| `uitofp i32 to double` | 1,176 | <0.1% | 318 |
| `uitofp i16 to float` | 1,091 | <0.1% | 326 |
| `fptosi float to i64` | 922 | <0.1% | 763 |
| `sext i16 to i64` | 921 | <0.1% | 727 |
| `zext i53 to i64` | 910 | <0.1% | 882 |
| `uitofp i64 to float` | 871 | <0.1% | 316 |
| `trunc i64 to i53` | 847 | <0.1% | 847 |
| `bitcast <4 x float> to <4 x i32>` | 824 | <0.1% | 171 |
| `bitcast <4 x i32> to <4 x float>` | 689 | <0.1% | 173 |
| `trunc i32 to i31` | 546 | <0.1% | 144 |
| `sitofp i16 to float` | 454 | <0.1% | 257 |
| `zext i24 to i32` | 451 | <0.1% | 68 |
| `fptoui double to i64` | 440 | <0.1% | 254 |
| (120 more, in the data file) | 11,001 | 0.1% |  |

### Phi

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `phi i1, 2 incoming` | 1,517,813 | 76.1% | 19,482 |
| `phi ptr, 2 incoming` | 209,441 | 10.5% | 19,184 |
| `phi i32, 2 incoming` | 208,391 | 10.4% | 13,979 |
| `phi i64, 2 incoming` | 29,472 | 1.5% | 5,101 |
| `phi float, 2 incoming` | 11,616 | 0.6% | 1,502 |
| `phi i8, 2 incoming` | 9,908 | 0.5% | 2,035 |
| `phi double, 2 incoming` | 6,131 | 0.3% | 1,608 |
| `phi i16, 2 incoming` | 1,206 | 0.1% | 185 |
| `phi i1, 1 incoming` | 84 | <0.1% | 43 |
| `phi <4 x float>, 2 incoming` | 54 | <0.1% | 8 |
| `phi i1, 3 incoming` | 26 | <0.1% | 7 |
| `phi i1, 4 incoming` | 8 | <0.001% | 8 |
| `phi i1, 6 incoming` | 7 | <0.001% | 7 |
| `phi i1, 9 incoming` | 4 | <0.001% | 4 |
| `phi { ptr, i32 }, 2 incoming` | 4 | <0.001% | 3 |
| `phi i1, 5 incoming` | 3 | <0.001% | 3 |
| `phi i1, 7 incoming` | 3 | <0.001% | 2 |
| `phi i1, 11 incoming` | 1 | <0.001% | 1 |
| `phi i1, 12 incoming` | 1 | <0.001% | 1 |
| `phi i1, 8 incoming` | 1 | <0.001% | 1 |

### Branches and returns

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `br unconditional` | 16,383,898 | 32.7% | 22,945 |
| `br conditional` | 11,489,132 | 22.9% | 22,940 |
| `ret ptr` | 9,054,685 | 18.1% | 22,945 |
| `ret void` | 7,555,660 | 15.1% | 22,983 |
| `ret i1` | 2,809,501 | 5.6% | 22,574 |
| `ret i32` | 1,969,670 | 3.9% | 22,376 |
| `ret i64` | 252,818 | 0.5% | 18,468 |
| `ret i8` | 206,031 | 0.4% | 20,031 |
| `unreachable` | 114,259 | 0.2% | 17,095 |
| `switch i32` | 76,146 | 0.2% | 20,958 |
| `ret float` | 66,220 | 0.1% | 7,863 |
| `ret double` | 55,055 | 0.1% | 5,104 |
| `ret <2 x double>` | 38,470 | 0.1% | 4,331 |
| `ret i16` | 21,546 | <0.1% | 3,788 |
| `ret <4 x float>` | 20,333 | <0.1% | 3,852 |
| `ret <2 x i64>` | 2,317 | <0.1% | 1,053 |
| `switch i64` | 261 | <0.001% | 81 |

### Switch sizes

| cases | switches |
|---|---:|
| 1 | 9,423 |
| 2 to 3 | 10,587 |
| 4 to 7 | 32,373 |
| 8 to 15 | 3,455 |
| 16 to 31 | 983 |
| 32 to 63 | 19,522 |
| 64 to 127 | 44 |
| 128 to 255 | 18 |
| 256 to 511 | 2 |

### Switch case types

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `i32` | 1,165,372 | 99.9% | 22,006 |
| `i64` | 1,495 | 0.1% | 83 |

### Vector, aggregate and other instructions

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `extractvalue { ptr, i32 }` | 47,258 | 29.8% | 2,876 |
| `select ptr (condition i1)` | 37,733 | 23.8% | 6,202 |
| `insertelement <4 x float>` | 20,131 | 12.7% | 3,754 |
| `insertelement <2 x double>` | 16,808 | 10.6% | 3,960 |
| `select i32 (condition i1)` | 7,862 | 5.0% | 7,475 |
| `shufflevector <2 x double>` | 7,067 | 4.5% | 1,272 |
| `shufflevector <4 x float>` | 6,723 | 4.2% | 2,338 |
| `extractvalue { i32, i1 }` | 5,509 | 3.5% | 5,314 |
| `extractvalue { i64, i1 }` | 2,266 | 1.4% | 1,497 |
| `insertelement <2 x i64>` | 1,904 | 1.2% | 914 |
| `extractvalue { i8, i1 }` | 1,305 | 0.8% | 1,281 |
| `insertelement <4 x i32>` | 1,020 | 0.6% | 239 |
| `extractelement <2 x double>` | 740 | 0.5% | 740 |
| `shufflevector <4 x i32>` | 705 | 0.4% | 12 |
| `extractvalue { i32, i32, i32, i32 }` | 332 | 0.2% | 29 |
| `extractelement <4 x float>` | 231 | 0.1% | 231 |
| `insertvalue { ptr, i32 }` | 207 | 0.1% | 22 |
| `shufflevector <16 x i8>` | 174 | 0.1% | 70 |
| `select { ptr, i32 } (condition i1)` | 103 | 0.1% | 24 |
| `insertelement <16 x i8>` | 96 | 0.1% | 6 |
| `shufflevector <8 x i16>` | 69 | <0.1% | 34 |
| `insertelement <8 x i16>` | 48 | <0.1% | 6 |
| `select i8 (condition i1)` | 33 | <0.1% | 3 |
| `extractvalue { ptr, i1 }` | 20 | <0.1% | 10 |
| `extractelement <2 x i64>` | 13 | <0.1% | 13 |
| `extractvalue { i8, i64 }` | 4 | <0.1% | 1 |
| `extractelement <8 x i16>` | 2 | <0.1% | 1 |
| `extractvalue { i16, i1 }` | 2 | <0.1% | 1 |
| `extractvalue { i32, i32 }` | 2 | <0.1% | 1 |
| `shufflevector <2 x float>` | 2 | <0.1% | 2 |
| `shufflevector <2 x i64>` | 2 | <0.1% | 2 |
| `extractelement <4 x i32>` | 1 | <0.001% | 1 |

### Atomics

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `fence syncscope("singlethread") seq_cst ... ` | 54,307 | 45.6% | 20,581 |
| `atomicrmw add ptr ... seq_cst` | 37,587 | 31.6% | 15,828 |
| `atomicrmw xchg ptr ... seq_cst` | 14,551 | 12.2% | 9,288 |
| `cmpxchg volatile ptr ... seq_cst seq_cst` | 7,908 | 6.6% | 5,302 |
| `atomicrmw or ptr ... seq_cst` | 2,266 | 1.9% | 1,189 |
| `atomicrmw sub ptr ... seq_cst` | 1,015 | 0.9% | 869 |
| `atomicrmw and ptr ... seq_cst` | 827 | 0.7% | 747 |
| `cmpxchg ptr ... seq_cst seq_cst` | 596 | 0.5% | 568 |
| `atomicrmw xor ptr ... seq_cst` | 14 | <0.1% | 4 |

### Exception handling

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `cleanuppad within none [...]` | 4,932,775 | 50.0% | 20,455 |
| `cleanupret from % unwind to caller` | 2,524,016 | 25.6% | 20,455 |
| `cleanupret from % unwind label %` | 2,408,929 | 24.4% | 18,904 |
| `catchpad within % [...]` | 929 | <0.1% | 148 |
| `catchret from % to label %` | 703 | <0.1% | 118 |
| `catchswitch within none [...] unwind label %` | 548 | <0.1% | 95 |
| `catchswitch within none [...] unwind to caller` | 326 | <0.1% | 90 |
| `cleanuppad within % [...]` | 170 | <0.1% | 51 |
| `catchswitch within % [...] unwind label %` | 4 | <0.001% | 2 |

### Where an invoke unwinds

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| to a label | 9,599,578 | 100.0% | 20,213 |

## Types

### Integer widths

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `i32` | 71,315,352 | 28.9% | 22,785 |
| `i8` | 69,961,154 | 28.3% | 22,841 |
| `i64` | 66,479,324 | 26.9% | 22,841 |
| `i1` | 36,389,146 | 14.7% | 22,940 |
| `i16` | 1,834,036 | 0.7% | 17,146 |
| `i24` | 366,803 | 0.1% | 8,968 |
| `i20` | 246,738 | 0.1% | 8,876 |
| `i12` | 241,686 | 0.1% | 8,862 |
| `i2` | 15,142 | <0.1% | 1,809 |
| `i6` | 5,406 | <0.1% | 1,226 |
| `i3` | 4,652 | <0.1% | 1,508 |
| `i53` | 1,820 | <0.001% | 882 |
| `i56` | 1,334 | <0.001% | 66 |
| `i31` | 1,092 | <0.001% | 144 |
| `i14` | 826 | <0.001% | 246 |
| `i4` | 746 | <0.001% | 141 |
| `i29` | 734 | <0.001% | 261 |
| `i30` | 552 | <0.001% | 40 |
| `i48` | 359 | <0.001% | 47 |
| `i7` | 314 | <0.001% | 20 |
| `i10` | 242 | <0.001% | 31 |
| `i5` | 214 | <0.001% | 25 |
| `i13` | 188 | <0.001% | 8 |
| `i15` | 114 | <0.001% | 11 |
| `i9` | 110 | <0.001% | 6 |
| `i40` | 75 | <0.001% | 4 |
| `i28` | 70 | <0.001% | 17 |
| `i52` | 60 | <0.001% | 9 |
| `i11` | 32 | <0.001% | 12 |
| `i128` | 30 | <0.001% | 4 |
| `i25` | 24 | <0.001% | 1 |
| `i27` | 24 | <0.001% | 5 |
| `i23` | 22 | <0.001% | 4 |
| `i26` | 16 | <0.001% | 2 |
| `i21` | 12 | <0.001% | 2 |
| `i22` | 12 | <0.001% | 3 |
| `i39` | 8 | <0.001% | 1 |
| `i34` | 6 | <0.001% | 1 |
| `i60` | 6 | <0.001% | 2 |
| `i17` | 2 | <0.001% | 1 |
| `i51` | 2 | <0.001% | 1 |
| `i63` | 2 | <0.001% | 1 |

### Floating point

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `double` | 4,094,956 | 51.1% | 19,264 |
| `float` | 3,922,705 | 48.9% | 19,264 |
| `half` | 12 | <0.001% | 6 |

### Vectors

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `<2 x double>` | 546,743 | 53.2% | 4,460 |
| `<4 x float>` | 400,792 | 39.0% | 3,852 |
| `<2 x i64>` | 51,705 | 5.0% | 1,247 |
| `<4 x i32>` | 13,566 | 1.3% | 2,338 |
| `<2 x i32>` | 9,321 | 0.9% | 2,181 |
| `<2 x float>` | 2,266 | 0.2% | 2,128 |
| `<2 x i1>` | 2,047 | 0.2% | 1,215 |
| `<16 x i8>` | 971 | 0.1% | 95 |
| `<8 x i16>` | 565 | 0.1% | 73 |
| `<4 x i1>` | 346 | <0.1% | 195 |
| `<16 x i32>` | 99 | <0.1% | 8 |
| `<4 x i8>` | 73 | <0.1% | 62 |
| `<4 x i16>` | 42 | <0.1% | 34 |
| `<8 x i32>` | 29 | <0.1% | 16 |
| `<4 x half>` | 12 | <0.1% | 6 |
| `<8 x i1>` | 6 | <0.001% | 6 |
| `<16 x i1>` | 5 | <0.001% | 5 |
| `<8 x i8>` | 2 | <0.001% | 2 |

## Calls

### Kinds of call

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| call, direct | 52,037,774 | 76.4% | 22,795 |
| invoke, direct | 9,198,695 | 13.5% | 19,729 |
| call, intrinsic | 4,551,901 | 6.7% | 21,516 |
| of a function with variable arguments | 1,295,015 | 1.9% | 19,395 |
| call, indirect | 548,656 | 0.8% | 20,991 |
| invoke, indirect | 400,883 | 0.6% | 6,723 |
| call, inline assembly | 20,701 | <0.1% | 20,153 |
| call (tail), direct | 19,232 | <0.1% | 3,671 |
| call (musttail), indirect | 3,276 | <0.1% | 1,392 |
| call, of a null pointer constant | 22 | <0.001% | 9 |

### Flags and return attributes on calls

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `zeroext` | 5,382,775 | 93.2% | 20,316 |
| `nonnull` | 133,408 | 2.3% | 14,040 |
| `noundef` | 133,408 | 2.3% | 14,040 |
| `align 4` | 128,785 | 2.2% | 11,499 |

### Return types of calls

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `void` | 34,041,776 | 51.0% | 22,795 |
| `ptr` | 22,037,534 | 33.0% | 22,741 |
| `i1` | 5,382,775 | 8.1% | 20,316 |
| `i32` | 3,938,281 | 5.9% | 21,941 |
| `i8` | 475,740 | 0.7% | 18,736 |
| `i64` | 414,627 | 0.6% | 18,264 |
| `double` | 149,871 | 0.2% | 5,114 |
| `float` | 139,507 | 0.2% | 5,393 |
| `<2 x double>` | 89,362 | 0.1% | 2,582 |
| `<4 x float>` | 66,614 | 0.1% | 2,462 |
| `i16` | 38,771 | 0.1% | 2,068 |
| `<2 x i64>` | 5,996 | <0.1% | 871 |
| `<4 x i32>` | 144 | <0.001% | 21 |
| `{ i32, i32, i32, i32 }` | 83 | <0.001% | 16 |
| `<8 x i16>` | 34 | <0.001% | 22 |
| `<16 x i8>` | 21 | <0.001% | 11 |
| `{ i8, i64 }` | 2 | <0.001% | 1 |
| `{ i32, i32 }` | 1 | <0.001% | 1 |
| `{ i64, i1 }` | 1 | <0.001% | 1 |

### Number of arguments

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| 1 | 34,497,775 | 55.4% | 22,741 |
| 2 | 14,918,854 | 24.0% | 22,240 |
| 0 | 4,654,452 | 7.5% | 22,795 |
| 3 | 4,006,292 | 6.4% | 19,233 |
| 4 | 1,953,223 | 3.1% | 19,395 |
| 5 | 1,337,324 | 2.1% | 18,253 |
| 6 | 375,332 | 0.6% | 14,776 |
| 7 | 124,189 | 0.2% | 13,225 |
| 12 | 118,300 | 0.2% | 18,587 |
| 9 | 109,991 | 0.2% | 14,677 |
| 11 | 40,987 | 0.1% | 5,855 |
| 8 | 33,440 | 0.1% | 770 |
| 10 | 21,343 | <0.1% | 4,252 |
| 13 | 20,528 | <0.1% | 8,466 |
| 14 | 13,169 | <0.1% | 4,703 |
| 22 | 2,056 | <0.1% | 355 |
| 15 | 705 | <0.1% | 151 |
| 23 | 426 | <0.001% | 358 |
| 17 | 230 | <0.001% | 27 |
| 16 | 229 | <0.001% | 7 |
| 18 | 59 | <0.001% | 2 |
| 19 | 48 | <0.001% | 7 |
| 20 | 36 | <0.001% | 1 |
| 26 | 34 | <0.001% | 24 |
| 21 | 30 | <0.001% | 4 |
| 25 | 28 | <0.001% | 4 |
| 28 | 19 | <0.001% | 4 |
| 24 | 16 | <0.001% | 1 |
| 27 | 15 | <0.001% | 3 |
| 29 | 8 | <0.001% | 3 |
| 33 | 8 | <0.001% | 3 |
| 31 | 7 | <0.001% | 3 |
| 34 | 5 | <0.001% | 1 |
| 35 | 5 | <0.001% | 3 |
| 39 | 5 | <0.001% | 3 |
| 41 | 5 | <0.001% | 3 |
| 47 | 5 | <0.001% | 3 |
| 60 | 5 | <0.001% | 1 |
| 37 | 4 | <0.001% | 3 |
| 43 | 4 | <0.001% | 3 |
| 45 | 4 | <0.001% | 3 |
| 32 | 3 | <0.001% | 1 |
| 49 | 3 | <0.001% | 2 |
| 73 | 3 | <0.001% | 1 |
| 51 | 2 | <0.001% | 2 |
| 53 | 2 | <0.001% | 2 |
| 55 | 2 | <0.001% | 2 |
| 57 | 2 | <0.001% | 2 |
| 59 | 2 | <0.001% | 2 |
| 61 | 2 | <0.001% | 2 |
| 63 | 2 | <0.001% | 2 |
| 65 | 2 | <0.001% | 2 |
| 67 | 2 | <0.001% | 2 |
| 69 | 2 | <0.001% | 2 |
| 71 | 2 | <0.001% | 2 |
| 87 | 2 | <0.001% | 1 |
| 30 | 1 | <0.001% | 1 |
| 36 | 1 | <0.001% | 1 |
| 38 | 1 | <0.001% | 1 |
| 40 | 1 | <0.001% | 1 |
| 50 | 1 | <0.001% | 1 |
| 75 | 1 | <0.001% | 1 |
| 77 | 1 | <0.001% | 1 |
| 79 | 1 | <0.001% | 1 |
| 81 | 1 | <0.001% | 1 |
| 83 | 1 | <0.001% | 1 |
| 85 | 1 | <0.001% | 1 |

### Argument types

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `ptr` | 77,911,004 | 79.6% | 22,741 |
| `i32` | 11,491,412 | 11.7% | 21,629 |
| `i64` | 3,826,851 | 3.9% | 19,233 |
| `i8` | 1,656,311 | 1.7% | 18,863 |
| `i1` | 1,426,467 | 1.5% | 18,587 |
| `double` | 599,401 | 0.6% | 16,593 |
| `float` | 558,898 | 0.6% | 5,393 |
| `i16` | 193,045 | 0.2% | 15,059 |
| `<2 x double>` | 94,714 | 0.1% | 2,074 |
| `<4 x float>` | 84,739 | 0.1% | 2,462 |
| `<2 x i64>` | 6,177 | <0.1% | 122 |
| `... (variable arguments)` | 3,276 | <0.1% | 1,392 |

### Argument attributes

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `sret(...)` | 3,615,859 | 41.8% | 21,387 |
| `align 8` | 2,893,571 | 33.4% | 21,387 |
| `zeroext` | 1,426,467 | 16.5% | 18,587 |
| `align 4` | 515,645 | 6.0% | 15,313 |
| `align 16` | 127,879 | 1.5% | 2,585 |
| `align 1` | 70,849 | 0.8% | 6,900 |
| `align 2` | 7,862 | 0.1% | 296 |
| `align 64` | 53 | <0.001% | 1 |

### Constant arguments

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| a global's address | 6,487,058 | 51.9% | 21,223 |
| a constant | 6,013,757 | 48.1% | 21,629 |

### Operand bundles

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `funclet` | 10,252,746 | 100.0% | 20,455 |

### Inline assembly

|  | count | share | modules |
|---|---:|---:|---:|
| `call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()` | 20,153 | 97.4% | 20,153 |
| `call void asm sideeffect "", "r,~{dirflag},~{fpsr},~{flags}"(ptr %)` | 463 | 2.2% | 1 |
| `% = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 %, i32 %)` | 16 | 0.1% | 16 |
| `% = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 0, i32 0)` | 10 | <0.1% | 10 |
| `% = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 2, i32 0)` | 9 | <0.1% | 9 |
| `% = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 2147483648, i32 0)` | 9 | <0.1% | 9 |
| `% = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 2147483653, i32 0)` | 9 | <0.1% | 9 |
| `% = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 2147483654, i32 0)` | 9 | <0.1% | 9 |
| `% = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 4, i32 %)` | 9 | <0.1% | 9 |
| `% = call { i32, i32, i32, i32 } asm sideeffect "  xchgq  %,${1:q}\0A  cpuid\0A  xchgq  %,${1:q}", "={ax},=r,={cx},={dx},0,~{dirflag},~{fpsr},~{flags}"(i32 1)` | 3 | <0.1% | 3 |
| `% = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 7, i32 0)` | 2 | <0.1% | 2 |
| `% = call { i32, i32, i32, i32 } asm sideeffect "  xchgq  %,${1:q}\0A  cpuid\0A  xchgq  %,${1:q}", "={ax},=r,={cx},={dx},0,~{dirflag},~{fpsr},~{flags}"(i32 0)` | 2 | <0.1% | 1 |
| `% = call ptr asm sideeffect "", "=r,0,~{dirflag},~{fpsr},~{flags}"(ptr %)` | 1 | <0.1% | 1 |
| `% = call { i32, i32 } asm "xgetbv", "={ax},={dx},{cx}"(i32 %)` | 1 | <0.1% | 1 |
| `% = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 1, i32 0)` | 1 | <0.1% | 1 |
| `% = call { i32, i32, i32, i32 } asm sideeffect "  xchgq  %,${1:q}\0A  cpuid\0A  xchgq  %,${1:q}", "={ax},=r,={cx},={dx},0,2,~{dirflag},~{fpsr},~{flags}"(i32 7, i32 0)` | 1 | <0.1% | 1 |
| `% = call { i32, i32, i32, i32 } asm sideeffect "  xchgq  %,${1:q}\0A  cpuid\0A  xchgq  %,${1:q}", "={ax},=r,={cx},={dx},0,~{dirflag},~{fpsr},~{flags}"(i32 %)` | 1 | <0.1% | 1 |
| `% = call { i32, i32, i32, i32 } asm sideeffect "  xchgq  %,${1:q}\0A  cpuid\0A  xchgq  %,${1:q}", "={ax},=r,={cx},={dx},0,~{dirflag},~{fpsr},~{flags}"(i32 2147483648)` | 1 | <0.1% | 1 |
| `% = call { i32, i32, i32, i32 } asm sideeffect "  xchgq  %,${1:q}\0A  cpuid\0A  xchgq  %,${1:q}", "={ax},=r,={cx},={dx},0,~{dirflag},~{fpsr},~{flags}"(i32 2147483654)` | 1 | <0.1% | 1 |

### Intrinsics

113 intrinsics are called. "modules" is the number of modules that declare it.

Generic (45):

| intrinsic | count | share | modules |
|---|---:|---:|---:|
| `llvm.memcpy.p0.p0.i64` | 2,696,594 | 59.4% | 20,330 |
| `llvm.debugtrap` | 1,205,004 | 26.5% | 20,153 |
| `llvm.memset.p0.i64` | 445,024 | 9.8% | 21,942 |
| `llvm.threadlocal.address.p0` | 181,428 | 4.0% | 11,744 |
| `llvm.ctlz.i64` | 7,400 | 0.2% | 7,355 |
| `llvm.trap` | 2,274 | 0.1% | 370 |
| `llvm.sqrt.f64` | 740 | <0.1% | 740 |
| `llvm.va_end.p0` | 493 | <0.1% | 386 |
| `llvm.va_start.p0` | 478 | <0.1% | 386 |
| `llvm.sqrt.v2f64` | 385 | <0.1% | 385 |
| `llvm.cttz.i32` | 307 | <0.1% | 304 |
| `llvm.bswap.i16` | 284 | <0.1% | 52 |
| `llvm.fshl.i32` | 258 | <0.1% | 3 |
| `llvm.sqrt.f32` | 231 | <0.1% | 231 |
| `llvm.ctpop.i32` | 219 | <0.1% | 219 |
| `llvm.fabs.f64` | 178 | <0.1% | 176 |
| `llvm.bswap.i32` | 175 | <0.1% | 63 |
| `llvm.ctlz.i32` | 154 | <0.1% | 149 |
| `llvm.prefetch.p0` | 132 | <0.1% | 59 |
| `llvm.memmove.p0.p0.i64` | 112 | <0.1% | 109 |
| `llvm.sqrt.v4f32` | 72 | <0.1% | 72 |
| `llvm.bswap.i64` | 48 | <0.1% | 40 |
| `llvm.ceil.f32` | 39 | <0.001% | 39 |
| `llvm.cttz.i64` | 34 | <0.001% | 33 |
| `llvm.returnaddress` | 22 | <0.001% | 5 |
| `llvm.ctpop.i64` | 15 | <0.001% | 15 |
| `llvm.va_copy.p0` | 13 | <0.001% | 7 |
| `llvm.fabs.f32` | 12 | <0.001% | 12 |
| `llvm.localrecover` | 6 | <0.001% | 3 |
| `llvm.copysign.f32` | 5 | <0.001% | 5 |
| `llvm.floor.f32` | 5 | <0.001% | 5 |
| `llvm.smin.v4i32` | 4 | <0.001% | 4 |
| `llvm.eh.recoverfp` | 3 | <0.001% | 3 |
| `llvm.frameaddress.p0` | 3 | <0.001% | 1 |
| `llvm.fshl.i64` | 3 | <0.001% | 2 |
| `llvm.localescape` | 3 | <0.001% | 3 |
| `llvm.abs.v4i32` | 2 | <0.001% | 2 |
| `llvm.fshr.i64` | 2 | <0.001% | 2 |
| `llvm.smax.v4i32` | 2 | <0.001% | 2 |
| `llvm.trunc.f32` | 1 | <0.001% | 1 |
| `llvm.umax.v16i8` | 1 | <0.001% | 1 |
| `llvm.umax.v8i16` | 1 | <0.001% | 1 |
| `llvm.umin.v16i8` | 1 | <0.001% | 1 |
| `llvm.umin.v8i16` | 1 | <0.001% | 1 |
| `llvm.umul.with.overflow.i64` | 1 | <0.001% | 1 |

x86 (68):

| intrinsic | count | share | modules |
|---|---:|---:|---:|
| `llvm.x86.sse41.round.pd` | 3,384 | 34.8% | 1,954 |
| `llvm.x86.sse.cvtss2si` | 1,380 | 14.2% | 1,380 |
| `llvm.x86.sse.cvttss2si` | 1,092 | 11.2% | 1,092 |
| `llvm.x86.sse2.movmsk.pd` | 891 | 9.2% | 891 |
| `llvm.x86.sse2.cvttsd2si` | 677 | 7.0% | 677 |
| `llvm.x86.sse41.round.ps` | 355 | 3.6% | 302 |
| `llvm.x86.sse2.cvtpd2ps` | 310 | 3.2% | 310 |
| `llvm.x86.sse2.cvtsd2si64` | 228 | 2.3% | 228 |
| `llvm.x86.sse.sfence` | 225 | 2.3% | 225 |
| `llvm.x86.sse41.insertps` | 159 | 1.6% | 50 |
| `llvm.x86.sse2.max.pd` | 152 | 1.6% | 152 |
| `llvm.x86.sse2.cvtsd2si` | 141 | 1.4% | 141 |
| `llvm.x86.sse.movmsk.ps` | 79 | 0.8% | 79 |
| `llvm.x86.sse2.min.pd` | 58 | 0.6% | 58 |
| `llvm.x86.sse.max.ps` | 57 | 0.6% | 57 |
| `llvm.x86.sse.min.ps` | 50 | 0.5% | 50 |
| `llvm.x86.sse2.pause` | 50 | 0.5% | 49 |
| `llvm.x86.sse2.cvttsd2si64` | 44 | 0.5% | 44 |
| `llvm.x86.sse.ldmxcsr` | 43 | 0.4% | 0 |
| `llvm.x86.sse.stmxcsr` | 39 | 0.4% | 0 |
| `llvm.x86.aesni.aeskeygenassist` | 26 | 0.3% | 1 |
| `llvm.x86.sse2.packssdw.128` | 22 | 0.2% | 22 |
| `llvm.x86.sse2.pslli.d` | 21 | 0.2% | 21 |
| `llvm.x86.ssse3.phadd.d.128` | 21 | 0.2% | 21 |
| `llvm.x86.sha1rnds4` | 20 | 0.2% | 1 |
| `llvm.x86.sse2.cvtps2dq` | 18 | 0.2% | 18 |
| `llvm.x86.sse2.psrai.d` | 17 | 0.2% | 17 |
| `llvm.x86.sse2.psrli.d` | 17 | 0.2% | 17 |
| `llvm.x86.sse41.round.ss` | 16 | 0.2% | 8 |
| `llvm.x86.sse2.cvttps2dq` | 15 | 0.2% | 15 |
| `llvm.x86.sse41.dpps` | 12 | 0.1% | 8 |
| `llvm.x86.sse2.packuswb.128` | 11 | 0.1% | 11 |
| `llvm.x86.sse2.pmovmskb.128` | 10 | 0.1% | 10 |
| `llvm.x86.sse.rsqrt.ss` | 9 | 0.1% | 9 |
| `llvm.x86.sse.max.ss` | 7 | 0.1% | 7 |
| `llvm.x86.sse.min.ss` | 7 | 0.1% | 7 |
| `llvm.x86.sse.rsqrt.ps` | 6 | 0.1% | 6 |
| `llvm.x86.vcvtps2ph.128` | 6 | 0.1% | 6 |
| `llvm.x86.rdtsc` | 5 | 0.1% | 5 |
| `llvm.x86.tpause` | 5 | 0.1% | 5 |
| `llvm.x86.sse.cmp.ss` | 4 | <0.1% | 2 |
| `llvm.x86.ssse3.pshuf.b.128` | 4 | <0.1% | 4 |
| `llvm.x86.sse2.pmadd.wd` | 3 | <0.1% | 3 |
| `llvm.x86.sse42.pcmpistric128` | 3 | <0.1% | 1 |
| `llvm.x86.sse.comige.ss` | 2 | <0.1% | 2 |
| `llvm.x86.sse.comigt.ss` | 2 | <0.1% | 2 |
| `llvm.x86.sse.rcp.ps` | 2 | <0.1% | 2 |
| `llvm.x86.sse2.packsswb.128` | 2 | <0.1% | 2 |
| `llvm.x86.sse2.pmulhu.w` | 2 | <0.1% | 2 |
| `llvm.x86.sse2.psrli.q` | 2 | <0.1% | 2 |
| `llvm.x86.sse41.blendvps` | 2 | <0.1% | 2 |
| `llvm.x86.sse41.packusdw` | 2 | <0.1% | 2 |
| `llvm.x86.sse42.pcmpistri128` | 2 | <0.1% | 1 |
| `llvm.x86.addcarry.64` | 1 | <0.1% | 1 |
| `llvm.x86.aesni.aesdec` | 1 | <0.1% | 1 |
| `llvm.x86.aesni.aesdeclast` | 1 | <0.1% | 1 |
| `llvm.x86.aesni.aesenc` | 1 | <0.1% | 1 |
| `llvm.x86.aesni.aesenclast` | 1 | <0.1% | 1 |
| `llvm.x86.aesni.aesimc` | 1 | <0.1% | 1 |
| `llvm.x86.sha1msg1` | 1 | <0.1% | 1 |
| `llvm.x86.sha1msg2` | 1 | <0.1% | 1 |
| `llvm.x86.sha1nexte` | 1 | <0.1% | 1 |
| `llvm.x86.sse2.cvttpd2dq` | 1 | <0.1% | 1 |
| `llvm.x86.sse2.pslli.q` | 1 | <0.1% | 1 |
| `llvm.x86.sse41.pblendvb` | 1 | <0.1% | 1 |
| `llvm.x86.sse41.ptestz` | 1 | <0.1% | 1 |
| `llvm.x86.sse42.pcmpistrm128` | 1 | <0.1% | 1 |
| `llvm.x86.subborrow.64` | 1 | <0.1% | 1 |

### Run-time and C library functions called by name

Calls of functions with C names (not C++-mangled), which the backend or its tests must know: the C++ run time's, the C library's and the compiler's own helpers. Lambdas and local statics, which our frontend also gives plain names, are left out.

| function | count | share | modules |
|---|---:|---:|---:|
| `_Init_thread_footer` | 128,785 | 25.3% | 11,499 |
| `_Init_thread_header` | 128,785 | 25.3% | 11,499 |
| `atexit` | 94,897 | 18.6% | 20,596 |
| `_Check_memory_order` | 45,431 | 8.9% | 16,565 |
| `memcpy` | 27,325 | 5.4% | 15,999 |
| `memmove` | 16,248 | 3.2% | 15,646 |
| `strlen` | 9,672 | 1.9% | 9,404 |
| `memset` | 8,385 | 1.6% | 6,387 |
| `fabs` | 5,523 | 1.1% | 4,057 |
| `wcslen` | 5,191 | 1.0% | 5,124 |
| `wcscmp` | 3,779 | 0.7% | 3,777 |
| `__tlregdtor` | 3,624 | 0.7% | 1,304 |
| `fabsf` | 3,393 | 0.7% | 3,210 |
| `_finite` | 2,746 | 0.5% | 2,693 |
| `logf` | 2,027 | 0.4% | 2,020 |
| `sqrt` | 1,841 | 0.4% | 1,134 |
| `_CxxThrowException` | 1,041 | 0.2% | 247 |
| `memcmp` | 945 | 0.2% | 829 |
| `truncf` | 698 | 0.1% | 698 |
| `sqrtf` | 610 | 0.1% | 539 |
| `_wtoi` | 559 | 0.1% | 559 |
| `cos` | 443 | 0.1% | 359 |
| `wcsncmp` | 434 | 0.1% | 434 |
| `powf` | 423 | 0.1% | 403 |
| `sin` | 409 | 0.1% | 341 |
| `strcmp` | 310 | 0.1% | 94 |
| `wglGetProcAddress` | 305 | 0.1% | 2 |
| `iswspace` | 304 | 0.1% | 304 |
| `_wtof` | 285 | 0.1% | 285 |
| `__dyn_tls_on_demand_init` | 271 | 0.1% | 55 |
| `__std_exception_copy` | 243 | <0.1% | 232 |
| `__std_exception_destroy` | 232 | <0.1% | 232 |
| `_wtoi64` | 232 | <0.1% | 232 |
| `GetLastError` | 227 | <0.1% | 51 |
| `sinf` | 223 | <0.1% | 196 |
| `cosf` | 219 | <0.1% | 212 |
| `wcstod` | 217 | <0.1% | 217 |
| `_wcstoui64` | 204 | <0.1% | 204 |
| `wcsstr` | 199 | <0.1% | 198 |
| `CloseHandle` | 197 | <0.1% | 54 |
| `atomic_thread_fence` | 176 | <0.1% | 169 |
| `acos` | 175 | <0.1% | 167 |
| `TIFFGetField` | 172 | <0.1% | 1 |
| `curl_easy_setopt` | 170 | <0.1% | 5 |
| `_Atomic_thread_fence` | 169 | <0.1% | 169 |
| `floor` | 162 | <0.1% | 70 |
| `rand` | 160 | <0.1% | 155 |
| `calloc` | 158 | <0.1% | 156 |
| `strncmp` | 149 | <0.1% | 99 |
| `wmemcpy` | 148 | <0.1% | 148 |
| `pow` | 141 | <0.1% | 108 |
| `abs` | 121 | <0.1% | 50 |
| `_isnan` | 119 | <0.1% | 116 |
| `free` | 117 | <0.1% | 52 |
| `floorf` | 107 | <0.1% | 101 |
| `iswdigit` | 107 | <0.1% | 107 |
| `TIFFScanlineSize64` | 103 | <0.1% | 1 |
| `TIFFGetFieldDefaulted` | 100 | <0.1% | 1 |
| `TIFFReadEncodedStrip` | 100 | <0.1% | 1 |
| `TIFFStripSize64` | 100 | <0.1% | 1 |
| `wcsncpy` | 95 | <0.1% | 95 |
| `tanf` | 87 | <0.1% | 85 |
| `snprintf` | 85 | <0.1% | 24 |
| `PyObject_IsInstance` | 83 | <0.1% | 16 |
| `iswalpha` | 83 | <0.1% | 83 |
| `PyErr_Clear` | 81 | <0.1% | 5 |
| `ceilf` | 78 | <0.1% | 51 |
| `expf` | 78 | <0.1% | 76 |
| `PyArg_ParseTuple` | 76 | <0.1% | 14 |
| `printf` | 73 | <0.1% | 6 |
| `SendMessageW` | 64 | <0.1% | 5 |
| `log` | 60 | <0.1% | 58 |
| `acosf` | 59 | <0.1% | 56 |
| `malloc` | 58 | <0.1% | 29 |
| `WaitForSingleObject` | 57 | <0.1% | 29 |
| `atan2` | 57 | <0.1% | 40 |
| `tan` | 57 | <0.1% | 53 |
| `cef_string_utf16_clear` | 53 | <0.1% | 13 |
| `__local_stdio_printf_options` | 52 | <0.1% | 47 |
| `TIFFComputeStrip` | 50 | <0.1% | 1 |
| (2211 more, in the data file) | 8,025 | 1.6% |  |

## Functions

### Size

| instructions | functions | share | their instructions | share |
|---|---:|---:|---:|---:|
| 1 | 691,706 | 3.3% | 691,706 | 0.2% |
| 2 to 3 | 1,921,993 | 9.2% | 5,031,008 | 1.3% |
| 4 to 7 | 5,764,948 | 27.6% | 30,066,936 | 7.7% |
| 8 to 15 | 5,734,878 | 27.5% | 64,294,848 | 16.5% |
| 16 to 31 | 4,034,879 | 19.3% | 87,639,886 | 22.5% |
| 32 to 63 | 2,018,897 | 9.7% | 88,353,014 | 22.7% |
| 64 to 127 | 514,333 | 2.5% | 44,268,716 | 11.4% |
| 128 to 255 | 108,948 | 0.5% | 18,738,647 | 4.8% |
| 256 to 511 | 45,815 | 0.2% | 16,057,528 | 4.1% |
| 512 to 1023 | 19,754 | 0.1% | 13,178,781 | 3.4% |
| 1024 to 2047 | 3,968 | <0.1% | 5,537,533 | 1.4% |
| 2048 to 4095 | 2,085 | <0.1% | 5,764,755 | 1.5% |
| 4096 to 8191 | 800 | <0.1% | 4,365,304 | 1.1% |
| 8192 to 16383 | 261 | <0.1% | 2,866,424 | 0.7% |
| 16384 to 32767 | 74 | <0.001% | 1,574,890 | 0.4% |
| 32768 to 65535 | 18 | <0.001% | 773,646 | 0.2% |
| 65536 to 131071 | 2 | <0.001% | 158,768 | <0.1% |

### Basic blocks in a function

| count | functions | share |
|---|---:|---:|
| 1 | 13,678,233 | 65.6% |
| 2 to 3 | 3,347,730 | 16.0% |
| 4 to 7 | 2,182,564 | 10.5% |
| 8 to 15 | 1,235,190 | 5.9% |
| 16 to 31 | 266,602 | 1.3% |
| 32 to 63 | 100,177 | 0.5% |
| 64 to 127 | 35,982 | 0.2% |
| 128 to 255 | 12,700 | 0.1% |
| 256 to 511 | 3,143 | <0.1% |
| 512 to 1023 | 823 | <0.1% |
| 1024 to 2047 | 170 | <0.001% |
| 2048 to 4095 | 36 | <0.001% |
| 4096 to 8191 | 9 | <0.001% |

### Stack slots in a function

| count | functions | share |
|---|---:|---:|
| 0 | 2,311,449 | 11.1% |
| 1 | 7,792,206 | 37.3% |
| 2 to 3 | 7,650,803 | 36.7% |
| 4 to 7 | 2,477,187 | 11.9% |
| 8 to 15 | 512,944 | 2.5% |
| 16 to 31 | 87,836 | 0.4% |
| 32 to 63 | 21,878 | 0.1% |
| 64 to 127 | 6,832 | <0.1% |
| 128 to 255 | 1,722 | <0.1% |
| 256 to 511 | 401 | <0.1% |
| 512 to 1023 | 75 | <0.001% |
| 1024 to 2047 | 18 | <0.001% |
| 2048 to 4095 | 6 | <0.001% |
| 4096 to 8191 | 2 | <0.001% |

### Parameters of a defined function

| parameters | functions | share |
|---|---:|---:|
| 0 | 1,917,814 | 9.2% |
| 1 | 8,410,218 | 40.3% |
| 2 | 6,918,704 | 33.2% |
| 3 | 2,229,852 | 10.7% |
| 4 | 726,642 | 3.5% |
| 5 | 500,318 | 2.4% |
| 6 | 82,270 | 0.4% |
| 7 | 37,483 | 0.2% |
| 8 | 14,675 | 0.1% |
| 9 | 6,150 | <0.1% |
| 10 | 11,158 | 0.1% |
| 11 | 3,019 | <0.1% |
| 12 | 1,542 | <0.1% |
| 13 | 1,490 | <0.1% |
| 14 | 432 | <0.1% |
| 15 | 471 | <0.1% |
| 16 | 171 | <0.001% |
| 17 | 185 | <0.001% |
| 18 | 52 | <0.001% |
| 19 | 39 | <0.001% |
| 20 | 22 | <0.001% |
| 21 | 19 | <0.001% |
| 22 | 400 | <0.1% |
| 23 | 37 | <0.001% |
| 24 | 12 | <0.001% |
| 25 | 23 | <0.001% |
| 26 | 32 | <0.001% |
| 27 | 12 | <0.001% |
| 28 | 16 | <0.001% |
| 29 | 7 | <0.001% |
| 30 | 1 | <0.001% |
| 31 | 7 | <0.001% |
| 32 | 2 | <0.001% |
| 33 | 8 | <0.001% |
| 34 | 4 | <0.001% |
| 35 | 4 | <0.001% |
| 37 | 4 | <0.001% |
| 38 | 1 | <0.001% |
| 39 | 5 | <0.001% |
| 41 | 4 | <0.001% |
| 43 | 4 | <0.001% |
| 45 | 4 | <0.001% |
| 47 | 5 | <0.001% |
| 49 | 3 | <0.001% |
| 50 | 1 | <0.001% |
| 51 | 2 | <0.001% |
| 53 | 2 | <0.001% |
| 55 | 2 | <0.001% |
| 57 | 2 | <0.001% |
| 59 | 2 | <0.001% |
| 60 | 4 | <0.001% |
| 61 | 2 | <0.001% |
| 63 | 2 | <0.001% |
| 65 | 2 | <0.001% |
| 67 | 2 | <0.001% |
| 69 | 2 | <0.001% |
| 71 | 2 | <0.001% |
| 73 | 3 | <0.001% |
| 75 | 1 | <0.001% |
| 77 | 1 | <0.001% |
| 79 | 1 | <0.001% |
| 81 | 1 | <0.001% |
| 83 | 1 | <0.001% |
| 85 | 1 | <0.001% |
| 87 | 2 | <0.001% |

### Linkage, by instructions

| linkage | functions | instructions | share |
|---|---:|---:|---:|
| `linkonce_odr` | 19,388,941 | 326,713,645 | 83.9% |
| `external` | 248,552 | 26,995,348 | 6.9% |
| `internal` | 906,391 | 17,910,830 | 4.6% |
| `external+dllexport` | 205,455 | 15,467,889 | 4.0% |
| `weak_odr+dllexport` | 74,731 | 1,266,347 | 0.3% |
| `weak_odr` | 39,289 | 1,008,331 | 0.3% |

### `define`: linkage

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `linkonce_odr` | 19,388,944 | 92.9% | 22,396 |
| `internal` | 906,397 | 4.3% | 21,740 |
| `external` | 454,058 | 2.2% | 8,802 |
| `weak_odr` | 114,020 | 0.5% | 5,500 |

### `define`: keywords before the name

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `dso_local` | 19,957,022 | 87.8% | 22,396 |
| `zeroext` | 2,491,979 | 11.0% | 19,260 |
| `dllexport` | 280,236 | 1.2% | 7,303 |
| `noundef` | 16 | <0.001% | 10 |

### `define`: return types

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `ptr` | 8,688,131 | 41.6% | 22,396 |
| `void` | 7,228,207 | 34.6% | 22,340 |
| `i1` | 2,491,979 | 11.9% | 19,260 |
| `i32` | 1,820,556 | 8.7% | 21,217 |
| `i64` | 245,466 | 1.2% | 15,765 |
| `i8` | 198,873 | 1.0% | 18,861 |
| `float` | 58,379 | 0.3% | 4,997 |
| `double` | 51,160 | 0.2% | 3,215 |
| `<2 x double>` | 38,467 | 0.2% | 2,582 |
| `i16` | 20,162 | 0.1% | 2,021 |
| `<4 x float>` | 19,722 | 0.1% | 2,462 |
| `<2 x i64>` | 2,317 | <0.1% | 871 |

### `define`: number of parameters

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `1` | 8,410,236 | 40.3% | 22,396 |
| `2` | 6,918,706 | 33.2% | 22,190 |
| `3` | 2,229,855 | 10.7% | 17,746 |
| `0` | 1,917,851 | 9.2% | 21,965 |
| `4` | 726,642 | 3.5% | 17,241 |
| `5` | 500,318 | 2.4% | 18,259 |
| `6` | 82,270 | 0.4% | 13,564 |
| `7` | 37,483 | 0.2% | 13,225 |
| `8` | 14,675 | 0.1% | 750 |
| `10` | 11,158 | 0.1% | 7,256 |
| `9` | 6,150 | <0.1% | 679 |
| `11` | 3,019 | <0.1% | 553 |
| `12` | 1,542 | <0.1% | 33 |
| `13` | 1,490 | <0.1% | 29 |
| `15` | 471 | <0.1% | 185 |
| `14` | 432 | <0.1% | 23 |
| `22` | 400 | <0.1% | 358 |
| `17` | 185 | <0.001% | 29 |
| `16` | 171 | <0.001% | 15 |
| `18` | 52 | <0.001% | 15 |
| `19` | 39 | <0.001% | 4 |
| `23` | 37 | <0.001% | 6 |
| `26` | 32 | <0.001% | 24 |
| `25` | 23 | <0.001% | 3 |
| `20` | 22 | <0.001% | 1 |
| `21` | 19 | <0.001% | 3 |
| `28` | 16 | <0.001% | 4 |
| `24` | 12 | <0.001% | 2 |
| `27` | 12 | <0.001% | 3 |
| `33` | 8 | <0.001% | 2 |
| (35 more, in the data file) | 93 | <0.001% |  |

### `define`: parameter types

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `ptr` | 28,190,127 | 79.4% | 22,396 |
| `i32` | 4,910,755 | 13.8% | 21,948 |
| `i64` | 957,682 | 2.7% | 18,259 |
| `i8` | 516,041 | 1.5% | 18,905 |
| `i1` | 316,602 | 0.9% | 16,587 |
| `double` | 240,242 | 0.7% | 17,241 |
| `float` | 194,959 | 0.5% | 4,997 |
| `i16` | 79,742 | 0.2% | 15,059 |
| `<2 x double>` | 41,650 | 0.1% | 2,074 |
| `<4 x float>` | 29,172 | 0.1% | 2,462 |
| `... (variable arguments)` | 16,800 | <0.1% | 4,565 |
| `<2 x i64>` | 1,479 | <0.1% | 116 |

### `define`: parameter attributes

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `sret(...)` | 1,693,012 | 45.7% | 21,203 |
| `align 8` | 1,297,916 | 35.1% | 21,203 |
| `zeroext` | 316,602 | 8.6% | 16,587 |
| `align 4` | 298,620 | 8.1% | 14,759 |
| `align 16` | 63,539 | 1.7% | 2,424 |
| `align 1` | 29,772 | 0.8% | 6,965 |
| `align 2` | 3,115 | 0.1% | 223 |
| `align 64` | 50 | <0.1% | 1 |
| `noundef` | 32 | <0.001% | 10 |

### `define`: keywords after the parameters

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `comdat` | 19,502,964 | 65.1% | 22,396 |
| `alwaysinline` | 7,780,947 | 26.0% | 22,340 |
| `personality` | 2,315,775 | 7.7% | 18,741 |
| `noinline` | 319,660 | 1.1% | 15,519 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sse2"` | 36,213 | 0.1% | 2,582 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sse"` | 14,102 | <0.1% | 2,462 |
| `"thunk"` | 3,276 | <0.1% | 1,392 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sse4.1"` | 131 | <0.001% | 72 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sse3"` | 28 | <0.001% | 27 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+ssse3"` | 27 | <0.001% | 25 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+f16c"` | 18 | <0.001% | 6 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+aes"` | 7 | <0.001% | 1 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+waitpkg"` | 5 | <0.001% | 5 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sha"` | 4 | <0.001% | 1 |
| `"target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+popcnt"` | 1 | <0.001% | 1 |

### `declare`: linkage

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `external` | 2,795,275 | 100.0% | 21,942 |

### `declare`: keywords before the name

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `dllimport` | 2,137,049 | 69.5% | 21,102 |
| `dso_local` | 543,949 | 17.7% | 20,812 |
| `zeroext` | 354,245 | 11.5% | 19,421 |
| `nonnull` | 26,277 | 0.9% | 14,216 |
| `noundef` | 14,533 | 0.5% | 14,216 |

### `declare`: parameter attributes

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `sret(...)` | 377,195 | 37.0% | 13,514 |
| `align 8` | 297,759 | 29.2% | 13,514 |
| `zeroext` | 264,662 | 26.0% | 18,523 |
| `align 4` | 69,354 | 6.8% | 12,971 |
| `align 16` | 5,379 | 0.5% | 1,529 |
| `align 1` | 4,187 | 0.4% | 3,070 |
| `align 2` | 516 | 0.1% | 230 |

### `declare`: keywords after the parameters

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `returns_twice` | 1 | 100.0% | 1 |

### Personality functions

|  | count | share | modules |
|---|---:|---:|---:|
| `__CxxFrameHandler3` | 2,315,753 | 100.0% | 20,455 |
| `__C_specific_handler` | 22 | <0.001% | 15 |

### COMDAT selection kinds

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| `any` | 35,859,885 | 100.0% | 23,064 |

### Other module-level lines

|  | count | share | modules (at least) |
|---|---:|---:|---:|
| target datalayout | 23,080 | 49.8% | 23,080 |
| target triple | 23,080 | 49.8% | 23,080 |
| ; not generated: (a function or initializer the frontend left out) | 116 | 0.3% | 3 |
| ; (comment) | 115 | 0.2% | 15 |

## Global variables

"Constant" is a `constant`; "zero" is a `global` whose initializer is all zero (it needs no bytes in the object); "writable" is any other `global`. An address held is a relocation the object carries.

|  |  |
|---|---:|
| definitions | 22,354,128 |
| declarations | 6,523,296 |
| bytes | 434,623,949 |
| constant definitions | 21,121,522 |
| constant bytes | 396,648,237 |
| writable definitions | 316,869 |
| writable bytes | 10,988,431 |
| zero definitions | 915,737 |
| zero bytes | 26,987,281 |
| definitions that hold addresses | 1,350,150 |
| addresses held | 66,697,242 |
| bytes of definitions that hold addresses | 91,839,464 |

### Forms

| keywords | count | share | modules |
|---|---:|---:|---:|
| `linkonce_odr dso_local comdat constant` | 15,243,956 | 52.8% | 23,063 |
| `external dllimport global` | 5,503,524 | 19.1% | 23,048 |
| `private unnamed_addr constant` | 5,109,676 | 17.7% | 23,049 |
| `external dso_local global` | 1,007,591 | 3.5% | 23,064 |
| `linkonce_odr dso_local comdat global` | 572,438 | 2.0% | 23,048 |
| `internal global` | 525,081 | 1.8% | 21,429 |
| `linkonce_odr dso_local unnamed_addr comdat constant` | 412,424 | 1.4% | 18,357 |
| `dso_local constant` | 153,728 | 0.5% | 7,418 |
| `internal constant` | 110,959 | 0.4% | 23,049 |
| `dso_local global` | 66,944 | 0.2% | 10,547 |
| `weak_odr dso_local comdat constant` | 57,496 | 0.2% | 23,037 |
| `weak_odr dso_local comdat global` | 23,615 | 0.1% | 23,051 |
| `appending global` | 21,328 | 0.1% | 21,328 |
| `weak_odr dso_local dllexport unnamed_addr comdat constant` | 16,582 | 0.1% | 1,203 |
| `external thread_local global` | 11,501 | <0.1% | 11,501 |
| `linkonce_odr comdat constant` | 10,695 | <0.1% | 28 |
| `dso_local dllexport global` | 8,697 | <0.1% | 1,923 |
| `linkonce_odr dso_local thread_local comdat global` | 5,964 | <0.1% | 1,260 |
| `linkonce_odr comdat global` | 4,037 | <0.1% | 334 |
| `linkonce_odr thread_local comdat global` | 3,563 | <0.1% | 1,260 |
| `private unnamed_addr comdat constant` | 2,503 | <0.1% | 28 |
| `unnamed_addr alias` | 2,503 | <0.1% | 28 |
| `linkonce_odr unnamed_addr section comdat constant` | 1,402 | <0.1% | 235 |
| `internal unnamed_addr constant` | 926 | <0.1% | 394 |
| `weak_odr dso_local dllexport comdat global` | 672 | <0.1% | 524 |
| `dso_local dllexport constant` | 602 | <0.1% | 181 |
| `weak_odr dso_local dllexport comdat constant` | 546 | <0.1% | 376 |
| `external constant` | 334 | <0.1% | 334 |
| `external dso_local constant` | 252 | <0.001% | 252 |
| `internal thread_local global` | 144 | <0.001% | 74 |
| `external dso_local thread_local global` | 94 | <0.001% | 75 |
| `dso_local thread_local global` | 93 | <0.001% | 73 |
| `appending section global` | 27 | <0.001% | 27 |
| `internal section constant` | 27 | <0.001% | 27 |
| `weak_odr dso_local thread_local comdat global` | 3 | <0.001% | 3 |

### Alignment

|  | count | share |
|---|---:|---:|
| 4 | 11,287,973 | 39.1% |
| 1 | 8,700,761 | 30.2% |
| 8 | 4,729,739 | 16.4% |
| 2 | 2,135,406 | 7.4% |
| 16 | 1,984,078 | 6.9% |
| 64 | 644 | <0.1% |
| 128 | 414 | <0.1% |
| 32 | 1 | <0.001% |

### Types

|  | count | share | modules |
|---|---:|---:|---:|
| `i32` | 9,953,040 | 34.5% | 23,057 |
| `[N x i8]` | 9,324,090 | 32.3% | 23,062 |
| `i8` | 2,320,405 | 8.0% | 23,048 |
| `[N x i16]` | 2,048,294 | 7.1% | 23,044 |
| `ptr` | 1,554,832 | 5.4% | 23,056 |
| `i64` | 1,130,041 | 3.9% | 23,064 |
| `float` | 743,250 | 2.6% | 23,060 |
| `[N x ptr]` | 474,150 | 1.6% | 21,625 |
| `<{ ptr }>` | 427,446 | 1.5% | 23,044 |
| `double` | 232,601 | 0.8% | 23,060 |
| `<{ ptr, ptr, ptr, [N x i8] }>` | 142,733 | 0.5% | 16,301 |
| `[N x i32]` | 130,071 | 0.5% | 23,010 |
| `i16` | 76,317 | 0.3% | 19,265 |
| `<{ ptr, [N x i8] }>` | 34,185 | 0.1% | 5,500 |
| `<{ ptr, ptr }>` | 30,375 | 0.1% | 4,909 |
| `<{ ptr, [N x i8], ptr }>` | 27,120 | 0.1% | 3,625 |
| `<{ ptr, [N x i8], ptr, [N x i8], ptr }>` | 26,790 | 0.1% | 3,625 |
| `<{ ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr }>` | 26,023 | 0.1% | 4,006 |
| `<...(long)` | 25,661 | 0.1% | 5,391 |
| `[N x { i32, ptr, ptr }]` | 21,328 | 0.1% | 21,328 |
| `<{ ptr, [N x i8], ptr, ptr, [N x i8], ptr }>` | 20,027 | 0.1% | 3,304 |
| `<{ ptr, ptr, ptr, ptr, ptr, ptr }>` | 17,975 | 0.1% | 3,691 |
| `<{ ptr, [N x i8], ptr, [N x i8] }>` | 16,786 | 0.1% | 2,172 |
| `<{ ptr, ptr, ptr, ptr }>` | 14,804 | 0.1% | 3,959 |
| `<{ ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr }>` | 12,767 | <0.1% | 2,626 |
| `<{ ptr, [N x i8], ptr, ptr, ptr, [N x i8], ptr }>` | 7,851 | <0.1% | 2,689 |
| `<{ [N x i8], ptr, ptr, ptr, ptr }>` | 7,380 | <0.1% | 2,283 |
| `{ ptr, ptr, [N x i8] }` | 4,037 | <0.1% | 334 |
| `{ i32, i32, i32, i32, i32, i32, i32 }` | 3,646 | <0.1% | 252 |
| `{ i32, i32, i32, i32 }` | 2,974 | <0.1% | 252 |
| (53 more, in the data file) | 20,425 | 0.1% |  |

### Keywords in initializers

Counted once for each variable whose initializer has the word.

|  | count | share | modules |
|---|---:|---:|---:|
| `zeroinitializer` | 720,997 | 86.4% | 22,736 |
| `null` | 51,776 | 6.2% | 21,444 |
| `nsw` | 12,097 | 1.4% | 252 |
| `nuw` | 12,097 | 1.4% | 252 |
| `ptrtoint` | 12,097 | 1.4% | 252 |
| `sub` | 12,097 | 1.4% | 252 |
| `trunc` | 12,097 | 1.4% | 252 |
| `pt` | 474 | 0.1% | 419 |
| `cancel` | 403 | <0.1% | 5 |
| `p` | 366 | <0.1% | 314 |
| `auto` | 222 | <0.1% | 34 |
| `execute` | 30 | <0.1% | 1 |
| `i` | 24 | <0.1% | 24 |
| `lambd` | 20 | <0.1% | 8 |
| `la` | 14 | <0.1% | 7 |
| `ge` | 13 | <0.1% | 13 |
| `lam` | 7 | <0.001% | 6 |
| `aut` | 6 | <0.001% | 1 |
| `l` | 5 | <0.001% | 4 |
| `lamb` | 4 | <0.001% | 4 |
| (7 more, in the data file) | 12 | <0.1% |  |

### Constant expressions in initializers

|  | count | share | modules |
|---|---:|---:|---:|
| `ptrtoint` | 52,706 | 50.0% | 252 |
| `sub` | 26,385 | 25.0% | 252 |
| `trunc` | 26,385 | 25.0% | 252 |

### Sections

|  | count | share | modules |
|---|---:|---:|---:|
| `.xdata` | 1,402 | 96.3% | 235 |
| `.CRT$XDU` | 27 | 1.9% | 27 |
| `llvm.metadata` | 27 | 1.9% | 27 |

### LLVM's own variables

|  | count | share | modules |
|---|---:|---:|---:|
| `llvm.global_ctors` | 21,328 | 99.9% | 21,328 |
| `llvm.used` | 27 | 0.1% | 27 |

## Metadata

The suite runs without debug information, as the benchmark builds do, so these modules carry only linker options.

### Named metadata

|  | count | share | modules |
|---|---:|---:|---:|
| `llvm.linker.options` | 23,061 | 100.0% | 23,061 |

### Node kinds

|  | count | share | modules |
|---|---:|---:|---:|
| `tuple` | 149,759 | 100.0% | 23,061 |

### Linker options and strings

|  | count | share | modules |
|---|---:|---:|---:|
| `/FAILIFMISMATCH` | 102,912 | 68.7% | 23,060 |
| `/DEFAULTLIB` | 23,767 | 15.9% | 23,060 |
| `/alternatename` | 23,053 | 15.4% | 23,051 |
| `/include` | 27 | <0.1% | 27 |

### With debug information

180 compiles spread evenly over the suite (one in 128), run again with debug information on: 8.0 GB of text, 44 MB a module on average.

#### Named metadata

|  | count | share | modules |
|---|---:|---:|---:|
| `llvm.dbg.cu` | 180 | 33.3% | 180 |
| `llvm.linker.options` | 180 | 33.3% | 180 |
| `llvm.module.flags` | 180 | 33.3% | 180 |

#### Node kinds

|  | count | share | modules |
|---|---:|---:|---:|
| `DISubprogram` | 29,556,804 | 43.3% | 179 |
| `DISubroutineType` | 19,646,066 | 28.8% | 180 |
| `DIDerivedType` | 13,951,455 | 20.4% | 179 |
| `DICompositeType` | 3,069,444 | 4.5% | 179 |
| `DIEnumerator` | 1,035,806 | 1.5% | 177 |
| `DILocation` | 442,904 | 0.6% | 179 |
| `DILocalVariable` | 280,914 | 0.4% | 179 |
| `DIFile` | 159,780 | 0.2% | 180 |
| `DISubrange` | 47,212 | 0.1% | 177 |
| `DINamespace` | 27,714 | <0.1% | 177 |
| `DIBasicType` | 3,068 | <0.1% | 179 |
| `tuple` | 1,703 | <0.1% | 180 |
| `DICompileUnit` | 180 | <0.001% | 180 |

#### Tags, flags and other enumerators

|  | count | share | modules |
|---|---:|---:|---:|
| `DIFlagPublic` | 29,607,471 | 48.0% | 179 |
| `DW_TAG_member` | 4,550,997 | 7.4% | 179 |
| `DIFlagPrivate` | 3,013,986 | 4.9% | 177 |
| `DW_TAG_reference_type` | 2,660,814 | 4.3% | 177 |
| `DW_TAG_pointer_type` | 2,290,583 | 3.7% | 179 |
| `DIFlagTypePassByValue` | 2,213,736 | 3.6% | 179 |
| `DIFlagProtected` | 2,067,009 | 3.3% | 177 |
| `DIFlagStaticMember` | 1,807,021 | 2.9% | 177 |
| `DW_TAG_class_type` | 1,804,590 | 2.9% | 179 |
| `DW_TAG_const_type` | 1,651,542 | 2.7% | 177 |
| `DIFlagArtificial` | 1,650,471 | 2.7% | 179 |
| `DIFlagObjectPointer` | 1,617,325 | 2.6% | 179 |
| `DW_TAG_typedef` | 1,260,412 | 2.0% | 177 |
| `DISPFlagVirtual` | 1,159,423 | 1.9% | 179 |
| `DW_TAG_structure_type` | 1,016,979 | 1.6% | 177 |
| `DW_TAG_rvalue_reference_type` | 781,599 | 1.3% | 177 |
| `DW_TAG_inheritance` | 753,230 | 1.2% | 179 |
| `DIFlagFwdDecl` | 674,061 | 1.1% | 177 |
| `DIFlagBitField` | 337,786 | 0.5% | 176 |
| `DIFlagPrototyped` | 139,419 | 0.2% | 179 |
| `DISPFlagDefinition` | 139,419 | 0.2% | 179 |
| `DISPFlagOptimized` | 139,419 | 0.2% | 179 |
| `DIFlagEnumClass` | 134,435 | 0.2% | 177 |
| `DW_TAG_enumeration_type` | 134,435 | 0.2% | 177 |
| `DW_TAG_union_type` | 66,228 | 0.1% | 177 |
| `DW_TAG_array_type` | 47,212 | 0.1% | 177 |
| `DW_TAG_volatile_type` | 1,743 | <0.1% | 160 |
| `DW_ATE_unsigned` | 771 | <0.1% | 177 |
| `DW_ATE_signed` | 705 | <0.1% | 177 |
| `DW_TAG_ptr_to_member_type` | 535 | <0.001% | 49 |
| `DIFlagVector` | 362 | <0.001% | 170 |
| `DW_ATE_float` | 354 | <0.001% | 177 |
| `DW_ATE_UTF` | 353 | <0.001% | 176 |
| `DW_ATE_signed_char` | 353 | <0.001% | 177 |
| `DW_LANG_C_plus_plus_14` | 180 | <0.001% | 180 |
| `FullDebug` | 180 | <0.001% | 180 |
| `DW_ATE_boolean` | 179 | <0.001% | 179 |
| `DW_TAG_unspecified_type` | 177 | <0.001% | 177 |
| `DW_ATE_unsigned_char` | 176 | <0.001% | 176 |
| `DIFlagVirtual` | 15 | <0.001% | 1 |
| `NoDebug` | 2 | <0.001% | 2 |

#### Fields of each node kind

|  | count | share | modules |
|---|---:|---:|---:|
| `DISubprogram.flags` | 29,556,804 | 11.3% | 179 |
| `DISubprogram.name` | 29,556,804 | 11.3% | 179 |
| `DISubprogram.scope` | 29,556,804 | 11.3% | 179 |
| `DISubprogram.spFlags` | 29,556,804 | 11.3% | 179 |
| `DISubprogram.type` | 29,556,804 | 11.3% | 179 |
| `DISubroutineType.types` | 19,646,066 | 7.5% | 180 |
| `DIDerivedType.baseType` | 13,951,455 | 5.3% | 179 |
| `DIDerivedType.tag` | 13,951,455 | 5.3% | 179 |
| `DIDerivedType.size` | 9,655,346 | 3.7% | 179 |
| `DIDerivedType.flags` | 6,829,529 | 2.6% | 179 |
| `DIDerivedType.scope` | 6,524,562 | 2.5% | 179 |
| `DIDerivedType.name` | 5,755,527 | 2.2% | 179 |
| `DIDerivedType.offset` | 4,641,899 | 1.8% | 179 |
| `DICompositeType.tag` | 3,069,444 | 1.2% | 179 |
| `DICompositeType.flags` | 3,022,594 | 1.2% | 179 |
| `DICompositeType.name` | 3,022,232 | 1.2% | 179 |
| `DICompositeType.file` | 2,870,355 | 1.1% | 179 |
| `DICompositeType.line` | 2,870,355 | 1.1% | 179 |
| `DICompositeType.identifier` | 2,832,542 | 1.1% | 179 |
| `DICompositeType.elements` | 2,395,383 | 0.9% | 179 |
| `DICompositeType.size` | 2,395,383 | 0.9% | 179 |
| `DICompositeType.scope` | 1,671,417 | 0.6% | 177 |
| `DIDerivedType.file` | 1,258,213 | 0.5% | 177 |
| `DIDerivedType.line` | 1,258,213 | 0.5% | 177 |
| `DIEnumerator.name` | 1,035,806 | 0.4% | 177 |
| `DIEnumerator.value` | 1,035,806 | 0.4% | 177 |
| `DILocation.line` | 442,904 | 0.2% | 179 |
| `DILocation.scope` | 442,904 | 0.2% | 179 |
| `DIDerivedType.extraData` | 338,321 | 0.1% | 176 |
| `DILocalVariable.name` | 280,914 | 0.1% | 179 |
| `DILocalVariable.scope` | 280,914 | 0.1% | 179 |
| `DILocalVariable.type` | 280,914 | 0.1% | 179 |
| `DILocalVariable.arg` | 216,478 | 0.1% | 179 |
| `DIFile.directory` | 159,780 | 0.1% | 180 |
| `DIFile.filename` | 159,780 | 0.1% | 180 |
| `DISubprogram.file` | 139,419 | 0.1% | 179 |
| `DISubprogram.line` | 139,419 | 0.1% | 179 |
| `DISubprogram.linkageName` | 139,419 | 0.1% | 179 |
| `DISubprogram.scopeLine` | 139,419 | 0.1% | 179 |
| `DISubprogram.unit` | 139,419 | 0.1% | 179 |
| `DILocalVariable.flags` | 92,023 | <0.1% | 179 |
| `DICompositeType.baseType` | 47,212 | <0.1% | 177 |
| `DISubrange.count` | 47,212 | <0.1% | 177 |
| `DINamespace.scope` | 27,714 | <0.1% | 177 |
| `DINamespace.name` | 27,710 | <0.1% | 177 |
| `DIBasicType.name` | 3,068 | <0.1% | 179 |
| `DIBasicType.encoding` | 2,891 | <0.1% | 179 |
| `DIBasicType.size` | 2,891 | <0.1% | 179 |
| `DICompileUnit.emissionKind` | 180 | <0.001% | 180 |
| `DICompileUnit.file` | 180 | <0.001% | 180 |
| `DICompileUnit.isOptimized` | 180 | <0.001% | 180 |
| `DICompileUnit.language` | 180 | <0.001% | 180 |
| `DICompileUnit.nameTableKind` | 180 | <0.001% | 180 |
| `DICompileUnit.producer` | 180 | <0.001% | 180 |
| `DICompileUnit.runtimeVersion` | 180 | <0.001% | 180 |
| `DICompileUnit.splitDebugInlining` | 180 | <0.001% | 180 |
| `DIBasicType.tag` | 177 | <0.001% | 177 |

#### Debug intrinsics

|  | count | share | modules |
|---|---:|---:|---:|
| `  call void @llvm.dbg.declare(metadata ptr %, metadata !N, metadata !DIExpression()), !dbg !N` | 280,914 | 99.9% | 179 |
| `declare void @llvm.dbg.declare(metadata, metadata, metadata)` | 179 | 0.1% | 179 |

## Measures for Unreal-specific speed-ups

### Cold code

|  | instructions | share of all | in | modules |
|---|---:|---:|---:|---:|
| instructions in blocks that call `llvm.debugtrap` (the failing side of `check` and `ensure`) | 3,615,014 | 0.9% | 1,205,004 blocks | 20,153 |
| instructions in blocks that end in `unreachable` | 132,677 | <0.1% | 114,259 blocks | 17,095 |
| instructions from a `cleanuppad` to its `cleanupret` (exception cleanup) | 30,136,906 | 7.7% | 4,932,945 pads | 20,455 |
| instructions in start-up functions (dynamic initializers, their `atexit` destructors, and `llvm.global_ctors` entries), from a sample of 1,442 modules | 160,314 | 0.6% of the sample | 28,757 functions | 1,334 |
| `invoke` instructions (calls with an unwind edge) | 9,599,578 | 2.5% |  |  |

Calls of functions whose name says failure, assertion or logging (the slow side of `check`, `ensure` and `UE_LOG`):

| function | count | share | modules |
|---|---:|---:|---:|
| `CheckVerifyFailedImpl2` | 1,033,945 | 1.5% | 19,898 |
| `CheckEnsureFailed` | 170,533 | 0.3% | 15,572 |
| `EnsureFailed` | 134,598 | 0.2% | 14,326 |
| `CastLogError` | 13,320 | <0.1% | 4,367 |
| `CeilLogTwo` | 6,994 | <0.1% | 6,702 |
| `AssertIfInConstructor` | 6,052 | <0.1% | 2,699 |
| `ProcessLowLevelFatalError` | 5,152 | <0.1% | 694 |
| `ConditionallyBreakOnTestFail` | 5,019 | <0.1% | 72 |
| `EnsureAdditionalCapacity` | 4,288 | <0.1% | 2,260 |
| `LogNotLoadedObjectNotOnGameThread` | 3,954 | <0.1% | 659 |
| `Loge` | 3,914 | <0.1% | 2,028 |
| `EnsureNulTerminated` | 2,080 | <0.1% | 1,906 |
| (1507 more, in the data file) | 19,177 | <0.1% |  |

(Share is of all calls and invokes.)

### UHT-generated files (`.gen.cpp`)

|  | modules | IR text, MB | functions | instructions | share of instructions | global definitions | constant data bytes | other data bytes | addresses in data |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `.gen.cpp` files | 1,548 | 461 | 257,585 | 2,721,636 | 0.7% | 1,240,290 | 14,329,351 | 1,034,737 | 1,789,707 |
| all other files | 21,532 | 33,917 | 20,605,774 | 386,640,754 | 99.3% | 21,113,838 | 382,318,886 | 36,940,975 | 64,907,535 |

Instructions of `.gen.cpp` files by linkage: `linkonce_odr` 72.6%, `external` 13.4%, `internal` 8.3%, `external+dllexport` 5.2%, `weak_odr` 0.2%, `weak_odr+dllexport` 0.2%.

Instructions of all other files by linkage: `linkonce_odr` 84.0%, `external` 6.9%, `internal` 4.6%, `external+dllexport` 4.0%, `weak_odr+dllexport` 0.3%, `weak_odr` 0.3%.

### Copies of inline functions

Every `linkonce_odr` function of every module, over 965 module groups (a DLL, a program or a static library). "One per group" is what is left if each group compiled each function once; "one per build" if the whole build did. "By name" is what the linker does (it keeps one definition of a name). "By name and body" also tells apart copies of one name whose instructions differ once names and values are taken out, so it is the floor for a cache keyed by a function's content.

|  | functions | share | instructions | share of inline | share of all instructions |
|---|---:|---:|---:|---:|---:|
| compiled today | 19,388,941 | 100.0% | 326,713,645 | 100.0% | 83.9% |
| one per group, by name | 7,276,605 | 37.5% | 137,769,434 | 42.2% | 35.4% |
| one per group, by name and body | 7,276,620 | 37.5% | 137,770,735 | 42.2% | 35.4% |
| one per build, by name | 4,299,936 | 22.2% | 84,904,236 | 26.0% | 21.8% |
| one per build, by name and body | 4,299,978 | 22.2% | 84,906,450 | 26.0% | 21.8% |

Inline functions by the number of modules that define them:

| modules that define it | function names | share | instructions over all copies | share |
|---|---:|---:|---:|---:|
| 1 | 3,609,563 | 83.9% | 72,065,187 | 22.1% |
| 2 to 3 | 429,575 | 10.0% | 18,599,364 | 5.7% |
| 4 to 7 | 137,796 | 3.2% | 12,318,297 | 3.8% |
| 8 to 15 | 57,890 | 1.3% | 11,045,423 | 3.4% |
| 16 to 31 | 28,650 | 0.7% | 11,124,494 | 3.4% |
| 32 to 63 | 15,403 | 0.4% | 11,690,270 | 3.6% |
| 64 to 127 | 8,919 | 0.2% | 15,300,060 | 4.7% |
| 128 to 255 | 5,251 | 0.1% | 15,827,898 | 4.8% |
| 256 to 511 | 2,320 | 0.1% | 12,153,316 | 3.7% |
| 512 to 1023 | 2,355 | 0.1% | 30,563,647 | 9.4% |
| 1024 to 2047 | 1,080 | <0.1% | 26,911,827 | 8.2% |
| 2048 to 4095 | 649 | <0.1% | 23,070,245 | 7.1% |
| 4096 to 8191 | 238 | <0.1% | 21,818,583 | 6.7% |
| 8192 to 16383 | 156 | <0.1% | 29,337,725 | 9.0% |
| 16384 to 32767 | 91 | <0.1% | 14,887,309 | 4.6% |

### Where function definitions are written

From the 180 compiles run with debug information: each defined function by the file its definition is in. A header "the shared PCH has" is any file the compile's shared PCH header reads; a function with no location is one the compiler makes (implicit special members, initializers of variables, thunks).

| definition is in | functions | instructions | share | of them inline (`linkonce_odr`) | not inline |
|---|---:|---:|---:|---:|---:|
| a header the shared PCH has | 102,241 | 1,940,865 | 57.6% | 1,878,135 | 62,730 |
| a header the shared PCH does not have | 31,320 | 657,569 | 19.5% | 611,132 | 46,437 |
| the job's own source | 5,104 | 393,840 | 11.7% | 49,056 | 344,784 |
| no location | 39,983 | 360,024 | 10.7% | 337,425 | 22,599 |
| a UHT file (.gen.cpp or .generated.h) | 754 | 18,549 | 0.6% | 1,192 | 17,357 |

Shared PCH of the sampled compiles: `SharedPCH.UnrealEd.Cpp20.h` 121, `(none)` 26, `SharedPCH.CoreUObject.Cpp20.h` 17, `SharedPCH.Slate.Cpp20.h` 7, `SharedPCH.Core.Cpp20.h` 6, `SharedPCH.Engine.Cpp20.h` 3.

## LLVM compile-time baselines

3,587 modules were compiled by LLVM at each level: every compile of 129 module groups, one group in 8 chosen by a hash of its name. They hold 51,826,820 instructions, 13.3% of the suite's. 5 more modules LLVM did not take at some level and are left out. Times are CPU seconds (user plus system) of the clang process, four at a time on four cores.

|  | CPU s | against -O2 | mean a module | instructions a CPU second | whole suite, estimated CPU s | objects, MB |
|---|---:|---:|---:|---:|---:|---:|
| read, verify and write bitcode (no code generated) | 210 | 0.10x | 58.7 ms | 246,323 | 1,581 |  |
| `-O0` | 559 | 0.26x | 156 ms | 92,745 | 4,198 | 1,919 |
| `-O1` | 1,865 | 0.86x | 520 ms | 27,790 | 14,011 | 769 |
| `-O2` (what the build uses) | 2,156 | 1.00x | 601 ms | 24,034 | 16,200 | 763 |
| our frontend on the same compiles, for scale | 3,284 | 1.52x | 915 ms |  | 22,955 |  |

The whole-suite estimate scales the timed modules by instructions; the frontend's row is measured over the whole suite. The suite runs the frontend from source with no PCH image, so its row is not what a build pays.

### By module size

| instructions in the module | modules | share of instructions | read | -O0 | -O1 | -O2 | share of -O2 time | -O2 over -O0 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| under 1,000 | 456 | 0.6% | 7.0 | 9.5 | 15.5 | 16.7 | 0.8% | 1.8x |
| 1,000 to 9,999 | 1,732 | 16.0% | 49.1 | 99.5 | 250 | 290 | 13.4% | 2.9x |
| 10,000 to 49,999 | 1,180 | 47.5% | 90.6 | 255 | 826 | 962 | 44.6% | 3.8x |
| 50,000 to 199,999 | 215 | 34.1% | 60.4 | 184 | 724 | 832 | 38.6% | 4.5x |
| 200,000 and over | 4 | 1.8% | 3.3 | 10.8 | 49.9 | 56.2 | 2.6% | 5.2x |

### Spread of a module's time

| CPU s a module | 10th percentile | median | 90th | 99th | largest |
|---|---:|---:|---:|---:|---:|
| read | 0.016 | 0.035 | 0.118 | 0.388 | 1.1 |
| -O0 | 0.023 | 0.077 | 0.356 | 1.155 | 3.2 |
| -O1 | 0.039 | 0.207 | 1.241 | 4.799 | 15.3 |
| -O2 | 0.042 | 0.244 | 1.448 | 5.395 | 16.9 |

### UHT-generated files

|  | modules | share of instructions | read | -O0 | -O1 | -O2 |
|---|---:|---:|---:|---:|---:|---:|
| `.gen.cpp` files | 211 | 0.7% | 4.4 (2.1%) | 7.2 (1.3%) | 17.4 (0.9%) | 19.0 (0.9%) |
| all other files | 3,376 | 99.3% | 206 (97.9%) | 552 (98.7%) | 1,848 (99.1%) | 2,137 (99.1%) |

### COMDAT sections a link throws away

From the objects of the 127 timed groups whose every compile gave an object. A COMDAT section's bytes are its own and those of the sections tied to it (unwind data); "kept" is one copy of each COMDAT symbol in a group, the rest is what the linker reads and discards. Bytes are section contents, without symbols or relocations.

|  | objects | object files, MB | section contents, MB | in COMDATs, MB | share | discarded, MB | share of COMDAT bytes | share of COMDAT symbols | median group's discarded share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| -O0 | 2,901 | 1,723 | 432 | 425 | 98.4% | 212 | 50.0% | 76.8% | 40% |
| -O1 | 2,901 | 700 | 213 | 209 | 97.9% | 76 | 36.4% | 46.5% | 29% |
| -O2 | 2,901 | 694 | 213 | 208 | 97.9% | 76 | 36.4% | 46.1% | 29% |
