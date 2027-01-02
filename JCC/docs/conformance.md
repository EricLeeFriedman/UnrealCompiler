# Conformance suites

Our frontend is checked against real Unreal Engine builds, which shows that it compiles the code
Unreal has. It does not show that it compiles C and C++ correctly in general, or that it rejects
what it should with a useful error. Public compiler test suites do. This page says which ones we
run, how they are adapted to our frontend, where each one stands, and the plan to get every test
that applies to us passing.

## Running them

```sh
python3 build.py --compiler clang++
python3 tests/conformance/conformance.py fetch --cache ~/conformance-cache
python3 tests/conformance/conformance.py run torture --cache ~/conformance-cache \
    --jcc-frontend build/release/bin/jcc-frontend --out torture.json
python3 tests/conformance/conformance.py check torture.json
```

`run clang-verify` runs clang's tests the same way. `--only <text>` runs the tests whose path has
that text in it. `check` fails if a test in `tests/conformance/baseline/<suite>.txt` no longer
passes, and lists the tests that pass now and did not; `check --update` records them. A test
that was not counted this time because the reference program failed (clang's own build timing out
on a busy machine, say) is listed as `not checked this time` and does not fail `check`: ours was
not run, so nothing is known to be lost. CI runs
the suites on `main` and on every pull request that is ready for review; a draft runs nothing.

The suites are not copied into this repository. `fetch` clones them, sparsely, at the commits
pinned in `conformance.py`: clang's tests at `llvmorg-20.1.8` (the LLVM our package ships) and
llvm-test-suite at a fixed commit.

## How a test is run

Everything we compile is for `x86_64-pc-windows-msvc`, so every test is compiled for that target.
A job gets clang-cl's predefined macros for the target (`tests/conformance/sysroot/predefines_*.h`)
and the small C library headers in `tests/conformance/sysroot/include`, written for this: the
declarations of the C library functions the tests call, and the types and limits of the Windows
ABI (`long` is 32 bits, `long double` is `double`). No Microsoft or system headers are needed.

**Programs that run** (the GCC torture tests, and llvm-test-suite's `SingleSource` C programs:
its unit tests, C regression tests and small benchmarks). `jcc-frontend --ir` writes the module, which is
linked and run: exit status 0 passes. Off Windows the module is retargeted to the host first, as
`tools/ir/gen_ir_cases.py` does. The same program compiled by clang for the same target, with the
same headers, linked and run the same way, is the reference: a test whose reference fails is not
counted (a GCC extension clang rejects, such as nested functions, or a test that needs Linux).
CI also runs the torture tests (and GCC's C++ programs, `gxx-run`, below) on Windows, where a program that
needs the Windows C++ runtime or reads variable arguments can run: these runs have baselines of their own
(`torture-windows.txt`, `gxx-run-windows.txt`).
A torture test in `builtins/` is a program of three files (`x.c`, `x-lib.c` and `lib/main.c`).
A torture test passes when it exits 0; a `SingleSource` program passes when its exit status and
output are the reference's. The benchmarks are optimised (`-O2`), ours and the reference alike,
so they finish in time. A `SingleSource` program also gets clang's own headers (for its intrinsics),
behind the sysroot's, and the folders its `CMakeLists.txt` adds (Polybench's `utilities`, with the `-D`
options of the benchmark's own file). Folders for other targets (AArch64, PowerPC, ...) and Objective-C are
left out, as is one program that prints a `long double` with the host's `%Lf`.

**MultiSource programs** (`multisource`). The C programs of llvm-test-suite's `MultiSource/Benchmarks`
(folders whose `CMakeLists.txt` builds every `.c` file beside it as one program). Each file goes through
`jcc-frontend --ir` with the `-D` and `-I` flags its `CMakeLists.txt` gives, and passes when there is no
error and every function is generated; the program is then linked and run, and must give the reference's output (where
the reference cannot be run, reaching IR is enough). A file clang itself rejects with the small
C library (POSIX headers, most of them) is not counted.

**MultiSource C++ programs** (`multisource-cxx`). The C++ programs of the same folders (`Prolangs-C++`,
`DOE-ProxyApps-C++`, `tramp3d-v4`, and others whose `CMakeLists.txt` lists `.cpp` files). Each file goes through
`jcc-frontend --ir` against the host's libstdc++ headers (the frontend only has the Windows data model, so
glibc's headers parse but nothing can be linked), and passes when clang++ accepts it, there is no error and every
function is generated. They are not run.

**C++ programs** (`singlesource-cxx`, Windows only). llvm-test-suite's `SingleSource` C++
programs need a C++ standard library, so they run on a Windows CI runner against its own Visual
Studio headers and libraries, which are not kept here. clang-cl compiles the reference program and
`jcc.exe` (our frontend on) compiles ours with the same command line (`/std:c++20 /EHsc`, and
`/D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH`, as the runner's STL is newer than the LLVM); both
are linked by clang-cl and run, and the exit status and output must match. A program our frontend
hands to clang-cl is a `fallback`, which fails. A program clang-cl's own build of fails is not
counted.

**The MSVC STL's tests** (`msvc-stl`, Windows only). microsoft/STL's `tests/std`, at the commit
whose `_MSVC_STL_UPDATE` is the one in the runner's own `<yvals_core.h>` (`fetch-stl` finds it), so
the tests match the headers they run against. Each test is built once, with the first clang-cl
configuration of its `env.lst` matrix (C++20 if there is one), without warnings. clang-cl's build is
the reference. A test it cannot build or run (mostly headers that need a newer clang) is built with
ours anyway, and counted only when it is shown to be right: ours runs it to success, or `cl.exe`'s
build of it does (`--cl`), and ours is then judged against that. A `.compile.pass.cpp` test clang-cl
cannot build needs `cl.exe` to compile it. The report says "clang-cl cannot build it" for each such
test and how many there are. The reference is built at `/O2` (the
matrix's own optimization flag is dropped), as our backend always optimizes, so a test whose result
depends on the optimization level is judged the same way on both sides. Ours is built through
`jcc.exe` with the same command line and must run and exit 0 (or, for a `.compile.pass.cpp` test, compile). Tests
built by their own scripts are not counted. CI runs it in two halves (`--shard`).

**With our own backend** (`--backend ours`, Windows only). `singlesource-cxx`, `msvc-stl` and the C
suites `torture` and `singlesource` can have our objects made by our backend instead of LLVM. The run
is then the suite `<suite>.backend-ours`, with a baseline of its own:
[backend-testing.md](backend-testing.md#on-windows).

**libc++'s own tests** (`libcxx`). The `.pass.cpp` files of `libcxx/test/std` and `libcxx/test/libcxx`,
each compiled by `jcc-frontend --check` against libc++'s headers (`tests/conformance/libcxx` holds the
`__config_site` and assertion handler cmake would write): it passes when we report no error. The test's
`REQUIRES`, `UNSUPPORTED` and `ADDITIONAL_COMPILE_FLAGS` lines pick the newest standard it allows (one needing
a feature the runner does not model is not counted; locales and `long_tests` are taken as there, as a test is only compiled; the experimental library is on, as libc++'s lit configuration has it). The machine is read as Linux, with its C library's
headers and clang's own, because libc++ is the library for that target. The data model and the ABI stay Windows's
(a long of 4 bytes), and 83 tests that cannot hold with those headers (clang refuses them at the same lines) are not
counted: `LIBCXX_NOT_COUNTED_LIKE` in `conformance.py` says why for each. Not run: the
`.fail.cpp` and `.sh.cpp` tests, and the module tests.

**libc++'s tests of wrong uses** (`libcxx-verify`). Its `.verify.cpp` files, compiled the same way: wrong uses of the standard
library, which has to refuse them or warn of them. A test passes when every error and warning it expects is given at its line (or in the header it
names) and there is no other error. The wording is not compared. Tests that need a hardening mode or modules are not counted.

**Test programs of other LLVM projects** (`programs`). The C and C++ test programs of lldb (`test/API`),
compiler-rt (`test`) and libc++abi (`test`), each compiled by `jcc-frontend --check` (C++ against libc++'s
headers, C against the machine's C library), with the `-D` options of its RUN lines. They are ordinary code
clang compiles, so any error from us is a false positive. Not counted: tests for sanitizers only, for Darwin
or Windows, or that say `REQUIRES: linux` (the job has the Windows target's predefined macros), Blocks,
`XFAIL` tests, and files that include a header the machine does not have.

**GCC's C++ tests** (`gxx-run`, `gxx-accept`). GCC 14's `gcc/testsuite/g++.dg`. `gxx-run` takes the `dg-do run`
tests (the torture folder included): compiled by `jcc-frontend --ir`, linked and run, passing on exit status 0.
`gxx-accept` takes the compile tests with no `dg-error` line, as valid code: no error from `--ir` or `--check`, and
every function generated. A test that names no `-std` is compiled as C++17, or as C++20, C++23 or C++26 in the
`cpp2a`, `cpp23` and `cpp26` folders, as GCC's own runner does. clang compiles each test first, for the same target and the small sysroot: one it
rejects or fails to run (a GNU-only extension, a C++ library header the sysroot's `include` and `include_cxx` lack) is not counted. Not
looked at: a test's other options, its conditions on the target and its checks of the assembly (both compilers
go without them, and clang says whether what is left is a program). Not counted: a test with a second source file, and
the folders for sanitizers, OpenMP, plugins and modules.

**GCC's tests of errors** (`gxx-errors`). The compile tests of `g++.dg` with a `dg-error` line. A test is counted when
clang, compiling it, gives errors on exactly the lines the test says; we pass when `jcc-frontend --check` gives errors
on those lines and nowhere else. Warnings and the wording of messages are not compared.

**Valid code** (`clang-accept`). clang's tests that say `expected-no-diagnostics`, each RUN line
as a job with `--ir`: no error, and every function generated. A run whose own `#if` blocks expect
errors is left out, and so is a test that needs another run's output (a prebuilt module, pieces made
by `split-file`), Apple's frameworks, or exceptions turned off. A few tests that cannot hold for Windows are not
counted either: `NOT_COUNTED` in `conformance.py` says why for each.

**More valid code** (`clang-valid`). clang's tests with RUN lines that are not `-verify` and do not
expect clang to fail (`not %clang_cc1`), for an x86 target: `CodeGen`, `CodeGenCXX`, `CodeGenCoroutines`,
and other folders such as `Layout`, `Headers`, `Frontend`, `AST` and `Analysis`. Each is compiled by
`jcc-frontend --check` and passes with no error, so every failure is a false positive. Files that need
`-ffixed-point` are not counted. A run that also dumps, analyzes or
instruments the code is checked like any other: the code is as valid without that. A test with no `%clang_cc1`
run is checked by its `%clang` runs that compile (`-c`, `-S`, `-fsyntax-only`) for x86.

**Diagnostics** (clang's `-verify` tests). Each `%clang_cc1 ... -verify` RUN line becomes one job,
with that line's `-D`, `-U` and `-I`, as C or C++. The test's `expected-error` and
`expected-warning` directives (with the prefixes that line's `-verify=` names, and `@+N`, `@-N`
and `@N` line offsets) are compared with what we report: every line that expects an error or a
warning must get one of that kind from us, no other line may, and a test that says
`expected-no-diagnostics` must get none. What a test expects inside an `#if` block that its RUN
line does not compile is not looked for, as clang does not read it either. Notes and the wording of
messages are not compared yet (the stages below).

Not counted: RUN lines in a language or mode we do not compile (Objective-C, OpenCL, CUDA, HIP,
HLSL, OpenMP, SYCL, clang modules, Blocks, `-ast-dump`, `-emit-llvm`), RUN lines for a target
other than x86, tests clang itself rejects for the Windows target, and tests with no `%clang_cc1 -verify` line.

## Beside clang, outside the suites

The suites are fixed. Two more checks look for what they do not hold, and `tools/conformance` has what they need:

```sh
tools/conformance/install_clang.sh        # clang 20.1.8, the version we match, in /opt/clang20
python3 tools/conformance/random_programs.py run --seconds 600 --seed 7000 \
    --jcc-frontend build/release/bin/jcc-frontend --objrun build/release/bin/jcc-objrun
```

`random_programs.py` makes valid C++ programs, each about one part of the language (overloads, copies, object
lifetimes, structured bindings, constants, layouts, alignment, calls between two files, coroutines, ...), and compiles and
runs them with our frontend and with clang. A program we refuse, cannot generate or run differently is a bug; it is saved, and
`random_programs.py check FILE` runs it again. A new generator is one file in `tools/conformance/generators`; a
program with the line `// C++23` is compiled as C++23, one with `// C++17` as C++17, the others as C++20. Use clang
20.1.8 and no other: older versions differ from it in ways that look like our mistakes. Failures being worked on
are in `known_failures.txt`, so that a new one stands out; take the line out with the fix.

No random program includes a standard header. `tools/conformance/libcxx_programs` holds programs that do, with libc++'s
headers, which run in a container as Microsoft's cannot: containers, ranges, formatting, variants, shared pointers,
exceptions and the like, each printing what it computes, compiled by us and by clang and run at `/O0` and `/O2`.

```sh
python3 tools/conformance/libcxx_programs/run.py --jcc-frontend build/release/bin/jcc-frontend \
    --objrun build/release/bin/jcc-objrun --clang /opt/clang20/bin/clang++ --cache <suite cache> --seed 1 --count 200
```

Without `--count` it runs the programs kept in `programs/`.

`tests/sema/valid_near_errors` holds valid programs that stand close to an error. Any error we give in one is false.
They are part of `python3 build.py test`; after adding one, run
`tests/sema/valid_near_errors_test.py <jcc-frontend> --clang /opt/clang20/bin/clang++` to see that clang accepts it. A
change that adds an error adds the valid programs next to it.

The workflow "Random programs" runs `random_programs.py` with new seeds and the valid programs near errors every night, and
[the backend's generators](backend-testing.md) too, two hours before the day's release. It keeps the programs that failed.

The workflow "Library tests" builds the tests of Catch2, doctest, entt, fmt, glm, magic_enum and nlohmann's json every night on Windows, with
`jcc.exe` and with clang-cl, at `/Od` and at `/O2`, runs both and compares what they print (`tools/conformance/library_tests.py`). It
also runs those of asio, cereal, immer, range-v3, sol2, spdlog and Taskflow at `/O2`, split into parts that fit a job
(`tools/conformance/library_tests_more.py`).

`tools/conformance/worklist.py` turns the results of `clang-verify` into a list of the tests left, by folder and nearest to
passing first, with the messages each one misses.

## Where they stand

For the code on `main` on 2027-01-02 (MSVC STL, `SingleSource` C++ and the rows marked Windows from CI's Windows runners):

| Suite | Tests | Counted | Pass | |
|---|---|---|---|---|
| GCC torture (`gcc.c-torture/execute`) | 1,626 | 1,485 | 1,485 | 100% |
| The same on Windows | 1,626 | 1,506 | 1,506 | 100% |
| llvm-test-suite `SingleSource`, C | 391 | 292 | 292 | 100% |
| llvm-test-suite `SingleSource`, C++ (Windows) | 123 | 102 | 102 | 100% |
| llvm-test-suite `MultiSource`, C | 154 | 132 | 132 | 100% |
| llvm-test-suite `MultiSource`, C++ | 25 | 22 | 22 | 100% |
| MSVC STL `tests/std` (Windows) | 822 | 802 | 797 | 99.4% |
| clang `-verify`, C and C++ | 4,963 | 3,496 | 1,217 | 34.8% |
| clang, valid code compiled (`clang-accept`) | 4,963 | 565 | 564 | 99.8% |
| clang, more valid code checked (`clang-valid`) | 8,985 | 2,649 | 2,643 | 99.8% |
| lldb, compiler-rt and libc++abi test programs (`programs`) | 3,506 | 2,149 | 2,149 | 100% |
| libc++ `test/std` and `test/libcxx` (`libcxx`) | 8,139 | 7,751 | 7,751 | 100% |
| libc++, wrong uses of the library (`libcxx-verify`) | 487 | 472 | 436 | 92.4% |
| GCC 14 `g++.dg`, programs that run (`gxx-run`) | 1,321 | 602 | 600 | 99.7% |
| The same on Windows | 1,321 | 852 | 842 | 98.8% |
| GCC 14 `g++.dg`, valid code compiled (`gxx-accept`) | 11,960 | 7,046 | 7,027 | 99.7% |
| GCC 14 `g++.dg`, errors (`gxx-errors`) | 11,960 | 2,558 | 1,602 | 62.6% |

A percentage is of the counted tests only. **Tests** is what the suite's folders hold that the runner looks at
(`libcxx` looks only at `.pass.cpp` files, `libcxx-verify` only at `.verify.cpp`).

### What is left out, and why

A test is counted when its pass or fail says something about JCC. Every other test is in one of four groups,
which `conformance.py` prints after a run, with the most common reasons in each:

- **Not for JCC:** another language (Objective-C, CUDA, OpenCL), another processor or system, or a mode we do not have.
- **The reference fails it too:** clang, building the same test for the same target, rejects it or its program fails.
- **Another suite's:** the runner looks at the same files for two suites, and this test is the other kind (clang's
  tests of errors, in the suites of valid code, and the reverse).
- **The runner cannot run it yet:** our gap. These may hide JCC's bugs.

| Suite | Left out | Not for JCC | Reference fails too | Another suite's | Runner cannot yet |
|---|---|---|---|---|---|
| GCC torture | 141 | 0 | 63 | 0 | 78 |
| GCC torture (Windows) | 120 | 0 | 68 | 0 | 52 |
| `SingleSource`, C | 99 | 3 | 90 | 0 | 6 |
| `SingleSource`, C++ (Windows) | 21 | 0 | 17 | 0 | 4 |
| MSVC STL (Windows) | 20 | 0 | 5 | 0 | 15 |
| `MultiSource`, C | 22 | 0 | 8 | 0 | 14 |
| `MultiSource`, C++ | 3 | 0 | 3 | 0 | 0 |
| clang `-verify` | 1,467 | 493 | 6 | 967 | 1 |
| `clang-accept` | 4,398 | 103 | 12 | 4,275 | 8 |
| `clang-valid` | 6,336 | 4,422 | 16 | 1,301 | 597 |
| `programs` | 1,357 | 610 | 221 | 0 | 526 |
| `libcxx` | 388 | 165 | 93 | 0 | 130 |
| `libcxx-verify` | 15 | 14 | 0 | 0 | 1 |
| `gxx-run` | 719 | 7 | 340 | 0 | 372 |
| `gxx-run` (Windows) | 469 | 7 | 335 | 0 | 127 |
| `gxx-accept` | 4,914 | 5 | 766 | 0 | 4,143 |
| `gxx-errors` | 9,402 | 1 | 1,293 | 7,951 | 157 |

"Another suite's" does not mean that some suite counts the test: clang's three suites look at 13,443 files between
them, and at least one of the three counts about 5,600.

The largest of the runner's gaps:

- **RUN lines it cannot read as a compile** (564 in `clang-valid`): no `%clang_cc1`, and no `%clang` that compiles.
- **Headers** (about 320): the C and C++ library headers in `sysroot` are few.
- **Linking and running** (in the torture tests and `gxx-run`): on Linux, programs that need the Windows C++ runtime or
  read variable arguments as Windows lays them out. The Windows runs count most of them.
- **Sanitizer and unit tests** of the LLVM projects (448 in `programs`).
- **libc++'s conditions** (126): a `REQUIRES` the runner does not know.

Two STL tests compile but are left out of the baseline because their results vary from run to run.
GH_002431 passes only some of the time. GH_005315_destructor_tombstones runs 2 of its 23 death tests, picked
at random, and the `weak_ptr::expired()` one discards a plain load, which optimization removes. That
death test then exits cleanly, so it fails. A third, P0980R1_constexpr_strings, wants exactly 1 or -1 from
`basic_string::compare`, which may return any number of the right sign. It fails with clang-cl too.

Of clang's `-verify` tests that fail, 1,516 expect an error we do not give and 718 a
warning. The frontend's errors are being added most common first (#595; warnings are #167 and
#174). It now reports parse errors on the line clang does and keeps parsing after one, and sema
reports an undeclared identifier, an unknown type name, a name a namespace or class does not have,
no matching function or constructor, an ambiguous call, a call of a deleted function, invalid
operands, an invalid conversion, a redefinition, an assignment to a const variable, `this` outside
a member function, a cast that is not allowed, a member declared twice, a special member or an
overriding function of the wrong form, a specialization that matches no template or comes after its use, a type used before it is
declared, more template arguments than there are parameters, a value
that is no constant where one is needed, a coroutine where none may be, a lambda that uses a variable it does not capture,
a constructor that delegates to itself, an operator found in two bases, a type used as a value, a qualifier that nothing
declares, a template that is not defined for its arguments, a built-in function given what it cannot take, the marks a merge left,
a coroutine whose promise or awaiter lacks what it needs, a template parameter of a class that is not structural, a constant that reads past
the end of an object, a mistake in the body of a generic lambda, a private member or type used where it may not be, an object of a class
with its own copy constructor or destructor given to `...`, an operator that C++26 took away, and more. Where it cannot be sure the code is wrong it still says
nothing. `jcc-frontend`, which the suites run, gives a warning only if a `-W` flag turns it on (see
[frontend.md](frontend.md#diagnostics)); the clang-verify harness passes each test's own `-W` flags.

## The plan

The suites in order of what they prove for the code Unreal has, each ported only as far as it
needs to be:

1. **Programs that run.** GCC's torture tests first, then the rest of llvm-test-suite's
   `SingleSource` (its unit tests, regression tests and small benchmarks, C and C++, compared with
   their reference output). These run unchanged. Windows-only behaviour (varargs, exceptions,
   SEH) runs on Windows.
2. **Valid code is accepted and compiled.** clang's tests that expect no diagnostics
   (`clang-accept`), then its `-fsyntax-only` tests with no `-verify`: no error, and with `--ir`,
   every function generated.
3. **Errors.** A diagnostics engine in the frontend, then clang's errors by line, most common
   first. This is #595.
4. **Warnings.** The warnings clang's tests expect, by line (#174 covers the ones Unreal treats as
   errors).
5. **Notes, and which diagnostic it is.** The notes, then whether each one is the right diagnostic.
   Our messages are our own, written for us, and not clang's wording. Each diagnostic has a stable
   code (as MSVC's C2065 is), and `tests/conformance` keeps a table from the text a clang test
   expects to the code that says the same thing. A test then passes when each expected line gets
   a diagnostic with that code. clang's test files are not changed: the table is the rewrite.
6. **Code generation.** clang's `CodeGen` and `CodeGenCXX` tests check clang's IR text line by
   line, which our modules will not match. Those for the Microsoft ABI (about 300) are rewritten
   to check what must match: mangled names, linkage, record layouts and calling conventions.
7. **Libraries, on Windows.** The MSVC STL's own test suite (which also runs libc++'s tests
   against the MSVC STL): the standard library Unreal compiles against. It needs the Windows SDK,
   so it runs on Windows.

Tests for a target other than x86 are run as Windows x64 where they do not depend on the target,
and stay uncounted where they do. `-std=` modes: the frontend follows some of what C++17 and older
standards do differently (C++20's keywords are names there, and a template's body is read at the end of the
file and judged only in its instances), not all of it, so some tests that expect an error only in an older standard still fail.

Each fix is claimed with an issue before it starts (labelled `conformance`), and lands on `main`
as a pull request that updates the baseline it moves.
