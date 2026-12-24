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
    --ucc-frontend build/release/bin/ucc-frontend --out torture.json
python3 tests/conformance/conformance.py check torture.json
```

`run clang-verify` runs clang's tests the same way. `--only <text>` runs the tests whose path has
that text in it. `check` fails if a test in `tests/conformance/baseline/<suite>.txt` no longer
passes, and lists the tests that pass now and did not; `check --update` records them. A test
that was not counted this time because the reference program failed (clang's own build timing out
on a busy machine, say) is listed as `not checked this time` and does not fail `check`: ours was
not run, so nothing is known to be lost. CI runs both
suites on every pull request and on `main` (the "Conformance suites" job).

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
its unit tests, C regression tests and small benchmarks). `ucc-frontend --ir` writes the module, which is
linked and run: exit status 0 passes. Off Windows the module is retargeted to the host first, as
`tools/ir/gen_ir_cases.py` does. The same program compiled by clang for the same target, with the
same headers, linked and run the same way, is the reference: a test whose reference fails is not
counted (a GCC extension clang rejects, such as nested functions, or a test that needs Linux).
A torture test passes when it exits 0; a `SingleSource` program passes when its exit status and
output are the reference's. The benchmarks are optimised (`-O2`), ours and the reference alike,
so they finish in time. Folders for other targets (AArch64, PowerPC, ...) and Objective-C are
left out, as is one program that prints a `long double` with the host's `%Lf`.

**MultiSource programs** (`multisource`). The C programs of llvm-test-suite's `MultiSource/Benchmarks`
(folders whose `CMakeLists.txt` builds every `.c` file beside it as one program). Each file goes through
`ucc-frontend --ir` with the `-D` and `-I` flags its `CMakeLists.txt` gives, and passes when there is no
error and every function is generated. They are not run yet. A file clang itself rejects with the small
C library (POSIX headers, most of them) is not counted.

**MultiSource C++ programs** (`multisource-cxx`). The C++ programs of the same folders (`Prolangs-C++`,
`DOE-ProxyApps-C++`, `tramp3d-v4`, and others whose `CMakeLists.txt` lists `.cpp` files). Each file goes through
`ucc-frontend --ir` against the host's libstdc++ headers (the frontend only has the Windows data model, so
glibc's headers parse but nothing can be linked), and passes when clang++ accepts it, there is no error and every
function is generated. They are not run. Parts that need a runtime `dynamic_cast` or the virtual calls of a class
with virtual bases are not generated yet.

**C++ programs** (`singlesource-cxx`, Windows only). llvm-test-suite's `SingleSource` C++
programs need a C++ standard library, so they run on a Windows CI runner against its own Visual
Studio headers and libraries, which are not kept here. clang-cl compiles the reference program and
`ucc.exe` (our frontend on) compiles ours with the same command line (`/std:c++20 /EHsc`, and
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
`ucc.exe` with the same command line and must run and exit 0 (or, for a `.compile.pass.cpp` test, compile). Tests
built by their own scripts are not counted. CI runs it in two halves (`--shard`).

**With our own backend** (`--backend ours`, Windows only). `singlesource-cxx`, `msvc-stl` and the C
suites `torture` and `singlesource` can have our objects made by our backend instead of LLVM. The run
is then the suite `<suite>.backend-ours`, with a baseline of its own:
[backend-testing.md](backend-testing.md#on-windows).

**libc++'s own tests** (`libcxx`). The `.pass.cpp` files of `libcxx/test/std` and `libcxx/test/libcxx`,
each compiled by `ucc-frontend --check` against libc++'s headers (`tests/conformance/libcxx` holds the
`__config_site` and assertion handler cmake would write): it passes when we report no error. The test's
`REQUIRES`, `UNSUPPORTED` and `ADDITIONAL_COMPILE_FLAGS` lines pick the newest standard it allows (one needing
a feature the runner does not model is not counted; the experimental library is on, as libc++'s lit configuration has it). The machine is read as Linux, with its C library's
headers and clang's own, because libc++ is the library for that target. Not run: the `.verify.cpp`,
`.fail.cpp` and `.sh.cpp` tests, and the module tests.

**Test programs of other LLVM projects** (`programs`). The C and C++ test programs of lldb (`test/API`),
compiler-rt (`test`) and libc++abi (`test`), each compiled by `ucc-frontend --check` (C++ against libc++'s
headers, C against the machine's C library), with the `-D` options of its RUN lines. They are ordinary code
clang compiles, so any error from us is a false positive. Not counted: tests for sanitizers only, for Darwin
or Windows, or that say `REQUIRES: linux` (the job has the Windows target's predefined macros), Blocks,
`XFAIL` tests, and files that include a header the machine does not have.

**GCC's C++ tests** (`gxx-run`, `gxx-accept`). GCC 14's `gcc/testsuite/g++.dg`. `gxx-run` takes the `dg-do run`
tests (the torture folder included): compiled by `ucc-frontend --ir`, linked and run, passing on exit status 0.
`gxx-accept` takes the compile tests with no `dg-error` line, as valid code: no error from `--ir` or `--check`, and
every function generated. A test that names no `-std` is compiled as C++17, or as C++20, C++23 or C++26 in the
`cpp2a`, `cpp23` and `cpp26` folders, as GCC's own runner does. clang compiles each test first, for the same target and the small sysroot: one it
rejects or fails to run (a GNU-only extension, a C++ library header the sysroot lacks) is not counted. Also not
counted: a test with a target selector, an option other than `-std`, `-O`, `-g` and warning flags, a second
source file, or a check of the assembly, and the folders for sanitizers, OpenMP, plugins and modules.

**Valid code** (`clang-accept`). clang's tests that say `expected-no-diagnostics`, each RUN line
as a job with `--ir`: no error, and every function generated.

**More valid code** (`clang-valid`). clang's tests with RUN lines that are not `-verify` and do not
expect clang to fail (`not %clang_cc1`), for an x86 target: `CodeGen`, `CodeGenCXX`, `CodeGenCoroutines`,
and other folders such as `Layout`, `Headers`, `Frontend`, `AST` and `Analysis`. Each is compiled by
`ucc-frontend --check` and passes with no error, so every failure is a false positive. Files that need
`-ffixed-point` are not counted.

**Diagnostics** (clang's `-verify` tests). Each `%clang_cc1 ... -verify` RUN line becomes one job,
with that line's `-D`, `-U` and `-I`, as C or C++. The test's `expected-error` and
`expected-warning` directives (with the prefixes that line's `-verify=` names, and `@+N`, `@-N`
and `@N` line offsets) are compared with what we report: every line that expects an error or a
warning must get one of that kind from us, no other line may, and a test that says
`expected-no-diagnostics` must get none. What a test expects inside an `#if` block that its RUN
line does not compile is not looked for, as clang does not read it either. Notes and the wording of
messages are not compared yet (the stages below).

Not counted: RUN lines in a language or mode we do not compile (Objective-C, OpenCL, CUDA, HIP,
HLSL, OpenMP, SYCL, clang modules, `-ast-dump`, `-emit-llvm`), RUN lines for a target other than
x86, and tests with no `%clang_cc1 -verify` line.

## Where they stand

On 2026-12-15, with C's implicit declarations (#637), the C library's `__builtin_` names (#642), and C89's implicit int and functions that end without a value (#645), old-style function definitions (#647), C23's `#embed` (#682), C11's `_Generic` (#684), GNU case ranges (#686), the C extensions llvm-test-suite's programs use (#688), some of clang's valid C++ (#690), and the C++ programs on Windows (#694, #696):

| Suite | Tests | Counted | Pass | |
|---|---|---|---|---|
| GCC torture (`gcc.c-torture/execute`) | 1,708 | 1,441 | 1,441 | 100% |
| llvm-test-suite `SingleSource`, C | 391 | 238 | 238 | 100% |
| llvm-test-suite `SingleSource`, C++ (Windows) | 123 | 102 | 102 | 100% |
| MSVC STL `tests/std` (Windows) | 822 | 763 | 730 | 95.7% |
| clang `-verify`, C and C++ | 3,963 | 3,540 | 611 | 17.3% |
| clang, valid code compiled (`clang-accept`) | 3,963 | 610 | 525 | 86.1% |
| clang, more valid code checked (`clang-valid`) | | 2,105 | 2,059 | 97.8% |
| lldb, compiler-rt and libc++abi test programs (`programs`) | | 1,712 | 1,679 | 98.1% |
| libc++ `test/std` and `test/libcxx` (`libcxx`) | 8,139 | 7,650 | 7,629 | 99.7% |
| GCC 14 `g++.dg`, programs that run (`gxx-run`) | 1,325 | 417 | 340 | 81.5% |
| GCC 14 `g++.dg`, valid code compiled (`gxx-accept`) | 11,968 | 5,442 | 5,057 | 92.9% |

The two C program rows, `clang-valid` and `programs` were measured on 2026-12-18. The MSVC STL row was measured on 2026-12-17. The two clang rows are from 2026-12-17, after the
frontend's first errors (below) and C++20 module declarations and imports, which the parser now
passes over.

Before those changes 523 passed (36.4%): 691 tests called a function that was never declared,
which C89 allows (most call `abort()` and `exit()` with no header), and 248 called a library
function by its built-in name (`__builtin_abort`, `__builtin_memset`). The last three failures
now pass too: an x87 assembly constraint (`"t"` and `"u"`, the top two registers of the x87 stack), a C
static local made of label differences (`&&a - &&b`), which is now made on the first call with a plain flag as
its guard instead of the C++ runtime's guard functions, and the `SingleSource` program that passes `_Float16`
values, whose arithmetic is done as a `float`'s and rounded back, as clang does without half-precision hardware.

Two STL tests compile but are left out of the baseline because their results vary from run to run.
GH_002431 passes only some of the time. GH_005315_destructor_tombstones runs 2 of its 23 death tests, picked
at random, and the `weak_ptr::expired()` one discards a plain load, which optimization removes. That
death test then exits cleanly, so it fails.

On 2026-12-15, of clang's tests that failed, 2,266 expected an error we did not give and 644 a
warning. The frontend's errors are being added most common first (#595; warnings are #167 and
#174). It now reports parse errors on the line clang does and keeps parsing after one, and sema
reports an undeclared identifier, an unknown type name, a name a namespace or class does not have,
no matching function or constructor, an ambiguous call, a call of a deleted function, invalid
operands, an invalid conversion, a redefinition, an assignment to a const variable, `this` outside
a member function, and a few more. Where it cannot be sure the code is wrong it still says
nothing. Warnings are off unless a `-W` flag turns them on (see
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
and stay uncounted where they do. `-std=` modes: the frontend has one language mode, so tests
that expect an error only in an older standard need it to honour `-std` (a step of stage 3).

Each fix is claimed with an issue before it starts (labelled `conformance`), and lands on `main`
as a pull request that updates the baseline it moves.
