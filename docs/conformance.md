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
the reference: a test it cannot build or run is not counted. The reference is built at `/O2` (the
matrix's own optimization flag is dropped), as our backend always optimizes, so a test whose result
depends on the optimization level is judged the same way on both sides. Ours is built through
`ucc.exe` with the same command line and must run and exit 0 (or, for a `.compile.pass.cpp` test, compile). Tests
built by their own scripts are not counted. CI runs it in two halves (`--shard`).

**Valid code** (`clang-accept`). clang's tests that say `expected-no-diagnostics`, each RUN line
as a job with `--ir`: no error, and every function generated.

**Diagnostics** (clang's `-verify` tests). Each `%clang_cc1 ... -verify` RUN line becomes one job,
with that line's `-D`, `-U` and `-I`, as C or C++. The test's `expected-error` and
`expected-warning` directives (with the prefixes that line's `-verify=` names, and `@+N`, `@-N`
and `@N` line offsets) are compared with what we report: every line that expects an error or a
warning must get one of that kind from us, no other line may, and a test that says
`expected-no-diagnostics` must get none. Notes and the wording of messages are not compared yet
(the stages below).

Not counted: RUN lines in a language or mode we do not compile (Objective-C, OpenCL, CUDA, HIP,
HLSL, OpenMP, SYCL, clang modules, `-ast-dump`, `-emit-llvm`), RUN lines for a target other than
x86, and tests with no `%clang_cc1 -verify` line.

## Where they stand

On 2026-12-15, with C's implicit declarations (#637), the C library's `__builtin_` names (#642), and C89's implicit int and functions that end without a value (#645), old-style function definitions (#647), C23's `#embed` (#682), C11's `_Generic` (#684), GNU case ranges (#686), the C extensions llvm-test-suite's programs use (#688), some of clang's valid C++ (#690), and the C++ programs on Windows (#694, #696):

| Suite | Tests | Counted | Pass | |
|---|---|---|---|---|
| GCC torture (`gcc.c-torture/execute`) | 1,708 | 1,437 | 1,433 | 99.7% |
| llvm-test-suite `SingleSource`, C | 391 | 231 | 230 | 99.6% |
| llvm-test-suite `SingleSource`, C++ (Windows) | 123 | 102 | 102 | 100% |
| MSVC STL `tests/std` (Windows) | 822 | 763 | 730 | 95.7% |
| clang `-verify`, C and C++ | 3,963 | 3,540 | 557 | 15.7% |
| clang, valid code compiled (`clang-accept`) | 3,963 | 610 | 501 | 82.1% |

The MSVC STL row was measured on 2026-12-17.

Before those changes 523 passed (36.4%): 691 tests called a function that was never declared,
which C89 allows (most call `abort()` and `exit()` with no header), and 248 called a library
function by its built-in name (`__builtin_abort`, `__builtin_memset`). Of those that still fail, 2
have a function our frontend does not generate (a return address of a level above 0, and an
assembly constraint), and 2 do not link (a static local made of label differences, and a host
clang 18 crash). The one `SingleSource` program that fails passes `_Float16` values, which the
code generator does not have yet.

Two STL tests compile but are left out of the baseline because their results vary from run to run.
GH_002431 passes only some of the time. GH_005315_destructor_tombstones runs 2 of its 23 death tests, picked
at random, and the `weak_ptr::expired()` one discards a plain load, which optimization removes. That
death test then exits cleanly, so it fails.

Of clang's tests that fail, 2,266 expect an error we do not give and 644 expect a warning. The
frontend has no diagnostics yet (#595, #167, #174): it reports only some parse errors, and gives up
on a function it cannot handle rather than saying why the code is wrong. The tests expect about
6,000 distinct messages; the most common are an undeclared identifier, a missing token, no
matching function, an expected expression, a redefinition and an unknown type name.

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
