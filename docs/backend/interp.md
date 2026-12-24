# The backend's interpreter

The interpreter runs a module straight from the backend's IR ([ir.md](ir.md)), with no code
generated. It is the backend's own statement of what the IR means: a program must do the same
under it as LLVM's compiled code does, and every later stage of the backend (an optimisation, the
instruction selector) can be checked against it one module at a time. It is a test tool, built
only on Linux x86-64, and is not part of the compiler.

The code is `src/backend/interp.cpp`. `ucc-objrun` ([backend-testing.md](../backend-testing.md))
hosts it: a file it is given that is not a COFF object is read as LLVM IR text and interpreted.
Objects and modules can be mixed in one program.

```sh
build/release/bin/ucc-objrun module.ll                       # runs main
build/release/bin/ucc-objrun --entry '?run@@YAHXZ' case.ll   # a module of tests/ir/cases
build/release/bin/ucc-objrun half.ll other_half.obj          # interpreted and compiled, linked
python3 tests/conformance/conformance.py run backend-torture --candidate interp \
    --reference llvm-O2 --cache ~/conformance-cache --out interp.json
```

## How a module is run

The loader reads each module with the backend's reader, verifies it, and places it beside the
objects:

- **Variables** get real memory in the loaded image, with their initializers written and their
  relocations applied. A pointer in the program is a real address, so interpreted and compiled code
  share data with no translation.
- **Functions** each get a 96-byte thunk of machine code in the image, and the thunk's address is
  the function's address. Compiled code, the stand-in C runtime (`qsort`, `atexit`) and the
  interpreter itself all call a function the same way. The thunk saves the four argument registers
  and calls the interpreter with the function's number and the stack it was called on.
- **Symbols** are resolved by name against the other modules, the objects and the runtime, when
  first used. A `linkonce` or COMDAT definition that another file already brought is dropped; two
  definitions that may not be merged are refused, as the linker would.
- **Initializers** run before `main`: `llvm.global_ctors` by priority, then pointers the program
  put in `.CRT$XC*` itself, then the thread-local initializers of `.CRT$XD*`.

A call from interpreted code to an interpreted function does not go through the thunk. A call to
anything else goes through a small assembly routine that lays the arguments out the Windows x64
way: four registers (each value in both the integer and the floating-point one), the rest on the
stack, anything that is not a scalar by the address of a copy.

## A function's frame

Every instruction of a function has a fixed place for its result in the function's frame, worked
out the first time the function is called. A scalar of 64 bits or fewer is one 8-byte cell, kept
with the bits above its width zero. Anything else (a 128-bit integer, a vector, a struct) is kept
as the bytes it has in memory. Frames and the argument copies of a call come from one arena that
grows like a stack; nothing is allocated per instruction, block or call. `alloca` memory comes
from a second stack that grows downward, as a machine's does: a later slot has a lower address,
and a called function's slots are below its caller's, which a few programs look at.
The interpreter's own code recurses with the program, on the thread's stack, so `ucc-objrun` gives
itself a 1 GB stack limit before it runs a module.

The loop reads the 16-byte instruction, looks its type up in a table of the module's types (32
bytes each: class, width, size) and does it. The commonest instructions (integer and
floating-point arithmetic, compares, casts, loads, stores, address arithmetic and branches) go
straight to the code of the instruction that follows, each through a jump of its own. On a simple
loop the interpreter does about 190 million instructions a second (EPYC-class server core,
2026-12-17), some twenty times slower than unoptimised machine code.

## What it covers

Everything the counted test programs use ([backend-testing.md](../backend-testing.md) has the
numbers): integers of any width (those over 128 bits a word at a time, slowly: clang makes an
`i129` to check a 128-bit multiplication for overflow), `half`, `float` and `double`, vectors, structs
and arrays as values, the memory and atomic instructions, `switch` and `indirectbr` with block
addresses, variable arguments, `byval` and `sret` arguments, `musttail` thunks that pass their
arguments on, `setjmp` and `longjmp`, thread-local variables, `ptr addrspace(256)` (relative to
`gs`), and these intrinsics:

- memory and arithmetic: `memcpy`, `memmove`, `memset`, the overflow and saturating families, bit
  counting and swapping, `fshl` and `fshr`, min and max, `abs`, `fmuladd`, `fma`, rounding, the math
  functions, `is.fpclass`, `objectsize`, `stacksave` and `stackrestore`, `va_start`, `va_copy`,
  the integer `vector.reduce` family;
- `llvm.is.constant`, which is false, as LLVM makes it at every level. LLVM then removes what was
  computed only to ask it, so the interpreter does not run those instructions either:
  `__builtin_constant_p(p[123456])` reads nothing;
- `llvm.x86.*`: each is one instruction of the machine the interpreter runs on, so that
  instruction is what runs. A table gives each intrinsic's instruction bytes; the interpreter
  writes them to a page between loads of the arguments and a store of the result, and calls it.
  There are 130 in the table (AES, SHA, carry-less multiply, the SSE compares, packs, shifts,
  rounds and blends, F16C), and adding one is a line;
- inline assembly with no text (clang's way to hide a value from the optimiser), `nop` and `cpuid`.

## What it does not do

A program that needs one of these ends with status 121 and a line saying which, and the suites
report it as `unsupported`:

- **Exceptions.** An `invoke` runs as a call. Nothing is unwound, so a `throw` ends the program as
  it does for compiled objects under `ucc-objrun`.
- **Inline assembly with text**, other than the forms above. The text is the machine's, and no
  reading of the IR gives it a meaning. The conformance suites give a function that holds such
  assembly to the reference backend and the rest of the program to the interpreter, which calls
  it like any other compiled code.
- **Integers wider than 4,032 bits**, other than copying them, and conversions between an
  integer wider than 128 bits and a floating-point number.
- **Structured exception handling** (`llvm.localescape`, `llvm.localrecover`).
- **An intrinsic it has no code for.** The message names it.

It also cannot give the answer the compiled program gives where that answer is not the IR's to
give, as when a function returns `poison`. LLVM's own two levels differ on such a program too,
and the suites do not count it ([backend-testing.md](../backend-testing.md)).
`tests/conformance/baseline/backend-*.interp.txt` list what passes.

## Tests

- `tests/objrun/objrun_test.py` (the `objrun` test of `build.py test`) runs each of its programs
  interpreted as well as compiled, from clang's module at `-O0` and at `-O2`, against output written
  out in the test.
- The backend suites with `--candidate interp`, on CI in the "Backend suites" job.
