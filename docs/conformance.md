# Conformance suites

Our frontend is checked against real Unreal Engine builds, which shows that it compiles the code
Unreal has. It does not show that it compiles C and C++ correctly in general, or that it rejects
what it should with a useful error. Public compiler test suites do. This page says which ones we
run, how they are adapted to our frontend, where each one stands, and the plan to get every test
that applies to us passing.

The work happens on the long-lived `conformance` branch. Pull requests go into it, and it merges
to `main` once, when the suites pass.

## Running them

```sh
cmake --build build/ninja-release --target ucc-frontend
python3 tests/conformance/conformance.py fetch --cache ~/conformance-cache
python3 tests/conformance/conformance.py run torture --cache ~/conformance-cache \
    --ucc-frontend build/ninja-release/tests/sema/ucc-frontend --out torture.json
python3 tests/conformance/conformance.py check torture.json
```

`run clang-verify` runs clang's tests the same way. `--only <text>` runs the tests whose path has
that text in it. `check` fails if a test in `tests/conformance/baseline/<suite>.txt` no longer
passes, and lists the tests that pass now and did not; `check --update` records them. CI runs both
suites on the `conformance` branch and on pull requests into it (the "Conformance suites" job).

The suites are not copied into this repository. `fetch` clones them, sparsely, at the commits
pinned in `conformance.py`: clang's tests at `llvmorg-20.1.8` (the LLVM our package ships) and
llvm-test-suite at a fixed commit.

## How a test is run

Everything we compile is for `x86_64-pc-windows-msvc`, so every test is compiled for that target.
A job gets clang-cl's predefined macros for the target (`tests/conformance/sysroot/predefines_*.h`)
and the small C library headers in `tests/conformance/sysroot/include`, written for this: the
declarations of the C library functions the tests call, and the types and limits of the Windows
ABI (`long` is 32 bits, `long double` is `double`). No Microsoft or system headers are needed.

**Programs that run** (the GCC torture tests). `ucc-frontend --ir` writes the module, which is
linked and run: exit status 0 passes. Off Windows the module is retargeted to the host first, as
`tools/ir/gen_ir_cases.py` does. The same program compiled by clang for the same target, with the
same headers, linked and run the same way, is the reference: a test whose reference fails is not
counted (a GCC extension clang rejects, such as nested functions, or a test that needs Linux).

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

At `main` c7e88c6 (2026-12-15):

| Suite | Tests | Counted | Pass | |
|---|---|---|---|---|
| GCC torture (`gcc.c-torture/execute`) | 1,708 | 1,437 | 523 | 36.4% |
| clang `-verify`, C and C++ | 3,963 | 3,541 | 535 | 15.1% |

Of the torture tests that fail, 814 have a function our frontend does not generate. The largest
causes: a call of a function that was never declared, which C89 allows (691 tests: most tests
call `abort()` and `exit()` with no header), operators with no type (78) and functions with no
type (24). 88 stop at an error, nearly all old-style (K&R) function definitions and
`__complex__`.

Of clang's tests that fail, 2,272 expect an error we do not give and 643 expect a warning. The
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
2. **Valid code is accepted and compiled.** clang's tests that expect no diagnostics, and its
   `-fsyntax-only` tests with no `-verify`: no error, and with `--ir`, every function generated.
3. **Errors.** A diagnostics engine in the frontend, then clang's errors by line, most common
   first. This is #595.
4. **Warnings.** The warnings clang's tests expect, by line (#174 covers the ones Unreal treats as
   errors).
5. **Notes and wording.** The notes, then each message's wording, which is what `-verify` compares.
   Where our message is better for an Unreal developer, we keep ours and change the test's
   expected text: that is the one kind of rewrite the clang tests get.
6. **Code generation.** clang's `CodeGen` and `CodeGenCXX` tests check clang's IR text line by
   line, which our modules will not match. Those for the Microsoft ABI (about 300) are rewritten
   to check what must match: mangled names, linkage, record layouts and calling conventions.
7. **Libraries, on Windows.** The MSVC STL's own test suite (which also runs libc++'s tests
   against the MSVC STL): the standard library Unreal compiles against. It needs the Windows SDK,
   so it runs on Windows.

Tests for a target other than x86 are run as Windows x64 where they do not depend on the target,
and stay uncounted where they do. `-std=` modes: the frontend has one language mode, so tests
that expect an error only in an older standard need it to honour `-std` (a step of stage 3).

Each fix is claimed with an issue before it starts (labelled `conformance`), and lands as a pull
request into `conformance` that updates the baseline it moves.
