# The backend's IR

The backend works on its own form of a module, not on LLVM's. This page says how it is laid out and
what reads, checks and writes it. The code is in `src/backend`; `ir.h` has the full definition.

A module comes in as LLVM IR text, the form our frontend writes and the one LLVM reads, so the two
backends can always be given the same input and compared ([backend-testing.md](../backend-testing.md)).

| Piece | File | What it does |
|---|---|---|
| The tables | `ir.h`, `ir.cpp` | the layout below, type layout, operands and successors of an instruction |
| Reader | `ir_read.cpp` | LLVM IR text to the tables, in one pass |
| Verifier | `ir_verify.cpp` | refuses tables that are not a valid module |
| Printer | `ir_print.cpp` | the tables back to LLVM IR text |
| `ucc-backend` | `backend_main.cpp` | `check`, `roundtrip`, `print` and `bench` on module files |
| Coroutines | `coro.cpp` | makes ordinary functions of coroutines, before a module is compiled or interpreted ([coroutines.md](coroutines.md)) |
| Interpreter | `interp.cpp` | runs a module from the tables, under `ucc-objrun` ([interp.md](interp.md)) |

## Layout

A module is a set of flat tables, each one array of one kind of small plain struct, each in an arena
of its own so that it grows in place. Nothing is allocated for a single function, block or
instruction, nothing points at anything: every reference is a 32-bit index.

| Table | Entry | Bytes | What an entry is |
|---|---|---|---|
| `insts` | `Inst` | 16 | an instruction: opcode, sub-opcode, flags, type, two operands |
| `extra` | `u32` | 4 | the operands that do not fit: call arguments, phi pairs, switch cases, general `getelementptr` indices |
| `blocks` | `Block` | 8 | a block: its first instruction and how many |
| `functions` | `Function` | 56 | a defined function: three ranges (instructions, blocks, extra words) |
| `symbols` | `Symbol` | 32 | a function, variable or alias: name, linkage, type, section, COMDAT |
| `variables` | `Variable` | 32 | a variable's initializer: a range of `data` and a range of `relocs` |
| `data` | `u8` | 1 | initializer bytes, as the object file will have them |
| `relocs` | `Reloc` | 16 | "these 8 bytes are this symbol's address plus this number" |
| `types` | `Type` | 24 | a type, with its size and alignment once laid out |
| `consts` | `Const` | 16 | a constant too large for an operand: a wide integer, a float, an aggregate, an address |
| `inst_locs` | `u32` | 4 | beside `insts`, only with debug information: the instruction's entry of `debug_locs`, 0 for none |
| `debug_locs` | `DebugLoc` | 12 | a line, the metadata node of the function or block it is in, and where that was inlined |
| `debug_sites` | `DebugSite` | 8 | a call that was replaced by the body of what it calls: that function's metadata node, and the call's entry of `debug_locs` |
| `debug_vars` | `DebugVar` | 12 | a variable of the program: its stack slot, the metadata node that describes it, and where its function was inlined |
| `debug_notes` | `DebugNote` | 24 | only of optimized code: from an instruction on, a variable, or some bytes of it, is this value, or not known |
| `debug_globals` | `DebugGlobal` | 8 | only with debug information: a variable the module defines, and the metadata node that describes it |
| `metadata` | `Str` | 16 | only with debug information: the text of each numbered metadata node (`metadata.h` reads its fields) |

An instruction's operand (`Operand`, 4 bytes) is one of four things, told apart by its top two bits:
a value of the function (the index of the instruction that makes it, plus one), a small integer, a
symbol's address, or an entry of the constant table. Its type is never stored: the instruction that
uses it says what it is.

Inside a function everything is relative to the function: values are instruction indices in the
function, blocks are block indices in the function. So a function is three ranges that can be read,
checked or compiled by one thread while other threads work on other functions, and all of them read
the module-wide tables (types, symbols, constants) that nobody writes.

Choices made from the census of real modules ([ir-census.md](ir-census.md)):

- `getelementptr i8, ptr %p, i64 %n` is 98% of our frontend's address arithmetic. It is its own
  opcode, `OP_PTRADD`, and needs no extra words. Every other `getelementptr` keeps its indices in
  `extra`.
- Loads, stores, stack slots, arithmetic, compares, casts and branches need only their 16 bytes.
- Value and block names are not kept. The printer writes `%v<index>` and `b<index>`.
- Of debug information, the line of each instruction, the stack slot of each variable
  (`llvm.dbg.declare`), what describes each global variable and the metadata nodes are kept, for the object
  ([codegen.md](codegen.md#debug-information)), when the module's flags ask for CodeView. Other
  metadata on instructions is not, and the printer writes none of it. Module-level metadata that LLVM needs to
  link the module (`llvm.module.flags` and what it names) is kept as text and printed back.
- Attributes are kept as the text they were written as, one entry per distinct text, with the few
  bits the backend acts on (`sret`, `byval`, `noreturn`, `noinline` and the like) parsed beside it.
- A variable's initializer is bytes and relocations, not a tree of typed constants: that is what the
  object writer needs, and the printer can rebuild the typed form by walking the variable's type.

Measured on the 3,550 modules our frontend writes for the two C suites and `tests/ir/cases`
(26.9 MB of text, 619,078 instructions): the functions' code takes 13.9 MB in the tables, 22.5
bytes an instruction (16 for the instruction, 5.3 for its share of extra words, 1.2 for its share of
the block table). The text is 43 bytes an instruction.

## Reader

`ir_read` goes over the text once and writes the tables directly: no tokens, no tree. Keywords are
found through a hash table built at compile time. A function's local names live in one hash table
that is emptied by bumping a generation number. A use of a value or block that is defined later
leaves a link in the slot itself, and the definition walks the links and fills them in.

Speed, single thread, on a 4-core cloud machine:

| Sample | Text | Speed | Instructions a second |
|---|---|---|---|
| every 100th compile of the UE compile suite, as our frontend writes it: 230 modules, 199,534 functions | 318 MB | 257 MB/s | 3.2 million |
| the 60 largest modules our frontend wrote for the C suites | 12.6 MB | 363 MB/s | 8.4 million |

LLVM's own reader does 22 MB/s on the census machine ([ir-census.md](ir-census.md)), and `llvm-as`
18 does 18.5 MB/s on this machine on 20 of the same UE modules, where ours does 229 MB/s. The bar
for this stage is ten times LLVM's reader. All 230 UE modules are read, verified and printed back
to text that reads to the same print. In the UE sample the tables take 25.9 bytes an instruction
(more call arguments than the C suites have).

What the reader refuses, each with the line and column and a reason:

- scalable vectors, `landingpad`, `resume`, `callbr`
- operand bundles other than `"funclet"`, `ifunc`, `gc`, `prefix`, `prologue`
- constant expressions that are not an address plus or minus a number, a number minus an
  address, or the difference of two addresses.

Our frontend writes none of these.

What the reader turns into something simpler, so that nothing after it has to know:

- **32-bit pointers.** `ptr addrspace(270)` (`__ptr32 __sptr`) and `ptr addrspace(271)` (`__uptr`)
  are read as `i32`. An `addrspacecast`, a load or a store through one is an `inttoptr` of the
  sign- or zero-extended number. `ptr addrspace(272)` is a plain pointer. Address spaces 256 and 257
  stay, as a flag of the memory instruction: relative to `gs` and `fs`.
- **Strict floating point.** `llvm.experimental.constrained.fadd` and its kin are read as `fadd` and
  its kin, and the others as the intrinsic without `experimental.constrained`: nothing here moves or
  removes floating point, which is all the strict forms ask.
- **Notes to an optimiser.** The bundles of `llvm.assume`, `llvm.experimental.noalias.scope.decl` and
  `llvm.codeview.annotation` are dropped. `llvm.allow.runtime.check` is true.

## Verifier

`ir_verify` checks what the rest of the backend relies on, so that no later step has to: every
range is inside its table; parameters come first; blocks follow each other and each ends in exactly
one terminator; phis come first in their block; every operand exists and has the type the
instruction expects; every branch and phi names a block of the function; a variable's bytes and
relocations are inside the tables. It stops at the first fault and names the function and the
instruction.

It does not check that a value is defined before it is used on every path (dominance). The
interpreter will find such a use when it runs one, and the check is added with the first pass that
moves code.

## Printer

`ir_print` writes a module as LLVM IR text that LLVM accepts and that means the same. It is how
the IR is tested before the backend can make an object of its own: read a module, print it, give
the print to LLVM, and the program must do what it does when LLVM is given the module itself.

Variables and defined functions are written in the order of their tables. Declared functions and
aliases are written by name, so that reading a print and printing again gives the same text.

## Tests

| Test | What it proves |
|---|---|
| `backend.unit` (`tests/backend/test_ir.cpp`) | the tables the reader builds for a small function; that the verifier refuses broken ones |
| `backend.roundtrip` | every module of `tests/ir/cases` is read, verified, printed, read again and printed again to the same text |
| CI, "Backend suites", the steps named "Through our IR" | every suite program, read and printed by us and compiled by LLVM at `-O2`, does what LLVM at `-O2` makes of the module itself |

```sh
build/release/bin/ucc-backend check module.ll            # read and verify
build/release/bin/ucc-backend roundtrip module.ll        # and print, read the print, print again
build/release/bin/ucc-backend print module.ll -o out.ll
build/release/bin/ucc-backend bench --repeat 20 *.ll     # reader speed and table sizes
python3 tests/conformance/conformance.py run backend-torture --candidate printed-O2 --reference llvm-O2 \
    --cache ~/conformance-cache --out printed.json
```

An argument `@file` stands for the paths listed in that file, one per line.
