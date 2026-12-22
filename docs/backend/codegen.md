# The baseline code generator

`ucc-backend compile module.ll -o module.obj` turns a module of [our IR](ir.md) into a Windows x64
object, with no LLVM in it. It is the fast, unoptimised half of our own backend: one pass over
each function that chooses instructions, assigns registers and writes bytes together. The design
is described where it is written, at the top of `src/backend/codegen.cpp`; this page says what the
parts are, what is not generated yet, and how it is tested.

| File in `src/backend` | What it does |
|---|---|
| `cg_analyze.cpp` | Before the pass: block order, use counts, and which variables get a callee-saved register |
| `codegen.cpp`, `cg.h` | The pass itself: registers, frame slots, prologue, epilogue and unwind codes |
| `cg_scalar.cpp`, `cg_memory.cpp`, `cg_call.cpp` | Integers and floats; loads, stores, atomics and block copies; calls, returns and variable arguments |
| `cg_vector.cpp`, `cg_wide.cpp`, `cg_lane.cpp` | Vectors of 128 bits; integers over 64 bits and aggregates; everything else, a lane at a time |
| `cg_intrinsic.cpp`, `cg_x86.cpp` | `llvm.*` and `llvm.x86.*` |
| `cg_asm.cpp`, `asm_text.cpp` | Inline assembly: its operands and registers; the assembler for its text |
| `x64.h`, `x64.cpp` | The encoder: a function for each shape of instruction |
| `coff.h`, `coff.cpp` | The object writer: sections, COMDATs, symbols, relocations, `.pdata` and `.xdata` |
| `coro.h`, `coro.cpp` | Before all of it: coroutines made into ordinary functions ([coroutines.md](coroutines.md)) |
| `compile.h`, `compile.cpp` | The steps in a row, as `ucc.exe` calls them with `UCC_BACKEND=ours` ([the switch](../self-host.md#the-switch)); and the command: many modules in one run, each `module.ll -o object.obj` |

## What is not generated yet

A function with one of these is an error that names the function and the reason, and no object is
written.

- **Exception handlers.** A function with a personality is refused, unless `--no-handlers` is
  given: then its normal path is generated and its handlers are not. That is for the tests on
  Linux, where nothing unwinds; such an object must not be used on Windows. Unwind tables, which let
  an exception pass through a function, are always written.
- **`llvm.eh.recoverfp` and `llvm.localescape`**, which `__except` filters use.
- **Some forms of coroutine** that neither our frontend nor clang writes: see [coroutines.md](coroutines.md), which says how
  the others are made into ordinary functions before this.
- **Inline assembly that names an instruction the assembler does not know.** It knows both dialects
  and the integer, SSE to SSE4.2, AES, SHA and x87 instructions in the table of `asm_text.cpp`; the
  error names the one that is missing. Not there: VEX and EVEX forms, MMX, the address of a symbol
  as a 32-bit constant or beside a register, and `asm goto`.
- **Calling conventions that are not Windows ones** (`swiftcall`, `preserve_none`, `sysv_abi`, `__regcall`).
- **Rare forms:** `inalloca`, `preallocated` and `nest` arguments, `getelementptr` with a vector of
  pointers or indices, assembly at the top of a module, the difference of two blocks' addresses
  outside a variable, more than 4 GB of initialized data. No module of our frontend or of clang's
  tests for x64 Windows has the `getelementptr`.

**Wider vectors.** The census of Unreal's modules ([ir-census.md](ir-census.md)) has no vector over
128 bits and no function with AVX, AVX2, FMA or BMI among its target features, so the generator
writes none of those instructions; a vector over 128 bits is generated in 128-bit or smaller pieces
and passed as LLVM passes it without AVX. (A function with AVX that passes or returns one is refused:
there it goes in a `ymm` register.) The one VEX feature the census has is F16C: a function
with `+f16c` converts between half and float with `vcvtph2ps` and `vcvtps2ph`, and any other calls
`__extendhfsf2` and `__truncsfhf2`, as LLVM does.

## How it is tested

[backend-testing.md](../backend-testing.md) has the suites and the numbers. The backend is `ours` to
the harness:

```sh
python3 tests/conformance/conformance.py run backend-torture --candidate ours --reference llvm-O2 \
    --cache ~/conformance-cache --out ours.json          # and with --mixed
python3 tests/backend/encoder_test.py build/release/bin/encoder_forms
python3 tools/backend/compare_objects.py --command "compile --no-handlers" \
    --backend build/release/bin/ucc-backend --clang ~/llvm20/bin/clang tests/ir/cases/lambda*.ll
python3 tools/backend/fuzz.py run --tools ~/fuzz-tools --work /tmp/fuzz --good llvm-O2 --bad ours \
    --ucc-frontend build/release/bin/ucc-frontend --seconds 300
```

- **The encoder.** `tests/backend/encoder_forms.cpp` writes every instruction form the generator
  uses, with every register where one can stand and every way to name memory: 138,465 instructions,
  each beside the text it should be. `asm_forms.txt` has 3,061 more, which the assembler of inline
  assembly reads. `encoder_test.py` has LLVM's `llvm-mc` disassemble the bytes and
  compares. **An instruction added to the generator is added there too.**
- **Objects.** `compare_objects.py` compares everything in the object that does not follow from the
  code with LLVM's object: data bytes, relocations, sections, COMDATs, symbols.
- **`__vectorcall`.** `vectorcall_test.py` makes C functions with random parameters and results, and
  has our objects call LLVM's and LLVM's call ours.
- **`tests/backend/codegen`** has a small program for each thing found that no suite has in it.
- **CI** runs all of it in the job "Backend code generator".
