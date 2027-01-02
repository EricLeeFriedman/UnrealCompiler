# Testing a backend: the object runner and the differential driver

Our own backend takes a module and writes a Windows x64 object. LLVM can do the same, so for
every module there is a reference answer: the object LLVM writes. This page describes the two
tools that use it. They need no Windows, no linker and no Unreal build, and run in seconds on any
Linux x86-64 machine.

- `jcc-objrun` loads Windows x64 COFF objects on Linux and runs them.
- The backend suites of `tests/conformance/conformance.py` compile each module with a reference
  backend and with a candidate, run both objects, and report the first difference.

Unless told otherwise, the candidate is LLVM at `-O0` and the reference is LLVM at `-O2`. Two
code generators that share little are compared on every program, which proves the tools themselves.
`--candidate ours` or `ours-opt` points them at our own backend.

## Running it

```sh
python3 build.py --compiler clang++
python3 tests/conformance/conformance.py fetch --cache ~/conformance-cache
python3 tests/conformance/conformance.py run backend-torture --cache ~/conformance-cache --out bt.json
python3 tests/conformance/conformance.py check bt.json
python3 tests/conformance/conformance.py show bt.json      # every test that did not pass, with why
```

| Suite | Modules |
|---|---|
| `backend-torture` | GCC's C torture tests |
| `backend-singlesource` | llvm-test-suite's single-file C programs |
| `backend-singlesource-cxx` | its C++ programs, with the exceptions they throw |
| `backend-cases` | the modules recorded in `tests/ir/cases`, each run through its `run()` |

Options:

- `--reference B` and `--candidate B`: a backend is `llvm-O0`, `llvm-O1`, `llvm-O2`, `printed-O0`,
  `printed-O2` ([our IR in the middle](#our-ir-in-the-middle)), `interp`
  ([the interpreter](#the-interpreter)), `ours` ([our code generator](#our-own-backend)), `ours-on-O2` (the same, given
  each module as LLVM's `-O2` passes leave it: our code generator alone, on optimized code), `ours-opt` (our own backend with
  [its optimizer](backend/optimizer.md)), `opt-O0` and `opt-interp` (the module our optimizer made, compiled by LLVM at `-O0` or
  interpreted: our optimizer alone; `JCC_OPT_FLAGS=--no-pass=ir` and the like go to it), or a command with `{in}` and `{out}` in it, such as `"build/release/bin/jcc-backend {in} -o {out}"`. A command
  needs `--candidate-name`, which names its baseline. The defaults are `llvm-O2` and `llvm-O0`.
- `--ir clang` (the default) or `--ir jcc`: whose module of each program the backends compile.
  With clang's module a backend fault cannot be taken for a frontend fault. With ours
  (`--jcc-frontend`), the backend sees the IR it will see in a real build.
- `--only <text>`, `--skip <text>` (give `check` the same `--skip`), `--jobs N`, `--objrun <exe>`,
  `--candidate-timeout <seconds>`.

`check` compares a run with `tests/conformance/baseline/<suite>.<ir>.<candidate>.txt`, the tests
that passed when it was last updated, and fails if any of them no longer passes. `check --update`
records the ones that pass now. CI runs all seven combinations (the "Backend suites" job) on `main` after
merges, and on a pull request that changes the backend, the object runner or the suites' runner: LLVM makes the
code on both sides here, and what a change to the frontend breaks shows in the other backend jobs too. Those run on every pull
request, except on one labelled `errors-only`: it only adds errors or warnings, and they run on `main` after it
(a run there covers every merge since the last one that passed).

One module by hand:

```sh
python3 tools/backend/backends.py llvm-O2 module.ll [--entry '?run@@YAHXZ']
build/release/bin/jcc-objrun a.obj b.obj -- program arguments
```

## What a test's result means

The reference object is run twice. A test is **not counted** when it says nothing about the
candidate: clang rejects the program, the reference object does not load (it needs a function the
runner's C library lacks), the reference is ended by a signal or runs out of time, or its two runs
differ. Every other test is counted, and its candidate must exit with the same status and write
the same output.

| Status | Meaning |
|---|---|
| `pass` | same exit status, same stdout and stderr |
| `compile` | the candidate did not write an object |
| `load` | the runner refused the candidate's object: an undefined or twice defined symbol, a malformed object |
| `crash` | the candidate's program was ended by a signal; the detail names the function it was in |
| `timeout` | still running after 180 seconds (1,800 for the interpreter) |
| `exit` | a different exit status |
| `output` | different output; the detail has the first line that differs |
| `unsupported` | the candidate's program threw an exception nothing caught, its unwind tables could not be followed (the detail says where), or it needs something the interpreter does not do |

## The object runner

```
jcc-objrun [--entry <symbol>] <a.obj> [<b.obj> ...] [-- <program arguments>]
```

It places the objects in one block of memory as a linker would, binds what they leave undefined
to a stand-in C runtime, runs the initializers and calls `main`. With `--entry` it calls the named
function as `int f(void)` and prints what it returns. The source is `tests/objrun`.

What it does as a linker does:

- Several objects, with one copy of each COMDAT section kept (the first, or the largest when the
  section asks for that), associative sections following the section they name, common symbols,
  weak externals and `__imp_` imports resolved among the objects.
- Sections ordered by name, so `.CRT$XCA` to `.CRT$XCZ` and `.tls$` are contiguous. The functions
  in `.CRT$XI*`, `.CRT$XC*` and `.CRT$XD*` run before `main`, in that order.
- Relocations `ADDR64`, `ADDR32NB`, `REL32` to `REL32_5` and `SECREL`. Objects in the "bigobj"
  format and sections with more than 65,535 relocations are read.
- Thread-local variables, found through `gs:[0x58]` and `_tls_index` as Windows code finds them.

The stand-in runtime (`objrun_runtime.cpp`) is the C library that
`tests/conformance/sysroot/include` declares, plus what a compiler calls on its own: `__chkstk`,
128-bit division and conversions, complex multiplication and division, `operator new` and
`delete`, the guards of function-local statics, `atexit`, `dynamic_cast` and `typeid`, and exceptions. Every function takes its arguments the
Windows way. Where Windows and Linux differ, Windows wins: `long` is 32 bits, a `va_list` is a
pointer to 8-byte slots (so `printf` and `sscanf` read their arguments themselves), `rand()` is the
Windows runtime's generator, and callbacks such as `qsort`'s comparison are called the Windows way.

Two choices make runs repeatable:

- **Clocks count readings.** `clock`, `time`, `gettimeofday` and `clock_gettime` return one
  millisecond more on each reading, from a fixed start. A benchmark that prints how long it took
  prints the same on every run.
- **Fixed addresses.** The image is placed at `0x40000000` when that is free, and the runner is
  linked at a fixed low address so that `malloc` returns addresses below 4 GB. Old C that keeps a
  pointer in an `int` runs, and a program that prints an address prints the same one twice.

Exit status: the program's own; 120 when the objects could not be loaded; 121 when the program
needed what the runtime does not have or threw an exception nothing caught. The runner's own messages go to stderr and start with
`jcc-objrun:`. A program that faults is reported like this, and then ends by the same signal:

```
jcc-objrun: SIGSEGV in read_through+0x4 (main.c.obj), touching a null pointer
```

### Exceptions

C++ exceptions and structured ones (`__try`) work as on Windows, from what the objects say: the
unwind codes in `.xdata`, the C++ tables `__CxxFrameHandler3` reads and the scope tables
`__C_specific_handler` reads. A wrong table shows as wrong output, a crash, or one of the messages
below. The code is `tests/objrun/objrun_unwind.cpp`, and the top of that file says how it works.

- **C++**: `throw`, `throw;`, `catch` by value, reference, pointer and `...`, nested in every way, and
  destruction of the exception object. An exception that leaves a destructor called during
  unwinding, or a `noexcept` function, calls `std::terminate`.
- **Structured**: filters, `__except`, `__finally`, `RaiseException`, `_local_unwind`, exceptions raised
  inside filters and `__finally` blocks.
- **Hardware faults** in the program, or in the runtime on its behalf (`strlen` of a null pointer), are
  raised as the exception Windows has for them: access violation, division by zero, illegal
  instruction, breakpoint. A division that overflows is reported as a division by zero.
- **`longjmp`** unwinds the frames it leaves, so their destructors and `__finally` blocks run.
- **Callbacks.** An exception may pass through the runtime's own frames: out of `qsort`'s comparison
  and to the caller of `qsort`. A runtime function that calls back into the program links a `Crossing`
  around the call. A new one that does must too, or an exception in the callback finds no handler.

An exception nothing takes ends the program with a line that says what it was. A fault nothing
takes ends it by its signal, as before.

```
jcc-objrun: an uncaught C++ exception ended the program: struct app::Error
jcc-objrun: an uncaught structured exception 0xE0001234 ended the program, raised in main+0x21 (main.c.obj)
jcc-objrun: the unwind information leads outside the stack in read+0x1c (main.c.obj)
```

One thing to know when writing tables: an address is looked up as it is, as Windows does, and the
address of a waiting call is the one after it. If a guarded range starts right there, the call
counts as inside it. LLVM 20 writes such tables for nested `__finally` blocks at `-O2`, and the outer
block then runs twice, here and, going by how Windows looks addresses up, there. Our backend must keep an instruction between the two.

### What it does not do

- **Exceptions through interpreted functions.** The interpreter does not unwind.
- **Threads.** There is one thread.
- **The rest of the C++ library.** `tests/conformance/sysroot/include_cxx` has small stand-ins for the headers
  test programs use most (`<iostream>`, `<vector>`, `<string>`, `<exception>`), written for the tests. There
  is no `<map>`, `<deque>`, `<fstream>`, `<thread>` or `std::exception_ptr`.
- **`__CxxFrameHandler4`**, which our compiler does not use.
- **The rest of the C library.** A function that is missing is an undefined symbol, and the test is
  not counted. Add it to the table at the end of `objrun_runtime.cpp`, with a case in
  `tests/objrun/objrun_test.py`.
- **Other hosts.** It runs on Linux x86-64. On Windows, link the objects and run the program.

`tests/objrun/objrun_test.py` (the `objrun` test of `build.py test`) checks the runner against
programs whose output is written out in the test, at `-O0` and `-O2`, compiled and then
interpreted.

## Where the suites stand

On 2026-12-22, LLVM `-O0` against LLVM `-O2`, with clang 20.1.8 from LLVM's own release (the
version our modules are written for and the one CI fetches, so the reference does not change with
the runner's image):

| Suite | Modules from | Tests | Counted | Pass |
|---|---|---|---|---|
| GCC torture | clang | 1,708 | 1,485 | 1,482 |
| GCC torture | our frontend | 1,708 | 1,489 | 1,484 |
| llvm-test-suite C | clang | 391 | 228 | 228 |
| llvm-test-suite C | our frontend | 391 | 247 | 244 |
| Recorded modules (`tests/ir/cases`) | our frontend | 1,636 | 1,622 | 1,621 |
| llvm-test-suite C++ | clang | 123 | 97 | 97 |
| llvm-test-suite C++ | our frontend | 123 | 96 | 96 |

Two runs of every suite gave the same status for every test.

The tests that are counted and do not pass are differences between LLVM's own two levels, not
faults of the tools:

- `ieee/fp-cmp-7.c` and `medce-1.c` call a function that is never defined and rely on the
  optimizer removing the call. At `-O0` the call stays and the object does not load.
- `20031003-1.c` converts a `float` that is out of range to an `int`, which is undefined.
- With our frontend's modules, `20021127-1.c` defines its own `llabs`, which `-O2` replaces with
  the built-in because our modules do not mark calls `nobuiltin`; and clang crashes at `-O0`
  on `builtin-prefetch-1.c`.
- With our frontend's modules, `2008-07-13-InlineSetjmp.c` prints 10 at `-O0` (the right answer)
  and 1 at `-O2`: our modules do not mark the call of `setjmp` `returns_twice`. `mandel.c` prints
  a different number at the two levels, and `chomp.c` calls `scanf`, which the runtime lacks and
  only the `-O0` object still needs.
- `gnu_builtins_of_types_and_jumps_and_c_typing_rules_in_c` prints a different number at `-O0`.

Of the 26 C++ programs not counted with clang's modules, 13 need a header or a function the stand-in
library does not have, 6 use an integer extension LLVM removed, 5 use C++ of before 2011
(`std::set_unexpected`, `<ext/hash_map>`), and 2 need Intel's intrinsics header. Of the 102 programs that
pass on Windows (`singlesource-cxx`), 93 are counted here.

Most of the other tests that are not counted are not standalone programs (GCC's `builtins` folder needs a
second file), are rejected by clang (GNU extensions, K&R definitions clang refuses), or have
undefined behaviour that makes the `-O2` reference abort.

To prove that a wrong backend is caught, a candidate that turns every signed `<` into `<=` before
handing the module to LLVM was run over GCC torture: 146 of the 1,483 counted tests failed.

## Our IR in the middle

The candidates `printed-O0` and `printed-O2` read each module into the backend's own IR
([backend/ir.md](backend/ir.md)), verify it, split its coroutines ([backend/coroutines.md](backend/coroutines.md)), print it back as LLVM IR and hand that to LLVM. Against
LLVM `-O2` on the module itself (clang 20.1.8, 2026-12-22):

| Suite | Counted | Pass |
|---|---|---|
| `backend-torture`, clang's IR | 1,485 | 1,485 |
| `backend-torture`, our IR | 1,489 | 1,489 |
| `backend-singlesource`, clang's IR | 228 | 228 |
| `backend-singlesource`, our IR | 247 | 247 |
| `backend-cases` | 1,622 | 1,622 |

Every counted program passes. More programs are counted here than in the `-O0` runs above, because
the reference and the candidate are both `-O2` and the differences listed above do not arise.

## The interpreter

The candidate `interp` compiles nothing: `jcc-objrun` is given the module itself and runs it from
the backend's IR ([backend/interp.md](backend/interp.md)). The program must do what LLVM `-O2`'s
object of the same module does. This is the check that our IR means what LLVM IR means, and it is
what later stages are compared with one module at a time.

```sh
python3 tests/conformance/conformance.py run backend-torture --candidate interp --reference llvm-O2 \
    --cache ~/conformance-cache --out interp.json
```

The baselines are `tests/conformance/baseline/backend-*.interp.txt`. CI's "Backend interpreter"
job runs all five suites, leaving out `SingleSource/Benchmarks` and `UnitTests/Vector/build2.c`
(`--skip`): those programs are written to run for seconds compiled, and take over an hour between
them interpreted. The baselines hold them too, from a full run; `salsa20.c` from our frontend's
module needs `--candidate-timeout 3600` there, as it runs for over half an hour.
Against LLVM `-O2` (clang 20.1.8, 2026-12-22):

| Suite | Counted | Pass |
|---|---|---|
| `backend-torture`, clang's IR | 1,484 | 1,484 |
| `backend-torture`, our IR | 1,487 | 1,487 |
| `backend-singlesource`, clang's IR | 228 | 228 |
| `backend-singlesource`, our IR | 245 | 245 |
| `backend-cases` | 1,622 | 1,622 |

That is all 5,066. Two things in how the suites run the interpreter make that an honest number:

- **A function that holds inline assembly with text is compiled, not interpreted.** The harness
  splits such functions off with `tools/backend/split_module.py` and gives them to the reference
  backend; everything else in the module is interpreted, and the two halves run as one program.
  Three programs have one: `990413-2.c` (`fsqrt`), `gnu_inline_assembly` and
  `assembly_with_several_outputs_and_named_registers`.
- **A program on which LLVM's own levels disagree is not counted.** When the interpreter does not
  do what the `-O2` object does, the harness also runs LLVM's `-O0` object. If that differs from
  `-O2` too, the module does not have one meaning and no backend can be judged by it. That removes
  five results: `20031003-1.c` (both IRs) returns `poison`, and with our frontend's modules
  `20021127-1.c`, `2008-07-13-InlineSetjmp.c` and `mandel.c` are the differences between the
  levels listed above. A program the interpreter gets wrong while LLVM's levels agree is still a
  failure.

No program here throws, so these suites say nothing about exceptions under the interpreter, which
does not unwind.

## Mixed objects

`--mixed` gives each program to both backends at once. `tools/backend/split_module.py` splits
every module in two that link in its place: a random half of the functions (always the same half)
goes to the candidate, and everything else, the data included, to the reference. The objects are
loaded as one program, which must do what the reference's whole-module program does. That tests
what a whole-module run cannot: a call from one backend's code into the other's, in both
directions, with every kind of argument and return value the programs have, and data one defines
and the other reads.

```sh
python3 tests/conformance/conformance.py run backend-torture --mixed --candidate llvm-O0 \
    --cache ~/conformance-cache --out mixed.json
```

The baselines are `tests/conformance/baseline/backend-*.mixed.<candidate>.txt`, and CI's "Backend
mixed objects" job runs all five. With LLVM `-O0` as the candidate and LLVM `-O2` as the reference
(clang 20.1.8, 2026-12-22):

| Suite | Counted | Pass |
|---|---|---|
| `backend-torture`, clang's IR | 1,485 | 1,482 |
| `backend-torture`, our IR | 1,489 | 1,485 |
| `backend-singlesource`, clang's IR | 227 | 227 |
| `backend-singlesource`, our IR | 246 | 243 |
| `backend-cases` | 1,622 | 1,621 |

Nine of the 11 that do not pass are the programs listed above, which differ between `-O0` and `-O2`
as whole modules too. The other two are `921202-1.c`, once in each IR: it reads variables it never
set and uses the results of functions that return nothing, and `-O2` on the half with `main` turns
that into a trap. None is a fault of mixing.

## Our own backend

The candidate `ours` is [our code generator](backend/codegen.md). On 2026-12-22, against LLVM 20.1.8
at `-O2`:

| Suite | Whole modules | Mixed objects |
|---|---|---|
| `backend-torture`, clang's IR | 1,482 of 1,482 | 1,482 of 1,483 |
| `backend-torture`, our IR | 1,487 of 1,487 | 1,488 of 1,489 |
| `backend-singlesource`, clang's IR | 233 of 233 | 232 of 232 |
| `backend-singlesource`, our IR | 247 of 247 | 246 of 246 |
| `backend-cases` | 1,935 of 1,935 | 1,934 of 1,934 |
| `backend-singlesource-cxx`, clang's IR | 97 of 97 | |
| `backend-singlesource-cxx`, our IR | 96 of 96 | |

- **The two mixed results that do not pass** are `921202-1.c`, the program described above that
  LLVM's own levels do not agree on when mixed.
- **Not counted for `ours`, as for the interpreter:** programs LLVM's `-O0` and `-O2` disagree on. The
  harness asks only when our result is not the reference's.
- **Functions with inline assembly** are ours too; only the interpreter hands them to the reference.

`tools/backend/compare_objects.py` compares the same objects with LLVM's: data bytes, relocations,
sections and symbols are the same in every recorded module and C program that compiles. (The
parts of a coroutine are in its COMDAT in ours and outside it in LLVM's, which the tool allows.) Of 463 modules spread evenly over the UE compile suite,
449 are the same as LLVM's too, exception tables included. The other 14 have clean-ups for calls behind a branch on a
constant that is never taken, which LLVM leaves out: with those branches folded in the module, all 14 are the same.

`tests/backend/eh_fuzz.py` makes C++ programs of nested try blocks, handlers, destructors and calls that
throw, and compares what they print with LLVM's. Its first 3,000 programs found three faults that no
suite had: each was a value chosen where an exception passes a list of handlers. The object runner's
tests (`objrun_test.py --backend`) have a case for each, and run every other case through our backend too.

`tests/backend/pack_fuzz.py` makes C++ programs of small vectors, of three or four doubles or floats, that are passed by reference, where two may be
the same, returned, and changed member by member. Each prints its memory after every call, and prints the same when it is not optimized, when it is, and when
the optimizer does all but pack numbers (`--no-pass=q`). 20,000 programs had no difference.

`tests/backend/loop_fuzz.py` makes loops over arrays, which the optimizer does several elements at a time: elements of 8 to 64 bits and
floating-point numbers, copied, worked with, widened, compared, added up, with counters and addresses of every kind. Each loop is called for every number of rounds from none to 20 or more,
with arrays that are apart, the same, or overlap by a few bytes. All memory is compared with what LLVM `-O0` makes. Its first 7,000 programs
found one fault, in the code generator: the register of an address that was taken for a number was given away before the number had been used. CI gives it half a minute.

`tests/backend/wide_fuzz.py` makes C++ programs of what the other generators leave out: SSE intrinsics, floats with NaNs
and signed zeros, small structs by value, 8 and 16-bit numbers, switches of every shape, bytes of one variable written
through another, virtual calls, lambdas, variadic calls, atomics, and exceptions through all of it. Every program is
defined in LLVM IR, so LLVM `-O0` and our backend must print the same. `--reduce` makes a failure small. Its first 1,000
programs found two with a wrong result, from an argument that only a handler uses, and nine instructions we did not generate.
`--backends` says what is compared: our optimizer, our code generator alone or on LLVM `-O2`'s module, and `mixed`, a program with
half its functions from us and half from LLVM. `--jcc-frontend` runs each program from our frontend's module too, with
stand-ins for the intrinsics it does not know in clang's headers. CI gives it three minutes with new seeds every time.
Its loops also hand the address of an array's element to their next round, since Csmith found a fault there on 2 January 2027:
with the fault still in, 23 of 1,499 programs of `--only loop` show it.

`tests/backend/ir_fuzz.py` writes LLVM IR itself, with what a frontend seldom gives: integers of any width, vectors and
numbers mixed freely, values that nothing uses, more of them at once than there are registers. LLVM `-O0` and our backend,
with its optimizer and without, must print the same. Its first 33,000 programs found one with a wrong result, from the sign
of an integer of more than 64 bits, and two shapes of code that we refused to compile. CI gives it a minute.

`tests/backend/seh_fuzz.py` makes programs with `__try`, `__except` and `__finally`: filters that change variables, take an
exception, pass it on or let the program go on; ways out of a block with a `__finally`; hardware and C++ exceptions through
both, and functions with C++ objects between them. CI gives it half a minute.

A fault may show in one program of thousands: of the 7,034 programs that found a missed `catch` in 2026, one did. So before a change to an
optimizer pass, the layout of blocks or register allocation is merged, run `wide_fuzz.py --seconds 1800` on it. The workflow
"Random programs" runs these generators on `main` for over an hour each night, before the day's release.

An hour of fuzzing (4,367 programs from Csmith and YARPGen, most of them as clang's module and as
our frontend's) found no difference: 7,889 modules did the same, 5 were too slow to tell, and 840 were not
counted, because LLVM's build did not end in time or our frontend did not generate the module.

## The Unreal editor

On 2026-12-22 the UE 5.8.4 sample editor was built with more and more of its modules from our backend
([backend-bisect.md](backend-bisect.md) has the tool), each time starting it, quitting it and running `System.Core`
and the Smoke filter, 1,049 tests. LLVM `-O2` on the same modules passes all of them.

| Modules from our backend | Tests that pass |
|---|---|
| 1, then Core (646), 1% (217) and 10% (2,407) of 23,336 | 1,049 |
| 23,336 of 23,336, not unity | 1,048 |
| 1,798 of 1,798, unity, through the package | 1,048 |

- **The one that does not pass** is `System.Core.Cooker.DiffWriterArchive.Basic`. It counts two writes from one
  function as two differences only if their call stacks read differently, by function and line. These builds have no
  debug information, so no lines. LLVM `-O2` passes because one of the two calls is a tail call, which takes a function off
  the stack. With that file at LLVM `-O0` it fails as with ours. Built with
  debug information it passes (below).
- **What the ramp found:** a closure given by value with the size of another instance of its lambda (a fault of the
  frontend that LLVM hid by inlining the call), branches on constants around another processor's inline assembly, and
  modules with debug information, which our reader refused.
- **Speed of the code:** the tests of `System.Core` took about 3 times as long as with LLVM `-O2` (421 s against
  136 s in all), and up to 25 times in tests that are mostly arithmetic. These builds were made without our optimizer.

**With debug information**, on 2026-12-22 (unity, Development, an i9-12900HK with 14 cores and 64 GB):

| Whole editor, our backend | With debug information | Without |
|---|---|---|
| Objects (1,799) | 20.5 GB | 7.4 GB |
| PDBs (966) | 24.4 GB | 3.5 GB |
| DLLs (964) | 1.91 GB | 1.91 GB |
| Build, one run each, with other work on the machine | 9 min 25 s | 6 min 43 s |

- Our backend made 1,797 of the 1,798 files both times. The frontend did not generate one function of
  `Module.AudioWidgets.cpp`, which it did before; that is fixed since. Both editors start and quit.
- Visual Studio 2026, attached to the editor, stopped at four breakpoints in engine code with the right lines,
  call stacks and values, but for enums, whose underlying type the frontend did not describe. That is fixed since too.
- `DiffWriterArchive.Basic` passes with the frontend's lines for closing braces. The rest of `System.Core`
  was not run again on this build.

## On Windows

The suites above run objects on Linux, where nothing unwinds. On Windows the programs are linked with the
real C++ library and run as any other, through `jcc.exe` with
[`JCC_BACKEND=ours`](self-host.md#the-switch):

```
python tests/conformance/conformance.py run singlesource-cxx --backend ours --cache <dir> --jcc build\bin\jcc-shim.exe --clang-cl <clang-cl.exe> --out r.json
python tests/conformance/conformance.py check r.json
```

| CI job | What runs | Baseline |
|---|---|---|
| Backend C++ programs (Windows) | `singlesource-cxx` | `singlesource-cxx.backend-ours.txt` |
| Backend MSVC STL tests (0/2, 1/2) | `msvc-stl` | `msvc-stl.backend-ours.txt` |
| Backend C programs (Windows) | `torture` and `singlesource`, their modules compiled by `jcc-backend` | `torture.backend-ours.txt`, `singlesource.backend-ours.txt` |
| Backend self-host | [`build.py selfhost --backend ours`](self-host.md#through-our-own-backend) | none: stage 2 passes its tests, stages 2 and 3 have the same objects |

- **A test passes only if our backend made every object of it.** A program that does what it should,
  but with an object from LLVM because our backend does not compile the module, has the status
  `llvm`, with the reason and the function. One that goes wrong has the status of what went wrong,
  whoever made its objects. `fallback` is, as ever, a file clang-cl compiled because our frontend
  (or our backend, by crashing) did not get through it.
- **The reasons are counted.** `run` and `check` end with each reason and how many programs have it.
- **A suite with no baseline file does not fail.** The first runs are only reported. To start one, get
  the results file from the job's artifact and run `check <results> --update`; from then on a test that
  is lost fails the job. (For `msvc-stl`, once for each half.)

## With the optimizer in CI

The optimizer may lose no test that passes without it. Where CI runs it:

| Where | What runs with the optimizer |
|---|---|
| Backend on optimized modules | the `backend-*` suites as whole modules, from clang's IR and ours, random programs and random exceptions |
| Backend mixed objects | optimized functions beside LLVM `-O2`'s in one program (`backend-*.mixed.ours-opt.txt`) |
| Backend self-host, Backend C++ programs, C programs and MSVC STL tests (Windows) | the same suites a second time with `JCC_BACKEND_OPT=--opt-check`, against the baselines of the run without it |
| Backend optimizer passes (`backend-passes.yml`) | the Linux suites once for each pass, with that pass off (`JCC_OPT_FLAGS`), and once with `--random-hints`: about half the branches said to seldom go one way, so that much is left out of line and much code is moved |

The last one takes about two hours of runners, so it is not part of a pull request: it runs after merges
into `main`, two passes at a time, and only the newest merge waits its turn.

## What it costs

```sh
python3 tools/backend/compare_cost.py --clang ~/llvm20/bin/clang tests/ir/cases/lambda*.ll
```

compiles each module with our backend and with clang at `-O0` and `-O2`, and reports:

- **CPU time**, ours by step (reading and verifying the text, generating code, laying out the object,
  writing the file) and LLVM's as the clang process `jcc.exe` would start, with and without what clang
  takes to start. `--min-speedup 10` exits with 1 when ours is not ten times quicker than both levels
  with that start left out.
- **Object, code and unwind data sizes.**
- **Stack frames:** for every function that both objects have, the stack its prologue takes, read
  from `.xdata`: the distribution of ours over LLVM's and the functions where ours is largest.

On 80 modules spread evenly over the UE compile suite (83 MB of text, 53,728 functions), on 2026-12-22:

| | Ours | LLVM `-O0` | LLVM `-O2` |
|---|---|---|---|
| CPU, all modules | 0.43 s: 53% reading, 32% generating code, 6% the object, 8% writing the file | 7.6 s (17.5 times ours) | 26.2 s (61 times ours) |
| the same with clang's start left out | | 15.9 times ours | 59 times ours |
| code | 4.9 MB | 5.8 MB | 2.9 MB |
| stack frames of the functions in both objects | | ours are 0.89 times LLVM's in total, median 1.00 | ours are 1.03 times, median 1.00 |

These are the times of our code generator alone, without the optimizer. No module is slow for its size: over the
suite, compiling takes 9 ms for each MB of text in the median module and at most 12.4 ms (1,329 modules in a row, those over 0.5 MB).

Use large modules: on a small one, creating the object file is most of our time and the start of the process
most of clang's. `JCC_KEEP_IR=1` leaves the modules of a real build beside its objects. In a real build, `jcc-build --profile` with our own backend
gives the same steps for every compile ([profiling.md](profiling.md#the-phase-record)).

## The list our backend has to pass

This is the backend's scoreboard, as [conformance.md](conformance.md) is the frontend's. Every
suite compares our backend with LLVM on the same module, so "counted" is the set where the
reference itself behaves (LLVM `-O0` against LLVM `-O2`, measured on 2026-12-22 with LLVM 20.1.8), and the target is
all of it. The counted sets of the first five rows are now those of our backend's own runs. Our backend's column is updated by the pull request that moves it;
each suite has a baseline in `tests/conformance/baseline`, and CI fails if a test in it stops passing.

| Suite | What it checks | Runs on | Counted | Ours |
|---|---|---|---|---|
| `backend-cases`: the modules recorded in `tests/ir/cases` | C++ as our frontend writes it: classes, virtual calls, lambdas, statics | Linux | 1,955 | 1,955 |
| `backend-torture`, clang's IR | C code generation, with the frontend ruled out | Linux | 1,482 | 1,482 |
| `backend-torture`, our IR | the same, on the IR of a real build | Linux | 1,487 | 1,487 |
| `backend-singlesource`, clang's IR | larger C programs and benchmarks, output compared | Linux | 233 | 233 |
| `backend-singlesource`, our IR | the same, on our IR | Linux | 247 | 247 |
| Through our IR: each program above read, verified and printed by us, then compiled by LLVM `-O2` | that our reader and printer lose nothing ([backend/ir.md](backend/ir.md)) | Linux | 5,071 | 5,071 |
| The interpreter on all of the above | that our IR means what LLVM IR means ([backend/interp.md](backend/interp.md)) | Linux | 5,066 | 5,066 |
| Mixed objects: each program above with half its functions from each backend | calls, returns, struct passing across the two | Linux | 5,057 (what LLVM `-O0` mixed with LLVM `-O2` passes, of 5,068, when set; 5,384 now) | 5,382 |
| Encoder: every instruction form we emit, disassembled by LLVM | the bytes of each instruction | Linux | 137,580 | 137,580 |
| Fuzzing: Csmith and YARPGen programs | code no test suite has | Linux | 1 hour with no difference | 1 hour, 7,889 modules the same |
| `backend-singlesource-cxx`, clang's IR and ours | C++ programs with exceptions, against a small stand-in library | Linux | 97 and 96 | 97 and 96 |
| `tests/backend/eh_fuzz.py`: random C++ programs that throw | order of clean-ups, which handler, the values handlers see | Linux | 3,000 programs with no difference | 1 hour, over 12,000 with no difference |
| `tests/backend/wide_fuzz.py`: random C++ programs, optimized | vectors, floats, structs by value, small integers, switches, aliasing, classes, atomics, exceptions, loops, calls passed on | Linux | an hour with no difference | two hours, 10,283 programs with no difference (2 more, on LLVM `-O2`'s module, were refused) |
| `tests/backend/ir_fuzz.py`: random functions in LLVM IR | integers of any width, vectors, loops, dropped values, few registers | Linux | an hour with no difference | 1 hour, 22,799 of 22,800 the same; the other, a shift of a vector of `i128` that LLVM `-O2` made, is refused now |
| `tests/backend/loop_fuzz.py`: random loops over arrays | elements at once, overlapping memory, what is left over | Linux | 10,000 programs with no difference | 10,000 with no difference |
| `tests/backend/seh_fuzz.py`: random programs with `__try` | filters, `__finally`, hardware exceptions | Linux | an hour with no difference | 1 hour, 16,372 the same; one program overflowed a signed integer, which the test now allows for |
| llvm-test-suite `SingleSource`, C++ | exceptions, the C++ run time, the STL in use | Windows | 102 | 102 |
| MSVC STL `tests/std` | the standard library Unreal builds against: Windows ABI, unwinding, threads, atomics | Windows | the tests the LLVM route passes (758 on 2026-12-22) | 758 |
| Self-host | a 100,000-line program: stage 2 passes its tests, stages 2 and 3 give the same objects | Windows | 107 objects | 107 |
| The UE compile suite, compiled | every construct of 23,080 modules, with no module handed to LLVM | Linux | 23,080 (19.2 million functions; 88 functions in 14 modules are not in the IR, as the frontend does not generate them yet) | 23,080 |
| The UE compile suite, objects compared | symbols, COMDATs, relocations, data bytes and exception tables against LLVM's object; frame sizes | Linux | a sample of 463 | 449, and 14 but for code that never runs |
| Editor automation tests, every module of the editor ours ([below](#the-unreal-editor)) | Unreal itself | Windows desktop | `System.Core` 623, Smoke 426 | 622 and 426 (1 needs line numbers) |

Speed of the code we make has its own target and benchmark programs: [backend/speed-benchmarks.md](backend/speed-benchmarks.md).

Not on the list, and why: clang's `-verify` and `clang-accept` suites test the frontend (a module
either exists or it does not; the backend adds nothing), and LLVM's own code generation tests
compare LLVM's assembly text, which ours will not match. A candidate to add:
llvm-test-suite's `MultiSource` programs, for larger C and C++ programs than `SingleSource` has.
